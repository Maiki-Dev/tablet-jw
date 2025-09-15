local ESX = nil
local QBCore = nil

-- Framework Detection and Initialization
if Config.Framework == 'auto' then
    if GetResourceState('es_extended') == 'started' then
        Config.Framework = 'esx'
    elseif GetResourceState('qb-core') == 'started' then
        Config.Framework = 'qbcore'
    else
        Config.Framework = 'standalone'
    end
end

if Config.Framework == 'esx' then
    ESX = exports['es_extended']:getSharedObject()
elseif Config.Framework == 'qbcore' then
    QBCore = exports['qb-core']:GetCoreObject()
end

-- Database initialization
MySQL = exports['oxmysql']

-- Create tables if they don't exist
Citizen.CreateThread(function()
    if Config.Framework ~= 'standalone' then
        MySQL.execute([[
            CREATE TABLE IF NOT EXISTS ac_tablet_messages (
                id INT AUTO_INCREMENT PRIMARY KEY,
                sender VARCHAR(50) NOT NULL,
                receiver VARCHAR(50) NOT NULL,
                message TEXT NOT NULL,
                timestamp DATETIME DEFAULT CURRENT_TIMESTAMP,
                read_status TINYINT DEFAULT 0
            )
        ]])
        
        MySQL.execute([[
            CREATE TABLE IF NOT EXISTS ac_tablet_bank_transactions (
                id INT AUTO_INCREMENT PRIMARY KEY,
                player_identifier VARCHAR(50) NOT NULL,
                transaction_type ENUM('deposit', 'withdraw', 'transfer_in', 'transfer_out') NOT NULL,
                amount INT NOT NULL,
                description TEXT,
                timestamp DATETIME DEFAULT CURRENT_TIMESTAMP
            )
        ]])
        
        MySQL.execute([[
            CREATE TABLE IF NOT EXISTS ac_tablet_settings (
                player_identifier VARCHAR(50) PRIMARY KEY,
                settings JSON,
                updated_at DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
            )
        ]])
    end
end)

-- Utility Functions
function GetPlayerFromId(source)
    if Config.Framework == 'esx' then
        return ESX.GetPlayerFromId(source)
    elseif Config.Framework == 'qbcore' then
        return QBCore.Functions.GetPlayer(source)
    else
        return {
            identifier = 'standalone_' .. source,
            getName = function() return GetPlayerName(source) end,
            getAccount = function() return {money = 25000} end,
            getMoney = function() return 5000 end
        }
    end
end

function GetPlayerIdentifier(player)
    if Config.Framework == 'esx' then
        return player.identifier
    elseif Config.Framework == 'qbcore' then
        return player.PlayerData.citizenid
    else
        return player.identifier
    end
end

function GetPlayerName(player)
    if Config.Framework == 'esx' then
        return player.getName()
    elseif Config.Framework == 'qbcore' then
        return player.PlayerData.charinfo.firstname .. " " .. player.PlayerData.charinfo.lastname
    else
        return player.getName()
    end
end

function GetPlayerBankMoney(player)
    if Config.Framework == 'esx' then
        local account = player.getAccount('bank')
        return account and account.money or 0
    elseif Config.Framework == 'qbcore' then
        return player.PlayerData.money.bank or 0
    else
        return 25000 -- Standalone default
    end
end

function AddPlayerBankMoney(player, amount)
    if Config.Framework == 'esx' then
        player.addAccountMoney('bank', amount)
    elseif Config.Framework == 'qbcore' then
        player.Functions.AddMoney('bank', amount)
    end
end

function RemovePlayerBankMoney(player, amount)
    if Config.Framework == 'esx' then
        player.removeAccountMoney('bank', amount)
    elseif Config.Framework == 'qbcore' then
        player.Functions.RemoveMoney('bank', amount)
    end
end

-- Message System
RegisterNetEvent('ac-tablet:server:sendMessage')
AddEventHandler('ac-tablet:server:sendMessage', function(data)
    local source = source
    local sender = GetPlayerFromId(source)
    
    if not sender then return end
    
    local senderIdentifier = GetPlayerIdentifier(sender)
    local senderName = GetPlayerName(sender)
    local receiverPlayer = nil
    local receiverIdentifier = data.receiver
    
    -- Find receiver by name or identifier
    for _, playerId in ipairs(GetPlayers()) do
        local player = GetPlayerFromId(tonumber(playerId))
        if player then
            local playerName = GetPlayerName(player)
            local playerIdentifier = GetPlayerIdentifier(player)
            
            if playerName:lower():find(data.receiver:lower()) or playerIdentifier == data.receiver then
                receiverPlayer = player
                receiverIdentifier = playerIdentifier
                break
            end
        end
    end
    
    if not receiverPlayer and Config.Framework ~= 'standalone' then
        TriggerClientEvent('ac-tablet:client:notify', source, 'error', 'Player not found')
        return
    end
    
    local message = {
        sender = senderName,
        receiver = data.receiver,
        message = data.message,
        timestamp = os.time()
    }
    
    -- Save to database
    if Config.Framework ~= 'standalone' then
        MySQL.execute('INSERT INTO ac_tablet_messages (sender, receiver, message) VALUES (?, ?, ?)', {
            senderIdentifier, receiverIdentifier, data.message
        })
    end
    
    -- Send to receiver if online
    if receiverPlayer then
        TriggerClientEvent('ac-tablet:client:newMessage', GetPlayerFromId(receiverIdentifier), message)
    end
    
    -- Confirm to sender
    TriggerClientEvent('ac-tablet:client:notify', source, 'success', 'Message sent to ' .. data.receiver)
end)

RegisterNetEvent('ac-tablet:server:getMessages')
AddEventHandler('ac-tablet:server:getMessages', function()
    local source = source
    local player = GetPlayerFromId(source)
    
    if not player then return end
    
    local playerIdentifier = GetPlayerIdentifier(player)
    
    if Config.Framework == 'standalone' then
        -- Return mock messages for standalone
        local messages = {
            {
                id = 1,
                sender = "John Doe",
                message = "Hey, how are you doing?",
                timestamp = os.time() - 3600,
                read_status = 0
            },
            {
                id = 2,
                sender = "Jane Smith",
                message = "Meeting at 3 PM today",
                timestamp = os.time() - 1800,
                read_status = 1
            }
        }
        TriggerClientEvent('ac-tablet:client:receiveMessages', source, messages)
    else
        MySQL.query('SELECT * FROM ac_tablet_messages WHERE receiver = ? ORDER BY timestamp DESC LIMIT 50', {
            playerIdentifier
        }, function(result)
            TriggerClientEvent('ac-tablet:client:receiveMessages', source, result or {})
        end)
    end
end)

-- Banking System
RegisterNetEvent('ac-tablet:server:bankTransfer')
AddEventHandler('ac-tablet:server:bankTransfer', function(data)
    local source = source
    local sender = GetPlayerFromId(source)
    
    if not sender then return end
    
    local amount = tonumber(data.amount)
    local targetPlayer = nil
    
    -- Find target player
    for _, playerId in ipairs(GetPlayers()) do
        local player = GetPlayerFromId(tonumber(playerId))
        if player and GetPlayerName(player):lower():find(data.target:lower()) then
            targetPlayer = player
            break
        end
    end
    
    if not targetPlayer then
        TriggerClientEvent('ac-tablet:client:bankTransferResult', source, false, 'Player not found', GetPlayerBankMoney(sender))
        return
    end
    
    if amount <= 0 or amount > Config.Banking.maxTransferAmount then
        TriggerClientEvent('ac-tablet:client:bankTransferResult', source, false, 'Invalid amount', GetPlayerBankMoney(sender))
        return
    end
    
    local senderBankMoney = GetPlayerBankMoney(sender)
    if senderBankMoney < amount then
        TriggerClientEvent('ac-tablet:client:bankTransferResult', source, false, 'Insufficient funds', senderBankMoney)
        return
    end
    
    -- Perform transfer
    RemovePlayerBankMoney(sender, amount)
    AddPlayerBankMoney(targetPlayer, amount)
    
    local newBalance = GetPlayerBankMoney(sender)
    
    -- Log transactions
    if Config.Framework ~= 'standalone' then
        local senderIdentifier = GetPlayerIdentifier(sender)
        local targetIdentifier = GetPlayerIdentifier(targetPlayer)
        
        MySQL.execute('INSERT INTO ac_tablet_bank_transactions (player_identifier, transaction_type, amount, description) VALUES (?, ?, ?, ?)', {
            senderIdentifier, 'transfer_out', amount, 'Transfer to ' .. GetPlayerName(targetPlayer)
        })
        
        MySQL.execute('INSERT INTO ac_tablet_bank_transactions (player_identifier, transaction_type, amount, description) VALUES (?, ?, ?, ?)', {
            targetIdentifier, 'transfer_in', amount, 'Transfer from ' .. GetPlayerName(sender)
        })
    end
    
    -- Notify both players
    TriggerClientEvent('ac-tablet:client:bankTransferResult', source, true, 'Transfer successful', newBalance)
    TriggerClientEvent('ac-tablet:client:notify', GetPlayerServerId(targetPlayer), 'success', 'Received $' .. amount .. ' from ' .. GetPlayerName(sender))
end)

RegisterNetEvent('ac-tablet:server:getBankTransactions')
AddEventHandler('ac-tablet:server:getBankTransactions', function()
    local source = source
    local player = GetPlayerFromId(source)
    
    if not player then return end
    
    local playerIdentifier = GetPlayerIdentifier(player)
    
    if Config.Framework == 'standalone' then
        -- Return mock transactions for standalone
        local transactions = {
            {
                id = 1,
                transaction_type = 'transfer_in',
                amount = 5000,
                description = 'Transfer from John Doe',
                timestamp = os.time() - 7200
            },
            {
                id = 2,
                transaction_type = 'transfer_out',
                amount = 2500,
                description = 'Transfer to Jane Smith',
                timestamp = os.time() - 3600
            }
        }
        TriggerClientEvent('ac-tablet:client:bankTransactions', source, transactions)
    else
        MySQL.query('SELECT * FROM ac_tablet_bank_transactions WHERE player_identifier = ? ORDER BY timestamp DESC LIMIT 20', {
            playerIdentifier
        }, function(result)
            TriggerClientEvent('ac-tablet:client:bankTransactions', source, result or {})
        end)
    end
end)
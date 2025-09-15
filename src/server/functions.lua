-- Vehicle Management
RegisterNetEvent('ac-tablet:server:getVehicleData')
AddEventHandler('ac-tablet:server:getVehicleData', function()
    local source = source
    local player = GetPlayerFromId(source)
    
    if not player then return end
    
    local playerIdentifier = GetPlayerIdentifier(player)
    local vehicles = {}
    
    if Config.Framework == 'esx' then
        MySQL.query('SELECT * FROM owned_vehicles WHERE owner = ?', {playerIdentifier}, function(result)
            for _, vehicle in ipairs(result or {}) do
                local vehicleData = json.decode(vehicle.vehicle)
                table.insert(vehicles, {
                    plate = vehicle.plate,
                    model = vehicleData.model or 'Unknown',
                    stored = vehicle.stored == 1,
                    garage = vehicle.garage or 'Legion Square',
                    impound = vehicle.impound == 1
                })
            end
            TriggerClientEvent('ac-tablet:client:vehicleData', source, vehicles)
        end)
    elseif Config.Framework == 'qbcore' then
        MySQL.query('SELECT * FROM player_vehicles WHERE citizenid = ?', {playerIdentifier}, function(result)
            for _, vehicle in ipairs(result or {}) do
                table.insert(vehicles, {
                    plate = vehicle.plate,
                    model = vehicle.vehicle,
                    stored = vehicle.state == 1,
                    garage = vehicle.garage or 'Legion Square',
                    impound = vehicle.state == 2
                })
            end
            TriggerClientEvent('ac-tablet:client:vehicleData', source, vehicles)
        end)
    else
        -- Standalone mock data
        vehicles = {
            {
                plate = 'ABC123',
                model = 'Adder',
                stored = true,
                garage = 'Legion Square',
                impound = false
            },
            {
                plate = 'XYZ789',
                model = 'Zentorno',
                stored = false,
                garage = 'Legion Square',
                impound = false
            }
        }
        TriggerClientEvent('ac-tablet:client:vehicleData', source, vehicles)
    end
end)

-- Property Management
RegisterNetEvent('ac-tablet:server:getPropertyData')
AddEventHandler('ac-tablet:server:getPropertyData', function()
    local source = source
    local player = GetPlayerFromId(source)
    
    if not player then return end
    
    local playerIdentifier = GetPlayerIdentifier(player)
    local properties = {}
    
    if Config.Framework == 'esx' then
        -- Check for esx_property or similar
        if GetResourceState('esx_property') == 'started' then
            MySQL.query('SELECT * FROM properties WHERE owner = ?', {playerIdentifier}, function(result)
                for _, property in ipairs(result or {}) do
                    table.insert(properties, {
                        name = property.name,
                        label = property.label,
                        value = property.price,
                        rented = property.rented == 1
                    })
                end
                TriggerClientEvent('ac-tablet:client:propertyData', source, properties)
            end)
        else
            TriggerClientEvent('ac-tablet:client:propertyData', source, {})
        end
    elseif Config.Framework == 'qbcore' then
        -- Check for qb-houses or similar
        if GetResourceState('qb-houses') == 'started' then
            MySQL.query('SELECT * FROM player_houses WHERE citizenid = ?', {playerIdentifier}, function(result)
                for _, house in ipairs(result or {}) do
                    table.insert(properties, {
                        name = house.house,
                        label = house.label or house.house,
                        value = house.price or 0,
                        rented = false
                    })
                end
                TriggerClientEvent('ac-tablet:client:propertyData', source, properties)
            end)
        else
            TriggerClientEvent('ac-tablet:client:propertyData', source, {})
        end
    else
        -- Standalone mock data
        properties = {
            {
                name = 'apartment_1',
                label = 'Downtown Apartment',
                value = 125000,
                rented = false
            },
            {
                name = 'house_1',
                label = 'Vinewood Hills House',
                value = 450000,
                rented = false
            }
        }
        TriggerClientEvent('ac-tablet:client:propertyData', source, properties)
    end
end)

-- Police MDT
RegisterNetEvent('ac-tablet:server:policeMDTSearch')
AddEventHandler('ac-tablet:server:policeMDTSearch', function(data)
    local source = source
    local player = GetPlayerFromId(source)
    
    if not player then return end
    
    -- Check if player is police
    local isPolice = false
    if Config.Framework == 'esx' then
        isPolice = player.job.name == 'police'
    elseif Config.Framework == 'qbcore' then
        isPolice = player.PlayerData.job.name == 'police'
    end
    
    if not isPolice then
        TriggerClientEvent('ac-tablet:client:notify', source, 'error', 'Access denied')
        return
    end
    
    local results = {}
    
    if data.type == 'person' then
        -- Search for person by name
        local searchTerm = data.query:lower()
        
        for _, playerId in ipairs(GetPlayers()) do
            local targetPlayer = GetPlayerFromId(tonumber(playerId))
            if targetPlayer then
                local playerName = GetPlayerName(targetPlayer):lower()
                if playerName:find(searchTerm) then
                    table.insert(results, {
                        type = 'person',
                        name = GetPlayerName(targetPlayer),
                        id = GetPlayerIdentifier(targetPlayer),
                        status = 'Online'
                    })
                end
            end
        end
    elseif data.type == 'vehicle' then
        -- Search for vehicle by plate
        table.insert(results, {
            type = 'vehicle',
            plate = data.query:upper(),
            model = 'Unknown',
            owner = 'Database lookup required',
            status = 'Unknown'
        })
    end
    
    TriggerClientEvent('ac-tablet:client:policeMDTResults', source, results)
end)

-- Job Management
RegisterNetEvent('ac-tablet:server:getJobData')
AddEventHandler('ac-tablet:server:getJobData', function()
    local source = source
    local player = GetPlayerFromId(source)
    
    if not player then return end
    
    local jobData = {
        currentJob = 'Unknown',
        onDuty = false,
        workTime = 0,
        salary = 0,
        availableJobs = {}
    }
    
    if Config.Framework == 'esx' then
        jobData.currentJob = player.job.label
        jobData.salary = player.job.grade_salary or 0
        jobData.onDuty = true -- ESX doesn't have duty system by default
    elseif Config.Framework == 'qbcore' then
        jobData.currentJob = player.PlayerData.job.label
        jobData.salary = player.PlayerData.job.payment or 0
        jobData.onDuty = player.PlayerData.job.onduty or false
    else
        jobData = {
            currentJob = 'Civilian',
            onDuty = false,
            workTime = 120,
            salary = 15,
            availableJobs = {
                'Taxi Driver',
                'Delivery Driver',
                'Mechanic',
                'Store Clerk'
            }
        }
    end
    
    TriggerClientEvent('ac-tablet:client:jobData', source, jobData)
end)

RegisterNetEvent('ac-tablet:server:clockInOut')
AddEventHandler('ac-tablet:server:clockInOut', function(data)
    local source = source
    local player = GetPlayerFromId(source)
    
    if not player then return end
    
    if Config.Framework == 'qbcore' then
        if data.clockIn then
            player.Functions.SetJobDuty(true)
            TriggerClientEvent('ac-tablet:client:notify', source, 'success', 'Clocked in')
        else
            player.Functions.SetJobDuty(false)
            TriggerClientEvent('ac-tablet:client:notify', source, 'success', 'Clocked out')
        end
    else
        TriggerClientEvent('ac-tablet:client:notify', source, 'info', 'Duty system not available')
    end
end)

-- Organization Management
RegisterNetEvent('ac-tablet:server:getOrganizationData')
AddEventHandler('ac-tablet:server:getOrganizationData', function()
    local source = source
    local player = GetPlayerFromId(source)
    
    if not player then return end
    
    -- Mock organization data - replace with actual organization system
    local orgData = {
        currentOrg = 'None',
        rank = 'N/A',
        members = {},
        permissions = {}
    }
    
    TriggerClientEvent('ac-tablet:client:organizationData', source, orgData)
end)

-- Settings Management
RegisterNetEvent('ac-tablet:server:getSettings')
AddEventHandler('ac-tablet:server:getSettings', function()
    local source = source
    local player = GetPlayerFromId(source)
    
    if not player then return end
    
    local playerIdentifier = GetPlayerIdentifier(player)
    
    if Config.Framework == 'standalone' then
        local defaultSettings = {
            notifications = true,
            sound = true,
            theme = 'dark',
            language = 'en'
        }
        TriggerClientEvent('ac-tablet:client:settingsData', source, defaultSettings)
    else
        MySQL.query('SELECT settings FROM ac_tablet_settings WHERE player_identifier = ?', {playerIdentifier}, function(result)
            local settings = {
                notifications = true,
                sound = true,
                theme = 'dark',
                language = 'en'
            }
            
            if result[1] and result[1].settings then
                local userSettings = json.decode(result[1].settings)
                for k, v in pairs(userSettings) do
                    settings[k] = v
                end
            end
            
            TriggerClientEvent('ac-tablet:client:settingsData', source, settings)
        end)
    end
end)

RegisterNetEvent('ac-tablet:server:updateSettings')
AddEventHandler('ac-tablet:server:updateSettings', function(settings)
    local source = source
    local player = GetPlayerFromId(source)
    
    if not player then return end
    
    local playerIdentifier = GetPlayerIdentifier(player)
    
    if Config.Framework ~= 'standalone' then
        MySQL.execute('INSERT INTO ac_tablet_settings (player_identifier, settings) VALUES (?, ?) ON DUPLICATE KEY UPDATE settings = ?', {
            playerIdentifier, json.encode(settings), json.encode(settings)
        }, function(result)
            TriggerClientEvent('ac-tablet:client:notify', source, 'success', 'Settings saved')
        end)
    else
        TriggerClientEvent('ac-tablet:client:notify', source, 'success', 'Settings saved (standalone mode)')
    end
end)

-- Utility Commands (for development)
RegisterCommand('tablet', function(source, args, rawCommand)
    TriggerClientEvent('ac-tablet:client:notify', source, 'info', 'Use F6 to open tablet or /opentablet command')
end, false)

RegisterCommand('opentablet', function(source, args, rawCommand)
    TriggerClientEvent('ac-tablet:client:notify', source, 'info', 'Opening tablet...')
    exports['ac-tablet']:OpenTablet()
end, false)

-- Admin Commands
RegisterCommand('tabletto', function(source, args, rawCommand)
    if source == 0 then -- Server console
        local targetId = tonumber(args[1])
        if targetId then
            TriggerClientEvent('ac-tablet:client:notify', targetId, 'info', 'Admin opened your tablet')
            -- Open tablet for target player
        end
    end
end, true)
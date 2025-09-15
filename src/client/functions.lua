-- NUI Callbacks

-- Close tablet callback
RegisterNUICallback('closeTablet', function(data, cb)
    CloseTablet()
    cb('ok')
end)

-- Get player data callback
RegisterNUICallback('getPlayerData', function(data, cb)
    cb(GetPlayerTabletData())
end)

-- Send message callback
RegisterNUICallback('sendMessage', function(data, cb)
    TriggerServerEvent('ac-tablet:server:sendMessage', data)
    cb('ok')
end)

-- Get messages callback
RegisterNUICallback('getMessages', function(data, cb)
    TriggerServerEvent('ac-tablet:server:getMessages')
    cb('ok')
end)

-- Banking transfer callback
RegisterNUICallback('bankTransfer', function(data, cb)
    TriggerServerEvent('ac-tablet:server:bankTransfer', data)
    cb('ok')
end)

-- Get bank transactions callback
RegisterNUICallback('getBankTransactions', function(data, cb)
    TriggerServerEvent('ac-tablet:server:getBankTransactions')
    cb('ok')
end)

-- Set GPS waypoint callback
RegisterNUICallback('setWaypoint', function(data, cb)
    SetNewWaypoint(data.x, data.y)
    TriggerEvent('ac-tablet:client:notify', 'success', 'Waypoint set on map')
    cb('ok')
end)

-- Get vehicle data callback
RegisterNUICallback('getVehicleData', function(data, cb)
    TriggerServerEvent('ac-tablet:server:getVehicleData')
    cb('ok')
end)

-- Get property data callback
RegisterNUICallback('getPropertyData', function(data, cb)
    TriggerServerEvent('ac-tablet:server:getPropertyData')
    cb('ok')
end)

-- Police MDT search callback
RegisterNUICallback('policeMDTSearch', function(data, cb)
    if PlayerData.job and PlayerData.job.name == 'police' then
        TriggerServerEvent('ac-tablet:server:policeMDTSearch', data)
    else
        TriggerEvent('ac-tablet:client:notify', 'error', 'Access denied: Police only')
    end
    cb('ok')
end)

-- Job management callbacks
RegisterNUICallback('getJobData', function(data, cb)
    TriggerServerEvent('ac-tablet:server:getJobData')
    cb('ok')
end)

RegisterNUICallback('clockInOut', function(data, cb)
    TriggerServerEvent('ac-tablet:server:clockInOut', data)
    cb('ok')
end)

-- Organization callbacks
RegisterNUICallback('getOrganizationData', function(data, cb)
    TriggerServerEvent('ac-tablet:server:getOrganizationData')
    cb('ok')
end)

-- Settings callbacks
RegisterNUICallback('updateSettings', function(data, cb)
    TriggerServerEvent('ac-tablet:server:updateSettings', data)
    cb('ok')
end)

RegisterNUICallback('getSettings', function(data, cb)
    TriggerServerEvent('ac-tablet:server:getSettings')
    cb('ok')
end)

-- Network Events

-- Receive messages
RegisterNetEvent('ac-tablet:client:receiveMessages')
AddEventHandler('ac-tablet:client:receiveMessages', function(messages)
    SendNUIMessage({
        type = 'updateMessages',
        messages = messages
    })
end)

-- Receive new message
RegisterNetEvent('ac-tablet:client:newMessage')
AddEventHandler('ac-tablet:client:newMessage', function(message)
    SendNUIMessage({
        type = 'newMessage',
        message = message
    })
    
    -- Show notification if tablet is closed
    if not isTabletOpen then
        TriggerEvent('ac-tablet:client:notify', 'info', 'New message from ' .. message.sender)
    end
end)

-- Bank transaction result
RegisterNetEvent('ac-tablet:client:bankTransferResult')
AddEventHandler('ac-tablet:client:bankTransferResult', function(success, message, newBalance)
    SendNUIMessage({
        type = 'bankTransferResult',
        success = success,
        message = message,
        newBalance = newBalance
    })
end)

-- Bank transactions data
RegisterNetEvent('ac-tablet:client:bankTransactions')
AddEventHandler('ac-tablet:client:bankTransactions', function(transactions)
    SendNUIMessage({
        type = 'updateBankTransactions',
        transactions = transactions
    })
end)

-- Vehicle data
RegisterNetEvent('ac-tablet:client:vehicleData')
AddEventHandler('ac-tablet:client:vehicleData', function(vehicles)
    SendNUIMessage({
        type = 'updateVehicleData',
        vehicles = vehicles
    })
end)

-- Property data
RegisterNetEvent('ac-tablet:client:propertyData')
AddEventHandler('ac-tablet:client:propertyData', function(properties)
    SendNUIMessage({
        type = 'updatePropertyData',
        properties = properties
    })
end)

-- Police MDT results
RegisterNetEvent('ac-tablet:client:policeMDTResults')
AddEventHandler('ac-tablet:client:policeMDTResults', function(results)
    SendNUIMessage({
        type = 'updatePoliceMDTResults',
        results = results
    })
end)

-- Job data
RegisterNetEvent('ac-tablet:client:jobData')
AddEventHandler('ac-tablet:client:jobData', function(jobData)
    SendNUIMessage({
        type = 'updateJobData',
        jobData = jobData
    })
end)

-- Organization data
RegisterNetEvent('ac-tablet:client:organizationData')
AddEventHandler('ac-tablet:client:organizationData', function(orgData)
    SendNUIMessage({
        type = 'updateOrganizationData',
        orgData = orgData
    })
end)

-- Settings data
RegisterNetEvent('ac-tablet:client:settingsData')
AddEventHandler('ac-tablet:client:settingsData', function(settings)
    SendNUIMessage({
        type = 'updateSettings',
        settings = settings
    })
end)

-- Notification system
RegisterNetEvent('ac-tablet:client:notify')
AddEventHandler('ac-tablet:client:notify', function(type, message)
    SendNUIMessage({
        type = 'notification',
        notificationType = type,
        message = message
    })
end)

-- Update player data when it changes
Citizen.CreateThread(function()
    while true do
        Citizen.Wait(30000) -- Update every 30 seconds
        if isTabletOpen then
            SendNUIMessage({
                type = 'updatePlayerData',
                playerData = GetPlayerTabletData()
            })
        end
    end
end)
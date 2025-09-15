local ESX = nil
local QBCore = nil
local PlayerData = {}
local isTabletOpen = false
local tabletAnimDict = "amb@world_human_tablet@male@pc@idle_a"
local tabletAnim = "idle_a"
local tabletProp = nil

-- Framework Detection and Initialization
Citizen.CreateThread(function()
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
        while ESX.GetPlayerData().job == nil do
            Citizen.Wait(10)
        end
        PlayerData = ESX.GetPlayerData()
        
        RegisterNetEvent('esx:playerLoaded')
        AddEventHandler('esx:playerLoaded', function(xPlayer)
            PlayerData = xPlayer
        end)
        
        RegisterNetEvent('esx:setJob')
        AddEventHandler('esx:setJob', function(job)
            PlayerData.job = job
        end)
        
    elseif Config.Framework == 'qbcore' then
        QBCore = exports['qb-core']:GetCoreObject()
        PlayerData = QBCore.Functions.GetPlayerData()
        
        RegisterNetEvent('QBCore:Client:OnPlayerLoaded')
        AddEventHandler('QBCore:Client:OnPlayerLoaded', function()
            PlayerData = QBCore.Functions.GetPlayerData()
        end)
        
        RegisterNetEvent('QBCore:Client:OnJobUpdate')
        AddEventHandler('QBCore:Client:OnJobUpdate', function(JobInfo)
            PlayerData.job = JobInfo
        end)
    end
end)

-- Key Mapping
RegisterKeyMapping('open_tablet', 'Open AC Tablet', 'keyboard', Config.Tablet.openKey)

-- Command to open tablet
RegisterCommand('open_tablet', function()
    ToggleTablet()
end, false)

-- Main tablet toggle function
function ToggleTablet()
    if isTabletOpen then
        CloseTablet()
    else
        OpenTablet()
    end
end

-- Open tablet function
function OpenTablet()
    if isTabletOpen then return end
    
    -- Check if player is in a vehicle and driving
    local ped = PlayerPedId()
    if IsPedInAnyVehicle(ped, false) and GetPedInVehicleSeat(GetVehiclePedIsIn(ped, false), -1) == ped then
        TriggerEvent('ac-tablet:client:notify', 'error', 'Cannot use tablet while driving!')
        return
    end
    
    -- Check job restrictions
    if PlayerData.job and table.contains(Config.Tablet.restrictedJobs, PlayerData.job.name) then
        TriggerEvent('ac-tablet:client:notify', 'error', 'Your job does not allow tablet usage!')
        return
    end
    
    isTabletOpen = true
    
    -- Load animation
    RequestAnimDict(tabletAnimDict)
    while not HasAnimDictLoaded(tabletAnimDict) do
        Citizen.Wait(100)
    end
    
    -- Create tablet prop
    local coords = GetEntityCoords(ped)
    tabletProp = CreateObject(GetHashKey("prop_cs_tablet"), coords.x, coords.y, coords.z, true, true, true)
    AttachEntityToEntity(tabletProp, ped, GetPedBoneIndex(ped, 60309), 0.03, 0.002, -0.0, 10.0, 160.0, 0.0, true, true, false, true, 1, true)
    
    -- Play animation
    TaskPlayAnim(ped, tabletAnimDict, tabletAnim, 8.0, 8.0, -1, 50, 0, false, false, false)
    
    -- Disable certain controls
    Citizen.CreateThread(function()
        while isTabletOpen do
            Citizen.Wait(0)
            DisableControlAction(0, 1, true) -- LookLeftRight
            DisableControlAction(0, 2, true) -- LookUpDown
            DisableControlAction(0, 24, true) -- Attack
            DisableControlAction(0, 257, true) -- Attack2
            DisableControlAction(0, 25, true) -- Aim
            DisableControlAction(0, 263, true) -- MeleeAttack1
            DisableControlAction(0, 37, true) -- SelectWeapon
            DisableControlAction(0, 47, true) -- Detonate
            DisableControlAction(0, 264, true) -- MeleeAttack2
            DisableControlAction(0, 140, true) -- MeleeAttackLight
            DisableControlAction(0, 141, true) -- MeleeAttackHeavy
            DisableControlAction(0, 142, true) -- MeleeAttackAlternate
            DisableControlAction(0, 143, true) -- MeleeBlock
        end
    end)
    
    -- Open NUI
    SetNuiFocus(true, true)
    SendNUIMessage({
        type = 'openTablet',
        playerData = GetPlayerTabletData()
    })
    
    TriggerEvent('ac-tablet:client:notify', 'success', 'Tablet opened')
end

-- Close tablet function
function CloseTablet()
    if not isTabletOpen then return end
    
    isTabletOpen = false
    local ped = PlayerPedId()
    
    -- Stop animation
    ClearPedTasks(ped)
    
    -- Remove tablet prop
    if tabletProp then
        DeleteObject(tabletProp)
        tabletProp = nil
    end
    
    -- Close NUI
    SetNuiFocus(false, false)
    SendNUIMessage({
        type = 'closeTablet'
    })
    
    TriggerEvent('ac-tablet:client:notify', 'info', 'Tablet closed')
end

-- Get player data for tablet
function GetPlayerTabletData()
    local ped = PlayerPedId()
    local coords = GetEntityCoords(ped)
    local vehicle = GetVehiclePedIsIn(ped, true)
    local playerData = {}
    
    if Config.Framework == 'esx' and PlayerData then
        playerData = {
            name = PlayerData.name or "Unknown",
            job = PlayerData.job.label or "Unemployed",
            grade = PlayerData.job.grade_label or "N/A",
            money = PlayerData.money or 0,
            bank = PlayerData.accounts and PlayerData.accounts[2] and PlayerData.accounts[2].money or 0,
            identifier = PlayerData.identifier
        }
    elseif Config.Framework == 'qbcore' and PlayerData then
        playerData = {
            name = PlayerData.charinfo.firstname .. " " .. PlayerData.charinfo.lastname,
            job = PlayerData.job.label or "Unemployed",
            grade = PlayerData.job.grade.name or "N/A",
            money = PlayerData.money.cash or 0,
            bank = PlayerData.money.bank or 0,
            identifier = PlayerData.citizenid
        }
    else
        -- Standalone mode
        playerData = {
            name = GetPlayerName(PlayerId()),
            job = "Civilian",
            grade = "N/A",
            money = 1500,
            bank = 25000,
            identifier = "standalone_" .. GetPlayerServerId(PlayerId())
        }
    end
    
    -- Add location data
    playerData.location = {
        x = coords.x,
        y = coords.y,
        z = coords.z,
        street = GetStreetNameAtCoord(coords.x, coords.y, coords.z)
    }
    
    -- Add vehicle data if in vehicle
    if vehicle and vehicle ~= 0 then
        playerData.vehicle = {
            model = GetDisplayNameFromVehicleModel(GetEntityModel(vehicle)),
            plate = GetVehicleNumberPlateText(vehicle),
            fuel = GetVehicleFuelLevel(vehicle),
            engine = GetVehicleEngineHealth(vehicle) / 10,
            body = GetVehicleBodyHealth(vehicle) / 10
        }
    end
    
    return playerData
end

-- Utility function
function table.contains(table, element)
    for _, value in pairs(table) do
        if value == element then
            return true
        end
    end
    return false
end

-- Exports
exports('OpenTablet', OpenTablet)
exports('CloseTablet', CloseTablet)
exports('IsTabletOpen', function() return isTabletOpen end)

-- Clean up on resource stop
AddEventHandler('onResourceStop', function(resourceName)
    if resourceName == GetCurrentResourceName() then
        if isTabletOpen then
            CloseTablet()
        end
    end
end)
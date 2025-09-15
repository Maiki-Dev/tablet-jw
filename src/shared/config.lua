Config = {}

-- Framework Configuration
Config.Framework = 'auto' -- 'esx', 'qbcore', 'auto', or 'standalone'

-- Tablet Configuration
Config.Tablet = {
    -- Animation settings
    animationTime = 1000, -- milliseconds
    
    -- Key bindings
    openKey = 'F6', -- Key to open tablet
    
    -- Permissions
    restrictedJobs = {}, -- Jobs that cannot use tablet: {'police', 'ambulance'}
    
    -- Features
    enableGPS = true,
    enableBanking = true,
    enableMessages = true,
    enableApps = true
}

-- Banking Configuration
Config.Banking = {
    startingBalance = 5000,
    maxTransferAmount = 50000,
    transferCooldown = 5 -- seconds
}

-- Messages Configuration
Config.Messages = {
    maxMessageLength = 500,
    deleteAfterDays = 30,
    enableGroupMessages = true
}

-- GPS/Map Configuration
Config.GPS = {
    enableWaypoints = true,
    enablePlayerTracking = false, -- Only for authorized jobs
    enableVehicleTracking = true
}

-- Applications Configuration
Config.Apps = {
    ['garage'] = {
        enabled = true,
        icon = 'car',
        label = 'Garage',
        permission = nil
    },
    ['properties'] = {
        enabled = true,
        icon = 'home',
        label = 'Properties',
        permission = nil
    },
    ['police_mdt'] = {
        enabled = true,
        icon = 'shield',
        label = 'Police MDT',
        permission = 'police'
    },
    ['jobs'] = {
        enabled = true,
        icon = 'briefcase',
        label = 'Jobs',
        permission = nil
    },
    ['organizations'] = {
        enabled = true,
        icon = 'users',
        label = 'Organizations',
        permission = nil
    }
}

-- Notification Settings
Config.Notifications = {
    position = 'top-right',
    timeout = 5000
}
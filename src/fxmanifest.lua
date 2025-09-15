fx_version 'cerulean'
game 'gta5'

author 'AC CORE'
description 'AC CORE Tablet System for FiveM'
version '1.0.0'

-- NUI Configuration
ui_page 'nui://ac-tablet/index.html'

-- Client Scripts
client_scripts {
    'client/main.lua',
    'client/functions.lua'
}

-- Server Scripts
server_scripts {
    'server/main.lua',
    'server/functions.lua'
}

-- Shared Scripts
shared_scripts {
    'shared/config.lua'
}

-- Files for NUI
files {
    'nui/**/*'
}

-- Dependencies (optional - uncomment based on your framework)
-- dependencies {
--     'es_extended',  -- For ESX
--     'qb-core'       -- For QB-Core
-- }

-- Exports
exports {
    'OpenTablet',
    'CloseTablet',
    'IsTabletOpen'
}
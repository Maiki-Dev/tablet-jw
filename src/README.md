# AC CORE Tablet System for FiveM

A modern, minimalist tablet interface for FiveM servers with support for ESX, QB-Core, and standalone modes.

## Features

- **Modern UI Design**: Gaming aesthetic with teal/purple color scheme
- **Framework Support**: ESX, QB-Core, and standalone modes
- **Real-time Data**: Live player information, job status, bank balance
- **Messaging System**: Send and receive messages between players
- **Banking Integration**: Transfer money, view transactions
- **Vehicle Management**: View owned vehicles, garage status
- **Property System**: Manage owned properties
- **Police MDT**: Law enforcement database access
- **Job Management**: Clock in/out, view work information
- **GPS/Map Integration**: Set waypoints, view locations
- **Settings**: Customizable user preferences

## Installation

### 1. Download and Setup

1. Download the resource and place it in your `resources` folder
2. Rename the folder to `ac-tablet`
3. Copy the built React app files to `resources/ac-tablet/nui/`

### 2. Database Setup (ESX/QB-Core only)

The resource will automatically create the required database tables:
- `ac_tablet_messages`
- `ac_tablet_bank_transactions` 
- `ac_tablet_settings`

### 3. Resource Configuration

Edit `shared/config.lua` to configure:

```lua
Config.Framework = 'auto' -- 'esx', 'qbcore', 'auto', or 'standalone'
Config.Tablet.openKey = 'F6' -- Key to open tablet
```

### 4. Server Configuration

Add to your `server.cfg`:

```
ensure ac-tablet
```

## Usage

### For Players

- Press **F6** to open/close the tablet
- Use `/tablet` for help
- Use `/opentablet` as alternative command

### For Administrators

- Use `/tabletto [playerid]` from server console to open tablet for specific player

## Framework Integration

### ESX Integration
- Automatically detects ESX framework
- Uses player job, money, and vehicle data
- Integrates with banking system

### QB-Core Integration  
- Automatically detects QB-Core framework
- Supports duty system
- Uses citizen ID and character data

### Standalone Mode
- Works without any framework
- Uses mock data for demonstration
- Perfect for testing and development

## File Structure

```
ac-tablet/
├── fxmanifest.lua          # Resource manifest
├── shared/
│   └── config.lua          # Configuration file
├── client/
│   ├── main.lua           # Main client script
│   └── functions.lua      # Client functions and callbacks
├── server/
│   ├── main.lua           # Main server script
│   └── functions.lua      # Server functions and events
└── nui/                   # React app files
    ├── index.html
    ├── assets/
    └── ...
```

## NUI Development

The tablet UI is built with React and Tailwind CSS. To modify the interface:

1. Edit the React components in the development environment
2. Build the production version
3. Copy the built files to `nui/` folder

### Key React Components

- `App.tsx` - Main application with NUI communication
- `tablet-home.tsx` - Home screen with quick actions
- `tablet-messages.tsx` - Messaging system
- `tablet-wallet.tsx` - Banking interface
- `tablet-map.tsx` - GPS and mapping
- `tablet-apps.tsx` - Application launcher
- `tablet-settings.tsx` - User preferences

## Configuration Options

### Basic Settings
```lua
Config.Tablet = {
    openKey = 'F6',
    restrictedJobs = {'police'}, -- Jobs that cannot use tablet
    enableGPS = true,
    enableBanking = true,
    enableMessages = true
}
```

### Banking Settings
```lua
Config.Banking = {
    startingBalance = 5000,
    maxTransferAmount = 50000,
    transferCooldown = 5 -- seconds
}
```

### Application Settings
```lua
Config.Apps = {
    ['police_mdt'] = {
        enabled = true,
        permission = 'police' -- Job requirement
    }
}
```

## API Reference

### Client Exports

```lua
-- Open tablet
exports['ac-tablet']:OpenTablet()

-- Close tablet  
exports['ac-tablet']:CloseTablet()

-- Check if tablet is open
local isOpen = exports['ac-tablet']:IsTabletOpen()
```

### Server Events

```lua
-- Send message to player
TriggerClientEvent('ac-tablet:client:newMessage', playerId, messageData)

-- Update player data
TriggerClientEvent('ac-tablet:client:updatePlayerData', playerId, playerData)

-- Send notification
TriggerClientEvent('ac-tablet:client:notify', playerId, 'success', 'Message here')
```

## Troubleshooting

### Common Issues

1. **Tablet won't open**
   - Check console for JavaScript errors
   - Ensure NUI files are properly placed
   - Verify framework detection

2. **Database errors**
   - Ensure MySQL/oxmysql is running
   - Check database permissions
   - Verify table creation

3. **Framework not detected**
   - Set `Config.Framework` manually
   - Ensure framework resource is started first
   - Check resource dependencies

### Debug Mode

Enable debug mode by adding to your server console:
```
setr ac_tablet_debug true
```

## Dependencies

### Required
- FiveM Server
- oxmysql (for ESX/QB-Core database features)

### Optional  
- ESX Framework
- QB-Core Framework
- esx_property (for property management)
- qb-houses (for QB-Core house system)

## Support

For support and updates:
- Check the GitHub repository
- Join our Discord server
- Contact AC CORE development team

## License

This resource is licensed under MIT License. See LICENSE file for details.

## Credits

Developed by AC CORE Development Team
UI Framework: React + Tailwind CSS
Icons: Lucide React
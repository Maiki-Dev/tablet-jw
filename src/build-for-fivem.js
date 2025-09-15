#!/usr/bin/env node

/**
 * Build script for FiveM NUI integration
 * This script helps prepare the React app for FiveM usage
 */

const fs = require('fs');
const path = require('path');

console.log('🚀 Building AC Tablet for FiveM...');

// Create NUI directory structure
const nuiDir = path.join(__dirname, 'nui');
if (!fs.existsSync(nuiDir)) {
    fs.mkdirSync(nuiDir, { recursive: true });
}

// Create basic HTML file for NUI
const htmlContent = `<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>AC Tablet</title>
    <link rel="stylesheet" href="./assets/index.css">
    <style>
        body {
            margin: 0;
            padding: 0;
            background: transparent;
            overflow: hidden;
        }
        
        #root {
            width: 100vw;
            height: 100vh;
        }
        
        /* Hide scrollbars but keep functionality */
        ::-webkit-scrollbar {
            width: 0px;
            background: transparent;
        }
    </style>
</head>
<body>
    <div id="root"></div>
    <script src="./assets/index.js"></script>
</body>
</html>`;

fs.writeFileSync(path.join(nuiDir, 'index.html'), htmlContent);

// Create assets directory
const assetsDir = path.join(nuiDir, 'assets');
if (!fs.existsSync(assetsDir)) {
    fs.mkdirSync(assetsDir, { recursive: true });
}

// Create a basic CSS file (this would be replaced by the actual build)
const cssContent = `/* AC Tablet CSS - This file should be replaced with your actual build output */
@import url('https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap');

* {
    box-sizing: border-box;
}

body {
    font-family: 'Inter', sans-serif;
    margin: 0;
    padding: 0;
    background: transparent;
}

/* Add your Tailwind CSS build output here */
`;

const jsContent = `/* AC Tablet JavaScript - This file should be replaced with your actual React build output */
console.log('AC Tablet NUI Loaded');

// Basic NUI ready message
if (window.GetParentResourceName) {
    console.log('FiveM NUI Environment Detected');
} else {
    console.log('Development Environment - NUI functions will not work');
}

/* Add your React build output here */
`;

fs.writeFileSync(path.join(assetsDir, 'index.css'), cssContent);
fs.writeFileSync(path.join(assetsDir, 'index.js'), jsContent);

console.log('✅ Basic NUI structure created!');
console.log('');
console.log('📝 Next steps:');
console.log('1. Build your React app for production');
console.log('2. Copy the built CSS file to nui/assets/index.css');
console.log('3. Copy the built JS file to nui/assets/index.js');
console.log('4. Ensure all imports and paths are correctly configured');
console.log('');
console.log('💡 For development with JuicyWD:');
console.log('1. Use the current React setup as-is');
console.log('2. The FiveM integration is ready in the Lua scripts');
console.log('3. The React app will automatically communicate with FiveM when deployed');
console.log('');
console.log('🎮 FiveM Resource is ready! Place the entire folder in your resources directory.');
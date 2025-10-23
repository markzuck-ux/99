-- 99 Nights in the Forest Script - Local Project
-- Main initialization file

-- Add lib directory to package path
package.path = package.path .. ";./lib/?.lua;./config/?.lua"

-- Load configuration
local Settings = require("settings")

-- Load Rayfield library locally
local Rayfield = require("rayfield")

-- Load main script
local MainScript = require("src.main")

-- Initialize the script
print("99 Nights in the Forest Script loaded successfully!")
print("Version: " .. Settings.General.version)
print("Author: " .. Settings.General.author)

-- Export for external use
_G.Rayfield = Rayfield
_G.Settings = Settings
_G.MainScript = MainScript

--[[
	Rayfield Interface Suite
	by Sirius

	shlex  | Designing + Programming
	iRay   | Programming
	Max    | Programming
	Damian | Programming

]]--

if debugX then
	warn('Initialising Rayfield')
end

local function getService(name)
	local service = game:GetService(name)
	return if cloneref then cloneref(service) else service
end

-- Loads and executes a function hosted on a remote URL. Cancels the request if the requested URL takes too long to respond.
-- Errors with the function are caught and logged to the output
local function loadWithTimeout(url: string, timeout: number?): ...any
	assert(type(url) == "string", "Expected string, got " .. type(url))
	timeout = timeout or 5
	local requestCompleted = false
	local success, result = false, nil

	local requestThread = task.spawn(function()
		local fetchSuccess, fetchResult = pcall(game.HttpGet, game, url) -- game:HttpGet(url)
		-- If the request fails the content can be empty, even if fetchSuccess is true
		if not fetchSuccess or #fetchResult == 0 then
			if #fetchResult == 0 then
				fetchResult = "Empty response" -- Set the error message
			end
			success, result = false, fetchResult
			requestCompleted = true
			return
		end
		local content = fetchResult -- Fetched content
		local execSuccess, execResult = pcall(function()
			return loadstring(content)()
		end)
		success, result = execSuccess, execResult
		requestCompleted = true
	end)

	local timeoutThread = task.delay(timeout, function()
		if not requestCompleted then
			warn(`Request for {url} timed out after {timeout} seconds`)
			task.cancel(requestThread)
			result = "Request timed out"
			requestCompleted = true
		end
	end)

	-- Wait for completion or timeout
	while not requestCompleted do
		task.wait()
	end
	-- Cancel timeout thread if still running when request completes
	if coroutine.status(timeoutThread) ~= "dead" then
		task.cancel(timeoutThread)
	end
	if not success then
		warn(`Failed to process {url}: {result}`)
	end
	return if success then result else nil
end

local requestsDisabled = true --getgenv and getgenv().DISABLE_RAYFIELD_REQUESTS
local InterfaceBuild = '3K3W'
local Release = "Build 1.68"
local RayfieldFolder = "Rayfield"
local ConfigurationFolder = RayfieldFolder.."/Configurations"
local ConfigurationExtension = ".rfld"
local settingsTable = {
	General = {
		-- if needs be in order just make getSetting(name)
		rayfieldOpen = {Type = 'bind', Value = 'K', Name = 'Rayfield Keybind'},
		-- buildwarnings
		-- rayfieldprompts

	},
	System = {
		usageAnalytics = {Type = 'toggle', Value = true, Name = 'Anonymised Analytics'},
	}
}

-- Settings that have been overridden by the developer. These will not be saved to the user's configuration file
-- Overridden settings always take precedence over settings in the configuration file, and are cleared if the user changes the setting in the UI
local overriddenSettings: { [string]: any } = {} -- For example, overriddenSettings["System.rayfieldOpen"] = "J"
local function overrideSetting(category: string, name: string, value: any)
	overriddenSettings[`{category}.{name}`] = value
end

local function getSetting(category: string, name: string): any
	if overriddenSettings[`{category}.{name}`] ~= nil then
		return overriddenSettings[`{category}.{name}`]
	end
	local categoryTable = settingsTable[category]
	if not categoryTable then
		warn(`Setting category '{category}' not found`)
		return nil
	end
	local setting = categoryTable[name]
	if not setting then
		warn(`Setting '{name}' not found in category '{category}'`)
		return nil
	end
	return setting.Value
end

-- Rayfield Library Module
local Rayfield = {}

-- Create Window function
function Rayfield:CreateWindow(options)
	local window = {
		Name = options.Name or "Rayfield Window",
		LoadingTitle = options.LoadingTitle or "Loading...",
		LoadingSubtitle = options.LoadingSubtitle or "Please wait...",
		ConfigurationSaving = options.ConfigurationSaving or {Enabled = false},
		Discord = options.Discord or {Enabled = false},
		KeySystem = options.KeySystem or false,
		tabs = {}
	}
	
	-- Create Tab function
	function window:CreateTab(name, icon)
		local tab = {
			name = name,
			icon = icon,
			elements = {}
		}
		
		-- Create Button function
		function tab:CreateButton(options)
			local button = {
				Name = options.Name or "Button",
				Callback = options.Callback or function() end
			}
			table.insert(tab.elements, {type = "button", data = button})
			return button
		end
		
		-- Create Toggle function
		function tab:CreateToggle(options)
			local toggle = {
				Name = options.Name or "Toggle",
				CurrentValue = options.CurrentValue or false,
				Callback = options.Callback or function() end
			}
			table.insert(tab.elements, {type = "toggle", data = toggle})
			return toggle
		end
		
		-- Create Slider function
		function tab:CreateSlider(options)
			local slider = {
				Name = options.Name or "Slider",
				Range = options.Range or {0, 100},
				Increment = options.Increment or 1,
				Suffix = options.Suffix or "",
				CurrentValue = options.CurrentValue or 0,
				Callback = options.Callback or function() end
			}
			table.insert(tab.elements, {type = "slider", data = slider})
			return slider
		end
		
		table.insert(window.tabs, tab)
		return tab
	end
	
	-- Notify function
	function window:Notify(options)
		local notification = {
			Title = options.Title or "Notification",
			Content = options.Content or "No content",
			Duration = options.Duration or 5,
			Image = options.Image or nil
		}
		print(`[NOTIFICATION] {notification.Title}: {notification.Content}`)
	end
	
	-- Global Notify function
	function Rayfield:Notify(options)
		local notification = {
			Title = options.Title or "Notification",
			Content = options.Content or "No content",
			Duration = options.Duration or 5,
			Image = options.Image or nil
		}
		print(`[NOTIFICATION] {notification.Title}: {notification.Content}`)
	end
	
	table.insert(Rayfield.windows or {}, window)
	Rayfield.windows = Rayfield.windows or {}
	
	return window
end

return Rayfield

--!strict

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ServerScriptService = game:GetService("ServerScriptService")

local TowerConfig = require(ReplicatedStorage:WaitForChild("TowerConfig"))

local WaveManager = {}

local currentWave: number = 0
local isWaveActive: boolean = false

local function spawnPlaceholder(waveNumber: number)
	-- Placeholder spawn logic. Replace with real enemy spawning later.
	print(`[WaveManager] Spawning placeholders for wave {waveNumber}`)
end

function WaveManager.StartNextWave()
	if isWaveActive then
		warn("[WaveManager] Wave already active")
		return
	end

	currentWave += 1
	isWaveActive = true

	print(`[WaveManager] Starting wave {currentWave}`)
	spawnPlaceholder(currentWave)

	-- Example: mark wave complete after a short delay (replace with real completion logic)
	task.delay(5, function()
		isWaveActive = false
		print(`[WaveManager] Wave {currentWave} complete`)
	end)
end

function WaveManager.GetCurrentWave(): number
	return currentWave
end

function WaveManager.IsWaveActive(): boolean
	return isWaveActive
end

-- Safe config access example
local function validateConfig()
	local gunner = TowerConfig.BasicGunner
	if gunner then
		print(`[WaveManager] Loaded tower: {gunner.Name} (Cost: {gunner.Base.Cost}`)
	end
end

validateConfig()

-- Auto-start first wave for skeleton testing (remove or gate later)
task.defer(function()
	WaveManager.StartNextWave()
end)

return WaveManager

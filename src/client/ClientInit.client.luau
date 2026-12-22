--!strict

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- Placeholder for UI / tower placement logic
print("[ClientInit] Client scripts loaded")

-- Example: wait for shared config if needed later
-- local TowerConfig = require(ReplicatedStorage:WaitForChild("TowerConfig"))

-- Ready for:
-- - Tower placement system
-- - HUD / wave UI
-- - Client-side input handling

--// chests autofarm and instant interact
local ProximityPromptService = game:GetService("ProximityPromptService")
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

local FolderName = "CHESTLOOTS SSSSSSS"
local LoopInterval = 0.5

local function GetRootPart()
	local Character = LocalPlayer.Character
	return Character and Character:FindFirstChild("HumanoidRootPart")
end

local function ProcessChests()
	local Folder = workspace:FindFirstChild(FolderName)
	if not Folder then
		return
	end

	local RootPart = GetRootPart()

	for _, Descendant in ipairs(Folder:GetDescendants()) do
		if Descendant:IsA("ProximityPrompt") then
			Descendant.HoldDuration = 0
			fireproximityprompt(Descendant)

		elseif Descendant:IsA("BasePart") and Descendant:FindFirstChild("TouchInterest") and RootPart then
			firetouchinterest(RootPart, Descendant, 0)
			firetouchinterest(RootPart, Descendant, 1)
		end
	end
end

ProximityPromptService.PromptButtonHoldBegan:Connect(function(Prompt)
	fireproximityprompt(Prompt)
end)

task.spawn(function()
	while task.wait(LoopInterval) do
		pcall(ProcessChests)
	end
end)

LocalPlayer.CharacterAdded:Connect(function()
	task.wait(1)
	pcall(ProcessChests)
end)

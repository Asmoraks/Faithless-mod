local Faithless = RegisterMod("Faithless mod", 1)

if not REPENTOGON then
	Isaac.DebugString("[FF WARNING]: REPENTOGON Required, MISSING!")

	Faithless:AddCallback(ModCallbacks.MC_POST_RENDER, function()
		Isaac.RenderText("REPENTOGON Required, MISSING!", 50, 50, 255, 255, 255, 1)
		Isaac.RenderText("Faithless mod needs REPENTOGON!", 50, 65, 255, 255, 255, 1)
	end)
	return
end
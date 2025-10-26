-----------------------------------
-- USA HEALTHCARE MOD BY ALADOS5 --
-----------------------------------

-- To customize the configuration parameters, check the config.lua file
-- This is the main code of the mod, if you find any bugs feel free to let me know!

require 'config'

boltsAddr = 0x009C32E8
hpAddr    = 0x010D7250

-- Function to replace the missing ratchet.bolts variable
function ratchet_bolts(amount)
	if amount == nil then
		bolts = bytestoint(Ratchetron:ReadMemory(GAME_PID, boltsAddr, 4))
	else
		Ratchetron:WriteMemory(GAME_PID, boltsAddr, 4, inttobytes(amount, 4))
		bolts = amount
	end
	
	return bolts
end

-- Function to replace the missing ratchet.health variable
function ratchet_health(amount)
	if amount == nil then
		health = bytestofloat(Ratchetron:ReadMemory(GAME_PID, hpAddr, 4))
	else
		Ratchetron:WriteMemory(GAME_PID, hpAddr, 4, floattobytes(amount, 4))
		health = amount
	end
	
	return health
end

-- Clamp parameter limits
function clampParameters()
	-- Minimum price: 0 bolts
	hp_price = math.floor(hp_price)
	if hp_price < 0 then
		hp_price = 0
	end
	
end

function OnLoad()
	prev_hp = ratchet_health()
	current_bolts = ratchet_bolts()
	totalRollback = 0
	
	clampParameters()
	
	print("Price per Nanotech: "..hp_price.." bolts")
	
	if unloadRollback then
		print("Will roll back bolts on unload")
	end
	
	print("Loaded!")
end

function OnTick(ticks)
	current_hp = ratchet_health()
	
	-- Precompute heal price
	delta = (current_hp-prev_hp)*hp_price
	
	if delta > 0 then
		current_bolts = ratchet_bolts()
		
		-- Not enough money to pay for the heal: remove additional health
		-- And correct delta to actual healed amount times price
		if current_bolts < delta then
			payable_hp = math.floor(current_bolts/hp_price)
			new_hp = math.max(prev_hp+payable_hp, 1)
			ratchet_health(new_hp)
			
			delta = payable_hp * hp_price
		end
		
		-- Apply charges
		ratchet_bolts(current_bolts - delta)
		totalRollback = totalRollback + delta

	end
	
	-- Refresh variables
	prev_hp = current_hp
end

function OnUnload()
	if unloadRollback then
		print("Total rollback: "..totalRollback.." bolts")
		current_bolts = ratchet_bolts()
		ratchet_bolts(current_bolts + totalRollback)
	else
		print("Total rollback was: "..totalRollback.." bolts (not applied)")
	end
	
	print("Unloaded!")
end
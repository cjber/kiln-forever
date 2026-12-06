-- luacheck: read globals scenario
-- The player's main entry: /kiln opens the session window and a second /kiln closes it, in and out of combat.
scenario("the session window opens and closes from /kiln", function(sim)
	sim:login()
	sim:slash("/kiln")
	sim:advance(1)
	sim:slash("/kiln")
	sim:enterCombat()
	sim:slash("/kiln")
	sim:leaveCombat()
	sim:expectNoErrors("KilnForever")
end)

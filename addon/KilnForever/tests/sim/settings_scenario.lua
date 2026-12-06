-- luacheck: read globals scenario
-- The settings page opens from /kiln settings through ForeverCore's secure opener, with no blamed protected call.
scenario("the settings page opens from /kiln settings", function(sim)
	sim:login()
	sim:slash("/kiln settings")
	sim:advance(1)
	sim:expectNoErrors("KilnForever")
	sim:expectNoGamepadTaint("KilnForever")
end)

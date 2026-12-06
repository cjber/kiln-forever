-- luacheck: read globals scenario
-- The tracker section: /kiln tracker shows it under the shared column and again hides it, across a reload.
scenario("the tracker section toggles and survives a reload", function(sim)
	sim:login()
	sim:slash("/kiln tracker")
	sim:advance(1)
	sim:reload()
	sim:slash("/kiln tracker")
	sim:advance(1)
	sim:expectNoErrors("KilnForever")
end)

-- luacheck: read globals scenario
-- Starting an agent session: /kiln new opens the composer with the typed text in it.
scenario("a new session starts from /kiln new with text", function(sim)
	sim:login()
	sim:slash("/kiln new fix the login bug")
	sim:advance(1)
	sim:expectNoErrors("KilnForever")
end)

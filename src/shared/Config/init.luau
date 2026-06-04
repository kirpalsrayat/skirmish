--!strict
-- Aggregator: require(Shared.Config) returns everything, or require an individual table.
return {
	Weapons = require(script.Weapons),
	Classes = require(script.Classes),
	Factions = require(script.Factions),
	Awards = require(script.Awards),
	GameSettings = require(script.GameSettings),
}

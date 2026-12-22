--!strict

export type TowerStats = {
	Damage: number,
	Range: number,
	Cooldown: number,
	Cost: number,
}

export type UpgradeTier = {
	Damage: number,
	Range: number,
	Cooldown: number,
	Cost: number,
}

export type TowerDefinition = {
	Name: string,
	Base: TowerStats,
	Upgrades: { UpgradeTier },
}

local TowerConfig: { [string]: TowerDefinition } = {
	BasicGunner = {
		Name = "Basic Gunner",
		Base = {
			Damage = 10,
			Range = 20,
			Cooldown = 1.0,
			Cost = 100,
		},
		Upgrades = {
			{
				Damage = 15,
				Range = 22,
				Cooldown = 0.9,
				Cost = 150,
			},
			{
				Damage = 25,
				Range = 25,
				Cooldown = 0.75,
				Cost = 250,
			},
		},
	},

	HeavyCannon = {
		Name = "Heavy Cannon",
		Base = {
			Damage = 35,
			Range = 15,
			Cooldown = 2.5,
			Cost = 250,
		},
		Upgrades = {
			{
				Damage = 50,
				Range = 17,
				Cooldown = 2.2,
				Cost = 350,
			},
			{
				Damage = 80,
				Range = 20,
				Cooldown = 1.8,
				Cost = 500,
			},
		},
	},
}

return TowerConfig

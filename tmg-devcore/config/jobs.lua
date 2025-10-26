Config = Config or {}
Config.Jobs = {
    unemployed = {
        label = "Unemployed",
        salary = 0,
        ranks = {
            [0] = { label = "Unemployed", salary = 0 }
        }
    },
    police = {
        label = "Police Officer",
        salary = 800,
        ranks = {
            [0] = { label = "Recruit", salary = 800 },
            [1] = { label = "Officer", salary = 1000 },
            [2] = { label = "Sergeant", salary = 1200 }
        }
    },
    mechanic = {
        label = "Mechanic",
        salary = 600,
        ranks = {
            [0] = { label = "Apprentice", salary = 600 },
            [1] = { label = "Technician", salary = 800 }
        }
    }
}

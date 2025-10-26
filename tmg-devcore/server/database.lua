local DevCore = {}
DevCore.Players = {}

CreateThread(function()
    MySQL.query.await([[
        CREATE TABLE IF NOT EXISTS players (
            id INT AUTO_INCREMENT PRIMARY KEY,
            license VARCHAR(64) NOT NULL UNIQUE,
            name VARCHAR(64) DEFAULT 'Unknown',
            tmg_id INT NOT NULL UNIQUE,
            cash INT DEFAULT 0,
            bank INT DEFAULT 5000,
            job VARCHAR(64) DEFAULT 'unemployed',
            job_grade INT DEFAULT 0,
            position LONGTEXT,
            inventory LONGTEXT,
            metadata LONGTEXT,
            last_seen TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
        ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
    ]])

    MySQL.query.await([[
        CREATE TABLE IF NOT EXISTS characters (
            id INT AUTO_INCREMENT PRIMARY KEY,
            license VARCHAR(64) NOT NULL,
            firstname VARCHAR(50),
            lastname VARCHAR(50),
            gender VARCHAR(10),
            dob VARCHAR(20),
            cash INT DEFAULT 0,
            bank INT DEFAULT 5000,
            job VARCHAR(64) DEFAULT 'unemployed',
            job_grade INT DEFAULT 0,
            position LONGTEXT,
            inventory LONGTEXT,
            metadata LONGTEXT,
            last_played TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
            FOREIGN KEY (license) REFERENCES players(license) ON DELETE CASCADE
        ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
    ]])

    print("[TMG-DEVCORE] SQL tables ensured.")
end)

function DevCore.GenerateUniqueID()
    local res = MySQL.single.await('SELECT MAX(tmg_id) as maxid FROM players', {})
    local nextid = (res and res.maxid) and (tonumber(res.maxid) + 1) or 1
    return nextid
end

function DevCore.LoadPlayerByLicense(license, name)
    if not license then return nil end
    local row = MySQL.single.await('SELECT * FROM players WHERE license = ?', {license})
    if row then
        row.inventory = row.inventory and json.decode(row.inventory) or {}
        DevCore.Players[license] = row
        return row
    else
        local nid = DevCore.GenerateUniqueID()
        MySQL.insert.await('INSERT INTO players (license, name, tmg_id) VALUES (?, ?, ?)', {license, name or "Unknown", nid})
        local newrow = MySQL.single.await('SELECT * FROM players WHERE license = ?', {license})
        newrow.inventory = {}
        DevCore.Players[license] = newrow
        return newrow
    end
end

function DevCore.SavePlayerByLicense(license)
    local p = DevCore.Players[license]
    if not p then return end
    MySQL.update.await('UPDATE players SET name = ?, cash = ?, bank = ?, job = ?, job_grade = ?, position = ?, inventory = ?, metadata = ? WHERE license = ?', {
        p.name, p.cash or 0, p.bank or 0, p.job or 'unemployed', p.job_grade or 0, json.encode(p.position or {}), json.encode(p.inventory or {}), json.encode(p.metadata or {}), license
    })
end

exports('LoadPlayerByLicense', function(license, name) return DevCore.LoadPlayerByLicense(license, name) end)
exports('SavePlayerByLicense', function(license) return DevCore.SavePlayerByLicense(license) end)
exports('GetPlayerTable', function() return DevCore.Players end)

print("[TMG-DEVCORE] Database module loaded.")

BC = {}

function BC.Debug(...)

    if not Config.Debug then
        return
    end

    print("^4[BC-AFK]^7", ...)

end

function BC.Round(num)

    return math.floor(num + 0.5)

end

function BC.TableLength(tbl)

    local count = 0

    for _ in pairs(tbl) do

        count = count + 1

    end

    return count

end

function BC.FormatTime(seconds)

    local mins = math.floor(seconds / 60)

    local secs = seconds % 60

    return string.format("%02d:%02d", mins, secs)

end
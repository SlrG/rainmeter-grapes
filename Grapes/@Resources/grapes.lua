-- Made by tools/build.py from src/, change it there
local modules = {}
modules.metrics = {
Play = { em = 1000, ascent = 937, digit = 660,
widths = {[32]=230,[33]=280,[34]=443,[35]=580,[36]=580,[37]=855,[38]=636,[39]=256,[40]=331,[41]=331,[42]=398,[43]=500,[44]=256,[45]=358,[46]=256,[47]=421,[48]=580,[49]=580,[50]=580,[51]=580,[52]=580,[53]=580,[54]=580,[55]=580,[56]=580,[57]=580,[58]=256,[59]=256,[60]=500,[61]=500,[62]=500,[63]=533,[64]=737,[65]=652,[66]=613,[67]=564,[68]=679,[69]=580,[70]=560,[71]=666,[72]=707,[73]=265,[74]=403,[75]=609,[76]=520,[77]=861,[78]=723,[79]=679,[80]=570,[81]=676,[82]=612,[83]=569,[84]=585,[85]=676,[86]=652,[87]=968,[88]=604,[89]=584,[90]=580,[91]=330,[92]=421,[93]=330,[94]=321,[95]=580,[96]=239,[97]=538,[98]=579,[99]=464,[100]=571,[101]=535,[102]=380,[103]=569,[104]=573,[105]=246,[106]=247,[107]=514,[108]=246,[109]=890,[110]=573,[111]=568,[112]=579,[113]=579,[114]=351,[115]=483,[116]=402,[117]=573,[118]=463,[119]=792,[120]=479,[121]=460,[122]=454,[123]=330,[124]=335,[125]=330,[126]=580,[161]=280,[162]=580,[163]=580,[164]=580,[165]=580,[166]=265,[167]=580,[168]=320,[169]=717,[170]=318,[171]=426,[172]=500,[173]=240,[174]=717,[175]=298,[176]=407,[177]=500,[178]=378,[179]=378,[180]=239,[181]=573,[182]=573,[183]=256,[184]=237,[185]=378,[186]=336,[187]=426,[188]=956,[189]=956,[190]=956,[191]=533,[192]=652,[193]=652,[194]=652,[195]=652,[196]=652,[197]=652,[198]=923,[199]=564,[200]=580,[201]=580,[202]=580,[203]=580,[204]=265,[205]=265,[206]=265,[207]=265,[208]=679,[209]=723,[210]=679,[211]=679,[212]=679,[213]=679,[214]=679,[215]=500,[216]=679,[217]=676,[218]=676,[219]=676,[220]=676,[221]=584,[222]=570,[223]=602,[224]=538,[225]=538,[226]=538,[227]=538,[228]=538,[229]=538,[230]=840,[231]=464,[232]=535,[233]=535,[234]=535,[235]=535,[236]=246,[237]=246,[238]=246,[239]=246,[240]=568,[241]=573,[242]=568,[243]=568,[244]=568,[245]=568,[246]=568,[247]=500,[248]=568,[249]=573,[250]=573,[251]=573,[252]=573,[253]=460,[254]=579,[255]=460,[256]=652,[257]=538,[258]=652,[259]=538,[260]=652,[261]=538,[262]=564,[263]=464,[264]=564,[265]=464,[266]=564,[267]=464,[268]=564,[269]=464,[270]=679,[271]=605,[272]=679,[273]=571,[274]=580,[275]=535,[276]=580,[277]=535,[278]=580,[279]=535,[280]=580,[281]=535,[282]=580,[283]=535,[284]=666,[285]=569,[286]=666,[287]=569,[288]=666,[289]=569,[290]=666,[291]=569,[292]=707,[293]=573,[294]=707,[295]=573,[296]=265,[297]=246,[298]=265,[299]=246,[300]=265,[301]=246,[302]=265,[303]=246,[304]=265,[305]=246,[306]=601,[307]=477,[308]=403,[309]=247,[310]=609,[311]=514,[312]=580,[313]=520,[314]=246,[315]=520,[316]=246,[317]=520,[318]=292,[319]=520,[320]=300,[321]=540,[322]=246,[323]=723,[324]=573,[325]=723,[326]=573,[327]=723,[328]=573,[329]=573,[330]=723,[331]=573,[332]=679,[333]=568,[334]=679,[335]=568,[336]=679,[337]=568,[338]=984,[339]=890,[340]=612,[341]=351,[342]=612,[343]=351,[344]=612,[345]=351,[346]=569,[347]=483,[348]=569,[349]=483,[350]=569,[351]=483,[352]=569,[353]=483,[354]=585,[355]=402,[356]=585,[357]=402,[358]=585,[359]=402,[360]=676,[361]=573,[362]=676,[363]=573,[364]=676,[365]=573,[366]=717,[367]=573,[368]=676,[369]=573,[370]=676,[371]=573,[372]=968,[373]=792,[374]=584,[375]=460,[376]=584,[377]=580,[378]=454,[379]=580,[380]=454,[381]=580,[382]=454,[383]=298,[402]=580,[536]=569,[537]=483,[538]=585,[539]=402,[567]=247,[700]=222,[710]=321,[711]=321,[713]=297,[728]=276,[729]=246,[730]=538,[731]=203,[732]=315,[733]=313,[900]=301,[901]=440,[902]=652,[904]=718,[905]=860,[906]=398,[908]=790,[910]=785,[911]=797,[912]=246,[913]=652,[914]=613,[915]=530,[916]=652,[917]=580,[918]=580,[919]=707,[920]=679,[921]=265,[922]=609,[923]=652,[924]=861,[925]=723,[926]=630,[927]=679,[928]=687,[929]=570,[931]=580,[932]=585,[933]=584,[934]=719,[935]=604,[936]=695,[937]=702,[938]=265,[939]=584,[940]=571,[941]=497,[942]=573,[943]=258,[944]=583,[945]=571,[946]=602,[947]=470,[948]=566,[949]=497,[950]=419,[951]=573,[952]=580,[953]=258,[954]=526,[955]=483,[956]=573,[957]=463,[958]=527,[959]=568,[960]=588,[961]=579,[962]=0,[963]=580,[964]=412,[965]=578,[966]=650,[967]=479,[968]=749,[969]=816,[970]=258,[971]=583,[972]=568,[973]=583,[974]=816,[1024]=580,[1025]=580,[1026]=750,[1027]=490,[1028]=564,[1029]=569,[1030]=265,[1031]=265,[1032]=403,[1033]=1000,[1034]=1000,[1035]=750,[1036]=600,[1037]=723,[1038]=537,[1039]=707,[1040]=652,[1041]=570,[1042]=613,[1043]=490,[1044]=667,[1045]=580,[1046]=954,[1047]=580,[1048]=723,[1049]=725,[1050]=600,[1051]=700,[1052]=861,[1053]=707,[1054]=679,[1055]=687,[1056]=570,[1057]=564,[1058]=585,[1059]=537,[1060]=719,[1061]=604,[1062]=707,[1063]=610,[1064]=929,[1065]=929,[1066]=680,[1067]=806,[1068]=570,[1069]=563,[1070]=934,[1071]=612,[1072]=538,[1073]=580,[1074]=573,[1075]=420,[1076]=533,[1077]=535,[1078]=728,[1079]=501,[1080]=598,[1081]=598,[1082]=502,[1083]=571,[1084]=741,[1085]=574,[1086]=568,[1087]=577,[1088]=579,[1089]=464,[1090]=517,[1091]=460,[1092]=909,[1093]=519,[1094]=587,[1095]=573,[1096]=817,[1097]=817,[1098]=643,[1099]=725,[1100]=533,[1101]=464,[1102]=808,[1103]=560,[1104]=535,[1105]=535,[1106]=573,[1107]=420,[1108]=464,[1109]=483,[1110]=248,[1111]=247,[1112]=245,[1113]=846,[1114]=836,[1115]=573,[1116]=502,[1117]=598,[1118]=460,[1119]=617,[1122]=680,[1123]=646,[1138]=679,[1139]=568,[1140]=720,[1141]=581,[1162]=723,[1163]=608,[1164]=570,[1165]=533,[1166]=570,[1167]=579,[1168]=560,[1169]=440,[1170]=560,[1171]=450,[1172]=670,[1173]=549,[1174]=954,[1175]=742,[1176]=580,[1177]=497,[1178]=611,[1179]=503,[1180]=611,[1181]=503,[1182]=611,[1183]=503,[1184]=771,[1185]=631,[1186]=707,[1187]=577,[1188]=791,[1189]=654,[1190]=1093,[1191]=885,[1192]=700,[1193]=521,[1194]=564,[1195]=464,[1196]=585,[1197]=517,[1198]=584,[1199]=463,[1200]=584,[1201]=463,[1202]=604,[1203]=479,[1204]=925,[1205]=691,[1206]=610,[1207]=573,[1208]=610,[1209]=573,[1210]=625,[1211]=573,[1212]=750,[1213]=604,[1214]=750,[1215]=604,[1216]=265,[1217]=954,[1218]=728,[1219]=667,[1220]=543,[1221]=656,[1222]=656,[1223]=707,[1224]=577,[1225]=707,[1226]=577,[1227]=610,[1228]=573,[1229]=861,[1230]=741,[1231]=265,[1232]=652,[1233]=538,[1234]=652,[1235]=538,[1236]=923,[1237]=840,[1238]=580,[1239]=535,[1240]=681,[1241]=535,[1242]=681,[1243]=535,[1244]=954,[1245]=756,[1246]=580,[1247]=497,[1248]=604,[1249]=545,[1250]=723,[1251]=598,[1252]=723,[1253]=598,[1254]=679,[1255]=568,[1256]=679,[1257]=568,[1258]=679,[1259]=568,[1260]=563,[1261]=464,[1262]=537,[1263]=460,[1264]=537,[1265]=460,[1266]=537,[1267]=460,[1268]=610,[1269]=573,[1270]=490,[1271]=430,[1272]=806,[1273]=725,[7808]=968,[7809]=792,[7810]=968,[7811]=792,[7812]=968,[7813]=792,[7922]=584,[7923]=460,[8211]=580,[8212]=818,[8216]=256,[8217]=256,[8218]=256,[8220]=443,[8221]=443,[8222]=443,[8224]=486,[8225]=486,[8226]=479,[8230]=708,[8240]=1225,[8249]=256,[8250]=256,[8260]=120,[8304]=378,[8308]=378,[8309]=378,[8310]=378,[8311]=378,[8312]=378,[8313]=378,[8320]=378,[8321]=378,[8322]=378,[8323]=378,[8324]=378,[8325]=378,[8326]=378,[8327]=378,[8328]=378,[8329]=378,[8364]=580,[8366]=585,[8372]=569,[8470]=1185,[8482]=627,[8486]=702,[8494]=828,[8531]=956,[8532]=956,[8539]=956,[8540]=956,[8541]=956,[8542]=956,[8706]=580,[8710]=652,[8719]=613,[8721]=580,[8722]=500,[8725]=421,[8729]=256,[8730]=603,[8734]=580,[8747]=580,[8776]=580,[8800]=500,[8804]=500,[8805]=500,[9674]=493,[64256]=729,[64257]=616,[64258]=616,[64259]=943,[64260]=943} },
Michroma = { em = 2048, ascent = 2368, digit = 1568,
widths = {[0]=0,[2]=0,[9]=0,[10]=0,[13]=0,[32]=448,[33]=448,[34]=768,[35]=1536,[36]=2018,[37]=1023,[38]=2432,[39]=448,[40]=768,[41]=768,[42]=1415,[43]=1344,[44]=448,[45]=1024,[46]=448,[47]=1023,[48]=2048,[49]=992,[50]=1984,[51]=1984,[52]=2048,[53]=1984,[54]=1984,[55]=1984,[56]=1984,[57]=1984,[58]=448,[59]=448,[60]=1152,[61]=1472,[62]=1152,[63]=1856,[64]=2240,[65]=2176,[66]=2112,[67]=2111,[68]=2176,[69]=1792,[70]=1728,[71]=2177,[72]=2176,[73]=576,[74]=1715,[75]=2016,[76]=1664,[77]=2800,[78]=2321,[79]=2240,[80]=1984,[81]=2352,[82]=2112,[83]=1984,[84]=1984,[85]=2113,[86]=2048,[87]=3328,[88]=2176,[89]=2200,[90]=2046,[91]=832,[92]=1023,[93]=832,[94]=1088,[95]=1088,[96]=960,[97]=1595,[98]=1632,[99]=1569,[100]=1632,[101]=1568,[102]=1056,[103]=1632,[104]=1601,[105]=576,[106]=672,[107]=1408,[108]=576,[109]=2496,[110]=1601,[111]=1600,[112]=1632,[113]=1632,[114]=1280,[115]=1600,[116]=1376,[117]=1601,[118]=1600,[119]=2240,[120]=1628,[121]=1568,[122]=1472,[123]=960,[124]=448,[125]=960,[126]=1152,[160]=0,[161]=448,[162]=1601,[163]=1663,[164]=1280,[165]=2048,[166]=448,[167]=1504,[168]=1088,[169]=1920,[170]=1600,[171]=1344,[172]=1216,[174]=1920,[175]=1024,[176]=1280,[177]=1344,[178]=1344,[179]=1471,[180]=960,[181]=1601,[182]=1984,[183]=448,[184]=640,[185]=896,[186]=1664,[187]=1344,[188]=2848,[189]=2880,[190]=3072,[191]=1856,[192]=2304,[193]=2304,[194]=2304,[195]=2304,[196]=2304,[197]=2304,[198]=3072,[199]=2111,[200]=1792,[201]=1792,[202]=1792,[203]=1792,[204]=448,[205]=448,[206]=448,[207]=448,[208]=2112,[209]=2193,[210]=2240,[211]=2240,[212]=2240,[213]=2240,[214]=2240,[215]=1344,[216]=2241,[217]=2113,[218]=2113,[219]=2113,[220]=2113,[221]=2176,[222]=1920,[223]=2048,[224]=1600,[225]=1600,[226]=1600,[227]=1600,[228]=1600,[229]=1600,[230]=2752,[231]=1601,[232]=1600,[233]=1600,[234]=1600,[235]=1600,[236]=448,[237]=448,[238]=448,[239]=448,[240]=1984,[241]=1602,[242]=1664,[243]=1664,[244]=1664,[245]=1664,[246]=1664,[247]=1280,[248]=1664,[249]=1602,[250]=1602,[251]=1602,[252]=1602,[253]=1568,[254]=1600,[255]=1568,[256]=2304,[257]=1600,[260]=2304,[261]=1600,[264]=2111,[265]=1601,[266]=2111,[267]=1601,[268]=2112,[269]=1601,[272]=2112,[273]=1664,[274]=1792,[275]=1600,[278]=1792,[279]=1600,[280]=1792,[281]=1600,[282]=1792,[283]=1600,[284]=2177,[285]=1664,[286]=2177,[287]=1664,[288]=2177,[289]=1664,[290]=2177,[292]=2048,[293]=1601,[296]=448,[297]=448,[298]=448,[299]=448,[300]=448,[301]=448,[302]=448,[303]=448,[304]=448,[305]=448,[306]=2112,[307]=1056,[308]=1664,[309]=608,[310]=2016,[311]=1408,[312]=1408,[313]=1664,[314]=448,[315]=1664,[316]=448,[317]=1664,[318]=448,[319]=1664,[320]=896,[321]=1664,[322]=512,[323]=2193,[324]=1601,[325]=2193,[326]=1601,[327]=2193,[328]=1601,[332]=2241,[333]=1664,[334]=2241,[335]=1664,[336]=2241,[337]=1664,[338]=3520,[339]=2816,[340]=2112,[341]=1344,[342]=2112,[343]=1280,[344]=2112,[345]=1280,[346]=1984,[347]=1600,[348]=1984,[349]=1600,[350]=1984,[351]=1600,[352]=1984,[353]=1600,[354]=1984,[355]=1440,[356]=1984,[357]=1440,[358]=1984,[359]=1440,[360]=2113,[361]=1601,[362]=2113,[363]=1601,[364]=2113,[365]=1601,[366]=2113,[367]=1601,[368]=2113,[369]=1602,[370]=2113,[371]=1601,[372]=3456,[373]=2368,[374]=2200,[375]=1696,[376]=2200,[377]=2046,[378]=1472,[379]=2046,[380]=1472,[381]=2046,[382]=1472,[383]=1600,[393]=2112,[402]=1184,[448]=448,[449]=896,[452]=4158,[453]=3584,[454]=3136,[455]=3328,[456]=2272,[457]=1056,[458]=3857,[459]=2801,[460]=2210,[461]=2304,[462]=1600,[463]=448,[464]=448,[465]=2241,[466]=1664,[467]=2113,[468]=1602,[469]=2113,[470]=1602,[471]=2113,[472]=1602,[473]=2113,[474]=1602,[475]=2113,[476]=1602,[478]=2304,[479]=1600,[480]=2304,[481]=1600,[482]=3200,[483]=3200,[486]=2178,[487]=1664,[488]=2016,[489]=1536,[490]=2241,[491]=1664,[492]=2241,[493]=1664,[496]=608,[497]=4158,[498]=3584,[499]=3136,[500]=2178,[501]=1664,[504]=2193,[505]=1602,[506]=2304,[507]=1600,[508]=3200,[509]=3200,[510]=2241,[511]=1664,[512]=2304,[513]=1600,[514]=2304,[515]=1600,[516]=1792,[517]=1600,[518]=1792,[519]=1600,[520]=448,[521]=448,[522]=448,[523]=448,[524]=2240,[525]=1664,[526]=2241,[527]=1664,[528]=2048,[529]=1408,[530]=2048,[531]=1408,[532]=2113,[533]=1602,[534]=2113,[535]=1602,[536]=1984,[537]=1600,[538]=1984,[539]=1440,[542]=2048,[543]=1602,[550]=2304,[551]=1600,[552]=1792,[553]=1600,[554]=2241,[555]=1664,[556]=2241,[557]=1664,[558]=2241,[559]=1664,[560]=2241,[561]=1664,[562]=2200,[563]=1696,[567]=608,[710]=1088,[711]=1088,[728]=1280,[729]=448,[730]=1280,[731]=640,[732]=1152,[733]=1512,[937]=1472,[960]=448,[8211]=1088,[8212]=1088,[8216]=512,[8217]=512,[8218]=448,[8220]=768,[8221]=832,[8222]=832,[8224]=960,[8225]=960,[8226]=1280,[8230]=1344,[8240]=448,[8249]=896,[8250]=896,[8260]=1023,[8308]=1472,[8364]=2042,[8482]=2752,[8486]=1472,[8706]=1984,[8710]=1664,[8719]=1792,[8721]=1664,[8722]=1472,[8730]=1632,[8734]=2496,[8747]=1089,[8776]=1152,[8800]=1472,[8804]=1152,[8805]=1152,[9674]=1280,[63743]=0,[64257]=1632,[64258]=1632} },
}
modules.values = (function()
-- The values of this machine, from the measures in Measures.inc, in the form
-- of test.lua. Returns a function that gives them, nil while not yet valid

return function(SKIN)
    local measures = {}
    local function get(name)
        local m = measures[name] or SKIN:GetMeasure(name)
        measures[name] = m
        return m
    end
    local function num(name) return get(name):GetValue() or 0 end
    local function str(name) return get(name):GetStringValue() or '' end

    local threads = math.min(128, tonumber(os.getenv('NUMBER_OF_PROCESSORS')) or 1)
    for k = 1, threads do SKIN:Bang('!EnableMeasure', 'Cpu' .. k) end
    local arch = ({ AMD64 = 'x64', ARM64 = 'ARM64' })[os.getenv('PROCESSOR_ARCHITECTURE') or ''] or ''
    local want_updates = SKIN:GetVariable('Updates') == '1'
    local updates, load = 0, nil

    -- The highest value of the last while, sinking with a half-life
    local kept = {}
    local function highest(key, value, half_life, least)
        kept[key] = math.max(value, (kept[key] or 0) * 0.5 ^ (1 / half_life))
        return math.max(kept[key], least or 0)
    end

    -- Windows names only processes that do something at the moment. With less
    -- than three, those shown last stay with 0, or the lines would come and go
    local last = { CPU = {}, RAM = {}, IO = {} }
    local function top(kind, value)
        local list, seen = {}, {}
        for i = 1, 3 do
            local name = str('Top' .. kind .. i)
            if name ~= '' then
                list[#list + 1] = { name, value(num('Top' .. kind .. i)) }
                seen[name] = true
            end
        end
        for _, name in ipairs(last[kind]) do
            if #list < 3 and not seen[name] then list[#list + 1] = { name, 0 } end
        end
        for i, p in ipairs(list) do last[kind][i] = p[1] end
        return list
    end

    -- Answers of info.ps1: started here, read when they are there
    local function lines(name)
        local t = {}
        for k, v in str(name):gmatch('([%w_]+)=([^\r\n]*)') do t[k] = v end
        return t
    end

    -- Fast cores first, then the efficient ones: the threads in that order and
    -- how many there are of each kind. The numbers of Windows may alternate
    local order, groups = nil, { threads }
    local function find_cores()
        local classes, by_class, found = {}, {}, {}
        for c in (lines('InfoCores').classes or ''):gmatch('%d+') do classes[#classes + 1] = tonumber(c) end
        if #classes ~= threads then return end
        for k, c in ipairs(classes) do
            if not by_class[c] then
                by_class[c] = {}
                found[#found + 1] = c
            end
            table.insert(by_class[c], k)
        end
        table.sort(found, function(a, b) return a > b end)
        order, groups = {}, {}
        for _, c in ipairs(found) do
            groups[#groups + 1] = #by_class[c]
            for _, k in ipairs(by_class[c]) do order[#order + 1] = k end
        end
    end

    local function cpu()
        if not order and threads > 6 then find_cores() end
        local c = { total = num('Cpu'), threads = {}, groups = groups }
        for k = 1, threads do c.threads[k] = num('Cpu' .. (order and order[k] or k)) end
        -- Linux counts running and waiting threads, averaged over a minute
        local now = c.total / 100 * threads + num('Queue')
        load = load and load + (now - load) * (1 - math.exp(-1 / 60)) or now
        c.load = load
        local base, perf = num('BaseMhz') / 1000, num('Performance')
        -- virtual machines give absurd values
        if base > 0 then c.freq = perf > 0 and perf < 300 and base * perf / 100 or base end
        local kelvin = num('ThermalZone')
        if kelvin > 283 and kelvin < 393 then c.temp = math.floor(kelvin - 273.15 + 0.5) end
        c.top = top('CPU', function(v) return v end)
        return c
    end

    local function io_top()
        local io = { read = num('DiskRead') / 1024, write = num('DiskWrite') / 1024 }
        -- the counters of the processes include network and pipes: no process
        -- does more than the disks together
        local list = top('IO', function(v) return math.min(v / 1024, io.read + io.write) end)
        for i = 1, 3 do
            local p = list[i] or { '', 0 }
            io[i] = { name = p[1], rate = p[2], peak = highest('io' .. i, p[2], 20) }
        end
        io.scale = highest('io', io[1].rate, 900, 1024)
        return io
    end

    local function memory()
        local total = num('RamTotal')
        local page = math.max(0, num('CommitTotal') - total)
        return {
            ram = { num('Ram'), total },
            swap = { page * num('PageUsage') / 100, page },
            top = top('RAM', function(v) return total > 0 and v / total * 100 or 0 end),
        }
    end

    -- Four places. What is plugged in or connected is there for a reason: USB
    -- sticks, cards and network drives push out fixed drives, but never the
    -- system drive. EFI and recovery partition fill places that are left
    local LETTERS = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ'
    local system_drive = (os.getenv('SystemDrive') or 'C:'):sub(1, 1):upper()
    local want_network = SKIN:GetVariable('NetworkDrives') == '1'
    local asked, network_letters, network_next = {}, '', 0
    local volumes_next = 0

    -- Size and name of a drive are only asked for while it is there
    local function ask(d, on)
        if (asked[d] or false) == on then return end
        asked[d] = on
        for _, m in ipairs({ 'Free', 'Size', 'Label' }) do
            SKIN:Bang(on and '!EnableMeasure' or '!DisableMeasure', m .. d)
            if on then SKIN:Bang('!UpdateMeasure', m .. d) end
        end
    end

    local function network_drives(letters, now)
        if letters == '' then return {} end
        if letters ~= network_letters or now >= network_next then
            network_letters, network_next = letters, now + 300
            SKIN:Bang('!CommandMeasure', 'InfoNetwork', 'Run')
        end
        local list, info = {}, lines('InfoNetwork')
        for d in letters:gmatch('.') do
            -- no size: not reachable, or not known
            local used, size, name = (info[d] or ''):match('^([%d?]+),([%d?]+),(.*)$')
            if used then
                list[#list + 1] = { d .. ':' .. (name ~= '' and ' ' .. name or ''), tonumber(used), tonumber(size) }
            end
        end
        return list
    end

    local function drives(now)
        local fixed, removable, letters = {}, {}, ''
        for d in LETTERS:gmatch('.') do
            local kind = num('Type' .. d)   -- 3 removable, 4 fixed, 5 network
            -- removable at A: and B: is a floppy, which would rattle
            local here = kind == 4 or kind == 3 and d > 'B'
            ask(d, here)
            if kind == 5 then letters = letters .. d end
            local size = here and num('Size' .. d) or 0
            if size > 0 then
                local label = d ~= system_drive and str('Label' .. d) or ''
                local fs = { d .. ':' .. (label ~= '' and ' ' .. label or ''), size - num('Free' .. d), size }
                if d == system_drive then table.insert(fixed, 1, fs)
                elseif kind == 4 then fixed[#fixed + 1] = fs
                else removable[#removable + 1] = fs end
            end
        end
        local list, guests = {}, removable
        for _, fs in ipairs(want_network and network_drives(letters, now) or {}) do
            guests[#guests + 1] = fs
        end
        while #fixed > 1 and #fixed + #guests > 4 do table.remove(fixed) end
        for _, group in ipairs({ fixed, guests }) do
            for _, fs in ipairs(group) do
                if #list < 4 then list[#list + 1] = fs end
            end
        end
        if #list < 4 then
            if now >= volumes_next then
                volumes_next = now + 3600
                SKIN:Bang('!CommandMeasure', 'InfoVolumes', 'Run')
            end
            local info = lines('InfoVolumes')
            for _, v in ipairs({ { 'EFI', info.system }, { 'Recovery', info.recovery, true } }) do
                local used, size = (v[2] or ''):match('^(%d+),(%d+)')
                -- a recovery partition is always nearly full: no warning
                if used and #list < 4 then
                    list[#list + 1] = { v[1], tonumber(used), tonumber(size), calm = v[3] }
                end
            end
        end
        return list
    end

    local net_key, net_next, totals = nil, 0, nil
    local function network(now)
        local iface, ip, kind = str('Adapter'), str('Ip'), num('AdapterType')
        if num('AdapterState') ~= 1 or iface == '' then
            net_key = nil
            return { down = 0, up = 0, max_down = 1, max_up = 1 }
        end
        if not ip:match('^%d+%.%d+%.%d+%.%d+$') then ip = nil end
        local n = { iface = iface, ip = ip, down = num('NetDown') / 1024, up = num('NetUp') / 1024 }
        -- interface types: 71 WiFi, 243/244 mobile, 23/53/131 PPP and tunnels
        n.kind = kind == 71 and 'WiFi' or (kind == 243 or kind == 244) and 'Mobile'
            or (kind == 23 or kind == 53 or kind == 131) and 'VPN' or 'Ethernet'
        -- another network: ask at once, what was known is no longer true
        local key = iface .. ' ' .. (ip or '')
        if key ~= net_key then
            net_key, net_next, totals, kept.down, kept.up = key, 0, nil, nil, nil
        end
        if now >= net_next then
            net_next = now + 3600
            SKIN:Bang('!CommandMeasure', 'InfoNet', 'Run')
            totals = nil
        end
        local info = net_next - now < 3598 and lines('InfoNet') or {}
        if info.adapter == iface then
            -- the name of the profile is that of the WiFi network; asking for the
            -- SSID itself needs access to the location since Windows 11 24H2
            if n.kind == 'WiFi' then n.essid = info.name else n.name = info.name end
            n.ip6, n.public = info.ip6, ip and info.public
            n.nat, n.levels = ip and info.nat, tonumber(info.levels)
            if not totals and info.total_down then
                totals = { tonumber(info.total_down) or 0, tonumber(info.total_up) or 0 }
            elseif totals then
                totals = { totals[1] + n.down * 1024, totals[2] + n.up * 1024 }
            end
        end
        n.total_down, n.total_up = totals and totals[1], totals and totals[2]
        n.max_down, n.max_up = highest('down', n.down, 900, 128), highest('up', n.up, 900, 128)
        n.peak_down, n.peak_up = highest('peak_down', n.down, 20), highest('peak_up', n.up, 20)
        return n
    end

    local function span(sec)
        local d, h, m = math.floor(sec / 86400), math.floor(sec / 3600) % 24, math.floor(sec / 60) % 60
        return (d > 0 and d .. 'd ' or '') .. h .. 'h ' .. m .. 'm'
    end

    local function battery()
        local state = num('PowerStatus')   -- 0: no battery, 1: charging
        if state == 0 then return nil end
        local pct, left = num('PowerPercent'), num('PowerLifetime')
        local on_mains = num('PowerACLine') == 1
        return {
            percent = { pct },
            status = state == 1 and 'charging' or on_mains and 'full' or 'discharging',
            time = not on_mains and left > 0 and left < 360000 and span(left) or '',
        }
    end

    local count, updates_next = 0, 0
    return function()
        count = count + 1
        local now = os.time()
        -- rates and loads are differences, the first ones are not valid; the
        -- answers of info.ps1 are waited for, but not for long
        if count == 1 and threads > 6 then SKIN:Bang('!CommandMeasure', 'InfoCores', 'Run') end
        if count < 8 then
            local fs, net = drives(now), network(now)
            if count < 3 or volumes_next > 0 and str('InfoVolumes') == ''
                or net.iface and str('InfoNet') == '' then return nil end
        end
        if want_updates and count > 30 and now >= updates_next then
            updates_next = now + 6 * 3600
            SKIN:Bang('!CommandMeasure', 'InfoUpdates', 'Run')
        end
        updates = tonumber(lines('InfoUpdates').updates) or updates
        return {
            cpu = cpu(), io = io_top(), memory = memory(), fs = drives(now), net = network(now),
            battery = battery(),
            system = { name = str('Product') .. '  ' .. arch, uptime = span(num('Uptime')), updates = updates },
        }
    end
end

end)()
modules.test = function()
-- Fixed values, for hardware the machine lacks and for screenshots.
-- Only documentation addresses here. Sizes in bytes, rates in KiB/s.
local G, M = 1024 ^ 3, 1024 ^ 2
local threads = {}
for k = 1, 16 do threads[k] = (k * 37) % 100 end
return {
    cpu = {
        total = 37.25, load = 3.42, freq = 3.61, temp = 71,
        threads = threads, groups = { 8, 8 },
        top = { { 'firefox', 12.25 }, { 'explorer', 3.5 }, { 'dwm', 0.75 } },
    },
    io = {
        scale = 3200, write = 1840, read = 96.5,
        { name = 'MsMpEng', rate = 2900, peak = 3100 },
        { name = 'firefox', rate = 1200, peak = 1900 },
        { name = 'System', rate = 220, peak = 900 },
    },
    memory = {
        ram = { 13.42 * G, 31.82 * G }, swap = { 0.52 * G, 4.75 * G },
        top = { { 'firefox', 8.14 }, { 'MsMpEng', 2.35 }, { 'explorer', 1.27 } },
    },
    fs = {
        { 'C:', 184.09 * G, 475.79 * G }, { 'D:', 881.5 * G, 931.51 * G },
        { 'E:', 8.89 * M, 123.71 * M }, { 'Backup', 1.2 * 1024 * G, 3.64 * 1024 * G },
    },
    net = {
        kind = 'WiFi', iface = 'WLAN', essid = 'Grapes on the terrace_5GHz',
        down = 9870, up = 1060, max_down = 12500, max_up = 1500,
        peak_down = 11800, peak_up = 1280,
        total_down = 377 * G, total_up = 42.3 * G,
        ip = '192.0.2.20', public = '203.0.113.77', levels = 2,
        ip6 = '2001:db8:c0de:2200:4a1f:9bff:fe33:e801',
    },
    battery = { percent = { 65 }, status = 'discharging', time = '3h 12m' },
    system = { name = 'Windows 11 Pro  x64', uptime = '14h 58m', updates = 2 },
}

end

--[[
grapes for Rainmeter: a new implementation of the drawing of conky-grapes
(grapes.lua there, by londonali1010, La-Manoue, popi and others). GPLv3.

Every position is absolute on a canvas of 512 x 598, scaled as a whole.
Rings become shapes (one Shape meter per section), texts take String meters
from a stock. Only what has changed is sent to Rainmeter.
]]

local PAD_L, BASE_W, BASE_H = 12, 512, 598
local SECTIONS = { 'Back', 'Cpu', 'Io', 'Memory', 'Filesystem', 'Network', 'Battery', 'Clock' }
local TEXTS = 160      -- String meters in Meters.inc

local S, fonts, V, read_values = {}, {}, nil, nil

---------------------------------------------------------- drawing layer ----

local shapes, n_text = nil, 0
local shift = 0        -- pixels the widget is moved to the right (0 = open)
local placed = {}      -- where the texts are when it is open
local sent = {}        -- what Rainmeter already knows

local function send(meter, option, value)
    local key = meter .. '.' .. option
    if sent[key] == value then return end
    sent[key] = value
    SKIN:Bang('!SetOption', meter, option, value)
end

local function rgba(c, a)
    return string.format('%d,%d,%d,%d', math.floor(c / 65536) % 256, math.floor(c / 256) % 256,
        c % 256, math.floor((a or 1) * 255 + 0.5))
end

local function sx(x) return (x + PAD_L) * S.scale end
local function sy(y) return y * S.scale end

local function add(shape) shapes[#shapes + 1] = shape end

-- One section into its Shape meter; the first option that is empty ends the list
local function section(name, draw)
    shapes = {}
    draw()
    local meter = 'Shape' .. name
    for i = 1, math.max(#shapes, sent[meter] or 0) do
        send(meter, i == 1 and 'Shape' or 'Shape' .. i, shapes[i] or '')
    end
    sent[meter] = #shapes
end

-- Point on a circle, degrees, 0 = top, clockwise
local function on_ring(cx, cy, r, a)
    a = math.rad(a)
    return cx + r * math.sin(a), cy - r * math.cos(a)
end

local function arc(cx, cy, r, th, a0, a1, colour, alpha)
    if a1 - a0 < 0.05 then return end
    local x0, y0 = on_ring(cx, cy, r, a0)
    local x1, y1 = on_ring(cx, cy, r, a1)
    add(string.format('Arc %.3f,%.3f,%.3f,%.3f,%.3f,%.3f,0,0,%d | Fill Color 0,0,0,0 | StrokeWidth %.3f | Stroke Color %s',
        sx(x0), sy(y0), sx(x1), sy(y1), r * S.scale, r * S.scale, a1 - a0 > 180 and 1 or 0,
        th * S.scale, rgba(colour, alpha)))
end

local function line(x0, y0, x1, y1, width, colour, alpha)
    add(string.format('Line %.3f,%.3f,%.3f,%.3f | StrokeWidth %.3f | Stroke Color %s',
        sx(x0), sy(y0), sx(x1), sy(y1), width * S.scale, rgba(colour, alpha)))
end

local function box(x, y, w, h, colour)
    add(string.format('Rectangle %.3f,%.3f,%.3f,%.3f | StrokeWidth 0 | Fill Color %s',
        sx(x), sy(y), w * S.scale, h * S.scale, rgba(colour)))
end

local function disc(x, y, r, colour, alpha)
    add(string.format('Ellipse %.3f,%.3f,%.3f | StrokeWidth 0 | Fill Color %s',
        sx(x), sy(y), r * S.scale, rgba(colour, alpha)))
end

-- Characters (as strings) and code points of a UTF-8 text
local function chars(s)
    local list = {}
    for ch in s:gmatch('[%z\1-\127\194-\244][\128-\191]*') do
        local c = ch:byte()
        if c >= 0xf0 then c = c - 0xf0 elseif c >= 0xe0 then c = c - 0xe0 elseif c >= 0xc0 then c = c - 0xc0 end
        for i = 2, #ch do c = c * 64 + ch:byte(i) - 128 end
        list[#list + 1] = { ch, c }
    end
    return list
end

local function width(s, size, font)
    local w = 0
    for _, c in ipairs(chars(s)) do w = w + fonts[font or 'Play'].advance(c[2]) end
    return w * (size or 10)
end

local function place(i)
    local p = placed[i]
    send('T' .. i, 'TransformationMatrix', string.format('%s%.3f;%.3f', p[1], p[2] + shift, p[3]))
end

-- Text with its baseline starting at x, y, turned by a (radians)
local function put(x, y, s, size, colour, font, a)
    if s == '' then return end
    n_text = n_text + 1
    if n_text > TEXTS then return end
    local m = 'T' .. n_text
    font = font or 'Play'
    local up = fonts[font].ascent * size * S.scale   -- top of the line to its baseline
    local c, si = math.cos(a or 0), math.sin(a or 0)
    send(m, 'Text', s)
    send(m, 'FontFace', font)
    send(m, 'FontSize', string.format('%.3f', size * S.scale * 0.75))   -- points
    send(m, 'FontColor', rgba(colour or S.text))
    placed[n_text] = { string.format('%.5f;%.5f;%.5f;%.5f;', c, si, -si, c), sx(x) + si * up, sy(y) - c * up }
    place(n_text)
    if S.shadow and S.shadow_soft > 0 then
        for i = 1, S.shadow_soft do
            send(m, i == 1 and 'InlineSetting' or 'InlineSetting' .. i,
                string.format('Shadow | 0 | 0 | %.2f | %s', 1.6 * S.scale, rgba(S.shadow)))
        end
    elseif S.shadow then
        send(m, 'StringEffect', 'Border')
        send(m, 'FontEffectColor', rgba(S.shadow, 0.45))
    end
    send(m, 'Hidden', '0')
end

local function text(x, y, s, size, colour, align, font)
    s = tostring(s or '')
    size = size or 10
    if align == 'r' then x = x - width(s, size, font)
    elseif align == 'c' then x = x - width(s, size, font) / 2 end
    put(x, y, s, size, colour, font)
end

-- Baseline that centres digits of this size on height y
local function mid(y, size, font)
    return y + fonts[font or 'Play'].digit * (size or 10) / 2
end

--------------------------------------------------------------- helpers ----

local function trim(s) return (s or ''):match('^%s*(.-)%s*$') end

local function ring(x, y, r, th, a0, a1, frac, colour, bg_alpha)
    -- the rings get fainter towards the middle
    bg_alpha = 1 - (1 - (bg_alpha or 0.7)) * S.ring_fade
    arc(x, y, r, th, a0, a1, S.ring_bg, bg_alpha * S.ring_bg_alpha)
    frac = math.max(0, math.min(1, frac or 0))
    arc(x, y, r, th, a0, a0 + frac * (a1 - a0), colour or S.rings, 0.85)
end

local function level_colour(v, warn, crit, falling)
    if falling then v, warn, crit = -v, -warn, -crit end
    return v >= crit and S.crit or v >= warn and S.warn or S.rings
end

-- Every digit in a cell as wide as the widest one, so the clock stands still
local function text_tabular(x, y, s, size, colour, font)
    local cell, total, list = 0, 0, chars(s)
    for d = 48, 57 do cell = math.max(cell, fonts[font].advance(d) * size) end
    for _, c in ipairs(list) do
        c.w = fonts[font].advance(c[2]) * size
        c.cell = c[1]:match('%d') and cell or c.w
        total = total + c.cell
    end
    x = x - total
    for _, c in ipairs(list) do
        put(x + (c.cell - c.w) / 2, y, c[1], size, colour, font)
        x = x + c.cell
    end
end

-- A number with its decimal sign at x
local function text_dot(x, y, s)
    local int, frac = s:match('^(%d*)(.*)$')
    text(x, y, int, 10, S.text, 'r')
    text(x, y, frac)
end

-- The space of Michroma is narrow: words stand 1.5 spaces apart
local function title(x, y, s)
    for w in s:gmatch('%S+') do
        put(x, y, w, 12.5, S.title, 'Michroma')
        x = x + width(w, 12.5, 'Michroma') + 1.5 * width(' ', 12.5, 'Michroma')
    end
end

local function title_at_end(cx, cy, r, th, a1, s, gap)
    local a = math.rad(a1)
    title(cx + (r + th / 2) * math.sin(a) + (gap or 4), mid(cy - r * math.cos(a), 12.5, 'Michroma'), s)
end

-- Cut to a width, between whole characters
local function fit(s, w)
    s = trim(s)
    if width(s) <= w then return s end
    while #s > 1 do
        s = s:gsub('[%z\1-\127\194-\244][\128-\191]*$', '')
        if width(s .. '…') <= w then break end
    end
    return s .. '…'
end

-- At most two lines: room for a mark after the first one, the second one is
-- never shorter than the first and may be w2 wide
local function wrap2(s, w, mark, w2)
    s = trim(s)
    if width(s) <= w then return { s } end
    local soft, hard, pos = nil, nil, 0
    for _, c in ipairs(chars(s)) do
        pos = pos + #c[1]
        local a, b = trim(s:sub(1, pos)), trim(s:sub(pos + 1))
        local wa, wb = width(a), width(b)
        if wa > w - mark or wa > wb then break end
        hard = { a, b }
        if c[1]:match('[ _%-]') and wb <= w2 then soft = hard end
    end
    local l = soft or hard or { s, '' }
    return { l[1], fit(l[2], w2) }
end

local function row_dot(x1, x2, y, name, value, value_w, xdot)
    text(x1, y, fit(name, x2 - x1 - value_w - 6))
    text_dot(xdot or (x2 - width('.00%')), y, value)
end

-- Always two decimals, the next unit from 1000 on
local function human_bytes(b)
    local units, i = { 'KiB', 'MiB', 'GiB', 'TiB', 'PiB' }, 1
    b = b / 1024
    while b >= 999.995 and i < #units do b, i = b / 1024, i + 1 end
    return string.format('%.2f %s', b, units[i])
end

-- KiB/s in at most four characters: 548K, 5.3M, 113M, 1.2G
local function short_rate(kib)
    if kib >= 999.5 * 1024 then return string.format('%.1fG', kib / 1024 / 1024) end
    if kib >= 9.95 * 1024 then return string.format('%.0fM', kib / 1024) end
    if kib >= 999.5 then return string.format('%.1fM', kib / 1024) end
    return string.format('%.0fK', kib)
end

-- Amounts separated by ' / ', right-aligned at x2, the decimal signs and the
-- units each in a column; returns the left edge
local function amounts(x2, y, list, digits)
    local uw, fw, gap = 0, width('.00'), width(' ')
    for _, u in ipairs({ 'KiB', 'MiB', 'GiB', 'TiB' }) do uw = math.max(uw, width(u)) end
    local reserve, x = width(string.rep('0', digits or 3)), x2
    for i = #list, 1, -1 do
        local n, u = list[i]:match('^([%d.]+) (%a+)$')
        if n then
            text(x - uw, y, u)
            text_dot(x - uw - gap - fw, y, n)
            x = x - uw - gap - fw - math.max(reserve, width(n:match('^%d*')))
        else
            text(x, y, list[i], 10, S.text, 'r')
            x = x - width(list[i])
        end
        if i > 1 then
            text(x - gap, y, '/', 10, S.text, 'r')
            x = x - width(' / ')
        end
    end
    return x
end

-- used and total; without a total it is unknown
local function pair(v)
    if not v[2] then return { '–' } end
    return { human_bytes(v[1]), human_bytes(v[2]) }
end

local function int_digits(rows)
    local d = 1
    for _, r in ipairs(rows) do
        for _, v in ipairs(r) do d = math.max(d, #v:match('^%d*')) end
    end
    return d
end

-- The white mark of the recent peak on a ring (180 to 420), and its value
-- along the ring right after it, readable on the lower half too
local function peak(cx, cy, r, th, frac, kib, size)
    local a = 180 + math.min(1, frac) * 240
    local x0, y0 = on_ring(cx, cy, r - th / 2, a)
    local x1, y1 = on_ring(cx, cy, r + th / 2, a)
    line(x0, y0, x1, y1, 2, 0xffffff, 0.9)
    if kib < 1 then return end
    local s = short_rate(kib)
    local from, span = a + math.deg(3 / r), math.deg(width(s, size) / r)
    local m = (from + span / 2) % 360
    local flip = m > 90 and m < 270
    local rb = flip and r + size * 0.35 or r - size * 0.35
    local dir = flip and -1 or 1
    local ang = flip and from + span or from
    for _, c in ipairs(chars(s)) do
        local w = width(c[1], size)
        local mid_a = ang + dir * math.deg(w / rb) / 2
        local t = math.rad(mid_a) + (flip and math.pi or 0)
        local x, y = on_ring(cx, cy, rb, mid_a)
        put(x - w / 2 * math.cos(t), y - w / 2 * math.sin(t), c[1], size,
            mid_a > 420 and S.text or 0xffffff, nil, t)
        ang = ang + dir * math.deg(w / rb)
    end
end

-------------------------------------------------------------- sections ----

-- The panel: round corners on the left only, on the right it joins the bar
local function draw_back()
    if not S.back then return end
    local w, h, r = BASE_W * S.scale, BASE_H * S.scale, 14 * S.scale
    send('ShapeBack', 'Panel', string.format('%.2f,0 | LineTo %.2f,0 | LineTo %.2f,%.2f | LineTo %.2f,%.2f'
        .. ' | ArcTo 0,%.2f,%.2f,%.2f,0,0,0 | LineTo 0,%.2f | ArcTo %.2f,0,%.2f,%.2f,0,0,0 | ClosePath 1',
        r, w, w, h, r, h, h - r, r, r, r, r, r, r))
    add('Path Panel | StrokeWidth 0 | Fill Color ' .. rgba(S.back, S.back_alpha))
end

local function cpu_radius(k, count)
    local step = math.min(11, 66 / count)
    return 90 - (k - 0.5) * step, step
end

local function cpu_segments(cx, cy, loads, groups)
    local n, gap_group, gap = #loads, 6, 1.2
    local seg = (240 - gap_group * (#groups - 1) - gap * (n - #groups)) / n
    local a, i = 0, 0
    for _, count in ipairs(groups) do
        for _ = 1, count do
            i = i + 1
            arc(cx, cy, 80, 20, a, a + seg, S.ring_bg, 0.7 * S.ring_bg_alpha)
            -- the load grows outwards
            local h = 20 * math.min(1, loads[i] / 100)
            if h > 0.5 then arc(cx, cy, 70 + h / 2, h, a, a + seg, S.rings, 0.9) end
            a = a + seg + gap
        end
        a = a - gap + gap_group
        if i < n then   -- a small plus between P and E cores
            local m = a - gap_group / 2
            local x, y = on_ring(cx, cy, 80, m)
            local c, s, h = math.cos(math.rad(m)), math.sin(math.rad(m)), 2.6
            line(x - h * c, y - h * s, x + h * c, y + h * s, 1.3, S.text, 0.9)
            line(x - h * s, y + h * c, x + h * s, y - h * c, 1.3, S.text, 0.9)
        end
    end
end

local function draw_cpu()
    local cx, cy, c = 165, 120, V.cpu
    local n, x2 = #c.threads, cx - 13
    ring(cx, cy, 96, 3, 0, 240, (c.temp or 0) / 110,
        c.temp and level_colour(c.temp, 70, 85) or S.rings, 0.5)
    text(x2 - 48, mid(cy - 96), c.freq and string.format('%.2f GHz', c.freq) or '– GHz', 10, S.text, 'r')
    text(x2, mid(cy - 96), (c.temp or '–') .. ' °C', 10, S.text, 'r')
    local xdot = x2 - width('.00 %')
    if n <= 6 then
        for k = 1, n do
            local r, step = cpu_radius(k, n)
            ring(cx, cy, r, step - 1.5, 0, 240, c.threads[k] / 100, S.rings, 0.8 - (k - 1) * 0.4 / n)
            text(x2 - 48, mid(cy - r), 'CPU ' .. k, 10, S.text, 'r')
            text_dot(xdot, mid(cy - r), string.format('%.2f %%', c.threads[k]))
        end
    else
        cpu_segments(cx, cy, c.threads, c.groups)
        ring(cx, cy, 60, 13, 0, 240, c.total / 100, S.rings, 0.8)
        ring(cx, cy, 48, 8, 0, 240, c.load / n, S.rings, 0.6)
        -- performance, efficient and, on some, low power cores
        local kinds = n .. ' threads'
        if #c.groups > 1 then
            local g = {}
            for i, count in ipairs(c.groups) do g[i] = count .. (({ 'P', 'E', 'L' })[i] or '') end
            kinds = kinds .. '  ' .. table.concat(g, '+')
        end
        text(x2, mid(cy - 80), kinds, 10, S.text, 'r')
        local xl = xdot - width('000  ')
        text(xl, mid(cy - 60), 'CPU', 10, S.text, 'r')
        text_dot(xdot, mid(cy - 60), string.format('%.2f %%', c.total))
        text(xl, mid(cy - 48), 'load', 10, S.text, 'r')
        text_dot(xdot, mid(cy - 48), string.format('%.2f', c.load))
    end
    for k, p in ipairs(c.top) do
        local y = mid(cy + (k - 2) * 11)
        text(12, y, fit(p[1], cx - 36))
        text_dot(cx - width('0.00') / 2 + width('0'), y, string.format('%.2f %%', p[2]))
    end
    title(42, cy + 37, 'CPU')
end

local function draw_io()
    local cx, cy = 330, 110
    local x2 = cx + 150
    local xdot = x2 - width('.00 MiB')
    for k, g in ipairs({ { 55, 12, 8 }, { 42, 11, 8 }, { 30, 10, 7 } }) do
        local p = V.io[k]
        ring(cx, cy, g[1], g[2], 180, 420, p.rate / V.io.scale, S.rings, 0.8 - (k - 1) * 0.2)
        if p.peak >= 1 then peak(cx, cy, g[1], g[2], p.peak / V.io.scale, p.peak, g[3]) end
        if p.name ~= '' then
            row_dot(cx + 8, x2, mid(cy + g[1]), p.name, human_bytes(p.rate * 1024), 50, xdot)
        end
    end
    title_at_end(cx, cy, 55, 12, 420, 'IO TOP', 5)
    for _, d in ipairs({ { 'disk writes', V.io.write, -4 }, { 'disk reads', V.io.read, 8 } }) do
        local n, unit = human_bytes(d[2] * 1024):match('^(%S+) (%S+)$')
        text(cx - 6, mid(cy + d[3]), d[1])
        text_dot(xdot, mid(cy + d[3]), n)
        text(xdot + width('.00 '), mid(cy + d[3]), unit)
    end
end

local function draw_memory()
    local cx, cy, m = 318, 249, V.memory
    local x2 = cx + 155
    local function pct(v) return v[2] > 0 and v[1] / v[2] * 100 or 0 end
    ring(cx, cy, 62, 15, 180, 420, pct(m.ram) / 100, level_colour(pct(m.ram), 80, 95), 0.8)
    ring(cx, cy, 47, 12, 180, 420, pct(m.swap) / 100, level_colour(pct(m.swap), 50, 80), 0.6)
    title_at_end(cx, cy, 62, 15, 420, 'MEMORY')
    for k, p in ipairs(m.top) do
        row_dot(cx - 14, x2, cy - 17 + k * 11, p[1], string.format('%.2f %%', p[2]), 44)
    end
    local swap, ram = pair(m.swap), pair(m.ram)
    local digits = int_digits({ swap, ram })
    text(cx + 10, mid(cy + 47), 'SWAP')
    amounts(x2, mid(cy + 47), swap, digits)
    text(cx + 10, mid(cy + 62), 'RAM')
    amounts(x2, mid(cy + 62), ram, digits)
end

local function draw_filesystems()
    local cx, cy = 182, 292
    local x2, values = cx - 9, {}
    for k, fs in ipairs(V.fs) do values[k] = pair({ fs[2], fs[3] }) end
    local xl, digits = x2, int_digits(values)
    for k, fs in ipairs(V.fs) do
        local r, used = 64.5 - (k - 0.5) * 12.5, (fs[3] or 0) > 0 and fs[2] / fs[3] * 100 or 0
        ring(cx, cy, r, 11, 0, 240, used / 100, fs.calm and S.rings or level_colour(used, 93, 98),
            0.8 - (k - 1) * 0.15)
        xl = math.min(xl, amounts(x2, mid(cy - r), values[k], digits))
    end
    for k, fs in ipairs(V.fs) do
        text(xl - 6, mid(cy - 64.5 + (k - 0.5) * 12.5), fit(fs[1], xl - 6 - (2 - PAD_L)), 10, S.text, 'r')
    end
    title(cx - 147, cy + 7, 'FILESYSTEM')
end

local function network_symbol(x, y)
    for _, b in ipairs({ { 2.5, -4, 4, 3 }, { 0, 1, 4, 3 }, { 5, 1, 4, 3 }, { 4.1, -1, 0.8, 1.2 },
        { 1.6, -0.4, 5.8, 0.8 }, { 1.6, 0, 0.8, 1 }, { 6.6, 0, 0.8, 1 } }) do
        box(x + b[1], y + b[2], b[3], b[4], S.text)
    end
end

local function draw_network()
    local cx, cy, n = 288, 383, V.net
    local x1, x2 = cx + 7, cx + 163
    ring(cx, cy, 51, 15, 180, 420, n.down / n.max_down, S.rings, 0.8)
    ring(cx, cy, 36, 10, 180, 420, n.up / n.max_up, S.rings, 0.6)
    title_at_end(cx, cy, 51, 15, 420, 'NETWORK', 8)
    local xt = cx + 58.5 * math.sin(math.rad(60)) + 8
    local xi = xt + 12
    text(xt, mid(cy - 12.5), n.iface and n.kind or 'offline')
    if n.iface then
        peak(cx, cy, 51, 15, n.peak_down / n.max_down, n.peak_down, 8)
        peak(cx, cy, 36, 10, n.peak_up / n.max_up, n.peak_up, 7)
        network_symbol(xt, cy - 1)
        -- the adapter is mostly called Ethernet too, the network says more
        text(xi, mid(cy - 1), fit(n.kind == 'Ethernet' and n.name or n.iface, x2 - xi))
    end
    if n.iface and n.essid then
        disc(xt + 4.5, cy + 14, 1.1, S.text)
        for _, r in ipairs({ 3.4, 6 }) do arc(xt + 4.5, cy + 14, r, 1.1, -45, 45, S.text, 1) end
        local l = wrap2(n.essid, x2 - xi, 11, x2 - x1)
        text(xi, mid(cy + 11), l[1])
        if l[2] then   -- a small return arrow, the rest centred below
            local x, y = xi + width(l[1]) + 4, cy + 12.5
            line(x + 6, y - 4.5, x + 6, y, 0.9, S.text, 0.6)
            line(x + 6, y, x, y, 0.9, S.text, 0.6)
            line(x + 2, y - 2, x, y, 0.9, S.text, 0.6)
            line(x, y, x + 2, y + 2, 0.9, S.text, 0.6)
            local wr = width(l[2])
            text(math.max(x1, math.min(xi + (width(l[1]) - wr) / 2, x2 - wr)), mid(cy + 22), l[2])
        end
    end
    -- addresses in one column; IPv6 on two lines if it is too long
    local xv = x1 + width('IPv4') + 2.5 * width(' ')
    local rows = { { 66, 'Local', 'IPv4', n.ip or '–' }, { 77, 'Public', 'IPv4', n.nat or n.public or '–' } }
    if n.ip6 and width(n.ip6) > x2 - xv then
        local pos = 0
        for _ = 1, 4 do pos = n.ip6:find(':', pos + 1, true) or pos end
        rows[3] = { 88, nil, 'IPv6', n.ip6:sub(1, pos) }
        rows[4] = { 99, nil, nil, n.ip6:sub(pos + 1) }
    else
        rows[3] = { 88, nil, 'IPv6', n.ip6 or '–' }
    end
    for _, r in ipairs(rows) do
        local y = mid(cy + r[1])
        if r[2] then text(x1 - width(' '), y, r[2], 10, S.text, 'r') end
        text(x1, y, r[3])
        text(xv, y, r[4])
    end
    if not n.nat and n.public and (n.levels or 0) >= 2 then
        text(xv + width(n.public) + 1, mid(cy + 77) - 3, n.levels, 7)
    end
    -- rates after the label, totals at the right edge
    local xdot = x1 + width('Down') + 8 + width('000')
    for _, d in ipairs({ { 'Up', 36, n.up, n.total_up }, { 'Down', 51, n.down, n.total_down } }) do
        local y = mid(cy + d[2])
        text(x1, y, d[1])
        text_dot(xdot, y, n.iface and human_bytes(d[3] * 1024) or '–')
        if n.iface and d[4] then
            local xs = amounts(x2, y, { human_bytes(d[4]) }, 1) - width(' ')
            text(xs, mid(cy + d[2], 12), '∑', 12, S.text, 'r')
        end
    end
end

local function draw_battery()
    local cx, cy, b = 268, 508, V.battery
    disc(cx, cy, 11.5, S.ring_bg, 0.6 * S.ring_bg_alpha)
    if not b then
        local p = {}
        for i, q in ipairs({ { 1.5, -8 }, { -4.5, 1 }, { -0.5, 1 }, { -1.5, 8 }, { 4.5, -1 }, { 0.5, -1 } }) do
            p[i] = string.format('%s%.3f,%.3f', i > 1 and 'LineTo ' or '', sx(cx + q[1] * 0.9), sy(cy + q[2] * 0.9))
        end
        send('ShapeBattery', 'Bolt', table.concat(p, ' | ') .. ' | ClosePath 1')
        add('Path Bolt | StrokeWidth 0 | Fill Color 255,255,255,255')
        title(cx + 23, cy + 4, 'AC POWER')
        return
    end
    local two = #b.percent > 1
    for k, g in ipairs(two and { { 22.5, 6, 0.8 }, { 16.5, 4, 0.6 } } or { { 20, 11, 0.8 } }) do
        local p = b.percent[k]
        ring(cx, cy, g[1], g[2], 180, 420, p / 100, level_colour(p, 30, 10, true), g[3])
    end
    title(cx + 23, cy + 4, 'BATTERY')
    text(cx, mid(cy, 11), b.status:sub(1, 1):upper(), 11, 0xffffff, 'c')
    text(cx + 7, mid(cy + 20), (two and string.format('%d %% / %d %%', b.percent[1], b.percent[2])
        or string.format('%d %%', b.percent[1])) .. '  ' .. b.status)
    text(cx + 7, mid(cy + 32), b.time)
end

-- Ticks from the outer edge inwards, every major-th one longer
local function ticks(cx, cy, r, th, n, major, frac)
    for i = 0, n do
        local len = i % major == 0 and th * 0.35 or th * 0.22
        local x0, y0 = on_ring(cx, cy, r + th / 2, 240 * i / n)
        local x1, y1 = on_ring(cx, cy, r + th / 2 - len, 240 * i / n)
        line(x0, y0, x1, y1, 1, i / n < frac and S.ring_bg or S.rings, 1)
    end
end

local function draw_clock()
    local cx, cy, t = 198, 450, os.date('*t')
    for _, g in ipairs({ { 37.2, 14.4, t.sec / 60, 0.8, 60, 5 }, { 22.8, 10.8, t.min / 60, 0.6, 12, 3 },
        { 12, 7.2, t.hour / 24, 0.4, 24, 6 } }) do
        ring(cx, cy, g[1], g[2], 0, 240, g[3], S.rings, g[4])
        ticks(cx, cy, g[1], g[2], g[5], g[6], g[3])
    end
    local M = 'Michroma'
    local xr, y = cx - 17, mid(cy - 44.4, 13, M)   -- y: centre of the date
    text(xr, mid(y, 13, M), SKIN:GetMeasure('Date'):GetStringValue(), 13, S.title, 'r', M)
    local time = trim(SKIN:GetMeasure('Time'):GetStringValue())
    local digits, ampm = time:match('^([%d:.]+)%s+(%a[%a.]*)$')
    text_tabular(xr, mid(y + 22, 22, M), digits or time, 22, S.text, M)
    if ampm then text(xr, mid(y + 39, 11, M), ampm, 11, S.text, 'r', M) end
end

local function draw_system()
    local s, x = V.system, BASE_W / 2 - PAD_L
    text(x, 564, s.name, 14, S.title, 'c', 'Michroma')
    local up = 'up ' .. s.uptime
    if (s.updates or 0) > 0 then
        up = up .. ' · ' .. s.updates .. (s.updates == 1 and ' update pending' or ' updates pending')
    end
    text(x, 581, up, 10, S.text, 'c')
end

---------------------------------------------------------- show and hide ----

local collapsed, slide, shown = false, nil, false

-- The bar is another skin: it gets the state and the colour when they change
local told
local function tell_bar()
    local call = string.format("state(%s, '%06x')", tostring(collapsed), S.title)
    if call == told then return end
    told = call
    SKIN:Bang('!CommandMeasure', 'Script', call, SKIN:GetVariable('ROOTCONFIG') .. '\\Bar')
end

local function draw_all()
    n_text = 0
    local draw = { draw_back, draw_cpu, draw_io, draw_memory, draw_filesystems, draw_network, draw_battery, draw_clock }
    for i, name in ipairs(SECTIONS) do
        section(name, draw[i])
        send('Shape' .. name, 'Hidden', '0')
    end
    draw_system()
    for i = n_text + 1, TEXTS do send('T' .. i, 'Hidden', '1') end
end

local function move(x)
    shift = x
    for _, name in ipairs(SECTIONS) do send('Shape' .. name, 'X', string.format('%.2f', x)) end
    for i = 1, math.min(n_text, TEXTS) do place(i) end
end

local function show_now()
    SKIN:Bang('!UpdateMeter', '*')
    SKIN:Bang('!Redraw')
end

-- What is outside costs nothing
local function hide_all()
    for _, name in ipairs(SECTIONS) do send('Shape' .. name, 'Hidden', '1') end
    for i = 1, TEXTS do send('T' .. i, 'Hidden', '1') end
end

function toggle()
    if not V then return end
    collapsed = not collapsed
    SKIN:Bang('!WriteKeyValue', 'Variables', 'Collapsed', collapsed and '1' or '0', SKIN:GetVariable('@') .. 'Settings.inc')
    tell_bar()
    if not collapsed then draw_all() end
    slide = { from = shift, to = collapsed and BASE_W * S.scale or 0, start = os.clock() }
    SKIN:Bang('!CommandMeasure', 'Slide', 'Stop 1')
    SKIN:Bang('!CommandMeasure', 'Slide', 'Execute 1')
end

function slide_step()
    if not slide then return end
    local p = math.min(1, (os.clock() - slide.start) / 0.3)
    move(slide.from + (slide.to - slide.from) * p * p * (3 - 2 * p))   -- starts and ends gently
    if p == 1 then
        slide = nil
        if collapsed then hide_all() end
    end
    show_now()
end

------------------------------------------------------------------ main ----

function Initialize()
    for name, m in pairs(modules.metrics) do
        fonts[name] = {
            ascent = m.ascent / m.em, digit = m.digit / m.em,
            -- not in this font: Windows takes another one, mostly wider
            advance = function(c) return m.widths[c] and m.widths[c] / m.em or c >= 0x2e80 and 1 or 0.6 end,
        }
    end
    local function colour(name) return tonumber(SKIN:GetVariable(name, ''), 16) end
    S = {
        scale = tonumber(SKIN:GetVariable('Scale')) or 1.3,
        panel = colour('PanelColour') or 0x101418,
        shadow_soft = tonumber(SKIN:GetVariable('ShadowSoft', '0')) or 0,
        back_alpha = tonumber(SKIN:GetVariable('PanelAlpha')) or 0.55,
        rings = colour('Rings'), title = colour('Titles'), text = colour('Text'),
        ring_bg = colour('RingBg'), ring_bg_alpha = tonumber(SKIN:GetVariable('RingBgAlpha')),
        ring_fade = 1, dim = 0.36,
        warn = 0xff7200, crit = 0xff000d,
    }
    if SKIN:GetVariable('Look') == 'transparent' then S.shadow = colour('Shadow') else S.back = S.panel end
    collapsed = SKIN:GetVariable('Collapsed') == '1'
    -- without the dark box, light rings would vanish on light pictures
    S.bare = SKIN:GetVariable('Theme') == 'auto' and not S.back
    set_colours('', '', SKIN:GetVariable('Light'))
    if SKIN:GetVariable('Test') == '1' then
        V = modules.test()
    else
        read_values = modules.values(SKIN)
    end
end

-- Theme auto: colours of the desktop picture, asked for when it changes
local picture

-- The empty part of the rings on a bare picture, made from the ring colour
local function empty_rings()
    if not S.bare then return end
    local c = { math.floor(S.rings / 65536) % 256, math.floor(S.rings / 256) % 256, S.rings % 256 }
    local style, alpha = SKIN:GetVariable('EmptyRings'), 1
    local sum = math.max(c[1], c[2], c[3]) + math.min(c[1], c[2], c[3])
    local function mix(f) return math.floor(f(c[1])) * 65536 + math.floor(f(c[2])) * 256 + math.floor(f(c[3])) end
    if style == 'shade' then           -- the same hue, dark
        S.ring_bg = mix(function(v) return v * S.dim end)
    elseif style == 'contrast' then    -- the opposite hue, dark
        S.ring_bg = mix(function(v) return (sum - v) * 0.42 end)
    elseif style == 'tint' then        -- the same colour, translucent
        S.ring_bg, alpha = S.rings, 0.5
    else
        S.ring_bg = 0x3a3f45
    end
    S.ring_bg_alpha, S.ring_fade = alpha, 0.92
end

function set_colours(rings, titles, light)
    -- darker empty rings on a light picture, lighter ones on a dark picture
    light = tonumber(light)
    if light then S.dim = math.max(0.28, math.min(0.46, 0.5 - light * 0.0024)) end
    S.rings, S.title = tonumber(rings, 16) or S.rings, tonumber(titles, 16) or S.title
    empty_rings()
end

function take_colours()   -- when info.ps1 has finished
    local out = SKIN:GetMeasure('InfoColour'):GetStringValue()
    local rings, titles, light = out:match('rings=(%x+)'), out:match('titles=(%x+)'), out:match('light=(%d+)')
    if not (rings and titles and light) then return end
    set_colours(rings, titles, light)
    -- kept for the next start, so that it does not begin in another colour
    local file = SKIN:GetVariable('@') .. 'Themes\\auto.inc'
    for key, value in pairs({ Rings = rings, Titles = titles, Light = light }) do
        if SKIN:GetVariable(key) ~= value then SKIN:Bang('!WriteKeyValue', 'Variables', key, value, file) end
    end
end

local function watch_picture()
    local now = SKIN:GetMeasure('Wallpaper'):GetStringValue() .. SKIN:GetMeasure('WallpaperHistory'):GetStringValue()
    if now == picture then return end
    picture = now
    -- right edge, middle of the height above the taskbar, as bar.lua places it
    local n = tonumber(SKIN:GetVariable('Monitor')) or 0
    local function size(name)
        return tonumber((SKIN:ReplaceVariables('#' .. name .. (n > 0 and '@' .. n or '') .. '#')))
            or tonumber(SKIN:GetVariable(name))
    end
    local sw, sh = size('SCREENAREAWIDTH'), size('SCREENAREAHEIGHT')
    local w, h = 522 * S.scale / sw, BASE_H * S.scale / sh
    local y = (size('WORKAREAY') - size('SCREENAREAY') + size('WORKAREAHEIGHT') / 2) / sh - h / 2
    SKIN:Bang('!SetVariable', 'Place', string.format('%.3f,%.3f,%.3f,%.3f,%.4f',
        math.max(0, 1 - w), math.max(0, y), math.min(1, w), math.min(1, h), sw / sh))
    SKIN:Bang('!UpdateMeasure', 'InfoColour')
    SKIN:Bang('!CommandMeasure', 'InfoColour', 'Run')
end

local updates = 0
function Update()
    updates = updates + 1
    if SKIN:GetVariable('Theme') == 'auto' then watch_picture() end
    if read_values then V = read_values() end
    if not V then return 0 end   -- nothing is shown until the values are valid
    tell_bar()
    if collapsed and not slide then
        move(BASE_W * S.scale)
        hide_all()
    else
        draw_all()
    end
    -- Values are there: fade in, the bar too. Not in the first update, which
    -- comes before OnRefreshAction hides the skin
    if not shown and updates > 1 then
        shown = true
        show_now()
        SKIN:Bang('!ShowFade')
        SKIN:Bang('!ShowFade', SKIN:GetVariable('ROOTCONFIG') .. '\\Bar')
    end
    return n_text
end

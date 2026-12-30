local Players = game:GetService("\080\108\097\121\101\114\115") local TweenService = game:GetService("\084\119\101\101\110\083\101\114\118\105\099\101")
local UIS = game:GetService("\085\115\101\114\073\110\112\117\116\083\101\114\118\105\099\101") local RunService = game:GetService("\082\117\110\083\101\114\118\105\099\101")
local Stats = game:GetService("\083\116\097\116\115") local RepStorage = game:GetService("\082\101\112\108\105\099\097\116\101\100\083\116\111\114\097\103\101")
local TeleportService = game:GetService("\084\101\108\101\112\111\114\116\083\101\114\118\105\099\101") local MarketplaceService = game:GetService("\077\097\114\107\101\116\112\108\097\099\101\083\101\114\118\105\099\101")
local HttpService = game:GetService("\072\116\116\112\083\101\114\118\105\099\101") local Lighting = game:GetService("\076\105\103\104\116\105\110\103")
local getRbxSettings = settings local lp = Players.LocalPlayer local pg = lp:WaitForChild("\080\108\097\121\101\114\071\117\105") local cam = workspace.CurrentCamera
do local started = os.clock() while (not cam or cam.ViewportSize.X < 200 or cam.ViewportSize.Y < 200) and os.clock() - started < 10 do task.wait() cam
= workspace.CurrentCamera end end local OWNER = "\076\117\107\095\067\049\049" local KINDS = {"\097\100\109\105\110\115", "\109\111\100\115", "\116\101\115\116\101\114\115"}
local COOWNER = "\116\104\101\115\116\114\111\110\103\101\115\116\050\049\049\050\051" local function isStaff(name) name = name:lower() return name ==
OWNER:lower() or name == COOWNER:lower() end local BUILD = "\116\101\115\116\101\114" local STATIC_ADMINS = {} local STATIC_MODS = {} local STATIC_TESTERS
= {} local STATIC_TESTER_STARTS = {} local function inList(list, name) for _, n in ipairs(list or {}) do if tostring(n):lower() == name:lower() then return
true end end return false end local role if BUILD == "\111\119\110\101\114" then role = "\111\119\110\101\114" elseif BUILD == "\109\111\100" then role
= "\109\111\100" else role = lp:GetAttribute("\076\086\082\111\108\101") if not role then local n = lp.Name:lower() if n == OWNER:lower() then role = "\111\119\110\101\114"
elseif n == COOWNER:lower() then role = "\099\111\111\119\110\101\114" elseif inList(STATIC_ADMINS, lp.Name) then role = "\097\100\109\105\110" elseif
inList(STATIC_MODS, lp.Name) then role = "\109\111\100" else role = "\116\101\115\116\101\114" end end end local function deny(msg) pcall(function() game:GetService("\083\116\097\114\116\101\114\071\117\105"):SetCore("\083\101\110\100\078\111\116\105\102\105\099\097\116\105\111\110",
{Title = "\076\045\086", Text = msg, Duration = 8}) end) end local isAdmin = BUILD == "\111\119\110\101\114" and (role == "\111\119\110\101\114" or role
== "\099\111\111\119\110\101\114" or role == "\097\100\109\105\110" or role == "\109\111\100") local guiParent = pg do local ok, h = pcall(function() return
gethui() end) if ok and typeof(h) == "\073\110\115\116\097\110\099\101" then guiParent = h end end for _, p in ipairs({pg, guiParent}) do local old = p:FindFirstChild("\065\112\112\076\097\117\110\099\104\101\114")
if old then old:Destroy() end local oldB = p:FindFirstChild("\076\086\066\097\110\110\101\100") if oldB then oldB:Destroy() end end local LVNET = {url
= "\104\116\116\112\115\058\047\047\108\045\118\045\112\097\110\101\108\045\100\101\102\097\117\108\116\045\114\116\100\098\046\102\105\114\101\098\097\115\101\105\111\046\099\111\109"}
LVNET.blacklist = {} LVNET.times = {5, 10, 30, 60} LVNET.sign = function(path) if BUILD ~= "\111\119\110\101\114" or type(readfile) ~= "\102\117\110\099\116\105\111\110"
then return path end local ok, key = pcall(readfile, "\076\086\095\107\101\121\046\116\120\116") key = ok and type(key) == "\115\116\114\105\110\103" and
key:match("\094\037\115\042\040\046\045\041\037\115\042\036") or "" if key == "" then return path end return path .. (path:find("\063", 1, true) and "\038"
or "\063") .. "\097\117\116\104\061" .. key end LVNET.call = function(method, path, body) local req = (syn and syn.request) or request or http_request
or (http and http.request) if LVNET.url == "" or type(req) ~= "\102\117\110\099\116\105\111\110" then return false end local ok, res = pcall(req, {Url
= LVNET.url .. (method == "\071\069\084" and path or LVNET.sign(path)), Method = method, Headers = {["\067\111\110\116\101\110\116\045\084\121\112\101"]
= "\097\112\112\108\105\099\097\116\105\111\110\047\106\115\111\110"}, Body = body ~= nil and HttpService:JSONEncode(body) or nil}) if not ok or type(res)
~= "\116\097\098\108\101" then return false end local code = res.StatusCode or res.status_code or 0 if code < 200 or code >= 300 then return false end
local raw = res.Body or res.body or "" if raw == "" or raw == "\110\117\108\108" then return true, nil end local okd, dec = pcall(function() return HttpService:JSONDecode(raw)
end) return true, okd and dec or nil end LVNET.modCode = function() if type(readfile) ~= "\102\117\110\099\116\105\111\110" then return "" end local ok,
code = pcall(readfile, "\076\086\095\109\111\100\046\116\120\116") return ok and type(code) == "\115\116\114\105\110\103" and code:match("\094\037\115\042\040\046\045\041\037\115\042\036")
or "" end LVNET.banOf = function(userId) local ok, rec = LVNET.call("\071\069\084", "\047\108\118\098\097\110\115\047" .. userId .. "\046\106\115\111\110")
if ok and type(rec) == "\116\097\098\108\101" then return rec end return nil end LVNET.showBanned = function(rec) local function esc(x) return (tostring(x):gsub("\038",
"\038\097\109\112\059"):gsub("\060", "\038\108\116\059"):gsub("\062", "\038\103\116\059")) end local by = tostring(rec.by or OWNER) local byGold = by:lower()
== OWNER:lower() or by:lower() == COOWNER:lower() local function tween(o, t, props, style, dir) TweenService:Create(o, TweenInfo.new(t, style or Enum.EasingStyle.Quint,
dir or Enum.EasingDirection.Out), props):Play() end local sg = Instance.new("\083\099\114\101\101\110\071\117\105") sg.Name = "\076\086\066\097\110\110\101\100";
sg.ResetOnSpawn = false; sg.IgnoreGuiInset = true; sg.DisplayOrder = 1000 sg.ZIndexBehavior = Enum.ZIndexBehavior.Sibling sg.Parent = guiParent local blur
= Instance.new("\066\108\117\114\069\102\102\101\099\116") blur.Size = 0 pcall(function() blur.Parent = Lighting end) tween(blur, 0.7, {Size = 18}) local
dim = Instance.new("\070\114\097\109\101") dim.Size = UDim2.fromScale(1, 1); dim.BackgroundColor3 = Color3.new(0, 0, 0); dim.BackgroundTransparency = 1;
dim.BorderSizePixel = 0; dim.Parent = sg tween(dim, 0.6, {BackgroundTransparency = 0.45}) local card = Instance.new("\067\097\110\118\097\115\071\114\111\117\112")
card.AnchorPoint = Vector2.new(0.5, 0.5); card.Position = UDim2.fromScale(0.5, 0.5); card.Size = UDim2.fromOffset(440, 262) card.BackgroundColor3 = Color3.fromRGB(16,
16, 20); card.BackgroundTransparency = 0.2; card.BorderSizePixel = 0 card.GroupTransparency = 1; card.Parent = sg local cs = Instance.new("\085\073\083\099\097\108\101")
cs.Scale = 0.9 * math.min(1, (workspace.CurrentCamera.ViewportSize.X - 30) / 440) cs.Parent = card local cc = Instance.new("\085\073\067\111\114\110\101\114");
cc.CornerRadius = UDim.new(0, 26); cc.Parent = card local st = Instance.new("\085\073\083\116\114\111\107\101") st.Thickness = 1.5; st.Color = Color3.new(1,
1, 1); st.Transparency = 0.5; st.ApplyStrokeMode = Enum.ApplyStrokeMode.Border; st.Parent = card local sh = Instance.new("\070\114\097\109\101") sh.Size
= UDim2.fromScale(1, 1); sh.BackgroundColor3 = Color3.new(1, 1, 1); sh.BorderSizePixel = 0; sh.Parent = card local shg = Instance.new("\085\073\071\114\097\100\105\101\110\116")
shg.Rotation = 90 shg.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0.86), NumberSequenceKeypoint.new(0.5, 0.96), NumberSequenceKeypoint.new(1,
0.99)}) shg.Parent = sh local line = Instance.new("\070\114\097\109\101") line.Size = UDim2.new(1, 0, 0, 3); line.BackgroundColor3 = Color3.fromRGB(214,
66, 78); line.BorderSizePixel = 0; line.Parent = card local lg = Instance.new("\085\073\071\114\097\100\105\101\110\116") lg.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0,
1), NumberSequenceKeypoint.new(0.3, 0), NumberSequenceKeypoint.new(0.7, 0), NumberSequenceKeypoint.new(1, 1)}) lg.Parent = line local function label(txt,
size, font, color, pos, sz, wrap) local l = Instance.new("\084\101\120\116\076\097\098\101\108") l.BackgroundTransparency = 1; l.Text = txt; l.TextSize
= size; l.Font = font; l.TextColor3 = color l.TextXAlignment = Enum.TextXAlignment.Left; l.TextYAlignment = Enum.TextYAlignment.Top l.Position = pos; l.Size
= sz; l.TextWrapped = wrap or false; l.RichText = true; l.Parent = card return l end local dot = Instance.new("\070\114\097\109\101") dot.Position = UDim2.fromOffset(26,
28); dot.Size = UDim2.fromOffset(10, 10); dot.BackgroundColor3 = Color3.fromRGB(214, 66, 78); dot.BorderSizePixel = 0; dot.Parent = card local dc = Instance.new("\085\073\067\111\114\110\101\114");
dc.CornerRadius = UDim.new(1, 0); dc.Parent = dot label("\076\045\086", 12, Enum.Font.GothamBold, Color3.fromRGB(150, 150, 158), UDim2.fromOffset(44, 24),
UDim2.fromOffset(100, 16)) label("\089\111\117\039\114\101\032\098\097\110\110\101\100", 32, Enum.Font.GothamBold, Color3.new(1, 1, 1), UDim2.fromOffset(26,
50), UDim2.new(1, -52, 0, 40)) label("\066\097\110\110\101\100\032\098\121\032\060\102\111\110\116\032\099\111\108\111\114\061\034" .. (byGold and "\035\070\053\067\052\052\054"
or "\035\070\070\070\070\070\070") .. "\034\062" .. esc(by) .. "\060\047\102\111\110\116\062", 18, Enum.Font.GothamMedium, Color3.fromRGB(205, 205, 212),
UDim2.fromOffset(26, 98), UDim2.new(1, -52, 0, 24)) local reason = tostring(rec.reason or "") if reason ~= "" then label("\082\101\097\115\111\110\058\032"
.. esc(reason), 14, Enum.Font.Gotham, Color3.fromRGB(170, 170, 178), UDim2.fromOffset(26, 130), UDim2.new(1, -52, 0, 38), true) end local when = type(rec.time)
== "\110\117\109\098\101\114" and os.date("\037\100\032\037\098\032\037\089", rec.time) or "\101\097\114\108\105\101\114" label("\066\097\110\110\101\100\032\111\110\032"
.. when .. "\032\032\045\032\032\076\045\086\032\119\105\108\108\032\110\111\116\032\114\117\110\032\111\110\032\116\104\105\115\032\097\099\099\111\117\110\116\046",
12, Enum.Font.GothamMedium, Color3.fromRGB(130, 130, 138), UDim2.fromOffset(26, 186), UDim2.new(1, -52, 0, 16)) local close = Instance.new("\084\101\120\116\066\117\116\116\111\110")
close.AnchorPoint = Vector2.new(1, 1); close.Position = UDim2.new(1, -22, 1, -20); close.Size = UDim2.fromOffset(112, 38) close.BackgroundColor3 = Color3.new(1,
1, 1); close.BorderSizePixel = 0; close.AutoButtonColor = false close.Text = "\067\108\111\115\101"; close.Font = Enum.Font.GothamBold; close.TextSize
= 14; close.TextColor3 = Color3.fromRGB(16, 16, 20); close.Parent = card local cb = Instance.new("\085\073\067\111\114\110\101\114"); cb.CornerRadius =
UDim.new(1, 0); cb.Parent = close close.MouseEnter:Connect(function() tween(close, 0.15, {BackgroundColor3 = Color3.fromRGB(225, 225, 232)}) end) close.MouseLeave:Connect(function()
tween(close, 0.2, {BackgroundColor3 = Color3.new(1, 1, 1)}) end) close.MouseButton1Click:Connect(function() tween(card, 0.3, {GroupTransparency = 1});
tween(dim, 0.3, {BackgroundTransparency = 1}); tween(blur, 0.3, {Size = 0}) task.delay(0.4, function() sg:Destroy(); blur:Destroy() end) end) tween(card,
0.5, {GroupTransparency = 0}) tween(cs, 0.6, {Scale = math.min(1, (workspace.CurrentCamera.ViewportSize.X - 30) / 440)}, Enum.EasingStyle.Back) end do
if lp.Name:lower() ~= OWNER:lower() then local why = LVNET.blacklist[lp.UserId] or LVNET.blacklist[lp.Name:lower()] local rec = why and {by = OWNER, reason
= type(why) == "\115\116\114\105\110\103" and why or "", time = os.time()} or nil if not rec and LVNET.url ~= "" then rec = LVNET.banOf(lp.UserId) end
if rec then LVNET.showBanned(rec) return end end end if LVNET.url ~= "" and BUILD == "\116\101\115\116\101\114" and (role == "\116\101\115\116\101\114"
or role == "\109\111\100") then local okM, recM = LVNET.call("\071\069\084", "\047\108\118\116\101\097\109\047\109\111\100\115\047" .. lp.UserId .. "\046\106\115\111\110")
if okM and type(recM) == "\116\097\098\108\101" then role = "\109\111\100" end if role == "\116\101\115\116\101\114" then task.spawn(function() LVNET.call("\080\085\084",
"\047\108\118\116\101\097\109\047\116\101\115\116\101\114\115\047" .. lp.UserId .. "\046\106\115\111\110", {id = tostring(lp.UserId), name = lp.Name, time
= os.time()}) end) end end local FILE = "\076\086\095\118\053\095\100\097\116\097\046\106\115\111\110" local data = {days = {}, games = {}, ach = {}, set
= {}, stats = {}} local hasFS = type(writefile) == "\102\117\110\099\116\105\111\110" and type(readfile) == "\102\117\110\099\116\105\111\110" and type(isfile)
== "\102\117\110\099\116\105\111\110" if hasFS then pcall(function() if isfile(FILE) then local d = HttpService:JSONDecode(readfile(FILE)) for k, v in
pairs(d) do data[k] = v end end end) end data.days = data.days or {}; data.games = data.games or {}; data.ach = data.ach or {}; data.set = data.set or
{}; data.stats = data.stats or {} data.team = data.team or {} data.team.admins = data.team.admins or {} data.team.testers = data.team.testers or {} data.team.mods
= data.team.mods or {} local S = {mode = "\100\097\114\107", glass = 4, round = 2, accent = 1, vig = 2, anim = true, speed = 1, live = true, avatar = true,
quick = true, pill = true, uiq = 3, gq = 2, sound = "", res = 3, vol = 1, size = 3, hue = 0.6, blur = true, islStyle = 1, islCol = 1, popStyle = 1, popCol
= 2, popTime = 2} for k, v in pairs(data.set) do if S[k] ~= nil and type(S[k]) == type(v) then S[k] = v end end if not data.liveOff then data.liveOff =
true S.live, data.set.live = false, false end if not data.speedReset then data.speedReset = true S.speed, data.set.speed = 1, 1 end S.speed = math.clamp(S.speed,
0.1, 2) if S.res < 1 or S.res > 3 then local vy = cam.ViewportSize.Y S.res = (vy >= 1900 and 3) or (vy >= 1250 and 2) or 1 end S.res = math.floor(S.res)
S.size = math.clamp(math.floor(S.size), 1, 4) local RQ = { {thumb = 180, icon = 150, line = 1.0, sim = 180, blur = 0.9}, {thumb = 352, icon = 150, line
= 1.25, sim = 300, blur = 1.0}, {thumb = 420, icon = 150, line = 1.5, sim = 480, blur = 1.1}, } local resVer = 0 local applyRes local autoLite, lowN =
false, 0 local function THUMB() local n = RQ[S.res].thumb; return "\038\119\061" .. n .. "\038\104\061" .. n end S.hue = math.clamp(S.hue, 0, 1) S.islStyle
= math.clamp(math.floor(S.islStyle), 1, 7) S.islCol = math.clamp(math.floor(S.islCol), 1, 3) S.popStyle = math.clamp(math.floor(S.popStyle), 1, 5) S.popCol
= math.clamp(math.floor(S.popCol), 1, 3) S.popTime = math.clamp(math.floor(S.popTime), 1, #LVNET.times) S.vol = math.clamp(S.vol, 0, 1) local function
calcK() local v = cam.ViewportSize local base = ({0.95, 1, 1.05, 1.10})[S.size] return math.clamp(math.min(base, (v.X - 20) / 920, (v.Y - 20) / 540), 0.35,
2) end local K = calcK() local PT = {0.1, 0.28, 0.46, 0.65} local WT = {0.03, 0.12, 0.3, 0.5} local RAD = {0.4, 1, 1.7} local VIGK = {0.1, 0.32, 0.65}
local PAL = { dark = {bg = Color3.fromRGB(7, 7, 8), panel = Color3.fromRGB(17, 17, 19), panel2 = Color3.fromRGB(36, 36, 39), solid = Color3.fromRGB(22,
22, 24), text = Color3.fromRGB(255, 255, 255), sub = Color3.fromRGB(162, 162, 168), stroke = Color3.fromRGB(255, 255, 255)}, light = {bg = Color3.fromRGB(231,
235, 243), panel = Color3.fromRGB(255, 255, 255), panel2 = Color3.fromRGB(219, 225, 237), solid = Color3.fromRGB(250, 251, 254), text = Color3.fromRGB(17,
21, 33), sub = Color3.fromRGB(92, 100, 122), stroke = Color3.fromRGB(44, 54, 86)}, } local ACC = { {"\077\111\110\111", nil, Color3.fromRGB(26, 26, 28),
Color3.fromRGB(240, 240, 244), Color3.fromRGB(110, 110, 118), Color3.fromRGB(255, 255, 255)}, } local function accEntry(name, c) local h, s, v = c:ToHSV()
local deep = Color3.fromHSV(h, math.min(1, s * 1.08), v * 0.36) local mid = Color3.fromHSV(h, math.min(1, s * 1.0), v * 0.82) local light = Color3.fromHSV(h,
s * 0.3, 1) return {name, c, deep, c, mid, light} end for _, e in ipairs({ {"\079\099\101\097\110", 72, 160, 255}, {"\083\097\103\101", 98, 214, 160},
{"\065\109\098\101\114", 255, 188, 56}, {"\082\111\115\101", 255, 108, 168}, {"\086\105\111\108\101\116", 170, 128, 255}, {"\067\114\105\109\115\111\110",
255, 82, 104}, {"\077\105\110\116", 52, 230, 200}, {"\083\117\110\115\101\116", 255, 140, 70}, {"\083\107\121", 100, 204, 255}, {"\076\105\109\101", 184,
238, 84}, }) do table.insert(ACC, accEntry(e[1], Color3.fromRGB(e[2], e[3], e[4]))) end local CUSTOM_IDX = #ACC + 1 local function setCustom(h) ACC[CUSTOM_IDX]
= accEntry("\067\117\115\116\111\109", Color3.fromHSV(h, 0.78, 1)) end setCustom(S.hue) S.accent = math.clamp(math.floor(S.accent), 1, #ACC) local GREEN
= Color3.fromRGB(72, 214, 128) local GOLD_RING = Color3.fromRGB(255, 200, 64) local SILVER_RING = Color3.fromRGB(205, 211, 224) local BLUE_RING = Color3.fromRGB(96,
168, 255) local BROWN_RING = Color3.fromRGB(184, 118, 66) local RING = {owner = GOLD_RING, coowner = GOLD_RING, admin = SILVER_RING, mod = BLUE_RING, tester
= BROWN_RING} local RING_TAB = {admins = SILVER_RING, mods = BLUE_RING, testers = BROWN_RING} local TAGS = {admins = "\065\100\109\105\110", mods = "\077\111\100",
testers = "\084\101\115\116\101\114"} local RED = Color3.fromRGB(214, 66, 78) local reg, corners, refreshers = {}, {}, {} local ISL = { styles = { {name
= "\067\108\097\115\115\105\099", w = 196, h = 40, ew = 340, r = 22, mode = "\112\105\108\108", stats = true, pv = {46, 14, 7}}, {name = "\067\111\109\112\097\099\116",
w = 128, h = 40, ew = 340, r = 22, mode = "\112\105\108\108", stats = false, pv = {30, 14, 7}}, {name = "\087\105\100\101", w = 268, h = 40, ew = 340,
r = 22, mode = "\112\105\108\108", stats = true, pv = {64, 14, 7}}, {name = "\068\111\116", w = 42, h = 42, ew = 300, r = 22, mode = "\100\111\116", pv
= {16, 16, 8}}, {name = "\084\105\108\101", w = 78, h = 78, ew = 250, r = 26, mode = "\116\105\108\101", pv = {28, 28, 9}}, {name = "\067\097\114\100",
w = 300, h = 100, ew = 340, r = 30, mode = "\099\097\114\100", pv = {64, 30, 10}}, {name = "\084\097\108\108", w = 46, h = 92, ew = 190, r = 23, mode =
"\116\097\108\108", pv = {13, 32, 6}}, }, } ISL.pops = { {name = "\067\108\097\115\115\105\099", w = 380, av = 38, fs = 14, r = 22, pv = {54, 18, 7}},
{name = "\067\111\109\112\097\099\116", w = 300, av = 28, fs = 13, r = 14, pv = {42, 14, 5}}, {name = "\066\097\110\110\101\114", w = 540, av = 40, fs
= 15, r = 18, pv = {72, 18, 6}}, {name = "\066\117\098\098\108\101", w = 380, av = 40, fs = 14, pill = true, pv = {56, 18, 9}}, {name = "\067\097\114\100",
w = 320, av = 46, fs = 15, r = 26, stack = true, pv = {42, 30, 9}}, } ISL.ly = os.clock() ISL.Y = function() if os.clock() - ISL.ly > 0.012 then task.wait()
ISL.ly = os.clock() end end local colCache, cacheA, cacheMode = {}, nil, nil local function col(kind) local p = PAL[S.mode] local a = ACC[S.accent][2]
if kind == "\098\116\110" then return a or p.text end if kind == "\098\116\110\116\101\120\116" then if a then return Color3.fromRGB(10, 10, 12) end return
p.bg end local key = (kind == "\115\117\098\098\103" and "\115\117\098") or (kind == "\116\101\120\116\098\103" and "\116\101\120\116") or kind local base
= p[key] if not a then return base end if a ~= cacheA or S.mode ~= cacheMode then colCache, cacheA, cacheMode = {}, a, S.mode end local hit = colCache[kind]
if hit then return hit end local dark = S.mode == "\100\097\114\107" local h, s = a:ToHSV() local tint = dark and Color3.fromHSV(h, math.min(1, s * 1.0),
0.5) or Color3.fromHSV(h, s * 0.55, 1) local mix = {bg = dark and 0.17 or 0.14, panel = dark and 0.17 or 0.09, panel2 = dark and 0.27 or 0.28, solid =
dark and 0.18 or 0.11, stroke = 1, sub = 0.4, subbg = 0.6, textbg = 0.55, text = 0} local m = mix[kind] or 0 local out = (kind == "\115\117\098" or kind
== "\115\117\098\098\103" or kind == "\116\101\120\116\098\103" or kind == "\115\116\114\111\107\101") and base:Lerp(a, m) or base:Lerp(tint, m) colCache[kind]
= out return out end local function tw(o, t, props, style, dir) local d = S.anim and (t / S.speed) or 0 local tr = TweenService:Create(o, TweenInfo.new(d,
style or Enum.EasingStyle.Quint, dir or Enum.EasingDirection.Out), props) tr:Play() return tr end local function paint(o, kind, dur) local pr = {} if kind
== "\116\101\120\116" or kind == "\115\117\098" or kind == "\098\116\110\116\101\120\116" then pr.TextColor3 = col(kind) elseif kind == "\115\116\114\111\107\101"
then pr.Color = col(kind) else pr.BackgroundColor3 = col(kind) if kind == "\098\103" then pr.BackgroundTransparency = WT[S.glass] elseif kind == "\112\097\110\101\108"
then pr.BackgroundTransparency = PT[S.glass] elseif kind == "\112\097\110\101\108\050" then pr.BackgroundTransparency = PT[S.glass] * 0.6 elseif kind ==
"\098\116\110" or kind == "\115\111\108\105\100" then pr.BackgroundTransparency = 0 end end if dur > 0 then TweenService:Create(o, TweenInfo.new(dur),
pr):Play() else for k, v in pairs(pr) do o[k] = v end end end local function th(o, kind) table.insert(reg, {o, kind}) paint(o, kind, 0) return o end local
GS, skinGlass = {}, nil local function retheme(instant) if skinGlass then skinGlass() end local budget = 160 for i = #reg, 1, -1 do local e = reg[i] if
e[1].Parent then local d = 0 if S.anim and not instant and budget > 0 then d = 0.35; budget = budget - 1 end paint(e[1], e[2], d) else table.remove(reg,
i) end end for _, f in ipairs(refreshers) do f() end end local FB, FM, FR = Enum.Font.GothamBold, Enum.Font.GothamMedium, Enum.Font.Gotham local function
mk(class, props, parent) local o = Instance.new(class) if o:IsA("\071\117\105\079\098\106\101\099\116") then o.BorderSizePixel = 0 o.BackgroundTransparency
= 1 end if o:IsA("\084\101\120\116\066\117\116\116\111\110") then o.AutoButtonColor = false end for k, v in pairs(props) do o[k] = v end o.Parent = parent
return o end local function rc(o, r) local c = Instance.new("\085\073\067\111\114\110\101\114") c.CornerRadius = UDim.new(0, r * RAD[S.round]) c.Parent
= o table.insert(corners, {c, r}) return c end local function recorner() for _, e in ipairs(corners) do e[1].CornerRadius = UDim.new(0, e[2] * RAD[S.round])
end end local function pill(o) local c = Instance.new("\085\073\067\111\114\110\101\114") c.CornerRadius = UDim.new(1, 0) c.Parent = o return c end local
function corner(o, r) local c = Instance.new("\085\073\067\111\114\110\101\114") c.CornerRadius = UDim.new(0, r) c.Parent = o return c end local strokes
= {} local function sk(o, tr) local s = Instance.new("\085\073\083\116\114\111\107\101") local base = tr or 0.88 s.Transparency = base do local cur GS[#GS
+ 1] = function(light) if not s.Parent then return false end if cur == light then return end cur = light s.Transparency = light and math.clamp(1 - (1 -
base) * 2.4, 0.3, 1) or base end GS[#GS]((S.mode == "\108\105\103\104\116")) end s.Thickness = RQ[S.res].line table.insert(strokes, {s, 1}) s.ApplyStrokeMode
= Enum.ApplyStrokeMode.Border s.Parent = o th(s, "\115\116\114\111\107\101") return s end skinGlass = function() local light = S.mode == "\108\105\103\104\116"
for i = #GS, 1, -1 do if GS[i](light) == false then table.remove(GS, i) end end end local function glass(o, r, soft) local tint = mk("\070\114\097\109\101",
{Size = UDim2.fromScale(1, 1), BackgroundTransparency = 0.72, BackgroundColor3 = Color3.new(0, 0, 0), ZIndex = 0}, o) rc(tint, r) do local cur GS[#GS +
1] = function(light) if not tint.Parent then return false end if cur == light then return end cur = light tint.BackgroundColor3 = light and Color3.fromRGB(150,
162, 192) or Color3.new(0, 0, 0) tint.BackgroundTransparency = light and 0.9 or 0.72 end GS[#GS]((S.mode == "\108\105\103\104\116")) end local f = mk("\070\114\097\109\101",
{Size = UDim2.fromScale(1, 1), BackgroundTransparency = 0, BackgroundColor3 = Color3.new(1, 1, 1), ZIndex = 0}, o) rc(f, r) local g = Instance.new("\085\073\071\114\097\100\105\101\110\116")
g.Rotation = 55 g.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0.91), NumberSequenceKeypoint.new(0.34, 0.985), NumberSequenceKeypoint.new(0.46,
0.945), NumberSequenceKeypoint.new(0.54, 0.99), NumberSequenceKeypoint.new(1, 0.965)}) g.Parent = f local hl = mk("\070\114\097\109\101", {Size = UDim2.fromScale(1,
1), BackgroundTransparency = 0, BackgroundColor3 = Color3.new(1, 1, 1), ZIndex = 0}, o) rc(hl, r) local hlc = Instance.new("\085\073\083\105\122\101\067\111\110\115\116\114\097\105\110\116")
hlc.MaxSize = Vector2.new(420, 240) hlc.Parent = hl local hlg = Instance.new("\085\073\071\114\097\100\105\101\110\116") hlg.Rotation = 45 hlg.Transparency
= NumberSequence.new({NumberSequenceKeypoint.new(0, 0.86), NumberSequenceKeypoint.new(0.18, 0.96), NumberSequenceKeypoint.new(0.32, 1), NumberSequenceKeypoint.new(1,
1)}) hlg.Parent = hl if r >= 24 then local sh = mk("\070\114\097\109\101", {Size = UDim2.new(1, 0, 0.45, 0), BackgroundTransparency = 0, BackgroundColor3
= Color3.new(1, 1, 1), ZIndex = 0}, o) rc(sh, r) local sg = Instance.new("\085\073\071\114\097\100\105\101\110\116") sg.Rotation = 90 sg.Transparency =
NumberSequence.new({NumberSequenceKeypoint.new(0, 0.8), NumberSequenceKeypoint.new(0.5, 0.94), NumberSequenceKeypoint.new(1, 1)}) sg.Parent = sh local
dp = mk("\070\114\097\109\101", {AnchorPoint = Vector2.new(0, 1), Position = UDim2.fromScale(0, 1), Size = UDim2.new(1, 0, 0.4, 0), BackgroundTransparency
= 0, BackgroundColor3 = Color3.new(0, 0, 0), ZIndex = 0}, o) rc(dp, r) local dg = Instance.new("\085\073\071\114\097\100\105\101\110\116") dg.Rotation
= 90 dg.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 0.84)}) dg.Parent = dp local cl = mk("\070\114\097\109\101",
{Position = UDim2.new(0, r, 0, 4), Size = UDim2.new(1, -2 * r, 0, 1), BackgroundTransparency = 0, BackgroundColor3 = Color3.new(1, 1, 1), ZIndex = 0},
o) local cg = Instance.new("\085\073\071\114\097\100\105\101\110\116") cg.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.5,
0.6), NumberSequenceKeypoint.new(1, 1)}) cg.Parent = cl local curDp GS[#GS + 1] = function(light) if not dp.Parent then return false end if curDp == light
then return end curDp = light dp.Visible = not light end GS[#GS]((S.mode == "\108\105\103\104\116")) end if not soft then local outerLine = o:FindFirstChildOfClass("\085\073\083\116\114\111\107\101")
if outerLine then outerLine.Enabled = false end local rimF = mk("\070\114\097\109\101", {Position = UDim2.fromOffset(1, 1), Size = UDim2.new(1, -2, 1,
-2), ZIndex = 0}, o) rc(rimF, math.max(r - 1, 2)) local rim = Instance.new("\085\073\083\116\114\111\107\101") rim.Thickness = 1.1 * RQ[S.res].line table.insert(strokes,
{rim, 1.1}) rim.Color = Color3.new(1, 1, 1) rim.ApplyStrokeMode = Enum.ApplyStrokeMode.Border rim.Parent = rimF local rg = Instance.new("\085\073\071\114\097\100\105\101\110\116")
rg.Rotation = 60 rg.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1), NumberSequenceKeypoint.new(0.3, 0.82), NumberSequenceKeypoint.new(0.7,
0.9), NumberSequenceKeypoint.new(1, 0.4)}) rg.Parent = rim local cur GS[#GS + 1] = function(light) if not rim.Parent then return false end if cur == light
then return end cur = light rim.Color = light and Color3.fromRGB(70, 84, 124) or Color3.new(1, 1, 1) rg.Transparency = light and NumberSequence.new({NumberSequenceKeypoint.new(0,
0.7), NumberSequenceKeypoint.new(0.5, 0.82), NumberSequenceKeypoint.new(1, 0.75)}) or NumberSequence.new({NumberSequenceKeypoint.new(0, 0.1), NumberSequenceKeypoint.new(0.3,
0.82), NumberSequenceKeypoint.new(0.7, 0.9), NumberSequenceKeypoint.new(1, 0.4)}) end GS[#GS]((S.mode == "\108\105\103\104\116")) end end local function
glassLite(o) local g = Instance.new("\085\073\071\114\097\100\105\101\110\116") g.Rotation = 60 g.Parent = o local rim = o:FindFirstChildOfClass("\085\073\083\116\114\111\107\101")
if not rim then rim = Instance.new("\085\073\083\116\114\111\107\101") rim.Parent = o end rim.ApplyStrokeMode = Enum.ApplyStrokeMode.Border local rg =
Instance.new("\085\073\071\114\097\100\105\101\110\116") rg.Rotation = 60 rg.Parent = rim local cur GS[#GS + 1] = function(light) if not g.Parent then
return false end if cur == light then return end cur = light g.Color = light and ColorSequence.new(Color3.fromRGB(255, 255, 255), Color3.fromRGB(226, 231,
243)) or ColorSequence.new(Color3.fromRGB(255, 255, 255), Color3.fromRGB(96, 96, 104)) rim.Color = light and Color3.fromRGB(70, 84, 124) or Color3.new(1,
1, 1) rim.Transparency = 0 rg.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, light and 0.7 or 0.25), NumberSequenceKeypoint.new(0.3,
0.84), NumberSequenceKeypoint.new(0.7, 0.9), NumberSequenceKeypoint.new(1, light and 0.75 or 0.55)}) end GS[#GS]((S.mode == "\108\105\103\104\116")) end
local function sheen(o, cr) local sh = mk("\070\114\097\109\101", {Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency
= 0, ZIndex = 1, Active = false, Visible = false}, o) if cr then rc(sh, cr) else pill(sh) end local g = Instance.new("\085\073\071\114\097\100\105\101\110\116")
g.Rotation = 90 g.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0.84), NumberSequenceKeypoint.new(0.55, 0.96), NumberSequenceKeypoint.new(1,
0.985)}) g.Parent = sh local cur GS[#GS + 1] = function(light) if not sh.Parent then return false end if cur == light then return end cur = light sh.BackgroundColor3
= light and Color3.fromRGB(255, 255, 255) or Color3.new(1, 1, 1) g.Transparency = light and NumberSequence.new({NumberSequenceKeypoint.new(0, 0.55), NumberSequenceKeypoint.new(1,
0.9)}) or NumberSequence.new({NumberSequenceKeypoint.new(0, 0.84), NumberSequenceKeypoint.new(0.55, 0.96), NumberSequenceKeypoint.new(1, 0.985)}) end GS[#GS]((S.mode
== "\108\105\103\104\116")) return sh end local function glassAuto(o, r) task.defer(function() if not o.Parent then return end if o:FindFirstChildWhichIsA("\085\073\076\105\115\116\076\097\121\111\117\116")
or o:FindFirstChildWhichIsA("\085\073\071\114\105\100\076\097\121\111\117\116") or o:FindFirstChildWhichIsA("\085\073\080\097\103\101\076\097\121\111\117\116")
then glassLite(o) else glass(o, r) end end) end local function pad(o, l, t, r, b) local p = Instance.new("\085\073\080\097\100\100\105\110\103") p.PaddingLeft
= UDim.new(0, l or 0) p.PaddingTop = UDim.new(0, t or 0) p.PaddingRight = UDim.new(0, r or 0) p.PaddingBottom = UDim.new(0, b or 0) p.Parent = o return
p end local function list(o, padding, horizontal) local l = Instance.new("\085\073\076\105\115\116\076\097\121\111\117\116") l.Padding = UDim.new(0, padding
or 0) l.SortOrder = Enum.SortOrder.LayoutOrder if horizontal then l.FillDirection = Enum.FillDirection.Horizontal end l.Parent = o return l end local function
T(parent, txt, size, kind, p) p = p or {} local o = mk("\084\101\120\116\076\097\098\101\108", { Text = txt, TextSize = size, Font = p.Font or FB, TextXAlignment
= p.align or Enum.TextXAlignment.Left, Position = p.Position or UDim2.new(), Size = p.Size or UDim2.new(1, 0, 0, size + 4), AnchorPoint = p.Anchor or Vector2.new(),
ZIndex = p.Z or 1, TextWrapped = p.wrap or false, TextTruncate = Enum.TextTruncate.AtEnd, }, parent) th(o, kind) return o end local fx do local live =
{} local mouseX = 0 local NS, NK = NumberSequence.new, NumberSequenceKeypoint.new local function build(st) local o = st.o if st.ov or o:FindFirstChildWhichIsA("\085\073\076\105\115\116\076\097\121\111\117\116")
or o:FindFirstChildWhichIsA("\085\073\071\114\105\100\076\097\121\111\117\116") or o:FindFirstChildWhichIsA("\085\073\080\097\100\100\105\110\103") then
return end local uc = o:FindFirstChildOfClass("\085\073\067\111\114\110\101\114") local radius = uc and uc.CornerRadius or (st.h == 1 and UDim.new(0, 16)
or UDim.new(1, 0)) local colr = col("\116\101\120\116") local bg = o.BackgroundColor3 if o.BackgroundTransparency < 0.5 and bg.R + bg.G + bg.B > 1.9 then
colr = Color3.new(0, 0, 0) end local ov = Instance.new("\070\114\097\109\101") ov.Name, ov.BorderSizePixel, ov.Size, ov.ZIndex = "\072\111\118\101\114\070\088",
0, UDim2.fromScale(1, 1), 0 if st.h == 1 and not uc and o.AbsoluteSize.Y > 40 then ov.Position = UDim2.fromOffset(-10, 2) ov.Size = UDim2.new(1, 20, 1,
-4) end ov.BackgroundColor3, ov.BackgroundTransparency = colr, 1 local function round(p) local c = Instance.new("\085\073\067\111\114\110\101\114"); c.CornerRadius
= radius; c.Parent = p end round(ov) local lg = Instance.new("\085\073\071\114\097\100\105\101\110\116") lg.Transparency = NS({NK(0, 1), NK(0.5, 0), NK(1,
1)}) lg.Parent = ov local own = o:FindFirstChildOfClass("\085\073\083\116\114\111\107\101") local hasOwn = own ~= nil and own.Enabled local edge = Instance.new("\070\114\097\109\101")
edge.BackgroundTransparency, edge.Position, edge.Size = 1, UDim2.fromOffset(1, 1), UDim2.new(1, -2, 1, -2) round(edge) local line = Instance.new("\085\073\083\116\114\111\107\101")
line.Color, line.Thickness, line.Transparency = colr, 1.2 * RQ[S.res].line, 1 line.ApplyStrokeMode = Enum.ApplyStrokeMode.Border line.Parent = edge local
eg = Instance.new("\085\073\071\114\097\100\105\101\110\116") eg.Transparency = NS({NK(0, 0.3), NK(0.5, 0), NK(1, 0.3)}) eg.Parent = line if hasOwn then
line:Destroy(); eg = nil else edge.Parent = ov end ov.Parent = o st.ov, st.lg, st.eg, st.line = ov, lg, eg, (not hasOwn) and line or nil end local function
step(st, dt) local o = st.o if not o.Parent then live[st] = nil; return end local goal = st.down and (1 - math.max(0.04, st.h - 1)) or (st.over and st.h
or 1) local lit = st.over and 1 or 0 if S.anim then local d = dt * S.speed local n = math.max(1, math.ceil(d * RQ[S.res].sim)) for _ = 1, n do st.sv =
st.sv + ((goal - st.s) * 420 - st.sv * 29) * (d / n) st.s = st.s + st.sv * (d / n) end st.g = st.g + (lit - st.g) * (1 - math.exp(-(st.over and 17 or 7)
* d)) st.flash = st.flash * math.exp(-6 * d) else st.s, st.sv, st.g, st.flash = goal, 0, lit, 0 end if st.sc then st.sc.Scale = st.s end local w = o.AbsoluteSize.X
if st.over and w > 0 then local mx = math.clamp((mouseX - o.AbsolutePosition.X) / w, 0, 1) st.x = st.x + (mx - st.x) * (1 - math.exp(-18 * dt)) end if
st.ov then local at = Vector2.new(st.x - 0.5, 0) st.lg.Offset = at if st.eg then st.eg.Offset = at end st.ov.BackgroundTransparency = 1 - math.min(1, st.g
* st.power + st.flash * 0.18) if st.line then st.line.Transparency = 1 - st.g * math.min(0.7, st.power * 4.5) end end local rim = st.rimC if rim == nil
or st.rimV ~= resVer then rim = o:FindFirstChildOfClass("\085\073\083\116\114\111\107\101") or false; st.rimC, st.rimV, st.thick = rim, resVer, nil end
if rim and rim.Enabled and rim.ApplyStrokeMode == Enum.ApplyStrokeMode.Border then st.thick = st.thick or rim.Thickness rim.Thickness = st.thick + 0.5
* st.g end if not st.over and st.g < 0.01 and math.abs(st.s - 1) < 0.001 and math.abs(st.sv) < 0.02 then if st.sc then st.sc.Scale = 1 end if rim and st.thick
then rim.Thickness = st.thick end if st.ov then st.ov:Destroy(); st.ov = nil end live[st] = nil end end RunService.RenderStepped:Connect(function(dt) if
next(live) == nil then return end mouseX = UIS:GetMouseLocation().X for st in pairs(live) do step(st, math.min(dt, 1 / 20)) end end) fx = function(o, hover)
local st = {o = o, h = hover or 1.04, s = 1, sv = 0, g = 0, x = 0.5, flash = 0, over = false, down = false} st.power = st.h == 1 and 0.07 or 0.16 if st.h
~= 1 then st.sc = Instance.new("\085\073\083\099\097\108\101") st.sc.Parent = o task.defer(function() local a = o.AnchorPoint o.Position = o.Position +
UDim2.new(o.Size.X.Scale * (0.5 - a.X), o.Size.X.Offset * (0.5 - a.X), o.Size.Y.Scale * (0.5 - a.Y), o.Size.Y.Offset * (0.5 - a.Y)) o.AnchorPoint = Vector2.new(0.5,
0.5) end) end local function wake() if not live[st] then if st.sc then st.s = st.sc.Scale end st.sv = 0 live[st] = true end end o.MouseEnter:Connect(function()
wake(); st.over = true; build(st) end) o.MouseLeave:Connect(function() wake(); st.over, st.down = false, false end) if o:IsA("\071\117\105\066\117\116\116\111\110")
then o.MouseButton1Down:Connect(function() wake(); st.down, st.flash = true, 1 end) o.MouseButton1Up:Connect(function() wake(); st.down = false; st.sv
= st.sv + 1 end) end return st.sc end end local function Btn(parent, txt, primary, size, pos, cb) local b = mk("\084\101\120\116\066\117\116\116\111\110",
{Text = txt, Font = FB, TextSize = 15, Size = size, Position = pos or UDim2.new()}, parent) if primary then th(b, "\098\116\110"); th(b, "\098\116\110\116\101\120\116")
else th(b, "\112\097\110\101\108\050"); th(b, "\116\101\120\116") end pill(b) local bst if not primary then bst = sk(b, 0.9); sheen(b) end fx(b) if bst
then b.MouseEnter:Connect(function() tw(bst, 0.25, {Transparency = 0.5}) end) b.MouseLeave:Connect(function() tw(bst, 0.4, {Transparency = 0.9}) end) end
if cb then b.MouseButton1Click:Connect(cb) end return b end local fps, ping, mem = 60, 0, 0 if setfpscap then pcall(setfpscap, 180) end local cpuMs, gpuMs,
perfLive = 0, 0, false local used = 0 local sessionSecs = 0 local pageTime = {Home = 0, Library = 0, Settings = 0} local clicks = {Home = 0, Library =
0, Settings = 0} local cur = nil local function bump(p) clicks[p] = clicks[p] + 1 end local notify, go, run, setOpen, setMin, islandMsg, applyScale, tipUpd
local openTab, achSet, playProfileSound local saveAll local dashRefresh local minimized = false local gameName = (game.Name ~= "" and game.Name) or "\084\104\105\115\032\103\097\109\101"
local nameReady = false task.spawn(function() local ok, info = pcall(function() return MarketplaceService:GetProductInfo(game.PlaceId) end) if ok and info
and info.Name then gameName = info.Name end nameReady = true end) local gui = mk("\083\099\114\101\101\110\071\117\105", {Name = "\065\112\112\076\097\117\110\099\104\101\114",
ResetOnSpawn = false, IgnoreGuiInset = true, ZIndexBehavior = Enum.ZIndexBehavior.Sibling, DisplayOrder = 100}, guiParent) local splash, spinConn do local
function stw(o, t, props, style, dirn, delayT) local tr = TweenService:Create(o, TweenInfo.new(t, style or Enum.EasingStyle.Quint, dirn or Enum.EasingDirection.Out,
0, false, delayT or 0), props) tr:Play() return tr end local WHITE = Color3.new(1, 1, 1) local accent = (ACC[S.accent] and ACC[S.accent][2]) or WHITE local
roleC = (role == "\109\111\100" and SILVER_RING) or (BUILD == "\116\101\115\116\101\114" and BROWN_RING) or RING[role] or accent local light = S.mode ==
"\108\105\103\104\116" local INK = light and Color3.fromRGB(22, 26, 40) or WHITE if light then roleC = roleC:Lerp(Color3.new(0, 0, 0), 0.22) end local
TILE = 116 local function progressAt(t) local x = math.min(t / 2.4, 1) if t > 2.4 then return 0.9 + 0.09 * (1 - math.exp(-(t - 2.4) / 2)) end return 0.9
* (1 - (1 - x) * (1 - x)) end local STAGES = {{0, "\083\116\097\114\116\105\110\103\032\117\112"}, {0.3, "\076\111\097\100\105\110\103\032\115\101\116\116\105\110\103\115"},
{0.7, "\066\117\105\108\100\105\110\103\032\116\104\101\032\119\105\110\100\111\119"}, {1, "\082\101\097\100\121"}} local CW, CH = 340, 150 splash = mk("\067\097\110\118\097\115\071\114\111\117\112",
{Name = "\083\112\108\097\115\104", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(TILE, TILE), GroupTransparency
= 1, ZIndex = 500}, gui) corner(splash, 24) local cardBg = mk("\070\114\097\109\101", {Size = UDim2.fromScale(1, 1), BackgroundTransparency = 0, BackgroundColor3
= WHITE, ZIndex = 1}, splash) local cardG = Instance.new("\085\073\071\114\097\100\105\101\110\116") cardG.Rotation = 90 cardG.Color = light and ColorSequence.new(Color3.fromRGB(255,
255, 255), Color3.fromRGB(228, 233, 244)) or ColorSequence.new(Color3.fromRGB(16, 16, 19), Color3.fromRGB(0, 0, 0)) cardBg.BackgroundTransparency = ({0.02,
0.09, 0.16, 0.23})[S.glass] or 0.16 cardG.Parent = cardBg local sScale = Instance.new("\085\073\083\099\097\108\101") sScale.Scale = 0.5 * K sScale.Parent
= splash local sStroke = Instance.new("\085\073\083\116\114\111\107\101") sStroke.Color, sStroke.Thickness, sStroke.Transparency = WHITE, 1.2, 0.86 sStroke.Color
= INK sStroke.Parent = splash local function box(x, y, w, h, color, tr, z) return mk("\070\114\097\109\101", {AnchorPoint = Vector2.new(0.5, 0.5), Position
= UDim2.fromOffset(x, y), Size = UDim2.fromOffset(w, h), BackgroundColor3 = color, BackgroundTransparency = tr, ZIndex = z}, splash) end local LX, LY =
58, 58 local glow = box(LX, LY, 84, 84, roleC, 0.92, 2) pill(glow) local trackRing = box(LX, LY, 66, 66, WHITE, 1, 3) pill(trackRing) local trSt = Instance.new("\085\073\083\116\114\111\107\101")
trSt.Thickness, trSt.Color, trSt.Transparency = 2, roleC, 0.8 trSt.Parent = trackRing local arc = box(LX, LY, 66, 66, WHITE, 1, 4) pill(arc) local arcSt
= Instance.new("\085\073\083\116\114\111\107\101") arcSt.Thickness, arcSt.Color = 3, roleC arcSt.Parent = arc local arcG = Instance.new("\085\073\071\114\097\100\105\101\110\116")
arcG.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.4, 0.6), NumberSequenceKeypoint.new(0.65, 1), NumberSequenceKeypoint.new(1,
1)}) arcG.Parent = arcSt local badge = box(LX, LY, 44, 44, role == "\109\111\100" and SILVER_RING or INK, 0, 6) corner(badge, 15) local badgeSc = Instance.new("\085\073\083\099\097\108\101")
badgeSc.Scale = 0 badgeSc.Parent = badge mk("\084\101\120\116\076\097\098\101\108", {Text = "\076\045\086", Font = FB, TextSize = 17, TextColor3 = (light
and role ~= "\109\111\100") and WHITE or Color3.fromRGB(12, 12, 14), Size = UDim2.fromScale(1, 1), ZIndex = 7}, badge) local TX = 112 local TITLE = "\076\045\086\032\076\097\117\110\099\104\101\114"
local TextService = game:GetService("\084\101\120\116\083\101\114\118\105\099\101") local letters, x = {}, TX for i = 1, #TITLE do local w = TextService:GetTextSize(TITLE:sub(1,
i), 20, FB, Vector2.new(1000, 100)).X letters[i] = mk("\084\101\120\116\076\097\098\101\108", {Text = TITLE:sub(i, i), Font = FB, TextSize = 20, TextColor3
= roleC, TextTransparency = 1, TextXAlignment = Enum.TextXAlignment.Left, Position = UDim2.fromOffset(x, 56), Size = UDim2.fromOffset(20, 26), ZIndex =
5}, splash) x = TX + w end local helloL = mk("\084\101\120\116\076\097\098\101\108", {Text = "\087\101\108\099\111\109\101\032\098\097\099\107\044\032"
.. lp.DisplayName, Font = FM, TextSize = 12, TextColor3 = light and Color3.fromRGB(80, 88, 110) or Color3.fromRGB(150, 150, 160), TextTransparency = 1,
TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, Position = UDim2.fromOffset(TX, 80), Size = UDim2.fromOffset(CW - TX
- 20, 16), ZIndex = 5}, splash) local BX, BW, BY = 28, CW - 56, 116 local bar = mk("\070\114\097\109\101", {Position = UDim2.fromOffset(BX, BY), Size =
UDim2.fromOffset(BW, 6), BackgroundColor3 = INK, BackgroundTransparency = 1, ZIndex = 5}, splash) pill(bar) local fill = mk("\070\114\097\109\101", {Size
= UDim2.fromScale(0, 1), BackgroundTransparency = 0, BackgroundColor3 = roleC, ClipsDescendants = true, ZIndex = 6}, bar) pill(fill) local shine = mk("\070\114\097\109\101",
{Size = UDim2.new(0, 60, 1, 0), Position = UDim2.new(0, -60, 0, 0), BackgroundColor3 = WHITE, BackgroundTransparency = 0, ZIndex = 7}, fill) local shineG
= Instance.new("\085\073\071\114\097\100\105\101\110\116") shineG.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.5,
0.25), NumberSequenceKeypoint.new(1, 1)}) shineG.Parent = shine local tipGlow = mk("\070\114\097\109\101", {AnchorPoint = Vector2.new(0.5, 0.5), Position
= UDim2.fromScale(0, 0.5), Size = UDim2.fromOffset(18, 18), BackgroundColor3 = roleC, BackgroundTransparency = 1, ZIndex = 7}, bar) pill(tipGlow) local
tip = mk("\070\114\097\109\101", {AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(8, 8), BackgroundColor3
= WHITE, BackgroundTransparency = 1, ZIndex = 8}, tipGlow) pill(tip) local subL = mk("\084\101\120\116\076\097\098\101\108", {Text = STAGES[1][2], Font
= FM, TextSize = 12, TextColor3 = light and Color3.fromRGB(90, 98, 120) or Color3.fromRGB(140, 140, 149), TextTransparency = 1, TextXAlignment = Enum.TextXAlignment.Left,
Position = UDim2.fromOffset(BX, BY + 12), Size = UDim2.fromOffset(200, 16), ZIndex = 5}, splash) local pctL = mk("\084\101\120\116\076\097\098\101\108",
{Text = "\048\037", Font = FB, TextSize = 12, TextColor3 = INK, TextTransparency = 1, TextXAlignment = Enum.TextXAlignment.Right, AnchorPoint = Vector2.new(1,
0), Position = UDim2.fromOffset(BX + BW, BY + 12), Size = UDim2.fromOffset(50, 16), ZIndex = 5}, splash) local function loop(o, t, props, style, reverses)
TweenService:Create(o, TweenInfo.new(t, style or Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, -1, reverses or false), props):Play() end loop(arc,
1.1, {Rotation = 360}) loop(glow, 0.9, {Size = UDim2.fromOffset(98, 98), BackgroundTransparency = 0.95}, Enum.EasingStyle.Sine, true) loop(shine, 1.1,
{Position = UDim2.new(1, 0, 0, 0)}, Enum.EasingStyle.Sine) local arc2 = box(LX, LY, 78, 78, WHITE, 1, 3) pill(arc2) local arc2St = Instance.new("\085\073\083\116\114\111\107\101")
arc2St.Thickness, arc2St.Color = 1.5, INK arc2St.Parent = arc2 local arc2G = Instance.new("\085\073\071\114\097\100\105\101\110\116") arc2G.Transparency
= NumberSequence.new({NumberSequenceKeypoint.new(0, 0.35), NumberSequenceKeypoint.new(0.3, 1), NumberSequenceKeypoint.new(1, 1)}) arc2G.Parent = arc2St
arc2.Rotation = 180 loop(arc2, 1.9, {Rotation = -180}) local sparks = {} for i = 1, 7 do task.delay(i * 0.09, function() if not splash.Parent then return
end local sx = LX + ((i * 23) % 61) - 30 local size = 2 + (i % 3) local d = box(sx, LY + 34, size, size * 2, roleC, 0.1, 5) pill(d) sparks[#sparks + 1]
= d loop(d, 0.8 + (i % 4) * 0.18, {Position = UDim2.fromOffset(sx + (i % 2 == 0 and 5 or -5), LY - 40), BackgroundTransparency = 1}, Enum.EasingStyle.Sine)
end) end do sStroke.Transparency, sStroke.Thickness = 0.55, 1.5 local rimG = Instance.new("\085\073\071\114\097\100\105\101\110\116") rimG.Transparency
= NumberSequence.new({NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.3, 0.75), NumberSequenceKeypoint.new(0.7, 0.8), NumberSequenceKeypoint.new(1,
0.15)}) rimG.Parent = sStroke loop(rimG, 4, {Rotation = 360}) local glint = mk("\070\114\097\109\101", {Size = UDim2.fromScale(1, 1), BackgroundColor3
= WHITE, BackgroundTransparency = 0, ZIndex = 2}, splash) corner(glint, 24) local glintG = Instance.new("\085\073\071\114\097\100\105\101\110\116") glintG.Rotation
= 25 glintG.Offset = Vector2.new(-1, 0) glintG.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.4, 1),
NumberSequenceKeypoint.new(0.5, light and 0.45 or 0.91), NumberSequenceKeypoint.new(0.6, 1), NumberSequenceKeypoint.new(1, 1)}) glintG.Parent = glint TweenService:Create(glintG,
TweenInfo.new(1.5, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, false, 0.7), {Offset = Vector2.new(1, 0)}):Play() end local backdrop = mk("\070\114\097\109\101",
{Name = "\083\112\108\097\115\104\068\105\109", Size = UDim2.fromScale(1, 1), BackgroundColor3 = light and Color3.fromRGB(231, 235, 243) or Color3.new(0,
0, 0), BackgroundTransparency = 1, ZIndex = 390}, gui) stw(backdrop, 0.6, {BackgroundTransparency = 0.5}) local decor = mk("\070\114\097\109\101", {Name
= "\083\112\108\097\115\104\070\120", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(0, 0), BackgroundTransparency
= 1, ZIndex = 400}, gui) local decorSc = Instance.new("\085\073\083\099\097\108\101") decorSc.Scale = K decorSc.Parent = decor for i = 1, 3 do local g
= mk("\070\114\097\109\101", {AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(0, 0), Size = UDim2.fromOffset(CW, CH), BackgroundColor3
= roleC, BackgroundTransparency = 1, ZIndex = 399}, decor) corner(g, 24 + i * 9) stw(g, 0.8, {Size = UDim2.fromOffset(CW + i * 18, CH + i * 18), BackgroundTransparency
= 0.93 + i * 0.015}, nil, nil, 0.5) end local function dot(size, color, tr, z) local d = mk("\070\114\097\109\101", {AnchorPoint = Vector2.new(0.5, 0.5),
Size = UDim2.fromOffset(size, size), BackgroundColor3 = color, BackgroundTransparency = tr, ZIndex = z}, decor) pill(d) return d end for i = 0, 2 do task.delay(0.9
+ i * 0.6, function() if not decor.Parent then return end local r = mk("\070\114\097\109\101", {AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(0,
0), Size = UDim2.fromOffset(CW, CH), BackgroundTransparency = 1, ZIndex = 401}, decor) corner(r, 24) local st = Instance.new("\085\073\083\116\114\111\107\101")
st.Thickness, st.Color, st.Transparency = 1.5, roleC, 0.35 st.Parent = r loop(r, 1.8, {Size = UDim2.fromOffset(CW + 120, CH + 120)}, Enum.EasingStyle.Sine)
loop(st, 1.8, {Transparency = 1}, Enum.EasingStyle.Sine) end) end for i = 1, 12 do task.delay(i * 0.11, function() if not decor.Parent then return end
local side = (i % 2 == 0) and 1 or -1 local x = side * (185 + (i * 37) % 150) local y = 60 + (i * 29) % 110 local d = dot(2 + i % 4, roleC, 0.2, 402) d.Position
= UDim2.fromOffset(x, y) loop(d, 1.4 + (i % 5) * 0.3, {Position = UDim2.fromOffset(x - side * 14, y - 150 - (i % 3) * 30), BackgroundTransparency = 1},
Enum.EasingStyle.Sine) end) end local orbs = {} for i = 1, 7 do local o = {a = (i - 1) / 7 * math.pi * 2, parts = {}} for k = 0, 2 do o.parts[k] = dot(k
== 0 and 13 or (10 - k * 1.6), k == 0 and roleC:Lerp(WHITE, 0.45) or roleC, 1, 405 - k) end local halo = mk("\070\114\097\109\101", {AnchorPoint = Vector2.new(0.5,
0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(26, 26), BackgroundColor3 = roleC, BackgroundTransparency = 0.82, ZIndex = 404}, o.parts[0])
pill(halo) o.halo = halo orbs[i] = o end local function moveOrbs(t, gather) local pull = 1 - gather * gather for i, o in ipairs(orbs) do local shown =
math.clamp((t - 0.35 - i * 0.09) / 0.4, 0, 1) for k = 0, 2 do local a = o.a + t * 1.25 + gather * 2.2 - k * 0.075 local d = o.parts[k] local depth = (math.sin(a)
+ 1) / 2 d.Position = UDim2.fromOffset(math.cos(a) * 245 * pull, math.sin(a) * 138 * pull) d.BackgroundTransparency = 1 - shown * (1 - k * 0.19) * (0.6
+ 0.4 * depth) end o.halo.BackgroundTransparency = 1 - shown * 0.2 end end local function shockwave(delayT, color) task.delay(delayT, function() if not
splash.Parent then return end local r = box(LX, LY, 50, 50, WHITE, 1, 5) pill(r) local st = Instance.new("\085\073\083\116\114\111\107\101") st.Thickness,
st.Color, st.Transparency = 3, color, 0 st.Parent = r stw(r, 0.65, {Size = UDim2.fromOffset(170, 170)}) stw(st, 0.65, {Transparency = 1, Thickness = 0.5},
Enum.EasingStyle.Quad) end) end local t0 = os.clock() local lastStage, lastPct, reached = 1, -1, false local reachedAt local shownP = 0 spinConn = RunService.RenderStepped:Connect(function(dt)
local t = os.clock() - t0 local built = gui:GetAttribute("\076\086\066\117\105\108\116") == true local goal = progressAt(t) if built then goal = math.clamp((t
- 0.9) / 1.3, goal, 1) end shownP = shownP + (goal - shownP) * math.min(1, dt * 9) moveOrbs(t, reachedAt and math.clamp((t - reachedAt) / 0.55, 0, 1) or
0) if built and goal >= 1 and goal - shownP < 0.006 then shownP = 1 end local p = shownP fill.Size = UDim2.fromScale(p, 1) tipGlow.Position = UDim2.fromScale(p,
0.5) local pc = math.floor(p * 100 + 0.5) if pc ~= lastPct then lastPct = pc pctL.Text = pc .. "\037" end local st = 1 for i, s in ipairs(STAGES) do if
p >= s[1] then st = i end end if st ~= lastStage then lastStage = st subL.Text = STAGES[st][2] subL.TextTransparency = 1 subL.Position = UDim2.fromOffset(BX,
BY + 20) stw(subL, 0.3, {TextTransparency = 0, Position = UDim2.fromOffset(BX, BY + 12)}) end if p >= 1 and not reached then reached = true reachedAt =
t stw(trSt, 0.2, {Transparency = 0, Thickness = 3}) stw(arcSt, 0.2, {Transparency = 1}) stw(arc2St, 0.3, {Transparency = 1}) stw(badgeSc, 0.12, {Scale
= 1.25}) task.delay(0.12, function() stw(badgeSc, 0.45, {Scale = 1}, Enum.EasingStyle.Back) end) shockwave(0, roleC) shockwave(0.14, INK) for _, d in ipairs(sparks)
do stw(d, 0.3, {Size = UDim2.fromOffset(0, 0)}) end stw(pctL, 0.2, {TextColor3 = roleC}) stw(sStroke, 0.15, {Color = roleC, Transparency = 0.1}) task.delay(0.3,
function() stw(sStroke, 0.5, {Transparency = 0.45}) end) for i, l in ipairs(letters) do task.delay(i * 0.025, function() stw(l, 0.12, {TextColor3 = roleC,
Position = l.Position - UDim2.fromOffset(0, 5)}) task.delay(0.12, function() stw(l, 0.3, {TextColor3 = INK, Position = UDim2.new(l.Position.X, UDim.new(0,
42))}, Enum.EasingStyle.Back) end) end) end end end) stw(splash, 0.25, {GroupTransparency = 0}) stw(sScale, 0.5, {Scale = K}, Enum.EasingStyle.Back) stw(badgeSc,
0.55, {Scale = 1}, Enum.EasingStyle.Back, nil, 0.08) shockwave(0.2, roleC) stw(splash, 0.55, {Size = UDim2.fromOffset(CW, CH)}, Enum.EasingStyle.Quint,
Enum.EasingDirection.InOut, 0.3) for i, l in ipairs(letters) do stw(l, 0.4, {TextTransparency = 0, TextColor3 = INK, Position = UDim2.new(l.Position.X,
UDim.new(0, 42))}, Enum.EasingStyle.Back, nil, 0.6 + i * 0.035) end stw(helloL, 0.5, {TextTransparency = 0, Position = UDim2.fromOffset(TX, 72)}, nil,
nil, 0.95) stw(bar, 0.4, {BackgroundTransparency = 0.9}, nil, nil, 0.7) stw(tipGlow, 0.4, {BackgroundTransparency = 0.65}, nil, nil, 0.8) stw(tip, 0.4,
{BackgroundTransparency = 0}, nil, nil, 0.8) stw(subL, 0.4, {TextTransparency = 0}, nil, nil, 0.8) stw(pctL, 0.4, {TextTransparency = 0}, nil, nil, 0.8)
local cleaned, exiting = false, false local function handoff() pcall(function() gui:SetAttribute("\076\086\083\112\108\097\115\104\068\111\110\101", true)
end) end local function cleanup() if cleaned then return end cleaned = true pcall(function() spinConn:Disconnect() end) pcall(function() splash:Destroy()
end) pcall(function() decor:Destroy() end) pcall(function() backdrop:Destroy() end) task.wait() task.wait() handoff() end local function exitSplash() if
exiting then return end exiting = true pcall(function() spinConn:Disconnect() end) task.spawn(function() pcall(function() stw(decorSc, 0.3, {Scale = 0.01},
Enum.EasingStyle.Quad, Enum.EasingDirection.In) stw(backdrop, 0.3, {BackgroundTransparency = 1}) stw(splash, 0.3, {GroupTransparency = 1}, Enum.EasingStyle.Quad,
Enum.EasingDirection.In) stw(sScale, 0.3, {Scale = 0.75 * K}, Enum.EasingStyle.Back, Enum.EasingDirection.In) end) task.wait(0.32) cleanup() end) end local
skip = mk("\084\101\120\116\066\117\116\116\111\110", {Text = "", Size = UDim2.fromScale(1, 1), ZIndex = 20}, splash) skip.MouseEnter:Connect(function()
stw(sStroke, 0.2, {Transparency = 0.3}) end) skip.MouseLeave:Connect(function() stw(sStroke, 0.3, {Transparency = 0.55}) end) skip.MouseButton1Click:Connect(function()
if os.clock() - t0 > 0.6 then exitSplash() end end) task.spawn(function() while not reached and os.clock() - t0 < 8 do task.wait(0.05) end task.wait(0.8)
exitSplash() end) task.delay(10, cleanup) end local okMain, errMain = xpcall(function() local vp = cam.ViewportSize local WW, WH = math.min(980, (vp.X
- 40) / K), math.min(620, (vp.Y - 40) / K) local WMIN = Vector2.new(920, 540) local WMAX = Vector2.new(1400, 860) local win = mk("\070\114\097\109\101",
{Name = "\087\105\110\100\111\119", Size = UDim2.fromOffset(WW, WH), Position = UDim2.fromOffset(math.floor((vp.X - WW * K) / 2), math.floor((vp.Y - WH
* K) / 2)), Visible = false}, gui) local shell = mk("\067\097\110\118\097\115\071\114\111\117\112", {Name = "\083\104\101\108\108", Size = UDim2.fromScale(1,
1), GroupTransparency = 1, Visible = false}, gui) th(win, "\098\103"); rc(win, 28); sk(win, 0.75); glass(win, 28) local ws = Instance.new("\085\073\083\099\097\108\101")
ws.Scale = 0.92 * K ws.Parent = win local winOn, winTok = false, 0 local winBase, winMoving = nil, false ISL.Y() local function winFade(on) if not win.Parent
then return end winTok = winTok + 1 local id = winTok winOn = on if not winMoving then winBase = win.Position end winMoving = true local function settle()
win.Position = winBase winMoving = false end if on then local midway = win.Visible and win.Parent == shell win.Visible = true if not midway then win.Position
= winBase + UDim2.fromOffset(0, 48) shell.GroupTransparency = 1 end win.Parent = shell shell.Position = UDim2.new() shell.Visible = true task.spawn(function()
RunService.RenderStepped:Wait() if winTok ~= id then return end tw(win, 0.55, {Position = winBase}, Enum.EasingStyle.Quint) tw(shell, 0.4, {GroupTransparency
= 0}, Enum.EasingStyle.Sine) task.wait(0.6 / S.speed + 0.05) if winTok ~= id then return end settle() win.Parent = gui shell.Visible = false end) else
win.Parent = shell shell.Position = UDim2.new() shell.Visible = true tw(shell, 0.28, {GroupTransparency = 1}, Enum.EasingStyle.Quad) tw(win, 0.28, {Position
= winBase + UDim2.fromOffset(0, 36)}, Enum.EasingStyle.Back, Enum.EasingDirection.In) task.delay(0.28 / S.speed + 0.05, function() if winTok ~= id then
return end win.Visible = false settle() win.Parent = gui shell.Visible = false end) end end local live = mk("\070\114\097\109\101", {Name = "\076\105\118\101",
Size = UDim2.fromScale(1, 1), ClipsDescendants = true, ZIndex = 0}, win) do local function fit() local m = math.ceil(28 * RAD[S.round] * 0.3) live.Position,
live.Size = UDim2.fromOffset(m, m), UDim2.new(1, -m * 2, 1, -m * 2) end fit() table.insert(corners, {setmetatable({}, {__newindex = fit}), 0}) end local
ripples = {} local RCENT = {{0.8, 0.22}, {0.16, 0.86}} local RDUR = 16 ISL.Y() local function launchRipple(r, st, phase) r.Visible = false r.Size = UDim2.fromOffset(60,
60) st.Transparency = 0.88 task.delay(phase * RDUR, function() if not r.Parent then return end r.Visible = true local info = TweenInfo.new(RDUR / S.speed,
Enum.EasingStyle.Linear, Enum.EasingDirection.Out, -1) for _, x in ipairs({TweenService:Create(r, info, {Size = UDim2.fromOffset(700, 700)}), TweenService:Create(st,
info, {Transparency = 1})}) do ripples[#ripples + 1] = x x:Play() end end) end for c, pos in ipairs(RCENT) do for i = 1, 1 do local r = mk("\070\114\097\109\101",
{AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(pos[1], pos[2]), Size = UDim2.fromOffset(100, 100)}, live) pill(r) local st = Instance.new("\085\073\083\116\114\111\107\101")
st.Thickness = 1.25 st.Parent = r th(st, "\115\116\114\111\107\101") launchRipple(r, st, ((i - 1) / 2 + (c - 1) * 0.37) % 1) end end task.wait() local
HEADK = 0.95 * 1.025 local head = mk("\070\114\097\109\101", {Size = UDim2.new(1 / HEADK, 0, 0, 70), ZIndex = 10}, win) local headScale = Instance.new("\085\073\083\099\097\108\101")
headScale.Scale = HEADK headScale.Parent = head local dragbar = mk("\084\101\120\116\066\117\116\116\111\110", {Size = UDim2.fromScale(1, 1), Text = "",
ZIndex = 10}, head) local logo = mk("\084\101\120\116\066\117\116\116\111\110", {Position = UDim2.fromOffset(24, 14), Size = UDim2.fromOffset(42, 42),
Text = "", ZIndex = 11}, head) th(logo, "\112\097\110\101\108\050"); rc(logo, 13); sheen(logo, 13) local logoStroke = Instance.new("\085\073\083\116\114\111\107\101")
logoStroke.Thickness = 2 logoStroke.Parent = logo th(logoStroke, "\115\116\114\111\107\101") logoStroke.Transparency = 0.15 local logoG = Instance.new("\085\073\071\114\097\100\105\101\110\116")
logoG.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.5, 0.95), NumberSequenceKeypoint.new(1, 0)}) logoG.Parent
= logoStroke TweenService:Create(logoG, TweenInfo.new(3.5, Enum.EasingStyle.Linear, Enum.EasingDirection.In, -1), {Rotation = 360}):Play() T(logo, "\076\045\086",
14, "\116\101\120\116", {Size = UDim2.fromScale(1, 1), align = Enum.TextXAlignment.Center, Z = 12}) local logoScale = Instance.new("\085\073\083\099\097\108\101")
logoScale.Parent = logo local BW = 104 local order = {"\072\111\109\101", "\076\105\098\114\097\114\121", "\083\101\116\116\105\110\103\115"} local nav
= mk("\070\114\097\109\101", {Position = UDim2.fromOffset(84, 14), Size = UDim2.fromOffset(BW * 3 + 8, 42), ZIndex = 11}, head) th(nav, "\112\097\110\101\108\050");
pill(nav); sk(nav, 0.86); sheen(nav) local hl = mk("\070\114\097\109\101", {Size = UDim2.fromOffset(BW, 34), Position = UDim2.fromOffset(4, 4), ZIndex
= 12}, nav) th(hl, "\098\116\110"); pill(hl); sheen(hl) local navBtns = {} for i, name in ipairs(order) do local b = mk("\084\101\120\116\066\117\116\116\111\110",
{Text = name, Font = FB, TextSize = 14, Size = UDim2.fromOffset(BW, 34), Position = UDim2.fromOffset((i - 1) * BW + 4, 4), ZIndex = 13}, nav) navBtns[i]
= b pill(b); fx(b, 1) b.MouseEnter:Connect(function() tw(b, 0.18, {TextColor3 = (order[i] == cur) and col("\098\116\110\116\101\120\116") or col("\116\101\120\116")})
end) b.MouseLeave:Connect(function() tw(b, 0.3, {TextColor3 = (order[i] == cur) and col("\098\116\110\116\101\120\116") or col("\115\117\098")}) end) b.MouseButton1Click:Connect(function()
bump(cur or "\072\111\109\101"); go(name) end) end ISL.Y() local function navColors() for i, b in ipairs(navBtns) do tw(b, 0.3, {TextColor3 = (order[i]
== cur) and col("\098\116\110\116\101\120\116") or col("\115\117\098")}) end end table.insert(refreshers, navColors) local hlIdx, hlTick = 1, 0 ISL.Y()
local function slideHl(idx) local from = hlIdx hlIdx = idx hlTick = hlTick + 1 local id = hlTick local left = 4 + (math.min(from, idx) - 1) * BW local
span = BW + math.abs(idx - from) * BW tw(hl, 0.3, {Size = UDim2.fromOffset(span, 34), Position = UDim2.fromOffset(left, 4)}, Enum.EasingStyle.Quad) task.delay(0.24
/ S.speed, function() if hlTick ~= id then return end tw(hl, 0.55, {Size = UDim2.fromOffset(BW, 34), Position = UDim2.fromOffset(4 + (idx - 1) * BW, 4)},
Enum.EasingStyle.Back) end) end ISL.Y() do local TW = 304 local tip = mk("\067\097\110\118\097\115\071\114\111\117\112", {Position = UDim2.fromOffset(24,
52), Size = UDim2.fromOffset(TW, 152), GroupTransparency = 1, Visible = false, ZIndex = 200}, win) rc(tip, 20) local tipStroke = sk(tip, 0.45) local tipSG
= Instance.new("\085\073\071\114\097\100\105\101\110\116") tipSG.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.5,
0.85), NumberSequenceKeypoint.new(1, 0)}) tipSG.Parent = tipStroke glass(tip, 20) table.insert(refreshers, function() tip.BackgroundColor3 = col("\098\103"):Lerp(col("\112\097\110\101\108\050"),
0.45) tip.BackgroundTransparency = ({0.03, 0.1, 0.22, 0.27})[S.glass] end) local tsc = Instance.new("\085\073\083\099\097\108\101") tsc.Scale = 0.9 tsc.Parent
= tip ISL.Y() local function lay(y, h) return mk("\070\114\097\109\101", {Position = UDim2.fromOffset(0, y), Size = UDim2.fromOffset(TW, h), ZIndex = 2},
tip) end local L1, L2, L3 = lay(0, 60), lay(58, 40), lay(98, 52) local badge = mk("\070\114\097\109\101", {Position = UDim2.fromOffset(16, 14), Size =
UDim2.fromOffset(38, 38), BackgroundTransparency = 0}, L1) th(badge, "\098\116\110"); corner(badge, 12) local badgeText = T(badge, "\076\045\086", 13,
"\098\116\110\116\101\120\116", {Size = UDim2.fromScale(1, 1), align = Enum.TextXAlignment.Center}) if role == "\109\111\100" then table.insert(refreshers,
function() badge.BackgroundColor3 = SILVER_RING; badgeText.TextColor3 = Color3.fromRGB(12, 12, 14) end) elseif BUILD == "\116\101\115\116\101\114" then
mk("\085\073\083\116\114\111\107\101", {Thickness = 2.5, Color = BROWN_RING, ApplyStrokeMode = Enum.ApplyStrokeMode.Border}, badge) end local badgeSc =
Instance.new("\085\073\083\099\097\108\101") badgeSc.Parent = badge T(L1, "\076\045\086\032\076\097\117\110\099\104\101\114", 17, "\116\101\120\116", {Position
= UDim2.fromOffset(64, 12), Size = UDim2.fromOffset(TW - 120, 22)}) T(L1, (BUILD == "\111\119\110\101\114" and "\079\119\110\101\114\032\098\117\105\108\100"
or role == "\109\111\100" and "\077\111\100\032\098\117\105\108\100" or "\084\101\115\116\101\114\032\098\117\105\108\100") .. "\032\032\045\032\032\118\053\046\054\048",
12, "\115\117\098", {Font = FM, Position = UDim2.fromOffset(64, 34), Size = UDim2.fromOffset(TW - 120, 16)}) local liveDot = mk("\070\114\097\109\101",
{AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -18, 0, 22), Size = UDim2.fromOffset(9, 9), BackgroundTransparency = 0, BackgroundColor3 = GREEN},
L1) pill(liveDot) T(L2, "\077\097\100\101\032\098\121\032" .. OWNER .. "\032\097\110\100\032" .. COOWNER, 12, "\115\117\098", {Font = FM, Position = UDim2.fromOffset(16,
6), Size = UDim2.fromOffset(TW - 32, 16)}) local dv = mk("\070\114\097\109\101", {Position = UDim2.fromOffset(16, 30), Size = UDim2.fromOffset(TW - 32,
1), BackgroundTransparency = 0.9}, L2) th(dv, "\116\101\120\116\098\103") dv.BackgroundTransparency = 0.9 local cw = (TW - 32 - 16) / 3 local chipVals,
chipScales = {}, {} for i, nm in ipairs({"\070\080\083", "\080\073\078\071", "\080\076\065\089\069\082\083"}) do local c = mk("\070\114\097\109\101", {Position
= UDim2.fromOffset(16 + (i - 1) * (cw + 8), 2), Size = UDim2.fromOffset(cw, 44)}, L3) th(c, "\112\097\110\101\108\050"); corner(c, 12); sk(c, 0.92) local
csc = Instance.new("\085\073\083\099\097\108\101") csc.Parent = c chipScales[i] = csc T(c, nm, 10, "\115\117\098", {Position = UDim2.fromOffset(0, 6),
Size = UDim2.new(1, 0, 0, 12), align = Enum.TextXAlignment.Center}) chipVals[i] = T(c, "\045", 15, "\116\101\120\116", {Position = UDim2.fromOffset(0,
20), Size = UDim2.new(1, 0, 0, 18), align = Enum.TextXAlignment.Center}) end tipUpd = function() chipVals[1].Text = tostring(fps) chipVals[1].TextColor3
= fps >= 55 and GREEN or (fps >= 30 and Color3.fromRGB(235, 190, 70) or Color3.fromRGB(235, 90, 90)) chipVals[2].Text = ping .. "\032\109\115" chipVals[3].Text
= tostring(#Players:GetPlayers()) end local token, shown, spin = 0, false, nil local layers = {{L1, 0, 0}, {L2, 58, 0.07}, {L3, 98, 0.14}} ISL.Y() local
function smooth(o, t, props, style) TweenService:Create(o, TweenInfo.new(S.anim and t / S.speed or 0, style or Enum.EasingStyle.Quart, Enum.EasingDirection.Out),
props):Play() end ISL.Y() local function intro() for _, e in ipairs(layers) do local l, y, d = e[1], e[2], e[3] l.Position = UDim2.fromOffset(0, y + 12)
task.delay(S.anim and d / S.speed or 0, function() if not shown then return end smooth(l, 0.42, {Position = UDim2.fromOffset(0, y)}, Enum.EasingStyle.Quart)
end) end badgeSc.Scale = 0.3 task.delay(S.anim and 0.08 / S.speed or 0, function() if shown then smooth(badgeSc, 0.6, {Scale = 1}, Enum.EasingStyle.Back)
end end) for i, sc in ipairs(chipScales) do sc.Scale = 0.6 task.delay(S.anim and (0.16 + 0.06 * i) / S.speed or 0, function() if shown then smooth(sc,
0.5, {Scale = 1}, Enum.EasingStyle.Back) end end) end end ISL.Y() local function setTip(on, wait) token = token + 1 local id = token task.delay(wait, function()
if id ~= token or shown == on then return end shown = on if on then tip.Visible = true tip.Position = UDim2.fromOffset(24, 52) tipUpd() smooth(tip, 0.25,
{GroupTransparency = 0}) smooth(tip, 0.5, {Position = UDim2.fromOffset(24, 64)}, Enum.EasingStyle.Back) smooth(tsc, 0.5, {Scale = 1}, Enum.EasingStyle.Back)
intro() else smooth(tip, 0.18, {GroupTransparency = 1, Position = UDim2.fromOffset(24, 56)}) smooth(tsc, 0.18, {Scale = 0.94}) task.delay(0.2 / S.speed,
function() if not shown then tip.Visible = false if spin then spin:Cancel(); spin = nil end end end) end end) end local logoTxt = logo:FindFirstChildOfClass("\084\101\120\116\076\097\098\101\108")
local hovering, rippleId = false, 0 local spinning = false local spinT ISL.Y() local function spinLogo() if spinT then return end spinT = os.clock() end
local swayK = 0 RunService.RenderStepped:Connect(function(dt) if not win.Visible or minimized then return end if not hovering and not spinT and swayK ==
0 then ISL.lt = (ISL.lt or 0) + dt ISL.lt = 0 local idle = S.anim and not autoLite and math.sin(os.clock() * 1.3) * 5 or 0 if math.abs(logo.Rotation -
idle) > 0.02 then logo.Rotation = idle end local sc = (S.anim and not autoLite) and (1 + math.sin(os.clock() * 2.1) * 0.035) or 1 if math.abs(logoScale.Scale
- sc) > 0.0004 then logoScale.Scale = sc end return end local t = os.clock() swayK = swayK + ((hovering and 1 or 0) - swayK) * math.min(1, dt * 8) if not
hovering and swayK < 0.02 then swayK = 0 end local r = math.sin(t * 2.6) * 14 * swayK if spinT then local p = (t - spinT) / 0.8 if p >= 1 then spinT =
nil else local e = 1 - (1 - p) ^ 3 r = r * (1 - e) + 360 * e end end logo.Rotation = r end) ISL.Y() local function ripple() if not S.anim or autoLite or
S.uiq < 3 then return end local r = mk("\070\114\097\109\101", {AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(45, 35), Size = UDim2.fromOffset(42,
42), ZIndex = 10}, head) local rcn = corner(r, 14) local rs = Instance.new("\085\073\083\116\114\111\107\101") rs.Thickness = 2 rs.Color = ACC[S.accent][2]
or col("\116\101\120\116") rs.Transparency = 0.35 rs.Parent = r local info = TweenInfo.new(0.95 / S.speed, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
TweenService:Create(r, info, {Size = UDim2.fromOffset(80, 80)}):Play() TweenService:Create(rs, info, {Transparency = 1}):Play() task.delay(1 / S.speed,
function() r:Destroy() end) end logo.MouseEnter:Connect(function() hovering = true smooth(logoScale, 0.35, {Scale = 1.08}, Enum.EasingStyle.Back) TweenService:Create(logo,
TweenInfo.new(0.2), {BackgroundColor3 = col("\098\116\110"), BackgroundTransparency = 0}):Play() if logoTxt then TweenService:Create(logoTxt, TweenInfo.new(0.2),
{TextColor3 = col("\098\116\110\116\101\120\116")}):Play() end smooth(logoStroke, 0.2, {Transparency = 0.6}) spinLogo() rippleId = rippleId + 1 local mine
= rippleId task.spawn(function() while hovering and rippleId == mine do ripple() task.wait(1.2) end end) setTip(true, 0) end) logo.MouseLeave:Connect(function()
hovering = false smooth(logoScale, 0.3, {Scale = 1}) TweenService:Create(logo, TweenInfo.new(0.3), {BackgroundColor3 = col("\112\097\110\101\108\050"),
BackgroundTransparency = PT[S.glass] * 0.6}):Play() if logoTxt then TweenService:Create(logoTxt, TweenInfo.new(0.3), {TextColor3 = col("\116\101\120\116")}):Play()
end smooth(logoStroke, 0.3, {Transparency = 0.15}) setTip(false, 0.15) end) logo.MouseButton1Down:Connect(function() smooth(logoScale, 0.08, {Scale = 0.94})
end) logo.MouseButton1Up:Connect(function() smooth(logoScale, 0.2, {Scale = 1.08}, Enum.EasingStyle.Back) end) logo.MouseButton1Click:Connect(spinLogo)
local sheen = mk("\070\114\097\109\101", {Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = 0, BorderSizePixel
= 0, ZIndex = 14}, logo) corner(sheen, 13) local sheenG = Instance.new("\085\073\071\114\097\100\105\101\110\116") sheenG.Rotation = 25 sheenG.Offset =
Vector2.new(-1, 0) sheenG.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.38, 1), NumberSequenceKeypoint.new(0.5,
0.72), NumberSequenceKeypoint.new(0.62, 1), NumberSequenceKeypoint.new(1, 1)}) sheenG.Parent = sheen local function idleRing(delayT) local r = mk("\070\114\097\109\101",
{AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(45, 35), Size = UDim2.fromOffset(42, 42), BackgroundTransparency = 1, BorderSizePixel
= 0, ZIndex = 10}, head) corner(r, 14) local rs = Instance.new("\085\073\083\116\114\111\107\101") rs.Thickness = 2 rs.Color = ACC[S.accent][2] or col("\116\101\120\116")
rs.Transparency = 0.45 rs.Parent = r local info = TweenInfo.new(1.9 / S.speed, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, delayT or 0)
TweenService:Create(r, info, {Size = UDim2.fromOffset(84, 84)}):Play() TweenService:Create(rs, info, {Transparency = 1, Thickness = 0.5}):Play() task.delay(2.1
/ S.speed + (delayT or 0), function() r:Destroy() end) end task.spawn(function() local n = 0 while gui.Parent do if S.anim and not autoLite and win.Visible
and not minimized then n = n + 1 idleRing(0) if S.uiq == 3 then idleRing(0.45) end TweenService:Create(logoStroke, TweenInfo.new(0.9 / S.speed, Enum.EasingStyle.Sine,
Enum.EasingDirection.InOut, 0, true), {Thickness = 3.2}):Play() if n % 2 == 0 then sheenG.Offset = Vector2.new(-1, 0) TweenService:Create(sheenG, TweenInfo.new(0.9
/ S.speed, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {Offset = Vector2.new(1, 0)}):Play() end end task.wait(2.2) end end) tip.MouseEnter:Connect(function()
setTip(true, 0) end) tip.MouseLeave:Connect(function() setTip(false, 0.15) end) task.spawn(function() while gui.Parent do task.wait(0.5) if shown then
tipUpd() end end end) end local bMin, bMax, bClose, bar ISL.Y() do local ctrl = mk("\070\114\097\109\101", {AnchorPoint = Vector2.new(1, 0), Position =
UDim2.new(1, -24, 0, 14), Size = UDim2.fromOffset(122, 42), ZIndex = 11}, head) th(ctrl, "\112\097\110\101\108\050"); pill(ctrl); sk(ctrl, 0.9) ISL.Y()
local function CB(i) local b = mk("\084\101\120\116\066\117\116\116\111\110", {Text = "", Size = UDim2.fromOffset(40, 42), Position = UDim2.fromOffset((i
- 1) * 40 + 1, 0), ZIndex = 12}, ctrl) fx(b, 1.15) return b end bar = function(parent, w, h, rot) local f = mk("\070\114\097\109\101", {AnchorPoint = Vector2.new(0.5,
0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(w, h), Rotation = rot or 0, BackgroundTransparency = 0, ZIndex = 13}, parent) th(f,
"\116\101\120\116\098\103") corner(f, 1) return f end bMin, bMax, bClose = CB(1), CB(2), CB(3) bar(bMin, 12, 2) local maxIcon = mk("\070\114\097\109\101",
{AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(11, 11), ZIndex = 13}, bMax) corner(maxIcon, 3) local
maxSt = Instance.new("\085\073\083\116\114\111\107\101") maxSt.Thickness = 1.6 maxSt.Parent = maxIcon th(maxSt, "\115\116\114\111\107\101") maxSt.Transparency
= 0 bar(bClose, 15, 2, 45); bar(bClose, 15, 2, -45) end local avChip = mk("\084\101\120\116\066\117\116\116\111\110", {AnchorPoint = Vector2.new(1, 0),
Position = UDim2.new(1, -158, 0, 14), Size = UDim2.fromOffset(42, 42), Text = "", ZIndex = 11}, head) th(avChip, "\112\097\110\101\108\050"); pill(avChip);
sk(avChip, 0.85) local myRing = (role == "\109\111\100" and SILVER_RING) or (BUILD == "\116\101\115\116\101\114" and BROWN_RING) or RING[role] if myRing
then mk("\085\073\083\116\114\111\107\101", {Thickness = 2.5, Color = myRing, ApplyStrokeMode = Enum.ApplyStrokeMode.Border}, avChip) end ISL.Y() do local
avImg = mk("\073\109\097\103\101\076\097\098\101\108", {Size = UDim2.new(1, -6, 1, -6), Position = UDim2.fromOffset(3, 3), ZIndex = 12, Image = "\114\098\120\116\104\117\109\098\058\047\047\116\121\112\101\061\065\118\097\116\097\114\072\101\097\100\083\104\111\116\038\105\100\061"
.. lp.UserId .. THUMB()}, avChip) pill(avImg) avImg.AnchorPoint, avImg.Position = Vector2.new(0.5, 0.5), UDim2.fromScale(0.5, 0.5) do local function loop(o,
t, props, reverses, style) TweenService:Create(o, TweenInfo.new(t, style or Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, reverses), props):Play()
end if S.anim then loop(mk("\085\073\083\099\097\108\101", {Scale = 1}, avImg), 1.8, {Scale = 1.07}, true) local halo = mk("\070\114\097\109\101", {AnchorPoint
= Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(1, 1), ZIndex = 11}, avChip) pill(halo) local hs = mk("\085\073\083\116\114\111\107\101",
{Thickness = 2, Color = myRing or Color3.new(1, 1, 1), Transparency = 0.35}, halo) loop(mk("\085\073\083\099\097\108\101", {Scale = 1}, halo), 2.2, {Scale
= 1.35}, false) loop(hs, 2.2, {Transparency = 1}, false) for _, st in ipairs(avChip:GetChildren()) do if st:IsA("\085\073\083\116\114\111\107\101") and
st.Thickness == 2.5 then local g = mk("\085\073\071\114\097\100\105\101\110\116", {Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0),
NumberSequenceKeypoint.new(0.5, 0.6), NumberSequenceKeypoint.new(1, 0)})}, st) loop(g, 3, {Rotation = 360}, false, Enum.EasingStyle.Linear) end end end
end end local dot = mk("\070\114\097\109\101", {AnchorPoint = Vector2.new(1, 1), Position = UDim2.new(1, 0, 1, 0), Size = UDim2.fromOffset(11, 11), ZIndex
= 14, BackgroundTransparency = 0, BackgroundColor3 = GREEN}, avChip) pill(dot) if S.anim then TweenService:Create(dot, TweenInfo.new(0.9, Enum.EasingStyle.Sine,
Enum.EasingDirection.InOut, -1, true), {Size = UDim2.fromOffset(13, 13)}):Play() end fx(avChip, 1.08) local statP = mk("\084\101\120\116\066\117\116\116\111\110",
{Text = "", AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -210, 0, 14), Size = UDim2.fromOffset(230, 42), ZIndex = 11}, head) th(statP, "\112\097\110\101\108\050");
pill(statP); sk(statP, 0.85) local sring = mk("\070\114\097\109\101", {AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(24, 21), Size =
UDim2.fromOffset(12, 12), BackgroundTransparency = 0.5, BackgroundColor3 = GREEN, ZIndex = 11}, statP) pill(sring) local sdot = mk("\070\114\097\109\101",
{AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(24, 21), Size = UDim2.fromOffset(11, 11), BackgroundTransparency = 0, BackgroundColor3
= GREEN, ZIndex = 12}, statP) pill(sdot) TweenService:Create(sring, TweenInfo.new(1.6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, -1), {Size = UDim2.fromOffset(26,
26), BackgroundTransparency = 1}):Play() local statT = T(statP, "\065\100\109\105\110\115\032\111\110\108\105\110\101", 13, "\116\101\120\116", {Position
= UDim2.fromOffset(44, 0), Size = UDim2.new(1, -76, 1, 0), Z = 12}) local statArrow = T(statP, "\062", 14, "\115\117\098", {Position = UDim2.new(1, -32,
0, 0), Size = UDim2.fromOffset(22, 42), align = Enum.TextXAlignment.Center, Z = 12}) statArrow.Rotation = 90 fx(statP, 1.03) local sBtn = mk("\084\101\120\116\066\117\116\116\111\110",
{AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -450, 0, 14), Size = UDim2.fromOffset(42, 42), Text = "", ZIndex = 12}, head) th(sBtn, "\112\097\110\101\108\050");
pill(sBtn); sk(sBtn, 0.85); fx(sBtn, 1.08) ISL.Y() do local sCircle = mk("\070\114\097\109\101", {AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5,
-2, 0.5, -2), Size = UDim2.fromOffset(12, 12), ZIndex = 13}, sBtn) pill(sCircle) local sCs = Instance.new("\085\073\083\116\114\111\107\101") sCs.Thickness
= 2 sCs.Parent = sCircle th(sCs, "\115\116\114\111\107\101") sCs.Transparency = 0 local sHandle = bar(sBtn, 7, 2, 45) sHandle.Position = UDim2.new(0.5,
7, 0.5, 7) end local area = mk("\070\114\097\109\101", {Position = UDim2.fromOffset(0, 70), Size = UDim2.new(1, 0, 1, -70), ZIndex = 2}, win) local hfade
= mk("\070\114\097\109\101", {Position = UDim2.fromOffset(0, 70), Size = UDim2.new(1, 0, 0, 20), ZIndex = 9, BackgroundTransparency = 0}, win) local hfg
= Instance.new("\085\073\071\114\097\100\105\101\110\116") hfg.Rotation = 90 hfg.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0.72),
NumberSequenceKeypoint.new(1, 1)}) hfg.Parent = hfade table.insert(refreshers, function() hfade.BackgroundColor3 = col("\098\103") end) local hline = mk("\070\114\097\109\101",
{Position = UDim2.fromOffset(0, 69), Size = UDim2.new(1, 0, 0, 1), ZIndex = 9, BackgroundTransparency = 0}, win) th(hline, "\116\101\120\116\098\103")
local hlg = Instance.new("\085\073\071\114\097\100\105\101\110\116") hlg.Transparency = NumberSequence.new(0.6) hlg.Parent = hline local hglow = mk("\070\114\097\109\101",
{Position = UDim2.fromOffset(0, 70), Size = UDim2.new(1, 0, 0, 10), ZIndex = 9, BackgroundTransparency = 0}, win) mk("\085\073\071\114\097\100\105\101\110\116",
{Rotation = 90, Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0.86), NumberSequenceKeypoint.new(1, 1)})}, hglow) local hsh = mk("\070\114\097\109\101",
{Position = UDim2.fromOffset(0, 68), Size = UDim2.new(1, 0, 0, 4), ZIndex = 10, BackgroundTransparency = 0, BackgroundColor3 = Color3.new(1, 1, 1)}, win)
local hshG = mk("\085\073\071\114\097\100\105\101\110\116", {Offset = Vector2.new(-1, 0), Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0,
1), NumberSequenceKeypoint.new(0.28, 1), NumberSequenceKeypoint.new(0.5, 0), NumberSequenceKeypoint.new(0.72, 1), NumberSequenceKeypoint.new(1, 1)})},
hsh) TweenService:Create(hshG, TweenInfo.new(3, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1), {Offset = Vector2.new(1, 0)}):Play() table.insert(refreshers,
function() local light = S.mode == "\108\105\103\104\116" local c = ACC[S.accent][2] or (light and Color3.fromRGB(44, 54, 86) or Color3.new(1, 1, 1)) hglow.BackgroundColor3
= c hsh.BackgroundColor3 = c:Lerp(light and Color3.fromRGB(120, 134, 176) or Color3.new(1, 1, 1), 0.5) end) local catcher = mk("\084\101\120\116\066\117\116\116\111\110",
{Size = UDim2.fromScale(1, 1), Text = "", Visible = false, ZIndex = 59}, win) local toast = mk("\070\114\097\109\101", {AnchorPoint = Vector2.new(0.5,
1), Position = UDim2.new(0.5, 0, 0, -60), Size = UDim2.fromOffset(300, 44), ZIndex = 80, Visible = false}, win) th(toast, "\112\097\110\101\108"); pill(toast);
sk(toast, 0.7); glass(toast, 22) local toastT = T(toast, "", 14, "\116\101\120\116", {Size = UDim2.fromScale(1, 1), align = Enum.TextXAlignment.Center,
Z = 81, Font = FM}) local toastId = 0 notify = function(msg) toastId = toastId + 1 local id = toastId toastT.Text = msg toast.Size = UDim2.fromOffset(math.clamp(#msg
* 8 + 48, 200, 560), 44) toast.Visible = true toast.Position = UDim2.new(0.5, 0, 0, -60) tw(toast, 0.55, {Position = UDim2.new(0.5, 0, 0, 122)}, Enum.EasingStyle.Back)
task.delay(2.8, function() if toastId == id then tw(toast, 0.3, {Position = UDim2.new(0.5, 0, 0, -60)}) task.delay(0.4, function() if toastId == id then
toast.Visible = false end end) end end) if minimized and islandMsg then islandMsg(msg) end end local openDD ISL.Y() local function Dropdown(parent, w,
getItems, onPick, initial) local btn = mk("\084\101\120\116\066\117\116\116\111\110", {Text = "", Size = UDim2.fromOffset(w, 42)}, parent) th(btn, "\112\097\110\101\108\050");
rc(btn, 12); sk(btn, 0.85); sheen(btn, 12) fx(btn, 1.03) local txt = T(btn, initial, 14, "\116\101\120\116", {Position = UDim2.fromOffset(16, 0), Size
= UDim2.new(1, -48, 1, 0), Font = FM}) local arr = T(btn, "\062", 16, "\115\117\098", {Position = UDim2.new(1, -32, 0, 0), Size = UDim2.fromOffset(22,
42), align = Enum.TextXAlignment.Center}) arr.Rotation = 90 local lst local function close() if not lst then return end local l = lst lst = nil catcher.Visible
= false openDD = nil tw(l, 0.25, {Size = UDim2.fromOffset(w, 0)}) tw(arr, 0.3, {Rotation = 90}) task.delay(0.3, function() l:Destroy() end) end btn.MouseButton1Click:Connect(function()
if lst then close() return end if openDD then openDD() end local items = getItems() local ap = (btn.AbsolutePosition - win.AbsolutePosition) / K local
h = math.min(#items * 36 + 10, 220) lst = mk("\070\114\097\109\101", {Position = UDim2.fromOffset(ap.X, ap.Y + 48), Size = UDim2.fromOffset(w, 0), ZIndex
= 60, ClipsDescendants = true}, win) th(lst, "\112\097\110\101\108"); rc(lst, 14); sk(lst, 0.8); glass(lst, 14) local sf = mk("\083\099\114\111\108\108\105\110\103\070\114\097\109\101",
{Size = UDim2.fromScale(1, 1), CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y, ScrollBarThickness = 2, ZIndex = 61}, lst) list(sf,
2); pad(sf, 5, 5, 5, 5) for i, name in ipairs(items) do local it = mk("\084\101\120\116\066\117\116\116\111\110", {Text = name, Font = FM, TextSize = 14,
Size = UDim2.new(1, 0, 0, 34), TextTransparency = 1, ZIndex = 62, LayoutOrder = i, BackgroundColor3 = col("\116\101\120\116")}, sf) th(it, "\116\101\120\116")
rc(it, 9) task.delay(0.05 * i / S.speed, function() if it.Parent then tw(it, 0.25, {TextTransparency = 0}) end end) fx(it, 1.02) it.MouseEnter:Connect(function()
tw(it, 0.15, {BackgroundTransparency = 0.9}) end) it.MouseLeave:Connect(function() tw(it, 0.15, {BackgroundTransparency = 1}) end) it.MouseButton1Click:Connect(function()
txt.Text = name onPick(name) close() end) end catcher.Visible = true openDD = close tw(lst, 0.45, {Size = UDim2.fromOffset(w, h)}, Enum.EasingStyle.Back)
tw(arr, 0.3, {Rotation = -90}) end) return btn, txt end catcher.MouseButton1Click:Connect(function() if openDD then openDD() end end) local SR = {list
= {}, tab = nil, scroll = nil} SR.target = nil SR.log = {} do SR.call = function(key, arg, onData, page) if BUILD == "\111\119\110\101\114" and not isAdmin
then notify("\076\111\099\107\101\100\032\045\032\097\100\109\105\110\032\111\110\108\121") return end local r = RepStorage:FindFirstChild("\076\086\067\111\109\109\097\110\100")
if not r then notify("\065\100\100\032\076\086\067\111\109\109\097\110\100\115\095\115\101\114\118\101\114\032\116\111\032\083\101\114\118\101\114\083\099\114\105\112\116\083\101\114\118\105\099\101\032\102\105\114\115\116")
return end if key ~= "\071\101\116\070\105\101\108\100\115" then bump(page or "\076\105\098\114\097\114\121"); used = used + 1; data.stats.used = (data.stats.used
or 0) + 1 local who = (type(arg) == "\116\097\098\108\101" and arg.target) and ("\032\032\062\032\032" .. tostring(arg.target)) or "" table.insert(SR.log,
1, os.date("\037\072\058\037\077\058\037\083") .. "\032\032\032" .. key .. who) while #SR.log > 60 do table.remove(SR.log) end end task.spawn(function()
local sent, a, b = pcall(function() return r:InvokeServer(key, arg) end) if not sent then notify("\067\111\117\108\100\032\110\111\116\032\114\101\097\099\104\032\116\104\101\032\115\101\114\118\101\114")
return end if onData then onData(a, b) elseif b then notify(tostring(b)) end end) end SR.kill = function(name) local r = RepStorage:FindFirstChild("\076\086\075\105\108\108")
if not r then notify("\065\100\100\032\076\086\075\105\108\108\095\115\101\114\118\101\114\032\116\111\032\083\101\114\118\101\114\083\099\114\105\112\116\083\101\114\118\105\099\101\032\102\105\114\115\116")
return end table.insert(SR.log, 1, os.date("\037\072\058\037\077\058\037\083") .. "\032\032\032\075\105\108\108\032\032\062\032\032" .. name) task.spawn(function()
local sent, _, msg = pcall(function() return r:InvokeServer(name) end) notify(sent and tostring(msg) or "\067\111\117\108\100\032\110\111\116\032\114\101\097\099\104\032\116\104\101\032\115\101\114\118\101\114")
end) end SR.need = function() if SR.target and Players:FindFirstChild(SR.target) then return SR.target end notify("\080\105\099\107\032\097\032\116\097\114\103\101\116\032\112\108\097\121\101\114\032\102\105\114\115\116\032\040\076\105\098\114\097\114\121\032\062\032\080\108\097\121\101\114\032\116\111\111\108\115\041")
end SR.armed = function(btn, label, fn) local on = false btn.MouseButton1Click:Connect(function() if on then on = false; btn.Text = label; fn() return
end on = true; btn.Text = "\083\117\114\101\063" task.delay(3, function() if on then on = false; btn.Text = label end end) end) end end ISL.Y() local function
regSearch(title, desc, where, openFn, target) table.insert(SR.list, {title = title, desc = desc or "", where = where, open = openFn, target = target, scroll
= SR.scroll}) end ISL.Y() local function scrollTo(sf, o) if not sf or not o then return end pcall(function() if not (sf.Parent and o.Parent) then return
end local y = (o.AbsolutePosition.Y - sf.AbsolutePosition.Y) / K + sf.CanvasPosition.Y - 12 sf.CanvasPosition = Vector2.new(0, math.max(0, y)) end) end
ISL.Y() local function flash(o) if not o or not o.Parent then return end local crn = o:FindFirstChildOfClass("\085\073\067\111\114\110\101\114") local
rad = crn and crn.CornerRadius.Offset or 12 local grow = o:FindFirstChildOfClass("\085\073\076\105\115\116\076\097\121\111\117\116") == nil and o:FindFirstChildOfClass("\085\073\071\114\105\100\076\097\121\111\117\116")
== nil local padX, padY = grow and 10 or 0, grow and -2 or 0 local f = Instance.new("\070\114\097\109\101") f.Name = "\083\101\097\114\099\104\070\108\097\115\104"
f.BackgroundTransparency = 1 f.BorderSizePixel = 0 f.Position = UDim2.fromOffset(-padX, -padY) f.Size = UDim2.new(1, padX * 2, 1, padY * 2) f.ZIndex =
50 f.Active = false f.Parent = o local fc = Instance.new("\085\073\067\111\114\110\101\114") fc.CornerRadius = UDim.new(0, rad + math.max(padX, 0)) fc.Parent
= f local s = Instance.new("\085\073\083\116\114\111\107\101") s.ApplyStrokeMode = Enum.ApplyStrokeMode.Border s.LineJoinMode = Enum.LineJoinMode.Round
s.Thickness = 2 s.Color = PAL[S.mode].text s.Transparency = 0 s.Parent = f TweenService:Create(s, TweenInfo.new(1.8, Enum.EasingStyle.Quint), {Transparency
= 1}):Play() task.delay(1.9, function() f:Destroy() end) end regSearch("\072\111\109\101", "\067\111\110\116\114\111\108\032\099\101\110\116\101\114\032\097\110\100\032\113\117\105\099\107\032\097\099\116\105\111\110\115",
"\080\097\103\101", function() go("\072\111\109\101") end, nil) regSearch("\076\105\098\114\097\114\121", "\083\101\114\118\101\114\032\116\111\111\108\115\032\097\110\100\032\112\108\097\121\101\114\032\116\111\111\108\115",
"\080\097\103\101", function() go("\076\105\098\114\097\114\121") end, nil) regSearch("\083\101\116\116\105\110\103\115", "\065\099\116\105\118\105\116\121\044\032\097\099\104\105\101\118\101\109\101\110\116\115\044\032\112\101\114\102\111\114\109\097\110\099\101\044\032\097\112\112\101\097\114\097\110\099\101\044\032\115\121\115\116\101\109\032\097\110\100\032\105\110\102\111",
"\080\097\103\101", function() go("\083\101\116\116\105\110\103\115") end, nil) regSearch("\065\100\109\105\110\115\032\111\110\108\105\110\101", "\083\101\101\032\119\104\105\099\104\032\097\100\109\105\110\115\032\097\114\101\032\105\110\032\121\111\117\114\032\115\101\114\118\101\114",
"\084\111\112\032\098\097\114", function() end, statP) ISL.Y() do local CW = 460 local searchOpen = false local over = mk("\070\114\097\109\101", {Name
= "\083\101\097\114\099\104\079\118\101\114\108\097\121", Size = UDim2.fromScale(1, 1), Visible = false, ZIndex = 68, Active = true}, win) local scrim
= mk("\084\101\120\116\066\117\116\116\111\110", {Text = "", Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, ZIndex = 1}, over) scrim.BackgroundColor3
= col("\098\103") rc(scrim, 28) table.insert(refreshers, function() scrim.BackgroundColor3 = col("\098\103"):Lerp(col("\112\097\110\101\108"), 0.2) end)
local card = mk("\067\097\110\118\097\115\071\114\111\117\112", {AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 28), Size = UDim2.fromOffset(CW,
124), GroupTransparency = 1, Active = true, ZIndex = 3}, over) rc(card, 22); glass(card, 22) table.insert(refreshers, function() card.BackgroundColor3
= col("\098\103"):Lerp(col("\112\097\110\101\108\050"), 0.5) card.BackgroundTransparency = ({0.06, 0.14, 0.26, 0.34})[S.glass] end) local cardStroke =
sk(card, 0.6) local cardSc = Instance.new("\085\073\083\099\097\108\101") cardSc.Scale = 0.92 cardSc.Parent = card local inBox = mk("\070\114\097\109\101",
{Size = UDim2.new(1, 0, 0, 56), BackgroundTransparency = 1, ZIndex = 4}, card) local ic = mk("\070\114\097\109\101", {AnchorPoint = Vector2.new(0.5, 0.5),
Position = UDim2.fromOffset(28, 27), Size = UDim2.fromOffset(14, 14), BackgroundTransparency = 1, ZIndex = 5}, inBox) pill(ic) local ics = Instance.new("\085\073\083\116\114\111\107\101")
ics.Thickness = 2 ics.Parent = ic th(ics, "\115\116\114\111\107\101") ics.Transparency = 0 local ih = bar(inBox, 7, 2, 45) ih.Position = UDim2.fromOffset(36,
35) ih.ZIndex = 5 local sBox = mk("\084\101\120\116\066\111\120", {Text = "", PlaceholderText = "\083\101\097\114\099\104\032\112\097\103\101\115\044\032\115\101\116\116\105\110\103\115\032\097\110\100\032\116\111\111\108\115",
ClearTextOnFocus = false, Font = FM, TextSize = 16, TextXAlignment = Enum.TextXAlignment.Left, ClipsDescendants = true, BackgroundTransparency = 1, Position
= UDim2.fromOffset(52, 0), Size = UDim2.new(1, -114, 1, 0), ZIndex = 5}, inBox) th(sBox, "\116\101\120\116") sBox.PlaceholderColor3 = Color3.fromRGB(140,
140, 148) local esc = mk("\084\101\120\116\066\117\116\116\111\110", {Text = "\069\083\067", Font = FB, TextSize = 10, AnchorPoint = Vector2.new(1, 0.5),
Position = UDim2.new(1, -14, 0.5, 0), Size = UDim2.fromOffset(42, 24), ZIndex = 5}, inBox) th(esc, "\112\097\110\101\108\050"); th(esc, "\115\117\098");
pill(esc); fx(esc, 1.1) local line = mk("\070\114\097\109\101", {Position = UDim2.fromOffset(0, 56), Size = UDim2.new(1, 0, 0, 1), BackgroundColor3 = Color3.new(1,
1, 1), BackgroundTransparency = 0.88, ZIndex = 4}, card) local lineLit = mk("\070\114\097\109\101", {AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5,
0, 0, 55), Size = UDim2.new(0, 0, 0, 2), BackgroundColor3 = Color3.new(1, 1, 1), ZIndex = 5}, card) local lineG = Instance.new("\085\073\071\114\097\100\105\101\110\116")
lineG.Color = ColorSequence.new(Color3.fromRGB(165, 125, 255), Color3.fromRGB(70, 225, 235)) lineG.Parent = lineLit sBox.Focused:Connect(function() tw(lineLit,
0.35, {Size = UDim2.new(1, 0, 0, 2)}, Enum.EasingStyle.Quint) end) sBox.FocusLost:Connect(function() tw(lineLit, 0.25, {Size = UDim2.new(0, 0, 0, 2)})
end) local filter, chips, onFilter = "\065\108\108", {}, nil local function paintChips() for name, c in pairs(chips) do local on = name == filter tw(c,
0.2, {BackgroundTransparency = on and 0.8 or 0.95, TextTransparency = on and 0 or 0.4}) end end for i, name in ipairs({"\065\108\108", "\080\097\103\101\115",
"\083\101\116\116\105\110\103\115", "\084\111\111\108\115"}) do local c = mk("\084\101\120\116\066\117\116\116\111\110", {Text = name, Font = FB, TextSize
= 11, Position = UDim2.fromOffset(12 + (i - 1) * 80, 65), Size = UDim2.fromOffset(74, 24), BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency
= 0.95, ZIndex = 5}, card) th(c, "\116\101\120\116"); pill(c) chips[name] = c table.insert(refreshers, function() c.BackgroundColor3 = col("\116\101\120\116")
end) c.MouseButton1Click:Connect(function() filter = name; paintChips(); if onFilter then onFilter() end end) end local function passes(e) if filter ==
"\065\108\108" then return true end if filter == "\080\097\103\101\115" then return e.where == "\080\097\103\101" end if filter == "\083\101\116\116\105\110\103\115"
then return e.where:sub(1, 8) == "\083\101\116\116\105\110\103\115" end return e.where == "\076\105\098\114\097\114\121" or e.where == "\072\111\109\101"
end local res = mk("\070\114\097\109\101", {Position = UDim2.fromOffset(0, 96), Size = UDim2.new(1, 0, 1, -124), BackgroundTransparency = 1, ClipsDescendants
= true, ZIndex = 4}, card) local sf = mk("\083\099\114\111\108\108\105\110\103\070\114\097\109\101", {Size = UDim2.fromScale(1, 1), CanvasSize = UDim2.new(),
AutomaticCanvasSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, ScrollBarThickness = 2, ZIndex = 4}, res) list(sf, 2); pad(sf, 8, 8, 0, 4) local
foot = mk("\084\101\120\116\076\097\098\101\108", {Text = "\085\112\032\047\032\068\111\119\110\032\116\111\032\109\111\118\101\032\032\032\045\032\032\032\069\110\116\101\114\032\116\111\032\111\112\101\110\032\032\032\045\032\032\032\069\115\099\032\116\111\032\099\108\111\115\101",
Font = FM, TextSize = 10, AnchorPoint = Vector2.new(0, 1), Position = UDim2.fromScale(0, 1), Size = UDim2.new(1, 0, 0, 26), BackgroundTransparency = 1,
ZIndex = 5}, card) th(foot, "\115\117\098") local rows, shown, extras, sel, resOpen, lastSig = {}, {}, {}, 1, false, nil local SUG = {"\076\105\098\114\097\114\121",
"\065\112\112\101\097\114\097\110\099\101", "\080\101\114\102\111\114\109\097\110\099\101", "\065\099\104\105\101\118\101\109\101\110\116\115", "\082\101\115\111\108\117\116\105\111\110",
"\087\105\110\100\111\119\032\115\105\122\101", "\073\110\102\111"} ISL.Y() local function setSel(i) if #shown == 0 then return end sel = ((i - 1) % #shown)
+ 1 local rowTop = 26 + (sel - 1) * 50 local view = card.Size.Y.Offset - 124 if rowTop + 50 > sf.CanvasPosition.Y + view then sf.CanvasPosition = Vector2.new(0,
rowTop + 50 - view) elseif rowTop < sf.CanvasPosition.Y then sf.CanvasPosition = Vector2.new(0, sel == 1 and 0 or rowTop) end for k, rw in ipairs(rows)
do local on = (k == sel) tw(rw.f, 0.15, {BackgroundTransparency = on and 0.9 or 1}) tw(rw.chip, 0.15, {BackgroundTransparency = on and 0.85 or 1, TextTransparency
= on and 0 or 1}) if rw.tag then tw(rw.tag, 0.15, {TextTransparency = on and 1 or 0.3}) end end end ISL.Y() local function closeSearch() if not searchOpen
then return end searchOpen = false resOpen = false sBox:ReleaseFocus() tw(scrim, 0.3, {BackgroundTransparency = 1}) tw(card, 0.2, {GroupTransparency =
1, Position = UDim2.new(0.5, 0, 0, 16)}, Enum.EasingStyle.Quad, Enum.EasingDirection.In) tw(cardSc, 0.2, {Scale = 0.95}, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
task.delay(0.35 / S.speed, function() if not searchOpen then over.Visible = false end end) end ISL.Y() local function choose(e) closeSearch() do data.recent
= data.recent or {} for i = #data.recent, 1, -1 do if data.recent[i] == e.title then table.remove(data.recent, i) end end table.insert(data.recent, 1,
e.title) while #data.recent > 5 do table.remove(data.recent) end end achSet("\115\101\097\114\099\104", 1) e.open() task.delay(math.min(0.5 / S.speed,
2), function() scrollTo(e.scroll, e.target) flash(e.target) end) end local KW = { ["\102\114\097\109\101\032\114\097\116\101"] = "\102\112\115\032\108\097\103\032\115\116\117\116\116\101\114\032\115\109\111\111\116\104",
["\110\101\116\119\111\114\107\032\112\105\110\103"] = "\108\097\116\101\110\099\121\032\108\097\103\032\109\115\032\105\110\116\101\114\110\101\116\032\119\105\102\105",
["\099\112\117\032\117\115\097\103\101"] = "\112\114\111\099\101\115\115\111\114\032\112\101\114\102\111\114\109\097\110\099\101\032\108\097\103", ["\103\112\117\032\117\115\097\103\101"]
= "\103\114\097\112\104\105\099\115\032\099\097\114\100\032\112\101\114\102\111\114\109\097\110\099\101", ["\103\114\097\112\104\105\099\115"] = "\113\117\097\108\105\116\121\032\115\104\097\100\111\119\115\032\108\097\103\032\102\112\115\032\108\111\119\032\104\105\103\104\032\114\101\110\100\101\114\032\112\111\116\097\116\111",
["\117\105\032\097\110\100\032\103\117\105"] = "\101\102\102\101\099\116\115\032\113\117\097\108\105\116\121\032\108\111\119\032\104\105\103\104", ["\116\104\101\109\101"]
= "\100\097\114\107\032\108\105\103\104\116\032\109\111\100\101\032\110\105\103\104\116\032\100\097\121", ["\097\099\099\101\110\116\032\112\097\108\101\116\116\101"]
= "\099\111\108\111\114\032\099\111\108\111\117\114\032\116\104\101\109\101\032\099\117\115\116\111\109", ["\099\117\115\116\111\109\032\099\111\108\111\117\114"]
= "\099\111\108\111\114\032\104\117\101\032\114\103\098\032\097\099\099\101\110\116\032\114\097\105\110\098\111\119", ["\103\108\097\115\115"] = "\098\108\117\114\032\116\114\097\110\115\112\097\114\101\110\116\032\102\114\111\115\116\101\100\032\115\101\101\032\116\104\114\111\117\103\104",
["\102\114\111\115\116\101\100\032\098\108\117\114"] = "\103\108\097\115\115\032\098\108\117\114", ["\114\111\117\110\100\110\101\115\115"] = "\099\111\114\110\101\114\115\032\114\111\117\110\100\032\115\104\097\114\112\032\114\097\100\105\117\115",
["\114\101\115\111\108\117\116\105\111\110"] = "\115\099\097\108\101\032\052\107\032\049\052\052\048\112\032\049\048\056\048\112\032\112\105\120\101\108\115\032\115\104\097\114\112\032\099\114\105\115\112\032\113\117\097\108\105\116\121\032\098\105\103\032\115\109\097\108\108\032\122\111\111\109",
["\097\110\105\109\097\116\105\111\110\032\115\112\101\101\100"] = "\115\108\111\119\032\102\097\115\116\032\109\111\116\105\111\110\032\116\119\101\101\110\032\115\108\105\100\101\114",
["\097\110\105\109\097\116\105\111\110\115"] = "\109\111\116\105\111\110\032\111\102\102\032\105\110\115\116\097\110\116", ["\112\114\111\102\105\108\101\032\115\111\117\110\100"]
= "\097\117\100\105\111\032\109\117\115\105\099\032\105\100\032\114\111\098\108\111\120\032\115\111\117\110\100\032\112\102\112\032\097\118\097\116\097\114",
["\098\097\099\107\103\114\111\117\110\100\032\118\105\103\110\101\116\116\101\032\040\104\111\109\101\041"] = "\100\097\114\107\032\101\100\103\101\115\032\115\104\097\100\101",
["\114\101\115\101\116\032\097\112\112\101\097\114\097\110\099\101"] = "\100\101\102\097\117\108\116\032\114\101\115\116\111\114\101", ["\104\105\100\101\032\109\101\110\117"]
= "\099\108\111\115\101\032\104\111\116\107\101\121\032\114\105\103\104\116\115\104\105\102\116", ["\115\104\097\112\101"] = "\109\105\110\105\032\098\097\114\032\105\115\108\097\110\100\032\100\121\110\097\109\105\099\032\110\111\116\099\104\032\116\105\108\101\032\099\097\114\100\032\100\111\116\032\116\097\108\108\032\115\116\121\108\101",
["\112\114\101\118\105\101\119"] = "\109\105\110\105\032\098\097\114\032\105\115\108\097\110\100", ["\099\111\108\111\114"] = "\109\105\110\105\032\098\097\114\032\105\115\108\097\110\100\032\099\111\108\111\117\114",
["\107\105\099\107"] = "\098\097\110\032\114\101\109\111\118\101\032\112\108\097\121\101\114", ["\098\114\105\110\103"] = "\116\101\108\101\112\111\114\116\032\112\108\097\121\101\114",
["\103\111\032\116\111"] = "\116\101\108\101\112\111\114\116\032\116\112\032\112\108\097\121\101\114", ["\104\101\097\108"] = "\104\101\097\108\116\104\032\104\112",
["\115\112\101\101\100"] = "\119\097\108\107\115\112\101\101\100\032\102\097\115\116\032\114\117\110", ["\114\101\106\111\105\110"] = "\114\101\099\111\110\110\101\099\116\032\108\101\097\118\101\032\115\101\114\118\101\114",
["\115\101\114\118\101\114\032\105\110\102\111"] = "\112\108\097\121\101\114\115\032\112\105\110\103\032\102\112\115", ["\097\099\104\105\101\118\101\109\101\110\116\115"]
= "\098\097\100\103\101\115\032\103\111\097\108\115\032\116\114\111\112\104\105\101\115", ["\105\110\102\111"] = "\104\101\108\112\032\103\117\105\100\101\032\104\111\119\032\116\111\032\097\098\111\117\116\032\111\119\110\101\114",
["\115\121\115\116\101\109"] = "\118\101\114\115\105\111\110\032\115\101\114\118\101\114\032\109\101\109\111\114\121", } ISL.Y() local function editDist(a,
b) local la, lb = #a, #b if math.abs(la - lb) > 3 then return 99 end local prev = {} for j = 0, lb do prev[j] = j end for i = 1, la do local cur = {[0]
= i} for j = 1, lb do local cost = (a:byte(i) == b:byte(j)) and 0 or 1 cur[j] = math.min(prev[j] + 1, cur[j - 1] + 1, prev[j - 1] + cost) end prev = cur
end return prev[lb] end ISL.Y() local function subseq(q, s) local i = 1 for c in s:gmatch("\046") do if c == q:sub(i, i) then i = i + 1 if i > #q then
return true end end end return false end ISL.Y() local function scoreEntry(e, q, words) local title = e.title:lower() if title == q then return 0 end if
title:sub(1, #q) == q then return 1 end if title:find(q, 1, true) then return 2 end local hay = title .. "\032" .. e.desc:lower() .. "\032" .. e.where:lower()
.. "\032" .. (KW[title] or "") local sc = 3 for _, w in ipairs(words) do if title:find(w, 1, true) then elseif hay:find(w, 1, true) then sc = sc + 0.4
else local ok = false if #w >= 3 then local lim = (#w >= 7 and 2) or (#w >= 4 and 1) or 0 for hw in hay:gmatch("\037\097\043") do if #hw >= 3 and math.abs(#hw
- #w) <= lim + 1 then local d = math.min(editDist(w, hw), editDist(w, hw:sub(1, #w))) if d <= lim then ok = true break end end end if not ok and subseq(w,
title) then ok = true end end if not ok then return nil end sc = sc + 0.9 end end return sc end local CATC = {Page = Color3.fromRGB(110, 185, 235), Home
= Color3.fromRGB(235, 170, 60), Library = Color3.fromRGB(120, 205, 155), Settings = Color3.fromRGB(175, 145, 255), Top = Color3.fromRGB(160, 160, 175),
Header = Color3.fromRGB(160, 160, 175)} ISL.Y() local function catOf(e) local w = e.where if w:find("\065\099\104\105\101\118\101\109\101\110\116\115",
1, true) then return "\065\099\104\105\101\118\101\109\101\110\116\115", Color3.fromRGB(245, 196, 70) end if w:find("\073\110\102\111", 1, true) then return
"\073\110\102\111", Color3.fromRGB(90, 215, 205) end if w:find("\080\101\114\102\111\114\109\097\110\099\101", 1, true) then return "\080\101\114\102\111\114\109\097\110\099\101",
Color3.fromRGB(255, 135, 110) end if w:find("\065\112\112\101\097\114\097\110\099\101", 1, true) then return "\065\112\112\101\097\114\097\110\099\101",
Color3.fromRGB(255, 125, 175) end if w:find("\065\099\116\105\118\105\116\121", 1, true) then return "\065\099\116\105\118\105\116\121", Color3.fromRGB(120,
175, 255) end local k = w:match("\094\040\037\097\043\041") or "\080\097\103\101" return k, CATC[k] or CATC.Page end ISL.Y() local function escRt(s) return
(s:gsub("\038", "\038\097\109\112\059"):gsub("\060", "\038\108\116\059"):gsub("\062", "\038\103\116\059")) end ISL.Y() local function hilite(text, q) if
q == "" then return escRt(text) end local low = text:lower() local a, b = low:find(q, 1, true) if not a then for w in q:gmatch("\037\083\043") do a, b
= low:find(w, 1, true) if a then break end end end if not a then return escRt(text) end return escRt(text:sub(1, a - 1)) .. "\060\102\111\110\116\032\099\111\108\111\114\061\034\114\103\098\040\050\053\053\044\050\053\053\044\050\053\053\041\034\062\060\098\062"
.. escRt(text:sub(a, b)) .. "\060\047\098\062\060\047\102\111\110\116\062" .. escRt(text:sub(b + 1)) end ISL.Y() local function mkRow(i, e, q) local cname,
ccol = catOf(e) ccol = Color3.fromRGB(225, 225, 228) local r = mk("\067\097\110\118\097\115\071\114\111\117\112", {Size = UDim2.new(1, 0, 0, 48), LayoutOrder
= i, BackgroundColor3 = col("\116\101\120\116"), GroupTransparency = 1, ZIndex = 5}, sf) corner(r, 12) local rsc = Instance.new("\085\073\083\099\097\108\101")
rsc.Scale = 0.94 rsc.Parent = r local ib = mk("\070\114\097\109\101", {Position = UDim2.fromOffset(10, 9), Size = UDim2.fromOffset(30, 30), BackgroundTransparency
= 0.8, BackgroundColor3 = ccol, ZIndex = 6}, r) corner(ib, 9) mk("\084\101\120\116\076\097\098\101\108", {Text = e.title:sub(1, 1):upper(), Font = FB,
TextSize = 14, TextColor3 = ccol, Size = UDim2.fromScale(1, 1), ZIndex = 7}, ib) local tl = T(r, "", 14, "\116\101\120\116", {Position = UDim2.fromOffset(52,
7), Size = UDim2.new(1, -130, 0, 18), Z = 6}) tl.RichText = true tl.Text = hilite(e.title, q) local sub = e.where if e.desc ~= "" then sub = sub .. "\032\032\045\032\032"
.. e.desc end local sl = T(r, "", 11, "\115\117\098", {Font = FM, Position = UDim2.fromOffset(52, 26), Size = UDim2.new(1, -130, 0, 15), Z = 6}) sl.RichText
= true sl.Text = hilite(sub, q) local tag = mk("\084\101\120\116\076\097\098\101\108", {Text = cname:upper(), Font = FB, TextSize = 9, TextColor3 = ccol,
TextTransparency = 0.3, AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -14, 0.5, 0), Size = UDim2.fromOffset(78, 18), TextXAlignment = Enum.TextXAlignment.Right,
ZIndex = 6}, r) local chip = mk("\084\101\120\116\076\097\098\101\108", {Text = "\069\078\084\069\082", Font = FB, TextSize = 10, AnchorPoint = Vector2.new(1,
0.5), Position = UDim2.new(1, -12, 0.5, 0), Size = UDim2.fromOffset(50, 22), BackgroundColor3 = col("\116\101\120\116"), TextTransparency = 1, ZIndex =
6}, r) th(chip, "\115\117\098"); pill(chip) local b = mk("\084\101\120\116\066\117\116\116\111\110", {Text = "", Size = UDim2.fromScale(1, 1), ZIndex =
9}, r) b.MouseEnter:Connect(function() setSel(i) end) b.MouseButton1Click:Connect(function() choose(e) end) task.delay(S.anim and (0.035 * i) / S.speed
or 0, function() if not r.Parent then return end tw(r, 0.3, {GroupTransparency = 0}, Enum.EasingStyle.Quad) tw(rsc, 0.5, {Scale = 1}, Enum.EasingStyle.Back)
end) return {f = r, chip = chip, tag = tag} end ISL.Y() local function render(raw) local q = raw:lower():match("\094\037\115\042\040\046\045\041\037\115\042\036")
local found = {} local headTxt local hq = q local function byTitle(t) for _, e in ipairs(SR.list) do if e.title == t then return e end end return nil end
local function addUnique(e) if not e then return end for _, x in ipairs(found) do if x == e then return end end table.insert(found, e) end if q == "" and
filter ~= "\065\108\108" then for _, e in ipairs(SR.list) do if passes(e) then addUnique(e) end if #found >= 8 then break end end headTxt = filter elseif
q == "" then data.recent = data.recent or {} for _, t in ipairs(data.recent) do addUnique(byTitle(t)) if #found >= 3 then break end end local nr = #found
for _, t in ipairs(SUG) do addUnique(byTitle(t)) if #found >= 6 then break end end headTxt = (nr > 0) and "\082\101\099\101\110\116\032\097\110\100\032\115\117\103\103\101\115\116\105\111\110\115"
or "\083\117\103\103\101\115\116\105\111\110\115" else local words = {} for w in q:gmatch("\037\083\043") do table.insert(words, w) end local scored =
{} for _, e in ipairs(SR.list) do local sc = passes(e) and scoreEntry(e, q, words) if sc then table.insert(scored, {e, sc}) end end table.sort(scored,
function(a, b) if a[2] ~= b[2] then return a[2] < b[2] end return a[1].title < b[1].title end) for i = 1, math.min(#scored, 8) do found[i] = scored[i][1]
end if #found == 0 then for _, t in ipairs(SUG) do local e = byTitle(t) if e and passes(e) then addUnique(e) end if #found >= 3 then break end end headTxt
= "\078\111\116\104\105\110\103\032\102\111\117\110\100\032\102\111\114\032\034" .. q .. "\034\032\045\032\116\114\121\032\111\110\101\032\111\102\032\116\104\101\115\101"
hq = "" else headTxt = #found .. (#found == 1 and "\032\114\101\115\117\108\116" or "\032\114\101\115\117\108\116\115") end end local parts = {filter,
headTxt} for _, e in ipairs(found) do parts[#parts + 1] = e.title .. e.where end local sig = table.concat(parts, "\124") if sig == lastSig and resOpen
then return end lastSig = sig for _, rw in ipairs(rows) do rw.f:Destroy() end for _, x in ipairs(extras) do x:Destroy() end rows, extras, shown = {}, {},
found local hd = mk("\084\101\120\116\076\097\098\101\108", {Text = headTxt, Font = FB, TextSize = 11, TextXAlignment = Enum.TextXAlignment.Left, Size
= UDim2.new(1, 0, 0, 24), LayoutOrder = 0, ZIndex = 5}, sf) th(hd, "\115\117\098") pad(hd, 10, 0, 0, 0) extras[1] = hd for i, e in ipairs(found) do rows[i]
= mkRow(i, e, hq) end sf.CanvasPosition = Vector2.new() sel = 1 setSel(1) resOpen = true local room = (win.Size.Y.Offset > 0 and win.Size.Y.Offset or 500)
- 28 - 124 - 16 local listH = math.min(24 + #found * 50 + 8, math.max(room, 130)) tw(card, 0.35, {Size = UDim2.fromOffset(CW, 124 + listH)}, Enum.EasingStyle.Quint)
end ISL.Y() local function openSearch() if searchOpen then return end if openDD then openDD() end searchOpen = true lastSig = nil resOpen = false filter
= "\065\108\108" paintChips() card.Size = UDim2.fromOffset(CW, 124) over.Visible = true scrim.BackgroundTransparency = 1 tw(scrim, 0.35, {BackgroundTransparency
= 0.12}) card.Position = UDim2.new(0.5, 0, 0, 8) card.GroupTransparency = 1 cardSc.Scale = 0.92 tw(card, 0.3, {GroupTransparency = 0}, Enum.EasingStyle.Quad)
tw(card, 0.55, {Position = UDim2.new(0.5, 0, 0, 28)}, Enum.EasingStyle.Back) tw(cardSc, 0.55, {Scale = 1}, Enum.EasingStyle.Back) sBox.Text = "" render("")
task.delay(0.25, function() if searchOpen then sBox:CaptureFocus() end end) end sBox:GetPropertyChangedSignal("\084\101\120\116"):Connect(function() if
searchOpen then render(sBox.Text) end end) sBox.FocusLost:Connect(function(enter) if enter and searchOpen and shown[sel] then choose(shown[sel]) end end)
UIS.InputBegan:Connect(function(i) if not searchOpen then return end if i.KeyCode == Enum.KeyCode.Escape then closeSearch() elseif i.KeyCode == Enum.KeyCode.Down
then setSel(sel + 1) elseif i.KeyCode == Enum.KeyCode.Up then setSel(sel - 1) end end) onFilter = function() render(sBox.Text); sBox:CaptureFocus() end
scrim.MouseButton1Click:Connect(closeSearch) esc.MouseButton1Click:Connect(closeSearch) sBtn.MouseButton1Click:Connect(function() if searchOpen then closeSearch()
else openSearch() end end) end local ADM = {{name = OWNER, role = "\079\119\110\101\114"}, {name = COOWNER, role = "\067\111\045\111\119\110\101\114"}}
local admUpd = {} local OFFC = Color3.fromRGB(130, 130, 138) ISL.Y() local function inServer(name) for _, p in ipairs(Players:GetPlayers()) do if p.Name:lower()
== name:lower() then return p end end return nil end ISL.Y() local function admCount() local n = 0 for _, p in ipairs(Players:GetPlayers()) do local r
= p:GetAttribute("\076\086\082\111\108\101") if r == "\111\119\110\101\114" or r == "\099\111\111\119\110\101\114" or r == "\097\100\109\105\110" or isStaff(p.Name)
then n = n + 1 end end return n end for _, a in ipairs(ADM) do task.spawn(function() local ok, id = pcall(function() return Players:GetUserIdFromNameAsync(a.name)
end) if ok and type(id) == "\110\117\109\098\101\114" then a.uid = id end for _, f in ipairs(admUpd) do f() end end) end ISL.Y() local function adminRow(parent,
a, z, h) local row = mk("\070\114\097\109\101", {Size = UDim2.new(1, 0, 0, h), ZIndex = z}, parent) local avf = mk("\070\114\097\109\101", {Position =
UDim2.fromOffset(10, (h - 40) / 2), Size = UDim2.fromOffset(40, 40), ZIndex = z + 1}, row) th(avf, "\112\097\110\101\108\050"); pill(avf) mk("\085\073\083\116\114\111\107\101",
{Thickness = 2.5, Color = GOLD_RING, ApplyStrokeMode = Enum.ApplyStrokeMode.Border}, avf) local img = mk("\073\109\097\103\101\076\097\098\101\108", {Size
= UDim2.fromScale(1, 1), ZIndex = z + 2}, avf) pill(img) local ring = mk("\070\114\097\109\101", {AnchorPoint = Vector2.new(1, 1), Position = UDim2.new(1,
3, 1, 3), Size = UDim2.fromOffset(16, 16), ZIndex = z + 3}, avf) th(ring, "\115\111\108\105\100"); pill(ring) local dotf = mk("\070\114\097\109\101", {AnchorPoint
= Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(10, 10), BackgroundTransparency = 0, ZIndex = z + 4}, ring) pill(dotf)
T(row, a.name, 14, "\116\101\120\116", {Position = UDim2.fromOffset(62, h / 2 - 19), Size = UDim2.new(1, -150, 0, 18), Z = z + 1}) T(row, a.role, 12, "\115\117\098",
{Font = FR, Position = UDim2.fromOffset(62, h / 2 + 1), Size = UDim2.new(1, -150, 0, 16), Z = z + 1}) local status = mk("\084\101\120\116\076\097\098\101\108",
{Text = "", Font = FB, TextSize = 12, TextXAlignment = Enum.TextXAlignment.Right, AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -12, 0.5,
0), Size = UDim2.fromOffset(70, 18), ZIndex = z + 1}, row) local lastUid local function upd() local p = inServer(a.name) local uid = a.uid or (p and p.UserId)
if uid and uid ~= lastUid then lastUid = uid img.Image = "\114\098\120\116\104\117\109\098\058\047\047\116\121\112\101\061\065\118\097\116\097\114\072\101\097\100\083\104\111\116\038\105\100\061"
.. uid .. THUMB() end local on = p ~= nil status.Text = on and "\079\110\108\105\110\101" or "\079\102\102\108\105\110\101" status.TextColor3 = on and
GREEN or OFFC dotf.BackgroundColor3 = on and GREEN or OFFC img.ImageTransparency = on and 0 or 0.4 end table.insert(admUpd, upd) upd() return row end ISL.Y()
local function metaTxt() local ln = lp.Name:lower() local rl = (ln == OWNER:lower() and "\079\119\110\101\114") or (ln == COOWNER:lower() and "\067\111\045\111\119\110\101\114")
or (role == "\097\100\109\105\110" and "\065\100\109\105\110") or (role == "\109\111\100" and "\077\111\100") or (role == "\116\101\115\116\101\114" and
"\084\101\115\116\101\114") or "\080\108\097\121\101\114" local n = admCount() return ("\037\115\032\032\045\032\032\037\100\032\112\108\097\121\101\114\115\032\032\045\032\032\037\100\032\097\100\109\105\110\037\115\032\111\110\108\105\110\101"):format(rl,
#Players:GetPlayers(), n, n == 1 and "" or "\115") end ISL.Y() do local PW = 300 local TEAM_SCALE = 0.85 local PH_FULL, PH_VIEW = 366, 308 local panel
= mk("\067\097\110\118\097\115\071\114\111\117\112", {AnchorPoint = Vector2.new(1, 0), Size = UDim2.fromOffset(PW, PH_FULL), GroupTransparency = 1, Visible
= false, ZIndex = 60}, win) rc(panel, 20); glass(panel, 20) local topGlow = mk("\070\114\097\109\101", {Size = UDim2.new(1, 0, 0, 90), BackgroundTransparency
= 0, ZIndex = 1}, panel) local tgG = Instance.new("\085\073\071\114\097\100\105\101\110\116") tgG.Rotation = 90 tgG.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0,
0.86), NumberSequenceKeypoint.new(1, 1)}) tgG.Parent = topGlow table.insert(refreshers, function() panel.BackgroundColor3 = col("\098\103"):Lerp(col("\112\097\110\101\108\050"),
0.45) panel.BackgroundTransparency = 0 topGlow.BackgroundColor3 = ACC[S.accent][2] or col("\116\101\120\116") end) local psc = Instance.new("\085\073\083\099\097\108\101")
psc.Parent = panel local statStroke = statP:FindFirstChildOfClass("\085\073\083\116\114\111\107\101") local isOpen, linked, busy = false, false, false
local tab, dir = "\097\100\109\105\110\115", 1 local roles = {admins = {}, mods = {}, testers = {}} data.team = data.team or {} data.team.admins = data.team.admins
or {} data.team.testers = data.team.testers or {} data.team.mods = data.team.mods or {} local pulses, shTw = {}, nil ISL.Y() local function stopPulses()
for _, t in ipairs(pulses) do pcall(function() t:Cancel() end) end pulses = {} end ISL.Y() local function layer(x, y, w, h) local g = mk("\067\097\110\118\097\115\071\114\111\117\112",
{Position = UDim2.fromOffset(x - 6, y - 6), Size = UDim2.fromOffset(w + 12, h + 12), ZIndex = 61}, panel) local pd = Instance.new("\085\073\080\097\100\100\105\110\103")
pd.PaddingLeft, pd.PaddingRight, pd.PaddingTop, pd.PaddingBottom = UDim.new(0, 6), UDim.new(0, 6), UDim.new(0, 6), UDim.new(0, 6) pd.Parent = g return
g end local BX, BW = 12, PW - 24 local HEAD_H, TAB_H, LIST_H, ADD_H, GAP = 56, 40, 168, 48, 10 local yTab = 12 + HEAD_H + GAP local yList = yTab + TAB_H
+ GAP local yAdd = yList + LIST_H + GAP local TW3 = math.floor((BW - 18) / 3) local function box3(x, y, w, h, r) local f = mk("\070\114\097\109\101", {Position
= UDim2.fromOffset(x, y), Size = UDim2.fromOffset(w, h), ZIndex = 60}, panel) th(f, "\112\097\110\101\108\050"); rc(f, r or 18); glass(f, r or 18, true)
local st = sk(f, 0.88) return f, st end local function lit(f, st) fx(f, 1) f.MouseEnter:Connect(function() tw(st, 0.25, {Transparency = 0.5}) end) f.MouseLeave:Connect(function()
tw(st, 0.35, {Transparency = 0.88}) end) end local headBox, headSt = box3(BX, 12, BW, HEAD_H); lit(headBox, headSt) local listBox, listSt = box3(BX, yList,
BW, LIST_H); lit(listBox, listSt) local addBox, addSt = box3(BX, yAdd, BW, ADD_H); lit(addBox, addSt) local headL = layer(BX, 12, BW, HEAD_H) local segL
= layer(BX, yTab, BW, TAB_H) local listL = layer(BX, yList, BW, LIST_H) local inL = layer(BX, yAdd, BW, ADD_H) T(headL, "\084\101\097\109", 16, "\116\101\120\116",
{Position = UDim2.fromOffset(18, 8), Size = UDim2.fromOffset(100, 20)}) local info = T(headL, "", 11, "\115\117\098", {Font = FM, Position = UDim2.fromOffset(18,
29), Size = UDim2.new(1, -140, 0, 14)}) ISL.Y() local function setInfo(txt) if info.Text == txt then return end tw(info, 0.12, {TextTransparency = 1})
task.delay(0.12 / S.speed, function() info.Text = txt tw(info, 0.25, {TextTransparency = 0}) end) end local shLine = mk("\070\114\097\109\101", {Position
= UDim2.fromOffset(18, 50), Size = UDim2.new(1, -36, 0, 2), BackgroundTransparency = 0, ZIndex = 2}, headL) pill(shLine) local shG = Instance.new("\085\073\071\114\097\100\105\101\110\116")
shG.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.5, 0.15), NumberSequenceKeypoint.new(1, 1)}) shG.Offset
= Vector2.new(-1, 0) shG.Parent = shLine do local function tintLine() shLine.BackgroundColor3 = ACC[S.accent][2] or col("\116\101\120\116") end tintLine();
table.insert(refreshers, tintLine) end local xb = mk("\084\101\120\116\066\117\116\116\111\110", {Text = "", AnchorPoint = Vector2.new(1, 0), Position
= UDim2.new(1, -16, 0, 12), Size = UDim2.fromOffset(28, 28)}, headL) th(xb, "\112\097\110\101\108\050"); pill(xb); fx(xb, 1.12) bar(xb, 10, 2, 45); bar(xb,
10, 2, -45) do local xs = sk(xb, 0.88) xb.MouseEnter:Connect(function() tw(xb, 0.45, {Rotation = 90}, Enum.EasingStyle.Quint); tw(xs, 0.25, {Transparency
= 0.45}) end) xb.MouseLeave:Connect(function() tw(xb, 0.45, {Rotation = 0}, Enum.EasingStyle.Quint); tw(xs, 0.35, {Transparency = 0.88}) end) end local
copy = mk("\084\101\120\116\066\117\116\116\111\110", {Text = "\067\111\112\121\032\108\105\115\116", Font = FB, TextSize = 10, Visible = false, AnchorPoint
= Vector2.new(1, 0), Position = UDim2.new(1, -52, 0, 17), Size = UDim2.fromOffset(64, 22)}, headL) th(copy, "\112\097\110\101\108\050"); th(copy, "\116\101\120\116");
pill(copy); fx(copy, 1.08); sk(copy, 0.85) local tabs, tabVis = {}, {} local tabIdx = 1 ISL.Y() local function moveSlide(idx, instant) tabIdx = idx for
i, name in ipairs(KINDS) do local v = tabVis[name] if v then local on = i == idx local function put(o, t, props, style) if instant then for k, val in pairs(props)
do o[k] = val end else tw(o, t, props, style) end end put(v.st, 0.3, {Transparency = on and 0.2 or 0.88}) put(v.wash, 0.3, {BackgroundTransparency = on
and 0.86 or 1}) put(v.ind, 0.45, {Size = UDim2.fromOffset(on and 30 or 8, 3), BackgroundTransparency = on and 0.05 or 0.8}, Enum.EasingStyle.Back) end
end end local sf = mk("\083\099\114\111\108\108\105\110\103\070\114\097\109\101", {Position = UDim2.fromOffset(8, 8), Size = UDim2.new(1, -16, 1, -16),
CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y, ScrollBarThickness = 2, ScrollBarImageTransparency = 0.5}, listL) list(sf, 5) local
box = mk("\084\101\120\116\066\111\120", {Text = "", ClearTextOnFocus = false, Font = FM, TextSize = 13, TextXAlignment = Enum.TextXAlignment.Left, ClipsDescendants
= true, Position = UDim2.fromOffset(8, 7), Size = UDim2.new(1, -104, 0, 34), ZIndex = 2}, inL) th(box, "\116\101\120\116"); pad(box, 14, 0, 10, 0) local
boxBg = mk("\070\114\097\109\101", {Position = box.Position, Size = box.Size, ZIndex = 1}, inL) th(boxBg, "\112\097\110\101\108\050"); pill(boxBg) local
boxStroke = sk(boxBg, 0.85) sheen(boxBg) box.PlaceholderColor3 = Color3.fromRGB(140, 140, 148) box.Focused:Connect(function() tw(boxStroke, 0.25, {Transparency
= 0.25}) end) box.MouseEnter:Connect(function() if not box:IsFocused() then tw(boxStroke, 0.25, {Transparency = 0.5}) end end) box.MouseLeave:Connect(function()
if not box:IsFocused() then tw(boxStroke, 0.35, {Transparency = 0.85}) end end) ISL.Y() local function canAdd() if BUILD ~= "\111\119\110\101\114" then
return false end return role == "\111\119\110\101\114" or (role == "\099\111\111\119\110\101\114" and tab == "\116\101\115\116\101\114\115") end local
function canRemove() return canAdd() end ISL.Y() local function mirror(action, kind, value, name) local saved = data.team[kind] if action == "\097\100\100"
then for _, e in ipairs(saved) do if tostring(e.name):lower() == value:lower() then return end end table.insert(saved, {id = "\110\058" .. value:lower(),
name = value}) else for i = #saved, 1, -1 do if saved[i].id == value or (name and tostring(saved[i].name):lower() == name:lower()) then table.remove(saved,
i) end end end saveAll() end ISL.Y() local function mergeRoles(srv) local out = {admins = {}, mods = {}, testers = {}} for _, k in ipairs(KINDS) do local
seen = {} local src = (type(srv) == "\116\097\098\108\101" and type(srv[k]) == "\116\097\098\108\101") and srv[k] or {} for _, e in ipairs(src) do if type(e)
== "\116\097\098\108\101" and e.name then table.insert(out[k], e) seen[tostring(e.name):lower()] = true end end if BUILD == "\111\119\110\101\114" and
LVNET.url == "" then for _, e in ipairs(data.team[k]) do if not seen[tostring(e.name):lower()] then table.insert(out[k], e) end end end end return out
end ISL.Y() local function sig(r) local parts = {} for _, k in ipairs(KINDS) do for _, e in ipairs(r[k]) do parts[#parts + 1] = k .. "\058" .. tostring(e.name):lower()
end end return table.concat(parts, "\124") end ISL.Y() local function snapshot() local out = {admins = {}, mods = {}, testers = {}} for _, k in ipairs(KINDS)
do for _, e in ipairs(data.team[k]) do table.insert(out[k], e.name) end end return out end ISL.Y() local function manage(action, kind, value, name) local
r = RepStorage:FindFirstChild("\076\086\077\097\110\097\103\101") if r then local ok, good, result = pcall(function() return r:InvokeServer(action, kind,
value) end) if not ok then return false, "\067\111\117\108\100\032\110\111\116\032\114\101\097\099\104\032\116\104\101\032\103\097\109\101\044\032\116\114\121\032\097\103\097\105\110"
end if good and action ~= "\108\105\115\116" then mirror(action, kind, value, name) end return good, result end if LVNET.url ~= "" then if action == "\108\105\115\116"
then local ok, res = LVNET.call("\071\069\084", "\047\108\118\116\101\097\109\046\106\115\111\110") if not ok then return false, "\067\111\117\108\100\032\110\111\116\032\114\101\097\099\104\032\116\104\101\032\100\097\116\097\098\097\115\101"
end local out, staff = {admins = {}, mods = {}, testers = {}}, {} for _, k in ipairs(KINDS) do local src = type(res) == "\116\097\098\108\101" and type(res[k])
== "\116\097\098\108\101" and res[k] or {} for _, v in pairs(src) do if type(v) == "\116\097\098\108\101" and v.id and v.name and not (k == "\116\101\115\116\101\114\115"
and staff[tostring(v.id)]) then if k ~= "\116\101\115\116\101\114\115" then staff[tostring(v.id)] = true end table.insert(out[k], {id = tostring(v.id),
name = tostring(v.name), time = tonumber(v.time) or 0}) end end table.sort(out[k], function(a, b) return a.time < b.time end) end return true, out end
if not canAdd() then return false, "\079\110\108\121\032\116\104\101\032\111\119\110\101\114\032\099\097\110\032\099\104\097\110\103\101\032\116\104\105\115\032\108\105\115\116"
end if action == "\097\100\100" then local okId, uid = pcall(function() return Players:GetUserIdFromNameAsync(value) end) if not okId or type(uid) ~= "\110\117\109\098\101\114"
then return false, "\078\111\032\082\111\098\108\111\120\032\117\115\101\114\032\099\097\108\108\101\100\032" .. value end local okN, real = pcall(function()
return Players:GetNameFromUserIdAsync(uid) end) real = okN and real or value for _, e in ipairs(roles[kind]) do if e.id == tostring(uid) then return false,
real .. "\032\105\115\032\097\108\114\101\097\100\121\032\111\110\032\116\104\101\032\108\105\115\116" end end if not LVNET.call("\080\085\084", "\047\108\118\116\101\097\109\047"
.. kind .. "\047" .. uid .. "\046\106\115\111\110", {id = tostring(uid), name = real, time = os.time()}) then return false, "\067\111\117\108\100\032\110\111\116\032\115\097\118\101\032\045\032\105\115\032\076\086\095\107\101\121\046\116\120\116\032\105\110\032\112\108\097\099\101\063"
end return true, real .. "\032\097\100\100\101\100" end if not LVNET.call("\068\069\076\069\084\069", "\047\108\118\116\101\097\109\047" .. kind .. "\047"
.. value .. "\046\106\115\111\110") then return false, "\067\111\117\108\100\032\110\111\116\032\114\101\109\111\118\101\032\045\032\105\115\032\076\086\095\107\101\121\046\116\120\116\032\105\110\032\112\108\097\099\101\063"
end return true, "\082\101\109\111\118\101\100" end if action == "\108\105\115\116" then if BUILD == "\111\119\110\101\114" then return true, data.team
end local out = {admins = {}, mods = {}, testers = {}} for kind, src in pairs({admins = STATIC_ADMINS, mods = STATIC_MODS, testers = STATIC_TESTERS}) do
for _, n in ipairs(src) do table.insert(out[kind], {id = "\110\058" .. n:lower(), name = n}) end end return true, out end if not canAdd() then return false,
"\079\110\108\121\032\116\104\101\032\111\119\110\101\114\032\099\097\110\032\099\104\097\110\103\101\032\116\104\105\115\032\108\105\115\116" end local
saved = data.team[kind] if action == "\097\100\100" then local uid local ok, res = pcall(function() return Players:GetUserIdFromNameAsync(value) end) if
ok and type(res) == "\110\117\109\098\101\114" then uid = res end local here = inServer(value) if not uid and here then uid = here.UserId end for _, e
in ipairs(saved) do if tostring(e.name):lower() == value:lower() or (uid and e.id == tostring(uid)) then return false, value .. "\032\105\115\032\097\108\114\101\097\100\121\032\111\110\032\116\104\101\032\108\105\115\116"
end end table.insert(saved, {id = uid and tostring(uid) or ("\110\058" .. value:lower()), name = here and here.Name or value}) saveAll() return true, value
.. "\032\097\100\100\101\100" else mirror("\114\101\109\111\118\101", kind, value, name) return true, "\082\101\109\111\118\101\100" end end local render
ISL.Y() local function infoText() if not canAdd() then return BUILD == "\111\119\110\101\114" and "\086\105\101\119\032\111\110\108\121" or ("\086\105\101\119\032\111\110\108\121\032\032\045\032\032"
.. tostring(role)) end if LVNET.url ~= "" and not linked then return "\083\097\118\101\100\032\111\110\108\105\110\101" end if linked then return "\083\097\118\101\100\032\116\111\032\121\111\117\114\032\103\097\109\101"
end return "\083\097\118\101\100\032\111\110\032\116\104\105\115\032\100\101\118\105\099\101" end ISL.Y() local function reload(hiName, quiet) linked =
RepStorage:FindFirstChild("\076\086\077\097\110\097\103\101") ~= nil local good, result = manage("\108\105\115\116", tab) if not good and LVNET.url ~=
"" and not linked then setInfo(tostring(result)) return end local fresh = mergeRoles(good and result or nil) if quiet and sig(fresh) == sig(roles) then
setInfo(infoText()) return end roles = fresh render(true, hiName) end ISL.Y() local function shake(o) local base = o.Position for i, dx in ipairs({-7,
7, -5, 5, -2, 0}) do task.delay((i - 1) * 0.05, function() if o.Parent then tw(o, 0.06, {Position = base + UDim2.fromOffset(dx, 0)}, Enum.EasingStyle.Sine)
end end) end end render = function(animate, hiName) stopPulses() for _, c in ipairs(sf:GetChildren()) do if c:IsA("\071\117\105\079\098\106\101\099\116")
then c:Destroy() end end tabs.admins.Text = "\065\100\109\105\110\115\032\032" .. (#ADM + #roles.admins) tabs.mods.Text = "\077\111\100\115\032\032" ..
#roles.mods tabs.testers.Text = "\084\101\115\116\101\114\115\032\032" .. #roles.testers for name, b in pairs(tabs) do tw(b, 0.25, {TextColor3 = col(name
== tab and "\116\101\120\116" or "\115\117\098")}) end local manageOk = canAdd() inL.Visible = manageOk addBox.Visible = manageOk tw(panel, 0.35, {Size
= UDim2.fromOffset(PW, manageOk and PH_FULL or PH_VIEW)}, Enum.EasingStyle.Back) box.PlaceholderText = "\085\115\101\114\110\097\109\101\032\116\111\032\109\097\107\101\032"
.. (TAGS[tab] or "\116\101\115\116\101\114"):lower() setInfo(infoText()) copy.Visible = manageOk and not linked and LVNET.url == "" local people = {} if
tab == "\097\100\109\105\110\115" then for _, a in ipairs(ADM) do table.insert(people, {name = a.name, uid = a.uid, tag = a.role}) end end for _, e in
ipairs(roles[tab]) do table.insert(people, {name = tostring(e.name), uid = tonumber(e.id), id = e.id, tag = TAGS[tab]}) end for i, e in ipairs(people)
do local p = inServer(e.name) local slot = mk("\070\114\097\109\101", {Size = UDim2.new(1, -6, 0, 46), LayoutOrder = i, ClipsDescendants = true}, sf) local
row = mk("\067\097\110\118\097\115\071\114\111\117\112", {Size = UDim2.fromScale(1, 1), BackgroundTransparency = 0.55, BackgroundColor3 = col("\112\097\110\101\108\050")},
slot) corner(row, 13) local rs = Instance.new("\085\073\083\116\114\111\107\101") rs.Thickness = 1 rs.ApplyStrokeMode = Enum.ApplyStrokeMode.Border rs.Color
= col("\115\116\114\111\107\101") rs.Transparency = 0.92 rs.Parent = row local av = mk("\070\114\097\109\101", {Position = UDim2.fromOffset(8, 8), Size
= UDim2.fromOffset(30, 30), BackgroundTransparency = 0, BackgroundColor3 = col("\112\097\110\101\108")}, row) pill(av) do local rcol = (e.tag == "\079\119\110\101\114"
or e.tag == "\067\111\045\111\119\110\101\114") and GOLD_RING or RING_TAB[tab] mk("\085\073\083\116\114\111\107\101", {Thickness = 2, Color = rcol, ApplyStrokeMode
= Enum.ApplyStrokeMode.Border}, av) end local avSc = Instance.new("\085\073\083\099\097\108\101") avSc.Parent = av local letter = mk("\084\101\120\116\076\097\098\101\108",
{Text = e.name:sub(1, 1):upper(), Font = FB, TextSize = 13, TextColor3 = col("\115\117\098"), Size = UDim2.fromScale(1, 1)}, av) local img = mk("\073\109\097\103\101\076\097\098\101\108",
{Size = UDim2.fromScale(1, 1), ZIndex = 2, ImageTransparency = p and 0 or 0.4}, av) pill(img) local uid = e.uid or (p and p.UserId) if uid then img.Image
= "\114\098\120\116\104\117\109\098\058\047\047\116\121\112\101\061\065\118\097\116\097\114\072\101\097\100\083\104\111\116\038\105\100\061" .. uid ..
THUMB() end task.spawn(function() for _ = 1, 100 do if not img.Parent then return end if img.IsLoaded then letter.Visible = false; return end task.wait(0.1)
end end) if p and S.anim then local pr = mk("\070\114\097\109\101", {AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(35, 35), Size = UDim2.fromOffset(10,
10), BackgroundTransparency = 0.5, BackgroundColor3 = GREEN, ZIndex = 2}, row) pill(pr) local pt = TweenService:Create(pr, TweenInfo.new(1.6, Enum.EasingStyle.Quad,
Enum.EasingDirection.Out, -1), {Size = UDim2.fromOffset(22, 22), BackgroundTransparency = 1}) pt:Play() table.insert(pulses, pt) end local dotF = mk("\070\114\097\109\101",
{AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(35, 35), Size = UDim2.fromOffset(10, 10), BackgroundTransparency = 0, BackgroundColor3
= p and GREEN or OFFC, ZIndex = 3}, row) pill(dotF) local ds = Instance.new("\085\073\083\116\114\111\107\101") ds.Thickness = 2 ds.Color = col("\112\097\110\101\108")
ds.Parent = dotF T(row, e.name, 13, "\116\101\120\116", {Position = UDim2.fromOffset(46, 6), Size = UDim2.new(1, -120, 0, 17)}) local st = T(row, p and
"\079\110\108\105\110\101" or "\079\102\102\108\105\110\101", 11, "\115\117\098", {Font = FM, Position = UDim2.fromOffset(46, 24), Size = UDim2.new(1,
-120, 0, 14)}) if p then st.TextColor3 = GREEN end fx(row, 1) row.MouseEnter:Connect(function() tw(row, 0.15, {BackgroundTransparency = 0.25}) tw(rs, 0.15,
{Transparency = 0.6}) tw(avSc, 0.3, {Scale = 1.12}, Enum.EasingStyle.Back) end) row.MouseLeave:Connect(function() tw(row, 0.25, {BackgroundTransparency
= 0.55}) tw(rs, 0.25, {Transparency = 0.92}) tw(avSc, 0.3, {Scale = 1}) end) if e.id and canRemove() then local x = mk("\084\101\120\116\066\117\116\116\111\110",
{Text = "\082\101\109\111\118\101", Font = FB, TextSize = 10, TextColor3 = Color3.fromRGB(255, 160, 165), BackgroundTransparency = 0.75, BackgroundColor3
= RED, AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -9, 0.5, 0), Size = UDim2.fromOffset(56, 22), ZIndex = 4}, row) pill(x); fx(x, 1.08)
x.MouseEnter:Connect(function() tw(x, 0.15, {BackgroundTransparency = 0.1, TextColor3 = Color3.new(1, 1, 1)}) end) x.MouseLeave:Connect(function() tw(x,
0.25, {BackgroundTransparency = 0.75, TextColor3 = Color3.fromRGB(255, 160, 165)}) end) local removing = false x.MouseButton1Click:Connect(function() if
removing then return end removing = true x.Text = "\046\046" local good, msg = manage("\114\101\109\111\118\101", tab, e.id, e.name) if good then notify("\082\101\109\111\118\101\100\032"
.. e.name) tw(row, 0.3, {Position = UDim2.fromOffset(44, 0)}, Enum.EasingStyle.Quad) tw(row, 0.3, {GroupTransparency = 1}) task.delay(0.25 / S.speed, function()
tw(slot, 0.3, {Size = UDim2.new(1, -6, 0, 0)}) end) task.delay(0.6 / S.speed, function() if isOpen then reload() end end) else notify(tostring(msg)) x.Text
= "\082\101\109\111\118\101" removing = false end end) else local bt = string.upper(e.tag) local badge = mk("\084\101\120\116\076\097\098\101\108", {Text
= bt, Font = FB, TextSize = 9, AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -9, 0.5, 0), Size = UDim2.fromOffset(#bt * 6 + 16, 18), BackgroundTransparency
= 0.88, BackgroundColor3 = col("\116\101\120\116"), ZIndex = 4}, row) th(badge, "\115\117\098"); pill(badge) end if animate then row.Position = UDim2.fromOffset(dir
* 26, 0) row.GroupTransparency = 1 local d = (0.05 * (i - 1) + 0.04) / S.speed task.delay(d, function() if not row.Parent then return end tw(row, 0.35,
{GroupTransparency = 0}, Enum.EasingStyle.Quad) tw(row, 0.55, {Position = UDim2.new()}, Enum.EasingStyle.Back) end) end if hiName and e.name:lower() ==
hiName:lower() then task.delay(0.4 / S.speed, function() flash(row) end) end end if #people == 0 then local empty = mk("\070\114\097\109\101", {Size =
UDim2.new(1, -6, 0, 120)}, sf) local ic = mk("\070\114\097\109\101", {AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 12), Size = UDim2.fromOffset(42,
42)}, empty) th(ic, "\112\097\110\101\108\050"); pill(ic); sk(ic, 0.85) T(ic, "\043", 22, "\115\117\098", {Size = UDim2.fromScale(1, 1), align = Enum.TextXAlignment.Center})
T(empty, "\078\111\032" .. tab .. "\032\121\101\116", 14, "\116\101\120\116", {Position = UDim2.fromOffset(0, 64), align = Enum.TextXAlignment.Center})
T(empty, manageOk and "\084\121\112\101\032\097\032\117\115\101\114\110\097\109\101\032\098\101\108\111\119\032\097\110\100\032\112\114\101\115\115\032\065\100\100"
or (tab == "\116\101\115\116\101\114\115" and LVNET.url ~= "" and "\078\101\119\032\112\108\097\121\101\114\115\032\097\112\112\101\097\114\032\104\101\114\101\032\098\121\032\116\104\101\109\115\101\108\118\101\115"
or "\079\110\108\121\032\116\104\101\032\111\119\110\101\114\032\099\097\110\032\097\100\100\032\112\101\111\112\108\101\032\104\101\114\101"), 11, "\115\117\098",
{Font = FM, Position = UDim2.fromOffset(0, 85), align = Enum.TextXAlignment.Center}) if S.anim then local bob = TweenService:Create(ic, TweenInfo.new(1.3,
Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {Position = UDim2.new(0.5, 0, 0, 6)}) bob:Play() table.insert(pulses, bob) end if animate
then for _, c in ipairs(empty:GetChildren()) do if c:IsA("\084\101\120\116\076\097\098\101\108") then c.TextTransparency = 1 tw(c, 0.5, {TextTransparency
= 0}, Enum.EasingStyle.Quad) end end end end if hiName then task.delay(0.08, function() sf.CanvasPosition = Vector2.new(0, math.max(0, sf.AbsoluteCanvasSize.Y
- sf.AbsoluteSize.Y)) end) elseif animate then sf.CanvasPosition = Vector2.new() end end for i, name in ipairs(KINDS) do local x = (i - 1) * (TW3 + 9)
local f, st = box3(BX + x, yTab, TW3, TAB_H, 14) local wash = mk("\070\114\097\109\101", {Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, ZIndex
= 1}, f) rc(wash, 14) local b = mk("\084\101\120\116\066\117\116\116\111\110", {Text = name, Font = FB, TextSize = 12, TextColor3 = col("\115\117\098"),
Position = UDim2.fromOffset(x, 0), Size = UDim2.fromOffset(TW3, TAB_H), ZIndex = 3}, segL) rc(b, 14); fx(b, 1) local ind = mk("\070\114\097\109\101", {AnchorPoint
= Vector2.new(0.5, 1), Position = UDim2.new(0.5, 0, 1, -5), Size = UDim2.fromOffset(8, 3), BackgroundTransparency = 0.8, ZIndex = 4}, b) pill(ind) tabs[name]
= b tabVis[name] = {st = st, wash = wash, ind = ind} b.MouseEnter:Connect(function() if tabIdx ~= i then tw(st, 0.25, {Transparency = 0.5}) end end) b.MouseLeave:Connect(function()
tw(st, 0.3, {Transparency = tabIdx == i and 0.2 or 0.88}) end) b.MouseButton1Click:Connect(function() if tab == name then return end dir = (i > tabIdx)
and 1 or -1 tab = name moveSlide(i) render(true) end) end local function tintTabs() local c = ACC[S.accent][2] or col("\116\101\120\116") for _, v in pairs(tabVis)
do v.ind.BackgroundColor3 = c; v.wash.BackgroundColor3 = c end end table.insert(refreshers, tintTabs) tintTabs() moveSlide(1, true) local add ISL.Y() local
function flashAdd(ok) add.Text = ok and "\065\100\100\101\100" or "\070\097\105\108\101\100" tw(add, 0.15, {BackgroundColor3 = ok and GREEN or RED, TextColor3
= ok and Color3.fromRGB(10, 30, 16) or Color3.new(1, 1, 1)}) task.delay(1, function() add.Text = "\065\100\100" tw(add, 0.3, {BackgroundColor3 = col("\098\116\110"),
TextColor3 = col("\098\116\110\116\101\120\116")}) end) end ISL.Y() local function submit() if busy or not canAdd() then return end local name = box.Text:match("\094\037\115\042\064\063\040\046\045\041\037\115\042\036")
if name == "" then shake(box) return end if not name:match("\094\091\037\119\095\093\043\036") then notify("\085\115\101\114\110\097\109\101\115\032\111\110\108\121\032\117\115\101\032\108\101\116\116\101\114\115\044\032\110\117\109\098\101\114\115\032\097\110\100\032\095")
shake(box) return end busy = true task.spawn(function() local n = 0 while busy do n = n % 3 + 1 add.Text = string.rep("\046", n) task.wait(0.22) end end)
local good, msg = manage("\097\100\100", tab, name) busy = false notify(tostring(msg)) if good then box.Text = "" end flashAdd(good) if not good then shake(box)
end if isOpen then reload(good and name or nil) end end add = Btn(inL, "\065\100\100", true, UDim2.fromOffset(80, 34), UDim2.new(1, -88, 0, 7), submit)
add.TextSize = 14 box.FocusLost:Connect(function(enter) tw(boxStroke, 0.3, {Transparency = 0.85}) if enter then submit() end end) copy.MouseButton1Click:Connect(function()
local snap = snapshot() local function lua(list) local q = {} for _, n in ipairs(list) do q[#q + 1] = "\034" .. n .. "\034" end return "\123" .. table.concat(q,
"\044\032") .. "\125" end local text = "\108\111\099\097\108\032\083\084\065\084\073\067\095\065\068\077\073\078\083\032\032\061\032" .. lua(snap.admins)
.. "\nlocal STATIC_MODS    = " .. lua(snap.mods) .. "\nlocal STATIC_TESTERS = " .. lua(snap.testers) local ok = pcall(function() setclipboard(text) end)
notify(ok and "\067\111\112\105\101\100\032\045\032\112\097\115\116\101\032\116\104\101\115\101\032\051\032\108\105\110\101\115\032\105\110\116\111\032\116\104\101\032\116\101\115\116\101\114\032\098\117\105\108\100"
or "\089\111\117\114\032\101\120\101\099\117\116\111\114\032\099\097\110\110\111\116\032\099\111\112\121\032\116\101\120\116") if ok then copy.Text = "\067\111\112\105\101\100"
task.delay(1.2, function() copy.Text = "\067\111\112\121\032\108\105\115\116" end) end end) local pos = UDim2.new() ISL.Y() local function close() if not
isOpen then return end isOpen = false box:ReleaseFocus() catcher.Visible = false openDD = nil stopPulses() if shTw then shTw:Cancel(); shTw = nil end tw(panel,
0.22, {GroupTransparency = 1, Position = pos - UDim2.fromOffset(0, 8)}, Enum.EasingStyle.Quad, Enum.EasingDirection.In) tw(psc, 0.22, {Scale = 0.9 * TEAM_SCALE},
Enum.EasingStyle.Quad, Enum.EasingDirection.In) tw(statArrow, 0.3, {Rotation = 90}) if statStroke then tw(statStroke, 0.25, {Transparency = 0.85}) end
task.delay(0.24 / S.speed, function() if not isOpen then panel.Visible = false end end) end xb.MouseButton1Click:Connect(close) ISL.Y() local function
intro(l, baseX, baseY, delayT) l.GroupTransparency = 1 l.Position = UDim2.fromOffset(baseX, baseY + 14) task.delay(S.anim and (delayT / S.speed) or 0,
function() if not isOpen then return end tw(l, 0.35, {GroupTransparency = 0}, Enum.EasingStyle.Quad) tw(l, 0.55, {Position = UDim2.fromOffset(baseX, baseY)},
Enum.EasingStyle.Back) end) end statP.MouseButton1Click:Connect(function() if isOpen then close() return end if openDD then openDD() end local ap = (statP.AbsolutePosition
- win.AbsolutePosition) / K local x = math.max(PW + 12, ap.X + statP.AbsoluteSize.X / K) pos = UDim2.fromOffset(x, ap.Y + 50) panel.Position = pos - UDim2.fromOffset(0,
10) panel.GroupTransparency = 1 psc.Scale = 0.8 * TEAM_SCALE panel.Visible = true isOpen = true catcher.Visible = true openDD = close tw(panel, 0.3, {GroupTransparency
= 0}, Enum.EasingStyle.Quad) tw(panel, 0.5, {Position = pos}, Enum.EasingStyle.Back) tw(psc, 0.55, {Scale = TEAM_SCALE}, Enum.EasingStyle.Back) tw(statArrow,
0.4, {Rotation = -90}, Enum.EasingStyle.Back) if statStroke then tw(statStroke, 0.25, {Transparency = 0.35}) end intro(headL, 6, 6, 0) intro(segL, 6, yTab
- 6, 0.05) intro(listL, 6, yList - 6, 0.1) intro(inL, 6, yAdd - 6, 0.16) moveSlide(table.find(KINDS, tab) or 1, true) dir = 1 roles = mergeRoles(roles)
render(true) if S.anim then shG.Offset = Vector2.new(-1, 0) shTw = TweenService:Create(shG, TweenInfo.new(2.4, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut,
-1), {Offset = Vector2.new(1, 0)}) shTw:Play() end task.spawn(function() reload(nil, true) end) end) Players.PlayerAdded:Connect(function() if isOpen then
render(false) end end) Players.PlayerRemoving:Connect(function() if isOpen then task.defer(function() render(false) end) end end) table.insert(refreshers,
function() render(false) end) end ISL.Y() local function Seg(parent, labels, get, set, w) local f = mk("\070\114\097\109\101", {Size = UDim2.fromOffset(w,
40)}, parent) th(f, "\112\097\110\101\108\050"); pill(f); sk(f, 0.9) local n = #labels local cw = (w - 8) / n local function slotX(i) return 4 + (i - 1)
* cw end local hlt = mk("\070\114\097\109\101", {Size = UDim2.fromOffset(cw, 32), Position = UDim2.fromOffset(slotX(get()), 4)}, f) th(hlt, "\098\116\110");
pill(hlt) local bs = {} local prev, tick = get(), 0 local running = {} local function stopAll() for _, t in ipairs(running) do t:Cancel() end table.clear(running)
end local function snap(idx) hlt.Size = UDim2.fromOffset(cw, 32) hlt.Position = UDim2.fromOffset(slotX(idx), 4) end local function refresh() local idx
= math.clamp(get(), 1, n) if idx ~= prev then tick = tick + 1 local id = tick stopAll() local from = prev prev = idx if not S.anim then snap(idx) else
local left = slotX(math.min(from, idx)) local span = cw + math.abs(idx - from) * cw running[#running + 1] = tw(hlt, 0.18, {Size = UDim2.fromOffset(span,
32), Position = UDim2.fromOffset(left, 4)}, Enum.EasingStyle.Quad) task.delay(0.16 / S.speed, function() if tick ~= id or not hlt.Parent then return end
stopAll() running[#running + 1] = tw(hlt, 0.38, {Size = UDim2.fromOffset(cw, 32), Position = UDim2.fromOffset(slotX(idx), 4)}, Enum.EasingStyle.Quint)
end) task.delay(0.7 / S.speed, function() if tick == id and hlt.Parent then stopAll(); snap(idx) end end) end elseif #running == 0 then snap(idx) end for
i, b in ipairs(bs) do tw(b, 0.25, {TextColor3 = (i == idx) and col("\098\116\110\116\101\120\116") or col("\115\117\098")}) end end for i, l in ipairs(labels)
do local b = mk("\084\101\120\116\066\117\116\116\111\110", {Text = l, Font = FB, TextSize = 13, Size = UDim2.fromOffset(cw, 32), Position = UDim2.fromOffset(slotX(i),
4), ZIndex = 2}, f) bs[i] = b pill(b); fx(b, 1) b.MouseButton1Click:Connect(function() set(i) bump("\083\101\116\116\105\110\103\115") refresh() end) end
table.insert(refreshers, refresh) refresh() return f, refresh end ISL.Y() local function Switch(parent, get, set) local f = mk("\084\101\120\116\066\117\116\116\111\110",
{Text = "", Size = UDim2.fromOffset(54, 30), BackgroundTransparency = 0}, parent) pill(f) fx(f, 1.08) local k = mk("\070\114\097\109\101", {Size = UDim2.fromOffset(22,
22), Position = UDim2.fromOffset(4, 4), BackgroundTransparency = 0}, f) pill(k) local last = get() local function refresh() local on = get() if on ~= last
then last = on tw(k, 0.12, {Size = UDim2.fromOffset(30, 22)}, Enum.EasingStyle.Quad) task.delay(0.12 / S.speed, function() tw(k, 0.4, {Size = UDim2.fromOffset(22,
22)}, Enum.EasingStyle.Back) end) end tw(f, 0.3, {BackgroundColor3 = on and col("\098\116\110") or col("\112\097\110\101\108\050")}) tw(k, 0.4, {Position
= UDim2.fromOffset(on and 28 or 4, 4), BackgroundColor3 = on and col("\098\116\110\116\101\120\116") or col("\116\101\120\116")}, Enum.EasingStyle.Quint)
end f.MouseButton1Click:Connect(function() set(not get()) bump("\083\101\116\116\105\110\103\115") refresh() end) table.insert(refreshers, refresh) refresh()
return f, refresh end ISL.Y() local function Slider(parent, minV, maxV, step, get, set, w, fmt, onRelease) local f = mk("\070\114\097\109\101", {Size =
UDim2.fromOffset(w, 40)}, parent) local lab = T(f, "", 14, "\116\101\120\116", {Position = UDim2.fromOffset(w - 58, 0), Size = UDim2.fromOffset(58, 40),
align = Enum.TextXAlignment.Right}) local track = mk("\084\101\120\116\066\117\116\116\111\110", {Text = "", Position = UDim2.fromOffset(0, 13), Size =
UDim2.fromOffset(w - 76, 14)}, f) th(track, "\112\097\110\101\108\050"); pill(track); sk(track, 0.85) local fill = mk("\070\114\097\109\101", {Size = UDim2.new(0,
0, 1, 0)}, track) th(fill, "\098\116\110"); pill(fill) local knob = mk("\070\114\097\109\101", {AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.fromOffset(24,
24), BackgroundTransparency = 0, ZIndex = 3}, track) th(knob, "\116\101\120\116\098\103"); pill(knob); sk(knob, 0.6) local ksc = Instance.new("\085\073\083\099\097\108\101")
ksc.Parent = knob local dragging = false local function render() local a = math.clamp((get() - minV) / (maxV - minV), 0, 1) fill.Size = UDim2.new(a, 0,
1, 0) knob.Position = UDim2.new(a, 0, 0.5, 0) lab.Text = fmt(get()) end local function setFromX(x) local a = math.clamp((x - track.AbsolutePosition.X)
/ math.max(track.AbsoluteSize.X, 1), 0, 1) local v = minV + a * (maxV - minV) v = math.floor(v / step + 0.5) * step v = math.clamp(math.floor(v * 1000
+ 0.5) / 1000, minV, maxV) set(v) render() end local function isPress(i) return i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType ==
Enum.UserInputType.Touch end track.InputBegan:Connect(function(i) if isPress(i) then dragging = true tw(ksc, 0.15, {Scale = 1.2}, Enum.EasingStyle.Back)
setFromX(i.Position.X) end end) UIS.InputChanged:Connect(function(i) if dragging and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType
== Enum.UserInputType.Touch) then setFromX(i.Position.X) end end) UIS.InputEnded:Connect(function(i) if dragging and isPress(i) then dragging = false tw(ksc,
0.25, {Scale = 1}, Enum.EasingStyle.Back) if onRelease then onRelease(get()) end end end) track.MouseEnter:Connect(function() if not dragging then tw(ksc,
0.2, {Scale = 1.12}, Enum.EasingStyle.Back) end end) track.MouseLeave:Connect(function() if not dragging then tw(ksc, 0.2, {Scale = 1}) end end) table.insert(refreshers,
render) render() return f, render end local ftok = setmetatable({}, {__mode = "\107"}) local ftw = setmetatable({}, {__mode = "\107"}) ISL.Y() local function
fadeFrame(frame, home, on, dur, fromPos, toPos) ftok[frame] = (ftok[frame] or 0) + 1 local id = ftok[frame] if ftw[frame] then ftw[frame]:Cancel(); ftw[frame]
= nil end local old = frame.Parent local startT, startP if old and old ~= home and old:IsA("\067\097\110\118\097\115\071\114\111\117\112") then startT,
startP = old.GroupTransparency, frame.Position end if old ~= home then frame.Parent = home if old and old:IsA("\067\097\110\118\097\115\071\114\111\117\112")
then old:Destroy() end end if not on and not frame.Visible then return end if not S.anim then frame.Position = UDim2.new() frame.Visible = on return end
local g = mk("\067\097\110\118\097\115\071\114\111\117\112", {Size = UDim2.fromScale(1, 1), GroupTransparency = startT or (on and 1 or 0)}, home) frame.Position
= startP or fromPos frame.Visible = true frame.Parent = g local d = dur / S.speed local posI = TweenInfo.new(d, on and Enum.EasingStyle.Quint or Enum.EasingStyle.Quad,
on and Enum.EasingDirection.Out or Enum.EasingDirection.In) local fadeI = TweenInfo.new(d * (on and 0.85 or 1), Enum.EasingStyle.Sine, on and Enum.EasingDirection.Out
or Enum.EasingDirection.In) task.spawn(function() RunService.RenderStepped:Wait() if on and not startT then task.wait(0.05 / S.speed) end if ftok[frame]
~= id then return end TweenService:Create(g, fadeI, {GroupTransparency = on and 0 or 1}):Play() local tr = TweenService:Create(frame, posI, {Position =
toPos}) ftw[frame] = tr tr:Play() task.wait(d + 0.04) if ftok[frame] ~= id then return end frame.Parent = home g:Destroy() frame.Position = UDim2.new()
frame.Visible = on end) end local pages = {} ISL.Y() local function Page(name) local p = mk("\070\114\097\109\101", {Size = UDim2.fromScale(1, 1), Visible
= false, ClipsDescendants = true}, area) pages[name] = p return p end task.wait() local home = Page("\072\111\109\101") local avHold, glow, hero, meta,
qLabel, cardRow, seeAll local vigCur, applyVig, shadeRefresh local cardScales = {} local cardBtns = {} local cardParts = {} ISL.Y() do avHold = mk("\070\114\097\109\101",
{AnchorPoint = Vector2.new(1, 1), Position = UDim2.new(1, -13, 1, -3), Size = UDim2.fromScale(0.43, 0.94), ZIndex = 1}, home) glow = mk("\070\114\097\109\101",
{AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.55), Size = UDim2.fromScale(0.9, 0.7), BackgroundTransparency = 0.9}, avHold) pill(glow)
local glowG = Instance.new("\085\073\071\114\097\100\105\101\110\116") glowG.Rotation = 90 glowG.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0,
0.6), NumberSequenceKeypoint.new(1, 1)}) glowG.Parent = glow local avBox = mk("\070\114\097\109\101", {Name = "\065\118\066\111\120", AnchorPoint = Vector2.new(1,
1), Position = UDim2.fromScale(1, 1), Size = UDim2.fromScale(1, 1), ZIndex = 2}, avHold) Instance.new("\085\073\065\115\112\101\099\116\082\097\116\105\111\067\111\110\115\116\114\097\105\110\116").Parent
= avBox local avBig = mk("\073\109\097\103\101\066\117\116\116\111\110", {Name = "\065\118", AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.fromScale(0.5,
1), Size = UDim2.fromScale(1, 1), ScaleType = Enum.ScaleType.Stretch, ZIndex = 2, AutoButtonColor = false, Image = "\114\098\120\116\104\117\109\098\058\047\047\116\121\112\101\061\065\118\097\116\097\114\066\117\115\116\038\105\100\061"
.. lp.UserId .. THUMB()}, avBox) rc(avBig, 28) avBig.MouseButton1Click:Connect(function() bump("\072\111\109\101") if playProfileSound then playProfileSound()
end end) local hit = mk("\084\101\120\116\066\117\116\116\111\110", {Name = "\072\105\116", Text = "", AnchorPoint = Vector2.new(0.5, 0.5), Position =
UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(0.7, 0.8), ZIndex = 4}, avHold) hit.MouseButton1Click:Connect(function() if playProfileSound then playProfileSound()
end end) table.insert(refreshers, function() glow.BackgroundColor3 = ACC[S.accent][2] or col("\116\101\120\116") end) ISL.Y() do local K = NumberSequenceKeypoint.new
local FULL, UP = UDim2.new(1, 0, 1, 70), UDim2.fromOffset(0, -70) local vAll = mk("\070\114\097\109\101", {Size = FULL, Position = UP, ZIndex = 3, BackgroundTransparency
= 1}, home) rc(vAll, 28) local edges = { {rot = 0, w = 1, reach = 0.5}, {rot = 180, w = 0.9, reach = 0.4}, {rot = 90, w = 0.7, reach = 0.4}, {rot = -90,
w = 1, reach = 0.5}, } local vFrames, vGrads = {vAll}, {} for i, e in ipairs(edges) do local f = mk("\070\114\097\109\101", {Size = FULL, Position = UP,
ZIndex = 3, BackgroundTransparency = 0}, home) local g = Instance.new("\085\073\071\114\097\100\105\101\110\116") g.Rotation = e.rot rc(f, 28) g.Parent
= f vFrames[#vFrames + 1] = f vGrads[i] = {g, e.w, e.reach} end vigCur = VIGK[S.vig] applyVig = function(k) vAll.BackgroundTransparency = 1 - k * 0.35
for _, e in ipairs(vGrads) do local w, reach = k * e[2], e[3] e[1].Transparency = NumberSequence.new({K(0, 1 - w), K(reach * 0.5, 1 - w * 0.35), K(reach,
1), K(1, 1)}) end end shadeRefresh = function() local c = (S.mode == "\100\097\114\107") and Color3.new(0, 0, 0) or Color3.fromRGB(150, 160, 190) if ACC[S.accent][2]
then c = c:Lerp(ACC[S.accent][2], 0.18) end for _, f in ipairs(vFrames) do f.BackgroundColor3 = c end if not S.anim then vigCur = VIGK[S.vig]; applyVig(vigCur)
end end applyVig(vigCur) table.insert(refreshers, shadeRefresh) end hero = mk("\070\114\097\109\101", {Position = UDim2.new(0, 30, 0.1, 0), Size = UDim2.new(0.6,
0, 0, 170), ZIndex = 5}, home) T(hero, "\067\079\078\084\082\079\076\032\067\069\078\084\069\082", 12, "\115\117\098", {Size = UDim2.new(1, 0, 0, 16),
Z = 5}) local title = T(hero, "\072\101\121\044\032" .. lp.DisplayName, 46, "\116\101\120\116", {Position = UDim2.fromOffset(0, 18), Size = UDim2.new(1,
0, 0, 56), Z = 5}) meta = T(hero, "", 14, "\115\117\098", {Font = FM, Position = UDim2.fromOffset(0, 80), Size = UDim2.new(1, 0, 0, 20), Z = 5}) local
detB = Btn(hero, "\068\101\116\097\105\108\115", false, UDim2.fromOffset(116, 48), UDim2.fromOffset(134, 116), function() bump("\072\111\109\101") openTab("\073\110\102\111")
end) detB.ZIndex = 6 ISL.Y() do local isMod = not isAdmin and role == "\109\111\100" local canChat, canBan = isAdmin or isMod, BUILD == "\111\119\110\101\114"
local heroLabel = isAdmin and "\065\100\109\105\110\115" or (isMod and "\077\111\100" or "\084\101\115\116\101\114") do local BW, HB, BY = 400, 206, 64
local PH = Color3.fromRGB(140, 140, 148) local SINE = Enum.EasingStyle.Sine local isOpen, tab, token, viewTok = false, "\109\115\103", 0, 0 local function
dl(t) return S.anim and t / S.speed or 0 end local OPEN_T, CLOSE_T = 0.38, 0.28 local dd = mk("\070\114\097\109\101", {Name = "\065\100\109\105\110\066\111\120",
Position = UDim2.new(0, 30, 0.1, 174), Size = UDim2.fromOffset(BW, 0), Visible = false, ClipsDescendants = true, ZIndex = 6}, home) th(dd, "\112\097\110\101\108");
rc(dd, 24); sk(dd, 0.8); glass(dd, 24) local content = mk("\067\097\110\118\097\115\071\114\111\117\112", {Size = UDim2.fromOffset(BW, HB), GroupTransparency
= 1, Visible = false, ZIndex = 7}, dd) local tabW = canBan and 88 or 112 local track = mk("\070\114\097\109\101", {Position = UDim2.fromOffset(14, 12),
Size = UDim2.fromOffset(canBan and 188 or 120, 36)}, content) th(track, "\112\097\110\101\108\050"); pill(track) local ind = mk("\070\114\097\109\101",
{Position = UDim2.fromOffset(4, 4), Size = UDim2.fromOffset(tabW, 28), BackgroundTransparency = 0, BackgroundColor3 = col("\098\116\110")}, track) pill(ind)
local tabMsg = mk("\084\101\120\116\066\117\116\116\111\110", {Text = canChat and "\077\101\115\115\097\103\101" or "\070\101\097\116\117\114\101\115",
Font = FB, TextSize = 13, Position = UDim2.fromOffset(4, 4), Size = UDim2.fromOffset(tabW, 28), ZIndex = 2}, track) local tabBan if canBan then tabBan
= mk("\084\101\120\116\066\117\116\116\111\110", {Text = "\066\108\097\099\107\108\105\115\116", Font = FB, TextSize = 13, Position = UDim2.fromOffset(96,
4), Size = UDim2.fromOffset(tabW, 28), ZIndex = 2}, track) end local who = string.upper(tostring(role == "\099\111\111\119\110\101\114" and "\111\119\110\101\114"
or role or "\097\100\109\105\110")) do local badge = mk("\070\114\097\109\101", {AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -14, 0, 17),
Size = UDim2.fromOffset(40 + #who * 8, 26), ZIndex = 2}, content) th(badge, "\112\097\110\101\108\050"); pill(badge); sk(badge, 0.9) T(badge, who, 11,
"\115\117\098", {Font = FB, align = Enum.TextXAlignment.Center, Position = UDim2.fromOffset(12, 0), Size = UDim2.new(1, -12, 1, 0), Z = 3}) local bdot
= mk("\070\114\097\109\101", {Position = UDim2.fromOffset(11, 9), Size = UDim2.fromOffset(8, 8), BackgroundTransparency = 0, BackgroundColor3 = GREEN,
ZIndex = 3}, badge) pill(bdot) TweenService:Create(bdot, TweenInfo.new(1.1, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {BackgroundTransparency
= 0.65}):Play() SR.adminBadge = badge end local topGl = mk("\070\114\097\109\101", {Size = UDim2.new(1, 0, 0, 90), BackgroundTransparency = 0, ZIndex =
0}, content) rc(topGl, 16) mk("\085\073\071\114\097\100\105\101\110\116", {Rotation = 90, Transparency = NumberSequence.new(0.82, 1)}, topGl) local hdLine
= mk("\070\114\097\109\101", {Position = UDim2.fromOffset(14, 54), Size = UDim2.new(1, -28, 0, 2), BackgroundTransparency = 0, ZIndex = 1}, content) pill(hdLine)
local hdG = mk("\085\073\071\114\097\100\105\101\110\116", {Offset = Vector2.new(-1, 0), Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0,
1), NumberSequenceKeypoint.new(0.5, 0.1), NumberSequenceKeypoint.new(1, 1)})}, hdLine) TweenService:Create(hdG, TweenInfo.new(2.6, Enum.EasingStyle.Sine,
Enum.EasingDirection.InOut, -1, true), {Offset = Vector2.new(1, 0)}):Play() table.insert(refreshers, function() local a = ACC[S.accent][2] or col("\116\101\120\116")
topGl.BackgroundColor3, hdLine.BackgroundColor3 = a, a end) SR.adminLine = hdLine local vsc = {} local msgBox local function tabColors() return (tab ==
"\109\115\103") and col("\098\116\110\116\101\120\116") or col("\115\117\098"), (tab == "\098\097\110") and col("\098\116\110\116\101\120\116") or col("\115\117\098")
end local function applyTabs() local a, b = tabColors() ind.BackgroundColor3 = col("\098\116\110") tabMsg.TextColor3 = a if tabBan then tabBan.TextColor3
= b end end for _, e in ipairs({{tabMsg, "\109\115\103"}, {tabBan, "\098\097\110"}}) do local b, nm = e[1], e[2] if b then b.MouseEnter:Connect(function()
if tab ~= nm then tw(b, 0.2, {TextColor3 = col("\116\101\120\116")}, SINE) end end) b.MouseLeave:Connect(function() if tab ~= nm then tw(b, 0.3, {TextColor3
= col("\115\117\098")}, SINE) end end) end end local mvG = mk("\067\097\110\118\097\115\071\114\111\117\112", {Position = UDim2.fromOffset(10, -4 + BY),
Size = UDim2.new(1, -20, 1, -BY - 4)}, content) pad(mvG, 4, 4, 4, 4) vsc.msg = Instance.new("\085\073\083\099\097\108\101"); vsc.msg.Parent = mvG if canChat
then msgBox = mk("\084\101\120\116\066\111\120", {Text = "", PlaceholderText = "\087\114\105\116\101\032\097\032\109\101\115\115\097\103\101\032\116\111\032\116\104\101\032\112\108\097\121\101\114\115\046\046\046",
PlaceholderColor3 = PH, ClearTextOnFocus = false, Font = FR, TextSize = 15, TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Top,
MultiLine = true, TextWrapped = true, ClipsDescendants = true, Position = UDim2.fromOffset(0, 0), Size = UDim2.new(1, 0, 1, -44), ZIndex = 2}, mvG) th(msgBox,
"\112\097\110\101\108\050"); th(msgBox, "\116\101\120\116"); rc(msgBox, 20); pad(msgBox, 16, 12, 16, 10) do local mst = sk(msgBox, 0.9) local msc = Instance.new("\085\073\083\099\097\108\101");
msc.Parent = msgBox msgBox.Focused:Connect(function() tw(mst, 0.25, {Transparency = 0.35}); tw(msc, 0.45, {Scale = 1.015}, Enum.EasingStyle.Back) end)
msgBox.FocusLost:Connect(function() tw(mst, 0.4, {Transparency = 0.9}); tw(msc, 0.4, {Scale = 1}, Enum.EasingStyle.Quint) end) end local hint = T(mvG,
"\048\032\047\032\049\052\048", 11, "\115\117\098", {Font = FR, align = Enum.TextXAlignment.Right, Position = UDim2.new(1, -74, 1, -64), Size = UDim2.fromOffset(60,
14), Z = 3}) msgBox:GetPropertyChangedSignal("\084\101\120\116"):Connect(function() if #msgBox.Text > 140 then msgBox.Text = msgBox.Text:sub(1, 140) end
hint.Text = #msgBox.Text .. "\032\047\032\049\052\048" local n = #msgBox.Text local cc = (n >= 140 and Color3.fromRGB(255, 120, 110)) or (n >= 120 and
Color3.fromRGB(255, 190, 90)) or col("\115\117\098") tw(hint, 0.25, {TextColor3 = cc}, Enum.EasingStyle.Sine) local sb = SR.adminSend if sb and not SR.adminSent
then tw(sb, 0.2, {BackgroundTransparency = n > 0 and 0 or 0.6, TextTransparency = n > 0 and 0 or 0.5}, Enum.EasingStyle.Sine) end end) local lastSend =
0 local function send() local t = msgBox.Text:gsub("\037\115\043", "\032"):match("\094\037\115\042\040\046\045\041\037\115\042\036") if #t < 1 then notify("\087\114\105\116\101\032\097\032\109\101\115\115\097\103\101\032\102\105\114\115\116")
return end if os.clock() - lastSend < 1.5 and lastSend > 0 then notify("\087\097\105\116\032\097\032\109\111\109\101\110\116") return end lastSend = os.clock()
task.spawn(function() local localOnly = LVNET.url == "" local dur = LVNET.times[S.popTime] local ok, key, why = localOnly, "\108\111\099\097\108\045" ..
os.clock(), nil if not localOnly and LVNET.sendChat then ok, key, why = LVNET.sendChat(t, dur) end if ok then msgBox.Text = "" if LVNET.popup then LVNET.popup({name
= lp.Name, id = lp.UserId, text = t, role = role, owner = lp.Name:lower() == OWNER:lower(), dur = dur, key = key}) end if LVNET.track then LVNET.track(key,
dur) end notify(localOnly and "\083\104\111\119\110\032\111\110\032\121\111\117\114\032\115\099\114\101\101\110\032\045\032\112\117\116\032\121\111\117\114\032\070\105\114\101\098\097\115\101\032\108\105\110\107\032\105\110\032\076\086\078\069\084\046\117\114\108\032\115\111\032\101\118\101\114\121\111\110\101\032\115\101\101\115\032\105\116"
or "\083\101\110\116\032\116\111\032\101\118\101\114\121\111\110\101") local sb = SR.adminSend if sb then SR.adminSent = true sb.Text = "\083\101\110\116\033"
tw(sb, 0.15, {BackgroundColor3 = GREEN, TextColor3 = Color3.fromRGB(10, 30, 16), BackgroundTransparency = 0, TextTransparency = 0}, Enum.EasingStyle.Sine)
local c = (sb.AbsolutePosition - home.AbsolutePosition + sb.AbsoluteSize / 2) / K for i = 1, 10 do local a = i / 10 * math.pi * 2 local d = mk("\070\114\097\109\101",
{AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(c.X, c.Y), Size = UDim2.fromOffset(5, 5), BackgroundTransparency = 0, BackgroundColor3
= GREEN, ZIndex = 30}, home) pill(d) tw(d, 0.65, {Position = UDim2.fromOffset(c.X + math.cos(a) * 48, c.Y + math.sin(a) * 34), BackgroundTransparency =
1, Size = UDim2.fromOffset(2, 2)}, Enum.EasingStyle.Quint) task.delay(dl(0.75), function() d:Destroy() end) end task.delay(1.2, function() SR.adminSent
= false sb.Text = "\083\101\110\100" local empty = #msgBox.Text == 0 tw(sb, 0.3, {BackgroundColor3 = col("\098\116\110"), TextColor3 = col("\098\116\110\116\101\120\116"),
BackgroundTransparency = empty and 0.6 or 0, TextTransparency = empty and 0.5 or 0}, Enum.EasingStyle.Sine) end) end else notify(why or "\067\111\117\108\100\032\110\111\116\032\114\101\097\099\104\032\116\104\101\032\098\111\097\114\100")
end end) end do local CW = 30 local seg = mk("\070\114\097\109\101", {Position = UDim2.new(0, 0, 1, -36), Size = UDim2.fromOffset(CW * #LVNET.times + 4,
36), ZIndex = 2}, mvG) th(seg, "\112\097\110\101\108\050"); pill(seg); sk(seg, 0.9) local mark = mk("\070\114\097\109\101", {Position = UDim2.fromOffset(2
+ (S.popTime - 1) * CW, 4), Size = UDim2.fromOffset(CW, 28), ZIndex = 2}, seg) th(mark, "\098\116\110"); pill(mark) local opts = {} local function show()
tw(mark, 0.35, {Position = UDim2.fromOffset(2 + (S.popTime - 1) * CW, 4)}, Enum.EasingStyle.Quint) for i, b in ipairs(opts) do tw(b, 0.25, {TextColor3
= i == S.popTime and col("\098\116\110\116\101\120\116") or col("\115\117\098")}) end end for i, secs in ipairs(LVNET.times) do local b = mk("\084\101\120\116\066\117\116\116\111\110",
{Text = secs .. "\115", Font = FB, TextSize = 11, Position = UDim2.fromOffset(2 + (i - 1) * CW, 4), Size = UDim2.fromOffset(CW, 28), ZIndex = 3}, seg)
opts[i] = b b.MouseButton1Click:Connect(function() S.popTime = i; show(); saveAll() end) end table.insert(refreshers, show) show() end do local busy =
false local del = Btn(mvG, "\068\101\108\101\116\101", false, UDim2.fromOffset(60, 36), UDim2.new(1, -138, 1, -36), function() if busy or not LVNET.deleteLast
then return end busy = true task.spawn(function() local _, why = LVNET.deleteLast() notify(why) busy = false end) end) del.TextSize, del.ZIndex = 12, 2
end local sendB = Btn(mvG, "\083\101\110\100", true, UDim2.fromOffset(72, 36), UDim2.new(1, -72, 1, -36), send) sendB.ZIndex = 2 SR.adminSend = sendB sendB.BackgroundTransparency,
sendB.TextTransparency = 0.6, 0.5 else local sc = mk("\083\099\114\111\108\108\105\110\103\070\114\097\109\101", {Size = UDim2.fromScale(1, 1), CanvasSize
= UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y, ScrollBarThickness = 3, ScrollBarImageTransparency = 0.5, ZIndex = 2}, mvG) list(sc, 6) for
n, f in ipairs({ {"\081\117\105\099\107\032\097\099\116\105\111\110\115", "\079\110\101\045\116\097\112\032\099\097\114\100\115\032\097\108\111\110\103\032\116\104\101\032\098\111\116\116\111\109\032\111\102\032\072\111\109\101"},
{"\076\105\098\114\097\114\121", "\072\101\097\108\044\032\115\101\116\032\083\112\101\101\100\044\032\071\111\032\116\111\032\111\114\032\066\114\105\110\103\032\097\032\112\108\097\121\101\114\044\032\084\080\032\116\111\111\108"},
{"\083\101\097\114\099\104", "\084\104\101\032\109\097\103\110\105\102\105\101\114\032\102\105\110\100\115\032\097\110\121\032\112\097\103\101\032\111\114\032\098\117\116\116\111\110"},
{"\077\097\107\101\032\105\116\032\121\111\117\114\115", "\083\101\116\116\105\110\103\115\058\032\099\111\108\111\117\114\115\044\032\103\108\097\115\115\044\032\114\111\117\110\100\110\101\115\115\044\032\097\110\105\109\097\116\105\111\110\032\115\112\101\101\100"},
{"\080\114\111\102\105\108\101\032\115\111\117\110\100", "\067\108\105\099\107\032\121\111\117\114\032\112\105\099\116\117\114\101\032\097\116\032\116\104\101\032\116\111\112\032\114\105\103\104\116\032\097\110\100\032\112\097\115\116\101\032\097\032\115\111\117\110\100\032\073\068"},
{"\065\110\110\111\117\110\099\101\109\101\110\116\115", "\077\101\115\115\097\103\101\115\032\102\114\111\109\032\116\104\101\032\116\101\097\109\032\112\111\112\032\117\112\032\111\110\032\121\111\117\114\032\115\099\114\101\101\110"},
{"\087\105\110\100\111\119", "\070\050\032\104\105\100\101\115\032\105\116\044\032\100\114\097\103\032\116\104\101\032\099\111\114\110\101\114\032\116\111\032\114\101\115\105\122\101"},
{"\070\111\117\110\100\032\097\032\098\117\103\063", "\083\101\110\100\032\105\116\032\105\110\032\083\101\116\116\105\110\103\115\032\062\032\066\117\103\115"},
}) do local row = mk("\070\114\097\109\101", {Size = UDim2.new(1, -6, 0, 40), LayoutOrder = n, ZIndex = 3}, sc) th(row, "\112\097\110\101\108\050"); rc(row,
14) T(row, f[1], 13, "\116\101\120\116", {Position = UDim2.fromOffset(14, 4), Size = UDim2.new(1, -20, 0, 16), Z = 4}) T(row, f[2], 11, "\115\117\098",
{Font = FM, Position = UDim2.fromOffset(14, 21), Size = UDim2.new(1, -20, 0, 14), Z = 4}) end end local bvG, refresh if canBan then bvG = mk("\067\097\110\118\097\115\071\114\111\117\112",
{Position = UDim2.fromOffset(10, -4 + BY), Size = UDim2.new(1, -20, 1, -BY - 4), Visible = false, GroupTransparency = 1}, content) pad(bvG, 4, 4, 4, 4)
vsc.ban = Instance.new("\085\073\083\099\097\108\101"); vsc.ban.Parent = bvG local function field(ph, pos, size, left) local b = mk("\084\101\120\116\066\111\120",
{Text = "", PlaceholderText = ph, PlaceholderColor3 = PH, ClearTextOnFocus = false, Font = FM, TextSize = 13, TextXAlignment = Enum.TextXAlignment.Left,
ClipsDescendants = true, Position = pos, Size = size, ZIndex = 2}, bvG) th(b, "\112\097\110\101\108\050"); th(b, "\116\101\120\116"); rc(b, 12); pad(b,
left, 0, 10, 0) local st = sk(b, 0.82) b.Focused:Connect(function() tw(st, 0.25, {Transparency = 0.25}) end) b.FocusLost:Connect(function() tw(st, 0.35,
{Transparency = 0.82}) end) return b end local nameBox = field("\085\115\101\114\110\097\109\101", UDim2.fromOffset(0, 0), UDim2.new(0.42, -4, 0, 40),
12) local reasonBox = field("\082\101\097\115\111\110", UDim2.new(0.42, 2, 0, 0), UDim2.new(0.34, -4, 0, 40), 12) local faceBg = mk("\070\114\097\109\101",
{Position = UDim2.fromOffset(6, 6), Size = UDim2.fromOffset(28, 28), BackgroundTransparency = 0.88, BackgroundColor3 = Color3.new(1, 1, 1), ZIndex = 3,
Visible = false}, bvG) pill(faceBg) local namePad = nameBox:FindFirstChildOfClass("\085\073\080\097\100\100\105\110\103") local face = mk("\073\109\097\103\101\076\097\098\101\108",
{Size = UDim2.fromScale(1, 1), ZIndex = 5}, faceBg) pill(face) local faceTok = 0 nameBox:GetPropertyChangedSignal("\084\101\120\116"):Connect(function()
faceTok = faceTok + 1 local mine, name = faceTok, nameBox.Text:match("\094\037\115\042\040\046\045\041\037\115\042\036") faceBg.Visible = false if namePad
then namePad.PaddingLeft = UDim.new(0, 12) end if #name < 3 then return end task.delay(0.5, function() if mine ~= faceTok then return end local ok, id
= pcall(function() return Players:GetUserIdFromNameAsync(name) end) if ok and mine == faceTok then face.Image = "\114\098\120\116\104\117\109\098\058\047\047\116\121\112\101\061\065\118\097\116\097\114\072\101\097\100\083\104\111\116\038\105\100\061"
.. id .. "\038\119\061\049\048\048\038\104\061\049\048\048" faceBg.Visible = true if namePad then namePad.PaddingLeft = UDim.new(0, 40) end end end) end)
local banGo = mk("\084\101\120\116\066\117\116\116\111\110", {Text = "\066\108\097\099\107\108\105\115\116", Font = FB, TextSize = 14, TextColor3 = Color3.fromRGB(10,
10, 12), BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = 0, Position = UDim2.new(0.76, 4, 0, 0), Size = UDim2.new(0.24, -4, 0, 40), ZIndex
= 2}, bvG) rc(banGo, 12); fx(banGo, 1.04) mk("\085\073\071\114\097\100\105\101\110\116", {Rotation = 90, Color = ColorSequence.new(Color3.new(1, 1, 1),
Color3.fromRGB(196, 196, 202))}, banGo) mk("\085\073\083\116\114\111\107\101", {Thickness = 1, Color = Color3.new(1, 1, 1), Transparency = 0.45, ApplyStrokeMode
= Enum.ApplyStrokeMode.Border}, banGo) local box = mk("\070\114\097\109\101", {Position = UDim2.fromOffset(0, 48), Size = UDim2.new(1, 0, 1, -48), ZIndex
= 2}, bvG) th(box, "\112\097\110\101\108\050"); rc(box, 14); sk(box, 0.86) local lh = T(box, "\066\076\065\067\075\076\073\083\084\069\068\032\080\076\065\089\069\082\083",
10, "\115\117\098", {Position = UDim2.fromOffset(12, 7), Size = UDim2.new(1, -60, 0, 12), Z = 3}) local count = mk("\084\101\120\116\076\097\098\101\108",
{Text = "\048", Font = FB, TextSize = 10, AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -8, 0, 5), Size = UDim2.fromOffset(30, 16), BackgroundTransparency
= 0.82, BackgroundColor3 = Color3.new(1, 1, 1), TextColor3 = Color3.new(1, 1, 1), ZIndex = 3}, box) pill(count) local scroll = mk("\083\099\114\111\108\108\105\110\103\070\114\097\109\101",
{Position = UDim2.fromOffset(8, 24), Size = UDim2.new(1, -16, 1, -28), CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y, ScrollBarThickness
= 3, ScrollBarImageTransparency = 0.5, ZIndex = 2}, box) list(scroll, 6) do local big = false local more = mk("\084\101\120\116\066\117\116\116\111\110",
{Text = "\086\105\101\119\032\097\108\108", Font = FB, TextSize = 10, AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -44, 0, 4), Size = UDim2.fromOffset(58,
18), BackgroundTransparency = 0.82, BackgroundColor3 = Color3.new(1, 1, 1), TextColor3 = Color3.new(1, 1, 1), ZIndex = 4}, box) pill(more) local oldT local
function set(v) if v == big then return end big = v more.Text = v and "\067\108\111\115\101" or "\086\105\101\119\032\097\108\108" if v then oldT = box.BackgroundTransparency
box.Parent, box.ZIndex, box.Active = win, 200, true box.Position, box.Size = UDim2.fromOffset(16, 80), UDim2.new(1, -32, 1, -96) box.BackgroundTransparency
= 0.04 else box.Parent, box.ZIndex, box.Active = bvG, 2, false box.Position, box.Size = UDim2.fromOffset(0, 48), UDim2.new(1, 0, 1, -48) box.BackgroundTransparency
= oldT end end more.MouseButton1Click:Connect(function() set(not big) end) bvG:GetPropertyChangedSignal("\086\105\115\105\098\108\101"):Connect(function()
if not bvG.Visible then set(false) end end) dd:GetPropertyChangedSignal("\086\105\115\105\098\108\101"):Connect(function() if not dd.Visible then set(false)
end end) end local function message(t) for _, c in ipairs(scroll:GetChildren()) do if c:IsA("\071\117\105\079\098\106\101\099\116") then c:Destroy() end
end T(scroll, t, 11, "\115\117\098", {Font = FM, wrap = true, align = Enum.TextXAlignment.Center, Size = UDim2.new(1, -6, 0, 36), Z = 3}) end local names
= {} refresh = function() local offline = LVNET.url == "" if offline and next(LVNET.blacklist) == nil then count.Visible = false message("No one is blacklisted.\nNo online board linked: this only affects your copy.")
return end local ok, res = true, {} if offline then for id, why in pairs(LVNET.blacklist) do res[#res + 1] = {id = id, name = names[id] or (type(id) ==
"\115\116\114\105\110\103" and id or "\073\068\032" .. tostring(id)), by = "\115\099\114\105\112\116", reason = type(why) == "\115\116\114\105\110\103"
and why or ""} end else ok, res = LVNET.call("\071\069\084", "\047\108\118\098\097\110\115\046\106\115\111\110") end if not ok then message("\067\111\117\108\100\032\110\111\116\032\114\101\097\099\104\032\116\104\101\032\098\111\097\114\100")
return end for _, c in ipairs(scroll:GetChildren()) do if c:IsA("\071\117\105\079\098\106\101\099\116") then c:Destroy() end end local rows = {} if type(res)
== "\116\097\098\108\101" then for _, v in pairs(res) do if type(v) == "\116\097\098\108\101" and v.id then rows[#rows + 1] = v end end end table.sort(rows,
function(a, b) return (a.time or 0) > (b.time or 0) end) count.Text, count.Visible = tostring(#rows), true if #rows == 0 then message("\078\111\032\111\110\101\032\105\115\032\098\108\097\099\107\108\105\115\116\101\100\046")
end for n, v in ipairs(rows) do local row = mk("\070\114\097\109\101", {Size = UDim2.new(1, -6, 0, 46), LayoutOrder = n, ZIndex = 3}, scroll) do local
rsc = Instance.new("\085\073\083\099\097\108\101"); rsc.Scale = 0.8; rsc.Parent = row task.delay(dl(math.min(n, 8) * 0.04), function() if rsc.Parent then
tw(rsc, 0.5, {Scale = 1}, Enum.EasingStyle.Back) end end) end th(row, "\112\097\110\101\108\050"); rc(row, 14); glassLite(row) local av = mk("\073\109\097\103\101\076\097\098\101\108",
{Position = UDim2.fromOffset(8, 7), Size = UDim2.fromOffset(32, 32), BackgroundTransparency = 0.6, BackgroundColor3 = Color3.new(1, 1, 1), ZIndex = 4,
Image = "\114\098\120\116\104\117\109\098\058\047\047\116\121\112\101\061\065\118\097\116\097\114\072\101\097\100\083\104\111\116\038\105\100\061" .. tostring(tonumber(v.id)
or 1) .. "\038\119\061\049\048\048\038\104\061\049\048\048"}, row) pill(av) T(row, tostring(v.name), 13, "\116\101\120\116", {Position = UDim2.fromOffset(48,
6), Size = UDim2.new(1, -128, 0, 16), Z = 4}).TextTruncate = Enum.TextTruncate.AtEnd local sub = "\098\121\032" .. tostring(v.by or "\063") if type(v.reason)
== "\115\116\114\105\110\103" and v.reason ~= "" then sub = sub .. "\032\032\045\032\032" .. v.reason end T(row, sub, 11, "\115\117\098", {Font = FM, Position
= UDim2.fromOffset(48, 25), Size = UDim2.new(1, -128, 0, 14), Z = 4}).TextTruncate = Enum.TextTruncate.AtEnd local un = Btn(row, "\082\101\109\111\118\101",
false, UDim2.fromOffset(64, 28), UDim2.new(1, -72, 0, 9), function() task.spawn(function() local done if offline then LVNET.blacklist[v.id] = nil done
= true else done = LVNET.call("\068\069\076\069\084\069", "\047\108\118\098\097\110\115\047" .. v.id .. "\046\106\115\111\110") end if done then notify(tostring(v.name)
.. (offline and "\032\114\101\109\111\118\101\100\032\102\111\114\032\116\104\105\115\032\115\101\115\115\105\111\110" or "\032\105\115\032\111\102\102\032\116\104\101\032\098\108\097\099\107\108\105\115\116"))
local rsc = row:FindFirstChildOfClass("\085\073\083\099\097\108\101") if rsc then tw(rsc, 0.3, {Scale = 0}, Enum.EasingStyle.Back, Enum.EasingDirection.In)
end task.wait(dl(0.3)) refresh() else notify("\067\111\117\108\100\032\110\111\116\032\114\101\097\099\104\032\116\104\101\032\098\111\097\114\100") end
end) end) un.TextSize = 12; un.ZIndex = 4 end end local busy = false local function doBan() local name = nameBox.Text:match("\094\037\115\042\040\046\045\041\037\115\042\036")
if name == "" then notify("\084\121\112\101\032\097\032\117\115\101\114\110\097\109\101") return end if busy then return end busy = true task.spawn(function()
local okId, id = pcall(function() return Players:GetUserIdFromNameAsync(name) end) if not okId or type(id) ~= "\110\117\109\098\101\114" then notify("\078\111\032\082\111\098\108\111\120\032\117\115\101\114\032\099\097\108\108\101\100\032"
.. name); busy = false return end local okN, real = pcall(function() return Players:GetNameFromUserIdAsync(id) end) real = okN and real or name if real:lower()
== OWNER:lower() or id == lp.UserId then notify("\089\111\117\032\099\097\110\039\116\032\098\108\097\099\107\108\105\115\116\032\121\111\117\114\115\101\108\102\032\111\114\032\116\104\101\032\111\119\110\101\114");
busy = false return end local why = reasonBox.Text:sub(1, 80) local ok, localOnly if LVNET.url == "" then ok, localOnly = true, true LVNET.blacklist[id]
= why ~= "" and why or true names[id] = real pcall(function() setclipboard(("[%d] = \"%s\",  -- %s"):format(id, why:gsub("\034", "\039"), real)) end) else
ok = LVNET.call("\080\085\084", "\047\108\118\098\097\110\115\047" .. id .. "\046\106\115\111\110", {id = id, name = real, by = lp.Name, reason = why,
time = os.time()}) end if ok then notify(localOnly and (real .. "\032\098\108\097\099\107\108\105\115\116\101\100\032\045\032\116\104\101\032\066\076\065\067\075\076\073\083\084\032\108\105\110\101\032\105\115\032\099\111\112\105\101\100\044\032\112\097\115\116\101\032\105\116\032\105\110\116\111\032\076\086\078\069\084\046\098\108\097\099\107\108\105\115\116\032\040\111\114\032\097\100\100\032\121\111\117\114\032\070\105\114\101\098\097\115\101\032\108\105\110\107\041\032\116\111\032\098\108\111\099\107\032\116\104\101\109\032\101\118\101\114\121\119\104\101\114\101")
or (real .. "\032\105\115\032\098\108\097\099\107\108\105\115\116\101\100")) banGo.Text = "\065\100\100\101\100" tw(banGo, 0.15, {BackgroundColor3 = GREEN},
Enum.EasingStyle.Sine) task.delay(dl(1), function() banGo.Text = "\066\108\097\099\107\108\105\115\116"; tw(banGo, 0.4, {BackgroundColor3 = Color3.new(1,
1, 1)}, Enum.EasingStyle.Sine) end) nameBox.Text = ""; reasonBox.Text = "" refresh() else notify("\067\111\117\108\100\032\110\111\116\032\114\101\097\099\104\032\116\104\101\032\098\111\097\114\100")
end busy = false end) end banGo.MouseButton1Click:Connect(doBan) nameBox.FocusLost:Connect(function(enter) if enter then doBan() end end) end local views
= {msg = mvG, ban = bvG} local function showView(name, instant) viewTok = viewTok + 1 local my = viewTok for n, g in pairs(views) do if n == name then
g.Visible = true if instant then TweenService:Create(g, TweenInfo.new(0), {GroupTransparency = 0, Position = UDim2.fromOffset(10, -4 + BY)}):Play() else
g.Position = UDim2.fromOffset(10, -4 + BY + 8) task.delay(dl(0.05), function() if viewTok ~= my then return end tw(g, 0.22, {GroupTransparency = 0, Position
= UDim2.fromOffset(10, -4 + BY)}) end) end else if instant then TweenService:Create(g, TweenInfo.new(0), {GroupTransparency = 1}):Play() g.Visible = false
else tw(g, 0.1, {GroupTransparency = 1}, SINE) task.delay(dl(0.11), function() if viewTok == my then g.Visible = false end end) end end end end local function
setTab(name, instant) if name == "\098\097\110" and not canBan then name = "\109\115\103" end if name == tab and not instant then return end tab = name
local a, b = tabColors() local x = (name == "\098\097\110") and 96 or 4 if instant then TweenService:Create(ind, TweenInfo.new(0), {Position = UDim2.fromOffset(x,
4), Size = UDim2.fromOffset(tabW, 28)}):Play() if vsc[name] then vsc[name].Scale = 1 end applyTabs() else local from = ind.Position.X.Offset tw(ind, 0.11,
{Position = UDim2.fromOffset(math.min(from, x), 4), Size = UDim2.fromOffset(tabW + 92, 28)}, Enum.EasingStyle.Quad) task.delay(dl(0.1), function() if tab
== name then tw(ind, 0.26, {Position = UDim2.fromOffset(x, 4), Size = UDim2.fromOffset(tabW, 28)}, Enum.EasingStyle.Quint) end end) tw(tabMsg, 0.3, {TextColor3
= a}, SINE) if tabBan then tw(tabBan, 0.3, {TextColor3 = b}, SINE) end end showView(name, instant) if not instant and vsc[name] then vsc[name].Scale =
0.97 tw(vsc[name], 0.26, {Scale = 1}, Enum.EasingStyle.Quint) end if name == "\098\097\110" and refresh then task.spawn(refresh) end end local adminBtn
local GAP, PADL = 12, 6 local rowHome local wing, wingGeo, curW = nil, {fill = {}, sf = {}, su = {}}, BW local smallNames = {} local rowList local function
cardsSorted() local t = {} for i, c in ipairs(cardBtns) do t[i] = c end if #t == 0 then for _, c in ipairs(cardRow:GetChildren()) do if c:IsA("\084\101\120\116\066\117\116\116\111\110")
then t[#t + 1] = c end end table.sort(t, function(x, y) return x.LayoutOrder < y.LayoutOrder end) end return t end local function layout() local H = home.AbsoluteSize.Y
/ ws.Scale if H < 100 then H = WH - 70 end local bx, by = 30, math.floor(H * 0.1 + 176) return math.clamp(H - 200 - by, 150, 260), bx, by end local function
cardTween(c, x, y, w, h, t, dir) TweenService:Create(c, TweenInfo.new(dl(t or OPEN_T), Enum.EasingStyle.Quint, dir or Enum.EasingDirection.Out), {Position
= UDim2.fromOffset(x + c.AnchorPoint.X * w, y + c.AnchorPoint.Y * h), Size = UDim2.fromOffset(w, h)}):Play() end local moveTok = 0 local function settle(c,
x, y, w, h) c.Size = UDim2.fromOffset(w, h) c.Position = UDim2.fromOffset(x + c.AnchorPoint.X * w, y + c.AnchorPoint.Y * h) end local function moveCards(open,
cards, listL, bx, by) moveTok = moveTok + 1 local myMove = moveTok local targets, report, boxH = {}, "", nil local D = open and OPEN_T or CLOSE_T if open
then local measured = cards[1].AbsoluteSize.X / ws.Scale if not rowHome or (listL and listL.Parent == cardRow) then local rowW, rowH = cardRow.AbsoluteSize.X
/ ws.Scale, cardRow.AbsoluteSize.Y / ws.Scale local cw = math.floor((rowW - 16 - 5 * GAP) / 6) rowHome = {} for i = 1, #cards do rowHome[i] = {x = (i -
1) * (cw + GAP), y = 0, w = cw, h = rowH - 16} end if listL and listL.Parent == cardRow then for i, c in ipairs(cards) do settle(c, rowHome[i].x, rowHome[i].y,
rowHome[i].w, rowHome[i].h) end listL.Parent = nil end end local pd = cardRow:FindFirstChildOfClass("\085\073\080\097\100\100\105\110\103") local pl, pt
= pd and pd.PaddingLeft.Offset or 0, pd and pd.PaddingTop.Offset or 0 local ox = (cardRow.AbsolutePosition.X - home.AbsolutePosition.X) / ws.Scale + pl
local oy = (cardRow.AbsolutePosition.Y - home.AbsolutePosition.Y) / ws.Scale + pt local w, h = rowHome[1].w, rowHome[1].h local sw = w local base = rowHome[1].x
local x3 = rowHome[3].x local right3 = rowHome[3].x + rowHome[3].w local rightEdge = ox + right3 local wingW = math.clamp(math.floor(w * 0.46), 56, math.max(56,
w - 48)) local boxW = (rightEdge - wingW - GAP) - bx if boxW < 300 then wingW = 56 boxW = (rightEdge - wingW - GAP) - bx end local useWing = boxW >= 300
and rowHome[4] ~= nil curW = useWing and boxW or BW local half = math.floor(h * 0.72) local low = rowHome[1].y + (h - half) targets = { {cards[1], rowHome[1].x,
low, w, half}, {cards[2], rowHome[2].x, low, w, half}, {cards[3], rowHome[3].x, low, w, half}, } for i = 1, 3 do if cardParts[i] then cardParts[i].setCompact(true)
end end if qLabel then tw(qLabel, 0.12, {TextTransparency = 1}, Enum.EasingStyle.Sine) task.delay(dl(0.13), function() if myMove == moveTok then qLabel.Visible
= false end end) end boxH = (oy + low - GAP) - by local sc3 = cardScales[3] if sc3 then sc3.Scale = 1; sc3.Parent = nil end local G = wingGeo G.on = false
if useWing then G.on = true G.card3 = cards[3] local c3 = cards[3] if not G.grp then G.band = function(m) return col("\112\097\110\101\108\050"):Lerp(col("\115\116\114\111\107\101"),
m) end G.grp = mk("\067\097\110\118\097\115\071\114\111\117\112", {ZIndex = 4, Visible = false, GroupTransparency = 1}, home) for _, nm in ipairs({"\098\111\100\121",
"\119\105\110\103"}) do local sf = mk("\070\114\097\109\101", {ZIndex = 1}, G.grp) rc(sf, 18) local u = Instance.new("\085\073\083\116\114\111\107\101")
u.ApplyStrokeMode = Enum.ApplyStrokeMode.Border u.Thickness = math.max(2, RQ[S.res].line * 2) u.Transparency = 0 u.Color = G.band(0.2) u.Parent = sf G.sf[nm],
G.su[nm] = sf, u local f = mk("\070\114\097\109\101", {ZIndex = 2, BackgroundTransparency = 0, BackgroundColor3 = col("\112\097\110\101\108\050")}, G.grp)
rc(f, 18) G.fill[nm] = f end G.th = math.max(2, RQ[S.res].line * 2) G.fgO = mk("\067\097\110\118\097\115\071\114\111\117\112", {ZIndex = 3, Visible = false,
GroupTransparency = 1}, G.grp) G.fgF = mk("\067\097\110\118\097\115\071\114\111\117\112", {ZIndex = 2, Visible = false, GroupTransparency = 1}, G.grp)
G.frF = {} G.cvW = mk("\070\114\097\109\101", {BackgroundColor3 = col("\112\097\110\101\108\050"), BackgroundTransparency = 0, BorderSizePixel = 0, ZIndex
= 1}, G.fgF) G.cvB = mk("\070\114\097\109\101", {BackgroundColor3 = col("\112\097\110\101\108\050"), BackgroundTransparency = 0, BorderSizePixel = 0, ZIndex
= 1}, G.fgF) G.ring = function(parent, solid) local f = mk("\070\114\097\109\101", {}, parent) pill(f) local u = Instance.new("\085\073\083\116\114\111\107\101")
u.ApplyStrokeMode = Enum.ApplyStrokeMode.Border u.Thickness = solid and 2 or G.th if solid then u.Color = col("\112\097\110\101\108\050"); u.Transparency
= 0 else u.Transparency = 0; u.Color = G.band(0.2) end u.Parent = f return {f = f, u = u} end G.fro = G.ring(G.fgO, false) G.su.fillet = G.fro.u G.setFillet
= function(F, px, py) local Sq = F + 1 for _, cg in ipairs({G.fgO, G.fgF}) do cg.Position = UDim2.fromOffset(px, py); cg.Size = UDim2.fromOffset(Sq, Sq)
end G.cvW.Position, G.cvW.Size = UDim2.fromOffset(F - G.th, 0), UDim2.fromOffset(G.th + 1, Sq) G.cvB.Position, G.cvB.Size = UDim2.fromOffset(0, F - G.th),
UDim2.fromOffset(Sq, G.th + 1) local n = math.ceil(0.21 * F + 1) + 1 for k = 1, math.max(n, #G.frF) do local fr = G.frF[k] if k <= n then if not fr then
fr = G.ring(G.fgF, true); G.frF[k] = fr end local R = F + 2 * (k - 1) fr.f.Visible = true fr.f.Position, fr.f.Size = UDim2.fromOffset(-R, -R), UDim2.fromOffset(2
* R, 2 * R) elseif fr then fr.f.Visible = false end end local R = math.max(1, F - G.th) G.fro.f.Position, G.fro.f.Size = UDim2.fromOffset(-R, -R), UDim2.fromOffset(2
* R, 2 * R) end G.gt = function() return 1 - (1 - PT[S.glass] * 0.6) * 0.78 end G.pulse = function() for _, u in pairs(G.su) do tw(u, 0.3, {Color = G.band(0.7)},
Enum.EasingStyle.Sine) task.delay(dl(0.35), function() if not G.hov then tw(u, 0.8, {Color = G.band(0.2)}, Enum.EasingStyle.Sine) end end) end end G.hover
= function(on) G.hov = on for _, u in pairs(G.su) do tw(u, on and 0.22 or 0.35, {Color = G.band(on and 0.8 or 0.2)}, Enum.EasingStyle.Sine) end end table.insert(refreshers,
function() for _, f in pairs(G.fill) do f.BackgroundColor3 = col("\112\097\110\101\108\050") end for _, u in pairs(G.su) do u.Color = G.band(G.hov and
0.8 or 0.2) end G.cvW.BackgroundColor3, G.cvB.BackgroundColor3 = col("\112\097\110\101\108\050"), col("\112\097\110\101\108\050") for _, r in ipairs(G.frF)
do r.u.Color = col("\112\097\110\101\108\050") end if G.grp.Visible then G.grp.GroupTransparency = G.gt() end if G.on and G.card3 then G.card3.BackgroundTransparency
= 1 task.delay(0.45, function() if G.on and G.card3 then G.card3.BackgroundTransparency = 1 end end) end end) end if not wing then wing = mk("\084\101\120\116\066\117\116\116\111\110",
{Text = "", ZIndex = 7, Visible = false}, home) wing.MouseEnter:Connect(function() if G.on then G.hover(true) end end) wing.MouseLeave:Connect(function()
if G.on then G.hover(false) end end) wing.MouseButton1Click:Connect(function() pcall(run, "\083\112\097\119\110", "\072\111\109\101") end) end if c3 and
not G.fxHooked then G.fxHooked = true c3.ChildAdded:Connect(function(ch) if G.on and ch.Name == "\072\111\118\101\114\070\088" then ch.Visible = false
end end) for _, ch in ipairs(c3:GetChildren()) do if ch:IsA("\070\114\097\109\101") and ch.Name ~= "\072\111\118\101\114\070\088" and ch.BackgroundTransparency
== 0 and ch:FindFirstChildOfClass("\085\073\071\114\097\100\105\101\110\116") then G.sweep = ch end end end if c3 then for _, ch in ipairs(c3:GetChildren())
do if ch.Name == "\072\111\118\101\114\070\088" then ch.Visible = false end end if G.sweep then G.sweep.Visible = false end end if c3 and not G.hooked
then G.hooked = true c3.MouseEnter:Connect(function() if G.on then G.hover(true) end end) c3.MouseLeave:Connect(function() if G.on then G.hover(false)
end end) end local PAD = 4 local wx = bx + boxW + GAP local bodyX, bodyY = ox + x3, oy + low local bodyW = right3 - x3 local r = math.ceil(18 * RAD[S.round])
local tuck = 2 * r + 4 local bottom = bodyY + half local left = math.min(bodyX, wx) local gx, gy = left - PAD, oy - PAD G.grp.Position = UDim2.fromOffset(gx,
gy) G.grp.Size = UDim2.fromOffset((ox + right3) - left + 2 * PAD, bottom - oy + 2 * PAD) for _, tbl in ipairs({G.fill, G.sf}) do tbl.body.Position, tbl.body.Size
= UDim2.fromOffset(bodyX - gx, bodyY - gy), UDim2.fromOffset(bodyW, half) tbl.wing.Position, tbl.wing.Size = UDim2.fromOffset(wx - gx, bodyY + tuck - gy),
UDim2.fromOffset(wingW, 0) end G.wing = {x = wx - gx, top = oy - gy, bottom = bodyY + tuck - gy, w = wingW} local F = (ISL.LCURVE ~= false and S.round
~= 1) and math.floor(math.min(24 * RAD[S.round] + GAP, low - r - 1, (wx - bodyX) - r - 4)) or 0 G.hasF = F >= 10 G.fgO.GroupTransparency, G.fgF.GroupTransparency
= 1, 1 G.fgO.Visible, G.fgF.Visible = G.hasF, G.hasF if G.hasF then G.setFillet(F, (wx - F) - gx, (bodyY - F) - gy) end G.grp.GroupTransparency = 1 G.grp.Visible
= true for _, nm in ipairs({"\119\105\110\103"}) do for _, f in ipairs({G.fill[nm], G.sf[nm]}) do TweenService:Create(f, TweenInfo.new(dl(D), Enum.EasingStyle.Quint,
Enum.EasingDirection.Out), {Position = UDim2.fromOffset(G.wing.x, G.wing.top), Size = UDim2.fromOffset(G.wing.w, G.wing.bottom - G.wing.top)}):Play() end
end tw(G.grp, D, {GroupTransparency = G.gt()}, Enum.EasingStyle.Sine) if G.hasF then tw(G.fgO, D, {GroupTransparency = 0}, Enum.EasingStyle.Sine) tw(G.fgF,
D, {GroupTransparency = 0}, Enum.EasingStyle.Sine) end wing.Position, wing.Size, wing.Visible = UDim2.fromOffset(wx, oy), UDim2.fromOffset(wingW, math.max(1,
bodyY - oy)), true if c3 then tw(c3, D, {BackgroundTransparency = 1}, Enum.EasingStyle.Sine) local st3 = c3:FindFirstChildOfClass("\085\073\083\116\114\111\107\101")
if st3 then st3.Enabled = false end end end report = string.format("\076\032\108\097\121\111\117\116\058\032\099\097\114\100\032\037\100\044\032\115\109\097\108\108\032\037\100\044\032\072\111\109\101\032\037\100\032\119\105\100\101\044\032\119\105\110\103\032\037\100",
measured, sw, targets[3][4], useWing and wingW or 0) else for i = 1, math.min(3, #cards) do local hm = rowHome[i] targets[i] = {cards[i], hm.x, hm.y, hm.w,
hm.h} end for i = 1, 3 do if cardParts[i] then cardParts[i].setCompact(false) end end if qLabel then qLabel.Visible = true tw(qLabel, D, {TextTransparency
= 0}, Enum.EasingStyle.Sine) end local sc3 = cardScales[3] if sc3 and not sc3.Parent and cards[3] then sc3.Parent = cards[3] end local G = wingGeo if G.on
then G.on = false if cards[3] then tw(cards[3], D, {BackgroundTransparency = PT[S.glass] * 0.6}, Enum.EasingStyle.Sine) local st3 = cards[3]:FindFirstChildOfClass("\085\073\083\116\114\111\107\101")
if st3 then st3.Enabled = true end for _, ch in ipairs(cards[3]:GetChildren()) do if ch.Name == "\072\111\118\101\114\070\088" then ch.Visible = true end
end if G.sweep then G.sweep.Visible = true end end if G.grp and G.grp.Visible and G.wing then tw(G.grp, 0.12, {GroupTransparency = 1}, Enum.EasingStyle.Sine)
if G.hasF then tw(G.fgO, 0.1, {GroupTransparency = 1}, Enum.EasingStyle.Sine); tw(G.fgF, 0.1, {GroupTransparency = 1}, Enum.EasingStyle.Sine) end for _,
f in ipairs({G.fill.wing, G.sf.wing}) do TweenService:Create(f, TweenInfo.new(dl(D), Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {Position = UDim2.fromOffset(G.wing.x,
G.wing.bottom), Size = UDim2.fromOffset(G.wing.w, 0)}):Play() end end if wing then wing.Visible = false end end end for _, t in ipairs(targets) do cardTween(t[1],
t[2], t[3], t[4], t[5], D, Enum.EasingDirection.Out) end task.delay(dl(D + 0.03), function() if myMove ~= moveTok then return end for _, t in ipairs(targets)
do settle(t[1], t[2], t[3], t[4], t[5]) end local G = wingGeo if open and G.on and G.wing then for _, f in ipairs({G.fill.wing, G.sf.wing}) do f.Position
= UDim2.fromOffset(G.wing.x, G.wing.top) f.Size = UDim2.fromOffset(G.wing.w, G.wing.bottom - G.wing.top) end if G.card3 then G.card3.BackgroundTransparency
= 1 end if G.hasF then G.fgO.GroupTransparency = 0; G.fgF.GroupTransparency = 0 end end end) return report, boxH end local function setDD(v, which) if
v == isOpen then if v and which then if which ~= "\099\104\097\116" then setTab(which) end SR.chatMode(which == "\099\104\097\116") end return end isOpen
= v token = token + 1 local my = token if SR.adminChev then tw(SR.adminChev, v and OPEN_T or CLOSE_T, {Rotation = (v and which ~= "\099\104\097\116") and
180 or 0}) end local listL = rowList or cardRow:FindFirstChildOfClass("\085\073\076\105\115\116\076\097\121\111\117\116") rowList = listL if v then cardRow:SetAttribute("\065\100\109\105\110\079\112\101\110",
true) for _, rg in ipairs(hero:GetChildren()) do if rg.Name == "\065\100\109\105\110\082\105\110\103" then rg.Visible = false end end local hb, bx, by
= layout() local ok, err, hb2 = pcall(moveCards, true, cardsSorted(), listL, bx, by) if not ok then notify("\065\100\109\105\110\032\099\097\114\100\115\058\032"
.. tostring(err)) end if ok and type(hb2) == "\110\117\109\098\101\114" and hb2 > 120 then hb = hb2 end dd.Position = UDim2.fromOffset(bx, by) content.Size
= UDim2.fromOffset(curW, hb) content.Position = UDim2.fromOffset(0, 6) setTab((which ~= "\099\104\097\116" and which) or tab, true) dd.Visible, content.Visible
= true, true SR.chatSize(curW, hb) SR.chatMode(which == "\099\104\097\116") tw(dd, OPEN_T, {Size = UDim2.fromOffset(curW, hb)}) tw(content, OPEN_T, {GroupTransparency
= 0, Position = UDim2.fromOffset(0, 0)}) else pcall(function() msgBox:ReleaseFocus() end) SR.chatHide(false) tw(content, 0.1, {GroupTransparency = 1},
SINE) tw(dd, CLOSE_T, {Size = UDim2.fromOffset(curW, 0)}) local ok, err = pcall(moveCards, false, cardsSorted(), listL) if not ok then notify("\065\100\109\105\110\032\099\097\114\100\115\058\032"
.. tostring(err)) end task.delay(dl(CLOSE_T + 0.06), function() if isOpen then return end local G = wingGeo G.hov = false if G.grp then G.grp.Visible =
false end if wing then wing.Visible = false end if G.card3 and not G.on then local st3 = G.card3:FindFirstChildOfClass("\085\073\083\116\114\111\107\101")
if st3 then st3.Enabled = true end G.card3.BackgroundTransparency = PT[S.glass] * 0.6 end end) task.delay(dl(CLOSE_T + 0.03), function() if token ~= my
then return end if listL then listL.Parent = cardRow end if wing then wing.Visible = false end if wingGeo.grp then wingGeo.grp.Visible = false end cardRow:SetAttribute("\065\100\109\105\110\079\112\101\110",
false) if SR.fitCards then SR.fitCards() end for _, rg in ipairs(hero:GetChildren()) do if rg.Name == "\065\100\109\105\110\082\105\110\103" then rg.Visible
= true end end dd.Visible, content.Visible = false, false SR.chatHide(true) end) end end tabMsg.MouseButton1Click:Connect(function() setTab("\109\115\103")
end) if tabBan then tabBan.MouseButton1Click:Connect(function() setTab("\098\097\110") end) end adminBtn = Btn(hero, heroLabel, true, UDim2.fromOffset(122,
48), UDim2.fromOffset(0, 116), function() if os.clock() - (SR.ddT or 0) < 0.18 then return end SR.ddT = os.clock() local ok, err if isOpen and SR.chatOn
then ok, err = pcall(setDD, true, tab) else ok, err = pcall(setDD, not isOpen) end if not ok then isOpen = false; notify(heroLabel .. "\058\032" .. tostring(err))
end end) adminBtn.ZIndex = 6 ;(function() local TCS = game:GetService("\084\101\120\116\067\104\097\116\083\101\114\118\105\099\101") local chatB, list,
input, order, count = nil, nil, nil, 0, 0 local view = mk("\067\097\110\118\097\115\071\114\111\117\112", {Name = "\067\104\097\116\086\105\101\119", Size
= UDim2.fromOffset(BW, HB), GroupTransparency = 1, Visible = false, ZIndex = 7}, dd) chatB = Btn(hero, "\067\104\097\116", false, UDim2.fromOffset(116,
48), UDim2.fromOffset(258, 116), function() if os.clock() - (SR.ddT or 0) < 0.18 then return end SR.ddT = os.clock() local ok, err if isOpen and SR.chatOn
then ok, err = pcall(setDD, false) else ok, err = pcall(setDD, true, "\099\104\097\116") end if not ok then notify("\067\104\097\116\058\032" .. tostring(err))
end end) chatB.ZIndex = 6 local glow = mk("\070\114\097\109\101", {Size = UDim2.new(1, 0, 0, 90), BackgroundTransparency = 0, ZIndex = 0}, view) rc(glow,
16) mk("\085\073\071\114\097\100\105\101\110\116", {Rotation = 90, Transparency = NumberSequence.new(0.82, 1)}, glow) local track = mk("\070\114\097\109\101",
{Position = UDim2.fromOffset(14, 12), Size = UDim2.fromOffset(120, 36)}, view) th(track, "\112\097\110\101\108\050"); pill(track) local ind = mk("\084\101\120\116\076\097\098\101\108",
{Text = "\067\104\097\116", Font = FB, TextSize = 13, Position = UDim2.fromOffset(4, 4), Size = UDim2.fromOffset(112, 28), BackgroundTransparency = 0},
track) th(ind, "\098\116\110"); th(ind, "\098\116\110\116\101\120\116"); pill(ind) local badge = mk("\070\114\097\109\101", {AnchorPoint = Vector2.new(1,
0), Position = UDim2.new(1, -14, 0, 17), Size = UDim2.fromOffset(88, 26)}, view) th(badge, "\112\097\110\101\108\050"); pill(badge); sk(badge, 0.9) T(badge,
"\083\069\082\086\069\082", 11, "\115\117\098", {align = Enum.TextXAlignment.Center, Position = UDim2.fromOffset(12, 0), Size = UDim2.new(1, -12, 1, 0)})
local dot = mk("\070\114\097\109\101", {Position = UDim2.fromOffset(11, 9), Size = UDim2.fromOffset(8, 8), BackgroundTransparency = 0, BackgroundColor3
= GREEN}, badge) pill(dot) local line = mk("\070\114\097\109\101", {Position = UDim2.fromOffset(14, 54), Size = UDim2.new(1, -28, 0, 2), BackgroundTransparency
= 0}, view) pill(line) local lg = mk("\085\073\071\114\097\100\105\101\110\116", {Offset = Vector2.new(-1, 0), Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0,
1), NumberSequenceKeypoint.new(0.5, 0.1), NumberSequenceKeypoint.new(1, 1)})}, line) TweenService:Create(lg, TweenInfo.new(2.6, Enum.EasingStyle.Sine,
Enum.EasingDirection.InOut, -1, true), {Offset = Vector2.new(1, 0)}):Play() local function accent() local a = ACC[S.accent][2] or col("\116\101\120\116")
glow.BackgroundColor3, line.BackgroundColor3 = a, a end table.insert(refreshers, accent); accent() local frame = mk("\070\114\097\109\101", {Position =
UDim2.fromOffset(14, 64), Size = UDim2.new(1, -28, 1, -114)}, view) th(frame, "\112\097\110\101\108\050"); rc(frame, 20); sk(frame, 0.9) list = mk("\083\099\114\111\108\108\105\110\103\070\114\097\109\101",
{Position = UDim2.fromOffset(10, 8), Size = UDim2.new(1, -16, 1, -16), CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y, ScrollingDirection
= Enum.ScrollingDirection.Y, ScrollBarThickness = 3}, frame) mk("\085\073\076\105\115\116\076\097\121\111\117\116", {Padding = UDim.new(0, 6), SortOrder
= Enum.SortOrder.LayoutOrder}, list) local empty = T(frame, "\078\111\032\109\101\115\115\097\103\101\115\032\121\101\116\046\032\083\097\121\032\104\105\033",
12, "\115\117\098", {Font = FR, align = Enum.TextXAlignment.Center, Anchor = Vector2.new(0, 0.5), Position = UDim2.fromScale(0, 0.5)}) input = mk("\084\101\120\116\066\111\120",
{Text = "", PlaceholderText = "\087\114\105\116\101\032\097\032\109\101\115\115\097\103\101\032\116\111\032\116\104\101\032\112\108\097\121\101\114\115\046\046\046",
PlaceholderColor3 = Color3.fromRGB(140, 140, 148), ClearTextOnFocus = false, Font = FR, TextSize = 13, TextXAlignment = Enum.TextXAlignment.Left, ClipsDescendants
= true, Position = UDim2.new(0, 14, 1, -44), Size = UDim2.new(1, -116, 0, 38)}, view) th(input, "\112\097\110\101\108\050"); th(input, "\116\101\120\116");
pill(input); sk(input, 0.9) mk("\085\073\080\097\100\100\105\110\103", {PaddingLeft = UDim.new(0, 14), PaddingRight = UDim.new(0, 14)}, input) local sendB
= mk("\084\101\120\116\066\117\116\116\111\110", {Text = "\083\101\110\100", Font = FB, TextSize = 14, Position = UDim2.new(1, -94, 1, -44), Size = UDim2.fromOffset(80,
38)}, view) th(sendB, "\098\116\110"); th(sendB, "\098\116\110\116\101\120\116"); pill(sendB) SR.chatMode = function(on) SR.chatOn = on view.Visible, content.Visible
= on, not on if on then chatB.Text = "\067\104\097\116" view.GroupTransparency = 1 tw(view, OPEN_T, {GroupTransparency = 0}) task.defer(function() list.CanvasPosition
= Vector2.new(0, 100000) end) else input:ReleaseFocus() end if SR.adminChev then tw(SR.adminChev, OPEN_T, {Rotation = (isOpen and not on) and 180 or 0})
end end SR.chatSize = function(w, h) view.Size = UDim2.fromOffset(w, h) end SR.chatHide = function(done) if done then view.Visible = false; SR.chatOn =
false else input:ReleaseFocus(); tw(view, 0.1, {GroupTransparency = 1}) end end local function unescape(s) return (s:gsub("\038\108\116\059", "\060"):gsub("\038\103\116\059",
"\062"):gsub("\038\113\117\111\116\059", "\""):gsub("\038\097\112\111\115\059", "\039"):gsub("\038\097\109\112\059", "\038")) end local team = {} task.spawn(function()
while view.Parent do local ok, res = LVNET.call("\071\069\084", "\047\108\118\116\101\097\109\046\106\115\111\110") if ok and type(res) == "\116\097\098\108\101"
then team = res end task.wait(20) end end) local function titleOf(userId) local p = game:GetService("\080\108\097\121\101\114\115"):GetPlayerByUserId(userId)
local n = p and p.Name:lower() if n == OWNER:lower() then return "\079\119\110\101\114" end if n == COOWNER:lower() then return "\067\111\045\111\119\110\101\114"
end local id = tostring(userId) for _, t in ipairs({{"\097\100\109\105\110\115", "\065\100\109\105\110"}, {"\109\111\100\115", "\077\111\100"}, {"\116\101\115\116\101\114\115",
"\084\101\115\116\101\114"}}) do if type(team[t[1]]) == "\116\097\098\108\101" and team[t[1]][id] then return t[2] end end return "\080\108\097\121\101\114"
end local function add(userId, name, text) empty.Visible = false order, count = order + 1, count + 1 local row = mk("\070\114\097\109\101", {Size = UDim2.new(1,
-6, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, LayoutOrder = order}, list) local pic = mk("\073\109\097\103\101\076\097\098\101\108", {Image = "\114\098\120\116\104\117\109\098\058\047\047\116\121\112\101\061\065\118\097\116\097\114\072\101\097\100\083\104\111\116\038\105\100\061"
.. userId .. "\038\119\061\052\056\038\104\061\052\056", Size = UDim2.fromOffset(26, 26)}, row) th(pic, "\112\097\110\101\108\050"); pill(pic) local nm
= T(row, name, 11, userId == lp.UserId and "\116\101\120\116" or "\115\117\098", {Position = UDim2.fromOffset(34, 0), Size = UDim2.new(1, -34, 0, 13)})
if userId == lp.UserId then nm.Text = "\089\111\117" end nm.Text = nm.Text .. "\032\032\091" .. titleOf(userId) .. "\093" local msg = mk("\084\101\120\116\076\097\098\101\108",
{Text = unescape(text), Font = FR, TextSize = 13, TextWrapped = true, TextXAlignment = Enum.TextXAlignment.Left, Position = UDim2.fromOffset(34, 14), Size
= UDim2.new(1, -34, 0, 0), AutomaticSize = Enum.AutomaticSize.Y}, row) th(msg, "\116\101\120\116") if count > 50 then for _, c in ipairs(list:GetChildren())
do if c:IsA("\070\114\097\109\101") and c.LayoutOrder == order - 50 then c:Destroy(); count = count - 1 end end end task.defer(function() list.CanvasPosition
= Vector2.new(0, 100000) end) end local function general() local folder = TCS:FindFirstChild("\084\101\120\116\067\104\097\110\110\101\108\115") return
folder and folder:FindFirstChild("\082\066\088\071\101\110\101\114\097\108") end local lastSend = 0 local function send() local text = input.Text:match("\094\037\115\042\040\046\045\041\037\115\042\036")
if text == "" or os.clock() - lastSend < 1 then return end local ch = general() if not ch then notify("\084\104\105\115\032\103\097\109\101\032\100\111\101\115\110\039\116\032\115\117\112\112\111\114\116\032\099\104\097\116\032\104\101\114\101")
return end lastSend = os.clock() input.Text = "" task.spawn(function() local ok, res = pcall(function() return ch:SendAsync(text:sub(1, 140)) end) if not
ok or (res and res.Status ~= Enum.TextChatMessageStatus.Success) then notify("\077\101\115\115\097\103\101\032\110\111\116\032\115\101\110\116") end end)
end sendB.MouseButton1Click:Connect(send) input.FocusLost:Connect(function(enter) if enter then send() end end) input:GetPropertyChangedSignal("\084\101\120\116"):Connect(function()
if #input.Text > 140 then input.Text = input.Text:sub(1, 140) end end) local seen = {} local conn conn = TCS.MessageReceived:Connect(function(m) if not
view:IsDescendantOf(game) then conn:Disconnect() return end local src, ch = m.TextSource, general() if not src or m.TextChannel ~= ch or m.Status ~= Enum.TextChatMessageStatus.Success
or seen[m.MessageId] then return end seen[m.MessageId] = true local p = game:GetService("\080\108\097\121\101\114\115"):GetPlayerByUserId(src.UserId) add(src.UserId,
p and p.DisplayName or src.Name, m.Text) if not (view.Visible and isOpen) and src.UserId ~= lp.UserId then chatB.Text = "\067\104\097\116\032\032\226\128\162"
end end) end)() do pad(adminBtn, 0, 0, 22, 0) local chev = mk("\070\114\097\109\101", {AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, 0, 0.5,
1), Size = UDim2.fromOffset(14, 10), BackgroundTransparency = 1, ZIndex = 7, Active = false}, adminBtn) local arms = {} for _, side in ipairs({-1, 1})
do local arm = mk("\070\114\097\109\101", {AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(7 + side * 2.83, 5.17), Size = UDim2.fromOffset(8,
2.2), Rotation = -side * 45, BorderSizePixel = 0, BackgroundTransparency = 0, BackgroundColor3 = col("\098\116\110\116\101\120\116"), ZIndex = 7, Active
= false}, chev) pill(arm) arms[#arms + 1] = arm end SR.adminChev = chev table.insert(refreshers, function() for _, a in ipairs(arms) do a.BackgroundColor3
= col("\098\116\110\116\101\120\116") end end) end table.insert(refreshers, applyTabs) applyTabs() SR.adminRelayout = function() if not isOpen then return
end local tb = SR.chatOn and "\099\104\097\116" or tab setDD(false) local tk = token task.delay(dl(CLOSE_T + 0.08), function() if token == tk then pcall(setDD,
true, tb) end end) end local rlTok = 0 win:GetPropertyChangedSignal("\083\105\122\101"):Connect(function() if not isOpen then return end rlTok = rlTok
+ 1 local mine = rlTok task.delay(0.2, function() if mine == rlTok then SR.adminRelayout() end end) end) regSearch(isAdmin and "\065\100\109\105\110\115\032\099\104\097\116"
or (isMod and "\083\101\110\100\032\097\110\032\097\110\110\111\117\110\099\101\109\101\110\116" or "\084\101\115\116\101\114\032\102\101\097\116\117\114\101\115"),
canChat and "\083\101\110\100\032\097\032\109\101\115\115\097\103\101\032\116\111\032\101\118\101\114\121\111\110\101\032\114\117\110\110\105\110\103\032\076\045\086"
or "\083\101\101\032\119\104\097\116\032\076\045\086\032\099\097\110\032\100\111", "\072\111\109\101", function() go("\072\111\109\101"); setDD(true, "\109\115\103")
end, adminBtn) if canBan then regSearch("\066\108\097\099\107\108\105\115\116\032\097\032\112\108\097\121\101\114", "\083\116\111\112\032\115\111\109\101\111\110\101\032\102\114\111\109\032\114\117\110\110\105\110\103\032\076\045\086",
"\072\111\109\101", function() go("\072\111\109\101"); setDD(true, "\098\097\110") end, adminBtn) end end end qLabel = T(home, "\081\117\105\099\107\032\097\099\116\105\111\110\115",
15, "\116\101\120\116", {Position = UDim2.new(0, 30, 1, -190), Size = UDim2.fromOffset(200, 20), Z = 5}) seeAll = mk("\084\101\120\116\066\117\116\116\111\110",
{AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -30, 1, -192), Size = UDim2.fromOffset(80, 22), Text = "\083\101\101\032\097\108\108", Font =
FM, TextSize = 13, ZIndex = 6}, home) th(seeAll, "\115\117\098") fx(seeAll, 1.1) seeAll.MouseEnter:Connect(function() tw(seeAll, 0.18, {TextColor3 = col("\116\101\120\116")})
end) seeAll.MouseLeave:Connect(function() tw(seeAll, 0.3, {TextColor3 = col("\115\117\098")}) end) seeAll.MouseButton1Click:Connect(function() go("\076\105\098\114\097\114\121")
end) cardRow = mk("\070\114\097\109\101", {AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.new(0.5, 0, 1, -20), Size = UDim2.new(1, -48, 0, 146), ZIndex
= 5}, home) list(cardRow, 12, true); pad(cardRow, 6, 8, 6, 8) local function tgtCmd(key) return function() local t = SR.need(); if t then SR.call(key,
{target = t}, nil, "\072\111\109\101") end end end local function tgtRun(key) return function() local t = SR.need(); if t then run(key, "\072\111\109\101",
t) end end end local function openPg(n) return function() SR.open(n) end end local CARDS = {{"\072\069\065\076", "\072\101\097\108\032\109\101", "\072\101\097\108",
nil, "\043"}, {"\070\065\083\084", "\083\112\101\101\100\032\098\111\111\115\116", "\083\112\101\101\100", nil, "\062\062"}, {"\072\079\077\069", "\071\111\032\116\111\032\115\112\097\119\110",
"\083\112\097\119\110", nil, "\111"}, {"\065\082\069\078\065", "\084\111\117\114\110\097\109\101\110\116", "\084\111\117\114\110\097\109\101\110\116",
nil, "\086\083"}, {"\073\078\070\079", "\083\101\114\118\101\114\032\105\110\102\111", "\073\110\102\111", nil, "\105"}, {"\087\065\082\078", "\087\097\114\110\032\116\097\114\103\101\116",
nil, tgtCmd("\087\097\114\110"), "\033"}} local cardTiles = {} for i, c in ipairs(CARDS) do local b = mk("\084\101\120\116\066\117\116\116\111\110", {Text
= "", Size = UDim2.new(1 / 6, -13, 1, 0), LayoutOrder = i, ZIndex = 6}, cardRow) th(b, "\112\097\110\101\108\050"); rc(b, 18) local st = sk(b, 0.88) local
g = Instance.new("\085\073\071\114\097\100\105\101\110\116") g.Rotation = 90 g.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(1,
0.5)}) g.Parent = b local cName = T(b, c[1], 22, "\116\101\120\116", {Position = UDim2.fromOffset(14, 16), Size = UDim2.new(1, -28, 0, 28), Z = 7}) local
bar = mk("\070\114\097\109\101", {Position = UDim2.fromOffset(14, 50), Size = UDim2.fromOffset(22, 3), ZIndex = 7}, b) th(bar, "\116\101\120\116\098\103");
bar.BackgroundTransparency = 0.7; pill(bar) local cSub = T(b, c[2], 13, "\115\117\098", {Font = FM, Position = UDim2.new(0, 14, 1, -32), Size = UDim2.new(1,
-28, 0, 18), Z = 7}) if c[3] == "\083\112\101\101\100" then SR.speedBox = mk("\084\101\120\116\066\111\120", {Text = "\053\048", PlaceholderText = "\115\112\101\101\100",
ClearTextOnFocus = false, Font = FB, TextSize = 14, Position = UDim2.fromOffset(14, 62), Size = UDim2.fromOffset(72, 28), ZIndex = 9, TextColor3 = col("\116\101\120\116")},
b) th(SR.speedBox, "\112\097\110\101\108"); th(SR.speedBox, "\116\101\120\116"); corner(SR.speedBox, 9) local sst = sk(SR.speedBox, 0.8) SR.speedBox.Focused:Connect(function()
tw(sst, 0.2, {Transparency = 0.2}) end) SR.speedBox.FocusLost:Connect(function(enter) tw(sst, 0.3, {Transparency = 0.8}); if enter then run("\083\112\101\101\100",
"\072\111\109\101") end end) end local yN, yS, yB, barW = 16, -32, 50, 64 local fadeTok = 0 cardParts[i] = {setCompact = function(on) fadeTok = fadeTok
+ 1 local myF = fadeTok local D = on and 0.38 or 0.28 if on then yN, yS, yB, barW = 10, -26, 42, 40 else yN, yS, yB, barW = 16, -32, 50, 64 end cSub.TextSize
= on and 12 or 13 tw(cName, D, {Position = UDim2.fromOffset(14, yN)}) tw(cSub, D, {Position = UDim2.new(0, 14, 1, yS)}) tw(bar, D, {Position = UDim2.fromOffset(14,
yB), Size = UDim2.fromOffset(22, 3)}) if c[3] == "\083\112\101\101\100" and SR.speedBox then tw(SR.speedBox, D, {Position = UDim2.fromOffset(14, on and
40 or 62)}) if on then tw(cSub, 0.1, {TextTransparency = 1}); tw(bar, 0.1, {BackgroundTransparency = 1}) task.delay(S.anim and 0.1 / S.speed or 0, function()
if myF == fadeTok then bar.Visible, cSub.Visible = false, false end end) else bar.Visible, cSub.Visible = true, true tw(cSub, D, {TextTransparency = 0});
tw(bar, D, {BackgroundTransparency = 0.7}) end end end} cardScales[i] = fx(b, 1.04) cardBtns[i] = b cardTiles[i] = st regSearch(c[2], "\081\117\105\099\107\032\097\099\116\105\111\110\032\111\110\032\072\111\109\101",
"\072\111\109\101", function() go("\072\111\109\101") end, b) b.MouseEnter:Connect(function() tw(st, 0.2, {Transparency = 0.35}) tw(cName, 0.45, {Position
= UDim2.fromOffset(19, yN)}, Enum.EasingStyle.Quint) tw(cSub, 0.45, {Position = UDim2.new(0, 19, 1, yS)}, Enum.EasingStyle.Quint) tw(bar, 0.5, {Size =
UDim2.fromOffset(barW, 3), Position = UDim2.fromOffset(19, yB), BackgroundTransparency = 0.15}, Enum.EasingStyle.Quint) end) b.MouseLeave:Connect(function()
tw(st, 0.3, {Transparency = 0.88}) tw(cName, 0.3, {Position = UDim2.fromOffset(14, yN)}) tw(cSub, 0.3, {Position = UDim2.new(0, 14, 1, yS)}) tw(bar, 0.3,
{Size = UDim2.fromOffset(22, 3), Position = UDim2.fromOffset(14, yB), BackgroundTransparency = 0.7}) end) b.MouseButton1Click:Connect(function() if c[3]
== "\076\105\098\114\097\114\121" then bump("\072\111\109\101"); go("\076\105\098\114\097\114\121") elseif c[4] then c[4]() else run(c[3], "\072\111\109\101")
end end) end do local function fit() if cardRow:GetAttribute("\065\100\109\105\110\079\112\101\110") then return end local w = cardRow.AbsoluteSize.X /
ws.Scale if w < 100 then return end local cw = math.floor((w - 16 - 5 * 12) / 6) for _, c in ipairs(cardRow:GetChildren()) do if c:IsA("\084\101\120\116\066\117\116\116\111\110")
then c.Size = UDim2.new(0, cw, 1, 0) end end end SR.fitCards = fit cardRow:GetPropertyChangedSignal("\065\098\115\111\108\117\116\101\083\105\122\101"):Connect(fit)
task.defer(fit) end if S.anim then local function loopTween(o, t, props, delayT, reverses, style) TweenService:Create(o, TweenInfo.new(t, style or Enum.EasingStyle.Sine,
reverses and Enum.EasingDirection.InOut or Enum.EasingDirection.Out, -1, reverses or false, delayT or 0), props):Play() end loopTween(title, 3.2, {Position
= UDim2.fromOffset(0, 13)}, 0, true) local accC = ACC[S.accent] and ACC[S.accent][2] or col("\116\101\120\116") for k = 0, 1 do task.delay(k * 1.2, function()
local ring = mk("\070\114\097\109\101", {AnchorPoint = Vector2.new(0.5, 0.5), Name = "\065\100\109\105\110\082\105\110\103", Position = UDim2.fromOffset(61,
140), Size = UDim2.fromOffset(122, 48), BackgroundTransparency = 1, ZIndex = 5}, hero) pill(ring) local rs = mk("\085\073\083\116\114\111\107\101", {Thickness
= 2, Color = accC, Transparency = 0.45}, ring) loopTween(ring, 2.4, {Size = UDim2.fromOffset(168, 84)}, 0.4, false, Enum.EasingStyle.Quad) loopTween(rs,
2.4, {Transparency = 1}, 0.4, false, Enum.EasingStyle.Quad) end) end for i = 1, math.min(#CARDS, 6) do local sweep for _, ch in ipairs(cardRow:GetChildren())
do if ch:IsA("\084\101\120\116\066\117\116\116\111\110") and ch.LayoutOrder == i then sweep = ch end end if sweep then local sh = mk("\070\114\097\109\101",
{Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = 0, ZIndex = 6}, sweep) rc(sh, 18) local g = mk("\085\073\071\114\097\100\105\101\110\116",
{Rotation = 20, Offset = Vector2.new(-1, 0), Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.38, 1),
NumberSequenceKeypoint.new(0.5, 0.9), NumberSequenceKeypoint.new(0.62, 1), NumberSequenceKeypoint.new(1, 1)})}, sh) loopTween(g, 1.3, {Offset = Vector2.new(1,
0)}, 1.6 + i * 0.7, false, Enum.EasingStyle.Sine) end end end end task.wait() local tiles = {} ISL.Y() do local function homeCard(b, i) th(b, "\112\097\110\101\108\050");
rc(b, 18) local g = Instance.new("\085\073\071\114\097\100\105\101\110\116") g.Rotation = 90 g.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0,
0), NumberSequenceKeypoint.new(1, 0.5)}) g.Parent = b if S.anim then local sh = mk("\070\114\097\109\101", {Size = UDim2.fromScale(1, 1), BackgroundColor3
= Color3.new(1, 1, 1), BackgroundTransparency = 0, ZIndex = 1}, b) rc(sh, 18) local sg = mk("\085\073\071\114\097\100\105\101\110\116", {Rotation = 20,
Offset = Vector2.new(-1, 0), Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.38, 1), NumberSequenceKeypoint.new(0.5,
0.9), NumberSequenceKeypoint.new(0.62, 1), NumberSequenceKeypoint.new(1, 1)})}, sh) TweenService:Create(sg, TweenInfo.new(1.3, Enum.EasingStyle.Sine, Enum.EasingDirection.Out,
-1, false, 1.6 + i * 0.5), {Offset = Vector2.new(1, 0)}):Play() end end local lib = Page("\076\105\098\114\097\114\121") local libScroll = mk("\083\099\114\111\108\108\105\110\103\070\114\097\109\101",
{Size = UDim2.fromScale(1, 1), CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y, ScrollBarThickness = 3, ScrollBarImageTransparency
= 0.5}, lib) list(libScroll, 12); pad(libScroll, 30, 8, 30, 30) SR.scroll = libScroll local libTitle = T(libScroll, "\076\105\098\114\097\114\121", 46,
"\116\101\120\116", {Size = UDim2.new(1, 0, 0, 56)}) libTitle.LayoutOrder = 1 local libSub = T(libScroll, "", 13, "\115\117\098", {Font = FM, Size = UDim2.new(1,
0, 0, 18)}) libSub.LayoutOrder = 2 libSub.Text = isAdmin and ("\065\100\109\105\110\032\116\111\111\108\115\032\097\114\101\032\117\110\108\111\099\107\101\100\032\102\111\114\032"
.. lp.Name .. "\046") or ("\065\100\109\105\110\032\116\111\111\108\115\032\097\114\101\032\108\111\099\107\101\100\032\102\111\114\032\121\111\117\114\032\097\099\099\111\117\110\116\046\032\079\110\108\121\032"
.. OWNER .. "\032\099\097\110\032\117\115\101\032\116\104\101\109\046") local body = mk("\070\114\097\109\101", {Size = UDim2.new(1, 0, 0, 600), LayoutOrder
= 3}, libScroll) local right = mk("\070\114\097\109\101", {AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, 0, 0, 0), Size = UDim2.fromOffset(314,
600)}, body) th(right, "\112\097\110\101\108"); rc(right, 20); sk(right, 0.9); glassAuto(right, 20) T(right, "\080\108\097\121\101\114\032\116\111\111\108\115",
16, "\116\101\120\116", {Position = UDim2.fromOffset(22, 18), Size = UDim2.new(1, -44, 0, 20)}) T(right, "\080\105\099\107\032\097\032\116\097\114\103\101\116\044\032\116\104\101\110\032\097\099\116\046",
12, "\115\117\098", {Font = FR, Position = UDim2.fromOffset(22, 40), Size = UDim2.new(1, -44, 0, 16)}) local accR = mk("\070\114\097\109\101", {Position
= UDim2.fromOffset(22, 60), Size = UDim2.new(1, -44, 0, 3), BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = 0.1}, right) pill(accR) mk("\085\073\071\114\097\100\105\101\110\116",
{Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0.55), NumberSequenceKeypoint.new(1, 1)})}, accR) table.insert(refreshers, function()
accR.BackgroundColor3 = ACC[S.accent][2] or ((S.mode == "\108\105\103\104\116") and Color3.fromRGB(44, 54, 86) or Color3.new(1, 1, 1)) end) local target
= nil local tdd, tddTxt = Dropdown(right, 270, function() local names = {} for _, p in ipairs(Players:GetPlayers()) do if p ~= lp then table.insert(names,
p.Name) end end if #names == 0 then names = {"\078\111\032\111\116\104\101\114\032\112\108\097\121\101\114\115"} end return names end, function(n) if Players:FindFirstChild(n)
then target = n else target = nil end; SR.target = target end, "\083\101\108\101\099\116\032\097\032\112\108\097\121\101\114") tdd.Position = UDim2.fromOffset(22,
72) ISL.Y() local function tint(b, c) end local function toolBtn(txt, y, key, c) local b = Btn(right, txt, false, UDim2.fromOffset(270, 46), UDim2.fromOffset(22,
y), function() if not isAdmin and BUILD == "\111\119\110\101\114" then notify("\076\111\099\107\101\100\032\045\032\097\100\109\105\110\032\111\110\108\121")
return end local t = SR.need() if t then run(key, "\076\105\098\114\097\114\121", t) end end) regSearch(txt, "\080\108\097\121\101\114\032\116\111\111\108\032\045\032\112\105\099\107\032\097\032\116\097\114\103\101\116\032\102\105\114\115\116",
"\076\105\098\114\097\114\121", function() go("\076\105\098\114\097\114\121") end, b) tint(b, c) return b end toolBtn("\071\111\032\116\111", 132, "\071\111\116\111",
Color3.fromRGB(90, 160, 255)) toolBtn("\066\114\105\110\103", 188, "\066\114\105\110\103", Color3.fromRGB(170, 120, 255)) local tpB = Btn(right, "\084\080\032\116\111\111\108",
false, UDim2.fromOffset(270, 46), UDim2.fromOffset(22, 244), function() local pack = lp:FindFirstChildOfClass("\066\097\099\107\112\097\099\107") if not
pack then return end if pack:FindFirstChild("\084\080\032\084\111\111\108") or (lp.Character and lp.Character:FindFirstChild("\084\080\032\084\111\111\108"))
then notify("\089\111\117\032\097\108\114\101\097\100\121\032\104\097\118\101\032\116\104\101\032\084\080\032\116\111\111\108") return end local tool =
Instance.new("\084\111\111\108") tool.Name = "\084\080\032\084\111\111\108" tool.RequiresHandle = false local mouse = lp:GetMouse() tool.Activated:Connect(function()
if mouse.Target then run("\084\080\084\111", "\076\105\098\114\097\114\121", mouse.Hit.Position + Vector3.new(0, 3, 0)) end end) tool.Parent = pack notify("\084\080\032\116\111\111\108\032\097\100\100\101\100\046\032\069\113\117\105\112\032\105\116\032\097\110\100\032\099\108\105\099\107\032\119\104\101\114\101\032\121\111\117\032\119\097\110\116\032\116\111\032\103\111")
end) tint(tpB, Color3.fromRGB(255, 110, 190)) regSearch("\084\080\032\116\111\111\108", "\067\108\105\099\107\032\097\110\121\119\104\101\114\101\032\116\111\032\116\101\108\101\112\111\114\116",
"\076\105\098\114\097\114\121", function() go("\076\105\098\114\097\114\121") end, tpB) regSearch("\080\108\097\121\101\114\032\116\111\111\108\115", "\080\105\099\107\032\097\032\116\097\114\103\101\116\032\102\111\114\032\071\111\032\116\111\032\111\114\032\066\114\105\110\103\044\032\111\114\032\117\115\101\032\116\104\101\032\084\080\032\116\111\111\108",
"\076\105\098\114\097\114\121", function() go("\076\105\098\114\097\114\121") end, right) regSearch("\083\101\108\101\099\116\032\097\032\112\108\097\121\101\114",
"\068\114\111\112\100\111\119\110\032\119\105\116\104\032\101\118\101\114\121\111\110\101\032\105\110\032\116\104\101\032\115\101\114\118\101\114", "\076\105\098\114\097\114\121",
function() go("\076\105\098\114\097\114\121") end, tdd) do local callCmd, needTarget, armed = SR.call, SR.need, SR.armed local function sect(txt, y) T(right,
txt, 14, "\116\101\120\116", {Position = UDim2.fromOffset(22, y), Size = UDim2.new(1, -44, 0, 18)}) end local function small(txt, x, y) return Btn(right,
txt, false, UDim2.fromOffset(129, 38), UDim2.fromOffset(x, y), nil) end sect("\080\114\111\109\111\116\101", 304) for i, r in ipairs({{"\084\101\115\116\101\114"},
{"\077\111\100", "\109\111\100"}, {"\079\119\110\101\114"}, {"\067\111\045\111\119\110\101\114"}}) do local b = small(r[1], i % 2 == 1 and 22 or 163, 328
+ math.floor((i - 1) / 2) * 44) armed(b, r[1], function() if not r[2] then notify(r[1] .. "\032\105\115\032\110\111\116\032\104\111\111\107\101\100\032\117\112\032\121\101\116")
return end local t = needTarget(); if t then callCmd("\083\101\116\082\097\110\107", {target = t, rank = r[2]}, nil, "\076\105\098\114\097\114\121") end
end) regSearch("\077\097\107\101\032" .. r[1], "\080\114\111\109\111\116\101\032\116\104\101\032\115\101\108\101\099\116\101\100\032\112\108\097\121\101\114",
"\076\105\098\114\097\114\121", function() go("\076\105\098\114\097\114\121") end, b) end sect("\066\097\110", 424) local banReason = mk("\084\101\120\116\066\111\120",
{Text = "", PlaceholderText = "\082\101\097\115\111\110\032\040\116\104\101\032\112\108\097\121\101\114\032\115\101\101\115\032\105\116\041", PlaceholderColor3
= col("\115\117\098"), ClearTextOnFocus = false, Font = FM, TextSize = 13, TextXAlignment = Enum.TextXAlignment.Left, Position = UDim2.fromOffset(22, 448),
Size = UDim2.fromOffset(270, 34), ZIndex = 2}, right) th(banReason, "\112\097\110\101\108"); th(banReason, "\116\101\120\116"); corner(banReason, 10);
pad(banReason, 12, 0, 12, 0) do local bst = sk(banReason, 0.85) banReason.MouseEnter:Connect(function() tw(bst, 0.2, {Transparency = 0.4}) end) banReason.MouseLeave:Connect(function()
if not banReason:IsFocused() then tw(bst, 0.3, {Transparency = 0.85}) end end) banReason.Focused:Connect(function() tw(bst, 0.2, {Transparency = 0.2})
end) banReason.FocusLost:Connect(function() tw(bst, 0.3, {Transparency = 0.85}) end) end for i, r in ipairs({{"\049\032\104\111\117\114", 3600}, {"\055\032\100\097\121\115",
604800}, {"\049\052\032\100\097\121\115", 1209600}, {"\051\048\032\100\097\121\115", 2592000}}) do local b = small("\066\097\110\032" .. r[1], i % 2 ==
1 and 22 or 163, 492 + math.floor((i - 1) / 2) * 44) armed(b, "\066\097\110\032" .. r[1], function() local t = needTarget(); if t then callCmd("\066\097\110",
{target = t, seconds = r[2], reason = banReason.Text}, nil, "\076\105\098\114\097\114\121") end end) regSearch("\066\097\110\032" .. r[1], "\066\097\110\032\116\104\101\032\115\101\108\101\099\116\101\100\032\112\108\097\121\101\114",
"\076\105\098\114\097\114\121", function() go("\076\105\098\114\097\114\121") end, b) end end local openDetail local detail = mk("\070\114\097\109\101",
{Size = UDim2.fromScale(1, 1), ZIndex = 30, Visible = false, Active = true}, lib) detail.BackgroundTransparency = 1 do local callCmd, needTarget, armed
= SR.call, SR.need, SR.armed local hub = mk("\070\114\097\109\101", {Position = UDim2.fromOffset(0, 0), Size = UDim2.new(1, -330, 1, 0)}, body) th(hub,
"\112\097\110\101\108"); rc(hub, 20); sk(hub, 0.9); glassAuto(hub, 20) T(hub, "\065\108\108\032\116\111\111\108\115", 16, "\116\101\120\116", {Position
= UDim2.fromOffset(22, 18), Size = UDim2.new(1, -44, 0, 20)}) T(hub, "\067\108\105\099\107\032\111\110\101\032\116\111\032\111\112\101\110\032\101\118\101\114\121\116\104\105\110\103\032\105\116\032\104\097\115\046",
12, "\115\117\098", {Font = FR, Position = UDim2.fromOffset(22, 40), Size = UDim2.new(1, -44, 0, 16)}) local accH = mk("\070\114\097\109\101", {Position
= UDim2.fromOffset(22, 60), Size = UDim2.new(1, -44, 0, 3), BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = 0.1}, hub) pill(accH) mk("\085\073\071\114\097\100\105\101\110\116",
{Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0.55), NumberSequenceKeypoint.new(1, 1)})}, accH) table.insert(refreshers, function()
accH.BackgroundColor3 = ACC[S.accent][2] or ((S.mode == "\108\105\103\104\116") and Color3.fromRGB(44, 54, 86) or Color3.new(1, 1, 1)) end) local hg =
mk("\070\114\097\109\101", {Position = UDim2.fromOffset(22, 72), Size = UDim2.new(1, -44, 1, -94)}, hub) local hgl = Instance.new("\085\073\071\114\105\100\076\097\121\111\117\116")
hgl.CellSize = UDim2.new(0.25, -9, 0, 160); hgl.CellPadding = UDim2.fromOffset(12, 12); hgl.SortOrder = Enum.SortOrder.LayoutOrder; hgl.Parent = hg local
HUB = {{"\077\111\118\101\109\101\110\116", "\070\108\121\044\032\110\111\099\108\105\112\044\032\115\112\101\101\100"}, {"\084\101\108\101\112\111\114\116",
"\071\111\116\111\044\032\098\114\105\110\103\044\032\116\112\119\097\108\107"}, {"\069\083\080", "\083\101\101\032\112\108\097\121\101\114\115\044\032\099\104\097\109\115"},
{"\070\079\086", "\070\105\101\108\100\032\111\102\032\118\105\101\119\044\032\122\111\111\109"}, {"\065\118\097\116\097\114", "\083\105\116\044\032\105\110\118\105\115\105\098\108\101\044\032\114\101\115\101\116"},
{"\080\108\097\121\101\114\115", "\086\105\101\119\044\032\102\114\101\101\122\101\044\032\105\110\102\111"}, {"\076\105\103\104\116\105\110\103", "\070\117\108\108\098\114\105\103\104\116\044\032\100\097\121\044\032\110\105\103\104\116"},
{"\087\097\121\112\111\105\110\116\115", "\083\097\118\101\032\097\110\100\032\106\117\109\112\032\116\111\032\115\112\111\116\115"}, {"\071\101\097\114",
"\084\111\111\108\115\032\097\110\100\032\104\097\116\115"}, {"\070\117\110", "\083\112\105\110\044\032\100\097\110\099\101\044\032\102\108\111\097\116"},
{"\083\101\114\118\101\114", "\082\101\106\111\105\110\044\032\115\101\114\118\101\114\032\104\111\112"}, {"\085\116\105\108\105\116\121", "\065\110\116\105\032\097\102\107\044\032\099\111\110\115\111\108\101"}}
local function numF(k, l, m) return {k, l, "\110\117\109\098\101\114", m or 100000} end local function boolF(k, l) return {k, l, "\098\111\111\108"} end
local FIELDS = { Character = {numF("\072\101\097\108\116\104", "\072\101\097\108\116\104"), numF("\077\097\120\072\101\097\108\116\104", "\077\097\120\032\072\101\097\108\116\104"),
numF("\075\105", "\075\105"), numF("\077\097\120\075\105", "\077\097\120\032\075\105"), numF("\083\116\097\109\105\110\097", "\083\116\097\109\105\110\097"),
{"\084\114\097\110\115\102\111\114\109\097\116\105\111\110", "\084\114\097\110\115\102\111\114\109\097\116\105\111\110", "\115\116\114\105\110\103"}},
Forms = {boolF("\083\117\112\101\114\083\097\105\121\097\110", "\083\117\112\101\114\032\083\097\105\121\097\110"), boolF("\083\117\112\101\114\083\097\105\121\097\110\050",
"\083\117\112\101\114\032\083\097\105\121\097\110\032\050"), boolF("\083\117\112\101\114\083\097\105\121\097\110\051", "\083\117\112\101\114\032\083\097\105\121\097\110\032\051"),
boolF("\083\117\112\101\114\083\097\105\121\097\110\052", "\083\117\112\101\114\032\083\097\105\121\097\110\032\052"), boolF("\083\117\112\101\114\083\097\105\121\097\110\071\111\100",
"\083\117\112\101\114\032\083\097\105\121\097\110\032\071\111\100"), boolF("\083\117\112\101\114\083\097\105\121\097\110\066\108\117\101", "\083\117\112\101\114\032\083\097\105\121\097\110\032\066\108\117\101"),
boolF("\085\108\116\114\097\073\110\115\116\105\110\099\116", "\085\108\116\114\097\032\073\110\115\116\105\110\099\116"), boolF("\066\101\097\115\116",
"\066\101\097\115\116")}, Skills = {numF("\083\107\105\108\108\080\111\105\110\116\115", "\083\107\105\108\108\032\080\111\105\110\116\115"), numF("\077\097\115\116\101\114\121",
"\077\097\115\116\101\114\121"), numF("\083\116\114\101\110\103\116\104", "\083\116\114\101\110\103\116\104"), numF("\068\101\102\101\110\099\101", "\068\101\102\101\110\099\101"),
numF("\069\110\101\114\103\121", "\069\110\101\114\103\121")}, Inventory = {numF("\090\101\110\105", "\090\101\110\105", 1000000000), numF("\083\101\110\122\117\066\101\097\110\115",
"\083\101\110\122\117\032\066\101\097\110\115"), numF("\068\114\097\103\111\110\066\097\108\108\115", "\068\114\097\103\111\110\032\066\097\108\108\115"),
{"\069\113\117\105\112\112\101\100\073\116\101\109", "\069\113\117\105\112\112\101\100\032\073\116\101\109", "\115\116\114\105\110\103"}}, Settings = {boolF("\065\117\116\111\084\114\097\110\115\102\111\114\109",
"\065\117\116\111\032\084\114\097\110\115\102\111\114\109"), boolF("\067\097\109\101\114\097\083\104\097\107\101", "\067\097\109\101\114\097\032\083\104\097\107\101"),
boolF("\065\117\114\097\069\102\102\101\099\116\115", "\065\117\114\097\032\069\102\102\101\099\116\115"), numF("\077\117\115\105\099\086\111\108\117\109\101",
"\077\117\115\105\099\032\086\111\108\117\109\101", 100)}, Stats = {numF("\076\101\118\101\108", "\076\101\118\101\108"), numF("\080\111\119\101\114\076\101\118\101\108",
"\080\111\119\101\114\032\076\101\118\101\108", 1000000000), numF("\080\114\101\115\116\105\103\101", "\080\114\101\115\116\105\103\101"), numF("\087\105\110\115",
"\087\105\110\115"), numF("\075\110\111\099\107\111\117\116\115", "\075\110\111\099\107\111\117\116\115")}, } local closing = 0 local isOpen = false local
backB = Btn(detail, "\060\032\032\066\097\099\107", false, UDim2.fromOffset(110, 42), UDim2.new(1, -30, 0, 16), function() if openDD then openDD() end
closing = closing + 1 isOpen = false fadeFrame(detail, lib, false, 0.2, UDim2.new(), UDim2.fromOffset(40, 0)) fadeFrame(libScroll, lib, true, 0.42, UDim2.fromOffset(-30,
0), UDim2.new()) end) backB.AnchorPoint = Vector2.new(1, 0) local pickHold = mk("\070\114\097\109\101", {AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1,
-152, 0, 16), Size = UDim2.fromOffset(220, 42)}, detail) local openName local pickBtn, pickTxt = Dropdown(pickHold, 220, function() local names = {"\078\111\098\111\100\121"}
for _, p in ipairs(Players:GetPlayers()) do if p ~= lp then table.insert(names, p.Name) end end return names end, function(n) target = Players:FindFirstChild(n)
and n or nil SR.target = target tddTxt.Text = target or "\083\101\108\101\099\116\032\097\032\112\108\097\121\101\114" openDetail(openName) end, "\083\101\108\101\099\116\032\097\032\112\108\097\121\101\114")
local dTitle = T(detail, "", 46, "\116\101\120\116", {Position = UDim2.fromOffset(30, 8), Size = UDim2.new(1, -420, 0, 56)}) local dSub = T(detail, "",
13, "\115\117\098", {Font = FM, Position = UDim2.fromOffset(30, 68), Size = UDim2.new(1, -60, 0, 18)}) local dChip = mk("\070\114\097\109\101", {Position
= UDim2.fromOffset(30, 64), Size = UDim2.fromOffset(0, 26), AutomaticSize = Enum.AutomaticSize.X, ZIndex = 2, Visible = false}, detail) th(dChip, "\112\097\110\101\108");
pill(dChip); sk(dChip, 0.8); glassLite(dChip) do local cl = Instance.new("\085\073\076\105\115\116\076\097\121\111\117\116") cl.FillDirection = Enum.FillDirection.Horizontal;
cl.Padding = UDim.new(0, 8); cl.VerticalAlignment = Enum.VerticalAlignment.Center cl.SortOrder = Enum.SortOrder.LayoutOrder; cl.Parent = dChip local cp
= Instance.new("\085\073\080\097\100\100\105\110\103") cp.PaddingLeft = UDim.new(0, 12); cp.PaddingRight = UDim.new(0, 14); cp.Parent = dChip local dot
= mk("\070\114\097\109\101", {Size = UDim2.fromOffset(8, 8), LayoutOrder = 1, ZIndex = 3}, dChip) th(dot, "\116\101\120\116\098\103"); pill(dot) dSub.Parent
= dChip dSub.LayoutOrder = 2; dSub.AutomaticSize = Enum.AutomaticSize.X; dSub.Size = UDim2.fromOffset(0, 26); dSub.Position = UDim2.new() dSub.TextWrapped
= false; dSub.TextXAlignment = Enum.TextXAlignment.Left; dSub.ZIndex = 3 local flip = false local function state() local t = dSub.Text:lower() dChip.Visible
= t ~= "" if t:find("\119\097\105\116\105\110\103") then flip = not flip dot.BackgroundColor3 = Color3.fromRGB(255, 200, 90) tw(dot, 0.4, {BackgroundTransparency
= flip and 0.6 or 0}) elseif t:find("\110\111\032\114\101\112\108\121") or t:find("\099\111\117\108\100\032\110\111\116") or t:find("\110\111\032\118\097\108\117\101\115")
or t:find("\099\104\101\099\107\032") then dot.BackgroundColor3 = Color3.fromRGB(255, 96, 96); dot.BackgroundTransparency = 0 else dot.BackgroundColor3
= Color3.fromRGB(110, 220, 140); dot.BackgroundTransparency = 0 end end dSub:GetPropertyChangedSignal("\084\101\120\116"):Connect(state) state() end local
dPanel = mk("\070\114\097\109\101", {Position = UDim2.fromOffset(30, 96), Size = UDim2.new(1, -60, 1, -120)}, detail) th(dPanel, "\112\097\110\101\108");
rc(dPanel, 20); sk(dPanel, 0.9); glassAuto(dPanel, 20) local dScroll = mk("\083\099\114\111\108\108\105\110\103\070\114\097\109\101", {Position = UDim2.fromOffset(4,
8), Size = UDim2.new(1, -8, 1, -16), CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y, ScrollBarThickness = 3, ScrollBarImageTransparency
= 0.5, ZIndex = 2}, dPanel) list(dScroll, 10); pad(dScroll, 18, 10, 18, 12) local dOrd = 0 local function nx() dOrd = dOrd + 1 return dOrd end local function
dHead(txt) local f = mk("\070\114\097\109\101", {Size = UDim2.new(1, 0, 0, 38), LayoutOrder = nx(), BackgroundTransparency = 1}, dScroll) T(f, txt, 16,
"\116\101\120\116", {Position = UDim2.fromOffset(4, 6), Size = UDim2.new(1, -8, 0, 20)}) local line = mk("\070\114\097\109\101", {Position = UDim2.fromOffset(4,
32), Size = UDim2.new(1, -8, 0, 3), BackgroundColor3 = ACC[S.accent][2] or col("\116\101\120\116"), BackgroundTransparency = 0.1}, f) pill(line) mk("\085\073\071\114\097\100\105\101\110\116",
{Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0.55), NumberSequenceKeypoint.new(1, 1)})}, line) end local function dNote(txt) T(dScroll,
txt, 12, "\115\117\098", {Font = FR, Size = UDim2.new(1, 0, 0, 16)}).LayoutOrder = nx() end local function dCard(h) local f = mk("\070\114\097\109\101",
{Size = UDim2.new(1, 0, 0, h), LayoutOrder = nx()}, dScroll) th(f, "\112\097\110\101\108\050"); rc(f, 18) local fst = sk(f, 0.88) glassLite(f) fx(f, 1)
local rbar = mk("\070\114\097\109\101", {AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 7, 0.5, 0), Size = UDim2.new(0, 3, 0, 0), ZIndex =
3}, f) th(rbar, "\116\101\120\116\098\103"); rbar.BackgroundTransparency = 0.2; pill(rbar) f.MouseEnter:Connect(function() tw(fst, 0.2, {Transparency =
0.4}) tw(rbar, 0.45, {Size = UDim2.new(0, 3, 0.5, 0)}, Enum.EasingStyle.Quint) end) f.MouseLeave:Connect(function() tw(fst, 0.3, {Transparency = 0.88})
tw(rbar, 0.25, {Size = UDim2.new(0, 3, 0, 0)}) end) return f end local function dInput(ph, text, h) local f = dCard(h or 46) local b = mk("\084\101\120\116\066\111\120",
{Text = text or "", PlaceholderText = ph, PlaceholderColor3 = col("\115\117\098"), ClearTextOnFocus = false, Font = FM, TextSize = 14, TextXAlignment =
Enum.TextXAlignment.Left, TextYAlignment = h and Enum.TextYAlignment.Top or Enum.TextYAlignment.Center, MultiLine = h ~= nil, TextWrapped = true, Position
= UDim2.fromOffset(16, h and 8 or 0), Size = UDim2.new(1, -32, 1, h and -16 or 0)}, f) th(b, "\116\101\120\116") return b end local function dBtns(items)
local f = mk("\070\114\097\109\101", {Size = UDim2.new(1, 0, 0, 54), LayoutOrder = nx()}, dScroll) local n = #items for i, it in ipairs(items) do local
b = Btn(f, it[1], false, UDim2.new(1 / n, -8, 1, 0), UDim2.new((i - 1) / n, 4, 0, 0), nil) b.TextSize = 13 b.TextWrapped = true if it[3] then local edge
= sk(b, 0.45) edge.Color = Color3.fromRGB(255, 96, 96) end if it[3] then armed(b, it[1], it[2]) else b.MouseButton1Click:Connect(it[2]) end end end local
function who() return SR.target or lp.Name end local function dFields(page, fields) local setters, name = {}, who() for _, f in ipairs(fields) do local
key, kind, mx = f[1], f[3], f[4] local c = dCard(52) T(c, f[2], 14, "\116\101\120\116", {Font = FM, Position = UDim2.fromOffset(18, 0), Size = UDim2.new(0.5,
-18, 1, 0)}) local function send(v, ok) callCmd("\083\101\116\070\105\101\108\100", {target = name, page = page, key = key, value = v}, function(a, b)
if a then ok() notify(b or "\083\097\118\101\100") else notify(b or "\084\104\101\032\115\101\114\118\101\114\032\115\097\105\100\032\110\111") end end,
"\076\105\098\114\097\114\121") end if kind == "\098\111\111\108" then local cur local b local function show() b.Text = (cur == nil) and "\045\045" or
(cur and "\079\078" or "\079\070\070") end b = Btn(c, "\045\045", false, UDim2.fromOffset(92, 34), UDim2.new(1, -110, 0.5, -17), function() if cur == nil
then notify("\078\111\032\118\097\108\117\101\032\102\114\111\109\032\116\104\101\032\115\101\114\118\101\114\032\121\101\116") return end local nv = not
cur send(nv, function() cur = nv; show() end) end) setters[key] = function(v) cur = v and true or false; show() end else local box = mk("\084\101\120\116\066\111\120",
{Text = "", PlaceholderText = "\045\045", PlaceholderColor3 = col("\115\117\098"), ClearTextOnFocus = false, Font = FB, TextSize = 14, Position = UDim2.new(1,
-190, 0.5, -16), Size = UDim2.fromOffset(172, 32)}, c) th(box, "\112\097\110\101\108"); th(box, "\116\101\120\116"); corner(box, 8); sk(box, 0.85); sheen(box,
8) local last = "" setters[key] = function(v) last = tostring(v); box.Text = last end box.FocusLost:Connect(function(enter) if not enter or box.Text ==
last then box.Text = last return end local v = box.Text if kind == "\110\117\109\098\101\114" then v = tonumber(v) if not v then notify("\084\121\112\101\032\097\032\118\097\108\105\100\032\110\117\109\098\101\114");
box.Text = last return end v = math.clamp(v, 0, mx or 100000) end send(v, function() last = tostring(v); box.Text = last end) end) end end local base =
dSub.Text local mine = dOrd local replied = false dSub.Text = base .. "\032\032\045\032\032\119\097\105\116\105\110\103\032\102\111\114\032\116\104\101\032\115\101\114\118\101\114"
local marker = dScroll:FindFirstChildWhichIsA("\071\117\105\079\098\106\101\099\116") task.spawn(function() for n = 1, 20 do task.wait(0.4) if replied
or not marker or not marker.Parent or mine ~= dOrd then return end dSub.Text = base .. "\032\032\045\032\032\119\097\105\116\105\110\103\032\102\111\114\032\116\104\101\032\115\101\114\118\101\114"
.. string.rep("\046", n % 4) end dSub.Text = "\078\111\032\114\101\112\108\121\032\102\114\111\109\032\116\104\101\032\115\101\114\118\101\114\046\032\067\104\101\099\107\032\116\104\097\116\032\076\086\067\111\109\109\097\110\100\115\095\115\101\114\118\101\114\032\104\097\110\100\108\101\115\032\071\101\116\070\105\101\108\100\115\046"
end) callCmd("\071\101\116\070\105\101\108\100\115", {target = name, page = page}, function(a, b) replied = true if not marker or not marker.Parent or
mine ~= dOrd then return end if a and type(b) == "\116\097\098\108\101" then local got = 0 for k, v in pairs(b) do if setters[k] then setters[k](v); got
= got + 1 end end dSub.Text = got > 0 and base or ("\084\104\101\032\115\101\114\118\101\114\032\115\101\110\116\032\110\111\032\118\097\108\117\101\115\032\102\111\114\032"
.. name .. "\032\040\099\104\101\099\107\032\071\101\116\070\105\101\108\100\115\032\105\110\032\076\086\067\111\109\109\097\110\100\115\095\115\101\114\118\101\114\041")
else dSub.Text = "\067\111\117\108\100\032\110\111\116\032\108\111\097\100\058\032" .. tostring(b or "\110\111\032\114\101\112\108\121\032\102\114\111\109\032\071\101\116\070\105\101\108\100\115")
end end) end local DP = {} local function act(key, rb) return function() local t = needTarget(); if t then callCmd(key, {target = t, reason = rb and rb.Text
or ""}, nil, "\076\105\098\114\097\114\121") end end end DP.Moderate = function() dHead("\082\101\097\115\111\110") local rb = dInput("\082\101\097\115\111\110\032\040\116\104\101\032\112\108\097\121\101\114\032\115\101\101\115\032\105\116\041",
"") local pre = {} for _, r in ipairs({"\069\120\112\108\111\105\116\105\110\103", "\066\117\103\032\097\098\117\115\101", "\072\097\114\097\115\115\109\101\110\116",
"\083\112\097\109\109\105\110\103", "\073\109\112\101\114\115\111\110\097\116\105\111\110"}) do pre[#pre + 1] = {r, function() rb.Text = r end} end dBtns(pre)
dHead("\077\111\100\101\114\097\116\101") dBtns({{"\075\073\076\076", function() local t = needTarget(); if t then SR.kill(t) end end, true}, {"\087\065\082\078",
act("\087\097\114\110", rb)}, {"\075\073\067\075", act("\075\105\099\107", rb), true}, {"\070\082\069\069\090\069", act("\070\114\101\101\122\101")}, {"\085\078\070\082\069\069\090\069",
act("\085\110\102\114\101\101\122\101")}, {"\087\065\084\067\072", act("\087\097\116\099\104")}}) dHead("\077\111\118\101") dBtns({{"\071\079\032\084\079\032\084\072\069\077",
function() local t = needTarget(); if t then run("\071\111\116\111", "\076\105\098\114\097\114\121", t) end end}, {"\066\082\073\078\071\032\072\069\082\069",
function() local t = needTarget(); if t then run("\066\114\105\110\103", "\076\105\098\114\097\114\121", t) end end}}) dHead("\083\097\118\101\100\032\100\097\116\097")
dBtns({{"\085\078\076\079\067\075\032\065\076\076\032\070\079\082\077\083", act("\085\110\108\111\099\107\070\111\114\109\115")}, {"\082\069\083\069\084\032\070\079\082\077\083",
act("\082\101\115\101\116\070\111\114\109\115"), true}, {"\065\076\076\032\068\082\065\071\079\078\032\066\065\076\076\083", act("\068\114\097\103\111\110\066\097\108\108\115")}})
dBtns({{"\070\073\076\076\032\073\078\086\069\078\084\079\082\089", act("\070\105\108\108\073\110\118\101\110\116\111\114\121")}, {"\067\076\069\065\082\032\073\078\086\069\078\084\079\082\089",
act("\067\108\101\097\114\073\110\118\101\110\116\111\114\121"), true}}) end DP.Bans = function() dHead("\066\097\110") local nb = dInput("\085\115\101\114\110\097\109\101\032\040\102\105\108\108\101\100\032\105\110\032\102\114\111\109\032\080\108\097\121\101\114\032\116\111\111\108\115\041",
SR.target or "") local rb = dInput("\082\101\097\115\111\110", "") local function ban(sec) return function() if nb.Text == "" then notify("\084\121\112\101\032\097\032\117\115\101\114\110\097\109\101\032\102\105\114\115\116")
return end callCmd("\066\097\110", {target = nb.Text, seconds = sec, reason = rb.Text}, nil, "\076\105\098\114\097\114\121") end end dBtns({{"\049\032\072\079\085\082",
ban(3600), true}, {"\049\032\068\065\089", ban(86400), true}, {"\055\032\068\065\089\083", ban(604800), true}}) dBtns({{"\049\052\032\068\065\089\083",
ban(1209600), true}, {"\051\048\032\068\065\089\083", ban(2592000), true}, {"\070\079\082\032\071\079\079\068", ban(0), true}}) dHead("\085\110\098\097\110")
local ub = dInput("\085\115\101\114\110\097\109\101\032\116\111\032\117\110\098\097\110", "") dBtns({{"\085\078\066\065\078", function() if ub.Text ==
"" then notify("\084\121\112\101\032\097\032\117\115\101\114\110\097\109\101\032\102\105\114\115\116") return end callCmd("\085\110\098\097\110", {target
= ub.Text}, nil, "\076\105\098\114\097\114\121") end}}) end DP.Staff = function() dHead("\065\100\100\032\115\111\109\101\098\111\100\121") local nb =
dInput("\085\115\101\114\110\097\109\101\032\040\102\105\108\108\101\100\032\105\110\032\102\114\111\109\032\080\108\097\121\101\114\032\116\111\111\108\115\041",
SR.target or "") local function rank(r) return function() if nb.Text == "" then notify("\084\121\112\101\032\097\032\117\115\101\114\110\097\109\101\032\102\105\114\115\116")
return end callCmd("\083\101\116\082\097\110\107", {target = nb.Text, rank = r}, nil, "\076\105\098\114\097\114\121") end end local function cmd(k) return
function() if nb.Text == "" then notify("\084\121\112\101\032\097\032\117\115\101\114\110\097\109\101\032\102\105\114\115\116") return end callCmd(k, {target
= nb.Text}, nil, "\076\105\098\114\097\114\121") end end dBtns({{"\077\065\075\069\032\084\082\073\065\076\032\077\079\068", rank("\116\114\105\097\108"),
true}, {"\077\065\075\069\032\077\079\068\069\082\065\084\079\082", rank("\109\111\100"), true}}) dBtns({{"\077\065\075\069\032\083\069\078\073\079\082\032\077\079\068",
rank("\115\101\110\105\111\114"), true}, {"\077\065\075\069\032\072\069\065\068\032\077\079\068", rank("\104\101\097\100"), true}}) dHead("\067\104\097\110\103\101\032\097\032\114\097\110\107")
dBtns({{"\080\082\079\077\079\084\069", cmd("\080\114\111\109\111\116\101"), true}, {"\068\069\077\079\084\069", cmd("\068\101\109\111\116\101"), true},
{"\082\069\077\079\086\069", cmd("\082\101\109\111\118\101\083\116\097\102\102"), true}}) end DP.Announce = function() dHead("\065\110\110\111\117\110\099\101\109\101\110\116")
local ab = dInput("\087\104\097\116\032\115\104\111\117\108\100\032\101\118\101\114\121\098\111\100\121\032\114\101\097\100\063", "", 100) local function
say(scope) return function() if ab.Text == "" then notify("\087\114\105\116\101\032\097\032\109\101\115\115\097\103\101\032\102\105\114\115\116") return
end callCmd("\065\110\110\111\117\110\099\101", {text = ab.Text, scope = scope}, nil, "\076\105\098\114\097\114\121") end end dBtns({{"\084\072\073\083\032\083\069\082\086\069\082",
say("\115\101\114\118\101\114")}, {"\069\086\069\082\089\032\083\069\082\086\069\082", say("\097\108\108"), true}}) dHead("\084\111\117\114\110\097\109\101\110\116\032\111\102\032\080\111\119\101\114")
dBtns({{"\083\084\065\082\084\032\084\072\069\032\084\079\085\082\078\065\077\069\078\084", function() run("\084\111\117\114\110\097\109\101\110\116",
"\076\105\098\114\097\114\121") end}}) end DP.Restart = function() dHead("\082\101\115\116\097\114\116") dNote("\080\108\097\121\101\114\115\032\103\101\116\032\097\032\119\097\114\110\105\110\103\032\102\105\114\115\116\046\032\085\115\101\032\119\105\116\104\032\099\097\114\101\046")
dBtns({{"\082\069\083\084\065\082\084\032\084\072\073\083\032\083\069\082\086\069\082", function() callCmd("\082\101\115\116\097\114\116", {scope = "\115\101\114\118\101\114"},
nil, "\076\105\098\114\097\114\121") end, true}, {"\082\069\083\084\065\082\084\032\069\086\069\082\089\032\083\069\082\086\069\082", function() callCmd("\082\101\115\116\097\114\116",
{scope = "\097\108\108"}, nil, "\076\105\098\114\097\114\121") end, true}}) end DP.Log = function() dHead("\087\104\097\116\032\121\111\117\032\112\114\101\115\115\101\100\032\116\104\105\115\032\115\101\115\115\105\111\110")
if #SR.log == 0 then dNote("\078\111\116\104\105\110\103\032\121\101\116\046") end for _, e in ipairs(SR.log) do local c = dCard(36) T(c, e, 12, "\115\117\098",
{Font = FM, Position = UDim2.fromOffset(16, 0), Size = UDim2.new(1, -32, 1, 0)}) end dBtns({{"\067\076\069\065\082\032\076\079\071", function() table.clear(SR.log);
openDetail("\076\111\103") end}}) end do local IY = { Movement = {{"\070\108\105\103\104\116", {{"\070\108\121", "\070\108\121\032\097\114\111\117\110\100\032\102\114\101\101\108\121",
true}, {"\070\108\121\032\115\112\101\101\100", "\072\111\119\032\102\097\115\116\032\121\111\117\032\102\108\121", "\115\108\105\100\101", 1, 150, 6}}},
{"\067\111\108\108\105\115\105\111\110", {{"\078\111\099\108\105\112", "\087\097\108\107\032\116\104\114\111\117\103\104\032\119\097\108\108\115", true},
{"\083\119\105\109", "\083\119\105\109\032\116\104\114\111\117\103\104\032\116\104\101\032\097\105\114", true}}}, {"\083\112\101\101\100", {{"\087\097\108\107\032\115\112\101\101\100",
"\072\111\119\032\102\097\115\116\032\121\111\117\032\114\117\110", "\115\108\105\100\101", 0, 200, 16}, {"\074\117\109\112\032\112\111\119\101\114", "\072\111\119\032\104\105\103\104\032\121\111\117\032\106\117\109\112",
"\115\108\105\100\101", 0, 300, 50}, {"\073\110\102\105\110\105\116\101\032\106\117\109\112", "\075\101\101\112\032\106\117\109\112\105\110\103\032\109\105\100\045\097\105\114",
true}, {"\071\114\097\118\105\116\121", "\072\111\119\032\104\097\114\100\032\121\111\117\032\102\097\108\108", "\115\108\105\100\101", 0, 400, 196}}}},
Teleport = {{"\084\111\032\112\108\097\121\101\114\115", {{"\071\111\032\116\111", "\074\117\109\112\032\116\111\032\116\104\101\032\112\108\097\121\101\114"},
{"\066\114\105\110\103", "\080\117\108\108\032\116\104\101\032\112\108\097\121\101\114\032\116\111\032\121\111\117"}, {"\076\111\111\112\032\103\111\032\116\111",
"\075\101\101\112\032\102\111\108\108\111\119\105\110\103\032\116\104\101\109", true}}}, {"\084\111\032\112\108\097\099\101\115", {{"\080\111\115\105\116\105\111\110",
"\071\111\032\116\111\032\116\121\112\101\100\032\099\111\111\114\100\105\110\097\116\101\115"}, {"\079\102\102\115\101\116", "\077\111\118\101\032\098\121\032\097\110\032\097\109\111\117\110\116"},
{"\084\104\114\111\117\103\104\032\119\097\108\108", "\083\116\101\112\032\116\104\114\111\117\103\104\032\119\104\097\116\032\105\115\032\097\104\101\097\100"},
{"\084\080\032\116\111\111\108", "\067\108\105\099\107\032\116\111\032\116\101\108\101\112\111\114\116"}}}, {"\087\097\108\107\105\110\103", {{"\084\080\032\119\097\108\107",
"\070\097\115\116\101\114\032\116\101\108\101\112\111\114\116\032\115\116\101\112\115", true}, {"\087\097\108\107\032\116\111", "\087\097\108\107\032\111\118\101\114\032\116\111\032\116\104\101\032\112\108\097\121\101\114"}}}},
ESP = {{"\083\101\101\032\112\108\097\121\101\114\115", {{"\069\083\080", "\080\108\097\121\101\114\115\058\032\110\097\109\101\044\032\100\105\115\116\097\110\099\101\044\032\104\101\097\108\116\104",
true}, {"\078\080\067\032\069\083\080", "\078\080\067\115\032\105\110\032\111\114\097\110\103\101", true}, {"\073\116\101\109\032\069\083\080", "\084\111\111\108\115\032\097\110\100\032\112\105\099\107\117\112\115\032\105\110\032\098\108\117\101",
true}, {"\067\104\097\109\115", "\067\111\108\111\117\114\101\100\032\098\111\100\105\101\115\032\116\104\114\111\117\103\104\032\119\097\108\108\115",
true}}}, {"\083\101\101\032\116\104\114\111\117\103\104", {{"\088\045\114\097\121", "\077\097\107\101\032\116\104\101\032\109\097\112\032\115\101\101\045\116\104\114\111\117\103\104",
true}, {"\076\111\099\097\116\101", "\072\105\103\104\108\105\103\104\116\032\111\110\101\032\112\108\097\121\101\114", true}}}}, FOV = {{"\070\105\101\108\100\032\111\102\032\118\105\101\119",
{{"\070\105\101\108\100\032\111\102\032\118\105\101\119", "\072\111\119\032\119\105\100\101\032\116\104\101\032\099\097\109\101\114\097\032\115\101\101\115",
"\115\108\105\100\101", 30, 120, 70}, {"\077\097\120\032\122\111\111\109", "\072\111\119\032\102\097\114\032\111\117\116\032\121\111\117\032\099\097\110\032\103\111",
"\115\108\105\100\101", 10, 500, 128}, {"\077\105\110\032\122\111\111\109", "\072\111\119\032\099\108\111\115\101\032\121\111\117\032\099\097\110\032\103\101\116",
"\115\108\105\100\101", 0, 100, 1}, {"\070\105\120\032\099\097\109\101\114\097", "\080\117\116\032\116\104\101\032\099\097\109\101\114\097\032\098\097\099\107"}}},
{"\083\112\101\099\116\097\116\101", {{"\086\105\101\119\032\112\108\097\121\101\114", "\087\097\116\099\104\032\116\104\114\111\117\103\104\032\116\104\101\105\114\032\099\097\109\101\114\097",
true}, {"\070\114\101\101\099\097\109", "\070\108\121\032\116\104\101\032\099\097\109\101\114\097\032\111\110\032\105\116\115\032\111\119\110", true}}}},
Avatar = {{"\080\111\115\101", {{"\083\105\116", "\083\105\116\032\100\111\119\110\032\119\104\101\114\101\032\121\111\117\032\097\114\101"}, {"\076\097\121",
"\076\105\101\032\102\108\097\116"}, {"\083\116\117\110", "\071\111\032\108\105\109\112", true}}}, {"\066\111\100\121", {{"\073\110\118\105\115\105\098\108\101",
"\072\105\100\101\032\121\111\117\114\032\099\104\097\114\097\099\116\101\114", true}, {"\082\101\115\101\116", "\082\101\115\112\097\119\110\032\121\111\117\114\032\099\104\097\114\097\099\116\101\114"},
{"\082\101\102\114\101\115\104", "\082\101\115\112\097\119\110\032\105\110\032\116\104\101\032\115\097\109\101\032\115\112\111\116"}}}}, Players = {{"\076\111\111\107",
{{"\086\105\101\119", "\087\097\116\099\104\032\116\104\105\115\032\112\108\097\121\101\114", true}, {"\065\099\099\111\117\110\116\032\097\103\101", "\068\097\121\115\032\115\105\110\099\101\032\116\104\101\121\032\106\111\105\110\101\100"},
{"\085\115\101\114\032\073\068", "\083\104\111\119\032\116\104\101\105\114\032\073\068"}, {"\073\110\115\112\101\099\116", "\079\112\101\110\032\116\104\101\105\114\032\097\118\097\116\097\114"}}},
{"\067\111\110\116\114\111\108", {{"\070\114\101\101\122\101", "\072\111\108\100\032\116\104\101\109\032\105\110\032\112\108\097\099\101", true}}}}, Lighting
= {{"\084\105\109\101", {{"\068\097\121", "\066\114\105\103\104\116\032\109\105\100\100\097\121\032\115\107\121"}, {"\078\105\103\104\116", "\068\097\114\107\032\110\105\103\104\116\032\115\107\121"},
{"\084\105\109\101\032\111\102\032\100\097\121", "\072\111\117\114\032\111\102\032\116\104\101\032\100\097\121", "\115\108\105\100\101", 0, 24, 14}}},
{"\076\105\103\104\116", {{"\070\117\108\108\098\114\105\103\104\116", "\078\111\032\100\097\114\107\032\097\114\101\097\115", true}, {"\078\111\032\102\111\103",
"\067\108\101\097\114\032\116\104\101\032\100\105\115\116\097\110\099\101", true}, {"\066\114\105\103\104\116\110\101\115\115", "\072\111\119\032\098\114\105\103\104\116\032\116\104\101\032\109\097\112\032\105\115",
"\115\108\105\100\101", 0, 10, 2}, {"\082\101\115\116\111\114\101", "\080\117\116\032\108\105\103\104\116\105\110\103\032\098\097\099\107"}}}}, Waypoints
= {{"\083\097\118\101", {{"\083\101\116\032\119\097\121\112\111\105\110\116", "\083\097\118\101\032\119\104\101\114\101\032\121\111\117\032\115\116\097\110\100"},
{"\068\101\108\101\116\101", "\082\101\109\111\118\101\032\116\104\101\032\110\097\109\101\100\032\111\110\101"}, {"\067\108\101\097\114\032\097\108\108",
"\082\101\109\111\118\101\032\101\118\101\114\121\032\119\097\121\112\111\105\110\116"}}}, {"\085\115\101", {{"\071\111\032\116\111\032\119\097\121\112\111\105\110\116",
"\074\117\109\112\032\116\111\032\116\104\101\032\110\097\109\101\100\032\111\110\101"}, {"\076\105\115\116", "\083\104\111\119\032\097\108\108\032\119\097\121\112\111\105\110\116\115"}}}},
Gear = {{"\084\111\111\108\115", {{"\069\113\117\105\112\032\097\108\108", "\072\111\108\100\032\101\118\101\114\121\032\116\111\111\108"}, {"\085\110\101\113\117\105\112\032\097\108\108",
"\080\117\116\032\116\111\111\108\115\032\097\119\097\121"}, {"\068\114\111\112\032\116\111\111\108\115", "\068\114\111\112\032\119\104\097\116\032\121\111\117\032\099\097\114\114\121"}}},
{"\069\120\116\114\097\115", {{"\084\111\111\108\032\108\105\115\116", "\083\101\101\032\119\104\097\116\032\105\115\032\097\118\097\105\108\097\098\108\101"},
{"\082\101\109\111\118\101\032\104\097\116\115", "\084\097\107\101\032\097\099\099\101\115\115\111\114\105\101\115\032\111\102\102"}, {"\066\117\105\108\100\032\116\111\111\108\115",
"\071\101\116\032\098\117\105\108\100\105\110\103\032\116\111\111\108\115"}}}}, Fun = {{"\077\111\118\101\115", {{"\083\112\105\110", "\083\112\105\110\032\111\110\032\116\104\101\032\115\112\111\116",
true}, {"\070\108\111\097\116", "\072\111\118\101\114\032\097\098\111\118\101\032\103\114\111\117\110\100", true}}}, {"\069\109\111\116\101\115", {{"\068\097\110\099\101",
"\076\111\111\112\032\097\032\100\097\110\099\101", true}, {"\069\109\111\116\101", "\080\108\097\121\032\116\104\101\032\110\097\109\101\100\032\101\109\111\116\101"}}},
{"\070\108\105\110\103", {{"\070\108\105\110\103", "\076\097\117\110\099\104\032\116\104\101\032\112\105\099\107\101\100\032\112\108\097\121\101\114"},
{"\087\097\108\107\032\102\108\105\110\103", "\070\108\105\110\103\032\119\104\111\101\118\101\114\032\121\111\117\032\116\111\117\099\104", true}, {"\079\114\098\105\116",
"\067\105\114\099\108\101\032\116\104\101\032\112\105\099\107\101\100\032\112\108\097\121\101\114", true}, {"\065\110\116\105\032\102\108\105\110\103",
"\079\116\104\101\114\115\032\099\097\110\110\111\116\032\098\117\109\112\032\121\111\117", true}}}}, Server = {{"\074\111\105\110", {{"\082\101\106\111\105\110",
"\076\101\097\118\101\032\097\110\100\032\099\111\109\101\032\098\097\099\107"}, {"\083\101\114\118\101\114\032\104\111\112", "\070\105\110\100\032\097\110\111\116\104\101\114\032\115\101\114\118\101\114"},
{"\074\111\105\110\032\112\108\097\121\101\114", "\070\111\108\108\111\119\032\116\104\101\032\110\097\109\101\100\032\112\108\097\121\101\114"}}}, {"\073\110\102\111",
{{"\074\111\098\032\073\068", "\083\104\111\119\032\116\104\105\115\032\115\101\114\118\101\114\039\115\032\073\068"}, {"\083\101\114\118\101\114\032\105\110\102\111",
"\080\108\097\121\101\114\115\032\097\110\100\032\117\112\116\105\109\101"}}}}, Utility = {{"\072\101\108\112\101\114\115", {{"\065\110\116\105\032\065\070\075",
"\083\116\111\112\032\105\100\108\101\032\107\105\099\107\115", true}, {"\067\108\105\099\107\032\084\080", "\072\111\108\100\032\097\032\107\101\121\032\097\110\100\032\099\108\105\099\107",
true}, {"\067\111\110\115\111\108\101", "\079\112\101\110\032\116\104\101\032\111\117\116\112\117\116\032\108\111\103"}}}, {"\080\097\110\101\108", {{"\067\111\109\109\097\110\100\115",
"\069\118\101\114\121\032\099\111\109\109\097\110\100\032\105\110\032\111\110\101\032\108\105\115\116"}, {"\075\101\121\098\105\110\100\115", "\083\101\116\032\121\111\117\114\032\104\111\116\107\101\121\115"},
{"\083\101\116\116\105\110\103\115", "\080\097\110\101\108\032\111\112\116\105\111\110\115"}}}}, } local IYARG = {Teleport = "\067\111\111\114\100\105\110\097\116\101\115\032\111\114\032\111\102\102\115\101\116",
Waypoints = "\087\097\121\112\111\105\110\116\032\110\097\109\101", Server = "\080\108\097\121\101\114\032\110\097\109\101", Fun = "\069\109\111\116\101\032\110\097\109\101"}
local on = {} local MAP = {} for e in ([[Fly:fly,unfly|Fly speed:flyspeed|Noclip:noclip,clip|Swim:swim,unswim|Walk speed:speed|Jump power:jumppower|Infinite jump:infjump,uninfjump|Gravity:gravity|
					Go to:goto,,t|Bring:bring,,t|Loop go to:loopgoto,unloopgoto,t|Position:tppos,,i|Offset:offset,,i|Through wall:thru|TP tool:tptool|TP walk:tpwalk,untpwalk|Walk to:walkto,,t|
					ESP:esp,noesp|NPC ESP:npcesp,unnpcesp|Item ESP:itemesp,unitemesp|Chams:chams,nochams|X-ray:xray,unxray|Locate:locate,unlocate,t|Field of view:fov|Max zoom:maxzoom|Min zoom:minzoom|Fix camera:fixcam|View player:view,unview,t|Freecam:freecam,unfreecam|
					Sit:sit|Lay:lay|Stun:stun,unstun|Invisible:invisible,visible|Reset:reset|Refresh:refresh|View:view,unview,t|Account age:age,,t|User ID:userid,,t|Inspect:inspect,,t|Freeze:freeze,thaw,t|
					Day:day|Night:night|Time of day:time|Fullbright:loopfullbright,unfullbright|No fog:nofog,unnofog|Brightness:brightness|Restore:restorelighting|
					Set waypoint:setwaypoint,,i|Delete:deletewaypoint,,i|Clear all:clearwaypoints|Go to waypoint:waypoint,,i|List:waypoints|Equip all:equiptools|Unequip all:unequiptools|Drop tools:droptools|Tool list:tools|Remove hats:removehats|Build tools:btools|
					Spin:spin,unspin|Float:float,unfloat|Dance:dance,undance|Emote:emote,,i|Fling:fling,,t|Walk fling:walkfling,unwalkfling|Orbit:orbit,unorbit,t|Anti fling:antifling,unantifling|
					Rejoin:rejoin|Server hop:serverhop|Job ID:jobid|Server info:serverinfo|Anti AFK:antiafk,unantiafk|Click TP:clicktp,clicktp|Console:console|Commands:cmds]]):gmatch("\091\094\124\093\043")
do local title, rest = e:match("\094\037\115\042\040\046\045\041\058\040\046\042\041\036") MAP[title] = string.split((rest:gsub("\037\115\043\036", "")),
"\044") end local valueBox local function fire(title, state, value) local m = MAP[title] if not m or not SR.cmd then notify(title .. "\032\105\115\032\110\111\116\032\104\111\111\107\101\100\032\117\112\032\121\101\116")
return false end local name, arg = m[1], value if state == false then name = m[2] end if state ~= false and m[3] == "\116" then arg = SR.target if not
arg then notify("\080\105\099\107\032\097\032\112\108\097\121\101\114\032\102\105\114\115\116") return false end elseif m[3] == "\105" then arg = valueBox
and valueBox.Text or "" if arg == "" then notify("\084\121\112\101\032\097\032\118\097\108\117\101\032\102\105\114\115\116") return false end arg = arg:gsub("\044",
"\032") end return SR.cmd(name, arg and (name .. "\032" .. tostring(arg)) or name) end local rgb = Color3.fromRGB local UIS = game:GetService("\085\115\101\114\073\110\112\117\116\083\101\114\118\105\099\101")
local function head(txt, col) local f = mk("\070\114\097\109\101", {Size = UDim2.new(1, 0, 0, 30), LayoutOrder = nx()}, dScroll) local dot = mk("\070\114\097\109\101",
{Position = UDim2.fromOffset(4, 10), Size = UDim2.fromOffset(4, 16), BackgroundColor3 = col, BackgroundTransparency = 0}, f) pill(dot) T(f, txt:upper(),
13, "\116\101\120\116", {Position = UDim2.fromOffset(18, 8), Size = UDim2.new(1, -24, 0, 20)}) end local function shell(parent, col, order) local f = mk("\070\114\097\109\101",
{LayoutOrder = order}, parent) th(f, "\112\097\110\101\108\050"); rc(f, 18) local st = sk(f, 0.8); st.Color = col local glow = mk("\070\114\097\109\101",
{Size = UDim2.fromScale(1, 1), BackgroundColor3 = col, BackgroundTransparency = 0.93}, f) rc(glow, 18) mk("\085\073\071\114\097\100\105\101\110\116", {Transparency
= NumberSequence.new({NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.7, 1), NumberSequenceKeypoint.new(1, 1)})}, glow) f.MouseEnter:Connect(function()
tw(st, 0.2, {Transparency = 0.15}) end) f.MouseLeave:Connect(function() tw(st, 0.3, {Transparency = 0.8}) end) return f, glow end local function labels(f,
c, right) T(f, c[1], 16, "\116\101\120\116", {Position = UDim2.fromOffset(18, 14), Size = UDim2.new(1, -right, 0, 22), Z = 2}) T(f, c[2], 12, "\115\117\098",
{Font = FR, Position = UDim2.fromOffset(18, 40), Size = UDim2.new(1, -right, 0, 16), Z = 2}) end local function switchCard(grid, c, i, col, key) local
f, glow = shell(grid, col, i) labels(f, c, 100) local track = mk("\070\114\097\109\101", {Position = UDim2.new(1, -72, 0.5, -13), Size = UDim2.fromOffset(52,
26), BackgroundColor3 = col, ZIndex = 2}, f) pill(track) local ts = sk(track, 0.4); ts.Color = col local knob = mk("\070\114\097\109\101", {Size = UDim2.fromOffset(20,
20), BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = 0, ZIndex = 3}, track) pill(knob) local function show(t) local v = on[key] tw(knob,
t, {Position = UDim2.fromOffset(v and 29 or 3, 3)}, Enum.EasingStyle.Quint) tw(track, t, {BackgroundTransparency = v and 0.1 or 0.85}) tw(glow, t, {BackgroundTransparency
= v and 0.85 or 0.93}) tw(knob, t, {BackgroundColor3 = (v and S.mode ~= "\108\105\103\104\116") and rgb(24, 24, 28) or rgb(255, 255, 255)}) end show(0)
local hit = mk("\084\101\120\116\066\117\116\116\111\110", {Text = "", Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, ZIndex = 4}, f) hit.MouseButton1Click:Connect(function()
if fire(c[1], not on[key]) then on[key] = not on[key]; show(0.35) end end) end local function runCard(grid, c, i, col) local f, glow = shell(grid, col,
i) labels(f, c, 84) local dot = mk("\070\114\097\109\101", {Position = UDim2.new(1, -60, 0.5, -20), Size = UDim2.fromOffset(40, 40), BackgroundColor3 =
col, BackgroundTransparency = 0.88, ZIndex = 2}, f) pill(dot) local arrow = T(dot, "\062", 18, "\116\101\120\116", {Size = UDim2.fromScale(1, 1), Z = 3})
arrow.TextXAlignment = Enum.TextXAlignment.Center local hit = mk("\084\101\120\116\066\117\116\116\111\110", {Text = "", Size = UDim2.fromScale(1, 1),
BackgroundTransparency = 1, ZIndex = 4}, f) hit.MouseEnter:Connect(function() tw(dot, 0.25, {BackgroundTransparency = 0.7}) end) hit.MouseLeave:Connect(function()
tw(dot, 0.3, {BackgroundTransparency = 0.88}) end) hit.MouseButton1Click:Connect(function() glow.BackgroundTransparency = 0.75; tw(glow, 0.6, {BackgroundTransparency
= 0.93}) fire(c[1]) end) end local function slideCard(c, col, key) local mn, mx = c[4], c[5] local f = shell(dScroll, col, nx()) f.Size = UDim2.new(1,
0, 0, 94) labels(f, c, 120) local num = T(f, "", 26, "\116\101\120\116", {Position = UDim2.new(1, -110, 0, 16), Size = UDim2.fromOffset(90, 32), Z = 2})
num.TextXAlignment = Enum.TextXAlignment.Right local bar = mk("\070\114\097\109\101", {Position = UDim2.fromOffset(18, 70), Size = UDim2.new(1, -36, 0,
6), BackgroundColor3 = col, BackgroundTransparency = 0.8, ZIndex = 2}, f) pill(bar) local fill = mk("\070\114\097\109\101", {BackgroundColor3 = col, BackgroundTransparency
= 0, ZIndex = 3}, bar) pill(fill) local knob = mk("\070\114\097\109\101", {AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.fromOffset(16, 16), BackgroundColor3
= Color3.new(1, 1, 1), BackgroundTransparency = 0, ZIndex = 4}, bar) pill(knob) local function show() local v = on[key] or c[6] local p = math.clamp((v
- mn) / (mx - mn), 0, 1) fill.Size = UDim2.fromScale(p, 1); knob.Position = UDim2.fromScale(p, 0.5); num.Text = tostring(v) end show() local hit = mk("\084\101\120\116\066\117\116\116\111\110",
{Text = "", Position = UDim2.fromOffset(12, 60), Size = UDim2.new(1, -24, 0, 26), BackgroundTransparency = 1, ZIndex = 5}, f) local function set(x) local
p = math.clamp((x - bar.AbsolutePosition.X) / math.max(bar.AbsoluteSize.X, 1), 0, 1) on[key] = math.floor(mn + (mx - mn) * p + 0.5); show() end hit.InputBegan:Connect(function(io)
if io.UserInputType ~= Enum.UserInputType.MouseButton1 and io.UserInputType ~= Enum.UserInputType.Touch then return end dScroll.ScrollingEnabled = false
set(io.Position.X) local move, up move = UIS.InputChanged:Connect(function(m) if m.UserInputType == Enum.UserInputType.MouseMovement or m.UserInputType
== Enum.UserInputType.Touch then set(m.Position.X) end end) up = UIS.InputEnded:Connect(function(e) if e.UserInputType == io.UserInputType then move:Disconnect();
up:Disconnect() dScroll.ScrollingEnabled = true fire(c[1], nil, on[key]) end end) end) end for page, groups in pairs(IY) do DP[page] = function() local
col = (S.mode == "\108\105\103\104\116") and rgb(44, 54, 86) or rgb(255, 255, 255) if page ~= "\080\108\097\121\101\114\115" and page ~= "\084\101\108\101\112\111\114\116"
then dSub.Text = "\084\097\114\103\101\116\058\032" .. (SR.target or "\110\111\098\111\100\121\032\112\105\099\107\101\100") end valueBox = nil if IYARG[page]
then head("\086\097\108\117\101", col); valueBox = dInput(IYARG[page], "") end for _, g in ipairs(groups) do head(g[1], col) local cards = {} for _, c
in ipairs(g[2]) do if c[3] == "\115\108\105\100\101" then slideCard(c, col, page .. c[1]) else cards[#cards + 1] = c end end if #cards > 0 then local grid
= mk("\070\114\097\109\101", {Size = UDim2.new(1, 0, 0, math.ceil(#cards / 2) * 82 - 10), LayoutOrder = nx()}, dScroll) local gl = Instance.new("\085\073\071\114\105\100\076\097\121\111\117\116")
gl.CellSize = UDim2.new(0.5, -6, 0, 72); gl.CellPadding = UDim2.fromOffset(10, 10); gl.SortOrder = Enum.SortOrder.LayoutOrder; gl.Parent = grid for i,
c in ipairs(cards) do if c[3] then switchCard(grid, c, i, col, page .. c[1]) else runCard(grid, c, i, col) end end end end end end end openDetail = function(name)
closing = closing + 1 local fresh = not isOpen or openName ~= name local entering = not isOpen isOpen = true openName = name pickTxt.Text = SR.target or
"\083\101\108\101\099\116\032\097\032\112\108\097\121\101\114" pickHold.Visible = name == "\077\111\100\101\114\097\116\101" or name == "\080\108\097\121\101\114\115"
or name == "\084\101\108\101\112\111\114\116" or name == "\069\083\080" or name == "\070\079\086" or name == "\070\117\110" or FIELDS[name] ~= nil for
_, c in ipairs(dScroll:GetChildren()) do if c:IsA("\071\117\105\079\098\106\101\099\116") then c:Destroy() end end dOrd = 0 dTitle.Text = name local fp
= FIELDS[name] if fp then dSub.Text = "\069\100\105\116\105\110\103\032" .. who() .. (SR.target and "" or "\032\032\040\121\111\117\032\045\032\112\105\099\107\032\115\111\109\101\111\110\101\032\105\110\032\080\108\097\121\101\114\032\116\111\111\108\115\032\116\111\032\101\100\105\116\032\116\104\101\109\041")
dFields(name, fp) else dSub.Text = "\084\097\114\103\101\116\058\032" .. (SR.target or "\110\111\098\111\100\121\032\112\105\099\107\101\100\032\045\032\117\115\101\032\116\104\101\032\100\114\111\112\100\111\119\110\032\105\110\032\080\108\097\121\101\114\032\116\111\111\108\115")
if DP[name] then DP[name]() end end dScroll.CanvasPosition = Vector2.new(0, 0) if entering then fadeFrame(libScroll, lib, false, 0.2, UDim2.new(), UDim2.fromOffset(-30,
0)) fadeFrame(detail, lib, true, 0.42, UDim2.fromOffset(46, 0), UDim2.new()) end if not fresh or not S.anim then return end local rows = {} for _, c in
ipairs(dScroll:GetChildren()) do if c:IsA("\071\117\105\079\098\106\101\099\116") then rows[#rows + 1] = c end end table.sort(rows, function(x, y) return
x.LayoutOrder < y.LayoutOrder end) for i, c in ipairs(rows) do local sc = Instance.new("\085\073\083\099\097\108\101") sc.Scale = 0.95 sc.Parent = c task.delay(math.min(i
- 1, 10) * 0.028 / S.speed, function() tw(sc, 0.45, {Scale = 1}) end) end end SR.open = function(name) go("\076\105\098\114\097\114\121"); openDetail(name)
end for i, h in ipairs(HUB) do local t = mk("\084\101\120\116\066\117\116\116\111\110", {Text = "", LayoutOrder = i}, hg) homeCard(t, i); local st = sk(t,
0.88) local hN = T(t, h[1]:upper(), 16, "\116\101\120\116", {Position = UDim2.fromOffset(14, 16), Size = UDim2.new(1, -20, 0, 22), Z = 2}) local hBar =
mk("\070\114\097\109\101", {Position = UDim2.fromOffset(14, 44), Size = UDim2.fromOffset(22, 3), ZIndex = 2}, t) th(hBar, "\116\101\120\116\098\103");
hBar.BackgroundTransparency = 0.7; pill(hBar) local hD = T(t, h[2], 12, "\115\117\098", {Font = FM, Position = UDim2.new(0, 14, 1, -48), Size = UDim2.new(1,
-24, 0, 36), Z = 2}) hD.TextWrapped = true fx(t, 1.06) table.insert(tiles, {t, h[1]}) t.MouseEnter:Connect(function() tw(st, 0.2, {Transparency = 0.35})
tw(hN, 0.45, {Position = UDim2.fromOffset(19, 16)}, Enum.EasingStyle.Quint) tw(hD, 0.45, {Position = UDim2.new(0, 19, 1, -48)}, Enum.EasingStyle.Quint)
tw(hBar, 0.5, {Size = UDim2.fromOffset(64, 3), Position = UDim2.fromOffset(19, 44), BackgroundTransparency = 0.15}, Enum.EasingStyle.Quint) end) t.MouseLeave:Connect(function()
tw(st, 0.3, {Transparency = 0.88}) tw(hN, 0.3, {Position = UDim2.fromOffset(14, 16)}) tw(hD, 0.3, {Position = UDim2.new(0, 14, 1, -48)}) tw(hBar, 0.3,
{Size = UDim2.fromOffset(22, 3), Position = UDim2.fromOffset(14, 44), BackgroundTransparency = 0.7}) end) t.MouseButton1Click:Connect(function() bump("\076\105\098\114\097\114\121");
openDetail(h[1]) end) regSearch(h[1], h[2], "\076\105\098\114\097\114\121", function() go("\076\105\098\114\097\114\121"); openDetail(h[1]) end, t) end
end SR.scroll = nil end task.wait() local settings = Page("\083\101\116\116\105\110\103\115") T(settings, "\083\101\116\116\105\110\103\115", 38, "\116\101\120\116",
{Position = UDim2.fromOffset(30, 6), Size = UDim2.new(1, -60, 0, 48)}) local tabBar = mk("\070\114\097\109\101", {Position = UDim2.fromOffset(30, 62),
Size = UDim2.new(1, -60, 0, 40)}, settings) list(tabBar, 8, true) local content = mk("\070\114\097\109\101", {Position = UDim2.fromOffset(30, 114), Size
= UDim2.new(1, -60, 1, -122)}, settings) local TABS = {"\065\099\116\105\118\105\116\121", "\065\099\104\105\101\118\101\109\101\110\116\115", "\080\101\114\102\111\114\109\097\110\099\101",
"\065\112\112\101\097\114\097\110\099\101", "\083\121\115\116\101\109", "\066\117\103\115", "\073\110\102\111"} local tabPages, tabBtns = {}, {} local
curTab = nil ISL.Y() local function TabPage(name) local p = mk("\070\114\097\109\101", {Size = UDim2.fromScale(1, 1), Visible = false, ClipsDescendants
= true}, content) tabPages[name] = p return p end ISL.Y() local function tabColors() for name, b in pairs(tabBtns) do local act = (name == curTab) tw(b,
0.3, {BackgroundColor3 = act and col("\098\116\110") or col("\112\097\110\101\108\050"), BackgroundTransparency = act and 0 or 0.4, TextColor3 = act and
col("\098\116\110\116\101\120\116") or col("\115\117\098")}) end end table.insert(refreshers, tabColors) ISL.Y() local function setTab(name) if curTab
== name then return end local from = curTab curTab = name ISL.tab = name if from then fadeFrame(tabPages[from], content, false, 0.2, UDim2.new(), UDim2.fromOffset(-14,
0)) end fadeFrame(tabPages[name], content, true, 0.45, UDim2.fromOffset(0, 18), UDim2.new()) tabColors() if name == "\065\099\116\105\118\105\116\121"
and dashRefresh then task.defer(dashRefresh) end end for i, name in ipairs(TABS) do local w = #name * 9 + 34 local b = mk("\084\101\120\116\066\117\116\116\111\110",
{Text = name, Font = FB, TextSize = 13, Size = UDim2.fromOffset(w, 40), LayoutOrder = i, BackgroundTransparency = 0.4}, tabBar) pill(b) sk(b, 0.9); sheen(b)
tabBtns[name] = b fx(b, 1.05) b.MouseButton1Click:Connect(function() bump("\083\101\116\116\105\110\103\115"); setTab(name) end) end openTab = function(name)
go("\083\101\116\116\105\110\103\115") setTab(name) end local TABDESC = {Bugs = "\082\101\112\111\114\116\032\098\117\103\115\032\097\110\100\032\105\100\101\097\115",
Activity = "\080\108\097\121\116\105\109\101\044\032\115\101\115\115\105\111\110\032\116\105\109\101\032\097\110\100\032\115\116\097\116\115", Achievements
= "\071\111\097\108\115\032\121\111\117\032\099\097\110\032\117\110\108\111\099\107\032\098\121\032\117\115\105\110\103\032\076\045\086", Performance =
"\070\080\083\044\032\112\105\110\103\044\032\067\080\085\044\032\071\080\085\032\097\110\100\032\103\114\097\112\104\105\099\115\032\113\117\097\108\105\116\121",
Appearance = "\084\104\101\109\101\044\032\099\111\108\111\114\115\044\032\103\108\097\115\115\032\097\110\100\032\097\110\105\109\097\116\105\111\110\032\115\112\101\101\100",
System = "\083\101\114\118\101\114\032\105\110\102\111\044\032\114\101\115\101\116\032\097\110\100\032\104\105\100\101", Info = "\072\111\119\032\116\111\032\117\115\101\032\076\045\086\044\032\097\098\111\117\116\032\116\104\101\032\111\119\110\101\114\032\097\110\100\032\116\104\101\032\115\099\114\105\112\116"}
for _, n in ipairs(TABS) do regSearch(n, TABDESC[n], "\083\101\116\116\105\110\103\115", function() openTab(n) end, tabBtns[n]) end ISL.Y() local function
Stat(parent, label, n, variant) local c = mk("\070\114\097\109\101", {Size = UDim2.new(1 / n, -(12 * (n - 1)) / n, 1, 0)}, parent) th(c, "\112\097\110\101\108");
rc(c, 18); sk(c, 0.92); glassAuto(c, 18) T(c, label, 12, "\115\117\098", {Font = FM, Position = UDim2.fromOffset(16, 14), Size = UDim2.new(1, -32, 0, 16)})
local v = T(c, "\045", 28, "\116\101\120\116", {Position = UDim2.fromOffset(16, 38), Size = UDim2.new(0.7, 0, 0, 36)}) local cap = T(c, "", 11, "\115\117\098",
{Font = FM, Position = UDim2.fromOffset(16, 78), Size = UDim2.new(1, -32, 0, 14)}) local count = (variant == "\098\097\114\115\051") and 3 or 5 local holder
= mk("\070\114\097\109\101", {AnchorPoint = Vector2.new(1, 1), Position = UDim2.new(1, -16, 1, -34), Size = UDim2.fromOffset(62, 38)}, c) local bars =
{} for i = 1, count do local bw = (variant == "\098\097\114\115\051") and 10 or 6 local gap = (variant == "\098\097\114\115\051") and 16 or 11 local b
= mk("\070\114\097\109\101", {AnchorPoint = Vector2.new(0, 1), Position = UDim2.fromOffset((i - 1) * gap, 38), Size = UDim2.fromOffset(bw, (variant ==
"\098\097\114\115\051") and 38 or (8 + i * 6)), BackgroundTransparency = 0.7}, holder) pill(b) bars[i] = b end local lv = count local lastL, lastO local
function setLevel(l, only) if lastL == l and lastO == only then return end lastL, lastO = l, only lv = l for i, b in ipairs(bars) do local on = only and
(i == count) or ((not only) and i <= l) tw(b, 0.35, {BackgroundColor3 = on and col("\116\101\120\116\098\103") or col("\115\117\098\098\103"), BackgroundTransparency
= on and 0 or 0.65}) end end local only = (variant ~= "\119\105\102\105" and variant ~= "\109\101\116\101\114") setLevel(count, only) table.insert(refreshers,
function() lastL = nil; setLevel(lv, only) end) return v, cap, setLevel end local refreshActivity local achUnlocked = 0 local achTotal = 13 ISL.Y() do
local act = mk("\083\099\114\111\108\108\105\110\103\070\114\097\109\101", {Size = UDim2.fromScale(1, 1), CanvasSize = UDim2.new(), AutomaticCanvasSize
= Enum.AutomaticSize.Y, ScrollBarThickness = 3, ScrollBarImageTransparency = 0.5}, TabPage("\065\099\116\105\118\105\116\121")) list(act, 12); pad(act,
1, 1, 10, 16) local lastSig, lastLv = nil, {} local statRow = mk("\070\114\097\109\101", {Size = UDim2.new(1, 0, 0, 104)}, act) list(statRow, 12, true)
statRow.LayoutOrder = 1 local sv1, sc1, sl1 = Stat(statRow, "\084\104\105\115\032\115\101\115\115\105\111\110", 4, "\109\101\116\101\114") local sv2, sc2,
sl2 = Stat(statRow, "\079\112\116\105\111\110\115\032\117\115\101\100", 4, "\109\101\116\101\114") local sv3, sc3, sl3 = Stat(statRow, "\080\108\097\121\101\114\115\032\104\101\114\101",
4, "\109\101\116\101\114") local sv4, sc4, sl4 = Stat(statRow, "\065\099\104\105\101\118\101\109\101\110\116\115", 4, "\109\101\116\101\114") for _, e
in ipairs({{sv1, "\084\104\105\115\032\115\101\115\115\105\111\110", "\072\111\119\032\108\111\110\103\032\121\111\117\032\104\097\118\101\032\098\101\101\110\032\105\110\032\116\104\105\115\032\103\097\109\101"},
{sv2, "\079\112\116\105\111\110\115\032\117\115\101\100", "\076\105\098\114\097\114\121\032\097\099\116\105\111\110\115\032\121\111\117\032\117\115\101\100"},
{sv3, "\080\108\097\121\101\114\115\032\104\101\114\101", "\072\111\119\032\109\097\110\121\032\112\108\097\121\101\114\115\032\097\114\101\032\105\110\032\116\104\105\115\032\115\101\114\118\101\114"},
{sv4, "\065\099\104\105\101\118\101\109\101\110\116\115", "\072\111\119\032\109\097\110\121\032\121\111\117\032\117\110\108\111\099\107\101\100"}}) do
regSearch(e[2], e[3], "\083\101\116\116\105\110\103\115\032\062\032\065\099\116\105\118\105\116\121", function() openTab("\065\099\116\105\118\105\116\121")
end, e[1].Parent) end local chart = mk("\070\114\097\109\101", {Size = UDim2.new(1, 0, 0, 300), LayoutOrder = 2}, act) th(chart, "\112\097\110\101\108");
rc(chart, 20); sk(chart, 0.92); glassAuto(chart, 20) T(chart, "\080\108\097\121\116\105\109\101\032\098\121\032\103\097\109\101", 16, "\116\101\120\116",
{Position = UDim2.fromOffset(20, 14), Size = UDim2.new(0.5, 0, 0, 20)}) regSearch("\080\108\097\121\116\105\109\101\032\098\121\032\103\097\109\101", "\067\104\097\114\116\032\111\102\032\104\111\119\032\108\111\110\103\032\121\111\117\032\112\108\097\121\101\100\032\101\097\099\104\032\103\097\109\101",
"\083\101\116\116\105\110\103\115\032\062\032\065\099\116\105\118\105\116\121", function() openTab("\065\099\116\105\118\105\116\121") end, chart) local
chartSub = T(chart, "", 12, "\115\117\098", {Font = FM, Position = UDim2.fromOffset(20, 36), Size = UDim2.new(0.5, 0, 0, 16)}) local chartRange = 4 local
segHold = mk("\070\114\097\109\101", {AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -20, 0, 14), Size = UDim2.fromOffset(280, 40)}, chart) Seg(segHold,
{"\068\097\121", "\087\101\101\107", "\077\111\110\116\104", "\084\111\116\097\108"}, function() return chartRange end, function(i) chartRange = i; lastSig
= nil; refreshActivity() end, 280) local topRow = mk("\070\114\097\109\101", {Position = UDim2.fromOffset(20, 62), Size = UDim2.new(1, -40, 0, 44)}, chart)
th(topRow, "\112\097\110\101\108\050"); rc(topRow, 12) local topIcon = mk("\073\109\097\103\101\076\097\098\101\108", {Position = UDim2.fromOffset(8, 7),
Size = UDim2.fromOffset(30, 30), ZIndex = 2}, topRow) corner(topIcon, 7) local topName = T(topRow, "\077\111\115\116\032\112\108\097\121\101\100\058\032\045",
14, "\116\101\120\116", {Position = UDim2.fromOffset(48, 0), Size = UDim2.new(0.6, 0, 1, 0), Z = 2}) local topVal = T(topRow, "", 13, "\116\101\120\116",
{Anchor = Vector2.new(1, 0), Position = UDim2.new(1, -14, 0, 0), Size = UDim2.new(0.35, 0, 1, 0), align = Enum.TextXAlignment.Right, Z = 2}) local plot
= mk("\070\114\097\109\101", {Position = UDim2.fromOffset(20, 114), Size = UDim2.new(1, -40, 1, -126)}, chart) local fills, vlabels, gIcons, gNames = {},
{}, {}, {} for i = 1, 4 do local colF = mk("\070\114\097\109\101", {Position = UDim2.new((i - 1) / 4, 0, 0, 0), Size = UDim2.new(0.25, 0, 1, 0)}, plot)
vlabels[i] = T(colF, "", 12, "\116\101\120\116", {Size = UDim2.new(1, 0, 0, 16), align = Enum.TextXAlignment.Center, Font = FM}) local track = mk("\070\114\097\109\101",
{AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 20), Size = UDim2.new(0, 44, 1, -74)}, colF) local tc = Instance.new("\085\073\083\105\122\101\067\111\110\115\116\114\097\105\110\116")
tc.MinSize = Vector2.new(44, 24) tc.Parent = track local fill = mk("\070\114\097\109\101", {AnchorPoint = Vector2.new(0, 1), Position = UDim2.new(0, 0,
1, 0), Size = UDim2.new(1, 0, 0.02, 0)}, track) th(fill, "\098\116\110"); corner(fill, 10) fills[i] = fill gIcons[i] = mk("\073\109\097\103\101\076\097\098\101\108",
{AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.new(0.5, 0, 1, -22), Size = UDim2.fromOffset(28, 28), Visible = false}, colF) corner(gIcons[i], 7)
gNames[i] = T(colF, "", 11, "\115\117\098", {Anchor = Vector2.new(0.5, 1), Position = UDim2.new(0.5, 0, 1, 0), Size = UDim2.new(1, -8, 0, 16), align =
Enum.TextXAlignment.Center, Font = FM}) end ISL.Y() local function fmtTime(s) if s >= 3600 then return ("\037\100\104\032\037\048\050\100\109"):format(math.floor(s
/ 3600), math.floor(s / 60) % 60) end if s >= 60 then return ("\037\100\109\032\037\048\050\100\115"):format(math.floor(s / 60), s % 60) end return s ..
"\115" end ISL.Y() local function fmtH(s) if s >= 3600 then return ("\037\046\049\102\032\104"):format(s / 3600) end if s >= 60 then return ("\037\100\032\109\105\110"):format(math.floor(s
/ 60 + 0.5)) end return ("\037\100\032\115"):format(s) end ISL.Y() local function gameIcon(name) local uid = data.games[name] if uid and uid ~= 0 then
return "\114\098\120\116\104\117\109\098\058\047\047\116\121\112\101\061\071\097\109\101\073\099\111\110\038\105\100\061" .. uid .. "\038\119\061" .. RQ[S.res].icon
.. "\038\104\061" .. RQ[S.res].icon end return "" end ISL.Y() local function gather() local lim = ({1, 7, 30, math.huge})[chartRange] local today = math.floor((os.time()
+ os.time(os.date("\042\116")) - os.time(os.date("\033\042\116"))) / 86400) local tot = {} for key, games in pairs(data.days) do local diff = today - (tonumber(key)
or 0) if diff < lim then for g, s in pairs(games) do tot[g] = (tot[g] or 0) + s end end end local arr, total = {}, 0 for g, s in pairs(tot) do table.insert(arr,
{g, s}); total = total + s end table.sort(arr, function(a, b) return a[2] > b[2] end) return arr, total end refreshActivity = function() local function
put(lbl, txt) if lbl.Text ~= txt then lbl.Text = txt end end local function lvl(key, setter, l) if lastLv[key] ~= l then lastLv[key] = l; setter(l, false)
end end put(sv1, fmtTime(sessionSecs)); put(sc1, "\076\105\118\101\032\115\101\115\115\105\111\110") put(sv2, tostring(used)); put(sc2, "\076\105\098\114\097\114\121\032\097\099\116\105\111\110\115\032\116\104\105\115\032\115\101\115\115\105\111\110")
local np = #Players:GetPlayers() put(sv3, tostring(np)); put(sc3, "\073\110\032\116\104\105\115\032\115\101\114\118\101\114") put(sv4, achUnlocked .. "\032\047\032"
.. achTotal) put(sc4, achUnlocked >= achTotal and "\065\108\108\032\117\110\108\111\099\107\101\100" or "\075\101\101\112\032\103\111\105\110\103") lvl("\097",
sl1, math.clamp(math.floor(sessionSecs / 600) + 1, 1, 5)) lvl("\098", sl2, math.clamp(math.ceil(used / 4), 0, 5)) lvl("\099", sl3, math.clamp(math.ceil(np
/ math.max(Players.MaxPlayers, 1) * 5), 1, 5)) lvl("\100", sl4, math.clamp(math.ceil(achUnlocked / achTotal * 5), 0, 5)) local arr, total = gather() local
parts = {chartRange, total} for i = 1, 4 do if arr[i] then parts[#parts + 1] = arr[i][1] .. "\058" .. arr[i][2] end end local sig = table.concat(parts,
"\124") if sig == lastSig then return end lastSig = sig local names = {"\084\111\100\097\121", "\080\097\115\116\032\055\032\100\097\121\115", "\080\097\115\116\032\051\048\032\100\097\121\115",
"\065\108\108\045\116\105\109\101"} chartSub.Text = names[chartRange] .. "\032\116\111\116\097\108\032\032\045\032\032" .. fmtH(total) .. "\032\032\045\032\032"
.. #arr .. (#arr == 1 and "\032\103\097\109\101" or "\032\103\097\109\101\115") if arr[1] then topName.Text = arr[1][1] topVal.Text = fmtH(arr[1][2]) ..
"\032\032\045\032\032" .. math.floor(arr[1][2] / math.max(total, 1) * 100 + 0.5) .. "\037" local ti = gameIcon(arr[1][1]) if topIcon.Image ~= ti then topIcon.Image
= ti end topIcon.Visible = topIcon.Image ~= "" topName.Position = UDim2.fromOffset(topIcon.Visible and 48 or 14, 0) else topName.Text = "\078\111\032\112\108\097\121\116\105\109\101\032\121\101\116"
topVal.Text = "" topIcon.Visible = false topName.Position = UDim2.fromOffset(14, 0) end local mx = arr[1] and arr[1][2] or 1 for i = 1, 4 do local e =
arr[i] if e then tw(fills[i], 0.7, {Size = UDim2.new(1, 0, math.max(0.1, e[2] / mx), 0), BackgroundTransparency = 0}) vlabels[i].Text = fmtH(e[2]) gNames[i].Text
= e[1] local gi = gameIcon(e[1]) if gIcons[i].Image ~= gi then gIcons[i].Image = gi end gIcons[i].Visible = gIcons[i].Image ~= "" else tw(fills[i], 0.7,
{Size = UDim2.new(1, 0, 0.02, 0), BackgroundTransparency = 1}) vlabels[i].Text = "\045" gNames[i].Text = "" gIcons[i].Visible = false end end end ;(function()
local off = os.time(os.date("\042\116")) - os.time(os.date("\033\042\116")) ISL.Y() local function dayNum(t) return math.floor((t + off) / 86400) end ISL.Y()
local function date(n) return os.date("\033\042\116", n * 86400) end ISL.Y() local function daySecs(n) local total = 0 for _, s in pairs(data.days[tostring(n)]
or {}) do total = total + s end return total end ISL.Y() local function card(h, order, title) local c = mk("\070\114\097\109\101", {Size = UDim2.new(1,
0, 0, h), LayoutOrder = order}, act) th(c, "\112\097\110\101\108"); rc(c, 20); glass(c, 20) local head = T(c, title, 15, "\116\101\120\116", {Position
= UDim2.fromOffset(20, 14), Size = UDim2.new(1, -40, 0, 20)}) return c, head end ISL.Y() local function txt(p, x, y, w, size, kind, value) return T(p,
value or "", size, kind, {Position = UDim2.fromOffset(x, y), Size = UDim2.fromOffset(w, size + 4)}) end ISL.Y() local function barAt(p, pos, size) local
bg = mk("\070\114\097\109\101", {Position = pos, Size = size}, p) th(bg, "\112\097\110\101\108\050"); pill(bg) local f = mk("\070\114\097\109\101", {Size
= UDim2.fromScale(0, 1)}, bg) th(f, "\098\116\110"); pill(f) return f end ISL.Y() local function icon(p, x, y, sz) local i = mk("\073\109\097\103\101\076\097\098\101\108",
{Position = UDim2.fromOffset(x, y), Size = UDim2.fromOffset(sz, sz)}, p) corner(i, 8) return i end local LEVEL = {0.93, 0.76, 0.56, 0.32, 0} ISL.Y() local
function shade(f, v, max) f.BackgroundColor3 = col("\116\101\120\116\098\103") f.BackgroundTransparency = v <= 0 and LEVEL[1] or LEVEL[math.clamp(math.ceil(v
/ max * 4), 1, 4) + 1] end local SLOTS = {"\048\048\058\048\048\032\045\032\048\056\058\048\048", "\048\056\058\048\048\032\045\032\049\050\058\048\048",
"\049\050\058\048\048\032\045\032\049\056\058\048\048", "\049\056\058\048\048\032\045\032\048\048\058\048\048"} local DAYS = {"\077\111\110", "\084\117\101",
"\087\101\100", "\084\104\117", "\070\114\105", "\083\097\116", "\083\117\110"} local recap, recapHead = card(270, 3, "\077\111\110\116\104\108\121\032\114\101\099\097\112")
local which = 1 local hold = mk("\070\114\097\109\101", {AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -16, 0, 10), Size = UDim2.fromOffset(210,
40)}, recap) Seg(hold, {"\084\104\105\115\032\109\111\110\116\104", "\076\097\115\116\032\109\111\110\116\104"}, function() return which end, function(i)
which = i; dashRefresh() end, 210) txt(recap, 20, 56, 200, 12, "\115\117\098", "\077\111\110\116\104\108\121\032\112\108\097\121\116\105\109\101") local
big = txt(recap, 20, 74, 300, 32, "\116\101\120\116") local first = icon(recap, 20, 122, 48) txt(recap, 80, 122, 200, 11, "\115\117\098", "\035\049\032\071\065\077\069\032\079\070\032\084\072\069\032\077\079\078\084\072")
local firstName = txt(recap, 80, 138, 280, 15, "\116\101\120\116") local firstSub = txt(recap, 80, 157, 280, 12, "\115\117\098") local stats = {} for i,
name in ipairs({"\065\099\116\105\118\101\032\100\097\121\115", "\066\101\115\116\032\115\116\114\101\097\107", "\085\115\117\097\108\032\112\101\097\107"})
do txt(recap, 20 + (i - 1) * 100, 202, 96, 11, "\115\117\098", name) stats[i] = txt(recap, 20 + (i - 1) * 100, 220, i == 3 and 160 or 96, 13, "\116\101\120\116")
end local right = mk("\070\114\097\109\101", {Position = UDim2.new(0.5, 10, 0, 56), Size = UDim2.new(0.5, -30, 1, -66)}, recap) local podium = {} for i
= 1, 3 do local r = mk("\070\114\097\109\101", {Position = UDim2.fromOffset(0, (i - 1) * 50), Size = UDim2.new(1, 0, 0, 44)}, right) txt(r, 0, 12, 24,
12, "\115\117\098", "\035" .. i) local p = {row = r, img = icon(r, 28, 5, 34)} p.name = T(r, "", 13, "\116\101\120\116", {Position = UDim2.fromOffset(72,
5), Size = UDim2.new(1, -150, 0, 17)}) p.time = T(r, "", 12, "\115\117\098", {Position = UDim2.new(1, -74, 0, 5), Size = UDim2.fromOffset(74, 17), align
= Enum.TextXAlignment.Right}) p.bar = barAt(r, UDim2.fromOffset(72, 29), UDim2.new(1, -72, 0, 6)) podium[i] = p end local longest = T(right, "", 12, "\115\117\098",
{Position = UDim2.fromOffset(0, 164), Size = UDim2.new(1, 0, 0, 16)}) local cal, calHead = card(178, 4, "\065\099\116\105\118\105\116\121\032\099\097\108\101\110\100\097\114")
local calSub = txt(cal, 20, 36, 500, 11, "\115\117\098") local cells, months = {}, {} for w = 0, 52 do months[w] = txt(cal, 52 + w * 14, 54, 30, 10, "\115\117\098")
for d = 1, 7 do local f = mk("\070\114\097\109\101", {Position = UDim2.fromOffset(52 + w * 14, 72 + (d - 1) * 14), Size = UDim2.fromOffset(11, 11)}, cal)
corner(f, 3) cells[w * 7 + d] = f end end for _, d in ipairs({1, 3, 5}) do txt(cal, 20, 70 + (d - 1) * 14, 28, 10, "\115\117\098", DAYS[d]) end local idx
= card(176, 5, "\087\101\101\107\108\121\032\097\099\116\105\118\105\116\121\032\105\110\100\101\120") local ticks = {} for i = 0, 30 do local a = math.pi
* (1 - i / 30) ticks[i] = mk("\070\114\097\109\101", {AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(130 + math.cos(a) * 90, 146 - math.sin(a)
* 90), Size = UDim2.fromOffset(18, 5), Rotation = -math.deg(a)}, idx) pill(ticks[i]) end local score = T(idx, "\048", 36, "\116\101\120\116", {Position
= UDim2.fromOffset(80, 96), Size = UDim2.fromOffset(100, 40), align = Enum.TextXAlignment.Center}) local delta = T(idx, "", 11, "\115\117\098", {Position
= UDim2.fromOffset(80, 138), Size = UDim2.fromOffset(100, 16), align = Enum.TextXAlignment.Center}) local pace = txt(idx, 260, 56, 400, 18, "\116\101\120\116")
local paceSub = T(idx, "", 12, "\115\117\098", {Font = FM, Position = UDim2.fromOffset(260, 84), Size = UDim2.new(1, -280, 0, 32), wrap = true}) local
chips = txt(idx, 260, 130, 400, 12, "\116\101\120\116") local hab = card(216, 6, "\080\108\097\121\116\105\109\101\032\104\097\098\105\116\115\032\098\121\032\104\111\117\114")
txt(hab, 20, 36, 400, 11, "\115\117\098", "\082\101\099\111\114\100\101\100\032\102\114\111\109\032\121\111\117\114\032\114\101\097\108\032\112\108\097\121\032\115\101\115\115\105\111\110\115")
local heat = {} for d = 1, 7 do T(hab, DAYS[d], 11, "\115\117\098", {Position = UDim2.new((d - 1) / 7 * 0.86, 122, 0, 58), Size = UDim2.new(0.86 / 7, -6,
0, 14), align = Enum.TextXAlignment.Center}) end for sl = 1, 4 do txt(hab, 20, 84 + (sl - 1) * 32, 96, 11, "\115\117\098", SLOTS[sl]) for d = 1, 7 do local
f = mk("\070\114\097\109\101", {Position = UDim2.new((d - 1) / 7 * 0.86, 122, 0, 78 + (sl - 1) * 32), Size = UDim2.new(0.86 / 7, -6, 0, 27)}, hab) rc(f,
7) heat[d .. "\045" .. sl] = f end end local log = card(226, 7, "\076\097\116\101\115\116\032\114\101\099\111\114\100\101\100\032\115\101\115\115\105\111\110\115")
local rows = {} for i = 1, 6 do local col2, line = (i - 1) % 2, math.floor((i - 1) / 2) local r = mk("\070\114\097\109\101", {Position = UDim2.new(col2
* 0.5, col2 == 0 and 16 or 5, 0, 46 + line * 56), Size = UDim2.new(0.5, -21, 0, 50)}, log) th(r, "\112\097\110\101\108\050"); rc(r, 12) local e = {row
= r, img = icon(r, 8, 8, 34)} e.name = T(r, "", 13, "\116\101\120\116", {Position = UDim2.fromOffset(52, 8), Size = UDim2.new(1, -140, 0, 17)}) e.when
= T(r, "", 11, "\115\117\098", {Position = UDim2.fromOffset(52, 27), Size = UDim2.new(1, -140, 0, 15)}) e.len = T(r, "", 12, "\116\101\120\116", {Position
= UDim2.new(1, -86, 0, 16), Size = UDim2.fromOffset(74, 17), align = Enum.TextXAlignment.Right}) rows[i] = e end ISL.Y() local function ranked(totals)
local arr, total = {}, 0 for g, s in pairs(totals) do table.insert(arr, {g, s}); total = total + s end table.sort(arr, function(a, b) return a[2] > b[2]
end) return arr, total end dashRefresh = function() local today = dayNum(os.time()) local now = date(today) local y, m = now.year, now.month if which ==
2 then m = m - 1; if m == 0 then m, y = 12, y - 1 end end local totals, active, best, run, prev = {}, 0, 0, 0, nil local keys = {} for k in pairs(data.days)
do table.insert(keys, tonumber(k)) end table.sort(keys) for _, n in ipairs(keys) do local d = date(n) if d.year == y and d.month == m then active = active
+ 1 run = (prev == n - 1) and run + 1 or 1 best, prev = math.max(best, run), n for g, s in pairs(data.days[tostring(n)]) do totals[g] = (totals[g] or 0)
+ s end end end local arr, total = ranked(totals) recapHead.Text = "\077\111\110\116\104\108\121\032\114\101\099\097\112\032\032\045\032\032" .. os.date("\033\037\066\032\037\089",
os.time({year = y, month = m, day = 15, hour = 12})) big.Text = fmtH(total) first.Image = arr[1] and gameIcon(arr[1][1]) or "" firstName.Text = arr[1]
and arr[1][1] or "\078\111\116\104\105\110\103\032\114\101\099\111\114\100\101\100" firstSub.Text = arr[1] and (fmtH(arr[1][2]) .. "\032\032\045\032\032"
.. math.floor(arr[1][2] / math.max(total, 1) * 100 + 0.5) .. "\037\032\111\102\032\109\111\110\116\104") or "" local peak, peakV = "\045", 0 for k, v in
pairs(data.hours or {}) do if v > peakV then local d, sl = k:match("\040\037\100\041\045\040\037\100\041") peak, peakV = DAYS[tonumber(d)] .. "\032\032"
.. SLOTS[tonumber(sl)], v end end stats[1].Text, stats[2].Text, stats[3].Text = active .. "\032\100", best .. "\032\100", peak for i, p in ipairs(podium)
do local e = arr[i] p.row.Visible = e ~= nil if e then p.img.Image, p.name.Text, p.time.Text = gameIcon(e[1]), e[1], fmtH(e[2]) p.bar.Size = UDim2.fromScale(e[2]
/ arr[1][2], 1) end end local long for _, s in ipairs(data.sessions or {}) do local d = date(dayNum(s.t)) if d.year == y and d.month == m and (not long
or s.d > long.d) then long = s end end longest.Text = long and ("\076\111\110\103\101\115\116\032\115\101\115\115\105\111\110\058\032\032" .. fmtH(long.d)
.. "\032\032\045\032\032" .. long.g) or "\076\111\110\103\101\115\116\032\115\101\115\115\105\111\110\058\032\032\045" local start = today - (now.wday
+ 5) % 7 - 52 * 7 local yearTotal, days, bestAll, runAll, streak = 0, 0, 0, 0, 0 local lastMonth for w = 0, 52 do local md = date(start + w * 7).month
months[w].Text = (md ~= lastMonth and w < 52) and os.date("\033\037\098", (start + w * 7) * 86400) or "" lastMonth = md for d = 1, 7 do local n = start
+ w * 7 + d - 1 local f = cells[w * 7 + d] f.Visible = n <= today if n <= today then local v = daySecs(n) shade(f, v, 4 * 3600) if v > 0 then yearTotal,
days, runAll = yearTotal + v, days + 1, runAll + 1 bestAll = math.max(bestAll, runAll) else runAll = 0 end end end end local n = today while daySecs(n)
> 0 do streak = streak + 1; n = n - 1 end calHead.Text = "\065\099\116\105\118\105\116\121\032\099\097\108\101\110\100\097\114\032\032\045\032\032" ..
fmtH(yearTotal) calSub.Text = ("\037\100\032\097\099\116\105\118\101\032\100\097\121\115\032\032\045\032\032\083\116\114\101\097\107\058\032\037\100\032\100\032\032\045\032\032\066\101\115\116\058\032\037\100\032\100"):format(days,
streak, bestAll) local function week(from) local t, a, games = 0, 0, {} for k = from, from + 6 do local v = daySecs(k) if v > 0 then a = a + 1 end t =
t + v for g, s in pairs(data.days[tostring(k)] or {}) do games[g] = (games[g] or 0) + s end end local c, vol = math.floor(a / 7 * 50 + 0.5), math.floor(math.min(t
/ (14 * 3600), 1) * 50 + 0.5) return c + vol, c, vol, t, a, games end local sc, c, vol, wt, wa, games = week(today - 6) local change = sc - week(today
- 13) score.Text = tostring(sc) delta.Text = (change >= 0 and "\043" or "") .. change .. "\032\118\115\032\108\097\115\116\032\119\101\101\107" for i =
0, 30 do ticks[i].BackgroundColor3 = col("\116\101\120\116\098\103") ticks[i].BackgroundTransparency = (sc > 0 and i <= sc / 100 * 30) and 0 or 0.86 end
pace.Text = sc >= 75 and "\073\110\116\101\110\115\101\032\112\097\099\101" or sc >= 45 and "\083\116\101\097\100\121\032\112\097\099\101" or "\082\101\108\097\120\101\100\032\112\097\099\101"
local top = ranked(games)[1] paceSub.Text = top and ("\037\115\032\105\115\032\037\100\037\037\032\111\102\032\121\111\117\114\032\055\045\100\097\121\032\112\108\097\121\116\105\109\101\032\040\037\115\032\097\099\114\111\115\115\032\037\100\032\097\099\116\105\118\101\032\100\097\121\115\041\046"):format(top[1],
math.floor(top[2] / wt * 100 + 0.5), fmtH(wt), wa) or "\080\108\097\121\032\097\032\108\105\116\116\108\101\032\097\110\100\032\121\111\117\114\032\119\101\101\107\032\115\104\111\119\115\032\117\112\032\104\101\114\101\046"
chips.Text = ("\067\111\110\115\105\115\116\101\110\099\121\032\032\037\100\047\053\048\032\032\032\032\032\032\032\032\086\111\108\117\109\101\032\032\037\100\047\053\048"):format(c,
vol) local max = 1 for _, v in pairs(data.hours or {}) do max = math.max(max, v) end for k, f in pairs(heat) do shade(f, (data.hours or {})[k] or 0, max)
end for i, e in ipairs(rows) do local s = (data.sessions or {})[i] e.row.Visible = s ~= nil if s then e.img.Image, e.name.Text, e.len.Text = gameIcon(s.g),
s.g, fmtH(s.d) e.when.Text = os.date("\037\089\045\037\109\045\037\100\032\032\045\032\032\037\072\058\037\077", s.t) end end end table.insert(refreshers,
dashRefresh) dashRefresh() end)() table.insert(refreshers, refreshActivity) end local ach = TabPage("\065\099\104\105\101\118\101\109\101\110\116\115")
local achScroll = mk("\083\099\114\111\108\108\105\110\103\070\114\097\109\101", {Size = UDim2.fromScale(1, 1), CanvasSize = UDim2.new(), AutomaticCanvasSize
= Enum.AutomaticSize.Y, ScrollBarThickness = 3, ScrollBarImageTransparency = 0.5}, ach) list(achScroll, 12); pad(achScroll, 8, 6, 12, 16) SR.scroll = achScroll
local ACHS, achOrder = {}, 0 achSet = function(id, n) local a = ACHS[id] if a then a.set(n or 1) end end do local head = mk("\070\114\097\109\101", {Size
= UDim2.new(1, 0, 0, 104), LayoutOrder = 0}, achScroll) th(head, "\112\097\110\101\108"); rc(head, 20); sk(head, 0.85); glassAuto(head, 20) local pct =
T(head, "\048\037", 38, "\116\101\120\116", {Position = UDim2.fromOffset(24, 28), Size = UDim2.fromOffset(124, 48)}) T(head, "\089\111\117\114\032\112\114\111\103\114\101\115\115",
18, "\116\101\120\116", {Position = UDim2.fromOffset(164, 20), Size = UDim2.new(1, -188, 0, 22)}) local count = T(head, "", 13, "\115\117\098", {Font =
FM, Position = UDim2.fromOffset(164, 46), Size = UDim2.new(1, -188, 0, 18)}) local track = mk("\070\114\097\109\101", {Position = UDim2.fromOffset(164,
76), Size = UDim2.new(1, -188, 0, 8)}, head) th(track, "\116\101\120\116\098\103"); track.BackgroundTransparency = 0.9; pill(track) local fill = mk("\070\114\097\109\101",
{Size = UDim2.new(0, 0, 1, 0)}, track) th(fill, "\098\116\110"); pill(fill) local num = Instance.new("\078\117\109\098\101\114\086\097\108\117\101") num.Changed:Connect(function(v)
pct.Text = math.floor(v + 0.5) .. "\037" end) SR.achTotalCards = 0 SR.achList = {} local filter = "\065\108\108" local bar = mk("\070\114\097\109\101",
{Size = UDim2.new(1, 0, 0, 34), LayoutOrder = 1}, achScroll) list(bar, 8, true) local chips = {} local function apply() for _, e in ipairs(SR.achList)
do e.card.Visible = filter == "\065\108\108" or (filter == "\085\110\108\111\099\107\101\100") == e.done() end for name, c in pairs(chips) do c.line.Transparency
= name == filter and 0 or 0.85 end end for i, name in ipairs({"\065\108\108", "\085\110\108\111\099\107\101\100", "\076\111\099\107\101\100"}) do local
b = mk("\084\101\120\116\066\117\116\116\111\110", {Text = "", Size = UDim2.fromOffset(110, 34), LayoutOrder = i}, bar) th(b, "\112\097\110\101\108\050");
pill(b) chips[name] = {line = sk(b, 0.85)} T(b, name, 13, "\116\101\120\116", {Size = UDim2.fromScale(1, 1), align = Enum.TextXAlignment.Center}) fx(b,
1.05) b.MouseButton1Click:Connect(function() filter = name apply() for _, e in ipairs(SR.achList) do if e.card.Visible then e.replay() end end end) end
local tierL = {} for i, t in ipairs({{"\066\082\079\078\090\069", "\066\114\111\110\122\101", Color3.fromRGB(255, 160, 100)}, {"\083\073\076\086\069\082",
"\083\105\108\118\101\114", Color3.fromRGB(175, 208, 255)}, {"\071\079\076\068", "\071\111\108\100", Color3.fromRGB(255, 200, 60)}}) do tierL[t[1]] = {name
= t[2], label = mk("\084\101\120\116\076\097\098\101\108", {Text = "", Font = FB, TextSize = 12, TextColor3 = t[3], BackgroundTransparency = 1, TextXAlignment
= Enum.TextXAlignment.Right, AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -24 - (3 - i) * 82, 0, 22), Size = UDim2.fromOffset(78, 18)}, head)}
end SR.achSummary = function(replay) for key, t in pairs(tierL) do local have, all = 0, 0 for _, e in ipairs(SR.achList) do if e.tier == key then all =
all + 1 if e.done() then have = have + 1 end end end t.label.Text = t.name .. "\032\032" .. have .. "\047" .. all end local total = math.max(SR.achTotalCards,
1) local ratio = math.clamp(achUnlocked / total, 0, 1) count.Text = achUnlocked .. "\032\111\102\032" .. SR.achTotalCards .. "\032\117\110\108\111\099\107\101\100"
local best for _, e in ipairs(SR.achList) do if not e.done() and (not best or e.ratio() > best.ratio()) then best = e end end if best then count.Text =
count.Text .. "\032\032\045\032\032\078\101\120\116\032\117\112\058\032" .. best.title end apply() if replay then num.Value = 0; fill.Size = UDim2.new(0,
0, 1, 0) end tw(num, 0.9, {Value = ratio * 100}) tw(fill, 0.9, {Size = UDim2.new(ratio, 0, 1, 0)}) end end local achGrid = mk("\070\114\097\109\101", {Size
= UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, LayoutOrder = 2}, achScroll) do local g = Instance.new("\085\073\071\114\105\100\076\097\121\111\117\116")
g.CellSize = UDim2.new(0.5, -6, 0, 132) g.CellPadding = UDim2.fromOffset(12, 12) g.SortOrder = Enum.SortOrder.LayoutOrder g.Parent = achGrid end ISL.Y()
local function AchCard(id, glyph, titleTxt, desc, goal) goal = goal or 1 achOrder = achOrder + 1 local myOrder = achOrder local card = mk("\070\114\097\109\101",
{LayoutOrder = 100}, achGrid) th(card, "\112\097\110\101\108"); rc(card, 20); glassAuto(card, 20) local st = sk(card, 1) task.defer(function() task.defer(function()
st.Enabled = true end) end) local pop = Instance.new("\085\073\083\099\097\108\101") pop.Parent = card local icon = mk("\070\114\097\109\101", {Position
= UDim2.fromOffset(18, 18), Size = UDim2.fromOffset(56, 56)}, card) th(icon, "\112\097\110\101\108\050"); pill(icon) local g = T(icon, "\063", 22, "\116\101\120\116",
{Size = UDim2.fromScale(1, 1), align = Enum.TextXAlignment.Center}) local medal = mk("\070\114\097\109\101", {Size = UDim2.fromScale(1, 1), Visible = false,
ZIndex = 2}, icon) pill(medal) T(medal, glyph, 22, "\098\116\110\116\101\120\116", {Size = UDim2.fromScale(1, 1), align = Enum.TextXAlignment.Center, Z
= 3}) local shineF = mk("\070\114\097\109\101", {Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = 0, ZIndex
= 2}, medal) pill(shineF) local shine = mk("\085\073\071\114\097\100\105\101\110\116", {Rotation = 25, Offset = Vector2.new(-1, 0), Transparency = NumberSequence.new({
NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.4, 1), NumberSequenceKeypoint.new(0.5, 0.3), NumberSequenceKeypoint.new(0.6, 1), NumberSequenceKeypoint.new(1,
1)})}, shineF) local function glint() shine.Offset = Vector2.new(-1, 0) tw(shine, 0.9, {Offset = Vector2.new(1, 0)}, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
end T(card, titleTxt, 16, "\116\101\120\116", {Position = UDim2.fromOffset(88, 30), Size = UDim2.new(1, -104, 0, 22)}) local descL = T(card, desc, 12,
"\115\117\098", {Font = FR, Position = UDim2.fromOffset(88, 54), Size = UDim2.new(1, -104, 0, 32)}) descL.TextWrapped, descL.TextYAlignment = true, Enum.TextYAlignment.Top
local bar = mk("\070\114\097\109\101", {Position = UDim2.fromOffset(18, 106), Size = UDim2.new(1, -144, 0, 6)}, card) th(bar, "\116\101\120\116\098\103");
bar.BackgroundTransparency = 0.9; pill(bar) local fill = mk("\070\114\097\109\101", {Size = UDim2.new(0, 0, 1, 0)}, bar) pill(fill) local tiers = {og =
3, hour = 2, power = 2, hopper = 3, regular = 2, [OWNER] = 3, [COOWNER] = 3} local tier = ({ {"\066\082\079\078\090\069", Color3.fromRGB(232, 133, 72),
Color3.fromRGB(255, 196, 150), Color3.fromRGB(150, 70, 34)}, {"\083\073\076\086\069\082", Color3.fromRGB(150, 190, 245), Color3.fromRGB(236, 246, 255),
Color3.fromRGB(92, 120, 180)}, {"\071\079\076\068", Color3.fromRGB(255, 188, 36), Color3.fromRGB(255, 236, 150), Color3.fromRGB(212, 116, 8)}, })[tiers[id]
or 1] mk("\084\101\120\116\076\097\098\101\108", {Text = tier[1], Font = FB, TextSize = 11, TextColor3 = tier[2], BackgroundTransparency = 1, TextXAlignment
= Enum.TextXAlignment.Right, AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -18, 0, 12), Size = UDim2.fromOffset(90, 14)}, card) medal.BackgroundColor3,
medal.BackgroundTransparency = Color3.new(1, 1, 1), 0 mk("\085\073\071\114\097\100\105\101\110\116", {Rotation = 60, Color = ColorSequence.new({ColorSequenceKeypoint.new(0,
tier[3]), ColorSequenceKeypoint.new(0.5, tier[2]), ColorSequenceKeypoint.new(1, tier[4])})}, medal) fill.BackgroundColor3, fill.BackgroundTransparency
= Color3.new(1, 1, 1), 0 mk("\085\073\071\114\097\100\105\101\110\116", {Color = ColorSequence.new(tier[4], tier[3])}, fill) local wash = mk("\070\114\097\109\101",
{Size = UDim2.fromScale(1, 1), BackgroundColor3 = tier[2], BackgroundTransparency = 0, ZIndex = 0}, card) rc(wash, 20) local washG = mk("\085\073\071\114\097\100\105\101\110\116",
{Rotation = 25, Transparency = NumberSequence.new(0.9, 1)}, wash) local ring = mk("\085\073\083\116\114\111\107\101", {Thickness = 2, Color = tier[2],
Transparency = 0.8}, icon) local chip = mk("\070\114\097\109\101", {AnchorPoint = Vector2.new(1, 1), Position = UDim2.new(1, -16, 1, -12), Size = UDim2.fromOffset(96,
28)}, card) th(chip, "\112\097\110\101\108\050"); pill(chip) local chipT = T(chip, "\076\111\099\107\101\100", 13, "\115\117\098", {Size = UDim2.fromScale(1,
1), align = Enum.TextXAlignment.Center}) local chipLine = mk("\085\073\083\116\114\111\107\101", {Thickness = 1.2, Color = tier[2], Transparency = 1},
chip) local done, prog = false, -1 local function unlock(silent) if done then return end done = true data.ach[id] = true achUnlocked = achUnlocked + 1
g.Text = glyph medal.Visible = true ring.Transparency = 0 chipT.Text = "\085\110\108\111\099\107\101\100" chipT.TextColor3 = tier[3] chipLine.Transparency
= 0.25 washG.Transparency = NumberSequence.new(0.74, 0.98) card.LayoutOrder = 200 + myOrder if SR.achSummary then SR.achSummary() end tw(fill, 0.8, {Size
= UDim2.new(1, 0, 1, 0)}) if not silent then tw(st, 0.2, {Transparency = 0}) task.delay(0.9, function() tw(st, 0.8, {Transparency = 1}) end) tw(icon, 0.3,
{Size = UDim2.fromOffset(66, 66), Position = UDim2.fromOffset(13, 13)}, Enum.EasingStyle.Back) task.delay(0.35 / S.speed, function() tw(icon, 0.45, {Size
= UDim2.fromOffset(56, 56), Position = UDim2.fromOffset(18, 18)}, Enum.EasingStyle.Back) end) notify("\065\099\104\105\101\118\101\109\101\110\116\032\117\110\108\111\099\107\101\100\058\032"
.. titleTxt) end end local function setProgress(n) if done then return end n = math.clamp(n, 0, goal) if n == prog then return end prog = n card.LayoutOrder
= 100 - math.floor(math.min(n / goal, 1) * 90) if n >= goal then unlock(false) return end tw(fill, 0.5, {Size = UDim2.new(n / goal, 0, 1, 0)}) chipT.Text
= (goal > 1) and (math.floor(n) .. "\032\047\032" .. goal) or "\076\111\099\107\101\100" end fx(card, 1) card.MouseEnter:Connect(function() tw(st, 0.2,
{Transparency = 0.45}) if done then glint() end tw(pop, 0.3, {Scale = 1.005}) tw(icon, 0.35, {Rotation = done and 8 or -8}, Enum.EasingStyle.Back) end)
card.MouseLeave:Connect(function() tw(st, 0.3, {Transparency = 1}) tw(pop, 0.3, {Scale = 1}) tw(icon, 0.35, {Rotation = 0}) end) local order = achOrder
table.insert(refreshers, function() if done then chipT.TextColor3 = tier[3] end end) SR.achTotalCards = SR.achTotalCards + 1 local function replay() local
ratio = done and 1 or math.max(prog, 0) / goal pop.Scale = 0.9 icon.Rotation = -35 fill.Size = UDim2.new(0, 0, 1, 0) task.delay(S.anim and math.min(order
- 1, 6) * 0.06 / S.speed or 0, function() tw(pop, 0.45, {Scale = 1}, Enum.EasingStyle.Back) tw(icon, 0.6, {Rotation = 0}, Enum.EasingStyle.Back) tw(fill,
0.9, {Size = UDim2.new(ratio, 0, 1, 0)}) if done then task.delay(S.anim and 0.35 / S.speed or 0, glint) end end) end table.insert(SR.achList, {tier = tier[1],
card = card, title = titleTxt, replay = replay, done = function() return done end, ratio = function() return math.max(prog, 0) / goal end}) ach:GetPropertyChangedSignal("\086\105\115\105\098\108\101"):Connect(function()
if ach.Visible then replay() end end) if data.ach[id] then unlock(true) end ACHS[id] = {set = setProgress} regSearch(titleTxt, desc, "\083\101\116\116\105\110\103\115\032\062\032\065\099\104\105\101\118\101\109\101\110\116\115",
function() openTab("\065\099\104\105\101\118\101\109\101\110\116\115") end, card) return unlock end local unlockOwner = AchCard(OWNER, "\077", "\077\101\101\116\032\116\104\101\032\109\097\107\101\114",
"\066\101\032\105\110\032\116\104\101\032\115\097\109\101\032\115\101\114\118\101\114\032\097\115\032" .. OWNER .. "\046") local unlockCo = AchCard(COOWNER,
"\067", "\077\101\101\116\032\116\104\101\032\099\111\045\111\119\110\101\114", "\066\101\032\105\110\032\116\104\101\032\115\097\109\101\032\115\101\114\118\101\114\032\097\115\032"
.. COOWNER .. "\046") local unlockOG = AchCard("\111\103", "\079\071", "\079\071", "\074\111\105\110\101\100\032\076\045\086\032\098\101\102\111\114\101\032\070\101\098\114\117\097\114\121\032\050\048\050\055\046")
if os.time() < 1801440000 then task.delay(5, unlockOG) end AchCard("\102\105\114\115\116", "\049", "\072\101\108\108\111\044\032\076\045\086", "\079\112\101\110\032\076\045\086\032\102\111\114\032\116\104\101\032\102\105\114\115\116\032\116\105\109\101\046")
AchCard("\104\111\112\112\101\114", "\049\048", "\071\097\109\101\032\104\111\112\112\101\114", "\074\111\105\110\032\049\048\032\100\105\102\102\101\114\101\110\116\032\103\097\109\101\115\032\119\105\116\104\032\076\045\086\046",
10) AchCard("\114\101\103\117\108\097\114", "\051\100", "\082\101\103\117\108\097\114", "\085\115\101\032\076\045\086\032\111\110\032\051\032\100\105\102\102\101\114\101\110\116\032\100\097\121\115\046",
3) AchCard("\104\111\117\114", "\049\104", "\084\105\109\101\032\102\108\105\101\115", "\083\112\101\110\100\032\054\048\032\109\105\110\117\116\101\115\032\105\110\032\103\097\109\101\115\032\119\105\116\104\032\076\045\086\046",
60) AchCard("\112\111\119\101\114", "\050\053", "\080\111\119\101\114\032\117\115\101\114", "\085\115\101\032\050\053\032\076\105\098\114\097\114\121\032\097\099\116\105\111\110\115\046",
25) AchCard("\115\116\121\108\101", "\083", "\083\116\121\108\105\115\116", "\067\104\097\110\103\101\032\116\104\101\032\097\099\099\101\110\116\032\112\097\108\101\116\116\101\046")
AchCard("\109\105\110\105", "\045", "\079\117\116\032\111\102\032\116\104\101\032\119\097\121", "\083\104\114\105\110\107\032\076\045\086\032\105\110\116\111\032\116\104\101\032\109\105\110\105\032\098\097\114\046")
AchCard("\115\111\117\110\100", "\126", "\083\111\117\110\100\032\099\104\101\099\107", "\080\108\097\121\032\121\111\117\114\032\112\114\111\102\105\108\101\032\115\111\117\110\100\046")
AchCard("\115\101\097\114\099\104", "\063", "\070\105\110\100\101\114", "\070\105\110\100\032\115\111\109\101\116\104\105\110\103\032\119\105\116\104\032\116\104\101\032\115\101\097\114\099\104\032\098\097\114\046")
AchCard("\115\108\111\119", "\062", "\083\108\111\119\032\109\111\116\105\111\110", "\083\101\116\032\116\104\101\032\097\110\105\109\097\116\105\111\110\032\115\112\101\101\100\032\116\111\032\048\046\051\120\032\111\114\032\108\111\119\101\114\046")
local achNote = T(achScroll, "\085\110\108\111\099\107\101\100\032\097\099\104\105\101\118\101\109\101\110\116\115\032\097\114\101\032\114\101\109\101\109\098\101\114\101\100\032\111\110\032\116\104\105\115\032\100\101\118\105\099\101\046",
12, "\115\117\098", {Font = FR, Size = UDim2.new(1, 0, 0, 16)}) achNote.LayoutOrder = 99 SR.achSummary() ach:GetPropertyChangedSignal("\086\105\115\105\098\108\101"):Connect(function()
if ach.Visible then SR.achSummary(true) end end) SR.scroll = nil ISL.Y() local function checkMeet() local me = lp.Name:lower() if me == OWNER:lower() then
unlockOwner() elseif me == COOWNER:lower() then unlockCo() end for _, p in ipairs(Players:GetPlayers()) do if p ~= lp then local n = p.Name:lower() if
n == OWNER:lower() then unlockOwner() elseif n == COOWNER:lower() then unlockCo() end end end end ISL.Y() local function achTick() local nGames, nDays,
secs = 0, 0, 0 for _ in pairs(data.games) do nGames = nGames + 1 end for _, g in pairs(data.days) do nDays = nDays + 1 for _, s in pairs(g) do secs = secs
+ s end end achSet("\104\111\112\112\101\114", nGames) achSet("\114\101\103\117\108\097\114", nDays) achSet("\104\111\117\114", math.floor(secs / 60))
achSet("\112\111\119\101\114", data.stats.used or 0) end local pv1, pc1, pv2, pc2, pSetWifi, pv3, pc3, pSetCpu, pv4, pc4, pSetGpu local NB = 40 local gbars,
hist = {}, {} local applyGraphics, applyUIQ ISL.Y() do local perf = TabPage("\080\101\114\102\111\114\109\097\110\099\101") local perfRow = mk("\070\114\097\109\101",
{Size = UDim2.new(1, 0, 0, 104)}, perf) list(perfRow, 12, true) pv1, pc1 = Stat(perfRow, "\070\114\097\109\101\032\114\097\116\101", 4, "\098\097\114\115\053")
pv2, pc2, pSetWifi = Stat(perfRow, "\078\101\116\119\111\114\107\032\112\105\110\103", 4, "\119\105\102\105") pv3, pc3, pSetCpu = Stat(perfRow, "\067\080\085\032\116\105\109\101",
4, "\119\105\102\105") pv4, pc4, pSetGpu = Stat(perfRow, "\071\080\085\032\116\105\109\101", 4, "\119\105\102\105") for _, e in ipairs({{pv1, "\070\114\097\109\101\032\114\097\116\101",
"\076\105\118\101\032\070\080\083\032\040\102\114\097\109\101\115\032\112\101\114\032\115\101\099\111\110\100\041"}, {pv2, "\078\101\116\119\111\114\107\032\112\105\110\103",
"\076\097\116\101\110\099\121\032\116\111\032\116\104\101\032\115\101\114\118\101\114"}, {pv3, "\067\080\085\032\116\105\109\101", "\077\105\108\108\105\115\101\099\111\110\100\115\032\121\111\117\114\032\112\114\111\099\101\115\115\111\114\032\116\097\107\101\115\032\112\101\114\032\102\114\097\109\101"},
{pv4, "\071\080\085\032\116\105\109\101", "\077\105\108\108\105\115\101\099\111\110\100\115\032\121\111\117\114\032\103\114\097\112\104\105\099\115\032\099\097\114\100\032\116\097\107\101\115\032\112\101\114\032\102\114\097\109\101"}})
do regSearch(e[2], e[3], "\083\101\116\116\105\110\103\115\032\062\032\080\101\114\102\111\114\109\097\110\099\101", function() openTab("\080\101\114\102\111\114\109\097\110\099\101")
end, e[1].Parent) end local gcard = mk("\070\114\097\109\101", {Position = UDim2.fromOffset(0, 116), Size = UDim2.new(0.58, -6, 1, -116)}, perf) th(gcard,
"\112\097\110\101\108"); rc(gcard, 20); sk(gcard, 0.92); glassAuto(gcard, 20) T(gcard, "\070\114\097\109\101\032\114\097\116\101\032\104\105\115\116\111\114\121",
16, "\116\101\120\116", {Position = UDim2.fromOffset(20, 14), Size = UDim2.new(0.6, 0, 0, 20)}) T(gcard, "\076\097\115\116\032\052\048\032\115\097\109\112\108\101\115",
12, "\115\117\098", {Font = FM, Position = UDim2.fromOffset(20, 36), Size = UDim2.new(0.6, 0, 0, 16)}) local gplot = mk("\070\114\097\109\101", {Position
= UDim2.fromOffset(20, 66), Size = UDim2.new(1, -40, 1, -86)}, gcard) for i = 1, NB do hist[i] = 0 local b = mk("\070\114\097\109\101", {AnchorPoint =
Vector2.new(0, 1), Position = UDim2.new((i - 1) / NB, 0, 1, 0), Size = UDim2.new(1 / NB - 0.004, 0, 0.02, 0)}, gplot) th(b, "\098\116\110"); pill(b) gbars[i]
= b end local qcard = mk("\070\114\097\109\101", {AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, 0, 0, 116), Size = UDim2.new(0.42, -6, 1, -116)},
perf) th(qcard, "\112\097\110\101\108"); rc(qcard, 20); sk(qcard, 0.92); glassAuto(qcard, 20) T(qcard, "\081\117\097\108\105\116\121", 16, "\116\101\120\116",
{Position = UDim2.fromOffset(20, 14), Size = UDim2.new(1, -40, 0, 20)}) ISL.Y() local function qRow(y, titleTxt, desc, getv, setv) T(qcard, titleTxt, 14,
"\116\101\120\116", {Position = UDim2.fromOffset(20, y), Size = UDim2.new(1, -40, 0, 18)}) T(qcard, desc, 12, "\115\117\098", {Font = FR, Position = UDim2.fromOffset(20,
y + 20), Size = UDim2.new(1, -40, 0, 16)}) local holder = mk("\070\114\097\109\101", {Position = UDim2.fromOffset(20, y + 44), Size = UDim2.fromOffset(240,
40)}, qcard) Seg(holder, {"\076\111\119", "\077\101\100\105\117\109", "\077\097\120"}, getv, setv, 240) regSearch(titleTxt, desc, "\083\101\116\116\105\110\103\115\032\062\032\080\101\114\102\111\114\109\097\110\099\101",
function() openTab("\080\101\114\102\111\114\109\097\110\099\101") end, holder) end qRow(54, "\085\073\032\097\110\100\032\071\085\073", "\069\102\102\101\099\116\115\044\032\098\097\099\107\103\114\111\117\110\100\032\097\110\100\032\103\108\097\115\115",
function() return S.uiq end, function(i) applyUIQ(i) end) qRow(148, "\071\114\097\112\104\105\099\115", "\076\111\119\032\061\032\118\101\114\121\032\108\111\119\032\032\045\032\032\077\097\120\032\061\032\098\101\115\116\032\105\116\032\099\097\110\032\103\101\116",
function() return S.gq end, function(i) applyGraphics(i) end) end local infoVals = {} ISL.Y() do local app = TabPage("\065\112\112\101\097\114\097\110\099\101")
local appScroll = mk("\083\099\114\111\108\108\105\110\103\070\114\097\109\101", {Size = UDim2.fromScale(1, 1), CanvasSize = UDim2.new(), AutomaticCanvasSize
= Enum.AutomaticSize.Y, ScrollBarThickness = 3, ScrollBarImageTransparency = 0.5}, app) list(appScroll, 16); pad(appScroll, 0, 0, 8, 16) SR.tab, SR.scroll
= "\065\112\112\101\097\114\097\110\099\101", appScroll local gfTok = 0 local function fadePropsOf(o) if o:IsA("\085\073\083\116\114\111\107\101") then
return {"\084\114\097\110\115\112\097\114\101\110\099\121", "\067\111\108\111\114"} end if o:IsA("\071\117\105\079\098\106\101\099\116") then if o:IsA("\084\101\120\116\076\097\098\101\108")
or o:IsA("\084\101\120\116\066\117\116\116\111\110") or o:IsA("\084\101\120\116\066\111\120") then return {"\066\097\099\107\103\114\111\117\110\100\084\114\097\110\115\112\097\114\101\110\099\121",
"\066\097\099\107\103\114\111\117\110\100\067\111\108\111\114\051", "\084\101\120\116\067\111\108\111\114\051"} end if o:IsA("\073\109\097\103\101\076\097\098\101\108")
or o:IsA("\073\109\097\103\101\066\117\116\116\111\110") then return {"\066\097\099\107\103\114\111\117\110\100\084\114\097\110\115\112\097\114\101\110\099\121",
"\066\097\099\107\103\114\111\117\110\100\067\111\108\111\114\051", "\073\109\097\103\101\084\114\097\110\115\112\097\114\101\110\099\121"} end return
{"\066\097\099\107\103\114\111\117\110\100\084\114\097\110\115\112\097\114\101\110\099\121", "\066\097\099\107\103\114\111\117\110\100\067\111\108\111\114\051"}
end end local function crossFade(apply) if not S.anim then apply(); return end local before = {} local function walk(root) for _, o in ipairs(root:GetChildren())
do if o:IsA("\071\117\105\079\098\106\101\099\116") and not o.Visible then continue end local ps = fadePropsOf(o) if ps then for _, k in ipairs(ps) do
before[#before + 1] = {o, k, o[k]} end end walk(o) end end walk(win) apply() local jobs = {} local wx, ww = win.AbsolutePosition.X, math.max(win.AbsoluteSize.X,
1) for _, e in ipairs(before) do local o, k, a = e[1], e[2], e[3] local b = o[k] if a ~= b then local xn = o:IsA("\071\117\105\079\098\106\101\099\116")
and math.clamp((o.AbsolutePosition.X + o.AbsoluteSize.X / 2 - wx) / ww, 0, 1) or (o.Parent and o.Parent:IsA("\071\117\105\079\098\106\101\099\116") and
math.clamp((o.Parent.AbsolutePosition.X + o.Parent.AbsoluteSize.X / 2 - wx) / ww, 0, 1)) or 0.5 jobs[#jobs + 1] = {o, k, a, b, xn} o[k] = a end end local
holder = mk("\070\114\097\109\101", {Size = UDim2.fromScale(1, 1), ClipsDescendants = true, ZIndex = 100, Active = false}, win) rc(holder, 28) local band
= mk("\070\114\097\109\101", {Size = UDim2.fromScale(0.34, 1), Position = UDim2.fromScale(-0.4, 0), BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency
= 0, ZIndex = 100}, holder) mk("\085\073\071\114\097\100\105\101\110\116", {Rotation = 12, Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0,
1), NumberSequenceKeypoint.new(0.45, 0.9), NumberSequenceKeypoint.new(0.55, 0.9), NumberSequenceKeypoint.new(1, 1)})}, band) gfTok = gfTok + 1 local id,
t0, dur = gfTok, os.clock(), 0.9 / S.speed task.spawn(function() while gfTok == id do local t = math.clamp((os.clock() - t0) / dur, 0, 1) for _, j in ipairs(jobs)
do local o = j[1] if o.Parent then local u = math.clamp((t - j[5] * 0.45) / 0.55, 0, 1) local a = u * u * u * (u * (u * 6 - 15) + 10) local x, y = j[3],
j[4] if typeof(x) == "\067\111\108\111\114\051" then o[j[2]] = x:Lerp(y, a) else o[j[2]] = x + (y - x) * a end end end band.Position = UDim2.fromScale(math.clamp((t
- 0.275) / 0.45, -0.4, 1.1) - 0.17, 0) if t >= 1 then break end RunService.RenderStepped:Wait() end holder:Destroy() end) end ISL.Y() local function Section(parent,
titleTxt, ord) local pl = parent:FindFirstChildOfClass("\085\073\076\105\115\116\076\097\121\111\117\116") if pl then pl.Padding = UDim.new(0, 0) end local
wrap = mk("\070\114\097\109\101", {Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, LayoutOrder = ord},
parent) local wl = Instance.new("\085\073\076\105\115\116\076\097\121\111\117\116") wl.SortOrder = Enum.SortOrder.LayoutOrder wl.Parent = wrap local outer
= mk("\070\114\097\109\101", {Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, LayoutOrder = 1}, wrap) local gap = mk("\070\114\097\109\101",
{Size = UDim2.new(1, 0, 0, 12), BackgroundColor3 = Color3.new(0, 0, 0), BackgroundTransparency = 0, BorderSizePixel = 0, LayoutOrder = 2}, wrap) local
gapG = mk("\085\073\071\114\097\100\105\101\110\116", {Rotation = 90, Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.5,
0.94), NumberSequenceKeypoint.new(1, 1)})}, gap) local gcur GS[#GS + 1] = function(light) if not gap.Parent then return false end if gcur == light then
return end gcur = light gap.BackgroundColor3 = light and Color3.fromRGB(110, 124, 166) or Color3.new(0, 0, 0) gap.BackgroundTransparency = light and 0.55
or 0 end GS[#GS]((S.mode == "\108\105\103\104\116")) th(outer, "\112\097\110\101\108"); rc(outer, 20); glass(outer, 20) local c = mk("\070\114\097\109\101",
{Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1}, outer) list(c, 0); pad(c, 22, 16, 22, 4) local h = T(c,
string.upper(titleTxt), 12, "\115\117\098", {Size = UDim2.new(1, 0, 0, 24)}) h.LayoutOrder = 0 return c end ISL.Y() local function Row(sec, titleTxt, desc,
ord) local r = mk("\070\114\097\109\101", {Size = UDim2.new(1, 0, 0, 74), LayoutOrder = ord}, sec) fx(r, 1) if ord > 1 then local groove = mk("\070\114\097\109\101",
{Size = UDim2.new(1, 0, 0, 1), BackgroundColor3 = Color3.new(0, 0, 0), BackgroundTransparency = 0.45, BorderSizePixel = 0}, r) local gg = Instance.new("\085\073\071\114\097\100\105\101\110\116")
gg.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.18, 0.55), NumberSequenceKeypoint.new(0.5, 0), NumberSequenceKeypoint.new(0.82,
0.55), NumberSequenceKeypoint.new(1, 1)}) gg.Parent = groove local d = mk("\070\114\097\109\101", {Position = UDim2.fromOffset(0, 1), Size = UDim2.new(1,
0, 0, 1), BorderSizePixel = 0}, r) th(d, "\116\101\120\116\098\103") d.BackgroundTransparency = 0.9 local dg = Instance.new("\085\073\071\114\097\100\105\101\110\116")
dg.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.2, 0.7), NumberSequenceKeypoint.new(0.5, 0), NumberSequenceKeypoint.new(0.8,
0.7), NumberSequenceKeypoint.new(1, 1)}) dg.Parent = d end T(r, titleTxt, 15, "\116\101\120\116", {Position = UDim2.fromOffset(0, 17), Size = UDim2.new(0.5,
0, 0, 20)}) T(r, desc, 12, "\115\117\098", {Font = FR, Position = UDim2.fromOffset(0, 39), Size = UDim2.new(0.5, 0, 0, 16)}) if SR.tab then local tn =
SR.tab regSearch(titleTxt, desc, "\083\101\116\116\105\110\103\115\032\062\032" .. tn, function() openTab(tn) end, r) end return r end ISL.Y() local function
right2(o) o.AnchorPoint = Vector2.new(1, 0.5) o.Position = UDim2.new(1, 0, 0.5, 2) end local secA = Section(appScroll, "\067\111\108\111\114\115\032\038\032\097\116\109\111\115\112\104\101\114\101",
1) local rPal = Row(secA, "\065\099\099\101\110\116\032\112\097\108\101\116\116\101", "\067\111\108\111\114\115\032\116\104\101\032\098\117\116\116\111\110\115\044\032\098\097\114\115\032\097\110\100\032\099\104\097\114\116\115",
1) rPal.Size = UDim2.new(1, 0, 0, 164) local palHold = mk("\070\114\097\109\101", {Size = UDim2.fromOffset(4 * 108 + 3 * 8, 3 * 40 + 2 * 8)}, rPal) right2(palHold)
local palGrid = Instance.new("\085\073\071\114\105\100\076\097\121\111\117\116") palGrid.CellSize = UDim2.fromOffset(108, 40) palGrid.CellPadding = UDim2.fromOffset(8,
8) palGrid.SortOrder = Enum.SortOrder.LayoutOrder palGrid.Parent = palHold local palBtns, palSw = {}, {} for i, a in ipairs(ACC) do local b = mk("\084\101\120\116\066\117\116\116\111\110",
{Text = "", LayoutOrder = i}, palHold) th(b, "\112\097\110\101\108\050"); rc(b, 12) local st = sk(b, 0.9); glass(b, 12, true) palSw[i] = {} for q = 1,
4 do palSw[i][q] = mk("\070\114\097\109\101", {Position = UDim2.fromOffset(12 + ((q - 1) % 2) * 10, 10 + math.floor((q - 1) / 2) * 10), Size = UDim2.fromOffset(10,
10), BackgroundTransparency = 0, BackgroundColor3 = a[2 + q]}, b) end T(b, a[1], 13, "\116\101\120\116", {Position = UDim2.fromOffset(40, 0), Size = UDim2.new(1,
-46, 1, 0), Font = FB}) fx(b, 1.05) palBtns[i] = st b.MouseButton1Click:Connect(function() S.accent = i bump("\083\101\116\116\105\110\103\115") retheme()
achSet("\115\116\121\108\101", 1) end) end table.insert(refreshers, function() for i, st in ipairs(palBtns) do tw(st, 0.3, {Transparency = (i == S.accent)
and 0.1 or 0.9}) end end) local rHue = Row(secA, "\067\117\115\116\111\109\032\099\111\108\111\117\114", "\068\114\097\103\032\116\111\032\109\105\120\032\121\111\117\114\032\118\101\114\121\032\111\119\110\032\097\099\099\101\110\116\032\099\111\108\111\114",
2) right2((Slider(rHue, 0, 1, 0.005, function() return S.hue end, function(v) S.hue = v setCustom(v) for q = 1, 4 do palSw[CUSTOM_IDX][q].BackgroundColor3
= ACC[CUSTOM_IDX][2 + q] end end, 340, function(v) return math.floor(v * 360) .. "\032\100\101\103" end, function() S.accent = CUSTOM_IDX retheme() achSet("\115\116\121\108\101",
1) end))) local rVig = Row(secA, "\066\097\099\107\103\114\111\117\110\100\032\118\105\103\110\101\116\116\101\032\040\072\111\109\101\041", "\068\097\114\107\101\110\115\032\116\104\101\032\101\100\103\101\115\032\111\102\032\116\104\101\032\072\111\109\101\032\112\097\103\101\032\045\032\116\114\121\032\068\097\114\107",
3) local vigSeg = Seg(rVig, {"\076\105\103\104\116", "\078\111\114\109\097\108", "\068\097\114\107"}, function() return S.vig end, function(i) S.vig =
i; shadeRefresh(); notify("\086\105\103\110\101\116\116\101\058\032" .. ({"\076\105\103\104\116", "\078\111\114\109\097\108", "\068\097\114\107"})[i] ..
"\032\040\115\101\101\032\105\116\032\111\110\032\072\111\109\101\041") end, 240) right2(vigSeg) local secW = Section(appScroll, "\087\105\110\100\111\119",
2) local rMode = Row(secW, "\084\104\101\109\101", "\068\097\114\107\032\111\114\032\108\105\103\104\116\032\105\110\116\101\114\102\097\099\101\032\097\099\114\111\115\115\032\101\118\101\114\121\032\112\097\103\101",
1) right2((Seg(rMode, {"\068\097\114\107", "\076\105\103\104\116"}, function() return S.mode == "\100\097\114\107" and 1 or 2 end, function(i) S.mode =
(i == 1) and "\100\097\114\107" or "\108\105\103\104\116"; crossFade(function() retheme(true) end) end, 180))) local rGlass = Row(secW, "\071\108\097\115\115",
"\072\111\119\032\115\101\101\045\116\104\114\111\117\103\104\032\116\104\101\032\119\105\110\100\111\119\032\097\110\100\032\112\097\110\101\108\115\032\097\114\101",
2) right2((Seg(rGlass, {"\076\111\119", "\077\101\100\105\117\109", "\072\105\103\104", "\085\108\116\114\097"}, function() return S.glass end, function(i)
S.glass = i; crossFade(function() retheme(true) end) end, 300))) do local old = Lighting:FindFirstChild("\076\086\095\085\108\116\114\097\071\108\097\115\115")
if old then old:Destroy() end local sheen = mk("\070\114\097\109\101", {Name = "\083\104\101\101\110", Size = UDim2.fromScale(1, 1), BackgroundTransparency
= 0, BackgroundColor3 = Color3.new(1, 1, 1), ZIndex = 0, Visible = false}, win) rc(sheen, 28) mk("\085\073\071\114\097\100\105\101\110\116", {Rotation
= 60, Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.8), NumberSequenceKeypoint.new(0.22, 0.95), NumberSequenceKeypoint.new(0.45,
0.99), NumberSequenceKeypoint.new(0.6, 0.96), NumberSequenceKeypoint.new(0.75, 0.99), NumberSequenceKeypoint.new(1, 0.94)})}, sheen) local rim = mk("\070\114\097\109\101",
{Name = "\082\105\109", Position = UDim2.fromOffset(2, 2), Size = UDim2.new(1, -4, 1, -4), ZIndex = 0, Visible = false}, win) rc(rim, 26) local line =
mk("\085\073\083\116\114\111\107\101", {Thickness = 1.5, Color = Color3.new(1, 1, 1)}, rim) mk("\085\073\071\114\097\100\105\101\110\116", {Rotation =
45, Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.35), NumberSequenceKeypoint.new(0.35, 0.9), NumberSequenceKeypoint.new(0.7, 0.9),
NumberSequenceKeypoint.new(1, 0.35)})}, line) local function update() local ultra = S.glass == 4 sheen.Visible = true sheen.BackgroundTransparency = ultra
and 0 or 1 rim.Visible = false end table.insert(refreshers, update) update() end local rRound = Row(secW, "\082\111\117\110\100\110\101\115\115", "\067\111\114\110\101\114\032\115\116\121\108\101\032\111\102\032\116\104\101\032\119\104\111\108\101\032\105\110\116\101\114\102\097\099\101",
3) right2((Seg(rRound, {"\083\104\097\114\112", "\078\111\114\109\097\108", "\082\111\117\110\100"}, function() return S.round end, function(i) S.round
= i; recorner(); if SR.adminRelayout then SR.adminRelayout() end end, 240))) local rRes = Row(secW, "\082\101\115\111\108\117\116\105\111\110", "\072\105\103\104\101\114\032\061\032\115\104\097\114\112\101\114\032\112\105\099\116\117\114\101\115\044\032\099\114\105\115\112\101\114\032\108\105\110\101\115\044\032\115\109\111\111\116\104\101\114\032\109\111\116\105\111\110\046\032\073\116\032\100\111\101\115\032\110\111\116\032\099\104\097\110\103\101\032\116\104\101\032\119\105\110\100\111\119\032\115\105\122\101",
4) right2((Seg(rRes, {"\049\048\056\048\112", "\049\052\052\048\112", "\052\075"}, function() return S.res end, function(i) S.res = i; if applyRes then
applyRes() end; notify("\082\101\115\111\108\117\116\105\111\110\058\032" .. ({"\049\048\056\048\112", "\049\052\052\048\112", "\052\075"})[i] .. "\032\045\032\097\112\112\108\105\101\100")
end, 300))) local rSize = Row(secW, "\087\105\110\100\111\119\032\115\105\122\101", "\069\120\116\114\097\032\115\109\097\108\108\044\032\083\109\097\108\108\044\032\078\111\114\109\097\108\032\111\114\032\076\097\114\103\101\046\032\069\097\099\104\032\115\116\101\112\032\105\115\032\053\037\032\098\105\103\103\101\114\046\032\078\111\114\109\097\108\032\105\115\032\116\104\101\032\100\101\102\097\117\108\116",
5) right2((Seg(rSize, {"\069\120\116\114\097\032\115\109\097\108\108", "\083\109\097\108\108", "\078\111\114\109\097\108", "\076\097\114\103\101"}, function()
return S.size end, function(i) S.size = i; if applyScale then applyScale() end; notify("\087\105\110\100\111\119\032\115\105\122\101\058\032" .. ({"\069\120\116\114\097\032\115\109\097\108\108",
"\083\109\097\108\108", "\078\111\114\109\097\108", "\076\097\114\103\101"})[i]) end, 360))) local secM = Section(appScroll, "\077\111\116\105\111\110",
3) local rSpd = Row(secM, "\065\110\105\109\097\116\105\111\110\032\115\112\101\101\100", "\048\046\049\032\105\115\032\118\101\114\121\032\115\108\111\119\044\032\049\046\048\032\105\115\032\110\111\114\109\097\108\044\032\050\046\048\032\105\115\032\100\111\117\098\108\101\032\115\112\101\101\100",
1) right2((Slider(rSpd, 0.1, 2, 0.05, function() return S.speed end, function(v) S.speed = v end, 340, function(v) return ("\037\046\050\102\120"):format(v)
end, function(v) notify(("\065\110\105\109\097\116\105\111\110\032\115\112\101\101\100\058\032\037\046\050\102\120"):format(v)) if v <= 0.3 then achSet("\115\108\111\119",
1) end end))) local secE = Section(appScroll, "\073\110\116\101\114\102\097\099\101\032\101\108\101\109\101\110\116\115", 4) ISL.Y() local function SwitchRow(ord,
titleTxt, desc, key, after, secx) local r = Row(secx or secE, titleTxt, desc, ord) local sw = Switch(r, function() return S[key] end, function(v) S[key]
= v; if after then after() end end) right2(sw) end SwitchRow(1, "\065\110\105\109\097\116\105\111\110\115", "\083\108\105\100\101\115\044\032\102\097\100\101\115\032\097\110\100\032\098\111\117\110\099\101\115\032\040\111\102\102\032\061\032\105\110\115\116\097\110\116\041",
"\097\110\105\109", nil, secM and nil) SwitchRow(2, "\080\114\111\102\105\108\101\032\112\105\108\108\032\040\116\111\112\041", "\083\104\111\119\115\032\121\111\117\114\032\097\118\097\116\097\114\032\097\110\100\032\111\110\108\105\110\101\032\115\116\097\116\117\115",
"\112\105\108\108", function() avChip.Visible = S.pill end) SwitchRow(3, "\065\118\097\116\097\114\032\098\097\099\107\103\114\111\117\110\100", "\089\111\117\114\032\082\111\098\108\111\120\032\097\118\097\116\097\114\032\111\110\032\116\104\101\032\104\111\109\101\032\112\097\103\101",
"\097\118\097\116\097\114", function() avHold.Visible = S.avatar end) SwitchRow(4, "\076\105\118\105\110\103\032\098\097\099\107\103\114\111\117\110\100",
"\083\108\111\119\032\100\114\105\102\116\105\110\103\032\114\105\112\112\108\101\115\032\098\101\104\105\110\100\032\101\118\101\114\121\032\112\097\103\101",
"\108\105\118\101", function() live.Visible = S.live end) SwitchRow(5, "\070\114\111\115\116\101\100\032\098\108\117\114", "\066\108\117\114\115\032\116\104\101\032\103\097\109\101\032\098\101\104\105\110\100\032\116\104\101\032\119\105\110\100\111\119\044\032\108\105\107\101\032\114\101\097\108\032\103\108\097\115\115",
"\098\108\117\114", function() if ISL.blur then ISL.blur() end end) local secI2 = Section(appScroll, "\077\105\110\105\032\098\097\114\032\040\068\121\110\097\109\105\099\032\073\115\108\097\110\100\041",
5) ISL.Y() local function islRefresh(preview) if ISL.apply then ISL.apply() end if preview and ISL.preview then ISL.preview() end end local rIs = Row(secI2,
"\083\104\097\112\101", "\080\105\099\107\032\097\032\115\104\097\112\101\032\045\032\105\116\032\112\114\101\118\105\101\119\115\032\114\105\103\104\116\032\097\119\097\121",
1) rIs.Size = UDim2.new(1, 0, 0, 142) local shapeHold = mk("\070\114\097\109\101", {Position = UDim2.fromOffset(0, 70), Size = UDim2.new(1, 0, 0, 62)},
rIs) local shapeLines = {} local refreshShapes for i, st in ipairs(ISL.styles) do local b = mk("\084\101\120\116\066\117\116\116\111\110", {Text = "",
Position = UDim2.fromOffset((i - 1) * 96, 0), Size = UDim2.fromOffset(88, 62)}, shapeHold) th(b, "\112\097\110\101\108\050"); rc(b, 14) shapeLines[i] =
sk(b, 0.9) local pvw = mk("\070\114\097\109\101", {AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 8), Size = UDim2.fromOffset(st.pv[1],
st.pv[2]), BackgroundTransparency = 0, BackgroundColor3 = Color3.fromRGB(8, 8, 10)}, b) corner(pvw, st.pv[3]) mk("\085\073\083\116\114\111\107\101", {Thickness
= 1, Color = Color3.new(1, 1, 1), Transparency = 0.7}, pvw) local tick = mk("\070\114\097\109\101", {BackgroundTransparency = 0, BackgroundColor3 = GREEN},
pvw) pill(tick) if st.mode == "\100\111\116" then tick.AnchorPoint = Vector2.new(0.5, 0.5) tick.Position = UDim2.fromScale(0.5, 0.5) tick.Size = UDim2.fromOffset(4,
4) elseif st.mode == "\116\105\108\101" or st.mode == "\116\097\108\108" then tick.AnchorPoint = Vector2.new(0.5, 0) tick.Position = UDim2.new(0.5, 0,
0, 6) tick.Size = UDim2.fromOffset(10, 3) else tick.AnchorPoint = Vector2.new(0, 0.5) tick.Position = UDim2.new(0, 7, 0.5, 0) tick.Size = UDim2.fromOffset(4,
4) end T(b, st.name, 11, "\115\117\098", {Font = FM, Position = UDim2.fromOffset(0, 45), Size = UDim2.new(1, 0, 0, 14), align = Enum.TextXAlignment.Center})
fx(b, 1.05) b.MouseButton1Click:Connect(function() S.islStyle = i bump("\083\101\116\116\105\110\103\115") refreshShapes() islRefresh(true) end) end refreshShapes
= function() for i, line in ipairs(shapeLines) do tw(line, 0.3, {Transparency = (i == S.islStyle) and 0.05 or 0.9}) end end table.insert(refreshers, refreshShapes)
refreshShapes() local rIc = Row(secI2, "\067\111\108\111\114", "\066\108\097\099\107\044\032\115\101\101\045\116\104\114\111\117\103\104\032\103\108\097\115\115\044\032\111\114\032\121\111\117\114\032\097\099\099\101\110\116\032\099\111\108\111\114",
2) right2((Seg(rIc, {"\080\097\110\101\108", "\071\108\097\115\115", "\065\099\099\101\110\116"}, function() return S.islCol end, function(i) S.islCol
= i; islRefresh(true) end, 300))) local rPv = Row(secI2, "\080\114\101\118\105\101\119", "\083\104\111\119\115\032\121\111\117\114\032\109\105\110\105\032\098\097\114\032\102\111\114\032\097\032\102\101\119\032\115\101\099\111\110\100\115",
3) right2(Btn(rPv, "\080\114\101\118\105\101\119", true, UDim2.fromOffset(120, 40), nil, function() islRefresh(true) end)) do local sec = Section(appScroll,
"\077\101\115\115\097\103\101\032\112\111\112\045\117\112\032\040\097\110\110\111\117\110\099\101\109\101\110\116\115\041", 6) local function preview()
if LVNET.preview then LVNET.preview() end end local rS = Row(sec, "\083\104\097\112\101", "\072\111\119\032\097\110\110\111\117\110\099\101\109\101\110\116\115\032\108\111\111\107\032\045\032\105\116\032\112\114\101\118\105\101\119\115\032\114\105\103\104\116\032\097\119\097\121",
1) rS.Size = UDim2.new(1, 0, 0, 142) local hold = mk("\070\114\097\109\101", {Position = UDim2.fromOffset(0, 70), Size = UDim2.new(1, 0, 0, 62)}, rS) local
lines = {} local function mark() for i, line in ipairs(lines) do tw(line, 0.3, {Transparency = (i == S.popStyle) and 0.05 or 0.9}) end end for i, st in
ipairs(ISL.pops) do local b = mk("\084\101\120\116\066\117\116\116\111\110", {Text = "", Position = UDim2.fromOffset((i - 1) * 96, 0), Size = UDim2.fromOffset(88,
62)}, hold) th(b, "\112\097\110\101\108\050"); rc(b, 14) lines[i] = sk(b, 0.9) local pvw = mk("\070\114\097\109\101", {AnchorPoint = Vector2.new(0.5, 0),
Position = UDim2.new(0.5, 0, 0, st.stack and 7 or 14), Size = UDim2.fromOffset(st.pv[1], st.pv[2]), BackgroundTransparency = 0, BackgroundColor3 = Color3.fromRGB(8,
8, 10)}, b) corner(pvw, st.pv[3]) mk("\085\073\083\116\114\111\107\101", {Thickness = 1, Color = Color3.new(1, 1, 1), Transparency = 0.7}, pvw) local function
bit(x, y, w, h, clr) local d = mk("\070\114\097\109\101", {Position = UDim2.fromOffset(x, y), Size = UDim2.fromOffset(w, h), BackgroundTransparency = 0,
BackgroundColor3 = clr}, pvw) pill(d) end local grey = Color3.fromRGB(165, 165, 172) if st.stack then bit(st.pv[1] / 2 - 5, 4, 10, 10, GREEN); bit(9, 18,
st.pv[1] - 18, 2, grey); bit(13, 23, st.pv[1] - 26, 2, grey) else local d = st.pv[2] - 8 bit(5, 4, d, d, GREEN); bit(d + 9, st.pv[2] / 2 - 4, st.pv[1]
- d - 17, 2, grey); bit(d + 9, st.pv[2] / 2 + 2, st.pv[1] - d - 24, 2, grey) end T(b, st.name, 11, "\115\117\098", {Font = FM, Position = UDim2.fromOffset(0,
45), Size = UDim2.new(1, 0, 0, 14), align = Enum.TextXAlignment.Center}) fx(b, 1.05) b.MouseButton1Click:Connect(function() S.popStyle = i bump("\083\101\116\116\105\110\103\115")
mark() preview() end) end table.insert(refreshers, mark) mark() local rC = Row(sec, "\067\111\108\111\114", "\066\108\097\099\107\044\032\115\101\101\045\116\104\114\111\117\103\104\032\103\108\097\115\115\044\032\111\114\032\121\111\117\114\032\097\099\099\101\110\116\032\099\111\108\111\114",
2) right2((Seg(rC, {"\066\108\097\099\107", "\071\108\097\115\115", "\065\099\099\101\110\116"}, function() return S.popCol end, function(i) S.popCol =
i; preview() end, 300))) local rP = Row(sec, "\080\114\101\118\105\101\119", "\083\104\111\119\115\032\097\032\116\101\115\116\032\097\110\110\111\117\110\099\101\109\101\110\116\032\111\110\032\121\111\117\114\032\115\099\114\101\101\110\032\111\110\108\121",
3) right2(Btn(rP, "\080\114\101\118\105\101\119", true, UDim2.fromOffset(120, 40), nil, preview)) end local sysT = TabPage("\083\121\115\116\101\109")
local sysScroll = mk("\083\099\114\111\108\108\105\110\103\070\114\097\109\101", {Size = UDim2.fromScale(1, 1), CanvasSize = UDim2.new(), AutomaticCanvasSize
= Enum.AutomaticSize.Y, ScrollBarThickness = 3, ScrollBarImageTransparency = 0.5}, sysT) list(sysScroll, 16); pad(sysScroll, 0, 0, 8, 16) SR.tab, SR.scroll
= "\083\121\115\116\101\109", sysScroll local INFO = {{"\086\101\114\115\105\111\110", "\076\045\086\032\076\097\117\110\099\104\101\114\032\118\053\046\049\051\050"},
{"\080\108\097\099\101\032\073\068", tostring(game.PlaceId)}, {"\080\108\097\121\101\114\115", "\045"}, {"\065\100\109\105\110\032\115\101\114\118\101\114",
"\045"}, {"\077\101\109\111\114\121", "\045"}, {"\083\097\118\101\100\032\100\097\116\097", hasFS and "\079\110\032\116\104\105\115\032\100\101\118\105\099\101"
or "\083\101\115\115\105\111\110\032\111\110\108\121"}} local function panelCard(h, order) local c = mk("\070\114\097\109\101", {Size = UDim2.new(1, 0,
0, h), LayoutOrder = order}, sysScroll) th(c, "\112\097\110\101\108"); rc(c, 20); glass(c, 20) return c end do local hero = panelCard(128, 1) local art
= mk("\070\114\097\109\101", {Position = UDim2.fromOffset(20, 20), Size = UDim2.fromOffset(88, 88)}, hero) th(art, "\112\097\110\101\108\050"); corner(art,
18) T(art, "\076\045\086", 20, "\115\117\098", {Size = UDim2.fromScale(1, 1), align = Enum.TextXAlignment.Center}) local pic = mk("\073\109\097\103\101\076\097\098\101\108",
{Size = UDim2.fromScale(1, 1), ZIndex = 2, BackgroundTransparency = 1, Image = "\114\098\120\116\104\117\109\098\058\047\047\116\121\112\101\061\071\097\109\101\073\099\111\110\038\105\100\061"
.. game.GameId .. "\038\119\061\049\053\048\038\104\061\049\053\048"}, art) corner(pic, 18) local title = T(hero, gameName, 22, "\116\101\120\116", {Position
= UDim2.fromOffset(128, 26), Size = UDim2.new(1, -290, 0, 28)}) title.TextTruncate = Enum.TextTruncate.AtEnd task.spawn(function() while not nameReady
and title.Parent do task.wait(0.2) end title.Text = gameName end) T(hero, "\080\108\097\099\101\032\073\068", 12, "\115\117\098", {Font = FM, Position
= UDim2.fromOffset(128, 62), Size = UDim2.fromOffset(60, 18)}) infoVals["\080\108\097\099\101\032\073\068"] = T(hero, tostring(game.PlaceId), 13, "\116\101\120\116",
{Position = UDim2.fromOffset(190, 62), Size = UDim2.fromOffset(220, 18)}) infoVals["\086\101\114\115\105\111\110"] = T(hero, INFO[1][2], 12, "\115\117\098",
{Font = FM, Position = UDim2.fromOffset(128, 86), Size = UDim2.fromOffset(240, 18)}) Btn(hero, "\067\111\112\121\032\073\068", false, UDim2.fromOffset(120,
40), UDim2.new(1, -140, 0.5, -20), function() local ok = pcall(function() setclipboard(tostring(game.PlaceId)) end) notify(ok and "\080\108\097\099\101\032\073\068\032\099\111\112\105\101\100"
or "\089\111\117\114\032\101\120\101\099\117\116\111\114\032\099\097\110\110\111\116\032\099\111\112\121\032\116\101\120\116") end) regSearch("\080\108\097\099\101\032\073\068",
"\084\104\105\115\032\103\097\109\101", "\083\101\116\116\105\110\103\115\032\062\032\083\121\115\116\101\109", function() openTab("\083\121\115\116\101\109")
end, hero) end do local strip = panelCard(92, 2) for i, key in ipairs({"\080\108\097\121\101\114\115", "\077\101\109\111\114\121", "\065\100\109\105\110\032\115\101\114\118\101\114",
"\083\097\118\101\100\032\100\097\116\097"}) do local x = (i - 1) / 4 if i > 1 then local d = mk("\070\114\097\109\101", {Position = UDim2.new(x, 0, 0,
22), Size = UDim2.new(0, 1, 1, -44)}, strip) th(d, "\116\101\120\116\098\103"); d.BackgroundTransparency = 0.88 end T(strip, key, 12, "\115\117\098", {Font
= FM, Position = UDim2.new(x, 22, 0, 20), Size = UDim2.new(0.25, -30, 0, 16)}) local v = T(strip, "\045", 20, "\116\101\120\116", {Position = UDim2.new(x,
22, 0, 44), Size = UDim2.new(0.25, -30, 0, 28)}) v.TextTruncate = Enum.TextTruncate.AtEnd infoVals[key] = v end infoVals["\083\097\118\101\100\032\100\097\116\097"].Text
= INFO[6][2] regSearch("\083\101\114\118\101\114\032\105\110\102\111", "\080\108\097\121\101\114\115\044\032\109\101\109\111\114\121\032\097\110\100\032\097\100\109\105\110\032\115\101\114\118\101\114",
"\083\101\116\116\105\110\103\115\032\062\032\083\121\115\116\101\109", function() openTab("\083\121\115\116\101\109") end, strip) end local actList =
panelCard(144, 3) local function actRowAt(y, titleTxt, desc) local row = mk("\070\114\097\109\101", {Position = UDim2.fromOffset(0, y), Size = UDim2.new(1,
0, 0, 72), BackgroundTransparency = 1}, actList) T(row, titleTxt, 15, "\116\101\120\116", {Position = UDim2.fromOffset(22, 17), Size = UDim2.new(1, -180,
0, 20)}) T(row, desc, 12, "\115\117\098", {Font = FR, Position = UDim2.fromOffset(22, 39), Size = UDim2.new(1, -180, 0, 16)}) regSearch(titleTxt, desc,
"\083\101\116\116\105\110\103\115\032\062\032\083\121\115\116\101\109", function() openTab("\083\121\115\116\101\109") end, row) return row end local line
= mk("\070\114\097\109\101", {Position = UDim2.fromOffset(22, 72), Size = UDim2.new(1, -44, 0, 1)}, actList) th(line, "\116\101\120\116\098\103"); line.BackgroundTransparency
= 0.9 local resetCard = actRowAt(0, "\082\101\115\101\116\032\097\112\112\101\097\114\097\110\099\101", "\066\097\099\107\032\116\111\032\116\104\101\032\100\101\102\097\117\108\116\032\108\111\111\107")
Btn(resetCard, "\082\101\115\101\116", false, UDim2.fromOffset(120, 40), UDim2.new(1, -140, 0, 16), function() S.mode, S.glass, S.round, S.accent, S.vig
= "\100\097\114\107", 4, 2, 1, 2 S.res = 3 if applyRes then applyRes() end S.anim, S.speed, S.live, S.avatar, S.quick, S.pill, S.uiq = true, 1, true, true,
true, true, 3 S.size = 3 live.Visible, avHold.Visible, avChip.Visible = true, true, true qLabel.Visible, cardRow.Visible, seeAll.Visible = true, true,
true recorner() retheme() applyScale() notify("\065\112\112\101\097\114\097\110\099\101\032\114\101\115\101\116") end) local hideCard = actRowAt(72, "\072\105\100\101\032\109\101\110\117",
"\080\114\101\115\115\032\070\050\032\116\111\032\098\114\105\110\103\032\105\116\032\098\097\099\107") Btn(hideCard, "\072\105\100\101", false, UDim2.fromOffset(120,
40), UDim2.new(1, -140, 0, 16), function() setOpen(false) end) ISL.Y() do local BUG_WEBHOOK = "" local BUG_DB_URL = LVNET.url local page = TabPage("\066\117\103\115")
data.bugs = type(data.bugs) == "\116\097\098\108\101" and data.bugs or {} local kinds, kind, lastSend, busy = {"\066\117\103", "\073\100\101\097", "\079\116\104\101\114"},
1, 0, false local GOLD = Color3.fromRGB(245, 196, 70) local TINT = {Bug = Color3.fromRGB(240, 110, 115), Idea = Color3.fromRGB(110, 185, 240), Other =
Color3.fromRGB(150, 220, 170)} local feed, shown = nil, nil local server, refresh local function face(parent, userId, pos, size, gold) local ring = mk("\070\114\097\109\101",
{Position = pos, Size = UDim2.fromOffset(size, size)}, parent) th(ring, "\112\097\110\101\108\050"); pill(ring) local img = mk("\073\109\097\103\101\076\097\098\101\108",
{Size = UDim2.fromScale(1, 1), ZIndex = 2, Image = "\114\098\120\116\104\117\109\098\058\047\047\116\121\112\101\061\065\118\097\116\097\114\072\101\097\100\083\104\111\116\038\105\100\061"
.. userId .. THUMB()}, ring) pill(img) mk("\085\073\083\116\114\111\107\101", {Thickness = gold and 2.5 or 1, Color = gold and GOLD or Color3.new(1, 1,
1), Transparency = gold and 0 or 0.75}, ring) return ring end local left = mk("\070\114\097\109\101", {Size = UDim2.new(0.46, -6, 1, -8)}, page) th(left,
"\112\097\110\101\108"); rc(left, 20); glass(left, 20) local meOwner = lp.Name:lower() == OWNER:lower() face(left, lp.UserId, UDim2.fromOffset(20, 18),
46, meOwner) T(left, lp.Name, 16, "\116\101\120\116", {Position = UDim2.fromOffset(78, 22), Size = UDim2.new(1, -96, 0, 20)}) T(left, "\084\101\108\108\032\117\115\032\119\104\097\116\032\105\115\032\103\111\105\110\103\032\111\110",
12, "\115\117\098", {Font = FR, Position = UDim2.fromOffset(78, 44), Size = UDim2.new(1, -96, 0, 16)}) local kindRow = mk("\070\114\097\109\101", {Position
= UDim2.fromOffset(20, 78), Size = UDim2.new(1, -40, 0, 32)}, left) list(kindRow, 8, true) local kindBtns = {} local function paintKinds() for n, b in
ipairs(kindBtns) do tw(b, 0.25, {BackgroundColor3 = n == kind and col("\098\116\110") or col("\112\097\110\101\108\050"), TextColor3 = n == kind and col("\098\116\110\116\101\120\116")
or col("\115\117\098"), BackgroundTransparency = n == kind and 0 or 0.4}) end end for n, name in ipairs(kinds) do local b = mk("\084\101\120\116\066\117\116\116\111\110",
{Text = name, Font = FB, TextSize = 13, Size = UDim2.fromOffset(72, 32), LayoutOrder = n}, kindRow) pill(b); fx(b, 1.05) kindBtns[n] = b b.MouseButton1Click:Connect(function()
kind = n; paintKinds() end) end table.insert(refreshers, paintKinds) paintKinds() local input = mk("\084\101\120\116\066\111\120", {Text = "", PlaceholderText
= "\087\104\097\116\032\104\097\112\112\101\110\101\100\063\032\087\104\097\116\032\100\105\100\032\121\111\117\032\112\114\101\115\115\063", PlaceholderColor3
= Color3.fromRGB(140, 140, 148), ClearTextOnFocus = false, MultiLine = true, TextWrapped = true, ClipsDescendants = true, Font = FR, TextSize = 14, TextXAlignment
= Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Top, Position = UDim2.fromOffset(20, 122), Size = UDim2.new(1, -40, 1, -188)}, left) th(input,
"\112\097\110\101\108\050"); th(input, "\116\101\120\116"); rc(input, 14); pad(input, 14, 12, 14, 12) local line = sk(input, 0.85) input.Focused:Connect(function()
tw(line, 0.2, {Transparency = 0.2}) end) input.FocusLost:Connect(function() tw(line, 0.3, {Transparency = 0.85}) end) local counter = T(left, "\048\032\047\032\053\048\048",
12, "\115\117\098", {Font = FM, Position = UDim2.new(0, 20, 1, -44), Size = UDim2.fromOffset(100, 16)}) input:GetPropertyChangedSignal("\084\101\120\116"):Connect(function()
if #input.Text > 500 then input.Text = input.Text:sub(1, 500) end counter.Text = #input.Text .. "\032\047\032\053\048\048" end) local right = mk("\070\114\097\109\101",
{AnchorPoint = Vector2.new(1, 0), Position = UDim2.fromScale(1, 0), Size = UDim2.new(0.54, -6, 1, -8)}, page) th(right, "\112\097\110\101\108"); rc(right,
20); glass(right, 20) local heading = T(right, "\082\101\112\111\114\116\115", 16, "\116\101\120\116", {Position = UDim2.fromOffset(18, 14), Size = UDim2.new(1,
-36, 0, 20)}) local note = T(right, "", 11, "\115\117\098", {Font = FM, Position = UDim2.fromOffset(18, 36), Size = UDim2.new(1, -36, 0, 14)}) local rdiv
= mk("\070\114\097\109\101", {Position = UDim2.fromOffset(18, 56), Size = UDim2.new(1, -36, 0, 1)}, right) th(rdiv, "\116\101\120\116\098\103") rdiv.BackgroundTransparency
= 0.9 local scroll = mk("\083\099\114\111\108\108\105\110\103\070\114\097\109\101", {Position = UDim2.fromOffset(10, 64), Size = UDim2.new(1, -20, 1, -74),
CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y, ScrollBarThickness = 3, ScrollBarImageTransparency = 0.5}, right) list(scroll, 10);
pad(scroll, 6, 6, 10, 6) local function render(newest) local posts = feed or data.bugs heading.Text = feed and "\069\118\101\114\121\111\110\101\039\115\032\114\101\112\111\114\116\115"
or "\089\111\117\114\032\114\101\112\111\114\116\115" note.Text = feed and (#posts .. "\032\112\111\115\116\101\100") or "\079\110\108\121\032\121\111\117\032\099\097\110\032\115\101\101\032\116\104\101\115\101\032\045\032\115\101\116\032\076\086\078\069\084\046\117\114\108\032\097\116\032\116\104\101\032\116\111\112\032\116\111\032\115\104\097\114\101\032\116\104\101\109"
local sig = tostring(feed ~= nil) .. #posts .. tostring(posts[1] and posts[1].time) .. tostring(posts[1] and posts[1].text) if sig == shown and not newest
then return end shown = sig for _, c in ipairs(scroll:GetChildren()) do if c:IsA("\071\117\105\079\098\106\101\099\116") then c:Destroy() end end if #posts
== 0 then T(scroll, "\078\111\032\114\101\112\111\114\116\115\032\121\101\116\046\032\066\101\032\116\104\101\032\102\105\114\115\116\046", 13, "\115\117\098",
{Font = FR, Size = UDim2.new(1, 0, 0, 30)}) end for n, e in ipairs(posts) do local who = e.name or lp.Name local gold = e.owner or who:lower() == OWNER:lower()
local card = mk("\070\114\097\109\101", {Size = UDim2.new(1, 0, 0, 68), AutomaticSize = Enum.AutomaticSize.Y, LayoutOrder = n}, scroll) th(card, "\112\097\110\101\108\050");
rc(card, 16); pad(card, 0, 0, 0, 12) mk("\085\073\083\116\114\111\107\101", {Thickness = gold and 1.5 or 1, Color = gold and GOLD or Color3.new(1, 1, 1),
Transparency = gold and 0.1 or 0.9}, card) if not gold then glassLite(card) end face(card, e.id or lp.UserId, UDim2.fromOffset(12, 12), 42, gold) local
name = mk("\084\101\120\116\076\097\098\101\108", {Text = who .. (gold and "\032\032\045\032\032\079\087\078\069\082" or ""), Font = FB, TextSize = 14,
TextColor3 = gold and GOLD or col("\116\101\120\116"), TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, Position = UDim2.fromOffset(66,
12), Size = UDim2.new(1, -130, 0, 18)}, card) if not gold then th(name, "\116\101\120\116") end mk("\084\101\120\116\076\097\098\101\108", {Text = e.kind,
Font = FB, TextSize = 11, TextColor3 = TINT[e.kind] or TINT.Other, TextXAlignment = Enum.TextXAlignment.Right, AnchorPoint = Vector2.new(1, 0), Position
= UDim2.new(1, -14, 0, 13), Size = UDim2.fromOffset(50, 14)}, card) local when = e.time and os.date("\037\100\032\037\098\044\032\037\072\058\037\077",
e.time) or "\069\097\114\108\105\101\114" if not feed and not e.sent then when = when .. "\032\032\045\032\032\110\111\116\032\115\101\110\116" end T(card,
when, 11, "\115\117\098", {Font = FM, Position = UDim2.fromOffset(66, 31), Size = UDim2.new(1, -80, 0, 14)}) local txt = T(card, e.text, 13, "\116\101\120\116",
{Font = FR, wrap = true, Position = UDim2.fromOffset(66, 50), Size = UDim2.new(1, -80, 0, 0)}) txt.AutomaticSize = Enum.AutomaticSize.Y txt.TextTruncate
= Enum.TextTruncate.None if not feed or e.id == lp.UserId or isAdmin then local x = mk("\084\101\120\116\066\117\116\116\111\110", {Text = "", AnchorPoint
= Vector2.new(1, 0), Position = UDim2.new(1, -72, 0, 9), Size = UDim2.fromOffset(24, 24), ZIndex = 3}, card) th(x, "\112\097\110\101\108"); pill(x); fx(x,
1.12) bar(x, 9, 2, 45).ZIndex = 4 bar(x, 9, 2, -45).ZIndex = 4 x.MouseEnter:Connect(function() tw(x, 0.15, {BackgroundColor3 = RED}) end) x.MouseLeave:Connect(function()
tw(x, 0.25, {BackgroundColor3 = col("\112\097\110\101\108")}) end) local deleting = false x.MouseButton1Click:Connect(function() if deleting then return
end deleting = true if feed then task.spawn(function() local good, msg = server("\068\101\108\101\116\101", {time = e.time, id = e.id, text = e.text, key
= e.key}) if good then notify("\082\101\112\111\114\116\032\100\101\108\101\116\101\100") shown = nil refresh() else notify(tostring(msg or "\084\104\101\032\115\101\114\118\101\114\032\099\111\117\108\100\032\110\111\116\032\100\101\108\101\116\101\032\116\104\097\116\032\114\101\112\111\114\116"))
deleting = false end end) else for i = #data.bugs, 1, -1 do if data.bugs[i] == e then table.remove(data.bugs, i) end end saveAll() notify("\082\101\112\111\114\116\032\100\101\108\101\116\101\100")
shown = nil render() end end) end if newest and n == 1 then local s = mk("\085\073\083\099\097\108\101", {Scale = 0.85}, card) tw(s, 0.45, {Scale = 1},
Enum.EasingStyle.Back) end end end local function httpReq(method, path, body) local req = (syn and syn.request) or request or http_request or (http and
http.request) if type(req) ~= "\102\117\110\099\116\105\111\110" then return nil end local ok, res = pcall(req, {Url = BUG_DB_URL .. (method == "\071\069\084"
and path or LVNET.sign(path)), Method = method, Headers = {["\067\111\110\116\101\110\116\045\084\121\112\101"] = "\097\112\112\108\105\099\097\116\105\111\110\047\106\115\111\110"},
Body = body and HttpService:JSONEncode(body) or nil}) if not ok or type(res) ~= "\116\097\098\108\101" then return nil end local code = res.StatusCode
or res.status_code or 0 if code < 200 or code >= 300 then return nil end return res.Body or res.body or "" end local function dbServer(cmd, arg) if cmd
== "\070\101\101\100" then local raw = httpReq("\071\069\084", "\047\108\118\098\117\103\115\046\106\115\111\110\063\111\114\100\101\114\066\121\061\037\050\050\037\050\052\107\101\121\037\050\050\038\108\105\109\105\116\084\111\076\097\115\116\061\054\048")
if not raw then return false, "\067\111\117\108\100\032\110\111\116\032\114\101\097\099\104\032\116\104\101\032\098\117\103\032\098\111\097\114\100" end
local ok, data = pcall(function() return HttpService:JSONDecode(raw) end) local out = {} if ok and type(data) == "\116\097\098\108\101" then for k, v in
pairs(data) do if type(v) == "\116\097\098\108\101" and type(v.text) == "\115\116\114\105\110\103" then v.key = k; out[#out + 1] = v end end end table.sort(out,
function(x, y) return (x.time or 0) > (y.time or 0) end) return true, out elseif cmd == "\080\111\115\116" then local raw = httpReq("\080\079\083\084",
"\047\108\118\098\117\103\115\046\106\115\111\110", {kind = arg.kind, text = arg.text, name = lp.Name, id = lp.UserId, owner = lp.Name:lower() == OWNER:lower(),
time = os.time()}) if raw then return true end return false, "\067\111\117\108\100\032\110\111\116\032\114\101\097\099\104\032\116\104\101\032\098\117\103\032\098\111\097\114\100"
elseif cmd == "\068\101\108\101\116\101" then if not arg.key then return false, "\077\105\115\115\105\110\103\032\114\101\112\111\114\116\032\105\100"
end if httpReq("\068\069\076\069\084\069", "\047\108\118\098\117\103\115\047" .. arg.key .. "\046\106\115\111\110") then return true end return false,
"\067\111\117\108\100\032\110\111\116\032\100\101\108\101\116\101\032\116\104\097\116\032\114\101\112\111\114\116" end return false end function server(cmd,
arg) if BUG_DB_URL ~= "" then return dbServer(cmd, arg) end local r = RepStorage:FindFirstChild("\076\086\066\117\103\115") if not r then return nil end
local ok, good, result = pcall(function() return r:InvokeServer(cmd, arg) end) if not ok then return false, "\067\111\117\108\100\032\110\111\116\032\114\101\097\099\104\032\116\104\101\032\115\101\114\118\101\114"
end return good, result end function refresh(newest) local good, result = server("\070\101\101\100") if good and type(result) == "\116\097\098\108\101"
then feed = result end render(newest) end Btn(left, "\083\101\110\100", true, UDim2.fromOffset(120, 38), UDim2.new(1, -140, 1, -54), function() local text
= input.Text:match("\094\037\115\042\040\046\045\041\037\115\042\036") if busy then return end if #text < 5 then notify("\087\114\105\116\101\032\097\032\098\105\116\032\109\111\114\101\032\102\105\114\115\116")
return end if os.clock() - lastSend < 30 and lastSend > 0 then notify("\087\097\105\116\032\097\032\109\111\109\101\110\116\032\098\101\102\111\114\101\032\115\101\110\100\105\110\103\032\097\110\111\116\104\101\114")
return end busy, lastSend = true, os.clock() local label = kinds[kind] task.spawn(function() local posted, why = server("\080\111\115\116", {kind = label,
text = text}) local sent = posted == true local req = (syn and syn.request) or request or http_request or (http and http.request) if BUG_WEBHOOK ~= ""
and type(req) == "\102\117\110\099\116\105\111\110" then local ok, res = pcall(req, {Url = BUG_WEBHOOK, Method = "\080\079\083\084", Headers = {["\067\111\110\116\101\110\116\045\084\121\112\101"]
= "\097\112\112\108\105\099\097\116\105\111\110\047\106\115\111\110"}, Body = HttpService:JSONEncode({allowed_mentions = {parse = {}}, content = "\042\042\076\045\086\032"
.. label .. "\042\042\032\102\114\111\109\032" .. lp.Name .. "\032\040" .. BUILD .. "\032\098\117\105\108\100\044\032" .. gameName .. ")\n" .. text})})
local code = ok and type(res) == "\116\097\098\108\101" and (res.StatusCode or res.status_code) or 0 sent = sent or (code >= 200 and code < 300) end table.insert(data.bugs,
1, {kind = label, text = text, sent = sent, time = os.time()}) data.bugs[31] = nil saveAll() input.Text = "" refresh(true) notify(posted and "\080\111\115\116\101\100\032\102\111\114\032\101\118\101\114\121\111\110\101"
or sent and "\082\101\112\111\114\116\032\115\101\110\116\046\032\084\104\097\110\107\032\121\111\117\033" or why or "\083\097\118\101\100\032\104\101\114\101\032\111\110\108\121")
busy = false end) end) render() page:GetPropertyChangedSignal("\086\105\115\105\098\108\101"):Connect(function() ISL.bugLoop = (ISL.bugLoop or 0) + 1 local
mine = ISL.bugLoop if not page.Visible then return end task.spawn(function() while mine == ISL.bugLoop and page.Visible and gui.Parent do if win.Visible
and cur == "\083\101\116\116\105\110\103\115" then refresh() end task.wait(5) end end) end) regSearch("\082\101\112\111\114\116\032\097\032\098\117\103",
"\084\101\108\108\032\116\104\101\032\111\119\110\101\114\032\119\104\097\116\032\105\115\032\103\111\105\110\103\032\119\114\111\110\103", "\083\101\116\116\105\110\103\115\032\062\032\066\117\103\115",
function() openTab("\066\117\103\115") end, left) end local infoT = TabPage("\073\110\102\111") do local sf = mk("\083\099\114\111\108\108\105\110\103\070\114\097\109\101",
{Size = UDim2.fromScale(1, 1), CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y, ScrollBarThickness = 3, ScrollBarImageTransparency
= 0.5}, infoT) list(sf, 0); pad(sf, 2, 2, 10, 12) local big = mk("\070\114\097\109\101", {Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y},
sf) th(big, "\112\097\110\101\108\050"); rc(big, 18); sk(big, 0.88); glassLite(big) list(big, 4); pad(big, 18, 14, 18, 18) SR.tab, SR.scroll = "\073\110\102\111",
sf local order = 0 local function line(txt, size, kind, height) order = order + 1 local l = T(big, txt, size, kind, {Size = UDim2.new(1, 0, 0, height)})
l.LayoutOrder = order return l end local function Topic(name) line(name:upper(), 12, "\115\117\098", order == 0 and 20 or 36) ISL.Y() return big end local
function Para(page, name, head, body) local h = line(head, 14, "\116\101\120\116", 22) order = order + 1 local b = mk("\084\101\120\116\076\097\098\101\108",
{Text = body, Font = FR, TextSize = 13, TextWrapped = true, TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Top, Size =
UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, LayoutOrder = order}, page) th(b, "\115\117\098") regSearch(head, body:sub(1, 90), "\083\101\116\116\105\110\103\115\032\062\032\073\110\102\111",
function() openTab("\073\110\102\111") end, h) end local p = Topic("\066\097\115\105\099\115", 1) Para(p, "\066\097\115\105\099\115", "\087\104\097\116\032\105\115\032\076\045\086\063",
"\089\111\117\114\032\105\110\045\103\097\109\101\032\099\111\110\116\114\111\108\032\112\097\110\101\108\058\032\113\117\105\099\107\032\097\099\116\105\111\110\115\044\032\097\032\076\105\098\114\097\114\121\032\111\102\032\116\111\111\108\115\044\032\108\105\118\101\032\115\116\097\116\115\044\032\097\099\104\105\101\118\101\109\101\110\116\115\032\097\110\100\032\121\111\117\114\032\111\119\110\032\108\111\111\107\046")
Para(p, "\066\097\115\105\099\115", "\083\104\111\119\032\097\110\100\032\104\105\100\101", "\080\114\101\115\115\032\070\050\032\040\070\110\032\043\032\050\041\032\111\114\032\082\105\103\104\116\083\104\105\102\116\032\116\111\032\115\104\111\119\032\111\114\032\104\105\100\101\032\076\045\086\046\032\084\104\101\032\088\032\098\117\116\116\111\110\032\104\105\100\101\115\032\105\116\046")
Para(p, "\066\097\115\105\099\115", "\077\105\110\105\032\098\097\114", "\080\114\101\115\115\032\116\104\101\032\045\032\098\117\116\116\111\110\032\116\111\032\115\104\114\105\110\107\032\076\045\086\032\105\110\116\111\032\097\032\098\097\114\032\097\116\032\116\104\101\032\116\111\112\046\032\072\111\118\101\114\032\105\116\032\116\111\032\115\101\101\032\067\080\085\032\097\110\100\032\071\080\085\044\032\099\108\105\099\107\032\105\116\032\116\111\032\098\114\105\110\103\032\116\104\101\032\119\105\110\100\111\119\032\098\097\099\107\046")
Para(p, "\066\097\115\105\099\115", "\077\111\118\101\032\097\110\100\032\114\101\115\105\122\101", "\068\114\097\103\032\116\104\101\032\116\111\112\032\098\097\114\032\116\111\032\109\111\118\101\032\116\104\101\032\119\105\110\100\111\119\046\032\068\114\097\103\032\116\104\101\032\098\111\116\116\111\109\045\114\105\103\104\116\032\099\111\114\110\101\114\032\116\111\032\114\101\115\105\122\101\032\105\116\044\032\111\114\032\117\115\101\032\116\104\101\032\115\113\117\097\114\101\032\098\117\116\116\111\110\032\116\111\032\109\097\107\101\032\105\116\032\098\105\103\103\101\114\046")
p = Topic("\084\111\111\108\115", 2) Para(p, "\084\111\111\108\115", "\081\117\105\099\107\032\097\099\116\105\111\110\115", "\079\110\032\072\111\109\101\058\032\072\101\097\108\032\109\101\044\032\083\112\101\101\100\032\098\111\111\115\116\032\040\116\121\112\101\032\097\032\110\117\109\098\101\114\032\102\105\114\115\116\041\044\032\071\111\032\116\111\032\115\112\097\119\110\044\032\084\111\117\114\110\097\109\101\110\116\044\032\083\101\114\118\101\114\032\105\110\102\111\032\097\110\100\032\087\097\114\110\032\116\097\114\103\101\116\046")
Para(p, "\084\111\111\108\115", "\080\108\097\121\101\114\032\116\111\111\108\115", "\073\110\032\116\104\101\032\076\105\098\114\097\114\121\044\032\112\105\099\107\032\097\032\112\108\097\121\101\114\044\032\116\104\101\110\032\103\111\032\116\111\032\116\104\101\109\044\032\098\114\105\110\103\032\116\104\101\109\032\116\111\032\121\111\117\032\111\114\032\117\115\101\032\116\104\101\032\084\080\032\116\111\111\108\046")
Para(p, "\084\111\111\108\115", "\065\100\109\105\110\115\032\098\111\120", "\083\101\110\100\032\097\032\109\101\115\115\097\103\101\032\116\104\097\116\032\112\111\112\115\032\117\112\032\097\116\032\116\104\101\032\116\111\112\032\111\102\032\116\104\101\032\115\099\114\101\101\110\046\032\084\104\101\032\111\119\110\101\114\032\097\108\115\111\032\103\101\116\115\032\116\104\101\032\066\108\097\099\107\108\105\115\116\032\116\097\098\046\032\082\101\097\099\104\105\110\103\032\111\116\104\101\114\032\112\108\097\121\101\114\115\032\110\101\101\100\115\032\116\104\101\032\111\110\108\105\110\101\032\098\111\097\114\100\032\108\105\110\107\032\116\111\032\098\101\032\115\101\116\032\117\112\046")
Para(p, "\084\111\111\108\115", "\076\111\099\107\101\100\032\098\117\116\116\111\110\115", "\076\079\067\075\069\068\032\109\101\097\110\115\032\111\110\108\121\032\116\104\101\032\111\119\110\101\114\032\097\110\100\032\099\111\045\111\119\110\101\114\032\099\097\110\032\117\115\101\032\105\116\046\032\084\104\101\032\115\101\114\118\101\114\032\099\104\101\099\107\115\032\101\118\101\114\121\032\097\100\109\105\110\032\097\099\116\105\111\110\046")
p = Topic("\083\101\116\116\105\110\103\115", 3) Para(p, "\083\101\116\116\105\110\103\115", "\065\099\116\105\118\105\116\121", "\083\101\115\115\105\111\110\032\116\105\109\101\044\032\097\099\116\105\111\110\115\032\117\115\101\100\044\032\112\108\097\121\101\114\115\032\104\101\114\101\032\097\110\100\032\097\032\112\108\097\121\116\105\109\101\032\099\104\097\114\116\032\098\121\032\100\097\121\044\032\119\101\101\107\044\032\109\111\110\116\104\032\111\114\032\116\111\116\097\108\046")
Para(p, "\083\101\116\116\105\110\103\115", "\065\099\104\105\101\118\101\109\101\110\116\115", "\071\111\097\108\115\032\116\111\032\117\110\108\111\099\107\044\032\119\105\116\104\032\112\114\111\103\114\101\115\115\032\098\097\114\115\046\032\083\097\118\101\100\032\111\110\032\116\104\105\115\032\100\101\118\105\099\101\046")
Para(p, "\083\101\116\116\105\110\103\115", "\080\101\114\102\111\114\109\097\110\099\101", "\076\105\118\101\032\070\080\083\044\032\112\105\110\103\044\032\067\080\085\032\097\110\100\032\071\080\085\046\032\067\104\111\111\115\101\032\104\111\119\032\102\097\110\099\121\032\076\045\086\032\108\111\111\107\115\032\097\110\100\032\115\101\116\032\082\111\098\108\111\120\032\103\114\097\112\104\105\099\115\032\116\111\032\076\111\119\044\032\077\101\100\105\117\109\032\111\114\032\077\097\120\046")
Para(p, "\083\101\116\116\105\110\103\115", "\065\112\112\101\097\114\097\110\099\101", "\065\099\099\101\110\116\032\099\111\108\111\117\114\044\032\100\097\114\107\032\111\114\032\108\105\103\104\116\044\032\103\108\097\115\115\032\108\101\118\101\108\044\032\114\111\117\110\100\110\101\115\115\044\032\097\110\105\109\097\116\105\111\110\032\115\112\101\101\100\032\097\110\100\032\119\104\097\116\032\105\115\032\115\104\111\119\110\046")
Para(p, "\083\101\116\116\105\110\103\115", "\083\121\115\116\101\109", "\083\101\114\118\101\114\032\097\110\100\032\115\099\114\105\112\116\032\105\110\102\111\044\032\114\101\115\101\116\032\116\104\101\032\108\111\111\107\044\032\111\114\032\104\105\100\101\032\116\104\101\032\109\101\110\117\046")
p = Topic("\084\114\105\099\107\115", 4) Para(p, "\084\114\105\099\107\115", "\083\101\097\114\099\104\032\101\118\101\114\121\116\104\105\110\103", "\080\114\101\115\115\032\116\104\101\032\109\097\103\110\105\102\105\101\114\032\097\110\100\032\116\121\112\101\032\097\110\121\116\104\105\110\103\046\032\067\108\105\099\107\032\097\032\114\101\115\117\108\116\032\097\110\100\032\076\045\086\032\116\097\107\101\115\032\121\111\117\032\116\104\101\114\101\046")
Para(p, "\084\114\105\099\107\115", "\080\114\111\102\105\108\101\032\115\111\117\110\100", "\067\108\105\099\107\032\121\111\117\114\032\112\105\099\116\117\114\101\032\097\116\032\116\104\101\032\116\111\112\032\114\105\103\104\116\044\032\112\097\115\116\101\032\097\032\082\111\098\108\111\120\032\115\111\117\110\100\032\073\068\032\097\110\100\032\112\114\101\115\115\032\083\097\118\101\046\032\084\104\101\110\032\099\108\105\099\107\032\121\111\117\114\032\097\118\097\116\097\114\032\111\110\032\072\111\109\101\032\116\111\032\112\108\097\121\032\105\116\046")
Para(p, "\084\114\105\099\107\115", "\084\101\097\109\032\112\097\110\101\108", "\067\108\105\099\107\032\116\104\101\032\065\100\109\105\110\115\032\112\105\108\108\032\097\116\032\116\104\101\032\116\111\112\032\116\111\032\115\101\101\032\119\104\111\032\105\115\032\111\110\108\105\110\101\046")
p = Topic("\065\098\111\117\116", 5) Para(p, "\065\098\111\117\116", "\084\104\101\032\111\119\110\101\114", "\076\045\086\032\119\097\115\032\100\101\115\105\103\110\101\100\044\032\115\099\114\105\112\116\101\100\032\097\110\100\032\116\101\115\116\101\100\032\098\121\032"
.. OWNER .. "\046\032" .. COOWNER .. "\032\105\115\032\116\104\101\032\099\111\045\111\119\110\101\114\032\097\110\100\032\104\101\108\112\115\032\114\117\110\032\116\104\101\032\097\100\109\105\110\032\115\105\100\101\046")
order = order + 1; adminRow(p, ADM[1], 2, 60).LayoutOrder = order order = order + 1; adminRow(p, ADM[2], 2, 60).LayoutOrder = order Para(p, "\065\098\111\117\116",
"\084\104\101\032\115\099\114\105\112\116", "\079\110\101\032\076\117\097\117\032\076\111\099\097\108\083\099\114\105\112\116\046\032\084\104\101\032\105\110\116\101\114\102\097\099\101\032\105\115\032\098\117\105\108\116\032\102\114\111\109\032\099\111\100\101\044\032\097\110\100\032\121\111\117\114\032\115\101\116\116\105\110\103\115\032\097\110\100\032\112\108\097\121\116\105\109\101\032\097\114\101\032\115\097\118\101\100\032\119\104\101\110\032\121\111\117\114\032\101\120\101\099\117\116\111\114\032\097\108\108\111\119\115\032\105\116\046")
Para(p, "\065\098\111\117\116", "\086\101\114\115\105\111\110", "\076\045\086\032\076\097\117\110\099\104\101\114\032\118\053\046\049\051\050") end SR.tab,
SR.scroll = nil, nil end applyUIQ = function(i) S.uiq = i if i < 2 then S.live = false end live.Visible = S.live glow.Visible = i == 3 notify("\085\073\032\113\117\097\108\105\116\121\058\032"
.. ({"\076\111\119", "\077\101\100\105\117\109", "\077\097\120"})[i]) end local gfx = {orig = setmetatable({}, {__mode = "\107"}), mine = {}, parts = false}
applyGraphics = function(i, silent) S.gq = i pcall(function() local lv = {Enum.QualityLevel.Level01, Enum.QualityLevel.Level10, Enum.QualityLevel.Level21}
getRbxSettings().Rendering.QualityLevel = lv[i] end) pcall(function() if not gfx.base then gfx.base = {shadows = Lighting.GlobalShadows, spec = Lighting.EnvironmentSpecularScale,
diff = Lighting.EnvironmentDiffuseScale} end local b = gfx.base if i == 1 then Lighting.GlobalShadows = false Lighting.EnvironmentSpecularScale = 0 Lighting.EnvironmentDiffuseScale
= 0.4 elseif i == 2 then Lighting.GlobalShadows = b.shadows Lighting.EnvironmentSpecularScale = b.spec Lighting.EnvironmentDiffuseScale = b.diff else Lighting.GlobalShadows
= true Lighting.EnvironmentSpecularScale = 1 Lighting.EnvironmentDiffuseScale = 1 end end) pcall(function() if type(sethiddenproperty) ~= "\102\117\110\099\116\105\111\110"
or type(gethiddenproperty) ~= "\102\117\110\099\116\105\111\110" then return end if not gfx.tech then gfx.tech = gethiddenproperty(Lighting, "\084\101\099\104\110\111\108\111\103\121")
end local t = {Enum.Technology.Compatibility, gfx.tech, Enum.Technology.Future} sethiddenproperty(Lighting, "\084\101\099\104\110\111\108\111\103\121",
t[i]) end) pcall(function() for _, o in ipairs(Lighting:GetChildren()) do if o:IsA("\080\111\115\116\069\102\102\101\099\116") and not gfx.mine[o] then
if gfx.orig[o] == nil then gfx.orig[o] = o.Enabled end o.Enabled = (i ~= 1) and gfx.orig[o] end end local want = { {"\066\108\111\111\109\069\102\102\101\099\116",
"\076\086\095\066\108\111\111\109", {Intensity = 0.35, Size = 24, Threshold = 0.9}}, {"\083\117\110\082\097\121\115\069\102\102\101\099\116", "\076\086\095\083\117\110\082\097\121\115",
{Intensity = 0.08, Spread = 0.6}}, {"\067\111\108\111\114\067\111\114\114\101\099\116\105\111\110\069\102\102\101\099\116", "\076\086\095\067\111\108\111\114",
{Contrast = 0.08, Saturation = 0.12}}, } for _, w in ipairs(want) do local o = Lighting:FindFirstChild(w[2]) if i == 3 and not o and not Lighting:FindFirstChildOfClass(w[1])
then o = Instance.new(w[1]) o.Name = w[2] for k, v in pairs(w[3]) do o[k] = v end o.Parent = Lighting gfx.mine[o] = true end if o then o.Enabled = (i ==
3) end end end) pcall(function() local tr = workspace.Terrain gfx.terr = gfx.terr or {} local g = gfx.terr local function set(prop, low, hi) pcall(function()
if g[prop] == nil then g[prop] = tr[prop] end if i == 1 then tr[prop] = low elseif i == 3 and hi ~= nil then tr[prop] = hi else tr[prop] = g[prop] end
end) end set("\068\101\099\111\114\097\116\105\111\110", false, true) set("\087\097\116\101\114\087\097\118\101\083\105\122\101", 0, nil) set("\087\097\116\101\114\082\101\102\108\101\099\116\097\110\099\101",
0, nil) end) if i == 1 or gfx.parts then task.spawn(function() pcall(function() gfx.parts = true for n, o in ipairs(workspace:GetDescendants()) do if o:IsA("\080\097\114\116\105\099\108\101\069\109\105\116\116\101\114")
or o:IsA("\084\114\097\105\108") or o:IsA("\066\101\097\109") or o:IsA("\083\109\111\107\101") or o:IsA("\070\105\114\101") or o:IsA("\083\112\097\114\107\108\101\115")
then if gfx.orig[o] == nil then gfx.orig[o] = o.Enabled end o.Enabled = (i ~= 1) and gfx.orig[o] end if n % 1500 == 0 then task.wait() end end end) end)
end if not silent then notify("\071\114\097\112\104\105\099\115\058\032" .. ({"\076\111\119\032\040\118\101\114\121\032\108\111\119\041", "\077\101\100\105\117\109\032\040\098\097\108\097\110\099\101\100\041",
"\077\097\120\032\040\098\101\115\116\032\113\117\097\108\105\116\121\041"})[i]) end end go = function(name) if cur == name then return end local from
= cur cur = name local idx = 1 for i, n in ipairs(order) do if n == name then idx = i end end slideHl(idx) navColors() local way = (table.find(order, from)
or 0) < idx and 1 or -1 if from then fadeFrame(pages[from], area, false, 0.18, UDim2.new(), UDim2.fromOffset(-44 * way, 0)) end local p = pages[name] fadeFrame(p,
area, true, 0.38, UDim2.fromOffset(70 * way, 0), UDim2.new()) if name == "\072\111\109\101" then hero.Position = UDim2.new(0, 6, 0.1, 0) tw(hero, 0.7,
{Position = UDim2.new(0, 30, 0.1, 0)}, Enum.EasingStyle.Back) for i, sc in ipairs(cardScales) do sc.Scale = 0.9 task.delay((0.04 + 0.035 * i) / S.speed,
function() tw(sc, 0.65, {Scale = 1}, Enum.EasingStyle.Back) end) end elseif name == "\076\105\098\114\097\114\121" then for i, e in ipairs(tiles) do local
sc = e[1]:FindFirstChildOfClass("\085\073\083\099\097\108\101") if sc then sc.Scale = 0.92 task.delay((0.02 + 0.02 * i) / S.speed, function() tw(sc, 0.5,
{Scale = 1}, Enum.EasingStyle.Back) end) end end end if name == "\083\101\116\116\105\110\103\115" then refreshActivity() end end ISL.Y() local function
fire(action, arg) local r = RepStorage:FindFirstChild("\065\100\109\105\110\065\099\116\105\111\110") if not r then notify("\084\104\097\116\032\098\117\116\116\111\110\032\111\110\108\121\032\119\111\114\107\115\032\105\110\032\121\111\117\114\032\111\119\110\032\103\097\109\101")
return end r:FireServer(action, arg) end run = function(key, page, targetName) bump(page or "\076\105\098\114\097\114\121") used = used + 1 data.stats.used
= (data.stats.used or 0) + 1 if key == "\072\101\097\108" or key == "\072\101\097\108\065\108\108" or key == "\083\112\101\101\100" or key == "\071\111\116\111"
or key == "\066\114\105\110\103" or key == "\084\080\084\111" then local arg = targetName if key == "\083\112\101\101\100" then arg = tonumber(SR.speedBox
and SR.speedBox.Text) if not arg then notify("\084\121\112\101\032\097\032\110\117\109\098\101\114\032\105\110\032\116\104\101\032\083\112\101\101\100\032\098\111\120")
return end elseif (key == "\071\111\116\111" or key == "\066\114\105\110\103") and not arg then notify("\080\105\099\107\032\097\032\116\097\114\103\101\116\032\112\108\097\121\101\114\032\102\105\114\115\116")
return end local r = RepStorage:FindFirstChild("\076\086\067\111\109\109\097\110\100") if not r then notify("\065\100\100\032\076\086\067\111\109\109\097\110\100\115\095\115\101\114\118\101\114\032\116\111\032\083\101\114\118\101\114\083\099\114\105\112\116\083\101\114\118\105\099\101\032\102\105\114\115\116")
return end task.spawn(function() local sent, _, msg = pcall(function() return r:InvokeServer(key, arg) end) if not sent then notify("\067\111\117\108\100\032\110\111\116\032\114\101\097\099\104\032\116\104\101\032\115\101\114\118\101\114")
elseif msg then notify(msg) end end) elseif key == "\083\112\097\119\110" or key == "\082\101\115\101\116" or key == "\084\111\117\114\110\097\109\101\110\116"
then fire(key) elseif key == "\073\110\102\111" then notify(("\037\100\032\112\108\097\121\101\114\115\032\032\045\032\032\037\100\032\109\115\032\032\045\032\032\037\100\032\102\112\115"):format(#Players:GetPlayers(),
ping, fps)) elseif key == "\082\101\106\111\105\110" then notify("\082\101\106\111\105\110\105\110\103\046\046\046") task.delay(0.7, function() pcall(function()
TeleportService:Teleport(game.PlaceId, lp) end) end) end end task.spawn(function() local r = RepStorage:WaitForChild("\065\100\109\105\110\065\099\116\105\111\110",
15) if r then r.OnClientEvent:Connect(function(ok, msg) notify(tostring(msg)) end) end end) local island, iStat ISL.Y() do local ISTYLES = ISL.styles local
NK = NumberSequenceKeypoint.new ISL.Y() local function curStyle() return ISTYLES[S.islStyle] or ISTYLES[1] end island = mk("\084\101\120\116\066\117\116\116\111\110",
{AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, -170), Size = UDim2.fromOffset(196, 40), Text = "", BackgroundTransparency = 0, BackgroundColor3
= Color3.fromRGB(0, 0, 0), ZIndex = 300, Visible = false, ClipsDescendants = true}, gui) local isCorner = corner(island, 22) local islandSc = Instance.new("\085\073\083\099\097\108\101")
islandSc.Scale = K islandSc.Parent = island local isl = Instance.new("\085\073\083\116\114\111\107\101") isl.Thickness = 1.5 isl.Color = Color3.new(1,
1, 1) isl.Transparency = 0.45 isl.ApplyStrokeMode = Enum.ApplyStrokeMode.Border isl.Parent = island local islG = Instance.new("\085\073\071\114\097\100\105\101\110\116")
islG.Rotation = 60 islG.Transparency = NumberSequence.new({NK(0, 0.15), NK(0.5, 0.7), NK(1, 0.3)}) islG.Parent = isl local iSheen = mk("\070\114\097\109\101",
{Size = UDim2.fromScale(1, 1), BackgroundTransparency = 0.5, BackgroundColor3 = Color3.new(1, 1, 1), ZIndex = 300}, island) local sheenCorner = corner(iSheen,
22) local sheenG = Instance.new("\085\073\071\114\097\100\105\101\110\116") sheenG.Rotation = 90 sheenG.Transparency = NumberSequence.new({NK(0, 0.78),
NK(0.5, 0.94), NK(1, 0.99)}) sheenG.Parent = iSheen local WHITE, GREYT = Color3.new(1, 1, 1), Color3.fromRGB(190, 190, 198) local iDot = mk("\070\114\097\109\101",
{Position = UDim2.fromOffset(16, 15), Size = UDim2.fromOffset(10, 10), BackgroundTransparency = 0, BackgroundColor3 = GREEN, ZIndex = 301}, island) pill(iDot)
local iTitle = mk("\084\101\120\116\076\097\098\101\108", {Text = "\076\045\086", Font = FB, TextSize = 14, TextColor3 = WHITE, TextXAlignment = Enum.TextXAlignment.Left,
TextTruncate = Enum.TextTruncate.AtEnd, Position = UDim2.fromOffset(36, 0), Size = UDim2.fromOffset(60, 40), ZIndex = 301}, island) iStat = mk("\084\101\120\116\076\097\098\101\108",
{Text = "", Font = FM, TextSize = 12, TextColor3 = GREYT, TextXAlignment = Enum.TextXAlignment.Right, AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1,
-16, 0, 0), Size = UDim2.fromOffset(110, 40), ZIndex = 301}, island) local iBig = mk("\084\101\120\116\076\097\098\101\108", {Text = "", Font = FB, TextSize
= 22, TextColor3 = WHITE, Visible = false, ZIndex = 301}, island) local iSub = mk("\084\101\120\116\076\097\098\101\108", {Text = "\070\080\083", Font
= FM, TextSize = 11, TextColor3 = GREYT, Visible = false, ZIndex = 301}, island) local iChips = {} for i, nm in ipairs({"\070\080\083", "\080\073\078\071",
"\067\080\085"}) do local f = mk("\070\114\097\109\101", {BackgroundTransparency = 0.9, BackgroundColor3 = WHITE, Visible = false, ZIndex = 301}, island)
corner(f, 12) local n = mk("\084\101\120\116\076\097\098\101\108", {Text = nm, Font = FM, TextSize = 10, TextColor3 = GREYT, Position = UDim2.fromOffset(0,
7), Size = UDim2.new(1, 0, 0, 12), ZIndex = 302}, f) local v = mk("\084\101\120\116\076\097\098\101\108", {Text = "\045", Font = FB, TextSize = 15, TextColor3
= WHITE, Position = UDim2.fromOffset(0, 22), Size = UDim2.new(1, 0, 0, 18), ZIndex = 302}, f) iChips[i] = {f = f, n = n, v = v} end local iExtra = mk("\084\101\120\116\076\097\098\101\108",
{Text = "", Font = FM, TextSize = 13, TextColor3 = WHITE, TextXAlignment = Enum.TextXAlignment.Left, Position = UDim2.fromOffset(18, 40), Size = UDim2.new(1,
-36, 0, 24), ZIndex = 301, TextTruncate = Enum.TextTruncate.AtEnd}, island) local baseSize local FX = {bg = Instance.new("\085\073\071\114\097\100\105\101\110\116"),
sheenG = sheenG} FX.bg.Rotation = 20 FX.bg.Parent = island FX.ring = mk("\070\114\097\109\101", {AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5,
0.5), Size = UDim2.fromOffset(10, 10), BackgroundTransparency = 1, BackgroundColor3 = GREEN, ZIndex = 301}, iDot) pill(FX.ring) FX.sweep = function() if
not S.anim or autoLite then return end sheenG.Offset = Vector2.new(0, -1) tw(sheenG, 1.1, {Offset = Vector2.new(0, 0)}, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
end FX.enter = function() if not S.anim then return end local st = curStyle() island.Size = UDim2.fromOffset(math.max(math.min(st.w, st.h), st.w * 0.72),
st.h) tw(island, 0.6, {Size = baseSize()}) for _, l in ipairs({iTitle, iStat, iBig, iSub}) do l.TextTransparency = 1 tw(l, 0.55, {TextTransparency = 0},
Enum.EasingStyle.Sine) end FX.sweep() end RunService.Heartbeat:Connect(function() if not island.Visible then return end if not S.anim or autoLite then
FX.ring.BackgroundTransparency = 1 return end local t = os.clock() islG.Rotation = (t * 45) % 360 local p = 0.5 - 0.5 * math.cos(t * 2.4) FX.ring.Size
= UDim2.fromOffset(13 + 7 * p, 13 + 7 * p) FX.ring.BackgroundTransparency = 0.72 + 0.2 * p end) local islandMsgId = 0 local expanded = false ISL.Y() function
baseSize() local st = curStyle(); return UDim2.fromOffset(st.w, st.h) end ISL.Y() local function expSize() local st = curStyle(); return UDim2.fromOffset(st.ew,
st.h + 30) end ISL.Y() local function layout(exp) local st = curStyle() local m, h = st.mode, st.h local w = exp and st.ew or st.w local pillish = (m ==
"\112\105\108\108") or (m == "\100\111\116" and exp) local showStat = (m == "\112\105\108\108" and st.stats) or (m == "\100\111\116" and exp) or (m ==
"\116\105\108\101" and exp) or m == "\116\097\108\108" iDot.Visible = m == "\112\105\108\108" or m == "\100\111\116" or m == "\099\097\114\100" iTitle.Visible
= pillish or m == "\116\105\108\101" or m == "\116\097\108\108" or m == "\099\097\114\100" iBig.Visible = m == "\116\105\108\101" or m == "\116\097\108\108"
iSub.Visible = iBig.Visible iStat.Visible = showStat for _, c in ipairs(iChips) do c.f.Visible = m == "\099\097\114\100" end iExtra.Position = UDim2.fromOffset(18,
h) iExtra.TextXAlignment = pillish and Enum.TextXAlignment.Left or Enum.TextXAlignment.Center if pillish then iDot.Position = UDim2.fromOffset(16, (h -
10) / 2) iTitle.TextSize = 14 iTitle.TextXAlignment = Enum.TextXAlignment.Left iTitle.Position = UDim2.fromOffset(36, 0) iTitle.Size = UDim2.fromOffset(math.max(30,
w - 42 - (showStat and 112 or 12)), h) iStat.AnchorPoint = Vector2.new(1, 0) iStat.Position = UDim2.new(1, -16, 0, 0) iStat.Size = UDim2.fromOffset(110,
h) iStat.TextXAlignment = Enum.TextXAlignment.Right iStat.TextSize = 12 elseif m == "\100\111\116" then iDot.Position = UDim2.fromOffset((w - 10) / 2,
(h - 10) / 2) elseif m == "\116\105\108\101" then iTitle.TextSize = 12 iTitle.TextXAlignment = Enum.TextXAlignment.Center iTitle.Position = UDim2.fromOffset(0,
9) iTitle.Size = UDim2.fromOffset(st.w, 16) iBig.TextSize = 24 iBig.Position = UDim2.fromOffset(0, 26) iBig.Size = UDim2.fromOffset(st.w, 28) iSub.TextSize
= 11 iSub.Position = UDim2.fromOffset(0, 55) iSub.Size = UDim2.fromOffset(st.w, 14) iStat.AnchorPoint = Vector2.new(1, 0) iStat.Position = UDim2.new(1,
-18, 0, 0) iStat.Size = UDim2.fromOffset(math.max(w - st.w - 30, 20), h) iStat.TextXAlignment = Enum.TextXAlignment.Right iStat.TextSize = 13 elseif m
== "\099\097\114\100" then iDot.Position = UDim2.fromOffset(w - 26, 18) iTitle.TextSize = 15 iTitle.TextXAlignment = Enum.TextXAlignment.Left iTitle.Position
= UDim2.fromOffset(16, 11) iTitle.Size = UDim2.fromOffset(160, 22) local cw = (w - 32 - 16) / 3 for i, c in ipairs(iChips) do c.f.Position = UDim2.fromOffset(16
+ (i - 1) * (cw + 8), 44) c.f.Size = UDim2.fromOffset(cw, 46) end elseif m == "\116\097\108\108" then iTitle.TextSize = 11 iTitle.TextXAlignment = Enum.TextXAlignment.Center
iTitle.Position = UDim2.fromOffset(0, 9) iTitle.Size = UDim2.fromOffset(w, 14) iBig.TextSize = 19 iBig.Position = UDim2.fromOffset(0, 27) iBig.Size = UDim2.fromOffset(w,
24) iSub.TextSize = 10 iSub.Position = UDim2.fromOffset(0, 52) iSub.Size = UDim2.fromOffset(w, 12) iStat.AnchorPoint = Vector2.new(0, 0) iStat.Position
= UDim2.fromOffset(0, 68) iStat.Size = UDim2.fromOffset(w, 14) iStat.TextXAlignment = Enum.TextXAlignment.Center iStat.TextSize = 11 end end ISL.Y() local
function islandSet(exp, msg) expanded = exp iExtra.Text = msg or ("\067\080\085\032\037\046\049\102\032\109\115\032\032\045\032\032\071\080\085\032\037\046\049\102\032\109\115\032\032\045\032\032\116\097\112\032\116\111\032\111\112\101\110"):format(cpuMs,
gpuMs) layout(exp) if exp then iExtra.TextTransparency = 1 iExtra.Position = UDim2.fromOffset(18, curStyle().h + 7) tw(iExtra, 0.5, {TextTransparency =
0, Position = UDim2.fromOffset(18, curStyle().h)}) else tw(iExtra, 0.2, {TextTransparency = 1}, Enum.EasingStyle.Sine) end tw(island, 0.45, {Size = exp
and expSize() or baseSize()}) end ISL.stats = function() local m = curStyle().mode local pv = ping .. "\032\109\115" iBig.Text = tostring(fps) iChips[1].v.Text
= tostring(fps) iChips[2].v.Text = pv iChips[3].v.Text = ("\037\046\049\102\032\109\115"):format(cpuMs) if m == "\116\097\108\108" or m == "\116\105\108\101"
then iStat.Text = pv else iStat.Text = ("\037\100\032\102\112\115\032\032\045\032\032\037\100\032\109\115"):format(fps, ping) end local hc = GREEN if fps
< 25 or ping > 250 then hc = Color3.fromRGB(255, 92, 108) elseif fps < 45 or ping > 120 then hc = Color3.fromRGB(255, 190, 70) end iDot.BackgroundColor3
= hc FX.ring.BackgroundColor3 = hc end ISL.apply = function(keepSize) local st = curStyle() local glassMode = S.islCol == 2 local light = S.mode == "\108\105\103\104\116"
local base = col("\098\103"):Lerp(light and Color3.fromRGB(150, 162, 192) or Color3.new(0, 0, 0), light and 0.1 or 0.28) local c1, c2 = base:Lerp(WHITE,
light and 0.25 or 0.08), base local bt, tc, subc = WT[S.glass], col("\116\101\120\116"), col("\115\117\098") local r1, r2 = col("\115\116\114\111\107\101"),
col("\115\116\114\111\107\101") if glassMode then bt = math.min(0.6, bt + 0.18) elseif S.islCol == 3 then local a = ACC[S.accent][2] or Color3.fromRGB(240,
240, 244) c1, c2, bt, tc = a:Lerp(WHITE, 0.25), a, 0, Color3.fromRGB(10, 10, 12) subc, r1, r2 = tc:Lerp(a, 0.35), WHITE, a end island.BackgroundColor3
= WHITE island.BackgroundTransparency = bt FX.bg.Color = ColorSequence.new(c1:Lerp(c2, 0.5)) islG.Color = ColorSequence.new({ColorSequenceKeypoint.new(0,
r1), ColorSequenceKeypoint.new(0.5, r2), ColorSequenceKeypoint.new(1, r1)}) isCorner.CornerRadius = UDim.new(0, st.r) sheenCorner.CornerRadius = UDim.new(0,
st.r) iSheen.BackgroundTransparency = 1 isl.Color = WHITE isl.Transparency = 0.1 local sub = subc iTitle.TextColor3 = tc iExtra.TextColor3 = tc iBig.TextColor3
= tc iStat.TextColor3 = sub iSub.TextColor3 = sub for _, c in ipairs(iChips) do c.f.BackgroundColor3 = tc c.n.TextColor3 = sub c.v.TextColor3 = tc end
if not keepSize then island.Size = expanded and expSize() or baseSize() end layout(expanded) ISL.stats() end table.insert(refreshers, function() ISL.apply(true)
end) ISL.apply() ISL.preview = function() if minimized then return end islandMsgId = islandMsgId + 1 local id = islandMsgId island.Visible = true expanded
= false layout(false) island.Size = baseSize() island.Position = UDim2.new(0.5, 0, 0, -170) tw(island, 0.6, {Position = UDim2.new(0.5, 0, 0, 14)}) FX.enter()
task.delay(0.8 / S.speed, function() if islandMsgId == id and not minimized then islandSet(true, "\080\114\101\118\105\101\119\032\045\032\116\104\105\115\032\105\115\032\121\111\117\114\032\109\105\110\105\032\098\097\114")
end end) task.delay(3.2 / math.max(S.speed, 0.5), function() if islandMsgId ~= id or minimized then return end islandSet(false) tw(island, 0.4, {Position
= UDim2.new(0.5, 0, 0, -170)}) task.delay(0.45, function() if islandMsgId == id and not minimized then island.Visible = false end end) end) end islandMsg
= function(msg) islandMsgId = islandMsgId + 1 local id = islandMsgId islandSet(true, msg) task.delay(2.6, function() if islandMsgId == id and minimized
then islandSet(false) end end) end island.MouseEnter:Connect(function() islandMsgId = islandMsgId + 1; islandSet(true); FX.sweep(); tw(isl, 0.35, {Thickness
= 2}) end) island.MouseLeave:Connect(function() islandMsgId = islandMsgId + 1; islandSet(false); tw(isl, 0.3, {Thickness = 1.5}); tw(islandSc, 0.3, {Scale
= K}) end) island.MouseButton1Down:Connect(function() tw(islandSc, 0.12, {Scale = 0.97 * K}) end) island.MouseButton1Up:Connect(function() tw(islandSc,
0.3, {Scale = K}) end) island.MouseButton1Click:Connect(function() setMin(false) end) setMin = function(v) if v then minimized = true achSet("\109\105\110\105",
1) islandMsgId = islandMsgId + 1 winFade(false) tw(ws, 0.45, {Scale = 0.7 * K}, Enum.EasingStyle.Quint, Enum.EasingDirection.In) expanded = false island.Visible
= true layout(false) island.Size = baseSize() island.Position = UDim2.new(0.5, 0, 0, -170) if S.anim and ISL.collide then ISL.collide() else tw(island,
0.6, {Position = UDim2.new(0.5, 0, 0, 14)}) end FX.enter() else minimized = false islandSet(false) tw(island, 0.35, {Position = UDim2.new(0.5, 0, 0, -170)})
task.delay(0.35 / S.speed, function() if not minimized then island.Visible = false end end) setOpen(true) end end end ;(function() local CMDS, DESC = {},
{} for name, desc in ([[fly=Fly around;unfly=Stop flying;flyspeed=Set fly speed;faster=Fly faster;slower=Fly slower;noclip=Walk through walls;clip=Collide again;swim=Swim in the air;unswim=Stop swimming;
			speed=Set walk speed;jumppower=Set jump power;infjump=Jump mid-air;gravity=Set gravity;goto=Go to a player;bring=Bring a player;loopgoto=Keep following;
			unloopgoto=Stop following;tppos=Go to coordinates;offset=Move by an amount;thru=Step through a wall;tptool=Click to teleport;tpwalk=Teleport walk;
			untpwalk=Stop teleport walk;walkto=Walk to a player;esp=See players;noesp=Player ESP off;chams=Coloured bodies;nochams=Turn chams off;xray=See-through map;
			unxray=Solid map again;locate=Highlight a player;unlocate=Remove highlight;fov=Field of view;maxzoom=Furthest zoom;minzoom=Closest zoom;fixcam=Reset camera;
			view=Spectate a player;unview=Stop spectating;freecam=Free camera;unfreecam=Lock camera again;sit=Sit down;lay=Lie flat;stun=Go limp;unstun=Get back up;
			invisible=Hide character;visible=Show character;reset=Respawn;refresh=Respawn in place;age=Account age;userid=Show user ID;inspect=View avatar;
			freeze=Freeze a player;thaw=Unfreeze a player;day=Midday sky;night=Night sky;time=Set the time;fullbright=No dark areas;nofog=Clear the fog;
			brightness=Set brightness;restorelighting=Reset lighting;setwaypoint=Save this spot;deletewaypoint=Delete a spot;clearwaypoints=Delete all spots;
			waypoint=Go to a spot;waypoints=List spots;equiptools=Hold every tool;unequiptools=Put tools away;droptools=Drop tools;tools=Tool list;removehats=Remove hats;
			btools=Building tools;spin=Spin around;unspin=Stop spinning;float=Hover;unfloat=Stop hovering;dance=Dance;undance=Stop dancing;emote=Play an emote;
			rejoin=Rejoin server;serverhop=Another server;jobid=Server ID;serverinfo=Server details;antiafk=Stop idle kicks;
			clicktp=Key + click teleport;console=Output log;togglefly=Fly on or off;togglenoclip=Noclip on or off;uninfjump=Stop mid-air jumps;jump=Jump once;hipheight=Set hip height;maxslopeangle=Steepest climb;anchor=Stick in place;unanchor=Move again;norotate=Stop turning;autorotate=Turn normally;trip=Fall over;breakvelocity=Stop all momentum;walktopos=Walk to coordinates;unwalkto=Stop walking;tweengoto=Glide to a player;getpos=Show position;copypos=Copy position;flashback=Back to where you died;spawnpoint=Respawn here;nospawnpoint=Normal spawn;antivoid=Save from falling;unantivoid=Turn antivoid off;fling=Launch a player;unfling=Stop a fling;walkfling=Fling on touch;unwalkfling=Stop walk fling;orbit=Circle a player;unorbit=Stop circling;antifling=Ignore player bumps;unantifling=Player bumps on;nearest=Go to closest player;unantiafk=Allow idle kicks;firstp=First person;thirdp=Third person;loopfullbright=Keep it bright;unloopfullbright=Stop keeping bright;light=Glow around you;nolight=Remove glow;noface=Remove face;volume=Set volume 0-10;norender=Stop drawing 3D;render=Draw 3D again;hitboxes=Show bounding boxes;unhitboxes=Hide bounding boxes;ping=Show ping;copyname=Copy a username;copyid=Copy a user ID;placeid=Copy place ID;gameid=Copy game ID;creatorid=Show creator ID;screenshot=Take a screenshot;record=Record video;togglefs=Fullscreen;chat=Send a message;exit=Leave the game;cmds=All commands]]):gmatch("\040\037\097\043\041\061\040\091\094\059\093\043\041")
do CMDS[#CMDS + 1] = name DESC[name] = desc end local ALIAS = {} for pair in ([[espnpc:npcesp espitem:itemesp espitems:itemesp unespnpc:unnpcesp unespitem:unitemesp unespitems:unitemesp unnoclip:clip to:goto ws:speed walkspeed:speed jp:jumppower grav:gravity re:refresh rj:rejoin shop:serverhop unchams:nochams noxray:unxray fb:fullbright
			flysp:flyspeed spectate:view unspectate:unview platformstand:stun unplatformstand:unstun vis:visible invis:invisible follow:walkto unfollow:unwalkto tgoto:tweengoto
			fc:freecam unfc:unfreecam swp:setwaypoint wp:waypoint dwp:deletewaypoint cwp:clearwaypoints infinitejump:infjump uninfinitejump:uninfjump nohats:removehats
			nolight:nolight unlight:nolight copyplaceid:placeid copygameid:gameid teleporttool:tptool noantivoid:unantivoid nofreecam:unfreecam id:userid]]):gmatch("\037\083\043")
do local a, b = pair:match("\040\037\097\043\041\058\040\037\097\043\041") if a ~= b and not DESC[a] then ALIAS[a] = b; CMDS[#CMDS + 1] = a; DESC[a] =
"\083\097\109\101\032\097\115\032\059" .. b end end for _, n in ipairs(string.split("\108\111\111\112\115\112\101\101\100\032\117\110\108\111\111\112\115\112\101\101\100\032\108\111\111\112\106\117\109\112\112\111\119\101\114\032\117\110\108\111\111\112\106\117\109\112\112\111\119\101\114\032\102\108\121\106\117\109\112\032\117\110\102\108\121\106\117\109\112\032\097\117\116\111\106\117\109\112\032\117\110\097\117\116\111\106\117\109\112\032\110\111\115\105\116\032\117\110\110\111\115\105\116\032\104\101\097\100\115\105\116\032\117\110\104\101\097\100\115\105\116\032\115\116\097\114\101\097\116\032\117\110\115\116\097\114\101\097\116\032\112\117\108\115\101\116\112\032\109\111\117\115\101\116\112\032\103\111\116\111\099\097\109\032\108\111\111\107\097\116\032\114\101\115\112\097\119\110\032\103\111\116\111\112\097\114\116\032\098\114\105\110\103\112\097\114\116\032\100\101\108\101\116\101\032\112\097\114\116\101\115\112\032\117\110\112\097\114\116\101\115\112\032\105\110\118\105\115\112\097\114\116\115\032\117\110\105\110\118\105\115\112\097\114\116\115\032\108\111\099\107\119\115\032\117\110\108\111\099\107\119\115\032\103\108\111\098\097\108\115\104\097\100\111\119\115\032\117\110\103\108\111\098\097\108\115\104\097\100\111\119\115\032\097\109\098\105\101\110\116\032\100\110\099\121\099\108\101\032\117\110\100\110\099\121\099\108\101\032\100\101\115\116\114\111\121\104\101\105\103\104\116\032\104\105\100\101\103\117\105\115\032\117\110\104\105\100\101\103\117\105\115\032\101\110\097\098\108\101\032\100\105\115\097\098\108\101\032\110\111\116\111\111\108\115\032\097\110\105\109\097\116\105\111\110\032\115\116\111\112\097\110\105\109\115\032\097\110\105\109\115\112\101\101\100\032\102\114\101\101\122\101\097\110\105\109\115\032\117\110\102\114\101\101\122\101\097\110\105\109\115\032\116\111\103\103\108\101\120\114\097\121\032\116\111\103\103\108\101\115\119\105\109\032\116\111\103\103\108\101\102\108\111\097\116\032\106\111\105\110\100\097\116\101",
"\032")) do CMDS[#CMDS + 1] = n DESC[n] = "\073\110\102\105\110\105\116\101\032\089\105\101\108\100\032\115\116\121\108\101\032\059" .. n end for name,
desc in ([[roll=Barrel roll (flying);leftroll=Roll left (flying);frontflip=Front flip (flying);backflip=Back flip (flying);dash=Blink forward;
			up=Go straight up;down=Go straight down;back=Undo last teleport;sunrise=Early morning;sunset=Golden evening;midnight=Darkest night;zoom=Zoom the camera;
			unzoom=Normal zoom;trail=Light trail;untrail=Remove trail;rainbow=Colour cycle;unrainbow=Normal colours;hud=FPS ping speed position;unhud=Hide the readout;
			clock=Time and date;players=Player count;npcesp=See NPCs;unnpcesp=NPC ESP off;itemesp=See items;unitemesp=Item ESP off]]):gmatch("\040\037\097\043\041\061\040\091\094\059\093\043\041")
do CMDS[#CMDS + 1] = name DESC[name] = desc end CMDS[#CMDS + 1] = "\099\109\100"; DESC.cmd = "\083\104\111\119\032\097\108\108\032\099\111\109\109\097\110\100\115"
local RUN = (function() local MY_GAMES = { } local Players, Lighting = game:GetService("\080\108\097\121\101\114\115"), game:GetService("\076\105\103\104\116\105\110\103")
local TS = game:GetService("\084\101\108\101\112\111\114\116\083\101\114\118\105\099\101") local C, on, spots = {}, {}, {} local speedFly, walkV = 6, 16
local light0 = {Ambient = Lighting.Ambient, OutdoorAmbient = Lighting.OutdoorAmbient, Brightness = Lighting.Brightness, ClockTime = Lighting.ClockTime,
FogEnd = Lighting.FogEnd, GlobalShadows = Lighting.GlobalShadows} local function char() return lp.Character end local function hum() local c = char() return
c and c:FindFirstChildOfClass("\072\117\109\097\110\111\105\100") end local function root() local h = hum() return h and h.RootPart end local function
cam() return workspace.CurrentCamera end local function off(k) if on[k] then on[k]:Disconnect(); on[k] = nil end end local function loop(k, ev, f) off(k);
on[k] = ev:Connect(f) end local function find(n) n = (n or ""):lower() if n == "" then return nil end for _, p in ipairs(Players:GetPlayers()) do if p
~= lp and (p.Name:lower():sub(1, #n) == n or p.DisplayName:lower():sub(1, #n) == n) then return p end end notify("\078\111\032\112\108\097\121\101\114\032\099\097\108\108\101\100\032"
.. n) end local function pchar(a) local p = find(a[1]) return p and p.Character, p end local lastSpot local function goTo(cf) if char() then lastSpot =
char():GetPivot(); char():PivotTo(cf) end end local function num(a, d) return tonumber(a[1]) or d end local flyFov local trick local emote local Pose =
(function() local NAMES = {Neck = "\110\101\099\107", Waist = "\119\097\105\115\116", RightShoulder = "\114\115", LeftShoulder = "\108\115", RightElbow
= "\114\101", LeftElbow = "\108\101", RightHip = "\114\104", LeftHip = "\108\104", RightKnee = "\114\107", LeftKnee = "\108\107", RightAnkle = "\114\097",
LeftAnkle = "\108\097", RightWrist = "\114\119", LeftWrist = "\108\119", Root = "\114\111\111\116", RootJoint = "\114\111\111\116", ["\082\105\103\104\116\032\083\104\111\117\108\100\101\114"]
= "\114\115", ["\076\101\102\116\032\083\104\111\117\108\100\101\114"] = "\108\115", ["\082\105\103\104\116\032\072\105\112"] = "\114\104", ["\076\101\102\116\032\072\105\112"]
= "\108\104"} local IDLE = {neck = {0.04}, waist = {0.04}, rs = {0.45, 0.2, 0.1}, ls = {0.35, 0.2, 0.1}, re = {1.55, 1.4}, le = {1.35, 1.4}, rh = {0},
rk = {0}, lh = {0}, lk = {0}} local IDLE6 = {rs = {1.45, 1.15}, ls = {1.2, 1.15}} local FWD = {neck = {0.95}, waist = {0.12}, rs = {-0.04, 0, 0.3}, ls
= {-0.04, 0, 0.3}, re = {0.1}, le = {0.1}, rh = {-0.1}, lh = {0.25}, rk = {0}, lk = {-0.7}, ra = {-0.55}, la = {-0.55}} local BACK = {neck = {-0.15}, waist
= {-0.08}, rs = {0.65, 0, 0.45}, ls = {0.65, 0, 0.45}, re = {0.3}, le = {0.3}, rh = {0.28}, lh = {0.22}, rk = {-0.1}, lk = {-0.16}, ra = {-0.2}, la = {-0.2}}
local LEAD = {arm = {0.1, 0, 1.55}, elbow = {0.1}, hip = {0, 0, -0.14}, knee = {0}} local TRAIL = {arm = {0.05, 0, 0.55}, elbow = {0.25}, hip = {0, 0,
0.18}, knee = {-0.12}} local UP = {neck = {0.45}, waist = {0.05}, rs = {3.05, 0, 0.15}, ls = {3.05, 0, 0.15}, re = {0}, le = {0}, rh = {0.05}, lh = {0.45},
rk = {-0.1}, lk = {-0.9}} local DOWN = {neck = {-0.35}, waist = {-0.08}, rs = {0.35, 0, 1.25}, ls = {0.35, 0, 1.25}, re = {0.35}, le = {0.35}, rh = {0.55,
0, 0.12}, lh = {0.3, 0, 0.12}, rk = {-0.9}, lk = {-0.65}} local BOOST = {neck = {1.12}, waist = {0.16}, rs = {3.02, 0, 0.04}, ls = {3.02, 0, 0.04}, re
= {0}, le = {0}, rh = {-0.1}, lh = {-0.1}, rk = {0}, lk = {0}, ra = {-0.65}, la = {-0.65}} local TUCK = {neck = {-0.35}, waist = {-0.3}, rs = {0.75, 0.3,
0.25}, ls = {0.75, 0.3, 0.25}, re = {1.7, 0.5}, le = {1.7, 0.5}, rh = {1.35}, lh = {1.15}, rk = {-1.75}, lk = {-1.55}} local P, joints, now, speedOf =
{}, {}, {}, {} local boostAmt, born, lastMove, brake = 0, 0, 0, 0 local STIFF = {neck = 95, waist = 110, rs = 120, ls = 105, re = 80, le = 70, rh = 90,
lh = 78, rk = 65, lk = 55} function P.release() for m in pairs(joints) do if m.Parent then m.Transform = CFrame.identity end end table.clear(now); table.clear(speedOf)
end function P.stop() P.release(); table.clear(joints) end function P.start(c) P.stop() born, boostAmt, lastMove, brake = os.clock(), 0, 0, 0 for _, m
in ipairs(c:GetDescendants()) do if (m:IsA("\077\111\116\111\114\054\068") or m:IsA("\065\110\105\109\097\116\105\111\110\067\111\110\115\116\114\097\105\110\116"))
and NAMES[m.Name] then local rot if m:IsA("\077\111\116\111\114\054\068") then rot = m.C0.Rotation else rot = m.Attachment0 and m.Attachment0.CFrame.Rotation
or CFrame.identity end joints[m] = {key = NAMES[m.Name], rot = rot, r6 = m.Name:find("\032") ~= nil} end end end function P.step(dt, lean, bank, rise,
boost, turn, move, trick) local f, b = math.clamp(lean * 1.4, 0, 1), math.clamp(-lean / 0.4, 0, 1) local side, up, down = math.clamp(math.abs(bank) * 1.2,
0, 1), math.clamp(rise, 0, 1), math.clamp(-rise, 0, 1) up, down = up * (1 - math.min(f * 2.5, 1)), down * (1 - math.min(f * 2.5, 1)) side = side * (1 -
f * 0.85) local sum = f + b + side + up + down local idle = math.max(1 - sum, 0) local div = math.max(sum + idle, 1) local t = os.clock() local breathe
= math.sin(t * 1.9) local active = 1 - math.clamp(idle, 0, 1) local h = math.min(dt, 1 / 30) boostAmt = boostAmt + ((boost and f > 0.35 and 1 or 0) - boostAmt)
* (1 - math.exp(-6 * h)) local slowing = math.clamp((lastMove - move) / math.max(h, 1e-3) * 0.7, 0, 1) lastMove = move brake = brake + (slowing - brake)
* (1 - math.exp(-(slowing > brake and 14 or 3.5) * h)) local launch = math.clamp((t - born) / 0.55, 0, 1) local kick = math.sin(launch * math.pi) turn
= math.clamp(turn or 0, -1, 1) trick = trick or 0 for m, j in pairs(joints) do local k = j.key local right = k:sub(1, 1) == "\114" local limb = ({s = "\097\114\109",
e = "\101\108\098\111\119", h = "\104\105\112", k = "\107\110\101\101"})[k:sub(2)] local x, y, z = 0, 0, 0 local function add(p, w) if p and w > 0 then
w = w / div x, y, z = x + (p[1] or 0) * w, y + (p[2] or 0) * w, z + (p[3] or 0) * w end end add((j.r6 and IDLE6[k]) or IDLE[k], idle) add(FWD[k], f); add(BACK[k],
b); add(UP[k], up); add(DOWN[k], down) if limb then add(((bank > 0) == right and LEAD or TRAIL)[limb], side) elseif k == "\110\101\099\107" then add({0,
-bank * 0.6}, side) end if k == "\119\097\105\115\116" then x = x + breathe * 0.035 elseif k == "\110\101\099\107" then y = y + math.sin(t * 0.55) * 0.3
* idle elseif limb == "\097\114\109" then x = x + breathe * 0.04 elseif limb == "\104\105\112" then x = x + math.sin(t * 3 + (right and 0 or 2)) * 0.1
* f end local side1 = right and 1 or -1 local phase = right and 0 or 2.4 local function mix(p, w) if p and w > 0.001 then x = x + ((p[1] or 0) - x) * w;
y = y + ((p[2] or 0) - y) * w; z = z + ((p[3] or 0) - z) * w end end mix(BOOST[k], boostAmt * f) if k == "\119\097\105\115\116" then y = y - turn * 0.28
* active z = z + math.sin(t * 2.3) * 0.035 * active elseif k == "\110\101\099\107" then y = y - turn * 0.42 * active x = x - brake * 0.2 elseif limb ==
"\097\114\109" then x = x + (math.sin(t * 7.3) * 0.02 * (1 - boostAmt) + math.sin(t * 2.1) * 0.04) * active + brake * 0.75 + kick * 0.5 z = z + (math.sin(t
* 5.1) * 0.025 * active) + brake * 0.4 - turn * side1 * 0.25 * active * (1 - f) + kick * 0.3 elseif limb == "\101\108\098\111\119" then x = x + 0.04 *
active * (1 - boostAmt) + brake * 0.35 elseif limb == "\104\105\112" then x = x + math.sin(t * 4.2 + phase) * 0.14 * f * (1 - boostAmt * 0.6) + brake *
0.55 - kick * 0.2 elseif limb == "\107\110\101\101" then x = x - (math.max(math.sin(t * 4.2 + phase - 1.1), 0) * 0.2) * active - brake * 0.6 - kick * 0.9
end mix(TUCK[k], trick) local s = limb and side1 or 1 local goal = Vector3.new(x, y * s, z * s) local pos, spd = now[m] or Vector3.zero, speedOf[m] or
Vector3.zero local k2 = STIFF[limb and ((right and "\114" or "\108") .. k:sub(2)) or k] or 100 spd = spd + ((goal - pos) * k2 - spd * (1.5 * math.sqrt(k2)))
* h pos = pos + spd * h now[m], speedOf[m] = pos, spd local want = CFrame.Angles(0, 0, pos.Z) * CFrame.Angles(0, pos.Y, 0) * CFrame.Angles(pos.X, 0, 0)
m.Transform = j.rot:Inverse() * want * j.rot end end return P end)() function C.unfly(restart) local flying = on.flyV ~= nil off("\102\108\121"); off("\102\108\121\080\111\115\101")
for _, k in ipairs({"\102\108\121\086", "\102\108\121\071"}) do if on[k] then on[k]:Destroy(); on[k] = nil end end Pose.stop() if flyFov then if restart
== true then cam().FieldOfView = flyFov else game:GetService("\084\119\101\101\110\083\101\114\118\105\099\101"):Create(cam(), TweenInfo.new(0.4), {FieldOfView
= flyFov}):Play() end flyFov = nil end local h = hum() if flying and h then h.PlatformStand = false; h:ChangeState(Enum.HumanoidStateType.GettingUp) end
end function C.fly(a) if a[1] == "\115\112\101\101\100" then return C.flyspeed(a) end C.unfly(true) local r = root() if not r then return end speedFly
= num(a, speedFly) local v = Instance.new("\066\111\100\121\086\101\108\111\099\105\116\121"); v.MaxForce, v.Velocity, v.Parent = Vector3.one * 9e9, Vector3.zero,
r local g = Instance.new("\066\111\100\121\071\121\114\111"); g.MaxTorque, g.P, g.D, g.CFrame, g.Parent = Vector3.one * 9e9, 2e4, 900, r.CFrame, r on.flyV,
on.flyG = v, g local vel, lean, bank, move, rise = Vector3.zero, 0, 0, 0, 0 local boosting = false local turn, lastYaw = 0, nil trick = nil Pose.start(char())
flyFov = cam().FieldOfView local function ease(rate, dt) return 1 - math.exp(-rate * dt) end loop("\102\108\121", RunService.RenderStepped, function(dt)
local h = hum() if not r.Parent or not h or h.Health <= 0 then return C.unfly() end local cf, d, boost = cam().CFrame, Vector3.zero, 1 if not UIS:GetFocusedTextBox()
then local function k(x) return UIS:IsKeyDown(Enum.KeyCode[x]) and 1 or 0 end local up = math.max(k("\069"), k("\083\112\097\099\101")) - math.max(k("\081"),
k("\076\101\102\116\067\111\110\116\114\111\108")) d = cf.LookVector * (k("\087") - k("\083")) + cf.RightVector * (k("\068") - k("\065")) + Vector3.yAxis
* up if k("\076\101\102\116\083\104\105\102\116") == 1 then boost = 2.5 end end if d.Magnitude == 0 then d = h.MoveDirection end if d.Magnitude > 1 then
d = d.Unit end boosting = boost > 1 local top = math.max(speedFly * 10, 1) vel = vel:Lerp(d * top * boost, ease(d.Magnitude > 0 and 6 or 9, dt)) local
forward = math.clamp(Vector3.new(cf.LookVector.X, cf.LookVector.Y, cf.LookVector.Z):Dot(vel) / top, -0.45, 1) local side = math.clamp(cf.RightVector:Dot(vel)
/ top, -1, 1) lean = lean + (forward - lean) * ease(5, dt) bank = bank + (side - bank) * ease(5, dt) move = move + (math.min(vel.Magnitude / top, 1) -
move) * ease(6, dt) local bob = Vector3.yAxis * math.sin(os.clock() * 2.2) * 1.2 * (1 - move) h.PlatformStand = true v.Velocity = vel + bob rise = rise
+ (math.clamp(vel.Y / top, -1, 1) - rise) * ease(5, dt) local _, yaw = cf:ToOrientation() local pitch = math.asin(math.clamp(cf.LookVector.Y, -1, 1)) local
rate = lastYaw and math.atan2(math.sin(yaw - lastYaw), math.cos(yaw - lastYaw)) / math.max(dt, 1e-3) or 0 lastYaw = yaw turn = turn + (math.clamp(rate
/ 3.5, -1, 1) - turn) * ease(7, dt) turn = math.abs(turn) < 0.001 and 0 or turn local spinX, spinZ = 0, 0 if trick then local q = (os.clock() - trick.start)
/ trick.length if q >= 1 then trick = nil else local eased = q * q * (3 - 2 * q) spinX, spinZ = trick.x * eased * math.pi * 2, trick.z * eased * math.pi
* 2 end end g.CFrame = CFrame.Angles(0, yaw, 0) * CFrame.Angles(pitch * math.max(lean, 0) - lean * (lean > 0 and 1.35 or 0.75), 0, -bank * 0.5 + turn *
0.55 * move) * CFrame.Angles(spinX, 0, spinZ) cam().FieldOfView = cam().FieldOfView + (flyFov + 14 * move * (boost > 1 and 1.4 or 1) - cam().FieldOfView)
* ease(6, dt) end) loop("\102\108\121\080\111\115\101", RunService.Stepped, function(_, dt) if emote and emote.IsPlaying then Pose.release() return end
local curl = trick and math.sin(math.clamp((os.clock() - trick.start) / trick.length, 0, 1) * math.pi) or 0 Pose.step(dt, lean, bank, rise, boosting, turn,
move, curl * (trick and trick.tuck or 0)) end) end local function setSpeed(n) speedFly = math.clamp(n, 1, 500) notify("\070\108\121\032\115\112\101\101\100\032"
.. speedFly) end function C.flyspeed(a) local n = tonumber((table.concat(a, "\032"):match("\037\100\043\037\046\063\037\100\042"))) if n then setSpeed(n)
else notify("\070\108\121\032\115\112\101\101\100\032\105\115\032" .. speedFly .. "\046\032\084\121\112\101\032\059\102\108\121\115\112\101\101\100\032\049\048\048")
end end function C.faster(a) setSpeed(speedFly + num(a, 10)) end function C.slower(a) setSpeed(speedFly - num(a, 10)) end function C.noclip() loop("\110\111\099\108\105\112",
RunService.Stepped, function() if char() then for _, p in ipairs(char():GetDescendants()) do if p:IsA("\066\097\115\101\080\097\114\116") then p.CanCollide
= false end end end end) end function C.clip() off("\110\111\099\108\105\112") local r = root() if r then r.CanCollide = true end local t = char() and
(char():FindFirstChild("\084\111\114\115\111") or char():FindFirstChild("\085\112\112\101\114\084\111\114\115\111")) if t then t.CanCollide = true end
end function C.speed(a) walkV = num(a, 16); if hum() then hum().WalkSpeed = walkV end end function C.jumppower(a) if hum() then hum().UseJumpPower = true;
hum().JumpPower = num(a, 50) end end function C.infjump() loop("\106\117\109\112", UIS.JumpRequest, function() if hum() then hum():ChangeState(Enum.HumanoidStateType.Jumping)
end end) end local grav0 = workspace.Gravity function C.gravity(a) workspace.Gravity = num(a, grav0) end function C.swim() if not hum() then return end
workspace.Gravity = 0 hum():SetStateEnabled(Enum.HumanoidStateType.GettingUp, false) loop("\115\119\105\109", RunService.Heartbeat, function() if hum()
then hum():ChangeState(Enum.HumanoidStateType.Swimming) end end) end function C.unswim() off("\115\119\105\109"); workspace.Gravity = grav0 if hum() then
hum():SetStateEnabled(Enum.HumanoidStateType.GettingUp, true); hum():ChangeState(Enum.HumanoidStateType.GettingUp) end end function C.sit() if hum() then
hum().Sit = true end end function C.lay() local r = root() if r then hum().Sit = true; task.wait(0.1); r.CFrame = r.CFrame * CFrame.Angles(math.pi / 2,
0, 0) end end function C.stun() if hum() then hum().PlatformStand = true end end function C.unstun() if hum() then hum().PlatformStand = false end end
function C.spin(a) C.unspin() local r = root() if not r then return end local s = Instance.new("\066\111\100\121\065\110\103\117\108\097\114\086\101\108\111\099\105\116\121");
s.MaxTorque, s.AngularVelocity, s.Parent = Vector3.new(0, 9e9, 0), Vector3.new(0, num(a, 20), 0), r on.spinB = s end function C.unspin() if on.spinB then
on.spinB:Destroy(); on.spinB = nil end end function C.float() C.unfloat() local p = Instance.new("\080\097\114\116"); p.Size, p.Anchored, p.Transparency,
p.Parent = Vector3.new(6, 1, 6), true, 1, workspace local r = root() if not r then p:Destroy() return end local y = r.Position.Y - hum().HipHeight - r.Size.Y
/ 2 - 0.5 on.pad = p loop("\102\108\111\097\116", RunService.Heartbeat, function() local q = root() if q then p.Position = Vector3.new(q.Position.X, y,
q.Position.Z) end end) end function C.unfloat() off("\102\108\111\097\116"); if on.pad then on.pad:Destroy(); on.pad = nil end end C["\103\111\116\111"]
= function(a) local c = pchar(a) if c then goTo(c:GetPivot() * CFrame.new(0, 0, 3)) end end function C.bring(a) local c = pchar(a) if c and root() then
c:PivotTo(root().CFrame * CFrame.new(0, 0, -4)) end end function C.loopgoto(a) local _, p = pchar(a) if p then loop("\102\111\108\108\111\119", RunService.Heartbeat,
function() if p.Character then goTo(p.Character:GetPivot() * CFrame.new(0, 0, 3)) end end) end end function C.walkto(a) local _, p = pchar(a) if p then
loop("\102\111\108\108\111\119", RunService.Heartbeat, function() local c = p.Character if c and hum() then hum():MoveTo(c:GetPivot().Position) end end)
end end function C.unloopgoto() off("\102\111\108\108\111\119") end function C.tppos(a) local x, y, z = tonumber(a[1]), tonumber(a[2]), tonumber(a[3])
if z and x and y then goTo(CFrame.new(x, y, z)) end end function C.offset(a) if root() then goTo(char():GetPivot() + Vector3.new(tonumber(a[1]) or 0, tonumber(a[2])
or 0, tonumber(a[3]) or 0)) end end function C.thru(a) local r = root() if r then goTo(char():GetPivot() + r.CFrame.LookVector * num(a, 5)) end end function
C.tptool() local t = Instance.new("\084\111\111\108"); t.Name, t.RequiresHandle, t.Parent = "\084\080\032\084\111\111\108", false, lp.Backpack t.Activated:Connect(function()
goTo(CFrame.new(lp:GetMouse().Hit.Position + Vector3.new(0, 3, 0))) end) end function C.clicktp() if on.click then off("\099\108\105\099\107") notify("\067\116\114\108\032\043\032\099\108\105\099\107\032\116\101\108\101\112\111\114\116\032\111\102\102")
return end local m = lp:GetMouse() loop("\099\108\105\099\107", m.Button1Down, function() if UIS:IsKeyDown(Enum.KeyCode.LeftControl) then goTo(CFrame.new(m.Hit.Position
+ Vector3.new(0, 3, 0))) end end) notify("\067\116\114\108\032\043\032\099\108\105\099\107\032\116\111\032\116\101\108\101\112\111\114\116") end function
C.tpwalk(a) local s = num(a, 2); loop("\116\112\119\097\108\107", RunService.Heartbeat, function(dt) if hum() then char():TranslateBy(hum().MoveDirection
* s * dt * 10) end end) end function C.untpwalk() off("\116\112\119\097\108\107") end function C.setwaypoint(a) if root() and a[1] then spots[a[1]:lower()]
= root().CFrame; notify("\083\097\118\101\100\032" .. a[1]) end end function C.waypoint(a) local s = a[1] and spots[a[1]:lower()] if s then goTo(s) else
notify("\078\111\032\115\112\111\116\032\119\105\116\104\032\116\104\097\116\032\110\097\109\101") end end function C.deletewaypoint(a) if a[1] then spots[a[1]:lower()]
= nil end end function C.clearwaypoints() table.clear(spots) end function C.waypoints() local l = {} for n in pairs(spots) do l[#l + 1] = n end notify(#l
> 0 and table.concat(l, "\044\032") or "\078\111\032\115\112\111\116\115\032\115\097\118\101\100") end local function mark(p, k) local function add(c)
if not c then return end local h = Instance.new("\072\105\103\104\108\105\103\104\116"); h.Name, h.FillTransparency = k, k == "\076\086\099\104\097\109\115"
and 0.2 or 0.7 h.FillColor, h.Parent = p.TeamColor.Color, c end add(p.Character) on[k .. p.Name] = p.CharacterAdded:Connect(add) end local function unmark(p,
k) off(k .. p.Name) local h = p.Character and p.Character:FindFirstChild(k) if h then h:Destroy() end end local function all(k, f) for _, p in ipairs(Players:GetPlayers())
do if p ~= lp then f(p, k) end end end local tags = {} local function dropTag(p) local t = tags[p] if t then if t.hum and t.hum.Parent then t.hum.DisplayDistanceType
= t.shownAs end t.hl:Destroy(); t.box:Destroy(); tags[p] = nil end end local function newTag() local function make(class, props, parent) local o = Instance.new(class)
for k, v in pairs(props) do o[k] = v end o.Parent = parent return o end local hl = make("\072\105\103\104\108\105\103\104\116", {Name = "\076\086\101\115\112",
FillTransparency = 1, OutlineTransparency = 0.35}, nil) local espGui = lp.PlayerGui:FindFirstChild("\076\086\101\115\112\066\111\120\101\115") or make("\083\099\114\101\101\110\071\117\105",
{Name = "\076\086\101\115\112\066\111\120\101\115", ResetOnSpawn = false, IgnoreGuiInset = true, DisplayOrder = -1}, lp.PlayerGui) local box = make("\070\114\097\109\101",
{BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0, Visible = false}, espGui) make("\085\073\071\114\097\100\105\101\110\116", {Rotation = 90,
Transparency = NumberSequence.new(1, 0.84)}, box) local edgeLine = make("\085\073\083\116\114\111\107\101", {Color = Color3.new(1, 1, 1), Thickness = 1,
Transparency = 0.8}, box) local corners = {} local function bar(ax, ay, w, h, on) local f = make("\070\114\097\109\101", {AnchorPoint = Vector2.new(ax,
ay), Position = UDim2.fromScale(ax, ay), Size = UDim2.new(w[1], w[2], h[1], h[2]), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0, ZIndex
= 2}, on or box) make("\085\073\083\116\114\111\107\101", {Color = Color3.new(0, 0, 0), Thickness = 1, Transparency = 0.35}, f) corners[#corners + 1] =
f end for _, x in ipairs({0, 1}) do for _, y in ipairs({0, 1}) do bar(x, y, {0.28, 0}, {0, 2}) bar(x, y, {0, 2}, {0.18, 0}) end end local side = make("\070\114\097\109\101",
{AnchorPoint = Vector2.new(1, 0), Position = UDim2.fromOffset(-5, 0), Size = UDim2.new(0, 3, 1, 0), BackgroundColor3 = Color3.new(0, 0, 0), BackgroundTransparency
= 0.45, BorderSizePixel = 0}, box) local sideFill = make("\070\114\097\109\101", {AnchorPoint = Vector2.new(0, 1), Position = UDim2.fromScale(0, 1), Size
= UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0}, side) local plate = make("\070\114\097\109\101", {AnchorPoint =
Vector2.new(0.5, 1), Position = UDim2.new(0.5, 0, 0, -6), Size = UDim2.fromOffset(130, 34), BackgroundColor3 = Color3.new(0, 0, 0), BackgroundTransparency
= 0.4, BorderSizePixel = 0}, box) local scale = make("\085\073\083\099\097\108\101", {Scale = 0.6}, plate) local plateEdge = make("\085\073\083\116\114\111\107\101",
{Color = Color3.new(1, 1, 1), Thickness = 1, Transparency = 0.8}, plate) for _, x in ipairs({0, 1}) do for _, y in ipairs({0, 1}) do bar(x, y, {0, 10},
{0, 2}, plate) bar(x, y, {0, 2}, {0, 8}, plate) end end local function text(parent, font, size, props) local o = make("\084\101\120\116\076\097\098\101\108",
{BackgroundTransparency = 1, Font = font, TextSize = size, TextColor3 = Color3.new(1, 1, 1), Size = UDim2.fromOffset(0, 14), ZIndex = 3}, parent) for k,
v in pairs(props) do o[k] = v end make("\085\073\083\116\114\111\107\101", {Color = Color3.new(0, 0, 0), Thickness = 1, Transparency = 0.35}, o) return
o end local name = text(plate, FB, 13, {Position = UDim2.fromOffset(10, 4), TextXAlignment = Enum.TextXAlignment.Left}) local dist = text(plate, FM, 11,
{AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -10, 0, 4), TextXAlignment = Enum.TextXAlignment.Right}) local hp = text(plate, FB, 10, {AnchorPoint
= Vector2.new(1, 0), Position = UDim2.new(1, -10, 0, 19), Size = UDim2.fromOffset(28, 10), TextXAlignment = Enum.TextXAlignment.Right}) local track = make("\070\114\097\109\101",
{Position = UDim2.fromOffset(10, 22), Size = UDim2.new(1, -54, 0, 5), BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = 0.82, BorderSizePixel
= 0, ZIndex = 2}, plate) make("\085\073\083\116\114\111\107\101", {Color = Color3.new(0, 0, 0), Thickness = 1, Transparency = 0.35}, track) local lag =
make("\070\114\097\109\101", {Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = 0.6, BorderSizePixel = 0,
ZIndex = 2}, track) local fill = make("\070\114\097\109\101", {Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel =
0, ZIndex = 3}, track) local tool = text(box, FM, 10, {AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 1, 5), BackgroundColor3 = Color3.new(0,
0, 0), BackgroundTransparency = 0.45, Visible = false}) make("\085\073\067\111\114\110\101\114", {CornerRadius = UDim.new(0, 4)}, tool) tool:GetPropertyChangedSignal("\084\101\120\116"):Connect(function()
tool.Visible = tool.Text ~= "" tool.Size = UDim2.fromOffset(game:GetService("\084\101\120\116\083\101\114\118\105\099\101"):GetTextSize(tool.Text, 10,
FM, Vector2.new(1000, 14)).X + 12, 15) end) local accent = make("\070\114\097\109\101", {Position = UDim2.fromOffset(12, 0), Size = UDim2.new(1, -24, 0,
2), BorderSizePixel = 0, ZIndex = 3}, plate) name.TextTruncate = Enum.TextTruncate.AtEnd local function colour(c) box.BackgroundColor3, edgeLine.Color,
sideFill.BackgroundColor3, plateEdge.Color = c, c, c, c for _, f in ipairs(corners) do f.BackgroundColor3 = c end hp.TextColor3, fill.BackgroundColor3,
lag.BackgroundColor3, accent.BackgroundColor3 = c, c, c, c end return {box = box, colour = colour, health = sideFill, scale = scale, hl = hl, plate = plate,
side = side, track = track, fill = fill, lag = lag, name = name, dist = dist, hp = hp, tool = tool} end local function paintTag(t) t.hl.FillColor, t.hl.OutlineColor
= Color3.new(1, 1, 1), Color3.new(1, 1, 1) end local function measure(t) local parts = t.parts or t.char:GetChildren() local anchor = not t.parts and t.char:FindFirstChild("\072\117\109\097\110\111\105\100\082\111\111\116\080\097\114\116")
or nil if not anchor then for _, p in ipairs(parts) do if p:IsA("\066\097\115\101\080\097\114\116") then anchor = p break end end end if not anchor then
t.anchor = nil return end local inv, lo, hi = anchor.CFrame:Inverse() for _, p in ipairs(parts) do if p.Parent and p:IsA("\066\097\115\101\080\097\114\116")
and p.Name ~= "\072\117\109\097\110\111\105\100\082\111\111\116\080\097\114\116" then local rel, h = inv * p.CFrame, p.Size / 2 if p.Name == "\072\101\097\100"
and p:FindFirstChildOfClass("\083\112\101\099\105\097\108\077\101\115\104") then h = h * Vector3.new(0.62, 1.2, 1.2) end local r, u, l = rel.RightVector,
rel.UpVector, rel.LookVector local e = Vector3.new(math.abs(r.X) * h.X + math.abs(u.X) * h.Y + math.abs(l.X) * h.Z, math.abs(r.Y) * h.X + math.abs(u.Y)
* h.Y + math.abs(l.Y) * h.Z, math.abs(r.Z) * h.X + math.abs(u.Z) * h.Y + math.abs(l.Z) * h.Z) lo = lo and lo:Min(rel.Position - e) or rel.Position - e
hi = hi and hi:Max(rel.Position + e) or rel.Position + e end end if not lo then t.anchor = nil return end local c, h = (lo + hi) / 2, (hi - lo) / 2 local
points = {} for i = 0, 7 do points[i + 1] = c + Vector3.new(i % 2 == 0 and -h.X or h.X, math.floor(i / 2) % 2 == 0 and -h.Y or h.Y, i < 4 and -h.Z or h.Z)
end t.anchor, t.points = anchor, points end local function fit() local view = cam() for _, t in pairs(tags) do local x0, y0, x1, y1 = math.huge, math.huge,
-math.huge, -math.huge local behind = not t.alive or not t.anchor or not t.anchor.Parent if not behind then local cf = t.anchor.CFrame for i = 1, 8 do
local v = view:WorldToViewportPoint(cf * t.points[i]) if v.Z <= 0 then behind = true break end x0, y0, x1, y1 = math.min(x0, v.X), math.min(y0, v.Y), math.max(x1,
v.X), math.max(y1, v.Y) end end local ok = not behind and x1 > x0 t.box.Visible = ok if ok then t.box.Position = UDim2.fromOffset(x0 - 2, y0 - 2) t.box.Size
= UDim2.fromOffset(x1 - x0 + 4, y1 - y0 + 4) local s = math.max(t.scale.Scale, 0.1) t.plate.Size = UDim2.fromOffset(math.max(x1 - x0 + 4, (t.minW or 100)
* s) / s, t.plateH or 34) end end end local show = {players = false, npcs = false, items = false} local TINT = {players = Color3.new(1, 1, 1), npcs = Color3.fromRGB(255,
190, 90), items = Color3.fromRGB(110, 210, 255)} local function itemList(from) local found, used = {}, {} for _, d in ipairs(workspace:GetDescendants())
do local thing if d:IsA("\084\111\111\108") then thing = d elseif d:IsA("\084\111\117\099\104\084\114\097\110\115\109\105\116\116\101\114") then local
q = d.Parent if q and q:IsA("\066\097\115\101\080\097\114\116") and math.max(q.Size.X, q.Size.Y, q.Size.Z) <= 8 then thing = q end elseif d:IsA("\080\114\111\120\105\109\105\116\121\080\114\111\109\112\116")
or d:IsA("\067\108\105\099\107\068\101\116\101\099\116\111\114") then thing = d.Parent if thing and thing:IsA("\065\116\116\097\099\104\109\101\110\116")
then thing = thing.Parent end end if thing and not used[thing] and (thing:IsA("\066\097\115\101\080\097\114\116") or thing:IsA("\077\111\100\101\108")
or thing:IsA("\084\111\111\108")) then used[thing] = true local model = thing:FindFirstAncestorOfClass("\077\111\100\101\108") if not (model and model:FindFirstChildOfClass("\072\117\109\097\110\111\105\100"))
and not thing:FindFirstChildOfClass("\072\117\109\097\110\111\105\100") then local parts = thing:IsA("\066\097\115\101\080\097\114\116") and {thing} or
{} for _, q in ipairs(thing:GetDescendants()) do if q:IsA("\066\097\115\101\080\097\114\116") and #parts < 40 then parts[#parts + 1] = q end end if parts[1]
then found[#found + 1] = {obj = thing, parts = parts, far = (parts[1].Position - from).Magnitude} end end end end table.sort(found, function(x, y) return
x.far < y.far end) while #found > 40 do table.remove(found) end return found end local function startEsp() off("\101\115\112"); off("\101\115\112\070\105\116")
for p in pairs(tags) do dropTag(p) end if not (show.players or show.npcs or show.items) then return end loop("\101\115\112\070\105\116", RunService.RenderStepped,
fit) local wait, scan, scanItems, npcs, items = 1, 9, 9, {}, {} loop("\101\115\112", RunService.Heartbeat, function(dt) wait, scan, scanItems = wait +
dt, scan + dt, scanItems + dt if wait < 0.1 then return end wait = 0 local ok, err = pcall(function() local from = root() and root().Position or cam().CFrame.Position
if show.npcs and scan > 5 then scan, npcs = 0, {} for _, d in ipairs(workspace:GetDescendants()) do if d:IsA("\072\117\109\097\110\111\105\100") and d.Parent
and not Players:GetPlayerFromCharacter(d.Parent) then npcs[#npcs + 1] = d.Parent end end end if show.items and scanItems > 4 then scanItems, items = 0,
itemList(from) end local list, seen = {}, {} if show.players then for _, p in ipairs(Players:GetPlayers()) do if p ~= lp and p.Character then list[#list
+ 1] = {p, p.Character, p.DisplayName, "\112\108\097\121\101\114\115"} end end end if show.npcs then for _, m in ipairs(npcs) do if m.Parent and m ~= char()
then list[#list + 1] = {m, m, m.Name, "\110\112\099\115"} end end end local tween = game:GetService("\084\119\101\101\110\083\101\114\118\105\099\101")
local info = TweenInfo.new(0.25, Enum.EasingStyle.Quint) local function tagFor(key) seen[key] = true local t = tags[key] if t and not t.box.Parent then
dropTag(key); t = nil end if not t then t = newTag(); tags[key] = t end return t end local function label(t, text, far, width, height) t.name.Text, t.dist.Text
= text, far local service = game:GetService("\084\101\120\116\083\101\114\118\105\099\101") local nameW = service:GetTextSize(text, 13, FB, Vector2.new(1000,
14)).X local distW = service:GetTextSize(far, 11, FM, Vector2.new(1000, 14)).X t.dist.Size = UDim2.fromOffset(distW, 14) t.name.Size = UDim2.new(1, -(distW
+ 26), 0, 14) t.minW, t.plateH = math.clamp(nameW + distW + 30, width, 160), height end for _, e in ipairs(list) do local key, c = e[1], e[2] local h =
c:FindFirstChildOfClass("\072\117\109\097\110\111\105\100") local head = c:FindFirstChild("\072\101\097\100") or c:FindFirstChild("\072\117\109\097\110\111\105\100\082\111\111\116\080\097\114\116")
if h and head then local t = tagFor(key) if not t.painted then t.painted = true; paintTag(t) end t.char, t.alive = c, h.Health > 0 measure(t) if t.hum
~= h then t.hum, t.shownAs = h, h.DisplayDistanceType end h.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None local ratio = math.clamp(h.Health
/ math.max(h.MaxHealth, 1), 0, 1) local colour = ratio <= 0.25 and RED or TINT[e[4]] if t.tint ~= colour then t.tint = colour; t.colour(colour) end if
t.hl.Parent ~= c then t.hl.Parent = c end t.hl.OutlineColor = colour local far = (head.Position - from).Magnitude local size = math.floor(math.clamp(1.1
- far / 700, 0.7, 1) * 50 + 0.5) / 50 if t.lastSize ~= size then t.lastSize = size; tween:Create(t.scale, info, {Scale = size}):Play() end if t.lastRatio
~= ratio then t.lastRatio = ratio tween:Create(t.health, info, {Size = UDim2.fromScale(1, ratio)}):Play() tween:Create(t.fill, info, {Size = UDim2.fromScale(ratio,
1)}):Play() tween:Create(t.lag, TweenInfo.new(0.7, Enum.EasingStyle.Sine), {Size = UDim2.fromScale(ratio, 1)}):Play() end local tool = c:FindFirstChildOfClass("\084\111\111\108")
t.tool.Text = tool and tool.Name or "" t.hp.Text = tostring(math.ceil(h.Health)) label(t, e[3], h.Health <= 0 and "\068\069\065\068" or (math.floor(far)
.. "\032\115\116"), 130, 34) end end if show.items then for _, it in ipairs(items) do if it.obj:IsDescendantOf(workspace) and it.parts[1].Parent and not
it.obj.Parent:FindFirstChildOfClass("\072\117\109\097\110\111\105\100") then local t = tagFor(it.obj) t.char, t.parts, t.alive = it.obj, it.parts, true
measure(t) if t.tint ~= TINT.items then t.tint = TINT.items; t.colour(TINT.items) end t.side.Visible, t.track.Visible, t.hp.Visible = false, false, false
local far = (it.parts[1].Position - from).Magnitude local size = math.floor(math.clamp(1 - far / 600, 0.65, 0.9) * 50 + 0.5) / 50 if t.lastSize ~= size
then t.lastSize = size; tween:Create(t.scale, info, {Scale = size}):Play() end label(t, it.obj.Name, math.floor(far) .. "\032\115\116", 70, 22) end end
end for key in pairs(tags) do if not seen[key] then dropTag(key) end end end) if not ok then off("\101\115\112"); off("\101\115\112\070\105\116"); for
p in pairs(tags) do dropTag(p) end; warn("\091\076\045\086\093\032\101\115\112\058\032" .. tostring(err)); notify("\069\083\080\032\101\114\114\111\114\058\032"
.. tostring(err)) end end) end local function setEsp(kind, value, text) show[kind] = value startEsp() if text then notify(text) end end function C.esp(a)
local what = (a and a[1] or ""):lower() if what:sub(1, 3) == "\110\112\099" then return C.npcesp() end if what:sub(1, 4) == "\105\116\101\109" then return
C.itemesp() end setEsp("\112\108\097\121\101\114\115", true, "\080\108\097\121\101\114\032\069\083\080\032\111\110") end function C.noesp() setEsp("\112\108\097\121\101\114\115",
false) end function C.npcesp() setEsp("\110\112\099\115", true, "\078\080\067\032\069\083\080\032\111\110") end function C.unnpcesp() setEsp("\110\112\099\115",
false) end function C.itemesp() setEsp("\105\116\101\109\115", true, "\073\116\101\109\032\069\083\080\032\111\110") end function C.unitemesp() setEsp("\105\116\101\109\115",
false) end function C.nochams() all("\076\086\099\104\097\109\115", unmark) end function C.chams() C.nochams(); all("\076\086\099\104\097\109\115", mark)
end function C.locate(a) local p = find(a[1]) if p then unmark(p, "\076\086\108\111\099"); mark(p, "\076\086\108\111\099") end end function C.unlocate(a)
if a[1] then local p = find(a[1]) if p then unmark(p, "\076\086\108\111\099") end else all("\076\086\108\111\099", unmark) end end local function see(t)
for _, p in ipairs(workspace:GetDescendants()) do if p:IsA("\066\097\115\101\080\097\114\116") and not (p.Parent and p.Parent:FindFirstChildOfClass("\072\117\109\097\110\111\105\100"))
then p.LocalTransparencyModifier = t end end end function C.xray() on.xr = true; see(0.6) end function C.unxray() on.xr = nil; see(0) end function C.fov(a)
cam().FieldOfView = num(a, 70) end function C.maxzoom(a) lp.CameraMaxZoomDistance = num(a, 128) end function C.minzoom(a) lp.CameraMinZoomDistance = num(a,
0.5) end function C.view(a) local c = pchar(a) if c then cam().CameraSubject = c:FindFirstChildOfClass("\072\117\109\097\110\111\105\100") end end function
C.unview() cam().CameraSubject = hum() end function C.unfreecam() off("\102\114\101\101\099\097\109") if on.froze and root() then root().Anchored = false
end on.froze = nil cam().CameraType = Enum.CameraType.Custom UIS.MouseBehavior = Enum.MouseBehavior.Default end function C.freecam(a) C.unfreecam() if
root() then root().Anchored = true; on.froze = true end cam().CameraType = Enum.CameraType.Scriptable local pos, s = cam().CFrame.Position, num(a, 50)
local rx, ry = cam().CFrame:ToOrientation() loop("\102\114\101\101\099\097\109", RunService.RenderStepped, function(dt) if UIS:IsMouseButtonPressed(Enum.UserInputType.MouseButton2)
then UIS.MouseBehavior = Enum.MouseBehavior.LockCurrentPosition local m = UIS:GetMouseDelta() rx, ry = math.clamp(rx - m.Y * 0.004, -1.5, 1.5), ry - m.X
* 0.004 else UIS.MouseBehavior = Enum.MouseBehavior.Default end local rot = CFrame.fromOrientation(rx, ry, 0) if not UIS:GetFocusedTextBox() then local
function k(x) return UIS:IsKeyDown(Enum.KeyCode[x]) and 1 or 0 end pos = pos + (rot.LookVector * (k("\087") - k("\083")) + rot.RightVector * (k("\068")
- k("\065")) + Vector3.yAxis * (k("\069") - k("\081"))) * s * dt end cam().CFrame = rot + pos end) end function C.fixcam() C.unfreecam(); C.unview(); cam().FieldOfView
= 70; lp.CameraMinZoomDistance = 0.5; lp.CameraMaxZoomDistance = 128 end function C.day() Lighting.ClockTime = 14 end function C.night() Lighting.ClockTime
= 0 end function C.time(a) Lighting.ClockTime = num(a, 14) end function C.brightness(a) Lighting.Brightness = num(a, 2) end function C.nofog() Lighting.FogEnd
= 1e5; for _, v in ipairs(Lighting:GetDescendants()) do if v:IsA("\065\116\109\111\115\112\104\101\114\101") then v.Density = 0 end end end function C.fullbright()
C.day(); Lighting.Brightness, Lighting.GlobalShadows = 2, false; Lighting.Ambient, Lighting.OutdoorAmbient = Color3.fromRGB(150, 150, 150), Color3.fromRGB(150,
150, 150) end function C.restorelighting() for k, v in pairs(light0) do Lighting[k] = v end end local hiddenParts = {} function C.visible() for p, t in
pairs(hiddenParts) do p.Transparency = t end table.clear(hiddenParts) end function C.invisible() if not char() then return end for _, p in ipairs(char():GetDescendants())
do if (p:IsA("\066\097\115\101\080\097\114\116") or p:IsA("\068\101\099\097\108")) and hiddenParts[p] == nil then hiddenParts[p] = p.Transparency; p.Transparency
= 1 end end end function C.reset() if hum() then hum().Health = 0 end end function C.refresh() local r = root() if not r then return end local cf = r.CFrame
task.spawn(function() local c = lp.CharacterAdded:Wait(); c:WaitForChild("\072\117\109\097\110\111\105\100\082\111\111\116\080\097\114\116"); task.wait(0.2);
c:PivotTo(cf) end) C.reset() end function C.freeze(a) local c = pchar(a) if c and c.PrimaryPart then c.PrimaryPart.Anchored = true end end function C.thaw(a)
local c = pchar(a) if c and c.PrimaryPart then c.PrimaryPart.Anchored = false end end function C.equiptools() for _, t in ipairs(lp.Backpack:GetChildren())
do if t:IsA("\084\111\111\108") then t.Parent = char() end end end function C.unequiptools() if hum() then hum():UnequipTools() end end function C.droptools()
C.equiptools(); for _, t in ipairs(char():GetChildren()) do if t:IsA("\084\111\111\108") then t.Parent = workspace end end end function C.tools() local
l = {} for _, t in ipairs(lp.Backpack:GetChildren()) do l[#l + 1] = t.Name end notify(#l > 0 and table.concat(l, "\044\032") or "\078\111\032\116\111\111\108\115")
end function C.removehats() if hum() then for _, h in ipairs(hum():GetAccessories()) do h:Destroy() end end end function C.btools() for i = 2, 4 do local
b = Instance.new("\072\111\112\112\101\114\066\105\110"); b.BinType, b.Parent = i, lp.Backpack end end local EMOTES = { dance = {507771019, 182435998},
dance2 = {507776043, 182436842}, dance3 = {507777268, 182436935}, wave = {507770239, 128777973}, point = {507770453, 128853357}, cheer = {507770677, 129423030},
laugh = {507770818, 129423131}} function C.undance() off("\101\109\111\116\101\083\116\111\112") if emote then emote:Stop(0.2); emote = nil end end function
C.emote(a) local h = hum() if not h then return end local name = (a[1] or "\119\097\118\101"):lower() C.undance() local ids = EMOTES[name] local animator
= h:FindFirstChildOfClass("\065\110\105\109\097\116\111\114") if (ids or name:match("\094\037\100\043\036")) and animator then local id = ids and ids[h.RigType
== Enum.HumanoidRigType.R15 and 1 or 2] local track if not id then local ok, played, t = pcall(function() return h:PlayEmoteAndGetAnimTrackById(tonumber(name))
end) if ok and played then track = t end end if not track then local an = Instance.new("\065\110\105\109\097\116\105\111\110"); an.AnimationId = "\114\098\120\097\115\115\101\116\105\100\058\047\047"
.. (id or name) track = animator:LoadAnimation(an) track.Priority = Enum.AnimationPriority.Action track.Looped = name:find("\100\097\110\099\101") ~= nil
track:Play(0.2) end emote = track else local ok, played, t = pcall(function() return h:PlayEmote(a[1]) end) if not (ok and played) then notify("\078\111\032\101\109\111\116\101\032\099\097\108\108\101\100\032"
.. name .. "\046\032\084\114\121\032\100\097\110\099\101\044\032\100\097\110\099\101\050\044\032\100\097\110\099\101\051\044\032\119\097\118\101\044\032\112\111\105\110\116\044\032\099\104\101\101\114\032\111\114\032\108\097\117\103\104")
return end emote = t end loop("\101\109\111\116\101\083\116\111\112", RunService.Heartbeat, function() local q = hum() if not on.flyV and (not q or q.MoveDirection.Magnitude
> 0 or q.Jump) then C.undance() end end) end function C.dance(a) C.emote({EMOTES[a[1] or ""] and a[1] or "\100\097\110\099\101" .. ({"", "\050", "\051"})[math.random(3)]})
end function C.rejoin() TS:TeleportToPlaceInstance(game.PlaceId, game.JobId, lp) end function C.serverhop() TS:Teleport(game.PlaceId, lp) end function
C.jobid() if setclipboard then setclipboard(game.JobId) end notify(game.JobId) end function C.serverinfo() notify("\080\108\097\099\101\032" .. game.PlaceId
.. "\044\032" .. #Players:GetPlayers() .. "\032\112\108\097\121\101\114\115\044\032\117\112\032" .. math.floor(workspace.DistributedGameTime / 60) .. "\032\109\105\110")
end function C.age(a) local p = find(a[1]) or lp notify(p.Name .. "\058\032" .. p.AccountAge .. "\032\100\097\121\115") end function C.userid(a) local
p = find(a[1]) or lp notify(p.Name .. "\058\032" .. p.UserId) end function C.inspect(a) local p = find(a[1]) or lp game:GetService("\071\117\105\083\101\114\118\105\099\101"):InspectPlayerFromUserId(p.UserId)
end function C.antiafk() loop("\097\102\107", lp.Idled, function() local vu = game:GetService("\086\105\114\116\117\097\108\085\115\101\114"); vu:CaptureController();
vu:ClickButton2(Vector2.new()) end) notify("\065\110\116\105\032\105\100\108\101\032\111\110") end function C.console() game:GetService("\083\116\097\114\116\101\114\071\117\105"):SetCore("\068\101\118\067\111\110\115\111\108\101\086\105\115\105\098\108\101",
true) end local cmdGui local group = 1 local cmdPos local function closeCmds(animate) off("\099\109\100\115\084\104\101\109\101"); off("\099\109\100\115\068\114\097\103");
off("\099\109\100\115\068\114\111\112") local old = cmdGui cmdGui = nil if not old then return end local win = old:FindFirstChildOfClass("\070\114\097\109\101")
local sc = win and win:FindFirstChildOfClass("\085\073\083\099\097\108\101") if animate and S.anim and sc then tw(sc, 0.22, {Scale = K * 0.82}, Enum.EasingStyle.Back,
Enum.EasingDirection.In) tw(win, 0.22, {Position = win.Position + UDim2.fromOffset(0, 40)}, Enum.EasingStyle.Quad, Enum.EasingDirection.In) task.delay(0.22
/ S.speed, function() old:Destroy() end) else old:Destroy() end end local function skin() return table.concat({S.mode, S.glass, S.accent, tostring(S.hue),
S.round, S.islCol, S.res, math.floor(K * 100)}, "\124") end local function openCmds(query, animate) closeCmds() local light = S.mode == "\108\105\103\104\116"
local bg = col("\098\103"):Lerp(light and Color3.fromRGB(150, 162, 192) or Color3.new(0, 0, 0), light and 0.1 or 0.28):Lerp(Color3.new(1, 1, 1), light
and 0.125 or 0.04) local ink, sub, bt = col("\116\101\120\116"), col("\115\117\098"), WT[S.glass] if S.islCol == 2 then bt = bt + 0.18 elseif S.islCol
== 3 then bg = (ACC[S.accent][2] or Color3.fromRGB(240, 240, 244)):Lerp(Color3.new(1, 1, 1), 0.125) ink, bt = Color3.fromRGB(10, 10, 12), 0 sub = ink:Lerp(bg,
0.35) end bt = math.clamp(bt, 0, 0.45) local function round(o, r) mk("\085\073\067\111\114\110\101\114", {CornerRadius = UDim.new(0, math.floor(r * RAD[S.round]))},
o) end local function card(o, r, tr) o.BackgroundColor3, o.BackgroundTransparency = ink, tr; round(o, r) end cmdGui = mk("\083\099\114\101\101\110\071\117\105",
{Name = "\076\086\099\109\100\115", ResetOnSpawn = false, DisplayOrder = 1000}, gui.Parent) local GROUPS = {{"\065\108\108"}, {"\077\111\118\101", "\102\108\121\032\110\111\099\108\105\112\032\099\108\105\112\032\115\119\105\109\032\115\112\101\101\100\032\106\117\109\112\032\103\114\097\118\105\116\121\032\115\105\116\032\108\097\121\032\115\116\117\110\032\115\112\105\110\032\102\108\111\097\116\032\116\114\105\112\032\097\110\099\104\111\114\032\114\111\116\097\116\032\104\105\112\032\115\108\111\112\101\032\118\101\108\111\099\105\116\121\032\112\108\097\116\102\111\114\109"},
{"\084\101\108\101\112\111\114\116", "\103\111\116\111\032\098\114\105\110\103\032\116\112\032\119\097\108\107\032\119\097\121\112\111\105\110\116\032\102\111\108\108\111\119\032\111\102\102\115\101\116\032\116\104\114\117"},
{"\086\105\115\117\097\108", "\101\115\112\032\099\104\097\109\115\032\120\114\097\121\032\108\111\099\097\116\101\032\102\111\118\032\122\111\111\109\032\099\097\109\032\118\105\101\119\032\100\097\121\032\110\105\103\104\116\032\116\105\109\101\032\098\114\105\103\104\116\032\102\111\103\032\108\105\103\104\116\032\097\109\098\105\101\110\116\032\115\104\097\100\111\119\032\103\117\105"},
{"\070\117\110", "\100\097\110\099\101\032\101\109\111\116\101\032\097\110\105\109\032\104\097\116\032\116\111\111\108\032\115\116\097\114\101\032\104\101\097\100\115\105\116\032\105\110\118\105\115\105\098\108\101\032\118\105\115\105\098\108\101"}}
local tall = math.min(500, cam().ViewportSize.Y * 0.78 / K) local win = mk("\070\114\097\109\101", {AnchorPoint = Vector2.new(0.5, 0.5), Position = cmdPos
or UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(580, tall), BackgroundColor3 = bg, BackgroundTransparency = bt, Active = true}, cmdGui) round(win,
22) local rim = mk("\085\073\083\116\114\111\107\101", {Color = Color3.new(1, 1, 1), Thickness = 1.5}, win) mk("\085\073\071\114\097\100\105\101\110\116",
{Rotation = 90, Color = ColorSequence.new(ink), Transparency = NumberSequence.new(0.55, 0.92)}, rim) local scale = mk("\085\073\083\099\097\108\101", {Scale
= animate and K * 0.88 or K}, win) if animate then local home = win.Position win.Position = home + UDim2.fromOffset(0, -46) tw(win, 0.5, {Position = home})
tw(scale, 0.45, {Scale = K}, Enum.EasingStyle.Back) end local sheen = mk("\070\114\097\109\101", {Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(1,
1, 1), BackgroundTransparency = 0}, win) round(sheen, 22) mk("\085\073\071\114\097\100\105\101\110\116", {Rotation = 65, Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0,
0.91), NumberSequenceKeypoint.new(0.4, 1), NumberSequenceKeypoint.new(1, 1)})}, sheen) local grip = mk("\070\114\097\109\101", {Size = UDim2.new(1, -56,
0, 56), Active = true}, win) local from, start grip.InputBegan:Connect(function(i) if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType
== Enum.UserInputType.Touch then from, start = i.Position, win.Position end end) loop("\099\109\100\115\068\114\097\103", UIS.InputChanged, function(i)
if from and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then local m = i.Position - from win.Position
= start + UDim2.fromOffset(m.X, m.Y) cmdPos = win.Position end end) loop("\099\109\100\115\068\114\111\112", UIS.InputEnded, function(i) if i.UserInputType
== Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then from = nil end end) local rule = mk("\070\114\097\109\101", {Position
= UDim2.fromOffset(16, 138), Size = UDim2.new(1, -32, 0, 1), BackgroundColor3 = ink, BackgroundTransparency = 0.82, ClipsDescendants = true}, win) local
glint = mk("\070\114\097\109\101", {Position = UDim2.fromScale(-0.3, 0), Size = UDim2.fromScale(0.3, 1), BackgroundColor3 = ink, BackgroundTransparency
= 0}, rule) mk("\085\073\071\114\097\100\105\101\110\116", {Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.5,
0), NumberSequenceKeypoint.new(1, 1)})}, glint) if S.anim then game:GetService("\084\119\101\101\110\083\101\114\118\105\099\101"):Create(glint, TweenInfo.new(2.2
/ S.speed, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1), {Position = UDim2.fromScale(1, 0)}):Play() end local names = table.clone(CMDS) table.sort(names)
local function label(parent, pos, size, font, ts, colour, t) return mk("\084\101\120\116\076\097\098\101\108", {Position = pos, Size = size, Font = font,
TextSize = ts, TextColor3 = colour, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, Text = t}, parent) end local badge
= mk("\070\114\097\109\101", {Position = UDim2.fromOffset(16, 14), Size = UDim2.fromOffset(36, 36), BackgroundColor3 = ink, BackgroundTransparency = 0},
win) round(badge, 11) label(badge, UDim2.new(), UDim2.fromScale(1, 1), FB, 20, bg, "\059").TextXAlignment = Enum.TextXAlignment.Center label(win, UDim2.fromOffset(62,
14), UDim2.new(1, -120, 0, 20), FB, 17, ink, "\067\111\109\109\097\110\100\115") local count = label(win, UDim2.fromOffset(62, 34), UDim2.new(1, -120,
0, 16), FM, 12, sub, "") local x = mk("\084\101\120\116\066\117\116\116\111\110", {Position = UDim2.new(1, -46, 0, 16), Size = UDim2.fromOffset(30, 30),
Font = FB, TextSize = 13, Text = "\088", TextColor3 = ink}, win) card(x, 15, 0.9) x.MouseButton1Click:Connect(function() closeCmds(true) end) local search
= mk("\084\101\120\116\066\111\120", {Position = UDim2.fromOffset(16, 62), Size = UDim2.new(1, -32, 0, 36), Font = FM, TextSize = 14, Text = query, PlaceholderText
= "\083\101\097\114\099\104\032\099\111\109\109\097\110\100\115\046\046\046", ClearTextOnFocus = false, TextColor3 = ink, PlaceholderColor3 = sub, TextXAlignment
= Enum.TextXAlignment.Left}, win) card(search, 18, 0.91) mk("\085\073\080\097\100\100\105\110\103", {PaddingLeft = UDim.new(0, 16), PaddingRight = UDim.new(0,
16)}, search) local tabs = mk("\070\114\097\109\101", {Position = UDim2.fromOffset(16, 106), Size = UDim2.new(1, -32, 0, 26)}, win) mk("\085\073\076\105\115\116\076\097\121\111\117\116",
{FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder}, tabs) local list = mk("\083\099\114\111\108\108\105\110\103\070\114\097\109\101",
{Position = UDim2.fromOffset(16, 142), Size = UDim2.new(1, -26, 1, -154), ScrollBarThickness = 3, ScrollBarImageColor3 = sub, CanvasSize = UDim2.new(),
AutomaticCanvasSize = Enum.AutomaticSize.Y}, win) mk("\085\073\071\114\105\100\076\097\121\111\117\116", {CellSize = UDim2.new(0.5, -12, 0, 48), CellPadding
= UDim2.fromOffset(8, 8), SortOrder = Enum.SortOrder.LayoutOrder}, list) mk("\085\073\080\097\100\100\105\110\103", {PaddingTop = UDim.new(0, 5), PaddingLeft
= UDim.new(0, 6), PaddingBottom = UDim.new(0, 5)}, list) local rows = {} for n, name in ipairs(names) do local row = mk("\070\114\097\109\101", {Name =
"\099" .. n, LayoutOrder = n}, list) card(row, 12, 0.94) local grow = mk("\085\073\083\099\097\108\101", {}, row) local line = mk("\085\073\083\116\114\111\107\101",
{Color = ink, Transparency = 0.9}, row) local mark = mk("\070\114\097\109\101", {AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 8, 0.5, 0),
Size = UDim2.fromOffset(3, 14), BackgroundColor3 = ink, BackgroundTransparency = 0.6}, row) round(mark, 2) label(row, UDim2.fromOffset(19, 7), UDim2.new(1,
-27, 0, 18), FB, 13, ink, "\059" .. name) label(row, UDim2.fromOffset(19, 25), UDim2.new(1, -27, 0, 15), FM, 11, sub, DESC[name] or "") row.MouseEnter:Connect(function()
tw(grow, 0.25, {Scale = 1.035}, Enum.EasingStyle.Back); tw(row, 0.2, {BackgroundTransparency = 0.85}); tw(line, 0.2, {Transparency = 0.5}); tw(mark, 0.25,
{Size = UDim2.fromOffset(3, 30), BackgroundTransparency = 0}) end) row.MouseLeave:Connect(function() tw(grow, 0.3, {Scale = 1}); tw(row, 0.3, {BackgroundTransparency
= 0.94}); tw(line, 0.3, {Transparency = 0.9}); tw(mark, 0.3, {Size = UDim2.fromOffset(3, 14), BackgroundTransparency = 0.6}) end) rows[row] = {name, (name
.. "\032" .. (DESC[name] or "")):lower(), grow, n} end local chips = {} local function cascade() if not S.anim then return end local shown = {} for _,
e in pairs(rows) do shown[e[4]] = e end local i = 0 for n = 1, #names do local row = list:FindFirstChild("\099" .. n) if row and row.Visible and i < 16
then i = i + 1 local sc = shown[n][3] sc.Scale = 0.6 task.delay(0.022 * i / S.speed, function() if sc.Parent then tw(sc, 0.35, {Scale = 1}, Enum.EasingStyle.Back)
end end) end end end local function filter() local q, total = search.Text:lower(), 0 for row, e in pairs(rows) do local fits = not GROUPS[group][2] if
not fits then for key in GROUPS[group][2]:gmatch("\037\097\043") do if e[1]:find(key, 1, true) then fits = true break end end end row.Visible = fits and
e[2]:find(q, 1, true) ~= nil if row.Visible then total = total + 1 end end count.Text = total .. "\032\111\102\032" .. #names .. "\032\032\194\183\032\032\116\121\112\101\032\059\032\116\104\101\110\032\116\104\101\032\110\097\109\101"
list.CanvasPosition = Vector2.zero for i, chip in ipairs(chips) do chip.BackgroundColor3 = ink tw(chip, 0.2, {BackgroundTransparency = i == group and 0
or 0.92}) chip.TextColor3 = i == group and bg or ink end end for i, g in ipairs(GROUPS) do local chip = mk("\084\101\120\116\066\117\116\116\111\110",
{LayoutOrder = i, Size = UDim2.fromOffset(i == 1 and 52 or 84, 26), Font = FB, TextSize = 12, Text = g[1], TextColor3 = ink}, tabs) card(chip, 13, 0.92)
chips[i] = chip local pop = mk("\085\073\083\099\097\108\101", {}, chip) chip.MouseEnter:Connect(function() tw(pop, 0.2, {Scale = 1.08}, Enum.EasingStyle.Back)
end) chip.MouseLeave:Connect(function() tw(pop, 0.25, {Scale = 1}) end) chip.MouseButton1Click:Connect(function() group = i; filter(); cascade() end) end
search:GetPropertyChangedSignal("\084\101\120\116"):Connect(filter) filter() if animate then cascade() end local last = skin() local checked = 0 loop("\099\109\100\115\084\104\101\109\101",
RunService.Heartbeat, function(dt) checked = checked + dt if checked < 0.25 then return end checked = 0 if skin() ~= last then openCmds(search.Text, false)
end end) end function C.cmds() if cmdGui and cmdGui.Parent then closeCmds(true) else openCmds("", true) end end C.cmd = C.cmds local function copy(v) if
setclipboard then setclipboard(tostring(v)) end notify(tostring(v)) end function C.togglefly(a) if on.fly then C.unfly() else C.fly(a) end end function
C.togglenoclip() if on.noclip then C.clip() else C.noclip() end end function C.uninfjump() off("\106\117\109\112") end function C.jump() if hum() then
hum():ChangeState(Enum.HumanoidStateType.Jumping) end end function C.hipheight(a) if hum() then hum().HipHeight = num(a, 2) end end function C.maxslopeangle(a)
if hum() then hum().MaxSlopeAngle = num(a, 89) end end function C.anchor() if root() then root().Anchored = true end end function C.unanchor() if root()
then root().Anchored = false end end function C.norotate() if hum() then hum().AutoRotate = false end end function C.autorotate() if hum() then hum().AutoRotate
= true end end function C.trip() if hum() then hum():ChangeState(Enum.HumanoidStateType.FallingDown); root().AssemblyLinearVelocity = root().CFrame.LookVector
* 30 end end function C.breakvelocity() if root() then root().AssemblyLinearVelocity, root().AssemblyAngularVelocity = Vector3.zero, Vector3.zero end end
function C.walktopos(a) local x, y, z = tonumber(a[1]), tonumber(a[2]), tonumber(a[3]) if x and y and z and hum() then hum():MoveTo(Vector3.new(x, y, z))
end end function C.unwalkto() off("\102\111\108\108\111\119") end function C.tweengoto(a) local c = pchar(a) if c and root() then game:GetService("\084\119\101\101\110\083\101\114\118\105\099\101"):Create(root(),
TweenInfo.new(1), {CFrame = c:GetPivot() * CFrame.new(0, 0, 3)}):Play() end end local function where() local v = root().Position return math.round(v.X)
.. "\032" .. math.round(v.Y) .. "\032" .. math.round(v.Z) end function C.getpos() notify(where()) end function C.copypos() copy(where()) end local died,
spawnAt local function watch(c) local h = c:WaitForChild("\072\117\109\097\110\111\105\100", 10) if h then h.Died:Connect(function() if h.RootPart then
died = h.RootPart.CFrame end end) end if spawnAt then task.wait(0.2); c:PivotTo(spawnAt) end end if char() then task.spawn(watch, char()) end on.watch
= lp.CharacterAdded:Connect(watch) function C.flashback() if died then goTo(died) end end function C.spawnpoint() if root() then spawnAt = root().CFrame;
notify("\083\112\097\119\110\032\115\101\116") end end function C.nospawnpoint() spawnAt = nil end function C.antivoid() local low = workspace.FallenPartsDestroyHeight
+ 40 loop("\118\111\105\100", RunService.Stepped, function() local r = root() if r and r.Position.Y < low then r.AssemblyLinearVelocity = Vector3.new(0,
300, 0) end end) end function C.unantivoid() off("\118\111\105\100") end function C.firstp() lp.CameraMode = Enum.CameraMode.LockFirstPerson end function
C.thirdp() lp.CameraMode = Enum.CameraMode.Classic end function C.loopfullbright() loop("\098\114\105\103\104\116", RunService.RenderStepped, function()
C.fullbright() end) end function C.unloopfullbright() off("\098\114\105\103\104\116"); C.restorelighting() end function C.nolight() if root() then local
l = root():FindFirstChild("\076\086\108\105\103\104\116") if l then l:Destroy() end end end function C.light(a) C.nolight() if root() then local l = Instance.new("\080\111\105\110\116\076\105\103\104\116");
l.Name, l.Range, l.Brightness, l.Parent = "\076\086\108\105\103\104\116", num(a, 30), 3, root() end end function C.noface() local h = char() and char():FindFirstChild("\072\101\097\100")
local f = h and h:FindFirstChild("\102\097\099\101") if f then f:Destroy() end end function C.volume(a) UserSettings():GetService("\085\115\101\114\071\097\109\101\083\101\116\116\105\110\103\115").MasterVolume
= math.clamp(num(a, 5), 0, 10) / 10 end function C.norender() RunService:Set3dRenderingEnabled(false) end function C.render() RunService:Set3dRenderingEnabled(true)
end function C.hitboxes() getRbxSettings():GetService("\082\101\110\100\101\114\083\101\116\116\105\110\103\115").ShowBoundingBoxes = true end function
C.unhitboxes() getRbxSettings():GetService("\082\101\110\100\101\114\083\101\116\116\105\110\103\115").ShowBoundingBoxes = false end function C.ping()
notify(math.round(lp:GetNetworkPing() * 1000) .. "\032\109\115") end function C.copyname(a) copy((find(a[1]) or lp).Name) end function C.copyid(a) copy((find(a[1])
or lp).UserId) end function C.placeid() copy(game.PlaceId) end function C.gameid() copy(game.GameId) end function C.creatorid() notify("\067\114\101\097\116\111\114\032"
.. game.CreatorId) end function C.screenshot() game:GetService("\067\111\114\101\071\117\105"):TakeScreenshot() end function C.record() game:GetService("\067\111\114\101\071\117\105"):ToggleRecording()
end function C.togglefs() game:GetService("\071\117\105\083\101\114\118\105\099\101"):ToggleFullscreen() end function C.chat(a) game:GetService("\084\101\120\116\067\104\097\116\083\101\114\118\105\099\101").TextChannels.RBXGeneral:SendAsync(table.concat(a,
"\032")) end function C.exit() game:Shutdown() end local flinging function C.unfling() flinging = nil end local function findTarget(n) n = n:lower() for
_, p in ipairs(Players:GetPlayers()) do if p ~= lp and p.Character and (p.Name:lower():sub(1, #n) == n or p.DisplayName:lower():sub(1, #n) == n) then return
p.Character end end for _, d in ipairs(workspace:GetDescendants()) do if d:IsA("\072\117\109\097\110\111\105\100") and d.Parent ~= char() and d.Parent.Name:lower():sub(1,
#n) == n then return d.Parent end end end function C.fling(a) local n = table.concat(a, "\032") local c if n == "" then local best = 80 for _, d in ipairs(workspace:GetDescendants())
do local t = d:IsA("\072\117\109\097\110\111\105\100") and d.Parent ~= char() and d.Health > 0 and d.Parent:FindFirstChild("\072\117\109\097\110\111\105\100\082\111\111\116\080\097\114\116")
if t and root() and (t.Position - root().Position).Magnitude < best then best, c = (t.Position - root().Position).Magnitude, d.Parent end end else c =
findTarget(n) end if not c then notify(n == "" and "\078\111\116\104\105\110\103\032\099\108\111\115\101\032\101\110\111\117\103\104\032\116\111\032\102\108\105\110\103"
or ("\078\111\098\111\100\121\032\099\097\108\108\101\100\032" .. n)) return end local remote = game:GetService("\082\101\112\108\105\099\097\116\101\100\083\116\111\114\097\103\101"):FindFirstChild("\076\086\070\108\105\110\103")
if remote then remote:FireServer(c) notify("\070\108\117\110\103\032" .. c.Name) return end local troot = c:FindFirstChild("\072\117\109\097\110\111\105\100\082\111\111\116\080\097\114\116")
if not troot or troot.Anchored then notify(c.Name .. "\032\105\115\032\097\110\099\104\111\114\101\100\044\032\105\116\032\099\097\110\110\111\116\032\109\111\118\101")
return end local r, h = root(), hum() if not r or flinging then return end C.clip() local token = {} flinging = token local home, began, i = r.CFrame,
os.clock(), 0 local spin = Instance.new("\066\111\100\121\065\110\103\117\108\097\114\086\101\108\111\099\105\116\121") spin.MaxTorque, spin.P, spin.AngularVelocity,
spin.Parent = Vector3.one * 9e9, 9e9, Vector3.new(0, 9e4, 0), r h:SetStateEnabled(Enum.HumanoidStateType.Seated, false) local heavy = {} for _, q in ipairs(char():GetDescendants())
do if q:IsA("\066\097\115\101\080\097\114\116") then heavy[q] = q.CustomPhysicalProperties or false q.CustomPhysicalProperties = PhysicalProperties.new(100,
0.3, 0.5) end end local offsets = {Vector3.new(0, 0.5, 0), Vector3.new(0, -0.5, 0), Vector3.new(1.5, 0, 0), Vector3.new(-1.5, 0, 0), Vector3.new(0, 0,
1.5), Vector3.new(0, 0, -1.5)} while flinging == token and os.clock() - began < 3 and r.Parent do local t = c:FindFirstChild("\072\117\109\097\110\111\105\100\082\111\111\116\080\097\114\116")
if not t or t.AssemblyLinearVelocity.Magnitude > 250 then break end i = i % #offsets + 1 r.CFrame = CFrame.new(t.Position + offsets[i] + t.AssemblyLinearVelocity
* 0.15) * r.CFrame.Rotation r.AssemblyLinearVelocity = Vector3.new(9e4, 9e5, 9e4) RunService.Heartbeat:Wait() end spin:Destroy() for q, old in pairs(heavy)
do q.CustomPhysicalProperties = old or nil end for _ = 1, 30 do if not r.Parent then break end r.CFrame = home r.AssemblyLinearVelocity, r.AssemblyAngularVelocity
= Vector3.zero, Vector3.zero RunService.Heartbeat:Wait() end if h.Parent then h:SetStateEnabled(Enum.HumanoidStateType.Seated, true) h:ChangeState(Enum.HumanoidStateType.GettingUp)
end flinging = nil notify(troot.Parent and (troot.Position - home.Position).Magnitude > 60 and ("\070\108\117\110\103\032" .. c.Name) or (c.Name .. "\032\100\105\100\032\110\111\116\032\109\111\118\101\044\032\099\104\101\099\107\032\099\111\108\108\105\115\105\111\110\115\032\097\114\101\032\111\110"))
end local walkToken function C.unwalkfling() if not walkToken then return end walkToken = nil C.clip() end function C.walkfling() C.unwalkfling() local
token = {} walkToken = token C.noclip() local nudge = 0.1 while walkToken == token do RunService.Heartbeat:Wait() local r = root() if r and walkToken ==
token then local v = r.AssemblyLinearVelocity r.AssemblyLinearVelocity = v * 1e4 + Vector3.new(0, 1e4, 0) RunService.RenderStepped:Wait() if r.Parent then
r.AssemblyLinearVelocity = v end RunService.Stepped:Wait() if r.Parent then r.AssemblyLinearVelocity = v + Vector3.new(0, nudge, 0); nudge = -nudge end
end end end function C.unorbit() off("\111\114\098\105\116") end function C.orbit(a) local _, p = pchar(a) if not p then return end local radius, angle
= num({a[2]}, 8), 0 loop("\111\114\098\105\116", RunService.Heartbeat, function(dt) local c, r = p.Character, root() if not c or not r then return end
angle = angle + dt * 2.5 local mid = c:GetPivot().Position r.CFrame = CFrame.lookAt(mid + Vector3.new(math.cos(angle) * radius, 1, math.sin(angle) * radius),
mid) r.AssemblyLinearVelocity = Vector3.zero end) end function C.unantifling() off("\097\110\116\105\102\108\105\110\103") end function C.antifling() loop("\097\110\116\105\102\108\105\110\103",
RunService.Stepped, function() for _, p in ipairs(Players:GetPlayers()) do if p ~= lp and p.Character then for _, q in ipairs(p.Character:GetChildren())
do if q:IsA("\066\097\115\101\080\097\114\116") then q.CanCollide = false end end end end end) end function C.nearest() local best, dist for _, p in ipairs(Players:GetPlayers())
do local c = p ~= lp and p.Character if c and root() then local d = (c:GetPivot().Position - root().Position).Magnitude if not dist or d < dist then best,
dist = c, d end end end if best then goTo(best:GetPivot() * CFrame.new(0, 0, 3)) else notify("\078\111\098\111\100\121\032\101\108\115\101\032\105\115\032\104\101\114\101")
end end function C.unantiafk() off("\097\102\107") end local Run, GuiS = RunService, game:GetService("\083\116\097\114\116\101\114\071\117\105") local
function stopKey(k) return function() off(k) end end local function every(k, f) loop(k, Run.Heartbeat, f) end function C.loopspeed(a) local n = num(a,
50) every("\108\115\112\101\101\100", function() if hum() then hum().WalkSpeed = n end end) end function C.unloopspeed() off("\108\115\112\101\101\100");
if hum() then hum().WalkSpeed = 16 end end function C.loopjumppower(a) local n = num(a, 100) every("\108\106\117\109\112", function() if hum() then hum().UseJumpPower
= true; hum().JumpPower = n end end) end function C.unloopjumppower() off("\108\106\117\109\112"); if hum() then hum().JumpPower = 50 end end function
C.flyjump() loop("\102\106\117\109\112", UIS.JumpRequest, function() local r = root() if r then r.AssemblyLinearVelocity = Vector3.new(r.AssemblyLinearVelocity.X,
50, r.AssemblyLinearVelocity.Z) end end) end C.unflyjump = stopKey("\102\106\117\109\112") function C.autojump() every("\097\106\117\109\112", function()
local r = root() if not r then return end local q = RaycastParams.new(); q.FilterDescendantsInstances = {char()} if hum().MoveDirection.Magnitude > 0 and
workspace:Raycast(r.Position - Vector3.yAxis, hum().MoveDirection * 3, q) then hum().Jump = true end end) end C.unautojump = stopKey("\097\106\117\109\112")
function C.nosit() if hum() then hum():SetStateEnabled(Enum.HumanoidStateType.Seated, false) end end function C.unnosit() if hum() then hum():SetStateEnabled(Enum.HumanoidStateType.Seated,
true) end end function C.headsit(a) local _, p = pchar(a) if not p or not hum() then return end hum().Sit = true every("\104\115\105\116", function() local
head = p.Character and p.Character:FindFirstChild("\072\101\097\100") if head and root() and hum().Sit then root().CFrame = head.CFrame * CFrame.new(0,
1.6, 0.4) else off("\104\115\105\116") end end) end C.unheadsit = stopKey("\104\115\105\116") function C.stareat(a) local _, p = pchar(a) if not p then
return end every("\115\116\097\114\101", function() local r, c = root(), p.Character if r and c then local t = c:GetPivot().Position; r.CFrame = CFrame.lookAt(r.Position,
Vector3.new(t.X, r.Position.Y, t.Z)) end end) end C.unstareat = stopKey("\115\116\097\114\101") function C.pulsetp(a) local c = pchar(a) if c and root()
then local home = root().CFrame; goTo(c:GetPivot()); task.wait(num({a[2]}, 1)); goTo(home) end end function C.mousetp() goTo(CFrame.new(lp:GetMouse().Hit.Position
+ Vector3.new(0, 3, 0))) end function C.gotocam() goTo(cam().CFrame) end function C.lookat(a) local c = pchar(a) if c then cam().CFrame = CFrame.lookAt(cam().CFrame.Position,
c:GetPivot().Position) end end function C.respawn() C.reset() end local function parts(name, f) name = table.concat(name, "\032"):lower() for _, q in ipairs(workspace:GetDescendants())
do if q:IsA("\066\097\115\101\080\097\114\116") and q.Name:lower() == name then f(q) end end end function C.gotopart(a) local done; parts(a, function(q)
if not done then done = true; goTo(q.CFrame + Vector3.new(0, 4, 0)) end end) end function C.bringpart(a) if root() then parts(a, function(q) q.CFrame =
root().CFrame end) end end function C.delete(a) if #a > 0 then parts(a, function(q) q:Destroy() end) end end local marked = {} function C.unpartesp() for
_, h in ipairs(marked) do h:Destroy() end table.clear(marked) end function C.partesp(a) parts(a, function(q) local b = Instance.new("\066\111\120\072\097\110\100\108\101\065\100\111\114\110\109\101\110\116");
b.Adornee, b.Size, b.AlwaysOnTop, b.ZIndex = q, q.Size, true, 5 b.Transparency, b.Color3, b.Parent = 0.6, Color3.new(1, 1, 1), q; marked[#marked + 1] =
b end) end local shown = {} function C.invisparts() for _, q in ipairs(workspace:GetDescendants()) do if q:IsA("\066\097\115\101\080\097\114\116") and
q.Transparency == 1 then shown[q] = true; q.Transparency = 0.5 end end end function C.uninvisparts() for q in pairs(shown) do q.Transparency = 1 end table.clear(shown)
end function C.lockws() for _, q in ipairs(workspace:GetDescendants()) do if q:IsA("\066\097\115\101\080\097\114\116") then q.Locked = true end end end
function C.unlockws() for _, q in ipairs(workspace:GetDescendants()) do if q:IsA("\066\097\115\101\080\097\114\116") then q.Locked = false end end end
function C.globalshadows() Lighting.GlobalShadows = true end function C.unglobalshadows() Lighting.GlobalShadows = false end function C.ambient(a) local
c = Color3.fromRGB(num(a, 128), num({a[2]}, 128), num({a[3]}, 128)); Lighting.Ambient, Lighting.OutdoorAmbient = c, c end function C.dncycle(a) local n
= num(a, 1) every("\100\110", function(dt) Lighting.ClockTime = (Lighting.ClockTime + dt * n) % 24 end) end C.undncycle = stopKey("\100\110") function
C.destroyheight(a) workspace.FallenPartsDestroyHeight = num(a, -500) end local hidden = {} function C.hideguis() for _, g in ipairs(lp.PlayerGui:GetChildren())
do if g:IsA("\083\099\114\101\101\110\071\117\105") and g ~= gui and g.Enabled then hidden[g] = true; g.Enabled = false end end end function C.unhideguis()
for g in pairs(hidden) do g.Enabled = true end table.clear(hidden) end local CORE = {inventory = "\066\097\099\107\112\097\099\107", playerlist = "\080\108\097\121\101\114\076\105\115\116",
chat = "\067\104\097\116", emotes = "\069\109\111\116\101\115\077\101\110\117", health = "\072\101\097\108\116\104", all = "\065\108\108"} local function
core(a, v) local k = CORE[(a[1] or ""):lower()] if k then GuiS:SetCoreGuiEnabled(Enum.CoreGuiType[k], v) else notify("\105\110\118\101\110\116\111\114\121\044\032\112\108\097\121\101\114\108\105\115\116\044\032\099\104\097\116\044\032\101\109\111\116\101\115\044\032\104\101\097\108\116\104\032\111\114\032\097\108\108")
end end function C.enable(a) core(a, true) end function C.disable(a) core(a, false) end function C.notools() C.unequiptools(); lp.Backpack:ClearAllChildren()
end local function tracks() local an = hum() and hum():FindFirstChildOfClass("\065\110\105\109\097\116\111\114") return an and an:GetPlayingAnimationTracks()
or {} end function C.animation(a) local id = (a[1] or ""):match("\037\100\043") if not id or not hum() then return end local an = Instance.new("\065\110\105\109\097\116\105\111\110");
an.AnimationId = "\114\098\120\097\115\115\101\116\105\100\058\047\047" .. id hum():FindFirstChildOfClass("\065\110\105\109\097\116\111\114"):LoadAnimation(an):Play()
end function C.stopanims() for _, t in ipairs(tracks()) do t:Stop() end end function C.animspeed(a) for _, t in ipairs(tracks()) do t:AdjustSpeed(num(a,
1)) end end function C.freezeanims() C.animspeed({0}) end function C.unfreezeanims() C.animspeed({1}) end function C.togglexray() if on.xr then C.unxray()
else C.xray() end end function C.toggleswim() if on.swim then C.unswim() else C.swim() end end function C.togglefloat() if on.pad then C.unfloat() else
C.float() end end function C.joindate(a) local p = find(a[1]) or lp notify(p.Name .. "\032\106\111\105\110\101\100\032" .. os.date("\037\100\047\037\109\047\037\089",
os.time() - p.AccountAge * 86400)) end local function stunt(x, z, length, tuck) if not on.flyV then notify("\083\116\097\114\116\032\102\108\121\105\110\103\032\102\105\114\115\116\032\040\059\102\108\121\041")
return end if not trick then trick = {start = os.clock(), x = x, z = z, length = length, tuck = tuck} end end function C.roll() stunt(0, -1, 0.7, 0.25)
end function C.leftroll() stunt(0, 1, 0.7, 0.25) end function C.frontflip() stunt(-1, 0, 0.8, 1) end function C.backflip() stunt(1, 0, 0.8, 1) end function
C.dash(a) local r = root() if r then goTo(char():GetPivot() + cam().CFrame.LookVector * num(a, 30)) end end function C.up(a) if root() then goTo(char():GetPivot()
+ Vector3.new(0, num(a, 20), 0)) end end function C.down(a) if root() then goTo(char():GetPivot() - Vector3.new(0, num(a, 20), 0)) end end function C.back()
if lastSpot then goTo(lastSpot) else notify("\089\111\117\032\104\097\118\101\032\110\111\116\032\116\101\108\101\112\111\114\116\101\100\032\121\101\116")
end end function C.sunrise() Lighting.ClockTime = 6.3 end function C.sunset() Lighting.ClockTime = 17.8 end function C.midnight() Lighting.ClockTime =
0 end local zoom0 function C.zoom(a) zoom0 = zoom0 or cam().FieldOfView; game:GetService("\084\119\101\101\110\083\101\114\118\105\099\101"):Create(cam(),
TweenInfo.new(0.35), {FieldOfView = math.clamp(num(a, 30), 5, 120)}):Play() end function C.unzoom() if zoom0 then game:GetService("\084\119\101\101\110\083\101\114\118\105\099\101"):Create(cam(),
TweenInfo.new(0.35), {FieldOfView = zoom0}):Play(); zoom0 = nil end end function C.untrail() for _, o in ipairs(on.trail or {}) do o:Destroy() end on.trail
= nil end function C.trail() C.untrail() local r = root() if not r then return end local a0, a1, t = Instance.new("\065\116\116\097\099\104\109\101\110\116"),
Instance.new("\065\116\116\097\099\104\109\101\110\116"), Instance.new("\084\114\097\105\108") a0.Position, a1.Position = Vector3.new(0, 1.2, 0), Vector3.new(0,
-1.2, 0) a0.Parent, a1.Parent = r, r t.Attachment0, t.Attachment1, t.Lifetime, t.LightEmission = a0, a1, 0.6, 1 t.Transparency = NumberSequence.new(0.2,
1) t.Parent = r on.trail = {t, a0, a1} end local painted = {} function C.unrainbow() off("\114\097\105\110\098\111\119") for part, colour in pairs(painted)
do part.Color = colour end table.clear(painted) end function C.rainbow() loop("\114\097\105\110\098\111\119", RunService.Heartbeat, function() if not char()
then return end local colour = Color3.fromHSV(os.clock() * 0.15 % 1, 0.7, 1) for _, part in ipairs(char():GetDescendants()) do if part:IsA("\066\097\115\101\080\097\114\116")
then painted[part] = painted[part] or part.Color; part.Color = colour end end end) end function C.unhud() off("\104\117\100"); if on.hudText then on.hudText:Destroy();
on.hudText = nil end end function C.hud() C.unhud() local t = mk("\084\101\120\116\076\097\098\101\108", {Font = Enum.Font.Code, TextSize = 14, TextColor3
= Color3.new(1, 1, 1), BackgroundColor3 = Color3.new(0, 0, 0), BackgroundTransparency = 0.45, AnchorPoint = Vector2.new(0, 1), Position = UDim2.new(0,
12, 1, -12), Size = UDim2.fromOffset(330, 28)}, gui) on.hudText = t local frames, since = 0, os.clock() loop("\104\117\100", RunService.RenderStepped,
function() frames = frames + 1 local gap = os.clock() - since if gap < 0.25 then return end local r = root() t.Text = ("\037\100\032\102\112\115\032\124\032\037\100\032\109\115\032\124\032\037\100\032\115\116\117\100\115\047\115\032\124\032\037\115"):format(frames
/ gap, lp:GetNetworkPing() * 1000, r and r.AssemblyLinearVelocity.Magnitude or 0, r and where() or "\045") frames, since = 0, os.clock() end) end function
C.clock() notify(os.date("\037\072\058\037\077\032\032\037\100\047\037\109\047\037\089")) end function C.players() notify(#Players:GetPlayers() .. "\032\047\032"
.. Players.MaxPlayers .. "\032\112\108\097\121\101\114\115") end C._used = {} ;(function() local function add(name, desc, f) C[name] = f if not DESC[name]
then CMDS[#CMDS + 1] = name; DESC[name] = desc end end local function undoable(name, get, set) local run, saved = C[name], nil C[name] = function(a) if
saved == nil then saved = get() end run(a) end add("\117\110" .. name, "\085\110\100\111\032\059" .. name, function() if saved ~= nil then set(saved);
saved = nil end end) end local function prop(obj, key) return function() local o = obj() return o and o[key] end, function(v) local o = obj() if o then
o[key] = v end end end local function me() return lp end local function world() return workspace end local function light() return Lighting end undoable("\115\112\101\101\100",
prop(hum, "\087\097\108\107\083\112\101\101\100")) undoable("\106\117\109\112\112\111\119\101\114", prop(hum, "\074\117\109\112\080\111\119\101\114"))
undoable("\104\105\112\104\101\105\103\104\116", prop(hum, "\072\105\112\072\101\105\103\104\116")) undoable("\109\097\120\115\108\111\112\101\097\110\103\108\101",
prop(hum, "\077\097\120\083\108\111\112\101\065\110\103\108\101")) undoable("\103\114\097\118\105\116\121", prop(world, "\071\114\097\118\105\116\121"))
undoable("\100\101\115\116\114\111\121\104\101\105\103\104\116", prop(world, "\070\097\108\108\101\110\080\097\114\116\115\068\101\115\116\114\111\121\072\101\105\103\104\116"))
undoable("\102\111\118", prop(cam, "\070\105\101\108\100\079\102\086\105\101\119")) undoable("\109\097\120\122\111\111\109", prop(me, "\067\097\109\101\114\097\077\097\120\090\111\111\109\068\105\115\116\097\110\099\101"))
undoable("\109\105\110\122\111\111\109", prop(me, "\067\097\109\101\114\097\077\105\110\090\111\111\109\068\105\115\116\097\110\099\101")) undoable("\102\105\114\115\116\112",
prop(me, "\067\097\109\101\114\097\077\111\100\101")) undoable("\098\114\105\103\104\116\110\101\115\115", prop(light, "\066\114\105\103\104\116\110\101\115\115"))
for _, n in ipairs({"\100\097\121", "\110\105\103\104\116", "\116\105\109\101", "\115\117\110\114\105\115\101", "\115\117\110\115\101\116", "\109\105\100\110\105\103\104\116"})
do undoable(n, prop(light, "\067\108\111\099\107\084\105\109\101")) end undoable("\097\109\098\105\101\110\116", function() return {Lighting.Ambient, Lighting.OutdoorAmbient}
end, function(v) Lighting.Ambient, Lighting.OutdoorAmbient = v[1], v[2] end) undoable("\118\111\108\117\109\101", function() return UserSettings():GetService("\085\115\101\114\071\097\109\101\083\101\116\116\105\110\103\115").MasterVolume
end, function(v) UserSettings():GetService("\085\115\101\114\071\097\109\101\083\101\116\116\105\110\103\115").MasterVolume = v end) local function normalLight()
off("\098\114\105\103\104\116") for _, k in ipairs({"\065\109\098\105\101\110\116", "\079\117\116\100\111\111\114\065\109\098\105\101\110\116", "\066\114\105\103\104\116\110\101\115\115",
"\067\108\111\099\107\084\105\109\101", "\071\108\111\098\097\108\083\104\097\100\111\119\115"}) do Lighting[k] = light0[k] end end add("\117\110\102\117\108\108\098\114\105\103\104\116",
"\070\117\108\108\098\114\105\103\104\116\032\111\102\102", normalLight) C.unloopfullbright = normalLight local fog, run = nil, C.nofog C.nofog = function()
if not fog then fog = {FogEnd = Lighting.FogEnd, air = {}} for _, v in ipairs(Lighting:GetDescendants()) do if v:IsA("\065\116\109\111\115\112\104\101\114\101")
then fog.air[v] = v.Density end end end run() end add("\117\110\110\111\102\111\103", "\066\114\105\110\103\032\116\104\101\032\102\111\103\032\098\097\099\107",
function() if not fog then return end Lighting.FogEnd = fog.FogEnd for v, d in pairs(fog.air) do v.Density = d end fog = nil end) local restore = C.restorelighting
C.restorelighting = function() off("\098\114\105\103\104\116"); off("\100\110"); C.unnofog(); restore() end add("\117\110\102\108\121\115\112\101\101\100",
"\078\111\114\109\097\108\032\102\108\121\032\115\112\101\101\100", function() setSpeed(6) end) add("\117\110\110\111\099\108\105\112", "\067\111\108\108\105\100\101\032\097\103\097\105\110",
C.clip) add("\117\110\105\110\118\105\115\105\098\108\101", "\083\104\111\119\032\099\104\097\114\097\099\116\101\114", C.visible) add("\117\110\102\114\101\101\122\101",
"\085\110\102\114\101\101\122\101\032\097\032\112\108\097\121\101\114", C.thaw) add("\117\110\115\105\116", "\083\116\097\110\100\032\117\112", function()
if hum() then hum().Sit = false; hum().Jump = true end end) add("\117\110\108\097\121", "\071\101\116\032\117\112", C.unsit) add("\117\110\116\112\116\111\111\108",
"\082\101\109\111\118\101\032\116\104\101\032\084\080\032\116\111\111\108", function() for _, from in ipairs({lp.Backpack, char()}) do for _, t in ipairs(from:GetChildren())
do if t:IsA("\084\111\111\108") and t.Name == "\084\080\032\084\111\111\108" then t:Destroy() end end end end) add("\117\110\099\108\105\099\107\116\112",
"\067\108\105\099\107\032\116\101\108\101\112\111\114\116\032\111\102\102", function() off("\099\108\105\099\107"); on.click = nil end) add("\117\110\110\111\114\111\116\097\116\101",
"\084\117\114\110\032\110\111\114\109\097\108\108\121", C.autorotate) add("\117\110\115\112\097\119\110\112\111\105\110\116", "\078\111\114\109\097\108\032\115\112\097\119\110",
C.nospawnpoint) add("\117\110\108\105\103\104\116", "\082\101\109\111\118\101\032\103\108\111\119", C.nolight) add("\117\110\110\111\114\101\110\100\101\114",
"\068\114\097\119\032\051\068\032\097\103\097\105\110", C.render) add("\117\110\101\109\111\116\101", "\083\116\111\112\032\116\104\101\032\101\109\111\116\101",
C.undance) add("\117\110\097\110\105\109\097\116\105\111\110", "\083\116\111\112\032\097\110\105\109\097\116\105\111\110\115", C.stopanims) add("\117\110\097\110\105\109\115\112\101\101\100",
"\078\111\114\109\097\108\032\097\110\105\109\097\116\105\111\110\032\115\112\101\101\100", function() C.animspeed({1}) end) local face, noface = nil,
C.noface C.noface = function() local h = char() and char():FindFirstChild("\072\101\097\100") local f = h and h:FindFirstChild("\102\097\099\101") if f
then face = f:Clone() end noface() end add("\117\110\110\111\102\097\099\101", "\080\117\116\032\116\104\101\032\102\097\099\101\032\098\097\099\107",
function() local h = char() and char():FindFirstChild("\072\101\097\100") if face and h and not h:FindFirstChild("\102\097\099\101") then face:Clone().Parent
= h end end) add("\102\112\115", "\083\101\116\032\116\104\101\032\102\114\097\109\101\032\099\097\112\032\040\049\056\048\041", function(a) if not setfpscap
then notify("\089\111\117\114\032\101\120\101\099\117\116\111\114\032\104\097\115\032\110\111\032\115\101\116\102\112\115\099\097\112\046\032\085\115\101\032\082\111\098\108\111\120\032\083\101\116\116\105\110\103\115\032\062\032\077\097\120\105\109\117\109\032\070\114\097\109\101\032\082\097\116\101")
return end local n = math.clamp(tonumber(a and a[1]) or 180, 30, 360) setfpscap(n); notify("\070\114\097\109\101\032\099\097\112\032" .. n) end) add("\117\110\102\112\115",
"\066\097\099\107\032\116\111\032\054\048\032\102\112\115", function() if setfpscap then setfpscap(60) end end) local made = {} local function thing(name,
desc, undo, start, stop) local function clear() if made[name] then stop(made[name]); made[name] = nil end end add(name, desc, function(a) clear(); made[name]
= start(a or {}) end) add("\117\110" .. name, undo, clear) end local function destroy(o) o:Destroy() end local function cut(c) c:Disconnect() end thing("\115\112\114\105\110\116",
"\072\111\108\100\032\083\104\105\102\116\032\116\111\032\114\117\110", "\083\112\114\105\110\116\032\111\102\102", function(a) local fast, normal = num(a,
32), nil return RunService.Heartbeat:Connect(function() local h = hum() if not h then return end if UIS:IsKeyDown(Enum.KeyCode.LeftShift) then normal =
normal or h.WalkSpeed; h.WalkSpeed = fast elseif normal then h.WalkSpeed, normal = normal, nil end end) end, function(c) c:Disconnect() end) thing("\100\111\117\098\108\101\106\117\109\112",
"\074\117\109\112\032\097\103\097\105\110\032\109\105\100\045\097\105\114", "\068\111\117\098\108\101\032\106\117\109\112\032\111\102\102", function()
local ready = true return UIS.JumpRequest:Connect(function() local h = hum() if not h then return end if h.FloorMaterial ~= Enum.Material.Air then ready
= true elseif ready and h.RootPart.AssemblyLinearVelocity.Y < 10 then ready = false; h:ChangeState(Enum.HumanoidStateType.Jumping) end end) end, cut) thing("\109\111\111\110\106\117\109\112",
"\076\111\119\032\103\114\097\118\105\116\121", "\078\111\114\109\097\108\032\103\114\097\118\105\116\121", function() local old = workspace.Gravity; workspace.Gravity
= 40; return {old} end, function(v) workspace.Gravity = v[1] end) thing("\115\117\112\101\114\106\117\109\112", "\074\117\109\112\032\118\101\114\121\032\104\105\103\104",
"\078\111\114\109\097\108\032\106\117\109\112", function(a) local h = hum() if not h then return end local old = {h, h.UseJumpPower, h.JumpPower} h.UseJumpPower,
h.JumpPower = true, num(a, 120) return old end, function(o) if o[1].Parent then o[1].UseJumpPower, o[1].JumpPower = o[2], o[3] end end) local function
effect(name, desc, class, props) thing(name, desc, "\082\101\109\111\118\101\032\059" .. name, function() local e = Instance.new(class) for k, v in pairs(props)
do e[k] = v end e.Parent = Lighting return e end, destroy) end effect("\103\114\101\121\115\099\097\108\101", "\066\108\097\099\107\032\097\110\100\032\119\104\105\116\101\032\115\099\114\101\101\110",
"\067\111\108\111\114\067\111\114\114\101\099\116\105\111\110\069\102\102\101\099\116", {Saturation = -1}) effect("\118\105\118\105\100", "\082\105\099\104\101\114\032\099\111\108\111\117\114\115",
"\067\111\108\111\114\067\111\114\114\101\099\116\105\111\110\069\102\102\101\099\116", {Saturation = 0.45, Contrast = 0.12}) effect("\098\108\117\114",
"\066\108\117\114\032\116\104\101\032\115\099\114\101\101\110", "\066\108\117\114\069\102\102\101\099\116", {Size = 14}) effect("\098\108\111\111\109",
"\083\111\102\116\032\103\108\111\119", "\066\108\111\111\109\069\102\102\101\099\116", {Intensity = 0.8, Size = 28, Threshold = 1}) for _, e in ipairs({{"\115\112\097\114\107\108\101\115",
"\083\112\097\114\107\108\101\115", "\083\112\097\114\107\108\101\032\111\110\032\121\111\117"}, {"\102\105\114\101", "\070\105\114\101", "\070\105\114\101\032\101\102\102\101\099\116\032\111\110\032\121\111\117"},
{"\115\109\111\107\101", "\083\109\111\107\101", "\083\109\111\107\101\032\101\102\102\101\099\116\032\111\110\032\121\111\117"}}) do thing(e[1], e[3],
"\082\101\109\111\118\101\032\059" .. e[1], function() local r = root() if not r then return end local o = Instance.new(e[2]); o.Parent = r return o end,
destroy) end thing("\099\114\111\115\115\104\097\105\114", "\068\111\116\032\105\110\032\116\104\101\032\109\105\100\100\108\101", "\082\101\109\111\118\101\032\116\104\101\032\100\111\116",
function() local d = mk("\070\114\097\109\101", {AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(5,
5), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0}, gui) mk("\085\073\067\111\114\110\101\114", {CornerRadius = UDim.new(1, 0)}, d) return
d end, destroy) thing("\099\105\110\101\109\097\116\105\099", "\077\111\118\105\101\032\098\108\097\099\107\032\098\097\114\115", "\082\101\109\111\118\101\032\116\104\101\032\098\097\114\115",
function() local bars = {} for i = 0, 1 do bars[i + 1] = mk("\070\114\097\109\101", {AnchorPoint = Vector2.new(0, i), Position = UDim2.fromScale(0, i),
Size = UDim2.fromScale(1, 0.11), BackgroundColor3 = Color3.new(0, 0, 0), BorderSizePixel = 0}, gui) end return bars end, function(b) b[1]:Destroy(); b[2]:Destroy()
end) for _, name in ipairs({"\119\097\118\101", "\112\111\105\110\116", "\099\104\101\101\114", "\108\097\117\103\104"}) do add(name, "\069\109\111\116\101\058\032"
.. name, function() C.emote({name}) end) end gui.Destroying:Connect(function() for name in pairs(made) do pcall(C["\117\110" .. name]) end end) add("\117\110\101\115\112",
"\065\108\108\032\069\083\080\032\111\102\102", function() C.noesp(); C.unnpcesp(); C.unitemesp() end) add("\117\110\097\108\108", "\084\117\114\110\032\101\118\101\114\121\116\104\105\110\103\032\111\102\102",
function() local names = {} for n in pairs(C._used) do names[#names + 1] = n end table.clear(C._used) local other = {noclip = "\099\108\105\112", togglenoclip
= "\099\108\105\112", togglefly = "\117\110\102\108\121", togglexray = "\117\110\120\114\097\121", toggleswim = "\117\110\115\119\105\109", togglefloat
= "\117\110\102\108\111\097\116", chams = "\110\111\099\104\097\109\115", faster = "\117\110\102\108\121\115\112\101\101\100", slower = "\117\110\102\108\121\115\112\101\101\100",
loopgoto = "\117\110\108\111\111\112\103\111\116\111", walkto = "\117\110\119\097\108\107\116\111", loopfullbright = "\117\110\102\117\108\108\098\114\105\103\104\116",
invisible = "\118\105\115\105\098\108\101"} for _, n in ipairs(names) do local f = C[other[n] or ("\117\110" .. n)] if f and n:sub(1, 2) ~= "\117\110"
and n ~= "\102\114\101\101\122\101" and n ~= "\103\108\111\098\097\108\115\104\097\100\111\119\115" then pcall(f, {}) end end notify("\069\118\101\114\121\116\104\105\110\103\032\111\102\102")
end) end)() gui.Destroying:Connect(function() closeCmds() pcall(C.untrail); pcall(C.unrainbow); pcall(C.unhud); pcall(C.unzoom) if on.swim then pcall(C.unswim)
end if on.xr then pcall(C.unxray) end pcall(C.visible) for _, k in ipairs({"\117\110\100\097\110\099\101", "\117\110\112\097\114\116\101\115\112", "\117\110\102\108\105\110\103",
"\117\110\119\097\108\107\102\108\105\110\103", "\117\110\111\114\098\105\116", "\117\110\102\108\121", "\117\110\102\114\101\101\099\097\109", "\117\110\102\108\111\097\116",
"\117\110\115\112\105\110", "\110\111\101\115\112", "\117\110\110\112\099\101\115\112", "\117\110\105\116\101\109\101\115\112", "\110\111\099\104\097\109\115",
"\099\108\105\112"}) do pcall(C[k]) end for k, v in pairs(on) do if typeof(v) == "\082\066\088\083\099\114\105\112\116\067\111\110\110\101\099\116\105\111\110"
then v:Disconnect() end on[k] = nil end end) return function(name, text) local f = C[ALIAS[name] or name] if not f then notify("\059" .. name .. "\032\105\115\032\110\111\116\032\097\118\097\105\108\097\098\108\101")
return false end C._used[ALIAS[name] or name] = true local a = {} for word in (text:match("\094\037\083\043\037\115\043\040\046\045\041\037\115\042\036")
or ""):gmatch("\037\083\043") do a[#a + 1] = word end task.spawn(function() local ok, err = pcall(f, a) if not ok then warn("\091\076\045\086\093\032\059"
.. name .. "\058\032" .. tostring(err)); notify("\059" .. name .. "\032\102\097\105\108\101\100\044\032\115\101\101\032\099\111\110\115\111\108\101") end
end) return true end end)() SR.cmd = RUN local ROWS = 6 local root = mk("\070\114\097\109\101", {Position = UDim2.new(0.5, 0, 0, 0), Size = UDim2.fromOffset(0,
0), ZIndex = 290, Visible = false}, gui) local shape = mk("\070\114\097\109\101", {Size = UDim2.fromOffset(0, 0), ZIndex = 1}, root) local badge = mk("\070\114\097\109\101",
{ZIndex = 3}, root) local badgeC = corner(badge, 10) local badgeT = mk("\084\101\120\116\076\097\098\101\108", {Text = "\059", Font = FB, Size = UDim2.fromScale(1,
1), ZIndex = 4}, badge) local ghost = mk("\084\101\120\116\076\097\098\101\108", {Text = "", Font = FM, TextXAlignment = Enum.TextXAlignment.Left, ZIndex
= 3}, root) local box = mk("\084\101\120\116\066\111\120", {Text = "", PlaceholderText = "\084\121\112\101\032\097\032\099\111\109\109\097\110\100\046\046\046",
ClearTextOnFocus = false, Font = FM, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 4}, root) local hint = mk("\084\101\120\116\076\097\098\101\108",
{Text = "\069\078\084\069\082", Font = FB, ZIndex = 3}, root) local hintC = corner(hint, 8) local drop = mk("\070\114\097\109\101", {ZIndex = 2, Visible
= false, ClipsDescendants = true}, root) local dropC = corner(drop, 18) local dropEdge = Instance.new("\085\073\083\116\114\111\107\101") dropEdge.Parent
= drop local pick = mk("\070\114\097\109\101", {ZIndex = 2}, drop) local pickC = corner(pick, 12) local pickBar = mk("\070\114\097\109\101", {AnchorPoint
= Vector2.new(0, 0.5), Position = UDim2.new(0, 6, 0.5, 0), ZIndex = 3}, pick) pill(pickBar) local cols, rows, found = {}, {}, {} local bg, ink, accent
= Color3.new(), Color3.new(1, 1, 1), Color3.new(1, 1, 1) local amt, vel, target, sel, count, flash = 0, 0, 0, 1, 0, 0 local lastKey, conn local pop, typing,
openedAt = 0, 0, 0 local dropH = 0 local function rowH() return math.floor(38 * K) end local top = 0 local track = mk("\084\101\120\116\066\117\116\116\111\110",
{Text = "", AutoButtonColor = false, ZIndex = 6, Visible = false}, drop) local thumb = mk("\070\114\097\109\101", {ZIndex = 7}, track) pill(track); pill(thumb)
local shownTop = 0 local function bar(instant) local total = #found track.Visible = total > ROWS if total <= ROWS then return end local size = math.max(ROWS
/ total, 0.1) local props = {Size = UDim2.fromScale(1, size), Position = UDim2.fromScale(0, (1 - size) * top / (total - ROWS))} if instant or not S.anim
then thumb.Size, thumb.Position = props.Size, props.Position else tw(thumb, 0.28, props) end end local function glide(step) if not S.anim or step == 0
then return end local off = math.clamp(step, -2, 2) * rowH() * 0.6 for i, r in ipairs(rows) do local y = 6 + (i - 1) * rowH() r.b.Position = UDim2.fromOffset(6,
y + off) r.name.TextTransparency = 0.6 tw(r.b, 0.3, {Position = UDim2.fromOffset(6, y)}) tw(r.name, 0.3, {TextTransparency = 0}) end end local function
paint() for i, r in ipairs(rows) do local c = found[top + i] r.b.Visible = c ~= nil if c then r.name.Text, r.desc.Text = "\059" .. c, DESC[c] end end end
local function choose(i, instant) if #found == 0 then return end sel = (i - 1) % #found + 1 top = math.clamp(top, math.max(sel - ROWS, 0), sel - 1) paint()
if instant then shownTop = top end glide(top - shownTop) shownTop = top bar(instant) local pos = UDim2.fromOffset(6, 6 + (sel - top - 1) * rowH()) if instant
then pick.Position = pos else tw(pick, 0.28, {Position = pos}) end for n, r in ipairs(rows) do tw(r.name, 0.25, {Position = UDim2.fromOffset(n == sel -
top and 26 or 18, 0)}) r.desc.TextTransparency = n == sel - top and 0.15 or 0.5 end end for i = 1, ROWS do local b = mk("\084\101\120\116\066\117\116\116\111\110",
{Text = "", ZIndex = 4, Visible = false}, drop) local name = mk("\084\101\120\116\076\097\098\101\108", {Font = FB, TextXAlignment = Enum.TextXAlignment.Left,
ZIndex = 4}, b) local desc = mk("\084\101\120\116\076\097\098\101\108", {Font = FM, TextXAlignment = Enum.TextXAlignment.Right, ZIndex = 4}, b) b.MouseEnter:Connect(function()
choose(top + i) end) b.MouseButton1Click:Connect(function() local c = found[top + i] if not c then return end box.Text = c box:CaptureFocus() box.CursorPosition
= #box.Text + 1 end) rows[i] = {b = b, name = name, desc = desc} end local pools = {fill = {}, fillArc = {}, line = {}, lineArc = {}} local used = {} local
function take(kind) local n = (used[kind] or 0) + 1 used[kind] = n local p = pools[kind][n] if not p then local z = (kind == "\108\105\110\101" or kind
== "\108\105\110\101\065\114\099") and 2 or 1 p = {f = mk("\070\114\097\109\101", {ZIndex = z}, shape)} if kind == "\102\105\108\108\065\114\099" or kind
== "\108\105\110\101\065\114\099" then p.f.ClipsDescendants = true p.c = mk("\070\114\097\109\101", {ZIndex = z}, p.f) pill(p.c) p.s = Instance.new("\085\073\083\116\114\111\107\101")
p.s.Parent = p.c end pools[kind][n] = p end p.f.Visible = true return p end local function theme() local light = S.mode == "\108\105\103\104\116" local
acc = ACC[S.accent][2] local bt = WT[S.glass] bg = col("\098\103"):Lerp(light and Color3.fromRGB(150, 162, 192) or Color3.new(0, 0, 0), light and 0.1 or
0.28):Lerp(Color3.new(1, 1, 1), light and 0.125 or 0.04) ink = col("\116\101\120\116") accent = ink if S.islCol == 2 then bt = math.min(0.6, bt + 0.18)
elseif S.islCol == 3 then bg = (acc or Color3.fromRGB(240, 240, 244)):Lerp(Color3.new(1, 1, 1), 0.125) ink, accent, bt = Color3.fromRGB(10, 10, 12), Color3.fromRGB(10,
10, 12), 0 end return bg, math.clamp(bt, 0, 0.6) end local outline = {n = 0, W = 0} local function build() local view = workspace.CurrentCamera.ViewportSize
local near = island.Visible and island.Position.Y.Offset > -20 local iw, ih, itop, rad = 0, 0, 14, 0 if near then iw, ih, itop = island.AbsoluteSize.X,
island.AbsoluteSize.Y, island.Position.Y.Offset local c = island:FindFirstChildOfClass("\085\073\067\111\114\110\101\114") rad = math.min((c and c.CornerRadius.Offset
or 22) * K, iw / 2, ih / 2) end local key = table.concat({math.floor(iw), math.floor(ih), math.floor(itop), math.floor(view.X), tostring(near), math.floor(amt
* 500), count, S.mode, S.glass, S.accent, tostring(S.hue), S.round, S.islCol, S.res, math.floor(K * 100), math.floor(dropH)}, "\124") if key == lastKey
then return end lastKey = key local back, fillT = theme() local round = RAD[S.round] local line = math.max(1, math.floor(2 * RQ[S.res].line + 0.5)) local
gap, inputH = 8 * K, math.floor(50 * K) local half, rr = iw / 2 + gap, rad + gap local full = math.min(math.max(520 * K, iw + 200 * K), view.X - 20) local
start = near and (iw + 2 * gap + 30 * K) or 110 * K local W = math.floor(math.clamp(start + (full - start) * amt, 40, view.X - 8) / 2) * 2 local low =
near and (itop + ih + gap) or 14 local arm = near and (low - rr) or 14 local bottom = low + inputH local R = math.min(math.floor(22 * K * round), inputH
/ 2) local show = math.clamp(amt * 2.5, 0, 1) local function round1(v) return math.floor(v + 0.5) end local h = W / 2 low, R = round1(low), round1(R) bottom
= low + inputH local hf, nr = 0, 0 if near then hf, nr = math.min(round1(half), h), round1(rr) end nr = math.min(nr, hf) arm = low - nr local Rt = math.max(0,
math.min(R, h - hf)) table.clear(used) local fa = 1 - (1 - fillT) * show local function fill(x0, y0, x1, y1) if x1 <= x0 or y1 <= y0 then return end local
p = take("\102\105\108\108") p.f.Position, p.f.Size = UDim2.fromOffset(x0, y0), UDim2.fromOffset(x1 - x0, y1 - y0) p.f.BackgroundColor3, p.f.BackgroundTransparency
= back, fa end local function quad(kind, x0, y0, x1, y1, cx, cy, r, thick) if x1 <= x0 or y1 <= y0 then return nil end local p = take(kind) p.f.Position,
p.f.Size = UDim2.fromOffset(x0, y0), UDim2.fromOffset(x1 - x0, y1 - y0) p.c.Position, p.c.Size = UDim2.fromOffset(cx - r - x0, cy - r - y0), UDim2.fromOffset(r
* 2, r * 2) p.s.Thickness = thick p.x = (x0 + x1) / 2 return p end local function disc(x0, y0, x1, y1, cx, cy, r) local p = quad("\102\105\108\108\065\114\099",
x0, y0, x1, y1, cx, cy, r, 0) if p then p.s.Enabled = false; p.c.BackgroundColor3, p.c.BackgroundTransparency = back, fa end end local function hollow(x0,
y0, x1, y1, cx, cy, r) local p = quad("\102\105\108\108\065\114\099", x0, y0, x1, y1, cx, cy, r, r) if p then p.s.Enabled = true; p.s.Color, p.s.Transparency
= back, fa; p.c.BackgroundTransparency = 1 end end local function arc(x0, y0, x1, y1, cx, cy, r) local p = quad("\108\105\110\101\065\114\099", x0, y0,
x1, y1, cx, cy, math.max(r, 0), line) if p then p.s.Color = accent; p.c.BackgroundTransparency = 1 end end local function flat(x0, y0, x1, y1) local x
= x0 while x < x1 and y1 > y0 do local w = math.min(10, x1 - x) local p = take("\108\105\110\101") p.f.Position, p.f.Size = UDim2.fromOffset(x, y0), UDim2.fromOffset(w,
y1 - y0) p.f.BackgroundColor3 = accent p.x = x + w / 2 x = x + w end end disc(-h, arm, -h + Rt, arm + Rt, -h + Rt, arm + Rt, Rt) disc(h - Rt, arm, h, arm
+ Rt, h - Rt, arm + Rt, Rt) disc(-h, bottom - R, -h + R, bottom, -h + R, bottom - R, R) disc(h - R, bottom - R, h, bottom, h - R, bottom - R, R) fill(-h,
arm + Rt, -h + R, bottom - R) fill(h - R, arm + Rt, h, bottom - R) fill(-h + Rt, arm, -h + R, arm + Rt) fill(h - R, arm, h - Rt, arm + Rt) fill(-h + R,
arm, -hf, bottom) fill(hf, arm, h - R, bottom) hollow(-hf, arm, -hf + nr, low, -hf + nr, arm, nr) hollow(hf - nr, arm, hf, low, hf - nr, arm, nr) fill(math.max(-hf,
-h + R), low, math.min(hf, h - R), bottom) arc(-h, arm, -h + Rt, arm + Rt, -h + Rt, arm + Rt, Rt - line) arc(h - Rt, arm, h, arm + Rt, h - Rt, arm + Rt,
Rt - line) arc(-h, bottom - R, -h + R, bottom, -h + R, bottom - R, R - line) arc(h - R, bottom - R, h, bottom, h - R, bottom - R, R - line) if near and
nr > 0 then flat(-h + Rt, arm, -hf, arm + line) flat(hf, arm, h - Rt, arm + line) arc(-hf - line, arm, -hf + nr, low + line, -hf + nr, arm, nr) arc(hf
- nr, arm, hf + line, low + line, hf - nr, arm, nr) flat(-hf + nr, low, hf - nr, low + line) else flat(-h + Rt, arm, h - Rt, arm + line) end flat(-h +
R, bottom - line, h - R, bottom) flat(-h, arm + Rt, -h + line, bottom - R) flat(h - line, arm + Rt, h, bottom - R) for kind, pool in pairs(pools) do for
i = (used[kind] or 0) + 1, #pool do pool[i].f.Visible = false end end outline.W = W local text = 1 - math.clamp((amt - 0.55) * 2.4, 0, 1) local bs = math.floor(30
* K) badge.AnchorPoint = Vector2.new(0.5, 0.5) badge.Position, badge.Size = UDim2.fromOffset(-W / 2 + 14 * K + bs / 2, low + inputH / 2), UDim2.fromOffset(bs,
bs) badgeC.CornerRadius = UDim.new(0, 10 * K * round) badge.BackgroundColor3, badge.BackgroundTransparency = accent, 1 - (1 - text) * 0.9 badgeT.TextColor3,
badgeT.TextSize, badgeT.TextTransparency = back, math.floor(20 * K), text local hw = math.floor(58 * K) hint.Position, hint.Size = UDim2.fromOffset(W /
2 - hw - 14 * K, low + (inputH - 24 * K) / 2), UDim2.fromOffset(hw, 24 * K) hintC.CornerRadius = UDim.new(0, 8 * K * round) hint.BackgroundColor3, hint.BackgroundTransparency
= ink, 1 - (1 - text) * 0.1 hint.TextColor3, hint.TextSize, hint.TextTransparency = ink, math.floor(11 * K), math.max(text, 0.35) local bx = -W / 2 + 14
* K + bs + 12 * K local bwid = math.max(W / 2 - hw - 26 * K - bx, 10) for _, o in ipairs({box, ghost}) do o.Position, o.Size = UDim2.fromOffset(bx, low),
UDim2.fromOffset(bwid, inputH) o.TextSize = math.floor(16 * K) o.TextColor3 = ink end box.TextTransparency, ghost.TextTransparency = text, 1 - (1 - text)
* 0.35 box.PlaceholderColor3 = ink:Lerp(back, 0.45) local dw = W - 40 * K drop.Position = UDim2.fromOffset(-dw / 2, bottom + 8 * K) drop.Size = UDim2.fromOffset(dw,
dropH) drop.Visible = dropH > 2 and amt > 0.5 dropC.CornerRadius = UDim.new(0, 18 * K * round) drop.BackgroundColor3, drop.BackgroundTransparency = back,
fillT dropEdge.Color, dropEdge.Transparency, dropEdge.Thickness = accent, 0.6, line * 0.75 pick.Size = UDim2.new(1, -24, 0, rowH() - 2) track.Position,
track.Size = UDim2.new(1, -12, 0, 10), UDim2.new(0, 5, 1, -20) track.BackgroundColor3, track.BackgroundTransparency = ink, 0.85 thumb.BackgroundColor3,
thumb.BackgroundTransparency = accent, 0.15 pickC.CornerRadius = UDim.new(0, 12 * K * round) pick.BackgroundColor3, pick.BackgroundTransparency = accent,
0.86 pickBar.Size, pickBar.BackgroundColor3, pickBar.BackgroundTransparency = UDim2.fromOffset(3, rowH() * 0.45), accent, 0 for i, r in ipairs(rows) do
r.b.Position, r.b.Size = UDim2.fromOffset(6, 6 + (i - 1) * rowH()), UDim2.new(1, -24, 0, rowH() - 2) r.name.Size, r.name.TextSize, r.name.TextColor3 =
UDim2.new(0.5, 0, 1, 0), math.floor(14 * K), ink r.desc.Position, r.desc.Size = UDim2.new(0.4, 0, 0, 0), UDim2.new(0.6, -16, 1, 0) r.desc.TextSize, r.desc.TextColor3
= math.floor(12 * K), ink end end drop.InputChanged:Connect(function(i) if i.UserInputType == Enum.UserInputType.MouseWheel and #found > 0 then choose(math.clamp(sel
- (i.Position.Z > 0 and 1 or -1), 1, #found)) end end) for _, r in ipairs(rows) do r.b.InputChanged:Connect(function(i) if i.UserInputType == Enum.UserInputType.MouseWheel
and #found > 0 then choose(math.clamp(sel - (i.Position.Z > 0 and 1 or -1), 1, #found)) end end) end local dragging = false local function dragTo(y) if
#found <= ROWS then return end local f = math.clamp((y - track.AbsolutePosition.Y) / math.max(track.AbsoluteSize.Y, 1), 0, 1) local want = math.floor(f
* (#found - ROWS) + 0.5) if want ~= top then top = want choose(math.clamp(sel, top + 1, top + ROWS)) end end track.InputBegan:Connect(function(i) if i.UserInputType
== Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then dragging = true dragTo(i.Position.Y) end end) local moved = UIS.InputChanged:Connect(function(i)
if dragging and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then dragTo(i.Position.Y) end end)
local ended = UIS.InputEnded:Connect(function(i) if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
if dragging then dragging = false; box:CaptureFocus() end end end) gui.Destroying:Connect(function() moved:Disconnect(); ended:Disconnect() end) local
function ghostText() local q = box.Text:lower() local c = found[sel] ghost.Text = (q ~= "" and c and c:sub(1, #q) == q) and (box.Text .. c:sub(#q + 1))
or "" end local function suggest() local q = box.Text:lower():gsub("\094\059", ""):match("\094\037\083\042") local before = table.concat(found, "\044")
table.clear(found) for _, c in ipairs(CMDS) do if c:sub(1, #q) == q then found[#found + 1] = c end end local changed = before ~= table.concat(found, "\044")
count = math.min(#found, ROWS) if changed then top = 0 end for i, r in ipairs(rows) do local c = found[i] r.b.Visible = c ~= nil if c then r.name.Text,
r.desc.Text = "\059" .. found[top + i], DESC[found[top + i]] local c = found[top + i] if changed and S.anim then r.name.TextTransparency = 1 r.name.Position
= UDim2.fromOffset(46, 0) task.delay((i - 1) * 0.04 / S.speed, function() tw(r.name, 0.35, {TextTransparency = 0}) tw(r.name, 0.45, {Position = UDim2.fromOffset(i
== sel - top and 26 or 18, 0)}, Enum.EasingStyle.Back) end) else r.name.TextTransparency = 0 end end end pick.Visible = count > 0 bar(true) if changed
then choose(1, true) end ghostText() end local function hide() root.Visible = false if conn then conn:Disconnect(); conn = nil end end local function step(dt)
dt = math.min(dt, 1 / 30) local goalH = (target == 1 and count > 0) and (count * rowH() + 12) or 0 if S.anim then local d = dt * S.speed vel = vel + ((target
- amt) * 240 - vel * 25) * d amt = math.max(amt + vel * d, 0) dropH = dropH + (goalH - dropH) * math.min(1, d * 16) else amt, vel, dropH = target, 0, goalH
end if target == 0 and amt < 0.03 then hide() return end build() root.Position = UDim2.new(0.5, 0, 0, math.floor((math.min(amt, 1) - 1) * 22)) if S.anim
then pop = math.max(pop - dt * 3.5 * S.speed, 0) typing = math.max(typing - dt * 6 * S.speed, 0) local age = math.clamp((os.clock() - openedAt) * S.speed
/ 0.6, 0, 1) local bs = math.floor(30 * K) local size = bs * (1 + math.sin(pop * math.pi) * 0.3 + typing * 0.1) local hbs = bs / 2 local mid = UDim2.fromOffset(-outline.W
/ 2 + 14 * K + hbs, badge.Position.Y.Offset) badge.AnchorPoint = Vector2.new(0.5, 0.5) badge.Position, badge.Size = mid, UDim2.fromOffset(size, size) badge.Rotation
= (1 - age) ^ 3 * -180 + math.sin(pop * math.pi * 2) * 8 local beat = 1 + math.sin(os.clock() * 4) * 0.04 * (box.Text ~= "" and 1 or 0) hint.TextSize =
math.floor(11 * K * beat + flash * 3) pickBar.Size = UDim2.fromOffset(3, rowH() * (0.45 + 0.12 * math.sin(os.clock() * 5))) else badge.Rotation = 0 end
local alive = S.anim and not autoLite local W = outline.W local at = (os.clock() * 0.45 * S.speed % 1.4 - 0.2) * W flash = math.max(flash - dt * 2.2, 0)
local fade = math.clamp(amt * 2.5, 0, 1) local function lit(px) local glow = alive and math.max(0, 1 - math.abs(px - at) / (W * 0.16)) or 0 return math.min(1,
0.45 + 0.55 * glow + flash) * fade end for i = 1, used.line or 0 do local p = pools.line[i] p.f.BackgroundTransparency = 1 - lit(p.x + W / 2) end for i
= 1, used.lineArc or 0 do local p = pools.lineArc[i] p.s.Transparency = 1 - lit(p.x + W / 2) end end local function close() if target == 0 then return
end target = 0 box:ReleaseFocus() end local function open() target, lastKey = 1, nil openedAt, pop = os.clock(), 1 box.Text = "" suggest() choose(1, true)
root.Visible = true if not conn then amt, vel, dropH = 0, 0, 0 conn = RunService.RenderStepped:Connect(step) end step(0) task.defer(function() box:CaptureFocus()
box.Text = "" end) end box:GetPropertyChangedSignal("\084\101\120\116"):Connect(function() if box.Text:find("\t") then box.Text = found[sel] or box.Text:gsub("\t",
"") box.CursorPosition = #box.Text + 1 return end typing = 1 suggest() end) box.FocusLost:Connect(function(enter) if target == 0 then return end if enter
then local typed = box.Text:lower():gsub("\094\059", ""):match("\094\037\083\043") local fast = box.Text:lower():match("\094\059\063\037\115\042\102\108\121\037\115\042\115\112\101\101\100\037\115\042\040\037\100\043\041\037\115\042\036")
if fast then box.Text, typed = "\102\108\121\115\112\101\101\100\032" .. fast, "\102\108\121\115\112\101\101\100" end if typed and not DESC[typed] and
found[sel] then typed = found[sel] end if typed then flash, pop = 1, 1 RUN(typed, box.Text:gsub("\094\059", "")) end task.delay(S.anim and 0.18 / S.speed
or 0, close) else task.delay(0.2, function() if not box:IsFocused() and not dragging then close() end end) end end) local keys = UIS.InputBegan:Connect(function(i,
gpe) if target == 1 and box:IsFocused() then if i.KeyCode == Enum.KeyCode.Down then choose(sel + 1); ghostText() elseif i.KeyCode == Enum.KeyCode.Up then
choose(sel - 1); ghostText() end return end if gpe or i.KeyCode ~= Enum.KeyCode.Semicolon then return end if target == 1 then box:CaptureFocus() else open()
end end) local chat = lp.Chatted:Connect(function(msg) local low = msg:lower() if low == "\099\109\100" or low == "\099\109\100\115" then RUN("\099\109\100\115",
"\099\109\100\115") return end local n = low:match("\094\059\063\037\115\042\102\108\121\037\115\042\115\112\101\101\100\037\115\042\040\037\100\043\041\037\115\042\036")
if n then RUN("\102\108\121\115\112\101\101\100", "\102\108\121\115\112\101\101\100\032" .. n) return end local name = low:match("\094\059\040\037\097\043\041")
if name and DESC[name] then RUN(name, msg:sub(2)) end end) gui.Destroying:Connect(function() keys:Disconnect(); chat:Disconnect(); hide() end) end)() ISL.Y()
do local TextService = game:GetService("\084\101\120\116\083\101\114\118\105\099\101") local queue, showing = {}, false local closePreview local GOLDC
= Color3.fromRGB(245, 196, 70) local function popupY() if island.Visible then local top = minimized and 14 or island.Position.Y.Offset return math.max(14,
top + island.AbsoluteSize.Y + 18 * K) end return 14 end local function kickBar(power) local u = island.Visible and island:FindFirstChildOfClass("\085\073\083\099\097\108\101")
if not u or not S.anim then return end tw(u, 0.08, {Scale = K * (1 + 0.14 * power)}, Enum.EasingStyle.Quad) if minimized then tw(island, 0.08, {Position
= UDim2.new(0.5, 0, 0, 14 - 9 * power)}, Enum.EasingStyle.Quad) end task.delay(0.08 / S.speed, function() tw(u, 0.5, {Scale = K}, Enum.EasingStyle.Elastic)
if minimized then tw(island, 0.45, {Position = UDim2.new(0.5, 0, 0, 14)}, Enum.EasingStyle.Back) end end) end local function showPopup(m) local name =
tostring(m.name or "\065\100\109\105\110") local tag = ({owner = "\079\087\078\069\082", coowner = "\079\087\078\069\082", admin = "\065\068\077\073\078",
mod = "\077\079\068"})[m.role] or "\065\068\077\073\078" local gold = m.owner == true or tag == "\079\087\078\069\082" local msg = tostring(m.text or "")
local st = ISL.pops[S.popStyle] or ISL.pops[1] local av0, stack = st.av, st.stack local compact, banner = st.name == "\067\111\109\112\097\099\116", st.name
== "\066\097\110\110\101\114" local pad0 = compact and 12 or 16 local side = st.pill and pad0 + 6 or pad0 local nameSize = compact and 13 or 15 local fs
= st.fs local function measure(t, size, font, width) return TextService:GetTextSize(t, size, font, Vector2.new(width or 10000, 10000)) end local nameW
= math.ceil(measure(name, nameSize, FB).X) + 2 local chipW = math.ceil(measure(tag, 10, FB).X) + 16 local msgW = math.ceil(measure(msg, fs, FM).X) + 4
local maxW = math.floor(math.min(st.w, gui.AbsoluteSize.X / K - 24)) local minW = math.min(maxW, banner and st.w or (compact and 230 or 280)) local tx
= stack and pad0 or (side + av0 + 12) local need = stack and (math.max(nameW, msgW) + pad0 * 2) or (tx + math.max(nameW + 8 + chipW + 44, msgW) + side)
local W = math.floor(math.clamp(need, minW, maxW)) local tWidth = stack and (W - pad0 * 2) or (W - tx - side) local textH = math.ceil(measure(msg, fs,
FM, tWidth).Y) + 2 local headH = 18 local blockH = headH + 4 + textH local H, avX, avY, headY, textY if stack then avX, avY = math.floor((W - av0) / 2),
18 headY = avY + av0 + 10 textY = headY + headH + 18 + 8 H = textY + textH + 18 else H = math.max(av0, blockH) + pad0 * 2 + 4 avX, avY = side, math.floor((H
- av0) / 2) - 1 headY = math.floor((H - blockH) / 2) - 1 textY = headY + headH + 4 end local function radius() return math.min((st.pill and 34 or st.r)
* RAD[S.round], H / 2) end local holder = mk("\070\114\097\109\101", {AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, -H - 80), Size
= UDim2.fromOffset(W, H), ZIndex = 250}, gui) local sc = Instance.new("\085\073\083\099\097\108\101"); sc.Scale = K * 0.85; sc.Parent = holder local rounded
= {} local function round(o, off) rounded[#rounded + 1] = {corner(o, 22), off or 0} end for _, e in ipairs({{2, 0.86}, {6, 0.93}, {11, 0.97}}) do local
s = mk("\070\114\097\109\101", {Size = UDim2.fromScale(1, 1), ZIndex = 1}, holder) round(s) mk("\085\073\083\116\114\111\107\101", {Thickness = e[1], Color
= Color3.new(0, 0, 0), Transparency = e[2], ApplyStrokeMode = Enum.ApplyStrokeMode.Border}, s) end local f = mk("\084\101\120\116\066\117\116\116\111\110",
{Text = "", Size = UDim2.fromScale(1, 1), ZIndex = 2, ClipsDescendants = true}, holder) round(f) local function layer(props) props.BackgroundTransparency
= props.BackgroundTransparency or 0 props.BackgroundColor3 = props.BackgroundColor3 or Color3.new(1, 1, 1) props.Size = props.Size or UDim2.fromScale(1,
1) props.ZIndex = 1 local l = mk("\070\114\097\109\101", props, f) round(l) return l end local function fade(o, rot, points) local keys = {} for i, p in
ipairs(points) do keys[i] = NumberSequenceKeypoint.new(p[1], p[2]) end return mk("\085\073\071\114\097\100\105\101\110\116", {Rotation = rot, Transparency
= NumberSequence.new(keys)}, o) end local tint = layer({}) fade(layer({}), 55, {{0, 0.915}, {0.5, 0.945}, {1, 0.972}}) local shine = layer({}) mk("\085\073\083\105\122\101\067\111\110\115\116\114\097\105\110\116",
{MaxSize = Vector2.new(420, 240)}, shine) fade(shine, 45, {{0, 0.8}, {0.18, 0.94}, {0.32, 1}, {1, 1}}) fade(layer({Size = UDim2.new(1, 0, 0.45, 0)}), 90,
{{0, 0.8}, {0.5, 0.94}, {1, 1}}) local depth = layer({AnchorPoint = Vector2.new(0, 1), Position = UDim2.fromScale(0, 1), Size = UDim2.new(1, 0, 0.4, 0),
BackgroundColor3 = Color3.new(0, 0, 0)}) fade(depth, 90, {{0, 1}, {1, 0.84}}) local rimF = mk("\070\114\097\109\101", {Position = UDim2.fromOffset(3, 3),
Size = UDim2.new(1, -6, 1, -6), ZIndex = 1}, f) round(rimF, -3) local rim = mk("\085\073\083\116\114\111\107\101", {ApplyStrokeMode = Enum.ApplyStrokeMode.Border},
rimF) local rimG = fade(rim, 60, {{0, 0.5}, {0.5, 0.76}, {1, 0.6}}) local av = mk("\073\109\097\103\101\076\097\098\101\108", {Position = UDim2.fromOffset(avX,
avY), Size = UDim2.fromOffset(av0, av0), BackgroundTransparency = 0.8, BackgroundColor3 = Color3.new(1, 1, 1), ZIndex = 3, Image = "\114\098\120\116\104\117\109\098\058\047\047\116\121\112\101\061\065\118\097\116\097\114\072\101\097\100\083\104\111\116\038\105\100\061"
.. tostring(tonumber(m.id) or 1) .. "\038\119\061\049\048\048\038\104\061\049\048\048"}, f) pill(av) local ring = mk("\085\073\083\116\114\111\107\101",
{Thickness = 2}, av) local rowW = nameW + 8 + chipW local shownNameW = stack and math.min(nameW, tWidth) or math.min(nameW, tWidth - chipW - 44) local
who = mk("\084\101\120\116\076\097\098\101\108", {Text = name, Font = FB, TextSize = nameSize, TextTruncate = Enum.TextTruncate.AtEnd, TextXAlignment =
stack and Enum.TextXAlignment.Center or Enum.TextXAlignment.Left, Position = UDim2.fromOffset(tx, headY), Size = UDim2.fromOffset(stack and tWidth or shownNameW,
headH), ZIndex = 3}, f) local chip = mk("\084\101\120\116\076\097\098\101\108", {Text = tag, Font = FB, TextSize = 10, BackgroundTransparency = 0.82, Position
= stack and UDim2.fromOffset(math.floor((W - chipW) / 2), headY + headH + 3) or UDim2.fromOffset(tx + math.min(shownNameW, rowW) + 8, headY + 1), Size
= UDim2.fromOffset(chipW, 16), ZIndex = 3}, f) pill(chip) local nowL = mk("\084\101\120\116\076\097\098\101\108", {Text = "\110\111\119", Font = FM, TextSize
= 11, TextXAlignment = Enum.TextXAlignment.Right, AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -side, 0, stack and 12 or headY + 2), Size =
UDim2.fromOffset(34, 14), ZIndex = 3}, f) local xL = mk("\084\101\120\116\076\097\098\101\108", {Text = "\088", Font = FB, TextSize = 11, TextXAlignment
= Enum.TextXAlignment.Right, Visible = false, AnchorPoint = nowL.AnchorPoint, Position = nowL.Position, Size = nowL.Size, ZIndex = 3}, f) local body =
mk("\084\101\120\116\076\097\098\101\108", {Text = msg, Font = FM, TextSize = fs, TextWrapped = true, TextXAlignment = stack and Enum.TextXAlignment.Center
or Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Top, Position = UDim2.fromOffset(tx, textY), Size = UDim2.fromOffset(tWidth, textH),
ZIndex = 3}, f) local track = mk("\070\114\097\109\101", {AnchorPoint = Vector2.new(0, 1), Position = UDim2.new(0, 18, 1, -7), Size = UDim2.new(1, -36,
0, 2), BackgroundTransparency = 0.88, ZIndex = 3}, f) pill(track) local bar = mk("\070\114\097\109\101", {Size = UDim2.fromScale(1, 1), BackgroundTransparency
= 0.1, ZIndex = 4}, track) pill(bar) local painted local function paintPop() local key = table.concat({S.mode, S.glass, S.accent, S.hue, S.round, S.popCol,
S.res}, "\124") if key == painted then return end painted = key local light, acc = S.mode == "\108\105\103\104\116", ACC[S.accent][2] local r = radius()
for _, c in ipairs(rounded) do c[1].CornerRadius = UDim.new(0, math.max(2, r + c[2])) end local barIn = math.max(16, math.floor(r)) track.Position, track.Size
= UDim2.new(0, barIn, 1, -7), UDim2.new(1, -barIn * 2, 0, 2) local see = PT[S.glass] local bg, bgT, main, soft, line if S.popCol == 1 then bg, bgT = Color3.fromRGB(6,
6, 8), see * 0.8 main, soft, line = Color3.new(1, 1, 1), Color3.fromRGB(190, 190, 200), acc or Color3.new(1, 1, 1) light = false elseif S.popCol == 3 then
bg, bgT = acc or Color3.fromRGB(240, 240, 244), see * 0.65 main, soft, line = Color3.fromRGB(10, 10, 12), Color3.fromRGB(35, 35, 42), Color3.fromRGB(10,
10, 12) light = true else bg, bgT = col("\112\097\110\101\108"), see main, soft, line = col("\116\101\120\116"), col("\115\117\098"), acc or col("\116\101\120\116")
end f.BackgroundColor3, f.BackgroundTransparency = bg, bgT tint.BackgroundColor3 = light and Color3.fromRGB(150, 162, 192) or Color3.new(0, 0, 0) tint.BackgroundTransparency
= light and 0.9 or 0.72 depth.Visible = not light rim.Thickness = 1.5 * RQ[S.res].line rim.Color = acc or (light and Color3.fromRGB(70, 84, 124) or Color3.new(1,
1, 1)) local textEdge = light and 0.7 or 0.55 for _, l in ipairs({who, body, nowL}) do l.TextStrokeColor3 = light and Color3.new(1, 1, 1) or Color3.new(0,
0, 0) l.TextStrokeTransparency = textEdge end local goldNow = (S.popCol ~= 3 and light) and Color3.fromRGB(160, 112, 8) or GOLDC local hi = (gold and S.popCol
~= 3) and goldNow or line f.BackgroundColor3, f.BackgroundTransparency = bg, bgT who.TextColor3, body.TextColor3 = main, main nowL.TextColor3, xL.TextColor3
= soft, main chip.BackgroundColor3, chip.TextColor3 = hi, (S.popCol == 3 and main or hi) ring.Color, ring.Transparency = hi, gold and 0 or 0.45 track.BackgroundColor3,
bar.BackgroundColor3 = main, hi end paintPop() local dismissed, hovering = false, false f.MouseButton1Click:Connect(function() dismissed = true end) f.MouseEnter:Connect(function()
hovering = true; nowL.Visible, xL.Visible = false, true end) f.MouseLeave:Connect(function() hovering = false; nowL.Visible, xL.Visible = true, false end)
closePreview = m.preview and function() dismissed = true end or nil local function moveTo(y, t, style, dir) tw(holder, t, {Position = UDim2.new(0.5, 0,
0, y)}, style, dir) end local y = popupY() if island.Visible then holder.Position = UDim2.new(0.5, 0, 0, island.Position.Y.Offset) sc.Scale = K * 0.25
kickBar(0.7) end moveTo(y, 0.55, Enum.EasingStyle.Back) local settleAt = os.clock() + (S.anim and 0.57 / S.speed or 0) tw(sc, 0.55, {Scale = K}, Enum.EasingStyle.Back)
av.ImageTransparency = 1 tw(av, 0.5, {ImageTransparency = 0}) for i, l in ipairs({who, body}) do l.TextTransparency = 1 task.delay(S.anim and (0.08 + 0.07
* i) / S.speed or 0, function() if l.Parent then tw(l, 0.4, {TextTransparency = 0}) end end) end local held, hitTok = false, 0 ISL.collide = function()
hitTok = hitTok + 1 local mine = hitTok held = true task.spawn(function() local u = island:FindFirstChildOfClass("\085\073\083\099\097\108\101") local
h = island.AbsoluteSize.Y local goal = 14 + h + 18 * K local Q, B = Enum.EasingStyle.Quad, Enum.EasingStyle.Back local In, Out = Enum.EasingDirection.In,
Enum.EasingDirection.Out local function live() return mine == hitTok and minimized and not dismissed and holder.Parent ~= nil end local function bar(top,
t, style, dir) tw(island, t, {Position = UDim2.new(0.5, 0, 0, top)}, style, dir) end local function card(top, t, style, dir) y = top; moveTo(top, t, style,
dir) end local function squash(power) if u then tw(u, 0.07, {Scale = K * (1 + 0.13 * power)}, Q) end tw(sc, 0.07, {Scale = K * (1 - 0.08 * power)}, Q)
task.delay(0.07 / S.speed, function() if u then tw(u, 0.45, {Scale = K}, Enum.EasingStyle.Elastic) end if holder.Parent and not dismissed then tw(sc, 0.45,
{Scale = K}, Enum.EasingStyle.Elastic) end end) end local function wait(t) task.wait(t / S.speed); return live() end local y0 = holder.Position.Y.Offset
bar(y0 - h + 8, 0.26, Q, In) if wait(0.26) then squash(1) bar(y0 - h - 22, 0.18, Q, Out) card(goal + 26, 0.22, Q, Out) end if wait(0.22) then bar(18, 0.2,
Q, In) card(14 + h + 2, 0.2, Q, In) end if wait(0.2) then squash(0.6) bar(6, 0.12, Q, Out) card(goal + 12, 0.14, Q, Out) end if wait(0.14) then bar(14,
0.42, B, Out) card(goal, 0.45, B, Out) end if not live() and mine == hitTok and minimized then bar(14, 0.4, B, Out) end wait(0.45) if mine == hitTok then
held = false settleAt = 0 end end) end local hold = math.clamp(tonumber(m.dur) or LVNET.times[2], 3, 60) LVNET.curKey, LVNET.curDismiss = m.key, function()
dismissed = true end local left = hold while left > 0 and not dismissed and holder.Parent and gui.Parent do local dt = RunService.Heartbeat:Wait() if not
hovering then left = left - dt end bar.Size = UDim2.fromScale(math.clamp(left / hold, 0, 1), 1) paintPop() if os.clock() >= settleAt and not held then
local goal = popupY() y = y + (goal - y) * (1 - math.exp(-20 * dt)) if goal > y and island.Visible then y = goal end holder.Position = UDim2.new(0.5, 0,
0, y) end end ISL.collide = nil if holder.Parent and island.Visible and S.anim then local function step(t, yy, scale, style, dir) moveTo(yy, t, style,
dir) tw(sc, t, {Scale = K * scale}, style, dir) task.wait(t / S.speed) end local top, h = minimized and 14 or island.Position.Y.Offset, island.AbsoluteSize.Y
step(0.22, top + h - 10 * K, 1.03, Enum.EasingStyle.Quad, Enum.EasingDirection.In) kickBar(1) step(0.18, top + h + 16 * K, 0.94, Enum.EasingStyle.Quad,
Enum.EasingDirection.Out) step(0.28, top + 4, 0.08, Enum.EasingStyle.Back, Enum.EasingDirection.In) kickBar(0.5) holder:Destroy() elseif holder.Parent
then moveTo(-H - 80, 0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.In) tw(sc, 0.4, {Scale = K * 0.9}, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
task.wait(S.anim and 0.45 / S.speed or 0) holder:Destroy() end LVNET.curKey, LVNET.curDismiss = nil, nil end local function pump() if showing then return
end showing = true task.spawn(function() while #queue > 0 and gui.Parent do pcall(showPopup, table.remove(queue, 1)) end showing = false end) end LVNET.popup
= function(m) if #queue >= 5 then table.remove(queue, 1) end queue[#queue + 1] = m pump() end local sent = {} LVNET.track = function(key, dur) sent[#sent
+ 1] = {key = key, ends = os.clock() + dur + 5} end LVNET.retract = function(key) for i = #queue, 1, -1 do if queue[i].key == key then table.remove(queue,
i) end end if LVNET.curKey == key and LVNET.curDismiss then LVNET.curDismiss() end end LVNET.deleteLast = function() for i = #sent, 1, -1 do if os.clock()
> sent[i].ends then table.remove(sent, i) end end local mine = table.remove(sent) local key = mine and mine.key or LVNET.curKey if not key then return
false, "\078\111\032\097\110\110\111\117\110\099\101\109\101\110\116\032\116\111\032\100\101\108\101\116\101" end local shared = LVNET.url ~= "" and key:sub(1,
6) ~= "\108\111\099\097\108\045" if shared then LVNET.call("\080\085\084", "\047\108\118\100\101\108\047" .. key .. "\046\106\115\111\110", BUILD == "\111\119\110\101\114"
and "\120" or LVNET.modCode()) if not LVNET.call("\068\069\076\069\084\069", "\047\108\118\099\104\097\116\047" .. key .. "\046\106\115\111\110") then
if mine then sent[#sent + 1] = mine end return false, BUILD == "\111\119\110\101\114" and "\067\111\117\108\100\032\110\111\116\032\100\101\108\101\116\101\032\045\032\105\115\032\076\086\095\107\101\121\046\116\120\116\032\105\110\032\112\108\097\099\101\063"
or "\077\111\100\115\032\099\097\110\032\111\110\108\121\032\100\101\108\101\116\101\032\109\111\100\032\109\101\115\115\097\103\101\115\032\045\032\099\104\101\099\107\032\121\111\117\114\032\099\111\100\101"
end end LVNET.retract(key) return true, "\065\110\110\111\117\110\099\101\109\101\110\116\032\100\101\108\101\116\101\100" end LVNET.preview = function()
for i = #queue, 1, -1 do if queue[i].preview then table.remove(queue, i) end end if closePreview then closePreview() end if #queue >= 5 then return end
LVNET.popup({preview = true, dur = LVNET.times[S.popTime], name = lp.Name, id = lp.UserId, role = role, owner = lp.Name:lower() == OWNER:lower(), text
= "\084\104\105\115\032\105\115\032\104\111\119\032\121\111\117\114\032\097\110\110\111\117\110\099\101\109\101\110\116\115\032\119\105\108\108\032\108\111\111\107\032\116\111\032\101\118\101\114\121\111\110\101\046"})
end LVNET.sendChat = function(text, dur) local key = "\109" .. string.format("\037\048\049\053\100", math.floor(workspace:GetServerTimeNow() * 1000)) ..
HttpService:GenerateGUID(false):gsub("\045", ""):sub(1, 12) if BUILD ~= "\111\119\110\101\114" then local code = LVNET.modCode() if code == "" then return
false, nil, "\065\100\100\032\121\111\117\114\032\109\111\100\032\099\111\100\101\032\102\105\114\115\116\032\040\076\086\095\109\111\100\046\116\120\116\041"
end if not LVNET.call("\080\085\084", "\047\108\118\112\114\111\111\102\047" .. key .. "\046\106\115\111\110", code) then return false, nil, "\084\104\101\032\109\111\100\032\099\111\100\101\032\119\097\115\032\110\111\116\032\097\099\099\101\112\116\101\100"
end end LVNET.mine = LVNET.mine or {}; LVNET.mine[key] = true local ok = LVNET.call("\080\085\084", "\047\108\118\099\104\097\116\047" .. key .. "\046\106\115\111\110",
{name = lp.Name, id = lp.UserId, text = text:sub(1, 140), role = role, owner = lp.Name:lower() == OWNER:lower(), dur = dur, time = os.time()}) if ok then
return true, key end return false, nil, BUILD == "\111\119\110\101\114" and "\067\111\117\108\100\032\110\111\116\032\115\101\110\100\032\045\032\105\115\032\076\086\095\107\101\121\046\116\120\116\032\105\110\032\112\108\097\099\101\063"
or "\067\111\117\108\100\032\110\111\116\032\115\101\110\100" end if LVNET.url ~= "" then task.spawn(function() local seen, prevKeys, first = {}, {}, true
local live = {} while gui.Parent do local ok, res = LVNET.call("\071\069\084", "\047\108\118\099\104\097\116\046\106\115\111\110\063\111\114\100\101\114\066\121\061\037\050\050\037\050\052\107\101\121\037\050\050\038\108\105\109\105\116\084\111\076\097\115\116\061\053")
if ok then local keys = {} if type(res) == "\116\097\098\108\101" then for k, v in pairs(res) do if type(v) == "\116\097\098\108\101" then keys[#keys +
1] = k end end end table.sort(keys) for k in pairs(live) do if not (type(res) == "\116\097\098\108\101" and res[k]) and (#keys < 5 or k > keys[1]) then
live[k] = nil LVNET.retract(k) end end for _, k in ipairs(keys) do if not seen[k] then seen[k] = true if not first and (#prevKeys < 5 or k > prevKeys[1])
and type(res[k].text) == "\115\116\114\105\110\103" and not (LVNET.mine and LVNET.mine[k]) then res[k].key, live[k] = k, true LVNET.popup(res[k]) end end
end prevKeys, first = keys, false end task.wait(2) end end) if lp.Name:lower() ~= OWNER:lower() then task.spawn(function() while gui.Parent do task.wait(5)
local rec = LVNET.banOf(lp.UserId) if rec then pcall(function() gui:Destroy() end) LVNET.showBanned(rec) break end end end) end end end function saveAll()
for k, v in pairs(S) do data.set[k] = v end if hasFS then pcall(function() writefile(FILE, HttpService:JSONEncode(data)) end) end end setOpen = function(v)
if v then tw(ws, 0.4, {Scale = K}) winFade(true) else saveAll() winFade(false) end end applyScale = function() local v = cam.ViewportSize K = calcK() local
w = math.max(WMIN.X, math.min(win.Size.X.Offset, (v.X - 20) / K)) local h = math.max(WMIN.Y, math.min(win.Size.Y.Offset, (v.Y - 20) / K)) tw(win, 0.5,
{Size = UDim2.fromOffset(w, h), Position = UDim2.fromOffset(math.floor((v.X - w * K) / 2), math.floor((v.Y - h * K) / 2))}, Enum.EasingStyle.Quint) if
win.Visible and not minimized then tw(ws, 0.5, {Scale = K}, Enum.EasingStyle.Back) else ws.Scale = 0.92 * K end local isc = island:FindFirstChildOfClass("\085\073\083\099\097\108\101")
if isc then isc.Scale = K end end cam:GetPropertyChangedSignal("\086\105\101\119\112\111\114\116\083\105\122\101"):Connect(function() applyScale() end)
bClose.MouseButton1Click:Connect(function() setOpen(false) end) bMin.MouseButton1Click:Connect(function() setMin(true) end) do local keyConn keyConn =
UIS.InputBegan:Connect(function(i, gpe) if gpe then return end if i.KeyCode == Enum.KeyCode.F2 or i.KeyCode == Enum.KeyCode.RightShift then if minimized
then setMin(false) else setOpen(not winOn) end end end) gui.Destroying:Connect(function() keyConn:Disconnect() end) end ISL.Y() do local maxed = false
local savedSize, savedPos ISL.Y() local function curSize() return Vector2.new(win.Size.X.Offset, win.Size.Y.Offset) end bMax.MouseButton1Click:Connect(function()
local v = cam.ViewportSize maxed = not maxed if maxed then savedSize = curSize() savedPos = win.Position local w, h = math.min(1240, (v.X - 40) / K), math.min(760,
(v.Y - 40) / K) tw(win, 0.6, {Size = UDim2.fromOffset(w, h), Position = UDim2.fromOffset(math.floor((v.X - w * K) / 2), math.floor((v.Y - h * K) / 2))},
Enum.EasingStyle.Quint) else tw(win, 0.6, {Size = UDim2.fromOffset(savedSize.X, savedSize.Y), Position = savedPos}, Enum.EasingStyle.Quint) end end) ISL.Y()
do local PW, PH = 408, 288 local SoundService = game:GetService("\083\111\117\110\100\083\101\114\118\105\099\101") local ContentProvider = game:GetService("\067\111\110\116\101\110\116\080\114\111\118\105\100\101\114")
local snd = Instance.new("\083\111\117\110\100") snd.Name = "\076\086\095\080\114\111\102\105\108\101\083\111\117\110\100" snd.Volume = S.vol snd.Parent
= SoundService gui.Destroying:Connect(function() snd:Destroy() end) local names, loadState = {}, "\105\100\108\101" ISL.Y() local function cleanId(s) return
tostring(s or ""):match("\037\100\037\100\037\100\043") end ISL.Y() local function fmt(s) s = math.max(0, s or 0); return ("\037\100\058\037\048\050\100"):format(math.floor(s
/ 60), math.floor(s) % 60) end local panel = mk("\067\097\110\118\097\115\071\114\111\117\112", {AnchorPoint = Vector2.new(1, 0), Size = UDim2.fromOffset(PW,
PH), GroupTransparency = 1, Visible = false, ZIndex = 60}, win) rc(panel, 20); glass(panel, 20) local topGlow = mk("\070\114\097\109\101", {Size = UDim2.new(1,
0, 0, 90), BackgroundTransparency = 0, ZIndex = 1}, panel) local tgG = Instance.new("\085\073\071\114\097\100\105\101\110\116") tgG.Rotation = 90 tgG.Transparency
= NumberSequence.new({NumberSequenceKeypoint.new(0, 0.86), NumberSequenceKeypoint.new(1, 1)}) tgG.Parent = topGlow table.insert(refreshers, function()
panel.BackgroundColor3 = col("\098\103"):Lerp(col("\112\097\110\101\108\050"), 0.45) panel.BackgroundTransparency = 0 topGlow.BackgroundColor3 = ACC[S.accent][2]
or col("\116\101\120\116") end) local psc = Instance.new("\085\073\083\099\097\108\101") psc.Parent = panel ISL.Y() local function layer(x, y, w, h) local
g = mk("\067\097\110\118\097\115\071\114\111\117\112", {Position = UDim2.fromOffset(x - 6, y - 6), Size = UDim2.fromOffset(w + 12, h + 12), ZIndex = 61},
panel) local pd = Instance.new("\085\073\080\097\100\100\105\110\103") pd.PaddingLeft, pd.PaddingRight, pd.PaddingTop, pd.PaddingBottom = UDim.new(0, 6),
UDim.new(0, 6), UDim.new(0, 6), UDim.new(0, 6) pd.Parent = g return g end do local function box3(x, y, w, h) local f = mk("\070\114\097\109\101", {Position
= UDim2.fromOffset(x, y), Size = UDim2.fromOffset(w, h), ZIndex = 60}, panel) th(f, "\112\097\110\101\108\050"); rc(f, 18); glass(f, 18, true) local st
= sk(f, 0.88) fx(f, 1) f.MouseEnter:Connect(function() tw(st, 0.25, {Transparency = 0.5}) end) f.MouseLeave:Connect(function() tw(st, 0.35, {Transparency
= 0.88}) end) end box3(18, 30, 64, 240) box3(94, 18, 296, 108) box3(94, 138, 296, 132) end local headL = layer(94, 18, 296, 54) local inL = layer(112,
76, 260, 40) local infoL = layer(112, 152, 260, 20) local playL = layer(112, 186, 260, 64) local volL = layer(18, 30, 64, 240) T(headL, "\080\114\111\102\105\108\101\032\115\111\117\110\100",
16, "\116\101\120\116", {Position = UDim2.fromOffset(18, 12), Size = UDim2.fromOffset(180, 20)}) T(headL, "\067\108\105\099\107\032\121\111\117\114\032\097\118\097\116\097\114\032\111\110\032\072\111\109\101\032\116\111\032\112\108\097\121\032\105\116",
11, "\115\117\098", {Font = FM, Position = UDim2.fromOffset(18, 34), Size = UDim2.new(1, -70, 0, 14)}) do local ln = mk("\070\114\097\109\101", {Position
= UDim2.fromOffset(18, 53), Size = UDim2.new(1, -36, 0, 2), ZIndex = 2}, headL) pill(ln) local lg = Instance.new("\085\073\071\114\097\100\105\101\110\116")
lg.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.5, 0.15), NumberSequenceKeypoint.new(1, 1)}) lg.Offset
= Vector2.new(-0.6, 0) lg.Parent = ln TweenService:Create(lg, TweenInfo.new(2.8, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {Offset
= Vector2.new(0.6, 0)}):Play() local function tint() ln.BackgroundColor3 = ACC[S.accent][2] or col("\116\101\120\116") end tint(); table.insert(refreshers,
tint) end local xb = mk("\084\101\120\116\066\117\116\116\111\110", {Text = "", AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -16, 0, 12), Size
= UDim2.fromOffset(28, 28)}, headL) th(xb, "\112\097\110\101\108\050"); pill(xb); fx(xb, 1.12) bar(xb, 10, 2, 45); bar(xb, 10, 2, -45) do local xs = sk(xb,
0.88) xb.MouseEnter:Connect(function() tw(xb, 0.45, {Rotation = 90}, Enum.EasingStyle.Quint); tw(xs, 0.25, {Transparency = 0.45}) end) xb.MouseLeave:Connect(function()
tw(xb, 0.45, {Rotation = 0}, Enum.EasingStyle.Quint); tw(xs, 0.35, {Transparency = 0.88}) end) end local box = mk("\084\101\120\116\066\111\120", {Text
= S.sound, PlaceholderText = "\083\111\117\110\100\032\073\068\044\032\101\046\103\046\032\057\049\050\048\051\056\054\052\051\054", ClearTextOnFocus =
false, Font = FM, TextSize = 13, TextXAlignment = Enum.TextXAlignment.Left, ClipsDescendants = true, Size = UDim2.new(1, -94, 1, 0), ZIndex = 2}, inL)
box.BackgroundTransparency = 1; th(box, "\116\101\120\116"); pad(box, 16, 0, 12, 0) local boxBg = mk("\070\114\097\109\101", {Size = box.Size, ZIndex =
1}, inL) th(boxBg, "\112\097\110\101\108\050"); pill(boxBg) local boxStroke = sk(boxBg, 0.85) box.PlaceholderColor3 = Color3.fromRGB(140, 140, 148) sheen(boxBg)
box.Focused:Connect(function() tw(boxStroke, 0.25, {Transparency = 0.25}) end) box.FocusLost:Connect(function() tw(boxStroke, 0.35, {Transparency = 0.85})
end) box.MouseEnter:Connect(function() if not box:IsFocused() then tw(boxStroke, 0.25, {Transparency = 0.5}) end end) box.MouseLeave:Connect(function()
if not box:IsFocused() then tw(boxStroke, 0.35, {Transparency = 0.85}) end end) local infoLbl = T(infoL, "", 12, "\115\117\098", {Font = FM, Position =
UDim2.fromOffset(18, 0), Size = UDim2.new(1, -82, 1, 0)}) do local d = mk("\070\114\097\109\101", {Name = "\068\111\116", Position = UDim2.fromOffset(4,
6), Size = UDim2.fromOffset(8, 8)}, infoL) d.BackgroundColor3 = col("\115\117\098"); pill(d) end local clearB = mk("\084\101\120\116\066\117\116\116\111\110",
{Text = "\067\108\101\097\114", Font = FB, TextSize = 11, AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -2, 0.5, 0), Size = UDim2.fromOffset(50,
20)}, infoL) th(clearB, "\115\117\098"); fx(clearB, 1.1) clearB.MouseEnter:Connect(function() tw(clearB, 0.15, {TextColor3 = Color3.fromRGB(255, 130, 135)})
end) clearB.MouseLeave:Connect(function() tw(clearB, 0.25, {TextColor3 = col("\115\117\098")}) end) ISL.Y() local function refreshInfo() local id = cleanId(S.sound)
local txt, c if not id then txt, c = "\078\111\032\115\111\117\110\100\032\115\097\118\101\100\032\121\101\116", col("\115\117\098") elseif loadState ==
"\108\111\097\100\105\110\103" then txt, c = "\076\111\097\100\105\110\103\032\115\111\117\110\100\046\046\046", col("\115\117\098") elseif loadState ==
"\102\097\105\108\101\100" then txt, c = "\067\111\117\108\100\032\110\111\116\032\108\111\097\100\032\116\104\097\116\032\115\111\117\110\100\032\045\032\099\104\101\099\107\032\116\104\101\032\073\068",
Color3.fromRGB(235, 100, 100) else txt, c = (names[id] or ("\083\111\117\110\100\032" .. id)), (loadState == "\114\101\097\100\121" and GREEN or col("\115\117\098"))
end if infoLbl.Text ~= txt then infoLbl.Text = txt end infoLbl.TextColor3 = c local dd = infoL:FindFirstChild("\068\111\116") if dd then tw(dd, 0.3, {BackgroundColor3
= c}) end end table.insert(refreshers, refreshInfo) local pcard = mk("\070\114\097\109\101", {Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1},
playL) local halo = mk("\070\114\097\109\101", {Name = "\072\097\108\111", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(20, 32), Size
= UDim2.fromOffset(50, 50), BackgroundTransparency = 0.94, BackgroundColor3 = ACC[S.accent][2] or col("\116\101\120\116"), ZIndex = 1}, pcard) pill(halo)
local pb = mk("\084\101\120\116\066\117\116\116\111\110", {Text = "", Position = UDim2.fromOffset(2, 14), Size = UDim2.fromOffset(36, 36), ZIndex = 2},
pcard) th(pb, "\098\116\110"); pill(pb); fx(pb, 1.12) do local pg = Instance.new("\085\073\071\114\097\100\105\101\110\116") pg.Rotation = 90 pg.Color
= ColorSequence.new(Color3.new(1, 1, 1), Color3.fromRGB(196, 196, 204)) pg.Parent = pb end local iconParts = {} local iconHold = mk("\070\114\097\109\101",
{AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(16, 16), ZIndex = 3}, pb) local playIc = mk("\070\114\097\109\101",
{AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(1, 1), ZIndex = 3}, iconHold) local playSc = Instance.new("\085\073\083\099\097\108\101")
playSc.Parent = playIc for j = 0, 13 do local w = math.max(1, math.floor(12 * (1 - math.abs(j - 6.5) / 7) + 0.5)) iconParts[#iconParts + 1] = mk("\070\114\097\109\101",
{Position = UDim2.fromOffset(3, 1 + j), Size = UDim2.fromOffset(w, 1), BackgroundTransparency = 0, ZIndex = 3}, playIc) end local pauseIc = mk("\070\114\097\109\101",
{AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(1, 1), Visible = false, ZIndex = 3}, iconHold) local
pauseSc = Instance.new("\085\073\083\099\097\108\101") pauseSc.Scale = 0 pauseSc.Parent = pauseIc for k = 0, 1 do local pbar = mk("\070\114\097\109\101",
{Position = UDim2.fromOffset(2 + k * 7, 1), Size = UDim2.fromOffset(4, 14), BackgroundTransparency = 0, ZIndex = 3}, pauseIc) corner(pbar, 2) iconParts[#iconParts
+ 1] = pbar end local function tintIcon() for _, p in ipairs(iconParts) do p.BackgroundColor3 = col("\098\116\110\116\101\120\116") end end tintIcon();
table.insert(refreshers, tintIcon) local iconState, iconTok = false, 0 local rg = mk("\070\114\097\109\101", {Name = "\082\105\110\103", AnchorPoint =
Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(36, 36), BackgroundTransparency = 1, ZIndex = 1}, pb) pill(rg) local
rs0 = Instance.new("\085\073\083\116\114\111\107\101") rs0.Thickness, rs0.Transparency, rs0.ApplyStrokeMode, rs0.Color = 2, 1, Enum.ApplyStrokeMode.Border,
Color3.new(1, 1, 1) rs0.Parent = rg local spinRing = mk("\070\114\097\109\101", {Name = "\083\112\105\110", AnchorPoint = Vector2.new(0.5, 0.5), Position
= UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(44, 44), Visible = false, ZIndex = 4}, pb) pill(spinRing) local spinStroke = Instance.new("\085\073\083\116\114\111\107\101")
spinStroke.Thickness, spinStroke.ApplyStrokeMode, spinStroke.Color = 2.5, Enum.ApplyStrokeMode.Border, Color3.new(1, 1, 1) spinStroke.Parent = spinRing
do local sg = Instance.new("\085\073\071\114\097\100\105\101\110\116") sg.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.4,
0.6), NumberSequenceKeypoint.new(0.65, 1), NumberSequenceKeypoint.new(1, 1)}) sg.Parent = spinStroke end local cw = 260 local track = mk("\070\114\097\109\101",
{Position = UDim2.fromOffset(60, 20), Size = UDim2.fromOffset(cw - 60 - 68, 6)}, pcard) th(track, "\112\097\110\101\108"); pill(track) local fill = mk("\070\114\097\109\101",
{Size = UDim2.fromScale(0, 1)}, track) th(fill, "\098\116\110"); pill(fill) do local tw0 = cw - 60 - 68 local knob = mk("\070\114\097\109\101", {AnchorPoint
= Vector2.new(0.5, 0.5), Position = UDim2.fromScale(1, 0.5), Size = UDim2.fromOffset(10, 10), ZIndex = 3}, fill) th(knob, "\098\116\110"); pill(knob);
sk(knob, 0.7) local seek = mk("\084\101\120\116\066\117\116\116\111\110", {Text = "", Position = UDim2.fromOffset(60, 12), Size = UDim2.fromOffset(tw0,
22), ZIndex = 4}, pcard) seek.MouseEnter:Connect(function() tw(track, 0.3, {Size = UDim2.fromOffset(tw0, 8), Position = UDim2.fromOffset(60, 19)}) tw(knob,
0.4, {Size = UDim2.fromOffset(14, 14)}, Enum.EasingStyle.Quint) end) seek.MouseLeave:Connect(function() tw(track, 0.35, {Size = UDim2.fromOffset(tw0, 6),
Position = UDim2.fromOffset(60, 20)}) tw(knob, 0.4, {Size = UDim2.fromOffset(10, 10)}) end) seek.MouseButton1Click:Connect(function() local len = snd.TimeLength
if len and len > 0 then local r = math.clamp((UIS:GetMouseLocation().X - track.AbsolutePosition.X) / math.max(track.AbsoluteSize.X, 1), 0, 1) snd.TimePosition
= r * len end end) end local timeL = T(pcard, "\048\058\048\048\032\047\032\048\058\048\048", 11, "\115\117\098", {Font = FM, Position = UDim2.fromOffset(60,
32), Size = UDim2.fromOffset(cw - 60 - 68, 14)}) local eqHold = mk("\070\114\097\109\101", {Position = UDim2.fromOffset(cw - 60, 14), Size = UDim2.fromOffset(46,
36)}, pcard) local eq = {} for i = 1, 9 do local b = mk("\070\114\097\109\101", {AnchorPoint = Vector2.new(0, 1), Position = UDim2.fromOffset((i - 1) *
5.5, 36), Size = UDim2.fromOffset(3, 4), BackgroundTransparency = 0.2}, eqHold) th(b, "\098\116\110"); pill(b) eq[i] = b end do T(volL, "\086\079\076",
11, "\115\117\098", {Font = FB, Position = UDim2.fromOffset(0, 18), Size = UDim2.new(1, 0, 0, 14), align = Enum.TextXAlignment.Center}) local vt = mk("\084\101\120\116\066\117\116\116\111\110",
{Text = "", AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 48), Size = UDim2.fromOffset(14, 140)}, volL) th(vt, "\112\097\110\101\108");
pill(vt); sk(vt, 0.85) local vf = mk("\070\114\097\109\101", {AnchorPoint = Vector2.new(0, 1), Position = UDim2.fromScale(0, 1), Size = UDim2.fromScale(1,
0)}, vt) th(vf, "\098\116\110"); pill(vf) local vk = mk("\070\114\097\109\101", {AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 1),
Size = UDim2.fromOffset(22, 22), ZIndex = 3}, vt) th(vk, "\116\101\120\116\098\103"); pill(vk); sk(vk, 0.6) local ksc = Instance.new("\085\073\083\099\097\108\101");
ksc.Parent = vk local pct = mk("\084\101\120\116\066\117\116\116\111\110", {Text = "", Font = FB, TextSize = 14, Position = UDim2.fromOffset(6, 204), Size
= UDim2.new(1, -12, 0, 26)}, volL) th(pct, "\116\101\120\116"); pill(pct); fx(pct, 1) local last, dragging = 1, false local shown = math.clamp(S.vol, 0,
1) local function paintVol(a) vf.Size = UDim2.new(1, 0, a, 0) vk.Position = UDim2.new(0.5, 0, 1 - a, 0) local p = math.floor(a * 100 + 0.5) .. "\037" if
pct.Text ~= p then pct.Text = p end end local function render() shown = math.clamp(S.vol, 0, 1); paintVol(shown) end local function setY(y) local a = 1
- math.clamp((y - vt.AbsolutePosition.Y) / math.max(vt.AbsoluteSize.Y, 1), 0, 1) S.vol = math.floor(a * 100 + 0.5) / 100 end RunService.RenderStepped:Connect(function(dt)
local goal = math.clamp(S.vol, 0, 1) if math.abs(goal - shown) < 0.0005 then if shown ~= goal then shown = goal; paintVol(shown); snd.Volume = goal end
return end shown = shown + (goal - shown) * (1 - math.exp(-(S.anim and 16 or 60) * math.min(dt, 1 / 20))) paintVol(shown) snd.Volume = shown end) local
function press(i) return i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch end vt.InputBegan:Connect(function(i)
if press(i) then dragging = true; tw(ksc, 0.15, {Scale = 1.2}, Enum.EasingStyle.Quint); setY(i.Position.Y) end end) UIS.InputChanged:Connect(function(i)
if dragging and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then setY(i.Position.Y) end end) UIS.InputEnded:Connect(function(i)
if dragging and press(i) then dragging = false; tw(ksc, 0.25, {Scale = 1}, Enum.EasingStyle.Quint); saveAll() end end) vt.MouseEnter:Connect(function()
if not dragging then tw(ksc, 0.2, {Scale = 1.12}, Enum.EasingStyle.Quint) end end) vt.MouseLeave:Connect(function() if not dragging then tw(ksc, 0.25,
{Scale = 1}, Enum.EasingStyle.Quint) end end) pct.MouseButton1Click:Connect(function() if S.vol > 0 then last = S.vol; S.vol = 0 else S.vol = last > 0
and last or 1 end saveAll() end) table.insert(refreshers, render) render() end local hb ISL.Y() local function startLoop() if hb then return end hb = RunService.Heartbeat:Connect(function(dt)
ISL.ht = (ISL.ht or 0) + dt ISL.ht = 0 local t = os.clock() local playing = snd.IsPlaying for i, b in ipairs(eq) do local target = playing and (5 + (math.sin(t
* 9 + i * 1.9) * 0.5 + 0.5) * 28) or (4 + (math.sin(t * 2 + i * 0.7) * 0.5 + 0.5) * 4) local cur = b.Size.Y.Offset b.Size = UDim2.fromOffset(3, cur + (target
- cur) * (1 - math.exp(-18 * dt))) end local rg = pb:FindFirstChild("\082\105\110\103") local rs = rg and rg:FindFirstChildOfClass("\085\073\083\116\114\111\107\101")
local accC = ACC[S.accent][2] or col("\116\101\120\116") halo.BackgroundColor3 = accC if playing then local ph = (t * 0.9) % 1 if rs then rg.Size = UDim2.fromOffset(36
+ ph * 12, 36 + ph * 12) rs.Transparency = 0.35 + ph * 0.65 rs.Color = accC end halo.BackgroundTransparency = 0.86 + math.sin(t * 3) * 0.04 else if rs
then rs.Transparency = 1 end halo.BackgroundTransparency = 0.94 end local loading = loadState == "\108\111\097\100\105\110\103" spinRing.Visible = loading
if loading then spinRing.Rotation = (t * 360) % 360 spinStroke.Color = accC end local len = snd.TimeLength fill.Size = UDim2.fromScale(len > 0 and math.clamp(snd.TimePosition
/ len, 0, 1) or 0, 1) local tt = fmt(snd.TimePosition) .. "\032\047\032" .. fmt(len) if timeL.Text ~= tt then timeL.Text = tt end if iconState ~= playing
then iconState = playing iconTok = iconTok + 1 local id = iconTok local showF, showS, hideF, hideS = playIc, playSc, pauseIc, pauseSc if playing then showF,
showS, hideF, hideS = pauseIc, pauseSc, playIc, playSc end showF.Visible = true tw(hideS, 0.14, {Scale = 0}, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
tw(showS, 0.4, {Scale = 1}, Enum.EasingStyle.Back) task.delay(0.16 / S.speed, function() if iconTok == id then hideF.Visible = false end end) end end)
end ISL.Y() local function stopLoop() if hb then hb:Disconnect(); hb = nil end end ISL.Y() local function fetchName(id) if names[id] then return end task.spawn(function()
local ok, inf = pcall(function() return MarketplaceService:GetProductInfo(tonumber(id)) end) if ok and type(inf) == "\116\097\098\108\101" and inf.Name
then names[id] = inf.Name refreshInfo() end end) end ISL.Y() local function loadAndPlay() local id = cleanId(S.sound) if not id then notify("\078\111\032\115\111\117\110\100\032\121\101\116\032\045\032\099\108\105\099\107\032\121\111\117\114\032\112\114\111\102\105\108\101\032\112\105\099\116\117\114\101\032\040\116\111\112\032\114\105\103\104\116\041\032\116\111\032\097\100\100\032\111\110\101")
return end snd.Volume = S.vol snd:Stop() snd.SoundId = "\114\098\120\097\115\115\101\116\105\100\058\047\047" .. id loadState = "\108\111\097\100\105\110\103"
refreshInfo() fetchName(id) task.spawn(function() pcall(function() ContentProvider:PreloadAsync({snd}) end) local waited = 0 while not snd.IsLoaded and
waited < 6 and cleanId(S.sound) == id do waited = waited + task.wait(0.1) end if cleanId(S.sound) ~= id then return end if not snd.IsLoaded then loadState
= "\102\097\105\108\101\100" refreshInfo() notify("\084\104\097\116\032\115\111\117\110\100\032\099\111\117\108\100\032\110\111\116\032\108\111\097\100\032\045\032\099\104\101\099\107\032\116\104\101\032\073\068")
return end loadState = "\114\101\097\100\121" refreshInfo() snd.TimePosition = 0 snd:Play() end) achSet("\115\111\117\110\100", 1) end local function toggleSound()
local id = cleanId(S.sound) if snd.IsPlaying then snd:Pause() elseif id and snd.SoundId == "\114\098\120\097\115\115\101\116\105\100\058\047\047" .. id
and snd.TimePosition > 0 then snd:Resume() else loadAndPlay() end end playProfileSound = toggleSound ISL.Y() local function saveBox() if box.Text:match("\094\037\115\042\036")
then S.sound = "" snd:Stop() loadState = "\105\100\108\101" saveAll() refreshInfo() return true, "\080\114\111\102\105\108\101\032\115\111\117\110\100\032\099\108\101\097\114\101\100"
end local id = cleanId(box.Text) if not id then return false, "\084\104\097\116\032\100\111\101\115\032\110\111\116\032\108\111\111\107\032\108\105\107\101\032\097\032\115\111\117\110\100\032\073\068"
end if id ~= cleanId(S.sound) then snd:Stop() loadState = "\105\100\108\101" end S.sound = id box.Text = id saveAll() fetchName(id) refreshInfo() return
true, "\083\097\118\101\100\032\045\032\099\108\105\099\107\032\121\111\117\114\032\097\118\097\116\097\114\032\111\110\032\072\111\109\101\032\116\111\032\112\108\097\121\032\105\116"
end local saveB = Btn(inL, "\083\097\118\101", true, UDim2.fromOffset(80, 40), UDim2.new(1, -80, 0, 0), function() local ok, msg = saveBox() notify(msg)
end) saveB.TextSize = 14 box.FocusLost:Connect(function(enter) if enter then local ok, msg = saveBox(); notify(msg) end end) clearB.MouseButton1Click:Connect(function()
box.Text = "" saveBox() notify("\080\114\111\102\105\108\101\032\115\111\117\110\100\032\099\108\101\097\114\101\100") end) pb.MouseButton1Click:Connect(function()
if box.Text ~= S.sound then local ok, msg = saveBox() if not ok then notify(msg) return end end toggleSound() end) local soundOpen = false local pos =
UDim2.new() ISL.Y() local function closeSound() if not soundOpen then return end soundOpen = false box:ReleaseFocus() catcher.Visible = false openDD =
nil stopLoop() tw(panel, 0.22, {GroupTransparency = 1, Position = pos - UDim2.fromOffset(0, 8)}, Enum.EasingStyle.Quad, Enum.EasingDirection.In) tw(psc,
0.22, {Scale = 0.9}, Enum.EasingStyle.Quad, Enum.EasingDirection.In) task.delay(0.24 / S.speed, function() if not soundOpen then panel.Visible = false
end end) end xb.MouseButton1Click:Connect(closeSound) ISL.Y() local function intro(l, baseX, baseY, delayT) l.GroupTransparency = 1 l.Position = UDim2.fromOffset(baseX,
baseY + 14) task.delay(S.anim and (delayT / S.speed) or 0, function() if not soundOpen then return end tw(l, 0.35, {GroupTransparency = 0}, Enum.EasingStyle.Quad)
tw(l, 0.55, {Position = UDim2.fromOffset(baseX, baseY)}, Enum.EasingStyle.Back) end) end ISL.Y() local function openSound() if soundOpen then return end
if openDD then openDD() end box.Text = S.sound local ap = (avChip.AbsolutePosition - win.AbsolutePosition) / K pos = UDim2.fromOffset(ap.X + avChip.AbsoluteSize.X
/ K, ap.Y + 50) panel.Position = pos - UDim2.fromOffset(0, 10) panel.GroupTransparency = 1 psc.Scale = 0.8 panel.Visible = true soundOpen = true catcher.Visible
= true openDD = closeSound tw(panel, 0.3, {GroupTransparency = 0}, Enum.EasingStyle.Quad) tw(panel, 0.5, {Position = pos}, Enum.EasingStyle.Back) tw(psc,
0.55, {Scale = 1}, Enum.EasingStyle.Back) intro(headL, 88, 12, 0) intro(inL, 106, 70, 0.05) intro(infoL, 106, 146, 0.09) intro(playL, 106, 180, 0.13) intro(volL,
12, 24, 0.18) refreshInfo() startLoop() end avChip.MouseButton1Click:Connect(function() if soundOpen then closeSound() else openSound() end end) refreshInfo()
local okLib, errLib = pcall(function() local AssetService = game:GetService("\065\115\115\101\116\083\101\114\118\105\099\101") local MUSIC, SFX = Enum.AudioSubType.Music,
Enum.AudioSubType.SoundEffect local DB = {"\100\114\097\103\111\110\032\098\097\108\108", "\100\114\097\103\111\110\098\097\108\108", "\100\098\122", "\103\111\107\117",
"\118\101\103\101\116\097", "\103\111\104\097\110", "\115\097\105\121\097\110", "\099\104\097\108\097", "\099\104\097\037\045\108\097", "\100\097\110\032\100\097\110"}
local must local function wanted(a) if not must then return true end local hay = (tostring(a.Title) .. "\032" .. tostring(a.Artist) .. "\032" .. table.concat(a.Tags
or {}, "\032")):lower() for _, w in ipairs(must) do if hay:find(w) then return true end end return false end local CATS = { [MUSIC] = {{"\084\111\112\032\104\105\116\115",
"\112\111\112\032\104\105\116\115"}, {"\068\114\097\103\111\110\032\066\097\108\108", "\100\114\097\103\111\110\032\098\097\108\108", DB}, {"\068\066\090\032\111\112\101\110\105\110\103\115",
"\100\114\097\103\111\110\032\098\097\108\108\032\122\032\111\112\101\110\105\110\103", DB}, {"\068\066\032\083\117\112\101\114", "\100\114\097\103\111\110\032\098\097\108\108\032\115\117\112\101\114",
DB}, {"\071\111\107\117", "\103\111\107\117", DB}, {"\072\097\114\100\115\116\121\108\101"}, {"\080\104\111\110\107"}, {"\069\068\077"}, {"\084\114\097\112"},
{"\072\105\112\032\104\111\112"}, {"\080\111\112"}, {"\082\111\099\107"}, {"\068\097\110\099\101"}, {"\068\114\117\109\032\097\110\100\032\098\097\115\115"},
{"\072\111\117\115\101"}, {"\076\111\102\105"}, {"\067\104\105\108\108"}, {"\070\117\110\107"}, {"\069\112\105\099"}, {"\065\110\105\109\101"}, {"\080\105\097\110\111"},
{"\074\097\122\122"}, {"\072\111\114\114\111\114"}}, [SFX] = {{"\080\117\110\099\104"}, {"\069\120\112\108\111\115\105\111\110"}, {"\083\119\111\114\100"},
{"\067\108\105\099\107"}, {"\087\104\111\111\115\104"}, {"\074\117\109\112"}, {"\077\097\103\105\099"}, {"\071\117\110"}, {"\070\111\111\116\115\116\101\112\115"},
{"\067\111\105\110"}, {"\087\105\110"}, {"\076\111\115\101"}, {"\083\099\114\101\097\109"}, {"\076\097\117\103\104"}, {"\084\104\117\110\100\101\114"},
{"\067\097\114"}, {"\065\110\105\109\097\108"}, {"\078\111\116\105\102\105\099\097\116\105\111\110"}}, } local paints, rowPaints = {}, {} local function
themed(f, list) f(); table.insert(list or paints, f) end local function accent() return ACC[S.accent][2] or col("\116\101\120\116") end local function
glassy() return (PT[S.glass] or 0) * 0.3 end local function frost(o, alpha) o.BackgroundColor3, o.BackgroundTransparency = col("\112\097\110\101\108\050"):Lerp(col("\116\101\120\116"),
0.08), math.max(0, (PT[S.glass] or 0) * 0.6 - (alpha > 0.15 and 0.12 or 0)) end table.insert(refreshers, function() for _, f in ipairs(paints) do f() end
for _, f in ipairs(rowPaints) do f() end end) local function stroke(o) local s = Instance.new("\085\073\083\116\114\111\107\101") s.ApplyStrokeMode, s.Transparency,
s.Parent = Enum.ApplyStrokeMode.Border, 0.88, o return s end local function scaler(o) local s = Instance.new("\085\073\083\099\097\108\101"); s.Parent
= o return s end local function button(parent, text, props, isOn, list) props.Text, props.Font, props.TextSize = text, FB, props.TextSize or 12 local b
= mk("\084\101\120\116\066\117\116\116\111\110", props, parent) rc(b, 11) local st, sc = stroke(b), scaler(b) local function paint() local on = isOn and
isOn() if on then b.BackgroundColor3, b.BackgroundTransparency = col("\098\116\110"), 0.08 else frost(b, 0.14) end b.TextColor3 = on and col("\098\116\110\116\101\120\116")
or col("\116\101\120\116") st.Color = col("\115\116\114\111\107\101") end themed(paint, list) b.MouseEnter:Connect(function() tw(sc, 0.2, {Scale = 1.07});
tw(st, 0.2, {Transparency = 0.45}) end) b.MouseLeave:Connect(function() tw(sc, 0.3, {Scale = 1}); tw(st, 0.3, {Transparency = 0.88}) end) b.MouseButton1Down:Connect(function()
tw(sc, 0.08, {Scale = 0.93}) end) b.MouseButton1Up:Connect(function() tw(sc, 0.2, {Scale = 1.07}) end) return b, paint end local function text(parent,
str, size, kind, props, list) props.Text, props.TextSize, props.Font = str, size, props.Font or FM props.TextXAlignment = props.TextXAlignment or Enum.TextXAlignment.Left
props.TextTruncate = Enum.TextTruncate.AtEnd local l = mk("\084\101\120\116\076\097\098\101\108", props, parent) themed(function() l.TextColor3 = col(kind)
end, list) return l end local view = mk("\067\097\110\118\097\115\071\114\111\117\112", {Size = UDim2.fromScale(1, 1), Visible = false, ZIndex = 80, BackgroundTransparency
= 1}, panel) rc(view, 20) local hidden = {} themed(function() if view.Visible then panel.BackgroundColor3, panel.BackgroundTransparency = col("\098\103"):Lerp(col("\116\101\120\116"),
0.1), glassy() end end) mk("\084\101\120\116\066\117\116\116\111\110", {Text = "", Size = UDim2.fromScale(1, 1), ZIndex = 0}, view) local back = button(view,
"\066\097\099\107", {Position = UDim2.new(1, -70, 0, 10), Size = UDim2.fromOffset(58, 30)}) local q = mk("\084\101\120\116\066\111\120", {Text = "", PlaceholderText
= "\083\101\097\114\099\104\032\097\110\121\116\104\105\110\103\044\032\116\104\101\110\032\112\114\101\115\115\032\069\110\116\101\114", ClearTextOnFocus
= false, Font = FM, TextSize = 13, TextXAlignment = Enum.TextXAlignment.Left, Position = UDim2.fromOffset(12, 48), Size = UDim2.new(1, -24, 0, 30), BackgroundTransparency
= 0}, view) rc(q, 12); pad(q, 14, 0, 14, 0) local qs = stroke(q) themed(function() frost(q, 0.12); q.TextColor3 = col("\116\101\120\116"); q.PlaceholderColor3
= col("\115\117\098"); qs.Color = accent() end) q.Focused:Connect(function() tw(qs, 0.25, {Transparency = 0.15}) end) local kind, cat, pages, token, count,
busy = MUSIC, "\084\111\112\032\104\105\116\115", nil, 0, 0, false local tabBar = mk("\070\114\097\109\101", {Position = UDim2.fromOffset(12, 10), Size
= UDim2.new(1, -90, 0, 30), BackgroundTransparency = 0}, view) rc(tabBar, 12) local slide = mk("\070\114\097\109\101", {Position = UDim2.fromOffset(3,
3), Size = UDim2.new(0.5, -4, 1, -6), BackgroundTransparency = 0}, tabBar) rc(slide, 10) themed(function() frost(tabBar, 0.1); slide.BackgroundColor3 =
col("\098\116\110") end) local tabs = {} for i, t in ipairs({{"\077\117\115\105\099", MUSIC}, {"\069\102\102\101\099\116\115", SFX}}) do local b = mk("\084\101\120\116\066\117\116\116\111\110",
{Text = t[1], Font = FB, TextSize = 13, Position = UDim2.fromScale((i - 1) / 2, 0), Size = UDim2.fromScale(0.5, 1), ZIndex = 2}, tabBar) tabs[i] = {b,
t[2]} themed(function() b.TextColor3 = kind == t[2] and col("\098\116\110\116\101\120\116") or col("\115\117\098") end) end local chips = mk("\083\099\114\111\108\108\105\110\103\070\114\097\109\101",
{Position = UDim2.fromOffset(12, 84), Size = UDim2.new(1, -24, 0, 34), BackgroundTransparency = 1, ScrollBarThickness = 3, ScrollingDirection = Enum.ScrollingDirection.X,
AutomaticCanvasSize = Enum.AutomaticSize.X, CanvasSize = UDim2.new()}, view) local cl = Instance.new("\085\073\076\105\115\116\076\097\121\111\117\116")
cl.FillDirection, cl.Padding, cl.SortOrder, cl.Parent = Enum.FillDirection.Horizontal, UDim.new(0, 6), Enum.SortOrder.LayoutOrder, chips pad(chips, 2,
3, 2, 0) local list = mk("\083\099\114\111\108\108\105\110\103\070\114\097\109\101", {Position = UDim2.fromOffset(12, 122), Size = UDim2.new(1, -24, 1,
-198), BackgroundTransparency = 1, ScrollBarThickness = 4, CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y}, view) local lay = Instance.new("\085\073\076\105\115\116\076\097\121\111\117\116")
lay.Padding, lay.SortOrder, lay.Parent = UDim.new(0, 7), Enum.SortOrder.LayoutOrder, list pad(list, 2, 2, 6, 4) local status = text(list, "", 12, "\115\117\098",
{TextXAlignment = Enum.TextXAlignment.Center, Size = UDim2.new(1, 0, 0, 26), LayoutOrder = 100000}) local function say(str) status.Text, status.Visible
= str, str ~= "" status.TextTransparency = 1; tw(status, 0.35, {TextTransparency = 0}) end local function choose(a) local id = ("\037\100"):format(a.Id)
names[id] = a.Title box.Text = id local ok, msg = saveBox() if not ok then notify(msg) end for _, f in ipairs(rowPaints) do f() end end local function
addRow(a) count = count + 1 local id, hover = ("\037\100"):format(a.Id), false local row = mk("\084\101\120\116\066\117\116\116\111\110", {Name = "\082\111\119",
Text = "", Size = UDim2.new(1, 0, 0, 48), LayoutOrder = count, BackgroundTransparency = 0}, list) rc(row, 12) local st, sc = stroke(row), scaler(row) local
tile = mk("\084\101\120\116\076\097\098\101\108", {Text = tostring(a.Title or ""):match("\091\094\037\115\037\112\093") or "\226\153\170", Font = FB, TextSize
= 15, Position = UDim2.fromOffset(7, 7), Size = UDim2.fromOffset(34, 34), BackgroundTransparency = 0}, row) rc(tile, 9) local title = text(row, a.Title
or "\085\110\116\105\116\108\101\100", 13, "\116\101\120\116", {Font = FB, Position = UDim2.fromOffset(50, 7), Size = UDim2.new(1, -80, 0, 17)}, rowPaints)
text(row, ("\037\115\032\032\226\128\162\032\032\037\115"):format(a.Artist ~= "" and a.Artist or "\085\110\107\110\111\119\110", fmt(a.Duration)), 11,
"\115\117\098", {Position = UDim2.fromOffset(50, 26), Size = UDim2.new(1, -80, 0, 14)}, rowPaints) local tick = mk("\084\101\120\116\076\097\098\101\108",
{Text = "\226\156\147", Font = FB, TextSize = 15, Position = UDim2.new(1, -28, 0, 14), Size = UDim2.fromOffset(20, 20)}, row) local function paint() local
on = cleanId(S.sound) == id if on then row.BackgroundColor3, row.BackgroundTransparency = accent(), 0.72 else frost(row, hover and 0.18 or 0.1) end st.Color
= on and accent() or col("\115\116\114\111\107\101") st.Transparency = on and 0.1 or (hover and 0.5 or 0.82) if on then tile.BackgroundColor3, tile.BackgroundTransparency
= accent(), 0 else frost(tile, 0.18) end tile.TextColor3 = on and col("\098\103") or col("\116\101\120\116") tick.TextColor3, tick.Visible = accent(),
on end themed(paint, rowPaints) row.MouseEnter:Connect(function() hover = true; paint(); tw(sc, 0.2, {Scale = 1.015}) end) row.MouseLeave:Connect(function()
hover = false; paint(); tw(sc, 0.25, {Scale = 1}) end) row.MouseButton1Click:Connect(function() sc.Scale = 0.96; tw(sc, 0.3, {Scale = 1}, Enum.EasingStyle.Back);
choose(a) end) sc.Scale = 0.9 title.TextTransparency = 1 tw(sc, 0.3, {Scale = 1}, Enum.EasingStyle.Back); tw(title, 0.4, {TextTransparency = 0}) end local
more local function fill(mine) busy, more.Visible = true, false local target, first, turns = count + 100, true, 0 while mine == token and count < target
and turns < 8 do turns = turns + 1 if not (first and count == 0) then if pages.IsFinished then break end if not pcall(function() pages:AdvanceToNextPageAsync()
end) then break end if mine ~= token then return end end first = false for i, a in ipairs(pages:GetCurrentPage()) do if mine ~= token then return end if
wanted(a) then addRow(a) end if i % 8 == 0 then task.wait() end end end if mine ~= token then return end busy, more.Visible = false, not pages.IsFinished
say(count == 0 and (must and "\078\111\032\068\114\097\103\111\110\032\066\097\108\108\032\097\117\100\105\111\032\102\111\117\110\100\032\111\110\032\082\111\098\108\111\120"
or "\078\111\116\104\105\110\103\032\102\111\117\110\100\032\045\032\116\114\121\032\097\110\111\116\104\101\114\032\119\111\114\100") or "") end local
function search(label, keyword, filter) must = filter token = token + 1 local mine = token cat, pages, count, busy = label, nil, 0, true table.clear(rowPaints)
for _, c in ipairs(list:GetChildren()) do if c.Name == "\082\111\119" then c:Destroy() end end list.CanvasPosition = Vector2.new() more.Visible = false
say("\083\101\097\114\099\104\105\110\103\046\046\046") for _, f in ipairs(paints) do f() end task.spawn(function() local ok, res = pcall(function() local
p = Instance.new("\065\117\100\105\111\083\101\097\114\099\104\080\097\114\097\109\115") p.SearchKeyword, p.AudioSubType = keyword, kind pcall(function()
p.MaxPageSize = 50 end) return AssetService:SearchAudioAsync(p) end) if mine ~= token then return end if not ok then busy = false; warn("\076\045\086\032\115\111\117\110\100\032\115\101\097\114\099\104\058\032"
.. tostring(res)); say("\083\101\097\114\099\104\032\102\097\105\108\101\100\032\045\032\115\101\101\032\116\104\101\032\070\057\032\099\111\110\115\111\108\101")
return end pages = res fill(mine) end) end more = button(list, "\076\111\097\100\032\049\048\048\032\109\111\114\101", {Size = UDim2.new(1, 0, 0, 34),
LayoutOrder = 100001, Visible = false}) more.MouseButton1Click:Connect(function() if pages and not busy then fill(token) end end) local function buildChips()
for _, c in ipairs(chips:GetChildren()) do if c:IsA("\084\101\120\116\066\117\116\116\111\110") then c.Visible = c:GetAttribute("\107\105\110\100") ==
kind.Name end end chips.CanvasPosition = Vector2.new() end for k, set in pairs(CATS) do for i, c in ipairs(set) do local b = button(chips, c[1], {Size
= UDim2.fromOffset(#c[1] * 7 + 18, 24), LayoutOrder = i}, function() return cat == c[1] and kind == k end) b:SetAttribute("\107\105\110\100", k.Name) b.MouseButton1Click:Connect(function()
q.Text = ""; search(c[1], c[2] or c[1], c[3]) end) end end buildChips() for i, t in ipairs(tabs) do t[1].MouseButton1Click:Connect(function() if kind ==
t[2] then return end kind = t[2] tw(slide, 0.35, {Position = i == 1 and UDim2.fromOffset(3, 3) or UDim2.new(0.5, 1, 0, 3)}, Enum.EasingStyle.Back) buildChips()
local c = CATS[kind][1] search(c[1], c[2] or c[1], c[3]) end) end q.FocusLost:Connect(function(enter) tw(qs, 0.3, {Transparency = 0.88}) if enter and q.Text
~= "" then search("\034" .. q.Text .. "\034", q.Text) end end) local bar = mk("\070\114\097\109\101", {Position = UDim2.new(0, 12, 1, -70), Size = UDim2.new(1,
-24, 0, 60), BackgroundTransparency = 0}, view) rc(bar, 14) local barStroke = stroke(bar) local go = button(bar, "\226\150\182", {Position = UDim2.fromOffset(10,
10), Size = UDim2.fromOffset(40, 40), TextSize = 16}, function() return true end) local now = text(bar, "\084\097\112\032\097\032\115\111\117\110\100\032\116\111\032\099\104\111\111\115\101\032\105\116",
13, "\116\101\120\116", {Font = FB, Position = UDim2.fromOffset(60, 9), Size = UDim2.new(1, -150, 0, 16)}) local time = text(bar, "", 11, "\115\117\098",
{Position = UDim2.new(1, -86, 0, 10), Size = UDim2.fromOffset(76, 14), TextXAlignment = Enum.TextXAlignment.Right}) local track = mk("\084\101\120\116\066\117\116\116\111\110",
{Text = "", Position = UDim2.fromOffset(60, 38), Size = UDim2.new(1, -72, 0, 8), BackgroundTransparency = 0}, bar) pill(track) local played = mk("\070\114\097\109\101",
{Size = UDim2.fromScale(0, 1), BackgroundTransparency = 0}, track) pill(played) themed(function() frost(bar, 0.14); barStroke.Color, barStroke.Transparency
= accent(), 0.5 frost(track, 0.25); played.BackgroundColor3 = accent() end) go.MouseButton1Click:Connect(function() if not cleanId(S.sound) then notify("\067\104\111\111\115\101\032\097\032\115\111\117\110\100\032\102\105\114\115\116")
return end toggleSound() end) track.InputBegan:Connect(function(i) if (i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch)
and snd.TimeLength > 0 then snd.TimePosition = math.clamp((i.Position.X - track.AbsolutePosition.X) / track.AbsoluteSize.X, 0, 1) * snd.TimeLength end
end) local function updateBar() local id = cleanId(S.sound) now.Text = not id and "\084\097\112\032\097\032\115\111\117\110\100\032\116\111\032\099\104\111\111\115\101\032\105\116"
or (loadState == "\108\111\097\100\105\110\103" and "\076\111\097\100\105\110\103\046\046\046" or (loadState == "\102\097\105\108\101\100" and "\067\097\110\039\116\032\112\108\097\121\032\116\104\105\115\032\111\110\101\032\104\101\114\101"
or (names[id] or ("\083\111\117\110\100\032" .. id)))) go.Text = snd.IsPlaying and "\073\073" or "\226\150\182" local len = snd.TimeLength played.Size
= UDim2.fromScale(len > 0 and math.clamp(snd.TimePosition / len, 0, 1) or 0, 1) time.Text = id and (fmt(snd.TimePosition) .. "\032\047\032" .. fmt(len))
or "" end local function showLibrary() for _, f in ipairs(paints) do f() end for _, c in ipairs(panel:GetChildren()) do if c ~= view and c:IsA("\071\117\105\079\098\106\101\099\116")
and c.ZIndex >= 60 and c.Visible then c.Visible = false; table.insert(hidden, c) end end view.Visible, view.GroupTransparency, view.Position = true, 1,
UDim2.fromOffset(0, 18) tw(panel, 0.3, {BackgroundTransparency = glassy(), BackgroundColor3 = col("\098\103"):Lerp(col("\116\101\120\116"), 0.1)}) tw(panel,
0.45, {Size = UDim2.fromOffset(360, 400)}, Enum.EasingStyle.Back) tw(view, 0.3, {GroupTransparency = 0}); tw(view, 0.45, {Position = UDim2.new()}) if not
pages and not busy then search("\084\111\112\032\104\105\116\115", "\112\111\112\032\104\105\116\115") end for _, f in ipairs(rowPaints) do f() end task.spawn(function()
ISL.barLoop = (ISL.barLoop or 0) + 1 local mine = ISL.barLoop while mine == ISL.barLoop and view.Visible and gui.Parent do updateBar(); task.wait(0.1)
end end) end back.MouseButton1Click:Connect(function() tw(view, 0.2, {GroupTransparency = 1, Position = UDim2.fromOffset(0, 18)}) tw(panel, 0.35, {Size
= UDim2.fromOffset(PW, PH)}) task.delay(S.anim and 0.22 / S.speed or 0, function() view.Visible = false panel.BackgroundTransparency, panel.BackgroundColor3
= 0, col("\098\103"):Lerp(col("\112\097\110\101\108\050"), 0.45) for _, c in ipairs(hidden) do c.Visible = true end table.clear(hidden) end) end) local
open = button(headL, "\076\105\098\114\097\114\121", {Position = UDim2.new(1, -124, 0, 10), Size = UDim2.fromOffset(72, 22), TextSize = 11}) open.MouseButton1Click:Connect(showLibrary)
regSearch("\083\111\117\110\100\032\108\105\098\114\097\114\121", "\083\101\097\114\099\104\032\082\111\098\108\111\120\032\109\117\115\105\099\032\097\110\100\032\115\111\117\110\100\032\101\102\102\101\099\116\115",
"\084\111\112\032\098\097\114", function() openSound(); showLibrary() end, avChip) end) if not okLib then warn("\091\076\045\086\093\032\115\111\117\110\100\032\108\105\098\114\097\114\121\058\032"
.. tostring(errLib)) end regSearch("\080\114\111\102\105\108\101\032\115\111\117\110\100", "\065\100\100\032\097\032\082\111\098\108\111\120\032\115\111\117\110\100\032\073\068\032\116\111\032\121\111\117\114\032\112\114\111\102\105\108\101\032\112\105\099\116\117\114\101",
"\084\111\112\032\098\097\114", function() openSound() end, avChip) end logo.MouseButton1Click:Connect(function() go("\072\111\109\101") end) local rh
= mk("\084\101\120\116\066\117\116\116\111\110", {AnchorPoint = Vector2.new(1, 1), Position = UDim2.new(1, -5, 1, -5), Size = UDim2.fromOffset(30, 30),
Text = "", ZIndex = 30}, win) fx(rh, 1.25) for i = 1, 2 do local l = mk("\070\114\097\109\101", {AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5,
i * 2 - 3, 0.5, i * 2 - 3), Size = UDim2.fromOffset(16 - i * 5, 2), Rotation = -45, ZIndex = 31, BackgroundTransparency = 0}, rh) th(l, "\115\117\098\098\103")
end local dragging, resizing = false, false local dStart, dPos, rStart, rSize ISL.Y() local function isPress(i) return i.UserInputType == Enum.UserInputType.MouseButton1
or i.UserInputType == Enum.UserInputType.Touch end local glide, goalPos, lastGhost local lift = mk("\070\114\097\109\101", {Position = UDim2.fromOffset(3,
3), Size = UDim2.new(1, -6, 1, -6), BackgroundTransparency = 1, ZIndex = 29}, win) rc(lift, 25) local liftLine = mk("\085\073\083\116\114\111\107\101",
{Thickness = 2.5, Color = Color3.new(1, 1, 1), Transparency = 1}, lift) local function ghost() local g = mk("\070\114\097\109\101", {Position = win.Position,
Size = UDim2.fromOffset(win.Size.X.Offset * ws.Scale, win.Size.Y.Offset * ws.Scale), BackgroundTransparency = 1, ZIndex = 0}, gui) corner(g, 28 * RAD[S.round])
local st = mk("\085\073\083\116\114\111\107\101", {Thickness = 1.5, Color = ACC[S.accent][2] or Color3.new(1, 1, 1), Transparency = 0.45}, g) tw(st, 0.35,
{Transparency = 1}, Enum.EasingStyle.Sine) task.delay(0.4 / S.speed, function() g:Destroy() end) end local function startGlide() if glide then return end
glide = RunService.RenderStepped:Connect(function(dt) local p = win.Position local k = S.anim and (1 - math.exp(-22 * dt)) or 1 local dx, dy = goalPos.X.Offset
- p.X.Offset, goalPos.Y.Offset - p.Y.Offset win.Position = UDim2.fromOffset(p.X.Offset + dx * k, p.Y.Offset + dy * k) if S.anim and math.abs(dx) + math.abs(dy)
> 30 and os.clock() - lastGhost > 0.06 then lastGhost = os.clock() ghost() end if not dragging and math.abs(dx) + math.abs(dy) < 1 then win.Position =
goalPos glide:Disconnect() glide = nil end end) end dragbar.InputBegan:Connect(function(i) if isPress(i) then dragging = true goalPos, lastGhost = win.Position,
0 tw(ws, 0.3, {Scale = K * 1.025}, Enum.EasingStyle.Back) tw(liftLine, 0.2, {Transparency = 0.35}) startGlide() dStart = i.Position dPos = win.Position
end end) rh.InputBegan:Connect(function(i) if isPress(i) then resizing = true rStart = i.Position rSize = curSize() end end) UIS.InputChanged:Connect(function(i)
if i.UserInputType ~= Enum.UserInputType.MouseMovement and i.UserInputType ~= Enum.UserInputType.Touch then return end if dragging then local d = i.Position
- dStart goalPos = UDim2.fromOffset(dPos.X.Offset + d.X, dPos.Y.Offset + d.Y) elseif resizing then local d = (i.Position - rStart) / K local v = cam.ViewportSize
local w = math.clamp(rSize.X + d.X, WMIN.X, math.max(WMIN.X, math.min(WMAX.X, (v.X - 20) / K))) local h = math.clamp(rSize.Y + d.Y, WMIN.Y, math.max(WMIN.Y,
math.min(WMAX.Y, (v.Y - 20) / K))) win.Size = UDim2.fromOffset(w, h) end end) UIS.InputEnded:Connect(function(i) if isPress(i) then if dragging then tw(ws,
0.45, {Scale = K}, Enum.EasingStyle.Back) tw(liftLine, 0.45, {Transparency = 1}) end dragging = false resizing = false end end) end ISL.Y() do local bl
= Lighting:FindFirstChild("\076\086\095\071\108\097\115\115\066\108\117\114") or Instance.new("\066\108\117\114\069\102\102\101\099\116") bl.Name = "\076\086\095\071\108\097\115\115\066\108\117\114"
bl.Size = 0 bl.Parent = Lighting local lastWant = 0 ISL.blur = function() local want = 0 if S.blur and winOn and not minimized and not autoLite then want
= math.floor((({2, 4, 6, 8})[S.glass] or 4) * RQ[S.res].blur + 0.5) end if want ~= lastWant then lastWant = want TweenService:Create(bl, TweenInfo.new(0.45,
Enum.EasingStyle.Quad), {Size = want}):Play() end end gui.Destroying:Connect(function() pcall(function() bl:Destroy() end) end) task.spawn(function() while
gui.Parent do task.wait(0.25) ISL.blur() local wantLive = S.live and not autoLite if live.Visible ~= wantLive then live.Visible = wantLive end local on
= wantLive and winOn and not minimized for _, x in ipairs(ripples) do if on and x.PlaybackState == Enum.PlaybackState.Paused then x:Play() elseif not on
and x.PlaybackState == Enum.PlaybackState.Playing then x:Pause() end end end end) end applyRes = function() resVer = resVer + 1 local q = RQ[S.res] for
i = #strokes, 1, -1 do local e = strokes[i] if e[1].Parent then e[1].Thickness = e[2] * q.line else table.remove(strokes, i) end end local size = "\038\119\061"
.. q.thumb .. "\038\104\061" .. q.thumb local isize = "\038\119\061" .. q.icon .. "\038\104\061" .. q.icon for n, d in ipairs(gui:GetDescendants()) do
if d:IsA("\073\109\097\103\101\076\097\098\101\108") or d:IsA("\073\109\097\103\101\066\117\116\116\111\110") then local im = d.Image local img = im if
im:find("\114\098\120\116\104\117\109\098\058\047\047\116\121\112\101\061\065\118\097\116\097\114", 1, true) then img = im:gsub("\038\119\061\037\100\043\038\104\061\037\100\043",
size) elseif im:find("\114\098\120\116\104\117\109\098\058\047\047\116\121\112\101\061\071\097\109\101\073\099\111\110", 1, true) then img = im:gsub("\038\119\061\037\100\043\038\104\061\037\100\043",
isize) end if img ~= im then d.Image = img end end if n % 400 == 0 then task.wait() end end ISL.blur() end local frames = 0 local ox, oy, ex = 0, 22, 90
local t0 = os.clock() local lastCur = nil local AV = { gap = 10, line = 3, rest = 13, limX = 14, lift = 22, vy = 0, readyY = false, reach = 0.7, kick =
110, bounce = 0.6, vx = 0, readyX = true, ev = 0, sx = 0, sxv = 0, sy = 0, syv = 0, flash = 0, img = avHold.AvBox.Av, } function AV.step(p, v, target,
lim, ready, dt) local atWall = math.abs(target) >= lim local side = target > 0 and 1 or -1 local hit = 0 local n = math.max(1, math.ceil(dt * RQ[S.res].sim))
local h = dt / n for _ = 1, n do local damp = (atWall and not ready) and 7 or 16 v = v + ((target - p) * 90 - v * damp) * h p = p + v * h if atWall and
(p - target) * side >= 0 then p = target local speed = math.abs(v) if ready then speed = math.max(speed, AV.kick / AV.bounce) ready = false hit = 1 elseif
speed > 40 then hit = math.max(hit, 0.35) end v = speed > 12 and -side * speed * AV.bounce or 0 end end if not atWall or math.abs(p - side * lim) > 8 then
ready = true end return p, v, ready, hit end function AV.wobble(q, v, dt) local n = math.max(1, math.ceil(dt * RQ[S.res].sim)) for _ = 1, n do v = v +
(-q * 220 - v * 11) * (dt / n) q = q + v * (dt / n) end return q, v end ISL.Y() local function pop() if S.anim then AV.sxv, AV.syv, AV.flash = 1, 1, 1
end end AV.img.MouseButton1Click:Connect(pop) avHold.Hit.MouseButton1Click:Connect(pop) RunService.RenderStepped:Connect(function(dt) frames = frames +
1 if S.anim then local target = VIGK[S.vig] if math.abs(target - vigCur) > 0.002 then vigCur = vigCur + (target - vigCur) * math.min(1, dt * 7 * S.speed)
applyVig(vigCur) end end if cur == "\072\111\109\101" and S.avatar and win.Visible and not minimized then local t = os.clock() - t0 local step = math.min(dt,
1 / 20) if lastCur ~= "\072\111\109\101" then ex, AV.ev = 90, 0 end local m = UIS:GetMouseLocation() local half = win.AbsoluteSize / 2 local c = win.AbsolutePosition
+ half local nx = math.clamp((m.X - c.X) / math.max(1, half.X * AV.reach), -1, 1) local ny = math.clamp((m.Y - c.Y) / math.max(1, half.Y * AV.reach), -1,
1) local limX = nx > 0 and AV.gap or AV.limX local tx = -nx * limX local ty = AV.lift * (1 + math.min(ny, 0)) if S.anim and S.uiq >= 2 then local hit ox,
AV.vx, AV.readyX, hit = AV.step(ox, AV.vx, tx, limX, AV.readyX, step) if hit > 0 then AV.sxv = -1.3 * hit end local hitY oy, AV.vy, AV.readyY, hitY = AV.step(oy,
AV.vy, ty, AV.lift, AV.readyY, step) if hitY > 0 then AV.syv = -1.3 * hitY end AV.flash = math.max(AV.flash * math.exp(-3.5 * step), hit, hitY) local sdt
= step * S.speed AV.ev = AV.ev + (-ex * 45 - AV.ev * 9.5) * sdt ex = ex + AV.ev * sdt else ox, oy, ex = tx, ty, 0 AV.vx, AV.vy, AV.sx, AV.sxv, AV.sy, AV.syv,
AV.flash = 0, 0, 0, 0, 0, 0 end AV.sx, AV.sxv = AV.wobble(AV.sx, AV.sxv, step) AV.sy, AV.syv = AV.wobble(AV.sy, AV.syv, step) local breathe = (S.anim and
S.uiq >= 2) and math.floor(math.sin(t * 1.1) * 0.006 * 2000 + 0.5) / 2000 or 0 local wide = 1 + AV.sx - AV.sy * 0.6 local nSize = UDim2.fromScale(wide,
1 + AV.sy - AV.sx * 0.6 + breathe) if nSize ~= AV.lSize then AV.lSize = nSize; AV.img.Size = nSize end local nPos = UDim2.fromScale(0.5 + (ox < 0 and (1
- wide) / 2 or 0), 1) if nPos ~= AV.lPos then AV.lPos = nPos; AV.img.Position = nPos end local hPos if S.uiq >= 2 then hPos = UDim2.new(1, -AV.rest - ox
+ ex, 1, -AV.line - math.max(0, AV.lift - oy)) else hPos = UDim2.new(1, -AV.rest, 1, -AV.line) end if hPos ~= AV.lHold then AV.lHold = hPos; avHold.Position
= hPos end if S.uiq == 3 then local gT = math.floor((0.88 + math.sin(t * 1.5) * 0.04 - AV.flash * 0.1) * 500 + 0.5) / 500 if gT ~= AV.lGlow then AV.lGlow
= gT; glow.BackgroundTransparency = gT end end end lastCur = cur end) ISL.Y() local function perfStat(name) local ok, v = pcall(function() return Stats.PerformanceStats[name]:GetValue()
end) if ok and type(v) == "\110\117\109\098\101\114" then return v end return nil end task.spawn(function() while gui.Parent do task.wait(0.5) local f
= frames frames = 0 fps = math.floor(f / 0.5 + 0.5) if win.Visible and not minimized then if fps < 40 then lowN = lowN + 1 else lowN = math.max(0, lowN
- 1) end if lowN >= 4 and not autoLite then autoLite = true ISL.blur() notify("\076\111\119\032\102\114\097\109\101\032\114\097\116\101\032\045\032\103\108\097\115\115\032\098\108\117\114\032\116\117\114\110\101\100\032\111\102\102\032\116\111\032\107\101\101\112\032\116\104\105\110\103\115\032\115\109\111\111\116\104")
end end local ok, p = pcall(function() return Stats.Network.ServerStatsItem["\068\097\116\097\032\080\105\110\103"]:GetValue() end) ping = ok and math.floor(p
+ 0.5) or 0 mem = math.floor(Stats:GetTotalMemoryUsageMb() + 0.5) local cms, gms = perfStat("\067\080\085"), perfStat("\071\080\085") perfLive = (cms ~=
nil and gms ~= nil) cpuMs = cms or 0 gpuMs = gms or 0 if island.Visible and ISL.stats then ISL.stats() end local perfOn = win.Visible and cur == "\083\101\116\116\105\110\103\115"
and ISL.tab == "\080\101\114\102\111\114\109\097\110\099\101" if win.Visible then table.remove(hist, 1) table.insert(hist, fps) for i, b in ipairs(perfOn
and gbars or {}) do b.Size = UDim2.new(1 / NB - 0.004, 0, math.clamp(hist[i] / 180, 0.02, 1), 0) end pv1.Text = fps .. "\032\102\112\115" pc1.Text = fps
>= 55 and "\083\109\111\111\116\104" or (fps >= 30 and "\079\107\097\121" or "\076\111\119") pv2.Text = ping .. "\032\109\115" pc2.Text = ping < 60 and
"\069\120\099\101\108\108\101\110\116" or (ping < 120 and "\071\111\111\100" or "\083\108\111\119") pSetWifi(ping < 60 and 5 or (ping < 100 and 4 or (ping
< 150 and 3 or (ping < 250 and 2 or 1))), false) pv3.Text = perfLive and ("\037\046\049\102\032\109\115"):format(cpuMs) or "\045\045" pc3.Text = perfLive
and "\080\101\114\032\102\114\097\109\101" or "\078\111\116\032\097\118\097\105\108\097\098\108\101" pSetCpu(perfLive and math.clamp(math.ceil(cpuMs /
16.7 * 5), 1, 5) or 0, false) pv4.Text = perfLive and ("\037\046\049\102\032\109\115"):format(gpuMs) or "\045\045" pc4.Text = perfLive and "\080\101\114\032\102\114\097\109\101"
or "\078\111\116\032\097\118\097\105\108\097\098\108\101" pSetGpu(perfLive and math.clamp(math.ceil(gpuMs / 16.7 * 5), 1, 5) or 0, false) end end end)
task.spawn(function() local lastSave, last, acc, focused, dashTick = 0, os.clock(), 0, true, 0 local session UIS.WindowFocused:Connect(function() focused
= true end) UIS.WindowFocusReleased:Connect(function() focused = false end) Players.PlayerRemoving:Connect(function(p) if p == lp then saveAll() end end)
while gui.Parent do task.wait(0.5) local now = os.clock() if focused then acc = acc + math.min(now - last, 5) end last = now local step = math.floor(acc)
if step < 1 then continue end acc = acc - step sessionSecs = sessionSecs + step if cur then pageTime[cur] = pageTime[cur] + step end if nameReady then
local today = tostring(math.floor((os.time() + os.time(os.date("\042\116")) - os.time(os.date("\033\042\116"))) / 86400)) data.days[today] = data.days[today]
or {} data.days[today][gameName] = (data.days[today][gameName] or 0) + step data.games[gameName] = game.GameId local d = os.date("\042\116") local slot
= d.hour < 8 and 1 or d.hour < 12 and 2 or d.hour < 18 and 3 or 4 local hk = ((d.wday + 5) % 7 + 1) .. "\045" .. slot data.hours = data.hours or {} data.hours[hk]
= (data.hours[hk] or 0) + step data.sessions = data.sessions or {} if not session then session = {g = gameName, t = os.time(), d = 0} table.insert(data.sessions,
1, session) data.sessions[61] = nil end session.d = session.d + step end meta.Text = metaTxt() infoVals["\080\108\097\121\101\114\115"].Text = tostring(#Players:GetPlayers())
infoVals["\065\100\109\105\110\032\115\101\114\118\101\114"].Text = RepStorage:FindFirstChild("\065\100\109\105\110\065\099\116\105\111\110") and "\067\111\110\110\101\099\116\101\100"
or "\078\111\116\032\102\111\117\110\100" infoVals["\077\101\109\111\114\121"].Text = mem .. "\032\077\066" checkMeet() for _, f in ipairs(admUpd) do f()
end do local ac = admCount() local stxt = (ac == 0) and "\065\100\109\105\110\115\032\111\102\102\108\105\110\101" or ("\065\100\109\105\110\115\032\032\045\032\032"
.. ac .. "\032\111\110\108\105\110\101") if statT.Text ~= stxt then statT.Text = stxt end local scol = (ac > 0) and GREEN or OFFC sdot.BackgroundColor3
= scol sring.BackgroundColor3 = scol end achTick() if win.Visible and cur == "\083\101\116\116\105\110\103\115" and ISL.tab == "\065\099\116\105\118\105\116\121"
then refreshActivity() dashTick = dashTick + step if dashTick >= 20 and dashRefresh then dashTick = 0; dashRefresh() end end lastSave = lastSave + step
if lastSave >= 5 then lastSave = 0; saveAll() end end end) pcall(function() script.Destroying:Connect(function() saveAll(); gui:Destroy() end) end) retheme()
recorner() shadeRefresh() live.Visible = S.live glow.Visible = S.uiq == 3 avChip.Visible = S.pill avHold.Visible = S.avatar S.quick = true meta.Text =
metaTxt() do local open = false local function show() if open then return end open = true local owner = BUILD == "\111\119\110\101\114" local pages = {
{"\087\101\108\099\111\109\101", "\076\045\086", "\087\101\108\099\111\109\101\044\032" .. lp.DisplayName, "\072\101\114\101\032\105\115\032\097\032\113\117\105\099\107\032\116\111\117\114\032\111\102\032\076\045\086\046\032\073\116\032\115\104\111\119\115\032\117\112\032\101\097\099\104\032\116\105\109\101\032\121\111\117\032\111\112\101\110\032\076\045\086\032\117\110\116\105\108\032\121\111\117\032\116\105\099\107\032\078\101\118\101\114\032\115\104\111\119\032\097\103\097\105\110\046",
{"\072\111\109\101\032\102\111\114\032\113\117\105\099\107\032\097\099\116\105\111\110\115", "\076\105\098\114\097\114\121\032\102\111\114\032\115\101\114\118\101\114\032\097\110\100\032\112\108\097\121\101\114\032\116\111\111\108\115",
"\083\101\116\116\105\110\103\115\032\102\111\114\032\101\118\101\114\121\116\104\105\110\103\032\101\108\115\101"}}, {"\071\101\116\116\105\110\103\032\097\114\111\117\110\100",
"\062", "\071\101\116\116\105\110\103\032\097\114\111\117\110\100", "\083\119\105\116\099\104\032\112\097\103\101\115\032\119\105\116\104\032\116\104\101\032\112\105\108\108\032\097\116\032\116\104\101\032\116\111\112\044\032\111\114\032\115\101\097\114\099\104\032\102\111\114\032\097\110\121\116\104\105\110\103\032\119\105\116\104\032\116\104\101\032\109\097\103\110\105\102\105\101\114\046",
{"\070\050\032\111\114\032\082\105\103\104\116\083\104\105\102\116\032\115\104\111\119\115\032\111\114\032\104\105\100\101\115\032\076\045\086", "\084\104\101\032\045\032\098\117\116\116\111\110\032\115\104\114\105\110\107\115\032\105\116\032\116\111\032\097\032\109\105\110\105\032\098\097\114",
"\068\114\097\103\032\116\104\101\032\099\111\114\110\101\114\032\116\111\032\114\101\115\105\122\101"}}, {"\080\114\111\102\105\108\101\032\115\111\117\110\100",
"\126", "\089\111\117\114\032\112\114\111\102\105\108\101\032\115\111\117\110\100", "\071\105\118\101\032\121\111\117\114\032\112\114\111\102\105\108\101\032\112\105\099\116\117\114\101\032\105\116\115\032\111\119\110\032\115\111\117\110\100\032\117\115\105\110\103\032\097\032\082\111\098\108\111\120\032\115\111\117\110\100\032\073\068\046",
{"\067\108\105\099\107\032\121\111\117\114\032\112\105\099\116\117\114\101\032\097\116\032\116\104\101\032\116\111\112\032\114\105\103\104\116", "\080\097\115\116\101\032\097\032\115\111\117\110\100\032\073\068\032\097\110\100\032\112\114\101\115\115\032\083\097\118\101",
"\067\108\105\099\107\032\121\111\117\114\032\097\118\097\116\097\114\032\111\110\032\072\111\109\101\032\116\111\032\112\108\097\121\032\105\116"}}, {"\076\105\098\114\097\114\121",
"\043", "\083\101\114\118\101\114\032\097\110\100\032\112\108\097\121\101\114\032\116\111\111\108\115", "\067\108\105\099\107\032\097\032\116\105\108\101\032\116\111\032\117\115\101\032\105\116\044\032\111\114\032\112\105\099\107\032\097\032\112\108\097\121\101\114\032\102\105\114\115\116\032\102\111\114\032\116\104\101\032\112\108\097\121\101\114\032\116\111\111\108\115\046",
{"\072\101\097\108\044\032\097\110\100\032\116\121\112\101\032\097\032\110\117\109\098\101\114\032\102\111\114\032\083\112\101\101\100", "\071\111\032\116\111\032\111\114\032\066\114\105\110\103\032\097\032\115\101\108\101\099\116\101\100\032\112\108\097\121\101\114",
"\084\080\032\116\111\111\108\058\032\101\113\117\105\112\032\105\116\032\097\110\100\032\099\108\105\099\107\032\097\032\115\112\111\116"}}, {"\077\097\107\101\032\105\116\032\121\111\117\114\115",
"\083", "\077\097\107\101\032\105\116\032\121\111\117\114\115", "\083\101\116\116\105\110\103\115\032\107\101\101\112\115\032\121\111\117\114\032\115\116\097\116\115\032\097\110\100\032\108\101\116\115\032\121\111\117\032\099\104\097\110\103\101\032\104\111\119\032\076\045\086\032\108\111\111\107\115\032\097\110\100\032\109\111\118\101\115\046",
{"\065\099\116\105\118\105\116\121\044\032\097\099\104\105\101\118\101\109\101\110\116\115\032\097\110\100\032\112\101\114\102\111\114\109\097\110\099\101",
"\067\111\108\111\114\115\044\032\114\111\117\110\100\110\101\115\115\032\097\110\100\032\085\108\116\114\097\032\103\108\097\115\115", "\082\101\115\111\108\117\116\105\111\110\032\097\110\100\032\097\110\105\109\097\116\105\111\110\032\115\112\101\101\100"}},
BUILD == "\111\119\110\101\114" and {"\079\119\110\101\114\032\098\117\105\108\100", "\064", "\084\104\101\032\111\119\110\101\114\032\098\117\105\108\100",
"\084\104\101\032\065\100\109\105\110\115\032\108\105\115\116\032\097\116\032\116\104\101\032\116\111\112\032\115\104\111\119\115\032\119\104\111\032\105\115\032\111\110\108\105\110\101\032\097\110\100\032\108\101\116\115\032\121\111\117\032\109\097\110\097\103\101\032\121\111\117\114\032\116\101\097\109\046",
{"\065\100\100\032\111\114\032\114\101\109\111\118\101\032\116\101\115\116\101\114\115\032\097\110\100\032\097\100\109\105\110\115", "\075\101\101\112\032\116\104\105\115\032\102\105\108\101\032\112\114\105\118\097\116\101",
"\084\104\101\032\115\101\114\118\101\114\032\099\104\101\099\107\115\032\097\100\109\105\110\032\097\099\116\105\111\110\115"}} or role == "\109\111\100"
and {"\077\111\100\032\098\117\105\108\100", "\064", "\077\111\100\115", "\080\114\101\115\115\032\077\111\100\032\111\110\032\072\111\109\101\032\116\111\032\115\101\110\100\032\097\110\032\097\110\110\111\117\110\099\101\109\101\110\116\032\116\111\032\101\118\101\114\121\111\110\101\032\114\117\110\110\105\110\103\032\076\045\086\046",
{"\080\105\099\107\032\104\111\119\032\108\111\110\103\032\105\116\032\115\116\097\121\115\032\117\112", "\068\101\108\101\116\101\032\109\111\100\032\097\110\110\111\117\110\099\101\109\101\110\116\115",
"\077\111\100\115\032\099\097\110\110\111\116\032\098\097\110\032\097\110\121\111\110\101"}} or {"\084\101\115\116\101\114\032\098\117\105\108\100", "\064",
"\084\104\101\032\116\101\115\116\101\114\032\098\117\105\108\100", "\080\114\101\115\115\032\084\101\115\116\101\114\032\111\110\032\072\111\109\101\032\116\111\032\115\101\101\032\119\104\097\116\032\076\045\086\032\099\097\110\032\100\111\046",
{"\084\114\121\032\101\118\101\114\121\032\112\097\103\101", "\082\101\097\100\032\097\110\110\111\117\110\099\101\109\101\110\116\115\032\102\114\111\109\032\116\104\101\032\116\101\097\109",
"\082\101\112\111\114\116\032\097\110\121\116\104\105\110\103\032\116\104\097\116\032\108\111\111\107\115\032\098\114\111\107\101\110"}}, {"\073\110\032\116\101\115\116\105\110\103",
"\033", "\083\116\105\108\108\032\105\110\032\116\101\115\116\105\110\103", "\076\045\086\032\105\115\032\115\116\105\108\108\032\098\101\105\110\103\032\098\117\105\108\116\044\032\115\111\032\115\111\109\101\032\098\117\116\116\111\110\115\032\097\110\100\032\102\101\097\116\117\114\101\115\032\109\097\121\032\110\111\116\032\119\111\114\107\032\121\101\116\046\032\084\104\097\110\107\115\032\102\111\114\032\116\101\115\116\105\110\103\032\105\116\033",
{"\084\104\105\115\032\105\115\032\097\110\032\101\097\114\108\121\032\118\101\114\115\105\111\110", "\084\104\105\110\103\115\032\119\105\108\108\032\107\101\101\112\032\105\109\112\114\111\118\105\110\103",
"\082\101\112\111\114\116\032\112\114\111\098\108\101\109\115\032\105\110\032\083\101\116\116\105\110\103\115\032\062\032\066\117\103\115"}}, } local accent
= ACC[S.accent][2] or col("\116\101\120\116") local shade = mk("\084\101\120\116\066\117\116\116\111\110", {Name = "\071\117\105\100\101", Text = "", Size
= UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(0, 0, 0), BackgroundTransparency = 1, ZIndex = 400}, win) corner(shade, 28 * RAD[S.round]) local
card = mk("\067\097\110\118\097\115\071\114\111\117\112", {AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0.5, 40), Size = UDim2.fromOffset(660,
400), GroupTransparency = 1}, shade) card.BackgroundColor3 = col("\098\103"):Lerp(col("\112\097\110\101\108\050"), 0.45) card.BackgroundTransparency =
({0.03, 0.1, 0.18, 0.22})[S.glass] rc(card, 28); glass(card, 28) local scale = mk("\085\073\083\099\097\108\101", {Scale = 0.9}, card) local topGlow =
mk("\070\114\097\109\101", {Size = UDim2.new(1, 0, 0, 130), BackgroundTransparency = 0, BackgroundColor3 = accent}, card) mk("\085\073\071\114\097\100\105\101\110\116",
{Rotation = 90, Transparency = NumberSequence.new(0.86, 1)}, topGlow) local rail = mk("\070\114\097\109\101", {Position = UDim2.fromOffset(14, 14), Size
= UDim2.new(0, 180, 1, -28)}, card) th(rail, "\112\097\110\101\108"); rc(rail, 20); sk(rail, 0.88); glassAuto(rail, 20) T(rail, "\076\045\086\032\103\117\105\100\101",
15, "\116\101\120\116", {Position = UDim2.fromOffset(18, 16), Size = UDim2.new(1, -36, 0, 20)}) local hl = mk("\070\114\097\109\101", {Position = UDim2.fromOffset(10,
50), Size = UDim2.new(1, -20, 0, 34)}, rail) th(hl, "\098\116\110"); pill(hl) local i, nextB = 1, nil local draw local names = {} for n, p in ipairs(pages)
do local b = mk("\084\101\120\116\066\117\116\116\111\110", {Text = p[1], Font = FB, TextSize = 13, Position = UDim2.fromOffset(10, 50 + (n - 1) * 40),
Size = UDim2.new(1, -20, 0, 34), ZIndex = 2}, rail) names[n] = b b.MouseButton1Click:Connect(function() i = n; draw() end) end local page = mk("\067\097\110\118\097\115\071\114\111\117\112",
{Position = UDim2.fromOffset(212, 14), Size = UDim2.new(1, -226, 0, 306)}, card) local badge = mk("\070\114\097\109\101", {Position = UDim2.fromOffset(14,
14), Size = UDim2.fromOffset(62, 62)}, page) th(badge, "\098\116\110"); rc(badge, 18) local glyph = T(badge, "", 22, "\098\116\110\116\101\120\116", {Size
= UDim2.fromScale(1, 1), align = Enum.TextXAlignment.Center}) local step = T(page, "", 11, "\115\117\098", {Position = UDim2.fromOffset(92, 22), Size =
UDim2.new(1, -100, 0, 14)}) local title = T(page, "", 22, "\116\101\120\116", {Position = UDim2.fromOffset(92, 40), Size = UDim2.new(1, -100, 0, 28)})
local body = T(page, "", 14, "\115\117\098", {Font = FR, wrap = true, Position = UDim2.fromOffset(14, 92), Size = UDim2.new(1, -28, 0, 48)}) body.TextYAlignment
= Enum.TextYAlignment.Top local points = {} for n = 1, 3 do local row = mk("\070\114\097\109\101", {Position = UDim2.fromOffset(14, 150 + (n - 1) * 50),
Size = UDim2.new(1, -28, 0, 42)}, page) th(row, "\112\097\110\101\108\050"); rc(row, 14); sk(row, 0.9) local dot = mk("\070\114\097\109\101", {Position
= UDim2.fromOffset(16, 17), Size = UDim2.fromOffset(8, 8)}, row) th(dot, "\098\116\110"); pill(dot) local txt = T(row, "", 13, "\116\101\120\116", {Font
= FM, Position = UDim2.fromOffset(36, 0), Size = UDim2.new(1, -44, 1, 0)}) points[n] = {row = row, txt = txt} end local track = mk("\070\114\097\109\101",
{Position = UDim2.new(0, 226, 1, -68), Size = UDim2.new(1, -254, 0, 4)}, card) th(track, "\116\101\120\116\098\103"); track.BackgroundTransparency = 0.9;
pill(track) local fill = mk("\070\114\097\109\101", {Size = UDim2.fromScale(0, 1)}, track) th(fill, "\098\116\110"); pill(fill) local keys local never
= false local function close() if keys then keys:Disconnect(); keys = nil end data.guideNever = never saveAll() tw(card, 0.25, {GroupTransparency = 1,
Position = UDim2.new(0.5, 0, 0.5, 40)}) tw(scale, 0.3, {Scale = 0.92}) tw(shade, 0.3, {BackgroundTransparency = 1}) task.delay(S.anim and 0.32 / S.speed
or 0, function() shade:Destroy(); open = false end) end draw = function() local p = pages[i] glyph.Text, title.Text, body.Text = p[2], p[3], p[4] step.Text
= "\083\084\069\080\032" .. i .. "\032\079\070\032" .. #pages nextB.Text = i == #pages and "\071\111\116\032\105\116" or "\078\101\120\116" tw(hl, 0.45,
{Position = UDim2.fromOffset(10, 50 + (i - 1) * 40)}, Enum.EasingStyle.Back) for n, b in ipairs(names) do tw(b, 0.25, {TextColor3 = n == i and col("\098\116\110\116\101\120\116")
or col("\115\117\098")}) end tw(fill, 0.5, {Size = UDim2.fromScale(i / #pages, 1)}) page.GroupTransparency = 1 page.Position = UDim2.fromOffset(236, 14)
tw(page, 0.45, {GroupTransparency = 0, Position = UDim2.fromOffset(212, 14)}) badge.Rotation = -25 tw(badge, 0.6, {Rotation = 0}, Enum.EasingStyle.Back)
for n, pt in ipairs(points) do pt.txt.Text = p[5][n] pt.row.Position = UDim2.fromOffset(44, 150 + (n - 1) * 50) task.delay(S.anim and n * 0.07 / S.speed
or 0, function() tw(pt.row, 0.45, {Position = UDim2.fromOffset(14, 150 + (n - 1) * 50)}, Enum.EasingStyle.Back) end) end end local function button(text,
pos, w, main, cb) local b = mk("\084\101\120\116\066\117\116\116\111\110", {Text = text, Font = FB, TextSize = 14, Position = pos, Size = UDim2.fromOffset(w,
36)}, card) th(b, main and "\098\116\110" or "\112\097\110\101\108\050"); th(b, main and "\098\116\110\116\101\120\116" or "\116\101\120\116"); pill(b);
fx(b, 1.06) b.MouseButton1Click:Connect(cb) return b end button("\083\107\105\112", UDim2.new(0, 226, 1, -52), 86, false, close) local tick = mk("\084\101\120\116\066\117\116\116\111\110",
{Text = "", Position = UDim2.new(0, 318, 1, -46), Size = UDim2.fromOffset(112, 24)}, card) local box = mk("\070\114\097\109\101", {Position = UDim2.fromOffset(0,
3), Size = UDim2.fromOffset(18, 18)}, tick) th(box, "\112\097\110\101\108\050"); rc(box, 5); sk(box, 0.4) local mark = mk("\070\114\097\109\101", {AnchorPoint
= Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(0, 0)}, box) th(mark, "\098\116\110"); rc(mark, 3) T(tick, "\078\101\118\101\114\032\115\104\111\119\032\097\103\097\105\110",
10, "\116\101\120\116", {Position = UDim2.fromOffset(23, 0), Size = UDim2.new(1, -23, 1, 0)}) tick.MouseButton1Click:Connect(function() never = not never
tw(mark, 0.3, {Size = never and UDim2.fromOffset(10, 10) or UDim2.fromOffset(0, 0)}, Enum.EasingStyle.Back) end) button("\066\097\099\107", UDim2.new(1,
-228, 1, -52), 90, false, function() if i > 1 then i = i - 1; draw() end end) nextB = button("\078\101\120\116", UDim2.new(1, -128, 1, -52), 100, true,
function() if i == #pages then close() else i = i + 1; draw() end end) keys = UIS.InputBegan:Connect(function(input) if not win.Visible or UIS:GetFocusedTextBox()
then return end if input.KeyCode == Enum.KeyCode.Right and i < #pages then i = i + 1; draw() elseif input.KeyCode == Enum.KeyCode.Left and i > 1 then i
= i - 1; draw() end end) draw() tw(shade, 0.35, {BackgroundTransparency = 0.4}) tw(card, 0.4, {GroupTransparency = 0, Position = UDim2.fromScale(0.5, 0.5)})
tw(scale, 0.55, {Scale = 1}, Enum.EasingStyle.Back) end SR.showGuide = show regSearch("\072\111\119\032\105\116\032\119\111\114\107\115", "\083\104\111\119\032\116\104\101\032\119\101\108\099\111\109\101\032\103\117\105\100\101\032\097\103\097\105\110",
"\071\117\105\100\101", show, nil) end pcall(function() gui:SetAttribute("\076\086\066\117\105\108\116", true) end) task.spawn(function() local waited
= 0 while not gui:GetAttribute("\076\086\083\112\108\097\115\104\068\111\110\101") and waited < 9 do task.wait(0.05) waited = waited + 0.05 end setOpen(true)
go("\072\111\109\101") setTab("\065\099\116\105\118\105\116\121") task.delay(1, function() achSet("\102\105\114\115\116", 1) end) if not data.guideNever
then task.delay(1.8, SR.showGuide) end if data.set.gq ~= nil and S.gq ~= 2 then task.delay(0.5, function() applyGraphics(S.gq, true) end) end end) end,
function(e) return debug.traceback(tostring(e)) end) pcall(function() gui:SetAttribute("\076\086\066\117\105\108\116", true) end) if not okMain then warn("\091\076\045\086\093\032"
.. tostring(errMain)) pcall(function() local l = Instance.new("\084\101\120\116\076\097\098\101\108") l.Size = UDim2.new(1, -40, 0, 140) l.Position = UDim2.new(0,
20, 1, -160) l.BackgroundColor3 = Color3.fromRGB(40, 10, 10) l.TextColor3 = Color3.new(1, 1, 1) l.TextWrapped = true l.TextSize = 13 l.Font = Enum.Font.Code
l.TextXAlignment = Enum.TextXAlignment.Left l.TextYAlignment = Enum.TextYAlignment.Top l.ZIndex = 600 l.Text = "\076\045\086\032\101\114\114\111\114\032\040\115\101\110\100\032\109\101\032\116\104\105\115\041\058\032"
.. tostring(errMain):sub(1, 700) l.Parent = gui end) end

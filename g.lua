local ps = game:GetService("Players")
local rs = game:GetService("ReplicatedStorage")
local lp = ps.LocalPlayer
local pg = lp:WaitForChild("PlayerGui")

local cap = 20
local gap = 11
local step = 0.3
local waitReq = 25
local waitEnd = 150
local maxTry = 4

local function mk(cl, pr, prs)
	local v = Instance.new(cl)
	for k, x in pairs(prs) do
		v[k] = x
	end
	v.Parent = pr
	return v
end

local function rnd(v, r)
	mk("UICorner", v, {CornerRadius = UDim.new(0, r)})
	mk("UIStroke", v, {Color = Color3.fromRGB(0, 62, 104), Thickness = 2})
end

local old = pg:FindFirstChild("TradeGui")
if old then
	old:Destroy()
end

local gui = mk("ScreenGui", pg, {Name = "TradeGui", ResetOnSpawn = false, DisplayOrder = 90})
local show = mk("TextButton", gui, {
	Text = "Trade",
	Size = UDim2.fromOffset(120, 36),
	Position = UDim2.new(0.5, 0, 0, 42),
	AnchorPoint = Vector2.new(0.5, 0),
	BackgroundColor3 = Color3.fromRGB(29, 139, 218),
	TextColor3 = Color3.new(1, 1, 1),
	Font = Enum.Font.FredokaOne,
	TextSize = 17,
	BorderSizePixel = 0
})
rnd(show, 8)

local frm = mk("Frame", gui, {
	Size = UDim2.fromOffset(560, 470),
	Position = UDim2.fromScale(0.5, 0.5),
	AnchorPoint = Vector2.new(0.5, 0.5),
	BackgroundColor3 = Color3.fromRGB(34, 159, 255),
	Visible = false
})
rnd(frm, 12)

local hide = mk("TextButton", frm, {
	Text = "X",
	Size = UDim2.fromOffset(36, 30),
	Position = UDim2.fromOffset(514, 8),
	BackgroundColor3 = Color3.fromRGB(203, 0, 0),
	TextColor3 = Color3.new(1, 1, 1),
	Font = Enum.Font.FredokaOne,
	TextSize = 18,
	BorderSizePixel = 0
})
rnd(hide, 6)

show.Activated:Connect(function()
	frm.Visible = true
	show.Visible = false
end)
hide.Activated:Connect(function()
	frm.Visible = false
	show.Visible = true
end)

local name = mk("TextBox", frm, {
	Text = "",
	PlaceholderText = "username",
	ClearTextOnFocus = false,
	Size = UDim2.fromOffset(250, 34),
	Position = UDim2.fromOffset(12, 12),
	BackgroundColor3 = Color3.fromRGB(20, 118, 195),
	TextColor3 = Color3.new(1, 1, 1),
	Font = Enum.Font.FredokaOne,
	TextSize = 15,
	BorderSizePixel = 0
})
rnd(name, 8)

local go = mk("TextButton", frm, {
	Text = "Start",
	Size = UDim2.fromOffset(110, 34),
	Position = UDim2.fromOffset(322, 12),
	BackgroundColor3 = Color3.fromRGB(65, 204, 1),
	TextColor3 = Color3.new(1, 1, 1),
	Font = Enum.Font.FredokaOne,
	TextSize = 16,
	BorderSizePixel = 0
})
rnd(go, 8)

local halt = mk("TextButton", frm, {
	Text = "Stop",
	Size = UDim2.fromOffset(104, 34),
	Position = UDim2.fromOffset(442, 12),
	BackgroundColor3 = Color3.fromRGB(203, 0, 0),
	TextColor3 = Color3.new(1, 1, 1),
	Font = Enum.Font.FredokaOne,
	TextSize = 16,
	BorderSizePixel = 0
})
rnd(halt, 8)

local stat = mk("TextLabel", frm, {
	Text = "",
	Size = UDim2.fromOffset(536, 24),
	Position = UDim2.fromOffset(12, 52),
	BackgroundTransparency = 1,
	TextColor3 = Color3.new(1, 1, 1),
	Font = Enum.Font.FredokaOne,
	TextSize = 14,
	TextXAlignment = Enum.TextXAlignment.Left,
	BorderSizePixel = 0
})

local drop = mk("TextButton", frm, {
	Text = "▼",
	Size = UDim2.fromOffset(48, 34),
	Position = UDim2.fromOffset(268, 12),
	BackgroundColor3 = Color3.fromRGB(20, 118, 195),
	TextColor3 = Color3.new(1, 1, 1),
	Font = Enum.Font.FredokaOne,
	TextSize = 16,
	BorderSizePixel = 0
})
rnd(drop, 8)

local pick = mk("Frame", frm, {
	Size = UDim2.fromOffset(304, 210),
	Position = UDim2.fromOffset(12, 50),
	BackgroundColor3 = Color3.fromRGB(29, 139, 218),
	Visible = false,
	ZIndex = 10,
	BorderSizePixel = 0
})
rnd(pick, 8)

local pickList = mk("ScrollingFrame", pick, {
	Size = UDim2.new(1, -8, 1, -8),
	Position = UDim2.fromOffset(4, 4),
	BackgroundTransparency = 1,
	BorderSizePixel = 0,
	CanvasSize = UDim2.new(),
	AutomaticCanvasSize = Enum.AutomaticSize.Y,
	ScrollBarThickness = 4,
	ZIndex = 11
})
mk("UIPadding", pickList, {
	PaddingTop = UDim.new(0, 4),
	PaddingBottom = UDim.new(0, 4),
	PaddingLeft = UDim.new(0, 4),
	PaddingRight = UDim.new(0, 4)
})
mk("UIListLayout", pickList, {Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder})

local function fill()
	for _, c in ipairs(pickList:GetChildren()) do
		if c:IsA("GuiObject") then
			c:Destroy()
		end
	end
	local all = {}
	for _, p in ipairs(ps:GetPlayers()) do
		if p ~= lp then
			table.insert(all, p)
		end
	end
	table.sort(all, function(a, b)
		return a.Name:lower() < b.Name:lower()
	end)
	for i, p in ipairs(all) do
		local row = mk("TextButton", pickList, {
			Text = "",
			Size = UDim2.new(1, 0, 0, 40),
			BackgroundColor3 = Color3.fromRGB(20, 118, 195),
			BorderSizePixel = 0,
			LayoutOrder = i,
			ZIndex = 12
		})
		rnd(row, 6)
		local head = mk("ImageLabel", row, {
			Image = "rbxthumb://type=AvatarHeadShot&id=" .. p.UserId .. "&w=150&h=150",
			Size = UDim2.fromOffset(30, 30),
			Position = UDim2.fromOffset(8, 5),
			BackgroundColor3 = Color3.fromRGB(29, 139, 218),
			BorderSizePixel = 0,
			ScaleType = Enum.ScaleType.Crop,
			ZIndex = 13
		})
		mk("UICorner", head, {CornerRadius = UDim.new(1, 0)})
		mk("TextLabel", row, {
			Text = p.Name,
			Size = UDim2.new(1, -54, 1, 0),
			Position = UDim2.fromOffset(48, 0),
			BackgroundTransparency = 1,
			TextColor3 = Color3.new(1, 1, 1),
			Font = Enum.Font.FredokaOne,
			TextSize = 15,
			TextTruncate = Enum.TextTruncate.AtEnd,
			TextXAlignment = Enum.TextXAlignment.Center,
			BorderSizePixel = 0,
			ZIndex = 13
		})
		row.Activated:Connect(function()
			name.Text = p.Name
			pick.Visible = false
			drop.Text = "▼"
		end)
	end
end

drop.Activated:Connect(function()
	if pick.Visible then
		pick.Visible = false
		drop.Text = "▼"
		return
	end
	fill()
	pick.Visible = true
	drop.Text = "▲"
end)

hide.Activated:Connect(function()
	pick.Visible = false
	drop.Text = "▼"
end)

go.Activated:Connect(function()
	pick.Visible = false
	drop.Text = "▼"
end)

local list = mk("ScrollingFrame", frm, {
	Size = UDim2.fromOffset(536, 370),
	Position = UDim2.fromOffset(12, 84),
	BackgroundColor3 = Color3.fromRGB(29, 139, 218),
	BorderSizePixel = 0,
	CanvasSize = UDim2.new(),
	AutomaticCanvasSize = Enum.AutomaticSize.Y,
	ScrollBarThickness = 5
})
rnd(list, 8)
mk("UIPadding", list, {
	PaddingTop = UDim.new(0, 6),
	PaddingLeft = UDim.new(0, 6),
	PaddingRight = UDim.new(0, 8),
	PaddingBottom = UDim.new(0, 6)
})
mk("UIListLayout", list, {Padding = UDim.new(0, 5), SortOrder = Enum.SortOrder.LayoutOrder})

local ml = rs:FindFirstChild("ModuleLoader")
local sh = ml and ml:FindFirstChild("Shared")
local nw = sh and sh:FindFirstChild("Network")
local ev = nw and nw:FindFirstChild("RemoteEvent")
local fn = nw and nw:FindFirstChild("RemoteFunction")

local function rm(n)
	local r = ev and ev:FindFirstChild(n)
	if not r and fn then
		r = fn:FindFirstChild(n)
	end
	return r
end

local data
local stock = {}
local sel = {}
local busy = false
local stop = false
local why = ""
local rej = {}
local trades = {}
local seen = {}

local function inv()
	local out = {}
	if type(data) ~= "table" then
		return out
	end
	for _, s in ipairs({{data.Items, "Item"}, {data.Towers, "Tower"}}) do
		for id, it in pairs(s[1] or {}) do
			if type(it) == "table" and type(it.Name) == "string" then
				local k = s[2] .. ":" .. it.Name
				local e = out[k]
				if not e then
					e = {n = it.Name, k = s[2], ids = {}}
					out[k] = e
				end
				table.insert(e.ids, tostring(id))
			end
		end
	end
	for _, e in pairs(out) do
		table.sort(e.ids)
	end
	return out
end

local draw

local function load()
	local rep = shared and shared.Modules and shared.Modules.Replication
	if rep and type(rep.GetCurrentReplica) == "function" then
		pcall(function()
			local r = rep.GetCurrentReplica()
			if r and type(r.Data) == "table" and (type(r.Tags) ~= "table" or r.Tags[1] == lp.UserId) then
				data = r.Data
			end
		end)
	end
	local libs = ml and ml:FindFirstChild("Libs")
	local rc = libs and libs:FindFirstChild("ReplicaClient")
	if not rc then
		return
	end
	local ok, m = pcall(require, rc)
	if not ok or type(m) ~= "table" or type(m.OnNew) ~= "function" then
		return
	end
	pcall(m.OnNew, "ArchitectData", function(r)
		if r and type(r.Data) == "table" and type(r.Tags) == "table" and r.Tags[1] == lp.UserId then
			data = r.Data
			stock = inv()
			if draw then
				draw()
			end
		end
	end)
	if not data and type(m.RequestData) == "function" then
		pcall(m.RequestData)
	end
end

local function pair(s)
	local a, b = s.Player1, s.Player2
	if type(a) ~= "table" or type(b) ~= "table" then
		return
	end
	if a.UserId == lp.UserId then
		return a, b
	end
	if b.UserId == lp.UserId then
		return b, a
	end
end

local function accept(id, rev, what)
	local r = rm("TradeAccept")
	if r then
		pcall(r.FireServer, r, id, rev, what)
	end
end

local rq = rm("TradeSendRequest")
if rq then
	rq.OnClientEvent:Connect(function(a, b, c)
		if a ~= "STATUS" then
			return
		end
		local uid = tonumber(b)
		if uid then
			rej[uid] = {c = tostring(c), t = os.clock()}
		end
	end)
end

local st = rm("TradeState")
if st then
	st.OnClientEvent:Connect(function(s)
		if type(s) ~= "table" or type(s.TradeId) ~= "string" then
			return
		end
		local cur = trades[s.TradeId]
		if cur and (tonumber(cur.UpdateSeq) or 0) > (tonumber(s.UpdateSeq) or 0) then
			return
		end
		if not cur then
			seen[s.TradeId] = os.clock()
		end
		trades[s.TradeId] = s
	end)
end

local function open(uid, secs, t0)
	local stopAt = os.clock() + secs
	while os.clock() < stopAt do
		local r = rej[uid]
		if r and r.t >= t0 then
			rej[uid] = nil
			why = r.c
			return
		end
		for id, s in pairs(trades) do
			if s.State == "OPEN" and os.clock() - (seen[id] or 0) < 60 then
				local a, b = pair(s)
				if a and b and b.UserId == uid then
					return id
				end
			end
		end
		task.wait(0.15)
	end
	why = "no answer"
end

local function batch(plr, rows, tag)
	local sr = rm("TradeSendRequest")
	local ar = rm("TradeAddItem")
	if not (sr and ar) then
		why = "no remotes"
		return false
	end
	local t0 = os.clock()
	pcall(sr.FireServer, sr, plr)
	local id = open(plr.UserId, waitReq, t0)
	if not id then
		return false
	end
	for i, it in ipairs(rows) do
		if stop then
			why = "stopped"
			return false
		end
		local cur = trades[id]
		local own = cur and pair(cur)
		if not own then
			why = "closed"
			return false
		end
		local rev = tonumber(cur.Revision) or 0
		stat.Text = tag .. ": " .. i .. "/" .. #rows
		local ok, res = pcall(ar.InvokeServer, ar, id, rev, it.i, it.k)
		if not ok or res ~= true then
			why = "refused " .. tostring(res)
			return false
		end
		local stopAt = os.clock() + 12
		local grew = false
		while os.clock() < stopAt do
			local c = trades[id]
			local o = c and pair(c)
			if o and (tonumber(c.Revision) or 0) > rev and o.Items and o.Items[it.i] ~= nil then
				grew = true
				break
			end
			task.wait(0.1)
		end
		if not grew then
			why = "add timeout"
			return false
		end
		task.wait(step)
	end
	local cur = trades[id]
	if not cur then
		why = "closed"
		return false
	end
	accept(id, cur.Revision, "Accept")
	local stopAt = os.clock() + waitEnd
	local hit = 0
	while os.clock() < stopAt do
		if stop then
			why = "stopped"
			return false
		end
		local c = trades[id]
		if not c then
			why = "closed"
			return false
		end
		if c.State == "COMPLETED" then
			return true
		end
		if c.State == "CANCELLED" then
			why = "cancelled"
			return false
		end
		local own = pair(c)
		if own and own.Confirmed ~= true and os.clock() - hit > 1 then
			hit = os.clock()
			if c.State == "OPEN" and own.Accepted ~= true then
				accept(id, c.Revision, "Accept")
			elseif c.State == "CONFIRM" then
				accept(id, c.Revision, "Confirm")
			end
		end
		task.wait(0.2)
	end
	why = "timeout"
	return false
end

local function queue()
	local out = {}
	local keys = {}
	for k, e in pairs(sel) do
		if e > 0 then
			table.insert(keys, k)
		end
	end
	table.sort(keys)
	for _, k in ipairs(keys) do
		local e = stock[k]
		if e then
			for i = 1, math.min(sel[k], #e.ids) do
				out[#out + 1] = {i = e.ids[i], k = e.k, n = e.n, key = k}
			end
		end
	end
	return out
end

local function gone(rows)
	if type(data) ~= "table" then
		return
	end
	local stopAt = os.clock() + 8
	while os.clock() < stopAt do
		local any = false
		for _, it in ipairs(rows) do
			if (data.Items and data.Items[it.i]) or (data.Towers and data.Towers[it.i]) then
				any = true
				break
			end
		end
		if not any then
			return
		end
		task.wait(0.25)
	end
end

local function find(who)
	for _, p in ipairs(ps:GetPlayers()) do
		if p ~= lp and p.Name:lower() == who:lower() then
			return p
		end
	end
end

function draw()
	for _, c in ipairs(list:GetChildren()) do
		if c:IsA("GuiObject") then
			c:Destroy()
		end
	end
	local keys = {}
	for k in pairs(stock) do
		table.insert(keys, k)
	end
	table.sort(keys, function(a, b)
		return stock[a].n:lower() < stock[b].n:lower()
	end)
	for n, k in ipairs(keys) do
		local e = stock[k]
		local row = mk("Frame", list, {
			Size = UDim2.new(1, -4, 0, 42),
			BackgroundColor3 = Color3.fromRGB(20, 118, 195),
			LayoutOrder = n
		})
		rnd(row, 6)
		mk("TextLabel", row, {
			Text = e.n,
			Size = UDim2.fromOffset(300, 18),
			Position = UDim2.fromOffset(8, 2),
			BackgroundTransparency = 1,
			TextColor3 = Color3.new(1, 1, 1),
			Font = Enum.Font.FredokaOne,
			TextSize = 14,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextTruncate = Enum.TextTruncate.AtEnd,
			BorderSizePixel = 0
		})
		mk("TextLabel", row, {
			Text = e.k .. " x" .. #e.ids,
			Size = UDim2.fromOffset(300, 16),
			Position = UDim2.fromOffset(8, 20),
			BackgroundTransparency = 1,
			TextColor3 = Color3.fromRGB(200, 225, 255),
			Font = Enum.Font.FredokaOne,
			TextSize = 12,
			TextXAlignment = Enum.TextXAlignment.Left,
			BorderSizePixel = 0
		})
		local box = mk("TextBox", row, {
			Text = tostring(sel[k] or 0),
			Size = UDim2.fromOffset(70, 30),
			Position = UDim2.fromOffset(400, 6),
			BackgroundColor3 = Color3.fromRGB(29, 139, 218),
			TextColor3 = Color3.new(1, 1, 1),
			Font = Enum.Font.FredokaOne,
			TextSize = 15,
			BorderSizePixel = 0
		})
		rnd(box, 6)
		box.FocusLost:Connect(function()
			local v = math.clamp(math.floor(tonumber(box.Text) or 0), 0, #e.ids)
			box.Text = tostring(v)
			sel[k] = v > 0 and v or nil
		end)
	end
end

local function run()
	if busy then
		return
	end
	busy = true
	stop = false
	task.spawn(function()
		local sent = 0
		local fails = 0
		while busy and not stop do
			local who = name.Text
			if who == "" then
				stat.Text = "no username"
				break
			end
			local rows = queue()
			if #rows == 0 then
				stat.Text = "done " .. sent
				break
			end
			local plr = find(who)
			if not plr then
				stat.Text = "waiting " .. who
				task.wait(1)
				continue
			end
			local part = {}
			for i = 1, math.min(cap, #rows) do
				part[i] = rows[i]
			end
			local ok = batch(plr, part, "trade " .. (sent // cap + 1))
			if ok then
				sent += #part
				fails = 0
				stat.Text = "sent " .. sent
				gone(part)
				stock = inv()
				draw()
				task.wait(gap)
			else
				if stop or why == "stopped" then
					break
				end
				fails += 1
				if fails > maxTry then
					stat.Text = "stopped: " .. why
					break
				end
				stat.Text = "retry: " .. why
				task.wait(gap)
			end
		end
		busy = false
	end)
end

go.Activated:Connect(function()
	if name.Text == "" then
		stat.Text = "no username"
		return
	end
	if name.Text:lower() == lp.Name:lower() then
		stat.Text = "own name"
		return
	end
	for k, v in pairs(sel) do
		local e = stock[k]
		local n = e and math.min(v, #e.ids) or 0
		sel[k] = n > 0 and n or nil
	end
	draw()
	run()
end)

halt.Activated:Connect(function()
	stop = true
	busy = false
	stat.Text = "stop"
end)

task.spawn(function()
	local stopAt = os.clock() + 15
	repeat
		load()
		if not data then
			task.wait(1)
		end
	until data or os.clock() > stopAt
	stock = inv()
	draw()
	stat.Text = data and "ready" or "no inventory"
end)
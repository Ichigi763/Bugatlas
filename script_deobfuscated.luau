-- Credits:
-- Made by chris12089
-- UI Library based on Elerium and Icons from Lucide
-- This file was protected using Luraph Obfuscator [https://lura.ph/]

--!nocheck

-- ============================================================================
-- Deobfuscated Output Summary (berliner)
-- VM Protos: 36 (mini-VM [6796]: 0, standalone helpers: 0)
-- Lifted Closures: 179 (inline refs: 9, standalone: 170)
-- Deobfuscation Warnings (DEOBF WARNING): 18
-- ============================================================================

-- Environment guard
if _G.loading then
    return
end
_G.loading = true
if not getthreadidentity or getthreadidentity() < 8 then
    return (cloneref and cloneref(game:GetService("StarterGui")) or game:GetService("StarterGui")):SetCore("SendNotification", { Title = "Warning", Text = "Your executor is not supported.", Duration = 10 })
end

-- Runtime VM environment table
local _ENV = setmetatable({
    o = {},
    El = {},
    bl = {},
    pl = buffer.create(16),
    e = {},
    X = {},
    al = function(_, s, M, ...)
        local Q = table.pack(...)
        table.move(Q, 1, Q.n, M + 1, s)
    end,
    P = function(_, ...)
        return (...)()
    end,
    r = function(_, ...)
        (...)[...] = nil
    end,
    w = function(_, ...)
        return (...)[...]
    end,
}, { __index = _G })
local o, s, p, Y, J = _ENV.o, {}, {}, {}, {}

-- Standalone simplified lifted closures (170)
local _lifted_closures = {
    [1] = function(upv_1, upv_2, upv_3, upv_4)
        return function()
            upv_1.mobiletoggle = upv_2.Visible
            upv_2.Visible = not upv_2.Visible
            if upv_3.misc.console then
                upv_4.toggle(upv_2.Visible)
            end
        end
    end,
    [8] = function(upv_1, upv_2)
        return function()
            upv_1.Toggle(not upv_2)
        end
    end,
    [12] = function(upv_1, upv_2, upv_3, upv_4, upv_5, upv_6, upv_7, upv_8, E)
        return function()
            local J, e, o, n, g, N, C, R
            local E_1 = upv_1[upv_2]
            local Y_4 = not E_1
            if E_1 then
                J, e = upv_1, upv_2
                o = nil
            else
                J, e, o = upv_1, upv_2, Y_4
            end
            J[e] = o
            local P_2 = upv_1[upv_2]
            if P_2 then
                J, e, o = upv_3, "Text", "   "
                n = utf8.char(10003) .. " "
                if not n then
                    n = ""
                end
            else
                J, e, o, n = upv_3, "Text", "   ", P_2
                n = ""
            end
            J[e] = o .. n .. upv_2
            local Y_1 = upv_4
            local P_3 = not Y_1
            if Y_1 then
                J = P_3
                if upv_4 then
                    if upv_7 then
                        local u, S = upv_7, upv_1[upv_2]
                        local d = not S
                        if S then
                            J, e = u, upv_2
                            o = nil
                        else
                            J, e, o = u, upv_2, d
                        end
                        J[e] = o
                    else
                        local Y_2, P_4, u = upv_4, {}, upv_1[upv_2]
                        local S = not u
                        if u then
                            J, e, o, n = Y_2, 3, P_4, upv_2
                            g = nil
                        else
                            J, e, o, n, g = Y_2, 3, P_4, upv_2, S
                        end
                        o[n] = g
                        J[e] = o
                        upv_7 = upv_4[3]
                    end
                else
                    local Y_3, P_5, u = {}, {}, upv_1[upv_2]
                    local S = not u
                    if u then
                        J, e, o, n, g, N, C = upv_6, upv_5, Y_3, false, 15, P_5, upv_2
                        R = nil
                    else
                        J, e, o, n, g, N, C, R = upv_6, upv_5, Y_3, false, 15, P_5, upv_2, S
                    end
                    N[C] = R
                    E:al(o, 0, n, g, N)
                    J[e] = o
                    upv_4 = upv_6[upv_5]
                    upv_7 = upv_4[3]
                end
            else
                J = upv_5 == "Stinger"
                if J then
                    local P_1, u, S = {}, {}, upv_1[upv_2]
                    local d = not S
                    if S then
                        J, e, o, n, g, N, C = upv_6, upv_5, P_1, false, 15, u, upv_2
                        R = nil
                    else
                        J, e, o, n, g, N, C, R = upv_6, upv_5, P_1, false, 15, u, upv_2, d
                    end
                    N[C] = R
                    E:al(o, 0, n, g, N, false, false)
                    J[e] = o
                    upv_4 = upv_6[upv_5]
                    upv_7 = upv_4[3]
                elseif upv_4 then
                    if upv_7 then
                        local u, S = upv_7, upv_1[upv_2]
                        local d = not S
                        if S then
                            J, e = u, upv_2
                            o = nil
                        else
                            J, e, o = u, upv_2, d
                        end
                        J[e] = o
                    else
                        local Y_2, P_4, u = upv_4, {}, upv_1[upv_2]
                        local S = not u
                        if u then
                            J, e, o, n = Y_2, 3, P_4, upv_2
                            g = nil
                        else
                            J, e, o, n, g = Y_2, 3, P_4, upv_2, S
                        end
                        o[n] = g
                        J[e] = o
                        upv_7 = upv_4[3]
                    end
                else
                    local Y_3, P_5, u = {}, {}, upv_1[upv_2]
                    local S = not u
                    if u then
                        J, e, o, n, g, N, C = upv_6, upv_5, Y_3, false, 15, P_5, upv_2
                        R = nil
                    else
                        J, e, o, n, g, N, C, R = upv_6, upv_5, Y_3, false, 15, P_5, upv_2, S
                    end
                    N[C] = R
                    E:al(o, 0, n, g, N)
                    J[e] = o
                    upv_4 = upv_6[upv_5]
                    upv_7 = upv_4[3]
                end
            end
            upv_8()
        end
    end,
    [13] = function(upv_1)
        return function()
            upv_1.BackgroundTransparency = 1
        end
    end,
    [17] = function(upv_1, upv_2)
        return function(E)
            if not upv_1 then
                upv_1 = {}
            end
            upv_1[upv_2] = "slider"
        end
    end,
    [18] = function(upv_1, upv_2)
        return function(E)
            local Y, p = E, nil
            E = upv_1.ha:Clone()
            p = E
            if Y then
                p.Size = UDim2.new(1, 0, 0, Y)
            end
            p.Parent = upv_2
        end
    end,
    [20] = function(upv_1, upv_2, upv_3)
        return function()
            upv_1.Notify(upv_2, upv_3.Tooltip)
        end
    end,
    [22] = function(upv_1)
        return function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1 then
                upv_1 = nil
            elseif input.UserInputType == Enum.UserInputType.Touch then
                upv_1 = nil
            end
        end
    end,
    [29] = function(upv_1)
        return function()
            upv_1.BackgroundTransparency = 0
        end
    end,
    [33] = function(upv_1)
        return function()
            upv_1.BackgroundTransparency = 1
        end
    end,
    [42] = function(upv_1, upv_2, E)
        return function(s)
            local input, h = s, nil
            s = input.UserInputType == Enum.UserInputType.MouseButton1
            if s then
                h = s
                if not upv_1 then
                    upv_1 = {}
                end
                local T, k, position = upv_1, {}, input.Position
                E:al(k, 0, position, upv_2.Position)
                T[upv_2] = k
            else
                h = input.UserInputType == Enum.UserInputType.Touch
                if h then
                    if not upv_1 then
                        upv_1 = {}
                    end
                    local T, k, position = upv_1, {}, input.Position
                    E:al(k, 0, position, upv_2.Position)
                    T[upv_2] = k
                end
            end
        end
    end,
    [48] = function(upv_1, upv_2)
        return function()
            upv_1.Toggle(not upv_2)
        end
    end,
    [54] = function(upv_1, upv_2)
        return function(E)
            if not upv_1 then
                upv_1 = {}
            end
            upv_1[upv_2] = "slider"
        end
    end,
    [55] = function(upv_1, upv_2, upv_3, upv_4, upv_5, upv_6)
        return function()
            local tween
            upv_1 = not upv_1
            upv_2.Frame.Visible = upv_1
            tween = upv_3:Create(upv_4, TweenInfo.new(0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.In), {
                Size = upv_1 and UDim2.new(0, upv_5.X, 0, upv_5.Y) or UDim2.new(0, upv_5.X, 0, 25)
            })
            tween:Play()
            tween = upv_3
            local P = Enum
            local tweenInfo, o = TweenInfo.new(0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.In), {}
            o.Rotation = upv_1 and 90 or 180
            tween:Create(upv_6, tweenInfo, o):Play()
        end
    end,
    [56] = function(upv_1, upv_2, E)
        return function(s)
            local input, h = s, nil
            s = input.UserInputType == Enum.UserInputType.MouseButton1
            if s then
                h = s
                if not upv_1 then
                    upv_1 = {}
                end
                local T, k, position = upv_1, {}, input.Position
                E:al(k, 0, position, upv_2.Position)
                T[upv_2] = k
            else
                h = input.UserInputType == Enum.UserInputType.Touch
                if h then
                    if not upv_1 then
                        upv_1 = {}
                    end
                    local T, k, position = upv_1, {}, input.Position
                    E:al(k, 0, position, upv_2.Position)
                    T[upv_2] = k
                end
            end
        end
    end,
    [60] = function(upv_1, upv_2, upv_3, upv_4, upv_5)
        return function(p, h, T, k, P)
            local o, n, g, N = T
            table.insert(upv_1, { p, upv_2 })
            T = upv_3.button:Clone()
            n, g, N = T, "Size", UDim2.new
            n[g] = N(0, o, 0, 20)
            n.Text = p
            n.Parent = upv_4
            n.MouseButton1Click:Connect(function()
                upv_5.Modal(k, h, P)
                return
            end)
        end
    end,
    [63] = function(upv_1, upv_2, upv_3, upv_4, upv_5, upv_6, upv_7, upv_8, upv_9, upv_10)
        return function()
            local e
            if upv_1 then
                if upv_2 ~= upv_3 then
                    upv_1.Parent = nil
                    if upv_4 then
                        upv_4.Parent = nil
                    end
                    upv_5:Create(upv_2, TweenInfo.new(0.15, Enum.EasingStyle.Linear, Enum.EasingDirection.In), { BackgroundTransparency = 0.96 }):Play()
                    e = upv_5
                    e:Create(upv_3, TweenInfo.new(0.15, Enum.EasingStyle.Linear, Enum.EasingDirection.In), { BackgroundTransparency = 0.85 }):Play()
                    upv_6.Parent = upv_7
                    upv_2, upv_1 = upv_3, upv_6
                    if upv_8 then
                        if upv_9 then
                            upv_4 = upv_10
                            upv_10.Parent = upv_7
                        end
                    end
                end
            end
        end
    end,
    [68] = function(upv_1, upv_2)
        return function(s, ...)
            local Y, p, h
            local args = table.pack(...)
            local P
            Y, p, h = nil, nil, nil
            upv_1 += 1
            local J, e = upv_1, upv_2.list
            local function M_1(...)
                local args_2 = table.pack(...)
                setthreadidentity(5)
                local function N(...)
                    local args_3 = table.pack(...)
                    return table.pack(s(table.unpack(args_3, 1, args_3.n)))
                end
                local args_3 = table.pack(table.unpack(args_2, 1, args_2.n))
                local ok, res = pcall(N, table.unpack(args_3, 1, args_3.n))
                Y, p, h = ok, res, true
            end
            e[J] = task.spawn(M_1, table.unpack(args, 1, args.n))
            P = J
            while not h do
                task.wait()
            end
            upv_2.list[P] = nil
            if not Y then
                error(p)
            end
            local args_2 = p
            return table.unpack(args_2)
        end
    end,
    [69] = function(upv_1, upv_2, upv_3)
        return function()
            if upv_1 ~= upv_2 then
                upv_3:Create(upv_2, TweenInfo.new(0.15, Enum.EasingStyle.Linear, Enum.EasingDirection.In), { BackgroundTransparency = 0.93 }):Play()
            end
        end
    end,
    [71] = function(upv_1)
        return function(E)
            upv_1.Add(E.Name)
        end
    end,
    [73] = function(upv_1, upv_2, upv_3, upv_4)
        return function(E)
            local h = E
            E = upv_1.label:Clone()
            E.Text = h
            E.Size = UDim2.new(1, 0, 0, 17)
            E.Parent = upv_2
            table.insert(upv_3, { h, upv_4 })
            h = E
            return h
        end
    end,
    [74] = function(upv_1)
        return function()
            upv_1.BackgroundTransparency = 0
        end
    end,
    [78] = function(upv_1)
        return function()
            upv_1:Destroy()
        end
    end,
    [79] = function(upv_1)
        return function()
            upv_1:Destroy()
        end
    end,
    [83] = function(upv_1, upv_2, upv_3, upv_4, upv_5)
        return function(E)
            local input, k = E, nil
            E = upv_1
            if E then
                local E_1 = input.UserInputType == Enum.UserInputType.MouseMovement
                if E_1 then
                    k = E_1
                else
                    k = input.UserInputType == Enum.UserInputType.Touch
                    if not k then
                        return
                    end
                end
                local P = upv_1
                for k_2, v in pairs(P) do
                    if v == "resize" or v == "resize2" then
                        local E, P, e = input.Position.X - k_2.AbsolutePosition.X, input.Position.Y - k_2.AbsolutePosition.Y, v == "resize" and upv_2 or upv_3
                        if E >= e.X and P >= e.Y then
                            k_2.Size = UDim2.new(0, E, 0, P)
                            if v == "resize" then
                                upv_4 = Vector2.new(E, P)
                            else
                                upv_5 = Vector2.new(E, P)
                            end
                        elseif E >= e.X then
                            k_2.Size = UDim2.new(0, E, 0, e.Y)
                            if v == "resize" then
                                upv_4 = Vector2.new(E, e.Y)
                            else
                                upv_5 = Vector2.new(E, e.Y)
                            end
                        elseif P >= e.Y then
                            k_2.Size = UDim2.new(0, e.X, 0, P)
                            if v == "resize" then
                                upv_4 = Vector2.new(e.X, P)
                            else
                                upv_5 = Vector2.new(e.X, P)
                            end
                        else
                            k_2.Size = UDim2.new(0, e.X, 0, e.Y)
                            if v == "resize" then
                                upv_4 = Vector2.new(e.X, e.Y)
                            else
                                upv_5 = Vector2.new(e.X, e.Y)
                            end
                        end
                    elseif v == "slider" then
                        k_2(input)
                    else
                        local E, M = v[2], input.Position - v[1]
                        k_2.Position = UDim2.new(E.X.Scale, E.X.Offset + M.X, E.Y.Scale, E.Y.Offset + M.Y)
                    end
                end
            else
                k = E
            end
        end
    end,
    [85] = function(upv_1, upv_2, upv_3, upv_4, upv_5, upv_6)
        return function()
            upv_1[upv_2] = upv_3 .. "," .. upv_4
            upv_5()
            upv_6:Destroy()
        end
    end,
    [87] = function(upv_1, upv_2, upv_3, upv_4, upv_5, upv_6, upv_7, upv_8, E)
        return function()
            local J, e, o, n, g, N, C, R, u
            local Y_1 = upv_1[upv_2]
            local S = not Y_1
            if Y_1 then
                J, e = upv_1, upv_2
                o = nil
            else
                J, e, o = upv_1, upv_2, S
            end
            J[e] = o
            local S = upv_1[upv_2]
            if S then
                J, e, o = upv_3, "Text", "   "
                n = utf8.char(10003) .. " "
                if not n then
                    n = ""
                end
            else
                J, e, o, n = upv_3, "Text", "   ", S
                n = ""
            end
            J[e] = o .. n .. upv_2
            if upv_4 then
                if upv_7 then
                    local Y_2, S = upv_7, upv_1[upv_2]
                    local d = not S
                    if S then
                        J, e = Y_2, upv_2
                        o = nil
                    else
                        J, e, o = Y_2, upv_2, d
                    end
                    J[e] = o
                else
                    local E_1, Y_3, k_1 = upv_4, {}, upv_1[upv_2]
                    local p_1 = not k_1
                    if k_1 then
                        J, e, o, n = E_1, 4, Y_3, upv_2
                        g = nil
                    else
                        J, e, o, n, g = E_1, 4, Y_3, upv_2, p_1
                    end
                    o[n] = g
                    J[e] = o
                    upv_7 = upv_4[4]
                end
            else
                local E_2, Y_4, p_2 = {}, {}, upv_1[upv_2]
                local M_1 = not p_2
                if p_2 then
                    J, e, o, n, g, N, C, R = upv_5, upv_6, E_2, false, 15, false, Y_4, upv_2
                    u = nil
                else
                    J, e, o, n, g, N, C, R, u = upv_5, upv_6, E_2, false, 15, false, Y_4, upv_2, M_1
                end
                C[R] = u
                E:al(o, 0, n, g, N, C, false)
                J[e] = o
                upv_4 = upv_5[upv_6]
                upv_7 = upv_4[4]
            end
            upv_8()
        end
    end,
    [88] = function(upv_1)
        return function()
            upv_1.BackgroundTransparency = 1
        end
    end,
    [89] = function(upv_1, upv_2, upv_3, upv_4, upv_5, upv_6, E)
        return function()
            local k, P, J
            upv_1 = not upv_1
            local T_1 = upv_1
            if T_1 then
                k, P = upv_2, "Text"
                J = utf8.char(10003)
                if not J then
                    J = ""
                end
            else
                k, P, J = upv_2, "Text", T_1
                J = ""
            end
            k[P] = J
            if upv_3 then
                upv_3[3] = upv_1
            else
                local Q_1, T_2 = {}, nil
                E:al(Q_1, 0, false, T_2, upv_1)
                upv_4[upv_5] = Q_1
                upv_3 = upv_4[upv_5]
            end
            upv_6()
        end
    end,
    [91] = function(upv_1, upv_2, upv_3, upv_4, upv_5, upv_6)
        return function()
            local T
            upv_1 = not upv_1
            upv_2.Frame.Visible = upv_1
            T = upv_3
            local k = Enum
            local tweenInfo, e = TweenInfo.new(0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.In), {}
            e.Size = upv_1 and UDim2.new(0, upv_5.X, 0, upv_5.Y) or UDim2.new(0, upv_5.X, 0, 25)
            T:Create(upv_4, tweenInfo, e):Play()
            local tweenInfo_2, k = TweenInfo.new(0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.In), {}
            k.Rotation = upv_1 and 90 or 180
            upv_3:Create(upv_6, tweenInfo_2, k):Play()
        end
    end,
    [96] = function(upv_1, upv_2, upv_3)
        return function()
            if upv_1 ~= upv_2 then
                upv_3:Create(upv_2, TweenInfo.new(0.15, Enum.EasingStyle.Linear, Enum.EasingDirection.In), { BackgroundTransparency = 0.96 }):Play()
            end
        end
    end,
    [98] = function(upv_1, upv_2)
        return function(E)
            if not upv_1 then
                upv_1 = {}
            end
            upv_1[upv_2] = "slider"
        end
    end,
    [99] = function(upv_1, upv_2, upv_3, upv_4, upv_5, upv_6, upv_7, upv_8, upv_9, upv_10, upv_11, upv_12)
        return function()
            local n, g, N
            local T_1 = upv_1
            local k_4 = not T_1
            if T_1 then
                n = k_4
                local T_2 = upv_1
                local k_5 = not T_2
                if T_2 then
                    n = k_5
                else
                    n = upv_2
                    if n then
                        n = upv_2.Hook
                        if n then
                            local k_2 = isfunctionhooked
                            local C = not k_2
                            if k_2 then
                                n = not restorefunction
                                if n then
                                    upv_4.Notify(upv_5, "Your exploit does not support hooking functions")
                                    return
                                else
                                    n = not setthreadidentity
                                    if n then
                                        upv_4.Notify(upv_5, "Your exploit does not support hooking functions")
                                        return
                                    else
                                        n = not getthreadidentity
                                        if n then
                                            upv_4.Notify(upv_5, "Your exploit does not support hooking functions")
                                            return
                                        else
                                            n = getthreadidentity() < 8
                                            if n then
                                                upv_4.Notify(upv_5, "Your exploit does not support hooking functions")
                                                return
                                            end
                                        end
                                    end
                                end
                            else
                                n = C
                                upv_4.Notify(upv_5, "Your exploit does not support hooking functions")
                                return
                            end
                        end
                    end
                end
                local Y_3 = upv_1
                local p_3 = not Y_3
                if Y_3 then
                    n = p_3
                else
                    n = upv_2
                    if n then
                        n = upv_2.FaceFires
                        if n then
                            n = not upv_3.face.fires
                            if n then
                                upv_4.Notify(upv_5, "Face fires must be enabled")
                                return
                            end
                        end
                    end
                end
                local Y_1 = upv_1
                local p_1 = not Y_1
                if Y_1 then
                    n = p_1
                else
                    n = upv_2
                    if n then
                        n = upv_2.Cannon
                        if n then
                            n = upv_3.vars.movement == "Walk"
                            if n then
                                n = not upv_3.vars.cannon
                                if n then
                                    upv_4.Notify(upv_5, "You must enable the red cannon")
                                    return
                                end
                            end
                        end
                    end
                end
                local k_1 = upv_1
                local C = not k_1
                if k_1 then
                    n = C
                else
                    n = upv_2
                    if n then
                        n = upv_2.Group
                        if n then
                            n = not upv_6:IsInGroup(3982592)
                            if n then
                                upv_4.Notify(upv_5, "You must join the bss group")
                                return
                            end
                        end
                    end
                end
                local Y_2 = upv_1
                local p_2 = not Y_2
                if Y_2 then
                    n = p_2
                else
                    n = upv_2
                    if n then
                        n = upv_2.Bee
                        if n then
                            n = not upv_3.hive.bee
                            if n then
                                upv_4.Notify(upv_5, "No bee selected")
                                return
                            end
                        end
                    end
                end
                upv_1 = not upv_1
                local k_3 = upv_1
                if k_3 then
                    n, g = upv_7, "Text"
                    N = utf8.char(10003)
                    if not N then
                        N = ""
                    end
                else
                    n, g, N = upv_7, "Text", k_3
                    N = ""
                end
                n[g] = N
                if upv_8 then
                    upv_9[upv_10] = upv_1
                    upv_11()
                end
                if upv_12 then
                    upv_12(upv_1)
                end
            else
                n = upv_2
                if n then
                    n = upv_2.Tween
                    if n then
                        n = upv_3.vars.movement == "Walk"
                        if n then
                            upv_4.Notify(upv_5, "Tween must be enabled in config tab")
                            return
                        end
                    end
                end
                local T_2 = upv_1
                local k_5 = not T_2
                if T_2 then
                    n = k_5
                else
                    n = upv_2
                    if n then
                        n = upv_2.Hook
                        if n then
                            local k_2 = isfunctionhooked
                            local C = not k_2
                            if k_2 then
                                n = not restorefunction
                                if n then
                                    upv_4.Notify(upv_5, "Your exploit does not support hooking functions")
                                    return
                                else
                                    n = not setthreadidentity
                                    if n then
                                        upv_4.Notify(upv_5, "Your exploit does not support hooking functions")
                                        return
                                    else
                                        n = not getthreadidentity
                                        if n then
                                            upv_4.Notify(upv_5, "Your exploit does not support hooking functions")
                                            return
                                        else
                                            n = getthreadidentity() < 8
                                            if n then
                                                upv_4.Notify(upv_5, "Your exploit does not support hooking functions")
                                                return
                                            end
                                        end
                                    end
                                end
                            else
                                n = C
                                upv_4.Notify(upv_5, "Your exploit does not support hooking functions")
                                return
                            end
                        end
                    end
                end
                local Y_3 = upv_1
                local p_3 = not Y_3
                if Y_3 then
                    n = p_3
                else
                    n = upv_2
                    if n then
                        n = upv_2.FaceFires
                        if n then
                            n = not upv_3.face.fires
                            if n then
                                upv_4.Notify(upv_5, "Face fires must be enabled")
                                return
                            end
                        end
                    end
                end
                local Y_1 = upv_1
                local p_1 = not Y_1
                if Y_1 then
                    n = p_1
                else
                    n = upv_2
                    if n then
                        n = upv_2.Cannon
                        if n then
                            n = upv_3.vars.movement == "Walk"
                            if n then
                                n = not upv_3.vars.cannon
                                if n then
                                    upv_4.Notify(upv_5, "You must enable the red cannon")
                                    return
                                end
                            end
                        end
                    end
                end
                local k_1 = upv_1
                local C = not k_1
                if k_1 then
                    n = C
                else
                    n = upv_2
                    if n then
                        n = upv_2.Group
                        if n then
                            n = not upv_6:IsInGroup(3982592)
                            if n then
                                upv_4.Notify(upv_5, "You must join the bss group")
                                return
                            end
                        end
                    end
                end
                local Y_2 = upv_1
                local p_2 = not Y_2
                if Y_2 then
                    n = p_2
                else
                    n = upv_2
                    if n then
                        n = upv_2.Bee
                        if n then
                            n = not upv_3.hive.bee
                            if n then
                                upv_4.Notify(upv_5, "No bee selected")
                                return
                            end
                        end
                    end
                end
                upv_1 = not upv_1
                local k_3 = upv_1
                if k_3 then
                    n, g = upv_7, "Text"
                    N = utf8.char(10003)
                    if not N then
                        N = ""
                    end
                else
                    n, g, N = upv_7, "Text", k_3
                    N = ""
                end
                n[g] = N
                if upv_8 then
                    upv_9[upv_10] = upv_1
                    upv_11()
                end
                if upv_12 then
                    upv_12(upv_1)
                end
            end
        end
    end,
    [100] = function(upv_1, upv_2)
        return function(E)
            if not upv_1 then
                upv_1 = {}
            end
            upv_1[upv_2] = "slider"
        end
    end,
    [102] = function(upv_1)
        return function()
            upv_1.BackgroundTransparency = 0
        end
    end,
    [107] = function(upv_1, upv_2, upv_3, upv_4, upv_5)
        return function(p, h, T)
            table.insert(upv_1, { p, upv_2 })
            local clone = upv_3.button:Clone()
            clone.Size = UDim2.new(0, 130, 0, 20)
            clone.Text = "Configure Amulet"
            clone.Parent = upv_4
            clone.MouseButton1Click:Connect(function()
                upv_5.AmuletModal(p, h, T)
                return
            end)
        end
    end,
    [108] = function(upv_1, upv_2, E)
        return function(s)
            local input, h = s, nil
            s = input.UserInputType == Enum.UserInputType.MouseButton1
            if s then
                h = s
                if not upv_1 then
                    upv_1 = {}
                end
                local T, k, position = upv_1, {}, input.Position
                E:al(k, 0, position, upv_2.Position)
                T[upv_2] = k
            else
                h = input.UserInputType == Enum.UserInputType.Touch
                if h then
                    if not upv_1 then
                        upv_1 = {}
                    end
                    local T, k, position = upv_1, {}, input.Position
                    E:al(k, 0, position, upv_2.Position)
                    T[upv_2] = k
                end
            end
        end
    end,
    [115] = function(upv_1, upv_2, upv_3, upv_4, upv_5, upv_6)
        return function()
            local T, k, P
            upv_1 = not upv_1
            local J = upv_1
            if J then
                T, k = upv_2, "Text"
                P = utf8.char(10003)
                if not P then
                    P = ""
                end
            else
                T, k, P = upv_2, "Text", J
                P = ""
            end
            T[k] = P
            if upv_3 then
                upv_3[5] = upv_1
            else
                upv_4[upv_5] = {
                    false,
                    15,
                    false,
                    false,
                    upv_1
                }
                upv_3 = upv_4[upv_5]
            end
            upv_6()
        end
    end,
    [122] = function(upv_1)
        return function(E)
            upv_1.Remove(E.Name)
        end
    end,
    [123] = function(upv_1, upv_2, upv_3, upv_4, upv_5, upv_6)
        return function()
            local T, k, P
            upv_1 = not upv_1
            local h_1 = upv_1
            if h_1 then
                T, k = upv_2, "Text"
                P = utf8.char(10003)
                if not P then
                    P = ""
                end
            else
                T, k, P = upv_2, "Text", h_1
                P = ""
            end
            T[k] = P
            if upv_3 then
                upv_3[2] = upv_1
            else
                upv_4[upv_5] = { false, upv_1, 100, false }
                upv_3 = upv_4[upv_5]
            end
            upv_6()
        end
    end,
    [125] = function(upv_1, upv_2)
        return function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1 then
                if not upv_1 then
                    upv_1 = {}
                end
                upv_1[upv_2] = "resize2"
            elseif input.UserInputType == Enum.UserInputType.Touch then
                if not upv_1 then
                    upv_1 = {}
                end
                upv_1[upv_2] = "resize2"
            end
        end
    end,
    [126] = function(upv_1, upv_2)
        return function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1 then
                if not upv_1 then
                    upv_1 = {}
                end
                upv_1[upv_2] = "resize"
            elseif input.UserInputType == Enum.UserInputType.Touch then
                if not upv_1 then
                    upv_1 = {}
                end
                upv_1[upv_2] = "resize"
            end
        end
    end,
    [308] = function(upv_1, upv_2, upv_3, upv_4)
        return function(E)
            local h, T, k = E, nil, nil
            local P, J = h.FrontDecal.Texture, upv_1.detected.fastraretween
            if J then
                T = P
                k = not upv_2.stop
                if k then
                    k = not upv_2.fasttween
                    if k then
                        k = not upv_2.stopfasttween
                        if k then
                            local E_1 = upv_2.rares[string.match(T, "%d+")]
                            if E_1 then
                                k = E_1
                                upv_3(h.Position)
                                return
                            else
                                E = upv_2.rares.Sticker
                                if E then
                                    k = h:FindFirstChild("Spots")
                                    if k then
                                        upv_3(h.Position)
                                        return
                                    end
                                else
                                    k = E
                                end
                            end
                        end
                    end
                end
                if T == "rbxassetid://1629547638" then
                    upv_4.tokenlink[h] = true
                else
                    upv_4.tokens[h] = true
                end
            else
                T, k = P, J
                if T == "rbxassetid://1629547638" then
                    upv_4.tokenlink[h] = true
                else
                    upv_4.tokens[h] = true
                end
            end
        end
    end,
    [311] = function(upv_1)
        return function(E)
            upv_1(E)
        end
    end,
    [325] = function(E)
        local M = E
        M = tonumber(M) + 1
        return M
    end,
    [508] = function(upv_1, upv_2)
        return function(E)
            local Y = E
            E = pairs
            for k, v in E(upv_1) do
                upv_2.duped[v] = Y[k] and true or nil
            end
        end
    end,
    [586] = function(upv_1)
        return function()
            upv_1.Notify("Auto Star Saw", "This is only when 2nd SSA ability is active")
        end
    end,
    [595] = function(upv_1)
        return function()
            setclipboard("https://gumtune.net")
            upv_1.Notify("Dashboard", "Copied dashboard link to clipboard")
        end
    end,
    [773] = function(upv_1)
        return function(E)
            upv_1(E)
        end
    end,
    [912] = function(upv_1, upv_2, upv_3, upv_4, upv_5, upv_6, upv_7, E)
        return function(Q)
            local p = Q
            if p then
                local ok, err = pcall(function()
                    local k, P
                    local E_1 = require(upv_1.Events).ClientCall
                    if not isfunctionhooked(E_1) then
                        P = E_1
                        k = nil
                        k = hookfunction(P, function(...)
                            local J, e
                            local args = table.pack(...)
                            local g
                            J = {}
                            E:al(J, 0, table.unpack(args, 1, args.n))
                            e = J[1]
                            local E_2 = e == "CompleteQuest"
                            if E_2 then
                                g = E_2
                                if upv_2 then
                                    if not upv_2.disconnect then
                                        if upv_3.webhook.enabled then
                                            if upv_3.webhook.questdone2 then
                                                if upv_3.webhook.url ~= "" then
                                                    upv_4 += 1
                                                    upv_5:Add(upv_4, function()
                                                        upv_6.ClientCall(e, J[2])
                                                        return
                                                    end)
                                                end
                                            end
                                            local N_1
                                            do
                                                N_1 = true
                                            end
                                        end
                                    end
                                end
                            else
                                g = e == "CompleteQuestFromPool"
                                if g then
                                    if upv_2 then
                                        if not upv_2.disconnect then
                                            if upv_3.webhook.enabled then
                                                if upv_3.webhook.questdone2 then
                                                    if upv_3.webhook.url ~= "" then
                                                        upv_4 += 1
                                                        upv_5:Add(upv_4, function()
                                                            upv_6.ClientCall(e, J[2])
                                                            return
                                                        end)
                                                    end
                                                end
                                                local N_1
                                                do
                                                    N_1 = true
                                                end
                                            end
                                        end
                                    end
                                end
                            end
                            return k(table.unpack(args, 1, args.n))
                        end)
                        upv_6.list[P] = true
                    end
                    return
                end)
                if not ok then
                    p = err
                    upv_7.Notify("Send Quest Done", "Failed to hook function:\10" .. tostring(p))
                end
            end
        end
    end,
    [927] = function(upv_1)
        return function(E)
            upv_1(E)
        end
    end,
    [1016] = function(upv_1, upv_2)
        return function(E, Q)
            if Q ~= E then
                if upv_1:Get("Autofarm") then
                    upv_1:Cancel("Autofarm")
                    stopMovement()
                    upv_1:Add("Autofarm", upv_2)
                end
            end
        end
    end,
    [1026] = function(upv_1)
        return function()
            upv_1 = nil
        end
    end,
    [1033] = function(upv_1)
        return function(E)
            upv_1(E)
        end
    end,
    [1336] = function()
        for _, child in ipairs(workspace.Decorations["Diamond Mask Hall"]:GetChildren()) do
            if child:FindFirstChild("TouchInterest") then
                child.CanTouch = true
            end
        end
        workspace.RetroEvent.RetroChallengePortal.Trigger.CanTouch = true
        workspace.Decorations["30BeeZone"].Pit.CanTouch = true
    end,
    [1356] = function(upv_1)
        return function(E)
            upv_1(E)
        end
    end,
    [1609] = function(upv_1, upv_2, upv_3, upv_4)
        return function(Q)
            local p = Q
            if p then
                local ok, err = pcall(function()
                    local T, obj, P, J, e
                    local collectiblesAnimator = require(upv_1.CollectiblesAnimator)
                    if not isfunctionhooked(collectiblesAnimator.Spawn) then
                        obj = collectiblesAnimator
                        T = nil
                        T = hookfunction(obj.Spawn, function(...)
                            local args = table.pack(...)
                            if table.unpack(args, 1, args.n) then
                                if upv_2 then
                                    local g = upv_3.TokenSpawn
                                    g(table.unpack(args, 1, args.n))
                                    return
                                else
                                    return T(table.unpack(args, 1, args.n))
                                end
                            else
                                return T(table.unpack(args, 1, args.n))
                            end
                        end)
                        hookfunction(obj.AnimateCollect, function() end)
                        hookfunction(obj.Destroy, function() end)
                        hookfunction(obj.Update, function() end)
                        local E_1, T_1
                        E_1, T_1 = upv_3.list, obj.AnimateCollect
                        P, J, e = E_1, T_1, true
                        P[J] = e
                        upv_3.list[obj.Destroy] = true
                        upv_3.list[obj.Update] = true
                        upv_3.list[obj.Spawn] = true
                        local collectibles = workspace:FindFirstChild("Collectibles")
                        if collectibles then
                            obj = collectibles
                            obj:Destroy()
                            upv_2.tokenlink = {}
                            upv_2.tokens = {}
                        end
                    end
                    return
                end)
                if not ok then
                    p = err
                    upv_4.Notify("Hide Tokens", "Failed to hook function:\10" .. tostring(p))
                end
            end
        end
    end,
    [1767] = function(upv_1, upv_2)
        return function(E)
            local Y, p, h = E, nil, nil
            E = Y.Name
            if E == "WarningDisk" then
                if Y.BrickColor.Name == "Royal purple" then
                    upv_1.meteors[Y] = nil
                end
                if Y.Size.X < 10 then
                    upv_1.showers[Y] = nil
                elseif Y.Size.X > 38 then
                    upv_1.crabcoconuts[Y] = nil
                else
                    local E_2 = Y.Size.X > 20
                    if E_2 then
                        p = Y.Size.X < 40
                        if p then
                            upv_1.combococonuts[Y] = nil
                            upv_1.coconuts[Y] = nil
                            return
                        end
                    else
                        p = E_2
                    end
                    if Y.Size.X == 10 then
                        task.wait(2)
                        if upv_1 then
                            upv_1.avoid[Y] = nil
                        end
                    end
                end
            else
                p = E
                if p == "AreaRing" then
                    upv_1.marks[Y] = nil
                elseif p == "Bubble" then
                    upv_1.bubbles[Y] = nil
                else
                    local E_1 = p == "Crosshair"
                    if E_1 then
                        h = not upv_2.precise
                        if h then
                            upv_1.precise[Y] = nil
                            return
                        end
                    else
                        h = E_1
                    end
                    if p == "DustBunnyInstance" then
                        upv_1.fuzzbombs[Y] = nil
                    elseif p == "Guiding Star" then
                        upv_1.guiding[Y] = nil
                    elseif p == "Grenade" then
                        upv_1.grenades[Y] = nil
                    elseif p == "Triangle" then
                        upv_1.triangulate[Y] = nil
                    elseif p == "Spinner" then
                        upv_1.avoid[Y.Part] = nil
                    elseif p == "StickBugTotem" then
                        upv_1.totems[Y] = nil
                    elseif p == "PollenHealthBar" then
                        upv_1.stickbugtext[Y] = nil
                    elseif p == "Gust" then
                        upv_1.avoid[Y] = nil
                    elseif p == "TornadoInstance" then
                        upv_1.avoid[Y] = nil
                    elseif p == "PetalPart" then
                        upv_1.petals[Y] = nil
                    end
                end
            end
        end
    end,
    [1825] = function(upv_1, upv_2, upv_3, upv_4, upv_5, upv_6)
        return function()
            local T, k, P
            upv_1 = not upv_1
            local Q_1 = upv_1
            if Q_1 then
                T, k = upv_2, "Text"
                P = utf8.char(10003)
                if not P then
                    P = ""
                end
            else
                T, k, P = upv_2, "Text", Q_1
                P = ""
            end
            T[k] = P
            local Y_1 = upv_3
            local p_1 = not Y_1
            if Y_1 then
                T = p_1
                if upv_3 then
                    upv_3[4] = upv_1
                else
                    upv_5[upv_4] = {
                        false,
                        15,
                        false,
                        upv_1,
                        false,
                        false
                    }
                    upv_3 = upv_5[upv_4]
                end
            else
                T = upv_4 == "Stinger"
                if T then
                    upv_5[upv_4] = {
                        false,
                        15,
                        false,
                        upv_1,
                        false,
                        false,
                        false
                    }
                    upv_3 = upv_5[upv_4]
                elseif upv_3 then
                    upv_3[4] = upv_1
                else
                    upv_5[upv_4] = {
                        false,
                        15,
                        false,
                        upv_1,
                        false,
                        false
                    }
                    upv_3 = upv_5[upv_4]
                end
            end
            upv_6()
        end
    end,
    [1831] = function(upv_1, upv_2)
        return function()
            upv_1.toys.route = false
            upv_2()
        end
    end,
    [1852] = function(upv_1, upv_2)
        return function(E)
            local obj, obj_2 = E, nil
            if obj then
                local amulets = workspace:FindFirstChild("Amulets")
                if amulets then
                    obj = amulets
                    obj:Destroy()
                end
                local shellAmulets = workspace:FindFirstChild("Shell Amulets")
                if shellAmulets then
                    obj = shellAmulets
                    obj:Destroy()
                end
                local stickbugAmulets = workspace:FindFirstChild("Stickbug Amulets")
                if stickbugAmulets then
                    obj = stickbugAmulets
                    obj:Destroy()
                end
                local ballArrowFolder = workspace:FindFirstChild("BallArrowFolder")
                if ballArrowFolder then
                    obj = ballArrowFolder
                    obj:Destroy()
                end
                local boostBalls = workspace:FindFirstChild("BoostBalls")
                if boostBalls then
                    obj = boostBalls
                    obj:Destroy()
                end
                local campsite = workspace:FindFirstChild("Campsite")
                if campsite then
                    obj = campsite
                    obj:Destroy()
                end
                local classicMinigame = workspace:FindFirstChild("ClassicMinigame")
                if classicMinigame then
                    obj = classicMinigame
                    obj:Destroy()
                end
                local cubs = workspace:FindFirstChild("Cubs")
                if cubs then
                    obj = cubs
                    obj:Destroy()
                end
                local faces = workspace:FindFirstChild("Faces")
                if faces then
                    obj = faces
                    obj:Destroy()
                end
                local fieldDecos = workspace:FindFirstChild("FieldDecos")
                if fieldDecos then
                    obj = fieldDecos
                    obj:Destroy()
                end
                local frame = workspace:FindFirstChild("Frame")
                if frame then
                    obj = frame
                    obj:Destroy()
                end
                local frogs = workspace:FindFirstChild("Frogs")
                if frogs then
                    obj = frogs
                    obj:Destroy()
                end
                local goo = workspace:FindFirstChild("Goo")
                if goo then
                    obj = goo
                    obj:Destroy()
                end
                local paths = workspace:FindFirstChild("Paths")
                if paths then
                    obj = paths
                    obj:Destroy()
                end
                local invisibleWalls = workspace:FindFirstChild("Invisible Walls")
                if invisibleWalls then
                    obj = invisibleWalls
                    obj:Destroy()
                end
                local leaderboards = workspace:FindFirstChild("Leaderboards")
                if leaderboards then
                    obj = leaderboards
                    obj:Destroy()
                end
                local territories = workspace:FindFirstChild("Territories")
                if territories then
                    obj = territories
                    obj:Destroy()
                end
                local theGamesEvent = workspace:FindFirstChild("TheGamesEvent")
                if theGamesEvent then
                    obj = theGamesEvent
                    obj:Destroy()
                end
                E = workspace:FindFirstChild("TheGames_WideBanners")
                if E then
                    obj = E
                    obj:Destroy()
                end
                local beeBearHive = workspace:FindFirstChild("Bee Bear Hive")
                if beeBearHive then
                    obj = beeBearHive
                    obj:Destroy()
                end
                local noobBear = workspace:FindFirstChild("Noob Bear")
                if noobBear then
                    obj = noobBear
                    obj:Destroy()
                end
                local onettNPC = workspace:FindFirstChild("OnettNPC")
                if onettNPC then
                    obj = onettNPC
                    obj:Destroy()
                end
                local proBear = workspace:FindFirstChild("Pro Bear")
                if proBear then
                    obj = proBear
                    obj:Destroy()
                end
                local topBear = workspace:FindFirstChild("Top Bear")
                if topBear then
                    obj = topBear
                    obj:Destroy()
                end
                local buckoAtHQ = workspace:FindFirstChild("BuckoAtHQ")
                if buckoAtHQ then
                    obj = buckoAtHQ
                    obj:Destroy()
                end
                local rileyAtHQ = workspace:FindFirstChild("RileyAtHQ")
                if rileyAtHQ then
                    obj = rileyAtHQ
                    obj:Destroy()
                end
                local honey = workspace:FindFirstChild("Honey")
                if honey then
                    obj = honey
                    obj:Destroy()
                end
                local lion = workspace:FindFirstChild("Lion")
                if lion then
                    obj = lion
                    obj:Destroy()
                end
                local map = workspace:FindFirstChild("Map")
                if map then
                    obj = map
                    if obj:FindFirstChild("Fences") then
                        obj.Fences:Destroy()
                    end
                end
                local hiveDeco = workspace:FindFirstChild("HiveDeco")
                if hiveDeco then
                    obj = hiveDeco
                    local hiveModels = obj:FindFirstChild("HiveModels")
                    if hiveModels then
                        obj_2 = hiveModels
                        obj_2:Destroy()
                    end
                    local stickerCanvases = obj:FindFirstChild("StickerCanvases")
                    if stickerCanvases then
                        obj = stickerCanvases
                        obj:Destroy()
                    end
                end
                local hivePlatforms = workspace:FindFirstChild("HivePlatforms")
                if hivePlatforms then
                    obj = hivePlatforms
                    for _, child in ipairs(obj:GetChildren()) do
                        for _, obj_3 in ipairs(child:GetChildren()) do
                            if obj_3.Name == "Platform" then
                                obj_3.CanCollide = false
                            elseif obj_3.Name ~= "Hive" then
                                if obj_3.Name ~= "PlayerRef" then
                                    obj_3:Destroy()
                                end
                            end
                        end
                    end
                end
                local decorations = workspace:FindFirstChild("Decorations")
                if decorations then
                    obj = decorations
                    local misc = obj:FindFirstChild("Misc")
                    if misc then
                        obj_2 = misc
                        for _, obj_3 in ipairs(obj_2:GetChildren()) do
                            if string.find(obj_3.Name, "Blue Flower") then
                                obj_3:Destroy()
                            elseif obj_3.Name == "Bamboo" then
                                obj_3:Destroy()
                            elseif obj_3.Name == "Bush" then
                                obj_3:Destroy()
                            elseif obj_3.Name == "Mushroom" then
                                obj_3:Destroy()
                            end
                        end
                    end
                    local v_35ZoneCave = obj:FindFirstChild("35ZoneCave")
                    if v_35ZoneCave then
                        obj_2 = v_35ZoneCave
                        obj_2:Destroy()
                    end
                    local bubbleWandChimney = obj:FindFirstChild("BubbleWandChimney")
                    if bubbleWandChimney then
                        obj_2 = bubbleWandChimney
                        obj_2:Destroy()
                    end
                    local treatBooth = obj:FindFirstChild("TreatBooth")
                    if treatBooth then
                        obj_2 = treatBooth
                        obj_2:Destroy()
                    end
                    local coconutField = obj:FindFirstChild("Coconut Field")
                    if coconutField then
                        obj_2 = coconutField
                        obj_2:Destroy()
                    end
                    local pepperPatch = obj:FindFirstChild("Pepper Patch")
                    if pepperPatch then
                        obj_2 = pepperPatch
                        obj_2:Destroy()
                    end
                    local pineTree = obj:FindFirstChild("Pine Tree")
                    if pineTree then
                        obj_2 = pineTree
                        obj_2:Destroy()
                    end
                    local spiderCave = obj:FindFirstChild("SpiderCave")
                    if spiderCave then
                        obj_2 = spiderCave
                        obj_2:Destroy()
                    end
                    local petalShop = obj:FindFirstChild("Petal Shop")
                    if petalShop then
                        obj_2 = petalShop
                        obj_2:Destroy()
                    end
                    local jumpGames = obj:FindFirstChild("JumpGames")
                    if jumpGames then
                        obj_2 = jumpGames
                        obj_2:Destroy()
                    end
                    local pEggMaze = obj:FindFirstChild("PEggMaze")
                    if pEggMaze then
                        obj_2 = pEggMaze
                        obj_2:Destroy()
                    end
                    for _, obj_3 in ipairs(obj:GetChildren()) do
                        if string.find(obj_3.Name, "Dandelion") or string.find(obj_3.Name, "Clover") or string.find(obj_3.Name, "Rose") or string.find(obj_3.Name, "Sign") then
                            obj_3:Destroy()
                        elseif string.find(obj_3.Name, "Glider") then
                            obj_3:Destroy()
                        elseif obj_3.Name == "ShopWord" then
                            obj_3:Destroy()
                        end
                    end
                end
                for _, obj_3 in ipairs(workspace:GetChildren()) do
                    if obj_3.ClassName == "Part" then
                        if obj_3.CollisionGroup == "BoostBallBarrier" then
                            obj_3:Destroy()
                        end
                    end
                end
                local h_1 = removelinks
                for i, v in ipairs(h_1) do
                    upv_1[v] = nil
                    upv_2[v] = nil
                    i = upv_2
                    for _, v in pairs(i) do
                        v[v] = nil
                    end
                end
            end
        end
    end,
    [1928] = function(upv_1, upv_2)
        return function(M)
            local Y = M
            if Y then
                Y = not upv_1:Get("bees")
                if Y then
                    for _, obj in ipairs(workspace.Bees:GetChildren()) do
                        obj:Destroy()
                    end
                    local M_1, p = workspace.Bees, function(obj_2)
                        upv_2.Heartbeat:Wait()
                        obj_2:Destroy()
                        return
                    end
                    upv_1:Add("bees", M_1.ChildAdded:Connect(p))
                end
            end
        end
    end,
    [2028] = function(upv_1, upv_2, upv_3, upv_4)
        return function()
            if upv_1:Get("Autofarm") then
                upv_1:Cancel("Autofarm")
                stopMovement()
                if not upv_2.stop then
                    if upv_3.autofarm.enabled then
                        if not upv_1:Get("Autofarm") then
                            upv_1:Add("Autofarm", upv_4)
                        end
                    end
                end
            end
        end
    end,
    [2094] = function(upv_1, upv_2, upv_3)
        return function(E)
            if E then
                if upv_1.enabled then
                    if not upv_2.start then
                        pcall(upv_3.Items)
                    end
                end
            end
        end
    end,
    [2096] = function(upv_1, upv_2, upv_3)
        return function(E)
            local p = E
            if p then
                p = upv_1
                if p then
                    E = upv_2
                    local s_1 = not E
                    if E then
                        p = os.clock() - upv_2 > 4
                        if not p then
                            return
                        end
                    else
                        p = s_1
                    end
                    upv_2 = os.clock()
                    upv_1.Set(false)
                    upv_3.Notify("Fast Shower Tween", "This feature is detected and can get you reset.\10Are you sure you want to enable it?")
                end
            end
        end
    end,
    [2379] = function(upv_1)
        return function()
            upv_1:SendHoney(true)
        end
    end,
    [2746] = function(upv_1, upv_2)
        return function(E)
            upv_1(E)
            upv_2:task(E)
        end
    end,
    [2911] = function(upv_1)
        return function()
            upv_1.BackgroundTransparency = 0
        end
    end,
    [3693] = function(upv_1, upv_2, upv_3)
        return function(E)
            upv_1.toys.discardselect[E] = nil
            upv_2.Remove(E)
            upv_3()
        end
    end,
    [3805] = function(upv_1, upv_2)
        return function(s)
            local p, h = s, nil
            if p then
                h = not upv_1:Get("puffshrooms")
                if h then
                    upv_1:Add("puffshrooms", workspace.Happenings.Puffshrooms.ChildAdded:Connect(function(child)
                        upv_2.puffshrooms[child] = true
                        return
                    end))
                    p = upv_1
                    p:Add("puffshrooms2", workspace.Happenings.Puffshrooms.ChildRemoved:Connect(function(child)
                        upv_2.puffshrooms[child] = nil
                        return
                    end))
                    local s_1, args = ipairs, table.pack(workspace.Happenings.Puffshrooms:GetChildren())
                    for _, v in ipairs(table.unpack(args, 1, args.n)) do
                        upv_2.puffshrooms[v] = true
                    end
                end
            else
                h = p
                upv_1:Cancel("puffshrooms")
                upv_1:Cancel("puffshrooms2")
            end
        end
    end,
    [3824] = function(upv_1, upv_2)
        return function(E)
            upv_1(E)
            upv_2(E)
        end
    end,
    [3983] = function(upv_1, upv_2)
        return function(E)
            upv_1(E)
            upv_2(E)
        end
    end,
    [4230] = function(upv_1, upv_2, upv_3)
        return function(E)
            local p = E
            if p.Name == "ProtoTile" then
                E = upv_1[p.Stage.IconLabel.Image]
                if E then
                    p = E
                    upv_2.slots[p] = upv_3
                end
            end
        end
    end,
    [4375] = function(upv_1, upv_2, upv_3)
        return function(E)
            upv_1(E)
            upv_2(E)
            if not E then
                upv_3:Cancel("windyfield")
            end
        end
    end,
    [4378] = function(upv_1, upv_2)
        return function(E)
            local Y, p = E, nil
            E = upv_1[Y.Name]
            if E then
                p = E
                upv_2[p][Y] = true
            end
        end
    end,
    [4388] = function(upv_1, upv_2)
        return function(E)
            upv_1(E)
            upv_2(E)
        end
    end,
    [4419] = function(upv_1, upv_2, upv_3)
        return function(E)
            if E > 500 then
                upv_1.Set(500)
                upv_2.toys.shrineamount = 500
                upv_3()
            else
                upv_2.toys.shrineamount = E
                upv_3()
            end
        end
    end,
    [4593] = function(upv_1)
        return function(E)
            upv_1(E)
        end
    end,
    [4768] = function(upv_1)
        return function(E)
            upv_1(E)
        end
    end,
    [4780] = function(upv_1, upv_2)
        return function(s)
            local p, h = s, nil
            if p then
                h = not upv_1:Get("sprinklers")
                if h then
                    upv_1:Add("sprinklers", workspace.Gadgets.ChildAdded:Connect(function(child)
                        upv_2.sprinklers[child] = true
                        return
                    end))
                    p = upv_1
                    p:Add("sprinklers2", workspace.Gadgets.ChildRemoved:Connect(function(child)
                        upv_2.sprinklers[child] = nil
                        return
                    end))
                    local s_1, args = ipairs, table.pack(workspace.Gadgets:GetChildren())
                    for _, v in ipairs(table.unpack(args, 1, args.n)) do
                        upv_2.sprinklers[v] = true
                    end
                end
            else
                h = p
                upv_1:Cancel("sprinklers")
                upv_1:Cancel("sprinklers2")
            end
        end
    end,
    [5098] = function(upv_1, upv_2)
        return function(E, Q)
            if Q ~= E then
                if upv_1:Get("Autofarm") then
                    upv_1:Cancel("Autofarm")
                    stopMovement()
                    upv_1:Add("Autofarm", upv_2)
                end
            end
        end
    end,
    [5210] = function(upv_1, upv_2)
        return function(E)
            local Y = E
            E = upv_1
            if E then
                Y = Y == "Royal Jelly"
                if Y then
                    upv_2.SetVisible(true)
                    upv_1.SetVisible(false)
                elseif upv_1 then
                    upv_2.SetVisible(false)
                    upv_1.SetVisible(true)
                end
            else
                Y = E
                if upv_1 then
                    upv_2.SetVisible(false)
                    upv_1.SetVisible(true)
                end
            end
        end
    end,
    [5329] = function(upv_1, upv_2, upv_3)
        return function(E)
            local p = E
            E = pairs
            for k, v in E(upv_1) do
                upv_2.autofarm[v] = p[k] and true or nil
            end
            for k_2, v_2 in pairs(upv_3) do
                if k_2 == "Neonberry" or k_2 == "Bitterberry" then
                    upv_2.autofarm[v_2] = p[k_2] and true or nil
                elseif p[k_2] then
                    upv_2.autofarm[v_2] = true
                    upv_2.sprout[v_2] = true
                else
                    upv_2.autofarm[v_2] = nil
                    upv_2.sprout[v_2] = nil
                end
            end
        end
    end,
    [5396] = function(upv_1, upv_2, upv_3, upv_4, upv_5)
        return function(Q)
            local p = Q
            if p then
                local ok, err = pcall(function()
                    local T, k
                    local P_3 = require(upv_1.LocalAmulets).CreatePlayerAmulets
                    if not isfunctionhooked(P_3) then
                        k = P_3
                        hookfunction(k, function() end)
                        upv_2.list[k] = true
                    end
                    local clientRun = require(upv_1.LocalFX).ClientRun
                    if not isfunctionhooked(clientRun) then
                        k = clientRun
                        T = nil
                        T = hookfunction(k, function(...)
                            local args = table.pack(...)
                            local e, o
                            local n = { table.unpack(args, 1, args.n) }
                            local g, N = n[1], n[2]
                            if g then
                                e, o = g, N
                                if o then
                                    if upv_3 then
                                        if upv_2:LocalFX(e, o) then
                                            return T(table.unpack(args, 1, args.n))
                                        else
                                            return
                                        end
                                    else
                                        return T(table.unpack(args, 1, args.n))
                                    end
                                else
                                    return T(table.unpack(args, 1, args.n))
                                end
                            else
                                return T(table.unpack(args, 1, args.n))
                            end
                        end)
                        upv_2.list[k] = true
                        upv_4.precise = true
                    end
                    return
                end)
                if not ok then
                    p = err
                    upv_5.Notify("Hide Particles", "Failed to hook function:\10" .. tostring(p))
                end
            end
        end
    end,
    [5622] = function(upv_1, upv_2)
        return function(E)
            upv_1(E)
            upv_2(E)
        end
    end,
    [5632] = function(upv_1, upv_2, upv_3, upv_4, upv_5, upv_6, upv_7, upv_8, E)
        return function()
            local J, e, o, n, g, N
            upv_1 = not upv_1
            local C = upv_1
            if C then
                J, e = upv_2, "Text"
                o = utf8.char(10003)
                if not o then
                    o = ""
                end
            else
                J, e, o = upv_2, "Text", C
                o = ""
            end
            J[e] = o
            if upv_3 then
                upv_3[2] = upv_1
            else
                local E_1, Q_1, k_1 = {}, upv_1, not upv_6
                if upv_6 then
                    J, e, o, n, g, N = upv_4, upv_5, E_1, false, Q_1, k_1
                    N = nil
                else
                    J, e, o, n, g = upv_4, upv_5, E_1, false, Q_1
                    N = upv_7
                    if not N then
                        N = nil
                    end
                end
                E:al(o, 0, n, g, N)
                J[e] = o
                upv_3 = upv_4[upv_5]
            end
            upv_8()
        end
    end,
    [5651] = function(upv_1)
        return function()
            upv_1.Enabled = true
        end
    end,
    [5864] = function(upv_1, upv_2)
        return function(s)
            local p, h = s, nil
            if p then
                h = not upv_1:Get("stickers")
                if h then
                    upv_1:Add("stickers", workspace.HiddenStickers.ChildAdded:Connect(function(child)
                        upv_2.stickers[child] = true
                        return
                    end))
                    p = upv_1
                    p:Add("stickers2", workspace.HiddenStickers.ChildRemoved:Connect(function(child)
                        upv_2.stickers[child] = nil
                        return
                    end))
                    local s_1, args = ipairs, table.pack(workspace.HiddenStickers:GetChildren())
                    for _, v in ipairs(table.unpack(args, 1, args.n)) do
                        upv_2.stickers[v] = true
                    end
                end
            else
                h = p
                upv_1:Cancel("stickers")
                upv_1:Cancel("stickers2")
            end
        end
    end,
    [6131] = function(upv_1)
        return function()
            upv_1.BackgroundTransparency = 1
        end
    end,
    [6962] = function(upv_1)
        return function()
            upv_1.BackgroundTransparency = 1
        end
    end,
    [7000] = function(upv_1, upv_2, upv_3, upv_4, upv_5, upv_6)
        return function()
            local T, k, P
            upv_1 = not upv_1
            local J = upv_1
            if J then
                T, k = upv_2, "Text"
                P = utf8.char(10003)
                if not P then
                    P = ""
                end
            else
                T, k, P = upv_2, "Text", J
                P = ""
            end
            T[k] = P
            local M_1 = upv_3
            local Y_1 = not M_1
            if M_1 then
                T = Y_1
                if upv_3 then
                    upv_3[3] = upv_1
                else
                    upv_5[upv_4] = {
                        false,
                        15,
                        upv_1,
                        false,
                        false,
                        false
                    }
                    upv_3 = upv_5[upv_4]
                end
            else
                T = upv_4 == "Stinger"
                if T then
                    upv_5[upv_4] = {
                        false,
                        15,
                        upv_1,
                        false,
                        false,
                        false,
                        false
                    }
                    upv_3 = upv_5[upv_4]
                elseif upv_3 then
                    upv_3[3] = upv_1
                else
                    upv_5[upv_4] = {
                        false,
                        15,
                        upv_1,
                        false,
                        false,
                        false
                    }
                    upv_3 = upv_5[upv_4]
                end
            end
            upv_6()
        end
    end,
    [7141] = function(upv_1)
        return function()
            upv_1:Destroy()
        end
    end,
    [7186] = function(upv_1)
        return function(E)
            upv_1.toggle(E)
        end
    end,
    [7259] = function(upv_1)
        return function()
            setclipboard("discord.gg/atlasbss")
            upv_1.Notify("Discord", "Copied the invite! (discord.gg/atlasbss)")
        end
    end,
    [7324] = function(upv_1, upv_2, upv_3, upv_4, upv_5)
        return function(Q)
            local p = Q
            if p then
                local ok, err = pcall(function()
                    local T, k
                    local clientRun = require(upv_1.LocalFX).ClientRun
                    if not isfunctionhooked(clientRun) then
                        k = clientRun
                        T = nil
                        T = hookfunction(k, newcclosure(function(...)
                            local args = table.pack(...)
                            local e, o
                            local T_1 = { table.unpack(args, 1, args.n) }
                            local E_1, J_1 = T_1[1], T_1[2]
                            if E_1 then
                                e, o = E_1, J_1
                                if o then
                                    if upv_2 then
                                        if upv_3:LocalFX(e, o) then
                                            return T(table.unpack(args, 1, args.n))
                                        else
                                            return
                                        end
                                    else
                                        return T(table.unpack(args, 1, args.n))
                                    end
                                else
                                    return T(table.unpack(args, 1, args.n))
                                end
                            else
                                return T(table.unpack(args, 1, args.n))
                            end
                        end))
                        upv_3.list[k] = true
                        upv_4.precise = true
                    end
                    return
                end)
                if not ok then
                    p = err
                    upv_5.Notify("Track Mobs", "Failed to hook function:\10" .. tostring(p))
                end
            end
        end
    end,
    [7454] = function(upv_1, upv_2)
        return function(E)
            if not upv_1 then
                upv_1 = {}
            end
            upv_1[upv_2] = "slider"
        end
    end,
    [7465] = function(upv_1, upv_2)
        return function(E)
            local E_1 = upv_1.blacklist
            for k, v in pairs(upv_2) do
                E_1[v] = E[k] and true or nil
            end
        end
    end,
    [7574] = function()
        UserSettings().GameSettings.TouchCameraMovementMode = 1
    end,
    [7766] = function(upv_1)
        return function()
            local M, Q
            upv_1:Button2Down(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
            M, Q = task.wait, 1
            M(Q)
            upv_1:Button2Up(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
        end
    end,
    [7943] = function(upv_1)
        return function(E)
            upv_1(E)
        end
    end,
    [7953] = function(upv_1, upv_2, upv_3)
        return function(s)
            local h, T, k, P = s, nil, nil, nil
            if h then
                local E_1, s_1, collectibles = workspace.Toys["Sticker Printer"].StickerPrinterModel, workspace.Toys["Sticker Stack"].StackModel, workspace:FindFirstChild("Collectibles")
                T, k, P = E_1, s_1, collectibles
                local J, e, args = workspace.Particles, ipairs, table.pack(workspace:GetDescendants())
                for k_2, obj in e(table.unpack(args, 1, args.n)) do
                    s = obj.ClassName
                    if s == "BasePart" or s == "Part" or s == "WedgePart" or s == "TrussPart" or s == "UnionOperation" or s == "SpawnLocation" then
                        if obj.CollisionGroup == "BoostBallBarrier" then
                            obj:Destroy()
                        else
                            obj.Material = Enum.Material.Plastic
                            obj.Reflectance = 0
                        end
                    else
                        local E, e = (s == "Decal" or s == "Texture") and obj.Texture ~= "rbxassetid://3581259086" and not obj:IsDescendantOf(T) and not obj:IsDescendantOf(k)
                        if E then
                            k_2 = upv_3.hive
                            e = if k_2 then not obj:IsDescendantOf(upv_3.hive) else not k_2
                        else
                            e = E
                        end
                        if e and (if P then not obj:IsDescendantOf(P) else not P) and not obj:IsDescendantOf(J) then
                            obj:Destroy()
                        elseif s == "ParticleEmitter" then
                            if obj.Name ~= "PuffshroomSpores" then
                                if not obj:IsDescendantOf(J) then
                                    obj:Destroy()
                                end
                            end
                        end
                    end
                end
                upv_1.antilag.textures = h
                upv_2()
            else
                upv_1.antilag.textures = h
                upv_2()
            end
        end
    end,
    [8000] = function(upv_1, upv_2, upv_3, upv_4)
        return function()
            upv_1 = {
                Materials = {}
            }
            upv_2.time = {}
            upv_3.time = {}
            upv_4(true)
        end
    end,
    [8063] = function(upv_1)
        return function(E)
            upv_1(E)
        end
    end,
    [8121] = function(upv_1)
        return function()
            upv_1:SendGraph(true)
        end
    end,
    [8190] = function(upv_1)
        return function(E)
            upv_1 = E
        end
    end,
    [8230] = function(upv_1)
        return function(E)
            upv_1(E)
        end
    end,
    [8402] = function(upv_1)
        return function(E)
            upv_1(E)
        end
    end,
    [8407] = function(upv_1, upv_2, upv_3, upv_4, upv_5, upv_6)
        return function()
            local T, k, P
            upv_1 = not upv_1
            local Q_1 = upv_1
            if Q_1 then
                T, k = upv_2, "Text"
                P = utf8.char(10003)
                if not P then
                    P = ""
                end
            else
                T, k, P = upv_2, "Text", Q_1
                P = ""
            end
            T[k] = P
            if upv_3 then
                upv_3[7] = upv_1
            else
                upv_4[upv_5] = {
                    false,
                    15,
                    false,
                    false,
                    false,
                    false,
                    upv_1
                }
                upv_3 = upv_4[upv_5]
            end
            upv_6()
        end
    end,
    [8545] = function(upv_1)
        return function(E)
            upv_1(E)
        end
    end,
    [9188] = function(upv_1)
        return function()
            upv_1.BackgroundTransparency = 0
        end
    end,
    [9267] = function(upv_1)
        return function(E)
            upv_1(E)
        end
    end,
    [9310] = function(upv_1, upv_2, upv_3)
        return function(E)
            local p = E
            if upv_1 then
                if p == "Manual" then
                    local E_2 = ipairs
                    for _, v in E_2(upv_2) do
                        v.SetVisible(false)
                    end
                    E_2 = ipairs
                    for _, v_2 in E_2(upv_3) do
                        v_2.SetVisible(true)
                    end
                    upv_1.SetVisible(false)
                elseif p == "Nectar" then
                    E = ipairs
                    for _, v in E(upv_2) do
                        v.SetVisible(false)
                    end
                    for _, v_2 in ipairs(upv_3) do
                        v_2.SetVisible(false)
                    end
                    upv_1.SetVisible(true)
                elseif p == "Cycles" then
                    local E_3 = ipairs
                    for _, v in E_3(upv_2) do
                        v.SetVisible(true)
                    end
                    E_3 = ipairs
                    for _, v_2 in E_3(upv_3) do
                        v_2.SetVisible(false)
                    end
                    upv_1.SetVisible(false)
                end
            end
        end
    end,
    [9483] = function(upv_1)
        return function()
            for _, v in ipairs(upv_1:GetDescendants()) do
                if v:IsA("BasePart") then
                    if v.CanCollide then
                        v.CanCollide = false
                    end
                end
            end
        end
    end,
    [9640] = function(upv_1, upv_2, upv_3, upv_4)
        return function(E)
            local conn, conn_2
            local k, P
            local name = E.Name
            if name == "WarningDisk" then
                if upv_1.autofarm.farmmeteorshowers then
                    if upv_2.Heartbeat:Wait() then
                        if E.BrickColor.Name == "Royal purple" then
                            upv_3.meteors[E] = true
                        end
                    end
                end
                local J_4 = E.Size.X < 10
                if J_4 then
                    k = upv_1.autofarm.farmshowers
                    if k then
                        upv_3.showers[E] = os.time()
                        return
                    end
                else
                    k = J_4
                end
                if E.Size.X > 38 then
                    upv_3.crabcoconuts[E] = os.time()
                    if upv_4.coconuts then
                        upv_4.coconuts = upv_4.coconuts + 1
                    end
                else
                    local M_2 = E.Size.X > 20
                    if M_2 then
                        k = E.Size.X < 40
                        if k then
                            local J_3 = upv_1.autofarm.farmcoconuts
                            if J_3 then
                                k = J_3
                                if E:FindFirstChild("GuiAttach") then
                                    upv_3.combococonuts[E] = true
                                else
                                    upv_3.coconuts[E] = os.time()
                                    conn = nil
                                    conn = E.ChildAdded:Connect(function(child)
                                        if child.Name == "GuiAttach" then
                                            upv_3.coconuts[E] = nil
                                            upv_3.combococonuts[E] = true
                                            conn:Disconnect()
                                        end
                                        return
                                    end)
                                    task.wait(0.25)
                                    if conn then
                                        conn:Disconnect()
                                    end
                                end
                                return
                            else
                                k = upv_1.autofarm.farmcombococonuts
                                if k then
                                    if E:FindFirstChild("GuiAttach") then
                                        upv_3.combococonuts[E] = true
                                    else
                                        upv_3.coconuts[E] = os.time()
                                        conn = nil
                                        conn = E.ChildAdded:Connect(function(child)
                                            if child.Name == "GuiAttach" then
                                                upv_3.coconuts[E] = nil
                                                upv_3.combococonuts[E] = true
                                                conn:Disconnect()
                                            end
                                            return
                                        end)
                                        task.wait(0.25)
                                        if conn then
                                            conn:Disconnect()
                                        end
                                    end
                                    return
                                else
                                    k = upv_1.convert.coconut
                                    if k then
                                        if E:FindFirstChild("GuiAttach") then
                                            upv_3.combococonuts[E] = true
                                        else
                                            upv_3.coconuts[E] = os.time()
                                            conn = nil
                                            conn = E.ChildAdded:Connect(function(child)
                                                if child.Name == "GuiAttach" then
                                                    upv_3.coconuts[E] = nil
                                                    upv_3.combococonuts[E] = true
                                                    conn:Disconnect()
                                                end
                                                return
                                            end)
                                            task.wait(0.25)
                                            if conn then
                                                conn:Disconnect()
                                            end
                                        end
                                        return
                                    end
                                end
                            end
                        end
                    else
                        k = M_2
                    end
                    if E.Size.X == 10 then
                        if upv_1.combat.killvicious then
                            upv_3.avoid[E] = 8
                        end
                    end
                end
            else
                k = name
                local M_4 = k == "AreaRing"
                if M_4 then
                    P = upv_1.autofarm.farmmarks
                    if P then
                        upv_3.marks[E] = true
                        return
                    end
                else
                    P = M_4
                end
                local M_5 = k == "Bubble"
                if M_5 then
                    local M_3 = upv_1.autofarm.farmbubbles
                    if M_3 then
                        P = M_3
                        upv_3.bubbles[E] = true
                        return
                    else
                        P = upv_1.autofarm.autopopstar
                        if P then
                            upv_3.bubbles[E] = true
                            return
                        else
                            P = upv_1.face.bubbles
                            if P then
                                upv_3.bubbles[E] = true
                                return
                            else
                                P = upv_1.face.gbubbles
                                if P then
                                    upv_3.bubbles[E] = true
                                    return
                                end
                            end
                        end
                    end
                else
                    P = M_5
                end
                local J_11 = k == "Crosshair"
                if J_11 then
                    P = not upv_4.precise
                    if P then
                        local J_1 = upv_1.autofarm.farmprecise
                        if J_1 then
                            P = J_1
                            upv_3.precise[E] = true
                            return
                        else
                            P = upv_1.autofarm.farmprecisemark
                            if P then
                                upv_3.precise[E] = true
                                return
                            else
                                P = upv_1.convert.standInPrecise
                                if P then
                                    upv_3.precise[E] = true
                                    return
                                end
                            end
                        end
                    end
                else
                    P = J_11
                end
                local J_8 = k == "DustBunnyInstance"
                if J_8 then
                    P = upv_1.autofarm.farmfuzzbombs
                    if P then
                        upv_3.fuzzbombs[E] = true
                        return
                    end
                else
                    P = J_8
                end
                local J_7 = k == "Guiding Star"
                if J_7 then
                    P = upv_1.autofarm.autoguidingstar
                    if P then
                        upv_3.guiding[E] = true
                        return
                    end
                else
                    P = J_7
                end
                local M_6 = k == "Grenade"
                if M_6 then
                    local J_9 = upv_1.combat.killcommando
                    if J_9 then
                        P = J_9
                        upv_3.grenades[E] = true
                        return
                    else
                        P = upv_1.combat.commandohelp
                        if P then
                            upv_3.grenades[E] = true
                            return
                        end
                    end
                else
                    P = M_6
                end
                local M_1 = k == "Triangle"
                if M_1 then
                    P = upv_1.autofarm.farmtriangulate
                    if P then
                        upv_3.triangulate[E] = true
                        return
                    end
                else
                    P = M_1
                end
                local M_7 = k == "Spinner"
                if M_7 then
                    P = upv_1.stickbug.enabled
                    if P then
                        if E:FindFirstChild("Part") then
                            upv_3.avoid[E.Part] = 20
                        else
                            conn_2 = nil
                            conn_2 = E.ChildAdded:Connect(function(child)
                                if child.Name == "Part" then
                                    upv_3.avoid[E.Part] = 20
                                    conn_2:Disconnect()
                                end
                                return
                            end)
                            task.wait(0.25)
                            if conn_2 then
                                conn_2:Disconnect()
                            end
                        end
                        return
                    end
                else
                    P = M_7
                end
                local J_6 = k == "StickBugTotem"
                if J_6 then
                    P = upv_1.stickbug.enabled
                    if P then
                        upv_3.totems[E] = true
                        return
                    end
                else
                    P = J_6
                end
                local J_2 = k == "PollenHealthBar"
                if J_2 then
                    P = upv_1.stickbug.enabled
                    if P then
                        upv_3.stickbugtext[E] = true
                        return
                    end
                else
                    P = J_2
                end
                local J_10 = k == "Gust"
                if J_10 then
                    P = J_10
                else
                    P = k == "TornadoInstance"
                    if not P then
                        if k == "PetalPart" then
                            if upv_1.autofarm.farmpetals then
                                upv_3.petals[E] = true
                            elseif upv_1.autoquest.blooms then
                                upv_3.petals[E] = true
                            end
                        end
                        return
                    end
                end
                P = upv_1.combat.killwindy
                if P then
                    upv_3.avoid[E] = 22
                elseif k == "PetalPart" then
                    if upv_1.autofarm.farmpetals then
                        upv_3.petals[E] = true
                    elseif upv_1.autoquest.blooms then
                        upv_3.petals[E] = true
                    end
                end
            end
        end
    end,
    [9723] = function(upv_1, upv_2, upv_3, upv_4, upv_5, upv_6)
        return function()
            local T, k, P
            upv_1 = not upv_1
            local Y_1 = upv_1
            if Y_1 then
                T, k = upv_2, "Text"
                P = utf8.char(10003)
                if not P then
                    P = ""
                end
            else
                T, k, P = upv_2, "Text", Y_1
                P = ""
            end
            T[k] = P
            local J = upv_3
            local e = not J
            if J then
                T = e
                if upv_3 then
                    upv_3[6] = upv_1
                else
                    upv_5[upv_4] = {
                        false,
                        15,
                        false,
                        false,
                        false,
                        upv_1
                    }
                    upv_3 = upv_5[upv_4]
                end
            else
                T = upv_4 == "Stinger"
                if T then
                    upv_5[upv_4] = {
                        false,
                        15,
                        false,
                        false,
                        false,
                        upv_1,
                        false
                    }
                    upv_3 = upv_5[upv_4]
                elseif upv_3 then
                    upv_3[6] = upv_1
                else
                    upv_5[upv_4] = {
                        false,
                        15,
                        false,
                        false,
                        false,
                        upv_1
                    }
                    upv_3 = upv_5[upv_4]
                end
            end
            upv_6()
        end
    end,
    [9857] = function(upv_1, upv_2, upv_3)
        return function(E)
            local p, h, T = E, nil, nil
            if upv_1 then
                E = upv_1.SetTitle
                if p then
                    h = E
                    T = "Maximum Walk Speed"
                else
                    h, T = E, p
                    T = "Walk Speed"
                end
                h(T)
                upv_2.SetVisible(p)
                upv_3.Refresh()
            end
        end
    end,
    [10026] = function(upv_1)
        return function(E)
            upv_1(E)
        end
    end,
    [10161] = function(upv_1, upv_2)
        return function(E)
            local Y, p = E, nil
            E = upv_1[Y.Name]
            if E then
                p = E
                upv_2[p][Y] = nil
            end
        end
    end,
    [10267] = function(upv_1, upv_2, upv_3, upv_4, upv_5)
        return function(M)
            local p = nil
            if M then
                p = not upv_1:Get("autodig")
                if p then
                    upv_1:Add("autodig", function()
                        while upv_2.Heartbeat:Wait() do
                            if upv_3.stop then
                                continue
                            end
                            if upv_3.stopdig then
                                continue
                            end
                            upv_4(upv_5.LocalCollect)
                            task.wait(0.1)
                        end
                        return
                    end)
                end
            else
                p = M
                upv_1:Cancel("autodig")
            end
        end
    end,
    [10285] = function(upv_1, upv_2)
        return function(E)
            local Y = E
            if Y.Name == "ProtoTile" then
                E = upv_1[Y.Stage.IconLabel.Image]
                if E then
                    Y = E
                    upv_2.slots[Y] = nil
                end
            end
        end
    end,
    [10832] = function(upv_1)
        return function()
            upv_1.field = nil
        end
    end,
    [11189] = function(upv_1)
        return function(E)
            upv_1(E)
        end
    end,
    [11214] = function(upv_1, upv_2, upv_3)
        return function(Q)
            local p = Q
            if p then
                p = not upv_1:Get("antilagplayers")
                if p then
                    Q = game.Players
                    for _, player in Q:GetPlayers() do
                        if player ~= upv_2 then
                            player.Character:Destroy()
                        end
                    end
                    upv_1:Add("antilagplayers", game.Players.PlayerAdded:Connect(function(player_2)
                        if player_2 ~= upv_2 then
                            upv_3 += 1
                            local function Q_1(obj)
                                obj:Destroy()
                            end
                            upv_1:Add(upv_3, player_2.CharacterAdded:Connect(Q_1))
                        end
                        return
                    end))
                end
            end
        end
    end,
    [11329] = function(upv_1, upv_2, upv_3)
        return function(E)
            local h = nil
            if E then
                h = not upv_1.stop
                if h then
                    h = not upv_2:Get("Autofarm")
                    if h then
                        upv_2:Add("Autofarm", upv_3)
                    end
                end
            else
                h = E
                if upv_2:Get("Autofarm") then
                    upv_2:Cancel("Autofarm")
                    stopMovement()
                end
            end
        end
    end,
    [11353] = function(upv_1, upv_2)
        return function(E)
            if not upv_1 then
                upv_1 = {}
            end
            upv_1[upv_2] = "slider"
        end
    end,
    [11413] = function(upv_1, upv_2, upv_3)
        return function(E)
            local p, h = E, nil
            E = tonumber(p)
            if E then
                p = E
                h = p > 0
                if h then
                    upv_1["Sprouts Left"].Text = "Amount Left: " .. p
                    upv_2.sprouts.amount = p
                    upv_2.sprouts.left = p
                    upv_3()
                else
                    upv_1["Sprouts Left"].Text = "Amount Left: ?"
                    upv_2.sprouts.amount = false
                    upv_2.sprouts.left = 0
                    upv_3()
                end
            else
                p, h = E, E
                upv_1["Sprouts Left"].Text = "Amount Left: ?"
                upv_2.sprouts.amount = false
                upv_2.sprouts.left = 0
                upv_3()
            end
        end
    end,
    [11641] = function(upv_1, upv_2, upv_3, upv_4, upv_5, upv_6, upv_7, upv_8, upv_9, upv_10)
        return function()
            local T
            while upv_1.Heartbeat:Wait() do
                if upv_2.stop then
                    continue
                end
                if upv_2.fasttween then
                    continue
                end
                if upv_3().Health == 0 then
                    upv_4.CharacterAdded:Wait()
                    task.wait(1)
                    upv_2.stopface = nil
                else
                    upv_2.stopface = nil
                    upv_2.stopfasttween = nil
                end
                local ok, res = pcall(function()
                    if upv_5.rbc.enabled then
                        upv_6()
                    end
                    upv_7()
                    upv_8()
                    upv_9()
                    return
                end)
                if ok then
                    continue
                end
                T = res
                if string.find(T, "invalid key to 'next'", 1, true) then
                    continue
                end
                task.wait()
                upv_10.warn(T)
                task.wait(1)
            end
        end
    end,
    [11770] = function(upv_1)
        return function(E)
            local obj = E
            if obj then
                E = workspace.Balloons:FindFirstChild("FieldBalloons")
                if E then
                    obj = E
                    obj:Destroy()
                end
                upv_1.balloons = {}
            end
        end
    end,
    [12075] = function(upv_1)
        return function(E)
            upv_1(E)
        end
    end,
    [12098] = function(upv_1, upv_2)
        return function(E)
            upv_1:GraphStart(E)
            upv_2(E)
        end
    end,
    [12134] = function(upv_1, upv_2, upv_3, upv_4)
        return function(M)
            local Y = M
            if Y then
                local ok, err = pcall(function()
                    local h
                    local k, P, J, obj, o, n
                    local dupedTokensAnimator = require(upv_1.DupedTokensAnimator)
                    if not isfunctionhooked(dupedTokensAnimator.Spawn) then
                        obj = dupedTokensAnimator
                        k = nil
                        k = hookfunction(obj.Spawn, function(g)
                            if g then
                                if upv_2 then
                                    upv_3:DupedTokenSpawn(g)
                                    return
                                else
                                    return k(g)
                                end
                            else
                                return k(g)
                            end
                        end)
                        upv_3.list[obj.Spawn] = true
                        P = nil
                        P = hookfunction(obj.Destroy, function(k, g)
                            if k then
                                if upv_2 then
                                    upv_3.DupedTokenDestroy(k)
                                    return
                                else
                                    return P(k, g)
                                end
                            else
                                return P(k, g)
                            end
                        end)
                        upv_3.list[obj.Destroy] = true
                        h = nil
                        local k_1, P_1
                        k_1, P_1 = hookfunction, obj.Charge
                        o, n = k_1, P_1
                        h = o(n, function(k)
                            if k then
                                if upv_2 then
                                    upv_3.DupedTokenCharge(k)
                                    return
                                else
                                    return h(k)
                                end
                            else
                                return h(k)
                            end
                        end)
                        upv_3.list[obj.Charge] = true
                        J = nil
                        J = hookfunction(obj.Uncharge, function(h)
                            if h then
                                if upv_2 then
                                    upv_3.DupedTokenUncharge(h)
                                    return
                                else
                                    return J(h)
                                end
                            else
                                return J(h)
                            end
                        end)
                        upv_3.list[obj.Uncharge] = true
                        local dupedTokens = workspace.Camera:FindFirstChild("DupedTokens")
                        if dupedTokens then
                            obj = dupedTokens
                            obj:Destroy()
                            upv_2.dupedbear = {}
                            upv_2.dupedsmiley = {}
                            upv_2.dupedtokens = {}
                        end
                    end
                    return
                end)
                if not ok then
                    Y = err
                    upv_4.Notify("Hide Duped Tokens", "Failed to hook function:\10" .. tostring(Y))
                end
            end
        end
    end,
    [12300] = function(upv_1, upv_2, upv_3, upv_4, upv_5, upv_6)
        return function()
            local T, k, P
            upv_1 = not upv_1
            local J = upv_1
            if J then
                T, k = upv_2, "Text"
                P = utf8.char(10003)
                if not P then
                    P = ""
                end
            else
                T, k, P = upv_2, "Text", J
                P = ""
            end
            T[k] = P
            local J = upv_3
            local e = not J
            if J then
                T = e
                if upv_3 then
                    upv_3[5] = upv_1
                else
                    upv_5[upv_4] = {
                        false,
                        15,
                        false,
                        false,
                        upv_1,
                        false
                    }
                    upv_3 = upv_5[upv_4]
                end
            else
                T = upv_4 == "Stinger"
                if T then
                    upv_5[upv_4] = {
                        false,
                        15,
                        false,
                        false,
                        upv_1,
                        false,
                        false
                    }
                    upv_3 = upv_5[upv_4]
                elseif upv_3 then
                    upv_3[5] = upv_1
                else
                    upv_5[upv_4] = {
                        false,
                        15,
                        false,
                        false,
                        upv_1,
                        false
                    }
                    upv_3 = upv_5[upv_4]
                end
            end
            upv_6()
        end
    end,
    [12526] = function(upv_1, upv_2)
        return function()
            local Y, args = ipairs, table.pack(workspace.Balloons.HiveBalloons:GetChildren())
            for _, v in ipairs(table.unpack(args, 1, args.n)) do
                if v.BalloonRoot.Position.X == upv_1.SpawnPos.Value.Position.X then
                    upv_2 = tonumber(string.gsub(v.BalloonBody.GuiAttach.Gui.Bar.TextLabel.Text, ",", "")) or 0
                end
            end
        end
    end,
    [12535] = function(upv_1, upv_2)
        return function(E, Q)
            if Q ~= E then
                if upv_1:Get("Autofarm") then
                    upv_1:Cancel("Autofarm")
                    stopMovement()
                    upv_1:Add("Autofarm", upv_2)
                end
            end
        end
    end,
    [12706] = function(upv_1)
        return function(E)
            upv_1(E)
        end
    end,
    [12797] = function()
        for _, child in ipairs(workspace.Decorations["Diamond Mask Hall"]:GetChildren()) do
            if child:FindFirstChild("TouchInterest") then
                child.CanTouch = false
            end
        end
        workspace.RetroEvent.RetroChallengePortal.Trigger.CanTouch = false
        workspace.Decorations["30BeeZone"].Pit.CanTouch = false
    end,
    [12932] = function(upv_1)
        return function()
            upv_1.Enabled = false
        end
    end,
    [13133] = function(upv_1, upv_2, upv_3, upv_4, upv_5)
        return function(Q)
            local p = Q
            if p then
                local ok, err = pcall(function()
                    local T, k
                    local clientRun = require(upv_1.LocalFX).ClientRun
                    if not isfunctionhooked(clientRun) then
                        k = clientRun
                        T = nil
                        T = hookfunction(k, newcclosure(function(...)
                            local args = table.pack(...)
                            local e, o
                            local n = { table.unpack(args, 1, args.n) }
                            local g, N = n[1], n[2]
                            if g then
                                e, o = g, N
                                if o then
                                    if upv_2 then
                                        if upv_3:LocalFX(e, o) then
                                            return T(table.unpack(args, 1, args.n))
                                        else
                                            return
                                        end
                                    else
                                        return T(table.unpack(args, 1, args.n))
                                    end
                                else
                                    return T(table.unpack(args, 1, args.n))
                                end
                            else
                                return T(table.unpack(args, 1, args.n))
                            end
                        end))
                        upv_3.list[k] = true
                        upv_4.precise = true
                    end
                    return
                end)
                if not ok then
                    p = err
                    upv_5.Notify("Track Precise", "Failed to hook function:\10" .. tostring(p))
                end
            end
        end
    end,
    [13163] = function(upv_1, upv_2)
        return function(E)
            local obj, p = E, nil
            upv_1:Set3dRenderingEnabled(not obj)
            if obj then
                local frame = Instance.new("Frame")
                frame.Size = UDim2.new(1, 0, 1, 0)
                obj, p = frame, "BackgroundColor3"
                obj[p] = Color3.new(0, 0, 0)
                obj.BorderSizePixel = 0
                obj.ZIndex = 0
                obj.Parent = upv_2
            else
                E = upv_2:FindFirstChild("Frame")
                if E then
                    obj = E
                    obj:Destroy()
                end
            end
        end
    end,
    [13167] = function(upv_1, upv_2, upv_3, upv_4)
        return function()
            upv_1 += 1
            local p, h, T = upv_1, upv_3(), function()
                upv_4.field = nil
                return
            end
            upv_2:Add(p, h.Died:Connect(T))
        end
    end,
    [13454] = function(upv_1, upv_2)
        return function(s)
            local p, h = s, nil
            if p then
                h = not upv_1:Get("sprouts")
                if h then
                    upv_1:Add("sprouts", workspace.Sprouts.ChildAdded:Connect(function(child)
                        if child.Name == "Sprout" then
                            upv_2.sprouts[child] = true
                        end
                        return
                    end))
                    p = upv_1
                    p:Add("sprouts2", workspace.Sprouts.ChildRemoved:Connect(function(child)
                        if child.Name == "Sprout" then
                            upv_2.sprouts[child] = nil
                        end
                        return
                    end))
                    local s_1, args = ipairs, table.pack(workspace.Sprouts:GetChildren())
                    for _, v in ipairs(table.unpack(args, 1, args.n)) do
                        if v.Name == "Sprout" then
                            upv_2.sprouts[v] = true
                        end
                    end
                end
            else
                h = p
                upv_1:Cancel("sprouts")
                upv_1:Cancel("sprouts2")
            end
        end
    end,
    [13571] = function(upv_1)
        return function(E)
            upv_1.tokenlink[E] = nil
            upv_1.tokens[E] = nil
        end
    end,
    [13706] = function(upv_1, upv_2, upv_3, upv_4, upv_5)
        return function(E)
            if E == "Tween" then
                if upv_1.vars.movement == "Walk" then
                    upv_2.Notify("Coconut Crab", "Tween kill method requires\10tween movement")
                    upv_3.Set("Walk")
                else
                    upv_4.crabmethod = E
                    upv_5()
                end
            else
                upv_4.crabmethod = E
                upv_5()
            end
        end
    end,
    [13896] = function(upv_1, upv_2)
        return function(M)
            local p = nil
            if M then
                p = not upv_1:Get("puppyball")
                if p then
                    upv_1:Add("puppyball", workspace.ChildAdded:Connect(function(child)
                        if child.Name == "ReindeerBall" then
                            upv_2.puppyball[child] = true
                        elseif child.Name == "TennisBall" then
                            upv_2.puppyball[child] = true
                        end
                        return
                    end))
                    upv_1:Add("puppyball2", workspace.ChildRemoved:Connect(function(child)
                        if child.Name == "ReindeerBall" then
                            upv_2.puppyball[child] = nil
                        elseif child.Name == "TennisBall" then
                            upv_2.puppyball[child] = nil
                        end
                        return
                    end))
                end
            else
                p = M
                upv_1:Cancel("puppyball")
                upv_1:Cancel("puppyball2")
            end
        end
    end,
    [13938] = function(upv_1)
        return function(E)
            upv_1(E)
        end
    end,
    [14006] = function(upv_1, upv_2, upv_3, upv_4, upv_5, upv_6, upv_7, upv_8, E)
        return function()
            local J, e, o, n, g, N, C, R, u
            local E_1 = upv_1[upv_2]
            local Y_1 = not E_1
            if E_1 then
                J, e = upv_1, upv_2
                o = nil
            else
                J, e, o = upv_1, upv_2, Y_1
            end
            J[e] = o
            local S = upv_1[upv_2]
            if S then
                J, e, o = upv_3, "Text", "   "
                n = utf8.char(10003) .. " "
                if not n then
                    n = ""
                end
            else
                J, e, o, n = upv_3, "Text", "   ", S
                n = ""
            end
            J[e] = o .. n .. upv_2
            if upv_4 then
                if upv_7 then
                    local E_2, Y_2 = upv_7, upv_1[upv_2]
                    local M_1 = not Y_2
                    if Y_2 then
                        J, e = E_2, upv_2
                        o = nil
                    else
                        J, e, o = E_2, upv_2, M_1
                    end
                    J[e] = o
                else
                    local S, d, Z = upv_4, {}, upv_1[upv_2]
                    local _ = not Z
                    if Z then
                        J, e, o, n = S, 4, d, upv_2
                        g = nil
                    else
                        J, e, o, n, g = S, 4, d, upv_2, _
                    end
                    o[n] = g
                    J[e] = o
                    upv_7 = upv_4[4]
                end
            else
                local S, d, Z = {}, {}, upv_1[upv_2]
                local _ = not Z
                if Z then
                    J, e, o, n, g, N, C, R = upv_5, upv_6, S, false, false, 100, d, upv_2
                    u = nil
                else
                    J, e, o, n, g, N, C, R, u = upv_5, upv_6, S, false, false, 100, d, upv_2, _
                end
                C[R] = u
                E:al(o, 0, n, g, N, C)
                J[e] = o
                upv_4 = upv_5[upv_6]
                upv_7 = upv_4[4]
            end
            upv_8()
        end
    end,
    [14172] = function(upv_1, upv_2)
        return function()
            upv_1 = true
            upv_2:Cancel("movetofinished")
        end
    end,
    [14179] = function(upv_1, upv_2, upv_3, upv_4, upv_5)
        return function(Q)
            local p = Q
            if p then
                local ok, err = pcall(function()
                    local k, P
                    local clientRun = require(upv_1.LocalFX).ClientRun
                    if not isfunctionhooked(clientRun) then
                        P = clientRun
                        k = nil
                        k = hookfunction(P, function(...)
                            local args = table.pack(...)
                            local o, n
                            local g = { table.unpack(args, 1, args.n) }
                            local N, C = g[1], g[2]
                            if N then
                                o, n = N, C
                                if n then
                                    if upv_2 then
                                        if upv_3:LocalFX(o, n) then
                                            return k(table.unpack(args, 1, args.n))
                                        else
                                            return
                                        end
                                    else
                                        return k(table.unpack(args, 1, args.n))
                                    end
                                else
                                    return k(table.unpack(args, 1, args.n))
                                end
                            else
                                return k(table.unpack(args, 1, args.n))
                            end
                        end)
                        upv_3.list[P] = true
                        upv_4.precise = true
                    end
                    return
                end)
                if not ok then
                    p = err
                    upv_5.Notify("Hide Precise Targets", "Failed to hook function:\10" .. tostring(p))
                end
            end
        end
    end,
    [14271] = function(upv_1)
        return function(E)
            upv_1.Button.Visible = E
        end
    end,
    [14287] = function(upv_1, upv_2, upv_3)
        return function(E)
            local p = E
            if p then
                p = upv_1
                if p then
                    E = upv_2
                    local s_1 = not E
                    if E then
                        p = os.clock() - upv_2 > 4
                        if not p then
                            return
                        end
                    else
                        p = s_1
                    end
                    upv_2 = os.clock()
                    upv_1.Set(false)
                    upv_3.Notify("Fast Coconut Tween", "This feature is detected and can get you reset.\10Are you sure you want to enable it?")
                end
            end
        end
    end,
    [14292] = function(upv_1)
        return function(E)
            upv_1:task(E)
        end
    end,
    [14493] = function(upv_1, upv_2)
        return function(E)
            if not upv_1 then
                upv_1 = {}
            end
            upv_1[upv_2] = "slider"
        end
    end,
    [14526] = function(upv_1)
        return function(E)
            upv_1(E)
        end
    end,
    [14733] = function(upv_1, upv_2, upv_3, upv_4)
        return function(M)
            local Y = M
            if Y then
                local ok, err = pcall(function()
                    local h, T, obj
                    local actions = require(upv_1.ClientScripts.Listeners.StationsListener).Actions
                    if not isfunctionhooked(actions.Spawn) then
                        obj = actions
                        h = nil
                        h = hookfunction(obj.Spawn, function(P)
                            if upv_2 then
                                upv_3.StationSpawn(P)
                                return
                            else
                                return h(h)
                            end
                        end)
                        T = nil
                        T = hookfunction(obj.AnimDestroy, function(h)
                            if upv_2 then
                                upv_2.precisemark[h.Id] = nil
                                upv_2.marks[h.Id] = nil
                                return
                            else
                                return T(T)
                            end
                        end)
                        upv_3.list[obj.AnimDestroy] = true
                        upv_3.list[obj.Spawn] = true
                        local stations = workspace:FindFirstChild("Stations")
                        if stations then
                            obj = stations
                            obj:Destroy()
                            upv_2.precisemark = {}
                            upv_2.marks = {}
                        end
                    end
                    return
                end)
                if not ok then
                    Y = err
                    upv_4.Notify("Hide Marks", "Failed to hook function:\10" .. tostring(Y))
                end
            end
        end
    end,
    [14885] = function(upv_1, upv_2, upv_3)
        return function(E)
            if upv_1 then
                upv_1.SetVisible(not E)
                upv_2.SetVisible(not E)
                upv_3.Refresh()
            end
        end
    end,
    [14907] = function(upv_1, upv_2)
        return function(E)
            upv_1(E)
            upv_2(E)
        end
    end,
    [15061] = function(upv_1)
        return function(E)
            upv_1.PlayerGui.ScreenGui.Enabled = not E
        end
    end,
    [15081] = function(upv_1, upv_2, upv_3, upv_4, upv_5, upv_6, upv_7, upv_8, upv_9, upv_10, upv_11, upv_12, upv_13)
        return function()
            local g, N
            upv_1.Text = "   Amulet Type: " .. upv_2
            upv_3()
            upv_4 = upv_2
            upv_7 = upv_5.amulets[upv_4 .. " " .. upv_6]
            local s_1 = #upv_8
            local Y_1 = {
                nil,
                0,
                s_1,
                g,
                1
            }
            g = Y_1
            while true do
                local C, R, u = g[2], g[5], g[3]
                local S, d = C + R, R <= 0
                R, C = S >= u, S <= u
                u = d and R or not d and C
                g[2] = S
                if u then
                    N = S
                    table.remove(upv_8):Destroy()
                else
                    local s_2 = g[4]
                    g = s_2
                    upv_9.amulet[upv_10 .. "4"] = {}
                    upv_9.amulet[upv_10 .. "3"] = upv_2
                    upv_11()
                    upv_12 = upv_9.amulet[upv_10 .. "4"]
                    upv_13()
                    return
                end
            end
        end
    end,
    [15139] = function(upv_1)
        return function(E)
            upv_1(E)
        end
    end,
    [15279] = function(upv_1, upv_2)
        return function(E)
            upv_1.disconnectid = E
            upv_2()
        end
    end,
    [15293] = function(upv_1, upv_2, upv_3, upv_4, upv_5, upv_6, upv_7, upv_8, upv_9)
        return function()
            local J, e, o, n, g, N
            while task.wait(1) do
                local p_1, h_1 = os.clock() - upv_1.start, upv_2.CoreStats.Honey.Value - upv_1.honeyatstart
                local s_1 = h_1 / p_1 * 3600
                J, e, o, n, g, N = h_1, s_1, upv_3, "Text", "Uptime: ", upv_4(p_1)
                o[n] = g .. N
                upv_5.Text = "Server Uptime: " .. upv_4(upv_6.Value)
                upv_7.Text = "Session Honey: " .. upv_8(J)
                upv_9.Text = "Honey per Hour: " .. upv_8(e)
            end
        end
    end,
    [15328] = function(E)
        local M = E
        M = tonumber(M) + 1
        return M
    end,
    [15512] = function(upv_1, upv_2, upv_3, upv_4, upv_5, upv_6, upv_7)
        return function()
            local k, P, J, e
            task.wait(5)
            while task.wait(1) do
                local Y_2 = upv_2(upv_3["Commando Chick"], true)
                if Y_2 then
                    k, P, J, e = upv_1, "Text", "Commando Chick: ", Y_2
                else
                    k, P, J = upv_1, "Text", "Commando Chick: "
                    e = "\226\156\133"
                end
                k[P] = J .. e
                local h_1 = upv_2(upv_3.CoconutCrab, true)
                if h_1 then
                    k, P, J, e = upv_4, "Text", "Coconut Crab: ", h_1
                else
                    k, P, J = upv_4, "Text", "Coconut Crab: "
                    e = "\226\156\133"
                end
                k[P] = J .. e
                local s_1 = upv_2(upv_3.TunnelBear, true)
                if s_1 then
                    k, P, J, e = upv_5, "Text", "Tunnel Bear: ", s_1
                else
                    k, P, J = upv_5, "Text", "Tunnel Bear: "
                    e = "\226\156\133"
                end
                k[P] = J .. e
                local o = upv_2(upv_3["King Beetle Cave"], true)
                if o then
                    k, P, J, e = upv_6, "Text", "King Beetle: ", o
                else
                    k, P, J = upv_6, "Text", "King Beetle: "
                    e = "\226\156\133"
                end
                k[P] = J .. e
                local Y_1 = upv_2(upv_3.StumpSnail, true)
                if Y_1 then
                    k, P, J, e = upv_7, "Text", "Stump Snail: ", Y_1
                else
                    k, P, J = upv_7, "Text", "Stump Snail: "
                    e = "\226\156\133"
                end
                k[P] = J .. e
            end
        end
    end,
    [15586] = function(upv_1, upv_2, upv_3)
        return function(E)
            local p = E
            if p then
                p = upv_1
                if p then
                    E = upv_2
                    local h = not E
                    if E then
                        p = os.clock() - upv_2 > 4
                        if not p then
                            return
                        end
                    else
                        p = h
                    end
                    upv_2 = os.clock()
                    upv_1.Set(false)
                    upv_3.Notify("Fast Tween To Rares", "This feature is detected and can get you reset.\10Are you sure you want to enable it?")
                end
            end
        end
    end,
    [15733] = function(upv_1, upv_2, upv_3, upv_4, upv_5)
        return function()
            local T, k, P
            local J = upv_1(upv_2.BuffTile, "Field Corruption")
            k, T, P = upv_3.buff_values2.fieldcorruption, J, upv_4
            if J then
                T = math.floor((T.Mods[1].MinValue + T.Mods[1].ValuePerStack * (T.Combo - 1)) * 1000) / 10
            end
            if not T then
                T = nil
            end
            k[P] = T
            local M_1, args = ipairs, table.pack(workspace.Balloons.HiveBalloons:GetChildren())
            for _, v in ipairs(table.unpack(args, 1, args.n)) do
                if v.BalloonRoot.Position.X == upv_5.SpawnPos.Value.Position.X then
                    upv_3.buff_values2.balloonpollen[upv_4] = tonumber(string.gsub(v.BalloonBody.GuiAttach.Gui.Bar.TextLabel.Text, ",", "")) or nil
                end
            end
        end
    end,
    [15988] = function(upv_1, upv_2)
        return function(E)
            upv_1.toys.shrineitem = E
            upv_2()
        end
    end,
    [16025] = function(upv_1)
        return function(E)
            upv_1(E)
        end
    end,
    [16199] = function(E)
        local obj = E
        if obj then
            E = workspace:FindFirstChild("Flowers")
            if E then
                obj = E
                obj:Destroy()
            end
        end
    end,
    [16324] = function(upv_1, upv_2)
        return function(E)
            upv_1.key = E
            upv_2()
        end
    end,
    [16326] = function(upv_1, upv_2, upv_3)
        return function(E)
            upv_1.Remove(E)
            upv_2.toys.stackselect[E] = nil
            upv_3()
        end
    end
}

-- Main entry chunk
local r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16, r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32, r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48, r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64, r65, r66, r67, r68, r69, r70, r71, r72, r73, r74, r75, r76, r77, r78, r79, r80, r81, r82, r83, r84, r85, r86, r87, r88, r89, r90, r91, r92, r93, r94, r95, r96, r97, r98, r99, r100, r101, r102, r103, r104, r105, r106, r107, r108, r109, r110, r111, r112, r113, r114, r116, r117, r118, r119, r120, r121, r123, r124, r125, r126, r127, r128, r129, r130, r131, r132, r133, r134, r135, r137, r138, r139, r140, r141, r142, r143, r144, r145, r146, r147, r148, r149, r150, r151, r152, r153, r154, r155, r156, r157, r158, r159, r160, r161, r162, r163, r164, r166, r167, r168, r169, r170, r171, r172, r173, r174
r81 = r90
r93 = r94
r12 = table.pack(select(1, ...))
r84 = r54
r85 = r4
r87 = r3
r88 = r75
r89 = r61
r90 = r59
r91 = r124
r92 = r6
r39 = r47
r94 = r121
r58 = r67
r95 = r95
r96 = r1
r97 = r124
r98 = r4
r99 = r107
r100 = r42
r101 = r71
r37 = r30
r102 = r19
r82 = r123
r103 = r112
r22 = r35
r67 = r42
r76 = r46
r108 = r66
r64 = r11
r77 = r16
r78 = r73
r60 = r51
r61 = r68
r59 = r49
r28 = r73
r104 = r54
r105 = r5
r106 = r114
r107 = r34
r66 = r36
r109 = r38
r110 = r49
r20 = r126
r18 = r126
r111 = r43
r112 = r119
r113 = r35
r114 = r35
r75 = table.pack()
r32 = 108
r38 = r43
r1 = r33
r2 = r63
r6 = r11
r8 = r14
r13 = r47
r40 = r47
r3 = r121
r4 = r55
r5 = r42
r7 = r80
r9 = r126
r10 = r124
r11 = r55
r14 = r118
r15 = r127
r16 = r21
r17 = r79
r41 = r52
r44 = r69
r45 = r118
r46 = r121
r47 = r35
r48 = r31
r49 = r21
r50 = r53
r51 = r30
r52 = r125
r53 = r121
r54 = r127
r30 = r79
r21 = r79
r29 = r118
r31 = r126
r80 = r73
r27 = r42
r19 = r116
r63 = r79
r35 = r121
r33 = r71
r42 = r55
r43 = r68
r36 = r23
r34 = r123
r62 = r124
r116 = r124
r117 = r55
r25 = r79
r26 = r120
r23 = r119
r24 = r127
type _DEOBF_WARNING_1 = nil -- [DEOBF WARNING: irreducible CFG with 553 blocks at pc=50]
local _pc = 50
while true do
    local _deobf_else_9 = false
    if _pc <= 4679 then
        if _pc <= 1820 then
            if _pc <= 814 then
                if _pc <= 475 then
                    if _pc <= 215 then
                        if _pc <= 128 then
                            if _pc == 21 then
                                r100(78000803, 4)
                                r102()
                                r32 = 84
                                r84 = 187477769
                                _pc = 4490
                            elseif _pc == 50 then
                                r118 = r124
                                r119 = r70
                                r121 = r126
                                r124 = r126
                                r120 = r70
                                r123 = r83
                                r125 = r71
                                r126 = r71
                                r127 = r127
                                r128 = r71
                                r129 = r69
                                r130 = r71
                                r134 = r79
                                r135 = r79
                                r138 = r79
                                r83 = r79
                                r131 = r72
                                r132 = r55
                                r133 = r70
                                r137 = r72
                                r139 = r73
                                r140 = r72
                                r141 = r55
                                r142 = r73
                                r143 = r69
                                r79 = r70
                                r144 = r68
                                r145 = r56
                                r146 = r69
                                r147 = r73
                                r167 = r46
                                r168 = r47
                                r174 = r54
                                if r32 <= 133 then
                                    _pc = 4899
                                else
                                    _pc = 7557
                                end
                            elseif _pc == 57 then
                                r32 = 219
                                _pc = 7240
                            elseif _pc == 86 then
                                if r32 <= 12 then
                                    _pc = 1528
                                else
                                    break
                                end
                            elseif _pc == 96 then
                                if r32 <= 30 then
                                    _pc = 227
                                else
                                    _pc = 215
                                end
                            elseif _pc == 98 then
                                if r32 <= 29 then
                                    _pc = 1396
                                else
                                    _pc = 96
                                end
                            elseif _pc == 108 then
                                r5 = r8
                                r6 = r4
                                r5 = r5(r6, r7)
                                buffer.readi32(r4, 681)
                                r10 = 104577997
                                r6 = r35
                                r7 = r10
                                r8 = r4
                                r6, r7 = r6(r7, r8, r9)
                                r21 = r6
                                r2 = r7
                                r4 = r101
                                r1 = bit32.bxor(r1, r4)
                                r79 = bit32.band(r3, 4294967295)
                                r144 = bit32.band(r5, 4294967295)
                                r145 = bit32.band(1872940361 * bit32.band(r79 * r144, 4294967295), 4294967295) + 3745880828
                                r32 = 127
                                r143 = 0
                                _pc = 3546
                            elseif _pc == 128 then
                                r99(324981234, r21)
                                r32 = 174
                                _pc = 7499
                            else
                                _deobf_else_9 = true
                            end
                        else
                            if _pc == 140 then
                                if r32 <= 10 then
                                    _pc = 128
                                else
                                    _pc = 197
                                end
                            elseif _pc == 144 then
                                r100(78000803, 4)
                                r102()
                                r84 = 187477769
                                if true then
                                    _pc = 144
                                else
                                    _pc = 149
                                end
                            elseif _pc == 148 then
                                if true then
                                    _pc = 144
                                else
                                    _pc = 149
                                end
                            elseif _pc == 149 then
                                r29:Destroy()
                                r7 = r84
                                r20 = r29
                                r4 = "Folder"
                                r3 = r19(r4, r20)
                                r18 = r3
                                r21(r18, "Folder", 132294856)
                                r5 = r18.Parent
                                r3 = r22
                                r4 = r20
                                r3 = r3(r4, r5)
                                if r3 then
                                    _pc = 182
                                else
                                    _pc = 178
                                end
                            elseif _pc == 178 then
                                r32 = 135
                                r29 = r7
                                _pc = 7322
                            elseif _pc == 182 then
                                r32 = 128
                                r19 = 45
                                r29 = r7
                                _pc = 3540
                            elseif _pc == 197 then
                                r3, r4, r5 = r29.GetChildren(r29)
                                break
                            elseif _pc == 211 then
                                if r32 <= 17 then
                                    _pc = 645
                                else
                                    _pc = 1604
                                end
                            elseif _pc == 215 then
                                if r32 <= 31 then
                                    _pc = 1482
                                else
                                    _pc = 372
                                end
                            else
                                _deobf_else_9 = true
                            end
                        end
                    else
                        if _pc <= 322 then
                            if _pc == 227 then
                                r5 = type(_ENV.o[r21])
                                r4 = "number"
                                r3 = r22(r4, r5)
                                r32 = r3
                                if r32 then
                                    _pc = 477
                                else
                                    _pc = 1690
                                end
                            elseif _pc == 238 then
                                if r32 <= 19 then
                                    _pc = 211
                                else
                                    _pc = 358
                                end
                            elseif _pc == 287 then
                                r99(bit32.bxor(r1, 921404368), r31)
                                r3 = r21.Z == 0
                                if r3 then
                                    _pc = 57
                                else
                                    _pc = 2262
                                end
                            elseif _pc == 300 then
                                if r32 <= 13 then
                                    _pc = 86
                                else
                                    _pc = 1498
                                end
                            elseif _pc == 304 then
                                if r32 <= 24 then
                                    _pc = 339
                                else
                                    _pc = 322
                                end
                            elseif _pc == 309 then
                                r32 = 68
                                r30 = r19
                                _pc = 4871
                            elseif _pc == 313 then
                                r32 = 68
                                _pc = 4871
                            elseif _pc == 322 then
                                r100(78000803, 4)
                                r102()
                                r32 = 9
                                r84 = 187477769
                                _pc = 560
                            else
                                _deobf_else_9 = true
                            end
                        else
                            if _pc == 339 then
                                if r30 then
                                    _pc = 313
                                else
                                    _pc = 309
                                end
                            elseif _pc == 351 then
                                if r32 <= 32 then
                                    _pc = 1496
                                else
                                    _pc = 1547
                                end
                            elseif _pc == 358 then
                                if r32 <= 21 then
                                    _pc = 387
                                else
                                    _pc = 437
                                end
                            elseif _pc == 370 then
                                if r32 <= 23 then
                                    _pc = 238
                                else
                                    _pc = 1480
                                end
                            elseif _pc == 372 then
                                r21[r29] = r25
                                r21[302174734] = 1674217591
                                r21[2370855549] = 719714114
                                r5 = r21
                                r27(r33, r5, 50462360)
                                r5 = { [1732567047] = 1299243142, [3591073810] = 1996925454 }
                                r6 = 50462360
                                r3 = r27
                                r4 = r30
                                r3(r4, r5, r6)
                                r30 = game
                                r7 = workspace
                                r21 = function(...)
                                    local l1_r1, l1_r3, l1_r4, l1_r5, l1_r6, l1_r8, l1_r10, l1_r12, l1_r13, l1_r14, l1_r15, l1_r16, l1_r17, l1_r18, l1_r19, l1_r21, l1_r22, l1_r24, l1_r25, l1_r31, l1_r32, l1_r33, l1_r34
                                    local function _cfg_scc_1(_pc)
                                        type _DEOBF_WARNING_4 = nil -- [DEOBF WARNING: irreducible CFG with 145 blocks]
                                        while true do
                                            local _deobf_else_8 = false
                                            if _pc <= 667 then
                                                if _pc <= 375 then
                                                    if _pc <= 189 then
                                                        if _pc <= 95 then
                                                            if _pc == 7 then
                                                                if l1_r8 <= 4 then
                                                                    _pc = 196
                                                                else
                                                                    _pc = 1143
                                                                end
                                                            elseif _pc == 18 then
                                                                if l1_r8 then
                                                                    _pc = 1097
                                                                else
                                                                    return 2, 968
                                                                end
                                                            elseif _pc == 34 then
                                                                if l1_r8 <= 31 then
                                                                    return 2, 612
                                                                else
                                                                    _pc = 625
                                                                end
                                                            elseif _pc == 43 then
                                                                if l1_r8 <= 36 then
                                                                    _pc = 1293
                                                                else
                                                                    _pc = 875
                                                                end
                                                            elseif _pc == 62 then
                                                                l1_r8 = 32
                                                                _pc = 617
                                                            elseif _pc == 72 then
                                                                l1_r8 = 1
                                                                _pc = 171
                                                            elseif _pc == 77 then
                                                                if l1_r8 then
                                                                    _pc = 1097
                                                                else
                                                                    _pc = 72
                                                                end
                                                            elseif _pc == 78 then
                                                                l1_r4 = r22(#l1_r13, #l1_r21)
                                                                l1_r8 = l1_r4
                                                                if l1_r8 then
                                                                    _pc = 62
                                                                else
                                                                    _pc = 77
                                                                end
                                                            elseif _pc == 95 then
                                                                r100(78000803, 4)
                                                                r84 = 187477769
                                                                r102()
                                                                l1_r8 = 37
                                                                _pc = 524
                                                            else
                                                                _deobf_else_8 = true
                                                            end
                                                        else
                                                            if _pc == 105 then
                                                                if l1_r8 <= 40 then
                                                                    _pc = 78
                                                                else
                                                                    _pc = 107
                                                                end
                                                            elseif _pc == 107 then
                                                                if l1_r8 <= 41 then
                                                                    _pc = 95
                                                                else
                                                                    _pc = 1031
                                                                end
                                                            elseif _pc == 119 then
                                                                l1_r8 = 2
                                                                _pc = 213
                                                            elseif _pc == 130 then
                                                                l1_r8 = 20
                                                                _pc = 856
                                                            elseif _pc == 139 then
                                                                if l1_r8 <= 33 then
                                                                    _pc = 663
                                                                else
                                                                    _pc = 1009
                                                                end
                                                            elseif _pc == 150 then
                                                                l1_r4(78000803, 4)
                                                                r84 = 187477769
                                                                r102()
                                                                l1_r8 = 32
                                                                _pc = 617
                                                            elseif _pc == 158 then
                                                                r100(78000803, 4)
                                                                r84 = 187477769
                                                                r102()
                                                                l1_r8 = 22
                                                                _pc = 761
                                                            elseif _pc == 171 then
                                                                l1_r4 = r100
                                                                if l1_r33 ~= 457877091 then
                                                                    _pc = 150
                                                                else
                                                                    _pc = 1031
                                                                end
                                                            elseif _pc == 189 then
                                                                if l1_r8 <= 0 then
                                                                    _pc = 158
                                                                else
                                                                    _pc = 171
                                                                end
                                                            else
                                                                _deobf_else_8 = true
                                                            end
                                                        end
                                                    else
                                                        if _pc <= 306 then
                                                            if _pc == 196 then
                                                                if l1_r8 <= 1 then
                                                                    _pc = 189
                                                                else
                                                                    _pc = 229
                                                                end
                                                            elseif _pc == 213 then
                                                                l1_r13 = l1_r31.Name
                                                                l1_r21 = l1_r31.Name
                                                                l1_r6 = type(l1_r13)
                                                                l1_r4 = r22("string", l1_r6)
                                                                l1_r8 = l1_r4
                                                                if l1_r8 then
                                                                    _pc = 281
                                                                else
                                                                    _pc = 280
                                                                end
                                                            elseif _pc == 224 then
                                                                if l1_r8 <= 3 then
                                                                    _pc = 266
                                                                else
                                                                    return 2, 252
                                                                end
                                                            elseif _pc == 226 then
                                                                l1_r8 = 5
                                                                _pc = 1217
                                                            elseif _pc == 229 then
                                                                if l1_r8 <= 2 then
                                                                    _pc = 213
                                                                else
                                                                    _pc = 224
                                                                end
                                                            elseif _pc == 266 then
                                                                r100(78000803, 4)
                                                                r84 = 187477769
                                                                r102()
                                                                l1_r8 = 23
                                                                _pc = 954
                                                            elseif _pc == 280 then
                                                                if l1_r8 then
                                                                    _pc = 1097
                                                                else
                                                                    _pc = 226
                                                                end
                                                            elseif _pc == 281 then
                                                                l1_r8 = 28
                                                                _pc = 360
                                                            elseif _pc == 306 then
                                                                l1_r8 = 14
                                                                _pc = 434
                                                            else
                                                                _deobf_else_8 = true
                                                            end
                                                        else
                                                            if _pc == 311 then
                                                                l1_r8 = 29
                                                                _pc = 367
                                                            elseif _pc == 313 then
                                                                if l1_r8 then
                                                                    _pc = 1097
                                                                else
                                                                    _pc = 306
                                                                end
                                                            elseif _pc == 316 then
                                                                if l1_r8 then
                                                                    _pc = 1097
                                                                else
                                                                    _pc = 130
                                                                end
                                                            elseif _pc == 331 then
                                                                l1_r8 = 43
                                                                l1_r13 = l1_r4
                                                                l1_r21 = l1_r5
                                                                _pc = 897
                                                            elseif _pc == 341 then
                                                                l1_r8 = 18
                                                                l1_r13 = r103[not l1_r13]
                                                                _pc = 820
                                                            elseif _pc == 350 then
                                                                if l1_r8 <= 38 then
                                                                    _pc = 341
                                                                else
                                                                    _pc = 535
                                                                end
                                                            elseif _pc == 360 then
                                                                l1_r12 = r22(l1_r13, l1_r21)
                                                                l1_r8 = l1_r12
                                                                if l1_r8 then
                                                                    _pc = 873
                                                                else
                                                                    _pc = 316
                                                                end
                                                            elseif _pc == 367 then
                                                                r100(78000803, 4)
                                                                r84 = 187477769
                                                                r102()
                                                                l1_r8 = 14
                                                                _pc = 434
                                                            elseif _pc == 375 then
                                                                if l1_r8 <= 11 then
                                                                    _pc = 471
                                                                else
                                                                    _pc = 478
                                                                end
                                                            else
                                                                _deobf_else_8 = true
                                                            end
                                                        end
                                                    end
                                                else
                                                    if _pc <= 544 then
                                                        if _pc <= 465 then
                                                            if _pc == 385 then
                                                                if l1_r8 <= 14 then
                                                                    _pc = 434
                                                                else
                                                                    _pc = 480
                                                                end
                                                            elseif _pc == 394 then
                                                                r100(78000803, 4)
                                                                r84 = 187477769
                                                                r102()
                                                                l1_r8 = 17
                                                                _pc = 746
                                                            elseif _pc == 410 then
                                                                if l1_r8 <= 13 then
                                                                    _pc = 375
                                                                else
                                                                    _pc = 385
                                                                end
                                                            elseif _pc == 412 then
                                                                l1_r8 = 42
                                                                _pc = 1031
                                                            elseif _pc == 434 then
                                                                l1_r8 = r103[not (l1_r22 == l1_r32)]
                                                                if l1_r8 then
                                                                    _pc = 465
                                                                else
                                                                    _pc = 438
                                                                end
                                                            elseif _pc == 438 then
                                                                if l1_r8 then
                                                                    _pc = 1097
                                                                else
                                                                    _pc = 467
                                                                end
                                                            elseif _pc == 439 then
                                                                if l1_r8 then
                                                                    _pc = 1097
                                                                else
                                                                    _pc = 493
                                                                end
                                                            elseif _pc == 456 then
                                                                l1_r4 = r22(l1_r32, l1_r31.ClassName)
                                                                l1_r8 = l1_r4
                                                                if l1_r8 then
                                                                    _pc = 412
                                                                else
                                                                    _pc = 439
                                                                end
                                                            elseif _pc == 465 then
                                                                l1_r8 = 24
                                                                _pc = 1120
                                                            else
                                                                _deobf_else_8 = true
                                                            end
                                                        else
                                                            if _pc == 467 then
                                                                l1_r8 = 26
                                                                _pc = 1085
                                                            elseif _pc == 471 then
                                                                r100(78000803, 4)
                                                                r84 = 187477769
                                                                r102()
                                                                l1_r8 = 33
                                                                _pc = 647
                                                            elseif _pc == 478 then
                                                                if l1_r8 <= 12 then
                                                                    _pc = 456
                                                                else
                                                                    return 2, 387
                                                                end
                                                            elseif _pc == 480 then
                                                                if l1_r8 <= 15 then
                                                                    _pc = 500
                                                                else
                                                                    _pc = 394
                                                                end
                                                            elseif _pc == 493 then
                                                                l1_r8 = 7
                                                                _pc = 1239
                                                            elseif _pc == 500 then
                                                                l1_r6 = coroutine.status(l1_r32)
                                                                l1_r4 = r22("dead", l1_r6)
                                                                l1_r8 = 44
                                                                l1_r13 = not l1_r4
                                                                _pc = 915
                                                            elseif _pc == 524 then
                                                                l1_r4 = l1_r31.Parent
                                                                l1_r5 = l1_r31.Parent
                                                                l1_r33 = bit32.bxor(l1_r33, 52656333)
                                                                if r103[not l1_r4] then
                                                                    _pc = 331
                                                                else
                                                                    _pc = 119
                                                                end
                                                            elseif _pc == 535 then
                                                                l1_r24 = false
                                                                l1_r5 = l1_r31.DescendantAdded
                                                                l1_r4 = l1_r31.DescendantAdded.Connect
                                                                l1_r6 = bit32.bxor(1549867511, 1326040604)
                                                                l1_r25 = l1_r6
                                                                l1_r16 = function(...)
                                                                    local l2_r2
                                                                    l2_r2 = 2
                                                                    while true do
                                                                        l1_r24 = true
                                                                        l2_r2 = bit32.bxor(l1_r25, 59898259) == 267815082
                                                                        if l2_r2 then
                                                                            l2_r2 = 1
                                                                            break
                                                                        else
                                                                            if l2_r2 then
                                                                                if l2_r2 <= 0 then
                                                                                    return
                                                                                elseif l2_r2 <= 1 then
                                                                                    break
                                                                                else
                                                                                    continue
                                                                                end
                                                                            else
                                                                                l2_r2 = 0
                                                                                return
                                                                            end
                                                                        end
                                                                    end
                                                                    l1_r25 = bit32.bxor(l1_r25, 326301919)
                                                                    l2_r2 = 0
                                                                end
                                                                l1_r14 = l1_r4(l1_r5, l1_r16)
                                                                l1_r8 = r103[not l1_r24]
                                                                l1_r32 = l1_r14
                                                                if l1_r8 then
                                                                    _pc = 575
                                                                else
                                                                    _pc = 572
                                                                end
                                                            elseif _pc == 544 then
                                                                if l1_r8 <= 10 then
                                                                    _pc = 7
                                                                else
                                                                    _pc = 1310
                                                                end
                                                            else
                                                                _deobf_else_8 = true
                                                            end
                                                        end
                                                    else
                                                        if _pc <= 615 then
                                                            if _pc == 548 then
                                                                if l1_r8 <= 42 then
                                                                    _pc = 105
                                                                else
                                                                    _pc = 941
                                                                end
                                                            elseif _pc == 568 then
                                                                if l1_r8 <= 10 then
                                                                    _pc = 7
                                                                else
                                                                    _pc = 1310
                                                                end
                                                            elseif _pc == 572 then
                                                                if l1_r8 then
                                                                    _pc = 577
                                                                else
                                                                    _pc = 580
                                                                end
                                                            elseif _pc == 575 then
                                                                l1_r8 = 0
                                                                _pc = 158
                                                            elseif _pc == 577 then
                                                                if l1_r8 <= 22 then
                                                                    _pc = 568
                                                                else
                                                                    _pc = 139
                                                                end
                                                            elseif _pc == 580 then
                                                                l1_r8 = 22
                                                                _pc = 761
                                                            elseif _pc == 608 then
                                                                l1_r8 = 41
                                                                _pc = 95
                                                            elseif _pc == 613 then
                                                                l1_r8 = 37
                                                                _pc = 524
                                                            elseif _pc == 615 then
                                                                if l1_r8 then
                                                                    _pc = 1097
                                                                else
                                                                    _pc = 608
                                                                end
                                                            else
                                                                _deobf_else_8 = true
                                                            end
                                                        else
                                                            if _pc == 617 then
                                                                l1_r5 = tostring(l1_r31)
                                                                l1_r4 = r22
                                                                l1_r6 = l1_r13
                                                                l1_r4 = l1_r4(l1_r5, l1_r6)
                                                                l1_r8 = l1_r4
                                                                if l1_r8 then
                                                                    _pc = 634
                                                                else
                                                                    _pc = 646
                                                                end
                                                            elseif _pc == 625 then
                                                                if l1_r8 <= 32 then
                                                                    _pc = 617
                                                                else
                                                                    _pc = 647
                                                                end
                                                            elseif _pc == 634 then
                                                                l1_r8 = 12
                                                                _pc = 456
                                                            elseif _pc == 638 then
                                                                l1_r8 = 6
                                                                _pc = 1255
                                                            elseif _pc == 646 then
                                                                if l1_r8 then
                                                                    _pc = 1097
                                                                else
                                                                    _pc = 638
                                                                end
                                                            elseif _pc == 647 then
                                                                l1_r6 = typeof(l1_r31)
                                                                l1_r4 = r22("Instance", l1_r6)
                                                                l1_r8 = l1_r4
                                                                if l1_r8 then
                                                                    _pc = 613
                                                                else
                                                                    _pc = 615
                                                                end
                                                            elseif _pc == 660 then
                                                                l1_r3 = bit32.bor(871, l1_r4)
                                                                _pc = 663
                                                            elseif _pc == 663 then
                                                                if l1_r8 <= 27 then
                                                                    _pc = 1332
                                                                else
                                                                    _pc = 1334
                                                                end
                                                            elseif _pc == 667 then
                                                                l1_r8 = 27
                                                                _pc = 946
                                                            else
                                                                _deobf_else_8 = true
                                                            end
                                                        end
                                                    end
                                                end
                                            else
                                                if _pc <= 1031 then
                                                    if _pc <= 884 then
                                                        if _pc <= 775 then
                                                            if _pc == 673 then
                                                                if l1_r8 <= 23 then
                                                                    _pc = 954
                                                                else
                                                                    _pc = 1120
                                                                end
                                                            elseif _pc == 716 then
                                                                l1_r8 = 45
                                                                _pc = 907
                                                            elseif _pc == 726 then
                                                                l1_r8 = l1_r13
                                                                if l1_r8 then
                                                                    _pc = 1097
                                                                else
                                                                    _pc = 775
                                                                end
                                                            elseif _pc == 730 then
                                                                if l1_r8 <= 21 then
                                                                    _pc = 816
                                                                else
                                                                    _pc = 761
                                                                end
                                                            elseif _pc == 742 then
                                                                if l1_r8 <= 17 then
                                                                    _pc = 746
                                                                else
                                                                    _pc = 798
                                                                end
                                                            elseif _pc == 744 then
                                                                if l1_r8 <= 19 then
                                                                    _pc = 742
                                                                else
                                                                    _pc = 828
                                                                end
                                                            elseif _pc == 746 then
                                                                l1_r4 = true
                                                                l1_r8 = 2
                                                                _pc = 213
                                                            elseif _pc == 761 then
                                                                l1_r4 = l1_r32.Connected
                                                                l1_r5 = r103
                                                                l1_r6 = true
                                                                l1_r8 = l1_r5[not l1_r4]
                                                                if l1_r8 then
                                                                    _pc = 1336
                                                                else
                                                                    _pc = 1101
                                                                end
                                                            elseif _pc == 775 then
                                                                l1_r8 = 30
                                                                _pc = 1315
                                                            else
                                                                _deobf_else_8 = true
                                                            end
                                                        else
                                                            if _pc == 798 then
                                                                if l1_r8 <= 18 then
                                                                    _pc = 820
                                                                else
                                                                    return 2, 801
                                                                end
                                                            elseif _pc == 816 then
                                                                l1_r4 = r100
                                                                l1_r4(78000803, 4)
                                                                r84 = 187477769
                                                                r102()
                                                                l1_r8 = 39
                                                                _pc = 535
                                                            elseif _pc == 820 then
                                                                if l1_r13 then
                                                                    _pc = 716
                                                                else
                                                                    _pc = 726
                                                                end
                                                            elseif _pc == 828 then
                                                                if l1_r8 <= 20 then
                                                                    _pc = 856
                                                                else
                                                                    _pc = 730
                                                                end
                                                            elseif _pc == 856 then
                                                                r100(78000803, 4)
                                                                r84 = 187477769
                                                                r102()
                                                                l1_r4 = 5844834807
                                                                l1_r8 = 40
                                                                _pc = 78
                                                            elseif _pc == 873 then
                                                                l1_r8 = 40
                                                                _pc = 78
                                                            elseif _pc == 875 then
                                                                if l1_r8 <= 37 then
                                                                    _pc = 524
                                                                else
                                                                    _pc = 350
                                                                end
                                                            elseif _pc == 881 then
                                                                l1_r8 = 16
                                                                _pc = 394
                                                            elseif _pc == 884 then
                                                                l1_r8 = 17
                                                                _pc = 746
                                                            else
                                                                _deobf_else_8 = true
                                                            end
                                                        end
                                                    else
                                                        if _pc <= 930 then
                                                            if _pc == 891 then
                                                                if l1_r8 then
                                                                    _pc = 1097
                                                                else
                                                                    _pc = 881
                                                                end
                                                            elseif _pc == 894 then
                                                                if l1_r8 <= 44 then
                                                                    _pc = 915
                                                                else
                                                                    _pc = 907
                                                                end
                                                            elseif _pc == 897 then
                                                                l1_r12 = r22(l1_r13, l1_r21)
                                                                l1_r8 = l1_r12
                                                                if l1_r8 then
                                                                    _pc = 884
                                                                else
                                                                    _pc = 891
                                                                end
                                                            elseif _pc == 905 then
                                                                l1_r8 = l1_r13
                                                                if l1_r8 then
                                                                    _pc = 1097
                                                                else
                                                                    _pc = 930
                                                                end
                                                            elseif _pc == 907 then
                                                                if l1_r13 then
                                                                    return 2, 935
                                                                else
                                                                    _pc = 939
                                                                end
                                                            elseif _pc == 911 then
                                                                l1_r8 = 3
                                                                _pc = 266
                                                            elseif _pc == 915 then
                                                                if l1_r13 then
                                                                    _pc = 911
                                                                else
                                                                    _pc = 905
                                                                end
                                                            elseif _pc == 926 then
                                                                l1_r8 = 34
                                                                _pc = 1302
                                                            elseif _pc == 930 then
                                                                l1_r8 = 23
                                                                _pc = 954
                                                            else
                                                                _deobf_else_8 = true
                                                            end
                                                        else
                                                            if _pc == 939 then
                                                                l1_r8 = l1_r13
                                                                if l1_r8 then
                                                                    _pc = 1097
                                                                else
                                                                    _pc = 926
                                                                end
                                                            elseif _pc == 941 then
                                                                if l1_r8 <= 43 then
                                                                    _pc = 897
                                                                else
                                                                    _pc = 894
                                                                end
                                                            elseif _pc == 946 then
                                                                r100(78000803, 4)
                                                                r84 = 187477769
                                                                r102()
                                                                l1_r8 = 36
                                                                _pc = 1349
                                                            elseif _pc == 954 then
                                                                l1_r6 = getmetatable(l1_r31)
                                                                l1_r4 = r22("The metatable is locked", l1_r6)
                                                                l1_r8 = l1_r4
                                                                if l1_r8 then
                                                                    return 2, 1
                                                                else
                                                                    _pc = 18
                                                                end
                                                            elseif _pc == 974 then
                                                                if l1_r8 <= 26 then
                                                                    _pc = 1085
                                                                else
                                                                    _pc = 946
                                                                end
                                                            elseif _pc == 1008 then
                                                                if l1_r8 then
                                                                    _pc = 1097
                                                                else
                                                                    return 2, 986
                                                                end
                                                            elseif _pc == 1009 then
                                                                if l1_r8 <= 39 then
                                                                    _pc = 43
                                                                else
                                                                    _pc = 548
                                                                end
                                                            elseif _pc == 1016 then
                                                                l1_r8 = 8
                                                                _pc = 1197
                                                            elseif _pc == 1031 then
                                                                l1_r22 = l1_r31.DescendantRemoving
                                                                l1_r32 = l1_r31.DescendantRemoving
                                                                l1_r4 = r22(l1_r22, l1_r32)
                                                                l1_r8 = l1_r4
                                                                if l1_r8 then
                                                                    _pc = 311
                                                                else
                                                                    _pc = 313
                                                                end
                                                            else
                                                                _deobf_else_8 = true
                                                            end
                                                        end
                                                    end
                                                else
                                                    if _pc <= 1197 then
                                                        if _pc <= 1099 then
                                                            if _pc == 1062 then
                                                                l1_r8 = 21
                                                                _pc = 816
                                                            elseif _pc == 1064 then
                                                                l1_r8 = 39
                                                                _pc = 535
                                                            elseif _pc == 1067 then
                                                                if l1_r8 then
                                                                    _pc = 1097
                                                                else
                                                                    _pc = 1064
                                                                end
                                                            elseif _pc == 1080 then
                                                                l1_r8 = 35
                                                                l1_r13 = l1_r5
                                                                _pc = 1273
                                                            elseif _pc == 1085 then
                                                                l1_r5 = false
                                                                l1_r4 = r100
                                                                l1_r4(78000803, 4)
                                                                r84 = 187477769
                                                                l1_r4 = r102
                                                                r102()
                                                                if l1_r4 then
                                                                    return 2, 1282
                                                                else
                                                                    _pc = 660
                                                                end
                                                            elseif _pc == 1090 then
                                                                l1_r8 = 15
                                                                _pc = 500
                                                            elseif _pc == 1093 then
                                                                if l1_r8 <= 28 then
                                                                    _pc = 360
                                                                else
                                                                    _pc = 1295
                                                                end
                                                            elseif _pc == 1097 then
                                                                if l1_r8 <= 22 then
                                                                    _pc = 544
                                                                else
                                                                    _pc = 139
                                                                end
                                                            elseif _pc == 1099 then
                                                                if l1_r8 <= 25 then
                                                                    return 2, 19
                                                                else
                                                                    _pc = 974
                                                                end
                                                            else
                                                                _deobf_else_8 = true
                                                            end
                                                        else
                                                            if _pc == 1101 then
                                                                if l1_r8 then
                                                                    _pc = 1097
                                                                else
                                                                    _pc = 667
                                                                end
                                                            elseif _pc == 1120 then
                                                                l1_r16 = l1_r22.Connect
                                                                l1_r19 = l1_r22.Connect
                                                                l1_r14 = r28(bit32.bxor(l1_r33, 263562245), l1_r16, "Connect")
                                                                l1_r1 = l1_r14
                                                                l1_r4 = r28
                                                                l1_r18 = bit32.bxor(1524780129, 1419155689)
                                                                l1_r17 = l1_r4(l1_r18, l1_r19, "Connect")
                                                                l1_r15 = r22(l1_r16, l1_r19)
                                                                l1_r3 = l1_r17
                                                                l1_r8 = l1_r15
                                                                if l1_r8 then
                                                                    _pc = 1062
                                                                else
                                                                    _pc = 1067
                                                                end
                                                            elseif _pc == 1143 then
                                                                if l1_r8 <= 7 then
                                                                    _pc = 1212
                                                                else
                                                                    _pc = 1167
                                                                end
                                                            elseif _pc == 1160 then
                                                                if l1_r8 <= 9 then
                                                                    _pc = 1203
                                                                else
                                                                    return 2, 1147
                                                                end
                                                            elseif _pc == 1167 then
                                                                if l1_r8 <= 8 then
                                                                    _pc = 1197
                                                                else
                                                                    _pc = 1160
                                                                end
                                                            elseif _pc == 1182 then
                                                                if l1_r8 then
                                                                    _pc = 1097
                                                                else
                                                                    _pc = 1191
                                                                end
                                                            elseif _pc == 1189 then
                                                                l1_r8 = 33
                                                                _pc = 647
                                                            elseif _pc == 1191 then
                                                                l1_r8 = 11
                                                                _pc = 471
                                                            elseif _pc == 1197 then
                                                                l1_r8 = 35
                                                                l1_r13 = not r103[not l1_r13]
                                                                _pc = 1273
                                                            else
                                                                _deobf_else_8 = true
                                                            end
                                                        end
                                                    else
                                                        if _pc <= 1291 then
                                                            if _pc == 1203 then
                                                                l1_r6 = type(l1_r31)
                                                                l1_r5 = "userdata"
                                                                l1_r4 = r22
                                                                l1_r4 = l1_r4(l1_r5, l1_r6)
                                                                l1_r8 = l1_r4
                                                                if l1_r8 then
                                                                    _pc = 1189
                                                                else
                                                                    _pc = 1182
                                                                end
                                                            elseif _pc == 1212 then
                                                                if l1_r8 <= 5 then
                                                                    _pc = 1217
                                                                else
                                                                    _pc = 1268
                                                                end
                                                            elseif _pc == 1217 then
                                                                r100(78000803, 4)
                                                                r84 = 187477769
                                                                r102()
                                                                l1_r8 = 28
                                                                _pc = 360
                                                            elseif _pc == 1239 then
                                                                r100(78000803, 4)
                                                                r84 = 187477769
                                                                r102()
                                                                l1_r8 = 42
                                                                _pc = 1031
                                                            elseif _pc == 1255 then
                                                                r100(78000803, 4)
                                                                r84 = 187477769
                                                                r102()
                                                                l1_r8 = 12
                                                                _pc = 456
                                                            elseif _pc == 1268 then
                                                                if l1_r8 <= 6 then
                                                                    _pc = 1255
                                                                else
                                                                    _pc = 1239
                                                                end
                                                            elseif _pc == 1273 then
                                                                if l1_r13 then
                                                                    _pc = 1291
                                                                else
                                                                    _pc = 1277
                                                                end
                                                            elseif _pc == 1277 then
                                                                l1_r8 = l1_r13
                                                                if l1_r8 then
                                                                    _pc = 1097
                                                                else
                                                                    _pc = 1090
                                                                end
                                                            elseif _pc == 1291 then
                                                                l1_r8 = 44
                                                                _pc = 915
                                                            else
                                                                _deobf_else_8 = true
                                                            end
                                                        else
                                                            if _pc == 1293 then
                                                                if l1_r8 <= 34 then
                                                                    _pc = 1302
                                                                else
                                                                    _pc = 1326
                                                                end
                                                            elseif _pc == 1295 then
                                                                if l1_r8 <= 29 then
                                                                    _pc = 367
                                                                else
                                                                    _pc = 1315
                                                                end
                                                            elseif _pc == 1302 then
                                                                l1_r4, l1_r5 = pcall(coroutine.close, l1_r32)
                                                                l1_r4 = r103[not l1_r4]
                                                                l1_r13 = l1_r5
                                                                l1_r5 = not l1_r4
                                                                if l1_r4 then
                                                                    _pc = 1016
                                                                else
                                                                    _pc = 1080
                                                                end
                                                            elseif _pc == 1310 then
                                                                if l1_r8 <= 16 then
                                                                    _pc = 410
                                                                else
                                                                    _pc = 744
                                                                end
                                                            elseif _pc == 1315 then
                                                                l1_r6 = coroutine.status(l1_r32)
                                                                l1_r4 = r22("suspended", l1_r6)
                                                                l1_r13 = not l1_r4
                                                                l1_r8 = 45
                                                                _pc = 907
                                                            elseif _pc == 1326 then
                                                                if l1_r8 <= 35 then
                                                                    _pc = 1273
                                                                else
                                                                    _pc = 1349
                                                                end
                                                            elseif _pc == 1332 then
                                                                if l1_r8 <= 24 then
                                                                    _pc = 673
                                                                else
                                                                    _pc = 1099
                                                                end
                                                            elseif _pc == 1334 then
                                                                if l1_r8 <= 30 then
                                                                    _pc = 1093
                                                                else
                                                                    _pc = 34
                                                                end
                                                            elseif _pc == 1336 then
                                                                l1_r8 = 36
                                                                _pc = 1349
                                                            else
                                                                _deobf_else_8 = true
                                                            end
                                                        end
                                                    end
                                                end
                                            end
                                            if _deobf_else_8 then
                                                l1_r16 = l1_r32.Disconnect
                                                l1_r33 = bit32.bxor(l1_r33, l1_r1)
                                                l1_r14 = r28
                                                l1_r14(bit32.bxor(1549867511, 1461022199), l1_r16, "Disconnect")
                                                r109(l1_r16, l1_r34)
                                                l1_r16(l1_r32)
                                                l1_r8 = r103[not l1_r32.Connected]
                                                if l1_r8 then
                                                    return 2, 991
                                                else
                                                    _pc = 1008
                                                end
                                            end
                                        end
                                    end
                                    l1_r31, l1_r32, l1_r33 = ...
                                    l1_r8 = 9
                                    l1_r3 = l1_r25
                                    l1_r4 = l1_r17
                                    l1_r5 = l1_r24
                                    l1_r6 = l1_r17
                                    l1_r9 = l1_r21
                                    l1_r13 = l1_r10
                                    l1_r21 = l1_r24
                                    if l1_r8 <= 22 then
                                        if l1_r8 <= 10 then
                                            _cfg_scc_1(7)
                                            l1_r8 = 10
                                            r100(78000803, 4)
                                            r84 = 187477769
                                            r102()
                                            l1_r8 = 13
                                            l1_r4 = true
                                            l1_r8 = 31
                                            return
                                        else
                                            _cfg_scc_1(1310)
                                            l1_r8 = 10
                                            r100(78000803, 4)
                                            r84 = 187477769
                                            r102()
                                            l1_r8 = 13
                                            l1_r4 = true
                                            l1_r8 = 31
                                            return
                                        end
                                    else
                                        _cfg_scc_1(139)
                                        l1_r8 = 10
                                        r100(78000803, 4)
                                        r84 = 187477769
                                        r102()
                                        l1_r8 = 13
                                        l1_r4 = true
                                        l1_r8 = 31
                                        return
                                    end
                                end
                                r5 = "DataModel"
                                r6 = 132294856
                                r21(r30, r5, r6)
                                r21(r7, "Workspace", 132294856)
                                r5 = r7.Parent
                                r3 = r22(r30, r5)
                                if r3 then
                                    _pc = 1446
                                else
                                    _pc = 1435
                                end
                            elseif _pc == 387 then
                                if r32 <= 20 then
                                    _pc = 1538
                                else
                                    _pc = 1699
                                end
                            elseif _pc == 395 then
                                r32 = 44
                                r31 = 81
                                _pc = 2215
                            elseif _pc == 401 then
                                if r32 <= 25 then
                                    _pc = 304
                                else
                                    _pc = 1341
                                end
                            elseif _pc == 475 then
                                if r32 <= 4 then
                                    _pc = 2268
                                else
                                    _pc = 1488
                                end
                            else
                                _deobf_else_9 = true
                            end
                        end
                    end
                else
                    if _pc <= 616 then
                        if _pc <= 509 then
                            if _pc == 477 then
                                r32 = 99
                                _pc = 4331
                            elseif _pc == 481 then
                                r32 = 194
                                _pc = 9374
                            elseif _pc == 484 then
                                r7 = r5
                                _pc = 503
                            elseif _pc == 493 then
                                r32 = 46
                                r29 = r3
                                _pc = 1807
                            elseif _pc == 503 then
                                r38[1] = r3
                                if r7 then
                                    _pc = 493
                                else
                                    _pc = 481
                                end
                            elseif _pc == 505 then
                                if r7 then
                                    _pc = 503
                                else
                                    _pc = 484
                                end
                            elseif _pc == 508 then
                                if r6 then
                                    _pc = 505
                                else
                                    _pc = 509
                                end
                            elseif _pc == 509 then
                                r5 = r6
                                if r7 then
                                    _pc = 503
                                else
                                    _pc = 484
                                end
                            else
                                _deobf_else_9 = true
                            end
                        else
                            if _pc == 511 then
                                r7 = r4
                                if r6 then
                                    _pc = 505
                                else
                                    _pc = 509
                                end
                            elseif _pc == 554 then
                                if r32 then
                                    _pc = 9478
                                else
                                    _pc = 547
                                end
                            elseif _pc == 555 then
                                r32 = 90
                                r31 = 28
                                _pc = 3931
                            elseif _pc == 560 then
                                r5 = r110
                                r3 = pcall(coroutine.close, r5)
                                r32 = r103[not r3]
                                if r32 then
                                    _pc = 545
                                else
                                    _pc = 554
                                end
                            elseif _pc == 570 then
                                if r32 <= 8 then
                                    _pc = 555
                                else
                                    _pc = 560
                                end
                            elseif _pc == 590 then
                                if r32 <= 3 then
                                    _pc = 2280
                                else
                                    _pc = 2239
                                end
                            elseif _pc == 605 then
                                r100(78000803, 4)
                                r102()
                                r32 = 221
                                r84 = 187477769
                                _pc = 7203
                            elseif _pc == 612 then
                                if r32 <= 7 then
                                    _pc = 590
                                else
                                    _pc = 1494
                                end
                            elseif _pc == 616 then
                                r99(1544531108 + 56545778, r63)
                                r3 = r80 == "vector"
                                if r3 then
                                    _pc = 655
                                else
                                    _pc = 633
                                end
                            else
                                _deobf_else_9 = true
                            end
                        end
                    else
                        if _pc <= 737 then
                            if _pc == 633 then
                                r32 = 63
                                r63 = r3
                                _pc = 1196
                            elseif _pc == 645 then
                                if r32 <= 16 then
                                    _pc = 616
                                else
                                    _pc = 647
                                end
                            elseif _pc == 655 then
                                r32 = 265
                                _pc = 5343
                            elseif _pc == 672 then
                                break
                            elseif _pc == 720 then
                                if r32 <= 50 then
                                    _pc = 672
                                else
                                    _pc = 666
                                end
                            elseif _pc == 725 then
                                r100(78000803, 4)
                                r102()
                                r84 = 187477769
                                if true then
                                    _pc = 737
                                else
                                    _pc = 755
                                end
                            elseif _pc == 729 then
                                r10 = r30
                                r11 = r4
                                r9 = r22(r10, r11)
                                if r9 then
                                    _pc = 736
                                else
                                    _pc = 725
                                end
                            elseif _pc == 736 then
                                if true then
                                    _pc = 737
                                else
                                    _pc = 755
                                end
                            elseif _pc == 737 then
                                r5 = type(r7)
                                r3 = r22("function", r5)
                                if r3 then
                                    _pc = 743
                                else
                                    _pc = 736
                                end
                            else
                                _deobf_else_9 = true
                            end
                        else
                            if _pc == 743 then
                                r3, r4 = r37(r7, "sl")
                                r10 = "[C]"
                                r9 = r22
                                r11 = r3
                                r9 = r9(r10, r11)
                                if r9 then
                                    _pc = 736
                                else
                                    _pc = 729
                                end
                            elseif _pc == 751 then
                                r84 = r21
                                if true then
                                    _pc = 737
                                else
                                    _pc = 755
                                end
                            elseif _pc == 755 then
                                r3 = {}
                                r43(403433337, r3)
                                setmetatable(r3, r0)
                                r8 = 1
                                r111 = {}
                                r112 = {}
                                r4 = 0 - r8
                                r6 = 255
                                r3 = {}
                                r7 = r0
                                r3[1] = r4
                                r5 = r38
                                r3[2] = r5
                                r3[3] = r6
                                r3[4] = r7
                                r3[5] = r8
                                r32 = 20
                                r30 = 217
                                r21 = 215
                                r38 = r3
                                _pc = 1538
                            elseif _pc == 786 then
                                if r32 <= 55 then
                                    _pc = 866
                                else
                                    _pc = 962
                                end
                            elseif _pc == 791 then
                                if r32 <= 58 then
                                    _pc = 1313
                                else
                                    _pc = 658
                                end
                            elseif _pc == 795 then
                                if r32 <= 61 then
                                    _pc = 1273
                                else
                                    _pc = 1329
                                end
                            elseif _pc == 808 then
                                r32 = 158
                                _pc = 8513
                            elseif _pc == 812 then
                                r32 = r29
                                if r32 then
                                    _pc = 9478
                                else
                                    _pc = 814
                                end
                            elseif _pc == 814 then
                                r32 = 180
                                _pc = 8521
                            else
                                _deobf_else_9 = true
                            end
                        end
                    end
                end
            else
                if _pc <= 1333 then
                    if _pc <= 1197 then
                        if _pc <= 990 then
                            if _pc == 832 then
                                if r32 <= 133 then
                                    _pc = 835
                                else
                                    _pc = 7557
                                end
                            elseif _pc == 837 then
                                r63 = r3
                                if r32 <= 133 then
                                    _pc = 1325
                                else
                                    _pc = 7557
                                end
                            elseif _pc == 866 then
                                if r32 <= 54 then
                                    _pc = 928
                                else
                                    _pc = 888
                                end
                            elseif _pc == 928 then
                                r100(78000803, 4)
                                r102()
                                r32 = 96
                                r84 = 187477769
                                _pc = 4334
                            elseif _pc == 954 then
                                r99(bit32.band(1977161268 - 3969986062, 4294967295), r62)
                                r32 = 117
                                r84 = r42
                                _pc = 3292
                            elseif _pc == 962 then
                                if r32 <= 56 then
                                    _pc = 964
                                else
                                    _pc = 954
                                end
                            elseif _pc == 964 then
                                if r117 ~= 172 then
                                    _pc = 21
                                else
                                    _pc = 973
                                end
                            elseif _pc == 990 then
                                if r32 <= 65 then
                                    _pc = 1031
                                else
                                    _pc = 1099
                                end
                            else
                                _deobf_else_9 = true
                            end
                        else
                            if _pc == 995 then
                                if r32 <= 64 then
                                    _pc = 1134
                                else
                                    _pc = 990
                                end
                            elseif _pc == 1023 then
                                r32 = 170
                                r34 = 161
                                _pc = 7611
                            elseif _pc == 1031 then
                                if r103[not r34] then
                                    _pc = 1090
                                else
                                    _pc = 1023
                                end
                            elseif _pc == 1090 then
                                r32 = 3
                                _pc = 605
                            elseif _pc == 1099 then
                                r28(192181248, string.gsub, "gsub")
                                r28(192181248, string.sub, "sub")
                                r5 = string.rep
                                r28(192181248, r5, "rep")
                                r5 = string.unpack
                                r28(192181248, r5, "unpack")
                                r5 = string.pack
                                r4 = 192181248
                                r6 = "pack"
                                r28(r4, r5, r6)
                                r5 = table.concat
                                r28(192181248, r5, "concat")
                                r32 = 87
                                r34 = buffer.writei16
                                r79 = 1544531108
                                r62 = "insert"
                                _pc = 4447
                            elseif _pc == 1143 then
                                if r32 <= 52 then
                                    _pc = 1277
                                else
                                    _pc = 801
                                end
                            elseif _pc == 1145 then
                                if r32 <= 53 then
                                    _pc = 1269
                                else
                                    _pc = 786
                                end
                            elseif _pc == 1196 then
                                if r63 then
                                    _pc = 1197
                                else
                                    _pc = 1206
                                end
                            elseif _pc == 1197 then
                                r32 = 77
                                _pc = 3125
                            else
                                _deobf_else_9 = true
                            end
                        end
                    else
                        if _pc <= 1273 then
                            if _pc == 1201 then
                                r32 = 242
                                _pc = 6021
                            elseif _pc == 1206 then
                                r32 = r63
                                if r32 then
                                    _pc = 9478
                                else
                                    _pc = 1201
                                end
                            elseif _pc == 1216 then
                                if r32 <= 62 then
                                    _pc = 1208
                                else
                                    _pc = 1196
                                end
                            elseif _pc == 1220 then
                                r32 = 251
                                r21 = 190
                                r29 = r4
                                _pc = 5980
                            elseif _pc == 1230 then
                                r32 = 141
                                r21 = r4
                                _pc = 8055
                            elseif _pc == 1247 then
                                r30 = Enum
                                r4 = type(r30)
                                r5 = "userdata"
                                r3 = r22
                                r3 = r3(r4, r5)
                                r4 = r84
                                if r3 then
                                    _pc = 1220
                                else
                                    _pc = 1230
                                end
                            elseif _pc == 1269 then
                                if r32 <= 51 then
                                    _pc = 720
                                else
                                    _pc = 1143
                                end
                            elseif _pc == 1273 then
                                if r32 <= 59 then
                                    _pc = 791
                                else
                                    _pc = 1333
                                end
                            else
                                _deobf_else_9 = true
                            end
                        else
                            if _pc == 1277 then
                                if r29 then
                                    _pc = 808
                                else
                                    _pc = 812
                                end
                            elseif _pc == 1279 then
                                if r63 then
                                    _pc = 1285
                                else
                                    _pc = 1289
                                end
                            elseif _pc == 1285 then
                                r32 = 16
                                _pc = 616
                            elseif _pc == 1289 then
                                r32 = r63
                                if r32 then
                                    _pc = 9478
                                else
                                    _pc = 1291
                                end
                            elseif _pc == 1291 then
                                r32 = 105
                                _pc = 3218
                            elseif _pc == 1295 then
                                if r32 <= 57 then
                                    _pc = 1145
                                else
                                    _pc = 795
                                end
                            elseif _pc == 1313 then
                                r5 = r88.FromAxis
                                r28(192181248, r5, "FromAxis")
                                r109(r5, r0)
                                r3 = Enum.Axis
                                r21 = r5(r3.X)
                                r3 = r88.FromNormalId
                                r4 = Enum.NormalId
                                r29 = r3(r4.Front)
                                r31 = type(r21)
                                r3 = type
                                r80 = r3(r29)
                                r3 = r31 == "vector"
                                if r3 then
                                    _pc = 832
                                else
                                    _pc = 837
                                end
                            elseif _pc == 1329 then
                                if r32 <= 63 then
                                    _pc = 1216
                                else
                                    _pc = 995
                                end
                            elseif _pc == 1333 then
                                if r32 <= 60 then
                                    _pc = 1247
                                else
                                    _pc = 1279
                                end
                            else
                                _deobf_else_9 = true
                            end
                        end
                    end
                else
                    if _pc <= 1538 then
                        if _pc <= 1480 then
                            if _pc == 1341 then
                                if r32 <= 26 then
                                    _pc = 1370
                                else
                                    _pc = 1362
                                end
                            elseif _pc == 1370 then
                                r100(78000803, 4)
                                r102()
                                r32 = 97
                                r84 = 187477769
                                _pc = 3982
                            elseif _pc == 1389 then
                                r5 = r18.Parent
                                r3 = r22(r18.Parent, r5)
                                if r3 then
                                    _pc = 65
                                else
                                    _pc = 1715
                                end
                            elseif _pc == 1396 then
                                if r32 <= 28 then
                                    _pc = 395
                                else
                                    _pc = 1389
                                end
                            elseif _pc == 1407 then
                                if r32 <= 2 then
                                    _pc = 4975
                                else
                                    _pc = 605
                                end
                            elseif _pc == 1435 then
                                r32 = 148
                                _pc = 8945
                            elseif _pc == 1446 then
                                r32 = 217
                                r29 = 85
                                _pc = 7796
                            elseif _pc == 1480 then
                                if r32 <= 27 then
                                    _pc = 401
                                else
                                    _pc = 98
                                end
                            else
                                _deobf_else_9 = true
                            end
                        else
                            if _pc == 1482 then
                                r99(bit32.bxor(1544531108, 56545778), r31)
                                r32 = 2
                                _pc = 4975
                            elseif _pc == 1494 then
                                if r32 <= 11 then
                                    _pc = 1504
                                else
                                    _pc = 300
                                end
                            elseif _pc == 1496 then
                                if r32 <= 15 then
                                    _pc = 612
                                else
                                    _pc = 370
                                end
                            elseif _pc == 1498 then
                                if r32 <= 14 then
                                    _pc = 287
                                else
                                    _pc = 2258
                                end
                            elseif _pc == 1504 then
                                if r32 <= 9 then
                                    _pc = 570
                                else
                                    _pc = 140
                                end
                            elseif _pc == 1510 then
                                if r32 <= 66 then
                                    _pc = 351
                                else
                                    _pc = 3858
                                end
                            elseif _pc == 1512 then
                                if r32 <= 6 then
                                    _pc = 1409
                                else
                                    _pc = 1559
                                end
                            elseif _pc == 1528 then
                                r32 = 202
                                r21 = 211
                                _pc = 7445
                            elseif _pc == 1538 then
                                r4 = r38[5]
                                r3 = r38[1] + r4
                                r4 = r4 <= 0
                                r5 = r38[3]
                                r6 = not r4
                                r7 = r3 >= r5
                                r5 = r3 <= r5
                                if r4 then
                                    _pc = 508
                                else
                                    _pc = 511
                                end
                            else
                                _deobf_else_9 = true
                            end
                        end
                    else
                        if _pc <= 1615 then
                            if _pc == 1547 then
                                if r32 <= 49 then
                                    _pc = 1909
                                else
                                    _pc = 1295
                                end
                            elseif _pc == 1559 then
                                r32 = 50
                                _pc = 672
                            elseif _pc == 1580 then
                                r32 = 240
                                _pc = 6069
                            elseif _pc == 1583 then
                                r32 = 18
                                r21 = r3
                                _pc = 1615
                            elseif _pc == 1592 then
                                r32 = 126
                                _pc = 3651
                            elseif _pc == 1599 then
                                r32 = 260
                                _pc = 5320
                            elseif _pc == 1604 then
                                if r32 <= 18 then
                                    _pc = 1615
                                else
                                    _pc = 1608
                                end
                            elseif _pc == 1608 then
                                r99(1977161268 - 3068910572, r21)
                                r3 = 1977161268 + 195498134
                                r3 = r29.Y == 0
                                if r3 then
                                    _pc = 1580
                                else
                                    _pc = 1583
                                end
                            elseif _pc == 1615 then
                                if r21 then
                                    _pc = 1592
                                else
                                    _pc = 1628
                                end
                            else
                                _deobf_else_9 = true
                            end
                        else
                            if _pc == 1628 then
                                r32 = r21
                                if r32 then
                                    _pc = 9478
                                else
                                    _pc = 1599
                                end
                            elseif _pc == 1690 then
                                if r32 then
                                    _pc = 9478
                                else
                                    _pc = 1711
                                end
                            elseif _pc == 1711 then
                                r32 = 139
                                _pc = 7637
                            elseif _pc == 1715 then
                                r32 = 56
                                _pc = 964
                            elseif _pc == 1737 then
                                if r32 <= 46 then
                                    _pc = 1799
                                else
                                    _pc = 1859
                                end
                            elseif _pc == 1799 then
                                if r32 <= 45 then
                                    _pc = 1801
                                else
                                    _pc = 1807
                                end
                            elseif _pc == 1807 then
                                r3 = (r30 * r29 + r21) % 256
                                r4 = (r30 * r3 + r21) % 256
                                r5 = r30 * r4
                                r5 = (r5 + r21) % 256
                                r3 = r3 + r4 * 256
                                r6 = (r30 * r5 + r21) % 256
                                r3 = r3 + r5 * 65536 + r6 * 16777216
                                r111[r29] = r3
                                r112[r29] = r6
                                r32 = 20
                                _pc = 1538
                            elseif _pc == 1816 then
                                if r32 <= 48 then
                                    _pc = 1839
                                else
                                    _pc = 1820
                                end
                            elseif _pc == 1820 then
                                r32 = not r91
                                if r32 then
                                    _pc = 1824
                                else
                                    _pc = 1823
                                end
                            else
                                _deobf_else_9 = true
                            end
                        end
                    end
                end
            end
        else
            if _pc <= 3463 then
                if _pc <= 2784 then
                    if _pc <= 2222 then
                        if _pc <= 1879 then
                            if _pc == 1823 then
                                if r32 then
                                    _pc = 9478
                                else
                                    _pc = 1826
                                end
                            elseif _pc == 1824 then
                                r32 = 252
                                _pc = 5553
                            elseif _pc == 1826 then
                                r32 = 175
                                _pc = 8748
                            elseif _pc == 1859 then
                                if r32 <= 47 then
                                    _pc = 1745
                                else
                                    _pc = 1816
                                end
                            elseif _pc == 1863 then
                                if r32 <= 34 then
                                    _pc = 2226
                                else
                                    _pc = 1901
                                end
                            elseif _pc == 1865 then
                                if r32 <= 38 then
                                    _pc = 1875
                                else
                                    _pc = 1911
                                end
                            elseif _pc == 1875 then
                                if r32 <= 37 then
                                    _pc = 1893
                                else
                                    _pc = 1879
                                end
                            elseif _pc == 1879 then
                                r99(324981234, r27)
                                r32 = 11
                                r84 = r42
                                r27 = r42
                                _pc = 197
                            else
                                _deobf_else_9 = true
                            end
                        else
                            if _pc == 1901 then
                                if r32 <= 35 then
                                    _pc = 2092
                                else
                                    _pc = 2076
                                end
                            elseif _pc == 1903 then
                                if r32 <= 44 then
                                    _pc = 2102
                                else
                                    _pc = 1737
                                end
                            elseif _pc == 1909 then
                                if r32 <= 40 then
                                    _pc = 2228
                                else
                                    _pc = 1903
                                end
                            elseif _pc == 2092 then
                                r99(324981234, r19)
                                r32 = 49
                                r84 = r42
                                r19 = r42
                                _pc = 1820
                            elseif _pc == 2102 then
                                if r32 <= 42 then
                                    _pc = 2172
                                else
                                    _pc = 2175
                                end
                            elseif _pc == 2166 then
                                r32 = 8
                                _pc = 555
                            elseif _pc == 2175 then
                                if r32 <= 43 then
                                    _pc = 2112
                                else
                                    _pc = 2215
                                end
                            elseif _pc == 2215 then
                                r99(1977161268 - 3068910572, r31)
                                r3 = r21.Y == 0
                                if r3 then
                                    _pc = 2166
                                else
                                    _pc = 2222
                                end
                            elseif _pc == 2222 then
                                r32 = 90
                                r31 = r3
                                _pc = 4144
                            else
                                _deobf_else_9 = true
                            end
                        end
                    else
                        if _pc <= 2353 then
                            if _pc == 2228 then
                                if r32 <= 36 then
                                    _pc = 1863
                                else
                                    _pc = 1865
                                end
                            elseif _pc == 2239 then
                                if r32 <= 5 then
                                    _pc = 475
                                else
                                    _pc = 1512
                                end
                            elseif _pc == 2258 then
                                r99(324981234, r29)
                                r32 = 254
                                _pc = 6343
                            elseif _pc == 2262 then
                                r32 = 178
                                r21 = r3
                                _pc = 8707
                            elseif _pc == 2268 then
                                r99(324981234, r21)
                                r32 = 121
                                _pc = 4669
                            elseif _pc == 2280 then
                                if r32 <= 1 then
                                    _pc = 236
                                else
                                    _pc = 1407
                                end
                            elseif _pc == 2347 then
                                if r32 <= 120 then
                                    _pc = 3396
                                else
                                    _pc = 4618
                                end
                            elseif _pc == 2353 then
                                r99(324981234, r29)
                                r32 = 96
                                _pc = 4334
                            else
                                _deobf_else_9 = true
                            end
                        else
                            if _pc == 2359 then
                                if r32 <= 78 then
                                    _pc = 2704
                                else
                                    _pc = 2765
                                end
                            elseif _pc == 2365 then
                                if r32 <= 116 then
                                    _pc = 2608
                                else
                                    _pc = 4884
                                end
                            elseif _pc == 2411 then
                                r84 = 54026433
                                r102 = function(...)
                                    local l1_r2, l1_r4, l1_r5, l1_r6, l1_r7, l1_r8, l1_r9, l1_r10, l1_r14, l1_r16
                                    l1_r14 = 1
                                    while true do
                                        l1_r14 = 0
                                        while true do
                                            l1_r5 = o
                                            l1_r6 = s
                                            l1_r7 = p
                                            l1_r8 = Y
                                            l1_r9 = J
                                            l1_r4 = (function(...)
                                                local l2_r1, l2_r2, l2_r3, l2_r4, l2_r5, l2_r6, l2_r7, l2_r9, l2_r10, l2_r11, l2_r12, l2_r15, l2_r16, l2_r17, l2_r18, l2_r19, l2_r20, l2_r21, l2_r22, l2_r24, l2_r25, l2_r26, l2_r27, l2_r28, l2_r29, l2_r31, l2_r32, l2_r33, l2_r34, l2_r36, l2_r37, l2_r38, l2_r40, l2_r41, l2_r42, l2_r43
                                                local function _cfg_scc_1(_pc)
                                                    type _DEOBF_WARNING_7 = nil -- [DEOBF WARNING: irreducible CFG with 52 blocks]
                                                    while true do
                                                        local _deobf_else_7 = false
                                                        if _pc <= 373 then
                                                            if _pc <= 100 then
                                                                if _pc == 18 then
                                                                    l2_r4 = l2_r5
                                                                    if l2_r9 then
                                                                        _pc = 20
                                                                    else
                                                                        _pc = 47
                                                                    end
                                                                elseif _pc == 20 then
                                                                    l2_r36[2] = l2_r1
                                                                    if l2_r9 then
                                                                        return 2, 34
                                                                    else
                                                                        _pc = 26
                                                                    end
                                                                elseif _pc == 26 then
                                                                    l2_r15 = 14
                                                                    _pc = 458
                                                                elseif _pc == 45 then
                                                                    l2_r9 = l2_r2
                                                                    if l2_r5 then
                                                                        _pc = 50
                                                                    else
                                                                        _pc = 18
                                                                    end
                                                                elseif _pc == 47 then
                                                                    l2_r9 = l2_r4
                                                                    _pc = 20
                                                                elseif _pc == 50 then
                                                                    if l2_r9 then
                                                                        _pc = 20
                                                                    else
                                                                        _pc = 47
                                                                    end
                                                                elseif _pc == 51 then
                                                                    if l2_r5 then
                                                                        _pc = 50
                                                                    else
                                                                        _pc = 18
                                                                    end
                                                                elseif _pc == 69 then
                                                                    l2_r6 = l2_r28 + (l2_r3 + bit32.band(l2_r26, 255) + 1) % l2_r29
                                                                    l2_r4 = buffer.readi8
                                                                    l2_r1 = l2_r4(l2_r27, l2_r3)
                                                                    l2_r4 = buffer.readu8(l2_r27, l2_r6)
                                                                    l2_r2 = bit32.bxor(l2_r26, l2_r1) + bit32.lshift(bit32.band(l2_r4, 255), 3)
                                                                    l2_r15 = 9
                                                                    l2_r25 = bit32.band(bit32.bxor(l2_r2 + 491994571, l2_r3), 2147483647)
                                                                    l2_r7 = buffer.writeu32
                                                                    l2_r16 = bit32.bxor(l2_r1, l2_r4)
                                                                    l2_r26 = l2_r4
                                                                    _pc = 419
                                                                elseif _pc == 77 then
                                                                    l2_r15 = 0
                                                                    l2_r36 = l2_r36[5]
                                                                    _pc = 211
                                                                elseif _pc == 88 then
                                                                    if l2_r15 <= 1 then
                                                                        _pc = 266
                                                                    else
                                                                        _pc = 100
                                                                    end
                                                                elseif _pc == 90 then
                                                                    if l2_r15 <= 6 then
                                                                        _pc = 133
                                                                    else
                                                                        _pc = 162
                                                                    end
                                                                elseif _pc == 100 then
                                                                    if l2_r15 <= 2 then
                                                                        _pc = 106
                                                                    else
                                                                        _pc = 69
                                                                    end
                                                                else
                                                                    _deobf_else_7 = true
                                                                end
                                                            else
                                                                if _pc == 106 then
                                                                    l2_r2 = false
                                                                    l2_r27 = l2_r25[7]
                                                                    l2_r1 = buffer.len(l2_r27)
                                                                    l2_r1 = l2_r1 - 23
                                                                    l2_r4 = false
                                                                    l2_r29 = l2_r1 - 25
                                                                    l2_r1 = 516110512 % l2_r29
                                                                    l2_r15 = 18
                                                                    l2_r3 = 23 + l2_r1
                                                                    l2_r28 = 23
                                                                    _pc = 433
                                                                elseif _pc == 118 then
                                                                    if l2_r15 <= 5 then
                                                                        _pc = 325
                                                                    else
                                                                        _pc = 90
                                                                    end
                                                                elseif _pc == 126 then
                                                                    l2_r1 = bit32.band(bit32.bxor(l2_r19, 542410572), 2147483647)
                                                                    l2_r2 = l2_r1 + 3475289348
                                                                    l2_r4 = bit32.band(3885128322 * l2_r19, 4294967295)
                                                                    l2_r9 = bit32.bnot(l2_r19)
                                                                    l2_r10 = bit32.bor(542410572, l2_r19)
                                                                    l2_r9 = bit32.band(3885128322 * bit32.bxor(l2_r10, 3752556723), 4294967295)
                                                                    l2_r4 = l2_r4 + (bit32.band(3885128322 * bit32.bor(l2_r9, 3752556723), 4294967295) + l2_r9)
                                                                    l2_r22 = bit32.bor(2147483647, l2_r19)
                                                                    l2_r20 = l2_r2 + l2_r4
                                                                    l2_r21 = l2_r1 + bit32.band(3028041059 * l2_r19, 4294967295)
                                                                    l2_r2 = bit32.band(l2_r10, l2_r22)
                                                                    l2_r15 = 6
                                                                    l2_r24 = bit32.band(1266926237 * l2_r2, 4294967295)
                                                                    l2_r38 = 3028041059
                                                                    _pc = 133
                                                                elseif _pc == 133 then
                                                                    l2_r21 = bit32.bxor(bit32.band(2147483647, l2_r19), 3752556723)
                                                                    l2_r1 = bit32.band(4232242677 * (l2_r20 - (l2_r21 + (l2_r24 + (bit32.band(l2_r38 * l2_r22, 4294967295) + bit32.band(1266926237 * bit32.bor(l2_r19, 1605073075), 4294967295))))), 4294967295)
                                                                    l2_r2 = bit32.band(3520674423 * bit32.band(3752556723 * l2_r21, 4294967295), 4294967295) + 1548585746
                                                                    l2_r4 = bit32.band(2746381549 * l2_r21, 4294967295)
                                                                    l2_r22 = l2_r2 + 3294780792
                                                                    l2_r24 = bit32.band(3520674423 * bit32.band(4294967295 * l2_r21, 4294967295), 4294967295) + l2_r4
                                                                    l2_r15 = 10
                                                                    l2_r20 = 13490503850
                                                                    l2_r19 = l2_r1
                                                                    if l2_r15 <= 8 then
                                                                        _pc = 156
                                                                    else
                                                                        _pc = 563
                                                                    end
                                                                elseif _pc == 156 then
                                                                    if l2_r15 <= 3 then
                                                                        _pc = 88
                                                                    else
                                                                        _pc = 118
                                                                    end
                                                                elseif _pc == 162 then
                                                                    if l2_r15 <= 7 then
                                                                        return 2, 183
                                                                    else
                                                                        _pc = 126
                                                                    end
                                                                elseif _pc == 211 then
                                                                    l2_r2 = l2_r36[5]
                                                                    l2_r2 = l2_r2 <= 0
                                                                    l2_r1 = l2_r36[2] + l2_r2
                                                                    l2_r4 = l2_r36[1]
                                                                    l2_r5 = not l2_r2
                                                                    l2_r9 = l2_r1 >= l2_r4
                                                                    l2_r4 = l2_r1 <= l2_r4
                                                                    if l2_r2 then
                                                                        _pc = 51
                                                                    else
                                                                        _pc = 45
                                                                    end
                                                                elseif _pc == 244 then
                                                                    if l2_r15 <= 3 then
                                                                        _pc = 88
                                                                    else
                                                                        _pc = 118
                                                                    end
                                                                elseif _pc == 266 then
                                                                    if l2_r15 <= 0 then
                                                                        _pc = 211
                                                                    else
                                                                        _pc = 327
                                                                    end
                                                                elseif _pc == 268 then
                                                                    l2_r1 = bit32.bor(l2_r22, l2_r24)
                                                                    l2_r2 = l2_r19 + bit32.band(l2_r21 * bit32.band(l2_r17 * l2_r1, 4294967295), 4294967295)
                                                                    l2_r4 = bit32.band(2550564047 * l2_r17, 4294967295)
                                                                    l2_r9 = bit32.band(2147483647 * l2_r1, 4294967295)
                                                                    l2_r2 = l2_r2 + (l2_r4 + bit32.band(1344101083 * l2_r9, 4294967295))
                                                                    l2_r4 = l2_r20 + bit32.band(2950866213 * bit32.band(l2_r20 * l2_r1, 4294967295), 4294967295)
                                                                    l2_r9 = bit32.bnot(l2_r17)
                                                                    l2_r1 = bit32.band(2550564047 * l2_r9, 4294967295) + bit32.band(2950866213 * bit32.band(bit32.bor(l2_r17, 2147483647) * l2_r1, 4294967295), 4294967295)
                                                                    l2_r1 = l2_r18 + (l2_r2 + (l2_r4 + l2_r1))
                                                                    l2_r3 = bit32.band(l2_r1, 4294967295)
                                                                    l2_r15 = 15
                                                                    l2_r26 = l2_r3
                                                                    if l2_r15 <= 8 then
                                                                        _pc = 244
                                                                    else
                                                                        _pc = 563
                                                                    end
                                                                elseif _pc == 325 then
                                                                    if l2_r15 <= 4 then
                                                                        return 2, 265
                                                                    else
                                                                        _pc = 77
                                                                    end
                                                                elseif _pc == 327 then
                                                                    l2_r17 = bit32.band(l2_r29, 4294967295)
                                                                    l2_r18 = bit32.band(l2_r26, 4294967295)
                                                                    l2_r4 = bit32.bnot(bit32.band(l2_r17, l2_r18))
                                                                    l2_r1 = l2_r17 + l2_r18
                                                                    l2_r2 = bit32.band(2937385196 * bit32.band(l2_r18 * l2_r4, 4294967295), 4294967295) + 2175994641
                                                                    l2_r5 = bit32.lshift(bit32.band(l2_r18, l2_r17), 1)
                                                                    l2_r1 = l2_r1 + l2_r2
                                                                    l2_r2 = bit32.band(2175994640 * l2_r5, 4294967295)
                                                                    l2_r10 = bit32.bnot(l2_r18)
                                                                    l2_r9 = bit32.band(2937385196 * bit32.band(l2_r10 * l2_r4, 4294967295), 4294967295)
                                                                    l2_r4 = bit32.band(2175994639 * bit32.bnot(l2_r5), 4294967295) + bit32.band(2937385198 * l2_r4, 4294967295)
                                                                    l2_r19 = l2_r1 + (l2_r2 + l2_r9 + l2_r4)
                                                                    l2_r15 = 8
                                                                    _pc = 126
                                                                elseif _pc == 373 then
                                                                    if l2_r15 <= 9 then
                                                                        _pc = 419
                                                                    else
                                                                        _pc = 571
                                                                    end
                                                                else
                                                                    _deobf_else_7 = true
                                                                end
                                                            end
                                                        else
                                                            if _pc <= 462 then
                                                                if _pc == 375 then
                                                                    if l2_r15 <= 17 then
                                                                        _pc = 694
                                                                    else
                                                                        _pc = 433
                                                                    end
                                                                elseif _pc == 381 then
                                                                    l2_r9 = l2_r4
                                                                    _pc = 553
                                                                elseif _pc == 384 then
                                                                    if l2_r5 then
                                                                        _pc = 409
                                                                    else
                                                                        _pc = 546
                                                                    end
                                                                elseif _pc == 399 then
                                                                    l2_r2 = l2_r36[1]
                                                                    l2_r2 = l2_r2 <= 0
                                                                    l2_r4 = l2_r36[3]
                                                                    l2_r1 = l2_r36[2] + l2_r2
                                                                    l2_r5 = not l2_r2
                                                                    l2_r9 = l2_r1 >= l2_r4
                                                                    l2_r4 = l2_r1 <= l2_r4
                                                                    if l2_r2 then
                                                                        _pc = 384
                                                                    else
                                                                        _pc = 548
                                                                    end
                                                                elseif _pc == 407 then
                                                                    if l2_r15 <= 14 then
                                                                        _pc = 458
                                                                    else
                                                                        _pc = 399
                                                                    end
                                                                elseif _pc == 409 then
                                                                    if l2_r9 then
                                                                        _pc = 553
                                                                    else
                                                                        _pc = 381
                                                                    end
                                                                elseif _pc == 412 then
                                                                    if l2_r15 <= 3 then
                                                                        _pc = 88
                                                                    else
                                                                        _pc = 118
                                                                    end
                                                                elseif _pc == 419 then
                                                                    l2_r4 = bit32.bor(bit32.band(bit32.bxor(l2_r16, l2_r25), 2147483647), 908510720)
                                                                    l2_r7(l2_r27, l2_r3, l2_r4)
                                                                    l2_r9 = buffer.writeu16
                                                                    l2_r9(l2_r27, l2_r6, bit32.bor(bit32.band(bit32.bxor(bit32.bxor(l2_r26, bit32.rshift(l2_r25, 8)), l2_r3), 2147483647), 986164224))
                                                                    l2_r1 = (l2_r3 + bit32.band(l2_r25, 63) + 1) % l2_r29
                                                                    l2_r3 = l2_r28 + l2_r1
                                                                    l2_r15 = 18
                                                                    l2_r6 = l2_r3
                                                                    l2_r26 = l2_r25
                                                                    if l2_r15 <= 8 then
                                                                        _pc = 508
                                                                    else
                                                                        _pc = 563
                                                                    end
                                                                elseif _pc == 429 then
                                                                    if l2_r15 <= 16 then
                                                                        _pc = 268
                                                                    else
                                                                        _pc = 375
                                                                    end
                                                                elseif _pc == 431 then
                                                                    if l2_r15 <= 15 then
                                                                        _pc = 407
                                                                    else
                                                                        _pc = 429
                                                                    end
                                                                elseif _pc == 433 then
                                                                    l2_r15 = 3
                                                                    _pc = 69
                                                                elseif _pc == 458 then
                                                                    l2_r15 = 2
                                                                    l2_r36 = l2_r36[4]
                                                                    _pc = 106
                                                                elseif _pc == 462 then
                                                                    if l2_r15 <= 11 then
                                                                        return 2, 451
                                                                    else
                                                                        _pc = 690
                                                                    end
                                                                else
                                                                    _deobf_else_7 = true
                                                                end
                                                            else
                                                                if _pc == 508 then
                                                                    if l2_r15 <= 3 then
                                                                        _pc = 88
                                                                    else
                                                                        _pc = 118
                                                                    end
                                                                elseif _pc == 532 then
                                                                    if l2_r15 <= 10 then
                                                                        _pc = 373
                                                                    else
                                                                        _pc = 462
                                                                    end
                                                                elseif _pc == 538 then
                                                                    l2_r15 = 1
                                                                    l2_r29 = l2_r1
                                                                    _pc = 327
                                                                elseif _pc == 546 then
                                                                    l2_r4 = l2_r5
                                                                    if l2_r9 then
                                                                        _pc = 553
                                                                    else
                                                                        _pc = 381
                                                                    end
                                                                elseif _pc == 548 then
                                                                    l2_r9 = l2_r2
                                                                    if l2_r5 then
                                                                        _pc = 409
                                                                    else
                                                                        _pc = 546
                                                                    end
                                                                elseif _pc == 550 then
                                                                    l2_r15 = 5
                                                                    _pc = 77
                                                                elseif _pc == 553 then
                                                                    l2_r36[2] = l2_r1
                                                                    if l2_r9 then
                                                                        _pc = 538
                                                                    else
                                                                        _pc = 550
                                                                    end
                                                                elseif _pc == 563 then
                                                                    if l2_r15 <= 13 then
                                                                        _pc = 532
                                                                    else
                                                                        _pc = 431
                                                                    end
                                                                elseif _pc == 571 then
                                                                    l2_r21 = bit32.band(l2_r19 + (l2_r20 + (l2_r22 + (l2_r24 + (bit32.band(3520674423 * bit32.band(542410572 * l2_r21, 4294967295), 4294967295) + 3140966091)))), 4294967295)
                                                                    l2_r1 = l2_r28[l2_r29]
                                                                    l2_r28[l2_r29] = bit32.bxor(l2_r1, l2_r21)
                                                                    l2_r1 = l2_r18 + 491994571
                                                                    l2_r18 = bit32.band(l2_r17 * 287448913, 4294967295)
                                                                    l2_r24 = bit32.bnot(l2_r1)
                                                                    l2_r22 = bit32.bor(l2_r1, l2_r21)
                                                                    l2_r38 = bit32.bxor(bit32.band(542410572, l2_r1), l2_r24)
                                                                    l2_r4 = bit32.band(l2_r22 * l2_r38, 4294967295)
                                                                    l2_r19 = l2_r1 + l2_r18
                                                                    l2_r40 = bit32.band(2675112186 * l2_r4, 4294967295)
                                                                    l2_r15 = 17
                                                                    l2_r20 = 882474684
                                                                    l2_r41 = 2
                                                                    l2_r17 = l2_r1
                                                                    if l2_r15 <= 8 then
                                                                        _pc = 412
                                                                    else
                                                                        _pc = 563
                                                                    end
                                                                elseif _pc == 606 then
                                                                    l2_r1 = bit32.bnot(l2_r20)
                                                                    l2_r2 = l2_r18 + bit32.band(l2_r19 * l2_r1, 4294967295)
                                                                    l2_r4 = bit32.band(2010599405 * l2_r17, 4294967295)
                                                                    l2_r5 = bit32.band(2284367891 * bit32.band(l2_r17, 2147483648), 4294967295)
                                                                    l2_r9 = bit32.bxor(l2_r17, l2_r20)
                                                                    l2_r2 = l2_r2 + (l2_r4 + l2_r5)
                                                                    l2_r1 = 426062611 + bit32.band(426062611 * l2_r1, 4294967295)
                                                                    l2_r4 = bit32.band(426062612 * l2_r17, 4294967295) + bit32.band(3868904684 * l2_r9, 4294967295)
                                                                    l2_r1 = l2_r2 - (l2_r1 + l2_r4)
                                                                    l2_r15 = 16
                                                                    l2_r18 = bit32.band(709035369 * l2_r1, 4294967295)
                                                                    l2_r24 = bit32.bxor(l2_r17, 2147483647)
                                                                    l2_r19 = 2550564047
                                                                    l2_r21 = 1344101083
                                                                    l2_r22 = 2147483648
                                                                    _pc = 268
                                                                elseif _pc == 641 then
                                                                    if l2_r15 <= 3 then
                                                                        _pc = 88
                                                                    else
                                                                        _pc = 118
                                                                    end
                                                                elseif _pc == 678 then
                                                                    l2_r1 = true
                                                                    l2_r9 = {}
                                                                    l2_r9[1] = l2_r26
                                                                    l2_r9[2] = l2_r27
                                                                    l2_r9[3] = l2_r28
                                                                    l2_r9[4] = l2_r29
                                                                    l2_r4 = false
                                                                    l2_r37 = 1
                                                                    l2_r34 = 1 - l2_r37
                                                                    l2_r33 = 4
                                                                    l2_r32 = {}
                                                                    l2_r32[1] = l2_r33
                                                                    l2_r32[2] = l2_r34
                                                                    l2_r32[3] = l2_r42
                                                                    l2_r32[4] = l2_r36
                                                                    l2_r32[5] = l2_r37
                                                                    l2_r15 = 0
                                                                    l2_r26 = 173910977
                                                                    l2_r36 = l2_r32
                                                                    l2_r27 = l2_r9
                                                                    if l2_r15 <= 8 then
                                                                        _pc = 641
                                                                    else
                                                                        _pc = 563
                                                                    end
                                                                elseif _pc == 690 then
                                                                    if l2_r15 <= 12 then
                                                                        _pc = 678
                                                                    else
                                                                        _pc = 606
                                                                    end
                                                                else
                                                                    _deobf_else_7 = true
                                                                end
                                                            end
                                                        end
                                                        if _deobf_else_7 then
                                                            l2_r1 = l2_r19 + (l2_r20 + (l2_r40 + l2_r41))
                                                            l2_r2 = bit32.band(l2_r21, 542410572)
                                                            l2_r5 = bit32.bor(bit32.bnot(l2_r18), l2_r24)
                                                            l2_r2 = l2_r2 + bit32.band(1961215287 * l2_r5, 4294967295)
                                                            l2_r4 = bit32.band(2675112186 * bit32.band(bit32.bnot(l2_r22) * l2_r38, 4294967295), 4294967295)
                                                            l2_r5 = bit32.band(713896901 * l2_r38, 4294967295)
                                                            l2_r10 = bit32.bor(542410572, l2_r17)
                                                            l2_r11 = bit32.band(l2_r18, l2_r17)
                                                            l2_r9 = bit32.band(2333752011 * bit32.bxor(l2_r10, l2_r11), 4294967295)
                                                            l2_r4 = l2_r4 + (l2_r5 + l2_r9)
                                                            l2_r17 = l2_r1 + (l2_r2 + l2_r4)
                                                            l2_r20 = bit32.band(l2_r17, 2147483647)
                                                            l2_r15 = 13
                                                            l2_r18 = 2010599404
                                                            l2_r19 = 2010599404
                                                            _pc = 606
                                                        end
                                                    end
                                                end
                                                l2_r25, l2_r26, l2_r27, l2_r28, l2_r29 = ...
                                                l2_r15 = 12
                                                l2_r6 = l2_r37
                                                l2_r7 = l2_r24
                                                l2_r16 = l2_r41
                                                l2_r17 = l2_r22
                                                l2_r18 = l2_r22
                                                l2_r19 = l2_r41
                                                l2_r20 = l2_r24
                                                l2_r21 = l2_r40
                                                l2_r22 = l2_r5
                                                l2_r24 = l2_r34
                                                l2_r38 = l2_r12
                                                l2_r40 = l2_r31
                                                l2_r41 = l2_r43
                                                if l2_r15 <= 8 then
                                                    if l2_r15 <= 3 then
                                                        _cfg_scc_1(88)
                                                        l2_r15 = 7
                                                        l2_r28 = l2_r1
                                                        l2_r1 = bit32.band(l2_r28 // 8, 16383)
                                                        l2_r9 = 189
                                                    else
                                                        _cfg_scc_1(118)
                                                        l2_r15 = 7
                                                        l2_r28 = l2_r1
                                                        l2_r1 = bit32.band(l2_r28 // 8, 16383)
                                                        l2_r9 = 189
                                                    end
                                                else
                                                    _cfg_scc_1(563)
                                                    l2_r15 = 7
                                                    l2_r28 = l2_r1
                                                    l2_r1 = bit32.band(l2_r28 // 8, 16383)
                                                    l2_r9 = 189
                                                end
                                            end)(l1_r5, l1_r6, l1_r7, l1_r8, l1_r9)
                                            l1_r2 = l1_r4
                                            l1_r4 = l1_r2 + 312585038
                                            l1_r14 = l1_r4 == 220430910
                                            if l1_r14 then
                                                l1_r14 = 2
                                                l1_r14 = 4
                                                l1_r10 = nil
                                                l1_r16 = nil
                                                l1_r16 = 109240957
                                                l1_r10 = 495906
                                                while true do
                                                    l1_r16 = l1_r16 + l1_r10
                                                end
                                            else
                                                if not l1_r14 then
                                                    l1_r14 = 4
                                                    l1_r10 = nil
                                                    l1_r16 = nil
                                                    l1_r16 = 109240957
                                                    l1_r10 = 495906
                                                    while true do
                                                        l1_r16 = l1_r16 + l1_r10
                                                    end
                                                end
                                                if l1_r14 <= 1 then
                                                    if l1_r14 <= 0 then
                                                        continue
                                                    else
                                                        type _DEOBF_WARNING_1 = nil -- [DEOBF WARNING: irreducible CFG with 10 blocks at pc=110]
                                                        local _pc = 110
                                                        while true do
                                                            if _pc == 110 then
                                                                l1_r14 = 0
                                                                _pc = 59
                                                            elseif _pc == 59 then
                                                                l1_r5 = o
                                                                l1_r6 = s
                                                                l1_r7 = p
                                                                l1_r8 = Y
                                                                l1_r9 = J
                                                                l1_r4 = (function(...)
                                                                    local l2_r1, l2_r2, l2_r3, l2_r4, l2_r5, l2_r6, l2_r7, l2_r9, l2_r10, l2_r11, l2_r12, l2_r15, l2_r16, l2_r17, l2_r18, l2_r19, l2_r20, l2_r21, l2_r22, l2_r24, l2_r25, l2_r26, l2_r27, l2_r28, l2_r29, l2_r31, l2_r32, l2_r33, l2_r34, l2_r36, l2_r37, l2_r38, l2_r40, l2_r41, l2_r42, l2_r43
                                                                    local function _cfg_scc_1(_pc)
                                                                        type _DEOBF_WARNING_7 = nil -- [DEOBF WARNING: irreducible CFG with 52 blocks]
                                                                        while true do
                                                                            local _deobf_else_6 = false
                                                                            if _pc <= 373 then
                                                                                if _pc <= 100 then
                                                                                    if _pc == 18 then
                                                                                        l2_r4 = l2_r5
                                                                                        if l2_r9 then
                                                                                            _pc = 20
                                                                                        else
                                                                                            _pc = 47
                                                                                        end
                                                                                    elseif _pc == 20 then
                                                                                        l2_r36[2] = l2_r1
                                                                                        if l2_r9 then
                                                                                            return 2, 34
                                                                                        else
                                                                                            _pc = 26
                                                                                        end
                                                                                    elseif _pc == 26 then
                                                                                        l2_r15 = 14
                                                                                        _pc = 458
                                                                                    elseif _pc == 45 then
                                                                                        l2_r9 = l2_r2
                                                                                        if l2_r5 then
                                                                                            _pc = 50
                                                                                        else
                                                                                            _pc = 18
                                                                                        end
                                                                                    elseif _pc == 47 then
                                                                                        l2_r9 = l2_r4
                                                                                        _pc = 20
                                                                                    elseif _pc == 50 then
                                                                                        if l2_r9 then
                                                                                            _pc = 20
                                                                                        else
                                                                                            _pc = 47
                                                                                        end
                                                                                    elseif _pc == 51 then
                                                                                        if l2_r5 then
                                                                                            _pc = 50
                                                                                        else
                                                                                            _pc = 18
                                                                                        end
                                                                                    elseif _pc == 69 then
                                                                                        l2_r6 = l2_r28 + (l2_r3 + bit32.band(l2_r26, 255) + 1) % l2_r29
                                                                                        l2_r4 = buffer.readi8
                                                                                        l2_r1 = l2_r4(l2_r27, l2_r3)
                                                                                        l2_r4 = buffer.readu8(l2_r27, l2_r6)
                                                                                        l2_r2 = bit32.bxor(l2_r26, l2_r1) + bit32.lshift(bit32.band(l2_r4, 255), 3)
                                                                                        l2_r15 = 9
                                                                                        l2_r25 = bit32.band(bit32.bxor(l2_r2 + 491994571, l2_r3), 2147483647)
                                                                                        l2_r7 = buffer.writeu32
                                                                                        l2_r16 = bit32.bxor(l2_r1, l2_r4)
                                                                                        l2_r26 = l2_r4
                                                                                        _pc = 419
                                                                                    elseif _pc == 77 then
                                                                                        l2_r15 = 0
                                                                                        l2_r36 = l2_r36[5]
                                                                                        _pc = 211
                                                                                    elseif _pc == 88 then
                                                                                        if l2_r15 <= 1 then
                                                                                            _pc = 266
                                                                                        else
                                                                                            _pc = 100
                                                                                        end
                                                                                    elseif _pc == 90 then
                                                                                        if l2_r15 <= 6 then
                                                                                            _pc = 133
                                                                                        else
                                                                                            _pc = 162
                                                                                        end
                                                                                    elseif _pc == 100 then
                                                                                        if l2_r15 <= 2 then
                                                                                            _pc = 106
                                                                                        else
                                                                                            _pc = 69
                                                                                        end
                                                                                    else
                                                                                        _deobf_else_6 = true
                                                                                    end
                                                                                else
                                                                                    if _pc == 106 then
                                                                                        l2_r2 = false
                                                                                        l2_r27 = l2_r25[7]
                                                                                        l2_r1 = buffer.len(l2_r27)
                                                                                        l2_r1 = l2_r1 - 23
                                                                                        l2_r4 = false
                                                                                        l2_r29 = l2_r1 - 25
                                                                                        l2_r1 = 516110512 % l2_r29
                                                                                        l2_r15 = 18
                                                                                        l2_r3 = 23 + l2_r1
                                                                                        l2_r28 = 23
                                                                                        _pc = 433
                                                                                    elseif _pc == 118 then
                                                                                        if l2_r15 <= 5 then
                                                                                            _pc = 325
                                                                                        else
                                                                                            _pc = 90
                                                                                        end
                                                                                    elseif _pc == 126 then
                                                                                        l2_r1 = bit32.band(bit32.bxor(l2_r19, 542410572), 2147483647)
                                                                                        l2_r2 = l2_r1 + 3475289348
                                                                                        l2_r4 = bit32.band(3885128322 * l2_r19, 4294967295)
                                                                                        l2_r9 = bit32.bnot(l2_r19)
                                                                                        l2_r10 = bit32.bor(542410572, l2_r19)
                                                                                        l2_r9 = bit32.band(3885128322 * bit32.bxor(l2_r10, 3752556723), 4294967295)
                                                                                        l2_r4 = l2_r4 + (bit32.band(3885128322 * bit32.bor(l2_r9, 3752556723), 4294967295) + l2_r9)
                                                                                        l2_r22 = bit32.bor(2147483647, l2_r19)
                                                                                        l2_r20 = l2_r2 + l2_r4
                                                                                        l2_r21 = l2_r1 + bit32.band(3028041059 * l2_r19, 4294967295)
                                                                                        l2_r2 = bit32.band(l2_r10, l2_r22)
                                                                                        l2_r15 = 6
                                                                                        l2_r24 = bit32.band(1266926237 * l2_r2, 4294967295)
                                                                                        l2_r38 = 3028041059
                                                                                        _pc = 133
                                                                                    elseif _pc == 133 then
                                                                                        l2_r21 = bit32.bxor(bit32.band(2147483647, l2_r19), 3752556723)
                                                                                        l2_r1 = bit32.band(4232242677 * (l2_r20 - (l2_r21 + (l2_r24 + (bit32.band(l2_r38 * l2_r22, 4294967295) + bit32.band(1266926237 * bit32.bor(l2_r19, 1605073075), 4294967295))))), 4294967295)
                                                                                        l2_r2 = bit32.band(3520674423 * bit32.band(3752556723 * l2_r21, 4294967295), 4294967295) + 1548585746
                                                                                        l2_r4 = bit32.band(2746381549 * l2_r21, 4294967295)
                                                                                        l2_r22 = l2_r2 + 3294780792
                                                                                        l2_r24 = bit32.band(3520674423 * bit32.band(4294967295 * l2_r21, 4294967295), 4294967295) + l2_r4
                                                                                        l2_r15 = 10
                                                                                        l2_r20 = 13490503850
                                                                                        l2_r19 = l2_r1
                                                                                        if l2_r15 <= 8 then
                                                                                            _pc = 156
                                                                                        else
                                                                                            _pc = 563
                                                                                        end
                                                                                    elseif _pc == 156 then
                                                                                        if l2_r15 <= 3 then
                                                                                            _pc = 88
                                                                                        else
                                                                                            _pc = 118
                                                                                        end
                                                                                    elseif _pc == 162 then
                                                                                        if l2_r15 <= 7 then
                                                                                            return 2, 183
                                                                                        else
                                                                                            _pc = 126
                                                                                        end
                                                                                    elseif _pc == 211 then
                                                                                        l2_r2 = l2_r36[5]
                                                                                        l2_r2 = l2_r2 <= 0
                                                                                        l2_r1 = l2_r36[2] + l2_r2
                                                                                        l2_r4 = l2_r36[1]
                                                                                        l2_r5 = not l2_r2
                                                                                        l2_r9 = l2_r1 >= l2_r4
                                                                                        l2_r4 = l2_r1 <= l2_r4
                                                                                        if l2_r2 then
                                                                                            _pc = 51
                                                                                        else
                                                                                            _pc = 45
                                                                                        end
                                                                                    elseif _pc == 244 then
                                                                                        if l2_r15 <= 3 then
                                                                                            _pc = 88
                                                                                        else
                                                                                            _pc = 118
                                                                                        end
                                                                                    elseif _pc == 266 then
                                                                                        if l2_r15 <= 0 then
                                                                                            _pc = 211
                                                                                        else
                                                                                            _pc = 327
                                                                                        end
                                                                                    elseif _pc == 268 then
                                                                                        l2_r1 = bit32.bor(l2_r22, l2_r24)
                                                                                        l2_r2 = l2_r19 + bit32.band(l2_r21 * bit32.band(l2_r17 * l2_r1, 4294967295), 4294967295)
                                                                                        l2_r4 = bit32.band(2550564047 * l2_r17, 4294967295)
                                                                                        l2_r9 = bit32.band(2147483647 * l2_r1, 4294967295)
                                                                                        l2_r2 = l2_r2 + (l2_r4 + bit32.band(1344101083 * l2_r9, 4294967295))
                                                                                        l2_r4 = l2_r20 + bit32.band(2950866213 * bit32.band(l2_r20 * l2_r1, 4294967295), 4294967295)
                                                                                        l2_r9 = bit32.bnot(l2_r17)
                                                                                        l2_r1 = bit32.band(2550564047 * l2_r9, 4294967295) + bit32.band(2950866213 * bit32.band(bit32.bor(l2_r17, 2147483647) * l2_r1, 4294967295), 4294967295)
                                                                                        l2_r1 = l2_r18 + (l2_r2 + (l2_r4 + l2_r1))
                                                                                        l2_r3 = bit32.band(l2_r1, 4294967295)
                                                                                        l2_r15 = 15
                                                                                        l2_r26 = l2_r3
                                                                                        if l2_r15 <= 8 then
                                                                                            _pc = 244
                                                                                        else
                                                                                            _pc = 563
                                                                                        end
                                                                                    elseif _pc == 325 then
                                                                                        if l2_r15 <= 4 then
                                                                                            return 2, 265
                                                                                        else
                                                                                            _pc = 77
                                                                                        end
                                                                                    elseif _pc == 327 then
                                                                                        l2_r17 = bit32.band(l2_r29, 4294967295)
                                                                                        l2_r18 = bit32.band(l2_r26, 4294967295)
                                                                                        l2_r4 = bit32.bnot(bit32.band(l2_r17, l2_r18))
                                                                                        l2_r1 = l2_r17 + l2_r18
                                                                                        l2_r2 = bit32.band(2937385196 * bit32.band(l2_r18 * l2_r4, 4294967295), 4294967295) + 2175994641
                                                                                        l2_r5 = bit32.lshift(bit32.band(l2_r18, l2_r17), 1)
                                                                                        l2_r1 = l2_r1 + l2_r2
                                                                                        l2_r2 = bit32.band(2175994640 * l2_r5, 4294967295)
                                                                                        l2_r10 = bit32.bnot(l2_r18)
                                                                                        l2_r9 = bit32.band(2937385196 * bit32.band(l2_r10 * l2_r4, 4294967295), 4294967295)
                                                                                        l2_r4 = bit32.band(2175994639 * bit32.bnot(l2_r5), 4294967295) + bit32.band(2937385198 * l2_r4, 4294967295)
                                                                                        l2_r19 = l2_r1 + (l2_r2 + l2_r9 + l2_r4)
                                                                                        l2_r15 = 8
                                                                                        _pc = 126
                                                                                    elseif _pc == 373 then
                                                                                        if l2_r15 <= 9 then
                                                                                            _pc = 419
                                                                                        else
                                                                                            _pc = 571
                                                                                        end
                                                                                    else
                                                                                        _deobf_else_6 = true
                                                                                    end
                                                                                end
                                                                            else
                                                                                if _pc <= 462 then
                                                                                    if _pc == 375 then
                                                                                        if l2_r15 <= 17 then
                                                                                            _pc = 694
                                                                                        else
                                                                                            _pc = 433
                                                                                        end
                                                                                    elseif _pc == 381 then
                                                                                        l2_r9 = l2_r4
                                                                                        _pc = 553
                                                                                    elseif _pc == 384 then
                                                                                        if l2_r5 then
                                                                                            _pc = 409
                                                                                        else
                                                                                            _pc = 546
                                                                                        end
                                                                                    elseif _pc == 399 then
                                                                                        l2_r2 = l2_r36[1]
                                                                                        l2_r2 = l2_r2 <= 0
                                                                                        l2_r4 = l2_r36[3]
                                                                                        l2_r1 = l2_r36[2] + l2_r2
                                                                                        l2_r5 = not l2_r2
                                                                                        l2_r9 = l2_r1 >= l2_r4
                                                                                        l2_r4 = l2_r1 <= l2_r4
                                                                                        if l2_r2 then
                                                                                            _pc = 384
                                                                                        else
                                                                                            _pc = 548
                                                                                        end
                                                                                    elseif _pc == 407 then
                                                                                        if l2_r15 <= 14 then
                                                                                            _pc = 458
                                                                                        else
                                                                                            _pc = 399
                                                                                        end
                                                                                    elseif _pc == 409 then
                                                                                        if l2_r9 then
                                                                                            _pc = 553
                                                                                        else
                                                                                            _pc = 381
                                                                                        end
                                                                                    elseif _pc == 412 then
                                                                                        if l2_r15 <= 3 then
                                                                                            _pc = 88
                                                                                        else
                                                                                            _pc = 118
                                                                                        end
                                                                                    elseif _pc == 419 then
                                                                                        l2_r4 = bit32.bor(bit32.band(bit32.bxor(l2_r16, l2_r25), 2147483647), 908510720)
                                                                                        l2_r7(l2_r27, l2_r3, l2_r4)
                                                                                        l2_r9 = buffer.writeu16
                                                                                        l2_r9(l2_r27, l2_r6, bit32.bor(bit32.band(bit32.bxor(bit32.bxor(l2_r26, bit32.rshift(l2_r25, 8)), l2_r3), 2147483647), 986164224))
                                                                                        l2_r1 = (l2_r3 + bit32.band(l2_r25, 63) + 1) % l2_r29
                                                                                        l2_r3 = l2_r28 + l2_r1
                                                                                        l2_r15 = 18
                                                                                        l2_r6 = l2_r3
                                                                                        l2_r26 = l2_r25
                                                                                        if l2_r15 <= 8 then
                                                                                            _pc = 508
                                                                                        else
                                                                                            _pc = 563
                                                                                        end
                                                                                    elseif _pc == 429 then
                                                                                        if l2_r15 <= 16 then
                                                                                            _pc = 268
                                                                                        else
                                                                                            _pc = 375
                                                                                        end
                                                                                    elseif _pc == 431 then
                                                                                        if l2_r15 <= 15 then
                                                                                            _pc = 407
                                                                                        else
                                                                                            _pc = 429
                                                                                        end
                                                                                    elseif _pc == 433 then
                                                                                        l2_r15 = 3
                                                                                        _pc = 69
                                                                                    elseif _pc == 458 then
                                                                                        l2_r15 = 2
                                                                                        l2_r36 = l2_r36[4]
                                                                                        _pc = 106
                                                                                    elseif _pc == 462 then
                                                                                        if l2_r15 <= 11 then
                                                                                            return 2, 451
                                                                                        else
                                                                                            _pc = 690
                                                                                        end
                                                                                    else
                                                                                        _deobf_else_6 = true
                                                                                    end
                                                                                else
                                                                                    if _pc == 508 then
                                                                                        if l2_r15 <= 3 then
                                                                                            _pc = 88
                                                                                        else
                                                                                            _pc = 118
                                                                                        end
                                                                                    elseif _pc == 532 then
                                                                                        if l2_r15 <= 10 then
                                                                                            _pc = 373
                                                                                        else
                                                                                            _pc = 462
                                                                                        end
                                                                                    elseif _pc == 538 then
                                                                                        l2_r15 = 1
                                                                                        l2_r29 = l2_r1
                                                                                        _pc = 327
                                                                                    elseif _pc == 546 then
                                                                                        l2_r4 = l2_r5
                                                                                        if l2_r9 then
                                                                                            _pc = 553
                                                                                        else
                                                                                            _pc = 381
                                                                                        end
                                                                                    elseif _pc == 548 then
                                                                                        l2_r9 = l2_r2
                                                                                        if l2_r5 then
                                                                                            _pc = 409
                                                                                        else
                                                                                            _pc = 546
                                                                                        end
                                                                                    elseif _pc == 550 then
                                                                                        l2_r15 = 5
                                                                                        _pc = 77
                                                                                    elseif _pc == 553 then
                                                                                        l2_r36[2] = l2_r1
                                                                                        if l2_r9 then
                                                                                            _pc = 538
                                                                                        else
                                                                                            _pc = 550
                                                                                        end
                                                                                    elseif _pc == 563 then
                                                                                        if l2_r15 <= 13 then
                                                                                            _pc = 532
                                                                                        else
                                                                                            _pc = 431
                                                                                        end
                                                                                    elseif _pc == 571 then
                                                                                        l2_r21 = bit32.band(l2_r19 + (l2_r20 + (l2_r22 + (l2_r24 + (bit32.band(3520674423 * bit32.band(542410572 * l2_r21, 4294967295), 4294967295) + 3140966091)))), 4294967295)
                                                                                        l2_r1 = l2_r28[l2_r29]
                                                                                        l2_r28[l2_r29] = bit32.bxor(l2_r1, l2_r21)
                                                                                        l2_r1 = l2_r18 + 491994571
                                                                                        l2_r18 = bit32.band(l2_r17 * 287448913, 4294967295)
                                                                                        l2_r24 = bit32.bnot(l2_r1)
                                                                                        l2_r22 = bit32.bor(l2_r1, l2_r21)
                                                                                        l2_r38 = bit32.bxor(bit32.band(542410572, l2_r1), l2_r24)
                                                                                        l2_r4 = bit32.band(l2_r22 * l2_r38, 4294967295)
                                                                                        l2_r19 = l2_r1 + l2_r18
                                                                                        l2_r40 = bit32.band(2675112186 * l2_r4, 4294967295)
                                                                                        l2_r15 = 17
                                                                                        l2_r20 = 882474684
                                                                                        l2_r41 = 2
                                                                                        l2_r17 = l2_r1
                                                                                        if l2_r15 <= 8 then
                                                                                            _pc = 412
                                                                                        else
                                                                                            _pc = 563
                                                                                        end
                                                                                    elseif _pc == 606 then
                                                                                        l2_r1 = bit32.bnot(l2_r20)
                                                                                        l2_r2 = l2_r18 + bit32.band(l2_r19 * l2_r1, 4294967295)
                                                                                        l2_r4 = bit32.band(2010599405 * l2_r17, 4294967295)
                                                                                        l2_r5 = bit32.band(2284367891 * bit32.band(l2_r17, 2147483648), 4294967295)
                                                                                        l2_r9 = bit32.bxor(l2_r17, l2_r20)
                                                                                        l2_r2 = l2_r2 + (l2_r4 + l2_r5)
                                                                                        l2_r1 = 426062611 + bit32.band(426062611 * l2_r1, 4294967295)
                                                                                        l2_r4 = bit32.band(426062612 * l2_r17, 4294967295) + bit32.band(3868904684 * l2_r9, 4294967295)
                                                                                        l2_r1 = l2_r2 - (l2_r1 + l2_r4)
                                                                                        l2_r15 = 16
                                                                                        l2_r18 = bit32.band(709035369 * l2_r1, 4294967295)
                                                                                        l2_r24 = bit32.bxor(l2_r17, 2147483647)
                                                                                        l2_r19 = 2550564047
                                                                                        l2_r21 = 1344101083
                                                                                        l2_r22 = 2147483648
                                                                                        _pc = 268
                                                                                    elseif _pc == 641 then
                                                                                        if l2_r15 <= 3 then
                                                                                            _pc = 88
                                                                                        else
                                                                                            _pc = 118
                                                                                        end
                                                                                    elseif _pc == 678 then
                                                                                        l2_r1 = true
                                                                                        l2_r9 = {}
                                                                                        l2_r9[1] = l2_r26
                                                                                        l2_r9[2] = l2_r27
                                                                                        l2_r9[3] = l2_r28
                                                                                        l2_r9[4] = l2_r29
                                                                                        l2_r4 = false
                                                                                        l2_r37 = 1
                                                                                        l2_r34 = 1 - l2_r37
                                                                                        l2_r33 = 4
                                                                                        l2_r32 = {}
                                                                                        l2_r32[1] = l2_r33
                                                                                        l2_r32[2] = l2_r34
                                                                                        l2_r32[3] = l2_r42
                                                                                        l2_r32[4] = l2_r36
                                                                                        l2_r32[5] = l2_r37
                                                                                        l2_r15 = 0
                                                                                        l2_r26 = 173910977
                                                                                        l2_r36 = l2_r32
                                                                                        l2_r27 = l2_r9
                                                                                        if l2_r15 <= 8 then
                                                                                            _pc = 641
                                                                                        else
                                                                                            _pc = 563
                                                                                        end
                                                                                    elseif _pc == 690 then
                                                                                        if l2_r15 <= 12 then
                                                                                            _pc = 678
                                                                                        else
                                                                                            _pc = 606
                                                                                        end
                                                                                    else
                                                                                        _deobf_else_6 = true
                                                                                    end
                                                                                end
                                                                            end
                                                                            if _deobf_else_6 then
                                                                                l2_r1 = l2_r19 + (l2_r20 + (l2_r40 + l2_r41))
                                                                                l2_r2 = bit32.band(l2_r21, 542410572)
                                                                                l2_r5 = bit32.bor(bit32.bnot(l2_r18), l2_r24)
                                                                                l2_r2 = l2_r2 + bit32.band(1961215287 * l2_r5, 4294967295)
                                                                                l2_r4 = bit32.band(2675112186 * bit32.band(bit32.bnot(l2_r22) * l2_r38, 4294967295), 4294967295)
                                                                                l2_r5 = bit32.band(713896901 * l2_r38, 4294967295)
                                                                                l2_r10 = bit32.bor(542410572, l2_r17)
                                                                                l2_r11 = bit32.band(l2_r18, l2_r17)
                                                                                l2_r9 = bit32.band(2333752011 * bit32.bxor(l2_r10, l2_r11), 4294967295)
                                                                                l2_r4 = l2_r4 + (l2_r5 + l2_r9)
                                                                                l2_r17 = l2_r1 + (l2_r2 + l2_r4)
                                                                                l2_r20 = bit32.band(l2_r17, 2147483647)
                                                                                l2_r15 = 13
                                                                                l2_r18 = 2010599404
                                                                                l2_r19 = 2010599404
                                                                                _pc = 606
                                                                            end
                                                                        end
                                                                    end
                                                                    l2_r25, l2_r26, l2_r27, l2_r28, l2_r29 = ...
                                                                    l2_r15 = 12
                                                                    l2_r6 = l2_r37
                                                                    l2_r7 = l2_r24
                                                                    l2_r16 = l2_r41
                                                                    l2_r17 = l2_r22
                                                                    l2_r18 = l2_r22
                                                                    l2_r19 = l2_r41
                                                                    l2_r20 = l2_r24
                                                                    l2_r21 = l2_r40
                                                                    l2_r22 = l2_r5
                                                                    l2_r24 = l2_r34
                                                                    l2_r38 = l2_r12
                                                                    l2_r40 = l2_r31
                                                                    l2_r41 = l2_r43
                                                                    if l2_r15 <= 8 then
                                                                        if l2_r15 <= 3 then
                                                                            _cfg_scc_1(88)
                                                                            l2_r15 = 7
                                                                            l2_r28 = l2_r1
                                                                            l2_r1 = bit32.band(l2_r28 // 8, 16383)
                                                                            l2_r9 = 189
                                                                        else
                                                                            _cfg_scc_1(118)
                                                                            l2_r15 = 7
                                                                            l2_r28 = l2_r1
                                                                            l2_r1 = bit32.band(l2_r28 // 8, 16383)
                                                                            l2_r9 = 189
                                                                        end
                                                                    else
                                                                        _cfg_scc_1(563)
                                                                        l2_r15 = 7
                                                                        l2_r28 = l2_r1
                                                                        l2_r1 = bit32.band(l2_r28 // 8, 16383)
                                                                        l2_r9 = 189
                                                                    end
                                                                end)(l1_r5, l1_r6, l1_r7, l1_r8, l1_r9)
                                                                l1_r2 = l1_r4
                                                                l1_r4 = l1_r2 + 312585038
                                                                l1_r14 = l1_r4 == 220430910
                                                                if l1_r14 then
                                                                    _pc = 116
                                                                else
                                                                    _pc = 58
                                                                end
                                                            elseif _pc == 116 then
                                                                l1_r14 = 2
                                                                _pc = 35
                                                            elseif _pc == 58 then
                                                                if l1_r14 then
                                                                    _pc = 80
                                                                else
                                                                    _pc = 68
                                                                end
                                                            elseif _pc == 35 then
                                                                l1_r14 = 4
                                                                _pc = 25
                                                            elseif _pc == 80 then
                                                                if l1_r14 <= 1 then
                                                                    _pc = 66
                                                                else
                                                                    break
                                                                end
                                                            elseif _pc == 68 then
                                                                l1_r14 = 4
                                                                _pc = 25
                                                            elseif _pc == 25 then
                                                                l1_r10 = nil
                                                                l1_r16 = nil
                                                                l1_r16 = 109240957
                                                                l1_r10 = 495906
                                                                _pc = 32
                                                            elseif _pc == 66 then
                                                                if l1_r14 <= 0 then
                                                                    _pc = 59
                                                                else
                                                                    _pc = 110
                                                                end
                                                            else
                                                                l1_r16 = l1_r16 + l1_r10
                                                                _pc = 32
                                                            end
                                                        end
                                                    end
                                                else
                                                    break
                                                end
                                            end
                                        end
                                    end
                                    if l1_r14 <= 2 then
                                        l1_r14 = 4
                                        l1_r10 = nil
                                        l1_r16 = nil
                                        l1_r16 = 109240957
                                        l1_r10 = 495906
                                        while true do
                                            l1_r16 = l1_r16 + l1_r10
                                        end
                                    end
                                    if not (l1_r14 <= 3) then
                                        l1_r10 = nil
                                        l1_r16 = nil
                                        l1_r16 = 109240957
                                        l1_r10 = 495906
                                        while true do
                                            l1_r16 = l1_r16 + l1_r10
                                        end
                                    end
                                end
                                r82 = function(...)
                                    r100(78000803, 4)
                                    r84 = 187477769
                                    r102()
                                end
                                r103 = { [false] = true, [true] = false }
                                r150 = {}
                                r22 = function(...)
                                    local l1_r1, l1_r2, l1_r18, l1_r20, l1_r23, l1_r24
                                    l1_r23, l1_r24 = ...
                                    l1_r1 = 2
                                    while true do
                                        l1_r1 = r103[not l1_r23]
                                        if l1_r1 then
                                            l1_r1 = 4
                                            r150[l1_r23] = true
                                            l1_r2 = r150[l1_r24]
                                            r150[l1_r23] = l1_r18
                                            l1_r1 = 0
                                            l1_r23 = l1_r2
                                            return l1_r23
                                        else
                                            type _DEOBF_WARNING_1 = nil -- [DEOBF WARNING: irreducible CFG with 28 blocks at pc=157]
                                            local _pc = 157
                                            while true do
                                                if _pc == 157 then
                                                    if l1_r1 then
                                                        _pc = 79
                                                    else
                                                        _pc = 130
                                                    end
                                                elseif _pc == 79 then
                                                    if l1_r1 <= 3 then
                                                        _pc = 57
                                                    else
                                                        _pc = 96
                                                    end
                                                elseif _pc == 130 then
                                                    l1_r1 = 7
                                                    _pc = 146
                                                elseif _pc == 57 then
                                                    if l1_r1 <= 1 then
                                                        _pc = 1
                                                    else
                                                        _pc = 116
                                                    end
                                                elseif _pc == 96 then
                                                    if l1_r1 <= 5 then
                                                        break
                                                    else
                                                        _pc = 123
                                                    end
                                                elseif _pc == 146 then
                                                    l1_r1 = l1_r23 == l1_r20
                                                    if l1_r1 then
                                                        _pc = 148
                                                    else
                                                        _pc = 154
                                                    end
                                                elseif _pc == 1 then
                                                    if l1_r1 <= 0 then
                                                        _pc = 32
                                                    else
                                                        _pc = 47
                                                    end
                                                elseif _pc == 116 then
                                                    if l1_r1 <= 2 then
                                                        _pc = 89
                                                    else
                                                        _pc = 112
                                                    end
                                                elseif _pc == 123 then
                                                    if l1_r1 <= 6 then
                                                        _pc = 12
                                                    else
                                                        _pc = 137
                                                    end
                                                elseif _pc == 148 then
                                                    l1_r1 = 6
                                                    _pc = 12
                                                elseif _pc == 154 then
                                                    if l1_r1 then
                                                        _pc = 79
                                                    else
                                                        _pc = 141
                                                    end
                                                elseif _pc == 32 then
                                                    return l1_r23
                                                elseif _pc == 47 then
                                                    l1_r1 = l1_r24 == l1_r20
                                                    if l1_r1 then
                                                        _pc = 49
                                                    else
                                                        _pc = 46
                                                    end
                                                elseif _pc == 89 then
                                                    l1_r1 = r103[not l1_r23]
                                                    if l1_r1 then
                                                        _pc = 87
                                                    else
                                                        _pc = 157
                                                    end
                                                elseif _pc == 112 then
                                                    return false
                                                elseif _pc == 12 then
                                                    l1_r1 = r103[not l1_r24]
                                                    if l1_r1 then
                                                        _pc = 30
                                                    else
                                                        _pc = 29
                                                    end
                                                elseif _pc == 137 then
                                                    if l1_r1 <= 7 then
                                                        _pc = 146
                                                    else
                                                        _pc = 153
                                                    end
                                                elseif _pc == 141 then
                                                    l1_r1 = 4
                                                    _pc = 60
                                                elseif _pc == 49 then
                                                    l1_r1 = 8
                                                    _pc = 153
                                                elseif _pc == 46 then
                                                    if l1_r1 then
                                                        _pc = 79
                                                    else
                                                        _pc = 33
                                                    end
                                                elseif _pc == 87 then
                                                    l1_r1 = 4
                                                    _pc = 60
                                                elseif _pc == 30 then
                                                    l1_r1 = 5
                                                    _pc = 102
                                                elseif _pc == 29 then
                                                    if l1_r1 then
                                                        _pc = 79
                                                    else
                                                        _pc = 26
                                                    end
                                                elseif _pc == 153 then
                                                    return true
                                                elseif _pc == 60 then
                                                    r150[l1_r23] = true
                                                    l1_r2 = r150[l1_r24]
                                                    r150[l1_r23] = l1_r18
                                                    l1_r1 = 0
                                                    l1_r23 = l1_r2
                                                    _pc = 32
                                                elseif _pc == 33 then
                                                    l1_r1 = 3
                                                    _pc = 112
                                                elseif _pc == 102 then
                                                    return false
                                                else
                                                    l1_r1 = 1
                                                    _pc = 47
                                                end
                                            end
                                        end
                                    end
                                    if l1_r1 <= 4 then
                                        r150[l1_r23] = true
                                        l1_r2 = r150[l1_r24]
                                        r150[l1_r23] = l1_r18
                                        l1_r1 = 0
                                        l1_r23 = l1_r2
                                        return l1_r23
                                    else
                                        return false
                                    end
                                end
                                r151 = bit32.bxor(r1, 413366197)
                                r43 = function(...)
                                    local l1_r1, l1_r2, l1_r3, l1_r24, l1_r25, l1_r26, l1_r27, l1_r29, l1_r30
                                    l1_r24, l1_r25 = ...
                                    l1_r1 = 5
                                    type _DEOBF_WARNING_1 = nil -- [DEOBF WARNING: irreducible CFG with 35 blocks at pc=106]
                                    local _pc = 106
                                    while true do
                                        local _deobf_else_5 = false
                                        if _pc <= 152 then
                                            if _pc <= 70 then
                                                if _pc == 11 then
                                                    r151 = bit32.bxor(r151, 4178008705)
                                                    l1_r1 = 3
                                                    _pc = 228
                                                elseif _pc == 26 then
                                                    l1_r1 = 11
                                                    _pc = 62
                                                elseif _pc == 43 then
                                                    if l1_r1 <= 1 then
                                                        break
                                                    else
                                                        _pc = 159
                                                    end
                                                elseif _pc == 45 then
                                                    if l1_r1 <= 0 then
                                                        _pc = 28
                                                    else
                                                        _pc = 43
                                                    end
                                                elseif _pc == 51 then
                                                    l1_r1 = 3
                                                    _pc = 228
                                                elseif _pc == 58 then
                                                    l1_r1 = 10
                                                    _pc = 11
                                                elseif _pc == 62 then
                                                    l1_r29 = getmetatable(l1_r25)
                                                    l1_r27 = r22(l1_r30, l1_r29)
                                                    l1_r1 = r151 ~= 459946062
                                                    if l1_r1 then
                                                        _pc = 58
                                                    else
                                                        _pc = 70
                                                    end
                                                elseif _pc == 70 then
                                                    if l1_r1 then
                                                        _pc = 136
                                                    else
                                                        _pc = 51
                                                    end
                                                else
                                                    _deobf_else_5 = true
                                                end
                                            else
                                                if _pc == 82 then
                                                    l1_r1 = 9
                                                    l1_r27 = "table"
                                                    _pc = 95
                                                elseif _pc == 95 then
                                                    l1_r26 = r22(l1_r27, l1_r3)
                                                    l1_r1 = l1_r26
                                                    if l1_r1 then
                                                        _pc = 26
                                                    else
                                                        _pc = 158
                                                    end
                                                elseif _pc == 101 then
                                                    l1_r1 = bit32.bxor(l1_r24, 475206677) == 498660950
                                                    l1_r3 = type(l1_r25)
                                                    if l1_r1 then
                                                        _pc = 152
                                                    else
                                                        _pc = 270
                                                    end
                                                elseif _pc == 106 then
                                                    l1_r1 = r103[not l1_r25]
                                                    if l1_r1 then
                                                        _pc = 203
                                                    else
                                                        _pc = 205
                                                    end
                                                elseif _pc == 116 then
                                                    if l1_r1 <= 2 then
                                                        _pc = 45
                                                    else
                                                        _pc = 280
                                                    end
                                                elseif _pc == 119 then
                                                    if l1_r1 <= 9 then
                                                        _pc = 95
                                                    else
                                                        _pc = 196
                                                    end
                                                elseif _pc == 123 then
                                                    l1_r1 = 2
                                                    _pc = 159
                                                elseif _pc == 136 then
                                                    if l1_r1 <= 5 then
                                                        _pc = 116
                                                    else
                                                        _pc = 263
                                                    end
                                                elseif _pc == 152 then
                                                    l1_r1 = 7
                                                    _pc = 270
                                                else
                                                    _deobf_else_5 = true
                                                end
                                            end
                                        else
                                            if _pc <= 210 then
                                                if _pc == 158 then
                                                    if l1_r1 then
                                                        _pc = 136
                                                    else
                                                        _pc = 123
                                                    end
                                                elseif _pc == 159 then
                                                    r100(78000803, 4)
                                                    r84 = 187477769
                                                    r102()
                                                    l1_r1 = 11
                                                    _pc = 62
                                                elseif _pc == 175 then
                                                    r100(78000803, 4)
                                                    r84 = 187477769
                                                    l1_r2 = r102
                                                    r102()
                                                    l1_r2 = type(l1_r2)
                                                    l1_r2 = l1_r2 ~= "number"
                                                    l1_r1 = 6
                                                    if l1_r2 then
                                                        _pc = 101
                                                    else
                                                        _pc = 251
                                                    end
                                                elseif _pc == 190 then
                                                    if l1_r1 <= 7 then
                                                        _pc = 231
                                                    else
                                                        _pc = 175
                                                    end
                                                elseif _pc == 196 then
                                                    if l1_r1 <= 10 then
                                                        _pc = 11
                                                    else
                                                        _pc = 62
                                                    end
                                                elseif _pc == 203 then
                                                    l1_r1 = 6
                                                    _pc = 101
                                                elseif _pc == 205 then
                                                    if l1_r1 then
                                                        _pc = 136
                                                    else
                                                        _pc = 210
                                                    end
                                                elseif _pc == 210 then
                                                    l1_r1 = 8
                                                    _pc = 175
                                                else
                                                    _deobf_else_5 = true
                                                end
                                            else
                                                if _pc == 222 then
                                                    if l1_r1 <= 4 then
                                                        _pc = 171
                                                    else
                                                        _pc = 106
                                                    end
                                                elseif _pc == 228 then
                                                    if l1_r27 then
                                                        _pc = 224
                                                    else
                                                        _pc = 253
                                                    end
                                                elseif _pc == 231 then
                                                    l1_r1 = 9
                                                    l1_r24 = bit32.bxor(l1_r24, 1069782143)
                                                    _pc = 95
                                                elseif _pc == 251 then
                                                    l1_r1 = l1_r2
                                                    if l1_r1 then
                                                        _pc = 136
                                                    else
                                                        _pc = 259
                                                    end
                                                elseif _pc == 253 then
                                                    l1_r1 = l1_r27
                                                    if l1_r1 then
                                                        _pc = 136
                                                    else
                                                        _pc = 274
                                                    end
                                                elseif _pc == 259 then
                                                    l1_r1 = 11
                                                    _pc = 62
                                                elseif _pc == 263 then
                                                    if l1_r1 <= 8 then
                                                        _pc = 267
                                                    else
                                                        _pc = 119
                                                    end
                                                elseif _pc == 267 then
                                                    if l1_r1 <= 6 then
                                                        _pc = 101
                                                    else
                                                        _pc = 190
                                                    end
                                                elseif _pc == 270 then
                                                    l1_r27 = "table"
                                                    if l1_r1 then
                                                        _pc = 136
                                                    else
                                                        _pc = 82
                                                    end
                                                else
                                                    _deobf_else_5 = true
                                                end
                                            end
                                        end
                                        if _deobf_else_5 then
                                            if l1_r1 <= 3 then
                                                _pc = 228
                                            else
                                                _pc = 222
                                            end
                                        end
                                    end
                                    r100(78000803, 4)
                                    r84 = 187477769
                                    r102()
                                    l1_r1 = 0
                                    pcall(setmetatable, l1_r25, l1_r30)
                                    l1_r1 = 4
                                end
                                r152 = 1977161268 - 1669229265
                                r67 = function(...)
                                    local l1_r1, l1_r2, l1_r3, l1_r4, l1_r5, l1_r7, l1_r9, l1_r11, l1_r12, l1_r13, l1_r14, l1_r15, l1_r16, l1_r17, l1_r18, l1_r20, l1_r21, l1_r22, l1_r24, l1_r26
                                    l1_r11, l1_r12 = ...
                                    l1_r9 = 4
                                    l1_r20 = l1_r24
                                    l1_r21 = l1_r7
                                    l1_r22 = l1_r16
                                    l1_r24 = l1_r26
                                    while true do
                                        l1_r1 = table.pack(string.byte(l1_r11, 1, -1))
                                        l1_r5 = l1_r1
                                        l1_r9 = bit32.bxor(r152, 117513717) ~= 496988943
                                        l1_r21 = l1_r5.n
                                        if l1_r9 then
                                            l1_r9 = 6
                                            l1_r11 = 2166136261
                                            l1_r20 = 1
                                            l1_r22 = 1
                                            type _DEOBF_WARNING_1 = nil -- [DEOBF WARNING: irreducible CFG with 32 blocks at pc=63]
                                            local _pc = 63
                                            while true do
                                                if _pc == 63 then
                                                    if l1_r9 then
                                                        _pc = 134
                                                    else
                                                        _pc = 79
                                                    end
                                                elseif _pc == 134 then
                                                    if l1_r9 <= 4 then
                                                        _pc = 237
                                                    else
                                                        _pc = 273
                                                    end
                                                elseif _pc == 79 then
                                                    l1_r9 = 5
                                                    l1_r11 = 2166136261
                                                    l1_r20 = 1
                                                    l1_r22 = 1
                                                    _pc = 7
                                                elseif _pc == 237 then
                                                    if l1_r9 <= 1 then
                                                        _pc = 283
                                                    else
                                                        _pc = 128
                                                    end
                                                elseif _pc == 273 then
                                                    if l1_r9 <= 6 then
                                                        _pc = 3
                                                    else
                                                        _pc = 219
                                                    end
                                                elseif _pc == 7 then
                                                    l1_r16 = l1_r22
                                                    l1_r14 = l1_r20 - l1_r16
                                                    l1_r17 = l1_r21
                                                    l1_r13 = {}
                                                    l1_r18 = l1_r26
                                                    l1_r13[1] = l1_r14
                                                    l1_r13[2] = l1_r15
                                                    l1_r13[3] = l1_r16
                                                    l1_r13[4] = l1_r17
                                                    l1_r13[5] = l1_r18
                                                    l1_r9 = 3
                                                    l1_r15 = l1_r13
                                                    _pc = 101
                                                elseif _pc == 283 then
                                                    if l1_r9 <= 0 then
                                                        _pc = 277
                                                    else
                                                        _pc = 43
                                                    end
                                                elseif _pc == 128 then
                                                    if l1_r9 <= 2 then
                                                        break
                                                    else
                                                        _pc = 40
                                                    end
                                                elseif _pc == 3 then
                                                    if l1_r9 <= 5 then
                                                        _pc = 7
                                                    else
                                                        _pc = 30
                                                    end
                                                elseif _pc == 219 then
                                                    if l1_r9 <= 7 then
                                                        _pc = 183
                                                    else
                                                        _pc = 165
                                                    end
                                                elseif _pc == 101 then
                                                    l1_r2 = l1_r15[3]
                                                    l1_r3 = l1_r15[4]
                                                    l1_r1 = l1_r15[1] + l1_r2
                                                    l1_r2 = l1_r2 <= 0
                                                    l1_r4 = not l1_r2
                                                    l1_r7 = l1_r1 >= l1_r3
                                                    l1_r3 = l1_r1 <= l1_r3
                                                    if l1_r2 then
                                                        _pc = 39
                                                    else
                                                        _pc = 269
                                                    end
                                                elseif _pc == 277 then
                                                    l1_r11 = bit32.bxor(l1_r11, l1_r5[l1_r20])
                                                    l1_r9 = l1_r11 < 134217728
                                                    if l1_r9 then
                                                        _pc = 225
                                                    else
                                                        _pc = 266
                                                    end
                                                elseif _pc == 43 then
                                                    l1_r3 = l1_r11 % 65536
                                                    l1_r7 = l1_r3 * 403
                                                    l1_r1 = (l1_r11 - l1_r3) / 65536 * 403 + l1_r3 * 256
                                                    l1_r9 = 3
                                                    l1_r11 = (l1_r1 * 65536 + l1_r7) % 4294967296.0
                                                    _pc = 101
                                                elseif _pc == 40 then
                                                    if l1_r9 <= 3 then
                                                        _pc = 101
                                                    else
                                                        _pc = 139
                                                    end
                                                elseif _pc == 30 then
                                                    r152 = bit32.bxor(r152, 2933516945)
                                                    l1_r9 = 5
                                                    _pc = 7
                                                elseif _pc == 183 then
                                                    l1_r9 = 9
                                                    l1_r15 = l1_r15[2]
                                                    _pc = 189
                                                elseif _pc == 165 then
                                                    if l1_r9 <= 8 then
                                                        _pc = 171
                                                    else
                                                        _pc = 189
                                                    end
                                                elseif _pc == 39 then
                                                    if l1_r4 then
                                                        _pc = 154
                                                    else
                                                        _pc = 130
                                                    end
                                                elseif _pc == 269 then
                                                    l1_r7 = l1_r2
                                                    if l1_r4 then
                                                        _pc = 154
                                                    else
                                                        _pc = 130
                                                    end
                                                elseif _pc == 225 then
                                                    l1_r9 = 8
                                                    _pc = 171
                                                elseif _pc == 266 then
                                                    if l1_r9 then
                                                        _pc = 134
                                                    else
                                                        _pc = 233
                                                    end
                                                elseif _pc == 139 then
                                                    l1_r1 = table.pack(string.byte(l1_r11, 1, -1))
                                                    l1_r5 = l1_r1
                                                    l1_r9 = bit32.bxor(r152, 117513717) ~= 496988943
                                                    l1_r21 = l1_r5.n
                                                    if l1_r9 then
                                                        _pc = 68
                                                    else
                                                        _pc = 63
                                                    end
                                                elseif _pc == 189 then
                                                    l1_r11 = bit32.bxor(l1_r11, 425954874)
                                                    l1_r1 = bit32.band(11340425508209735445, 4294967295)
                                                    l1_r2 = bit32.band(4294967295 * bit32.bnot(bit32.bxor(l1_r12, 155921828)), 4294967295)
                                                    l1_r3 = bit32.band(l1_r11, 4294967295)
                                                    l1_r1 = l1_r1 + l1_r2
                                                    l1_r2 = bit32.band(1654568726 * l1_r3, 4294967295) + bit32.band(1654568726 * bit32.bnot(l1_r3), 4294967295)
                                                    l1_r9 = 2
                                                    l1_r24 = bit32.band(l1_r1 + l1_r2, 4294967295)
                                                    break
                                                elseif _pc == 171 then
                                                    l1_r9 = 3
                                                    l1_r11 = l1_r11 * 16777619 % 4294967296.0
                                                    _pc = 101
                                                elseif _pc == 154 then
                                                    if l1_r7 then
                                                        _pc = 132
                                                    else
                                                        _pc = 259
                                                    end
                                                elseif _pc == 130 then
                                                    l1_r3 = l1_r4
                                                    if l1_r7 then
                                                        _pc = 132
                                                    else
                                                        _pc = 259
                                                    end
                                                elseif _pc == 233 then
                                                    l1_r9 = 1
                                                    _pc = 43
                                                elseif _pc == 68 then
                                                    l1_r9 = 6
                                                    _pc = 63
                                                elseif _pc == 132 then
                                                    l1_r15[1] = l1_r1
                                                    if l1_r7 then
                                                        _pc = 247
                                                    else
                                                        _pc = 108
                                                    end
                                                elseif _pc == 259 then
                                                    l1_r7 = l1_r3
                                                    _pc = 132
                                                elseif _pc == 247 then
                                                    l1_r9 = 0
                                                    l1_r20 = l1_r1
                                                    _pc = 277
                                                else
                                                    l1_r9 = 7
                                                    _pc = 183
                                                end
                                            end
                                        else
                                            l1_r11 = 2166136261
                                            l1_r20 = 1
                                            l1_r22 = 1
                                            type _DEOBF_WARNING_1 = nil -- [DEOBF WARNING: irreducible CFG with 32 blocks at pc=63]
                                            local _pc = 63
                                            while true do
                                                if _pc == 63 then
                                                    if l1_r9 then
                                                        _pc = 134
                                                    else
                                                        _pc = 79
                                                    end
                                                elseif _pc == 134 then
                                                    if l1_r9 <= 4 then
                                                        _pc = 237
                                                    else
                                                        _pc = 273
                                                    end
                                                elseif _pc == 79 then
                                                    l1_r9 = 5
                                                    l1_r11 = 2166136261
                                                    l1_r20 = 1
                                                    l1_r22 = 1
                                                    _pc = 7
                                                elseif _pc == 237 then
                                                    if l1_r9 <= 1 then
                                                        _pc = 283
                                                    else
                                                        _pc = 128
                                                    end
                                                elseif _pc == 273 then
                                                    if l1_r9 <= 6 then
                                                        _pc = 3
                                                    else
                                                        _pc = 219
                                                    end
                                                elseif _pc == 7 then
                                                    l1_r16 = l1_r22
                                                    l1_r14 = l1_r20 - l1_r16
                                                    l1_r17 = l1_r21
                                                    l1_r13 = {}
                                                    l1_r18 = l1_r26
                                                    l1_r13[1] = l1_r14
                                                    l1_r13[2] = l1_r15
                                                    l1_r13[3] = l1_r16
                                                    l1_r13[4] = l1_r17
                                                    l1_r13[5] = l1_r18
                                                    l1_r9 = 3
                                                    l1_r15 = l1_r13
                                                    _pc = 101
                                                elseif _pc == 283 then
                                                    if l1_r9 <= 0 then
                                                        _pc = 277
                                                    else
                                                        _pc = 43
                                                    end
                                                elseif _pc == 128 then
                                                    if l1_r9 <= 2 then
                                                        break
                                                    else
                                                        _pc = 40
                                                    end
                                                elseif _pc == 3 then
                                                    if l1_r9 <= 5 then
                                                        _pc = 7
                                                    else
                                                        _pc = 30
                                                    end
                                                elseif _pc == 219 then
                                                    if l1_r9 <= 7 then
                                                        _pc = 183
                                                    else
                                                        _pc = 165
                                                    end
                                                elseif _pc == 101 then
                                                    l1_r2 = l1_r15[3]
                                                    l1_r3 = l1_r15[4]
                                                    l1_r1 = l1_r15[1] + l1_r2
                                                    l1_r2 = l1_r2 <= 0
                                                    l1_r4 = not l1_r2
                                                    l1_r7 = l1_r1 >= l1_r3
                                                    l1_r3 = l1_r1 <= l1_r3
                                                    if l1_r2 then
                                                        _pc = 39
                                                    else
                                                        _pc = 269
                                                    end
                                                elseif _pc == 277 then
                                                    l1_r11 = bit32.bxor(l1_r11, l1_r5[l1_r20])
                                                    l1_r9 = l1_r11 < 134217728
                                                    if l1_r9 then
                                                        _pc = 225
                                                    else
                                                        _pc = 266
                                                    end
                                                elseif _pc == 43 then
                                                    l1_r3 = l1_r11 % 65536
                                                    l1_r7 = l1_r3 * 403
                                                    l1_r1 = (l1_r11 - l1_r3) / 65536 * 403 + l1_r3 * 256
                                                    l1_r9 = 3
                                                    l1_r11 = (l1_r1 * 65536 + l1_r7) % 4294967296.0
                                                    _pc = 101
                                                elseif _pc == 40 then
                                                    if l1_r9 <= 3 then
                                                        _pc = 101
                                                    else
                                                        _pc = 139
                                                    end
                                                elseif _pc == 30 then
                                                    r152 = bit32.bxor(r152, 2933516945)
                                                    l1_r9 = 5
                                                    _pc = 7
                                                elseif _pc == 183 then
                                                    l1_r9 = 9
                                                    l1_r15 = l1_r15[2]
                                                    _pc = 189
                                                elseif _pc == 165 then
                                                    if l1_r9 <= 8 then
                                                        _pc = 171
                                                    else
                                                        _pc = 189
                                                    end
                                                elseif _pc == 39 then
                                                    if l1_r4 then
                                                        _pc = 154
                                                    else
                                                        _pc = 130
                                                    end
                                                elseif _pc == 269 then
                                                    l1_r7 = l1_r2
                                                    if l1_r4 then
                                                        _pc = 154
                                                    else
                                                        _pc = 130
                                                    end
                                                elseif _pc == 225 then
                                                    l1_r9 = 8
                                                    _pc = 171
                                                elseif _pc == 266 then
                                                    if l1_r9 then
                                                        _pc = 134
                                                    else
                                                        _pc = 233
                                                    end
                                                elseif _pc == 139 then
                                                    l1_r1 = table.pack(string.byte(l1_r11, 1, -1))
                                                    l1_r5 = l1_r1
                                                    l1_r9 = bit32.bxor(r152, 117513717) ~= 496988943
                                                    l1_r21 = l1_r5.n
                                                    if l1_r9 then
                                                        _pc = 68
                                                    else
                                                        _pc = 63
                                                    end
                                                elseif _pc == 189 then
                                                    l1_r11 = bit32.bxor(l1_r11, 425954874)
                                                    l1_r1 = bit32.band(11340425508209735445, 4294967295)
                                                    l1_r2 = bit32.band(4294967295 * bit32.bnot(bit32.bxor(l1_r12, 155921828)), 4294967295)
                                                    l1_r3 = bit32.band(l1_r11, 4294967295)
                                                    l1_r1 = l1_r1 + l1_r2
                                                    l1_r2 = bit32.band(1654568726 * l1_r3, 4294967295) + bit32.band(1654568726 * bit32.bnot(l1_r3), 4294967295)
                                                    l1_r9 = 2
                                                    l1_r24 = bit32.band(l1_r1 + l1_r2, 4294967295)
                                                    break
                                                elseif _pc == 171 then
                                                    l1_r9 = 3
                                                    l1_r11 = l1_r11 * 16777619 % 4294967296.0
                                                    _pc = 101
                                                elseif _pc == 154 then
                                                    if l1_r7 then
                                                        _pc = 132
                                                    else
                                                        _pc = 259
                                                    end
                                                elseif _pc == 130 then
                                                    l1_r3 = l1_r4
                                                    if l1_r7 then
                                                        _pc = 132
                                                    else
                                                        _pc = 259
                                                    end
                                                elseif _pc == 233 then
                                                    l1_r9 = 1
                                                    _pc = 43
                                                elseif _pc == 68 then
                                                    l1_r9 = 6
                                                    _pc = 63
                                                elseif _pc == 132 then
                                                    l1_r15[1] = l1_r1
                                                    if l1_r7 then
                                                        _pc = 247
                                                    else
                                                        _pc = 108
                                                    end
                                                elseif _pc == 259 then
                                                    l1_r7 = l1_r3
                                                    _pc = 132
                                                elseif _pc == 247 then
                                                    l1_r9 = 0
                                                    l1_r20 = l1_r1
                                                    _pc = 277
                                                else
                                                    l1_r9 = 7
                                                    _pc = 183
                                                end
                                            end
                                        end
                                    end
                                    return l1_r24, l1_r11
                                end
                                r3 = bit32.bxor(r151, bit32.bxor(r1, 63524859))
                                r151 = r3
                                r152 = bit32.bxor(r152, bit32.bxor(1977161268, 2099106733))
                                r32 = 190
                                _pc = 9359
                            elseif _pc == 2421 then
                                if r32 <= 74 then
                                    _pc = 4716
                                else
                                    _pc = 2359
                                end
                            elseif _pc == 2441 then
                                if r32 <= 105 then
                                    _pc = 3482
                                else
                                    _pc = 4857
                                end
                            elseif _pc == 2606 then
                                if r32 <= 131 then
                                    _pc = 2796
                                else
                                    _pc = 2881
                                end
                            elseif _pc == 2608 then
                                if r32 <= 107 then
                                    _pc = 4817
                                else
                                    _pc = 4795
                                end
                            elseif _pc == 2704 then
                                if r32 <= 76 then
                                    _pc = 3112
                                else
                                    _pc = 3045
                                end
                            elseif _pc == 2784 then
                                r100(78000803, 4)
                                r102()
                                r32 = 174
                                r84 = 187477769
                                _pc = 7499
                            else
                                _deobf_else_9 = true
                            end
                        end
                    end
                else
                    if _pc <= 3212 then
                        if _pc <= 3040 then
                            if _pc == 2796 then
                                r32 = 19
                                r21 = 166
                                _pc = 1608
                            elseif _pc == 2850 then
                                r32 = 115
                                _pc = 3212
                            elseif _pc == 2873 then
                                if r32 <= 128 then
                                    _pc = 3399
                                else
                                    _pc = 3418
                                end
                            elseif _pc == 2877 then
                                r32 = r29
                                if r32 then
                                    _pc = 9478
                                else
                                    _pc = 2850
                                end
                            elseif _pc == 2881 then
                                if r32 <= 132 then
                                    _pc = 4519
                                else
                                    _pc = 4810
                                end
                            elseif _pc == 2929 then
                                _ENV.f = "\n\t\t\t\t .@%(/*,.......      ...,,*/(#%&@@.\n\t\t\t (*   ,/(#%%&&@@@@&%((////(((##%###((/**,,.     ,//(&.\n\t\t   /* .%@@@@@@@@%,  .(&@@@&&&&&&@@@@@@&#(*,........*%@@@(.  ,#.\n\t\t */ .&@@@@@@@*  (%,   *(&&@@@@@&%(*,.             .,*(#%(*@@&*  *,\n\t\t#, /@@@@@@* *&( ,&&/.,/#%&&@@@&(&@@@@@@@@@@@@#*,.....,/&@@@@@@@@( .%\n\t   #  #@@@@@*/@% .#%./(,.,/*,//*,.,/(*@@@@@@@@@@@@%@@@@@@@@@#.#@@@@@@&. %\n\t  /  &@@@@@@@@(%@# *&&*&@@@@#/&@@@@/%%.,%@@@@@@@%/@@&(,  ,,,...  *%@@@# *\n\t#  .&@@@@@@@@@@@,((%@@@@@#.    ,&@@#@@&* .&@@@@@&,.#@@@@/&@@%(@@@&(/,(&, /,\n (/   (@&&&%&@@@&/, ,@#(@@@@,        #@@/,&@& /@@@@@,%#%@@@@@(     *@@@@@&,%%. .\n/  #/,#@@@&#(//#@@@/ %@@@&@@@(.    ,&@@(.*/*  %@@*   %@@@@@@%       (@@&(*...%&.\n ///@@&,  (&@@#,   /@/ ,*&@@@@#&@@%#%((%@&* /@@@@@@&. #@@@#&@@@&%%@@@@@@&,/(*@/#\n%%.&@# .&@@@# /@@@@%&@@@&/.   ,/((/*,  ./&@@@@@@@@@@,*&(./%@@#*&@@@(#(....,&#*@/\n@%.&& .&@@@&*    /&@@@@@@@@@@@@@@@@&@@#/(%@@@@@@@@@@&,  (@@@@@@@@@@@@/,@@@@@#.&*\n&&,%% .&*    /@@@(.  ,(@@@@@&/(////#( /&@@@@@@@@@@@@@@@(  ,&@@@@@@@@&, (@@&*/@(/\n.%*#@( /@@@@( *@@@@@@/     *%@@@@@@@&.,@& ,#, .&@@@@@@# .#*%&/,#@@@@*   *@@&/*&*\n .&/.#@@@@@@@,   *&@@%.,&@@&(,    ,(%@%&@@@@@@@@@(.*,  /@@@@@@@@@&,      %@@@@..\n@* .%@@@@@@@@(       .   (@@@@@@@@(       .*(%&@@@@@@@@@@@@&(,  ./.*@%   /@@% ./\n  @* .&@@@@@@&.             ./&@@@*.&@@@@@@@&, ,**,.    .,*(&(.%@@# %@*  ,@@% ,#\n\t&, /@@@@@@*                    .#@@@@@@@@*.%@@@@@(,@@@@@@& ,%(.      .&@% ,#\n\t  / *@@@@@#                                                           %@&.,#\n\t  (( .&@@@@*                                                          #@&.,#\n\t   .&. ,&@@@,                                                         (@&.,#\n\t\t  #. .%@@* /@@/                                                   /@&.,(\n\t\t\t./  #@%. %@&,,#,                                              /@@,./\n\t\t\t  *(  #@%. . (@@@@@%/,                                        /@@,.*\n\t\t\t\t//  %@&, *@@@@@@@@( (@%/.                                 #@@, (\n\t\t\t\t  #* .&@@#. (@@@@&.*@@@@@@@@%. */.                  *..%*.&@@, /\n\t\t\t\t\t@* .%@@@%, ,/ .@@@@@@@@@@,.%@@@@@% .&@@@* #@&..&@*,* %@@&. *\n\t\t\t\t\t   /  *&@@@@%,   *(&@@@@&. #@@@@@* #@@@% (@@* ,.   /@@@@* (\n\t\t\t\t\t\t @#. .#@@@@@@&(,.                      .,*(%&@@@@@&..(\n\t\t\t\t\t\t\t &(.   ./%@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@(. ((\n\t\t\t\t\t\t\t\t  ,#/*.       ..,,,,,,,,....          ,/#\n\n"
                                r30 = task
                                r1 = bit32.bxor(379085777, 0)
                                r21 = r30.cancel
                                r29 = r30.spawn
                                r31 = r30.defer
                                r80 = r30.delay
                                r81 = r30.wait
                                r27 = Instance
                                r88 = Vector3
                                r19 = Vector2
                                r89 = CFrame
                                r90 = Random
                                r91 = identifyexecutor
                                r92 = islclosure
                                r93 = iscclosure
                                r63 = loadstring
                                r32 = 75
                                r39 = {}
                                r35 = 142
                                r33 = 206
                                r42 = 177
                                r43 = 41
                                r34 = 169
                                _pc = 3069
                            elseif _pc == 2964 then
                                r99(324981234, r42)
                                r32 = 248
                                r84 = r19
                                _pc = 5752
                            elseif _pc == 3040 then
                                r0 = identifyexecutor
                                r0 = identifyexecutor
                                r3 = r3(r4, r5)
                                if r3 then
                                    _pc = 3116
                                else
                                    _pc = 3057
                                end
                            else
                                _deobf_else_9 = true
                            end
                        else
                            if _pc == 3045 then
                                if r32 <= 77 then
                                    _pc = 3125
                                else
                                    _pc = 3062
                                end
                            elseif _pc == 3057 then
                                r32 = 142
                                _pc = 7687
                            elseif _pc == 3069 then
                                r40 = r35
                                r39[1] = r40
                                r41 = r33
                                r39[2] = r41
                                r39[3] = r42
                                r39[4] = r43
                                r39[5] = r34
                                r39[6] = 116
                                r39[7] = 183
                                r39[8] = 203
                                r39[9] = 49
                                r39[10] = 168
                                r39[11] = 37
                                r39[12] = 207
                                r58 = {}
                                r94 = 12
                                r45 = 193
                                r46 = 235
                                r47 = 235
                                r48 = 60
                                r49 = 113
                                r50 = 88
                                r51 = 254
                                r52 = 41
                                r53 = 219
                                r54 = 164
                                r55 = 213
                                r56 = 1
                                r44 = r58
                                r44[1] = r45
                                r44[2] = r46
                                r44[3] = r47
                                r44[4] = r48
                                r44[5] = r49
                                r44[6] = r50
                                r44[7] = r51
                                r44[8] = r52
                                r44[9] = r53
                                r44[10] = r54
                                r44[11] = r55
                                r44[12] = r56
                                r95 = 12
                                r96 = 10956
                                r97 = {}
                                r98 = 0
                                r32 = 74
                                _pc = 3450
                            elseif _pc == 3112 then
                                if r32 <= 75 then
                                    _pc = 3069
                                else
                                    _pc = 3154
                                end
                            elseif _pc == 3116 then
                                r32 = 120
                                r31 = 150
                                _pc = 3317
                            elseif _pc == 3125 then
                                r99(1977161268 - 3068910572, r63)
                                r4 = r29.Z
                                r3 = r21.X * 3228469397
                                r100(r3, 4)
                                r100(r4 * -1 * 2542243726, 4)
                                r3 = r1 == 426707421
                                if r3 then
                                    _pc = 3040
                                else
                                    _pc = 3040
                                end
                            elseif _pc == 3184 then
                                r99(bit32.bxor(r1, 652968912), r34)
                                r32 = 229
                                _pc = 7097
                            elseif _pc == 3210 then
                                if r32 <= 71 then
                                    _pc = 2784
                                else
                                    _pc = 2697
                                end
                            elseif _pc == 3212 then
                                r3 = type(r30)
                                r32 = 52
                                r29 = r3 ~= "string"
                                _pc = 1277
                            else
                                _deobf_else_9 = true
                            end
                        end
                    else
                        if _pc <= 3304 then
                            if _pc == 3218 then
                                r32 = 16
                                r63 = 208
                                _pc = 616
                            elseif _pc == 3234 then
                                r32 = 52
                                _pc = 1277
                            elseif _pc == 3250 then
                                r100(78000803, 4)
                                r102()
                                r32 = 117
                                r84 = 187477769
                                _pc = 3292
                            elseif _pc == 3260 then
                                if r32 <= 113 then
                                    _pc = 3270
                                else
                                    _pc = 3465
                                end
                            elseif _pc == 3262 then
                                r32 = 66
                                _pc = 1099
                            elseif _pc == 3278 then
                                if r32 <= 119 then
                                    _pc = 3324
                                else
                                    _pc = 3317
                                end
                            elseif _pc == 3292 then
                                r4 = r34()
                                r5 = r66
                                r3 = r22(r4, r5)
                                if r3 then
                                    _pc = 3304
                                else
                                    _pc = 3297
                                end
                            elseif _pc == 3297 then
                                r32 = 157
                                _pc = 9086
                            elseif _pc == 3304 then
                                r32 = 73
                                r34 = 27
                                _pc = 3184
                            else
                                _deobf_else_9 = true
                            end
                        else
                            if _pc == 3317 then
                                r99(bit32.bxor(r1, 652968912), r31)
                                r32 = 250
                                r84 = r42
                                _pc = 5873
                            elseif _pc == 3324 then
                                r100(78000803, 4)
                                r102()
                                r32 = 11
                                r84 = 187477769
                                _pc = 197
                            elseif _pc == 3336 then
                                if r32 <= 117 then
                                    _pc = 3292
                                else
                                    _pc = 3366
                                end
                            elseif _pc == 3396 then
                                if r32 <= 118 then
                                    _pc = 3336
                                else
                                    _pc = 3278
                                end
                            elseif _pc == 3399 then
                                if r32 <= 126 then
                                    _pc = 3569
                                else
                                    _pc = 3572
                                end
                            elseif _pc == 3418 then
                                if r32 <= 130 then
                                    _pc = 3534
                                else
                                    _pc = 2606
                                end
                            elseif _pc == 3432 then
                                if r32 <= 68 then
                                    _pc = 4804
                                else
                                    _pc = 2875
                                end
                            elseif _pc == 3450 then
                                r143 = bit32.bxor(r1, 237497998)
                                r85 = r143
                                r148 = bit32.band(1544531108 + 1443586824, 4294967295)
                                r99 = function(...)
                                    local l1_r1, l1_r3, l1_r5, l1_r13, l1_r14
                                    l1_r13, l1_r14 = ...
                                    l1_r1 = 2
                                    while true do
                                        r98 = r98 + 1
                                        l1_r3 = r97
                                        l1_r1 = r85 + 99016956 ~= 169606078
                                        if l1_r1 then
                                            l1_r1 = 1
                                            r85 = bit32.bxor(r85, 1867283869)
                                            l1_r1 = 3
                                            break
                                        else
                                            if l1_r1 then
                                                if l1_r1 <= 1 then
                                                    if not (l1_r1 <= 0) then
                                                        r85 = bit32.bxor(r85, 1867283869)
                                                        l1_r1 = 3
                                                        break
                                                    end
                                                elseif l1_r1 <= 2 then
                                                    continue
                                                else
                                                    break
                                                end
                                            else
                                                l1_r1 = 3
                                                break
                                            end
                                            return l1_r5
                                        end
                                    end
                                    l1_r3[r98] = l1_r14 % 256
                                    l1_r5 = bit32.bxor(l1_r13, 59649370)
                                    l1_r1 = 0
                                    return l1_r5
                                end
                                r100 = function(...)
                                    local l1_r2, l1_r3, l1_r4, l1_r5, l1_r6, l1_r7, l1_r9, l1_r10, l1_r12, l1_r14, l1_r16, l1_r17
                                    local function _cfg_scc_1(_pc)
                                        type _DEOBF_WARNING_4 = nil -- [DEOBF WARNING: irreducible CFG with 9 blocks]
                                        while true do
                                            if _pc == 7 then
                                                l1_r12 = 4
                                                l1_r10 = l1_r2
                                                _pc = 94
                                            elseif _pc == 30 then
                                                l1_r7 = l1_r5
                                                _pc = 143
                                            elseif _pc == 54 then
                                                l1_r3 = l1_r4[1]
                                                l1_r3 = l1_r3 <= 0
                                                l1_r5 = l1_r4[4]
                                                l1_r2 = l1_r4[5] + l1_r3
                                                l1_r6 = not l1_r3
                                                l1_r7 = l1_r2 >= l1_r5
                                                l1_r5 = l1_r2 <= l1_r5
                                                if l1_r3 then
                                                    _pc = 72
                                                else
                                                    _pc = 79
                                                end
                                            elseif _pc == 72 then
                                                if l1_r6 then
                                                    _pc = 167
                                                else
                                                    _pc = 86
                                                end
                                            elseif _pc == 79 then
                                                l1_r7 = l1_r3
                                                if l1_r6 then
                                                    _pc = 167
                                                else
                                                    _pc = 86
                                                end
                                            elseif _pc == 86 then
                                                l1_r5 = l1_r6
                                                if l1_r7 then
                                                    _pc = 143
                                                else
                                                    _pc = 30
                                                end
                                            elseif _pc == 94 then
                                                l1_r2 = l1_r9 % 256
                                                r98 = r98 + 1
                                                l1_r9 = (l1_r9 - l1_r2) / 256
                                                r97[r98] = l1_r2
                                                l1_r12 = 0
                                                _pc = 54
                                            elseif _pc == 143 then
                                                l1_r4[5] = l1_r2
                                                if l1_r7 then
                                                    _pc = 7
                                                else
                                                    return 2, 1
                                                end
                                            else
                                                if l1_r7 then
                                                    _pc = 143
                                                else
                                                    _pc = 30
                                                end
                                            end
                                        end
                                    end
                                    l1_r9, l1_r10 = ...
                                    l1_r12 = 5
                                    while true do
                                        l1_r12 = bit32.bxor(r148, 19080489) == 377426447
                                        if l1_r12 then
                                            l1_r12 = 3
                                            l1_r14 = 1
                                            l1_r16 = 1
                                            if l1_r12 then
                                                if l1_r12 <= 2 then
                                                    if l1_r12 <= 0 then
                                                        _cfg_scc_1(54)
                                                        l1_r12 = 6
                                                        l1_r12 = 1
                                                        l1_r4 = l1_r4[2]
                                                    elseif l1_r12 <= 1 then
                                                    else
                                                        l1_r3 = l1_r16
                                                        l1_r12 = 0
                                                        l1_r4 = {
                                                            l1_r3,
                                                            l1_r4,
                                                            l1_r17,
                                                            l1_r10,
                                                            l1_r14 - l1_r3
                                                        }
                                                        _cfg_scc_1(54)
                                                        l1_r12 = 6
                                                        l1_r12 = 1
                                                        l1_r4 = l1_r4[2]
                                                    end
                                                elseif l1_r12 <= 4 then
                                                    if l1_r12 <= 3 then
                                                        r148 = bit32.bxor(r148, 2465581589)
                                                        l1_r12 = 2
                                                        l1_r3 = l1_r16
                                                        l1_r12 = 0
                                                        l1_r4 = {
                                                            l1_r3,
                                                            l1_r4,
                                                            l1_r17,
                                                            l1_r10,
                                                            l1_r14 - l1_r3
                                                        }
                                                    else
                                                        _cfg_scc_1(94)
                                                        l1_r12 = 6
                                                        l1_r12 = 1
                                                        l1_r4 = l1_r4[2]
                                                    end
                                                    _cfg_scc_1(54)
                                                    l1_r12 = 6
                                                    l1_r12 = 1
                                                    l1_r4 = l1_r4[2]
                                                elseif l1_r12 <= 5 then
                                                    continue
                                                else
                                                    l1_r12 = 1
                                                    l1_r4 = l1_r4[2]
                                                end
                                            else
                                                break
                                            end
                                            return
                                        else
                                            l1_r14 = 1
                                            l1_r16 = 1
                                            if l1_r12 then
                                                if l1_r12 <= 2 then
                                                    if l1_r12 <= 0 then
                                                        _cfg_scc_1(54)
                                                        l1_r12 = 6
                                                        l1_r12 = 1
                                                        l1_r4 = l1_r4[2]
                                                    elseif l1_r12 <= 1 then
                                                    else
                                                        l1_r3 = l1_r16
                                                        l1_r12 = 0
                                                        l1_r4 = {
                                                            l1_r3,
                                                            l1_r4,
                                                            l1_r17,
                                                            l1_r10,
                                                            l1_r14 - l1_r3
                                                        }
                                                        _cfg_scc_1(54)
                                                        l1_r12 = 6
                                                        l1_r12 = 1
                                                        l1_r4 = l1_r4[2]
                                                    end
                                                elseif l1_r12 <= 4 then
                                                    if l1_r12 <= 3 then
                                                        r148 = bit32.bxor(r148, 2465581589)
                                                        l1_r12 = 2
                                                        l1_r3 = l1_r16
                                                        l1_r12 = 0
                                                        l1_r4 = {
                                                            l1_r3,
                                                            l1_r4,
                                                            l1_r17,
                                                            l1_r10,
                                                            l1_r14 - l1_r3
                                                        }
                                                    else
                                                        _cfg_scc_1(94)
                                                        l1_r12 = 6
                                                        l1_r12 = 1
                                                        l1_r4 = l1_r4[2]
                                                    end
                                                    _cfg_scc_1(54)
                                                    l1_r12 = 6
                                                    l1_r12 = 1
                                                    l1_r4 = l1_r4[2]
                                                elseif l1_r12 <= 5 then
                                                    continue
                                                else
                                                    l1_r12 = 1
                                                    l1_r4 = l1_r4[2]
                                                end
                                            else
                                                break
                                            end
                                            return
                                        end
                                    end
                                    l1_r12 = 2
                                    l1_r14 = 1
                                    l1_r16 = 1
                                    l1_r3 = l1_r16
                                    l1_r12 = 0
                                    l1_r4 = {
                                        l1_r3,
                                        l1_r4,
                                        l1_r17,
                                        l1_r10,
                                        l1_r14 - l1_r3
                                    }
                                    _cfg_scc_1(54)
                                    l1_r12 = 6
                                    l1_r12 = 1
                                    l1_r4 = l1_r4[2]
                                end
                                r149 = function(...)
                                    local l1_r1, l1_r2, l1_r3, l1_r4, l1_r5, l1_r6, l1_r7, l1_r8, l1_r9, l1_r10, l1_r11, l1_r12, l1_r14, l1_r15, l1_r17, l1_r18, l1_r28, l1_r29, l1_r31, l1_r32
                                    local function _cfg_scc_1(_pc)
                                        type _DEOBF_WARNING_5 = nil -- [DEOBF WARNING: irreducible CFG with 201 blocks]
                                        while true do
                                            local _deobf_else_4 = false
                                            if _pc <= 1081 then
                                                if _pc <= 521 then
                                                    if _pc <= 230 then
                                                        if _pc <= 107 then
                                                            if _pc == 1 then
                                                                l1_r3 = l1_r1[1]
                                                                l1_r3 = l1_r3 <= 0
                                                                l1_r2 = l1_r1[4] + l1_r3
                                                                l1_r4 = l1_r1[5]
                                                                l1_r5 = not l1_r3
                                                                l1_r6 = l1_r2 >= l1_r4
                                                                l1_r4 = l1_r2 <= l1_r4
                                                                if l1_r3 then
                                                                    _pc = 2080
                                                                else
                                                                    _pc = 221
                                                                end
                                                            elseif _pc == 22 then
                                                                l1_r2 = bit32.bxor(3884644211, 6140951) ~= 280306448
                                                                l1_r8 = 22
                                                                if l1_r2 then
                                                                    _pc = 818
                                                                else
                                                                    _pc = 508
                                                                end
                                                            elseif _pc == 35 then
                                                                if l1_r8 <= 49 then
                                                                    return 2, 199
                                                                else
                                                                    _pc = 174
                                                                end
                                                            elseif _pc == 45 then
                                                                if l1_r8 <= 10 then
                                                                    _pc = 914
                                                                else
                                                                    _pc = 223
                                                                end
                                                            elseif _pc == 51 then
                                                                r98 = l1_r2
                                                                r97[r98] = 154
                                                                l1_r10 = r97
                                                                l1_r11 = r98
                                                                l1_r12 = {}
                                                                l1_r3 = l1_r31 + 165023288
                                                                if l1_r3 ~= 205783157 then
                                                                    _pc = 1094
                                                                else
                                                                    _pc = 1094
                                                                end
                                                            elseif _pc == 67 then
                                                                l1_r5 = l1_r1[2]
                                                                l1_r2 = r98 + 1
                                                                l1_r3 = l1_r31
                                                                if not l1_r9 then
                                                                    _pc = 553
                                                                else
                                                                    _pc = 51
                                                                end
                                                            elseif _pc == 75 then
                                                                if l1_r8 <= 26 then
                                                                    _pc = 1066
                                                                else
                                                                    _pc = 1926
                                                                end
                                                            elseif _pc == 79 then
                                                                l1_r6 = l1_r4
                                                                _pc = 108
                                                            elseif _pc == 82 then
                                                                l1_r6 = l1_r3
                                                                if l1_r5 then
                                                                    _pc = 115
                                                                else
                                                                    _pc = 116
                                                                end
                                                            elseif _pc == 84 then
                                                                l1_r8 = 36
                                                                l1_r12 = l1_r2
                                                                _pc = 1438
                                                            elseif _pc == 89 then
                                                                l1_r8 = 54
                                                                _pc = 1377
                                                            elseif _pc == 107 then
                                                                if l1_r5 then
                                                                    _pc = 115
                                                                else
                                                                    _pc = 116
                                                                end
                                                            else
                                                                _deobf_else_4 = true
                                                            end
                                                        else
                                                            if _pc == 108 then
                                                                l1_r1[3] = l1_r2
                                                                if l1_r6 then
                                                                    _pc = 84
                                                                else
                                                                    _pc = 89
                                                                end
                                                            elseif _pc == 115 then
                                                                if l1_r6 then
                                                                    _pc = 108
                                                                else
                                                                    _pc = 79
                                                                end
                                                            elseif _pc == 116 then
                                                                l1_r4 = l1_r5
                                                                if l1_r6 then
                                                                    _pc = 108
                                                                else
                                                                    _pc = 79
                                                                end
                                                            elseif _pc == 125 then
                                                                if l1_r8 <= 57 then
                                                                    _pc = 67
                                                                else
                                                                    _pc = 1391
                                                                end
                                                            elseif _pc == 132 then
                                                                if l1_r8 <= 2 then
                                                                    _pc = 1249
                                                                else
                                                                    _pc = 1154
                                                                end
                                                            elseif _pc == 146 then
                                                                l1_r8 = 27
                                                                _pc = 1941
                                                            elseif _pc == 151 then
                                                                l1_r8 = 8
                                                                _pc = 877
                                                            elseif _pc == 174 then
                                                                l1_r2 = 1
                                                                l1_r3 = l1_r1[2]
                                                                l1_r15 = {}
                                                                l1_r5 = 1 - l1_r2
                                                                l1_r6 = 32
                                                                l1_r1 = {}
                                                                l1_r1[1] = l1_r2
                                                                l1_r1[2] = l1_r3
                                                                l1_r1[3] = l1_r32
                                                                l1_r1[4] = l1_r5
                                                                l1_r1[5] = l1_r6
                                                                l1_r8 = 53
                                                                l1_r10 = 0
                                                                l1_r11 = 0
                                                                _pc = 1
                                                            elseif _pc == 206 then
                                                                l1_r8 = 43
                                                                l1_r12 = l1_r9
                                                                _pc = 676
                                                            elseif _pc == 213 then
                                                                l1_r8 = 25
                                                                l1_r1 = l1_r1[4]
                                                                _pc = 998
                                                            elseif _pc == 221 then
                                                                l1_r6 = l1_r3
                                                                if l1_r5 then
                                                                    _pc = 1093
                                                                else
                                                                    _pc = 406
                                                                end
                                                            elseif _pc == 223 then
                                                                if l1_r8 <= 12 then
                                                                    return 2, 306
                                                                else
                                                                    _pc = 279
                                                                end
                                                            elseif _pc == 230 then
                                                                l1_r6 = l1_r4
                                                                _pc = 242
                                                            else
                                                                _deobf_else_4 = true
                                                            end
                                                        end
                                                    else
                                                        if _pc <= 406 then
                                                            if _pc == 235 then
                                                                l1_r8 = 16
                                                                _pc = 1654
                                                            elseif _pc == 242 then
                                                                l1_r1[5] = l1_r2
                                                                if l1_r6 then
                                                                    _pc = 249
                                                                else
                                                                    _pc = 235
                                                                end
                                                            elseif _pc == 244 then
                                                                if l1_r5 then
                                                                    _pc = 256
                                                                else
                                                                    _pc = 247
                                                                end
                                                            elseif _pc == 247 then
                                                                l1_r4 = l1_r5
                                                                if l1_r6 then
                                                                    _pc = 242
                                                                else
                                                                    _pc = 230
                                                                end
                                                            elseif _pc == 249 then
                                                                l1_r8 = 9
                                                                l1_r17 = l1_r2
                                                                _pc = 861
                                                            elseif _pc == 256 then
                                                                if l1_r6 then
                                                                    _pc = 242
                                                                else
                                                                    _pc = 230
                                                                end
                                                            elseif _pc == 259 then
                                                                l1_r6 = l1_r3
                                                                if l1_r5 then
                                                                    _pc = 256
                                                                else
                                                                    _pc = 247
                                                                end
                                                            elseif _pc == 279 then
                                                                if l1_r8 <= 13 then
                                                                    _pc = 309
                                                                else
                                                                    return 2, 261
                                                                end
                                                            elseif _pc == 309 then
                                                                l1_r3 = l1_r1[4]
                                                                l1_r3 = l1_r3 <= 0
                                                                l1_r2 = l1_r1[5] + l1_r3
                                                                l1_r4 = l1_r1[3]
                                                                l1_r5 = not l1_r3
                                                                l1_r6 = l1_r2 >= l1_r4
                                                                l1_r4 = l1_r2 <= l1_r4
                                                                if l1_r3 then
                                                                    _pc = 244
                                                                else
                                                                    _pc = 259
                                                                end
                                                            elseif _pc == 394 then
                                                                if l1_r8 <= 59 then
                                                                    return 2, 2065
                                                                else
                                                                    _pc = 213
                                                                end
                                                            elseif _pc == 396 then
                                                                if l1_r8 <= 60 then
                                                                    _pc = 394
                                                                else
                                                                    _pc = 824
                                                                end
                                                            elseif _pc == 406 then
                                                                l1_r4 = l1_r5
                                                                if l1_r6 then
                                                                    _pc = 564
                                                                else
                                                                    _pc = 1384
                                                                end
                                                            else
                                                                _deobf_else_4 = true
                                                            end
                                                        else
                                                            if _pc == 425 then
                                                                l1_r3 = l1_r1[4]
                                                                l1_r3 = l1_r3 <= 0
                                                                l1_r2 = l1_r1[2] + l1_r3
                                                                l1_r4 = l1_r1[1]
                                                                l1_r5 = not l1_r3
                                                                l1_r6 = l1_r2 >= l1_r4
                                                                l1_r4 = l1_r2 <= l1_r4
                                                                if l1_r3 then
                                                                    _pc = 557
                                                                else
                                                                    _pc = 967
                                                                end
                                                            elseif _pc == 434 then
                                                                if l1_r8 <= 51 then
                                                                    _pc = 1108
                                                                else
                                                                    _pc = 425
                                                                end
                                                            elseif _pc == 437 then
                                                                if l1_r8 <= 58 then
                                                                    _pc = 2081
                                                                else
                                                                    _pc = 396
                                                                end
                                                            elseif _pc == 441 then
                                                                l1_r3 = l1_r1[5]
                                                                l1_r4 = l1_r1[2]
                                                                l1_r2 = l1_r1[1] + l1_r3
                                                                l1_r3 = l1_r3 <= 0
                                                                l1_r5 = not l1_r3
                                                                l1_r6 = l1_r2 >= l1_r4
                                                                l1_r4 = l1_r2 <= l1_r4
                                                                if l1_r3 then
                                                                    _pc = 1905
                                                                else
                                                                    _pc = 2061
                                                                end
                                                            elseif _pc == 455 then
                                                                if l1_r8 <= 22 then
                                                                    _pc = 1103
                                                                else
                                                                    _pc = 75
                                                                end
                                                            elseif _pc == 463 then
                                                                l1_r8 = 38
                                                                _pc = 1474
                                                            elseif _pc == 467 then
                                                                l1_r8 = 18
                                                                l1_r15 = l1_r2
                                                                _pc = 1680
                                                            elseif _pc == 479 then
                                                                l1_r1[1] = l1_r2
                                                                if l1_r6 then
                                                                    _pc = 467
                                                                else
                                                                    _pc = 463
                                                                end
                                                            elseif _pc == 491 then
                                                                l1_r4 = l1_r5
                                                                if l1_r6 then
                                                                    _pc = 1380
                                                                else
                                                                    _pc = 550
                                                                end
                                                            elseif _pc == 497 then
                                                                l1_r8 = 10
                                                                l1_r17 = l1_r2
                                                                _pc = 899
                                                            elseif _pc == 508 then
                                                                l1_r8 = l1_r2
                                                                _pc = 818
                                                            elseif _pc == 515 then
                                                                if l1_r8 <= 14 then
                                                                    _pc = 979
                                                                else
                                                                    _pc = 455
                                                                end
                                                            elseif _pc == 521 then
                                                                l1_r8 = 51
                                                                l1_r12 = 256
                                                                _pc = 1108
                                                            else
                                                                _deobf_else_4 = true
                                                            end
                                                        end
                                                    end
                                                else
                                                    if _pc <= 793 then
                                                        if _pc <= 595 then
                                                            if _pc == 531 then
                                                                if l1_r8 <= 53 then
                                                                    _pc = 1
                                                                else
                                                                    _pc = 1377
                                                                end
                                                            elseif _pc == 539 then
                                                                l1_r8 = 40
                                                                l1_r17 = 256
                                                                _pc = 793
                                                            elseif _pc == 546 then
                                                                l1_r6 = l1_r4
                                                                _pc = 479
                                                            elseif _pc == 549 then
                                                                if l1_r6 then
                                                                    _pc = 479
                                                                else
                                                                    _pc = 546
                                                                end
                                                            elseif _pc == 550 then
                                                                l1_r6 = l1_r4
                                                                _pc = 1380
                                                            elseif _pc == 553 then
                                                                l1_r8 = 60
                                                                _pc = 213
                                                            elseif _pc == 557 then
                                                                if l1_r5 then
                                                                    _pc = 817
                                                                else
                                                                    _pc = 491
                                                                end
                                                            elseif _pc == 562 then
                                                                if l1_r8 <= 50 then
                                                                    _pc = 1389
                                                                else
                                                                    _pc = 1910
                                                                end
                                                            elseif _pc == 564 then
                                                                l1_r1[4] = l1_r2
                                                                if l1_r6 then
                                                                    return 2, 1399
                                                                else
                                                                    _pc = 151
                                                                end
                                                            elseif _pc == 569 then
                                                                if l1_r5 then
                                                                    _pc = 595
                                                                else
                                                                    _pc = 734
                                                                end
                                                            elseif _pc == 587 then
                                                                if l1_r8 <= 40 then
                                                                    _pc = 710
                                                                else
                                                                    return 2, 754
                                                                end
                                                            elseif _pc == 595 then
                                                                if l1_r6 then
                                                                    _pc = 762
                                                                else
                                                                    _pc = 731
                                                                end
                                                            else
                                                                _deobf_else_4 = true
                                                            end
                                                        else
                                                            if _pc == 636 then
                                                                l1_r11[l1_r12] = l1_r12
                                                                l1_r8 = 2
                                                                _pc = 1143
                                                            elseif _pc == 670 then
                                                                l1_r9 = l1_r9 + 1
                                                                l1_r14[l1_r9] = r39[l1_r11]
                                                                l1_r8 = 19
                                                                _pc = 1826
                                                            elseif _pc == 676 then
                                                                l1_r6 = 1
                                                                l1_r4 = -l1_r6
                                                                l1_r3 = l1_r12 - 1
                                                                l1_r2 = {}
                                                                l1_r7 = l1_r32
                                                                l1_r5 = l1_r1
                                                                l1_r2[1] = l1_r3
                                                                l1_r2[2] = l1_r4
                                                                l1_r2[3] = l1_r5
                                                                l1_r2[4] = l1_r6
                                                                l1_r2[5] = l1_r7
                                                                l1_r8 = 52
                                                                l1_r12 = 0
                                                                l1_r1 = l1_r2
                                                                _pc = 425
                                                            elseif _pc == 686 then
                                                                if l1_r8 <= 45 then
                                                                    _pc = 670
                                                                else
                                                                    _pc = 636
                                                                end
                                                            elseif _pc == 688 then
                                                                if l1_r8 <= 43 then
                                                                    _pc = 676
                                                                else
                                                                    return 2, 640
                                                                end
                                                            elseif _pc == 710 then
                                                                if l1_r8 <= 39 then
                                                                    return 2, 764
                                                                else
                                                                    _pc = 793
                                                                end
                                                            elseif _pc == 727 then
                                                                l1_r8 = 1
                                                                l1_r17 = l1_r2
                                                                _pc = 1369
                                                            elseif _pc == 731 then
                                                                l1_r6 = l1_r4
                                                                _pc = 762
                                                            elseif _pc == 734 then
                                                                l1_r4 = l1_r5
                                                                if l1_r6 then
                                                                    _pc = 762
                                                                else
                                                                    _pc = 731
                                                                end
                                                            elseif _pc == 750 then
                                                                l1_r6 = l1_r3
                                                                if l1_r5 then
                                                                    _pc = 595
                                                                else
                                                                    _pc = 734
                                                                end
                                                            elseif _pc == 752 then
                                                                if l1_r8 <= 42 then
                                                                    _pc = 587
                                                                else
                                                                    _pc = 802
                                                                end
                                                            elseif _pc == 762 then
                                                                l1_r1[4] = l1_r2
                                                                if l1_r6 then
                                                                    _pc = 727
                                                                else
                                                                    _pc = 805
                                                                end
                                                            elseif _pc == 793 then
                                                                l1_r3 = l1_r1[5]
                                                                l1_r3 = l1_r3 <= 0
                                                                l1_r2 = l1_r1[4] + l1_r3
                                                                l1_r4 = l1_r1[3]
                                                                l1_r5 = not l1_r3
                                                                l1_r6 = l1_r2 >= l1_r4
                                                                l1_r4 = l1_r2 <= l1_r4
                                                                if l1_r3 then
                                                                    _pc = 569
                                                                else
                                                                    _pc = 750
                                                                end
                                                            else
                                                                _deobf_else_4 = true
                                                            end
                                                        end
                                                    else
                                                        if _pc <= 877 then
                                                            if _pc == 802 then
                                                                if l1_r8 <= 44 then
                                                                    _pc = 688
                                                                else
                                                                    _pc = 686
                                                                end
                                                            elseif _pc == 805 then
                                                                l1_r8 = 50
                                                                _pc = 174
                                                            elseif _pc == 817 then
                                                                if l1_r6 then
                                                                    _pc = 1380
                                                                else
                                                                    _pc = 550
                                                                end
                                                            elseif _pc == 818 then
                                                                l1_r17 = 256
                                                                if l1_r8 then
                                                                    _pc = 2050
                                                                else
                                                                    _pc = 539
                                                                end
                                                            elseif _pc == 822 then
                                                                if l1_r8 <= 54 then
                                                                    _pc = 562
                                                                else
                                                                    _pc = 437
                                                                end
                                                            elseif _pc == 824 then
                                                                if l1_r8 <= 61 then
                                                                    return 2, 835
                                                                else
                                                                    _pc = 441
                                                                end
                                                            elseif _pc == 855 then
                                                                if l1_r8 <= 55 then
                                                                    return 2, 848
                                                                else
                                                                    _pc = 22
                                                                end
                                                            elseif _pc == 857 then
                                                                if l1_r8 <= 7 then
                                                                    _pc = 938
                                                                else
                                                                    _pc = 877
                                                                end
                                                            elseif _pc == 861 then
                                                                l1_r12[l1_r17] = l1_r17
                                                                l1_r8 = 13
                                                                _pc = 309
                                                            elseif _pc == 866 then
                                                                if l1_r8 <= 9 then
                                                                    _pc = 861
                                                                else
                                                                    _pc = 899
                                                                end
                                                            elseif _pc == 868 then
                                                                if l1_r8 <= 14 then
                                                                    _pc = 979
                                                                else
                                                                    _pc = 455
                                                                end
                                                            elseif _pc == 877 then
                                                                l1_r5 = l1_r1[2]
                                                                r97[r98] = 0
                                                                r98 = r98 - 1
                                                                l1_r4 = r94
                                                                l1_r2 = 1
                                                                l1_r1 = {
                                                                    l1_r2,
                                                                    l1_r32,
                                                                    l1_r4,
                                                                    l1_r5,
                                                                    1 - l1_r2
                                                                }
                                                                l1_r8 = 19
                                                                l1_r10 = 32
                                                                if l1_r8 <= 30 then
                                                                    _pc = 868
                                                                else
                                                                    _pc = 1115
                                                                end
                                                            else
                                                                _deobf_else_4 = true
                                                            end
                                                        else
                                                            if _pc == 899 then
                                                                l1_r2 = bit32.band(l1_r17, 255)
                                                                l1_r3 = l1_r12 + l1_r11[l1_r2] + l1_r14[l1_r17 % l1_r9 + 1]
                                                                l1_r12 = bit32.band(l1_r3, 255)
                                                                l1_r4 = l1_r11[l1_r2]
                                                                l1_r11[l1_r2] = l1_r11[l1_r12]
                                                                l1_r11[l1_r12] = l1_r4
                                                                l1_r8 = 52
                                                                _pc = 425
                                                            elseif _pc == 914 then
                                                                if l1_r8 <= 8 then
                                                                    _pc = 857
                                                                else
                                                                    _pc = 866
                                                                end
                                                            elseif _pc == 938 then
                                                                l1_r4 = 1
                                                                l1_r3 = l1_r1[3]
                                                                l1_r14 = {}
                                                                l1_r5 = 1 - l1_r4
                                                                l1_r6 = 32
                                                                l1_r8 = 5
                                                                l1_r1 = {
                                                                    l1_r32,
                                                                    l1_r3,
                                                                    l1_r4,
                                                                    l1_r5,
                                                                    l1_r6
                                                                }
                                                                l1_r10 = 0
                                                                l1_r12 = 0
                                                                _pc = 1264
                                                            elseif _pc == 963 then
                                                                if l1_r8 <= 47 then
                                                                    return 2, 160
                                                                else
                                                                    _pc = 521
                                                                end
                                                            elseif _pc == 967 then
                                                                l1_r6 = l1_r3
                                                                if l1_r5 then
                                                                    _pc = 817
                                                                else
                                                                    _pc = 491
                                                                end
                                                            elseif _pc == 979 then
                                                                if l1_r8 <= 6 then
                                                                    _pc = 132
                                                                else
                                                                    _pc = 45
                                                                end
                                                            elseif _pc == 998 then
                                                                l1_r5 = 1
                                                                l1_r4 = 1 - l1_r5
                                                                l1_r6 = r95
                                                                l1_r2 = {}
                                                                l1_r3 = l1_r32
                                                                l1_r2[1] = l1_r3
                                                                l1_r2[2] = l1_r4
                                                                l1_r2[3] = l1_r5
                                                                l1_r2[4] = l1_r6
                                                                l1_r2[5] = l1_r1
                                                                l1_r8 = 21
                                                                l1_r1 = l1_r2
                                                                _pc = 1765
                                                            elseif _pc == 1006 then
                                                                l1_r8 = 15
                                                                l1_r1 = l1_r1[5]
                                                                _pc = 1657
                                                            elseif _pc == 1019 then
                                                                if bit32.band(4322262540, 4294967295) == 27295244 then
                                                                    _pc = 1068
                                                                else
                                                                    _pc = 979
                                                                end
                                                            elseif _pc == 1066 then
                                                                if l1_r8 <= 24 then
                                                                    _pc = 1079
                                                                else
                                                                    _pc = 1089
                                                                end
                                                            elseif _pc == 1068 then
                                                                l1_r7 = 1
                                                                l1_r2 = {
                                                                    l1_r32,
                                                                    l1_r1,
                                                                    l1_r15 - 1,
                                                                    -l1_r7,
                                                                    l1_r7
                                                                }
                                                                l1_r8 = 40
                                                                l1_r15 = 0
                                                                l1_r1 = l1_r2
                                                                if l1_r8 <= 30 then
                                                                    _pc = 1081
                                                                else
                                                                    _pc = 1115
                                                                end
                                                            elseif _pc == 1079 then
                                                                if l1_r8 <= 23 then
                                                                    _pc = 1019
                                                                else
                                                                    return 2, 1044
                                                                end
                                                            elseif _pc == 1081 then
                                                                if l1_r8 <= 14 then
                                                                    _pc = 979
                                                                else
                                                                    _pc = 455
                                                                end
                                                            else
                                                                _deobf_else_4 = true
                                                            end
                                                        end
                                                    end
                                                end
                                            else
                                                if _pc <= 1538 then
                                                    if _pc <= 1323 then
                                                        if _pc <= 1177 then
                                                            if _pc == 1089 then
                                                                if l1_r8 <= 25 then
                                                                    _pc = 998
                                                                else
                                                                    _pc = 1006
                                                                end
                                                            elseif _pc == 1093 then
                                                                if l1_r6 then
                                                                    _pc = 564
                                                                else
                                                                    _pc = 1384
                                                                end
                                                            elseif _pc == 1094 then
                                                                l1_r6 = 1
                                                                l1_r1 = {
                                                                    -l1_r6,
                                                                    255,
                                                                    l1_r32,
                                                                    l1_r5,
                                                                    l1_r6
                                                                }
                                                                l1_r8 = 62
                                                                l1_r9 = 32
                                                                _pc = 441
                                                            elseif _pc == 1103 then
                                                                if l1_r8 <= 18 then
                                                                    _pc = 1883
                                                                else
                                                                    _pc = 1784
                                                                end
                                                            elseif _pc == 1108 then
                                                                l1_r7 = 1
                                                                l1_r4 = -l1_r7
                                                                l1_r3 = l1_r12 - 1
                                                                l1_r2 = {}
                                                                l1_r2[1] = l1_r3
                                                                l1_r2[2] = l1_r4
                                                                l1_r2[3] = l1_r1
                                                                l1_r2[4] = l1_r32
                                                                l1_r2[5] = l1_r7
                                                                l1_r8 = 33
                                                                l1_r12 = 0
                                                                l1_r1 = l1_r2
                                                                if l1_r8 <= 30 then
                                                                    _pc = 515
                                                                else
                                                                    _pc = 1115
                                                                end
                                                            elseif _pc == 1115 then
                                                                if l1_r8 <= 46 then
                                                                    _pc = 1912
                                                                else
                                                                    _pc = 822
                                                                end
                                                            elseif _pc == 1127 then
                                                                l1_r4 = l1_r5
                                                                if l1_r6 then
                                                                    _pc = 1232
                                                                else
                                                                    _pc = 1323
                                                                end
                                                            elseif _pc == 1143 then
                                                                l1_r3 = l1_r1[2]
                                                                l1_r3 = l1_r3 <= 0
                                                                l1_r2 = l1_r1[1] + l1_r3
                                                                l1_r4 = l1_r1[5]
                                                                l1_r5 = not l1_r3
                                                                l1_r6 = l1_r2 >= l1_r4
                                                                l1_r4 = l1_r2 <= l1_r4
                                                                if l1_r3 then
                                                                    _pc = 1192
                                                                else
                                                                    _pc = 1193
                                                                end
                                                            elseif _pc == 1154 then
                                                                if l1_r8 <= 4 then
                                                                    return 2, 1351
                                                                else
                                                                    _pc = 1333
                                                                end
                                                            elseif _pc == 1164 then
                                                                l1_r8 = 46
                                                                l1_r12 = l1_r2
                                                                _pc = 636
                                                            elseif _pc == 1169 then
                                                                if l1_r6 then
                                                                    _pc = 1177
                                                                else
                                                                    _pc = 1179
                                                                end
                                                            elseif _pc == 1177 then
                                                                l1_r1[1] = l1_r2
                                                                if l1_r6 then
                                                                    _pc = 1164
                                                                else
                                                                    _pc = 1182
                                                                end
                                                            else
                                                                _deobf_else_4 = true
                                                            end
                                                        else
                                                            if _pc == 1179 then
                                                                l1_r6 = l1_r4
                                                                _pc = 1177
                                                            elseif _pc == 1182 then
                                                                l1_r8 = 6
                                                                _pc = 1209
                                                            elseif _pc == 1185 then
                                                                l1_r4 = l1_r5
                                                                if l1_r6 then
                                                                    _pc = 1177
                                                                else
                                                                    _pc = 1179
                                                                end
                                                            elseif _pc == 1192 then
                                                                if l1_r5 then
                                                                    _pc = 1169
                                                                else
                                                                    _pc = 1185
                                                                end
                                                            elseif _pc == 1193 then
                                                                l1_r6 = l1_r3
                                                                if l1_r5 then
                                                                    _pc = 1169
                                                                else
                                                                    _pc = 1185
                                                                end
                                                            elseif _pc == 1209 then
                                                                l1_r1 = l1_r1[3]
                                                                if l1_r10 < 256 then
                                                                    _pc = 1366
                                                                else
                                                                    _pc = 1336
                                                                end
                                                            elseif _pc == 1229 then
                                                                l1_r8 = 57
                                                                _pc = 67
                                                            elseif _pc == 1232 then
                                                                l1_r1[4] = l1_r2
                                                                if l1_r6 then
                                                                    return 2, 1347
                                                                else
                                                                    _pc = 1229
                                                                end
                                                            elseif _pc == 1249 then
                                                                if l1_r8 <= 0 then
                                                                    return 2, 1234
                                                                else
                                                                    _pc = 1331
                                                                end
                                                            elseif _pc == 1257 then
                                                                if l1_r5 then
                                                                    _pc = 1335
                                                                else
                                                                    _pc = 1127
                                                                end
                                                            elseif _pc == 1260 then
                                                                l1_r6 = l1_r3
                                                                if l1_r5 then
                                                                    _pc = 1335
                                                                else
                                                                    _pc = 1127
                                                                end
                                                            elseif _pc == 1264 then
                                                                l1_r3 = l1_r1[3]
                                                                l1_r3 = l1_r3 <= 0
                                                                l1_r2 = l1_r1[4] + l1_r3
                                                                l1_r4 = l1_r1[5]
                                                                l1_r5 = not l1_r3
                                                                l1_r6 = l1_r2 >= l1_r4
                                                                l1_r4 = l1_r2 <= l1_r4
                                                                if l1_r3 then
                                                                    _pc = 1257
                                                                else
                                                                    _pc = 1260
                                                                end
                                                            elseif _pc == 1323 then
                                                                l1_r6 = l1_r4
                                                                _pc = 1232
                                                            else
                                                                _deobf_else_4 = true
                                                            end
                                                        end
                                                    else
                                                        if _pc <= 1438 then
                                                            if _pc == 1331 then
                                                                if l1_r8 <= 1 then
                                                                    _pc = 1369
                                                                else
                                                                    _pc = 1143
                                                                end
                                                            elseif _pc == 1333 then
                                                                if l1_r8 <= 5 then
                                                                    _pc = 1264
                                                                else
                                                                    _pc = 1209
                                                                end
                                                            elseif _pc == 1335 then
                                                                if l1_r6 then
                                                                    _pc = 1232
                                                                else
                                                                    _pc = 1323
                                                                end
                                                            elseif _pc == 1336 then
                                                                l1_r8 = 51
                                                                l1_r12 = l1_r10
                                                                _pc = 1108
                                                            elseif _pc == 1366 then
                                                                l1_r8 = 48
                                                                _pc = 521
                                                            elseif _pc == 1369 then
                                                                l1_r2 = bit32.band(l1_r17, 255)
                                                                l1_r3 = l1_r15 + l1_r12[l1_r2]
                                                                l1_r4 = l1_r10[l1_r17 % l1_r11 + 1]
                                                                l1_r15 = bit32.band(l1_r3 + l1_r4, 255)
                                                                l1_r4 = l1_r12[l1_r2]
                                                                l1_r12[l1_r2] = l1_r12[l1_r15]
                                                                l1_r12[l1_r15] = l1_r4
                                                                l1_r8 = 40
                                                                _pc = 793
                                                            elseif _pc == 1377 then
                                                                l1_r1 = l1_r1[4]
                                                                if l1_r9 < 256 then
                                                                    return 2, 12
                                                                else
                                                                    _pc = 206
                                                                end
                                                            elseif _pc == 1380 then
                                                                l1_r1[2] = l1_r2
                                                                if l1_r6 then
                                                                    _pc = 497
                                                                else
                                                                    _pc = 146
                                                                end
                                                            elseif _pc == 1384 then
                                                                l1_r6 = l1_r4
                                                                _pc = 564
                                                            elseif _pc == 1389 then
                                                                if l1_r8 <= 48 then
                                                                    _pc = 963
                                                                else
                                                                    _pc = 35
                                                                end
                                                            elseif _pc == 1391 then
                                                                l1_r3 = l1_r1[5]
                                                                l1_r4 = l1_r1[1]
                                                                l1_r2 = l1_r1[3] + l1_r3
                                                                l1_r3 = l1_r3 <= 0
                                                                l1_r5 = not l1_r3
                                                                l1_r6 = l1_r2 >= l1_r4
                                                                l1_r4 = l1_r2 <= l1_r4
                                                                if l1_r3 then
                                                                    _pc = 107
                                                                else
                                                                    _pc = 82
                                                                end
                                                            elseif _pc == 1438 then
                                                                l1_r11[l1_r12] = l1_r12
                                                                l1_r8 = 58
                                                                _pc = 1391
                                                            else
                                                                _deobf_else_4 = true
                                                            end
                                                        else
                                                            if _pc == 1460 then
                                                                l1_r8 = 23
                                                                l1_r15 = l1_r11
                                                                _pc = 1019
                                                            elseif _pc == 1471 then
                                                                l1_r8 = 32
                                                                _pc = 1547
                                                            elseif _pc == 1474 then
                                                                l1_r1 = l1_r1[4]
                                                                if l1_r11 < 256 then
                                                                    _pc = 1471
                                                                else
                                                                    _pc = 1460
                                                                end
                                                            elseif _pc == 1487 then
                                                                l1_r4 = l1_r5
                                                                if l1_r6 then
                                                                    _pc = 1647
                                                                else
                                                                    _pc = 1640
                                                                end
                                                            elseif _pc == 1491 then
                                                                if l1_r8 <= 36 then
                                                                    _pc = 1500
                                                                else
                                                                    _pc = 1617
                                                                end
                                                            elseif _pc == 1498 then
                                                                if l1_r8 <= 32 then
                                                                    _pc = 1506
                                                                else
                                                                    _pc = 1543
                                                                end
                                                            elseif _pc == 1500 then
                                                                if l1_r8 <= 35 then
                                                                    return 2, 1448
                                                                else
                                                                    _pc = 1438
                                                                end
                                                            elseif _pc == 1503 then
                                                                l1_r8 = 7
                                                                _pc = 938
                                                            elseif _pc == 1506 then
                                                                if l1_r8 <= 31 then
                                                                    return 2, 1534
                                                                else
                                                                    _pc = 1547
                                                                end
                                                            elseif _pc == 1508 then
                                                                if l1_r6 then
                                                                    _pc = 1647
                                                                else
                                                                    _pc = 1640
                                                                end
                                                            elseif _pc == 1528 then
                                                                if l1_r8 <= 34 then
                                                                    _pc = 1498
                                                                else
                                                                    _pc = 1491
                                                                end
                                                            elseif _pc == 1530 then
                                                                l1_r6 = l1_r3
                                                                if l1_r5 then
                                                                    _pc = 1508
                                                                else
                                                                    _pc = 1487
                                                                end
                                                            elseif _pc == 1538 then
                                                                l1_r8 = 30
                                                                l1_r14 = l1_r2
                                                                _pc = 2017
                                                            else
                                                                _deobf_else_4 = true
                                                            end
                                                        end
                                                    end
                                                else
                                                    if _pc <= 1784 then
                                                        if _pc <= 1680 then
                                                            if _pc == 1543 then
                                                                if l1_r8 <= 33 then
                                                                    _pc = 1627
                                                                else
                                                                    return 2, 1516
                                                                end
                                                            elseif _pc == 1547 then
                                                                l1_r8 = 23
                                                                l1_r15 = 256
                                                                _pc = 1019
                                                            elseif _pc == 1617 then
                                                                if l1_r8 <= 37 then
                                                                    return 2, 1574
                                                                else
                                                                    _pc = 1474
                                                                end
                                                            elseif _pc == 1627 then
                                                                l1_r3 = l1_r1[5]
                                                                l1_r4 = l1_r1[1]
                                                                l1_r2 = l1_r1[2] + l1_r3
                                                                l1_r3 = l1_r3 <= 0
                                                                l1_r5 = not l1_r3
                                                                l1_r6 = l1_r2 >= l1_r4
                                                                l1_r4 = l1_r2 <= l1_r4
                                                                if l1_r3 then
                                                                    _pc = 1636
                                                                else
                                                                    _pc = 1530
                                                                end
                                                            elseif _pc == 1636 then
                                                                if l1_r5 then
                                                                    _pc = 1508
                                                                else
                                                                    _pc = 1487
                                                                end
                                                            elseif _pc == 1640 then
                                                                l1_r6 = l1_r4
                                                                _pc = 1647
                                                            elseif _pc == 1647 then
                                                                l1_r1[2] = l1_r2
                                                                if l1_r6 then
                                                                    _pc = 1538
                                                                else
                                                                    _pc = 1503
                                                                end
                                                            elseif _pc == 1654 then
                                                                l1_r1 = l1_r1[2]
                                                                if l1_r10 < 256 then
                                                                    _pc = 1818
                                                                else
                                                                    return 2, 1687
                                                                end
                                                            elseif _pc == 1657 then
                                                                l1_r7 = 1
                                                                l1_r11 = {}
                                                                l1_r2 = {
                                                                    255,
                                                                    l1_r32,
                                                                    -l1_r7,
                                                                    l1_r1,
                                                                    l1_r7
                                                                }
                                                                l1_r8 = 58
                                                                l1_r1 = l1_r2
                                                                if l1_r8 <= 30 then
                                                                    _pc = 1698
                                                                else
                                                                    _pc = 1115
                                                                end
                                                            elseif _pc == 1669 then
                                                                if l1_r5 then
                                                                    _pc = 1781
                                                                else
                                                                    _pc = 1782
                                                                end
                                                            elseif _pc == 1672 then
                                                                if l1_r8 <= 21 then
                                                                    _pc = 1765
                                                                else
                                                                    return 2, 1743
                                                                end
                                                            elseif _pc == 1680 then
                                                                l1_r12[l1_r15] = l1_r15
                                                                l1_r8 = 62
                                                                _pc = 441
                                                            else
                                                                _deobf_else_4 = true
                                                            end
                                                        else
                                                            if _pc == 1698 then
                                                                if l1_r8 <= 14 then
                                                                    _pc = 979
                                                                else
                                                                    _pc = 455
                                                                end
                                                            elseif _pc == 1712 then
                                                                if l1_r6 then
                                                                    _pc = 1715
                                                                else
                                                                    _pc = 1778
                                                                end
                                                            elseif _pc == 1715 then
                                                                l1_r1[2] = l1_r2
                                                                if l1_r6 then
                                                                    _pc = 1739
                                                                else
                                                                    _pc = 1762
                                                                end
                                                            elseif _pc == 1728 then
                                                                l1_r4 = l1_r5
                                                                if l1_r6 then
                                                                    _pc = 1715
                                                                else
                                                                    _pc = 1778
                                                                end
                                                            elseif _pc == 1739 then
                                                                l1_r8 = 29
                                                                l1_r11 = l1_r2
                                                                _pc = 1980
                                                            elseif _pc == 1748 then
                                                                l1_r6 = l1_r3
                                                                if l1_r5 then
                                                                    _pc = 1712
                                                                else
                                                                    _pc = 1728
                                                                end
                                                            elseif _pc == 1750 then
                                                                if l1_r5 then
                                                                    _pc = 1712
                                                                else
                                                                    _pc = 1728
                                                                end
                                                            elseif _pc == 1762 then
                                                                l1_r8 = 26
                                                                _pc = 1006
                                                            elseif _pc == 1765 then
                                                                l1_r3 = l1_r1[3]
                                                                l1_r4 = l1_r1[4]
                                                                l1_r2 = l1_r1[2] + l1_r3
                                                                l1_r3 = l1_r3 <= 0
                                                                l1_r5 = not l1_r3
                                                                l1_r6 = l1_r2 >= l1_r4
                                                                l1_r4 = l1_r2 <= l1_r4
                                                                if l1_r3 then
                                                                    _pc = 1750
                                                                else
                                                                    _pc = 1748
                                                                end
                                                            elseif _pc == 1778 then
                                                                l1_r6 = l1_r4
                                                                _pc = 1715
                                                            elseif _pc == 1781 then
                                                                if l1_r6 then
                                                                    _pc = 1816
                                                                else
                                                                    _pc = 1835
                                                                end
                                                            elseif _pc == 1782 then
                                                                l1_r4 = l1_r5
                                                                if l1_r6 then
                                                                    _pc = 1816
                                                                else
                                                                    _pc = 1835
                                                                end
                                                            elseif _pc == 1784 then
                                                                if l1_r8 <= 20 then
                                                                    _pc = 1806
                                                                else
                                                                    _pc = 1672
                                                                end
                                                            else
                                                                _deobf_else_4 = true
                                                            end
                                                        end
                                                    else
                                                        if _pc <= 1906 then
                                                            if _pc == 1806 then
                                                                if l1_r8 <= 19 then
                                                                    _pc = 1826
                                                                else
                                                                    return 2, 1875
                                                                end
                                                            elseif _pc == 1816 then
                                                                l1_r1[5] = l1_r2
                                                                if l1_r6 then
                                                                    _pc = 1821
                                                                else
                                                                    _pc = 553
                                                                end
                                                            elseif _pc == 1818 then
                                                                l1_r8 = 56
                                                                _pc = 22
                                                            elseif _pc == 1821 then
                                                                l1_r8 = 45
                                                                l1_r11 = l1_r2
                                                                _pc = 670
                                                            elseif _pc == 1826 then
                                                                l1_r3 = l1_r1[1]
                                                                l1_r4 = l1_r1[3]
                                                                l1_r2 = l1_r1[5] + l1_r3
                                                                l1_r3 = l1_r3 <= 0
                                                                l1_r5 = not l1_r3
                                                                l1_r6 = l1_r2 >= l1_r4
                                                                l1_r4 = l1_r2 <= l1_r4
                                                                if l1_r3 then
                                                                    _pc = 1669
                                                                else
                                                                    _pc = 1833
                                                                end
                                                            elseif _pc == 1833 then
                                                                l1_r6 = l1_r3
                                                                if l1_r5 then
                                                                    _pc = 1781
                                                                else
                                                                    _pc = 1782
                                                                end
                                                            elseif _pc == 1835 then
                                                                l1_r6 = l1_r4
                                                                _pc = 1816
                                                            elseif _pc == 1864 then
                                                                if l1_r8 <= 17 then
                                                                    return 2, 1850
                                                                else
                                                                    _pc = 1680
                                                                end
                                                            elseif _pc == 1883 then
                                                                if l1_r8 <= 16 then
                                                                    _pc = 1893
                                                                else
                                                                    _pc = 1864
                                                                end
                                                            elseif _pc == 1893 then
                                                                if l1_r8 <= 15 then
                                                                    _pc = 1657
                                                                else
                                                                    _pc = 1654
                                                                end
                                                            elseif _pc == 1905 then
                                                                if l1_r5 then
                                                                    _pc = 549
                                                                else
                                                                    _pc = 1906
                                                                end
                                                            elseif _pc == 1906 then
                                                                l1_r4 = l1_r5
                                                                if l1_r6 then
                                                                    _pc = 479
                                                                else
                                                                    _pc = 546
                                                                end
                                                            else
                                                                _deobf_else_4 = true
                                                            end
                                                        else
                                                            if _pc == 1910 then
                                                                if l1_r8 <= 52 then
                                                                    _pc = 434
                                                                else
                                                                    _pc = 531
                                                                end
                                                            elseif _pc == 1912 then
                                                                if l1_r8 <= 38 then
                                                                    _pc = 1528
                                                                else
                                                                    _pc = 752
                                                                end
                                                            elseif _pc == 1926 then
                                                                if l1_r8 <= 28 then
                                                                    _pc = 1935
                                                                else
                                                                    _pc = 1966
                                                                end
                                                            elseif _pc == 1935 then
                                                                if l1_r8 <= 27 then
                                                                    _pc = 1941
                                                                else
                                                                    _pc = 1991
                                                                end
                                                            elseif _pc == 1941 then
                                                                l1_r5 = 1
                                                                l1_r3 = l1_r1[3]
                                                                l1_r12 = {}
                                                                l1_r6 = -l1_r5
                                                                l1_r4 = 255
                                                                l1_r8 = 13
                                                                l1_r1 = {
                                                                    l1_r32,
                                                                    l1_r3,
                                                                    l1_r4,
                                                                    l1_r5,
                                                                    l1_r6
                                                                }
                                                                _pc = 309
                                                            elseif _pc == 1966 then
                                                                if l1_r8 <= 29 then
                                                                    _pc = 1980
                                                                else
                                                                    _pc = 2017
                                                                end
                                                            elseif _pc == 1980 then
                                                                l1_r10 = l1_r10 + 1
                                                                l1_r15[l1_r10] = r58[l1_r11]
                                                                l1_r8 = 21
                                                                _pc = 1765
                                                            elseif _pc == 1991 then
                                                                l1_r9 = r97
                                                                l1_r10 = r98
                                                                l1_r11 = {}
                                                                l1_r4 = 1
                                                                l1_r3 = -l1_r4
                                                                l1_r7 = 255
                                                                l1_r2 = {}
                                                                l1_r6 = l1_r32
                                                                l1_r2[1] = l1_r3
                                                                l1_r2[2] = l1_r4
                                                                l1_r2[3] = l1_r1
                                                                l1_r2[4] = l1_r6
                                                                l1_r2[5] = l1_r7
                                                                l1_r8 = 2
                                                                l1_r1 = l1_r2
                                                                _pc = 1143
                                                            elseif _pc == 2017 then
                                                                l1_r2 = bit32.band(l1_r14, 255)
                                                                l1_r3 = l1_r12 + l1_r11[l1_r2]
                                                                l1_r4 = l1_r9[l1_r14 % l1_r10 + 1]
                                                                l1_r12 = bit32.band(l1_r3 + l1_r4, 255)
                                                                l1_r4 = l1_r11[l1_r2]
                                                                l1_r11[l1_r2] = l1_r11[l1_r12]
                                                                l1_r11[l1_r12] = l1_r4
                                                                l1_r8 = 33
                                                                _pc = 1627
                                                            elseif _pc == 2050 then
                                                                if l1_r8 <= 30 then
                                                                    _pc = 2052
                                                                else
                                                                    _pc = 1115
                                                                end
                                                            elseif _pc == 2052 then
                                                                if l1_r8 <= 14 then
                                                                    _pc = 979
                                                                else
                                                                    _pc = 455
                                                                end
                                                            elseif _pc == 2061 then
                                                                l1_r6 = l1_r3
                                                                if l1_r5 then
                                                                    _pc = 549
                                                                else
                                                                    _pc = 1906
                                                                end
                                                            elseif _pc == 2080 then
                                                                if l1_r5 then
                                                                    _pc = 1093
                                                                else
                                                                    _pc = 406
                                                                end
                                                            else
                                                                _deobf_else_4 = true
                                                            end
                                                        end
                                                    end
                                                end
                                            end
                                            if _deobf_else_4 then
                                                if l1_r8 <= 56 then
                                                    _pc = 855
                                                else
                                                    _pc = 125
                                                end
                                            end
                                        end
                                    end
                                    l1_r31 = ...
                                    l1_r8 = 28
                                    l1_r9 = l1_r5
                                    l1_r10 = l1_r18
                                    l1_r11 = l1_r29
                                    l1_r12 = l1_r18
                                    l1_r14 = l1_r29
                                    l1_r15 = l1_r7
                                    l1_r17 = l1_r7
                                    l1_r18 = l1_r28
                                    if l1_r8 <= 30 then
                                        if l1_r8 <= 14 then
                                            _cfg_scc_1(979)
                                            type _DEOBF_WARNING_2 = nil -- [DEOBF WARNING: irreducible CFG with 9 blocks at pc=199]
                                            local _pc = 199
                                            while true do
                                                if _pc == 199 then
                                                    r58[l1_r9] = 0
                                                    l1_r8 = 0
                                                    _pc = 1234
                                                elseif _pc == 1162 then
                                                    l1_r4 = l1_r5
                                                    if l1_r6 then
                                                        _pc = 1247
                                                    else
                                                        _pc = 1363
                                                    end
                                                elseif _pc == 1206 then
                                                    l1_r8 = 49
                                                    l1_r9 = l1_r2
                                                    _pc = 199
                                                elseif _pc == 1226 then
                                                    l1_r6 = l1_r3
                                                    if l1_r5 then
                                                        _pc = 1362
                                                    else
                                                        _pc = 1162
                                                    end
                                                elseif _pc == 1228 then
                                                    if l1_r5 then
                                                        _pc = 1362
                                                    else
                                                        _pc = 1162
                                                    end
                                                elseif _pc == 1234 then
                                                    l1_r3 = l1_r1[5]
                                                    l1_r3 = l1_r3 <= 0
                                                    l1_r2 = l1_r1[2] + l1_r3
                                                    l1_r4 = l1_r1[1]
                                                    l1_r5 = not l1_r3
                                                    l1_r6 = l1_r2 >= l1_r4
                                                    l1_r4 = l1_r2 <= l1_r4
                                                    if l1_r3 then
                                                        _pc = 1228
                                                    else
                                                        _pc = 1226
                                                    end
                                                elseif _pc == 1247 then
                                                    l1_r1[2] = l1_r2
                                                    if l1_r6 then
                                                        _pc = 1206
                                                    else
                                                        break
                                                    end
                                                elseif _pc == 1362 then
                                                    if l1_r6 then
                                                        _pc = 1247
                                                    else
                                                        _pc = 1363
                                                    end
                                                else
                                                    l1_r6 = l1_r4
                                                    _pc = 1247
                                                end
                                            end
                                            l1_r8 = 55
                                            l1_r1 = l1_r1[3]
                                            r98 = 0
                                            r94 = 0
                                            r95 = 0
                                            l1_r8 = 3
                                            return l1_r11, l1_r12
                                        else
                                            _cfg_scc_1(455)
                                            type _DEOBF_WARNING_2 = nil -- [DEOBF WARNING: irreducible CFG with 9 blocks at pc=199]
                                            local _pc = 199
                                            while true do
                                                if _pc == 199 then
                                                    r58[l1_r9] = 0
                                                    l1_r8 = 0
                                                    _pc = 1234
                                                elseif _pc == 1162 then
                                                    l1_r4 = l1_r5
                                                    if l1_r6 then
                                                        _pc = 1247
                                                    else
                                                        _pc = 1363
                                                    end
                                                elseif _pc == 1206 then
                                                    l1_r8 = 49
                                                    l1_r9 = l1_r2
                                                    _pc = 199
                                                elseif _pc == 1226 then
                                                    l1_r6 = l1_r3
                                                    if l1_r5 then
                                                        _pc = 1362
                                                    else
                                                        _pc = 1162
                                                    end
                                                elseif _pc == 1228 then
                                                    if l1_r5 then
                                                        _pc = 1362
                                                    else
                                                        _pc = 1162
                                                    end
                                                elseif _pc == 1234 then
                                                    l1_r3 = l1_r1[5]
                                                    l1_r3 = l1_r3 <= 0
                                                    l1_r2 = l1_r1[2] + l1_r3
                                                    l1_r4 = l1_r1[1]
                                                    l1_r5 = not l1_r3
                                                    l1_r6 = l1_r2 >= l1_r4
                                                    l1_r4 = l1_r2 <= l1_r4
                                                    if l1_r3 then
                                                        _pc = 1228
                                                    else
                                                        _pc = 1226
                                                    end
                                                elseif _pc == 1247 then
                                                    l1_r1[2] = l1_r2
                                                    if l1_r6 then
                                                        _pc = 1206
                                                    else
                                                        break
                                                    end
                                                elseif _pc == 1362 then
                                                    if l1_r6 then
                                                        _pc = 1247
                                                    else
                                                        _pc = 1363
                                                    end
                                                else
                                                    l1_r6 = l1_r4
                                                    _pc = 1247
                                                end
                                            end
                                            l1_r8 = 55
                                            l1_r1 = l1_r1[3]
                                            r98 = 0
                                            r94 = 0
                                            r95 = 0
                                            l1_r8 = 3
                                            return l1_r11, l1_r12
                                        end
                                    else
                                        _cfg_scc_1(1115)
                                        type _DEOBF_WARNING_2 = nil -- [DEOBF WARNING: irreducible CFG with 9 blocks at pc=199]
                                        local _pc = 199
                                        while true do
                                            if _pc == 199 then
                                                r58[l1_r9] = 0
                                                l1_r8 = 0
                                                _pc = 1234
                                            elseif _pc == 1162 then
                                                l1_r4 = l1_r5
                                                if l1_r6 then
                                                    _pc = 1247
                                                else
                                                    _pc = 1363
                                                end
                                            elseif _pc == 1206 then
                                                l1_r8 = 49
                                                l1_r9 = l1_r2
                                                _pc = 199
                                            elseif _pc == 1226 then
                                                l1_r6 = l1_r3
                                                if l1_r5 then
                                                    _pc = 1362
                                                else
                                                    _pc = 1162
                                                end
                                            elseif _pc == 1228 then
                                                if l1_r5 then
                                                    _pc = 1362
                                                else
                                                    _pc = 1162
                                                end
                                            elseif _pc == 1234 then
                                                l1_r3 = l1_r1[5]
                                                l1_r3 = l1_r3 <= 0
                                                l1_r2 = l1_r1[2] + l1_r3
                                                l1_r4 = l1_r1[1]
                                                l1_r5 = not l1_r3
                                                l1_r6 = l1_r2 >= l1_r4
                                                l1_r4 = l1_r2 <= l1_r4
                                                if l1_r3 then
                                                    _pc = 1228
                                                else
                                                    _pc = 1226
                                                end
                                            elseif _pc == 1247 then
                                                l1_r1[2] = l1_r2
                                                if l1_r6 then
                                                    _pc = 1206
                                                else
                                                    break
                                                end
                                            elseif _pc == 1362 then
                                                if l1_r6 then
                                                    _pc = 1247
                                                else
                                                    _pc = 1363
                                                end
                                            else
                                                l1_r6 = l1_r4
                                                _pc = 1247
                                            end
                                        end
                                        l1_r8 = 55
                                        l1_r1 = l1_r1[3]
                                        r98 = 0
                                        r94 = 0
                                        r95 = 0
                                        l1_r8 = 3
                                        return l1_r11, l1_r12
                                    end
                                end
                                r86 = 1544531108 - 3003928890
                                r101 = 156953445
                                r35 = function(...)
                                    local l1_r1, l1_r6, l1_r7, l1_r8, l1_r9, l1_r12, l1_r13, l1_r17, l1_r18, l1_r20, l1_r21, l1_r24, l1_r25, l1_r27, l1_r28, l1_r29, l1_r40
                                    l1_r16, l1_r17, l1_r18 = ...
                                    l1_r13 = 3
                                    l1_r1 = r149
                                    l1_r7, l1_r8 = l1_r1(workspace)
                                    l1_r9 = l1_r7
                                    l1_r11 = l1_r8
                                    l1_r1 = function()
                                        local p, h, T, k, P, J, e, o, n, g, N, C, R, u
                                        local S, d
                                        local Z, _ = l1_r17, l1_r18
                                        local M, Q, D, i = buffer.len(Z) - _
                                        Q, S, d, D, i = l1_r9, 0, 0, buffer.create(M), M - M % 4
                                        local Y = i - 1
                                        local L, x = -4
                                        x = {
                                            nil,
                                            4,
                                            Y,
                                            L,
                                            p
                                        }
                                        p, k, P, J, e, o, n, g, N = x, 0, 0, Z, _, M, Q, D, i
                                        while true do
                                            local M, Q, Y = p[4], p[2], p[3]
                                            local Z, _ = M + Q, Q <= 0
                                            M, Q = Z >= Y, Z <= Y
                                            Y = _ and M or not _ and Q
                                            p[4] = Z
                                            if Y then
                                                C = Z
                                                local M, Q = 0, bit32.band(k + 1, 255)
                                                local Y = bit32.band(P + n[Q], 255)
                                                n[Q], n[Y] = n[Y], n[Q]
                                                h, T, k, P = 0, Y, bit32.lshift(n[bit32.band(n[Q] + n[Y], 255)], 0), Q + 1
                                                local M = bit32.band(P, 255)
                                                local Q = bit32.band(T + n[M], 255)
                                                n[M], n[Q] = n[Q], n[M]
                                                local Y
                                                P, T, Y = bit32.lshift(n[bit32.band(n[M] + n[Q], 255)], 8), Q, bit32.band(M + 1, 255)
                                                R = Y
                                                local M = bit32.band(T + n[R], 255)
                                                n[R], n[M] = n[M], n[R]
                                                local Q
                                                T, Q = bit32.lshift(n[bit32.band(n[R] + n[M], 255)], 16), bit32.band(R + 1, 255)
                                                R, u = Q, M + n[Q]
                                                local M = bit32.band(u, 255)
                                                n[R], n[M] = n[M], n[R]
                                                local Q = bit32.bor(h, k, P, T, bit32.lshift(n[bit32.band(n[R] + n[M], 255)], 24))
                                                buffer.writeu32(g, C, bit32.bxor(buffer.readu32(J, e + C), Q))
                                                h, T, k, P = R, M, R, M
                                            else
                                                break
                                            end
                                        end
                                        local M = p[5]
                                        p = M
                                        local E, M = o - 1, 1
                                        local Q = N - M
                                        local Y = {
                                            nil,
                                            p,
                                            E,
                                            Q,
                                            M
                                        }
                                        p = Y
                                        while true do
                                            local M, Q, Y = p[4], p[5], p[3]
                                            local Z, _ = M + Q, Q <= 0
                                            Q, M = Z >= Y, Z <= Y
                                            Y = _ and Q or not _ and M
                                            p[4] = Z
                                            if Y then
                                                h = Z
                                                S = bit32.band(k + 1, 255)
                                                d = bit32.band(P + n[S], 255)
                                                n[S], n[d] = n[d], n[S]
                                                local M = n[bit32.band(n[S] + n[d], 255)]
                                                buffer.writeu8(g, h, bit32.bxor(buffer.readu8(J, e + h), M))
                                                k, P = S, d
                                            else
                                                local M = p[2]
                                                p = M
                                                return g
                                            end
                                        end
                                    end
                                    l1_r12 = false
                                    l1_r21 = l1_r1()
                                    l1_r28 = 1
                                    l1_r29 = -l1_r28
                                    l1_r25 = 255
                                    l1_r24 = {}
                                    l1_r24[1] = l1_r25
                                    l1_r24[2] = l1_r40
                                    l1_r24[3] = l1_r27
                                    l1_r24[4] = l1_r28
                                    l1_r24[5] = l1_r29
                                    l1_r13 = 19
                                    l1_r27 = l1_r24
                                    while true do
                                        l1_r7 = l1_r27[4]
                                        l1_r8 = l1_r27[1]
                                        l1_r1 = l1_r27[5] + l1_r7
                                        l1_r7 = l1_r7 <= 0
                                        l1_r12 = not l1_r7
                                        l1_r20 = l1_r1 >= l1_r8
                                        l1_r8 = l1_r1 <= l1_r8
                                        if l1_r7 then
                                            if l1_r12 then
                                                if not l1_r20 then
                                                    l1_r20 = l1_r8
                                                end
                                            else
                                                l1_r8 = l1_r12
                                                if not l1_r20 then
                                                    l1_r20 = l1_r8
                                                end
                                            end
                                            l1_r27[5] = l1_r1
                                            if l1_r20 then
                                                l1_r13 = 0
                                                l1_r6 = l1_r1
                                                l1_r9[l1_r6] = 0
                                                l1_r13 = 19
                                                continue
                                            else
                                                break
                                            end
                                        else
                                            l1_r20 = l1_r7
                                            if l1_r12 then
                                                if not l1_r20 then
                                                    l1_r20 = l1_r8
                                                end
                                            else
                                                l1_r8 = l1_r12
                                                if not l1_r20 then
                                                    l1_r20 = l1_r8
                                                end
                                            end
                                            l1_r27[5] = l1_r1
                                            if l1_r20 then
                                                l1_r13 = 0
                                                l1_r6 = l1_r1
                                                l1_r9[l1_r6] = 0
                                                l1_r13 = 19
                                                continue
                                            else
                                                break
                                            end
                                        end
                                    end
                                    l1_r13 = 12
                                    l1_r27 = l1_r27[3]
                                    l1_r1 = buffer.len(l1_r21)
                                    l1_r1 = l1_r1 - 106 - 175
                                    if not (r96 < l1_r1) then
                                        l1_r13 = 5
                                        l1_r6 = l1_r1
                                    end
                                end
                                r6 = assert
                                r4 = debug
                                r5 = "The debug library is required on Luau platforms. Please open a support ticket."
                                r3 = r6(r4, r5)
                                r33 = r3
                                r3 = bit32.bxor(r148, 1544531108 - 3060727297)
                                r148 = r3
                                r32 = 111
                                r37 = r33.info
                                r42 = r33.traceback
                                r43 = "getinfo"
                                _pc = 2411
                            elseif _pc == 3463 then
                                if r32 <= 72 then
                                    _pc = 3210
                                else
                                    _pc = 3484
                                end
                            else
                                _deobf_else_9 = true
                            end
                        end
                    end
                end
            else
                if _pc <= 4135 then
                    if _pc <= 3915 then
                        if _pc <= 3572 then
                            if _pc == 3465 then
                                if r32 <= 114 then
                                    _pc = 3199
                                else
                                    _pc = 4808
                                end
                            elseif _pc == 3482 then
                                if r32 <= 104 then
                                    _pc = 4769
                                else
                                    _pc = 3218
                                end
                            elseif _pc == 3484 then
                                if r32 <= 73 then
                                    _pc = 3184
                                else
                                    _pc = 3450
                                end
                            elseif _pc == 3534 then
                                if r32 <= 129 then
                                    _pc = 3250
                                else
                                    _pc = 4876
                                end
                            elseif _pc == 3540 then
                                r99(324981234, r19)
                                r32 = 29
                                r84 = r29
                                _pc = 1389
                            elseif _pc == 3546 then
                                r7 = 1544531108
                                r4 = bit32.bnot(bit32.band(r79, r143))
                                r5 = bit32.bnot(bit32.band(r144, r79))
                                r8 = bit32.bor(r143, bit32.bnot(r79))
                                r3 = bit32.band(1872940361 * bit32.band(r4 * r5, 4294967295), 4294967295)
                                r6 = bit32.band(1872940361 * r79, 4294967295)
                                r9 = bit32.band(r144 * r8, 4294967295)
                                r125 = restorefunction
                                r31 = 2240120197
                                r32 = r69
                                if r75 then
                                    _pc = 351
                                else
                                    _pc = 50
                                end
                            elseif _pc == 3569 then
                                if r32 <= 125 then
                                    _pc = 3582
                                else
                                    _pc = 3651
                                end
                            elseif _pc == 3572 then
                                if r32 <= 127 then
                                    _pc = 3546
                                else
                                    _pc = 3540
                                end
                            else
                                _deobf_else_9 = true
                            end
                        else
                            if _pc == 3603 then
                                r32 = 179
                                r21 = r3
                                _pc = 8879
                            elseif _pc == 3651 then
                                r99(bit32.bxor(r1, 921404368), r21)
                                r3 = r29.Z == -1
                                if r3 then
                                    _pc = 3586
                                else
                                    _pc = 3603
                                end
                            elseif _pc == 3702 then
                                if r32 <= 109 then
                                    _pc = 3767
                                else
                                    _pc = 4581
                                end
                            elseif _pc == 3767 then
                                if r32 <= 108 then
                                    _pc = 2929
                                else
                                    _pc = 4776
                                end
                            elseif _pc == 3792 then
                                if r29 then
                                    _pc = 3234
                                else
                                    _pc = 2877
                                end
                            elseif _pc == 3822 then
                                if r32 <= 102 then
                                    _pc = 3409
                                else
                                    _pc = 2964
                                end
                            elseif _pc == 3858 then
                                if r32 <= 99 then
                                    _pc = 4515
                                else
                                    _pc = 2365
                                end
                            elseif _pc == 3901 then
                                r99(324981234, r30)
                                r32 = 60
                                r84 = r19
                                _pc = 1247
                            elseif _pc == 3915 then
                                r32 = r31
                                if r32 then
                                    _pc = 9478
                                else
                                    _pc = 4197
                                end
                            else
                                _deobf_else_9 = true
                            end
                        end
                    else
                        if _pc <= 3988 then
                            if _pc == 3917 then
                                if r32 <= 97 then
                                    _pc = 3982
                                else
                                    _pc = 4361
                                end
                            elseif _pc == 3921 then
                                r32 = 224
                                _pc = 6943
                            elseif _pc == 3927 then
                                if r32 <= 86 then
                                    _pc = 4500
                                else
                                    _pc = 3988
                                end
                            elseif _pc == 3931 then
                                r32 = 14
                                _pc = 287
                            elseif _pc == 3935 then
                                r64(0.9285708485892653, 0.5331303719476644, 0.6497280430301314)
                                r19("Folder")
                                r107 = 201531454
                                r3 = bit32.band(2520272598 * 4294967295, 4294967295)
                                r5 = bit32.bxor(r1, 692045247)
                                r3 = r3 + bit32.band(4294967295 * bit32.bnot(r5), 4294967295)
                                r4 = bit32.band(1774694699 * r143, 4294967295)
                                r6 = bit32.bnot(r143)
                                r5 = bit32.band(1774694699 * r6, 4294967295)
                                r3 = bit32.bxor(r85, bit32.band(r3 + (r4 + r5), 4294967295))
                                r32 = 91
                                r85 = r3
                                r42 = r19("ScreenGui")
                                r34 = "Frame"
                                _pc = 4262
                            elseif _pc == 3946 then
                                if r32 <= 89 then
                                    _pc = 4103
                                else
                                    _pc = 4144
                                end
                            elseif _pc == 3982 then
                                r3 = pcall(r30.GetChildren)
                                if r103[not r3] then
                                    _pc = 3921
                                else
                                    _pc = 4364
                                end
                            elseif _pc == 3988 then
                                if r32 <= 88 then
                                    _pc = 4336
                                else
                                    _pc = 3946
                                end
                            else
                                _deobf_else_9 = true
                            end
                        else
                            if _pc == 4040 then
                                r100(78000803, 4)
                                r102()
                                r32 = 65
                                r84 = 187477769
                                _pc = 1031
                            elseif _pc == 4101 then
                                r7 = r4
                                if r6 then
                                    _pc = 4512
                                else
                                    _pc = 4191
                                end
                            elseif _pc == 4111 then
                                r3 = r3 + 1
                                if true then
                                    _pc = 4111
                                else
                                    _pc = 4115
                                end
                            elseif _pc == 4113 then
                                r32 = 26
                                _pc = 1370
                            elseif _pc == 4115 then
                                r32 = r3 <= 1
                                if r32 then
                                    _pc = 4113
                                else
                                    _pc = 4122
                                end
                            elseif _pc == 4121 then
                                if true then
                                    _pc = 4111
                                else
                                    _pc = 4115
                                end
                            elseif _pc == 4122 then
                                if r32 then
                                    _pc = 9478
                                else
                                    _pc = 4130
                                end
                            elseif _pc == 4130 then
                                r32 = 97
                                _pc = 3982
                            elseif _pc == 4135 then
                                if r32 <= 92 then
                                    _pc = 4351
                                else
                                    _pc = 4484
                                end
                            else
                                _deobf_else_9 = true
                            end
                        end
                    end
                else
                    if _pc <= 4369 then
                        if _pc <= 4251 then
                            if _pc == 4141 then
                                if r6 then
                                    _pc = 4512
                                else
                                    _pc = 4191
                                end
                            elseif _pc == 4142 then
                                if r32 <= 96 then
                                    _pc = 4189
                                else
                                    _pc = 3917
                                end
                            elseif _pc == 4144 then
                                if r31 then
                                    _pc = 3931
                                else
                                    _pc = 3915
                                end
                            elseif _pc == 4189 then
                                if r32 <= 95 then
                                    _pc = 4462
                                else
                                    _pc = 4334
                                end
                            elseif _pc == 4191 then
                                r5 = r6
                                if r7 then
                                    _pc = 4478
                                else
                                    _pc = 4380
                                end
                            elseif _pc == 4197 then
                                r32 = 138
                                _pc = 9571
                            elseif _pc == 4239 then
                                r32 = 223
                                r62 = 3
                                _pc = 7023
                            elseif _pc == 4251 then
                                r32 = 94
                                _pc = 4040
                            else
                                _deobf_else_9 = true
                            end
                        else
                            if _pc == 4257 then
                                r32 = 122
                                _pc = 4701
                            elseif _pc == 4262 then
                                r153 = r19(r34)
                                r154 = r19("Path2D")
                                r153.Parent = r42
                                r154.Parent = r153
                                r3 = vector.create
                                r4 = 0.28997940482777307
                                r5 = 0.12646968426642846
                                r3(r4, r5, 0.7341987678690945)
                                r108 = function(...)
                                    local l1_r1, l1_r2, l1_r3, l1_r4, l1_r5, l1_r6, l1_r7, l1_r8, l1_r9, l1_r11, l1_r13, l1_r14, l1_r16, l1_r17, l1_r18, l1_r19, l1_r20, l1_r21, l1_r22, l1_r23, l1_r24, l1_r26, l1_r27, l1_r28, l1_r29, l1_r30, l1_r31, l1_r34, l1_r37, l1_r38, l1_r39, l1_r40, l1_r41, l1_r42, l1_r43, l1_r44, l1_r45, l1_r46, l1_r47, l1_r48, l1_r49, l1_r50, l1_r51, l1_r52, l1_r54, l1_r55, l1_r57, l1_r58
                                    local function _cfg_scc_1(_pc)
                                        type _DEOBF_WARNING_4 = nil -- [DEOBF WARNING: irreducible CFG with 46 blocks]
                                        while true do
                                            local _deobf_else_3 = false
                                            if _pc <= 511 then
                                                if _pc <= 230 then
                                                    if _pc == 11 then
                                                        if l1_r55 <= 15 then
                                                            _pc = 932
                                                        else
                                                            _pc = 49
                                                        end
                                                    elseif _pc == 13 then
                                                        l1_r1 = l1_r17[l1_r9]()
                                                        l1_r1:NextInteger(55, 855)
                                                        l1_r1:NextNumber(3, 997)
                                                        l1_r1:NextUnitVector()
                                                        l1_r1:NextNumber()
                                                        l1_r1:Shuffle({})
                                                        l1_r1:Clone()
                                                        l1_r11 = Vector3.new(0.1302747130393982, 0.796928882598877, 0.25296109914779663) + Vector3.new(0.126933291554451, 0.7294607758522034, 0.7576368451118469)
                                                        l1_r55 = 22
                                                        l1_r17 = Vector3.new(0.1302747130393982, 0.796928882598877, 0.25296109914779663)
                                                        l1_r9 = Vector3.new(0.126933291554451, 0.7294607758522034, 0.7576368451118469)
                                                        l1_r13 = Vector3.new(1.0, 0.0, 0.0)
                                                        l1_r52 = Vector3.new(0.0, 1.0, 0.0)
                                                        l1_r54 = Vector3.new(0.0, 0.0, 1.0)
                                                        if l1_r55 <= 12 then
                                                            _pc = 39
                                                        else
                                                            _pc = 230
                                                        end
                                                    elseif _pc == 20 then
                                                        if l1_r55 <= 2 then
                                                            _pc = 234
                                                        else
                                                            _pc = 356
                                                        end
                                                    elseif _pc == 23 then
                                                        if l1_r55 <= 14 then
                                                            _pc = 55
                                                        else
                                                            return 2, 221
                                                        end
                                                    elseif _pc == 39 then
                                                        if l1_r55 <= 5 then
                                                            _pc = 20
                                                        else
                                                            _pc = 1047
                                                        end
                                                    elseif _pc == 49 then
                                                        if l1_r55 <= 16 then
                                                            _pc = 124
                                                        else
                                                            _pc = 959
                                                        end
                                                    elseif _pc == 55 then
                                                        l1_r9(l1_r17)
                                                        l1_r1 = ipairs(l1_r17)
                                                        l1_r1(l1_r17, 1)
                                                        rawlen(l1_r17)
                                                        l1_r1 = rawget
                                                        l1_r1(l1_r17, 0.48974989289755433)
                                                        rawset(l1_r17, 0.7737948781555601, 0.9951404247775458)
                                                        getmetatable(l1_r17)
                                                        setmetatable(l1_r17, l1_r17)
                                                        setmetatable(l1_r17, l1_r58)
                                                        r37(12791, "slnaf")
                                                        bit32.bor(39, 121)
                                                        l1_r55 = 23
                                                        l1_r17 = bit32.bxor
                                                        l1_r9 = 6
                                                        l1_r11 = 28
                                                        _pc = 778
                                                    elseif _pc == 107 then
                                                        l1_r11(l1_r13)
                                                        l1_r1 = r88.FromNormalId
                                                        l1_r3 = Enum.NormalId.Top
                                                        l1_r1(l1_r3)
                                                        l1_r17:Abs()
                                                        l1_r17:Ceil()
                                                        l1_r17:Floor()
                                                        l1_r4 = l1_r17
                                                        l1_r3 = l1_r17.Sign
                                                        l1_r3(l1_r4)
                                                        l1_r17:Dot(l1_r9)
                                                        l1_r17:Cross(l1_r9)
                                                        l1_r17:Angle(l1_r9)
                                                        l1_r55 = 21
                                                        _pc = 552
                                                    elseif _pc == 124 then
                                                        l1_r9:FromName(l1_r17.Name)
                                                        l1_r9:FromValue(l1_r17.Value)
                                                        l1_r1 = l1_r17.EnumType
                                                        l1_r1 = r60
                                                        l1_r3 = l1_r1(0.1943259424322066, 53, 0.20441183063380566, 10)
                                                        l1_r17 = l1_r3
                                                        l1_r1 = r60
                                                        l1_r4 = 0.07915803692155968
                                                        l1_r5 = 11
                                                        l1_r3 = l1_r1(l1_r4, l1_r5, 0.09223345856698816, 16)
                                                        l1_r9 = l1_r3
                                                        l1_r1 = r60
                                                        l1_r4 = 0.9752111201532041
                                                        l1_r5 = 162
                                                        l1_r6 = 0.7713437298732274
                                                        l1_r7 = 165
                                                        l1_r3 = l1_r1(l1_r4, l1_r5, l1_r6, l1_r7)
                                                        l1_r11 = l1_r3
                                                        l1_r55 = 4
                                                        l1_r13 = r59
                                                        _pc = 470
                                                    elseif _pc == 163 then
                                                        if l1_r55 <= 9 then
                                                            _pc = 945
                                                        else
                                                            _pc = 525
                                                        end
                                                    elseif _pc == 230 then
                                                        if l1_r55 <= 18 then
                                                            _pc = 11
                                                        else
                                                            _pc = 940
                                                        end
                                                    else
                                                        _deobf_else_3 = true
                                                    end
                                                else
                                                    if _pc == 234 then
                                                        if l1_r55 <= 0 then
                                                            _pc = 406
                                                        else
                                                            _pc = 238
                                                        end
                                                    elseif _pc == 238 then
                                                        if l1_r55 <= 1 then
                                                            _pc = 313
                                                        else
                                                            _pc = 322
                                                        end
                                                    elseif _pc == 275 then
                                                        l1_r17:Abs()
                                                        l1_r17:Ceil()
                                                        l1_r17:Floor()
                                                        l1_r4 = l1_r17
                                                        l1_r3 = l1_r17.Sign
                                                        l1_r3(l1_r4)
                                                        l1_r17:Dot(l1_r9)
                                                        l1_r17:Cross(l1_r9)
                                                        l1_r17:Angle(l1_r9)
                                                        l1_r17:FuzzyEq(l1_r9)
                                                        l1_r4 = l1_r17
                                                        l1_r3 = l1_r17.Lerp
                                                        l1_r6 = 0.345593649666438
                                                        l1_r5 = l1_r9
                                                        l1_r3(l1_r4, l1_r5, l1_r6)
                                                        l1_r17:Max(l1_r9)
                                                        l1_r55 = 11
                                                        _pc = 1061
                                                    elseif _pc == 300 then
                                                        if l1_r55 <= 4 then
                                                            _pc = 470
                                                        else
                                                            return 2, 242
                                                        end
                                                    elseif _pc == 313 then
                                                        l1_r3 = r60(0.2712629836608904, -73, -0.45348699156427474, 90)
                                                        l1_r1 = r60
                                                        l1_r4 = l1_r1(-0.6103516823999842, -80, 0.9522108793177793, 51)
                                                        l1_r6 = l1_r3
                                                        l1_r5 = l1_r3.Lerp
                                                        l1_r8 = 0.8636734681846365
                                                        l1_r7 = l1_r4
                                                        l1_r5(l1_r6, l1_r7, l1_r8)
                                                        l1_r1 = l1_r3.X
                                                        l1_r1 = l1_r3.Y
                                                        l1_r1 = l1_r3.Width
                                                        l1_r1 = l1_r3 + l1_r4
                                                        l1_r1 = l1_r3 - l1_r4
                                                        l1_r55 = 7
                                                        l1_r17 = Enum.HumanoidHealthDisplayType
                                                        _pc = 1049
                                                    elseif _pc == 322 then
                                                        l1_r9(l1_r17, l1_r11, l1_r13)
                                                        buffer.readstring(l1_r17, 13, 22)
                                                        buffer.writestring(l1_r17, 19, "Luraph", 1)
                                                        buffer.readbits(l1_r17, 106, 7)
                                                        l1_r16 = buffer.writebits
                                                        l1_r16(l1_r17, 246, 21, 574818993)
                                                        l1_r14 = buffer.copy
                                                        l1_r16 = 32
                                                        l1_r14(l1_r17, l1_r16, l1_r17, 0, 16)
                                                        buffer.fill(l1_r17, 21, 246, 27)
                                                        l1_r55 = 6
                                                        l1_r17 = r90
                                                        l1_r9 = "new"
                                                        _pc = 13
                                                    elseif _pc == 356 then
                                                        if l1_r55 <= 3 then
                                                            _pc = 275
                                                        else
                                                            _pc = 300
                                                        end
                                                    elseif _pc == 406 then
                                                        buffer.writei8(l1_r17, 2, -21)
                                                        buffer.writeu8(l1_r17, 13, 29)
                                                        buffer.writei16(l1_r17, 7, -13920)
                                                        buffer.writeu16(l1_r17, 23, 60533)
                                                        l1_r16 = buffer.writei32
                                                        l1_r16(l1_r17, 12, -645084997)
                                                        buffer.writeu32(l1_r17, 20, 517594601)
                                                        buffer.writef32(l1_r17, 29, 54162)
                                                        l1_r55 = 2
                                                        l1_r9 = buffer.writef64
                                                        l1_r11 = 18
                                                        l1_r13 = 5849
                                                        _pc = 322
                                                    elseif _pc == 470 then
                                                        l1_r6 = l1_r13(l1_r17, l1_r9, l1_r9)
                                                        l1_r1 = r59
                                                        l1_r4 = l1_r17
                                                        l1_r3 = l1_r17.Lerp
                                                        l1_r18 = table.pack(l1_r3(l1_r4, l1_r11, 0.33033852611025827))
                                                        l1_r17 = l1_r1(unpack(l1_r18, 1, l1_r18.n))
                                                        l1_r9 = {}
                                                        l1_r7 = r59(l1_r11)
                                                        l1_r9[1] = l1_r6
                                                        l1_r9[2] = l1_r7
                                                        l1_r8 = r153
                                                        l1_r1 = r60
                                                        l1_r3 = l1_r1(0, 379, 0, 467)
                                                        l1_r8.Size = l1_r3
                                                        r154:GetControlPoints()
                                                        r154:SetControlPoints(l1_r9)
                                                        l1_r55 = 25
                                                        l1_r11 = 1
                                                        l1_r13 = 2
                                                        l1_r52 = r154
                                                        if l1_r55 <= 12 then
                                                            _pc = 483
                                                        else
                                                            _pc = 230
                                                        end
                                                    elseif _pc == 483 then
                                                        if l1_r55 <= 5 then
                                                            _pc = 20
                                                        else
                                                            _pc = 1047
                                                        end
                                                    elseif _pc == 511 then
                                                        if l1_r55 <= 7 then
                                                            _pc = 1049
                                                        else
                                                            return 2, 549
                                                        end
                                                    else
                                                        _deobf_else_3 = true
                                                    end
                                                end
                                            else
                                                if _pc <= 808 then
                                                    if _pc == 525 then
                                                        l1_r22(l1_r23, l1_r24, l1_r2, l1_r26, l1_r27, l1_r28, l1_r29, l1_r30, 0, 0, 0, 1)
                                                        l1_r16 = r89.lookAt
                                                        l1_r18 = l1_r11
                                                        l1_r19 = l1_r52
                                                        l1_r16(l1_r17, l1_r18, l1_r19)
                                                        r89.lookAlong(l1_r17, l1_r9, l1_r52)
                                                        r89.fromEulerAnglesXYZ(l1_r37, l1_r38, l1_r39)
                                                        r89.fromEulerAnglesYXZ(l1_r37, l1_r38, l1_r39)
                                                        r89.fromOrientation(l1_r37, l1_r38, l1_r39)
                                                        r89.fromAxisAngle(l1_r9.Unit, l1_r37)
                                                        l1_r55 = 17
                                                        _pc = 965
                                                    elseif _pc == 546 then
                                                        if l1_r55 <= 10 then
                                                            _pc = 163
                                                        else
                                                            _pc = 956
                                                        end
                                                    elseif _pc == 552 then
                                                        l1_r17:FuzzyEq(l1_r9)
                                                        l1_r17:Lerp(l1_r9, 0.4143035088805227)
                                                        l1_r17:Max(l1_r9)
                                                        l1_r17:Min(l1_r9)
                                                        l1_r1 = l1_r17.Y
                                                        l1_r1 = l1_r17.Z
                                                        l1_r1 = l1_r17.Unit
                                                        l1_r1 = l1_r17.Magnitude
                                                        l1_r1 = l1_r17 + l1_r9
                                                        l1_r1 = l1_r17 * l1_r9
                                                        l1_r1 = l1_r17 / l1_r9
                                                        l1_r1 = l1_r17 // l1_r9
                                                        l1_r55 = 3
                                                        l1_r17 = Vector2.new(0.25942155718803406, 0.564276397228241)
                                                        l1_r9 = Vector2.new(0.0934479683637619, 0.5853152275085449)
                                                        _pc = 275
                                                    elseif _pc == 607 then
                                                        if l1_r55 <= 24 then
                                                            _pc = 812
                                                        else
                                                            return 2, 768
                                                        end
                                                    elseif _pc == 627 then
                                                        if l1_r55 <= 22 then
                                                            _pc = 822
                                                        else
                                                            _pc = 778
                                                        end
                                                    elseif _pc == 655 then
                                                        if l1_r55 <= 19 then
                                                            _pc = 663
                                                        else
                                                            _pc = 764
                                                        end
                                                    elseif _pc == 663 then
                                                        l1_r57:AngleBetween(l1_r43)
                                                        l1_r1 = l1_r57.Position
                                                        l1_r1 = l1_r57.Rotation
                                                        l1_r1 = l1_r57.X
                                                        l1_r1 = l1_r57.Y
                                                        l1_r1 = l1_r57.Z
                                                        l1_r1 = l1_r57.RightVector
                                                        l1_r1 = l1_r57.UpVector
                                                        l1_r1 = l1_r57 * l1_r43
                                                        l1_r1 = l1_r57 + l1_r13
                                                        l1_r55 = 13
                                                        l1_r11 = r88.FromAxis
                                                        l1_r13 = Enum.Axis.X
                                                        l1_r17 = Vector3.new(0.5839521884918213, 0.7986041307449341, 0.7312994003295898)
                                                        l1_r9 = Vector3.new(0.6046192049980164, 0.5936185717582703, 0.651307225227356)
                                                        _pc = 107
                                                    elseif _pc == 751 then
                                                        l1_r57:ToEulerAnglesYXZ()
                                                        l1_r57:PointToWorldSpace(l1_r17)
                                                        l1_r57:PointToObjectSpace(l1_r17)
                                                        l1_r57:VectorToWorldSpace(l1_r9)
                                                        l1_r4 = l1_r57
                                                        l1_r3 = l1_r57.VectorToObjectSpace
                                                        l1_r3(l1_r4, l1_r9)
                                                        l1_r57:ToEulerAngles(l1_r40)
                                                        l1_r57:GetComponents()
                                                        l1_r57:ToOrientation()
                                                        l1_r57:ToAxisAngle()
                                                        l1_r57:FuzzyEq(l1_r43)
                                                        l1_r55 = 19
                                                        _pc = 663
                                                    elseif _pc == 764 then
                                                        if l1_r55 <= 20 then
                                                            _pc = 751
                                                        else
                                                            _pc = 552
                                                        end
                                                    elseif _pc == 778 then
                                                        l1_r17(l1_r9, l1_r11)
                                                        bit32.band(181, 134)
                                                        bit32.bnot(85)
                                                        l1_r1 = bit32.lshift
                                                        l1_r1(119, 9)
                                                        bit32.rshift(37, 6)
                                                        bit32.lrotate(242, 1)
                                                        bit32.rrotate(39, 30)
                                                        bit32.countlz(108)
                                                        bit32.countrz(161)
                                                        l1_r55 = 18
                                                        l1_r17 = buffer.create
                                                        l1_r9 = 245
                                                        _pc = 1039
                                                    elseif _pc == 808 then
                                                        if l1_r55 <= 23 then
                                                            _pc = 627
                                                        else
                                                            _pc = 607
                                                        end
                                                    else
                                                        _deobf_else_3 = true
                                                    end
                                                else
                                                    if _pc == 812 then
                                                        l1_r1 = l1_r17 == 2903
                                                        assert(0.3842967101039466)
                                                        type(0.6243479695846615)
                                                        l1_r1 = typeof
                                                        l1_r1(0.43425838501128633)
                                                        select("#", 0.5876346978957884, 0.8035934346373715, 0.5498572902331428)
                                                        tonumber(0.8380859777187931)
                                                        tostring(0.6290962326581082)
                                                        l1_r1 = rawequal
                                                        l1_r1(nil, nil)
                                                        l1_r17 = {}
                                                        next(l1_r17)
                                                        l1_r55 = 14
                                                        l1_r9 = pairs(l1_r17)
                                                        _pc = 55
                                                    elseif _pc == 822 then
                                                        l1_r57 = r89.new()
                                                        l1_r43 = r89.new(l1_r17)
                                                        r89.Angles(0.2602313335380355, 0.528864455868583, 0.7211599834204714)
                                                        l1_r1 = Enum
                                                        l1_r40 = l1_r1.RotationOrder.XYZ
                                                        r89.new(l1_r17, l1_r11)
                                                        l1_r22 = r89.new
                                                        l1_r55 = 9
                                                        l1_r23 = l1_r17.X
                                                        l1_r24 = l1_r17.Y
                                                        l1_r37 = 0.2602313335380355
                                                        l1_r38 = 0.528864455868583
                                                        l1_r39 = 0.7211599834204714
                                                        _pc = 945
                                                    elseif _pc == 932 then
                                                        if l1_r55 <= 13 then
                                                            _pc = 107
                                                        else
                                                            _pc = 23
                                                        end
                                                    elseif _pc == 937 then
                                                        if l1_r55 <= 6 then
                                                            _pc = 13
                                                        else
                                                            _pc = 511
                                                        end
                                                    elseif _pc == 940 then
                                                        if l1_r55 <= 21 then
                                                            _pc = 655
                                                        else
                                                            _pc = 808
                                                        end
                                                    elseif _pc == 945 then
                                                        l1_r22(l1_r23, l1_r24, l1_r17.Z)
                                                        l1_r44 = r89.new
                                                        l1_r45 = l1_r17.X
                                                        l1_r46 = l1_r17.Y
                                                        l1_r47 = l1_r17.Z
                                                        l1_r48 = 0
                                                        l1_r49 = 0
                                                        l1_r50 = 0
                                                        l1_r51 = 1
                                                        l1_r44(l1_r45, l1_r46, l1_r47, l1_r48, l1_r49, l1_r50, l1_r51)
                                                        l1_r22 = r89.new
                                                        l1_r23 = l1_r17.X
                                                        l1_r24 = l1_r17.Y
                                                        l1_r2 = l1_r17.Z
                                                        l1_r55 = 10
                                                        l1_r26 = 1
                                                        l1_r27 = 0
                                                        l1_r28 = 0
                                                        l1_r29 = 0
                                                        l1_r30 = 1
                                                        _pc = 525
                                                    elseif _pc == 956 then
                                                        if l1_r55 <= 11 then
                                                            _pc = 1061
                                                        else
                                                            return 2, 1097
                                                        end
                                                    elseif _pc == 959 then
                                                        if l1_r55 <= 17 then
                                                            _pc = 965
                                                        else
                                                            _pc = 1039
                                                        end
                                                    elseif _pc == 965 then
                                                        r89.fromRotationBetweenVectors(l1_r13, l1_r52)
                                                        r89.fromMatrix(l1_r17, l1_r13, l1_r52, l1_r54)
                                                        r89.fromEulerAngles(l1_r37, l1_r38, l1_r39, l1_r40)
                                                        l1_r4 = l1_r57
                                                        l1_r3 = l1_r57.Inverse
                                                        l1_r3(l1_r4)
                                                        l1_r57:Orthonormalize()
                                                        l1_r42 = l1_r57
                                                        l1_r41 = l1_r57.Lerp
                                                        l1_r44 = 0.7279114987816965
                                                        l1_r41(l1_r42, l1_r43, l1_r44)
                                                        l1_r57:ToWorldSpace(l1_r43)
                                                        l1_r57:ToObjectSpace(l1_r43)
                                                        l1_r57:ToEulerAnglesXYZ()
                                                        l1_r55 = 20
                                                        _pc = 751
                                                    elseif _pc == 1039 then
                                                        l1_r17 = l1_r17(l1_r9)
                                                        buffer.len(l1_r17)
                                                        buffer.fromstring("")
                                                        l1_r1 = buffer.tostring
                                                        l1_r1(l1_r17)
                                                        buffer.readi8(l1_r17, 11)
                                                        buffer.readu8(l1_r17, 1)
                                                        l1_r1 = buffer.readi16
                                                        l1_r1(l1_r17, 15)
                                                        buffer.readu16(l1_r17, 5)
                                                        buffer.readi32(l1_r17, 13)
                                                        buffer.readu32(l1_r17, 16)
                                                        buffer.readf32(l1_r17, 4)
                                                        buffer.readf64(l1_r17, 15)
                                                        l1_r55 = 0
                                                        _pc = 406
                                                    elseif _pc == 1047 then
                                                        if l1_r55 <= 8 then
                                                            _pc = 937
                                                        else
                                                            _pc = 546
                                                        end
                                                    elseif _pc == 1049 then
                                                        l1_r19 = l1_r17.FromName(l1_r17, "AlwaysOff")
                                                        l1_r20 = l1_r19.EnumType
                                                        l1_r21 = "AlwaysOn"
                                                        l1_r19 = l1_r19.EnumType.FromName
                                                        l1_r19 = l1_r19(l1_r20, l1_r21)
                                                        l1_r20 = l1_r19.EnumType
                                                        l1_r1 = l1_r19.EnumType.FromValue
                                                        l1_r21 = 2
                                                        l1_r19 = l1_r1(l1_r20, l1_r21)
                                                        l1_r20 = l1_r19.EnumType
                                                        l1_r21 = 0
                                                        l1_r19 = l1_r19.EnumType.FromValue
                                                        l1_r19 = l1_r19(l1_r20, l1_r21)
                                                        l1_r5 = l1_r19.EnumType.FromValue(l1_r19.EnumType, 1)
                                                        l1_r17 = l1_r5
                                                        l1_r9 = l1_r17.EnumType
                                                        l1_r9:GetEnumItems()
                                                        l1_r55 = 16
                                                        _pc = 124
                                                    else
                                                        _deobf_else_3 = true
                                                    end
                                                end
                                            end
                                            if _deobf_else_3 then
                                                l1_r17:Min(l1_r9)
                                                l1_r1 = l1_r17.X
                                                l1_r1 = l1_r17.Y
                                                l1_r1 = l1_r17.Unit
                                                l1_r1 = l1_r17 + l1_r9
                                                l1_r1 = l1_r17 - l1_r9
                                                l1_r1 = l1_r17 * l1_r9
                                                l1_r1 = l1_r17 / l1_r9
                                                l1_r1 = -l1_r17
                                                l1_r3 = r61(0.5688239630143099, -30)
                                                l1_r1 = r61
                                                l1_r5 = -0.9184823916651463
                                                l1_r6 = 77
                                                l1_r1 = l1_r3.Scale
                                                l1_r4 = l1_r1(l1_r5, l1_r6)
                                                l1_r1 = l1_r3.Offset
                                                l1_r1 = l1_r3 + l1_r4
                                                l1_r55 = 1
                                                _pc = 313
                                            end
                                        end
                                    end
                                    l1_r17 = ...
                                    l1_r55 = 24
                                    l1_r37 = l1_r5
                                    l1_r38 = l1_r3
                                    l1_r39 = l1_r28
                                    l1_r57 = l1_r50
                                    l1_r43 = l1_r34
                                    l1_r40 = l1_r21
                                    l1_r22 = l1_r47
                                    l1_r23 = l1_r31
                                    l1_r24 = l1_r18
                                    l1_r2 = l1_r45
                                    l1_r26 = l1_r50
                                    l1_r27 = l1_r46
                                    l1_r28 = l1_r49
                                    l1_r29 = l1_r18
                                    l1_r30 = l1_r1
                                    if l1_r55 <= 12 then
                                        if l1_r55 <= 5 then
                                            _cfg_scc_1(20)
                                            utf8.nfcnormalize(l1_r9)
                                            utf8.nfdnormalize(l1_r17)
                                            l1_r3 = utf8.graphemes(l1_r9, 1, #l1_r9)
                                            l1_r3()
                                            r106 = (453881 * r106 + 12120147) % 268435456
                                            r107 = (1 * r107 + 19672726) % 268435456
                                            l1_r55 = 8
                                        else
                                            _cfg_scc_1(1047)
                                            utf8.nfcnormalize(l1_r9)
                                            utf8.nfdnormalize(l1_r17)
                                            l1_r3 = utf8.graphemes(l1_r9, 1, #l1_r9)
                                            l1_r3()
                                            r106 = (453881 * r106 + 12120147) % 268435456
                                            r107 = (1 * r107 + 19672726) % 268435456
                                            l1_r55 = 8
                                        end
                                    else
                                        _cfg_scc_1(230)
                                        utf8.nfcnormalize(l1_r9)
                                        utf8.nfdnormalize(l1_r17)
                                        l1_r3 = utf8.graphemes(l1_r9, 1, #l1_r9)
                                        l1_r3()
                                        r106 = (453881 * r106 + 12120147) % 268435456
                                        r107 = (1 * r107 + 19672726) % 268435456
                                        l1_r55 = 8
                                    end
                                end
                                r155 = coroutine.wrap(r108)
                                r156 = {}
                                r157 = 0
                                r6 = function(...)
                                    local l1_r1, l1_r2, l1_r4, l1_r7, l1_r8, l1_r10, l1_r12, l1_r14, l1_r18
                                    local function _cfg_scc_1(_pc)
                                        type _DEOBF_WARNING_3 = nil -- [DEOBF WARNING: irreducible CFG with 40 blocks]
                                        while true do
                                            local _deobf_else_2 = false
                                            if _pc <= 184 then
                                                if _pc <= 56 then
                                                    if _pc == 8 then
                                                        r106 = (66421 * r106 + 121648559) % 268435456
                                                        l1_r1 = (1 * r107 + 139160926) % 268435456
                                                        r107 = l1_r1
                                                        l1_r7 = 11
                                                        _pc = 53
                                                    elseif _pc == 19 then
                                                        if l1_r7 <= 10 then
                                                            _pc = 124
                                                        else
                                                            _pc = 122
                                                        end
                                                    elseif _pc == 21 then
                                                        l1_r7 = 3
                                                        _pc = 261
                                                    elseif _pc == 30 then
                                                        if l1_r7 <= 6 then
                                                            _pc = 72
                                                        else
                                                            _pc = 38
                                                        end
                                                    elseif _pc == 38 then
                                                        if l1_r7 <= 7 then
                                                            _pc = 47
                                                        else
                                                            _pc = 130
                                                        end
                                                    elseif _pc == 47 then
                                                        return 1, table.pack()
                                                    elseif _pc == 52 then
                                                        if l1_r7 then
                                                            _pc = 242
                                                        else
                                                            _pc = 23
                                                        end
                                                    elseif _pc == 53 then
                                                        l1_r7 = r157 == 199
                                                        if l1_r7 then
                                                            _pc = 21
                                                        else
                                                            _pc = 52
                                                        end
                                                    elseif _pc == 56 then
                                                        l1_r1 = setmetatable({}, { __index = r82 })
                                                        l1_r4 = l1_r1
                                                        l1_r10 = false
                                                        l1_r1 = r104(function()
                                                            l1_r10 = true
                                                            local s = l1_r4[nil]
                                                            r100(78000803, 4)
                                                            r84 = 187477769
                                                            r102()
                                                        end)
                                                        l1_r2 = not l1_r10
                                                        if l1_r2 then
                                                            _pc = 94
                                                        else
                                                            _pc = 116
                                                        end
                                                    else
                                                        _deobf_else_2 = true
                                                    end
                                                else
                                                    if _pc == 72 then
                                                        r100(78000803, 4)
                                                        r84 = 187477769
                                                        r102()
                                                        return 1, table.pack()
                                                    elseif _pc == 78 then
                                                        if l1_r7 <= 8 then
                                                            _pc = 30
                                                        else
                                                            _pc = 19
                                                        end
                                                    elseif _pc == 94 then
                                                        l1_r7 = 9
                                                        _pc = 150
                                                    elseif _pc == 116 then
                                                        l1_r7 = 4
                                                        l1_r8 = l1_r1
                                                        _pc = 309
                                                    elseif _pc == 122 then
                                                        if l1_r7 <= 11 then
                                                            _pc = 53
                                                        else
                                                            _pc = 56
                                                        end
                                                    elseif _pc == 124 then
                                                        if l1_r7 <= 9 then
                                                            _pc = 150
                                                        else
                                                            _pc = 8
                                                        end
                                                    elseif _pc == 130 then
                                                        r107 = (1 * r107 + 174922882) % 268435456
                                                        l1_r1 = (557213 * r106 + 226222221) % 268435456
                                                        r106 = l1_r1
                                                        l1_r7 = 7
                                                        _pc = 47
                                                    elseif _pc == 150 then
                                                        r100(78000803, 4)
                                                        r84 = 187477769
                                                        r102()
                                                        return 1, table.pack()
                                                    elseif _pc == 180 then
                                                        if l1_r7 <= 2 then
                                                            _pc = 184
                                                        else
                                                            _pc = 315
                                                        end
                                                    elseif _pc == 184 then
                                                        if l1_r7 <= 0 then
                                                            _pc = 235
                                                        else
                                                            _pc = 207
                                                        end
                                                    else
                                                        _deobf_else_2 = true
                                                    end
                                                end
                                            else
                                                if _pc <= 261 then
                                                    if _pc == 189 then
                                                        r157 = r157 + 1
                                                        l1_r7 = r157 == 198
                                                        if l1_r7 then
                                                            _pc = 210
                                                        else
                                                            _pc = 209
                                                        end
                                                    elseif _pc == 199 then
                                                        r100(78000803, 4)
                                                        r84 = 187477769
                                                        r102()
                                                        l1_r7 = 5
                                                        _pc = 273
                                                    elseif _pc == 207 then
                                                        if l1_r7 <= 1 then
                                                            _pc = 189
                                                        else
                                                            _pc = 199
                                                        end
                                                    elseif _pc == 209 then
                                                        if l1_r7 then
                                                            _pc = 242
                                                        else
                                                            _pc = 221
                                                        end
                                                    elseif _pc == 210 then
                                                        l1_r7 = 12
                                                        _pc = 56
                                                    elseif _pc == 221 then
                                                        l1_r7 = 11
                                                        _pc = 53
                                                    elseif _pc == 235 then
                                                        l1_r7 = 8
                                                        _pc = 130
                                                    elseif _pc == 242 then
                                                        if l1_r7 <= 5 then
                                                            _pc = 180
                                                        else
                                                            _pc = 78
                                                        end
                                                    elseif _pc == 255 then
                                                        if l1_r7 <= 5 then
                                                            _pc = 287
                                                        else
                                                            _pc = 78
                                                        end
                                                    elseif _pc == 261 then
                                                        r155()
                                                        l1_r7 = 8
                                                        _pc = 130
                                                    else
                                                        _deobf_else_2 = true
                                                    end
                                                else
                                                    if _pc == 267 then
                                                        l1_r7 = 10
                                                        _pc = 8
                                                    elseif _pc == 272 then
                                                        if l1_r7 then
                                                            _pc = 242
                                                        else
                                                            _pc = 292
                                                        end
                                                    elseif _pc == 273 then
                                                        l1_r12 = false
                                                        l1_r14 = function()
                                                            l1_r12 = true
                                                            r107 = r107 - r107 % 2 + 1
                                                            r106 = (969205 * r106 + 267051193) % 268435456
                                                            r106 = (359989 * r106 + 11495047) % 268435456
                                                        end
                                                        r104(function()
                                                            r104(l1_r14)
                                                        end)
                                                        if l1_r12 then
                                                            return 2, 318
                                                        else
                                                            _pc = 299
                                                        end
                                                    elseif _pc == 287 then
                                                        if l1_r7 <= 2 then
                                                            _pc = 184
                                                        else
                                                            _pc = 315
                                                        end
                                                    elseif _pc == 292 then
                                                        l1_r7 = 5
                                                        _pc = 273
                                                    elseif _pc == 295 then
                                                        l1_r7 = 2
                                                        _pc = 199
                                                    elseif _pc == 299 then
                                                        l1_r7 = l1_r12
                                                        if l1_r7 then
                                                            _pc = 255
                                                        else
                                                            _pc = 267
                                                        end
                                                    elseif _pc == 309 then
                                                        if l1_r7 then
                                                            _pc = 295
                                                        else
                                                            _pc = 272
                                                        end
                                                    elseif _pc == 312 then
                                                        if l1_r7 <= 4 then
                                                            _pc = 309
                                                        else
                                                            _pc = 273
                                                        end
                                                    elseif _pc == 315 then
                                                        if l1_r7 <= 3 then
                                                            _pc = 261
                                                        else
                                                            _pc = 312
                                                        end
                                                    else
                                                        _deobf_else_2 = true
                                                    end
                                                end
                                            end
                                            if _deobf_else_2 then
                                                l1_r7 = 0
                                                _pc = 235
                                            end
                                        end
                                    end
                                    l1_r7 = 1
                                    l1_r1 = l1_r2
                                    l1_r3 = l1_r10
                                    l1_r4 = l1_r12
                                    l1_r8 = l1_r18
                                    while true do
                                        r157 = r157 + 1
                                        l1_r7 = r157 == 198
                                        if l1_r7 then
                                            l1_r7 = 12
                                            l1_r1 = setmetatable({}, { __index = r82 })
                                            l1_r4 = l1_r1
                                            l1_r10 = false
                                            l1_r1 = r104(function()
                                                l1_r10 = true
                                                local s = l1_r4[nil]
                                                r100(78000803, 4)
                                                r84 = 187477769
                                                r102()
                                            end)
                                            l1_r2 = not l1_r10
                                            if l1_r2 then
                                                l1_r7 = 9
                                                r100(78000803, 4)
                                                r84 = 187477769
                                                r102()
                                                return
                                            else
                                                l1_r7 = 4
                                                l1_r8 = l1_r1
                                                l1_r7 = r103[not l1_r8]
                                                local _sm_r1, _sm_v1 = _cfg_scc_1(309)
                                                if _sm_r1 == 1 then
                                                    return unpack(_sm_v1, 1, _sm_v1.n)
                                                elseif _sm_r1 == 2 and _sm_v1 == 318 then
                                                    break
                                                end
                                            end
                                        else
                                            local _sm_r2, _sm_v2 = _cfg_scc_1(209)
                                            if _sm_r2 == 1 then
                                                return unpack(_sm_v2, 1, _sm_v2.n)
                                            elseif _sm_r2 == 2 and _sm_v2 == 318 then
                                                break
                                            end
                                        end
                                    end
                                    l1_r7 = 6
                                    r100(78000803, 4)
                                    r84 = 187477769
                                    r102()
                                end
                                r3 = setmetatable
                                r4 = { __index = r6, __newindex = r6 }
                                r3(r156, r4)
                                r5 = pcall
                                r3, r4 = r5(r6)
                                r34 = r4
                                r3 = not r3
                                if r103[r3] then
                                    _pc = 4239
                                else
                                    _pc = 4251
                                end
                            elseif _pc == 4331 then
                                r32 = 246
                                _pc = 5676
                            elseif _pc == 4334 then
                                if r137 ~= 133 then
                                    _pc = 3262
                                else
                                    _pc = 4095
                                end
                            elseif _pc == 4336 then
                                if r32 <= 87 then
                                    _pc = 4447
                                else
                                    _pc = 4393
                                end
                            elseif _pc == 4351 then
                                if r32 <= 91 then
                                    _pc = 4262
                                else
                                    _pc = 3935
                                end
                            elseif _pc == 4361 then
                                if r32 <= 98 then
                                    _pc = 4313
                                else
                                    _pc = 4331
                                end
                            elseif _pc == 4364 then
                                r32 = 83
                                r30 = 222
                                _pc = 3901
                            elseif _pc == 4369 then
                                r4 = r38[4]
                                r3 = r38[5] + r4
                                r4 = r4 <= 0
                                r5 = r38[2]
                                r6 = not r4
                                r7 = r3 >= r5
                                r5 = r3 <= r5
                                if r4 then
                                    _pc = 4141
                                else
                                    _pc = 4101
                                end
                            else
                                _deobf_else_9 = true
                            end
                        end
                    else
                        if _pc <= 4502 then
                            if _pc == 4378 then
                                if r32 <= 94 then
                                    _pc = 4135
                                else
                                    _pc = 4142
                                end
                            elseif _pc == 4380 then
                                r7 = r5
                                _pc = 4478
                            elseif _pc == 4447 then
                                r28(192181248, r34, r62)
                                r1 = bit32.bxor(r1, r79)
                                r5 = table.pack
                                r4 = 192181248
                                r28(r4, r5, "pack")
                                r28(192181248, table.clear, "clear")
                                r5 = table.create
                                r4 = 192181248
                                r28(r4, r5, "create")
                                r28(192181248, table.move, "move")
                                r28(192181248, bit32.bor, "bor")
                                r5 = bit32.bnot
                                r4 = 192181248
                                r6 = "bnot"
                                r28(r4, r5, r6)
                                r5 = bit32.bxor
                                r4 = 192181248
                                r6 = "bxor"
                                r28(r4, r5, r6)
                                r32 = 253
                                _pc = 5540
                            elseif _pc == 4462 then
                                r9, r10, r11 = r21.GetChildren(r21)
                                r3 = 0
                                break
                            elseif _pc == 4478 then
                                r38[5] = r3
                                if r7 then
                                    _pc = 4502
                                else
                                    _pc = 4257
                                end
                            elseif _pc == 4484 then
                                if r32 <= 93 then
                                    _pc = 3998
                                else
                                    _pc = 4040
                                end
                            elseif _pc == 4490 then
                                r7 = 1
                                r6 = 1 - r7
                                r4 = 9
                                r3 = {}
                                r5 = r0
                                r3[1] = r4
                                r3[2] = r5
                                r3[3] = r6
                                r3[4] = r7
                                r8 = r38
                                r3[5] = r8
                                r32 = 246
                                r38 = r3
                                _pc = 5676
                            elseif _pc == 4500 then
                                if r32 <= 84 then
                                    _pc = 4508
                                else
                                    _pc = 4510
                                end
                            elseif _pc == 4502 then
                                r32 = 165
                                r21 = r3
                                _pc = 7907
                            else
                                _deobf_else_9 = true
                            end
                        else
                            if _pc == 4508 then
                                if r32 <= 83 then
                                    _pc = 3901
                                else
                                    _pc = 4490
                                end
                            elseif _pc == 4510 then
                                if r32 <= 85 then
                                    _pc = 4369
                                else
                                    _pc = 4200
                                end
                            elseif _pc == 4512 then
                                if r7 then
                                    _pc = 4478
                                else
                                    _pc = 4380
                                end
                            elseif _pc == 4515 then
                                if r32 <= 82 then
                                    _pc = 2421
                                else
                                    _pc = 4895
                                end
                            elseif _pc == 4581 then
                                if r32 <= 110 then
                                    _pc = 3792
                                else
                                    _pc = 2411
                                end
                            elseif _pc == 4618 then
                                if r32 <= 122 then
                                    _pc = 4692
                                else
                                    _pc = 4615
                                end
                            elseif _pc == 4666 then
                                if r32 then
                                    _pc = 9478
                                else
                                    _pc = 4622
                                end
                            elseif _pc == 4669 then
                                r5 = #_ENV.o
                                r3 = r22(9, r5)
                                if r3 then
                                    _pc = 4679
                                else
                                    _pc = 4689
                                end
                            elseif _pc == 4679 then
                                r32 = 213
                                r21 = 243
                                _pc = 9012
                            else
                                _deobf_else_9 = true
                            end
                        end
                    end
                end
            end
        end
    else
        if _pc <= 7228 then
            if _pc <= 5859 then
                if _pc <= 5331 then
                    if _pc <= 4985 then
                        if _pc <= 4810 then
                            if _pc == 4689 then
                                r32 = 143
                                _pc = 21
                            elseif _pc == 4692 then
                                if r32 <= 121 then
                                    _pc = 4669
                                else
                                    _pc = 4701
                                end
                            elseif _pc == 4701 then
                                r38 = r38[3]
                                _ENV[2] = function(...)
                                    local l1_r1, l1_r2, l1_r28
                                    l1_r28 = ...
                                    l1_r1 = l1_r28[5]
                                    if l1_r1 then
                                        return l1_r1
                                    else
                                        l1_r2 = l1_r28[4]
                                        l1_r1 = {
                                            __index = function(...)
                                                local l2_r2, l2_r3, l2_r4, l2_r5, l2_r6, l2_r7, l2_r8, l2_r9, l2_r10, l2_r11, l2_r13, l2_r14, l2_r16, l2_r17, l2_r18, l2_r19, l2_r20, l2_r22, l2_r23, l2_r24, l2_r25, l2_r26, l2_r27, l2_r28, l2_r29, l2_r30, l2_r32
                                                l2_r19, l2_r20 = ...
                                                l2_r2 = bit32.bxor(192524080, 0)
                                                l2_r14 = l2_r19[-2][l2_r20]
                                                l2_r9 = l1_r28[7]
                                                l2_r10 = l1_r2[l2_r14]
                                                l2_r28 = l2_r19[-1]
                                                l2_r3 = buffer.readu8(l2_r9, l2_r10)
                                                l2_r8 = l2_r3
                                                if 124 < l2_r8 then
                                                    if 187 < l2_r8 then
                                                        if l2_r8 <= 218 then
                                                            l2_r4 = bit32.band(l2_r8 // 256, 16383)
                                                            l2_r6 = 2363
                                                            l2_r11 = 4121
                                                        else
                                                            if 225 < l2_r8 then
                                                                if l2_r8 ~= 244 then
                                                                    l2_r5 = l2_r10 + 1
                                                                    l2_r3 = buffer.readu8(l2_r9, l2_r5)
                                                                    if l2_r3 < 128 then
                                                                        l2_r27 = l2_r5 + 1
                                                                    else
                                                                        l2_r16 = buffer.readu8(l2_r9, l2_r5 + 1)
                                                                        if l2_r16 < 128 then
                                                                            l2_r4 = l2_r3 - 128
                                                                            l2_r6 = l2_r16 * 128
                                                                            l2_r3 = l2_r4 + l2_r6
                                                                            l2_r27 = l2_r5 + 2
                                                                        else
                                                                            l2_r22 = buffer.readu8(l2_r9, l2_r5 + 2)
                                                                            if l2_r22 < 128 then
                                                                                l2_r3 = (l2_r3 - 128) * 128 + (l2_r16 - 128) + l2_r22 * 16384
                                                                                l2_r27 = l2_r5 + 3
                                                                            else
                                                                                l2_r25 = l2_r5 + 3
                                                                                l2_r23 = buffer.readu8
                                                                                l2_r24 = l2_r9
                                                                                l2_r23 = l2_r23(l2_r24, l2_r25)
                                                                                l2_r4 = (l2_r3 - 128) * 16384
                                                                                l2_r2 = bit32.bxor(l2_r2, 1771415545)
                                                                                l2_r6 = (l2_r16 - 128) * 128
                                                                                l2_r4 = l2_r4 + l2_r6 + (l2_r22 - 128)
                                                                                l2_r6 = l2_r23 % 128 * 2097152
                                                                                l2_r3 = l2_r4 + l2_r6 + (l2_r23 - l2_r23 % 128) * 2097152
                                                                                l2_r27 = l2_r5 + 4
                                                                                l2_r2 = bit32.bxor(l2_r2, 1771415545)
                                                                                l2_r4 = 3118810064
                                                                            end
                                                                        end
                                                                    end
                                                                    l2_r17 = buffer.tostring
                                                                    l2_r29 = (85 + l2_r14) % 256
                                                                    l2_r23 = buffer.create(l2_r3)
                                                                    l2_r4 = l2_r3 % 4
                                                                    l2_r11 = l2_r3 - l2_r4
                                                                    for l2_r24 = 0, l2_r11 - 1, 4 do
                                                                        l2_r4 = buffer.readu32(l2_r9, l2_r27 + l2_r24)
                                                                        l2_r22 = buffer.writeu32
                                                                        l2_r4 = bit32.bxor(l2_r4, r111[l2_r29])
                                                                        l2_r22(l2_r23, l2_r24, bit32.bxor(l2_r4, 1431655765))
                                                                        l2_r29 = r112[l2_r29]
                                                                    end
                                                                    for l2_r24 = l2_r11, l2_r3 - 1 do
                                                                        l2_r29 = (217 * l2_r29 + 215) % 256
                                                                        l2_r22 = buffer.writeu8
                                                                        l2_r7 = buffer.readu8
                                                                        l2_r4 = l2_r7(l2_r9, l2_r27 + l2_r24)
                                                                        l2_r22(l2_r23, l2_r24, bit32.bxor(bit32.bxor(l2_r4, 85), l2_r29))
                                                                    end
                                                                    l2_r26 = l2_r17(l2_r23)
                                                                    l2_r11 = string.rep
                                                                    l2_r5 = l2_r27 + l2_r3
                                                                    l2_r6 = buffer.readu8
                                                                    l2_r3 = l2_r6(l2_r9, l2_r5)
                                                                    if l2_r3 < 128 then
                                                                        l2_r7 = l2_r5 + 1
                                                                    else
                                                                        l2_r4 = buffer.readu8
                                                                        l2_r6 = bit32.band(3997351951 + 3542831090, 4294967295)
                                                                        l2_r16 = l2_r4(l2_r9, l2_r5 + 1)
                                                                        if l2_r16 < 128 then
                                                                            l2_r4 = l2_r3 - 128
                                                                            l2_r6 = l2_r16 * 128
                                                                            l2_r2 = bit32.bxor(l2_r2, 211093613)
                                                                            l2_r3 = l2_r4 + l2_r6
                                                                            l2_r7 = l2_r5 + 2
                                                                        else
                                                                            l2_r22 = buffer.readu8(l2_r9, l2_r5 + 2)
                                                                            if l2_r22 < 128 then
                                                                                l2_r3 = (l2_r3 - 128) * 128 + (l2_r16 - 128) + l2_r22 * 16384
                                                                                l2_r7 = l2_r5 + 3
                                                                            else
                                                                                l2_r23 = buffer.readu8(l2_r9, l2_r5 + 3)
                                                                                l2_r4 = (l2_r3 - 128) * 16384
                                                                                l2_r6 = l2_r16 - 128
                                                                                l2_r4 = l2_r4 + l2_r6 * 128 + (l2_r22 - 128)
                                                                                l2_r6 = l2_r23 % 128
                                                                                l2_r17 = 3245215745
                                                                                l2_r6 = l2_r6 * 2097152
                                                                                l2_r3 = l2_r4 + l2_r6 + (l2_r23 - l2_r23 % 128) * 2097152
                                                                                l2_r7 = l2_r5 + 4
                                                                            end
                                                                        end
                                                                    end
                                                                    l2_r4 = l2_r11(l2_r26, l2_r3, l2_r7)
                                                                    l2_r13 = l2_r4
                                                                    l2_r3 = 3542831090
                                                                else
                                                                    l2_r3 = _ENV[127](l1_r28, l2_r14, 177)
                                                                    l2_r13 = l2_r3
                                                                end
                                                            elseif 225 <= l2_r8 then
                                                                l2_r16 = l2_r10 + 1
                                                                l2_r17 = (158 + l2_r14) % 256
                                                                l2_r7 = buffer.writeu32
                                                                l2_r11 = r113
                                                                l2_r6 = buffer.readu32
                                                                l2_r3 = l2_r6(l2_r9, l2_r16)
                                                                l2_r3 = bit32.bxor(l2_r3, r111[l2_r17])
                                                                l2_r2 = bit32.bxor(l2_r2, 1771415545)
                                                                l2_r6 = bit32.bxor(l2_r3, 2661195422)
                                                                l2_r5 = 0
                                                                l2_r7(l2_r11, l2_r5, l2_r6)
                                                                l2_r17 = r112[l2_r17]
                                                                l2_r7 = buffer.writeu32
                                                                l2_r11 = r113
                                                                l2_r6 = buffer.readu32
                                                                l2_r3 = l2_r6(l2_r9, l2_r16 + 4)
                                                                l2_r3 = bit32.bxor(l2_r3, r111[l2_r17])
                                                                l2_r7(l2_r11, 4, bit32.bxor(l2_r3, 2661195422))
                                                                l2_r3 = l2_r2
                                                                l2_r3 = r112[l2_r17]
                                                                l2_r4 = r113
                                                                l2_r3 = buffer.readf32(l2_r4, 0)
                                                                l2_r5 = buffer.readi32(l2_r4, 4)
                                                                l2_r4 = r61
                                                                l2_r16 = l2_r4(l2_r3, l2_r5)
                                                                l2_r13 = l2_r16
                                                                l2_r3 = 1659635913 + 111779632
                                                            else
                                                                l2_r5 = l2_r10 + 1
                                                                l2_r3 = buffer.readu8(l2_r9, l2_r5)
                                                                if l2_r3 < 128 then
                                                                    l2_r26 = l2_r5 + 1
                                                                else
                                                                    l2_r16 = buffer.readu8(l2_r9, l2_r5 + 1)
                                                                    l2_r6 = bit32.bor(1771415545, 94711451)
                                                                    if l2_r16 < 128 then
                                                                        l2_r3 = l2_r3 - 128 + l2_r16 * 128
                                                                        l2_r26 = l2_r5 + 2
                                                                    else
                                                                        l2_r22 = buffer.readu8(l2_r9, l2_r5 + 2)
                                                                        if l2_r22 < 128 then
                                                                            l2_r3 = (l2_r3 - 128) * 128 + (l2_r16 - 128) + l2_r22 * 16384
                                                                            l2_r26 = l2_r5 + 3
                                                                        else
                                                                            l2_r4 = buffer.readu8
                                                                            l2_r25 = l2_r5 + 3
                                                                            l2_r2 = bit32.bxor(l2_r2, 2197382)
                                                                            l2_r23 = l2_r4(l2_r9, l2_r25)
                                                                            l2_r4 = l2_r3 - 128
                                                                            l2_r6 = bit32.bxor(3997351951, l2_r2)
                                                                            l2_r4 = l2_r4 * 16384 + (l2_r16 - 128) * 128 + (l2_r22 - 128)
                                                                            l2_r4 = l2_r4 + l2_r23 % 128 * 2097152
                                                                            l2_r6 = (l2_r23 - l2_r23 % 128) * 2097152
                                                                            l2_r2 = bit32.bxor(l2_r2, 3843745977)
                                                                            l2_r3 = l2_r4 + l2_r6
                                                                            l2_r26 = l2_r5 + 4
                                                                        end
                                                                    end
                                                                end
                                                                l2_r24 = (51 + l2_r14) % 256
                                                                l2_r17 = l2_r3 - l2_r3 % 4
                                                                l2_r13 = buffer.create(l2_r3)
                                                                l2_r5 = l2_r17 - 1
                                                                l2_r4 = 0
                                                                l2_r6 = 4
                                                                for l2_r16 = l2_r4, l2_r5, l2_r6 do
                                                                    l2_r11 = buffer.writeu32
                                                                    l2_r4 = buffer.readu32(l2_r9, l2_r26 + l2_r16)
                                                                    l2_r5 = r111[l2_r24]
                                                                    l2_r11(l2_r13, l2_r16, bit32.bxor(bit32.bxor(l2_r4, l2_r5), 858993459))
                                                                    l2_r24 = r112[l2_r24]
                                                                end
                                                                for l2_r11 = l2_r17, l2_r3 - 1 do
                                                                    l2_r24 = (217 * l2_r24 + 215) % 256
                                                                    l2_r7 = buffer.writeu8
                                                                    l2_r6 = buffer.readu8
                                                                    l2_r3 = l2_r6(l2_r9, l2_r26 + l2_r11)
                                                                    l2_r6 = bit32.bxor(bit32.bxor(l2_r3, 51), l2_r24)
                                                                    l2_r3 = l2_r7
                                                                    l2_r4 = l2_r13
                                                                    l2_r3(l2_r4, l2_r11, l2_r6)
                                                                end
                                                            end
                                                            l2_r19[l2_r20] = l2_r13
                                                            return l2_r13
                                                        end
                                                    else
                                                        if l2_r8 <= 165 then
                                                            if 151 < l2_r8 then
                                                                if l2_r8 ~= 165 then
                                                                    l2_r16 = l2_r10 + 1
                                                                    l2_r17 = (15 + l2_r14) % 256
                                                                    l2_r7 = buffer.writeu32
                                                                    l2_r11 = r113
                                                                    l2_r6 = buffer.readu32
                                                                    l2_r5 = l2_r16
                                                                    l2_r3 = l2_r6(l2_r9, l2_r5)
                                                                    l2_r7(l2_r11, 0, bit32.bxor(bit32.bxor(l2_r3, r111[l2_r17]), 252645135))
                                                                    l2_r17 = r112[l2_r17]
                                                                    l2_r11 = r113
                                                                    l2_r7 = buffer.writeu32
                                                                    l2_r3 = buffer.readu32(l2_r9, l2_r16 + 4)
                                                                    l2_r7(l2_r11, 4, bit32.bxor(bit32.bxor(l2_r3, r111[l2_r17]), 252645135))
                                                                    l2_r4 = r113
                                                                    l2_r3 = buffer.readu32(l2_r4, 0)
                                                                    l2_r3 = buffer.readu32(l2_r4, 4)
                                                                    l2_r13 = l2_r3
                                                                    if l2_r3 ~= 0 then
                                                                        if 2147483648 <= l2_r3 then
                                                                            l2_r3 = l2_r3 - 4294967296.0
                                                                        end
                                                                        l2_r13 = l2_r3 * 4294967296.0 + l2_r13
                                                                    end
                                                                else
                                                                    l2_r16 = l2_r10 + 1
                                                                    l2_r3 = 30 + l2_r14
                                                                    l2_r11 = r113
                                                                    l2_r17 = l2_r3 % 256
                                                                    l2_r3 = buffer.readu32(l2_r9, l2_r16)
                                                                    l2_r6 = bit32.bxor(bit32.bxor(l2_r3, r111[l2_r17]), 505290270)
                                                                    l2_r5 = 0
                                                                    l2_r3 = buffer.writeu32
                                                                    l2_r4 = l2_r11
                                                                    l2_r3(l2_r4, l2_r5, l2_r6)
                                                                    l2_r17 = r112[l2_r17]
                                                                    l2_r7 = buffer.writeu32
                                                                    l2_r11 = r113
                                                                    l2_r6 = buffer.readu32
                                                                    l2_r4 = l2_r2
                                                                    l2_r3 = l2_r6(l2_r9, l2_r16 + 4)
                                                                    l2_r2 = bit32.bxor(l2_r2, 2074462022)
                                                                    l2_r3 = bit32.bxor(l2_r3, r111[l2_r17])
                                                                    l2_r7(l2_r11, 4, bit32.bxor(l2_r3, 505290270))
                                                                    l2_r17 = r112[l2_r17]
                                                                    l2_r11 = r113
                                                                    l2_r7 = buffer.writeu32
                                                                    l2_r3 = buffer.readu32(l2_r9, l2_r16 + 8)
                                                                    l2_r4 = r111[l2_r17]
                                                                    l2_r7(l2_r11, 8, bit32.bxor(bit32.bxor(l2_r3, l2_r4), 505290270))
                                                                    l2_r3 = r112[l2_r17]
                                                                    l2_r4 = r113
                                                                    l2_r3 = buffer.readf32(l2_r4, 0)
                                                                    l2_r11 = buffer.readf32
                                                                    l2_r7 = 4
                                                                    l2_r5 = l2_r11(l2_r4, l2_r7)
                                                                    l2_r18 = 8
                                                                    l2_r16 = buffer.readf32
                                                                    l2_r17 = l2_r4
                                                                    l2_r16 = l2_r16(l2_r17, l2_r18)
                                                                    l2_r22 = vector.create
                                                                    l2_r23 = l2_r3
                                                                    l2_r22 = l2_r22(l2_r23, l2_r5, l2_r16)
                                                                    l2_r13 = l2_r22
                                                                    l2_r3 = 192524080
                                                                    l2_r3 = 488112128 + 3357765439
                                                                end
                                                            else
                                                                l2_r16 = l2_r10 + 1
                                                                l2_r11 = r113
                                                                l2_r17 = (191 + l2_r14) % 256
                                                                l2_r7 = buffer.writeu32
                                                                l2_r3 = buffer.readu32(l2_r9, l2_r16)
                                                                l2_r4 = r111[l2_r17]
                                                                l2_r7(l2_r11, 0, bit32.bxor(bit32.bxor(l2_r3, l2_r4), 3217014719))
                                                                l2_r17 = r112[l2_r17]
                                                                l2_r11 = r113
                                                                l2_r7 = buffer.writeu32
                                                                l2_r3 = buffer.readu32(l2_r9, l2_r16 + 4)
                                                                l2_r4 = r111[l2_r17]
                                                                l2_r6 = bit32.bxor(bit32.bxor(l2_r3, l2_r4), 3217014719)
                                                                l2_r2 = bit32.bxor(l2_r2, 1771415545)
                                                                l2_r5 = 4
                                                                l2_r7(l2_r11, l2_r5, l2_r6)
                                                                l2_r17 = r112[l2_r17]
                                                                l2_r7 = buffer.writeu32
                                                                l2_r11 = r113
                                                                l2_r6 = buffer.readu32
                                                                l2_r3 = l2_r6(l2_r9, l2_r16 + 8)
                                                                l2_r6 = bit32.bxor(bit32.bxor(l2_r3, r111[l2_r17]), 3217014719)
                                                                l2_r7(l2_r11, 8, l2_r6)
                                                                l2_r3 = r112[l2_r17]
                                                                l2_r4 = r113
                                                                l2_r3 = buffer.readf32(l2_r4, 0)
                                                                l2_r11 = buffer.readf32
                                                                l2_r5 = l2_r11(l2_r4, 4)
                                                                l2_r18 = 8
                                                                l2_r16 = buffer.readf32
                                                                l2_r17 = l2_r4
                                                                l2_r16 = l2_r16(l2_r17, l2_r18)
                                                                l2_r22 = r76(l2_r3, l2_r5, l2_r16)
                                                                l2_r13 = l2_r22
                                                                l2_r3 = bit32.bxor(2279041014, 192524080)
                                                            end
                                                        elseif 171 < l2_r8 then
                                                            if l2_r8 ~= 179 then
                                                                l2_r16 = l2_r10 + 1
                                                                l2_r17 = (162 + l2_r14) % 256
                                                                l2_r7 = buffer.writeu32
                                                                l2_r11 = r113
                                                                l2_r6 = buffer.readu32
                                                                l2_r5 = l2_r16
                                                                l2_r3 = l2_r6(l2_r9, l2_r5)
                                                                l2_r6 = bit32.bxor(bit32.bxor(l2_r3, r111[l2_r17]), 2728567458)
                                                                l2_r7(l2_r11, 0, l2_r6)
                                                                l2_r17 = r112[l2_r17]
                                                                l2_r11 = r113
                                                                l2_r7 = buffer.writeu32
                                                                l2_r3 = buffer.readu32(l2_r9, l2_r16 + 4)
                                                                l2_r4 = r111[l2_r17]
                                                                l2_r7(l2_r11, 4, bit32.bxor(bit32.bxor(l2_r3, l2_r4), 2728567458))
                                                                l2_r2 = bit32.bxor(l2_r2, 5413733)
                                                                l2_r17 = r112[l2_r17]
                                                                l2_r7 = buffer.writeu32
                                                                l2_r11 = r113
                                                                l2_r3 = buffer.readu32(l2_r9, l2_r16 + 8)
                                                                l2_r6 = bit32.bxor(bit32.bxor(l2_r3, r111[l2_r17]), 2728567458)
                                                                l2_r5 = 8
                                                                l2_r7(l2_r11, l2_r5, l2_r6)
                                                                l2_r3 = r112[l2_r17]
                                                                l2_r4 = r113
                                                                l2_r11 = buffer.readf32
                                                                l2_r3 = buffer.readf32(l2_r4, 0)
                                                                l2_r5 = l2_r11(l2_r4, 4)
                                                                l2_r6 = buffer.readf32
                                                                l2_r4 = r77
                                                                l2_r16 = l2_r6(l2_r4, 8)
                                                                l2_r22 = l2_r4
                                                                l2_r23 = l2_r3
                                                                l2_r22 = l2_r22(l2_r23, l2_r5, l2_r16)
                                                                l2_r13 = l2_r22
                                                                l2_r2 = bit32.bxor(l2_r2, 380559141)
                                                                l2_r3 = bit32.bxor(354283109, 2089306524)
                                                                l2_r5 = 187380821 ~= 187380821
                                                                l2_r3 = 187380821
                                                            else
                                                                l2_r3 = l2_r10 + 1
                                                                l2_r2 = bit32.bxor(l2_r2, 385631296)
                                                                l2_r4 = 126 + l2_r14
                                                                l2_r11 = r113
                                                                l2_r16 = l2_r4 % 256
                                                                l2_r7 = buffer.writeu32
                                                                l2_r3 = buffer.readu32(l2_r9, l2_r3)
                                                                l2_r4 = r111[l2_r16]
                                                                l2_r7(l2_r11, 0, bit32.bxor(bit32.bxor(l2_r3, l2_r4), 2122219134))
                                                                l2_r4 = r113
                                                                l2_r6 = buffer.readf32
                                                                l2_r5 = 0
                                                                l2_r3 = l2_r6(l2_r4, l2_r5)
                                                                l2_r13 = l2_r3
                                                            end
                                                        elseif 171 <= l2_r8 then
                                                            l2_r3 = l2_r10 + 1
                                                            l2_r4 = 217 * ((185 + l2_r14) % 256) + 215
                                                            l2_r18 = l2_r4 % 256
                                                            l2_r7 = buffer.writeu8
                                                            l2_r11 = r113
                                                            l2_r6 = buffer.readu8
                                                            l2_r5 = l2_r3
                                                            l2_r3 = l2_r6(l2_r9, l2_r5)
                                                            l2_r6 = bit32.bxor(bit32.bxor(l2_r3, 185), l2_r18)
                                                            l2_r3 = l2_r2
                                                            l2_r7(l2_r11, 0, l2_r6)
                                                            l2_r3 = buffer.readu8(r113, 0)
                                                            l2_r13 = l2_r3 ~= 66
                                                            l2_r3 = 192524080
                                                        else
                                                            l2_r5 = l2_r10 + 1
                                                            l2_r3 = buffer.readu8(l2_r9, l2_r5)
                                                            if l2_r3 < 128 then
                                                                l2_r6 = l2_r5 + 1
                                                            else
                                                                l2_r16 = buffer.readu8(l2_r9, l2_r5 + 1)
                                                                if l2_r16 < 128 then
                                                                    l2_r3 = l2_r3 - 128 + l2_r16 * 128
                                                                    l2_r6 = l2_r5 + 2
                                                                else
                                                                    l2_r22 = buffer.readu8(l2_r9, l2_r5 + 2)
                                                                    if l2_r22 < 128 then
                                                                        l2_r4 = (l2_r3 - 128) * 128 + (l2_r16 - 128)
                                                                        l2_r7 = l2_r22 * 16384
                                                                        l2_r3 = l2_r4 + l2_r7
                                                                        l2_r6 = l2_r5 + 3
                                                                    else
                                                                        l2_r2 = bit32.bxor(l2_r2, 2225936406)
                                                                        l2_r23 = buffer.readu8(l2_r9, l2_r5 + 3)
                                                                        l2_r4 = (l2_r3 - 128) * 16384
                                                                        l2_r4 = l2_r4 + (l2_r16 - 128) * 128 + (l2_r22 - 128) + l2_r23 % 128 * 2097152
                                                                        l2_r7 = (l2_r23 - l2_r23 % 128) * 2097152
                                                                        l2_r3 = l2_r4 + l2_r7
                                                                        l2_r6 = l2_r5 + 4
                                                                        l2_r4 = 160737056
                                                                    end
                                                                end
                                                            end
                                                            l2_r11 = table.create
                                                            l2_r4 = buffer.readu8(l2_r9, l2_r6)
                                                            l2_r25 = l2_r6 + 1
                                                            l2_r22 = l2_r11(l2_r3, l2_r4, l2_r25)
                                                            l2_r13 = l2_r22
                                                        end
                                                        l2_r19[l2_r20] = l2_r13
                                                        return l2_r13
                                                    end
                                                else
                                                    if l2_r8 <= 34 then
                                                        if l2_r8 <= 15 then
                                                            if l2_r8 <= 10 then
                                                                l2_r16 = l2_r10 + 1
                                                                l2_r17 = (133 + l2_r14) % 256
                                                                l2_r7 = buffer.writeu32
                                                                l2_r11 = r113
                                                                l2_r6 = buffer.readu32
                                                                l2_r5 = l2_r16
                                                                l2_r3 = l2_r6(l2_r9, l2_r5)
                                                                l2_r6 = bit32.bxor(bit32.bxor(l2_r3, r111[l2_r17]), 2240120197)
                                                                l2_r3 = 3997351951
                                                                l2_r7(l2_r11, 0, l2_r6)
                                                                l2_r17 = r112[l2_r17]
                                                                l2_r2 = bit32.bxor(l2_r2, 125829120)
                                                                l2_r7 = buffer.writeu32
                                                                l2_r11 = r113
                                                                l2_r6 = buffer.readu32
                                                                l2_r3 = l2_r6(l2_r9, l2_r16 + 4)
                                                                l2_r6 = bit32.bxor(bit32.bxor(l2_r3, r111[l2_r17]), 2240120197)
                                                                l2_r5 = 4
                                                                l2_r3 = l2_r7
                                                                l2_r4 = l2_r11
                                                                l2_r3(l2_r4, l2_r5, l2_r6)
                                                                l2_r17 = r112[l2_r17]
                                                                l2_r7 = buffer.writeu32
                                                                l2_r11 = r113
                                                                l2_r6 = buffer.readu32
                                                                l2_r5 = l2_r16 + 8
                                                                l2_r3 = l2_r6(l2_r9, l2_r5)
                                                                l2_r6 = bit32.bxor(bit32.bxor(l2_r3, r111[l2_r17]), 2240120197)
                                                                l2_r5 = 8
                                                                l2_r3 = l2_r7
                                                                l2_r4 = l2_r11
                                                                l2_r3(l2_r4, l2_r5, l2_r6)
                                                                l2_r17 = r112[l2_r17]
                                                                l2_r11 = r113
                                                                l2_r3 = buffer.readu32(l2_r9, l2_r16 + 12)
                                                                l2_r7 = buffer.writeu32
                                                                l2_r6 = bit32.bxor(bit32.bxor(l2_r3, r111[l2_r17]), 2240120197)
                                                                l2_r7(l2_r11, 12, l2_r6)
                                                                l2_r3 = r112[l2_r17]
                                                                l2_r4 = r113
                                                                l2_r5 = 0
                                                                l2_r3 = buffer.readf32
                                                                l2_r3 = l2_r3(l2_r4, l2_r5)
                                                                l2_r5 = buffer.readf32(l2_r4, 4)
                                                                l2_r16 = buffer.readf32(l2_r4, 8)
                                                                l2_r24 = 12
                                                                l2_r22 = buffer.readf32
                                                                l2_r23 = l2_r4
                                                                l2_r22 = l2_r22(l2_r23, l2_r24)
                                                                l2_r23 = r78(l2_r3, l2_r5, l2_r16, l2_r22)
                                                                l2_r13 = l2_r23
                                                                l2_r3 = 1989105449 - 217689904
                                                                l2_r3 = bit32.bxor(125829120, 3921854479)
                                                            elseif l2_r8 ~= 14 then
                                                                l2_r16 = l2_r10 + 1
                                                                l2_r3 = bit32.band(1771415545 - 3997351951, 4294967295)
                                                                l2_r23 = (217 * ((161 + l2_r14) % 256) + 215) % 256
                                                                l2_r7 = buffer.writeu8
                                                                l2_r11 = r113
                                                                l2_r6 = buffer.readu8
                                                                l2_r3 = l2_r6(l2_r9, l2_r16)
                                                                l2_r7(l2_r11, 0, bit32.bxor(bit32.bxor(l2_r3, 161), l2_r23))
                                                                l2_r18 = (217 * l2_r23 + 215) % 256
                                                                l2_r7 = buffer.writeu8
                                                                l2_r11 = r113
                                                                l2_r3 = buffer.readu8(l2_r9, l2_r16 + 1)
                                                                l2_r6 = bit32.bxor(bit32.bxor(l2_r3, 161), l2_r18)
                                                                l2_r7(l2_r11, 1, l2_r6)
                                                                l2_r4 = r113
                                                                l2_r3 = l2_r2
                                                                if l2_r3 == 192524080 then
                                                                end
                                                                l2_r3 = buffer.readi16(l2_r4, 0)
                                                                l2_r13 = l2_r3
                                                            else
                                                                l2_r3 = l2_r10 + 1
                                                                l2_r4 = 217 * ((17 + l2_r14) % 256) + 215
                                                                l2_r18 = l2_r4 % 256
                                                                l2_r7 = buffer.writeu8
                                                                l2_r11 = r113
                                                                l2_r6 = buffer.readu8
                                                                l2_r5 = l2_r3
                                                                l2_r3 = l2_r6(l2_r9, l2_r5)
                                                                l2_r6 = bit32.bxor(bit32.bxor(l2_r3, 17), l2_r18)
                                                                l2_r5 = 0
                                                                l2_r4 = l2_r11
                                                                l2_r7(l2_r4, l2_r5, l2_r6)
                                                                l2_r3 = 3997351951 + 227139901 == 260488049
                                                                l2_r3 = buffer.readu8(r113, 0)
                                                                l2_r13 = l2_r3
                                                            end
                                                        elseif l2_r8 <= 24 then
                                                            if 24 <= l2_r8 then
                                                                l2_r16 = l2_r10 + 1
                                                                l2_r17 = (221 + l2_r14) % 256
                                                                l2_r7 = buffer.writeu32
                                                                l2_r11 = r113
                                                                l2_r6 = buffer.readu32
                                                                l2_r3 = l2_r6(l2_r9, l2_r16)
                                                                l2_r3 = bit32.bxor(l2_r3, r111[l2_r17])
                                                                l2_r7(l2_r11, 0, bit32.bxor(l2_r3, 3722304989))
                                                                l2_r17 = r112[l2_r17]
                                                                l2_r11 = r113
                                                                l2_r3 = buffer.readu32(l2_r9, l2_r16 + 4)
                                                                l2_r7 = buffer.writeu32
                                                                l2_r2 = bit32.bxor(l2_r2, 1771415545)
                                                                l2_r6 = bit32.bxor(bit32.bxor(l2_r3, r111[l2_r17]), 3722304989)
                                                                l2_r3 = 1771415545
                                                                l2_r5 = 4
                                                                l2_r7(l2_r11, l2_r5, l2_r6)
                                                                l2_r4 = r113
                                                                l2_r6 = buffer.readf32
                                                                l2_r3 = l2_r6(l2_r4, 0)
                                                                l2_r5 = buffer.readf32(l2_r4, 4)
                                                                l2_r16 = r64(l2_r3, l2_r5)
                                                                l2_r13 = l2_r16
                                                                l2_r3 = bit32.bxor(679510393, 1091905152)
                                                            else
                                                                l2_r3 = l2_r10 + 1
                                                                l2_r18 = (217 * ((81 + l2_r14) % 256) + 215) % 256
                                                                l2_r7 = buffer.writeu8
                                                                l2_r11 = r113
                                                                l2_r3 = buffer.readu8(l2_r9, l2_r3)
                                                                l2_r3 = bit32.bxor(l2_r3, 81)
                                                                l2_r7(l2_r11, 0, bit32.bxor(l2_r3, l2_r18))
                                                                l2_r4 = r113
                                                                l2_r6 = buffer.readu8
                                                                l2_r3 = l2_r6(l2_r4, 0)
                                                                l2_r13 = -l2_r3
                                                            end
                                                        elseif l2_r8 ~= 25 then
                                                            l2_r3 = l2_r10 + 1
                                                            l2_r16 = (34 + l2_r14) % 256
                                                            l2_r4 = 3997351951
                                                            l2_r11 = r113
                                                            l2_r7 = buffer.writeu32
                                                            l2_r3 = buffer.readu32(l2_r9, l2_r3)
                                                            l2_r4 = r111[l2_r16]
                                                            l2_r7(l2_r11, 0, bit32.bxor(bit32.bxor(l2_r3, l2_r4), 572662306))
                                                            l2_r4 = r113
                                                            l2_r6 = buffer.readi32
                                                            l2_r3 = l2_r6(l2_r4, 0)
                                                            l2_r13 = l2_r3
                                                        else
                                                            l2_r3 = l2_r10 + 1
                                                            l2_r16 = (9 + l2_r14) % 256
                                                            l2_r2 = bit32.bxor(l2_r2, 479919559)
                                                            l2_r11 = r113
                                                            l2_r7 = buffer.writeu32
                                                            l2_r3 = buffer.readu32(l2_r9, l2_r3)
                                                            l2_r4 = r111[l2_r16]
                                                            l2_r6 = bit32.bxor(bit32.bxor(l2_r3, l2_r4), 151587081)
                                                            l2_r7(l2_r11, 0, l2_r6)
                                                            l2_r4 = r113
                                                            l2_r3 = buffer.readu32(l2_r4, 0)
                                                            l2_r13 = l2_r3
                                                        end
                                                    elseif 104 < l2_r8 then
                                                        if 113 < l2_r8 then
                                                            if l2_r8 ~= 118 then
                                                                l2_r5 = l2_r10 + 1
                                                                l2_r3 = buffer.readu8(l2_r9, l2_r5)
                                                                if l2_r3 < 128 then
                                                                    l2_r26 = l2_r5 + 1
                                                                    l2_r4 = bit32.band(1578891465 - 4102443216, 4294967295)
                                                                else
                                                                    l2_r16 = buffer.readu8(l2_r9, l2_r5 + 1)
                                                                    if l2_r16 < 128 then
                                                                        l2_r3 = l2_r3 - 128 + l2_r16 * 128
                                                                        l2_r26 = l2_r5 + 2
                                                                    else
                                                                        l2_r22 = buffer.readu8(l2_r9, l2_r5 + 2)
                                                                        if l2_r22 < 128 then
                                                                            l2_r4 = (l2_r3 - 128) * 128 + (l2_r16 - 128)
                                                                            l2_r6 = l2_r22 * 16384
                                                                            l2_r3 = l2_r4 + l2_r6
                                                                            l2_r26 = l2_r5 + 3
                                                                        else
                                                                            l2_r23 = buffer.readu8(l2_r9, l2_r5 + 3)
                                                                            l2_r2 = bit32.bxor(l2_r2, 3997351951)
                                                                            l2_r4 = (l2_r3 - 128) * 16384
                                                                            l2_r6 = l2_r16 - 128
                                                                            l2_r4 = l2_r4 + l2_r6 * 128 + (l2_r22 - 128)
                                                                            l2_r6 = l2_r23 % 128
                                                                            l2_r3 = l2_r4 + l2_r6 * 2097152 + (l2_r23 - l2_r23 % 128) * 2097152
                                                                            l2_r26 = l2_r5 + 4
                                                                            l2_r4 = 3825352719
                                                                        end
                                                                    end
                                                                end
                                                                l2_r13 = buffer.create(l2_r3)
                                                                buffer.copy(l2_r13, 0, l2_r9, l2_r26, l2_r3)
                                                            else
                                                                l2_r16 = l2_r10 + 1
                                                                l2_r17 = (133 + l2_r14) % 256
                                                                l2_r7 = buffer.writeu32
                                                                l2_r11 = r113
                                                                l2_r6 = buffer.readu32
                                                                l2_r5 = l2_r16
                                                                l2_r3 = l2_r6(l2_r9, l2_r5)
                                                                l2_r6 = bit32.bxor(bit32.bxor(l2_r3, r111[l2_r17]), 2240120197)
                                                                l2_r5 = 0
                                                                l2_r3 = l2_r7
                                                                l2_r4 = l2_r11
                                                                l2_r3(l2_r4, l2_r5, l2_r6)
                                                                l2_r17 = r112[l2_r17]
                                                                l2_r7 = buffer.writeu32
                                                                l2_r11 = r113
                                                                l2_r6 = buffer.readu32
                                                                l2_r5 = l2_r16 + 4
                                                                l2_r3 = l2_r6(l2_r9, l2_r5)
                                                                l2_r6 = bit32.bxor(bit32.bxor(l2_r3, r111[l2_r17]), 2240120197)
                                                                l2_r7(l2_r11, 4, l2_r6)
                                                                l2_r3 = r112[l2_r17]
                                                                l2_r3 = buffer.readf64(r113, 0)
                                                                l2_r2 = bit32.bxor(l2_r2, 177398585)
                                                                l2_r13 = l2_r3
                                                                l2_r3 = 32197641
                                                                l2_r3 = l2_r3 + 3965154310
                                                            end
                                                        elseif l2_r8 < 113 then
                                                            l2_r16 = l2_r10 + 1
                                                            l2_r23 = (217 * ((15 + l2_r14) % 256) + 215) % 256
                                                            l2_r7 = buffer.writeu8
                                                            l2_r11 = r113
                                                            l2_r6 = buffer.readu8
                                                            l2_r3 = l2_r6(l2_r9, l2_r16)
                                                            l2_r6 = bit32.bxor(bit32.bxor(l2_r3, 15), l2_r23)
                                                            l2_r2 = bit32.bxor(l2_r2, 501896653)
                                                            l2_r7(l2_r11, 0, l2_r6)
                                                            l2_r4 = 217 * l2_r23
                                                            l2_r11 = r113
                                                            l2_r3 = buffer.readu8(l2_r9, l2_r16 + 1)
                                                            l2_r18 = (l2_r4 + 215) % 256
                                                            buffer.writeu8(l2_r11, 1, bit32.bxor(bit32.bxor(l2_r3, 15), l2_r18))
                                                            l2_r3 = buffer.readu16(r113, 0)
                                                            l2_r13 = l2_r3
                                                            l2_r2 = bit32.bxor(l2_r2, 501896653)
                                                            l2_r3 = bit32.bxor(0, 1771415545)
                                                        else
                                                            l2_r5 = l2_r10 + 1
                                                            l2_r6 = buffer.readu8
                                                            l2_r3 = 1771415545 + 2024809172
                                                            l2_r3 = l2_r6(l2_r9, l2_r5)
                                                            l2_r6 = l2_r3
                                                            type _DEOBF_WARNING_2 = nil -- [DEOBF WARNING: irreducible CFG with 31 blocks at pc=1211]
                                                            local _pc = 1211
                                                            while true do
                                                                if _pc == 1211 then
                                                                    if l2_r6 < 128 then
                                                                        _pc = 1998
                                                                    else
                                                                        _pc = 1860
                                                                    end
                                                                elseif _pc == 1998 then
                                                                    l2_r26 = l2_r5 + 1
                                                                    _pc = 2083
                                                                elseif _pc == 1860 then
                                                                    l2_r18 = l2_r5 + 1
                                                                    l2_r16 = buffer.readu8(l2_r9, l2_r18)
                                                                    if l2_r16 < 128 then
                                                                        _pc = 1868
                                                                    else
                                                                        _pc = 2006
                                                                    end
                                                                elseif _pc == 2083 then
                                                                    l2_r17 = buffer.tostring
                                                                    l2_r29 = (85 + l2_r14) % 256
                                                                    l2_r23 = buffer.create(l2_r6)
                                                                    l2_r11 = l2_r6 - l2_r6 % 4
                                                                    _pc = 1852
                                                                elseif _pc == 1868 then
                                                                    l2_r6 = l2_r6 - 128 + l2_r16 * 128
                                                                    l2_r26 = l2_r5 + 2
                                                                    _pc = 2083
                                                                elseif _pc == 2006 then
                                                                    l2_r22 = buffer.readu8(l2_r9, l2_r5 + 2)
                                                                    l2_r3 = 3997351951
                                                                    if l2_r22 < 128 then
                                                                        _pc = 2019
                                                                    else
                                                                        _pc = 2067
                                                                    end
                                                                elseif _pc == 1852 then
                                                                    break
                                                                elseif _pc == 2019 then
                                                                    l2_r3 = (l2_r6 - 128) * 128 + (l2_r16 - 128)
                                                                    l2_r4 = l2_r22 * 16384
                                                                    l2_r6 = l2_r3 + l2_r4
                                                                    l2_r26 = l2_r5 + 3
                                                                    _pc = 2051
                                                                elseif _pc == 2067 then
                                                                    l2_r23 = buffer.readu8(l2_r9, l2_r5 + 3)
                                                                    l2_r3 = (l2_r6 - 128) * 16384
                                                                    l2_r4 = (l2_r16 - 128) * 128
                                                                    l2_r6 = l2_r3 + l2_r4 + (l2_r22 - 128) + l2_r23 % 128 * 2097152 + (l2_r23 - l2_r23 % 128) * 2097152
                                                                    l2_r26 = l2_r5 + 4
                                                                    _pc = 2051
                                                                elseif _pc == 2001 then
                                                                    if true then
                                                                        _pc = 1890
                                                                    else
                                                                        _pc = 1987
                                                                    end
                                                                elseif _pc == 2051 then
                                                                    l2_r4 = l2_r2 + 465786572 ~= 184309651
                                                                    l2_r3 = bit32.band(1567728509 - 1865343854, 4294967295)
                                                                    if l2_r4 then
                                                                        _pc = 2083
                                                                    else
                                                                        _pc = 300
                                                                    end
                                                                elseif _pc == 1890 then
                                                                    l2_r3 = buffer.readu32(l2_r9, l2_r26 + l2_r24)
                                                                    l2_r22 = buffer.writeu32
                                                                    l2_r3 = bit32.bxor(l2_r3, r111[l2_r29])
                                                                    l2_r22(l2_r23, l2_r24, bit32.bxor(l2_r3, 1431655765))
                                                                    l2_r29 = r112[l2_r29]
                                                                    if true then
                                                                        _pc = 1890
                                                                    else
                                                                        _pc = 1987
                                                                    end
                                                                elseif _pc == 1987 then
                                                                    break
                                                                elseif _pc == 300 then
                                                                    l2_r3 = buffer.readi16(l2_r4, 0)
                                                                    l2_r13 = l2_r3
                                                                    break
                                                                elseif _pc == 1882 then
                                                                    if true then
                                                                        _pc = 1906
                                                                    else
                                                                        _pc = 1915
                                                                    end
                                                                elseif _pc == 1906 then
                                                                    l2_r29 = (217 * l2_r29 + 215) % 256
                                                                    l2_r22 = buffer.writeu8
                                                                    l2_r5 = l2_r26 + l2_r24
                                                                    l2_r3 = buffer.readu8
                                                                    l2_r4 = l2_r9
                                                                    l2_r3 = l2_r3(l2_r4, l2_r5)
                                                                    l2_r22(l2_r23, l2_r24, bit32.bxor(bit32.bxor(l2_r3, 85), l2_r29))
                                                                    if true then
                                                                        _pc = 1906
                                                                    else
                                                                        _pc = 1915
                                                                    end
                                                                elseif _pc == 1915 then
                                                                    l2_r23 = l2_r17(l2_r23)
                                                                    l2_r5 = l2_r26 + l2_r6
                                                                    l2_r3 = buffer.readu8
                                                                    l2_r4 = l2_r9
                                                                    l2_r3 = l2_r3(l2_r4, l2_r5)
                                                                    l2_r7 = l2_r3
                                                                    if l2_r7 < 128 then
                                                                        _pc = 2092
                                                                    else
                                                                        _pc = 1978
                                                                    end
                                                                elseif _pc == 2092 then
                                                                    l2_r13 = 0
                                                                    break
                                                                elseif _pc == 1978 then
                                                                    l2_r17 = l2_r9
                                                                    l2_r18 = l2_r5 + 1
                                                                    l2_r16 = buffer.readu8(l2_r17, l2_r18)
                                                                    if l2_r16 < 128 then
                                                                        _pc = 1972
                                                                    else
                                                                        _pc = 1952
                                                                    end
                                                                elseif _pc == 1036 then
                                                                    if true then
                                                                        _pc = 1018
                                                                    else
                                                                        _pc = 1815
                                                                    end
                                                                elseif _pc == 1972 then
                                                                    l2_r7 = l2_r7 - 128 + l2_r16 * 128
                                                                    _pc = 2092
                                                                elseif _pc == 1952 then
                                                                    l2_r26 = l2_r5 + 2
                                                                    l2_r24 = buffer.readu8(l2_r9, l2_r26)
                                                                    if l2_r24 < 128 then
                                                                        _pc = 1930
                                                                    else
                                                                        _pc = 1959
                                                                    end
                                                                elseif _pc == 1018 then
                                                                    l2_r3 = string.sub
                                                                    l2_r24 = l2_r4 % l2_r6 + 1
                                                                    l2_r25 = l2_r4 % l2_r6 + 2
                                                                    l2_r22 = l2_r3(l2_r23, l2_r24, l2_r25)
                                                                    l2_r3 = l2_r22
                                                                    l2_r16 = l2_r4 + 1
                                                                    l2_r18 = 1
                                                                    _pc = 1016
                                                                elseif _pc == 1815 then
                                                                    l2_r3 = bit32.bxor(0, 1771415545)
                                                                    break
                                                                elseif _pc == 1930 then
                                                                    l2_r2 = bit32.bxor(l2_r2, 210413498)
                                                                    l2_r3 = (l2_r7 - 128) * 128 + (l2_r16 - 128)
                                                                    l2_r7 = l2_r3 + l2_r24 * 16384
                                                                    l2_r2 = bit32.bxor(l2_r2, 210413498)
                                                                    _pc = 2092
                                                                elseif _pc == 1959 then
                                                                    l2_r26 = l2_r9
                                                                    l2_r25 = buffer.readu8(l2_r26, l2_r5 + 3)
                                                                    l2_r3 = (l2_r7 - 128) * 16384
                                                                    l2_r4 = (l2_r16 - 128) * 128
                                                                    l2_r16 = 11140978
                                                                    l2_r3 = l2_r3 + l2_r4 + (l2_r24 - 128) + l2_r25 % 128 * 2097152
                                                                    l2_r7 = l2_r3 + (l2_r25 - l2_r25 % 128) * 2097152
                                                                    _pc = 2092
                                                                elseif _pc == 1016 then
                                                                    l2_r17 = l2_r7
                                                                    break
                                                                elseif _pc == 998 then
                                                                    if true then
                                                                        _pc = 1003
                                                                    else
                                                                        _pc = 1001
                                                                    end
                                                                elseif _pc == 1003 then
                                                                    l2_r22 = string.sub(l2_r23, l2_r5 % l2_r6 + 1, l2_r5 % l2_r6 + 2)
                                                                    if l2_r3 ~= l2_r22 then
                                                                        _pc = 998
                                                                    else
                                                                        _pc = 999
                                                                    end
                                                                elseif _pc == 1001 then
                                                                    if true then
                                                                        _pc = 1018
                                                                    else
                                                                        _pc = 1815
                                                                    end
                                                                else
                                                                    l2_r13 = l2_r13 + 1
                                                                    if true then
                                                                        _pc = 1003
                                                                    else
                                                                        _pc = 1001
                                                                    end
                                                                end
                                                            end
                                                        end
                                                    elseif l2_r8 <= 81 then
                                                        if l2_r8 < 81 then
                                                            l2_r5 = l2_r10 + 1
                                                            l2_r3 = buffer.readu8(l2_r9, l2_r5)
                                                            if l2_r3 < 128 then
                                                                l2_r26 = l2_r5 + 1
                                                            else
                                                                l2_r17 = l2_r9
                                                                l2_r18 = l2_r5 + 1
                                                                l2_r16 = buffer.readu8(l2_r17, l2_r18)
                                                                if l2_r16 < 128 then
                                                                    l2_r3 = l2_r3 - 128 + l2_r16 * 128
                                                                    l2_r26 = l2_r5 + 2
                                                                    l2_r4 = 3997351951
                                                                    l2_r2 = bit32.bxor(bit32.bxor(l2_r2, l2_r4), 3997351951)
                                                                else
                                                                    l2_r22 = buffer.readu8(l2_r9, l2_r5 + 2)
                                                                    if l2_r22 < 128 then
                                                                        l2_r4 = l2_r3 - 128
                                                                        l2_r3 = l2_r4 * 128 + (l2_r16 - 128) + l2_r22 * 16384
                                                                        l2_r26 = l2_r5 + 3
                                                                    else
                                                                        l2_r4 = buffer.readu8
                                                                        l2_r25 = l2_r5 + 3
                                                                        l2_r23 = l2_r4(l2_r9, l2_r25)
                                                                        l2_r4 = (l2_r3 - 128) * 16384
                                                                        l2_r6 = (l2_r16 - 128) * 128
                                                                        l2_r16 = 3997351951 ~= 38470668
                                                                        l2_r4 = l2_r4 + l2_r6 + (l2_r22 - 128) + l2_r23 % 128 * 2097152
                                                                        l2_r6 = l2_r23 - l2_r23 % 128
                                                                        l2_r11 = 3997351951
                                                                        l2_r11 = bit32.band(l2_r11, l2_r2)
                                                                        l2_r3 = l2_r4 + l2_r6 * 2097152
                                                                        l2_r26 = l2_r5 + 4
                                                                        l2_r4 = 3664725710
                                                                        l2_r4 = 171999232
                                                                    end
                                                                end
                                                            end
                                                            l2_r25 = (96 + l2_r14) % 256
                                                            l2_r16 = buffer.create(l2_r3)
                                                            l2_r18 = l2_r3 - l2_r3 % 4
                                                            for l2_r17 = 0, l2_r18 - 1, 4 do
                                                                l2_r11 = buffer.writeu32
                                                                l2_r4 = buffer.readu32(l2_r9, l2_r26 + l2_r17)
                                                                l2_r7 = bit32.bxor(bit32.bxor(l2_r4, r111[l2_r25]), 1616928864)
                                                                l2_r4 = l2_r11
                                                                l2_r5 = l2_r16
                                                                l2_r6 = l2_r17
                                                                l2_r4(l2_r5, l2_r6, l2_r7)
                                                                l2_r25 = r112[l2_r25]
                                                            end
                                                            l2_r4 = l2_r3 - 1
                                                            l2_r2 = bit32.bxor(l2_r2, 3997351951)
                                                            l2_r5 = 1
                                                            l2_r3 = l2_r18
                                                            for l2_r11 = l2_r3, l2_r4, l2_r5 do
                                                                l2_r3 = buffer.readu8(l2_r9, l2_r26 + l2_r11)
                                                                l2_r25 = (217 * l2_r25 + 215) % 256
                                                                l2_r7 = buffer.writeu8
                                                                l2_r3 = bit32.bxor(l2_r3, 96)
                                                                l2_r7(l2_r16, l2_r11, bit32.bxor(l2_r3, l2_r25))
                                                            end
                                                            l2_r3 = buffer.readu8(l2_r16, 0)
                                                            if l2_r3 < 128 then
                                                                l2_r17 = 1
                                                            else
                                                                l2_r4 = buffer.readu8(l2_r16, 1)
                                                                if l2_r4 < 128 then
                                                                    l2_r3 = l2_r3 - 128 + l2_r4 * 128
                                                                    l2_r17 = 2
                                                                else
                                                                    l2_r5 = buffer.readu8(l2_r16, 2)
                                                                    if l2_r5 < 128 then
                                                                        l2_r6 = l2_r3 - 128
                                                                        l2_r11 = bit32.band(1771415545 - 1859277663, 4294967295)
                                                                        l2_r6 = l2_r6 * 128 + (l2_r4 - 128)
                                                                        l2_r3 = l2_r6 + l2_r5 * 16384
                                                                        l2_r17 = 3
                                                                    else
                                                                        l2_r22 = buffer.readu8(l2_r16, 3)
                                                                        l2_r4 = (l2_r3 - 128) * 16384 + (l2_r4 - 128) * 128 + (l2_r5 - 128)
                                                                        l2_r2 = bit32.bxor(l2_r2, 4071148124)
                                                                        l2_r5 = l2_r22 % 128 * 2097152
                                                                        l2_r2 = bit32.bxor(l2_r2, 1771415545)
                                                                        l2_r3 = l2_r4 + l2_r5 + (l2_r22 - l2_r22 % 128) * 2097152
                                                                        l2_r5 = l2_r2 == 323301929
                                                                        if l2_r5 then
                                                                        end
                                                                        l2_r2 = bit32.bxor(l2_r2, 2604494245)
                                                                        l2_r17 = 4
                                                                    end
                                                                end
                                                            end
                                                            l2_r13 = table.create(l2_r3)
                                                            for l2_r18 = 1, l2_r3 do
                                                                l2_r4 = buffer.readu8(l2_r16, l2_r17)
                                                                l2_r7 = l2_r17 + 1
                                                                if l2_r4 <= 61 then
                                                                    l2_r5 = buffer.readu32(l2_r16, l2_r7)
                                                                    l2_r13[l2_r18] = l2_r5
                                                                    l2_r17 = l2_r7 + 4
                                                                    continue
                                                                elseif l2_r4 ~= 237 then
                                                                    l2_r5 = buffer.readu32(l2_r16, l2_r7)
                                                                    l2_r13[l2_r18] = l2_r5
                                                                    l2_r17 = l2_r7 + 4
                                                                    continue
                                                                else
                                                                    l2_r5 = buffer.readu8(l2_r16, l2_r7)
                                                                    if l2_r5 < 128 then
                                                                        l2_r17 = l2_r7 + 1
                                                                    else
                                                                        l2_r22 = buffer.readu8(l2_r16, l2_r7 + 1)
                                                                        if l2_r22 < 128 then
                                                                            l2_r5 = l2_r5 - 128 + l2_r22 * 128
                                                                            l2_r17 = l2_r7 + 2
                                                                        else
                                                                            l2_r23 = buffer.readu8(l2_r16, l2_r7 + 2)
                                                                            if l2_r23 < 128 then
                                                                                l2_r5 = (l2_r5 - 128) * 128 + (l2_r22 - 128) + l2_r23 * 16384
                                                                                l2_r17 = l2_r7 + 3
                                                                            else
                                                                                l2_r2 = bit32.bxor(l2_r2, 4100624079)
                                                                                l2_r24 = buffer.readu8(l2_r16, l2_r7 + 3)
                                                                                l2_r4 = (l2_r5 - 128) * 16384 + (l2_r22 - 128) * 128 + (l2_r23 - 128)
                                                                                l2_r4 = l2_r4 + l2_r24 % 128 * 2097152
                                                                                l2_r6 = l2_r24 - l2_r24 % 128
                                                                                l2_r5 = l2_r4 + l2_r6 * 2097152
                                                                                l2_r17 = l2_r7 + 4
                                                                                l2_r2 = bit32.bxor(l2_r2, 4100624079)
                                                                            end
                                                                        end
                                                                    end
                                                                    l2_r26 = _ENV.X
                                                                    if 0 < l2_r5 then
                                                                        l2_r26 = table.create(l2_r5 * 3)
                                                                        for l2_r4 = 1, l2_r5 do
                                                                            l2_r27 = (l2_r4 - 1) * 3
                                                                            l2_r4 = buffer.readu8(l2_r16, l2_r17)
                                                                            if l2_r4 < 128 then
                                                                                l2_r17 = l2_r17 + 1
                                                                            else
                                                                                l2_r5 = buffer.readu8(l2_r16, l2_r17 + 1)
                                                                                if l2_r5 < 128 then
                                                                                    l2_r4 = l2_r4 - 128 + l2_r5 * 128
                                                                                    l2_r17 = l2_r17 + 2
                                                                                else
                                                                                    l2_r22 = buffer.readu8(l2_r16, l2_r17 + 2)
                                                                                    if l2_r22 < 128 then
                                                                                        l2_r4 = (l2_r4 - 128) * 128 + (l2_r5 - 128) + l2_r22 * 16384
                                                                                        l2_r17 = l2_r17 + 3
                                                                                    else
                                                                                        l2_r23 = buffer.readu8(l2_r16, l2_r17 + 3)
                                                                                        l2_r6 = l2_r4 - 128
                                                                                        l2_r5 = l2_r6 * 16384 + (l2_r5 - 128) * 128 + (l2_r22 - 128) + l2_r23 % 128 * 2097152
                                                                                        l2_r4 = l2_r5 + (l2_r23 - l2_r23 % 128) * 2097152
                                                                                        l2_r17 = l2_r17 + 4
                                                                                    end
                                                                                end
                                                                            end
                                                                            l2_r29 = bit32.band(l2_r4, 3)
                                                                            l2_r30 = bit32.rshift(l2_r4, 2)
                                                                            l2_r32 = 5978
                                                                            if l2_r29 ~= 1 then
                                                                            else
                                                                                l2_r4 = buffer.readu8(l2_r16, l2_r17)
                                                                                if l2_r4 < 128 then
                                                                                    l2_r17 = l2_r17 + 1
                                                                                else
                                                                                    l2_r5 = buffer.readu8(l2_r16, l2_r17 + 1)
                                                                                    if l2_r5 < 128 then
                                                                                        l2_r4 = l2_r4 - 128 + l2_r5 * 128
                                                                                        l2_r17 = l2_r17 + 2
                                                                                    else
                                                                                        l2_r22 = buffer.readu8(l2_r16, l2_r17 + 2)
                                                                                        if l2_r22 < 128 then
                                                                                            l2_r4 = (l2_r4 - 128) * 128 + (l2_r5 - 128) + l2_r22 * 16384
                                                                                            l2_r17 = l2_r17 + 3
                                                                                        else
                                                                                            l2_r23 = buffer.readu8(l2_r16, l2_r17 + 3)
                                                                                            l2_r6 = (l2_r4 - 128) * 16384
                                                                                            l2_r5 = l2_r6 + (l2_r5 - 128) * 128 + (l2_r22 - 128)
                                                                                            l2_r6 = l2_r23 % 128 * 2097152
                                                                                            l2_r4 = l2_r5 + l2_r6 + (l2_r23 - l2_r23 % 128) * 2097152
                                                                                            l2_r17 = l2_r17 + 4
                                                                                        end
                                                                                    end
                                                                                end
                                                                                l2_r32 = l2_r4 + 1
                                                                            end
                                                                            l2_r26[l2_r27 + 3] = l2_r32
                                                                            l2_r26[l2_r27 + 2] = l2_r29
                                                                            l2_r4 = l2_r27 + 1
                                                                            l2_r26[l2_r4] = l2_r30
                                                                        end
                                                                    end
                                                                    l2_r13[0] = l2_r18
                                                                    l2_r13[-1] = l2_r26
                                                                    continue
                                                                end
                                                            end
                                                            l2_r13[-2] = l2_r3
                                                            l2_r3 = bit32.bor(1771415545, l2_r2)
                                                        else
                                                            l2_r13 = l2_r28[l2_r14]
                                                            if l2_r13 then
                                                            else
                                                                l2_r5 = l2_r10 + 1
                                                                l2_r3 = buffer.readu8(l2_r9, l2_r5)
                                                                if l2_r3 < 128 then
                                                                    l2_r6 = l2_r5 + 1
                                                                else
                                                                    l2_r16 = buffer.readu8(l2_r9, l2_r5 + 1)
                                                                    if l2_r16 < 128 then
                                                                        l2_r3 = l2_r3 - 128 + l2_r16 * 128
                                                                        l2_r6 = l2_r5 + 2
                                                                    else
                                                                        l2_r22 = buffer.readu8(l2_r9, l2_r5 + 2)
                                                                        if l2_r22 < 128 then
                                                                            l2_r4 = (l2_r3 - 128) * 128
                                                                            l2_r7 = l2_r16 - 128
                                                                            l2_r11 = 3997351951
                                                                            l2_r2 = bit32.bxor(l2_r2, l2_r11)
                                                                            l2_r3 = l2_r4 + l2_r7 + l2_r22 * 16384
                                                                            l2_r6 = l2_r5 + 3
                                                                        else
                                                                            l2_r23 = buffer.readu8(l2_r9, l2_r5 + 3)
                                                                            l2_r4 = (l2_r3 - 128) * 16384
                                                                            l2_r7 = l2_r16 - 128
                                                                            l2_r4 = l2_r4 + l2_r7 * 128 + (l2_r22 - 128)
                                                                            l2_r7 = l2_r23 % 128
                                                                            l2_r11 = 3997351951
                                                                            l2_r16 = 1771415545
                                                                            l2_r4 = l2_r4 + l2_r7 * 2097152
                                                                            l2_r7 = l2_r23 % 128
                                                                            l2_r3 = l2_r4 + (l2_r23 - l2_r7) * 2097152
                                                                            l2_r6 = l2_r5 + 4
                                                                            l2_r4 = 1473800200 - 3997351951
                                                                        end
                                                                    end
                                                                end
                                                                l2_r4 = buffer.readstring(l2_r9, l2_r6, l2_r3)
                                                                l2_r13 = l2_r4
                                                                l2_r28[l2_r14] = l2_r13
                                                            end
                                                        end
                                                    elseif l2_r8 ~= 104 then
                                                        l2_r13 = l2_r28[l2_r14]
                                                        if l2_r13 then
                                                        else
                                                            l2_r10 = l2_r10 + 1
                                                            l2_r8 = buffer.readu8(l2_r9, l2_r10)
                                                            if l2_r8 < 128 then
                                                                l2_r16 = l2_r10 + 1
                                                            else
                                                                l2_r3 = buffer.readu8(l2_r9, l2_r10 + 1)
                                                                if l2_r3 < 128 then
                                                                    l2_r2 = bit32.bxor(l2_r2, 393148287)
                                                                    l2_r8 = l2_r8 - 128 + l2_r3 * 128
                                                                    l2_r16 = l2_r10 + 2
                                                                    l2_r2 = bit32.bxor(l2_r2, 393148287)
                                                                else
                                                                    l2_r4 = buffer.readu8(l2_r9, l2_r10 + 2)
                                                                    l2_r6 = 3997351951
                                                                    if l2_r4 < 128 then
                                                                        l2_r8 = (l2_r8 - 128) * 128 + (l2_r3 - 128) + l2_r4 * 16384
                                                                        l2_r16 = l2_r10 + 3
                                                                    else
                                                                        l2_r5 = buffer.readu8(l2_r9, l2_r10 + 3)
                                                                        l2_r6 = l2_r8 - 128
                                                                        l2_r3 = l2_r6 * 16384 + (l2_r3 - 128) * 128 + (l2_r4 - 128)
                                                                        l2_r3 = l2_r3 + l2_r5 % 128 * 2097152
                                                                        l2_r4 = l2_r5 % 128
                                                                        l2_r6 = 3118810064 == 376233269
                                                                        l2_r8 = l2_r3 + (l2_r5 - l2_r4) * 2097152
                                                                        l2_r16 = l2_r10 + 4
                                                                    end
                                                                end
                                                            end
                                                            l2_r17 = buffer.tostring
                                                            l2_r27 = (85 + l2_r14) % 256
                                                            l2_r23 = buffer.create(l2_r8)
                                                            l2_r7 = l2_r8 - l2_r8 % 4
                                                            for l2_r24 = 0, l2_r7 - 1, 4 do
                                                                l2_r22 = buffer.writeu32
                                                                l2_r3 = buffer.readu32(l2_r9, l2_r16 + l2_r24)
                                                                l2_r22(l2_r23, l2_r24, bit32.bxor(bit32.bxor(l2_r3, r111[l2_r27]), 1431655765))
                                                                l2_r27 = r112[l2_r27]
                                                            end
                                                            for l2_r24 = l2_r7, l2_r8 - 1 do
                                                                l2_r27 = (217 * l2_r27 + 215) % 256
                                                                l2_r22 = buffer.writeu8
                                                                l2_r3 = buffer.readu8
                                                                l2_r2 = bit32.bxor(l2_r2, 2069030890)
                                                                l2_r8 = l2_r3(l2_r9, l2_r16 + l2_r24)
                                                                l2_r22(l2_r23, l2_r24, bit32.bxor(bit32.bxor(l2_r8, 85), l2_r27))
                                                                l2_r2 = bit32.bxor(l2_r2, 2069030890)
                                                            end
                                                            l2_r13 = l2_r17(l2_r23)
                                                            l2_r28[l2_r14] = l2_r13
                                                        end
                                                    else
                                                        l2_r5 = l2_r10 + 1
                                                        l2_r6 = buffer.readu8
                                                        l2_r3 = l2_r6(l2_r9, l2_r5)
                                                        if l2_r3 < 128 then
                                                            l2_r11 = l2_r5 + 1
                                                        else
                                                            l2_r6 = buffer.readu8(l2_r9, l2_r5 + 1)
                                                            if l2_r6 < 128 then
                                                                l2_r3 = l2_r3 - 128 + l2_r6 * 128
                                                                l2_r11 = l2_r5 + 2
                                                            else
                                                                l2_r16 = buffer.readu8(l2_r9, l2_r5 + 2)
                                                                l2_r4 = l2_r16 < 128
                                                                l2_r2 = bit32.bxor(l2_r2, 124679874)
                                                                if l2_r4 then
                                                                    l2_r3 = (l2_r3 - 128) * 128 + (l2_r6 - 128) + l2_r16 * 16384
                                                                    l2_r11 = l2_r5 + 3
                                                                else
                                                                    l2_r22 = buffer.readu8(l2_r9, l2_r5 + 3)
                                                                    l2_r4 = l2_r3 - 128
                                                                    l2_r4 = l2_r4 * 16384
                                                                    if l2_r2 + 392638174 ~= 43863554 then
                                                                    end
                                                                    l2_r4 = l2_r4 + (l2_r6 - 128) * 128 + (l2_r16 - 128)
                                                                    l2_r6 = l2_r22 % 128 * 2097152
                                                                    l2_r4 = l2_r4 + l2_r6
                                                                    l2_r3 = l2_r4 + (l2_r22 - l2_r22 % 128) * 2097152
                                                                    l2_r11 = l2_r5 + 4
                                                                    l2_r4 = 532869855
                                                                end
                                                            end
                                                        end
                                                        l2_r5 = l2_r11 + 1
                                                        l2_r4 = buffer.readu8(l2_r9, l2_r11)
                                                        l2_r13 = buffer.create(l2_r3)
                                                        buffer.fill(l2_r13, 0, l2_r4)
                                                    end
                                                    l2_r19[l2_r20] = l2_r13
                                                    return l2_r13
                                                end
                                            end
                                        }
                                        l1_r28[5] = l1_r1
                                        return l1_r1
                                    end
                                end
                                r32 = r27 ~= 54026433
                                if r32 then
                                    _pc = 4620
                                else
                                    _pc = 4666
                                end
                            elseif _pc == 4716 then
                                if r32 <= 70 then
                                    _pc = 3432
                                else
                                    _pc = 3463
                                end
                            elseif _pc == 4795 then
                                if r32 <= 111 then
                                    _pc = 3702
                                else
                                    _pc = 3260
                                end
                            elseif _pc == 4804 then
                                if r32 <= 67 then
                                    _pc = 3711
                                else
                                    _pc = 4871
                                end
                            elseif _pc == 4808 then
                                if r32 <= 115 then
                                    _pc = 3212
                                else
                                    _pc = 2353
                                end
                            elseif _pc == 4810 then
                                r109(r34)
                                r109(buffer.fill)
                                r109(buffer.copy)
                                r109(buffer.create, r0)
                                r109(buffer.tostring)
                                r3 = buffer.fromstring
                                r109(r3)
                                r109(buffer.readstring)
                                r109(buffer.writestring)
                                r3 = buffer.readi8
                                r109(r3)
                                r109(buffer.readu8)
                                r109(buffer.readi16)
                                r109(buffer.readu16)
                                r3 = buffer.readi32
                                r109(r3)
                                r109(buffer.readu32)
                                r109(buffer.readf32)
                                r32 = 238
                                r34 = buffer.readf64
                                _pc = 6209
                            else
                                _deobf_else_9 = true
                            end
                        else
                            if _pc == 4817 then
                                if r32 <= 103 then
                                    _pc = 4891
                                else
                                    _pc = 2441
                                end
                            elseif _pc == 4861 then
                                r32 = r30
                                if r32 then
                                    _pc = 9478
                                else
                                    _pc = 4863
                                end
                            elseif _pc == 4871 then
                                if r30 then
                                    _pc = 4874
                                else
                                    _pc = 4861
                                end
                            elseif _pc == 4884 then
                                if r32 <= 124 then
                                    _pc = 2347
                                else
                                    _pc = 2873
                                end
                            elseif _pc == 4891 then
                                if r32 <= 101 then
                                    _pc = 3790
                                else
                                    _pc = 3822
                                end
                            elseif _pc == 4895 then
                                if r32 <= 90 then
                                    _pc = 3927
                                else
                                    _pc = 4378
                                end
                            elseif _pc == 4899 then
                                if r32 <= 66 then
                                    _pc = 351
                                else
                                    _pc = 3858
                                end
                            elseif _pc == 4975 then
                                r1 = bit32.bxor(r1, 1544531108)
                                r3 = r21.X == 1
                                if r3 then
                                    _pc = 4993
                                else
                                    _pc = 4985
                                end
                            elseif _pc == 4985 then
                                r32 = 161
                                r31 = r3
                                _pc = 8406
                            else
                                _deobf_else_9 = true
                            end
                        end
                    else
                        if _pc <= 5140 then
                            if _pc == 4993 then
                                r32 = 244
                                _pc = 5938
                            elseif _pc == 5061 then
                                if r32 <= 164 then
                                    _pc = 7330
                                else
                                    _pc = 7890
                                end
                            elseif _pc == 5069 then
                                if r32 <= 147 then
                                    _pc = 9683
                                else
                                    _pc = 7726
                                end
                            elseif _pc == 5073 then
                                if r32 <= 142 then
                                    _pc = 7687
                                else
                                    _pc = 21
                                end
                            elseif _pc == 5075 then
                                if r32 <= 187 then
                                    _pc = 9687
                                else
                                    _pc = 6710
                                end
                            elseif _pc == 5088 then
                                if r32 <= 141 then
                                    _pc = 9576
                                else
                                    _pc = 8464
                                end
                            elseif _pc == 5136 then
                                if r32 <= 157 then
                                    _pc = 6684
                                else
                                    _pc = 6374
                                end
                            elseif _pc == 5140 then
                                if r32 <= 266 then
                                    _pc = 6294
                                else
                                    _pc = 5533
                                end
                            else
                                _deobf_else_9 = true
                            end
                        else
                            if _pc == 5144 then
                                if r32 <= 265 then
                                    _pc = 5331
                                else
                                    _pc = 5140
                                end
                            elseif _pc == 5148 then
                                if r32 <= 262 then
                                    _pc = 5494
                                else
                                    _pc = 5450
                                end
                            elseif _pc == 5172 then
                                if r32 <= 256 then
                                    _pc = 5226
                                else
                                    _pc = 5236
                                end
                            elseif _pc == 5220 then
                                if r32 <= 258 then
                                    _pc = 5306
                                else
                                    _pc = 5199
                                end
                            elseif _pc == 5226 then
                                r100(78000803, 4)
                                r102()
                                r32 = 254
                                r84 = 187477769
                                r1 = bit32.bxor(bit32.bxor(r1, bit32.band(r139, 4294967295)), 225)
                                _pc = 6343
                            elseif _pc == 5306 then
                                r32 = 200
                                r21 = 26
                                _pc = 6456
                            elseif _pc == 5320 then
                                r32 = 126
                                r21 = 244
                                _pc = 3651
                            elseif _pc == 5325 then
                                if r32 <= 260 then
                                    _pc = 5320
                                else
                                    _pc = 5351
                                end
                            elseif _pc == 5331 then
                                if r32 <= 264 then
                                    _pc = 5446
                                else
                                    _pc = 5343
                                end
                            else
                                _deobf_else_9 = true
                            end
                        end
                    end
                else
                    if _pc <= 5653 then
                        if _pc <= 5446 then
                            if _pc == 5333 then
                                if r32 <= 263 then
                                    _pc = 5349
                                else
                                    _pc = 5144
                                end
                            elseif _pc == 5341 then
                                if r32 <= 255 then
                                    _pc = 5527
                                else
                                    _pc = 6299
                                end
                            elseif _pc == 5343 then
                                r32 = 63
                                r63 = 150
                                _pc = 1197
                            elseif _pc == 5349 then
                                if r32 <= 261 then
                                    _pc = 5325
                                else
                                    _pc = 5148
                                end
                            elseif _pc == 5379 then
                                if r32 <= 66 then
                                    _pc = 351
                                else
                                    _pc = 3858
                                end
                            elseif _pc == 5410 then
                                r28(r79, r34, r62)
                                r5 = buffer.fill
                                r4 = 192181248
                                r28(r4, r5, "fill")
                                r5 = buffer.copy
                                r4 = 192181248
                                r6 = "copy"
                                r28(r4, r5, r6)
                                r28(192181248, buffer.create, "create")
                                r28(192181248, buffer.tostring, "tostring")
                                r28(192181248, buffer.fromstring, "fromstring")
                                r28(192181248, buffer.readstring, "readstring")
                                r5 = buffer.writestring
                                r4 = 192181248
                                r28(r4, r5, "writestring")
                                r34 = buffer.readi8
                                r32 = 137
                                r62 = "readi8"
                                if r32 <= 133 then
                                    _pc = 5379
                                else
                                    _pc = 7557
                                end
                            elseif _pc == 5430 then
                                r100(78000803, 4)
                                r102()
                                r32 = 49
                                r84 = 187477769
                                _pc = 1820
                            elseif _pc == 5446 then
                                r32 = 110
                                r29 = not r30
                                _pc = 3792
                            else
                                _deobf_else_9 = true
                            end
                        else
                            if _pc == 5494 then
                                r32 = 220
                                r21 = game.PlaceId == 15579077077.0
                                _pc = 7237
                            elseif _pc == 5527 then
                                if r32 <= 253 then
                                    _pc = 5583
                                else
                                    _pc = 6363
                                end
                            elseif _pc == 5533 then
                                if r32 <= 267 then
                                    _pc = 5430
                                else
                                    _pc = 5410
                                end
                            elseif _pc == 5536 then
                                if r32 <= 259 then
                                    _pc = 5341
                                else
                                    _pc = 5333
                                end
                            elseif _pc == 5540 then
                                r28(192181248, bit32.band, "band")
                                r5 = bit32.lshift
                                r28(192181248, r5, "lshift")
                                r5 = bit32.rshift
                                r28(192181248, r5, "rshift")
                                r5 = bit32.rrotate
                                r4 = 192181248
                                r28(r4, r5, "rrotate")
                                r5 = bit32.lrotate
                                r4 = 192181248
                                r28(r4, r5, "lrotate")
                                r5 = bit32.countlz
                                r4 = 192181248
                                r6 = "countlz"
                                r28(r4, r5, r6)
                                r5 = bit32.countrz
                                r4 = 192181248
                                r6 = "countrz"
                                r28(r4, r5, r6)
                                r32 = 268
                                r34 = buffer.len
                                r62 = "len"
                                r79 = 192181248
                                _pc = 5410
                            elseif _pc == 5553 then
                                r28(192181248, r29.GetAsync, "GetAsync")
                                r5 = r29.PostAsync
                                if r116 == 132.00000000002626 then
                                    _pc = 9760
                                else
                                    _pc = 5570
                                end
                            elseif _pc == 5570 then
                                r4 = 192181248
                                r6 = "PostAsync"
                                r28(r4, r5, r6)
                                r5 = r29.RequestAsync
                                r4 = 192181248
                                r6 = "RequestAsync"
                                r3 = r28
                                r3(r4, r5, r6)
                                r32 = 175
                                _pc = 8748
                            elseif _pc == 5583 then
                                if r32 <= 252 then
                                    _pc = 5553
                                else
                                    _pc = 5540
                                end
                            elseif _pc == 5653 then
                                if r32 <= 242 then
                                    _pc = 6288
                                else
                                    _pc = 6285
                                end
                            else
                                _deobf_else_9 = true
                            end
                        end
                    else
                        if _pc <= 5788 then
                            if _pc == 5676 then
                                r4 = r38[4]
                                r3 = r38[3] + r4
                                r5 = r38[1]
                                r4 = r4 <= 0
                                r7 = r3 >= r5
                                r6 = not r4
                                r5 = r3 <= r5
                                if r4 then
                                    _pc = 5820
                                else
                                    _pc = 5795
                                end
                            elseif _pc == 5689 then
                                if r32 <= 248 then
                                    _pc = 5767
                                else
                                    _pc = 5761
                                end
                            elseif _pc == 5705 then
                                if r32 <= 245 then
                                    _pc = 5846
                                else
                                    _pc = 5676
                                end
                            elseif _pc == 5709 then
                                r32 = 31
                                r31 = 180
                                _pc = 1482
                            elseif _pc == 5752 then
                                r28(192181248, r29.IsStudio, "IsStudio")
                                r5 = r29.IsClient
                                r4 = 192181248
                                r28(r4, r5, "IsClient")
                                r5 = r29.IsServer
                                r4 = 192181248
                                r6 = "IsServer"
                                r28(r4, r5, r6)
                                r109(r29.IsStudio)
                                r109(r29.IsClient)
                                r109(r29.IsServer)
                                r32 = r29:IsServer()
                                if r32 then
                                    _pc = 5978
                                else
                                    _pc = 5954
                                end
                            elseif _pc == 5761 then
                                if r32 <= 249 then
                                    _pc = 5684
                                else
                                    _pc = 5947
                                end
                            elseif _pc == 5767 then
                                if r32 <= 247 then
                                    _pc = 5771
                                else
                                    _pc = 5752
                                end
                            elseif _pc == 5784 then
                                r38[3] = r3
                                if r7 then
                                    _pc = 5788
                                else
                                    _pc = 5792
                                end
                            elseif _pc == 5788 then
                                r32 = 30
                                r21 = r3
                                _pc = 227
                            else
                                _deobf_else_9 = true
                            end
                        else
                            if _pc == 5792 then
                                r32 = 136
                                _pc = 9431
                            elseif _pc == 5795 then
                                r7 = r4
                                if r6 then
                                    _pc = 5817
                                else
                                    _pc = 5818
                                end
                            elseif _pc == 5814 then
                                r7 = r5
                                _pc = 5784
                            elseif _pc == 5817 then
                                if r7 then
                                    _pc = 5784
                                else
                                    _pc = 5814
                                end
                            elseif _pc == 5818 then
                                r5 = r6
                                if r7 then
                                    _pc = 5784
                                else
                                    _pc = 5814
                                end
                            elseif _pc == 5820 then
                                if r6 then
                                    _pc = 5817
                                else
                                    _pc = 5818
                                end
                            elseif _pc == 5825 then
                                if r32 <= 243 then
                                    _pc = 5887
                                else
                                    _pc = 5938
                                end
                            elseif _pc == 5854 then
                                r32 = 218
                                _pc = 7258
                            elseif _pc == 5859 then
                                if r32 <= 244 then
                                    _pc = 5825
                                else
                                    _pc = 5705
                                end
                            else
                                _deobf_else_9 = true
                            end
                        end
                    end
                end
            else
                if _pc <= 6456 then
                    if _pc <= 6145 then
                        if _pc <= 5986 then
                            if _pc == 5873 then
                                r5 = r80
                                r3 = r22("vector", r5)
                                if r3 then
                                    _pc = 5709
                                else
                                    _pc = 5854
                                end
                            elseif _pc == 5938 then
                                r32 = 161
                                r31 = 111
                                _pc = 6437
                            elseif _pc == 5947 then
                                if r32 <= 250 then
                                    _pc = 5873
                                else
                                    _pc = 5980
                                end
                            elseif _pc == 5954 then
                                if r32 then
                                    _pc = 9478
                                else
                                    _pc = 5974
                                end
                            elseif _pc == 5974 then
                                r32 = 97
                                _pc = 3982
                            elseif _pc == 5978 then
                                r32 = 166
                                _pc = 7911
                            elseif _pc == 5980 then
                                r99(324981234, r21)
                                r32 = 255
                                r84 = r29
                                r21 = r29
                                _pc = 6312
                            elseif _pc == 5986 then
                                if r32 <= 239 then
                                    _pc = 6046
                                else
                                    _pc = 6069
                                end
                            else
                                _deobf_else_9 = true
                            end
                        else
                            if _pc == 5996 then
                                r32 = 119
                                _pc = 3324
                            elseif _pc == 6009 then
                                r42 = r27
                                r32 = 38
                                r27 = 146
                                _pc = 1879
                            elseif _pc == 6021 then
                                r32 = 77
                                r63 = 250
                                _pc = 3125
                            elseif _pc == 6031 then
                                if r32 <= 240 then
                                    _pc = 5986
                                else
                                    _pc = 6065
                                end
                            elseif _pc == 6046 then
                                r27 = r84
                                if r103[r42] then
                                    _pc = 5996
                                else
                                    _pc = 6009
                                end
                            elseif _pc == 6065 then
                                if r32 <= 241 then
                                    _pc = 6033
                                else
                                    _pc = 6021
                                end
                            elseif _pc == 6069 then
                                r32 = 18
                                r21 = 99
                                _pc = 1592
                            elseif _pc == 6103 then
                                if r32 <= 236 then
                                    _pc = 6220
                                else
                                    _pc = 6145
                                end
                            elseif _pc == 6145 then
                                if r32 <= 237 then
                                    _pc = 6091
                                else
                                    _pc = 6209
                                end
                            else
                                _deobf_else_9 = true
                            end
                        end
                    else
                        if _pc <= 6343 then
                            if _pc == 6209 then
                                r109(r34)
                                r109(buffer.writei8)
                                r109(buffer.writeu8)
                                r3 = buffer.writei16
                                r109(r3)
                                r109(buffer.writeu16)
                                r109(buffer.writei32)
                                r3 = buffer.writeu32
                                r109(r3)
                                r109(buffer.writef32)
                                r109(buffer.writef64)
                                r109(buffer.readbits)
                                r109(buffer.writebits)
                                r3 = coroutine.create
                                r109(r3)
                                r109(coroutine.status)
                                r109(coroutine.close)
                                r109(coroutine.resume)
                                r3 = coroutine.wrap
                                r109(r3)
                                r32 = 183
                                _pc = 8846
                            elseif _pc == 6285 then
                                if r32 <= 246 then
                                    _pc = 5859
                                else
                                    _pc = 5689
                                end
                            elseif _pc == 6288 then
                                if r32 <= 238 then
                                    _pc = 6103
                                else
                                    _pc = 6031
                                end
                            elseif _pc == 6299 then
                                if r32 <= 257 then
                                    _pc = 5172
                                else
                                    _pc = 5220
                                end
                            elseif _pc == 6312 then
                                r4 = typeof(r30)
                                r5 = "Enums"
                                r3 = r22(r4, r5)
                                if r3 then
                                    _pc = 6328
                                else
                                    _pc = 6334
                                end
                            elseif _pc == 6324 then
                                r32 = 196
                                r29 = 52
                                _pc = 6532
                            elseif _pc == 6334 then
                                r32 = 155
                                _pc = 9100
                            elseif _pc == 6343 then
                                r5 = r30
                                r3 = r22(r31, r5)
                                if r3 then
                                    _pc = 6324
                                else
                                    _pc = 6306
                                end
                            else
                                _deobf_else_9 = true
                            end
                        else
                            if _pc == 6363 then
                                if r32 <= 254 then
                                    _pc = 6343
                                else
                                    _pc = 6312
                                end
                            elseif _pc == 6374 then
                                if r32 <= 161 then
                                    _pc = 8511
                                else
                                    _pc = 7960
                                end
                            elseif _pc == 6412 then
                                if r32 <= 158 then
                                    _pc = 8513
                                else
                                    _pc = 8009
                                end
                            elseif _pc == 6424 then
                                if r32 <= 149 then
                                    _pc = 5088
                                else
                                    _pc = 5136
                                end
                            elseif _pc == 6434 then
                                if r32 then
                                    _pc = 9478
                                else
                                    _pc = 8361
                                end
                            elseif _pc == 6437 then
                                r32 = 44
                                _pc = 2215
                            elseif _pc == 6439 then
                                r32 = 239
                                _pc = 6046
                            elseif _pc == 6452 then
                                r32 = 131
                                _pc = 2796
                            elseif _pc == 6456 then
                                r32 = 19
                                _pc = 1608
                            else
                                _deobf_else_9 = true
                            end
                        end
                    end
                else
                    if _pc <= 6938 then
                        if _pc <= 6605 then
                            if _pc == 6487 then
                                if r32 <= 196 then
                                    _pc = 6532
                                else
                                    _pc = 6585
                                end
                            elseif _pc == 6532 then
                                r99(324981234, r29)
                                r32 = 7
                                _pc = 1559
                            elseif _pc == 6564 then
                                if r21 then
                                    _pc = 6456
                                else
                                    _pc = 6601
                                end
                            elseif _pc == 6575 then
                                if r32 <= 198 then
                                    _pc = 6458
                                else
                                    _pc = 6591
                                end
                            elseif _pc == 6591 then
                                if r32 <= 199 then
                                    _pc = 6593
                                else
                                    _pc = 6564
                                end
                            elseif _pc == 6593 then
                                r28(r79, r29, r34)
                                r4 = 192181248
                                r6 = "defer"
                                r3 = r28
                                r5 = r31
                                r3(r4, r5, r6)
                                r28(192181248, r80, "delay")
                                r28(192181248, r81, "wait")
                                r28(192181248, unpack, "unpack")
                                r4 = 192181248
                                r6 = "info"
                                r3 = r28
                                r5 = r37
                                r3(r4, r5, r6)
                                r5 = r42
                                r28(192181248, r5, "traceback")
                                r28(192181248, r63)
                                r32 = 92
                                r104 = pcall
                                r105 = xpcall
                                r106 = 10183431
                                _pc = 3935
                            elseif _pc == 6601 then
                                r32 = r21
                                if r32 then
                                    _pc = 9478
                                else
                                    _pc = 6452
                                end
                            elseif _pc == 6605 then
                                if r32 <= 160 then
                                    _pc = 7578
                                else
                                    _pc = 8406
                                end
                            else
                                _deobf_else_9 = true
                            end
                        else
                            if _pc == 6617 then
                                if r32 <= 162 then
                                    _pc = 8931
                                else
                                    _pc = 8452
                                end
                            elseif _pc == 6623 then
                                if r32 <= 197 then
                                    _pc = 6487
                                else
                                    _pc = 6575
                                end
                            elseif _pc == 6682 then
                                if r32 <= 204 then
                                    _pc = 9163
                                else
                                    _pc = 7328
                                end
                            elseif _pc == 6684 then
                                if r32 <= 153 then
                                    _pc = 8281
                                else
                                    _pc = 9038
                                end
                            elseif _pc == 6690 then
                                r32 = 61
                                r63 = 236
                                _pc = 1285
                            elseif _pc == 6710 then
                                if r32 <= 189 then
                                    _pc = 9495
                                else
                                    _pc = 9546
                                end
                            elseif _pc == 6712 then
                                if r32 <= 139 then
                                    _pc = 9353
                                else
                                    _pc = 9370
                                end
                            elseif _pc == 6917 then
                                if r32 <= 223 then
                                    _pc = 7020
                                else
                                    _pc = 6949
                                end
                            elseif _pc == 6938 then
                                r100(r21, 8)
                                if r103[not _ENV.o] then
                                    _pc = 6955
                                else
                                    _pc = 6967
                                end
                            else
                                _deobf_else_9 = true
                            end
                        end
                    else
                        if _pc <= 7081 then
                            if _pc == 6943 then
                                r100(78000803, 4)
                                r102()
                                r32 = 60
                                r84 = 187477769
                                _pc = 1247
                            elseif _pc == 6949 then
                                if r32 <= 224 then
                                    _pc = 6943
                                else
                                    _pc = 6938
                                end
                            elseif _pc == 6955 then
                                r32 = 10
                                r21 = 253
                                _pc = 128
                            elseif _pc == 6967 then
                                r32 = 71
                                _pc = 2784
                            elseif _pc == 7020 then
                                if r32 <= 222 then
                                    _pc = 7033
                                else
                                    _pc = 7023
                                end
                            elseif _pc == 7023 then
                                r99(bit32.bxor(r1, 652968912), r62)
                                r32 = 65
                                _pc = 1031
                            elseif _pc == 7050 then
                                if r32 then
                                    _pc = 9478
                                else
                                    _pc = 7077
                                end
                            elseif _pc == 7057 then
                                if r32 <= 228 then
                                    _pc = 7087
                                else
                                    _pc = 7097
                                end
                            elseif _pc == 7081 then
                                r32 = 177
                                _pc = 8708
                            else
                                _deobf_else_9 = true
                            end
                        else
                            if _pc == 7097 then
                                r34 = coroutine.create(r81)
                                coroutine.resume(r34, 0)
                                r5 = coroutine.status(r34)
                                r3 = r22("suspended", r5)
                                r32 = r3
                                if r32 then
                                    _pc = 7081
                                else
                                    _pc = 7050
                                end
                            elseif _pc == 7110 then
                                if r32 <= 221 then
                                    _pc = 7220
                                else
                                    _pc = 6917
                                end
                            elseif _pc == 7124 then
                                r32 = r3
                                if r32 then
                                    _pc = 9478
                                else
                                    _pc = 3262
                                end
                            elseif _pc == 7184 then
                                r3 = r80 == 236
                                r32 = 144
                                if r3 then
                                    _pc = 9667
                                else
                                    _pc = 7124
                                end
                            elseif _pc == 7195 then
                                if r32 <= 226 then
                                    _pc = 7187
                                else
                                    _pc = 7184
                                end
                            elseif _pc == 7197 then
                                r32 = 227
                                _pc = 7184
                            elseif _pc == 7203 then
                                r159 = false
                                r160 = function()
                                    r159 = true
                                    r107 = r107 - r107 % 2 + 1
                                    r106 = (221167 * r106 + 26028331) % 268435456
                                end
                                r166 = 0
                                r158 = function()
                                    local Q, Y
                                    r106 = (636489 * r106 + 28147241) % 268435456
                                    r106 = (187061 * r106 + 231738641) % 268435456
                                    r106 = (827325 * r106 + 59531385) % 268435456
                                    Q, Y = 1023233 * r106 + 132768693, 268435456
                                    r106 = Q % Y
                                    r106 = (792389 * r106 + 111576031) % 268435456
                                    r106 = (97613 * r106 + 146718857) % 268435456
                                    r106 = (1046555 * r106 + 69716105) % 268435456
                                    Q = 915153 * r106
                                    r106 = (Q + 188021467) % 268435456
                                    r106 = (812585 * r106 + 134584879) % 268435456
                                    r107 = (1 * r107 + 12564492) % 268435456
                                    r106 = (945907 * r106 + 91540885) % 268435456
                                end
                                r162 = function(...)
                                    r106 = (430109 * r106 + 34100255) % 268435456
                                    r107 = (1 * r107 + 199267186) % 268435456
                                    l1_r4 = 1
                                end
                                r161 = function()
                                    r104(r160)
                                end
                                r163 = function()
                                    r107 = r107 - r107 % 2 + 1
                                    r106 = (847881 * r106 + 62009579) % 268435456
                                end
                                r164 = function(...)
                                    local l1_r4
                                    r107 = r107 - r107 % 2 + 1
                                    l1_r4 = 446521 * r106 + 19963119
                                    r106 = l1_r4 % 268435456
                                end
                                r167 = function(...)
                                    local l1_r4
                                    r166 = r166 + 1
                                    if r166 ~= 2499 then
                                        if not (r166 ~= 2498) then
                                            r162()
                                        end
                                        r106 = (385297 * r106 + 132367253) % 268435456
                                        r107 = (1 * r107 + 267488748) % 268435456
                                        r167()
                                        return
                                    else
                                        r158()
                                        l1_r4 = (1 * r107 + 192984940) % 268435456
                                        r107 = l1_r4
                                        l1_r4 = (1028957 * r106 + 105222821) % 268435456
                                        r106 = l1_r4
                                        return
                                    end
                                end
                                r168 = function(...)
                                    local l1_r2, l1_r3, l1_r14
                                    l1_r14 = ...
                                    if l1_r14 ~= 19998 then
                                        if l1_r14 ~= 19997 then
                                            if not (l1_r14 ~= 2903) then
                                                r108(l1_r14)
                                            end
                                        else
                                            r108(l1_r14)
                                        end
                                        r168(l1_r14 + 1)
                                        if l1_r14 ~= 19997 then
                                            r107 = (1 * r107 + 16692830) % 268435456
                                            l1_r3 = r106
                                            r106 = (576387 * l1_r3 + 113345631) % 268435456
                                            return
                                        else
                                            l1_r2 = r105(r158, r163)
                                            if l1_r2 then
                                                r162()
                                                l1_r2 = r104(r158)
                                                if l1_r2 then
                                                    l1_r2 = r105(r164, r167)
                                                    if l1_r2 then
                                                        l1_r2 = r107 - r107 % 2 + 1
                                                        r107 = l1_r2
                                                        r106 = (544403 * r106 + 21227323) % 268435456
                                                        l1_r3 = r106
                                                        r106 = (454323 * l1_r3 + 169286153) % 268435456
                                                        return
                                                    else
                                                        r161()
                                                        if r159 then
                                                            r107 = r107 - r107 % 2 + 1
                                                            r106 = (468395 * r106 + 19973651) % 268435456
                                                            r106 = (602171 * r106 + 167115715) % 268435456
                                                            return
                                                        else
                                                            r106 = (479111 * r106 + 245978821) % 268435456
                                                            r107 = (1 * r107 + 217148164) % 268435456
                                                            r107 = (1 * r107 + 16692830) % 268435456
                                                            l1_r3 = r106
                                                            r106 = (576387 * l1_r3 + 113345631) % 268435456
                                                            return
                                                        end
                                                    end
                                                else
                                                    r107 = r107 - r107 % 2 + 1
                                                    l1_r2 = 381991 * r106 + 54270443
                                                    r106 = l1_r2 % 268435456
                                                    return
                                                end
                                            else
                                                r107 = r107 - r107 % 2 + 1
                                                r106 = (400681 * r106 + 199528277) % 268435456
                                                return
                                            end
                                        end
                                    else
                                        r158()
                                        l1_r2 = 69011 * r106 + 52078465
                                        r106 = l1_r2 % 268435456
                                        l1_r2 = (1 * r107 + 174238268) % 268435456
                                        r107 = l1_r2
                                        return
                                    end
                                end
                                r5 = bit32.bxor(1544531108, 1110564337)
                                r4 = coroutine.create(r168)
                                coroutine.resume(r4, 1)
                                r4 = r42
                                r3 = r42.Destroy
                                r3(r4)
                                r32 = 153
                                r42 = r106
                                _pc = 8102
                            elseif _pc == 7220 then
                                if r32 <= 219 then
                                    _pc = 7290
                                else
                                    _pc = 7228
                                end
                            elseif _pc == 7228 then
                                if r32 <= 220 then
                                    _pc = 7237
                                else
                                    _pc = 7203
                                end
                            else
                                _deobf_else_9 = true
                            end
                        end
                    end
                end
            end
        else
            if _pc <= 8521 then
                if _pc <= 7776 then
                    if _pc <= 7492 then
                        if _pc <= 7308 then
                            if _pc == 7237 then
                                if r21 then
                                    _pc = 7278
                                else
                                    _pc = 7284
                                end
                            elseif _pc == 7240 then
                                r32 = 178
                                r21 = 121
                                _pc = 8719
                            elseif _pc == 7258 then
                                r100(78000803, 4)
                                r102()
                                r32 = 2
                                r84 = 187477769
                                _pc = 4975
                            elseif _pc == 7278 then
                                r32 = 206
                                _pc = 7836
                            elseif _pc == 7284 then
                                r32 = r21
                                if r32 then
                                    _pc = 9478
                                else
                                    _pc = 7197
                                end
                            elseif _pc == 7290 then
                                if r32 <= 218 then
                                    _pc = 7258
                                else
                                    _pc = 7240
                                end
                            elseif _pc == 7298 then
                                if r32 <= 227 then
                                    _pc = 7195
                                else
                                    _pc = 7057
                                end
                            elseif _pc == 7308 then
                                if r32 <= 229 then
                                    _pc = 7298
                                else
                                    _pc = 6861
                                end
                            else
                                _deobf_else_9 = true
                            end
                        else
                            if _pc == 7310 then
                                r5 = 250651605
                                r3, r4 = r67(r27, r5)
                                r100(r4, 4)
                                r32 = 239
                                _pc = 6046
                            elseif _pc == 7317 then
                                if r32 <= 144 then
                                    _pc = 9667
                                else
                                    _pc = 7310
                                end
                            elseif _pc == 7322 then
                                r100(78000803, 4)
                                r102()
                                r32 = 29
                                r84 = 187477769
                                _pc = 1389
                            elseif _pc == 7328 then
                                if r32 <= 206 then
                                    _pc = 9726
                                else
                                    _pc = 9681
                                end
                            elseif _pc == 7445 then
                                r99(bit32.bxor(1544531108, 56545778), r21)
                                r3 = r29.X == 0
                                if r3 then
                                    _pc = 7451
                                else
                                    _pc = 7472
                                end
                            elseif _pc == 7451 then
                                r32 = 258
                                _pc = 5306
                            elseif _pc == 7455 then
                                if r32 <= 201 then
                                    _pc = 7436
                                else
                                    _pc = 7445
                                end
                            elseif _pc == 7472 then
                                r32 = 200
                                r21 = r3
                                _pc = 6564
                            elseif _pc == 7492 then
                                r32 = 184
                                _pc = 7730
                            else
                                _deobf_else_9 = true
                            end
                        end
                    else
                        if _pc <= 7637 then
                            if _pc == 7499 then
                                r5 = type(_ENV.o)
                                r3 = r22("table", r5)
                                if r3 then
                                    _pc = 7517
                                else
                                    _pc = 7492
                                end
                            elseif _pc == 7509 then
                                if r32 <= 173 then
                                    _pc = 7523
                                else
                                    _pc = 7499
                                end
                            elseif _pc == 7517 then
                                r32 = 4
                                r21 = 46
                                _pc = 2268
                            elseif _pc == 7557 then
                                if r32 <= 200 then
                                    _pc = 9462
                                else
                                    _pc = 7724
                                end
                            elseif _pc == 7572 then
                                if r32 <= 214 then
                                    _pc = 9520
                                else
                                    _pc = 8927
                                end
                            elseif _pc == 7600 then
                                r32 = 145
                                r27 = r4
                                _pc = 7310
                            elseif _pc == 7611 then
                                r99(bit32.bxor(1544531108, 3053122913), r34)
                                r32 = 221
                                _pc = 7203
                            elseif _pc == 7637 then
                                r100(78000803, 4)
                                r102()
                                r32 = 99
                                r84 = 187477769
                                _pc = 4331
                            else
                                _deobf_else_9 = true
                            end
                        else
                            if _pc == 7687 then
                                r100(78000803, 4)
                                r102()
                                r32 = 250
                                r84 = 187477769
                                _pc = 5873
                            elseif _pc == 7708 then
                                if r32 <= 66 then
                                    _pc = 351
                                else
                                    _pc = 3858
                                end
                            elseif _pc == 7710 then
                                if r32 <= 170 then
                                    _pc = 7776
                                else
                                    _pc = 8904
                                end
                            elseif _pc == 7712 then
                                if r32 <= 134 then
                                    _pc = 9511
                                else
                                    _pc = 7322
                                end
                            elseif _pc == 7722 then
                                if r32 <= 194 then
                                    _pc = 9374
                                else
                                    _pc = 9550
                                end
                            elseif _pc == 7724 then
                                if r32 <= 234 then
                                    _pc = 7833
                                else
                                    _pc = 8020
                                end
                            elseif _pc == 7726 then
                                if r32 <= 148 then
                                    _pc = 8945
                                else
                                    _pc = 9500
                                end
                            elseif _pc == 7730 then
                                r100(78000803, 4)
                                r102()
                                r32 = 121
                                r84 = 187477769
                                _pc = 4669
                            elseif _pc == 7776 then
                                if r32 <= 168 then
                                    _pc = 5050
                                else
                                    _pc = 9006
                                end
                            else
                                _deobf_else_9 = true
                            end
                        end
                    end
                else
                    if _pc <= 8071 then
                        if _pc <= 7890 then
                            if _pc == 7796 then
                                r99(324981234, r29)
                                r32 = 162
                                r84 = r42
                                _pc = 8931
                            elseif _pc == 7833 then
                                if r32 <= 217 then
                                    _pc = 9674
                                else
                                    _pc = 9422
                                end
                            elseif _pc == 7836 then
                                r32 = 225
                                r21 = 684453
                                _pc = 6938
                            elseif _pc == 7849 then
                                if r32 then
                                    _pc = 7850
                                else
                                    _pc = 7874
                                end
                            elseif _pc == 7850 then
                                r21 = r5
                                if r32 <= 133 then
                                    _pc = 7855
                                else
                                    _pc = 7557
                                end
                            elseif _pc == 7855 then
                                if r32 <= 66 then
                                    _pc = 351
                                else
                                    _pc = 3858
                                end
                            elseif _pc == 7878 then
                                r32 = 95
                                _pc = 7850
                            elseif _pc == 7890 then
                                if r32 <= 165 then
                                    _pc = 7907
                                else
                                    _pc = 7911
                                end
                            else
                                _deobf_else_9 = true
                            end
                        else
                            if _pc == 7896 then
                                r32 = 147
                                r29 = r3
                                _pc = 8929
                            elseif _pc == 7907 then
                                r3 = _ENV.o[r21]
                                if r21 ~= 1 then
                                    _pc = 7896
                                else
                                    _pc = 7884
                                end
                            elseif _pc == 7911 then
                                r5 = r30.GetService(r30, "StarterPlayer")
                                r6 = "StarterPlayer"
                                r7 = 132294856
                                r21(r5, r6, r7)
                                r7 = r30
                                r8 = r5.Parent
                                r6 = r22(r7, r8)
                                r32 = r6
                                if r32 then
                                    _pc = 7878
                                else
                                    _pc = 7849
                                end
                            elseif _pc == 7921 then
                                r100(78000803, 4)
                                r102()
                                r32 = 248
                                r84 = 187477769
                                _pc = 5752
                            elseif _pc == 7960 then
                                if r32 <= 163 then
                                    _pc = 6617
                                else
                                    _pc = 5061
                                end
                            elseif _pc == 7963 then
                                if r32 <= 195 then
                                    _pc = 8925
                                else
                                    _pc = 6623
                                end
                            elseif _pc == 8020 then
                                if r32 <= 251 then
                                    _pc = 5653
                                else
                                    _pc = 5536
                                end
                            elseif _pc == 8055 then
                                r100(78000803, 4)
                                r1 = bit32.bxor(r1, bit32.band(r127, 4294967295))
                                r102()
                                r84 = 187477769
                                r1 = bit32.bxor(r1, 132)
                                r32 = 255
                                _pc = 6312
                            elseif _pc == 8071 then
                                if r32 <= 183 then
                                    _pc = 8402
                                else
                                    _pc = 8940
                                end
                            else
                                _deobf_else_9 = true
                            end
                        end
                    else
                        if _pc <= 8361 then
                            if _pc == 8078 then
                                r32 = 220
                                r21 = r3
                                _pc = 7237
                            elseif _pc == 8090 then
                                if r32 <= 152 then
                                    _pc = 8352
                                else
                                    _pc = 8102
                                end
                            elseif _pc == 8102 then
                                r100(r42, 4)
                                r100(r107, 4)
                                r42 = r84
                                r74 = 143201708
                                r66 = 956509730
                                r3 = coroutine.wrap
                                r169 = bit32.band(1544531108 + 514808905, 4294967295)
                                r4 = function(...)
                                    local l1_r2, l1_r4, l1_r7
                                    l1_r2 = 1
                                    while true do
                                        coroutine.yield(r74)
                                        l1_r4 = coroutine.yield
                                        l1_r7 = r66
                                        l1_r4(l1_r7)
                                        r100(78000803, 4)
                                        r84 = 187477769
                                        r102()
                                        l1_r2 = r169 ~= 63815293
                                        if l1_r2 then
                                            l1_r2 = 2
                                            r169 = bit32.bxor(r169, 4101061869)
                                            l1_r2 = 0
                                            return
                                        else
                                            if l1_r2 then
                                                if l1_r2 <= 0 then
                                                    break
                                                elseif l1_r2 <= 1 then
                                                    continue
                                                else
                                                    r169 = bit32.bxor(r169, 4101061869)
                                                    l1_r2 = 0
                                                    return
                                                end
                                            else
                                                l1_r2 = 0
                                                return
                                            end
                                        end
                                    end
                                end
                                r34 = r3(r4)
                                r4 = r34()
                                r5 = r74
                                r3 = r22(r4, r5)
                                if r3 then
                                    _pc = 8335
                                else
                                    _pc = 8316
                                end
                            elseif _pc == 8113 then
                                if r118 ~= 133 then
                                    _pc = 4975
                                else
                                    _pc = 8183
                                end
                            elseif _pc == 8119 then
                                if r32 <= 150 then
                                    _pc = 8113
                                else
                                    _pc = 8308
                                end
                            elseif _pc == 8281 then
                                if r32 <= 151 then
                                    _pc = 8119
                                else
                                    _pc = 8090
                                end
                            elseif _pc == 8316 then
                                r32 = 129
                                _pc = 3250
                            elseif _pc == 8335 then
                                r32 = 57
                                r62 = 94
                                _pc = 954
                            elseif _pc == 8361 then
                                r32 = 140
                                _pc = 9698
                            else
                                _deobf_else_9 = true
                            end
                        else
                            if _pc == 8367 then
                                if r32 <= 143 then
                                    _pc = 5073
                                else
                                    _pc = 7317
                                end
                            elseif _pc == 8402 then
                                if r32 <= 174 then
                                    _pc = 7710
                                else
                                    _pc = 9459
                                end
                            elseif _pc == 8406 then
                                if r31 then
                                    _pc = 6437
                                else
                                    _pc = 9647
                                end
                            elseif _pc == 8464 then
                                if r32 <= 145 then
                                    _pc = 8367
                                else
                                    _pc = 5069
                                end
                            elseif _pc == 8468 then
                                r32 = 28
                                _pc = 395
                            elseif _pc == 8511 then
                                if r32 <= 159 then
                                    _pc = 6412
                                else
                                    _pc = 6605
                                end
                            elseif _pc == 8513 then
                                r100(78000803, 4)
                                r102()
                                r32 = 180
                                r84 = 187477769
                                _pc = 8521
                            elseif _pc == 8519 then
                                if r32 <= 182 then
                                    _pc = 8622
                                else
                                    _pc = 8846
                                end
                            elseif _pc == 8521 then
                                r3, r4 = pcall(_ENV.r)
                                r30 = r3
                                r29 = r4
                                r3, r4 = pcall(_ENV.w)
                                r31 = r4
                                r6 = pcall
                                r7 = _ENV.P
                                r4, r5 = r6(r7)
                                r19 = r4
                                r63 = r5
                                if r30 then
                                    _pc = 8552
                                else
                                    _pc = 8532
                                end
                            else
                                _deobf_else_9 = true
                            end
                        end
                    end
                end
            else
                if _pc <= 9046 then
                    if _pc <= 8748 then
                        if _pc <= 8687 then
                            if _pc == 8532 then
                                r32 = 24
                                r30 = r3
                                _pc = 339
                            elseif _pc == 8552 then
                                r32 = 24
                                _pc = 339
                            elseif _pc == 8569 then
                                if r32 <= 181 then
                                    _pc = 8642
                                else
                                    _pc = 8519
                                end
                            elseif _pc == 8629 then
                                if r32 <= 179 then
                                    _pc = 8879
                                else
                                    _pc = 8521
                                end
                            elseif _pc == 8672 then
                                if r32 <= 176 then
                                    _pc = 8822
                                else
                                    _pc = 8717
                                end
                            elseif _pc == 8682 then
                                r32 = 9
                                _pc = 560
                            elseif _pc == 8685 then
                                r32 = r170
                                if r32 then
                                    _pc = 8701
                                else
                                    _pc = 8682
                                end
                            elseif _pc == 8687 then
                                r32 = 25
                                _pc = 322
                            else
                                _deobf_else_9 = true
                            end
                        else
                            if _pc == 8695 then
                                if r32 <= 66 then
                                    _pc = 351
                                else
                                    _pc = 3858
                                end
                            elseif _pc == 8701 then
                                if r32 <= 133 then
                                    _pc = 8695
                                else
                                    _pc = 7557
                                end
                            elseif _pc == 8707 then
                                if r21 then
                                    _pc = 8719
                                else
                                    _pc = 8723
                                end
                            elseif _pc == 8708 then
                                pcall(coroutine.close, r34)
                                r110 = r0
                                r170 = false
                                r3 = function(...)
                                    local l1_r4
                                    l1_r4 = coroutine.running()
                                    r110 = l1_r4
                                    r81(0)
                                    r170 = true
                                    r100(78000803, 4)
                                    r84 = 187477769
                                    r102()
                                end
                                r29(r3)
                                if r170 then
                                    _pc = 8687
                                else
                                    _pc = 8685
                                end
                            elseif _pc == 8717 then
                                if r32 <= 177 then
                                    _pc = 8708
                                else
                                    _pc = 8707
                                end
                            elseif _pc == 8719 then
                                r32 = 202
                                _pc = 7445
                            elseif _pc == 8723 then
                                r32 = r21
                                if r32 then
                                    _pc = 9478
                                else
                                    _pc = 8725
                                end
                            elseif _pc == 8725 then
                                r32 = 12
                                _pc = 1528
                            elseif _pc == 8748 then
                                r7 = "RunService"
                                r5 = r30.GetService(r30, r7)
                                r29 = r5
                                r21(r29, "RunService", 132294856)
                                r1 = bit32.bxor(r1, bit32.band(r126, 4294967295))
                                _pc = 8837
                            else
                                _deobf_else_9 = true
                            end
                        end
                    else
                        if _pc <= 8925 then
                            if _pc == 8822 then
                                if r32 <= 175 then
                                    _pc = 8748
                                else
                                    _pc = 8805
                                end
                            elseif _pc == 8837 then
                                r5 = r29.Parent
                                break
                            elseif _pc == 8846 then
                                r109(r21)
                                r109(r29)
                                r109(r31)
                                r109(r80)
                                r109(r81, {})
                                r3 = unpack
                                r109(r3)
                                r109(r37)
                                r109(r63)
                                r4 = 192181248
                                if true then
                                    _pc = 1510
                                else
                                    _pc = 108
                                end
                            elseif _pc == 8863 then
                                if r32 <= 180 then
                                    _pc = 8629
                                else
                                    _pc = 8569
                                end
                            elseif _pc == 8879 then
                                if r21 then
                                    _pc = 8894
                                else
                                    _pc = 8884
                                end
                            elseif _pc == 8884 then
                                r32 = r21
                                if r32 then
                                    _pc = 9478
                                else
                                    _pc = 8891
                                end
                            elseif _pc == 8904 then
                                if r32 <= 172 then
                                    _pc = 7658
                                else
                                    _pc = 7509
                                end
                            elseif _pc == 8925 then
                                if r32 <= 193 then
                                    _pc = 6408
                                else
                                    _pc = 7722
                                end
                            else
                                _deobf_else_9 = true
                            end
                        else
                            if _pc == 8927 then
                                if r32 <= 215 then
                                    _pc = 8031
                                else
                                    _pc = 9169
                                end
                            elseif _pc == 8929 then
                                r32 = r21 == 2
                                if r32 then
                                    _pc = 8082
                                else
                                    _pc = 6434
                                end
                            elseif _pc == 8931 then
                                r29 = r19("Folder")
                                r21(r29, "Folder", 132294856)
                                r7 = pcall
                                r1 = bit32.bxor(r1, bit32.band(r123, 4294967295))
                                r8 = r29.FindFirstChild
                                r5 = Vector3.new(992.432373046875, -93.05499267578125, 825.1328125)
                                r3, r4 = r7(r8, r5, 586867532)
                                r42 = not r3
                                if r103[r42] then
                                    _pc = 6439
                                else
                                    _pc = 7600
                                end
                            elseif _pc == 8940 then
                                if r32 <= 191 then
                                    _pc = 5075
                                else
                                    _pc = 7963
                                end
                            elseif _pc == 8945 then
                                r14 = table.pack(r14(r15, r16, r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32, r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45, r46, r47, r48, r49, r50, r51, r52, r53, r54, r55, r56, r57, r58, r59, r60, r61, r62, r63, r64, r65, r66, r67, r68, r69, r70))
                                r102()
                                r84 = 187477769
                                r70 = r19 >= 196
                                if r32 <= 133 then
                                    _pc = 7606
                                else
                                    _pc = 7557
                                end
                            elseif _pc == 9006 then
                                if r32 <= 169 then
                                    _pc = 5093
                                else
                                    _pc = 7611
                                end
                            elseif _pc == 9012 then
                                r99(324981234, r21)
                                r32 = 84
                                _pc = 4490
                            elseif _pc == 9038 then
                                if r32 <= 155 then
                                    _pc = 9118
                                else
                                    _pc = 9046
                                end
                            elseif _pc == 9046 then
                                if r32 <= 156 then
                                    _pc = 9075
                                else
                                    _pc = 9086
                                end
                            else
                                _deobf_else_9 = true
                            end
                        end
                    end
                else
                    if _pc <= 9478 then
                        if _pc <= 9353 then
                            if _pc == 9086 then
                                r100(78000803, 4)
                                r102()
                                r32 = 229
                                r84 = 187477769
                                _pc = 7097
                            elseif _pc == 9094 then
                                r32 = r3
                                if r32 then
                                    _pc = 9478
                                else
                                    _pc = 9108
                                end
                            elseif _pc == 9100 then
                                r100(78000803, 4)
                                r3 = r63 == 133
                                r32 = 41
                                if r3 then
                                    _pc = 2196
                                else
                                    _pc = 9094
                                end
                            elseif _pc == 9118 then
                                if r32 <= 154 then
                                    _pc = 9104
                                else
                                    _pc = 9100
                                end
                            elseif _pc == 9163 then
                                if r32 <= 202 then
                                    _pc = 7455
                                else
                                    _pc = 9398
                                end
                            elseif _pc == 9169 then
                                if r32 <= 216 then
                                    _pc = 7811
                                else
                                    _pc = 7796
                                end
                            elseif _pc == 9229 then
                                if r32 <= 212 then
                                    _pc = 8029
                                else
                                    _pc = 7572
                                end
                            elseif _pc == 9353 then
                                if r32 <= 138 then
                                    _pc = 9571
                                else
                                    _pc = 7637
                                end
                            else
                                _deobf_else_9 = true
                            end
                        else
                            if _pc == 9359 then
                                r43(403433337, r27)
                                r43(403433337, r88)
                                r43(403433337, r19)
                                r43(403433337, r89)
                                r43(403433337, r90)
                                r3 = function(...)
                                    local l1_r2, l1_r4, l1_r8, l1_r9, l1_r16, l1_r17, l1_r18, l1_r19
                                    l1_r16, l1_r17, l1_r18 = ...
                                    for l1_r4 in l1_r16, l1_r19, l1_r19 do
                                        l1_r8, l1_r9 = r67(l1_r4, bit32.bxor(l1_r18, 233921869))
                                        l1_r2 = l1_r8
                                        l1_r17[l1_r9] = l1_r19
                                    end
                                    for l1_r3 in l1_r17, l1_r19, l1_r19 do
                                        r100(78000803, 4)
                                        r84 = 187477769
                                        r102()
                                    end
                                end
                                r4 = r27.new
                                r5 = Path2DControlPoint
                                r76 = r88.new
                                r64 = r19.new
                                r77 = Color3.new
                                r78 = Rect.new
                                r60 = UDim2.new
                                r61 = UDim.new
                                r59 = r5.new
                                r34 = { isvararg = true, currentline = -1 }
                                r32 = 1
                                r27 = r3
                                r19 = r4
                                if r32 <= 133 then
                                    _pc = 9619
                                else
                                    _pc = 7557
                                end
                            elseif _pc == 9370 then
                                if r32 <= 140 then
                                    _pc = 9698
                                else
                                    _pc = 8055
                                end
                            elseif _pc == 9374 then
                                r38 = r38[2]
                                r113 = buffer.create(16)
                                _ENV[127] = function(s, Y, p)
                                    local T
                                    local k, P, J, e, o, n, g, N, C, R, u, S = s, Y, p
                                    p = nil
                                    local s_16, Y_7 = k[4][P], k[7]
                                    local T_1 = s_16 + 1
                                    s_16 = buffer.readu8(Y_7, T_1)
                                    e, o, n = Y_7, T_1, s_16
                                    if s_16 < 128 then
                                        p = nil
                                        o = o + 1
                                    else
                                        p = nil
                                        local s_15 = buffer.readu8(e, o + 1)
                                        g = s_15
                                        if s_15 < 128 then
                                            p = nil
                                            n, o = n - 128 + g * 128, o + 2
                                        else
                                            p = nil
                                            local s_2 = buffer.readu8(e, o + 2)
                                            N = s_2
                                            if s_2 < 128 then
                                                p = nil
                                                n, o = (n - 128) * 128 + (g - 128) + N * 16384, o + 3
                                            else
                                                p = nil
                                                local s_3 = buffer.readu8(e, o + 3)
                                                n, o = (n - 128) * 16384 + (g - 128) * 128 + (N - 128) + s_3 % 128 * 2097152 + (s_3 - s_3 % 128) * 2097152, o + 4
                                            end
                                        end
                                    end
                                    p = nil
                                    p = (J + P) % 256
                                    local buf, Z, _ = buffer.create(n), J * 16843009, n - n % 4
                                    local D = _ - 1
                                    local a = -4
                                    local L = {
                                        nil,
                                        D,
                                        a,
                                        4,
                                        T
                                    }
                                    T, P, g, N, C, R, u = L, p, 217, 215, buf, Z, _
                                    while true do
                                        p = nil
                                        local s_11, Y_3, d = T[3], T[4], T[2]
                                        local Z, _ = s_11 + Y_3, Y_3 <= 0
                                        s_11, Y_3 = Z >= d, Z <= d
                                        d = _ and s_11 or not _ and Y_3
                                        T[3] = Z
                                        if d then
                                            S = Z
                                            p = nil
                                            local s_17, Y_8, T_2 = buffer.writeu32, buffer.readu32(e, o + S), r111[P]
                                            buffer.writeu32(C, S, bit32.bxor(Y_8, T_2, R))
                                            p = r112[P]
                                            P = p
                                        else
                                            break
                                        end
                                    end
                                    p = nil
                                    Y = T[5]
                                    T = Y
                                    p = nil
                                    local Y_1, d = n - 1, 1
                                    s = u - 1
                                    local Z = {
                                        nil,
                                        Y_1,
                                        1,
                                        s,
                                        T
                                    }
                                    T = Z
                                    while true do
                                        p = nil
                                        local s_14, Y_6, J_1 = T[4], T[3], T[2]
                                        local N_1, u_1 = s_14 + Y_6, Y_6 <= 0
                                        s_14, Y_6 = N_1 >= J_1, N_1 <= J_1
                                        J_1 = u_1 and s_14 or not u_1 and Y_6
                                        T[4] = N_1
                                        if J_1 then
                                            n = N_1
                                            p = nil
                                            p = (g * P + N) % 256
                                            buffer.writeu8(C, n, bit32.bxor(buffer.readu8(e, o + n), J, p))
                                            P = p
                                        else
                                            p = nil
                                            local s_7 = T[5]
                                            k[5] = _ENV[2](k)
                                            local Y_2, d, Z = _ENV:gl(k, C)
                                            local _ = buffer.readu8(C, Z)
                                            T, k, P, J, n = s_7, Y_2, d, Z, _
                                            if _ < 128 then
                                                p = nil
                                                J = J + 1
                                            else
                                                p = nil
                                                local s_6 = buffer.readu8(C, J + 1)
                                                g = s_6
                                                if s_6 < 128 then
                                                    p = nil
                                                    n, J = n - 128 + g * 128, J + 2
                                                else
                                                    p = nil
                                                    local s_9 = buffer.readu8(C, J + 2)
                                                    N = s_9
                                                    if s_9 < 128 then
                                                        p = nil
                                                        n, J = (n - 128) * 128 + (g - 128) + N * 16384, J + 3
                                                    else
                                                        p = nil
                                                        local s_8 = buffer.readu8(C, J + 3)
                                                        n, J = (n - 128) * 16384 + (g - 128) * 128 + (N - 128) + s_8 % 128 * 2097152 + (s_8 - s_8 % 128) * 2097152, J + 4
                                                    end
                                                end
                                            end
                                            p = nil
                                            local s_1 = buffer.readu8(C, J)
                                            g = s_1
                                            if s_1 < 128 then
                                                p = nil
                                                J = J + 1
                                            else
                                                p = nil
                                                local s_4 = buffer.readu8(C, J + 1)
                                                N = s_4
                                                if s_4 < 128 then
                                                    p = nil
                                                    g, J = g - 128 + N * 128, J + 2
                                                else
                                                    p = nil
                                                    local s_10 = buffer.readu8(C, J + 2)
                                                    R = s_10
                                                    if s_10 < 128 then
                                                        p = nil
                                                        g = (g - 128) * 128 + (N - 128) + R * 16384
                                                        p = nil
                                                        J = J + 3
                                                    else
                                                        p = nil
                                                        local s_5 = buffer.readu8(C, J + 3)
                                                        g, J = (g - 128) * 16384 + (N - 128) * 128 + (R - 128) + s_5 % 128 * 2097152 + (s_5 - s_5 % 128) * 2097152, J + 4
                                                    end
                                                end
                                            end
                                            p = nil
                                            local s_12 = buffer.readu8(C, J)
                                            buffer.fill(e, o + n, s_12, g)
                                            p = nil
                                            return k, P
                                        end
                                    end
                                end
                                r114 = 334456369
                                r30 = function(...)
                                    local l1_r1, l1_r2, l1_r3, l1_r4, l1_r6, l1_r7, l1_r9, l1_r10, l1_r11, l1_r12, l1_r13, l1_r14, l1_r15, l1_r16, l1_r18, l1_r19, l1_r20, l1_r22, l1_r23, l1_r28, l1_r29, l1_r30, l1_r31, l1_r33
                                    l1_r29, l1_r30, l1_r31 = ...
                                    l1_r23 = 39
                                    type _DEOBF_WARNING_1 = nil -- [DEOBF WARNING: irreducible CFG with 110 blocks at pc=1206]
                                    local _pc = 1206
                                    while true do
                                        local _deobf_else_1 = false
                                        if _pc <= 643 then
                                            if _pc <= 431 then
                                                if _pc <= 123 then
                                                    if _pc == 1 then
                                                        l1_r23 = l1_r1
                                                        if l1_r23 then
                                                            _pc = 532
                                                        else
                                                            _pc = 908
                                                        end
                                                    elseif _pc == 3 then
                                                        if l1_r23 <= 4 then
                                                            _pc = 434
                                                        else
                                                            _pc = 790
                                                        end
                                                    elseif _pc == 18 then
                                                        if l1_r23 <= 33 then
                                                            _pc = 1064
                                                        else
                                                            _pc = 1026
                                                        end
                                                    elseif _pc == 20 then
                                                        l1_r3 = l1_r6
                                                        if l1_r10 then
                                                            _pc = 44
                                                        else
                                                            _pc = 503
                                                        end
                                                    elseif _pc == 22 then
                                                        l1_r23 = 10
                                                        l1_r9 = l1_r1
                                                        _pc = 112
                                                    elseif _pc == 41 then
                                                        l1_r23 = 29
                                                        _pc = 335
                                                    elseif _pc == 44 then
                                                        l1_r19[4] = l1_r1
                                                        if l1_r10 then
                                                            _pc = 22
                                                        else
                                                            _pc = 41
                                                        end
                                                    elseif _pc == 46 then
                                                        l1_r6 = buffer.readu8
                                                        l1_r3 = l1_r30 + 2
                                                        if l1_r31 + 196473060 ~= 30534034 then
                                                            _pc = 820
                                                        else
                                                            _pc = 1192
                                                        end
                                                    elseif _pc == 55 then
                                                        l1_r23 = 38
                                                        l1_r30 = l1_r30 + 1
                                                        _pc = 247
                                                    elseif _pc == 103 then
                                                        if l1_r23 <= 14 then
                                                            _pc = 517
                                                        else
                                                            _pc = 975
                                                        end
                                                    elseif _pc == 107 then
                                                        if l1_r23 <= 9 then
                                                            _pc = 3
                                                        else
                                                            _pc = 103
                                                        end
                                                    elseif _pc == 112 then
                                                        l1_r28 = buffer.readu8(l1_r29, l1_r30)
                                                        l1_r4 = l1_r28
                                                        l1_r23 = l1_r4 < 128
                                                        if l1_r23 then
                                                            _pc = 233
                                                        else
                                                            _pc = 235
                                                        end
                                                    elseif _pc == 123 then
                                                        l1_r1 = buffer.readu8(l1_r29, l1_r30 + 2)
                                                        l1_r9 = l1_r1
                                                        l1_r1 = bit32.bxor(l1_r31, 119630877) == 478590592
                                                        l1_r23 = 25
                                                        if l1_r1 then
                                                            _pc = 625
                                                        else
                                                            _pc = 1
                                                        end
                                                    else
                                                        _deobf_else_1 = true
                                                    end
                                                else
                                                    if _pc == 136 then
                                                        if l1_r23 <= 12 then
                                                            _pc = 123
                                                        else
                                                            break
                                                        end
                                                    elseif _pc == 146 then
                                                        if l1_r23 <= 10 then
                                                            _pc = 112
                                                        else
                                                            _pc = 122
                                                        end
                                                    elseif _pc == 233 then
                                                        l1_r23 = 34
                                                        _pc = 509
                                                    elseif _pc == 235 then
                                                        if l1_r23 then
                                                            _pc = 532
                                                        else
                                                            _pc = 236
                                                        end
                                                    elseif _pc == 236 then
                                                        l1_r23 = 3
                                                        _pc = 1155
                                                    elseif _pc == 247 then
                                                        l1_r28 = buffer.readu8(l1_r29, l1_r30)
                                                        l1_r22 = l1_r28
                                                        l1_r23 = l1_r22 < 128
                                                        if l1_r23 then
                                                            _pc = 960
                                                        else
                                                            _pc = 959
                                                        end
                                                    elseif _pc == 291 then
                                                        l1_r1 = buffer.readu8(l1_r29, l1_r30 + 3)
                                                        l1_r2 = l1_r4 - 128
                                                        l1_r2 = l1_r2 * 16384 + (l1_r7 - 128) * 128 + (l1_r20 - 128)
                                                        l1_r2 = l1_r2 + l1_r1 % 128 * 2097152
                                                        l1_r1 = (l1_r1 - l1_r1 % 128) * 2097152
                                                        l1_r23 = 22
                                                        l1_r4 = l1_r2 + l1_r1
                                                        l1_r30 = l1_r30 + 4
                                                        _pc = 602
                                                    elseif _pc == 306 then
                                                        if l1_r23 <= 27 then
                                                            _pc = 371
                                                        else
                                                            _pc = 360
                                                        end
                                                    elseif _pc == 316 then
                                                        l1_r23 = 15
                                                        l1_r31 = bit32.band(l1_r31 + 777274642, 4294967295)
                                                        _pc = 494
                                                    elseif _pc == 321 then
                                                        if l1_r23 <= 29 then
                                                            _pc = 335
                                                        else
                                                            _pc = 316
                                                        end
                                                    elseif _pc == 335 then
                                                        l1_r23 = 32
                                                        l1_r19 = l1_r19[5]
                                                        _pc = 949
                                                    elseif _pc == 360 then
                                                        if l1_r23 <= 28 then
                                                            _pc = 1192
                                                        else
                                                            _pc = 321
                                                        end
                                                    elseif _pc == 371 then
                                                        if l1_r23 <= 26 then
                                                            _pc = 291
                                                        else
                                                            _pc = 344
                                                        end
                                                    elseif _pc == 431 then
                                                        l1_r23 = 12
                                                        _pc = 123
                                                    else
                                                        _deobf_else_1 = true
                                                    end
                                                end
                                            else
                                                if _pc <= 507 then
                                                    if _pc == 434 then
                                                        if l1_r23 <= 1 then
                                                            _pc = 562
                                                        else
                                                            _pc = 1107
                                                        end
                                                    elseif _pc == 440 then
                                                        l1_r23 = 9
                                                        _pc = 46
                                                    elseif _pc == 444 then
                                                        l1_r6 = buffer.readu8
                                                        l1_r31 = bit32.band(l1_r31 + 3517692654, 4294967295)
                                                        l1_r1 = l1_r6(l1_r29, l1_r30 + 1)
                                                        l1_r9 = l1_r1
                                                        l1_r23 = l1_r9 < 128
                                                        if l1_r23 then
                                                            _pc = 458
                                                        else
                                                            _pc = 465
                                                        end
                                                    elseif _pc == 458 then
                                                        l1_r23 = 37
                                                        _pc = 879
                                                    elseif _pc == 465 then
                                                        if l1_r23 then
                                                            _pc = 532
                                                        else
                                                            _pc = 440
                                                        end
                                                    elseif _pc == 466 then
                                                        if l1_r23 <= 19 then
                                                            _pc = 470
                                                        else
                                                            _pc = 444
                                                        end
                                                    elseif _pc == 486 then
                                                        if l1_r23 <= 37 then
                                                            _pc = 879
                                                        else
                                                            _pc = 247
                                                        end
                                                    elseif _pc == 490 then
                                                        if l1_r23 <= 38 then
                                                            _pc = 1037
                                                        else
                                                            _pc = 1048
                                                        end
                                                    elseif _pc == 494 then
                                                        l1_r2 = l1_r22 - 52256
                                                        l1_r28 = buffer.readu8(l1_r29, l1_r30)
                                                        l1_r30 = l1_r30 + 1
                                                        l1_r1 = 760129240
                                                        l1_r16[6] = l1_r28 ~= 0
                                                        l1_r31 = bit32.band(l1_r31 + l1_r1, 4294967295)
                                                        l1_r22 = table.create(l1_r2)
                                                        l1_r16[4] = l1_r22
                                                        l1_r11 = 1
                                                        l1_r14 = 1 - l1_r11
                                                        l1_r13 = l1_r2
                                                        l1_r10 = {
                                                            l1_r11,
                                                            l1_r33,
                                                            l1_r13,
                                                            l1_r14,
                                                            l1_r19
                                                        }
                                                        l1_r23 = 5
                                                        l1_r19 = l1_r10
                                                        _pc = 701
                                                    elseif _pc == 502 then
                                                        if l1_r6 then
                                                            _pc = 506
                                                        else
                                                            _pc = 20
                                                        end
                                                    elseif _pc == 503 then
                                                        l1_r10 = l1_r3
                                                        _pc = 44
                                                    elseif _pc == 506 then
                                                        if l1_r10 then
                                                            _pc = 44
                                                        else
                                                            _pc = 503
                                                        end
                                                    elseif _pc == 507 then
                                                        l1_r10 = l1_r2
                                                        if l1_r6 then
                                                            _pc = 506
                                                        else
                                                            _pc = 20
                                                        end
                                                    else
                                                        _deobf_else_1 = true
                                                    end
                                                else
                                                    if _pc == 509 then
                                                        l1_r23 = 22
                                                        l1_r30 = l1_r30 + 1
                                                        _pc = 602
                                                    elseif _pc == 517 then
                                                        if l1_r23 <= 11 then
                                                            _pc = 146
                                                        else
                                                            _pc = 136
                                                        end
                                                    elseif _pc == 526 then
                                                        if l1_r23 <= 18 then
                                                            _pc = 984
                                                        else
                                                            _pc = 466
                                                        end
                                                    elseif _pc == 532 then
                                                        if l1_r23 <= 20 then
                                                            _pc = 107
                                                        else
                                                            _pc = 928
                                                        end
                                                    elseif _pc == 538 then
                                                        if l1_r23 then
                                                            _pc = 532
                                                        else
                                                            _pc = 547
                                                        end
                                                    elseif _pc == 562 then
                                                        if l1_r23 <= 0 then
                                                            _pc = 539
                                                        else
                                                            _pc = 568
                                                        end
                                                    elseif _pc == 568 then
                                                        l1_r1 = buffer.readu8(l1_r29, l1_r30 + 1)
                                                        l1_r4 = l1_r1
                                                        l1_r23 = l1_r4 < 128
                                                        if l1_r23 then
                                                            _pc = 564
                                                        else
                                                            _pc = 538
                                                        end
                                                    elseif _pc == 602 then
                                                        l1_r22[l1_r9] = l1_r4
                                                        l1_r23 = 5
                                                        _pc = 701
                                                    elseif _pc == 606 then
                                                        if l1_r23 <= 21 then
                                                            _pc = 617
                                                        else
                                                            _pc = 602
                                                        end
                                                    elseif _pc == 610 then
                                                        if l1_r23 <= 23 then
                                                            _pc = 676
                                                        else
                                                            _pc = 691
                                                        end
                                                    elseif _pc == 615 then
                                                        if l1_r23 <= 22 then
                                                            _pc = 606
                                                        else
                                                            _pc = 610
                                                        end
                                                    elseif _pc == 625 then
                                                        if not l1_r16 then
                                                            _pc = 643
                                                        else
                                                            _pc = 643
                                                        end
                                                    elseif _pc == 629 then
                                                        l1_r18 = (l1_r18 - 128) * 128 + (l1_r22 - 128) + l1_r9 * 16384
                                                        l1_r1 = 1220951489
                                                        l1_r1 = l1_r1 ~= 180181325
                                                        l1_r23 = 17
                                                        if l1_r1 then
                                                            _pc = 386
                                                        else
                                                            _pc = 645
                                                        end
                                                    elseif _pc == 643 then
                                                        l1_r23 = l1_r9 < 128
                                                        if l1_r23 then
                                                            _pc = 672
                                                        else
                                                            _pc = 905
                                                        end
                                                    else
                                                        _deobf_else_1 = true
                                                    end
                                                end
                                            end
                                        else
                                            if _pc <= 903 then
                                                if _pc <= 768 then
                                                    if _pc == 645 then
                                                        l1_r23 = l1_r1
                                                        if l1_r23 then
                                                            _pc = 532
                                                        else
                                                            _pc = 647
                                                        end
                                                    elseif _pc == 647 then
                                                        l1_r23 = 40
                                                        _pc = 752
                                                    elseif _pc == 664 then
                                                        l1_r23 = 2
                                                        _pc = 1096
                                                    elseif _pc == 666 then
                                                        l1_r23 = 26
                                                        _pc = 291
                                                    elseif _pc == 672 then
                                                        l1_r23 = 24
                                                        _pc = 629
                                                    elseif _pc == 676 then
                                                        l1_r1 = buffer.readu8(l1_r29, l1_r30 + 2)
                                                        l1_r20 = l1_r1
                                                        l1_r23 = l1_r20 < 128
                                                        if l1_r23 then
                                                            _pc = 664
                                                        else
                                                            _pc = 685
                                                        end
                                                    elseif _pc == 685 then
                                                        if l1_r23 then
                                                            _pc = 532
                                                        else
                                                            _pc = 666
                                                        end
                                                    elseif _pc == 691 then
                                                        if l1_r23 <= 24 then
                                                            _pc = 629
                                                        else
                                                            _pc = 625
                                                        end
                                                    elseif _pc == 701 then
                                                        l1_r2 = l1_r19[1]
                                                        l1_r3 = l1_r19[3]
                                                        l1_r1 = l1_r19[4] + l1_r2
                                                        l1_r2 = l1_r2 <= 0
                                                        l1_r6 = not l1_r2
                                                        l1_r10 = l1_r1 >= l1_r3
                                                        l1_r3 = l1_r1 <= l1_r3
                                                        if l1_r2 then
                                                            _pc = 502
                                                        else
                                                            _pc = 507
                                                        end
                                                    elseif _pc == 708 then
                                                        l1_r1 = l1_r22 % l1_r4 * 2097152
                                                        l1_r22 = l1_r9 + l1_r1 + (l1_r22 - l1_r22 % 128) * 2097152
                                                        l1_r23 = 30
                                                        l1_r30 = l1_r30 + 4
                                                        _pc = 316
                                                    elseif _pc == 735 then
                                                        if l1_r31 ~= 206936605 then
                                                            _pc = 708
                                                        else
                                                            _pc = 708
                                                        end
                                                    elseif _pc == 752 then
                                                        l1_r23 = 15
                                                        l1_r30 = l1_r30 + 1
                                                        _pc = 494
                                                    elseif _pc == 768 then
                                                        l1_r1 = buffer.readu8(l1_r29, l1_r30 + 3)
                                                        l1_r2 = (l1_r22 - 128) * 16384
                                                        l1_r9 = l1_r2 + (l1_r9 - 128) * 128 + (l1_r4 - 128)
                                                        l1_r23 = 41
                                                        l1_r4 = 128
                                                        l1_r22 = l1_r1
                                                        _pc = 735
                                                    else
                                                        _deobf_else_1 = true
                                                    end
                                                else
                                                    if _pc == 790 then
                                                        if l1_r23 <= 6 then
                                                            _pc = 1171
                                                        else
                                                            _pc = 794
                                                        end
                                                    elseif _pc == 794 then
                                                        if l1_r23 <= 7 then
                                                            _pc = 758
                                                        else
                                                            _pc = 903
                                                        end
                                                    elseif _pc == 799 then
                                                        if l1_r23 <= 31 then
                                                            _pc = 55
                                                        else
                                                            _pc = 949
                                                        end
                                                    elseif _pc == 811 then
                                                        l1_r23 = 8
                                                        _pc = 768
                                                    elseif _pc == 814 then
                                                        l1_r23 = 33
                                                        _pc = 1064
                                                    elseif _pc == 820 then
                                                        l1_r1 = l1_r6(l1_r29, l1_r3)
                                                        l1_r4 = l1_r1
                                                        l1_r23 = l1_r4 < 128
                                                        if l1_r23 then
                                                            _pc = 814
                                                        else
                                                            _pc = 825
                                                        end
                                                    elseif _pc == 825 then
                                                        if l1_r23 then
                                                            _pc = 532
                                                        else
                                                            _pc = 811
                                                        end
                                                    elseif _pc == 841 then
                                                        l1_r23 = 31
                                                        _pc = 55
                                                    elseif _pc == 843 then
                                                        if l1_r23 then
                                                            _pc = 532
                                                        else
                                                            _pc = 850
                                                        end
                                                    elseif _pc == 850 then
                                                        l1_r23 = 28
                                                        _pc = 1192
                                                    elseif _pc == 859 then
                                                        l1_r23 = 20
                                                        _pc = 444
                                                    elseif _pc == 879 then
                                                        l1_r23 = 30
                                                        l1_r22 = l1_r22 - 128 + l1_r9 * 128
                                                        l1_r30 = l1_r30 + 2
                                                        _pc = 316
                                                    elseif _pc == 890 then
                                                        if l1_r23 <= 15 then
                                                            _pc = 494
                                                        else
                                                            _pc = 522
                                                        end
                                                    elseif _pc == 903 then
                                                        if l1_r23 <= 8 then
                                                            _pc = 768
                                                        else
                                                            _pc = 46
                                                        end
                                                    else
                                                        _deobf_else_1 = true
                                                    end
                                                end
                                            else
                                                if _pc <= 1026 then
                                                    if _pc == 905 then
                                                        if l1_r23 then
                                                            _pc = 532
                                                        else
                                                            _pc = 1173
                                                        end
                                                    elseif _pc == 908 then
                                                        l1_r23 = 6
                                                        _pc = 966
                                                    elseif _pc == 915 then
                                                        if l1_r23 then
                                                            _pc = 532
                                                        else
                                                            _pc = 431
                                                        end
                                                    elseif _pc == 924 then
                                                        if l1_r23 <= 35 then
                                                            _pc = 995
                                                        else
                                                            _pc = 490
                                                        end
                                                    elseif _pc == 928 then
                                                        if l1_r23 <= 30 then
                                                            _pc = 1188
                                                        else
                                                            _pc = 924
                                                        end
                                                    elseif _pc == 938 then
                                                        l1_r22 = 7
                                                        if l1_r23 then
                                                            _pc = 532
                                                        else
                                                            _pc = 932
                                                        end
                                                    elseif _pc == 940 then
                                                        l1_r23 = 18
                                                        _pc = 938
                                                    elseif _pc == 949 then
                                                        l1_r28 = buffer.readu8(l1_r29, l1_r30)
                                                        l1_r9 = l1_r28
                                                        l1_r23 = l1_r9 < 128
                                                        l1_r31 = l1_r31 - 463662058
                                                        if l1_r23 then
                                                            _pc = 940
                                                        else
                                                            _pc = 938
                                                        end
                                                    elseif _pc == 959 then
                                                        if l1_r23 then
                                                            _pc = 532
                                                        else
                                                            _pc = 859
                                                        end
                                                    elseif _pc == 960 then
                                                        l1_r23 = 40
                                                        _pc = 752
                                                    elseif _pc == 966 then
                                                        l1_r4 = l1_r4 - 128 + l1_r7 * 128
                                                        l1_r30 = l1_r30 + 2
                                                        l1_r23 = 22
                                                        _pc = 602
                                                    elseif _pc == 975 then
                                                        if l1_r23 <= 17 then
                                                            _pc = 890
                                                        else
                                                            _pc = 526
                                                        end
                                                    elseif _pc == 995 then
                                                        if l1_r23 <= 32 then
                                                            _pc = 799
                                                        else
                                                            _pc = 18
                                                        end
                                                    elseif _pc == 1026 then
                                                        if l1_r23 <= 34 then
                                                            _pc = 509
                                                        else
                                                            _pc = 8
                                                        end
                                                    else
                                                        _deobf_else_1 = true
                                                    end
                                                else
                                                    if _pc == 1037 then
                                                        if l1_r23 <= 36 then
                                                            _pc = 73
                                                        else
                                                            _pc = 486
                                                        end
                                                    elseif _pc == 1048 then
                                                        if l1_r23 <= 39 then
                                                            _pc = 1206
                                                        else
                                                            _pc = 1079
                                                        end
                                                    elseif _pc == 1064 then
                                                        l1_r22 = (l1_r22 - 128) * 128 + (l1_r9 - 128) + l1_r4 * 16384
                                                        l1_r1 = 3517692654
                                                        l1_r30 = l1_r30 + 3
                                                        l1_r23 = 30
                                                        _pc = 316
                                                    elseif _pc == 1079 then
                                                        if l1_r23 <= 40 then
                                                            _pc = 752
                                                        else
                                                            _pc = 735
                                                        end
                                                    elseif _pc == 1082 then
                                                        if l1_r23 <= 3 then
                                                            _pc = 1155
                                                        else
                                                            _pc = 1086
                                                        end
                                                    elseif _pc == 1096 then
                                                        l1_r4 = (l1_r4 - 128) * 128 + (l1_r7 - 128) + l1_r20 * 16384
                                                        l1_r23 = 22
                                                        l1_r30 = l1_r30 + 3
                                                        _pc = 602
                                                    elseif _pc == 1106 then
                                                        if l1_r23 then
                                                            _pc = 532
                                                        else
                                                            _pc = 1141
                                                        end
                                                    elseif _pc == 1107 then
                                                        if l1_r23 <= 2 then
                                                            _pc = 1096
                                                        else
                                                            _pc = 1082
                                                        end
                                                    elseif _pc == 1111 then
                                                        l1_r23 = 6
                                                        _pc = 966
                                                    elseif _pc == 1141 then
                                                        l1_r23 = 23
                                                        _pc = 676
                                                    elseif _pc == 1155 then
                                                        l1_r1 = buffer.readu8(l1_r29, l1_r30 + 1)
                                                        l1_r7 = l1_r1
                                                        l1_r23 = l1_r7 < 128
                                                        if l1_r23 then
                                                            _pc = 1111
                                                        else
                                                            _pc = 1106
                                                        end
                                                    elseif _pc == 1171 then
                                                        if l1_r23 <= 5 then
                                                            _pc = 701
                                                        else
                                                            _pc = 966
                                                        end
                                                    elseif _pc == 1188 then
                                                        if l1_r23 <= 25 then
                                                            _pc = 615
                                                        else
                                                            _pc = 306
                                                        end
                                                    elseif _pc == 1192 then
                                                        l1_r6 = buffer.readu8
                                                        l1_r3 = l1_r30 + 1
                                                        l1_r1 = l1_r6(l1_r29, l1_r3)
                                                        l1_r22 = l1_r1
                                                        l1_r23 = l1_r22 < 128
                                                        if l1_r23 then
                                                            _pc = 855
                                                        else
                                                            _pc = 915
                                                        end
                                                    else
                                                        _deobf_else_1 = true
                                                    end
                                                end
                                            end
                                        end
                                        if _deobf_else_1 then
                                            l1_r16 = {}
                                            l1_r28 = buffer.readu8(l1_r29, l1_r30)
                                            l1_r18 = l1_r28
                                            l1_r23 = l1_r18 < 128
                                            if l1_r23 then
                                                _pc = 841
                                            else
                                                _pc = 843
                                            end
                                        end
                                    end
                                    if not (l1_r23 <= 13) then
                                        l1_r1 = buffer.readu8(l1_r29, l1_r30 + 3)
                                        l1_r2 = l1_r9 - 128
                                        l1_r4 = l1_r2 * 16384 + (l1_r4 - 128) * 128
                                        l1_r31 = l1_r31 + 71993952
                                        l1_r7 = l1_r7 - 128
                                        l1_r2 = 760129240
                                        l1_r23 = 36
                                        l1_r9 = l1_r1
                                        l1_r1 = l1_r4 + l1_r7 + l1_r9 % 128 * 2097152
                                        l1_r2 = (l1_r9 - l1_r9 % 128) * 2097152
                                        l1_r9 = l1_r1 + l1_r2
                                        l1_r30 = l1_r30 + 4
                                        l1_r31 = l1_r31 - 71993952
                                        l1_r23 = 19
                                        l1_r23 = 13
                                    end
                                    l1_r11 = buffer.create(l1_r9)
                                    l1_r10 = buffer.copy
                                    l1_r12 = 0
                                    l1_r13 = l1_r29
                                    l1_r14 = l1_r30
                                    l1_r15 = l1_r9
                                    l1_r10(l1_r11, l1_r12, l1_r13, l1_r14, l1_r15)
                                    l1_r16[l1_r22] = l1_r11
                                    _ENV[45] = l1_r30 + l1_r9
                                    l1_r13 = 177
                                    l1_r10 = _ENV[127]
                                    l1_r11 = l1_r16
                                    l1_r12 = l1_r18
                                    l1_r10 = l1_r10(l1_r11, l1_r12, l1_r13)
                                    r114 = bit32.bxor(l1_r31, 1052570555)
                                    l1_r29 = l1_r10
                                    l1_r23 = 11
                                    return l1_r29
                                end
                                r3 = game.PlaceId == 1537690962
                                if r3 then
                                    _pc = 8078
                                else
                                    _pc = 9637
                                end
                            elseif _pc == 9422 then
                                if r32 <= 225 then
                                    _pc = 7110
                                else
                                    _pc = 7308
                                end
                            elseif _pc == 9427 then
                                if r32 <= 184 then
                                    _pc = 7730
                                else
                                    _pc = 6714
                                end
                            elseif _pc == 9431 then
                                r32 = 149
                                r38 = r38[5]
                                _pc = 9500
                            elseif _pc == 9459 then
                                if r32 <= 178 then
                                    _pc = 8672
                                else
                                    _pc = 8863
                                end
                            elseif _pc == 9462 then
                                if r32 <= 166 then
                                    _pc = 6424
                                else
                                    _pc = 8071
                                end
                            elseif _pc == 9478 then
                                if r32 <= 133 then
                                    _pc = 7708
                                else
                                    _pc = 7557
                                end
                            else
                                _deobf_else_9 = true
                            end
                        end
                    else
                        if _pc <= 9635 then
                            if _pc == 9493 then
                                if r32 <= 135 then
                                    _pc = 7712
                                else
                                    _pc = 9635
                                end
                            elseif _pc == 9500 then
                                r9 = bit32.countlz
                                r6 = bit32.rshift
                                r3 = bit32.bnot(_ENV.o[4])
                                r4 = _ENV.o
                                r4 = r3 - r4[8]
                                r3 = r6(r4, 1)
                                r4 = _ENV.o
                                r3 = r9(r3 + r4[4])
                                r3 = 9 + r3
                                r4 = bit32.band(r141, 4294967295)
                                r7 = 1
                                r5 = r3
                                r8 = 1 - r7
                                r3 = {}
                                r4 = r0
                                r6 = r38
                                r3[1] = r4
                                r3[2] = r5
                                r3[3] = r6
                                r3[4] = r7
                                r3[5] = r8
                                r32 = 85
                                r38 = r3
                                _pc = 4369
                            elseif _pc == 9520 then
                                if r32 <= 213 then
                                    _pc = 9012
                                else
                                    _pc = 9535
                                end
                            elseif _pc == 9546 then
                                if r32 <= 190 then
                                    _pc = 9359
                                else
                                    _pc = 6428
                                end
                            elseif _pc == 9550 then
                                r28(192181248, r34, "next")
                                r5 = typeof
                                r4 = 192181248
                                r28(r4, r5, "typeof")
                                r5 = string.gmatch
                                r4 = 192181248
                                r6 = "gmatch"
                                r28(r4, r5, r6)
                                r5 = string.format
                                r4 = 192181248
                                r6 = "format"
                                r28(r4, r5, r6)
                                r5 = string.match
                                r4 = 192181248
                                r6 = "match"
                                r28(r4, r5, r6)
                                r28(192181248, string.find, "find")
                                r5 = string.char
                                r4 = 192181248
                                r6 = "char"
                                r3 = r28
                                r3(r4, r5, r6)
                                r5 = string.byte
                                r28(192181248, r5, "byte")
                                r32 = 66
                                _pc = 1099
                            elseif _pc == 9571 then
                                r32 = 14
                                r31 = 34
                                _pc = 287
                            elseif _pc == 9576 then
                                if r32 <= 137 then
                                    _pc = 9493
                                else
                                    _pc = 6712
                                end
                            elseif _pc == 9619 then
                                if r32 <= 66 then
                                    _pc = 351
                                else
                                    _pc = 3858
                                end
                            elseif _pc == 9635 then
                                if r32 <= 136 then
                                    _pc = 9431
                                else
                                    _pc = 8062
                                end
                            else
                                _deobf_else_9 = true
                            end
                        else
                            if _pc == 9637 then
                                r32 = 262
                                _pc = 5494
                            elseif _pc == 9647 then
                                r32 = r31
                                if r32 then
                                    _pc = 9478
                                else
                                    _pc = 8468
                                end
                            elseif _pc == 9667 then
                                r32 = 225
                                r21 = 0
                                _pc = 6938
                            elseif _pc == 9674 then
                                if r32 <= 208 then
                                    _pc = 6682
                                else
                                    _pc = 9229
                                end
                            elseif _pc == 9683 then
                                if r32 <= 146 then
                                    _pc = 8422
                                else
                                    _pc = 8929
                                end
                            elseif _pc == 9687 then
                                if r32 <= 185 then
                                    _pc = 9427
                                else
                                    _pc = 9689
                                end
                            elseif _pc == 9689 then
                                if r32 <= 186 then
                                    _pc = 6690
                                else
                                    _pc = 9702
                                end
                            elseif _pc == 9698 then
                                r100(r29, 4)
                                r32 = 85
                                _pc = 4369
                            elseif _pc == 9726 then
                                if r32 <= 205 then
                                    _pc = 7921
                                else
                                    _pc = 7836
                                end
                            else
                                _deobf_else_9 = true
                            end
                        end
                    end
                end
            end
        end
    end
    if _deobf_else_9 then
        if r32 <= 66 then
            _pc = 351
        else
            _pc = 3858
        end
    end
end
r5 = r29[r118]
r3 = bit32.band(r5 - r5 % 1, 536870911)
r4 = 2296

-- ============================================================================
-- End of Deobfuscated Output
-- VM Protos: 36 (mini-VM [6796]: 0, standalone helpers: 0)
-- Lifted Closures: 179 (inline refs: 9, standalone: 170)
-- Deobfuscation Warnings (DEOBF WARNING): 18
-- ============================================================================

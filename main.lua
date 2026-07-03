--[[
    Local Avatar Loader
    Accessories + Clothes + Body + Animations + Scaling
    + R15 Animation Toggle (7)
]]


getgenv().Time = 0.5


-- SETTINGS

getgenv().ClearAccessories = true
getgenv().Blocky = true
getgenv().CartoonAnimations = true


-- R15 Animation Loader

getgenv().CustomR15Animation = 129575609080331
getgenv().AnimationEnabled = false


-- accessory size multiplier

getgenv().AccessoryScale = 1.10



-- ACCESSORIES

getgenv().Accessories = {

    12899697464,
    15029692020,
    82893169147338,
    11708753258,

}



-- CLOTHING

getgenv().Shirt = 12155758208
getgenv().Pants = 12155759475



local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer





local function clearAccessories(character)

    for _,v in pairs(character:GetChildren()) do

        if v:IsA("Accessory") then
            v:Destroy()
        end

    end

end





local function findAttachment(character,name)

    for _,v in pairs(character:GetDescendants()) do

        if v:IsA("Attachment")
        and v.Name == name then

            return v

        end

    end

end





local function weldParts(a,b,c0,c1)

    local weld = Instance.new("Weld")

    weld.Part0 = a
    weld.Part1 = b
    weld.C0 = c0
    weld.C1 = c1

    weld.Parent = a

end





local function scaleAccessory(handle)

    local mult =
        getgenv().AccessoryScale or 1


    local mesh =
        handle:FindFirstChildOfClass("SpecialMesh")


    if mesh then

        mesh.Scale =
            mesh.Scale * mult

    end



    if handle:IsA("MeshPart") then

        handle.Size =
            handle.Size * mult

    end

end





local function addAccessory(id,character)

    local ok,accessory =
        pcall(function()

            return game:GetObjects(
                "rbxassetid://"..id
            )[1]

        end)


    if not ok or not accessory then
        return
    end



    local handle =
        accessory:FindFirstChild("Handle")


    if not handle then
        return
    end



    handle.CanCollide = false



    local att =
        handle:FindFirstChildOfClass("Attachment")


    if att then

        local name = att.Name


        if name == "HatAttachment"
        or name == "HairAttachment"
        or name == "FaceFrontAttachment"
        or name == "FaceCenterAttachment" then

            scaleAccessory(handle)

        end

    end



    local attachment =
        handle:FindFirstChildOfClass("Attachment")



    if attachment then


        local bodyAttachment =
            findAttachment(
                character,
                attachment.Name
            )


        if bodyAttachment then


            weldParts(
                bodyAttachment.Parent,
                handle,
                bodyAttachment.CFrame,
                attachment.CFrame
            )


        end

    end



    accessory.Parent = character

end







local function getTemplate(id,class)

    local ok,obj =
        pcall(function()

            return game:GetObjects(
                "rbxassetid://"..id
            )[1]

        end)



    if ok and obj then

        if obj:IsA(class) then

            if class == "Shirt" then
                return obj.ShirtTemplate
            end


            if class == "Pants" then
                return obj.PantsTemplate
            end

        end

    end



    return "rbxassetid://"..id

end







local function applyClothes(character)


    if getgenv().Shirt ~= 0 then

        local old =
            character:FindFirstChildOfClass("Shirt")


        if old then
            old:Destroy()
        end



        local shirt =
            Instance.new("Shirt")


        shirt.ShirtTemplate =
            getTemplate(
                getgenv().Shirt,
                "Shirt"
            )


        shirt.Parent = character

    end





    if getgenv().Pants ~= 0 then


        local old =
            character:FindFirstChildOfClass("Pants")


        if old then
            old:Destroy()
        end



        local pants =
            Instance.new("Pants")


        pants.PantsTemplate =
            getTemplate(
                getgenv().Pants,
                "Pants"
            )


        pants.Parent = character

    end

end







local function makeBlocky(character)


    if not getgenv().Blocky then
        return
    end



    local humanoid =
        character:FindFirstChildOfClass("Humanoid")



    if humanoid then


        for _,name in pairs({

            "BodyDepthScale",
            "BodyHeightScale",
            "BodyWidthScale",
            "HeadScale"

        }) do


            local value =
                humanoid:FindFirstChild(name)


            if value then
                value.Value = 1
            end

        end

    end

end







local function applyAnimations(character)


    if not getgenv().CartoonAnimations then
        return
    end



    task.wait(1)



    local animate =
        character:FindFirstChild("Animate")


    if not animate then
        return
    end



    local ids = {

        idle="rbxassetid://742637544",
        walk="rbxassetid://742640026",
        run="rbxassetid://742638842",
        jump="rbxassetid://742637942",
        fall="rbxassetid://742637151"

    }



    for name,id in pairs(ids) do


        local folder =
            animate:FindFirstChild(name)


        if folder then


            for _,anim in pairs(folder:GetChildren()) do


                if anim:IsA("Animation") then

                    anim.AnimationId = id

                end


            end


        end


    end

end

local function anim2track(asset_id)

    if not tostring(asset_id):find("rbxassetid://") then
        asset_id = "rbxassetid://" .. tostring(asset_id)
    end


    local ok, objs =
        pcall(function()
            return game:GetObjects(asset_id)
        end)


    if not ok or not objs then
        warn("Failed to get animation asset:", asset_id)
        return asset_id
    end


    for _,obj in pairs(objs) do

        if obj:IsA("Animation") then

            return obj.AnimationId

        end

    end


    return asset_id

end



local currentTrack


local function toggleR15Animation()

    local character = player.Character
    if not character then return end

    local humanoid =
        character:FindFirstChildWhichIsA("Humanoid")

    if not humanoid then return end


    if currentTrack then

        currentTrack:Stop()
        currentTrack = nil

        return

    end


    local animId =
    anim2track(
        getgenv().CustomR15Animation
    )


    -- same idea as IY
    if anim2track then
        animId = anim2track(animId)
    end



    local animation =
        Instance.new("Animation")


    animation.AnimationId =
        animId



    currentTrack =
        humanoid:LoadAnimation(animation)


    currentTrack.Looped = true

    currentTrack:Play()

end



-- KEYBIND

UserInputService.InputBegan:Connect(function(input,gpe)

    if gpe then return end


    if input.KeyCode == Enum.KeyCode.Seven then

        toggleR15Animation()

    end

end)









local function loadCharacter(character)


    task.wait(getgenv().Time)



    if getgenv().ClearAccessories then

        clearAccessories(character)

    end



    for _,id in ipairs(getgenv().Accessories) do

        addAccessory(
            id,
            character
        )

    end



    applyClothes(character)

    makeBlocky(character)

    applyAnimations(character)

end





player.CharacterAdded:Connect(loadCharacter)



if player.Character then

    loadCharacter(player.Character)

end

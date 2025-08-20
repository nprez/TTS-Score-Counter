local totalScore = 0

function onload()
    self.createButton({
        label='Score: 0', click_function='none', function_owner=self,
        position={0,0.04,0}, rotation={0,180,0}, scale={0.5,0.5,0.5}, width=0, height=0, font_size=60, font_color="White"
    })
end

function tryObjectEnter(object)
    totalScore = totalScore + getScore(object)
    setScore(totalScore)
    return true
end

function onObjectLeaveContainer(container, obj)
    if container == self then
        totalScore = totalScore - getScore(obj)
        setScore(totalScore)
    end
end

function setScore(num)
    self.editButton({
        label='Score: '..num, click_function='none', function_owner=self,
        position={0,0.04,0}, rotation={0,180,0}, scale={0.5,0.5,0.5}, width=0, height=0, font_size=60, font_color="White"
    })
end

function getScore(obj)
    if obj == nil then
        return 0
    end
    
    if obj.type == "Card" or obj.type == "CardCustom" then
        local desc = obj.getDescription()
        if desc == nil or tonumber(desc) == nil then
            desc = "0"
        end
        return desc
    else
        local score = 0
        for index,card in ipairs(obj.getObjects()) do
            local desc = card.description
            if desc ~= nil and tonumber(desc) ~= nil then
                score = score + tonumber(desc)
            end
        end
        
        return score
    end
end
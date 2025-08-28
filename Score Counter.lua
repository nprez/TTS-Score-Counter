local totalScore = 0
local variableScoreObjects = 0

function onload()
    self.createButton({
        label='Score: 0', click_function='none', function_owner=self,
        position={0,0.04,0}, rotation={0,180,0}, scale={0.5,0.5,0.5}, width=0, height=0, font_size=60, font_color="White"
    })
end

function tryObjectEnter(object)
    totalScore = totalScore + getScore(object, true)
    if variableScoreObjects > 0 then
        setScore(totalScore.."*")
    else
        setScore(totalScore)
    end
    return true
end

function onObjectLeaveContainer(container, obj)
    if container == self then
        totalScore = totalScore - getScore(obj, false)
        if variableScoreObjects > 0 then
            setScore(totalScore.."*")
        else
            setScore(totalScore)
        end
    end
end

function setScore(num)
    self.editButton({
        label='Score: '..num, click_function='none', function_owner=self,
        position={0,0.04,0}, rotation={0,180,0}, scale={0.5,0.5,0.5}, width=0, height=0, font_size=60, font_color="White"
    })
end

function getScore(obj, entering)
    if obj == nil then
        return 0
    end
    
    if obj.type == "Deck" or obj.type == "DeckCustom" then
        local score = 0
        for index,card in ipairs(obj.getObjects()) do
            local desc = card.description
            if desc == "*" then
                if entering then
                    variableScoreObjects = variableScoreObjects + 1
                else
                    variableScoreObjects = variableScoreObjects - 1
                end
            end
            if desc ~= nil and tonumber(desc) ~= nil then
                score = score + tonumber(desc)
            end
        end
        
        return score
    else
        local desc = obj.getDescription()
        if desc == "*" then
            if entering then
                variableScoreObjects = variableScoreObjects + 1
            else
                variableScoreObjects = variableScoreObjects - 1
            end
        end
        if desc == nil or tonumber(desc) == nil then
            desc = "0"
        end
        return desc
    end
end
-- UTF-16 on purpose: only then does Rainmeter take the strings as UTF-8.
-- SKIN exists from Initialize on, and only in the environment of this script
function Initialize()
    local env = getfenv(1)
    setfenv(assert(loadfile(SKIN:GetVariable('@') .. 'grapes.lua')), env)()
    env.Initialize()
end

function Update() return 0 end

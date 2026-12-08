-- Standalone Lua test. Run from repository root:
-- lua tests/dual_controls.lua
local items, messages
remote = {
    define_items = function(x) items = x end,
    match_midi = function(pattern, event)
        local status = math.floor(event.status / 16)
        if (pattern == "9? xx yy" and status == 9) or
           (pattern == "8? xx yy" and status == 8) then
            return {x=event.note, y=event.velocity}
        end
        return nil
    end,
    handle_input = function(msg) messages[#messages+1] = msg end
}
dofile("Remote/Codecs/Lua Codecs/Loop Community/LooptimusDualExperimental.lua")
remote_init()
assert(#items == 256)
local seen = {}
for i=1,128 do
    assert(items[i].input == "value")
    assert(items[i].min == 0 and items[i].max == 127)
    assert(items[i+128].input == "button")
    assert(items[i+128].name == items[i].name.." [Standard]")
end
for i=1,#items do
    assert(not seen[items[i].name])
    seen[items[i].name] = true
end
local function check(status, note, velocity, pressed)
    messages = {}
    local event = {status=status,note=note,velocity=velocity,time_stamp=1234}
    assert(remote_process_midi(event))
    assert(#messages == 2)
    assert(messages[1].item == note+1)
    assert(messages[2].item == note+129)
    assert(messages[1].value == (pressed and 127 or 0))
    assert(messages[2].value == (pressed and 1 or 0))
    assert(messages[1].time_stamp == event.time_stamp)
    assert(messages[2].time_stamp == event.time_stamp)
end
for channel=0,15 do
    for note=0,127 do
        check(0x90+channel,note,64,true)
        check(0x90+channel,note,127,true)
        check(0x90+channel,note,0,false)
        check(0x80+channel,note,64,false)
    end
end
messages = {}
assert(not remote_process_midi({status=0xB0,note=1,velocity=127,time_stamp=1234}))
assert(#messages == 0)
print("PASS: 256 logical items, 8192 note events, non-note input ignored")

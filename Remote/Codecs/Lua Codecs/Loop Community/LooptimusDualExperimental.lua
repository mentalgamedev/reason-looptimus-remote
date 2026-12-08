-- Looptimus Dual Experimental v0.1.0
-- Both logical controls receive each physical MIDI note.
-- Keep original trigger item names and indices; append standard buttons.
local note_count = 128
local note_names = {
    "Bank 01 A - C-2 (000)",
    "Bank 01 B - C#-2 (001)",
    "Bank 01 C - D-2 (002)",
    "Bank 01 D - D#-2 (003)",
    "Bank 01 E - E-2 (004)",
    "Bank 01 F - F-2 (005)",
    "Bank 02 A - F#-2 (006)",
    "Bank 02 B - G-2 (007)",
    "Bank 02 C - G#-2 (008)",
    "Bank 02 D - A-2 (009)",
    "Bank 02 E - A#-2 (010)",
    "Bank 02 F - B-2 (011)",
    "Bank 03 A - C-1 (012)",
    "Bank 03 B - C#-1 (013)",
    "Bank 03 C - D-1 (014)",
    "Bank 03 D - D#-1 (015)",
    "Bank 03 E - E-1 (016)",
    "Bank 03 F - F-1 (017)",
    "Bank 04 A - F#-1 (018)",
    "Bank 04 B - G-1 (019)",
    "Bank 04 C - G#-1 (020)",
    "Bank 04 D - A-1 (021)",
    "Bank 04 E - A#-1 (022)",
    "Bank 04 F - B-1 (023)",
    "Bank 05 A - C0 (024)",
    "Bank 05 B - C#0 (025)",
    "Bank 05 C - D0 (026)",
    "Bank 05 D - D#0 (027)",
    "Bank 05 E - E0 (028)",
    "Bank 05 F - F0 (029)",
    "Bank 06 A - F#0 (030)",
    "Bank 06 B - G0 (031)",
    "Bank 06 C - G#0 (032)",
    "Bank 06 D - A0 (033)",
    "Bank 06 E - A#0 (034)",
    "Bank 06 F - B0 (035)",
    "Bank 07 A - C1 (036)",
    "Bank 07 B - C#1 (037)",
    "Bank 07 C - D1 (038)",
    "Bank 07 D - D#1 (039)",
    "Bank 07 E - E1 (040)",
    "Bank 07 F - F1 (041)",
    "Bank 08 A - F#1 (042)",
    "Bank 08 B - G1 (043)",
    "Bank 08 C - G#1 (044)",
    "Bank 08 D - A1 (045)",
    "Bank 08 E - A#1 (046)",
    "Bank 08 F - B1 (047)",
    "Bank 09 A - C2 (048)",
    "Bank 09 B - C#2 (049)",
    "Bank 09 C - D2 (050)",
    "Bank 09 D - D#2 (051)",
    "Bank 09 E - E2 (052)",
    "Bank 09 F - F2 (053)",
    "Bank 10 A - F#2 (054)",
    "Bank 10 B - G2 (055)",
    "Bank 10 C - G#2 (056)",
    "Bank 10 D - A2 (057)",
    "Bank 10 E - A#2 (058)",
    "Bank 10 F - B2 (059)",
    "Bank 11 A - C3 (060)",
    "Bank 11 B - C#3 (061)",
    "Bank 11 C - D3 (062)",
    "Bank 11 D - D#3 (063)",
    "Bank 11 E - E3 (064)",
    "Bank 11 F - F3 (065)",
    "Bank 12 A - F#3 (066)",
    "Bank 12 B - G3 (067)",
    "Bank 12 C - G#3 (068)",
    "Bank 12 D - A3 (069)",
    "Bank 12 E - A#3 (070)",
    "Bank 12 F - B3 (071)",
    "Bank 13 A - C4 (072)",
    "Bank 13 B - C#4 (073)",
    "Bank 13 C - D4 (074)",
    "Bank 13 D - D#4 (075)",
    "Bank 13 E - E4 (076)",
    "Bank 13 F - F4 (077)",
    "Bank 14 A - F#4 (078)",
    "Bank 14 B - G4 (079)",
    "Bank 14 C - G#4 (080)",
    "Bank 14 D - A4 (081)",
    "Bank 14 E - A#4 (082)",
    "Bank 14 F - B4 (083)",
    "Bank 15 A - C5 (084)",
    "Bank 15 B - C#5 (085)",
    "Bank 15 C - D5 (086)",
    "Bank 15 D - D#5 (087)",
    "Bank 15 E - E5 (088)",
    "Bank 15 F - F5 (089)",
    "Bank 16 A - F#5 (090)",
    "Bank 16 B - G5 (091)",
    "Bank 16 C - G#5 (092)",
    "Bank 16 D - A5 (093)",
    "Bank 16 E - A#5 (094)",
    "Bank 16 F - B5 (095)",
    "Bank 17 A - C6 (096)",
    "Bank 17 B - C#6 (097)",
    "Bank 17 C - D6 (098)",
    "Bank 17 D - D#6 (099)",
    "Bank 17 E - E6 (100)",
    "Bank 17 F - F6 (101)",
    "Bank 18 A - F#6 (102)",
    "Bank 18 B - G6 (103)",
    "Bank 18 C - G#6 (104)",
    "Bank 18 D - A6 (105)",
    "Bank 18 E - A#6 (106)",
    "Bank 18 F - B6 (107)",
    "Bank 19 A - C7 (108)",
    "Bank 19 B - C#7 (109)",
    "Bank 19 C - D7 (110)",
    "Bank 19 D - D#7 (111)",
    "Bank 19 E - E7 (112)",
    "Bank 19 F - F7 (113)",
    "Bank 20 A - F#7 (114)",
    "Bank 20 B - G7 (115)",
    "Bank 20 C - G#7 (116)",
    "Bank 20 D - A7 (117)",
    "Bank 20 E - A#7 (118)",
    "Bank 20 F - B7 (119)",
    "MIDI 120 - C8",
    "MIDI 121 - C#8",
    "MIDI 122 - D8",
    "MIDI 123 - D#8",
    "MIDI 124 - E8",
    "MIDI 125 - F8",
    "MIDI 126 - F#8",
    "STOP - G8 (127)",
}

function remote_init()
    local items = {}
    for i = 1, note_count do
        items[i] = {name=note_names[i], input="value", min=0, max=127}
        items[note_count+i] = {name=note_names[i].." [Standard]", input="button"}
    end
    remote.define_items(items)
end

local function handle_note(event, note, pressed)
    local index = note + 1
    remote.handle_input({
        time_stamp = event.time_stamp,
        item = index,
        value = pressed and 127 or 0
    })
    remote.handle_input({
        time_stamp = event.time_stamp,
        item = note_count + index,
        value = pressed and 1 or 0
    })
end

function remote_process_midi(event)
    local note_on = remote.match_midi("9? xx yy", event)
    if note_on ~= nil then
        handle_note(event, note_on.x, note_on.y ~= 0)
        return true
    end
    local note_off = remote.match_midi("8? xx yy", event)
    if note_off ~= nil then
        handle_note(event, note_off.x, false)
        return true
    end
    return false
end

function scr_tilemarks_set(argument0)
{
    // A setting that is chosen from a list. Until the settings page has been opened once, the launcher gives 0 for all of them: then it is the first in the list.
    var _value = string(variable_global_get("tilemarks_" + argument0));
    if (_value != "0" && _value != "" && _value != "undefined")
        return _value;
    switch (argument0)
    {
        case "look": return "Moving dashes";
        case "colour": return "Gold";
        case "mode": return "By hand + my drops";
        case "key_mark": return "X";
        case "key_hide": return "Z";
    }
    return "5";
}

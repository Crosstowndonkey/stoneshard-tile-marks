using ModShardLauncher;
using ModShardLauncher.Mods;
using UndertaleModLib;
using UndertaleModLib.Models;

namespace TileMarks;

/// <summary>Tile Marks for ModShardLauncher (MSL): the player marks floor tiles as a reminder, and tiles with items on them can light up by themselves.
/// Nothing here touches the rules of the game: no turns, no units, no items. Marks are kept inside the save, area by area.</summary>
public class TileMarks : Mod
{
    public override string Name => "Tile Marks";
    public override string Author => "Crosstowndonkey";
    public override string ShortDesc => "Mark floor tiles so you remember them.";
    public override string Description => "Mark floor tiles with a glow, a flag and more, and let dropped items light up their tile. Everything can be changed in the settings.";
    public override string Version => "0.1.0.0";
    public override string TargetVersion => "0.9.4.25";

    // Keys the game itself doesn't use (0.9.4.25, its default controls). Twelve: a longer list runs off the settings page.
    static readonly string[] Keys = { "X", "Z", "V", "N", "U", "Y", "Q", "E", "F", "H", "O", "P" };
    static string[] KeysFrom(string first) => new[] { first }.Concat(Keys.Where(k => k != first)).ToArray();

    static void Origin(string name, int x, int y)
    {
        UndertaleSprite picture = DataLoader.data.Sprites.ByName("s_tilemarks_" + name);
        picture.OriginX = x;
        picture.OriginY = y;
    }

    public override void PatchMod()
    {
        Origin("halo", 30, 30);
        Origin("beam", 8, 71);

        // One object keeps the marks and draws what lies on the floor; the other draws what stands above it, over the darkness.
        Msl.AddObject("o_tilemarks", "", "", isVisible: true, isPersistent: true, isAwake: true, collisionShapeFlags: CollisionShapeFlags.Circle);
        Msl.AddObject("o_tilemarks_air", "", "", isVisible: true, isPersistent: true, isAwake: true, collisionShapeFlags: CollisionShapeFlags.Circle);

        // In this order: MSL can only call a function that has been added already.
        foreach (string f in new[] { "key", "set", "pressed", "area", "list", "read", "toggle", "scan", "hint", "welcome", "step", "colour", "one", "draw", "dropped", "start" })
            Msl.AddFunction(ModFiles.GetCode($"scr_tilemarks_{f}.gml"), $"scr_tilemarks_{f}");

        Msl.AddNewEvent("o_tilemarks", ModFiles.GetCode("create.gml"), EventType.Create, 0);
        Msl.AddNewEvent("o_tilemarks", "scr_tilemarks_step();", EventType.Step, 0);
        Msl.AddNewEvent("o_tilemarks", "scr_tilemarks_draw(0);", EventType.Draw, 0);
        Msl.AddNewEvent("o_tilemarks_air", "depth = -11003;", EventType.Create, 0);
        Msl.AddNewEvent("o_tilemarks_air", "with (o_tilemarks)\n    scr_tilemarks_draw(1);", EventType.Draw, 0);

        Msl.LoadAssemblyAsString("gml_Object_o_mainMenuPressAnyKey_Create_0")
            .Apply(lines => lines.Append("call.i gml_Script_scr_tilemarks_start(argc=0)\npopz.v"))
            .Save();
        // The three places where something leaves the player's bag for the ground: remember that it was the player.
        foreach (string item in new[] { "o_inv_slot", "o_inv_consum", "o_inv_gold_parent" })
            Msl.LoadAssemblyAsString($"gml_Object_{item}_Other_25")
                .Apply(lines => lines.Append("call.i gml_Script_scr_tilemarks_dropped(argc=0)\npopz.v"))
                .Save();

        Msl.AddMenu("Tile Marks",
            new UIComponent("Look", "tilemarks_look", UIComponentType.ComboBox, new[] { "Moving dashes", "Exclamation mark", "Flag", "Light beam", "Glowing tile", "Rising sparks" }, false),
            new UIComponent("Colour", "tilemarks_colour", UIComponentType.ComboBox, new[] { "Gold", "Cyan", "Green", "Violet", "White" }, false),
            new UIComponent("Key: mark a tile", "tilemarks_key_mark", UIComponentType.ComboBox, KeysFrom("X"), false),
            new UIComponent("Key: hide marks", "tilemarks_key_hide", UIComponentType.ComboBox, KeysFrom("Z"), false),
            new UIComponent("Marks per area", "tilemarks_limit", UIComponentType.ComboBox, new[] { "5", "3", "10", "20", "No limit" }, false),
            new UIComponent("Marks are placed", "tilemarks_mode", UIComponentType.ComboBox, new[] { "By hand + my drops", "Only by hand", "By hand + all drops" }, false),
            new UIComponent("Also mark items that are always there", "tilemarks_always", UIComponentType.CheckBox, 0, false),
            new UIComponent("Show hints", "tilemarks_hints", UIComponentType.CheckBox, 1, false));
    }
}

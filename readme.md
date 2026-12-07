# Skyrim - Constellations Mod Pack Magical Effect Search Tool

This is just a simple tool I built in order to get a better idea of what type of enchantments exist in the modpack, since understandibly, there isn't anything as comprehensive as UESP for this.

# Getting the CSV

For this, there are already CSV files of the effects for the mod pack under the Codex file, but I have included the pascal script that can be run in order to get an updated list in the case that the user has other mods installed on top of this or there is an update.

As of the creation of this modpack, a new update is announced, so it may be useful for the user to know how to get these CSV files generated.

## Running the pascal script

You will have to run this from SSEEdit tool, which can be found by searching SSEEdit in your vortex mods, right clicking on it, and then clicking the Open in File Manager option.
Once there you will see a folder called Edit scripts, copy the pascal script into this folder.

## Once in SSEEdit:

- Load all enabled plugins
- Right click on any plugin, [00] Skyrim.esm for example
- Run apply script
- Under Script, select Export_Enchantment_Codex

Regardless of what plugin you select, it should export all MGEF (Magical Effects) and ENCH (Object Effect) records, extract Form IDs, names, descriptions, and other useful attributes into two CSV files:

- Codex_Enchantments.csv (ENCH)
- Codex_MagicEffects.csv (MGEF)

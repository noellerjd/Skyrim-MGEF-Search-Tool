# Skyrim - Mod Pack Magical Effect Search Tool

This is just a simple tool I built in order to get a better idea of what type of enchantments exist in the Constellations modpack, since understandibly, there isn't anything as comprehensive as UESP for Constellations.

NOTE: The site linked in the description is for demostration purposes, and may not work for your specific game.

# What does it do?

[Click here to access the demonstration](https://noellerjd.github.io/Constellations-MGEF-Search-Tool/)

This tool generates an html file that provides an easy to use GUI that allows the user to search through all the enchantments and magical effects in the user's skyrim modpack.

The tool is easy to use, but requires SSEEdit to collect the CSV files needed to show all of these effects/enchantments.

Python is also required to be installed in order to run this.

# Getting started

Download the repo and place it in a folder somewhere.

# Getting the CSV

For this, there are already CSV files of the effects for the mod pack under the Codex file, but I have included the pascal script that can be run in order to get an updated list in the case that the user has other mods installed on top of this or there is an update.

As of the creation of this modpack, a new update is announced, so it may be useful for the user to know how to get these CSV files generated.

## Running the pascal script

You will have to run this from SSEEdit tool, which can be found by searching SSEEdit in your vortex mods, right clicking on it, and then clicking the Open in File Manager option.
Once there you will see a folder called Edit Scripts, copy the pascal script located in the pas/ folder (My Search tool) into the Edit Scripts/ folder (SSEEdit folder).

## Once in SSEEdit:

- Load all enabled plugins
- Right click on any plugin, [00] Skyrim.esm for example
- Run apply script
- Under Script, select Export_Enchantment_Codex

Regardless of what plugin you select, it should export all MGEF (Magical Effects) and ENCH (Object Effect) records, extract Form IDs, names, descriptions, and other useful attributes into two CSV files:

- Codex_Enchantments.csv (ENCH)
- Codex_MagicEffects.csv (MGEF)

# Running the tool

Once the script has finished running, these two CSV files should be located in the same directory as the SSEEdit executable. You can then copy these two files into the Codex/ folder, replacing the existing CSV files.

## Generating the wiki

I've included a python script that takes the information from both of these CSV files and uses it to generate a local wiki page that the user can open in their browser. The idea here is that the user doesn't necessarily need to have an internet connection or run any sort of server in order to use the tool.

If you're using the same version of the modpack and haven't installed any additional mods, you shouldn't need to generate the wiki yourself, as I've already included the generated HTML file under the docs folder.

## Running the pyton script

You will need to have Python installed in order to generate the wiki yourself. That being said, there shouldn't be any additional python libraries that you need to install for this to work.

- Make sure both CSV files are located in the Codex/ folder
- Open a terminal in the root directory of this project
- Run the following command

`python generate_wiki.py`

The python script will look for the two CSV files under the Codex/ folder relative to where the python script itself is located. It will then take the information from these files, convert it into JSON (my goat), and insert it into the wiki_template.html file.

The resulting index.html file can be found under the docs folder and can be opened in whichever browser you prefer. (You can just double click it or right-click and open with whichever browser).

## Using a different directory (Optional)

In the case that you would like to keep your CSV files somewhere else, I've included the ability to specify where the python script should look for these files.
The main thought process behind this would be if you are updating these pretty frequently and want to for example set the source in the SSEEdit folder so you don't have to copy it over and over again for example

`python generate_wiki.py --source "C:\Vortex\Mods\SSEEdit 4.1.5f-164-4-1-5f-1714283656\SSEEdit 4.1.5f"`

Similarly, if you would like the generated HTML file to be saved somewhere else, you can specify this as well.

`python generate_wiki.py --output "D:\Skyrim\Wiki.html"`

This is entirely optional, the script will use the existing folder structure of my project by default.

# Using the Wiki

The main purpose of this tool is to make it easier for me to find enchantments and magical effects that exist within the modpack, especially those that have been added or altered by other mods and may not have fleshed out documentation elsewhere.

I am not a Skyrim modder, but it's possible that this could be useful to modders working on existing mod packs I suppose.

## Filtering the results

Since not every MGEF is necessarily inteded to be used as an enchantment, I've included a few different ways to filter these results:

- All magic effects
- Effects used in existing enchantments
- Potential passive effects
- Potential weapon effects

By default, the wiki will only show magical effects that are already being used in existing enchantments. That being said, there are quite a few interesting effects that aren't normally available to the play through enchanting, which was part of the reason I wanted to build this tool in the first place.

You can also filter these results by the source plugin, casting type, and delivery type of the effect.

## Using the console command builder

Once you've found the effects you're interested in, you can select it to get some additional info about it, including any existing enchantments that make use of the effect.

The console command builder is designed for those who would like to test some of these effects in game without having to manually put the command together each time

- Find the FormID of the quipment you want to enchant (You can do this with the help "item name" 0 or can drop a piece of armor and click on it in the console).
- Enter the info into the base equipment Form ID field
- Find the magical effect you would like to use
- Select Use selected as effect 1
- Repeat this process for effect 2 if you would like two enchantments

This will generate a console command similar structured like this:

`playerenchantobject <Equipment Form ID> <MGEF Form ID 1>`

Or if you chose two enchantments:

`playerenchantobject <Equipment Form ID> <MGEF Form ID 1> <MGEF Form ID 2>`

From here you can manually copy it, unless you have a mod that allows you to paste into the skyrim console like ConsolePlusPlus

You can also save it as a file that can be run by placing it in your Skyrim game folder and using:
`run bat <filename>`

By default this is titled codex_test.

# Notes worth mentioning

The Form IDs provided by default in this tool are dependent on the load order of the plugins. If you've installed additional mods on top of Constellations (in my case Constellations - Additional Player Skills), or if the load order has changed since an update, I would HIGHLY recommend generating your own CSV files and wiki to ensure that these IDs are correct and personalized to your own game.

Also, just because a magical effect exists doesn't necessarily mean that it will work properly as an enchantment sadly. Some of these effects are used for quests, spells, abilities, or other mechanics that weren't necessarily intended to be applied to a piece of equipment.

The magnitude and duration values shown for existing enchantments are also not likely to be what you get when using the console command as my understanding is that it scales based on your enchantment level. This means you could modify your enchantment level with something like `player.setav enchanting <enchantment_level>` to adjust how it scales and then set it back to where it was originally if you were trying to achieve a specific level.

I would highly recommend making a separate save before testing some of these effects for obvious reasons, especially if you're experimenting with effects that aren't already being used as enchantments.

# Updating the Wiki

In the case that there is an update to the modpack, or you've decided to install some additional mods, you don't need to make any changes to any scripts or anything. You will just have to redo the process you did to generate everything. It's likely that opening SSEEdit will be the largest time sink here.

- Run the pascal script through SSEEdit again
- Replace the two CSV files under the Codex/ folder
- Runt generate_wiki.py again

This should generate an updated wiki based on the plugins that are currently loaded in your game

If you want to make any changes to the appearance or funtionality of the wiki itself, these changes should be made to wiki_template.html, index.html is overwritten using the template each time the python script is ran.

# Final notes

This is just an unoffical tool that I put together for my own playthrough and testing in Constellations and I figured there's a chance it may be useful to other people for similar or different reasons.

That being said however, while this was built with Constellations in mind, there really isn't anything restricting it to this specific modpack. The information being provided through the wiki is ultimately dependent on the plugins that are loaded when the pascal script is being ran with SSEEdit. This means that my tool would work for essentially any modpack or vanilla playthrough.

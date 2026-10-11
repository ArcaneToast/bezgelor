#!/bin/bash
HERE="$(cd "$HERE" && pwd)"
mkdir -p "${DUNGEON_SCRATCH:-$HOME/.cache/bezgelor-dungeon-research}"
cd "${DUNGEON_SCRATCH:-$HOME/.cache/bezgelor-dungeon-research}"
E='Housing|Auroria|Raid Key|Grimvault|Deradune|Halon|Galeras - Tract|Dreadmoor|Coralus|Celestion|Wilderrun|Algoroc|Whitevale - T|Q\d{4}'
python3 "$HERE"/gen_spells.py hycrest-insurrection "Arsenax Severus=Arsenax|Severus" "Major Rhadman=Rhadman" "Lieutenant Feraakh=Feraakh" "Twitchy Groo=Groo" "Suppressionbot and All Aboard (T5 Mercy)=Suppressionbot|T5 Mercy" "Other adventure spells=."
python3 "$HERE"/gen_spells.py war-of-the-wilds "Lord Hoarfrost=Hoarfrost|Ice Wave|Frost Orb|Frost Ball|Devastation|Unearthing" "The Frozen Corrupter=Corrupter|Strain Overgrowth|Ravager|Call of Darkness|Dark Energy" "Glaciax=Glaciax|Maelstrom|Heavy Rain|Ground Slam" "Totems and troop promotions=Promote|Totem|Control Point|Skeech" "Champions=Stalker|Esper|Warrior|Engineer|Spellslinger|Medic|Healer|Champion" "Other adventure spells=."
python3 "$HERE"/gen_spells.py siege-of-tempest-refuge "Morale and fatigue=Morale|Fatigue|Second Wind|Exhaust" "Division bosses=Boss|Vizrek|Berog|Aria|Peale|Vermilius|Blazewood|Moko|Alderblade|Razios|Blackwatch|Decimus|Sparks|Vortec|Dax|Warbot|Face in the Crowd|Shadow Quake" "Troopers and upgrades=Soldier|Troop|Boost|Grunt|Promote|Upgrade|Rocket Launcher" "Other adventure spells=."
python3 "$HERE"/gen_spells.py crimelords-of-whitevale "Cap'n Barugh=Barugh|Redmoon Boss" "Captain Onghr=Onghr" "Tragg=Tragg" "Goonbot and Mister Fuzion=Goonbot|Fuzion" "Other adventure spells=."
python3 "$HERE"/gen_spells.py malgrave-trail "Gurk and Murk=Murk|Gurk|Bash Brother" "Elemental Horror=Horror|Elemental" "Blisterbone Dreglord=Dreglord|Blisterbone" "Caravan systems=Caravan|Fatigue|Camp|Resource|Kurg|Settler|Soldier|Scientist|Explorer|Path" "Other adventure spells=."
python3 "$HERE"/gen_spells.py bay-of-betrayal "Calidor Antevian=Calidor" "Varmintron and Gopherzoid (Setpiece 2)=Varmintron|Gopherzoid|Setpiece 2|Excavation|Canimid" "Technopathy and batteries=Technopathy|Charging|Power Cell|Battery|Pylon" "Rival acolytes=Levian Bay Adventure - |\(at\)" "Other adventure spells=."
for s in hycrest-insurrection war-of-the-wilds siege-of-tempest-refuge crimelords-of-whitevale malgrave-trail bay-of-betrayal; do REFONLY=1 python3 "$HERE"/gen_parts.py $s "$E"; done

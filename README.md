# Bastard Sword of the Stars

Current version: 5.0

- [Bastard Sword of the Stars](#bastard-sword-of-the-stars)
  - [Credits](#credits)
  - [Recent Fixes](#recent-fixes)
    - [5.0](#50)
      - [Trade and freighters](#trade-and-freighters)
      - [Suspended Animation colony ships](#suspended-animation-colony-ships)
      - [Maintenance and ship costs](#maintenance-and-ship-costs)
      - [Weapon balance](#weapon-balance)
      - [Drone health](#drone-health)
      - [Strafe Cloaking bridge](#strafe-cloaking-bridge)
      - [Combined deflector sections](#combined-deflector-sections)
      - [Gates for all races](#gates-for-all-races)
      - [Liir cloaking ships](#liir-cloaking-ships)
      - [System Killer, Puppet Master and Locusts](#system-killer-puppet-master-and-locusts)
      - [Computer players](#computer-players)
      - [Other fixes](#other-fixes)
    - [4.0.6](#406)
    - [4.0.5](#405)
  - [Major Rules Changes](#major-rules-changes)
    - [The technology tree](#the-technology-tree)
    - [Weapon changes](#weapon-changes)
    - [CnC](#cnc)
    - [Ships](#ships)
    - [Armor](#armor)
    - [Shields](#shields)
    - [Cloaking](#cloaking)
    - [General](#general)
    - [Orbital bombardment](#orbital-bombardment)
    - [Planetary Invasion](#planetary-invasion)
    - [Orbital Stations](#orbital-stations)
    - [World Growth \& Colonization](#world-growth--colonization)
    - [Artificial Intelligence](#artificial-intelligence)
    - [Drones](#drones)
    - [Flag Ships](#flag-ships)
    - [Trade](#trade)
    - [Racial Affinity](#racial-affinity)
  - [Configuration Options](#configuration-options)
  - [Letting the game use more memory](#letting-the-game-use-more-memory)
  - [External Links](#external-links)

## Credits

Much appreciation to all of the authors of various mods, contributors to BSOTS, of every variety along the way!

| Author         | Contributions                                                                                                       |
| -------------- | ------------------------------------------------------------------------------------------------------------------- |
| Mordachai      | The core design, coordination, and bulk of data file changes (aka Alpha Centauri).                                  |
| Warcat         | 3D modelling of tech tree, ship sections, and some turrets; plus ideas and help & feedback throughout this process! |
| Foraven (Rayp) | FRB Mod - Inspiration, balance, ideas, and AI generated ship-names.                                                 |
| R2dical        | Hi-res Planets, Skybox, and Nebula effects; plus his AI thread in forums on AI modding.                             |
| BlueInstinct   | Combined Mod - GUI face lift ideas & art (might integrate more later!)                                              |
| Okim           | ACM Mod - Some 3D turret models, artwork, and general ideas & proof of concept.                                     |
| Eleahen        | Custom maps I love to play on!                                                                                      |
| pRev           | Ultimate Starnames collection.                                                                                      |
| Valerian       | Non-flashing note indicators.                                                                                       |
| Drages         | Icon art & ideas.                                                                                                   |
| Zern           | Bug fixes and assistance with long-term maintenance.                                                                |

## Recent Fixes

### 5.0
Start a new game for this version. The tech tree has changed, so older saves may not work properly.

New: `Make 4GB Version.cmd` lets the game use up to 4 GB of memory, makes the new gate stations work, and makes auto resolve fairer. See [Letting the game use more memory](#letting-the-game-use-more-memory).

#### Trade and freighters
- Trade is back for Humans, Hivers, Liir and Tarkas as well as the Morrigi. FTL Economics unlocks freighters, trade routes and trade stations. The Zuul still cannot trade.
- Each trade route takes up to 5 freighters (was 1), and income is paid per freighter: 5,000 for a small freighter and 15,000 for a Mega or Q-Mega (all were 10,000).
- Only the Morrigi can build the big freighters, Mega and Q-Mega (formerly Q-Ship).
- New ship: the Q-Small, a small freighter with four more light turrets and one more medium gun. It is unlocked by its own new tech, Q-Small Construction.
- The Q-Mega is a cruiser again, as in the original game. The mod had it classed as a destroyer.

#### Suspended Animation colony ships
- New ship section: "Colonizer, Suspended Animation", for every race except the Zuul. It needs the Suspended Animation tech.
- It carries five times the colonists and costs 300 maintenance. Its build price is 40% higher.
- It replaces the Suspended Animation option on the normal Colonizer.
- The normal Colonizer now costs 900 maintenance (was 300). The Zuul still pay 300.

| Race    | Colonists: normal | Colonists: Suspended Animation | Build price: normal | Build price: Suspended Animation |
| ------- | ----------------- | ------------------- | ------------------- | ------------------- |
| Hiver   | 200               | 1,000               | 18,000              | 25,200              |
| Human   | 100               | 500                 | 20,000              | 28,000              |
| Liir    | 70                | 350                 | 25,000              | 35,000              |
| Morrigi | 150               | 750                 | 24,200              | 33,880              |
| Tarkas  | 60                | 300                 | 22,000              | 30,800              |

#### Maintenance and ship costs
- Section descriptions now show their maintenance cost.
- All stations cost 5,000 maintenance. Most were 10,000, and a few ranged from 0 to 100,000.
- Small freighters and Local Patrol ships cost 200 (was 300), and the Mega freighter costs 2,000 (was 3,000).
- Bridge maintenance now depends on the type of bridge instead of being the same for all. AI, standard and Battle bridges are cheaper on destroyers and cruisers; Strafe, Deep Scan, Barrage, Assault, Deflector, Reflector, Energy Absorber and Cloaking bridges cost more.
- AI bridges cost 2.5 times the standard bridge to build. That is much cheaper than before on destroyers and cruisers, and more expensive on dreadnoughts for most races.
- Fixed the maintenance of the Hiver Constructor II (now 2,500) and the Human "Battle, War" cruiser section (now 3,000).

#### Weapon balance
Damage and range:

| Weapon                                                 | Change           | Old   | New   |
| ------------------------------------------------------ | ---------------- | ----- | ----- |
| Point Defense Phaser                                   | Range            | 575   | 1,000 |
| Point Defense Phaser                                   | Damage           | 150   | 188   |
| Point Defense Pulsed Phaser                            | Range            | 1,000 | 1,200 |
| Point Defense Pulsed Phaser                            | Damage per shot  | 20    | 23    |
| Triple Plasma Cannon / polarized                       | Damage per hit   | 180 / 144 | 216 / 173 |
| Triple Fusion Cannon / polarized                       | Damage per hit   | 250 / 200 | 300 / 240 |
| Triple Antimatter Cannon / polarized                   | Damage per hit   | 350 / 280 | 420 / 336 |
| Dual Medium Autocannon (ranges were swapped)           | Range: ships / planets | 1,200 / 750 | 750 / 1,200 |

The triple cannon damage is at effective range, and applies to ships only. Damage to planets is unchanged.

Prices:

| Weapon                                                 | Old    | New    |
| ------------------------------------------------------ | ------ | ------ |
| Huge Stormers and Huge AP Stormers                     | 5,000  | 10,000 |
| Dual Fast Multi-Warhead Missile                        | 8,000  | 24,000 |
| Spinal Heavy Antimatter Cannon                         | 7,000  | 25,000 |
| Dual Heavy Phasers and Dual Heavy Pulsed Phasers       | 45,000 | 15,000 |
| Triple Plasma Cannon                                   | 5,400  | 1,800  |
| Polarized plasma cannons, dual and triple              | 5,400  | 1,800  |
| Polarized fusion cannons, dual and triple              | 27,000 | 9,000  |
| Polarized antimatter cannons, dual and triple          | 45,000 | 15,000 |

#### Drone health
- Combat Drones and Advanced Combat Drones are tougher. The Hiver Advanced drone already had 1,600 and is unchanged.
- Bomber and Minelayer drones are tougher for every race except the Humans, who stay at 960.

| Race    | Combat: old | Combat: new | Advanced: old | Advanced: new |
| ------- | ----------- | ----------- | ------------- | ------------- |
| Hiver   | 640         | 800         | 1,600         | 1,600         |
| Human   | 480         | 640         | 720           | 1,280         |
| Liir    | 320         | 560         | 640           | 1,120         |
| Morrigi | 416         | 600         | 832           | 1,200         |
| Tarkas  | 480         | 660         | 960           | 1,320         |
| Zuul    | 272         | 520         | 544           | 1,040         |

| Race    | Bomber and Minelayer: old | Bomber and Minelayer: new |
| ------- | ------------------------- | ------------------------- |
| Hiver   | 960                       | 1,200                     |
| Human   | 960                       | 960                       |
| Liir    | 480                       | 840                       |
| Morrigi | 624                       | 900                       |
| Tarkas  | 720                       | 990                       |
| Zuul    | 376                       | 780                       |

#### Strafe Cloaking bridge
- New cruiser bridge for every race: "Strafe, Cloaking". It has the same guns as that race's Strafe bridge, and it can cloak.
- It has its own new tech, Strafe Cloaking, which costs 20,000 research and needs both Cloaking Device and Strafe Engineering.
- The ship must decloak to fire until Improved Cloaking is researched.
- It costs 6,000 maintenance (Strafe is 3,500 and Cloaking is 5,000). Its build price is the Strafe and Cloaking bridges added together.

| Race    | Strafe | Cloaking | Strafe, Cloaking |
| ------- | ------ | -------- | ---------------- |
| Hiver   | 20,000 | 50,000   | 70,000           |
| Human   | 16,000 | 40,000   | 56,000           |
| Liir    | 15,000 | 30,000   | 45,000           |
| Morrigi | 20,000 | 33,000   | 53,000           |
| Tarkas  | 13,000 | 50,000   | 63,000           |
| Zuul    | 14,000 | 38,000   | 52,000           |

#### Combined deflector sections
Two new techs, each with its own icon, add sections for every race that combine a deflector with other systems. Each has the same guns as that race's existing Deflector section, and is slower in the same way.

- **Deflector Deep Scan** costs 28,000 research and needs Deflector Field and Quantum Interferometers. It allows:
  - A destroyer mission section, "Battle, Deflector, Deep Scan", with 500 maintenance.
  - A cruiser bridge, "Deflector, Deep Scan", with 5,500 maintenance.
- **Deflector Electronic Warfare** costs 75,000 research and needs Deflector Field and Advanced Electronic Warfare. It allows:
  - A dreadnought bridge, "Deflector, Electronic Warfare", with 27,500 maintenance.

The build price is the two existing sections added together:

| Race    | Destroyer | Cruiser | Dreadnought |
| ------- | --------- | ------- | ----------- |
| Hiver   | 22,000    | 57,000  | 550,000     |
| Human   | 23,000    | 49,000  | 390,000     |
| Liir    | 20,000    | 45,000  | 420,000     |
| Morrigi | 20,900    | 49,500  | 495,000     |
| Tarkas  | 20,333    | 40,333  | 485,000     |
| Zuul    | 17,000    | 44,000  | 530,000     |

#### Gates for all races
- New tech for every race except the Hiver: Gate Adaptation. It costs 150,000 research, needs Antimatter and Sensor Station, and has its own icon.
- It gives you Teleport Gate at once, and allows the Gate Station. It is a space station that uses your race's sensor station model, and works as a gate as soon as it is built: there is nothing to deploy. Construction ships build it, with the same construction work as a sensor station.
- It is meant for a few important systems, not every planet: it costs 750,000 to build and 50,000 maintenance (the Hiver gate ship costs 30,000 and 300). Like other stations, it costs more to maintain at a system you don't own.
- It is an upgraded sensor station: the same guns, and about a third more sensor range, both on the star map (20, was 15) and in combat. It counts as your sensor station, so a system can have one or the other, not both.
- **You need the 4 GB version of the game for these gates.** Make it with `Make 4GB Version.cmd` (see [Letting the game use more memory](#letting-the-game-use-more-memory)) before you build one. With it, each gate adds 100 to what your gates can carry at one time. Without it, the station does not turn into a gate when it is built. Keep using the 4 GB version for that saved game.
- A destroyer uses 1, a cruiser 6 and a dreadnought 12, so two gates (200) can carry 16 dreadnoughts. All your fleets travelling by gate share this total.
- These races can no longer build the earlier gate ship, the Gatekeeper. Any you already have keep working.
- The Hiver still start with gates, and theirs are unchanged: each adds 4, or 8 with Gate Amplifiers. Only the Hiver can get Gate Amplifiers, the cruiser gate and Farcasting.
- If a fleet is too big for your gates, it may not be able to travel straight between two systems that both have your gates. Split the fleet, or stop at a system without a gate on the way.
- In multiplayer, every player should use the 4 GB version made by the same version of the script. Games run with `sots_server.exe` are not covered: gate stations do not become gates there.

#### Liir cloaking ships
- The destroyer Cloaking section now has one medium and one small gun (was one medium).
- The cruiser Cloaking section now has one medium and four small guns (was four small).
- Existing designs need to be redesigned to use the new guns.

#### System Killer, Puppet Master and Locusts
- The Puppet Master and the Locusts appear from turn 200 (was 150).
- The System Killer appears from turn 200 (was 150), only on maps with at least 100 systems (was 50), and has 100,000 health (was 140,000).

#### Computer players
- Corrected the damage estimates the AI uses to choose weapons, so it should make better choices. These do not change what the weapons do:
  - Raised: Huge Stormers, Huge AP Stormers and Dual Small Missiles.
  - Lowered: triple plasma, fusion and antimatter cannons, the basic emitters, Dumbfire Racks and the Kinetic Kill Missile.
- The AI can now research the Advanced Emitter and more of the dual beam weapons.
- Morrigi bio-war ships are on the AI list for attacking planets.

#### Other fixes
- Morrigi heavy and bomber drones, and the minelayer drones of every race, now use weapon positions that exist on their models.
- Fixed the turning limits of four guns each on the Morrigi Escort and Electronic Warfare cruisers.
- The Implosion Mine, Corrosive Missile and small missile techs now point to the right entries.
- Fixed the hit effect of the Point Defense X-Ray Beamer and the engine sound of the System Killer.
- Fixed the odd size of the atmosphere texture for ideal Hiver planets.
- Fixed a missing quote in the Fast Missiles description that could hide the text after it.

### 4.0.6
- Improved icons for Photonic Torps I, II and III
- Changed all DN sections except "Dominator" to use Standard Large mounts instead of Projectors due to bug where other "huge" class weapons were not available
- Fixed planet range of bal_auto_heavy weapons

### 4.0.5
- Fixed Hiver Triple Barrel Huge Turret model (H/T @Zern)
- Dumbfire rockets and stormers should be able to fire normally again (H/T @Zern)
- Nerfed range, accuracy and damage of autocanons (H/T @Zern)
- Normalized police ships speed to 120 (H/T @Zern)

## Major Rules Changes

### The technology tree
- Is substantially reorganized to make it more interesting and add new technologies and options to the game.
- Pace of technology acquisition in the middle and late game is slowed compared to vanilla.
- Racial technologies are always researchable by that race (e.g. Tarkas always have access to Living Steel.)
- Fusion, and even more so Antimatter ages, are much more expensive tiers, forcing players and AIs to explore more options in the current age rather than trying to "rush antimatter."
- There are many finishing touches added to the tech tree to make it more self-explanatory and easy to learn.
- There is a full tech-tree map included with this mod in the root folder so you can see what techs are where, and what prerequisites they each require, and which techs are core, and which are random.

### Weapon changes
- Version 5.0 rebalanced several guns and prices. See [Weapon balance](#weapon-balance) for the old and new values.
- There are a wider variety of weapons: Missiles, lasers, phasers, energy cannons, disruptor bolts, emitters, etc.
- Weapons generally have longer ranges than in vanilla SOTS.  So battles begin further out and can take on a more epic feeling to them (hundreds of missiles swarming accross the empty expanse towards your fleet even before you've noticed your opponents ships).
- Most weapons have comparable firepower to vanilla.  However, there are exceptions.
- Most weapons technologies are NO LONGER core.  They're random.  Each race is guaranteed to get at least one major weapons technology line.  Everything else is random, or salvageable.
- Using smaller weapons in larger mounts offers NO additional barrels.
  - e.g. a pulsed laser cannon in a medium mount supplies exactly one small pulsed laser cannon.
- There are explicit techs to unlock turrets with multiple barrels for various weapons systems.
- This effectively DOUBLES the firepower of a given mount (you must redesign your ship to take advantage of this technology).

### CnC
- Is completely revamped.
- Each CnC tier is available for any sized ship.
- So you can control the same number of ships with basic CnC destroyer as basic CnC cruiser.

### Ships
- Are tougher.
- It takes longer to build them, and will tie up your worlds with construction duties longer.
- This will reduce your income, as well as force you to have to build up your fleets proactively, instead of reactively.
- With intelligent management and judicious use of retreat, you should be able to keep your ships alive much longer.
- Repair is available in fission age, and there is a destroyer version of the repair ship.
- Ship Yards (formerly Repair Stations) offer a +25% ship construction rate bonus.

### Armor
- Two levels of deflectives
  - Good against ballistics
- Two levels of reflectives
  - Good against pulsed lasers and beamers
- Fusion age opens up two levels of hull reinforcements
  - Makes your hulls stronger
  - Does not offer any special defenses against lasers or ballistics
  - Can be combined with armor

### Shields
- There are two lines of shields plus the hemispherical shields:
  - Two levels of "quick-recharging" shields, which offer fast shield cycles but a quarter of the protection of heavy shields.
  - Two levels of "heavy" shields, which offer slow regeneration cycles but four times the stopping power of the lighter version of shields.

### Cloaking
- Is available relatively early.  You have been warned!

### General
- You start with standard civilian / support ship construction, and can add "Combat Construction" and "Large Construction" and "Huge Construction".
- You don't have to get large or huge construction for improved or advanced CnC (due to new CnC rules).
- Huge construction require fusion technology to unlock, but does not require "Combat Construction" nor "Large Construction."
- Many of the specialized sections for standard, large, and huge combat ships are technologies that must be researched before they can be used.

### Orbital bombardment
Is majorly nerfed.
- You can still do it, but it's pretty ineffectual in the early game.
- Towards Antimatter it's more effective, but you'll risk destroying the worlds in the process.

### Planetary Invasion
- Plays a more core role in conquest due to the nerfed bombardment, essentially, invasion is more efficient in many cases.

### Orbital Stations
- Are somewhat cheaper, require less maintenance, and are available earlier in the game.
- Depending on the conditions of the games you set up, you should be able to build up your core worlds more extensively into fast-ship production centers or trade hubs.
- Each station requires 750 million Imperial plus 1k civilian population.
- You are still limited to 4 stations per world, maximum, subject to total population at each world.
- Deep-space constructors appear early in the industrial tree.
- There are destroyer construction ships you can design and build which are slower at building compared to their larger cruiser sized cousins, but are available much earlier in the game.

###  World Growth & Colonization
- Homeworlds are no longer unique - they just start at a full 200 infrastructure.
- All worlds can grow to 200 infrastructure if they are unmolested long enough.
- However, it takes 1 year (game turn) per point beyond 100.  So after an additional 100 years, any given world can grow to become a "Trantor" or "Earth".
- Zuul do not get this feature - they must expand rapidly or they will be dealing with enemies who are extremely well established (although conquering such worlds will aid them as any other).
- Population growth factors are slower than in vanilla.  This will also slow world-growth, and give a longer period of time in which they are vulnerable for most races (Zuul, and to a lesser extent, Hiver, will see little change due their natural high reproduction rates).
- DE colonizers are slightly better than in vanilla in order to reduce micro-management a bit.
- Suspended Animation unlocks a separate colonizer section that carries five times the colonists for a third of the maintenance.

### Artificial Intelligence
- Is wickedly more expensive.
- This increases the time you will be forced to spend researching it, and thus increases significantly your risks of getting an AI rebellion.
- They are organized in such a way that you can research whichever one becomes available to you directly, without having to be forced to always start with AI Research (which vanilla refers to as "AI") - hence if you unlock AI Fire Control first, then you can start there.
- There is no guarantee of any particular AI techs opening up.  All are random, but there are multiple avenues to each one.

### Drones
There are two additional types of drones:
- Torpedo Drones
- Mine Layer Drones

### Flag Ships
- You can build multiple flag ships once you've research Flag Command.
- They are horribly expensive, however, so you're not guaranteed to be able to afford even one.

### Trade
- Freighters, trade routes and trade stations are available to every race except the Zuul, who have no trade ships.
- Only the Morrigi can build the big freighters (Mega and Q-Mega).
- The Q-Small is a small freighter with four more light turrets and one more medium gun, for every race that has freighters. It has its own tech, Q-Small Construction.
- Each trade route takes up to 5 freighters, and each freighter earns its own income.
- Commerce raiding is still disabled.

### Racial Affinity
- Hiver: mines, drones, COL, missiles (esp. standard and small), ballistics (esp. bursters), armor, stealth, plasma torpedoes
- Humans: lasers, missiles, emitters, drones, photon torpedoes, heavy beams
- Liir: lasers, plasma cannons, emitters, quick shields, energy torpedoes
- Morrigi: drones, COL, beamers, heavy beams, plasma cannons, disruptor torpedoes, disruptor & deflector shields, cloaking
- Tarkas: ballistics, missiles (esp. corrosive & nanite), armor, heavy shields, gluonic torpedoes
- Zuul: beamers, combat beams, missiles (esp. corrosive & nanite), disruptor torpedoes, disruptor & deflector shields

## Configuration Options
I have included a couple of alternate game options (these are under TechTree folder):
1. MasterTechList.tech (also in MasterMasterTechList.tech)
  - This is the standard tech tree starting in the fission age.
2. MasterTechList (100% Chances).tech
  - This is the same tech tree, but every race can research all possible technologies (as if you rolled every possible tech you could).
  - Cost is normal, so you still start in the fission age as normal.
3. MasterTechList (All Tech).tech
  - This is really for debugging purposes: you start with every tech already researched.
4. MasterTechList (End Game).tech
  - Similar to all tech - it's as if you researched all tech available to you (but normal chances for any given tech).
5. MasterTechList (Fusion Age).tech
  - This gets you started as if you'd just researched Fusion power.
  - You start with any fission age technology that you rolled (normal chances).
  - This is a great "get the game rolling faster" option if you give everyone say 5 worlds to start with and maybe 2-5m cash.
6. In order to use an alternate tech file - you just need to backup your current one, and then copy the contents of the one you want into MasterTechList.tech
7. To restore to the standard BSOTS tech tree, either use your backup, or copy the contents of "MasterMasterTechList.tech" to "MasterTechList.tech"

> Warn: Do not change your tech file during a game!

Make sure you stick with the same one for the duration of a game.
If you really want to switch around, make sure you have the correct file installed as "MasterTechList.tech" when you load and play any specific game (same one you used to create the game with).
If you switch them up, your game will become very odd, and you may crash the game.

## Letting the game use more memory
The game can only use 2 GB of memory, and this mod's high-resolution planet textures add to what it needs. On 64-bit Windows you can raise the limit to 4 GB:

1. Copy `Make 4GB Version.cmd` into your Sword of the Stars folder, next to `Sword of the Stars.exe`.
2. Double-click it. It makes a new program called `Sword of the Stars 4GB.exe`.
3. Start that program to play. Steam's Play button still starts the original.

The copy also gives every race except the Hiver bigger gates, and makes their gate stations work. See [Gates for all races](#gates-for-all-races).

It also changes auto resolve, which ignored how long weapons take to reload and counted a dual or triple gun as a single one. That let missile fleets win battles they would lose when played. Now slow weapons such as missiles count for less, fast guns count for more, and every barrel counts. Battles you play yourself, point defense and attacks on planets are not changed. In multiplayer, every player should use the 4 GB version made by the same version of the script. `sots_server.exe` is not changed.

If you already made a copy with an older version of the script, close the game and run the new one. It replaces the old copy.

The script copies your own game program and changes only the memory setting, the gate rules and auto resolve in the copy. Your original is not changed. To undo it, delete the copy.

## External Links
You can still mod the special effects using Kerberos' Apollo editor:
[Apollo Fx Editor](url=https://www.mediafire.com/file/uotqxbabczk5dpz/Apollo.7z/file)

And you can still use the Mod Manager (place it in same folder with the game binary, and then execute it instead of the normal game launch):
[Mod Manager](url=https://www.mediafire.com/file/dl5vjexx29z3dmd/modmanager.zip/file)
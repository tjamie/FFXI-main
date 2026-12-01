-- Based on Elizabet's RDM lua: https://www.ffxiah.com/forum/topic/53934/a-rdm-gearswap/
--

include('organizer-lib') -- optional
res = require('resources')
texts = require('texts')
include('Modes.lua')

settings = require('settings.lua')
equipment = require('equipment.lua')

-- Define your modes: 
-- You can add or remove modes in the table below, they will get picked up in the cycle automatically. 
-- to define sets for idle if you add more modes, name them: sets.me.idle.mymode and add 'mymode' in the group.
-- Same idea for nuke modes. 
idleModes = M('refresh', 'dt', 'dtmeva')
meleeModes = M('normal', 'accuracy', 'hybrid', 'dt', 'dw', 'enspell', 'enspellacc')
nukeModes = M('normal', 'acc')

------------------------------------------------------------------------------------------------------
-- Important to read!
------------------------------------------------------------------------------------------------------
-- This will be used later down for weapon combos, here's mine for example, you can add your REMA+offhand of choice in there
-- Add you weapons in the Main list and/or sub list.
-- Don't put any weapons / sub in your IDLE and ENGAGED sets'
-- You can put specific weapons in the midcasts and precast sets for spells, but after a spell is 
-- cast and we revert to idle or engaged sets, we'll be checking the following for weapon selection. 
-- Defaults are the first in each list

mainWeapon = M('Crocea Mors', 'Excalibur', 'Naegling', 'Maxentius', 'Tauret', 'Mpu Gandring')
subWeapon = M('Daybreak', "Sakpata's Sword", 'Thibron', 'Genmei Shield', 'Ammurapi Shield', 'Pukulatmuj +1', 'Ternion Dagger +1')
-- temporary 1 dmg weapons below, toggle comments as needed
-- mainWeapon = M('Crocea Mors', 'Excalibur', 'Naegling', 'Maxentius', 'Tauret', 'Qutrub Knife')
-- subWeapon = M('Daybreak', "Sakpata's Sword", 'Thibron', 'Genmei Shield', 'Ammurapi Shield', 'Pukulatmuj +1', 'Ternion Dagger +1', 'Ceremonial Dagger')
------------------------------------------------------------------------------------------------------

----------------------------------------------------------
-- Auto CP Cape: Will put on CP cape automatically when
-- fighting Apex mobs and job is not mastered
----------------------------------------------------------
CP_CAPE = "Mecisto. Mantle" -- Put your CP cape here
----------------------------------------------------------

-- Setting this to true will stop the text spam, and instead display modes in a UI.
use_UI = true
hud_x_pos = settings.hud_x_pos
hud_y_pos = settings.hud_y_pos
hud_draggable = settings.hud_draggable
hud_font_size = settings.hud_font_size
hud_transparency = settings.hud_transparency
hud_font = settings.hud_font


-- Setup your Key Bindings here:
	windower.send_command('bind ^insert gs c nuke cycle')        -- ctrl insert to Cycles Nuke element
	windower.send_command('bind ^delete gs c nuke cycledown')    -- ctrl delete to Cycles Nuke element in reverse order   
	windower.send_command('bind ^f12 gs c toggle idlemode')       -- ctrl F12 to change Idle Mode    
	windower.send_command('bind ^f11 gs c toggle meleemode')      -- ctrl F11 to change Melee Mode  
	windower.send_command('bind !f9 gs c toggle melee') 		-- Alt-F9 Toggle Melee mode on / off, locking of weapons
	windower.send_command('bind !f8 gs c toggle mainweapon')	-- Alt-F8 Toggle Main Weapon
	windower.send_command('bind ^f8 gs c toggle subweapon')		-- CTRL-F8 Toggle sub Weapon.
	windower.send_command('bind !` input /ma Stun <t>') 		-- Alt-` Quick Stun Shortcut.
	windower.send_command('bind ^home gs c nuke enspellup')		-- ctrl Home Cycle Enspell Up
	windower.send_command('bind ^PAGEUP gs c nuke enspelldown')  -- ctrl PgUP Cycle Enspell Down
	windower.send_command('bind ^f10 gs c toggle mb')           -- F10 toggles Magic Burst Mode on / off.
	windower.send_command('bind !f10 gs c toggle nukemode')		-- Alt-F10 to change Nuking Mode
	windower.send_command('bind F10 gs c toggle matchsc')		-- CTRL-F10 to change Match SC Mode 
    windower.send_command('bind !PAGEUP gs c toggle immunobreakmode')   -- alt PgUp toggle immunobreak
    windower.send_command('bind !PAGEDOWN gs c toggle cureenmitymode')   -- alt PgDn toggle cure enmity
	windower.send_command('bind !end gs c hud lite')            -- Alt-End to toggle light hud version       
	windower.send_command('bind ^end gs c hud keybinds')        -- CTRL-End to toggle Keybinds  

--[[
    This gets passed in when the Keybinds is turned on.
    IF YOU CHANGED ANY OF THE KEYBINDS ABOVE, edit the ones below so it can be reflected in the hud using the "//gs c hud keybinds" command
]]
keybinds_on = {}
keybinds_on['key_bind_idle'] = '(CTRL-F12)'
keybinds_on['key_bind_melee'] = '(CTRL-F11)'
keybinds_on['key_bind_casting'] = '(ALT-F10)'
keybinds_on['key_bind_mainweapon'] = '(ALT-F8)'
keybinds_on['key_bind_subweapon'] = '(CTRL-F8)'
keybinds_on['key_bind_element_cycle'] = '(CTRL-INS + DEL)'
keybinds_on['key_bind_enspell_cycle'] = '(CTRL-HOME + PgUP)'
keybinds_on['key_bind_lock_weapon'] = '(ALT-F9)'
keybinds_on['key_bind_matchsc'] = '(F10)'
keybinds_on['key_bind_immunobreakmode'] = '(ALT-PgUp)'
keybinds_on['key_bind_cureenmitymode'] = '(ALT-PgDn)'

-- Remember to unbind your keybinds on job change.
function user_unload()
    send_command('unbind ^insert')
    send_command('unbind ^delete')	
    send_command('unbind f9')
    send_command('unbind !f9')
    send_command('unbind f8')
    send_command('unbind !f8')
    send_command('unbind ^f8')
    send_command('unbind f10')
    send_command('unbind f12')
    send_command('unbind !`')
    send_command('unbind ^home')
    send_command('unbind ^PAGEUP')
    send_command('unbind !PAGEUP')
    send_command('unbind !PAGEDOWN')
    send_command('unbind !f10')
    send_command('unbind ^f12')
    send_command('unbind ^f11')
    send_command('unbind `f10')
    send_command('unbind !end')  
    send_command('unbind ^end')  	
end

include('RDM_Lib.lua')

-- Optional. Swap to your sch macro sheet / book
set_macros(1,11) -- Sheet, Book
StartLockStyle=5
send_command('input /lockstyleset '..StartLockStyle)

refreshType = idleModes[1] -- leave this as is     

-- Setup your Gear Sets below:
function get_sets()
    
    -- JSE
    AF = {}         -- leave this empty
    RELIC = {}      -- leave this empty
    EMPY = {}       -- leave this empty


	-- Fill this with your own JSE. 
    --Atrophy
    AF.Head		=	"Atrophy Chapeau +3"
    AF.Body		=	"Atrophy Tabard +4"
    AF.Hands	=	"Atro. Gloves +4"
    AF.Legs		=	"Atrophy Tights +4"
    AF.Feet		=	"Atro. Boots +4"

    --Vitiation
    RELIC.Head		=	"Viti. Chapeau +4"
    RELIC.Body		=	"Viti. Tabard +3"
    RELIC.Hands 	=	"Viti. Gloves +3"
    RELIC.Legs		=	""
    RELIC.Feet		=	"Viti. Boots +4"

    --Lethargy
    EMPY.Head		=	"Leth. Chappel +3"
    EMPY.Body		=	"Lethargy Sayon +3"
    EMPY.Hands		=	"Leth. Ganth. +3"
    EMPY.Legs		=	"Leth. Fuseau +3"
    EMPY.Feet		=	"Leth. Houseaux +3"
    EMPY.Earring    =   "Leth. Earring +1"

    -- Capes:
    -- Sucellos's And such, add your own.
    RDMCape = {}
    RDMCape.TP		=	{ name="Sucellos's Cape", augments={'DEX+20','Mag. Acc+20 /Mag. Dmg.+20','DEX+10','"Dual Wield"+10','Phys. dmg. taken-10%'}}
    RDMCape.MACC	=	{ name="Sucellos's Cape", augments={'MND+20','Mag. Acc+20 /Mag. Dmg.+20','MND+10','Weapon skill damage +10%','Spell interruption rate down-10%',}}
    RDMCape.VIT     =   { name="Sucellos's Cape", augments={'VIT+20','Eva.+20 /Mag. Eva.+20','VIT+10','Enmity+10','Damage taken-5%',}}
    RDMCape.STR     =   { name="Sucellos's Cape", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%',}}
    RDMCape.DEX     =   { name="Sucellos's Cape", augments={'DEX+20','Mag. Acc+20 /Mag. Dmg.+20','DEX+10','"Dual Wield"+10',}}
    RDMCape.INT     =   { name="Sucellos's Cape", augments={'INT+20','Mag. Acc+20 /Mag. Dmg.+20','INT+10','"Mag.Atk.Bns."+10',}}
    RDMCape.MND     =   RDMCape.MACC
    RDMCape.Crit    =   { name="Sucellos's Cape", augments={'DEX+20','Accuracy+20 Attack+20','DEX+10','Crit.hit rate+10',}}

    -- etc
    Taeon = {}
    Taeon.Head = {}
    Taeon.Body = {}
    Taeon.Hands = {}
    Taeon.Legs = {}
    Taeon.Feet = {}
    Taeon.Head.Phalanx = { name="Taeon Chapeau", augments={'Phalanx +3',}}
    Taeon.Body.Phalanx = { name="Taeon Tabard", augments={'Phalanx +3',}}
    Taeon.Hands.Phalanx = { name="Taeon Gloves", augments={'Phalanx +3',}}
    Taeon.Legs.Phalanx = { name="Taeon Tights", augments={'Phalanx +3',}}
    Taeon.Feet.Phalanx = { name="Taeon Boots", augments={'Phalanx +3',}}
    Merlinic = {}
    Merlinic.Head = {}
    Merlinic.Head.Phalanx = { name="Merlinic Hood", augments={'AGI+9','Phalanx +5','Accuracy+9 Attack+9','Mag. Acc.+7 "Mag.Atk.Bns."+7',}}
    Merlinic.Body = {}
    Merlinic.Body.Phalanx = { name="Merlinic Jubbah", augments={'CHR+1','"Fast Cast"+1','Phalanx +4',}}
    Merlinic.Hands = {}
    Merlinic.Hands.Phalanx = { name="Merlinic Dastanas", augments={'"Mag.Atk.Bns."+4','Pet: DEX+1','Phalanx +4','Accuracy+5 Attack+5','Mag. Acc.+11 "Mag.Atk.Bns."+11',}}
    Merlinic.Legs = {}
    Merlinic.Legs.Phalanx = { name="Merlinic Shalwar", augments={'Chance of successful block +1','Sklchn.dmg.+3%','Phalanx +4','Accuracy+20 Attack+20','Mag. Acc.+15 "Mag.Atk.Bns."+15',}}
    Merlinic.Feet = {}
    Merlinic.Feet.Phalanx = { name="Merlinic Crackows", augments={'CHR+2','"Mag.Atk.Bns."+25','Phalanx +4','Accuracy+11 Attack+11','Mag. Acc.+4 "Mag.Atk.Bns."+4',}}
    Chironic = {}
    Chironic.Legs = {}
    Chironic.Legs.MACC = { name="Chironic Hose", augments={'Mag. Acc.+29','MND+14',}}

	-- SETS
     
    sets.me = {}        		-- leave this empty
    sets.buff = {} 			-- leave this empty
    sets.me.idle = {}			-- leave this empty
    sets.me.melee = {}          	-- leave this empty
    sets.weapons = {}			-- leave this empty
	
    -- Optional 
    --include('AugGear.lua') -- I list all my Augmented gears in a sidecar file since it's shared across many jobs. 

    -- Leave weapons out of the idles and melee sets. You can/should add weapons to the casting sets though
    -- Your idle set
    sets.me.idle.refresh = {
        ammo = "Staunch Tathlum +1",
        head = RELIC.Head,
        body = EMPY.Body,
        hands = "Malignance Gloves",
        legs = "Malignance Tights",
        feet = "Malignance Boots",
        neck = "Elite Royal Collar",
        waist = "Flume Belt +1",
        left_ear = "Alabaster Earring",
        right_ear = "Thureous Earring",
        left_ring = "Murky Ring",
        right_ring = "Defending Ring",
        back = RDMCape.TP,
    }

    -- Your idle DT set
    sets.me.idle.dtmeva = set_combine(sets.me.idle.refresh,{
        ammo = "Staunch Tathlum +1", --3
        head = "Nyame Helm", --7
        body = "Nyame Mail", --9
        hands = "Nyame Gauntlets", --7
        legs = "Nyame Flanchard", --8
        feet = "Nyame Sollerets", --7
        neck = "Elite Royal Collar", --5
        waist = "Flume Belt +1", --4
        left_ear = "Tuisto Earring",
        right_ear = "Odnowa Earring +1",
        left_ring = "Murky Ring", --10
        right_ring = "Gelatinous Ring +1",
        back = RDMCape.VIT, --5
    })

    sets.me.idle.dt = set_combine(sets.me.idle.dtmeva, {
        ammo = "Staunch Tathlum +1", --3
        head = "Nyame Helm", --7
        body = "Adamantite Armor", --20
        hands = "Nyame Gauntlets", --7
        legs = "Nyame Flanchard", --8
        feet = "Nyame Sollerets", --7
        neck = "Loricate Torque +1", --6
        waist = "Flume Belt +1", --4
        left_ear = "Tuisto Earring",
        right_ear = "Odnowa Earring +1",
        left_ring = "Murky Ring", --10
        right_ring = "Gelatinous Ring +1",
        back = RDMCape.VIT, --5
    })

    sets.me.idle.dynamis = set_combine(sets.me.idle.dt,{
        neck = "Dls. Torque +2",
    })

    -- sets.me.idle.mdt = set_combine(sets.me.idle.refresh,{

    -- })  
	-- Your MP Recovered Whilst Resting Set
    sets.me.resting = { 

    }
    
    -- sets.me.latent_refresh = {waist="Fucho-no-obi"}
    sets.me.latent_refresh = {}
    
	-- Combat Related Sets
	------------------------------------------------------------------------------------------------------
	-- Dual Wield sets
	------------------------------------------------------------------------------------------------------
    sets.me.melee.normaldw = {
        ammo = "Coiste Bodhar",
        head = "Malignance Chapeau",
        body = "Malignance Tabard",
        hands = "Malignance Gloves",
        legs = "Malignance Tights",
        feet = "Malignance Boots",
        neck = "Anu Torque",
        waist = "Windbuffet Belt +1",
        left_ear = "Suppanomimi",
        right_ear = "Sherida Earring",
        left_ring = "Petrov Ring",
        right_ring = "Lehko's Ring",
        back = RDMCape.TP,
    }
    sets.me.melee.hybriddw = set_combine(sets.me.melee.normaldw, {
        left_ring = "Murky Ring"
    })
    sets.me.melee.dtdw = set_combine(sets.me.idle.dt,{
        right_ring="Lehko's Ring",
    })
    sets.me.melee.dynamisdw = set_combine(sets.me.melee.normaldw,{
        neck="Dls. Torque +2",
    })
    sets.me.melee.accuracydw = set_combine(sets.me.melee.normaldw,{
        neck = "Null Loop",
        waist = "Null Belt"
    })
    sets.me.melee.enspelldw = set_combine(sets.me.melee.normaldw,{
        ammo = "Sroda Tathlum",
        head = "Umuthi Hat",
        body =EMPY.Body,
        hands = "Aya. Manopolas +2",
        neck = "Null Loop",
        waist = "Orpheus's Sash",
        back = "Ghostfyre Cape"
    })
    sets.me.melee.enspellaccdw = set_combine(sets.me.melee.normaldw,{
        ammo = "",
        range = "Ullr",
        head = "Umuthi Hat",
        body = EMPY.Body,
        hands = "Aya. Manopolas +2",
        waist = "Null Belt",
        neck = "Null Loop"
    })
    sets.me.melee.thdw = set_combine(sets.me.melee.normaldw, {
        ammo = "Per. Lucky Egg",
        waist = "Chaac Belt",
        feet = { name="Merlinic Crackows", augments={'"Snapshot"+4','Accuracy+4','"Treasure Hunter"+2','Accuracy+8 Attack+8',}}
    })
    sets.me.melee.dwdw = set_combine(sets.me.melee.normaldw, {
        -- Assumes 30% magic haste
        legs = "Carmine Cuisses +1", --6
        left_ring = "Murky Ring", --survivability because i don't want to make multiple DW sets
        left_ear = "Suppanomimi", --5
        waist = "Reiki Yotai", --7
        back = RDMCape.TP, --10
    })
    
	------------------------------------------------------------------------------------------------------
	-- Single Wield sets. -- combines from DW sets
	-- So canjust put what will be changing when off hand is a shield
 	------------------------------------------------------------------------------------------------------   
    sets.me.melee.normalsw = set_combine(sets.me.melee.normaldw,{   
        -- legs		=	RELIC.Legs,
    })
    sets.me.melee.accsw = set_combine(sets.me.melee.accuracydw,{

    })
    sets.me.melee.dtsw = set_combine(sets.me.melee.dtdw,{

    })
    sets.me.melee.mdtsw = set_combine(sets.me.melee.mdtdw,{

    })
    sets.me.melee.enspellsw = set_combine(sets.me.melee.enspelldw,{

    })
    sets.me.melee.enspellacc = set_combine(sets.me.melee.enspellaccdw,{
        
    })
	
	------------------------------------------------------------------------------------------------------
    -- Weapon Skills sets just add them by name.
	------------------------------------------------------------------------------------------------------
    -- Sword
    sets.me["Savage Blade"] = {
        ammo="Coiste Bodhar",
        head=RELIC.Head,
        body="Nyame Mail",
        hands=AF.Hands,
        legs="Nyame Flanchard",
        feet=EMPY.Feet,
        neck="Rep. Plat. Medal",
        waist="Sailfi Belt +1",
        left_ear="Moonshade Earring",
        right_ear="Sherida Earring",
        left_ring="Sroda Ring",
        right_ring="Epaminondas's Ring",
        back = RDMCape.STR,
	}
    sets.me["Circle Blade"] = set_combine(sets.me["Savage Blade"], {

    })
    sets.me["Requiescat"] = set_combine(sets.me["Savage Blade"], {

    })
    sets.me["Chant du Cygne"] = {
        head = "Blistering Sallet +1", -- crit +10
        body = "Malignance Tabard",
        hands = "Malignance Gloves",
        legs = "Aya. Cosciales +2",
        -- legs="Nyame Flanchard",
        feet = "Malignance Boots",
        neck = "Rep. Plat. Medal",
        waist = "Fotia Belt",
        left_ear = "Mache Earring",
        right_ear = "Sherida Earring",
        left_ring = "Begrudging Ring", -- crit +5
        right_ring = "Lehko's Ring", -- crit +10
        back = RDMCape.Crit, -- crit +10
    }    
    sets.me["Sanguine Blade"] = {
        ammo="Sroda Tathlum",
        head="Pixie Hairpin +1",
        body="Nyame Mail",
        hands="Jhakri Cuffs +2",
        legs=EMPY.Legs,
        feet=EMPY.Feet,
        neck="Sibyl Scarf",
        waist="Orpheus's Sash",
        left_ear="Malignance Earring",
        right_ear="Regal Earring",
        left_ring="Epaminondas's Ring",
        right_ring="Metamor. Ring +1",
        -- right_ring="Acumen Ring",
        back		=	RDMCape.MACC,
    }
    sets.me["Red Lotus Blade"] = {
        ammo="Sroda Tathlum",
        head=EMPY.Head,
        body="Nyame Mail",
        hands="Jhakri Cuffs +2",
        legs=EMPY.Legs,
        feet=EMPY.Feet,
        neck="Sibyl Scarf",
        waist="Orpheus's Sash",
        left_ear="Regal Earring",
        right_ear="Moonshade Earring",
        left_ring="Freke Ring",
        right_ring="Epaminondas's Ring",
        back		=	RDMCape.MACC,
    }
    sets.me["Burning Blade"] = sets.me["Red Lotus Blade"]
    sets.me["Seraph Blade"] = {
        ammo="Sroda Tathlum",
        head=EMPY.Head,
        body="Nyame Mail",
        hands="Jhakri Cuffs +2",
        legs=EMPY.Legs,
        feet=EMPY.Feet,
        neck="Baetyl Pendant",
        waist="Orpheus's Sash",
        left_ear="Regal Earring",
        right_ear="Moonshade Earring",
        left_ring="Epaminondas's Ring",
        right_ring="Weather. Ring",
        back=RDMCape.MACC,
    }
    sets.me["Shining Blade"] = sets.me["Seraph Blade"]
    sets.me["Flat Blade"] = set_combine(sets.me["Savage Blade"], {
        left_ear="Ishvara Earring"
    })
    sets.me["Death Blossom"] = set_combine(sets.me["Savage Blade"], {
        hands="Nyame Gauntlets",
        left_ear="Ishvara Earring"
    })
    sets.me["Knights of Round"] = set_combine(sets.me["Savage Blade"], {
        left_ear="Ishvara Earring"
    })
    
    -- Dagger
    sets.me["Evisceration"] = sets.me["Chant du Cygne"]
    sets.me["Ruthless Stroke"] = set_combine(sets.me["Savage Blade"], {
        left_ring = "Ilabrat Ring"
    })

    -- Club
    sets.me["Black Halo"] = set_combine(sets.me["Savage Blade"], {
        
    })
	
	
    ---------------
    -- Casting Sets
    ---------------
    sets.precast = {}   		-- Leave this empty  
    sets.midcast = {}    		-- Leave this empty  
    sets.aftercast = {}  		-- Leave this empty  
    sets.midcast.nuking = {}		-- leave this empty
    sets.midcast.MB	= {}		-- leave this empty   
    sets.midcast.enhancing = {} 	-- leave this empty   
    ----------
    -- Precast
    ----------
      
    -- Generic Casting Set that all others take off of. Here you should add all your fast cast RDM need 50 pre JP 42 at master
    sets.precast.casting = {
        -- main		=	"Crocea Mors",		--20
	    head		=	AF.Head,                --16
        hands       =   "Telchine Gloves",      --3
        left_ring	=	"Kishar Ring",          --4
        right_ring	=	"Weather. Ring",        --5
        left_ear    =   "Malignance Earring",   --4
        right_ear   =   EMPY.Earring,           --8 at +1
        waist       =   "Embla Sash",           --5
    }
    
    sets.precast["Dispelga"] = set_combine(sets.precast.casting,{
        main="Daybreak",
        sub="Ammurapi Shield",        
    })

    sets.precast["Stun"] = set_combine(sets.precast.casting,{

    })

    -- Enhancing Magic, eg. Siegal Sash, etc
    sets.precast.enhancing = set_combine(sets.precast.casting,{

    })
  
    -- Stoneskin casting time -, works off of enhancing -
    sets.precast.stoneskin = set_combine(sets.precast.enhancing,{

    })
      
    -- Curing Precast, Cure Spell Casting time -
    sets.precast.cure = set_combine(sets.precast.casting,{
	    -- back		=	"Pahtli Cape",
        legs        =   "Kayaus Tights +1",             --cure time -7
        feet        =   "Kaykaus Boots +1",             --cure time -7
        left_ear    =   "Mendi. Earring",               --cure time -5
    })
      
    ---------------------
    -- Ability Precasting
    ---------------------

    sets.precast["Chainspell"] = {body = RELIC.Body}
	 

	
	----------
    -- Midcast
    ----------
	
    -- Just go make it, inventory will thank you and making rules for each is meh.
    sets.midcast.Obi = {
    	-- waist="Hachirin-no-Obi",
    }
    sets.midcast.Orpheus = {
        --waist="Orpheus's Sash", -- Commented cause I dont have one yet
    }  
	-----------------------------------------------------------------------------------------------
	-- Helix sets automatically derives from casting sets. SO DONT PUT ANYTHING IN THEM other than:
	-- Pixie in DarkHelix
	-- Belt that isn't Obi.
	-----------------------------------------------------------------------------------------------
    -- Make sure you have a non weather obi in this set. Helix get bonus naturally no need Obi.	
    sets.midcast.DarkHelix = {
        head		=	"Pixie Hairpin +1",
        waist		=	"Refoccilation Stone",
        left_ring	=	"Archon Ring",
    }
    -- Make sure you have a non weather obi in this set. Helix get bonus naturally no need Obi.	
        sets.midcast.Helix = {
        waist		=	"Refoccilation Stone",
    }	

    -- Whatever you want to equip mid-cast as a catch all for all spells, and we'll overwrite later for individual spells
    sets.midcast.casting = {  
        -- main		=	"Bunzi's Rod",
        -- sub		    =	"Ammurapi Shield",
        -- ammo		=	"Pemphredo Tathlum",
        ammo        =   "Dosis Tathlum",
        neck		=	"Dls. Torque +2",
        waist		=	"Eschan Stone",
        left_ear	=	"Regal Earring",
        right_ear	=	"Malignance Earring",
        back		=	RDMCape.MACC,
        -- right_ring	=	"Freke Ring",
        -- right_ring  =   "Stikini Ring",
        -- left_ring   =   "Acumen Ring"
    }

    sets.midcast.nuking.normal = {
        main		=	"Bunzi's Rod",
        sub		    =	"Ammurapi Shield",
        ammo        =   "Ghastly Tathlum +1",
        head        =   EMPY.Head,
        body        =   EMPY.Body,
        hands       =   EMPY.Hands,
        legs        =   EMPY.Feet,
        feet        =   RELIC.Feet,
        neck		=	"Sibyl Scarf",
        -- waist		=	"Refoccilation Stone",
        waist       =   "Acuity Belt +1",
        left_ear	=	"Regal Earring",
        right_ear	=	"Malignance Earring",
        left_ring   =   "Freke Ring",
        right_ring	=	"Metamor. Ring +1",
        back		=	RDMCape.INT,
    }
    -- used with toggle, default: F10
    -- Pieces to swap from freen nuke to Magic Burst
    -- TODO Was working here -- 01/29/2026
    sets.midcast.MB.normal = set_combine(sets.midcast.nuking.normal, {
        -- ammo        =   "Sroda Tathlum",
        -- left_ring	=	"Mujin Band",    
        head		=	"Ea Hat",
        hands       =   "Bunzi's Gloves",
    })
	
    sets.midcast.nuking.acc = {
        main		=	"Maxentius",
        sub		    =	"Ammurapi Shield",
        -- ammo		=	"Pemphredo Tathlum",
        ammo        =   "Dosis Tathlum",
        head        =   EMPY.Head,
        body        =   EMPY.Body,
        hands       =   EMPY.Hands,
        legs        =   EMPY.Feet,
        feet        =   RELIC.Feet,
        neck		=	"Dls. Torque +2",
        -- waist		=	"Refoccilation Stone",
        waist       =   "Acuity Belt +1",
        left_ear	=	"Regal Earring",
        right_ear	=	"Malignance Earring",
        left_ring   =   "Freke Ring",
        right_ring	=	"Metamor. Ring +1",
        back		=	RDMCape.MACC,
        -- main		=	"Maxentius",
        -- sub		=	"Ammurapi Shield",
        -- left_ring	=	"Shiva Ring",    
        -- ammo		=	"Pemphredo Tathlum",
        -- waist		=	"Refoccilation Stone",
        -- left_ear	=	"Friomisi Earring",
        -- right_ear	=	"Enchntr. Earring +1",
        -- back		=	RDMCape.MACC,
        -- right_ring	=	"Freke Ring",
    }
    -- used with toggle, default: F10
    -- Pieces to swap from freen nuke to Magic Burst
    sets.midcast.MB.acc = set_combine(sets.midcast.nuking.acc, {
        -- left_ring	=	"Mujin Band",    
        -- neck		=	"Mizu. Kubikazari",
        -- right_ring	=	"Locus Ring",
    })
	
    -- Enfeebling

	sets.midcast.Enfeebling = {} -- leave Empty
	--Type A-pure macc no potency mod
    sets.midcast.Enfeebling.macc = {
        main = { name="Crocea Mors", augments={'Path: C',}},
        sub = "Ammurapi Shield",
        range = "Ullr",
        head = RELIC.Head,
        body = AF.Body, -- +15 from set bonus
        hands = EMPY.Hands,
        legs = AF.Legs, -- +15 from set bonus
        feet = AF.Feet, -- +66 at +4 for some reason, +15 from set bonus
        neck = { name="Dls. Torque +2", augments={'Path: A',}},
        waist = "Obstin. Sash",
        left_ear = "Regal Earring", -- +15 from set bonus
        right_ear = "Snotra Earring",
        left_ring = "Kishar Ring", -- maybe replaceable if we're ok with duration loss
        right_ring = "Metamor. Ring +1",
        back = "Null Shawl"
    }
	sets.midcast["Stun"] = set_combine(sets.midcast.Enfeebling.macc, {

	})
	--Type B-potency from: Mnd & "Enfeeb Potency" gear
    sets.midcast.Enfeebling.mndpot = {
        main = { name="Crocea Mors", augments={'Path: C',}},
        sub = "Ammurapi Shield",
        ammo = "Regal Gem",
        head = RELIC.Head,
        body = EMPY.Body,
        hands = EMPY.Hands,
        legs = EMPY.Legs,
        feet = RELIC.Feet,
        neck = { name="Dls. Torque +2", augments={'Path: A',}},
        waist = "Obstin. Sash",
        left_ear = "Malignance Earring", -- replace with alabaster when augmented
        right_ear = "Snotra Earring",
        -- left_ring="Kishar Ring",
        left_ring = "Metamor. Ring +1",
        right_ring = "Stikini Ring",
        back = RDMCape.MACC
    }
	-- Type C-potency from: Int & "Enfeeb Potency" gear
    sets.midcast.Enfeebling.intpot = {
        main = { name="Crocea Mors", augments={'Path: C',}},
        sub = "Ammurapi Shield",
        ammo = "Regal Gem",
        head = RELIC.Head,
        body = EMPY.Body,
        hands = EMPY.Hands,
        legs = EMPY.Legs,
        feet = RELIC.Feet,
        neck = { name="Dls. Torque +2", augments={'Path: A',}},
        waist = "Obstin. Sash",
        left_ear = "Malignance Earring", -- replace with alabaster when augmented
        right_ear = "Snotra Earring",
        -- left_ring="Kishar Ring",
        left_ring = "Metamor. Ring +1",
        right_ring = "Stikini Ring",
        back = RDMCape.INT
    }
	--Type D-potency from: Enfeeb Skill & "Enfeeb Potency" gear
    sets.midcast.Enfeebling.skillpot = {
        main={ name="Crocea Mors", augments={'Path: C',}},
        sub="Ammurapi Shield",
        range="Ullr",
        head=RELIC.Head,
        body=AF.Body,
        hands=EMPY.Hands,
        legs=EMPY.Legs,
        feet=RELIC.Feet,
        neck={ name="Dls. Torque +2", augments={'Path: A',}},
        waist="Obstin. Sash",
        left_ear="Malignance Earring",
        right_ear="Snotra Earring",
        left_ring="Kishar Ring",
        right_ring="Stikini Ring",
        back		=	RDMCape.MACC
    }
	-- Tpe E-potency from: Enfeeb skill, Mnd, & "Enfeeb Potency" gear
    sets.midcast.Enfeebling.skillmndpot = {
        main = { name="Crocea Mors", augments={'Path: C',}},
        sub = "Ammurapi Shield",
        ammo = "Regal Gem",
        head = RELIC.Head,
        body = EMPY.Body,
        hands = EMPY.Hands,
        legs = EMPY.Legs,
        feet = RELIC.Feet,
        neck = { name="Dls. Torque +2", augments={'Path: A',}},
        waist = "Obstin. Sash",
        left_ear = "Malignance Earring", -- replace with alabaster when augmented
        right_ear = "Snotra Earring",
        -- left_ring="Kishar Ring",
        left_ring = "Metamor. Ring +1",
        right_ring = "Stikini Ring",
        back = RDMCape.MACC
    }
	-- Type F-potency from "Enfeebling potency" gear only
    sets.midcast.Enfeebling.potency = {
        main={ name="Crocea Mors", augments={'Path: C',}},
        sub="Ammurapi Shield",
        -- range="Ullr",
        ammo="Regal Gem",
        head=RELIC.Head,
        -- body=AF.Body,
        body=EMPY.Body,
        hands=EMPY.Hands,
        legs=Chironic.Legs.MACC,
        feet=RELIC.Feet,
        neck={ name="Dls. Torque +2", augments={'Path: A',}},
        waist="Obstin. Sash",
        left_ear="Malignance Earring",
        right_ear="Snotra Earring",
        left_ring="Metamor. Ring +1",
        right_ring="Stikini Ring",
        back = RDMCape.MACC
    }

    -- Immunobreak toggle
    sets.midcast.immunobreak = {
        legs = Chironic.Legs.MACC
    }
	
    -- Enhancing yourself 
    sets.midcast.enhancing.duration = {
        main="Colada",
        sub="Ammurapi Shield",
        ammo="Staunch Tathlum +1",
        head={ name="Carmine Mask +1", augments={'Accuracy+20','Mag. Acc.+12','"Fast Cast"+4',}},
        body=RELIC.Body,
        hands=AF.Hands,
        legs="Telchine Braconi",
        feet=EMPY.Feet,
        neck="Dls. Torque +2",
        waist="Embla Sash",
        left_ear="Mimir Earring",
        right_ear=EMPY.Earring,
        left_ring="Stikini Ring",3,
        right_ring="Stikini Ring",
        back={ name="Ghostfyre Cape", augments={'Enfb.mag. skill +3','Enha.mag. skill +7','Mag. Acc.+4','Enh. Mag. eff. dur. +20',}},        
    }
    -- For Potency spells like Temper and Enspells
    sets.midcast.enhancing.potency = set_combine(sets.midcast.enhancing.duration, {
        main="Pukulatmuj +1",
        sub="Forfend +1",
        ammo="Staunch Tathlum +1",
        head={ name="Carmine Mask +1", augments={'Accuracy+20','Mag. Acc.+12','"Fast Cast"+4',}},
        body=RELIC.Body,
        hands=RELIC.Hands,
        legs=AF.Legs,
        feet=EMPY.Feet,
        neck="Dls. Torque +2",
        waist="Embla Sash",
        left_ear="Mimir Earring",
        right_ear=EMPY.Earring,
        left_ring="Stikini Ring",3,
        right_ring="Stikini Ring",
        back={ name="Ghostfyre Cape", augments={'Enfb.mag. skill +3','Enha.mag. skill +7','Mag. Acc.+4','Enh. Mag. eff. dur. +20',}},      
    })

    -- Gain etc
    sets.midcast.enhancing.gain = set_combine(sets.midcast.enhancing.potency, {
        hands = RELIC.Hands,
    })

    -- This is used when casting under Composure but enhancing someone else other than yourself. 
    sets.midcast.enhancing.composure = set_combine(sets.midcast.enhancing.duration, {
        head		=	EMPY.Head,
        body        =   EMPY.Body,
        hands       =   EMPY.Hands,
        legs		=	EMPY.Legs,
        feet        =   EMPY.Feet
    })  


    -- Phalanx
    sets.midcast.phalanx =  set_combine(sets.midcast.enhancing.duration, {
        main        =   "Sakpata's Sword", --5
        head		=	Merlinic.Head.Phalanx, --5
        body        =   Merlinic.Body.Phalanx, --4
        hands		=	Merlinic.Hands.Phalanx, --4
        legs        =   Merlinic.Legs.Phalanx, --4
        feet		=	Merlinic.Feet.Phalanx, --4
    })

    -- Stoneskin
    sets.midcast.stoneskin = set_combine(sets.midcast.enhancing.duration, {
	-- waist		=	"Siegel Sash",
    })
    sets.midcast.refresh = set_combine(sets.midcast.enhancing.duration, {
        body    =   AF.Body,
        legs    =   EMPY.Legs
    })
    sets.midcast.refresh_self = set_combine(sets.midcast.refresh,{
        waist = "Gishdubar Sash"
    })

    sets.midcast.aquaveil = set_combine(sets.midcast.refresh, {
	
	})
	
    sets.midcast["Drain"] = set_combine(sets.midcast.nuking, {
        -- main		=	"Rubicundity",
        head		=	"Pixie Hairpin +1",
        neck		=	"Erra Pendant",
    })
    sets.midcast["Aspir"] = sets.midcast["Drain"]
 	
    sets.midcast["Dispelga"] = set_combine(sets.midcast.Enfeebling.macc, {
        main="Daybreak",
        sub="Ammurapi Shield"
    })

    sets.midcast.cure = {} -- Leave This Empty
    -- Cure Potency
    sets.midcast.cure.normal = set_combine(sets.midcast.casting,{
        -- main		=	"Daybreak",
        ammo		=	"Staunch Tathlum +1",       --              SIRD-11
        head		=	"Vanya Hood",       --17    en-6
        body		=	"Chironic Doublet", --13
        hands		=	"Chironic Gloves",  --9
        legs		=	AF.Legs,            --12        skill+18
        feet		=	"Kaykaus Boots +1", --11
        neck		=	"Henic Torque",     --          skill+10
        waist		=	"Othila Sash",      --      en-2            SIRD-10
        left_ear	=	"Mendi. Earring",   --5
        right_ear	=	"Magnetic Earring", --                      SIRD-8
        left_ring	=	"Stikini Ring",     --          skill+5
        right_ring	=	"Lebeche Ring",     --3     en-5
        back		=	RDMCape.MND,        --                      SIRD-10
    })
    sets.midcast.cure.enmitydw = set_combine(sets.midcast.cure.normal, {
        -- This set exists only for enmity generation
        main        =   "Mafic Cudgel",     --      en+6  
        sub         =   "Daybreak",         --30
        ammo        =   "Staunch Tathlum +1",
        head        =   "Nyame Helm",       --              hp+91
        body        =   "Adamantite Armor", --              hp+182
        hands       =   "Nyame Gauntlets",  --              hp+91
        legs        =   AF.Legs,            --12            hp+84
        feet        =   AF.Feet,            --              hp+92
        neck        =   "Unmoving Collar +1",   --  en+10   hp+200
        waist       =   "Gishdubar Sash",
        -- left_ear    =   "Alabaster Earring",--              hp+100
        left_ear	=	"Mendi. Earring",   --5
        right_ear   =   "Tuisto Earring",   --              hp+150
        left_ring   =   "Petrov Ring",      --      en+4
        right_ring	=	"Gelatinous Ring +1",   --          hp+100
        back        =   RDMCape.VIT,        --      en+10
        -- back        =   "Solemnity Cape",   --7

    })
    sets.midcast.cure.enmitysw = set_combine(sets.midcast.cure.enmitydw, {
        -- This set exists only for enmity generation
        main        =   "Daybreak",         --30
        sub         =   "Genmei Shield"
    })
    sets.midcast.cure.sird = set_combine(sets.midcast.cure.normal, {
        main        =   "Daybreak",                     --sird0     c30     pdt0
        sub         =   "Genmei Shield",                --sird0     c0      dt10
        ammo        =   "Staunch Tathlum +1",           --sird11    c0      dt3
        head        =   RELIC.Head,                     --
        body        =   "Adamantite Armor",             --sird0     c0      dt20
        hands       =   equipment.Chironic.Hands.Sird,  --sird31    c0      dt0
        legs        =   "Kayaus Tights +1",             --sird12    c11     dt0
        feet        =   "Kaykaus Boots +1",             --sird12    c11     dt0
        neck        =   "Loricate Torque +1",           --sird5     c0      dt6
        waist       =   "Flume Belt +1",                --                  pdt4
        left_ear    =   "Mendi. Earring",               --sird0     c5      dt0
        right_ear   =   "Magnetic Earring",             --sird8     c0      dt0
        left_ring   =   "Murky Ring",                   --sird3     c0      dt10
        right_ring  =   "Gelatinous Ring +1",           --sird0     c0      dt7
        back        =   RDMCape.MND,                    --sird10    c0      dt0
    })
    sets.midcast.cure.weather = set_combine(sets.midcast.cure.normal,{

    })
    sets.me.lowhp = {
        -- kill max hp for cure enmity generation
        -- enmitydw hp is ~~2670
        main        =   "Mafic Cudgel",         --          hp+0
        sub         =   "Genmei Shield",        --pdt-10    hp+0
        ammo        =   "Staunch Tathlum +1",   --          hp+0
        -- head        =   EMPY.Head,              --dt-10     hp+66
        head        =   "Pixie Hairpin +1",     --          hp-35
        body        =   "Malignance Tabard",    --dt-9      hp+68
        hands       =   EMPY.Hands,             --dt-11     hp+55
        legs        =   "Malignance Tights",    --dt-7      hp+45
        feet        =   "Malignance Boots",     --dt-4
        neck        =   "Loricate Torque +1",   --dt-6
        left_ear    =   "Mimir Earring",        --          hp+0
        right_ear   =   "Lodurr Earring",       --          hp+0
        left_ring   =   "Mephitas's Ring",      --          hp-100
        right_ring  =   "Metamor. Ring +1",     --          hp-60
        back        =   RDMCape.VIT,            --dt-5
    }

    ------------
    -- Regen
    ------------	
	sets.midcast.regen = set_combine(sets.midcast.enhancing.duration, {
        main = "Bolelabunga",
        body = "Telchine Chas.",
        -- TODO augment Bunzi Sabots, max +10 potency
    })


    ------------
    -- Blue Magic (enmity)
    ------------
    -- Will ideally want some some degree of SIRD if possible
    sets.midcast.enmity = set_combine(sets.me.melee.dtsw, {
        main = "Mafic Cudgel", -- enmity +6
        -- ammo = "Staunch Tathlum +1", --SIRD 11
        ammo = "Paeapua", -- enmity +2
        head = "Rabid Visor", -- enmity +6
        body = "Emet Harness +1", --enmity +10,
        -- legs = "Carmine Cuisses +1", --SIRD 20
        legs = "Zoar Subligar +1", --enmity +6
        neck = "Unmoving Collar +1", --enmity +10
        waist = "Sulla Belt", --enmity +3
        right_ring = "Petrov Ring", --enmity +4
        left_ear = "Friomsi Earring", --enmity +2
        right_ear = "Magnetic Earring", --SIRD 8
        back = RDMCape.VIT, --enmity +10
        -- Hands: merlinic dastanas have +5 base
    })
    -- Total: +59
    sets.midcast["Diaga"] = sets.midcast.enmity
	
    ------------
    -- Aftercast
    ------------
      
    -- I don't use aftercast sets, as we handle what to equip later depending on conditions using a function.
	
end

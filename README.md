# R&C USA Healthcare mod

Ratchet & Clank mod for RaCMAN: Makes you pay for every Nanotech (HP) gained. The amount of bolts per Nanotech is configurable for each game.

## Pre-requisites

- A Homebrew Enabled (HEN) PS3
  - There are guides available online
  - Other CFW or Jailbreaks might work but are not tested
  - The RPCS3 Emulator should also work
- [RaCMAN](https://github.com/MichaelRelaxen/racman) installed
- A digital PAL PS3 version of the compatible R&C games

## Installing the mod

### Option 1: copying the files

1. Download the zip file(s) on the [Releases](https://github.com/Alados5/rac_bolt_modulator/releases) section
2. Open the `mods` folder in the RaCMAN folder
3. Unzip the downloaded zip file(s)
4. Place each mod folder inside the corresponding game's folder
   - R&C1 is `NPEA00385`
   - R&C2 is `NPEA00386`
   - R&C3 is `NPEA00387`
   - RDL is `NPEA00423`

### Option 2: in RaCMAN

1. Download the zip file(s) on the [Releases](https://github.com/Alados5/rac_bolt_modulator/releases) section
2. Open the desired game on PS3
3. Run RaCMAN
4. Connect RaCMAN to console or emulator
5. Open `Menu` -> `Patch loader...`
6. Click `Add ZIP...` and browse the downloaded zip
7. Repeat from step 2 for any other games

## Configuring mod options

1. Open the mod folder once installed in RaCMAN
2. Open the `config.lua` file in a text editor
3. Change the parameters to your liking
  - `hp_price`: The price you will have to pay for each Nanotech point you heal. Healing more than you can pay will remove the nanotech you cannot pay for. You will always be able to revive to 1 nanotech. Minimum price is 0.
  - `unloadRollback`: A boolean (`true`/`false`) to revert all mod effects when it is unloaded, giving back the bolts paid for health.
  
## Running the mod

1. Configure the mod to your liking
2. Open the desired game on PS3
3. Run RaCMAN
4. Connect RaCMAN to console or emulator
5. Open `Menu` -> `Patch loader...`
6. Start a game (mod will not start correctly in the main menu)
7. Select the checkbox of the mod on the list
8. Enjoy!

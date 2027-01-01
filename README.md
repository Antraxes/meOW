# meOW
Collaborative Project for HeatLabs

tilemap found at https://livingtheindie.itch.io/pixel-cyberpunk-interior. Tile size is 32x32px

character sprite found at https://penzilla.itch.io/protagonist-character Grid size for spritesheet is 24x24px.

<img width="1920" height="1440" alt="image" src="https://github.com/user-attachments/assets/de9012f0-479d-480c-a8a8-d79e0837bf58" />

kitty spritesheet found at https://caz-bee.itch.io/kitty grid size for spritesheet is 32x32px. 

<img width="256" height="256" alt="kitty" src="https://github.com/user-attachments/assets/ab65854a-80fc-4470-89a7-4c6c563e6ed0" />

health potion sprite found at https://lornent.itch.io/heart-shaped-potion-bottle/download/eyJleHBpcmVzIjoxNzk1NDU2MTM2LCJpZCI6OTQzNzc5fQ%3D%3D.Cf0NWoXlWrg6jXTn3ksx1BnmB2c%3D

<img width="380" height="380" alt="Health potion" src="https://github.com/user-attachments/assets/c0aca61a-3131-4064-bf62-bf46ccb0fb2f" />

main menu and game music found at https://chajamakesmusic.itch.io/cute-and-silly-rpg-music-pack

letter symbols found at https://frontierx.itch.io/3d-pixel-fonts

building assets found at https://styloo.itch.io/2d-village

water well asset found at https://gillianrtm.weebly.com/pixel-art.html

chair asset found at https://apple8orange.itch.io/cosy-office-chair

speech bubble asset found at https://pooklea.itch.io/emote-speech-bubble-32p

### CURRENT TODO LIST
- Make it so that items such as buildings, wells, etc are "registered" in some way to the tile they are currently on.

This is to make it so that structures such as these do not spawn on top of one another at game start

- Add functionality to player for all types of interaction such as gathering water from well, interacting with homes, making the heat kits etc

#### DELIVERY DRIVER

Currently implementing the first interaction which is gathering of water from the well by the Delivery Driver

- When interacting with well, have water bottles appear on an empty tile next to the well up to a maximum of 6. Use sprites when available for this.

Player can then interact with this tile to "pickup" water bottles and visibly carry them to the delivery van. Delivery van will only hold six bottles max.

- Delivery van can then be used to drive bottles to the pharmacy and placed in a box, where they will be used alongside other materials to create heat kits.
- When heatkits are completed they can be collected by DD to be given to houses asking for one
- Heat prepardness meter will increase with each successful heatkit delivery

#### SOCIAL WORKER
- Social worker will have a "base of operations" such as an office where they will use a phone
- Buildings around the map will have a question mark randomly spawn above them after the phone is used
- Social worker will go to these buildings to check on residents by interacting with the building
- The question mark will change into a heatkit icon 50% of the time, meaning a heatkit created by the pharmacist will need to be delivered by the delivery driver


#### PHARMACIST

- Will have three workstations and one dropoff point within the Pharmacy, which will take up a 3x6 tile area
- Creating one heatkit is a production chain using all three workstations.
- Station 1 will be to create medicine
- Station 2 will be to collect water bottle provided by the delivery driver
- Station 3 will be the assembly station which will combine medicine and water bottle to create a heatkit
- Heatkits must be placed in the dropoff point for the delivery driver to be able to collect them to deliver to homes requesting heatkits.

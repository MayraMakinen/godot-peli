# Esimerkkipelit (Godot 4)

Avaa moottori: `C:\koodit\godot\Godot_v4.6.2-stable_win64.exe` → Import → `project.godot` → F5.

## 2D tasohyppy

Kerää **8 kolikkoa** ja kosketa vihreää **maalilippua** oikealla ylhäällä.

| Näppäin | Toiminto |
|---------|----------|
| ← / → | liiku |
| Space | hyppää (toimii vielä hetken reunalta pudottuasi – *coyote time*) |
| R | aloita taso alusta |
| ESC | takaisin valikkoon |

Jos putoat alas, hahmo respawnaa alkuun automaattisesti.

## 3D esimerkkipeli

Tuhoa miekalla **6 hohtavaa kristallia** kentästä. Korkein kristalli vaatii kiipeämistä portaikkoa pitkin.

| Näppäin | Toiminto |
|---------|----------|
| W / A / S / D | liiku |
| hiiri | katso |
| Space | hyppää |
| Shift | sprintti (nopeampi) |
| Vasen hiiri | miekkaisku |
| R | aloita alusta |
| ESC | takaisin valikkoon |

Vinkkejä:

- 3 kristallia on maassa, 2 on matalilla korokkeilla (yhden hypyn päässä), 1 on portaikon huipulla
- Miekan iskualue on terän kärjessä – mene riittävän lähelle ennen klikkausta
- Yksi isku kerralla; spammaaminen ei nopeuta animaatiota

## Hakemistorakenne

```
godot-peli/
├── project.godot          – moottoriasetukset ja näppäinkartat
├── scenes/
│   ├── menu.tscn          – aloitusvalikko
│   ├── platformer_2d.tscn – 2D-taso (lavat, kolikot, maali, UI)
│   ├── coin.tscn          – yksi kolikko (instantioidaan 2D-tasoon 8x)
│   ├── goal.tscn          – maalilippu
│   ├── game_3d.tscn       – 3D-kenttä (lattia, korokkeet, portaat, UI)
│   ├── crystal.tscn       – kristalli (instantioidaan 3D-tasoon 6x)
│   └── sword.tscn         – pelaajan miekka + osumahitbox
└── scripts/
    ├── menu.gd            – valikkonäppäimet
    ├── platformer_2d.gd   – 2D-taso: kolikkolaskuri, voitto, R/ESC
    ├── player_2d.gd       – 2D-hahmo: liike, hyppy, coyote time, piirto
    ├── coin.gd            – pyörivä kolikko + signal "collected"
    ├── goal.gd            – heiluva lippu + signal "reached"
    ├── game_3d.gd         – 3D-taso: kristallilaskuri, voitto, R/ESC
    ├── player_3d.gd       – 3D-hahmo: liike, hyppy, sprintti, miekkaisku
    ├── crystal.gd         – kristalli: pyörintä + tuhoutumisanimaatio
    └── sword.gd           – miekan swing + Area3D-osumat
```

## Mistä peliä on helppo muokata

**2D-tasohyppy:**

- Hyppy korkeammaksi: `scripts/player_2d.gd` → `JUMP_VELOCITY` (negatiivinen = ylös)
- Liike nopeammaksi: sama tiedosto → `SPEED`
- Lisää lavoja tai kolikoita: avaa `scenes/platformer_2d.tscn` Godotissa, kopioi Platform/Coin
- Maalin sijainti: `platformer_2d.tscn` → Goal-noden `position`

**3D-peli:**

- Hyppy / nopeus: `scripts/player_3d.gd` → `JUMP_VELOCITY`, `WALK_SPEED`, `SPRINT_SPEED`
- Miekan ulottuvuus / iskun pituus: `scripts/sword.gd` → `SWING_DUR`, `PEAK_ROTATION_DELTA`
- Lisää kristalleja: avaa `scenes/game_3d.tscn`, kopioi Crystal-noodi ja siirrä uuteen paikkaan – tason skripti laskee ne automaattisesti

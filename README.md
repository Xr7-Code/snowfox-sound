# snowfox-sound

Klangprofile für das ganze System auf SnowFoxOS. Nutzt nur die eingebaute
PipeWire-Effektkette, keine zusätzlichen Audio-Programme.

## Installation

    sudo snowfox stash install snowfox-sound
    snowfox sound halle

## Befehle

| Befehl | Wirkung |
|---|---|
| `snowfox sound` | Profile anzeigen |
| `snowfox sound <profil>` | Profil einschalten |
| `snowfox sound off` | Originalklang |
| `snowfox sound toggle` | an/aus |
| `snowfox sound hall 130` | Nachhall stärker/schwächer (0–200) |
| `snowfox sound output [nr]` | Ausgabegerät wechseln |
| `snowfox sound menu` | Auswahl mit Rofi |
| `snowfox sound log` | Fehlersuche |

## Profile

`halle` (große Konzerthalle), `kathedrale`, `arena`, `club`, `kino`, `bass`,
`klar`, `warm`

## Wie es funktioniert

Ein virtuelles Ausgabegerät „SnowFox Sound“ wird Standard. Der Ton läuft durch
Equalizer und Faltungshall (die Raumantwort wird lokal berechnet) und geht dann
an Kopfhörer oder Lautsprecher. Das Profil bleibt nach einem Neustart aktiv.

## Hinweise

- Die Lautstärke ist etwas niedriger als ohne Profil (Reserve gegen Verzerren).
- Für Spiele und Videocalls ist `off` oder `klar` besser als Hall.
- Kleine Lautsprecher können tiefen Bass nicht wiedergeben.

# Sticker Wars – Projektplan

> **Arbeitsstand:** Schritt 1 (Design und Economy) ist aktiv.
>
> Diese Datei ist während der Planung die zentrale Designquelle. Am Godot-Code wird erst ab Schritt 2 gearbeitet.

## 1. Verbindliche Richtung

- **Plattform und Perspektive:** Desktop, First Person.
- **Spielmodus:** Singleplayer-Incremental-Game.
- **Langfristziel:** eine vollständig beklebbare Stadt.
- **Erster Meilenstein:** ein spielbarer Stadtteil als Vertical Slice.
- **Sticker:** keine Verbrauchsitems oder Munition; der Shop schaltet Sticker und Gadgets frei.
- **Flächen:** zunächst ebene, rechteckige Flächen mit stabiler ID und Abdeckungsraster. Gekrümmte Oberflächen kommen später.
- **Fortschritt:** Punkte aus Grundpunkten, neuer Abdeckung und Stadtteil-Meilensteinen.

Der geplante Kernloop lautet:

`Erkunden → Sticker platzieren → Punkte und Abdeckung sammeln → Upgrades kaufen → schneller und großflächiger arbeiten → neue Stadtteile freischalten`

## 2. Wichtige Designregel gegen Farmen

Die ursprünglich empfohlene Kombination aus Grundpunkten und Flächenbonus braucht eine Präzisierung: Wenn jeder Klick Grundpunkte gibt, kann ein Spieler durch wiederholtes Platzieren an derselben Stelle beliebig viele Punkte sammeln.

**Diskussionsvorschlag:** Ein Sticker gibt Grundpunkte nur, wenn er mindestens eine bisher unbedeckte Rasterzelle bedeckt. Reine Überklebung ohne neue Abdeckung gibt keine Punkte.

Diese Regel ist noch **nicht endgültig bestätigt** und gehört zu den Entscheidungen in Schritt 1.

## 3. Roadmap

| Schritt | Arbeitspaket | Ergebnis und Abnahmekriterium | Status |
|---|---|---|---|
| 1 | **Design und Economy** | Stadtteil, Raster, Startwerte, Shop, Meilensteine und Performance-Ziel festlegen. Fertig, wenn die Festlegungsspalten in Abschnitt 4 ausgefüllt sind. | **aktiv** |
| 2 | Sticker-Katalog und Auswahl | Die drei vorhandenen SVG-Sticker erhalten IDs, Texturen, Größen und Freischaltstatus. Auswahl über Zahlentasten und später eine Hotbar. Fertig, wenn jeder Sticker gezielt ausgewählt und platziert werden kann. | offen |
| 3 | Sticker-Flächen und Platzierungsvorschau | Beklebbare Flächen erhalten stabile IDs, lokale Koordinaten und Abmessungen. Eine Vorschau zeigt gültige und ungültige Platzierungen. Fertig, wenn die Vorschau korrekt liegt und ungültige Flächen abgelehnt werden. | offen |
| 4 | Abdeckung und Punkte | Trefferpositionen werden auf das Abdeckungsraster abgebildet. Nur neue Rasterzellen zählen als neue Abdeckung. Punkte und Fortschritt erscheinen im HUD. Fertig, wenn wiederholtes Überkleben keine doppelten Punkte oder Fortschritte erzeugt. | offen |
| 5 | Speichern und Laden | Ein versionierter Spielstand unter `user://` speichert Punkte, Freischaltungen, Sticker, Abdeckung und Stadtteilfortschritt. Fertig, wenn nach einem Neustart von Godot alles vollständig wiederhergestellt ist. | offen |
| 6 | Performance- und Rendering-Test | Steigende Stickerzahlen werden auf dem GL-Compatibility-Renderer gemessen. Mesh-Instanzen und Alternativen werden verglichen. Fertig, wenn das Performance-Ziel geprüft und die technische Lösung entschieden ist. | offen |
| 7 | Erster Stadtteil als Graybox | Straßen, Gebäude, Plätze und Props entstehen aus wiederverwendbaren Modulen, noch ohne finale Kunstinhalte. Fertig, wenn der Stadtteil erkundbar ist und der Kernloop bis zum ersten Meilenstein funktioniert. | offen |
| 8 | Shop und erste Gadgets | Shop-Oberfläche, Kaufablauf, zwei Gadgets und mindestens ein freischaltbarer Sticker. Fertig, wenn Käufe korrekt abgebucht werden, ihre Wirkung spürbar ist und der Spielstand sie erhält. | offen |
| 9 | Zweiter Stadtteil und Fortschritt | Freischaltungen, Stadtteilwechsel und Abschlussbildschirm werden ergänzt. Fertig, wenn der vollständige Loop in zwei Stadtteilen funktioniert. | offen |
| 10 | Übrige Stadtteile | Weitere Stadtteile entstehen aus dem validierten Baukasten. Bei Bedarf kommen Pooling, Streaming und LOD hinzu. Fertig, wenn die ganze Stadt bis zum Abschlussziel spielbar ist. | offen |
| 11 | Polish und Release Candidate | Tutorial, Audio, Einstellungen, Tastaturbelegung, Playtests, Balancing, Asset-Lizenzen und Desktop-Exporte. Fertig, wenn neue Spieler die Steuerung verstehen, Spielstände zuverlässig bleiben und der Export auf dem Zielsystem läuft. | offen |

## 4. Schritt 1 – Design und Economy

### Arbeitsauftrag

Fülle die Spalte **„Festlegung“** in den folgenden Tabellen aus. Die Spalte **„Diskussionsvorschlag“** enthält bewusst unverbindliche Startwerte. Du kannst einen Vorschlag übernehmen, ändern oder verwerfen. Erst wenn alle erforderlichen Felder eine Festlegung enthalten, ist Schritt 1 abgeschlossen.

### 4.1 Rahmen des Vertical Slice

| Feld | Diskussionsvorschlag | Festlegung |
|---|---|---|
| Stadtteil | Kleines Stadtzentrum | offen |
| Umfang | Ein Platz, zwei Straßen und etwa fünf bis acht Gebäude | offen |
| Flächentyp | Ebene, rechteckige Flächen mit stabiler ID | offen |
| Rastergröße | 25 cm × 25 cm pro Zelle | offen |
| Abdeckungs-Meilensteine | 25 %, 50 %, 75 % und 100 % | offen |
| Abschlussbedingung | Stadtteil ab 100 % erfasster Sticker-Fläche abgeschlossen; alternative Schwelle diskutieren | offen |
| Performance-Ziel | Zunächst am ersten Graybox-Level messen; konkretes Ziel spätestens in Schritt 6 festlegen | offen |

### 4.2 Economy – Startwerte

**Alle Zahlen in dieser Tabelle sind Diskussionsvorschläge für Version 0.1, keine finale Balance.**

| Feld | Diskussionsvorschlag | Festlegung |
|---|---|---|
| Startpunkte | 0 Punkte | offen |
| Grundpunkte | 10 Punkte pro Sticker, aber nur bei mindestens einer neuen Rasterzelle | offen |
| Bonus pro neuer Rasterzelle | 1 Punkt | offen |
| Reine Überklebung ohne neue Zelle | 0 Punkte | offen |
| Meilensteinboni | 100 / 250 / 500 / 1.000 Punkte bei 25 / 50 / 75 / 100 % | offen |
| Kostenloser Start-Sticker | `star.svg` | offen |
| Erster freischaltbarer Sticker | `heart.svg` für 150 Punkte | offen |
| Zweiter freischaltbarer Sticker | `bolt.svg` für 300 Punkte | offen |
| Erstes Gadget | +1 m Sticker-Reichweite für 200 Punkte | offen |
| Zweites Gadget | +25 % Platziergeschwindigkeit für 300 Punkte; technische Umsetzung in Schritt 8 klären | offen |

### 4.3 Offene Entscheidungen in sinnvoller Reihenfolge

1. Welcher Stadtteil und welcher Umfang sollen den Vertical Slice bilden?
2. Welche Rastergröße und Abschlussbedingung sind praktisch und motivierend?
3. Soll die Anti-Farm-Regel aus Abschnitt 2 gelten?
4. Welche Startpunkte, Boni, Sticker und Gadgets sollen in Version 0.1 gelten?
5. Welches Performance-Ziel soll in Schritt 6 überprüft werden?

**Abnahme für Schritt 1:** Die Tabellen in Abschnitt 4 enthalten keine offenen Pflichtfelder mehr, und die Anti-Farm-Regel ist ausdrücklich bestätigt oder durch eine andere Regel ersetzt.

## 5. Zusammenarbeit Schritt für Schritt

Pro Iteration gibt es genau eine kleine Aufgabe mit:

1. Ziel und Begründung.
2. Konkretem Vorgehen.
3. Einem manuellen Test.
4. Einem klaren „Fertig, wenn“-Kriterium.

Du setzt den Schritt selbst um. Ich helfe bei Fragen, prüfe das Ergebnis und schlage erst danach den nächsten Schritt vor.

## 6. Bewusst später

Diese Themen gehören nicht in die ersten Schritte:

- Multiplayer.
- Prozedurale Stadterzeugung.
- Gekrümmte Sticker-Oberflächen.
- Komplexe Sticker-Physik.
- Automatisierung oder Drohnen.
- Finale Kunstinhalte.

## 7. Ablage der Economy und spätere technische Quelle

- **Während Schritt 1:** Die Economy-Tabelle in Abschnitt 4.2 dieser Markdown-Datei ist die maßgebliche Designquelle.
- **Nicht geeignet:** `project.godot`, verstreute Konstanten in mehreren Skripten oder das Savegame.
- **Bei Beginn der Umsetzung:** Die bestätigten Werte werden in eine zentrale Godot-Datenressource übertragen. Der genaue Dateipfad wird im entsprechenden Code-Schritt festgelegt.
- **Savegame:** Es speichert später den aktuellen Spielstand wie Punkte und Freischaltungen, nicht die Balancing-Regeln.
- **Änderungen:** Designänderungen werden hier dokumentiert und die Godot-Ressource gezielt synchronisiert, damit Dokumentation und Laufzeitwerte nicht stillschweigend auseinanderlaufen.

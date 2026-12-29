# Nacharbeit zum Review von Thema C, Teil 2 (`baum-c2`), 29. Dezember 2026

Zum Review `reviews/2026-12-29-baum-c2-review.md` (6 K1, 11 K2, 9 K3). Alle 26 Punkte sind umgesetzt; keiner erwies sich als falsch.
Geprüft an den RIS-Texten vom 29. Dezember 2026 (die vom Review gespeicherten, dazu neu: §§ 562, 563 ZPO, §§ 902, 1109 ABGB, RS0020854).
`S`, `N`, `U` = `MRG/DiagrammSchimmel.lean`, `DiagrammNachfolge.lean`, `DiagrammUmbau.lean`.

## K1

| Nr | Geändert |
| --- | --- |
| K1-1 | `U`: Frage nennt Ausmalen und losen Teppich; Fliesen, Parkett, Wände ausgenommen; „ohne Schaden“. Kasten: ohne volles Gesetz kann der Vertrag strenger sein. |
| K1-2 | `ausnahmeText` (gemeinsam): Erholungs-Zweitwohnung ohne Dauergrenze, berufliche Zweitwohnung bis 6 Monate „laut Vertrag“, Hotelzimmer dazu. Schimmelbild ebenso. |
| K1-3 | `U`: neue Frage nach § 11 Abs 2 (Genossenschaft für Beschäftigte bestimmter Betriebe oder Berufe); „ja oder weiß nicht“ → Verbot gilt. Modell hatte die Ausnahme schon (`vermieterKannSichBerufen`). |
| K1-4 | `U`: erste Frage „Wohnen Sie selbst sicher weiter regelmäßig dort?“; alles andere → Warnung mit Ausnahmen (dringender Eigenbedarf, Zustimmung). Sätze `unterverm_kuendigung_wie_modell`, `unterverm_wohnt_unsicher`. |
| K1-5 | `N`: Kasten „Ausnahme“ nennt Haftung, 14 Tage und die Kündigung durch Erben und Vermieter (§ 1116a). |
| K1-6 | „gesagt oder geschrieben“, „am besten schriftlich mit Nachweis“, „muss rechtzeitig ankommen“; Bild, Seite, Fristenzeile (`site/beitraege/fristen/MRG.md`, Prüfsumme erneuert). Abtretung ebenso. |

## K2

| Nr | Geändert |
| --- | --- |
| K2-1 | `N`: erste Frage „selbst im Vertrag oder verstorbene Person nur Untermieter“; Modell `Eintritt.eintrittsfrage`. „Geht an die Erben“ jetzt mit „tritt niemand sonst ein“. |
| K2-2 | Kasten wie § 46 Abs 2: Ehe-/Partnerperson und Lebensgefährte ausgezogen; Kinder ausgezogen oder volljährig geworden. |
| K2-3 | `N`: Frage nach § 20 Abs 1 Z 1 lit c WGG beim Eintritt und bei der Abtretung; Modell `Eintritt.paragraf12bis14Gilt`; Satz `litC_wie_modell`; Seite nennt alle Vertragsarten. |
| K2-4 | `N`: Genossenschaft führt zu „eigene Grenze, prüfen lassen“ ohne Betrag (`miete_gbv_wie_modell`, mit `WGG.Wiedervermietung.deckelNach46Abs2`). Siehe offene Zweifel. |
| K2-5 | „sozialpädagogisch betreutes Wohnen“, erst ab 2002; auch auf den Seiten Kündigung und Befristung. |
| K2-6 | `S`: Auflösung erklären, nicht nur ausziehen; kleine, leicht behebbare Mängel zuerst mit Frist (RS0020854, Wortlaut gelesen). Seite ebenso. |
| K2-7 | `S`: Kasten nennt Post vom Gericht, 4 Wochen bei Kündigung (§ 562 ZPO, gelesen), Termine, Zahlung bis Verhandlungsschluss. Seite mit dem Vorbehalt „kein grobes Verschulden, nicht in jeder Wohnung“. |
| K2-8 | „auch wenn im Mietvertrag ein Verzicht steht“. |
| K2-9 | Seite: Rückbau nur ohne Zustimmung oder, außerhalb des § 9 Abs 2, wenn der Vermieter es zur Bedingung machen kann (§ 9 Abs 3 gelesen; § 1109 ABGB verlangt allgemein die Rückgabe wie übernommen). 14 Tage nach § 10 Abs 4 auf der Seite; die Fristenseite hat die Zeile schon (`site/fristen.md`, „Ersatz für wesentliche Verbesserungen“). |
| K2-10 | Seite: Als Mieter Kündigungsgefahr; der Kurzzeit-Baum gilt nur für Eigentümer. |
| K2-11 | „Kinder oder Enkel“; „gemeinsamer Haushalt“; Hochzeit nur Ehe-/Partnerperson, Geburt nur Kinder. |

## K3

| Nr | Geändert |
| --- | --- |
| K3-1 | Maßstab ist der eigene Anteil samt Möbeln und Leistungen, „weiß nicht“ → Warnung; § 26 Abs 2, 3 und die Zustimmung (8 Ob 32/23y) auf der Seite und im Kasten. |
| K3-2 | Antenne nur ohne möglichen Anschluss; Solaranlage Reihen-/Einzelhaus, Stecker-Solar nur Balkon/Terrasse, „passende“ Beschattung; Übersendung statt Aushang; „bis dahin nicht bauen“. |
| K3-3 | Rückwirkung bis 3 Jahre (RS0048293), schriftliches Verlangen, 3 Jahre für die Unwirksamkeit; Kasten und Seite. |
| K3-4 | „am 1. März 1994“. |
| K3-5 | „warten und instand halten“; „Größeres: melden und beraten“. |
| K3-6 | „danach unter Vorbehalt (Bild 2)“. |
| K3-7 | „in gerader Linie verwandt“; Haftung für alle Schulden, jede Person für alles; 14 Tage auch bei später Kenntnis. |
| K3-8 | Alle elf Bilder der drei Bäume unter 800 pt. Das Eintrittsbild ist geteilt (neu `nachfolge-geltung`). Kündigung, Befristung und Miethöhe haben wie schon vorher teils über 800 pt. |
| K3-9 | Kopf `MRG/Erhaltung.lean` nach dem Vorschlag (Punkt 7e). |

## Durchsicht der übrigen Kästen (Auftrag, Punkt 7)

Ergänzt: „Sie treten nicht ein“ (ohne Haushalt, ohne Wohnbedürfnis, Personenkreis) rät vorsorglich zum Ablehnen binnen 14 Tagen; die Abtretungskästen ohne Recht warnen davor,
die Wohnung vorher weiterzugeben (Kündigungsgefahr).

## Prüfungen

* Bau (`lake build`) der zwölf betroffenen Module samt Verwendern: erfolgreich. Kein Modul unter `Pruefungen/` hängt an einem geänderten Modul; `check_snapshots.sh` lief daher nicht.
* `dot_export.sh --pruefen`: OK. Bilder als PNG angesehen.
* `alle.sh MRG`: 68 Prüfungen, keine mit Fehler; `stellen.py`: 0 Fehler, 218 Warnungen.
* `zitate.py`: OK. `module_erzeugen.py --pruefen`: OK.
* `vorpruefung.py --gegen origin/main`: 5 Hinweise, alle in `MRG/HauptUntermiete.lean` und `MRG/Kuendigung.lean` an Stellen, die diese Nacharbeit nicht berührt.
* Mutation (`-j 1`):
  * `Eintritt` (`paragraf12bis14Gilt`, `eintrittsfrage`): 4 Mutanten, 2 getötet, 2 überlebt (nur die Argumente eines `und` vertauscht, gleichwertig).
  * `DiagrammNachfolge` (`geltungKern`, `mieteBaum`, `abtretenBaum`): 28 gültig, 23 getötet, 5 überlebt; zwei davon waren Testlücken (ergänzt in
    `nachfolge_jedes_blatt`, danach `geltungKern` und `abtretenBaum` 17 von 17 getötet). Die übrigen drei (`mieteBaum`) vertauschen nur Quellenlinks.
  * `DiagrammUmbau` (`untervermietBaum`): 15 gültig, 9 getötet, 6 überlebt (nur vertauschte Quellenlinks).
* Nicht gelaufen: Gate, Vollbau, npm-Bau. `origin/main` ist inzwischen um PR #1546 weiter und nicht erneut eingemischt.

## Offene Zweifel

* Welche Grenze bei Genossenschaften nach § 46 Abs 2 gilt: § 20 Abs 1 Z 1 lit b WGG verweist auf §§ 13 Abs 4 und 6, 39 Abs 18 Z 2 WGG; RS0133811 sagt nur, dass im Bereich
  des § 13 Abs 6 die Deckelung nicht gilt. Das Bild nennt keinen Betrag.
* „Bekanntgeben“ binnen 14 Tagen heißt nach eigener Auslegung: rechtzeitiger Zugang (keine Entscheidung gefunden).
* Höhe der Mietminderung und Verjährung der Rückforderung: nicht geklärt.

## Kontrolle vor dem PR

* Alle Bilder, Seitentexte und Modelländerungen gegen das Review gelesen. Drei Korrekturen in `MRG/DiagrammNachfolge.lean`:
  * Kasten „Sie treten nicht ein“: „Im Zweifel binnen 14 Tagen ablehnen“ hätte auch Leute, die bleiben wollen, zum Ablehnen gebracht. Jetzt: „Wollen Sie nicht bleiben: trotzdem binnen 14 Tagen ablehnen.“
  * Bild 2b fragt Lebensgefährten nicht mehr, ob sie Kind oder Enkel sind (`ablehnFrage` statt `rest`); die Vergleichssätze mit dem Modell gelten unverändert.
  * „bei Gericht“ statt „beim Gericht oder Schlichtungsstelle“.
* `origin/main` (51c371da8, PR #1546) ohne Konflikt eingemischt.
* Danach neu gelaufen: Bau der geänderten Module, ihrer direkten Verwender und aller Bild-Module (ohne `Fragen.lean` und `Aenderungen.lean`), 68 von 68 Prüfungen, `dot_export.sh --pruefen`, `module_erzeugen.py --pruefen`, `vorpruefung.py` (dieselben 5 Hinweise). Keine neue Mutation.

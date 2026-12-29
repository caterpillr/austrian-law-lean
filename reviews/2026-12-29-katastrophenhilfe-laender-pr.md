# Review: Katastrophenhilfe der Länder (Burgenland, Vorarlberg, Tirol), 29. 12. 2026

Grundlage: RIS-Normtexte im Zwischenspeicher, für Bgld. und Vbg. auch die Gesamtfassung vom 29. 12. 2026. Erst eigene Antworten, dann Modell.
Kein `lake`-Lauf, keine Judikatur- oder RIS-Abfrage. Klassen: 1 falsches Rechtsergebnis, 2 irreführend oder Bedingung fehlt, 3 klein, 4 Wortlaut.

## Fristen und Grenztage (eigene Rechnung, stimmt mit dem Modell überein)

- Bgld., Kenntnis 9. 2. 2027: 9. 5. ist ein Sonntag, 10. 5. offen. Tirol, Einsatzende 1. 3. 2027: 26. 4. (Montag).
- Vbg., Erlass 1. 3. 2027: 1. 3. 2029 (Donnerstag). 10 h 40 min: Höchstbetrag 0. 12 h bei 2 000 Euro: 20 Euro.

## Klasse 1

1. `Fragen/Katastrophenhilfe.lean`, `frage_bgld_mutwillig_strafe`: „Ein gutgläubiger Fehlalarm genügt nicht.“ § 35 Abs 1 Z 8 Bgld. erfasst neben dem mutwilligen
   Veranlassen auch, wer „einen Umstand herbeiführt, der den Einsatz … zur Folge hat“. Ob „mutwillig“ dafür gilt, sagt der Satzbau nicht sicher; ein fahrlässiger
   Fehlalarm in gutem Glauben kann darunter fallen (VStG § 5). Kein Satz trägt das „Nein“. Vorschlag: den Satz streichen oder als offene Lesart nennen.

## Klasse 2

2. `BgldKHG/Entschaedigung`, `Anspruch.abgegolten` / `Anspruch.besteht`: Das Feld heißt laut Docstring „Der Schaden … ist … abgegolten“ (ganz). Dann schuldet das Land
   nach § 29 Abs 2 („nur insoweit“) nichts, das Modell sagt aber `offen` und rechtfertigt das mit einem „Rest“. Ganz, teilweise und gar nicht trennen.
3. `TirKKMG/Verguetung`, Befund „Der Verdienstentgang ist nur für die aufgezählten Personen“ und `anspruch_verdienstentgang` (gilt auch bei `anord = true`): Nach
   § 26 Abs 6 Satz 3 umfasst die Vergütung für eine Beschlagnahme auch den Verdienstentgang durch den Entzug der Benützung, für jeden Betroffenen. Befund auf Abs 1 lit a
   und Abs 3 lit a beschränken und Abs 6 Satz 3 nennen.
4. `VbgKHG/Strafen`, Befund „Die Obergrenze verdoppelt sich nur bei lit a und b“: 2 000 auf 14 000 Euro ist das Siebenfache.
5. `BgldKHG/Strafen`, `stichtag`: § 36 Abs 6 setzt Z 2a (LGBl. 29/2016) mit dem Monatsersten nach der Kundmachung in Kraft; das Dokument `LBG40017940` nennt den 1. 5. 2016.
   Das Modell sagt bis 31. 12. 2016 `offen`, und das Beispiel nennt erst den 1. 1. 2017 `ja`. Stichtag 30. 4. 2016.
6. `VbgKHG/Strafen`, `Tat.uebertretung`: Für `.andere` (lit c bis i) kommt immer `ja`; dass das Verhalten vorliegt, ist keine Eingabe (anders als in Tirol). Ebenso fehlt bei lit a/b
   das Herbeiführen oder Behindern selbst. Ein Feld `verhaltenLiegtVor` ergänzen.

## Klasse 3

7. `VbgKHG/Strafen`, `stichtag` 31. 12. 2015: `LVB40003764` gilt ab 16. 9. 2015; `offen` ist bis Jahresende unnötig.
8. `VbgKHG/Entschaedigung`: § 29 Abs 1 (§ 25 gilt für die Katastrophenhilfe des Landes, mit Regel, wann Gemeinde und wann Land zahlt) ist nicht gelesen und fehlt. „Nicht modelliert“
   nennt die Zahlerfrage, als stünde sie nirgends.
9. `BgldKHG/Entschaedigung`: § 24 Abs 2 (Entfernen hinderlicher Fahrzeuge „ohne Ersatzanspruch zu dulden“) fehlt auch unter „Nicht modelliert“; für das Auto in Frage 1 ist das die Gegenausnahme.
10. `bvbWegOffen`: Anmeldung 10. 1. 2027, sechs Monate enden am Samstag, 10. 7.; am 11. 7. kommt fest `ja`, ohne die Gegenlesart (Verschiebung auf den 12. 7.) zu nennen. Der Befund
    „Erst nach sechs Monaten … eröffnet“ passt zudem nicht zu `offen` davor.
11. `kostenhaftung` (Vbg.) und `kostenersatz` (Tir.) geben nur die Eingabe zurück (Identität); bei Vbg. fehlen Veranlassen bzw. Herbeiführen und Einsatzfolge als eigene Eingaben.
12. Befunde und Modultabelle stützen sich auf Sätze, die nur die Definition entfalten (`anspruch_entgangener_gewinn_nie`, `vu_gerichtlich_strafbar_nein`, `hoechstbetrag_cent`), ohne das zu sagen;
    die Tir.-Modultabelle nennt mit `Anspruch.besteht` eine Definition. Kein Modul hat eine Judikaturabfrage oder einen Rechtsprechungssatz (AGENTS.md verlangt beides).
13. `frage_bgld_fahrzeug_entschaedigung` verschweigt die Anmeldung binnen drei Monaten „bei sonstigem Verlust“ (§ 29 Abs 3).

## Klasse 4

14. `VbgKHG/Strafen`, Befund 1: „genügt weder Fahrlässigkeit noch ein bloßer Umstand“; grobe Fahrlässigkeit genügt, und lit a erfasst gerade das Herbeiführen eines Umstands.
15. `frage_vbg_zwoelf_stunden`: „Ja,“ auf eine Wie-hoch-Frage; die Antwort nennt nicht, dass nur der durch die längere Dauer entstandene Verdienstausfall zählt. Der Kopf führt Zulagen als nicht
    modelliert, `gehaltCent` ist laut Docstring „mit Zulagen“.
16. Tir. und Vbg.: kein Beispiel mit Fristende auf einem freien Tag. `Posten.schaden`: § 29 Abs 1 sagt „insoweit“, das Modell schließt ganz aus (nicht als Vereinfachung genannt).

## Abdeckung

| Gesetz | modelliert | als „nicht modelliert“ geführt | nicht erwähnt |
|---|---|---|---|
| Bgld. KHG | § 29 Abs 1 bis 3, § 35 (§ 25 Abs 1, 2 nur zitiert) | § 25 Abs 3, 4, §§ 26 bis 28, § 29 Abs 4, § 30 | u. a. § 24, §§ 31 bis 34 |
| Vbg. KHG | § 25 Abs 1, 4, §§ 35, 36 | § 25 Abs 2, 3, § 30a, § 36 lit c bis i im Einzelnen | u. a. §§ 9a, 27 Abs 4, 29 |
| Tir. KKMG | § 26 Abs 1, 3, 4 Satz 2, § 28 | § 26 Abs 2, 5, 6, §§ 25, 32 (ab 2027 neu) | übrige, u. a. § 27 |

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 | Satz „gutgläubiger Fehlalarm genügt nicht“ gestrichen; die zweite Variante der Z 8 genannt, Verschulden als nicht geprüft; 7.300 Euro in den Satz aufgenommen. |
| 2 | `abgegolten` ist jetzt `Abgeltung` (keine, teilweise, ganz); ganz ergibt `nein`. |
| 3 | Befund auf lit a eingeschränkt, Abs 6 Satz 3 (Beschlagnahme) genannt. |
| 4 | „Siebenfache“ statt „verdoppelt“. |
| 5 | Stichtag Burgenland 30. 4. 2016 (§ 35 laut RIS seit 1. 5. 2016). |
| 6 | Neue Eingabe `verhaltenLiegtVor`. |
| 7 | Stichtag Vorarlberg 15. 9. 2015 (§ 36 laut RIS seit 16. 9. 2015). |
| 8, 9 | § 29 Vbg und § 24 Abs 2 Bgld unter „Nicht modelliert“. |
| 10 | `bvbWegOffen` hält bei freiem letzten Tag bis zum nächsten Werktag `offen`. |
| 11 | `kostenhaftung` und `kostenersatz` entfernt, unter „Nicht modelliert“. |
| 12 | Entfaltungssätze als „Ausgewiesen“ gekennzeichnet, Modultabelle nennt Sätze. Rechtsprechung: nicht abgefragt, bleibt offen und steht so im Kopf. |
| 13 | Dreimonatsfrist mit Verlust und Subsidiarität in der Frage genannt. |
| 14, 15 | Wortlaut berichtigt; Frage zum Verdienstausfall beginnt mit „Offen“ und nennt die Bedingung. |
| 16 | Beispiele mit freiem letzten Tag für Vorarlberg und Tirol; Eigenschutz „insoweit“ als Lesart ausgewiesen. |

Nachtrag: Die Rechtsprechungsabfragen für die drei Gesetze wurden danach am 29. 12. 2026 ausgeführt (keine Treffer); die Modulköpfe nennen die Abfragen.

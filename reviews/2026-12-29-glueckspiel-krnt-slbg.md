# Review: Kärnten (Spiel- und Glücksspielautomaten) und Salzburg (Wettunternehmer), 29. 12. 2026

Geprüft: AustrianLawLean/KrntSpAG/{Spielautomaten,Spielerschutz}.lean, AustrianLawLean/SlbgWettUG/{Wettunternehmer,Strafen}.lean,
AustrianLawLean/Fragen/GlueckspielLaender.lean gegen die Gesamtfassungen und die zwischengespeicherten Rechtssätze. Fassungsdaten und Dokumentnummern sind nicht geprüft (nicht in den Texten).

## Klasse 1: falsches Ergebnis im Modell

1. **§ 4 Abs 3 K-SpAG auf Glücksspielautomaten angewendet** (Fragen `frage_kaernten_abstand`; Überschrift von Spielautomaten.lean: „Standort … der Bewilligung“; `abstandStehtNichtEntgegen`: „der Erteilung nicht entgegen“). § 4 steht im Hauptstück „Spielautomaten“; diese sind Geräte, die „nicht für die Durchführung von Glücksspielen eingesetzt“ werden (§ 2 Abs 7). Für Automatensalons gilt § 10 Abs 5: „muss 100 Meter Luftlinie betragen“, ohne Ausnahme und auch zu Geschäftsstellen des AMS; § 10 Abs 2: 10 bis 50 Automaten. Die Antwort „Offen“ für zwölf Glücksspielautomaten in 80 m (und „Mit zehn … gilt die Regel nicht“) ist falsch; ohne Ausspielbewilligung und Standortbewilligung darf man sie ohnehin nicht aufstellen.
2. **`abstandStehtNichtEntgegen`, `krnt_abstand_100_meter_genuegt`:** ab 100 m immer `ja`. § 4 Abs 3 Satz 1 verlangt zusätzlich, dass „aufgrund seiner Entfernung … anzunehmen ist, dass die Interessen … nicht verletzt werden“; 100 m sind nur der Mindestabstand. „genügt“ ist falsch; Ergebnis ab 100 m höchstens `offen` oder Satz 1 als Wertung.
3. **§ 12, `GlueckspielAntrag.hindertNichtErteilung`:** § 12 Abs 9 fehlt: „höchstens für die Dauer der Standortbewilligung erteilen“. Ein Antrag über die Standortdauer hinaus ergibt `ja`; Abs 9 steht auch nicht unter „Nicht modelliert“.
4. **§ 8 Abs 2, `weiterbetriebFristZulaessig`:** jede Frist bis 12 Monate (auch 0) ist `ja`/„zulässig“. Satz 2: Die Frist „ist … so zu bestimmen, dass mit ihrem Ablauf ein neuer Bewilligungsinhaber die Landesausspielungen … durchführen kann“. Die 12 Monate sind nur notwendig.
5. **§ 15 Abs 1 lit c, `Spielverlauf`:** „und vom Spieler gesondert ausgelöst wird“ ist weder Feld noch ausgewiesener Ausschluss; ein selbsttätig startendes Spiel ergibt `spielerschutzOrientiert = ja`.
6. **§ 19 Abs 1, `schliessungPflicht`:** vor 06:00 immer `ja`, auch bei Gastgewerbe `.ja`. Satz 2: „so gelten die zulässigen Betriebszeiten für den Gastgewerbebetrieb auch für die Wettannahmestelle“. Ob das die Nachtsperre ersetzt oder ergänzt, ist eine offene Lesart (ersetzend: um 05:30 offen erlaubt, wenn das Gastgewerbe offen haben darf); das Modell entscheidet sie still.
7. **§ 19 Abs 2, `grossereignisBefugnis`:** `ja` ohne Zeitfenster („30 Minuten vor dem Beginn und bis zu 30 Minuten nach dem Ende“) und ohne die Gastgewerbe-Schranke („keinesfalls überschritten“). `grossereignisZusatzMinuten` wird nirgends verwendet. Satz 2 ist als nicht modelliert genannt, das Zeitfenster nicht.

## Klasse 2: Prosa sagt mehr als oder anderes als das Theorem

8. Wettunternehmer.lean (Lesart „§ 19 Abs 1 Satz 2“, Befund 2: Gastgewerbe mit anderen Zeiten „dann offen“) und die Antwort zu `frage_salzburg_oeffnungszeit` widersprechen dem Theorem `schliessungPflicht 330 .offen = .ja`.
9. Befund „Die Aufhebung … ist vor sechs Monaten nie zulässig“: Es gibt nur Beispiele zu einem Datum, keinen Allsatz, und für Sperren vor dem 1. 5. 2023 liefert das Modell `offen`.
10. Wettunternehmer.lean, Rechtsprechung: Z 9 und Z 12 „werden verschieden bestraft“. Der Rechtssatz sagt „andere Verhaltensweisen bestraft“; beide haben denselben Rahmen (§ 34 Abs 2 Z 1). In Strafen.lean ist „jede Nummer ist ein eigener Tatbestand“ weiter als der Rechtssatz (nur Z 9 und Z 12).

## Klasse 3: fehlende Ausnahme oder Nicht-Modelliert-Eintrag

11. § 21 Abs 8: „Die Zustimmung der Landesregierung gilt als erteilt“, wenn sie nicht binnen zwei Monaten untersagt. Wer bei `sperreAufhebbar` ohne ausdrückliche Zustimmung `.nein` eingibt, erhält ein falsches `nein`; der Doc-Kommentar zum Parameter sollte die Fiktion nennen.
12. Spielautomaten.lean nennt die Ausnahmen des § 1 Abs 3 (nicht öffentlich zugänglich, Kinderautomaten, pratermäßig, Vorführgeräte) nicht. Spielerschutz.lean nennt bei § 15 Abs 3 nicht, dass Satz 2 die Änderung der Quote nur „nach vorheriger Bekanntgabe“ erlaubt.

## Klasse 4: Formulierung

13. Spielautomaten.lean, Zitate: „§ 8 Abs 2 …, Satz 1 und 2“ gibt nur Satz 1 wieder.

## Grenzfälle (zuerst ohne Modell beantwortet)

| Fall | eigene Antwort | Modell |
|---|---|---|
| 10 € / 10 000 € | zulässig („höchstens“, „nicht übersteigen“), 1 Cent mehr nicht | gleich |
| 1 Sekunde | genügt, dazu gesonderte Auslösung | Befund 5 |
| 119 / 120 Minuten | Abkühlung erst ab zwei Stunden | gleich |
| 84,99 / 85 / 95 / 95,01 % | nein / ja / ja / nein | gleich |
| 100 m, 10 / 11 Automaten | Regel ab 11; 100 m nur Mindestabstand, Ausnahme im Einzelfall; nur Spielautomaten | Befunde 1, 2 |
| 11 / 12 / 13 Monate (§ 8 Abs 2 K, § 8 S.WuG) | K: 11 und 12 nur der Höchstdauer nach möglich, 13 nein; Slbg: 11 nein, 12 und 13 ja | Befund 4, sonst gleich |
| 299 999 / 300 000 € | nein / ja (Buchmacher; sonst 100 000) | gleich |
| 05:59 / 06:00 | geschlossen / nicht mehr (Lesart), Gastgewerbe gesondert | Befunde 6, 8 |
| 3 / 4 Stunden | nein / ja, nur im Zeitfenster | Befund 7 |
| 500 000 / 1 Mio. € | lit b nur für §§ 24c–24h, 24l, 24n, 24o; 1 Mio. nur ohne bezifferbaren Gewinn | gleich |
| Gewinn 200 000 / 300 000 € | Höchstbetrag 400 000 unter Mindestbetrag (unauflösbar) / 500 000–600 000 | gleich |

Ohne Befund: Strafrahmen § 34 Abs 2 Z 1 bis 4 samt Zuordnung der Ziffern (Z 15 fällt nicht in die Liste der lit b), Beträge in Cent, Kreditrahmen § 8, Anzahlgrenzen § 12 Abs 4.
Die Gleichsetzung „sechs Monate nach Beginn“ = erster zulässiger Tag (§ 21 Abs 4) ist als Lesart ausgewiesen.

## Erledigung

| Befund | Erledigung |
|---|---|
| 1 (§ 4 Abs 3 auf Glücksspielautomaten) | Modell neu: § 10 Abs 5 (100 m ohne Ausnahme); § 4 als Spielautomaten nicht modelliert; Frage angepasst |
| 2 (100 m immer ja) | Würdigung nach § 10 Abs 5 Satz 1 als Eingabe; ohne sie offen |
| 3 (§ 12 Abs 9 fehlt) | `standortOk`, Theorem `krnt_bewilligung_laenger_als_standort_nein` |
| 4 (§ 8 Abs 2 Satz 2) | Satz 2 als nicht geprüft ausgewiesen; Frist bleibt Eingabe |
| 5 (§ 15 lit c gesondert ausgelöst) | Feld `gesondertAusgeloest` |
| 6 (§ 19 Abs 1 Satz 2) | Lesart „Ergänzung“ im Kopf; Befund und Frage angepasst (außerhalb der Nacht offen) |
| 7 (§ 19 Abs 2 ohne Zeitfenster) | `grossereignisOeffnung` mit 30 Minuten und Gastgewerbe-Eingabe |
| 8 (Widerspruch Befund/Theorem) | Befund und Frage an das Theorem angepasst |
| 9 (Befund „nie zulässig“) | Befund als Beispiele formuliert |
| 10 (Rechtssatz „verschieden bestraft“) | Befund auf den Rechtssatz beschränkt |
| 11 (§ 21 Abs 8 Fiktion) | Doc-Kommentar zur Zustimmung ergänzt |
| 12 (§ 1 Abs 3, § 15 Abs 3 Satz 2) | § 1 Abs 3 betrifft Spielautomaten; § 15 Abs 3 Satz 2 unter „Nicht modelliert“ |
| 13 (Zitat § 8 Abs 2 Satz 1 und 2) | Zitat auf Satz 1 beschränkt |
Offen: die Befunde 1 bis 7 sind im Modell umgesetzt, aber nicht erneut durch einen Prüfer gelesen.

# Review: WEG 2002 Paket 1 (§§ 1, 4, 6, 7, 8, 10, 11, 12, 15, 17, 18, 19, 21), Commit beca961a, 22. 12. 2026

Pfade relativ zu `AustrianLawLean/WEG/`. Die Werte zu den Befunden 1, 2b, 4, 5 und 6 sind im Worktree mit `#eval` bestätigt.

## Befunde

1. **Klasse 1, § 8 Abs 3 Satz 1 (`p8/abs3/satz1`), `NutzflaecheNutzwert.lean:189`.** `abstellplatzZulaessig` liefert `.nein`, sobald der ungerundete Wert über der Fläche liegt, auch wenn der gerundete sie nicht übersteigt (1220 gegen 1210: gerundet 12, also 1200 ≤ 1210). Das widerspricht dem Modulkopf („beides ja: erlaubt, beides nein: nicht, sonst offen“); richtig ist dort `.offen`, und `abstellplatz_beispiele` (Zeile 195, Fall 1201 gegen 1200) muss mitgeändert werden.
2. **Klasse 1, § 17 Abs 2 Satz 1 (`p17/abs2/satz1`), `Benuetzungsregelung.lean:122` und `:131`.** Der Antrag kennt nur eine „bestehende Vereinbarung“:
   a) Die Abänderung einer bestehenden **gerichtlichen** Regelung ergibt `.nichtGeregelt`, und eine „neue Regelung“ neben ihr gilt als zulässig. Der Text sagt „Abänderung einer bestehenden Regelung“; richtig wäre ein Feld für die bestehende Regelung gleich welcher Herkunft (RS0118456 betrifft nur den Ausschluss durch Vereinbarung).
   b) `Gegenstand17.regelbar` (Zeile 79) lässt auch den **gerichtlichen** Antrag über ein erst künftig verfügbares Objekt zu (`.zulaessig`). RS0118535 spricht nur von der Benützungs**vereinbarung**, § 17 Abs 2 von „verfügbaren allgemeinen Teilen“; für den Antrag wäre höchstens `.offen`/`.nichtGeregelt` belegt.
3. **Klasse 1, § 18 Abs 1 Satz 2 (`p18/abs1/satz2`), `Eigentuemergemeinschaft.lean:120`.** Eine Klage gegen die Gemeinschaft außerhalb des Sprengels ergibt `.nein` („und kein anderes“). Der Text sagt „ist … örtlich zuständig“, nicht „ausschließlich“, und ein Rechtssatz dazu steht nicht im Modul und nicht im Zwischenspeicher; richtig wäre `.offen` oder ein Beleg für die Ausschließlichkeit. (Aus dem Text begründet, die Literatur ist nicht geprüft.)
4. **Klasse 1, § 21 Abs 2 (`p21/abs2`), `Verwaltervertrag.lean:200`.** In der Lesart „Wirkung“ gilt `beginn + 3 Jahre < periodenEnde` streng. Bei Beginn 1. 1. 2024 sind die drei Jahre mit Ablauf des 31. 12. 2026 um, die Kündigung zum 31. 12. 2026 ergibt aber `.nein` (in der Lesart `.offen` insgesamt `.nichtWirksam`). Richtig wäre, `beginn` als ersten Vertragstag zu behandeln (Vergleich mit dem letzten Tag der drei Jahre) oder als Ereignistag zu definieren und `≤` für das Periodenende zu verwenden; `drei_jahre_grenze` (Zeile 207) schreibt die strenge Grenze fest.
5. **Klasse 1, § 10 Abs 4 Satz 1 (`p10/abs4/satz1`), `NutzflaecheNutzwert.lean:475`.** `uebertragungNoetig .ausgeschlossen _ = true`: Ohne Nutzwertfestsetzung (Weg `.ausgeschlossen`, RS0133650) soll übertragen werden. Abs 4 verlangt die Übertragung nur „entsprechend einer gerichtlichen oder einvernehmlichen Nutzwertfestsetzung“; richtig wäre hier keine Pflicht (bzw. nicht geregelt), ebenso fraglich bei `.nichtGeregelt` (nicht einverleibt, also noch kein „Wohnungseigentümer“). `uebertragung_beispiele` (Zeile 479) legt beides fest.
6. **Klasse 2, § 18 Abs 4 Satz 2 (`p18/abs4/satz2`), `Eigentuemergemeinschaft.lean:305`.** `ausfallAnteile` verteilt „Forderung minus bisher Hereingebrachtes“; ohne Exekutionsversuch haften die Eigentümer damit für alles (`ausfallAnteile 700 0 [1,1] = [350, 350]`). Der Text sagt „nicht hereingebracht werden **kann**“; richtig wäre ein `Option`-Wert „uneinbringlich“ wie in `MietverhaeltnisEinverleibung.ausfallhaftungEG` (§ 4 Abs 2), mit offenem Ergebnis, solange er nicht feststeht.
7. **Klasse 2 (gering), § 10 Abs 2, `NutzflaecheNutzwert.lean:316`.** Für Z 1 gilt „unbefristet“, für Z 5 `.nichtGeregelt` und damit Rechtzeitigkeit `.offen`, obwohl Abs 2 beide gleichermaßen nicht nennt und nur Z 2 bis 4 befristet. Richtig wäre Z 5 wie Z 1 oder eine Textstelle, aus der eine Frist folgen könnte.
8. **Klasse 4, § 12 Abs 3, `MindestanteilBindung.lean:272`.** Der Konstruktor heißt `noNichtGesetzt`; gemeint ist `nochNichtGesetzt`.

## Werkzeuge

* **stellen** (`--streng`): 36/36 Absätze, 69/69 Sätze zugeordnet; 0 Fehler, 0 Warnungen. `@nicht-modelliert p1/t1` trägt (reine Gegenstandsnorm).
* **hinweise:** 0 Fehler, 1 Hinweis, 35 Rechtssatz-Zitate geprüft. `Benuetzungsregelung.lean:91` (`vereinbarung_beispiele`, Umkehrschluss): begründet; „sämtliche“ und „schriftlich“ sind notwendige Voraussetzungen der Vereinbarung nach Abs 1.
* **mutiere** (eigener Lauf, `-j 2`): NutzflaecheNutzwert 113/94 gültig/93 getötet/1 überlebt; Verwaltervertrag 86/79/78/1; Benuetzungsregelung 36/35/35/0; MietverhaeltnisEinverleibung 45/40/40/0; MindestanteilBindung 63/61/57/4; Eigentuemergemeinschaft 51/49/49/0. Die Zahlen stimmen mit dem Bericht des Autors überein. Sätze ohne brechenden Mutanten (`baubewilligung_ohne_einfluss`, `erstreckung_rangunabhaengig`, `benuetzer_wechsel`) und Definitionen ohne gültigen Mutanten (`fristEingehalten`, `benuetzer`) sind im Bericht behandelt. Die Überlebenden sind gleichwertig. Unbehandelte Zeilen: keine.

## Satz für Satz

| § | Ergebnis |
|---|---|
| 1 | Zuordnung in Ordnung |
| 4 | in Ordnung (Abs 3 `.objekt → .nein` durch RS0124154, Abrechnung MRG durch RS0123507) |
| 6 | in Ordnung |
| 7 | in Ordnung |
| 8 | Befund 1; Abs 1 und 2 in Ordnung |
| 10 | Befunde 5, 7; Abs 1, Abs 3 in Ordnung |
| 11 | in Ordnung |
| 12 | Befund 8; Recht in Ordnung |
| 15 | in Ordnung |
| 17 | Befund 2 |
| 18 | Befunde 3, 6 |
| 19 | in Ordnung |
| 21 | Befund 4; Abs 1, 3 bis 6 in Ordnung |

## Antworten auf die Zusatzfragen

**1. § 7 Satz 3, § 8.**
* § 7 Satz 3: „um mehr als 3 vH“ ist streng gerechnet (103 zu 100: Plan; 103,01: Naturmaß; nach unten ebenso). Bezugsgröße ist das Naturmaß; das folgt aus „Abweichung des Bauplans vom Naturmaß“ und ist im Kopf als Wortlautfrage ausgewiesen. Rechtssätze zu § 7: keine (0 Treffer laut Modulkopf).
* § 8 Abs 1 Satz 1: ganze Zahl, ab 0,5 auf; die Zwischenkürzung auf Hundertstel ändert das Rundungsergebnis nicht.
* § 8 Abs 2 Satz 1: Zubehör, Balkon, Terrasse ganzzahlig, mindestens 1: richtig.
* § 8 Abs 2 Satz 2: „nicht mehr als 2 vH“ fällt weg (≤ 200 Basispunkte): richtig. Die Saldierung für „insgesamt“ und die Basis Grundwert sind ausgewiesene Lesarten.
* RS0119359 (§ 8 Abs 1): Ausstattung auf eigene Kosten zählt nicht: richtig übernommen.
* § 8 Abs 3 Satz 1: Befund 1.

**2. § 10, § 12, § 15.**
* § 10 Abs 2 (Jahresfristen): materiellrechtliche Antragsfristen, also Handlungsfristen. Die Verschiebung über `Regel.zivilrecht` (§ 903 Satz 3 ABGB, für den Samstag Art 5 EuFrÜb) ist vertretbar und getestet. RS0134478 (Bauvollendung, Baubewilligung unbeachtlich) und RS0117708 (Z 1 unbefristet) sind richtig verwendet. Satz 2 (Bewerber ab Verständigung) ist richtig. Z 5: Befund 7.
* § 10 Abs 3 Satz 2/3: „mehr als 10 vH“ streng und je Anteil (RS0124537): richtig; Zustimmung aller und der Buchberechtigten an kleiner werdenden Anteilen: richtig. RS0133650: ohne Neufestsetzung keine Berichtigung.
* § 12 Abs 3 Satz 2/3: die „angemessene Frist“ setzt das Gericht; das Modell führt nur ihren Stand, ein Datum und eine Verschiebung werden nicht gerechnet. Die Fristen aus RS0119045 und RS0135455 sind ebenso Eingaben.
* § 12 bei Tod: Abs 2 samt Zwei-Erben-Fall (RS0120068) ist richtig. Aufhebung bei Trennung steht in § 15 Abs 1: „nach Ablauf eines Jahres“ ab Rechtskraft ist Zeitablauf, ohne Verschiebung: richtig (§ 902 Abs 2 ABGB; 29. 2. auf 28. 2.). RS zu § 15: keine.

**3. § 17.** Schriftlichkeit und Zustimmung aller: richtig (Abs 1, RS0117862, RS0118535). Wirkung: Die Regelung wird vom Eigentümerwechsel nicht berührt (Abs 3 Satz 1); die Ersichtlichmachung wirkt nur deklarativ (Abs 3 Satz 2, RS0118532). Einen Beginn der Wirksamkeit nennt § 17 nicht, das Modell rechnet keinen: richtig. Vorläufige Regelung mit zwei Dritteln: richtig. Gerichtliche Regelung: „aus wichtigen Gründen“ ist nur auf die Abänderung bezogen (vertretbar); sonst Befund 2.

**4. § 18.** Vollstreckung nur in Rücklage und geleistete oder geschuldete Zahlungen (Abs 4 Satz 1): richtig; Vorschüsse sind darin als Zahlungen nach § 32 erfasst, eigene Vorschussanteile nennt § 18 nicht. Gesonderte Klage (Abs 1 Satz 4): richtig. Ausfallhaftung nach Anteilen: Aufteilung richtig, Voraussetzung siehe Befund 6. An § 27 hängt: Abs 1 Z 2 lit a gibt dem Wohnungseigentümer für den Rückgriff aus der Haftung nach § 18 Abs 4 Satz 2 ein Vorzugspfandrecht (Abs 1 Z 1 ebenso für Forderungen der Gemeinschaft), Abs 2 verlangt Klage und Anmerkung binnen sechs Monaten, Abs 3 regelt die Versteigerung. Das ändert die Haftung nach § 18 nicht; es gehört zu Paket 2. RS0119208 und RS0122296 sind passend verwendet.

**5. §§ 19, 21.**
* Unbefristet (Abs 1): drei Monate zum Ende jeder Abrechnungsperiode, beide Teile: richtig. Rückwärtsrechnung: Liegt der letzte Tag auf einem freien Tag, `.offen`. Für diese zweite Lesart (vorangehender Werktag) gibt es keine Textstelle in § 21; sie folgt der Konvention aus `Grundlagen.Fristende`.
* Befristet (Abs 2): nur mehr als dreijährig, nach drei Jahren, ohne Gründe: richtig; Grenze siehe Befund 4. Bis drei Jahre `.nichtGeregelt`: richtig.
* Abs 3: wichtiger Grund (Gemeinschaft, jederzeit) und grobe Pflichtverletzung (Gericht, Antrag eines Wohnungseigentümers), Wiederbestellungssperre nur nach gerichtlicher Auflösung: richtig; RS0083249, RS0111893, RS0111894, RS0042763 als Wertungen, RS0118530 als Voraussetzung.
* Abs 5 (nicht abdingbar) und Abs 6 (stillschweigende Verlängerung): richtig. RS0125756 und RS0125809 decken die beiden Zusatzdefinitionen; RS0123757 ist bei § 19 Satz 2 richtig verwendet.

**6. Überschneidungen.** Keine zwei verschiedenen Ergebnisse zur selben Norm gefunden. `Verwaltung` nennt §§ 19, 21 ausdrücklich als nicht modelliert. `Minderheit` führt § 30 Abs 1 Z 5/6 nur als Antragsart und passt zu § 21 Abs 3. `NutzflaecheNutzwert` verwendet für § 7 die 3-vH-Funktion aus `Begruendung` (dort § 9 Abs 2 Z 2) mit gleicher Grenze. `MindestanteilBindung` bindet `Partnerschaft.anteilKommtZu` (§ 14), `Eigentuemergemeinschaft` `Beschluss.mehrheitAller`. Geprüft wurden Köpfe und Treffersuche, nicht die alten Module Satz für Satz.

## Eigene Mutanten

* `NutzflaecheNutzwert.lean:190`: `.nein` durch `.offen` ersetzt, wenn der gerundete Wert die Fläche nicht übersteigt: gebrochen von `abstellplatz_beispiele`. Der Satz schreibt also das in Befund 1 beschriebene Ergebnis selbst fest.

## Gegenprobe Offenes Recht

Nicht gemacht.

## Nicht geprüft

Gate und Vollbau; Wortlaut-Zitate und Hashes (Automatik); VwGH, VfGH und Literatur; Rechtssätze über die in den Modulen genannten und die gezielt nachgeschlagenen hinaus; die von Hand gesetzten Mutanten des Autors (`~/scratch/mut/weg1/gezielt/`) wurden nicht nachgeprüft; `site/`, `stand/`.

## Behebung

Stand 22. 12. 2026. Je Befund am Normtext geprüft (`tools/saetze.py`, offline); alle acht tragen.

1. § 8 Abs 3 Satz 1: `abstellplatzZulaessig` liefert `.nein` und `.ja` nur, wenn beide Lesarten (vor und nach dem Runden) übereinstimmen, sonst `.offen` (1201/1200 und 1220/1210 offen).
2. § 17 Abs 2: a) Feld `bestehendeRegelung : Option Festsetzer` statt `bestehendeVereinbarungNachDamaligemRecht`; RS0118456 schließt nur bei Vereinbarung die neue Regelung aus, neben einer gerichtlichen ist sie `.nichtGeregelt`, die Abänderung beider geht aus wichtigen Gründen. b) Antrag über ein erst künftig verfügbares Objekt höchstens `.offen`; die Vereinbarung bleibt wirksam möglich (RS0118535).
3. § 18 Abs 1 Satz 2: außerhalb des Sprengels `.offen`; `.nein` nur mit der Eingabe `ausschliesslich := .ja` (Vorgabe `.offen`). Im Zwischenspeicher der Rechtsprechung kein Beleg zur Ausschließlichkeit gefunden.
4. § 21 Abs 2: Beginn ist der erste Vertragstag (`letzterTagDerDreiJahre`); Beginn 1. 1. 2024: Kündigung zum 31. 12. 2026 möglich, zum 30. 12. 2026 nicht; auch 15. 3. 2024, 29. 2. 2024 und 1. 3. 2025 als Beispiele; beide Lesarten bleiben.
5. § 10 Abs 4 Satz 1: `uebertragungNoetig` ist `Wertung`: ohne Festsetzung `.nein` (Abs 4 setzt eine voraus), ohne Einverleibung und ohne Antrag bei zulässiger Berichtigungsmöglichkeit `.offen`.
6. § 18 Abs 4 Satz 2: `ausfallAnteile` nimmt `uneinbringlich : Option Nat` und gibt `Option (List Nat)`; ohne Feststellung `none`.
7. § 10 Abs 2: Z 5 wie Z 1 unbefristet (als Lesart); der Konstruktor `Antragsfrist.nichtGeregelt` entfällt.
8. § 12 Abs 3: `noNichtGesetzt` heißt `nochNichtGesetzt`.

Mutation der geänderten Module (`-j 2`): NutzflaecheNutzwert 121/103 gültig/102 getötet/1 überlebt; MindestanteilBindung 63/61/57/4; Benuetzungsregelung 42/37/37/0; Eigentuemergemeinschaft 48/46/46/0; Verwaltervertrag 89/80/79/1. Die Überlebenden sind die schon bekannten gleichwertigen.

## Gate

22. 12. 2026, Stand e9f28b3f nach der Behebung: 17 Prüfungen grün, Negativkontrollen übersprungen (kein Prüfcode geändert).

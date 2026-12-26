# Review (zweite Durchsicht): Vergaberechtsschutz der Länder, Gebühren, Gebührenersatz, Mutwillensstrafe (26. 12. 2026)

Gegenstand: `KtnVergRSG/Gebuehren`, `SbgVergKG/Gebuehren`, `BgldVergRSG/Gebuehren`, `StmkVergRSG/Gebuehren`, `VbgVergNG/Gebuehren`,
`LandesVergabe/Gebuehren`, `Fragen/VergabeGebuehren` und der Absatz in `site/befunde.md`. Die Fragen, Grenztage und Beträge wurden zuerst
allein aus den Gesamtfassungen beantwortet, danach mit Code und Antworten verglichen; das frühere Review wurde erst am Ende gelesen.
Inoffiziell, keine Rechtsauskunft.

Kein Fund der Klassen 1 und 2. Nachgerechnet und bestätigt: die Gebührenstufen in Kärnten (samt stufenweiser Rundung) und Salzburg,
beide Voraussetzungen beim Eilantrag samt der Variante „abzuweisen gewesen wäre“ nur in Kärnten und Salzburg, die Hälfteregeln in
Vorarlberg, die Rückerstattung im Burgenland, die Höchstbeträge der Mutwillensstrafe, die Grenztage des Geltungsbeginns. Die
Rechtssätze VwGH Ro 2021/04/0036 (J01, J02, J05, J07) stimmen mit den wörtlichen Zitaten überein.

## Klasse 3: überzogene Behauptungen, nicht mitbewiesene Teile

1. `KtnVergRSG.Gebuehren.ktn_deckel_auch_bei_konzession`: `mutwillenHoechst` hat keinen Parameter für Konzessionen. Der Satz sagt über
   Konzessionen nichts, steht aber mit diesem Namen in Modultabelle und Befund. Ebenso ruft `Fragen.VergabeGebuehren.frage_mutwillen_konzession`
   die Kärntner Funktion ohne Konzessionsmerkmal auf. Vorschlag: Parameter `konzession` aufnehmen (in beiden Fällen 2 000 000 Cent) und
   `∀ k, mutwillenHoechst … .nachpruefung k 1000000000 = some 2000000` beweisen.
2. `StmkVergRSG.Gebuehren.stmk_mutwillen_auch_feststellung`: `mutwillenHoechst` hat keine Antragsart, die Aussage enthält kein
   Feststellungsverfahren. Vorschlag: Parameter `art : Antragsart` aufnehmen und den Satz für `.feststellung` formulieren.
3. `VbgVergNG.Gebuehren.vbg_ersatz_nur_haelfte`: `haelfte` hängt nicht an `ersatz`; der zweite Teil entfaltet nur `satz * 50`. Der Satz
   steht als Schlüsselsatz in der Modultabelle. Vorschlag: eine Funktion „Ersatzbetrag“ aus `ersatz` und Satz, an der „höchstens die
   Hälfte“ bewiesen wird; sonst im Docstring als ausgewiesen kennzeichnen und aus der Modultabelle nehmen.
4. `VbgVergNG/Gebuehren`, Lesarten und Befund „Nur die Hälfte“: § 24 Abs 1 (Gericht erstattet die Hälfte bei Zurückziehung) und Abs 2
   (Auftraggeber ersetzt die Hälfte bei Klaglosstellung) stehen nebeneinander. Wird nach einer Klaglosstellung zurückgezogen, kann der
   Antragsteller nach dem Wortlaut zweimal die Hälfte bekommen, also die ganze Gebühr. Für das Burgenland ist das beschrieben, für
   Vorarlberg fehlt es. Vorschlag: Lesart ergänzen (offen, ob beides nebeneinander gilt) und den Befund auf „Ersatz durch den
   Auftraggeber“ beschränken.
5. `Fragen.VergabeGebuehren.frage_sbg_klaglos_unzulaessig`: Die Frage nennt einen offenkundig unzulässigen Antrag, die Antwort beginnt
   mit „Nein“, die Aussage setzt `notwendig = .nein` voraus. J05 sagt nur, die Unzulässigkeit könne „nicht außer Acht bleiben“. Vorschlag:
   „Nicht ohne Weiteres. Das Gericht muss prüfen, ob die Gebühr zur Rechtsverfolgung notwendig war; steht fest, dass nicht, gibt es
   keinen Ersatz.“
6. `Fragen.VergabeGebuehren.frage_ktn_klaglos`: „ist nicht entschieden“ ist nicht belegt; die Entscheidungen des LVwG Kärnten wurden
   laut Modulkopf nicht gelesen. Vorschlag: „dazu wurde keine höchstgerichtliche Entscheidung gefunden“.
7. Mutwillensstrafe im Feststellungsverfahren (Kärnten, Salzburg, Burgenland): „nicht geregelt“ trifft auf das Landesgesetz zu. Alle drei
   wenden aber das AVG sinngemäß an (ausgenommen §§ 1 bis 5 und IV. Teil; Kärnten § 5, Salzburg § 5, Burgenland § 20a), und § 35 AVG (`NOR40024012`)
   nennt „bis 726 Euro“. Das fehlt in den Lesarten. Vorschlag: dort nennen, dass nach diesem Wortlaut die allgemeine Grenze naheliegt und
   nicht modelliert ist.
8. `site/befunde.md`, letzter Absatz: „in den anderen vier Ländern mit 40.000 Euro“ liest sich als allgemeine Grenze. Die 40 000 Euro
   gelten nur bei Konzessionen, sonst 20 000 Euro, stets höchstens ein Prozent des Auftragswerts. Vorschlag: „Die Strafe für mutwillige
   Anträge beträgt höchstens ein Prozent des Auftragswerts und höchstens 20.000 Euro; bei Konzessionen sind es in Salzburg, dem
   Burgenland, der Steiermark und Vorarlberg bis zu 40.000 Euro, in Kärnten bleibt es bei 20.000 Euro.“

## Klasse 4: kleinere Unschärfen

1. `SbgVergKG/Gebuehren`, Befund „Vier Stufen“: Genannt sind und das Gesetz kennt drei (50 %, 80 %, voll).
2. `Fragen.VergabeGebuehren.frage_bgld_einstweilige`: „ersetzt wird nur, wenn dem Antrag stattzugeben gewesen wäre“ lässt die Fälle
   „stattgegeben“ und „nur wegen der Interessenabwägung abgewiesen“ weg. Vorschlag: „ohne Entscheidung wird nur ersetzt, wenn …“. Die
   Aussage setzt für Kärnten außerdem Ursächlichkeit und Notwendigkeit voraus; die Frage sollte das nennen.
3. `BgldVergRSG.Gebuehren.ersatzBetragNachRueckzug`: `obsiegt = true` bei Zurückziehung vor der Entscheidung ist unmöglich und liefert
   dennoch eine Spanne. Vorschlag: dafür `none`.
4. `LandesVergabe/Gebuehren`, „Rechtsprechung“: J02 verlangt die getrennte Beurteilung nur für die zweckentsprechende Rechtsverfolgung,
   der Text und `EvLage.ursaechlich` beziehen sie auch auf die Ursächlichkeit. Im Kopf („Fassung“) fehlt Vorarlberg in der Liste der Module.
5. `site/befunde.md`: Der VwGH verlangt nach J02 Ursächlichkeit und Notwendigkeit, genannt ist nur die Notwendigkeit.

## Nachprüfung des Prüfblatts

Neu gelesen: Kärnten § 5, Salzburg § 15 Abs 5 und 6, Steiermark § 27. Kärnten § 5 ist nicht ganz ohne Wirkung: Über ihn gilt
§ 35 AVG (Fund 3.7). Steiermark § 27 hat hier keine Folge, weil § 32 für alle Verfahren gilt. Salzburg § 15 Abs 5 ist der Anknüpfungspunkt der Stufen in § 10 Z 6 und damit erfasst. In der Zeile
Kärnten steht unter „frühere Fassungen“ noch „§ 19“ statt § 21. Wiederholte Abfrage beim LVwG (‚LVergNG Vlbg §24‘): keine Treffer, wie
im Prüfblatt. Ein Build lief im Review nicht.

## Erledigung

| Fund | Was getan |
|---|---|
| 3.1, 3.2 | Sätze heißen `ktn_deckel_ohne_unterscheidung` und `stmk_mutwillen_ohne_verfahrensart`; die Docstrings sagen, dass die Funktionen nicht unterscheiden, weil der Text nicht unterscheidet. |
| 3.3 | Neue Funktion `VbgVergNG.Gebuehren.ersatzCent`; `vbg_ersatz_nur_haelfte` gilt für alle Lagen. |
| 3.4 | Lesart und Satz `vbg_rueckzug_nach_klaglosstellung`; der Befund spricht vom Ersatz durch den Auftraggeber. |
| 3.5, 3.6, 4.2 | Antworten der Fragen neu gefasst. |
| 3.7 | § 35 AVG im Feststellungsverfahren in den Lesarten für Kärnten, Salzburg und das Burgenland genannt. |
| 3.8, 4.5 | Absatz in `site/befunde.md` berichtigt. |
| 4.1 | „Drei Stufen“. |
| 4.3 | `ersatzBetragNachRueckzug` gibt bei `obsiegt` `none`. |
| 4.4 | Text und Feldkommentare zu J02 berichtigt, Vorarlberg in der Modulliste. |

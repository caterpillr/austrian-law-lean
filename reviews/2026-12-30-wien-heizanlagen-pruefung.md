# Review: WHLKG 2015 (Wien) – Überprüfung, Mängel, Inspektion, Strafen

**K1: 1 · K2: 3 · K3: 3 · K4: 8**

Die Zeitabstände, Grenzwerte und Grenztage stimmen mit meiner unabhängigen Rechnung überein. Vor dem Merge sollten K1-1 und K2-1 bis K2-3 behoben werden. Inoffiziell, keine Rechtsauskunft.

Geprüft: `AustrianLawLean/WHLKG/{Heizanlagen,Inspektion,Maengel,Strafen}.lean`, `AustrianLawLean/Fragen/WienHeizung.lean`, die Änderung an `WHLKG/Ueberpruefung.lean`. Klassen: 1 falsches Ergebnis, 2 Widerspruch zum Rechtstext oder offene Lesart entschieden, 3 überzogen oder Voraussetzung nicht abgebildet, 4 Prosa und kleine Unschärfen. Nichts gebaut.

## Antworten aus Schritt 1 (nur Gesetzestext und Signaturen)

| Fall | Mein Wert | Modell |
|---|---|---|
| (a) Inbetriebnahme 15.1.2026 | 12.2.2026 (Do) | gleich |
| (a) Inbetriebnahme 14.2.2026 | 14.3.2026 (Sa), bis 16.3. offen | gleich |
| (b) 10.3.2022, 4 Jahre | 10.3. bis 30.6.2026 | gleich |
| (b) 30.11.2024, 2 Jahre | 30.11.2026 bis 28.2.2027 (So), 1.3. offen | gleich |
| (c) Mangel 4.2.2026: 8 Wochen / 2 / 5 Jahre | 1.4.2026 / 4.2.2028 / 4.2.2031 | gleich |
| (c) Behebung 1.4.2026, neue Prüfung | bis 29.4.2026 | gleich |
| (d) Gas | unter 26 kW 4 Jahre, ab 26 kW 2, ab 50 kW 1 | gleich |
| (d) umfassend | erstmals über 400 kW; 1 bis 2 MW 5 Jahre, über 2 MW 3 | gleich |
| (d) Inspektion | über 70 kW 5 Jahre, über 290 kW 3 | gleich (nur Summe über 290: offen) |
| (d) 250 Stunden; 100 % / 20 % | „nicht mehr als“: Grenze eingeschlossen | gleich |

Fragen aus Schritt 1: 24 kW Gas nein (4 Jahre); 26 kW Gas ja; Öl 30 kW ja; Kaminofen keine erstmalige/wiederkehrende Prüfung, außerordentliche möglich (§ 13 Abs 1); 12.2. ja; 30.6. ja; Reparatur: nein; 5 Jahre ja; Stilllegung ja (nur § 25 Abs 3); 100 kW ja, außer Befreiung (§ 23a Abs 7, 8); 60 kW keine Inspektion, solange keine Kombination über 70 kW; 21 000 Euro ja.

## K1

**K1-1 `WHLKG/Maengel.lean` `hoechstfrist`: Höchstfrist ohne Mangel.** § 25 Abs 3 setzt voraus: „Werden die Grenzwerte gemäß dem 5. Abschnitt nicht eingehalten“. Die Funktion prüft das nicht: `hoechstfrist (musterSanierung 90 90)` (beide Werte unter dem Grenzwert 100) ergibt `fuenfJahre`, mit `wartungOderReparaturMoeglich := .ja` `achtWochen`. `geringeUeberschreitung` ist bei Unterschreitung `true`.
Vorschlag: eigener Ausgang `nichtErfasst`, wenn `emissionMess ≤ emissionGrenz ∧ verlustMess ≤ verlustGrenz`, mit Grenzsatz (100/100 nicht erfasst, 101/100 erfasst).

## K2

**K2-1 `Fragen/WienHeizung.lean` `frage_kaminofen`: „Nein“ ohne Einschränkung.** § 13 Abs 1 letzter Satz: „Bei Raumheizgeräten ist eine Messöffnung nur im Fall einer außerordentlichen Überprüfung (§ 24) herzustellen.“ Das Gesetz setzt also voraus, dass Raumheizgeräte außerordentlich überprüft werden können (Brennstoffwechsel, Störungszeichen), obwohl § 21 Abs 1 sie „von einer Überprüfung und Überwachung“ ausnimmt. Das Modul erwähnt § 13 nicht, `ausserordentlich` kennt keine Ausnahme.
Vorschlag: „Keine erstmalige und wiederkehrende Überprüfung. Ob nach einem Brennstoffwechsel oder bei Störungszeichen außerordentlich geprüft werden muss, ist offen: § 13 Abs 1 setzt eine solche Prüfung voraus.“ Dasselbe als Lesart in `Heizanlagen.lean`.

**K2-2 `WHLKG/Inspektion.lean`, Kopf „Geltungsbeginn“ und Satz `vor_2021_nichts`: falsche Aussage über `LWI40012105`.** Der Kopf sagt, der Text nenne „keinen Abstand“. § 23a Abs 1 dieser Fassung lautet weiter: „Heizungsanlagen mit Heizkesseln, deren Nennwärmeleistung mehr als 100 kW beträgt, sind mindestens alle zwei Jahre einer Inspektion zu unterziehen. Bei Gasheizkesseln kann diese Frist auf vier Jahre verlängert werden.“ Ohne Abstand ist nur der Bereich über 20 bis 100 kW. Das Ergebnis `nichtModelliert` ist nicht falsch, die Begründung schon (auch im Docstring „Vor dem 14. Juli 2021 nennt der Text keinen Abstand“).
Vorschlag: Prosa berichtigen („für über 100 kW zwei Jahre, bei Gas verlängerbar; nicht modelliert“) oder die Fassung modellieren.

**K2-3 `WHLKG/Heizanlagen.lean` `Brennstoff` / `einfachAlle`: Biogas.** § 2 Z 39 nennt Biogas als Beispiel eines nicht standardisierten biogenen Brennstoffs. Ein mit Biogas befeuerter Kessel unter 26 kW ist zugleich „mit Gas befeuert“ (Z 1, 4 Jahre) und nicht standardisiert (Z 3 lit a, jährlich). Die Aufzählung `gas | standardisiert | nichtStandardisiert` erzwingt eine Wahl, und die Lesarten nennen den Fall nicht. Ebenso § 22 Abs 1 Z 1 lit a (umfassende Erstprüfung): mit `.gas` fällt sie weg.
Vorschlag: `gas` als fossiles Gas (§ 2 Z 23) beschreiben und Biogas als eigenen Wert mit `offen` beim Abstand unter 26 kW und `ersteUmfassend = true` führen.

## K3

**K3-1 `Maengel.lean` `geringeUeberschreitung`: Lesart der 20 % ohne Unterschiedssatz.** Der Abgasverlust ist selbst ein Prozentwert; „um nicht mehr als 20 %“ kann relativ (10 % → 12 %) oder als Prozentpunkte (10 % → 30 %) gelesen werden. Die relative Lesart liegt nahe und steht unter „Lesarten“, ist aber fest verdrahtet, ohne Satz, der die Gegenlesart zeigt (AGENTS.md 3.2, „Offene Lesarten“).
Vorschlag: Beispiel 100/125 bei Grenze 100 mit Nennung beider Ergebnisse, oder den Zwischenbereich `offen`.

**K3-2 `Heizanlagen.lean` `pruefplan`: Anwendungsbereich (§ 1) fehlt.** § 1 Abs 2 (Betriebszweck; vor dem 5. 6. 2016 gesetzte Kachelöfen) und Abs 3 (Bundessachen, „insbesondere … Gewerbes und der Industrie“) werden weder geprüft noch unter „Nicht modelliert“ genannt. Eine gewerbliche Anlage erhält `pflichtig`.
Vorschlag: unter „Nicht modelliert“ und als Annahme im Kopf nennen.

**K3-3 `frage_gastherme_vier_jahre`: „Bei Gasgeräten unter 26 kW genügt …“.** § 23 Abs 1 Z 1 nennt nur Feuerungsanlagen und Warmwasserbereiter; ein gasbetriebenes Blockheizkraftwerk unter 26 kW ist jährlich zu prüfen (Z 3 lit c).
Vorschlag: „Bei Gasthermen und Gas-Warmwasserbereitern unter 26 kW …“.

## K4

1. `frage_oelkessel`: „Für standardisierte Brennstoffe“ – Z 2 sagt „standardisierten biogenen oder fossilen“; Heizöl ist fossil.
2. `frage_inspektion_100kw` / `_60kw`: beim Wohnhaus ist § 14b Abs 4 (Abs 8) die naheliegende Befreiung, genannt wird nur der Energieleistungsvertrag; bei 60 kW fehlt, dass Wärme- und Kälteerzeuger einer Kombination zusammengezählt werden.
3. `Maengel.nachpruefungBis`: nur das rechnerische Datum; anders als bei `ersteBis` fehlt die Wertung mit `offen` an freien Tagen.
4. `Heizanlagen.imZeitraum`: `n = 0` gibt der ersten Prüfung das Dreimonatsfenster statt vier Wochen; `1 ≤ n` verlangen oder `none`.
5. `Inspektion.Anlage`: `groessterErzeugerW > summeW` wird nicht abgefangen; `abAlt` vergleicht `summeW` (samt Kälteerzeugern) mit der „Nennwärmeleistung“ der alten Fassung.
6. `Maengel.stilllegungAufzutragen`: `behoben` ohne Zeitpunkt. Ob eine Behebung nach Fristablauf den „fruchtlosen Ablauf“ beseitigt, ist eine Lesart, die nicht genannt wird.
7. Kopf `Heizanlagen.lean`/`Maengel.lean`, „COVID-19-Verwaltungsgesetze hemmen sie nicht“: für Bundesrecht plausibel; ob ein Wiener Landesgesetz 2020 Prüffristen verlängert hat, ist nicht belegt geprüft. Als „nicht geprüft“ kennzeichnen.
8. Die vier neuen Module haben keinen Abschnitt `## Befunde` (AGENTS.md 2, Mindestumfang).

## Ohne Befund

- Alle „…“-Zitate der vier Module finden sich (ohne Rücksicht auf Leerraum) im Gesetzestext bzw. in den zwischengespeicherten Fassungen `LWI4001…`.
- § 25 (`LWI40010926`/`LWI40012106`), § 34 (`LWI40012094`, `13220`, `14762`, `18237`), § 21 bis 24 alt (`LWI40010922` bis `10925`) und § 23a ab 2021 (`LWI40014759`): die Angaben zu Fassungen und Tagen stimmen, ausgenommen K2-2.
- Judikatur wiederholt über `ris_gate.py`: `judikatur --suchworte "Wiener Heizungsanlagengesetz Überprüfung Feuerungsanlage" --entscheidungstexte` mit `--gericht Lvwg`, `Vwgh`, `Vfgh`: je 0 Treffer.

## Erledigung

| Befund | Was geschah |
|---|---|
| K1-1 | `Maengel.hoechstfrist` liefert ohne Überschreitung `nichtErfasst`; Satz `grenzwert_eingehalten` mit 100 und 101. |
| K2-1 | Frage zum Kaminofen auf erste und wiederkehrende Überprüfung beschränkt, außerordentliche als offen; Lesart im Kopf von `Heizanlagen`. |
| K2-2 | Kopf von `Inspektion` berichtigt (über 100 kW zwei Jahre, bei Gas verlängerbar); die Fassung bleibt `nichtModelliert`. |
| K2-3 | Eigener Brennstoff `biogas` (unter 26 kW `offen`, erste Überprüfung umfassend), Satz `biogas_lesart`. |
| K3-1 | Relative Lesart der 20 % im Kopf von `Maengel` mit der Gegenlesart benannt. |
| K3-2 | § 1 Abs 2 und 3 unter „Nicht modelliert“ als Voraussetzung aller Funktionen. |
| K3-3, K4-1, K4-2 | Antworten der Fragen ergänzt. |
| K4-3 | `nachpruefungRechtzeitig` mit offenem Ergebnis über freie Tage. |
| K4-4 | `imZeitraum` mit `n = 0` liefert `none`. |
| K4-5 | Erzeuger größer als die Summe: `unmoeglich`; Bedeutung von `summeW` in `abAlt` genannt. |
| K4-6 | Parameter heißt `behobenBisFristende`. |
| K4-7 | Kopf sagt, dass Wiener Landesrecht zum Frühjahr 2020 nicht geprüft ist. Die Änderung des § 1 durch LGBl. Nr. 20/2020 betrifft Abs 4 (Schutzziel), keine Frist. |
| K4-8 | Abschnitt `## Befunde` in allen vier Modulen. |

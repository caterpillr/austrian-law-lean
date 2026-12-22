# Review: Entschädigungen des Bundes (KGEG, PolBEG, VOEG), 21. 12. 2026

Geprüft: `KGEG/Hoehe`, `KGEG/Anspruch`, `PolBEG/Anspruch`, `PolBEG/Verfahren`, `VOEG/Anspruch`, `VOEG/Sachschaden`, `Fragen/Entschaedigungen`
gegen die RIS-Texte vom 20. 12. 2026 (`ris/kgeg.txt`, `polbeg.txt`, `voeg.txt`). Die Module bauen (geprüft: `PolBEG.Anspruch`,
`Fragen.Entschaedigungen` mit ihren Importen, `--wfail`). Rechtsprechung wird in keiner der Dateien zitiert oder behauptet.
Zahlen und Grenzen stimmen mit dem Text überein: KGEG 17,50/26,00/34,00/43,00 Euro bei 3/24/48/72 Monaten (`mindestens`, `≤` richtig), PolBEG
218 000 Cent strikt (`übersteigt`), VOEG 22 000 Cent, Abzug.
Klasse 1: Fund 1 und 2. Klasse 2: Funde 3 bis 8. Klasse 3: Funde 9 bis 16. Klasse 4: Funde 17 und 18.

## Klasse 1 (falsche Aussage oder falsches Rechtsergebnis)

1. `VOEG/Anspruch.lean`, `entschaedigungsfall`, `fall_braucht_inland`, Modulkopf (Befund und „Nicht modelliert“).
   Zeile im Kopf: „Die Zusatzregeln gelten für die Zahlung, nicht für die Fallauswahl.“ Befund: „Ohne Inlandsschaden gibt es keinen Fall nach
   § 4 Abs 1, auch wenn eine Ziffer zutrifft.“ Das ist für § 4 Abs 3 und Abs 4 falsch. § 4 Abs 3: „Der Fachverband hat im Fall des Abs. 1 Z 1 auch
   dann Entschädigung zu leisten, wenn mit einem Fahrzeug Schäden nicht im Inland verursacht wurden, das Risiko aber als im Inland belegen gilt“.
   § 4 Abs 4: Z 2 auch, „wenn nicht ermittelt werden kann, ob das Fahrzeug … versicherungspflichtig war“. Beides erweitert die Fallauswahl.
   Gegenbeispiel: Z 1, Schaden im Ausland, Risiko im Inland belegen: `entschaedigungsfall` liefert `false`, der Text sagt Entschädigung.
   Ebenso: Z 2 mit unbekannter Versicherungspflicht: Der Eingabewert `imInlandVersicherungspflichtig` kann nicht „unbekannt“ ausdrücken, `false` ergibt
   „kein Fall“. Der Ergebnistyp ist ein `Bool` ohne „nicht modelliert“-Ausgang; das Beispiel „Derselbe Unfall im Ausland ist kein Fall nach § 4 Abs 1“
   ist für Z 1 mit Inlandsrisiko falsch. Ein Eingabefeld, das zwei Bedingungen (Inland, Versicherungspflicht) vermischt, macht es unlösbar.

2. `PolBEG/Verfahren.lean`, `klageMoeglich`, `verzicht_nur_bescheid`, Befund „Der Verzicht trifft nur den Weg über den Bescheid“; Kopf: „ob er auch den
   Weg über drei Monate (Z 2) ausschließt, sagt der Text nicht und ist hier nicht entschieden“. § 9 Abs 1: „Ersatzansprüche nach § 2 können, soweit darauf
   nicht nach Erlassung eines Bescheides gemäß § 8 verzichtet wurde, durch Klage gegen den Bund geltend gemacht werden 1. … oder 2. …“. „darauf“ bezieht
   sich auf die Ersatzansprüche, nicht auf Z 1; der Satzbau spricht dafür, dass der Verzicht den Anspruch auf Klage insgesamt (soweit verzichtet) trifft,
   nicht nur den Weg Z 1. Der Code entscheidet das Gegenteil: `klageMoeglich true true 3 = true`, und ein Satz beweist es. Der Kopf behauptet zugleich,
   es sei nicht entschieden: Widerspruch zwischen Kopf und Code. Verstoß gegen „Offene Lesarten nicht im Code entscheiden“ (`Bool`, kein `.offen`; kein
   Eingabefeld für die Lesart). Zudem ist „soweit“ (Teilverzicht) als `Bool verzichtet` nicht ausdrückbar.

## Klasse 2 (Docstring oder Befund behauptet mehr als bewiesen; Schweigen als Regel gelesen)

3. `PolBEG/Anspruch.lean`, `ersatzAnteil`, `ersatzHundertstel`. Die Reihenfolge „erst gedeckten Teil abziehen, dann Verschuldensquote“
   (`(betrag - gedeckt) * (100 - anteil)`) ist eine Lesart, die weder in „Annahmen (Lesarten)“ steht noch ein Beispiel hat. § 2 Abs 1 Satz 1: Anspruch
   „in dem Umfang, als dieser Schaden nicht durch Versicherung … gedeckt ist“; Abs 2: der Geschädigte „hat diesen [Schaden] verhältnismäßig zu tragen“.
   Die Reihenfolge sagt der Text nicht. Beispiel: Schaden 1 000 Euro, gedeckt 600 Euro, Anteil 50 %. Modell: 200 Euro. Quote zuerst: 500 − 600, also 0;
   oder: gedeckt wird anteilig angerechnet. Die Lesart ist fest verdrahtet (Regel zu offenen Lesarten und Reihenfolge von Abzügen).

4. `PolBEG/Anspruch.lean`, Befund „Der Bund zahlt nie mehr als den ungedeckten Schaden (`ersatz_hoechstens_ungedeckt`)“ und „Ein höherer
   Mitverschuldensanteil senkt den Ersatz nie (`ersatz_fallend`)“. Beide Sätze gelten für den Hilfswert `ersatzAnteil`, nicht für das Ergebnis `ergebnis`
   (dort gibt es zusätzlich `.nachBilligkeit`, `.sachschadenAusgeschlossen`, `.offen`). „Der Bund zahlt“ ist mehr als der Satz beweist (Hundertstel-Cent,
   Hilfsfunktion, ohne Wertung des überwiegenden Interesses). Außerdem sind beide Sätze Einzeiler über `Nat.mul_le_mul_left` der Definition; Anteile über 100
   werden still wie 100 behandelt (Nat-Subtraktion), siehe Fund 10.

5. `VOEG/Sachschaden.lean`, Befund „Der Selbstbehalt wirkt nur nach unten (`selbstbehalt_nie_mehr`)“. Der Befund sagt: „Der Ersatz ist nie größer als der Schaden, und er
   ist bei einem Schaden bis 220 Euro null“. Der Satz `selbstbehalt_nie_mehr` beweist nur `x ≤ b` für `.z3` mit `false`; nicht für Z 4, Z 2, Z 1, Z 5. „Null
   bis 220 Euro“ ist nur als zwei Randwerte in `selbstbehalt_grenze` (22000, 22001) gezeigt, nicht für alle Beträge ≤ 22000. Für Z 1 und Z 5 ist die Aussage
   nicht beweisbar-gleich: dort ist der Ersatz der volle Betrag (kein Abzug).

6. `VOEG/Sachschaden.lean`, `sachschadenCent`, `.z1` und `.z5`: `some betragCent`. Der Kopf gibt zu, dass der Text zur Schwelle schweigt („Die Zahl steht also
   … für das Schweigen des Textes“), und liest das Schweigen trotzdem als Ergebnis „voller Betrag“ (`some`, kein `none` und kein „nicht geregelt“-Ausgang). Das
   ist die Projektregel „Schweigen ist nicht ‚nein‘“ in umgekehrter Richtung: Die Lesart „kein Abzug“ ist naheliegend, aber fest im Code und ohne Beispiel,
   das den Unterschied zeigt. Zudem: Z 5 kann nach § 19 Abs 6 Z 1 nur für Anträge nach dem 22. 12. 2023 angewandt werden (im Kopf von `Anspruch` nur erwähnt,
   in `## Nicht modelliert` fehlt es für Z 5).

7. `VOEG/Sachschaden.lean`, `Gurt.grobFahrlaessig`, `Gurt.haftpflichtGedeckt`, `Gurt.gegenWillen` sowie `VOEG/Anspruch.lean`, `mitfahrerAusgeschlossen`
   (`wusste`). „grob fahrlässig“, „wissen“ und „Haftpflichtansprüche …, die unverzüglich, spätestens nach Mahnung erfüllt werden“ (§ 7 Abs 2 Z 1: eine Prognose) sind
   unbestimmte Rechtsbegriffe bzw. Wertungen; sie sind als `Bool` geführt („Tatsache-Eingabe“ im Kopf). AGENTS 3.2: Unbestimmte Rechtsbegriffe als
   `Wertung`. Folge: `grobFahrlaessig := false` (unklar) liefert bei `kausal := ja` den Anspruch `ja`; mit `.offen` würde das Ergebnis `offen`. Das
   widerspricht „Feststehend schlägt offen“: Ein Ausschluss, der offen ist, kann das Modell nicht ausdrücken.

8. `PolBEG/Verfahren.lean`, `klageMoeglich`, und `Fragen/Entschaedigungen.lean`, `frage_polbeg_klage`. § 9 Abs 1 sagt „können … geltend gemacht werden 1. … oder 2.“,
   nicht „nur“. `klageMoeglich … = false` und die Antwort „Nein, erst nach drei vollendeten Monaten oder nach einem Bescheid“ lesen die Aufzählung als
   abschließend; ob etwa die Klage nach § 10 AHG/Amtshaftung oder die Fristverlängerung nach § 7 Abs 2 die Lage ändern, ist nicht geprüft. Dazu Drei-Monats-Zählung
   „vollendete Monate seit Einlangen“ bei § 7 Abs 2 (Antrag gilt als am Tag der Verständigung eingebracht) nicht verbunden. Die Aussage „Nein“ sollte für den
   modellierten Weg gelten, nicht allgemein; die Frage sagt „Kann ich schon klagen?“ ohne Einschränkung.

## Klasse 3 (fehlendes Beispiel, schwache Grenze, Namen)

9. `VOEG/Anspruch.lean`, `mitfahrerAusgeschlossen`, `mitfahrer_nur_z1_z3`, `mitfahrer_wissen_noetig`, `Fragen`, `frage_voeg_mitfahrer`. Der Parameter `z1OderZ3` ist ein vom
   Aufrufer gesetztes Bool, nicht aus `Unfall` abgeleitet (`keinVertrag || ohneWillen`). Und `wusste` ist ein einziges Bool ohne Bezug darauf, *was* gewusst wurde:
   Wer weiß, dass der Fahrer betrunken war (nicht Z 1 oder Z 3), aber nicht, dass Z 1 zutraf, ist mit `wusste := true` ausgeschlossen. Der Text: „wenn sie wussten, dass
   auf das Fahrzeug die Voraussetzungen des Abs. 1 Z 1 oder 3 zutrafen“ (Wissen bezieht sich auf die Voraussetzungen). Die zwei Sätze entfalten die Definition
   (`simp`), sind aber nicht als „ausgewiesen“ gekennzeichnet (nur `mitfahrer_nur_z1_z3` hat das Wort, `mitfahrer_wissen_noetig` nicht, steht aber im Befund). Die Frage
   `frage_voeg_mitfahrer` beweist `true && true && true = true`; sie prüft keine Eigenschaft des Modells. Es fehlt ein Beispiel mit Ausgang `false`.

10. `PolBEG/Anspruch.lean`, `Verschulden.anteil`, `ersatzAnteil`. `anteil p` mit `p > 100` und `gedecktCent > betragCent` werden still über Nat-Subtraktion zu 0
    (`100 - p = 0`, `betrag - gedeckt = 0`). AGENTS: „Unmögliche Eingaben … fängt das Modell ab, statt still ein Ergebnis zu liefern“. `anteil 150` ergibt Ersatz 0, kein Fehler.
    Der Befund nennt die Deckung > Schaden (dann null), nicht aber den Anteil > 100.

11. `PolBEG/Anspruch.lean`/`PolBEG/Verfahren.lean`, Einheiten. `Anspruch.ersatzHundertstel` liefert Hundertstel-Cent; `Verfahren.gutachtenNoetig` erwartet Cent (218 000). Keine Brücke
    (kein `ersatz / 100`), nicht einmal ein Hinweis in `Verfahren`. Wer `gutachtenNoetig (ersatzHundertstel s)` schreibt, ist um den Faktor 100 daneben. Zudem wird die
    „Schadloshaltung, die zuerkannt werden soll“ nicht aus `Anspruch` gerechnet; Kopf und Satz stehen nebeneinander.

12. `PolBEG/Anspruch.lean`, `Schaden.ausBundesZwang : Bool`. Das Feld bündelt § 1 vollständig (Zwangsbefugnis, Waffengebrauchsgesetz-Maßnahme, Unmittelbarkeit, Vollziehungsbereich
    Bund, nicht durch „rechtswidriges Verhalten“ ausgelöst). „Rechtswidrig“ und „unmittelbar“ sind Wertungen; Sammel-Bool statt Wertung je Merkmal (AGENTS: „Eine Wertung
    steht je Merkmal des Gesetzes, nicht als Sammelwertung“). Der Kopf nennt es „Tatsachen“. Zudem fehlt der Fall „§ 2 Abs 1: weder Körperverletzung noch Sachbeschädigung“
    (Feld `personenschaden : Bool` zwingt zu einem von beiden), und § 2 Abs 3 (Angehörige fremder Staaten) ist „nicht modelliert“, aber `ergebnis` gibt dann `.ersatz` aus.

13. `VOEG/Sachschaden.lean`, `Fall` und `sachschadenCent`. `Fall` ist ein einzelner Konstruktor, `Anspruch.Unfall` erlaubt mehrere Ziffern zugleich (Z 2 und Z 3 etwa). Keine Regel,
    welche Ziffer gilt, wenn mehrere zutreffen. Außerdem steht `none` hier für „kein Ersatz“ (der Text „nur dann zu ersetzen, wenn“ ist eine notwendige Bedingung, also „nein“),
    während `none` im Projekt sonst „weiß das Modell nicht“ heißt; Befund und Kopf sagen „none (nicht zu ersetzen), nicht 0 Euro“. Ein eigener Konstruktor wäre klarer. Das Feld
    `todOderSchwereVerletzung : Bool` fasst „schwere Körperverletzung im Sinn des § 84 Abs 1 StGB“ (Rechtsbegriff) in ein Bool.

14. Fehlende Beispiele (Nicht-Leerheit der Ausgänge): `VOEG/Sachschaden`: kein Beispiel mit `gurtAnspruchW = ja`; kein Beispiel für `.z2` mit `true` (Abzug), `.z1`, `.z3`, `.z5`.
    `PolBEG/Anspruch`: kein Beispiel für `.keinBundesZwang`; `.offen` und `.sachschadenAusgeschlossen` nur als Satz, nicht als Beispiel. `VOEG/Anspruch`: kein Beispiel für
    `mitfahrerAusgeschlossen = false`. `KGEG/Hoehe`: `gebuehrtIm` nur mit `some 105`, kein Beispiel mit `none` (lebt noch) und kein Beispiel mit Antrag und Tod im selben Monat.

15. `KGEG/Hoehe.lean`, Befunde „Der Betrag steigt nie mit kürzerer Dauer (`monatsbetrag_monoton`)“. Der Titel ist gleichwertig zum Satz, aber umständlich formuliert („steigt nie mit kürzerer Dauer“ statt „sinkt nie mit längerer Dauer“; Lesbarkeit). Bezug nur bei Antragsmonat bis Sterbemonat („nur von … bis“) ist als Allsatz nicht bewiesen: `bezug_grenzen`
    sind vier Zahlenfälle, der Befund sagt „nur“ (Notwendigkeit), das Beispiel zeigt Randwerte. Eine Quantifizierung über `monat` fehlt.

16. `Fragen/Entschaedigungen.lean`, `frage_kgeg_zwei_jahre`: Antwort „Ja, 26,00 Euro im Monat …, zwölfmal im Jahr“. Der Satz beweist nur 2600 Cent; „zwölfmal“ steht in `jahresbetragCent`, nicht
    im Satz. „Bekomme ich monatlich 26 Euro?“ ignoriert den Antrag (§ 15 Abs 1: „Leistungen … sind durch Antrag geltend zu machen“; § 5: Beginn mit dem Antragsmonat); der Kopf von `Anspruch`
    nennt § 15 Abs 1 Satz 1 nicht in `## Nicht modelliert` (nur Satz 2, Abs 3, 4). `frage_kgeg_zwei_monate`: Antwort beginnt mit „Offen“, das Ergebnis heißt `nichtGeregelt`
    (eine andere Bezeichnung als `.offen` im selben Typ); das ist verwirrend, weil `Ergebnis.offen` den offenen § 2 meint. Der Titel der Frage 3 „Hat … zuerkannt“ ist keine Frage.

## Klasse 4 (kosmetisch)

17. `PolBEG/Anspruch.lean`: Docstring von `nichtBestimmbar_ist_halb` („Die Wertung ‚nicht bestimmbar‘“) meint keine `Wertung`; das Beispiel „Beispielschaden … ohne überwiegendes
    Interesse“ benennt `nein` als „ohne“. Modultabelle nennt `nichtBestimmbar_ist_halb` als Schlüsselsatz, obwohl er nur `rfl` ist und nicht als „ausgewiesen“ gekennzeichnet ist (AGENTS: nicht als Schlüsselsatz).
    Gleiches `VOEG/Sachschaden`: `z2_ohne_tod_nie` (`rfl`) als Schlüsselsatz. `KGEG/Anspruch.lean`: `ein_grund_genuegt` ohne Allquantor über die anderen Felder ist korrekt, aber der Befund
    „drei Gründe alternativ“ prüft nur Z 2.

18. `VOEG/Anspruch.lean`: Der Kopfsatz „§ 4 Abs 1 Z 3 und Z 1 im Mitfahrerfall:“ ist als Überschrift missverständlich (gemeint ist: Abs 5 nennt nur Z 1 und Z 3). Der Docstring von
    `Unfall.imInlandVersicherungspflichtig` vermischt zwei Voraussetzungen (siehe Fund 1).

Geprüft und in Ordnung befunden: Beträge und Schwellen KGEG § 4 Abs 1 (Monate 3/24/48/72, inklusive Grenzen, Cent), § 5 Antragsmonat/Sterbemonat inklusive;
PolBEG § 8 Abs 2 (strikt „übersteigt“, 2 180 Euro = 218 000 Cent); VOEG § 4 Abs 6 (220 Euro = 22 000 Cent, Abzug nicht negativ, Z 2 notwendige Bedingung);
keine `Wertung`-Voreinstellung (`Lebenslauf` und `Schaden` ohne Defaults); `leistungsErgebnis` und `ergebnis` und `gurtAnspruchW` werten feststehende Ausschlüsse vor `offen` aus.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 (VOEG Inland, Abs 3 und 4) | `VOEG/Anspruch.lean`: `Unfall` trennt `imInland`, `versicherungspflichtig`, `versicherungspflichtUnbekannt`, `risikoImInland`; `entschaedigungsfall` bildet die drei Wege ab; Sätze `abs3_risiko_inland`, `abs4_unbekannt`, `fall_braucht_ziffer`; Beispiel im Ausland mit Risiko-Inland. |
| 2 (PolBEG Verzicht) | `PolBEG/Verfahren.lean`: der Verzicht ist nicht mehr eingegeben; `klageMoeglichOhneVerzicht` gilt nur ohne Verzicht, die Verzichtsfrage steht unter „Nicht modelliert“ als offen. |
| 3 (Reihenfolge Deckung und Quote) | `PolBEG/Anspruch.lean`: Lesart im Kopf; `ersatzQuoteZuerst` als andere Lesart; `reihenfolge_beispiel` zeigt 200 Euro gegen 0. |
| 4 (Befund „nie mehr“ nur für Hilfsfunktion) | Befunde nennen `ersatzAnteil`; Ergebnisse bleiben in `ergebnis`. |
| 5 (Selbstbehalt Befund, nur Z 3) | `VOEG/Sachschaden.lean`: `selbstbehalt_nie_mehr_z3` und `_z4`; `selbstbehalt_null` für alle Beträge bis 22 000 Cent. |
| 6 (Z 1 und Z 5 als `some`) | Lesart im Kopf und in der Definition; Z 5 und § 19 Abs 6 unter „Nicht modelliert“. |
| 7 (Wertungen als Bool) | `VOEG/Sachschaden.lean`: `Gurt` mit Wertungen für Haftpflicht, grobe Fahrlässigkeit, Wille und Kausalität; `gurtAusschlussW` mit Kleene-Verknüpfung; `VOEG/Anspruch.lean`: `mitfahrerAusschlussW` mit Wertung für das Wissen. |
| 8 (PolBEG „nur“ statt „können“) | Lesart der Aufzählung als abschließend im Kopf; Frage auf den modellierten Weg beschränkt. |
| 9 (Mitfahrer, Wissen und Beispiele) | `mitfahrerAusschlussW` leitet Z 1 und Z 3 aus `Unfall` ab; Beispiele mit `ja`, `nein`, Wissen. |
| 10 (Anteil über 100) | `gueltig` und `Ergebnis.eingabeUnmoeglich`; Beispiel `anteil 150`. |
| 11 (Einheiten Hundertstel und Cent) | `gutachtenNoetigHundertstel` mit exakter Umrechnung (21 800 000); Satz `gutachten_hundertstel_grenze`. |
| 12 (Sammel-Bool § 1, Schadensart) | `Schaden` mit `zwangImBundesVollzug`, Wertungen `unmittelbar`, `rechtswidrigAusgeloest`, `fremderStaatAusgeschlossen`; `Schadensart` mit `sonstig`. |
| 13 (`Fall` und `none`) | `Sachersatz` mit `betrag`, `nichtZuErsetzen`, `offen`; Z 2 mit Wertung; Ziffer als Lesart (die aufrufende Stelle wählt sie). |
| 14 (fehlende Beispiele) | Beispiele für alle Ausgänge in `PolBEG/Anspruch`, `VOEG/Sachschaden`, `VOEG/Anspruch`, `KGEG/Hoehe` (`bezug_genau`, `gebuehrtIm` mit `none`). |
| 15 (Bezug nur Randfälle) | `bezug_genau` als Äquivalenz für alle Monate; Befund angepasst. |
| 16 (Fragen) | `Fragen/Entschaedigungen.lean`: Antrag als Voraussetzung genannt, Frage 4 auf den modellierten Weg beschränkt, Frage 6 mit Ausschlussgrund „ja“ formuliert; § 15 Abs 1 Satz 1 unter „Nicht modelliert“. |
| 17 (Kosmetik) | `nichtBestimmbar_ist_halb` als ausgewiesen gekennzeichnet und aus der Modultabelle genommen; Docstrings angepasst. |
| 18 (Kopfsatz VOEG) | Kopf umformuliert; Docstring von `imInland` ist aufgetrennt. |

Offen bleiben: Verzicht nach dem Bescheid (PolBEG § 9 Abs 1), Reihenfolge von Deckung und Quote (PolBEG § 2 Abs 2, Lesart), Verjährungen (PolBEG § 5, VOEG § 5 Abs 6 ff) und Übergangsfassungen (VOEG § 19 Abs 6). Die Reviewer-Sätze wurden nach den Änderungen neu gebaut (`PolBEG.Anspruch`, `PolBEG.Verfahren`, `VOEG.Anspruch`, `VOEG.Sachschaden`, `KGEG.Hoehe`, `KGEG.Anspruch`, `Fragen.Entschaedigungen`).

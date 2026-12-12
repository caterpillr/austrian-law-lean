# Semantisches Review vom 12. Dezember 2026: ASVG Unfallversicherungsbeitrag, Allaussagen und Fragen

Reviewer: ein weiteres KI-Modell, unabhängig vom Autor. Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md` und `AGENTS.md` Abschnitt 3.

## Gegenstand

* `AustrianLawLean/ASVG/Unfallversicherungsbeitrag.lean`: neuer Abschnitt „Allaussagen über alle Beitragsgrundlagen (Vertiefung)“ (Zeilen 163 bis 247:
  `dienstgeber_monoton`, `dienstgeber_mindestens_selbstaendig_gdw`, `dienstgeber_monat_hoechstens`, `aufwerten_monoton`, `selbstaendig2027_gleich_gdw`,
  `selbstaendig2027_schritt`, `selbstaendig_jahr_hoechstens`, drei `example`) und der neue Punkt in `## Befunde` (Zeilen 58 bis 65).
* `AustrianLawLean/Fragen/Unfallversicherung.lean`: neuer Abschnitt „Beitrag zur Unfallversicherung“ (`frage_dienstgeberbeitrag`, `frage_hoechstbeitrag`,
  `frage_teiljahr`) und der neue Import.
* Zum Verständnis gelesen: `AustrianLawLean/ASVG/Beitragsgrundlage.lean` (`beitrag`, `uv`, `Entgelt`, `beitragsgrundlage`, `beitragsgrundlageMonat`, `hbgTag2026`,
  Kopf mit `## Nicht modelliert`).

## Prüfumfang

* RIS (4 Abrufe über das Gate): ASVG § 51 (`NOR40264337`, geltende Fassung), § 54 (`NOR40174282`), § 74 in der Fassung vom 1. 6. 2005 (`NOR40060916`, wegen des
  Bezugs von VwGH 2004/08/0180 auf einen „Jahresbeitrag“), § 108a (`NOR40114513`). Die Zitate von § 51 Abs 1 Z 2 und Abs 3 im Kopf stehen wörtlich im RIS.
* Lean: `lake build AustrianLawLean.ASVG.Unfallversicherungsbeitrag AustrianLawLean.Fragen.Unfallversicherung --wfail` grün (22 Jobs).
* Handrechnung aller Zahlen und Grenzen: 1 295 · 1 000 / 110 = 117 727,27 → 117 728 Cent (scharf, beide Seiten in `dienstgeber_ab`); min(e, 693 000) · 110 / 10 000 = 7 623
  genau ab 693 000 (692 999 ergibt 7 622); (1 295 · az + 500) / 1 000 = 1 295 genau für az ∈ [999,61; 1 000,39), also az = 1 000; 1 295 · 1 030 = 1 333 850 → 1 334 Cent,
  mal 12 = 16 008; 7 · 1 295 = 9 065; 12 · 1 295 = 15 540.

## Gesamturteil

Die neuen Sätze sind richtig herum: `dienstgeber_monoton` (`≤`, „steigt nie ab“), die beiden „genau dann“-Sätze sind scharf, und jede Grenze ist auf beiden Seiten mit einem
Beispiel belegt (117 727/117 728 in `dienstgeber_ab`; 692 999/693 000/900 000; Aufwertungszahl 999/1 000/1 001; 7 und 12 Monate). Die Rundungsannahmen sind im
Abschnittskopf und im Befund genannt. Die Probleme liegen in den Fragen: Eine Antwort widerspricht § 54 Abs 1 ASVG (Sonderbeiträge), eine andere trägt ihr „Nein“
nicht im Lean-Satz, und die Ausnahme des § 51 Abs 6 ASVG (Lehrlinge, ab 60) fehlt im Modul, obwohl die neuen Allaussagen und Fragen den Dienstgeberbeitrag
uneingeschränkt nennen.

**Funde: Klasse 1: 0, Klasse 2: 1, Klasse 3: 2, Klasse 4: 4.**

## Klasse 1: Verdrehte Ungleichungen, falsche Rundungsrichtung

Keine.

## Klasse 2: Direkte sachliche Widersprüche

**1. `frage_hoechstbeitrag`: „Nein“ zu „im Monat über 76,23 Euro“ widerspricht § 54 Abs 1 ASVG (Sonderbeiträge)**
(`AustrianLawLean/Fragen/Unfallversicherung.lean`, Zeilen 100 bis 111, `frage_hoechstbeitrag`; Grundlage `dienstgeber_monat_hoechstens`,
`AustrianLawLean/ASVG/Unfallversicherungsbeitrag.lean`, Zeilen 183 bis 194)

* *Behauptung:* Frage „Kann der Unfallversicherungsbeitrag meines Dienstgebers im Monat über 76,23 Euro steigen?“, Antwort „Nein (2026)“.
* *Rechtstext:* § 54 Abs 1 ASVG (`NOR40174282`): „Von den Sonderzahlungen nach § 49 Abs. 2 sind in der Kranken-, Unfall- und Pensionsversicherung Sonderbeiträge mit dem
  gleichen Hundertsatz wie für sonstige Bezüge nach § 49 Abs. 1 zu entrichten; hiebei sind die in einem Kalenderjahr fällig werdenden Sonderzahlungen bis zum 60fachen
  Betrag der […] Höchstbeitragsgrundlage (§ 45 Abs. 1) […] zu berücksichtigen.“ Abs 3: die Aufteilung nach §§ 51 bis 53 gilt entsprechend, also trägt der Dienstgeber
  auch den Unfall-Sonderbeitrag zur Gänze.
* *Tatsächlich bewiesen:* `dienstgeber_monat_hoechstens` quantifiziert über jedes `Entgelt e`, also auch über `e.sonderzahlung`; der Satz gilt aber nur, weil
  `ASVG.Beitragsgrundlage.beitragsgrundlage` das Feld `sonderzahlung` nicht liest (§ 54 steht in `ASVG/Beitragsgrundlage.lean` unter `## Nicht modelliert`). Der
  Docstring des Satzes sagt richtig „bei jedem laufenden Entgelt“; die Frage macht daraus „im Monat“ und die Antwort „Nein“.
* *Gegenbeispiel:* Dienstnehmer mit 20 000 Euro im Monat (der Fall der Frage) und einem 14. Bezug von 20 000 Euro im Juni 2026: Im Juni zahlt der Dienstgeber 76,23 Euro
  allgemeinen Beitrag und 1,1 % von min(20 000; 60 · 231 = 13 860) Euro = 152,46 Euro Sonderbeitrag zur Unfallversicherung, zusammen 228,69 Euro. Auch bei 3 000 Euro
  mit 14 Bezügen sind es in einem Sonderzahlungsmonat 66 Euro statt 33 Euro (betrifft sinngemäß `frage_dienstgeberbeitrag`, die „33 Euro“ ohne Einschränkung nennt).
* *Vorschlag:* Frage auf den allgemeinen Beitrag aus dem laufenden Entgelt einschränken („aus dem laufenden Monatsentgelt“) und in der Antwort sagen, dass auf
  Sonderzahlungen nach § 54 Abs 1 zusätzlich Sonderbeiträge mit 1,1 % anfallen (im Kalenderjahr bis zum 60fachen der täglichen Höchstbeitragsgrundlage, 13 860 Euro, also
  höchstens 152,46 Euro), die das Modell nicht rechnet. § 54 Abs 1 als Zitat in den Kopf und unter `## Nicht modelliert` von `ASVG/Unfallversicherungsbeitrag.lean`
  aufnehmen. Derselbe Mangel steht schon im älteren Befund „höchstens 76,23 Euro im Monat (`dienstgeber_hoechst`)“ (Zeilen 50 bis 53), dort ebenfalls „aus dem laufenden
  Entgelt“ ergänzen.

## Klasse 3: Überzogene Behauptungen, nicht mitbewiesene Teile

**2. § 51 Abs 6 ASVG fehlt: Für Lehrlinge und Personen ab 60 zahlt nicht der Dienstgeber**
(`AustrianLawLean/ASVG/Unfallversicherungsbeitrag.lean`: `dienstgeber` und Befundpunkt Zeilen 58 bis 65, `dienstgeber_mindestens_selbstaendig_gdw`;
`AustrianLawLean/Fragen/Unfallversicherung.lean`: `frage_dienstgeberbeitrag`, Zeilen 89 bis 98)

* *Behauptung:* „Nach § 51 Abs 3 ASVG zahlt den Unfallversicherungsbeitrag zur Gänze der Dienstgeber; er beträgt 1,1 % der Beitragsgrundlage, bei 3 000 Euro also
  33 Euro“; „Bei 1 177,28 Euro und mehr zahlt der Dienstgeber mindestens so viel wie ein Selbständiger“; Befund „Für jede Beitragsgrundlage … erreicht [der
  Dienstgeberbeitrag] den Betrag der Selbständigen genau ab 1 177,28 Euro“.
* *Rechtstext:* § 51 Abs 6 ASVG (`NOR40264337`): „Abweichend von Abs. 3 Einleitung ist für Lehrlinge für die Dauer des gesamten Lehrverhältnisses sowie für Personen, die
  das 60. Lebensjahr vollendet haben, der allgemeine Beitrag zur Unfallversicherung aus Mitteln der Unfallversicherung zu zahlen.“
* *Modell:* `dienstgeber` rechnet für jeden Dienstnehmer 1,1 %. `ASVG/Beitragsgrundlage.lean` nennt Abs 6 unter `## Nicht modelliert` („nicht die Unfallversicherung
  nach Abs 6“), `ASVG/Unfallversicherungsbeitrag.lean` nicht; dessen `## Nicht modelliert` zählt nur Absätze des § 74 auf.
* *Gegenbeispiel:* Dienstnehmerin, 61 Jahre, 3 000 Euro: Der Dienstgeber zahlt keinen Unfallversicherungsbeitrag (die Unfallversicherung trägt ihn), nicht 33 Euro;
  bei 1 177,28 Euro zahlt er also nicht „mindestens so viel wie ein Selbständiger“. Das „Nein“ für den Dienstnehmer bleibt richtig (auch nach Abs 6 zahlt er nichts).
* *Vorschlag:* § 51 Abs 6 im Kopf zitieren und unter `## Nicht modelliert` nennen; im Befundpunkt und in `frage_dienstgeberbeitrag` „außer für Lehrlinge und ab dem
  vollendeten 60. Lebensjahr (§ 51 Abs 6: aus Mitteln der Unfallversicherung)“ ergänzen. Besser: `dienstgeber` um einen Parameter (Lehrling oder 60 vollendet) erweitern,
  der 0 liefert, mit Beispiel auf beiden Seiten (59 und 60 Jahre).

**3. `frage_dienstgeberbeitrag`: Das „Nein“ der Antwort steht nicht im Lean-Satz**
(`AustrianLawLean/Fragen/Unfallversicherung.lean`, Zeilen 89 bis 98)

* *Behauptung:* Frage „Muss ich selbst etwas zur Unfallversicherung zahlen?“, Antwort „Nein“.
* *Tatsächlich bewiesen:* `dienstgeber 300000 = 3300 ∧ ∀ bgl, selbstaendig2026 ≤ dienstgeber bgl ↔ 117728 ≤ bgl`: nur Betrag und Vergleichsgrenze des
  Dienstgeberbeitrags. Einen Beitragsteil des Dienstnehmers zur Unfallversicherung gibt es im Modell nicht; das „Nein“ stützt sich allein auf das Zitat von § 51 Abs 3
  im Kopf. Die Antwort ist nach dem Wortlaut richtig, aber die eigentliche Frage ist nicht formalisiert, und der zweite Teil des Satzes beantwortet eine Frage, die
  nicht gestellt ist.
* *Vorschlag:* In `ASVG/Unfallversicherungsbeitrag.lean` den Beitragsteil des Versicherten ausdrücklich machen (etwa `dienstnehmer (bgl : Nat) : Nat := 0` mit
  Docstring „§ 51 Abs 3: mit Ausnahme des Beitrages zur Unfallversicherung, der zur Gänze vom Dienstgeber zu zahlen ist“, oder eine Tragungsfunktion wie
  `ASVG.Beitragsgrundlage.pvTragung2027`, deren Versichertenanteil plus Dienstgeberanteil den Beitrag ergibt) und `dienstnehmer 300000 = 0` in die Frage aufnehmen. Den
  Satzteil zu 1 177,28 Euro aus der Frage nehmen oder die Frage um den Vergleich ergänzen.

## Klasse 4: Kleinere Unschärfen

**4. `selbstaendig2027_schritt`: „Bei jeder Aufwertungszahl“, der Satz verlangt aber `1000 ≤ az`; das Maximum 2 Cent ist nicht vorgeführt**
(`AustrianLawLean/ASVG/Unfallversicherungsbeitrag.lean`, Zeilen 227 bis 233)

* Der Docstring sagt „Bei jeder Aufwertungszahl steigt der Betrag 2027 je Tausendstel höchstens um 2 Cent“ und knüpft nur den zweiten Teil an „sofern die
  Aufwertungszahl mindestens 1,000 beträgt“; die Hypothese `h : 1000 ≤ az` gilt im Satz für beide Konjunkte. (Der erste Teil gilt mathematisch für jedes `az`, ist aber
  so nicht bewiesen.) Wegen § 108a Abs 1 letzter Satz ist die Einschränkung sachlich harmlos, die Prosa sollte sie trotzdem für beide Teile nennen oder der erste Teil
  ohne `h` bewiesen werden.
* Dass die Schranke 2 scharf ist, zeigt kein Beispiel: Das vorhandene Beispiel (1 000 → 1 001) wächst um 1 Cent. Vorschlag: `selbstaendig2027 1002 = 1298` neben
  `selbstaendig2027 1001 = 1296` (Schritt genau 2 Cent; nachgerechnet: 1 295 · 1 002 + 500 = 1 298 090).

**5. Die Untergrenze `1000 ≤ az` und die Tausendstel stützen sich auf § 108a Abs 1, der im Kopf nicht zitiert ist**
(`AustrianLawLean/ASVG/Unfallversicherungsbeitrag.lean`, `selbstaendig2027_gleich_gdw`, Beispiel Zeile 224, `selbstaendig2027_monoton`, `selbstaendig2027_schritt`)

* Der Docstring des Beispiels nennt 0,999 „Abwertung, kein Fall des Gesetzes“; das stimmt, steht aber nur in § 108a Abs 1 ASVG (`NOR40114513`): „Die Aufwertungszahl ist
  auf drei Dezimalstellen zu runden; sie darf den Wert 1 nicht unterschreiten.“ Vorschlag: diesen Satz im Kopf zitieren und in den Docstrings von `selbstaendig2027` und
  `selbstaendig2027_gleich_gdw` darauf verweisen. Dann folgt aus `selbstaendig2027_gleich_gdw` zusammen mit `selbstaendig2027_monoton` auch in Worten: Der Betrag 2027
  ist bei jeder zulässigen Aufwertungszahl außer 1,000 höher als 2026.

**6. Die genauen Grenzen hängen an der Rundungsannahme 3; die Docstrings der Einzelsätze sagen nur „im Modell“**
(`dienstgeber_mindestens_selbstaendig_gdw`, `dienstgeber_monat_hoechstens`)

* Bei kaufmännischer Rundung statt Abrundung läge die Grenze gegen den Betrag der Selbständigen bei 1 176,82 Euro (117 682 · 110 + 5 000 ≥ 12 950 000), die Grenze für
  76,23 Euro bei 6 929,55 Euro statt 6 930 Euro. Der Abschnittskopf und der Befund nennen Annahme 3; `dienstgeber_mindestens_selbstaendig_gdw` sagt es ausdrücklich,
  `dienstgeber_monat_hoechstens` nur mit „im Modell“. Vorschlag: auch dort „(Beitrag abgerundet, Annahme 3)“ ergänzen. Bei exakter Rechnung ohne Rundung sind beide
  Grenzen dieselben wie im Modell (1 177,2727… und 6 930 Euro), das ließe sich im Befund als Rechtfertigung der Grenzen angeben.

**7. Kleinigkeiten in den Fragen**
(`AustrianLawLean/Fragen/Unfallversicherung.lean`)

* Der Dateikopf (Zeile 9) sagt „Beispielfragen an die Module von AP 82“; der neue Abschnitt fragt `ASVG.Unfallversicherungsbeitrag` ab, das nicht zu AP 82 gehört.
* `frage_dienstgeberbeitrag`: „ich verdiene 3 000 Euro“ wird als Beitragsgrundlage 3 000 Euro gerechnet (`dienstgeber 300000`, nicht über
  `ASVG.Beitragsgrundlage.beitragsgrundlageMonat`); das setzt voraus, dass das ganze Monatsentgelt laufendes Entgelt nach § 49 Abs 1 ist. Der Zusatz „die Rundung auf
  Cent ist Annahme“ ist bei 33 Euro gegenstandslos (1,1 % von 3 000 Euro geht auf). Vorschlag: „laufendes Monatsentgelt“ statt „verdiene“.
* `frage_hoechstbeitrag`: „Höchstbeitragsgrundlage von 6 930 Euro im Monat (§ 45 ASVG)“: § 45 Abs 1 und § 108 Abs 3 legen einen Tagesbetrag fest (231 Euro); 6 930 Euro
  ist das 30fache für einen vollen Beitragsmonat (§ 45 Abs 1 Satz 3). Vorschlag: „231 Euro je Kalendertag, bei vollem Monat 30 Tage, also 6 930 Euro“.

## Geprüft und in Ordnung

* `dienstgeber_monoton`: Richtung stimmt (`bgl ≤ bgl' → dienstgeber bgl ≤ dienstgeber bgl'`, „steigt nie ab“, schwach monoton).
* `dienstgeber_mindestens_selbstaendig_gdw`: scharf, beide Seiten in `dienstgeber_ab` (1 177,27 Euro → 12,94 Euro; 1 177,28 Euro → 12,95 Euro).
* `dienstgeber_monat_hoechstens`: beide Konjunkte richtig, Grenze 6 930 Euro scharf, Beispiel mit 6 929,99/6 930/9 000 Euro deckt beide Seiten.
* `aufwerten_monoton`: in beiden Argumenten, wie behauptet.
* `selbstaendig2027_gleich_gdw` und Beispiel: 0,999 → 12,94; 1,000 → 12,95; 1,001 → 12,96 Euro nachgerechnet.
* `selbstaendig_jahr_hoechstens` und `frage_teiljahr`: 7 · 12,95 = 90,65 Euro, 12 · 12,95 = 155,40 Euro, Gleichheit genau bei 12 Monaten; die Hypothese `m ≤ 12` steht im
  Docstring. Die Berufung auf VwGH 2004/08/0180 ist tragfähig: Schon die Fassung von 2005 (`NOR40060916`) nannte einen Betrag „für den Kalendermonat“, der VwGH-Satz betrifft
  also dieselbe Regelungstechnik.
* Beispiel mit Aufwertungszahl 1,030: 1 295 · 1,030 = 1 333,85 → 13,34 Euro, Jahr 160,08 Euro; als Parameter gekennzeichnet.

Keine Rechtsauskunft. Siehe README.

## Erledigung

| Fund | Erledigung |
|---|---|
| Klasse 2: `frage_hoechstbeitrag`, `frage_dienstgeberbeitrag`, Befund „höchstens 76,23 Euro im Monat“ ohne § 54 ASVG | Fragen und Befunde auf das laufende Entgelt ohne Sonderzahlung beschränkt, § 54 in `## Nicht modelliert` aufgenommen, Docstring von `dienstgeber_monat_hoechstens` nennt die Einschränkung. |
| Klasse 3: § 51 Abs 6 fehlt | In `## Nicht modelliert` aufgenommen; Antwort der Frage nennt die Ausnahme. |
| Klasse 3: „Nein“ nicht im Lean-Satz | Die Antwort sagt ausdrücklich, dass diese Aussage nur im Gesetzestext steht. |
| Klasse 4: `selbstaendig2027_schritt` | Docstring „ab 1,000 (§ 108a Abs 1)“, Beispiel 1002 → 1298 ergänzt; § 108a in `## Nicht modelliert` genannt. |
| Klasse 4: Kopf „AP 82“, „verdiene“, 6 930 Euro | Kopf, Wortwahl und Erklärung (30 Tage zu 231 Euro) angepasst. |
| Klasse 4: Rundungsannahme 3 im Docstring | In `dienstgeber_monat_hoechstens` genannt. |

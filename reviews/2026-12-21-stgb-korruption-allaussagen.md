# Review: StGB Korruption, Allaussagen (§§ 304 bis 309 StGB), 21. 12. 2026

Geprüft: `AustrianLawLean/StGB/KorruptionAllaussagen.lean` (Modul `StGB.KorruptionAllaussagen`) und `AustrianLawLean/Fragen/KorruptionAllaussagen.lean` gegen `AustrianLawLean/StGB/Korruption.lean` und den Gesetzestext (Wortlaut im Kopf von `Korruption.lean`, Rechtssatz RS0096174 aus dem RIS geholt). Kein Commit-Bezug. Methode: `.agents/skills/semantische-pruefung/SKILL.md`, Regeln aus AGENTS.md Abschnitt 3.

Klassen: 1 = Modell oder Satz falsch; 2 = Gate oder Befund bricht, Aussage unwahr; 3 = Prosa sagt mehr oder anderes als Satz oder Modell; 4 = Kosmetik, Nachziehen.

Bau: `lake build AustrianLawLean.StGB.KorruptionAllaussagen AustrianLawLean.Fragen.KorruptionAllaussagen --wfail` läuft grün. Zusätzlich `tools/zitate.py` (ein Fehlzitat, F2) und `tools/hinweise.py --nur-fehler` (0 Fehler).

## Ergebnis in Kürze

Klasse 1: keine. Alle Staffel-Zahlen von `StGB.Korruption.staffelPflichtwidrig`, `staffelPflichtgemaess`, `staffelIntervention` stimmen mit dem Wortlaut. Die Sätze beweisen, was ihre Namen sagen (Ausnahmen: F5, F6). Die Konsistenzsätze sind für die richtigen Staffeln behauptet. Die Aussage zu RS0096174 ist im Kern gedeckt. Mehrere Funde der Klassen 2 und 3 betreffen Docstrings und den Dateikopf.

## (2) Gegenprüfung der Staffel-Zahlen gegen den Gesetzestext

| Norm | Wortlaut (Kopf `Korruption.lean`) | Staffel im Modell | Ergebnis |
|---|---|---|---|
| § 304 Abs 1 und 2 | bis 3 J; über 3.000: 6 M bis 5 J; über 50.000: 1 bis 10 J; über 300 000: 1 bis 15 J | `staffelPflichtwidrig` = (0,36), (6,60), (12,120), (12,180) | stimmt |
| § 307 Abs 1 und 2 | wie § 304 | dieselbe Staffel | stimmt |
| § 305 Abs 1 und 3 | bis 2 J; über 3.000: bis 3 J; über 50.000: 6 M bis 5 J; über 300 000: 1 bis 10 J | `staffelPflichtgemaess` = (0,24), (0,36), (6,60), (12,120) | stimmt |
| § 306 Abs 1 und 2, § 307a Abs 1 und 2, § 307b Abs 1 und 2 | wie § 305 | dieselbe Staffel | stimmt |
| § 308 Abs 1 und 3 | bis 2 J; über 3.000: bis 3 J; über 50.000: 6 M bis 5 J; keine Stufe darüber | `staffelIntervention` = (0,24), (0,36), (6,60), `none` | stimmt |
| § 309 Abs 1 und 3 | wie § 308 | dieselbe Staffel | stimmt |

Die Grenzen sind in `rahmenNachWert` streng (`<`), passend zu „übersteigenden“ und „Übersteigt“. 300 000 Cent sind 3.000 Euro, 5 000 000 Cent sind 50.000 Euro, 30 000 000 Cent sind 300.000 Euro; die Konstanten stimmen. Anmerkung: In § 308 Abs 3 und § 309 Abs 3 steht „Vorteil“, nicht „Wert des Vorteils“. Das ist in `Korruption.lean` unter „Wortlautfragen“ geführt.

**Konsistenzsätze.** `pflichtwidrig_nicht_milder` vergleicht `staffelPflichtwidrig` (§ 304, § 307) mit `staffelPflichtgemaess` (§ 305, § 306, § 307a, § 307b). Dabei ist 36 ≥ 24, 60 ≥ 36, 120 ≥ 60, 180 ≥ 120 bei der Obergrenze und 0 ≤ 0, 6 ≥ 0, 12 ≥ 6, 12 ≥ 12 bei der Untergrenze. Der Satz stimmt, und beide Staffeln gehören zu den im Kopf genannten Paragraphen. `pflichtgemaess_nicht_milder_als_intervention` vergleicht `staffelPflichtgemaess` mit `staffelIntervention` (§ 308, § 309); auch das stimmt. Beide Sätze sind im Docstring als „kein Gesetzessatz“ gekennzeichnet; das ist richtig, denn die Reihenfolge folgt nur aus den Zahlen. Die Kette ist aber nur eine Zahlenordnung: § 309 ist pflichtwidrig-artig (Unternehmen) und wird hier „unter“ pflichtgemäß geordnet. Der Kopf nennt § 309 und die Paragraphen 306 und 307b in diesem Punkt nicht (F7).

## (3) RS0096174

Rechtssatz (RIS, abgerufen 21. 12. 2026; Normen laut RIS: StGB § 304 Abs 4, § 305 Abs 2, § 307 Abs 2, § 309): »In Bezug auf mehrere Geschenke auch desselben Geschenkgebers ist zwar der Zusammenrechnungsgrundsatz des § 29 StGB - ungeachtet dessen, dass § 304 Abs 2 StGB nunmehr eine Wertqualifikation normiert - weder im Fall des § 304 StGB noch in den Fällen der §§ 305 und 307 StGB anwendbar, dennoch ist bei mehreren, aus einem einheitlichen (Bestechungsvorsatz) Vorsatz aus demselben Anlass (vom selben Geschenkgeber) gewährten Geschenken für die Ermittlung des durch diese Geschenke vermittelten Vermögensvorteils von deren Gesamtwert auszugehen.«

* Gedeckt: Die Verwendung für § 307 (Unternehmer schenkt dem Amtsträger für ein pflichtwidriges Amtsgeschäft) steht im Wortlaut (»in den Fällen der §§ 305 und 307«); auch § 304 und § 305. Für `rahmen_mit_weiterem_vorteil` (Staffel § 304/§ 307) passt das.
* Nicht gedeckt: Der Rechtssatz sagt „Gesamtwert“, nicht „Summe“; dass der Gesamtwert die arithmetische Summe der Einzelwerte ist, ist Lesart des Modells (F8). Er verlangt einen „einheitlichen Vorsatz“ und denselben Geschenkgeber, die Frage und `gesamtwert_cons` nennen nur den „einheitlichen Anlass“ (F8). Dass bei verschiedenen Anlässen nicht zusammengerechnet wird, steht im Rechtssatz nicht (Umkehrschluss); die Frage führt es richtig als „nicht modelliert“ und nicht als Rechtsfolge.
* Reichweite: Der Rechtssatz nennt §§ 304, 305, 307 (und § 309 in den RIS-Normen), nicht §§ 306, 307a, 307b, 308. Die Allaussagen verwenden `gesamtwert` nur für die Staffel § 304/§ 307; das ist gedeckt. Der Kopf sagt „ein weiterer Vorteil senkt den Rahmen nie“ ohne diese Einschränkung (F4).
* Fassung: Der Rechtssatz stammt aus 1990 („§ 304 Abs 2 StGB nunmehr eine Wertqualifikation“), die jüngste Entscheidung im Rechtssatz ist von 2025. Er knüpft an die damalige Gliederung an; in der Frage wird das nicht gesagt, das ist unschädlich, weil die Frage nur „so gelesen in `StGB.Korruption`“ sagt.

## Funde

### F1 (Klasse 2): Docstring von `rahmen_monoton_pflichtwidrig` verweist auf ein nicht vorhandenes `rahmen_monoton_beispiel`

Datei `AustrianLawLean/StGB/KorruptionAllaussagen.lean`, Deklaration `rahmen_monoton_pflichtwidrig`: „Beispiel: `rahmen_monoton_beispiel`.“ Das Beispiel darunter ist ein unbenanntes `example`. Der Name in Code-Schrift wird beim Bau gegen die API aufgelöst (`verify/check_links.sh`) und schlägt fehl. Beheben: das Beispiel benennen (`theorem rahmen_monoton_beispiel`) oder den Verweis streichen.

### F2 (Klasse 2): Wörtliches Zitat im Dateikopf steht nicht im Gesetz

Dateikopf Zeile 10: „300.000 Euro übersteigenden Wert des Vorteils“. `tools/zitate.py` meldet es als nicht im RIS-Text gefunden. Der Wortlaut lautet „Übersteigt der Wert des Vorteils 300 000 Euro“ (Abs 2 Satz 2 bzw. Abs 3 Satz 3); „3.000 Euro übersteigenden“ und „50.000 Euro übersteigenden“ sind richtig. Hausstil: „…“ nur für Wortlaut. Beheben: das dritte Zitat auf den Wortlaut ändern. Zudem hat § 308 Abs 3 und § 309 Abs 3 keine Stufe 300 000; der Satz „drei Grenzen“ im Kopf gilt dort nicht (siehe F3).

### F3 (Klasse 3): Kopf sagt „genau an den drei Grenzen“ für alle drei Staffeln

Kopf, erster Punkt der Aufzählung: der Rahmen wechsle „genau an den drei Grenzen“ und nennt `rahmen_wechsel_pflichtwidrig`, `rahmen_wechsel_pflichtgemaess`, `rahmen_wechsel_intervention`. `rahmen_wechsel_intervention` beweist nur zwei Grenzen (3.000 und 50.000), das steht im Docstring richtig. Der Kopf soll das so sagen. Die Befunde im Kopf nennen nur die pflichtwidrige Staffel; das ist richtig, der Befundtitel sollte aber „bei der Staffel § 304/§ 307“ sagen.

### F4 (Klasse 3): Kopf verallgemeinert „ein weiterer Vorteil senkt den Rahmen nie“

Kopf (Punkt zum Gesamtwert): `rahmen_mit_weiterem_vorteil` ist nur für `staffelPflichtwidrig` bewiesen (Docstring sagt das, der Kopf nicht). Für §§ 305, 306, 307a, 307b, 308, 309 gibt es keinen Satz, und RS0096174 deckt sie nicht (siehe oben). Zusätzlich „unabhängig von Reihenfolge der Aufzählung“: bewiesen ist nur `gesamtwert (xs ++ ys) = gesamtwert xs + gesamtwert ys` (damit der Tausch zweier Blöcke); eine Aussage über beliebige Umordnungen (`List.Perm`) steht nicht da. Entweder einen Satz `gesamtwert_perm` ergänzen oder „Reihenfolge von Blöcken“ schreiben.

### F5 (Klasse 3): Kopf verallgemeinert „Steht eine Voraussetzung als `nein` fest …“ (§ 304)

Kopf: „Steht eine Voraussetzung als `nein` fest, ist das Ergebnis `keinTatbestand`“. Bewiesen ist `beurteile304_nein_schlaegt_offen` nur für das Feld `vorteil`. Für `eigenschaft`, `pflichtwidrig`, `zusammenhang`, `handlung.istTat`, die Kandidaten- und Unionsbedingung gibt es keinen Satz, obwohl `alle_nein_gdw` es hergäbe. Der Docstring des Satzes sagt „hier: der Vorteil“, der Kopf nicht. Der Satzname „…nein_schlaegt_offen“ verspricht mehr. Beheben: den Satz über alle Wertungen der Liste in `beurteile304` beweisen (jede einzelne `nein`-Stelle) oder Kopf und Name einengen. Zu § 305 bis § 309 gibt es keinen Satz; der Abschnitt „Nicht modelliert“ sagt das ausdrücklich, richtig.

### F6 (Klasse 3): Mutationsaussage im Docstring von `rahmen_mit_weiterem_vorteil` ist falsch; allgemeine Behauptung im Abschnitt „Mutationstest“

(a) Docstring: „Bricht, wenn `gesamtwert` nicht addiert (etwa das Maximum nimmt) und dadurch ein Betrag die Grenze nicht mehr erreicht.“ Der Satz bleibt wahr, wenn `gesamtwert` das Maximum nimmt (denn max(v, g) ≥ g, der Rahmen wächst monoton). Nur der Beweis (er benutzt `gesamtwert_cons` und `omega`) würde brechen, nicht die Aussage; ein Minimum würde die Aussage brechen. Der Satz ist als Konsequenz aus Monotonie und `gesamtwert_cons` außerdem schwach (er sagt nur, dass Hinzufügen nicht senkt). Beheben: Docstring auf „Minimum“ ändern oder den Satz um die Gleichheit `gesamtwert (v :: vs) = v + gesamtwert vs` ergänzen; der Satz `gesamtwert_cons` ist ja bewiesen.
(b) Abschnitt „Mutationstest“: „jeder Satz benennt in seinem Docstring die Stelle in `StGB.Korruption`, an der eine Änderung ihn bricht.“ Das gilt nicht für `rahmen_monoton_pflichtgemaess`, `rahmen_monoton_intervention`, `rahmen_wechsel_pflichtgemaess`, `pflichtgemaess_nicht_milder_als_intervention`, `gesamtwert_append`, `alle_ja_gdw`, `beurteile304_strafbar_rahmen`, `beurteile304_wert_monoton`, `rahmen_stufe2` bis `rahmen_stufe4`. Satz ändern („einige Sätze“) oder die Docstrings ergänzen.

### F7 (Klasse 3): Docstring eines Beispiels stimmt nicht mit dem `example` überein

Beispiel zu `rahmen_monoton_pflichtwidrig`: „2.000 Euro gegen 60.000 Euro (60 Monate gegen 120 Monate Obergrenze, 6 gegen 12 Monate Untergrenze)“. Der `example` rechnet 200 000 Cent und 6 000 000 Cent. Das Modell liefert (0, 36) gegen (12, 120): Obergrenze 36 (nicht 60), Untergrenze 0 (nicht 6). Die Frage `frage_hoeherer_wert_nie_milder` nennt dieselben Werte richtig („bis zu drei Jahren gegen ein bis zehn Jahre“). Beheben: Zahlen im Docstring. Weitere Kleinigkeit im Docstring des Wechsel-Beispiels: „bei 3.001 nicht“ meint 300 002 Cent gegen 300 001 Cent (3.000,02 gegen 3.000,01 Euro).

### F8 (Klasse 3): RS0096174 wird verkürzt und das Wort „Summe“ ist Lesart

`gesamtwert_cons` (Docstring „Summe … (RS0096174: einheitlicher Anlass)“), Frage `frage_mehrere_geschenke` („Gesamtwert die Summe (OGH RS0096174 …)“), Kopf Lesart (2). Der Rechtssatz sagt „Gesamtwert“, dass er die Summe der Einzelwerte ist, ist die Lesart des Modells (naheliegend, aber nicht im Wortlaut). Außerdem gehören zum Rechtssatz der „einheitliche Vorsatz“ und derselbe Geschenkgeber („aus einem einheitlichen (Bestechungsvorsatz) Vorsatz aus demselben Anlass (vom selben Geschenkgeber)“). In der Frage steht „nacheinander drei Vorteile“ und „einheitlicher Anlass“, nicht der Vorsatz. Beheben: „Gesamtwert (im Modell die Summe)“ und „einheitlicher Vorsatz, derselbe Anlass, derselbe Geschenkgeber“ nennen.

### F9 (Klasse 4): Fragen: Zitatform und Reichweite

* `frage_genau_3000_euro`: die Antwort setzt „übersteigt“ in „…“ als Normwortlaut. In § 304 Abs 2 steht für 3.000 Euro „übersteigenden Wert“. Nach Hausstil ‚übersteigt‘ oder wörtlich „3.000 Euro übersteigenden Wert des Vorteils“. Die Antwort „bei einem Cent mehr sind es sechs Monate bis fünf Jahre“ ist richtig ((6, 60)).
* Der Befund-Absatz im Dateikopf zu `pflichtwidrig_nicht_milder` ist in Ordnung („im Modell der Staffeln“). Der Titel „Je höher der Wert, desto nicht milder die Drohung“ ist unglücklich formuliert; „weder nach oben noch nach unten“ im Kopf ist unklar (gemeint: Unter- und Obergrenze sinken nie). Besser: „Bei höherem Wert sind Unter- und Obergrenze nie kleiner.“
* `beurteile304_wert_monoton` sagt im Docstring „Zwei Sachverhalte, die sich nur im Wert unterscheiden“; der Satz verlangt das nicht (beliebige zwei strafbare Sachverhalte). Prosa sagt weniger als der Satz, harmlos, aber der Satz ist insoweit nur eine Folge von `beurteile304_strafbar_rahmen` und `rahmen_monoton_pflichtwidrig` und ist auch so ausgewiesen.

### F10 (Klasse 4): Sätze, die nur Definitionen entfalten, nicht gekennzeichnet; fehlende Beispiele

* `rahmen_bis3000`, `rahmen_stufe2`, `rahmen_stufe3`, `rahmen_stufe4` entfalten `rahmenNachWert` (Fallunterscheidung, `omega`), sind im Docstring nicht als „entfaltet nur die Definition“ gekennzeichnet, und es gibt keine Beispiele dazu. Sie werden im Rest des Moduls nicht benutzt.
* Ohne eigenes `example` bleiben: `rahmen_monoton_pflichtgemaess`, `rahmen_monoton_intervention`, `rahmen_wechsel_pflichtgemaess`, `pflichtgemaess_nicht_milder_als_intervention`, `staffeln_geordnet`, `alle_ja_gdw` (das `example` bei `alle` deckt `ja` mit `[ja, ja, ja]`, aber nicht die Richtung „offen verhindert ja“ als Satz; das `example` zeigt `alle [ja, offen, ja] ≠ ja`, das genügt), `beurteile304_strafbar_rahmen`, `beurteile304_wert_monoton`. Mindestens `rahmen_wechsel_pflichtgemaess` und `pflichtgemaess_nicht_milder_als_intervention` bekommen ein Beispiel, damit eine Mutation (etwa `staffelPflichtgemaess` vertauscht) am Beispiel und nicht nur am Allsatz sichtbar wird.
* Die Anlagen aus AGENTS.md 3d sind noch offen: `python3 tools/module_erzeugen.py` ist nicht gelaufen; `KorruptionAllaussagen` steht weder in `AustrianLawLean.lean` noch in `site/module.md`. Die Modultabelle-Zeile im Modul ist vorhanden.

## Beurteilung zu (4): Namen und Wortwahl

* `rahmen_wechsel_*`: Äquivalenz (`↔`), also zu Recht ohne weiteres „genau“. `alle_nein_gdw`, `alle_ja_gdw`: Äquivalenzen, Name hält.
* `rahmen_monoton_*`: Name hält; Monotonie im Sinn der Komponentenordnung (Unter- und Obergrenze), das steht im Docstring von `nichtMilder` („nicht kleiner“). Die Aussage „nicht milder“ ist damit stärker als eine Zusammenordnung nach Schwere und genau das, was bewiesen ist.
* `pflichtwidrig_nicht_milder`: Name und Docstring ehrlich („kein Gesetzessatz“); der Befund im Kopf nennt „nie“ mit Allquantor über `w` und die Modellannahme.
* `beurteile304_nein_schlaegt_offen`: Name verspricht mehr als bewiesen (F5).
* „jeden“/„nie“ in den Fragen: durch Allsätze gedeckt (`frage_genau_3000_euro`, `frage_hoeherer_wert_nie_milder`, `frage_mehrere_geschenke` enthalten die Allsätze selbst).
* `geordnet` ist eine Modellannahme, durch `staffeln_geordnet` für die drei Staffeln bewiesen; das ist offen genannt.
* Hilfsbezeichner `nichtMilder`: Argumentreihenfolge ist `nichtMilder r s` bedeutet „r ist nicht milder als s“; der Docstring sagt „Ein Rahmen ist nicht milder als ein anderer“, das ist doppeldeutig. Besser: „`nichtMilder r s`: `r` ist nicht milder als `s`.“

## Verfahrensnotizen

Zum Prüfen des Wortlauts von RS0096174 wurde der Rechtssatz mit `tools/rechtsprechung.py rs RS0096174` über `ris_gate.py` in den Zwischenspeicher geholt (eine Abfrage); sonst keine Datei außer diesem Bericht geändert.

## Erledigung

| Fund | Erledigt |
|---|---|
| F1 | Verweis auf das nicht benannte Beispiel ersetzt (`example` unter `rahmen_monoton_pflichtwidrig`). |
| F2 | Falsches Zitat „300.000 Euro übersteigenden …“ aus dem Dateikopf entfernt; nur der Wortlaut von § 304 Abs 2 steht in „…“, `zitate.py` meldet OK. |
| F3 | Kopf unterscheidet Staffeln mit drei Stufen und die Intervention mit zwei Grenzen. |
| F4 | Kopf: Senkung des Rahmens nur für die pflichtwidrige Staffel; „Reihenfolge“ durch `gesamtwert_append` (zwei Blöcke) ersetzt. |
| F5 | `beurteile304_nein_schlaegt_offen` auf Eigenschaft, Vorteil, Pflichtwidrigkeit und Zusammenhang verallgemeinert; Kopf angepasst. |
| F6 | Falsche Aussage zum Maximum entfernt (Minimum würde die Aussage brechen); Abschnitt Mutationstest berichtigt. |
| F7 | Docstrings der Beispiele an die tatsächlichen Werte angepasst (Cent). |
| F8 | Frage `frage_mehrere_geschenke`: einheitlicher Vorsatz, selber Geber und Lesart genannt. |
| F9 | „übersteigt“ nicht mehr in „…“; Befundtitel, Docstrings von `beurteile304_wert_monoton` und `nichtMilder` geschärft. |
| F10 | Entfaltungssätze als ausgewiesen gekennzeichnet; Beispiel zu `rahmen_wechsel_pflichtgemaess` und `pflichtgemaess_nicht_milder_als_intervention` ergänzt; Modultabelle erzeugt in der Integration. |

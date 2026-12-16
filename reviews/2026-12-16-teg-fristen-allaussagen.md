Gemini nicht verfügbar; Review durch einen Claude-Subagenten.

# Review: TEG Fristen für alle Eingaben (§§ 3 bis 7 TEG)

Geprüft: `AustrianLawLean/TEG/VerschollenheitAllaussagen.lean` (Modul A) und `AustrianLawLean/Fragen/Verschollenheitsfristen.lean` (Fragen)
gegen die Wortlaute der §§ 3 bis 7 TEG im Kopf von `AustrianLawLean/TEG/Verschollenheit.lean` (Grundmodul) und die
Definitionen in `AustrianLawLean/Grundlagen/Datum.lean` und `Lebensalter.lean`. Nur gelesen: kein RIS-Abruf, kein Build. Die Behauptung im Kopf von
Modul A, die Fassung gelte am 16. Dezember 2026 (das Grundmodul nennt den 12. Dezember), konnte ohne RIS-Abfrage nicht geprüft werden.
Alle Beweise wurden von Hand auf Richtung und Hypothesen gelesen; die Beweise selbst prüft der Kernel.

Ergebnis: keine Fehler der Klassen 1 oder 2. Ein Fund der Klasse 3, mehrere der Klasse 4.

## Prüfpunkt 1: Sagen Docstrings und Kopf nicht mehr, als bewiesen ist?

**Fund 1.1 (Klasse 3): Vorbehalt der „hohen Wahrscheinlichkeit“ fehlt im Kopf und im Satzdocstring zu § 4 Abs 2.**
Kopf (Zeilen 18 bis 19) sagt: „Wer während des Krieges vermisst wurde, dessen Jahresfrist nach Abs 2 endet nie später als die nach
Abs 1“, und der Docstring von `frist4_abs2_nie_spaeter` (Zeile 95 ff.) schließt: „bei Vermissen während des Krieges ist das stets die des Abs 2“.
Der Satz beweist nur die Beziehung der beiden Rechenwerte `frist4Abs1`/`frist4Abs2`. § 4 Abs 2 gilt nach dem Wortlaut nur bei
Umständen, „die eine hohe Wahrscheinlichkeit seines Todes begründen“; im Grundmodul zählt `fristKriegAbs2` nur mit der Wertung
`Wertungen.hoheWahrscheinlichkeit` (`fristWertung`). Wer nur Kopf und Docstring liest, kann Abs 2 für den Regelfall halten. Nur die Frage nennt den
Vorbehalt, und dort erst nach dem Ergebnis (siehe 4.2). Vorschlag: im Kopf und im Docstring einen Halbsatz „sofern Abs 2 gilt (hohe
Wahrscheinlichkeit des Todes, Wertung)“; „stets“ ersetzen durch „der Rechenwert des Abs 2 ist nie später“.

**Fund 1.2 (Klasse 4): „für alle Eingaben“ und der Satz „Alle Beweise gelten für gültige Daten ab dem Jahr 2000“ (Kopf, Titel und Zeile 26 bis 27) passen nicht zu den Sätzen.**
Die Sätze zu § 3 (`frist3_iff`, `frist3_nie_vor_sechs_jahren`, `frist3_nie_im_jahr_des_25_geburtstags`, `frist3_spaetestens_nach_elf_jahren`)
haben keine Gültigkeits- oder 2000-Voraussetzung und gelten für jedes `Datum` (der Kopf sagt weniger, als bewiesen ist). `frist4_abs2_nie_spaeter` braucht
nur die Gültigkeit von `vermisstAm` (`hg`), nicht das Jahr 2000. Die Sätze zu `monateSeit` und § 5 brauchen Gültigkeit und 2000 (`he2`, `ht` bzw. `hl2`).
Der Titel „für alle Eingaben“ ist damit für die Monatsfristen zu weit; der Kopf sollte je Satz nennen, welche Voraussetzungen er trägt.

**Fund 1.3 (Klasse 4): Der Docstring von `frist4_abs2_nie_spaeter` nennt die Voraussetzung `hg` (Gültigkeit von `k.vermisstAm`) nicht.** Er sagt „Für jedes Ende, jeden Vermisstentag, jeden Tag“.
Gegenbeispiel zum Wortlaut: ein ungültiges Datum als Vermisstentag fällt aus der Aussage.

**Fund 1.4 (Klasse 4): Kopf Zeile 22 und Docstring `monateSeit_laenge` vermengen zwei Schranken.**
Der Kopf sagt „drei Monate sind 89 bis 92 Tage, sechs 181 bis 184, zwölf 365 oder 366 (`monateSeit_laenge`)“. Das ist die Länge der Frist bis zum
Endtag (`monate_laenge` in `Grundlagen/Datum.lean`); `monateSeit_laenge` sagt etwas über den Tag, ab dem sie verstrichen ist (nie vor dem 90.,
sicher ab dem 93. Tag), also um eins verschoben. Der Docstring des Satzes ist richtig (Rechnung: 89 + 1 = 90, 92 + 1 = 93; 181 + 1 = 182, 184 + 1 = 185; 365 + 1 = 366, 366 + 1 = 367).
Der Kopf sollte die Verschiebung benennen.

**Fund 1.5 (Klasse 4): Kopf Zeilen 20 bis 22: „sechs Monate (Seeverschollenheit) sind mindestens so streng wie drei (Luft), zwölf wie sechs“.**
Bewiesen ist (`fristenfolge`) nur der Vergleich für **denselben Ereignistag** (der Satzdocstring sagt das, der Kopf nicht). Die Ereignisse der §§ 5, 6, 7 sind verschieden und schließen
sich teils aus (§ 7 „unter anderen als den in den §§ 4 bis 6 bezeichneten Umständen“; § 8). Ein Vergleich der Tatbestände ist
das nicht. Zusatz „für denselben Ereignistag“ in den Kopf.

**Fund 1.6 (Klasse 4): „spätestens im elften Jahr, wenn der Verschollene alt genug war“ (Kopf Zeile 17).**
Bewiesen ist die Voraussetzung `geburt.jahr + 25 < tag.jahr` (Sperre des Abs 2). „Alt genug“ kann auch als „80“ gelesen werden. Besser: „wenn die Sperre des Abs 2 vorbei ist“.
Zeile 14 bis 16 („nie vor dem Jahr nach dem Geburtstag-Jahr plus 25“) ist verschachtelt formuliert; gemeint ist: „nie im Jahr `geburt.jahr + 25` oder davor“.

Sonst keine Funde: `frist3_nie_vor_sechs_jahren` sagt „höchstens fünf Jahre nach dem Jahr … oder im selben Jahr“ (Hypothese `tag.jahr ≤ y + 5`, Tage vor `y` mitgemeint, was harmlos ist). `frist3_nie_im_jahr_des_25_geburtstags`
und `frist3_spaetestens_nach_elf_jahren` sagen genau, was bewiesen ist, einschließlich der Zusatzvoraussetzung `h2`.
`frist5_kuerzerer_vorlauf` und `frist5_kuerzerer_vorlauf_als_zwoelf` sind richtig gefasst (Voraussetzungen `hl`, `hl2`, `ht`, `vorlaufZulaessig` genannt; Rahmen 3 bis 12 Monate). `monateSeit_mono_monate`
und `fristenfolge` sind im Satzdocstring richtig begrenzt.

## Prüfpunkt 2: `frist3_iff` gegen § 3 Abs 1 und 2

Gelesen: `frist3 = jahreSeitJahresende y (fristJahre3 geburt tag) tag && sperre25Vorbei geburt tag`, und
`sperre25Vorbei = decide ((geburtstag geburt 25).jahr < tag.jahr)`, mit `geburtstag geb n = ⟨geb.jahr + n, geb.monat, …⟩`.

* Abs 1: „seit dem Ende des Jahres, in dem der Verschollene … noch gelebt hat, zehn Jahre oder (bei 80) fünf Jahre verstrichen“: Ende des Jahres `y`, plus `n` Jahre = Ablauf
  des 31. 12. `y + n`; verstrichen am Tag im Jahr `> y + n`. Das ist `y + n < tag.jahr`. Übereinstimmend (Lesart des Grundmoduls: der 31. 12. selbst zählt noch nicht).
* `fristJahre3`: fünf, wenn `vollendetAmAnfang geburt tag 80` (80. Geburtstag erreicht), sonst zehn: entspricht „zur Zeit der Todeserklärung das achtzigste Lebensjahr vollendet hätte“ in der Konvention des Repositories.
* Abs 2: „Vor dem Ende des Jahres, in dem er das 25. Lebensjahr vollendet hätte, darf er nicht für tot erklärt werden“: zulässig erst ab dem Folgejahr des Jahres der Vollendung `geburt.jahr + 25`.
  Das Jahr des 25. Geburtstags ist `geburt.jahr + 25` (auch bei Geburt am 29. 2., da die Klemmregel nur den Tag ändert). Übereinstimmend mit der Lesart; die Abweichung bei Geburt am 1. Jänner steht im Grundmodul
  (`sperre25_erster_jaenner`).
* Der Beweis (`and_congr decide_eq_true_iff …`) liefert die Äquivalenz, die rechte Seite `y + fristJahre3 geburt tag < tag.jahr ∧ geburt.jahr + 25 < tag.jahr` hat die richtige Richtung (`<`, nicht `≤`).

**Fund 2.1 (Klasse 4): Die Lesarten sind im Docstring von `frist3_iff` nicht genannt.** Der Docstring sagt „ist am Tag `tag` genau dann zeitlich zulässig“ und gibt die Gleichung als Gesetz aus. Das gilt nur
im Modell: (a) Ablauf des 31. 12. als Fristende, (b) „80. Lebensjahr vollendet“ am Anfang des Geburtstags, (c) Jahr des 25. Geburtstags = `geburt.jahr + 25`. Der Kopf nennt nur § 902 ABGB und (c) (und verweist auf das Grundmodul), nicht (b); der Docstring von
`frist3_nie_im_jahr_des_25_geburtstags` nennt (c) ausdrücklich. Vorschlag: in `frist3_iff` einen Halbsatz „(Lesarten des Grundmoduls)“ und (b) im Kopf ergänzen.
Sachlich kein Fehler.

## Prüfpunkt 3: `frist4_abs2_nie_spaeter` und die Voraussetzung „Jahr des Vermisstwerdens ≤ Jahr der Beendigung“

Mathematisch richtig: `frist4Abs1` ist `e + 1 < tag.jahr`; `frist4Abs2` ist `lt (plusMonate v 12) tag`, und `(plusMonate v 12).jahr = v.jahr + 1 ≤ e + 1 < tag.jahr`. Die Voraussetzung `hv` ist für das Ergebnis nötig:
Ohne sie (vermisst 2026, Ende 2025) endet Abs 2 erst im Mai 2027, Abs 1 aber schon am 1. 1. 2027 (Abs 1 früher).

* Entsprechung zu „während dieser Zeit … vermißt“ (§ 4 Abs 1): Wer während des Krieges vermisst wurde, wurde vor oder an dem Ende des Krieges vermisst, also nicht in einem späteren Jahr als dem Jahr der Beendigung. `hv` ist eine notwendige Folge davon, nicht die ganze Voraussetzung (das Modell kennt keinen Kriegsbeginn).
  Der Satz ist damit schwächer als nötig, nicht stärker, und kann nicht mehr behaupten als das Gesetz. In Ordnung.
* Offen bleibt die Lesart des Endes: Das Modell kennt nur das Jahr der Beendigung (Friedensschluss, Erklärung, tatsächliche Beendigung). Ein Verschwinden im Jahr des Friedensschlusses nach dem tatsächlichen Kriegsende fällt
  unter `hv` („≤“), richtig mitgenommen.
* Einordnung (Abs 2 setzt eine hohe Wahrscheinlichkeit voraus): siehe Fund 1.1 (Kopf und Satzdocstring) und Fund 4.2 (Frage).

**Fund 3.1 (Klasse 4): Beispiel zu `frist4_abs2_nie_spaeter` zeigt die Randlage und die Notwendigkeit von `hv` nicht.** Das Beispiel (Vermisst 3. 5. 2025, Ende 2025) ist der Randfall `v.jahr = e` mit echt früherer Abs-2-Frist; der Satz hat aber keine
Grenzprobe „Jahr nach dem Ende“ (Abs 2 dann später) als Gegenbeispiel zu `hv` und keinen Beispielfall `v.jahr < e`. Vorschlag: ein `decide`-Beispiel (vermisst 2026, Ende 2025: am 1. 1. 2027 Abs 1 `true`, Abs 2 `false`) mit Anmerkung, dass es der Satz nicht abdeckt.
Auch der Docstring des Beispiels nennt „schon am 4. 5. 2026“ als „abgelaufen“, was nach der Lesart (verstrichen ab dem Folgetag des Endtags 3. 5. 2026) stimmt.

## Prüfpunkt 4: Fragen und Antworten

**Frage `frage_fuenf_jahre_nie`:** Antwort beginnt mit „Nein“; richtig (letzte Nachricht 2010, im Jahr 2015: `2015 ≤ 2010 + 5`, `frist3_nie_vor_sechs_jahren`). „ab 2021 sicher abgelaufen“: `2010 + 11 ≤ 2021`, `1990 + 25 = 2015 < 2021`, richtig.
Die Formulierung „in keinem Fall“ gilt nur für „die allgemeine Regel“ des § 3 (andere Tatbestände der §§ 4 bis 7 sind im Fragetext ausgeschlossen), und „im Modell“ steht im Kopf der Fragendatei. Keine Funde.
(Hinweis, Klasse 4, ohne Handlungsbedarf: Die Frage stellt nur 2015, die Antwort nennt zusätzlich 2021; beide Seiten liegen im Satz `frage_fuenf_jahre_nie`.)

**Fund 4.2 (Klasse 3) zu `frage_soldat_vermisst`:** Die Antwort beginnt mit „Nein“, ist im Modell richtig, steht aber unter einem Sachverhalt, in dem die Voraussetzung des Abs 2 fehlt. Der Sachverhalt sagt nur „am 3. Mai 2025 während des Krieges vermisst“;
die Antwort nennt „hier schon am 4. Mai 2026 statt erst am 1. Jänner 2027“ als Ergebnis und fügt erst im letzten Satz an, „Abs 2 gilt nur bei Umständen, die eine hohe Wahrscheinlichkeit seines Todes begründen“. Der Leser nimmt den 4. Mai 2026 als Ergebnis des
Falls. Der Lean-Satz `frage_soldat_vermisst` beweist nur die beiden Rechenwerte (`frist4Abs2`, `frist4Abs1`), nicht die Zulässigkeit (`pruefe` mit der Wertung `hoheWahrscheinlichkeit`). Vorschlag: den Vorbehalt in den Sachverhalt („unter Umständen, die eine hohe Wahrscheinlichkeit
seines Todes begründen“) oder an den Anfang der Antwort setzen und sagen, dass sonst nur Abs 1 gilt. Außerdem ist die Frage („Nachteil gegenüber der Frist ab dem Kriegsende?“) etwas schief gestellt (Abs 2 ist kein Wahlrecht, sondern ersetzt den Beginn der Jahresfrist); „Nein“ stimmt in beiden Lesarten.
Die Antwort zitiert `frist4_abs2_nie_spaeter` für „an jedem Tag“, der Lean-Satz der Frage beweist aber nur einen Tag; das Zitat deckt den Allsatz, die Voraussetzungen `hg`, `hv` werden nicht ausgespielt (Klasse 4).

**Frage `frage_vorlauf_verkuerzt`:** „Nein“ ist richtig; Rechnung: letzter intakter Tag 10. 1. 2025, drei Monate Vorlauf: 10. 4. 2025, plus sechs Monate 10. 10. 2025, verstrichen ab 11. 10. 2025 (`true`); zwölf Monate: 10. 1. 2026, plus sechs 10. 7. 2026,
am 11. 10. 2025 `false`, am 11. 7. 2026 `true`. Alle vier Ausgänge stehen im Satz und stimmen mit dem Text überein. Beide Seiten der Grenze für drei Monate (hier einseitig: 10. 10. 2025 steht nur im Grundmodul) und für zwölf Monate sind im Zusammenspiel abgedeckt. Keine Funde.
Anmerkung (keine Klasse): Der Fragetext lässt offen, dass das Gericht den Vorlauf nur verkürzen darf, wenn nach seemännischer Erfahrung ein früherer Untergang anzunehmen ist (Nicht modelliert: Ermessen); der Kopf von Modul A sagt das.

Alle drei Antworten beginnen eindeutig mit „Nein“.

## Prüfpunkt 5: Beispiele, beide Seiten jeder Grenze

* § 3: Beispiel 1 hat `2015-12-31 = false` und `2021-1-1 = true` (Jahr 2015 = y + 5, nie; 2021 = y + 11, sicher), `2033-12-31 = false`, `2034-1-1 = true` (25er-Sperre, beide Seiten scharf). Zwischen 2016 und 2020 deckt es nichts ab, das trägt die Äquivalenz `frist3_iff`. Die genaue Zehn- und Fünf-Jahres-Grenze stehen im Grundmodul (`frist3_grenzen_zehn`, `frist3_grenzen_fuenf`), nicht in Modul A. Kein Beispiel für `frist3_nie_vor_sechs_jahren` bei einem Verschollenen über 80 (Docstring behauptet „auch nicht für einen Verschollenen über 80“); der Grundfall steht in `frist3_grenzen_fuenf`.
  Klasse 4, Vorschlag: ein Beispiel „Geburt 1940, letztes Jahr 2018, 31. 12. 2023: nie“ ergänzen oder auf `frist3_grenzen_fuenf` verweisen.
* § 4: eine Grenze (siehe Fund 3.1).
* Monatsfristen: Drei- und Sechs-Monats-Frist beide Seiten (5. 7. / 6. 7., 5. 10. / 6. 10. 2026). **Fund 5.1 (Klasse 4):** Für zwölf Monate steht nur die verstrichene Seite (6. 4. 2027); es fehlt `monateSeit ⟨2026,4,5⟩ 12 ⟨2027,4,5⟩ = false`.
  Das Beispiel zu `monateSeit_laenge` (30. 11. 2025: 28. 2. 2026 `false`, 1. 3. 2026 `true`) deckt Untergrenze und Obergrenze nur für den Klemmfall; es zeigt die Zahl 93 nicht an einem Fall, in dem die Obergrenze erreicht wird (`monate_obergrenze_erreicht` im Grundmodul tut das).
* § 5: Beispiel (11. 7. 2026) zeigt zwölf und drei Monate am selben Tag `true`; die strikte Differenz (11. 10. 2025) steht in `frage_vorlauf_verkuerzt`. Ausreichend.

## Prüfpunkt 6: Versteckte Annahmen und nicht gekennzeichnete Lesarten

* **Fund 6.1 (Klasse 4):** Die Modul-A-Sätze beweisen Eigenschaften der Lesarten des Grundmoduls (Ablauf 31. 12.; § 902 Abs 2 ABGB analog; Vollendung am Anfang des Geburtstags). Der Kopf nennt die Lesart zu § 902 und zum 25. Geburtstag, nicht die zum 80.; siehe 2.1.
* **Fund 6.2 (Klasse 4):** Die Aussage in Kopf und Docstring, „die frühere der beiden genüge“ (§ 4 Abs 1/2), ist die Lesart des Grundmoduls („Nicht modelliert“), wird in Modul A nur als „nimmt an“ referiert, nicht als Lesart ausgewiesen. Im Docstring zu `frist4_abs2_nie_spaeter` Hinweis „(Lesart des Grundmoduls)“.
* **Fund 6.3 (Klasse 4, Hinweis):** Dass Modul A selbst einen Befund über das Gesetz erhebt, ist nicht der Fall: Alle Sätze sind Eigenschaften des Modells (Monotonie, Schranken, Vergleich der Rechenwerte); die Docstrings nennen sie „Satz“ und stellen sie nicht als Befund ins Gesetz. Es fehlt jedoch ein Hinweis in den Docstrings der Sätze `monateSeit_mono_monate`, `fristenfolge`, dass sie nur Eigenschaften der Rechnung (Lesart) sind, nicht des Gesetzes (zum Teil in 1.5 enthalten).
* Keine stillen `Bool := true`-Defaults, keine Projektion einer Wertung auf `Bool`, kein `sorry`/`axiom` im geprüften Text gefunden. Die Frist-Sätze enthalten keine Wertungen; die offene Wertung bleibt im Grundmodul.

## Zusammenfassung

| Klasse | Fund |
|---|---|
| 1 | keine Funde |
| 2 | keine Funde |
| 3 | 1.1 (Vorbehalt „hohe Wahrscheinlichkeit“ bei § 4 Abs 2 fehlt in Kopf und Docstring), 4.2 (Frage `frage_soldat_vermisst`: Voraussetzung nur nachgestellt, Ergebnis wirkt unbedingt) |
| 4 | 1.2, 1.3, 1.4, 1.5, 1.6, 2.1, 3.1, 5.1, 6.1, 6.2, 6.3 und die genannten Randpunkte bei den Fragen und Beispielen |

Zu `frist3_iff` (Prüfpunkt 2) und `frist4_abs2_nie_spaeter` (Prüfpunkt 3) sind die Sätze sachlich richtig; die Funde betreffen nur Prosa und Beispiele. Die Fristzahlen (89 bis 92, 181 bis 184, 365 oder 366, 90/93, 182/185, 366/367) wurden nachgerechnet.

## Erledigung

| Fund | Was geschah |
|---|---|
| 1.1 (Klasse 3) | Kopf und Docstring von `frist4_abs2_nie_spaeter`: Vorbehalt der hohen Wahrscheinlichkeit, „stets“ entfernt, Rechenwert statt Frist, Lesart des Grundmoduls genannt. |
| 4.2 (Klasse 3) | Sachverhalt der Frage `frage_soldat_vermisst` nennt die hohe Wahrscheinlichkeit; Antwort neu gefasst (ohne sie gilt nur Abs 1). |
| 1.2, 1.3 | Titel „Fristsätze über alle Daten“; Kopf nennt je Satz die Voraussetzungen; Docstring nennt `hg` und `hv`. |
| 1.4, 1.5, 1.6 | Kopf trennt Fristlänge (89 bis 92 usw.) vom Tag des Verstrichenseins (ab Tag 90/93 usw.), „für denselben Ereignistag“ und „kein Vergleich der Tatbestände“, „sobald die Sperre des Abs 2 vorbei ist“. |
| 2.1, 6.1, 6.2, 6.3 | Lesarten im Kopf aufgezählt (auch 80. Geburtstag), im Docstring von `frist3_iff` verwiesen; Hinweis, dass die Sätze Eigenschaften der Rechnung sind. |
| 3.1 | Neuer Satz `frist4_abs2_ohne_hv` (vermisst 2026, Ende 2025). |
| 5.1 | Zwölf-Monats-Beispiel beidseitig; neuer Satz `frist3_nie_vor_sechs_jahren_ueber_achtzig`. |
| Fassungsdatum | Das Grundmodul nennt den 12. 12. 2026; §§ 3 bis 8 TEG unverändert seit 1951; die Angabe im Kopf von `VerschollenheitAllaussagen.lean` bezieht sich auf dieselbe Prüfung (kein Eintrag in `stand.json` geändert). |

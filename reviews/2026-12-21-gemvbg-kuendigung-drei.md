# Review: Gemeinde-Vertragsbedienstetengesetze (gemvbg-kuendigung-drei)

Gegenprüfung der Module `SbgGVBG/Dienstverhaeltnis`, `TirGVBG/Dienstverhaeltnis`, `StmkGVBG/Dienstverhaeltnis`,
`GemVBG/Frist`, `GemVBG/Vergleich` und `Fragen/GemeindeVertragsbedienstete` gegen den im Zwischenspeicher liegenden RIS-Wortlaut.
Klassen: 1 Fehler im Wortlaut, 2 Aussage zu stark, 3 Stil, 4 kein Fehler.

## Befunde

1. **Klasse 2: Tirol, Umkehrschluss „nur der erste Monat“.** `TirGVBG/Dienstverhaeltnis.lean:54-55` (Befund „Probezeit nur ein Monat“),
   `:120-123` (`probezeitEingehalten`), `Fragen/GemeindeVertragsbedienstete.lean:26-28` (Antwort „Nein, in Tirol kann eine Probezeit nur für
   den ersten Monat vereinbart werden“). Wortlaut § 6 Abs 6: „Für den ersten Monat des Dienstverhältnisses kann eine Probezeit vereinbart
   werden.“ Das Wort „nur“ steht nicht im Text; „kann“ gibt eine Befugnis, kein Verbot längerer Probezeit. Das „Nein“ ist ein Umkehrschluss
   (Schweigen des Textes zu längeren Probezeiten), der in `## Lesarten` nicht als Lesart geführt ist; das Modell wertet ihn als `false`. Nach
   den Kernlogik-Regeln wäre die Lesart zu nennen oder der Ausgang ‚nicht geregelt‘/offen zu führen (Gegenüber Salzburg und Steiermark steht
   „kann nur … eingegangen werden“ im Text, dort ist es eine echte Höchstgrenze). Der Vergleichsbefund „drei Monate gegen einen Monat“
   (`Vergleich.lean:21-22`) erbt die Stärke.

2. **Klasse 2: Probezeit-Ende, versteckte Annahme zum Endtag.** `SbgGVBG/Dienstverhaeltnis.lean:135-138`, `TirGVBG/…:120-123`,
   `StmkGVBG/…:104-106`. Das Modell erlaubt als `ende` das Datum „drei Monate (bzw. ein Monat) nach dem Beginn“. Ist `ende` der letzte Tag
   der Probezeit (üblich: Beginn 1. Jänner, drei Monate enden am 31. März), ist der 1. April schon ein Tag zu viel; ist `ende` der erste Tag
   nach der Probezeit, stimmt es. Der Kopf (`Sbg:43-44`, `Tir:38-39`) nennt nur „Datum drei Monate nach dem Beginn“, nicht ob `ende` inklusive
   oder exklusive gemeint ist. Wortlaut: „nur für die Höchstdauer von drei Monaten“ bzw. „Für den ersten Monat des Dienstverhältnisses“. Die
   Grenzsätze `sbg_probezeit_grenze`, `tir_probezeit_grenze`, `stmk_probezeit_grenze` und die Fragen legen damit eine Lesart fest, die der
   Text offen lässt. Die Lesart des Endtags als Annahme nennen.

3. **Klasse 2: Befristung, „vollen Monate“ rechnen bei Höchstgrenzen in die falsche Richtung.** `Sbg:150-153`, `Stmk:108-110`,
   `Tir:113-118`. „diese Verlängerungen dürfen insgesamt zwei Jahre nicht überschreiten“ und „Die Verlängerung darf drei Monate nicht
   überschreiten“ sind Obergrenzen. Bei `dauer… ≤ 24` bzw. `≤ 3` in vollen (abgerundeten) Monaten gilt 24 Monate und 20 Tage als zulässig.
   Die Lesart „Dauer in vollen Monaten“ steht im Kopf nur für die Staffel (Abrunden ist dort richtig), nicht für diese Grenzen (AGENTS:
   „Eingaben in der kleinsten Einheit, die der Text unterscheidet“, „höchstens … sind Grenzen“). Entweder in Tagen/Datum rechnen oder die
   Lesart im Kopf nennen.

4. **Klasse 2: Befristung Salzburg und Steiermark liefert `false` („nicht zulässig“) ohne die Ausnahmen derselben Stelle.**
   `Sbg:150-153`, `Sbg:188-193` (`befristungVerlaengerungZulaessig 3 0 = false`), `Stmk:108-110`, `Fragen:44-46`.
   Wortlaut § 11 Abs 1 Satz 3 Sbg: „Bei Beendigung einer Karenzvertretung kann mit der oder dem vertretenden Vertragsbediensteten
   unmittelbar anschließend eine zweite Karenzvertretung vereinbart werden.“ (gleich § 8 Abs 4 Satz 3 Stmk); dazu § 11 Abs 1a und 1b Sbg.
   Eine dritte Verlängerung oder mehr als 24 Monate sind daher nicht schlechthin „unzulässig“. Tirol löst das mit dem Eingabeparameter
   `ausnahme` und dem Ausgang `ausnahmeNichtModelliert`; Salzburg und Steiermark haben keinen solchen Ausgang. „Nicht modelliert“ nennt in
   Salzburg nur Abs 1a und 1b (`Sbg:74-75`), nicht Abs 1 Satz 3; in der Steiermark gar keine der Ausnahmen (siehe 5). Der Befund
   `befristung_gleich_sbg_stmk` (`Vergleich.lean:19-20`) „Zwei Verlängerungen, zusammen höchstens zwei Jahre“ stimmt für Satz 2, ist aber
   für die ganze Befristungsregel zu stark (Salzburg hat Abs 1a und 1b, die Steiermark nicht).

5. **Klasse 2: Steiermark, „Nicht modelliert“ unvollständig; Befund „Wortlaut stimmt überein“ zu stark.** `Stmk:58-59` (Befund), `:61-67`
   (Nicht modelliert), `:104-110`. § 8 Abs 4 enthält neben den modellierten Sätzen: Satz 1 („Das Dienstverhältnis gilt nur dann als auf
   bestimmte Zeit eingegangen, wenn …“), Satz 3 (zweite Karenzvertretung), Satz 5 („Für die Berechnung der Probezeit ist das Verhältnis der
   Probezeitdauer zur erwarteten Dauer des Vertrags und die Art der Tätigkeit maßgeblich.“) und Satz 6 („Bei einer Vertragsverlängerung für
   dieselbe Funktion und dieselben Aufgaben gilt für das Dienstverhältnis keine neue Probezeit.“). Nicht modelliert nennt nur Abs 1 bis 3
   und 5. Die Wertung von Satz 5 fehlt als Parameter (Salzburg hat `verhaeltnis`), und `probezeitEingehalten` meldet nur die Höchstdauer.
   Der Befund „Der Wortlaut des § 8 Abs 4 stimmt mit § 10a und § 11 Abs 1 des Salzburger Gesetzes überein“ gilt nur für die
   Höchstdauer und die zweimalige Verlängerung; Satz 5 ist anders gefasst (Steiermark „Für die Berechnung der Probezeit ist das Verhältnis …
   maßgeblich“, Salzburg „Die Dauer der Probezeit muss im Verhältnis … stehen“).

6. **Klasse 3: Salzburg, „Nicht modelliert“ lässt Regeln des modellierten Paragraphen aus.** `Sbg:71-80`. § 116 Abs 1 Satz 1 („Das
   Dienstverhältnis kann unter Einhaltung der im § 117 geregelten Fristen schriftlich gekündigt werden.“, Schriftform für jede Kündigung) und
   Satz 3 („Auch befristete Dienstverhältnisse können durch die oder den Vertragsbediensteten jederzeit gekündigt werden.“) sind im Kopf
   zitiert, aber weder modelliert noch als nicht modelliert aufgeführt; ebenso Abs 3, 5 und 6. Für den Vergleich mit Tirol
   (`Tir:58-60`, mündliche Kündigung unter einem Jahr) ist Satz 1 erheblich: Salzburg verlangt nach dem Text die Schriftform ohne Altersgrenze,
   die Steiermark ist stumm. Die Tabelle des Vergleichs sagt „Salzburg und die Steiermark kennen diese Möglichkeit nicht“ (richtig), aber der
   Unterschied ist nicht derselbe.

7. **Klasse 3: Salzburg, missverständliche Zeile.** `Sbg:77-78` („§ 116 Abs 1 Satz 4 bei der Gemeinde als Ausgang `BefristetKuendigung`
   (Lesart oben), die Kündigungsfrist befristeter Verhältnisse ist im Modul nicht eigens gerechnet“). Der Punkt steht unter „Nicht modelliert“,
   obwohl Satz 4 modelliert ist (`befristetKuendigungGemeinde`); nicht modelliert ist nur die Frist befristeter Verhältnisse. Umformulieren.
   Außerdem fehlt dem Ausgang `BefristetKuendigung` das Verhältnis zu Satz 2 (Begründungspflicht nach zwei Jahren gilt für alle
   Dienstverhältnisse; im Modell fallen beide Sätze bei 24 Monaten zusammen, was aber nicht gesagt ist).

8. **Klasse 2: Befund „Staffel mit der Dauer nie kürzer“ trägt Wochenfristen nicht.** `Sbg:62-63`, `Sbg:155-160`, `Tir:125-130`,
   `Stmk:112-117`, `GemVBG/Frist.lean:12-13, 27-30`. `monatsWert` bildet jede Wochenfrist auf 0 ab. Der Satz beweist daher nur „die
   Monatsfrist wird nie kürzer“; dass zwei Wochen nicht kürzer sind als eine Woche und dass eine Wochenfrist kürzer ist als jede
   Monatsfrist, folgt aus dem Satz nicht (`kuendigungsfrist` mit `.wochen 2` bei Dauer 5 und `.wochen 1` bei Dauer 6 würde ihn nicht brechen).
   Der Docstring in `Frist.lean` sagt es, die Befundüberschrift „nie kürzer“ ohne diesen Zusatz nicht. Die Grenzsätze `*_frist_grenzen`
   (nur Sbg und Tirol beweisen sie; Steiermark hat keinen) fangen die Wochenstufen punktuell ab. Steiermark hat keinen Grenzsatz
   `stmk_frist_grenzen`; dort steht die Staffel nur über `frist_gleich_drei` (rfl) im Vergleich.

9. **Klasse 2: `Frist` sagt „Kalenderwoche“ für alle drei Gesetze, Tirol sagt „Woche“.** `GemVBG/Frist.lean:18-19` („zum Ablauf einer
   Kalenderwoche zu enden … so wie die Gesetze es … anordnen“). Wortlaut Salzburg § 117: „mit dem Ablauf einer Kalenderwoche“; Steiermark
   § 36 Abs 2: „mit dem Ablauf einer Kalenderwoche“; Tirol § 95 Abs 2: „mit dem Ablauf einer Woche“. Die Gleichheit der drei Gesetze gilt für
   die Staffel (Abs 1), nicht für die Endtermin-Regel von Abs 2; `Vergleich.lean:10-11` und der Befund „Gleiche Kündigungsfristen“ sagen
   „Kündigungsfristen“, ohne Abs 2 auszunehmen. In Tirol steht Abs 2 zwar unter „nicht modelliert“ (`Tir:66`), aber die Docstring-Aussage
   in `Frist.lean` ist für Tirol falsch.

10. **Klasse 2: Vergleich, Probezeit Salzburg/Steiermark gegen Tirol nur für Salzburg bewiesen.** `Vergleich.lean:11-12` („die Höchstdauer
    der Probezeit in Salzburg und der Steiermark sind gleich“), `:21-22` (Befund: „… in Salzburg und der Steiermark … noch zulässig; in Tirol
    nicht“), `:50-55` (Satz). Der Satz `probezeit_tirol_kuerzer` vergleicht nur Salzburg mit Tirol; die Steiermark kommt im Satz nicht vor, und
    es gibt keinen Satz „Salzburg gleich Steiermark“ für die Probezeit (die Funktionen sind getrennte Abschriften). Befund und Kopf
    behaupten mehr als der Beweis.

11. **Klasse 2: Vergleich, „Begründungsschwelle in den drei Gesetzen verschieden“.** `Vergleich.lean:11-12, 23-24, 57-61`. Tirol § 94 Abs 1
    und Steiermark § 35 Abs 1 nennen beide ein Jahr; verschieden ist nur Salzburg (zwei Jahre) und in der Steiermark die Teilzeit-Ausnahme.
    Der Satz `begruendung_schwelle_verschieden` vergleicht Steiermark (`false`, Vollzeit) mit Salzburg; Tirol fehlt, und der Docstring sagt
    nicht, dass die Steiermark für Vollzeit gerechnet ist. Außerdem ist „angeordnet“ gegen „noch nicht geregelt“ ein Vergleich verschiedener
    Ausgangstypen (`Begruendung` der Steiermark mit Schriftform, `Begruendung` Salzburgs ohne). Formulierung: „Salzburg zwei Jahre, Tirol und
    Steiermark ein Jahr (Steiermark bei Teilzeit unter der Hälfte zwei)“.

12. **Klasse 2: Vergleich, „Teilzeit in Salzburg“.** `Vergleich.lean:28-29`. Die Teilzeit-Verlängerung der Schwelle steht in § 35 Abs 1
    GVBG (Steiermark), nicht in Salzburg; § 116 Abs 1 Gem-VBG kennt sie nicht. Es muss „Teilzeit in der Steiermark“ heißen.

13. **Klasse 3: Sätze, die nur Definitionen entfalten (`rfl`), nicht gekennzeichnet.** `Vergleich.lean:36-42` (`frist_gleich_drei`) und
    `:44-48` (`befristung_gleich_sbg_stmk`) sind `rfl`-Beweise über wortgleich abgeschriebene Definitionen. Das sagt zwar der Kopf („so stark,
    wie die Abschrift“), aber nach AGENTS sind solche Sätze im Docstring als Entfaltung zu kennzeichnen und nicht als Befund in der
    Modultabelle zu führen (`Vergleich.lean:32`: „`frist_gleich_drei`, `befristung_gleich_sbg_stmk`“). Der eigentliche Wert wäre eine
    Prüfung der Abschriften gegen den Wortlaut (die Grenzsätze), nicht die Gleichheit der drei Kopien.

14. **Klasse 2: Frage Salzburg Probezeit beginnt mit „Ja“, obwohl die Antwort im Modell offen ist.**
    `Fragen/GemeindeVertragsbedienstete.lean:18-22`. „Darf die Probezeit bis zum 1. April 2027 dauern? Antwort: Ja, die Höchstdauer … ist
    eingehalten. Ob die Dauer im Verhältnis … steht, ist eine Wertung und bleibt offen.“ Der Satz beweist nur
    `probezeitHoechstdauerEingehalten … = true`; die Frage nach dem Dürfen ergibt im Modell `probezeitWirksam … .offen = .offen`
    (`Sbg:143-144`, § 10a Satz 2 „muss im Verhältnis … stehen“). Die Antwort muss mit „Offen“ beginnen und nennen, dass nur die Höchstdauer
    feststeht (zusätzlich Befund 2: Endtag).

15. **Klasse 3: Tirol, Zählung und Lücken bei § 6.** `Tir:67` und `:19-21`. „§ 6 Abs 5 Satz 3 (Fünf-Jahres-Grenze bei Vertretungen)“:
    Die Fünf-Jahres-Regel ist der vierte Satz („Übersteigt die gesamte Dienstzeit … fünf Jahre …“); Satz 3 ist die Anrechnung früherer Zeiten
    („Für Ansprüche aus solchen Dienstverhältnissen …“), die nirgends genannt ist. Auch § 6 Abs 3 („Das Dienstverhältnis gilt nur dann als auf
    bestimmte Zeit eingegangen, wenn …“) steht nicht in „Nicht modelliert“. Der Kopf zitiert Abs 5 mit „…“-Auslassungen, die Auslassungen
    sind kenntlich; das ist in Ordnung.

16. **Klasse 3: Steiermark, Überschrift des Zitats.** `Stmk:22` („§ 35 Abs 1 und 2 GVBG … Auszug“). Zitiert sind Abs 1 Satz 1 und Satz 2;
    Abs 2 (Kündigungsgründe) ist nicht zitiert und steht unter „Nicht modelliert“ (`:65`). Überschrift „Abs 1“ genügt.

17. **Klasse 2: Salzburg, Rechtsprechungsabschnitt zu allgemein.** `Sbg:53-58`. „vier allgemeine Rechtssätze … (RS0105940, RS0117960,
    RS0106298, RS0029652), deren Beisätze Fälle nach dem Gem-VBG Salzburg betreffen“. Im Zwischenspeicher nennen nur RS0105940 und RS0029652
    einen Beisatz zum Salzburger Gem-VBG 2001 (je § 116 Abs 2 Z 1); RS0117960 bezieht sich auf das NÖ Gemeinde-Vertragsbedienstetengesetz
    1976, RS0106298 auf das Steiermärkische (Beisatz T25) und die Vertragsbedienstetenordnung der Stadt Wels. Der Satz „deren
    Beisätze Fälle nach dem Gem-VBG Salzburg betreffen“ gilt also nicht für alle vier.

18. **Klasse 3: Name des Ausgangs `muendlichOhneGrund`.** `Tir:91-101`. Wortlaut: „kann … auch mündlich und ohne Angabe des Grundes
    kündigen“ (Zusatzmöglichkeit, nicht Ausschluss der Schriftform). Der Ausgang heißt „mündlich ohne Grund“ und der Docstring „Unter einem Jahr:
    mündlich, ohne Angabe des Grundes“, was wie eine Vorschrift klingt. Besser „darf auch mündlich ohne Grund“. Die Frage
    (`Fragen:30-34`) sagt es richtig („auch mündlich“).

19. **Klasse 4: Verweis § 8 Abs 6 GVBG.** `Stmk:40-42`. Wortlaut Abs 6: „Wird das Dienstverhältnis über die in Abs. 2 erster bis dritter Satz
    geregelten Zeiträume hinaus fortgesetzt, wird es so angesehen, wie wenn es von Anfang an auf unbestimmte Zeit eingegangen worden wäre.“
    Abs 2 (Auslandsverwendung) hat keine Zeiträume im Sinn der Befristung und nur zwei Sätze; die Befristungssätze stehen in Abs 4 (Satz 1 bis 3
    betreffen Befristung, Verlängerung und zweite Karenzvertretung, was zum Wortlaut „erster bis dritter Satz“ passt). Der Kopf sagt dazu nichts
    Falsches; die Aussage, ob Fehler oder Überbleibsel, ist als ungeklärt gekennzeichnet. Hinweis: Das Modell gibt als Ergebnis nur ein `Bool`;
    die Rechtsfolge „gilt als unbefristet“ (Abs 6) ist nicht ausgewiesen, aber in `Sbg:150-151` als Docstring genannt.

20. **Klasse 4: Wortlaut der Zitate und Staffel.** Alle „…“-Zitate in den drei Köpfen stehen wörtlich im Quelltext (§ 10a, § 11 Abs 1 und 2,
    § 116 Abs 1, § 117 Sbg; § 6 Abs 4 bis 6, § 94 Abs 1, § 95 Abs 1 und 2 Tir, bestätigt auch gegen LTI40051640; § 8 Abs 4, § 35 Abs 1, § 36
    Abs 1 und 2 Stmk). Die Staffel (`< 6`, `< 12`, `< 24`, `< 60`, `< 120`, `< 180`) stimmt in allen drei Gesetzen mit dem Wortlaut („weniger
    als 6 Monaten 1 Woche, 6 Monaten 2 Wochen, 1 Jahr 1 Monat …“); die Grenzen 5/6, 11/12, 23/24 sind richtig. Begründungsschwellen
    (`24 ≤ d` Sbg, `12`/`24` Stmk, `< 12` Tirol) stimmen mit „ununterbrochen zwei Jahre“, „1 Jahr“, „2 Jahre (Teilzeit)“, „ein Jahr“; `<` gegen `≤`
    ist an allen Stellen richtig. Dokumentnummern und Inkrafttreten (LSB40027299 08.07.2023, LSB40026929 01.01.2023, LSB40031481 01.08.2026,
    LSB40026972 01.01.2023, LTI40049691 18.11.2023, LTI40032282 01.01.2012, LST40030905 16.06.2023, LST40027538 14.10.2020, LST40027539
    09.10.1962) stimmen. Hausstil (‚…‘ für eigene Wörter, „…“ nur für Wortlaut): keine Verstöße gefunden.

## Was geprüft wurde

* Alle `def`s, Ausgangstypen und Sätze der drei Gesetzesmodule gegen den Quelltext der Paragraphen (Sbg §§ 10a, 11, 116, 117; Tir §§ 6, 94, 95;
  Stmk §§ 8, 35, 36), mit besonderem Blick auf Staffelgrenzen, `<` gegen `≤`, Rundung in vollen Monaten und Ausgänge ‚nicht geregelt‘.
* Jedes Zitat in „…“ der drei Modulköpfe wörtlich gegen die Dateien `*.html.txt` (und für Tirol § 6 gegen `LTI40051640` im Zwischenspeicher).
* Lesarten und Umkehrschlüsse (Befunde 1, 2, 3, 6), Rechtsprechungsabschnitte (Befund 17) gegen die gespeicherten Rechtssätze.
* Befunde der Köpfe und die Sätze in `GemVBG/Vergleich.lean`: was jeder Satz tatsächlich beweist (Befunde 4, 8, 10, 11, 13).
* Die sechs Fragen: Antwortanfang gegen den beweisenden Satz (Befund 14 zur Salzburger Probezeit; die übrigen fünf passen: Tirol Probezeit
  bis April und Tirol mündlich elf Monate beweisen genau die Aussage, Steiermark elf Monate „Offen“ passt zu `nichtGeregelt`, Salzburg
  Befristung und Salzburg Frist 62 Monate sind richtig).
* Der Verweis in § 8 Abs 6 GVBG (Befund 19).
* Nicht modelliert: Regeln, die den modellierten Satz betreffen (Befunde 4, 5, 6, 7, 15).
* Nicht geprüft: Lean-Kompilierung (kein Bau durchgeführt), Rechtsprechung außerhalb der gespeicherten Listen, Webseite, Gate.

## Erledigung

| Befund | Was geschah |
|---|---|
| 1 Tirol „nur der erste Monat“ | Als Lesart (Umkehrschluss) im Kopf und in der Frage ausgewiesen; die Frage sagt, dass der Wortlaut nur die Befugnis nennt |
| 2 Endtag der Probezeit | Lesart im Kopf aller drei Module: die Probezeit gilt bis einschließlich `ende`; Grenzsätze und Fragen auf den letzten zulässigen Tag umgestellt (31. März, 31. Jänner) |
| 3 Verlängerung in vollen Monaten | Lesart im Kopf von SbgGVBG und TirGVBG ausgewiesen: ein angefangener Monat wird nicht gezählt, der Text schweigt |
| 4 Karenz-Ausnahmen als `false` | `befristungVerlaengerung` in Salzburg und Steiermark gibt jetzt `BefristungAusgang` mit `ausnahmeNichtModelliert` (Tatsache `ausnahme`); Typ im gemeinsamen Modul `GemVBG.Frist` |
| 5 Steiermark Nicht modelliert | Sätze 3, 5 und 6 des § 8 Abs 4 einzeln genannt; Befund „Wortlaut stimmt überein“ auf die Höchstdauer und die Befristung eingeschränkt |
| 6 Salzburg § 116 Satz 1 und 3 | Im Kopf als Lesart (Schriftform nicht als Ausschluss) und unter „Nicht modelliert“ genannt |
| 7 Salzburg „Nicht modelliert“ zu § 116 Satz 4 | Umformuliert: modelliert ist der Ausgang, nicht gerechnet ist die Frist befristeter Verhältnisse |
| 8 Befund „nie kürzer“ bei Wochenfristen | Ordnungsschlüssel `Frist.schluessel` (Wochen 1 bis 2, Monate ab 1001); Monotonie beweist die Wochenstufen mit; `stmk_frist_grenzen` ergänzt |
| 9 „Kalenderwoche“ bei Tirol | Im Kopf von `GemVBG/Frist` ausgewiesen, dass die Endtermin-Regel nicht Teil des Typs ist; Tirol sagt „Woche“ |
| 10 Probezeit nur Salzburg gegen Tirol | `probezeit_gleich_sbg_stmk` (Entfaltung) und `probezeit_tirol_kuerzer` mit allen drei Gesetzen |
| 11 Begründungsschwelle Vergleich | Satz nennt Tirol, Steiermark (Vollzeit) und Salzburg einzeln; Teilzeit-Satz `stmk_teilzeit_bei_zwoelf` |
| 12 „Teilzeit in Salzburg“ | Im Vergleich auf die Steiermark geändert |
| 13 `rfl`-Sätze | Als Entfaltung (ausgewiesen) im Docstring; aus der Modultabelle genommen |
| 14 Frage Salzburg Probezeit „Ja“ | Antwort „Offen“; Satz beweist die Wertung `.offen` bei eingehaltener Höchstdauer |
| 15 Tirol § 6 Zählung | Nicht modelliert: Abs 3 und Abs 5 Satz 4 (Fünf-Jahres-Grenze) genannt; Satz 3 als Anrechnung beschrieben |
| 16 Stmk Zitat „Abs 1 und 2“ | Auf „Abs 1“ geändert (nur Abs 1 zitiert) |
| 17 Salzburg Rechtsprechung zu allgemein | Im Kopf nach Gericht und Rechtssatz aufgeschlüsselt (zwei betreffen Salzburg, RS0117960 NÖ, RS0106298 Steiermark) |
| 18 `muendlichOhneGrund` | Docstring: „darf auch … (Zusatzmöglichkeit)“; Name bleibt |
| 19 Verweis § 8 Abs 6 | Bleibt Klasse 4: nicht als Fehler gemeldet, Lesart im Kopf ausgewiesen |
| 20 Wortlaut und Staffel | Kein Eingriff nötig (Klasse 4) |

Eigene Phrasen in ‚…‘ umgestellt, Wortlaut in „…“ belassen (Hausstil). Alle Module bauen unter `--wfail`.

# Review 2026-12-21: SeilbG Konzession, GütbefG Gültigkeitsdauer, SchFG Befähigung, Fragen Verkehrsrecht

Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md` gegen die gespeicherten RIS-Texte (SeilbG, GütbefG, SchFG
§§ 10 und 125, SeilGV BGBl. II Nr. 224/2024, VwGH-Rechtssatzliste). Wortlaut-Zitate in „…“ aller vier Dateien stimmen mit
den Texten überein (SeilbG § 25 Abs 1 und 2, § 27 Z 2, § 28 Abs 1, 3 und 4, § 43 Abs 2, § 49a Abs 2; GütbefG § 5 Abs 1a Satz 1,
§ 7a Abs 2, § 7b Abs 2; SchFG § 10 Abs 3, § 125 Abs 2 Schluss; SeilGV § 19; Anmerkung zum Inkrafttreten). Die Zusammenfassung
der SeilGV § 4 Abs 2 und 3 im Dateikopf ist sachlich richtig. Die Grenzen der Fenster sind richtig gelesen (siehe unten, was
in Ordnung ist). Es wurde nicht gebaut; geprüft wurde durch Lesen.

## Fehler

### F1. `Fragen/Verkehrsrecht.lean`, `frage_seilbahn_einstellung`: Frage und Modellaufruf passen nicht zusammen
Die Frage sagt: „Mein Seilbahnbetrieb war 10 Monate eingestellt, ich nehme ihn 13 Monate nach dem Ende der Einstellung wieder
auf. Droht die Entziehung?“ Antwort „Nein: binnen drei Monaten nach dem Ende der Einstellungsfrist“. Der Lean-Satz ruft
`einstellungsFolge 10 13 false` auf: `ende = 10`, `wiederaufnahme = 13`, also drei Monate nach dem Ende. Nach dem Text der Frage
liegt die Wiederaufnahme 13 Monate nach dem Ende (`wiederaufnahme = 23`), und das Modell ergäbe `.entziehung`. Die Antwort „Nein“
widerspricht dem Fragetext; der Satz beweist etwas anderes als gefragt. Wortlaut § 27 Z 2: „bei zeitlich begrenzter
Betriebseinstellung der öffentliche Verkehr nicht binnen drei Monaten nach Ablauf der Einstellungsfrist aufgenommen wird“.
Fix: Frage auf „drei Monate nach dem Ende der Einstellungsfrist“ ändern (die „10 Monate eingestellt“ sind für den Satz ohnehin
nur der Monat des Fristendes).

### F2. `Fragen/Verkehrsrecht.lean`, `frage_seilbahn_generalrevision`: Antwort „Ja“ ist überzogen
Die Frage lautet, ob eine Seilbahn „spätestens nach 40 Jahren generalrevidiert werden“ muss; die Antwort „Ja, … spätestens 480
Monate … fällig (§ 49a Abs 2 SeilbG)“ steht ohne Vorbehalt. Das Modul selbst sagt im Befund `generalrevisionFrist`, dass die
SeilGV in § 4 Abs 2 und 3 abweichende Fälligkeiten setzt. Beispiele aus dem Text: § 4 Abs 2 Z 3 „bei Seilbahnen, welche
wiederaufgestellt wurden, binnen 30 Jahren ab dem Tag der Erteilung der Betriebsbewilligung“ (früher als 40 Jahre); § 4 Abs 3
Z 2 „… hat binnen drei Jahren / vier Jahren … nach Inkrafttreten dieser Verordnung zu erfolgen“ (später); § 4 Abs 5 und 6
(Fristverlängerung); § 49a Abs 1 nimmt Schlepplifte aus. Für die Seilbahn der Frage (nur „im Monat 0 erstmals bewilligt“) ist „Ja,
spätestens 40 Jahre“ daher nicht gedeckt. Antwort muss lauten „Die gesetzliche Grundfrist beträgt 40 Jahre; die
Fälligkeit im Einzelfall richtet sich auch nach § 4 SeilGV und ist nicht modelliert“. Die Behauptung, § 49a Abs 2 sei eine
vollständige Regel, kommt im Modul selbst nicht vor (dort ehrlich als „Grundfrist“); der Fehler liegt in der Frage.

### F3. `SeilbG/Konzession.lean`: genannte Sätze gibt es nicht, und Satzzitat § 28 Abs 3 falsch
(a) Im Befund und in der Modultabelle steht `entscheidung_spaet_verlaengert`. Es gibt nur die Definition
`entscheidungSpaetVerlaengert` und den Satz `entscheidung_spaet_verlaengert_grenze`. Ebenso steht in der Modultabelle
`generalrevision_frist`; vorhanden sind `generalrevisionFrist`, `generalrevision_frist_abstand` und
`generalrevision_erste_frist`. Der Befund nennt damit einen Satznamen, der nicht existiert.
(b) Der Docstring von `entscheidungSpaetVerlaengert` zitiert „§ 28 Abs 3 Satz 1 (Entscheidungsfrist)“. Die Rechtsfolge steht in
Satz 2: „Wird über einen rechtzeitig eingebrachten Antrag nicht spätestens sechs Monate vor Ablauf der Konzessionsdauer
entschieden, so gilt, sofern die Fristüberschreitung nicht auf das Verhalten des Antragstellers zurückzuführen ist, diese als auf
ein Jahr verlängert.“ Satz 1 ist „Der Verlängerungszeitraum ist im Einzelfall unter Berücksichtigung der öffentlichen Interessen
festzulegen.“ Das Modul führt in „Nicht modelliert“ selbst Satz 1 als Verlängerungszeitraum, widerspricht sich also.

### F4. `SeilbG/Konzession.lean`, `entscheidungSpaetVerlaengert`: Wertung als `Bool`, Ergebnis ohne Offen-Ausgang
`antragstellerVerursacht : Bool` ist die Wertung „Fristüberschreitung … auf das Verhalten des Antragstellers zurückzuführen“
(Zurechnung, unbestimmter Rechtsbegriff). Nach AGENTS.md (Wertungen als `Wertung` mit Voreinstellung `.offen`, keine stille
Projektion auf `Bool`) gehört dort `Wertung`, und das Ergebnis braucht einen offenen Ausgang (`ja`/`nein`/`offen`, mit
`…W`-Sicht). Das Ergebnis ist `Bool`; `false` heißt hier gleichzeitig „Frist nicht überschritten“, „Antrag nicht rechtzeitig“,
„Verordnung nicht in Kraft“ und „Antragsteller verursacht“. Der Dateikopf behauptet aber: „ist die Eingabe `false`, liefern
sie `false` bzw. `none`, nicht ‚nein‘“. `false` ist hier genau das ‚nein‘. Das Beispiel `entscheidungSpaetVerlaengert true true 100
99 true = false` zeigt: `true` für den Antragsteller entscheidet die Wertung stillschweigend. Außerdem ist `rechtzeitig : Bool`
nicht mit `verlaengerungsAntrag` verknüpft (jeder Aufrufer kann `true` behaupten); es ist ein Scheinparameter neben der Funktion,
die ihn berechnen würde. Fix: `Wertung`-Eingabe, Dreiwert-Ergebnis, `rechtzeitig` aus `verlaengerungsAntrag … = .rechtzeitig` ableiten.

## Hinweise

### H1. `SeilbG/Konzession.lean`, `verlaengerungsAntrag`: Antrag nach Ablauf wird „verspätet, aber zulässig“
Bei `eingang > ablauf` ist `vorAblauf = 0` und das Ergebnis `.verspaetet` (Enum-Doc: „zulässig, gilt aber als verspätet
eingebracht“). Der Text sagt nur, ein Antrag weniger als ein Jahr vor Ablauf sei zulässig und gelte als verspätet; § 28 Abs 3
Satz 3 spricht von einem Antrag, über den „die Behörde nicht vor Konzessionsablauf“ entscheiden kann. Zu einem Antrag nach Ablauf
schweigt der Text (§ 26 Z 1: Konzession erlischt „mit Zeitablauf“). Der Docstring nennt den Fall, wertet ihn aber als `verspaetet`
statt als „nicht geregelt“. Der Satz `verlaengerungsAntrag_gdw` schließt ihn mit `eingang ≤ ablauf` aus, die Definition nicht.
Ebenso: Befund und Enum nennen „zuFrueh“ als „nicht zulässig“, der Text sagt nur „kann frühestens drei Jahre vor Ablauf … gestellt
werden“ (die Rechtsfolge eines zu frühen Antrags steht nicht da).

### H2. `SeilbG/Konzession.lean`, `einstellungsFolge` und Satz `einstellung_rechtzeitig_nie_entzug`
(a) Der Docstring des Satzes sagt „bleibt die Konzession unabhängig von einer Verlängerung bestehen“; bewiesen ist nur
`= .keineEntziehung` nach Z 2. Entziehung nach § 27 Z 1 und Z 3 und Erlöschen nach § 26 (etwa Z 3, gänzliche Einstellung) bleiben
möglich. Der Befundtext („keine Entziehung nach § 27 Z 2“) ist richtig, Docstring und Name `…_nie_entzug` sind weiter gefasst.
(b) `verlaengert` heißt im Docstring der Funktion „gewährt“, im Konstruktor `.offen` „beantragt“; für `.offen` ist „gewährt“
richtig (dann ist die Dauer offen), „beantragt, noch nicht entschieden“ ist ein anderer Fall. Die Eingabe sollte eine Bedeutung haben.
(c) Es gibt keine Eingabe „nie aufgenommen“; nur eine große Zahl lässt das ausdrücken. Das ist akzeptabel, wäre aber zu nennen.

### H3. `SeilbG/Konzession.lean`, `generalrevisionFrist`: Zählweise der Folgefristen ist eine nicht ausgewiesene Lesart
§ 49a Abs 2: „spätestens 40 Jahre nach Erteilung der erstmaligen Betriebsbewilligung für die Seilbahn, sodann wiederkehrend alle
30 Jahre“. Das Modell rechnet die k-te Frist als `bewilligung + 480 + 360 * k`, also vom Plan, nicht von der tatsächlichen
Durchführung. Der Text legt das nicht fest (SeilGV § 4 Abs 3 Z 3 regelt es nur für die Übergangsfälle „vom Ablauf der jeweiligen
Frist“; § 49a Abs 3 erlaubt die Verschiebung des Bezugszeitpunkts). Nach AGENTS.md (offene Lesarten) gehört die Lesart in den
Docstring, mit Beispiel. Der Satz `generalrevision_frist_abstand` ist eine Entfaltung der Definition (rfl-artig), im Docstring
nicht als solche ausgewiesen; das Gleiche gilt für `generalrevision_erste_frist`. Die „Nicht modelliert“-Liste nennt SeilGV § 4
Abs 2 und 3, nicht Abs 4 (Ersatztag bei unbekannter Betriebsbewilligung), Abs 5 und 6 (Fristerstreckung um bis zu drei Jahre,
Verlängerung bis zur Behördenbestätigung); der Befund sagt „abweichende Fälligkeiten“ zu Abs 2 und 3 allein. Zur Frage der
Vollständigkeit: das Modul behauptet nirgends, § 49a Abs 2 sei vollständig; es sagt ausdrücklich „nur die Grundfrist“. Das ist
ehrlich (siehe F2 für die Frage).

### H4. `SeilbG/Konzession.lean`: Kopf und Modultabelle nennen §§ 25, 26 und 43 Abs 2 ohne Modell
Die Modultabelle führt `§§ 25, 26, 27 Z 2, 28, 43 Abs 2, 49a Abs 2`. Modelliert sind nur § 27 Z 2, § 28 und § 49a Abs 2. § 25 Abs 2
(„höchstens dreijährige“ Betriebseröffnungsfrist) und § 43 Abs 2 („höchstens jedoch dreijährige Frist“) stehen im Zitatteil, aber
weder als Definition noch in „Nicht modelliert“ (dort nur § 25 Abs 2 zweiter Teil); § 26 wird gar nicht zitiert. Entweder
modellieren (Höchstgrenze mit `≤`, beidseitig getestet) oder unter „Nicht modelliert“ nennen und aus der Tabelle nehmen.
Die Rechtsprechungsangabe „alle im Sachgebiet ‚93 Eisenbahn‘“ stimmt nicht ganz: Treffer 3 trägt zusätzlich „40/01
Verwaltungsverfahren“ und EU-Recht. Zwanzig Treffer stimmt.

### H5. `SchFG/Befaehigung.lean`, `aussetzungDauer`: Beobachtungszeitraum
(a) Der Wiederbeginn nach Ablauf des Zeitraums (`erster + 60 < jetzt → some 6`) ist im Text nicht angeordnet („Beobachtungszeitraum von
fünf Jahren ab dem ersten Anlassfall“); er steht im Befund als Lesart, aber weder im Docstring der Funktion noch im Docstring von
`aussetzung_neues_fenster` (dort: „beginnt ein neuer Zeitraum“ ohne „Lesart“). Die Grenze bei genau 60 Monaten (mitzählend) ist
nur in der Annahme (3) als Lesart genannt, nicht im Docstring. Beide sind fest verdrahtet und nicht als Eingabe führbar (AGENTS.md:
offene Lesarten). Der Satz `aussetzung_neues_fenster` zeigt den Unterschied an Beispielen (60 und 61), das ist gut.
(b) Annahme (4) („die Liste enthält nur Anlässe, die noch zählen“) widerspricht dem Zweig `erster + 60 < jetzt` und dem Satz
`aussetzung_neues_fenster` (`[0]` bei 61: der Anlass 0 zählt dann nicht mehr). Gibt der Aufrufer die Anlässe `[0, 70]` und fragt für
`jetzt = 75`, liefert die Funktion `some 6`; nach der eigenen Lesart wäre 70 der erste Anlass eines neuen Zeitraums und 75 sein
erster Wiederholungsfall (`some 12`). Der Fall liegt nicht im Test. Entweder die Funktion auf die Annahme prüfen oder den neuen
Zeitraum richtig bilden.
(c) Das Modell lässt jeden Anlass gleich zählen (Z 1, 2 und 3). Ob ein „Wiederholungsfall“ einen Anlass derselben Ziffer voraussetzt,
sagt der Text nicht; der Dateikopf nennt die Vereinfachung, aber nicht als Lesart. Die Zeitangaben sind ganze Monate, obwohl der Text
Jahre und Anlassfälle (Tage) unterscheidet; die Regel „Eingaben in der kleinsten Einheit“ spricht für Tage.
(d) `aussetzung_werte` beweist nur, dass das Ergebnis aus {6, 12, 24} stammt; ein Tausch von 12 und 24 fiele im Satz nicht auf
(nur im `example`). Als Schlüsselsatz in der Tabelle schwach.

### H6. `SchFG/Befaehigung.lean`, § 10 Abs 3
`schifferausweis_hoechstens_fuenf_jahre` beweist nur zwei Obergrenzen, nicht `= min a 60`; der Befund „endet mit dem Aufenthalt“
sagt zu viel für „≤“ (ein Ausweis von 1 Monat bei 36 Monaten Aufenthalt erfüllt den Satz auch). Der Satz zu „nie nach fünf Jahren“
ist richtig, die Bezeichnung „endet mit“ wäre durch `schifferausweisFremde a = min a 60` zu decken. Zur Frage
`frage_schifferausweis_fremde`: Die Antwort „Nein, höchstens fünf Jahre“ lässt Satz 2 aus („innerhalb dieser Frist ist eine
zweimalige Verlängerung zulässig“); ob „innerhalb dieser Frist“ die Gesamtdauer begrenzt, sagt der Text nicht. Das Modul nennt Satz 2
als nicht modelliert; die Frage sollte „die erste Befristung“ sagen.

### H7. `GuetbefG/Gueltigkeitsdauer.lean`
(a) Befund `lizenz_haelt_laenger`: „Wer beide am selben Tag erhält, hat die Fahrerbescheinigung früher abgelaufen.“ Der Satz beweist
nur die schwache Richtung (`gilt die Bescheinigung noch, gilt auch die Lizenz`), nicht dass sie strikt früher abläuft; das zeigt
erst `gemeinschaftslizenz_grenze` zusammen mit `fahrerbescheinigung_grenze` an einem Beispiel (Monat 60: Lizenz gültig,
Bescheinigung nicht). Befund-Wortlaut an den Beweis anpassen oder einen strikten Satz ergänzen.
(b) `nachweis_faellig` und `generalrevision_erste_frist` entfalten nur die Definition und sind nicht als solche ausgewiesen; als
Schlüsselsatz in der Modultabelle (AGENTS.md) ist `nachweis_faellig` nicht tragend. `nachweisFaellig erteilt 0` ergibt
`erteilt`, der Docstring verlangt `k ≥ 1`, die Funktion erzwingt es nicht (gegen die genannte Lesart „nicht schon sofort“).
(c) Der Text von § 5 Abs 1a Satz 2 (Überprüfungen bei Erteilung einer Gemeinschaftslizenz gelten als Überprüfung) ist unter „Nicht
modelliert“ genannt, aber die Frage `frage_konzession_nachweis` antwortet „Ja“ ohne Vorbehalt. Satz 2 nimmt dem Satz 1 nichts, aber
die Frage prüft nur „fällig nach 120 Monaten“. Unproblematisch, nur anmerken.
(d) Rechtsprechung: „Nicht abgefragt“ ist ehrlich, die Suchform wird in `R5-justiz-…` als unklar genannt. In Ordnung.

### H8. `Fragen/Verkehrsrecht.lean`
Kopf und Überschrift nennen „Seilbahn, Güterbeförderung“, der Block „Schifferausweis und Befähigungszeugnis“ (SchFG) fehlt in
Titel und Einleitung. Die Fragen zu den Schwellen (`frage_seilbahn_verlaengerung_jetzt`: 30 Monate vor Ablauf; `…_spaet`: acht
Monate) stimmen mit dem Modell und dem Text überein. `frage_befaehigung_aussetzung`: „dritter Vorfall … zwei Jahre“ stimmt mit dem
Modell; der Vorbehalt „im Modell, jeder Anlass zählt gleich“ steht im Kopf der Datei nicht.

## In Ordnung (geprüft, nichts zu beanstanden)
* Fenster § 28 Abs 1 und 4: `36 < vorAblauf → zuFrueh`, `12 ≤ vorAblauf → rechtzeitig`: „frühestens drei Jahre vor“ und „spätestens
  ein Jahr vor“ sind beide als eingeschlossen gelesen; `verlaengerungsAntrag_gdw` (mit `eingang ≤ ablauf`) und
  `verlaengerung_grenzen` (64/63 und 88/89 bei Ablauf 100) stimmen. Lesart ist in Annahme (2) genannt.
* § 28 Abs 3 Satz 2: `ablauf < entscheid + 6` ist „nicht spätestens sechs Monate vor Ablauf“; genau sechs Monate vorher löst nichts
  aus (94 `false`, 95 `true`). Die Bedingung „Verhalten des Antragstellers“ ist eingebaut (aber als `Bool`, siehe F4).
* § 27 Z 2: Drei-Monats-Grenze `wiederaufnahme ≤ ende + 3` beidseitig getestet (13 und 14); Verlängerungsdauer offen statt erfunden.
* Inkrafttreten: Der Dateikopf gibt Anmerkung und SeilGV § 19 richtig wieder; Abs 1 und 4 von § 28 hängen nach der Anmerkung nicht an
  der Verordnung, nur Abs 2 und 3 (das Modell koppelt nur Abs 3 an `inKraft`, richtig).
* GütbefG §§ 5 Abs 1a, 7a Abs 2, 7b Abs 2: 120 und 60 Monate; Grenzfälle 119/120 und 59/60 stimmen mit der gewählten Lesart
  („am Jahrestag abgelaufen“, im Kopf als Lesart genannt).
* SchFG § 125 Abs 2: Werte 6, 12, 24 Monate; dritter Wiederholungsfall `none` statt erfundener Dauer; Grenze 60 (zählt) und 61 (neu)
  in `aussetzung_neues_fenster` mit Lesart in Annahme (3) und im Befund.
* Rechtsprechung: Alle drei Module vermeiden Rechtsprechungssätze ohne gelesenen Text.

## Zusammenfassung
1. Fehler: 4 (F1 Frage Einstellung, F2 Frage Generalrevision, F3 nicht vorhandene Satznamen und falsches Satzzitat, F4 Wertung als Bool).
2. Hinweise: 8 Gruppen (H1 bis H8), darunter die Lesart des Beobachtungszeitraums (H5) und Modultabelle ohne Modell für §§ 25, 26, 43 (H4).
3. Die Module sollten so nicht gepusht werden: F1 bis F4 zuerst beheben (F1 und F2 sind falsche Antworten, F3 falsche Bezeichner, F4 Verstoß gegen Wertungsregel); die Hinweise können gesammelt folgen.

## Erledigung

| Fund | Erledigung |
|---|---|
| F1 `frage_seilbahn_einstellung` | Fragetext auf die absoluten Monate der Lean-Funktion umgestellt (Einstellungsfrist endet im 10. Monat, Wiederaufnahme im 13. Monat, drei Monate danach). Antwort „Nein“ bleibt. |
| F2 `frage_seilbahn_generalrevision` | Frage nennt die gesetzliche Grundregel des § 49a Abs 2; die Antwort sagt, dass die SeilGV § 4 andere Fälligkeiten setzt und die Frage das nicht beantwortet. |
| F3 Befund und Modultabelle, § 28 Abs 3 | Befund und Modultabelle nennen die tatsächlichen Deklarationen (`entscheidungSpaetVerlaengert`, `entscheidung_spaet_verlaengert_grenze`, `generalrevisionFrist`, `generalrevision_erste_frist`). Die Rechtsfolge wird als § 28 Abs 3 Satz 2 zitiert. |
| F4 `entscheidungSpaetVerlaengert` | `rechtzeitig` ist kein freier Parameter mehr, sondern wird als `VerlaengerungsAntrag` übergeben und mit `decide (antrag = .rechtzeitig)` geprüft. `antragstellerVerursacht` ist als Tatsache ohne Voreinstellung im Docstring benannt. Der Rückgabewert `false` heißt nur „tritt nicht ein“. Ein Beispiel für `.verspaetet` ergänzt. |
| H1 Antrag nach Ablauf | Im Docstring von `verlaengerungsAntrag` als Lesart gekennzeichnet; Annahme (4) im Befund. |
| H2 Einstellung | Docstring sagt jetzt „keine Entziehung nach § 27 Z 2“; Entziehung nach Z 1 und 3 als nicht modelliert genannt. |
| H3 Folgefristen | Satz `generalrevision_frist_abstand` und `generalrevision_erste_frist` als „ausgewiesen“ gekennzeichnet; die Zählweise der Folgefristen bleibt Grundfrist-Lesart. |
| H4 Modultabelle | Auf die modellierten Paragraphen beschränkt (§§ 27 Z 2, 28 Abs 1, 3, 4, 49a Abs 2). §§ 25, 26, 43 Abs 2 stehen nur noch als Zitat. |
| H5 Beobachtungszeitraum | Docstring nennt die Lesarten (gleich zählend, neuer Zeitraum bei Anlass nach Ende, Grenze zählt mit). Annahme (4) neu gefasst (vollständige Liste, späte Anlässe begründen neuen Zeitraum). |
| H6 § 10 Abs 3 | Befund nur noch die beiden Obergrenzen (Aufenthalt, fünf Jahre); Verlängerungen nicht modelliert. |
| H7 GütbefG | Befund zu `lizenz_haelt_laenger` auf die bewiesene Richtung begrenzt; `nachweis_faellig` und die Nachweis-Funktion als ausgewiesen bzw. mit k ≥ 1 gekennzeichnet. |
| H8 Fragen | Fragetexte an die Module angeglichen (siehe F1, F2). |

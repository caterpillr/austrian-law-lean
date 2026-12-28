# Review: Tiroler Gemeindeordnung 2001, Gemeinderat, Verbände, Gemeindegut, Ortspolizei

Stand 28. Dezember 2026. Unabhängige semantische Prüfung nach `.agents/skills/semantische-pruefung/SKILL.md`. Keine Rechtsauskunft.

## Umfang und Vorgehen

Dateien: `AustrianLawLean/TirGO/{Mandat,Verband,Gemeindegut,Ortspolizei}.lean`, `AustrianLawLean/Fragen/TirGemeindeVerband.lean`.
Gelesen wurden zuerst der Gesetzestext, dann die Module; verglichen wurde mit früheren Fassungen (§§ 18, 22, 73, 129, 135, 141 u. a.), mit dem
Merkblatt des Landes (November 2026) und mit den in der RIS-Gesamtfassung abgedruckten Übergangsbestimmungen. Die unter Klasse 1 genannten
Ausgaben (1 bis 6) wurden mit `#eval` bestätigt. Die Zitate bestehen `tools/zitate.py`.

Klassen: 1 falsches Ergebnis, 2 falsche oder überzogene Prosa, 3 fehlt oder schwach, 4 Wortlaut und Kleinigkeiten.

## Klasse 1: falsche Ergebnisse

### 1. Übergangsbestimmung zur Größe des Gemeinderates fehlt (Art. II Abs 2 LGBl. Nr. 92/2026)

`Mandat.lean`, `mitgliederZahl`, Kopf „Geltungsbeginn“ und „Befunde“.

Die RIS-Gesamtfassung druckt Art. II des Gesetzes LGBl. Nr. 92/2026 ab. Abs 2: „Die Anzahl der Mitglieder der im Zeitpunkt des Inkrafttretens
dieses Gesetzes im Amt befindlichen Gemeinderäte und Gemeindevorstände bleibt bis zur konstituierenden Sitzung jeweils jenes Gemeinderates, der
nach dem Inkrafttreten dieses Gesetzes bei den allgemeinen Wahlen des Gemeinderates und des Bürgermeisters neu gewählt wird, unberührt.“

Das Modell kennt die Bestimmung nicht und wählt die Tabelle allein nach dem Tag der Wahlausschreibung (als eigene Lesart ausgegeben).
Beispiel: Neuwahl nur in einer Gemeinde mit 90 Einwohnern, ausgeschrieben am 1. März 2027, vor den allgemeinen Wahlen.
`mitgliederZahl ⟨2027,3,1⟩ 90 = some 7`. Nach Art. II Abs 2 bleibt die Zahl bis zur Konstituierung des bei den allgemeinen Wahlen gewählten
Gemeinderates unberührt, also neun; zumindest ist das offen. Die Eingabe „allgemeine Wahl“ fehlt. Auch „ab den nächsten Wahlen“ im Befund muss
„ab den nächsten allgemeinen Wahlen“ heißen. Dass Art. II Abs 2 auch die Gemeindevorstände schützt, ist bei `kleine_gemeinde_ein_weiteres` zu nennen.
Zum Vergleich: `TirGO/Aufsicht.lean` nennt Art. II dieses Gesetzes für § 123, für § 22 wurde er nicht gelesen.

### 2. Überprüfungsausschuss: zulässige Besetzung wird verneint

`Verband.lean`, `ueberpruefungsausschussZulaessig`.

§ 138: „Er besteht aus der in der Satzung festgesetzten Anzahl, mindestens aber aus drei Mitgliedern.“ § 133 Abs 1 lit b verlangt eine
Festlegung in der Satzung nur, „wenn diesem mehr als drei Mitglieder angehören sollen“.

Die Funktion verlangt `3 ≤ satzungsZahl`. Sagt die Satzung nichts (Eingabe 0), ergibt `ueberpruefungsausschussZulaessig 0 3 3 = false`, obwohl
drei Gemeinderatsmitglieder der gesetzliche Regelfall sind. Ebenso `2 3 3 = false`, obwohl das Gesetz dann drei verlangt. Die Zahl sollte
`Option Nat` sein und das Soll `max 3 (satzungsZahl.getD 3)`.

### 3. Umlaufbeschluss ohne „in dringenden Fällen“

`Verband.lean`, `beschlussVersammlung`.

§ 135 Abs 5: „In dringenden Fällen können Beschlüsse der Verbandsversammlung auch im Umlaufweg gefasst werden.“ Die Voraussetzung ist weder
Eingabe noch ausgewiesene Annahme; sie fehlt auch in Kopfzitat und „Nicht modelliert“. `beschlussVersammlung false true 5 0 9 = .angenommen`,
auch wenn die Sache nicht dringend ist. Dazu kommt: Die Funktion hat keinen Stichtag, und den Umlaufweg gab es in der am 1. Juni 2022
geltenden Fassung (`LTI40046615`) noch nicht (am 1. Juni 2024, `LTI40049782`, schon).

### 4. Verspäteter Festsetzungsantrag verhindert den Rückstandsausweis

`Verband.lean`, `giltAlsRueckstandsausweis`.

§ 141 Abs 3: „Die Gemeinden können innerhalb von sechs Wochen … die Festsetzung … schriftlich beantragen. Wird ein solcher Antrag nicht
gestellt, so gilt die Mitteilung des Verbandsobmannes als Rückstandsausweis.“ „Ein solcher“ ist der fristgerechte Antrag. Die Eingabe
`antragGestellt : Bool` trägt kein Datum: Zustellung 4. Jänner 2027, Antrag am 1. Juni 2027,
`giltAlsRueckstandsausweis ⟨2027,1,4⟩ ⟨2027,6,1⟩ true = .nein`. Richtig wäre `.ja`. Die Eingabe muss das Antragsdatum sein
(`Option Datum`) und über `festsetzungsantragRechtzeitig` laufen.

### 5. § 18 Abs 2: ohne Erklärung in der Verordnung „außerhalb des Rahmens“

`Ortspolizei.lean`, `geldstrafeImRahmen`.

§ 18 Abs 2: „Wer eine ortspolizeiliche Verordnung übertritt, begeht eine Verwaltungsübertretung und ist vom Bürgermeister mit einer Geldstrafe
bis zu 2.000,- Euro zu bestrafen.“ Abs 2 verlangt keine Erklärung in der Verordnung. Abs 1 gibt der Gemeinde das Recht, „deren Nichtbefolgung
als Verwaltungsübertretung zu erklären“. Ob Abs 2 diese Erklärung ersetzt, ist eine Auslegungsfrage (Art. 118 Abs 6 B-VG). Das Modell
entscheidet sie ohne Lesart: `geldstrafeImRahmen ⟨2027,1,4⟩ false 100 = some false`. Entweder den Parameter streichen oder den Fall als `offen`
führen und die Lesart nennen.

### 6. Zweite Sitzung ohne Obmann und Stellvertreter gilt fest als beschlussfähig

`Verband.lean`, `versammlungBeschlussfaehig`, Satz `zweite_immer`.

§ 135 Abs 3 verlangt für die erste Sitzung Obmann oder Stellvertreter und mehr als die Hälfte. Die weitere Sitzung ist „ohne Rücksicht auf die
Anzahl der anwesenden Mitglieder beschlussfähig“. Erlassen ist damit nur die Zahl. Ob es auf Obmann oder Stellvertreter weiter ankommt,
sagt der Satz nicht. Das Modell sagt `.ja`: `versammlungBeschlussfaehig false true true false 0 9 = .ja` (niemand anwesend). Die Lesart steht
nicht im Abschnitt „Lesarten“. Sie sollte `offen` sein oder ausdrücklich als Lesart mit Beispiel für die Gegenlesart geführt werden; null
Anwesende sind abzufangen.

## Klasse 2: falsche oder überzogene Prosa

### 7. Falsches Datum der früheren Frist in § 141

`Verband.lean`, Kopf „Geltungsbeginn“: „Frist bis 30. Juli statt 31. Juli der Vorauszahlung“. Die frühere Fassung (`LTI40017102`) sagt
„bis spätestens 30. Oktober“, die geltende „bis spätestens 31. Oktober“. Der Monat ist falsch.

### 8. „darf entsenden“, wo das Gesetz „haben … zu entsenden“ sagt

`Verband.lean`, Docstrings von `hoechstensNachAnteil` und `weitere_gdw`, Lesart zu § 135 Abs 1; `frage_weitere_vertreter`.

§ 135 Abs 1: „haben Gemeinden, deren Anteil … mehr als 20 v. H. beträgt, weitere Vertreter in die Verbandsversammlung zu entsenden, höchstens
jedoch einen für je weitere angefangene 10 v. H.“ Der Wortlaut ordnet eine Entsendung an. Merkblatt und Satz 3 („Recht zur Entsendung“) reden
von einem Recht. Diese Spannung sollte genannt werden. „Genau wer mehr als 20 v. H. trägt, darf …“ gibt nur eine Seite wieder. Ungenannt ist auch,
dass bei Neugründung die Anteile nach der Satzung zählen (Satz 2 bzw. 3) und sonst die des vorangegangenen Finanzjahres.

### 9. Docstring beschreibt einen anderen Ergebnistyp

`Verband.lean`, `giltAlsRueckstandsausweis`: „`none`: Ein rechtzeitiger Antrag liegt vor oder die Frist läuft noch.“ Der Typ ist `Wertung`,
ein `none` gibt es nicht, und die Rechtzeitigkeit wird nicht geprüft (Fund 4).

### 10. Befund zu § 18 mit falschem Bild

`Ortspolizei.lean`, „Befunde“: „Eine ortspolizeiliche Verordnung der Gemeinde kann höchstens 2 000 Euro androhen“. Den Rahmen setzt das Gesetz,
nicht die Verordnung. Der genannte Satz `organstrafe_unter_rahmen` beweist nur, dass 40 Euro im Rahmen liegen, und weder den Höchstbetrag noch
den festen Organstrafbetrag.

### 11. „so auch das Merkblatt“ und ungelesene Übergangsbestimmung

`Mandat.lean`, Kopf: Das Merkblatt sagt „ab der nächsten Funktionsperiode des Gemeinderates“. Das stützt die Anknüpfung an die
Wahlausschreibung nicht (Fund 1).

## Klasse 3: fehlt oder schwach

12. `Mandat.verzichtZulaessig`: Die Monatsfrist (§ 26 Abs 2, „spätestens bis einen Monat vor dem beabsichtigten Beginn“) fließt nicht ein. Das
    Ergebnis ist `.ja`, auch wenn zu spät eingebracht wurde. `frage_verzicht_geburt` nennt die Bedingung in der Antwort, beweist sie aber nicht.
    Der Widerruf („Der Widerruf ist endgültig“) fehlt auch in „Nicht modelliert“.
13. `Mandat.erklaerungRechtzeitig` (und `verlaengerungZulaessig`) haben keinen Geltungsbeginn:
    `erklaerungRechtzeitig ⟨2010,3,1⟩ ⟨2010,1,1⟩ = .ja`, obwohl § 26 Abs 2 erst ab 20. November 2021 modelliert ist. Ebenso ohne Stichtag:
    `Verband.festsetzungsantragRechtzeitig` und `giltAlsRueckstandsausweis` (§ 141 ab 12. Juli 2019) sowie `versammlungBeschlussfaehig` und
    `beschlussVersammlung`. Der Postlauf beim Antrag (§ 33 Abs 3 AVG) fehlt in „Nicht modelliert“.
14. `Gemeindegut.anteilCent`: § 141 Abs 4 teilt nach Beiträgen nur, „soweit in der Satzung nichts anderes bestimmt ist“ (Funktion steht in
    `Verband.lean`). Der Vorbehalt ist zwar zitiert, aber weder Eingabe noch Annahme; bei abweichender Satzung liefert die Funktion trotzdem eine
    Zahl. Anders als bei § 135 Abs 1 (`none`).
15. `Verband`: § 135 Abs 3 und § 136 Abs 2 gelten, „soweit in der Satzung nichts anderes bestimmt ist“. Das Modell kennt nur strengere Regeln und
    gibt ohne gesetzliches Quorum `.nein`. § 133 Abs 1 lit d spricht zwar nur von strengeren Voraussetzungen, „anderes“ lässt aber eine zweite
    Lesart zu; sie ist nicht genannt. Ebenfalls offen und ungenannt: ob beratende Mitglieder (§ 136a, externer Obmann) in `mitglieder` der
    Versammlung zählen.
16. `Verband.vereinbarungWirksam`: Die Genehmigung verlangt § 129 Abs 3 Satz 2 nur für Bildung und Änderung, nicht für die Auflösung (Satz 1
    nennt sie). Der Docstring sagt nicht, dass nur die Bildung gemeint ist; für eine Auflösung wäre `.nein` falsch.
17. `Ortspolizei.aushangErfuellt`: Eine Störung, die vor dem Anschlag behoben wurde, verkürzt die Frist:
    `aushangErfuellt ⟨2027,1,10⟩ ⟨2027,1,15⟩ (some ⟨2027,1,1⟩) = some .ja` (fünf Tage). Unmögliche Eingabe abfangen oder das spätere Datum nehmen.
    Außerdem ist unklar, ob `abgenommen` der letzte volle Aushangtag oder der Tag der Abnahme ist. Im zweiten Fall ist der vierzehnte Tag
    (18. Jänner) noch nicht abgelaufen und das feste `.ja` zu früh.
18. `Ortspolizei.bestellungBesteht`: `.ja` auch nach Tod, Widerruf oder Verzicht (§ 60d Abs 1 lit a bis c). Entweder Eingaben ergänzen oder
    nach dem Zeitablauf benennen. `verzichtWirkt` ist nicht angeschlossen.
19. `Gemeindegut.weitererBeitragUmlegbar` und `uebungNachgewiesen`: Der 40. Jahrestag wird fest entschieden (`true` bzw. `.ja`), obwohl der Kopf
    sagt, das sei „nicht untersucht“. Nach AGENTS.md 3.2 soll kein Beispiel ein offenes Ergebnis festlegen; `.offen` am Jahrestag wäre wie bei
    `bestellungBesteht` und `endeImLebensjahr`.
20. `Gemeindegut.darlehenGedeckt`: § 85 Satz 2 („Erforderlichenfalls hat die Gemeinde eine geeignete Sicherstellung zu verlangen.“) fehlt, auch
    in „Nicht modelliert“. `holznutzungZulaessig` heißt „zulässig“, prüft aber weder Recht noch Übung (§ 70 Abs 1); der Name sollte nur den
    Bedarf nennen.
21. `Mandat.waehlbar`: `waehlbar .ueberpruefung true false = true` auch für den Bürgermeister. § 109 Abs 1 ist in `TirGO.Aufsicht.darfImAusschuss`
    modelliert, aber weder Docstring noch „Nicht modelliert“ verweisen darauf.
22. PRUEFBLATT: Die Übergangsbestimmungen der Änderungsgesetze (in der Gesamtfassung abgedruckt) wurden nicht geprüft; § 147 allein genügt
    nicht. „29 bis 59 keine Wirkung“ ist für § 29 (Befangenheit) zu knapp: Über § 140 gilt er sinngemäß für die Verbandsorgane und ändert, wer
    mitstimmt. „Nicht modelliert“ in `Verband.lean` nennt § 140, das Prüfblatt sollte dazu passen.

## Klasse 4: Wortlaut und Kleinigkeiten

23. `Mandat.verzicht_grenzen`: „Vor Ablauf von sechs Tagen wirkt kein Verzicht“. Der Satz beweist `.nein` bis einschließlich sechsten Tag nach
    dem Einlangen, also „vor dem siebenten Tag“.
24. `Ortspolizei.widerruf_volljaehrigkeit_zaehlt_nicht` ist ein `rfl`-Satz über die Hilfsfunktion `merkmalWeggefallen`, die in `widerrufPflicht`
    nicht verwendet wird. Er steht trotzdem als Schlüsselsatz in der Modultabelle.
25. `Verband.vorauszahlungMitgeteilt`: `jahr < 2020` ergibt `.offen`, auch für 2019, obwohl § 141 ab 12. Juli 2019 gilt. Der Grund steht nirgends.
26. `Mandat.lean`, Befund: Der genannte Satz `kleine_gemeinde_ein_weiteres` beweist nur die Vorstandsfolge, nicht „sieben statt neun“ (das ist
    `aenderung_gdw` mit Beispielen).

## Geprüft und richtig

* § 22 Abs 1: beide Tabellen mit allen Stufengrenzen; Monotonie und `aenderung_gdw`.
* § 23 Abs 6, § 24 Abs 2 und 2a: Voraussetzungen der Ersatzwahl, Kreis der Wählbaren.
* § 26 Abs 2: 56 Tage (4. Jänner 2027 bei Termin 1. März 2027), Haushalt und Karenz nur lit b und c, Verlängerung einmal; Monatsfrist mit
  Grenztagen (Kalender nachgerechnet). § 26 Abs 4 und 5: eine Woche mit offenem siebenten Tag.
* § 129 Abs 1, 3 (Bildung) und 5; § 134 Abs 1 (Grenzen 7/8 und 12/13); § 135 Abs 1 Staffel (20 %, 20,01 %, 30 %, 30,01 %) und Satzungsvorbehalt
  am 13./14. November 2026; die Fassung vom 1. Juni 2024 hat den Vorbehalt tatsächlich nicht.
* § 136 Abs 2 mit § 137 Abs 2; § 141 Abs 2, Sechswochenfrist, Aufteilungssatz; § 142.
* § 70 Abs 1 und 2, § 72 (Ende Februar 2027/2028), § 73, § 75 Abs 2, § 81, § 86 Abs 2, § 87.
* § 18 Abs 3; § 60 Abs 5; § 60b Abs 2 und 3; § 60d Abs 2 und 4.
* Vergleich der Fassungen: § 73 nur Abs 3 anders, § 129 nur Abs 8 neu, § 18 nur Abs 3 neu.
* Die Fragen in `Fragen/TirGemeindeVerband.lean` stimmen mit dem Text überein (Einschränkungen: Funde 8 und 12).
* PRUEFBLATT, Stichproben „keine Wirkung“: § 60a (Amtstafel; Form und Löschverbot ändern keine modellierte Rechnung) bestätigt, § 139 und § 27
  Abs 1 bestätigt; § 136a nur mit dem Vorbehalt aus Fund 15.
* Wiederholte Judikaturabfragen (LVwG, § 18 und § 141): je ein Treffer wie angegeben (LVwG-2021/12/3150-4, LVwG-2018/23/0748-11). Der erste
  Text wurde nur auszugsweise gelesen; zur Frage aus Fund 5 wurde darin nichts gefunden.

## Erledigung

| Fund | was geschah |
|---|---|
| 1 | Eingabe `allgemeineWahl`; andere Wahl ab 14. 11. 2026 nur beantwortet, wo beide Tabellen gleich sind, sonst `none`; Art II Abs 2 im Kopf (eigene Worte), Befund neu |
| 2 | `satzungsZahl : Option Nat`, Soll `max 3` |
| 3 | Eingabe `dringend` (ohne Dringlichkeit im Umlauf abgelehnt), Stichtag ab 30. 6. 2025 |
| 4 | Antragstag statt `Bool`; verspäteter Antrag zählt wie keiner |
| 5 | ohne Erklärung `offen`, über 2 000 Euro `nein`; Lesart genannt |
| 6 | weitere Sitzung ohne Obmann oder ohne Anwesende `offen`; Lesart genannt |
| 7 | 30. statt 31. Oktober |
| 8 | Wortlaut und Lesart angepasst |
| 9 | Docstring neu |
| 10 | Befund neu |
| 11 | Kopf neu |
| 12 | Monatsfrist über `eingebracht`; Widerruf unter „Nicht modelliert“ |
| 13 | Stichtage für Monatsfrist, Verlängerung, Festsetzungsantrag, Versammlung, Umlauf; Postlauf genannt |
| 14 | `aufteilungCent` mit Satzungsvorbehalt |
| 15 | § 135 Abs 3 und § 136 Abs 2: abweichende Satzung `offen` (Quorum); beratende Mitglieder als Lesart |
| 16 | Docstring; Auflösung unter „Nicht modelliert“ |
| 17 | frühere Störung wirkungslos (Satz); Eingabe ist der letzte volle Aushangtag |
| 18 | umbenannt in `bestellungNichtAbgelaufen` |
| 19 | Jahrestag `offen` |
| 20 | § 85 Satz 2 genannt; `holznutzungImBedarf` |
| 21 | Verweis auf § 109 |
| 22 | Prüfblatt ergänzt |
| 23 | Docstring |
| 24 | Hilfsfunktion und `rfl`-Satz entfernt |
| 25 | Grenze ist der Beginn der Fassung des § 141 |
| 26 | Befund nennt beide Sätze |

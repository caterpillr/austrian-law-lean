# Review: KlGG, Aufwendungen, Übertragung, Einzelpacht, Hemmung, Übergang

Stand 24. 12. 2026. Semantische Prüfung nach `.agents/skills/semantische-pruefung/SKILL.md`. Vorgehen: zuerst eigene Antworten
allein aus Gesetzestext und Signaturen, dann Vergleich mit Modulen und Fragen. Keine Rechtsauskunft.

Klassen: 1 falsches Ergebnis; 2 Lücke in Voraussetzungen oder unbelegtes Ergebnis; 3 Lesart oder Annahme nicht ausgewiesen;
4 Prosa. Die mit „ausgeführt“ markierten Fälle wurden mit `#eval` am gebauten Modul bestätigt.

## Klasse 1

### F1. `Aufwendungen.klageRechtzeitig`: feststehend verspätete Klagen sind `offen`

Satz: § 1097 ABGB, „längstens binnen sechs Monaten nach Zurückstellung des Bestandstückes gerichtlich fordern“; § 2
1. COVID-19-JuBG verlängert höchstens um die Zeit vom 22. März bis 30. April 2020 (40 Tage).

Fälle (ausgeführt):
* Zurückstellung 22. 9. 2019, Klage 1. 1. 2021: `offen`.
* Zurückstellung 1. 3. 2020, Klage 1. 1. 2030: `offen`.
* `gerichtlich` mit Zurückstellung 1. 4. 2020, Klage 2026: `offen`.

Unter jeder Lesart sind diese Klagen verspätet. Feststehendes schlägt Offenes. `frist_grenzen` hält das falsche Ergebnis fest
(`⟨2019, 9, 22⟩ ⟨2021, 1, 1⟩ = .offen`, ebenso `⟨2020, 4, 30⟩`). Dazu die Gegenkante: Zurückstellung 21. 9. 2019, rechnerisches
Ende Samstag, 21. 3. 2020, verschoben auf 23. 3. 2020 und damit im Zeitraum. Klage 1. 4. 2020 ergibt `nein` (ausgeführt).

Vorschlag: `offen` nur, wenn die Klage nicht nach dem um 40 Tage verlängerten (dann nach § 903 verschobenen) Ende liegt, sonst
`nein`. Die Bedingung am verschobenen Ende statt am rechnerischen prüfen (Vorbild `ABGB.VerjaehrungKurzeFristen`). Die
Beispiele in `frist_grenzen` und den Abschnitt „Geltungsbeginn“ anpassen.

### F2. `Uebertragung.erloeschenAm`: Erlöschen auch ohne Eisenbahngrundstück

Satz: § 15 Abs 4: „Das Eintrittsrecht nach Abs. 1 ist bei Eisenbahngrundstücken auf Personen beschränkt, […]; in diesem Fall
erlischt der Unterpachtvertrag mit Ende des Jahres, in dem der Versorgungsgenuß endet.“

Fall (ausgeführt): `erloeschenAm .versorgungsgenuss ⟨2027, 1, 1⟩ = some ⟨2027, 12, 31⟩`. Die Funktion kennt `eisenbahn` nicht.
Eine Pensionistin eines Bahnunternehmens mit einem gewöhnlichen Kleingarten verlöre danach den Vertrag. Auch wer nicht durch
Eintritt nach Abs 1 Unterpächter wurde, fällt nicht darunter.

Vorschlag: Parameter `eisenbahn` und `eingetretenNachAbs1`; sonst `none`.

### F3. `Uebertragung.nachTod`: Voraussetzung „Ehegatten oder Lebensgefährten“ fehlt

Satz: § 15 Abs 1a: „Wenn Ehegatten oder Lebensgefährten gemeinsam Unterpächter sind und einer von ihnen stirbt, setzt der andere
den Unterpachtvertrag allein fort“.

Fall: Zwei Geschiedene (oder getrennte Lebensgefährten) sind noch gemeinsam Unterpächter, einer stirbt 2027. `nachTod` kennt nur
die Zahl 2 und sagt `ueberlebenderSetztFort` (ausgeführt). Im Todeszeitpunkt sind sie weder Ehegatten noch Lebensgefährten.

Vorschlag: Eingabe `paarBeimTod : Wertung`; `ja` ergibt `ueberlebenderSetztFort`, sonst `none` oder `offen`. In `frage_gemeinsam`
die Annahme nennen („wir sind bei meinem Tod noch Lebensgefährten“).

## Klasse 2

### F4. `Einzelpacht.einzelpachtRueckstand`: nur eine Lesart zum Fristbeginn

Satz: § 12 Abs 2 lit a: „trotz einer nach Eintritt der Fälligkeit mittels eingeschriebenen Briefes ausgesprochenen Mahnung
länger als einen Monat im Rückstande bleibt“.

Fall (ausgeführt): Fälligkeit 1. 1. 2027, Mahnung 15. 1., Stichtag 5. 2. `einzelpachtRueckstand` sagt `nein`,
`Kuendigung.rueckstandUeberFristW … 1` sagt für dieselben Daten `offen`.

Vorschlag: `faelligkeit` als Eingabe und `rueckstandUeberFristW` verwenden.

### F5. `Uebertragung.nichtigWegenPartner`: Schweigen wird zu „nichtig“

Satz: § 4 sagt, mit wem Verträge „abgeschlossen werden“ dürfen; § 20 Abs 3 lässt bestehende Verträge über „kleingärtnerisch
genutzte Grundstücke“ aufrecht.

Fall (ausgeführt): `nichtigWegenPartner .andere true false = true`. Für einen bei Inkrafttreten bestehenden Vertrag über ein
nicht kleingärtnerisch genutztes Grundstück ordnet weder § 20 Abs 3 noch § 4 die Nichtigkeit eines schon geschlossenen Vertrags
an. `partner_beispiele` hält das fest.

Vorschlag: In diesem Zweig `offen` bzw. „nicht geregelt“ (Ergebnis als `Wertung` oder `Option Bool`).

### F6. `Uebertragung.uebertragungWirksam`: notwendige Bedingung als hinreichend

Satz: § 14 Abs 1: „bedarf zu ihrer Wirksamkeit der schriftlichen Zustimmung“.

Fall: Schriftliche Zustimmung liegt vor, Erwerber ist eine juristische Person (§ 3 Abs 2) oder hat schon einen Kleingarten im
Bundesland (§ 3 Abs 1). Das Modell sagt `true` („wirksam“). Der Text nennt nur eine notwendige Bedingung.

Vorschlag: In `zustimmungsErfordernisErfuellt` umbenennen und den Docstring darauf beschränken, oder ohne Zustimmung `nein`, sonst
`offen`.

### F7. `Fragen.frage_bauwidrige_huette`: Frage und Antwort gehen über Text und Rechtssatz hinaus

Satz: „für Baulichkeiten jedoch nur, wenn sie den Bauvorschriften entsprechend errichtet worden sind“; RS0063743: Bauwidrige
Bauführungen »hindern jedoch nicht die Entschädigung jener Bauteile, die den Vorschriften entsprechen«.

Fall: Die Hütte wurde vorschriftsgemäß errichtet und „steht“ erst seit einer Rechtsänderung entgegen den Vorschriften: nach dem
Text ersatzfähig, die Antwort sagt „Nein“. Ebenso fehlen die konformen Bauteile.

Vorschlag: „Meine Hütte wurde entgegen den Bauvorschriften errichtet.“ Antwort: „Nein, soweit sie den Vorschriften widerspricht;
vorschriftsgemäße Bauteile können ersetzt werden (RS0063743).“

### F8. `Fragen.frage_einzelpacht_rueckstand`: tragende Annahmen fehlen

Sätze: § 1 Abs 4 lit b nimmt Grundstücke aus, die „in Gemeinden, deren Einwohnerzahl […] 5000 nicht übersteigt, in Einzelpacht
vergeben werden“. § 12 Abs 6 (über § 18): Zahlung vor Verhandlungsschluss ohne grobes Verschulden hebt die Kündigung auf.

Fall: Einzelpacht in einer Gemeinde mit 3000 Einwohnern. Das KlGG gilt nicht, die Antwort „Ja, § 18 verweist auf § 12“ ist
falsch begründet.

Vorschlag: Annahme „das KlGG ist anwendbar (Gemeinde über 5000 Einwohner)“ nennen; ergänzen: nur gerichtlich, zum 31. März oder
30. November mit drei Monaten Frist, Abwehr nach § 12 Abs 6.

## Klasse 3

### F9. `Uebertragung.ersetzungMoeglich`: Stichtag „Tag der Weigerung“ ist eine Lesart

Satz: Art IX Z 3 und Z 11 BGBl. I Nr. 147/1999. Sie sagen nicht, ob Weigerung, Antrag oder Entscheidung maßgeblich ist.

Fall: Lebensgefährtin, Weigerung 31. 8. 1999, Gericht entscheidet im Oktober 1999: Das Modell sagt `nichtGeregelt`.

Vorschlag: Als Lesart ausweisen oder Weigerung und Entscheidung getrennt führen, bei Abweichung `offen`.

### F10. `Aufwendungen.Aufwand`: „von ihm gemachten Aufwendungen“ fehlt

Satz: § 16 Abs 1 gibt dem Unterpächter Ersatz nur „für die von ihm gemachten Aufwendungen“.

Fall: Obstbäume des Vorgängers, gegen Ablöse übernommen: `zuErsetzen` gibt ohne jede Angabe einen Betrag. Ob die Ablöse sie zu eigenen Aufwendungen macht,
sagt der Text nicht. „Nicht modelliert“ nennt nur die Seite des § 9.

Vorschlag: Als Annahme im Docstring und unter „Nicht modelliert“ nennen, oder Feld `vomBerechtigtenGemacht : Wertung`.

### F11. `Einzelpacht`: § 7 und § 6 Abs 4 gelten über § 12 Abs 5

Satz: § 12 Abs 5: „Die Bestimmungen des § 6 Abs. 4 sowie des § 7 Abs. 1 und 4 sind auf Unterpachtverträge sinngemäß
anzuwenden“; § 18 verweist auf § 12.

„Nicht modelliert“ nennt „die Anwendung von § 7 auf Einzelpacht“ als ungeklärt. Für Abs 1 und 4 ordnet sie der Text über die
Verweiskette an. Auch `Bestimmung` kennt diese Verweise nicht, obwohl der Docstring „Was nicht genannt ist, ist nach § 18 nicht
anzuwenden“ sagt.

Vorschlag: Die Kette im Docstring und unter „Nicht modelliert“ richtigstellen.

## Klasse 4

1. `KlGG/Kuendigung.lean`, „Nicht modelliert“: Der geänderte Satz ist zerbrochen („Weiter nicht modelliert …: die Kündigung …,
   die Höhe der Entschädigung (§ 9) und die Einzelpacht (§ 18) stehen in …“). In zwei Sätze teilen.
2. `KlGG/Uebertragung.lean`, „Geltungsbeginn“: Der Satz zu § 20 Abs 3 steht mitten in der Erklärung zu §§ 14 und 15 („Bis
   22. März 1990 stand …“ nach einem Doppelpunkt). In den Satz zu §§ 4 und 20 ziehen.
3. `Aufwendungen.ueberschussCent`: Docstring („Was der neue Unterpächter … höchstens leisten muss“) beschreibt nicht das
   Ergebnis (den Überschuss). `@key …/abs5/satz1` entsprechend begründen.
4. `Aufwendungen`, „Geltungsbeginn“: „Abweichungen älterer Fassungen sind im Review genannt“ verweist aus dem Modul hinaus;
   die Abweichung nennen (§ 11 Abs 5 war bis 21. 3. 1990 Abs 6) oder den Satz streichen.
5. `frage_klagefrist`: Annahme nennen (Klage muss bei Gericht eingelangt sein; keine Hemmung, kein Verzicht).
   `frage_uebergabe_wahlkind`: Annahmen nennen (Antrag des Unterpächters, Wahltochter hat keinen Kleingarten im Bundesland,
   Ersetzung ist „kann“).
6. `Hemmung.Verfahren`: `ende` vor `beginn` wird nicht abgefangen und gerechnet.

## Nicht als Fund gewertet

* `raeumungsklage` gibt bei feststehend grobem Verschulden `offen`, nicht `nein`. Das folgt dem bestehenden
  `aufhebungNachAbs5Abs6` und ist dort als Schweigen des Textes begründet.
* `nachlassSchuld` (voller Wert oder gedeckelt) ist richtig als offene Lesart geführt.
* `abloeseRueckforderung` ohne Hemmung ist als Lesart ausgewiesen (`Hemmung`, Befund 2).

## Was geprüft wurde

* Gesamter geltender Gesetzestext; eigene Antworten zu allen zehn Fragen und zu den Grenztagen. Die Enden 15. 11. 2027,
  2. 11. 2027, 29. 2. 2028, der Lebensgefährten-Stichtag 1. 9. 1999 und die Altvertragstage um den 10. 1. 1959 stimmen überein.
* Hemmung: Fortlaufshemmung, Beginn vor der Leistung, Ende vor der Leistung, spätes Verfahren: übereinstimmend.
* Frühere Fassungen der §§ 5, 11, 13, 14, 15, 18, 20 an den gespeicherten Texten; „Verjährung und Hemmung seit 1959 wortgleich“
  bestätigt.
* Drei Stellen „ohne Wirkung“ oder „nicht modelliert“ aus dem Prüfblatt: § 13 Abs 2 alt (Revisionsbeschränkung, keine
  Rechenwirkung für heutige Fälle), § 19 Abs 1 und 2 (Begriff; Unwirksamkeit ohne Zahl, vertretbar), §§ 21 bis 23 (keine
  Rechenwirkung; § 22 ist der Hintergrund zu RS0063672). Nebenbei: Das Prüfblatt nennt bei § 5 (1959 bis 1990) nur die
  Behördenzuständigkeit; Abs 3 hatte damals auch eine Regel zur zeitlichen Wirkung der Änderung. Und es führt COVID noch als
  „nicht modelliert“.
* Rechtsprechungsliste § 16 (J2, sechs Rechtssätze): keine Entscheidung widerspricht dem Modell. RS0038466 und RS0063741 sind
  berücksichtigt, RS0118423 und RS0007830 betreffen Verwertung im Konkurs und Mitbesitz.
* Rechtssatz-Zitate »…« zu RS0063741, RS0036961, RS0038466, RS0112783, RS0063778, RS0063672 mit den gespeicherten Texten
  verglichen; RS0063743, RS0112784 und RS0042345 nicht zeichenweise.
* Nicht geprüft: Gate und Gesamtbuild, RIS-Abfragen (kein Netz), BGBl-PDFs, ob RS0063672 auch nach 1944 neu geschlossene
  Verträge trägt.

## Erledigung

| Fund | Erledigt |
|---|---|
| F1 | `imCovidZeitraum` prüft das verschobene Ende; `offen` nur noch innerhalb von höchstens 40 zusätzlichen Tagen; Grenzbeispiele in `frist_grenzen`. |
| F2 | `erloeschenAm` hat die Eingaben Eisenbahngrundstück und Eintritt nach Abs 1. |
| F3 | `nachTod` hat die Wertung `paar`. |
| F4 | `einzelpachtRueckstand` rechnet beide Fristbeginn-Lesarten. |
| F5 | `nichtigWegenPartner` gibt eine Wertung; Altvertrag ohne kleingärtnerische Nutzung: offen. |
| F6 | Umbenannt in `zustimmungserfordernisErfuellt`, als notwendige Bedingung beschrieben. |
| F7, F8 | Fragen ergänzt. |
| F9 | Stichtag als Lesart gekennzeichnet. |
| F10 | Annahme in `zuErsetzen` genannt. |
| F11 | „Nicht modelliert“ in `Einzelpacht` berichtigt. |
| Klasse 4 | 1 bis 5 berichtigt; 6: Ende vor Beginn ergibt `offen`. |

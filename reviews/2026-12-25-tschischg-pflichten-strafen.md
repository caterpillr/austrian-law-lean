# Review: Tiroler Schischulgesetz (Pflichten, Strafkatalog, Titel, Spartenschischulen)

Datum: 25. Dezember 2026. Gegenstand: `AustrianLawLean/TSchischG/{Pflichten,Strafen,Titel,Sparte}.lean`,
`AustrianLawLean/Fragen/SchischulenPflichten.lean` und die Prosaänderungen in `TSchischG/{Betrieb,Bewilligung,Vorbehalt}.lean`.

Vorgehen: Zuerst wurden eigene Antworten und Grenzfälle allein aus dem Gesetzestext, den Fragen (ohne Antworten) und den
Signaturen notiert, dann das Modell gelesen. Die Ausgaben zu 1, 2, 3, 4, 5, 6 und 8 wurden mit `#eval` nachgerechnet. Das
Modul der Fragen baut mit `--wfail`, `tools/zitate.py` ist für die vier Module ohne Befund. Keine Rechtsauskunft.

Klassen nach der Prüfanleitung: 1 verdrehte Ungleichung oder Rundung, 2 direkter sachlicher Widerspruch, 3 überzogene
Behauptung oder fehlender Teil, 4 kleinere Unschärfe.

## Klasse 1

Keine Funde. Die Grenztage (31. 1. bis 2. 2. 2027, 4./18./19. 1. 2027, 8./9. 1. 2027, 1./2. 12. 2026, 28. 2. bis 29. 5. 2027,
1./2. 3. 2030, 31. 12. 2019/1. 1. 2020, 2./3. 1. 2026) stimmen mit der eigenen Rechnung überein.

## Klasse 2: sachliche Widersprüche

### 1. Fehlende Fortbildung oder Deutschkenntnisse machen die Lehrkraft nach lit e strafbar
`Strafen.lean`, `ahndung`, `Pflicht.p9a1`.
`p9a1` fasst § 9 Abs 1, 2 und 2a zusammen und gibt für `.lehrkraft` `strafbar .e`. Lit e lautet: „ohne dazu nach § 9 Abs. 1
berechtigt zu sein“. Abs 2 und 2a nennt nur lit d (für den Schischulinhaber, der solche Lehrkräfte verwendet). Eine
Diplomschilehrerin ohne Fortbildung wird im Modell nach lit e bestraft, nach dem Wortlaut nicht.
Vorschlag: `p9a1` in `p9a1` und `p9a2` (Abs 2, 2a) teilen; Inhaber: `strafbar .d`, Lehrkraft bei `p9a2`: `nichtImKatalog`;
dazu ein Satz, der lit d und lit e unterscheidet.

### 2. Alte Diplomlanglauflehrerprüfung: „nein“ aus einem Umkehrschluss
`Titel.lean`, `Abschluss.zaehlt`, Satz `altes_recht_ohne_diplomlanglauf`, Befund „Alte Prüfungen tragen den
Diplomlanglauftitel nicht“.
§ 58 Abs 2 Satz 2 lässt die alte Prüfung „als jene Prüfung nach diesem Gesetz“ gelten, der sie im Stoff entspricht. Wer so als
Inhaber der Diplomlanglauflehrerprüfung gilt, erfüllt § 36 Abs 6 selbst. Dass Satz 3 nur „§ 36 Abs. 2 bis 5“ nennt, nimmt
diesen Anspruch nicht weg. „Das ist der Wortlaut“ trifft nicht zu.
Vorschlag: dreiwertig mit `offen` für diesen Fall (oder `true` über Satz 2); Befund als offene Lesart formulieren.

### 3. Verbindungstitel bei gemischten Bereichen: „nein“ ohne Deckung
`Titel.lean`, `darfTitel`, `.diplomschilehrerUndSchifuehrer`; Beispiel `verbindungstitel_beispiele`.
§ 36 Abs 3 Satz 3: „Wurde über die Diplomschilehrerprüfung hinaus die Schiführerprüfung erfolgreich abgelegt“. Die
Einschränkung des Satzes 4 greift nur, wenn beide Prüfungen im Bereich Snowboard abgelegt wurden. Diplomschilehrer alpin und
Schiführer Snowboard erfüllt den Wortlaut des Satzes 3; das Modell sagt `false` und stellt das als Regel dar.
Vorschlag: `offen` mit beiden Lesarten im Docstring.

### 4. Lit b trifft Bezeichnungen, die das Gesetz selbst vorschreibt oder erlaubt
`Strafen.lean`, `bezeichnung`.
`bezeichnung .schischule true false = .ja`, ohne weitere Angabe. § 4b Abs 3 schreibt aber der Schischule aus einem anderen
Land oder Staat im Ausflugsverkehr eine Berufsbezeichnung vor, die „das Wort „Schischule““ und den Namen enthält (oder erlaubt
die Bezeichnung des Herkunftslandes, die auch „Schischule“ lauten kann); sie hat keine Tiroler Bewilligung. Ebenso haben die
Fortbetriebsberechtigten nach § 11 Abs 2 das „Recht zum Betrieb der Schischule“, ohne selbst Inhaber der Bewilligung zu sein.
Vorschlag: Eingaben für beide Fälle (Ausflugsverkehr mit Bezeichnung nach § 4b Abs 3: `nein`; Fortbetrieb: `offen` oder
`nein`), oder die Annahme „weder Ausflugsverkehr noch Fortbetrieb“ in Docstring, Befunden und `frage_skischule` nennen.

### 5. Mit einer Verordnung nach Abs 6c ist alles offen, auch was die Verordnung nicht ändern kann
`Sparte.lean`, `befaehigt`, Satz `verordnung_offen`, Befund „kann alles verschieben“.
Abs 6c erlaubt nur, Prüfungen entfallen zu lassen (lit a) oder zusätzliche Prüfungen und Fortbildungen zu verlangen (lit b).
Die 25 Wochen Tätigkeit kann sie nicht ändern. `befaehigt .langlauf {… wochen := 0, verordnung := true}` ist `offen`, richtig
ist `nein` (feststehend schlägt offen).
Vorschlag: bei `wochen < 25` stets `nein`; Befund und Satzdocstring auf die Prüfungen beschränken.

## Klasse 3: überzogen oder unvollständig

### 6. Fortbetriebsberechtigte: derselbe Zweifel, zwei Antworten
`Strafen.lean`, `ahndung`.
Für `.fortbetriebsberechtigt` sind `p8a*` und `p9a4` `offen`, weil lit c den „Schischulinhaber“ nennt. `p9a1` (lit d nennt
ihn ebenso) und `p10a2meldung` fallen in den Auffangzweig `nichtImKatalog`.
Vorschlag: beide auf `offen`.

### 7. Lit h ist angekündigt, aber nicht modelliert
`Strafen.lean` (Titel, Modultabelle „lit b bis h und j“, Kommentar „lit h: Titel“), `Vorbehalt.lean` („lit b bis h und j
stehen in `TSchischG/Strafen.lean`“).
Weder `Strafen.lean` noch `Titel.lean` rechnet lit h; `Litera.h` kommt in keiner Funktion vor. Ebenso nennt die Modultabelle
„Abs 2“ (Versuch), der nirgends modelliert ist.
Vorschlag: kleine Funktion (Titel geführt und `darfTitel` falsch ergibt `strafbar .h`) oder „lit h“ aus Überschrift,
Modultabelle und `Vorbehalt.lean` streichen.

### 8. § 56d Abs 2: für den Entzug gilt eine andere Regel
`Sparte.lean`, `zustaendig` („die für Erteilung und Entzug zuständige Behörde“).
Abs 2 letzter Satz: Die erteilende Behörde ist auch für den Entzug zuständig, außer ein neu begründeter Hauptwohnsitz ändert
das. Ohne Hauptwohnsitz gibt `zustaendig true none none (some (.anderer 3))` den Aufenthaltsbezirk, auch wenn die
Bezirkshauptmannschaft Innsbruck erteilt hat. „Nicht modelliert“ nennt den Satz, der Docstring behauptet trotzdem den Entzug.
Vorschlag: Docstring auf die Erteilung beschränken.

### 9. Die Frage zum Strafregisterauszug passt nicht für österreichische Antragsteller
`Fragen/SchischulenPflichten.lean`, `frage_auszug_alt`.
Nach § 5 Abs 4 holt die Behörde die Strafregisterauskunft selbst ein; anzuschließen haben eine Bescheinigung nur Personen, die
nicht österreichische Staatsbürger sind. Die Dreimonatsgrenze des Abs 10 gilt für „anzuschließende“ Unterlagen.
Vorschlag: nach dem ärztlichen Zeugnis (Abs 5) fragen oder „Strafregisterbescheinigung meines Heimatstaates“.

### 10. Wochenende bei der Meldung fest entschieden, beim Gebietswechsel offen
`Pflichten.lean`, `meldungRechtzeitig`, `jahresmeldung_2027_wochenende`.
Die Verschiebung nach Art 5 EuFrÜb ist als Lesart genannt, aber fest verdrahtet (`Fristfunktion.zivilrecht`); kein Satz zeigt
die Gegenlesart (Ende am 31. Jänner, der 1. Februar ist zu spät), und `gebietswechselRechtzeitig` lässt die verwandte Frage
offen. Die Frist trägt eine Strafe (lit c).
Vorschlag: am verschobenen Tag `offen`, oder den Rahmen als Parameter und den Unterschied als Satz.

## Klasse 4: kleinere Unschärfen

* `Sparte.lean`, Rechtsprechung: „keine Entscheidung zu § 5 Abs 6a, 6b, 9, 10 oder § 56d gefunden“. Die Suche nach
  ‚Spartenschischule‘ liefert LVwG Tirol LVwG-2014/18/0002-1 (20. 5. 2014, ältere Fassung): Versagung einer Langlauf-Bewilligung,
  unter anderem nach § 5 Abs 6b und 9. Sie widerspricht dem Modell nicht; den Satz berichtigen.
* `frage_lawine_tirol_pflichten`: Die Antwort beginnt mit „Nein“; ist der Lawinenunfall ein „Unfall im Rahmen der Schischule“, ist fehlende
  Erste Hilfe nach § 9 Abs 5 lit c und damit lit f strafbar. „eigene Gäste“ steht nicht im Text. Vorschlag: „Nicht wegen § 9
  Abs 6 allein“.
* `frage_langlaufschule`: Bei Prüfungen, die mehr als fünf Jahre zurückliegen, ist auch die Fortbildungsbestätigung nötig.
* `Pflichten.lean`, `Buchung`: LVwG-2024/47/1223-5 erlaubt die Buchung im Büro „oder mittels elektronischen
  Kommunikationsmitteln“; Telefon oder E-Mail an die Schischule fehlen als Fall. Im Fall des § 5 Abs 3a gibt es kein Büro, die
  Spannung zum Satz des Gerichts trägt dort das `offen` von `persoenlichImGebiet` nicht.
* `Sparte.lean`, `Umfang`: kein Fall „alpiner Schilauf und Snowboard“ (so die Bewilligung im Verfahren LVwG-2024/47/1223-5);
  als nicht modelliert nennen.
* `Strafen.lean`, Rechtsprechung zu LVwG-2013/31/2488-3: Der Entscheidungstext stützt die Wiedergabe; der neu gefasste Spruch
  nennt die Bezeichnung „Skischulbüro - T“ im Internetauftritt „der Schischule M“. Das wäre neben ‚Skischule‘ erwähnenswert.

## Geprüft ohne Befund

* Wörtliche Zitate der Dateiköpfe; der Satz in »…« zu LVwG-2024/47/1223-5 steht so im Text; die Wiedergabe zu
  LVwG-2017/29/1583-6 (keine ‚Leermeldung‘, Einstellung) stimmt.
* Stichproben aus dem Prüfblatt „ohne Wirkung“: § 4, § 6 und § 7 (dazu § 56a); keine Wirkung auf die neuen Ergebnisse.
* Die übrige Zuordnung des § 57 (lit c, f, g, i, j), § 36 Abs 1, Abs 3 Satz 2 und Abs 7 Satz 2, § 5 Abs 6a, 6b und 9.

## Außerhalb der semantischen Prüfung

Die vier neuen Module stehen noch nicht in `AustrianLawLean.lean`, und unter `stand/` ist nichts nachgetragen; vor dem Commit
erzeugen und eintragen. Ob es eine Verordnung nach § 5 Abs 6c gibt, wurde in diesem Review nicht gesucht.

## Erledigung

| Fund | Erledigt durch |
|---|---|
| 1 (§ 57 lit e) | `Pflicht.p9a2` abgetrennt: Inhaber lit d, Lehrkraft nicht im Katalog (`abs2_nur_verwender`). |
| 2 (Alt-Prüfung Diplomlanglauf) | `darfTitel` liefert eine Wertung; § 36 Abs 6 aus Alt-Prüfung ist offen (`altes_recht_diplomlanglauf_offen`). |
| 3 (Verbindungstitel gemischt) | Diplom alpin mit Schiführer im Snowboard: offen. |
| 4 (lit b, befugte Verwender) | Eingabe `Befugnis` (Bewilligung, Fortbetrieb, Ausflugsverkehr mit Schischule), als Lesart ausgewiesen. |
| 5 (Verordnung und Wochen) | Unter 25 Wochen nein, auch mit Verordnung. |
| 6 (Fortbetrieb) | § 9 Abs 1, 2 und Meldung der Kinderbetreuung: offen. |
| 7 (lit h, Abs 2) | lit h gerechnet (`titelfuehrungAm`); Abs 2 nicht mehr als modelliert geführt. |
| 8 (§ 56d) | Docstring von `zustaendig` eingeschränkt. |
| 9 (Frage Strafregisterauszug) | Auf das ärztliche Zeugnis umgestellt. |
| 10 (Wochenende § 9 Abs 4) | Gegenlesart als Satz (`jahresmeldung_gegenlesart`); die Voreinstellung des Zivilrechts bleibt als Lesart. |
| Klasse 4 | Rechtsprechung zu § 5 Abs 6b/9 ergänzt, Spruch zu lit b genannt, Fragen zu § 9 Abs 6 und Langlauf ergänzt, `Buchung` um Kommunikationsmittel und den Fall ohne Büro, gemischter Umfang unter „Nicht modelliert“. |

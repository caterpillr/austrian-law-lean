# Gegenprüfung: Heizungsrecht Burgenland und Oberösterreich (Lärm, Register, Prüfbedingungen, Gasanlagen, Datenbank)

31. Dezember 2026. Unabhängige Prüfung nach `.agents/skills/semantische-pruefung/SKILL.md`: zuerst nur Gesetzestext,
Fragen und Signaturen, danach die Rümpfe. Geprüft gegen die zwischengespeicherten Texte, ohne RIS-Abfrage und ohne Bau.
Keine Rechtsauskunft.

Die Antworten der zehn Fragen in `AustrianLawLean/Fragen/HeizungRegisterLaerm.lean` stimmen mit dem Text überein.

## Klasse 1 (falsches Ergebnis)

### 1. Pufferspeicher: Zentralheizgerät nach der Novelle 2021

Datei `AustrianLawLean/BgldHKG/Pruefbedingungen.lean`: `pufferBauart`, `teillastNoetig`, `teillastPunktZulaessig`,
`puffer_wortwechsel`, Befund „Pufferspeicher: anderes Gerät als früher“.

§ 3 Z 46 (`LBG40029803`): „Raumheizgeräte: Heizgeräte mit einem oder mehreren Wärmeerzeugern, die eine wasserbetriebene
Zentralheizungsanlage kontrolliert mit Wärme versorgen“. Das Raumheizgerät der geltenden Fassung ist also das Gerät
der Zentralheizung. Der Wortwechsel von „Zentralheizgeräte“ zu „Raumheizgeräte“ in § 8 Abs 3 ist ein neuer Begriff,
kein anderes Gerät.

Gegenbeispiel: `teillastNoetig ⟨2021, 9, 29⟩ ⟨true, true, false, .zentralheizgeraet, false, true, true, 9000⟩` gibt
`some true`; richtig ist `some false`. Ebenso bekommt ein Pelletsgerät `.zentralheizgeraet` unter 8 kW seit 2021 in
`teillastPunktZulaessig` die 30-Prozent-Regel statt des Punkts 2,5 kW. Der Befund behauptet das Gegenteil des Gesetzes.

Vorschlag: Ab `neuFassungAb` `.zentralheizgeraet` wie `.raumheizgeraet` behandeln (in beiden Funktionen), den vierten
Teil von `puffer_wortwechsel` auf `some false` ändern, den Befund streichen oder als reine Umbenennung fassen
(Modultabelle und Docstring mitziehen).

### 2. Kombination mit einem zusätzlichen kleinen Kessel

Dateien `AustrianLawLean/BgldHKG/Registrierung.lean` (`kombinationKw`) und `AustrianLawLean/OoeLuftEG/Register.lean`
(`kombinationLeistung`).

§ 44 Bgld. HKG: „Eine aus zwei oder mehreren neuen mittelgroßen Feuerungsanlagen oder Blockheizkraftwerken gebildete
Kombination gilt als eine mittelgroße Feuerungsanlage“; § 18a Abs 5 Oö. LuftEG ebenso („mit einer
Brennstoffwärmeleistung von mindestens 1 MW“). Beide Funktionen verlangen, dass **jeder** Listeneintrag die Schwelle
erreicht. Stehen zwei Anlagen mit 1 und 2 MW und ein Kessel mit 0,5 MW an einem Fang, geben sie „nein, nicht
addieren“ (`[1000, 2000, 500]`), obwohl die beiden großen eine Kombination mit 3 MW bilden.

Vorschlag: nach der Schwelle filtern statt `all`; gilt, wenn mindestens zwei übrig bleiben; Summe nur über diese. Ein
Beispiel mit `[1000, 2000, 500]` je Datei. `zwei_kleine_bleiben_klein` und `kombination_kleine_anlagen` bleiben richtig.

### 3. Altanlage: bundesrechtlich schon registriert

Datei `AustrianLawLean/OoeLuftEG/Register.lean`, `altanlageRegistrierungRechtzeitig`.

§ 52 Abs 12 verlangt „die Eintragung in das Register nach § 18a Abs. 1“; § 18a Abs 2: „Eine Eintragung nach Abs. 1 ist
nicht erforderlich, wenn die Anlage bereits auf Grund einer bundesrechtlichen Verpflichtung registriert worden ist.“
Die Funktion kennt diese Ausnahme nicht: Für eine bundesrechtlich registrierte Anlage mit 6 MW ohne rechtzeitige
Eintragung hier gibt sie `nein`.

Vorschlag: Parameter `bundesrechtlichRegistriert` wie in `registrierungspflichtig` (dann `some .ja`), mit Beispiel.

## Klasse 2 (sagt mehr als das Gesetz)

### 4. „Unverzüglich“ und „ohne unnötigen Aufschub“ fehlen

Datei `AustrianLawLean/BgldHKG/Pruefberechtigte.lean`, `bestaetigungRechtzeitig` und `bescheidRechtzeitig`.

§ 42 Abs 3: „unverzüglich, längstens jedoch innerhalb eines Monats, zu bestätigen“ und „ohne unnötigen Aufschub,
längstens aber innerhalb von vier Monaten“. Die Funktionen geben `ja` („rechtzeitig“) für jeden Tag bis zur
Höchstfrist. Eine ohne Grund erst nach drei Wochen geschickte Bestätigung ist aber nicht unverzüglich.

Vorschlag: Wertung `unnoetigerAufschub` (Voreinstellung `.offen`), die nur innerhalb der Höchstfrist wirkt (nach ihr
bleibt `nein`); oder in `…BinnenHoechstfrist` umbenennen und im Docstring sagen, dass die erste Schranke nicht geprüft ist.

## Klasse 3

### 5. Heizsaison: „offen“, wo der Verweis antwortet

Datei `AustrianLawLean/BgldHKG/Laerm.lean`, `benuetzungsverbot`.

§ 35a Abs 4: „§ 32 Abs. 6 gilt sinngemäß.“ § 32 Abs 6: „Ein Benützungsverbot ist hingegen - abgesehen von Fällen von
Gefahr in Verzug - solange nicht auszusprechen, als die Heizsaison andauert.“ Das ist die besondere Regel zum
Zeitpunkt; das „unverzüglich“ des Abs 5 steht ihr nicht gleichrangig gegenüber. Für eine Wärmepumpe in der Heizsaison
ohne Gefahr in Verzug ist die Antwort `nein` (derzeit nicht), nicht `offen`. Offen ist nur, was „Heizsaison“ sinngemäß
bei einer Klimaanlage bedeutet.

Vorschlag: Eingabe Wärmepumpe oder Klimaanlage; bei der Wärmepumpe `.nein`, bei der Klimaanlage `.offen`. Oder die
Lesart im Docstring so begründen und als Wortlautfrage führen.

## Klasse 4

### 6. Teillastpunkt für befreite Anlagen

`teillastPunktZulaessig` gibt auch dann `some`, wenn `teillastNoetig` `some false` ist (handbeschickt unter 8 kW,
Pufferspeicherfall). Vorschlag: in diesen Fällen `none`, oder im Docstring sagen, dass die Funktion nur den Punkt prüft,
falls ein Nachweis nötig ist.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 | Behoben: `pufferBauart` erfasst seit 29. 9. 2021 Raumheiz- und Zentralheizgeräte (§ 3 Z 46), ebenso der Pelletspunkt; Satz heißt `puffer_begriffswechsel`, Befund neu gefasst. |
| 2 | Behoben: `kombinationKw` und `kombinationLeistung` zählen nur die Anlagen ab der Schwelle; je ein Beispiel. |
| 3 | Behoben: `altanlageRegistrierungRechtzeitig` hat die Eingabe `bundesrechtlich` (§ 18a Abs 2). |
| 4 | Behoben: beide Fristfunktionen haben die Eingabe `unnoetig`. |
| 5 | Belassen: Ob der sinngemäße Verweis auf § 32 Abs 6 das Verbot des Abs 5 sperrt, sagt der Text nicht; `offen` bleibt für beide Anlagenarten. |
| 6 | Im Docstring eingeschränkt: ob ein Teillastnachweis nötig ist, sagt `teillastNoetig`. |

# Semantische Prüfung: K-HeizG, mittelgroße Feuerungsanlagen, Kombination, umfassende Überprüfung (31. Dezember 2026)

Geprüft: `KrntHeizG/Begriffe.lean`, `KrntHeizG/Ueberpruefung.lean`, `Fragen/KrntHeizG.lean` gegen den zwischengespeicherten
Gesetzestext (`LKT40014793`, `LKT40014794`, `LKT40016678`, Gesamttext der Fassung vom 31. Dezember 2026). Die Fragen und
Grenzfälle wurden vor dem Lesen des Modells aus dem Text beantwortet. Kein RIS-Abruf, nichts gebaut.

## Funde

### 1. Klasse 2: § 2 Abs 3 fehlt, die Ausnahme erfasst §§ 20a und 21

`KrntHeizG/Begriffe.lean` (`kombiniertMittelgross`), `KrntHeizG/Ueberpruefung.lean` (`wiederkehrend`, `ersteUeberpruefung`),
`Fragen/KrntHeizG.lean` (alle drei Fragen).

§ 2 Abs 3: „Der 6. Abschnitt dieses Gesetzes gilt nicht für Heizungsanlagen, wenn sie Betriebsvorschriften nach
gewerberechtlichen und/oder abfallwirtschaftsrechtlichen und/oder kesselrechtlichen und/oder elektrizitätsrechtlichen
Regelungen des Bundes unterliegen.“ Der 6. Abschnitt beginnt mit § 20 und reicht bis § 25, enthält also §§ 20a, 21 und 22.

Weder Eingabe noch Kopf noch „Nicht modelliert“ nennen das. Gegenbeispiel: Ein gewerblich betriebener 5-MW-Kessel zur
Gebäudeheizung, für den gewerberechtliche Betriebsvorschriften gelten. Das Modell antwortet `alleDreiJahre`, Frage 2 sagt
„Alle drei Jahre“, nach § 2 Abs 3 gilt § 21 für ihn nicht. Gerade bei mittelgroßen Anlagen ist das ein häufiger Fall.
Vorschlag: Tatsachen-Eingabe (etwa `bundesBetriebsvorschriften`) mit eigenem Ausgang, Vorbehalt in den Antworten.

### 2. Klasse 2: `some false` bei der Erstprüfung, wo das Gesetz schweigt

`Ueberpruefung.ersteUeberpruefung`, Satz `klein_nichts_geregelt`, Theorem `frage_300_kw`.

§ 21 Abs 2 nennt nur, was die Verordnung „jedenfalls“ vorsehen muss. Für 300 kW ohne die beiden Merkmale sagt der Text
nicht, dass keine umfassende Überprüfung nach Inbetriebnahme nötig ist. Die Funktion gibt `some false`, die Antwort zu
Frage 3 sagt „Offen“, und das zugehörige Theorem beweist `some false`. `wiederkehrend` macht es richtig
(`nichtGeregelt`). Vorschlag: auch hier `nichtGeregelt` bzw. `none`, oder ein Name, der nur die Mindestvorgabe
bezeichnet.

### 3. Klasse 2: nicht standardisierte Brennstoffe ohne das Merkmal „Kleinfeuerung“

`Ueberpruefung.ersteUeberpruefung`.

Z 1 erster Gedankenstrich erfasst „Kleinfeuerungen, die mit nicht standardisierten biogenen Brennstoffen betrieben
werden“. Die Eingabe `nichtStandardisiertBiogen` allein genügt im Modell, `kleinfeuerung` wird nicht verwendet. Nach § 3
Z 33 ist eine Anlage bis 400 kW für andere Zwecke als Raumheizung und Warmwasser (etwa Prozesswärme) keine
Kleinfeuerung; das Modell gibt trotzdem `some true`. Vorschlag: Tatsache `kleinfeuerung` verlangen oder die Eingabe so
benennen und beschreiben, dass sie beides meint.

### 4. Klasse 2: Altanlage als eine Eingabe für die ganze Kombination

`Begriffe.kombiniertMittelgross`, Parameter `altanlage`.

Anl. 4 Art II Abs 2 nimmt „diese mittelgroßen Feuerungsanlagen“ aus, also die einzelnen alten Anlagen. Die Eingabe sagt
nicht, ob „eine“ oder „alle“ Anlagen alt sind. Wer sie bei einer alten und zwei neuen Anlagen auf `true` setzt, erhält
`nein`, obwohl die beiden neuen für sich nicht ausgenommen sind. Vorschlag: Altanlage je Anlage führen oder die Eingabe
als „alle Anlagen sind Altanlagen“ festlegen und den gemischten Fall als `offen` oder nicht modelliert nennen.

### 5. Klasse 2: Einzelanlage ab 50 MW gilt in der Vorfrage als mittelgroß

`Begriffe.kombiniertMittelgross`, `vorfrage`; Kopf „Vorfrage“.

Die Vorfrage prüft nur `1000 ≤ b`, nicht `mittelgross b`. Eine Anlage mit 60 MW ist nach § 3 Z 38a keine mittelgroße,
die Vorfrage ist für `[60000, 60000]` dennoch `ja`; das Ergebnis `offen` kommt allein aus der Summengrenze. Der Kopf
sagt „Nur wenn alle Einzelanlagen ab 1 MW sind, ist sie `ja`“ und übergeht die Obergrenze je Anlage.

### 6. Klasse 3: „offen“ für 2 × 600 kW ohne belegte zweite Lesart

`Begriffe.kombiniertMittelgross`, Satz `kombiniert_zwei_kleine`, `frage_zwei_kessel`.

§ 20a Abs 1 verlangt „mittelgroßen Feuerungsanlagen“, § 3 Z 38a definiert sie ab 1 MW. Nach dem Wortlaut ist die Antwort
für zwei Kessel mit je 600 kW „nein“. Der Kopf nennt die Frage „nicht entschieden“, aber keine Quelle für die andere
Lesart. Vorschlag: `nein`, oder die Gegenlesart mit Grund nennen.

### 7. Klasse 3: Kombination und Prüfintervall sind nicht verbunden

`Ueberpruefung.wiederkehrend`, `frage_fuenf_mw`.

§ 20a Abs 1 lässt die Kombination als eine Anlage gelten und rechnet die Leistungen zusammen. Ob dann die Summe das
Intervall nach § 21 Abs 2 lit b bestimmt (zwei Kessel mit je 15 MW: dreijährlich oder jährlich), führt das Modell weder
als Eingabe noch unter „Nicht modelliert“. Frage 2 sagt „Ihr Kessel“ ohne diesen Vorbehalt.

### 8. Klasse 3: Antwort 1 ohne Summengrenze

`Fragen/KrntHeizG.lean`, `frage_zwei_kessel`.

„Mit zwei Anlagen ab 1 MW über einen gemeinsamen Schornstein gilt die Kombination dagegen als mittelgroß“ gilt im Modell
nur bei einer Summe unter 50 MW (`kombiniert_obergrenze`: 2 × 30 MW ist `offen`).

### 9. Klasse 4: Docstring `vor_giltab_none`

„Vor dem 20. Dezember 2018 gibt es kein Ergebnis“: Der Satz handelt vom 20. Dezember 2018 selbst, nicht von den Tagen
davor. Richtig wäre „Am 20. Dezember 2018 …“.

### 10. Klasse 4: Schlüsselsätze der Modultabelle

`Ueberpruefung.lean`, Zeile `-- Modultabelle:`. `bis_20mw_nicht_jaehrlich` und `vor_giltab_none` folgen allein aus der
Definition (der erste gilt vor dem 21. Dezember 2018 schon wegen `none`). Sie sind nicht als solche ausgewiesen.
`intervall_schwellen` wäre der aussagekräftigere Eintrag.

## Prüfblatt: Stichprobe „no effect“

* **§ 2: falsch eingeordnet.** Abs 3 schränkt den Anwendungsbereich der modellierten §§ 20a und 21 ein (Fund 1).
* **§ 32** (Abs 7, Kleinfeuerungen vor dem 25. Mai 1999): betrifft nur den 2. bis 5. Abschnitt; keine Wirkung auf das
  Modell. Das Prüfblatt führt Abs 2 bis 6 und nennt Abs 7 nicht.
* **§ 24** (Prüforgane): keine Wirkung auf das Modell, Einordnung trifft zu.

## Ohne Befund

Die Grenzen stimmen mit dem Text überein: Kleinfeuerung bis einschließlich 400 kW, mittelgroß ab 1 MW bis unter 50 MW,
dreijährlich von 1 MW bis einschließlich 20 MW, jährlich darüber, Stichtag 21. Dezember 2018 für Z 2 und 3. Der
Schlusssatz zum gleichzeitigen Betrieb ist abgebildet.

## Erledigung

| Fund | Was getan wurde |
|---|---|
| 1 | § 2 Abs 3 als Eingabe `bundesrecht` in `wiederkehrend`, `ersteUeberpruefung` und `kombiniertMittelgross`, eigener Ausgang, Antworten mit Vorbehalt. |
| 2 | `ersteUeberpruefung` hat den Ausgang `nichtGeregelt` statt `false`. |
| 3 | Eingabe `zweckDerKleinfeuerung`; der Brennstoff zählt nur bei Kleinfeuerungen (bis 400 kW). |
| 4 | `Bestand`: alle Altanlagen `nein`, gemischt `offen`. |
| 5 | Nur mittelgroße Anlagen bilden die Kombination; größere zählen nicht. |
| 6 | Zwei Kessel unter 1 MW: `nein` nach dem Wortlaut; Frage und Befund berichtigt. |
| 7 | Unter „Nicht modelliert“ genannt. |
| 8 | Antwort nennt die Summengrenze. |
| 9 | Doc-Kommentar berichtigt und als ausgewiesen gekennzeichnet. |
| 10 | Schlüsselsätze der Modultabelle ersetzt. |

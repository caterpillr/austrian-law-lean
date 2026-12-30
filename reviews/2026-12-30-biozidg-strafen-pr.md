# Semantisches Review: BiozidG § 21 (Strafbestimmungen), Gegenprüfung vor dem PR

Geprüft: `AustrianLawLean/BiozidG/Strafen.lean`, `AustrianLawLean/Fragen/BiozidG.lean`.
Quellen (nur Zwischenspeicher und gespeicherte Seiten): § 21 `NOR40223603` und `NOR40152292`, § 25 `NOR40256654`,
Gesamtfassung 20008465, VStG §§ 1, 20, 22 (Gesamtfassung), § 31 wie in `VStG/Verjaehrung.lean`. Kein RIS-Abruf, kein Build.
Keine Entscheidungstexte gespeichert: Ein Widerspruch zur Rechtsprechung konnte weder festgestellt noch ausgeschlossen werden.

Beträge (500 / 20 180 / 40 360; 5 090 / 10 180 Euro, in Cent), Vorrang des Abs 1, Versuch, Stichtag 17./18. 7. 2020 und die
wörtlichen Zitate im Kopf stimmen.

## Klasse 1 (falsches Ergebnis)

1. **Verjährung in den Fragen** (`frage_verkauf_ohne_zulassung`, `frage_auflage_inverkehrbringen`): „Welche Geldstrafe droht
   mir?“ für Taten vom 1. 6. 2021 bzw. Anfang 2021 wird mit „500 bis 20 180 Euro“ beantwortet. Am 30. 12. 2026 sind Jahresfrist
   (§ 31 Abs 1 VStG, ohne rechtzeitige Verfolgungshandlung) und Dreijahresfrist (§ 31 Abs 2 VStG) regelmäßig abgelaufen; es droht
   in der Regel nichts mehr. Ausnahmen: andauerndes strafbares Verhalten, nicht einzurechnende Zeiten. Die Verjährung steht nur
   im Modulkopf unter „Nicht modelliert“, nicht in der Frage oder Antwort. Abhilfe: Frage nach dem Strafrahmen stellen („Wie hoch
   ist der Rahmen …?“) und in der Antwort die Verjährung nennen.

## Klasse 2 (erheblich)

2. **Gerichtliche Strafbarkeit fehlt** (`strafrahmen`, Modulkopf): Die alte Fassung enthielt „wenn die Tat nicht den Tatbestand
   einer in die Zuständigkeit der ordentlichen Gerichte fallenden strafbaren Handlung bildet“; die Fassung 2020 nicht mehr. Damit
   gilt § 22 Abs 1 VStG (Subsidiarität, soweit die Verwaltungsvorschrift nichts anderes bestimmt). Das Modell kennt weder Eingabe
   noch Hinweis und antwortet `strafbar`, auch wenn die Tat z. B. ein gerichtliches Gemeingefährdungsdelikt erfüllt.
3. **`frage_anordnung_keine_untergrenze`:** „Nein“ gilt nicht für jede „Anordnung, die nicht das Inverkehrbringen betrifft“.
   Gegenbeispiel: Ein Versuch zu Forschungszwecken entgegen einer behördlichen Untersagung oder entgegen den bei der Genehmigung
   festgelegten Auflagen fällt unter Abs 1 Z 7, also Untergrenze 500 Euro. Der Satz setzt `abs1 = .nein` voraus, die Frage sagt das
   nicht. Abhilfe: „… und keinen Fall des Abs 1 erfüllt“ in die Frage, oder Antwort „Kommt darauf an“.
4. **Falsche Begründung zur früheren Fassung** (Modulkopf „Die Beträge der früheren Fassung sind nicht gelesen“;
   `frage_verkauf_2019`): `NOR40152292` liegt vor und nennt dieselben Beträge wie die geltende Fassung (500 / 20 180 / 40 360;
   5 090 / 10 180). Unterschiede: Gerichtsklausel, Z 1 (Art. 17 Abs. 5, „oder verwendet“ fehlten), Z 20. Entweder ab 1. 9. 2013
   rechnen (Tatbestände sind ohnehin Eingaben, Gerichtsklausel wie Fund 2) oder die Begründung berichtigen.
5. **Untergrenze ohne Vorbehalt** (`Rahmen.untergrenze`, Befunde): Nach § 20 VStG kann die Mindeststrafe bis zur Hälfte
   unterschritten werden (beträchtlich überwiegende Milderungsgründe, Jugendliche). „Strafbemessung nach VStG nicht geprüft“
   sagt das der Leserin oder dem Leser nicht; ein Satz im Kopf (und bei den Antworten mit 500 Euro) fehlt. § 45 Abs 1 Z 4 VStG
   (Einstellung, Ermahnung) ebenso.

## Klasse 3 (gering)

6. `frage_wiederholung_offen`: Die Antwort beginnt nicht mit Ja/Nein/Offen, und der Satz belegt nur `offen` bei offener Eingabe,
   nicht die behauptete Verdoppelung (dafür bräuchte es die Werte mit `.ja`). Ob ein zweiter Verstoß ein Wiederholungsfall ist,
   sollte vor „ist offen“ an der VwGH-Rechtsprechung zum Wiederholungsfall (rechtskräftige Vorstrafe) geprüft werden; nicht
   gelesen.
7. `strafrahmen_abs1_vorrang`, `keinTatbestand_nach_stichtag`: entfalten nur die Definition, sind aber nicht so ausgewiesen;
   ersterer steht als Schlüsselsatz in der Modultabelle.
8. `Ergebnis` mit `offen` hat weder `Verfeinerbar`-Instanz noch `Monoton`-Satz (AGENTS.md, Schnittstelle für Offen-Ausgänge).
9. Modulkopf nennt den Schlussteil des Abs 1 „Satzteil 1“.
10. Arbeitsunterlagen: `PR.md` nennt vier Fragen (es sind fünf). `ABGLEICH.md` nennt `frage_auflage_keine_untergrenze` (gibt es
    nicht) und beschreibt `frage_wiederholung_offen` falsch (`abs1` ist dort `ja`, offen ist die Wiederholung). `PRUEFBLATT.md`
    nennt § 22 VStG „Strafbemessung“; er regelt das Zusammentreffen strafbarer Handlungen (Fund 2).

## Stichprobe PRUEFBLATT („kein Einfluss“)

§ 1, § 3 und § 11 in der Gesamtfassung nachgelesen: kein Einfluss auf den Strafrahmen. § 22 (Verantwortlichkeit) enthält nur
die Verweisung auf das VStG und den verantwortlichen Beauftragten; das Gesetz bestimmt keine eigene Verjährungsfrist.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 | Fragen auf Taten im Dezember 2026 und auf den Strafrahmen gestellt; Verjährung in der Antwort genannt. |
| 2 | `Tat.gerichtlichStrafbar` neu; Ergebnis `gerichtsvorrang` bzw. `offen`; Kopf nennt § 22 Abs 1 VStG. |
| 3 | Frage sagt, dass kein aufgezählter Fall des Abs 1 erfüllt ist. |
| 4 | Begründung zur früheren Fassung berichtigt (gleiche Beträge, andere Klausel und Ziffern; nicht modelliert). |
| 5 | §§ 20 und 45 Abs 1 Z 4 VStG im Kopf genannt, Antworten mit 500 Euro mit Vorbehalt. |
| 6 | Antwort beginnt mit Ja; der Satz zeigt die Verdoppelung und den offenen Fall. Rechtsprechung zum Wiederholungsfall nicht gesucht. |
| 7 | Beide Sätze als ausgewiesen gekennzeichnet; der zweite Schlüsselsatz aus der Modultabelle genommen. |
| 8 | Keine Instanz ergänzt (kein Pflichtpunkt für das Ergebnis). |
| 9 | „Satzteil 1“ ersetzt. |
| 10 | Arbeitsunterlagen berichtigt. |

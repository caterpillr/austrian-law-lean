# Semantisches Review: Gemeindevorstand und Abberufung in Tirol, Burgenland, Kärnten

Geprüft: `AustrianLawLean/TirGO/Vorstand.lean`, `AustrianLawLean/BgldGO/Vorstand.lean`, `AustrianLawLean/KtnAGO/Vorstand.lean`, die Fragen für
diese drei Länder in `AustrianLawLean/Fragen/Gemeindevorstand.lean` und das Prüfblatt der Arbeit. Zuerst wurden die Gesamtfassungen gelesen,
dann die Module. Keine Rechtsauskunft.

## Klasse 1: falsches Rechtsergebnis

### 1.1 Tirol: Stimmenthaltung fehlt bei der Selbstauflösung
`TirGO.Vorstand.selbstaufloesung`, `frage_tirol_selbstaufloesung`, Lesart „Zwei Drittel der abgegebenen Stimmen“, Befund
„Sieben Ja-Stimmen bei zehn abgegebenen reichen“.
§ 45 Abs 3 TGO: „Stimmenthaltung gilt als Ablehnung.“ Das Modell teilt nur durch `ja + nein`; die Lesart sagt „Enthaltungen sind nicht
gerechnet“. In der Frage sind 11 anwesend und nur 10 Stimmen genannt. Hat sich das elfte Mitglied enthalten, stehen 7 Ja gegen 4
Ablehnungen (3·7 = 21 < 22): nicht beschlossen. Modell und Frage sagen „ja“.
Vorschlag: Enthaltungen als Ablehnung zählen (`3 * ja ≥ 2 * anwesend` ergibt `ja`; `3 * ja < 2 * (ja + nein)` ergibt `nein`; dazwischen
`offen`, solange nicht bekannt ist, ob der Rest sich enthalten hat oder befangen war; oder ein Feld `enthaltungen`). Frage, Lesart und
Befund anpassen, § 45 Abs 3 zitieren.

### 1.2 Kärnten: derselbe Fehler beim Beschluss über den Volksentscheid
`KtnAGO.Vorstand.absetzungEingeleitet`, Lesart „zwei Dritteln der Stimmen“.
§ 39 Abs 2 K-AGO: „Stimmenthaltung und Erklärungen, weder zuzustimmen noch abzulehnen, gelten als Ablehnung.“ Gegenbeispiel:
`absetzungEingeleitet _ 15 19 9 4` (zwei Enthaltungen) ergibt `ja` (27 ≥ 26), nach § 39 Abs 2 sind es 9 von 15 (27 < 30): nein.
Vorschlag wie 1.1; § 39 Abs 2 zitieren.

### 1.3 Burgenland: Die zweite Sitzung (Beschlussfähigkeit mit der Hälfte) fehlt
`BgldGO.Vorstand.misstrauenBuergermeister`.
§ 41 Abs 1 Bgld. GemO: War der Gemeinderat nicht beschlussfähig, kann für dieselben Gegenstände neuerlich einberufen werden; dann ist er
beschlussfähig, „wenn mindestens die Hälfte der Mitglieder anwesend ist“. Das Modell verlangt immer zwei Drittel.
Gegenbeispiel: 15 Mitglieder, zweite Sitzung, 8 anwesend, Antrag von 4, 6 Ja, geheim: nach dem Gesetz ausgesprochen, Modell `nein`.
Vorschlag: Eingabe `zweiteSitzung : Bool` (dann `mitglieder ≤ 2 * anwesend`), oder zwischen Hälfte und zwei Dritteln `offen`. Das
Kopfzitat und die Lesart nennen die Hälfte mit; die ordnungsgemäße Ladung aller Mitglieder (§ 41 Abs 1 Satz 1) als Annahme nennen.

## Klasse 2: zu sichere Aussage

### 2.1 Tirol: Tagesordnung bei der Selbstauflösung
`selbstaufloesung`, `frage_tirol_selbstaufloesung`.
§ 35 TGO: Über einen Antrag auf Selbstauflösung darf nur abgestimmt werden, wenn er in der in der Einladung bekannt gegebenen
Tagesordnung enthalten ist. Eine Dringlichkeit hilft also nicht. Die Funktion prüft das nicht, und weder „Nicht modelliert“ noch die Frage
nennen es. Vorschlag: Parameter `inTagesordnung : Bool`, oder ausdrückliche Annahme im Kopf und in der Frage.

### 2.2 Tirol: „Zwei reichen nie“
`weigerung`, `tir_weigerung_erst_beim_dritten_mal`, Befund.
§ 25 Abs 2 lit c nennt die Weigerung, das Mandat auszuüben; „als Weigerung der Ausübung des Mandates gilt“ auch das dreimalige
Fernbleiben. Das ist eine Fiktion für einen Fall, keine abschließende Begriffsbestimmung. Wer nach Aufforderung ausdrücklich erklärt, das
Mandat nicht auszuüben, weigert sich auch ohne drei Fehlzeiten. Das Modell gibt dort `nein`, der Befund sagt „nie“.
Vorschlag: Eingabe `ausdruecklichVerweigert : Bool`, oder unter drei Fehlzeiten `offen`; „nie“ streichen. Außerdem nennen, dass der
Verlust erst mit Bescheid der Landesregierung eintritt (`ja` heißt nur: Tatbestand erfüllt).

### 2.3 Kärnten: Abwahl ohne Beschlussfähigkeit
`abwahlDurchGemeinderat` (und `abwahlDurchPartei`), `ktn_abwahl_zaehlt_alle_parteimitglieder`.
`abwahlDurchGemeinderat _ 3 3 true = ja` steht als Satz da, ohne dass gefragt wird, ob der Gemeinderat beschlussfähig war (§ 37 Abs 1:
zwei Drittel; § 38: Wahlen). Bei 23 Mitgliedern und 3 Anwesenden gibt es keinen Beschluss. Auch die Abwahl durch die Partei findet in
einer Sitzung des Gemeinderates statt.
Vorschlag: `anwesend`/`mitglieder` als Eingaben (mit § 37 Abs 2), oder die Beschlussfähigkeit als Annahme in Kopf und Docstrings nennen.

### 2.4 Kärnten: Die Frage behauptet mehr als der Satz
`frage_ktn_absetzung_einleiten`: Die Antwort beginnt mit „Nein, abgesetzt wird er durch Volksentscheid“. Der Satz zeigt nur, dass ein
Beschluss mit 10 zu 5 den Volksentscheid einleitet und dass 500 von 1000 nicht genügen. Dass der Gemeinderat nicht selbst abwählen kann,
steht in keinem Satz. Das Ergebnis selbst stimmt (§ 65 Abs 1 lit e und f, § 66 Abs 1). Vorschlag: Frage auf den Satz zuschneiden („Genügt
der Gemeinderatsbeschluss?“) oder „im Modell endet das Amt nur über `amtEndet`“.

## Klasse 3: kleine Mängel

* `KtnAGO.Vorstand.vorstandsgroesse`: Bei 11 Gemeinderäten (bis 1000 Einwohner) sagt § 22 Abs 1 durchaus, wer im Vorstand ist: Bürgermeister
  und zwei Vizebürgermeister. Das Modell gibt `some none` („nicht genannt“); das Beispiel nimmt mit 21 eine Zahl, die § 18 nicht kennt.
  Vorschlag: 11 behandeln oder unter „Nicht modelliert“ nennen.
* `KtnAGO` § 67 Abs 4 (geltende Fassung): Die Stimmabgabe hat in einer Wahlzelle zu erfolgen. Das Kopfzitat bricht vorher ab, `geheim`
  erwähnt die Wahlzelle nicht.
* `BgldGO.Vorstand.verlangenBeschlossen`: Ist nicht einmal die Hälfte anwesend (15 Mitglieder, 7 anwesend, 5 Ja), kommt `offen` statt
  `nein`, weil die Beschlussfähigkeit nicht geprüft wird. Ebenso ergibt `anwesend = 0, ja = 0` `offen`.

## Klasse 4: Prüfblatt und Prosa

* Im Prüfblatt fehlen Paragraphen, die das Ergebnis ändern: Tirol § 35 (Tagesordnung) und § 45 (Enthaltung), Kärnten § 37 bis § 39
  (Beschlussfähigkeit, Enthaltung). Kärnten § 18 Abs 4 (verringerte Mitgliederzahl für die Mehrheit beim Volksentscheid) fehlt ebenfalls;
  er ändert nur, welche Zahl man als `mitglieder` eingibt. Burgenland § 41 Abs 1 ist nur zur Hälfte gelesen (1.3).
* `KtnAGO`, Geltungsbeginn § 22: Die Amtsperiode beginnt je Gemeinde mit der ersten Sitzung (§ 20 Abs 1), nicht einheitlich am
  1. April 2015. Als Lesart genannt; für Stichtage im April 2015 wäre `none` vorsichtiger.

## Nachgeprüft ohne Fund

* Tirol: `stellvertreterZulaessig` (Grenzen 1000/5000) und `weitereZulaessig` (ein Viertel, mindestens eines).
* Burgenland: `vorstandsgroesse`, `mitgliederMitBuergermeister`, `antragUnterfertigt`, `abgesetzt` (40 %, mehr als die Hälfte der gültigen
  Stimmen), `misstrauenVorstandsmitglied` (mit der genannten Lesart).
* Kärnten: `amtEndet`, `abwahlAntrag`, `nachwahlRechtzeitig`, die Zählung aller Parteimitglieder in `abwahlDurchPartei`.
* Fragen `frage_tirol_zwei_stellvertreter`, `frage_bgld_beteiligung`, `frage_bgld_vier_von_fuenfzehn`, `frage_ktn_drei_von_sieben`.
* Judikaturabfrage wiederholt (`ris_gate.py`, VfGH, ‚K-AGO §67‘ und zusätzlich ‚K-AGO §22‘): je 0 Treffer in den Rechtssätzen; die Angabe
  zu § 67 stimmt.

## Erledigung (26. 12. 2026)

| Fund | Entscheidung |
|---|---|
| 1.1, 1.2 | Übernommen: Enthaltung gilt als Ablehnung; zwischen den beiden Zählungen `offen`. Der Beschluss zum Volksentscheid beginnt mit der gelesenen Fassung des § 39 (1. Jänner 2023). |
| 1.3 | Übernommen: neuerliche Sitzung mit der Hälfte, auch beim Verlangen nach Abs 1. |
| 2.1 | Übernommen: Tagesordnung ist Eingabe. |
| 2.2 | Übernommen: ausdrückliche Weigerung ist Eingabe; der Bescheid ist genannt. |
| 2.3 | Übernommen: Anwesende, Mitglieder und zweite Sitzung sind Eingaben. |
| 2.4 | Übernommen: Frage auf den Satz zugeschnitten. |
| Klasse 3 | Übernommen: 11 Gemeinderäte ergeben 3; Wahlzelle zitiert; Beschlussfähigkeit beim Verlangen. |
| Klasse 4 | Übernommen; § 22 K-AGO wird erst ab 1. Jänner 2016 angewandt. |

# Zweites Review 27. Dezember 2026: K-WBFG 2017, Mietwohnbau, Vergabe, Ersterwerb, Eigenmittelersatz, Sanierung

**Gegenstand:** `AustrianLawLean/KtnWBFG/{Mietwohnbau,Vergabe,Ersterwerb,Eigenmittelersatz,Sanierung}.lean` und
`Fragen/WohnbaufoerderungKaernten.lean`, mit Schwerpunkt auf den nach dem ersten Review eingefügten Geltungsbeginn-Sperren.
`Foerderungswerber.lean` nur, soweit die neuen Module es aufrufen.

**Verfahren:** Zuerst Gesetzestext, Fragen und Signaturen gelesen, dann die Rümpfe. Quellen nur lokal (Fassungstexte des Pakets,
Gesamtfassung im Zwischenspeicher). Lean nicht gebaut, Gegenbeispiele von Hand ausgewertet. **Nicht vorhanden:** die früheren Fassungen
des § 5 (`LKT40011825`, `LKT40014888`) und des § 15 (`LKT40011835`). Keine Rechtsauskunft.

Klassen nach der Skill-Datei: **1** verdrehte Ungleichung oder Rundung, **2** sachlicher Widerspruch zum Text, **3** überzogen oder
fehlender Fall, **4** kleine Unschärfe. Klasse 1 wurde nicht gefunden.

## Klasse 2

1. **Die Toleranz des § 5a gilt im Modell schon vor 2022** (`Ersterwerb.lean`, `ersterwerb`, Z. 163). § 5a (`LKT40016129`, LGBl.
   Nr. 99/2021) gilt seit 1. Jänner 2022; die Gesamtfassungen 2018 und 2021 führen keinen § 5a. `ersterwerb` sperrt nur Anträge vor 2018
   und ruft sonst `Foerderungswerber.ausgang` auf. Gegenbeispiel: `ersterwerb geltend beispielPersonCentUeber { beispielKauf with antrag :=
   ⟨2019, 5, 4⟩ }` ergibt `some (.gefoerdert 25)`. Ob der alte § 5 selbst eine Toleranz hatte, ist mit den lokalen Quellen nicht zu
   klären. Vorschlag: für Anträge vor 2022 bei Einkommen über der Grenze `some .offen` (oder `none`), Lesart im Kopf, Beispiel für
   31. 12. 2021 und 1. 1. 2022.
2. **§ 19 wird nach dem Tag der Meldung gesperrt statt nach dem Wohnbauprogramm** (`Mietwohnbau.lean`, `zaehlbar` Z. 123,
   `endabrechnungBis` Z. 225, `kuendbarWegenEndabrechnung` Z. 231). Nach § 50 Abs 7 gelten für Vorhaben aus früheren Programmen die
   früheren Bestimmungen; der Kopf sagt das selbst. Die Meldung der Vollendung liegt bei solchen Vorhaben oft nach 2018. Gegenbeispiel:
   Vorhaben im Programm 2016, Meldung 2. 3. 2019, Vorlage 2021: das Modell sagt `some .ja` (kündbar). Vorschlag: `programmJahr` als Eingabe
   wie bei `foerderfaehig` und `kaufoption`.
3. **Angemessene Fläche von heute für Anträge 2018 bis 2022** (`Eigenmittelersatz.lean`, `anteilAngemessenCent` Z. 80,
   `sicherUnzumutbarCent` Z. 85). § 15 Abs 3 wurde mit 1. Jänner 2023 neu gefasst (`LKT40011835` → `LKT40017392`), die frühere Fassung ist
   nicht gelesen. `sicherUnzumutbarCent ⟨2019, 1, 1⟩ …` rechnet mit den Flächen von 2023. Das Prüfblatt (1b, „22-24 … keiner“) übersieht
   den Verweis. Vorschlag: vor 2023 `none` (mit Lesart), oder die alte Fassung holen und vergleichen.

## Klasse 3

4. **`some false` beim Annuitätenzuschuss ist ein sicheres Nein aus einer nur hinreichenden Liste** (`Ersterwerb.lean`, `einzustellen`
   Z. 192). § 9 Abs 2: „jedenfalls einzustellen“; nach § 9 Abs 1 Z 6 regeln die Richtlinien die Einstellung und Rückforderung, also auch
   weitere Gründe. Vorschlag: `Option Wertung` mit `.ja` oder `.offen`, oder den Namen `…Jedenfalls` und den Docstring so fassen.
5. **Wohnheim ohne Vergabeauflage** (`Mietwohnbau.lean`, `tatsachenErfuellt` Z. 183). § 17 Abs 3 erfasst jedes Wohnheim. `gross` ist aber
   unabhängig von `vorhaben`: `{ beispielAntrag with vorhaben := .wohnheim, gross := false, vergabeGesichert := false }` ergibt `some .ja`.
   Vorschlag: `(!(a.gross || decide (a.vorhaben = .wohnheim)) || a.vergabeGesichert)`.
6. **§ 50 Abs 8 nicht als Eingabe** (`Sanierung.lean`, `vergabeauflage` Z. 244; `Mietwohnbau.lean`, `foerderfaehig` Z. 188). §§ 17 Abs 3
   und 28 Abs 2 gelten nicht für vor dem Inkrafttreten durch außenwirksamen Akt eingeleitete Vergabeverfahren. Der Docstring von
   `vergabeauflage` nennt das, die Funktion sagt für einen Antrag 2018 mit Verfahren von 2017 trotzdem `some true`. Vorschlag: Eingabe
   `verfahrenVor2018`, oder unter „Nicht modelliert“ und den Docstring-Satz als Grenze formulieren.
7. **§ 26 Abs 3 ohne „zweckmäßig“** (`Sanierung.lean`, `beratungErfuellt` Z. 215). Die Richtlinien dürfen die Beratung nur verlangen, wenn
   die Maßnahmen energierelevant sind **und** die Beratung für die Beurteilung der Energieeffizienz zweckmäßig ist. Geprüft wird nur
   `energierelevant && richtlinienVerlangenBeratung`. Vorschlag: zweite Bedingung als Eingabe, oder im Docstring als in
   `richtlinienVerlangenBeratung` enthalten ausweisen.
8. **Die Empfehlung des Beirates heilt auch Abbruchkosten** (`Mietwohnbau.lean`, `kostenEingehalten`, Z. 178). § 17 Abs 1 Z 2 nennt
   Gesamtbaukosten und förderbare Abbruch- und Entsorgungskosten; die Überschreitung nach dem letzten Satz ist nur für die
   „angemessenen Gesamtbaukosten“ zulässig. Vorschlag: zwei Felder.

## Klasse 4

9. Kopf `Mietwohnbau.lean` Z. 50: „§§ 10 und 16 bis 19 rechnen nur das geltende Recht für diese Vorhaben“. § 50 Abs 12 Satz 2 wendet
   § 18 Abs 3 auch auf vor 2018 beantragte und auf Vorhaben früherer Programme an. `uebertragung` hat richtigerweise keine Sperre; der
   Kopf soll den Absatz nennen.
10. `bewilligung_nicht_bei_wohnung` (`Ersterwerb.lean` Z. 249) ist mit `rfl` bewiesen und entfaltet nur `bewilligungW`, steht aber in
    Modultabelle und Befund, ohne als ausgewiesen gekennzeichnet zu sein (AGENTS.md, „Namen, Überschriften und Befunde“).
    `zuschuss_endet` ist ebenso nur die Definition. Vorschlag: im Docstring ausweisen, in der Modultabelle ersetzen.
11. `frage_junges_haus`: „Nein“ nennt von lit b nur die Barrierefreiheit, nicht die Maßnahmen für Menschen mit Behinderung oder
    Pflegebedürftige, die gerade eine Dämmung betreffen können. Ergänzen.
12. `frage_kaufoption`: „ab 2023 beantragt … fünf Jahre“ gilt nur für Vorhaben aus den Wohnbauprogrammen ab 2018 (§ 50 Abs 7). Ergänzen.

## Prüfblatt, drei Zeilen „ohne Wirkung“ nachgelesen

* **§§ 6 bis 8** (Mittel, Arten, Kredite): keine Voraussetzung für die modellierten Ergebnisse. Bestätigt.
* **§ 11** (Sicherstellung): Pfandrecht, Rang, Entlassung aus der Haftung, Treuhanderklärung; ändert kein Ergebnis. Bestätigt.
* **§§ 34 bis 42** („nicht Gegenstand“): bei § 4 und § 42 nur Verweise bzw. Verfahren; § 42 Abs 6 (Nachweis der Begünstigung für §§ 14, 22,
  25 Abs 2 Z 8) ist durch die Personeneingaben abgedeckt, § 42 Abs 5 (Antrag gilt als nicht eingebracht) steht in `Nutzung.lean`. Die
  §§ 34 bis 41 (Wohnbeihilfe) wurden nur nach Überschrift eingeordnet, nicht gelesen.
* Nebenbei: Zeile 1b „9, 10, 16-19, 22-24, 27, 28: Unterschied keiner“ stimmt für die Paragraphen selbst, nicht für ihre Verweisziele
  (§ 5, § 5a, § 15; Funde 1 und 3).

## Ohne Befund

Sperren vor 2018 in `ersterwerb` (Antrag und alte Zusage, § 50 Abs 5 und 6), `foerderfaehig` und `kaufoption` (Programm, Abs 7),
`Sanierung.fassung` (Antrag, Abs 6); Fassungsgrenzen der §§ 25 und 26; zwei Drittel (einschließlich); 5 %, 80 %, 240 Monate; § 9 Abs 2
Z 1 bis 5; § 16 Abs 1 Werber; § 20 Abs 3 bis 5; § 27; §§ 28 Abs 2 und 29.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 (§ 5a vor 2022) | Behoben: `Ersterwerb.personAusgang`; Antrag vor 2022 mit Einkommen über der Grenze ergibt `offen` (ein Mangel ohne Einkommensbezug versagt weiter), Lesart im Kopf, Beispiele am 31. 12. 2021 und 1. 1. 2022. |
| 2 (§ 19 nach Meldetag) | Behoben: `endabrechnungBis` und `kuendbarWegenEndabrechnung` verlangen `programmJahr` (§ 50 Abs 7); `zaehlbar` entfällt. Beispiel Programm 2016. |
| 3 (§ 15 Abs 3 vor 2023) | Behoben: `sicherUnzumutbarCent` liefert vor 2023 `none`, Lesart im Kopf; die alte Fassung ist nicht gelesen. |
| 4 (§ 9 Abs 2 sicheres Nein) | Behoben: `einzustellen` liefert `ja` oder `offen`, nie `nein`. |
| 5 (Wohnheim ohne Vergabeauflage) | Behoben: die Auflage gilt für jedes Wohnheim, auch ohne `gross`; Beispiel. |
| 6 (§ 50 Abs 8) | Behoben: Eingabe `verfahrenVorInkrafttreten` in `Mietwohnbau.Antrag` und `Sanierung.vergabeauflage`. |
| 7 (§ 26 Abs 3 ‚zweckmäßig‘) | Behoben: Eingabe `beratungZweckmaessig` für die Fassungen ab 10. 12. 2019. |
| 8 (Beirat und Abbruchkosten) | Behoben: eigene Eingabe `abbruchkostenEingehalten`, die die Empfehlung nicht heilt. |
| 9 (§ 50 Abs 12) | Behoben: Kopf nennt Abs 12 Satz 2 (§ 18 Abs 3) und Abs 8. |
| 10 (Entfaltung der Definition) | Behoben: beide Sätze als ausgewiesen gekennzeichnet; `bewilligung_nicht_bei_wohnung` nicht mehr in der Modultabelle. |
| 11 (`frage_junges_haus`) | Behoben: Antwort und Satz nennen die Ausnahme für Behinderung und Pflege. |
| 12 (`frage_kaufoption`) | Behoben: Antwort nennt das Wohnbauprogramm ab 2018. |

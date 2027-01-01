# Review: Stmk. Landespersonalvertretungsgesetz 1999, § 22 Abs 3 bis 5 (1. 1. 2027)

Gegenstand: `AustrianLawLean/StmkLPVG/Freistellung.lean`, `AustrianLawLean/Fragen/PersonalvertretungLand.lean`.
Vorgehen: erst den ganzen Gesetzestext gelesen (Prüfblatt), dann die Fragen aus dem Text beantwortet, dann das Modell gelesen.
Ohne RIS-Abfrage; Lean nicht neu gebaut.

## Ergebnis

Kein Fund der Klasse 1. Zwei Funde der Klasse 2 (Vorgaben des § 4 fehlen), einer der Klasse 3, drei der Klasse 4.

Bestätigt:

* Die fünf Zitate in „…“ im Modulkopf stehen wortgleich im Gesetzestext.
* Stufen des Abs 3 (5 000: drei, 5 001: vier, 6 001: fünf) stimmen.
* Abzug von zwei Mandaten je Fraktion (Abs 5 Z 1) stimmt: In diesem Zweig hat jede Fraktion nach Abs 4 genau eine Freistellung.
* Die Rechnung mit fortlaufenden Teilern stimmt mit der Kennzahl des Textes überein. Nachgerechnet in Python (Nachbau des Modells) für
  alle zulässigen Eingaben mit 1 bis 4 Fraktionen, mindestens 2 Mandaten je Fraktion, höchstens 17 Mandaten und 17 Freistellungen:
  16 206 Fälle, keine Abweichung, auch bei Los.
* Die Antworten der drei Fragen folgen rechnerisch aus dem Text (Frage 2 und 3 aber mit unmöglichen Mandatszahlen, Fund 2).

## Funde

### 1. Klasse 2: Fraktionen mit nur einem Mandat (§ 4 Abs 3)

§ 4 Abs 3: Eine Fraktion können nur Wählergruppen bilden, „die über mindestens zwei Mandate verfügen“. `freistellungen` weist nur
0 Mandate ab. Der Modulkopf sagt zum Fall mit einem Mandat, „der Wortlaut sagt dazu nichts“; das trifft nicht zu.
Gegenbeispiel: Das Beispiel `freistellungen … 3000 .ja [1, 1, 1, 1, 1] = some [1, 1, 1, 0, 0]` gibt drei Gruppen eine Freistellung
nach Abs 4, obwohl keine davon eine Fraktion sein kann (ebenso das Beispiel mit `.offen`).
Vorschlag: `mandate.any (· < 2)` ergibt `none`; Lesart im Kopf streichen, § 4 Abs 3 zitieren; Beispiel etwa mit `[5, 4, 4, 2, 2]`.

### 2. Klasse 2: mehr als 17 Mandate (§ 4 Abs 2)

Die Landespersonalvertretung „besteht aus 17 Mitgliedern“. Das Modell prüft das nicht. Frage `frage_stmklpvg_zwei_drei` beschreibt
20 und 10 Mandate (30), `frage_stmklpvg_gleichstand_offen` 12 und 12 (24); beide Lagen kann es nicht geben. Ebenso die Beispiele
`[20, 10]`, `[12, 12]`, `[20, 10, 0]`.
Vorschlag: Summe über 17 ergibt `none`; Ersatz: `[10, 5]` bei 5 000 ergibt `[2, 1]`, `[8, 8]` bei 5 000 ergibt `none`,
`[8, 8]` bei 5 001 ergibt `[2, 2]`.
Dazu: Ab 19 001 Bediensteten ergibt Abs 3 mehr als 17 Freistellungen (`landesFreigestellt 19001 = 18`). Das ist im Kopf zu nennen,
und `freistellungen` sollte dort nichts Bestimmtes verteilen.

### 3. Klasse 3: offene Frage im Code entschieden (mehr Freistellungen als Mandate)

Der Kopf nennt es offen, ob eine Fraktion mehr Freistellungen als Mandate bekommen kann, der Code gibt aber `some [4, 1]` für
`[3, 2]` bei 6 001. Abs 3 stellt Mitglieder der Landespersonalvertretung frei; vier von drei Mitgliedern gibt es nicht.
Vorschlag: `none`, sobald ein Anteil die Mandate der Fraktion übersteigt. Das Beispiel gehört als `example` in den Code
(derzeit nur Prosa).

### 4. Klasse 4: Fälle mit `none` unvollständig beschrieben

Der Docstring von `freistellungen` nennt fehlenden Antrag, Los und Fraktion ohne Mandat. `none` kommt auch vor dem 1. 7. 1999,
bei leerer Liste mit Antrag und dann, wenn alle Fraktionen nach dem Abzug 0 Mandate haben (`[2, 2]` bei 5 000: Kennzahl 0, der Text
ergibt keine Verteilung). Der dritte Fall ist zulässig und kein Los. „Ohne Antrag“ ist nur bei `.offen` `none`; bei `.nein` kommen
Nullen. Der Satz im Kopf „keine Freistellung über Abs 4 hinaus“ passt nicht zu `[1, 1]` (das Ergebnis ist `none`).
Vorschlag: Docstring ergänzen, Beispiel `[2, 2]`.

### 5. Klasse 4: Lesart der Kennzahl ohne Vergleich im Code

AGENTS.md verlangt bei anderer Rechenweise einen Äquivalenzsatz oder `decide`-Beispiele, die beide Formulierungen vergleichen.
Beides fehlt. Auch nicht genannt ist, dass „zu vergebende Dienstfreistellungen“ in Z 1 als die verbleibende Zahl gelesen wird (die
Beispiele „drei“, „vier“ des Textes ließen an die Gesamtzahl denken; mit dem Abzug wäre das aber nicht stimmig).
Vorschlag: Kennzahl als kleine Definition und zwei bis drei Vergleichsbeispiele, dazu ein Satz im Kopf.

### 6. Klasse 4: „Nicht modelliert“ und Rechtsprechung

* Es fehlen § 35 (Mandat ruht oder erlischt, Ersatzmitglied; ändert, wer freigestellt werden kann) und der Ausschluss nach § 1 Abs 2
  bei der Zahl der Bediensteten (der Kopf verweist nur allgemein auf § 1). Nach den Funden 1 und 2 gehören auch § 4 Abs 2 und 3
  in den Kopf.
* Die im Kopf beschriebene Rechtsprechungssuche (auch Justiz und Entscheidungstexte) konnte ohne RIS nicht nachgeprüft werden. Das
  Themenverzeichnis belegt nur eine Titelsuche nach Rechtssätzen bei VwGH, LVwG und VfGH ohne Treffer. Der Satz sollte nur stehen
  bleiben, wenn die Abfragen so gelaufen sind.

## Andere Bestimmungen

Auf das Ergebnis wirken § 1 Abs 2 (wer zählt), § 4 Abs 2 und 3 (Mandate, Fraktion) und § 35 (wer freigestellt werden kann).
§§ 44 bis 46 enthalten keine Übergangsregel zu § 22; eine Frist oder Strafbestimmung enthält § 22 Abs 3 bis 5 nicht.

## Erledigung

| Fund | erledigt |
| --- | --- |
| 1 | Fraktionen mit weniger als zwei Mandaten ergeben `none`; Beispiele geändert, falsche Aussage im Kopf gestrichen. |
| 2 | Mehr als 17 Mandate und mehr als 17 Freistellungen nach Abs 3 ergeben `none`; Fragen und Beispiele auf mögliche Lagen umgestellt. |
| 3 | Mehr Freistellungen als Mandate ergibt `none`, mit Beispiel. |
| 4 | Alle `none`-Fälle im Docstring; Beispiel `[2, 2]`. |
| 5 | Zwei Vergleichsbeispiele zur Kennzahl, Lesart der ‚verbleibenden‘ Zahl genannt. |
| 6 | § 1 Abs 2, § 4 und § 35 unter ‚Nicht modelliert‘ bzw. im Kopf. Die Rechtsprechungsabfrage wurde am 1. Jänner 2027 wiederholt (vier Gerichtszweige, Rechtssätze und Entscheidungstexte, kein Treffer) und der Kopf danach formuliert. |

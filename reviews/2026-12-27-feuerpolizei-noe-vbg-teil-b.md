# Semantische Prüfung: Feuerpolizei NÖ und Vorarlberg, Teil B (Brandfall, Strafen, Reinigung, Fragen)
Keine Rechtsauskunft. Stand: 27. Dezember 2026. Erst Gesetzestexte und Fragen gelesen und selbst beantwortet, dann der Code. Die Antworten der sieben gestellten
Fragen stimmen im Ergebnis mit dem Gesetz überein; Einschränkungen unten. Beispiele am Code abgelesen, `lake build AustrianLawLean.Fragen.Feuerpolizei` läuft durch.
Klassen: 1 falsches Ergebnis, 2 irreführend, 3 Lücke, 4 Wortlaut.

## Klasse 1
### 1.1 Löschen und Retten fehlen: Pflichtverletzung wird verneint
`NOeFwG/Brandfall.lean`, `Verhalten`, `brandfallPflichtVerletzt` (Tag `@key 20001094/p26/z1`). `⟨.ja, true, true, false, true⟩` ergibt `.nein`, auch wenn ein
Feuerlöscher am Ort nicht benützt, eine gefährdete Person nicht gerettet oder die erweiterte Löschhilfe nicht unterstützt wird. § 26 Z 1 NÖ FG 2015 verlangt „die
erforderlichen Sofortmaßnahmen“, lit b „zu warnen und zu retten“, lit c erste Löschhilfe, lit d Unterstützung (strafbar nach § 85 Abs 1 Z 11). Der Docstring nennt
lit a bis d; „Nicht modelliert“ schweigt. Abhilfe: Eingaben für retten, lit c und lit d.

## Klasse 2
### 2.1 Installateur: nur die Gasfeuerstätte, nicht die Feuerungsanlage
`Fragen/Feuerpolizei.lean`, `installateur_gas`. Frage „meine Gasheizung“, Antwort „Ja“. § 3 Abs 1 Satz 2 erlaubt anderen Gewerbetreibenden nur die „Gasfeuerstätten“;
Abgasfang und Verbindungsstücke gehören nach § 2 Abs 1 zur Feuerungsanlage und bleiben nach Satz 1 beim Rauchfangkehrer. Die Antwort muss das sagen.

### 2.2 § 85 Z 3: Feststellung durch den Rauchfangkehrer auch für § 10, und weiter als die Entscheidung
`NOeFwG/Strafen.lean`, `verwirklicht`, `.mangel`. Lagerung im Freien nach § 10, Behebung mit Bescheid aufgetragen, Frist abgelaufen, nicht behoben: `.mangel true
true false false` ergibt `none`. § 10 kennt weder Rauchfangkehrer noch Nachbeschau (nur § 15 Abs 4, über § 21 Abs 2 sinngemäß); nach dem Wortlaut ist der Tatbestand
verwirklicht. LVwG-S-1668/001-2017 betraf einen § 15-Mangel, bei dem für die Behebung selbst keine Frist gesetzt war (nur für die Bescheinigung). Der Kopf
verschweigt das.

### 2.3 Stillgelegter Kessel: Antwort setzt Ungenanntes voraus
`Fragen/Feuerpolizei.lean`, `stillgelegter_kessel`. „Nein“ gilt für Kehrtermine, nachdem der Kessel länger als ein Jahr unbenützt war (so auch LVwG-S-1094/001-2026).
Termine im ersten Jahr des Stillstands waren noch Pflicht (§ 18 Abs 2); ob sie verjährt sind (§ 31 VStG), prüft das Modell nicht. Ein Satz dazu genügt, ebenso dass
die fehlende Anzeige nicht in § 85 steht.

### 2.4 § 29 Z 1 ist getaggt, aber nicht abgebildet
`NOeFwG/Brandfall.lean`, `gemeindeDarfRaeumen` (`@key …/p29/z1`, Docstring „Zutritt verbieten“). Die Funktion verlangt `zumSchutzNoetig`, das nur die Räumung (Z 2)
kennt: `.ja .nein` ergibt `.nein`, obwohl das Zutrittsverbot bei Gefahr im Verzug zulässig ist. Auch „im Brand- oder Gefahrenfall“ ist keine Eingabe.
## Klasse 3
- `VbgFwG/Reinigung.lean`, `darfReinigen`: „im Rahmen ihrer gewerberechtlichen Befugnis“ ist keine Eingabe; jeder andere Gewerbetreibende erhält bei Gasfeuerstätten
  `true` (nur die Frage nennt die Annahme).
- `darfReinigen`/`selbstreinigungBewilligbar` (`@key …/p3/abs4`): die zwingende Auflage des § 3 Abs 4 (mindestens einmal im Jahr Überprüfung durch den
  Rauchfangkehrer) fehlt ganz, auch unter „Nicht modelliert“.
- `dampfkesselFrist`: kürzere Fristen der Gemeinde (§ 2 Abs 5) fehlen; `.fest 8` ergibt 3, auch wenn die Gemeinde 1 bestimmt hat.
- `hoechstabstand`: „einmal jährlich“ wird als Höchstabstand von 12 Monaten gelesen (statt je Kalenderjahr); nicht unter „Lesarten“.
- `NOeFwG/Strafen.lean`, `.kehren`: ist der Kehrtermin versäumt, der vereinbarte Ersatztermin aber noch nicht gekommen, ergibt `.kehren false false false` schon
  `some true` („weder … noch“). Bei Z 3 wird die laufende Frist behandelt, hier nicht.
- `NOeFwG/Brandfall.lean`, `brandsicherheitswacheVorzuschreiben`: § 22 erfasst nur Veranstaltungen „gemäß § 4 Abs. 1 NÖ Veranstaltungsgesetz“; Parameter
  `veranstaltung` und Docstring lassen das weg.
- `brandfallPflichtVerletzt`: `verstaendigt := false` gilt bei Zumutbarkeit immer als Verletzung, auch wenn die Feuerwehr schon verständigt ist. Der Text („die
  erforderlichen“) lässt das offen; als Lesart nennen.
- `PRUEFBLATT.md`, Vbg § 1 „unbestimmt“: Abs 2 bis 4 enthalten bestimmte Gebote (etwa keine Asche in Holzgefäßen, Feuer bis zur letzten Glut überwachen), strafbar
  nach § 58 Abs 1 lit a. Als „nicht modelliert“ vertretbar, die Begründung nur teilweise.
## Klasse 4
- `VbgFwG/Reinigung.lean`, Kopf „Rechtsprechung“: Treffer zu „§§ 6 bis 9“ seien nicht die modellierten Regeln, aber § 6 Abs 2 ist modelliert (LVwG-323-1/2019-R1
  führt ihn als Norm und legt § 6 Abs 1 mit aus).
- `VbgFwG/Strafen.lean`, „Nicht modelliert“: § 22 VStG (Subsidiarität) fehlt, obwohl das Prüfblatt sagt, der Kopf nenne ihn.
- `VbgFwG/Strafen.lean`, `Tat.bewilligung`: „eine Verordnung“ statt „einer Verordnung nach § 2 Abs. 4“.
- `ausbrennenZulaessig`: das „soll“ des § 4 Abs 2 (nasse oder verschneite Dächer) ergibt `.ja` bei trockenem Dach, das „sollen nicht“ des Abs 4 dagegen `.offen`; Abs
  2 Halbsatz 2 unter „Nicht modelliert“ nennen.
- `hoechstabstand`: bei Gas verlangt der Text jährliches Überprüfen und Reinigen nur „nötigenfalls“, der Docstring sagt „Reinigungen“.

## Geprüft ohne Befund
Zitate in den Köpfen; Stichtage (§ 85 Z 6 21./22. 8. 2017, Vbg § 6 und § 58 31. 12. 2022/1. 1. 2023; alt gegen neu in § 85 weicht nur Z 6 ab); Jahresfrist des § 27
Abs 3 samt 29. Februar; Wochenfrist § 29 Abs 2 über Christtag; § 24 Ausnahme bis vier Geschoße. OGH 7 Ob 204/22h und die drei LVwG-Zitate stehen so in den Texten.
Prüfblatt: §§ 55 bis 57 und 59, 60 gelesen, ohne Befund; §§ 14 bis 28 liegen außerhalb des Pakets (§§ 17, 22 haben eigene, nach § 58 strafbare Pflichten). Die
Abfrage „Feuerpolizeiordnung Vorarlberg“ wiederholt: LVwG 6, VwGH 8 Treffer wie angegeben.

## Erledigung
| Fund | Erledigt |
|---|---|
| 1.1 | `Verhalten` hat Eingaben für Retten, erste und unterstützende Löschhilfe; Beispiele je Pflicht |
| 2.1 | Antwort und Docstring: nur die Gasfeuerstätte; Fänge und Verbindungsstücke beim Rauchfangkehrer |
| 2.2 | `.mangel` unterscheidet Mängel mit Nachbeschau (§§ 15, 21) von § 10; Übertragung als Analogie benannt |
| 2.3 | Annahme in der Antwort ergänzt |
| 2.4 | `gemeindeDarfZutrittVerbieten` neu; Brand- oder Gefahrenfall ist Eingabe |
| 3 Befugnis, Auflage, Gemeindefrist | Eingabe in `darfReinigen`; `selbstreinigungAuflageErfuellt` neu; `dampfkesselFrist` mit Gemeindefrist |
| 3 Jahresabstand, Alarmierung | als Lesarten in den Köpfen |
| 3 Ersatztermin, Veranstaltung | im Docstring als Bedeutung der Eingabe festgehalten |
| 3 Prüfblatt § 1 | Begründung berichtigt |
| 4 (alle) | Köpfe und Docstrings berichtigt |

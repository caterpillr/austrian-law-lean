import AustrianLawLean.Grundlagen.Wertung

/-!
# Klimabonus: Anspruch einer Person in einem Kalenderjahr (§§ 2, 9a KliBG)

Fassung: RIS, geltende Fassung am 23. Dezember 2026, CC BY 4.0. Klimabonusgesetz (KliBG,
Gesetzesnummer 20011819) § 2 (`NOR40269985`), § 9a (`NOR40269989`). Ursprüngliche Fassung BGBl. I
Nr. 11/2022, zuletzt geändert durch BGBl. I Nr. 25/2025 (Budgetbegleitgesetz 2025). § 2 Abs 2 und § 9a in
dieser Fassung gelten seit 30. Juni 2025 (§ 10 Abs 6).

Zitate:
* **§ 2 Abs 1 Satz 1 KliBG:** „Anspruch auf den regionalen Klimabonus haben natürliche Personen, die im
  Kalenderjahr, für das der regionale Klimabonus ausbezahlt wird, an zumindest 183 Tagen im Inland mit
  Hauptwohnsitz gemäß Meldegesetz 1991, BGBl. Nr. 9/1992, gemeldet waren oder für diese Meldung ein
  entsprechender Nachweis gemäß §19a Meldegesetz 1991 vorliegt.“
* **§ 2 Abs 1 Satz 2 KliBG:** „Personen, die sich im Kalenderjahr, für das der regionale Klimabonus
  ausbezahlt wird, an mehr als 183 Tagen in gerichtlich oder behördlich angeordneter Haft oder
  freiheitsentziehender Maßnahme befunden haben, können für dieses Jahr keinen Anspruch erwerben.“
* **§ 2 Abs 2 KliBG:** „Der regionale Klimabonus wird für jede natürliche Person einmal für jedes
  Kalenderjahr ausbezahlt. Die erstmalige Auszahlung des regionalen Klimabonus erfolgt für das
  Kalenderjahr 2022. Der Anspruch auf den regionalen Klimabonus besteht letztmalig für das Kalenderjahr
  2024.“
* **§ 2 Abs 4 KliBG:** „An Personen, die nicht österreichische Staatsbürger sind, wird der Klimabonus nur
  dann ausbezahlt, wenn sie sich nach den Bestimmungen des Asylgesetzes 2005, BGBl. I Nr. 100/2005
  rechtmäßig in Österreich aufhalten oder sie über einen gültigen, befristeten Aufenthaltstitel, oder einen
  unbefristeten Aufenthaltstitel ‚Daueraufenthalt-EU‘ nach dem Niederlassungs- und Aufenthaltsgesetz,
  BGBl. I Nr. 100/2005, oder einen Aufenthaltstitel ‚Artikel 50 EUV‘ verfügen oder gegen sie als
  EWR-Bürger, Schweizer Bürger oder begünstigte Drittstaatsangehörige keine aufenthaltsbeendende Maßnahme
  aufrecht ist.“
* **§ 9a Abs 1 KliBG:** „Ansprüche auf den Klimabonus für die Jahre bis einschließlich 2024 bleiben
  aufrecht und können nachträglich geltend gemacht werden, sofern die Anspruchsvoraussetzungen im jeweiligen
  Anspruchsjahr vorlagen.“
* **§ 9a Abs 3 KliBG:** „Die Geltendmachung eines nicht ausgezahlten Klimabonus ist bis zum 31. Dezember
  2027 möglich. Danach erlischt der Anspruch endgültig.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Lesarten

* **Nachweis nach § 19a Meldegesetz 1991 und die 183 Tage (§ 2 Abs 1 Satz 1):** § 19a MeldeG regelt die
  Hauptwohnsitzbestätigung für Obdachlose. Der Wortlaut lässt offen, ob sie nur die Meldung ersetzt (die
  183 Tage bleiben nötig) oder auch die Tage. Der Ausschussbericht sagt, dass die Bestätigung ‚einer
  Hauptwohnsitzmeldung nach § 19 Meldegesetz gleichgestellt ist‘ (AB 2071 BlgNR XXVII. GP, Zu § 2 Abs. 1); zu den
  Tagen sagt er nichts. Das Modell entscheidet das nicht: Mit Nachweis, aber weniger als 183 gemeldeten Tagen ist
  das Ergebnis `.offen`.
* **Anspruchsjahre 2022 und 2023:** § 9a Abs 1 stellt auf die Voraussetzungen im jeweiligen Anspruchsjahr ab.
  § 2 lautete am 31. Dezember 2022 und am 1. März 2023 (`NOR40245073`) anders: ohne Ausschluss bei Haft, ohne
  den Nachweis nach § 19a und mit einer anderen Regel für Personen ohne österreichische Staatsbürgerschaft.
  Modelliert sind nur die Voraussetzungen für 2024; für 2022 und 2023 ist das Ergebnis `.offen`.
* **§ 2 Abs 4 als Voraussetzung des Anspruchs:** Der Text knüpft die Auszahlung („wird … nur dann
  ausbezahlt“) an den Aufenthalt. Das Modell behandelt ihn wie eine Voraussetzung. Ob eine der im Absatz
  genannten Alternativen erfüllt ist, ist eine Eingabe.
* **Tage** sind Kalendertage im Kalenderjahr. Mehr als 366 Tage (2024 ist ein Schaltjahr) sind unmöglich: Das Ergebnis
  ist dann `.offen`, nie „ja“. Eine Geltendmachung vor dem Anspruchsjahr ist nicht möglich (`none`). „zumindest 183 Tagen“ ist ein Mindestwert (183 reichen,
  182 nicht); „mehr als 183 Tagen“ in Haft schließt erst ab 184 Tagen aus.
* **Frist des § 9a Abs 3:** Der 31. Dezember 2027 ist ein Freitag; eine Verschiebung stellt sich nicht.

## Rechtsprechung

Zu §§ 2 und 9a wurde in den nachgelesenen Treffern keine Entscheidung gefunden. Abgefragt am 23. Dezember 2026: Entscheidungstexte mit
dem Suchwort ‚Klimabonus‘ beim OGH und den ordentlichen Gerichten (5 Treffer, Strafsachen), beim
Verwaltungsgerichtshof (1 Treffer, Sozialhilfe-Eigenmittel Niederösterreich), beim
Bundesverwaltungsgericht (10 Treffer, nach den Normlisten Fremdenrecht und andere Materien) und beim
Verfassungsgerichtshof. Ebenso bei den Landesverwaltungsgerichten (14 Treffer, nach den Normlisten vor allem
Sozialhilfe, Mindestsicherung und Grundversorgung; keiner nennt das KliBG in der Normliste). Von diesen Treffern wurden der
VfGH-Treffer und LVwG Tirol, LVwG-2023/19/1843-14 (siehe unten) gelesen, die übrigen nur nach Gericht und Normliste
eingeordnet.

* VfGH 25. 6. 2024, G55/2024 (ECLI:AT:VFGH:2024:G55.2024): betrifft § 7 KliBG, wonach der Klimabonus bei
  der Sozialhilfe nicht angerechnet werden darf (nicht modelliert), nicht §§ 2 bis 4 und 9a. Der Gerichtshof
  hob Teile des Tiroler Mindestsicherungsgesetzes auf.
* LVwG Tirol 9. 10. 2024, LVwG-2023/19/1843-14 (ECLI:AT:LVWGTI:2024:LVwG.2023.19.1843.14): im Anschluss an dieses
  Erkenntnis bleibt ein ausgezahlter Klimabonus bei der Bemessung der Mindestsicherung außer Betracht (§ 7 KliBG, nicht
  modelliert); zu §§ 2 bis 4 und 9a sagt die Entscheidung nichts.

## Befunde

* **Zwei Zeitschwellen in verschiedene Richtungen (`hauptwohnsitz_grenze`, `klibg_haft_grenze`):** 183 Tage
  Hauptwohnsitz genügen, 182 ohne Nachweis nicht; 183 Tage Haft schließen nicht aus, 184 schon.
* **Der Nachweis allein entscheidet im Modell nicht (`nachweis_offen`).**
* **Der Anspruch endet mit dem Jahr 2024 (`nach_2024_keiner`), die Geltendmachung mit dem 31. Dezember
  2027 (`geltendmachung_bis_2027`):** Für jedes Anspruchsjahr 2022 bis 2024 ist eine Geltendmachung im Jahr
  2027 noch rechtzeitig, eine im Jahr 2028 nicht mehr (`geltendmachung_bis_2027`).

## Nicht modelliert

* § 2 Abs 3 (Auszahlung an die Bezieherin oder den Bezieher der Familienbeihilfe), Abs 5 (Rückzahlung) und
  Abs 6 (Verordnung).
* § 5 (Datenübermittlung), § 6 (eigenes Einkommen; Hinzurechnung für 2024 bei Einkommen von mehr als
  66.612 Euro, Pfändungsverbot), § 7 (Grundsatzbestimmung: keine Anrechnung bei der Sozialhilfe), § 10
  (Inkrafttreten, außer im Kopf genannt).
* Die früheren Zollausschlussgebiete Jungholz und Mittelberg: Nach den Erläuterungen (ErläutRV 1292 BlgNR XXVII. GP,
  Zu § 2) sind sie ausgenommen, der Text des § 2 nennt sie nicht.
* Die Voraussetzung „nicht ausgezahlt“ (§ 9a Abs 3) und das Vorliegen der Voraussetzungen im
  Anspruchsjahr (§ 9a Abs 1) bei der Fristprüfung; der Aufenthaltstitel selbst.
* Die Voraussetzungen für die Anspruchsjahre 2022 und 2023 (frühere Fassungen des § 2).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 2, 9a KliBG (Anspruch, Geltendmachung) | `hauptwohnsitz_grenze`, `klibg_haft_grenze`, `geltendmachung_bis_2027`

namespace AustrianLawLean.KliBG.Anspruch

open AustrianLawLean.Grundlagen.Wertung

/-- Eingaben für einen Anspruch nach § 2 KliBG. Alle Felder sind Tatsachen ohne Voreinstellung. -/
structure Person where
  /-- Kalendertage im Kalenderjahr mit Hauptwohnsitz im Inland, gemeldet (§ 2 Abs 1 Satz 1). -/
  hauptwohnsitzTage : Nat
  /-- Nachweis nach § 19a Meldegesetz 1991 liegt vor (§ 2 Abs 1 Satz 1, zweiter Teil). -/
  nachweisHauptwohnsitz : Bool
  /-- Kalendertage in gerichtlich oder behördlich angeordneter Haft oder freiheitsentziehender Maßnahme
  (§ 2 Abs 1 Satz 2). -/
  haftTage : Nat
  /-- Österreichische Staatsbürgerschaft (§ 2 Abs 4). -/
  oesterreicher : Bool
  /-- Eine der Alternativen des § 2 Abs 4 ist erfüllt (rechtmäßiger Aufenthalt nach dem Asylgesetz, ein
  dort genannter Aufenthaltstitel oder keine aufrechte aufenthaltsbeendende Maßnahme). -/
  aufenthaltNachAbs4 : Bool

/-- § 2 Abs 1 Satz 1: 183 Tage mit Hauptwohnsitz im Inland reichen. Mit Nachweis nach § 19a, aber
weniger Tagen, ist das Ergebnis offen (Lesarten im Kopf); ohne beides nein. -/
def hauptwohnsitz (p : Person) : Wertung :=
  if 366 < p.hauptwohnsitzTage then .offen
  else if 183 ≤ p.hauptwohnsitzTage then .ja
  else if p.nachweisHauptwohnsitz then .offen
  else .nein

/-- § 2 Abs 1 Satz 2: „mehr als 183 Tagen“ in Haft oder freiheitsentziehender Maßnahme schließt den
Anspruch für das Jahr aus. -/
def haftschluss (p : Person) : Bool :=
  decide (183 < p.haftTage)

/-- Unmögliche Tageszahlen: Das Kalenderjahr 2024 hat 366 Tage. -/
def tageUnmoeglich (p : Person) : Bool :=
  decide (366 < p.hauptwohnsitzTage) || decide (366 < p.haftTage)

/-- § 2 Abs 4: Österreichische Staatsbürger oder eine der Alternativen für andere. -/
def aufenthaltErfuellt (p : Person) : Bool :=
  p.oesterreicher || p.aufenthaltNachAbs4

/-- Die Jahre, für die ein Anspruch entsteht: erstmalig 2022, letztmalig 2024 (§ 2 Abs 2). -/
def anspruchsjahr (j : Nat) : Bool :=
  decide (2022 ≤ j) && decide (j ≤ 2024)

/-- Anspruch auf den Klimabonus für das Jahr `j` (§ 2 Abs 1, 2 und 4). Außerhalb von 2022 bis 2024 keiner; für
2022 und 2023 offen (frühere Fassung, siehe Kopf); für 2024 gehen feststehende Ausschlüsse der offenen Frage des
Nachweises vor. Unmögliche Tageszahlen ergeben für 2024 `.offen`. -/
def anspruch (j : Nat) (p : Person) : Wertung :=
  if anspruchsjahr j then
    if j < 2024 then .offen
    else if tageUnmoeglich p then .offen
    else if !haftschluss p && aufenthaltErfuellt p then hauptwohnsitz p else .nein
  else .nein

/-- § 9a Abs 3 und Abs 1: Reine Fristprüfung. Ein Anspruch für ein Anspruchsjahr (2022 bis 2024) wird im
Kalenderjahr `geltendJahr` noch rechtzeitig geltend gemacht („bis zum 31. Dezember 2027“). Ob die
Voraussetzungen vorlagen und noch nicht ausgezahlt wurde, prüft diese Funktion nicht. `none`, wenn `geltendJahr` vor
dem Anspruchsjahr liegt (unmögliche Eingabe). -/
def geltendmachungFristgerecht (anspruchsJahr geltendJahr : Nat) : Option Bool :=
  if geltendJahr < anspruchsJahr then none
  else some (anspruchsjahr anspruchsJahr && decide (geltendJahr ≤ 2027))

/-! ## Beispiele und Grenzen -/

/-- Beispielperson: 183 Tage Hauptwohnsitz, keine Haft, Österreicherin. -/
def muster : Person :=
  { hauptwohnsitzTage := 183, nachweisHauptwohnsitz := false, haftTage := 0,
    oesterreicher := true, aufenthaltNachAbs4 := false }

/-- § 2 Abs 1: 183 Tage Hauptwohnsitz genügen. -/
example : anspruch 2024 muster = .ja := by decide

/-- § 2 Abs 1: Die Grenze von 183 Tagen gilt beidseitig. -/
theorem hauptwohnsitz_grenze :
    hauptwohnsitz { muster with hauptwohnsitzTage := 182 } = .nein ∧
    hauptwohnsitz { muster with hauptwohnsitzTage := 183 } = .ja := by decide

/-- Lesarten (Kopf): Nachweis ohne 183 Tage bleibt offen, außer ein anderer Ausschluss steht fest. -/
theorem nachweis_offen :
    anspruch 2024 { muster with hauptwohnsitzTage := 0, nachweisHauptwohnsitz := true } = .offen ∧
    anspruch 2024 { muster with hauptwohnsitzTage := 0, nachweisHauptwohnsitz := true, haftTage := 184 } = .nein := by
  decide

/-- § 2 Abs 1 Satz 2: 183 Tage Haft schließen nicht aus, 184 Tage schon. -/
theorem klibg_haft_grenze :
    anspruch 2024 { muster with haftTage := 183 } = .ja ∧
    anspruch 2024 { muster with haftTage := 184 } = .nein := by decide

/-- Unmögliche Tageszahlen: 366 Tage sind möglich (2024), 367 ergeben offen. -/
theorem tage_hoechstens_366 :
    anspruch 2024 { muster with hauptwohnsitzTage := 366 } = .ja ∧
    anspruch 2024 { muster with hauptwohnsitzTage := 367 } = .offen ∧
    anspruch 2024 { muster with haftTage := 366 } = .nein ∧
    anspruch 2024 { muster with haftTage := 367 } = .offen ∧
    hauptwohnsitz { muster with hauptwohnsitzTage := 367 } = .offen ∧
    anspruch 2024 { muster with hauptwohnsitzTage := 367, haftTage := 184 } = .offen := by decide

/-- § 2 Abs 4: Ohne Staatsbürgerschaft braucht es eine der Alternativen des Absatzes. -/
theorem nicht_staatsbuerger :
    anspruch 2024 { muster with oesterreicher := false } = .nein ∧
    anspruch 2024 { muster with oesterreicher := false, aufenthaltNachAbs4 := true } = .ja := by decide

/-- § 2 Abs 2: Der letzte Anspruch besteht für 2024; 2021 keiner; 2022 und 2023 nicht modelliert. -/
theorem letztes_jahr_2024 :
    anspruch 2024 muster = .ja ∧ anspruch 2025 muster = .nein ∧
    anspruch 2022 muster = .offen ∧ anspruch 2023 muster = .offen ∧ anspruch 2021 muster = .nein := by decide

/-- § 2 Abs 2: Für kein Jahr nach 2024 entsteht ein Anspruch. -/
theorem nach_2024_keiner (j : Nat) (h : 2024 < j) (p : Person) : anspruch j p = .nein := by
  have hj : anspruchsjahr j = false := by
    simp [anspruchsjahr]; omega
  simp [anspruch, hj]

/-- Anwendung auf 2025. -/
example : anspruch 2025 muster = .nein := nach_2024_keiner 2025 (by omega) muster

/-- Ausgewiesen (folgt unmittelbar aus der Definition), § 9a Abs 3: Für jedes Anspruchsjahr 2022 bis 2024 ist 2027 rechtzeitig und 2028 zu spät. -/
theorem geltendmachung_bis_2027 (j : Nat) (h1 : 2022 ≤ j) (h2 : j ≤ 2024) :
    geltendmachungFristgerecht j 2027 = some true ∧ geltendmachungFristgerecht j 2028 = some false := by
  have a : ¬ 2027 < j := by omega
  have b : ¬ 2028 < j := by omega
  simp [geltendmachungFristgerecht, anspruchsjahr, h1, h2, a, b]

/-- Vor dem Anspruchsjahr kann nichts geltend gemacht werden; im Anspruchsjahr selbst schon. -/
example : geltendmachungFristgerecht 2024 2020 = none ∧ geltendmachungFristgerecht 2024 2023 = none ∧
    geltendmachungFristgerecht 2024 2024 = some true := by decide

/-- Anwendung des Satzes auf das Anspruchsjahr 2023. -/
example : geltendmachungFristgerecht 2023 2027 = some true := (geltendmachung_bis_2027 2023 (by omega) (by omega)).1

end AustrianLawLean.KliBG.Anspruch

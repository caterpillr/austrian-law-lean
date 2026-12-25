import AustrianLawLean.FMedG.Spende
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Medizinisch unterstützte Fortpflanzung: Verwaltungsstrafen (§§ 22 bis 25 FMedG)

Fassung: RIS, geltende Fassung am 25. Dezember 2026 (Fortpflanzungsmedizingesetz, Gesetzesnummer `10003046`). § 22
(`NOR40168508`), § 23 (`NOR40168509`), § 24 (`NOR40168510`), § 25 (`NOR40168511`), alle seit 24. 2. 2015. Frühere
Fassungen: § 22 (`NOR40021424`), § 23 (`NOR40021425`), § 24 (`NOR40021426`), jeweils 1. 1. 2002 bis 23. 2. 2015. Quelle: RIS,
CC BY 4.0.

Zitate:
* **§ 22 Abs 2 FMedG:** „Eine Verwaltungsübertretung nach Abs. 1 ist zu ahnden 1. in den Fällen der Z 1, 3 und 4 mit
  Geldstrafe bis zu 50 000 Euro, bei Uneinbringlichkeit mit Ersatzfreiheitsstrafe bis zu 14 Tagen; 2. im Fall der Z 2 mit
  Geldstrafe bis zu 10 000 Euro, bei Uneinbringlichkeit mit Ersatzfreiheitsstrafe bis zu einer Woche.“
* **§ 23 Abs 2 FMedG:** „Eine Verwaltungsübertretung nach Abs. 1 ist zu ahnden 1. in den Fällen der Z 1 bis 4 mit
  Geldstrafe bis zu 50 000 Euro, bei Uneinbringlichkeit mit Ersatzfreiheitsstrafe bis zu 14 Tagen; 2. im Fall der Z 5 mit
  Geldstrafe bis zu 10 000 Euro, bei Uneinbringlichkeit mit Ersatzfreiheitsstrafe bis zu einer Woche.“
* **§ 24 FMedG** (Auszug): „begeht eine Verwaltungsübertretung und ist mit Geldstrafe bis zu 5 000 Euro, bei
  Uneinbringlichkeit mit Ersatzfreiheitsstrafe bis zu drei Tagen zu bestrafen.“
* **§ 25 Abs 1 und 2 FMedG:** „Eine Verwaltungsübertretung nach den vorstehenden Bestimmungen liegt nur vor, sofern die
  Tat nicht den Tatbestand einer in die Zuständigkeit der Gerichte fallenden strafbaren Handlung bildet. (2) Der Versuch ist
  strafbar.“
* **§ 25 Abs 3 FMedG:** „Ein für die Straftat erhaltenes Entgelt ist für verfallen zu erklären. Ist ein Verfall des
  Entgelts nicht möglich, so ist über den Täter eine Verfallsersatzstrafe in der Höhe des erhaltenen Entgelts zu verhängen.
  Stünde die Verfallsersatzstrafe zur Bedeutung der Tat oder zu dem den Täter treffenden Vorwurf außer Verhältnis, so ist
  von ihrer Verhängung ganz oder teilweise abzusehen.“
* **§ 25 Abs 4 FMedG:** „Für die Untersuchung und Bestrafung von Verwaltungsübertretungen nach den vorstehenden
  Bestimmungen ist der Landeshauptmann zuständig.“

## Geltungsbeginn

§ 26 Abs 5 (`NOR40204958`): Die §§ 22 bis 25 in der Fassung 2015 „sind auf strafbare Handlungen anzuwenden, die nach dem
Inkrafttreten begangen werden“; Inkrafttreten ist der Tag nach der Kundmachung, der 24. 2. 2015. `rahmen` und `ahndung`
nehmen den Tag der Tat: ab 24. 2. 2015 die Fassung 2015, vom 1. 1. 2002 bis 23. 2. 2015 die Euro-Fassung davor, für frühere Taten
(Schilling) `nichtModelliert`. `verfall` kennt keine Beträge in Schilling oder Euro und rechnet § 25 Abs 3, der seit dem
1. Juli 1992 gleich lautet (`NOR12036072` bis 23. 2. 2015, dann `NOR40168511`); für frühere Taten `none`. Dass der 24. 2. 2015 selbst schon zur neuen Fassung zählt, ist **Lesart**. Eine Tat, die
sich über den Stichtag erstreckt, ist kein einzelner Tag; das Modell beurteilt sie nicht.

## Rechtsprechung

* **LVwG Niederösterreich LVwG-S-2717/001-2017** (27. 12. 2017, `ECLI:AT:LVWGNI:2017:LVwG.S.2717.001.2017`): Eine
  Bezirkshauptmannschaft hatte einen Arzt nach § 4 Abs 2 und § 23 Abs 1 Z 1 lit. b mit 5 000 Euro bestraft (Behandlungen
  außerhalb einer zugelassenen Krankenanstalt von 2013 bis 27. 7. 2015). Das Gericht hob das Straferkenntnis auf, weil nach
  § 25 Abs 4 der Landeshauptmann zuständig ist; die Tat selbst hat es nicht beurteilt.
* Abfrage (RIS, 25. 12. 2026): `ris.py judikatur "FMedG §22"`, `§23`, `§26` (Justiz, VwGH, VfGH): kein Treffer;
  `"FMedG §23"` (Verwaltungsgerichte): nur die Entscheidung oben. Zu § 25 Abs 3 wurde nichts gefunden.

## Befunde

* **Drei Tatbestände fehlen vor 2015 ganz, andere waren enger** (`neue_tatbestaende_erst_2015`): Das entgeltliche Überlassen von Keimzellen (§ 22
  Abs 1 Z 4), die Missachtung der Aufbewahrungs- und Zustimmungsregeln (§ 24 Z 4) und die unerlaubte Auskunft (§ 24 Z 6)
  kennt die Fassung vor 2015 als Verwaltungsstraftatbestand nicht. Die übrigen alten Tatbestände nannten vor allem den Samen und
  nicht die §§ 10 und 14 Abs 3 (Wertung `altErfasst`). Das sagt nichts über andere Strafnormen.
* **Die Höchststrafen wurden 2015 angehoben** (`alt_nie_hoeher`): Für jeden Tatbestand, den es vorher gab, ist der alte
  Höchstbetrag kleiner (36 000 auf 50 000, 7 260 auf 10 000, 3 600 auf 5 000 Euro); die Ersatzfreiheitsstrafen sind gleich.
* **Die Verfallsersatzstrafe ist nie höher als das Entgelt** (`ersatzstrafe_nie_ueber_entgelt`).

## Nicht modelliert

* Die Günstigkeit nach § 1 Abs 2 VStG: „Die Strafe richtet sich nach dem zur Zeit der Tat geltenden Recht, es sei denn, dass das
  zur Zeit der Entscheidung geltende Recht in seiner Gesamtauswirkung für den Täter günstiger wäre.“ (NOR40147705). `rahmen`
  wählt allein nach dem Tag der Tat. Ist eine Handlung heute erlaubt oder milder bedroht (etwa Behandlungen mit Spendersamen bei
  zwei Frauen vor 2015), gibt das Modell trotzdem den alten Rahmen.
* Die Verjährung nach § 31 VStG (ein Jahr Verfolgung, drei Jahre Strafbarkeit ab Abschluss der Tat; dazu
  `VStG.Verjaehrung`) und die Strafbemessung nach § 19 VStG. Für Taten vor 2015 ist die Strafbarkeit in aller Regel
  verjährt.
* Ob der Tatbestand erfüllt ist (etwa ob jemand „Arzt“ ist oder „im Rahmen seiner Tätigkeit für eine Krankenanstalt“
  handelt): Der Aufrufer wählt den Tatbestand.
* § 22 Abs 1 Z 3 kennt neben dem Verwenden auch das Überlassen an andere für eine solche Verwendung; das Modell führt beide
  unter einem Konstruktor.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 22 bis 25 FMedG (Verwaltungsstrafen, Versuch, Subsidiarität, Verfall), § 26 Abs 5, LVwG Niederösterreich | `alt_nie_hoeher`, `neue_tatbestaende_erst_2015`, `ersatzstrafe_nie_ueber_entgelt`

namespace AustrianLawLean.FMedG.Strafen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Die Tatbestände der §§ 22 bis 24, benannt nach Paragraph und Ziffer der Fassung 2015. -/
inductive Tatbestand where
  /-- § 22 Abs 1 Z 1: ohne Arzt zu sein, eine medizinisch unterstützte Fortpflanzung durchführen. -/
  | p22OhneArzt
  /-- § 22 Abs 1 Z 2: Samen oder Eizellen entgegen § 11 Satz 2 oder § 14 Abs 1 zur Verfügung stellen. -/
  | p22ZurVerfuegung
  /-- § 22 Abs 1 Z 3: Zellen entgegen §§ 9, 10 oder § 14 Abs 3 verwenden, untersuchen, behandeln oder dafür überlassen. -/
  | p22Verwendung
  /-- § 22 Abs 1 Z 4 erster Fall: Samen oder Eizellen entgegen § 16 Abs 1 entgeltlich überlassen oder entgegennehmen. -/
  | p22Entgelt
  /-- § 22 Abs 1 Z 4 zweiter Fall: entgegen § 16 Abs 2 vermitteln (vor 2015: § 21). -/
  | p22Vermittlung
  /-- § 23 Abs 1 Z 1: Behandlung durch einen Arzt, die nach den §§ 2 bis 3 unzulässig ist oder gegen die §§ 4, 5 Abs 1, 7,
      8 Abs 1 oder 13 Abs 1 verstößt. -/
  | p23Behandlung
  /-- § 23 Abs 1 Z 2: Behandlung mit Samen oder Eizellen Dritter entgegen § 11 Satz 1 und 3. -/
  | p23DritteOrt
  /-- § 23 Abs 1 Z 3: die Untersuchungen nach § 12 unterlassen. -/
  | p23Untersuchung
  /-- § 23 Abs 1 Z 4: Samen oder Eizellen entgegen § 14 Abs 2 verwenden (mehr als drei Paare). -/
  | p23Paare
  /-- § 23 Abs 1 Z 5: Aufzeichnungs- oder Aufbewahrungspflicht nach § 18 nicht erfüllen. -/
  | p23Aufzeichnung
  /-- § 24 Z 1: Untersuchungen nach § 12 oder die Belehrung nach § 14 Abs 1 verabsäumen. -/
  | p24Untersuchung
  /-- § 24 Z 2: Keimzellen annehmen, obwohl bekannt ist, dass sie schon einer anderen Krankenanstalt überlassen wurden. -/
  | p24ZweiteAnstalt
  /-- § 24 Z 3: entgegen § 15 nicht oder unzureichend aufzeichnen. -/
  | p24Aufzeichnung
  /-- § 24 Z 4: Aufbewahrungsvorgaben des § 17 Abs 1 oder Zustimmungserfordernisse des § 17 Abs 2 missachten. -/
  | p24Aufbewahrung17
  /-- § 24 Z 5: Aufbewahrungspflicht nach § 18 Abs 3 oder Berichtspflicht nach § 21 Abs 1 verletzen. -/
  | p24AufbewahrungBericht
  /-- § 24 Z 6: entgegen § 20 Abs 2 Einsicht gewähren oder Auskunft erteilen. -/
  | p24Auskunft
  deriving DecidableEq, Repr

/-- Höchstmaß: Geldstrafe in Euro und Ersatzfreiheitsstrafe in Tagen („eine Woche“ sind sieben Tage). -/
structure Strafe where
  geldEuro : Nat
  ersatzTage : Nat
  deriving DecidableEq, Repr

/-- Der Strafrahmen zu einem Tatbestand an einem Tag. -/
inductive Rahmen where
  | strafe (s : Strafe)
  /-- Die an diesem Tag geltende Fassung kennt den Tatbestand in den §§ 22 bis 24 nicht. -/
  | keinTatbestand
  /-- Vor dem 1. 1. 2002 (Schilling-Fassung). -/
  | nichtModelliert
  /-- Offen, ob der alte Wortlaut das Verhalten erfasst. -/
  | offen
  deriving DecidableEq, Repr

/-- § 26 Abs 5: die Fassung 2015 ab dem 24. 2. 2015. -/
def inkrafttreten2015 : Datum := ⟨2015, 2, 24⟩

/-- §§ 22 bis 24 in der Fassung seit 2015. -/
def rahmenNeu : Tatbestand → Strafe
  | .p22OhneArzt | .p22Verwendung | .p22Entgelt | .p22Vermittlung => ⟨50000, 14⟩
  | .p22ZurVerfuegung => ⟨10000, 7⟩
  | .p23Behandlung | .p23DritteOrt | .p23Untersuchung | .p23Paare => ⟨50000, 14⟩
  | .p23Aufzeichnung => ⟨10000, 7⟩
  | .p24Untersuchung | .p24ZweiteAnstalt | .p24Aufzeichnung | .p24Aufbewahrung17 | .p24AufbewahrungBericht |
    .p24Auskunft => ⟨5000, 3⟩

/-- §§ 22 bis 24 in der Euro-Fassung 2002 bis 23. 2. 2015; `none`: kein Tatbestand. -/
def rahmenAlt : Tatbestand → Option Strafe
  | .p22OhneArzt | .p22Verwendung | .p22Vermittlung => some ⟨36000, 14⟩
  | .p22ZurVerfuegung => some ⟨7260, 7⟩
  | .p22Entgelt => none
  | .p23Behandlung | .p23DritteOrt | .p23Untersuchung | .p23Paare => some ⟨36000, 14⟩
  | .p23Aufzeichnung => some ⟨7260, 7⟩
  | .p24Untersuchung | .p24ZweiteAnstalt | .p24Aufzeichnung | .p24AufbewahrungBericht => some ⟨3600, 3⟩
  | .p24Aufbewahrung17 | .p24Auskunft => none

/-- §§ 22 bis 24 mit § 26 Abs 5: der Strafrahmen nach dem Tag der Tat. Die alten Tatbestände sind enger (etwa nur Samen,
    in § 22 Abs 1 Z 3 nur § 9 ohne Überlassen, keine Präimplantationsdiagnostik): Ob der damalige Wortlaut das Verhalten
    erfasst, gibt `altErfasst` an; die Wertung wird nur für Taten vor dem 24. 2. 2015 gelesen. Die Günstigkeit nach § 1 Abs 2
    VStG prüft die Funktion nicht: Sie nennt das Recht zur Tatzeit. -/
def rahmen (t : Tatbestand) (tat : Datum) (altErfasst : Wertung) : Rahmen :=
  if Datum.le inkrafttreten2015 tat then .strafe (rahmenNeu t)
  else if Datum.le ⟨2002, 1, 1⟩ tat then
    match rahmenAlt t with
    | some s =>
      match altErfasst with
      | .ja => .strafe s
      | .nein => .keinTatbestand
      | .offen => .offen
    | none => .keinTatbestand
  else .nichtModelliert

/-- **Satz (Abgleich mit `Spende.strafrahmen22`):** Für die Ziffern 1 bis 4 des § 22 stimmen beide Module überein. -/
theorem p22_wie_spende :
    FMedG.Spende.strafrahmen22 1 = some ((rahmenNeu .p22OhneArzt).geldEuro, (rahmenNeu .p22OhneArzt).ersatzTage) ∧
    FMedG.Spende.strafrahmen22 2 = some ((rahmenNeu .p22ZurVerfuegung).geldEuro, (rahmenNeu .p22ZurVerfuegung).ersatzTage) ∧
    FMedG.Spende.strafrahmen22 3 = some ((rahmenNeu .p22Verwendung).geldEuro, (rahmenNeu .p22Verwendung).ersatzTage) ∧
    FMedG.Spende.strafrahmen22 4 = some ((rahmenNeu .p22Entgelt).geldEuro, (rahmenNeu .p22Entgelt).ersatzTage) := by
  decide

/-- **Satz (alle Tatbestände):** Kein alter Höchstbetrag ist so hoch wie der neue, und die Ersatzfreiheitsstrafe ist
    gleich geblieben. -/
theorem alt_nie_hoeher (t : Tatbestand) (s : Strafe) (h : rahmenAlt t = some s) :
    s.geldEuro < (rahmenNeu t).geldEuro ∧ s.ersatzTage = (rahmenNeu t).ersatzTage := by
  cases t <;> simp [rahmenAlt] at h <;> subst h <;> decide

/-- **Satz (genau diese drei):** Ohne alten Rahmen sind nur das Entgelt, § 24 Z 4 und § 24 Z 6. -/
theorem neue_tatbestaende_erst_2015 (t : Tatbestand) :
    rahmenAlt t = none ↔ t = .p22Entgelt ∨ t = .p24Aufbewahrung17 ∨ t = .p24Auskunft := by
  cases t <;> simp [rahmenAlt]

/-- **Satz (Stichtag, beidseitig):** Entgeltliche Überlassung am 23. 2. 2015 kein Tatbestand, am 24. 2. 2015 bis 50 000 Euro;
    für eine Behandlung 36 000 gegen 50 000 Euro; vor 2002 nicht modelliert. -/
theorem stichtag_2015 :
    rahmen .p22Entgelt ⟨2015, 2, 23⟩ .ja = .keinTatbestand ∧
    rahmen .p22Entgelt ⟨2015, 2, 24⟩ .ja = .strafe ⟨50000, 14⟩ ∧
    rahmen .p23Behandlung ⟨2015, 2, 23⟩ .ja = .strafe ⟨36000, 14⟩ ∧
    rahmen .p23Behandlung ⟨2015, 2, 24⟩ .ja = .strafe ⟨50000, 14⟩ ∧
    rahmen .p24AufbewahrungBericht ⟨2002, 1, 1⟩ .ja = .strafe ⟨3600, 3⟩ ∧
    rahmen .p24AufbewahrungBericht ⟨2001, 12, 31⟩ .ja = .nichtModelliert ∧
    rahmen .p22Verwendung ⟨2014, 6, 2⟩ .nein = .keinTatbestand ∧
    rahmen .p22Verwendung ⟨2015, 2, 24⟩ .nein = .strafe ⟨50000, 14⟩ ∧
    rahmen .p22Verwendung ⟨2014, 6, 2⟩ .offen = .offen := by
  decide

/-! ## Subsidiarität und Versuch (§ 25 Abs 1 und 2) -/

/-- Ergebnis für eine Tat oder ihren Versuch. -/
inductive Ahndung where
  | verwaltungsstrafe (s : Strafe)
  /-- § 25 Abs 1: Die Tat fällt in die Zuständigkeit der Gerichte. -/
  | gerichtlich
  | keinTatbestand
  | nichtModelliert
  /-- Offen, ob ein gerichtlich strafbarer Tatbestand vorliegt oder der alte Wortlaut das Verhalten erfasst. -/
  | offen
  deriving DecidableEq, Repr

/-- § 25 Abs 1 und 2: die Ahndung. Sie gilt für die Vollendung wie für den Versuch, weil „Der Versuch ist strafbar.“ (Abs 2).
    Ein fehlender Tatbestand steht fest, auch wenn die gerichtliche Strafbarkeit offen ist. -/
def ahndung (t : Tatbestand) (tat : Datum) (altErfasst : Wertung) (gerichtlichStrafbar : Wertung) : Ahndung :=
  match rahmen t tat altErfasst with
  | .keinTatbestand => .keinTatbestand
  | .nichtModelliert => .nichtModelliert
  | .offen => .offen
  | .strafe s =>
    match gerichtlichStrafbar with
    | .ja => .gerichtlich
    | .nein => .verwaltungsstrafe s
    | .offen => .offen

/-- **Satz (§ 25 Abs 1):** Ist die Tat gerichtlich strafbar, gibt es nie eine Verwaltungsstrafe. -/
theorem gerichtlich_nie_verwaltungsstrafe (t : Tatbestand) (tat : Datum) (e : Wertung) (s : Strafe) :
    ahndung t tat e .ja ≠ .verwaltungsstrafe s := by
  unfold ahndung; cases rahmen t tat e <;> simp

/-- Nicht-Leerheit: alle Ausgänge. -/
theorem ahndung_beispiele :
    ahndung .p23Behandlung ⟨2026, 5, 4⟩ .ja .nein = .verwaltungsstrafe ⟨50000, 14⟩ ∧
    ahndung .p23Behandlung ⟨2026, 5, 4⟩ .ja .ja = .gerichtlich ∧
    ahndung .p23Behandlung ⟨2026, 5, 4⟩ .ja .offen = .offen ∧
    ahndung .p24Auskunft ⟨2014, 5, 4⟩ .ja .offen = .keinTatbestand ∧
    ahndung .p22OhneArzt ⟨1999, 5, 4⟩ .ja .nein = .nichtModelliert := by
  decide

/-! ## Verfall (§ 25 Abs 3) -/

/-- Ergebnis zum Entgelt, Beträge in Cent. -/
inductive Verfall where
  /-- Für die Straftat wurde nichts erhalten. -/
  | keinEntgelt
  | fuerVerfallenErklaeren (cent : Nat)
  | ersatzstrafe (cent : Nat)
  /-- Die Ersatzstrafe wäre außer Verhältnis: ganz oder teilweise absehen, höchstens `cent`. -/
  | absehenGanzOderTeilweise (cent : Nat)
  | offen
  deriving DecidableEq, Repr

/-- Inkrafttreten des FMedG (BGBl Nr 275/1992) und damit des § 25 Abs 3. -/
def verfallSeit : Datum := ⟨1992, 7, 1⟩

/-- § 25 Abs 3: zuerst der Verfall, ist er unmöglich, die Ersatzstrafe in Höhe des Entgelts, außer sie stünde außer
    Verhältnis. `tat` ist der Tag der Tat; `none` vor dem 1. Juli 1992. -/
def verfall (tat : Datum) (entgeltCent : Nat) (moeglich ausserVerhaeltnis : Wertung) : Option Verfall :=
  if Datum.lt tat verfallSeit then none
  else some <|
    if entgeltCent = 0 then .keinEntgelt
    else
      match moeglich with
      | .ja => .fuerVerfallenErklaeren entgeltCent
      | .offen => .offen
      | .nein =>
        match ausserVerhaeltnis with
        | .ja => .absehenGanzOderTeilweise entgeltCent
        | .nein => .ersatzstrafe entgeltCent
        | .offen => .offen

/-- **Satz:** Eine Ersatzstrafe ist genau das Entgelt, nie mehr. -/
theorem ersatzstrafe_nie_ueber_entgelt (d : Datum) (e c : Nat) (m a : Wertung)
    (h : verfall d e m a = some (.ersatzstrafe c)) : c = e := by
  unfold verfall at h
  split at h
  · simp at h
  · split at h
    · simp at h
    · cases m <;> cases a <;> simp at h <;> exact h.symm

/-- **Satz (§ 25 Abs 3 Satz 2):** Ist der Verfall möglich, gibt es weder Ersatzstrafe noch Absehen, wie immer das
    Verhältnis beurteilt wird. -/
theorem verfall_vor_ersatz (d : Datum) (e : Nat) (a : Wertung) (hd : Datum.lt d verfallSeit = false) (h : e ≠ 0) :
    verfall d e .ja a = some (.fuerVerfallenErklaeren e) := by
  simp [verfall, hd, h]

/-- Nicht-Leerheit: alle Ausgänge (500 Euro Entgelt). -/
theorem fmedg_verfall_beispiele :
    verfall ⟨2026, 5, 4⟩ 0 .offen .offen = some .keinEntgelt ∧
    verfall ⟨2026, 5, 4⟩ 50000 .ja .offen = some (.fuerVerfallenErklaeren 50000) ∧
    verfall ⟨2026, 5, 4⟩ 50000 .nein .nein = some (.ersatzstrafe 50000) ∧
    verfall ⟨2026, 5, 4⟩ 50000 .nein .ja = some (.absehenGanzOderTeilweise 50000) ∧
    verfall ⟨2026, 5, 4⟩ 50000 .offen .nein = some .offen ∧ verfall ⟨2026, 5, 4⟩ 50000 .nein .offen = some .offen := by
  decide

/-- Grenze beidseitig: am 30. Juni 1992 keine Aussage, am 1. Juli 1992 Verfall. -/
theorem verfall_stichtag_1992 :
    verfall ⟨1992, 6, 30⟩ 50000 .ja .nein = none ∧
    verfall ⟨1992, 7, 1⟩ 50000 .ja .nein = some (.fuerVerfallenErklaeren 50000) := by
  decide

end AustrianLawLean.FMedG.Strafen

import AustrianLawLean.BPraesWG.Ergebnis
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Bundespräsidentenwahl: Gültigkeit der Stimmzettel und Stimmenzählung (§§ 11 bis 14 BPräsWG)

Fassung: RIS, § 10 (`NOR40250961`), § 11 (`NOR40250963`), § 12 (`NOR40250964`), § 13 (`NOR40256588`) und § 14 (`NOR40250966`) des
Bundespräsidentenwahlgesetzes 1971 (Gesetzesnummer 10000494), abgerufen am 25. Dezember 2026. Quelle aller
Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Keine Rechtsauskunft. Siehe README.

§ 11 Abs 4: Stellt die Bundeswahlbehörde fest, „daß sich nur ein Wahlwerber um das Amt des Bundespräsidenten
bewirbt“, so hat der Stimmzettel die Frage mit „ja“ und „nein“ zu enthalten.

§ 12 Abs 2 Satz 1: „Der Stimmzettel nach § 11 Abs. 2 ist gültig ausgefüllt, wenn aus ihm eindeutig zu erkennen
ist, welchen Wahlwerber der Wähler wählen wollte.“

§ 12 Abs 3 letzter Satz: „Der Stimmzettel nach § 11 Abs. 3 ist ebenso gültig, wenn der Wähler die gemäß § 9 Abs. 1
veröffentlichte fortlaufende Nummerierung, die einem Wahlwerber vorangestellt ist, angeführt hat.“

§ 12 Abs 5: „Enthält ein Wahlkuvert mehrere amtliche Stimmzettel nach § 11 Abs. 2, im Fall einer Stimmabgabe
mittels Wahlkarte für den zweiten Wahlgang nach § 11 Abs. 3, so zählen sie für einen gültigen Stimmzettel, wenn
alle auf denselben Wahlwerber lauten, im übrigen aber den sonstigen Erfordernissen für einen gültigen Stimmzettel
entsprechen.“

§ 13 Abs 1: „Der Stimmzettel ist ungültig, wenn 1. zur Abgabe der Stimme ein anderer als der amtliche Stimmzettel
oder der Stimmzettel von einem anderen Wahlgang verwendet wurde oder 2. der Stimmzettel durch Abreißen eines
Teiles derart beeinträchtigt wurde, daß aus ihm nicht eindeutig hervorgeht, welchen Wahlwerber der Wähler wählen
wollte (Stimmzettel nach § 11 Abs. 2), welchen Wahlwerber er eintragen wollte (Stimmzettel nach § 11 Abs. 3) oder
ob er die Frage gemäß § 11 Abs. 4 mit „ja“ oder „nein“ beantwortet hatte oder 3. überhaupt kein Wahlwerber
angezeichnet (Stimmzettel nach § 11 Abs. 2) oder eingetragen (Stimmzettel nach § 11 Abs. 3) oder überhaupt keine
Kennzeichnung vorgenommen wurde (Stimmzettel nach § 11 Abs. 4) oder 4. zwei oder mehrere Wahlwerber angezeichnet
(Stimmzettel nach § 11 Abs. 2) oder eingetragen (Stimmzettel nach § 11 Abs. 3) wurden oder die Frage gemäß § 11
Abs. 4 sowohl mit „ja“ als auch mit „nein“ beantwortet wurde oder 5. ein Wahlwerber eingetragen wurde, dessen
Name nicht gemäß § 19 Abs. 1 von der Bundeswahlbehörde kundgemacht worden ist (Stimmzettel nach § 11 Abs. 3),
6. eine Nummer eingetragen ist, die keinem der gemäß § 19 Abs. 1 kundgemachten Wahlwerber gemäß § 9 Abs. 1
vorangestellt ist (Stimmzettel nach § 11 Abs. 3), oder 7. aus dem vom Wähler angebrachten Zeichen oder der
sonstigen Kennzeichnung (Stimmzettel nach § 11 Abs. 2) oder der Eintragung (Stimmzettel nach § 11 Abs. 3) nicht
eindeutig hervorgeht, welchen Wahlwerber er wählen wollte, oder ob er die Frage gemäß § 11 Abs. 4 mit „ja“ oder
„nein“ beantworten wollte.“

§ 13 Abs 2: „Enthält ein Wahlkuvert mehrere Stimmzettel, so zählen sie, wenn sich ihre Ungültigkeit nicht schon
aus anderen Gründen ergibt, als ein ungültiger Stimmzettel, wenn sie auf verschiedene Wahlwerber lauten. Leere
oder abgesehen vom Aufdruck gemäß § 10b Abs. 1 beschriftete Wahlkuverts zählen als ungültige Stimmzettel.“

§ 13 Abs 3 Satz 1: Worte, Bemerkungen oder Zeichen, die außer zur Kennzeichnung angebracht wurden,
„beeinträchtigen die Gültigkeit eines amtlichen Stimmzettels nicht, wenn sich hierdurch nicht einer der
angeführten Ungültigkeitsgründe ergibt“.

§ 20 Abs 2 (`NOR40116322`): Für den zweiten Wahlgang gelten die §§ 2 bis 6 und 10 bis 17 sinngemäß; „doch sind
auch Stimmen, die für einen nicht in die engere Wahl gezogenen Wahlwerber abgegeben wurden, ungültig.“

§ 10 Abs 5 (`NOR40250961`): „Die Stimmabgabe im Weg der Briefwahl ist nichtig, wenn“ unter anderem „12. das
Wahlkuvert abgesehen vom Aufdruck gemäß § 10b Abs. 1, beschriftet ist“.

§ 14 Abs 1: Bei Stimmzetteln nach § 11 Abs 2 oder 3 sind „die Summe der abgegebenen gültigen und ungültigen
Stimmen“, die Summe der ungültigen, die Summe der gültigen und die Wahlwerbersummen festzustellen.

## Geltungsbeginn

§ 28 Abs 16 und 17 BPräsWG (`NOR40256589`): § 12 Abs 3 und § 13 Abs 1 in der Fassung BGBl. I Nr. 7/2023 und
§ 13 Abs 2 in der Fassung BGBl. I Nr. 130/2023 treten mit 1. Jänner 2024 in Kraft. Für einen Wahltag davor geben
`beurteileStimmzettel` und `beurteileKuvert` `none`: Die frühere Fassung (`NOR12017068`, RIS-Stand 1. Juni 2023)
kannte die Ungültigkeit wegen einer falschen Nummer (heute Z 6) nicht, und von den Wahlkuverts zählten nur die
leeren als ungültig.

## Rechtsprechung

Abgefragt (25. 12. 2026) mit `ris.py judikatur "BundespräsidentenwahlG 1971 §12" --gericht Vfgh`, ebenso §13 und
§14: je 0 Rechtssätze. Zur Nationalratswahl erging VfGH 28. 6. 1996, WI-2/96, ECLI:AT:VFGH:1996:WI2.1996 (§§ 78,
81 NRWO): Ein Zeichen, das offen lässt, für welche Partei sich der Wähler entschieden hat, und mehrere Parteien
erfasst, macht den Stimmzettel ungültig; ein Kreuz im Kreis mit einem schwer leserlichen Schriftzug in der Rubrik
darunter ist eine gültige Stimme für diese Partei. Die Übertragung auf § 13 BPräsWG ist eine **Analogie**.

## Befunde

* Ein Stimmzettel, der zwei verschiedene Wahlwerber anzeichnet, ist auch dann ungültig, wenn die Deutlichkeit
  des Zeichens offen ist (`zwei_werber_ungueltig`).
* Solange ein Urteil offen ist, nennt das Modell keine Summe und damit keinen Gewählten, auch wenn die sicheren
  Stimmen allein schon reichen würden (`bpraeswg_offene_stimme_keine_summe`).

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* § 13 Abs 2 Satz 2 nennt beschriftete Wahlkuverts ohne Einschränkung. Nach dem Wortlaut zählt ein solches Kuvert
  auch dann als ungültiger Stimmzettel, wenn ein gültig ausgefüllter Stimmzettel darin liegt; so rechnet das
  Modell außerhalb der Briefwahl. Für die Briefwahl ordnet § 10 Abs 5 Z 12 Nichtigkeit an. Materialien nicht
  gelesen.
* Mehrere Stimmzettel in einem Kuvert regeln § 12 Abs 5 und § 13 Abs 2 nur für zwei Lagen: alle gültig auf
  denselben Wahlwerber, oder auf verschiedene Wahlwerber. Ein gültiger neben einem ungültigen Stimmzettel und
  mehrere Stimmzettel zur Ja-Nein-Frage sind nicht geregelt; das Modell gibt `.offen`.

## Nicht modelliert

* § 11 Abs 1, 2, 3 (Inhalt und Aussehen der Stimmzettel), Abs 5 und 6 (Format, Übermittlung, Reserven), Abs 7 und 8
  (Verwaltungsstrafe); § 12 Abs 1 nur als Teil von § 13 Abs 1 Z 1.
* Ob aus Zeichen, Eintragung oder Durchstreichen der Wille eindeutig erkennbar ist (§ 12 Abs 2 bis 4, § 13 Abs 1
  Z 7): eine Wertung (`Zettel.eindeutig`); ebenso der Abriss nach Z 2 (`Zettel.abrissUneindeutig`).
* Wie viele ungültige Stimmen mehrere ungültige Stimmzettel eines Kuverts bilden: Das Modell zählt ein Kuvert als
  eine Stimme.
* § 13 Abs 3 Satz 2 (Beilagen im Wahlkuvert schaden nicht).
* Die übrigen Nichtigkeitsgründe der Briefwahl (§ 10 Abs 5 Z 1 bis 4 und 7 bis 11: Erklärung, Wahlkarte, kein,
  falsches oder mehrere Kuverts); die zeitlichen (Z 5 und 6) stehen in `BPraesWG/Briefwahl.lean`. Ein
  `Kuvert` setzt voraus, dass keiner von ihnen vorliegt.
* § 14 Abs 3 (örtliche und überörtliche Feststellung nach der NRWO), § 14a (Bezirkswahlbehörde).
-/

-- Modultabelle: §§ 10 Abs 5 Z 12, 11 bis 14 und 20 BPräsWG (gültige und ungültige Stimmzettel, Kuvert, Stimmenzählung) | `zwei_werber_ungueltig`, `bpraeswg_gueltig_gdw`, `ausgeschieden_ungueltig`, `abgegeben_eq`

namespace AustrianLawLean.BPraesWG.Stimmzettel

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.WertungSchnittstelle

/-- Inkrafttreten der Fassungen BGBl. I Nr. 7/2023 und 130/2023 (§ 28 Abs 16 und 17): 1. Jänner 2024. -/
def inkrafttreten : Nat := AVG.Fristen.tagNr 2024 1 1

/-- Welcher amtliche Stimmzettel: mit Namen (§ 11 Abs 2), zum Eintragen (§ 11 Abs 3, Wahlkarte für den zweiten
    Wahlgang) oder mit der Frage „ja“ oder „nein“ (§ 11 Abs 4). -/
inductive Art where
  | namen
  | eintrag
  | frage
  deriving DecidableEq, Repr

/-- § 11 Abs 2 und 4: Stimmzettel im ersten Wahlgang nach der Zahl der Wahlwerber; ohne Wahlwerber `none`. -/
def artErsterWahlgang (werber : Nat) : Option Art :=
  if werber = 0 then none else if werber = 1 then some .frage else some .namen

example : artErsterWahlgang 0 = none ∧ artErsterWahlgang 1 = some .frage ∧ artErsterWahlgang 2 = some .namen := by
  decide

/-- Ein abgegebener Stimmzettel. `werber` sind die Wahlwerber (Stelle auf der Liste, ab 0), die er anzeichnet,
    namentlich einträgt oder mit ihrer Nummer nennt, auch durch Durchstreichen aller übrigen (§ 12 Abs 2 und 3). -/
structure Zettel where
  amtlich : Bool
  richtigerWahlgang : Bool
  /-- § 13 Abs 1 Z 2: durch Abreißen so beeinträchtigt, dass die Wahl nicht eindeutig hervorgeht. -/
  abrissUneindeutig : Wertung
  werber : List Nat
  ja : Bool
  nein : Bool
  /-- § 13 Abs 1 Z 5: ein nicht kundgemachter Name ist eingetragen. -/
  unbekannterName : Bool
  /-- § 13 Abs 1 Z 6: eine Nummer ohne Wahlwerber ist eingetragen. -/
  unbekannteNummer : Bool
  /-- § 12 Abs 2 bis 4, § 13 Abs 1 Z 7: Zeichen oder Eintragung zeigen den Willen eindeutig. -/
  eindeutig : Wertung
  /-- § 13 Abs 3: sonstige Worte, Bemerkungen oder Zeichen. -/
  bemerkungen : Bool
  deriving DecidableEq, Repr

/-- Die Ungültigkeitsgründe des § 13 Abs 1 Z 1 bis 7. -/
inductive Grund where
  | z1 | z2 | z3 | z4 | z5 | z6 | z7
  deriving DecidableEq, Repr

/-- § 13 Abs 1 Z 3: nichts angezeichnet, eingetragen oder beantwortet. -/
def leer : Art → Zettel → Bool
  | .namen, z => z.werber.isEmpty
  | .eintrag, z => z.werber.isEmpty && !z.unbekannterName && !z.unbekannteNummer
  | .frage, z => !z.ja && !z.nein

/-- § 13 Abs 1 Z 4: zwei oder mehrere Wahlwerber, oder „ja“ und „nein“. Derselbe Wahlwerber zweimal (etwa Name
    und Nummer) ist einer. -/
def doppelt : Art → Zettel → Bool
  | .namen, z => z.werber.any (fun w => z.werber.any (fun v => w != v))
  | .eintrag, z => z.werber.any (fun w => z.werber.any (fun v => w != v))
  | .frage, z => z.ja && z.nein

/-- Die feststehenden Ungültigkeitsgründe eines Stimmzettels (§ 13 Abs 1). Z 5 und Z 6 gelten nur für den
    Stimmzettel zum Eintragen. -/
def gruende (a : Art) (z : Zettel) : List Grund :=
  (if !z.amtlich || !z.richtigerWahlgang then [.z1] else []) ++
  (if z.abrissUneindeutig = .ja then [.z2] else []) ++
  (if leer a z then [.z3] else []) ++
  (if doppelt a z then [.z4] else []) ++
  (if a = .eintrag ∧ z.unbekannterName = true then [.z5] else []) ++
  (if a = .eintrag ∧ z.unbekannteNummer = true then [.z6] else []) ++
  (if z.eindeutig = .nein then [.z7] else [])

/-- Für wen eine gültige Stimme lautet. -/
inductive Stimme where
  | werber (i : Nat)
  | ja
  | nein
  deriving DecidableEq, Repr

/-- Ergebnis der Prüfung eines Stimmzettels oder Kuverts. -/
inductive Urteil where
  | gueltig (s : Stimme)
  | ungueltig
  /-- Nichtige Stimmabgabe im Weg der Briefwahl (§ 10 Abs 5): zählt in keiner Summe. -/
  | nichtig
  | offen
  deriving DecidableEq, Repr

instance : Verfeinerbar Urteil := Verfeinerbar.flach .offen

/-- Die Stimme, die ein Stimmzettel ohne Ungültigkeitsgrund trägt. -/
def stimme : Art → Zettel → Option Stimme
  | .frage, z => if z.ja then some .ja else if z.nein then some .nein else none
  | _, z => z.werber.head?.map .werber

/-- §§ 12, 13: Feststehende Gründe gehen vor offenen Wertungen. -/
def urteil (a : Art) (z : Zettel) : Urteil :=
  if gruende a z ≠ [] then .ungueltig
  else if z.abrissUneindeutig = .offen ∨ z.eindeutig = .offen then .offen
  else match stimme a z with
    | some s => .gueltig s
    | none => .ungueltig

/-- Ein Stimmzettel an einem Wahltag; `none` vor dem 1. Jänner 2024. -/
def beurteileStimmzettel (wahltag : Nat) (a : Art) (z : Zettel) : Option Urteil :=
  if wahltag < inkrafttreten then none else some (urteil a z)

/-- **Satz (§ 13 Abs 1):** Ein feststehender Ungültigkeitsgrund macht den Stimmzettel ungültig, auch wenn eine
    Wertung offen ist. -/
theorem ungueltig_of_grund (a : Art) (z : Zettel) (h : gruende a z ≠ []) : urteil a z = .ungueltig := by
  simp [urteil, h]

/-- **Satz (§§ 12, 13):** Gültig für `s` ist ein Stimmzettel genau dann, wenn kein Grund vorliegt, kein Abriss die
    Wahl verdunkelt, der Wille eindeutig ist und er `s` trägt. -/
theorem bpraeswg_gueltig_gdw (a : Art) (z : Zettel) (s : Stimme) :
    urteil a z = .gueltig s ↔
      gruende a z = [] ∧ z.abrissUneindeutig = .nein ∧ z.eindeutig = .ja ∧ stimme a z = some s := by
  unfold urteil
  by_cases hg : gruende a z = []
  · have h2 : z.abrissUneindeutig ≠ .ja := by
      intro h; simp [gruende, h] at hg
    have h7 : z.eindeutig ≠ .nein := by
      intro h; simp [gruende, h] at hg
    rcases ha : z.abrissUneindeutig <;> rcases he : z.eindeutig <;> simp_all <;>
      cases hs : stimme a z <;> simp
  · simp [hg]

/-- **Satz (§ 13 Abs 1 Z 4):** Zwei verschiedene Wahlwerber machen den Stimmzettel ungültig. -/
theorem zwei_werber_ungueltig (a : Art) (ha : a ≠ .frage) (z : Zettel) (i j : Nat) (hi : i ∈ z.werber)
    (hj : j ∈ z.werber) (hij : i ≠ j) : urteil a z = .ungueltig := by
  apply ungueltig_of_grund
  have h : doppelt a z = true := by
    cases a
    · simp only [doppelt, List.any_eq_true]
      exact ⟨i, hi, j, hj, by simpa using hij⟩
    · simp only [doppelt, List.any_eq_true]
      exact ⟨i, hi, j, hj, by simpa using hij⟩
    · exact absurd rfl ha
  simp [gruende, h]

/-- **Satz (§ 13 Abs 3 Satz 1):** Sonstige Bemerkungen ändern für sich nichts; ergibt sich aus ihnen ein Grund,
    steht er in den anderen Feldern. Folgt unmittelbar aus der Definition. -/
theorem bemerkungen_unerheblich (a : Art) (z : Zettel) :
    urteil a { z with bemerkungen := true } = urteil a { z with bemerkungen := false } := by
  cases a <;> rfl

/-- **Satz:** Wird eine offene Wertung entschieden, bleibt ein entschiedenes Urteil. -/
theorem urteil_monoton (a : Art) (z : Zettel) :
    Monoton (fun p : Wertung × Wertung => urteil a { z with abrissUneindeutig := p.1, eindeutig := p.2 }) := by
  intro p q h
  obtain ⟨p1, p2⟩ := p
  obtain ⟨q1, q2⟩ := q
  have h1 : p1 = .offen ∨ p1 = q1 := h.1
  have h2 : p2 = .offen ∨ p2 = q2 := h.2
  change (urteil a _ = .offen) ∨ urteil a _ = urteil a _
  by_cases ho : urteil a { z with abrissUneindeutig := p1, eindeutig := p2 } = .offen
  · exact Or.inl ho
  refine Or.inr ?_
  by_cases hp : p1 ≠ .offen ∧ p2 ≠ .offen
  · have e1 : p1 = q1 := h1.resolve_left hp.1
    have e2 : p2 = q2 := h2.resolve_left hp.2
    rw [e1, e2]
  -- Eine Wertung ist offen, das Urteil nicht: Es liegt ein Grund vor, und der bleibt.
  have hg : gruende a { z with abrissUneindeutig := p1, eindeutig := p2 } ≠ [] := by
    intro hg
    apply ho
    unfold urteil
    simp only [hg, ne_eq, not_true_eq_false, ite_false]
    have : p1 = .offen ∨ p2 = .offen := by
      rcases Decidable.em (p1 = .offen) with h | h
      · exact Or.inl h
      rcases Decidable.em (p2 = .offen) with h' | h'
      · exact Or.inr h'
      exact absurd ⟨h, h'⟩ hp
    simp [this]
  have hq : gruende a { z with abrissUneindeutig := q1, eindeutig := q2 } ≠ [] := by
    intro hq
    apply hg
    simp only [gruende, List.append_eq_nil_iff, ite_eq_right_iff, reduceCtorEq, imp_false] at hq ⊢
    obtain ⟨⟨⟨⟨⟨⟨g1, g2⟩, g3⟩, g4⟩, g5⟩, g6⟩, g7⟩ := hq
    refine ⟨⟨⟨⟨⟨⟨g1, ?_⟩, ?_⟩, ?_⟩, g5⟩, g6⟩, ?_⟩
    · intro hj
      rcases h1 with h1 | h1
      · rw [h1] at hj; cases hj
      · exact g2 (h1 ▸ hj)
    · cases a <;> exact g3
    · cases a <;> exact g4
    · intro hj
      rcases h2 with h2 | h2
      · rw [h2] at hj; cases hj
      · exact g7 (h2 ▸ hj)
  rw [ungueltig_of_grund _ _ hg, ungueltig_of_grund _ _ hq]

/-- Ein amtlicher Stimmzettel für den ersten Wahlwerber, eindeutig angekreuzt. -/
def musterZettel : Zettel :=
  { amtlich := true, richtigerWahlgang := true, abrissUneindeutig := .nein, werber := [0], ja := false,
    nein := false, unbekannterName := false, unbekannteNummer := false, eindeutig := .ja, bemerkungen := false }

example : urteil .namen musterZettel = .gueltig (.werber 0) ∧
    urteil .namen { musterZettel with werber := [] } = .ungueltig ∧
    urteil .namen { musterZettel with werber := [0, 1] } = .ungueltig ∧
    urteil .namen { musterZettel with werber := [0, 0] } = .gueltig (.werber 0) ∧
    urteil .namen { musterZettel with eindeutig := .offen } = .offen ∧
    urteil .namen { musterZettel with werber := [0, 1], eindeutig := .offen } = .ungueltig ∧
    urteil .namen { musterZettel with amtlich := false } = .ungueltig ∧
    urteil .namen { musterZettel with richtigerWahlgang := false } = .ungueltig ∧
    urteil .namen { musterZettel with abrissUneindeutig := .ja } = .ungueltig ∧
    urteil .namen { musterZettel with abrissUneindeutig := .offen } = .offen ∧
    urteil .namen { musterZettel with eindeutig := .nein } = .ungueltig := by decide

example : urteil .eintrag { musterZettel with unbekannterName := true } = .ungueltig ∧
    urteil .eintrag { musterZettel with unbekannteNummer := true } = .ungueltig ∧
    urteil .namen { musterZettel with unbekannterName := true } = .gueltig (.werber 0) ∧
    gruende .eintrag { musterZettel with werber := [], unbekannterName := true } = [.z5] ∧
    gruende .eintrag { musterZettel with werber := [], unbekannteNummer := true } = [.z6] ∧
    gruende .eintrag { musterZettel with werber := [] } = [.z3] := by decide

example : urteil .frage { musterZettel with ja := true } = .gueltig .ja ∧
    urteil .frage { musterZettel with nein := true } = .gueltig .nein ∧
    urteil .frage { musterZettel with ja := true, nein := true } = .ungueltig ∧
    urteil .frage musterZettel = .ungueltig := by decide

example : urteil .namen { musterZettel with werber := [0, 1], eindeutig := .offen } = .ungueltig :=
  zwei_werber_ungueltig .namen (by decide) _ 0 1 (by decide) (by decide) (by decide)

example : beurteileStimmzettel (AVG.Fristen.tagNr 2023 12 31) .namen musterZettel = none ∧
    beurteileStimmzettel (AVG.Fristen.tagNr 2024 1 1) .namen musterZettel = some (.gueltig (.werber 0)) := by
  decide

/-! ## Zweiter Wahlgang (§ 20 Abs 2) -/

/-- Erster Wahlgang oder engere Wahl mit den beiden Wahlwerbern, die in sie gekommen sind. -/
inductive Gang where
  | erster
  | zweiter (engere : List Nat)
  deriving DecidableEq, Repr

/-- § 20 Abs 2: Im zweiten Wahlgang gelten die §§ 10 bis 17 sinngemäß; „doch sind auch Stimmen, die für einen
    nicht in die engere Wahl gezogenen Wahlwerber abgegeben wurden, ungültig“. -/
def urteilIm (g : Gang) (a : Art) (z : Zettel) : Urteil :=
  match g with
  | .erster => urteil a z
  | .zweiter engere => if z.werber.all (engere.contains ·) then urteil a z else .ungueltig

/-- **Satz (§ 20 Abs 2):** Eine Stimme für einen ausgeschiedenen Wahlwerber ist in der engeren Wahl ungültig. -/
theorem ausgeschieden_ungueltig (engere : List Nat) (a : Art) (z : Zettel) (i : Nat) (hi : i ∈ z.werber)
    (h : i ∉ engere) : urteilIm (.zweiter engere) a z = .ungueltig := by
  have : z.werber.all (engere.contains ·) = false := by
    rw [List.all_eq_false]
    exact ⟨i, hi, by simpa using h⟩
  simp only [urteilIm, this, Bool.false_eq_true, ite_false]

example : urteilIm .erster .namen { musterZettel with werber := [2] } = .gueltig (.werber 2) ∧
    urteilIm (.zweiter [0, 1]) .namen { musterZettel with werber := [2] } = .ungueltig ∧
    urteilIm (.zweiter [0, 1]) .namen musterZettel = .gueltig (.werber 0) ∧
    urteilIm (.zweiter [0, 1]) .namen { musterZettel with werber := [] } = .ungueltig := by decide

example : urteilIm (.zweiter [0, 1]) .namen { musterZettel with werber := [2] } = .ungueltig :=
  ausgeschieden_ungueltig _ _ _ 2 (by decide) (by decide)

/-! ## Das Wahlkuvert (§ 12 Abs 5, § 13 Abs 2) -/

/-- Ein Wahlkuvert mit seinem Inhalt. `beschriftet`: abgesehen vom Aufdruck beschriftet. -/
structure Kuvert where
  /-- Stimmabgabe im Weg der Briefwahl (§ 10 Abs 5). -/
  briefwahl : Bool
  beschriftet : Bool
  zettel : List Zettel
  deriving DecidableEq, Repr

/-- Zwei Stimmzettel lauten gültig auf verschiedene Wahlwerber (§ 13 Abs 2 Satz 1). -/
def verschiedene (us : List Urteil) : Bool :=
  us.any fun u => us.any fun v =>
    match u, v with
    | .gueltig (.werber i), .gueltig (.werber j) => i != j
    | _, _ => false

/-- Die Regeln für das Kuvert. Bei der Briefwahl macht ein beschriftetes Kuvert die Stimmabgabe nichtig (§ 10
    Abs 5 Z 12, § 14a Abs 1: nicht einzubeziehen); sonst sind leere und beschriftete Kuverts ungültig. Ein einzelner Stimmzettel zählt wie
    geprüft. Mehrere: verschiedene Wahlwerber ungültig, alle gültig auf denselben eine gültige Stimme, alle
    ungültig ungültig, sonst offen (nicht geregelt oder von einer Wertung abhängig). -/
def kuvertUrteil (g : Gang) (a : Art) (k : Kuvert) : Urteil :=
  if k.briefwahl && k.beschriftet then .nichtig
  else if k.beschriftet then .ungueltig
  else match k.zettel.map (urteilIm g a) with
    | [] => .ungueltig
    | [u] => u
    | u :: us =>
        if (u :: us).all (· == .ungueltig) then .ungueltig
        else if a = .frage then .offen
        else if verschiedene (u :: us) then .ungueltig
        else if us.all (· == u) then u
        else .offen

/-- Ein Kuvert an einem Wahltag; `none` vor dem 1. Jänner 2024. -/
def beurteileKuvert (wahltag : Nat) (g : Gang) (a : Art) (k : Kuvert) : Option Urteil :=
  if wahltag < inkrafttreten then none else some (kuvertUrteil g a k)

/-- **Satz (§ 13 Abs 2 Satz 2):** Außerhalb der Briefwahl ist ein beschriftetes Kuvert ein ungültiger
    Stimmzettel, was immer darin liegt. Folgt unmittelbar aus der Definition. -/
theorem beschriftet_ungueltig (g : Gang) (a : Art) (z : List Zettel) :
    kuvertUrteil g a ⟨false, true, z⟩ = .ungueltig := rfl

/-- **Satz (§ 10 Abs 5 Z 12):** In der Briefwahl ist die Stimmabgabe mit beschriftetem Kuvert nichtig. Folgt unmittelbar aus der Definition. -/
theorem beschriftet_briefwahl_nichtig (g : Gang) (a : Art) (z : List Zettel) :
    kuvertUrteil g a ⟨true, true, z⟩ = .nichtig := rfl

/-- **Satz (§ 12 Abs 5):** Beliebig viele gleiche Stimmzettel für denselben Wahlwerber zählen wie einer. -/
theorem gleiche_zaehlen_einmal (g : Gang) (a : Art) (ha : a ≠ .frage) (z : Zettel) (i : Nat)
    (h : urteilIm g a z = .gueltig (.werber i)) (n : Nat)
    (bw : Bool) : kuvertUrteil g a ⟨bw, false, List.replicate (n + 1) z⟩ = .gueltig (.werber i) := by
  cases n with
  | zero => simp [kuvertUrteil, h]
  | succ n =>
      have hm : (List.replicate (n + 2) z).map (urteilIm g a) =
          .gueltig (.werber i) :: List.replicate (n + 1) (.gueltig (.werber i)) := by
        rw [List.map_replicate, h]; rfl
      have hv : verschiedene (.gueltig (.werber i) :: List.replicate (n + 1) (.gueltig (.werber i))) = false := by
        have alle : ∀ u ∈ (Urteil.gueltig (.werber i) :: List.replicate (n + 1) (.gueltig (.werber i))),
            u = .gueltig (.werber i) := by
          intro u hu
          rcases List.mem_cons.1 hu with hu | hu
          · exact hu
          · exact List.eq_of_mem_replicate hu
        simp only [verschiedene, List.any_eq_false]
        intro u hu hc
        obtain ⟨v, hv, hc⟩ := List.any_eq_true.1 hc
        rw [alle u hu, alle v hv] at hc
        simp at hc
      have hall : (List.replicate (n + 1) (Urteil.gueltig (.werber i))).all
          (· == .gueltig (.werber i)) = true := by
        rw [List.all_eq_true]
        intro u hu
        rw [List.eq_of_mem_replicate hu]
        exact beq_self_eq_true _
      simp only [kuvertUrteil, Bool.and_false, Bool.false_eq_true, ite_false, hm]
      rw [List.replicate_succ] at hv hall ⊢
      simp only [ha, ite_false, hv, Bool.false_eq_true, hall, ite_true]
      simp

example : kuvertUrteil .erster .namen ⟨false, false, []⟩ = .ungueltig ∧
    kuvertUrteil .erster .namen ⟨false, true, [musterZettel]⟩ = .ungueltig ∧
    kuvertUrteil .erster .namen ⟨true, true, [musterZettel]⟩ = .nichtig ∧
    kuvertUrteil .erster .namen ⟨true, false, [musterZettel]⟩ = .gueltig (.werber 0) ∧
    kuvertUrteil .erster .namen ⟨false, false, [musterZettel]⟩ = .gueltig (.werber 0) ∧
    kuvertUrteil .erster .namen ⟨false, false, [musterZettel, musterZettel]⟩ = .gueltig (.werber 0) ∧
    kuvertUrteil .erster .namen ⟨false, false, [musterZettel, { musterZettel with werber := [1] }]⟩ = .ungueltig ∧
    kuvertUrteil .erster .namen ⟨false, false, [musterZettel, { musterZettel with werber := [] }]⟩ = .offen ∧
    kuvertUrteil .erster .namen ⟨false, false, [{ musterZettel with werber := [] }, { musterZettel with amtlich := false }]⟩ =
      .ungueltig ∧
    kuvertUrteil .erster .namen ⟨false, false, [musterZettel, { musterZettel with werber := [1] },
      { musterZettel with eindeutig := .offen }]⟩ = .ungueltig ∧
    kuvertUrteil .erster .frage ⟨false, false, [{ musterZettel with ja := true }, { musterZettel with ja := true }]⟩ = .offen ∧
    beurteileKuvert (AVG.Fristen.tagNr 2023 12 31) .erster .namen ⟨false, false, []⟩ = none ∧
    beurteileKuvert (AVG.Fristen.tagNr 2028 4 23) .erster .namen ⟨false, false, []⟩ = some .ungueltig := by decide

/-! ## Stimmenzählung (§ 14 Abs 1 und 2) -/

/-- Ist ein Urteil noch offen? Dann hängt jede Zählung davon ab, wie es entschieden wird. -/
def offene (l : List Urteil) : Bool := l.any (· == .offen)

/-- Zahl der gültigen Stimmen (§ 14 Abs 1 lit c); `none`, solange ein Urteil offen ist. -/
def gueltige (l : List Urteil) : Option Nat :=
  if offene l then none else some (l.countP fun u => match u with | .gueltig _ => true | _ => false)

/-- Zahl der ungültigen Stimmen (§ 14 Abs 1 lit b); `none`, solange ein Urteil offen ist. -/
def ungueltige (l : List Urteil) : Option Nat := if offene l then none else some (l.countP (· == .ungueltig))

/-- Abgegebene gültige und ungültige Stimmen (§ 14 Abs 1 lit a): nichtige Stimmabgaben zählen nicht; `none`, solange ein
    Urteil offen ist. -/
def abgegebene (l : List Urteil) : Option Nat := if offene l then none else some (l.countP (· != .nichtig))

/-- Stimmen für `s`; `none`, solange ein Urteil offen ist. -/
def stimmenFuer (s : Stimme) (l : List Urteil) : Option Nat :=
  if offene l then none else some (l.countP (· == .gueltig s))

/-- Wahlwerbersummen (§ 14 Abs 1 lit d) bei `n` Wahlwerbern; `none`, solange ein Urteil offen ist. -/
def wahlwerberSummen (n : Nat) (l : List Urteil) : Option (List Nat) :=
  if offene l then none else some ((List.range n).map fun i => l.countP (· == .gueltig (.werber i)))

/-- **Satz (§ 14 Abs 1 lit a bis c):** Ist kein Urteil offen, sind die abgegebenen Stimmen die Summe der gültigen
    und der ungültigen. -/
theorem abgegeben_eq (l : List Urteil) (h : ∀ u ∈ l, u ≠ .offen) :
    abgegebene l = (gueltige l).bind (fun g => (ungueltige l).map (g + ·)) := by
  have ho : offene l = false := by
    simp only [offene, List.any_eq_false, beq_iff_eq]
    exact h
  have hz : l.countP (· != .nichtig) =
      l.countP (fun u => match u with | .gueltig _ => true | _ => false) + l.countP (· == .ungueltig) := by
    clear ho
    induction l with
    | nil => rfl
    | cons u l ih =>
        have ih' := ih (fun v hv => h v (List.mem_cons_of_mem _ hv))
        have hu := h u (List.mem_cons_self ..)
        cases u with
        | gueltig s => simp at ih' ⊢; omega
        | ungueltig => simp at ih' ⊢; omega
        | nichtig => simpa using ih'
        | offen => exact absurd rfl hu
  simp [abgegebene, gueltige, ungueltige, ho, hz]

/-- **Satz (§ 14 Abs 1 lit d, § 17):** Eine zusätzliche ungültige Stimme ändert weder die Wahlwerbersummen noch,
    wer gewählt ist. Folgt unmittelbar aus der Definition. -/
theorem ungueltige_aendern_wahl_nicht (n : Nat) (l : List Urteil) :
    wahlwerberSummen n (.ungueltig :: l) = wahlwerberSummen n l ∧
    (wahlwerberSummen n (.ungueltig :: l)).map Ergebnis.gewaehlt = (wahlwerberSummen n l).map Ergebnis.gewaehlt := by
  have h : wahlwerberSummen n (.ungueltig :: l) = wahlwerberSummen n l := by
    simp [wahlwerberSummen, offene]
  exact ⟨h, by rw [h]⟩

/-- Sechs Kuverts: drei für den ersten, zwei für den zweiten Wahlwerber, ein ungültiges. -/
def beispielUrteile : List Urteil :=
  [.gueltig (.werber 0), .gueltig (.werber 0), .gueltig (.werber 0), .gueltig (.werber 1),
   .gueltig (.werber 1), .ungueltig]

example : gueltige beispielUrteile = some 5 ∧ ungueltige beispielUrteile = some 1 ∧
    wahlwerberSummen 2 beispielUrteile = some [3, 2] ∧
    (wahlwerberSummen 2 beispielUrteile).map Ergebnis.gewaehlt = some (some 0) := by
  decide

example : abgegebene (.nichtig :: beispielUrteile) = some 6 ∧ ungueltige (.nichtig :: beispielUrteile) = some 1 := by decide

/-- Eine offene Stimme neben einer gültigen kann einen Gleichstand bedeuten: Es wird keine Summe und kein Gewählter
    genannt. -/
theorem bpraeswg_offene_stimme_keine_summe :
    wahlwerberSummen 2 [.gueltig (.werber 0), .offen] = none ∧ gueltige [.gueltig (.werber 0), .offen] = none := by
  decide

example : abgegebene beispielUrteile = (gueltige beispielUrteile).bind (fun g => (ungueltige beispielUrteile).map (g + ·)) :=
  abgegeben_eq _ (by decide)

/-- Stimmen je Wahlwerber werden ohne offenes Urteil gezählt, mit offenem Urteil nicht. -/
example : stimmenFuer (.werber 0) [.gueltig (.werber 0), .gueltig (.werber 1), .ungueltig] = some 1
    ∧ stimmenFuer (.werber 0) [.gueltig (.werber 0), .offen] = none := by
  decide +kernel

end AustrianLawLean.BPraesWG.Stimmzettel

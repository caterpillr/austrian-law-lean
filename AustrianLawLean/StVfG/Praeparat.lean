import AustrianLawLean.StVfG.Wirksamkeit

/-!
# Sterbeverfügung: das Präparat (§§ 8 Abs 4, 10 Abs 1 und 11 StVfG)

Fassung: RIS, Sterbeverfügungsgesetz (StVfG, Gesetzesnummer 20011782), geltende Fassung am 25. Dezember 2026, CC BY 4.0.
§ 3 (`NOR40240921`), § 8 (`NOR40279541`), § 10 (`NOR40279543`), § 11 (`NOR40240929`).

Zitate:
* **§ 8 Abs 4:** „Im Falle des Verlusts oder Diebstahls des Präparats kann die sterbewillige Person vor der dokumentierenden
  Person verlangen, dass auf einer gültigen Sterbeverfügung oder auf einer aus diesem Anlass neu errichteten Sterbeverfügung
  vermerkt wird, dass neuerlich ein Präparat ausgefolgt werden kann. Die dokumentierende Person hat diesen Vermerk zu erteilen,
  wenn kein Zweifel an der Zuverlässigkeit der sterbewilligen Person besteht, und an das Sterbeverfügungsregister (§ 9 Abs. 2)
  zu melden.“
* **§ 11 Abs 1:** „Ein Präparat (§ 3 Z 9) darf nur von einer öffentlichen Apotheke in der in der Sterbeverfügung angegebenen
  Dosierung samt der erforderlichen Begleitmedikation an die sterbewillige oder eine in der Sterbeverfügung namentlich genannte
  Hilfe leistende Person nach Vorlage einer wirksamen Sterbeverfügung abgegeben werden.“
* **§ 11 Abs 2:** „Vor der Abgabe hat die Apothekerin bzw. der Apotheker zu überprüfen: 1. die Identität der Person, die das
  Präparat abholen möchte, anhand eines amtlichen Lichtbildausweises; 2. ob für die sterbewillige Person bereits die Abgabe
  eines Präparats aufgrund der vorgelegten oder einer früheren Sterbeverfügung eingetragen worden ist, durch Einsichtnahme in
  das Sterbeverfügungsregister.“
* **§ 11 Abs 3:** „Wurde für eine Sterbeverfügung der sterbewilligen Person bereits ein Präparat abgeben, so ist die Abgabe
  eines weiteren Präparats nur zulässig, wenn das zuerst abgegebene Präparat gleichzeitig zurückgegeben wird oder die
  Sterbeverfügung einen Vermerk nach § 8 Abs. 4 enthält. Wurde mit Hilfe eines Vermerks nach § 8 Abs. 4 ein neues Präparat
  bezogen, ist ein wiedererlangtes Präparat der Apotheke zur Entsorgung zurückzugeben.“
* **§ 11 Abs 4:** „Im Fall einer Aufgabe ihres Sterbewillens hat die sterbewillige Person das Präparat bei der Apotheke
  zurückzugeben.“
* **§ 11 Abs 5:** „Befindet sich in der Verlassenschaft eines Verstorbenen ein Präparat, so ist dies von jedem, der das
  Präparat auffindet, unverzüglich der Bezirksverwaltungsbehörde als Gesundheitsbehörde anzuzeigen.“
* **§ 11 Abs 7:** „Zusätzlich hat die Österreichische Apothekerkammer dem für das Gesundheitswesen zuständigen Bundesminister
  zum 30. Juni des jeweiligen Jahres die zur Abgabe bereiten Apotheken zu nennen.“

## Geltungsbeginn

§ 11 gilt in der Stammfassung seit dem 1. Jänner 2022 (§ 14 Abs 1). § 8 hat seit der Novelle 2026 eine neue Fassung
(`NOR40279541`); § 14 Abs 2 nennt nur § 8 Abs 1, Abs 4 lautet gleich. Vor 2022 ist das Ergebnis `vorInkrafttreten`. Ob die Sterbeverfügung am Abgabetag wirksam ist, hängt an den Fassungen des § 10 Abs 2: Das rechnet
`StVfG.Wirksamkeit.wirksamAm` für den Tag der Abgabe.

## Befunde

* **Kein zweites Präparat ohne Rückgabe oder Vermerk (`zweite_abgabe_nur_mit_rueckgabe_oder_vermerk`):** Ist für die Person schon
  ein Präparat abgegeben worden, führt ohne gleichzeitige Rückgabe und ohne Vermerk kein Fall zu einer Abgabe ohne Mangel. Ob die
  frühere Abgabe auf der vorgelegten oder auf einer früheren Verfügung beruhte, ist gleich (§ 11 Abs 2 Z 2 und Abs 3).
* **Abgelaufene Verfügung (`abgabe_nach_ablauf_verboten`):** Nach dem Ende der Wirksamkeit ist die Abgabe verboten, auch wenn alle
  anderen Voraussetzungen vorliegen.
* **Keine Pflicht zur Abgabe:** Nach § 2 Abs 1 ist niemand zur Abgabe verpflichtet. `keinMangelImModell` heißt deshalb nur,
  dass die geprüften Verbote nicht greifen.

**Annahmen (Lesarten):** (1) Die Eingabe `inhaltZulaessig` steht für § 10 Abs 1 („wenn ihr Inhalt strafrechtlich nicht zulässig
ist“): eine Wertung. (2) Eine Abgabe ist für die Zwecke des § 11 Abs 3 jede frühere Abgabe an diese Person, auch auf einer
früheren Verfügung. (5) Ein schon einmal benützter Vermerk deckt eine weitere Abgabe nicht sicher: `offen`. (3) Die Namentlichkeit der Hilfe leistenden Person (§ 5 Abs 2) ist eine Eingabe (`Empfaenger`). (4) Die
Frist des § 11 Abs 7 endet am 30. Juni; fällt er auf ein Wochenende, ist offen, ob sie sich verschiebt (wie in
`StVfG.Errichtung.fristRechtzeitig`, Analogie).

## Rechtsprechung

Abfragen (RIS, 25. 12. 2026) Norm ‚StVfG‘ beim VfGH und bei der Justiz: kein Treffer in den Rechtssätzen; zum § 11 ist keine
Entscheidung bekannt.

## Nicht modelliert

* Die Verordnung nach § 11 Abs 6 (Präparate, Applikationsform, Dosis, Begleitmedikation): Ob sie erlassen ist, wurde nicht
  geprüft; `praeparatZulaessig` nimmt die Bestimmung als Eingabe.
* Die Anordnungen der Bezirksverwaltungsbehörde zur Vernichtung (§ 11 Abs 5 Satz 2), die Auskunft der Apothekerkammer an
  dokumentierende Personen über Apotheken in der Nähe (§ 11 Abs 7 Satz 1) und die Entsorgung (§ 11 Abs 4 Satz 3).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 8 Abs 4, 11 StVfG (Abgabe, Vermerk, Rückgabe) | `zweite_abgabe_nur_mit_rueckgabe_oder_vermerk`, `abgabe_nach_ablauf_verboten`

namespace AustrianLawLean.StVfG.Praeparat

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.StVfG.Wirksamkeit

/-- § 11 Abs 1: an wen ausgefolgt werden soll. -/
inductive Empfaenger where
  /-- Die sterbewillige Person selbst. -/
  | sterbewillige
  /-- Eine in der Sterbeverfügung namentlich genannte Hilfe leistende Person. -/
  | genannteHilfsperson
  /-- Jede andere Person, auch eine nicht namentlich genannte Hilfsperson. -/
  | andere
  deriving DecidableEq, Repr

/-- Sachverhalt einer Abgabe in einer Apotheke (§ 11 Abs 1 bis 3). -/
structure Abgabe where
  /-- Tag der Abgabe. -/
  tag : Datum
  /-- § 11 Abs 1: Es gibt eine öffentliche Apotheke ab. -/
  oeffentlicheApotheke : Bool
  /-- Die vorgelegte Sterbeverfügung mit Erneuerungen und Widerruf. -/
  verfuegung : Sterbeverfuegung
  /-- § 11 Abs 1: Die Sterbeverfügung wird vorgelegt. -/
  vorgelegt : Bool
  /-- § 11 Abs 1, § 10 Abs 1: Die Verfügung ist wirksam errichtet (Voraussetzungen der §§ 1, 5 bis 8). -/
  errichtungWirksam : Wertung
  /-- § 8 Abs 4: Auf den Vermerk ist schon einmal ein neues Präparat ausgefolgt worden. -/
  vermerkVerbraucht : Bool
  /-- § 10 Abs 1: Der Inhalt ist strafrechtlich zulässig (Annahme 1). -/
  inhaltZulaessig : Wertung
  /-- § 11 Abs 1: wer abholt. -/
  empfaenger : Empfaenger
  /-- § 11 Abs 1: in der in der Sterbeverfügung angegebenen Dosierung. -/
  dosierungWieAngegeben : Bool
  /-- § 11 Abs 1: samt der erforderlichen Begleitmedikation. -/
  begleitmedikation : Bool
  /-- § 11 Abs 2 Z 1: Identität anhand eines amtlichen Lichtbildausweises geprüft. -/
  ausweisGeprueft : Bool
  /-- § 11 Abs 2 Z 2: Einsicht in das Sterbeverfügungsregister genommen. -/
  registerEingesehen : Bool
  /-- § 11 Abs 3: Für diese Person ist schon ein Präparat abgegeben worden (Annahme 2). -/
  schonAbgegeben : Bool
  /-- § 11 Abs 3: Das zuerst abgegebene Präparat wird gleichzeitig zurückgegeben. -/
  erstesGleichzeitigZurueck : Bool
  /-- § 11 Abs 3, § 8 Abs 4: Die Sterbeverfügung enthält den Vermerk. -/
  vermerk : Bool
  deriving DecidableEq, Repr

/-- Die Mängel, die § 11 Abs 1 bis 3 einer Abgabe entgegensetzen. -/
inductive Mangel where
  | keineOeffentlicheApotheke
  | keineVerfuegungVorgelegt
  | errichtungUnwirksam
  | verfuegungNichtWirksam
  | inhaltUnzulaessig
  | empfaengerNichtBerechtigt
  | dosierungAbweichend
  | begleitmedikationFehlt
  | ausweisNichtGeprueft
  | registerNichtEingesehen
  | zweiteAbgabeOhneRueckgabeOderVermerk
  deriving DecidableEq, Repr

/-- Die feststehenden Mängel einer Abgabe (§ 10 Abs 1 und 2, § 11 Abs 1 bis 3), in der Reihenfolge des Gesetzes. -/
def maengel (a : Abgabe) : List Mangel :=
  (if a.oeffentlicheApotheke then [] else [.keineOeffentlicheApotheke]) ++
  (if a.vorgelegt then [] else [.keineVerfuegungVorgelegt]) ++
  (if a.errichtungWirksam = .nein then [.errichtungUnwirksam] else []) ++
  (if wirksamAm a.verfuegung a.tag = .nein then [.verfuegungNichtWirksam] else []) ++
  (if a.inhaltZulaessig = .nein then [.inhaltUnzulaessig] else []) ++
  (if a.empfaenger = .andere then [.empfaengerNichtBerechtigt] else []) ++
  (if a.dosierungWieAngegeben then [] else [.dosierungAbweichend]) ++
  (if a.begleitmedikation then [] else [.begleitmedikationFehlt]) ++
  (if a.ausweisGeprueft then [] else [.ausweisNichtGeprueft]) ++
  (if a.registerEingesehen then [] else [.registerNichtEingesehen]) ++
  (if a.schonAbgegeben && !a.erstesGleichzeitigZurueck && !a.vermerk then [.zweiteAbgabeOhneRueckgabeOderVermerk] else [])

/-- Ergebnis der Prüfung einer Abgabe. -/
inductive Ergebnis where
  /-- Mindestens ein Verbot oder eine Prüfpflicht des § 11 ist verletzt. -/
  | unzulaessig (gruende : List Mangel)
  /-- Kein Mangel steht fest, aber die Wirksamkeit oder die Zulässigkeit des Inhalts ist offen. -/
  | offen
  /-- § 14 Abs 1: Der Tag liegt vor dem 1. Jänner 2022; das StVfG galt noch nicht. -/
  | vorInkrafttreten
  /-- Kein geprüftes Verbot greift. Eine Pflicht zur Abgabe folgt daraus nicht (§ 2 Abs 1). -/
  | keinMangelImModell
  deriving DecidableEq, Repr

/-- § 11: Feststehende Mängel gehen vor offenen Wertungen. -/
def pruefe (a : Abgabe) : Ergebnis :=
  let stichtag := a.tag
  if Datum.lt stichtag StVfG.Errichtung.inkrafttretenGesetz then .vorInkrafttreten
  else if maengel a ≠ [] then .unzulaessig (maengel a)
  else if wirksamAm a.verfuegung a.tag = .offen ∨ a.errichtungWirksam = .offen ∨ a.inhaltZulaessig = .offen then .offen
  -- § 8 Abs 4 („neuerlich ein Präparat“): Ob ein verbrauchter Vermerk eine weitere Abgabe deckt, sagt der Text nicht.
  else if a.schonAbgegeben && !a.erstesGleichzeitigZurueck && a.vermerkVerbraucht then .offen
  else .keinMangelImModell

/-- Ein Muster: Am 1. März 2027 holt die sterbewillige Person das Präparat mit einer am 5. Oktober 2026 errichteten, nicht
    widerrufenen Verfügung ab; nichts ist schon abgegeben. -/
def muster : Abgabe :=
  { tag := ⟨2027, 3, 1⟩, oeffentlicheApotheke := true, verfuegung := ⟨⟨2026, 10, 5⟩, [], none⟩, vorgelegt := true,
    errichtungWirksam := .ja, vermerkVerbraucht := false, inhaltZulaessig := .ja, empfaenger := .sterbewillige, dosierungWieAngegeben := true, begleitmedikation := true,
    ausweisGeprueft := true, registerEingesehen := true, schonAbgegeben := false, erstesGleichzeitigZurueck := false,
    vermerk := false }

/-- § 11 Abs 3: Ohne gleichzeitige Rückgabe und ohne Vermerk gibt es nach einer früheren Abgabe nie eine mangelfreie Abgabe. -/
theorem zweite_abgabe_nur_mit_rueckgabe_oder_vermerk (a : Abgabe) (hs : a.schonAbgegeben = true)
    (hr : a.erstesGleichzeitigZurueck = false) (hv : a.vermerk = false) : pruefe a ≠ .keinMangelImModell := by
  have h : Mangel.zweiteAbgabeOhneRueckgabeOderVermerk ∈ maengel a := by simp [maengel, hs, hr, hv]
  have hne : maengel a ≠ [] := fun e => by simp [e] at h
  simp only [pruefe, ite_eq_left hne]
  split <;> intro h' <;> cases h'

example : pruefe { muster with schonAbgegeben := true } ≠ .keinMangelImModell :=
  zweite_abgabe_nur_mit_rueckgabe_oder_vermerk _ rfl rfl rfl

/-- § 11 Abs 1 („nach Vorlage einer wirksamen Sterbeverfügung“): Ist die Verfügung am Tag der Abgabe nicht wirksam, ist die
    Abgabe unzulässig, unabhängig von allem Übrigen. -/
theorem abgabe_nach_ablauf_verboten (a : Abgabe) (ht : Datum.lt a.tag StVfG.Errichtung.inkrafttretenGesetz = false)
    (h : wirksamAm a.verfuegung a.tag = .nein) :
    pruefe a = .unzulaessig (maengel a) := by
  have hm : Mangel.verfuegungNichtWirksam ∈ maengel a := by simp [maengel, h]
  have hne : maengel a ≠ [] := fun e => by simp [e] at hm
  simp [pruefe, ht, hne]

example : pruefe { muster with tag := ⟨2027, 10, 6⟩ } = .unzulaessig [.verfuegungNichtWirksam] := by decide +kernel

/-- Grenzen am Musterfall: letzter Tag der Wirksamkeit, Tag danach; Rückgabe oder Vermerk statt Erstabgabe. -/
theorem abgabe_grenzen :
    pruefe muster = .keinMangelImModell ∧
    pruefe { muster with tag := ⟨2027, 10, 5⟩ } = .keinMangelImModell ∧
    pruefe { muster with tag := ⟨2027, 10, 6⟩ } = .unzulaessig [.verfuegungNichtWirksam] ∧
    pruefe { muster with schonAbgegeben := true } = .unzulaessig [.zweiteAbgabeOhneRueckgabeOderVermerk] ∧
    pruefe { muster with schonAbgegeben := true, erstesGleichzeitigZurueck := true } = .keinMangelImModell ∧
    pruefe { muster with schonAbgegeben := true, vermerk := true } = .keinMangelImModell ∧
    pruefe { muster with tag := ⟨2021, 12, 31⟩ } = .vorInkrafttreten := by
  decide +kernel

/-- Die übrigen Ausgänge: jeder einzelne Mangel, offene Wertung, Mangel vor offener Wertung. -/
theorem abgabe_maengel_einzeln :
    pruefe { muster with oeffentlicheApotheke := false } = .unzulaessig [.keineOeffentlicheApotheke] ∧
    pruefe { muster with vorgelegt := false } = .unzulaessig [.keineVerfuegungVorgelegt] ∧
    pruefe { muster with inhaltZulaessig := .nein } = .unzulaessig [.inhaltUnzulaessig] ∧
    pruefe { muster with empfaenger := .andere } = .unzulaessig [.empfaengerNichtBerechtigt] ∧
    pruefe { muster with empfaenger := .genannteHilfsperson } = .keinMangelImModell ∧
    pruefe { muster with dosierungWieAngegeben := false } = .unzulaessig [.dosierungAbweichend] ∧
    pruefe { muster with begleitmedikation := false } = .unzulaessig [.begleitmedikationFehlt] ∧
    pruefe { muster with ausweisGeprueft := false } = .unzulaessig [.ausweisNichtGeprueft] ∧
    pruefe { muster with registerEingesehen := false } = .unzulaessig [.registerNichtEingesehen] ∧
    pruefe { muster with inhaltZulaessig := .offen } = .offen ∧
    pruefe { muster with errichtungWirksam := .nein } = .unzulaessig [.errichtungUnwirksam] ∧
    pruefe { muster with errichtungWirksam := .offen } = .offen ∧
    pruefe { muster with schonAbgegeben := true, vermerk := true, vermerkVerbraucht := true } = .offen ∧
    pruefe { muster with inhaltZulaessig := .offen, registerEingesehen := false } = .unzulaessig [.registerNichtEingesehen] ∧
    pruefe { muster with tag := ⟨2026, 6, 15⟩, verfuegung := ⟨⟨2025, 6, 10⟩, [], none⟩ } = .offen := by
  decide +kernel

/-! ## § 8 Abs 4: Vermerk bei Verlust oder Diebstahl -/

/-- § 8 Abs 4: warum das Präparat fehlt. -/
inductive Verlustgrund where
  | verlust
  | diebstahl
  /-- Ein anderer Grund (etwa Verbrauch, Unbrauchbarkeit): § 8 Abs 4 erfasst ihn nicht. -/
  | anderer
  deriving DecidableEq, Repr

/-- Ergebnis eines Verlangens nach § 8 Abs 4. -/
inductive Vermerk where
  /-- § 14 Abs 1: vor dem 1. Jänner 2022. -/
  | vorInkrafttreten
  /-- § 8 Abs 4 Satz 1: kein Verlust und kein Diebstahl, der Text gibt dafür kein Verlangen. -/
  | nichtGeregelt
  /-- § 8 Abs 4 Satz 1: nicht vor der dokumentierenden Person verlangt. -/
  | nichtVorDokumentierenderPerson
  /-- § 8 Abs 4 Satz 1: keine gültige und keine aus diesem Anlass neu errichtete Sterbeverfügung. -/
  | keineGueltigeVerfuegung
  /-- § 8 Abs 4 Satz 2: Zweifel an der Zuverlässigkeit; der Satz ordnet die Erteilung dann nicht an. -/
  | zweifelAnZuverlaessigkeit
  /-- Gültigkeit oder Zweifel nicht entschieden. -/
  | offen
  /-- Der Vermerk ist zu erteilen und an das Register zu melden. -/
  | zuErteilenUndZuMelden
  deriving DecidableEq, Repr

/-- § 8 Abs 4: Verlangen nach dem Vermerk. `neuAusAnlass` heißt: Auf einer aus diesem Anlass neu errichteten Verfügung wird er
    verlangt; `zweifel` = `ja` heißt: Es besteht Zweifel an der Zuverlässigkeit. -/
def vermerkPruefen (stichtag : Datum) (grund : Verlustgrund) (vorDokumentierender neuAusAnlass : Bool) (gueltigKeit : Wertung)
    (zweifel : Wertung) : Vermerk :=
  if Datum.lt stichtag StVfG.Errichtung.inkrafttretenGesetz then .vorInkrafttreten
  else if grund = .anderer then .nichtGeregelt
  else if !vorDokumentierender then .nichtVorDokumentierenderPerson
  else if !neuAusAnlass && gueltigKeit = .nein then .keineGueltigeVerfuegung
  else if zweifel = .ja then .zweifelAnZuverlaessigkeit
  else if (!neuAusAnlass && gueltigKeit = .offen) || zweifel = .offen then .offen
  else .zuErteilenUndZuMelden

/-- Grenzen des Vermerks: alle Ausgänge, die neu errichtete Verfügung braucht keine Prüfung der alten. -/
theorem vermerk_grenzen :
    vermerkPruefen ⟨2027, 1, 1⟩ .verlust true false .ja .nein = .zuErteilenUndZuMelden ∧
    vermerkPruefen ⟨2027, 1, 1⟩ .diebstahl true false .ja .nein = .zuErteilenUndZuMelden ∧
    vermerkPruefen ⟨2027, 1, 1⟩ .anderer true false .ja .nein = .nichtGeregelt ∧
    vermerkPruefen ⟨2027, 1, 1⟩ .verlust false false .ja .nein = .nichtVorDokumentierenderPerson ∧
    vermerkPruefen ⟨2027, 1, 1⟩ .verlust true false .nein .nein = .keineGueltigeVerfuegung ∧
    vermerkPruefen ⟨2027, 1, 1⟩ .verlust true true .nein .nein = .zuErteilenUndZuMelden ∧
    vermerkPruefen ⟨2027, 1, 1⟩ .verlust true false .ja .ja = .zweifelAnZuverlaessigkeit ∧
    vermerkPruefen ⟨2027, 1, 1⟩ .verlust true false .offen .ja = .zweifelAnZuverlaessigkeit ∧
    vermerkPruefen ⟨2027, 1, 1⟩ .verlust true false .ja .offen = .offen ∧
    vermerkPruefen ⟨2027, 1, 1⟩ .verlust true false .offen .nein = .offen ∧
    vermerkPruefen ⟨2021, 12, 31⟩ .verlust true false .ja .nein = .vorInkrafttreten := by
  decide +kernel

/-! ## Rückgabe, Sicherung, Fund und Meldungen -/

/-- § 11 Abs 4 Satz 2 und Abs 3 Satz 2: Muss ein Präparat bei der Apotheke zurückgegeben werden? `some true` bei Aufgabe des
    Sterbewillens oder wenn ein Präparat wiedererlangt wird, für das mit dem Vermerk schon ein neues bezogen wurde; sonst sagt
    der Text nichts (`none`). -/
def mussZurueckgeben (sterbewilleAufgegeben neuesMitVermerkBezogen altesWiedererlangt : Bool) : Option Bool :=
  if sterbewilleAufgegeben || (neuesMitVermerkBezogen && altesWiedererlangt) then some true else none

/-- Die Rückgabe folgt aus jedem der zwei Gründe; ohne beide ordnet § 11 nichts an. -/
theorem rueckgabe_grenzen :
    mussZurueckgeben true false false = some true ∧ mussZurueckgeben false true true = some true ∧
    mussZurueckgeben false true false = none ∧ mussZurueckgeben false false true = none := by decide

/-- § 11 Abs 4 Satz 1: Wer muss das Präparat gegen unbefugte Entnahme sichern? Die sterbewillige Person und die Hilfsperson, der
    es ausgefolgt wurde; für andere (`none`) ordnet der Satz nichts an. -/
def mussSichern (wer : Empfaenger) : Option Bool :=
  match wer with
  | .sterbewillige => some true
  | .genannteHilfsperson => some true
  | .andere => none

/-- § 11 Abs 5 Satz 1: Fund in einer Verlassenschaft: Jede Person, die das Präparat auffindet, hat es unverzüglich der
    Bezirksverwaltungsbehörde anzuzeigen. Liegt es nicht in einer Verlassenschaft, sagt Abs 5 nichts (`none`). -/
def anzeigePflichtBeiFund (inVerlassenschaft : Bool) : Option Bool :=
  if inVerlassenschaft then some true else none

/-- § 11 Abs 6 Z 1 und § 3 Z 9: Ist das Mittel ein zulässiges Präparat? Natrium-Pentobarbital ist es; ein anderes nur, wenn es
    durch Verordnung bestimmt ist. -/
def praeparatZulaessig (natriumPentobarbital : Bool) (durchVerordnung : Wertung) : Wertung :=
  if natriumPentobarbital then .ja else durchVerordnung

/-- Angaben, die § 11 Abs 1 Satz 2 für die Meldung von Abgabe und Rückgabe an das Register nennt. -/
inductive Meldeangabe where
  | datum
  | abgebendeApotheke
  | identitaetDerAbgebendenPerson
  deriving DecidableEq, Repr

/-- § 11 Abs 1 Satz 2: Die in der Meldung fehlenden Angaben. -/
def fehlendeAbgabeAngaben (gemeldet : List Meldeangabe) : List Meldeangabe :=
  [.datum, .abgebendeApotheke, .identitaetDerAbgebendenPerson].filter fun x => !gemeldet.contains x

/-- Alle drei Angaben sind nötig; fehlt die Apotheke, bleibt genau sie übrig. -/
theorem meldung_abgabe_grenzen :
    fehlendeAbgabeAngaben [.datum, .abgebendeApotheke, .identitaetDerAbgebendenPerson] = [] ∧
    fehlendeAbgabeAngaben [.datum, .identitaetDerAbgebendenPerson] = [.abgebendeApotheke] ∧
    (fehlendeAbgabeAngaben []).length = 3 := by decide

/-- § 11 Abs 7 Satz 2: Die Apothekerkammer nennt dem Bundesminister zum 30. Juni die abgabebereiten Apotheken. Vor 2022 gab es die
    Pflicht nicht (`none`). -/
def apothekenNennungRechtzeitig (jahr : Nat) (tag : Datum) : Option Wertung :=
  if jahr < 2022 then none
  else some (StVfG.Errichtung.fristRechtzeitig ⟨jahr, 6, 30⟩ tag)

/-- Für 2027 (Mittwoch) ist der 30. Juni der letzte Tag, für 2024 (Sonntag) ist der 1. Juli offen. -/
theorem apothekennennung_grenzen :
    apothekenNennungRechtzeitig 2027 ⟨2027, 6, 30⟩ = some .ja ∧
    apothekenNennungRechtzeitig 2027 ⟨2027, 7, 1⟩ = some .nein ∧
    apothekenNennungRechtzeitig 2024 ⟨2024, 7, 1⟩ = some .offen ∧
    apothekenNennungRechtzeitig 2021 ⟨2021, 6, 30⟩ = none := by
  decide +kernel

end AustrianLawLean.StVfG.Praeparat

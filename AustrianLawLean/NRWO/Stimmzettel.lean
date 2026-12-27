import AustrianLawLean.EuWO.Stimmzettel
import AustrianLawLean.NRWO.Vorzugsstimmen

/-!
# Nationalratswahl: gültiger Stimmzettel, leerer Stimmzettel, mehrere Stimmzettel (§§ 78 bis 83 und 91 NRWO 1992)

Fassung: RIS, geltende Fassungen am 27. Dezember 2026 (Nationalrats-Wahlordnung 1992, Gesetzesnummer 10001199): § 78
(`NOR40088058`), § 80 (`NOR12013977`), § 81 (`NOR40256584`), § 82 (`NOR40152584`), § 83 (`NOR40148879`), § 91
(`NOR12013988`). Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Die Vorzugsstimme nach § 79
steht in `NRWO.Vorzugsstimmen`.

§ 78 NRWO 1992: „(1) Ein amtlicher Stimmzettel des Landeswahlkreises ist gültig ausgefüllt, wenn aus ihm eindeutig zu
erkennen ist, welche Partei der Wähler wählen wollte.“ „(2) Der Stimmzettel ist aber auch dann gültig ausgefüllt, wenn der
Wille des Wählers auf andere Weise, zum Beispiel durch Anhaken, Unterstreichen, sonstige entsprechende Kennzeichnung einer
wahlwerbenden Partei, durch Durchstreichen der übrigen wahlwerbenden Parteien oder durch Bezeichnung mindestens eines
Bewerbers einer Parteiliste (§ 79) eindeutig zu erkennen ist.“

§ 81 Abs 1 NRWO 1992: „(1) Der Stimmzettel ist ungültig, wenn 1. ein anderer als der amtliche Stimmzettel zur Abgabe der
Stimme verwendet wurde, oder 2. der Stimmzettel durch Abreißen eines Teiles derart beeinträchtigt wurde, daß nicht mehr
unzweideutig hervorgeht, welche Partei der Wähler wählen wollte, oder 3. keine Partei und auch kein Bewerber bezeichnet
wurde, oder 4. zwei oder mehrere Parteien angezeichnet wurden, oder 5. eine Liste angezeichnet wurde, die nur eine
Listennummer, aber keine Parteibezeichnung enthält (§ 49 Abs. 5), oder 6. nur ein Bewerber bezeichnet wurde, der nicht
Bewerber der in der gleichen Spalte angeführten Partei ist, oder 7. nur der Name oder die Reihungsnummer eines Bewerbers in
ein Feld eingetragen wurde, das zu einer Landesparteiliste oder zu einer Bundesparteiliste gehört, in der der Name oder die
Reihungsnummer des Bewerbers auf dem entsprechenden Wahlvorschlag nicht veröffentlicht worden ist, oder 8. aus dem vom
Wähler angebrachten Zeichen oder der sonstigen Kennzeichnung nicht unzweideutig hervorgeht, welche Partei er wählen
wollte.“

§ 81 Abs 2 NRWO 1992: „(2) Leere oder abgesehen vom Aufdruck gemäß § 64 Abs. 1 beschriftete Wahlkuverts zählen als
ungültige Stimmzettel.“

§ 83 Abs 1 NRWO 1992: „(1) Der leere amtliche Stimmzettel ist ungültig, wenn 1. aus der vom Wähler vorgenommenen Eintragung
nicht unzweideutig hervorgeht, welche Partei er wählen wollte, oder 2. eine Partei bezeichnet wurde, von der ein
Landeswahlvorschlag in dem Landeswahlkreis, in welchem der Wahlberechtigte im Wählerverzeichnis einer Gemeinde eingetragen
ist, nicht veröffentlicht wurde, oder 3. keine Partei und auch kein Bewerber bezeichnet wurde, oder 4. nur ein Bewerber
bezeichnet wurde, der nicht in einer der Parteilisten der vom Wähler zu wählenden Partei aufscheint, oder 5. nur ein
Bewerber einer Bundesparteiliste bezeichnet wurde, von der im Landeswahlkreis kein Landeswahlvorschlag veröffentlicht worden
ist, oder 6. die Nummer des Landeswahlkreises und der Buchstabe des Regionalwahlkreises (§ 68 Abs. 1 vorletzter Satz) nicht
eingesetzt oder nicht eindeutig erkennbar sind.“

§ 91 Abs 1 NRWO 1992: „(1) Jeder Bewerber auf einer der Parteilisten eines im Landeswahlkreis veröffentlichten
Landeswahlvorschlages hat durch jede gültige Bezeichnung seines Namens auf dem amtlichen Stimmzettel durch den Wähler
(§§ 79, 82 Abs. 2) eine Vorzugsstimme erhalten.“

## Geltungsbeginn

§ 81 steht in der heutigen Fassung seit 1. Jänner 2024 (§ 129 Abs 17); `stimmzettel`, `leererStimmzettel` und
`kuvertStimme` geben für Wahltage davor `none`. Die übrigen Funktionen sind die Rechenschritte der heutigen Fassung.

## Lesarten

* Der Stimmzettel wird als Tatsachenbild eingegeben: die angezeichneten Parteien (jede Art der Kennzeichnung nach § 78, auch
  das Durchstreichen aller anderen) und die Eintragungen je Spalte und Ebene. Ob ein Zeichen „unzweideutig“ ist, ist Eingabe.
* Ohne angezeichnete Partei zählt eine Eintragung nur, wenn der Bewerber auf der Liste des Feldes veröffentlicht ist. Sind
  alle Eintragungen in Landes- oder Bundesfeldern nicht veröffentlicht, gilt Z 7. Ein nicht veröffentlichter Name neben einem
  veröffentlichten bezeichnet niemanden (Lesart).
* Z 6 wird auf den Fall ohne angezeichnete Partei mit genau einem bezeichneten Bewerber angewandt, dessen Eintragungen alle in
  der Spalte einer anderen Partei stehen.
* Nennen die Eintragungen Bewerber derselben Partei, aber nicht alle in deren Spalte, ist offen, ob der Wille „eindeutig zu
  erkennen ist“ (§ 78 Abs 2). Bewerber verschiedener Parteien ergeben keinen eindeutigen Willen (Z 8).
* Beim leeren Stimmzettel wird die Partei aus der Bezeichnung oder, wenn keine eingetragen ist, aus den Bewerbern gelesen
  (§ 82 Abs 3 mit § 78 Abs 2). Z 4 prüft die Listen der bezeichneten Partei.
* Die Reihenfolge der Ungültigkeitsgründe folgt dem Text; bei mehreren Gründen gibt das Modell den ersten an.
* § 83 Abs 1 Z 4 und 5 („nur ein Bewerber“) werden auf den Fall ohne eingetragene Partei angewandt, auch wenn mehrere
  Bewerber derselben Partei genannt sind.
* § 82 Abs 2 („jeweils eine Vorzugsstimme“): Auf dem leeren Stimmzettel zählt je Liste genau ein Name, wie nach § 79 Abs 5
  (§ 82 Abs 3); zwei Namen auf derselben Liste oder ein Name einer anderen Partei zählen dort nicht. Die genannten Bewerber
  stehen auf der genannten Liste ihrer Partei (Eingabe).
* Eine Vorzugsstimme zählt nur aus dem Feld der gewählten Partei (§ 79 Abs 2 mit § 75 Abs 1: Felder „der gewählten Partei“
  in ihrer Spalte).
* Ohne Kreuz ergeben mehrere Namen derselben Partei auf derselben Liste eine Stimme für die Partei (§ 78 Abs 2:
  „mindestens eines Bewerbers“), aber keine Vorzugsstimme. Gegenlesart: Nach § 79 Abs 5 gelten die Namen als „nicht
  beigesetzt“, dann wäre der Zettel nach § 81 Abs 1 Z 3 ungültig.
* Im Kuvert lässt `kuvert` einen gültigen Zettel neben einem nicht gültig ausgefüllten, der eine andere Partei bezeichnet,
  ungeregelt. Gegenlesart: § 81 Abs 2 Satz 2 (Zettel, „die auf verschiedene Parteien lauten“) macht daraus eine ungültige
  Stimme.
* § 83 Abs 1 Z 5 wird nur gegeben, wenn alle genannten Bewerber von Bundeslisten sind, sonst Z 4.
* § 80 ist in den Worten der §§ 64 und 65 Abs 2 EuWO gefasst; das Kuvert rechnet `EuWO.Stimmzettel.kuvert`.

## Rechtsprechung

Abgefragt am 27. Dezember 2026 beim VfGH (`NRWO §78`, `§81`: je 1 Treffer; `§79`, `§83`: 0).

* VfGH WI-2/96, 28. Juni 1996, zur Nationalratswahl 1995: Ein Stimmzettel mit einem Kreuz im Kreis einer Partei und einem
  schwer leserlichen Schriftzug im Feld für die Vorzugsstimme im Landeswahlkreis ist gültig (§ 78 Abs 1;
  `kreuz_mit_unleserlichem_namen`):
  `ECLI:AT:VFGH:1996:WI2.1996`: »daß ein solcher Stimmzettel eine gültige Stimme für die FPÖ bildet«
  Dort auch: Ein Zeichen, das mehrere Parteien erfasst und offen lässt, welche gewählt ist, macht den Zettel ungültig
  (`nrwo_zwei_parteien_ungueltig`). Die Ziffern sind die der damaligen Fassung: ‚Z7‘ dort ist heute Z 8 (die heutige Z 7 kam 2013).

## Befunde

* Ein Kreuz und ein unleserlicher Name ergeben eine gültige Stimme ohne Vorzugsstimme (`kreuz_mit_unleserlichem_namen`).
* Zwei angezeichnete Parteien machen den Zettel ungültig, Eintragungen retten ihn nicht (`nrwo_zwei_parteien_ungueltig`).
* Ein Name, der auf der Liste des Feldes nicht steht, ergibt allein keine Stimme (bewiesen für das Feld der Landesliste) (`nur_unveroeffentlicht_ungueltig`).

## Nicht modelliert

* Das Verfahren der Stimmzettelprüfung und der Zählung (§§ 84 bis 90).
* @nicht-modelliert 10001199/p80/abs2: Nichtamtliche Stimmzettel neben einem gültigen schaden nicht; sie sind nicht Eingabe.
* @nicht-modelliert 10001199/p81/abs3: Zusätzliche Worte und Beilagen schaden nur, wenn sich ein Ungültigkeitsgrund ergibt; in
  den Eingaben enthalten.
* @nicht-modelliert 10001199/p83/abs2: Sinngemäße Geltung von § 81 Abs 1 Z 1 und 2 und Abs 2 und 3: Eingaben `amtlich` und
  `abgerissenUnklar` in `leererStimmzettel`, Kuvert wie oben.
* @nicht-modelliert 10001199/p91/abs2: Wer die Summen je Stimmbezirk, Landes- und Regionalwahlkreis ermittelt.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 78 bis 83, 91 NRWO 1992: gültiger Stimmzettel | `kreuz_mit_unleserlichem_namen`, `nrwo_zwei_parteien_ungueltig`, `nur_unveroeffentlicht_ungueltig`, `leer_vorzugsstimmen`

namespace AustrianLawLean.NRWO.Stimmzettel

open AustrianLawLean.NRWO.Vorzugsstimmen (vorzugsstimmeZaehlt)

/-- Die Liste, zu der ein Feld für eine Vorzugsstimme gehört (§ 79 Abs 1). -/
inductive Liste where
  | bund
  | land
  | region
  deriving DecidableEq, Repr

/-- Eine Eintragung oder ein Zeichen für einen Bewerber: in der Spalte der Partei `spalte`, im Feld der Liste `liste`, wird
    der Bewerber `bewerber` der Partei `partei` bezeichnet. `veroeffentlicht`: er steht auf dieser Liste. -/
structure Eintrag where
  spalte : Nat
  liste : Liste
  partei : Nat
  bewerber : Nat
  veroeffentlicht : Bool
  deriving DecidableEq, Repr

/-- Die Tatsachen zu einem amtlichen Stimmzettel des Landeswahlkreises. Parteien sind Nummern. -/
structure Zettel where
  amtlich : Bool
  /-- § 81 Abs 1 Z 2. -/
  abgerissenUnklar : Bool
  /-- Die angezeichneten Parteien (jede Art der Kennzeichnung, § 78). -/
  angezeichnet : List Nat
  /-- § 81 Abs 1 Z 5. -/
  nurListennummer : Bool
  /-- § 81 Abs 1 Z 8: aus den Zeichen geht nicht unzweideutig hervor, welche Partei gewählt ist. -/
  zeichenUnklar : Bool
  eintraege : List Eintrag

/-- Das Ergebnis eines einzelnen Stimmzettels. -/
inductive Gueltigkeit where
  | gueltig (partei : Nat)
  /-- Ungültig, mit der Ziffer des § 81 Abs 1. -/
  | ungueltig (ziffer : Nat)
  /-- Ob der Wille nach § 78 Abs 2 eindeutig zu erkennen ist, ist eine Wertung. -/
  | offen
  deriving DecidableEq, Repr

/-- Die Eintragungen, die einen veröffentlichten Bewerber bezeichnen. -/
def bezeichnend (z : Zettel) : List Eintrag := z.eintraege.filter fun e => e.veroeffentlicht

/-- Die verschiedenen bezeichneten Bewerber (Partei, Bewerber). -/
def bewerber (z : Zettel) : List (Nat × Nat) := ((bezeichnend z).map fun e => (e.partei, e.bewerber)).eraseDups

/-- § 81 Abs 1 Z 7: nur Eintragungen in Landes- oder Bundesfeldern, deren Bewerber dort nicht veröffentlicht ist. -/
def nurUnveroeffentlicht (z : Zettel) : Bool :=
  !z.eintraege.isEmpty && z.eintraege.all fun e => !e.veroeffentlicht && e.liste != Liste.region

/-- § 78 Abs 2 letzter Fall: die Partei allein aus den Bewerbern, wenn alle bezeichnenden Eintragungen Bewerber
    derselben Partei in deren Spalte nennen. -/
def durchBewerber (z : Zettel) : Option Nat :=
  match bezeichnend z with
  | [] => none
  | e :: es => if (e :: es).all (fun f => f.partei == e.partei && f.spalte == e.partei) then some e.partei else none

/-- Nennen alle bezeichnenden Eintragungen Bewerber derselben Partei? -/
def einePartei (z : Zettel) : Bool :=
  match bezeichnend z with
  | [] => false
  | e :: es => (e :: es).all (fun f => f.partei == e.partei)

/-- §§ 78 und 81 Abs 1: Ist der Stimmzettel gültig, und für welche Partei? Die Gründe in der Reihenfolge des § 81 Abs 1.
    @key 10001199/p78/abs1
    @key 10001199/p78/abs2
    @key 10001199/p81/abs1 -/
def pruefe (z : Zettel) : Gueltigkeit :=
  if !z.amtlich then .ungueltig 1
  else if z.abgerissenUnklar then .ungueltig 2
  else match z.angezeichnet.eraseDups with
    | _ :: _ :: _ => .ungueltig 4
    | [p] => if z.nurListennummer then .ungueltig 5 else if z.zeichenUnklar then .ungueltig 8 else .gueltig p
    | [] =>
        if z.eintraege.isEmpty then .ungueltig 3
        else if (bewerber z).length == 1 && (bezeichnend z).all (fun e => e.spalte != e.partei) then .ungueltig 6
        else if nurUnveroeffentlicht z then .ungueltig 7
        else match durchBewerber z with
          | some p => if z.zeichenUnklar then .ungueltig 8 else .gueltig p
          | none => if einePartei z && !z.zeichenUnklar then .offen else .ungueltig 8

/-- Erster Tag, für den die heutige Fassung des § 81 gilt (§ 129 Abs 17): 1. Jänner 2024, als Tageszahl. -/
def inkrafttreten : Nat := AVG.Fristen.tagNr 2024 1 1

/-- Die Gültigkeit des Stimmzettels bei der Wahl am Tag `wahltag`; `none` für Wahltage vor 2024. -/
def stimmzettel (wahltag : Nat) (z : Zettel) : Option Gueltigkeit :=
  if wahltag < inkrafttreten then none else some (pruefe z)

/-- § 79 Abs 1, 2 und 5, § 91 Abs 1: die Vorzugsstimme eines gültigen Zettels auf der Liste `l`: genau ein bezeichneter
    Bewerber dieser Liste, eingetragen in der Spalte der gewählten Partei, und er gehört ihr an. `none` bei ungültigem oder offenem Zettel; bei offenem
    sagt das nicht, dass keine Vorzugsstimme zählt.
    @key 10001199/p91/abs1 -/
def vorzugsstimme (z : Zettel) (l : Liste) : Option Nat :=
  match pruefe z with
  | .gueltig p =>
      let namen := (((bezeichnend z).filter fun e => e.liste == l && e.spalte == p).map fun e => (e.partei, e.bewerber)).eraseDups
      if vorzugsstimmeZaehlt (namen.map fun n => n.1 == p) then namen.head?.map (·.2) else none
  | _ => none

/-- Muster: ein Kreuz bei Partei 1, ohne Eintragungen. -/
def musterKreuz : Zettel :=
  { amtlich := true, abgerissenUnklar := false, angezeichnet := [1], nurListennummer := false,
    zeichenUnklar := false, eintraege := [] }

/-- Muster: ohne Kreuz, nur ein veröffentlichter Name der Partei 1 in ihrer Spalte, Landesliste. -/
def musterName : Zettel :=
  { musterKreuz with angezeichnet := [], eintraege := [⟨1, .land, 1, 7, true⟩] }

/-- VfGH WI-2/96: Kreuz bei Partei 1, im Feld der Landesliste ein nicht lesbarer Schriftzug (keine Bezeichnung). -/
theorem kreuz_mit_unleserlichem_namen :
    pruefe { musterKreuz with eintraege := [⟨1, .land, 1, 0, false⟩] } = .gueltig 1 ∧
    vorzugsstimme { musterKreuz with eintraege := [⟨1, .land, 1, 0, false⟩] } .land = none := by decide

/-- Für jeden amtlichen, unversehrten Zettel: Zwei verschiedene angezeichnete Parteien machen ihn ungültig (Z 4),
    gleich was eingetragen ist. -/
theorem nrwo_zwei_parteien_ungueltig (z : Zettel) (p q : Nat) (r : List Nat) (ha : z.amtlich = true)
    (hb : z.abgerissenUnklar = false) (h : z.angezeichnet.eraseDups = p :: q :: r) : pruefe z = .ungueltig 4 := by
  simp [pruefe, ha, hb, h]

example : pruefe { musterKreuz with angezeichnet := [1, 2] } = .ungueltig 4 ∧
    pruefe { musterKreuz with angezeichnet := [1, 1] } = .gueltig 1 := by decide

/-- Jede Ziffer des § 81 Abs 1 und die offene Wertung werden erreicht. -/
theorem jeder_grund :
    pruefe { musterKreuz with amtlich := false } = .ungueltig 1 ∧
    pruefe { musterKreuz with abgerissenUnklar := true } = .ungueltig 2 ∧
    pruefe { musterKreuz with angezeichnet := [] } = .ungueltig 3 ∧
    pruefe { musterKreuz with angezeichnet := [1, 2] } = .ungueltig 4 ∧
    pruefe { musterKreuz with nurListennummer := true } = .ungueltig 5 ∧
    pruefe { musterName with eintraege := [⟨2, .land, 1, 7, true⟩] } = .ungueltig 6 ∧
    pruefe { musterName with eintraege := [⟨1, .bund, 1, 7, false⟩] } = .ungueltig 7 ∧
    pruefe { musterKreuz with zeichenUnklar := true } = .ungueltig 8 ∧
    pruefe { musterName with eintraege := [⟨1, .land, 1, 7, true⟩, ⟨2, .land, 2, 3, true⟩] } = .ungueltig 8 ∧
    pruefe { musterName with eintraege := [⟨1, .land, 1, 7, true⟩, ⟨2, .region, 1, 3, true⟩] } = .offen ∧
    pruefe musterName = .gueltig 1 := by decide

/-- § 81 Abs 1 Z 7 betrifft nur Landes- und Bundesfelder: ein nicht veröffentlichtes Zeichen in einem Regionalfeld ist
    kein Fall der Z 7, sondern zeigt keine Partei (Z 8). -/
theorem z7_nur_land_und_bund :
    pruefe { musterName with eintraege := [⟨1, .land, 1, 7, false⟩] } = .ungueltig 7 ∧
    pruefe { musterName with eintraege := [⟨1, .region, 1, 7, false⟩] } = .ungueltig 8 := by decide

/-- Für jede Partei und jeden Bewerber: Ein nicht veröffentlichter Name im Landesfeld allein ergibt keine Stimme. -/
theorem nur_unveroeffentlicht_ungueltig (s p b : Nat) :
    pruefe { musterName with eintraege := [⟨s, .land, p, b, false⟩] } = .ungueltig 7 := by
  simp [pruefe, musterName, musterKreuz, bezeichnend, bewerber, nurUnveroeffentlicht]

/-- § 81 Abs 1 Z 6 gegen § 78 Abs 2: Derselbe einzige Name ergibt in der eigenen Spalte eine Stimme, in einer fremden
    nicht. -/
theorem spalte_entscheidet (p q b : Nat) (h : q ≠ p) :
    pruefe { musterName with eintraege := [⟨p, .land, p, b, true⟩] } = .gueltig p ∧
    pruefe { musterName with eintraege := [⟨q, .land, p, b, true⟩] } = .ungueltig 6 := by
  have hq : (q != p) = true := by simpa using h
  refine ⟨?_, ?_⟩ <;>
    simp [pruefe, musterName, musterKreuz, bezeichnend, bewerber, nurUnveroeffentlicht, durchBewerber, hq,
      List.eraseDups_cons]

example : pruefe { musterName with eintraege := [⟨2, .land, 2, 9, true⟩] } = .gueltig 2 := by
  exact (spalte_entscheidet 2 1 9 (by decide)).1

/-- Ein Name im Feld einer fremden Spalte zählt nicht als Vorzugsstimme, der Zettel bleibt für die angekreuzte Partei
    gültig. -/
theorem fremde_spalte :
    let z := { musterKreuz with eintraege := [⟨2, .land, 1, 7, true⟩] }
    pruefe z = .gueltig 1 ∧ vorzugsstimme z .land = none := by decide

/-- § 79 Abs 5: je Liste höchstens eine Vorzugsstimme; zwei Namen auf derselben Liste gelten als nicht beigesetzt, ein
    Bewerber einer anderen Partei auch, und die Listen zählen getrennt. -/
theorem vorzugsstimmen_je_liste :
    let z := { musterKreuz with eintraege := [⟨1, .bund, 1, 2, true⟩, ⟨1, .land, 1, 3, true⟩, ⟨1, .land, 1, 4, true⟩,
      ⟨1, .region, 2, 5, true⟩] }
    pruefe z = .gueltig 1 ∧ vorzugsstimme z .bund = some 2 ∧ vorzugsstimme z .land = none ∧
    vorzugsstimme z .region = none := by decide

example : stimmzettel (AVG.Fristen.tagNr 2024 9 29) musterKreuz = some (.gueltig 1) ∧
    stimmzettel (AVG.Fristen.tagNr 2019 9 29) musterKreuz = none := by decide

/-! ## Leerer amtlicher Stimmzettel (§§ 76, 82, 83) -/

/-- Die Tatsachen zu einem leeren amtlichen Stimmzettel. -/
structure LeererZettel where
  amtlich : Bool
  abgerissenUnklar : Bool
  /-- Die eingetragene Parteibezeichnung als Nummer; `none`: keine eingetragen. -/
  partei : Option Nat
  /-- § 83 Abs 1 Z 1: aus der Eintragung geht nicht unzweideutig hervor, welche Partei gewählt ist. -/
  unklar : Bool
  /-- § 83 Abs 1 Z 6: Nummer des Landeswahlkreises und Buchstabe des Regionalwahlkreises sind eingesetzt und
      erkennbar. -/
  wahlkreisEingesetzt : Bool
  /-- Die bezeichneten Bewerber: ihre Partei, die Liste und die Nummer des Bewerbers. -/
  bewerber : List (Nat × Liste × Nat)

/-- Ergebnis des leeren Stimmzettels. -/
inductive LeerErgebnis where
  | gueltig (partei : Nat)
  /-- Ungültig, mit der Ziffer des § 83 Abs 1; 0 steht für § 81 Abs 1 Z 1 oder 2 (§ 83 Abs 2). -/
  | ungueltig (ziffer : Nat)
  deriving DecidableEq, Repr

/-- § 83 Abs 1 Z 1 bis 5 ohne die Unklarheit der Eintragung: die Partei aus der Eintragung oder aus den Bewerbern. -/
def ohneZ6 (veroeffentlicht : List Nat) (z : LeererZettel) : LeerErgebnis :=
  match z.partei with
  | some p => if veroeffentlicht.contains p then .gueltig p else .ungueltig 2
  | none =>
      match z.bewerber with
      | [] => .ungueltig 3
      | (p, l, _) :: rest =>
          if !(rest.all fun b => b.1 == p) then .ungueltig 1
          else if veroeffentlicht.contains p then .gueltig p
          else if l == Liste.bund && rest.all (fun b => b.2.1 == Liste.bund) then .ungueltig 5 else .ungueltig 4

/-- §§ 82 und 83: `veroeffentlicht`: die Parteien, deren Landeswahlvorschlag in diesem Landeswahlkreis veröffentlicht
    wurde. Ohne eingetragene Partei bestimmen die Bewerber die Partei (§ 82 Abs 3 mit § 78 Abs 2); Z 4 und 5 betreffen
    den Fall, dass ‚nur ein Bewerber‘ bezeichnet ist.
    @key 10001199/p82/abs1
    @key 10001199/p82/abs3
    @key 10001199/p83/abs1 -/
def pruefeLeer (veroeffentlicht : List Nat) (z : LeererZettel) : LeerErgebnis :=
  if !z.amtlich || z.abgerissenUnklar then .ungueltig 0
  else if z.unklar then .ungueltig 1
  else match ohneZ6 veroeffentlicht z with
    | .gueltig p => if z.wahlkreisEingesetzt then .gueltig p else .ungueltig 6
    | r => r

/-- `pruefeLeer` bei der Wahl am Tag `wahltag`; `none` für Wahltage vor 2024. -/
def leererStimmzettel (wahltag : Nat) (veroeffentlicht : List Nat) (z : LeererZettel) : Option LeerErgebnis :=
  if wahltag < inkrafttreten then none else some (pruefeLeer veroeffentlicht z)

/-- § 82 Abs 2: die Vorzugsstimme des Wahlkartenwählers auf der Liste `l` eines gültigen leeren Stimmzettels: genau ein
    Bewerber dieser Liste ist genannt, und er gehört zur gewählten Partei. `none`: keine Vorzugsstimme oder ungültiger Zettel.
    @key 10001199/p82/abs2 -/
def vorzugsstimmeLeer (veroeffentlicht : List Nat) (z : LeererZettel) (l : Liste) : Option Nat :=
  match pruefeLeer veroeffentlicht z with
  | .gueltig p =>
      let namen := ((z.bewerber.filter fun b => b.2.1 == l).map fun b => (b.1, b.2.2)).eraseDups
      if vorzugsstimmeZaehlt (namen.map fun n => n.1 == p) then namen.head?.map (·.2) else none
  | _ => none

/-- Muster: Partei 1 eingetragen, Wahlkreis eingesetzt. -/
def musterLeer : LeererZettel :=
  { amtlich := true, abgerissenUnklar := false, partei := some 1, unklar := false, wahlkreisEingesetzt := true,
    bewerber := [] }

/-- Jeder Grund des § 83 wird erreicht; eine Partei ohne Landeswahlvorschlag im Wahlkreis zählt nicht. -/
theorem leer_jeder_grund :
    pruefeLeer [1] musterLeer = .gueltig 1 ∧ pruefeLeer [2] musterLeer = .ungueltig 2 ∧
    pruefeLeer [1] { musterLeer with amtlich := false } = .ungueltig 0 ∧
    pruefeLeer [1] { musterLeer with unklar := true } = .ungueltig 1 ∧
    pruefeLeer [1] { musterLeer with partei := none } = .ungueltig 3 ∧
    pruefeLeer [1] { musterLeer with partei := none, bewerber := [(2, .region, 1)] } = .ungueltig 4 ∧
    pruefeLeer [1] { musterLeer with partei := none, bewerber := [(2, .bund, 1)] } = .ungueltig 5 ∧
    pruefeLeer [1] { musterLeer with wahlkreisEingesetzt := false } = .ungueltig 6 ∧
    pruefeLeer [2] { musterLeer with wahlkreisEingesetzt := false } = .ungueltig 2 ∧
    pruefeLeer [1] { musterLeer with partei := none, bewerber := [(1, .land, 3), (1, .bund, 2)] } = .gueltig 1 ∧
    pruefeLeer [1, 2] { musterLeer with partei := none, bewerber := [(1, .land, 3), (2, .bund, 1)] } = .ungueltig 1 ∧
    pruefeLeer [1] { musterLeer with partei := none, bewerber := [(2, .bund, 1), (2, .land, 5)] } = .ungueltig 4 := by
  decide

/-- Auf dem leeren Stimmzettel je Liste eine Vorzugsstimme: auf der Bundesliste ein Name (zählt), auf der Landesliste zwei
    (zählt nicht), auf der Regionalliste einer einer anderen Partei (zählt nicht); ohne veröffentlichte Partei gar keine. -/
theorem leer_vorzugsstimmen :
    let z := { musterLeer with bewerber := [(1, .bund, 2), (1, .land, 3), (1, .land, 4), (2, .region, 5)] }
    pruefeLeer [1] z = .gueltig 1 ∧ vorzugsstimmeLeer [1] z .bund = some 2 ∧ vorzugsstimmeLeer [1] z .land = none ∧
    vorzugsstimmeLeer [1] z .region = none ∧ vorzugsstimmeLeer [2] z .bund = none ∧
    vorzugsstimmeLeer [1] { z with wahlkreisEingesetzt := false } .bund = none := by decide

/-- Für jede Partei ohne Landeswahlvorschlag im Wahlkreis: Ihre Eintragung ergibt keine Stimme. -/
theorem ohne_landeswahlvorschlag (v : List Nat) (p : Nat) (h : p ∉ v) (g : Nat) :
    pruefeLeer v { musterLeer with partei := some p } ≠ .gueltig g := by
  simp [pruefeLeer, ohneZ6, musterLeer, h]

example : pruefeLeer [2, 3] { musterLeer with partei := some 1 } ≠ .gueltig 1 :=
  ohne_landeswahlvorschlag [2, 3] 1 (by decide) 1

example : leererStimmzettel (AVG.Fristen.tagNr 2024 9 29) [1] musterLeer = some (.gueltig 1) ∧
    leererStimmzettel (AVG.Fristen.tagNr 2023 12 31) [1] musterLeer = none := by decide

/-! ## Mehrere Stimmzettel und das Kuvert (§ 80, § 81 Abs 2) -/

/-- §§ 80 und 81 Abs 2: die eine Stimme des Kuverts; `none` für Wahltage vor 2024. Gerechnet wie `kuvert` der EuWO
    (gleicher Wortlaut der §§ 64 und 65 Abs 2 EuWO).
    @key 10001199/p80/abs1
    @key 10001199/p81/abs2 -/
def kuvertStimme (wahltag : Nat) (beschriftet : Bool) (l : List EuWO.Stimmzettel.Blatt) :
    Option EuWO.Stimmzettel.Stimme :=
  if wahltag < inkrafttreten then none else some (EuWO.Stimmzettel.kuvert beschriftet l)

/-- Ab 2024: leeres Kuvert und beschriftetes Kuvert sind ungültig, zwei Zettel verschiedener Parteien auch, ein
    zweiter leerer Zettel schadet nicht. -/
theorem nrwo_kuvert_faelle :
    let w := AVG.Fristen.tagNr 2024 9 29
    kuvertStimme w false [] = some .ungueltig ∧ kuvertStimme w true [.gueltig 1] = some .ungueltig ∧
    kuvertStimme w false [.gueltig 1, .gueltig 2] = some .ungueltig ∧
    kuvertStimme w false [.gueltig 1, .leer] = some (.fuer 1) ∧
    kuvertStimme (AVG.Fristen.tagNr 2023 12 31) false [.gueltig 1] = none := by decide

end AustrianLawLean.NRWO.Stimmzettel

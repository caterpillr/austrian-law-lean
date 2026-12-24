import AustrianLawLean.AVG.Fristen

/-!
# Europawahl: gültiger Stimmzettel, Vorzugsstimme, mehrere Stimmzettel (§§ 62 bis 65 EuWO)

Fassung: RIS, geltende Fassungen am 24. Dezember 2026 (Europawahlordnung – EuWO, BGBl. Nr. 117/1996,
Gesetzesnummer 10001436). Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

§ 62 EuWO (`NOR12015716`): „(1) Ein amtlicher Stimmzettel ist gültig ausgefüllt, wenn aus ihm eindeutig zu erkennen
ist, welche Partei der Wähler wählen wollte.“ „(2) Der Stimmzettel ist aber auch dann gültig ausgefüllt, wenn der
Wille des Wählers auf andere Weise, zum Beispiel durch Anhaken, Unterstreichen, sonstige entsprechende Kennzeichnung
einer wahlwerbenden Partei, durch Durchstreichen der übrigen wahlwerbenden Parteien oder durch Bezeichnung
mindestens eines Bewerbers einer Parteiliste eindeutig zu erkennen ist.“

§ 63 EuWO (`NOR40190983`): „(1) Der Wähler kann eine Vorzugsstimme für einen Bewerber der Parteiliste der von ihm
gewählten Partei vergeben.“ „(2) […] Die Eintragung ist gültig, wenn aus ihr eindeutig hervorgeht, welchen
Bewerber der gewählten Partei der Wähler bezeichnen wollte. Dies ist insbesondere dann der Fall, wenn die
Eintragung mindestens den Familiennamen des Bewerbers oder die Reihungsnummer der jeweiligen Parteiliste oder bei
Bewerbern derselben Parteiliste mit gleichen Namen jedenfalls die Reihungsnummer enthält.“ „(3) Die Bezeichnung
eines Bewerbers durch den Wähler gilt als nicht beigesetzt, wenn mehrere Bewerber bezeichnet wurden oder der
Bezeichnete Bewerber einer Partei ist, die der Wähler nicht gewählt hat.“

§ 64 EuWO (`NOR12015718`): „(1) Wenn ein Wahlkuvert mehrere amtliche Stimmzettel enthält, so zählen sie für einen
gültigen, wenn 1. auf allen Stimmzetteln die gleiche Partei bezeichnet wurde oder 2. mindestens ein Stimmzettel
gültig ausgefüllt ist und sich aus der Bezeichnung der übrigen Stimmzettel kein Zweifel über die gewählte Partei
ergibt oder 3. neben dem gültig ausgefüllten amtlichen Stimmzettel die übrigen amtlichen Stimmzettel entweder
unausgefüllt sind oder ihre Gültigkeit gemäß § 65 Abs. 3 nicht beeinträchtigt ist.“

§ 65 EuWO (`NOR40256586`): „(1) Der Stimmzettel ist ungültig, wenn 1. ein anderer als der amtliche Stimmzettel zur
Abgabe der Stimme verwendet wurde oder 2. der Stimmzettel durch Abreißen eines Teiles derart beeinträchtigt wurde,
daß nicht mehr unzweideutig hervorgeht, welche Partei der Wähler wählen wollte, oder 3. keine Partei und auch kein
Bewerber bezeichnet wurde oder 4. zwei oder mehrere Parteien angezeichnet wurden oder 5. eine Liste angezeichnet
wurde, die nur eine Listennummer, aber keine Parteibezeichnung enthält (§ 36 Abs. 5), oder 6. nur ein Bewerber
bezeichnet wurde, der nicht Bewerber der in der gleichen Zeile angeführten Partei ist, oder 7. aus dem vom Wähler
angebrachten Zeichen oder der sonstigen Kennzeichnung nicht unzweideutig hervorgeht, welche Partei er wählen
wollte.“ „(2) Leere oder abgesehen vom Aufdruck gemäß § 50 Abs. 1 beschriftete Wahlkuverts zählen als ungültige
Stimmzettel. Enthält ein Wahlkuvert mehrere Stimmzettel, die auf verschiedene Parteien lauten, so zählen sie, wenn
sich ihre Ungültigkeit nicht schon aus anderen Gründen ergibt, als ein ungültiger Stimmzettel.“ „(3) Worte,
Bemerkungen oder Zeichen, die auf dem amtlichen Stimmzettel außer zur Kennzeichnung der wahlwerbenden Partei oder
der Bezeichnung eines Bewerbers angebracht wurden, beeinträchtigen die Gültigkeit eines Stimmzettels nicht, wenn
sich hierdurch nicht einer der angeführten Ungültigkeitsgründe ergibt. Im Wahlkuvert befindliche Beilagen aller Art
beeinträchtigen die Gültigkeit des amtlichen Stimmzettels nicht.“

## Geltungsbeginn

§ 65 gilt in der heutigen Fassung seit 1. Jänner 2024 (BGBl. I Nr. 130/2023, § 91 Abs 20), § 63 seit 1. April 2017,
die §§ 62 und 64 seit 1996. `stimmzettel` und `kuvertStimme` liefern für Wahltage vor 2024 `none`; `pruefe`,
`vorzugsstimme` und `kuvert` sind die Rechenschritte der heutigen Fassung.

## Lesarten

* Ein Stimmzettel wird als Tatsachenbild eingegeben: die angezeichneten Parteien (jede Art der Kennzeichnung nach
  § 62, auch Durchstreichen aller anderen), die eingetragenen Bewerber je Zeile. Ob ein Zeichen „unzweideutig“ ist
  (§ 65 Abs 1 Z 7), ist eine Eingabe.
* Ist keine Partei angezeichnet, nennen die Einträge aber Bewerber nur einer Partei in deren Zeile, so ist diese
  Partei gewählt (§ 62 Abs 2 letzter Fall). Bewerber verschiedener Parteien ohne Zeichen ergeben keinen
  eindeutigen Willen (Z 7). Nennen die Einträge Bewerber derselben Partei aber nicht alle in deren Zeile
  (auch denselben Bewerber zweimal), und liegt Z 6 nicht vor, ist offen, ob der Wille „eindeutig zu erkennen ist“ (§ 62 Abs 2): eine
  Wertung (`Gueltigkeit.offen`). Ist der Zettel als unklar eingegeben (`zeichenUnklar`), ist er ungültig (Z 7).
* Z 6 („nur ein Bewerber … nicht Bewerber der in der gleichen Zeile angeführten Partei“) wird auf den Fall ohne
  angezeichnete Partei mit genau einem bezeichneten Bewerber in fremder Zeile angewandt.
* Ein Bewerber, der in mehreren Einträgen derselbe ist, zählt einmal (§ 63 Abs 3: „mehrere Bewerber“).
* Ist eine Partei angezeichnet, zählt für die Vorzugsstimme die Partei des bezeichneten Bewerbers, nicht die Zeile,
  in der er steht (§ 63 Abs 3 nennt nur den Bewerber einer nicht gewählten Partei).
* § 64 Abs 1 Z 1 gilt für ein Kuvert mit mehreren Zetteln, wenn alle dieselbe Partei bezeichnen, auch wenn keiner
  gültig ausgefüllt ist. Bezeichnet ein nicht gültiger Zettel neben einem gültigen eine andere Partei, ist das im
  Modell nicht geregelt.
* § 63 Abs 2 nennt hinreichende Fälle („insbesondere“): Fehlen sie, ist die Eindeutigkeit offen, nicht verneint.

## Rechtsprechung

Abgefragt am 24. Dezember 2026 beim VfGH (Norm „EuropawahlO“: 15 Treffer, 8 Entscheidungen) und beim VwGH (Norm
„EuWO“ und „EuropawahlO“: keine Treffer). Zu den §§ 62 bis 65 gibt es darunter
keinen Rechtssatz.

## Befunde

* Eine Vorzugsstimme für einen Bewerber einer nicht gewählten Partei nimmt dem Stimmzettel nicht die Gültigkeit: Er
  zählt für die angezeichnete Partei, nur die Vorzugsstimme entfällt (`fremder_bewerber`).
* Zwei Zeichen für verschiedene Parteien machen den Zettel ungültig, ein Bewerbereintrag dazu rettet ihn nicht
  (`zwei_parteien_ungueltig`).

## Nicht modelliert

* Welche Vorzugsstimme zählt, wenn ein Kuvert mehrere Stimmzettel mit Vorzugsstimmen enthält (§§ 63, 64):
  `kuvert` liefert nur die Partei.
* @nicht-modelliert 10001436/p63/abs2/satz1: Befugnis, Name oder Reihungsnummer einzutragen; die Gültigkeit steht in Satz 2 und 3 (`eintragungEindeutig`).
* @nicht-modelliert 10001436/p64/abs2: Nichtamtliche Stimmzettel neben einem gültigen schaden nicht; sie sind daher nicht Eingabe von `kuvert`.
* @nicht-modelliert 10001436/p65/abs3: Zusätzliche Worte und Beilagen schaden nur, wenn sich ein Ungültigkeitsgrund ergibt: in den Eingaben von `pruefe` enthalten (`zeichenUnklar`), keine eigene Funktion.
* Die Gestaltung des Stimmzettels, § 36 Abs 5 (Listen ohne Parteibezeichnung nur als Eingabe `nurListennummer`), das
  Verfahren der Stimmzettelprüfung (§§ 66, 67).
* Die Form der Eintragung im Einzelnen (Schreibweise, Unleserlichkeit).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 62 bis 65 EuWO | `fremder_bewerber`, `zwei_parteien_ungueltig`, `kuvert_gleiche_partei`

namespace AustrianLawLean.EuWO.Stimmzettel

/-- Ein Eintrag im Vorzugsstimmenfeld: in der Zeile der Partei `zeile` wird der Bewerber `bewerber` der Partei
    `partei` bezeichnet. -/
structure Eintrag where
  zeile : Nat
  partei : Nat
  bewerber : Nat
  deriving DecidableEq, Repr

/-- Die Tatsachen zu einem Stimmzettel. Parteien sind Nummern. -/
structure Zettel where
  amtlich : Bool
  /-- § 65 Abs 1 Z 2: abgerissen, so dass der Wille nicht mehr unzweideutig hervorgeht. -/
  abgerissenUnklar : Bool
  /-- Die angezeichneten Parteien (jede Art der Kennzeichnung, § 62), ohne Doppelte. -/
  angezeichnet : List Nat
  /-- § 65 Abs 1 Z 5: die angezeichnete Liste hat nur eine Listennummer. -/
  nurListennummer : Bool
  /-- § 65 Abs 1 Z 7: aus den Zeichen geht nicht unzweideutig hervor, welche Partei gewählt ist. -/
  zeichenUnklar : Bool
  eintraege : List Eintrag

/-- Muster ohne Vorzugsstimme: ein Kreuz bei Partei 1. -/
def musterZettelOhneEintrag : Zettel :=
  { amtlich := true, abgerissenUnklar := false, angezeichnet := [1], nurListennummer := false,
    zeichenUnklar := false, eintraege := [] }

/-- Eine Liste ohne Doppelte. -/
def verschiedene (l : List (Nat × Nat)) : List (Nat × Nat) :=
  l.foldl (fun acc x => if acc.contains x then acc else acc ++ [x]) []

/-- Die verschiedenen bezeichneten Bewerber (Partei, Bewerber). -/
def bewerber (z : Zettel) : List (Nat × Nat) := verschiedene (z.eintraege.map fun e => (e.partei, e.bewerber))

/-- Das Ergebnis eines einzelnen Stimmzettels. -/
inductive Gueltigkeit where
  /-- Gültig für die Partei. -/
  | gueltig (partei : Nat)
  /-- Ungültig, mit der Ziffer des § 65 Abs 1. -/
  | ungueltig (ziffer : Nat)
  /-- Ob der Wille nach § 62 Abs 2 eindeutig zu erkennen ist, ist eine Wertung. -/
  | offen
  deriving DecidableEq, Repr

/-- § 62 Abs 2: die Partei, die die Bewerbereinträge allein bezeichnen: alle Einträge nennen Bewerber einer
    einzigen Partei und stehen in deren Zeile. -/
def durchBewerber (z : Zettel) : Option Nat :=
  match z.eintraege with
  | [] => none
  | e :: es => if (e :: es).all (fun f => f.partei == e.partei && f.zeile == e.partei) then some e.partei else none

/-- Nennen alle Einträge Bewerber derselben Partei? -/
def einePartei (z : Zettel) : Bool :=
  match z.eintraege with
  | [] => false
  | e :: es => (e :: es).all (fun f => f.partei == e.partei)

/-- §§ 62 und 65 Abs 1: Ist der Stimmzettel gültig, und für welche Partei? Die Gründe in der Reihenfolge des § 65
    Abs 1.
    @key 10001436/p62
    @key 10001436/p65/abs1 -/
def pruefe (z : Zettel) : Gueltigkeit :=
  if !z.amtlich then .ungueltig 1
  else if z.abgerissenUnklar then .ungueltig 2
  else if z.angezeichnet.isEmpty && z.eintraege.isEmpty then .ungueltig 3
  else match z.angezeichnet with
    | p :: q :: _ => if p == q then .ungueltig 7 else .ungueltig 4
    | [p] => if z.nurListennummer then .ungueltig 5 else if z.zeichenUnklar then .ungueltig 7 else .gueltig p
    | [] =>
        if (bewerber z).length == 1 && z.eintraege.all (fun e => e.zeile != e.partei) then .ungueltig 6
        else match durchBewerber z with
          | some p => if z.zeichenUnklar then .ungueltig 7 else .gueltig p
          | none => if einePartei z && !z.zeichenUnklar then .offen
                    else .ungueltig 7

/-- Inkrafttreten der heutigen Fassung des § 65 (§ 91 Abs 20): 1. Jänner 2024, als Tageszahl. -/
def inkrafttreten : Nat := AVG.Fristen.tagNr 2024 1 1

/-- Die Gültigkeit eines Stimmzettels bei der Wahl am Tag `wahltag`; `none` für Wahltage vor 2024. -/
def stimmzettel (wahltag : Nat) (z : Zettel) : Option Gueltigkeit :=
  if wahltag < inkrafttreten then none else some (pruefe z)

example : stimmzettel (AVG.Fristen.tagNr 2024 6 9) musterZettelOhneEintrag = some (.gueltig 1) ∧
    stimmzettel (AVG.Fristen.tagNr 2019 5 26) musterZettelOhneEintrag = none := by decide

/-- § 63 Abs 1 und 3: die Vorzugsstimme eines gültigen Zettels: genau ein bezeichneter Bewerber und er gehört der
    gewählten Partei an; sonst keine. Bei offener Gültigkeit (`Gueltigkeit.offen`) ebenfalls `none`: Das sagt dann
    nicht, dass keine Vorzugsstimme zählt.
    @key 10001436/p63/abs1
    @key 10001436/p63/abs3 -/
def vorzugsstimme (z : Zettel) : Option (Nat × Nat) :=
  match pruefe z, bewerber z with
  | .gueltig p, [(q, b)] => if p == q then some (q, b) else none
  | _, _ => none

/-- § 63 Abs 2 Satz 2 und 3: Ist die Eintragung eindeutig? Hinreichend sind die Reihungsnummer oder der Familienname
    ohne Namensgleichheit. Sonst, auch beim bloßen Familiennamen bei gleichen Namen, gibt die Funktion `none`: Der
    Text nennt nur hinreichende Fälle.
    @key 10001436/p63/abs2/satz2-3 -/
def eintragungEindeutig (familienname reihungsnummer namensgleich : Bool) : Option Bool :=
  if reihungsnummer then some true
  else if familienname && !namensgleich then some true
  else none

example : eintragungEindeutig true false false = some true ∧ eintragungEindeutig true false true = none ∧
    eintragungEindeutig false true true = some true ∧ eintragungEindeutig false false false = none := by decide

/-- Muster: ein Kreuz bei Partei 1, Bewerber 2 der Partei 1 eingetragen. -/
def musterZettel : Zettel :=
  { amtlich := true, abgerissenUnklar := false, angezeichnet := [1], nurListennummer := false,
    zeichenUnklar := false, eintraege := [⟨1, 1, 2⟩] }

/-- Jeder Ausgang kommt vor. -/
theorem stimmzettel_jeder_grund :
    pruefe musterZettel = .gueltig 1 ∧
    pruefe { musterZettel with amtlich := false } = .ungueltig 1 ∧
    pruefe { musterZettel with abgerissenUnklar := true } = .ungueltig 2 ∧
    pruefe { musterZettel with angezeichnet := [], eintraege := [] } = .ungueltig 3 ∧
    pruefe { musterZettel with angezeichnet := [1, 2] } = .ungueltig 4 ∧
    pruefe { musterZettel with nurListennummer := true } = .ungueltig 5 ∧
    pruefe { musterZettel with angezeichnet := [], eintraege := [⟨1, 2, 2⟩] } = .ungueltig 6 ∧
    pruefe { musterZettel with zeichenUnklar := true } = .ungueltig 7 ∧
    pruefe { musterZettel with angezeichnet := [], eintraege := [⟨1, 1, 2⟩, ⟨2, 2, 3⟩] } = .ungueltig 7 ∧
    pruefe { musterZettel with angezeichnet := [] } = .gueltig 1 ∧
    pruefe { musterZettel with angezeichnet := [], eintraege := [⟨1, 1, 2⟩, ⟨2, 1, 2⟩] } = .offen ∧
    pruefe { musterZettel with angezeichnet := [], eintraege := [⟨1, 1, 2⟩, ⟨2, 1, 3⟩] } = .offen ∧
    pruefe { musterZettel with angezeichnet := [], zeichenUnklar := true, eintraege := [⟨1, 1, 2⟩, ⟨2, 1, 2⟩] } = .ungueltig 7 ∧
    pruefe { musterZettel with angezeichnet := [], eintraege := [⟨2, 1, 2⟩, ⟨2, 1, 3⟩] } = .offen := by decide

/-- Doppelt angezeichnete Partei (unmögliche Eingabe) und ein als unklar eingegebener Zettel ohne Kreuz: ungültig nach Z 7. -/
example : pruefe { musterZettel with angezeichnet := [1, 1] } = .ungueltig 7 ∧
    pruefe { musterZettel with angezeichnet := [], zeichenUnklar := true } = .ungueltig 7 := by decide

/-- § 63 Abs 3: Ein Kreuz für Partei 1 und ein Bewerber der Partei 2: gültig für Partei 1, ohne Vorzugsstimme. -/
theorem fremder_bewerber :
    pruefe { musterZettel with eintraege := [⟨2, 2, 5⟩] } = .gueltig 1 ∧
    vorzugsstimme { musterZettel with eintraege := [⟨2, 2, 5⟩] } = none ∧
    vorzugsstimme musterZettel = some (1, 2) ∧
    vorzugsstimme { musterZettel with eintraege := [⟨1, 1, 2⟩, ⟨1, 1, 3⟩] } = none ∧
    vorzugsstimme { musterZettel with eintraege := [⟨1, 1, 2⟩, ⟨1, 1, 2⟩] } = some (1, 2) := by decide

/-- Für jeden amtlichen, unversehrten Zettel mit Zeichen für zwei verschiedene Parteien: ungültig nach Z 4, gleich
    was eingetragen ist, und ohne Vorzugsstimme. -/
theorem zwei_parteien_ungueltig (z : Zettel) (p q : Nat) (r : List Nat) (ha : z.amtlich = true)
    (hb : z.abgerissenUnklar = false) (hz : z.angezeichnet = p :: q :: r) (hpq : p ≠ q) :
    pruefe z = .ungueltig 4 ∧ vorzugsstimme z = none := by
  have h : pruefe z = .ungueltig 4 := by
    unfold pruefe
    simp [ha, hb, hz, hpq]
  exact ⟨h, by simp [vorzugsstimme, h]⟩

/-! ## Mehrere Stimmzettel in einem Kuvert (§ 64, § 65 Abs 2 und 3) -/

/-- Ein amtlicher Zettel im Kuvert, so wie er für § 64 zählt. -/
inductive Blatt where
  /-- Gültig für die Partei. -/
  | gueltig (partei : Nat)
  /-- Unausgefüllt. -/
  | leer
  /-- Nicht gültig ausgefüllt. `bezeichnet`: die Partei, die auf ihm bezeichnet ist (`none`: keine oder keine
      eindeutige); `zweifel`: aus seiner Bezeichnung ergibt sich Zweifel über die gewählte Partei. -/
  | sonst (bezeichnet : Option Nat) (zweifel : Bool)
  deriving DecidableEq, Repr

/-- Was aus dem Kuvert gezählt wird. -/
inductive Stimme where
  | fuer (partei : Nat)
  | ungueltig
  /-- § 64 gibt für dieses Kuvert keine Antwort. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- Die Parteien der gültigen Zettel. -/
def parteien (l : List Blatt) : List Nat :=
  l.filterMap fun b => match b with
    | .gueltig p => some p
    | _ => none

/-- § 64 Abs 1 Z 1: die Partei, die auf dem Zettel bezeichnet ist. -/
def bezeichnet : Blatt → Option Nat
  | .gueltig p => some p
  | .leer => none
  | .sonst p _ => p

/-- § 64 Abs 1 Z 1: die Partei, die auf allen Zetteln eines Kuverts mit mehreren Zetteln bezeichnet ist. -/
def alleGleich : List Blatt → Option Nat
  | a :: b :: r =>
      match bezeichnet a with
      | some p => if (b :: r).all (fun x => bezeichnet x == some p) then some p else none
      | none => none
  | _ => none

/-- Weckt der Zettel Zweifel an der Partei `p`: nach der Eingabe, oder weil er eine andere Partei bezeichnet. -/
def weckt (p : Nat) : Blatt → Bool
  | .sonst q zweifel => zweifel || (q != none && q != some p)
  | _ => false

/-- §§ 64 und 65 Abs 2: die eine Stimme des Kuverts. `beschriftet`: das Wahlkuvert ist abgesehen vom Aufdruck gemäß
    § 50 Abs 1 beschriftet; dann ist die Stimme ungültig. Ein leeres Kuvert ist eine ungültige Stimme; gültige Zettel
    für verschiedene Parteien zählen als eine ungültige (§ 65 Abs 2 Satz 2); mehrere Zettel, die alle dieselbe Partei
    bezeichnen, zählen für sie (§ 64 Abs 1 Z 1); gültige Zettel derselben Partei zählen für sie, wenn kein anderer
    Zettel Zweifel weckt (Z 2 und 3); weckt einer Zweifel, sagt § 64 dazu nichts; sonst ist die Stimme ungültig. Nichtamtliche Zettel neben einem gültigen schaden
    nicht (§ 64 Abs 2) und sind daher nicht Eingabe.
    @key 10001436/p64/abs1
    @key 10001436/p65/abs2 -/
def kuvert (beschriftet : Bool) (l : List Blatt) : Stimme :=
  if beschriftet then .ungueltig
  else match alleGleich l with
  | some p => .fuer p
  | none => match parteien l with
    | [] => .ungueltig
    | p :: ps =>
        if !ps.all (· == p) then .ungueltig
        else if l.any (weckt p) then .nichtGeregelt
        else .fuer p

/-- Das Kuvert bei der Wahl am Tag `wahltag`; `none` für Wahltage vor 2024. -/
def kuvertStimme (wahltag : Nat) (beschriftet : Bool) (l : List Blatt) : Option Stimme :=
  if wahltag < inkrafttreten then none else some (kuvert beschriftet l)

example : kuvertStimme (AVG.Fristen.tagNr 2024 6 9) false [.gueltig 1] = some (.fuer 1) ∧
    kuvertStimme (AVG.Fristen.tagNr 2023 12 31) false [.gueltig 1] = none := by decide

/-- Für jeden Inhalt: Ein beschriftetes Wahlkuvert ist eine ungültige Stimme (§ 65 Abs 2 Satz 1). -/
theorem kuvert_beschriftet (l : List Blatt) : kuvert true l = .ungueltig := rfl

example : kuvert true [.gueltig 1] = .ungueltig ∧ kuvert false [.gueltig 1] = .fuer 1 := by decide

/-- Jeder Ausgang: ein gültiger Zettel; zwei gleiche; verschiedene Parteien; leeres Kuvert; nur ein leerer Zettel;
    gültiger mit unausgefülltem; gültiger mit einem zweifelhaften. -/
theorem kuvert_faelle :
    kuvert false [.gueltig 1] = .fuer 1 ∧ kuvert false [.gueltig 1, .gueltig 1] = .fuer 1 ∧
    kuvert false [.gueltig 1, .gueltig 2] = .ungueltig ∧ kuvert false [] = .ungueltig ∧ kuvert false [.leer] = .ungueltig ∧
    kuvert false [.gueltig 1, .leer] = .fuer 1 ∧ kuvert false [.gueltig 1, .sonst none false] = .fuer 1 ∧
    kuvert false [.gueltig 1, .sonst none true] = .nichtGeregelt ∧
    kuvert false [.gueltig 1, .sonst (some 2) false] = .nichtGeregelt ∧
    kuvert false [.gueltig 1, .sonst (some 1) true] = .fuer 1 ∧
    kuvert false [.sonst (some 1) false, .sonst (some 1) false] = .fuer 1 ∧
    kuvert false [.sonst (some 1) false, .sonst (some 2) false] = .ungueltig ∧
    kuvert false [.sonst (some 1) false, .leer] = .ungueltig ∧
    kuvert false [.sonst (some 1) false] = .ungueltig := by decide

/-- Ein nicht gültiger Zettel, der dieselbe Partei bezeichnet, weckt ohne Zweifel keinen Zweifel. -/
example : kuvert false [.gueltig 1, .sonst (some 1) false, .leer] = .fuer 1 := by decide

/-- Für jede Zahl gleicher gültiger Zettel: eine Stimme für die Partei. -/
theorem kuvert_gleiche_partei (p n : Nat) : kuvert false (List.replicate (n + 1) (.gueltig p)) = .fuer p := by
  cases n with
  | zero => rfl
  | succ k =>
      have ha : alleGleich (List.replicate (k + 1 + 1) (.gueltig p)) = some p := by
        simp [List.replicate_succ, alleGleich, bezeichnet]
      simp [kuvert, ha]

end AustrianLawLean.EuWO.Stimmzettel

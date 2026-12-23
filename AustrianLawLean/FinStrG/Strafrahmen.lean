import AustrianLawLean.FinStrG.Tatbestand
import AustrianLawLean.FinStrG.Zustaendigkeit

/-!
# Strafrahmen (§§ 15, 16, 21, 23, 33 Abs 5, 34 Abs 3, 39, 49, 51 FinStrG)

Fassung: RIS, geltende Fassung am 23. Dezember 2026, CC BY 4.0. FinStrG § 15 (`NOR40123208`), § 16
(`NOR40093319`), § 21 (`NOR40123210`), § 23 (`NOR40216012`), § 33 (`NOR40273559`), § 34 (`NOR40273560`),
§ 39 (`NOR40216016`), § 49 (`NOR40123233`), § 51 (`NOR40173953`).

Zitate:
* **§ 33 Abs 5 FinStrG:** „Die Abgabenhinterziehung wird mit einer Geldstrafe bis zum Zweifachen des für den
  Strafrahmen maßgeblichen Verkürzungsbetrages (der ungerechtfertigten Abgabengutschrift) geahndet.“ und
  „Der maßgebliche Verkürzungsbetrag umfasst nur jene Abgabenbeträge (ungerechtfertigte Gutschriften), deren
  Verkürzung im Zusammenhang mit den Unrichtigkeiten bewirkt wurde, auf die sich der Vorsatz des Täters
  bezieht“ und „Neben der Geldstrafe ist nach Maßgabe des § 15 auf Freiheitsstrafe bis zu vier Jahren zu
  erkennen.“
* **§ 34 Abs 3 FinStrG:** „Die grob fahrlässige Abgabenverkürzung wird mit einer Geldstrafe bis zum Einfachen
  des maßgeblichen Verkürzungsbetrages (der ungerechtfertigten Abgabengutschrift) geahndet. § 33 Abs. 5
  zweiter und dritter Satz sind sinngemäß anzuwenden.“
* **§ 39 Abs 3 FinStrG:** „(a) Wer einen Abgabenbetrug begeht, ist mit Freiheitsstrafe bis zu fünf Jahren zu
  bestrafen. Neben einer vier Jahre nicht übersteigenden Freiheitsstrafe kann eine Geldstrafe bis zu 1,5
  Millionen Euro verhängt werden. Verbände sind mit einer Verbandsgeldbuße bis zu fünf Millionen Euro zu
  bestrafen. (b) Wer einen Abgabenbetrug mit einem 500 000 Euro übersteigenden strafbestimmenden Wertbetrag
  begeht, ist mit Freiheitsstrafe von einem bis zu zehn Jahren zu bestrafen. Neben einer acht Jahre nicht
  übersteigenden Freiheitsstrafe kann eine Geldstrafe bis zu 2,5 Millionen Euro verhängt werden. Verbände
  sind mit einer Verbandsgeldbuße bis zu acht Millionen Euro zu bestrafen.“
* **§ 49 Abs 2 FinStrG:** „Die Finanzordnungswidrigkeit wird mit einer Geldstrafe geahndet, deren Höchstmaß
  die Hälfte des nicht oder verspätet entrichteten oder abgeführten Abgabenbetrages oder der geltend
  gemachten Abgabengutschrift beträgt.“
* **§ 51 Abs 2 FinStrG:** „Die Finanzordnungswidrigkeit wird mit einer Geldstrafe bis zu 5 000 Euro
  geahndet.“
* **§ 15 Abs 1 bis 3 FinStrG:** „Die Freiheitsstrafe beträgt mindestens einen Tag. Über Jugendliche (§ 7 Abs.
  3) darf eine Freiheitsstrafe nicht verhängt werden.“ „Bei Finanzvergehen, die nicht mit einer zwingend zu
  verhängenden Freiheitsstrafe bedroht sind, darf auf eine solche nur erkannt werden, wenn es ihrer bedarf,
  um den Täter von weiteren Finanzvergehen abzuhalten oder der Begehung von Finanzvergehen durch andere
  entgegenzuwirken.“ „Bei Finanzvergehen, deren Ahndung nicht dem Gericht vorbehalten ist, darf eine
  Freiheitsstrafe nur in den Fällen des § 58 Abs. 2 lit. a verhängt werden; sie darf das Höchstmaß von drei
  Monaten nicht übersteigen.“
* **§ 16 FinStrG:** „Die Mindestgeldstrafe beträgt 20 Euro.“
* **§ 21 Abs 2 Satz 1 und 3 FinStrG:** „Die einheitliche Geld- oder Freiheitsstrafe ist jeweils nach der Strafdrohung zu bestimmen, welche die
  höchste Strafe androht.“ „Hängen die zusammentreffenden Strafdrohungen von Wertbeträgen ab, so ist
  für die einheitliche Geldstrafe die Summe dieser Strafdrohungen maßgebend.“
* **§ 23 Abs 4 FinStrG:** „Bei Finanzvergehen, deren Strafdrohung sich nach einem Wertbetrag richtet, hat die
  Bemessung der Geldstrafe mit mindestens einem Zehntel des Höchstmaßes der angedrohten Geldstrafe zu
  erfolgen. Die Bemessung einer diesen Betrag unterschreitenden Geldstrafe aus besonderen Gründen ist
  zulässig, wenn die Ahndung der Finanzvergehen nicht dem Gericht obliegt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen wie in `FinStrG/Tatbestand.lean` und `FinStrG/Zustaendigkeit.lean` (`ris.py judikatur "FinStrG §33"`
bei Vwgh und Justiz). Für den Strafrahmen wird nur Wortlaut umgesetzt.
* **OGH RS0086282** (Auslegung zu § 33 Abs 5 und § 23 Abs 2): »Ein Zurückbleiben des Tätervorsatzes hinter der
  objektiven Höhe des Verkürzungsbetrages kann nur beim Abwägen der Strafzumessungs-Schuld innerhalb des
  Strafrahmens (§ 23 Abs 2 FinStrG in Verbindung mit § 32 Abs 3 StGB) Berücksichtigung finden«. Das betrifft die
  Gerichtsgrenze (`FinStrG/Zustaendigkeit.lean`); der Wortlaut des § 33 Abs 5 Satz 3 (Vorsatz bezieht sich auf die
  Unrichtigkeiten) wird in `wertbetrag` umgesetzt. Wie beides zusammenpasst, sagt die Fundstelle nicht (offen).
* **OGH RS0087393:** Fällt ein Vergehen »nur wegen eines Zusammenhanges (§ 53 Abs 3 und Abs 4 FinStrG) in die gerichtliche Zuständigkeit, so bewirkt
  diese Kompetenzverschiebung keine Veränderung der Strafdrohung« (`freiheitsstrafeHoechstMonate`).

## Befunde

* **Hinterziehung doppelt so teuer wie grobe Fahrlässigkeit (`hinterziehung_doppelt`):** Für denselben
  Verkürzungsbetrag ist die Höchststrafe bei Abgabenhinterziehung das Zweifache, bei grob fahrlässiger Verkürzung
  das Einfache.
* **Mindeststrafe ein Zehntel (`gericht_nie_unter_zehntel`):** Beim Gericht darf die Geldstrafe nie unter einem Zehntel
  des Höchstmaßes liegen; die Finanzstrafbehörde darf nur aus besonderen Gründen darunter bleiben
  (`behoerde_darf_unterschreiten`, `gericht_nie_unter_zehntel`). Für 100 000 Euro Verkürzung sind das beim
  Gericht mindestens 20 000 Euro (Höchstmaß 200 000 Euro, `zehntel_beispiel`). Bei Verkürzungsbeträgen unter 100
  Euro ist das Zehntel des Höchstmaßes kleiner als die Mindestgeldstrafe von 20 Euro; das Modell nimmt dann den
  größeren Wert, das Gesetz sagt dazu nichts (Lesart).
* **Freiheitsstrafe nur beim Gericht oder beim Spruchsenat wegen des Wertbetrags (`freiheitsstrafe_organ`):**
  Die Finanzstrafbehörde ohne Spruchsenat und der Spruchsenat auf Antrag können keine Freiheitsstrafe
  verhängen; der Spruchsenat wegen des Wertbetrags höchstens drei Monate (§ 15 Abs 3), das Gericht bei
  Abgabenhinterziehung bis zu vier Jahre.
* **Nur der vom Vorsatz erfasste Betrag zählt (`wertbetrag_vorsatz`, `wertbetrag_monoton`):** Der strafbestimmende
  Wertbetrag zählt nur die Posten, auf die sich der Vorsatz bezieht (§ 33 Abs 5 Satz 3); ein weiterer Posten macht
  ihn nie kleiner.
* **Zusammentreffen (`zusammentreffen_faelle`, `zusammentreffen_nie_unter_einzelnem`):** Summiert werden nur Drohungen, die von
  Wertbeträgen abhängen (§ 21 Abs 2 Satz 3); sonst gilt die höchste (Satz 1). Steht das Höchstmaß fest, ist es nie kleiner als eine
  Einzeldrohung. Trifft eine feste Drohung mit wertabhängigen zusammen, gilt die höchste Einzeldrohung, solange die Summe
  der wertabhängigen nicht darüber liegt. Liegt sie darüber (mehrere Hinterziehungen neben einer Ordnungswidrigkeit), ist
  das Höchstmaß offen (`none`): Lesart Summe, Gegenlesart höchste Einzeldrohung, weil nicht alle Drohungen von Wertbeträgen
  abhängen.
* **Abgabenbetrug (`abgabenbetrug_nur_gericht`, `abgabenbetrug_geldstrafe_nur_neben_kurzer_freiheitsstrafe`):**
  Immer Freiheitsstrafe; die Geldstrafe kann nur neben einer Freiheitsstrafe bis vier Jahre (ab 500 000 Euro bis acht
  Jahre) verhängt werden.

**Annahmen:** Beträge in Cent, Höchstmaß „Hälfte“ (§ 49 Abs 2) abgerundet. Der „maßgebliche Verkürzungsbetrag“
ist der Wertbetrag der Posten, auf die sich Vorsatz (bei § 33) bzw. grobe Fahrlässigkeit (bei § 34) bezieht;
Freiheitsstrafen in ganzen Monaten (das Mindestmaß von einem Tag nach § 15 Abs 1 ist nicht modelliert; im
Modell steht 0 für „mindestens ein Tag“).

## Nicht modelliert

* In eigenen Modulen: Ersatzfreiheitsstrafe und bedingte Nachsicht (`Strafarten`), Verfall und Wertersatz (`Verfall`), Strafbemessung und
  Haftanrechnung (`Bemessung`), Zusatzstrafe und StGB-Delikte (`Zusammentreffen`).
* Jugendliche (§ 15 Abs 1 Satz 2: im Modell ein Parameter), die Strafdrohungen vor dem 23. Juli 2019 (bei § 33 bis dahin zwei Jahre), der Tarif bei
  zu Unrecht erklärten Verlusten (§ 33 Abs 5 Satz 2: der Wertbetrag ist dort eine Eingabe), Schmuggel und
  Hehlerei (§§ 35 bis 38a).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 15, 16, 21, 23, 33 Abs 5, 34 Abs 3, 39 Abs 3, 49 Abs 2, 51 Abs 2 FinStrG, OGH RS0086282, RS0087393 | `wertbetrag_monoton`, `gericht_nie_unter_zehntel`, `freiheitsstrafe_organ`, `zusammentreffen_nie_unter_einzelnem`

namespace AustrianLawLean.FinStrG.Strafrahmen

open Tatbestand (Schuldform)
open Zustaendigkeit (Organ)

/-- Die Delikte, deren Strafrahmen das Modell kennt. -/
inductive Delikt where
  /-- § 33 Abs 5: Abgabenhinterziehung. -/
  | hinterziehung
  /-- § 34 Abs 3: grob fahrlässige Abgabenverkürzung. -/
  | grobFahrlaessigeVerkuerzung
  /-- § 49 Abs 2: Finanzordnungswidrigkeit der verspäteten Entrichtung (wertabhängig). -/
  | finanzordnungswidrigkeit49
  /-- § 51 Abs 2: Finanzordnungswidrigkeit der Pflichtverletzung (fester Höchstbetrag). -/
  | finanzordnungswidrigkeit51
  /-- § 39 Abs 3: Abgabenbetrug; `ueber500k`: strafbestimmender Wertbetrag über 500 000 Euro (Abs 3 lit b). -/
  | abgabenbetrug (ueber500k : Bool)
  deriving DecidableEq, Repr

/-- Hängt die Strafdrohung von einem Wertbetrag ab (§ 23 Abs 4)? -/
def Delikt.wertabhaengig : Delikt → Bool
  | .hinterziehung => true
  | .grobFahrlaessigeVerkuerzung => true
  | .finanzordnungswidrigkeit49 => true
  | .finanzordnungswidrigkeit51 => false
  | .abgabenbetrug _ => false

/-! ## Der strafbestimmende Wertbetrag (§ 33 Abs 5 Satz 3) -/

/-- Ein Verkürzungsposten: Betrag in Cent und die Schuldform, mit der der Täter die Unrichtigkeit
    verwirklichte, aus der er folgt. -/
structure Posten where
  /-- Verkürzungsbetrag in Cent. -/
  betragCent : Nat
  /-- Schuldform zu dieser Unrichtigkeit. -/
  schuld : Schuldform
  deriving DecidableEq, Repr

/-- Gehört ein Posten mit dieser Schuldform zum Wertbetrag des Delikts? Bei Hinterziehung und § 49:
    Vorsatz; bei § 34: grobe Fahrlässigkeit (§ 34 Abs 3 mit § 33 Abs 5 Satz 3 sinngemäß). -/
def Delikt.erfasst : Delikt → Schuldform → Bool
  | .hinterziehung, s => s.istVorsatz
  | .finanzordnungswidrigkeit49, s => s.istVorsatz
  | .grobFahrlaessigeVerkuerzung, s => decide (s = .grobFahrlaessig)
  | _, _ => false

/-- Summe der Beträge einer Postenliste. -/
def summe : List Posten → Nat
  | [] => 0
  | p :: ps => p.betragCent + summe ps

/-- § 33 Abs 5 Satz 3 (und § 34 Abs 3 Satz 2): Der maßgebliche Verkürzungsbetrag umfasst nur die Posten, auf
    die sich der Vorsatz bzw. die grobe Fahrlässigkeit bezieht. -/
def wertbetrag (d : Delikt) (ps : List Posten) : Nat :=
  summe (ps.filter fun p => d.erfasst p.schuld)

/-- Befund: Ein zusätzlicher Posten macht den strafbestimmenden Wertbetrag nie kleiner. -/
theorem wertbetrag_monoton (d : Delikt) (p : Posten) (ps : List Posten) :
    wertbetrag d ps ≤ wertbetrag d (p :: ps) := by
  simp only [wertbetrag, List.filter_cons]
  split <;> simp [summe] <;> omega

/-- Befund (§ 33 Abs 5 Satz 3): Ein nur leicht fahrlässig verursachter Posten erhöht den Wertbetrag der
    Abgabenhinterziehung nicht; ein vorsätzlicher schon. -/
theorem wertbetrag_vorsatz (b : Nat) (ps : List Posten) :
    wertbetrag .hinterziehung ({ betragCent := b, schuld := .leichtFahrlaessig } :: ps)
      = wertbetrag .hinterziehung ps ∧
    wertbetrag .hinterziehung ({ betragCent := b, schuld := .vorsatz } :: ps)
      = b + wertbetrag .hinterziehung ps := by
  simp [wertbetrag, Delikt.erfasst, Schuldform.istVorsatz, summe]

/-! ## Geldstrafe -/

/-- Höchstmaß der Geldstrafe in Cent bei Verkürzungsbetrag (Wertbetrag) `w` in Cent: § 33 Abs 5 (das
    Zweifache), § 34 Abs 3 (das Einfache), § 49 Abs 2 (die Hälfte, abgerundet), § 51 Abs 2 (5 000 Euro),
    § 39 Abs 3 (Geldstrafe neben der Freiheitsstrafe bis 1,5 bzw. 2,5 Millionen Euro). -/
def geldstrafeHoechstCent : Delikt → Nat → Nat
  | .hinterziehung, w => 2 * w
  | .grobFahrlaessigeVerkuerzung, w => w
  | .finanzordnungswidrigkeit49, w => w / 2
  | .finanzordnungswidrigkeit51, _ => 500000
  | .abgabenbetrug false, _ => 150000000
  | .abgabenbetrug true, _ => 250000000

/-- § 16 FinStrG: Mindestgeldstrafe 20 Euro (2 000 Cent). -/
def mindestgeldstrafeCent : Nat := 2000

/-- § 23 Abs 4 mit § 16: Mindestgeldstrafe. Bei wertabhängiger Strafdrohung ein Zehntel des Höchstmaßes
    (beim Gericht immer; sonst nur, wenn keine besonderen Gründe für ein Unterschreiten vorliegen), nie
    weniger als 20 Euro. „mindestens einem Zehntel“: auf den nächsten Cent aufgerundet. Geltendes Recht (seit 1. Jänner 2011 und
    29. Dezember 2007); für frühere Fassungen `Bemessung.mindestAm`. -/
def geldstrafeMindestCent (d : Delikt) (w : Nat) (gericht besondereGruende : Bool) : Nat :=
  if d.wertabhaengig && (gericht || !besondereGruende) then
    max mindestgeldstrafeCent ((geldstrafeHoechstCent d w + 9) / 10)
  else mindestgeldstrafeCent

/-- Ist eine Geldstrafe von `betragCent` im Rahmen? -/
def geldstrafeImRahmen (d : Delikt) (w : Nat) (gericht besondereGruende : Bool) (betragCent : Nat) : Bool :=
  decide (geldstrafeMindestCent d w gericht besondereGruende ≤ betragCent) &&
  decide (betragCent ≤ geldstrafeHoechstCent d w)

/-- Befund: Dieselbe Verkürzung ist bei Abgabenhinterziehung mit dem Zweifachen, bei grober Fahrlässigkeit
    nur mit dem Einfachen bedroht; nie umgekehrt. -/
theorem hinterziehung_doppelt (w : Nat) :
    geldstrafeHoechstCent .hinterziehung w = 2 * geldstrafeHoechstCent .grobFahrlaessigeVerkuerzung w ∧
    geldstrafeHoechstCent .grobFahrlaessigeVerkuerzung w ≤ geldstrafeHoechstCent .hinterziehung w := by
  constructor <;> simp [geldstrafeHoechstCent] <;> omega

/-- Befund (§ 23 Abs 4 Satz 1): Beim Gericht liegt die Geldstrafe bei wertabhängiger Drohung nie unter
    einem Zehntel des Höchstmaßes. -/
theorem gericht_nie_unter_zehntel (d : Delikt) (w : Nat) (bg : Bool) (hd : d.wertabhaengig = true) :
    geldstrafeHoechstCent d w ≤ 10 * geldstrafeMindestCent d w true bg := by
  have h : (d.wertabhaengig && (true || !bg)) = true := by simp [hd]
  simp only [geldstrafeMindestCent, h, ite_true]
  omega

/-- Befund (§ 23 Abs 4 Satz 2): Die Finanzstrafbehörde darf aus besonderen Gründen bis auf die
    Mindestgeldstrafe von 20 Euro hinuntergehen, das Gericht nie. Bei 100 000 Euro Verkürzung (Höchstmaß
    200 000 Euro) liegt die Untergrenze beim Gericht bei 20 000 Euro. -/
theorem behoerde_darf_unterschreiten :
    geldstrafeMindestCent .hinterziehung 10000000 false true = mindestgeldstrafeCent ∧
    geldstrafeMindestCent .hinterziehung 10000000 false false = 2000000 ∧
    geldstrafeMindestCent .hinterziehung 10000000 true true = 2000000 := by
  decide

/-- Befund: Zehntel des Höchstmaßes bei 100 000 Euro Verkürzung: Höchstmaß 200 000 Euro, Untergrenze
    20 000 Euro; bei der Hälfte (§ 49) 50 000 Euro bzw. 5 000 Euro. -/
theorem zehntel_beispiel :
    geldstrafeHoechstCent .hinterziehung 10000000 = 20000000 ∧
    geldstrafeMindestCent .hinterziehung 10000000 true false = 2000000 ∧
    geldstrafeHoechstCent .finanzordnungswidrigkeit49 10000000 = 5000000 ∧
    geldstrafeMindestCent .finanzordnungswidrigkeit49 10000000 true false = 500000 := by
  decide

/-- Befund: Die Untergrenze liegt nie über dem Höchstmaß, sobald das Höchstmaß mindestens die
    Mindestgeldstrafe erreicht (bei Beträgen darunter widersprechen sich § 16 und § 33 Abs 5; siehe
    Kopf). -/
theorem mindest_nie_ueber_hoechst (d : Delikt) (w : Nat) (g b : Bool)
    (h : mindestgeldstrafeCent ≤ geldstrafeHoechstCent d w) :
    geldstrafeMindestCent d w g b ≤ geldstrafeHoechstCent d w := by
  unfold geldstrafeMindestCent
  split
  · simp only [Nat.max_le]
    omega
  · exact h

/-- Summe der Höchstmaße aller Drohungen, die von Wertbeträgen abhängen. Eine Drohung ist hier das Paar aus „hängt vom Wertbetrag ab“ und Höchstmaß in Cent. -/
def summeWertabhaengig (ds : List (Bool × Nat)) : Nat := ((ds.filter (·.1)).map (·.2)).sum

/-- Das größte Höchstmaß der Drohungen mit festem Betrag; ohne solche 0. -/
def groessteFeste (ds : List (Bool × Nat)) : Nat := ((ds.filter (!·.1)).map (·.2)).foldr max 0

/-- Das größte Höchstmaß unter allen Drohungen. -/
def groessteEinzelne (ds : List (Bool × Nat)) : Nat := (ds.map (·.2)).foldr max 0

/-- § 21 Abs 2 Satz 1 und 3: Höchstmaß der einheitlichen Geldstrafe. Hängen alle Drohungen von Wertbeträgen ab, ihre Summe; hängt keine davon ab, die höchste. Treffen beide Arten zusammen, gibt es zwei Lesarten: (a) Die wertabhängigen werden summiert, und es
    gilt die höhere von Summe und fester Drohung. (b) Satz 3 gilt nur, wenn alle Drohungen von Wertbeträgen abhängen; dann gilt die höchste Einzeldrohung (Satz 1). Führen beide zum selben Betrag, ist er das Ergebnis, sonst `none`. -/
def einheitlichHoechst (ds : List (Bool × Nat)) : Option Nat :=
  if ds.any (!·.1) then (if max (groessteFeste ds) (summeWertabhaengig ds) = groessteEinzelne ds then some (groessteEinzelne ds) else none) else some (summeWertabhaengig ds)

/-- § 21 Abs 2 Satz 1 und 3: Höchstmaß der einheitlichen Geldstrafe für mehrere Vergehen (Delikt und Wertbetrag je Tat). `none`: nicht entschieden (siehe `einheitlichHoechst`). -/
def zusammentreffenHoechstCent (ds : List (Delikt × Nat)) : Option Nat := einheitlichHoechst (ds.map fun x => (x.1.wertabhaengig, geldstrafeHoechstCent x.1 x.2))

/-- Zusammentreffen: zwei Hinterziehungen werden summiert, zwei Pflichtverletzungen nach § 51 nicht; neben einer einzigen Hinterziehung gilt die höhere der beiden Drohungen. Neben zwei Hinterziehungen bleibt es offen, wenn ihre Summe über jeder Einzeldrohung liegt (Summe oder höchste Einzeldrohung). -/
theorem zusammentreffen_faelle :
    zusammentreffenHoechstCent [(.hinterziehung, 10000000), (.grobFahrlaessigeVerkuerzung, 5000000)] = some 25000000 ∧
    zusammentreffenHoechstCent [(.finanzordnungswidrigkeit51, 0), (.finanzordnungswidrigkeit51, 0)] = some 500000 ∧
    zusammentreffenHoechstCent [(.hinterziehung, 10000000), (.finanzordnungswidrigkeit51, 0)] = some 20000000 ∧
    zusammentreffenHoechstCent [(.hinterziehung, 100000), (.finanzordnungswidrigkeit51, 0)] = some 500000 ∧
    zusammentreffenHoechstCent [(.hinterziehung, 10000000), (.hinterziehung, 5000000), (.finanzordnungswidrigkeit51, 0)] = none ∧
    zusammentreffenHoechstCent [(.hinterziehung, 100000), (.hinterziehung, 100000), (.finanzordnungswidrigkeit51, 0)] = some 500000 ∧
    zusammentreffenHoechstCent [(.hinterziehung, 250000), (.finanzordnungswidrigkeit51, 0)] = some 500000 := by
  decide

/-- Hilfssatz: Kein Summand übersteigt die Summe. -/
private theorem mem_le_sum (l : List Nat) (x : Nat) (h : x ∈ l) : x ≤ l.sum := by
  induction l with
  | nil => cases h
  | cons a r ih =>
    simp only [List.sum_cons]
    rcases List.mem_cons.mp h with rfl | h'
    · omega
    · have := ih h'; omega

/-- Hilfssatz: Kein Element übersteigt das Maximum. -/
private theorem mem_le_foldr_max (l : List Nat) (x : Nat) (h : x ∈ l) : x ≤ l.foldr max 0 := by
  induction l with
  | nil => cases h
  | cons a r ih =>
    simp only [List.foldr_cons]
    rcases List.mem_cons.mp h with rfl | h'
    · exact Nat.le_max_left _ _
    · exact Nat.le_trans (ih h') (Nat.le_max_right _ _)

/-- Befund: Steht das Höchstmaß fest, ist es nie kleiner als eine der Einzeldrohungen. -/
theorem zusammentreffen_nie_unter_einzelnem (ds : List (Bool × Nat)) (h : Nat) (hh : einheitlichHoechst ds = some h) (x : Bool × Nat) (hx : x ∈ ds) : x.2 ≤ h := by
  have hw : x.1 = true → x.2 ≤ summeWertabhaengig ds := fun hb => mem_le_sum _ _ (List.mem_map.mpr ⟨x, List.mem_filter.mpr ⟨hx, by simp [hb]⟩, rfl⟩)
  have he : x.2 ≤ groessteEinzelne ds := mem_le_foldr_max _ _ (List.mem_map.mpr ⟨x, hx, rfl⟩)
  unfold einheitlichHoechst at hh
  split at hh
  · split at hh
    · cases hh
      exact he
    · cases hh
  · rename_i ha
    cases hh
    refine hw ?_
    cases hb : x.1
    · exact absurd (List.any_eq_true.mpr ⟨x, hx, by simp [hb]⟩) ha
    · rfl

/-! ## Freiheitsstrafe (§ 15) -/

/-- Höchstmaß der Freiheitsstrafe in Monaten. `o` ist das Organ, dem die Ahndung dieses Vergehens für sich vorbehalten ist: Kommt es nur wegen des
    Zusammenhangs mit einem anderen vor das Gericht (§ 53 Abs 3 und 4), bleibt es bei höchstens drei Monaten (OGH RS0087393). Das Gericht: Hinterziehung
    bis 48 Monate (§ 33 Abs 5), Abgabenbetrug bis 60 Monate, über 500 000 Euro bis 120 Monate (§ 39 Abs 3);
    der Spruchsenat wegen des Wertbetrags höchstens 3 Monate (§ 15 Abs 3), und zwar nur bei den
    Delikten, die eine Freiheitsstrafe androhen. `none`: keine Freiheitsstrafe möglich. -/
def freiheitsstrafeHoechstMonate (d : Delikt) (o : Organ) : Option Nat :=
  match d, o with
  | .hinterziehung, .gericht => some 48
  | .hinterziehung, .spruchsenatWertbetrag => some 3
  | .abgabenbetrug false, .gericht => some 60
  | .abgabenbetrug true, .gericht => some 120
  | _, _ => none

/-- § 39 Abs 3 lit b: Mindestmaß in Monaten (ein Jahr beim Abgabenbetrug über 500 000 Euro); 0 steht
    sonst für „mindestens ein Tag“ (§ 15 Abs 1 Satz 1). -/
def freiheitsstrafeMindestMonate : Delikt → Nat
  | .abgabenbetrug true => 12
  | _ => 0

/-- § 15 Abs 1 bis 3: Ist eine Freiheitsstrafe von `monate` zulässig? Nicht gegen Jugendliche; nicht
    unter dem Mindestmaß; nicht über dem Höchstmaß des Organs; bei nicht zwingender Freiheitsstrafe nur,
    wenn es ihrer bedarf (Abs 2). Abgabenbetrug droht Freiheitsstrafe zwingend an. -/
def freiheitsstrafeZulaessig (d : Delikt) (o : Organ) (monate : Nat) (jugendlich bedarf : Bool) : Bool :=
  match freiheitsstrafeHoechstMonate d o with
  | none => false
  | some h =>
    !jugendlich && decide (freiheitsstrafeMindestMonate d ≤ monate) && decide (monate ≤ h) &&
    (match d with | .abgabenbetrug _ => true | _ => bedarf)

/-- Befund (§ 15 Abs 3): Die Finanzstrafbehörde ohne Spruchsenat und der Spruchsenat auf Antrag können nie
    eine Freiheitsstrafe verhängen. -/
theorem freiheitsstrafe_organ (d : Delikt) (m : Nat) (j b : Bool) :
    freiheitsstrafeZulaessig d .finanzstrafbehoerde m j b = false ∧
    freiheitsstrafeZulaessig d .spruchsenatAufAntrag m j b = false := by
  cases d <;> simp [freiheitsstrafeZulaessig, freiheitsstrafeHoechstMonate]

/-- Befund: Der Spruchsenat wegen des Wertbetrags kann nie mehr als drei Monate verhängen, das Gericht
    bei Hinterziehung bis vier Jahre. -/
theorem spruchsenat_hoechstens_drei_monate (d : Delikt) (m : Nat) (j b : Bool)
    (h : freiheitsstrafeZulaessig d .spruchsenatWertbetrag m j b = true) : m ≤ 3 := by
  cases d <;> simp_all [freiheitsstrafeZulaessig, freiheitsstrafeHoechstMonate]
  all_goals omega

/-- Befund: Wer Jugendlicher ist, bekommt nie eine Freiheitsstrafe (§ 15 Abs 1 Satz 2). -/
theorem jugendliche_nie_freiheitsstrafe (d : Delikt) (o : Organ) (m : Nat) (b : Bool) :
    freiheitsstrafeZulaessig d o m true b = false := by
  cases d with
  | abgabenbetrug u => cases u <;> cases o <;> simp [freiheitsstrafeZulaessig, freiheitsstrafeHoechstMonate]
  | _ => cases o <;> simp [freiheitsstrafeZulaessig, freiheitsstrafeHoechstMonate]

/-- Befund (§ 15 Abs 2): Bei Abgabenhinterziehung braucht es für die Freiheitsstrafe die spezial- oder
    generalpräventive Notwendigkeit, beim Abgabenbetrug nicht. -/
theorem freiheitsstrafe_bedarf :
    freiheitsstrafeZulaessig .hinterziehung .gericht 6 false false = false ∧
    freiheitsstrafeZulaessig .hinterziehung .gericht 6 false true = true ∧
    freiheitsstrafeZulaessig (.abgabenbetrug false) .gericht 6 false false = true := by
  decide

/-- Befund (§ 39 Abs 3 lit b): Beim Abgabenbetrug über 500 000 Euro sind unter einem Jahr nicht zulässig. -/
theorem abgabenbetrug_mindestens_ein_jahr :
    freiheitsstrafeZulaessig (.abgabenbetrug true) .gericht 11 false false = false ∧
    freiheitsstrafeZulaessig (.abgabenbetrug true) .gericht 12 false false = true ∧
    freiheitsstrafeZulaessig (.abgabenbetrug true) .gericht 120 false false = true ∧
    freiheitsstrafeZulaessig (.abgabenbetrug true) .gericht 121 false false = false := by
  decide

/-- Befund (§ 39): Abgabenbetrug ahndet nur das Gericht (Freiheitsstrafe für kein anderes Organ). -/
theorem abgabenbetrug_nur_gericht (b : Bool) (o : Organ) (m : Nat) (j bd : Bool)
    (h : freiheitsstrafeZulaessig (.abgabenbetrug b) o m j bd = true) : o = .gericht := by
  cases o <;> simp_all [freiheitsstrafeZulaessig, freiheitsstrafeHoechstMonate]
  all_goals (cases b <;> simp_all)

/-- § 39 Abs 3: Die Geldstrafe neben der Freiheitsstrafe nur, wenn diese vier Jahre (48 Monate), beim
    Abgabenbetrug über 500 000 Euro acht Jahre (96 Monate) nicht übersteigt. -/
def abgabenbetrugGeldstrafeMoeglich (ueber500k : Bool) (freiheitsMonate : Nat) : Bool :=
  decide (freiheitsMonate ≤ if ueber500k then 96 else 48)

/-- Befund: Die Geldstrafe neben einer Freiheitsstrafe über vier (bzw. acht) Jahren ist nicht zulässig. -/
theorem abgabenbetrug_geldstrafe_nur_neben_kurzer_freiheitsstrafe :
    abgabenbetrugGeldstrafeMoeglich false 48 = true ∧ abgabenbetrugGeldstrafeMoeglich false 49 = false ∧
    abgabenbetrugGeldstrafeMoeglich true 96 = true ∧ abgabenbetrugGeldstrafeMoeglich true 97 = false := by
  decide

/-! ## Nicht-Leerheit: Ausgänge der Entscheidungsfunktionen -/

/-- Beispiele: Geldstrafe im Rahmen und außerhalb (zu hoch, zu niedrig), Wertbetrag mit gemischten Posten. -/
theorem beispiele_geldstrafe :
    geldstrafeImRahmen .hinterziehung 10000000 true false 5000000 = true ∧
    geldstrafeImRahmen .hinterziehung 10000000 true false 1999999 = false ∧
    geldstrafeImRahmen .hinterziehung 10000000 true false 20000001 = false ∧
    geldstrafeImRahmen .hinterziehung 10000000 false true 2000 = true ∧
    geldstrafeImRahmen .finanzordnungswidrigkeit51 0 false false 500000 = true ∧
    geldstrafeImRahmen .finanzordnungswidrigkeit51 0 false false 500001 = false ∧
    wertbetrag .hinterziehung [⟨10000000, .vorsatz⟩, ⟨5000000, .leichtFahrlaessig⟩, ⟨2000000, .wissentlich⟩]
      = 12000000 ∧
    wertbetrag .grobFahrlaessigeVerkuerzung
      [⟨10000000, .vorsatz⟩, ⟨5000000, .grobFahrlaessig⟩, ⟨2000000, .leichtFahrlaessig⟩] = 5000000 := by
  decide

/-- Die festen Beträge und Dauern: §§ 16, 33 Abs 5, 39 Abs 3 und 15 Abs 3. Beim Abgabenbetrug hängt die Drohung von keinem Wertbetrag ab, deshalb gilt das Zehntel des § 23 Abs 4 nicht. -/
theorem rahmen_feste_werte :
    mindestgeldstrafeCent = 20 * 100 ∧ geldstrafeHoechstCent (.abgabenbetrug false) 0 = 1500000 * 100 ∧ geldstrafeHoechstCent (.abgabenbetrug true) 0 = 2500000 * 100 ∧
    freiheitsstrafeHoechstMonate .hinterziehung .gericht = some (4 * 12) ∧ freiheitsstrafeHoechstMonate (.abgabenbetrug false) .gericht = some (5 * 12) ∧ freiheitsstrafeHoechstMonate (.abgabenbetrug true) .gericht = some (10 * 12) ∧
    freiheitsstrafeHoechstMonate .hinterziehung .spruchsenatWertbetrag = some 3 ∧ freiheitsstrafeMindestMonate .hinterziehung = 0 ∧ freiheitsstrafeMindestMonate (.abgabenbetrug true) = 12 ∧
    (Delikt.abgabenbetrug true).wertabhaengig = false ∧ wertbetrag .finanzordnungswidrigkeit51 [⟨100, .vorsatz⟩] = 0 := by
  decide

end AustrianLawLean.FinStrG.Strafrahmen

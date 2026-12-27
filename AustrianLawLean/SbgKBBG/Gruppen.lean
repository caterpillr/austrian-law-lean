import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Salzburger Kinderbildungs- und -betreuungsgesetz 2019: Gruppen (§§ 19 bis 19e, 82)

Keine Rechtsauskunft. Siehe README.

Wortlaut aus dem RIS, Gesetzesnummer 20001217 (LGBl. Nr. 57/2019, zuletzt geändert durch LGBl. Nr. 31/2026 und
LGBl. Nr. 109/2026), abgerufen am 27. 12. 2026, CC BY 4.0. Dokumentnummern: § 19 LSB40030200, § 19a LSB40030581,
§ 19b LSB40030204, § 19c LSB40030205, § 19d LSB40030206, § 19e LSB40030207, § 82 LSB40030694.

§ 19 Abs 1 Satz 2: „Pro Gruppe darf die Zahl der gleichzeitig anwesenden Kinder mit IE-Bedarf, zu deren Betreuung nach
der Feststellung der Landesregierung eine sonderpädagogische Fachkraft unterstützend heranzuziehen ist (§ 21 Abs 4),
vier nicht überschreiten.“

§ 19 Abs 3: „Eine Zusammenlegung mehrerer Gruppen verschiedener Organisationsformen ist nur während der Randzeiten
zulässig. Pro Gruppe darf die Zahl der gleichzeitig anwesenden Kinder sechs nicht überschreiten, wobei Kinder bis zur
Vollendung des 3. Lebensjahres und Kinder mit IE-Bedarf doppelt zu zählen sind.“

§ 19a Abs 4: „Die Zahl der in einer Kleinkindgruppe gleichzeitig anwesenden Kinder darf 8 nicht überschreiten.“

§ 19b Abs 4: „Die Zahl der in einer alterserweiterten Gruppe gleichzeitig anwesenden Kinder darf 16 nicht überschreiten.
Dabei sind doppelt zu zählen: 1. Kinder vor Vollendung ihres dritten Lebensjahres und 2. Kinder mit IE-Bedarf.“

§ 19b Abs 6: „Die Zahl der gleichzeitig anwesenden schulpflichtigen Kinder darf – unbeschadet des Abs 4 – 11 nicht
überschreiten, wobei schulpflichtige Kinder mit IE-Bedarf doppelt zu zählen sind.“ Satz 2: diese Höchstzahl gilt nicht für
Volksschulkinder an schulfreien Tagen und in den Hauptferien.

§ 19c Abs 4: „Die Zahl der angemeldeten Kinder pro Gruppe darf – unbeschadet des Abs 5 – 22 nicht übersteigen.“
(Kinder unter 3 Jahren und Kinder mit IE-Bedarf zählen doppelt.) Abs 5: „Eine Überschreitung der Zahl der angemeldeten
Kinder pro Gruppe auf bis zu 25 Kinder ist zulässig, wenn die funktionale Fläche für 25 Kinder ausreicht.“

§ 19d Abs 2: „Die Zahl der in einer Schulkindgruppe gleichzeitig anwesenden Kinder darf 11 nicht überschreiten. Dabei
sind Kinder mit IE-Bedarf doppelt zu zählen.“

§ 19e Abs 2: „Die Zahl der angemeldeten Kinder pro Gruppe darf 25 nicht übersteigen. Dabei sind Kinder mit IE-Bedarf
doppelt zu zählen.“

§ 82: „Abweichend von den §§ 19a Abs 4, 19b Abs 4 und 6, 19c Abs 5, 19d Abs 2 und 19e Abs 2 können die dort jeweils
festgelegten Höchstzahlen im Zeitraum vom 1. Juni 2026 bis zum Ablauf des 31. August 2026 um bis zu zwei Kinder
überschritten werden.“

## Geltungsbeginn

§§ 19, 19b bis 19e gelten in der modellierten Fassung seit 1. Jänner 2026 (§ 80 Abs 1 Z 1), § 19a (LSB40030581) seit
1. Mai 2026. Für einen früheren Stichtag sagt `hoechstzahl` nichts (`none`); die früheren Fassungen sind nicht verglichen.
§ 82 wirkt nur vom 1. Juni bis 31. August 2026.

## Lesarten

* **Doppelt zählen, beide Merkmale.** Ein Kind, das unter drei Jahre alt ist und IE-Bedarf hat, steht in beiden Ziffern.
  Ob es zweifach oder vierfach zählt, sagt der Text nicht. Das Modell rechnet beide Zählungen (`gezaehlt`) und antwortet
  `offen`, wenn sie verschieden ausgehen.
* **§ 82 und die Kindergartengruppe.** § 82 nennt § 19c Abs 5 (25 mit Fläche), nicht Abs 4 (22). Das Modell erhöht darum
  nur die 25 auf 27 und lässt 22 unverändert.
* **§ 19b Abs 6 in Ferien.** Satz 2 nimmt die Höchstzahl 11 für Volksschulkinder an schulfreien Tagen und in den
  Hauptferien aus (Eingabe `ferien`).

## Rechtsprechung

Abgefragt am 27. 12. 2026: Norm ‚Kinderbildungs- und -betreuungsgesetz‘ (LVwG 2 Rechtssätze zum OÖ KBBG; VwGH, VfGH 0),
Norm ‚S.KBBG‘ (LVwG, VwGH, VfGH 0). Keine Entscheidung zu den §§ 19 bis 19e.

## Befunde

* Eine alterserweiterte Gruppe mit acht Kindern unter drei Jahren ist voll; neun sind schon zu viel.
* Ein Kind unter drei mit IE-Bedarf kann die Grenze offen machen.

## Nicht modelliert

* Abweichungen in genehmigten Pilotprojekten (§ 12) und durch Verordnung in Krisenzeiten (§ 65a); ob eine solche
  Verordnung gilt, ist nicht geprüft.
* § 19 Abs 1 Satz 1 und Abs 2 (Grundsätze, Zusammenlegung derselben Organisationsform am Nachmittag).
* § 19a Abs 3, § 19b Abs 3 und § 19c Abs 3 Z 1 (Weiterbetreuung von Kindern mit IE-Bedarf), § 19c Abs 6 (Abweichungen an
  schulfreien Tagen), § 19b Abs 7 Satz 3.
* Die Höchstalter (§§ 19a Abs 1, 19b Abs 1, 19d Abs 1, 19e Abs 1).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 19 bis 19e und 82 S. KBBG 2019 (Salzburg): Höchstzahlen je Gruppenart mit Doppelzählung, Ausnahme Juni bis August 2026, Randzeit-Sammelgruppe, frühe Aufnahme, Schulkinder | `hoechstzahl_frueher`, `sbg82_fenster`, `doppelmerkmal_offen`, `aeg_zaehlung`

namespace AustrianLawLean.SbgKBBG.Gruppen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Die Kinder einer Gruppe nach den zwei Merkmalen, die doppelt zählen können: unter drei Jahren und IE-Bedarf. Jedes Kind
steht in genau einem Feld. -/
structure Kinder where
  /-- Weder unter drei noch IE-Bedarf. -/
  ohne : Nat
  /-- Unter drei Jahren, ohne IE-Bedarf. -/
  u3 : Nat
  /-- IE-Bedarf, nicht unter drei. -/
  ie : Nat
  /-- Unter drei Jahren und IE-Bedarf. -/
  u3ie : Nat
  deriving DecidableEq, Repr

/-- Zahl der Kinder ohne Gewichtung (Köpfe). -/
def Kinder.koepfe (k : Kinder) : Nat := k.ohne + k.u3 + k.ie + k.u3ie

/-- Die gewichtete Zählung, wenn beide Merkmale doppelt zählen (§§ 19 Abs 3, 19b Abs 4, 19c Abs 4): untere und obere
Lesart für ein Kind mit beiden Merkmalen (zweifach oder vierfach). -/
def Kinder.gezaehlt (k : Kinder) : Nat × Nat :=
  (k.ohne + 2 * (k.u3 + k.ie + k.u3ie), k.ohne + 2 * (k.u3 + k.ie) + 4 * k.u3ie)

/-- Gewichtete Zählung, wenn nur der IE-Bedarf doppelt zählt (§§ 19d Abs 2, 19e Abs 2). -/
def Kinder.gezaehltIE (k : Kinder) : Nat := k.ohne + k.u3 + 2 * (k.ie + k.u3ie)

/-- Vergleich zweier Zählungen mit einer Höchstzahl: `ja` (eingehalten), wenn auch die höhere Zählung passt; `nein`, wenn
auch die niedrigere darüber liegt; sonst `offen`. -/
def passt (z : Nat × Nat) (hoechstens : Nat) : Wertung :=
  if z.2 ≤ hoechstens then .ja else if hoechstens < z.1 then .nein else .offen

/-- Die Arten der Gruppen mit Höchstzahl. -/
inductive Art where
  | kleinkind
  | alterserweitert
  /-- Kindergartengruppe; `flaeche`: die funktionale Fläche reicht für 25 Kinder (§ 19c Abs 5). -/
  | kindergarten (flaeche : Bool)
  | schulkind
  | hort
  deriving DecidableEq, Repr

/-- Zusätzliche Kinder nach § 82: zwei vom 1. Juni bis 31. August 2026, sonst keine. -/
def zusatz82 (stichtag : Datum) : Nat :=
  if Datum.le ⟨2026, 6, 1⟩ stichtag && Datum.le stichtag ⟨2026, 8, 31⟩ then 2 else 0

/-- Beginn der modellierten Fassung je Art: § 19a seit 1. Mai 2026, die übrigen seit 1. Jänner 2026. -/
def fassungAb : Art → Datum
  | .kleinkind => ⟨2026, 5, 1⟩
  | _ => ⟨2026, 1, 1⟩

/-- Die Höchstzahl der Gruppe am Stichtag, einschließlich § 82; `none` vor Beginn der modellierten Fassung. Die Zählweise
(Köpfe oder gewichtet) ist die von `einhaltung`. -/
def hoechstzahl (stichtag : Datum) (a : Art) : Option Nat :=
  if Datum.lt stichtag (fassungAb a) then none else
  some <| match a with
    | .kleinkind => 8 + zusatz82 stichtag
    | .alterserweitert => 16 + zusatz82 stichtag
    | .kindergarten flaeche => if flaeche then 25 + zusatz82 stichtag else 22
    | .schulkind => 11 + zusatz82 stichtag
    | .hort => 25 + zusatz82 stichtag

/-- Hält die Gruppe die Höchstzahl ein? Kleinkindgruppen zählen Köpfe (§ 19a Abs 4), alterserweiterte und
Kindergartengruppen doppelt für unter drei und IE (§§ 19b Abs 4, 19c Abs 4), Schulkind- und Hortgruppen doppelt nur für IE
(§§ 19d Abs 2, 19e Abs 2). `k` sind die nach dem Text maßgeblichen Kinder: gleichzeitig anwesende, bei Kindergarten- und
Hortgruppen angemeldete. `none` vor Beginn der Fassung. -/
def einhaltung (stichtag : Datum) (a : Art) (k : Kinder) : Option Wertung :=
  (hoechstzahl stichtag a).map fun m =>
    match a with
    | .kleinkind => passt (k.koepfe, k.koepfe) m
    | .alterserweitert | .kindergarten _ => passt k.gezaehlt m
    | .schulkind | .hort => passt (k.gezaehltIE, k.gezaehltIE) m

/-- § 19b Abs 6: Höchstzahl der gleichzeitig anwesenden schulpflichtigen Kinder (11, IE doppelt, zuzüglich § 82); an
schulfreien Tagen und in den Hauptferien (`ferien`) gilt sie für Volksschulkinder nicht. `schulpflichtig` sind die
schulpflichtigen Kinder, `davonIE` die mit IE-Bedarf darunter. -/
def schulpflichtigeAeg (stichtag : Datum) (ferien : Bool) (schulpflichtig davonIE : Nat) : Option Bool :=
  if Datum.lt stichtag (fassungAb .alterserweitert) || schulpflichtig < davonIE then none
  else some (ferien || decide (schulpflichtig + davonIE ≤ 11 + zusatz82 stichtag))

/-- § 19b Abs 5: Darf ein schulpflichtiges Kind jetzt in der alterserweiterten Gruppe betreut werden? Am Nachmittag immer;
am Vormittag nur mit IE-Bedarf im ersten Jahr der Schulpflicht (bereits betreut) oder als Volksschulkind an schulfreien
Tagen und in den Hauptferien. -/
def schulkindZeit (stichtag : Datum) (nachmittag ieErstesJahrSchonBetreut volksschulkindUndFerien : Bool) : Option Bool :=
  if !Datum.le ⟨2026, 1, 1⟩ stichtag then none else some <|
    nachmittag || ieErstesJahrSchonBetreut || volksschulkindUndFerien

/-- § 19c Abs 3 Z 2: Höchstens sieben andere volksschulpflichtige Kinder ab Mittag, gezählt über alle Kindergartengruppen
der Einrichtung, nur wenn das Organisationskonzept es vorsieht. -/
def schulkinderImKindergarten (stichtag : Datum) (konzept abMittag : Bool) (anzahlInEinrichtung : Nat) : Option Bool :=
  if !Datum.le ⟨2026, 1, 1⟩ stichtag then none else some <|
    anzahlInEinrichtung == 0 || (konzept && abMittag && decide (anzahlInEinrichtung ≤ 7))

/-- § 19 Abs 1 Satz 2: höchstens vier gleichzeitig anwesende Kinder je Gruppe, für die eine sonderpädagogische Fachkraft
heranzuziehen ist. -/
def ieJeGruppe (stichtag : Datum) (kinderMitSonderpaedagogik : Nat) : Option Bool :=
  if !Datum.le ⟨2026, 1, 1⟩ stichtag then none else some <|
    decide (kinderMitSonderpaedagogik ≤ 4)

/-- § 19 Abs 3: Eine organisationsformübergreifende Sammelgruppe ist nur in Randzeiten zulässig und hat höchstens sechs
gleichzeitig anwesende Kinder (unter drei und IE doppelt). -/
def sammelgruppe (stichtag : Datum) (randzeit : Bool) (k : Kinder) : Option Wertung :=
  if !Datum.le ⟨2026, 1, 1⟩ stichtag then none else some <|
    if !randzeit then .nein else passt k.gezaehlt 6

/-- §§ 19a Abs 2, 19b Abs 2: Aufnahme in eine Kleinkind- oder alterserweiterte Gruppe nach dem Alter in vollendeten Monaten:
ab zwölf Monaten; ab zehn Monaten, wenn es wegen der Umstände des Einzelfalles oder zur Eingewöhnung notwendig ist.
Höhere Mindestalter eines Organisationskonzepts sind nicht berücksichtigt. -/
def aufnahmeKlein (stichtag : Datum) (kleinkindgruppe : Bool) (alterMonate : Nat) (notwendig : Wertung) :
    Option Wertung :=
  if Datum.lt stichtag (fassungAb (if kleinkindgruppe then .kleinkind else .alterserweitert)) then none else some <|
  if 12 ≤ alterMonate then .ja else if 10 ≤ alterMonate then notwendig else .nein

/-- § 19c Abs 2 und § 19b Abs 7: Aufnahme in eine Kindergarten- oder Waldgruppe ab 36 Monaten; ab 33 Monaten nur für ein
oder zwei Kinder, wenn das Kindeswohl gewahrt ist, keine andere Betreuungsform möglich ist und trotzdem alle angemeldeten
Kinder im Kindergartenalter aufgenommen werden können (`voraussetzungen`). `fruehere` ist die Zahl der schon früh
aufgenommenen Kinder. -/
def aufnahmeKindergarten (stichtag : Datum) (alterMonate fruehere : Nat) (voraussetzungen : Wertung) : Option Wertung :=
  if !Datum.le ⟨2026, 1, 1⟩ stichtag then none else some <|
    if 36 ≤ alterMonate then .ja
    else if 33 ≤ alterMonate ∧ fruehere < 2 then voraussetzungen
    else .nein

/-! ## Grenzen und Beispiele -/

/-- Muster: acht Kinder unter drei Jahren. -/
def musterAchtKleine : Kinder := ⟨0, 8, 0, 0⟩

/-- Die alterserweiterte Gruppe: acht Kinder unter drei passen (16), neun nicht (18); vierzehn ältere und eines unter drei
passen (16). -/
theorem aeg_zaehlung :
    einhaltung ⟨2026, 12, 27⟩ .alterserweitert musterAchtKleine = some .ja ∧
    einhaltung ⟨2026, 12, 27⟩ .alterserweitert ⟨0, 9, 0, 0⟩ = some .nein ∧
    einhaltung ⟨2026, 12, 27⟩ .alterserweitert ⟨14, 1, 0, 0⟩ = some .ja ∧
    einhaltung ⟨2026, 12, 27⟩ .alterserweitert ⟨15, 1, 0, 0⟩ = some .nein := by
  decide

/-- Ein Kind unter drei mit IE-Bedarf: 14 ältere Kinder und dieses eine ergeben 16 oder 18; das Modell lässt es offen. -/
theorem doppelmerkmal_offen :
    einhaltung ⟨2026, 12, 27⟩ .alterserweitert ⟨14, 0, 0, 1⟩ = some .offen ∧
    einhaltung ⟨2026, 12, 27⟩ .alterserweitert ⟨12, 0, 0, 1⟩ = some .ja ∧
    einhaltung ⟨2026, 12, 27⟩ .alterserweitert ⟨15, 0, 0, 1⟩ = some .nein := by
  decide

/-- § 82 an beiden Rändern: am 31. Mai 8 Kleinkinder, am 1. Juni und am 31. August 10, am 1. September wieder 8; die
Kindergartengruppe mit Fläche 27 nur im Fenster, ohne Fläche immer 22. -/
theorem sbg82_fenster :
    hoechstzahl ⟨2026, 5, 31⟩ .kleinkind = some 8 ∧ hoechstzahl ⟨2026, 6, 1⟩ .kleinkind = some 10 ∧
    hoechstzahl ⟨2026, 8, 31⟩ .kleinkind = some 10 ∧ hoechstzahl ⟨2026, 9, 1⟩ .kleinkind = some 8 ∧
    hoechstzahl ⟨2026, 7, 1⟩ (.kindergarten true) = some 27 ∧ hoechstzahl ⟨2026, 9, 1⟩ (.kindergarten true) = some 25 ∧
    hoechstzahl ⟨2026, 7, 1⟩ (.kindergarten false) = some 22 ∧ hoechstzahl ⟨2026, 7, 1⟩ .alterserweitert = some 18 ∧
    hoechstzahl ⟨2026, 7, 1⟩ .schulkind = some 13 ∧ hoechstzahl ⟨2026, 7, 1⟩ .hort = some 27 := by
  decide

/-- Vor Beginn der Fassung keine Aussage: Kleinkindgruppe bis 30. April 2026, die übrigen bis 31. Dezember 2025. -/
theorem hoechstzahl_frueher :
    hoechstzahl ⟨2026, 4, 30⟩ .kleinkind = none ∧ hoechstzahl ⟨2025, 12, 31⟩ .hort = none ∧
    hoechstzahl ⟨2026, 1, 1⟩ .hort = some 25 := by
  decide

/-- Hort und Schulkindgruppe: IE-Bedarf zählt doppelt, das Alter nicht. -/
theorem hort_ie :
    einhaltung ⟨2026, 12, 27⟩ .hort ⟨23, 0, 1, 0⟩ = some .ja ∧ einhaltung ⟨2026, 12, 27⟩ .hort ⟨24, 0, 1, 0⟩ = some .nein ∧
    einhaltung ⟨2026, 12, 27⟩ .schulkind ⟨9, 0, 1, 0⟩ = some .ja ∧ einhaltung ⟨2026, 12, 27⟩ .schulkind ⟨10, 0, 1, 0⟩ = some .nein ∧
    einhaltung ⟨2026, 12, 27⟩ .kleinkind ⟨0, 0, 0, 8⟩ = some .ja ∧ einhaltung ⟨2026, 12, 27⟩ .kleinkind ⟨1, 8, 0, 0⟩ = some .nein := by
  decide

/-- Schulpflichtige in der alterserweiterten Gruppe: elf passen, zwölf nur in den Ferien; zehn mit einem IE-Kind sind elf. -/
theorem aeg_schulpflichtige :
    schulpflichtigeAeg ⟨2026, 12, 27⟩ false 11 0 = some true ∧ schulpflichtigeAeg ⟨2026, 12, 27⟩ false 12 0 = some false ∧
    schulpflichtigeAeg ⟨2026, 12, 27⟩ true 12 0 = some true ∧ schulpflichtigeAeg ⟨2026, 12, 27⟩ false 10 1 = some true ∧
    schulpflichtigeAeg ⟨2026, 12, 27⟩ false 11 1 = some false ∧ schulpflichtigeAeg ⟨2026, 7, 15⟩ false 13 0 = some true ∧
    schulpflichtigeAeg ⟨2025, 12, 31⟩ false 1 0 = none ∧ schulpflichtigeAeg ⟨2026, 1, 1⟩ false 1 2 = none := by
  decide

/-- Randzeit-Sammelgruppe und Vormittag: außerhalb der Randzeit nie, sonst höchstens sechs gewichtete Kinder. -/
theorem sammel_und_schulzeit :
    sammelgruppe ⟨2026, 12, 27⟩ false ⟨1, 0, 0, 0⟩  = some .nein ∧ sammelgruppe ⟨2026, 12, 27⟩ true ⟨2, 2, 0, 0⟩  = some .ja ∧ sammelgruppe ⟨2026, 12, 27⟩ true ⟨3, 2, 0, 0⟩  = some .nein ∧
    schulkindZeit ⟨2026, 12, 27⟩ false false false  = some false ∧ schulkindZeit ⟨2026, 12, 27⟩ false false true  = some true ∧ schulkindZeit ⟨2026, 12, 27⟩ true false false  = some true ∧
    schulkinderImKindergarten ⟨2026, 12, 27⟩ true true 7  = some true ∧ schulkinderImKindergarten ⟨2026, 12, 27⟩ true true 8  = some false ∧
    schulkinderImKindergarten ⟨2026, 12, 27⟩ false true 1  = some false ∧ schulkinderImKindergarten ⟨2026, 12, 27⟩ true false 1  = some false ∧
    ieJeGruppe ⟨2026, 12, 27⟩ 4  = some true ∧ ieJeGruppe ⟨2026, 12, 27⟩ 5  = some false := by
  decide

/-- Frühe Aufnahme: zwölf Monate immer, zehn Monate nur wenn notwendig, neun nie; Kindergarten ab 36, ab 33 höchstens
für zwei. -/
theorem aufnahme_grenzen :
    aufnahmeKlein ⟨2026, 12, 27⟩ true 12 .nein = some .ja ∧ aufnahmeKlein ⟨2026, 12, 27⟩ true 11 .nein = some .nein ∧ aufnahmeKlein ⟨2026, 12, 27⟩ true 10 .ja = some .ja ∧ aufnahmeKlein ⟨2026, 12, 27⟩ true 9 .ja = some .nein ∧
    aufnahmeKindergarten ⟨2026, 12, 27⟩ 36 5 .nein  = some .ja ∧ aufnahmeKindergarten ⟨2026, 12, 27⟩ 33 1 .ja  = some .ja ∧ aufnahmeKindergarten ⟨2026, 12, 27⟩ 33 2 .ja  = some .nein ∧
    aufnahmeKindergarten ⟨2026, 12, 27⟩ 32 0 .ja  = some .nein ∧ aufnahmeKindergarten ⟨2026, 12, 27⟩ 35 0 .offen  = some .offen := by
  decide

/-! ## Sätze -/

/-- Die gewichtete Zählung ist nie kleiner als die Zahl der Köpfe, und die obere Lesart nie kleiner als die untere. -/
theorem gezaehlt_ordnung (k : Kinder) : k.koepfe ≤ k.gezaehlt.1 ∧ k.gezaehlt.1 ≤ k.gezaehlt.2 := by
  simp only [Kinder.koepfe, Kinder.gezaehlt]
  omega

/-- Ohne ein Kind mit beiden Merkmalen ist die Antwort der alterserweiterten Gruppe nie offen. -/
theorem ohne_doppelmerkmal_entschieden (stichtag : Datum) (k : Kinder) (h : k.u3ie = 0) (w : Wertung)
    (hw : einhaltung stichtag .alterserweitert k = some w) : w ≠ .offen := by
  unfold einhaltung at hw
  cases hm : hoechstzahl stichtag .alterserweitert with
  | none => simp [hm] at hw
  | some m =>
    simp only [hm, Option.map_some, Option.some.injEq] at hw
    subst hw
    have e : k.gezaehlt.1 = k.gezaehlt.2 := by simp [Kinder.gezaehlt, h]
    unfold passt
    by_cases h2 : k.gezaehlt.2 ≤ m
    · rw [ite_eq_left h2]; decide
    · rw [ite_eq_right h2, ite_eq_left (by omega)]; decide

example : (⟨1, 2, 3, 4⟩ : Kinder).koepfe ≤ (⟨1, 2, 3, 4⟩ : Kinder).gezaehlt.1 := (gezaehlt_ordnung _).1

example : Wertung.ja ≠ Wertung.offen :=
  ohne_doppelmerkmal_entschieden ⟨2026, 12, 27⟩ musterAchtKleine rfl .ja (by decide)

end AustrianLawLean.SbgKBBG.Gruppen

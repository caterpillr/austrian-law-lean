import AustrianLawLean.BgldJagdG.Verbote

/-!
# Burgenländisches Jagdgesetz 2017: Betreten des Jagdgebiets und Jagdfremde (§§ 96, 100, 101)

Fassung: RIS, Landesrecht Burgenland, Burgenländisches Jagdgesetz 2017, Gesetzesnummer 20001124, abgefragt am 29. Dezember 2026:
§ 96 (`LBG40023406`), § 100 (`LBG40018988`), § 101 (`LBG40023409`), § 162 (`LBG40026696`).

Zitate:
* **§ 100 Abs 1:** „ohne Bewilligung der oder des Jagdausübungsberechtigten mit einem Gewehr, mit Fallen oder anderen Geräten, die zum
  Fangen und Töten von Wild gewöhnlich verwendet werden, zu durchstreifen“
* **§ 100 Abs 3:** „Für die Dauer von Treib-, Riegel- oder Drückjagden dürfen jagdfremde Personen zur Hintanhaltung einer Gefährdung
  von Personen oder Sachen das bejagte Gebiet abseits von Straßen und Wegen gemäß Abs. 1 nicht betreten“
* **§ 100 Abs 3:** „Der Aufenthalt in diesen Gebieten zur Verrichtung land- und forstwirtschaftlicher Arbeit ist gestattet.“
* **§ 96 Abs 2:** „Wildschutzgebiete dürfen außerhalb der zur allgemeinen Benützung bestimmten Straßen und Wege einschließlich der
  örtlich üblichen Wanderwege nicht betreten oder befahren werden.“
* **§ 101 Abs 1:** „Auch ist es untersagt, Jungwild zu berühren oder aufzunehmen oder Wild durch Aufstöbern, Fotografieren, Verwenden
  von Blitzlicht oder sonstigen Lichtquellen, Filmen, Lärmen oder ähnliche Handlungen zu stören.“
* **§ 101 Abs 2:** „unverzüglich davon Mitteilung zu machen“
* **§ 101 Abs 5:** „Zum Schutze des Eigentums ist den Besitzerinnen und Besitzern von Häusern, Gehöften und dazugehörenden Höfen und
  Hausgärten gestattet“
* **§ 101 Abs 4:** „Kommt die oder der Jagdausübungsberechtigte dieser Aufforderung innerhalb von 48 Stunden nicht nach“
* **§ 101 Abs 6:** „Das Füttern und Kirren von Wild jedweder Art sowie das Betreten von Hochständen, Ansitzen, Futterstellen und
  Kirrstellen ist jagdfremden Personen verboten.“
* **§ 162 Abs 1:** „mit einer Geldstrafe von 360 Euro bis 3 600 Euro, im Falle ihrer Uneinbringlichkeit mit Freiheitsstrafe von vier Tagen
  bis sechs Wochen zu bestrafen“ (Z 13: unbefugtes Durchstreifen mit Gerät, § 100 Abs 1 und 2)
* **§ 162 Abs 3:** „mit einer Geldstrafe bis 1 100 Euro, im Falle ihrer Uneinbringlichkeit mit Freiheitsstrafe bis zu zwei Wochen“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Keine Entscheidung zu §§ 96, 100 oder 101 gefunden (abgefragt am 29. Dezember 2026: VwGH und LVwG, Suche nach der Norm je 0 Treffer;
Volltext ‚Jagdgebiet durchstreifen Burgenland‘ 0 Treffer). Das belegt nicht, dass es keine gibt.

## Befunde

* **Spazieren ist nicht verboten (`ohne_geraet_nicht_verboten`):** § 100 Abs 1 verbietet das Durchstreifen abseits der Wege nur mit
  Gewehr, Fallen oder Fanggeräten. Jagdfremde dürfen dabei das Wild weder verfolgen noch beunruhigen (§ 101 Abs 1). Ohne solche Geräte ergibt sich ein
  Betretungsverbot erst aus einer Sperre (§ 96), einer Treib-, Riegel- oder
  Drückjagd (§ 100 Abs 3) oder aus anderen Vorschriften. Eine Verordnung gegen Wildkrankheiten kann Ausnahmen von § 100 Abs 1 anordnen (§ 94 Abs 2).
* **Hase in der Baumschule (`baumschule_erst_nach_48_stunden`):** Selbst erlegen darf die Besitzerin oder der Besitzer erst, wenn die
  Frist von 48 Stunden nach der Aufforderung abgelaufen ist.
* **Treibjagd in der Strafbestimmung:** § 100 Abs 3 nennt Treib-, Riegel- und Drückjagden, § 162 Abs 3 Z 11 nur Riegel- und
  Drückjagden. Ein Verstoß während einer Treibjagd fällt unter die Auffangziffer 14 desselben Absatzes, mit demselben Strafrahmen.

## Geltungsbeginn

Die hier gerechneten Absätze gelten seit 1. Mai 2017 (§ 170 Abs 1). Die Änderungen durch LGBl. Nr. 8/2021 (27. Februar 2021)
betreffen § 96 Abs 1 und § 101 Abs 3, die nicht gerechnet werden. Die Strafrahmen sind die der seit 4. Juli 2024 geltenden Fassung
des § 162. Die Formen `…Am` geben für frühere Tage `none`.

## Nicht modelliert

* § 96 Abs 1, 3 und 4 (Voraussetzungen und Kundmachung der Sperre; ob sie besteht, ist Eingabe), § 100 Abs 2 (Abnahme der Geräte),
  die Pflicht, die Jagd nicht zu stören, und die Pflicht, die Jagdausübungsberechtigten rechtzeitig vom Aufenthalt zur land-
  oder forstwirtschaftlichen Arbeit in Kenntnis zu setzen (§ 100 Abs 3), Ausnahmen durch Verordnung oder Bescheid gegen Wildkrankheiten (§ 94 Abs 2 und 3), die Hinweistafeln und das Platzverbot nach § 100 Abs 3, § 101 Abs 3 (Fasanerien) und Abs 7 (Fischerei), § 97.
* Ob Straßen oder Wege vorliegen, ist Eingabe. Andere Betretungsregeln (Forstgesetz, Naturschutz, Privatrecht des Grundeigentums).
* Die Tötung wildernder Hunde und streunender Katzen nach § 70 Abs 3 bis 5 steht in `Jagdschutz`.
* Verschulden, Rechtfertigung, Strafbemessung, Verjährung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 96, 100, 101 Burgenländisches Jagdgesetz 2017: Wege und Sperrgebiete, Treib- und Drückjagd, Hunde, Jungwild, Füttern durch Fremde, Hasen in der Baumschule | `ohne_geraet_nicht_verboten`, `baumschule_erst_nach_48_stunden`

namespace AustrianLawLean.BgldJagdG.Betreten

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Tag, seit dem die hier gerechnete Regel gilt. -/
def geltungAb : Datum := ⟨2017, 5, 1⟩

/-- Gibt das Ergebnis nur für Tage ab `geltungAb` weiter; für frühere Tage `none`. -/
def amStichtag {α : Type} (stichtag : Datum) (x : α) : Option α := if Datum.le geltungAb stichtag then some x else none

/-- Eine Person im Jagdgebiet, soweit § 100 Abs 1 sie unterscheidet. -/
structure Durchstreifen where
  /-- Auf einer öffentlichen Straße, einem öffentlichen Weg oder einem allgemein als Verbindung benützten Weg. -/
  aufWeg : Bool
  /-- Mit Gewehr, Fallen oder anderen gewöhnlich zum Fangen und Töten von Wild verwendeten Geräten. -/
  mitGeraet : Bool
  /-- Mit Bewilligung der oder des Jagdausübungsberechtigten. -/
  bewilligung : Bool
  /-- Berechtigung oder Verpflichtung in amtlicher Stellung oder durch amtliche Ermächtigung. -/
  amtlich : Bool

/-- § 100 Abs 1: Ist das Durchstreifen verboten? `false` heißt nur: nicht nach diesem Absatz. -/
def durchstreifenVerboten (d : Durchstreifen) : Bool :=
  !d.aufWeg && d.mitGeraet && !d.bewilligung && !d.amtlich

/-- `durchstreifenVerboten` zum Tattag. -/
def durchstreifenVerbotenAm (tattag : Datum) (d : Durchstreifen) : Option Bool := amStichtag tattag (durchstreifenVerboten d)

/-- § 100 Abs 3: Art der Jagd. -/
inductive Jagdart where
  | treibjagd
  | riegeljagd
  | drueckjagd
  | andere
  deriving DecidableEq, Repr

/-- § 100 Abs 3: die drei genannten Jagdarten. -/
def gesperrtBei : Jagdart → Bool
  | .andere => false
  | _ => true

/-- Eine Person im bejagten Gebiet, soweit § 100 Abs 3 sie unterscheidet. -/
structure BeiJagd where
  jagdart : Jagdart
  /-- Weder zur Jagd zugelassen noch dabei verwendet (§ 101 Abs 1). -/
  jagdfremd : Bool
  /-- Auf einer Straße oder einem Weg nach Abs 1. -/
  aufWeg : Bool
  /-- Allen Verkehrsteilnehmern ist die Benützung der Straße durch Verordnung nach § 43 Abs 1 lit b StVO untersagt. -/
  strassenverbot : Bool
  /-- Zur Verrichtung land- oder forstwirtschaftlicher Arbeit dort (die Verständigung der Jagdausübungsberechtigten nach § 100
      Abs 3 wird nicht geprüft). -/
  lufwArbeit : Bool

/-- § 100 Abs 3: Ist der Aufenthalt während der Jagd verboten? Auf Wegen bei einem Straßenverbot offen: Das Verbot „kann“ sie
    dann umfassen. `nein` heißt nur: nicht nach diesem Absatz. -/
def beiJagdVerboten (p : BeiJagd) : Wertung :=
  if !(gesperrtBei p.jagdart && p.jagdfremd) || p.lufwArbeit then .nein
  else if !p.aufWeg then .ja
  else if p.strassenverbot then .offen
  else .nein

/-- Eine Person in einem Wildschutzgebiet (§ 96 Abs 2). -/
structure Schutzgebiet where
  /-- Die Sperre besteht zu diesem Zeitpunkt für diese Fläche. -/
  sperreBesteht : Bool
  /-- Auf einer zur allgemeinen Benützung bestimmten Straße, einem solchen Weg oder einem örtlich üblichen Wanderweg. -/
  aufWeg : Bool
  /-- Grundeigentümerin, Grundeigentümer, nutzungsberechtigt, jagdausübungsberechtigt oder deren Beauftragte. -/
  ausgenommen : Bool

/-- § 96 Abs 2: Ist das Betreten oder Befahren verboten? `false` heißt nur: nicht nach diesem Absatz. -/
def schutzgebietVerboten (s : Schutzgebiet) : Bool :=
  s.sperreBesteht && !s.aufWeg && !s.ausgenommen

/-- § 101 Abs 1: Handlungen gegenüber dem Wild. -/
inductive Handlung where
  /-- Hunde oder Katzen im Jagdgebiet herumstreifen lassen. -/
  | herumstreifenLassen
  /-- Jungwild berühren oder aufnehmen. -/
  | jungwildBeruehren
  /-- Aufstöbern, Fotografieren, Blitzlicht oder andere Lichtquellen, Filmen, Lärmen oder Ähnliches. Ob das Wild dadurch gestört
      wird, ist Wertung. -/
  | stoerhandlung (stoert : Wertung)
  /-- § 101 Abs 6: Wild füttern oder kirren. -/
  | fuettern
  /-- § 101 Abs 6: Hochstand, Ansitz, Futterstelle oder Kirrstelle betreten. -/
  | jagdeinrichtungBetreten
  /-- § 104 Abs 4: Wild vom eigenen Grundstück vertreiben. -/
  | vertreibenVomEigenenGrund (mitHunden : Bool)
  deriving DecidableEq, Repr

/-- § 101 Abs 1 und 6: Ist die Handlung für eine Person verboten? Wer zur Jagd zugelassen ist oder dabei verwendet wird, fällt
    nicht darunter (`nein` heißt nur: nicht nach diesen Absätzen). Das Vertreiben nach § 104 Abs 4 (ohne Hunde) ist von Abs 1
    ausgenommen. -/
def fremdVerboten (jagdfremd : Bool) (h : Handlung) : Wertung :=
  if !jagdfremd then .nein
  else match h with
    | .stoerhandlung s => s
    | .vertreibenVomEigenenGrund h => Wertung.ofBool h
    | _ => .ja

/-- § 101 Abs 2: Muss eine Person, in deren Besitz lebendes oder verendetes Wild kommt, dies unverzüglich dem
    Jagdausübungsberechtigten, dem Jagdschutzorgan oder der nächsten Polizeiinspektion melden (und das Wild zur Verfügung stellen)?
    `false` heißt nur: nicht nach diesem Absatz. -/
def wildMeldepflicht (jagdfremd imBesitz : Bool) : Bool := jagdfremd && imBesitz

/-- `wildMeldepflicht` zum Tattag. -/
def wildMeldepflichtAm (tattag : Datum) (jagdfremd imBesitz : Bool) : Option Bool :=
  amStichtag tattag (wildMeldepflicht jagdfremd imBesitz)

example : wildMeldepflichtAm ⟨2017, 5, 1⟩ true true = some true ∧ wildMeldepflichtAm ⟨2017, 4, 30⟩ true true = none ∧
    wildMeldepflicht false true = false ∧ wildMeldepflicht true false = false := by decide

/-- § 101 Abs 4: Hasen oder wilde Kaninchen in einer Baumschule oder Intensivobstanlage. -/
structure Baumschule where
  /-- Es handelt sich um Hasen oder wilde Kaninchen. -/
  haseOderKaninchen : Bool
  /-- Baumschule oder Intensivobstanlage. -/
  baumschuleOderObstanlage : Bool
  /-- Eingedrungen trotz eines hasendichten Zaunes. -/
  trotzZaun : Bool
  /-- Die oder der Jagdausübungsberechtigte wurde mit der Aufforderung zum Erlegen verständigt; Minuten seither, `none`: noch nicht. -/
  minutenSeitAufforderung : Option Nat
  /-- Die Aufforderung wurde erfüllt. -/
  erfuellt : Bool

/-- 48 Stunden in Minuten (§ 101 Abs 4). -/
def frist48 : Nat := 2880

/-- § 101 Abs 4: Darf die Besitzerin oder der Besitzer die Wildstücke selbst erlegen (auch in der Schonzeit, ohne Jagdkarte)?
    `false`: nach diesem Absatz nicht. -/
def selbstErlegen (b : Baumschule) : Bool :=
  b.haseOderKaninchen && b.baumschuleOderObstanlage && b.trotzZaun && !b.erfuellt &&
    (match b.minutenSeitAufforderung with
     | some m => decide (frist48 < m)
     | none => false)

/-- § 101 Abs 5: Tiere, die der Absatz nennt. -/
inductive Tier where
  | fuchsSteinmarderIltisWiesel
  | habichtBussardSperberElsterAaskraehe
  | anderes
  deriving DecidableEq, Repr

/-- § 101 Abs 5: Darf die Besitzerin oder der Besitzer eines Hauses oder Gehöfts das Tier in Hof oder Hausgarten fangen und töten?
    `zumSchutz`: Es geschieht zum Schutz des Eigentums. Für die Greif- und Rabenvögel gelten außerdem die Voraussetzungen des § 78
    Abs 4 und 5 (Eingabe). `nein` heißt nur: nicht nach Abs 5. -/
def imHofErlaubt (besitzer imHofOderGarten : Bool) (t : Tier) (zumSchutz voraussetzungen78 : Wertung) : Wertung :=
  if !(besitzer && imHofOderGarten) then .nein
  else match t with
    | .fuchsSteinmarderIltisWiesel => zumSchutz
    | .habichtBussardSperberElsterAaskraehe => Wertung.und zumSchutz voraussetzungen78
    | .anderes => .nein

/-- § 162 Abs 1 Z 13: Strafrahmen in Euro `(mindest, höchst)` für das unbefugte Durchstreifen mit Gerät. -/
def strafrahmenDurchstreifen : Nat × Nat := (360, 3600)

/-- § 162 Abs 3: Höchstbetrag der Geldstrafe in Euro (Z 10 bis 14). -/
def strafeBisEuro : Nat := 1100

example : strafrahmenDurchstreifen = (360, 3600) ∧ strafeBisEuro = 1100 := by decide

/-- § 100 Abs 1: Wer ohne Gewehr, Falle oder Fanggerät unterwegs ist, verstößt nie gegen diesen Absatz. -/
theorem ohne_geraet_nicht_verboten (d : Durchstreifen) (h : d.mitGeraet = false) : durchstreifenVerboten d = false := by
  simp [durchstreifenVerboten, h]

example : durchstreifenVerboten ⟨false, false, false, false⟩ = false := by decide
example : fremdVerboten true (.vertreibenVomEigenenGrund false) = .nein ∧ fremdVerboten true (.vertreibenVomEigenenGrund true) = .ja := by
  decide
example : durchstreifenVerboten ⟨false, true, false, false⟩ = true := by decide
example : durchstreifenVerboten ⟨true, true, false, false⟩ = false ∧ durchstreifenVerboten ⟨false, true, true, false⟩ = false ∧
    durchstreifenVerboten ⟨false, true, false, true⟩ = false := by decide

/-- § 100 Abs 3: Abseits der Wege ist der Aufenthalt Jagdfremder ohne land- oder forstwirtschaftliche Arbeit bei allen drei
    Jagdarten verboten. -/
theorem abseits_bei_jagd_verboten (p : BeiJagd) (hj : gesperrtBei p.jagdart = true) (hf : p.jagdfremd = true)
    (hw : p.aufWeg = false) (ha : p.lufwArbeit = false) : beiJagdVerboten p = .ja := by
  simp [beiJagdVerboten, hj, hf, hw, ha]

example : beiJagdVerboten ⟨.treibjagd, true, false, false, false⟩ = .ja ∧ beiJagdVerboten ⟨.drueckjagd, true, true, false, false⟩ = .nein ∧
    beiJagdVerboten ⟨.riegeljagd, true, true, true, false⟩ = .offen ∧ beiJagdVerboten ⟨.riegeljagd, true, false, false, true⟩ = .nein ∧
    beiJagdVerboten ⟨.andere, true, false, false, false⟩ = .nein ∧ beiJagdVerboten ⟨.treibjagd, false, false, false, false⟩ = .nein := by
  decide

/-- § 96 Abs 2: Auf Straßen, Wegen und örtlich üblichen Wanderwegen greift die Sperre nie. -/
theorem wege_bleiben_offen (s : Schutzgebiet) (h : s.aufWeg = true) : schutzgebietVerboten s = false := by
  simp [schutzgebietVerboten, h]

example : schutzgebietVerboten ⟨true, false, false⟩ = true ∧ schutzgebietVerboten ⟨true, true, false⟩ = false ∧
    schutzgebietVerboten ⟨false, false, false⟩ = false ∧ schutzgebietVerboten ⟨true, false, true⟩ = false := by decide

/-- § 101 Abs 1 und 6: Jagdfremden ist das Berühren von Jungwild, das Herumstreifenlassen von Hund oder Katze, das Füttern und das
    Betreten der Jagdeinrichtungen verboten; bei den Störhandlungen kommt es auf die Störung an. -/
theorem jagdfremde_verbote (s : Wertung) :
    fremdVerboten true .jungwildBeruehren = .ja ∧ fremdVerboten true .herumstreifenLassen = .ja ∧
    fremdVerboten true .fuettern = .ja ∧ fremdVerboten true .jagdeinrichtungBetreten = .ja ∧
    fremdVerboten true (.stoerhandlung s) = s ∧ fremdVerboten false .fuettern = .nein := by
  simp [fremdVerboten]

/-- § 101 Abs 4: Bis einschließlich der 48. Stunde darf die Besitzerin oder der Besitzer nicht selbst erlegen. -/
theorem baumschule_erst_nach_48_stunden (b : Baumschule) (m : Nat) (h : b.minutenSeitAufforderung = some m) (hm : m ≤ 2880) :
    selbstErlegen b = false := by
  have : ¬ frist48 < m := by unfold frist48; omega
  simp [selbstErlegen, h, this]

example : selbstErlegen ⟨true, true, true, some 2881, false⟩ = true ∧ selbstErlegen ⟨true, true, true, some 2880, false⟩ = false ∧
    selbstErlegen ⟨true, true, true, none, false⟩ = false ∧ selbstErlegen ⟨true, true, true, some 5000, true⟩ = false ∧
    selbstErlegen ⟨true, true, false, some 5000, false⟩ = false ∧ selbstErlegen ⟨false, true, true, some 5000, false⟩ = false ∧
    selbstErlegen ⟨true, false, true, some 5000, false⟩ = false := by decide

example : imHofErlaubt true true .fuchsSteinmarderIltisWiesel .ja .nein = .ja ∧
    imHofErlaubt true true .fuchsSteinmarderIltisWiesel .nein .ja = .nein ∧
    imHofErlaubt true true .fuchsSteinmarderIltisWiesel .offen .ja = .offen ∧
    imHofErlaubt true true .habichtBussardSperberElsterAaskraehe .ja .offen = .offen ∧
    imHofErlaubt true true .habichtBussardSperberElsterAaskraehe .ja .ja = .ja ∧
    imHofErlaubt true true .anderes .ja .ja = .nein ∧ imHofErlaubt true false .fuchsSteinmarderIltisWiesel .ja .ja = .nein := by decide

example : durchstreifenVerbotenAm ⟨2017, 4, 30⟩ ⟨false, true, false, false⟩ = none ∧
    durchstreifenVerbotenAm ⟨2017, 5, 1⟩ ⟨false, true, false, false⟩ = some true := by decide

/-! **Mutation:** Vertauschen der beiden Argumente der Konjunktion in `imHofErlaubt` bleibt unentdeckt und ist gleichwertig. -/

end AustrianLawLean.BgldJagdG.Betreten

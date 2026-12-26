import AustrianLawLean.SbgBSFG.Befugnis
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Salzburger Bergsportführergesetz: Anwendungsbereich, Begriffe, Bewilligungsvorbehalt und Befugnisumfang (§§ 1 bis 6)

Fassung: RIS, Landesrecht Salzburg, Gesetzesnummer `20000715`, Fassung vom 26. Dezember 2026 (Abruf). § 1 (`LSB40012260`),
§ 2 (`LSB40012261`), § 3 (`LSB40012455`), § 4 (`LSB40012263`), § 5 (`LSB40012264`), § 6 (`LSB40019487`).

## Geltungsbeginn

Das Gesetz trat am 1. April 2011 in Kraft (§ 32 Abs 1); jede Funktion mit Stichtag antwortet davor mit `none`. Die Fassung vom 1. Mai 2011 wurde
am 26. Dezember 2026 verglichen: §§ 4 und 5 lauten gleich; § 6 (LGBl Nr 35/2017) nennt nur statt des Salzburger
Berufsanerkennungsgesetzes das Berufsqualifikationen-Anerkennungsgesetz. Für die §§ 1 bis 3 hat die Fassung vom 1. Mai 2011
dieselbe Wortfolge.

## Wortlaut

* **§ 1 Abs 2 Z 4:** „in- und ausländischer alpiner Vereine, wenn a) das Führen und Begleiten durch geeignete und legitimierte
  Vereinsmitglieder und nur für die Mitglieder, deren Angehörige und höchstens in geringfügigem und jeweils untergeordnetem Maß
  für sonstige Personen erfolgt, b) dem Verein insgesamt kein den Aufwand dafür übersteigendes Entgelt zukommt und c) das führende
  oder begleitende Vereinsmitglied dafür kein seine Auslagen übersteigendes Entgelt unmittelbar oder mittelbar erhält.“
* **§ 2 Z 4:** „erwerbsmäßig: eine Tätigkeit, die gegen Entgelt oder zur Erzielung eines sonstigen wirtschaftlichen Vorteils
  unabhängig von dessen Zweckbestimmung ausgeübt wird;“
* **§ 2 Z 5 Satz 2:** „Als alpines Gebiet gelten jedenfalls ein vergletschertes Gebiet sowie ein solches Gebiet, das auf bestehenden
  oder neuen Routen mit einem alpinen Schwierigkeitsgrad oder mit Sicherungseinrichtungen für Bergsteiger begangen wird.“
* **§ 3 Abs 1:** „Bergsportführertätigkeiten dürfen, soweit sich aus Abs 2 und § 6 nicht Anderes ergibt, erwerbsmäßig nur auf Grund
  folgender Bewilligungen der Landesregierung ausgeübt werden:“
* **§ 4 Abs 1 Satz 2:** „Die Befugnis zum Ausbilden im Schilaufen ist auf die Unterweisung der Gäste im Rahmen einer Schitour in den
  für diese Schitour erforderlichen Fertigkeiten des Schilaufens beschränkt.“
* **§ 4 Abs 3:** „Berg- und Schiführer dürfen zu ihrer Unterstützung bei der Ausübung von Tätigkeiten nach Abs 1 und 2 Z1 Berg- und
  Schiführeranwärter heranziehen.“
* **§ 5 Abs 1:** „Die Inhaber einer Canyoningführerbewilligung gemäß § 3 Z 2 sind zum erwerbsmäßigen Führen und Begleiten sowie
  Ausbilden von Personen auf bzw für Canyoningtouren ohne Benutzung eines Wasserfahrzeugs oder eines sonstigen Schwimmkörpers
  befugt.“
* **§ 6 Satz 1:** „Die Tätigkeit als Bergsportführer darf erwerbsmäßig im Umfang des § 4 Abs 1 und 2 bzw des § 5 Abs 1 und 2 auch im
  Rahmen der unionsrechtlich garantierten Dienstleistungsfreiheit von anderen begünstigten Personen im Sinn des § 1 Abs 2 des
  Salzburger Berufsqualifikationen-Anerkennungsgesetzes (BQ-AnerG) nur ausgeübt werden, wenn sie die Voraussetzungen gemäß § 13
  Abs 1 Z 1, 3 und 4 und die Voraussetzungen gemäß den Bestimmungen des 3. Abschnitts des BQ-AnerG erfüllen.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Suche im RIS am 26. 12. 2026 (Suchworte ‚Bergsportführergesetz UND Salzburger‘, Justiz, Vwgh, Lvwg, Vfgh; Norm ‚Bergsportführer‘ bei
Justiz, Vwgh, Lvwg): ein Treffer bei Lvwg zum Tiroler Recht (`ECLI:AT:LVWGTI:2021:LVwG.2020.48.2696.9`), keiner zum Salzburger
Gesetz. Kein Rechtssatz in diesem Modul.

## Befunde

* **Verein: ein Cent über dem Aufwand hebt die Ausnahme auf (`verein_entgelt_grenze`).** Sowohl beim Verein (lit b) als auch beim
  führenden Mitglied (lit c) zählt das Übersteigen; genau der Aufwand bzw. die Auslagen sind noch ausgenommen.
* **Ein Berg- und Schiführer darf ohne eigene Canyoningbewilligung nicht erwerbsmäßig Canyoningtouren führen (`bergfuehrer_nicht_canyoning`):** § 3 Abs 1 nennt für die Tätigkeit
  als Canyoningführer eine eigene Bewilligung (**Lesart**: § 4 Abs 1 mit ‚insbesondere‘ reicht nicht weiter als § 3).
* **Eine Canyoningtour mit Boot liegt nicht in der Befugnis des § 5 (`canyoning_mit_boot`).**

## Nicht modelliert

* @nicht-modelliert p2/t1: Einleitungssatz der Begriffsbestimmungen.
* @nicht-modelliert p2/z1-3: Begriffe der Tätigkeit und Tourarten; im Modell die Aufzählungen `Taetigkeit` und `Tour`.
* @nicht-modelliert p1/abs2/satz1: Einleitungssatz der Ausnahmen.
* @nicht-modelliert p4/abs2/satz1: Einleitungssatz („sind außerdem befugt“); die Ziffern sind modelliert.
* § 1 Abs 1 nennt nur den Grundsatz; ob eine Tätigkeit „geeignete und legitimierte“ Vereinsmitglieder, eine „geringfügige“ Führung
  Fremder oder ‚objektive Gefahren‘ betrifft, ist Wertung des Aufrufers.
* § 2 Z 1 bis 3 (Begriffe Bergsportführertätigkeit, Schitour, Canyoningtour): die Aufzählung ist als Art der Tour modelliert; ob
  eine Unternehmung darunter fällt, gibt der Aufrufer an.
* § 0 (Kopf mit Fundstellen) ohne Rechtsfolge.
* Die Dienstleistungsfreiheit prüft das Salzburger Berufsqualifikationen-Anerkennungsgesetz nicht: Sein 3. Abschnitt ist eine
  Wertung (`Dienstleister.abschnitt3`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1 bis 6 Salzburger Bergsportführergesetz | `verein_entgelt_grenze`, `bergfuehrer_nicht_canyoning`, `schitour_eintaegig_ausnahme`, `alpin_gletscher`

namespace AustrianLawLean.SbgBSFG.Umfang

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.WertungSchnittstelle (Verfeinerbar Monoton)
open AustrianLawLean.SbgBSFG.Befugnis (ab inkraft)

/-! ## Anwendungsbereich (§ 1 Abs 2) -/

/-- Die Lage eines alpinen Vereins nach § 1 Abs 2 Z 4. Beträge in Cent. -/
structure Verein where
  /-- lit a: geeignete und legitimierte Vereinsmitglieder führen. -/
  geeignetUndLegitimiert : Wertung
  /-- lit a: nur Mitglieder, Angehörige und höchstens geringfügig und untergeordnet Sonstige. -/
  nurEigeneUndGeringfuegigFremde : Wertung
  /-- lit b: Entgelt, das dem Verein insgesamt dafür zukommt. -/
  vereinEntgeltCent : Nat
  /-- lit b: Aufwand des Vereins dafür. -/
  vereinAufwandCent : Nat
  /-- lit c: Entgelt des führenden Mitglieds (unmittelbar oder mittelbar). -/
  mitgliedEntgeltCent : Nat
  /-- lit c: Auslagen des führenden Mitglieds. -/
  mitgliedAuslagenCent : Nat
  deriving DecidableEq

/-- Anlass, der nach § 1 Abs 2 aus dem Gesetz herausfallen kann. -/
inductive Anlass where
  /-- Z 1: Dienst des Bundesheers oder der Bundespolizei. -/
  | heerOderPolizei
  /-- Z 2: Unterricht einer inländischen Schule oder (`auslaendisch`) einer solchen inländischen Schulen vergleichbaren ausländischen
  Schule; `mitSchulischemLehrpersonal` gibt an, ob solches herangezogen wird. -/
  | schulunterricht (auslaendisch mitSchulischemLehrpersonal : Bool)
  /-- Z 3: künstlich angelegte Hochseil- oder Klettergärten außerhalb alpiner Gebiete oder Kunstwände. -/
  | kuenstlicheAnlage (imAlpinenGebiet : Bool) (kunstwand : Bool)
  /-- Z 4: alpiner Verein. -/
  | verein (v : Verein)
  /-- keiner der Anlässe. -/
  | sonstiger
  deriving DecidableEq

/-- § 1 Abs 2 Z 4: Ist die Vereinstätigkeit vom Gesetz ausgenommen? lit a bis c sind Bedingungen, die alle erfüllt sein müssen
(„wenn a) …, b) … und c) …“). Annahme: Es geht um das Führen und Begleiten, das lit a und c nennen; ob das auch für das Ausbilden
gilt, das nur Z 3 nennt, entscheidet diese Funktion nicht.
@key p1/abs2/z4 -/
def vereinAusgenommen (v : Verein) : Wertung :=
  if decide (v.vereinAufwandCent < v.vereinEntgeltCent) || decide (v.mitgliedAuslagenCent < v.mitgliedEntgeltCent) then .nein
  else Wertung.und v.geeignetUndLegitimiert v.nurEigeneUndGeringfuegigFremde

/-- § 1 Abs 2: Fällt die Tätigkeit aus dem Gesetz? Z 2 verlangt für die ausländische Schule das schulische Lehrpersonal; ob der
Halbsatz auch für die inländische gilt, ist nicht eindeutig (dort ohne Lehrpersonal `offen`).
@key p1/abs2/z1
@key p1/abs2/z2
@key p1/abs2/z3 -/
def ausgenommen (stichtag : Datum) : Anlass → Option Wertung
  | .heerOderPolizei => ab stichtag .ja
  | .schulunterricht auslaendisch mit => ab stichtag (if mit then .ja else if auslaendisch then .nein else .offen)
  | .kuenstlicheAnlage alpin wand => ab stichtag (if wand then .ja else if alpin then .nein else .ja)
  | .verein v => ab stichtag (vereinAusgenommen v)
  | .sonstiger => ab stichtag .nein

/-- Die Kunstwand ist auch im alpinen Gebiet ausgenommen (**Lesart**: der Halbsatz ‚außerhalb alpiner Gebiete‘ gilt für die Gärten,
nicht für Kunstwände, die der Text nach ‚oder‘ eigens nennt), der Klettergarten im alpinen Gebiet nicht. -/
theorem kuenstlich_beide_seiten :
    ausgenommen ⟨2026, 1, 1⟩ (.kuenstlicheAnlage true true) = some .ja ∧
    ausgenommen ⟨2026, 1, 1⟩ (.kuenstlicheAnlage true false) = some .nein ∧
    ausgenommen ⟨2026, 1, 1⟩ (.kuenstlicheAnlage false false) = some .ja := by decide

/-- Ohne schulisches Lehrpersonal ist die ausländische Schule nicht ausgenommen, die inländische offen. -/
theorem schule_ohne_lehrpersonal :
    ausgenommen ⟨2026, 1, 1⟩ (.schulunterricht true false) = some .nein ∧
    ausgenommen ⟨2026, 1, 1⟩ (.schulunterricht false false) = some .offen ∧
    ausgenommen ⟨2026, 1, 1⟩ (.schulunterricht true true) = some .ja ∧
    ausgenommen ⟨2026, 1, 1⟩ (.schulunterricht false true) = some .ja := by decide

/-- Ein Verein, der genau den Aufwand deckt und dessen Führer genau die Auslagen erhält. -/
def beispielVerein : Verein :=
  { geeignetUndLegitimiert := .ja, nurEigeneUndGeringfuegigFremde := .ja, vereinEntgeltCent := 100000, vereinAufwandCent := 100000,
    mitgliedEntgeltCent := 2000, mitgliedAuslagenCent := 2000 }

/-- Die Entgeltgrenze auf beiden Seiten: genau Aufwand und Auslagen sind ausgenommen, ein Cent mehr nicht. -/
theorem verein_entgelt_grenze :
    ausgenommen ⟨2026, 1, 1⟩ (.verein beispielVerein) = some .ja ∧
    ausgenommen ⟨2026, 1, 1⟩ (.verein { beispielVerein with vereinEntgeltCent := 100001 }) = some .nein ∧
    ausgenommen ⟨2026, 1, 1⟩ (.verein { beispielVerein with mitgliedEntgeltCent := 2001 }) = some .nein ∧
    ausgenommen ⟨2011, 3, 31⟩ (.verein beispielVerein) = none := by decide

/-- Ein überhöhtes Entgelt schließt die Ausnahme auch dann aus, wenn die Wertungen offen sind (feststehend schlägt offen). -/
theorem verein_entgelt_schlaegt_offen (v : Verein) (h : v.vereinAufwandCent < v.vereinEntgeltCent) : vereinAusgenommen v = .nein := by
  unfold vereinAusgenommen
  simp [h]

example : vereinAusgenommen { beispielVerein with vereinEntgeltCent := 200000, geeignetUndLegitimiert := .offen } = .nein :=
  verein_entgelt_schlaegt_offen _ (by decide)

/-! ## Begriffe (§ 2) -/

/-- § 2 Z 4: erwerbsmäßig ist eine Tätigkeit gegen Entgelt oder zur Erzielung eines sonstigen wirtschaftlichen Vorteils.
@key p2/z4 -/
def erwerbsmaessig (gegenEntgelt sonstigerVorteil : Bool) : Bool :=
  gegenEntgelt || sonstigerVorteil

/-- § 2 Z 5: alpines Gebiet. Ein Gletscher oder eine Begehung auf Routen mit alpinem Schwierigkeitsgrad oder mit
Sicherungseinrichtungen gilt „jedenfalls“; sonst entscheidet die Wertung, ob die Begehung wegen ihrer objektiven Gefahren
bergsteigerische Kenntnisse erfordert.
@key p2/z5 -/
def alpin (vergletschert alpinerSchwierigkeitsgrad sicherungseinrichtungen : Bool) (gefahrenErfordernBergkunde : Wertung) : Wertung :=
  if vergletschert || alpinerSchwierigkeitsgrad || sicherungseinrichtungen then .ja else gefahrenErfordernBergkunde

/-- Ein Gletscher ist jedenfalls alpines Gebiet, gleich wie die Gefahren gewertet werden. -/
theorem alpin_gletscher (s1 s2 : Bool) (w : Wertung) : alpin true s1 s2 w = .ja := by
  unfold alpin
  simp

/-- Ausgewiesen (`rfl`): Ohne die drei Merkmale entscheidet allein die Wertung. -/
theorem alpin_sonst (w : Wertung) : alpin false false false w = w := rfl

example : alpin false false true .nein = .ja ∧ alpin false false false .nein = .nein := by decide

/-! ## Bewilligungsvorbehalt (§ 3) -/

/-- Art der Tour nach § 2 Z 1. -/
inductive Tour where
  | berg | klettern | schi | canyoning
  deriving DecidableEq, Repr

/-- Die Tätigkeit nach § 2 Z 1: Führen oder Begleiten, oder Kenntnisse vermitteln (Ausbilden). -/
inductive Taetigkeit where
  | fuehren | ausbilden
  deriving DecidableEq, Repr

/-- § 3 Abs 1 Z 1 und 2: die beiden Bewilligungen. -/
inductive Bewilligung where
  /-- Z 1: Berg- und Schiführer. -/
  | bergUndSchifuehrer
  /-- Z 2: Canyoningführer. -/
  | canyoningfuehrer
  deriving DecidableEq, Repr

/-- § 3 Abs 1: Welche Bewilligung braucht eine erwerbsmäßige Tätigkeit dieser Tourart?
@key p3/abs1 -/
def noetigeBewilligung : Tour → Bewilligung
  | .canyoning => .canyoningfuehrer
  | _ => .bergUndSchifuehrer

/-- § 3 Abs 2: die Ausnahme für Schilehrer und Schibegleiter bei eintägigen Schitouren. -/
structure Schilehrertour where
  /-- die Person ist Schilehrer oder Schibegleiter. -/
  schilehrerOderBegleiter : Bool
  /-- die Tour dauert nur einen Tag. -/
  eintaegig : Bool
  /-- im Rahmen des erlaubten Schiunterrichts bzw. Schischulbetriebs oder der erlaubten Tätigkeit als Schibegleiter. -/
  imErlaubtenRahmen : Bool
  /-- den auf Schiführungen bezogenen Teil der Bergführerausbildung mit Erfolg besucht. -/
  schifuehrungsteilErfolg : Bool
  /-- die Abfahrt geht von der Bergstation einer dem Massenschilauf dienenden Aufstiegshilfe aus. -/
  abBergstation : Bool
  /-- die Abfahrt verläuft im Nahebereich einer markierten Schipiste. -/
  naheMarkierterPiste : Bool
  /-- den Lehrgang über alpine Gefahren und richtiges Verhalten im alpinen Gelände mit Erfolg besucht. -/
  gefahrenlehrgangErfolg : Bool
  deriving DecidableEq

/-- § 3 Abs 2: Ist das Führen ohne Bewilligung zulässig? Der Lehrgang über alpine Gefahren genügt nur bei Abfahrten von der
Bergstation im Nahebereich einer markierten Piste.
@key p3/abs2 -/
def schilehrerAusnahme (stichtag : Datum) (s : Schilehrertour) : Option Bool :=
  ab stichtag (s.schilehrerOderBegleiter && s.eintaegig && s.imErlaubtenRahmen &&
    (s.schifuehrungsteilErfolg || (s.abBergstation && s.naheMarkierterPiste && s.gefahrenlehrgangErfolg)))

/-- Ein Schilehrer mit dem Gefahrenlehrgang auf einer Abfahrt von der Bergstation neben der Piste. -/
def beispielSchilehrer : Schilehrertour :=
  { schilehrerOderBegleiter := true, eintaegig := true, imErlaubtenRahmen := true, schifuehrungsteilErfolg := false,
    abBergstation := true, naheMarkierterPiste := true, gefahrenlehrgangErfolg := true }

/-- Nur der Schiführungsteil der Bergführerausbildung. -/
def nurSchifuehrungsteil : Schilehrertour :=
  { beispielSchilehrer with abBergstation := false, naheMarkierterPiste := false, gefahrenlehrgangErfolg := false, schifuehrungsteilErfolg := true }

/-- Jede Bedingung ist notwendig; der Schiführungsteil ersetzt Bergstation, Piste und Lehrgang. -/
theorem schitour_eintaegig_ausnahme :
    schilehrerAusnahme ⟨2026, 1, 1⟩ beispielSchilehrer = some true ∧
    schilehrerAusnahme ⟨2026, 1, 1⟩ { beispielSchilehrer with eintaegig := false } = some false ∧
    schilehrerAusnahme ⟨2026, 1, 1⟩ { beispielSchilehrer with schilehrerOderBegleiter := false } = some false ∧
    schilehrerAusnahme ⟨2026, 1, 1⟩ { beispielSchilehrer with imErlaubtenRahmen := false } = some false ∧
    schilehrerAusnahme ⟨2026, 1, 1⟩ { beispielSchilehrer with abBergstation := false } = some false ∧
    schilehrerAusnahme ⟨2026, 1, 1⟩ { beispielSchilehrer with naheMarkierterPiste := false } = some false ∧
    schilehrerAusnahme ⟨2026, 1, 1⟩ { beispielSchilehrer with gefahrenlehrgangErfolg := false } = some false ∧
    schilehrerAusnahme ⟨2026, 1, 1⟩ nurSchifuehrungsteil = some true := by decide

/-! ## Befugnisumfang (§§ 4 und 5) -/

/-- Der Ort, an dem oder auf dem die Tätigkeit ausgeübt wird. -/
inductive Gelaende where
  /-- alpines Gebiet. -/
  | alpin
  /-- Schiroute, Schipiste oder Loipe (§ 4 Abs 2 Z 1). -/
  | schipiste
  /-- sonstiges Gelände. -/
  | sonstig
  deriving DecidableEq, Repr

/-- Was die Bewilligung deckt. -/
inductive Deckung where
  /-- von der Befugnis gedeckt. -/
  | gedeckt
  /-- nicht gedeckt: Die Tätigkeit braucht eine andere Bewilligung oder ist nicht Teil der genannten Befugnis. -/
  | nichtGedeckt
  /-- der Wortlaut sagt dazu nichts. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 4 Abs 1 und 2 Z 1: Befugnis des Berg- und Schiführers zur erwerbsmäßigen Tätigkeit. Ausbilden im Schilaufen ist auf die
Unterweisung der Gäste einer Schitour in den dafür erforderlichen Fertigkeiten beschränkt (`schiunterweisungNurFuerDieTour`).
Außerhalb alpiner Gebiete und Pisten nennt der Wortlaut nichts. **Lesarten:** Für Canyoningtouren verlangt § 3 Abs 1 Z 2 eine
eigene Bewilligung, das ‚insbesondere‘ des § 4 Abs 1 reicht nicht so weit (`nichtGedeckt`). Auf Schipiste, Schiroute und Loipe
nennt § 4 Abs 2 Z 1 nur Führen und Begleiten; Ausbilden dort ist `nichtGedeckt`, auch wenn die Unterweisung zu einer Schitour gehört.
@key p4/abs1
@key p4/abs2/z1 -/
def bergfuehrerBefugnis (stichtag : Datum) (tour : Tour) (art : Taetigkeit) (ort : Gelaende) (schiunterweisungNurFuerDieTour : Bool) :
    Option Deckung :=
  ab stichtag <|
    match tour, ort with
    | .canyoning, _ => .nichtGedeckt
    | .schi, .alpin =>
        if art = .ausbilden && !schiunterweisungNurFuerDieTour then .nichtGedeckt else .gedeckt
    | _, .alpin => .gedeckt
    | .schi, .schipiste => if art = .fuehren then .gedeckt else .nichtGedeckt
    | _, _ => .nichtGeregelt

/-- Die Befugnis als Berg- und Schiführer deckt das erwerbsmäßige Führen und Ausbilden bei Canyoningtouren nicht
(**Lesart** wie bei `bergfuehrerBefugnis`). -/
theorem bergfuehrer_nicht_canyoning (stichtag : Datum) (h : Datum.le inkraft stichtag = true) (art : Taetigkeit) (ort : Gelaende) (b : Bool) :
    bergfuehrerBefugnis stichtag .canyoning art ort b = some .nichtGedeckt := by
  unfold bergfuehrerBefugnis ab
  simp [h]

/-- Führen auf der Piste ja, Ausbilden dort nein (§ 4 Abs 1 Satz 2, Abs 2 Z 1). -/
theorem bergfuehrer_piste :
    bergfuehrerBefugnis ⟨2026, 1, 1⟩ .schi .fuehren .schipiste false = some .gedeckt ∧
    bergfuehrerBefugnis ⟨2026, 1, 1⟩ .schi .ausbilden .schipiste true = some .nichtGedeckt ∧
    bergfuehrerBefugnis ⟨2026, 1, 1⟩ .schi .ausbilden .alpin false = some .nichtGedeckt ∧
    bergfuehrerBefugnis ⟨2026, 1, 1⟩ .schi .ausbilden .alpin true = some .gedeckt ∧
    bergfuehrerBefugnis ⟨2026, 1, 1⟩ .berg .fuehren .sonstig false = some .nichtGeregelt ∧
    bergfuehrerBefugnis ⟨2011, 3, 31⟩ .berg .fuehren .alpin false = none := by decide

/-- § 4 Abs 3: Darf der Berg- und Schiführer zur Unterstützung Anwärter heranziehen? Genannt sind Tätigkeiten nach Abs 1 und Abs 2 Z 1,
nicht die organisatorischen Maßnahmen des Abs 2 Z 2 (**Lesart**: dort `offen`, ein Verbot steht nicht im Text).
@key p4/abs3 -/
def anwaerterHeranziehen (stichtag : Datum) (organisatorisch : Bool) : Option Wertung :=
  ab stichtag (if organisatorisch then .offen else .ja)

/-- § 4 Abs 2 Z 2 und § 5 Abs 2: die organisatorischen Maßnahmen für eine beabsichtigte Tour sind Teil der Befugnis, für die die Tour zählt. Annahme: Es geht um eine erforderliche
Maßnahme; ob eine Maßnahme erforderlich ist, prüft die Funktion nicht.
@key p4/abs2/z2
@key p5/abs2 -/
def organisatorischBefugt (stichtag : Datum) (b : Bewilligung) (tour : Tour) : Option Bool :=
  ab stichtag (decide (noetigeBewilligung tour = b))

/-- § 5 Abs 1: Befugnis des Canyoningführers. Touren mit Wasserfahrzeug oder sonstigem Schwimmkörper sind nicht erfasst.
@key p5/abs1 -/
def canyoningBefugnis (stichtag : Datum) (tour : Tour) (mitSchwimmkoerper : Bool) : Option Deckung :=
  ab stichtag <|
    if tour ≠ .canyoning then .nichtGedeckt
    else if mitSchwimmkoerper then .nichtGedeckt else .gedeckt

/-- Die Canyoningtour mit Schlauchboot oder Luftmatratze liegt außerhalb der Befugnis des § 5 Abs 1. -/
theorem canyoning_mit_boot :
    canyoningBefugnis ⟨2026, 1, 1⟩ .canyoning true = some .nichtGedeckt ∧
    canyoningBefugnis ⟨2026, 1, 1⟩ .canyoning false = some .gedeckt ∧
    canyoningBefugnis ⟨2026, 1, 1⟩ .klettern false = some .nichtGedeckt := by decide

/-- § 4 Abs 4 und § 5 Abs 3: die Berufsbezeichnung. § 30 Abs 1 Z 2 bestraft die Bezeichnung ohne Befugnis (`Befugnis.strafrahmen`).
@key p4/abs4
@key p5/abs3 -/
def berufsbezeichnung : Bewilligung → String
  | .bergUndSchifuehrer => "Berg- und Schiführer"
  | .canyoningfuehrer => "Canyoningführer"

/-! ## Dienstleistungsfreiheit (§ 6) -/

/-- Lage einer Person, die die Tätigkeit im Rahmen der Dienstleistungsfreiheit ausübt. -/
structure Dienstleister where
  /-- andere begünstigte Person nach § 1 Abs 2 BQ-AnerG, oder ein in einem anderen Bundesland niedergelassener österreichischer
  Bergsportführer (§ 6 Satz 2). -/
  beguenstigt : Bool
  /-- § 13 Abs 1 Z 1: eigenberechtigt. -/
  eigenberechtigt : Bool
  /-- § 13 Abs 1 Z 3: gesundheitlich geeignet und verlässlich. -/
  geeignetUndVerlaesslich : Wertung
  /-- § 13 Abs 1 Z 4: ausreichend haftpflichtversichert. -/
  haftpflichtVersichert : Bool
  /-- Voraussetzungen des 3. Abschnitts des BQ-AnerG. -/
  abschnitt3 : Wertung
  deriving DecidableEq

/-- § 6: Darf die Person im Umfang der §§ 4 bzw. 5 ohne Salzburger Bewilligung tätig sein? Die österreichische Staatsbürgerschaft
(§ 13 Abs 1 Z 2) und die fachliche Befähigung (Z 5) verlangt § 6 nicht. Annahme: Die Tätigkeit bleibt „im Rahmen der unionsrechtlich garantierten
Dienstleistungsfreiheit“ (§ 6); das prüft die Funktion nicht.
@key p6/t1 -/
def dienstleistungZulaessig (stichtag : Datum) (d : Dienstleister) : Option Wertung :=
  ab stichtag <|
    if !d.beguenstigt || !d.eigenberechtigt || !d.haftpflichtVersichert then .nein
    else Wertung.und d.geeignetUndVerlaesslich d.abschnitt3

/-- Ein Dienstleister, der alles erfüllt. -/
def beispielDienstleister : Dienstleister :=
  { beguenstigt := true, eigenberechtigt := true, geeignetUndVerlaesslich := .ja, haftpflichtVersichert := true, abschnitt3 := .ja }

/-- Ohne Versicherung `nein`, auch wenn die Wertungen offen sind; mit Versicherung entscheiden die Wertungen. -/
theorem dienstleistung_grenzen :
    dienstleistungZulaessig ⟨2026, 1, 1⟩ beispielDienstleister = some .ja ∧
    dienstleistungZulaessig ⟨2026, 1, 1⟩
      { beispielDienstleister with haftpflichtVersichert := false, abschnitt3 := .offen } = some .nein ∧
    dienstleistungZulaessig ⟨2026, 1, 1⟩ { beispielDienstleister with abschnitt3 := .offen } = some .offen ∧
    dienstleistungZulaessig ⟨2026, 1, 1⟩ { beispielDienstleister with eigenberechtigt := false } = some .nein ∧
    dienstleistungZulaessig ⟨2011, 3, 31⟩ beispielDienstleister = none := by decide

/-! ## Braucht die Tätigkeit eine Bewilligung? (§§ 1 bis 3, 6) -/

/-- Antwort auf die Frage, ob eine Person ohne Salzburger Bewilligung tätig sein darf. -/
inductive Antwort where
  /-- das Gesetz gilt für die Tätigkeit nicht (§ 1 Abs 2). -/
  | ausserhalbDesGesetzes
  /-- nicht erwerbsmäßig: § 3 Abs 1 verlangt die Bewilligung nur erwerbsmäßig. -/
  | nichtErwerbsmaessig
  /-- ohne Bewilligung zulässig (§ 3 Abs 2 oder § 6). -/
  | ohneBewilligungZulaessig
  /-- eine Bewilligung der Landesregierung ist nötig. -/
  | bewilligungNoetig
  /-- offen. -/
  | offen
  deriving DecidableEq, Repr

/-- § 3 Abs 1 mit § 1 Abs 2, § 2 Z 4, § 3 Abs 2 und § 6: Braucht diese Tätigkeit eine Salzburger Bewilligung? `dienstleistung` ist das
Ergebnis nach § 6 und `schilehrer` das nach § 3 Abs 2; `.nein` heißt jeweils: nicht einschlägig. Ohne Stichtag: Das befristete
Übergangsrecht für Canyoningtouren (§ 32 Abs 3: wer schon vorher an mindestens 30 Tagen erwerbsmäßig Touren durchgeführt hat, durfte
das noch zwei Jahre ab Inkrafttreten) rechnet `Befugnis.canyoningUebergang`, nicht diese Funktion.
@key p3/abs1
@key p1/abs1 -/
def bewilligungFrage (ausgenommen : Wertung) (erwerb : Bool) (schilehrer : Bool) (dienstleistung : Wertung) : Antwort :=
  match ausgenommen with
  | .ja => .ausserhalbDesGesetzes
  | .offen =>
      if !erwerb then .nichtErwerbsmaessig
      else if schilehrer || dienstleistung = .ja then .ohneBewilligungZulaessig
      else .offen
  | .nein =>
      if !erwerb then .nichtErwerbsmaessig
      else if schilehrer then .ohneBewilligungZulaessig
      else match dienstleistung with
        | .ja => .ohneBewilligungZulaessig
        | .nein => .bewilligungNoetig
        | .offen => .offen

/-- Wer nicht erwerbsmäßig führt, braucht keine Bewilligung, gleich wie § 1 Abs 2 ausgeht. -/
theorem nicht_erwerbsmaessig_nie_bewilligung (a : Wertung) (s : Bool) (d : Wertung) :
    bewilligungFrage a false s d ≠ .bewilligungNoetig := by
  cases a <;> simp [bewilligungFrage]

/-- Jeder Ausgang einmal. -/
theorem bewilligungFrage_ausgaenge :
    bewilligungFrage .ja true false .nein = .ausserhalbDesGesetzes ∧
    bewilligungFrage .nein false false .nein = .nichtErwerbsmaessig ∧
    bewilligungFrage .nein true true .nein = .ohneBewilligungZulaessig ∧
    bewilligungFrage .nein true false .ja = .ohneBewilligungZulaessig ∧
    bewilligungFrage .nein true false .nein = .bewilligungNoetig ∧
    bewilligungFrage .offen true false .nein = .offen ∧
    bewilligungFrage .offen true true .nein = .ohneBewilligungZulaessig ∧
    bewilligungFrage .offen true false .ja = .ohneBewilligungZulaessig ∧
    bewilligungFrage .nein true false .offen = .offen := by decide

/-- Flacher Ergebnistyp: nur `offen` wird verfeinert. -/
instance : Verfeinerbar Antwort := Verfeinerbar.flach Antwort.offen

/-- Braucht es eine Bewilligung? Die drei Gründe, aus denen keine nötig ist, geben alle `nein`. -/
def bewilligungNoetigWertung : Antwort → Wertung
  | .bewilligungNoetig => .ja
  | .offen => .offen
  | _ => .nein

example : bewilligungNoetigWertung .bewilligungNoetig = .ja ∧ bewilligungNoetigWertung .offen = .offen ∧
    bewilligungNoetigWertung .nichtErwerbsmaessig = .nein := by decide

/-- **Satz (Monotonie):** Verfeinert man das Ergebnis der Dienstleistungsfreiheit, bleibt `offen` oder die Antwort ändert sich
nicht. -/
theorem bewilligung_monoton_dienstleistung (a : Wertung) (erwerb schilehrer : Bool) :
    Monoton (bewilligungFrage a erwerb schilehrer) := by
  intro d d' h
  change d = .offen ∨ d = d' at h
  show _ = Antwort.offen ∨ _ = _
  rcases h with h | h
  · subst h
    cases a <;> cases erwerb <;> cases schilehrer <;> cases d' <;> first | exact Or.inl rfl | exact Or.inr rfl
  · subst h
    exact Or.inr rfl

/-- **Satz (Monotonie):** Ob eine Bewilligung nötig ist, bleibt bei jeder Entscheidung beider offenen Wertungen bestehen. Der
genannte Grund der Ausnahme kann sich dabei ändern (etwa von ‚nicht erwerbsmäßig‘ zu ‚außerhalb des Gesetzes‘). -/
theorem bewilligung_noetig_monoton (erwerb schilehrer : Bool) :
    Monoton (fun t : Wertung × Wertung => bewilligungNoetigWertung (bewilligungFrage t.1 erwerb schilehrer t.2)) := by
  intro ⟨a, d⟩ ⟨a', d'⟩ ⟨ha, hd⟩
  change a = .offen ∨ a = a' at ha
  change d = .offen ∨ d = d' at hd
  show _ = Wertung.offen ∨ _ = _
  rcases ha with ha | ha <;> rcases hd with hd | hd <;> subst ha <;> subst hd <;> cases erwerb <;> cases schilehrer <;>
    (try cases a) <;> (try cases a') <;> (try cases d) <;> (try cases d') <;> first | exact Or.inl rfl | exact Or.inr rfl

end AustrianLawLean.SbgBSFG.Umfang

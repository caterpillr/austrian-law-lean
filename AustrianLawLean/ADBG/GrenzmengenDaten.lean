import AustrianLawLean.Grundlagen.Datum

/-!
# Anti-Doping-Grenzmengenverordnung 2015: Anlage 1 als Daten

Fassung: RIS, Anti-Doping-Grenzmengenverordnung 2015 (Gesetzesnummer `20009052`), in Kraft seit 1. Jänner 2015.
§ 1 (`NOR40167435`), § 2 (`NOR40167436`), Anlage 1 (`NOR40167437`); Kopf § 0 (`NOR40167438`). Das RIS führt keine
frühere oder spätere Fassung (Stand 29. Dezember 2026). Wortlaut im Zwischenspeicher `.ris-cache/NOR40167437.txt`.

Die Anlage ist eine Tabelle mit Rechtsfolge (sie setzt Grenzmengen fest; § 1 der Verordnung nennt dafür § 22a Abs 7 ADBG 2007, zur Weitergeltung siehe `Grenzmengen.lean`), deshalb
steht sie hier als Daten, nicht als Lean-Logik. Jede Zeile ist ein Stoff mit einer Menge, je Zubereitungsform, wo der
Text sie unterscheidet. Die Menge ist in Mikrogramm (`mg`, `mikrogramm`) oder in Internationalen Einheiten (`ie`),
je nach Angabe im Text. Nach § 28 Abs 7 ADBG 2021 ist die Grenzmenge ‚bezogen auf die Reinsubstanz des Wirkstoffes‘ festzusetzen; die Menge ist
darum eine Eingabe in Reinsubstanz, keine Umrechnung im Modell.

Zusammenstellung: Die Namen folgen dem Text (Synonyme in Klammern). Die Lesart für „ausgenommen Pflaster 67 mg“ (Testosteron):
Pflaster ist eine eigene Form mit 67 mg, nicht eine Ausnahme von der Grenzmenge.

Die Zeile „Andere exogene anabol-androgen wirkende Steroide 100 mg“ ist eine Auffangzeile (`auffang := true`).
Sie gilt nur für Stoffe der Gruppe „exogene anabol-androgen wirkende Steroide“, die nicht namentlich genannt sind.
Ob ein Stoff dieser Gruppe angehört, ist eine Eingabe des Aufrufers.

## Geltungsbeginn

Die Verordnung gilt seit 1. Jänner 2015 (§ 2 Abs 1). Ihre Vorgängerin, die Verordnung 2010, ist mit Ablauf des 31. Dezember 2014 außer Kraft getreten (§ 2 Abs 2). Die Anlage gilt also für Besitz ab 2015; für den Gebrauch im Rahmen des ADBG 2021 (ab 1. Jänner 2021) siehe `Grenzmengen.lean`.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.ADBG.GrenzmengenDaten

/-- Gruppe der Anlage 1: 1 anabole Substanzen, 2 Peptidhormone und verwandte, 3 Hormone und Stoffwechsel-Modulatoren. -/
inductive Gruppe where
  | anabol
  | peptid
  | hormon
  deriving DecidableEq, Repr

/-- Zubereitungsform, wo die Anlage unterscheidet. `alle`: keine Unterscheidung. -/
inductive Form where
  | alle
  | depot
  | andere
  | pflaster
  deriving DecidableEq, Repr

/-- Einheit der Menge: Mikrogramm (für mg-Angaben umgerechnet) oder Internationale Einheiten. -/
inductive Einheit where
  | mikrogramm
  | ie
  deriving DecidableEq, Repr

/-- Eine Zeile der Anlage. `menge` in der Einheit `einheit`. -/
structure Eintrag where
  name : String
  gruppe : Gruppe
  form : Form
  menge : Nat
  einheit : Einheit
  auffang : Bool
  deriving Repr

/-- Milligramm in Mikrogramm. -/
def mg (n : Nat) : Nat := 1000 * n

/-- Anlage 1, Gruppe 1.1.a: exogene anabol-androgene Steroide (Angaben in mg). -/
def exogeneSteroide : List Eintrag := [
  ⟨"1-Androstendiol", .anabol, .alle, mg 3000, .mikrogramm, false⟩,
  ⟨"1-Androstendion", .anabol, .alle, mg 3000, .mikrogramm, false⟩,
  ⟨"Bolandiol", .anabol, .alle, mg 3000, .mikrogramm, false⟩,
  ⟨"Bolasteron", .anabol, .alle, mg 150, .mikrogramm, false⟩,
  ⟨"Boldenon", .anabol, .alle, mg 1500, .mikrogramm, false⟩,
  ⟨"Boldion", .anabol, .alle, mg 3000, .mikrogramm, false⟩,
  ⟨"Calusteron", .anabol, .alle, mg 150, .mikrogramm, false⟩,
  ⟨"Clostebol", .anabol, .alle, mg 80, .mikrogramm, false⟩,
  ⟨"Danazol", .anabol, .alle, mg 3000, .mikrogramm, false⟩,
  ⟨"Dehydrochlormethyltestosteron", .anabol, .alle, mg 150, .mikrogramm, false⟩,
  ⟨"Desoxymethyltestosteron", .anabol, .alle, mg 150, .mikrogramm, false⟩,
  ⟨"Drostanolon", .anabol, .alle, mg 1015, .mikrogramm, false⟩,
  ⟨"Ethylestrenol", .anabol, .alle, mg 450, .mikrogramm, false⟩,
  ⟨"Fluoxymesteron", .anabol, .alle, mg 150, .mikrogramm, false⟩,
  ⟨"Formebolon", .anabol, .alle, mg 150, .mikrogramm, false⟩,
  ⟨"Furazabol", .anabol, .alle, mg 150, .mikrogramm, false⟩,
  ⟨"Gestrinon", .anabol, .alle, mg 45, .mikrogramm, false⟩,
  ⟨"4-Hydroxytestosteron", .anabol, .alle, mg 1500, .mikrogramm, false⟩,
  ⟨"Mestanolon", .anabol, .alle, mg 450, .mikrogramm, false⟩,
  ⟨"Mesterolon", .anabol, .alle, mg 1500, .mikrogramm, false⟩,
  ⟨"Metandienon", .anabol, .alle, mg 150, .mikrogramm, false⟩,
  ⟨"Metenolon", .anabol, .alle, mg 150, .mikrogramm, false⟩,
  ⟨"Methandriol", .anabol, .alle, mg 150, .mikrogramm, false⟩,
  ⟨"Methasteron", .anabol, .alle, mg 150, .mikrogramm, false⟩,
  ⟨"Methyldienolon", .anabol, .alle, mg 45, .mikrogramm, false⟩,
  ⟨"Methyl-1-testosteron", .anabol, .alle, mg 150, .mikrogramm, false⟩,
  ⟨"Methylnortestosteron", .anabol, .alle, mg 150, .mikrogramm, false⟩,
  ⟨"Methyltrienolon", .anabol, .alle, mg 45, .mikrogramm, false⟩,
  ⟨"Methyltestosteron", .anabol, .alle, mg 450, .mikrogramm, false⟩,
  ⟨"Miboleron", .anabol, .alle, mg 150, .mikrogramm, false⟩,
  ⟨"Nandrolon", .anabol, .alle, mg 45, .mikrogramm, false⟩,
  ⟨"19-Norandrostendion", .anabol, .alle, mg 3000, .mikrogramm, false⟩,
  ⟨"Norboleton", .anabol, .alle, mg 450, .mikrogramm, false⟩,
  ⟨"Norclostebol", .anabol, .alle, mg 1500, .mikrogramm, false⟩,
  ⟨"Norethandrolon", .anabol, .alle, mg 450, .mikrogramm, false⟩,
  ⟨"Oxabolon", .anabol, .alle, mg 75, .mikrogramm, false⟩,
  ⟨"Oxandrolon", .anabol, .alle, mg 150, .mikrogramm, false⟩,
  ⟨"Oxymesteron", .anabol, .alle, mg 150, .mikrogramm, false⟩,
  ⟨"Oxymetholon", .anabol, .alle, mg 150, .mikrogramm, false⟩,
  ⟨"Prostanozol", .anabol, .alle, mg 1500, .mikrogramm, false⟩,
  ⟨"Quinbolon", .anabol, .alle, mg 1500, .mikrogramm, false⟩,
  ⟨"Stanozolol", .anabol, .alle, mg 100, .mikrogramm, false⟩,
  ⟨"Stenbolon", .anabol, .alle, mg 1500, .mikrogramm, false⟩,
  ⟨"1-Testosteron", .anabol, .alle, mg 1500, .mikrogramm, false⟩,
  ⟨"Tetrahydrogestrinon", .anabol, .alle, mg 45, .mikrogramm, false⟩,
  ⟨"Trenbolon", .anabol, .alle, mg 150, .mikrogramm, false⟩,
  ⟨"Andere exogene anabol-androgen wirkende Steroide", .anabol, .alle, mg 100, .mikrogramm, true⟩
]

/-- Anlage 1, Gruppe 1.1.b: endogene anabol-androgene Steroide. -/
def endogeneSteroide : List Eintrag := [
  ⟨"Androstendiol", .anabol, .alle, mg 3000, .mikrogramm, false⟩,
  ⟨"Androstendion", .anabol, .alle, mg 3000, .mikrogramm, false⟩,
  ⟨"Androstanolon (synonym Dihydrotestosteron)", .anabol, .alle, mg 1500, .mikrogramm, false⟩,
  ⟨"Prasteron (synonym Dehydroepiandrosteron, DHEA)", .anabol, .depot, mg 144, .mikrogramm, false⟩,
  ⟨"Prasteron (synonym Dehydroepiandrosteron, DHEA)", .anabol, .andere, mg 3000, .mikrogramm, false⟩,
  ⟨"Testosteron", .anabol, .depot, mg 632, .mikrogramm, false⟩,
  ⟨"Testosteron", .anabol, .andere, mg 1500, .mikrogramm, false⟩,
  ⟨"Testosteron", .anabol, .pflaster, mg 67, .mikrogramm, false⟩
]

/-- Anlage 1, Gruppe 1.2: andere anabole Stoffe. -/
def andereAnabole : List Eintrag := [
  ⟨"Clenbuterol", .anabol, .alle, mg 2, .mikrogramm, false⟩,
  ⟨"Selektive Androgen-Rezeptoren-Modulatoren (SARMs)", .anabol, .alle, mg 90, .mikrogramm, false⟩,
  ⟨"Tibolon", .anabol, .alle, mg 75, .mikrogramm, false⟩,
  ⟨"Zeranol", .anabol, .alle, 4500, .mikrogramm, false⟩,
  ⟨"Zilpaterol", .anabol, .alle, 4500, .mikrogramm, false⟩
]

/-- Anlage 1, Gruppe 2: Peptidhormone, Wachstumsfaktoren, verwandte Substanzen und Mimetika. -/
def peptide : List Eintrag := [
  ⟨"Humane und rekombinante Epoetine", .peptid, .alle, 24000, .ie, false⟩,
  ⟨"Darbepoetin alfa", .peptid, .alle, 120, .mikrogramm, false⟩,
  ⟨"Methoxy-Polyethylenglycol-Epoetin beta", .peptid, .alle, 90, .mikrogramm, false⟩,
  ⟨"Peginesatid (synonym Hematid)", .peptid, .alle, mg 1, .mikrogramm, false⟩,
  ⟨"FG-4592", .peptid, .alle, mg 100, .mikrogramm, false⟩,
  ⟨"Choriongonadotropin (HCG)", .peptid, .alle, 24000, .ie, false⟩,
  ⟨"Choriogonadotropin alfa", .peptid, .alle, 6500, .ie, false⟩,
  ⟨"Lutropin alfa", .peptid, .alle, 2250, .ie, false⟩,
  ⟨"Corticotropin", .peptid, .alle, 1200, .ie, false⟩,
  ⟨"Tetracosactid", .peptid, .depot, mg 12, .mikrogramm, false⟩,
  ⟨"Tetracosactid", .peptid, .andere, 250, .mikrogramm, false⟩,
  ⟨"Somatropin", .peptid, .alle, mg 16, .mikrogramm, false⟩,
  ⟨"Mecasermin", .peptid, .alle, mg 216, .mikrogramm, false⟩,
  ⟨"Wachstumshormon Releasing Faktoren", .peptid, .alle, 1500, .mikrogramm, false⟩,
  ⟨"IGF-1 Analoga", .peptid, .alle, mg 3, .mikrogramm, false⟩
]

/-- Anlage 1, Gruppe 3: Hormone und Stoffwechsel-Modulatoren (Angaben in mg, Insuline in IE). -/
def hormone : List Eintrag := [
  ⟨"Anastrozol", .hormon, .alle, mg 30, .mikrogramm, false⟩,
  ⟨"Androsta-1,4,6-triene-3,17-dion", .hormon, .alle, mg 450, .mikrogramm, false⟩,
  ⟨"4-Androstene-3,6,17-trion", .hormon, .alle, mg 3000, .mikrogramm, false⟩,
  ⟨"Letrozol", .hormon, .alle, mg 75, .mikrogramm, false⟩,
  ⟨"Aminoglutethimid", .hormon, .alle, mg 30000, .mikrogramm, false⟩,
  ⟨"Exemestan", .hormon, .alle, mg 750, .mikrogramm, false⟩,
  ⟨"Formestan", .hormon, .alle, mg 600, .mikrogramm, false⟩,
  ⟨"Testolacton", .hormon, .alle, mg 6000, .mikrogramm, false⟩,
  ⟨"Raloxifen", .hormon, .alle, mg 1680, .mikrogramm, false⟩,
  ⟨"Tamoxifen", .hormon, .alle, mg 600, .mikrogramm, false⟩,
  ⟨"Toremifen", .hormon, .alle, mg 1800, .mikrogramm, false⟩,
  ⟨"Clomifen", .hormon, .alle, mg 500, .mikrogramm, false⟩,
  ⟨"Cyclofenil", .hormon, .alle, mg 4200, .mikrogramm, false⟩,
  ⟨"Fulvestrant", .hormon, .alle, mg 250, .mikrogramm, false⟩,
  ⟨"Stamulumab", .hormon, .alle, mg 450, .mikrogramm, false⟩,
  ⟨"Insuline", .hormon, .alle, 400, .ie, false⟩,
  ⟨"Trimetazidin", .hormon, .alle, mg 1100, .mikrogramm, false⟩,
  ⟨"PPAR-delta-Agonisten", .hormon, .alle, mg 75, .mikrogramm, false⟩,
  ⟨"AMPK-Axen-Agonisten", .hormon, .alle, mg 7000, .mikrogramm, false⟩
]

/-- Die ganze Anlage 1 in der Reihenfolge des Textes. -/
def eintraege : List Eintrag :=
  exogeneSteroide ++ endogeneSteroide ++ andereAnabole ++ peptide ++ hormone

/-- Beginn der Verordnung 2015 (§ 2 Abs 1). Für Besitz davor ist die Anlage nicht die geltende (Verordnung 2010). -/
def verordnungBeginn : Grundlagen.Datum := { jahr := 2015, monat := 1, tag := 1 }

/-- Die Anlage, wie sie für einen Stichtag gilt: vor dem 1. Jänner 2015 keine Zeile (der Aufrufer
    entscheidet dann, ob der Fall offen ist). -/
def eintraegeFuer (stichtag : Grundlagen.Datum) : List Eintrag :=
  if Grundlagen.Datum.lt stichtag verordnungBeginn then [] else eintraege

/-- Vor 1. Jänner 2015 ist die Anlage leer; am 1. Jänner 2015 gilt sie. -/
example : (eintraegeFuer ⟨2014, 12, 31⟩).length = 0 := by decide
example : (eintraegeFuer ⟨2015, 1, 1⟩).length = eintraege.length := by decide

end AustrianLawLean.ADBG.GrenzmengenDaten

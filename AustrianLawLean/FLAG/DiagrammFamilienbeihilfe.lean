import AustrianLawLean.SPG.DiagrammFingerabdruecke
import AustrianLawLean.FLAG.Ausland
import AustrianLawLean.FLAG.Staatsbuergerschaft

/-!
# Entscheidungsbaum ‚Bekomme ich Familienbeihilfe?‘

Der Baum zu §§ 2 bis 5 FLAG 1967 führt mit höchstens zehn Fragen zum Ergebnis. Er gilt für Eltern, Großeltern, Adoptiv-, Stief- und Pflegeeltern (§ 2 Abs 3).
Er stimmt mit den Modulen überein (`beihilfe_baum_wie_modell`). Bei den Gründen nach § 2 Abs 1 lit c bis e, g und i bis l nimmt der Beweis die Antwort als gegeben, ebenso beim Haushalt und beim Unterhalt. Diese Regeln stehen in eigenen Modulen (`FLAG.Ueberbrueckung`, `FLAG.Verlaengerung`, `FLAG.Freiwilligendienst`, `FLAG.Ausschluss`) und im Fragetext. Was unbekannt ist, führt aus dem Baum hinaus zu `none`, im Bild steht dafür der Rat in der Überschrift.

## Befunde

* **Befund:** Lebt das Kind bei Ihnen, kommt es nicht darauf an, wer zahlt (`beihilfe_baum_getrennt`). Wer nur zahlt, bekommt die Beihilfe erst, wenn das Kind bei niemandem wohnt, der sie bekommen kann.
* **Befund:** Bei der Tante oder dem Nachbarn gibt es für ein Kind keine Beihilfe, wenn es nicht ihr Pflegekind ist (`beihilfe_baum_verhaeltnis`).
* **Befund:** Mit 24 endet die Beihilfe für die gewöhnliche Ausbildung, bei erheblicher Behinderung mit 25 (`beihilfe_baum_alter`).

## Nicht modelliert

* Welche Verlängerungen und Übergangszeiten im Einzelnen gelten; der Baum nennt sie in einer Frage. Siehe `FLAG.Verlaengerung`, `FLAG.Ueberbrueckung` und `FLAG.Freiwilligendienst`.
* Kinder, die die Beihilfe selbst bekommen; siehe `FLAG.Waisen`.
* Wer von zwei Eltern im selben Haushalt Vorrang hat; siehe `FLAG.Anspruchsberechtigte`.
* Die Ausgleichszahlung bei einer niedrigeren ausländischen Beihilfe; siehe `FLAG.Ausland`.
* Höhe und Kürzung wegen des Einkommens des Kindes; siehe `FLAG.Familienbeihilfe`.
* Die Verordnung (EG) 883/2004, etwa für Grenzgänger. Der Text unter dem Bild weist darauf hin.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 2, 3, 4, 5 FLAG 1967 als Entscheidungsbaum | `beihilfe_baum_wie_modell`, `beihilfe_baum_verhaeltnis`, `beihilfe_baum_getrennt`, `beihilfe_baum_alter`, `beihilfe_baum_hindernisse`, `beihilfe_baum_jedes_blatt`, `beihilfe_baum_antwort_hat_pfeil`, `beihilfe_baum_fundstellen`

set_option autoImplicit false

namespace AustrianLawLean.FLAG.DiagrammFamilienbeihilfe

open Grundlagen (Datum)
open Grundlagen.Diagramm
open Grundlagen.DiagrammLinks (docs risOderLeer alleKnotenVerlinkt)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung
open Grundlagen.WertungSchnittstelle
open SPG.DiagrammFingerabdruecke (Frage Baum auswerten ohneDoppelte knoten antwortenHabenPfeil)
open Staatsbuergerschaft (Status)

/-! ## Der Baum -/

/-- Was man über die Person und das Kind weiß. -/
structure Lage where
  /-- Wohnsitz oder gewöhnlicher Aufenthalt und Lebensmittelpunkt in Österreich. -/
  lebtHier : Wertung
  /-- Eigenes, Enkel-, Wahl-, Stief- oder Pflegekind. -/
  istKind : Wertung
  haushalt : Wertung
  /-- Er trägt überwiegend die Kosten, und das Kind gehört zu keinem Haushalt einer Person, die Anspruch hat. -/
  zahltAllein : Wertung
  minderjaehrig : Wertung
  /-- Volljährig, in Ausbildung und innerhalb der Grenzen des § 2 Abs 1 lit b oder h. -/
  ausbildung : Wertung
  /-- Ein anderer Grund nach § 2 Abs 1. -/
  andererGrund : Wertung
  aufenthaltsrecht : Wertung
  grundversorgung : Wertung
  /-- Ausschluss nach § 4 Abs 1 oder § 5 Abs 2 bis 4. -/
  ausgeschlossen : Wertung
  deriving DecidableEq, Repr

inductive Blatt where
  | imAusland
  | fremdesKind
  | jemandAnderer
  | derzeitKeinGrund
  | keinAufenthaltsrecht
  | grundversorgung
  | ausgeschlossen
  | ja
  deriving DecidableEq, Repr

def flag2 : String := "NOR40280887"
def flag3 : String := "NOR40280893"
def flag5 : String := "NOR40269644"
def flag10 : String := "NOR40169865"

def fragLebtHier : Frage Lage := ⟨"lebthier", "Wohnen Sie in Österreich, und haben Sie\nhier Ihren Lebensmittelpunkt?\n(Ja auch bei Vertriebenen aus der Ukraine,\ndie hier wohnen, und bei Dienst im Ausland\nfür Bund, Land oder Gemeinde.)", Lage.lebtHier, flag2⟩
def fragIstKind : Frage Lage := ⟨"istkind", "Ist es Ihr Kind oder Enkelkind,\nIhr Adoptiv-, Stief- oder Pflegekind?", Lage.istKind, flag2⟩
def fragHaushalt : Frage Lage := ⟨"haushalt", "Lebt das Kind mit Ihnen\nin einem gemeinsamen Haushalt?\n(Ja auch, wenn es nur vorübergehend oder\nwegen seiner Arbeit woanders wohnt. Bei Pflege\nin einem Heim: ja, wenn Sie dafür mindestens\ndie Höhe der Beihilfe samt Zuschlag zahlen.)", Lage.haushalt, flag2⟩
def fragZahltAllein : Frage Lage := ⟨"zahltallein", "Tragen Sie den Unterhalt zu mehr als der Hälfte,\nund lebt das Kind auch bei niemand anderem,\nder die Beihilfe bekommen kann?", Lage.zahltAllein, flag2⟩
def fragMinderjaehrig : Frage Lage := ⟨"minderjaehrig", "Ist das Kind unter 18?", Lage.minderjaehrig, flag2⟩
def fragAusbildung : Frage Lage := ⟨"ausbildung", "Ist das Kind unter 24 (bei erheblicher\nBehinderung unter 25) und in Ausbildung?\nEin Studium zählt ohne erhebliche Behinderung nur, wenn\n• die Mindestzeit je Abschnitt höchstens um\nein Semester überschritten ist und\n• es ab dem zweiten Jahr einen Nachweis gibt:\n16 ECTS-Punkte, acht Semesterstunden\noder die ganze Eingangsphase.\nEine Krankheit, ein eigenes Kind oder ein\nAuslandsstudium kann beides verlängern.", Lage.ausbildung, flag2⟩
def fragAndererGrund : Frage Lage := ⟨"anderergrund", "Trifft eines davon zu?\n• Das Kind kann sich wegen einer Behinderung,\ndie vor 21 begann (in Ausbildung: vor 25),\nauf Dauer nicht selbst erhalten.\n• Es ist unter 24 (bei erheblicher Behinderung\nunter 25) und hat die Schule vor höchstens\nvier Monaten abgeschlossen.\n• Es ist unter 24 und wartet nach Schule, Präsenz-\noder Zivildienst auf den nächstmöglichen\nAusbildungsbeginn (nach der Schule bei\nerheblicher Behinderung unter 25).\n• Es macht ein Freiwilliges Sozialjahr oder Ähnliches.\n• Es ist 24, noch in Ausbildung, und es gilt eine\nVerlängerung, etwa wegen Zivildienst oder Baby.", Lage.andererGrund, flag2⟩
def fragAufenthaltsrecht : Frage Lage := ⟨"aufenthaltsrecht", "Gilt für Sie und für das Kind je eines davon?\n• österreichische Staatsbürgerschaft\n• Aufenthaltsrecht als Bürger von EU, EWR, Schweiz\n• Aufenthaltstitel\n• Asyl, subsidiärer Schutz oder\nSchutz als Vertriebener aus der Ukraine\n(Asylverfahren oder Visum genügen nicht.)", Lage.aufenthaltsrecht, flag3⟩
def fragGrundversorgung : Frage Lage := ⟨"grundversorgung", "Bekommen Sie oder das Kind\nLeistungen aus der Grundversorgung?\n(Ist das Kind erheblich behindert, zählt nur,\nob das Kind sie bekommt.)", Lage.grundversorgung, flag2⟩
def fragAusgeschlossen : Frage Lage := ⟨"ausgeschlossen", "Trifft eines davon zu?\n• Das Kind lebt ständig außerhalb\nvon EU, EWR und Schweiz.\n• Im Ausland besteht für das Kind\nAnspruch auf eine ähnliche Beihilfe.\n• Der Ehepartner des Kindes, auch ein\nfrüherer, muss ihm Unterhalt zahlen.", Lage.ausgeschlossen, flag5⟩

def baum : Baum Lage Blatt :=
  let hindernisse : Baum Lage Blatt := .frage fragAufenthaltsrecht (.frage fragGrundversorgung (.blatt .grundversorgung) (.frage fragAusgeschlossen (.blatt .ausgeschlossen) (.blatt .ja))) (.blatt .keinAufenthaltsrecht)
  let alter : Baum Lage Blatt := .frage fragMinderjaehrig hindernisse (.frage fragAusbildung hindernisse (.frage fragAndererGrund hindernisse (.blatt .derzeitKeinGrund)))
  .frage fragLebtHier (.frage fragIstKind (.frage fragHaushalt alter (.frage fragZahltAllein alter (.blatt .jemandAnderer))) (.blatt .fremdesKind)) (.blatt .imAusland)

/-! ## Vergleich mit dem Modell -/

/-- Wie die Person zum Kind steht. -/
inductive Verhaeltnis where
  /-- Kind, Enkel oder Urenkel. -/
  | nachkomme
  /-- Adoptivkind oder dessen Nachkomme. -/
  | wahlkind
  | stiefkind
  /-- `wieEltern`: Es ist ein Pflegekind im Sinn des bürgerlichen Rechts, mit einer Bindung wie zwischen Eltern und Kind. -/
  | pflegekind (wieEltern : Wertung)
  /-- In Krisenpflege im Auftrag des Kinder- und Jugendhilfeträgers. -/
  | krisenpflegekind
  /-- Etwa Nichte, Neffe, Geschwister oder Nachbarskind ohne Pflegeverhältnis. -/
  | anderes
  deriving DecidableEq, Repr

/-- § 2 Abs 3 und 3a: Ist es ein Kind dieser Person im Sinn des Gesetzes?
    * @key 10008220/p2/abs3/lita
    * @key 10008220/p2/abs3/litb
    * @key 10008220/p2/abs3/litc
    * @key 10008220/p2/abs3/litd
    * @key 10008220/p2/abs3a/satz1
    * @key 10008220/p2/abs3a/satz2 -/
def Verhaeltnis.istKind : Verhaeltnis → Wertung
  | .nachkomme | .wahlkind | .stiefkind | .krisenpflegekind => ja
  | .pflegekind wieEltern => wieEltern
  | .anderes => nein

/-- Eine Person, die für ein Kind Familienbeihilfe will. -/
structure Fall where
  tag : Datum
  person : Status
  kindStatus : Status
  wohntHier : Wertung
  /-- Engere persönliche und wirtschaftliche Beziehungen zu Österreich (§ 2 Abs 8). -/
  mittelpunktHier : Wertung
  verhaeltnis : Verhaeltnis
  imHaushalt : Bool
  traegtUnterhalt : Bool
  /-- Das Kind gehört zum Haushalt einer anderen Person, die Anspruch hat. -/
  beiAndererPerson : Bool
  kind : Familienbeihilfe.Kind
  studiumOderLehre : Option Familienbeihilfe.Ausbildung
  /-- Ein Grund nach § 2 Abs 1 lit c bis e, g oder i bis l. -/
  andererGrund : Wertung
  grundversorgung : Ausschluss.Grundversorgung
  unterhaltVomEhepartner : Bool
  aufenthaltKind : Ausland.Aufenthalt
  auslandsbeihilfe : Option Ausland.Beihilfenstaat
  /-- Dienst im Ausland für Bund, Land oder Gemeinde (§ 53 Abs 5). -/
  auslandsdienst : Bool

/-- `none` heißt im Modul `Ausland`: hängt vom Unionsrecht oder von einem Abkommen ab. -/
def Fall.ausgeschlossen (f : Fall) : Wertung := match Ausland.kindAusgeschlossen f.unterhaltVomEhepartner f.aufenthaltKind f.auslandsbeihilfe f.auslandsdienst with
  | none => offen
  | some b => ofBool b

/-- §§ 2 bis 5: Besteht der Anspruch? Aus den Modulen `Familienbeihilfe`, `Staatsbuergerschaft`, `Ausschluss` und `Ausland`. -/
def Fall.anspruch (f : Fall) : Wertung :=
  und (und f.wohntHier (f.person.lebensmittelpunktInOesterreich f.tag f.mittelpunktHier)) (und f.verhaeltnis.istKind (und (ofBool (Familienbeihilfe.hatAnspruch f.imHaushalt f.traegtUnterhalt f.beiAndererPerson))
    (und (oder (ofBool (Familienbeihilfe.anspruch f.kind f.studiumOderLehre).besteht) f.andererGrund)
      (und (Staatsbuergerschaft.beideGenuegen f.person f.kindStatus f.tag) (und (nicht (Ausschluss.grundversorgungSchliesstAus f.tag f.grundversorgung)) (nicht f.ausgeschlossen))))))

/-- Was der Baum zu diesem Fall fragt. -/
def lageZu (f : Fall) : Lage where
  lebtHier := und f.wohntHier (f.person.lebensmittelpunktInOesterreich f.tag f.mittelpunktHier)
  istKind := f.verhaeltnis.istKind
  haushalt := ofBool f.imHaushalt
  zahltAllein := ofBool (f.traegtUnterhalt && !f.beiAndererPerson)
  minderjaehrig := ofBool (decide (f.kind.alter < 18))
  ausbildung := ofBool (Familienbeihilfe.anspruch f.kind f.studiumOderLehre).besteht
  andererGrund := f.andererGrund
  aufenthaltsrecht := Staatsbuergerschaft.beideGenuegen f.person f.kindStatus f.tag
  grundversorgung := Ausschluss.grundversorgungSchliesstAus f.tag f.grundversorgung
  ausgeschlossen := f.ausgeschlossen

set_option maxHeartbeats 800000 in
/-- **Satz:** Der Baum endet genau dann bei ‚Ja‘, wenn die Module den Anspruch bejahen. Endet er bei einem anderen Kasten, verneinen sie ihn. -/
theorem beihilfe_baum_wie_modell (f : Fall) :
    (auswerten (lageZu f) baum = some .ja ↔ f.anspruch = ja) ∧ (∀ b, auswerten (lageZu f) baum = some b → b ≠ .ja → f.anspruch = nein) := by
  have hm : decide (f.kind.alter < 18) = true → (Familienbeihilfe.anspruch f.kind f.studiumOderLehre).besteht = true := by
    intro h
    have h' : f.kind.alter < 18 := by simpa using h
    simp [Familienbeihilfe.anspruch, h', Familienbeihilfe.Anspruch.besteht]
  simp only [Fall.anspruch, lageZu, Familienbeihilfe.hatAnspruch]
  revert hm
  generalize und f.wohntHier (f.person.lebensmittelpunktInOesterreich f.tag f.mittelpunktHier) = a
  generalize f.verhaeltnis.istKind = v
  generalize f.imHaushalt = b
  generalize (f.traegtUnterhalt && !f.beiAndererPerson) = c
  generalize decide (f.kind.alter < 18) = d
  generalize (Familienbeihilfe.anspruch f.kind f.studiumOderLehre).besteht = e
  generalize f.andererGrund = g
  generalize Staatsbuergerschaft.beideGenuegen f.person f.kindStatus f.tag = h
  generalize Ausschluss.grundversorgungSchliesstAus f.tag f.grundversorgung = i
  generalize f.ausgeschlossen = k
  intro hm
  simp only [baum, auswerten, fragLebtHier, fragIstKind, fragHaushalt, fragZahltAllein, fragMinderjaehrig, fragAusbildung, fragAndererGrund, fragAufenthaltsrecht, fragGrundversorgung, fragAusgeschlossen]
  cases a <;> try (simp [und]; done)
  all_goals cases v <;> try (simp [und]; done)
  all_goals cases b <;> cases c <;> try (simp [und, oder, ofBool]; done)
  all_goals cases d <;> cases e <;> try (simp at hm; done)
  all_goals cases g <;> try (simp [und, oder, ofBool]; done)
  all_goals cases h <;> try (simp [und, oder, ofBool]; done)
  all_goals cases i <;> cases k <;> simp [und, oder, nicht, ofBool]

/-- Eine Österreicherin in Wien mit ihrem achtjährigen Kind im gemeinsamen Haushalt. -/
def mutterMitKind : Fall where
  tag := ⟨2027, 1, 11⟩
  person := .oesterreich
  kindStatus := .oesterreich
  wohntHier := ja
  mittelpunktHier := ja
  verhaeltnis := .nachkomme
  imHaushalt := true
  traegtUnterhalt := false
  beiAndererPerson := false
  kind := ⟨8, false⟩
  studiumOderLehre := none
  andererGrund := nein
  grundversorgung := ⟨none, none, false, false, true⟩
  unterhaltVomEhepartner := false
  aufenthaltKind := .inland
  auslandsbeihilfe := none
  auslandsdienst := false

def ergebnisse (l : List Fall) : List (Option Blatt) := l.map (fun f => auswerten (lageZu f) baum)

/-- **Befund:** Enkel, Adoptiv-, Stief-, Pflege- und Krisenpflegekinder zählen wie eigene. Wohnt die Nichte bei der Tante, hängt es davon ab, ob sie ihr Pflegekind ist. -/
theorem beihilfe_baum_verhaeltnis :
    ergebnisse ([Verhaeltnis.nachkomme, .wahlkind, .stiefkind, .krisenpflegekind, .pflegekind ja, .pflegekind offen, .pflegekind nein, .anderes].map (fun v => { mutterMitKind with verhaeltnis := v })) =
      [some .ja, some .ja, some .ja, some .ja, some .ja, none, some .fremdesKind, some .fremdesKind] := by
  decide

/-- **Befund:** Bei getrennten Eltern zählt, bei wem das Kind lebt, nicht wer zahlt. -/
theorem beihilfe_baum_getrennt :
    let vater := { mutterMitKind with imHaushalt := false, traegtUnterhalt := true, beiAndererPerson := true }
    ergebnisse [mutterMitKind, { mutterMitKind with beiAndererPerson := true }, vater, { vater with beiAndererPerson := false }, { vater with traegtUnterhalt := false, beiAndererPerson := false }, { mutterMitKind with wohntHier := nein }, { mutterMitKind with mittelpunktHier := nein }, { mutterMitKind with mittelpunktHier := nein, person := .vertrieben nein }] =
      [some .ja, some .ja, some .jemandAnderer, some .ja, some .jemandAnderer, some .imAusland, some .imAusland, some .ja] := by
  decide

/-- **Befund:** Ab 18 braucht es einen Grund, meist eine Ausbildung. Sie zählt bis 24, bei erheblicher Behinderung bis 25. -/
theorem beihilfe_baum_alter :
    let studentin := { mutterMitKind with kind := ⟨22, false⟩, studiumOderLehre := some ⟨true, 0, false, true⟩ }
    ergebnisse [{ mutterMitKind with kind := ⟨17, false⟩ }, { mutterMitKind with kind := ⟨18, false⟩ }, studentin, { studentin with kind := ⟨23, false⟩ }, { studentin with kind := ⟨24, false⟩ }, { studentin with kind := ⟨24, true⟩ }, { studentin with kind := ⟨25, true⟩ }, { studentin with kind := ⟨24, false⟩, andererGrund := ja }, { studentin with kind := ⟨24, false⟩, andererGrund := offen }] =
      [some .ja, some .derzeitKeinGrund, some .ja, some .ja, some .derzeitKeinGrund, some .ja, some .derzeitKeinGrund, some .ja, none] := by
  decide

/-- **Befund:** Aufenthaltsrecht, Grundversorgung, ausländische Beihilfe und Unterhalt vom Ehepartner. In EU-Fällen entscheidet das Unionsrecht, der Baum gibt dann keine Antwort. -/
theorem beihilfe_baum_hindernisse :
    ergebnisse [{ mutterMitKind with kindStatus := .asylwerber }, { mutterMitKind with person := .sonst }, { mutterMitKind with person := .asyl, kindStatus := .asyl }, { mutterMitKind with grundversorgung := ⟨some ⟨2026, 5, 4⟩, none, false, false, true⟩ }, { mutterMitKind with grundversorgung := ⟨some ⟨2026, 5, 4⟩, none, true, false, true⟩ }, { mutterMitKind with unterhaltVomEhepartner := true, kind := ⟨17, false⟩ },
      { mutterMitKind with aufenthaltKind := .drittstaat }, { mutterMitKind with aufenthaltKind := .ewrStaat }, { mutterMitKind with auslandsbeihilfe := some .drittstaat }, { mutterMitKind with auslandsbeihilfe := some .euEwrSchweiz }, { mutterMitKind with aufenthaltKind := .drittstaat, auslandsdienst := true }] =
      [some .keinAufenthaltsrecht, some .keinAufenthaltsrecht, some .ja, some .grundversorgung, some .ja, some .ausgeschlossen, some .ausgeschlossen, some .ja, some .ausgeschlossen, none, none] := by
  decide

/-- **Satz:** Jedes Ergebnis ist erreichbar. -/
theorem beihilfe_baum_jedes_blatt :
    [(⟨nein, ja, ja, ja, ja, ja, ja, ja, ja, ja⟩ : Lage), ⟨ja, nein, ja, ja, ja, ja, ja, ja, ja, ja⟩, ⟨ja, ja, nein, nein, ja, ja, ja, ja, ja, ja⟩, ⟨ja, ja, ja, ja, nein, nein, nein, ja, ja, ja⟩, ⟨ja, ja, ja, ja, ja, ja, ja, nein, ja, ja⟩, ⟨ja, ja, ja, ja, ja, ja, ja, ja, ja, ja⟩, ⟨ja, ja, ja, ja, ja, ja, ja, ja, nein, ja⟩, ⟨ja, ja, ja, ja, ja, ja, ja, ja, nein, nein⟩].map (auswerten · baum) =
      [some .imAusland, some .fremdesKind, some .jemandAnderer, some .derzeitKeinGrund, some .keinAufenthaltsrecht, some .grundversorgung, some .ausgeschlossen, some .ja] := by
  decide

/-! ## Die Zeichnung -/

def Blatt.text : Blatt → String
  | .imAusland => "Arbeiten Sie in Österreich und leben in\neinem anderen EU- oder EWR-Staat oder der\nSchweiz? Dann gilt meist EU-Recht, fragen\nSie das Finanzamt. Sonst in der Regel nein."
  | .fremdesKind => "In der Regel nein. Sorgen Sie für das Kind\nwie eine Mutter oder ein Vater, kann es Ihr\nPflegekind sein. Fragen Sie das Finanzamt."
  | .jemandAnderer => "Nein. Anspruch hat, wer mit\ndem Kind im Haushalt lebt."
  | .derzeitKeinGrund => "Derzeit nein. Beginnt das Kind vor 24\n(bei erheblicher Behinderung vor 25) wieder\neine Ausbildung, stellen Sie den Antrag neu."
  | .keinAufenthaltsrecht => "In der Regel nein. Fehlt nur dem Kind noch der Titel,\nstellen Sie den Antrag trotzdem: Kam es nach Ihrem\nTitel zur Welt, gibt es später Geld rückwirkend.\nNach EU-Recht und für türkische Staatsbürger\nkönnen eigene Regeln gelten."
  | .grundversorgung => "In der Regel nein. Bei einem erheblich\nbehinderten Kind fragen Sie das Finanzamt."
  | .ausgeschlossen => "In der Regel nein. Ist die Beihilfe aus dem\nAusland niedriger, zahlt Österreich manchmal\nden Unterschied. In EU-Fällen gelten eigene Regeln."
  | .ja => "Ja. Stellen Sie einen Antrag beim\nFinanzamt. Nach einer Geburt in\nÖsterreich ist oft keiner nötig. Leben beide Eltern\nmit dem Kind, bekommt sie meist die Mutter."

def Blatt.kennung : Blatt → String
  | .imAusland => "b-ausland" | .fremdesKind => "b-fremdeskind" | .jemandAnderer => "b-jemandanderer" | .derzeitKeinGrund => "b-derzeitkeingrund" | .keinAufenthaltsrecht => "b-aufenthalt" | .grundversorgung => "b-grundversorgung" | .ausgeschlossen => "b-ausgeschlossen" | .ja => "b-ja"

/-- Bestimmung zum Ergebnis; § 10 regelt den Antrag. -/
def Blatt.nor : Blatt → String
  | .imAusland | .fremdesKind | .jemandAnderer | .derzeitKeinGrund | .grundversorgung => flag2
  | .keinAufenthaltsrecht => flag3
  | .ausgeschlossen => flag5
  | .ja => flag10

def diagramm : Diagramm where
  titel := "Bekomme ich Familienbeihilfe?\nBeantworten Sie die Fragen für jedes Kind einzeln.\nUnsicher bei einer Frage? Dann stellen Sie den Antrag, das Finanzamt prüft ihn."
  richtung := .obenUnten
  knoten :=
    let link := docs `AustrianLawLean.FLAG.DiagrammFamilienbeihilfe `AustrianLawLean.FLAG.DiagrammFamilienbeihilfe.beihilfe_baum_wie_modell
    (ohneDoppelte Frage.id baum.fragen).map (fun f => knoten f.id f.text (if f.id == "lebthier" then .anfang else .zwischen) link f.nor) ++
    [Blatt.imAusland, .fremdesKind, .jemandAnderer, .derzeitKeinGrund, .keinAufenthaltsrecht, .grundversorgung, .ausgeschlossen, .ja].map (fun b => knoten b.kennung b.text .ende link b.nor)
  kanten := ohneDoppelte (fun k => k.von ++ ">" ++ k.nach ++ ">" ++ k.beschriftung) (baum.kanten Blatt.kennung)

/-- **Satz:** Jede Antwort hat ihren Pfeil, und es gibt keine weiteren: Von jeder der zehn Fragen gehen genau zwei aus. -/
theorem beihilfe_baum_antwort_hat_pfeil : antwortenHabenPfeil Blatt.kennung baum diagramm = true ∧ diagramm.kanten.length = 20 := by decide +kernel

/-- **Satz:** Jeder Kasten verweist auf die richtige Bestimmung. -/
theorem beihilfe_baum_fundstellen :
    diagramm.knoten.map (fun k => (k.id, k.ris)) =
      [("lebthier", "NOR40280887"), ("istkind", "NOR40280887"), ("haushalt", "NOR40280887"), ("minderjaehrig", "NOR40280887"), ("aufenthaltsrecht", "NOR40280893"), ("grundversorgung", "NOR40280887"), ("ausgeschlossen", "NOR40269644"), ("ausbildung", "NOR40280887"), ("anderergrund", "NOR40280887"), ("zahltallein", "NOR40280887"), ("b-ausland", "NOR40280887"), ("b-fremdeskind", "NOR40280887"), ("b-jemandanderer", "NOR40280887"), ("b-derzeitkeingrund", "NOR40280887"), ("b-aufenthalt", "NOR40280893"), ("b-grundversorgung", "NOR40280887"), ("b-ausgeschlossen", "NOR40269644"), ("b-ja", "NOR40169865")].map
        (fun p => (p.1, risOderLeer p.2)) := by
  decide +kernel

/-- **Satz:** Das Bild hat genau einen Anfang, und nur die acht Ergebnisse sind Endkästen. -/
theorem beihilfe_baum_anfang :
    (diagramm.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["lebthier"] ∧ (diagramm.knoten.filter (fun k => decide (k.art = .ende))).length = 8 := by
  decide +kernel

/-- **Satz:** Jeder Kasten hat einen Link. -/
theorem beihilfe_baum_verlinkt : alleKnotenVerlinkt diagramm = true := by decide +kernel

/-- **Satz:** Das Bild ist wohlgeformt. -/
theorem beihilfe_baum_wohlgeformt : diagramm.Wohlgeformt := by decide +kernel

end AustrianLawLean.FLAG.DiagrammFamilienbeihilfe

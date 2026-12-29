import AustrianLawLean.Grundlagen.Entscheidungsbaum
import AustrianLawLean.AVG.Berufung
import AustrianLawLean.AVG.Erlassung
import AustrianLawLean.VwGVG.Beschwerde
import AustrianLawLean.VwGVG.Vorverfahren
import AustrianLawLean.ASGG.Sozialklage67

/-!
# Entscheidungsbaum ‚Bescheid bekommen: Welches Rechtsmittel, und bis wann?‘

Die erste Frage ist, welches Rechtsmittel die Belehrung am Ende des Bescheides nennt: Vorstellung (§ 57 Abs 2 AVG, `NOR40280800`), Berufung (§§ 63, 64 AVG, `NOR40148227`, `NOR40148228`), Beschwerde ans
Verwaltungsgericht (§§ 7, 13 VwGVG, `NOR40235305`, `NOR40235307`) oder Klage beim Arbeits- und Sozialgericht (§ 67 Abs 2 ASGG, `NOR40150743`). Nennt sie nichts davon oder ist sie unklar, endet der Baum offen
mit dem nächsten Schritt. Das zweite Bild gilt für die Klage, das dritte für die Antwort der Behörde (Vorentscheidung, § 64a AVG, `NOR12066818`, § 15 VwGVG, `NOR40235309`), Stand 29. Dezember 2026.
Fristen und aufschiebende Wirkung kommen aus `AVG.Erlassung`, `AVG.Berufung`, `VwGVG.Beschwerde`, `VwGVG.Vorverfahren` und `ASGG.Sozialklage67`.

## Befunde

* **Befund:** Stimmt die Belehrung, führt der Baum zu dem Rechtsmittel, das `AVG.Berufung.erstesRechtsmittel` für die Gemeinde rechnet (`bescheid_belehrung_wie_modell`).
* **Befund:** Nennt die Belehrung nichts davon oder ist sie unklar, nennt der Baum keine Frist außer ‚binnen zwei Wochen handeln‘ (`bescheid_unklar_ohne_frist`).

## Zweifel

* Die Belehrung kann falsch sein (§ 61 AVG). Die Seite sagt das; der Baum prüft es nicht.
* Die Vorstellungsfrist läuft nach § 57 Abs 2 AVG ohne genannten Beginn; wie `AVG.Erlassung` wird die Zustellung genommen, die Frage nennt auch die Verkündung (der frühere Tag ist sicherer).
* Beim Rehabilitationsgeld ist offen, ob die Klagefrist vier Wochen oder drei Monate beträgt (`ASGG.Sozialklage67.klagefrist`); der Baum rät zu vier Wochen.

## Nicht im Baum gerechnet

* Die Weiche zur aufschiebenden Wirkung der Vorstellung (§ 57 Abs 2 Satz 2, §§ 57a, 57b AVG): der Kasten sagt nur, die Belehrung zu lesen.
* Andere Instanzenzüge (Selbstverwaltung, Kammern), Einspruch oder Widerspruch in der Sozialversicherung, Gemeindeabgaben und andere Abgaben nach der BAO (dort eigene Regeln, § 288 BAO), Säumnis,
  Maßnahmenbeschwerde, Verfahrensanordnungen, Sondergesetze ohne aufschiebende Wirkung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Bescheid: Vorstellung, Berufung, Beschwerde, Klage, Vorlageantrag als Entscheidungsbaum | `bescheid_belehrung_wie_modell`, `bescheid_fristen_wie_modell`, `bescheid_klage_wie_modell`, `bescheid_wirkung_wie_modell`

set_option autoImplicit false

namespace AustrianLawLean.AVG.DiagrammBescheid

open Grundlagen.Diagramm
open Grundlagen.DiagrammLinks (docs alleKnotenVerlinkt)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Entscheidungsbaum
open AVG.Fristen
open Berufung
open VwGVG
open ASGG.Sozialklage67 (Leistungsgruppe klagefrist klageRechtzeitig)

/-- Welches Rechtsmittel nennt die Belehrung? -/
inductive Rechtsmittel where
  | vorstellung
  | berufung
  | beschwerde
  | klage
  /-- Nichts davon, nichts oder unklar. -/
  | unklar
  deriving DecidableEq, Repr

/-- Um welche Leistung geht es bei einer Klage? -/
inductive Leistung where
  | pensionPflege
  /-- Rehabilitationsgeld oder nicht sicher. -/
  | rehaUnklar
  | andere
  deriving DecidableEq, Repr

/-- Was man über den Bescheid weiß; alles darf unbekannt sein. -/
structure Lage where
  genannt : Rechtsmittel
  /-- Ist die Frist, die zum genannten Rechtsmittel gehört, vorbei? -/
  fristVorbei : Wertung
  /-- Schließt der Bescheid die aufschiebende Wirkung aus? -/
  wirkungAusgeschlossen : Wertung
  leistung : Leistung
  /-- Für das zweite Bild: Ist es eine Berufungsvorentscheidung (sonst eine Beschwerdevorentscheidung)? -/
  berufungsvorentscheidung : Wertung

/-- Die Ergebnisse. -/
inductive Blatt where
  | vorstellung
  | vorstellungSpaet
  | berufung
  | berufungSofort
  | berufungSpaet
  | beschwerde
  | beschwerdeSofort
  | beschwerdeSpaet
  | klageBild
  | klageDrei
  | klageVier
  | klageOffen
  | klageSpaet
  | vorlageBve
  | vorlageBvv
  | vorlageSpaet
  | belehrung
  deriving DecidableEq, Repr

def linkB (n : Lean.Name) : String := docs `AustrianLawLean.AVG.Berufung (`AustrianLawLean.AVG.Berufung ++ n)
def linkE (n : Lean.Name) : String := docs `AustrianLawLean.AVG.Erlassung (`AustrianLawLean.AVG.Erlassung ++ n)
def linkV (n : Lean.Name) : String := docs `AustrianLawLean.VwGVG.Vorverfahren (`AustrianLawLean.VwGVG.Vorverfahren ++ n)
def linkS (n : Lean.Name) : String := docs `AustrianLawLean.VwGVG.Beschwerde (`AustrianLawLean.VwGVG.Beschwerde ++ n)
def linkK (n : Lean.Name) : String := docs `AustrianLawLean.ASGG.Sozialklage67 (`AustrianLawLean.ASGG.Sozialklage67 ++ n)

def genanntFrage : Frage Lage :=
  { id := "genannt", text := "Welches Rechtsmittel nennt die\nBelehrung am Ende des Bescheides?", zahl := 5
    antwort := fun i => if i = 0 then "Vorstellung" else if i = 1 then "Berufung" else if i = 2 then "Beschwerde ans\nVerwaltungsgericht" else if i = 3 then "Klage beim Arbeits-\nund Sozialgericht" else "nichts davon\noder unklar"
    wert := fun l => match l.genannt with | .vorstellung => 0 | .berufung => 1 | .beschwerde => 2 | .klage => 3 | .unklar => 4
    nor := "NOR40148226", url := linkB `erstesRechtsmittel }

def leistungFrage : Frage Lage :=
  { id := "leistung", text := "Worum geht es?", zahl := 3
    antwort := fun i => if i = 0 then "Pension oder\nPflegegeld" else if i = 1 then "Rehabilitations-\ngeld, unsicher" else "etwas\nanderes"
    wert := fun l => match l.leistung with | .pensionPflege => 0 | .rehaUnklar => 1 | .andere => 2
    nor := "NOR40150743", url := linkK `klagefrist }

def zweiWochenText : String := "Sind seit Zustellung oder\nmündlicher Verkündung schon\nzwei Wochen vergangen?"

def bescheidBaum : Baum Lage Blatt :=
  .frage genanntFrage fun i =>
    match i with
    | ⟨0, _⟩ => .fragen2 "v-frist" zweiWochenText Lage.fristVorbei "NOR40280800" (linkE `vorstellungsfristEnde) .belehrung
        (.blatt .vorstellungSpaet) (.blatt .vorstellung)
    | ⟨1, _⟩ => .fragen2 "bfrist" zweiWochenText Lage.fristVorbei "NOR40148227" (linkB `berufungRechtzeitig) .belehrung
        (.blatt .berufungSpaet)
        (.fragen2 "bwirkung" "Steht im Bescheid, dass eine\nBerufung ihn nicht aufschiebt?" Lage.wirkungAusgeschlossen "NOR40148228" (linkB `aufschiebendeWirkung) .belehrung
          (.blatt .berufungSofort) (.blatt .berufung))
    | ⟨2, _⟩ => .fragen2 "s-frist" "Sind seit Zustellung oder\nmündlicher Verkündung schon\nvier Wochen vergangen?" Lage.fristVorbei "NOR40235305" (linkS `beschwerdefristEnde) .belehrung
        (.blatt .beschwerdeSpaet)
        (.fragen2 "s-wirkung" "Steht im Bescheid, dass eine\nBeschwerde ihn nicht aufschiebt?" Lage.wirkungAusgeschlossen "NOR40235307"
          (linkV `beschwerdeHatteWirkung) .belehrung (.blatt .beschwerdeSofort) (.blatt .beschwerde))
    | ⟨3, _⟩ => .blatt .klageBild
    | ⟨_, _⟩ => .blatt .belehrung

def klageBaum : Baum Lage Blatt :=
  .frage leistungFrage fun j =>
    match j with
    | ⟨0, _⟩ => .fragen2 "k-drei" "Sind seit der Zustellung schon\ndrei Monate vergangen?" Lage.fristVorbei "NOR40150743" (linkK `klageRechtzeitig) .belehrung
        (.blatt .klageSpaet) (.blatt .klageDrei)
    | ⟨1, _⟩ => .blatt .klageOffen
    | ⟨_, _⟩ => .fragen2 "k-vier" "Sind seit der Zustellung schon\nvier Wochen vergangen?" Lage.fristVorbei "NOR40150743" (linkK `klageRechtzeitig) .belehrung
        (.blatt .klageSpaet) (.blatt .klageVier)

def vorentscheidungBaum : Baum Lage Blatt :=
  .fragen2 "vfrist" "Sind seit der Zustellung schon\nzwei Wochen vergangen?" Lage.fristVorbei "NOR40235309" (linkV `vorlageantragRechtzeitig) .belehrung
    (.blatt .vorlageSpaet)
    (.fragen2 "vart" "Ist es eine Berufungsvorentscheidung\n(Gemeinde, nach Ihrer Berufung)?" Lage.berufungsvorentscheidung "NOR12066818" (linkB `vorlageantragRechtzeitig) .belehrung
      (.blatt .vorlageBvv) (.blatt .vorlageBve))

def Blatt.kasten : Blatt → Kasten
  | .vorstellung => ⟨"vorstellung", "Vorstellung binnen zwei Wochen bei\nder Behörde, die entschieden hat.\nOft gilt der Bescheid trotzdem\nsofort: Belehrung lesen.", .ende, "NOR40280800", linkE `vorstellungsfristEnde⟩
  | .vorstellungSpaet => ⟨"vorstellung-z", "Die Vorstellung kommt zu spät. War\ndie Zustellung mangelhaft, fragen Sie\nsofort nach.", .ende, "NOR40280800", linkE `vorstellungRechtzeitig⟩
  | .berufung => ⟨"berufung", "Berufung binnen zwei Wochen bei der\nBehörde, die entschieden hat, mit\nAntrag und Begründung. Meist muss\nman den Bescheid vorerst nicht\nbefolgen. Belehrung lesen.", .ende, "NOR40148227", linkB `berufungRechtzeitig⟩
  | .berufungSofort => ⟨"berufung-s", "Berufung binnen zwei Wochen. Der\nBescheid gilt trotzdem sofort: Halten\nSie ihn vorerst ein.", .ende, "NOR40148228", linkB `aufschiebendeWirkung⟩
  | .berufungSpaet => ⟨"berufung-z", "Die Berufung kommt zu spät. War die\nBelehrung falsch oder die Zustellung\nmangelhaft, fragen Sie sofort nach.", .ende, "NOR40148227", linkB `berufungRechtzeitig⟩
  | .beschwerde => ⟨"beschwerde", "Beschwerde ans Verwaltungsgericht,\nbinnen vier Wochen bei der Behörde.\nMeist muss man den Bescheid vorerst\nnicht befolgen. Belehrung lesen.", .ende, "NOR40235305", linkS `beschwerdefristEnde⟩
  | .beschwerdeSofort => ⟨"beschwerde-s", "Beschwerde binnen vier Wochen. Der\nBescheid gilt trotzdem sofort: Halten\nSie ihn vorerst ein. Das Gericht\nentscheidet darüber rasch.", .ende, "NOR40235307", linkV `beschwerdeHatteWirkung⟩
  | .beschwerdeSpaet => ⟨"beschwerde-z", "Die Beschwerde kommt zu spät. War\ndie Belehrung falsch oder die\nZustellung mangelhaft, fragen Sie\nsofort nach.", .ende, "NOR40235305", linkS `beschwerdefristEnde⟩
  | .klageBild => ⟨"klagebild", "Klage beim Arbeits- und\nSozialgericht: Siehe das\nzweite Bild.", .ende, "NOR40150743", linkK `klagefrist⟩
  | .klageDrei => ⟨"klage-d", "Klage beim Arbeits- und Sozialgericht\nbinnen drei Monaten ab Zustellung.\nDie Frist kann nicht verlängert werden.", .ende, "NOR40150743", linkK `klagefrist⟩
  | .klageVier => ⟨"klage-v", "Klage beim Arbeits- und Sozialgericht\nbinnen vier Wochen ab Zustellung.\nDie Frist kann nicht verlängert werden.", .ende, "NOR40150743", linkK `klagefrist⟩
  | .klageOffen => ⟨"klage-o", "Offen: Klagen Sie beim Arbeits- und\nSozialgericht binnen vier Wochen ab\nZustellung. So sind Sie sicher.", .ende, "NOR40150743", linkK `klagefrist⟩
  | .klageSpaet => ⟨"klage-z", "Die Klage kommt zu spät. War die\nZustellung mangelhaft oder die\nBelehrung falsch, fragen Sie sofort.", .ende, "NOR40150743", linkK `klageRechtzeitig⟩
  | .vorlageBve => ⟨"vorlage-v", "Vorlageantrag binnen zwei Wochen\nbei der Behörde. Dann entscheidet\ndas Verwaltungsgericht.", .ende, "NOR40235309", linkV `vorlageantragRechtzeitig⟩
  | .vorlageBvv => ⟨"vorlage-b", "Vorlageantrag binnen zwei Wochen\nbei der Behörde. Dann entscheidet\ndie Berufungsbehörde der Gemeinde.", .ende, "NOR12066818", linkB `vorlageantragRechtzeitig⟩
  | .vorlageSpaet => ⟨"vorlage-z", "Der Vorlageantrag kommt zu spät.\nDie Vorentscheidung bleibt. War die\nZustellung mangelhaft, fragen Sie\nsofort nach.", .ende, "NOR40235309", linkV `vorlageantragRechtzeitig⟩
  | .belehrung => ⟨"belehrung", "Offen: Handeln Sie binnen zwei\nWochen ab Zustellung und fragen Sie\nsofort bei der Behörde, welches\nRechtsmittel offensteht.", .ende, "NOR40148226", linkB `erstesRechtsmittel⟩

def bescheidDiagramm : Diagramm :=
  zeichnen "Bescheid bekommen: Was tun, und bis wann?\nDie Belehrung steht am Ende des Bescheides." Blatt.kasten bescheidBaum

def klageDiagramm : Diagramm :=
  zeichnen "Klage beim Arbeits- und Sozialgericht: bis wann?\nUnsicher bei einer Frage? Binnen vier Wochen klagen." Blatt.kasten klageBaum

def vorentscheidungDiagramm : Diagramm :=
  zeichnen "Die Behörde hat neu entschieden: Vorlageantrag?\nUnsicher bei einer Frage? Lesen Sie die Belehrung am Ende." Blatt.kasten vorentscheidungBaum

/-! ## Vergleich mit dem Modell -/

/-- Die Antworten im ersten Bild. -/
def lageB (genannt : Rechtsmittel) (vorbei ausgeschlossen : Wertung) (leistung : Leistung := .andere) : Lage := ⟨genannt, vorbei, ausgeschlossen, leistung, .nein⟩

/-- Was eine richtige Belehrung nennt, wenn die Behörde eine Gemeindebehörde ist. -/
def genanntNach : ErstesRechtsmittel → Rechtsmittel
  | .berufung => .berufung
  | .beschwerde => .beschwerde
  | .offen => .unklar

/-- **Satz:** Nennt die Belehrung das Rechtsmittel, das `erstesRechtsmittel` rechnet, führt der Baum dorthin (bei laufender Frist und ohne Ausschluss der Wirkung), sonst zum offenen Kasten. -/
theorem bescheid_belehrung_wie_modell (eigen ausgeschlossen : Wertung) :
    auswerten (lageB (genanntNach (erstesRechtsmittel eigen ausgeschlossen)) .nein .nein) bescheidBaum =
      (match erstesRechtsmittel eigen ausgeschlossen with | .berufung => Blatt.berufung | .beschwerde => .beschwerde | .offen => .belehrung) := by
  cases eigen <;> cases ausgeschlossen <;> decide +kernel

/-- **Satz:** Die Fristfragen passen zu den Modellen an den Grenztagen. Zustellung Montag, 7. Dezember 2026: Vorstellung und Berufung enden am 21. Dezember, die Beschwerde am 4. Jänner 2027 (vier Wochen), der
    Vorlageantrag am 21. Dezember. Wird die Antwort ‚Frist vorbei‘ aus dem Modell gebildet, führt der Endtag noch zum Rechtsmittel, der Tag danach zu ‚zu spät‘. -/
theorem bescheid_fristen_wie_modell :
    auswerten (lageB .vorstellung (.ofBool (!AVG.Erlassung.vorstellungRechtzeitig kalender2026 (tagNr 2026 12 7) (tagNr 2026 12 21))) .nein) bescheidBaum = .vorstellung ∧
    auswerten (lageB .vorstellung (.ofBool (!AVG.Erlassung.vorstellungRechtzeitig kalender2026 (tagNr 2026 12 7) (tagNr 2026 12 22))) .nein) bescheidBaum = .vorstellungSpaet ∧
    auswerten (lageB .berufung (.ofBool (berufungRechtzeitig kalender2026 (some (tagNr 2026 12 7)) none .erstinstanz (tagNr 2026 12 21) != some true)) .nein) bescheidBaum = .berufung ∧
    auswerten (lageB .berufung (.ofBool (berufungRechtzeitig kalender2026 (some (tagNr 2026 12 7)) none .erstinstanz (tagNr 2026 12 22) != some true)) .nein) bescheidBaum = .berufungSpaet ∧
    auswerten (lageB .beschwerde (.ofBool (decide (Beschwerde.beschwerdefristEnde kalender2026 .bescheid (tagNr 2026 12 7) < tagNr 2027 1 4))) .nein) bescheidBaum = .beschwerde ∧
    auswerten (lageB .beschwerde (.ofBool (decide (Beschwerde.beschwerdefristEnde kalender2026 .bescheid (tagNr 2026 12 7) < tagNr 2027 1 5))) .nein) bescheidBaum = .beschwerdeSpaet ∧
    auswerten ⟨.beschwerde, .ofBool (!Vorverfahren.vorlageantragRechtzeitig kalender2026 (tagNr 2026 12 7) (tagNr 2026 12 21)), .nein, .andere, .nein⟩ vorentscheidungBaum = .vorlageBve ∧
    auswerten ⟨.beschwerde, .ofBool (!Vorverfahren.vorlageantragRechtzeitig kalender2026 (tagNr 2026 12 7) (tagNr 2026 12 22)), .nein, .andere, .nein⟩ vorentscheidungBaum = .vorlageSpaet := by
  decide +kernel

/-- **Satz:** Die Klage folgt `ASGG.Sozialklage67.klageRechtzeitig`: bei Pension und Pflegegeld drei Monate, sonst vier Wochen; die Antwort ‚Frist vorbei‘ wird aus dem Modell gebildet. -/
theorem bescheid_klage_wie_modell (z : AustrianLawLean.ZPO.Fristberechnung125.Kalendertag) (auf : Grundlagen.Datum) :
    auswerten (lageB .klage (Wertung.nicht (klageRechtzeitig z .pension auf none)) .nein .pensionPflege) klageBaum =
      (match klageRechtzeitig z .pension auf none with | .ja => Blatt.klageDrei | .nein => .klageSpaet | .offen => .belehrung) ∧
    auswerten (lageB .klage (Wertung.nicht (klageRechtzeitig z .sonstige auf none)) .nein .andere) klageBaum =
      (match klageRechtzeitig z .sonstige auf none with | .ja => Blatt.klageVier | .nein => .klageSpaet | .offen => .belehrung) ∧
    klagefrist .pension = .monate 3 ∧ klagefrist .pflegegeld = .monate 3 ∧ klagefrist .sonstige = .wochen 4 ∧ klagefrist .rehabilitationsgeld = .vierWochenOderDreiMonate := by
  refine ⟨?_, ?_, rfl, rfl, rfl, rfl⟩
  · cases klageRechtzeitig z .pension auf none <;> decide +kernel
  · cases klageRechtzeitig z .sonstige auf none <;> decide +kernel

/-- **Satz:** Die aufschiebende Wirkung im Bild entspricht dem Modell: Ohne Ausschluss hat das rechtzeitige Rechtsmittel sie, mit Ausschluss nicht. -/
theorem bescheid_wirkung_wie_modell (ausschluss : Bool) :
    auswerten (lageB .berufung .nein (.ofBool ausschluss)) bescheidBaum = (if aufschiebendeWirkung true true ausschluss then .berufung else .berufungSofort) ∧
    auswerten (lageB .beschwerde .nein (.ofBool ausschluss)) bescheidBaum =
      (if Vorverfahren.beschwerdeHatteWirkung true ausschluss false then .beschwerde else .beschwerdeSofort) := by
  cases ausschluss <;> decide +kernel

/-- **Befund:** Nennt die Belehrung nichts davon oder ist sie unklar, endet der Baum beim offenen Kasten. -/
theorem bescheid_unklar_ohne_frist (f w v : Wertung) (l : Leistung) :
    auswerten ⟨.unklar, f, w, l, v⟩ bescheidBaum = .belehrung := by
  rfl

/-- **Satz:** Im zweiten Bild unterscheiden sich Beschwerde- und Berufungsvorentscheidung nach ihrer Art. -/
theorem bescheid_vorentscheidung :
    auswerten ⟨.beschwerde, .nein, .nein, .andere, .nein⟩ vorentscheidungBaum = .vorlageBve ∧
    auswerten ⟨.berufung, .nein, .nein, .andere, .ja⟩ vorentscheidungBaum = .vorlageBvv := by decide +kernel

/-- **Satz:** Jedes Ergebnis ist erreichbar. -/
theorem bescheid_jedes_blatt :
    [lageB .vorstellung .nein .nein, lageB .vorstellung .ja .nein, lageB .berufung .nein .nein, lageB .berufung .nein .ja, lageB .berufung .ja .nein,
      lageB .beschwerde .nein .nein, lageB .beschwerde .nein .ja, lageB .beschwerde .ja .nein, lageB .klage .nein .nein, lageB .unklar .nein .nein].map (auswerten · bescheidBaum) =
      [.vorstellung, .vorstellungSpaet, .berufung, .berufungSofort, .berufungSpaet, .beschwerde, .beschwerdeSofort, .beschwerdeSpaet, .klageBild, .belehrung] ∧
    [lageB .klage .nein .nein .pensionPflege, lageB .klage .nein .nein .andere, lageB .klage .nein .nein .rehaUnklar, lageB .klage .ja .nein].map (auswerten · klageBaum) =
      [.klageDrei, .klageVier, .klageOffen, .klageSpaet] ∧
    [(⟨.beschwerde, .nein, .nein, .andere, .nein⟩ : Lage), ⟨.berufung, .nein, .nein, .andere, .ja⟩, ⟨.beschwerde, .ja, .nein, .andere, .nein⟩].map (auswerten · vorentscheidungBaum) =
      [.vorlageBve, .vorlageBvv, .vorlageSpaet] := by
  decide +kernel

/-- **Satz:** Die Zeichnungen beginnen bei der ersten Frage. -/
theorem bescheid_anfang :
    (bescheidDiagramm.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["genannt"] ∧
    (klageDiagramm.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["leistung"] ∧
    (vorentscheidungDiagramm.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id) = ["vfrist"] := by decide +kernel

/-- **Satz:** Jeder Kasten ‚Offen‘ steht in einem Bild. -/
theorem bescheid_offen_sichtbar : offeneGezeichnet Blatt.kasten [bescheidBaum, klageBaum, vorentscheidungBaum] = true := by decide +kernel

/-- **Satz:** Jeder Kasten hat einen Link. -/
theorem bescheid_verlinkt : alleKnotenVerlinkt bescheidDiagramm = true ∧ alleKnotenVerlinkt klageDiagramm = true ∧ alleKnotenVerlinkt vorentscheidungDiagramm = true := by decide +kernel

/-- **Satz:** Die Bilder sind wohlgeformt. -/
theorem bescheid_wohlgeformt : bescheidDiagramm.Wohlgeformt ∧ klageDiagramm.Wohlgeformt ∧ vorentscheidungDiagramm.Wohlgeformt := by decide +kernel

end AustrianLawLean.AVG.DiagrammBescheid

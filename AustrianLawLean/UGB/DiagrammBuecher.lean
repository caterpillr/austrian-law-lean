import AustrianLawLean.Grundlagen.Entscheidungsbaum
import AustrianLawLean.UGB.Rechnungslegung
import AustrianLawLean.VerG.Rechnungslegung
import AustrianLawLean.BAO.Pflichten120

/-!
# Entscheidungsbaum ‚Muss ich Bücher führen und bilanzieren?‘

Vier Bilder: Rechtsform (§ 189 Abs 1 und 4 UGB), Umsatzgrenze für Geschäftsjahre ab dem 1. Jänner 2027 (§ 189 Abs 1 Z 3, Abs 2, § 906 Abs 58 UGB; UGB § 189 `NOR40283046`
in der Fassung ab 1. Jänner 2027, davor `NOR40275554`), Größenklasse (§ 221 UGB, `NOR40275559`, mit den Beträgen der UGB-Schwellenwerte-Verordnung) und Verein (§§ 21, 22 VerG,
`NOR40029832`, `NOR40167773`). Stand: 30. Dezember 2026. Die steuerliche Buchführung nach §§ 124 bis 127 BAO steht in den Kästen nur als Hinweis; die Grenze des
§ 125 (`NOR40225602`, ab 2027 eine Million) rechnet `BAO.Pflichten120`.

Die Fragen nach dem Umsatz rechnen für Geschäftsjahre, die dem Kalenderjahr entsprechen: Jahr 0 ist 2023, das gefragte Geschäftsjahr 2027 ist Jahr 4.

## Zweifel

* § 189 Abs 2 Z 2 (Rechtsnachfolge) ist im Modell nicht gerechnet; der Baum sagt dazu ‚offen‘.
* Ob eine nach altem Recht eingetretene Pflicht über den 1. Jänner 2027 weiterläuft, lässt das Modell offen; der Kasten rät, weiter Bücher zu führen.

## Nicht modelliert

* Sonderregeln für Banken, Versicherungen und andere (§ 189 Abs 3 UGB), Neugründung und Umgründung bei der Größenklasse (§ 221 Abs 4 Satz 2), die Pflichten je Größenklasse.
* Die Pflichten von Genossenschaften (§ 22 GenG, `GenG.Rechnungswesen`) und Privatstiftungen (§ 18 PSG, `NOR12037024`) sind nur als Kasten genannt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 189, 221 UGB, §§ 21, 22 VerG als Entscheidungsbäume | `umsatz_wie_modell`, `umsatz_nein_wie_modell`, `groesse_wie_modell`, `verein_wie_modell`

set_option autoImplicit false

namespace AustrianLawLean.UGB.DiagrammBuecher

open Grundlagen.Diagramm
open Grundlagen.DiagrammLinks (docs alleKnotenVerlinkt)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Entscheidungsbaum
open AustrianLawLean.UGB.Rechnungslegung

def linkR (n : Lean.Name) : String := docs `AustrianLawLean.UGB.Rechnungslegung (`AustrianLawLean.UGB.Rechnungslegung ++ n)
def linkV (n : Lean.Name) : String := docs `AustrianLawLean.VerG.Rechnungslegung (`AustrianLawLean.VerG.Rechnungslegung ++ n)
def linkA (n : Lean.Name) : String := docs `AustrianLawLean.VerG.Aufbewahrung (`AustrianLawLean.VerG.Aufbewahrung ++ n)

def nor189 : String := "NOR40283046"
def nor221 : String := "NOR40275559"
def nor22 : String := "NOR40167773"

inductive Blatt where
  /- Bild 1: Rechtsform -/
  | formOffen
  | zumVerein
  | genossenschaft
  | stiftung
  | kapital
  | ohneVollhafter
  | ausgenommen
  | zumUmsatz
  /- Bild 2: Umsatz -/
  | altesJahr
  | nachfolge
  | jaUmsatz
  | weiterFuehren
  | neinUmsatz
  /- Bild 3: Größe -/
  | kleinst
  | klein
  | mittel
  | gross
  /- Bild 4: Verein -/
  | vereinOffen
  | erweitert
  | jahresabschluss
  | einnahmenAusgaben
  deriving DecidableEq, Repr

/-! ## Bild 1: Die Rechtsform -/

structure Lage1 where
  verein : Wertung
  genossenschaft : Wertung
  stiftung : Wertung
  /-- § 189 Abs 1 Z 1: Kapitalgesellschaft. -/
  kapitalgesellschaft : Wertung
  /-- § 189 Abs 1 Z 2: unternehmerisch tätige eingetragene Personengesellschaft ohne natürliche Person als Vollhafter. -/
  ohneVollhafter : Wertung
  /-- § 189 Abs 4: freier Beruf, Land- und Forstwirt oder Überschuss der Einnahmen über die Werbungskosten. -/
  ausgenommen : Wertung

def bild1 : Baum Lage1 Blatt :=
  .fragen3 "verein" "Geht es um einen\nVerein?" Lage1.verein nor22 (linkV `erweitert)
    (.blatt .zumVerein)
    (.fragen3 "gen" "Um eine Genossenschaft?" Lage1.genossenschaft nor189 (linkR `rechnungslegungspflichtig)
      (.blatt .genossenschaft)
      (.fragen3 "stift" "Um eine Privatstiftung?" Lage1.stiftung "NOR12037024" (linkR `rechnungslegungspflichtig)
        (.blatt .stiftung)
        (.fragen3 "kap" "Um eine GmbH, AG,\nFlexCo oder andere\nKapitalgesellschaft?" Lage1.kapitalgesellschaft nor189 (linkR `Art)
          (.blatt .kapital)
          (.fragen3 "voll" "OG oder KG, die ein\nUnternehmen betreibt\nund bei der kein Mensch\nunbeschränkt haftet\n(etwa GmbH & Co KG)?" Lage1.ohneVollhafter nor189 (linkR `Art)
            (.blatt .ohneVollhafter)
            (.fragen3 "aus" "Freier Beruf, Land-\noder Forstwirtschaft,\noder nur Einkünfte als\nÜberschuss der\nEinnahmen (etwa\nVermietung)?" Lage1.ausgenommen nor189 (linkR `Art)
              (.blatt .ausgenommen) (.blatt .zumUmsatz) (.blatt .formOffen))
            (.blatt .formOffen))
          (.blatt .formOffen))
        (.blatt .formOffen))
      (.blatt .formOffen))
    (.blatt .formOffen)

/-! ## Bild 2: Die Umsatzgrenze für 2027 -/

structure Lage2 where
  /-- Das Geschäftsjahr beginnt am 1. Jänner 2027 oder später. -/
  ab2027 : Wertung
  /-- § 189 Abs 2 Z 2: Betrieb übernommen, der Vorgänger war rechnungslegungspflichtig. -/
  uebernommen : Wertung
  /-- Umsatzerlöse 2026 mindestens 1 500 000 Euro. -/
  hoch2026 : Wertung
  /-- Umsatzerlöse 2024 und 2025 jeweils mehr als eine Million Euro. -/
  zweiUeber : Wertung
  /-- Umsatzerlöse 2025 und 2026 jeweils höchstens eine Million Euro. -/
  zweiUnter : Wertung
  /-- 2026 bereits zur Rechnungslegung verpflichtet (nach den Werten vor 2027). -/
  bisher : Wertung

def bild2 : Baum Lage2 Blatt :=
  .fragen3 "ab" "Beginnt das\nGeschäftsjahr am\n1.1.2027 oder später?" Lage2.ab2027 nor189 (linkR `neueWerte)
    (.fragen3 "ueb" "Haben Sie einen Betrieb\nübernommen, dessen\nVorgänger bilanzieren\nmusste?" Lage2.uebernommen nor189 (linkR `pflicht)
      (.blatt .nachfolge)
      (.fragen3 "hoch" "Umsatz im Vorjahr 2026\nmindestens 1.500.000\nEuro (je Betrieb)?" Lage2.hoch2026 nor189 (linkR `ueberschreitungCent)
        (.blatt .jaUmsatz)
        (.fragen3 "zwei" "Umsatz 2024 und auch\n2025 je mehr als\n1.000.000 Euro?" Lage2.zweiUeber nor189 (linkR `schwelleCent)
          (.blatt .jaUmsatz)
          (.fragen3 "unter" "Umsatz 2025 und auch\n2026 je höchstens\n1.000.000 Euro?" Lage2.zweiUnter nor189 (linkR `schwelleCent)
            (.blatt .neinUmsatz)
            (.fragen3 "bisher" "Mussten Sie 2026 schon\nbilanzieren?" Lage2.bisher nor189 (linkR `pflicht)
              (.blatt .weiterFuehren) (.blatt .neinUmsatz) (.blatt .weiterFuehren))
            (.blatt .weiterFuehren))
          (.blatt .weiterFuehren))
        (.blatt .weiterFuehren))
      (.blatt .nachfolge))
    (.blatt .altesJahr) (.blatt .altesJahr)

/-! ## Bild 3: Die Größenklasse -/

structure Lage3 where
  oeffentlichesInteresse : Wertung
  /-- Zwei der drei Merkmale der Kleinstgrenzen überschritten. -/
  ueberKleinst : Wertung
  /-- Investmentunternehmen oder Beteiligungsgesellschaft. -/
  beteiligung : Wertung
  ueberKlein : Wertung
  ueberMittel : Wertung

def kleinFrage : Baum Lage3 Blatt :=
  .fragen3 "klein" "Mindestens zwei überschritten:\nBilanzsumme 6,25 Mio, Umsatz\n12,5 Mio, 50 Beschäftigte?" Lage3.ueberKlein nor221 (linkR `zaehlKlein)
    (.fragen3 "mittel" "Mindestens zwei überschritten:\nBilanzsumme 25 Mio, Umsatz\n50 Mio, 250 Beschäftigte?" Lage3.ueberMittel nor221 (linkR `zaehlMittel)
      (.blatt .gross) (.blatt .mittel) (.blatt .gross))
    (.blatt .klein) (.blatt .mittel)

def bild3 : Baum Lage3 Blatt :=
  .fragen3 "oeff" "Börsennotiert, Bank oder\nVersicherung (öffentliches\nInteresse)?" Lage3.oeffentlichesInteresse nor221 (linkR `klasse)
    (.blatt .gross)
    (.fragen3 "kleinst" "Mindestens zwei überschritten:\nBilanzsumme 450.000, Umsatz\n900.000 Euro, 10 Beschäftigte?" Lage3.ueberKleinst nor221 (linkR `zaehlKleinst)
      kleinFrage
      (.fragen3 "bet" "Investment- oder reine\nBeteiligungsgesellschaft?" Lage3.beteiligung nor221 (linkR `klasse)
        kleinFrage (.blatt .kleinst) kleinFrage)
      kleinFrage)
    kleinFrage

/-! ## Bild 4: Der Verein -/

structure Lage4 where
  /-- § 22 Abs 2: die Grenzen für den erweiterten Abschluss in zwei Jahren. -/
  ueberGross : Wertung
  frueherGross : Wertung
  /-- § 22 Abs 1: über eine Million in zwei Jahren. -/
  ueberMio : Wertung
  frueherMio : Wertung

def mioFrage : Baum Lage4 Blatt :=
  .fragen3 "mio" "Zwei Jahre\nhintereinander je mehr\nals 1 Million Euro\ngewöhnliche Einnahmen\n(oder je Ausgaben)?" Lage4.ueberMio nor22 (linkA `grosserVerein)
    (.blatt .jahresabschluss)
    (.fragen3 "miof" "War das früher so und\nseither nie zwei Jahre\nhintereinander\ndarunter?" Lage4.frueherMio nor22 (linkV `pflichtBleibt)
      (.blatt .jahresabschluss) (.blatt .einnahmenAusgaben) (.blatt .vereinOffen))
    (.blatt .vereinOffen)

def bild4 : Baum Lage4 Blatt :=
  .fragen3 "gross" "Zwei Jahre\nhintereinander je mehr\nals 3 Millionen Euro\ngewöhnliche\nEinnahmen (oder je\nAusgaben), oder je mehr\nals 1 Million Euro\nPublikumsspenden?" Lage4.ueberGross nor22 (linkV `erweitert)
    (.blatt .erweitert)
    (.fragen3 "grossf" "War das früher so und\nseither nie zwei Jahre\nhintereinander\ndarunter?" Lage4.frueherGross nor22 (linkV `pflichtBleibt)
      (.blatt .erweitert) mioFrage (.blatt .vereinOffen))
    (.blatt .vereinOffen)

/-! ## Die Kästen -/

def Blatt.text : Blatt → String
  | .formOffen => "Offen: Lassen Sie die\nRechtsform klären.\nFühren Sie bis dahin\nBücher."
  | .zumVerein => "Für Vereine gelten\neigene Regeln: weiter\nmit Bild 4."
  | .genossenschaft => "Ja: Rechnungswesen und\njedes Jahr ein\nAbschluss. Größere\nbilanzieren nach den\nRegeln des UGB."
  | .stiftung => "Ja: Der\nStiftungsvorstand muss\nBücher führen und\nbilanzieren."
  | .kapital => "Ja, immer: Bücher und\nJahresabschluss. Wie\ngroß die Gesellschaft\nist, sagt Bild 3."
  | .ohneVollhafter => "Ja, immer: Bücher und\nJahresabschluss."
  | .ausgenommen => "Nach dem UGB nein.\nSteuerlich\nAufzeichnungen führen.\nLand- und\nforstwirtschaftliche\nBetriebe: ab 2027 bei\nmehr als 1 Million Euro\nUmsatz in zwei Jahren\nBücher auch steuerlich."
  | .zumUmsatz => "Es kommt auf den Umsatz\nan: weiter mit Bild 2."
  | .altesJahr => "Begann es vor 2027,\ngelten die alten Werte:\n700.000 Euro in zwei\nJahren oder 1.000.000\nEuro in einem. Siehe\nText."
  | .nachfolge => "Offen: Meist gilt die\nPflicht schon ab dem\nnächsten Jahr, außer\nder übernommene Betrieb\nlag zwei Jahre\ndarunter. Führen Sie\nBücher und fragen Sie\nnach."
  | .jaUmsatz => "Ja: Ab diesem\nGeschäftsjahr Bücher\nführen und bilanzieren.\nEinzelunternehmen\nmüssen ins Firmenbuch."
  | .weiterFuehren => "Offen: Führen Sie\nweiter Bücher und\nbilanzieren Sie, bis\neine Steuerberatung den\nWegfall bestätigt."
  | .neinUmsatz => "Nach dem UGB nein.\nSteuerlich Einnahmen\nund Ausgaben\naufzeichnen, Gewerbe\nauch ein\nWareneingangsbuch."
  | .kleinst => "Kleinst-\nkapitalgesellschaft."
  | .klein => "Kleine\nKapitalgesellschaft."
  | .mittel => "Mittelgroße\nKapitalgesellschaft."
  | .gross => "Große\nKapitalgesellschaft."
  | .vereinOffen => "Offen: Klären Sie die\nZahlen und fragen Sie\neine Beratung. Bis dahin\nden strengeren Abschluss\nvorbereiten."
  | .erweitert => "Erweiterter\nJahresabschluss und\nPrüfung durch einen\nAbschlussprüfer."
  | .jahresabschluss => "Jahresabschluss mit\nBilanz und Gewinn- und\nVerlustrechnung, ab dem\nfolgenden\nRechnungsjahr."
  | .einnahmenAusgaben => "Einnahmen und Ausgaben\naufrechnen, mit\nVermögensübersicht,\ninnerhalb von 5 Monaten\nnach Ende des\nRechnungsjahres."

def Blatt.kurz : Blatt → String
  | .formOffen => "b-formoffen" | .zumVerein => "b-verein" | .genossenschaft => "b-gen" | .stiftung => "b-stift" | .kapital => "b-kap"
  | .ohneVollhafter => "b-ohnevoll" | .ausgenommen => "b-ausgenommen" | .zumUmsatz => "b-umsatz" | .altesJahr => "b-alt"
  | .nachfolge => "b-nachfolge" | .jaUmsatz => "b-ja" | .weiterFuehren => "b-weiter" | .neinUmsatz => "b-nein" | .kleinst => "b-kleinst"
  | .klein => "b-klein" | .mittel => "b-mittel" | .gross => "b-gross" | .vereinOffen => "b-vereinoffen" | .erweitert => "b-erweitert"
  | .jahresabschluss => "b-ja-verein" | .einnahmenAusgaben => "b-ear"

def Blatt.nor : Blatt → String
  | .zumVerein | .vereinOffen | .erweitert | .jahresabschluss => nor22
  | .einnahmenAusgaben => "NOR40029832"
  | .genossenschaft => "NOR40275603"
  | .stiftung => "NOR12037024"
  | .kleinst | .klein | .mittel | .gross => nor221
  | _ => nor189

def Blatt.url : Blatt → String
  | .zumVerein | .vereinOffen | .erweitert => linkV `erweitert
  | .jahresabschluss => linkA `grosserVerein
  | .einnahmenAusgaben => linkV `erstellungsfristMonate
  | .kleinst | .klein | .mittel | .gross => linkR `klasse
  | .jaUmsatz | .neinUmsatz | .weiterFuehren | .nachfolge | .altesJahr => linkR `pflicht
  | _ => linkR `rechnungslegungspflichtig

def kasten (b : Blatt) : Kasten := { id := b.kurz, text := b.text, nor := b.nor, url := b.url }

def rechtsformDiagramm : Diagramm := zeichnen "Muss ich Bücher führen und bilanzieren?\nBei „unklar“ weiter Bücher führen" kasten bild1
def umsatzDiagramm : Diagramm := zeichnen "Umsatzgrenze für 2027 (Geschäftsjahr = Kalenderjahr)" kasten bild2
def groesseDiagramm : Diagramm := zeichnen "Wie groß ist die Gesellschaft?\nAn zwei Stichtagen hintereinander gemessen" kasten bild3
def vereinDiagramm : Diagramm := zeichnen "Verein: Welche Rechnung?" kasten bild4

/-! ## Vergleich mit dem Modell -/

/-- Die Antworten zu Umsatzerlösen `u` in Cent je Geschäftsjahr (Jahr 0 ist 2023, Jahr 4 ist 2027), ohne Übernahme. -/
def lageZu (u : Nat → Nat) : Lage2 :=
  { ab2027 := .ja, uebernommen := .nein, hoch2026 := .ofBool (decide (150000000 ≤ u 3))
    zweiUeber := .ofBool (decide (100000000 < u 1) && decide (100000000 < u 2))
    zweiUnter := .ofBool (decide (u 2 ≤ 100000000) && decide (u 3 ≤ 100000000))
    bisher := .ofBool (pflichtMit 70000000 30000000 u 3) }

/-- Die neuen, höheren Werte machen nie mehr Jahre pflichtig als die alten. -/
theorem pflichtMit_hoeher (u : Nat → Nat) (n : Nat) (h : pflichtMit 100000000 50000000 u n = true) : pflichtMit 70000000 30000000 u n = true := by
  induction n with
  | zero => simp [pflichtMit] at h
  | succ n ih =>
    simp only [pflichtMit, schritt, Bool.or_eq_true, Bool.and_eq_true, Bool.not_eq_true', Bool.and_eq_false_iff, decide_eq_true_eq, decide_eq_false_iff_not] at h ⊢
    rcases h with (⟨⟨h1, h2⟩, h3⟩ | h2) | ⟨hv, he⟩
    · exact Or.inl (Or.inl ⟨⟨h1, by omega⟩, by omega⟩)
    · exact Or.inl (Or.inr (by omega))
    · refine Or.inr ⟨ih hv, ?_⟩
      rcases he with (he | he) | he
      · exact Or.inl (Or.inl he)
      · exact Or.inl (Or.inr (by omega))
      · exact Or.inr (by omega)

private theorem pflicht_2027 (u : Nat → Nat) (b : Bool) (hneu : pflichtMit 100000000 50000000 u 4 = b)
    (halt : pflichtFortgeschrieben u 3 1 = b) : pflicht ⟨2027, 1, 1⟩ u 4 = some b := by
  have e1 : schwelleCent ⟨2027, 1, 1⟩ = 100000000 := by decide
  have e2 : ueberschreitungCent ⟨2027, 1, 1⟩ = 50000000 := by decide
  have e3 : neueWerte ⟨2027, 1, 1⟩ = true := by decide
  simp only [pflicht, e1, e2, e3, ite_true]
  rw [hneu]
  show (if 4 < 1 then some b else if b == pflichtFortgeschrieben u 3 1 then some b else none) = some b
  rw [halt]; simp

private theorem fort31 (u : Nat → Nat) : pflichtFortgeschrieben u 3 1 = schritt 100000000 50000000 u 3 (pflichtMit 70000000 30000000 u 3) := by
  have e1 : schwelleCent ⟨2027, 1, 1⟩ = 100000000 := by decide
  have e2 : ueberschreitungCent ⟨2027, 1, 1⟩ = 50000000 := by decide
  have e3 : schwelleCent ⟨2026, 1, 1⟩ = 70000000 := by decide
  have e4 : ueberschreitungCent ⟨2026, 1, 1⟩ = 30000000 := by decide
  simp only [pflichtFortgeschrieben, e1, e2, e3, e4, Nat.add_zero]

private theorem neu4 (u : Nat → Nat) : pflichtMit 100000000 50000000 u 4 = schritt 100000000 50000000 u 3 (pflichtMit 100000000 50000000 u 3) := rfl

/-- Wann Bild 2 ‚ja‘ sagt. -/
theorem bild2_ja (l : Lage2) : auswerten l bild2 = .jaUmsatz ↔
    l.ab2027 = .ja ∧ l.uebernommen = .nein ∧ (l.hoch2026 = .ja ∨ (l.hoch2026 = .nein ∧ l.zweiUeber = .ja)) := by
  obtain ⟨a, b, c, d, e, f⟩ := l
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> cases f <;> decide

/-- Wann Bild 2 ‚nach dem UGB nein‘ sagt. -/
theorem bild2_nein (l : Lage2) : auswerten l bild2 = .neinUmsatz ↔
    l.ab2027 = .ja ∧ l.uebernommen = .nein ∧ l.hoch2026 = .nein ∧ l.zweiUeber = .nein ∧ (l.zweiUnter = .ja ∨ (l.zweiUnter = .nein ∧ l.bisher = .nein)) := by
  obtain ⟨a, b, c, d, e, f⟩ := l
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> cases f <;> decide

private theorem ofBool_ja (b : Bool) : Wertung.ofBool b = .ja ↔ b = true := by cases b <;> decide
private theorem ofBool_nein (b : Bool) : Wertung.ofBool b = .nein ↔ b = false := by cases b <;> decide

/-- **Satz:** Sagt Bild 2 für irgendwelche Umsätze ‚ja‘, sagt das Modell ‚pflichtig‘ im Geschäftsjahr 2027. -/
theorem umsatz_wie_modell (u : Nat → Nat) (h : auswerten (lageZu u) bild2 = .jaUmsatz) : pflicht ⟨2027, 1, 1⟩ u 4 = some true := by
  rw [bild2_ja] at h
  simp only [lageZu, ofBool_ja, ofBool_nein, decide_eq_true_eq, Bool.and_eq_true] at h
  rcases h.2.2 with h1 | ⟨_, h2⟩
  · apply pflicht_2027
    · rw [neu4]; simp [schritt, h1]
    · rw [fort31]; simp [schritt, h1]
  · apply pflicht_2027
    · rw [neu4]; simp [schritt, h2.1, h2.2]
    · rw [fort31]; simp [schritt, h2.1, h2.2]

/-- **Satz:** Sagt Bild 2 ‚nach dem UGB nein‘, sagt das Modell ‚nicht pflichtig‘ im Geschäftsjahr 2027, auch wenn die Person 2026 noch bilanzieren musste und zwei Jahre darunter lag. -/
theorem umsatz_nein_wie_modell (u : Nat → Nat) (h : auswerten (lageZu u) bild2 = .neinUmsatz) : pflicht ⟨2027, 1, 1⟩ u 4 = some false := by
  rw [bild2_nein] at h
  simp only [lageZu, ofBool_ja, ofBool_nein, decide_eq_true_eq, decide_eq_false_iff_not, Bool.and_eq_true, Bool.and_eq_false_iff] at h
  obtain ⟨_, _, h1, h2, h3⟩ := h
  have es : schwelleCent ⟨2027, 1, 1⟩ = 100000000 := by decide
  rcases h3 with h3 | ⟨_, hb⟩
  · exact zwei_jahre_darunter_entfaellt ⟨2027, 1, 1⟩ u 3 (by omega) (by rw [es]; exact h3.2) (by rw [es]; exact h3.1)
  have hneu3 : pflichtMit 100000000 50000000 u 3 = false := by
    cases h : pflichtMit 100000000 50000000 u 3
    · rfl
    · rw [pflichtMit_hoeher u 3 h] at hb; cases hb
  have hs : schritt 100000000 50000000 u 3 false = false := by
    have a : ¬ 150000000 ≤ u 3 := h1
    have b : (decide (100000000 < u 2) && decide (100000000 < u 1)) = false := by
      simp only [Bool.and_eq_false_iff, decide_eq_false_iff_not]; omega
    simp [schritt, a, b]
  apply pflicht_2027
  · rw [neu4, hneu3, hs]
  · rw [fort31, hb, hs]

/-- Die Antworten zu den Merkmalen an einem Stichtag. -/
def lageGroesse (m : Merkmale) : Lage3 :=
  ⟨.ofBool m.oeffentlichesInteresse, .ofBool (decide (2 ≤ zaehlKleinst m)), .ofBool m.investmentOderBeteiligung,
    .ofBool (decide (2 ≤ zaehlKlein m)), .ofBool (decide (2 ≤ zaehlMittel m))⟩

/-- Das Ergebnis des Bildes zur Größe als Klasse des Modells. -/
def Blatt.klasse : Blatt → Option Klasse
  | .kleinst => some .kleinst
  | .klein => some .klein
  | .mittel => some .mittel
  | .gross => some .gross
  | _ => none

/-- **Satz:** Bild 3 gibt für alle Merkmale die Größenklasse des Modells. -/
theorem groesse_wie_modell (m : Merkmale) : (auswerten (lageGroesse m) bild3).klasse = some (klasse m) := by
  have e : klasse m = klasseAus m.oeffentlichesInteresse m.investmentOderBeteiligung (zaehlKleinst m) (zaehlKlein m) (zaehlMittel m) := rfl
  rw [e]
  unfold lageGroesse klasseAus
  cases ho : m.oeffentlichesInteresse <;> cases hi : m.investmentOderBeteiligung <;>
    by_cases a : zaehlKleinst m ≤ 1 <;> by_cases b : zaehlKlein m ≤ 1 <;> by_cases c : zaehlMittel m ≤ 1
  all_goals
    have a' : decide (2 ≤ zaehlKleinst m) = !decide (zaehlKleinst m ≤ 1) := by
      by_cases h : zaehlKleinst m ≤ 1
      · rw [decide_eq_true h]; simp; omega
      · rw [decide_eq_false h]; simp; omega
    have b' : decide (2 ≤ zaehlKlein m) = !decide (zaehlKlein m ≤ 1) := by
      by_cases h : zaehlKlein m ≤ 1
      · rw [decide_eq_true h]; simp; omega
      · rw [decide_eq_false h]; simp; omega
    have c' : decide (2 ≤ zaehlMittel m) = !decide (zaehlMittel m ≤ 1) := by
      by_cases h : zaehlMittel m ≤ 1
      · rw [decide_eq_true h]; simp; omega
      · rw [decide_eq_false h]; simp; omega
    simp [a', b', c', a, b, c, bild3, kleinFrage, auswerten, Baum.fragen3, drei, Frage.dreifach, stelle, Wertung.ofBool, Blatt.klasse]

/-- **Satz:** Die Zahlen in den Fragen von Bild 3 sind die Grenzen des Modells: ein Euro darüber zählt, die Grenze selbst nicht. -/
theorem groesse_zahlen :
    zaehlKleinst ⟨450000, 900000, 10, false, false⟩ = 0 ∧ zaehlKleinst ⟨450001, 900001, 11, false, false⟩ = 3 ∧
    zaehlKlein ⟨6250000, 12500000, 50, false, false⟩ = 0 ∧ zaehlKlein ⟨6250001, 12500001, 51, false, false⟩ = 3 ∧
    zaehlMittel ⟨25000000, 50000000, 250, false, false⟩ = 0 ∧ zaehlMittel ⟨25000001, 50000001, 251, false, false⟩ = 3 := by
  decide

/-- Die Antworten eines Vereins zu den Zahlen zweier Jahre in Cent, ohne frühere Pflicht. -/
def lageVerein (e1 a1 s1 e2 a2 s2 : Nat) : Lage4 :=
  ⟨VerG.Rechnungslegung.erweitert e1 a1 s1 e2 a2 s2, .nein, VerG.Aufbewahrung.grosserVerein e1 a1 e2 a2, .nein⟩

/-- **Satz:** Bild 4 sagt ‚erweitert‘, ‚Jahresabschluss‘ oder ‚Einnahmen-Ausgaben‘ genau nach den Modellen zu § 22 Abs 2 und Abs 1. -/
theorem verein_wie_modell (e1 a1 s1 e2 a2 s2 : Nat) :
    let b := auswerten (lageVerein e1 a1 s1 e2 a2 s2) bild4
    (b = .erweitert ↔ VerG.Rechnungslegung.erweitert e1 a1 s1 e2 a2 s2 = .ja) ∧
    (b = .jahresabschluss ↔ VerG.Rechnungslegung.erweitert e1 a1 s1 e2 a2 s2 = .nein ∧ VerG.Aufbewahrung.grosserVerein e1 a1 e2 a2 = .ja) ∧
    (b = .einnahmenAusgaben ↔ VerG.Rechnungslegung.erweitert e1 a1 s1 e2 a2 s2 = .nein ∧ VerG.Aufbewahrung.grosserVerein e1 a1 e2 a2 = .nein) := by
  simp only [lageVerein]
  cases VerG.Rechnungslegung.erweitert e1 a1 s1 e2 a2 s2 <;> cases VerG.Aufbewahrung.grosserVerein e1 a1 e2 a2 <;> decide

/-- **Satz:** Die Grenze des § 125 BAO, die der Kasten zu Land- und Forstwirtschaft nennt, ist ab 2027 eine Million Euro. -/
theorem bao_grenze_2027 : BAO.Pflichten120.grenzeCent 2027 2025 false = 100000000 := by decide

/-! ## Jedes Blatt, das Bild -/

/-- **Satz:** Jedes Ergebnis von Bild 1 ist erreichbar. -/
theorem rechtsform_jedes_blatt :
    [(⟨.offen, .nein, .nein, .nein, .nein, .nein⟩ : Lage1), ⟨.ja, .nein, .nein, .nein, .nein, .nein⟩, ⟨.nein, .ja, .nein, .nein, .nein, .nein⟩,
      ⟨.nein, .nein, .ja, .nein, .nein, .nein⟩, ⟨.nein, .nein, .nein, .ja, .nein, .nein⟩, ⟨.nein, .nein, .nein, .nein, .ja, .nein⟩,
      ⟨.nein, .nein, .nein, .nein, .nein, .ja⟩, ⟨.nein, .nein, .nein, .nein, .nein, .nein⟩].map (auswerten · bild1) =
      [.formOffen, .zumVerein, .genossenschaft, .stiftung, .kapital, .ohneVollhafter, .ausgenommen, .zumUmsatz] := by
  decide

/-- **Satz:** Jedes Ergebnis von Bild 2 ist erreichbar. -/
theorem umsatz_jedes_blatt :
    [(⟨.nein, .nein, .nein, .nein, .nein, .nein⟩ : Lage2), ⟨.ja, .ja, .nein, .nein, .nein, .nein⟩, ⟨.ja, .nein, .ja, .nein, .nein, .nein⟩,
      ⟨.ja, .nein, .nein, .nein, .nein, .ja⟩, ⟨.ja, .nein, .nein, .nein, .ja, .nein⟩].map (auswerten · bild2) =
      [.altesJahr, .nachfolge, .jaUmsatz, .weiterFuehren, .neinUmsatz] := by
  decide

/-- **Satz:** Jedes Ergebnis von Bild 4 ist erreichbar. -/
theorem verein_jedes_blatt :
    [(⟨.offen, .nein, .nein, .nein⟩ : Lage4), ⟨.ja, .nein, .nein, .nein⟩, ⟨.nein, .nein, .ja, .nein⟩, ⟨.nein, .nein, .nein, .nein⟩].map (auswerten · bild4) =
      [.vereinOffen, .erweitert, .jahresabschluss, .einnahmenAusgaben] := by
  decide

theorem buecher_anfang :
    [rechtsformDiagramm, umsatzDiagramm, groesseDiagramm, vereinDiagramm].map (fun d => (d.knoten.filter (fun k => decide (k.art = .anfang))).map (·.id)) =
      [["verein"], ["ab"], ["oeff"], ["gross"]] := by
  decide +kernel

theorem buecher_verlinkt : [rechtsformDiagramm, umsatzDiagramm, groesseDiagramm, vereinDiagramm].all alleKnotenVerlinkt = true := by decide +kernel

theorem buecher_wohlgeformt : rechtsformDiagramm.Wohlgeformt ∧ umsatzDiagramm.Wohlgeformt ∧ groesseDiagramm.Wohlgeformt ∧ vereinDiagramm.Wohlgeformt := by decide +kernel

theorem buecher_offene_gezeichnet : offeneGezeichnet kasten [bild1] = true ∧ offeneGezeichnet kasten [bild2] = true ∧ offeneGezeichnet kasten [bild4] = true := by decide +kernel

end AustrianLawLean.UGB.DiagrammBuecher

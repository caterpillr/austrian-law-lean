import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.JournG.Veraeusserung
import AustrianLawLean.Grundlagen.Datum

/-!
# Journalistengesetz: Bescheinigung, Schiedsgericht beim Richtungswechsel und Unabdingbarkeit (§§ 2, 12, 14 JournG)

Journalistengesetz (JournG), StGBl. Nr. 88/1920, Gesetzesnummer 10008068. Fassung: RIS, geltende Fassung am
25. Dezember 2026, CC BY 4.0. § 2 (`NOR12092354`), § 12 (`NOR40022550`, ab 1. 1. 2002), § 14 (`NOR12092366`).

Zitate:
* **§ 2 Abs 1 JournG:** „Jedem Redakteur ist am Tage seines Dienstantrittes eine schriftliche Bescheinigung des zwischen ihm und
  der Zeitungsunternehmung abgeschlossenen Arbeitsvertrages einzuhändigen.“
* **§ 2 Abs 2 JournG:** „Diese Bescheinigung hat insbesondere zu enthalten: 1. die möglichst genaue Bezeichnung des
  Arbeitsgebietes (Ressort), in dem sich der Redakteur zu betätigen hat; 2. die Höhe der festen Bezüge sowie des Honorars für
  besondere Leistungen und die Vereinbarungen über die Vergütung für Dienstauslagen; 3. den Verhältnissatz, in dem sich die
  festen Bezüge bei längerer Dauer des Arbeitsverhältnisses von mindestens fünf zu fünf Jahren bis zum sechzigsten Lebensjahr
  erhöhen; 4. die Dauer des jährlichen Urlaubes, 5. die Dauer der Kündigungsfrist.“
* **§ 12 Abs 1 JournG:** „Über die Frage, ob die Voraussetzungen für eine Auflösung im Sinne des § 11 Abs. 1 vorliegen,
  entscheidet ein fünfgliedriges Schiedsgericht, das aus je zwei von den beiden Streitteilen zu bestellenden Schiedsrichtern und
  einem von diesen vier Schiedsrichtern mit Stimmenmehrheit zu wählenden Obmann zusammengesetzt ist.“
* **§ 12 Abs 3 Satz 2 JournG:** „Findet das Schiedsgericht, daß die Behauptung des Redakteurs über den Wechsel der politischen
  Richtung wider besseres Wissen erhoben wurde, so kann es eine Mutwillensstrafe bis zum Betrage von 485 Euro über ihn
  verhängen (§ 220 ZPO).“
* **§ 14 JournG:** „Die Rechte, die den Redakteuren auf Grund dieses Gesetzes zustehen, können durch den Arbeitsvertrag weder
  aufgehoben noch beschränkt werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Wie das Modell liest

* **Bescheinigung (§ 2):** Geprüft werden Schriftform, Übergabe am Tag des Dienstantritts und die fünf angeführten Inhalte
  („insbesondere“, die Liste ist nicht abschließend). Eine leere Mängelliste heißt daher ‚keiner der geprüften Punkte fehlt‘.
  Eine spätere Übergabe ist ein Mangel (`zuSpaet`). Ob eine frühere Übergabe genügt, sagt der Text nicht: Die Mängelliste
  führt sie nicht, `zeitpunktGewahrt` antwortet `offen`.
* **Obmannwahl (§ 12 Abs 1):** „Stimmenmehrheit“ der vier Schiedsrichter liest das Modell als mindestens drei von vier
  (**Lesart**; bei zwei zu zwei kommt die Wahl nicht zustande, dann bestellt der Präsident einen Obmann nach Abs 2).
* **Mutwillensstrafe (§ 12 Abs 3):** Die Grenze von 485 Euro gilt seit 1. Jänner 2002; für frühere Tage antwortet das Modell
  `none` (die Schilling-Fassung wurde nicht gelesen). „Kann“ ist eine Befugnis.

## Geltungsbeginn

Das Gesetz gilt seit seiner Kundmachung 1920 (§ 24 Abs 1) und erfasst auch die damals bestehenden Verträge (§ 15). § 12
Abs 3 in der Euro-Fassung gilt seit 1. Jänner 2002 (§ 24 Abs 4). §§ 2 und 14 stehen in der Stammfassung. Gelesen: §§ 15
und 24.

## Rechtsprechung

Abgefragt am 25. 12. 2026: `ris.py judikatur "JournG §2"` und `"JournG §12"` bei Justiz, VwGH und VfGH: je 0 Treffer. § 14 nicht
abgefragt.

## Befunde

* **Ohne Schriftform fehlt die Bescheinigung, auch wenn alle Inhalte stimmen** (`ohne_schriftform`).
* **Eine Vertragsklausel, die ein Recht des Gesetzes beschränkt, ist unwirksam** (`beschraenkende_klausel_unwirksam`).

## Nicht modelliert

* § 12 Abs 2 (der Obmann „muß Mitglied der Nationalversammlung sein“: eine Bezeichnung aus der Zeit vor dem B-VG, deren heutige
  Bedeutung das Modell nicht entscheidet), Abs 3 Satz 1 (Verweis auf das schiedsrichterliche Verfahren der ZPO) und Abs 4
  (Bindung des Gerichts).
* § 2: ob eine Bezeichnung „möglichst genau“ ist, ist eine Wertung des Aufrufers (Eingabe je Inhalt).
* § 15 (Anwendung auf die 1920 bestehenden Arbeitsverhältnisse).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 2, 12 und 14 JournG | `ohne_schriftform`, `obmann_patt`, `beschraenkende_klausel_unwirksam`

set_option autoImplicit false

namespace AustrianLawLean.JournG.Arbeitsvertrag

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen

/-! ## § 2: die Bescheinigung -/

/-- Die in § 2 Abs 2 angeführten Inhalte. -/
inductive Inhalt where
  | ressort | bezuege | steigerungssatz | urlaub | kuendigungsfrist
  deriving DecidableEq, Repr

/-- Z 1 bis 5 in Reihenfolge. -/
def inhalte : List Inhalt := [.ressort, .bezuege, .steigerungssatz, .urlaub, .kuendigungsfrist]

/-- Ein Mangel der Bescheinigung. -/
inductive Mangel where
  | nichtSchriftlich
  | zuSpaet
  | fehlt (i : Inhalt)
  deriving DecidableEq, Repr

/-- Die Bescheinigung. -/
structure Bescheinigung where
  schriftlich : Bool
  dienstantritt : Datum
  /-- Tag der Übergabe. -/
  uebergeben : Datum
  enthaelt : Inhalt → Bool

/-- § 2 Abs 1 und 2: Die Mängel. Eine frühere Übergabe steht nicht in der Liste (siehe `zeitpunktGewahrt`).

    @key 10008068/p2 -/
def maengel (b : Bescheinigung) : List Mangel :=
  (if b.schriftlich then [] else [.nichtSchriftlich]) ++
  (if Datum.lt b.dienstantritt b.uebergeben then [.zuSpaet] else []) ++
  (inhalte.filter (fun i => !b.enthaelt i)).map .fehlt

/-- § 2 Abs 1: „am Tage seines Dienstantrittes“. Später ist nein, am Tag ja, vorher regelt es der Text nicht.

    @key 10008068/p2/abs1 -/
def zeitpunktGewahrt (dienstantritt uebergeben : Datum) : Wertung :=
  if Datum.lt dienstantritt uebergeben then .nein else if dienstantritt = uebergeben then .ja else .offen

/-- Muster: schriftlich, am Tag des Dienstantritts, alle Inhalte. -/
def musterBescheinigung : Bescheinigung := ⟨true, ⟨2027, 1, 4⟩, ⟨2027, 1, 4⟩, fun _ => true⟩

theorem muster_ohne_maengel : maengel musterBescheinigung = [] := by decide

theorem ohne_schriftform :
    maengel { musterBescheinigung with schriftlich := false } = [.nichtSchriftlich] := by decide

theorem fehlender_inhalt :
    maengel { musterBescheinigung with enthaelt := fun i => i != .steigerungssatz } = [.fehlt .steigerungssatz] := by decide

theorem zeitpunkt_faelle :
    zeitpunktGewahrt ⟨2027, 1, 4⟩ ⟨2027, 1, 4⟩ = .ja ∧ zeitpunktGewahrt ⟨2027, 1, 4⟩ ⟨2027, 1, 5⟩ = .nein ∧
    zeitpunktGewahrt ⟨2027, 1, 4⟩ ⟨2027, 1, 3⟩ = .offen ∧
    maengel { musterBescheinigung with uebergeben := ⟨2027, 1, 5⟩ } = [.zuSpaet] := by decide

/-! ## § 12: Schiedsgericht beim Wechsel der politischen Richtung -/

/-- § 12 Abs 1: Stimmen die Zahlen der Besetzung (je zwei Schiedsrichter beider Streitteile und ein Obmann)? Bestellung und
    Wahl prüft die Funktion nicht.

    @key 10008068/p12/abs1

    @nicht-modelliert 10008068/p12/abs4: Bindung des Gerichts an den Schiedsspruch, modelliert in `JournG.Veraeusserung.massgeblich`.
    @nicht-modelliert 10008068/p12/abs3/satz1: Allgemeiner Verweis auf das schiedsrichterliche Verfahren der ZPO; die Verfahrensregeln stehen dort. -/
def besetzungRichtig (redakteur unternehmung obmaenner : Nat) : Bool :=
  redakteur == 2 && unternehmung == 2 && obmaenner == 1

theorem besetzung_faelle :
    besetzungRichtig 2 2 1 = true ∧ besetzungRichtig 3 2 1 = false ∧ besetzungRichtig 2 1 1 = false ∧
    besetzungRichtig 2 2 0 = false ∧ besetzungRichtig 2 2 2 = false := by decide

/-- § 12 Abs 1 und 2: Wie kommt der Obmann zustande? `stimmen` ist die Zahl der vier Schiedsrichter, die für denselben
    Kandidaten stimmen; `none` bei mehr als vier. `true`: durch Wahl, `false`: Bestellung durch den Präsidenten.
    **Lesart:** „Stimmenmehrheit“ als mehr als die Hälfte der vier; die Gegenlesart (relative Mehrheit) ist `obmannRelativ`.

    @key 10008068/p12/abs1
    @key 10008068/p12/abs2 -/
def obmannDurchWahl (stimmen : Nat) : Option Bool := if 4 < stimmen then none else some (3 ≤ stimmen)

theorem obmann_patt :
    obmannDurchWahl 2 = some false ∧ obmannDurchWahl 3 = some true ∧ obmannDurchWahl 4 = some true ∧
    obmannDurchWahl 0 = some false ∧ obmannDurchWahl 5 = none := by decide

/-- Gegenlesart: relative Mehrheit, mehr Stimmen als jeder andere Kandidat (`staerksterAnderer`). -/
def obmannRelativ (stimmen staerksterAnderer : Nat) : Bool := staerksterAnderer < stimmen

/-- Bei zwei Stimmen gegen zweimal eine gehen die Lesarten auseinander. -/
theorem obmann_lesarten : obmannDurchWahl 2 = some false ∧ obmannRelativ 2 1 = true ∧ obmannRelativ 2 2 = false := by
  decide

/-- § 12 Abs 3 Satz 2: Darf das Schiedsgericht eine Mutwillensstrafe in dieser Höhe (in Cent) verhängen? `widerBesseresWissen`
    ist der Befund des Schiedsgerichts. `none`: Tag vor dem 1. Jänner 2002.

    @key 10008068/p12/abs3/satz2 -/
def mutwillensstrafeZulaessig (stichtag : Datum) (widerBesseresWissen : Wertung) (betragCent : Nat) : Option Wertung :=
  if Datum.lt stichtag ⟨2002, 1, 1⟩ then none
  else some (JournG.Veraeusserung.mutwillensstrafe widerBesseresWissen betragCent)

theorem mutwillensstrafe_grenzen :
    mutwillensstrafeZulaessig ⟨2026, 12, 25⟩ .ja 48500 = some .ja ∧
    mutwillensstrafeZulaessig ⟨2026, 12, 25⟩ .ja 48501 = some .nein ∧
    mutwillensstrafeZulaessig ⟨2026, 12, 25⟩ .nein 1 = some .nein ∧
    mutwillensstrafeZulaessig ⟨2026, 12, 25⟩ .offen 48500 = some .offen ∧
    mutwillensstrafeZulaessig ⟨2026, 12, 25⟩ .offen 48501 = some .nein ∧
    mutwillensstrafeZulaessig ⟨2002, 1, 1⟩ .ja 1 = some .ja ∧
    mutwillensstrafeZulaessig ⟨2001, 12, 31⟩ .ja 1 = none := by decide

/-! ## § 14: Unabdingbarkeit -/

/-- § 14: Ist eine Vertragsklausel mit diesem Gesetz vereinbar? `beschraenkt`: Sie hebt ein dem Redakteur zustehendes Recht auf
    oder beschränkt es. Sonst sagt § 14 nichts (`offen`, das Modell prüft keine anderen Gründe der Unwirksamkeit).

    @key 10008068/p14 -/
def klauselWirksam (beschraenkt : Wertung) : Wertung :=
  match beschraenkt with
  | .ja => .nein
  | _ => .offen

theorem beschraenkende_klausel_unwirksam :
    klauselWirksam .ja = .nein ∧ klauselWirksam .nein = .offen ∧ klauselWirksam .offen = .offen := by decide

end AustrianLawLean.JournG.Arbeitsvertrag

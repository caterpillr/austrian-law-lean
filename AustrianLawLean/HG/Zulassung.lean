import AustrianLawLean.Grundlagen.Wertung

/-!
# Hochschulgesetz 2005: Zulassung zu ordentlichen Studien und neuerliche Zulassung (§ 52 HG)

Fassung: RIS, geltende Fassung vom 13. Dezember 2026, Hochschulgesetz 2005 (Gesetzesnummer `20004626`,
BGBl. I Nr. 30/2006). § 52 (`NOR40261651`, in Kraft seit 1. 5. 2024).

Zitate:
* **§ 52 Abs 1 HG:** „Die Zulassung zu einem ordentlichen Studium setzt voraus: 1. die allgemeine
  Universitätsreife, 2. die besondere Universitätsreife für das gewählte Studium und 3. die für den
  erfolgreichen Studienfortgang notwendigen Kenntnisse der deutschen Sprache.“
* **§ 52 Abs 2 HG:** „Die Zulassung zu einem Lehramtsstudium oder einem Studium für Berufstätigkeiten an
  elementarpädagogischen oder sozialpädagogischen Bildungseinrichtungen setzt abweichend von Abs. 1 voraus: 1. die
  allgemeine Universitätsreife, 2. die besondere Universitätsreife für das gewählte Studium, 3. die für die
  Ausübung des jeweiligen Berufes erforderlichen Kenntnisse der deutschen Sprache und 4. die Eignung für das
  Studium und die jeweilige berufliche Tätigkeit.“
* **§ 52 Abs 6 HG (Auszug):** „Nach dem Erlöschen der Zulassung wegen der negativen Beurteilung bei der letzten
  zulässigen Wiederholung einer Prüfung (§ 59 Abs. 1 Z 3) ist die neuerliche Zulassung an der Pädagogischen
  Hochschule oder bei gemeinsam eingerichteten Studien an den beteiligten Bildungseinrichtungen, für jene Studien,
  bei denen die Absolvierung derselben Prüfung verpflichtend vorgesehen ist, nicht zulässig. Beim Lehramtsstudium
  Sekundarstufe (Allgemeinbildung) ist davon abweichend eine neuerliche Zulassung zum Studium ausschließlich für
  jene Unterrichtsfächer oder Spezialisierungen zulässig, bei denen die Absolvierung derselben Prüfung nicht
  verpflichtend vorgesehen ist. Erlischt bei einem Lehramtsstudium die Zulassung aufgrund des § 59 Abs. 1 Z 7, ist
  eine neuerliche Zulassung zu einem Lehramtsstudium nicht zulässig. Erlischt bei einem Studium die Zulassung
  aufgrund des § 59 Abs. 1 Z 8, ist eine neuerliche Zulassung zu einem Studium nur möglich, wenn eine Gefährdung
  nicht mehr festgestellt werden kann. Erlischt bei einem Studium die Zulassung aufgrund des § 59 Abs. 1 Z 2a, ist
  eine neuerliche Zulassung zu diesem Studium an derselben Pädagogischen Hochschule oder bei gemeinsam
  eingerichteten Studien an denselben beteiligten Bildungseinrichtungen erst nach Ablauf von zwei Studienjahren
  zulässig.“
* **§ 52 Abs 7 Satz 1 HG:** „Die gleichzeitige Zulassung für dasselbe Studium an mehr als einer Pädagogischen
  Hochschule oder Universität in Österreich ist unzulässig.“
* **§ 52 Abs 7 Satz 3 HG:** „Beim Lehramtsstudium Sekundarstufe (Allgemeinbildung) liegt dasselbe Studium vor,
  wenn ein Unterrichtsfach oder eine Spezialisierung ident ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt (`ris.py judikatur`, 13. 12. 2026): „HG 2005 §52“ beim Verwaltungsgerichtshof: 0 Treffer (weitere
Abfragen siehe `HG/Fristen.lean`). Das Modell setzt nur den Wortlaut um.

## Befunde

* **Wer die Reife nachweislich nicht hat, ist nicht zuzulassen, ob die Eignung geklärt ist oder nicht
  (`fehlende_reife_nein`):** Eine feststehend fehlende Universitätsreife macht die Antwort „nein“, auch wenn
  die Eignung bei einem Lehramtsstudium noch offen ist (feststehend schlägt offen).
* **Die Eignung zählt nur bei Lehramt und den genannten pädagogischen Berufsstudien
  (`eignung_nur_bei_lehramt`):** Für andere Studien ist die Antwort von der Eignungswertung unabhängig.
* **Zulassung nach Erlöschen (`neuzulassung`):** Vier Gründe des Erlöschens (Z 2a, 3, 7 und 8) haben im Gesetz vier verschiedene
  Folgen für eine neuerliche Zulassung; ein Erlöschen aus anderen Gründen (Abmeldung, Abschluss, …) sperrt in
  Abs 6 nichts (`keineSperre`, nicht „zulässig“: andere Voraussetzungen bleiben).
* **Dasselbe Studium im Lehramt Sekundarstufe (Allgemeinbildung) (`dasselbeStudium_symm`):** Es genügt ein
  gemeinsames Unterrichtsfach oder eine gemeinsame Spezialisierung; die Relation ist symmetrisch.

## Lesarten

* **Wer entscheidet über Reife, Eignung und Deutschkenntnisse:** Sie sind Tatsachen des Verfahrens bzw. Wertungen
  des Hochschulorgans. Die Allgemeine Universitätsreife und die besondere Universitätsreife sind hier Eingaben
  (`liegt vor`), nicht gerechnet. Die Deutschkenntnisse (Abs 1 Z 3: „für den erfolgreichen Studienfortgang
  notwendig“; Abs 2 Z 3: „für die Ausübung des jeweiligen Berufes erforderlich“) und die Eignung (Abs 2 Z 4) sind
  unbestimmte Rechtsbegriffe und daher `Wertung`; welcher der beiden Maßstäbe der Deutschkenntnisse gilt, ergibt
  sich aus dem Studium (`lehramtOderPaedagogisch`).
* **Auswahl nach Abs 6 Satz 2:** Das Gesetz sagt nicht, wie Unterrichtsfächer zu bilden sind, die dieselbe Prüfung
  verpflichtend vorsehen; das Modell nimmt die Antwort als Eingabe (`dieselbePruefungVerpflichtend`).

## Nicht modelliert

* Die zusätzlichen Voraussetzungen der Masterstudien (§ 52a).

* Die allgemeine und die besondere Universitätsreife selbst (Zulassungsverfahren, Aufnahme- und Eignungsverfahren,
  § 52 Abs 3 Verordnungen), der Nachweis der Deutschkenntnisse (Abs 9) und die Ergänzungsprüfung.
* Die Abgangsbescheinigung (Abs 4), die befristete Zulassung (Abs 5) und die Nichtigerklärung weiterer
  Zulassungen nach Abs 7 Satz 2 (das Rektorat erklärt sie von Amts wegen für nichtig).
* Der Ablauf von „zwei Studienjahren“ (Abs 6 letzter Satz) als Datum: Der Begriff „Studienjahr“ ist hier nicht
  gerechnet, das Modell nennt nur die Sperre (`gesperrtZweiStudienjahre`).
* Bei Z 3 (letzte Wiederholung) gilt die Sperre nach dem Wortlaut „an der Pädagogischen Hochschule“ bzw. den beteiligten
  Bildungseinrichtungen. Zur neuerlichen Zulassung an einer anderen Pädagogischen Hochschule sagt Satz 1 nichts; das
  Modell gibt dort `offen`.
* Gemeinsam eingerichtete Studien (Abs 6): hier wird „Pädagogische Hochschule“ so gelesen, dass sie die beteiligten
  Bildungseinrichtungen einschließt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 52 HG | `fehlende_reife_nein`, `eignung_nur_bei_lehramt`, `ausschluss_offen_gdw`, `dasselbeStudium_symm`

namespace AustrianLawLean.HG.Zulassung

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung (und ofBool)

/-! ## Voraussetzungen der Zulassung (Abs 1 und 2) -/

/-- Die Angaben zur Person, soweit § 52 Abs 1 und 2 HG sie verlangt. Alle Felder sind Pflichtfelder. -/
structure Bewerbung where
  /-- Abs 1 Z 1 und Abs 2 Z 1: Die allgemeine Universitätsreife liegt vor. -/
  allgemeineReifeLiegtVor : Bool
  /-- Abs 1 Z 2 und Abs 2 Z 2: Die besondere Universitätsreife für das gewählte Studium liegt vor. -/
  besondereReifeLiegtVor : Bool
  /-- Abs 1 Z 3 bzw. Abs 2 Z 3: Die Deutschkenntnisse reichen für den Maßstab, der für das Studium gilt
      (Wertung). -/
  deutschkenntnisse : Wertung
  /-- Abs 2: Es ist ein Lehramtsstudium oder ein Studium für Berufstätigkeiten an elementarpädagogischen oder
      sozialpädagogischen Bildungseinrichtungen. -/
  lehramtOderPaedagogisch : Bool
  /-- Abs 2 Z 4: Eignung für das Studium und die jeweilige berufliche Tätigkeit (Wertung); nur beim Studium
      nach Abs 2 verlangt. -/
  eignung : Wertung
  deriving DecidableEq, Repr

/-- § 52 Abs 1 und 2 HG für Bachelorstudien: Setzt die Zulassung voraus, was diese Absätze verlangen? `ja` = alle
    Voraussetzungen der Abs 1 und 2 erfüllt (für Masterstudien verlangt § 52a mehr, nicht modelliert), `nein` = mindestens eine fehlt feststehend, `offen` = keine fehlt feststehend, aber eine Wertung
    ist offen. Die Eignung zählt nur bei Studien nach Abs 2. -/
def voraussetzungen (b : Bewerbung) : Wertung :=
  und (und (ofBool b.allgemeineReifeLiegtVor) (ofBool b.besondereReifeLiegtVor))
    (und b.deutschkenntnisse (if b.lehramtOderPaedagogisch then b.eignung else .ja))

/-- **Satz (feststehend schlägt offen):** Fehlt die allgemeine Universitätsreife, ist die Antwort „nein“, wie
    immer die Wertungen ausgehen. -/
theorem fehlende_reife_nein (b : Bewerbung) (h : b.allgemeineReifeLiegtVor = false) :
    voraussetzungen b = .nein := by
  obtain ⟨a, c, d, l, e⟩ := b
  simp only at h
  subst h
  cases c <;> cases d <;> cases l <;> cases e <;> rfl

/-- **Satz:** Dasselbe gilt für die besondere Universitätsreife. -/
theorem fehlende_besondere_reife_nein (b : Bewerbung) (h : b.besondereReifeLiegtVor = false) :
    voraussetzungen b = .nein := by
  obtain ⟨a, c, d, l, e⟩ := b
  simp only at h
  subst h
  cases a <;> cases d <;> cases l <;> cases e <;> rfl

/-- **Satz:** Außerhalb der Studien nach Abs 2 ist die Eignungswertung ohne Einfluss auf die Antwort. -/
theorem eignung_nur_bei_lehramt (b : Bewerbung) (e : Wertung) (h : b.lehramtOderPaedagogisch = false) :
    voraussetzungen { b with eignung := e } = voraussetzungen b := by
  simp [voraussetzungen, h]

/-- **Satz:** Bei einem Studium nach Abs 2 entscheidet eine feststehend verneinte Eignung allein (`nein`), auch
    wenn Reife und Deutschkenntnisse offen oder gegeben sind (feststehend schlägt offen). -/
theorem eignung_verneint_nein (b : Bewerbung) (h : b.lehramtOderPaedagogisch = true)
    (h4 : b.eignung = .nein) : voraussetzungen b = .nein := by
  obtain ⟨a, c, d, l, e⟩ := b
  simp only at h h4
  subst h h4
  cases a <;> cases c <;> cases d <;> rfl

/-- **Satz:** Sind Reife und Deutsch gegeben, liegt die Zulassung bei einem Studium nach Abs 2 allein an der
    Eignungswertung. -/
theorem eignung_entscheidet (b : Bewerbung) (h : b.lehramtOderPaedagogisch = true)
    (h1 : b.allgemeineReifeLiegtVor = true) (h2 : b.besondereReifeLiegtVor = true)
    (h3 : b.deutschkenntnisse = .ja) : voraussetzungen b = b.eignung := by
  cases he : b.eignung <;> simp_all [voraussetzungen, ofBool, und]

/-- Beispiele für jeden Ausgang: ein Lehramtsstudium mit allen Voraussetzungen (`ja`); mit offener Eignung
    (`offen`); ohne besondere Universitätsreife trotz offener Eignung (`nein`); ein anderes Studium ohne
    Eignungsangabe (`ja`). -/
theorem beispiel_voraussetzungen :
    voraussetzungen ⟨true, true, .ja, true, .ja⟩ = .ja ∧
    voraussetzungen ⟨true, true, .ja, true, .offen⟩ = .offen ∧
    voraussetzungen ⟨true, false, .ja, true, .offen⟩ = .nein ∧
    voraussetzungen ⟨true, true, .ja, false, .offen⟩ = .ja := by
  decide

/-! ## Neuerliche Zulassung nach dem Erlöschen (Abs 6) -/

/-- Die Gründe, aus denen die Zulassung erlöschen kann (§ 59 Abs 1 HG; Z 4 ist aufgehoben). -/
inductive Grund where
  /-- Z 1: Abmeldung vom Studium. -/
  | abmeldung
  /-- Z 2: Meldung der Fortsetzung unterlassen. -/
  | meldungUnterlassen
  /-- Z 2a: Mindeststudienleistung nicht erbracht (§ 63a). -/
  | mindeststudienleistung
  /-- Z 3: bei der letzten zulässigen Wiederholung einer vorgeschriebenen Prüfung negativ beurteilt. -/
  | letzteWiederholung
  /-- Z 5: befristete Zulassung im Befristungsausmaß absolviert. -/
  | befristungAbsolviert
  /-- Z 6: Studium durch positive Beurteilung der letzten Prüfung abgeschlossen. -/
  | abschluss
  /-- Z 7: Praktikum im Lehramtsstudium bei der letzten zulässigen Wiederholung negativ beurteilt. -/
  | praktikumNegativ
  /-- Z 8: durch Bescheid vom Studium ausgeschlossen (Gefährdung anderer). -/
  | ausschluss
  /-- Z 9: Ausscheiden aus dem Dienstverhältnis (Sekundarstufe Berufsbildung). -/
  | ausscheidenDienstverhaeltnis
  deriving DecidableEq, Repr

/-- Die Sperre für eine neuerliche Zulassung nach Abs 6. -/
inductive Sperre where
  /-- Abs 6 sperrt nicht (andere Voraussetzungen, etwa Abs 1 und 2, bleiben). Das ist nicht „zulässig“. -/
  | keineSperre
  /-- Die neuerliche Zulassung ist nicht zulässig. -/
  | gesperrt
  /-- Die neuerliche Zulassung ist erst nach Ablauf von zwei Studienjahren zulässig (Z 2a). -/
  | gesperrtZweiStudienjahre
  /-- Offen: die Gefährdung (Z 8) ist offen, oder der Text schweigt (Z 3 an einer anderen Hochschule). -/
  | offen
  deriving DecidableEq, Repr

/-- Die Umstände der neuerlichen Zulassung. Alle Felder sind Pflichtfelder. -/
structure Neuzulassung where
  /-- Es handelt sich um ein Lehramtsstudium (Satz 3 des Abs 6 sperrt jedes Lehramtsstudium). -/
  lehramtsstudium : Bool
  /-- Satz 1 und 2: Die Absolvierung derselben Prüfung ist im neuen Studium (bzw. Unterrichtsfach, bzw.
      Spezialisierung) verpflichtend vorgesehen. -/
  dieselbePruefungVerpflichtend : Bool
  /-- Satz 4: Eine Gefährdung kann noch festgestellt werden (Wertung; `ja` = kann festgestellt werden). -/
  gefaehrdungFeststellbar : Wertung
  /-- Satz 5: Es ist dasselbe Studium an derselben Pädagogischen Hochschule (bzw. denselben beteiligten
      Bildungseinrichtungen). -/
  dasselbeStudiumDieselbeHochschule : Bool
  /-- Satz 1: Die neuerliche Zulassung wird an derselben Pädagogischen Hochschule (bzw. an den beteiligten
      Bildungseinrichtungen) begehrt. Nur für Z 3 gelesen; `dasselbeStudiumDieselbeHochschule` (Z 2a) schließt
      `dieselbeHochschule = true` ein, die Gegenkombination ist keine mögliche Eingabe (sie wird nicht geprüft, weil jede
      der beiden Folgen nur ihr eigenes Feld liest). -/
  dieselbeHochschule : Bool
  deriving DecidableEq, Repr

/-- § 52 Abs 6 HG: Folge des Erlöschens aus `g` für die neuerliche Zulassung. Nur Z 2a, 3, 7 und 8 haben nach
    dem Gesetz eine Folge; für die anderen Gründe sagt Abs 6 nichts (`keineSperre`). -/
def neuzulassung (g : Grund) (n : Neuzulassung) : Sperre :=
  match g with
  | .letzteWiederholung =>
      if n.dieselbePruefungVerpflichtend then (if n.dieselbeHochschule then .gesperrt else .offen) else .keineSperre
  | .praktikumNegativ => if n.lehramtsstudium then .gesperrt else .keineSperre
  | .ausschluss =>
      match n.gefaehrdungFeststellbar with
      | .ja => .gesperrt
      | .nein => .keineSperre
      | .offen => .offen
  | .mindeststudienleistung =>
      if n.dasselbeStudiumDieselbeHochschule then .gesperrtZweiStudienjahre else .keineSperre
  | _ => .keineSperre

/-- **Satz (ausgewiesen; Allaussage):** Abmeldung, Unterlassen der Meldung, Abschluss, Ablauf der Befristung und Ausscheiden
    aus dem Dienstverhältnis sperren eine neuerliche Zulassung nach Abs 6 nie, wie immer die Umstände sind. -/
theorem andere_gruende_keine_sperre (g : Grund) (n : Neuzulassung)
    (h : g = .abmeldung ∨ g = .meldungUnterlassen ∨ g = .befristungAbsolviert ∨ g = .abschluss ∨
      g = .ausscheidenDienstverhaeltnis) : neuzulassung g n = .keineSperre := by
  rcases h with h | h | h | h | h <;> subst h <;> rfl

/-- **Satz (ausgewiesen):** Nach der Beendigung wegen eines Praktikums im Lehramt ist jedes Lehramtsstudium gesperrt, auch
    wenn die Prüfung nicht verpflichtend ist und die Gefährdung nicht feststeht. -/
theorem praktikum_sperrt_lehramt (n : Neuzulassung) (h : n.lehramtsstudium = true) :
    neuzulassung .praktikumNegativ n = .gesperrt := by
  simp [neuzulassung, h]

/-- **Satz:** Beim Ausschluss nach Z 8 ist das Ergebnis genau dann `offen`, wenn die Wertung offen ist
    (kein stilles „zulässig“). -/
theorem ausschluss_offen_gdw (n : Neuzulassung) :
    neuzulassung .ausschluss n = .offen ↔ n.gefaehrdungFeststellbar = .offen := by
  unfold neuzulassung
  cases n.gefaehrdungFeststellbar <;> simp

/-- Beispiele: jeder Ausgang von `Sperre` kommt vor. -/
theorem beispiel_neuzulassung :
    neuzulassung .letzteWiederholung ⟨false, true, .nein, false, true⟩ = .gesperrt ∧
    neuzulassung .letzteWiederholung ⟨false, true, .nein, false, false⟩ = .offen ∧
    neuzulassung .letzteWiederholung ⟨false, false, .nein, false, true⟩ = .keineSperre ∧
    neuzulassung .mindeststudienleistung ⟨false, false, .nein, true, true⟩ = .gesperrtZweiStudienjahre ∧
    neuzulassung .mindeststudienleistung ⟨false, false, .nein, false, false⟩ = .keineSperre ∧
    neuzulassung .ausschluss ⟨false, false, .offen, false, true⟩ = .offen ∧
    neuzulassung .ausschluss ⟨false, false, .ja, false, true⟩ = .gesperrt ∧
    neuzulassung .praktikumNegativ ⟨true, false, .nein, false, true⟩ = .gesperrt := by
  decide

/-! ## Gleichzeitige Zulassung für dasselbe Studium (Abs 7) -/

/-- Ein Unterrichtsfach oder eine Spezialisierung im Lehramtsstudium Sekundarstufe (Allgemeinbildung),
    gekennzeichnet durch seinen Namen. -/
abbrev Fach := String

/-- § 52 Abs 7 Satz 3 HG: Beim Lehramtsstudium Sekundarstufe (Allgemeinbildung) liegt dasselbe Studium vor,
    wenn ein Unterrichtsfach oder eine Spezialisierung ident ist. Für andere Studien gilt diese Regel nicht;
    dort bestimmt das Curriculum, was dasselbe Studium ist (nicht modelliert). -/
def dasselbeStudium (a b : List Fach) : Bool :=
  a.any fun f => b.contains f

/-- § 52 Abs 7 Satz 1 HG: Die gleichzeitige Zulassung für dasselbe Studium an mehr als einer Pädagogischen
    Hochschule oder Universität in Österreich ist unzulässig; `n` ist die Zahl der gleichzeitigen Zulassungen
    für dasselbe Studium. -/
def gleichzeitigUnzulaessig (n : Nat) : Bool := decide (2 ≤ n)

/-- Hilfssatz: „Dasselbe Studium“ heißt, dass die Listen ein gemeinsames Fach haben. -/
theorem dasselbeStudium_iff (a b : List Fach) :
    dasselbeStudium a b = true ↔ ∃ x, x ∈ a ∧ x ∈ b := by
  simp [dasselbeStudium, List.any_eq_true]

/-- **Satz:** „Dasselbe Studium“ im Lehramt Sekundarstufe (Allgemeinbildung) ist symmetrisch. -/
theorem dasselbeStudium_symm (a b : List Fach) : dasselbeStudium a b = dasselbeStudium b a := by
  apply Bool.eq_iff_iff.mpr
  rw [dasselbeStudium_iff, dasselbeStudium_iff]
  constructor <;> rintro ⟨x, h1, h2⟩ <;> exact ⟨x, h2, h1⟩

/-- **Satz:** Ein gemeinsames Unterrichtsfach genügt (auch wenn die übrigen Fächer verschieden sind). -/
theorem gemeinsames_fach (a b : List Fach) (f : Fach) (ha : f ∈ a) (hb : f ∈ b) :
    dasselbeStudium a b = true :=
  (dasselbeStudium_iff a b).mpr ⟨f, ha, hb⟩

/-- Beispiele: Mathematik/Geschichte und Geschichte/Physik sind dasselbe Studium (Geschichte ist ident);
    Mathematik/Physik und Deutsch/Englisch nicht. Zwei gleichzeitige Zulassungen sind unzulässig, eine nicht. -/
theorem beispiel_dasselbeStudium :
    dasselbeStudium ["Mathematik", "Geschichte"] ["Geschichte", "Physik"] = true ∧
    dasselbeStudium ["Mathematik", "Physik"] ["Deutsch", "Englisch"] = false ∧
    gleichzeitigUnzulaessig 2 = true ∧ gleichzeitigUnzulaessig 1 = false := by
  decide

end AustrianLawLean.HG.Zulassung

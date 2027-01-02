import AustrianLawLean.Grundlagen.Datum

/-!
# Ärztemuster (§ 58 AMG)

Fassung: RIS, Arzneimittelgesetz (AMG, Gesetzesnummer `10010441`), geltende Fassung am 1. Jänner 2027, CC BY 4.0. § 58 (`NOR40256828`).

* **Abs 1:** „Zulassungsinhaber dürfen Muster von zugelassenen oder registrierten Arzneispezialitäten an Ärzte, Zahnärzte und Dentisten nur über deren schriftliche Anforderung, ausschließlich
  unentgeltlich und nach Aufbringung des deutlich lesbaren und nicht entfernbaren Hinweises „Unverkäufliches Ärztemuster“ in einer nicht größeren als der kleinsten im Handel befindlichen Packung
  nach Maßgabe des Abs. 2 abgeben. Diese Muster dürfen auch von den Empfängern nur unentgeltlich weitergegeben werden. Die Abgabe von Ärztemustern von Arzneispezialitäten, die psychotrope Substanzen
  oder Suchtstoffe enthalten, ist verboten.“
* **Abs 2:** im ersten Jahr nach der erstmaligen Abgabe der Spezialität in einer Zahl, „die zur Beurteilung des Behandlungserfolges bei höchstens zehn Patienten ausreicht, insgesamt jedoch
  höchstens im Ausmaß von 30 Ärztemustern … je Empfänger“; danach „pro Anforderung höchstens im Ausmaß von 2 Ärztemustern, an einen Empfänger jedoch höchstens im Ausmaß von fünf … im Jahr“.
* **Abs 3:** Nachweise über Empfänger, Art, Umfang und Zeitpunkt, auf Verlangen dem Bundesamt vorzulegen.

## Zeitliche Geltung

§ 58 Abs 1 in der heutigen Fassung seit 1. Jänner 2024 (§ 95 Abs 22); ältere Abgaben beantwortet das Modul nicht.

## Rechtsprechung

Abgefragt am 2. Jänner 2027 mit `ris.py judikatur` (Justiz und VwGH, nur Rechtssätze, Volltexte nicht gelesen) zu § 58:

* RS0118594 (OGH, ECLI:AT:OGH0002:2004:RS0118594): »Die mengenmäßige Beschränkung der Abgabe von unverkäuflichen Ärztemustern soll verhindern, dass der für den Zweck der Einführung und Erprobung neu auf dem Markt befindlicher Arzneimittel angemessene Umfang der Abgabe überschritten wird.«
* RS0118595 (OGH, ECLI:AT:OGH0002:2004:RS0118595): Werbung aus Anlass der zulässigen Abgabe von Gratismustern ist nicht schon deshalb verboten (zum damaligen Recht).

## Spannungen

Keine gefunden.

## Annahmen

* **Jahresfrist:** Der Zeitraum von einem Jahr endet mit dem Jahrestag (§ 902 Abs 2 ABGB); der Jahrestag gehört dazu. Bloßer Zeitablauf, ein freier Tag verschiebt nichts.
* **„im Jahr“ (Z 2):** Kalenderjahr oder Zwölfmonatszeitraum sagt der Text nicht; der Aufrufer gibt die bisher „im Jahr“ erhaltene Zahl an.
* **Höchstzahl 30:** gilt je Arzneispezialität und Empfänger für den ganzen Zeitraum der Z 1.

## Nicht modelliert

* @nicht-modelliert p58/abs3/satz2: Verordnungsermächtigung über Art und Form der Nachweise.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 58 AMG: Abgabe von Ärztemustern mit Höchstzahlen | `amg_aerztemuster_hoechstzahlen`, `amg_aerztemuster_bedingungen`

namespace AustrianLawLean.AMG.Aerztemuster

open AustrianLawLean.Grundlagen (Datum)

/-- Wer das Muster bekommen soll. -/
inductive Empfaenger where
  | arzt
  | zahnarzt
  | dentist
  /-- Andere (etwa Tierarzt, Apotheker, Patient). -/
  | andere
  deriving DecidableEq, Repr

/-- Die Abgabe eines Musters. -/
structure Muster where
  /-- Wer abgibt, ist Zulassungsinhaber (Registrierungsinhaber eingeschlossen, soweit er die Spezialität registriert hat). -/
  zulassungsinhaber : Bool
  /-- Zugelassene oder registrierte Arzneispezialität. -/
  zugelassenOderRegistriert : Bool
  empfaenger : Empfaenger
  /-- Schriftliche Anforderung des Empfängers. -/
  schriftlicheAnforderung : Bool
  unentgeltlich : Bool
  /-- Hinweis „Unverkäufliches Ärztemuster“, deutlich lesbar und nicht entfernbar. -/
  hinweis : Bool
  /-- Packung nicht größer als die kleinste im Handel. -/
  kleinstePackung : Bool
  /-- Enthält psychotrope Substanzen oder Suchtstoffe. -/
  psychotropOderSucht : Bool

/-- Ein Grund, aus dem die Abgabe verboten ist. -/
inductive Grund where
  | keinZulassungsinhaber
  | nichtZugelassenOderRegistriert
  | falscherEmpfaenger
  | ohneSchriftlicheAnforderung
  | entgeltlich
  | ohneHinweis
  | packungZuGross
  | psychotropOderSucht
  deriving DecidableEq, Repr

/-- § 58 Abs 1: Welche Bedingungen fehlen?
    * @key p58/abs1/satz1
    * @key p58/abs1/satz3 -/
def verbote (m : Muster) : List Grund :=
  (if !m.zulassungsinhaber then [.keinZulassungsinhaber] else []) ++ (if !m.zugelassenOderRegistriert then [.nichtZugelassenOderRegistriert] else []) ++
  (if m.empfaenger = .andere then [.falscherEmpfaenger] else []) ++ (if !m.schriftlicheAnforderung then [.ohneSchriftlicheAnforderung] else []) ++
  (if !m.unentgeltlich then [.entgeltlich] else []) ++ (if !m.hinweis then [.ohneHinweis] else []) ++ (if !m.kleinstePackung then [.packungZuGross] else []) ++
  (if m.psychotropOderSucht then [.psychotropOderSucht] else [])

/-- § 58 Abs 1 Satz 2: Darf der Empfänger das Muster weitergeben? Nur ohne jedes Entgelt (`entgeltCent`).
    * @key p58/abs1/satz2 -/
def weitergabeZulaessig (entgeltCent : Nat) : Bool := entgeltCent == 0

/-- Der Jahrestag nach der erstmaligen Abgabe. -/
def erstesJahrBis (erstmalig : Datum) : Datum := ⟨erstmalig.jahr + 1, erstmalig.monat, erstmalig.tag⟩

/-- Liegt der Tag der Abgabe im ersten Jahr? -/
def imErstenJahr (erstmalig abgabe : Datum) : Bool := !Datum.lt abgabe erstmalig && !Datum.lt (erstesJahrBis erstmalig) abgabe

/-- Ergebnis zur Menge. -/
inductive Menge where
  | zulaessig
  | zuViele
  /-- Abgabe vor der erstmaligen Abgabe der Spezialität. -/
  | offen
  deriving DecidableEq, Repr

/-- § 58 Abs 2 Z 1 und 2: Ist die Zahl zulässig? `anzahl`: jetzt angefordert; `bisher`: im ersten Jahr schon erhalten (Z 1) oder im Jahr schon erhalten (Z 2); `reichtFuerMehrAlsZehn`: Die Zahl
    reicht zur Beurteilung bei mehr als zehn Patienten (nur Z 1).
    * @key p58/abs2/satz1
    * @key p58/abs2/z1
    * @key p58/abs2/z2 -/
def menge (erstmalig abgabe : Datum) (anzahl bisher : Nat) (reichtFuerMehrAlsZehn : Bool) : Menge :=
  if Datum.lt abgabe erstmalig then .offen
  else if imErstenJahr erstmalig abgabe then (if !reichtFuerMehrAlsZehn && bisher + anzahl ≤ 30 then .zulaessig else .zuViele)
  else (if anzahl ≤ 2 && bisher + anzahl ≤ 5 then .zulaessig else .zuViele)

/-- § 58 Abs 3 Satz 1: Muss der Zulassungsinhaber den Nachweis führen und vorlegen? Bei jeder Abgabe, mit Empfänger, Art, Umfang und Zeitpunkt.
    * @key p58/abs3/satz1 -/
def nachweisVollstaendig (empfaenger art umfang zeitpunkt : Bool) : Bool := empfaenger && art && umfang && zeitpunkt

/-- Muster, das alle Bedingungen erfüllt. -/
def muster : Muster :=
  { zulassungsinhaber := true, zugelassenOderRegistriert := true, empfaenger := .arzt, schriftlicheAnforderung := true, unentgeltlich := true, hinweis := true, kleinstePackung := true,
    psychotropOderSucht := false }

/-- Im ersten Jahr höchstens 30 Muster je Empfänger und nur für bis zu zehn Patienten; danach je Anforderung höchstens zwei, höchstens fünf im Jahr. -/
theorem amg_aerztemuster_hoechstzahlen :
    menge ⟨2027, 1, 10⟩ ⟨2027, 1, 9⟩ 1 0 false = .offen ∧ menge ⟨2027, 1, 10⟩ ⟨2027, 1, 10⟩ 30 0 false = .zulaessig ∧
    menge ⟨2027, 1, 10⟩ ⟨2027, 6, 1⟩ 31 0 false = .zuViele ∧ menge ⟨2027, 1, 10⟩ ⟨2027, 6, 1⟩ 1 30 false = .zuViele ∧
    menge ⟨2027, 1, 10⟩ ⟨2027, 6, 1⟩ 10 20 false = .zulaessig ∧ menge ⟨2027, 1, 10⟩ ⟨2027, 6, 1⟩ 10 20 true = .zuViele ∧
    menge ⟨2027, 1, 10⟩ ⟨2028, 1, 10⟩ 3 0 false = .zulaessig ∧ menge ⟨2027, 1, 10⟩ ⟨2028, 1, 11⟩ 3 0 false = .zuViele ∧
    menge ⟨2027, 1, 10⟩ ⟨2028, 1, 11⟩ 2 3 false = .zulaessig ∧ menge ⟨2027, 1, 10⟩ ⟨2028, 1, 11⟩ 2 4 false = .zuViele ∧
    menge ⟨2027, 1, 10⟩ ⟨2028, 1, 11⟩ 2 0 true = .zulaessig := by
  decide

/-- Ärzte, Zahnärzte und Dentisten bekommen Muster nur mit schriftlicher Anforderung, gratis, mit Hinweis, in kleinster Packung und ohne psychotrope Stoffe; Weitergabe nur gratis. -/
theorem amg_aerztemuster_bedingungen :
    verbote muster = [] ∧ verbote { muster with empfaenger := .zahnarzt } = [] ∧ verbote { muster with empfaenger := .dentist } = [] ∧
    verbote { muster with empfaenger := .andere } = [.falscherEmpfaenger] ∧
    verbote ⟨false, false, .arzt, false, false, false, false, true⟩ =
      [.keinZulassungsinhaber, .nichtZugelassenOderRegistriert, .ohneSchriftlicheAnforderung, .entgeltlich, .ohneHinweis, .packungZuGross, .psychotropOderSucht] ∧
    weitergabeZulaessig 0 = true ∧ weitergabeZulaessig 1 = false ∧ nachweisVollstaendig true true true true = true ∧
    nachweisVollstaendig false true true true = false ∧ nachweisVollstaendig true false true true = false ∧ nachweisVollstaendig true true false true = false ∧
    nachweisVollstaendig true true true false = false := by
  decide

end AustrianLawLean.AMG.Aerztemuster

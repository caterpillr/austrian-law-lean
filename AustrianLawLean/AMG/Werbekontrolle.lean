import AustrianLawLean.Grundlagen.Wertung

/-!
# Informationsbeauftragter und Kontrolle der Werbung (§§ 56, 56a AMG)

Fassung: RIS, Arzneimittelgesetz (AMG, Gesetzesnummer `10010441`), geltende Fassung am 1. Jänner 2027, CC BY 4.0. § 56 (`NOR40071260`), § 56a (`NOR40071261`).

* **Pflichten (§ 56 Abs 1):** Zulassungs- oder Registrierungsinhaber sorgen dafür, dass jede Werbung dem Abschnitt entspricht, Pharmareferenten qualifiziert sind und ihre Pflichten einhalten,
  Werbematerial verfügbar ist mit Verzeichnis der Empfängergruppen und der Verbreitungsart, und Anordnungen der Behörden unverzüglich und vollständig befolgt werden.
* **Informationsbeauftragter (Abs 2):** sachkundig und erfahren, mit Befugnissen ausgestattet; Bestellung und Änderung sind dem Bundesamt „unverzüglich zur Kenntnis zu bringen“.
* **Kontrolle (§ 56a Abs 1):** Unterlagen auf Aufforderung, Betreten der Räume, Einsicht und Kopien „wie dies zur Kontrolle … erforderlich ist“; Kontrollen „außer bei Gefahr im Verzug,
  während der Betriebszeiten“.
* **Maßnahmen (Abs 2):** Bei festgestellten Verstößen „hat es alle Maßnahmen zu verfügen“, die zur Herstellung eines gesetzeskonformen Zustands erforderlich sind.

## Rechtsprechung

Abgefragt am 2. Jänner 2027 mit `ris.py judikatur` (Justiz und VwGH, nur Rechtssätze, Volltexte nicht gelesen) für „AMG §N“ zu §§ 56 und 56a: kein einschlägiger Treffer.

## Spannungen

Keine gefunden.

## Annahmen

Keine.

## Nicht modelliert

* @nicht-modelliert p56a/abs2: Die Pflicht des Bundesamts zu Maßnahmen folgt allein aus der Feststellung oder Kenntnis eines Verstoßes; keine weitere Bedingung zu rechnen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 56, 56a AMG: Informationsbeauftragter, Werbeverzeichnis, Kontrolle des Bundesamts | `amg_infobeauftragter_und_kontrolle`

namespace AustrianLawLean.AMG.Werbekontrolle

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Wer für welche Arzneispezialität verantwortlich ist. -/
inductive Inhaber where
  /-- Zulassungsinhaber oder Inhaber einer Registrierung. -/
  | zulassungOderRegistrierung
  /-- Anderer (etwa ein Händler ohne Zulassung oder Registrierung). -/
  | anderer
  deriving DecidableEq, Repr

/-- Eine Pflicht des § 56. -/
inductive Pflicht where
  /-- Abs 1 Z 1: Werbung entspricht dem Abschnitt. -/
  | werbungRechtmaessig
  /-- Abs 1 Z 2: Pharmareferenten qualifiziert und pflichtgemäß. -/
  | pharmareferenten
  /-- Abs 1 Z 3: Werbematerial verfügbar, Verzeichnis der Empfängergruppen und Verbreitungsart. -/
  | materialVerzeichnis
  /-- Abs 1 Z 4: Anordnungen unverzüglich und vollständig befolgen. -/
  | anordnungenBefolgen
  /-- Abs 2 Satz 1: Informationsbeauftragten mit Sachkunde, Erfahrung und Befugnissen bestellen. -/
  | informationsbeauftragten
  /-- Abs 2 Satz 2: Bestellung und jede Änderung dem Bundesamt unverzüglich bekanntgeben. -/
  | bestellungMelden
  deriving DecidableEq, Repr

/-- Die Pflichten nach § 56 für diesen Inhaber. Wer weder zugelassen noch registriert hat, trifft die Norm nicht (andere Vorschriften bleiben).
    * @key p56/abs1/satz1
    * @key p56/abs1/z1
    * @key p56/abs1/z2
    * @key p56/abs1/z3
    * @key p56/abs1/z4
    * @key p56/abs2/satz1
    * @key p56/abs2/satz2 -/
def pflichten : Inhaber → List Pflicht
  | .zulassungOderRegistrierung => [.werbungRechtmaessig, .pharmareferenten, .materialVerzeichnis, .anordnungenBefolgen, .informationsbeauftragten, .bestellungMelden]
  | .anderer => []

/-- Was das Bundesamt bei der Kontrolle will. -/
inductive Kontrollhandlung where
  /-- Übermittlung von Unterlagen auf Aufforderung (auch zu Veranstaltungen). -/
  | unterlagenAnfordern
  /-- Räume betreten, Unterlagen einsehen und kopieren. -/
  | betretenEinsehenKopieren
  deriving DecidableEq, Repr

/-- § 56a Abs 1: Darf das Bundesamt das? `erforderlich`: nach Ansicht des Bundesamts zur Kontrolle nötig; `betriebszeit` und `gefahrImVerzug` betreffen nur die Kontrolle vor Ort (Satz 5).
    * @key p56a/abs1/satz1
    * @key p56a/abs1/satz2
    * @key p56a/abs1/satz3
    * @key p56a/abs1/satz4
    * @key p56a/abs1/satz5 -/
def kontrolleZulaessig (h : Kontrollhandlung) (erforderlich : Wertung) (betriebszeit gefahrImVerzug : Bool) : Wertung :=
  match h with
  | .unterlagenAnfordern => erforderlich
  | .betretenEinsehenKopieren => if betriebszeit || gefahrImVerzug then erforderlich else .nein

/-- Pflichten treffen nur den Inhaber; vor Ort wird außerhalb der Betriebszeiten nur bei Gefahr im Verzug kontrolliert. -/
theorem amg_infobeauftragter_und_kontrolle :
    Pflicht.informationsbeauftragten ∈ pflichten .zulassungOderRegistrierung ∧ pflichten .anderer = [] ∧
    kontrolleZulaessig .betretenEinsehenKopieren .ja true false = .ja ∧ kontrolleZulaessig .betretenEinsehenKopieren .ja false false = .nein ∧
    kontrolleZulaessig .betretenEinsehenKopieren .ja false true = .ja ∧ kontrolleZulaessig .unterlagenAnfordern .ja false false = .ja ∧
    kontrolleZulaessig .unterlagenAnfordern .offen true true = .offen := by
  decide

/-- Den Inhaber treffen alle Pflichten. -/
theorem amg_inhaber_alle_pflichten (p : Pflicht) : p ∈ pflichten .zulassungOderRegistrierung := by
  cases p <;> decide

end AustrianLawLean.AMG.Werbekontrolle

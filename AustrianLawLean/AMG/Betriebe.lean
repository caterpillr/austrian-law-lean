import AustrianLawLean.Grundlagen.Wertung

/-!
# Was ein Betrieb im Sinn der Betriebsvorschriften ist und welche Abgabe eine Bewilligung verlangt (§ 62 AMG)

Fassung: RIS, Arzneimittelgesetz (AMG, Gesetzesnummer 10010441), geltende Fassung am 1. Jänner 2027, CC BY 4.0. § 62 (`NOR40259208`), § 62a (`NOR40256833`), § 62b (`NOR40061674`).

* **§ 62 Abs 1:** Betriebe sind solche, „die Arzneimittel oder Wirkstoffe herstellen, kontrollieren oder in Verkehr bringen“; sie werden durch Verordnung (Betriebsordnung) geregelt.
* **Abs 2:** Nicht als Betriebe gelten öffentliche und Anstaltsapotheken im üblichen Apothekenbetrieb, Anstaltsapotheken bei bestimmten Prüfpräparaten (Z 3, 4), ärztliche Hausapotheken,
  Gewebebanken (ausschließlich im Gewebesicherheitsgesetz), Betriebe nach § 59 Abs 3, 4 und 7, nuklearmedizinische Einrichtungen (Z 8) und Sanitätseinrichtungen des Bundesheeres (Z 9).
* **Abs 2a:** „Sofern öffentliche Apotheken Arzneimittel über den üblichen Apothekenbetrieb hinaus an andere öffentliche Apotheken, an Anstaltsapotheken oder an Krankenanstalten abgeben,
  bedürfen diese einer entsprechenden Bewilligung gemäß § 63 Abs. 1. Dies gilt auch für Anstaltsapotheken, die Arzneimittel an andere Anstaltsapotheken oder Krankenanstalten, außer an jene, die
  die jeweilige Anstaltsapotheke betreibt, abgeben.“
* **Abs 2b:** Neuverblisterung braucht eine Bewilligung, „sofern die neuverblisterten Arzneimittel an eine über den üblichen Apothekenbetrieb hinausgehende Anzahl von Personen abgegeben werden“.

## Rechtsprechung

Nicht abgefragt.

## Spannungen

Keine gefunden.

## Annahmen

* **Üblicher Apothekenbetrieb:** Ob er überschritten ist (Kriterien Abs 2c, Verordnung und Feststellungsbescheid), ist eine Wertung.
* **Abs 2a Satz 2:** „Dies gilt auch für Anstaltsapotheken“: Auch dort kommt es auf die Überschreitung an oder nicht; für den nicht überschrittenen Fall ist das Ergebnis `offen`.

## Nicht modelliert

* @nicht-modelliert p62/abs2c/satz1: Prüfungsmaßstab der Überschreitung; als Wertung Eingabe.
* @nicht-modelliert p62/abs2c/z1-4: Kriterien der Prüfung.
* @nicht-modelliert p62/abs2c/s1: Verordnung, Kundmachung und Feststellungsbescheid des Bundesamts zur Überschreitung.
* @nicht-modelliert p62/abs3: Inhalt der Betriebsordnung (Verordnungsermächtigung).
* @nicht-modelliert p62/abs3a: Verordnungsermächtigung.
* @nicht-modelliert p62/abs4: Verordnungsermächtigung für Vollgroßhändler.
* @nicht-modelliert p62a: Verordnungsermächtigung für die Apothekenbetriebsordnung.
* @nicht-modelliert p62b: Verordnungsermächtigung für Blutbetriebe.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 62 AMG: Betriebsbegriff, Ausnahmen und Bewilligungspflicht für Apotheken über den üblichen Betrieb hinaus | `amg_apotheken_sind_keine_betriebe`, `amg_apotheke_ueber_betrieb_braucht_bewilligung`

namespace AustrianLawLean.AMG.Betriebe

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung

/-- Die Einrichtung. -/
inductive Einrichtung where
  /-- Öffentliche Apotheke oder Anstaltsapotheke, die im üblichen Apothekenbetrieb nach der Apothekenbetriebsordnung 2005 tätig ist (`ueblich`). -/
  | apotheke (ueblich : Wertung)
  /-- Anstaltsapotheke, die Prüfpräparate umfüllt, abpackt oder kennzeichnet oder magistral/offizinal herstellt, zur Anwendung in derselben klinischen Prüfung in einer Krankenanstalt
      (`fuerDieselbePruefung`). -/
  | anstaltsapothekePruefpraeparate (umfuellenOderMagistral fuerDieselbePruefung : Bool)
  /-- Ärztliche Hausapotheke. -/
  | aerztlicheHausapotheke
  /-- Gewebebank; `nurGewebesicherheit`: Ihre Tätigkeit fällt ausschließlich in dessen Anwendungsbereich. -/
  | gewebebank (nurGewebesicherheit : Bool)
  /-- Betrieb nach § 59 Abs 3, 4 oder 7 (Drogist, Kontaktlinsen- oder Gasgewerbe). -/
  | abgabeberechtigterGewerbe
  /-- Nuklearmedizinische Einrichtung oder Labor (radioaktive Arzneimittel für unmittelbare Anwendung oder an Bewilligungsinhaber). -/
  | nuklearmedizin (nurUnmittelbarOderBewilligte : Bool)
  /-- Sanitätseinrichtung des Bundesheeres, die für Heeresangehörige herstellt. -/
  | heeressanitaet
  /-- Jede andere, die Arzneimittel oder Wirkstoffe herstellt, kontrolliert oder in Verkehr bringt. -/
  | sonstige
  deriving DecidableEq, Repr

/-- § 62 Abs 1 und 2: Ist die Einrichtung ein Betrieb, der eine Bewilligung braucht (`ja`) oder ausgenommen (`nein`)? Apotheken jenseits des üblichen Betriebs regeln Abs 2a und 2b (`nein` gilt
    nur im üblichen Betrieb).
    * @key p62/abs1
    * @key p62/abs2/satz1
    * @key p62/abs2/z1
    * @key p62/abs2/z2
    * @key p62/abs2/z3
    * @key p62/abs2/z4
    * @key p62/abs2/z5
    * @key p62/abs2/z6
    * @key p62/abs2/z7
    * @key p62/abs2/z8
    * @key p62/abs2/z9 -/
def betrieb : Einrichtung → Wertung
  | .apotheke ueblich => nicht ueblich
  | .anstaltsapothekePruefpraeparate art dieselbe => if art && dieselbe then .nein else .offen
  | .aerztlicheHausapotheke => .nein
  | .gewebebank nur => if nur then .nein else .offen
  | .abgabeberechtigterGewerbe => .nein
  | .nuklearmedizin nur => if nur then .nein else .offen
  | .heeressanitaet => .nein
  | .sonstige => .ja

/-- Die liefernde Apotheke. -/
inductive Liefernde where
  | oeffentliche
  | anstalt
  deriving DecidableEq, Repr

/-- Wohin geliefert wird. -/
inductive Ziel where
  /-- Andere öffentliche Apotheke. -/
  | andereOeffentliche
  /-- Andere Anstaltsapotheke. -/
  | andereAnstaltsapotheke
  /-- Krankenanstalt, die die liefernde Anstaltsapotheke nicht betreibt. -/
  | fremdeKrankenanstalt
  /-- Die eigene Krankenanstalt. -/
  | eigeneKrankenanstalt
  /-- Sonstige (etwa Verbraucher). -/
  | sonstige
  deriving DecidableEq, Repr

/-- § 62 Abs 2a: Braucht die Apotheke für die Abgabe eine Bewilligung nach § 63 Abs 1? `ueberUeblich`: Die Abgabe geht über den üblichen Apothekenbetrieb hinaus.
    * @key p62/abs2a/satz1
    * @key p62/abs2a/satz2 -/
def lieferBewilligung (l : Liefernde) (z : Ziel) (ueberUeblich : Wertung) : Wertung :=
  match l, z with
  | .oeffentliche, .andereOeffentliche | .oeffentliche, .andereAnstaltsapotheke | .oeffentliche, .fremdeKrankenanstalt | .oeffentliche, .eigeneKrankenanstalt => ueberUeblich
  | .anstalt, .andereAnstaltsapotheke | .anstalt, .fremdeKrankenanstalt => if ueberUeblich = .ja then .ja else .offen
  | .anstalt, .eigeneKrankenanstalt => .nein
  | _, _ => .offen

/-- § 62 Abs 2b: Braucht die Apotheke für die Neuverblisterung eine Betriebsbewilligung? Nur wenn an mehr als die im üblichen Betrieb versorgten Personen abgegeben wird (`mehrPersonen`).
    * @key p62/abs2b -/
def neuverblisterungBewilligung (mehrPersonen : Wertung) : Wertung := mehrPersonen

/-- Apotheken im üblichen Betrieb, Hausapotheken, §-59-Gewerbe und Heeressanitätseinrichtungen sind keine Betriebe; jede sonstige Herstellung ist einer. -/
theorem amg_apotheken_sind_keine_betriebe :
    betrieb (.apotheke .ja) = .nein ∧ betrieb (.apotheke .nein) = .ja ∧ betrieb (.apotheke .offen) = .offen ∧ betrieb .aerztlicheHausapotheke = .nein ∧
    betrieb .abgabeberechtigterGewerbe = .nein ∧ betrieb .heeressanitaet = .nein ∧ betrieb .sonstige = .ja ∧
    betrieb (.anstaltsapothekePruefpraeparate true true) = .nein ∧ betrieb (.anstaltsapothekePruefpraeparate false true) = .offen ∧
    betrieb (.anstaltsapothekePruefpraeparate true false) = .offen ∧ betrieb (.gewebebank true) = .nein ∧ betrieb (.gewebebank false) = .offen ∧
    betrieb (.nuklearmedizin true) = .nein ∧ betrieb (.nuklearmedizin false) = .offen := by
  decide

/-- Liefert eine Apotheke über den üblichen Betrieb hinaus an Apotheken oder Krankenanstalten, braucht sie die Bewilligung; die Anstaltsapotheke braucht sie für ihre eigene Anstalt nie. -/
theorem amg_apotheke_ueber_betrieb_braucht_bewilligung :
    lieferBewilligung .oeffentliche .andereOeffentliche .ja = .ja ∧ lieferBewilligung .oeffentliche .fremdeKrankenanstalt .nein = .nein ∧
    lieferBewilligung .oeffentliche .andereAnstaltsapotheke .offen = .offen ∧ lieferBewilligung .oeffentliche .eigeneKrankenanstalt .ja = .ja ∧
    lieferBewilligung .anstalt .andereAnstaltsapotheke .ja = .ja ∧ lieferBewilligung .anstalt .fremdeKrankenanstalt .nein = .offen ∧
    lieferBewilligung .anstalt .eigeneKrankenanstalt .ja = .nein ∧ lieferBewilligung .anstalt .andereOeffentliche .ja = .offen ∧
    lieferBewilligung .oeffentliche .sonstige .ja = .offen ∧ neuverblisterungBewilligung .ja = .ja ∧ neuverblisterungBewilligung .nein = .nein ∧
    neuverblisterungBewilligung .offen = .offen := by
  decide

end AustrianLawLean.AMG.Betriebe

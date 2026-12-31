import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Tiroler Krisen- und Katastrophenmanagementgesetz 2025: Meldepflichten zum Lagebild (§§ 25 und 30 Abs 5)

Fassung: RIS, Tiroler Landesrecht, Gesetzesnummer 20001011. § 25 in der Fassung `LTI40052138` seit 1. Mai 2025 bis 31. Dezember 2026;
ab 1. Jänner 2027 `LTI40056622` (im RIS gelesen: lit e verweist neu auf § 6 Abs 1 Z 159 und 168 des Elektrizitätswirtschaftsgesetzes
statt auf das EIWOG 2010, sonst gleicher Wortlaut). § 30 in der Fassung `LTI40052143` seit 1. Mai 2025. Dokumentnummern in Klammern.

Zitate (wörtlich, teils mit […] gekürzt):
* **§ 25 Abs 2 lit a** (`LTI40052138`, gekürzt): „Träger öffentlicher Krankenanstalten im Sinn des § 24 in Verbindung mit § 1 Abs. 3
  lit. a und b des Tiroler Krankenanstaltengesetzes: wöchentlich Daten zur personellen, räumlichen und materiellen Einsatzbereitschaft;“
* **§ 25 Abs 2 lit b** (`LTI40052138`, gekürzt): „Daten zu länger als eine Stunde anhaltenden Betriebsunterbrechungen und -störungen auf
  Autobahnen (Bundesstraßen A), Schnellstraßen (Bundesstraßen S), Landesstraßen B und Landesstraßen L sowie Daten zu länger als eine
  Stunde anhaltenden Betriebsunterbrechungen und -störungen auf Gemeindestraßen, sofern durch die Betriebsunterbrechung oder -störung
  ein Dauersiedlungsraum auf dem Straßenweg nicht mehr erreichbar ist;“
* **§ 25 Abs 2 lit c, d und f** (`LTI40052138`, gekürzt): „Daten zu länger als eine Stunde anhaltenden Betriebsunterbrechungen und
  -störungen, die Auswirkungen auf den Betrieb im Schienennetz in Tirol haben;“ „Daten zu länger als eine Stunde anhaltenden
  Betriebsunterbrechungen und -störungen;“ „[…] die Nutzer in Tirol betreffen;“
* **§ 25 Abs 2 lit e** (`LTI40052138`, gekürzt): „wenn sie über eine ständig besetzte Leitstelle verfügen: Daten zu länger als eine
  Stunde anhaltenden Betriebsunterbrechungen und -störungen im Mittelspannungsbereich bzw. auf Stationsebene, die Netzkunden in Tirol
  betreffen;“
* **§ 25 Abs 2 lit g** (`LTI40052138`, gekürzt): „Daten zu Betriebsgebrechen und -störungen, die Kunden in Tirol betreffen und ein
  Tätigwerden der Krisenmanagementstrukturen des betroffenen Netzbetreibers auslösen.“
* **§ 30 Abs 5** (`LTI40052143`): „Die informationspflichtigen Stellen haben den Übermittlungspflichten nach § 25 Abs. 2 spätestens ab
  dem 1. August 2025 nachzukommen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Suche am 30. 12. 2026 in den Rechtssätzen des RIS (VwGH, VfGH, Justiz, Landesverwaltungsgerichte) nach den Worten ‚Krisen- und
Katastrophenmanagementgesetz‘ und ‚Tiroler Katastrophenmanagementgesetz‘ (Vorgängergesetz): Treffer nur bei Entscheidungstexten des LVwG
Tirol, deren angeführte Normen andere Gesetze sind; eine (LVwG-2024/35/1422-6) nennt daneben ‚TKKMG §2 Abs2‘ aus der Zeit vor diesem Gesetz
(Entscheidungstext nicht gelesen). Entscheidungstexte des VwGH nicht durchsucht. Das Modul stützt sich auf keine Entscheidung.

## Befunde

* **‚Länger als eine Stunde‘ ist eine Grenze (`lagebild_dauer_grenze`)**: Eine Störung von genau 60 Minuten ist nicht zu melden, eine von 61 schon.
* **Gemeindestraßen nur bei abgeschnittener Siedlung (`gemeindestrasse_nur_abgeschnitten`)**: Auf den übrigen genannten Straßen genügt die Dauer.
* **Gas ohne Zeitschwelle (`gas_ohne_dauer`)**: Lit g nennt keine Stunde, sondern das Tätigwerden der Krisenmanagementstrukturen.
* **Schonfrist bis 31. Juli 2025 (`meldepflicht_vor_august`)**: § 30 Abs 5 verlangt die Übermittlung ‚spätestens ab‘ dem 1. August 2025.
  Ob eine Stelle vorher schon dazu verpflichtet war, lässt das Modell offen.

## Geltungsbeginn

§ 25 gilt seit 1. Mai 2025 (§ 33 Abs 1); Übermittlungen sind spätestens ab 1. August 2025 verlangt (§ 30 Abs 5). Ab 1. Jänner 2027 gilt
`LTI40056622`, mit gleichem Ergebnis in allen hier geprüften Fällen. Vor dem 1. Mai 2025 antwortet das Modell `offen`.

## Nicht modelliert

* § 25 Abs 1 (Zweck des Lagebildes) und Abs 3 (elektronische Form, ‚nach Möglichkeit‘).
* Wer im Einzelnen unter die Verweise auf andere Gesetze fällt (Krankenanstaltengesetz, Eisenbahngesetz, Luftfahrtgesetz, Elektrizitäts- und
  Gaswirtschaftsgesetz): Eingabe.
* § 30 Abs 1 bis 4 (Überleitung alter Bestellungen, Verträge und Pläne).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 25 und 30 Tiroler Krisen- und Katastrophenmanagementgesetz 2025 | `lagebild_dauer_grenze`, `meldepflicht_vor_august`

namespace AustrianLawLean.TirKKMG.Lagebild

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- Die Straßen nach lit b. -/
inductive Strasse where
  | autobahn
  | schnellstrasse
  | landesstrasseB
  | landesstrasseL
  /-- Gemeindestraße; `abgeschnitten`: ein Dauersiedlungsraum ist auf dem Straßenweg nicht mehr erreichbar. -/
  | gemeindestrasse (abgeschnitten : Bool)
  deriving DecidableEq, Repr

/-- Die informationspflichtigen Stellen mit dem, was ihr Buchstabe verlangt. -/
inductive Ereignis where
  /-- lit a: Träger einer Krankenanstalt, Bereitschaftsdaten (wöchentlich); der Buchstabe nennt nur öffentliche. -/
  | krankenanstalt (oeffentlich : Bool)
  /-- lit b. -/
  | strasse (s : Strasse)
  /-- lit c: Auswirkungen auf den Betrieb im Schienennetz in Tirol. -/
  | eisenbahn (wirktAufTirol : Bool)
  /-- lit d: Flughafen in Tirol. -/
  | flughafen
  /-- lit e: Strom, mit ständig besetzter Leitstelle, Mittelspannung oder Stationsebene, Netzkunden in Tirol. -/
  | strom (leitstelle mittelspannungOderStation kundenInTirol : Bool)
  /-- lit f: Kommunikationsnetz, Nutzer in Tirol. -/
  | kommunikation (nutzerInTirol : Bool)
  /-- lit g: Gas, Kunden in Tirol und Krisenmanagementstrukturen des Netzbetreibers tätig. -/
  | gas (kundenInTirol krisenstrukturenTaetig : Bool)
  deriving DecidableEq, Repr

/-- § 25 Abs 2: Ist zu dieser Unterbrechung oder Störung der Dauer `minuten` zu melden? `true` nur nach dem Buchstaben; bei lit a
    gibt es keine Störung, die Daten sind wöchentlich zu liefern. -/
def meldepflichtigRecht (e : Ereignis) (minuten : Nat) : Bool :=
  let lang := decide (60 < minuten)
  match e with
  | .krankenanstalt oeffentlich => oeffentlich
  | .strasse (.gemeindestrasse a) => lang && a
  | .strasse _ => lang
  | .eisenbahn w => lang && w
  | .flughafen => lang
  | .strom l m k => lang && l && m && k
  | .kommunikation n => lang && n
  | .gas k t => k && t

/-- § 30 Abs 5: spätestens ab diesem Tag ist zu übermitteln. -/
def stichtag : Datum := ⟨2025, 8, 1⟩

/-- § 25 Abs 2 am Tag `tag` (§ 30 Abs 5): vor dem 1. Mai 2025 offen (altes Recht), vom 1. Mai bis 31. Juli 2025 offen (Schonfrist),
    danach nach dem Buchstaben. -/
def meldepflicht (tag : Datum) (e : Ereignis) (minuten : Nat) : Wertung :=
  if Datum.lt tag stichtag then .offen
  else Wertung.ofBool (meldepflichtigRecht e minuten)

/-- § 25 Abs 2 lit b bis f: Genau eine Stunde genügt nicht, 61 Minuten schon (Straße, Eisenbahn, Flughafen, Strom, Kommunikation). -/
theorem lagebild_dauer_grenze :
    meldepflichtigRecht (.strasse .autobahn) 60 = false ∧ meldepflichtigRecht (.strasse .autobahn) 61 = true ∧
    meldepflichtigRecht .flughafen 60 = false ∧ meldepflichtigRecht .flughafen 61 = true ∧
    meldepflichtigRecht (.eisenbahn true) 61 = true ∧ meldepflichtigRecht (.eisenbahn false) 600 = false ∧
    meldepflichtigRecht (.strom true true true) 61 = true ∧ meldepflichtigRecht (.strom false true true) 600 = false ∧
    meldepflichtigRecht (.kommunikation true) 61 = true := by decide

/-- § 25 Abs 2 lit b: Auf einer Gemeindestraße ist auch eine lange Störung nur zu melden, wenn eine Siedlung abgeschnitten ist. -/
theorem gemeindestrasse_nur_abgeschnitten (m : Nat) : meldepflichtigRecht (.strasse (.gemeindestrasse false)) m = false := by
  simp [meldepflichtigRecht]

example : meldepflichtigRecht (.strasse (.gemeindestrasse false)) 600 = false ∧ meldepflichtigRecht (.strasse (.gemeindestrasse true)) 61 = true ∧
    meldepflichtigRecht (.strasse (.gemeindestrasse true)) 60 = false := by decide

/-- § 25 Abs 2 lit g: Beim Gas spielt die Dauer keine Rolle, nur dass Kunden in Tirol betroffen sind und die Krisenstrukturen tätig werden. -/
theorem gas_ohne_dauer (k t : Bool) (m n : Nat) : meldepflichtigRecht (.gas k t) m = meldepflichtigRecht (.gas k t) n := rfl

example : meldepflichtigRecht (.gas true true) 0 = true ∧ meldepflichtigRecht (.gas true false) 600 = false := by decide

/-- § 25 Abs 2 lit a: nur öffentliche Krankenanstalten. -/
example : meldepflichtigRecht (.krankenanstalt true) 0 = true ∧ meldepflichtigRecht (.krankenanstalt false) 0 = false := by decide

/-- § 30 Abs 5: Bis 31. Juli 2025 offen, ab 1. August 2025 gilt der Buchstabe. -/
theorem meldepflicht_vor_august :
    meldepflicht ⟨2025, 7, 31⟩ (.strasse .autobahn) 90 = .offen ∧ meldepflicht ⟨2025, 8, 1⟩ (.strasse .autobahn) 90 = .ja ∧
    meldepflicht ⟨2025, 8, 1⟩ (.strasse .autobahn) 60 = .nein ∧ meldepflicht ⟨2025, 4, 30⟩ (.krankenanstalt true) 0 = .offen := by decide

end AustrianLawLean.TirKKMG.Lagebild

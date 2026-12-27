import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Pickerl-Datenbank: Wer hineinsieht und wann gelöscht wird (§ 57c KFG)

Fassung: RIS, Kraftfahrgesetz 1967 (Gesetzesnummer `10011384`), geltende Fassung am 27. Dezember 2026. § 57c (`NOR40279591`).

* **Gebrauchtwagen prüfen:** Die Betreiber dürfen eine Abfrage für alle anbieten. Sie zeigt die Pickerl-Gutachten eines Fahrzeugs ohne Namen und kostet einen Beitrag.
* **Dafür nötig:** das Datum der Erstzulassung und dazu das Kennzeichen oder die Fahrgestellnummer.
* **Löschung:** Gutachten und Plakettendaten nach sieben Jahren, Berichte von Straßenkontrollen nach 36 Monaten, das Protokoll der Abfragen nach drei Jahren.
* **Finanz und Sozialversicherung** dürfen seit 1. Dezember 2026 mehr Daten verwenden, etwa Kilometerstand und Prüfergebnis.
* **Seit wann:** § 57c gilt in dieser Fassung seit 1. Dezember 2026. Für frühere Zeiten ist das Modell nicht geprüft, außer es steht etwas dabei.

## Rechtsprechung

Gesucht am 27. Dezember 2026 (Norm `KFG 1967 §57c` beim VwGH, nur Rechtssätze): kein Treffer.

## Zweifel

* **Womit die Finanz sucht:** Abs 5 Z 8 gibt ihr und der Sozialversicherung Einsicht. Abs 8 sagt aber, die Abfrage „darf nur möglich sein“ für die dort genannten Stellen, und nennt sie nicht. Das Modell sagt `offen`.
* **Berichte von Straßenkontrollen:** Nach Abs 4c bleiben sie 36 Monate gespeichert, nach § 58a Abs 7 mindestens 36 Monate. Gutachten allgemein werden nach Abs 6 erst nach sieben Jahren gelöscht. Das Modell nimmt für diese Berichte die besondere Regel des Abs 4c.
* **Abfrage für alle:** Die Betreiber sind dazu nur ermächtigt. Einen Anspruch darauf gibt das Gesetz nicht.

## Nicht modelliert

* @nicht-modelliert 10011384/p57c/abs1: Einrichtung und Bezahlung der Datenbank.
* @nicht-modelliert 10011384/p57c/abs2/satz1: Verteilung der Plaketten über die Datenbank.
* @nicht-modelliert 10011384/p57c/abs2/satz2: Nummernkreise des Ministers.
* @nicht-modelliert 10011384/p57c/abs2/satz3: Zuteilung an Behörden und Zulassungsstellen.
* @nicht-modelliert 10011384/p57c/abs2/satz4: Verteilung an die Prüfstellen.
* @nicht-modelliert 10011384/p57c/abs2/satz5: Vermerk, welche Plakette auf welchem Fahrzeug ist.
* @nicht-modelliert 10011384/p57c/abs2/satz6: Automatische Zuordnung.
* @nicht-modelliert 10011384/p57c/abs2/satz7: Vermerk verlorener und gestohlener Plaketten.
* @nicht-modelliert 10011384/p57c/abs3: Daten der Hersteller und Prüfstellen.
* @nicht-modelliert 10011384/p57c/abs4: Übermittlung und Sperrvermerk der Gutachten.
* @nicht-modelliert 10011384/p57c/abs4a: Schnittstelle zur Zulassungsevidenz.
* @nicht-modelliert 10011384/p57c/abs4c/satz1: Schnittstelle für Kontrollen.
* @nicht-modelliert 10011384/p57c/abs4c/satz3: Daten in den Berichten.
* @nicht-modelliert 10011384/p57c/abs7/satz1: Verantwortung für die Richtigkeit.
* @nicht-modelliert 10011384/p57c/abs7/satz2: Vergabe der Berechtigungen.
* @nicht-modelliert 10011384/p57c/abs7/satz3: Protokoll aller Abfragen.
* @nicht-modelliert 10011384/p57c/abs8/s1: Verwendung nur für die eigenen Aufgaben.
* @nicht-modelliert 10011384/p57c/abs9: Statistik und Forschung.
* @nicht-modelliert 10011384/p57c/abs10/satz2: Kostenbeitrag.
* @nicht-modelliert 10011384/p57c/abs10/satz3: Der Minister muss seiner Höhe zustimmen.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 57c KFG: Einsicht in die Pickerl-Datenbank, Abfrage für Käufer, Löschfristen, Verständigung der Behörde | `gebrauchtwagen_abfrage`, `pickerldaten_loeschung`, `finanz_suche_offen`

namespace AustrianLawLean.KFG.Plakettendatenbank

open AustrianLawLean.Grundlagen (Datum)
open Grundlagen.Wertung (Wertung)

/-- Wer Daten sehen will. -/
inductive Stelle where
  /-- Bundesministerium; Gutachten nur anonymisiert. -/
  | ministerium
  | landeshauptmann
  | behoerde
  | bundespolizei
  | zulassungsstelle
  /-- Ermächtigte Pickerl-Prüfstelle. -/
  | pruefstelle
  /-- Finanzämter, Amt für Betrugsbekämpfung, ÖGK und BVAEB. -/
  | finanzOderSozialversicherung
  /-- Käufer, Verkäufer oder sonst wer. -/
  | privat
  deriving DecidableEq, Repr

/-- § 57c Abs 5: Darf die Stelle die vollständigen Gutachten eines bestimmten Fahrzeugs sehen, also nicht nur pseudonymisiert? Private sehen sie nur ohne Namen (Abs 10, `abfrageFuerAlle`). Prüfstellen sehen von anderen Prüfungen nur den Kilometerstand.
    * @key 10011384/p57c/abs5/satz1
    * @key 10011384/p57c/abs5/z1
    * @key 10011384/p57c/abs5/z2
    * @key 10011384/p57c/abs5/z3
    * @key 10011384/p57c/abs5/z4
    * @key 10011384/p57c/abs5/z6
    * @key 10011384/p57c/abs5/z7 -/
def siehtGutachten (s : Stelle) (fuerEigeneAufgabe : Bool) : Bool :=
  match s with
  | .landeshauptmann | .behoerde | .bundespolizei | .zulassungsstelle | .finanzOderSozialversicherung => fuerEigeneAufgabe
  | .ministerium | .pruefstelle | .privat => false

/-- Welche Daten die Finanz verwenden darf. -/
inductive Datenart where
  | kennzeichen
  | kilometerstand
  /-- Fahrgestellnummer, Fahrzeug-ID, Klasse, Prüfergebnis, Status, Betriebsstunden, Firmenname und Angaben zum Gutachten. -/
  | erweitert
  deriving DecidableEq, Repr

/-- § 57c Abs 5 Z 8, § 135 Abs 51 Z 4: Darf die Finanz oder die Sozialversicherung diese Daten am Tag `heute` speichern und verarbeiten, wenn sie sie für ihre Aufgaben braucht? Die lange Liste gilt seit 1. Dezember 2026. Die Zeit vor der Fassung 2026 rechnet das Modell nicht: `none` vor 1. April 2026.
    * @key 10011384/p57c/abs5/z8/satz1
    * @key 10011384/p57c/abs5/z8/satz2 -/
def finanzDarf (d : Datenart) (heute : Datum) : Option Bool :=
  if Datum.lt heute ⟨2026, 4, 1⟩ then none else some <| match d with
    | .kennzeichen | .kilometerstand => true
    | .erweitert => Datum.le ⟨2026, 12, 1⟩ heute

/-- Womit gesucht wird. -/
inductive Suche where
  /-- Vollständiger Vorname und Familienname. -/
  | name
  | kennzeichen
  | fahrgestellnummer
  | plakettennummer
  deriving DecidableEq, Repr

/-- § 57c Abs 8: Darf die Stelle damit suchen?
    * @key 10011384/p57c/abs8/satz1
    * @key 10011384/p57c/abs8/satz2
    * @key 10011384/p57c/abs8/z1
    * @key 10011384/p57c/abs8/z2 -/
def suchen (s : Stelle) (m : Suche) : Wertung :=
  match s with
  | .landeshauptmann | .behoerde | .bundespolizei => .ja
  | .zulassungsstelle | .pruefstelle => if m = .name then .nein else .ja
  | .ministerium | .finanzOderSozialversicherung => .offen
  | .privat => .nein

/-- § 57c Abs 10 Satz 1: Reichen die Angaben für die Abfrage, die die Betreiber für alle anbieten dürfen? Sie zeigt die Gutachten ohne Namen.
    * @key 10011384/p57c/abs10/satz1 -/
def abfrageFuerAlle (erstzulassungsdatum kennzeichen fahrgestellnummer : Bool) : Bool := erstzulassungsdatum && (kennzeichen || fahrgestellnummer)

/-- Gespeicherte Daten. -/
inductive Gespeichert where
  /-- Pickerl-Gutachten und Daten der Plaketten. -/
  | gutachten
  /-- Gutachten und Berichte von Kontrollen auf der Straße. -/
  | strassenkontrolle
  | abfrageprotokoll
  /-- Name und Adresse für die Verrechnung der Abfrage nach Abs 10. -/
  | verrechnungsdaten
  deriving DecidableEq, Repr

/-- § 57c Abs 4c, 6, 7 und 10: Ende der Speicherung, gerechnet ab dem Eingang oder dem Entstehen der Daten.
    * @key 10011384/p57c/abs4c/satz2
    * @key 10011384/p57c/abs6
    * @key 10011384/p57c/abs7/satz4
    * @key 10011384/p57c/abs10/satz4 -/
def gespeichertBis (g : Gespeichert) (ab : Datum) : Datum :=
  match g with
  | .gutachten => ab.plusJahre 7
  | .strassenkontrolle => ab.plusMonate 36
  | .abfrageprotokoll => ab.plusJahre 3
  | .verrechnungsdaten => ab.plusJahre 1

/-- § 57c Abs 4b und 4d: Verständigt die Datenbank von selbst die Zulassungsbehörde? `oldtimerZuOftGefahren`: Das Gutachten zeigt, dass ein historisches Fahrzeug öfter als erlaubt gefahren wurde.
    * @key 10011384/p57c/abs4b
    * @key 10011384/p57c/abs4d -/
def behoerdeVerstaendigt (gefahrImVerzug oldtimerZuOftGefahren : Bool) : Bool := gefahrImVerzug || oldtimerZuOftGefahren

/-! ### Sätze -/

/-- **Gebrauchtwagen:** Das Kennzeichen allein genügt nicht. Mit dem Datum der Erstzulassung reicht das Kennzeichen oder die Fahrgestellnummer. Zu sehen sind die Gutachten dann ohne Namen, die vollständigen sieht ein Privater nicht. -/
theorem gebrauchtwagen_abfrage :
    abfrageFuerAlle true true false = true ∧ abfrageFuerAlle true false true = true ∧ abfrageFuerAlle false true true = false ∧ abfrageFuerAlle true false false = false ∧ siehtGutachten .privat true = false := by decide

/-- **Löschung:** Ein Pickerl-Gutachten vom 1. März 2027 bleibt bis 1. März 2034 gespeichert, der Bericht einer Straßenkontrolle bis 1. März 2030. -/
theorem pickerldaten_loeschung :
    gespeichertBis .gutachten ⟨2027, 3, 1⟩ = ⟨2034, 3, 1⟩ ∧ gespeichertBis .strassenkontrolle ⟨2027, 3, 1⟩ = ⟨2030, 3, 1⟩ ∧ gespeichertBis .abfrageprotokoll ⟨2027, 3, 1⟩ = ⟨2030, 3, 1⟩ ∧
    gespeichertBis .verrechnungsdaten ⟨2027, 3, 1⟩ = ⟨2028, 3, 1⟩ := by decide +kernel

/-- **Finanz:** Kennzeichen und Kilometerstand durfte sie schon vorher verwenden, die übrigen Daten seit 1. Dezember 2026. -/
theorem finanz_mehr_daten :
    finanzDarf .kilometerstand ⟨2026, 11, 30⟩ = some true ∧ finanzDarf .kennzeichen ⟨2026, 11, 30⟩ = some true ∧ finanzDarf .erweitert ⟨2026, 11, 30⟩ = some false ∧ finanzDarf .erweitert ⟨2026, 12, 1⟩ = some true ∧
    finanzDarf .erweitert ⟨2026, 3, 31⟩ = none ∧ finanzDarf .kennzeichen ⟨2026, 4, 1⟩ = some true := by decide +kernel

/-- **Lücke:** Die Finanz darf die Gutachten sehen, aber das Gesetz sagt nicht, womit sie danach suchen darf. -/
theorem finanz_suche_offen (m : Suche) : siehtGutachten .finanzOderSozialversicherung true = true ∧ suchen .finanzOderSozialversicherung m = .offen := by cases m <;> decide

/-- **Suche nach dem Namen:** Behörden und Polizei dürfen das, Werkstätten und Zulassungsstellen nicht. -/
theorem suche_nach_name :
    suchen .behoerde .name = .ja ∧ suchen .bundespolizei .name = .ja ∧ suchen .landeshauptmann .name = .ja ∧ suchen .pruefstelle .name = .nein ∧ suchen .zulassungsstelle .name = .nein ∧
    suchen .pruefstelle .kennzeichen = .ja ∧ suchen .zulassungsstelle .fahrgestellnummer = .ja ∧ suchen .privat .kennzeichen = .nein ∧ suchen .ministerium .kennzeichen = .offen := by decide

/-- **Wer Gutachten sieht:** nur für die eigene Aufgabe. Prüfstellen sehen fremde Gutachten nicht, das Ministerium sieht sie nur anonym. -/
theorem einsicht_gutachten :
    siehtGutachten .behoerde true = true ∧ siehtGutachten .behoerde false = false ∧ siehtGutachten .bundespolizei true = true ∧ siehtGutachten .landeshauptmann true = true ∧ siehtGutachten .zulassungsstelle true = true ∧
    siehtGutachten .pruefstelle true = false ∧ siehtGutachten .ministerium true = false := by decide

/-- **Automatische Meldung an die Behörde:** bei Gefahr im Verzug und bei einem Oldtimer, der zu oft gefahren wurde. -/
theorem datenbank_meldet : behoerdeVerstaendigt true false = true ∧ behoerdeVerstaendigt false true = true ∧ behoerdeVerstaendigt false false = false := by decide

end AustrianLawLean.KFG.Plakettendatenbank

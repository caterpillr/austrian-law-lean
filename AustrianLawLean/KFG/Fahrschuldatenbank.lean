import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Fahrschuldatenbank: wer hineinsieht und wann gelöscht wird (§§ 114a und 114b KFG)

Fassung: RIS, Kraftfahrgesetz 1967 (Gesetzesnummer `10011384`), geltende Fassung am 28. Dezember 2026. § 114a (`NOR40277053`), § 114b (`NOR40279600`).

* **Was drinsteht:** Fahrschulen, ihre Lehrer, die Ergebnisse der Kontrollen, Preise für einen Vergleich. Fahrschüler stehen nicht darin.
* **Wer hineinsieht:** Behörden, Landeshauptmann und Ministerium für ihre Aufgaben. Die Öffentlichkeit nicht.
* **Löschen:** nach fünf Jahren, etwa ab dem Tod der Person oder dem Ende der Bewilligung.
* **Seit wann:** § 114a gilt in dieser Fassung seit 24. April 2026, § 114b seit 30. Juli 2026. Für frühere Zeiten ist das Modell nicht geprüft.

## Rechtsprechung

Gesucht am 28. Dezember 2026 (nur Rechtssätze): `KFG 1967 §114a` und `§114b` bei VwGH, OGH und VfGH keine Treffer.

## Zweifel

* **Preisvergleich:** Die Datenbank soll „Grundlagen für einen Preisvergleich“ enthalten. Einen Zugang für Fahrschüler sieht § 114b Abs 3 nicht vor.
* **Tarifaushang:** Bei der Inspektion wird noch der „Fahrschultarifaushang“ geprüft, obwohl der Tarif seit 30. Juli 2026 auf der Website stehen muss (§ 112 Abs 2).

## Nicht modelliert

* @nicht-modelliert 10011384/p114a/abs1/satz1: Welche Verfahren über die Datenbank laufen.
* @nicht-modelliert 10011384/p114a/abs1/satz2: Zweck der Datenbank.
* @nicht-modelliert 10011384/p114a/abs2/satz1: Das Ministerium führt sie bei der Bundesrechenzentrum GmbH.
* @nicht-modelliert 10011384/p114a/abs3: Daten aus dem Führerscheinregister.
* @nicht-modelliert 10011384/p114a/abs4: Abgleich der Daten bei der Inspektion.
* @nicht-modelliert 10011384/p114b/abs1/z1/lita: Name der Fahrschule, des Inhabers und des Leiters.
* @nicht-modelliert 10011384/p114b/abs1/z1/litb: Adresse.
* @nicht-modelliert 10011384/p114b/abs1/z1/litc: Datum und Zahl der Bewilligung.
* @nicht-modelliert 10011384/p114b/abs1/z1/litd: Umfang der Bewilligung.
* @nicht-modelliert 10011384/p114b/abs1/z1/lite: Wer in das Führerscheinregister sehen darf.
* @nicht-modelliert 10011384/p114b/abs1/z1/litf: Lehrpersonal.
* @nicht-modelliert 10011384/p114b/abs1/z1/litg: Daten für einen Preisvergleich.
* @nicht-modelliert 10011384/p114b/abs1/z1/lith: Ergebnisse von Inspektionen.
* @nicht-modelliert 10011384/p114b/abs1/z2: Daten der Fahrschullehrer.
* @nicht-modelliert 10011384/p114b/abs1/z3: Daten der Fahrlehrer.
* @nicht-modelliert 10011384/p114b/abs1/z3a/satz1: Foto für den Ausweis.
* @nicht-modelliert 10011384/p114b/abs1/z3a/satz2: Foto aus dem Führerscheinregister.
* @nicht-modelliert 10011384/p114b/abs1/z4/satz1: Daten der Vereine.
* @nicht-modelliert 10011384/p114b/abs1/z4/lita: Ausbildungsstellen und Leiter.
* @nicht-modelliert 10011384/p114b/abs1/z4/litb: Adressen.
* @nicht-modelliert 10011384/p114b/abs1/z4/litc: Berechtigte Bedienstete.
* @nicht-modelliert 10011384/p114b/abs1/z4/litd: Instruktoren.
* @nicht-modelliert 10011384/p114b/abs1/z5/lita: Betreiber.
* @nicht-modelliert 10011384/p114b/abs1/z5/litb: Adresse.
* @nicht-modelliert 10011384/p114b/abs1/z5/litc: Datum der Anerkennung.
* @nicht-modelliert 10011384/p114b/abs1/z5/litd: Berechtigte Bedienstete.
* @nicht-modelliert 10011384/p114b/abs1/z5/lite: Fahrlehrer und Instruktoren.
* @nicht-modelliert 10011384/p114b/abs1/z5/litf: Ergebnisse von Überprüfungen.
* @nicht-modelliert 10011384/p114b/abs1/s1/satz1: Abfrage im Melderegister.
* @nicht-modelliert 10011384/p114b/abs1/s1/satz2: Personenkennzeichen.
* @nicht-modelliert 10011384/p114b/abs1a/satz1: Eintrag der Ausbildung.
* @nicht-modelliert 10011384/p114b/abs1a/satz2: Eintrag der Weiterbildung.
* @nicht-modelliert 10011384/p114b/abs2/satz1: Was bei einer Inspektion erhoben wird.
* @nicht-modelliert 10011384/p114b/abs2/z1/satz1: Daten über die Ausstattung.
* @nicht-modelliert 10011384/p114b/abs2/z1/lita: Tarifaushang.
* @nicht-modelliert 10011384/p114b/abs2/z1/litb: Räume.
* @nicht-modelliert 10011384/p114b/abs2/z1/litc: Übungsplatz.
* @nicht-modelliert 10011384/p114b/abs2/z1/litd: Lehrmittel.
* @nicht-modelliert 10011384/p114b/abs2/z1/lite: Anmerkungen.
* @nicht-modelliert 10011384/p114b/abs2/z2/satz1: Daten über das Lehrpersonal.
* @nicht-modelliert 10011384/p114b/abs2/z2/lita: Name.
* @nicht-modelliert 10011384/p114b/abs2/z2/litb: Berechtigungen.
* @nicht-modelliert 10011384/p114b/abs2/z2/litc: Ausstellende Behörde.
* @nicht-modelliert 10011384/p114b/abs2/z2/litd: Weiterbildung.
* @nicht-modelliert 10011384/p114b/abs2/z2/s1: Hinweis des RIS auf die aufgehobene lit e.
* @nicht-modelliert 10011384/p114b/abs2/z2/litf: Anmerkungen.
* @nicht-modelliert 10011384/p114b/abs2/z3/satz1: Daten über die Fahrzeuge.
* @nicht-modelliert 10011384/p114b/abs2/z3/lita: Kennzeichen und Klasse.
* @nicht-modelliert 10011384/p114b/abs2/z3/litb: Anmerkungen.
* @nicht-modelliert 10011384/p114b/abs2/z4/satz1: Festgestellte Verstöße.
* @nicht-modelliert 10011384/p114b/abs2/z4/lita: Überprüfung von Ausbildungen.
* @nicht-modelliert 10011384/p114b/abs2/z4/litb: Überprüfung von Schulfahrzeugen.
* @nicht-modelliert 10011384/p114b/abs4/satz1: Wer für richtige Einträge verantwortlich ist.
* @nicht-modelliert 10011384/p114b/abs4/satz2: Vergabe der Zugänge.
* @nicht-modelliert 10011384/p114b/abs4/satz3: Jede Abfrage wird protokolliert.
* @nicht-modelliert 10011384/p114b/abs4/satz4: Wofür die Protokolle verwendet werden dürfen.
* @nicht-modelliert 10011384/p114b/abs5/s1/satz2: Zweckbindung der Daten.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 114a und 114b KFG: Fahrschuldatenbank (Verantwortliche, Einsicht, Suche, Löschung nach fünf Jahren) | `fahrschuldatenbank_einsicht`, `fahrschuldatenbank_loeschen`

namespace AustrianLawLean.KFG.Fahrschuldatenbank

open Grundlagen (Datum)

/-- Was gespeichert ist. -/
inductive Daten where
  /-- Fahrschulen: Name, Adresse, Bewilligung, Personal, Preise (§ 114b Abs 1 Z 1 lit a bis g). -/
  | fahrschule
  /-- Ergebnisse der Inspektionen und was dabei erhoben wurde (Abs 1 Z 1 lit h, Abs 2). -/
  | inspektion
  /-- Fahrlehrer und Fahrschullehrer (Abs 1 Z 2 und 3). -/
  | lehrpersonal
  /-- Autofahrerklubs, die Mopedkurse anbieten (Abs 1 Z 4). -/
  | vereine
  /-- Plätze für die Mehrphasenausbildung (Abs 1 Z 5). -/
  | mehrphase
  deriving DecidableEq, Repr

/-- § 114a Abs 2 Satz 2 mit § 114b Abs 1: Wer ist nach der DSGVO für die Daten verantwortlich?
    * @key 10011384/p114a/abs2/satz2
    * @key 10011384/p114b/abs1/satz1
    * @key 10011384/p114b/abs1/z1/satz1
    * @key 10011384/p114b/abs1/z5/satz1 -/
def behoerdeVerantwortlich (d : Daten) : Bool := d != .mehrphase

/-- Wer hineinsehen will. -/
inductive Abfrager where
  /-- Die zuständige Behörde, wenn sie das KFG vollzieht. -/
  | behoerde
  /-- Die Behörde, wenn sie eine Fahrschule kontrolliert oder danach Maßnahmen setzt. -/
  | behoerdeBeiInspektion
  | mehrphasenkommission
  /-- Der Landeshauptmann, für sein Bundesland. -/
  | landeshauptmann
  | verkehrsminister
  /-- Fahrschulen, Schüler, andere. -/
  | andere
  deriving DecidableEq, Repr

/-- § 114b Abs 3: Darf die Stelle diese Daten ansehen? Ergebnisse von Inspektionen nur für die Kontrolle selbst und für Landeshauptmann und Minister zur Qualitätssicherung.
    * @key 10011384/p114b/abs3/satz1
    * @key 10011384/p114b/abs3/z1
    * @key 10011384/p114b/abs3/z2
    * @key 10011384/p114b/abs3/z3
    * @key 10011384/p114b/abs3/z4
    * @key 10011384/p114b/abs3/z5 -/
def einsicht (a : Abfrager) (d : Daten) : Bool :=
  match a with
  | .behoerde => d != .inspektion
  | .behoerdeBeiInspektion => true
  | .mehrphasenkommission => d == .mehrphase
  | .landeshauptmann | .verkehrsminister => d == .inspektion
  | .andere => false

/-- Womit gesucht wird. -/
structure Suche where
  /-- Vor- und Zuname einer Person. -/
  vollerName : Bool
  bezeichnungFahrschule : Bool
  geschaeftszahl : Bool
  vollstaendigeAdresse : Bool
  deriving DecidableEq, Repr

/-- § 114b Abs 5 Satz 1: Ist die Suche erlaubt? Eine Suche nur nach Ort oder Vorname geht nicht.
    * @key 10011384/p114b/abs5/satz1
    * @key 10011384/p114b/abs5/z1
    * @key 10011384/p114b/abs5/z2
    * @key 10011384/p114b/abs5/z3
    * @key 10011384/p114b/abs5/s1/satz1 -/
def sucheErlaubt (s : Suche) : Bool := s.vollerName || s.bezeichnungFahrschule || s.geschaeftszahl || s.vollstaendigeAdresse

/-- Was die Löschfrist auslöst oder was gelöscht wird. -/
inductive Anlass where
  /-- Tod von Inhaber, Leiter, Lehrer oder Instruktor. -/
  | tod
  /-- Die Fahrschulbewilligung ist widerrufen oder zurückgelegt. -/
  | endeDerBewilligung
  | schliessungMehrphasenplatz
  /-- Ergebnisse einer Inspektion, ab der Inspektion. -/
  | inspektion
  /-- Protokoll darüber, wer was abgefragt hat, ab dem Entstehen. -/
  | zugriffsprotokoll
  deriving DecidableEq, Repr

/-- § 114b Abs 4 letzter Satz und Abs 6: Wann sind die Daten zu löschen? Nach fünf Jahren, Zugriffsprotokolle nach drei.
    * @key 10011384/p114b/abs4/satz5
    * @key 10011384/p114b/abs6/satz1
    * @key 10011384/p114b/abs6/z1
    * @key 10011384/p114b/abs6/z2
    * @key 10011384/p114b/abs6/z3
    * @key 10011384/p114b/abs6/z4
    * @key 10011384/p114b/abs6/s1 -/
def loeschenNach (a : Anlass) (seit : Datum) : Datum := seit.plusJahre (if a == .zugriffsprotokoll then 3 else 5)

/-! ### Sätze -/

/-- **Einsicht:** Was eine Inspektion ergeben hat, sieht die Behörde nur für die Kontrolle. Fahrschüler sehen nichts. -/
theorem fahrschuldatenbank_einsicht :
    einsicht .behoerde .inspektion = false ∧ einsicht .behoerde .lehrpersonal = true ∧ einsicht .behoerdeBeiInspektion .inspektion = true ∧ einsicht .mehrphasenkommission .mehrphase = true ∧ einsicht .mehrphasenkommission .fahrschule = false ∧
    einsicht .landeshauptmann .inspektion = true ∧ einsicht .landeshauptmann .lehrpersonal = false ∧ einsicht .verkehrsminister .inspektion = true ∧ [Daten.fahrschule, .inspektion, .lehrpersonal, .vereine, .mehrphase].any (einsicht .andere) = false ∧
    behoerdeVerantwortlich .mehrphase = false ∧ behoerdeVerantwortlich .fahrschule = true := by decide

/-- **Suche:** nur mit vollem Namen, Bezeichnung, Geschäftszahl oder vollständiger Adresse. -/
theorem fahrschuldatenbank_suche :
    sucheErlaubt ⟨false, false, false, false⟩ = false ∧ sucheErlaubt ⟨true, false, false, false⟩ = true ∧ sucheErlaubt ⟨false, true, false, false⟩ = true ∧ sucheErlaubt ⟨false, false, true, false⟩ = true ∧ sucheErlaubt ⟨false, false, false, true⟩ = true := by decide

/-- **Löschen:** nach fünf Jahren, Zugriffsprotokolle nach drei. -/
theorem fahrschuldatenbank_loeschen :
    [Anlass.tod, .endeDerBewilligung, .schliessungMehrphasenplatz, .inspektion].all (fun a => loeschenNach a ⟨2026, 9, 14⟩ == ⟨2031, 9, 14⟩) = true ∧ loeschenNach .zugriffsprotokoll ⟨2026, 9, 14⟩ = ⟨2029, 9, 14⟩ := by decide

end AustrianLawLean.KFG.Fahrschuldatenbank

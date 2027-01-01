import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.TirLDHG.Stellvertretung

/-!
# Tiroler Lehrer-Diensthoheitsgesetz 2014: Verarbeitung personenbezogener Daten (§ 36): Aufbewahrung und Übermittlung

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Lehrer-Diensthoheitsgesetz 2014, Tiroler (Gesetzesnummer 20000562), geltende Fassung am 30. Dezember 2026 (Text aus dem
Zwischenspeicher des Projekts). § 36 `LTI40054396` (seit 1. 6. 2026).

## Geltungsbeginn

Die Fassung 1. 1. 2019 bis 31. 5. 2026 (`LTI40041758`, gelesen) enthält die Abs 4 bis 6 wortgleich. Vor dem 1. Jänner 2019 ist nichts
abgeglichen: `aufbewahrenBis` gibt für eine Beurteilung davor `none` aus, `darfUebermitteln` `offen`.

## Zitate

* **§ 36 Abs 2:** „Identifikationsdaten, Erreichbarkeitsdaten.“
* **§ 36 Abs 4:** „Soweit für die Aufbewahrung personenbezogener Daten gesetzlich nichts anderes bestimmt ist, gelten a) für Daten in
  Datenverarbeitungen aus dem Bereich der Hoheitsverwaltung des Landes Tirol eine Aufbewahrungsdauer von zehn Jahren ab der letzten
  inhaltlichen Bearbeitung und b) für Datenverarbeitungen in Angelegenheiten der Privatwirtschaftsverwaltung des Landes Tirol eine
  Aufbewahrungsdauer von 30 Jahren ab der letzten inhaltlichen Bearbeitung, soweit die Daten für den Verarbeitungszweck nicht mehr benötigt
  werden.“
* **§ 36 Abs 5:** „Die Bildungsdirektion darf den jeweils zuständigen Organen der Personalvertretung die zum Zweck der Erfüllung der ihr nach
  diesem Gesetz zustehenden Anhörungsrechte erforderlichen Daten übermitteln.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Die Lesarten

* **Lesart Schlussteil:** ‚soweit die Daten für den Verarbeitungszweck nicht mehr benötigt werden‘ schränkt die Aufbewahrungsdauern ein: Solange
  Daten noch benötigt werden, ordnet Abs 4 keine Frist an (`none`).
* **Lesart Fristende:** Das Ende liegt am Tag, der zehn (30) Jahre nach der letzten Bearbeitung liegt; ob ein freier Tag daran etwas ändert, ist
  für eine Aufbewahrungsdauer ohne Belang (keine Handlung hängt an ihr).
* **Lesart Altdaten:** Abs 4 wird auch auf Daten angewandt, die vor 2019 zuletzt bearbeitet wurden: Er knüpft nur an die letzte Bearbeitung.
* **Lesart Übermittlung:** Abs 5 erlaubt nur die genannten Übermittlungen. Für andere Empfänger oder Zwecke sagt Abs 5 nichts
  (`nichtGeregelt`); andere Rechtsgrundlagen (DSGVO, Abs 6) sind nicht geprüft.

## Befunde

* **Privatwirtschaft 30, Hoheit 10 Jahre:** Dieselben Daten werden in der Privatwirtschaftsverwaltung dreimal so lang aufbewahrt
  (`privatwirtschaft_laenger`).
* **Die Ausbildungseinrichtung bekommt nur Identifikationsdaten** (Familien- und Vorname, Geschlecht, Geburtsdatum, Grade, Titel), nicht die
  Erreichbarkeitsdaten.

## Rechtsprechung

Suche im RIS am 31. 12. 2026 (VwGH, LVwG, VfGH): Die Normsuche ‚LDHG Tir 2014‘ hat keinen Treffer. In den Entscheidungstexten nennt eine
Entscheidung des LVwG Tirol (LVwG-2017/37/2119-10) das Gesetz, zu § 2. Zum Vorgänger ‚LDHG Tir 1998‘ führt die Normsuche des VwGH zwei
Rechtssätze zu dessen §§ 2 und 10. Unter diesen Suchen keine Rechtsprechung zu § 36 des geltenden Gesetzes, soweit die Funktionen hier rechnen.

## Nicht modelliert

* **§ 36 Abs 1:** Wer Verantwortlicher ist und wann gemeinsam mit dem Amt der Landesregierung (Verweis auf § 2 Abs 1 lit c Z 2 und 3 Tiroler
  Datenverarbeitungsgesetz).
* **§ 36 Abs 3:** Die Listen der je Funktion verarbeitbaren Daten sind ein Katalog.
* **§ 36 Abs 6:** Übermittlungen der Personalvertretung an die Bildungsdirektion.
-/

-- Modultabelle: § 36 Abs 2, 4, 5 Lehrer-Diensthoheitsgesetz 2014 (Tirol): Aufbewahrung von Daten, Übermittlung an Personalvertretung und Ausbildungseinrichtung | `ausbildungseinrichtung_nur_identifikation`

namespace AustrianLawLean.TirLDHG

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- Beginn der hier abgeglichenen Fassung von § 36: 1. Jänner 2019. -/
def geltungsbeginn36 : Datum := ⟨2019, 1, 1⟩

/-- Verwaltungsbereich nach § 36 Abs 4. -/
inductive Bereich where
  | hoheit
  | privatwirtschaft
  deriving DecidableEq, Repr

/-- Aufbewahrungsdauer in Jahren nach Abs 4 lit a und b. -/
def Bereich.jahre : Bereich → Nat
  | .hoheit => 10
  | .privatwirtschaft => 30

/-- § 36 Abs 4: Bis zu welchem Tag sind Daten aufzubewahren, beurteilt am Tag `am`? `letzteBearbeitung` ist der Tag der letzten inhaltlichen Bearbeitung. `none`,
    wenn ein anderes Gesetz etwas anderes bestimmt (`anderesGesetz`), die Daten noch benötigt werden (`nochBenoetigt`) oder die Beurteilung
    vor dem 1. Jänner 2019 liegt (nicht abgeglichen).
    @key 20000562/p36@LTI40054396/abs4 -/
def aufbewahrenBis (am : Datum) (b : Bereich) (letzteBearbeitung : Datum) (anderesGesetz nochBenoetigt : Bool) : Option Datum :=
  if anderesGesetz || nochBenoetigt || Datum.lt am geltungsbeginn36 then none
  else some (Datum.plusMonate letzteBearbeitung (b.jahre * 12))

/-- Ausgewiesen: Letzte Bearbeitung am 15. März 2026: Hoheit bis 15. März 2036, Privatwirtschaft bis 15. März 2056; noch benötigte Daten und
    ein Sondergesetz haben keine Frist aus Abs 4. -/
example : aufbewahrenBis ⟨2026, 12, 31⟩ .hoheit ⟨2026, 3, 15⟩ false false = some ⟨2036, 3, 15⟩ ∧
    aufbewahrenBis ⟨2026, 12, 31⟩ .privatwirtschaft ⟨2026, 3, 15⟩ false false = some ⟨2056, 3, 15⟩ ∧
    aufbewahrenBis ⟨2026, 12, 31⟩ .hoheit ⟨2026, 3, 15⟩ true false = none ∧ aufbewahrenBis ⟨2026, 12, 31⟩ .hoheit ⟨2026, 3, 15⟩ false true = none ∧
    aufbewahrenBis ⟨2018, 12, 31⟩ .hoheit ⟨2018, 6, 1⟩ false false = none ∧
    aufbewahrenBis ⟨2026, 12, 31⟩ .hoheit ⟨2018, 6, 1⟩ false false = some ⟨2028, 6, 1⟩ := by decide

/-- Ausgewiesen (entfaltet die Definition): Die Privatwirtschaftsverwaltung bewahrt länger auf als die Hoheitsverwaltung. -/
theorem privatwirtschaft_laenger : Bereich.hoheit.jahre * 3 = Bereich.privatwirtschaft.jahre := rfl

/-- Ausgewiesen: Dreißig ist dreimal zehn. -/
example : Bereich.hoheit.jahre * 3 = 30 := privatwirtschaft_laenger

/-- Datenarten nach § 36 Abs 7 und 8. -/
inductive Datenart where
  | identifikation
  | erreichbarkeit
  /-- Andere Daten, etwa nach den Listen in Abs 3. -/
  | weitere
  deriving DecidableEq, Repr

/-- Empfänger und Zweck nach § 36 Abs 5. -/
inductive Empfaenger where
  /-- Zuständiges Organ der Personalvertretung, für die Anhörungsrechte. -/
  | personalvertretung
  /-- Ausbildungseinrichtung: Die Person soll Sicherheitsvertrauensperson (§§ 30, 31) oder Erst-Helfer (§ 32) werden oder ist es;
      an dieser Einrichtung ist die Ausbildung bzw. Unterweisung zu absolvieren; die Übermittlung dient diesem Zweck. -/
  | ausbildungseinrichtung (kandidatSvpOderErstHelfer dortZuAbsolvieren zumZweckDerAusbildung : Bool)
  | sonstige
  deriving DecidableEq, Repr

/-- Ergebnis der Übermittlungsfrage. -/
inductive Uebermittlung where
  | erlaubt
  /-- Abs 5 erlaubt es nicht; andere Grundlagen sind nicht geprüft. -/
  | nichtGeregelt
  | offen
  deriving DecidableEq, Repr

/-- § 36 Abs 5: Darf die Bildungsdirektion die Daten übermitteln? `erforderlich`: zum jeweiligen Zweck erforderlich (Personalvertretung).
    Vor dem 1. Jänner 2019 `offen`.
    @key 20000562/p36@LTI40054396/abs5 -/
def darfUebermitteln (am : Datum) (e : Empfaenger) (d : Datenart) (erforderlich : Wertung) : Uebermittlung :=
  if Datum.lt am geltungsbeginn36 then .offen
  else
    match e with
    | .personalvertretung =>
      match erforderlich with
      | .ja => .erlaubt
      | .nein => .nichtGeregelt
      | .offen => .offen
    | .ausbildungseinrichtung k o z => if k && o && z && d == .identifikation then .erlaubt else .nichtGeregelt
    | .sonstige => .nichtGeregelt

/-- Ausgewiesen: An die Personalvertretung nur die erforderlichen Daten; an die Ausbildungseinrichtung Identifikationsdaten der Kandidaten, nicht
    die Adresse; an andere nicht. -/
example : darfUebermitteln ⟨2026, 1, 1⟩ .personalvertretung .weitere .ja = .erlaubt ∧
    darfUebermitteln ⟨2026, 1, 1⟩ .personalvertretung .identifikation .nein = .nichtGeregelt ∧
    darfUebermitteln ⟨2026, 1, 1⟩ (.ausbildungseinrichtung true true true) .identifikation .nein = .erlaubt ∧
    darfUebermitteln ⟨2026, 1, 1⟩ (.ausbildungseinrichtung true true true) .erreichbarkeit .ja = .nichtGeregelt ∧
    darfUebermitteln ⟨2026, 1, 1⟩ (.ausbildungseinrichtung false true true) .identifikation .ja = .nichtGeregelt ∧
    darfUebermitteln ⟨2026, 1, 1⟩ .sonstige .identifikation .ja = .nichtGeregelt ∧
    darfUebermitteln ⟨2018, 1, 1⟩ .sonstige .identifikation .ja = .offen := by decide

/-- An die Ausbildungseinrichtung gehen nur Identifikationsdaten der genannten Personen, nur an die Einrichtung, an der die Ausbildung zu
    absolvieren ist, und nur zu diesem Zweck. -/
theorem ausbildungseinrichtung_nur_identifikation (am : Datum) (k o z : Bool) (d : Datenart) (e : Wertung)
    (h : darfUebermitteln am (.ausbildungseinrichtung k o z) d e = .erlaubt) : d = .identifikation ∧ k = true ∧ o = true ∧ z = true := by
  unfold darfUebermitteln at h
  split at h
  · cases h
  · simp only at h
    split at h
    · rename_i hk
      simp at hk
      exact ⟨hk.2, hk.1.1.1, hk.1.1.2, hk.1.2⟩
    · cases h

/-- Ausgewiesen: Der Satz an einem erlaubten Fall. -/
example : Datenart.identifikation = .identifikation ∧ true = true ∧ true = true ∧ true = true :=
  ausbildungseinrichtung_nur_identifikation ⟨2026, 1, 1⟩ true true true .identifikation .ja (by decide)

/-- Ausgewiesen: Eine andere Einrichtung oder ein anderer Zweck ist von Abs 5 nicht gedeckt. -/
example : darfUebermitteln ⟨2026, 1, 1⟩ (.ausbildungseinrichtung true false true) .identifikation .ja = .nichtGeregelt ∧
    darfUebermitteln ⟨2026, 1, 1⟩ (.ausbildungseinrichtung true true false) .identifikation .ja = .nichtGeregelt := by decide

/-! Stellen ohne eigenes Modell:

@nicht-modelliert 20000562/p36@LTI40054396/abs1: Verantwortliche nach der DSGVO.
@nicht-modelliert 20000562/p36@LTI40054396/abs2: Ermächtigung zu Identifikations- und Erreichbarkeitsdaten aller, soweit erforderlich.
@nicht-modelliert 20000562/p36@LTI40054396/abs3: Listen der je Funktion verarbeitbaren Daten (Katalog).
@nicht-modelliert 20000562/p36@LTI40054396/abs6: Übermittlung durch die Personalvertretung.
@nicht-modelliert 20000562/p36@LTI40054396/abs7-8: Begriffe (Identifikations- und Erreichbarkeitsdaten), in `Datenart` genannt.
-/

end AustrianLawLean.TirLDHG

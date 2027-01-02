import AustrianLawLean.Grundlagen.Wertung

/-!
# Ärztegesetz 1998: Dokumentation – Verdacht, Preisinformation, Übermittlung, Nachfolge (§ 51)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Ärztegesetz 1998 (ÄrzteG 1998, Gesetzesnummer `10011138`):
§ 51 (`NOR40279710`, in Kraft seit 30. Juli 2026). Kopie, Aufbewahrungsdauer und Beweislast stehen in
`AerzteG.Dokumentation`.

Zitate:
* **§ 51 Abs 1b ÄrzteG** (Auszug): „eine klare Preisinformation über die von ihm zu erbringende ärztliche Leistung zur
  Verfügung zu stellen, sofern nicht eine direkte Abrechnung mit einem inländischen Träger der Sozialversicherung oder der
  Krankenfürsorge erfolgt.“
* **§ 51 Abs 4 ÄrzteG** (Auszug): „Er darf sie nur mit Einwilligung des betroffenen Patienten zur Erbringung ärztlicher
  Leistungen verwenden.“

## Rechtsprechung

OGH zu § 51 siehe `AerzteG.Dokumentation`.

* **VwGH Ro 2019/04/0221** (`ECLI:AT:VWGH:2022:RO2019040221.J07`): »§ 51 Abs. 4 ÄrzteG 1998 bezeichnet mit dem Begriff des
  Ordinationsstättennachfolgers diejenige Person, die als ärztlicher Nachfolger in derselben Ordinationsstätte seines
  Vorgängers praktiziert.« Dazu (`.J08`): Die Übernahme durch ihn ist »subsidiär zu der des Kassenplanstellennachfolgers«.
  Passt zu `verwahrer`.

## Annahmen

* Die Nachfolge hat die Rangfolge: Kassenplanstellennachfolger vor Ordinationsstättennachfolger (Wortlaut „sofern ein
  solcher nicht gegeben ist“).
* „Gleiches gilt für die Tätigkeit als Wohnsitzarzt“ wird auf Abs 4 Satz 3 bezogen: Der Wohnsitzarzt bewahrt selbst auf.

## Nicht modelliert

Die Diagnosenklassifikation, das Datenschutzrecht und die Höhe des Kostenersatzes.

Keine Rechtsauskunft. Siehe README.

* `@nicht-modelliert 10011138/p51/abs1a: Klassifikation nach dem Bundesgesetz über die Dokumentation im Gesundheitswesen (Verordnung)`
-/

-- Modultabelle: § 51 ÄrzteG (Verdachtsaufzeichnung, EU-Preisinformation, Übermittlung, Nachfolge) | `aerzteg_preisinformation_nur_ohne_direktverrechnung`, `aerzteg_dokumentation_geht_an_kassennachfolger`, `aerzteg_kein_nachfolger_bleibt_beim_inhaber`

namespace AustrianLawLean.AerzteG.Aufzeichnungen

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- @key 10011138/p51/abs1/satz2
    § 51 Abs 1: Bei Verdacht nach § 54 Abs 4 sind die Wahrnehmungen aufzuzeichnen. -/
def verdachtAufzuzeichnen (verdachtNach54Abs4 : Bool) : Wertung := if verdachtNach54Abs4 then .ja else .offen

/-- @key 10011138/p51/abs1b/satz1
    § 51 Abs 1b: Patienten aus EU-Mitgliedstaaten bekommen eine Preisinformation, außer die Leistung wird direkt mit einem
    inländischen Träger der Sozialversicherung oder Krankenfürsorge abgerechnet. Für andere sagt die Stelle nichts. -/
def preisinformationGeschuldet (ausEuMitgliedstaat direktverrechnung : Bool) : Wertung :=
  if !ausEuMitgliedstaat then .offen else Wertung.ofBool (!direktverrechnung)

/-- @key 10011138/p51/abs1b/satz2, 10011138/p51/abs1b/satz3
    § 51 Abs 1b: Nach der Leistung eine Rechnung, objektiv und nicht diskriminierend (Sätze 2 und 3 stehen beim Personenkreis
    des Satzes 1). -/
def rechnungGeschuldet (ausEuMitgliedstaat leistungErbracht : Bool) : Wertung :=
  if ausEuMitgliedstaat && leistungErbracht then .ja else .offen

/-- Der Empfänger der Daten (§ 51 Abs 2). -/
inductive Empfaenger where
  /-- Sozialversicherung oder Krankenfürsorge; `wesentlich`: wesentliche Voraussetzung für deren Aufgaben. -/
  | traeger (wesentlich : Bool)
  /-- Andere behandelnde Ärzte oder Einrichtungen; `inBehandlung`, `einwilligung`. -/
  | behandler (inBehandlung einwilligung : Bool)
  /-- Sonst. -/
  | andere
  deriving DecidableEq, Repr

/-- @key 10011138/p51/abs2/satz1, 10011138/p51/abs2/z1-2, 10011138/p51/abs2/s1
    § 51 Abs 2: Übermittlung an Träger, soweit wesentlich, und an Behandelnde mit Einwilligung. Sonst gibt diese Stelle
    keine Erlaubnis; ob eine andere besteht, sagen § 54 Abs 2 (etwa Entbindung, Schutz höherwertiger Interessen) und das
    Datenschutzrecht (offen). Ohne solche Grundlage gilt die Verschwiegenheit, `AerzteG.Verschwiegenheit`. -/
def uebermittlungErlaubt : Empfaenger → Wertung
  | .traeger w => if w then .ja else .offen
  | .behandler b e => if b && e then .ja else .offen
  | .andere => .offen

/-- Wer die Dokumentation aufbewahrt (§ 51 Abs 4 und 5). -/
inductive Verwahrer where
  /-- Kassenplanstellennachfolger. -/
  | kassenNachfolger
  /-- Ordinationsstättennachfolger: wer als Arzt in denselben Räumen weiterarbeitet. -/
  | ordinationsNachfolger
  /-- Bisheriger Inhaber (Auflösung ohne Nachfolger) oder Wohnsitzarzt selbst. -/
  | bisheriger
  /-- Amt der Landesregierung oder von ihm benannte Stelle; Erbe übermittelt. -/
  | amtDerLandesregierung
  deriving DecidableEq, Repr

/-- @key 10011138/p51/abs4/satz1, 10011138/p51/abs4/satz3, 10011138/p51/abs4/satz4, 10011138/p51/abs5/satz1
    § 51 Abs 4 und 5: Wer übernimmt die Dokumentation? Nach dem Tod eines Inhabers oder Wohnsitzarztes ohne Nachfolger geht
    sie über den Erben an das Amt. Lebt der Wohnsitzarzt, bewahrt er selbst auf wie der bisherige Inhaber (Abs 4 Satz 4). -/
def verwahrer (kassenNachfolger ordinationsNachfolger verstorben : Bool) : Verwahrer :=
  if kassenNachfolger then .kassenNachfolger
  else if ordinationsNachfolger then .ordinationsNachfolger
  else if verstorben then .amtDerLandesregierung
  else .bisheriger

/-- @key 10011138/p51/abs4/satz2
    § 51 Abs 4: Der Nachfolger darf die Dokumentation nur mit Einwilligung des Patienten für ärztliche Leistungen
    verwenden; mit Einwilligung sagt die Stelle nichts weiter (offen). -/
def nachfolgerDarfVerwenden (einwilligungPatient : Bool) : Wertung := if einwilligungPatient then .offen else .nein

/-- @key 10011138/p51/abs5/satz2
    § 51 Abs 5: Elektronische Dokumentation, die nicht weitergeführt wird (insbesondere nach Fristablauf), ist
    unwiederbringlich zu löschen, allenfalls nach Sicherung auf Datenträgern. -/
def zuLoeschen (automationsunterstuetzt nichtWeitergefuehrt : Bool) : Wertung :=
  if automationsunterstuetzt && nichtWeitergefuehrt then .ja else .offen

/-! ## Befunde -/

/-- Die Preisinformation braucht es nur ohne Direktverrechnung. -/
theorem aerzteg_preisinformation_nur_ohne_direktverrechnung :
    preisinformationGeschuldet true false = .ja ∧ preisinformationGeschuldet true true = .nein ∧
    preisinformationGeschuldet false false = .offen := by
  decide

/-- Kassennachfolger vor Ordinationsnachfolger. -/
theorem aerzteg_dokumentation_geht_an_kassennachfolger :
    verwahrer true true false = .kassenNachfolger ∧ verwahrer false true true = .ordinationsNachfolger ∧
    verwahrer true false true = .kassenNachfolger := by
  decide

/-- Ohne Nachfolger bewahrt der bisherige Inhaber selbst; nach dem Tod geht die Dokumentation an das Amt. -/
theorem aerzteg_kein_nachfolger_bleibt_beim_inhaber :
    verwahrer false false false = .bisheriger ∧ verwahrer false false true = .amtDerLandesregierung := by
  decide

example :
    verdachtAufzuzeichnen true = .ja ∧ verdachtAufzuzeichnen false = .offen ∧
    rechnungGeschuldet true true = .ja ∧ rechnungGeschuldet true false = .offen ∧ rechnungGeschuldet false true = .offen ∧
    uebermittlungErlaubt (.traeger true) = .ja ∧ uebermittlungErlaubt (.traeger false) = .offen ∧
    uebermittlungErlaubt (.behandler true true) = .ja ∧ uebermittlungErlaubt (.behandler true false) = .offen ∧
    uebermittlungErlaubt (.behandler false true) = .offen ∧ uebermittlungErlaubt .andere = .offen ∧
    nachfolgerDarfVerwenden true = .offen ∧ nachfolgerDarfVerwenden false = .nein ∧
    zuLoeschen true true = .ja ∧ zuLoeschen true false = .offen ∧ zuLoeschen false true = .offen := by
  decide

end AustrianLawLean.AerzteG.Aufzeichnungen

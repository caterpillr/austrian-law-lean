import AustrianLawLean.Grundlagen.Bienenfrist

/-!
# Burgenländisches Bienenzuchtgesetz (BgldBZG): Bienenwanderung, Anmeldung und Untersagung (§ 8, § 10, § 11, § 12, § 14, § 15)

Fassung: RIS, Landesrecht Burgenland, Fassung vom 25. Dezember 2026, CC BY 4.0. Bienenzuchtgesetz (Gesetzesnummer
`10000056`, LGBl.Nr. 14/1965). Dokumentnummern: § 8 `LBG12000899`, § 10 `LBG12000901`, § 11 `LBG12000902`,
§ 12 `LBG12000903`, § 14 `LBG12000905`, § 15 `LBG12000906`.

Zitate (wörtlich, Fassung vom 25. Dezember 2026):
* **§ 11 Abs 1 Satz 2:** „Die Bescheinigung über die Seuchenfreiheit ist vom zuständigen Amtstierarzt unter Zuziehung eines
  Sachverständigen in der Bienenzucht auszustellen und darf nicht älter als 9 Monate sein; sie gilt nur für das
  Ausstellungsjahr.“
* **§ 11 Abs 2:** „Die Zuwanderung darf nur untersagt werden, wenn a) die nach Abs. 1 vorgeschriebene Bescheinigung der
  Seuchenfreiheit nicht vorliegt oder den angeführten Bedingungen nicht entspricht, b) der Verfügungsberechtigte der
  Aufstellung nicht zustimmt, c) die gemäß § 12 geforderte Haftpflichtversicherung vom Wanderimker nicht abgeschlossen wurde.“
* **§ 11 Abs 3:** „Eine Untersagung ist binnen 8 Tagen nach Anmeldung der Partei zuzustellen, andernfalls die Partei das Recht
  hat, Wandervölker aufzustellen.“
* **§ 15 Abs 1 Satz 1:** „Wanderimker, welche unter Umgehung der Bestimmungen dieses Gesetzes Bienenstände aufgestellt haben,
  sind unbeschadet ihrer allfälligen Bestrafung gem. § 19 auf Antrag eines Ortsimkers oder des örtlichen Bienenzuchtvereines
  vom Bürgermeister sogleich aufzufordern, den Stand binnen einer Woche nach Zustellung der Aufforderung zu entfernen.“

## Rechtsprechung

Abgefragt am 25. Dezember 2026 im RIS (Suchworte ‚Bienenzucht‘, ‚Bienenwanderung‘, ‚Wanderbienenstand‘, ‚Belegstelle‘;
Vwgh, Lvwg, Justiz, Vfgh): zu §§ 8 bis 15 nichts gefunden. Die VwGH-Suche ‚Belegstelle‘ findet 12. 12. 2002, 2002/07/0109, zu den
§§ 16 und 17 (siehe `BgldBZG/Zucht.lean`). Beim LVwG zusätzlich im Entscheidungstext (25. Dezember 2026, alle Treffer angesehen) nach ‚Bienenstand‘, ‚Bienenzucht‘, ‚Bienenzuchtgesetz‘, ‚Bienenhaltung‘, ‚Bienenwanderung‘, ‚Wanderbienenstand‘, ‚Heimbienenstand‘ und ‚Belegstelle‘: zum Burgenländischen
Bienenzuchtgesetz nichts gefunden.

**Annahmen (Lesarten):** (1) Das Alter der Bescheinigung wird am Tag der Anmeldung gemessen; ‚nicht älter als 9 Monate‘
heißt bis einschließlich desselben Tages neun Monate später. (2) ‚Ausstellungsjahr‘ ist das Kalenderjahr der Ausstellung und
gilt für die Aufstellung. (3) Die Frist von 8 Tagen ist eine Höchstfrist der Behörde; ob ihr Ende auf einem freien Tag rückt,
ist offen. (4) § 15 gilt nur für Stände, die unter Umgehung des Gesetzes aufgestellt sind; das Wegbringen durch den Verein ist
nicht Teil der Rechnung. (5) `rechtAusFristablauf` setzt eine Anmeldung mit den Nachweisen des § 11 Abs 1 voraus; ob auch eine
mangelhafte Anmeldung die Frist auslöst, sagt Abs 3 nicht.

## Geltungsbeginn

§§ 8, 10, 11, 12, 14 und 15 gelten seit 18. März 1965. Für frühere Tage liefern die Rechnungen `none`. Fristrechnungen antworten erst für Tage ab 2000 (`Grundlagen.Bienenfrist`),
auch wenn die Bestimmung länger gilt.

## Nicht modelliert

§ 6 (Transport), § 10 Abs 2 (15 m, in `BgldBZG.Bienenstand`), § 15 Abs 2 (Durchführung auf Kosten des Zuwanderers) und
das Verfahren vor dem Bürgermeister (Reihenfolge der Anmeldungen, § 11 Abs 1 letzter Satz).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 8, 11, 12, 14, 15 Bgld. Bienenzuchtgesetz | `bgld_untersagung_gruende`, `bgld_recht_nach_acht_tagen`

namespace AustrianLawLean.BgldBZG.Wanderung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Datum
open AustrianLawLean.Grundlagen.Bienenfrist
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Geltungsbeginn der §§ 8, 10, 11, 12, 14, 15. -/
def geltungsbeginn : Datum := ⟨1965, 3, 18⟩

/-- Die Anmeldung zur Zuwanderung. `bescheinigung`: Ausstellungstag der Bescheinigung der Seuchenfreiheit, `none`, wenn sie
fehlt oder sonst den Bedingungen nicht entspricht; `zustimmung`: der Verfügungsberechtigte stimmt der Aufstellung zu (§ 10
Abs 1); `versichert`: Haftpflichtversicherung nach § 12; `meldung`, `aufstellung`: Tage der Anmeldung und der geplanten
Aufstellung. -/
structure Anmeldung where
  meldung : Datum
  aufstellung : Datum
  bescheinigung : Option Datum
  zustimmung : Bool
  versichert : Bool

/-- § 11 Abs 1 Satz 2: Die Bescheinigung entspricht den Bedingungen: höchstens 9 Monate alt und im Jahr der Aufstellung
ausgestellt. -/
def bescheinigungTaugt (ausgestellt meldung aufstellung : Datum) : Bool :=
  le ausgestellt meldung && le meldung (plusMonate ausgestellt 9) && ausgestellt.jahr == aufstellung.jahr

/-- Die Gründe des § 11 Abs 2. -/
inductive Grund where
  | bescheinigung
  | zustimmung
  | versicherung
  deriving DecidableEq, Repr

/-- § 11 Abs 2: die Gründe, aus denen die Zuwanderung untersagt werden darf (die Liste ist abschließend: „nur“). -/
def gruende (a : Anmeldung) : List Grund :=
  (if (match a.bescheinigung with
      | some d => bescheinigungTaugt d a.meldung a.aufstellung
      | none => false) then [] else [.bescheinigung])
    ++ (if a.zustimmung then [] else [.zustimmung])
    ++ (if a.versichert then [] else [.versicherung])

/-- § 11 Abs 2: Darf die Zuwanderung untersagt werden? `none` vor dem 18. März 1965. -/
def untersagbar (a : Anmeldung) : Option Bool :=
  if le geltungsbeginn a.meldung then some (!(gruende a).isEmpty) else none

/-- § 11 Abs 3: Ist die Zustellung der Untersagung am Tag `zustellung` noch innerhalb von 8 Tagen nach der Anmeldung? -/
def untersagungRechtzeitig (meldung zustellung : Datum) : Option Wertung :=
  if le geltungsbeginn meldung && le meldung zustellung then bisW (plusTage meldung 8) zustellung else none

/-- § 11 Abs 3 und § 17 Abs 2: Darf die Partei die Wandervölker aufstellen, weil keine Untersagung rechtzeitig zugestellt wurde?
`anmeldungNachAbs1`: schriftlich, mit Seuchenbescheinigung und Zustimmung angemeldet (§ 11 Abs 1); sonst ist nicht gesagt,
ob die Frist läuft (`offen`). `imSchutzgebiet`: Der Platz liegt im Schutzgebiet einer anerkannten Belegstelle; dort sind neue
Wanderungen unzulässig (§ 17 Abs 2), der Fristablauf hilft nicht (`nein`). `zustellung = none`: bis heute keine Untersagung
(nach Ablauf der Frist). Für die Zeit vor Ablauf sagt Abs 3 nichts. -/
def rechtAusFristablauf (anmeldungNachAbs1 imSchutzgebiet : Bool) (meldung heute : Datum) (zustellung : Option Datum) :
    Option Wertung :=
  let frist := match zustellung with
    | some z => (untersagungRechtzeitig meldung z).map Wertung.nicht
    | none => (untersagungRechtzeitig meldung heute).map Wertung.nicht
  frist.map fun f => if imSchutzgebiet then .nein else if anmeldungNachAbs1 then f else .offen

/-- § 15 Abs 1: Die Frist zum Entfernen endet eine Woche nach Zustellung der Aufforderung; `ja` heißt: Die Entfernung am
Tag `entfernt` ist rechtzeitig. -/
def entfernungRechtzeitig (zustellung entfernt : Datum) : Option Wertung :=
  if le geltungsbeginn zustellung then bisW (plusTage zustellung 7) entfernt else none

/-- § 14 Abs 2: Auf dem Wanderbienenstand sind Name und Wohnort deutlich zu verzeichnen. `true`: erfüllt. -/
def standBezeichnet (name wohnort : Bool) : Bool := name && wohnort

/-- § 8, § 10 Abs 1, § 12: Wandern darf nur, wer die Seuchenfreiheit der Wandervölker, die Zustimmung des
Verfügungsberechtigten und die Versicherung hat. Ob damit alles erfüllt ist (Abstände, Anmeldung), prüft die Rechnung nicht. -/
def wanderungGehindert (seuchenfrei zustimmung versichert : Bool) : Bool := !seuchenfrei || !zustimmung || !versichert

/-- Musterfall: Anmeldung am 3. Mai 2027, Bescheinigung vom 10. April 2027, Zustimmung und Versicherung. -/
def musterAnmeldung : Anmeldung := ⟨⟨2027, 5, 3⟩, ⟨2027, 5, 20⟩, some ⟨2027, 4, 10⟩, true, true⟩

/-- § 11 Abs 2: Ohne Mangel kein Untersagungsgrund; jeder der drei Mängel für sich genügt. -/
theorem bgld_untersagung_gruende :
    untersagbar musterAnmeldung = some false ∧
    gruende { musterAnmeldung with zustimmung := false } = [.zustimmung] ∧
    gruende { musterAnmeldung with versichert := false } = [.versicherung] ∧
    gruende { musterAnmeldung with bescheinigung := none } = [.bescheinigung] ∧
    untersagbar { musterAnmeldung with bescheinigung := none, zustimmung := false } = some true := by decide +kernel

/-- § 11 Abs 1 Satz 2: Neun Monate zählen einschließlich desselben Tages; eine Bescheinigung aus dem Vorjahr gilt nicht, auch
wenn sie jünger als neun Monate ist. -/
theorem bgld_bescheinigung_alter :
    bescheinigungTaugt ⟨2027, 2, 10⟩ ⟨2027, 11, 10⟩ ⟨2027, 11, 20⟩ = true ∧
    bescheinigungTaugt ⟨2027, 2, 10⟩ ⟨2027, 11, 11⟩ ⟨2027, 11, 20⟩ = false ∧
    -- Lesart: gemessen am Tag der Anmeldung; am Tag der Aufstellung wäre die Bescheinigung hier älter als 9 Monate.
    bescheinigungTaugt ⟨2027, 2, 10⟩ ⟨2027, 11, 3⟩ ⟨2027, 12, 20⟩ = true ∧
    le ⟨2027, 12, 20⟩ (plusMonate ⟨2027, 2, 10⟩ 9) = false ∧
    bescheinigungTaugt ⟨2026, 12, 20⟩ ⟨2027, 1, 10⟩ ⟨2027, 1, 20⟩ = false := by decide +kernel

/-- § 11 Abs 3: Zustellung am achten Tag (Dienstag, 11. Mai 2027) rechtzeitig, am neunten nicht; ohne Untersagung entsteht das
Recht erst danach. -/
theorem bgld_recht_nach_acht_tagen :
    untersagungRechtzeitig ⟨2027, 5, 3⟩ ⟨2027, 5, 11⟩ = some .ja ∧
    untersagungRechtzeitig ⟨2027, 5, 3⟩ ⟨2027, 5, 12⟩ = some .nein ∧
    rechtAusFristablauf true false ⟨2027, 5, 3⟩ ⟨2027, 5, 12⟩ none = some .ja ∧
    rechtAusFristablauf true false ⟨2027, 5, 3⟩ ⟨2027, 5, 11⟩ none = some .nein ∧
    rechtAusFristablauf false false ⟨2027, 5, 3⟩ ⟨2027, 5, 12⟩ none = some .offen ∧
    rechtAusFristablauf true true ⟨2027, 5, 3⟩ ⟨2027, 5, 12⟩ none = some .nein ∧
    untersagungRechtzeitig ⟨1964, 5, 3⟩ ⟨1964, 5, 4⟩ = none := by decide +kernel
example : rechtAusFristablauf true false ⟨2027, 5, 3⟩ ⟨2027, 5, 20⟩ (some ⟨2027, 5, 5⟩) = some .nein ∧
    rechtAusFristablauf true false ⟨2027, 5, 3⟩ ⟨2027, 5, 20⟩ (some ⟨2027, 5, 15⟩) = some .ja := by decide +kernel

/-- § 11 Abs 3: Fällt der achte Tag auf einen Sonntag (Anmeldung am 8. Mai 2027, Ende 16. Mai 2027), ist eine Zustellung am
Dienstag, 18. Mai (nach dem Pfingstmontag) offen (der Wortlaut sagt nicht, ob die Frist rückt). -/
theorem bgld_untersagung_sonntag :
    untersagungRechtzeitig ⟨2027, 5, 8⟩ ⟨2027, 5, 16⟩ = some .ja ∧
    untersagungRechtzeitig ⟨2027, 5, 8⟩ ⟨2027, 5, 18⟩ = some .offen := by decide +kernel

/-- § 15 Abs 1: eine Woche ab Zustellung. -/
theorem bgld_entfernung_woche :
    entfernungRechtzeitig ⟨2027, 6, 2⟩ ⟨2027, 6, 9⟩ = some .ja ∧
    entfernungRechtzeitig ⟨2027, 6, 2⟩ ⟨2027, 6, 10⟩ = some .nein := by decide +kernel

/-- § 8, § 10 Abs 1, § 12: Jeder fehlende Punkt hindert die Wanderung; § 14 Abs 2 verlangt beide Angaben. -/
theorem bgld_wanderung_hindernisse :
    wanderungGehindert true true true = false ∧ wanderungGehindert false true true = true ∧
    wanderungGehindert true false true = true ∧ wanderungGehindert true true false = true ∧
    standBezeichnet true true = true ∧ standBezeichnet true false = false ∧ standBezeichnet false true = false := by decide

end AustrianLawLean.BgldBZG.Wanderung

import AustrianLawLean.Jugendschutz

/-!
# Verkauf von Tabak an Jugendliche (§ 2b, § 14 Abs 1 Z 7 TNRSG)

Fassung: RIS, geltende Fassung am 4. Dezember 2026, CC BY 4.0. Tabak- und Nichtraucherinnen- bzw.
Nichtraucherschutzgesetz (Gesetzesnummer 10010907): § 1 (`NOR40279770`), § 2b (`NOR40279792`),
§ 14 (`NOR40279787`).

Zitate:
* **§ 2b TNRSG:** „Der Verkauf von Tabakerzeugnissen gemäß § 1 Z 1 sowie von verwandten Erzeugnissen
  gemäß § 1 Z 1e an Personen, die das 18. Lebensjahr noch nicht vollendet haben, ist verboten.“
* **§ 1 Z 1e TNRSG:** „verwandtes Erzeugnis“ ist „jedes neuartige Tabakerzeugnis, pflanzliche
  Raucherzeugnis, die elektronische Zigarette und deren Liquids, jeder Nachfüllbehälter, jedes
  tabakfreie Nikotinerzeugnis sowie tabakfreie Nikotinersatzerzeugnis“.
* **§ 14 Abs 1 Z 7 TNRSG** (Einleitung und Strafsatz gekürzt): „Wer […] 7. gegen das Verkaufsverbot an
  Jugendliche gemäß § 2b verstößt, […] begeht, sofern die Tat nicht nach anderen
  Verwaltungsbestimmungen mit strengerer Strafe bedroht ist, eine Verwaltungsübertretung und ist mit
  Geldstrafe bis zu 7 500 Euro, im Wiederholungsfall bis zu 15 000 Euro zu bestrafen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "TNRSG §12"` und `"TNRSG §12 Abs1 Z4"` beim Vwgh (siehe
`TNRSG.Rauchverbot`). Zu § 2b TNRSG kam kein eigener Rechtssatz aus dieser Abfrage; nicht
gesondert abgefragt.

## Befunde

* **Alle Länder und der Bund stimmen bei 18 überein (`laender_stimmen_mit_bund_ueberein`):** Für jedes
  Bundesland und jedes Alter unter 18 ist die Abgabe von Tabak und E-Zigaretten an einem allgemein
  zugänglichen Ort im Modell von `Jugendschutz` verboten; ab 18 ist sie dort erlaubt. Die Grenze
  des Bundes (`verkaufVerboten`) ist dieselbe.
* **Der Bund ist beim Ort strenger (`bund_strenger_beim_ort`):** § 2b gilt unabhängig vom Ort; die
  Landesgesetze verbieten die Abgabe an unter 18-Jährige nur an öffentlichen Orten (Modell:
  Privatwohnung in Wien: Abgabe nach `Jugendschutz` nicht verboten, der Verkauf nach § 2b schon).
  „Abgabe“ im Landesrecht umfasst auch das Verschenken, § 2b nur den Verkauf.
* **Das Verkaufsverbot knüpft an das vollendete Lebensjahr (`verkauf_genau_unter_18`):** 17 ist
  verboten, 18 nicht.
* **Keine Strafe ohne Verstoß, und höhere bei Wiederholung (`strafe_wiederholung_hoeher`):** Das
  Modell gibt den Strafrahmen nur bei einem Verkauf an unter 18-Jährige und nur ohne strengere
  Strafe nach anderen Verwaltungsbestimmungen.

**Annahmen:** (1) Alter in vollendeten Lebensjahren. (2) Ob ein Erzeugnis ein Tabakerzeugnis oder
verwandtes Erzeugnis ist (Wasserpfeife als Gerät, Feuerzeug, Zubehör: `sonstigeWare`), ist
Parameter. (3) Beträge in Cent.

## Nicht modelliert

* Wer „verkauft“ (Trafik, Automat, Versandhandel nach § 2a), Altersnachweis, Testkäufe, Pflichten der
  Verkäufer bei Zweifeln, Strafen der Jugendlichen selbst (Landesrecht, siehe `Jugendschutz`).
* Alle anderen Strafbestimmungen des § 14 Abs 1 (Meldepflichten, Werbung, Erscheinungsbild),
  Einziehung (§ 14 Abs 2), Kostentragung (Abs 3).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1 Z 1e, 2b, 14 Abs 1 Z 7 TNRSG | `laender_stimmen_mit_bund_ueberein`, `bund_strenger_beim_ort`, `verkauf_genau_unter_18`

namespace AustrianLawLean.TNRSG.Jugendliche

open Grundlagen

/-- Was verkauft wird. -/
inductive Ware where
  /-- Tabakerzeugnis nach § 1 Z 1 (auch Wasserpfeifentabak). -/
  | tabakerzeugnis
  /-- Verwandtes Erzeugnis nach § 1 Z 1e (E-Zigarette, Liquid, Nachfüllbehälter, Nikotinbeutel …). -/
  | verwandtesErzeugnis
  /-- Anderes (Feuerzeug, Papier, Wasserpfeife als Gerät): nicht von § 2b erfasst (Parameter). -/
  | sonstigeWare
  deriving DecidableEq, Repr

/-- § 2b TNRSG: Der Verkauf ist an Personen verboten, die das 18. Lebensjahr noch nicht vollendet
    haben (`alter` in vollendeten Lebensjahren). Nur für Tabakerzeugnisse und verwandte Erzeugnisse. -/
def verkaufVerboten (w : Ware) (alter : Nat) : Bool :=
  decide (w ≠ .sonstigeWare) && decide (alter < 18)

/-- Strafrahmen. -/
inductive Strafe where
  /-- Kein Verstoß gegen § 2b, nicht nach § 14 Abs 1 Z 7 strafbar (nicht: erlaubt). -/
  | nichtNachZ7
  /-- Verwaltungsübertretung: Geldstrafe bis zu diesem Betrag in Cent. -/
  | geldstrafeBisCent (cent : Nat)
  deriving DecidableEq, Repr

/-- § 14 Abs 1 Z 7: bis 7 500 Euro, im Wiederholungsfall bis 15 000 Euro (Cent), sofern die Tat nicht
    nach anderen Verwaltungsbestimmungen mit strengerer Strafe bedroht ist (`anderweitigStrenger`). -/
def strafe (w : Ware) (alter : Nat) (wiederholung anderweitigStrenger : Bool) : Strafe :=
  if verkaufVerboten w alter && !anderweitigStrenger then
    .geldstrafeBisCent (if wiederholung then 1500000 else 750000)
  else .nichtNachZ7

/-- Alle Länder. -/
def alleLaender : List Bundesland :=
  [.burgenland, .kaernten, .niederoesterreich, .oberoesterreich, .salzburg, .steiermark, .tirol,
   .vorarlberg, .wien]

/-- Jedes Land ist in `alleLaender`. -/
theorem alleLaender_vollstaendig (l : Bundesland) : l ∈ alleLaender := by
  cases l <;> decide

/-- Die Landesgesetze (Modell `Jugendschutz`, ohne Nikotinbeutel) verbieten die Abgabe von Tabak und E-Zigaretten an einem
    allgemein zugänglichen Ort an unter 18-Jährige und erlauben sie ab 18: genau die Grenze des § 2b. -/
theorem laender_stimmen_mit_bund_ueberein :
    alleLaender.all (fun l => (List.range 40).all fun a =>
      Jugendschutz.darfAbgeben l a .nikotin Ort.strasse == some (!verkaufVerboten .tabakerzeugnis a))
      = true := by
  decide

/-- Der Bund ist beim Ort strenger: In der Privatwohnung ist die Abgabe an eine 17-Jährige nach dem
    Wiener Jugendschutzgesetz (Modell) nicht verboten, der Verkauf nach § 2b TNRSG schon. -/
theorem bund_strenger_beim_ort :
    Jugendschutz.darfAbgeben .wien 17 .nikotin Ort.privat = some true ∧
    verkaufVerboten .tabakerzeugnis 17 = true := by
  decide

/-- Das Verkaufsverbot gilt genau unter 18 (für Tabakerzeugnisse und verwandte Erzeugnisse). -/
theorem verkauf_genau_unter_18 (w : Ware) (h : w ≠ .sonstigeWare) (alter : Nat) :
    verkaufVerboten w alter = true ↔ alter < 18 := by
  unfold verkaufVerboten
  simp [h]

/-- Der Strafrahmen im Wiederholungsfall ist nie niedriger. -/
theorem strafe_wiederholung_hoeher (w : Ware) (alter : Nat) (as : Bool) :
    (match strafe w alter false as, strafe w alter true as with
     | .geldstrafeBisCent a, .geldstrafeBisCent b => a ≤ b
     | .nichtNachZ7, .nichtNachZ7 => True
     | _, _ => False) := by
  unfold strafe
  cases verkaufVerboten w alter <;> cases as <;> simp

/-! ## Beispiele -/

/-- Alle Ausgänge von `strafe`: Verstoß erstmals, Wiederholung, 18 Jahre (kein Verstoß), sonstige
    Ware, strengere Strafe anderswo. -/
theorem beispiele_strafe :
    strafe .tabakerzeugnis 17 false false = .geldstrafeBisCent 750000 ∧
    strafe .verwandtesErzeugnis 15 true false = .geldstrafeBisCent 1500000 ∧
    strafe .tabakerzeugnis 18 false false = .nichtNachZ7 ∧
    strafe .sonstigeWare 12 false false = .nichtNachZ7 ∧
    strafe .tabakerzeugnis 17 false true = .nichtNachZ7 := by
  decide

end AustrianLawLean.TNRSG.Jugendliche

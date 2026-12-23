import AustrianLawLean.Grundlagen.Datum

/-!
# Tiroler Aufzugs- und Hebeanlagengesetz 2012: Prüfintervalle der regelmäßigen Überprüfung (§ 10 Abs 3)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Tiroler Landesrecht, Fassung vom 23. Dezember 2026 (Gesetzesnummer 20000528, „Aufzugs- und Hebeanlagengesetz 2012, Tiroler“,
StF LGBl. Nr. 153/2012). Dokumentnummern der zitierten Paragraphen: noch nicht ermittelt (CC BY 4.0).

Zitat (wörtlich, § 10 Abs 3):
* **§ 10 Abs 3**: „Aufzüge, Hebeeinrichtungen für Personen, Treppenschrägaufzüge, Hubtische für die Beförderung von Personen, Güteraufzüge
  sowie Fahrtreppen und Fahrsteige sind zumindest einmal jährlich zu überprüfen. Kleingüteraufzüge sind zumindest einmal alle zwei Jahre,
  wenn es sich jedoch um einen Kleingüteraufzug bis zu einer maximalen Nutzmasse von 100 kg handelt, zumindest alle drei Jahre, zu überprüfen.
  Die genannten Fristen dürfen höchstens um drei Monate überschritten werden, wobei der Stichtag für diese Überprüfung, der sich nach der
  Abnahmeprüfung richtet, unberührt bleibt.“
* **Verweis** (§ 8 Abs 2 und 3, Betriebskontrolle der Hebeanlagen): „Für die Prüfungsintervalle der Betriebskontrollen gilt § 7 der
  Hebeanlagen-Betriebsverordnung 2009.“ Dieser Verweis betrifft die Betriebskontrolle, nicht die regelmäßige Überprüfung nach § 10 Abs 3.

## Annahmen und Lesarten

1. **Lesart Stichtag.** Der Stichtag „richtet sich nach der Abnahmeprüfung“; das Modell nimmt ihn als Eingabe `faelligkeit`.
2. **Lesart Toleranz.** Wie bei den anderen Modulen dieses Pakets: rechtzeitig, wenn spätestens am Tag drei Monate nach dem Stichtag
   (`Datum.plusMonate`, Klemmregel). Der Wortlaut sagt nichts zu einem Toleranzende auf Wochenende oder Feiertag (offen, Parameter).
3. **Lesart „zumindest“.** Die Angabe „zumindest einmal jährlich“ wird als Höchstabstand von 12 Monaten ab Stichtag gelesen; das Modell
   zählt nicht nach Kalenderjahren.
4. **Kleingüteraufzug.** Die Nutzmasse ist eine Tatfrage und Eingabe.
5. **Betriebskontrolle.** Die Abstände nach § 8 Abs 3 (Betriebskontrolle) hängen an § 7 HBV 2009. Die Verordnung ist nicht gelesen; das
   Modell rechnet dafür nicht.

## Geltungsbeginn

Die Fassung vom 23. Dezember 2026 ist die geltende. Das Gesetz tritt mit dem Ablauf des Tages der Kundmachung in Kraft und tritt das
Tiroler Aufzugsgesetz 1998 außer Kraft (§ 24 Abs 1 und 2, Z. 466 f des RIS-Textes); das Kundmachungsdatum ist nicht gelesen (offen).
Übergangsbestimmungen (Z. 460 f): Aufzugsprüfer und Aufzugswärter nach altem Recht gelten als Hebeanlagenprüfer und Hebeanlagenwärter.
Ob für Altanlagen eigene Stichtage gelten, ist nicht geprüft (offen).

## Rechtsprechung

Abfrage im RIS (Lvwg, „Hebeanlagengesetz“): zwei Treffer des Landesverwaltungsgerichts Tirol (2018 und 2023), die das Gesetz zitieren;
nicht auf Prüfintervalle gelesen. Abfrage „Aufzugsprüfer“ (Lvwg, Vwgh, Justiz): Liste ohne Texte, keine Entscheidung zu § 10 Abs 3 gelesen.

## Befunde

* `intervall`: Die drei Gruppen des § 10 Abs 3 sind je Anlage eindeutig; die Nutzmasse trennt die beiden Kleingüter-Gruppen.
* `rechtzeitig`: Die Toleranz von drei Monaten gilt für alle Gruppen gleich.
* `naechsterStichtag`: Der Folgestichtag hängt nur am Stichtag ab.

## Nicht modelliert

* § 8 Abs 2 und 3 (Betriebskontrolle nach HBV 2009), § 8 Abs 4 und 5 (Befund, außerordentliche Überprüfung).
* § 10 Abs 1, 2, 4 und 5 (Hebeanlagenprüfer, Befund, Mängelfrist), § 10 Abs 2 (regelmäßige Betriebssicherheitsprüfung ohne Zahlenabstand).
* § 17 (Verordnungen über technische Erfordernisse) und die Sperre bei nicht fristgerechter Prüfung.
* Verwaltungsübertretungen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 10 Abs 3 Tiroler Aufzugs- und Hebeanlagengesetz 2012 (Intervalle, Toleranz, Stichtag) | `intervall`, `naechsterStichtag`

namespace AustrianLawLean.TirAufzHG.Pruefung

open AustrianLawLean.Grundlagen

/-- Anlagengruppen des § 10 Abs 3 (Wortlaut-Aufzählung). -/
inductive Anlage where
  /-- Aufzüge, Hebeeinrichtungen für Personen, Treppenschrägaufzüge, Hubtische für Personen, Güteraufzüge, Fahrtreppen und Fahrsteige. -/
  | aufzugOderHebeeinrichtung
  /-- Kleingüteraufzug mit mehr als 100 kg Nutzmasse. -/
  | kleinGueterUeber100kg
  /-- Kleingüteraufzug bis zu einer maximalen Nutzmasse von 100 kg. -/
  | kleinGueterBis100kg
  deriving DecidableEq, Repr

/-- Prüfintervall in Monaten nach § 10 Abs 3. -/
def intervall : Anlage → Nat
  | .aufzugOderHebeeinrichtung => 12
  | .kleinGueterUeber100kg => 24
  | .kleinGueterBis100kg => 36

/-- Überschreitung: höchstens drei Monate (§ 10 Abs 3, letzter Satz). -/
def toleranzMonate : Nat := 3

/-- Folgestichtag: vom Stichtag aus („der Stichtag … bleibt unberührt“). -/
def naechsterStichtag (faelligkeit : Datum) (anlage : Anlage) : Datum :=
  faelligkeit.plusMonate (intervall anlage)

/-- Eine Überprüfung am Tag `tag` ist rechtzeitig, wenn sie spätestens am Ende der Toleranz liegt (Lesart 2). -/
def rechtzeitig (faelligkeit tag : Datum) : Bool :=
  tag.le (faelligkeit.plusMonate toleranzMonate)

/-! ## Beispiele und Sätze -/

example : intervall .aufzugOderHebeeinrichtung = 12 := by decide
example : intervall .kleinGueterUeber100kg = 24 := by decide
example : intervall .kleinGueterBis100kg = 36 := by decide

/-- Grenze der Toleranz: Stichtag 15. Jänner 2026; am 15. April 2026 noch rechtzeitig, am 16. April nicht mehr. -/
example : rechtzeitig ⟨2026, 1, 15⟩ ⟨2026, 4, 15⟩ = true := by decide
example : rechtzeitig ⟨2026, 1, 15⟩ ⟨2026, 4, 16⟩ = false := by decide

/-- Klemmregel: Stichtag 31. August 2026, Toleranz bis 30. November 2026. -/
example : rechtzeitig ⟨2026, 8, 31⟩ ⟨2026, 11, 30⟩ = true := by decide
example : rechtzeitig ⟨2026, 8, 31⟩ ⟨2026, 12, 1⟩ = false := by decide

/-- Folgestichtag eines Kleingüteraufzugs bis 100 kg von 15. Jänner 2026: 15. Jänner 2029. -/
example : naechsterStichtag ⟨2026, 1, 15⟩ .kleinGueterBis100kg = ⟨2029, 1, 15⟩ := by decide

end AustrianLawLean.TirAufzHG.Pruefung

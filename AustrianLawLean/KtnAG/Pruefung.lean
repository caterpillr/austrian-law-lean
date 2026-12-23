import AustrianLawLean.Grundlagen.Datum

/-!
# Kärntner Aufzugsgesetz (K-AG): regelmäßige Überprüfung und Prüfintervalle (§ 8 Abs 3)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Kärntner Landesrecht, Fassung vom 23. Dezember 2026 (Gesetzesnummer 20000019, „Kärntner Aufzugsgesetz - K-AG“,
Gesetz vom 13. April 2000, StF LGBl. Nr. 43/2000). Die Dokumentnummer (NOR) ist noch nicht ermittelt: die Landesrecht-Seite
nennt nur die Gesetzesnummer (CC BY 4.0).

Zitat (wörtlich, § 8 Abs 3):
* **§ 8 Abs 3**: „Bei Aufzügen, Hebeeinrichtungen für Personen, Treppenschrägaufzügen und Hubtischen für die Beförderung von
  Personen, Güteraufzügen, Fahrtreppen und Fahrsteigen ist die regelmäßige Überprüfung zumindest einmal jährlich durchzuführen.
  Bei Kleingüteraufzügen ist die regelmäßige Überprüfung zumindest einmal alle zwei Jahre, wenn es sich jedoch um einen
  Kleingüteraufzug bis zu einer maximalen Nutzmasse von 100 kg handelt zumindest einmal alle drei Jahre durchzuführen. Die
  genannten Fristen dürfen höchstens um drei Monate überschritten werden, wobei jedoch der Stichtag für die regelmäßige
  Überprüfung, der sich nach der Abnahmeprüfung richtet, unberührt bleibt.“

Die Abstände stehen im Gesetz selbst (Abs 3).

## Annahmen und Lesarten

1. **Lesart Stichtag.** Der Stichtag, „der sich nach der Abnahmeprüfung richtet“ (wörtlich): das Modell nimmt ihn als Eingabe `faelligkeit`
   (erster Stichtag aus der Abnahmeprüfung, danach jeweils vom vorigen Stichtag).
2. **Lesart Toleranz.** Wie in § 11 Abs 2 des Wiener Aufzugsgesetzes 2006 (Vergleichsmodul `AustrianLawLean.WrAufzG.Pruefung`):
   eine Überprüfung ist rechtzeitig, wenn sie spätestens an dem Tag liegt, der drei Monate nach dem Stichtag kalendarisch
   entspricht (`Datum.plusMonate`, Klemmregel).
3. **Lesart „zumindest“.** Die Angabe „zumindest einmal jährlich“ wird als Höchstabstand von 12 Monaten ab Stichtag gelesen; das Modell zählt nicht nach Kalenderjahren.
4. **Treppenschrägaufzüge.** Nach § 1 Abs 4 (Z. 85) unterliegen Treppenschrägaufzüge in nicht allgemein zugänglichen Bereichen nicht dem Gesetz (Ausnahme vom Gesetz, nicht gelesen im Wortlaut der Absätze 4 und 5); das Modell nimmt sie als Eingabe nicht heraus, sondern die Gruppe nennt sie unverändert (offen).
5. **Kleingüteraufzug.** Die Nutzmasse ist eine Tatfrage (bis 100 kg oder darüber); das Modell nimmt sie als Eingabe.
   „Kleingüteraufzug“ als Begriff ist nicht aus § 2 gelesen; die Gruppe „Kleingüter“ kommt aus der Aufzählung in Abs 3.

## Geltungsbeginn

Die Fassung vom 23. Dezember 2026 ist die geltende (StF LGBl. Nr. 43/2000). Das Gesetz tritt mit dem der Kundmachung
folgenden Monatsersten in Kraft (§ 19 Abs 1); das Kundmachungsdatum ist nicht gelesen (offen).
Die Übergangsbestimmungen (vor § 19, RIS-Text Z. 419 ff) betreffen rechtskräftige Bewilligungen nach dem Aufzugsgesetz
LGBl. Nr. 32/1977: Abs 1 schreibt Verbesserungen vor, Abs 2 verlangt für Aufzüge ohne Fahrkorbtür den Einbau binnen zehn Jahren
ab Inkrafttreten. Diese Frist ist abgelaufen; das Modell rechnet sie nicht und sagt nichts zu § 8 Abs 3 für solche Altanlagen (offen).

## Rechtsprechung

Abfrage im RIS (Lvwg, Stichwort „Aufzugsgesetz“, Rechtssatz und Text): von den 24 Treffern sind die zehn
neuesten gespeichert, alle Kärntner Entscheidungen des LVwG Kärnten. Deren Inhalt zu § 8 Abs 3 ist nicht gelesen; daher ist kein
Rechtssatz zu § 8 Abs 3 eingeführt. Die übrigen Treffer (vierzehn) sind nicht gespeichert und nicht geprüft.

## Befunde

* `intervall`: Die drei Gruppen des § 8 Abs 3 (ein, zwei und drei Jahre) sind je Anlage eindeutig; die Nutzmasse trennt die
  beiden Kleingüter-Gruppen.
* `rechtzeitig`: Die Toleranz von drei Monaten gilt für alle drei Gruppen gleich.
* `naechsterStichtag`: Der Folgestichtag hängt nur am Stichtag ab, nicht am Tag der Überprüfung („bleibt unberührt“).

## Nicht modelliert

* § 8 Abs 1, 2 und 4 (Auftrag an Aufzugsprüfer, Anzeige des Wechsels, Mängelfrist).
* § 9 (außerordentliche Überprüfung), Aufzugsbuch (Anlagenbuch), Hebeanlagenwärter (§ 12), Aufzugsprüfer (§§ 13 ff).
* § 17 Abs 2 (Verweisungsliste der Bundesverordnungen mit ihren Fassungen): nur als Titel gelesen, nicht modelliert.
* § 1 Abs 5 (Ausnahmen, etwa gewerbliche Betriebsanlagen): nicht gelesen, daher nicht im Modell.
* Übergangsbestimmungen (ab Z. 419 des RIS-Textes) und Inkrafttreten (Z. 426 ff.): nicht auf bestehende Anlagen geprüft.
* Verwaltungsstrafen.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 8 Abs 3 Kärntner Aufzugsgesetz (Intervalle, Toleranz, Stichtag) | `intervall`, `naechsterStichtag`

namespace AustrianLawLean.KtnAG.Pruefung

open AustrianLawLean.Grundlagen

/-- Anlagengruppen des § 8 Abs 3 (Wortlaut-Aufzählung). -/
inductive Anlage where
  /-- Aufzüge, Hebeeinrichtungen für Personen, Treppenschrägaufzüge und Hubtische für Personen, Güteraufzüge,
      Fahrtreppen und Fahrsteige. -/
  | aufzugOderHebeeinrichtung
  /-- Kleingüteraufzug mit mehr als 100 kg Nutzmasse. -/
  | kleinGueterUeber100kg
  /-- Kleingüteraufzug bis zu einer maximalen Nutzmasse von 100 kg. -/
  | kleinGueterBis100kg
  deriving DecidableEq, Repr

/-- Prüfintervall in Monaten nach § 8 Abs 3 („zumindest einmal jährlich“, „alle zwei Jahre“, „alle drei Jahre“). -/
def intervall : Anlage → Nat
  | .aufzugOderHebeeinrichtung => 12
  | .kleinGueterUeber100kg => 24
  | .kleinGueterBis100kg => 36

/-- Überschreitung der Frist: höchstens drei Monate (§ 8 Abs 3 letzter Satz). -/
def toleranzMonate : Nat := 3

/-- Folgestichtag: vom Stichtag aus, nicht vom Tag der Überprüfung („der Stichtag … bleibt unberührt“). -/
def naechsterStichtag (faelligkeit : Datum) (anlage : Anlage) : Datum :=
  faelligkeit.plusMonate (intervall anlage)

/-- Eine Überprüfung am Tag `tag` ist rechtzeitig, wenn sie spätestens am Ende der Toleranz liegt (Lesart 2). -/
def rechtzeitig (faelligkeit tag : Datum) : Bool :=
  tag.le (faelligkeit.plusMonate toleranzMonate)

/-! ## Beispiele und Sätze -/

/-- Die drei Intervalle des § 8 Abs 3. -/
example : intervall .aufzugOderHebeeinrichtung = 12 := by decide
example : intervall .kleinGueterUeber100kg = 24 := by decide
example : intervall .kleinGueterBis100kg = 36 := by decide

/-- Grenze der Toleranz: Stichtag 15. Jänner 2026; Überprüfung am 15. April 2026 noch rechtzeitig, am 16. April nicht mehr. -/
example : rechtzeitig ⟨2026, 1, 15⟩ ⟨2026, 4, 15⟩ = true := by decide
example : rechtzeitig ⟨2026, 1, 15⟩ ⟨2026, 4, 16⟩ = false := by decide

/-- Klemmregel: Stichtag 31. August 2026, Toleranz bis 30. November 2026 (nicht 1. Dezember). -/
example : rechtzeitig ⟨2026, 8, 31⟩ ⟨2026, 11, 30⟩ = true := by decide
example : rechtzeitig ⟨2026, 8, 31⟩ ⟨2026, 12, 1⟩ = false := by decide

/-- Folgestichtag eines Kleingüteraufzugs bis 100 kg (36 Monate) von 15. Jänner 2026: 15. Jänner 2029, unabhängig davon,
    wann die Überprüfung stattfand. -/
example : naechsterStichtag ⟨2026, 1, 15⟩ .kleinGueterBis100kg = ⟨2029, 1, 15⟩ := by decide

/-- Eine Kleingüteranlage mit mehr als 100 kg ist alle zwei Jahre fällig, nicht alle drei. -/
example : naechsterStichtag ⟨2026, 1, 15⟩ .kleinGueterUeber100kg = ⟨2028, 1, 15⟩ := by decide

end AustrianLawLean.KtnAG.Pruefung

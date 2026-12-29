import AustrianLawLean.Grundlagen.Datum

/-!
# Oö. Heilvorkommen- und Kurortegesetz (Oö. HKG): Nachweise, Werbung, Zurücknahme, Strafe

Fassung: RIS, Landesrecht Oberösterreich, Gesetzesnummer `10000048`, Stand der Abfrage 29. Dezember 2026.
Dokumentnummern: § 2 `LOO40004911` (seit 30. August 2003), § 16 `LOO40004918` (seit 30. August 2003), § 18 `LOO40004919`
(seit 30. August 2003), § 20 `LOO40021090` (seit 25. April 2020).

Zitate (wörtlich nach dem RIS-Text):
* **§ 2 Abs 3 Oö. HKG:** „Die Nachweise dürfen nicht älter als ein Jahr sein.“
* **§ 16 Abs 1 Oö. HKG:** „Werbung für ein Heilvorkommen und dessen Produkte darf nur für ein gemäß § 2 Abs. 1 anerkanntes Heilvorkommen und dessen Produkte erfolgen“
* **§ 16 Abs 2 Oö. HKG:** „darf weder Aussagen noch bildliche Darstellungen enthalten, die 1. dem Heilvorkommen eine über seine tatsächliche Wirkung hinausgehende Wirkung beimessen, 2. fälschlich den Eindruck erwecken, dass ein Erfolg regelmäßig erwartet werden kann, oder 3. im Widerspruch zur Bezeichnung (§ 7) stehen.“
* **§ 18 Oö. HKG:** Anerkennungen und Bewilligungen „sind von der Behörde zurückzunehmen, wenn 1. das Heilvorkommen versiegt oder aufgebraucht ist oder 2. eine Voraussetzung für die Anerkennung oder Bewilligung weggefallen ist oder 3. ein ursprünglich bestandener und noch fortdauernder Mangel […] nachträglich hervorkommt oder 4. sonstige schwere Mängel […] trotz Aufforderung innerhalb einer festgesetzten angemessenen Frist nicht behoben werden.“
* **§ 20 Abs 2 Oö. HKG:** „Verwaltungsübertretungen gemäß Abs. 1 sind mit Geldstrafe bis zu 2.200 Euro zu bestrafen.“

Annahmen (Lesarten):
(1) § 2 Abs 3 nennt keinen Zeitpunkt, von dem an das Jahr gerechnet wird. Das Modell verlangt den Bezugstag als Eingabe; es gibt keine Voreinstellung. Die Lesart „Antragstellung“ ist im Modul nur als Beispiel benutzt, nicht als Regel.
(2) Monate und Jahre sind kalendarisch gerechnet (Klemmregel des Grundlagenmoduls). Der Jahrestag zählt noch als aktuell (Grenze eingeschlossen; Lesart).
(3) § 16 Abs 1 und 2 sind notwendige Bedingungen („darf nur“, „darf weder“). Erfüllt eine Werbung sie nicht, ist sie unzulässig. Erfüllt sie alle (einschließlich des deutlich erkennbaren Werbecharakters nach Abs 1), folgt daraus nur, dass § 16 einer Werbung nicht entgegensteht; ob sie sonst zulässig ist (andere Vorschriften), sagt dieses Modul nicht.
(4) § 18 nennt vier Gründe; nur Z 4 verlangt eine fruchtlose Aufforderung. Anders als in Niederösterreich („kann“ bei schweren Mängeln) ist die Zurücknahme hier in allen vier Fällen Pflicht.
(5) Die Fassung von § 20 gilt seit 25. April 2020 (LGBl. Nr. 36/2020). Für frühere Taten ist die frühere Fassung nicht gelesen; die Funktion gibt dann `none` aus.

## Geltungsbeginn

§ 2, § 16 und § 18 gelten in der Fassung seit 30. August 2003, § 20 seit 25. April 2020 (LGBl. Nr. 36/2020). Die Funktionen für § 16 und § 18 haben keinen Stichtag: sie geben die heutige Regel für jeden Fall aus, bis sie für ältere Fälle geprüft sind. § 20 hat einen Stichtag (`strafrahmen`). § 21 (Übergang) ist nicht modelliert.

## Rechtsprechung

Im RIS unter dem Titel des Gesetzes abgefragt (Stand 29. Dezember 2026): keine Entscheidung, auf die ein Satz dieses Moduls gestützt ist.

## Befunde

* **Der Bezugstag der Nachweis-Frist fehlt im Text** (§ 2 Abs 3): das Modell verlangt ihn als Eingabe, statt ihn festzulegen (`nachweisBezug_grenze`).
* **Die Zurücknahme nach § 18 ist in allen vier Fällen Pflicht**, anders als in Niederösterreich (dort „kann“ bei schweren Mängeln) (`zuruecknahme_oe_pflicht`).
* **Die Werbung steht § 16 nur dann nicht entgegen, wenn die Anerkennung vorliegt und keine der drei Aussagen gemacht wird; das ist eine notwendige Bedingung und keine Erlaubnis** (`werbung_kein_hindernis_nur_bei_allen`).

## Nicht modelliert

* § 1 bis § 6 (Begriffe, Anerkennung als Heilquelle, Peloid, sonstiges Vorkommen mit den Analysen): Tatsachen und Gutachten, nicht modelliert.
* § 7 (Bezeichnung), § 8 bis § 10 (Kurort, heilklimatischer Kurort, Bezeichnung): Wertungen und Gutachten, nicht modelliert.
* § 11 (Kuranstalten, Betriebsbewilligung, Sperre; Fassung seit 25. April 2020): nicht modelliert, die Sperre steht nicht im Modell.
* § 12 bis § 15 (Rechtsübergang, Kuranstaltsordnung, Verschwiegenheit, Analysen): nicht modelliert.
* § 16 Abs 3 (Unsachliche oder unwahre Informationen über Kuranstalten): ohne Strafe in diesem Modell, nicht modelliert.
* § 17 (Vertrieb der Produkte): nicht modelliert.
* § 18a bis § 19 (sanitäre Aufsicht, Behörden): Verfahren, nicht modelliert.
* § 20 Abs 1 (Tatbestände der Verwaltungsübertretung, Z 1 bis 7): nicht modelliert; Abs 2 nur mit dem Strafrahmen.
* § 21 (Übergangsbestimmungen für bestehende Anerkennungen und Kuranstalten): nicht modelliert; für Kuranstalten, die nach dem alten Recht betrieben werden, gilt er.
* Die Fassungen vor den genannten Daten sind nicht gelesen.
Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 2 Abs 3, § 16 Abs 1 und 2, § 18, § 20 Abs 2 Oö. HKG | `nachweisBezug_grenze`, `zuruecknahme_oe_pflicht`

namespace AustrianLawLean.OoeHKG.Heilvorkommen

open AustrianLawLean.Grundlagen

/-- Geltungsbeginn der Fassung der Nachweisregel (Dokumentnummer und Fassungsdatum siehe Dateikopf). -/
def geltungsbeginnNachweis : Datum := ⟨2003, 8, 30⟩

/-- Geltungsbeginn der Fassung der Strafvorschrift (Dokumentnummer und Fassungsdatum siehe Dateikopf). -/
def geltungsbeginnStrafe : Datum := ⟨2020, 4, 25⟩

/-- § 2 Abs 3 Oö. HKG: die Nachweise dürfen nicht älter als ein Jahr sein; der Bezugstag ist eine Eingabe
(Annahme 1). `none`, wenn der Bezugstag vor dem Fassungsdatum liegt oder der Nachweis nach dem Bezugstag datiert ist. -/
def nachweisAktuell (bezugstag nachweis : Datum) : Option Bool :=
  if Datum.le geltungsbeginnNachweis bezugstag && Datum.le nachweis bezugstag then
    some (Datum.le bezugstag (Datum.plusJahre nachweis 1))
  else none

/-- Grenze am Jahrestag, Bezugstag als Eingabe: derselbe Nachweis ist am Jahrestag aktuell, einen Tag später nicht mehr. -/
theorem nachweisBezug_grenze :
    nachweisAktuell ⟨2027, 3, 1⟩ ⟨2026, 3, 1⟩ = some true ∧
    nachweisAktuell ⟨2027, 3, 2⟩ ⟨2026, 3, 1⟩ = some false := by decide

/-- Die Antwort hängt am Bezugstag: derselbe Nachweis ist zur Antragstellung aktuell, zum späteren Zeitpunkt der Vorlage nicht. -/
example : nachweisAktuell ⟨2026, 10, 1⟩ ⟨2026, 3, 1⟩ = some true ∧
    nachweisAktuell ⟨2027, 6, 1⟩ ⟨2026, 3, 1⟩ = some false := by decide

/-- § 16 Abs 1 und 2 Oö. HKG: Werbung ist nur für ein anerkanntes Heilvorkommen zulässig und darf keine der drei
Aussagen des Abs 2 enthalten. Das Ergebnis ist nur „es steht nicht entgegen“, nie „zulässig“ (Annahme 3). -/
inductive WerbungStand where
  | unzulaessig
  | stehtNichtEntgegen
  deriving DecidableEq, Repr

/-- Die drei Aussagen des § 16 Abs 2 Z 1 bis 3 sind Tatsachen der Werbung. -/
def werbungStand (anerkannt werbecharakter uebertreibung erfolgserwartung widerspruchZurBezeichnung : Bool) : WerbungStand :=
  if anerkannt && werbecharakter && !uebertreibung && !erfolgserwartung && !widerspruchZurBezeichnung then .stehtNichtEntgegen
  else .unzulaessig

/-- Werbung für ein nicht anerkanntes Heilvorkommen ist unzulässig (§ 16 Abs 1). -/
theorem werbung_ohne_anerkennung : ∀ w x y z : Bool, werbungStand false w x y z = .unzulaessig := by decide

/-- Beispiel: eine Werbung mit einer Erfolgserwartung steht entgegen (§ 16 Abs 2 Z 2). -/
example : werbungStand true true false true false = .unzulaessig := by decide

/-- Beispiel: eine anerkannte, sachliche Werbung steht § 16 nicht entgegen. -/
example : werbungStand true true false false false = .stehtNichtEntgegen := by decide

/-- Beispiel: getarnte Werbung (kein deutlicher Werbecharakter) steht § 16 Abs 1 entgegen. -/
example : werbungStand true false false false false = .unzulaessig := by decide

/-- § 16 Abs 2 Z 1 bis 3: die Aussage allein macht die Werbung unzulässig, auch wenn das Heilvorkommen anerkannt ist. -/
theorem werbung_kein_hindernis_nur_bei_allen : ∀ w x y z : Bool, werbungStand true w x y z = .stehtNichtEntgegen ↔
    (w = true ∧ x = false ∧ y = false ∧ z = false) := by decide

/-- Ergebnis des § 18 Oö. HKG. -/
inductive Zuruecknahme where
  | pflicht
  | nichtGeboten
  deriving DecidableEq, Repr

/-- § 18 Oö. HKG: Zurücknahme bei Versiegen, Wegfall einer Voraussetzung, fortdauerndem Mangel oder schwerem Mangel
nach fruchtloser Aufforderung. In jedem dieser Fälle ist die Zurücknahme Pflicht. -/
def zuruecknahme (versiegt wegfall mangelVerweigerungGerechtfertigt schwerNichtBehoben : Bool) : Zuruecknahme :=
  if versiegt || wegfall || mangelVerweigerungGerechtfertigt || schwerNichtBehoben then .pflicht else .nichtGeboten

/-- Anders als in Niederösterreich ist der schwere Mangel allein eine Pflicht: der Ausgang ist `pflicht`. -/
theorem zuruecknahme_oe_pflicht : zuruecknahme false false false true = .pflicht := by decide

/-- Ohne einen der vier Gründe gibt es keine Pflicht zur Zurücknahme. -/
theorem zuruecknahme_ohne_grund : zuruecknahme false false false false = .nichtGeboten := by decide

/-- § 20 Abs 2 Oö. HKG: Geldstrafe bis 2.200 Euro (in Cent) für Taten ab dem 25. April 2020; davor `none`. -/
def strafrahmen (tat : Datum) : Option Nat :=
  if Datum.le geltungsbeginnStrafe tat then some 220000 else none

/-- Vor dem 25. April 2020 ist der Strafrahmen im Modell nicht angegeben (frühere Fassung nicht gelesen). -/
theorem strafrahmen_vor_fassung : strafrahmen ⟨2020, 4, 24⟩ = none := by decide

/-- Beispiel: Tat am Tag des Inkrafttretens der Fassung. -/
example : strafrahmen ⟨2020, 4, 25⟩ = some 220000 := by decide

end AustrianLawLean.OoeHKG.Heilvorkommen

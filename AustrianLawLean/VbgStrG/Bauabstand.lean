import AustrianLawLean.Grundlagen.Wertung

/-!
# Vorarlberger Straßengesetz: Bauabstand (§ 43), Einfriedungen (§ 44 Abs 2) und Bäume (§ 45 Abs 1)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Vorarlberg, ‚Gesamte Rechtsvorschrift für Straßengesetz, Fassung vom 23.12.2026‘ (Abruf des Gesamttextes).
Gesetzesnummer 20000752, Neukundmachung „LGBl.Nr. 79/2012“, zuletzt geändert durch „LGBl.Nr. 44/2025“. § 43 und § 44 tragen den
Fassungsvermerk „LGBl.Nr. 44/2013“ (Sammelnovelle, Gerichtsanpassung). Dokumentnummern: § 43 `LVB40009721`, § 44 `LVB40009722`, § 45
`LVB40009723`. Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), Landesrecht Vorarlberg.

Zitate:
* **§ 43 Abs 1:** „Soweit im Bebauungsplan oder in einer Verordnung über die Art der Bebauung nichts anderes bestimmt ist, dürfen an Landesstraßen innerhalb einer Entfernung von 6 m und an den übrigen öffentlichen Straßen innerhalb einer Entfernung von 4 m keine Bauwerke oder sonstigen Anlagen errichtet werden. Diese Entfernung ist von der Grenze des Straßengrundstückes zu messen. Falls die Straße kein eigenes Grundstück bildet, ist die Entfernung vom äußeren Rand des Straßengrabens, bei aufgedämmten Straßen vom Böschungsfuß, bei im Gelände eingeschnittenen Straßen von der oberen Einschnittsböschungskante und mangels Gräben oder Böschungen von der äußeren Begrenzungslinie der Straßenbankette zu messen.“
* **§ 43 Abs 3:** „Die Unterschreitung der im Abs. 1 angeführten Abstände bedarf der Zustimmung des Straßenerhalters. Diese ist zu erteilen, wenn sich dadurch keine ungünstigen Rückwirkungen für die Straßenbenützer ergeben; erforderlichenfalls ist die Zustimmung an Bedingungen zu knüpfen.“
* **§ 44 Abs 2:** „An Einfriedungen, die von einer Landesstraße oder Gemeindestraße, gemessen von der äußersten Begrenzungslinie des Straßenbanketts, nicht mehr als 2 m entfernt sind, dürfen Stacheldraht oder andere spitze Gegenstände nur in einer Höhe von mehr als 2 m über der Straße und nur so angebracht werden, dass die Benützung der Straße nicht beeinträchtigt wird. Elektrisch geladene Zäune dürfen nur in einer Entfernung von mehr als 0,50 m vom äußeren Bankettrand einer Landesstraße oder Gemeindestraße angebracht werden.“
* **§ 45 Abs 1:** „Auf Grundstücken, die an öffentliche Straßen grenzen, dürfen Bäume in weniger als 3 m Entfernung von der Straße (§ 43 Abs. 1) nur mit Zustimmung des Straßenerhalters gepflanzt werden.“

## Rechtsprechung

Abgefragt am 23. 12. 2026 (VwGH). Die Suche ‚Bauabstand Vorarlberg‘ ergibt 30 Treffer, überwiegend zu Anlieger- und Aufschließungsbeiträgen,
keiner mit einem Rechtssatz zu § 43 bis § 45. Die zehn neuesten Entscheidungen enthalten keine Stelle zu § 43 bis § 45. Zwei Treffer mit dem
Index „Straßen Vorarlberg“ (1993/06/0230, 1995/06/0168) sind nicht gelesen. Ergebnis: keine Rechtsprechung zu § 43 bis § 45 in dieser Abfrage;
die Befunde stützen sich auf den Wortlaut.

## Befunde

* **Zwei Abstände, Landesstraße 6 m und übrige Straße 4 m, Grenze gehört dazu (`zone_grenze`):** An einer Landesstraße braucht es die
  Zustimmung bei 6,00 m (600 cm) noch, bei 6,01 m nicht mehr. „Innerhalb einer Entfernung von“ wird als Abstand ≤ Zonentiefe gelesen (Lesart).
  Gemessen wird ab der Grenze des Straßengrundstücks; ein Straßenkörper ohne eigenes Grundstück misst ab Graben oder Bankett. Welche Messung
  zutrifft, ist Eingabe.
* **Der Bebauungsplan geht vor (`bebauungsplan_vorrang`):** Bestimmt ein Bebauungsplan oder eine Verordnung über die Art der Bebauung etwas
  anderes (`ja`), gilt statt Abs 1 diese Regel (`planGilt`). Sie kann kleinere oder größere Abstände festlegen; das Modell kennt sie nicht und
  sagt nicht, ob das Bauwerk zulässig ist. Ob der Plan etwas anderes bestimmt, ist eine Auslegungsfrage; ist sie offen, bleibt das Ergebnis
  offen, auch außerhalb der 6 m oder 4 m.
* **Die Zustimmung ist zu erteilen, wenn keine ungünstigen Rückwirkungen entstehen (`zustimmung`):** Die Wertung ‚ungünstige Rückwirkungen für die Straßenbenützer‘ ist eine Eingabe; `nein` heißt Zustimmung zu erteilen; `ja` heißt Lesart `keinAnspruchAufZustimmung` (Umkehrschluss, nicht im Wortlaut; die Behörde kann nach Abs 3 Satz 3 einen geringeren Abstand zulassen, nicht modelliert); `offen` heißt offen.
* **Einfriedungen: nur eine Höhenregel ist modelliert (`einfriedung_stacheldraht`):** Nach § 44 Abs 2 Satz 1 darf Stacheldraht bei höchstens 2 m
  Abstand vom Bankett nur über 2 m Höhe angebracht werden (Grenze: 200 cm gehört zur Regel). Ob die Benützung der Straße beeinträchtigt
  wird, ist eine Wertung und nicht modelliert. `eingehalten` heißt nur, dass die Höhenregel erfüllt ist, nicht dass die Einfriedung zulässig ist.
* **Elektrozäune (`elektrozaun_abstand`):** Ein elektrisch geladener Zaun braucht mehr als 0,50 m Abstand vom äußeren Bankettrand (50 cm
  gehört nicht mehr dazu). Das gilt für Landes- und Gemeindestraßen gleich.
* **Bäume (`baum_zustimmung`):** Ein Baum braucht die Zustimmung, wenn er in weniger als 3 m Entfernung steht (300 cm gehört nicht mehr dazu).

## Nicht modelliert

* **§ 43 Abs 2 (größere Abstände für Gastgewerbe, Werkstätten, Tankstellen):** Die Behörde schreibt größere Abstände mit Bescheid vor, wenn
  ungünstige Rückwirkungen zu erwarten sind. Das Modell kennt nur den Abstand nach Abs 1.
* **§ 43 Abs 3 Satz 3 und 4 (Antrag, sechs Wochen, Bescheid):** Ob die Behörde nach sechs Wochen entscheidet, rechnet das Modell nicht.
* **§ 43 Abs 4 (Beseitigung):** Rechtsfolge bei vorschriftswidrigem Verhalten, nicht modelliert.
* **Ortsgebiet und Ortsgebiet-Begriff:** Das Gesetz verwendet „Ortsgebiet“ (§ 44 Abs 3, § 40), definiert es hier nicht; es wird nicht modelliert.
* **§ 44 Abs 1 (Einfriedungen, die die Benützung beeinträchtigen; Beseitigung durch die Behörde) und Abs 3 (Schneeräumung):** Wertung und Entschädigung,
  nicht modelliert.
* **§ 45 Abs 2 (Beseitigung von Bäumen durch Bescheid):** nicht modelliert.
* **§ 64 Abs 7 (alte Ausnahmen nach dem Bundesstraßengesetz 1971):** Eine Zustimmung zu einer Ausnahme oder eine Ausnahmebewilligung nach § 21
  Abs 2 BStG 1971 in der Fassung vor BGBl. I Nr. 50/2002 gilt als Zustimmung oder Zulassung nach § 43 Abs 3. Bestehende Zustimmungen sind keine
  Eingabe: Für eine danach schon erlaubte Anlage gilt das Ergebnis nicht.
* **Übrige Übergangsbestimmungen (§ 63 bis § 68):** Die sonst gelesenen Regeln nennen § 43 bis § 45 nicht. Die §§ 43 bis 45 gelten in der
  Fassung LGBl. Nr. 44/2013 seit 1. 1. 2014; für frühere Zeitpunkte sagt das Modell nichts. Materialien nicht gelesen.
* **Bauordnung und Baurecht des Landes:** nicht berührt.
-/

-- Modultabelle: §§ 43, 44 Abs 2, 45 Abs 1 Vbg. StraßenG | `zone_grenze`, `bebauungsplan_vorrang`, `zustimmung`, `einfriedung_stacheldraht`, `elektrozaun_abstand`, `baum_zustimmung`

namespace AustrianLawLean.VbgStrG.Bauabstand

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Art der öffentlichen Straße nach § 43 Abs 1. -/
inductive Strasse where
  /-- Landesstraße: 6 m. -/
  | landesstrasse
  /-- Übrige öffentliche Straße: 4 m. -/
  | uebrige
  deriving DecidableEq, Repr

/-- Zonentiefe in Zentimetern nach § 43 Abs 1 („innerhalb einer Entfernung von 6 m“ bzw. „von 4 m“). -/
def zonenTiefe : Strasse → Nat
  | .landesstrasse => 600
  | .uebrige => 400

/-- Lage: alle Angaben sind Tatsachen, die der Aufrufer nennt. Der Abstand ist in ganzen Zentimetern ab der Grenze des
    Straßengrundstücks (oder ab Graben, Böschung, Bankett, § 43 Abs 1 Satz 3) gemessen. -/
structure Lage where
  strasse : Strasse
  abstandCm : Nat

/-- Ergebnis für ein Bauwerk oder eine Anlage nach § 43. `nichtErfasst`: die Stelle liegt außerhalb der Zone des Abs 1 (ein Bescheid nach
    Abs 2 über größere Abstände ist nicht geprüft; keine Aussage, ob das Bauwerk zulässig ist). `planGilt`: Bebauungsplan oder Verordnung
    bestimmen etwas anderes, ihr Inhalt ist nicht modelliert. `zustimmungZuErteilen`: Die Unterschreitung ist zu genehmigen (§ 43 Abs 3). `keinAnspruchAufZustimmung`:
    Die Zustimmung ist nicht zu erteilen; die Behörde kann einen geringeren Abstand nach Abs 3 Satz 3 zulassen (nicht modelliert). `offen`. -/
inductive Ergebnis where
  | nichtErfasst
  | planGilt
  | zustimmungZuErteilen
  | keinAnspruchAufZustimmung
  | offen
  deriving DecidableEq, Repr

/-- Ergebnis nach § 43. `keinAnspruchAufZustimmung` ist eine Lesart (Umkehrschluss aus Abs 3 Satz 1, nicht im Wortlaut): die Zustimmung ist dann nicht zu erteilen, die Behörde kann nach Satz 3 entscheiden (nicht modelliert). `bebauungsplan` ist die Wertung ‚es ist etwas anderes bestimmt‘;
    `rueckwirkungen` die Wertung ‚ungünstige Rückwirkungen für die Straßenbenützer‘. Zuerst entscheidet der Plan (Abs 1 gilt nur, soweit nichts
    anderes bestimmt ist), dann die Zone, dann die Rückwirkung. -/
def pruefe (l : Lage) (bebauungsplan rueckwirkungen : Wertung) : Ergebnis :=
  match bebauungsplan with
  | ja => .planGilt
  | offen => .offen
  | nein =>
    if zonenTiefe l.strasse < l.abstandCm then .nichtErfasst
    else match rueckwirkungen with
      | nein => .zustimmungZuErteilen
      | ja => .keinAnspruchAufZustimmung
      | offen => .offen

/-- Stacheldraht bei Einfriedungen bis 2 m vom Straßenbankett (§ 44 Abs 2 Satz 1): Regel gilt nur innerhalb 200 cm. -/
inductive Einfriedung where
  /-- Der Abstand liegt über 2 m; § 44 Abs 2 Satz 1 erfasst die Einfriedung nicht. -/
  | nichtErfasst
  /-- Stacheldraht über 2 m Höhe: die Höhenregel ist erfüllt (die Benützung ist nicht geprüft). -/
  | hoehenregelEingehalten
  /-- Stacheldraht in höchstens 2 m Höhe bei höchstens 2 m Abstand: die Höhenregel ist verletzt. -/
  | hoehenregelVerletzt
  deriving DecidableEq, Repr

/-- § 44 Abs 2 Satz 1: Abstand und Höhe in Zentimetern. -/
def einfriedungStacheldraht (abstandCm hoeheCm : Nat) : Einfriedung :=
  if 200 < abstandCm then .nichtErfasst
  else if 200 < hoeheCm then .hoehenregelEingehalten
  else .hoehenregelVerletzt

/-- § 44 Abs 2 Satz 2: Elektrisch geladene Zäune nur in mehr als 50 cm Abstand vom äußeren Bankettrand. -/
def elektrozaunAbstandEingehalten (abstandCm : Nat) : Bool :=
  decide (50 < abstandCm)

/-- § 45 Abs 1: Bäume in weniger als 3 m Entfernung brauchen die Zustimmung des Straßenerhalters (300 cm gehört nicht dazu). -/
def baumZustimmungNoetig (abstandCm : Nat) : Bool :=
  decide (abstandCm < 300)

/-! ## Sätze -/

/-- Die Grenze gehört zur Zone: Landesstraße 600 cm ja, 601 cm nein; übrige Straße 400 cm ja, 401 cm nein. Beispiel: Carport an einer
    Landesstraße. -/
theorem zone_grenze :
    pruefe ⟨.landesstrasse, 600⟩ nein nein = .zustimmungZuErteilen ∧
      pruefe ⟨.landesstrasse, 601⟩ nein nein = .nichtErfasst ∧
      pruefe ⟨.uebrige, 400⟩ nein ja = .keinAnspruchAufZustimmung ∧
      pruefe ⟨.uebrige, 401⟩ nein ja = .nichtErfasst := by
  decide

/-- Bestimmt der Plan etwas anderes, gilt er statt Abs 1, bei 1 cm ebenso wie außerhalb der 4 m. Beispiel: Gartenmauer an einer
    Gemeindestraße. -/
theorem bebauungsplan_vorrang :
    pruefe ⟨.uebrige, 100⟩ ja nein = .planGilt ∧
      pruefe ⟨.uebrige, 500⟩ ja nein = .planGilt ∧
      pruefe ⟨.uebrige, 500⟩ offen nein = .offen := by
  decide

/-- Die Zustimmung entscheidet sich an der Rückwirkung; ist sie offen, bleibt das Ergebnis offen. Beispiel: Zufahrt an einer
    Landesstraße in 3 m Abstand. -/
theorem zustimmung :
    pruefe ⟨.landesstrasse, 300⟩ nein nein = .zustimmungZuErteilen ∧
      pruefe ⟨.landesstrasse, 300⟩ nein ja = .keinAnspruchAufZustimmung ∧
      pruefe ⟨.landesstrasse, 300⟩ nein offen = .offen := by
  decide

/-- Stacheldraht: bis 200 cm Abstand gilt die Höhenregel, 201 cm nicht mehr. Beispiel: 180 cm Höhe bei 150 cm Abstand ist verletzt. -/
theorem einfriedung_stacheldraht :
    einfriedungStacheldraht 150 180 = .hoehenregelVerletzt ∧
      einfriedungStacheldraht 150 210 = .hoehenregelEingehalten ∧
      einfriedungStacheldraht 201 180 = .nichtErfasst := by
  decide

/-- Elektrozaun: 50 cm reicht nicht, 51 cm genügt der Abstandsregel. -/
theorem elektrozaun_abstand :
    elektrozaunAbstandEingehalten 50 = false ∧ elektrozaunAbstandEingehalten 51 = true := by
  decide

/-- Bäume: 299 cm brauchen Zustimmung, 300 cm nicht. -/
theorem baum_zustimmung :
    baumZustimmungNoetig 299 = true ∧ baumZustimmungNoetig 300 = false := by
  decide

end AustrianLawLean.VbgStrG.Bauabstand

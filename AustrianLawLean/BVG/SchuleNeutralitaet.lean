import AustrianLawLean.Grundlagen.Wertung

/-!
# Neutralität in der Schule: der Maßstab des VfGH in G4/2020 (Art 14 Abs 5a B-VG)

Das Modul hält den **Maßstab** fest, den der VfGH in G4/2020 für eine Schulregelung angelegt hat, die „eine bestimmte religiöse oder weltanschauliche Überzeugung selektiv herausgreift“. Es ist
eine Schablone nach dem **Wortlaut des Rechtssatzes**. Es sagt **nie**, ob eine bestimmte Regelung (insbesondere der neue § 43a SchUG, `SchUG/Kopftuchverbot.lean`) verfassungsgemäß ist: Dafür fehlt
die Entscheidung des VfGH, und das Modell prognostiziert sie nicht. Das Modul hält keine Meinung zum Kopftuch oder zu einer Religion.

Fassung: RIS, geltende Fassung am 11. Dezember 2026, CC BY 4.0. Bundes-Verfassungsgesetz (Gesetzesnummer 10000138): Art 14 (`NOR40197291`, Abs 5a). Rechtsprechung: VfGH G4/2020 (G4/2020-27, 11. 12. 2020,
`ECLI:AT:VFGH:2020:G4.2020`, Sammlungsnummer 20435, Rechtssatz `JFR_20201211_20G00004_01`, Volltext `JFT_20201211_20G00004_00`).

Zitate:
* **Art 14 Abs 5a B-VG (Anfang):** „Demokratie, Humanität, Solidarität, Friede und Gerechtigkeit sowie Offenheit und Toleranz gegenüber den Menschen sind Grundwerte der Schule […]“ (der Rest des Absatzes ist hier nicht verwendet).
* **Rechtssatz G4/2020:** „Der verfassungsgesetzlich verankerte Bildungsauftrag der Schule gemäß Art14 Abs5a B-VG konkretisiert die religiöse und weltanschauliche Neutralität des Staates (Art7 B-VG, Art2 StGG, Art9 Abs1 EMRK und Art14 Abs2 StGG) dahingehend, dass die Schule die Befähigung vermitteln soll, dem religiösen und weltanschaulichen Denken Anderer gegenüber aufgeschlossen zu sein.“
* **Rechtssatz G4/2020:** „Die Gewährleistung dieser verfassungsrechtlichen Vorgaben kann im Bereich der Schule auch Beschränkungen der durch Art9 EMRK gewährleisteten Rechte von Schülerinnen und Schülern sowie ihrer Erziehungsberechtigten rechtfertigen, wenn diese verhältnismäßig und sachlich ausgestaltet sind.“
* **Rechtssatz G4/2020:** „Eine Regelung, die eine bestimmte religiöse oder weltanschauliche Überzeugung selektiv herausgreift, indem sie eine solche gezielt privilegiert oder benachteiligt, bedarf daher im Hinblick auf das Gebot der religiösen und weltanschaulichen Neutralität einer besonderen sachlichen Rechtfertigung.“
* **Rechtssatz G4/2020 (zur damaligen Regelung):** „Die selektive Verbotsregelung gemäß §43a SchUG, welche bloß bei Mädchen ansetzt und ihnen bis zum Ende des Schuljahres, in welchem sie das 10. Lebensjahr vollenden, das Tragen eines islamischen Kopftuches untersagt, ist von vornherein nicht geeignet, die vom Gesetzgeber selbst formulierte Zielsetzung zu erreichen.“
* **Rechtssatz G4/2020:** „Das Abstellen auf eine bestimmte Religion oder Weltanschauung und ihren spezifischen Ausdruck in einer (und nur dieser) Art der Bekleidung, die noch dazu mit anderen nicht verbotenen Bekleidungsgewohnheiten in der einen oder anderen Weise vergleichbar ist, ist mit dem Neutralitätsgebot nicht vereinbar.“

## Rechtsprechung

* **VfGH G4/2020** (11. 12. 2020): Der VfGH hob § 43a SchUG in der Fassung BGBl. I Nr. 54/2019 (Verbot für Schülerinnen und Schüler, nach der Auslegung des VfGH vorwiegend das islamische Kopftuch, bis zum Ende des Schuljahres, in dem sie das 10. Lebensjahr vollenden) auf; der Verstoß liege „gegen Art7 B-VG und Art2 StGG in Verbindung mit Art9 Abs1 EMRK und Art14 Abs2 StGG“; „Bei diesem Ergebnis erübrigt sich ein Eingehen auf die weiteren im Antrag dargelegten Bedenken.“ Die Entscheidung gilt der **alten** Regelung mit anderem Alter, anderem Wortlaut und anderem Ziel; sie sagt nichts über den seit 1. 9. 2026 geltenden § 43a.
* **VfGH G76/2026 ua** (25. 6. 2026): Zurückweisung von Individualanträgen gegen den neuen § 43a mangels aktueller Betroffenheit (`BVG/Individualantrag.lean`). Zur Verfassungsmäßigkeit des neuen § 43a gibt es im RIS (Stand 11. 12. 2026) **keine Sachentscheidung**.

## Befunde

* **Der Maßstab verlangt für eine selektive Regelung „einer besonderen sachlichen Rechtfertigung“; nur dafür** (`pruefe`): Ob eine Regelung eine bestimmte Überzeugung **selektiv herausgreift**, ist die Wertung `selektiv`; die Rechtfertigung ist die Wertung `gerechtfertigt`. Das Modell rechnet beide ein, es entscheidet sie nicht.
* **Kein Umkehrschluss für nicht selektive Regelungen** (`nichtSelektiv_bleibt_offen`): Der Rechtssatz sagt, was für eine selektive Regelung gilt. Er sagt **nicht**, dass eine nicht selektive Regelung zulässig ist; das Ergebnis dafür ist `offen`, nicht „zulässig“ (die Beurteilung hängt dann an anderen Maßstäben, etwa dem Gleichheitssatz und der Verhältnismäßigkeit, nicht modelliert).
* **Ein feststehender Mangel der Rechtfertigung ergibt „nicht vereinbar“, gleich wie andere Wertungen ausfallen** (`mangel_schlaegt_offen`): Bei selektiver Regelung und fehlender (`nein`) Rechtfertigung ist das Ergebnis `nichtVereinbar`; das ist ein **Schluss des Modells** aus „bedarf … einer besonderen sachlichen Rechtfertigung“ (ohne Rechtfertigung fehlt die Voraussetzung); „nicht vereinbar“ sagt der VfGH im Rechtssatz nur von der damaligen Regelung; bei `offen` bleibt es `offen`; bei `ja` ist es auch dann **nur** `offen` (`gerechtfertigt_nicht_vereinbar`; die Rechtfertigung ist eine notwendige, keine hinreichende Voraussetzung: weitere Maßstäbe, etwa die Verhältnismäßigkeit nach Art 9 Abs 2 EMRK, sind nicht in dieser Schablone).
* **`nichtVereinbar` ist keine Aussage über § 43a SchUG neu** (`neuerParagraph_offen`): Für den neuen § 43a SchUG bleibt `selektiv` ohne Entscheidung `offen`; das Ergebnis ist `offen`.

## Nicht modelliert

* Der Gleichheitssatz (`BVG/Gleichheit.lean`) und der Eingriff in Art 9 EMRK mit seiner Verhältnismäßigkeitsprüfung (`EMRK/Religionsfreiheit.lean`, `EMRK/Eingriff.lean`) sind **eigene** Maßstäbe; die Schablone hier ist nur der Neutralitätsmaßstab des Rechtssatzes.
* Was „selektiv“ heißt und wann eine Regelung „von vornherein nicht geeignet“ ist, die gesetzliche Zielsetzung zu erreichen (Eignungsprüfung): Beides ist Wertung, nicht gerechnet.
* Die Rechtsprechung des VfGH und des EGMR zu religiösen Symbolen in der Schule im Übrigen (Lautsi, Dahlab, Leyla Şahin und andere): hier nicht gelesen.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.BVG.SchuleNeutralitaet

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Ergebnis der Prüfung nach dem Neutralitätsmaßstab von G4/2020. `nichtVereinbar` heißt: Eine selektive Regelung hat keine Rechtfertigung, und nach dem Rechtssatz „bedarf“ sie einer besonderen sachlichen Rechtfertigung;
    dass sie ohne sie „nicht vereinbar“ ist, ist der Schluss des Modells (der VfGH sagt „ist mit dem Neutralitätsgebot nicht vereinbar“ von der damaligen Regelung). `offen` heißt: nicht entschieden; es heißt **nicht** „vereinbar“. Es gibt keinen Ausgang „vereinbar“: Die Schablone kennt nur die Neutralitätsprüfung, nicht die übrigen Maßstäbe. -/
inductive Ergebnis where
  | nichtVereinbar
  | offen
  deriving DecidableEq, Repr

/-- Der Sachverhalt: zwei Wertungen mit der Voreinstellung `offen`. -/
structure Sachverhalt where
  /-- Greift die Regelung eine bestimmte religiöse oder weltanschauliche Überzeugung selektiv heraus (gezielt privilegiert oder benachteiligt)? -/
  selektiv : Wertung := .offen
  /-- Gibt es dafür eine besondere sachliche Rechtfertigung? -/
  gerechtfertigt : Wertung := .offen

/-- Der Maßstab nach dem Wortlaut des Rechtssatzes: `nichtVereinbar` nur, wenn die Regelung selektiv ist (`ja`) und die Rechtfertigung fehlt (`nein`); sonst `offen`. -/
def pruefe (s : Sachverhalt) : Ergebnis :=
  if s.selektiv = .ja ∧ s.gerechtfertigt = .nein then .nichtVereinbar else .offen

/-- Die Voreinstellung ist `offen`. -/
theorem voreinstellung_offen : pruefe ({} : Sachverhalt) = .offen := by decide

/-- Beispiel für Nicht-Leerheit (beide Ausgänge): selektiv ohne Rechtfertigung ist `nichtVereinbar`, selektiv mit offener Rechtfertigung `offen`. -/
theorem beispiele :
    pruefe { selektiv := .ja, gerechtfertigt := .nein } = .nichtVereinbar ∧
    pruefe { selektiv := .ja, gerechtfertigt := .offen } = .offen := by
  decide

/-- Kein Umkehrschluss: Ist die Regelung nicht selektiv (`nein`), gilt der Rechtssatz nicht, und das Ergebnis ist `offen` (nicht „vereinbar“), gleich wie die Rechtfertigung ausfällt. -/
theorem nichtSelektiv_bleibt_offen (g : Wertung) : pruefe { selektiv := .nein, gerechtfertigt := g } = .offen := by
  simp [pruefe]

/-- Auch bei selektiver Regelung mit Rechtfertigung `ja` ist das Ergebnis nur `offen`: die Rechtfertigung ist notwendig, nicht hinreichend (die weiteren Maßstäbe prüft diese Schablone nicht). -/
theorem gerechtfertigt_nicht_vereinbar : pruefe { selektiv := .ja, gerechtfertigt := .ja } = .offen := by decide

/-- `nichtVereinbar` hat genau diese Voraussetzungen: selektiv `ja` und Rechtfertigung `nein`. -/
theorem nichtVereinbar_iff (s : Sachverhalt) : pruefe s = .nichtVereinbar ↔ (s.selektiv = .ja ∧ s.gerechtfertigt = .nein) := by
  unfold pruefe
  split <;> simp_all

/-- Ein feststehender Mangel schlägt Offen bei der anderen Wertung: Fehlt die Rechtfertigung (`nein`) und ist die Regelung selektiv (`ja`), ist das Ergebnis `nichtVereinbar`; ist `selektiv` noch `offen`,
    bleibt auch bei fehlender Rechtfertigung das Ergebnis `offen`. -/
theorem mangel_schlaegt_offen :
    pruefe { selektiv := .ja, gerechtfertigt := .nein } = .nichtVereinbar ∧
    pruefe { selektiv := .offen, gerechtfertigt := .nein } = .offen := by
  decide

/-- Für den neuen § 43a SchUG ist `selektiv` nicht entschieden (keine Sachentscheidung des VfGH, `SchUG/Kopftuchverbot.lean`): das Ergebnis ist `offen`, gleich wie die Rechtfertigung ausfällt. -/
theorem neuerParagraph_offen (g : Wertung) : pruefe { selektiv := .offen, gerechtfertigt := g } = .offen := by
  simp [pruefe]

end AustrianLawLean.BVG.SchuleNeutralitaet

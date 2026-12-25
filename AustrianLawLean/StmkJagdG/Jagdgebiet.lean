import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Steiermärkisches Jagdgesetz 1986: Jagdgebiete (§§ 3, 6, 8, 11, 12)

Fassung: RIS, Landesrecht Steiermark, geltende Fassung am 25. Dezember 2026, Gesetzesnummer 20000850. Dokumentnummern:
§ 3 (`LST40032034`, seit 6. 2. 2024), § 6 (`LST40032035`, seit 6. 2. 2024), § 8 (`LST40018178`), § 11 (`LST40032037`), § 12 (`LST40018181`); §§ 8, 9 und 12 seit 6. 2. 2015.

Zitate (wörtlich, gekürzt mit „[…]“):
* **§ 3 Abs 1 (Satz 1, Auszug):** „Die Befugnis zur Eigenjagd steht der Eigentümerin/dem Eigentümer einer zusammenhängenden
  Grundfläche von mindestens 115 Hektar (Eigenjagdgebiet) zu“
* **§ 3 Abs 2 (Auszug):** „Die Befugnis zur Eigenjagd wird auch dem Eigentümer einer an der Landesgrenze gelegenen Grundfläche, die
  das Mindestausmaß gemäß Abs.1 nicht erreicht, dann eingeräumt, wenn diese Grundfläche an eine in einem der Steiermark benachbarten
  Bundesland gelegene, demselben Eigentümer gehörende zusammenhängende Grundfläche grenzt, die a) selbst nach den dafür in Betracht
  kommenden Rechtsvorschriften die Größe eines Eigenjagdgebietes erreicht oder b) zusammen mit der in der Steiermark gelegenen
  Grundfläche die Voraussetzungen des Abs.1 erfüllt und wenn außerdem nach den in Betracht kommenden Rechtsvorschriften diese Fläche
  aus dem gleichen Grunde als Eigenjagdgebiet festgestellt wird.“
* **§ 6 Abs 1 (Satz 2):** „Auch ist der jagdrechtliche Zusammenhang von Grundstücken gegeben, wenn dieselben auch nur in einem Punkte
  zusammenstoßen.“
* **§ 6 Abs 4 (Satz 1, Auszug):** „Durch den Längenzug einer durch fremde Grundstücke führenden Straße, eines durch fremde
  Grundstücke führenden Weges oder fließenden Gewässers wird der für die Feststellung einer Eigenjagd erforderliche Zusammenhang
  nicht hergestellt“
* **§ 6 Abs 5:** „Eisenbahngrundstrecken, öffentliche Straßen und Wege begründen kein Eigenjagdrecht.“
* **§ 8 Abs 3 (Satz 1):** „Erreicht ein Gemeindejagdgebiet nicht das Ausmaß von 300 Hektar, so kann die Bezirksverwaltungsbehörde über
  Ansuchen des für das Jagdgebiet zuständigen Gemeinderates dieses mit einem benachbarten Gemeindejagdgebiet oder angrenzenden
  Eigenjagdgebiete vereinigen, wenn hiedurch eine zweckmäßige Ausübung der Jagd gewährleistet wird.“
* **§ 8 Abs 3 (Satz 3):** „Eine solche Zuweisung kann nur dann erfolgen, wenn die betreffenden Gemeinden bzw. Eigenjagdberechtigten
  ihre Zustimmung erteilen.“
* **§ 11 Abs 1 (Satz 2):** „In keinem Falle dürfen dadurch Jagdgebiete unter 115 Hektar jagdlich nutzbarer Fläche entstehen.“
* **§ 12 Abs 2 (Auszug):** „Ein solcher Jagdeinschluss (Enklave) liegt vor, wenn ein das Ausmaß von 115 ha nicht erreichender Teil des
  Gemeindejagdgebietes a) von einem oder mehreren Eigenjagdgebieten dem ganzen Umfange nach umschlossen wird […] oder b) außer an ein
  oder mehrere Eigenjagdgebiete nur an ein oder mehrere andere, gesondert oder gemeinsam verpachtete Katastralgemeindejagdgebiete
  derselben Gemeinde oder an das Gemeindejagdgebiet einer Gemeinde oder mehrerer Gemeinden, an ein anderes Bundesland oder an ein
  fremdes Staatsgebiet angrenzt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Lesarten

* **Zustimmung nach § 8 Abs 3:** Die Stelle regelt erst die Vereinigung, dann die Aufteilung; der folgende Satz lautet: „Eine
  solche Zuweisung kann nur dann erfolgen, wenn die betreffenden Gemeinden bzw. Eigenjagdberechtigten ihre Zustimmung erteilen.“
  ‚Solche Zuweisung‘ meint jedenfalls die Aufteilung. Ob auch die Vereinigung gemeint ist, lässt der Wortlaut offen (die früheren
  Fassungen von 1990 und 2010 lauten in diesem Satz gleich; Rechtssätze des VwGH zu § 8 sagen dazu nichts). Daher: Aufteilung ohne
  Zustimmung `nein`, Vereinigung ohne Zustimmung `offen`.

## Geltungsbeginn

§§ 3 und 6 gelten in dieser Fassung seit 6. Februar 2024 (LGBl. Nr. 21/2024); frühere Fassungen sind nicht gelesen.
`eigenjagdbefugnis` gibt vor diesem Tag `none`. Die übrigen Funktionen haben keinen Stichtag: Sie beschreiben die Fassungen der §§ 8
und 12 (seit 6. Februar 2015) und des § 11 (seit 6. Februar 2024) und sagen nichts über frühere Sachverhalte.

## Rechtsprechung

Abgefragt am 25. 12. 2026 (VwGH, Rechtssätze): „JagdG Stmk 1986 §3“ (6 Treffer), „§6“ (3), „§7“ (1), „§8“ (6), „§12“ (15, zehn
gezeigt).
* **VwGH Ro 2014/03/0048** (24. 5. 2016, ECLI:AT:VWGH:2016:RO2014030048.J01): Die Befugnis zur Eigenjagd steht »nicht schon für
  sich genommen zu«; die Grundeigentümer müssen sie fristgerecht geltend machen, und die Jagdbehörde muss die Eigenjagd feststellen
  (Eingabe `festgestellt`).
* **VwGH 98/03/0115** (8. 9. 1998, ECLI:AT:VWGH:1998:1998030115.X01): § 3 Abs 2 lit a räumt dem Eigentümer eines Eigenjagdgebietes im
  Burgenland die Befugnis zur Eigenjagd an der zusammenhängenden steirischen Grundfläche unter 115 ha ein. Entspricht `dortEigenjagd`.
* **VwGH 2007/03/0032** (25. 6. 2008, ECLI:AT:VWGH:2008:2007030032.X04, ebenso 2012/03/0066): Die Längenzug-Regel des § 6 Abs 3 ist
  »nur für Eigenjagdgebiete und daher nicht für Gemeindejagdgebiete maßgeblich«.
* **VwGH 2007/03/0032** (ECLI:AT:VWGH:2008:2007030032.X01): Zum Gemeindejagdgebiet zählen auch Flächen, auf denen die Jagd beschränkt
  oder verboten ist. Die Fläche in `vereinigungMoeglich` ist daher die ganze Fläche des Gemeindejagdgebiets.
* **VwGH Ra 2019/03/0067** (25. 2. 2020, ECLI:AT:VWGH:2020:RA2019030067.L01, mit den Materialien zur Novelle LGBl. Nr. 9/2015): Ein
  Jagdeinschluss liegt auch vor, »wenn - wie in den meisten Fällen - z.B. ein Weg oder eine Straße zu diesem hinführt«. Das
  steht in der Rechtsprechung, nicht im Wortlaut des § 12; die Zufahrt ist deshalb keine Eingabe.
* **VwGH 2012/03/0066** (ECLI:AT:VWGH:2013:2012030066.X03): »Jagdverbotszonen (dazu zählen auch öffentliche Straßen) iSd § 55
  Abs 2 Stmk JagdG 1986 sind bei der Beurteilung der Grenzgegebenheiten zu berücksichtigen.«

## Befunde

* **Ein Punkt genügt (`zusammenhang_ein_punkt`):** Zusammenhang braucht nach § 6 Abs 1 keine gemeinsame Grenzlinie.
* **An der Landesgrenze kann eine kleine Fläche Eigenjagd sein (`grenzlage_beispiele`):** entweder weil die fremde Fläche selbst reicht
  oder weil beide zusammen reichen, und nur, wenn das Nachbarland aus demselben Grund feststellt.
* **Ein Einschluss ist höchstens knapp unter 115 ha (`einschluss_grenze`).**

## Nicht modelliert

* § 6 Abs 1 Satz 1 und Abs 2 (Zugänglichkeit; Wege und Gewässer unterbrechen nicht) außer als Tatsache „zusammenhängend“, § 6 Abs 3
  (Längenzüge eigener Grundstücke durch fremdes Eigentum), Abs 4 Satz 2 und Abs 5 (Eisenbahngrund, öffentliche Straßen und Wege begründen
  kein Eigenjagdrecht; nach Abs 2 unterbrechen sie den Zusammenhang nicht, wenn sie die Fläche durchschneiden).
* § 3 Abs 1 Satz 2 (bei einer Mehrheit von Personen „muss jedoch das Eigentum räumlich ungeteilt sein“): als erfüllt
  angenommen, `eigenjagdbefugnis` fragt nicht danach.
* § 8 Abs 1, 2 und 4 (Zusammensetzung, Vereinigung während der Pachtzeit), § 10 und § 11a (Verfahren der Feststellung), § 11 Abs 2
  und 3 (Gemeindeänderungen), § 12 Abs 1 (Vorpachtrecht; nur in `StmkJagdG.Pacht` die Zulassung), Abs 3 bis 7 (Abrundung, Pachtzins).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 3, 6, 8, 11, 12 Steiermärkisches Jagdgesetz: Eigenjagd ab 115 ha, Grenzlage, Zusammenhang, Gemeindejagd unter 300 ha, Jagdeinschluss | `eigenjagd_grenze`, `grenzlage_beispiele`, `einschluss_grenze`

namespace AustrianLawLean.StmkJagdG.Jagdgebiet

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- §§ 3 und 6 in der geltenden Fassung: seit 6. Februar 2024. -/
def giltAb : Datum := ⟨2024, 2, 6⟩

/-- § 3 Abs 1: 115 Hektar in Quadratmetern. -/
def mindestEigenjagd : Nat := 1150000

/-- § 8 Abs 3: 300 Hektar in Quadratmetern. -/
def mindestGemeindejagd : Nat := 3000000

/-- § 3 Abs 2: die Lage an der Landesgrenze. -/
structure Grenzlage where
  /-- Die Fläche grenzt an eine zusammenhängende Fläche desselben Eigentümers in einem benachbarten Bundesland. -/
  grenztAnEigene : Bool
  /-- Fläche dort in Quadratmetern. -/
  nachbarflaeche : Nat
  /-- lit a: Sie erreicht selbst nach dortigem Recht die Größe eines Eigenjagdgebiets. -/
  dortEigenjagd : Bool
  /-- Nach dem dortigen Recht wird diese Fläche aus dem gleichen Grund als Eigenjagd festgestellt. -/
  dortAusGleichemGrund : Bool
  deriving DecidableEq, Repr

/-- § 3 Abs 1 und 2: die Befugnis zur Eigenjagd am Tag `am`, für eine Fläche von `flaeche` m², zusammenhängend nach § 6, mit oder ohne
    Grenzlage, und ob sie nach § 10 angemeldet und festgestellt ist (VwGH Ro 2014/03/0048: die Flächen allein geben die Befugnis nicht).
    `none` vor dem 6. Februar 2024. Dass „aus dem gleichen Grunde“ auch für lit a verlangt wird, ist eine Lesart (nach dem Satzbau
    kann es sich auch nur auf lit b beziehen). Der Zusammenhang gilt nach § 3 Abs 1 auch für die steirische Fläche allein. -/
def eigenjagdbefugnis (am : Datum) (flaeche : Nat) (zusammenhaengend : Bool) (grenze : Option Grenzlage)
    (festgestellt : Bool) : Option Bool :=
  if Datum.lt am giltAb then none
  else some (festgestellt && zusammenhaengend &&
    (decide (mindestEigenjagd ≤ flaeche) ||
      match grenze with
      | none => false
      | some g => g.grenztAnEigene && g.dortAusGleichemGrund &&
          (g.dortEigenjagd || decide (mindestEigenjagd ≤ flaeche + g.nachbarflaeche))))

/-- § 6 Abs 1 und 4: wie zwei Grundstücke verbunden sind. -/
inductive Verbindung where
  /-- gemeinsame Grenze oder nur ein gemeinsamer Punkt. -/
  | stossenZusammen
  /-- nur durch den Längenzug einer fremden Straße, eines fremden Weges oder fließenden Gewässers (§ 6 Abs 4). -/
  | nurLaengenzugFremd
  | getrennt
  deriving DecidableEq, Repr

/-- § 6 Abs 1 und 4 Satz 1: stellt die Verbindung den für die Eigenjagd erforderlichen Zusammenhang her? Ohne die Ausnahme des
    § 6 Abs 4 Satz 2 für beantragte Vorpachtrechte. -/
def stelltZusammenhangHer : Verbindung → Bool
  | .stossenZusammen => true
  | _ => false

/-- § 8 Abs 3: darf die Bezirksverwaltungsbehörde vereinigen (`aufteilung := false`) oder aufteilen? Ansuchen, Fläche unter
    300 ha und Zweckmäßigkeit (Wertung) sind notwendig, für die Aufteilung auch die Zustimmung der Betroffenen; die Behörde
    „kann“ dann (Ermessen, daher nie `ja`). Ob die Vereinigung die Zustimmung braucht, ist offen (Lesarten im Kopf). -/
def vereinigungMoeglich (flaeche : Nat) (ansuchen zustimmung aufteilung : Bool) (zweckmaessig : Wertung) : Wertung :=
  und (ofBool (decide (flaeche < mindestGemeindejagd) && ansuchen && (zustimmung || !aufteilung))) (und zweckmaessig offen)

/-- § 11 Abs 1 Satz 2: Eine Teilung ist nur zulässig, wenn kein entstehendes Gebiet unter 115 ha jagdlich nutzbarer Fläche bleibt.
    `none` bei weniger als zwei Teilen (keine Teilung). -/
def teilungFlaechenZulaessig (teile : List Nat) : Option Bool :=
  if teile.length < 2 then none else some (teile.all (fun t => decide (mindestEigenjagd ≤ t)))

/-- § 12 Abs 2: die Lage eines Teils des Gemeindejagdgebiets. -/
structure Einschlusslage where
  flaeche : Nat
  /-- lit a: von Eigenjagdgebieten dem ganzen Umfang nach umschlossen. -/
  ganzVonEigenjagdUmschlossen : Bool
  /-- lit b: grenzt außer an Eigenjagdgebiete nur an andere Gemeindejagdgebiete, ein anderes Bundesland oder fremdes Staatsgebiet, und
      dabei auch an mindestens eine Eigenjagd. -/
  sonstNurAndere : Bool
  deriving DecidableEq, Repr

/-- § 12 Abs 2: Liegt ein Jagdeinschluss (Enklave) vor? -/
def jagdeinschluss (l : Einschlusslage) : Bool :=
  decide (l.flaeche < mindestEigenjagd) && (l.ganzVonEigenjagdUmschlossen || l.sonstNurAndere)

/-! ## Sätze -/

/-- § 3 Abs 1: 115 ha genügen, ein Quadratmeter weniger nicht (ohne Grenzlage). -/
theorem eigenjagd_grenze :
    eigenjagdbefugnis ⟨2026, 12, 25⟩ 1150000 true none true = some true ∧
    eigenjagdbefugnis ⟨2026, 12, 25⟩ 1149999 true none true = some false ∧
    eigenjagdbefugnis ⟨2026, 12, 25⟩ 5000000 false none true = some false ∧
    eigenjagdbefugnis ⟨2024, 2, 5⟩ 1150000 true none true = none ∧
    eigenjagdbefugnis ⟨2024, 2, 6⟩ 1150000 true none true = some true ∧
    eigenjagdbefugnis ⟨2026, 12, 25⟩ 2000000 true none false = some false := by decide

/-- § 3 Abs 2: lit a, lit b und die Gegenfälle ohne Feststellung im Nachbarland oder ohne Grenze an eigene Fläche. -/
theorem grenzlage_beispiele :
    eigenjagdbefugnis ⟨2026, 12, 25⟩ 100000 true (some ⟨true, 1150000, true, true⟩) true = some true ∧
    eigenjagdbefugnis ⟨2026, 12, 25⟩ 600000 true (some ⟨true, 550000, false, true⟩) true = some true ∧
    eigenjagdbefugnis ⟨2026, 12, 25⟩ 600000 true (some ⟨true, 549999, false, true⟩) true = some false ∧
    eigenjagdbefugnis ⟨2026, 12, 25⟩ 600000 true (some ⟨true, 900000, false, false⟩) true = some false ∧
    eigenjagdbefugnis ⟨2026, 12, 25⟩ 600000 true (some ⟨false, 900000, false, true⟩) true = some false := by decide

/-- § 6 Abs 1: Ein gemeinsamer Punkt genügt, ein bloßer fremder Längenzug oder eine öffentliche Straße nicht. -/
theorem zusammenhang_ein_punkt :
    stelltZusammenhangHer .stossenZusammen = true ∧ stelltZusammenhangHer .nurLaengenzugFremd = false ∧
    stelltZusammenhangHer .getrennt = false := by decide

/-- § 8 Abs 3: Ab 300 ha oder ohne Ansuchen nie; die Aufteilung nie ohne Zustimmung; die Vereinigung ohne Zustimmung ist offen. -/
theorem vereinigung_grenzen :
    vereinigungMoeglich 3000000 true true false ja = nein ∧ vereinigungMoeglich 2999999 true true false ja = offen ∧
    vereinigungMoeglich 1000000 false true false ja = nein ∧ vereinigungMoeglich 1000000 true false true ja = nein ∧
    vereinigungMoeglich 1000000 true false false ja = offen ∧ vereinigungMoeglich 1000000 true true true ja = offen ∧
    vereinigungMoeglich 1000000 true true false nein = nein := by decide

/-- § 8 Abs 3: Die Behörde muss nie vereinigen oder aufteilen: Das Ergebnis ist nie `ja`. -/
theorem vereinigung_nie_ja (f : Nat) (a z t : Bool) (w : Wertung) : vereinigungMoeglich f a z t w ≠ ja := by
  unfold vereinigungMoeglich
  cases (decide (f < mindestGemeindejagd) && a && (z || !t)) <;> cases w <;> decide

/-- § 11 Abs 1: Ein Teil von 114,9999 ha genügt, die ganze Teilung zu hindern. -/
theorem stmk_teilung_grenze :
    teilungFlaechenZulaessig [1150000, 2000000] = some true ∧ teilungFlaechenZulaessig [1149999, 9000000] = some false ∧
    teilungFlaechenZulaessig [] = none ∧ teilungFlaechenZulaessig [2000000] = none := by decide

/-- § 12 Abs 2: genau 115 ha sind kein Einschluss, einen Quadratmeter weniger schon; ohne eine der beiden Lagen nie. -/
theorem einschluss_grenze :
    jagdeinschluss ⟨1150000, true, false⟩ = false ∧ jagdeinschluss ⟨1149999, true, false⟩ = true ∧
    jagdeinschluss ⟨500000, false, true⟩ = true ∧ jagdeinschluss ⟨500000, false, false⟩ = false := by decide

end AustrianLawLean.StmkJagdG.Jagdgebiet

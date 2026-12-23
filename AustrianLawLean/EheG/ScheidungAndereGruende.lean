import AustrianLawLean.EheG.Geltung
import AustrianLawLean.EheG.Aufhebung
import AustrianLawLean.Grundlagen.Wertung

/-!
# Scheidung aus anderen Gründen: Krankheit, Zerrüttung ohne Verschulden, Härteklausel (§§ 46, 50, 52, 54 EheG)

Neben dem Verschulden (§ 49), dem Einvernehmen (§ 55a) und der Aufhebung der häuslichen Gemeinschaft (§ 55), siehe
`EheG.Scheidung`, kennt das Gesetz zwei Gründe ohne Vorwurf: ein Verhalten, das auf einer psychischen Krankheit oder einer
vergleichbaren Beeinträchtigung beruht (§ 50), und eine schwere ansteckende oder ekelerregende Krankheit (§ 52). Beide stehen
unter der Härteklausel (§ 54). Die Bezeichnungen des Gesetzes sind alt und werden hier nur wiedergegeben.

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, EheG (Gesetzesnummer `10001871`): § 46 (`NOR12024785`), § 50
(`NOR40192568`), § 52 (`NOR12024791`), § 54 (`NOR40192569`); § 50 bis 30. Juni 2018 (`NOR12024789`), § 54 (`NOR12024793`).

Zitate:
* **§ 46 EheG:** „Die Ehe wird durch gerichtliche Entscheidung geschieden. Sie ist mit der Rechtskraft der Entscheidung aufgelöst.
  Die Voraussetzungen, unter denen die Scheidung begehrt werden kann, ergeben sich aus den nachstehenden Vorschriften.“
* **§ 50 EheG:** „Ein Ehegatte kann die Scheidung begehren, wenn die Ehe infolge eines Verhaltens des anderen Ehegatten, das nicht
  als Eheverfehlung betrachtet werden kann, weil es auf einer psychischen Krankheit oder einer vergleichbaren Beeinträchtigung
  beruht, so tief zerrüttet ist, dass die Wiederherstellung einer dem Wesen der Ehe entsprechenden Lebensgemeinschaft nicht
  erwartet werden kann.“
* **§ 52 EheG:** „Ein Ehegatte kann Scheidung begehren, wenn der andere an einer schweren ansteckenden oder ekelerregenden
  Krankheit leidet und ihre Heilung oder die Beseitigung der Ansteckungsgefahr in absehbarer Zeit nicht erwartet werden kann.“
* **§ 54 EheG:** „In den Fällen der §§ 50 und 52 darf die Ehe nicht geschieden werden, wenn das Scheidungsbegehren sittlich nicht
  gerechtfertigt ist. Dies ist in der Regel dann anzunehmen, wenn die Auflösung der Ehe den anderen Ehegatten außergewöhnlich hart
  treffen würde. Ob dies der Fall ist, richtet sich nach den Umständen, namentlich auch nach der Dauer der Ehe, dem Lebensalter der
  Ehegatten und dem Anlaß der Erkrankung.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 23. Dezember 2026 (Justiz): § 46: 7; § 50: 57 (30 gelesen); § 52: 7; § 54: 36 (30 gelesen) Treffer. Die übrigen
Treffer zu §§ 50 und 54 sind nicht gelesen. Die meisten gelesenen betreffen den früheren Begriff der „geistigen Störung“
(§ 50 bis 30. Juni 2018).
* § 46, OGH **RS0121192** (`ECLI:AT:OGH0002:2006:RS0121192`, 6Ob189/06x): »Wenn nach § 18 Abs 1 Z 1 iVm § 20 Abs 1 IPRG
  österreichisches Sachrecht anzuwenden ist, kann eine Ehe nur durch Entscheidung eines Gerichtes geschieden werden, sodass
  ausländische Privatscheidungen nicht wirksam sind.« Einordnung: Satz 1; IPR nicht modelliert. **RS0056376**
  (`ECLI:AT:OGH0002:1987:RS0056376`), **RS0008952** (`ECLI:AT:OGH0002:1972:RS0008952`): Verhältnis der Klagebegehren; nicht
  modelliert.
* § 50 (alte Fassung), OGH **RS0056576** (`ECLI:AT:OGH0002:1987:RS0056576`, 7Ob635/87): »In den Fällen des § 50 EheG ist es nicht
  erforderlich, daß die Verantwortlichkeit des Kranken gänzlich ausgeschlossen ist, es genügt eine erhebliche Beeinträchtigung der
  Willensbildung und Willenskontrolle.« Einordnung: Auslegung der Eingabe `beruhtAufKrankheit`; ob sie für die Fassung seit 2018
  weitergilt, ist nicht entschieden. **RS0056678** (`ECLI:AT:OGH0002:1961:RS0056678`): Unheilbar muss die Zerrüttung sein, nicht die
  Störung. **RS0056587**, **RS0040211**, **RS0056498**, **RS0056867**, **RS0056483**, **RS0056571**, **RS0056437**,
  **RS0056601**, **RS0056599**, **RS0056567**, **RS0056593**, **RS0056468**, **RS0056775**, **RS0057451**, **RS0056674**,
  **RS0057397**: Beweis, Abgrenzung zu § 49, Einzelfälle; nicht gesondert modelliert.
* § 52, OGH **RS0056881** (`ECLI:AT:OGH0002:1956:RS0056881`, 3Ob500/56): »Bei Beurteilung der Schwere der Erkrankung im Sinne des
  § 52 EheG kommt es nicht auf das subjektive Empfinden des Ehepartners, sondern nur auf den medizinisch objektiven Tatbestand an.«
  Einordnung: Auslegung der Eingabe `schwereKrankheit`. **RS0056886** (`ECLI:AT:OGH0002:1958:RS0056886`), **RS0056877**,
  **RS0105137**, **RS0056889**: Einzelfälle.
* § 54, OGH **RS0056694** (`ECLI:AT:OGH0002:1967:RS0056694`, 1Ob106/67): »Die Anwendung der Härteklausel des § 54 EheG muß einen
  Ausnahmefall bilden, weil eine der geistigen Gemeinschaft entbehrende Ehe im Regelfall ihres sittlichen Gehaltes beraubt sein
  wird.« **RS0056662** (`ECLI:AT:OGH0002:1956:RS0056662`): außergewöhnliche Härte nur selten. **RS0056646**
  (`ECLI:AT:OGH0002:1988:RS0056646`): Der auf Billigkeit beschränkte Unterhalt nach § 69 Abs 3 begründet keine Härte.
  Einordnung: Teil der Wertung `aussergewoehnlichHart`. **RS0056839**, **RS0056773**, **RS0056853**, **RS0056657**, **RS0009347**,
  **RS0056722**, **RS0009331**, **RS0056706**, **RS0056801**, **RS0056841**, **RS0056780**, **RS0056768**, **RS0056788**,
  **RS0056809**, **RS0056835**, **RS0057566**, **RS0056856**, **RS0056812**, **RS0056631**, **RS0056697**, **RS0056636**,
  **RS0056683**, **RS0056825**: Umstände der Abwägung (teils zum früheren § 51); Teil der Wertungen.

## Spannungen

### Härteklausel: Der Wortlaut „in der Regel“ und die Rechtsprechung „Ausnahmefall“

**Art:** Einschränkung
**Wortlaut:** § 54: „Dies ist in der Regel dann anzunehmen, wenn die Auflösung der Ehe den anderen Ehegatten außergewöhnlich hart
treffen würde.“
**Rechtsprechung:** RS0056694: die Anwendung muss ein Ausnahmefall bleiben (zur alten Fassung).
**Modell:** `haerteKlausel` behält „in der Regel“ als eigenes Ergebnis und entscheidet nicht automatisch.

## Annahmen

* Die Fassung des § 50 von 2018 gilt für Verfahren mit Schriftsatz nach dem 30. Juni 2018; davor ist das Ergebnis `offen`.
* § 52: „ihre Heilung oder die Beseitigung der Ansteckungsgefahr“ ist so gelesen: Weder Heilung noch, bei ansteckenden
  Krankheiten, die Beseitigung der Ansteckungsgefahr ist in absehbarer Zeit zu erwarten; bei einer ekelerregenden Krankheit (auch
  wenn sie zugleich ansteckend ist) zählt nur die Heilung. Andere Lesarten sind denkbar.
* Am Tag der Rechtskraft der Scheidung ist offen, ob die Ehe noch besteht.

## Nicht modelliert

* §§ 49, 55, 55a: `EheG.Scheidung`.
* IPRG, Zuständigkeit, Verfahren.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 46, 50, 52, 54 EheG (Krankheit, Zerrüttung ohne Verschulden, Härteklausel, Auflösung mit Rechtskraft) | `ehegKrankheitOhneZerruettungKeine`, `ehegHaerteKlausel`, `ehegScheidungMitRechtskraft`, `ehegKrankheitFassung`

namespace AustrianLawLean.EheG.ScheidungAndereGruende

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.EheG.Geltung (verfahren2018)

/-! ## Auflösung (§ 46) -/

/-- § 46: Besteht die Ehe am `tag` noch? Wie § 34, die Entscheidung ist hier die Scheidung.
    * @key 10001871/p46/t1/satz1
    * @key 10001871/p46/t1/satz2
    * @key 10001871/p46/t1/satz3 -/
def eheNachScheidung (rechtskraft : Option Datum) (tag : Datum) : Wertung :=
  Aufhebung.eheBesteht rechtskraft tag

/-! ## Die Gründe (§§ 50, 52) -/

/-- § 50. `beruhtAufKrankheit`: das Verhalten des anderen ist keine Eheverfehlung, weil es auf einer psychischen Krankheit oder
    vergleichbaren Beeinträchtigung beruht; `tiefZerruettet`: die Ehe ist infolge dieses Verhaltens so tief zerrüttet, dass die
    Wiederherstellung nicht erwartet werden kann.
    * @key 10001871/p50/t1 -/
def grund50 (schriftsatz : Datum) (beruhtAufKrankheit : Bool) (tiefZerruettet : Wertung) : Wertung :=
  if !verfahren2018 schriftsatz then .offen
  else Wertung.und (.ofBool beruhtAufKrankheit) tiefZerruettet

/-- Eigenschaften der Krankheit nach § 52; beide können zugleich vorliegen. -/
structure Krankheit where
  /-- Ansteckend. -/
  ansteckend : Bool
  /-- Ekelerregend. -/
  ekelerregend : Bool
  deriving DecidableEq, Repr

/-- § 52. `schwer`: schwere Krankheit; `heilungErwartbar`: in absehbarer Zeit; `gefahrBeseitigungErwartbar`: die
    Beseitigung der Ansteckungsgefahr. Ist die Krankheit ekelerregend, zählt nur die Heilung.
    * @key 10001871/p52/t1 -/
def grund52 (schwer : Bool) (k : Krankheit) (heilungErwartbar gefahrBeseitigungErwartbar : Bool) : Bool :=
  schwer && !heilungErwartbar && (k.ekelerregend || (k.ansteckend && !gefahrBeseitigungErwartbar))

/-! ## Härteklausel (§ 54) -/

/-- Ergebnis der Härteprüfung. -/
inductive Haerte where
  /-- Die Scheidung ist sittlich nicht gerechtfertigt: keine Scheidung. -/
  | ausgeschlossen
  /-- Nicht ausgeschlossen. -/
  | nichtAusgeschlossen
  /-- Außergewöhnliche Härte: in der Regel ausgeschlossen, die Wertung steht aber aus. -/
  | inDerRegelAusgeschlossen
  /-- Nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- § 54. `sittlichNichtGerechtfertigt`: die Wertung des Gerichts; `aussergewoehnlichHart`: die Auflösung träfe den anderen
    außergewöhnlich hart (Dauer der Ehe, Alter, Anlass der Erkrankung).
    * @key 10001871/p54/t1/satz1
    * @key 10001871/p54/t1/satz2
    * @key 10001871/p54/t1/satz3 -/
def haerteKlausel (sittlichNichtGerechtfertigt aussergewoehnlichHart : Wertung) : Haerte :=
  match sittlichNichtGerechtfertigt with
  | .ja => .ausgeschlossen
  | .nein => .nichtAusgeschlossen
  | .offen => if aussergewoehnlichHart = .ja then .inDerRegelAusgeschlossen else .offen

/-! ## Sätze -/

/-- § 50: Krankheit allein genügt nicht, es braucht die tiefe Zerrüttung; ein vorwerfbares Verhalten ist kein Fall des § 50. -/
theorem ehegKrankheitOhneZerruettungKeine :
    grund50 ⟨2020, 1, 1⟩ true .nein = .nein ∧ grund50 ⟨2020, 1, 1⟩ false .ja = .nein ∧
    grund50 ⟨2020, 1, 1⟩ true .ja = .ja := by decide

/-- § 52: Eine heilbare Krankheit genügt nie; bei der bloß ansteckenden auch nicht, wenn die Ansteckungsgefahr absehbar
    entfällt; eine auch ekelerregende bleibt ein Grund. Wer weder ansteckend noch ekelerregend krank ist, gibt keinen Grund. -/
theorem ehegAnsteckendNurOhneAussicht (s g h : Bool) (a : Krankheit) :
    grund52 s a true g = false ∧ grund52 s ⟨true, false⟩ false true = false ∧ grund52 true ⟨true, false⟩ false false = true ∧
    grund52 true ⟨true, true⟩ false true = true ∧ grund52 true ⟨false, true⟩ false true = true ∧
    grund52 s ⟨false, false⟩ h g = false ∧ grund52 false a h g = false := by
  obtain ⟨x, y⟩ := a
  cases s <;> cases g <;> cases h <;> cases x <;> cases y <;> decide

/-- § 54: Die Härte allein entscheidet nicht; verneint das Gericht die fehlende sittliche Rechtfertigung, wird trotz Härte
    geschieden. -/
theorem ehegHaerteKlausel :
    haerteKlausel .offen .ja = .inDerRegelAusgeschlossen ∧ haerteKlausel .nein .ja = .nichtAusgeschlossen ∧
    haerteKlausel .ja .nein = .ausgeschlossen ∧ haerteKlausel .offen .nein = .offen := by decide

/-- § 46: Vor der Rechtskraft besteht die Ehe, danach nicht mehr. -/
theorem ehegScheidungMitRechtskraft :
    eheNachScheidung (some ⟨2027, 5, 10⟩) ⟨2027, 5, 9⟩ = .ja ∧ eheNachScheidung (some ⟨2027, 5, 10⟩) ⟨2027, 5, 11⟩ = .nein ∧
    eheNachScheidung none ⟨2027, 5, 11⟩ = .ja := by decide

/-- § 50 gilt in dieser Fassung nur für Verfahren ab 1. Juli 2018. -/
theorem ehegKrankheitFassung : grund50 ⟨2018, 6, 30⟩ true .ja = .offen ∧ grund50 ⟨2018, 7, 1⟩ true .ja = .ja := by decide

end AustrianLawLean.EheG.ScheidungAndereGruende

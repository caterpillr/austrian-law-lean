/-!
# Wiener Garagengesetz 2008: Umfang der Stellplatzverpflichtung (§§ 50, 50a, 50b Wiener Garagengesetz 2008)

Fassung: RIS, Landesrecht Wien, geltende Fassung am 22. Dezember 2026:
§ 50 `LWI40016502`, § 50a `LWI40016507`, § 50b `LWI40016508`.

Zitate:
* **§ 50 Abs 1 Z 1:** „für je 100 m² Wohnnutzfläche ist ein Stellplatz zu schaffen.“
* **§ 50 Abs 1 Z 5:** „ist für je 100 m² Aufenthaltsraum ein Stellplatz zu schaffen.“
* **§ 50 Abs 3:** „Bei Anwendung der Abs. 1 und 2 ist ein Stellplatz jeweils nur für die volle Verhältniszahl zu berechnen.“
* **§ 50 Abs 4 Z 1:** „Keine Verpflichtung zur Schaffung von Stellplätzen besteht für 1. Kleinhäuser mit nur einer Wohneinheit, Kleingartenwohnhäuser und Kleingartenhäuser;“
* **§ 50 Abs 6:** „Entsteht bei einem einheitlichen Bauvorhaben nach den Grundsätzen der Abs. 1 bis 5 einerseits die Verpflichtung zur Schaffung von Stellplätzen und andererseits durch die Änderung der Raumwidmung beziehungsweise Raumeinteilung rechnerisch ein Guthaben von Pflichtstellplätzen, dürfen sie gegeneinander aufgerechnet werden.“
* **§ 50a Abs 2:** „Zone 1: 70 vH Zone 2: 80 vH Zone 3: 100 vH“
* **§ 50b Abs 1:** „Die aufgrund von § 50a Abs. 2 oder Abs. 3 ermittelte Anzahl der zu schaffenden Stellplätze kann durch folgende Maßnahmen um maximal 10 vH reduziert werden:“ – „Ladepunkte für Elektrofahrzeuge: Für vier Ladepunkte, die über die Verpflichtung gemäß § 6 hinausgehend auf Stellplätzen geschaffen werden, reduziert sich der Umfang der Verpflichtung um einen Stellplatz;“ – „Car-Sharing-Angebot: Für jeden Stellplatz, der über ein Car-Sharing-Angebot verfügt, reduziert sich die Zahl der Pflichtstellplätze um fünf Stellplätze.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Modelliert wird der Regelfall eines Wohngebäudes § 50 Abs 1 Z 1) und die Umrechnung nach der Zone
(§ 50a) und der Kompensation (§ 50b) für eine Anlage mit ganzen Quadratmetern. Die Gebäudearten der
Z 2 bis 7 sowie der Zu- und Umbau nach § 50 Abs 1 Z 1 und Abs 5 sind nicht modelliert (siehe unten).
Der Umfang je Zone ist eine **Spanne** (`Spanne`): Der Text sagt nicht, wie ein Bruchteil eines
Stellplatzes nach dem Prozentsatz des § 50a Abs 2 zu runden ist. Das Modell führt beide Enden
(abgerundet und aufgerundet) und entscheidet nicht zwischen ihnen. Der Deckel des § 50b ist dagegen
ganzzahlig exakt (siehe `kompensationsDeckel`).

Keine Rechtsauskunft. Siehe README.

## Rechtsprechung

Abgefragt beim Landesverwaltungsgericht Wien mit `ris.py judikatur "WGarG" --gericht Lvwg --text` (2 Treffer):
Ein Rechtssatz zur Gegenrechnung, zur Fassung 2014 (er zitiert § 50 Abs 8). ECLI:AT:LVWGWI:2014:VGW.111.026.21900.2014
(VGW-111/026/21900/2014): »der Wortlaut dieser Gesetzesstelle ausdrücklich auf die „Auslösung“ der Verpflichtung
zur Schaffung von Stellplätzen Bezug nimmt, nicht jedoch auf die Art und Weise der Erfüllung dieser einmal
ausgelösten Verpflichtung«. Das ist ein Rechtssatz über die Aufrechnung, die § 50 Abs 6 in der Fassung 2026
regelt; die Absatznummer ist seither eine andere, die Zuordnung ist nicht geprüft (Fassung 2014 nicht gelesen).
Er wird hier nicht angewandt. Zum Umfang nach § 50, § 50a und § 50b gibt es keinen Rechtssatz im Abruf;
abgefragt wurde nach der Norm `WGarG`, nicht in den Entscheidungstexten.

## Befunde

* **Ein Bruchteil bei den Zonen bleibt offen (`zone_eins_ein_stellplatz_offen`):** Bei einem Stellplatz nach § 50
  Abs 1 ergibt Zone 1 mit 70 vH weder null noch eins sicher: Der Text sagt nicht, auf welche Zahl der Bruchteil
  0,7 fällt. Das Modell führt `0` bis `1`.
* **Ganze Zahlen ohne Bruchteil sind genau (`zone_drei_genau`):** Zone 3 mit 100 vH ändert nichts. In Zone 2 fällt
  das Ende für Vielfache von fünf zusammen, in Zone 1 für Vielfache von zehn. Der Bruchteil ist die einzige Quelle
  der Spanne (`spanne_exakt_gdw`).
* **Deckel der Kompensation ist ganzzahlig (`kompensation_hoechstens_zehn_prozent`):** Die Verringerung nach § 50b
  Abs 1 erreicht nie mehr als 10 vH der Zahl, also `10 · Verringerung ≤ Zahl`. Bei fünf Stellplätzen ist der Deckel
  null (`fuenf_stellplaetze_keine_kompensation`): zehn Prozent von fünf sind 0,5, und ganze Stellplätze gibt es dafür nicht.
* **Kleinhaus mit einer Wohneinheit ist befreit (`kleinhaus_befreit`):** Die Befreiung des § 50 Abs 4 Z 1 setzt eine
  Tatsache voraus (`kleinhausEinWohneinheit`); das Modell rechnet sie nicht aus, sondern verlangt sie als Eingabe.
* **Der Umfang wächst mit der Fläche (`bedarf_monoton`):** Mehr Wohnnutzfläche verlangt nie weniger Stellplätze,
  in beiden Enden der Spanne. Das gilt für die Zonen, nicht für eine konkrete Festsetzung im Stellplatzregulativ
  (§ 50a Abs 3), die das Modell nicht enthält.

## Nicht modelliert

* **§ 50 Abs 1 Z 2 bis 4 und Z 6, 7** (Beherbergung, Heime, Veranstaltungen, Bäder) sowie **Z 5** nur als
  Aufenthaltsraum: die Aufenthaltsfläche und die Ausnahme für Unterrichts- und Betreuungsräume sind Eingaben, im Modell
  nicht ausgerechnet.
* **§ 50 Abs 1 Z 1 Satz 2 und Abs 5** (Zu- und Umbau, Änderung der Raumwidmung: Gegenüberstellung mit den bestehenden
  Wohnungen zu je 100 m²) und **§ 50 Abs 6** (Aufrechnung von Guthaben): nicht modelliert, siehe Rechtsprechung.
* **§ 50 Abs 2** (Kleingärten, Trennstücke, Stundung).
* **§ 50 Abs 4 Z 1 Kleingartenwohnhäuser und Kleingartenhäuser sowie Z 2** (unmittelbar kultische oder der Bestattung dienende Anlagen): nicht modelliert; das Modell kennt nur die Kleinhaus-Ausnahme, und die Befreiung gilt dort nur, wenn die Eingabe sie setzt.
* **§ 50a Abs 1 und Anlage 1** (Zuordnung der Liegenschaften zu den Zonen): die Zone ist eine Eingabe, die Liste der
  Liegenschaften mit Rechtsfolge ist nicht formalisiert. **§ 50a Abs 3** (Stellplatzregulativ im Bebauungsplan geht
  den Prozentsätzen vor, § 48 Abs 2) und **§ 50a Abs 4** (Liegenschaft in mehreren Zonen: Mittelwert): nicht modelliert.
* **§ 50b Abs 2** (Nachweis des Car-Sharing-Stellplatzes durch Vereinbarung und Grundbuch): Eingabe, nicht geprüft.
* **§ 48** (Stellplatzregulativ, Reduktion auf unter 50 vH, Ausgleichsabgabe) und **§ 51** (Stellplätze außerhalb des
  Bauplatzes, Umkreis zirka 500 m) sowie **§ 52** (Nichterfüllung, Ausgleichsabgabe): nicht modelliert.
* **Fassung:** Die Ausnahme des § 50 Abs 4 und die Verweise sind in der Fassung 2026 geprüft, nicht die früheren
  Fassungen. Die Übergangsbestimmungen § 62 Abs 1 bis 5 sind gelesen, aber nicht modelliert: sie betreffen anhängige
  Verfahren und bereits erteilte Bewilligungen, nicht den Umfang nach § 50 selbst.
-/
-- Modultabelle: §§ 50, 50a, 50b Wiener Garagengesetz 2008 | `zone_eins_ein_stellplatz_offen`, `kompensation_hoechstens_zehn_prozent`, `bedarf_monoton`

namespace AustrianLawLean.WrGarG.Stellplatzverpflichtung

/-- Zone nach § 50a Abs 1 (Anlage 1). Die Zuordnung einer Liegenschaft ist eine Eingabe. -/
inductive Zone where
  | eins
  | zwei
  | drei
  deriving DecidableEq, Repr

/-- § 50a Abs 2: Prozentsatz der nach § 50 Abs 1 zu schaffenden Stellplätze (70, 80, 100 vH). -/
def Zone.prozent : Zone → Nat
  | .eins => 70
  | .zwei => 80
  | .drei => 100

/-- Ein Umfang als Spanne: `unten` und `oben` sind die beiden Enden, zwischen denen der Text
keine Entscheidung trifft, wenn ein Bruchteil eines Stellplatzes entsteht. -/
structure Spanne where
  unten : Nat
  oben : Nat
  deriving DecidableEq, Repr

/-- § 50 Abs 1 Z 1 und Z 5: je 100 m² Wohnnutzfläche oder Aufenthaltsraum ein Stellplatz.
§ 50 Abs 3: nur die volle Verhältniszahl, also abgerundet (`m2 / 100`). Die Fläche in ganzen m²
(Annahme) ändert das Ergebnis nicht, denn `⌊x / 100⌋ = ⌊⌊x⌋ / 100⌋`. -/
def regelbedarf (m2 : Nat) : Nat := m2 / 100

/-- § 50a Abs 2 auf die Zahl aus § 50: `unten` ist der Prozentsatz abgerundet, `oben` aufgerundet.
Der Text sagt nicht, welches Ende gilt (Lesart offen; siehe Befunde). -/
def zonenUmfang (z : Zone) (n : Nat) : Spanne :=
  { unten := n * z.prozent / 100, oben := (n * z.prozent + 99) / 100 }

/-- § 50b Abs 1 Z 1: je vier Ladepunkte über die Pflicht des § 6 hinaus ein Stellplatz weniger.
Nur volle Vierergruppen, wie im Wortlaut „für vier Ladepunkte“. -/
def ladepunktGutschrift (zusaetzlich : Nat) : Nat := zusaetzlich / 4

/-- § 50b Abs 1 Z 2: je Stellplatz mit Car-Sharing-Angebot fünf Pflichtstellplätze weniger. -/
def carSharingGutschrift (stellplaetze : Nat) : Nat := 5 * stellplaetze

/-- § 50b Abs 1: „um maximal 10 vH reduziert“. Ganzzahlig heißt das: eine Verringerung `r`
ist zulässig, wenn `10 · r ≤ Zahl`, also `r ≤ Zahl / 10`. -/
def kompensationsDeckel (zahl : Nat) : Nat := zahl / 10

/-- Die Gutschrift aus § 50b Abs 1 Z 1 und Z 2 zusammen, bevor der Deckel wirkt. -/
def gutschrift (zusaetzlich carSharing : Nat) : Nat :=
  ladepunktGutschrift zusaetzlich + carSharingGutschrift carSharing

/-- Die Verringerung auf ein Ende der Spanne: die Gutschrift, höchstens der Deckel dieses Endes. -/
def verringerung (zahl zusaetzlich carSharing : Nat) : Nat :=
  min (kompensationsDeckel zahl) (gutschrift zusaetzlich carSharing)

/-- Eingaben für ein Wohngebäude (§ 50 Abs 1 Z 1). Alle Tatsachen sind Pflichtfelder ohne Voreinstellung. -/
structure Wohnbau where
  wohnflaecheM2 : Nat
  zone : Zone
  kleinhausEinWohneinheit : Bool
  zusaetzlicheLadepunkte : Nat
  carSharingStellplaetze : Nat

/-- Der Umfang der Stellplatzverpflichtung eines Wohnbaus. Der Kleinhaus-Ausnahme des § 50 Abs 4 Z 1
folgt ein Umfang von null; sonst § 50 Abs 1 Z 1, § 50a Abs 2, dann § 50b Abs 1 auf jedes Ende
(der Deckel bezieht sich auf die Zahl nach § 50a, also auf das jeweilige Ende). -/
def Wohnbau.bedarf (w : Wohnbau) : Spanne :=
  if w.kleinhausEinWohneinheit then
    { unten := 0, oben := 0 }
  else
    let u := zonenUmfang w.zone (regelbedarf w.wohnflaecheM2)
    { unten := u.unten - verringerung u.unten w.zusaetzlicheLadepunkte w.carSharingStellplaetze,
      oben := u.oben - verringerung u.oben w.zusaetzlicheLadepunkte w.carSharingStellplaetze }

/-! ## Sätze zu den Zonen -/

/-- Die Spanne ist nie verkehrt herum: unten ist nie größer als oben. -/
theorem zonenUmfang_unten_le_oben (z : Zone) (n : Nat) :
    (zonenUmfang z n).unten ≤ (zonenUmfang z n).oben := by
  cases z <;> simp only [zonenUmfang, Zone.prozent] <;> omega

/-- Die Spanne ist genau (unten gleich oben) gdw. der Prozentsatz der Zahl ein Vielfaches von 100 ist. -/
theorem spanne_exakt_gdw (z : Zone) (n : Nat) :
    (zonenUmfang z n).unten = (zonenUmfang z n).oben ↔ (n * z.prozent) % 100 = 0 := by
  cases z <;> simp only [zonenUmfang, Zone.prozent] <;> constructor <;> intro h <;> omega

/-- Zone 3 (100 vH) ist immer genau: ein Stellplatz für jeden, den § 50 verlangt. -/
theorem zone_drei_genau (n : Nat) : zonenUmfang .drei n = { unten := n, oben := n } := by
  simp only [zonenUmfang, Zone.prozent]
  congr 1 <;> omega

/-- Zone 1 bei einem Stellplatz: `0` bis `1`, der Text entscheidet nicht. -/
theorem zone_eins_ein_stellplatz_offen : zonenUmfang .eins 1 = { unten := 0, oben := 1 } := by
  decide

/-- Beide Enden der Spanne sind monoton in der Zahl. Die Zonenreihenfolge für das obere Ende steht in `zonen_reihenfolge`. -/
theorem zonenUmfang_monoton (z : Zone) (n m : Nat) (h : n ≤ m) :
    (zonenUmfang z n).unten ≤ (zonenUmfang z m).unten ∧ (zonenUmfang z n).oben ≤ (zonenUmfang z m).oben := by
  cases z <;> simp only [zonenUmfang, Zone.prozent] <;> constructor <;> omega

theorem zonen_reihenfolge (n : Nat) :
    (zonenUmfang .eins n).oben ≤ (zonenUmfang .zwei n).oben ∧
      (zonenUmfang .zwei n).oben ≤ (zonenUmfang .drei n).oben := by
  simp only [zonenUmfang, Zone.prozent]
  constructor <;> omega

/-! ## Sätze zur Kompensation (§ 50b) -/

/-- Der Deckel nach § 50b Abs 1 hält: zehn mal die Verringerung ist nie größer als die Zahl. -/
theorem kompensation_hoechstens_zehn_prozent (zahl zusaetzlich carSharing : Nat) :
    10 * verringerung zahl zusaetzlich carSharing ≤ zahl := by
  unfold verringerung kompensationsDeckel
  omega

/-- Bei fünf Stellplätzen gibt es keine Kompensation: der Deckel ist null. -/
theorem fuenf_stellplaetze_keine_kompensation (zusaetzlich carSharing : Nat) :
    verringerung 5 zusaetzlich carSharing = 0 := by
  unfold verringerung kompensationsDeckel
  simp

/-- Vier Ladepunkte bringen einen Stellplatz, drei bringen keinen (volle Vierergruppen). -/
theorem vier_ladepunkte_ein_stellplatz : ladepunktGutschrift 4 = 1 ∧ ladepunktGutschrift 3 = 0 := by
  decide

/-! ## Sätze zum Wohnbau -/

/-- Ein Kleinhaus mit nur einer Wohneinheit hat keinen Umfang (§ 50 Abs 4 Z 1). -/
theorem kleinhaus_befreit (w : Wohnbau) (h : w.kleinhausEinWohneinheit = true) :
    w.bedarf = { unten := 0, oben := 0 } := by
  unfold Wohnbau.bedarf
  simp [h]

/-- Mehr Wohnnutzfläche verlangt nie weniger Stellplätze, an beiden Enden der Spanne. -/
theorem bedarf_monoton (w : Wohnbau) (m2 : Nat) (h : w.wohnflaecheM2 ≤ m2) :
    (Wohnbau.bedarf w).unten ≤ (Wohnbau.bedarf { w with wohnflaecheM2 := m2 }).unten
      ∧ (Wohnbau.bedarf w).oben ≤ (Wohnbau.bedarf { w with wohnflaecheM2 := m2 }).oben := by
  have hn : regelbedarf w.wohnflaecheM2 ≤ regelbedarf m2 := by
    unfold regelbedarf
    omega
  have hu := zonenUmfang_monoton w.zone _ _ hn
  unfold Wohnbau.bedarf verringerung kompensationsDeckel gutschrift ladepunktGutschrift carSharingGutschrift
  cases hk : w.kleinhausEinWohneinheit
  · simp only [Bool.false_eq_true, ite_false]
    constructor <;> omega
  · simp only [ite_true]
    constructor <;> omega

/-! ## Beispiele (Nicht-Leerheit und Grenzen) -/

/-- 300 m² in Zone 2: drei Stellplätze nach § 50, zu 80 vH sind 2,4: Spanne `2` bis `3`. -/
example : (Wohnbau.bedarf
    { wohnflaecheM2 := 300, zone := .zwei, kleinhausEinWohneinheit := false,
      zusaetzlicheLadepunkte := 0, carSharingStellplaetze := 0 }) = { unten := 2, oben := 3 } := by
  decide

/-- 500 m² Wohnfläche in Zone 3 mit acht zusätzlichen Ladepunkten: fünf Stellplätze, Deckel 0, also fünf. -/
example : (Wohnbau.bedarf
    { wohnflaecheM2 := 500, zone := .drei, kleinhausEinWohneinheit := false,
      zusaetzlicheLadepunkte := 8, carSharingStellplaetze := 0 }) = { unten := 5, oben := 5 } := by
  decide

/-- 1000 m² Wohnfläche in Zone 3 mit acht Ladepunkten und einem Car-Sharing-Stellplatz: zehn Stellplätze,
Deckel eins, Gutschrift 2 + 5 = 7, also neun. -/
example : (Wohnbau.bedarf
    { wohnflaecheM2 := 1000, zone := .drei, kleinhausEinWohneinheit := false,
      zusaetzlicheLadepunkte := 8, carSharingStellplaetze := 1 }) = { unten := 9, oben := 9 } := by
  decide

/-- Grenze der Fläche: 99 m² verlangt keinen Stellplatz, 100 m² genau einen (Zone 3). -/
example : (Wohnbau.bedarf
    { wohnflaecheM2 := 99, zone := .drei, kleinhausEinWohneinheit := false,
      zusaetzlicheLadepunkte := 0, carSharingStellplaetze := 0 }) = { unten := 0, oben := 0 } ∧
    (Wohnbau.bedarf
    { wohnflaecheM2 := 100, zone := .drei, kleinhausEinWohneinheit := false,
      zusaetzlicheLadepunkte := 0, carSharingStellplaetze := 0 }) = { unten := 1, oben := 1 } := by
  decide

end AustrianLawLean.WrGarG.Stellplatzverpflichtung

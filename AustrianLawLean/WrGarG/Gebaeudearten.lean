import AustrianLawLean.WrGarG.Stellplatzverpflichtung
import AustrianLawLean.Grundlagen.Datum
/-!
# Wiener Garagengesetz 2008: Stellplatzbedarf der übrigen Gebäudearten und Kleingärten (§ 50 Abs 1 Z 2 bis 7, Abs 2 bis 4 Wiener Garagengesetz 2008)

Fassung: RIS, Landesrecht Wien, § 50 `LWI40016502` (LGBl. Nr. 37/2023, in Kraft seit 14. Dezember 2023).

Zitate:
* **§ 50 Abs 1 Z 2:** „bei Beherbergungsstätten ist für je 5 Zimmereinheiten oder Wohneinheiten ein Stellplatz oder für je 30 Zimmereinheiten oder Wohneinheiten ein Busstellplatz zu schaffen;“
* **§ 50 Abs 1 Z 3:** „bei Heimen, bei welchen Wohneinheiten bestehen oder vorgesehen sind, ist für je 10 Wohneinheiten ein Stellplatz zu schaffen;“
* **§ 50 Abs 1 Z 4:** „bei Heimen, bei welchen keine Wohneinheiten bestehen oder vorgesehen sind, ist für je 300 m² Aufenthaltsraum ein Stellplatz zu schaffen;“
* **§ 50 Abs 1 Z 5:** „In Bauwerken für Bildungs- oder Betreuungszwecke werden Räume, die überwiegend für den Unterricht oder für die Betreuung von Kindern und Jugendlichen genutzt werden, in diese Fläche nicht eingerechnet;“
* **§ 50 Abs 1 Z 6:** „bei Gebäuden für Veranstaltungen, Versammlungsräumen, Sportanlagen und dergleichen ist für je 50 Personen ein Stellplatz zu schaffen, wobei die behördlich zugelassene Besucherzahl als Bemessungsgrundlage dient;“
* **§ 50 Abs 1 Z 7:** „bei Bädern ist für je 10 Kabinen oder 30 Kästchen sowie für jede Wechselkabine oder jedes Wechselkästchen ein Stellplatz zu schaffen.“
* **§ 50 Abs 2:** „dabei sind bei Kleingärten mit der Widmung „Kleingartengebiet für ganzjähriges Wohnen“ für jeden Kleingarten, sonst für je fünf Kleingärten, ein Stellplatz zu berechnen.“
* **§ 50 Abs 2:** „ist bei Abteilung auf Kleingärten, sofern diese Kleingärten in ihrer überwiegenden Anzahl tatsächlich bereits bebaut sind, von der Verpflichtung zur Schaffung der Stellplätze insofern abzusehen, als dafür Grundflächen nicht zur Verfügung stehen;“
* **§ 50 Abs 3:** „Bei Anwendung der Abs. 1 und 2 ist ein Stellplatz jeweils nur für die volle Verhältniszahl zu berechnen.“
* **§ 50 Abs 4 Z 2:** „unmittelbar kultische oder der Bestattung dienende Anlagen oder Räume.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Modelliert ist die Zahl der Stellplätze vor der Zone (§ 50a) und vor dem Ausgleich durch Maßnahmen (§ 50b); beides
rechnet `WrGarG.Stellplatzverpflichtung`. Die Einordnung eines Bauwerks in eine Art ist eine Eingabe. § 50a Abs 2 nennt
nur die Stellplätze nach § 50 Abs 1; auf die Kleingartenstellplätze nach § 50 Abs 2 wendet das Modell daher weder die Zone
noch § 50b an (**Lesart**, aus dem Wortlaut der Verweisung).

## Geltungsbeginn

14. Dezember 2023. Für einen Stichtag davor gibt `bedarf` `none` (die übrigen Funktionen rechnen die geltende
Regel); Art. V Abs 1 LGBl. Nr. 37/2023
lässt außerdem für anhängige Verfahren das alte Recht gelten (Eingabe `anhaengig`).

Keine Rechtsauskunft. Siehe README.

## Rechtsprechung

Zu § 50 siehe den Kopf von `WrGarG.Stellplatzverpflichtung`. **LVwG Wien 27. 1. 2025, VGW-111/077/13686/2024**
(ECLI:AT:LVWGWI:2025:VGW.111.077.13686.2024) ordnet eine Wohneinheit mit fünf Zimmern zur Beherbergung ohne sozialen oder
gemeinnützigen Zweck der Beherbergungsstätte zu, nicht dem Wohnheim (ergangen zu § 50 in der Fassung LGBl. Nr. 69/2018). Zu den Zahlen der Z 2 bis 7 und zu Abs 2 ist sonst
keine Entscheidung verwendet.

## Befunde

* **Bäder: „oder“ zwischen Kabinen und Kästchen (`baeder_getrennt_oder_gemeinsam`):** 5 Kabinen und 15 Kästchen ergeben
  getrennt gezählt keinen Stellplatz, anteilig zusammengezählt einen. Der Wortlaut entscheidet das nicht; das Modell
  führt beide als Spanne.
* **Wechselkabinen und Wechselkästchen zählen einzeln (`wechselkabine_je_eine`):** Nach dem Wortlaut verlangt „jede
  Wechselkabine oder jedes Wechselkästchen“ je einen ganzen Stellplatz, ein gewöhnliches Kästchen dagegen ein Dreißigstel.
  Ob der Gesetzgeber das so wollte, ist nicht untersucht.
* **Bildungsbauten ohne Unterrichtsräume (`bildung_ohne_unterricht`):** Fällt die ganze Fläche auf Unterricht oder
  Betreuung, ist kein Stellplatz verlangt, bei derselben Fläche als Büro jedoch schon.

## Nicht modelliert

* Der Inhalt der Arten (was eine Beherbergungsstätte, ein Heim, eine Sportanlage ist), die Ermittlung der Aufenthaltsfläche
  und die Zuordnung gemischt genutzter Bauwerke.
* **§ 50 Abs 2 Satz 1** im Verfahren: die Schaffung der Trennstücke im Abteilungsbescheid.

-/
-- Modultabelle: § 50 Abs 1 Z 2 bis 7 und Abs 2 bis 4 Wiener Garagengesetz 2008 | `bedarf_monoton_einheiten`, `baeder_getrennt_oder_gemeinsam`, `kleingarten_gestundet`

namespace AustrianLawLean.WrGarG.Gebaeudearten

open AustrianLawLean.Grundlagen AustrianLawLean.WrGarG.Stellplatzverpflichtung

/-- Gebäudearten des § 50 Abs 1 Z 2 bis 7 mit den Größen, an denen der Wortlaut zählt. Flächen in ganzen m². -/
inductive Nutzung where
  /-- Z 2: Beherbergungsstätte, Zimmer- oder Wohneinheiten. -/
  | beherbergung (einheiten : Nat)
  /-- Z 3: Heim mit Wohneinheiten. -/
  | heimMitWohneinheiten (wohneinheiten : Nat)
  /-- Z 4: Heim ohne Wohneinheiten, Aufenthaltsraum in m². -/
  | heimOhneWohneinheiten (aufenthaltM2 : Nat)
  /-- Z 5: Industrie, Betrieb, Büro, Geschäft, Amt, Krankenanstalt: Aufenthaltsraum in m². -/
  | betriebsartig (aufenthaltM2 : Nat)
  /-- Z 5 zweiter Satz: Bildungs- oder Betreuungsbau; `unterrichtM2` sind die überwiegend für Unterricht oder Betreuung
  genutzten Räume. -/
  | bildung (aufenthaltM2 unterrichtM2 : Nat)
  /-- Z 6: behördlich zugelassene Besucherzahl. -/
  | veranstaltung (personen : Nat)
  /-- Z 7: Bad. -/
  | bad (kabinen kaestchen wechselkabinen wechselkaestchen : Nat)
  /-- Abs 4 Z 2: unmittelbar kultische oder der Bestattung dienende Anlage oder Räume. -/
  | kultOderBestattung

/-- § 50 Abs 1 Z 7: die Kabinen und Kästchen getrennt gezählt (je volle Gruppe). -/
def badGetrennt (kabinen kaestchen : Nat) : Nat := kabinen / 10 + kaestchen / 30

/-- § 50 Abs 1 Z 7: Kabinen und Kästchen anteilig zusammengezählt (10 Kabinen wie 30 Kästchen). -/
def badGemeinsam (kabinen kaestchen : Nat) : Nat := (3 * kabinen + kaestchen) / 30

/-- Ob die Angaben möglich sind: Die Unterrichtsräume sind Teil der Aufenthaltsfläche. -/
def Nutzung.moeglich : Nutzung → Bool
  | .bildung m2 u => decide (u ≤ m2)
  | _ => true

/-- Die Rechnung zu § 50 Abs 1 Z 2 bis 7 und Abs 3 (nur volle Verhältniszahl). Bei Bädern ist die Zählung von Kabinen und
Kästchen offen, daher eine Spanne. -/
def zahlRechnerisch : Nutzung → Spanne
  | .beherbergung e => ⟨e / 5, e / 5⟩
  | .heimMitWohneinheiten w => ⟨w / 10, w / 10⟩
  | .heimOhneWohneinheiten m2 => ⟨m2 / 300, m2 / 300⟩
  | .betriebsartig m2 => ⟨regelbedarf m2, regelbedarf m2⟩
  | .bildung m2 u => ⟨regelbedarf (m2 - u), regelbedarf (m2 - u)⟩
  | .veranstaltung p => ⟨p / 50, p / 50⟩
  | .bad k c wk wc => ⟨badGetrennt k c + wk + wc, badGemeinsam k c + wk + wc⟩
  | .kultOderBestattung => ⟨0, 0⟩

/-- Die Zahl der Personenkraftwagenstellplätze; `none` bei unmöglichen Angaben. -/
def zahl (n : Nutzung) : Option Spanne :=
  if n.moeglich then some (zahlRechnerisch n) else none

/-- § 50 Abs 1 Z 2: die Alternative „oder für je 30 Zimmereinheiten oder Wohneinheiten ein Busstellplatz“. -/
def busstellplaetze (einheiten : Nat) : Nat := einheiten / 30

/-- § 50 Abs 1 Z 2 bis 7 am Stichtag: `none` vor dem 14. Dezember 2023 oder bei einem damals anhängigen Verfahren
(Art. V Abs 1 LGBl. Nr. 37/2023). Bei Beherbergungsstätten (Z 2) ist das der Weg über Personenkraftwagenstellplätze; die
Alternative Busstellplatz steht in `busstellplaetze`, ob gemischt werden darf, ist offen. -/
def bedarf (stichtag : Datum) (anhaengig : Bool) (n : Nutzung) : Option Spanne :=
  if Datum.lt stichtag ⟨2023, 12, 14⟩ || anhaengig then none else zahl n

/-- § 50a Abs 2 auf beide Enden der Zahl: Prozentsatz der Zone, die Enden wie in `zonenUmfang`; `none` bei unmöglichen
Angaben. -/
def zonenBedarf (z : Zone) (n : Nutzung) : Option Spanne :=
  (zahl n).map fun s => { unten := (zonenUmfang z s.unten).unten, oben := (zonenUmfang z s.oben).oben }

/-- § 50 Abs 2 und Abs 3: Stellplätze für neue Kleingärten: bei „Kleingartengebiet für ganzjähriges Wohnen“ je
Kleingarten, sonst je fünf Kleingärten einer. -/
def kleingartenBedarf (ganzjaehrig : Bool) (kleingaerten : Nat) : Nat :=
  if ganzjaehrig then kleingaerten else kleingaerten / 5

/-- § 50 Abs 2 Satz 2: „überwiegend“ heißt mehr als die Hälfte. -/
def ueberwiegendBebaut (bebaut kleingaerten : Nat) : Bool := decide (kleingaerten < 2 * bebaut)

/-- § 50 Abs 2 Satz 2: die gestundete Zahl bei Neufestsetzung der Widmung: die fehlenden Stellplätze, soweit dafür keine
Grundfläche zur Verfügung steht (`flaechenFuer`: Zahl der Stellplätze, für die Flächen da sind). Ohne Neufestsetzung oder
wenn nicht überwiegend bebaut ist, wird nichts gestundet. `none` bei mehr bebauten Kleingärten als Kleingärten. -/
def gestundet (neufestsetzung : Bool) (bebaut kleingaerten : Nat) (ganzjaehrig : Bool) (flaechenFuer : Nat) : Option Nat :=
  if kleingaerten < bebaut then none
  else if neufestsetzung && ueberwiegendBebaut bebaut kleingaerten then
    some (kleingartenBedarf ganzjaehrig kleingaerten - flaechenFuer)
  else some 0

/-! ## Sätze -/

/-- Mehr Einheiten, Fläche oder Personen verlangen nie weniger Stellplätze (für Z 2 bis 6). -/
theorem bedarf_monoton_einheiten (a b : Nat) (h : a ≤ b) :
    (zahlRechnerisch (.beherbergung a)).unten ≤ (zahlRechnerisch (.beherbergung b)).unten ∧
    (zahlRechnerisch (.heimMitWohneinheiten a)).unten ≤ (zahlRechnerisch (.heimMitWohneinheiten b)).unten ∧
    (zahlRechnerisch (.heimOhneWohneinheiten a)).unten ≤ (zahlRechnerisch (.heimOhneWohneinheiten b)).unten ∧
    (zahlRechnerisch (.betriebsartig a)).unten ≤ (zahlRechnerisch (.betriebsartig b)).unten ∧
    (zahlRechnerisch (.veranstaltung a)).unten ≤ (zahlRechnerisch (.veranstaltung b)).unten := by
  simp only [zahlRechnerisch, regelbedarf]
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> omega

/-- Die Spanne eines Bades ist nie verkehrt herum. -/
theorem bad_unten_le_oben (k c wk wc : Nat) :
    (zahlRechnerisch (.bad k c wk wc)).unten ≤ (zahlRechnerisch (.bad k c wk wc)).oben := by
  simp only [zahlRechnerisch, badGetrennt, badGemeinsam]
  omega

/-- Die getrennte und die gemeinsame Zählung unterscheiden sich um höchstens einen Stellplatz. -/
theorem bad_unterschied_hoechstens_eins (k c : Nat) : badGemeinsam k c ≤ badGetrennt k c + 1 := by
  simp only [badGemeinsam, badGetrennt]
  omega

/-- 5 Kabinen und 15 Kästchen: getrennt keiner, gemeinsam einer. -/
theorem baeder_getrennt_oder_gemeinsam : zahl (.bad 5 15 0 0) = some ⟨0, 1⟩ := by decide

/-- Eine Wechselkabine verlangt einen ganzen Stellplatz, eine gewöhnliche Kabine nicht. -/
theorem wechselkabine_je_eine : zahl (.bad 0 0 1 1) = some ⟨2, 2⟩ ∧ zahl (.bad 1 1 0 0) = some ⟨0, 0⟩ := by decide

/-- Ist die ganze Fläche Unterrichtsfläche, ist kein Stellplatz verlangt; dieselbe Fläche als Büro verlangt ihn. -/
theorem bildung_ohne_unterricht (m2 : Nat) :
    zahl (.bildung m2 m2) = some ⟨0, 0⟩ ∧ (100 ≤ m2 → 1 ≤ (zahlRechnerisch (.betriebsartig m2)).unten) := by
  constructor
  · simp [zahl, Nutzung.moeglich, zahlRechnerisch, regelbedarf]
  · intro h
    simp only [zahlRechnerisch, regelbedarf]
    omega

/-- Der Busstellplatz ist nie häufiger verlangt als ein gewöhnlicher Stellplatz. -/
theorem bus_hoechstens_pkw (e : Nat) : busstellplaetze e ≤ (zahlRechnerisch (.beherbergung e)).unten := by
  simp only [zahlRechnerisch, busstellplaetze]
  omega

/-- Kultische und Bestattungsanlagen verlangen keinen Stellplatz, in jeder Zone (§ 50 Abs 4 Z 2). -/
theorem kult_befreit (z : Zone) : zonenBedarf z .kultOderBestattung = some ⟨0, 0⟩ := by
  cases z <;> decide

/-- Ganzjähriges Wohnen verlangt nie weniger Kleingartenstellplätze als das übrige Kleingartengebiet. -/
theorem ganzjaehrig_mehr (n : Nat) : kleingartenBedarf false n ≤ kleingartenBedarf true n := by
  simp only [kleingartenBedarf, Bool.false_eq_true, ite_false, ite_true]
  omega

/-- Ohne Neufestsetzung wird nie gestundet. -/
theorem ohne_neufestsetzung_keine_stundung (b n f : Nat) (g : Bool) (h : b ≤ n) : gestundet false b n g f = some 0 := by
  simp [gestundet, Nat.not_lt.mpr h]

/-- Gestundet wird nur bei überwiegend bebauten Kleingärten: genau die Hälfte bebaut genügt nicht, eine mehr genügt. -/
theorem kleingarten_gestundet :
    gestundet true 5 10 true 4 = some 0 ∧ gestundet true 6 10 true 4 = some 6 ∧ gestundet true 6 10 true 10 = some 0 ∧
      gestundet true 10 10 true 4 = some 6 ∧ gestundet true 11 10 true 4 = none := by
  decide

/-! ## Beispiele (beide Seiten der Grenzen) -/

example : zahl (.beherbergung 4) = some ⟨0, 0⟩ ∧ zahl (.beherbergung 5) = some ⟨1, 1⟩ ∧ busstellplaetze 29 = 0 ∧
    busstellplaetze 30 = 1 := by decide

example : zahl (.heimMitWohneinheiten 9) = some ⟨0, 0⟩ ∧ zahl (.heimMitWohneinheiten 10) = some ⟨1, 1⟩ ∧
    zahl (.heimOhneWohneinheiten 299) = some ⟨0, 0⟩ ∧ zahl (.heimOhneWohneinheiten 300) = some ⟨1, 1⟩ := by decide

example : zahl (.veranstaltung 49) = some ⟨0, 0⟩ ∧ zahl (.veranstaltung 50) = some ⟨1, 1⟩ ∧
    zahl (.betriebsartig 99) = some ⟨0, 0⟩ ∧ zahl (.betriebsartig 100) = some ⟨1, 1⟩ ∧
    zahl (.bildung 1000 700) = some ⟨3, 3⟩ := by decide

/-- Mehr Unterrichtsfläche als Aufenthaltsfläche ist unmöglich. -/
example : zahl (.bildung 700 700) = some ⟨0, 0⟩ ∧ zahl (.bildung 700 701) = none ∧
    bedarf ⟨2026, 12, 24⟩ false (.bildung 700 701) = none ∧ zonenBedarf .eins (.bildung 700 701) = none := by decide

example : zahl (.bad 10 30 0 0) = some ⟨2, 2⟩ ∧ zahl (.bad 9 29 0 0) = some ⟨0, 1⟩ := by decide

/-- 500 Personen in Zone 1: zehn Stellplätze, zu 70 vH genau sieben. -/
example : zonenBedarf .eins (.veranstaltung 500) = some ⟨7, 7⟩ := by decide

example : kleingartenBedarf true 4 = 4 ∧ kleingartenBedarf false 4 = 0 ∧ kleingartenBedarf false 5 = 1 := by decide

example : bedarf ⟨2023, 12, 13⟩ false (.beherbergung 10) = none ∧
    bedarf ⟨2023, 12, 14⟩ false (.beherbergung 10) = some ⟨2, 2⟩ ∧
    bedarf ⟨2026, 12, 24⟩ true (.beherbergung 10) = none := by decide

end AustrianLawLean.WrGarG.Gebaeudearten

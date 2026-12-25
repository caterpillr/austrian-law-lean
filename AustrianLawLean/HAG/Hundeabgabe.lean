import AustrianLawLean.GemeindeAbg.Hundeabgabe

/-!
# Wiener Hundeabgabegesetz: Abgabepflicht und Höchstbeträge (§§ 1, 2, 3, 5 HAG)

Fassung: RIS, geltende Fassung am 4. Dezember 2026 (Landesrecht Wien, Gesetzesnummer 20000125). § 1
(`LWI40002428`), § 2 (`LWI40015639`), § 3 bis 31. Dezember 2026 (`LWI40016422`), § 3 ab 1. Jänner 2027
(`LWI40018012`, bereits kundgemacht), § 5 (`LWI40013201`).

Zitate:
* **§ 1:** „Die Gemeinde wird ermächtigt, für das Halten von Wachhunden und Hunden, die in Ausübung eines
  Berufes oder Erwerbes gehalten werden, nach Maßgabe der folgenden Bestimmungen eine Abgabe
  auszuschreiben.“
* **§ 2 Abs 1 und 2:** „Die Abgabe ist für jeden im Gebiet der Gemeinde gehaltenen Hund, der mehr als
  drei Monate alt ist, zu entrichten.“ und „Abgabepflichtig ist der Hundehalter; Hundehalter ist jene
  Person, die im eigenen Namen darüber zu entscheiden hat, wie der Hund zu betreuen, zu verwahren oder zu
  beaufsichtigen ist.“
* **§ 2 Abs 5 und 6:** „Hat der Hundehalter das 18. Lebensjahr noch nicht vollendet, sind die gesetzlichen
  Vertreter abgabepflichtig.“ und „Der Eigentümer des Hundes ist neben dem Hundehalter Gesamtschuldner.“
* **§ 3 Satz 1 und 2 bis 31. Dezember 2026:** „Wird von einem Hundehalter nur ein Hund gehalten, so darf
  die Abgabe für diesen Hund nicht höher als mit 72,67 Euro pro Kalenderjahr festgesetzt werden. Werden
  von einem Hundehalter mehrere Hunde gehalten, so darf die Abgabe für den zweiten und jeden weiteren
  Hund nicht höher als mit 109 Euro pro Kalenderjahr festgesetzt werden.“
* **§ 3 Abs 1 ab 1. Jänner 2027:** „Wird von einem Hundehalter nur ein Hund gehalten, so darf die Abgabe
  für diesen Hund nicht höher als mit 120 Euro pro Kalenderjahr festgesetzt werden. Werden von einem
  Hundehalter mehrere Hunde gehalten, so darf die Abgabe für den zweiten und jeden weiteren Hund nicht
  höher als mit 160 Euro pro Kalenderjahr festgesetzt werden. Werden hundeführscheinpflichtige Hunde und
  Kreuzungen dieser Hunde untereinander bzw. mit anderen Hunden im Sinne des § 5a Wiener Tierhaltegesetzes“
  […] „gehalten, so darf die Abgabe nicht höher als das Doppelte des im ersten Satz angeführten
  Höchstbetrages pro Kalenderjahr festgesetzt werden.“
* **§ 3 Abs 2 ab 1. Jänner 2027** (Valorisierung, Auszug): „Der Magistrat hat die Beträge nach Abs. 1
  anzuheben bzw. zu verringern, wenn sich der von der Bundesanstalt Statistik Österreich verlautbarte
  und im Amtsblatt der Stadt Wien kundgemachte Verbraucherpreisindex 2020 (VPI 2020) oder ein an dessen
  Stelle tretender Index erstmalig seit 1. Jänner 2027 und in weiterer Folge seit der letzten Änderung
  der Beträge zum Stichtag 30. Juni eines Jahres um mindestens 3 % (Schwellenwert) erhöht oder vermindert
  hat.“
* **§ 5 Abs 1 und 2:** „Handlungen oder Unterlassungen, durch welche die Abgabe verkürzt wird, sind als
  Verwaltungsübertretungen mit Geldstrafen bis 3 500 Euro zu bestrafen“ […]. „Übertretungen des § 4
  dieses Gesetzes und Übertretungen der auf Grund dieses Gesetzes erlassenen Verordnungen, in denen keine
  Handlung oder Unterlassung liegt, durch welche die Abgabe verkürzt wird, sind als
  Verwaltungsübertretungen mit Geldstrafen bis zu 420 Euro zu bestrafen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Dazu die Wiener Hundeabgabeverordnung des Gemeinderates (Gemeinderecht, RIS-Dokument
`GEMRE_WI_90101_F060_020_2024`, abgerufen am 25. Dezember 2026; `stand/` kennt Gemeinderecht nicht,
das Zitat-Gate prüft diese Stellen daher nicht; sie stehen in ‚…‘):
* **§ 1:** ‚Für das Halten von Hunden, mit Ausnahme von Blindenführhunden, wird nach Maßgabe der folgenden
  Bestimmungen im Gebiet der Stadt Wien eine Abgabe erhoben.‘
* **§ 3 Abs 1** (Auszug): ‚Die Hundehalter haben Hunde innerhalb von 14 Tagen, nachdem diese das Alter von drei
  Monaten erreicht haben beziehungsweise in das Gebiet der Stadt Wien gebracht wurden, beim Magistrat
  anzumelden‘.
* **§ 5 Abs 1:** von der Abgabepflicht ausgenommen sind Bund und Gemeinde Wien (Z 1), Völkerrecht (Z 2),
  Tierschutzvereine (Z 3), Tierhändler (Z 4), Halter von Hunden zum Schutz hilfloser Personen, zur
  Kompensierung einer Behinderung oder zur Therapie (Z 5), Rettungshunde (Z 6) und ab 1. Jänner 2023 aus Wiener
  Tierheimen erworbene Hunde für die ersten drei Kalenderjahre (Z 7). § 5 Abs 6: nach freiwillig
  bestandenem Hundeführschein ein Jahr befreit, je Hund einmal.

## Rechtsprechung

Abgefragt: `ris.py judikatur "Hundeabgabegesetz §3"`, `"HundeabgabeG Wr §3"` und `"Wr HundeabgabeG §3"`
beim VwGH: jeweils 0 Treffer. Keine Rechtsprechung zitiert.

## Befunde

* **Höchstbetrag, nicht Abgabe (`hoechstbetrag`):** Das Gesetz nennt Beträge, die die Abgabe „nicht
  höher“ sein darf; die tatsächliche Abgabe setzt die Gemeinde (Verordnung) fest. Das Modell gibt nur
  die Obergrenze an.
* **Neue Fassung nie niedriger (`fassung_2027_nie_niedriger`):** Die Höchstbeträge ab 1. Jänner 2027
  (120 und 160 Euro) sind für jeden Hund mindestens so hoch wie bis 31. Dezember 2026 (72,67 und
  109 Euro).
* **Listenhunde ab 2027 doppelt (`listenhund_ab_2027_doppelt`):** Für hundeführscheinpflichtige Hunde
  gilt ab 2027 das Doppelte des Betrags für den ersten Hund (240 Euro); bis 2026 gab es keinen Aufschlag
  (`listenhund_2026_kein_aufschlag`). Das Modell liest den Satz je Hund (Lesart ohne Rechtsprechung, siehe
  unten).
* **Vertreter und Eigentümer (`schuldner_minderjaehriger_halter`):** Ein minderjähriger Halter schuldet
  nicht selbst; die gesetzlichen Vertreter sind abgabepflichtig. Ist der Eigentümer nicht der Halter,
  ist er Gesamtschuldner.

**Annahmen:** Beträge in Cent. Die Reihung („den zweiten und jeden weiteren Hund“) zählt ein Parameter
`reihe` (1 für den ersten Hund). Lesart (nicht aus Rechtsprechung): Die Verdoppelung für
hundeführscheinpflichtige Hunde gilt je betroffenem Hund, unabhängig von seiner Reihung. Der Wortlaut
(„Werden … gehalten, so darf die Abgabe nicht höher als das Doppelte“) lässt auch eine Auslegung auf alle
Hunde des Halters zu; das ist offen. Für die Lesart je Hund spricht: Ein Gesamtdeckel von 240 Euro für alle
Hunde eines Halters würde bei einem hundeführscheinpflichtigen Hund neben einem gewöhnlichen Hund die
Summe der Höchstbeträge (120 plus 160 Euro) unterschreiten. Alter: `alterMonate` zählt ganze Monate;
„mehr als drei Monate alt“ wird als 4 oder mehr ganze Monate gelesen (ein Hund von drei Monaten und
einigen Tagen gilt im Modell noch als nicht abgabepflichtig).

## Nicht modelliert

* Die Valorisierung nach § 3 Abs 2 und 3 (VPI-Schwelle, Rundung auf 10 Cent): Der künftige Betrag
  hängt vom Index ab.
* Beginn und Ende der Abgabepflicht (§ 2 Abs 4), Ausnahmen und Befreiungen des Gesetzes (§ 4, § 4a), die
  Sätze und Ermäßigungen der Verordnung, Verfahren
  (formlose Zahlungsaufforderung), die Abgabe für Hunde, die nicht als
  Wach- oder Berufshunde gehalten werden (§ 5 Abs 3, Verweis auf § 7 Abs 5 F-VG), Ersatzfreiheitsstrafen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1, 2, 3 (Fassungen bis 2026 und ab 2027), 5 Hundeabgabegesetz Wien | `fassung_2027_nie_niedriger`, `listenhund_ab_2027_doppelt`, `listenhund_2026_kein_aufschlag`, `schuldner_minderjaehriger_halter`

namespace AustrianLawLean.HAG.Hundeabgabe

/-- Die beiden Fassungen des § 3: bis 31. Dezember 2026 und ab 1. Jänner 2027. -/
inductive Fassung where
  /-- Fassung `LWI40016422`, bis 31. Dezember 2026. -/
  | bis2026
  /-- Fassung `LWI40018012`, ab 1. Jänner 2027. -/
  | ab2027
  deriving DecidableEq, Repr

/-- § 2 Abs 1: Abgabepflichtig ist der Hund, wenn er mehr als drei Monate alt ist. -/
def hundAbgabepflichtig (alterMonate : Nat) : Bool := 3 < alterMonate

/-- § 3: Höchstbetrag der Abgabe in Cent je Kalenderjahr für den Hund an Stelle `reihe` (1 für den ersten
    Hund, ab 2 „zweiter und jeder weitere“). Ab 2027 gilt für hundeführscheinpflichtige Hunde das
    Doppelte des Betrags für den ersten Hund. -/
def hoechstbetrag (f : Fassung) (reihe : Nat) (fuehrscheinpflichtig : Bool) : Nat :=
  match f with
  | .bis2026 => if reihe ≤ 1 then 7267 else 10900
  | .ab2027 =>
      if fuehrscheinpflichtig then 2 * 12000
      else if reihe ≤ 1 then 12000 else 16000

/-- § 2 Abs 5: Ist der Halter minderjährig, sind die gesetzlichen Vertreter abgabepflichtig. -/
def vertreterAbgabepflichtig (halterAlterJahre : Nat) : Bool := halterAlterJahre < 18

/-- § 2 Abs 2: Der Halter ist abgabepflichtig, wenn er volljährig ist. -/
def halterAbgabepflichtig (halterAlterJahre : Nat) : Bool := 18 ≤ halterAlterJahre

/-- § 2 Abs 6: Der Eigentümer ist neben dem Halter Gesamtschuldner, wenn er nicht selbst der Halter ist. -/
def eigentuemerGesamtschuldner (eigentuemerIstHalter : Bool) : Bool := !eigentuemerIstHalter

/-- § 5 Abs 1 und 2: Höchststrafe in Cent: 3 500 Euro bei Verkürzung der Abgabe, sonst 420 Euro (bei
    Übertretung des § 4 oder der Verordnungen). -/
def hoechststrafe (verkuerzung : Bool) : Nat := if verkuerzung then 350000 else 42000

/-- Höchstbetrag für alle Hunde eines Halters: Der erste Hund hat Reihe 1, jeder weitere Reihe 2.
    Jeder Eintrag der Liste sagt, ob der Hund hundeführscheinpflichtig ist. -/
def summeHoechst (f : Fassung) : List Bool → Nat
  | [] => 0
  | l :: ls => hoechstbetrag f 1 l + (ls.map fun x => hoechstbetrag f 2 x).foldl (· + ·) 0

/-- Befund: Die Höchstbeträge ab 2027 sind für jeden Hund mindestens so hoch wie bis 2026. -/
theorem fassung_2027_nie_niedriger (reihe : Nat) (l : Bool) :
    hoechstbetrag .bis2026 reihe l ≤ hoechstbetrag .ab2027 reihe l := by
  by_cases h : reihe ≤ 1 <;> cases l <;> simp [hoechstbetrag, h]

/-- Befund: Ab 2027 ist der Höchstbetrag für einen hundeführscheinpflichtigen Hund das Doppelte des
    Betrags für den ersten Hund (240 Euro), unabhängig von der Reihung. -/
theorem listenhund_ab_2027_doppelt (reihe : Nat) :
    hoechstbetrag .ab2027 reihe true = 2 * hoechstbetrag .ab2027 1 false := by
  simp [hoechstbetrag]

/-- Befund: Bis 31. Dezember 2026 gibt es für hundeführscheinpflichtige Hunde keinen Aufschlag. -/
theorem listenhund_2026_kein_aufschlag (reihe : Nat) :
    hoechstbetrag .bis2026 reihe true = hoechstbetrag .bis2026 reihe false := by
  rfl

/-- Befund: Ein minderjähriger Halter schuldet nicht, seine Vertreter schon; ein volljähriger
    Halter schuldet, seine Vertreter nicht. -/
theorem schuldner_minderjaehriger_halter (a : Nat) :
    halterAbgabepflichtig a = !vertreterAbgabepflichtig a := by
  unfold halterAbgabepflichtig vertreterAbgabepflichtig
  by_cases h : a < 18 <;> simp [h] <;> omega

/-- Befund: Ein zweiter Hund kostet bis zum Höchstbetrag mehr als der erste; zwei gewöhnliche Hunde 2027
    höchstens 280 Euro, ein gewöhnlicher und ein hundeführscheinpflichtiger 360 Euro. -/
theorem summe_beispiele :
    summeHoechst .ab2027 [false, false] = 28000 ∧ summeHoechst .ab2027 [false, true] = 36000 ∧
    summeHoechst .bis2026 [false, false] = 18167 ∧ summeHoechst .bis2026 [] = 0 := by
  decide

/-- Beispiele: Jeder Ausgang der übrigen Entscheidungsfunktionen wird erreicht. -/
example :
    hundAbgabepflichtig 3 = false ∧ hundAbgabepflichtig 4 = true ∧
    hoechstbetrag .bis2026 1 false = 7267 ∧ hoechstbetrag .bis2026 2 false = 10900 ∧
    hoechstbetrag .ab2027 1 false = 12000 ∧ hoechstbetrag .ab2027 2 false = 16000 ∧
    hoechstbetrag .ab2027 1 true = 24000 ∧
    vertreterAbgabepflichtig 17 = true ∧ halterAbgabepflichtig 18 = true ∧
    eigentuemerGesamtschuldner false = true ∧ eigentuemerGesamtschuldner true = false ∧
    hoechststrafe true = 350000 ∧ hoechststrafe false = 42000 := by
  decide

/-- Wiener Hundeabgabeverordnung § 3 Abs 1: Anmeldung binnen so vieler Tage, nachdem der Hund drei Monate alt ist
    oder nach Wien gebracht wurde. -/
def meldefristTage : Nat := 14

/-- Wiener Hundeabgabeverordnung § 3 Abs 1: ab diesem Alter in Monaten wird gemeldet. -/
def meldealterMonate : Nat := 3

/-- Wiener Hundeabgabeverordnung § 1 und § 5 Abs 1: wer ausgenommen ist (ohne Sätze und Nachweise). -/
def befreiungenVerordnung : List GemeindeAbg.Hundeabgabe.Grund :=
  [.blindenOderHilflose, .assistenz, .therapie, .rettungshund, .tierheimUebernahme, .tierschutzverein, .tierhaendler,
   .verwaltung, .voelkerrecht]

/-- Wiener Hundeabgabeverordnung § 5 Abs 6: Jahre ohne Abgabe nach dem freiwilligen Hundeführschein. -/
def befreiungsjahreNachHundefuehrschein : Nat := 1

/-- Beispiel: die Zahlen der Verordnung. -/
example : meldefristTage = 14 ∧ meldealterMonate = 3 ∧ befreiungenVerordnung.length = 9 ∧
    befreiungsjahreNachHundefuehrschein = 1 := by decide

end AustrianLawLean.HAG.Hundeabgabe

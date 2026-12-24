import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Flurverfassung.Zustimmung
import AustrianLawLean.Flurverfassung.Fassung

/-!
# Vorarlberger Flurverfassungsgesetz: Zustimmung nach Fläche, Einzelteilung, Antragsfrist des Naturschutzanwalts

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Flurverfassungsgesetz (Vorarlberg; Gesetzesnummer 20000588), Gesamtfassung abgerufen am 24. Dezember 2026, Stammfassung
(Vorarlberg) 6. Februar 1979. Dokumentnummern: § 15 `LVB40007694`, § 16a `LVB40045101`, § 16b `LVB40045093`, § 22 `LVB40007761`,
§ 40 `LVB40007708`.

Wortlaut (Auszug):

* § 22 Abs 1 lit d: „mindestens zwei Drittel der Parteien, gewichtet nach der Fläche ihrer Abfindungsgrundstücke, der vorläufigen
  Übernahme zugestimmt haben, wobei diejenigen, die keine Erklärung abgeben, als zustimmend zu werten sind.“
* § 40 Abs 3: „mindestens ein Drittel, bei Waldgrundstücken mindestens zwei Drittel der bekannten Teilgenossen hiefür erklären.“
* § 16b Abs 2 Satz 1: „Der Naturschutzanwalt kann innerhalb von sechs Wochen ab Zustellung die Feststellung beantragen, ob für
  das Vorhaben eine Umweltverträglichkeitsprüfung nach diesem Gesetz durchzuführen ist.“

Modelliert werden drei Stellen: das Zustimmungsquorum zur vorläufigen Übernahme, gewichtet nach der Fläche (§ 22 Abs 1 lit d),
das Quorum der Einzelteilung (§ 40 Abs 3) und die Frist des Naturschutzanwalts für den Antrag auf Feststellung der UVP-Pflicht
(§ 16b Abs 2). Die Umlage nach dem Wert der Abfindungsansprüche (§ 15 Abs 2) steht im Baustein `Flurverfassung/Umlage.lean`,
die UVP-Schwellen (§ 16a Abs 2) im Baustein `Flurverfassung/UVP.lean`.

## Geltungsbeginn

Nach RIS „ab“: § 15, § 40 seit der Stammfassung vom 6. Februar 1979; § 22 seit 1. Jänner 2014 (Gewichtung nach Fläche, davor
`offen`, Funktion `zustimmungFlaecheAm`); § 16a und § 16b seit 16. Juli 2025 (Anmerkung: zuletzt geändert durch LGBl. Nr. 37/2025;
davor `offen`, Funktion `antragInFristAm`). Gelesen: § 111 (Inkrafttreten, Übergang vom Gesetz von 1921), § 113 Abs 1 (Novelle
LGBl. Nr. 4/2022, in Kraft 1. Juli 2022), § 109 Abs 1 (Übertretungen) und § 92 (Übergangsverfügungen). Die Vorfassungen von § 16a
und § 16b (vor 2025) sind nicht gelesen.

## Lesarten

* **Gewicht Fläche (Lesart):** „gewichtet nach der Fläche ihrer Abfindungsgrundstücke“ wird so gelesen, dass jede Partei mit der
  Fläche ihrer Abfindungsgrundstücke zählt (in Ar), nicht mit einer Stimme.
* **Teilgenossen gezählt nach Köpfen (Lesart):** „der bekannten Teilgenossen“ wird als Zahl der Personen gelesen, die bekannt sind;
  das Gesetz sagt nicht, ob Miteigentümer einzeln zählen.
* **Sechs Wochen in Tagen (Lesart):** Das Modell rechnet sechs Wochen als 42 Tage ab der Zustellung. Der Wortlaut sagt nicht, ob der
  Tag der Zustellung mitzählt; das Modell nimmt die Zahl der Tage als Eingabe und rechnet keinen Kalendertag.

## Rechtsprechung

Abgefragt: `ris.py judikatur "Flurverfassungsgesetz" --gericht Lvwg` (0 Treffer) und `judikatur "Flurverfassungs-Landesgesetz" --gericht Vwgh` (0 Treffer). Zu § 16b Abs 2, § 22 Abs 1 lit d und § 40 Abs 3 gibt es also keine Entscheidung unter diesen Abfragen; das Modell folgt dem Wortlaut.

## Befunde

* **Gewichtung ändert das Ergebnis (`flaeche_nicht_koepfe`):** Eine Partei mit 70 von 100 Ar erreicht das Quorum nach Fläche
  allein; nach Köpfen (eins von drei) wäre es verfehlt. Die Zählweise entscheidet.
* **Einzelteilung mit einem Drittel (`einzelteilung_grenze`):** Bei sechs bekannten Teilgenossen genügen zwei Erklärungen, eine nicht;
  im Wald genügen vier, drei nicht (zwei Drittel).
* **Antragsfrist 42 Tage (`antrag_frist_grenze`):** Ein Antrag am 42. Tag nach Zustellung ist rechtzeitig, am 43. nicht mehr. Gerechnet
  werden nur Tage: fällt der 42. Tag auf einen Samstag, Sonntag oder Feiertag, verschiebt § 33 Abs 2 AVG das Ende, falls das AVG
  gilt. Das ist nicht geprüft und nicht gerechnet (offen).

## Nicht modelliert

* § 16a Abs 2 letzter Satz (UVP auch bei Änderung oder Erweiterung eines Plans): nicht modelliert.
* § 16b Abs 2 Satz 2 (die Behörde entscheidet binnen drei Monaten) und § 16b Abs 1 (Information der Behörden): nicht modelliert.
  Die drei Monate sind eine Monatsfrist ohne Fristende-Baustein im Modell.
* § 22 Abs 1 lit a bis c und § 22 Abs 2 (Abstecken, Erläuterung der Abfindungen): nicht modelliert.
* § 40 Abs 1 und 2 (Verweis auf § 36 Abs 3, die wirtschaftlichen Voraussetzungen der Einzelteilung): nicht modelliert.
* § 40 Abs 3 Satz 2 (Ausscheidung einzelner Mitglieder: der Antrag der Ausscheidenden genügt): nicht modelliert; die Funktion
  `einzelteilungZustimmung` gilt nur für die Auflösung.
* § 62 (Ausgleichung nicht berücksichtigter Verhältnisse) und § 73 (Satzungen der Agrargemeinschaften): nicht modelliert.
* Die Fassungen des Gesetzes und die Übergangsbestimmungen: nicht untersucht; das Modell gilt für die Fassung vom 24. Dezember 2026.
-/

-- Modultabelle: § 22 Abs 1 lit d, § 40 Abs 3, § 16b Abs 2 Vbg. FlurverfassungsG (Zustimmung nach Fläche, Einzelteilung, Antragsfrist) | `flaeche_nicht_koepfe`, `einzelteilung_grenze`, `antrag_frist_grenze`

namespace AustrianLawLean.VbgFLG.Verfahren

open AustrianLawLean.Flurverfassung.Zustimmung (zweiDrittelZustimmung)

/-- § 22 Abs 1 lit d Vbg.: mindestens zwei Drittel, gewichtet nach der Fläche der Abfindungsgrundstücke (Lesart: Fläche in Ar).
`flaecheZustimmend` ist die Fläche der zustimmenden und schweigenden Parteien, `flaecheGesamt` die aller Übernehmenden. -/
def zweiDrittelFlaeche (flaecheZustimmend flaecheGesamt : Nat) : Bool :=
  decide (2 * flaecheGesamt ≤ 3 * flaecheZustimmend)

/-- Zustimmung nach Fläche für einen Stichtag (§ 22 Abs 1 lit d): die Fassung mit der Gewichtung nach Fläche gilt ab dem
1. Jänner 2014 (RIS „ab“ von § 22); davor `offen`. -/
def zustimmungFlaecheAm (stichtag flaecheZustimmend flaecheGesamt : Nat) : AustrianLawLean.Grundlagen.Wertung.Wertung :=
  AustrianLawLean.Flurverfassung.Fassung.ausFassung 20140101 stichtag
    (AustrianLawLean.Grundlagen.Wertung.Wertung.ofBool (zweiDrittelFlaeche flaecheZustimmend flaecheGesamt))

/-- § 40 Abs 3 Vbg.: Einzelteilung, wenn mindestens ein Drittel der bekannten Teilgenossen die Auflösung erklärt
(`3 · erklaert ≥ bekannt`). Bei Waldgrundstücken zwei Drittel (`waldZweiDrittel`). -/
def einzelteilungZustimmung (erklaert bekannt : Nat) (wald : Bool) : Bool :=
  if wald then decide (2 * bekannt ≤ 3 * erklaert) else decide (bekannt ≤ 3 * erklaert)

/-- § 16b Abs 2 Satz 1 Vbg.: Antrag des Naturschutzanwalts innerhalb von sechs Wochen (42 Tage) ab Zustellung (Lesart, siehe
Dateikopf): `tage ≤ 42`. -/
def antragInFrist (tageNachZustellung : Nat) : Bool :=
  decide (tageNachZustellung ≤ 42)

/-- Stichtag vor 2014: die Gewichtung nach Fläche ist offen, auch wenn 70 von 100 Ar genügen würden. -/
theorem zustimmung_flaeche_vor_2014 : zustimmungFlaecheAm 20131231 70 100 = .offen :=
  AustrianLawLean.Flurverfassung.Fassung.ausFassung_vor _

/-- Gewicht nach Fläche (§ 22 Abs 1 lit d): eine Partei mit 70 von 100 Ar genügt allein, nach Köpfen (eins von drei) nicht. -/
theorem flaeche_nicht_koepfe :
    zweiDrittelFlaeche 70 100 = true ∧ zweiDrittelZustimmung 1 2 0 = false := by
  decide

/-- Gewicht nach Fläche, Grenze: 66 von 100 Ar genügen nicht (2 · 100 > 3 · 66), 67 genügen (2 · 100 ≤ 3 · 67 = 201). -/
theorem flaeche_grenze :
    zweiDrittelFlaeche 66 100 = false ∧ zweiDrittelFlaeche 67 100 = true := by
  decide

/-- Einzelteilung (§ 40 Abs 3): sechs bekannte Teilgenossen, zwei Erklärungen genügen, eine nicht; im Wald vier, drei nicht. -/
theorem einzelteilung_grenze :
    einzelteilungZustimmung 2 6 false = true ∧ einzelteilungZustimmung 1 6 false = false ∧
    einzelteilungZustimmung 4 6 true = true ∧ einzelteilungZustimmung 3 6 true = false := by
  decide

/-- Frist des Naturschutzanwalts für einen Stichtag (§ 16b Abs 2, Fassung ab 16. Juli 2025): davor `offen`. -/
def antragInFristAm (stichtag tage : Nat) : AustrianLawLean.Grundlagen.Wertung.Wertung :=
  AustrianLawLean.Flurverfassung.Fassung.ausFassung 20250716 stichtag
    (AustrianLawLean.Grundlagen.Wertung.Wertung.ofBool (antragInFrist tage))

/-- Stichtag vor dem 16. Juli 2025: die Frist ist offen, auch am 42. Tag. -/
theorem antrag_frist_vor_2025 : antragInFristAm 20250715 42 = .offen :=
  AustrianLawLean.Flurverfassung.Fassung.ausFassung_vor _

/-- Frist des Naturschutzanwalts (§ 16b Abs 2): am 42. Tag rechtzeitig, am 43. nicht mehr. -/
theorem antrag_frist_grenze : antragInFrist 42 = true ∧ antragInFrist 43 = false := by
  decide

end AustrianLawLean.VbgFLG.Verfahren

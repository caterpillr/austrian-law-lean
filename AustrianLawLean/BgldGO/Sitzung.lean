import AustrianLawLean.GemeindeOrdnung.Sitzungsfristen
import AustrianLawLean.BgldGO.Gemeinderat

/-!
# Burgenländische Gemeindeordnung 2003: Einberufung auf Verlangen, Tagesordnung, Verhandlungsschrift

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Burgenländische Gemeindeordnung 2003, Gesetzesnummer 20000221, Fassung vom 25. Dezember 2026, CC BY 4.0.
Fassung: § 36 (`LBG40028814`, früher `LBG40018428`), § 38 (`LBG40018429`), § 45 (`LBG40018432`).

Zitate (wörtlich, Auszüge):

* **§ 36 Abs 2:** „Der Bürgermeister hat den Gemeinderat einzuberufen, wenn es wenigstens von einem Viertel der
  Gemeinderatsmitglieder oder von der Aufsichtsbehörde unter Bekanntgabe wenigstens eines Tagesordnungspunkts schriftlich
  verlangt wird. Die Einberufung des Gemeinderats und die Abhaltung dieser Sitzung hat innerhalb von 16 Tagen ab Einlangen des
  Verlangens zu erfolgen“
* **§ 36 Abs 2 (bis 11. Dezember 2025):** „Der Bürgermeister hat den Gemeinderat innerhalb von acht Tagen einzuberufen“ und
  „Diese Sitzung ist spätestens innerhalb von weiteren acht Tagen abzuhalten.“
* **§ 38 Abs 2:** „Gegenstände, die nicht auf der Tagesordnung stehen, können nur dann behandelt werden, wenn der Gemeinderat
  dies einstimmig beschließt.“
* **§ 38 Abs 4:** „Zudem kann jede Gemeinderatspartei mit schriftlicher Zustimmung aller ihrer Mitglieder die Aufnahme eines
  Tagesordnungspunkts je Sitzung verlangen.“
* **§ 45 Abs 4:** „Die Verhandlungsschrift ist binnen acht Tagen nach der Sitzung in Reinschrift zu übertragen“ und „Jeder
  Gemeinderatspartei ist binnen weiterer acht Tage nach Übertragung eine Ausfertigung der Verhandlungsschrift kostenlos
  zuzusenden.“
* **§ 45 Abs 5:** „Die Verhandlungsschrift ist mindestens acht Tage vor der nächsten Sitzung des Gemeinderats während der
  Amtsstunden im Gemeindeamt zur Einsicht für die Mitglieder des Gemeinderats aufzulegen.“

## Geltungsbeginn

§ 36 ist in zwei Fassungen modelliert: `LBG40018428` (2. Oktober 2017 bis 11. Dezember 2025: acht Tage zur Einberufung und
weitere acht bis zur Sitzung) und `LBG40028814` (ab 12. Dezember 2025: zusammen 16 Tage). §§ 38 und 45 gelten in dieser Fassung
ab 2. Oktober 2017. Jede Funktion nimmt den Stichtag (Einlangen des Verlangens oder Sitzungstag) und antwortet für einen früheren
Tag mit `none`.

## Rechtsprechung

VwGH 20. November 2018, Ra 2016/16/0042 (ECLI:AT:VWGH:2018:RA2016160042.L03): »Die Regelung des § 38 Abs. 1 und 2 iVm § 36 Abs. 3 Bgld. GemO zielt auf das mängelfreie Zustandekommen der Willensbildung des Gemeinderates ab.«
Nach demselben Erkenntnis (ECLI:AT:VWGH:2018:RA2016160042.L04) genügt ein Sammeltitel wie »Diverse Kanalangelegenheiten« nicht,
um die Entscheidung über Berufungen gegen Kanalbenützungsgebührenbescheide anzukündigen. Ob ein Tagesordnungspunkt ausreicht,
ist deshalb im Modell die Tatsache `aufDerTagesordnung`. Abfrage „GdO Bgld 2003 §36“ (VwGH): 4 Rechtssätze (25. Dezember 2026).

## Befunde

* Seit dem 12. Dezember 2025 darf die Einberufung beliebig spät innerhalb der 16 Tage liegen; davor war nach acht Tagen Schluss
  (`neue_frist_weiter`). Wegen des Vorlaufs nach § 36 Abs 3 (am achten Tag vor der Sitzung) bleibt bei einer Sitzung am 16.
  Tag für die Einberufung in beiden Fassungen höchstens der achte Tag.
* Ein nicht angekündigter Gegenstand braucht Einstimmigkeit, anders als in anderen Ländern (`eine_gegenstimme_reicht`).

## Lesarten

* „einstimmig“: alle anwesenden Mitglieder stimmen zu (Stimmenthaltung gibt es nach § 42 nicht); eine Zählung ohne Anwesende ist
  `offen`.
* „je Sitzung“: jede Gemeinderatspartei höchstens einen Punkt je Sitzung.
* Die Frist in § 36 Abs 2: Tage nach dem Einlangen; „binnen weiterer acht Tage nach Übertragung“ ab dem Tag der Übertragung.

## Nicht modelliert

* § 36 Abs 1, 3a, 4 bis 6 (Zustellung, Hinterlegung, Festsetzung von Tag und Stunde).
* § 38 Abs 1a und 3 (Ankündigung, Kundmachung); die Aufzählung der unabsetzbaren Fälle wird als Tatsache geführt.
* § 45 Abs 1 bis 3, 6 bis 9 (Inhalt, Schriftführer, Einwendungen, Einsicht, Vorstand und Ausschüsse).
* Die Befangenheit (andere Paragraphen, nicht gelesen).
-/

-- Modultabelle: §§ 36 Abs 2, 38, 45 Abs 4 und 5 Bgld GemO | `neue_frist_weiter`, `eine_gegenstimme_reicht`

namespace AustrianLawLean.BgldGO.Sitzung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.GemeindeOrdnung.Sitzungsfristen
open AustrianLawLean.GemeindeOrdnung.Beschluss

/-- Beginn der früheren Fassung des § 36 und der geltenden Fassung der §§ 38 und 45. -/
def beginnAlt : Datum := ⟨2017, 10, 2⟩
/-- Beginn der geltenden Fassung des § 36. -/
def beginnNeu : Datum := ⟨2025, 12, 12⟩

/-! ## § 36 Abs 2: Fristen nach dem Verlangen -/

/-- § 36 Abs 2 Satz 1: schriftlich, mit wenigstens einem Tagesordnungspunkt, von einem Viertel oder der Aufsichtsbehörde. -/
def verlangenGueltig (schriftlich mitTagesordnungspunkt aufsichtsbehoerde : Bool) (verlangende mitglieder : Nat)
    (stichtag : Datum) : Option Wertung :=
  seit beginnAlt stichtag <|
    Wertung.und (Wertung.ofBool (schriftlich && mitTagesordnungspunkt))
      (Wertung.oder (Wertung.ofBool aufsichtsbehoerde)
        (AustrianLawLean.BgldGO.Gemeinderat.verlangenReicht verlangende mitglieder))

/-- § 36 Abs 2 Satz 2: Einberufung und Sitzung nach dem Einlangen. Die alte Fassung: Einberufung binnen acht Tagen, Sitzung binnen
weiterer acht Tage nach der Einberufung. Die neue: beides binnen 16 Tagen. -/
def fristGewahrt (einlangen einberufen sitzung : Datum) : Option Wertung :=
  seit beginnAlt einlangen <|
    if Datum.le beginnNeu einlangen then
      Wertung.und (binnenTagen einlangen einberufen 16) (binnenTagen einlangen sitzung 16)
    else
      Wertung.und (binnenTagen einlangen einberufen 8) (binnenTagen einberufen sitzung 8)

/-! ## § 38: Tagesordnung -/

/-- § 38 Abs 2: Ein nicht angekündigter Gegenstand wird behandelt, wenn der Gemeinderat es einstimmig beschließt. -/
def behandelbar (aufDerTagesordnung : Bool) (ja anwesend : Nat) (stichtag : Datum) : Option Wertung :=
  seit beginnAlt stichtag <|
    if aufDerTagesordnung then .ja
    else if anwesend = 0 ∨ anwesend < ja then .offen
    else Wertung.ofBool (decide (ja = anwesend))

/-- Wer die Aufnahme verlangt. -/
inductive Antragsteller where
  /-- Ein Viertel der Mitglieder. -/
  | mitglieder (verlangende mitglieder : Nat)
  /-- Der Ortsvorsteher; `betrifftOrtsteil` sagt, ob die Angelegenheit den Ortsverwaltungsteil berührt. -/
  | ortsvorsteher (betrifftOrtsteil : Bool)
  /-- Eine Gemeinderatspartei; `alleZugestimmt` schriftlich; `bisherInDerSitzung` verlangte Punkte vor diesem. -/
  | partei (alleZugestimmt : Bool) (bisherInDerSitzung : Nat)

/-- § 38 Abs 4: Der Gegenstand ist in die nächste Sitzung aufzunehmen. -/
def aufzunehmen (a : Antragsteller) (schriftlich imWirkungsbereich : Bool) (stichtag : Datum) : Option Wertung :=
  seit beginnAlt stichtag <|
    Wertung.und (Wertung.ofBool (schriftlich && imWirkungsbereich)) <|
      match a with
      | .mitglieder v m => pruefeZahl v m (mindestensEinTeil 4 v m)
      | .ortsvorsteher b => Wertung.ofBool b
      | .partei alle bisher => Wertung.ofBool (alle && bisher == 0)

/-! ## § 45: Verhandlungsschrift -/

/-- § 45 Abs 4 Satz 1: Reinschrift binnen acht Tagen nach der Sitzung. -/
def reinschriftRechtzeitig (sitzung reinschrift : Datum) : Option Wertung :=
  seit beginnAlt sitzung (binnenTagen sitzung reinschrift 8)

/-- § 45 Abs 4 Satz 2: Ausfertigung an jede Partei binnen weiterer acht Tage nach der Übertragung. -/
def zusendungRechtzeitig (reinschrift zugesandt : Datum) : Option Wertung :=
  seit beginnAlt reinschrift (binnenTagen reinschrift zugesandt 8)

/-- § 45 Abs 5: Auflegen mindestens acht Tage vor der nächsten Sitzung. -/
def auflegungRechtzeitig (auflegen naechsteSitzung : Datum) : Option Wertung :=
  seit beginnAlt naechsteSitzung (vorDemTagRueckwaerts naechsteSitzung auflegen 8)

/-! ## Sätze und Beispiele -/

/-- Am neunten Tag einberufen und am sechzehnten getagt (Montag, 1. März 2027): jetzt gewahrt, nach der alten Fassung nicht. -/
theorem neue_frist_weiter :
    fristGewahrt ⟨2027, 3, 1⟩ ⟨2027, 3, 10⟩ ⟨2027, 3, 17⟩ = some .ja ∧
    fristGewahrt ⟨2025, 3, 3⟩ ⟨2025, 3, 12⟩ ⟨2025, 3, 19⟩ = some .nein := by decide +kernel

/-- Die 16 Tage am Wort: am 17. Tag nicht mehr; vor der ersten modellierten Fassung `none`. -/
example : fristGewahrt ⟨2027, 3, 1⟩ ⟨2027, 3, 5⟩ ⟨2027, 3, 18⟩ = some .nein ∧
    fristGewahrt ⟨2025, 3, 3⟩ ⟨2025, 3, 11⟩ ⟨2025, 3, 19⟩ = some .ja ∧
    fristGewahrt ⟨2017, 10, 1⟩ ⟨2017, 10, 2⟩ ⟨2017, 10, 3⟩ = none := by decide +kernel

/-- Eine Gegenstimme reicht. -/
theorem eine_gegenstimme_reicht :
    behandelbar false 20 21 ⟨2027, 3, 16⟩ = some .nein ∧ behandelbar false 21 21 ⟨2027, 3, 16⟩ = some .ja ∧
    behandelbar true 0 21 ⟨2027, 3, 16⟩ = some .ja ∧ behandelbar false 0 0 ⟨2027, 3, 16⟩ = some .offen := by
  decide +kernel

example : verlangenGueltig true true false 6 23 ⟨2027, 3, 1⟩ = some .ja ∧
    verlangenGueltig true true false 5 23 ⟨2027, 3, 1⟩ = some .nein ∧
    verlangenGueltig true true true 0 23 ⟨2027, 3, 1⟩ = some .ja ∧
    aufzunehmen (.mitglieder 6 23) true true ⟨2027, 3, 1⟩ = some .ja ∧
    aufzunehmen (.ortsvorsteher false) true true ⟨2027, 3, 1⟩ = some .nein ∧
    aufzunehmen (.partei true 0) true true ⟨2027, 3, 1⟩ = some .ja ∧
    aufzunehmen (.partei true 1) true true ⟨2027, 3, 1⟩ = some .nein ∧
    aufzunehmen (.partei false 0) true true ⟨2027, 3, 1⟩ = some .nein := by decide +kernel

example : reinschriftRechtzeitig ⟨2027, 3, 16⟩ ⟨2027, 3, 24⟩ = some .ja ∧
    reinschriftRechtzeitig ⟨2027, 3, 16⟩ ⟨2027, 3, 25⟩ = some .nein ∧
    zusendungRechtzeitig ⟨2027, 3, 24⟩ ⟨2027, 4, 1⟩ = some .ja ∧
    auflegungRechtzeitig ⟨2027, 4, 19⟩ ⟨2027, 4, 27⟩ = some .ja ∧
    auflegungRechtzeitig ⟨2027, 4, 20⟩ ⟨2027, 4, 27⟩ = some .nein := by decide +kernel

end AustrianLawLean.BgldGO.Sitzung

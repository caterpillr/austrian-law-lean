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

* Seit dem 12. Dezember 2025 darf nach früher Einberufung die Sitzung bis zum 16. Tag liegen; davor sicher nur bis acht Tage nach der
  Einberufung (`neue_frist_weiter`; wo die beiden Lesarten der alten Fassung auseinandergehen, ist die Antwort `offen`). Der Vorlauf nach § 36 Abs 3 (am achten Tag vor der Sitzung) gilt in beiden Fassungen.
* Ein nicht angekündigter Gegenstand braucht Einstimmigkeit, anders als in anderen Ländern (`eine_gegenstimme_reicht`).

## Lesarten

* „einstimmig“: alle anwesenden Mitglieder stimmen zu (Stimmenthaltung gilt nach § 42 Abs 1 als Ablehnung); eine Zählung ohne
  Anwesende ist `offen`. Die Beschlussfähigkeit (§ 41) wird vorausgesetzt.
* Alte Fassung des § 36 Abs 2: Ob „weitere acht Tage“ ab der Einberufung oder nach Ablauf der ersten acht (zusammen 16 ab
  Einlangen) zählen, ist offen: bis acht Tage nach der Einberufung `ja`, nach dem 16. Tag `nein`, dazwischen `offen`.
* Vorlauf nach § 36 Abs 3: gerechnet mit `BgldGO.Gemeinderat.vorlauf`: Fällt der achte Tag vor der Sitzung auf einen freien
  Tag, ist zwischen dem vorangehenden Werktag und ihm `offen`.
* Eine Sitzung vor dem Zukommen der Einberufung beurteilt das Modell nicht (`offen`).
* „je Sitzung“: jede Gemeinderatspartei höchstens einen Punkt je Sitzung.
* Die Frist in § 36 Abs 2: Tage nach dem Einlangen; „binnen weiterer acht Tage nach Übertragung“ ab dem Tag der Übertragung.

## Nicht modelliert

* § 36 Abs 1, 3a, 4 bis 6 (Zustellung, Hinterlegung, Festsetzung von Tag und Stunde).
* § 38 Abs 1a und 3 (Ankündigung, Kundmachung); das Absetzen nach § 38 Abs 1 ist nicht modelliert.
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

/-- § 36 Abs 2 Satz 2 mit Abs 3: Einberufung und Sitzung nach dem Einlangen, und die Einberufung kommt spätestens am achten Tag
vor der Sitzung zu (ein Mangel ist nach § 41 Abs 1 bei rechtzeitigem Erscheinen behoben, `erschienen`). Die alte Fassung:
Einberufung binnen acht Tagen, Sitzung binnen weiterer acht Tage (Zählbeginn offen, siehe Lesarten). Die neue: beides binnen 16 Tagen.
`einberufen` ist der Tag, an dem die Einberufung zukommt. -/
def fristGewahrt (einlangen einberufen sitzung : Datum) (erschienen : Bool) : Option Wertung :=
  seit beginnAlt einlangen <|
    Wertung.und (if Datum.lt sitzung einberufen then .offen
        else AustrianLawLean.BgldGO.Gemeinderat.vorlauf sitzung einberufen erschienen) <|
      if Datum.le beginnNeu einlangen then
        Wertung.und (binnenTagen einlangen einberufen 16) (binnenTagen einlangen sitzung 16)
      else
        Wertung.und (binnenTagen einlangen einberufen 8)
          (if binnenTagen einberufen sitzung 8 = .ja then .ja
            else if binnenTagen einlangen sitzung 16 = .nein then .nein else .offen)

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

/-- § 38 Abs 4: Der Gegenstand ist in die nächste Sitzung aufzunehmen. `schriftlich` gilt für Mitglieder und Ortsvorsteher; bei
der Partei verlangt der Text die schriftliche Zustimmung aller Mitglieder (`alleZugestimmt`). -/
def aufzunehmen (a : Antragsteller) (schriftlich imWirkungsbereich : Bool) (stichtag : Datum) : Option Wertung :=
  seit beginnAlt stichtag <|
    Wertung.und (Wertung.ofBool imWirkungsbereich) <|
      match a with
      | .mitglieder v m => Wertung.und (Wertung.ofBool schriftlich) (pruefeZahl v m (mindestensEinTeil 4 v m))
      | .ortsvorsteher b => Wertung.ofBool (schriftlich && b)
      | .partei alle bisher => Wertung.ofBool (alle && bisher == 0)

/-! ## § 45: Verhandlungsschrift -/

/-- § 45 Abs 4 Satz 1: Reinschrift binnen acht Tagen nach der Sitzung. -/
def reinschriftRechtzeitig (sitzung reinschrift : Datum) : Option Wertung :=
  seit beginnAlt sitzung (binnenTagen sitzung reinschrift 8)

/-- § 45 Abs 4 Satz 2: Ausfertigung an jede Partei binnen weiterer acht Tage nach der Übertragung. Für die Verhandlungsschrift
über nicht öffentliche Verhandlungen gilt der Satz nach Abs 8 nicht (`none`). -/
def zusendungRechtzeitig (oeffentlich : Bool) (reinschrift zugesandt : Datum) : Option Wertung :=
  if oeffentlich then seit beginnAlt reinschrift (binnenTagen reinschrift zugesandt 8) else none

/-- § 45 Abs 5: Auflegen mindestens acht Tage vor der nächsten Sitzung. -/
def auflegungRechtzeitig (auflegen naechsteSitzung : Datum) : Option Wertung :=
  seit beginnAlt naechsteSitzung (vorDemTagRueckwaerts naechsteSitzung auflegen 8)

/-! ## Sätze und Beispiele -/

/-- Früh einberufen und am sechzehnten Tag getagt (Montag, 1. März 2027): jetzt gewahrt; nach der alten Fassung offen, ob
rechtzeitig, und erst nach dem 16. Tag sicher verspätet. Beispiel an festen Daten. -/
theorem neue_frist_weiter :
    fristGewahrt ⟨2027, 3, 1⟩ ⟨2027, 3, 2⟩ ⟨2027, 3, 17⟩ false = some .ja ∧
    fristGewahrt ⟨2025, 3, 3⟩ ⟨2025, 3, 4⟩ ⟨2025, 3, 19⟩ false = some .offen ∧
    fristGewahrt ⟨2025, 3, 3⟩ ⟨2025, 3, 4⟩ ⟨2025, 3, 21⟩ false = some .nein ∧
    fristGewahrt ⟨2027, 3, 1⟩ ⟨2027, 3, 10⟩ ⟨2027, 3, 5⟩ true = some .offen := by decide +kernel

/-- Der Vorlauf bindet: sieben Tage vor der Sitzung zugekommen reicht ohne Erscheinen nicht; am 17. Tag zu spät. -/
example : fristGewahrt ⟨2027, 3, 1⟩ ⟨2027, 3, 10⟩ ⟨2027, 3, 17⟩ false = some .nein ∧
    fristGewahrt ⟨2027, 3, 1⟩ ⟨2027, 3, 10⟩ ⟨2027, 3, 17⟩ true = some .ja ∧
    fristGewahrt ⟨2027, 3, 1⟩ ⟨2027, 3, 5⟩ ⟨2027, 3, 18⟩ false = some .nein ∧
    fristGewahrt ⟨2025, 3, 3⟩ ⟨2025, 3, 11⟩ ⟨2025, 3, 19⟩ false = some .ja ∧
    fristGewahrt ⟨2017, 10, 1⟩ ⟨2017, 10, 2⟩ ⟨2017, 10, 12⟩ false = none := by decide +kernel

/-- Fällt der achte Tag vor der Sitzung (Montag, 15. März 2027) auf Sonntag, den 7. März, ist die Frist offen. -/
example : fristGewahrt ⟨2027, 3, 1⟩ ⟨2027, 3, 5⟩ ⟨2027, 3, 15⟩ false = some .ja ∧
    fristGewahrt ⟨2027, 3, 1⟩ ⟨2027, 3, 7⟩ ⟨2027, 3, 15⟩ false = some .offen ∧
    fristGewahrt ⟨2027, 3, 1⟩ ⟨2027, 3, 8⟩ ⟨2027, 3, 15⟩ false = some .nein := by decide +kernel

/-- Grenztage. Neue Fassung (Verlangen am 1. März 2027, 16. Tag 17. März): Einberufung am Sitzungstag nach rechtzeitigem
Erscheinen genügt; kommt die Einberufung nach dem 16. Tag zu, ist es zu spät, auch wenn die Sitzung früher angesetzt ist; die
neue Fassung gilt ab dem 12. Dezember 2025. -/
example : fristGewahrt ⟨2027, 3, 1⟩ ⟨2027, 3, 17⟩ ⟨2027, 3, 17⟩ true = some .ja ∧
    fristGewahrt ⟨2027, 3, 1⟩ ⟨2027, 3, 18⟩ ⟨2027, 3, 16⟩ true = some .nein ∧
    fristGewahrt ⟨2027, 3, 1⟩ ⟨2027, 3, 17⟩ ⟨2027, 3, 16⟩ true = some .offen ∧
    fristGewahrt ⟨2025, 12, 12⟩ ⟨2025, 12, 23⟩ ⟨2025, 12, 26⟩ true = some .ja := by decide +kernel

/-- Grenztage der alten Fassung (Verlangen am 3. März 2025): Einberufung bis zum 11., Sitzung bis acht Tage danach sicher,
nach dem 19. März sicher verspätet. -/
example : fristGewahrt ⟨2025, 3, 3⟩ ⟨2025, 3, 12⟩ ⟨2025, 3, 13⟩ true = some .nein ∧
    fristGewahrt ⟨2025, 3, 3⟩ ⟨2025, 3, 4⟩ ⟨2025, 3, 13⟩ true = some .offen ∧
    fristGewahrt ⟨2025, 3, 3⟩ ⟨2025, 3, 4⟩ ⟨2025, 3, 20⟩ true = some .nein := by decide +kernel

/-- Eine Gegenstimme reicht. Ausgewiesen an festen Werten. -/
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
    zusendungRechtzeitig true ⟨2027, 3, 24⟩ ⟨2027, 4, 1⟩ = some .ja ∧
    zusendungRechtzeitig false ⟨2027, 3, 24⟩ ⟨2027, 4, 1⟩ = none ∧
    auflegungRechtzeitig ⟨2027, 4, 19⟩ ⟨2027, 4, 27⟩ = some .ja ∧
    auflegungRechtzeitig ⟨2027, 4, 20⟩ ⟨2027, 4, 27⟩ = some .nein := by decide +kernel

end AustrianLawLean.BgldGO.Sitzung

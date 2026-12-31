import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.GentechnikVorsorge.Fristen

/-!
# Burgenländisches Gentechnik-Vorsorgegesetz: Antrag, Frist der Geltendmachung, Strafrahmen (§§ 4, 11, 14)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Burgenland, Bgld. Gentechnik-Vorsorgegesetz (Gesetzesnummer 20000347), Text vom 30. Dezember 2026,
geltend am 31. Dezember 2026. Die modellierten Stellen:
§ 4 (`LBG40021498`, ab 25. Oktober 2019), § 11 (`LBG40015436`, ab 1. Jänner 2014), § 14 (`LBG40021502`, ab 25. Oktober 2019).

Zitate (Wortlaut aus dem RIS-Text):
* **§ 4 Abs 2:** „Der Antrag gemäß Abs. 1 ist spätestens drei Monate vor der beabsichtigten Nutzung schriftlich
  einzubringen.“
* **§ 11 Abs 3:** „Der Entschädigungsanspruch erlischt, wenn die oder der Berechtigte ihn nicht innerhalb von zwei
  Monaten, nachdem sie oder er von dem Schaden Kenntnis erhalten hat oder bei gehöriger Sorgfalt hätte erhalten können,
  bei der Bezirksverwaltungsbehörde geltend macht, sofern sie oder er nicht nachzuweisen vermag, dass sie oder er durch
  ein unvorhergesehenes oder unabwendbares Ereignis ohne ihr oder sein Verschulden an der rechtzeitigen Geltendmachung
  behindert war.“
* **§ 14 Abs 1:** „… mit Geldstrafe bis zu 20 000 Euro, bei Vorliegen erschwerender Umstände und im Wiederholungsfall bis
  zu 40 000 Euro zu bestrafen, wer …“
* **§ 14 Abs 2:** „Mit Ausnahme der Tatbestände des Abs. 1 Z 4 ist der Versuch strafbar.“

Die Zählweise der Monate, die Klemmregel und die Feiertage stehen im Baustein `GentechnikVorsorge.Fristen`.

## Geltungsbeginn

Der Antrag (§ 4) gilt in der hier gelesenen Fassung seit 25. Oktober 2019; ältere Fassungen (2005, 2014) sind nicht
gelesen, für frühere Tage gibt das Modul `offen`. § 11 gilt seit 1. Jänner 2014. Die Strafbeträge des § 14 Abs 1 gelten
seit 25. Oktober 2019 (Fassung LGBl. Nr. 75/2019 laut § 15 Abs 7); für die Zeit vom 1. Jänner 2014 bis dahin ist die
frühere Fassung nicht gelesen, daher `none`. Die Übergangsregel des § 15 Abs 2 (bereits ausgebrachte GVO bei
Inkrafttreten am 1. März 2005, Antrag binnen eines Monats) ist ohne eigene Rechnung.

## Rechtsprechung

Suche nach dem Titel des Gesetzes in Vwgh, Lvwg und Vfgh (Stand des Zwischenspeichers am 30. Dezember 2026):
kein Rechtssatz zu diesem Gesetz gefunden. Kein Rechtssatz ist zitiert.

## Befunde

* **Die Frist des Antrags gleicht der Anzeigefrist in Kärnten, die Folge nicht (`anzeigeRechtzeitig`, Rückrechnung mit `DatumZurueck` und `Fristfunktion.rueckwaertsBehoerde` im Baustein):** Das Burgenland
  verlangt eine Bewilligung, bevor ausgebracht wird (§ 4 Abs 1, § 5); Kärnten verlangt nur eine Anzeige. Eine verspätete
  Antragstellung nennt § 14 nicht als eigenen Tatbestand. Ob sie strafbar ist, sagt der Wortlaut nicht; Z 1 setzt das
  Ausbringen ohne Bewilligung voraus. Das Modell verbindet die Frist mit keiner Strafe (Lesart).
* **Vom Versuch ausgenommen ist allein Z 4 (`versuchStrafbar`):** Pflichten nach § 5 Abs 4, § 9 Abs 4 und § 10 Abs 3.
  In Kärnten ist vom Versuch die verspätete Anzeige ausgenommen (§ 14 Abs 3), im Burgenland keine Anzeige.

## Nicht modelliert

* § 5 (Bewilligung): Prüfung der Grundflächen, Befristungen, Vorbehalt und Haftpflichtversicherung (Abs 3): keine Frist,
  Tatsachenfragen.
* § 3, § 6a, § 6b (Ausbringungsbeschränkungen, Verbote, Zustimmung der Europäischen Kommission nach 75 Tagen): nur als
  Tatbestand in § 14 Abs 1 Z 5.
* § 9 (Wiederherstellungsaufträge) und § 10 (Überprüfung): nur der Tatbestand in § 14 Abs 1 Z 3 und Z 4.
* § 12 (Entschädigung aus Landesmitteln für verunreinigte Bodenerzeugnisse): Voraussetzungen und Höhe. Abs 2 verweist für
  die Antragstellung auf § 11 Abs 2 und 3; die Zwei-Monats-Frist (`entschaedigung`) gilt danach auch dafür.
* § 13 (Burgenländisches Gentechnik-Buch), § 14 Abs 3 und 4 (Auskunft, Entsorgung): keine Frist; die Subsidiarität nach § 14 Abs 1 Satz 1 ist nicht modelliert.
* § 15 Abs 3 bis 7 (Richtlinien, Notifikation, Inkrafttreten): nur der Vermerk der Fassungen.

-/

namespace AustrianLawLean.BgldGtVG.Vorsorge

open AustrianLawLean.Grundlagen
open AustrianLawLean.GentechnikVorsorge.Fristen
open AustrianLawLean.Grundlagen.Fristende (Regel)

/-- Stichtag der hier gelesenen Fassung von § 4. -/
def antragFassungAb : Datum := ⟨2019, 10, 25⟩

/-- Stichtag der hier gelesenen Fassung von § 11 (Fassung ab 1. Jänner 2014). -/
def entschaedigungFassungAb : Datum := ⟨2014, 1, 1⟩

/-- Stichtag der Strafbeträge des § 14 Abs 1 (Fassung ab 25. Oktober 2019). -/
def strafFassungAb : Datum := ⟨2019, 10, 25⟩

/-- § 11 Abs 3 (nach § 12 Abs 2 sinngemäß auch für den Antrag nach § 12): Frist zur Geltendmachung bei der Bezirksverwaltungsbehörde. Vor dem 1. Jänner 2014 `offen`. -/
def entschaedigung (regel : Regel) (kenntnis geltend : Datum) (hinderung : Wertung.Wertung) : Wertung.Wertung :=
  entschaedigungRechtzeitig entschaedigungFassungAb regel kenntnis geltend hinderung

/-- Tatbestände des § 14 Abs 1 (Burgenland), Z 1 bis Z 5. -/
inductive Tat where
  /-- Z 1: GVO ohne Bewilligung nach § 5 ausbringen. -/
  | ohneBewilligung
  /-- Z 2: Geboten oder Verboten aus einer Bewilligung zuwiderhandeln. -/
  | bewilligungMissachtet
  /-- Z 3: Aufträgen nach § 9 Abs 1 und 2 nicht nachkommen oder einer Anordnung nach § 9 Abs 5 nicht folgen. -/
  | auftragMissachtet
  /-- Z 4: einer Verpflichtung nach § 5 Abs 4 zweiter Satz, § 9 Abs 4 oder § 10 Abs 3 nicht nachkommen. -/
  | verpflichtungNichtErfuellt
  /-- Z 5: GVO trotz eines Verbots nach § 6a ausbringen. -/
  | trotzVerbot
  deriving DecidableEq, Repr

/-- Höchstbetrag der Geldstrafe in Cent für die Tat zum Zeitpunkt `tat`: 20 000 Euro, mit erschwerenden Umständen oder im
    Wiederholungsfall 40 000 Euro (Lesart: jeder der beiden Fälle genügt, obwohl der Text „und“ sagt); ist das offen, `none`. Vor dem 25. Oktober 2019 `none` (frühere Fassung nicht gelesen). -/
def hoechststrafeCent (stichtag : Datum) (erschwert wiederholt : Wertung.Wertung) : Option Nat :=
  if Datum.le strafFassungAb stichtag then
    match Wertung.Wertung.oder erschwert wiederholt with
    | .ja => some 4000000
    | .nein => some 2000000
    | .offen => none
  else none

/-- Der Versuch ist strafbar außer bei Z 4 (§ 14 Abs 2). -/
def versuchStrafbar : Tat → Bool
  | .verpflichtungNichtErfuellt => false
  | _ => true

/-! ## Beispiele und Grenzfälle -/

/-- Drei Monate vor dem 1. Juni 2026 ist der 1. März, ein Sonntag: am 1. März eingebracht ist offen, am 2. März zu spät. -/
example : anzeigeRechtzeitig antragFassungAb ⟨2026, 3, 1⟩ ⟨2026, 6, 1⟩ = .offen := by decide
example : anzeigeRechtzeitig antragFassungAb ⟨2026, 3, 2⟩ ⟨2026, 6, 1⟩ = .nein := by decide
/-- Klemmfall wie in Kärnten: drei Monate vor dem 31. Mai ist der 28. Februar; danach offen. -/
example : anzeigeRechtzeitig antragFassungAb ⟨2026, 3, 1⟩ ⟨2026, 5, 31⟩ = .offen := by decide
/-- Vor dem Stichtag des § 4 (25. Oktober 2019) nicht beantwortet. -/
example : anzeigeRechtzeitig antragFassungAb ⟨2019, 1, 1⟩ ⟨2019, 4, 1⟩ = .offen := by decide

example : entschaedigung Regel.zivilrecht ⟨2026, 1, 10⟩ ⟨2026, 3, 9⟩ .nein = .ja := by decide
example : entschaedigung Regel.zivilrecht ⟨2026, 1, 10⟩ ⟨2026, 3, 11⟩ .nein = .nein := by decide
example : entschaedigung Regel.zivilrecht ⟨2026, 1, 10⟩ ⟨2026, 3, 11⟩ .ja = .ja := by decide

example : versuchStrafbar .verpflichtungNichtErfuellt = false := rfl
example : versuchStrafbar .ohneBewilligung = true := rfl

example : hoechststrafeCent ⟨2026, 5, 1⟩ .nein .nein = some 2000000 := by decide
example : hoechststrafeCent ⟨2026, 5, 1⟩ .nein .ja = some 4000000 := by decide
example : hoechststrafeCent ⟨2026, 5, 1⟩ .offen .nein = none := by decide
example : hoechststrafeCent ⟨2019, 1, 1⟩ .nein .nein = none := by decide

/-- Erst erschwerende Umstände oder eine Wiederholung verdoppeln den Höchstbetrag von 20 000 auf 40 000 Euro. Gilt ab dem
    Stichtag der Strafbeträge. -/
theorem verdoppelung_nur_mit_erschwerung_oder_wiederholung (tat : Datum) (hs : Datum.le strafFassungAb tat = true) :
    hoechststrafeCent tat .nein .nein = some 2000000 ∧
      hoechststrafeCent tat .ja .nein = some 4000000 ∧
      hoechststrafeCent tat .nein .ja = some 4000000 := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [hoechststrafeCent, AustrianLawLean.Grundlagen.Wertung.Wertung.oder, hs]

end AustrianLawLean.BgldGtVG.Vorsorge

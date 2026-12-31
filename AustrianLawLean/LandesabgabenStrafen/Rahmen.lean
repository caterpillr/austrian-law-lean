import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Gemeinsame Bausteine der Landesabgabengesetze: Strafrahmen, Verzug, Fassung, Strukturinformation

Keine Rechtsauskunft. Siehe README.

Drei Gesetze haben dieselben Bausteine, die Zahlen stehen je Gesetz in dessen Modul:
* Oö. Abgabengesetz §§ 10 bis 12 (`OoeAbgG.Strafen`),
* Tiroler Abgabengesetz §§ 7 bis 9 und § 13 (`TirAbgG.Strafen`),
* NÖ Gemeindewasserleitungsverband der Triestingtal- und Südbahngemeinden §§ 33 und 33a (`NOeWVTriesting.Strafen`).

Bausteine:
* `strafeBis`: Geldstrafe bis zum Faktor-Fachen des verkürzten Betrags, höchstens bis zu einer Kappe. Oö. AbgG § 10
  („Zweifachen des verkürzten Betrags, höchstens aber 50.000 Euro“), Oö. AbgG § 11 (Einfache, 25.000 Euro), Tir. AbgG § 7 und § 8
  entsprechend. Beträge in Cent. Die Kappe ist eine Obergrenze: `strafeBis 2 v k = min (2 · v) k`.
* `verkuerzungsVerstoss`: die Verwaltungsübertretung der vorsätzlichen und der fahrlässigen Verkürzung (Oö. AbgG §§ 10 und 11,
  Tir. AbgG §§ 7 und 8). Die Schuldform ist eine Wertung, die Verletzung der Pflicht und die Verkürzung sind Tatsachen.
* `fristVerpasst` und `zahlungsverzug`: „nicht spätestens am fünften Tag nach ihrer Fälligkeit“ (Oö. AbgG § 12 Abs 1, Tir. AbgG § 9 Abs 1).
  Das Gesetz ordnet keine Verschiebung an. Fällt der fünfte Tag auf einen Samstag, Sonntag, Feiertag, Karfreitag oder 24. Dezember (§ 108 Abs 3 BAO), ist die Frist
  nach der Verfahrensvorschrift bis zum nächsten Werktag verschiebbar; ob sie das tut, ist eine offene Lesart. Bis zu diesem
  Werktag ist das Ergebnis `offen`, danach `ja`.
* `strukturinfoPflichtig`: Tir. AbgG § 13 Abs 2 und § 33a Abs 2 des Triestingtal-Gesetzes: „mindestens 10.000 m³ Wasser pro Tag
  bereitstellen oder mindestens 50.000 Personen mit Wasser versorgen“.
* `inFassung` und `mitFassung`: eine Fassung gilt für Taten ab ihrem Beginn. Frühere Fassungen sind in diesen Modulen nicht
  gelesen und liefern `none`, nie den Wert der geltenden Fassung.

## Geltungsbeginn

Die Bausteine sind nur so gültig wie die Fassung des Gesetzes, zu dem sie gehören. Die Beginn-Daten stehen in den Modulen der
Gesetze (`OoeAbgG`, `TirAbgG`, `NOeWVTriesting`). `strafeBis`, `wochen`, `verzugsTage` und `verkuerzungsVerstoss` sind Rechenregeln
ohne Datum; die Fassung kommt mit `inFassung`/`mitFassung` hinzu, und alle Ergebnisse für Sachverhalte vor dem Beginn sind `none`.
Die Übergangsbestimmungen der einzelnen Gesetze (Inkrafttreten, Außerkrafttreten) sind in den Modulen gelesen, nicht hier.
-/

namespace AustrianLawLean.LandesabgabenStrafen

open AustrianLawLean.Grundlagen (Datum)

/-- Geldstrafe in Cent: das `faktor`-Fache des verkürzten Betrags (in Cent), höchstens die `kappe` (in Cent).
    Lesart: „bis zum Zweifachen … höchstens aber …“ ist eine Obergrenze, keine feste Strafe. -/
def strafeBis (faktor verkuerzt kappe : Nat) : Nat := Nat.min (faktor * verkuerzt) kappe

/-- Die Kappe ist eine Obergrenze. -/
theorem strafeBis_le_kappe (f v k : Nat) : strafeBis f v k ≤ k := Nat.min_le_right _ _

/-- Der Faktor ist eine Obergrenze. -/
theorem strafeBis_le_faktor (f v k : Nat) : strafeBis f v k ≤ f * v := Nat.min_le_left _ _

/-- Beispiel: 20.000 Euro verkürzt, Faktor 2, Kappe 50.000 Euro: Höchstbetrag 40.000 Euro. -/
example : strafeBis 2 2000000 5000000 = 4000000 := by decide

/-- Beispiel: 30.000 Euro verkürzt, Faktor 2, Kappe 50.000 Euro: die Kappe greift, 50.000 Euro. -/
example : strafeBis 2 3000000 5000000 = 5000000 := by decide

/-- Grenze: Ab 25.000 Euro verkürzt erreicht der Faktor 2 die Kappe von 50.000 Euro genau. -/
example : strafeBis 2 2499999 5000000 = 4999998 ∧ strafeBis 2 2500000 5000000 = 5000000 := by decide

/-- Ersatzfreiheitsstrafe in Tagen: `n` Wochen zu sieben Tagen (Höchstmaß, „bis zu … Wochen“). -/
def wochen (n : Nat) : Nat := 7 * n

/-- Die Verzugsschwelle in Tagen nach der Fälligkeit (Oö. AbgG § 12 Abs 1, Tir. AbgG § 9 Abs 1). -/
def verzugsTage : Nat := 5

/-- Konjunktion zweier Wertungen: ein `nein` schlägt alles, zwei `ja` ergeben `ja`, sonst `offen`. -/
def wertungUnd : AustrianLawLean.Grundlagen.Wertung.Wertung → AustrianLawLean.Grundlagen.Wertung.Wertung →
    AustrianLawLean.Grundlagen.Wertung.Wertung
  | .nein, _ => .nein
  | _, .nein => .nein
  | .ja, .ja => .ja
  | _, _ => .offen

/-- Beispiel: Ein Nein schlägt Offen. -/
example : wertungUnd .nein .offen = .nein ∧ wertungUnd .ja .offen = .offen ∧ wertungUnd .ja .ja = .ja := by decide

/-- Frist-Verstoß: `tage` Tage nach dem Ereignis, Frist `frist` Tage. Ein Verstoß (`ja`) liegt nach dem Ende der Frist vor.
    Fällt das Ende auf einen Nichtwerktag (Eingabe: Samstag, Sonntag, Feiertag, Karfreitag oder 24. Dezember), verschiebt sich die
    Frist höchstens bis zum nächsten Werktag, `tageBisWerktag` Tage später (Eingabe); bis dahin ist das Ergebnis `offen`, danach
    `ja`. Ein Nichtwerktag mit `tageBisWerktag = 0` ist widersprüchlich und ergibt `offen`. Ohne Nichtwerktag ist die Frist fest. -/
def fristVerpasst (frist tage : Nat) (fristendeKeinWerktag : Bool) (tageBisWerktag : Nat) :
    AustrianLawLean.Grundlagen.Wertung.Wertung :=
  if tage ≤ frist then .nein
  else if fristendeKeinWerktag && (tageBisWerktag == 0 || tage ≤ frist + tageBisWerktag) then .offen
  else .ja

/-- Zahlungsverzug: die Frist sind fünf Tage nach Fälligkeit (Oö. AbgG § 12 Abs 1, Tir. AbgG § 9 Abs 1). -/
def zahlungsverzug (tageNachFaelligkeit : Nat) (fuenfterTagKeinWerktag : Bool) (tageBisWerktag : Nat) :
    AustrianLawLean.Grundlagen.Wertung.Wertung :=
  fristVerpasst verzugsTage tageNachFaelligkeit fuenfterTagKeinWerktag tageBisWerktag

/-- Grenze: am fünften Tag selbst gezahlt, kein Verstoß. -/
example : zahlungsverzug 5 false 0 = .nein := by decide

/-- Grenze: am sechsten Tag, Werktag, Verstoß. -/
example : zahlungsverzug 6 false 0 = .ja := by decide

/-- Fällt der fünfte Tag auf einen Nichtwerktag und ist der nächste Werktag zwei Tage später: der sechste und siebte Tag offen,
    der achte Tag ein Verstoß (auch später bleibt es ein Verstoß). -/
example : zahlungsverzug 6 true 2 = .offen ∧ zahlungsverzug 7 true 2 = .offen ∧ zahlungsverzug 8 true 2 = .ja ∧
    zahlungsverzug 30 true 2 = .ja := by decide

/-- Die Verwaltungsübertretung der Verkürzung (Oö. AbgG §§ 10, 11; Tir. AbgG §§ 7, 8): die Schuldform ist eine Wertung,
    die Verletzung der abgabenrechtlichen Pflicht und die Verkürzung sind Tatsachen. Ohne Verkürzung oder ohne Pflichtverletzung
    gibt es keine vollendete Verkürzung; ein strafbarer Versuch ist damit nicht ausgeschlossen (nicht modelliert). -/
def verkuerzungsVerstoss (schuld : AustrianLawLean.Grundlagen.Wertung.Wertung) (pflichtVerletzt verkuerzt : Bool) :
    AustrianLawLean.Grundlagen.Wertung.Wertung :=
  if !verkuerzt || !pflichtVerletzt then .nein else schuld

/-- Beispiel: Ohne Verkürzung ist die Schuldform gleich, der Verstoß entfällt. -/
example : verkuerzungsVerstoss .ja true false = .nein := by decide

/-- Beispiel: Schuldform offen bleibt offen. -/
example : verkuerzungsVerstoss .offen true true = .offen := by decide

/-- Strukturinformation: mindestens 10.000 m³ Wasser je Tag oder mindestens 50.000 versorgte Personen (Eingaben). -/
def strukturinfoPflichtig (m3JeTag personen : Nat) : Bool :=
  decide (10000 ≤ m3JeTag) || decide (50000 ≤ personen)

/-- Grenze: knapp unter beiden Schwellen keine Pflicht. -/
example : strukturinfoPflichtig 9999 49999 = false := by decide

/-- Grenze: Die Wassermenge allein genügt, auch ohne Personen. -/
example : strukturinfoPflichtig 10000 0 = true := by decide

/-- Grenze: Die Personenzahl allein genügt, auch ohne Wassermenge. -/
example : strukturinfoPflichtig 0 50000 = true := by decide

/-- Eine Fassung, die am Tag `beginn` beginnt, gilt für einen Sachverhalt am `stichtag` (Tag der Tat), wenn dieser nicht früher ist. -/
def inFassung (beginn stichtag : Datum) : Bool := !(Datum.lt stichtag beginn)

/-- Ergebnis nur für Sachverhalte in der modellierten Fassung; für frühere `none` (frühere Fassung nicht gelesen). -/
def mitFassung {α : Type} (beginn stichtag : Datum) (wert : α) : Option α :=
  if inFassung beginn stichtag then some wert else none

/-- Grenze: am ersten Tag der Fassung gilt sie. -/
example : mitFassung (Datum.mk 2010 1 1) (Datum.mk 2010 1 1) (1 : Nat) = some 1 := by decide

/-- Grenze: am Tag davor nicht. -/
example : mitFassung (Datum.mk 2010 1 1) (Datum.mk 2009 12 31) (1 : Nat) = none := by decide

end AustrianLawLean.LandesabgabenStrafen

import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Steiermärkisches Katastrophenschutzgesetz: Verwaltungsübertretungen und Strafrahmen (§ 18)

Fassung: RIS, Landesrecht Steiermark, geltende Fassung am 30. Dezember 2026 (Gesetzesnummer 20000308). § 18 Dokumentnummer `LST40011179` (seit
dem 1. Jänner 2014). Frühere Fassungen (vom 1. April 2006 bis 31. Dezember 2013 und ältere) sind in der RIS-Liste
verzeichnet, aber nicht gelesen; die Beträge davor sind daher nicht festgestellt.

Zitate (wörtlich, teils mit […] gekürzt):
* **§ 18 Abs 1** (`LST40011179`): „Eine Verwaltungsübertretung begeht, wer“ und dann fünf Tatbestände (‚Z 1: Mitwirkung nach §§ 7a, 8 und 8a nicht erfüllen; Z 2: Melde- und Auskunftspflichten nach § 9 nicht erfüllen; Z 3: Verordnungen, Bescheiden oder Anordnungen zuwiderhandeln; Z 4: eine Maßnahme behindern oder vereiteln; Z 5: mutwillig den Einsatz der Katastrophenhilfsdienste veranlassen‘).
* **§ 18 Abs 2** (`LST40011179`): „Verwaltungsübertretungen nach Abs. 1 werden mit Geldstrafe bis zu 3634 Euro von der Bezirksverwaltungsbehörde bestraft“
* **§ 18 Abs 3** (`LST40011179`): „Bei besonders erschwerenden Umständen im Sinne des § 19 Abs. 1 VStG kann eine Geldstrafe bis zu 36.336 Euro verhängt
  werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage am 29. Dezember 2026 beim RIS nach ‚KatastrophenschutzG Stmk 1999‘ (Landesverwaltungsgerichte: vier Treffer, alle zu § 7 Abs 3, nicht
zu § 18; Vwgh, Vfgh und Justiz ohne Treffer). Das Modul stützt sich auf keine Entscheidung.

## Befunde

* **Zwei Höchstbeträge, je nach Erschwernis (`hoechstbetrag`)**: Ohne besonders erschwerende Umstände 3.634 Euro, mit ihnen 36.336 Euro. Die
  Erschwernis ist eine Wertung (Eingabe). Ist sie `offen`, gibt das Modell keinen Höchstbetrag an (`none`), weil sich die Obergrenze nicht
  festlegen lässt. Die beiden Beträge sind Obergrenzen; das Gesetz nennt keinen Mindestbetrag.
* **Verschulden (`strafbar`)**: Das Gesetz nennt bei Z 1 bis 4 kein Verschulden; das Modell wendet VStG § 5 Abs 1 an (Fahrlässigkeit genügt,
  sofern das Gesetz nichts anderes sagt). Bei Z 5 („mutwillig“) ist das Verschulden Teil des Tatbestands. Beides ist eine Wertung (Eingabe).
* **Frühere Fassung (`strafbar`, `hoechstbetrag`)**: Vor dem 1. Jänner 2014 antwortet das Modell `offen` bzw. `none`, weil die früheren Fassungen
  nicht gelesen wurden.

## Geltungsbeginn

§ 18 gilt in der Fassung seit dem 1. Jänner 2014 (`stichtag`; RIS-Fassungsvermerk: LGBl. Nr. 87/2013 und spätere). Für Taten davor `offen`.

## Nicht modelliert

* Die einzelnen Pflichten nach §§ 7a, 8, 8a und 9 (Mitwirkung von Krankenanstalten, externe Notfallpläne, Melde- und Auskunftspflichten): das
  Modell nimmt nur die Tatsache der Zuwiderhandlung (Eingabe).
* § 18 Abs 3 Satz 1: die Bemessung innerhalb des Rahmens (§ 19 VStG) und die Verjährung (VStG).
* Die Behörde (Bezirksverwaltungsbehörde nach § 18 Abs 2): nur als Zitat.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 18 Steiermärkisches Katastrophenschutzgesetz | `strafbar`, `hoechstbetrag`

namespace AustrianLawLean.StmkKSG.Strafen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- Fassung seit dem 1. Jänner 2014 (RIS-Fassungsvermerk `LST40011179`). -/
def stichtag : Datum := ⟨2014, 1, 1⟩

/-- Strafbarkeit nach § 18 Abs 1. `tatTag` (Eingabe): der Tag der Tat; vor dem 1. Jänner 2014 `offen`. `begangen` (Tatsache, Eingabe). `verschulden`
    (Wertung, Eingabe): VStG § 5 Abs 1 bei Z 1 bis 4, „mutwillig“ bei Z 5; die beiden Fälle haben dieselbe Rechtsfolge. Nicht begangen ist `nein`.
    @key 20000308/p18/abs1 -/
def strafbar (tatTag : Datum) (begangen : Bool) (verschulden : Wertung) : Wertung :=
  if Datum.lt tatTag stichtag then .offen
  else if begangen then verschulden else .nein

/-- Höchstbetrag in Euro nach § 18 Abs 2 und 3 für eine Tat am `tatTag` (für alle Tatbestände gleich). `erschwerend` (Wertung, Eingabe): besonders erschwerende Umstände im Sinne
    des § 19 Abs 1 VStG. `ja` ergibt 36.336 Euro, `nein` 3.634 Euro, `offen` `none`. Vor dem 1. Jänner 2014 `none` (frühere Fassung nicht gelesen).
    @key 20000308/p18/abs2
    @key 20000308/p18/abs3 -/
def hoechstbetrag (tatTag : Datum) (erschwerend : Wertung) : Option Nat :=
  if Datum.lt tatTag stichtag then none
  else match erschwerend with
    | .ja => some 36336
    | .nein => some 3634
    | .offen => none

/-- Grenze der Fassung: am 31. Dezember 2013 `none`, am 1. Jänner 2014 die beiden Höchstbeträge, bei offener Erschwernis `none`. -/
theorem stmkksg_hoechstbetrag_grenze :
    hoechstbetrag ⟨2013, 12, 31⟩ .nein = none ∧
    hoechstbetrag ⟨2014, 1, 1⟩ .nein = some 3634 ∧
    hoechstbetrag ⟨2014, 1, 1⟩ .ja = some 36336 ∧
    hoechstbetrag ⟨2014, 1, 1⟩ .offen = none := by
  decide

/-- Strafbarkeit: nicht begangen `nein`; begangen mit Verschulden `ja`, ohne `nein`; vor dem 1. Jänner 2014 `offen`. -/
theorem strafbar_grenze :
    strafbar ⟨2015, 3, 2⟩ false .ja = .nein ∧
    strafbar ⟨2015, 3, 2⟩ true .ja = .ja ∧
    strafbar ⟨2015, 3, 2⟩ true .nein = .nein ∧
    strafbar ⟨2013, 12, 31⟩ true .ja = .offen := by
  decide

end AustrianLawLean.StmkKSG.Strafen

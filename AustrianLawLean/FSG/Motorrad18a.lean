import AustrianLawLean.FSG.Mindestalter6
import AustrianLawLean.FSG.Probezeit4

/-!
# Motorrad: von A1 zu A2 zu A (§ 18a FSG)

Nach zwei Jahren A1 oder A2 geht es eine Stufe höher, mit Prüfung oder sieben Einheiten Ausbildung. Mit 24 kommt man direkt zu A.

Fassung: RIS, geltende Fassung am 27. Dezember 2026, CC BY 4.0: § 18a (`NOR40216164`) FSG, Gesetzesnummer `10012723`. Gerechnet ab dem 1. September 2019 (§ 43 Abs 27); davor `offen`.

§ 18a Abs 1 FSG (Anfang): „Eine Lenkberechtigung für die Klasse A2 darf neben der in § 3 Abs. 1 genannten Vorgangsweise auch einer Person erteilt werden, die seit mindestens zwei Jahren im Besitz der Lenkberechtigung für die
Klasse A1 ist, die zweite Ausbildungsphase gemäß § 4b Abs. 3 absolviert hat und entweder“

§ 18a Abs 3 FSG (Satz 2): „Weiters darf eine Lenkberechtigung für die Klasse A einem Führerscheinwerber, der das 24. Lebensjahr vollendet hat, erteilt werden, wenn er seit mindestens vier Jahren im Besitz der Klasse A1
ist, die zweite Ausbildungsphase gemäß § 4b Abs. 3 absolviert hat und eine praktische Fahrprüfung auf einem Motorrad der Klasse A erfolgreich abgelegt hat.“

§ 18a Abs 1 FSG (Schlussteil Satz 3): „ein ärztliches Gutachten unbeschadet der Bestimmungen des § 24 Abs. 4 nur dann erforderlich, wenn der Antrag nach Vollendung des 30. Lebensjahres gestellt wird und das letzte
ärztliche Gutachten im Zeitpunkt der Entscheidung älter als 18 Monate ist.“

§ 18a Abs 5 FSG (Satz 1): „Beim Erwerb der Klasse A1 gelten die Bestimmungen über den Probeführerschein (§ 4) jedenfalls bis zum vollendeten 21. Lebensjahr.“

## Rechtsprechung

Abgefragt am 27. 12. 2026: VwGH zur Norm „FSG 1997 §18a“ und OGH „FSG §18a“ (je 0 Treffer).

## Annahmen

* Die Wege stehen neben § 3 Abs 1; Verkehrszuverlässigkeit, Gesundheit und Verfahren bleiben gesondert zu prüfen.
* Das Mindestalter der Klasse (§ 6) bleibt; die Rechnung dafür steht in `FSG/Mindestalter6`.
* ‚Seit mindestens zwei (vier) Jahren im Besitz‘ zählt ab der Erteilung ohne Unterbrechung.

## Nicht modelliert

* @nicht-modelliert 10012723/p18a/abs1/s1/satz1: Behörde stellt den vorläufigen Führerschein aus.
* @nicht-modelliert 10012723/p18a/abs1/s1/satz2: Erteilung mit dem vorläufigen Führerschein.
* @nicht-modelliert 10012723/p18a/abs2/s1/satz1: wie Abs 1.
* @nicht-modelliert 10012723/p18a/abs2/s1/satz2: wie Abs 1.
* @nicht-modelliert 10012723/p18a/abs5/satz2: im Stufenzugang Probezeit nur beim ersten Erwerb von A1 oder A2; `Probezeit4.unterliegtProbezeit`.
* @nicht-modelliert 10012723/p18a/abs7/satz1: wer die Ausbildung abhalten darf.
* @nicht-modelliert 10012723/p18a/abs7/satz2: Fahrlehrer oder Instruktoren.
* @nicht-modelliert 10012723/p18a/abs7/satz3: Aufzeichnungen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 18a FSG (A1 zu A2 zu A, Direkteinstieg ab 24, Gutachten, vorgezogene B, Probezeit A1) | `fsg_aufstieg_faelle`, `fsg_motorrad_gutachten_grenze`, `fsg_probezeit_a1`

set_option autoImplicit false

namespace AustrianLawLean.FSG.Motorrad18a

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Besitzt man die Klasse seit `seit` am `tag` mindestens `jahre` Jahre? -/
def besitztSeit (seit tag : Datum) (jahre : Nat) : Bool := Datum.le (seit.plusJahre jahre) tag

/-- § 18a Abs 1: Ist der Weg von A1 zu A2 offen? Zwei Jahre A1, zweite Ausbildungsphase und Prüfung oder sieben Einheiten.

* @key 10012723/p18a/abs1/satz1
* @key 10012723/p18a/abs1/z1
* @key 10012723/p18a/abs1/z2 -/
def vonA1ZuA2 (a1Seit tag : Datum) (phase2 pruefung siebenEinheiten : Bool) : Wertung :=
  FSG.Stichtag.seit ⟨2019, 9, 1⟩ tag (ofBool (besitztSeit a1Seit tag 2 && phase2 && (pruefung || siebenEinheiten)))

/-- § 18a Abs 2: Von A2 zu A, ebenso. Das Mindestalter der Klasse A (mit Vorbesitz 20) bleibt zu prüfen.

* @key 10012723/p18a/abs2/satz1
* @key 10012723/p18a/abs2/z1
* @key 10012723/p18a/abs2/z2 -/
def vonA2ZuA (a2Seit tag : Datum) (phase2 pruefung siebenEinheiten : Bool) : Wertung :=
  FSG.Stichtag.seit ⟨2019, 9, 1⟩ tag (ofBool (besitztSeit a2Seit tag 2 && phase2 && (pruefung || siebenEinheiten)))

/-- § 18a Abs 3 Satz 1: Ohne A2 darf A ab dem 24. Lebensjahr erteilt werden (dann mit den üblichen Voraussetzungen).

* @key 10012723/p18a/abs3/satz1 -/
def direktA (geburt tag : Datum) : Wertung := FSG.Stichtag.seit ⟨2019, 9, 1⟩ tag (ofBool (Datum.vollendetAmAnfang geburt tag 24))

/-- § 18a Abs 3 Satz 2: Von A1 direkt zu A mit 24: vier Jahre A1, zweite Ausbildungsphase und die Prüfung; sieben Einheiten genügen hier nicht.

* @key 10012723/p18a/abs3/satz2 -/
def vonA1ZuA (geburt a1Seit tag : Datum) (phase2 pruefung : Bool) : Wertung :=
  FSG.Stichtag.seit ⟨2019, 9, 1⟩ tag (ofBool (Datum.vollendetAmAnfang geburt tag 24 && besitztSeit a1Seit tag 4 && phase2 && pruefung))

/-- § 18a Abs 1 und 2 Schlussteil, Abs 3 Satz 3: Braucht es ein ärztliches Gutachten? Nur wenn der Antrag nach dem 30. Geburtstag gestellt wird und das letzte Gutachten bei der Entscheidung älter als 18 Monate ist (oder keines
    vorliegt). Der Vorbehalt des § 24 Abs 4 bleibt: Bei Bedenken `offen`.

* @key 10012723/p18a/abs1/s1/satz3
* @key 10012723/p18a/abs2/s1/satz3
* @key 10012723/p18a/abs3/satz3 -/
def gutachtenNoetig (geburt antrag entscheidung : Datum) (letztes : Option Datum) (bedenken : Bool) : Wertung :=
  if bedenken then .offen
  else ofBool (Datum.vollendetAmAnfang geburt antrag 30 && letztes.all (fun d => Datum.lt (d.plusMonate 18) entscheidung))

/-- § 18a Abs 4 Satz 1: Darf ein Bewerber um die vorgezogene B die A2-Ausbildung beginnen? Ab 16 (Rechnung wie in `FSG/Mindestalter6`).

* @key 10012723/p18a/abs4/satz1 -/
def a2AusbildungVorgezogen (geburt tag : Datum) : Wertung := Mindestalter6.ausbildungAlterErfuellt geburt tag .A2 { l17 := true } false

/-- § 18a Abs 4 Satz 2: Die praktische Prüfung für A2 erst ab 18.

* @key 10012723/p18a/abs4/satz2 -/
def a2PruefungVorgezogen (geburt tag : Datum) : Bool := Datum.vollendetAmAnfang geburt tag 18

/-- § 18a Abs 5 Satz 1 mit § 4: Läuft die Probezeit nach A1 am `tag`? Jedenfalls bis zum vollendeten 21. Lebensjahr, sonst die reguläre Dauer (`FSG/Probezeit4`). Verlängerungen durch Nachschulung sind nicht eingerechnet.

* @key 10012723/p18a/abs5/satz1 -/
def probezeitLaeuft (geburt erteilt tag : Datum) : Bool :=
  (Probezeit4.probezeit erteilt).enthaelt tag || (Datum.le erteilt tag && !Datum.vollendetAmAnfang geburt tag 21)

/-- § 18a Abs 6: Wird die Ausbildung für den Code 111 angerechnet? Bei mindestens zwei Jahren ununterbrochenem Besitz.

* @key 10012723/p18a/abs6 -/
def code111Angerechnet (berechtigt111Seit : Datum) (ununterbrochen : Bool) (tag : Datum) : Bool := ununterbrochen && besitztSeit berechtigt111Seit tag 2

/-- Zwei Jahre Besitz, Ausbildungsphase und Prüfung oder sieben Einheiten; von A1 direkt nach A vier Jahre, 24 und nur mit Prüfung. -/
theorem fsg_aufstieg_faelle :
    let t : Datum := ⟨2026, 3, 1⟩
    vonA1ZuA2 ⟨2024, 3, 1⟩ t true true false = .ja ∧ vonA1ZuA2 ⟨2024, 3, 2⟩ t true true false = .nein ∧ vonA1ZuA2 ⟨2024, 3, 1⟩ t true false true = .ja ∧
    vonA1ZuA2 ⟨2024, 3, 1⟩ t false true true = .nein ∧ vonA1ZuA2 ⟨2024, 3, 1⟩ t true false false = .nein ∧
    vonA2ZuA ⟨2024, 3, 1⟩ t true true false = .ja ∧ vonA2ZuA ⟨2024, 3, 2⟩ t true true false = .nein ∧ vonA2ZuA ⟨2024, 3, 1⟩ t true false true = .ja ∧
    vonA2ZuA ⟨2024, 3, 1⟩ t false true true = .nein ∧ vonA2ZuA ⟨2024, 3, 1⟩ t true false false = .nein ∧
    direktA ⟨2002, 3, 1⟩ t = .ja ∧ direktA ⟨2002, 3, 2⟩ t = .nein ∧
    vonA1ZuA ⟨2002, 3, 1⟩ ⟨2022, 3, 1⟩ t true true = .ja ∧ vonA1ZuA ⟨2002, 3, 2⟩ ⟨2022, 3, 1⟩ t true true = .nein ∧
    vonA1ZuA ⟨2000, 3, 1⟩ ⟨2022, 3, 2⟩ t true true = .nein ∧ vonA1ZuA ⟨2000, 3, 1⟩ ⟨2022, 3, 1⟩ t false true = .nein ∧ vonA1ZuA ⟨2000, 3, 1⟩ ⟨2022, 3, 1⟩ t true false = .nein ∧
    vonA1ZuA2 ⟨2015, 1, 1⟩ ⟨2019, 8, 31⟩ true true true = .offen ∧ direktA ⟨1990, 1, 1⟩ ⟨2019, 9, 1⟩ = .ja ∧ direktA ⟨1990, 1, 1⟩ ⟨2019, 8, 31⟩ = .offen ∧
    a2AusbildungVorgezogen ⟨2010, 3, 1⟩ t = .ja ∧ a2AusbildungVorgezogen ⟨2010, 3, 2⟩ t = .nein ∧
    a2PruefungVorgezogen ⟨2008, 3, 1⟩ t = true ∧ a2PruefungVorgezogen ⟨2008, 3, 2⟩ t = false ∧
    code111Angerechnet ⟨2024, 3, 1⟩ true t = true ∧
    code111Angerechnet ⟨2024, 3, 2⟩ true t = false ∧ code111Angerechnet ⟨2024, 3, 1⟩ false t = false := by
  decide +kernel

/-- Gutachten nur, wenn beides zutrifft: Antrag nach 30 und letztes Gutachten älter als 18 Monate. -/
theorem fsg_motorrad_gutachten_grenze :
    gutachtenNoetig ⟨1996, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 4, 1⟩ (some ⟨2024, 9, 30⟩) false = .ja ∧
    gutachtenNoetig ⟨1996, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 4, 1⟩ (some ⟨2024, 10, 1⟩) false = .nein ∧
    gutachtenNoetig ⟨1996, 3, 2⟩ ⟨2026, 3, 1⟩ ⟨2026, 4, 1⟩ (some ⟨2020, 1, 1⟩) false = .nein ∧
    gutachtenNoetig ⟨1996, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 4, 1⟩ none false = .ja ∧
    gutachtenNoetig ⟨2000, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 4, 1⟩ (some ⟨2020, 1, 1⟩) true = .offen := by
  decide +kernel

/-- Probezeit nach A1 bis 21, auch nach Ablauf der regulären drei Jahre; davor nicht. -/
theorem fsg_probezeit_a1 :
    probezeitLaeuft ⟨2010, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2031, 2, 28⟩ = true ∧ probezeitLaeuft ⟨2010, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2031, 3, 1⟩ = false ∧
    probezeitLaeuft ⟨2000, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2029, 3, 1⟩ = true ∧ probezeitLaeuft ⟨2000, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2029, 3, 2⟩ = false ∧
    probezeitLaeuft ⟨2010, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 2, 28⟩ = false := by
  decide +kernel

/-- Die drei Stufenwege beginnen mit dem 1. September 2019. -/
theorem fsg_aufstieg_stichtage :
    vonA1ZuA2 ⟨2015, 1, 1⟩ ⟨2019, 9, 1⟩ true true true = .ja ∧ vonA2ZuA ⟨2015, 1, 1⟩ ⟨2019, 9, 1⟩ true true true = .ja ∧
    vonA2ZuA ⟨2015, 1, 1⟩ ⟨2019, 8, 31⟩ true true true = .offen ∧ vonA1ZuA ⟨1990, 1, 1⟩ ⟨2015, 1, 1⟩ ⟨2019, 9, 1⟩ true true = .ja ∧
    vonA1ZuA ⟨1990, 1, 1⟩ ⟨2015, 1, 1⟩ ⟨2019, 8, 31⟩ true true = .offen := by
  decide +kernel

end AustrianLawLean.FSG.Motorrad18a

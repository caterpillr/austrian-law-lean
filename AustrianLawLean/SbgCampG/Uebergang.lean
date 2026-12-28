import AustrianLawLean.SbgCampG.Stellplatz
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Salzburger Campingplatzgesetz: Übergang für alte Objekte, Plätze und Verfahren (§§ 7c Abs 1a und 5, 16 Abs 3, 4, 6 bis 8, 11 S.CampG)

Fassung: RIS, Landesrecht Salzburg, Fassung vom 28. Dezember 2026, CC BY 4.0. Salzburger Campingplatzgesetz (Gesetzesnummer `20000849`): § 7c (`LSB40031101`, ab 1. August 2026), § 16 (`LSB40031106`, ab 16. Juli 2026).

Zitate:
* **§ 16 Abs 4 S.CampG:** „dass unter dem Begriff „Wohnwagen“ alle Objekte zu verstehen sind, die mit Einrichtungen zum Wohnen ausgestattet, einteilig und ortsbeweglich sind.“
* **§ 16 Abs 7 S.CampG:** „haben die Vorgaben der §§ 7a, 7b und 7c Abs 2 bis 4 in der Fassung des Gesetzes LGBl Nr 52/2022 spätestens nach Ablauf von zehn Jahren nach dem im Abs 5 genannten Zeitpunkt zu erfüllen.“
* **§ 16 Abs 8 S.CampG:** „die die Grenze des § 7c Abs 1 in der Fassung des Gesetzes LGBl Nr 52/2022 zu diesem Zeitpunkt bereits überschritten haben“
* **§ 7c Abs 1a S.CampG:** „Der Campingplatzinhaber hat der Behörde dieses Verzeichnis auf Verlangen binnen eines Monats zu übermitteln. Das Verzeichnis darf dabei nicht älter als einen Monat sein.“
* **§ 7c Abs 5 S.CampG:** „ab einer Überschreitung von zumindest 10 %“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Gelesen ist § 16 im Ganzen: Gesetz seit 1. Juli 2013 (Abs 1), die Novelle LGBl Nr 52/2022 seit 1. Oktober 2022 (Abs 5), die Novelle LGBl Nr 64/2026 seit 1. August 2026 (Abs 10). Die Funktionen nehmen den Tag als Eingabe und geben vor dem Beginn der jeweiligen Regel `none`.

## Rechtsprechung

Abfrage im RIS am 28. Dezember 2026. VwGH, Suche „Salzburger Campingplatzgesetz“: ein Treffer zum Gesetz vor 2013 (11258/77, nur Trefferliste); Justiz: kein Treffer; LVwG: 12 Treffer, davon gelesen nur LVwG Salzburg 405-3/509/1/12-2019 (Begriff Zelt, betrifft § 13) und LVwG Vorarlberg LVwG-1-345/2025-R21; die übrigen nicht gelesen. Zu § 16 nichts Gelesenes.

## Befunde

* **Ein altes Wohnmobil muss die neuen Regeln erst ab dem 2. Oktober 2032 einhalten (`alt_wohnmobil_erst_2032`):** § 16 Abs 7 gibt Objekten, die am 1. Oktober 2022 bestanden und dem alten Recht entsprachen, zehn Jahre.
* **Auch ein altes einteiliges Mobilheim kann darunter fallen (`alt_mobilheim_als_wohnwagen`):** Abs 7 nennt Mobilheime nicht, führt aber § 7c Abs 2 bis 4 an; nach § 16 Abs 4 hießen einteilige ortsbewegliche Wohnobjekte nach dem alten Recht „Wohnwagen“ (Lesart).
* **Wie hoch die Überschreitung für die Auskunft sein muss, ist offen (`auskunft_lesarten`):** 10 Prozent der Stellplätze über der Grenze (ab 40 von 100) oder 10 Prozent der Grenze (ab 33 von 100).

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 16 Abs 7 nennt Wohnmobile und Wohnwagen samt Zubehör, führt aber die Mobilheim-Regeln des § 7c Abs 2 bis 4 an.
* § 7c Abs 5 sagt nicht, worauf sich die 10 % beziehen.

## Nicht modelliert

* § 16 Abs 2 (bestehende Bewilligungen bleiben unberührt: was der alte Bescheid deckt, ist Eingabe, seine Schutzwirkung bleibt `offen`); § 16 Abs 9 (§ 4 Abs 1 in der Fassung LGBl Nr 14/2024, ohne Übergangsregel).
* Abs 4 ist eine Auslegungsregel zu § 2 in der Fassung LGBl Nr 44/2013; ob ein Objekt „einteilig“ und „ortsbeweglich“ war, ist Eingabe.
* Ob ein Fristende, das auf einen freien Tag fällt, verschoben wird (kein Fall bei diesem Stichtag; der 1. Oktober 2032 ist ein Freitag).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 7c Abs 1a und 5, 16 Abs 3 bis 8 und 11 S.CampG | `alt_wohnmobil_erst_2032`, `alt_mobilheim_als_wohnwagen`, `anteil_alt_grenze`, `auskunft_lesarten`, `mobilheim_verzeichnis_grenze`

namespace AustrianLawLean.SbgCampG.Uebergang

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- § 16 Abs 5: die Novelle LGBl Nr 52/2022 tritt am 1. Oktober 2022 in Kraft. -/
def novelle2022 : Datum := ⟨2022, 10, 1⟩

/-- Der letzte Tag der zehn Jahre des § 16 Abs 7 und 8 (Zählweise: Jahrestag, Annahme). -/
def schonfristEnde : Datum := ⟨2032, 10, 1⟩

/-- Die Objekte, nach denen § 16 Abs 7 fragt. `einteiligesMobilheim`: mit Wohneinrichtung, einteilig und ortsbeweglich, nach § 16 Abs 4 nach altem Recht ein „Wohnwagen“. -/
inductive Objekt where
  | wohnmobil
  | wohnwagen
  /-- Zubehör von Wohnmobilen und Wohnwagen (§ 16 Abs 7), nicht von Zelten. -/
  | zubehoer
  | einteiligesMobilheim
  | anderesMobilheim
  | zelt
  deriving DecidableEq, Repr

/-- § 16 Abs 7: Müssen die §§ 7a, 7b und 7c Abs 2 bis 4 (Fassung LGBl Nr 52/2022) für dieses Objekt am `stichtag` erfüllt sein?
    `bestandAm2022`: das Objekt stand am 1. Oktober 2022 auf dem Campingplatz. `altRechtErfuellt`: es entsprach dem bisher geltenden Gesetz.
    Für Zelte und für mehrteilige Mobilheime gibt Abs 7 keine Schonfrist. `durchBescheidGedeckt`: Ein Bewilligungsbescheid deckt diesen Bestand;
    § 16 Abs 2 lässt bestehende Bewilligungen unberührt. Wo Abs 7 keine Schonfrist gibt, ist es für Bestand mit (möglicher) Deckung deshalb `offen`
    statt `ja`: Was der Bescheid schützt, sagt das Gesetz nicht. `none`: vor dem 1. Oktober 2022 galten die neuen Regeln noch nicht.
    Am 1. Oktober 2032 selbst, dem letzten Tag der zehn Jahre, ist es `offen`. -/
def neueRegelnGelten (stichtag : Datum) (o : Objekt) (bestandAm2022 : Bool) (altRechtErfuellt durchBescheidGedeckt : Wertung) : Option Wertung :=
  if Datum.lt stichtag novelle2022 then none
  else some (
    let geschuetzt : Wertung :=
      match o with
      | .wohnmobil | .wohnwagen | .zubehoer | .einteiligesMobilheim => if bestandAm2022 then altRechtErfuellt else .nein
      | .anderesMobilheim | .zelt => .nein
    match geschuetzt with
    | .nein =>
      if bestandAm2022 then (match durchBescheidGedeckt with | .nein => .ja | _ => .offen) else .ja
    | g =>
      if Datum.lt schonfristEnde stichtag then .ja
      else if stichtag = schonfristEnde then .offen
      else match g with | .ja => .nein | _ => .offen)

/-- **Satz:** Ein am 1. Oktober 2022 bestehendes, altrechtskonformes Wohnmobil muss die neuen Regeln bis 30. September 2032 nicht erfüllen, am 1. Oktober 2032 ist es offen, ab 2. Oktober 2032 muss es. -/
theorem alt_wohnmobil_erst_2032 :
    neueRegelnGelten ⟨2022, 10, 1⟩ .wohnmobil true .ja .offen = some .nein ∧ neueRegelnGelten ⟨2032, 9, 30⟩ .wohnmobil true .ja .offen = some .nein ∧
      neueRegelnGelten ⟨2032, 10, 1⟩ .wohnmobil true .ja .offen = some .offen ∧ neueRegelnGelten ⟨2032, 10, 2⟩ .wohnmobil true .ja .offen = some .ja ∧
      neueRegelnGelten ⟨2026, 9, 1⟩ .wohnmobil true .offen .nein = some .offen ∧
      neueRegelnGelten ⟨2022, 9, 30⟩ .wohnmobil true .ja .offen = none := by
  decide

/-- **Satz:** Ein einteiliges ortsbewegliches Mobilheim aus der Zeit davor fällt wie ein Wohnwagen unter die Schonfrist, ein mehrteiliges nicht (Lesart zu § 16 Abs 4 und 7). Deckt ein Bescheid das mehrteilige, ist die Antwort offen. -/
theorem alt_mobilheim_als_wohnwagen :
    neueRegelnGelten ⟨2026, 9, 1⟩ .einteiligesMobilheim true .ja .nein = some .nein ∧
      neueRegelnGelten ⟨2026, 9, 1⟩ .anderesMobilheim true .ja .nein = some .ja ∧
      neueRegelnGelten ⟨2026, 9, 1⟩ .anderesMobilheim true .ja .ja = some .offen ∧
      neueRegelnGelten ⟨2026, 9, 1⟩ .zelt true .ja .offen = some .offen := by
  decide

/-- **Satz:** Wer am 1. Oktober 2022 nicht dort stand, hat keine Schonfrist, gleich welches Objekt; wer dem alten Recht nicht entsprach und keinen deckenden Bescheid hat, auch nicht. -/
theorem ohne_bestand_keine_schonfrist (o : Objekt) (a b : Wertung) (t : Datum) (h : Datum.lt t novelle2022 = false) :
    neueRegelnGelten t o false a b = some .ja ∧ neueRegelnGelten t o true .nein .nein = some .ja := by
  cases o <;> simp [neueRegelnGelten, h]

example : neueRegelnGelten ⟨2024, 5, 1⟩ .wohnwagen false .ja .ja = some .ja :=
  (ohne_bestand_keine_schonfrist .wohnwagen .ja .ja ⟨2024, 5, 1⟩ (by decide)).1

/-! ## Die 30-Prozent-Grenze für Altplätze (§ 16 Abs 8, § 15 Abs 1 Z 2) -/

/-- Was die 30-Prozent-Grenze des § 7c Abs 1 für einen Platz am Stichtag verlangt. -/
inductive Anteil where
  /-- Die Grenze ist eingehalten. -/
  | eingehalten
  /-- Alter Überschreiter in der Schonfrist, der nicht weiter erhöht hat. -/
  | geduldet
  /-- Alter Überschreiter, der die Überschreitung erhöht hat; strafbar nach § 15 Abs 1 Z 2 seit 1. August 2026. -/
  | erhoeht
  /-- Überschreitung ohne Schonfrist. -/
  | ueberschritten
  /-- Offen: wenn Zahl der Mobilheime und Überschreitung der Grenze sich verschieden ändern; am 1. Oktober 2032 selbst, ob die Schonfrist noch läuft; bei einer Erhöhung vor dem 1. August 2026, was für sie galt. -/
  | offen
  deriving DecidableEq, Repr

/-- § 16 Abs 8 und § 7c Abs 1: `altUeberschritten` sagt, dass der bestehende und betriebene Platz die Grenze am 1. Oktober 2022 schon überschritten hatte; `vorher` und `stellplaetzeVorher` sind Mobilheime und Stellplätze vor der Änderung, `mobilheime` und `stellplaetze` die jetzigen. Zwei Lesarten der Erhöhung: an der Zahl der Mobilheime oder an der Zahl der Mobilheime über der 30-Prozent-Grenze; gehen sie auseinander, ist die Antwort `offen`. Den Straftatbestand der Erhöhung gibt es erst seit 1. August 2026 (LGBl Nr 64/2026); für eine Erhöhung davor gibt das Modell `offen`. `none` vor dem 1. Oktober 2022. -/
def anteil (stichtag : Datum) (altUeberschritten : Bool) (vorher stellplaetzeVorher mobilheime stellplaetze : Nat) : Option Anteil :=
  if Datum.lt stichtag novelle2022 then none
  else some (
    if Stellplatz.mobilheimAnteilGenuegt mobilheime stellplaetze then .eingehalten
    else if !altUeberschritten || Datum.lt schonfristEnde stichtag then .ueberschritten
    else if decide (vorher < mobilheime) != decide (10 * vorher + 3 * stellplaetze < 10 * mobilheime + 3 * stellplaetzeVorher) then .offen
    else if vorher < mobilheime then (if Datum.lt stichtag ⟨2026, 8, 1⟩ then .offen else .erhoeht)
    else if stichtag = schonfristEnde then .offen
    else .geduldet)

/-- **Satz (Grenzen):** Ein Altplatz mit 40 von 100 Mobilheimen ist bis 30. September 2032 geduldet, ein 41. Mobilheim erhöht die Überschreitung, ab 2. Oktober 2032 ist auch 40 zu viel; ein neuer Platz ist es sofort. -/
theorem anteil_alt_grenze :
    anteil ⟨2032, 9, 30⟩ true 40 100 40 100 = some .geduldet ∧ anteil ⟨2032, 9, 30⟩ true 40 100 41 100 = some .erhoeht ∧
      anteil ⟨2032, 10, 1⟩ true 40 100 40 100 = some .offen ∧ anteil ⟨2032, 10, 2⟩ true 40 100 40 100 = some .ueberschritten ∧
      anteil ⟨2026, 7, 31⟩ true 40 100 41 100 = some .offen ∧ anteil ⟨2026, 8, 1⟩ true 40 100 41 100 = some .erhoeht ∧
      anteil ⟨2026, 9, 1⟩ false 40 100 40 100 = some .ueberschritten ∧ anteil ⟨2026, 9, 1⟩ true 40 100 30 100 = some .eingehalten ∧
      anteil ⟨2026, 9, 1⟩ true 40 100 41 120 = some .offen ∧ anteil ⟨2026, 9, 1⟩ true 40 100 40 90 = some .offen ∧
      anteil ⟨2022, 9, 30⟩ true 40 100 40 100 = none := by
  decide

/-! ## Verzeichnis und Auskunft (§ 7c Abs 1a und 5) -/

/-- § 7c Abs 1a: Das Verzeichnis ist auf Verlangen binnen eines Monats zu übermitteln und darf dabei nicht älter als einen Monat sein. Rechtzeitig und frisch? Den Inhalt des Verzeichnisses (Gesamtzahl, Zahl der Mobilheime) prüft die Funktion nicht. `offen`, wenn das Ende der Monatsfrist auf einen freien Tag fiele (Verschiebung nicht geregelt). Lesart: ‚älter als ein Monat‘ ab Erstellungstag, gleicher Tag des Folgemonats noch frisch. `none` vor dem 1. August 2026. -/
def verzeichnisGenuegt (verlangt erstellt uebermittelt : Datum) : Option Wertung :=
  if Datum.lt verlangt ⟨2026, 8, 1⟩ then none
  else some (
    if Datum.lt (Datum.plusMonate erstellt 1) uebermittelt then .nein
    else
      let ende := Datum.plusMonate verlangt 1
      match AustrianLawLean.Grundlagen.Fristende.rechtzeitigMitOderOhneVerschiebung ende uebermittelt with
      | .ja => .ja
      | .nein => .nein
      | .offen => .offen)

/-- **Satz (Grenztage):** Verlangt am 1. September 2026: Übermittlung am 1. Oktober mit einem Verzeichnis vom 1. September genügt, am 2. Oktober nicht; ein Verzeichnis, das einen Tag älter als ein Monat ist, genügt nicht. -/
theorem mobilheim_verzeichnis_grenze :
    verzeichnisGenuegt ⟨2026, 9, 1⟩ ⟨2026, 9, 1⟩ ⟨2026, 10, 1⟩ = some .ja ∧
      verzeichnisGenuegt ⟨2026, 9, 1⟩ ⟨2026, 9, 1⟩ ⟨2026, 10, 2⟩ = some .nein ∧
      verzeichnisGenuegt ⟨2026, 9, 1⟩ ⟨2026, 8, 31⟩ ⟨2026, 10, 1⟩ = some .nein ∧
      verzeichnisGenuegt ⟨2026, 7, 31⟩ ⟨2026, 7, 31⟩ ⟨2026, 8, 3⟩ = none := by
  decide +kernel

/-- § 7c Abs 5: Muss mit dem Verzeichnis eine Auskunft mitgeschickt werden, wie die Grenze bis zum Ende der Übergangsfrist erreicht werden soll? Nur für Plätze nach § 16 Abs 8 (`altPlatz`); `nein` auch bei eingehaltener Grenze, nach dem Ende der Übergangsfrist oder wenn im laufenden Kalenderjahr schon eine erteilt wurde. ‚Zumindest 10 %‘ ist nach zwei Lesarten gerechnet (10 Prozent der Stellplätze über der Grenze oder 10 Prozent der Grenze); gehen sie auseinander, ist es `offen`, ebenso am 1. Oktober 2032. `none` vor dem 1. August 2026. -/
def auskunftNoetig (stichtag : Datum) (altPlatz schonErteiltImJahr : Bool) (mobilheime stellplaetze : Nat) : Option Wertung :=
  if Datum.lt stichtag ⟨2026, 8, 1⟩ then none
  else some (
    if !altPlatz || Datum.lt schonfristEnde stichtag then .nein
    else if Stellplatz.mobilheimAnteilGenuegt mobilheime stellplaetze || schonErteiltImJahr then .nein
    else
      let punkte := decide (40 * stellplaetze ≤ 100 * mobilheime)
      let relativ := decide (33 * stellplaetze ≤ 100 * mobilheime)
      if !relativ then .nein
      else if stichtag = schonfristEnde then .offen
      else if punkte then .ja else .offen)

/-- **Satz (Lesarten):** Ein Altplatz mit 100 Stellplätzen braucht bei 32 Mobilheimen keine Auskunft, bei 33 bis 39 ist es offen, ab 40 ist sie nötig; ein neuer Platz, ein Platz nach der Übergangsfrist und wer sie dieses Jahr schon erteilt hat, braucht keine. -/
theorem auskunft_lesarten :
    auskunftNoetig ⟨2026, 9, 1⟩ true false 32 100 = some .nein ∧ auskunftNoetig ⟨2026, 9, 1⟩ true false 33 100 = some .offen ∧
      auskunftNoetig ⟨2026, 9, 1⟩ true false 39 100 = some .offen ∧ auskunftNoetig ⟨2026, 9, 1⟩ true false 40 100 = some .ja ∧
      auskunftNoetig ⟨2026, 9, 1⟩ true true 90 100 = some .nein ∧ auskunftNoetig ⟨2026, 9, 1⟩ false false 90 100 = some .nein ∧
      auskunftNoetig ⟨2032, 10, 1⟩ true false 90 100 = some .offen ∧ auskunftNoetig ⟨2032, 10, 2⟩ true false 90 100 = some .nein ∧
      auskunftNoetig ⟨2026, 7, 31⟩ true false 90 100 = none := by
  decide

/-! ## Anhängige Verfahren (§ 16 Abs 3, 6 und 11) -/

/-- Die Gesetzesfassung, nach der ein anhängiges Verfahren zu Ende geführt wird. -/
inductive Fassung where
  | gesetz1966
  | vor2022
  | vor2026
  | ab2026
  deriving DecidableEq, Repr

/-- § 16 Abs 3, 6 und 11: Ein Verfahren, das beim Inkrafttreten anhängig war, läuft nach den bisherigen Vorschriften weiter. Eingang am Tag des Inkrafttretens selbst: `none` (ob da schon „anhängig“, sagt der Text nicht). -/
def verfahrensFassung (eingang : Datum) : Option Fassung :=
  if eingang = ⟨2013, 7, 1⟩ ∨ eingang = novelle2022 ∨ eingang = ⟨2026, 8, 1⟩ then none
  else if Datum.lt eingang ⟨2013, 7, 1⟩ then some .gesetz1966
  else if Datum.lt eingang novelle2022 then some .vor2022
  else if Datum.lt eingang ⟨2026, 8, 1⟩ then some .vor2026
  else some .ab2026

/-- **Satz (Grenztage):** Ein am 30. September 2022 eingegangenes Ansuchen wird nach der alten Fassung beendet, eines vom 2. Oktober 2022 nach der neuen; der 1. Oktober bleibt offen. -/
theorem verfahren_grenztage :
    verfahrensFassung ⟨2013, 6, 30⟩ = some .gesetz1966 ∧ verfahrensFassung ⟨2013, 7, 2⟩ = some .vor2022 ∧
      verfahrensFassung ⟨2022, 9, 30⟩ = some .vor2022 ∧ verfahrensFassung ⟨2022, 10, 1⟩ = none ∧
      verfahrensFassung ⟨2022, 10, 2⟩ = some .vor2026 ∧ verfahrensFassung ⟨2026, 7, 31⟩ = some .vor2026 ∧
      verfahrensFassung ⟨2026, 8, 2⟩ = some .ab2026 := by
  decide

end AustrianLawLean.SbgCampG.Uebergang

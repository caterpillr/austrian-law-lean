import AustrianLawLean.VStG.Verjaehrung
import AustrianLawLean.WeinG.Qualitaetsstufen

/-!
# Weingesetz 2009: Strafen (§§ 57 und 61)

RIS, Weingesetz 2009 (Gesetzesnummer `20006524`), Fassung am 31. Dezember 2026.
Fassung: § 57 (`NOR40181280`), § 61 (`NOR40181281`), Weingesetz 2009 (Gesetzesnummer `20006524`), Fassung ab 14. Juni 2016.

## Geltungsbeginn

Die Funktionen mit Tattag geben für Taten vor dem 14. Juni 2016 `none` bzw. `nichtGeprueft`; frühere Fassungen der §§ 57
und 61 (`NOR40111494`, `NOR40125928`, `NOR40152214`) sind nur auf den Wortlaut der hier gerechneten Stellen durchgesehen,
nicht modelliert.

## Was der Text sagt

§ 57 Abs 1: Die in Z 1 bis 9 genannten Taten sind, „sofern die Tat nicht nach einer anderen Bestimmung mit strengerer
Strafe bedroht ist, vom Gericht mit Freiheitsstrafe bis zu sechs Monaten oder mit Geldstrafe bis zu 360 Tagessätzen zu
bestrafen“. Abs 3: Fahrlässigkeit ist bei Z 1, 2, 6, 7, 8 und 9 mit Geldstrafe bis zu 360 Tagessätzen zu bestrafen.

§ 61 Abs 1: bis zu 1 820 €; Abs 2: bis zu 7 270 €; Abs 3: wie Abs 1; Abs 4 (EU-Verordnungen): bis zu 7 270 €, jeweils
subsidiär. Abs 5: „Die Verfolgung einer Person wegen einer der in den Abs. 1 bis 4 angeführten Verwaltungsübertretungen
ist unzulässig, wenn gegen sie binnen Jahresfrist keine Verfolgungshandlung vorgenommen wurde.“

## Annahmen (Lesarten)

* **Subsidiarität** ist eine Wertung (`strengereAndereStrafe`): Ob die Tat auch unter eine strengere Strafbestimmung
  fällt, prüft das Modell nicht.
* **Vorrang (§ 61 Abs 1 bis 4):** Abs 1 bis 3 weichen jeder anderen Bestimmung mit strengerer Strafe, Abs 4 nur einer
  „in die Zuständigkeit der Gerichte fallenden strafbaren Handlung“. Die Eingabe `vorrang` meint je Absatz seine Regel.
* **Jahresfrist (Abs 5):** Beginn mit dem Abschluss der Tat wie nach § 31 Abs 1 VStG (der Text nennt keinen Beginn); die
  Rechnung ist `VStG.Verjaehrung.verfolgungsfristEnde` mit dem Kalender des Aufrufers, samt Frühjahr 2020. Die dreijährige
  Strafbarkeitsverjährung des § 31 Abs 2 VStG gilt daneben und wird hier nicht wiederholt.

## Wortlautfragen ohne eigenen Rechtssatz (nicht als Spannung geführt)

* **§ 61 Abs 3 Z 2** bestraft, wer Prädikatswein „entgegen § 11 Abs. 3 vor dem dort genannten Zeitpunkt an den
  Verbraucher abgibt“. § 11 Abs 3 regelt seit 14. Juni 2016 nur noch, ab wann die Weine zur Prüfnummer eingereicht
  werden dürfen; die frühere Fassung (`NOR40125923`) verbot die Abgabe an den Verbraucher vor dem 1. Jänner bzw. 1. Mai.
  Die Strafbestimmung wurde nicht angepasst. Ob eine frühe Abgabe noch „entgegen § 11 Abs. 3“ geschieht, ist offen:
  Das Modell antwortet vor dem genannten Tag `offen`, ab ihm `nein`. Gegenlesart zum `nein`: Die Ziffer verweist
  weiter auf die frühere Regel (nur in Flaschen abgefüllter Wein; Spätlese ab 1. Jänner, sonstige Prädikatsweine samt
  Auslese erst ab 1. Mai); dann wäre etwa eine Auslese im Februar noch zu früh abgegeben. Die Erläuterungen
  zur Novelle BGBl. I Nr. 47/2016 (1061 BlgNR XXV. GP, Zu Z 29) begründen die Umstellung auf die Einreichung, zu § 61 Abs 3
  sagen sie nichts; § 61 Abs 3 ist unverändert. Als Fehler verzeichnet: `site/fehler/weing-61-abs-3-z-2-verweis-11-abs-3.md`.
* **§ 61 Abs 2 Z 7** nennt „§ 11 Abs. 1 oder 2 Z 1, 2 oder 3“, nicht § 11 Abs 2 Z 4 (keine Anreicherung), und
  § 61 Abs 2 Z 1 nimmt den Zuckerzusatz zu Prädikatswein aus. Das ist keine Lücke: Durch Anreicherung behandelte
  Prädikatsweine sind nach § 16 Abs 2 verfälschte Erzeugnisse, die nach § 18 Abs 1 Z 3 nicht in Verkehr dürfen; das ist
  nach § 57 Abs 1 Z 1 gerichtlich strafbar (nur diese Kette, nicht modelliert als Funktion).
* **§ 61 Abs 3 Z 8 bis 10** verweisen auf §§ 38, 39 und 40. Die am 31. Dezember 2026 abgerufene Gesamtfassung enthält
  keine solchen Paragraphen (nach § 37 folgt § 41). Ob sie aufgehoben wurden, ist nicht geprüft; das Modell rechnet
  diese Ziffern nicht.

## Rechtsprechung

Abgefragt am 31. Dezember 2026 über den Reader (Norm „WeinG 2009 § 57“ und „§ 61“ bei Justiz, Vwgh, Vfgh und Lvwg):

* VwGH Ra 2016/10/0010, 31. 1. 2018, `JWR_2016100010_20180131L01`: Wein aus nicht klassifizierbaren Keltertraubensorten
  herzustellen, ist eine Übertretung nach § 61 Abs 4.
* VwGH Ra 2017/10/0015, 24. 10. 2017, `JWR_2017100015_20171024L01`: Die Verwendung einer geschützten Bezeichnung für ein
  Erzeugnis, das die Bedingungen nicht erfüllt, ist nach § 61 Abs 4 (damals mit der Verordnung (EG) Nr. 1234/2007)
  ein Begehungsdelikt.
* Zu § 57 keine Treffer. Die LVwG-Treffer zu § 61 (Niederösterreich, LVwG-S-1030/001-2023, -2483/001-2021 und
  -2487/001-2021) wenden Abs 1 bis 3 an und entscheiden keine der hier gerechneten Fragen.

Zur Bestandsmeldung (§ 61 Abs 1 Z 4) siehe `WeinG.Meldungen`. Die OGH-Rechtssätze zur Subsidiarität und zur Geldstrafe ergingen zum Weingesetz 1961 und 1985
(RS0066191, RS0082849) und werden nicht übertragen.

## Befunde

* Fahrlässig bleibt straflos nach § 57, wer eine Tat nach Z 3, 4 oder 5 begeht (Prüfnummer, Bestätigungen oder
  Banderole zur Täuschung, Mitwirkungspflichten); für Z 1, 2, 6 bis 9 ist es eine Geldstrafe (Satz `fahrlaessig_grenze`).
* § 61 Abs 2 Z 7 nennt § 11 Abs 2 Z 4 nicht (Satz `anreicherung_nicht_in_z7`); die Anreicherung ist über § 16 Abs 2 und
  § 18 Abs 1 Z 3 gerichtlich erfasst (siehe oben).

## Nicht modelliert

* § 57 Abs 2 (Geldstrafe neben strengerer Strafe): nur als Hinweisausgang `strengereBestimmung`. § 57 Abs 4 nur die
  Voraussetzungen der Urteilsveröffentlichung, § 57 Abs 5 Gewerbeentzug („kann“): nicht gerechnet.
* §§ 58 bis 60, 62 bis 64 (Einziehung, Verwertung, Verfall, Kosten).
* § 61 Abs 1 Z 4: siehe `WeinG.Meldungen`.
* Die einzelnen Tatbestände des § 61 Abs 1 bis 4 (gerechnet sind nur Höchstbeträge, Abs 2 Z 7, Abs 3 Z 2 und Abs 5) und
  § 57 Abs 1 Sätze 2 und 3 (zusätzliche Geldstrafe, Abschöpfen des Nutzens).

@nicht-modelliert 20006524/p57/abs2: Geldstrafe neben strengerer Bestimmung; nur Ausgang `strengereBestimmung`
@nicht-modelliert 20006524/p57/abs4/satz3: Die Entscheidung über die Urteilsveröffentlichung ist Teil des Strafausspruches und mit ihm anfechtbar; keine Rechenfolge
@nicht-modelliert 20006524/p57/abs5: Entzug der Gewerbeberechtigung durch die Gewerbebehörde („kann“) und Mitteilungspflicht der Gerichte

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 57 Abs 1 und 3, 61 Abs 1 bis 5 WeinG 2009 | `fahrlaessig_grenze`, `strafrahmen`, `anreicherung_nicht_in_z7`, `weing_jahresfrist_grenze`

namespace AustrianLawLean.WeinG.Strafen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.AVG.Fristen (Kalender Tag tagNr kalender2026)

/-- Beginn der Fassung der §§ 57 und 61. -/
def fassungBeginn : Datum := ⟨2016, 6, 14⟩

/-- Schuldform. -/
inductive Schuld where
  /-- Vorsatz. -/
  | vorsatz
  /-- Fahrlässigkeit. -/
  | fahrlaessig
  deriving DecidableEq, Repr

/-- Gerichtlicher Strafrahmen: Höchstmaß der Freiheitsstrafe in Monaten (`none`: keine) und der Geldstrafe in
    Tagessätzen. -/
structure Rahmen where
  /-- Höchstens so viele Monate Freiheitsstrafe. -/
  monate : Option Nat
  /-- Höchstens so viele Tagessätze. -/
  tagessaetze : Nat
  deriving DecidableEq, Repr

/-- Ergebnis nach § 57 Abs 1 und 3. -/
inductive Gericht where
  /-- Vom Gericht mit diesem Rahmen zu bestrafen. -/
  | rahmen (r : Rahmen)
  /-- § 57 bestraft diese Tat in dieser Schuldform nicht. Andere Bestimmungen bleiben unberührt. -/
  | nichtNachP57
  /-- Die Tat ist nach einer anderen Bestimmung strenger bedroht; § 57 Abs 2 regelt die Geldstrafe. -/
  | strengereBestimmung
  /-- Nicht entscheidbar: Subsidiarität offen. -/
  | offen
  /-- Tat vor dem 14. Juni 2016 oder Ziffer außerhalb von 1 bis 9. -/
  | nichtGeprueft
  deriving DecidableEq, Repr

/-- § 57 Abs 1 und 3: Strafrahmen für die Tat der Ziffer `ziffer` (1 bis 9). `tatbestandErfuellt`: alle Merkmale der
    Ziffer liegen vor, etwa der Täuschungszweck bei Z 3 und 4 oder die Stellung als Betriebsinhaber bei Z 5.

@key 20006524/p57/abs1
@key 20006524/p57/abs3 -/
def gericht (tattag : Datum) (ziffer : Nat) (s : Schuld) (tatbestandErfuellt strengereAndereStrafe : Wertung) : Gericht :=
  if Datum.lt tattag fassungBeginn || decide (ziffer < 1 ∨ 9 < ziffer) then .nichtGeprueft
  else
    let tatbestand : Option Rahmen :=
      match s with
      | .vorsatz => some ⟨some 6, 360⟩
      | .fahrlaessig => if [1, 2, 6, 7, 8, 9].contains ziffer then some ⟨none, 360⟩ else none
    match tatbestand, tatbestandErfuellt, strengereAndereStrafe with
    | none, _, _ => .nichtNachP57
    | some _, .nein, _ => .nichtNachP57
    | some _, .offen, _ => .offen
    | some _, .ja, .ja => .strengereBestimmung
    | some _, .ja, .offen => .offen
    | some r, .ja, .nein => .rahmen r

/-- Fehlt ein Merkmal der Ziffer (etwa der Täuschungszweck), greift § 57 nicht; ist es offen, bleibt es offen. -/
theorem gericht_tatbestand :
    gericht ⟨2026, 9, 1⟩ 3 .vorsatz .nein .nein = .nichtNachP57 ∧
    gericht ⟨2026, 9, 1⟩ 3 .vorsatz .offen .nein = .offen := by decide +kernel

/-- § 57 Abs 4: Ist im Strafurteil auf die Veröffentlichung zu erkennen? `zweimalVorverurteilt`: schon zwei Mal wegen
    Taten aus derselben schädlichen Neigung; `befuerchtung`: die Befürchtung weiterer Straftaten mit nicht bloß leichten
    Folgen. Die Funktion betrifft nur das Urteil wegen § 57; wird nach einem strengeren Gesetz verurteilt und § 57
    deshalb nicht angewandt (Satz 2), beantwortet sie die Frage nicht.

@key 20006524/p57/abs4/satz1
@nicht-modelliert 20006524/p57/abs4/satz2: Veröffentlichung bei Verurteilung nach einem strengeren Strafgesetz -/
def veroeffentlichung (zweimalVorverurteilt : Bool) (befuerchtung : Wertung) : Wertung :=
  if zweimalVorverurteilt then befuerchtung else .nein

/-- Der Absatz des § 61, unter den die Übertretung fällt. -/
inductive Absatz where
  /-- Abs 1 (etwa Meldungen, Aufzeichnungen, Banderole). -/
  | abs1
  /-- Abs 2 (Herstellungsvorschriften und Verkehr). -/
  | abs2
  /-- Abs 3 (Bezeichnung, Abgabezeit, Lesegut, Prüfnummer). -/
  | abs3
  /-- Abs 4 (Zuwiderhandeln gegen die EU-Verordnungen). -/
  | abs4
  deriving DecidableEq, Repr

/-- Höchstbetrag der Geldstrafe in Cent.

@key 20006524/p61/abs2/s1
@key 20006524/p61/abs4 -/
def hoechstCent : Absatz → Nat
  | .abs1 => 182000
  | .abs2 => 727000
  | .abs3 => 182000
  | .abs4 => 727000

/-- § 61 Abs 1 bis 4: Ist eine Geldstrafe von `cent` zulässig? `vorrang`: die Subsidiarität des Absatzes greift, bei Abs 1
    bis 3 eine strengere andere Bestimmung, bei Abs 4 nur eine gerichtlich strafbare Handlung. `none`: nicht geprüft (vor der Fassung) oder offene bzw.
    zutreffende strengere Bestimmung; dann ist nicht nach § 61 zu bestrafen bzw. nicht entscheidbar.

@key 20006524/p61/abs1
@key 20006524/p61/abs3 -/
def geldstrafeZulaessig (tattag : Datum) (a : Absatz) (vorrang : Wertung) (cent : Nat) : Option Bool :=
  if Datum.lt tattag fassungBeginn then none
  else match vorrang with
    | .nein => some (decide (cent ≤ hoechstCent a))
    | _ => none

/-- Verstoß gegen § 11 Abs 2: welche Ziffer. -/
inductive Praedikatsverstoss where
  /-- Z 1: die Voraussetzungen der Stufe fehlen. -/
  | z1
  /-- Z 2: keine Mostwäger-Bestätigung. -/
  | z2
  /-- Z 3: Süßung oder Restsüße nicht durch Gärungsunterbrechung. -/
  | z3
  /-- Z 4: Anreicherung. -/
  | z4
  deriving DecidableEq, Repr

/-- § 61 Abs 2 Z 7: Nennt die Ziffer den Verstoß gegen § 11 Abs 2? `true` nur für Z 1 bis 3; Z 4 nennt sie nicht.

@key 20006524/p61/abs2/z7 -/
def z7Nennt : Praedikatsverstoss → Bool
  | .z1 | .z2 | .z3 => true
  | .z4 => false

/-- § 61 Abs 3 Z 2 mit § 11 Abs 3: Ist die Abgabe eines Prädikatsweins der Stufe `s` an Verbraucher am Tag `tag` nach
    dieser Ziffer strafbar? Vor dem Zeitpunkt des § 11 Abs 3 `offen` (siehe Dateikopf), ab ihm `nein`. `none`: vor der
    Fassung.

@key 20006524/p61/abs3/z2 -/
def zuFruehAbgegeben (s : Qualitaetsstufen.Stufe) (erntejahr : Nat) (tag : Datum) : Option Wertung :=
  (Qualitaetsstufen.einreichbar s erntejahr tag).map (fun ab => if ab then .nein else .offen)

/-- § 61 Abs 5: Ist die Verfolgung am Tag `heute` unzulässig? Binnen Jahresfrist ab dem Abschluss der Tat keine
    Verfolgungshandlung. `kal`: Kalender für das Fristende; `erfolgSpaeter`: Tag eines erst später eingetretenen Erfolgs
    (§ 31 Abs 1 VStG; `none`: keiner). `none`: Tat vor dem 14. Juni 2016.

@key 20006524/p61/abs5 -/
def verfolgungUnzulaessig (kal : Kalender) (tatende : Datum) (erfolgSpaeter : Option Datum) (handlungen : List Tag) (heute : Tag) : Option Bool :=
  if Datum.lt tatende fassungBeginn then none
  else
    let t : VStG.Verjaehrung.Tat := ⟨tatende, erfolgSpaeter⟩
    some (!VStG.Verjaehrung.verfolgungszeitig (some kal) t handlungen &&
      decide (VStG.Verjaehrung.verfolgungsfristEnde (some kal) t < heute))

/-- Vorsätzlich: alle neun Ziffern bis sechs Monate oder 360 Tagessätze, fahrlässig nur Z 1, 2, 6 bis 9 und nur
    Geldstrafe. -/
theorem fahrlaessig_grenze :
    (∀ z ∈ [1, 2, 3, 4, 5, 6, 7, 8, 9], gericht ⟨2026, 9, 1⟩ z .vorsatz .ja .nein = .rahmen ⟨some 6, 360⟩) ∧
    (∀ z ∈ [1, 2, 6, 7, 8, 9], gericht ⟨2026, 9, 1⟩ z .fahrlaessig .ja .nein = .rahmen ⟨none, 360⟩) ∧
    (∀ z ∈ [3, 4, 5], gericht ⟨2026, 9, 1⟩ z .fahrlaessig .ja .nein = .nichtNachP57) := by decide +kernel

/-- Die übrigen Ausgänge: strengere Bestimmung, offene Subsidiarität, alte Tat, Ziffer außerhalb. -/
theorem gericht_uebrige :
    gericht ⟨2026, 9, 1⟩ 1 .vorsatz .ja .ja = .strengereBestimmung ∧
    gericht ⟨2026, 9, 1⟩ 1 .vorsatz .ja .offen = .offen ∧
    gericht ⟨2026, 9, 1⟩ 3 .fahrlaessig .ja .ja = .nichtNachP57 ∧
    gericht ⟨2016, 6, 13⟩ 1 .vorsatz .ja .nein = .nichtGeprueft ∧
    gericht ⟨2016, 6, 14⟩ 1 .vorsatz .ja .nein = .rahmen ⟨some 6, 360⟩ ∧
    gericht ⟨2026, 9, 1⟩ 0 .vorsatz .ja .nein = .nichtGeprueft ∧
    gericht ⟨2026, 9, 1⟩ 10 .vorsatz .ja .nein = .nichtGeprueft := by decide +kernel

/-- Veröffentlichung: nur nach zwei Vorverurteilungen und mit der Befürchtung. -/
theorem veroeffentlichung_bedingungen :
    veroeffentlichung true .ja = .ja ∧ veroeffentlichung false .ja = .nein ∧ veroeffentlichung true .offen = .offen := by
  decide

/-- § 61: bis 1 820 € (Abs 1 und 3) bzw. 7 270 € (Abs 2 und 4), an der Grenze zulässig, ein Cent mehr nicht. -/
theorem strafrahmen :
    geldstrafeZulaessig ⟨2026, 9, 1⟩ .abs1 .nein 182000 = some true ∧
    geldstrafeZulaessig ⟨2026, 9, 1⟩ .abs1 .nein 182001 = some false ∧
    geldstrafeZulaessig ⟨2026, 9, 1⟩ .abs3 .nein 182001 = some false ∧
    geldstrafeZulaessig ⟨2026, 9, 1⟩ .abs2 .nein 727000 = some true ∧
    geldstrafeZulaessig ⟨2026, 9, 1⟩ .abs2 .nein 727001 = some false ∧
    geldstrafeZulaessig ⟨2026, 9, 1⟩ .abs4 .nein 727001 = some false ∧
    geldstrafeZulaessig ⟨2026, 9, 1⟩ .abs4 .ja 1 = none ∧
    geldstrafeZulaessig ⟨2026, 9, 1⟩ .abs4 .offen 1 = none ∧
    geldstrafeZulaessig ⟨2016, 6, 13⟩ .abs1 .nein 1 = none := by decide +kernel

/-- § 61 Abs 2 Z 7 nennt § 11 Abs 2 Z 1 bis 3, nicht Z 4 (Anreicherung; diese ist über §§ 16, 18 und 57 erfasst). -/
theorem anreicherung_nicht_in_z7 :
    z7Nennt .z1 = true ∧ z7Nennt .z2 = true ∧ z7Nennt .z3 = true ∧ z7Nennt .z4 = false := by decide

/-- Abgabe: Spätlese 2025 an Verbraucher am 31. Dezember 2025 offen, am 1. Jänner 2026 nicht nach Z 2 strafbar; Eiswein
    am 31. März 2026 offen. -/
theorem abgabe_zu_frueh :
    zuFruehAbgegeben .spaetlese 2025 ⟨2025, 12, 31⟩ = some .offen ∧
    zuFruehAbgegeben .spaetlese 2025 ⟨2026, 1, 1⟩ = some .nein ∧
    zuFruehAbgegeben .eiswein 2025 ⟨2026, 3, 31⟩ = some .offen ∧
    zuFruehAbgegeben .eiswein 2015 ⟨2016, 6, 13⟩ = none := by decide +kernel

/-- Jahresfrist: Tat abgeschlossen am Dienstag, 1. September 2026: Verfolgungshandlung am 1. September 2027
    (Mittwoch) rechtzeitig; ohne Handlung am 1. September 2027 noch zulässig, am 2. September unzulässig. -/
theorem weing_jahresfrist_grenze :
    verfolgungUnzulaessig kalender2026 ⟨2026, 9, 1⟩ none [] (tagNr 2027 9 1) = some false ∧
    verfolgungUnzulaessig kalender2026 ⟨2026, 9, 1⟩ none [] (tagNr 2027 9 2) = some true ∧
    verfolgungUnzulaessig kalender2026 ⟨2026, 9, 1⟩ none [tagNr 2027 9 1] (tagNr 2027 9 2) = some false ∧
    verfolgungUnzulaessig kalender2026 ⟨2026, 9, 1⟩ none [tagNr 2027 9 2] (tagNr 2027 9 3) = some true ∧
    verfolgungUnzulaessig kalender2026 ⟨2016, 6, 13⟩ none [] (tagNr 2027 9 2) = none := by decide +kernel

end AustrianLawLean.WeinG.Strafen

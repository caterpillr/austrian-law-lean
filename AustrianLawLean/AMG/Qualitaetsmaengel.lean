import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Hämovigilanz, Rückverfolgbarkeit und Qualitätsmängel, gefälschte Arzneimittel (§§ 75n bis 75q AMG)

Fassung: RIS, Arzneimittelgesetz (AMG, Gesetzesnummer `10010441`), geltende Fassung am 1. Jänner 2027, CC BY 4.0. § 75n (`NOR40143550`), § 75o (`NOR40143551`), § 75p (`NOR40256845`), § 75q
(`NOR40256846`).

* **§ 75n Abs 1, 3:** Blutbetriebe, Blutdepotleitungen (sonst ärztliche Leitung der Krankenanstalt) und niedergelassene Ärzte melden ernste Zwischenfälle und Reaktionen „unverzüglich“.
* **§ 75q Abs 1:** Qualitätsmängel sind Mängel im Sinne des § 4 und Mängel einer in Verkehr gebrachten Arzneispezialität hinsichtlich Handelspackungen, Zusammensetzung oder Beschaffenheit,
  „wenn dadurch eine Gefährdung von Leben oder Gesundheit zu besorgen ist“.
* **Abs 3:** Der Zulassungsinhaber meldet „unverzüglich, spätestens aber innerhalb von 15 Tagen nach Bekanntwerden“ und bewahrt den Originalwortlaut „fünf Jahre“ auf; Abs 4: bei
  unmittelbarer Gefahr unverzüglich.
* **Abs 7:** Information der Öffentlichkeit „unverzüglich, längstens aber innerhalb von 24 Stunden“.

## Rechtsprechung

Abgefragt am 2. Jänner 2027 mit `ris.py judikatur` (Justiz und VwGH, nur Rechtssätze, Volltexte nicht gelesen) für „AMG §N“ zu §§ 75n bis 75q: kein einschlägiger Treffer.

## Spannungen

### Ausnahme verweist auf §§ 75a bis 75c

* **Art:** Wortlaut.
* **Wortlaut:** § 75o nimmt von den „Meldeverpflichtungen der §§ 75a bis § 75c“ die nach dem Gewebesicherheitsgesetz zu meldenden Fälle aus. §§ 75a bis 75c der geltenden Fassung enthalten keine
  Meldepflichten (Verordnungsermächtigung, System der Behörde, Internetportal); in der Fassung vor BGBl. I Nr. 110/2012 standen dort die Meldepflichten der Berufe und der Zulassungsinhaber.
* **Rechtsprechung:** keine gefunden.
* **Modell:** Auf welche Meldepflichten die Ausnahme heute zielt, ist offen (`ausnahmeGewebe`).

## Annahmen

* **Dem Schlussteil des § 75q Abs 1** („wenn dadurch …“) werden beide Ziffern unterstellt.
* **„genannten Frist“ (Abs 6):** die Fristen der Abs 3 und 4.
* **Unverzüglich und 15 Tage (Abs 3):** Die Pflicht lautet auf „unverzüglich“, die 15 Tage sind die äußerste Grenze. Sicher rechtzeitig ist nur die Meldung am selben Tag; danach ist bis zum
  15. Tag `offen`, ob sie noch unverzüglich war. Bei freiem Ende ist offen, ob es rückt; bei unmittelbarer Gefahr (Abs 4) rückt nichts.
* **Aufbewahrung:** Fünf Jahre ab der Mitteilung; der Tag des Fristendes gehört noch dazu.

## Nicht modelliert

* @nicht-modelliert p75n/abs4: Verordnungsermächtigung.
* @nicht-modelliert p75n/abs5: Information der Blutspendeeinrichtung durch die Behörde.
* @nicht-modelliert p75q/abs7/satz3: Schon getroffene Maßnahmen des Zulassungsinhabers berücksichtigt die Behörde beim Inhalt der Information; ob sie warnt, ändert das nicht.
* @nicht-modelliert p75q/abs7/satz4: Überprüfung der Veröffentlichung auf Antrag wie nach § 75c Abs 2; dieselbe Funktion (`Pharmakovigilanz.veroeffentlichungKorrektur`).
* @nicht-modelliert p75p/abs1: Verweis auf die Rückverfolgbarkeit des Gewebesicherheitsgesetzes; dessen Regeln.
* @nicht-modelliert p75p/abs2: Verweis auf die Meldepflichten des Gewebesicherheitsgesetzes; dessen Regeln.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 75n–75q AMG: Hämovigilanz, Qualitätsmängel mit 15-Tage-Frist, Aufbewahrung, Schnellwarnung | `amg_qualitaetsmangel_fristen`, `amg_qualitaetsmangel_begriff`

namespace AustrianLawLean.AMG.Qualitaetsmaengel

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigAvgOderArt5)
open Grundlagen.Wertung.Wertung

/-- § 75q Abs 1: Ist es ein Qualitätsmangel? `mangelNachP4`: Mangel im Sinne des § 4; `packungZusammensetzungBeschaffenheit`: Mangel einer in Verkehr gebrachten Arzneispezialität; in beiden Fällen
    nur, wenn dadurch eine Gefährdung zu besorgen ist.
    * @key p75q/abs1/satz1
    * @key p75q/abs1/z1
    * @key p75q/abs1/z2
    * @key p75q/abs1/s1 -/
def qualitaetsmangel (mangelNachP4 packungZusammensetzungBeschaffenheit : Bool) (gefaehrdungZuBesorgen : Wertung) : Wertung :=
  und (ofBool (mangelNachP4 || packungZusammensetzungBeschaffenheit)) gefaehrdungZuBesorgen

/-- Wer von einem Mangel erfährt. -/
inductive Informierter where
  /-- Ärzte, Zahnärzte, Tierärzte, Dentisten, Hebammen, Apotheker, befugte Gewerbetreibende und Drogisten, nicht unter § 75j. -/
  | gesundheitsberuf
  /-- Zulassungsinhaber, auch Inhaber der Registrierung einer traditionellen pflanzlichen Arzneispezialität (§ 75 Abs 2). -/
  | zulassungsinhaber
  /-- Registrierungsinhaber apothekeneigener oder homöopathischer Arzneispezialitäten (Abs 5). -/
  | registrierungsinhaber
  /-- Inhaber einer Parallelimport-Genehmigung (Abs 6). -/
  | parallelimporteur
  /-- Patientin, Patient oder sonst wer. -/
  | andere
  deriving DecidableEq, Repr

/-- Die Pflicht nach § 75q Abs 2 bis 6. -/
inductive Mangelpflicht where
  /-- Bundesamt unverzüglich informieren. -/
  | unverzueglichInformieren
  /-- Erfassen und melden: unverzüglich, spätestens binnen 15 Tagen. -/
  | meldenBinnenFuenfzehnTagen
  /-- Wie `meldenBinnenFuenfzehnTagen`, und den Zulassungs- oder Registrierungsinhaber über die Meldung informieren (Parallelimport, apothekeneigene oder traditionelle pflanzliche). -/
  | meldenUndInhaberInformieren
  /-- Keine Pflicht nach diesen Absätzen (Abs 2 bis 6 nennen die Person nicht). -/
  | offen
  deriving DecidableEq, Repr

/-- § 75q Abs 2, 3, 5 und 6: `bekanntImInland`: Der Mangel ist im Inland aufgetreten; `beruflichErfahren`: bei Gesundheitsberufen auf Grund der Tätigkeit.
    * @key p75q/abs2
    * @key p75q/abs3/satz1
    * @key p75q/abs5
    * @key p75q/abs6/satz1
    * @key p75q/abs6/satz2 -/
def mangelpflicht (wer : Informierter) (bekanntImInland beruflichErfahren : Bool) : Mangelpflicht :=
  if !bekanntImInland then .offen
  else match wer with
    | .gesundheitsberuf => if beruflichErfahren then .unverzueglichInformieren else .offen
    | .zulassungsinhaber | .registrierungsinhaber => .meldenBinnenFuenfzehnTagen
    | .parallelimporteur => .meldenUndInhaberInformieren
    | .andere => .offen

/-- War die Meldung rechtzeitig? `bekannt`: Tag des Bekanntwerdens; `unmittelbareGefahr`: unmittelbare Gefährdung von Leben oder ernstliche und erhebliche Gesundheitsgefährdung (Abs 4). Sicher
    rechtzeitig ist nur der Tag des Bekanntwerdens, später ist es `offen` (unverzüglich ist eine Wertung), nach 15 Tagen verspätet.
    * @key p75q/abs4 -/
def meldungRechtzeitig (bekannt am : Datum) (unmittelbareGefahr : Bool) : Wertung :=
  if Datum.lt am bekannt then .offen
  else if unmittelbareGefahr then (if am = bekannt then .ja else if Datum.lt (Datum.ofTag (bekannt.toTag + 15)) am then .nein else .offen)
  else if am = bekannt then .ja
  else if rechtzeitigAvgOderArt5 (Datum.ofTag (bekannt.toTag + 15)) am = .nein then .nein else .offen

/-- § 75q Abs 3 Satz 2: Muss der Originalwortlaut noch aufbewahrt werden (fünf Jahre)?
    * @key p75q/abs3/satz2 -/
def aufbewahrungLaeuft (mitteilung heute : Datum) : Bool := !Datum.lt ⟨mitteilung.jahr + 5, mitteilung.monat, mitteilung.tag⟩ heute

/-- Warnungen der Behörde. -/
inductive Warnung where
  | keine
  /-- Schnellwarnmeldung an EWR-Staaten und Lieferkette. -/
  | schnellwarnung
  /-- Zusätzlich Information der Öffentlichkeit binnen 24 Stunden. -/
  | schnellwarnungUndOeffentlichkeit
  /-- Nur die Information der Öffentlichkeit binnen 24 Stunden (Satz 2 setzt keine erhebliche Gefahr für die öffentliche Gesundheit voraus). -/
  | nurOeffentlichkeit
  deriving DecidableEq, Repr

/-- § 75q Abs 7: `erheblicheGefahrOeffentlicheGesundheit`; `beiPatienten`: vermutlich schon bei Patienten; `unmittelbareGefahr`.
    * @key p75q/abs7/satz1
    * @key p75q/abs7/satz2 -/
def behoerdeWarnt (erheblicheGefahrOeffentlicheGesundheit beiPatienten unmittelbareGefahr : Bool) : Warnung :=
  if beiPatienten && unmittelbareGefahr then (if erheblicheGefahrOeffentlicheGesundheit then .schnellwarnungUndOeffentlichkeit else .nurOeffentlichkeit)
  else if erheblicheGefahrOeffentlicheGesundheit then .schnellwarnung else .keine

/-- § 75q Abs 8: Gelten die Abs 2 bis 4, 6 und 7 auch für gefälschte Arzneimittel? Ja, sinngemäß; Abs 1 und 5 nicht.
    * @key p75q/abs8 -/
def faelschungSinngemaess : Nat → Bool
  | 2 | 3 | 4 | 6 | 7 => true
  | _ => false

/-- Hämovigilanz: Wer meldet. -/
inductive Haemoperson where
  /-- Betrieb, der Blut für Transfusionen verarbeitet, lagert oder verteilt. -/
  | blutbetrieb
  /-- Leitung eines Blutdepots oder ärztliche Leitung der Krankenanstalt ohne Depot. -/
  | depotOderAerztlicheLeitung
  /-- Niedergelassene Ärzte und Gruppenpraxen. -/
  | niedergelassenerArzt
  | andere
  deriving DecidableEq, Repr

/-- § 75n Abs 1 und 3: Muss die Person unverzüglich melden? Betriebe ernste Zwischenfälle bei Verarbeitung, Lagerung, Verteilung; Depot- und ärztliche Leitungen und niedergelassene Ärzte Zwischenfälle bei
    Lagerung oder Verteilung und ernste unerwünschte Reaktionen bei oder nach der Transfusion.
    * @key p75n/abs1
    * @key p75n/abs3 -/
def haemovigilanzMeldung (wer : Haemoperson) (zwischenfallVerarbeitungLagerungVerteilung reaktionNachTransfusion : Bool) : Wertung :=
  match wer with
  | .blutbetrieb => if zwischenfallVerarbeitungLagerungVerteilung then .ja else .offen
  | .depotOderAerztlicheLeitung | .niedergelassenerArzt => if zwischenfallVerarbeitungLagerungVerteilung || reaktionNachTransfusion then .ja else .offen
  | .andere => .offen

/-- § 75n Abs 2: Muss der Blutbetrieb ein Rückrufverfahren haben?
    * @key p75n/abs2 -/
def rueckrufverfahrenGenuegt (wirksam nachpruefbar : Bool) : Bool := wirksam && nachpruefbar

/-- § 75o: Gilt die Ausnahme für schwere Zwischenfälle, die nach dem Gewebesicherheitsgesetz zu melden sind? Welche Meldepflichten gemeint sind, ist offen (Spannung).
    * @key p75o/t1 -/
def ausnahmeGewebe (nachGewebesicherheitsgesetzZuMelden : Bool) : Wertung := if nachGewebesicherheitsgesetzZuMelden then .offen else .nein

/-- Ein Mangel ist nur mit Gefährdung ein Qualitätsmangel; Patienten haben nach §§ 75q keine Meldepflicht. -/
theorem amg_qualitaetsmangel_begriff :
    qualitaetsmangel true false .ja = .ja ∧ qualitaetsmangel false true .ja = .ja ∧ qualitaetsmangel true true .nein = .nein ∧ qualitaetsmangel false false .ja = .nein ∧
    qualitaetsmangel true false .offen = .offen ∧ mangelpflicht .gesundheitsberuf true true = .unverzueglichInformieren ∧ mangelpflicht .gesundheitsberuf true false = .offen ∧
    mangelpflicht .zulassungsinhaber true false = .meldenBinnenFuenfzehnTagen ∧ mangelpflicht .registrierungsinhaber true false = .meldenBinnenFuenfzehnTagen ∧
    mangelpflicht .parallelimporteur true false = .meldenUndInhaberInformieren ∧ mangelpflicht .andere true true = .offen ∧ mangelpflicht .zulassungsinhaber false true = .offen ∧
    faelschungSinngemaess 2 = true ∧ faelschungSinngemaess 3 = true ∧ faelschungSinngemaess 4 = true ∧ faelschungSinngemaess 6 = true ∧ faelschungSinngemaess 7 = true ∧
    faelschungSinngemaess 1 = false ∧ faelschungSinngemaess 5 = false ∧ faelschungSinngemaess 8 = false := by
  decide

/-- Fristen bei Qualitätsmängeln: unverzüglich, spätestens 15 Tage; Aufbewahrung fünf Jahre. -/
theorem amg_qualitaetsmangel_fristen :
    meldungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ false = .ja ∧ meldungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 16⟩ false = .offen ∧
    meldungRechtzeitig ⟨2027, 3, 6⟩ ⟨2027, 3, 22⟩ false = .offen ∧ meldungRechtzeitig ⟨2027, 3, 6⟩ ⟨2027, 3, 22⟩ true = .nein ∧ meldungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 17⟩ false = .nein ∧
    meldungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 2, 28⟩ false = .offen ∧ meldungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ true = .ja ∧
    meldungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 2⟩ true = .offen ∧ meldungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 16⟩ true = .offen ∧
    meldungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 17⟩ true = .nein ∧ aufbewahrungLaeuft ⟨2027, 3, 1⟩ ⟨2032, 2, 28⟩ = true ∧ aufbewahrungLaeuft ⟨2027, 3, 1⟩ ⟨2032, 3, 1⟩ = true ∧
    aufbewahrungLaeuft ⟨2027, 3, 1⟩ ⟨2032, 3, 2⟩ = false := by
  decide +kernel

/-- Die Behörde warnt die Öffentlichkeit nur bei vermutlich betroffenen Patienten und unmittelbarer Gefahr. -/
theorem amg_warnung_und_haemovigilanz :
    behoerdeWarnt false false false = .keine ∧ behoerdeWarnt true false false = .schnellwarnung ∧ behoerdeWarnt true true false = .schnellwarnung ∧
    behoerdeWarnt true true true = .schnellwarnungUndOeffentlichkeit ∧ behoerdeWarnt false true true = .nurOeffentlichkeit ∧ behoerdeWarnt false true false = .keine ∧ behoerdeWarnt false false true = .keine ∧
    haemovigilanzMeldung .blutbetrieb true false = .ja ∧ haemovigilanzMeldung .blutbetrieb false true = .offen ∧ haemovigilanzMeldung .niedergelassenerArzt false true = .ja ∧
    haemovigilanzMeldung .depotOderAerztlicheLeitung true false = .ja ∧ haemovigilanzMeldung .niedergelassenerArzt false false = .offen ∧
    haemovigilanzMeldung .andere true true = .offen ∧ rueckrufverfahrenGenuegt true true = true ∧ rueckrufverfahrenGenuegt false true = false ∧
    rueckrufverfahrenGenuegt true false = false ∧ ausnahmeGewebe true = .offen ∧ ausnahmeGewebe false = .nein := by
  decide

end AustrianLawLean.AMG.Qualitaetsmaengel

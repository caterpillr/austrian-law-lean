import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Vorarlberg KBBG §§ 6, 24, 25 und 29 Abs 1: Versorgungsauftrag der Gemeinde, Aufnahme, Sprachprüfung und Anmeldefrist

Keine Rechtsauskunft. Siehe README.

Wortlaut aus dem RIS (Gesetzesnummer 20001711), CC BY 4.0, Fassung vom 26. Dezember 2026. § 6 Dokumentnummer LVB40043646
(bis 6. September 2023: LVB40043009), § 24 LVB40043026, § 25 LVB40043027, § 29 LVB40043648, § 47 LVB40043049.

§ 6 Abs 3: „Die Gemeinde hat sicherzustellen, dass für jedes Kind, das am 31. August vor Beginn des Betreuungsjahres das dritte
Lebensjahr vollendet hat und noch nicht die Schule besucht, innerhalb des folgenden Rahmens ein geeigneter Betreuungsplatz in
Kinderbildungs- und -betreuungseinrichtungen oder bei Tageseltern zur Verfügung steht (Versorgungsauftrag):“

§ 6 Abs 3 lit a: „Der Versorgungsauftrag gilt für Kinder, die in der betreffenden Gemeinde den Hauptwohnsitz haben.“

§ 6 Abs 3 lit b: „Der Betreuungsplatz muss bedarfsgerecht an Werktagen, ausgenommen an Samstagen, innerhalb einer Rahmenzeit
zwischen 7.30 Uhr und 17.30 Uhr zur Verfügung stehen; dies gilt nicht für höchstens 20 Tage während der vom Rechtsträger
festgelegten Ferien.“

§ 6 Abs 4 Satz 1: „Der Versorgungsauftrag nach Abs. 3 gilt ab dem Betreuungsjahr 2024/2025 auch für Kinder, die bereits die
Schule besuchen bis zur vierten Schulstufe, soweit sie keine Möglichkeit zum Besuch einer ganztägigen Schulform haben;
abweichend von Abs. 3 lit. b muss der Betreuungsplatz innerhalb einer Rahmenzeit zwischen 8.00 Uhr und 16.00 Uhr zur Verfügung
stehen.“ Satz 2: „Dies gilt nicht während der Hauptferien und der schulfreien Tage nach den schulrechtlichen Vorschriften.“

§ 6 Abs 5 erster Teil: „Weiters gilt der Versorgungsauftrag nach Abs. 3 ab dem Betreuungsjahr 2025/2026 auch für Kinder, die am
Stichtag nach Abs. 3 das zweite Lebensjahr vollendet haben; abweichend von Abs. 3 lit. b muss der Betreuungsplatz innerhalb der
Rahmenzeit im Ausmaß von zumindest fünf Stunden zur Verfügung stehen“.

§ 6 Abs 5 zweiter Teil: „können Betreuungsplätze aus personellen Gründen und trotz der Regelung des § 17 ausnahmsweise nicht
bedarfsgerecht zur Verfügung gestellt werden, sind zuerst jene Kinder aufzunehmen, deren Erziehungsberechtigte berufstätig
sind.“

§ 24 Abs 3: „Eine Kinderbildungs- und -betreuungseinrichtung, deren Rechtsträger eine Gemeinde ist, muss ein angemeldetes Kind
aufnehmen, soweit dies zur Erfüllung des Versorgungsauftrages nach § 6 Abs. 3 bis 5 erforderlich ist. Ein Rechtsanspruch ist
daraus nicht abzuleiten.“

§ 25 Abs 1: „Nach Ablauf der von der Gemeinde festgelegten Anmeldefrist (§ 29 Abs. 1 dritter Satz) hat die Gemeinde die
Erziehungsberechtigten jener Kinder, die in der Gemeinde den Hauptwohnsitz haben und a) am 31. August vor Beginn des
Betreuungsjahres (§ 22 Abs. 1) ihr viertes Lebensjahr vollendet haben, b) nach Vollendung ihres sechsten Lebensjahres
schulpflichtig werden und c) nicht bereits zum Besuch einer Kindergartengruppe angemeldet sind (§ 24 Abs. 2), schriftlich
aufzufordern, einen allfälligen Sprachförderbedarf ihrer Kinder feststellen zu lassen, es sei denn, der Sprachförderbedarf wurde
bereits im Zuge des Besuches einer Kleinkindgruppe geprüft.“

§ 29 Abs 1 Satz 3: „Die Anmeldefrist ist von der Gebietskörperschaft festzulegen und spätestens eine Woche vor ihrem Beginn bis
zu ihrem Ablauf auf dem Veröffentlichungsportal im Internet zu veröffentlichen (§ 4 ALReg-G bzw. § 32e des Gemeindegesetzes);
die Anmeldefrist hat in der Zeit zwischen Anfang März und Ende Juni zu liegen.“

## Geltungsbeginn

§ 6 Abs 3 gilt erstmals für das Betreuungsjahr 2023/24 (§ 47 Abs 3), Abs 4 ab 2024/25 und Abs 5 ab 2025/26. Die Fassung bis
6. September 2023 (Ferienausnahme „höchstens vier Wochen“ statt 20 Tage) hat daher keinen Anwendungsfall: Das Betreuungsjahr
2023/24 beginnt erst am 11. September 2023. Die Funktionen mit `jahr` rechnen mit dem Jahr, in dem das Betreuungsjahr beginnt.

## Lesarten

* **Am 31. August vollendet:** Ein Kind, dessen Geburtstag der 31. August oder früher liegt, hat das Lebensjahr vollendet. Am
  1. September Geborene vollenden es mit Ablauf des 31. August; ob das „am 31. August“ genügt, ist `offen`.
* **„Noch nicht die Schule besucht“** und Schulstufe sind Eingaben.
* **Abs 4 neben Abs 3:** Für Schulkinder gelten Rahmenzeit 8 bis 16 Uhr und die Ferienausnahme des Satzes 2; lit a
  (Hauptwohnsitz) wirkt auch hier.
* **Vorrang** (Abs 5): für andere als die Kinder des Abs 5 offen.
* **Fünf Stunden** (Abs 5) sind Mindestdauer innerhalb der Rahmenzeit 7.30 bis 17.30 Uhr.
* **Eine Woche vor Beginn** (§ 29 Abs 1): Ob sich der zurückgerechnete Tag an einem freien Tag auf den Werktag davor
  verschiebt, ist offen.
* **Sprachprüfung:** `wirdRegulaerSchulpflichtig` ist die Voraussetzung lit b.

## Rechtsprechung

Abgefragt am 26.12.2026: Norm ‚Kinderbildungs- und -betreuungsgesetz‘ (LVwG: zwei Treffer, beide zu Oberösterreich), Norm
‚Vbg KBBG‘ und Suchworte ‚Kinderbetreuungsgesetz UND Vorarlberg‘ (LVwG, VwGH, Justiz) sowie ‚Kinderbildungs- UND Vorarlberg‘:
keine Entscheidung zu diesem Gesetz.

## Nicht modelliert

* § 25 Abs 2 und 3 (Elterngespräch, Mitteilung des Ergebnisses); Abs 4 nur in der Eingabe `besuchGesichert`.
* § 30 (Modellversuche: bewilligt dürfen sie von den 2. bis 4. Abschnitten abweichen; die Module rechnen ohne
  Modellversuch) und § 48 Abs 2 (ab 2027: Bescheide für Tageseltern).
* § 6 Abs 1 und 2 (Bedarfserhebung bis Ende April, Maßnahmenplan): Pflichten der Gemeinde ohne Rechtsfolge für den Platz.
* § 6 Abs 3 lit c (zumutbarer Weg) und „bedarfsgerecht“, „geeignet“: Wertungen.
* § 24 Abs 4 bis 6 (Ablehnung bei erhöhtem Förderbedarf, Mediation) und § 29 Abs 2 bis 7 (in `VbgKBBG.Strafen` die
  strafbaren Pflichten).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 6 Abs 3 bis 5, 24 Abs 3, 25 Abs 1, 29 Abs 1 Vbg KBBG: Versorgungsauftrag ab zwei, drei und bis zur vierten Schulstufe, Rahmenzeit, kein Rechtsanspruch, Aufforderung zur Sprachprüfung, Anmeldefrist zwischen März und Juni | `versorgung`, `sprachpruefungAuffordern`, `anmeldefristVorgabenErfuellt`

namespace AustrianLawLean.VbgKBBG.Versorgung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende

/-- Erstes Betreuungsjahr, für das § 6 Abs 3, § 24 und § 25 gerechnet werden (§ 47 Abs 1 und 3). -/
def inkraftJahr : Nat := 2023

/-! ## Alter am 31. August -/

/-- § 6 Abs 3 und 5, § 25 Abs 1 lit a: Hat das Kind am 31. August `jahr` das `n`-te Lebensjahr vollendet? Am 1. September
Geborene: `offen`. -/
def vollendetAm31August (jahr n : Nat) (geburt : Datum) : Wertung :=
  if Datum.le (geburt.plusJahre n) ⟨jahr, 8, 31⟩ then .ja
  else if geburt.plusJahre n = ⟨jahr, 9, 1⟩ then .offen
  else .nein

/-! ## § 6 Abs 3 bis 5: Versorgungsauftrag -/

/-- Tatsachen zum Kind. -/
structure Kind where
  geburt : Datum
  /-- Hauptwohnsitz in der Gemeinde. -/
  hauptwohnsitz : Bool
  /-- Besucht schon die Schule. -/
  schule : Bool
  /-- Schulstufe, wenn es die Schule besucht. -/
  schulstufe : Nat
  /-- Keine Möglichkeit zum Besuch einer ganztägigen Schulform. -/
  keineGanztagsschule : Bool

/-- Der Rahmen, in dem ein Platz bereitstehen muss (Zeiten in Minuten ab Mitternacht). -/
structure Rahmen where
  von_ : Nat
  bis : Nat
  /-- Mindestumfang in Stunden, wenn weniger als der ganze Rahmen verlangt ist. -/
  mindestStunden : Option Nat
  /-- Höchstzahl der Ferientage ohne Versorgung (nur Vorschulalter). -/
  ferienTage : Option Nat
  /-- Keine Versorgung in Hauptferien und an schulfreien Tagen (Schulkinder). -/
  nurSchulzeit : Bool
  deriving DecidableEq, Repr

/-- Ergebnis des Versorgungsauftrags. -/
inductive Ergebnis where
  | keiner
  /-- Hängt an der Altersfrage zum 1. September. -/
  | offen
  /-- Sicher mindestens dieser Rahmen; ob der weitere gilt, hängt an der Altersfrage zum 1. September. -/
  | mindestens (r : Rahmen)
  | gilt (r : Rahmen)
  deriving DecidableEq, Repr

/-- § 6 Abs 3: Rahmen für Kinder ab drei. -/
def rahmenDrei : Rahmen := ⟨450, 1050, none, some 20, false⟩
/-- § 6 Abs 4: Rahmen für Schulkinder bis zur vierten Schulstufe. -/
def rahmenSchule : Rahmen := ⟨480, 960, none, none, true⟩
/-- § 6 Abs 5: Rahmen für Kinder ab zwei. -/
def rahmenZwei : Rahmen := ⟨450, 1050, some 5, some 20, false⟩

private def nachAlter (w : Wertung) (r : Rahmen) : Ergebnis :=
  match w with
  | .ja => .gilt r
  | .offen => .offen
  | .nein => .keiner

/-- § 6 Abs 3 bis 5: Welcher Versorgungsauftrag besteht für das Kind im Betreuungsjahr, das im September `jahr` beginnt?
Vor 2023/24 `none`. -/
def versorgung (jahr : Nat) (k : Kind) : Option Ergebnis :=
  if jahr < inkraftJahr then none else
  if !k.hauptwohnsitz then some .keiner else
  if k.schule then
    some (if 2024 ≤ jahr ∧ k.schulstufe ≤ 4 ∧ k.keineGanztagsschule then .gilt rahmenSchule else .keiner)
  else
    some (match vollendetAm31August jahr 3 k.geburt with
      | .ja => .gilt rahmenDrei
      | w3 =>
        if 2025 ≤ jahr then
          match w3, vollendetAm31August jahr 2 k.geburt with
          | .nein, w2 => nachAlter w2 rahmenZwei
          | _, .ja => .mindestens rahmenZwei
          | _, _ => .offen
        else nachAlter w3 rahmenDrei)

/-- § 6 Abs 5 zweiter Teil: Kommt Kind A vor Kind B, wenn Plätze aus personellen Gründen fehlen? Der Satz steht in Abs 5
(Kinder ab zwei); für Kinder außerhalb (`beideAbZwei = false`) ist offen, ob er gilt, ebenso vor dem Betreuungsjahr 2025/26. -/
def vorrang (jahr : Nat) (mangel aBerufstaetig bBerufstaetig beideAbZwei : Bool) : Wertung :=
  if jahr < 2025 then .offen else
  if !(mangel && aBerufstaetig && !bBerufstaetig) then .nein
  else if beideAbZwei then .ja else .offen

/-! ## § 24 Abs 3: Aufnahme in Gemeindeeinrichtungen -/

/-- § 24 Abs 3 Satz 1: Muss die Gemeindeeinrichtung das Kind aufnehmen? Nur wenn die Gemeinde Rechtsträger ist, das Kind
angemeldet ist und die Aufnahme zur Erfüllung des Versorgungsauftrags erforderlich ist (`jahr` ab 2023, § 47 Abs 3). Satz 2:
Ein Rechtsanspruch folgt daraus nicht; die Funktion sagt nur die Pflicht. `ausschlussbescheid`: Ein Bescheid nach § 24 Abs 4
Satz 2 sagt, dass keine Aufnahmepflicht besteht. -/
def aufnahmepflicht (jahr : Nat) (gemeindeTraeger angemeldet erforderlich ausschlussbescheid : Bool) : Option Bool :=
  if jahr < inkraftJahr then none else some (gemeindeTraeger && angemeldet && erforderlich && !ausschlussbescheid)

/-! ## § 25 Abs 1: Sprachprüfung nicht angemeldeter Kinder -/

/-- § 25 Abs 1: Hat die Gemeinde die Erziehungsberechtigten im Betreuungsjahr ab September `jahr` zur Feststellung des
Sprachförderbedarfs aufzufordern? `besuchGesichert`: zum Besuch einer Kindergartengruppe angemeldet und weder nachträglich
abgemeldet noch mit Besuch unter dem Pflichtumfang (Abs 4: sonst sinngemäß nach Abs 1 bis 3). Vor 2023 `none`. -/
def sprachpruefungAuffordern (jahr : Nat) (hauptwohnsitz wirdRegulaerSchulpflichtig besuchGesichert inKleinkindgruppeGeprueft : Bool)
    (geburt : Datum) : Option Wertung :=
  if jahr < inkraftJahr then none else
  some ((Wertung.ofBool (hauptwohnsitz && wirdRegulaerSchulpflichtig && !besuchGesichert && !inKleinkindgruppeGeprueft)).und
    (vollendetAm31August jahr 4 geburt))

/-! ## § 29 Abs 1: Anmeldefrist -/

/-- § 29 Abs 1 Satz 3: Liegt die festgelegte Frist zwischen Anfang März und Ende Juni desselben Jahres, wurde sie spätestens
eine Woche vor Beginn veröffentlicht und blieb sie bis zum Ablauf veröffentlicht? Die Woche wird zurückgerechnet (eine
Veröffentlichung, kein Anbringen an eine Behörde): Fällt der Tag eine Woche vor Beginn auf einen Sonntag oder Feiertag, ist
für eine Veröffentlichung nach dem Werktag davor `offen`. `ja` heißt nur, dass diese Vorgaben erfüllt sind. Vor 2023 `none`. -/
def anmeldefristVorgabenErfuellt (beginn ende veroeffentlicht veroeffentlichtBis : Datum) : Option Wertung :=
  if Datum.lt beginn ⟨inkraftJahr, 1, 1⟩ || veroeffentlicht.jahr < 2000 || beginn.jahr < 2000 then none else
  let lage := Datum.le ⟨beginn.jahr, 3, 1⟩ beginn && Datum.le ende ⟨beginn.jahr, 6, 30⟩ && Datum.le beginn ende &&
    Datum.le ende veroeffentlichtBis
  let spaetestens := Fristfunktion.rueckwaerts.ende (argKalender .offen) (beginn.toTag - 7)
  some ((Wertung.ofBool lage).und (spaetestens.rechtzeitig veroeffentlicht.toTag))

/-! ## Beispiele und Sätze -/

/-- Muster: Kind mit Hauptwohnsitz, noch nicht in der Schule. -/
def musterKind (geburt : Datum) : Kind :=
  { geburt := geburt, hauptwohnsitz := true, schule := false, schulstufe := 0, keineGanztagsschule := false }

/-- § 6 Abs 3 und 5: Kinder an den Altersgrenzen im Betreuungsjahr 2026/27. -/
theorem versorgung_alter :
    versorgung 2026 (musterKind ⟨2023, 8, 31⟩) = some (.gilt rahmenDrei) ∧
    versorgung 2026 (musterKind ⟨2023, 9, 1⟩) = some (.mindestens rahmenZwei) ∧
    versorgung 2026 (musterKind ⟨2023, 9, 2⟩) = some (.gilt rahmenZwei) ∧
    versorgung 2026 (musterKind ⟨2024, 8, 31⟩) = some (.gilt rahmenZwei) ∧
    versorgung 2026 (musterKind ⟨2024, 9, 1⟩) = some .offen ∧
    versorgung 2026 (musterKind ⟨2024, 9, 2⟩) = some .keiner ∧
    versorgung 2024 (musterKind ⟨2022, 9, 1⟩) = some .keiner ∧
    versorgung 2024 (musterKind ⟨2021, 9, 1⟩) = some .offen := by decide

/-- § 6 Abs 4 und Abs 3 lit a: Schulkinder ab 2024/25 bis zur vierten Schulstufe ohne Ganztagsschule; ohne Hauptwohnsitz
nie. -/
theorem versorgung_schule :
    let k : Kind := { geburt := ⟨2017, 1, 1⟩, hauptwohnsitz := true, schule := true, schulstufe := 4,
                      keineGanztagsschule := true }
    versorgung 2024 k = some (.gilt rahmenSchule) ∧ versorgung 2023 k = some .keiner ∧
    versorgung 2026 { k with schulstufe := 5 } = some .keiner ∧
    versorgung 2026 { k with keineGanztagsschule := false } = some .keiner ∧
    versorgung 2026 { k with hauptwohnsitz := false } = some .keiner ∧ versorgung 2022 k = none := by decide

/-- § 6 Abs 3 lit a: Ohne Hauptwohnsitz in der Gemeinde besteht für kein Kind ein Versorgungsauftrag. -/
theorem ohne_hauptwohnsitz_keiner (jahr : Nat) (hj : 2023 ≤ jahr) (k : Kind) (h : k.hauptwohnsitz = false) :
    versorgung jahr k = some .keiner := by
  unfold versorgung
  have : ¬ jahr < inkraftJahr := by unfold inkraftJahr; omega
  simp [this, h]

example : versorgung 2030 { musterKind ⟨2027, 1, 1⟩ with hauptwohnsitz := false } = some .keiner :=
  ohne_hauptwohnsitz_keiner 2030 (by decide) _ rfl

/-- § 6 Abs 5 zweiter Teil. -/
theorem vbg_kbbg_vorrang_beispiele :
    vorrang 2026 true true false true = .ja ∧ vorrang 2026 false true false true = .nein ∧ vorrang 2026 true true true true = .nein ∧
    vorrang 2026 true false true true = .nein ∧ vorrang 2026 true true false false = .offen ∧
    vorrang 2024 true true false true = .offen := by decide

/-- § 24 Abs 3 Satz 1. -/
theorem vbg_kbbg_versorgung_aufnahme_beispiele :
    aufnahmepflicht 2026 true true true false = some true ∧ aufnahmepflicht 2026 false true true false = some false ∧
    aufnahmepflicht 2026 true false true false = some false ∧ aufnahmepflicht 2026 true true false false = some false ∧
    aufnahmepflicht 2026 true true true true = some false ∧
    aufnahmepflicht 2022 true true true false = none := by decide

/-- § 25 Abs 1: vier Jahre am 31. August 2027, Besuch nicht gesichert. -/
theorem sprachpruefung_beispiele :
    sprachpruefungAuffordern 2027 true true false false ⟨2023, 8, 31⟩ = some .ja ∧
    sprachpruefungAuffordern 2027 true true false false ⟨2023, 9, 1⟩ = some .offen ∧
    sprachpruefungAuffordern 2027 true true false false ⟨2023, 9, 2⟩ = some .nein ∧
    sprachpruefungAuffordern 2027 true true true false ⟨2023, 1, 1⟩ = some .nein ∧
    sprachpruefungAuffordern 2027 true true false true ⟨2023, 1, 1⟩ = some .nein ∧
    sprachpruefungAuffordern 2027 false true false false ⟨2023, 1, 1⟩ = some .nein ∧
    sprachpruefungAuffordern 2027 true false false false ⟨2023, 1, 1⟩ = some .nein ∧
    sprachpruefungAuffordern 2022 true true false false ⟨2018, 1, 1⟩ = none := by decide

/-- § 29 Abs 1: März bis Juni, eine Woche Vorlauf, veröffentlicht bis zum Ablauf. Eine Woche vor Montag, 8. März 2027, ist
der 1. März (Werktag); eine Woche vor Samstag, 13. März, der Samstag 6. März (bleibt); eine Woche vor Sonntag, 14. März, ein
Sonntag, dort ist der 7. März `offen` und der 6. März rechtzeitig. -/
theorem anmeldefrist_beispiele :
    anmeldefristVorgabenErfuellt ⟨2027, 3, 8⟩ ⟨2027, 6, 30⟩ ⟨2027, 3, 1⟩ ⟨2027, 6, 30⟩ = some .ja ∧
    anmeldefristVorgabenErfuellt ⟨2027, 3, 8⟩ ⟨2027, 6, 30⟩ ⟨2027, 3, 2⟩ ⟨2027, 6, 30⟩ = some .nein ∧
    anmeldefristVorgabenErfuellt ⟨2027, 3, 13⟩ ⟨2027, 6, 30⟩ ⟨2027, 3, 6⟩ ⟨2027, 6, 30⟩ = some .ja ∧
    anmeldefristVorgabenErfuellt ⟨2027, 3, 14⟩ ⟨2027, 6, 30⟩ ⟨2027, 3, 7⟩ ⟨2027, 6, 30⟩ = some .offen ∧
    anmeldefristVorgabenErfuellt ⟨2027, 3, 14⟩ ⟨2027, 6, 30⟩ ⟨2027, 3, 6⟩ ⟨2027, 6, 30⟩ = some .ja ∧
    anmeldefristVorgabenErfuellt ⟨2027, 2, 28⟩ ⟨2027, 6, 30⟩ ⟨2027, 2, 1⟩ ⟨2027, 6, 30⟩ = some .nein ∧
    anmeldefristVorgabenErfuellt ⟨2027, 3, 8⟩ ⟨2027, 7, 1⟩ ⟨2027, 2, 1⟩ ⟨2027, 7, 1⟩ = some .nein ∧
    anmeldefristVorgabenErfuellt ⟨2027, 3, 8⟩ ⟨2027, 6, 30⟩ ⟨2027, 2, 1⟩ ⟨2027, 6, 29⟩ = some .nein ∧
    anmeldefristVorgabenErfuellt ⟨2022, 3, 8⟩ ⟨2022, 6, 30⟩ ⟨2022, 2, 1⟩ ⟨2022, 6, 30⟩ = none := by decide +kernel

end AustrianLawLean.VbgKBBG.Versorgung

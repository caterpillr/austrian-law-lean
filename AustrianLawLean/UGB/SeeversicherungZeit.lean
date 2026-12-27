import AustrianLawLean.UGB.SeeversicherungDauer
import AustrianLawLean.Grundlagen.Datum

/-!
# Seeversicherung: Versicherung auf Zeit, Verlängerung und Häfen (§§ 830 bis 833 UGB)

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 830 (`NOR12022367`), § 831 (`NOR12022368`), § 832 (`NOR12022369`), § 833 (`NOR12022370`).

Zum Vergleich zitiert (geltende Fassung vom 24. Dezember 2026), ABGB (Gesetzesnummer `10001622`): § 902 (`NOR12018626`). Weiter zitiert: § 823 (`NOR12022360`).

Fünftes Buch ‚Seehandel‘, Zehnter Abschnitt. Laut RIS in Kraft seit 1. März 1939 (je eine Fassung). **Geltung:** formell geltendes Recht, selten angewendet, so in OGH 7Ob116/17k, 7Ob212/10t und 6Ob295/98w (§§ 474 bis 480; nach der RIS-Anmerkung zu § 662 gibt es keine österreichischen Häfen).

**Berechnung der Frist.** Nach § 902 ABGB zählt der Tag des Vertragsabschlusses nicht mit: nach Tagen, Wochen oder Monaten fällt das Ende auf den entsprechenden späteren Tag. Die Versicherung läuft bloß durch Zeitablauf ab; das Ende rückt auf keinen Werktag (anders als eine Frist, in der etwas zu tun ist, Art 5 EuFrÜb). Berechnet wird ab dem 1. Jänner 1600 (Zählbeginn von Grundlagen.Datum); davor keine Antwort.

**Lesarten.**
* § 830 Abs 1: ‚ein mehrere Monate umfassender Zeitraum‘ (etwa ein halbes Jahr oder ein Jahr) wird als Zahl von Monaten gerechnet.
* Der Augenblick des Mittags am Endtag ist offen (‚endigt am Mittage‘).
* § 833 Abs 2: Eine abweichende Ergebung (‚soweit nicht ein anderes sich ergibt‘) ist eine Eingabe.

Zitate:
* **§ 830 UGB:**
  * § 830 Abs 1 Satz 1: „Ist die Dauer der Versicherung nach Tagen, Wochen, Monaten oder nach einem mehrere Monate umfassenden Zeitraum bestimmt, so beginnt die Versicherung am Mittage des Tages, an welchem der Vertrag geschlossen wird.“
  * § 830 Abs 1 Satz 2: „Sie endigt am Mittage des letzten Tages der Frist.“
  * § 830 Abs 2: „Bei der Berechnung der Zeit ist der Ort, wo sich das Schiff befindet, maßgebend.“
* **§ 831 UGB:**
  * § 831 Abs 1 Satz 1: „Ist im Falle der Versicherung des Schiffes auf Zeit das Schiff bei dem Ablaufe der im Vertrage festgesetzten Versicherungszeit unterwegs, so gilt die Versicherung in Ermangelung einer entgegenstehenden Vereinbarung als verlängert bis zur Ankunft des Schiffes im nächsten Bestimmungshafen und, falls in diesem gelöscht wird, bis zur Beendigung der Löschung (§ 823).“
  * § 831 Abs 1 Satz 2: „Der Versicherte ist jedoch befugt, die Verlängerung durch eine dem Versicherer, solange das Schiff noch nicht unterwegs ist, kundzugebende Erklärung auszuschließen.“
  * § 831 Abs 2: „Im Falle der Verlängerung hat der Versicherte für deren Dauer und, wenn die Verschollenheit des Schiffes eintritt, bis zum Ablaufe der Verschollenheitsfrist die vereinbarte Zeitprämie fortzuentrichten.“
  * § 831 Abs 3: „Ist die Verlängerung ausgeschlossen, so kann der Versicherer, wenn die Verschollenheitsfrist über die Versicherungszeit hinausläuft, auf Grund der Verschollenheit nicht in Anspruch genommen werden.“
* **§ 832 UGB:**
  * § 832: „Bei einer Versicherung nach einem oder dem anderen unter mehreren Häfen ist dem Versicherten gestattet, einen dieser Häfen zu wählen; bei einer Versicherung nach einem und einem anderen oder nach einem und mehreren anderen Häfen ist der Versicherte zum Besuch eines jeden der bezeichneten Häfen befugt.“
* **§ 833 UGB:**
  * § 833 Abs 1: „Ist die Versicherung nach mehreren Häfen geschlossen oder dem Versicherten das Recht vorbehalten, mehrere Häfen anzulaufen, so ist dem Versicherten nur gestattet, die Häfen nach der vereinbarten oder in Ermangelung einer Vereinbarung nach der den Schiffahrtsverhältnissen entsprechenden Reihenfolge zu besuchen; er ist jedoch zum Besuch aller einzelnen Häfen nicht verpflichtet.“
  * § 833 Abs 2: „Die in der Police enthaltene Reihenfolge wird, soweit nicht ein anderes sich ergibt, als die vereinbarte angesehen.“
* **§ 902 ABGB:**
  * § 902 Abs 1: „Eine durch Vertrag oder Gesetz bestimmte Frist ist vorbehaltlich anderer Festsetzung so zu berechnen, daß bei einer nach Tagen bestimmten Frist der Tag nicht mitgezählt wird, in welchen das Ereignis fällt, von dem der Fristenlauf beginnt.“
  * § 902 Abs 2: „Das Ende einer nach Wochen, Monaten oder Jahren bestimmten Frist fällt auf denjenigen Tag der letzten Woche oder des letzten Monats, welcher nach seiner Benennung oder Zahl dem Tage des Ereignisses entspricht, mit dem der Lauf der Frist beginnt, wenn aber dieser Tag in dem letzten Monat fehlt, auf den letzten Tag dieses Monats.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026 (RIS-Judikatur): Justiz-Rechtssätze je ‚UGB §N‘ und ‚HGB §N‘ für die Paragraphen 815 bis 849; Treffer nur zu ‚HGB §821‘ (zwei Rechtssätze aus 7Ob16/91). Wortsuchen in Rechtssätzen und Entscheidungstexten von Justiz, VwGH und VfGH: ‚Seeversicherung‘ (Justiz 0 Rechtssätze, 2 Entscheidungstexte: 6Ob590/88 und 1Ob517/52), ‚Transportversicherung Seegefahr‘ (1 Entscheidungstext, 7Ob116/17k), ‚Dispache‘ (1 Entscheidungstext, 7Ob42/88), ‚Kriegsklausel‘ (3 Justiz-Rechtssätze, 2 Entscheidungstexte); ‚große Haverei‘, ‚besondere Haverei‘, ‚Haverei UND Versicherer‘, ‚Franchise UND Seeversicherung‘, ‚Abandon UND Versicherung‘, ‚Kriegsmolest‘, ‚frei von Kriegsmolest‘ und ‚nur für Seegefahr‘: keine Treffer. VwGH und VfGH zu keinem dieser Suchworte.

Zu den Paragraphen dieses Moduls ergab sich nichts Einschlägiges.

## Spannungen

Keine Spannung zwischen Wortlaut und Rechtsprechung belegt.

**Wortlautfragen ohne Rechtssatz** (nicht als Spannung geführt):
* § 830 Abs 1 lässt die Versicherung am Mittag des Vertragstags beginnen, auch wenn der Vertrag erst nachmittags geschlossen wird.
* § 832 räumt nur eine Wahl bzw. einen Besuch ein; was außerhalb gilt, steht dort nicht.

## Befunde

* **Befund:** Eine Versicherung auf Zeit beginnt am Mittag des Vertragstags und endet am Mittag des letzten Tags, auch an einem Sonntag; maßgebend ist die Uhrzeit am Ort des Schiffes (`beispiele_830`, `ort_830`).
* **Befund:** Ist das Schiff beim Ablauf unterwegs, verlängert sich die Versicherung bis zur Ankunft bzw. zum Ende der Löschung, außer etwas anderes ist vereinbart oder der Versicherte hat vor der Fahrt widersprochen; die Prämie läuft weiter (`verlaengerung_831`, `praemie_831`).
* **Befund:** Bei mehreren Häfen ist die vereinbarte Reihenfolge einzuhalten: Häfen auslassen ist erlaubt, die Reihenfolge umdrehen nicht, auch wenn daneben ein fremder Hafen angelaufen wird (`haefen_833`, `auslassen_833`).

## Nicht modelliert

* Welche Reihenfolge den Schifffahrtsverhältnissen entspricht (Eingabe); die Verschollenheit und ihre Frist (§§ 862 ff).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 830 bis 833 UGB (Seeversicherung: Versicherung auf Zeit, Verlängerung, mehrere Häfen) | `beispiele_830`, `ort_830`, `verlaengerung_831`, `praemie_831`, `haefen_833`

namespace AustrianLawLean.UGB.SeeversicherungZeit

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.UGB.SeeversicherungDauer (Zeit)

/-! ## Versicherung auf Zeit (§ 830) -/

/-- Wie die Dauer bestimmt ist. -/
inductive Dauer where
  | tage (n : Nat)
  | wochen (n : Nat)
  /-- Monate, auch ein mehrere Monate umfassender Zeitraum. -/
  | monate (n : Nat)
  /-- Anders (etwa nach Stunden oder Kalendertag): § 830 sagt nichts. -/
  | anders
  deriving DecidableEq, Repr

/-- Ergebnis der Fristberechnung. -/
inductive Frist where
  | letzterTag (d : Datum)
  /-- Die Dauer ist nicht nach Tagen, Wochen oder Monaten bestimmt: § 830 gilt nicht. -/
  | nichtAnwendbar
  /-- Vertragstag vor 1600: nicht gerechnet. -/
  | vorZaehlbeginn
  deriving DecidableEq, Repr

/-- § 830 Abs 1 Satz 2 mit § 902 ABGB: der letzte Tag der Frist. -/
def letzterTag (vertragstag : Datum) (d : Dauer) : Frist :=
  let ab1600 (l : Datum) : Frist := if decide (vertragstag.jahr < 1600) then .vorZaehlbeginn else .letzterTag l
  match d with
  | .tage n => ab1600 (vertragstag.plusTage n)
  | .wochen n => ab1600 (vertragstag.plusTage (7 * n))
  | .monate n => ab1600 (vertragstag.plusMonate n)
  | .anders => .nichtAnwendbar

/-- Mittag eines Tages in Minuten ab dem 1. Jänner 2000, 0 Uhr. -/
def mittagMinute (d : Datum) : Int := ((d.toTag : Int) - ((⟨2000, 1, 1⟩ : Datum).toTag : Int)) * 1440 + 720

/-- § 830 Abs 2: die Zeit am Ort des Schiffes. `versatzMinuten`: Ortszeit am Schiff minus Weltzeit.

@key 10001702/p830/abs2 -/
def ortszeit (weltzeitMinute versatzMinuten : Int) : Int := weltzeitMinute + versatzMinuten

/-- § 830 Abs 1: Besteht die Versicherung zur Ortszeit `t` (Minuten)? Vom Mittag des Vertragstags bis zum Mittag des letzten Tags; der Augenblick des Endes ist offen. ‚none‘: § 830 nicht anwendbar oder nicht gerechnet (`letzterTag`).

@key 10001702/p830/abs1/satz1
@key 10001702/p830/abs1/satz2 -/
def versichert830 (vertragstag : Datum) (d : Dauer) (t : Int) : Option Wertung :=
  match letzterTag vertragstag d with
  | .letzterTag l => some (
      if t < mittagMinute vertragstag then .nein
      else if t < mittagMinute l then .ja
      else if t = mittagMinute l then .offen
      else .nein)
  | .nichtAnwendbar | .vorZaehlbeginn => none

/-! ## Verlängerung (§ 831) -/

/-- Die Lage beim Ablauf. -/
inductive Verlaengerung where
  /-- § 831 gilt nicht (keine Zeitversicherung des Schiffes, oder das Schiff nicht unterwegs). -/
  | nichtBetroffen
  /-- Abweichende Vereinbarung: Satz 1 greift nicht, was gilt, sagt die Vereinbarung. -/
  | abweichendVereinbart
  /-- Die Erklärung des Versicherten hat die Verlängerung ausgeschlossen. -/
  | ausgeschlossen
  /-- Verlängert bis zu diesem Zeitpunkt (‚none‘: noch nicht eingetreten). -/
  | bis (t : Option Zeit)
  /-- Erklärung im Zeitpunkt der Abfahrt: ob noch ‚nicht unterwegs‘, ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- § 831 Abs 1: Verlängerung bis zur Ankunft im nächsten Bestimmungshafen und, wird dort gelöscht, bis zum Ende der Löschung (§ 823). Das Löschungsende `loeschungEnde` ist Eingabe und wird hier nicht berechnet; ein ungebührlicher Verzug (§ 823 Abs 2) ist darin schon zu berücksichtigen. Die Verlängerung tritt ein, sofern nicht anders vereinbart oder durch eine vor der Fahrt kundgegebene Erklärung des Versicherten ausgeschlossen.

@key 10001702/p831/abs1/satz1
@key 10001702/p831/abs1/satz2 -/
def verlaengerung831 (schiffAufZeit unterwegsBeiAblauf abweichendeVereinbarung : Bool) (erklaerungZugegangen : Option Zeit) (abfahrt : Zeit)
    (ankunft : Option Zeit) (geloeschtImHafen : Bool) (loeschungEnde : Option Zeit) : Verlaengerung :=
  if !(schiffAufZeit && unterwegsBeiAblauf) then .nichtBetroffen
  else if abweichendeVereinbarung then .abweichendVereinbart
  else
    let bis := Verlaengerung.bis (if geloeschtImHafen then loeschungEnde else ankunft)
    match erklaerungZugegangen with
    | none => bis
    | some z => if z < abfahrt then .ausgeschlossen else if z = abfahrt then .offen else bis

/-- Ergebnis des § 831 Abs 2. -/
inductive Praemie831 where
  /-- Keine Verlängerung (§ 831 greift nicht oder ist ausgeschlossen): der Absatz verlangt keine weitere Prämie. -/
  | keineVerlaengerung
  /-- Die Zeitprämie läuft bis zu diesem Zeitpunkt weiter (‚none‘: noch nicht eingetreten oder nicht bekannt). -/
  | bis (t : Option Zeit)
  /-- Ob und wie lange verlängert ist, steht nicht fest (Erklärung bei der Abfahrt, abweichende Vereinbarung). -/
  | offen
  deriving DecidableEq, Repr

/-- § 831 Abs 2: Bis wann die vereinbarte Zeitprämie weiter läuft; bei Verschollenheit bis zum Ablauf der Verschollenheitsfrist (Eingabe, §§ 862 ff).

@key 10001702/p831/abs2 -/
def praemieBis831 (v : Verlaengerung) (verschollen : Bool) (verschollenheitsfristEnde : Option Zeit) : Praemie831 :=
  match v with
  | .bis t => .bis (if verschollen then verschollenheitsfristEnde else t)
  | .nichtBetroffen | .ausgeschlossen => .keineVerlaengerung
  | .abweichendVereinbart | .offen => .offen

/-- § 831 Abs 3: Bei ausgeschlossener Verlängerung kann der Versicherer wegen der Verschollenheit nicht in Anspruch genommen werden, wenn deren Frist über die Versicherungszeit hinausläuft; sonst sagt der Absatz nichts.

@key 10001702/p831/abs3 -/
def verschollenheit831 (v : Verlaengerung) (fristEnde versicherungsEnde : Zeit) : Wertung :=
  if v = .ausgeschlossen ∧ versicherungsEnde < fristEnde then .nein else .offen

/-! ## Mehrere Häfen (§§ 832, 833) -/

/-- Die Formel der Versicherung nach mehreren Häfen. -/
inductive Klausel832 where
  /-- ‚nach einem oder dem anderen‘ -/
  | einemOderAnderen
  /-- ‚nach einem und einem anderen‘ oder ‚und mehreren anderen‘ -/
  | einemUndAnderen
  deriving DecidableEq, Repr

/-- § 832: Ist der Besuch dieser Häfen von der Klausel gedeckt? Bei ‚oder‘ die Wahl eines der genannten, bei ‚und‘ der Besuch jedes genannten. Darüber hinaus sagt der Paragraph nichts.

@key 10001702/p832/t1 -/
def besuchGedeckt832 (k : Klausel832) (genannte besuchte : List Nat) : Wertung :=
  if besuchte.all genannte.contains then
    match k with
    | .einemOderAnderen => if besuchte.eraseDups.length ≤ 1 then .ja else .offen
    | .einemUndAnderen => .ja
  else .offen

/-- § 833: Die maßgebende Reihenfolge: die vereinbarte; ohne ausdrückliche die der Police, soweit sich nichts anderes ergibt (Abs 2); ohne Vereinbarung die den Schifffahrtsverhältnissen entsprechende. ‚none‘: offen.

@key 10001702/p833/abs2 -/
def reihenfolge833 (vereinbart police schifffahrtsueblich : Option (List Nat)) (ausPoliceAndersErgibt : Wertung) : Option (List Nat) :=
  match vereinbart with
  | some v => some v
  | none =>
    match police with
    | none => schifffahrtsueblich
    | some p =>
      match ausPoliceAndersErgibt with
      | .nein => some p
      | .ja => schifffahrtsueblich
      | .offen => if schifffahrtsueblich = some p then some p else none

/-- Folgen die Besuche der Ordnung (Häfen auslassen erlaubt, Umkehren nicht)? -/
def folgt : List Nat → List Nat → Bool
  | [], _ => true
  | _ :: _, [] => false
  | v :: vs, o :: os => if v = o then folgt vs os else folgt (v :: vs) os

/-- § 833 Abs 1: Nur in der maßgebenden Reihenfolge. Sind die genannten Häfen schon in falscher Folge besucht, steht das fest (‚nein‘), auch wenn daneben fremde Häfen angelaufen wurden; sonst regelt der Absatz die Häfen außerhalb der Ordnung nicht (‚offen‘, dort § 813).

@key 10001702/p833/abs1 -/
def reihenfolgeEingehalten833 (ordnung besuche : List Nat) : Wertung :=
  if folgt (besuche.filter ordnung.contains) ordnung then (if besuche.all ordnung.contains then .ja else .offen)
  else .nein

/-! ## Sätze -/

/-- Muster: Vertrag am 31. Jänner 2026. -/
def musterTag : Datum := ⟨2026, 1, 31⟩

set_option maxRecDepth 100000 in
/-- **Befund (§ 830 Abs 1):** Tage, Wochen, Monate mit Klemmung; Mittag bis Mittag; kein Verschieben auf den Werktag (Sonntag 1. März 2026 bleibt). -/
theorem beispiele_830 :
    letzterTag musterTag (.monate 1) = .letzterTag ⟨2026, 2, 28⟩ ∧ letzterTag musterTag (.tage 29) = .letzterTag ⟨2026, 3, 1⟩ ∧
      letzterTag musterTag (.wochen 2) = .letzterTag ⟨2026, 2, 14⟩ ∧ letzterTag musterTag .anders = .nichtAnwendbar ∧
      letzterTag ⟨1599, 6, 1⟩ (.tage 1) = .vorZaehlbeginn ∧ letzterTag ⟨1999, 6, 1⟩ (.tage 1) = .letzterTag ⟨1999, 6, 2⟩ ∧ letzterTag ⟨2000, 6, 1⟩ (.tage 1) = .letzterTag ⟨2000, 6, 2⟩ ∧
      mittagMinute ⟨2000, 1, 2⟩ = 2160 ∧
      versichert830 musterTag (.tage 29) (mittagMinute musterTag - 1) = some .nein ∧
      versichert830 musterTag (.tage 29) (mittagMinute musterTag) = some .ja ∧
      versichert830 musterTag (.tage 29) (mittagMinute ⟨2026, 3, 1⟩ - 1) = some .ja ∧
      versichert830 musterTag (.tage 29) (mittagMinute ⟨2026, 3, 1⟩) = some .offen ∧
      versichert830 musterTag (.tage 29) (mittagMinute ⟨2026, 3, 1⟩ + 1) = some .nein := by decide

set_option maxRecDepth 100000 in
/-- **Befund (§ 830 Abs 2):** Dieselbe Weltzeit ist am Schiffsort vor oder nach dem Mittag. -/
theorem ort_830 :
    versichert830 musterTag (.tage 29) (ortszeit (mittagMinute musterTag - 60) 60) = some .ja ∧
      versichert830 musterTag (.tage 29) (ortszeit (mittagMinute musterTag - 60) (-60)) = some .nein := by decide

/-- **Befund (§ 831 Abs 1):** Unterwegs: bis Ankunft bzw. Löschung; Ausschluss nur vor der Fahrt. -/
theorem verlaengerung_831 :
    verlaengerung831 true true false none 10 (some 40) false (some 50) = .bis (some 40) ∧
      verlaengerung831 true true false none 10 (some 40) true (some 50) = .bis (some 50) ∧
      verlaengerung831 true true false none 10 none true none = .bis none ∧
      verlaengerung831 true true false (some 9) 10 (some 40) true (some 50) = .ausgeschlossen ∧
      verlaengerung831 true true false (some 10) 10 (some 40) true (some 50) = .offen ∧
      verlaengerung831 true true false (some 11) 10 (some 40) true (some 50) = .bis (some 50) ∧
      verlaengerung831 true true true none 10 (some 40) true (some 50) = .abweichendVereinbart ∧
      verlaengerung831 true false false none 10 (some 40) true (some 50) = .nichtBetroffen ∧
      verlaengerung831 false true false none 10 (some 40) true (some 50) = .nichtBetroffen := by decide

/-- **Befund (§ 831 Abs 2, 3):** Zeitprämie für die Verlängerung, bei Verschollenheit bis zum Fristablauf; eine offene Verlängerung ist nicht ‚keine‘; bei Ausschluss und späterer Frist kein Anspruch. -/
theorem praemie_831 :
    praemieBis831 (.bis (some 40)) false (some 90) = .bis (some 40) ∧ praemieBis831 (.bis (some 40)) true (some 90) = .bis (some 90) ∧
      praemieBis831 (.bis none) true (some 90) = .bis (some 90) ∧ praemieBis831 (.bis none) false (some 90) = .bis none ∧
      praemieBis831 .ausgeschlossen true (some 90) = .keineVerlaengerung ∧ praemieBis831 .nichtBetroffen false (some 90) = .keineVerlaengerung ∧
      praemieBis831 .offen false (some 90) = .offen ∧ praemieBis831 .abweichendVereinbart false (some 90) = .offen ∧
      verschollenheit831 .ausgeschlossen 90 30 = .nein ∧ verschollenheit831 .ausgeschlossen 30 30 = .offen ∧
      verschollenheit831 (.bis none) 90 30 = .offen := by decide

/-- **Befund (§ 832):** Bei ‚oder‘ ein Hafen, bei ‚und‘ jeder genannte. -/
theorem haefen_832 :
    besuchGedeckt832 .einemOderAnderen [1, 2] [2] = .ja ∧ besuchGedeckt832 .einemOderAnderen [1, 2] [1, 2] = .offen ∧
      besuchGedeckt832 .einemUndAnderen [1, 2, 3] [1, 2, 3] = .ja ∧ besuchGedeckt832 .einemUndAnderen [1, 2] [3] = .offen := by decide

/-- **Befund (§ 833):** Auslassen erlaubt, Umkehren nicht; die Police gilt, soweit sich nichts anderes ergibt. -/
theorem haefen_833 :
    reihenfolgeEingehalten833 [1, 2, 3] [1, 3] = .ja ∧ reihenfolgeEingehalten833 [1, 2, 3] [3, 1] = .nein ∧
      reihenfolgeEingehalten833 [1, 2, 3] [1, 2, 3] = .ja ∧ reihenfolgeEingehalten833 [1, 2, 3] [4] = .offen ∧
      reihenfolgeEingehalten833 [1, 2, 3] [3, 1, 4] = .nein ∧ reihenfolgeEingehalten833 [1, 2, 3] [1, 4, 3] = .offen ∧
      reihenfolgeEingehalten833 [1, 2, 3] [3, 4] = .offen ∧
      reihenfolge833 (some [3, 2]) (some [2, 3]) none .nein = some [3, 2] ∧
      reihenfolge833 none (some [2, 3]) (some [3, 2]) .nein = some [2, 3] ∧
      reihenfolge833 none (some [2, 3]) (some [3, 2]) .ja = some [3, 2] ∧
      reihenfolge833 none (some [2, 3]) (some [3, 2]) .offen = none ∧
      reihenfolge833 none (some [2, 3]) (some [2, 3]) .offen = some [2, 3] ∧
      reihenfolge833 none none (some [3, 2]) .nein = some [3, 2] := by decide

/-- Wer einer Ordnung folgt, folgt ihr auch ohne den ersten Besuch. -/
theorem folgt_ohne_ersten : ∀ (os : List Nat) (v : Nat) (vs : List Nat), folgt (v :: vs) os = true → folgt vs os = true := by
  intro os
  induction os with
  | nil => intro v vs h; simp [folgt] at h
  | cons o os ih =>
    intro v vs h
    have hv : folgt vs os = true := by
      simp only [folgt] at h
      split at h
      · exact h
      · exact ih v vs h
    cases vs with
    | nil => rfl
    | cons w ws =>
      simp only [folgt]
      split
      · exact ih w ws hv
      · exact hv

/-- **Befund (§ 833 Abs 1):** Wer beliebige Häfen der Ordnung auslässt, hält sie ein. -/
theorem auslassen_833 (p : Nat → Bool) : ∀ ordnung : List Nat, folgt (ordnung.filter p) ordnung = true := by
  intro ordnung
  induction ordnung with
  | nil => rfl
  | cons o os ih =>
    cases hp : p o with
    | true => simp [hp, folgt, ih]
    | false =>
      simp only [List.filter_cons, hp]
      cases h : os.filter p with
      | nil => rfl
      | cons w ws =>
        rw [h] at ih
        simp only [Bool.false_eq_true, ↓reduceIte, folgt]
        split
        · exact folgt_ohne_ersten os w ws ih
        · exact ih

end AustrianLawLean.UGB.SeeversicherungZeit

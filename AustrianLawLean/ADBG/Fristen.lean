import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Anti-Doping: Verjährung des Anti-Doping-Verfahrens (§ 22 ADBG 2021, § 20 ADBG 2027)

Fassung: RIS, Anti-Doping-Bundesgesetz 2021 (Gesetzesnummer `20011421`), geltende Fassung am 29. Dezember 2026.
§ 22 (`NOR40229471`, in Kraft seit 1. Jänner 2021, keine frühere Fassung im RIS). Wortlaut im Zwischenspeicher
`.ris-cache/NOR40229471.txt`. Übergangsbestimmungen: § 36 Abs 1 und 2 (`NOR40229485`).

## Geltungsbeginn

§ 22 gilt seit 1. Jänner 2021 (§ 35 Abs 1). Für Verstöße davor steht hier `vorFassung`. Ob § 22 für sie gilt, ist offen. § 36 Abs 1 sagt: Verfahren, die am 31. Dezember 2020 anhängig waren, richten sich nach dem Recht zur Zeit des Verstoßes, es sei denn, das Recht zur Zeit der Entscheidung ist für die betroffene Person günstiger. § 36 Abs 2 sagt dasselbe für Verfahren nach dem ADBG 2007, nicht nur für anhängige. Eine Lesart für neue Verfahren zu älteren Verstößen ist hier nicht festgelegt.

Das ADBG 2021 tritt mit Ablauf des 31. Dezember 2026 außer Kraft. § 20 ADBG 2027 (BGBl. I Nr. 132/2026; Kundmachung, kursiv) hat dieselben zehn Jahre und denselben Wortlaut, nennt aber dazu Verstöße *gegen § 25 Abs. 8 bis 10* (Rückkehr- und Teilnahmeverbote): *nur dann eingeleitet werden, wenn die betroffene Person innerhalb von zehn Jahren ab dem Zeitpunkt des zur Last gelegten Verstoßes über diesen benachrichtigt wurde oder ein angemessener Versuch unternommen wurde, die betroffene Person zu benachrichtigen.* Die Rechnung ändert sich deshalb nicht; Verstöße bis 31. Dezember 2026 richten sich nach dem alten Recht (§ 36 ADBG 2027).

## Was der Text sagt

§ 22 Satz 1: Gegen die betroffene Person kann ein Anti-Doping-Verfahren wegen eines Verstoßes gegen die Anti-Doping-Regelungen des zuständigen internationalen Sportfachverbandes „nur dann eingeleitet werden, wenn die betroffene Person innerhalb von zehn Jahren ab dem Zeitpunkt des zur Last gelegten Verstoßes über diesen benachrichtigt wurde oder ein angemessener Versuch unternommen wurde, die betroffene Person zu benachrichtigen.“

Das ist eine Voraussetzung (notwendige Bedingung), keine Pflicht und keine Befugnis: Ist sie nicht erfüllt, darf das Verfahren nicht eingeleitet werden. Ist sie erfüllt, folgt daraus noch nicht, dass ein Verfahren zulässig ist; andere Voraussetzungen (Anti-Doping-Regelung, Nachweis, Zuständigkeit) bleiben dafür offen.

## Annahmen (Lesarten)

* **Zählweise:** Die Frist endet am Jahrestag des Verstoßes (zehn Jahre später, gleicher Monat und Tag). Der Jahrestag zählt noch, eine Benachrichtigung an ihm ist rechtzeitig. Die Zählweise steht hier als Annahme; der Text nennt keine Regel dafür (vgl. § 903 ABGB, § 33 AVG für andere Verfahren).
* **Verschiebung:** § 22 enthält keine Regel für ein Fristende an einem Samstag, Sonntag, Feiertag, Karfreitag oder 24. Dezember. Ob die Frist dann auf den nächsten Werktag geht (§ 903 ABGB oder ein anderer Rahmen), ist eine offene Lesart: zwischen dem rechnerischen Tag und dem nach § 33 Abs 2 AVG verschobenen (`Fristende.rechtzeitigMitOderOhneVerschiebung`) gibt das Modell `offen`.
* **29. Februar:** Der Jahrestag eines Verstoßes am 29. Februar ist in einem Jahr ohne Schalttag der 28. Februar (`Datum.plusJahre`); der Text sagt dazu nichts.
* **Versuch:** Ob der angemessene Versuch innerhalb der zehn Jahre liegen muss, ist aus dem Satzbau abgeleitet (die Frist steht vor beiden Alternativen). Die Eingabe `versuchInFrist` nennt das Ergebnis dieser Prüfung, das Modell rechnet ihn nicht selbst.
* **Angemessener Versuch:** Was ein angemessener Versuch ist, sagt der Text nicht. Das ist eine Rechtsfrage (Eingabe `versuchInFrist`).

## Rechtsprechung

Gesucht am 29. Dezember 2026 nach dem Titel „Anti-Doping-Bundesgesetz“ in Vwgh, Lvwg und Vfgh: kein Rechtssatz zu diesem Gesetz im RIS. In der Justiz ergab am selben Tag die Suche nach der Norm § 22 ADBG (Rechtssätze und Entscheidungstexte) keinen Treffer.

## Befunde

* Eine Benachrichtigung am Jahrestag ist rechtzeitig; am Tag danach ist sie verspätet, wenn der Jahrestag ein Werktag ist (Satz `benachrichtigungRechtzeitig_jahrestag`).
* Fällt der Jahrestag auf ein Wochenende oder einen Feiertag, ist die Lage nach dem Modell `offen`, weil die Verschiebung nicht festgelegt ist.
* Ein Verstoß vor dem 1. Jänner 2021 ergibt `vorFassung`, nicht `verspaetet`.

## Nicht modelliert

* Zustellung und Nachweis der Benachrichtigung: Tatfrage, nur als Datum eingegeben.
* Die Ruhensregeln anderer Verfahren (etwa Hemmung durch ein Verfahren vor der USK): nicht im Text von § 22.
* Der Verweis in § 22 auf die Anti-Doping-Regelungen des Sportfachverbands: nicht modelliert.
* Eine Hemmung im Frühjahr 2020 ist nicht modelliert; Verstöße vor 2021 ergeben hier `vorFassung` und damit `offen`, nie `verspaetet`.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.ADBG.Fristen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Ergebnis der Prüfung, ob die Benachrichtigung in der Frist des § 22 liegt. -/
inductive Ergebnis where
  /-- Benachrichtigung am oder vor dem Jahrestag des Verstoßes. -/
  | rechtzeitig
  /-- Benachrichtigung nach dem Jahrestag, der ein Werktag ist: keine Verschiebung. -/
  | verspaetet
  /-- Jahrestag auf Wochenende oder Feiertag, Benachrichtigung innerhalb von sieben Tagen danach: Verschiebung offen. -/
  | offen
  /-- Verstoß vor dem 1. Jänner 2021: Fassung nicht geprüft. -/
  | vorFassung
  deriving DecidableEq, Repr

/-- Beginn der Fassung des § 22 (§ 35 Abs 1).
    @nicht-modelliert 20011421/p36/abs1: Übergang anhängiger Verfahren; nur für Verstöße vor 2021, dort `vorFassung` und `offen`.
    @nicht-modelliert 20011421/p36/abs2: Verfahren nach dem ADBG 2007; nur für Verstöße vor 2021.
    @nicht-modelliert 20011421/p36/abs3: Fristen der Sportorganisationen für ihre Pflichten nach § 24; keine Verjährung. -/
def fassungBeginn : Datum := { jahr := 2021, monat := 1, tag := 1 }

/-- Die Frist des § 22 in Jahren. -/
def fristJahre : Nat := 10

/-- Jahrestag des Verstoßes nach zehn Jahren (Zählweise: Annahme im Kopf). -/
def jahrestag (verstoss : Datum) : Datum := verstoss.plusJahre fristJahre

/-- Benachrichtigung in der Frist, wenn der Verstoß nach der Fassung liegt. Eine Benachrichtigung vor dem Verstoß ist eine
    unstimmige Eingabe und gibt `offen`. -/
def benachrichtigungRechtzeitig (stichtag verstoss benachrichtigt : Datum) : Ergebnis :=
  if Datum.lt verstoss stichtag then .vorFassung
  else if Datum.lt benachrichtigt verstoss then .offen
  else match Fristende.rechtzeitigMitOderOhneVerschiebung (jahrestag verstoss) benachrichtigt with
    | .ja => .rechtzeitig
    | .nein => .verspaetet
    | .offen => .offen

/-- @key 20011421/p22
    Voraussetzung des § 22 (eine notwendige Bedingung, kein Freibrief): Das Verfahren darf nur eingeleitet werden, wenn die Benachrichtigung
    (oder der angemessene Versuch) in der Frist liegt. `nein` heißt: nicht eingeleitet werden.
    Der Versuch ist nur eine Eingabe; die Frage „angemessen“ bleibt bei dem, der sie eingibt. -/
def einleitungFristgerecht (stichtag verstoss : Datum) (benachrichtigt : Option Datum)
    (versuchInFrist : Wertung) : Wertung :=
  match benachrichtigt with
  | some d =>
    match benachrichtigungRechtzeitig stichtag verstoss d with
    | .rechtzeitig => ja
    | .verspaetet => versuchInFrist
    | .offen => if versuchInFrist = ja then ja else offen
    | .vorFassung => offen
  | none =>
    match Datum.lt verstoss stichtag with
    | true => offen
    | false => versuchInFrist

/-! ## Sätze -/

/-- Eine Benachrichtigung am Jahrestag ist rechtzeitig (Zählweise: Annahme im Kopf). -/
theorem benachrichtigungRechtzeitig_jahrestag :
    benachrichtigungRechtzeitig fassungBeginn ⟨2022, 3, 10⟩ ⟨2032, 3, 10⟩ = .rechtzeitig := by
  decide

/-- Verstoß am 31. Dezember 2026 (letzter Tag des ADBG 2021) und am 1. Jänner 2027 (erster Tag des ADBG 2027): dieselben zehn Jahre. -/
example : benachrichtigungRechtzeitig fassungBeginn ⟨2026, 12, 31⟩ ⟨2036, 12, 31⟩ = .rechtzeitig ∧
    benachrichtigungRechtzeitig fassungBeginn ⟨2027, 1, 1⟩ ⟨2037, 1, 1⟩ = .rechtzeitig ∧
    benachrichtigungRechtzeitig fassungBeginn ⟨2027, 1, 8⟩ ⟨2037, 1, 9⟩ = .verspaetet := by
  decide +kernel

/-- Am Tag nach dem Jahrestag (Werktag, kein Feiertag) ist die Benachrichtigung verspätet. -/
theorem benachrichtigungVerspaetet_werktag :
    benachrichtigungRechtzeitig fassungBeginn ⟨2022, 3, 10⟩ ⟨2032, 3, 11⟩ = .verspaetet := by
  decide

/-- Ein Jahrestag am Wochenende, eine Benachrichtigung weit danach (1. April 2031): verspätet, keine Verschiebung erklärt das so weit. -/
example : benachrichtigungRechtzeitig fassungBeginn ⟨2021, 3, 15⟩ ⟨2031, 4, 1⟩ = .verspaetet := by
  decide

/-- Fällt der Jahrestag auf einen Samstag (15. März 2031), bleibt die Lage offen: die Verschiebung ist nicht festgelegt. -/
example : benachrichtigungRechtzeitig fassungBeginn ⟨2021, 3, 15⟩ ⟨2031, 3, 16⟩ = .offen := by
  decide

/-- Dieselbe Benachrichtigung am Jahrestag selbst ist rechtzeitig, auch wenn er ein Samstag ist. -/
example : benachrichtigungRechtzeitig fassungBeginn ⟨2021, 3, 15⟩ ⟨2031, 3, 15⟩ = .rechtzeitig := by
  decide

/-- Am 1. Jänner 2021 gilt die Fassung schon: der Verstoß dieses Tages ist erfasst (Grenze des Stichtags). -/
example : benachrichtigungRechtzeitig fassungBeginn ⟨2021, 1, 1⟩ ⟨2031, 1, 1⟩ = .rechtzeitig := by
  decide

/-- Ein Verstoß vor dem 1. Jänner 2021 ergibt `vorFassung`. -/
example : benachrichtigungRechtzeitig fassungBeginn ⟨2020, 12, 31⟩ ⟨2030, 12, 31⟩ = .vorFassung := by
  decide

/-- Der Jahrestag ist der Karfreitag (26. März 2032): am 30. März 2032 bleibt es `offen` (Verschiebung nach § 33 Abs 2 AVG
    als Lesart), am 31. März 2032 ist es verspätet. -/
example : benachrichtigungRechtzeitig fassungBeginn ⟨2022, 3, 26⟩ ⟨2032, 3, 30⟩ = .offen ∧
    benachrichtigungRechtzeitig fassungBeginn ⟨2022, 3, 26⟩ ⟨2032, 3, 31⟩ = .verspaetet := by
  decide +kernel

/-- Eine Benachrichtigung vor dem Verstoß ist unstimmig: `offen`. -/
example : benachrichtigungRechtzeitig fassungBeginn ⟨2022, 3, 10⟩ ⟨2022, 3, 9⟩ = .offen := by
  decide

/-- Nach einem Samstags-Jahrestag ist die Voraussetzung mit festgestelltem rechtzeitigem Versuch erfüllt. -/
example : einleitungFristgerecht fassungBeginn ⟨2021, 3, 15⟩ (some ⟨2031, 3, 16⟩) ja = ja := by
  decide

example : einleitungFristgerecht fassungBeginn ⟨2022, 3, 10⟩ (some ⟨2032, 3, 10⟩) offen = ja := by
  decide

/-- Keine Benachrichtigung, aber angemessener Versuch innerhalb der Frist: Voraussetzung erfüllt. -/
example : einleitungFristgerecht fassungBeginn ⟨2022, 3, 10⟩ none ja = ja := by
  decide

/-- Keine Benachrichtigung und kein Versuch: die Voraussetzung fehlt (`nein`). -/
example : einleitungFristgerecht fassungBeginn ⟨2022, 3, 10⟩ none nein = nein := by
  decide

end AustrianLawLean.ADBG.Fristen

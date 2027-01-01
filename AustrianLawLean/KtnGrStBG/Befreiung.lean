import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Kärnten: Grundsteuerbefreiungsgesetz (K-GSBG, §§ 1 bis 5)

Gesetzesnummer `10000059`. Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 1. Jänner 2027 (Gesetzesnummer `10000059`), § 1 (`LKT40016618`), § 2 (`LKT40009099`), § 3
(`LKT12000474`), § 4 (`LKT12000475`), § 5 (`LKT40009100`). § 1 gilt in dieser Form seit 1. Jänner 2022, §§ 2 und 5 seit
1. Jänner 2014.

Ergänzend gelesen: § 1 in der Fassung vom 1. Juni 2021 (gleiche Förderungen, ohne Hoteldörfer) und § 6.

## Geltungsbeginn

Die Funktionen rechnen für Vollendungsmeldungen ab dem 1. Jänner 2014; davor `offen`. Die Ausnahme für Hoteldörfer (§ 1 Abs 3)
gilt in der heutigen Fassung seit 1. Jänner 2022; davor bleibt sie `offen`.

Die Fristenunterbrechung 2020 (COVID-19) ist nicht berücksichtigt und für diese Frist nicht geprüft.

## Rechtsprechung

Abgefragt am 1. Jänner 2027 (VwGH, Rechtssätze, Suchworte ‚Grundsteuerbefreiung Kärnten‘): 4 Treffer, gelesen, alle zu früheren
Fassungen. VwGH 21. 3. 1979, 3003/78 (`ECLI:AT:VWGH:1979:1978003003.X01`) zur Neufestsetzung nach geänderter Rechtslage.

## Befunde

* **Zwanzig Jahre für neuen Wohnraum mit Förderung oder Förderbarkeit (`ktngrstbg_anspruch`):** Wohnungen in Apartmenthäusern,
  Freizeitwohnsitzen und Hoteldörfern sind nur befreit, wenn sie gefördert wurden.
* **Antrag binnen sechs Monaten (`ktngrstbg_beginn`):** Ein späterer Antrag verkürzt den Zeitraum: die Befreiung beginnt erst im
  Jahr nach dem Antrag, endet aber wie sonst.
* **Wohnzweck aufgegeben (`ktngrstbg_aenderung`):** Die Befreiung erlischt schon mit Beginn des Jahres der Änderung; die Änderung
  ist binnen eines Monats dem Bürgermeister zu melden.

## Annahmen

* Die zwanzig Jahre sind Kalenderjahre nach dem Jahr der Vollendungsmeldung (§ 2 Abs 1).
* Die Fristen werden nach Monaten gezählt; ein Ende an einem freien Tag ist `offen` (§ 108 Abs 3 BAO, Lesart).
* Förderung, Förderbarkeit und Art der Wohnung sind Tatsachen.

## Mutation

`tools/mutiere.py`: 69 Mutanten, 62 gültig, 54 getötet. Die Überlebenden (Beginn 2014, Rundung und Grenzen der Kürzung) sind
durch Beispiele geschlossen.

## Nicht modelliert

* @nicht-modelliert 10000059/p5/abs2: Beilagen zum Antrag; ohne Frist.
* @nicht-modelliert 10000059/p5/abs3: Zuständigkeit und Bescheidinhalt; Behördenpflicht.
* @nicht-modelliert 10000059/p5/abs4: eigener Wirkungsbereich der Gemeinde.
-/

-- Modultabelle: §§ 1 bis 5 Kärntner Grundsteuerbefreiungsgesetz | `ktngrstbg_anspruch`, `ktngrstbg_beginn`, `ktngrstbg_aenderung`

set_option autoImplicit false

namespace AustrianLawLean.KtnGrStBG

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)

/-- §§ 2 und 5 in der heutigen Fassung. -/
def inkraft2014 : Datum := ⟨2014, 1, 1⟩

/-- § 1 in der heutigen Fassung (Hoteldörfer). -/
def inkraft2022 : Datum := ⟨2022, 1, 1⟩

/-- Die Art der Wohnung (§ 1 Abs 3). -/
inductive Wohnart where
  | gewoehnlich
  /-- Apartmenthaus oder sonstiger Freizeitwohnsitz. -/
  | freizeit
  | hoteldorf
  deriving DecidableEq, Repr

/-- § 1: Wird eine Befreiung eingeräumt? Nur für neuen Wohnraum: mit Förderung nach Abs 1 ja; ohne Förderung, wenn die
    Fördervoraussetzungen (ohne die ausgenommenen Bestimmungen) vorliegen und es keine Freizeit- oder Hoteldorfwohnung ist.
    Ohne neuen Wohnraum oder ohne Förderung und Förderbarkeit `nein`.
    @key 10000059/p1/abs1
    @key 10000059/p1/abs2
    @key 10000059/p1/abs3 -/
def anspruch (meldung : Datum) (neuerWohnraum gefoerdert foerderbar : Bool) (art : Wohnart) : Wertung :=
  if Datum.lt meldung inkraft2014 then .offen
  else if !neuerWohnraum then .nein
  else if gefoerdert then .ja
  else if !foerderbar then .nein
  else match art with
    | .gewoehnlich => .ja
    | .freizeit => .nein
    | .hoteldorf => if Datum.lt meldung inkraft2022 then .offen else .nein

theorem ktngrstbg_anspruch :
    anspruch ⟨2027, 3, 1⟩ true true false .freizeit = ja ∧ anspruch ⟨2027, 3, 1⟩ true false true .gewoehnlich = ja ∧
    anspruch ⟨2027, 3, 1⟩ true false true .freizeit = nein ∧ anspruch ⟨2027, 3, 1⟩ true false true .hoteldorf = nein ∧
    anspruch ⟨2021, 12, 31⟩ true false true .hoteldorf = offen ∧ anspruch ⟨2022, 1, 1⟩ true false true .hoteldorf = nein ∧
    anspruch ⟨2027, 3, 1⟩ false true true .gewoehnlich = nein ∧ anspruch ⟨2027, 3, 1⟩ true false false .gewoehnlich = nein ∧
    anspruch ⟨2013, 12, 31⟩ true true true .gewoehnlich = offen ∧ anspruch ⟨2014, 1, 1⟩ true true true .gewoehnlich = ja := by
  decide +kernel

/-- § 5 Abs 1: Antrag binnen sechs Monaten nach Einlangen der Vollendungsmeldung samt Bestätigungen.
    @key 10000059/p5/abs1 -/
def antragRechtzeitig (meldung antrag : Datum) : Wertung :=
  rechtzeitigMitOderOhneVerschiebung (meldung.plusMonate 6) antrag

/-- § 2 Abs 1 und 2: erstes und letztes befreites Jahr. Ein verspäteter Antrag verschiebt nur den Beginn auf den 1. Jänner des
    Jahres nach dem Antrag; der Zeitraum von zwanzig Jahren läuft wie sonst. `none` bei Vollendungsmeldung vor 2014 oder wenn
    die Rechtzeitigkeit offen ist (Wochenende am Ende der Frist).
    @key 10000059/p2/abs1
    @key 10000059/p2/abs2 -/
def befreiungszeitraum (meldung antrag : Datum) : Option (Nat × Nat) :=
  if Datum.lt meldung inkraft2014 then none
  else match antragRechtzeitig meldung antrag with
    | .ja => some (meldung.jahr + 1, meldung.jahr + 20)
    | .nein => some (antrag.jahr + 1, meldung.jahr + 20)
    | .offen => none

theorem ktngrstbg_beginn :
    antragRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 9, 1⟩ = ja ∧ antragRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 9, 2⟩ = nein ∧
    befreiungszeitraum ⟨2027, 3, 1⟩ ⟨2027, 9, 1⟩ = some (2028, 2047) ∧
    befreiungszeitraum ⟨2027, 3, 1⟩ ⟨2029, 4, 1⟩ = some (2030, 2047) ∧
    befreiungszeitraum ⟨2013, 3, 1⟩ ⟨2013, 4, 1⟩ = none ∧
    befreiungszeitraum ⟨2014, 1, 1⟩ ⟨2014, 2, 3⟩ = some (2015, 2034) ∧
    befreiungszeitraum ⟨2027, 3, 4⟩ ⟨2027, 9, 6⟩ = none := by decide +kernel

/-- § 4 Abs 1: Wird die Anlage dem Wohnzweck entzogen, erlischt die Befreiung mit Beginn des Jahres der Änderung: letztes noch
    befreites Jahr ist das davor.
    @key 10000059/p4/abs1 -/
def befreitTrotzAenderung (aenderungsjahr : Option Nat) (j : Nat) : Bool :=
  match aenderungsjahr with
  | none => true
  | some a => decide (j < a)

/-- § 4 Abs 2: Die Änderung der Zweckbestimmung ist binnen eines Monats dem Bürgermeister bekanntzugeben.
    @key 10000059/p4/abs2 -/
def meldungRechtzeitig (aenderung meldung : Datum) : Wertung :=
  rechtzeitigMitOderOhneVerschiebung (aenderung.plusMonate 1) meldung

/-- § 3: Kürzung des auf das Gebäude entfallenden Messbetrags (Cent) im Verhältnis der Einheitswerte der nutzbaren Fläche;
    `(ab-, aufgerundet)`, weil das Gesetz keine Rundung nennt. `none` bei unmöglichen Eingaben.
    @key 10000059/p3/t1 -/
def kuerzungCent (messbetrag ewBeguenstigt ewGesamt : Nat) : Option (Nat × Nat) :=
  if ewGesamt = 0 ∨ ewGesamt < ewBeguenstigt then none
  else some (messbetrag * ewBeguenstigt / ewGesamt, (messbetrag * ewBeguenstigt + ewGesamt - 1) / ewGesamt)

theorem ktngrstbg_aenderung :
    befreitTrotzAenderung none 2040 = true ∧ befreitTrotzAenderung (some 2035) 2034 = true ∧
    befreitTrotzAenderung (some 2035) 2035 = false ∧
    meldungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ = ja ∧ meldungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 4, 2⟩ = nein ∧
    meldungRechtzeitig ⟨2027, 3, 4⟩ ⟨2027, 4, 5⟩ = offen ∧
    kuerzungCent 1000 1 3 = some (333, 334) ∧ kuerzungCent 1000 101 100 = none ∧
    kuerzungCent 1000 2 3 = some (666, 667) ∧ kuerzungCent 1000 1 1 = some (1000, 1000) := by decide +kernel

end AustrianLawLean.KtnGrStBG

import AustrianLawLean.StVO.Strafen
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Strafen für Rettungsgasse, Pannenstreifen, Stopptafel, Lkw-Fahrverbot, Hundekot und anderes (§ 99 StVO)

Fassung: RIS, Straßenverkehrsordnung 1960 (Gesetzesnummer `10011336`), geltende Fassung am 26. Dezember 2026. § 99 (`NOR40280099`).

* **Dieses Modul ergänzt `StVO.Strafen`:** Es ordnet die übrigen Taten des § 99 ihrem Strafrahmen zu.
* **Mindeststrafen** gibt es für das Lkw-Fahrverbot (218 Euro), für das Lenken trotz Lenkverbots nach Beschlagnahme (700 Euro), für Rettungsgasse, Pannenstreifen, Stopptafel und Rotlicht mit Folgen (72 Euro) sowie für unbefugt veränderte oder beschädigte Verkehrszeichen und das Lenken trotz eines Verbots nach § 59 (36 Euro).
* **Klein bleibt es** bei Hundekot, Schnee auf dem Gehsteig, Spielen auf der Fahrbahn: höchstens 72 Euro.

## Rechtsprechung

Gesucht in der Judikatur des OGH und des VwGH nach § 99 StVO, die meistzitierten und die neuesten Rechtssätze zu den hier behandelten Absätzen gelesen.

* **VwGH Ro 2023/02/0013** (`ECLI:AT:VWGH:2024:RO2023020013.J03`): Wer bei einem Unfall ein Verkehrszeichen beschädigt und nicht meldet, wird nach § 99 Abs 2 lit e bestraft, »nicht aber nach der allgemeinen Bestimmung des § 4 Abs. 5«.
* **VwGH Ro 2023/02/0013** (`ECLI:AT:VWGH:2024:RO2023020013.J08`): Ein Verkehrsspiegel, den eine Privatperson ohne Straßenerhalter und Behörde aufgestellt hat, »kommt nicht als Tatobjekt« des Abs 2 lit e »in Betracht«.
* **VwGH 94/11/0409** (Dokumentnummer `JWR_1994110409_19950117X01`): Die Alkoholfahrt ist »bereits dann vollendet wenn das Fahrzeug in Betrieb genommen wird, wozu auch das Starten des Motors zählt«. Danach hilft das Aufgeben nicht mehr.
* **VwGH 2009/02/0230** (Dokumentnummer `JWR_2009020230_20130319X01`): Bei verbotener Werbung ist nicht nach Abs 3 lit j strafbar, wem nur vorgeworfen wird, dass er »das Anbringen der Ankündigung nicht verhindert hat«.
* **VwGH Ra 2026/02/0049** (`ECLI:AT:VWGH:2026:RA2026020049.L01`): Abs 3 droht keine primäre Freiheitsstrafe an, nur die Ersatzfreiheitsstrafe bei Uneinbringlichkeit.

## Befunde

* **Rettungsgasse und Pannenstreifen** (`stvo_folge`): Die Mindeststrafe von 72 Euro gilt nur, wenn dadurch ein Einsatzfahrzeug, der Straßendienst oder der Pannendienst behindert wurde. Ohne Behinderung drohen bis 726 Euro ohne Mindeststrafe, außer bei besonders gefährlichen Verhältnissen oder besonderer Rücksichtslosigkeit (Abs 2 lit c: ab 36 Euro).
* **Lkw-Fahrverbot** (`stvo_fahrverbot`): In den ersten zwei Stunden drohen bis 726 Euro ohne Mindeststrafe, danach 218 bis 2 180 Euro.
* **Umgefahrenes Verkehrszeichen** (`stvo_einrichtung`): Wer es bei einem Unfall beschädigt und das ohne unnötigen Aufschub mit seinen Daten meldet, ist nicht nach Abs 2 lit e strafbar. Auch beim Unfall ist die Meldung nötig.
* **Handy am Rad** (`stvo_radtelefon`): 50 Euro an Ort und Stelle, wenn es bei einer Anhaltung festgestellt wird. Wer nicht zahlt, dem drohen bis 72 Euro.
* **Lücke in der Aufzählung:** Abs 3 lit a nennt die Absätze, die ihm vorgehen, aber nicht die Abs 2f und 2g. Den Rahmen für mehr als 60 oder 70 km/h zu viel berechnet `StVO.Geschwindigkeit`; dort geht Abs 2f vor. Ebenso geht hier Abs 2g vor, weil er die besondere Bestimmung ist.

## Auslegung

* **„innerhalb von 2 Stunden“** (Abs 2b): Genau zwei Stunden nach Beginn zählen noch dazu.
* **Versuch** (Abs 5): Straflos ist nur, wer beeinträchtigt durch **Alkohol** ein Fahrzeug in Betrieb nehmen will und davon ablässt. Suchtgift nennt Abs 5 nicht; das Modell gibt dafür `offen`.

## Zeitlicher Bereich

* Das Modell gibt die geltende Fassung wieder und rechnet nicht mit einem Tatzeitpunkt.

## Nicht modelliert

* @nicht-modelliert p99/abs1, p99/abs1a, p99/abs1b: siehe `StVO.Alkohol`.
* @nicht-modelliert p99/abs2/lita, p99/abs2/litc, p99/abs2/litd, p99/abs2c/z1, p99/abs2c/z2, p99/abs2c/z3, p99/abs2c/z4: siehe `StVO.Strafen`.
* @nicht-modelliert p99/abs2d, p99/abs2e, p99/abs2f: siehe `StVO.Geschwindigkeit`.
* @nicht-modelliert p99/abs3/lita, p99/abs3/litb: siehe `StVO.Strafen`.
* @nicht-modelliert p99/abs3/litd, p99/abs4/litc: siehe `StVO.Verkehrsfremd`.
* @nicht-modelliert p99/abs6/lita, p99/abs6/litb, p99/abs6/litc, p99/abs6/litd: siehe `StVO.Strafen`.
* @nicht-modelliert p99/abs7/satz2: Grenzabfertigung; Aufgabe der Behörden.
* Wie hoch die Strafe im Einzelfall ist: siehe die Module unter `AustrianLawLean/VStG`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 99 Abs 2 lit e und f, 2a, 2b, 2c Z 5 bis 10, 2g, 3 lit c bis k, 4, 4a, 5, 6, 7 StVO | `stvo_rahmen`, `stvo_fahrverbot`, `stvo_folge`, `stvo_einrichtung`, `stvo_versuch`, `stvo_radtelefon`, `stvo_bestrafung`

namespace AustrianLawLean.StVO.Strafkatalog

open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung
open Grundlagen.WertungSchnittstelle
open Strafen (Rahmen)

/-- Die übrigen Taten des § 99. -/
inductive Tat where
  /-- Verkehrszeichen oder Ähnliches unbefugt anbringen, entfernen, verdecken, verändern oder beschädigen (Abs 2 lit e). -/
  | verkehrszeichenVeraendert
  /-- Lenken, obwohl es die Behörde nach § 59 verboten hat (Abs 2 lit f). -/
  | lenkenTrotzVerbot59
  /-- Lkw-Fahrverbot nach § 42 oder einer Verordnung dazu (Abs 2a). -/
  | fahrverbot42
  /-- Dasselbe in den ersten zwei Stunden (Abs 2b). -/
  | fahrverbot42Anfang
  /-- Bei der Stopptafel den Vorrang verletzt (Abs 2c Z 5). -/
  | stopptafel
  /-- Bei Rot gefahren und andere mit Grün zum Bremsen oder Ausweichen gezwungen (Abs 2c Z 6). -/
  | rotMitNoetigung
  /-- Pannenstreifen auf der Autobahn befahren und Einsatzkräfte oder Ähnliche behindert (Abs 2c Z 7 und 8). -/
  | pannenstreifenMitBehinderung
  /-- Keine Rettungsgasse gebildet oder sie befahren und Einsatzkräfte oder Ähnliche behindert (Abs 2c Z 9 und 10). -/
  | rettungsgasseMitBehinderung
  /-- Gelenkt trotz Lenkverbots für ein bestimmtes Fahrzeug nach § 99d Abs 2 (Abs 2g). -/
  | lenkverbot99d
  /-- Kennzeichnung „Arzt im Dienst“ und Ähnliches missbraucht (Abs 3 lit c). -/
  | kennzeichnungMissbraucht
  /-- An ein Fahrzeug angehängt, um sich ziehen zu lassen (Abs 3 lit e). -/
  | anhaengen
  /-- Tier während der Fahrt an der Leine oder am Fahrzeug, ausgenommen § 74 Abs 3 (Abs 3 lit f). -/
  | tierAnDerLeine
  /-- Andere geblendet (Abs 3 lit g). -/
  | blenden
  /-- Fuhrwerk in vorschriftswidrigem Zustand überlassen (Abs 3 lit h). -/
  | fuhrwerkMangelhaft
  /-- Vermeidbarer Lärm (Abs 3 lit i). -/
  | laerm
  /-- Bescheid, Auflage oder Frist nicht beachtet (Abs 3 lit j). -/
  | bescheidMissachtet
  /-- Verkehr durch Arbeiten entgegen § 90 beeinträchtigt (Abs 3 lit k). -/
  | arbeitenOhneBewilligung
  /-- Auf fahrende Fahrzeuge auf- oder von ihnen abgesprungen (Abs 4 lit a). -/
  | aufspringen
  /-- Umherziehend verkauft entgegen § 85 Abs 1 oder durch Arbeiten am Schaufenster den Verkehr behindert (Abs 4 lit b). -/
  | strassenverkauf
  /-- Wintersport trotz Verbots (Abs 4 lit d). -/
  | wintersport
  /-- Verboten gespielt; auch der gesetzliche Vertreter, der es bei Kindern zulässt (Abs 4 lit e). -/
  | spielen
  /-- Stacheldraht am Zaun oder frischer Anstrich ohne Hinweis (Abs 4 lit f). -/
  | zaunOderAnstrich
  /-- Straße gröblich verunreinigt, auch durch den Hund (Abs 4 lit g). -/
  | verunreinigung
  /-- Gehsteig nicht gesäubert oder nicht gestreut (Abs 4 lit h). -/
  | gehsteigNichtGesaeubert
  deriving DecidableEq, Repr

/-- § 99 Abs 2 bis 4: Der Strafrahmen, Geld in Cent, Ersatzfreiheitsstrafe in Stunden.
    * @key p99/abs2/satz1
    * @key p99/abs2c/satz1
    * @key p99/abs3/satz1
    * @key p99/abs4/satz1
    * @key p99/abs2/lite
    * @key p99/abs2/litf
    * @key p99/abs2a
    * @key p99/abs2b
    * @key p99/abs2c/z5
    * @key p99/abs2c/z6
    * @key p99/abs2g
    * @key p99/abs3/litc
    * @key p99/abs3/lite
    * @key p99/abs3/litf
    * @key p99/abs3/litg
    * @key p99/abs3/lith
    * @key p99/abs3/liti
    * @key p99/abs3/litj
    * @key p99/abs3/litk
    * @key p99/abs4/lita
    * @key p99/abs4/litb
    * @key p99/abs4/litd
    * @key p99/abs4/lite
    * @key p99/abs4/litf
    * @key p99/abs4/litg
    * @key p99/abs4/lith -/
def rahmen : Tat → Rahmen
  | .verkehrszeichenVeraendert | .lenkenTrotzVerbot59 => ⟨3600, 218000, 24, 1008⟩
  | .fahrverbot42 => ⟨21800, 218000, 48, 1008⟩
  | .stopptafel | .rotMitNoetigung | .pannenstreifenMitBehinderung | .rettungsgasseMitBehinderung => ⟨7200, 218000, 24, 1008⟩
  | .lenkverbot99d => ⟨70000, 220000, 24, 1008⟩
  | .fahrverbot42Anfang | .kennzeichnungMissbraucht | .anhaengen | .tierAnDerLeine | .blenden | .fuhrwerkMangelhaft | .laerm | .bescheidMissachtet | .arbeitenOhneBewilligung => ⟨0, 72600, 0, 336⟩
  | .aufspringen | .strassenverkauf | .wintersport | .spielen | .zaunOderAnstrich | .verunreinigung | .gehsteigNichtGesaeubert => ⟨0, 7200, 0, 48⟩

/-- Befund: Für jede Tat steht der Rahmen fest. Der Gehsteig mit Schnee kostet höchstens 72 Euro, ein Verstoß gegen einen Bescheid bis 726 Euro. -/
theorem stvo_rahmen :
    rahmen .verkehrszeichenVeraendert = ⟨3600, 218000, 24, 1008⟩ ∧ rahmen .lenkenTrotzVerbot59 = Strafen.rahmenDerTat .abs2litC ∧ rahmen .stopptafel = ⟨7200, 218000, 24, 1008⟩ ∧ rahmen .rotMitNoetigung = Strafen.rahmenDerTat .abs2cZ1 ∧
    rahmen .lenkverbot99d = ⟨70000, 220000, 24, 1008⟩ ∧ rahmen .bescheidMissachtet = Strafen.rahmenDerTat .abs3litA ∧ rahmen .laerm = ⟨0, 72600, 0, 336⟩ ∧
    rahmen .gehsteigNichtGesaeubert = ⟨0, 7200, 0, 48⟩ ∧ rahmen .spielen = ⟨0, 7200, 0, 48⟩ := by
  decide

/-- § 99 Abs 2a und 2b: Welche Tat ist es, wenn ein Lkw im Fahrverbot fährt, so viele Minuten nach dessen Beginn? -/
def fahrverbotTat (minutenSeitBeginn : Nat) : Tat := if minutenSeitBeginn ≤ 120 then .fahrverbot42Anfang else .fahrverbot42

/-- Befund: Beginnt das Fahrverbot um 15 Uhr, drohen um 17 Uhr noch bis 726 Euro, um 17:01 Uhr mindestens 218 Euro. -/
theorem stvo_fahrverbot :
    rahmen (fahrverbotTat 0) = ⟨0, 72600, 0, 336⟩ ∧ rahmen (fahrverbotTat 120) = ⟨0, 72600, 0, 336⟩ ∧ rahmen (fahrverbotTat 121) = ⟨21800, 218000, 48, 1008⟩ := by
  decide

/-- Verbotenes Verhalten auf Pannenstreifen oder in der Rettungsgasse. -/
inductive Autobahnverstoss where
  | pannenstreifen
  | keineRettungsgasse
  | rettungsgasseBefahren
  deriving DecidableEq, Repr

/-- Wer dadurch behindert wurde. -/
inductive Behinderter where
  | einsatzfahrzeug
  | strassendienst
  | pannendienst
  /-- Fahrzeug der Straßenaufsicht, das kein Einsatzfahrzeug ist; nur beim Pannenstreifen genannt. -/
  | strassenaufsicht
  /-- Niemand von diesen. -/
  | niemand
  deriving DecidableEq, Repr

/-- § 99 Abs 2c Z 7 bis 10, sonst Abs 2 lit c oder Abs 3 lit a: Der Rahmen. Hat der Lenker niemanden behindert, kommt es darauf an, ob die Verhältnisse besonders gefährlich waren oder er besonders rücksichtslos war. `none`: Das ist offen.
    * @key p99/abs2c/z7
    * @key p99/abs2c/z8
    * @key p99/abs2c/z9
    * @key p99/abs2c/z10 -/
def rahmenAutobahn (v : Autobahnverstoss) (b : Behinderter) (besondersGefaehrlich : Wertung) : Option Rahmen :=
  let sonst := match besondersGefaehrlich with
    | .ja => some (Strafen.rahmenDerTat .abs2litC)
    | .nein => some (Strafen.rahmenDerTat .abs3litA)
    | .offen => none
  match b, v with
  | .niemand, _ => sonst
  | .strassenaufsicht, .keineRettungsgasse | .strassenaufsicht, .rettungsgasseBefahren => sonst
  | _, .pannenstreifen => some (rahmen .pannenstreifenMitBehinderung)
  | _, _ => some (rahmen .rettungsgasseMitBehinderung)

/-- Befund: Wer keine Rettungsgasse bildet und die Rettung aufhält, zahlt mindestens 72 Euro. Wurde niemand aufgehalten, gibt es keine Mindeststrafe, außer die Verhältnisse waren besonders gefährlich. -/
theorem stvo_folge :
    rahmenAutobahn .keineRettungsgasse .einsatzfahrzeug nein = some ⟨7200, 218000, 24, 1008⟩ ∧ rahmenAutobahn .keineRettungsgasse .niemand nein = some ⟨0, 72600, 0, 336⟩ ∧ rahmenAutobahn .rettungsgasseBefahren .pannendienst offen = some ⟨7200, 218000, 24, 1008⟩ ∧
    rahmenAutobahn .rettungsgasseBefahren .niemand ja = some ⟨3600, 218000, 24, 1008⟩ ∧ rahmenAutobahn .pannenstreifen .niemand offen = none ∧ rahmenAutobahn .pannenstreifen .strassenaufsicht nein = some ⟨7200, 218000, 24, 1008⟩ ∧
    rahmenAutobahn .keineRettungsgasse .strassenaufsicht nein = some ⟨0, 72600, 0, 336⟩ ∧ rahmenAutobahn .rettungsgasseBefahren .strassenaufsicht nein = some ⟨0, 72600, 0, 336⟩ ∧ rahmenAutobahn .pannenstreifen .strassendienst nein = some ⟨7200, 218000, 24, 1008⟩ := by
  decide

/-- § 99 Abs 2 lit e: Ist die Beschädigung eines Verkehrszeichens, das Straßenerhalter oder Behörde aufgestellt haben, nach dieser Bestimmung strafbar? Nicht bei einem Unfall, wenn Polizei oder Straßenerhalter ohne unnötigen Aufschub erfahren, wer es war. -/
def beschaedigungStrafbar (beiUnfall mitDatenGemeldet : Bool) (ohneAufschub : Wertung) : Wertung := nicht (und (ofBool (beiUnfall && mitDatenGemeldet)) ohneAufschub)

/-- Befund: Der Unfall allein entschuldigt nicht; es braucht die rasche Meldung mit den eigenen Daten. -/
theorem stvo_einrichtung :
    beschaedigungStrafbar true true ja = nein ∧ beschaedigungStrafbar true false ja = ja ∧ beschaedigungStrafbar false true ja = ja ∧ beschaedigungStrafbar true true nein = ja ∧ beschaedigungStrafbar true true offen = offen := by
  decide

/-- Wodurch jemand beeinträchtigt ist, der ein Fahrzeug in Betrieb nehmen will. -/
inductive Beeintraechtigung where
  | keine
  | alkohol
  | suchtgift
  deriving DecidableEq, Repr

/-- § 99 Abs 5: Ist der Versuch strafbar? Ja; außer ein Alkoholisierter will ein Fahrzeug in Betrieb nehmen und gibt es auf, auch wenn ihn erst jemand darauf aufmerksam macht. Läuft der Motor schon, ist die Tat vollendet und strafbar (VwGH 94/11/0409).
    * @key p99/abs5/satz1
    * @key p99/abs5/satz2 -/
def versuchStrafbar (b : Beeintraechtigung) (nurInbetriebnahme motorGestartet aufgegeben : Bool) : Wertung :=
  if nurInbetriebnahme && !motorGestartet && aufgegeben then
    match b with
    | .alkohol => nein
    | .suchtgift => offen
    | .keine => ja
  else ja

/-- Befund: Wer betrunken aufsperrt und sich vom Wirt abhalten lässt, bleibt straflos. Mit laufendem Motor ist es zu spät. -/
theorem stvo_versuch :
    versuchStrafbar .alkohol true false true = nein ∧ versuchStrafbar .alkohol true true true = ja ∧ versuchStrafbar .alkohol true false false = ja ∧ versuchStrafbar .suchtgift true false true = offen ∧ versuchStrafbar .keine true false true = ja ∧ versuchStrafbar .alkohol false false true = ja := by
  decide

/-- § 99 Abs 4a: Telefonieren am Rad ohne Freisprecheinrichtung, festgestellt bei einer Anhaltung: (Mindestbetrag, Höchstbetrag) in Cent.
    * @key p99/abs4a/satz1
    * @key p99/abs4a/satz2 -/
def radtelefon (zahltSofort : Bool) : Nat × Nat := if zahltSofort then (5000, 5000) else (0, 7200)

/-- Befund: 50 Euro an Ort und Stelle, sonst bis 72 Euro. -/
theorem stvo_radtelefon : radtelefon true = (5000, 5000) ∧ radtelefon false = (0, 7200) := by decide

/-- § 99 Abs 6, Abs 7 Satz 1: Steht der Bestrafung nach § 99 keiner dieser Gründe entgegen? Straffrei ist die Aufsichtsperson, die beim Kinderhelm ihre Pflicht verletzt (lit e; § 68 Abs 6, § 68a Abs 7). Die Ausschlüsse der lit a bis d prüft `Strafen.Abs6`. Strafbar sind Taten im Inland und auf einer österreichischen Grenzstelle, die im Ausland liegt.
    * @key p99/abs6/satz1
    * @key p99/abs6/lite
    * @key p99/abs7/satz1 -/
def keinAusschluss (nurHelmpflichtDerAufsicht imInland anOesterreichischerGrenzstelle : Bool) (litAbisD : Strafen.Abs6) : Wertung :=
  if nurHelmpflichtDerAufsicht || !(imInland || anOesterreichischerGrenzstelle) then nein else
    match litAbisD.ausschluss with
    | .greift _ => nein
    | .keiner => ja
    | .offen => offen

/-- Befund: Fährt das Kind ohne Helm, wird die Aufsichtsperson nicht nach der StVO bestraft. Auch eine gerichtlich strafbare Tat ist keine Verwaltungsübertretung. -/
theorem stvo_bestrafung :
    keinAusschluss true true false .alleNein = nein ∧ keinAusschluss false true false .alleNein = ja ∧ keinAusschluss false false true .alleNein = ja ∧ keinAusschluss false false false .alleNein = nein ∧
    keinAusschluss false true false { Strafen.Abs6.alleNein with gerichtlichStrafbar := ja } = nein ∧ keinAusschluss false true false { Strafen.Abs6.alleNein with gerichtlichStrafbar := offen } = offen := by
  decide

end AustrianLawLean.StVO.Strafkatalog

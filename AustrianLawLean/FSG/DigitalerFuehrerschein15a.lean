import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.FSG.Fuehrerscheinregister16
import AustrianLawLean.FSG.Stichtag

/-!
# Digitaler Führerschein (§ 15a FSG)

Reicht das Handy bei der Kontrolle? Wann ist man vom Mitführen befreit, welche Daten sieht man selbst und welche darf man Dritten zeigen?

Fassung: RIS, geltende Fassung am 27. Dezember 2026, CC BY 4.0. § 15a (`NOR40229710`) FSG, Gesetzesnummer `10012723`. Anwendbar erst, seit die Voraussetzungen für den Echtbetrieb vorliegen: Kundmachung BGBl. II Nr. 383/2022, ausgegeben am 18. Oktober 2022
(§ 43 Abs 29). Die Kundmachung nennt keinen früheren Tag; vor dem 18. Oktober 2022 ist die Antwort `offen`.

§ 15a Abs 1 FSG: „Der Inhaber eines E-ID (§§ 4 ff E-GovG), der über einen Scheckkartenführerschein verfügt und die für den digitalen Dokumentennachweis zur Verfügung gestellte Applikation nutzt und damit den Organen des öffentlichen Sicherheitsdienstes oder der Straßenaufsicht eine Kontrolle des Führerscheines über Dateneinsicht in das Führerscheinregister ermöglicht, ist von der Verpflichtung gemäß § 14 Abs. 1, den Führerschein mitzuführen auf Fahrten im Bundesgebiet befreit. Ist die Dateneinsicht aufgrund von Problemen des mobilen Gerätes der kontrollierten Person nicht möglich, so ist das wie ein Nichtmitführen des Führerscheines zu behandeln.“

§ 15a Abs 2 FSG: „Der in Abs. 1 genannte Inhaber eines E-ID ist berechtigt, im Führerscheinregister in folgende Daten seines aktuellen Führerscheines Einsicht zu nehmen: 1. § 16a Abs. 1 Z 1 lit. a bis c und f und 2. § 16a Abs. 1 Z 3 lit. a bis g.“

§ 15a Abs 3 FSG: „Der in Abs. 1 genannte Inhaber eines E-ID ist berechtigt, folgende Daten seines aktuellen Führerscheines aus dem Führerscheinregister einem Dritten, der die ebenfalls die genannte Funktion nutzt, zur Verfügung zu stellen: 1. § 16a Abs. 1 Z 1 lit. a bis c und f und 2. § 16a Abs. 1 Z 3 lit. a bis f sowie lit. g soweit es die Befristung betrifft.“

§ 15a Abs 4 FSG: „Für den Nachweis in vereinfachter Form gemäß § 4 Abs. 6 E-GovG für andere Zwecke als zum Nachweis der Lenkberechtigung können die Daten gemäß Abs. 3 für die Dauer von höchstens drei Monaten zum E-ID dieser Person gespeichert werden. Es ist in der Applikation ersichtlich zu machen, wann die Daten zuletzt aktualisiert wurden sowie klarzustellen, dass es sich nicht um einen Nachweis der Lenkberechtigung handelt.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Verwandte Bestimmungen

Die Pflicht, den Zulassungsschein mitzuführen, steht in § 102 KFG 1967; dieser Paragraf betrifft nur den Führerschein. Die allgemeine Mitführpflicht rechnet `FSG/Fuehrerschein13`.

## Rechtsprechung

Abgefragt am 27. 12. 2026: VwGH zur Norm „FSG 1997 §15a“ (0 Treffer in den Rechtssätzen), Suchworte ‚digitaler Führerschein‘ in den Entscheidungstexten beim VwGH (0 Treffer) und beim LVwG (13 Treffer, die ersten 10 nach ihren Normen durchgesehen, keiner zu § 15a); OGH zu „FSG §15a“ laut Paketvorbereitung 0 Treffer.

## Befunde

**Befund:** Die Befreiung vom Mitführen gilt nur in Österreich. Auf Fahrten im Ausland hilft § 15a nicht (`fsg_digital_befreit`, `fsg_digital_ohne_eid`, `fsg_digital_ohne_scheckkarte`, `fsg_digital_ohne_app`, `fsg_digital_nur_inland`).

**Befund:** Fällt das Handy der kontrollierten Person aus, ist das wie ein Nichtmitführen. Fällt das Netz oder das Register aus, sagt der Absatz nichts (`fsg_digital_stoerung`).

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* § 15a Abs 3 sagt ‚der die ebenfalls die genannte Funktion nutzt‘; das erste ‚die‘ ist zu viel. Der Fehler steht schon in BGBl. I Nr. 169/2020.

## Annahmen

Wer prüft, ist ein Organ des öffentlichen Sicherheitsdienstes oder der Straßenaufsicht.

## Nicht modelliert

* @nicht-modelliert 10012723/p15a/abs5: Zugänglichmachen der Daten an die Stammzahlenregisterbehörde, Aufgabe der Behörden.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 15a FSG (digitaler Führerschein) | `fsg_digital_befreit`, `fsg_digital_ohne_eid`, `fsg_digital_ohne_scheckkarte`, `fsg_digital_ohne_app`, `fsg_digital_nur_inland`, `fsg_digital_stoerung`, `fsg_digital_dritte`

set_option autoImplicit false

namespace AustrianLawLean.FSG.DigitalerFuehrerschein15a

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.FSG.Fuehrerscheinregister16 (Feld)

/-- Kann die Kontrolle die Daten ansehen? -/
inductive Dateneinsicht where
  | moeglich
  /-- Probleme des mobilen Gerätes der kontrollierten Person. -/
  | problemDesGeraets
  /-- Netz, Register oder sonst nicht beim Gerät. -/
  | andereStoerung
  deriving DecidableEq, Repr

/-- Die Kontrolle. -/
structure Kontrolle where
  eId : Bool
  scheckkartenfuehrerschein : Bool
  applikationGenutzt : Bool
  imBundesgebiet : Bool
  dateneinsicht : Dateneinsicht

/-- § 15a Abs 1: Ist der Lenker von der Mitführpflicht befreit? Nur mit E-ID, Scheckkartenführerschein, genutzter Applikation, möglicher Dateneinsicht und im Bundesgebiet. Ein Problem des eigenen Geräts zählt wie Nichtmitführen.

* @key 10012723/p15a/abs1/satz1
* @key 10012723/p15a/abs1/satz2 -/
def vomMitfuehrenBefreit (k : Kontrolle) (tag : Datum) : Wertung :=
  Stichtag.seit ⟨2022, 10, 18⟩ tag
    (if !(k.eId && k.scheckkartenfuehrerschein && k.applikationGenutzt && k.imBundesgebiet) then .nein
     else match k.dateneinsicht with
       | .moeglich => .ja
       | .problemDesGeraets => .nein
       | .andereStoerung => .offen)

/-- § 15a Abs 2: Darf der Inhaber dieses Feld seines aktuellen Führerscheins selbst einsehen? Z 1 lit a bis c und f, Z 3 lit a bis g.

* @key 10012723/p15a/abs2/satz1
* @key 10012723/p15a/abs2/z1
* @key 10012723/p15a/abs2/z2 -/
def eigeneEinsicht (f : Feld) : Bool :=
  (f.ziffer == "1" && ["a", "b", "c", "f"].contains f.lit) || (f.ziffer == "3" && ["a", "b", "c", "d", "e", "f", "g"].contains f.lit)

/-- Was darf man Dritten zeigen? -/
inductive Weitergabe where
  | ganz
  /-- Nur, soweit es die Befristung betrifft. -/
  | nurBefristung
  | nichtNachDieserStelle
  deriving DecidableEq, Repr

/-- § 15a Abs 3: Darf der Inhaber dieses Feld einem Dritten mit derselben Funktion zur Verfügung stellen? Von lit g nur die Befristung.

* @key 10012723/p15a/abs3/satz1
* @key 10012723/p15a/abs3/z1
* @key 10012723/p15a/abs3/z2 -/
def anDritte (f : Feld) : Weitergabe :=
  if f.ziffer == "1" && ["a", "b", "c", "f"].contains f.lit then .ganz
  else if f.ziffer == "3" && ["a", "b", "c", "d", "e", "f"].contains f.lit then .ganz
  else if f.ziffer == "3" && f.lit == "g" then .nurBefristung
  else .nichtNachDieserStelle

/-- § 15a Abs 4 Satz 1: Dürfen die Daten für den Nachweis in vereinfachter Form bis `loeschTag` gespeichert bleiben? Nur für andere Zwecke als den Nachweis der Lenkberechtigung und höchstens drei Monate.

* @key 10012723/p15a/abs4/satz1 -/
def speicherungZulaessig (zumNachweisDerLenkberechtigung : Bool) (gespeichertAm loeschTag : Datum) : Wertung :=
  Stichtag.seit ⟨2022, 10, 18⟩ gespeichertAm
    (if zumNachweisDerLenkberechtigung then .offen else if Datum.le loeschTag (gespeichertAm.plusMonate 3) then .ja else .nein)

/-- § 15a Abs 4 Satz 2: Die Applikation muss den Aktualisierungsstand zeigen und klarstellen, dass es kein Nachweis der Lenkberechtigung ist.

* @key 10012723/p15a/abs4/satz2 -/
def applikationKennzeichnungVollstaendig (aktualisierungSichtbar klarstellungKeinNachweis : Bool) : Bool := aktualisierungSichtbar && klarstellungKeinNachweis

/-- Mit E-ID, Scheckkartenführerschein, genutzter App, auf einer Fahrt im Bundesgebiet und bei möglicher Dateneinsicht: befreit. -/
theorem fsg_digital_befreit :
    vomMitfuehrenBefreit ⟨true, true, true, true, .moeglich⟩ ⟨2026, 12, 1⟩ = .ja := by
  decide

/-- Ohne E-ID nicht befreit. -/
theorem fsg_digital_ohne_eid :
    vomMitfuehrenBefreit ⟨false, true, true, true, .moeglich⟩ ⟨2026, 12, 1⟩ = .nein := by
  decide

/-- Ohne Scheckkartenführerschein nicht befreit. -/
theorem fsg_digital_ohne_scheckkarte :
    vomMitfuehrenBefreit ⟨true, false, true, true, .moeglich⟩ ⟨2026, 12, 1⟩ = .nein := by
  decide

/-- Ohne genutzte Applikation nicht befreit. -/
theorem fsg_digital_ohne_app :
    vomMitfuehrenBefreit ⟨true, true, false, true, .moeglich⟩ ⟨2026, 12, 1⟩ = .nein := by
  decide

/-- Außerhalb des Bundesgebiets nicht befreit. -/
theorem fsg_digital_nur_inland :
    vomMitfuehrenBefreit ⟨true, true, true, false, .moeglich⟩ ⟨2026, 12, 1⟩ = .nein := by
  decide

/-- Störungen: das eigene Gerät zählt wie Nichtmitführen, anderes ist offen; vor dem 18. Oktober 2022 offen. -/
theorem fsg_digital_stoerung :
    vomMitfuehrenBefreit ⟨true, true, true, true, .problemDesGeraets⟩ ⟨2026, 12, 1⟩ = .nein ∧
    vomMitfuehrenBefreit ⟨true, true, true, true, .andereStoerung⟩ ⟨2026, 12, 1⟩ = .offen ∧
    vomMitfuehrenBefreit ⟨true, true, true, true, .moeglich⟩ ⟨2022, 10, 18⟩ = .ja ∧
    vomMitfuehrenBefreit ⟨true, true, true, true, .moeglich⟩ ⟨2022, 10, 17⟩ = .offen := by
  decide

/-- Eigene Einsicht und Weitergabe an den Feldern der Tabelle: Dritte bekommen lit g nur zur Befristung, lit h und den Wohnsitz gar nicht. -/
theorem fsg_digital_dritte :
    (Fuehrerscheinregister16.felder.filter eigeneEinsicht).length = 11 ∧
    (Fuehrerscheinregister16.felder.filter fun f => anDritte f == .ganz).length = 10 ∧
    (Fuehrerscheinregister16.felder.filter fun f => anDritte f == .nurBefristung).map (fun f => (f.ziffer, f.lit)) = [("3", "g")] ∧
    (Fuehrerscheinregister16.felder.filter fun f => eigeneEinsicht f && anDritte f == .nichtNachDieserStelle) = [] ∧
    anDritte ⟨"3", "h", ""⟩ = .nichtNachDieserStelle ∧ anDritte ⟨"1", "i", ""⟩ = .nichtNachDieserStelle ∧ eigeneEinsicht ⟨"1", "d", ""⟩ = false := by
  decide +kernel

/-- Drei Monate: am letzten Tag zulässig, einen Tag später nicht. -/
theorem fsg_digital_speicherdauer :
    speicherungZulaessig false ⟨2026, 9, 1⟩ ⟨2026, 12, 1⟩ = .ja ∧ speicherungZulaessig false ⟨2026, 9, 1⟩ ⟨2026, 12, 2⟩ = .nein ∧
    speicherungZulaessig true ⟨2026, 9, 1⟩ ⟨2026, 9, 2⟩ = .offen ∧
    speicherungZulaessig false ⟨2022, 10, 17⟩ ⟨2022, 10, 18⟩ = .offen ∧ speicherungZulaessig false ⟨2022, 10, 18⟩ ⟨2022, 10, 19⟩ = .ja ∧
    applikationKennzeichnungVollstaendig true true = true ∧ applikationKennzeichnungVollstaendig true false = false ∧
    applikationKennzeichnungVollstaendig false true = false := by
  decide +kernel

end AustrianLawLean.FSG.DigitalerFuehrerschein15a

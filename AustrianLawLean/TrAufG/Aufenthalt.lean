import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fassungsstichtag

/-!
# Truppenaufenthaltsgesetz: Truppen, Gestattung des Aufenthalts, Kriegsmaterial, Ausschluss anderer Bundesgesetze (§§ 1 bis 3)

Keine Rechtsauskunft. Siehe README.

Bund, Gesetzesnummer 20001369 (TrAufG). Modelliert ist der am 1. Jänner 2027 geltende Wortlaut (Abruf 2026-12-31; Gesamttext). Die Stichtage (`stichtagPar…`) sind die Tage, ab denen der Wortlaut der aktuellen Dokumentnummer gilt; davor antwortet jede Funktion
mit `offen`, weil die früheren Fassungen nicht gelesen sind.

Dokumentnummern der aktuellen Fassungen: § 1 `NOR40018704` (seit 2001-07-01), § 2 `NOR40218252` (seit 2019-12-01), § 3 `NOR40155577`
(seit 2013-08-07).

## Modelliert

* § 1 Abs 1 (Truppe: ausländische Streitkräfte und ihr Personal, im Dienst auf österreichischem Hoheitsgebiet): `istTruppe`.
* § 2 Abs 1 und 2 (Ermächtigung des Bundesministers, Gestattung des Aufenthalts; Kriegsmaterial): `gestattenErgebnis`.
* § 2 Abs 1 Einvernehmen mit dem Bundesminister für Europa, Integration und Äußeres (Tatsache, `einvernehmen`).
* § 3 Abs 1 (Gesetze, die auf Aufenthalt und Material keine Anwendung finden, außer ein Übereinkommen nach § 4 sieht anderes vor): `ausgeschlossen`.
* § 3 Abs 2 (kraftfahrrechtliche Zulassungsvorschriften und Lkw-Fahrverbot nur, soweit sie für Bundesheerfahrzeuge gelten):
  `zulassungOderLkwFahrverbotAnwendbar`.
* § 1 Abs 2 (Aufenthalt umfasst Überqueren der Grenze, vorübergehenden Aufenthalt und Verlassen): `aufenthaltUmfasst`.

## Nicht modelliert

@nicht-modelliert 20001369/p2/abs3: Vorbehalt zugunsten des Luftfahrtrechts; ohne eigene Wirkung auf die Gestattung.
@nicht-modelliert 20001369/p2/abs4: „kann“ eine Aufforderung verbunden werden; Nebenbestimmung, keine Voraussetzung.
@nicht-modelliert 20001369/p2/abs5: Zustimmung zu Uniformen gilt mit der Gestattung als erteilt; keine Voraussetzung.
@nicht-modelliert 20001369/p2/abs6: Verständigung des Innenministers; keine Folge für die Gestattung.

* § 2 Abs 3 (luftfahrtrechtliche Vorschriften): ein Vorbehalt bei der Gestattung ohne eigene Wirkung auf das Ergebnis.
* § 2 Abs 4 (Aufforderung zu bestimmtem Verhalten) und § 2 Abs 5 (Zustimmung zum Tragen von Uniformen, gilt mit dem Gestatten als erteilt):
  Nebenbestimmungen der Gestattung, keine Voraussetzung.
* § 2 Abs 6 (Verständigung des Innenministers): eine Pflicht ohne Rechtsfolge für die Gestattung.
* § 4 (Stellung der Truppen; Übereinkommen BGBl. III Nr. 136/1998 und 135/1998 bleibt unberührt): Staatsvertrag. Die Ziffern 1 bis 18 nennen,
  was ein Übereinkommen enthalten kann (Ausweis, Meldepflicht, Waffen, Strafgerichtsbarkeit, Disziplin, Haftung, Steuern, Zoll). Sie sind keine
  unmittelbar geltenden Regeln für den Aufenthalt und fallen unter die Ausnahme für Staatsverträge. Ausdrücklich nennen Z 4
  (Meldepflicht nach dem Meldegesetz) und Z 5 (Waffen, Kriegsmaterial, Außenwirtschaft) Gegenstände des § 3 Abs 1; was ein
  Übereinkommen anderes vorsieht, ist die Eingabe `uebereinkommenAnders`.
* § 5 (diplomatischer Weg) und § 5a (Verarbeitung personenbezogener Daten): Verfahren und Befugnis ohne Rechtsfolge.
* § 6 (Verweisungen auf die jeweils geltende Fassung) und § 8 (Vollziehung): keine eigene Rechtsfolge.
* § 7 Abs 1 bis 4 (Inkrafttreten): die Stichtage stehen oben, die Übergangsbestimmungen sind nicht gerechnet.

## Geltungsbeginn

Jede Funktion mit einem Datum gibt `offen` vor dem Stichtag ihrer Vorschrift. Die Vorfassungen (2001, 2009, 2013, 2019) sind nicht gelesen.

## Rechtsprechung

Suche im RIS am 2027-01-01: „Truppenaufenthaltsgesetz“ ohne Rechtssatz (Justiz); die Suche bei VwGH, LVwG und VfGH findet unter dem Titel
keinen Rechtssatz. Die Lesarten sind damit nicht durch Rechtsprechung bestätigt.

## Befunde

* Kriegsmaterial, dessen Herstellung, Entwicklung oder Einsatz nach österreichischem Recht unzulässig ist, schließt die Gestattung aus, auch wenn
  die Gestattung sonst zulässig wäre (§ 2 Abs 2, `gestattenErgebnis`).
* Jeder Ausschluss des § 3 Abs 1 (Z 1 bis 8) steht unter dem Vorbehalt eines Übereinkommens nach § 4: Sieht es etwa vor, dass das
  Waffengesetz für mitgeführte Waffen gilt, gilt es. Ohne ein solches Übereinkommen schließt das Gesetz selbst aus.

## Lesarten

* Die Zwecke des § 2 Abs 1 Z 1 bis 8 sind Beispiele („insbesondere“); sie sind keine Voraussetzung der Ermächtigung.
* `ja` in `gestattenErgebnis` heißt nur, dass der Bundesminister gestatten darf (Befugnis); ob er gestattet, ist eine Verwaltungsentscheidung,
  die das Modell nicht trifft.
* Ein Gesetz, das § 3 Abs 1 nicht nennt, fällt nicht unter den Ausschluss: `offen`, weil der Text dazu schweigt.
* Das Truppenstatut der Partnerschaft für den Frieden (BGBl. III Nr. 136/1998) gilt nach § 4 unberührt. Ob es ein Übereinkommen nach § 4 im Sinne des § 3 Abs 1 ist, entscheidet das Modell nicht; die Eingabe `uebereinkommenAnders` setzt der Anwender.

## Zitate

* § 2 Abs 2 (Ausschnitt): „Der Aufenthalt von Truppen ist nicht zu gestatten, wenn diese Kriegsmaterial mit sich führen“.
* § 3 Abs 1 (Ausschnitt): „finden auf den Aufenthalt von Truppen und auf das von diesen mitgeführte Material keine Anwendung“.
* § 3 Abs 1 (Ausschnitt): „Soweit in Übereinkommen gemäß § 4 nicht anderes vorgesehen ist“.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1 bis 3 TrAufG (Truppe, Gestattung und Kriegsmaterial, Ausschluss anderer Bundesgesetze) | `trauf_kriegsmaterial_nie_gestattet`, `trauf_abkommen_hebt_ausschluss_auf`, `trauf_nicht_genannt_offen`

set_option autoImplicit false

namespace AustrianLawLean.TrAufG

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (ofBool)
open AustrianLawLean.Grundlagen.Fassungsstichtag (seit)

/-! ## Fassungsstichtage -/

/-- § 1 (`NOR40018704`), Inkrafttreten des Gesetzes am 1. Juli 2001. -/
def stichtagPar1 : Datum := ⟨2001, 7, 1⟩

/-- § 2 (`NOR40218252`), seit 1. Dezember 2019. -/
def stichtagPar2 : Datum := ⟨2019, 12, 1⟩

/-- § 3 (`NOR40155577`), seit 7. August 2013. -/
def stichtagPar3 : Datum := ⟨2013, 8, 7⟩

/-! ## § 1: Truppe -/

/-- § 1 Abs 1: Truppen sind Einheiten und Verbände ausländischer Land-, See- und Luftstreitkräfte sowie diesen angehörendes militärisches und ziviles
    Personal, soweit es sich im Zusammenhang mit der Ausübung seines Dienstes auf österreichischem Hoheitsgebiet aufhält. Beide Eingaben sind
    Tatsachen.

    @key 20001369/p1/abs1 -/
def istTruppe (auslaendischeStreitkraft imDienstInOesterreich : Bool) (tag : Datum) : Wertung :=
  seit stichtagPar1 tag (ofBool (auslaendischeStreitkraft && imDienstInOesterreich))

/-- Was mit der Truppe an der Grenze geschieht. -/
inductive Vorgang where
  /-- Überqueren der Grenze zu österreichischem Hoheitsgebiet. -/
  | ueberqueren
  /-- Vorübergehender Aufenthalt. -/
  | voruebergehenderAufenthalt
  /-- Verlassen von österreichischem Hoheitsgebiet. -/
  | verlassen
  /-- Ein Vorgang, den § 1 Abs 2 nicht nennt (etwa eine dauerhafte Stationierung). -/
  | anderer
  deriving DecidableEq, Repr

/-- § 1 Abs 2: „Der Aufenthalt umfasst das Überqueren der Grenze zu, den vorübergehenden Aufenthalt in und das Verlassen von österreichischem
    Hoheitsgebiet.“ Für einen dort nicht genannten Vorgang sagt der Text nichts: `offen`.

    @key 20001369/p1/abs2 -/
def aufenthaltUmfasst (v : Vorgang) (tag : Datum) : Wertung :=
  seit stichtagPar1 tag (match v with
    | .anderer => .offen
    | _ => .ja)

example : aufenthaltUmfasst .ueberqueren ⟨2027, 1, 1⟩ = .ja := by decide

example : aufenthaltUmfasst .voruebergehenderAufenthalt ⟨2027, 1, 1⟩ = .ja := by decide

example : aufenthaltUmfasst .verlassen ⟨2027, 1, 1⟩ = .ja := by decide

example : aufenthaltUmfasst .anderer ⟨2027, 1, 1⟩ = .offen := by decide

example : aufenthaltUmfasst .ueberqueren ⟨2001, 6, 30⟩ = .offen := by decide

/-! ## § 2 und § 3: Gestattung, Kriegsmaterial, Ausschluss anderer Gesetze -/

/-- `entgegen` fasst die beiden Hindernisse des § 2 Abs 1 (völkerrechtliche Verpflichtungen oder überwiegende außenpolitische Interessen)
    zu einer Wertung zusammen; ein fehlendes Einvernehmen ergibt `nein`.

    § 2 Abs 1 und 2: der Bundesminister für Landesverteidigung „ist … ermächtigt“, im Einvernehmen mit dem Bundesminister für Europa, Integration
    und Äußeres den Aufenthalt von Truppen zu gestatten (`einvernehmen`, Tatsache), „soweit nicht“
    völkerrechtliche Verpflichtungen oder überwiegende außenpolitische Interessen entgegenstehen (`entgegen`, Wertung ohne Voreinstellung).
    Nicht zu gestatten ist der Aufenthalt, wenn die Truppe Kriegsmaterial mit sich führt, dessen Entwicklung, Herstellung oder Einsatz nach
    österreichischem Recht unzulässig ist (`kriegsmaterialUnzulaessig`, Wertung ohne Voreinstellung).
    Ergebnis: das Kriegsmaterial schließt schon fest aus (`nein`); danach schließt eine feststehende entgegenstehende Verpflichtung aus;
    sonst ist offen, was offen ist; sonst besteht die Befugnis (`ja`).

    @key 20001369/p2/abs1
    @key 20001369/p2/abs2 -/
def gestattenErgebnis (entgegen kriegsmaterialUnzulaessig einvernehmen : Wertung) (tag : Datum) : Wertung :=
  seit stichtagPar2 tag (match kriegsmaterialUnzulaessig, entgegen, einvernehmen with
    | .ja, _, _ => .nein
    | _, .ja, _ => .nein
    | _, _, .nein => .nein
    | .offen, _, _ => .offen
    | _, .offen, _ => .offen
    | _, _, .offen => .offen
    | .nein, .nein, .ja => .ja)

/-- Die Gesetze, die § 3 Abs 1 in Z 1 bis 8 nennt, und ein Gesetz, das er nicht nennt. -/
inductive Gesetz where
  /-- Z 1: Fremdenpolizeigesetz 2005. -/
  | fpg
  /-- Z 2: Grenzkontrollgesetz. -/
  | grekog
  /-- Z 3: Meldegesetz 1991. -/
  | meldeG
  /-- Z 4: Sprengmittelgesetz 2010. -/
  | sprG
  /-- Z 5: Pyrotechnikgesetz 2010. -/
  | pyroTG
  /-- Z 6: Außenwirtschaftsgesetz 2011. -/
  | aussWG
  /-- Z 7: Waffengesetz 1996 (Waffen, Munition, mitgeführte Waffen nach § 4 Z 5). -/
  | waffG
  /-- Z 8: Kriegsmaterialgesetz. -/
  | kmg
  /-- Ein Gesetz, das § 3 Abs 1 nicht nennt. -/
  | anderes
  deriving DecidableEq, Repr

/-- § 3 Abs 1: auf den Aufenthalt von Truppen und das mitgeführte Material finden die genannten Gesetze „keine Anwendung“, „soweit in
    Übereinkommen gemäß § 4 nicht anderes vorgesehen ist“. `uebereinkommenAnders` ist die Wertung, ob ein solches Übereinkommen für dieses
    Gesetz etwas anderes vorsieht (ja: das Gesetz gilt; nein: es bleibt ausgeschlossen). Ein nicht genanntes Gesetz schweigt: `offen`, nie `nein`.

    @key 20001369/p3/abs1 -/
def ausgeschlossen (g : Gesetz) (uebereinkommenAnders : Wertung) (tag : Datum) : Wertung :=
  seit stichtagPar3 tag (match g with
    | .anderes => .offen
    | _ => match uebereinkommenAnders with
      | .ja => .nein
      | .nein => .ja
      | .offen => .offen)

/-- § 3 Abs 2: kraftfahrrechtliche Zulassungsvorschriften und das Lkw-Fahrverbot gelten für Truppen „nur insoweit“, als sie auch für Fahrzeuge
    des Bundesheeres gelten. Eingabe: die Tatsache, dass die Vorschrift für Bundesheerfahrzeuge gilt.

    @key 20001369/p3/abs2 -/
def zulassungOderLkwFahrverbotAnwendbar (auchFuerBundesheer : Bool) (tag : Datum) : Wertung :=
  seit stichtagPar3 tag (ofBool auchFuerBundesheer)

/-! ## Beispiele und Sätze -/

/-- Kriegsmaterial, dessen Herstellung nach österreichischem Recht unzulässig ist, schließt die Gestattung aus, wie auch immer die
    völkerrechtliche Lage ist. -/
theorem trauf_kriegsmaterial_nie_gestattet (e u : Wertung) :
    gestattenErgebnis e .ja u ⟨2027, 1, 1⟩ = .nein := by
  cases e <;> cases u <;> decide

/-- Ausgewiesen (entfaltet die Definition): Ein Übereinkommen, das für ein genanntes Gesetz etwas anderes vorsieht, hebt den Ausschluss auf. -/
theorem trauf_abkommen_hebt_ausschluss_auf (g : Gesetz) (h : g ≠ .anderes) :
    ausgeschlossen g .ja ⟨2027, 1, 1⟩ = .nein := by
  cases g <;> first | exact absurd rfl h | decide

/-- Ausgewiesen (entfaltet die Definition): Ein Gesetz, das § 3 Abs 1 nicht nennt, ist nicht schon deshalb ausgeschlossen oder anwendbar: der Text schweigt. -/
theorem trauf_nicht_genannt_offen (u : Wertung) :
    ausgeschlossen .anderes u ⟨2027, 1, 1⟩ = .offen := by
  cases u <;> decide

-- Ohne ein Übereinkommen, das Waffen einbezieht, ist das Waffengesetz für die Truppe ausgeschlossen; mit einem solchen Übereinkommen gilt es.
example : ausgeschlossen .waffG .nein ⟨2027, 1, 1⟩ = .ja := by decide

example : ausgeschlossen .waffG .ja ⟨2027, 1, 1⟩ = .nein := by decide

-- Gestattung: die Befugnis besteht, wenn nichts entgegensteht, kein unzulässiges Kriegsmaterial mitgeführt wird und das Einvernehmen da ist.
example : gestattenErgebnis .nein .nein .ja ⟨2027, 1, 1⟩ = .ja := by decide

example : gestattenErgebnis .nein .nein .nein ⟨2027, 1, 1⟩ = .nein := by decide

example : gestattenErgebnis .offen .nein .ja ⟨2027, 1, 1⟩ = .offen := by decide

example : zulassungOderLkwFahrverbotAnwendbar false ⟨2027, 1, 1⟩ = .nein := by decide

example : istTruppe true true ⟨2027, 1, 1⟩ = .ja := by decide

example : istTruppe true false ⟨2027, 1, 1⟩ = .nein := by decide

/-- Seit 2001 gerechnet: eine Überquerung 2010 fällt darunter, 2000 ist offen. -/
theorem trauf_aufenthalt_seit_2001 :
    aufenthaltUmfasst .ueberqueren ⟨2010, 1, 1⟩ = .ja ∧ aufenthaltUmfasst .ueberqueren ⟨2000, 1, 1⟩ = .offen := by
  decide

end AustrianLawLean.TrAufG

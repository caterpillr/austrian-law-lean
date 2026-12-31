import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Salzburger Heizungsanlagen-Verordnung 2010: Überprüfungen und Mängelbehebung (§§ 24 bis 27, 29, 30)

Fassung: RIS, Gesamtfassung am 29. Dezember 2026 (Gesetzesnummer 20000675). § 24 (`LSB40022980`) und § 25 (`LSB40022981`) gelten seit 10. Oktober 2019,
§ 26 (`LSB40025023`) seit 1. Juli 2021, § 27 (`LSB40017452`) seit 15. Juli 2015, § 29 (`LSB40022789`) seit 15. August 2019, § 30 (`LSB40016411`) seit
1. September 2014, § 38 (`LSB40024005`) seit 1. Juni 2020.

Zitate (wörtlich, gekürzt mit […]):
* **§ 24 Abs 1 Z 1** (`LSB40022980`): „Anlagen kleiner 1 MW Brennstoffwärmeleistung, die nur als Ausfallreserve dienen und nicht mehr als 250 Stunden pro Jahr betrieben werden (Betriebsstunden der Verbrennungseinrichtung); diese sind alle zwei Jahre hinsichtlich der tatsächlichen Nutzung, des technischen Zustandes und einer möglichen technischen Änderung zu überprüfen“.
* **§ 24 Abs 3** (`LSB40022980`): „Sie können – ohne Wirkung für den Zeitpunkt der nächsten wiederkehrenden Überprüfung – auch bis zu drei Monate vor und drei Monate nach dem Kalendermonat des Stichtages vorgenommen werden (Überprüfungszeitraum).“ und „Eine einmalige Verlegung des Stichtages durch die Überwachungsstelle ist zulässig, soweit dies im Einvernehmen mit den Verfügungsberechtigten der Anlage erfolgt und der Stichtag um nicht mehr als zwölf Monate vorverlegt oder drei Monate hinausgeschoben wird.“
* **§ 24 Abs 4** (`LSB40022980`): „soweit ihr der oder die Verfügungsberechtigte der Anlage nicht spätestens zu Beginn des jeweiligen Überprüfungszeitraumes (Abs 3) schriftlich mitteilt, dass eine andere prüfberechtigte Person die Überprüfung vornehmen wird.“
* **§ 25 Abs 1 Z 1** (`LSB40022981`): „bei Gasfeuerungsanlagen für Erdgas mit einer Nennwärmeleistung unter 26 kW, ausgenommen raumluftabhängige Gasgeräte ohne mechanische Abgasanlage“.
* **§ 26 Abs 1 Z 2** (`LSB40025023`): „alle drei Jahre: für Feuerungsanlagen und Blockheizkraftwerke mit einer Brennstoffwärmeleistung von mindestens 1 MW bis höchstens 20 MW“.
* **§ 27 Abs 2** (`LSB40017452`): „Die außerordentliche Überprüfung hat im Fall des Abs. 1 Z 1 innerhalb von vier Wochen nach der Änderung, im Fall des Abs. 1 Z 2 unverzüglich zu erfolgen.“
* **§ 29 Abs 3** (`LSB40022789`): „ist die Feuerungsanlage innerhalb von längstens acht Wochen ab dem Zeitpunkt der Feststellung dieses Mangels zu sanieren.“ Z 2: „wenn für die Sanierung die Anlage ganz oder ein wesentlicher Bauteil davon erneuert werden muss und die Emissionsgrenzwerte um nicht mehr als 100 % und die Abgasverluste um nicht mehr als 20 % überschritten werden.“
* **§ 29 Abs 4a** (`LSB40022789`): „Abweichend von den Bestimmungen der Abs 3 und 4 sind bei Blockheizkraftwerken und Feuerungsanlagen ab 100 kW Brennstoffwärmeleistung die erforderlichen Maßnahmen so rasch zu setzen, dass die Emissionsgrenzwerte ohne vermeidbare Verzögerungen wieder eingehalten werden.“
* **§ 30 Abs 3** (`LSB40016411`): „Bei fruchtlosem Ablauf der Frist zur Behebung von Mängeln gemäß § 29 Abs 3 ist die Stilllegung der Anlage aufzutragen“.
* **§ 38 Abs 3 Z 1** (`LSB40024005`): „Stichjahr für die wiederkehrenden Überprüfungen gemäß den §§ 25 und 26 ist das Kalenderjahr der letztmaligen Überprüfung vor Inkrafttreten dieser Verordnung.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Funktionen mit einem Tag (Inbetriebnahme, Überprüfung, Feststellung des Mangels) antworten vor dem Beginn der hier modellierten Fassung mit `offen` (ältere Fassungen sind nicht gelesen);
die übrigen (Intervalle, `altanlageFaellig`, `messungEntfaellt`, `stilllegungWegenFristablauf`) geben nur die heutige Fassung wieder. Für Feuerungsanlagen, die vor dem 1. Juli 2010 errichtet wurden, richtet sich die wiederkehrende Überprüfung nach dem Stichjahr des § 38 Abs 3 Z 1
(`altanlageFaellig`), nicht nach dem Jahrestag der Inbetriebnahme.

`einfachIntervall`, `umfassendIntervall` und `wiederkehrend` setzen voraus, dass die Anlage nicht nach § 24 Abs 1 ausgenommen ist (zuerst `pflichtAbs1` fragen).

## Fristen

Die Fristen sind Pflichten des Betreibers aus der Verordnung, keine Verfahrensfristen vor einer Behörde; das COVID-19-Verwaltungsrechtliche Begleitgesetz ist nicht angewandt.
Ob das Ende auf einem Samstag, Sonntag, Feiertag, Karfreitag oder 24. Dezember auf den nächsten Werktag rückt (§ 903 ABGB, § 33 Abs 2 AVG, Art 5 Europäisches Fristenübereinkommen), ordnet die Verordnung nicht an: am rechnerischen Tag
`ja`, bis zum nächsten Werktag `offen`, danach `nein` (`fristgerecht`).

## Rechtsprechung

Am 30. Dezember 2026 abgefragt: `ris.py judikatur "Heizungsanlagen-Verordnung" --gericht Lvwg` (0 Treffer) und `ris.py judikatur --suchworte "Heizungsanlage Überprüfung Salzburg Mängelbehebung Rauchfangkehrer" --gericht Lvwg --entscheidungstexte` (0 Treffer). Dieses Modul trifft keine Rechtsprechungsaussage.

## Befunde

* **Ab 100 kW Brennstoffwärmeleistung gibt es bei Emissionsüberschreitungen keine Höchstfrist zur Sanierung.** Die acht Wochen des § 29 Abs 3 und die Verlängerungen gelten dann nicht; die Maßnahmen sind so rasch zu setzen, dass die
  Grenzwerte ohne vermeidbare Verzögerungen wieder eingehalten werden (`ab_100kw_keine_hoechstfrist`). Für Blockheizkraftwerke unter 100 kW bleibt offen, ob Abs 4a auch sie erfasst.
* **Die Verlängerung auf drei Jahre hängt an zwei Grenzen.** Sie verlangt den Tausch der Anlage oder eines wesentlichen Bauteils, Emissionen höchstens 100 % und Abgasverluste höchstens 20 % über dem Grenzwert. Ob „um
  nicht mehr als 20 %“ anteilig (bezogen auf den Grenzwert) oder in Prozentpunkten zu rechnen ist, sagt der Wortlaut nicht; wo die Lesarten auseinandergehen, ist die Antwort offen (`abgasverlust_lesarten_offen`).
* **Das Überprüfungsfenster ist ein Zeitraum von sieben ganzen Kalendermonaten** (drei vor, der Monat des Stichtags, drei danach); eine frühere oder spätere Überprüfung verschiebt den nächsten Termin nicht (`naechsterStichtag`, `imZeitraum_fenster`).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* § 29 Abs 4a nennt nur Emissionsgrenzwerte; ist ab 100 kW nur der Abgasverlust überschritten, bleibt die Frist offen.

* Der Abgasverlust in § 29 Abs 3 Z 2 (anteilig oder Prozentpunkte), siehe oben.
* § 25 Abs 1 Z 2 (unter 50 kW, zweijährlich) und Z 3 (raumluftabhängige Gasgeräte ohne mechanische Abgasanlage, jährlich) treffen beide auf ein kleines solches Gerät zu; das Modell nimmt die
  besondere Regel (jährlich), so wie Z 1 diese Geräte ausdrücklich ausnimmt (Lesart).
* „Blockheizkraftwerken und Feuerungsanlagen ab 100 kW“ (§ 29 Abs 4a): ob die Leistungsschwelle auch für Blockheizkraftwerke gilt, ist offen.
* Eine Anlage, die zugleich nur Ausfallreserve (Z 1) und in isolierter Lage (Z 2) ist: die zweijährliche Kontrolle der Z 1 gegen die Ausnahme der Z 2 (ebenso gegen Z 3 oder Z 4); offen.

## Nicht modelliert

* Der Anwendungsbereich (§ 1 Abs 2: nur Anlagen zur Raumheizung oder Warmwasserbereitung) wird vorausgesetzt.

* § 24 Abs 2 (Inhalt der erstmaligen und wiederkehrenden Kontrolle), Abs 4 Satz 3 (Verständigung und Vermeidung der Heizperiode).
* § 25 Abs 2 und 3, § 26 Abs 2 bis 4, § 26a (Messverfahren, Beurteilungswert, kontinuierliche Überwachung), Anlage 2.
* Der Umfang der außerordentlichen Überprüfung.
* § 29 Abs 1 und 2 (Bekanntgabe, Meldung an die Landesregierung) und die vom Prüforgan festgesetzte angemessene Frist des Abs 4 (Wertung).
* § 30 Abs 1 (Brennstofflager) und die Stilllegung von Kleinfeuerungsanlagen bei Grenzwerten des 2. Abschnitts (Satz 2 zweiter Fall), Abs 4 (Entsorgungsauftrag).
* §§ 31 und 33 (Prüfberechtigte, Qualitätssicherung), §§ 34 bis 37; die Grenzwerte der §§ 18 bis 20a (`SbgHeizV.Grenzwerte`); Strafen (nicht in dieser Verordnung).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 24 bis 27, 29, 30 Salzburger HeizV 2010 | `ab_100kw_keine_hoechstfrist`, `imZeitraum_fenster`, `umfassend_ab_1mw`

namespace AustrianLawLean.SbgHeizV.Ueberpruefungen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-! ## Fristen und Stichtage -/

/-- Eine Frist, die am Tag `ende` rechnerisch abläuft: erfolgt die Handlung bis dahin, `ja`; bis zum nächsten Werktag (Verschiebung nicht angeordnet), `offen`; danach `nein`. -/
def fristgerecht (ende handlung : Datum) : Wertung :=
  if ende.jahr < 2000 ∨ handlung.jahr < 2000 then .offen
  else if handlung.toTag ≤ ende.toTag then .ja
  else if handlung.toTag ≤ (Fristende.fristendeAvg33 ende).toTag then .offen
  else .nein

/-- Das Ende einer Frist von vier Wochen nach `ereignis` (§ 25 Abs 1, § 26 Abs 1 Z 1, § 27 Abs 2, § 29 Abs 5). -/
def vierWochenNach (ereignis : Datum) : Datum := ereignis.plusTage 28

/-- Beginn der jeweils modellierten Fassung: § 24 und § 25. -/
def ab2425 : Datum := ⟨2019, 10, 10⟩
/-- § 26. -/
def ab26 : Datum := ⟨2021, 7, 1⟩
/-- § 27. -/
def ab27 : Datum := ⟨2015, 7, 15⟩
/-- § 29. -/
def ab29 : Datum := ⟨2019, 8, 15⟩
/-- § 30. -/
def ab30 : Datum := ⟨2014, 9, 1⟩

/-! ## Ausnahmen von der wiederkehrenden Überprüfung (§ 24 Abs 1) -/

/-- Die Eingaben zu § 24 Abs 1. `bwlW` ist die Brennstoffwärmeleistung in Watt. -/
structure Ausnahmelage where
  /-- Brennstoffwärmeleistung in Watt. -/
  bwlW : Nat
  /-- Die Anlage dient nur als Ausfallreserve. -/
  nurAusfallreserve : Bool
  /-- Betriebsstunden der Verbrennungseinrichtung pro Jahr. -/
  stundenProJahr : Nat
  /-- Das Objekt ist an keine öffentliche Stromversorgung angeschlossen. -/
  keinStromanschluss : Bool
  /-- Ein Anschluss wäre nur mit unverhältnismäßig hohem Aufwand möglich. -/
  anschlussUnverhaeltnismaessig : Wertung
  /-- Einzelraumheizgerät. -/
  einzelraum : Bool
  /-- Warmwasserbereiter. -/
  warmwasser : Bool

/-- Welche Pflicht bleibt. -/
inductive Pflicht where
  /-- Erstmalige und wiederkehrende Überprüfung nach §§ 25, 26. -/
  | wiederkehrend
  /-- § 24 Abs 1 Z 1: nur alle zwei Jahre Nutzung, Zustand und Änderung prüfen. -/
  | nutzungskontrolleZweiJahre
  /-- Von der Überprüfung ausgenommen. -/
  | ausgenommen
  | offen
  deriving DecidableEq, Repr

/-- § 24 Abs 1 Z 1: Ausfallreserve unter 1 MW, nicht mehr als 250 Stunden pro Jahr. -/
def reserveFall (a : Ausnahmelage) : Bool :=
  a.nurAusfallreserve && decide (a.bwlW < 1000000) && decide (a.stundenProJahr ≤ 250)

/-- § 24 Abs 1: welche Pflicht zur Überprüfung besteht.

@key 20000675/p24/abs1 -/
def pflichtAbs1 (a : Ausnahmelage) (stichtag : Datum) : Pflicht :=
  if Datum.lt stichtag ab2425 then .offen else
  let isoliert : Wertung := if a.keinStromanschluss then a.anschlussUnverhaeltnismaessig else .nein
  let sonst := a.einzelraum || a.warmwasser
  if reserveFall a then
    if sonst || isoliert != .nein then .offen else .nutzungskontrolleZweiJahre
  else if sonst then .ausgenommen
  else match isoliert with
    | .ja => .ausgenommen
    | .offen => .offen
    | .nein => .wiederkehrend

/-- § 24 Abs 1 Z 5: entfällt nur die Messung nach § 25 Abs 2, weil eine Messöffnung in einer bestehenden Anlage nur mit unverhältnismäßig großem Aufwand eingebaut werden kann.

@key 20000675/p24/abs1/z5 -/
def messungEntfaellt (bestehend : Bool) (aufwandUnverhaeltnismaessig : Wertung) : Wertung :=
  if bestehend then aufwandUnverhaeltnismaessig else .nein

/-- Die Grenze der Z 1 ist auf beiden Seiten scharf: 250 Stunden und knapp unter 1 MW sind erfasst, 251 Stunden oder genau 1 MW nicht. -/
theorem reserve_grenzen :
    reserveFall ⟨999999, true, 250, false, .nein, false, false⟩ = true ∧
    reserveFall ⟨999999, true, 251, false, .nein, false, false⟩ = false ∧
    reserveFall ⟨1000000, true, 250, false, .nein, false, false⟩ = false := by
  decide

/-- Jeder Ausgang von § 24 Abs 1 kommt vor. -/
example : pflichtAbs1 ⟨50000, false, 2000, false, .nein, false, false⟩ ⟨2026, 3, 1⟩ = .wiederkehrend := by decide
example : pflichtAbs1 ⟨50000, true, 100, false, .nein, false, false⟩ ⟨2026, 3, 1⟩ = .nutzungskontrolleZweiJahre := by decide
example : pflichtAbs1 ⟨20000, false, 2000, false, .nein, true, false⟩ ⟨2026, 3, 1⟩ = .ausgenommen := by decide
example : pflichtAbs1 ⟨20000, false, 2000, true, .ja, false, false⟩ ⟨2026, 3, 1⟩ = .ausgenommen := by decide
example : pflichtAbs1 ⟨20000, false, 2000, true, .offen, false, false⟩ ⟨2026, 3, 1⟩ = .offen := by decide
example : pflichtAbs1 ⟨50000, false, 2000, false, .nein, false, false⟩ ⟨2019, 10, 9⟩ = .offen := by decide

/-! ## Überprüfungszeitraum, nächster Stichtag, Verlegung (§ 24 Abs 3) -/

/-- Laufende Nummer des Kalendermonats. -/
def monatsIndex (d : Datum) : Nat := 12 * d.jahr + (d.monat - 1)

/-- § 24 Abs 3 Satz 1: Die wiederkehrende Überprüfung fällt im Jahr `jahr` auf den Jahrestag der erstmaligen Inbetriebnahme. Ob sie in diesem Jahr überhaupt fällig ist, sagen die Intervalle der §§ 25 und 26; für Altanlagen gilt § 38 Abs 3 Z 1.

@key 20000675/p24/abs3/satz1 -/
def stichtagImJahr (erstInbetriebnahme : Datum) (jahr : Nat) : Datum :=
  erstInbetriebnahme.plusJahre (jahr - erstInbetriebnahme.jahr)

theorem stichtag_jahrestag :
    stichtagImJahr ⟨2024, 3, 15⟩ 2027 = ⟨2027, 3, 15⟩ := by
  decide

/-- § 24 Abs 3 Satz 2: Liegt der Tag `pruefung` im Überprüfungszeitraum (drei Kalendermonate vor bis drei Kalendermonate nach dem Monat des Stichtages)?

@key 20000675/p24/abs3/satz2 -/
def imZeitraum (stichtagUeberpruefung pruefung : Datum) : Bool :=
  decide (monatsIndex stichtagUeberpruefung ≤ monatsIndex pruefung + 3) &&
  decide (monatsIndex pruefung ≤ monatsIndex stichtagUeberpruefung + 3)

/-- Der Zeitraum ist genau das Fenster von sieben ganzen Kalendermonaten rund um den Monat des Stichtages. -/
theorem imZeitraum_fenster (s p : Datum) :
    imZeitraum s p = true ↔ monatsIndex s - 3 ≤ monatsIndex p ∧ monatsIndex p ≤ monatsIndex s + 3 := by
  simp only [imZeitraum, Bool.and_eq_true, decide_eq_true_eq]
  omega

/-- Beispiel zum Fenster: Stichtag 15. März 2027, Prüfung ab 1. Dezember 2026 bis 30. Juni 2027. -/
example : imZeitraum ⟨2027, 3, 15⟩ ⟨2026, 12, 1⟩ = true ∧ imZeitraum ⟨2027, 3, 15⟩ ⟨2027, 6, 30⟩ = true ∧
    imZeitraum ⟨2027, 3, 15⟩ ⟨2026, 11, 30⟩ = false ∧ imZeitraum ⟨2027, 3, 15⟩ ⟨2027, 7, 1⟩ = false := by decide

/-- § 24 Abs 3 Satz 2 („ohne Wirkung für den Zeitpunkt der nächsten“): Der nächste Stichtag folgt aus dem Stichtag und dem Intervall in Jahren, nie aus dem Tag der Überprüfung. -/
def naechsterStichtag (stichtagUeberpruefung : Datum) (jahre : Nat) : Datum :=
  stichtagUeberpruefung.plusJahre jahre

/-- § 24 Abs 3 Satz 3: notwendige Bedingungen der einmaligen Verlegung des Stichtages durch die Überwachungsstelle (`false`: unzulässig; `true`: diese Bestimmung steht nicht im Weg).

@key 20000675/p24/abs3/satz3 -/
def verlegungSteht (alt neu : Datum) (schonVerlegt einvernehmen : Bool) : Bool :=
  !schonVerlegt && einvernehmen &&
  Datum.le alt (neu.plusMonate 12) && Datum.le neu (alt.plusMonate 3)

/-- Zwölf Monate vor und drei Monate nach dem alten Stichtag sind die Grenzen. -/
theorem verlegung_grenzen :
    verlegungSteht ⟨2027, 5, 10⟩ ⟨2026, 5, 10⟩ false true = true ∧
    verlegungSteht ⟨2027, 5, 10⟩ ⟨2026, 5, 9⟩ false true = false ∧
    verlegungSteht ⟨2027, 5, 10⟩ ⟨2027, 8, 10⟩ false true = true ∧
    verlegungSteht ⟨2027, 5, 10⟩ ⟨2027, 8, 11⟩ false true = false ∧
    verlegungSteht ⟨2027, 5, 10⟩ ⟨2027, 6, 1⟩ true true = false ∧
    verlegungSteht ⟨2027, 5, 10⟩ ⟨2027, 6, 1⟩ false false = false := by
  decide

/-- Wer die wiederkehrende einfache Überprüfung durchführt. -/
inductive Pruefer where
  | ueberwachungsstelle
  | anderePerson
  /-- § 24 Abs 5: keine rechtzeitige Mitteilung, aber schon von einer anderen prüfberechtigten Person überprüft: die Pflicht der Überwachungsstelle entfällt. -/
  | pflichtEntfallen
  | offen
  deriving DecidableEq, Repr

/-- § 24 Abs 4 Satz 1: Die über die Anlage Verfügungsberechtigten haben die Überprüfungen zu veranlassen und sich dabei eines Fachunternehmens oder einer Fachperson nach § 31 zu bedienen. `veranlasst`: sie haben sie veranlasst; `fachkraft`: eine Stelle nach § 31 hat geprüft.

@key 20000675/p24/abs4/satz1 -/
def veranlassungErfuellt (veranlasst fachkraft : Bool) : Bool := veranlasst && fachkraft

theorem veranlassung_faelle :
    veranlassungErfuellt true true = true ∧ veranlassungErfuellt true false = false ∧ veranlassungErfuellt false true = false := by
  decide

/-- § 24 Abs 4 Satz 2 und Abs 5: Die Überwachungsstelle prüft, soweit nicht spätestens zu Beginn des Überprüfungszeitraumes schriftlich eine andere prüfberechtigte Person angekündigt wird.
`schriftlich`: Tag der schriftlichen Mitteilung (`none`: keine); `beginn`: erster Tag des Zeitraums; `anderePersonGeprueft`: eine andere prüfberechtigte Person hat schon überprüft.
Liegt der Beginn auf einem freien Tag, bleibt eine Mitteilung bis zum nächsten Werktag offen.

@key 20000675/p24/abs4/satz2 -/
def pruefer (schriftlich : Option Datum) (beginn : Datum) (anderePersonGeprueft : Bool) : Pruefer :=
  if Datum.lt beginn ab2425 then .offen
  else
    let rechtzeitig : Wertung := match schriftlich with
      | some t => fristgerecht beginn t
      | none => .nein
    match rechtzeitig with
    | .ja => .anderePerson
    | .offen => .offen
    | .nein => if anderePersonGeprueft then .pflichtEntfallen else .ueberwachungsstelle

/-- § 24 Abs 5: Ist ohne Mitteilung eine andere prüfberechtigte Person gekommen, entfällt die Pflicht der Überwachungsstelle ab diesem Zeitpunkt; nachweislich bis dahin entstandene Aufwendungen kann sie verlangen.

@key 20000675/p24/abs5 -/
def kostenersatzMoeglich (mitgeteilt anderePersonGeprueft nachweislich : Bool) : Bool :=
  !mitgeteilt && anderePersonGeprueft && nachweislich

/-- Der letzte Tag der Mitteilung ist der erste Tag des Zeitraums; beginnt er an einem Samstag (1. August 2026), bleibt der Montag offen. -/
theorem sbgheizv_mitteilung_grenze :
    pruefer (some ⟨2026, 12, 1⟩) ⟨2026, 12, 1⟩ false = .anderePerson ∧
    pruefer (some ⟨2026, 12, 2⟩) ⟨2026, 12, 1⟩ false = .ueberwachungsstelle ∧
    pruefer none ⟨2026, 12, 1⟩ false = .ueberwachungsstelle ∧
    pruefer none ⟨2026, 12, 1⟩ true = .pflichtEntfallen ∧
    pruefer (some ⟨2026, 8, 3⟩) ⟨2026, 8, 1⟩ false = .offen := by
  decide +kernel

/-! ## Einfache und umfassende Überprüfung (§§ 25, 26) -/

/-- Eingaben zu den §§ 25 und 26. Leistungen in Watt. -/
structure Anlage where
  /-- Brennstoffwärmeleistung in Watt. -/
  bwlW : Nat
  /-- Nennwärmeleistung in Watt. -/
  nwlW : Nat
  /-- Blockheizkraftwerk (sonst Feuerungsanlage). -/
  bhkw : Bool
  /-- Fester Brennstoff (sonst flüssig oder gasförmig). -/
  fest : Bool
  /-- Gasfeuerungsanlage für Erdgas. -/
  erdgas : Bool
  /-- Raumluftabhängiges Gasgerät ohne mechanische Abgasanlage. -/
  raumluftabhaengigOhneMech : Bool
  /-- Für die Anlage gelten keine Ökodesignanforderungen nach der RL 2009/125/EG. -/
  keinOekodesign : Bool

/-- Art der Überprüfung. -/
inductive Art where
  | einfach
  | umfassend
  | offen
  deriving DecidableEq, Repr

/-- § 26 Abs 1 Z 1: erstmalige Überprüfung ist umfassend (binnen vier Wochen) bei flüssig oder gasförmig über 400 kW, fest über 500 kW, ohne Ökodesign oder als Blockheizkraftwerk. Setzt voraus, dass die Anlage nicht nach § 24 Abs 1 ausgenommen ist (zuerst `pflichtAbs1` fragen).

@key 20000675/p26/abs1/z1 -/
def erstmalig (a : Anlage) (stichtag : Datum) : Art :=
  if Datum.lt stichtag ab26 then .offen
  else if a.bhkw || a.keinOekodesign || (!a.fest && decide (400000 < a.nwlW)) || (a.fest && decide (500000 < a.nwlW)) then .umfassend
  else .einfach

/-- § 26 Abs 1 Z 2 und 3: Intervall der wiederkehrenden umfassenden Überprüfung in Jahren (`none`: keine wiederkehrende umfassende Überprüfung).

@key 20000675/p26/abs1/z2
@key 20000675/p26/abs1/z3 -/
def umfassendIntervall (bwlW : Nat) : Option Nat :=
  if 20000000 < bwlW then some 1
  else if 1000000 ≤ bwlW then some 3
  else none

/-- § 25 Abs 1: Intervall der wiederkehrenden einfachen Überprüfung in Jahren.

@key 20000675/p25/abs1 -/
def einfachIntervall (a : Anlage) : Nat :=
  if a.bhkw || a.raumluftabhaengigOhneMech then 1
  else if a.erdgas && decide (a.nwlW < 26000) then 3
  else if a.nwlW < 50000 then 2
  else 1

/-- Art und Intervall der wiederkehrenden Überprüfung in einem Jahr `jahrSeit` (Zahl der Jahre seit dem Stichjahr). § 25 Abs 1 Schlussteil: im Jahr einer umfassenden entfällt die einfache.

@key 20000675/p25/abs1/s1 -/
def wiederkehrend (a : Anlage) (jahrSeit : Nat) : Option Art :=
  match umfassendIntervall a.bwlW with
  | some n => if jahrSeit % n = 0 then some .umfassend
      else if jahrSeit % einfachIntervall a = 0 then some .einfach else none
  | none => if jahrSeit % einfachIntervall a = 0 then some .einfach else none

/-- Ab 1 MW Brennstoffwärmeleistung gibt es eine wiederkehrende umfassende Überprüfung, darunter keine. -/
theorem umfassend_ab_1mw (w : Nat) : (umfassendIntervall w).isSome = true ↔ 1000000 ≤ w := by
  unfold umfassendIntervall
  split
  · simp; omega
  · split <;> simp <;> omega

/-- Die Grenzen 1 MW und 20 MW: genau 1 MW und genau 20 MW dreijährlich, darüber jährlich, darunter keine. -/
theorem umfassend_grenzen :
    umfassendIntervall 999999 = none ∧ umfassendIntervall 1000000 = some 3 ∧
    umfassendIntervall 20000000 = some 3 ∧ umfassendIntervall 20000001 = some 1 := by
  decide

/-- Die Intervalle der einfachen Überprüfung an den Grenzen 26 kW und 50 kW. -/
theorem einfach_grenzen :
    einfachIntervall ⟨30000, 25999, false, false, true, false, false⟩ = 3 ∧
    einfachIntervall ⟨30000, 26000, false, false, true, false, false⟩ = 2 ∧
    einfachIntervall ⟨30000, 25999, false, false, false, false, false⟩ = 2 ∧
    einfachIntervall ⟨60000, 49999, false, false, false, false, false⟩ = 2 ∧
    einfachIntervall ⟨60000, 50000, false, false, false, false, false⟩ = 1 ∧
    einfachIntervall ⟨30000, 20000, false, false, true, true, false⟩ = 1 ∧
    einfachIntervall ⟨30000, 20000, true, false, true, false, false⟩ = 1 := by
  decide

/-- Die Grenzen 400 kW und 500 kW der erstmaligen umfassenden Überprüfung. -/
theorem erstmalig_grenzen :
    erstmalig ⟨450000, 400000, false, false, false, false, false⟩ ⟨2026, 5, 4⟩ = .einfach ∧
    erstmalig ⟨450000, 400001, false, false, false, false, false⟩ ⟨2026, 5, 4⟩ = .umfassend ∧
    erstmalig ⟨600000, 500000, false, true, false, false, false⟩ ⟨2026, 5, 4⟩ = .einfach ∧
    erstmalig ⟨600000, 500001, false, true, false, false, false⟩ ⟨2026, 5, 4⟩ = .umfassend ∧
    erstmalig ⟨30000, 20000, false, false, false, false, true⟩ ⟨2026, 5, 4⟩ = .umfassend ∧
    erstmalig ⟨30000, 20000, false, false, false, false, false⟩ ⟨2021, 6, 30⟩ = .offen := by
  decide

/-- Ein Dreijahresrhythmus umfassend (2 MW): im dritten Jahr umfassend, sonst einfach (jährlich, weil ab 50 kW). -/
example : wiederkehrend ⟨2000000, 1800000, false, false, false, false, false⟩ 3 = some .umfassend ∧
    wiederkehrend ⟨2000000, 1800000, false, false, false, false, false⟩ 2 = some .einfach ∧
    wiederkehrend ⟨40000, 40000, false, false, false, false, false⟩ 1 = none ∧
    wiederkehrend ⟨40000, 40000, false, false, false, false, false⟩ 2 = some .einfach := by decide

/-- § 25 Abs 1 und § 26 Abs 1 Z 1: die erstmalige Überprüfung ist binnen vier Wochen nach Inbetriebnahme fällig, sofern die Anlage nicht nach § 24 Abs 1 ausgenommen ist.

@key 20000675/p25/abs1/satz1
@key 20000675/p26/abs1 -/
def erstmaligRechtzeitig (inbetriebnahme pruefung : Datum) : Wertung :=
  if Datum.lt inbetriebnahme ab26 then .offen else fristgerecht (vierWochenNach inbetriebnahme) pruefung

/-- Inbetriebnahme am 4. Mai 2026: letzter Tag ist der 1. Juni 2026 (Montag), der 2. Juni ist zu spät. Endet die Frist am Samstag, 3. Juli 2027, bleibt Montag, der 5. Juli, offen. -/
theorem erstmalig_frist :
    erstmaligRechtzeitig ⟨2026, 5, 4⟩ ⟨2026, 6, 1⟩ = .ja ∧ erstmaligRechtzeitig ⟨2026, 5, 4⟩ ⟨2026, 6, 2⟩ = .nein ∧
    erstmaligRechtzeitig ⟨2027, 6, 5⟩ ⟨2027, 7, 3⟩ = .ja ∧ erstmaligRechtzeitig ⟨2027, 6, 5⟩ ⟨2027, 7, 5⟩ = .offen ∧
    erstmaligRechtzeitig ⟨2027, 6, 5⟩ ⟨2027, 7, 6⟩ = .nein := by
  decide +kernel

/-- § 38 Abs 3 Z 1: Bei Feuerungsanlagen, die vor dem 1. Juli 2010 errichtet wurden, ist das Stichjahr das Jahr der letzten Überprüfung davor; fällig ist jedes `intervall`-te Jahr danach. Satz 2 (bisher nicht prüfpflichtige Anlagen: bis 1. Jänner 2011) ist abgelaufen und nicht modelliert.

@key 20000675/p38/abs3/z1/satz1 -/
def altanlageFaellig (stichjahr intervall jahr : Nat) : Bool :=
  decide (stichjahr < jahr) && decide (intervall ≠ 0) && decide ((jahr - stichjahr) % intervall = 0)

/-- Stichjahr 2009, alle zwei Jahre: 2011 und 2027 fällig, 2026 nicht. -/
theorem altanlage_beispiel :
    altanlageFaellig 2009 2 2011 = true ∧ altanlageFaellig 2009 2 2027 = true ∧ altanlageFaellig 2009 2 2026 = false ∧
    altanlageFaellig 2009 2 2009 = false := by
  decide

/-! ## Außerordentliche Überprüfung (§ 27) -/

/-- Anlass der außerordentlichen Überprüfung. -/
structure Anlass where
  /-- Kessel oder Brenner ausgetauscht, Brennstoffwechsel, oder Art der Beschickung einer Festbrennstoffanlage geändert. -/
  umbau : Bool
  /-- Deutliche äußere Anzeichen einer Störung, die eine Überschreitung der Grenzwerte vermuten lassen. -/
  anzeichen : Wertung

/-- Bis wann die außerordentliche Überprüfung erfolgen muss. -/
inductive Faelligkeit where
  | bis (ende : Datum)
  | unverzueglich
  /-- Jedenfalls bis `ende`, vielleicht unverzüglich (Umbau, Anzeichen offen). -/
  | spaetestens (ende : Datum)
  | keine
  | offen
  deriving DecidableEq, Repr

/-- § 27 Abs 1 und 2: die Anzeichen gehen dem Umbau vor, weil `unverzüglich` die kürzere Pflicht ist.

@key 20000675/p27/abs1
@key 20000675/p27/abs2/satz1 -/
def ausserordentlich (a : Anlass) (ereignis : Datum) : Faelligkeit :=
  if Datum.lt ereignis ab27 then .offen
  else match a.anzeichen with
    | .ja => .unverzueglich
    | .nein => if a.umbau then .bis (vierWochenNach ereignis) else .keine
    | .offen => if a.umbau then .spaetestens (vierWochenNach ereignis) else .offen

/-- Ein Brennerwechsel am 2. November 2026 ist bis 30. November 2026 zu überprüfen. -/
theorem brennerwechsel :
    ausserordentlich ⟨true, .nein⟩ ⟨2026, 11, 2⟩ = .bis ⟨2026, 11, 30⟩ ∧
    ausserordentlich ⟨false, .nein⟩ ⟨2026, 11, 2⟩ = .keine ∧
    ausserordentlich ⟨true, .ja⟩ ⟨2026, 11, 2⟩ = .unverzueglich ∧
    ausserordentlich ⟨true, .offen⟩ ⟨2026, 11, 2⟩ = .spaetestens ⟨2026, 11, 30⟩ ∧
    ausserordentlich ⟨false, .offen⟩ ⟨2026, 11, 2⟩ = .offen ∧
    ausserordentlich ⟨true, .nein⟩ ⟨2015, 7, 14⟩ = .offen := by
  decide +kernel

/-! ## Mängelbehebung (§ 29) -/

/-- Der festgestellte Grenzwertmangel (Werte der §§ 18 bis 20a). Überschreitungen in Zehntelprozent des Grenzwerts (Emissionen, Abgasverlust) und in Hundertstel-Prozentpunkten (Abgasverlust). -/
structure Mangel where
  /-- Brennstoffwärmeleistung in Watt. -/
  bwlW : Nat
  /-- Blockheizkraftwerk. -/
  bhkw : Bool
  /-- Der Mangel kann nicht durch Wartung oder Reparatur behoben werden. -/
  nichtDurchWartung : Bool
  /-- Es kommt zu keinen unzumutbaren Belästigungen. -/
  keineBelaestigung : Wertung
  /-- Für die Sanierung muss die Anlage ganz oder ein wesentlicher Bauteil erneuert werden. -/
  erneuerungNoetig : Bool
  /-- Größte Überschreitung eines Emissionsgrenzwerts in Promille des Grenzwerts (1000 = 100 %). -/
  emissionPromille : Nat
  /-- Überschreitung des Abgasverlusts in Promille des Grenzwerts (200 = 20 %). -/
  abgasPromille : Nat
  /-- Überschreitung des Abgasverlusts in Hundertstel Prozentpunkten (250 = 2,5 Punkte). -/
  abgasPunkte : Nat

/-- Die Höchstfrist zur Sanierung eines Grenzwertmangels. -/
inductive Hoechstfrist where
  | achtWochen
  | einJahr
  | dreiJahre
  | soRaschWieMoeglich
  | offen
  deriving DecidableEq, Repr

/-- § 29 Abs 3 Z 2: die Überschreitung der Abgasverluste um nicht mehr als 20 %: anteilig (`abgasPromille`) oder in Prozentpunkten (`abgasPunkte`); gehen die Lesarten auseinander, offen. -/
def abgasInnerhalb (m : Mangel) : Wertung :=
  if m.abgasPromille ≤ 200 then
    if m.abgasPunkte ≤ 2000 then .ja else .offen
  else if m.abgasPunkte ≤ 2000 then .offen else .nein

/-- § 29 Abs 3 und 4a: die Höchstfrist, gerechnet ab der Feststellung des Mangels.

@key 20000675/p29/abs3
@key 20000675/p29/abs4a -/
def sanierungsfrist (m : Mangel) (feststellung : Datum) : Hoechstfrist :=
  if Datum.lt feststellung ab29 then .offen
  else if 100000 ≤ m.bwlW then (if m.emissionPromille = 0 then .offen else .soRaschWieMoeglich)
  else if m.bhkw then .offen
  else if !m.nichtDurchWartung || !m.erneuerungNoetig then .achtWochen
  else match m.keineBelaestigung with
    | .nein => .achtWochen
    | .offen => .offen
    | .ja =>
      if m.emissionPromille ≤ 1000 then
        match abgasInnerhalb m with
        | .ja => .dreiJahre
        | .nein => .einJahr
        | .offen => .offen
      else .einJahr

/-- Ab 100 kW Brennstoffwärmeleistung gibt es bei einer Emissionsüberschreitung nie eine Höchstfrist, gleich wie der Mangel sonst aussieht. -/
theorem ab_100kw_keine_hoechstfrist (m : Mangel) (d : Datum) (hd : Datum.lt d ab29 = false) (h : 100000 ≤ m.bwlW) (he : m.emissionPromille ≠ 0) :
    sanierungsfrist m d = .soRaschWieMoeglich := by
  unfold sanierungsfrist
  simp [hd, h, he]

/-- Muster eines Mangels mit Erneuerung: 40 kW Feuerungsanlage. -/
def musterMangel : Mangel := ⟨40000, false, true, .ja, true, 500, 100, 100⟩

/-- Anwendung des Satzes über die 100 kW. -/
example : sanierungsfrist { musterMangel with bwlW := 100000 } ⟨2026, 10, 1⟩ = .soRaschWieMoeglich :=
  ab_100kw_keine_hoechstfrist _ _ (by decide) (by decide) (by decide)

/-- Nur der Abgasverlust überschritten, 100 kW: Abs 4a nennt nur Emissionsgrenzwerte, die Frist bleibt offen. -/
example : sanierungsfrist { musterMangel with bwlW := 100000, emissionPromille := 0 } ⟨2026, 10, 1⟩ = .offen := by decide

/-- Unter 100 kW (99 999 W) gelten die Höchstfristen: drei Jahre, wenn die Überschreitungen klein sind; ein Jahr bei mehr als 100 % Emissionen; acht Wochen, wenn Wartung reicht oder Belästigungen drohen. -/
theorem sanierung_stufen :
    sanierungsfrist { musterMangel with bwlW := 99999 } ⟨2026, 10, 1⟩ = .dreiJahre ∧
    sanierungsfrist { musterMangel with emissionPromille := 1000 } ⟨2026, 10, 1⟩ = .dreiJahre ∧
    sanierungsfrist { musterMangel with emissionPromille := 1001 } ⟨2026, 10, 1⟩ = .einJahr ∧
    sanierungsfrist { musterMangel with abgasPromille := 201, abgasPunkte := 2001 } ⟨2026, 10, 1⟩ = .einJahr ∧
    sanierungsfrist { musterMangel with nichtDurchWartung := false } ⟨2026, 10, 1⟩ = .achtWochen ∧
    sanierungsfrist { musterMangel with erneuerungNoetig := false } ⟨2026, 10, 1⟩ = .achtWochen ∧
    sanierungsfrist { musterMangel with keineBelaestigung := .nein } ⟨2026, 10, 1⟩ = .achtWochen ∧
    sanierungsfrist { musterMangel with keineBelaestigung := .offen } ⟨2026, 10, 1⟩ = .offen ∧
    sanierungsfrist { musterMangel with bhkw := true } ⟨2026, 10, 1⟩ = .offen ∧
    sanierungsfrist musterMangel ⟨2019, 8, 14⟩ = .offen := by
  decide

/-- Ein Abgasverlust von 25 % über dem Grenzwert, aber nur 2,5 Prozentpunkte darüber: die beiden Lesarten gehen auseinander. -/
theorem abgasverlust_lesarten_offen :
    sanierungsfrist { musterMangel with abgasPromille := 250, abgasPunkte := 250 } ⟨2026, 10, 1⟩ = .offen ∧
    abgasInnerhalb { musterMangel with abgasPromille := 200, abgasPunkte := 200 } = .ja := by
  decide

/-- Ist die Sanierung am Tag `saniert` noch in der Höchstfrist? Bis 56 Tage nach der Feststellung ist sie es bei den Fristen von acht Wochen, einem und drei Jahren; danach ist sie
bei acht Wochen verspätet; bei den längeren Fristen ist sie bis zum Höchstmaß von einem bzw. drei Jahren offen (die Frist steht im Prüfbericht) und danach verspätet. Ohne Höchstfrist (ab 100 kW) offen. -/
def sanierungRechtzeitig (m : Mangel) (feststellung saniert : Datum) : Wertung :=
  match sanierungsfrist m feststellung with
  | .achtWochen => fristgerecht (feststellung.plusTage 56) saniert
  | .einJahr =>
    (match fristgerecht (feststellung.plusTage 56) saniert with
     | .ja => .ja
     | _ => (match fristgerecht (feststellung.plusMonate 12) saniert with | .nein => .nein | _ => .offen))
  | .dreiJahre =>
    (match fristgerecht (feststellung.plusTage 56) saniert with
     | .ja => .ja
     | _ => (match fristgerecht (feststellung.plusMonate 36) saniert with | .nein => .nein | _ => .offen))
  | .soRaschWieMoeglich | .offen => .offen

/-- Reicht Wartung, gilt die Frist von acht Wochen. Festgestellt am 1. Oktober 2026: der 26. November ist der 56. Tag, der 27. November ist zu spät; bei 100 kW ist nichts entschieden. -/
theorem sbgheizv_acht_wochen :
    sanierungRechtzeitig { musterMangel with nichtDurchWartung := false } ⟨2026, 10, 1⟩ ⟨2026, 11, 26⟩ = .ja ∧
    sanierungRechtzeitig { musterMangel with nichtDurchWartung := false } ⟨2026, 10, 1⟩ ⟨2026, 11, 27⟩ = .nein ∧
    sanierungRechtzeitig musterMangel ⟨2026, 10, 1⟩ ⟨2026, 11, 27⟩ = .offen ∧
    sanierungRechtzeitig { musterMangel with bwlW := 100000 } ⟨2026, 10, 1⟩ ⟨2026, 11, 27⟩ = .offen ∧
    sanierungRechtzeitig musterMangel ⟨2026, 10, 1⟩ ⟨2029, 10, 1⟩ = .offen ∧
    sanierungRechtzeitig musterMangel ⟨2026, 10, 1⟩ ⟨2029, 12, 1⟩ = .nein ∧
    sanierungRechtzeitig { musterMangel with emissionPromille := 1500 } ⟨2026, 10, 1⟩ ⟨2027, 10, 1⟩ = .offen ∧
    sanierungRechtzeitig { musterMangel with emissionPromille := 1500 } ⟨2026, 10, 1⟩ ⟨2027, 10, 5⟩ = .nein := by
  decide +kernel

/-- § 29 Abs 5: nach der Behebung ist binnen vier Wochen neu nach § 25 zu überprüfen.

@key 20000675/p29/abs5 -/
def nachpruefungRechtzeitig (behebung pruefung : Datum) : Wertung :=
  if Datum.lt behebung ab29 then .offen else fristgerecht (vierWochenNach behebung) pruefung

/-- Behoben am 2. November 2026: die Nachprüfung bis 30. November. -/
theorem nachpruefung :
    nachpruefungRechtzeitig ⟨2026, 11, 2⟩ ⟨2026, 11, 30⟩ = .ja ∧
    nachpruefungRechtzeitig ⟨2026, 11, 2⟩ ⟨2026, 12, 1⟩ = .nein := by
  decide +kernel

/-! ## Überwachungsstelle und Behörde (§ 30) -/

/-- § 30 Abs 2 Z 1: Die Behörde ist zu informieren, wenn die Überprüfung fehlt oder überfällig ist und trotz schriftlicher Aufforderung innerhalb von zwei Monaten kein Nachweis kommt.
`pruefungFehlt`: keine Überprüfung durchgeführt oder länger als zulässig zurückliegend; `nachweis`: Tag der Vorlage (`none`: keine); `heute`: Tag der Beurteilung.

@key 20000675/p30/abs2/z1 -/
def infoWegenFehlenderPruefung (pruefungFehlt : Bool) (aufforderung : Datum) (nachweis : Option Datum) (heute : Datum) : Wertung :=
  if !pruefungFehlt then .nein
  else if Datum.lt aufforderung ab30 ∨ heute.jahr < 2000 then .offen
  else
    let ende := aufforderung.plusMonate 2
    let vorgelegtRechtzeitig : Wertung := match nachweis with
      | some t => fristgerecht ende t
      | none => .nein
    if heute.toTag ≤ (Fristende.fristendeAvg33 ende).toTag then
      (match vorgelegtRechtzeitig with | .ja => .nein | _ => if heute.toTag ≤ ende.toTag then .nein else .offen)
    else vorgelegtRechtzeitig.nicht

/-- Aufforderung am 1. Juni 2026, zwei Monate bis 1. August (Samstag): am 1. August noch nicht zu melden, am 2. und 3. August offen, ab 4. August zu melden; mit rechtzeitigem Nachweis nie. -/
theorem info_frist :
    infoWegenFehlenderPruefung true ⟨2026, 6, 1⟩ none ⟨2026, 8, 1⟩ = .nein ∧
    infoWegenFehlenderPruefung true ⟨2026, 6, 1⟩ none ⟨2026, 8, 3⟩ = .offen ∧
    infoWegenFehlenderPruefung true ⟨2026, 6, 1⟩ none ⟨2026, 8, 4⟩ = .ja ∧
    infoWegenFehlenderPruefung true ⟨2026, 6, 1⟩ (some ⟨2026, 7, 31⟩) ⟨2026, 9, 1⟩ = .nein ∧
    infoWegenFehlenderPruefung false ⟨2026, 6, 1⟩ none ⟨2026, 9, 1⟩ = .nein := by
  decide +kernel

/-- § 30 Abs 2: Die Überwachungsstelle hat die Behörde unverzüglich zu informieren, wenn einer der vier Fälle vorliegt. `fehlt`: Ergebnis von `infoWegenFehlenderPruefung` (Z 1); `nichtBehoben`: festgestellte Mängel sind nicht fristgerecht behoben (Z 2); `verfeuert`: unzulässige Brenn- oder Kraftstoffe werden verfeuert, `vorbereitet`: sie sind augenscheinlich zum Verfeuern vorbereitet (Z 3); `gefahr`: Gefahr im Verzug (Z 4). `nein` heißt nur, dass Abs 2 keine Pflicht begründet.

@key 20000675/p30/abs2/satz1
@key 20000675/p30/abs2/z2
@key 20000675/p30/abs2/z3
@key 20000675/p30/abs2/z4 -/
def behoerdeInformieren (fehlt : Wertung) (nichtBehoben verfeuert : Bool) (vorbereitet gefahr : Wertung) : Wertung :=
  Wertung.oder fehlt (Wertung.oder (Wertung.ofBool nichtBehoben)
    (Wertung.oder (Wertung.ofBool verfeuert) (Wertung.oder vorbereitet gefahr)))

theorem informieren_faelle :
    behoerdeInformieren .nein false false .nein .nein = .nein ∧ behoerdeInformieren .ja false false .nein .nein = .ja ∧
    behoerdeInformieren .nein true false .nein .nein = .ja ∧ behoerdeInformieren .nein false true .nein .nein = .ja ∧
    behoerdeInformieren .nein false false .ja .nein = .ja ∧ behoerdeInformieren .nein false false .nein .ja = .ja ∧
    behoerdeInformieren .nein false false .nein .offen = .offen := by
  decide

/-! Mutation: Die Reihenfolge der vier Gründe in `behoerdeInformieren` zu vertauschen ändert nichts, weil `oder` kommutativ ist (gleichwertiger Mutant). -/

/-- Was die Behörde bei einem festgestellten Verstoß zu tun hat. -/
inductive Behoerdenfolge where
  /-- Abstellung auftragen oder den sonst zuständigen Stellen Mitteilung machen. -/
  | abstellungOderMitteilung
  /-- § 30 Abs 3 erster Satz verlangt nichts. -/
  | keine
  | offen
  deriving DecidableEq, Repr

/-- § 30 Abs 3 erster Satz: Folge bei festgestellten Verstößen nach Abs 2 (`festgestellt`).

@key 20000675/p30/abs3/satz1 -/
def behoerdeFolge (festgestellt : Wertung) : Behoerdenfolge :=
  match festgestellt with
  | .ja => .abstellungOderMitteilung
  | .nein => .keine
  | .offen => .offen

theorem behoerde_folge_faelle :
    behoerdeFolge .ja = .abstellungOderMitteilung ∧ behoerdeFolge .nein = .keine ∧ behoerdeFolge .offen = .offen := by
  decide

/-! ## Altanlagen: Übergang 2010 (§ 38 Abs 3) -/

/-- § 38 Abs 3 erster Satz: Die Ziffern gelten für Feuerungsanlagen, die vor dem 1. Juli 2010 errichtet wurden.

@key 20000675/p38/abs3/satz1 -/
def altanlage (errichtet : Datum) : Bool := Datum.lt errichtet ⟨2010, 7, 1⟩

/-- § 38 Abs 3 Z 2: Verfügungsberechtigte nicht fanggebundener Altanlagen mussten bis längstens 1. Jänner 2011 eine Überwachungsstelle einsetzen. `none`: die Ziffer erfasst die Anlage nicht.

@key 20000675/p38/abs3/z2 -/
def ueberwachungsstelleRechtzeitig (errichtet : Datum) (fanggebunden : Bool) (eingesetzt : Datum) : Option Wertung :=
  if altanlage errichtet && !fanggebunden then some (fristgerecht ⟨2011, 1, 1⟩ eingesetzt) else none

/-- § 38 Abs 3 Z 3: Die Gasverteilerunternehmen mussten die Liste der angeschlossenen Feuerungsanlagen bis spätestens 1. Jänner 2011 übermitteln.

@key 20000675/p38/abs3/z3 -/
def gaslisteRechtzeitig (uebermittelt : Datum) : Wertung := fristgerecht ⟨2011, 1, 1⟩ uebermittelt

/-- Am 1. Juli 2010 errichtet ist keine Altanlage; der 1. Jänner 2011 ist ein Samstag, der 3. Jänner bleibt offen, der 4. ist zu spät. -/
theorem uebergang_2011 :
    altanlage ⟨2010, 6, 30⟩ = true ∧ altanlage ⟨2010, 7, 1⟩ = false ∧
    ueberwachungsstelleRechtzeitig ⟨2005, 1, 1⟩ false ⟨2011, 1, 1⟩ = some .ja ∧
    ueberwachungsstelleRechtzeitig ⟨2005, 1, 1⟩ false ⟨2011, 1, 4⟩ = some .nein ∧
    ueberwachungsstelleRechtzeitig ⟨2005, 1, 1⟩ true ⟨2011, 1, 1⟩ = none ∧
    ueberwachungsstelleRechtzeitig ⟨2012, 1, 1⟩ false ⟨2011, 1, 1⟩ = none ∧
    gaslisteRechtzeitig ⟨2011, 1, 1⟩ = .ja ∧ gaslisteRechtzeitig ⟨2011, 1, 4⟩ = .nein ∧
    ueberwachungsstelleRechtzeitig ⟨2005, 1, 1⟩ false ⟨2011, 1, 2⟩ = some .offen ∧ gaslisteRechtzeitig ⟨2011, 1, 2⟩ = .offen := by
  decide +kernel

/-- § 30 Abs 3 Satz 2 erster Fall (nicht der zweite zu Kleinfeuerungen): Stilllegung bei fruchtlosem Ablauf der Frist zur Behebung von Mängeln nach § 29 Abs 3.

@key 20000675/p30/abs3/satz2 -/
def stilllegungWegenFristablauf (mangelNachAbs3 fristAbgelaufen behoben : Bool) : Bool :=
  mangelNachAbs3 && fristAbgelaufen && !behoben

/-- Im ersten Fall führt nur der unbehobene Mangel nach Abs 3 mit abgelaufener Frist zur Stilllegung. -/
theorem stilllegung_erster_fall :
    stilllegungWegenFristablauf true true false = true ∧ stilllegungWegenFristablauf true false false = false ∧
    stilllegungWegenFristablauf true true true = false ∧ stilllegungWegenFristablauf false true false = false := by
  decide

/-! ## Prüfbericht (§ 25 Abs 4, § 27 Abs 3) -/

/-- § 25 Abs 4 und § 27 Abs 3: Der Prüfbericht ist den Verfügungsberechtigten längstens innerhalb von vier Wochen nach der Überprüfung zur Kenntnis zu bringen (§ 27 Abs 3: ebenso nach der außerordentlichen).

@key 20000675/p25/abs4
@key 20000675/p27/abs3 -/
def pruefberichtRechtzeitig (pruefung zugang : Datum) : Wertung :=
  if Datum.lt pruefung ab2425 then .offen else fristgerecht (vierWochenNach pruefung) zugang

/-- Prüfung am 2. November 2026: der Bericht muss bis 30. November kommen. -/
theorem pruefbericht_frist :
    pruefberichtRechtzeitig ⟨2026, 11, 2⟩ ⟨2026, 11, 30⟩ = .ja ∧ pruefberichtRechtzeitig ⟨2026, 11, 2⟩ ⟨2026, 12, 1⟩ = .nein := by
  decide +kernel

/-!
Nicht modellierte Stellen mit Grund:

@nicht-modelliert 20000675/p24/abs2: Prüfliste der Inhalte (Typenschild, Verbrennungsluft, Förderdruck), ohne Zahl und Rechtsfolge
@nicht-modelliert 20000675/p24/abs4/satz3: „rechtzeitig“ verständigen und die Heizperiode „möglichst“ vermeiden sind unbestimmt und ohne Rechtsfolge
@nicht-modelliert 20000675/p27/abs2/satz2: Der Mindestumfang verweist auf die Messungen nach § 25 Abs 2 und Anlage 2, die nicht modelliert sind
@nicht-modelliert 20000675/p25/abs2: Messverfahren nach den Regeln der Technik und Anlage 2
@nicht-modelliert 20000675/p25/abs3: Beurteilung von Messwerten gegen die Grenzwerte der §§ 18 bis 20a, die nicht modelliert sind
@nicht-modelliert 20000675/p26/abs2: Messverfahren bei der umfassenden Überprüfung
@nicht-modelliert 20000675/p26/abs2a: Überwachung während des emissionsstärksten Brennstoffs, Messverfahren
@nicht-modelliert 20000675/p26/abs3: Beurteilung von Messwerten gegen nicht modellierte Grenzwerte
@nicht-modelliert 20000675/p26/abs4: Prüfbericht und Weiterleitung, ohne Frist
@nicht-modelliert 20000675/p29/abs1: Bekanntgabe und Vermerk im Prüfbericht; die Frist setzt das Prüforgan
@nicht-modelliert 20000675/p29/abs2: Meldung an die Landesregierung bei Mängeln am Inverkehrbringen von Kleinfeuerungen
@nicht-modelliert 20000675/p29/abs4: angemessene Frist, die das Prüforgan im Einzelfall festsetzt
@nicht-modelliert 20000675/p30/abs1: Kontrollauftrag an die Überwachungsstelle und Sichtkontrolle des Brennstofflagers
@nicht-modelliert 20000675/p30/abs4: Anordnung der Behörde und Entsorgungsauftrag der Gemeinde
@nicht-modelliert 20000675/p38/abs1: Inkrafttreten und Außerkrafttreten der Vorgängerverordnung (1. Juli 2010)
@nicht-modelliert 20000675/p38/abs3/z1/satz2: Nachholfrist bis 1. Jänner 2011, abgelaufen
@nicht-modelliert 20000675/p38/abs2: Anforderungen beim Inverkehrbringen alter Kleinfeuerungen (2. Abschnitt nicht modelliert)
-/

end AustrianLawLean.SbgHeizV.Ueberpruefungen

import AustrianLawLean.ASVG.Verzugszinsen59

/-!
# ASVG: Beitragsrückstände aus der COVID-19-Zeit (§§ 733, 746 Abs 4 ASVG)

Fassung: RIS, geltende Fassung vom 30. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`): § 733 (`NOR40241549`), § 736 (`NOR40253582`), § 737 (`NOR40223705`), § 738 (`NOR40223713`), § 746 (`NOR40253583`), § 749 (`NOR40230585`), § 751 (`NOR40241552`), § 754 (`NOR40232077`), § 755 (`NOR40234363`), § 756 (`NOR40233444`), § 758 (`NOR40238061`), § 761 (`NOR40253584`), § 768 (`NOR40250323`), § 769 (`NOR40244696`), § 770 (`NOR40250324`), § 773 (`NOR40248138`).

Ergänzt `ASVG.Verzugszinsen59`, das die Stundungen und den ermäßigten Satz bisher nicht rechnet.

Zitate:
* **§ 733 Abs 1 ASVG:** „sind die Beiträge für die Beitragszeiträume Februar, März und April 2020 verzugszinsenfrei zu stunden.“
* **§ 733 Abs 7 Satz 1 ASVG:** „Die nach den Abs. 1, 2 und 5 gestundeten verzugszinsenfreien Beiträge sind spätestens am 30. Juni 2021 einzuzahlen.“
* **§ 733 Abs 9 Satz 1 ASVG:** „Beiträge, für die der Dienstgeber auf Grund von Kurzarbeit, Freistellung nach § 735 oder Absonderung nach § 7 des Epidemiegesetzes 1950 einen Anspruch auf Beihilfe, Erstattung oder Vergütung durch den Bund oder das Arbeitsmarktservice hat, sind verzugszinsenfrei bis zum 15. des auf die Beihilfen-, Erstattungs- oder Vergütungsauszahlung zweitfolgenden Kalendermonates einzuzahlen.“
* **§ 733 Abs 11 ASVG:** „Die während der Stundungs- sowie der Teil- und Ratenzahlungszeiträume nach den Abs. 7 bis 8c geleisteten Zahlungen können weder nach der Insolvenzordnung, RGBl. Nr. 337/1914, noch nach der Anfechtungsordnung, RGBl. Nr. 337/1914, angefochten werden.“
* **§ 733 Abs 12 Satz 1 ASVG:** „schuldet der Insolvenz-Entgelt-Fonds für die Beitragszeiträume Februar 2020 bis Mai 2021 dem zur Beitragseinhebung zuständigen Krankenversicherungsträger Dienstnehmerbeitragsanteile für nach § 733 gestundete Beiträge oder offene Ratenzahlungen, soweit diese bis längstens vier Jahre vor der Eröffnung des Insolvenzverfahrens“
* **§ 733 Abs 12 Satz 2 ASVG:** „Mit Eröffnung eines Insolvenzverfahrens oder Abweisung mangels kostendeckenden Vermögens sind durch Stundung oder Ratenzahlungen noch offene Beiträge sofort zu zahlen.“
* **§ 746 Abs 4 ASVG:** „Abweichend von § 59 Abs. 1 dritter Satz berechnet sich der Hundertsatz der rückständigen Beiträge im Zeitraum vom 1. Juli 2021 bis zum 30. September 2022 aus dem Basiszinssatz zuzüglich zwei Prozentpunkten.“

## Rechtsprechung

Abgefragt am 30. Dezember 2026 (OGH, Justiz): ‚ASVG §733‘ (2 Treffer, beide gelesen), ‚§746‘ (0). VwGH und VfGH nicht abgefragt.

* **OGH RS0134282** (17Ob15/22p): »Der Anfechtungsausschluss des § 733 Abs 11 ASVG idF BGBl I 158/2020 gilt nur für Zahlungen von Beiträgen, die unter § 733 Abs 7 bis 8b fallen.« Die geltende Fassung nennt Abs 7 bis 8c.
* **OGH RS0134278** (17Ob3/23z; 17Ob15/22p): »Der in § 733 Abs 11 ASVG idF BGBl I 158/2020 normierte Anfechtungsausschluss ist (in zeitlicher Hinsicht) nur auf Fälle anzuwenden, in denen die vollständige Verwirklichung des Gesamttatbestands nach dem 1.1.2021 erfolgt. Hat sich der für die Anfechtung maßgebliche Gesamttatbestand (angefochtene Rechtshandlung und Eröffnung des Insolvenzverfahrens) hingegen vor dem 1.1.2021 vollständig verwirklicht, scheidet eine Anwendung des § 733 Abs 11 ASVG idF BGBl I 158/2020 aus.«

## Spannungen

### Tag 1. Jänner 2021
**Art:** Höchstgericht.
**Wortlaut:** § 733 Abs 11 nennt keinen Anfangstag; er trat nach § 746 Abs 1 Z 1 mit 1. Jänner 2021 in Kraft.
**Rechtsprechung:** RS0134278 stellt ‚nach‘ und ‚vor‘ dem 1. Jänner 2021 gegenüber und sagt zum Tag selbst nichts.
**Modell:** Für diesen Tag offen.

## Befunde

* Der Anfechtungsausschluss deckt Zahlungen während der Zeiträume nach Abs 7 bis 8c, nicht Zahlungen nach Abs 8d oder 9 (`asvg_anfechtung_nur_abs7bis8c`).

## Annahmen

* Der Basiszinssatz ist Eingabe in Basispunkten; wie in `ASVG.Verzugszinsen59` zählt der Stand vom 31. Oktober des Vorjahres.
* „bis längstens vier Jahre vor der Eröffnung … rückständig“: der Rückstand besteht höchstens vier Jahre vor der Eröffnung.
* `faelligNachVerguetung` setzt den Anspruch auf Beihilfe, Erstattung oder Vergütung und deren Auszahlung voraus.
* Als Eröffnung nach Abs 12 gilt auch die Abweisung mangels Vermögens und jeder nach § 1 Abs 1 IESG gleichgestellte Zeitpunkt.
* Ein verspäteter Tag nach § 733 Abs 9 wird mit den drei Nachtagen des § 59 Abs 1 und der Verschiebung an freien Tagen wie in `ASVG.Faelligkeit58` beurteilt.

## Mutation

Überleben müssen zwei gleichwertige Änderungen: in `anfechtungAusgeschlossen` und `faelligBeiInsolvenz` entscheidet `≤` statt `<` nur bei gleichen Tagen, und dann sind beide Werte gleich.

## Nicht modelliert

Die Stundungen, Raten und Eintreibungssperren der Jahre 2020 bis 2022 sind ausgelaufen; offene Beträge sind gewöhnliche Rückstände.

## Stellen

@nicht-modelliert 10008147/p733/abs3-4: Eintreibungs-, Insolvenzantrags- und Säumniszuschlagssperre März bis Mai 2020, abgelaufen.
@nicht-modelliert 10008147/p733/abs6: Erstreckung der Abs 1 bis 5 auf einen Personenkreis nach § 30a B-KUVG; Eingabe der Gruppe in `zinsfrei733`.
@nicht-modelliert 10008147/p733/abs7/satz2: Ratenzahlung bis September 2022 auf Antrag, abgelaufen.
@nicht-modelliert 10008147/p733/abs7/satz3: Dreitagesfrist für die Fälligkeit 2021, abgelaufen.
@nicht-modelliert 10008147/p733/abs8: Stundung und Raten für Mai bis Dezember 2020 bis 2021, abgelaufen.
@nicht-modelliert 10008147/p733/abs8a: Einzahlung bis Juni 2021 und Raten bis September 2022, abgelaufen.
@nicht-modelliert 10008147/p733/abs8b: Stundung und Raten für Jänner bis Mai 2021 bis September 2022, abgelaufen.
@nicht-modelliert 10008147/p733/abs8c: Stundung von November und Dezember 2021 bis Jänner 2022, abgelaufen.
@nicht-modelliert 10008147/p733/abs8d: Raten bis Juni 2024, Antrag bis September 2022; beides abgelaufen.
@nicht-modelliert 10008147/p733/abs9/satz3: Ausschluss der Abs 7 bis 8d für diese Beiträge; im Anfechtungsausschluss als eigener Absatz abgebildet.
@nicht-modelliert 10008147/p733/abs9/satz4: Anmerkungsziffer des RIS, kein Normtext.
@nicht-modelliert 10008147/p733/abs10: Erstreckung der Abs 7 bis 9 auf Vorsorgekassenbeiträge; die gerechneten Funktionen unterscheiden die Beitragsart nicht.
@nicht-modelliert 10008147/p733/abs12/satz3: Der Fonds kann in Jahresabrechnung zahlen; Befugnis.
@nicht-modelliert 10008147/p733/abs13: Keine Säumniszuschläge für Meldeverstöße Juni bis August 2020; verjährt.
@nicht-modelliert 10008147/p733/abs14/satz1: Erstreckung auf den Personenkreis des § 30a B-KUVG.
@nicht-modelliert 10008147/p733/abs14/satz2-5: Anmerkung des RIS zu Novellenanweisungen, kein Normtext.
@nicht-modelliert 10008147/p736/abs1: Außerkrafttreten eines Satzes von § 733 im März 2020.
@nicht-modelliert 10008147/p736/abs2: Behandlung pauschaler Reiseaufwandsentschädigungen bis Juni 2021; abgelaufen.
@nicht-modelliert 10008147/p737/abs1-6: Inkrafttretens- und Befristungsregeln zu § 41a und zu COVID-19-Risikoattesten von 2020.
@nicht-modelliert 10008147/p738/t1/satz1: Inkrafttreten mit 2021.
@nicht-modelliert 10008147/p738/t1/satz2: Inkrafttreten der Abs 7 bis 14 mit Juni 2020.
@nicht-modelliert 10008147/p746/abs1/satz1: Einleitung zum Inkrafttreten.
@nicht-modelliert 10008147/p746/abs1/z1-4: Inkrafttretensdaten; § 162 Abs 3 rückwirkend ab 2017.
@nicht-modelliert 10008147/p746/abs1a: Inkrafttreten einer Verfassungsbestimmung zur Anpassung 2021.
@nicht-modelliert 10008147/p746/abs2: Außerkrafttreten eines Absatzes von § 733 mit Mai 2020.
@nicht-modelliert 10008147/p746/abs3: Beitragsfreie Gutscheine nur bis Jänner 2021.
@nicht-modelliert 10008147/p746/abs5/satz1-3: Günstigkeit beim Wochengeld während Kurzarbeit, nur für die Dauer der Pandemie; Ansprüche nach § 102 verjährt.
@nicht-modelliert 10008147/p749/t1: Inkrafttreten mit 2021.
@nicht-modelliert 10008147/p751/abs1/satz1: Einleitung zum Inkrafttreten.
@nicht-modelliert 10008147/p751/abs1/z1-4: Inkrafttretensdaten von COVID-19-Test- und Stundungsregeln.
@nicht-modelliert 10008147/p751/abs2-3: Außerkrafttreten und Anwendungstag von Testregeln, mit Verlängerung längstens bis 2022.
@nicht-modelliert 10008147/p754/abs1-2: Inkrafttreten und Außerkrafttreten von COVID-19-Testregeln.
@nicht-modelliert 10008147/p755/t1/satz1: Einleitung zum Inkrafttreten.
@nicht-modelliert 10008147/p755/z1-2: Rückwirkendes Inkrafttreten von Impfregeln 2021.
@nicht-modelliert 10008147/p756/t1: Inkrafttreten mit Juni 2021.
@nicht-modelliert 10008147/p758/t1: Rückwirkendes Inkrafttreten mit September 2021.
@nicht-modelliert 10008147/p761/abs1/satz1: Einleitung zum Inkrafttreten.
@nicht-modelliert 10008147/p761/abs1/z1: Inkrafttreten mit 2022.
@nicht-modelliert 10008147/p761/abs2: Behandlung von Reiseaufwandsentschädigungen November und Dezember 2021; abgelaufen.
@nicht-modelliert 10008147/p761/abs3: Beitragsfreie Gutscheine nur bis Jänner 2022.
@nicht-modelliert 10008147/p768/abs1-2: Inkrafttreten und Befristung von Testregeln, längstens bis Juni 2023.
@nicht-modelliert 10008147/p769/t1: Rückwirkendes Inkrafttreten eines Kostenersatzes zum Teuerungsausgleich 2022.
@nicht-modelliert 10008147/p770/abs1-2: Befristete Testregel bis Juni 2023 und Inkrafttreten von § 718 Abs 7a.
@nicht-modelliert 10008147/p773/abs1-2: Inkrafttretensdaten von Freistellungs- und Entgeltregeln 2022.
@nicht-modelliert 10008147/p773/abs3/satz1: Außerkrafttreten der Regeln über Ausnahmebestätigungen 2022.
@nicht-modelliert 10008147/p773/abs3/satz2: Honorar für bis dahin ausgestellte Ausnahmebestätigungen; 2022 abzurechnen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 733, 746 ASVG, OGH RS0134278, RS0134282 | `asvg_zinssatz746_fenster`, `asvg_anfechtung_nur_abs7bis8c`, `asvg_ief_vier_jahre`

namespace AustrianLawLean.ASVG.BeitragsrueckstandCorona733

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Zinsen -/

/-- § 733 Abs 1, 2, 5 und 7 Satz 1: Sind die Beiträge eines Zeitraums am Tag verzugszinsenfrei gestundet? Nur Februar bis April
    2020, bis 30. Juni 2021; `betroffen`: Unternehmen nach Abs 1; sonst braucht es die Stundung auf Antrag (Abs 2). Für andere
    Zeiträume und spätere Tage sagt § 733 nichts (`offen`, § 59 ist zu prüfen).
    @key 10008147/p733/abs1
    @key 10008147/p733/abs2
    @key 10008147/p733/abs5/satz1
    @key 10008147/p733/abs5/satz2
    @key 10008147/p733/abs7/satz1 -/
def zinsfrei733 (betroffen stundungGewaehrt : Bool) (jahr monat : Nat) (tag : Datum) : Wertung :=
  if decide (jahr = 2020 ∧ 2 ≤ monat ∧ monat ≤ 4) && Datum.le tag ⟨2021, 6, 30⟩ && (betroffen || stundungGewaehrt)
  then .ja else .offen

/-- § 746 Abs 4: Hundertsatz der rückständigen Beiträge in Basispunkten am Tag: vom 1. Juli 2021 bis 30. September 2022
    Basiszinssatz plus 2 Prozentpunkte, sonst § 59 Abs 1 (`Verzugszinsen59.zinssatzBp`).
    @key 10008147/p746/abs4 -/
def zinssatzAmTag (tag : Datum) (basisBpAm : Datum → Option Int) : Option Int :=
  if Datum.le ⟨2021, 7, 1⟩ tag && Datum.le tag ⟨2022, 9, 30⟩ then (basisBpAm ⟨tag.jahr - 1, 10, 31⟩).map (· + 200)
  else Verzugszinsen59.zinssatzBp tag.jahr basisBpAm

/-- Mit Basiszinssatz −0,62 % (Beispielwert) gilt im Fenster 1,38 %, davor und danach 3,38 %. -/
theorem asvg_zinssatz746_fenster :
    zinssatzAmTag ⟨2021, 6, 30⟩ (fun _ => some (-62)) = some 338 ∧
    zinssatzAmTag ⟨2021, 7, 1⟩ (fun _ => some (-62)) = some 138 ∧
    zinssatzAmTag ⟨2022, 9, 30⟩ (fun _ => some (-62)) = some 138 ∧
    zinssatzAmTag ⟨2022, 10, 1⟩ (fun _ => some (-62)) = some 338 ∧
    zinssatzAmTag ⟨2022, 1, 1⟩ (fun d => if d = ⟨2021, 10, 31⟩ then some 0 else none) = some 200 ∧
    zinssatzAmTag ⟨2022, 1, 1⟩ (fun _ => none) = none := by decide +kernel

theorem asvg_zinsfrei733_grenzen :
    zinsfrei733 true false 2020 2 ⟨2021, 6, 30⟩ = .ja ∧ zinsfrei733 false true 2020 4 ⟨2020, 9, 1⟩ = .ja ∧
    zinsfrei733 false false 2020 3 ⟨2020, 9, 1⟩ = .offen ∧ zinsfrei733 true false 2020 1 ⟨2020, 9, 1⟩ = .offen ∧
    zinsfrei733 true false 2020 5 ⟨2020, 9, 1⟩ = .offen ∧ zinsfrei733 true false 2020 3 ⟨2021, 7, 1⟩ = .offen ∧
    zinsfrei733 true false 2021 3 ⟨2021, 6, 1⟩ = .offen := by decide

/-! ## § 733 Abs 9: Fälligkeit nach Auszahlung der Beihilfe oder Vergütung -/

/-- § 733 Abs 9 Satz 1: der 15. des zweiten Kalendermonats nach der Auszahlung.
    @key 10008147/p733/abs9/satz1 -/
def faelligNachVerguetung (auszahlung : Datum) : Datum :=
  let n := auszahlung.monat + 2
  ⟨auszahlung.jahr + (n - 1) / 12, (n - 1) % 12 + 1, 15⟩

/-- § 733 Abs 9 Satz 2 mit § 59 Abs 1: Bleibt die Einzahlung am Tag ohne Folgen? Drei Nachtage wie in
    `Faelligkeit58.einzahlungFolgenlos`, das von der Fälligkeit nach 15 Tagen aus rechnet.
    @key 10008147/p733/abs9/satz2 -/
def folgenlosNachVerguetung (auszahlung tag : Datum) : Wertung :=
  Faelligkeit58.einzahlungFolgenlos (Datum.ofTag ((faelligNachVerguetung auszahlung).toTag - 15)) tag

theorem asvg_faellig_nach_verguetung :
    faelligNachVerguetung ⟨2026, 10, 1⟩ = ⟨2026, 12, 15⟩ ∧ faelligNachVerguetung ⟨2026, 11, 30⟩ = ⟨2027, 1, 15⟩ ∧
    faelligNachVerguetung ⟨2026, 12, 31⟩ = ⟨2027, 2, 15⟩ ∧
    folgenlosNachVerguetung ⟨2026, 3, 5⟩ ⟨2026, 5, 18⟩ = .ja ∧
    folgenlosNachVerguetung ⟨2026, 3, 5⟩ ⟨2026, 5, 19⟩ = .nein ∧
    folgenlosNachVerguetung ⟨2026, 3, 5⟩ ⟨2026, 5, 29⟩ = .nein := by decide +kernel

/-! ## § 733 Abs 11: Anfechtung -/

/-- Unter welchen Absatz die bezahlten Beiträge fallen. -/
inductive Absatz where
  /-- Abs 7 bis 8c. -/
  | sieben_bis_8c
  /-- Abs 8d oder 9 oder Beiträge ohne Stundung und Raten. -/
  | sonst
  deriving DecidableEq, Repr

/-- § 733 Abs 11: Ist die Anfechtung ausgeschlossen (`ja`)? Nur Zahlungen während der Stundungs-, Teil- oder Ratenzeiträume
    nach Abs 7 bis 8c. Der Gesamttatbestand (Zahlung und Insolvenzeröffnung) muss nach dem 1. Jänner 2021 liegen (RS0134278);
    am Tag selbst offen. `nein` heißt nur, dass dieser Ausschluss nicht greift.
    @key 10008147/p733/abs11 -/
def anfechtungAusgeschlossen (a : Absatz) (waehrendZeitraum : Bool) (zahlung eroeffnung : Datum) : Wertung :=
  if a == .sonst || !waehrendZeitraum then .nein
  else
    let spaeter := if Datum.le zahlung eroeffnung then eroeffnung else zahlung
    if Datum.lt ⟨2021, 1, 1⟩ spaeter then .ja else if Datum.lt spaeter ⟨2021, 1, 1⟩ then .nein else .offen

theorem asvg_anfechtung_nur_abs7bis8c :
    anfechtungAusgeschlossen .sieben_bis_8c true ⟨2021, 3, 1⟩ ⟨2022, 1, 1⟩ = .ja ∧
    anfechtungAusgeschlossen .sonst true ⟨2021, 3, 1⟩ ⟨2022, 1, 1⟩ = .nein ∧
    anfechtungAusgeschlossen .sieben_bis_8c false ⟨2021, 3, 1⟩ ⟨2022, 1, 1⟩ = .nein ∧
    anfechtungAusgeschlossen .sieben_bis_8c true ⟨2020, 9, 1⟩ ⟨2021, 1, 2⟩ = .ja ∧
    anfechtungAusgeschlossen .sieben_bis_8c true ⟨2020, 9, 1⟩ ⟨2020, 12, 31⟩ = .nein ∧
    anfechtungAusgeschlossen .sieben_bis_8c true ⟨2020, 9, 1⟩ ⟨2021, 1, 1⟩ = .offen ∧
    anfechtungAusgeschlossen .sieben_bis_8c true ⟨2021, 2, 1⟩ ⟨2020, 12, 1⟩ = .ja := by decide +kernel

/-! ## § 733 Abs 12: Insolvenz -/

/-- § 733 Abs 12 Satz 1: Schuldet der Insolvenz-Entgelt-Fonds die Dienstnehmeranteile? Beitragszeiträume Februar 2020 bis
    Mai 2021, nach § 733 gestundet oder in offener Ratenzahlung, Rückstand höchstens vier Jahre vor der Eröffnung.
    @key 10008147/p733/abs12/satz1 -/
def iefSchuldet (jahr monat : Nat) (gestundetOderRaten : Bool) (rueckstandSeit eroeffnung : Datum) : Bool :=
  decide ((jahr = 2020 ∧ 2 ≤ monat ∧ monat ≤ 12) ∨ (jahr = 2021 ∧ 1 ≤ monat ∧ monat ≤ 5)) && gestundetOderRaten &&
    Datum.le eroeffnung (rueckstandSeit.plusJahre 4)

/-- § 733 Abs 12 Satz 2: Mit der Eröffnung oder Abweisung mangels Vermögens ist sofort zu zahlen; sonst zum vereinbarten Termin.
    @key 10008147/p733/abs12/satz2 -/
def faelligBeiInsolvenz (termin : Datum) (eroeffnung : Option Datum) : Datum :=
  match eroeffnung with
  | some e => if Datum.lt e termin then e else termin
  | none => termin

theorem asvg_ief_vier_jahre :
    iefSchuldet 2020 2 true ⟨2023, 6, 1⟩ ⟨2027, 6, 1⟩ = true ∧ iefSchuldet 2020 2 true ⟨2023, 6, 1⟩ ⟨2027, 6, 2⟩ = false ∧
    iefSchuldet 2021 5 true ⟨2024, 1, 1⟩ ⟨2026, 1, 1⟩ = true ∧ iefSchuldet 2021 6 true ⟨2024, 1, 1⟩ ⟨2026, 1, 1⟩ = false ∧
    iefSchuldet 2020 1 true ⟨2024, 1, 1⟩ ⟨2026, 1, 1⟩ = false ∧ iefSchuldet 2020 3 false ⟨2024, 1, 1⟩ ⟨2026, 1, 1⟩ = false ∧
    iefSchuldet 2020 12 true ⟨2024, 1, 1⟩ ⟨2026, 1, 1⟩ = true ∧ iefSchuldet 2020 13 true ⟨2024, 1, 1⟩ ⟨2026, 1, 1⟩ = false ∧
    iefSchuldet 2021 1 true ⟨2024, 1, 1⟩ ⟨2026, 1, 1⟩ = true ∧ iefSchuldet 2021 0 true ⟨2024, 1, 1⟩ ⟨2026, 1, 1⟩ = false := by
  decide +kernel

theorem asvg_faellig_insolvenz :
    faelligBeiInsolvenz ⟨2022, 9, 30⟩ (some ⟨2022, 3, 1⟩) = ⟨2022, 3, 1⟩ ∧
    faelligBeiInsolvenz ⟨2022, 9, 30⟩ (some ⟨2023, 3, 1⟩) = ⟨2022, 9, 30⟩ ∧
    faelligBeiInsolvenz ⟨2022, 9, 30⟩ none = ⟨2022, 9, 30⟩ := by decide

end AustrianLawLean.ASVG.BeitragsrueckstandCorona733

import AustrianLawLean.BDG.Urlaub
import AustrianLawLean.Grundlagen.Wertung

/-!
# Bundesbeamte: Verbrauch, Verfall, Erkrankung, Zusatz- und Heimaturlaub (§§ 67 bis 73, 77 BDG 1979)

Fassung: Gesetzesnummer `10008470`. § 67 (`NOR40088938`), § 68 (`NOR40250345`), § 69 (`NOR40220038`), § 70 (`NOR12098878`), § 71 (`NOR40103582`), § 72 (`NOR40211978`),
§ 73 (`NOR40250346`), § 77 (`NOR12106659`). Eine Novelle vom Dezember 2026 zu diesen Paragrafen ist nicht kundgemacht; die Fassungen zum
1. Jänner 2029 lauten gleich.
RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Beamten-Dienstrechtsgesetz 1979 (BDG 1979).
Personenkreis: Beamtinnen und Beamte des Bundes (nicht Vertragsbedienstete, Landes- und Gemeindebeamte, Richterinnen und Richter).

Zitate:
* **§ 69 Abs 1 BDG:** „Der Anspruch auf Erholungsurlaub verfällt, wenn die Beamtin oder der Beamte den Erholungsurlaub nicht bis zum 31. Dezember
  des dem Urlaubsjahr folgenden Kalenderjahres verbraucht hat. Ist der Verbrauch bis zu diesem Zeitpunkt aus dienstlichen Gründen, einem der
  Gründe des § 51 Abs. 2 erster Satz oder aufgrund eines Beschäftigungsverbotes nach dem MSchG nicht möglich, so tritt der Verfall erst mit
  Ablauf des folgenden Kalenderjahres ein.“
* **§ 72 Abs 1 und 2 BDG:** „… um 16 Stunden, wenn am 1. Juli des jeweiligen Kalenderjahres eine der folgenden Voraussetzungen gegeben ist: …
  erhöht sich bei einer Minderung der Erwerbsfähigkeit von mindestens 40 vH auf 32 Stunden, 50 vH auf 40 Stunden.“
* **§ 68 Abs 3 BDG:** „Abweichend von Abs. 1 kann die Beamtin oder der Beamte an einem Tag pro Kalenderjahr Erholungsurlaub einseitig in
  Anspruch nehmen („persönlicher Feiertag“). Die Beamtin oder der Beamte hat das Datum der Inanspruchnahme spätestens drei Monate im Vorhinein
  bekannt zu geben.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "BDG 1979 §69" --gericht Vwgh --text` (57 Treffer, die ersten zehn gezeigt, drei gelesen).
* **VwGH Ra 2022/12/0141 (ECLI:AT:VWGH:2025:RA2022120141.L01, Stammrechtssatz):** Keine Anhaltspunkte für eine planwidrige Regelungslücke der
  Hemmungstatbestände des § 69 BDG nach Ablauf einer zweijährigen Übertragungszeit. Das Modell kennt nur die genannten Gründe.
* **VwGH Ra 2022/12/0141 (ECLI:AT:VWGH:2025:RA2022120141.L02):** Der Verfall nach zwei Übertragungsjahren ist unionsrechtlich unbedenklich
  (zur Richtlinie 2003/88/EG). Unionsrecht wird nicht modelliert.
* **VwGH Ro 2022/12/0006 (ECLI:AT:VWGH:2023:RO2022120006.J01):** Die Dienstfreistellung für Angehörige der COVID-19-Risikogruppe ist keiner der
  Gründe des § 51 Abs 2 erster Satz; der Urlaubsanspruch verfällt nicht deshalb später.
Zu §§ 67, 68, 70 bis 73 und 77 nicht abgefragt.

## Annahmen und Lesarten

* § 68 Abs 2: Dienstmonate zählen vom Beginn des Dienstverhältnisses (Monatszeiträume, Klemmregel von `Datum.plusMonate`), nicht Kalendermonate.
* § 69: Die Karenz (Abs 2) verschiebt den nach Abs 1 geltenden Verfallstermin um die Tage der Karenz. Gegenlesart: zuerst verschieben, dann
  um ein Jahr verlängern; bei einer Karenz und einer Hinderung im selben Fall kann der Tag abweichen. Der Verfall ist kein Handlungsfristende;
  er rückt nicht auf den nächsten Werktag.
* § 68 Abs 3: „Spätestens drei Monate im Vorhinein“ ist vom Urlaubstag zurück gerechnet (Bekanntgabe plus drei Monate nicht nach dem Tag); ein
  Termin am Wochenende rückt nicht (keine Verschiebung von Rückwärtsfristen).
* § 73 Abs 3 und 5: Rundung ist nicht geregelt; das Modell gibt Brüche aus (Zähler und Nenner).

## Nicht modelliert

* Keine Dienstplan- oder Erwerbsfähigkeitsfeststellungen: Dienstplanstunden und der Grad der Minderung sind Eingaben.
* Ob Gründe zwingend dienstlich, Umstände besonders berücksichtigungswürdig oder Fehler grob fahrlässig sind, ist eine Wertung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 67 bis 73, 77 BDG (Vordienstzeiten, Festlegung, Verfall, Erkrankung, Zusatzurlaub, Heimaturlaub), VwGH Ra 2022/12/0141 | `bdg_zusatzurlaub_stufen`, `bdg_urlaub_verfaellt_nach_zwei_jahren`, `bdg_heranziehung_laesst_recht_konsumiert`

namespace AustrianLawLean.BDG.UrlaubVerbrauch

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.BDG.Urlaub

/-- Ausgang bei Ermessen und Anspruch. -/
inductive Gewaehrung where
  /-- Anspruch: ist zu gewähren. -/
  | anspruch
  /-- „kann“: möglich, Ermessen. -/
  | moeglich
  /-- Nach dieser Bestimmung ausgeschlossen. -/
  | ausgeschlossen
  /-- Nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-! ## Vordienstzeiten zum Bund (§ 67) -/

/-- § 67 Abs 1: Urlaubsausmaß im ersten Kalenderjahr. Ist ein Dienstverhältnis zum Bund unmittelbar vorangegangen (`vordienstBeginn`),
    zählt dessen Beginn; der dort für dieses Kalenderjahr verbrauchte Urlaub wird angerechnet.
    @key p67/abs1/satz1 @key p67/abs1/satz2 -/
def erstjahrAusmass (voll : Nat) (vordienstBeginn : Option Datum) (beginn ende : Datum) (verbraucht : Nat) : Nat :=
  eintrittsjahrAusmass voll (vordienstBeginn.getD beginn) ende - verbraucht

example : erstjahrAusmass 200 none ⟨2027, 11, 1⟩ ⟨2027, 12, 31⟩ 0 = 34 ∧
    erstjahrAusmass 200 (some ⟨2027, 1, 1⟩) ⟨2027, 11, 1⟩ ⟨2027, 12, 31⟩ 80 = 120 := by decide +kernel

/-- § 67 Abs 2: Ein Guthaben aus früheren Jahren darf verbraucht werden, außer es wäre auch bei Fortbestand des früheren Dienstverhältnisses
    schon verfallen. Ergebnis: verbrauchbare Stunden.
    @key p67/abs2/satz1 @key p67/abs2/satz2 -/
def altguthaben (guthaben : Nat) (beiFortbestandVerfallen : Bool) : Nat := if beiFortbestandVerfallen then 0 else guthaben

example : altguthaben 40 false = 40 ∧ altguthaben 40 true = 0 := by decide

/-! ## Festlegung und Verbrauch (§§ 68, 70, 77) -/

/-- § 68 Abs 1 Satz 2: Anspruch, die Hälfte ungeteilt zu verbrauchen, soweit keine zwingenden dienstlichen Gründe entgegenstehen.
    @key p68/abs1/satz2 -/
def anspruchHaelfteUngeteilt (zwingendeGruende : Wertung) : Gewaehrung :=
  match zwingendeGruende with
  | .nein => .anspruch
  | .ja => .ausgeschlossen
  | .offen => .offen

example : anspruchHaelfteUngeteilt .nein = .anspruch ∧ anspruchHaelfteUngeteilt .ja = .ausgeschlossen ∧
    anspruchHaelfteUngeteilt .offen = .offen := by decide

/-- Zahl der begonnenen Dienstmonate am Tag `tag` (der erste Monat beginnt mit `beginn`), höchstens 7 (mehr zählt hier nicht). -/
def dienstmonat (beginn tag : Datum) : Nat :=
  1 + ((List.range 6).filter fun k => Datum.le (Datum.plusMonate beginn (k + 1)) tag).length

/-- § 68 Abs 2: Bleibt der Verbrauch von insgesamt `stunden` Urlaubsstunden bis zum Tag `tag` innerhalb der Grenze der ersten sechs Monate?
    Ab dem siebten Dienstmonat greift die Grenze nicht mehr.
    @key p68/abs2 -/
def sechsMonatsGrenzeEingehalten (jahresausmass stunden : Nat) (beginn tag : Datum) : Bool :=
  decide (dienstmonat beginn tag = 7) || decide (stunden * 12 ≤ jahresausmass * dienstmonat beginn tag)

example : dienstmonat ⟨2027, 1, 15⟩ ⟨2027, 1, 15⟩ = 1 ∧ dienstmonat ⟨2027, 1, 15⟩ ⟨2027, 2, 14⟩ = 1 ∧
    dienstmonat ⟨2027, 1, 15⟩ ⟨2027, 2, 15⟩ = 2 ∧ dienstmonat ⟨2027, 1, 15⟩ ⟨2027, 7, 14⟩ = 6 ∧
    dienstmonat ⟨2027, 1, 15⟩ ⟨2027, 7, 15⟩ = 7 := by decide +kernel

example : sechsMonatsGrenzeEingehalten 240 40 ⟨2027, 1, 15⟩ ⟨2027, 2, 15⟩ = true ∧
    sechsMonatsGrenzeEingehalten 240 41 ⟨2027, 1, 15⟩ ⟨2027, 2, 15⟩ = false ∧
    sechsMonatsGrenzeEingehalten 240 120 ⟨2027, 1, 15⟩ ⟨2027, 7, 14⟩ = true ∧
    sechsMonatsGrenzeEingehalten 240 121 ⟨2027, 1, 15⟩ ⟨2027, 7, 14⟩ = false ∧
    sechsMonatsGrenzeEingehalten 240 240 ⟨2027, 1, 15⟩ ⟨2027, 7, 15⟩ = true := by decide +kernel

/-- § 68 Abs 3: einseitige Inanspruchnahme an einem Tag pro Kalenderjahr, Datum spätestens drei Monate im Vorhinein bekannt gegeben.
    `bereitsFestgelegt`: im selben Kalenderjahr schon einmal nach Abs 3 festgelegt.
    @key p68/abs3/satz1 @key p68/abs3/satz2 -/
def persoenlicherFeiertagMoeglich (bereitsFestgelegt : Bool) (bekanntgabe tag : Datum) : Bool :=
  !bereitsFestgelegt && Datum.le (Datum.plusMonate bekanntgabe 3) tag

example : persoenlicherFeiertagMoeglich false ⟨2027, 1, 1⟩ ⟨2027, 4, 1⟩ = true ∧
    persoenlicherFeiertagMoeglich false ⟨2027, 1, 2⟩ ⟨2027, 4, 1⟩ = false ∧
    persoenlicherFeiertagMoeglich true ⟨2027, 1, 1⟩ ⟨2027, 4, 1⟩ = false := by decide +kernel

/-- § 68 Abs 4 Satz 1: Heranziehung am persönlichen Feiertag: nur in den Dienstbereichen des § 48f Abs 2 Z 3 bis 7 und Abs 4 Z 2 oder bei
    besonderem öffentlichen Interesse, und nur wenn zur Aufrechterhaltung des Dienstbetriebes zwingend geboten.
    @key p68/abs4/satz1 -/
def heranziehungZulaessig (dienstbereich48f : Bool) (oeffentlichesInteresse zwingendGeboten : Wertung) : Wertung :=
  ((Wertung.ofBool dienstbereich48f).oder oeffentlichesInteresse).und zwingendGeboten

example : heranziehungZulaessig true .nein .ja = .ja ∧ heranziehungZulaessig false .ja .ja = .ja ∧
    heranziehungZulaessig false .nein .ja = .nein ∧ heranziehungZulaessig true .nein .nein = .nein ∧
    heranziehungZulaessig false .offen .ja = .offen ∧ heranziehungZulaessig true .nein .offen = .offen := by decide

/-- § 68 Abs 4 Satz 3: Ob das Recht des Kalenderjahres verbraucht ist; eine Heranziehung ändert daran nichts.
    @key p68/abs4/satz3 -/
def feiertagsrechtKonsumiert (festgelegt _herangezogen : Bool) : Bool := festgelegt

/-- Befund: Die Heranziehung gibt das Recht nicht zurück. -/
theorem bdg_heranziehung_laesst_recht_konsumiert (f : Bool) : feiertagsrechtKonsumiert f true = feiertagsrechtKonsumiert f false := rfl

example : feiertagsrechtKonsumiert true true = true ∧ feiertagsrechtKonsumiert false false = false := by decide

/-- § 70: Vorgriff auf den Urlaub des nächsten Jahres auf Antrag bei besonders berücksichtigungswürdigen Umständen („kann“).
    @key p70/t1 -/
def vorgriff (antrag : Bool) (umstaende : Wertung) : Gewaehrung :=
  if !antrag then .ausgeschlossen
  else match umstaende with
    | .ja => .moeglich
    | .nein => .ausgeschlossen
    | .offen => .offen

example : vorgriff true .ja = .moeglich ∧ vorgriff true .nein = .ausgeschlossen ∧ vorgriff true .offen = .offen ∧
    vorgriff false .ja = .ausgeschlossen := by decide

/-- § 77 Abs 2: Ersatz der unvermeidlichen Mehrauslagen nach abändernder Verfügung oder Rückberufung, soweit sie nicht nach § 15 RGV zu ersetzen
    sind; Ergebnis in Cent. Für Angehörige (§ 76 Abs 2) im gemeinsamen Haushalt nur, wenn ihnen Antritt oder Fortsetzung ohne den Beamten nicht
    zumutbar ist (`angehoerigeZumutbarOhne`).
    @key p77/abs2/satz1 @key p77/abs2/satz2 -/
def mehrauslagenErsatz (aenderungOderRueckruf : Bool) (eigene angehoerige nachRGV : Nat) (angehoerigeZumutbarOhne : Wertung) : Option Nat :=
  if !aenderungOderRueckruf then some 0
  else match angehoerigeZumutbarOhne with
    | .ja => some (eigene - nachRGV)
    | .nein => some (eigene - nachRGV + angehoerige)
    | .offen => if angehoerige = 0 then some (eigene - nachRGV) else none

example : mehrauslagenErsatz true 900 200 100 .ja = some 800 ∧ mehrauslagenErsatz true 900 200 100 .nein = some 1000 ∧
    mehrauslagenErsatz true 900 200 100 .offen = none ∧ mehrauslagenErsatz true 900 0 100 .offen = some 800 ∧
    mehrauslagenErsatz false 900 200 0 .nein = some 0 := by decide

/-! ## Verfall (§ 69) -/

/-- § 69 Abs 1 und 2: Verfallstermin (letzter Tag, an dem der Urlaub noch besteht). `verhindert`: Verbrauch bis 31. Dezember des Folgejahres aus
    dienstlichen Gründen, Gründen des § 51 Abs 2 erster Satz oder wegen eines Beschäftigungsverbotes nach dem MSchG nicht möglich;
    `karenzTage`: Tage einer Karenz nach MSchG oder VKG.
    @key p69/abs1/satz1 @key p69/abs1/satz2 @key p69/abs2 -/
def verfallstermin (urlaubsjahr : Nat) (verhindert : Bool) (karenzTage : Nat) : Datum :=
  Datum.plusTage ⟨urlaubsjahr + (if verhindert then 2 else 1), 12, 31⟩ karenzTage

example : verfallstermin 2027 false 0 = ⟨2028, 12, 31⟩ ∧ verfallstermin 2027 true 0 = ⟨2029, 12, 31⟩ ∧
    verfallstermin 2027 false 60 = ⟨2029, 3, 1⟩ := by decide +kernel

/-- § 69 Abs 1 bis 3: Ist der nicht verbrauchte Urlaub am Tag `tag` verfallen? Kein Verfall, wenn die Vorgesetzte oder der Vorgesetzte nicht nach
    § 45 Abs 1a auf die Inanspruchnahme hingewirkt hat (`hingewirkt` gleich nein).
    @key p69/abs3 -/
def verfallen (urlaubsjahr : Nat) (verhindert hingewirkt : Wertung) (karenzTage : Nat) (tag : Datum) : Wertung :=
  let spaet := verfallstermin urlaubsjahr true karenzTage
  let frueh := verfallstermin urlaubsjahr false karenzTage
  let nachTermin : Wertung :=
    match verhindert with
    | .ja => Wertung.ofBool (Datum.lt spaet tag)
    | .nein => Wertung.ofBool (Datum.lt frueh tag)
    | .offen => if Datum.lt spaet tag then .ja else if Datum.lt frueh tag then .offen else .nein
  nachTermin.und hingewirkt

/-- Befund: Ohne Hinderung verfällt der Urlaub 2027 nach dem 31. Dezember 2028, mit Hinderung erst nach dem 31. Dezember 2029; wer nicht zum
    Verbrauch angehalten wurde, verliert ihn nicht. -/
theorem bdg_urlaub_verfaellt_nach_zwei_jahren :
    verfallen 2027 .nein .ja 0 ⟨2028, 12, 31⟩ = .nein ∧ verfallen 2027 .nein .ja 0 ⟨2029, 1, 1⟩ = .ja ∧
    verfallen 2027 .ja .ja 0 ⟨2029, 12, 31⟩ = .nein ∧ verfallen 2027 .ja .ja 0 ⟨2030, 1, 1⟩ = .ja ∧
    verfallen 2027 .offen .ja 0 ⟨2029, 1, 1⟩ = .offen ∧ verfallen 2027 .offen .ja 0 ⟨2028, 12, 31⟩ = .nein ∧
    verfallen 2027 .offen .ja 0 ⟨2030, 1, 1⟩ = .ja ∧ verfallen 2027 .nein .nein 0 ⟨2035, 1, 1⟩ = .nein ∧
    verfallen 2027 .nein .offen 0 ⟨2029, 1, 1⟩ = .offen ∧ verfallen 2027 .nein .ja 60 ⟨2029, 3, 1⟩ = .nein ∧
    verfallen 2027 .nein .ja 60 ⟨2029, 3, 2⟩ = .ja := by decide +kernel

/-! ## Erkrankung während des Urlaubs (§ 71)

@nicht-modelliert p71/abs2/satz1: Mitteilungspflicht; wirkt über die Eingabe `mitteilungRechtzeitig`, die Nichterfüllung über § 71 Abs 2 letzter Satz
-/

/-- Die Umstände der Erkrankung. -/
structure Krankheit where
  /-- Dauer in Kalendertagen. -/
  dauerTage : Nat
  /-- Dienstplanstunden der Krankheitstage. -/
  dienstplanStunden : Nat
  /-- Vorsätzlich oder grob fahrlässig herbeigeführt. -/
  vorsatzOderGrob : Wertung
  /-- Unverzügliche Mitteilung nach dreitägiger Krankheitsdauer. -/
  unverzueglichGemeldet : Wertung
  /-- Gründe, die der Beamte nicht zu vertreten hat, hinderten die Mitteilung. -/
  unverschuldetVerhindert : Bool
  /-- Nachgeholt unmittelbar nach Wegfall der Hinderung. -/
  sofortNachgeholt : Wertung
  /-- Ärztliches Zeugnis oder Bestätigung des Versicherungsträgers ohne schuldhafte Verzögerung vorgelegt. -/
  zeugnis : Bool
  /-- Erkrankung während eines Urlaubs im Ausland (für im Ausland Dienstversehende zählt der Dienststellenstaat als Inland). -/
  imAusland : Bool
  /-- Behördliche Bestätigung, dass der Arzt zugelassen ist. -/
  behoerdlicheBestaetigung : Bool
  /-- Behandlung in einer Krankenanstalt mit Bestätigung der Anstalt. -/
  anstaltBestaetigung : Bool
  /-- Dem Erholungszweck widersprechende Erwerbstätigkeit, mit der die Erkrankung zusammenhängt. -/
  erwerbstaetigkeitUrsache : Wertung

/-- § 71 Abs 3: Zählt der Aufenthaltsstaat als Ausland? Für im Ausland bei einer Dienststelle des Bundes Verwendete, die dort wohnen, ist der Staat
    der Dienststelle Inland.
    @key p71/abs3 -/
def giltAlsAusland (ausserhalbOesterreichs dortDienstUndWohnsitz : Bool) : Bool := ausserhalbOesterreichs && !dortDienstUndWohnsitz

example : giltAlsAusland true false = true ∧ giltAlsAusland true true = false ∧ giltAlsAusland false false = false := by decide

/-- Rechtzeitigkeit der Mitteilung. @key p71/abs2/satz2 -/
def mitteilungRechtzeitig (k : Krankheit) : Wertung :=
  k.unverzueglichGemeldet.oder ((Wertung.ofBool k.unverschuldetVerhindert).und k.sofortNachgeholt)

/-- Nachweise: Zeugnis, bei Erkrankung im Ausland dazu die behördliche Bestätigung oder die der Krankenanstalt.
    @key p71/abs2/satz3 @key p71/abs2/satz4 @key p71/abs2/satz5 -/
def nachweisVollstaendig (k : Krankheit) : Bool :=
  k.zeugnis && (!k.imAusland || k.behoerdlicheBestaetigung || k.anstaltBestaetigung)

/-- § 71 Abs 1, 2, 4, 5: Auf das Urlaubsausmaß nicht anzurechnende Stunden; `none`, wenn eine Wertung offen ist und das Ergebnis davon abhängt.
    Gilt ebenso bei Dienstunfähigkeit infolge eines Unfalls (Abs 5).
    @key p71/abs1 @key p71/abs2/satz6 @key p71/abs4 @key p71/abs5 -/
def nichtAngerechnet (k : Krankheit) : Option Nat :=
  if decide (k.dauerTage ≤ 3) || !nachweisVollstaendig k then some 0
  else
    let w : Wertung := (k.vorsatzOderGrob.nicht.und k.erwerbstaetigkeitUrsache.nicht).und (mitteilungRechtzeitig k)
    match w with
    | .ja => some k.dienstplanStunden
    | .nein => some 0
    | .offen => none

/-- Muster: vier Kalendertage im Inland, alle Pflichten erfüllt. -/
def musterKrankheit : Krankheit :=
  { dauerTage := 4, dienstplanStunden := 32, vorsatzOderGrob := .nein, unverzueglichGemeldet := .ja, unverschuldetVerhindert := false,
    sofortNachgeholt := .nein, zeugnis := true, imAusland := false, behoerdlicheBestaetigung := false, anstaltBestaetigung := false,
    erwerbstaetigkeitUrsache := .nein }

example : nichtAngerechnet musterKrankheit = some 32 ∧ nichtAngerechnet { musterKrankheit with dauerTage := 3 } = some 0 ∧
    nichtAngerechnet { musterKrankheit with zeugnis := false } = some 0 ∧
    nichtAngerechnet { musterKrankheit with imAusland := true } = some 0 ∧
    nichtAngerechnet { musterKrankheit with imAusland := true, behoerdlicheBestaetigung := true } = some 32 ∧
    nichtAngerechnet { musterKrankheit with imAusland := true, anstaltBestaetigung := true } = some 32 ∧
    nichtAngerechnet { musterKrankheit with vorsatzOderGrob := .ja } = some 0 ∧
    nichtAngerechnet { musterKrankheit with vorsatzOderGrob := .offen } = none ∧
    nichtAngerechnet { musterKrankheit with erwerbstaetigkeitUrsache := .ja } = some 0 ∧
    nichtAngerechnet { musterKrankheit with unverzueglichGemeldet := .nein } = some 0 ∧
    nichtAngerechnet { musterKrankheit with unverzueglichGemeldet := .nein, unverschuldetVerhindert := true, sofortNachgeholt := .ja } = some 32 ∧
    nichtAngerechnet { musterKrankheit with unverzueglichGemeldet := .nein, sofortNachgeholt := .ja } = some 0 ∧
    nichtAngerechnet { musterKrankheit with unverzueglichGemeldet := .offen } = none := by decide

/-- § 71 Abs 6: Dasselbe bei notwendiger Pflege eines Angehörigen nach § 76 Abs 1 Z 1 und Abs 4 während des Urlaubs, mit dem Nachweis des
    Pflegebedarfs statt der Erkrankung des Beamten. Die Erwerbstätigkeit (Abs 4) spielt keine Rolle, weil Abs 6 nur die Abs 1 bis 3 nennt. Wie
    sich Vorsatz oder grobe Fahrlässigkeit (Abs 1) auf den Pflegefall übertragen, sagt Abs 6 nicht: dann `none` (offen).
    @key p71/abs6 -/
def nichtAngerechnetPflege (k : Krankheit) : Option Nat :=
  let ohneVorsatz := nichtAngerechnet { k with vorsatzOderGrob := .nein, erwerbstaetigkeitUrsache := .nein }
  if k.vorsatzOderGrob = .nein then ohneVorsatz else if ohneVorsatz = some 0 then some 0 else none

example : nichtAngerechnetPflege { musterKrankheit with erwerbstaetigkeitUrsache := .ja } = some 32 ∧
    nichtAngerechnetPflege { musterKrankheit with vorsatzOderGrob := .ja } = none ∧
    nichtAngerechnetPflege { musterKrankheit with vorsatzOderGrob := .ja, dauerTage := 2 } = some 0 ∧
    nichtAngerechnetPflege { musterKrankheit with dauerTage := 2 } = some 0 := by decide

/-! ## Zusatzurlaub bei Behinderung (§ 72) -/

/-- § 72 Abs 1 bis 3: Erhöhung des Urlaubsausmaßes in Stunden. `voraussetzungAmErstenJuli`: eine der Z 1 bis 4 ist am 1. Juli gegeben;
    `minderung`: Grad der Minderung der Erwerbsfähigkeit in vH (Abs 2); `blind`.
    @key p72/abs1/satz1 @key p72/abs1/z1 @key p72/abs1/z2 @key p72/abs1/z3 @key p72/abs1/z4 @key p72/abs2 @key p72/abs3 -/
def zusatzurlaub (voraussetzungAmErstenJuli blind : Bool) (minderung : Nat) : Nat :=
  if blind then 40
  else if !voraussetzungAmErstenJuli then 0
  else if 50 ≤ minderung then 40
  else if 40 ≤ minderung then 32
  else 16

/-- Befund: Die Stufen 16, 32 und 40 Stunden; ein blinder Beamter hat sie ohne weitere Voraussetzung. -/
theorem bdg_zusatzurlaub_stufen :
    zusatzurlaub true false 0 = 16 ∧ zusatzurlaub true false 39 = 16 ∧ zusatzurlaub true false 40 = 32 ∧
    zusatzurlaub true false 49 = 32 ∧ zusatzurlaub true false 50 = 40 ∧ zusatzurlaub false false 80 = 0 ∧
    zusatzurlaub false true 0 = 40 := by decide

/-! ## Heimaturlaub (§ 73) -/

/-- Dienstorte mit zwölf Monaten (§ 73 Abs 2 Z 1). -/
def orteZ1 : List String :=
  ["Abu Dhabi", "Abuja", "Addis Abeba", "Astana", "Bagdad", "Bangkok", "Brasilia", "Chengdu", "Dakar", "Damaskus", "Doha", "Guatemala City",
   "Hanoi", "Havanna", "Hongkong", "Islamabad", "Jakarta", "Kuala Lumpur", "Kuwait", "Manila", "Maskat", "Mexiko", "New Delhi", "Peking",
   "Riyadh", "Sao Paulo", "Shanghai", "Singapur", "Teheran", "Tripolis"]

/-- Dienstorte mit 18 Monaten (Z 2). -/
def orteZ2 : List String :=
  ["Algier", "Amman", "Ankara", "Beirut", "Bogota", "Buenos Aires", "Caracas", "Kairo", "Lima", "Nairobi", "Rabat", "Santiago de Chile",
   "Seoul", "Tokio"]

/-- § 73 Abs 2: erforderliche ununterbrochene Verwendungsdauer in Monaten an einem Dienstort außerhalb Europas.
    @key p73/abs2/satz1 @key p73/abs2/z1 @key p73/abs2/z2 @key p73/abs2/z3 -/
def verwendungsmonate (ort : String) : Nat := if orteZ1.contains ort then 12 else if orteZ2.contains ort then 18 else 24

/-- § 73 Abs 4: Ausmaß des Heimaturlaubs in Stunden.
    @key p73/abs4 -/
def heimaturlaubStunden (ort : String) : Nat :=
  if ["Abuja", "Astana", "Jakarta", "Maskat", "Riyadh"].contains ort then 320 else 240

example : verwendungsmonate "Bangkok" = 12 ∧ verwendungsmonate "Tokio" = 18 ∧ verwendungsmonate "Sydney" = 24 ∧
    heimaturlaubStunden "Riyadh" = 320 ∧ heimaturlaubStunden "Peking" = 240 ∧
    orteZ1.length = 30 ∧ orteZ2.length = 14 := by decide

/-- Wer § 73 unterfällt: Dienststelle des Bundes oder Vertretung Österreichs bei einer zwischenstaatlichen Einrichtung außerhalb Europas,
    nicht bei Entsendung nach § 1 KSE-BVG.
    @key p73/abs1 @key p73/abs8 -/
def unterfaellt73 (ausserhalbEuropas dienststelleOderVertreter kseEntsendung : Bool) : Bool :=
  ausserhalbEuropas && dienststelleOderVertreter && !kseEntsendung

example : unterfaellt73 true true false = true ∧ unterfaellt73 false true false = false ∧ unterfaellt73 true false false = false ∧
    unterfaellt73 true true true = false := by decide

/-- § 73 Abs 2: Anspruch auf Heimaturlaub (anstelle des Erholungsurlaubs) nach der ununterbrochenen Verwendungsdauer (Monate seit dem letzten
    Urlaub unter Entfall der Bezüge, weil ein Karenzurlaub sie unterbricht).
    @key p73/abs2/s1 -/
def heimaturlaubAnspruch (unter73 : Bool) (ort : String) (monateUnunterbrochen : Nat) : Nat :=
  if unter73 && decide (verwendungsmonate ort ≤ monateUnunterbrochen) then heimaturlaubStunden ort else 0

example : heimaturlaubAnspruch true "Bangkok" 12 = 240 ∧ heimaturlaubAnspruch true "Bangkok" 11 = 0 ∧
    heimaturlaubAnspruch true "Jakarta" 12 = 320 ∧ heimaturlaubAnspruch false "Jakarta" 12 = 0 := by decide

/-- § 73 Abs 3: Bei Versetzung an einen anderen Ort außerhalb Europas wird die restliche Dauer im Verhältnis der neuen zur alten Solldauer
    angerechnet. Ergebnis als Bruch (Monate, Zähler und Nenner).
    @key p73/abs3 -/
def angerechneteMonate (restMonate : Nat) (altOrt neuOrt : String) : Nat × Nat :=
  (restMonate * verwendungsmonate neuOrt, verwendungsmonate altOrt)

example : angerechneteMonate 6 "Bangkok" "Tokio" = (108, 12) ∧ angerechneteMonate 9 "Sydney" "Bangkok" = (108, 24) := by decide

/-- § 73 Abs 5: Versetzung nach Europa vor Ablauf der Solldauer: aliquoter Heimaturlaub (Stunden als Bruch), wenn die ununterbrochene Dauer an
    Orten der Z 1 mindestens acht Monate, an Orten der Z 2 oder 3 mindestens ein Jahr betrug; sonst keiner.
    @key p73/abs5 -/
def aliquoterHeimaturlaub (ort : String) (monate : Nat) : Nat × Nat :=
  let mindestens := if orteZ1.contains ort then 8 else 12
  if decide (mindestens ≤ monate) && decide (monate < verwendungsmonate ort) then
    (heimaturlaubStunden ort * monate, verwendungsmonate ort)
  else (0, 1)

example : aliquoterHeimaturlaub "Bangkok" 8 = (1920, 12) ∧ aliquoterHeimaturlaub "Bangkok" 7 = (0, 1) ∧
    aliquoterHeimaturlaub "Bangkok" 12 = (0, 1) ∧ aliquoterHeimaturlaub "Tokio" 11 = (0, 1) ∧
    aliquoterHeimaturlaub "Tokio" 12 = (2880, 18) := by decide

/-- § 73 Abs 6: Verringerung um bereits als Erholungsurlaub verbrauchte Stunden.
    @key p73/abs6 -/
def heimaturlaubNachAbzug (ausmass verbraucht : Nat) : Nat := ausmass - verbraucht

example : heimaturlaubNachAbzug 240 40 = 200 ∧ heimaturlaubNachAbzug 240 300 = 0 := by decide

example : dienstmonat ⟨2027, 1, 15⟩ ⟨2027, 9, 15⟩ = 7 ∧ verfallen 2027 .offen .ja 0 ⟨2029, 12, 31⟩ = .offen ∧
    heimaturlaubStunden "Abuja" = 320 := by decide +kernel

-- Mutation (tools/mutiere.py): `bdg_heranziehung_laesst_recht_konsumiert` hat keinen brechenden Mutanten, weil die Heranziehung nach dem Text
-- gerade nichts ändert; `orteZ1` und `orteZ2` sind Aufzählungen (Länge geprüft).

/-! ## Nicht gerechnet

@nicht-modelliert p68/abs1/satz1: Abwägung der dienstlichen Interessen mit den persönlichen Verhältnissen bei der Festlegung, ohne Rechtsfolge im Einzelfall
@nicht-modelliert p68/abs1/satz3: Anmerkung des RIS (Abs 1a außer Kraft), kein Normsatz
@nicht-modelliert p68/abs4/satz2: Das Urlaubsausmaß bleibt nach §§ 65 und 72 unverändert, eine Berechnung entfällt
@nicht-modelliert p68/abs4/satz4: Anmerkung des RIS (Abs 5 aufgehoben), kein Normsatz
@nicht-modelliert p73/abs7: Verweis: §§ 65 Abs 4 und 5, 66, 67, 68 Abs 1, 69 bis 72 und 77 gelten auch für den Heimaturlaub; die Funktionen gelten dafür gleich
@nicht-modelliert p77/abs1/satz1: Vorbehalt der abändernden Verfügung aus besonderen dienstlichen Rücksichten (Rechtsfolge in Abs 2)
@nicht-modelliert p77/abs1/satz2: Ordnungsvorschrift: Antritt oder Fortsetzung sobald der Dienst es zulässt
-/

end AustrianLawLean.BDG.UrlaubVerbrauch

import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.HGG.Verjaehrung
import AustrianLawLean.Grundlagen.Wertung

/-!
# Auslandszulagen- und -hilfeleistungsgesetz: Auslandseinsatzbereitschaft, Rückerstattung und Verjährung (§§ 25, 29, 31a AZHG)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Bundesrecht, Gesetzesnummer 10001585, abgerufen am 30. und 31. Dezember 2026: § 25 `NOR40048827` (seit 1. Dezember 2003),
§ 29 `NOR40134226` (seit 29. Dezember 2011), frühere Fassungen `NOR40048833` (ab 1. Dezember 2003), `NOR40067156` (ab 1. Juli 2005) und
`NOR40088926` (ab 1. Juli 2007), § 31a `NOR40172086` (seit 30. Juni 2015), § 34 `NOR40134228`.

* **§ 25 Abs 1:** Wer sich freiwillig meldet, erklärt die Bereitschaft, „innerhalb eines Zeitraumes von drei Jahren an Auslandseinsätzen in
  der Dauer von insgesamt mindestens sechs Monaten teilzunehmen“.
* **§ 25 Abs 2:** „Die freiwillige Meldung darf nicht an Bedingungen und Vorbehalte gebunden werden. Sie bedarf der Annahme.“
* **§ 25 Abs 3:** „Die Meldung der Weiterverpflichtung gilt als angenommen, wenn sie nicht binnen vier Wochen abgelehnt wird.“
* **§ 25 Abs 4:** Die Bereitschaft endet vorzeitig bei Ablehnung eines Einsatzes, bei Feststellung der mangelnden Eignung oder wenn „kein
  militärischer Bedarf an der Aufrechterhaltung der Auslandseinsatzbereitschaft vorliegt“.
* **§ 29 Abs 1:** Endet die Bereitschaft aus Gründen der Z 1 oder 2 vorzeitig, sind die Bereitstellungsprämien zurückzuzahlen: ohne jeden
  Auslandseinsatz „die seit Beginn ihres jeweiligen Verpflichtungszeitraumes“, mit Einsätzen von weniger als sechs Monaten „die seit
  Beendigung des letzten Auslandseinsatzes“ bezogenen.
* **§ 29 Abs 4 und 5:** keine Rückerstattung, wenn die mangelnde Eignung „auf Grund eines Dienstunfalls“ oder „auf Grund des Eintritts einer
  Schwangerschaft“ festgestellt wurde.
* **§ 31a Abs 1:** „Der Anspruch auf Leistungen verjährt, wenn er nicht innerhalb von drei Jahren geltend gemacht wird, nachdem die
  anspruchsbegründende Leistung erbracht worden oder der anspruchsbegründende Tatbestand entstanden ist.“
* **§ 31a Abs 2:** „Das Recht auf Rückforderung zu Unrecht entrichteter Leistungen verjährt nach drei Jahren ab ihrer Entrichtung.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

§ 25 gilt in der modellierten Fassung seit 1. Dezember 2003. § 29 Abs 4 (Dienstunfall) seit 1. Juli 2005 (`NOR40067156`), die Worte „ihrer
jeweiligen“ in Abs 1 seit 1. Juli 2007, Abs 5 (Schwangerschaft) seit 29. Dezember 2011. § 31a gilt seit 30. Juni 2015 (§ 34 und § 32 nennen
keine Übergangsregel für ältere Ansprüche). **Lesart:** Für die Ausnahmen des § 29 zählt der Tag, an dem die Bereitschaft endet.

## Rechtsprechung

VwGH-Rechtssätze, Stand der Sammlung vom 30. Dezember 2026.

* VwGH 9. 12. 2020, Ro 2020/12/0003 (ECLI:AT:VWGH:2020:RO2020120003.J01): Der Anspruch auf Rückerstattung der Prämien richtet sich nach
  § 29 Abs 1, nicht nach dem Übergenuss des Abs 2.
* VwGH 9. 12. 2020, Ro 2020/12/0003 (ECLI:AT:VWGH:2020:RO2020120003.J02): Die Prämien wurden zu Recht gezahlt; § 31a Abs 2 gilt für ihre
  Rückerstattung nicht, »eine Verjährung des Rückerstattungsanspruches betreffend die Bereitstellungsprämien nicht in Betracht«.
* VwGH 27. 4. 2017, Ra 2017/12/0030 (ECLI:AT:VWGH:2017:RA2017120030.L01): § 25 Abs 4 Z 2 stellt nur auf die Feststellung der mangelnden
  Eignung ab, nicht darauf, ob die Eignung erst nach Annahme der Meldung weggefallen ist.
* VwGH 21. 3. 2017, Ra 2017/12/0020 (ECLI:AT:VWGH:2017:RA2017120020.L01): Ein Ende nach § 25 Abs 4 Z 3 kann nur auf die beiden Fälle des
  Abs 6 gestützt werden.
* VwGH 25. 3. 2015, Ra 2014/12/0006 (ECLI:AT:VWGH:2015:RA2014120006.L01): Die mangelnde Eignung nach § 25 Abs 4 Z 2 umfasst nur persönliche
  Umstände; eine Dienstzuteilung zu einer Staatsanwaltschaft ist keiner.
* VwGH 30. 4. 2014, 2013/12/0123 (ECLI:AT:VWGH:2014:2013120123.X01 und .X02): Die Eignung kann auch wegen nicht krankheitswertiger Umstände der
  Psyche fehlen; ob Mobbing die Ursache war, ist im Verfahren nach § 25 Abs 5 für sich genommen ohne Bedeutung.
  Ob die Eignung fehlt, ist im Modell die Eingabe `ungeeignetFestgestellt`.
* VwGH 9. 9. 2016, 2013/12/0171 (ECLI:AT:VWGH:2016:2013120171.X02): Zu Recht empfangene Bereitstellungsprämien sind keine Übergenüsse.
* VwGH 15. 7. 2011, 2008/11/0181 (ECLI:AT:VWGH:2011:2008110181.X01 bis .X03): Wer die Freiwilligkeit zur Entsendung nicht mehr aufrecht hält, etwa
  durch Kündigung, ist ungeeignet nach § 25 Abs 4 Z 2; die Beweggründe sind unerheblich. Das gehört in die Eingabe `ungeeignetFestgestellt`.
* VwGH 16. 9. 2013, 2013/12/0072 (ECLI:AT:VWGH:2013:2013120072.X02 und .X08): Die Rückerstattung nach § 29 Abs 1 Z 1 verlangt kein Verschulden.
* VwGH 18. 9. 2012, 2010/11/0019 (ECLI:AT:VWGH:2012:2010110019.X01): Es zählen nur Einsätze während der jeweiligen Auslandseinsatzbereitschaft
  (Eingaben `einsatzGeleistet`, `einsatzMonate`).
* VwGH 23. 5. 2012, 2008/11/0040 (ECLI:AT:VWGH:2012:2008110040.X02): Auslandsübungen sind kein Auslandseinsatz im Sinn des § 29 Abs 1 Z 2; sie
  zählen bei `einsatzGeleistet` und `einsatzMonate` nicht.

## Befunde

* **Ohne Einsatz zahlt man ab Beginn zurück, mit einem kurzen Einsatz nur ab dessen Ende** (`kurzer_einsatz_weniger`; bewiesen nur für die
  Ablehnung und unter der Annahme, dass seit dem letzten Einsatz nicht mehr bezogen wurde als seit Beginn).
* **Ab sechs Monaten Einsatz insgesamt entfällt die Rückerstattung** (`sechs_monate_nichts`), ebenso wenn der militärische Bedarf wegfällt oder
  der Zeitraum abläuft (`ohne_bedarf_oder_zeitablauf_nichts`).
* **Die Rückerstattung der Prämien verjährt nicht** (VwGH Ro 2020/12/0003), die eines Übergenusses nach drei Jahren.
* **Raten und Stundung** kommen für die Rückzahlung in Betracht (§ 29 Abs 3 mit § 55 HGG 2001, Ermessen); ob bei Härte ganz abgesehen werden
  kann, ist für die Prämien offen, weil § 55 Abs 3 Satz 2 Übergenüsse nennt (`praemien_absehen_nie_sicher`).

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Fristende an einem freien Tag:** Bei den vier Wochen und den drei Jahren ist offen, ob sich das Ende auf den nächsten Werktag
  verschiebt; dazwischen `offen`.
* **Frühjahr 2020:** Berührt eine Frist den Zeitraum 22. März bis 30. April 2020, ist offen, ob sie nach den COVID-19-Gesetzen länger läuft.

## Nicht modelliert

* § 25 Abs 1 im Übrigen: Wer sich melden kann (Soldaten in Einheiten nach § 101a GehG), die freiwillige schriftliche Meldung und die
  Teilnahme an Einsätzen von mindestens sechs Monaten.
* § 34 Abs 1: Für vor dem 1. Jänner 2012 Entsandte gilt bis zum Ende ihrer Entsendung das bisherige Recht (berührt § 29 Abs 5).
* § 25 Abs 2 Satz 3 (Eignung und Bedarf bei der Annahme) und Abs 5 (Bescheid über das Ende).
* § 26 (Pflichten). Die Beträge sind brutto einzugeben (VwGH 2013/12/0072, ECLI:AT:VWGH:2013:2013120072.X03). Vollzug der Hereinbringung
  (Abzug, Vollstreckung nach dem VVG) und die Höhe von Raten.
* Die Fassungen vor dem 1. Dezember 2003 und die Zeit vor § 31a (`nichtModelliert` bzw. `none`).
* Die Bemessung der Prämien selbst (§§ 27, 28: `AZHG.Auslandszulage`); hier sind die bezogenen Beträge Eingaben.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 25, 29, 31a AZHG, VwGH Ro 2020/12/0003, Ra 2017/12/0030, Ra 2017/12/0020 | `kurzer_einsatz_weniger`, `sechs_monate_nichts`, `ohne_bedarf_oder_zeitablauf_nichts`

namespace AustrianLawLean.AZHG.Bereitschaft

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)

/-- Von diesem Tag an gilt § 25 in der modellierten Fassung. -/
def giltAb25 : Datum := ⟨2003, 12, 1⟩

/-- Berührt der Zeitraum von `von` bis `bis` die Zeit vom 22. März bis 30. April 2020? -/
def beruehrtFruehjahr2020 (von bis : Datum) : Bool :=
  Datum.le von ⟨2020, 4, 30⟩ && Datum.le ⟨2020, 3, 22⟩ bis

/-! ## § 25: Zeitraum und Weiterverpflichtung -/

/-- § 25 Abs 1 und 3: Jahre der Bereitschaft (nur die Dauer; Personenkreis, Meldung und die sechs Monate sind nicht Teil der Funktion) nach den Verlängerungen (je ein oder mehrere ganze Jahre). `none`: eine Verlängerung um 0 Jahre
ist keine.
@key 10001585/p25/abs1
@key 10001585/p25/abs3/satz1 -/
def bereitschaftJahre (verlaengerungen : List Nat) : Option Nat :=
  if verlaengerungen.all (fun n => decide (1 ≤ n)) then some (3 + verlaengerungen.sum) else none

/-- § 25 Abs 2: Die erste Meldung ist wirksam, wenn sie ohne Bedingung und Vorbehalt ist und angenommen wurde.
@key 10001585/p25/abs2/satz1
@key 10001585/p25/abs2/satz2
@nicht-modelliert 10001585/p25/abs2/satz3: Die Prüfung von Eignung und Bedarf ist eine Pflicht der Behörde vor der Annahme ohne eigene
Rechtsfolge; ob angenommen wurde, ist Eingabe `angenommen`. -/
def erstmeldungWirksam (bedingung angenommen : Bool) : Bool :=
  !bedingung && angenommen

/-- § 25 Abs 3: Gilt die schriftliche Meldung der Weiterverpflichtung als angenommen? Die erste Antwort ist die Ablehnung (Tag der Ablehnung,
sonst `none`), `heute` der Tag der Beurteilung. `none` des Ergebnisses: vor dem 1. Dezember 2003. Offen: die Frist läuft noch, das Ende fällt
auf einen freien Tag oder die Frist berührt das Frühjahr 2020 und die Antwort hängt an einer Verlängerung um bis zu 40 Tage. § 25 Abs 2 gilt mit: eine Meldung unter Bedingungen wird nicht angenommen.
@key 10001585/p25/abs3/satz2 -/
def weiterverpflichtungAngenommen (meldung : Datum) (bedingung : Bool) (ablehnung : Option Datum) (heute : Datum) : Option Wertung :=
  if Datum.lt meldung giltAb25 then none
  else if bedingung then some .nein
  else
    let ende := meldung.plusTage 28
    some (match ablehnung with
      | some a =>
        match rechtzeitigMitOderOhneVerschiebung ende a with
        | .ja => .nein
        | .nein => if beruehrtFruehjahr2020 meldung ende && rechtzeitigMitOderOhneVerschiebung (ende.plusTage 40) a != .nein then .offen else .ja
        | .offen => .offen
      | none =>
        if rechtzeitigMitOderOhneVerschiebung ende heute == .nein then
          (if beruehrtFruehjahr2020 meldung ende && rechtzeitigMitOderOhneVerschiebung (ende.plusTage 40) heute != .nein then .offen
           else .ja)
        else .offen)

/-! ## § 25 Abs 4 bis 6: vorzeitiges Ende -/

/-- § 25 Abs 4 und 6: Liegt „kein militärischer Bedarf“ vor? Nur in den beiden Fällen des Abs 6 (VwGH Ra 2017/12/0020): die Einheit ist
keine nach § 101a Abs 1 GehG mehr, oder an Funktion oder Verwendung innerhalb der Einheit besteht kein Bedarf.
@key 10001585/p25/abs6/satz1
@key 10001585/p25/abs6/z1
@key 10001585/p25/abs6/z2 -/
def keinMilitaerischerBedarf (einheitNichtMehr101a funktionOhneBedarf : Bool) : Bool :=
  einheitNichtMehr101a || funktionOhneBedarf

/-- Weshalb die Bereitschaft endet (§ 25 Abs 4; `zeitablauf`: der Zeitraum läuft ab). -/
inductive Ende where
  | ablehnung
  | ungeeignet (dienstunfall schwangerschaft : Bool)
  | keinBedarf
  | zeitablauf
  deriving DecidableEq, Repr

/-- § 25 Abs 4: die verwirklichten Gründe für ein vorzeitiges Ende, in der Reihenfolge des Gesetzes; eine leere Liste: keiner. Bei mehr als
einem Grund entscheidet, welcher zuerst eintrat (die Bereitschaft ist dann schon beendet). Das rechnet die Funktion nicht: Den ersten Grund
trägt man als `Verlauf.grund` ein.
@key 10001585/p25/abs4/satz1
@key 10001585/p25/abs4/z1
@key 10001585/p25/abs4/z2
@key 10001585/p25/abs4/z3
@nicht-modelliert 10001585/p25/abs5: Die Feststellung des Endes mit Bescheid ist eine Verfahrensform; das Ende selbst ist Ergebnis bzw.
Eingabe. -/
def endigungsgruende (abgelehnt ungeeignetFestgestellt dienstunfall schwangerschaft keinBedarf : Bool) : List Ende :=
  (if abgelehnt then [.ablehnung] else []) ++ (if ungeeignetFestgestellt then [.ungeeignet dienstunfall schwangerschaft] else []) ++
    (if keinBedarf then [.keinBedarf] else [])

/-! ## § 29: Rückerstattung der Bereitstellungsprämien -/

/-- Eingabe zu § 29 Abs 1. -/
structure Verlauf where
  /-- Tag, an dem die Bereitschaft endet. -/
  ende : Datum
  grund : Ende
  /-- Wurde während der jeweiligen Bereitschaft überhaupt ein Auslandseinsatz geleistet (keine Auslandsübung)? -/
  einsatzGeleistet : Bool
  /-- Vollendete Monate aller Auslandseinsätze während der jeweiligen Bereitschaft zusammen (ohne Übungen). -/
  einsatzMonate : Nat
  /-- Seit Beginn des jeweiligen Verpflichtungszeitraumes bezogene Prämien in Cent. -/
  seitBeginn : Nat
  /-- Seit Beendigung des letzten Auslandseinsatzes bezogene Prämien in Cent. -/
  seitLetztemEinsatz : Nat
  deriving Repr

/-- Ergebnis der Rückerstattung. -/
inductive Rueckerstattung where
  /-- Nach § 29 Abs 1 ist nichts zurückzuzahlen (andere Gründe bleiben unberührt). -/
  | nichts
  | betrag (cent : Nat)
  /-- Die Angaben widersprechen sich (Einsatzmonate ohne Einsatz, seit dem letzten Einsatz mehr als seit Beginn). -/
  | unmoeglich
  | nichtModelliert
  deriving DecidableEq, Repr

/-- § 29 Abs 4 und 5: Ist die Rückerstattung ausgeschlossen? Die Ausnahmen gelten ab ihrem jeweiligen Inkrafttreten.
@key 10001585/p29/abs4
@key 10001585/p29/abs5 -/
def ausgenommen (ende : Datum) : Ende → Bool
  | .ungeeignet unfall schwanger =>
    (unfall && Datum.le ⟨2005, 7, 1⟩ ende) || (schwanger && Datum.le ⟨2011, 12, 29⟩ ende)
  | _ => false

/-- § 29 Abs 1: Rückerstattung der Prämien.
@key 10001585/p29/abs1/satz1
@key 10001585/p29/abs1/s1
@key 10001585/p29/abs1/z1
@key 10001585/p29/abs1/z2
@nicht-modelliert 10001585/p34/abs1: Übergangsrecht für vor dem 1. Jänner 2012 Entsandte; die früheren Fassungen rechnet diese Funktion nicht nach
dem Tag der Entsendung.
@nicht-modelliert 10001585/p34/abs2: Wirkt nur auf die Anwendbarkeit des Abs 1 bei verlängerten Entsendungen. -/
def rueckerstattung (v : Verlauf) : Rueckerstattung :=
  if Datum.lt v.ende giltAb25 then .nichtModelliert
  else if (!v.einsatzGeleistet && decide (0 < v.einsatzMonate)) || decide (v.seitBeginn < v.seitLetztemEinsatz) then .unmoeglich
  else match v.grund with
    | .keinBedarf => .nichts
    | .zeitablauf => .nichts
    | g =>
      if ausgenommen v.ende g then .nichts
      else if !v.einsatzGeleistet then .betrag v.seitBeginn
      else if v.einsatzMonate < 6 then .betrag v.seitLetztemEinsatz
      else .nichts

/-- Wie die Rückzahlung erleichtert werden kann (§ 55 Abs 2 und 3 HGG 2001). -/
inductive Erleichterung where
  | raten
  | stundung
  | absehen
  deriving DecidableEq, Repr

/-- § 29 Abs 3: Bei der Hereinbringung der Bereitstellungsprämien ist § 55 HGG 2001 anzuwenden. Raten und Stundung sind Ermessen (`offen`;
ohne berücksichtigungswürdige Gründe `gruende` keine Stundung). Das Absehen „wegen besonderer Härte“ nennt in § 55 Abs 3 Satz 2 nur
Übergenüsse: ohne jeden Grund `nein`, sonst auch bei Härte `offen`.
@key 10001585/p29/abs3 -/
def praemienErleichterung : Erleichterung → (gruende : Wertung) → Wertung
  | .raten, _ => HGG.Verjaehrung.ratenMoeglich
  | .stundung, g => HGG.Verjaehrung.stundungMoeglich g
  | .absehen, g => match g with
    | .nein => .nein
    | _ => .offen

/-- Bei den Prämien ist ein Absehen nie sicher. -/
theorem praemien_absehen_nie_sicher (g : Wertung) : praemienErleichterung .absehen g ≠ .ja := by
  cases g <;> decide

/-- Für Raten kommt es nicht auf die Gründe an. -/
theorem raten_gruende_unerheblich (g h : Wertung) : praemienErleichterung .raten g = praemienErleichterung .raten h := rfl

example : praemienErleichterung .raten .nein = .offen ∧ praemienErleichterung .stundung .nein = .nein ∧
    praemienErleichterung .stundung .ja = .offen ∧ praemienErleichterung .absehen .nein = .nein ∧
    praemienErleichterung .absehen .ja = .offen := by decide
example : praemienErleichterung .absehen .ja ≠ .ja := praemien_absehen_nie_sicher _

/-- § 29 Abs 2: Wie viel von einem Übergenuss (Cent) ist zu ersetzen? Nichts bei gutem Glauben, sonst der ganze Betrag; `none`: Der gute Glaube
ist offen.
@key 10001585/p29/abs2 -/
def uebergenussZuErsetzen (betrag : Nat) (guterGlaube : Wertung) : Option Nat :=
  match guterGlaube with
  | .ja => some 0
  | .nein => some betrag
  | .offen => none

/-! ## § 31a: Verjährung -/

/-- Von diesem Tag an gilt § 31a. -/
def giltAb31a : Datum := ⟨2015, 6, 30⟩

/-- Ist eine Geltendmachung am Tag `tag` innerhalb von drei Jahren ab `von`? Am Ende an einem freien Tag und wenn die Frist das Frühjahr 2020
berührt, ist offen. -/
def innerhalbDreiJahren (von tag : Datum) : Wertung :=
  let ende := von.plusJahre 3
  match rechtzeitigMitOderOhneVerschiebung ende tag with
  | .ja => .ja
  | w =>
    if beruehrtFruehjahr2020 von ende then
      (if rechtzeitigMitOderOhneVerschiebung (ende.plusTage 40) tag == .nein then w else .offen)
    else w

/-- § 31a Abs 4: Nach dem rechnerischen Fristende steht die Verjährung nur fest, wenn weder gehemmt noch unterbrochen wurde. Wie lange eine
Hemmung oder Unterbrechung hinausschiebt, rechnet das Modell nicht; dann ist offen. `w`: rechtzeitig (`ja` kommt hier nicht an). -/
def nachFristende (w hemmungOderUnterbrechung : Wertung) : Wertung :=
  match hemmungOderUnterbrechung with
  | .nein => w.nicht
  | _ => .offen

/-- § 31a Abs 1 und 4: Ist der Anspruch auf eine Leistung verjährt? Entstanden vor dem 30. Juni 2015: `none`. Eine Hemmung oder Unterbrechung
nach bürgerlichem Recht (Abs 4) ist eine Wertung; ein Antrag im Verwaltungsverfahren steht der Klage gleich und zählt als Geltendmachung.
@key 10001585/p31a/abs1
@key 10001585/p31a/abs4 -/
def anspruchVerjaehrt (entstanden geltend : Datum) (hemmungOderUnterbrechung : Wertung) : Option Wertung :=
  if Datum.lt entstanden giltAb31a then none
  else some (match innerhalbDreiJahren entstanden geltend with
    | .ja => .nein
    | w => nachFristende w hemmungOderUnterbrechung)

/-- Was zurückgefordert wird. -/
inductive Forderung where
  /-- Zu Unrecht entrichtete Leistungen (§ 29 Abs 2, § 31a Abs 2). -/
  | uebergenuss
  /-- Zu Recht gezahlte Bereitstellungsprämien (§ 29 Abs 1). -/
  | praemien
  deriving DecidableEq, Repr

/-- § 31a Abs 2 und 4: Ist das Recht auf Rückforderung verjährt? Für Prämien nach § 29 Abs 1 nie (VwGH Ro 2020/12/0003; die Antwort hängt nicht vom Tag ab, auf frühere Fassungen ist die Entscheidung nicht geprüft).
@key 10001585/p31a/abs2 -/
def rueckforderungVerjaehrt (f : Forderung) (entrichtet geltend : Datum) (hemmungOderUnterbrechung : Wertung) : Option Wertung :=
  match f with
  | .praemien => some .nein
  | .uebergenuss =>
    if Datum.lt entrichtet giltAb31a then none
    else some (match innerhalbDreiJahren entrichtet geltend with
      | .ja => .nein
      | w => nachFristende w hemmungOderUnterbrechung)

/-- § 31a Abs 3: Was trotz Verjährung geleistet wurde, kann nicht zurückgefordert werden. Steht die Verjährung nicht fest, gibt diese
Bestimmung keine Antwort.
@key 10001585/p31a/abs3 -/
def rueckforderbarNachZahlung (verjaehrt : Wertung) : Wertung :=
  match verjaehrt with
  | .ja => .nein
  | _ => .offen

/-! ## Sätze -/

/-- Ohne Einsatz ist mehr (oder gleich viel) zurückzuzahlen als mit einem kurzen Einsatz. Nur für die Ablehnung; dass seit dem letzten
Einsatz nicht mehr bezogen wurde als seit Beginn, ist die Annahme `hb`. -/
theorem kurzer_einsatz_weniger (v : Verlauf) (h : giltAb25.le v.ende = true) (hg : v.grund = .ablehnung)
    (hb : v.seitLetztemEinsatz ≤ v.seitBeginn) (hm : v.einsatzMonate < 6) :
    ∃ a b, rueckerstattung { v with einsatzGeleistet := false, einsatzMonate := 0 } = .betrag a ∧
      rueckerstattung { v with einsatzGeleistet := true } = .betrag b ∧ b ≤ a := by
  have hl : Datum.lt v.ende giltAb25 = false := by
    simp [Datum.lt, Datum.le] at h ⊢; omega
  refine ⟨v.seitBeginn, v.seitLetztemEinsatz, ?_, ?_, hb⟩
  · simp [rueckerstattung, hl, hg, ausgenommen, Nat.not_lt.mpr hb]
  · simp [rueckerstattung, hl, hg, ausgenommen, Nat.not_lt.mpr hb, hm]

/-- Wurde ein Einsatz geleistet und erreichen die Einsätze zusammen sechs Monate, ist nach Abs 1 nie ein Betrag zurückzuzahlen. -/
theorem sechs_monate_nichts (v : Verlauf) (h : 6 ≤ v.einsatzMonate) (he : v.einsatzGeleistet = true) :
    ∀ c, rueckerstattung v ≠ .betrag c := by
  intro c
  unfold rueckerstattung
  repeat' split
  all_goals first | omega | simp_all

/-- Fällt der Bedarf weg oder läuft der Zeitraum ab, ist nach Abs 1 nie ein Betrag zurückzuzahlen. -/
theorem ohne_bedarf_oder_zeitablauf_nichts (v : Verlauf) (h : v.grund = .keinBedarf ∨ v.grund = .zeitablauf) :
    ∀ c, rueckerstattung v ≠ .betrag c := by
  intro c
  unfold rueckerstattung
  rcases h with h | h <;> repeat' split
  all_goals simp_all

/-- Die Prämienrückforderung verjährt an keinem Tag (entfaltet nur die Festlegung in `rueckforderungVerjaehrt`; Grund ist VwGH Ro 2020/12/0003). -/
theorem praemien_verjaehren_nicht (entrichtet geltend : Datum) (w : Wertung) :
    rueckforderungVerjaehrt .praemien entrichtet geltend w = some .nein := rfl

/-! ## Beispiele -/

/-- Muster: Ablehnung am 1. März 2024 ohne Einsatz, Prämien seit Beginn 6 000 Euro. -/
def musterVerlauf : Verlauf :=
  { ende := ⟨2024, 3, 1⟩, grund := .ablehnung, einsatzGeleistet := false, einsatzMonate := 0,
    seitBeginn := 600000, seitLetztemEinsatz := 0 }

example : bereitschaftJahre [] = some 3 ∧ bereitschaftJahre [1] = some 4 ∧ bereitschaftJahre [2, 1] = some 6 ∧ bereitschaftJahre [0] = none := by
  decide
example : erstmeldungWirksam false true = true ∧ erstmeldungWirksam true true = false ∧ erstmeldungWirksam false false = false := by decide
-- Meldung Montag, 5. Februar 2024: vier Wochen enden Montag, 4. März 2024.
example : weiterverpflichtungAngenommen ⟨2024, 2, 5⟩ false (some ⟨2024, 3, 4⟩) ⟨2024, 4, 1⟩ = some .nein ∧
    weiterverpflichtungAngenommen ⟨2024, 2, 5⟩ false (some ⟨2024, 3, 5⟩) ⟨2024, 4, 1⟩ = some .ja ∧
    weiterverpflichtungAngenommen ⟨2024, 2, 5⟩ false none ⟨2024, 3, 4⟩ = some .offen ∧
    weiterverpflichtungAngenommen ⟨2024, 2, 5⟩ false none ⟨2024, 3, 5⟩ = some .ja ∧
    weiterverpflichtungAngenommen ⟨2024, 2, 5⟩ true none ⟨2024, 4, 1⟩ = some .nein := by decide +kernel
-- Ende am Sonntag, 3. März 2024: am Montag, 4. März, ist offen.
example : weiterverpflichtungAngenommen ⟨2024, 2, 4⟩ false (some ⟨2024, 3, 4⟩) ⟨2024, 4, 1⟩ = some .offen := by decide +kernel
example : weiterverpflichtungAngenommen ⟨2003, 11, 30⟩ false none ⟨2004, 4, 1⟩ = none ∧
    weiterverpflichtungAngenommen ⟨2020, 3, 2⟩ false none ⟨2020, 4, 15⟩ = some .offen ∧
    weiterverpflichtungAngenommen ⟨2020, 3, 2⟩ false none ⟨2020, 6, 1⟩ = some .ja := by decide +kernel
example : keinMilitaerischerBedarf false false = false ∧ keinMilitaerischerBedarf true false = true ∧
    keinMilitaerischerBedarf false true = true := by decide
example : endigungsgruende false false false false false = [] ∧
    endigungsgruende true true true false true = [.ablehnung, .ungeeignet true false, .keinBedarf] ∧
    endigungsgruende false true true false false = [.ungeeignet true false] ∧
    endigungsgruende false false false false true = [.keinBedarf] := by decide
example : rueckerstattung musterVerlauf = .betrag 600000 := by decide +kernel
example : rueckerstattung { musterVerlauf with einsatzGeleistet := true, einsatzMonate := 5, seitLetztemEinsatz := 100000 } = .betrag 100000 ∧
    rueckerstattung { musterVerlauf with einsatzGeleistet := true, einsatzMonate := 6, seitLetztemEinsatz := 100000 } = .nichts ∧
    rueckerstattung { musterVerlauf with grund := .keinBedarf } = .nichts ∧
    rueckerstattung { musterVerlauf with einsatzMonate := 2 } = .unmoeglich ∧
    rueckerstattung { musterVerlauf with seitLetztemEinsatz := 600001 } = .unmoeglich := by decide +kernel
-- Dienstunfall seit 1. Juli 2005, Schwangerschaft seit 29. Dezember 2011.
example : rueckerstattung { musterVerlauf with ende := ⟨2005, 6, 30⟩, grund := .ungeeignet true false } = .betrag 600000 ∧
    rueckerstattung { musterVerlauf with ende := ⟨2005, 7, 1⟩, grund := .ungeeignet true false } = .nichts ∧
    rueckerstattung { musterVerlauf with ende := ⟨2011, 12, 28⟩, grund := .ungeeignet false true } = .betrag 600000 ∧
    rueckerstattung { musterVerlauf with ende := ⟨2011, 12, 29⟩, grund := .ungeeignet false true } = .nichts ∧
    rueckerstattung { musterVerlauf with grund := .ungeeignet false false } = .betrag 600000 ∧
    rueckerstattung { musterVerlauf with ende := ⟨2003, 11, 30⟩ } = .nichtModelliert := by decide +kernel
example : uebergenussZuErsetzen 500 .ja = some 0 ∧ uebergenussZuErsetzen 500 .nein = some 500 ∧ uebergenussZuErsetzen 500 .offen = none := by
  decide
-- Entstanden am Donnerstag, 2. März 2023; drei Jahre enden am Montag, 2. März 2026.
example : anspruchVerjaehrt ⟨2023, 3, 2⟩ ⟨2026, 3, 2⟩ .nein = some .nein ∧
    anspruchVerjaehrt ⟨2023, 3, 2⟩ ⟨2026, 3, 3⟩ .nein = some .ja ∧
    anspruchVerjaehrt ⟨2023, 3, 2⟩ ⟨2026, 3, 3⟩ .offen = some .offen ∧
    anspruchVerjaehrt ⟨2023, 3, 2⟩ ⟨2026, 3, 3⟩ .ja = some .offen ∧
    anspruchVerjaehrt ⟨2015, 6, 29⟩ ⟨2026, 3, 3⟩ .nein = none := by decide +kernel
-- Frühjahr 2020: Ende am 1. April 2020, am Tag danach offen, nach Ablauf der Verlängerung verjährt.
example : anspruchVerjaehrt ⟨2017, 4, 1⟩ ⟨2020, 4, 2⟩ .nein = some .offen ∧
    anspruchVerjaehrt ⟨2017, 4, 1⟩ ⟨2020, 6, 30⟩ .nein = some .ja := by decide +kernel
example : rueckforderungVerjaehrt .uebergenuss ⟨2023, 3, 2⟩ ⟨2026, 3, 3⟩ .nein = some .ja ∧
    rueckforderungVerjaehrt .praemien ⟨2023, 3, 2⟩ ⟨2036, 3, 3⟩ .nein = some .nein ∧
    rueckforderungVerjaehrt .uebergenuss ⟨2015, 6, 29⟩ ⟨2016, 1, 4⟩ .nein = none := by decide +kernel
example : rueckforderbarNachZahlung .ja = .nein ∧ rueckforderbarNachZahlung .nein = .offen ∧ rueckforderbarNachZahlung .offen = .offen := by decide
example : ∃ a b, rueckerstattung { musterVerlauf with einsatzGeleistet := false, einsatzMonate := 0 } = .betrag a ∧
    rueckerstattung { musterVerlauf with einsatzGeleistet := true } = .betrag b ∧ b ≤ a :=
  kurzer_einsatz_weniger musterVerlauf (by decide) rfl (by decide) (by decide)
example : ∀ c, rueckerstattung { musterVerlauf with einsatzGeleistet := true, einsatzMonate := 6 } ≠ .betrag c :=
  sechs_monate_nichts _ (by decide) rfl
example : ∀ c, rueckerstattung { musterVerlauf with grund := .zeitablauf } ≠ .betrag c :=
  ohne_bedarf_oder_zeitablauf_nichts _ (Or.inr rfl)
example : rueckforderungVerjaehrt .praemien ⟨2016, 1, 4⟩ ⟨2026, 1, 4⟩ .offen = some .nein :=
  praemien_verjaehren_nicht _ _ _

end AustrianLawLean.AZHG.Bereitschaft

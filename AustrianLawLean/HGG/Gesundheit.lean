import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.HemmungFruehjahr2020

/-!
# Heeresgebühren: ärztliche Behandlung, Bestattung und Ersatzansprüche (§§ 18 bis 21, § 61 Abs 5 HGG 2001)

Fassung: RIS, geltende Fassung am 25. Dezember 2026, CC BY 4.0. Heeresgebührengesetz 2001 (HGG 2001), BGBl. I Nr. 31/2001,
Gesetzesnummer `20001214`: § 18 (`NOR40218285`), § 19 (`NOR40214953`), § 20 (`NOR40017188`), § 21 (`NOR40218286`), § 61
(`NOR40262487`). Zum Vergleich gelesen: die Fassung mit Stichtag 1. Jänner 2010 der §§ 18, 19 und 21.

## Geltungsbeginn

Jede Funktion bekommt einen Stichtag und sagt für frühere Tage als den abgebildeten Wortlaut `none`. §§ 18 Abs 1 bis 5, 19 Abs 1 bis
4 und 21 haben in der Fassung zum 1. 1. 2010 denselben Regelungsinhalt (geändert sind Bezeichnungen: des Ministers und der
Versicherungsanstalt); frühere Tage sind nicht gelesen. § 19 Abs 5 wurde zuletzt mit 1. 1. 2014 geändert (§ 60 Abs 2p).
§ 20 gilt in dieser Fassung seit 1. 4. 2001.

Zitate:
* **§ 18 Abs 4 (letzter Satz):** „Ein während eines Wehrdienstes durch einen Militärarzt festgestellter Anspruch auf
  Zahnersatz kann bis spätestens sechs Monate nach der Entlassung aus diesem Wehrdienst geltend gemacht werden.“
* **§ 18 Abs 5 (letzter Satz):** „Für die Entbindung ist die Anstaltspflege in einer Krankenanstalt für höchstens zehn Tage
  zu gewähren.“
* **§ 19 Abs 2 (Satz 4):** „Sie darf nicht verweigert werden für die Behandlung solcher Erkrankungen oder Verletzungen, durch
  die eine schwere Gesundheitsschädigung mit bleibenden Dauerfolgen entstehen könnte, oder für die Fortsetzung einer vor
  Antritt des Wehrdienstes begonnenen Behandlung.“
* **§ 19 Abs 4 (Satz 1 und 2):** „Die Kosten, die Anspruchsberechtigten durch eine ärztliche Behandlung im Falle des Abs. 2
  Z 1 erwachsen, sind von ihnen selbst zu tragen.“ „Im Falle des Abs. 2 Z 2 sind diese Kosten den Anspruchsberechtigten vom
  Bund bis zur Höhe der für die Versicherungsanstalt öffentlich Bediensteter, Eisenbahnen und Bergbau geltenden Kostensätze
  zu ersetzen.“
* **§ 19 Abs 5 (Satz 1):** „Auf Personen im Ausbildungsdienst sind ab dem 13. Monat dieser Wehrdienstleistung § 18 Abs. 1
  bis 5 über die ärztliche Behandlung der Anspruchsberechtigten sowie Abs. 1 bis 4 über Sonderfälle dieser ärztlichen
  Behandlung nicht anzuwenden.“
* **§ 20 (Satz 2 und 3):** „Ist der Todesort im Ausland gelegen und hat der Anspruchsberechtigte sich nicht aus dienstlichen
  Gründen im Ausland befunden, so gebühren die Überführungskosten erst ab der Staatsgrenze. Ist der Bestattungsort im Ausland
  gelegen, so gebühren, sofern der Verstorbene nicht am Ort seines früheren Hauptwohnsitzes bestattet wird, die
  Überführungskosten nur bis zur Staatsgrenze.“
* **§ 21 Abs 2 (Satz 1, Auszug):** „innerhalb von drei Jahren ab Eintritt des Ereignisses Rückersatz begehren.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

* BVwG 14. 3. 2017, W203 2121787-1 (ECLI:AT:BVWG:2017:W203.2121787.1.00), zu § 18 Abs 4: Die Beschwerde eines Teilnehmers
  einer eintägigen Waffenübung, der erst am Folgetag beim Zahnarzt war, gegen die Ablehnung des Zahnersatzes wurde
  abgewiesen. Die Funktionen rechnen daraus nichts.
* BVwG 2. 8. 2018, W208 2200828-1 (ECLI:AT:BVWG:2018:W208.2200828.1.00), zur Sechsmonatsfrist des § 43 bei durchgehend
  geleisteten Wehrdiensten; auf die Frist des § 18 Abs 4 (‚aus diesem Wehrdienst‘) nicht übertragen.
* Keine Treffer: die Rechtssätze von OGH und VwGH zu ‚HGG 2001 §18, §19, §20, §21‘, abgefragt am 25. 12. 2026
  (Entscheidungstexte dieser Gerichte nicht durchsucht).

**Annahmen.** Die Person ist anspruchsberechtigt (§ 1 Abs 1) und die Zeit in die Dienstzeit einzurechnen (§ 2 Abs 1, Abs 2
Z 2 bei Desertion); das prüfen die Funktionen nicht.

## Lesarten

1. Sechs Monate (§ 18 Abs 4) und drei Jahre (§ 21 Abs 2) enden rechnerisch am gleich bezeichneten Tag (fehlt er, am
   Monatsletzten). Bei § 18 Abs 4 (eine Handlung) rückt ein Ende am Samstag, Sonntag oder Feiertag auf den nächsten Werktag
   (§ 33 Abs 2 AVG, Art 5 EuFrÜb); am Karfreitag und 24. Dezember gehen beide auseinander (`offen`). Bei der Ausschlussfrist des
   § 21 Abs 2 ist offen, ob überhaupt verschoben wird (§ 903 ABGB, Art 5 EuFrÜb oder gar nicht).
2. § 19 Abs 5: Der 13. Monat beginnt zwölf Monate nach Beginn des Ausbildungsdienstes.
3. § 19 Abs 4: Liegt eine Behandlung in der dienstfreien Zeit und mit schriftlicher Zustimmung, sagt der Text nicht, ob Z 1
   oder Z 2 die Kosten regelt (`none`); „jedenfalls mit schriftlicher Zustimmung“ spricht für Z 2, ist aber nicht entschieden.
4. § 19 Abs 3 Z 2: Der Bund trägt den vereinbarten Kostensatz; gibt es keinen, die tatsächlichen Kosten.
5. **COVID-19, § 18 Abs 4:** § 2 Abs 1 Z 1 des Verwaltungsrechtlichen COVID-19-Begleitgesetzes (`NOR40222503`): „Die Zeit vom
   22. März 2020 bis zum Ablauf des 30. April 2020 wird nicht eingerechnet“ in die Zeit, in der ein verfahrenseinleitender Antrag zu
   stellen ist. Die Geltendmachung bei der Behörde rechnet das Modell als solchen Antrag; wo die Zählungen der nicht eingerechneten
   Tage auseinandergehen, `offen`.
6. **COVID-19, § 21 Abs 2:** § 2 Abs 1 COVID-19-VwBG betrifft Verwaltungssachen. § 2 1. COVID-19-JuBG (`NOR40221458`) nimmt dieselbe
   Zeit aus der Frist aus, in der „bei einem Gericht eine Klage oder ein Antrag zu erheben oder eine Erklärung abzugeben ist“. Ob das
   Begehren nach § 21 Abs 2 bei Gericht zu erheben sein muss, sagt der Satz nicht: wo die Verlängerung das Ergebnis ändert, `offen`.
   § 6 AHG ändert die Dreijahresfrist nicht (Abs 1 betrifft Ersatzansprüche des Geschädigten, Abs 2 ist ausgenommen).

## Befunde

* Außerhalb der Fälle des § 19 Abs 1 ist eine Behandlung in der dienstfreien Zeit ohne schriftliche Zustimmung selbst zu
  zahlen (`bundErsetztAbs2`); mit Zustimmung ersetzt der Bund
  höchstens den Kostensatz, ohne vorgesehenen Kostensatz die tatsächlichen Kosten (`zustimmung_hoechstens`).
* Die Verweigerung der Zustimmung ist bei drohender schwerer Dauerschädigung und bei Fortsetzung einer vor dem Wehrdienst
  begonnenen Behandlung ausgeschlossen (`fortsetzung_nie_verweigern`).

## Nicht modelliert

* @nicht-modelliert 20001214/p18/abs2: Aufzählung der drei Teile der Behandlung, ohne eigene Voraussetzung oder Rechtsfolge.
* @nicht-modelliert 20001214/p18/abs6: Wer heereseigene Sanitätseinrichtungen mitbenützen darf; Zutritt ohne Anspruch auf
  Geld oder Frist.
* @nicht-modelliert 20001214/p18/abs3/satz1: Umfang der Krankenbehandlung (ärztliche Hilfe, Heilmittel, Heilbehelfe,
  Hilfsmittel), soweit notwendig; kein Betrag und keine Frist.
* @nicht-modelliert 20001214/p18/abs3/satz2: Bedachtnahme auf eine frühere Behandlung, ohne bestimmte Rechtsfolge.
* @nicht-modelliert 20001214/p19/abs5/satz2: Pflicht, sich auf Anordnung zur Dienstfähigkeit untersuchen zu lassen.
* @nicht-modelliert 20001214/p21/abs3: Berechnung des Aufwands nach Durchschnittskosten, die eine Verordnung festsetzt.
* § 19a (besondere Hilfeleistungen nach §§ 23a bis 23c und 23f GehG): Das GehG ist dafür nicht modelliert.
* Aus den sinngemäß geltenden Bestimmungen des Amtshaftungsgesetzes über den Rückersatz rechnet `rueckersatz` den Ausschluss bei
  Weisung (§ 4 AHG). Die Mäßigung bei grober Fahrlässigkeit (§ 3 Abs 2 AHG) ist Ermessen des Gerichts; bei Kollegialorganen haften nach
  § 3 Abs 3 AHG nur die Stimmführer, die dafür gestimmt haben (gesondert). Die übrigen Regeln des Gesetzes über den Rückersatz sind
  nicht modelliert.
* § 21 Abs 1: die Schadenersatzansprüche gegen Dritte selbst.
* Die Kostensätze, Gebühren der allgemeinen Klasse und tatsächlichen Kosten sind Eingaben.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 18 bis 21 und 61 Abs 5 HGG 2001 | `zahnersatz_wochenende`, `zustimmung_hoechstens`, `fortsetzung_nie_verweigern`

namespace AustrianLawLean.HGG.Gesundheit

open Grundlagen Grundlagen.Datum Grundlagen.Wertung Grundlagen.Fristende
open Grundlagen.Wertung.Wertung (ja nein offen)

def seit2001 : Datum := ⟨2001, 4, 1⟩
def seit2010 : Datum := ⟨2010, 1, 1⟩
def seit2014 : Datum := ⟨2014, 1, 1⟩

/-- `some w`, wenn der Stichtag ab dem Beginn liegt, sonst `none`. -/
def ab (beginn stichtag : Datum) {α : Type} (w : α) : Option α := if le beginn stichtag then some w else none

/-- Ob am Tag `tag` eine Frist zu einer Handlung (§ 18 Abs 4) mit rechnerischem Ende `rechnerisch` noch gewahrt ist
    (Lesart 1): Ein Ende am Samstag, Sonntag oder Feiertag rückt auf den nächsten Werktag (§ 33 Abs 2 AVG, Art 5 EuFrÜb); `offen`
    nur, wo beide auseinandergehen. -/
def rechtzeitig (rechnerisch tag : Datum) : Wertung :=
  if lt rechnerisch ⟨2000, 1, 1⟩ || lt tag ⟨2000, 1, 1⟩ then offen else (endeAvgOderArt5 rechnerisch).rechtzeitig tag.toTag

/-- Wie `rechtzeitig`, aber für die Ausschlussfrist des § 21 Abs 2 (Lesart 1): Ob ein Ende an einem freien Tag rückt (§ 903
    ABGB, Art 5 EuFrÜb oder gar nicht), ist nicht entschieden. -/
def ausschlussRechtzeitig (rechnerisch tag : Datum) : Wertung :=
  if lt rechnerisch ⟨2000, 1, 1⟩ || lt tag ⟨2000, 1, 1⟩ then offen
  else (Ende.aus rechnerisch.toTag (endeAvgOderArt5 rechnerisch).spaet).rechtzeitig tag.toTag

/-! ## § 18: ärztliche Behandlung -/

/-- § 19 Abs 5: Beginn des 13. Monats des Ausbildungsdienstes (Lesart 2). Fehlt zwölf Monate später der gleich bezeichnete Tag
    (Beginn am 29. 2.), enden die zwölf Monate am Monatsletzten (§ 902 Abs 2 ABGB) und der 13. Monat beginnt am Tag danach. -/
def dreizehnterMonat (beginnAusbildungsdienst : Datum) : Datum :=
  let d := plusMonate beginnAusbildungsdienst 12
  if d.tag < beginnAusbildungsdienst.tag then folgetag d else d

example : dreizehnterMonat ⟨2028, 2, 29⟩ = ⟨2029, 3, 1⟩ ∧ dreizehnterMonat ⟨2026, 3, 2⟩ = ⟨2027, 3, 2⟩ := by decide +kernel

/-- § 19 Abs 5 (Satz 1): Sind § 18 Abs 1 bis 5 und § 19 Abs 1 bis 4 am `stichtag` nicht anzuwenden? `ad` ist der Beginn des
    Ausbildungsdienstes, auch wenn ein Aufschubpräsenzdienst an ihn anschließt (§ 52: dieselben Bestimmungen), und `none` für
    jeden anderen Wehrdienst. -/
def ausgeschlossen (stichtag : Datum) : Option Datum → Bool
  | none => false
  | some b => le (dreizehnterMonat b) stichtag

/-- Unmögliche Eingabe: der Stichtag liegt vor dem Beginn des Ausbildungsdienstes. -/
def vorDienstbeginn (stichtag : Datum) : Option Datum → Bool
  | none => false
  | some b => lt stichtag b

/-- Der Wortlaut ab `seit2010`, für die Ausbildungsdienst-Sperre ab `seit2014`; `none` vorher und wenn die Bestimmung nach § 19
    Abs 5 nicht anzuwenden ist. -/
def anwendbar (stichtag : Datum) (ad : Option Datum) {α : Type} (w : α) : Option α :=
  if vorDienstbeginn stichtag ad || ausgeschlossen stichtag ad then none
  else ab (match ad with | some _ => seit2014 | none => seit2010) stichtag w

theorem ausgeschlossen_nie_etwas (s b : Datum) (h : le (dreizehnterMonat b) s = true) {α : Type} (w : α) :
    anwendbar s (some b) w = none := by
  simp [anwendbar, ausgeschlossen, h]

/-- § 18 Abs 1 bis 3 und § 19 Abs 5 (Satz 1): Gebührt am `stichtag` unentgeltliche ärztliche Behandlung? Anspruchsberechtigten
    ja; im Ausbildungsdienst ab dem 13. Monat nicht. `ausbildungsdienstSeit` ist der Beginn dieses Dienstes (auch bei anschließendem
    Aufschubpräsenzdienst, § 52), `none` für andere Wehrdienste. `none` auch für einen Stichtag vor Dienstbeginn.
    @key 20001214/p18/abs1/satz1
    @key 20001214/p19/abs5/satz1 -/
def freieBehandlung (stichtag : Datum) (ausbildungsdienstSeit : Option Datum) : Option Bool :=
  if vorDienstbeginn stichtag ausbildungsdienstSeit then none else ab (match ausbildungsdienstSeit with | some _ => seit2014 | none => seit2010) stichtag (match ausbildungsdienstSeit with
    | none => true
    | some b => lt stichtag (dreizehnterMonat b))

/-- Wo behandelt werden kann. -/
inductive Behandlungsort where
  | heereseigen
  | andererArzt
  | oeffentlicheAnstalt
  | privateAnstalt
  deriving DecidableEq, Repr

/-- § 18 Abs 1 (Satz 2) und § 19 Abs 1: Die Behandlung obliegt den Militärärzten; geht es nicht, nicht rechtzeitig oder nicht
    in vollem Umfang, ist sie durch einen anderen Arzt oder in einer öffentlichen, wenn auch dies nicht geht, in einer privaten
    Krankenanstalt durchzuführen. Die Funktion bildet nur diesen Weg ab; ob der Anspruchsberechtigte von sich aus außerhalb
    behandelt werden darf (§ 19 Abs 2), sagt `extern`.
    @key 20001214/p18/abs1/satz2
    @key 20001214/p19/abs1 -/
def behandlungNachAbs1 (stichtag : Datum) (ad : Option Datum) (militaerischMoeglich oeffentlichMoeglich : Bool) :
    Behandlungsort → Option Bool :=
  fun o => anwendbar stichtag ad (match o with
    | .heereseigen => militaerischMoeglich
    | .andererArzt => !militaerischMoeglich
    | .oeffentlicheAnstalt => !militaerischMoeglich && oeffentlichMoeglich
    | .privateAnstalt => !militaerischMoeglich && !oeffentlichMoeglich)

/-- § 19 Abs 1 (Schlussteil, Satz 2): Sobald der Gesundheitszustand die Maßnahmen für den Wechsel zulässt, sind die
    Anspruchsberechtigten wieder den Militärärzten zuzuführen.
    @key 20001214/p19/abs1/s1/satz2 -/
def zurueckzufuehren (stichtag : Datum) (ad : Option Datum) (zustandLaesstWechselZu : Wertung) : Option Wertung :=
  anwendbar stichtag ad zustandLaesstWechselZu

example : zurueckzufuehren ⟨2026, 7, 1⟩ none ja = some ja := by decide

/-- § 18 Abs 4 (Satz 1 und 2): Zahnersatz und Kieferregulierungen (nicht die chirurgische und konservierende Behandlung) nur, soweit zur Verhütung schwerer Gesundheitsschädigungen oder
    zur Beseitigung berufsstörender Verunstaltungen notwendig.
    @key 20001214/p18/abs4/satz1
    @key 20001214/p18/abs4/satz2 -/
def zahnersatzGebuehrt (stichtag : Datum) (ad : Option Datum) (verhuetetSchwereSchaeden beseitigtVerunstaltung : Wertung) :
    Option Wertung :=
  anwendbar stichtag ad (verhuetetSchwereSchaeden.oder beseitigtVerunstaltung)

/-- § 18 Abs 4 (letzter Satz): Kann ein während des Wehrdienstes von einem Militärarzt festgestellter Anspruch auf
    Zahnersatz am Tag `geltend` noch erhoben werden? Sechs Monate nach der Entlassung (Lesart 1). `none` ohne Feststellung
    (der Satz sagt dazu nichts) und vor dem 1. 1. 2010. Liegt die Entlassung aus dem Ausbildungsdienst im oder nach dem 13. Monat,
    ist offen, ob der Satz noch gilt (§ 19 Abs 5).
    @key 20001214/p18/abs4/satz3 -/
def zahnersatzRechtzeitig (ad : Option Datum) (festgestelltWaehrendDienst : Bool) (entlassung geltend : Datum) : Option Wertung :=
  if festgestelltWaehrendDienst && le seit2010 entlassung then
    some (if ausgeschlossen entlassung ad then offen
      else HemmungFruehjahr2020.beideEnden
        (HemmungFruehjahr2020.endenMonate (argKalender .offen) entlassung (fun d => plusMonate d 6))
        (fun ende => rechtzeitig ende geltend))
  else none

/-- **COVID-19:** Entlassung am 15. Oktober 2019: Die sechs Monate enden rechnerisch am 15. April 2020, mit den nicht eingerechneten
    Tagen am 25. Mai. Entlassung am 15. September 2019: Ende vor dem Zeitraum (16. März). -/
theorem zahnersatz_frueh_2020 :
    zahnersatzRechtzeitig none true ⟨2019, 10, 15⟩ ⟨2020, 4, 30⟩ = some ja ∧
    zahnersatzRechtzeitig none true ⟨2019, 10, 15⟩ ⟨2020, 5, 25⟩ = some ja ∧
    zahnersatzRechtzeitig none true ⟨2019, 10, 15⟩ ⟨2020, 5, 26⟩ = some nein ∧
    zahnersatzRechtzeitig none true ⟨2019, 9, 15⟩ ⟨2020, 3, 16⟩ = some ja ∧
    zahnersatzRechtzeitig none true ⟨2019, 9, 15⟩ ⟨2020, 3, 17⟩ = some nein := by decide +kernel

/-- § 18 Abs 5 (letzter Satz): Tage der Anstaltspflege für die Entbindung, höchstens zehn.
    Der Beistand während Schwangerschaft, Entbindung und Beschäftigungsverbot (Satz 1) ist nicht einzeln geführt.
    @key 20001214/p18/abs5 -/
def entbindungstage (stichtag : Datum) (ad : Option Datum) (benoetigt : Nat) : Option Nat := anwendbar stichtag ad (min benoetigt 10)

/-- § 18 Abs 3 (letzter Satz): Erfordert es die Art der Erkrankung oder Verletzung, tritt an die Stelle der Krankenbehandlung
    die Anstaltspflege in einer heereseigenen Sanitätseinrichtung.
    @key 20001214/p18/abs3/satz3 -/
def anstaltspflege (stichtag : Datum) (ad : Option Datum) (artErfordertEs : Wertung) : Option Wertung :=
  anwendbar stichtag ad artErfordertEs

/-- Ausgewiesen (entfaltet `freieBehandlung`): Nach zwölf Monaten Ausbildungsdienst endet die unentgeltliche Behandlung. -/
theorem ausbildungsdienst_ab_dem_13_monat (b s : Datum) (h : le seit2014 s = true) (hb : lt s b = false) :
    freieBehandlung s (some b) = some (lt s (dreizehnterMonat b)) := by
  simp [freieBehandlung, vorDienstbeginn, ab, h, hb]

/-- Muster: Ausbildungsdienst ab 2. 3. 2026: am 1. 3. 2027 noch unentgeltliche Behandlung, am 2. 3. 2027 nicht mehr. -/
example : freieBehandlung ⟨2027, 3, 1⟩ (some ⟨2026, 3, 2⟩) = some true ∧
    freieBehandlung ⟨2027, 3, 2⟩ (some ⟨2026, 3, 2⟩) = some false ∧
    freieBehandlung ⟨2026, 3, 2⟩ none = some true ∧ freieBehandlung ⟨2009, 12, 31⟩ none = none ∧
    freieBehandlung ⟨2013, 12, 31⟩ (some ⟨2013, 6, 1⟩) = none ∧
    freieBehandlung ⟨2026, 3, 1⟩ (some ⟨2026, 3, 2⟩) = none ∧
    freieBehandlung ⟨2026, 3, 2⟩ (some ⟨2026, 3, 2⟩) = some true := by decide +kernel

example : behandlungNachAbs1 ⟨2026, 7, 1⟩ none true true .andererArzt = some false ∧ behandlungNachAbs1 ⟨2026, 7, 1⟩ none false true .andererArzt = some true ∧
    behandlungNachAbs1 ⟨2026, 7, 1⟩ none false true .privateAnstalt = some false ∧ behandlungNachAbs1 ⟨2026, 7, 1⟩ none false false .privateAnstalt = some true ∧
    behandlungNachAbs1 ⟨2026, 7, 1⟩ none false true .oeffentlicheAnstalt = some true ∧ behandlungNachAbs1 ⟨2026, 7, 1⟩ none true true .heereseigen = some true ∧
    zahnersatzGebuehrt ⟨2026, 7, 1⟩ none nein ja = some ja ∧ zahnersatzGebuehrt ⟨2026, 7, 1⟩ none nein nein = some nein ∧
    entbindungstage ⟨2026, 7, 1⟩ none 7 = some 7 ∧ entbindungstage ⟨2026, 7, 1⟩ none 14 = some 10 ∧
    anstaltspflege ⟨2026, 7, 1⟩ none offen = some offen := by decide

/-- Entlassung am 30. 11. 2026: sechs Monate später ist Sonntag, der 30. 5. 2027. Bis Montag, 31. 5., `ja`, am Dienstag
    `nein`. Entlassung am 26. 9. 2026: Ende am Karfreitag, 26. 3. 2027; am Dienstag nach Ostern `offen`. -/
theorem zahnersatz_wochenende :
    zahnersatzRechtzeitig none true ⟨2026, 11, 30⟩ ⟨2027, 5, 30⟩ = some ja ∧
    zahnersatzRechtzeitig none true ⟨2026, 11, 30⟩ ⟨2027, 5, 31⟩ = some ja ∧
    zahnersatzRechtzeitig none true ⟨2026, 11, 30⟩ ⟨2027, 6, 1⟩ = some nein ∧
    zahnersatzRechtzeitig none true ⟨2026, 9, 26⟩ ⟨2027, 3, 30⟩ = some offen ∧
    zahnersatzRechtzeitig none false ⟨2026, 11, 30⟩ ⟨2027, 5, 30⟩ = none := by decide +kernel

/-! ## § 19: Sonderfälle und Kosten -/

/-- § 19 Abs 2 (Satz 3 und 4): Darf die schriftliche Zustimmung zur Behandlung außerhalb der Heeresanstalten verweigert
    werden? Nicht, wenn eine schwere Gesundheitsschädigung mit bleibenden Dauerfolgen entstehen könnte oder eine vor dem
    Wehrdienst begonnene Behandlung fortgesetzt wird; sonst nach Maßgabe militärischer und medizinischer Erfordernisse
    (`offen`).
    @key 20001214/p19/abs2/s1/satz2
    @key 20001214/p19/abs2/s1/satz3 -/
def verweigerungZulaessig (stichtag : Datum) (ad : Option Datum) (schwereDauerfolgenMoeglich : Wertung)
    (fortsetzungVorWehrdienst : Bool) : Option Wertung :=
  anwendbar stichtag ad (if fortsetzungVorWehrdienst then nein else match schwereDauerfolgenMoeglich with
    | .ja => nein
    | .nein | .offen => offen)

/-- § 19 Abs 2 (Satz 1 und 2): Darf außerhalb heereseigener Einrichtungen behandelt werden, und ist zu melden? Nur in der
    dienstfreien Zeit oder mit schriftlicher Zustimmung. Die Meldepflicht: `meldepflicht`.
    @key 20001214/p19/abs2/satz1
    @key 20001214/p19/abs2/z1
    @key 20001214/p19/abs2/z2 -/
def extern (stichtag : Datum) (ad : Option Datum) (dienstfrei zustimmung : Bool) : Option Bool :=
  anwendbar stichtag ad (dienstfrei || zustimmung)

/-- § 19 Abs 3: Was der Bund in den Fällen des Abs 1 trägt (Cent): in einer öffentlichen Anstalt die Gebühr der allgemeinen
    Klasse (`allgemeineGebuehr`); sonst den mit der Versicherungsanstalt vereinbarten Kostensatz, ohne Vereinbarung die
    tatsächlichen Kosten.
    @key 20001214/p19/abs3/satz1
    @key 20001214/p19/abs3/z1
    @key 20001214/p19/abs3/z2 -/
def bundTraegtAbs1 (stichtag : Datum) (ad : Option Datum) (oeffentlicheAnstaltspflege : Bool) (allgemeineGebuehr : Nat) (kostensatz : Option Nat)
    (tatsaechlich : Nat) : Option Nat :=
  anwendbar stichtag ad (if oeffentlicheAnstaltspflege then allgemeineGebuehr else kostensatz.getD tatsaechlich)

/-- § 19 Abs 4: Was der Bund bei Behandlung nach Abs 2 ersetzt (Cent): in der dienstfreien Zeit nichts, mit Zustimmung bis
    zum Kostensatz, ohne Kostensatz die tatsächlichen Kosten. Beides zugleich: `none` (Lesart 3); weder noch: `none`, dann
    ist Abs 2 nicht anwendbar.
    @key 20001214/p19/abs4/satz1
    @key 20001214/p19/abs4/satz2
    @key 20001214/p19/abs4/satz3 -/
def bundErsetztAbs2 (stichtag : Datum) (ad : Option Datum) (dienstfrei zustimmung : Bool) (kostensatz : Option Nat)
    (tatsaechlich : Nat) : Option Nat :=
  if (anwendbar stichtag ad ()).isSome then
    match dienstfrei, zustimmung with
    | true, false => some 0
    | false, true => some (match kostensatz with | some s => min tatsaechlich s | none => tatsaechlich)
    | _, _ => none
  else none

/-- Mit Zustimmung ersetzt der Bund höchstens die tatsächlichen Kosten und, wenn es einen gibt, höchstens den Kostensatz. -/
theorem zustimmung_hoechstens (s : Datum) (k : Option Nat) (t n : Nat) (h : bundErsetztAbs2 s none false true k t = some n) :
    n ≤ t ∧ ∀ x, k = some x → n ≤ x := by
  unfold bundErsetztAbs2 at h
  split at h
  · cases k <;> simp at h <;> subst h <;> simp <;> omega
  · cases h

theorem fortsetzung_nie_verweigern (s : Datum) (h : le seit2010 s = true) (w : Wertung) :
    verweigerungZulaessig s none w true = some nein ∧ verweigerungZulaessig s none ja false = some nein := by
  simp [verweigerungZulaessig, anwendbar, vorDienstbeginn, ausgeschlossen, ab, h]

example : extern ⟨2026, 7, 1⟩ none false false = some false ∧ extern ⟨2026, 7, 1⟩ none true false = some true ∧
    extern ⟨2026, 7, 1⟩ none false true = some true ∧ verweigerungZulaessig ⟨2026, 7, 1⟩ none nein false = some offen ∧
    bundTraegtAbs1 ⟨2026, 7, 1⟩ none true 40000 (some 30000) 50000 = some 40000 ∧
    bundTraegtAbs1 ⟨2026, 7, 1⟩ none false 40000 (some 30000) 50000 = some 30000 ∧
    bundTraegtAbs1 ⟨2026, 7, 1⟩ none false 40000 none 50000 = some 50000 ∧
    bundErsetztAbs2 ⟨2026, 7, 1⟩ none true false (some 3000) 5000 = some 0 ∧
    bundErsetztAbs2 ⟨2026, 7, 1⟩ none false true (some 3000) 5000 = some 3000 ∧
    bundErsetztAbs2 ⟨2026, 7, 1⟩ none false true none 5000 = some 5000 ∧
    bundErsetztAbs2 ⟨2026, 7, 1⟩ none true true (some 3000) 5000 = none ∧
    bundErsetztAbs2 ⟨2026, 7, 1⟩ none false false (some 3000) 5000 = none := by decide

/-- Muster: Ausbildungsdienst ab 2. 3. 2026: ab dem 2. 3. 2027 ist keine der Regeln über die Behandlung mehr anzuwenden. -/
example : extern ⟨2026, 3, 1⟩ (some ⟨2026, 3, 2⟩) true false = none ∧ extern ⟨2027, 3, 2⟩ (some ⟨2026, 3, 2⟩) true false = none ∧ extern ⟨2027, 3, 1⟩ (some ⟨2026, 3, 2⟩) true false = some true ∧
    bundTraegtAbs1 ⟨2027, 3, 2⟩ (some ⟨2026, 3, 2⟩) false 0 none 100 = none ∧
    entbindungstage ⟨2027, 3, 2⟩ (some ⟨2026, 3, 2⟩) 5 = none ∧
    zahnersatzRechtzeitig (some ⟨2026, 3, 2⟩) true ⟨2027, 3, 2⟩ ⟨2027, 4, 1⟩ = some offen := by decide +kernel

/-! ## § 61 Abs 5: Dentisten -/

/-- § 61 Abs 5: Darf ein Dentist behandeln? Bei einer Behandlung nach § 18 Abs 4 nur, wenn er beim Bundesheer auf Grund eines
    Vertrages oder einer Einberufung tätig ist; in den Fällen des § 19 Abs 1 und 2 dürfen auch andere Dentisten.
    @key 20001214/p61/abs5/satz1
    @key 20001214/p61/abs5/satz2 -/
def dentist (stichtag : Datum) (ad : Option Datum) (fallP19 beimBundesheer : Bool) : Option Bool :=
  anwendbar stichtag ad (fallP19 || beimBundesheer)

example : dentist ⟨2026, 7, 1⟩ none false false = some false ∧ dentist ⟨2026, 7, 1⟩ none false true = some true ∧
    dentist ⟨2026, 7, 1⟩ none true false = some true := by decide

/-- § 19 Abs 2 (Schlussteil, Satz 1): Eine Inanspruchnahme außerhalb der Heeresanstalten ist samt den medizinischen Maßnahmen
    der militärischen Dienststelle zu melden.
    @key 20001214/p19/abs2/s1/satz1 -/
def meldepflicht (stichtag : Datum) (ad : Option Datum) (externBehandelt : Bool) : Option Bool :=
  anwendbar stichtag ad externBehandelt

example : meldepflicht ⟨2026, 7, 1⟩ none true = some true ∧ meldepflicht ⟨2026, 7, 1⟩ none false = some false := by decide

/-! ## § 20: Bestattung und Überführung -/

/-- § 20 (Satz 1): Die notwendigen Bestattungskosten (Cent) trägt der Bund.
    @key 20001214/p20/t1/satz1 -/
def bestattungskosten (stichtag : Datum) (notwendigeKosten : Nat) : Option Nat := ab seit2001 stichtag notwendigeKosten

example : bestattungskosten ⟨2026, 7, 1⟩ 500000 = some 500000 ∧ bestattungskosten ⟨2001, 3, 31⟩ 500000 = none := by decide

/-- Umfang der vom Bund zu tragenden Überführungskosten: `abGrenze` — erst ab der Staatsgrenze; `bisGrenze` — nur bis zur
    Staatsgrenze. -/
structure Ueberfuehrung where
  abGrenze : Bool
  bisGrenze : Bool
  deriving DecidableEq, Repr

/-- § 20: Bestattungs- und Überführungskosten trägt der Bund; die Überführung mit den Grenzen der Sätze 2 und 3.
    @key 20001214/p20/t1/satz1
    @key 20001214/p20/t1/satz2
    @key 20001214/p20/t1/satz3 -/
def ueberfuehrung (stichtag : Datum) (todImAusland ausDienstlichenGruenden bestattungImAusland amFrueherenHauptwohnsitz : Bool) :
    Option Ueberfuehrung :=
  ab seit2001 stichtag ⟨todImAusland && !ausDienstlichenGruenden, bestattungImAusland && !amFrueherenHauptwohnsitz⟩

/-- Wer aus dienstlichen Gründen im Ausland stirbt und im Inland oder am früheren Hauptwohnsitz bestattet wird, dessen
    Überführung trägt der Bund ganz. -/
theorem ueberfuehrung_ganz (s : Datum) (h : le seit2001 s = true) (t b : Bool) :
    ueberfuehrung s t true b true = some ⟨false, false⟩ ∧ ueberfuehrung s false t false b = some ⟨false, false⟩ ∧
    ueberfuehrung s t true false b = some ⟨false, false⟩ := by
  simp [ueberfuehrung, ab, h]

example : ueberfuehrung ⟨2026, 7, 1⟩ true false false true = some ⟨true, false⟩ ∧
    ueberfuehrung ⟨2026, 7, 1⟩ false false true false = some ⟨false, true⟩ ∧
    ueberfuehrung ⟨2001, 3, 31⟩ true false false true = none := by decide

/-! ## § 21: Ersatzansprüche -/

/-- § 21 Abs 1: Höhe (Cent), bis zu der ein Schadenersatzanspruch gegen einen Dritten auf den Bund übergeht: bis zur Höhe des
    dem Bund erwachsenen Aufwands (Leistungen nach § 18 Abs 3 bis 5 oder Kosten nach §§ 19 oder 20).
    @key 20001214/p21/abs1 -/
def uebergegangen (stichtag : Datum) (anspruch aufwand : Nat) : Option Nat := ab seit2010 stichtag (min anspruch aufwand)

theorem hgg_uebergang_grenzen (s : Datum) (a w n : Nat) (h : uebergegangen s a w = some n) : n ≤ a ∧ n ≤ w := by
  unfold uebergegangen ab at h
  split at h
  · cases h; omega
  · cases h

/-- § 4 AHG: Kein Rückersatz für eine Handlung auf Weisung eines Vorgesetzten, außer das Organ hätte die Weisung eines offenbar
    unzuständigen Vorgesetzten befolgt oder in Befolgung der Weisung gegen strafgesetzliche Vorschriften verstoßen. -/
def weisungSperrt (aufWeisung offenbarUnzustaendig gegenStrafgesetz : Wertung) : Wertung :=
  aufWeisung.und (offenbarUnzustaendig.oder gegenStrafgesetz).nicht

/-- § 21 Abs 2: Kann der Bund von seinem Organ Rückersatz begehren? Voraussetzung ist, dass der Bund durch Leistungen oder
    Kostentragung einen Schaden ersetzt hat, den der Geschädigte sonst nach dem Amtshaftungsgesetz hätte geltend machen können
    (`amtshaftungsschadenErsetzt`; ohne das `nein`). Nur bei vorsätzlicher oder grob fahrlässiger Rechtsverletzung, nicht bei
    gesperrter Weisung (§ 4 AHG, `weisungSperrt`), binnen drei Jahren ab Eintritt des Ereignisses (Lesarten 1 und 6). Bei grober
    Fahrlässigkeit kann das Gericht mäßigen (§ 3 Abs 2 AHG): `ja` sagt nichts zur Höhe. `none` für Ereignisse vor 2010 und für ein
    Begehren vor dem Ereignis.
    @key 20001214/p21/abs2/satz1
    @key 20001214/p21/abs2/satz2 -/
def rueckersatz (amtshaftungsschadenErsetzt : Bool) (vorsatzOderGrob aufWeisung offenbarUnzustaendig gegenStrafgesetz : Wertung)
    (ereignis begehren : Datum) : Option Wertung :=
  if le seit2010 ereignis && le ereignis begehren then
    let ohne := ausschlussRechtzeitig (plusJahre ereignis 3) begehren
    let mit2020 := HemmungFruehjahr2020.beideEnden
      (HemmungFruehjahr2020.endenMonate (argKalender .offen) ereignis (fun d => plusJahre d 3))
      (fun ende => ausschlussRechtzeitig ende begehren)
    let frist := if ohne = mit2020 then ohne else offen
    some (if amtshaftungsschadenErsetzt then
      vorsatzOderGrob.und ((weisungSperrt aufWeisung offenbarUnzustaendig gegenStrafgesetz).nicht.und frist) else nein)
  else none

example : uebergegangen ⟨2026, 7, 1⟩ 800000 300000 = some 300000 ∧ uebergegangen ⟨2026, 7, 1⟩ 100000 300000 = some 100000 := by
  decide

/-- Ereignis am 1. 6. 2027, rechnerisches Ende Samstag, 1. 6. 2030: danach offen bis Montag, 3. 6., dann nein. Leichte
    Fahrlässigkeit schließt den Rückersatz von vornherein aus. -/
example : rueckersatz true ja nein nein nein ⟨2027, 6, 1⟩ ⟨2030, 6, 1⟩ = some ja ∧
    rueckersatz true ja nein nein nein ⟨2027, 6, 1⟩ ⟨2030, 6, 3⟩ = some offen ∧
    rueckersatz true ja nein nein nein ⟨2027, 6, 1⟩ ⟨2030, 6, 4⟩ = some nein ∧
    rueckersatz true nein nein nein nein ⟨2027, 6, 1⟩ ⟨2030, 6, 1⟩ = some nein ∧
    rueckersatz false ja nein nein nein ⟨2027, 6, 1⟩ ⟨2030, 6, 1⟩ = some nein ∧
    rueckersatz true ja nein nein nein ⟨2009, 6, 1⟩ ⟨2010, 6, 1⟩ = none ∧
    rueckersatz true ja nein nein nein ⟨2027, 6, 1⟩ ⟨2027, 5, 31⟩ = none ∧
    rueckersatz true ja nein nein nein ⟨2027, 6, 1⟩ ⟨2027, 6, 1⟩ = some ja := by
  decide +kernel

/-- **Weisung (§ 4 AHG):** Auf Weisung gibt es keinen Rückersatz, außer der Vorgesetzte war offenbar unzuständig oder die Befolgung
    verstieß gegen Strafgesetze. -/
theorem weisung_sperrt_rueckersatz :
    rueckersatz true ja ja nein nein ⟨2027, 6, 1⟩ ⟨2028, 1, 3⟩ = some nein ∧
    rueckersatz true ja ja ja nein ⟨2027, 6, 1⟩ ⟨2028, 1, 3⟩ = some ja ∧
    rueckersatz true ja ja nein ja ⟨2027, 6, 1⟩ ⟨2028, 1, 3⟩ = some ja ∧
    rueckersatz true ja offen nein nein ⟨2027, 6, 1⟩ ⟨2028, 1, 3⟩ = some offen ∧
    rueckersatz true ja ja offen nein ⟨2027, 6, 1⟩ ⟨2028, 1, 3⟩ = some offen ∧
    rueckersatz false ja nein nein nein ⟨2027, 6, 1⟩ ⟨2028, 1, 3⟩ = some nein := by
  decide +kernel

/-- **COVID-19:** Ereignis am 1. April 2017: Die drei Jahre enden rechnerisch am 1. April 2020. Bis dahin ja, danach offen bis
    11. Mai (40 Tage), dann nein. -/
example : rueckersatz true ja nein nein nein ⟨2017, 4, 1⟩ ⟨2020, 4, 1⟩ = some ja ∧
    rueckersatz true ja nein nein nein ⟨2017, 4, 1⟩ ⟨2020, 4, 15⟩ = some offen ∧
    rueckersatz true ja nein nein nein ⟨2017, 4, 1⟩ ⟨2020, 5, 11⟩ = some offen ∧
    rueckersatz true ja nein nein nein ⟨2017, 4, 1⟩ ⟨2020, 5, 12⟩ = some nein := by
  decide +kernel

/-- **Geltungstage an den Rändern:** Zahnersatz, Rückersatz und die Regeln über die Behandlung. -/
example : zahnersatzRechtzeitig none true ⟨2010, 1, 1⟩ ⟨2010, 2, 1⟩ = some ja ∧
    rueckersatz true ja nein nein nein ⟨2010, 1, 1⟩ ⟨2010, 1, 4⟩ = some ja ∧
    freieBehandlung ⟨2010, 1, 1⟩ none = some true ∧
    extern ⟨2013, 12, 31⟩ (some ⟨2013, 6, 1⟩) true false = none ∧ extern ⟨2014, 1, 1⟩ (some ⟨2013, 6, 1⟩) true false = some true := by
  decide +kernel

/-- Rechnerisches Ende Samstag, 4. April 2020: am 6. April bleibt offen, ob ein freier Tag verschiebt. -/
example : rueckersatz true ja nein nein nein ⟨2017, 4, 4⟩ ⟨2020, 4, 6⟩ = some offen := by decide +kernel

end AustrianLawLean.HGG.Gesundheit

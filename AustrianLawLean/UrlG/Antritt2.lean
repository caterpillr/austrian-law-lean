import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.UrlG.Anspruch
import AustrianLawLean.UrlG.Ersatzleistung

/-!
# Umstellung des Urlaubsjahres, Antritt, Krankmeldung und Austritt (§§ 2 bis 6 und 10 UrlG)

Ergänzt `UrlG.Anspruch`, `UrlG.Urlaubsentgelt` und `UrlG.Ersatzleistung` um die Regeln, die dort fehlen: das Kalenderjahr als
Urlaubsjahr (§ 2 Abs 4), die Fristen vor einem Urlaubsantritt ohne Einigung (§ 4 Abs 4), die Pflichten bei Krankheit im Urlaub
(§ 5 Abs 3) und die Teilzeit beim Ende des Arbeitsverhältnisses (§ 10 Abs 4).

**Befund:** Die Frist von drei Monaten für die Bekanntgabe zählt zurück; fällt ihr letzter Tag auf einen freien Tag, ist offen,
ob der Werktag davor nötig ist (`klagefrist_sechs_bis_acht_wochen`, `antritt_grenztage`).

**Befund:** Die Regeln zum Kalenderjahr wirken nur, wenn die Vereinbarung sie vorsieht (`umstellung_form_und_zwoelftel`).

Fassung: RIS, geltende Fassung am 27. Dezember 2026, CC BY 4.0, UrlG (Gesetzesnummer `10008376`): § 2 (`NOR40144614`),
§ 3 (`NOR40028855`), § 4 (`NOR40137145`), § 5 (`NOR12097974`), § 6 (`NOR12097975`), § 10 (`NOR40247600`).

Zitate:
* **§ 2 Abs 4 Satz 1 UrlG:** „Durch Kollektivvertrag, Betriebsvereinbarung oder in Betrieben ohne Betriebsrat durch
  schriftliche Einzelvereinbarung kann anstelle des Arbeitsjahres das Kalenderjahr oder ein anderer Jahreszeitraum als
  Urlaubsjahr vereinbart werden.“
* **§ 2 Abs 4 Z 3 UrlG:** „Jedenfalls muß für den Umstellungszeitraum dem Arbeitnehmer ein voller Urlaubsanspruch und ein
  zusätzlicher aliquoter Anspruch für den Zeitraum vom Beginn des Arbeitsjahres bis zum Beginn des neuen Urlaubsjahres
  zustehen.“
* **§ 4 Abs 4 UrlG:** „es sei denn, der Arbeitgeber hat während eines Zeitraumes, der nicht mehr als acht und nicht weniger als
  sechs Wochen vor dem vom Arbeitnehmer vorgeschlagenen Zeitpunkt des Urlaubsantrittes liegen darf, wegen des Zeitpunktes des
  Urlaubsantrittes die Klage beim zuständigen Arbeitsgericht eingebracht.“
* **§ 5 Abs 3 UrlG:** „Der Arbeitnehmer hat dem Arbeitgeber nach dreitägiger Krankheitsdauer die Erkrankung unverzüglich
  mitzuteilen.“
* **§ 6 Abs 6 UrlG:** „Das Urlaubsentgelt ist bei Antritt des Urlaubes für die ganze Urlaubsdauer im voraus zu zahlen.“
* **§ 10 Abs 4 UrlG:** „ist der Berechnung der Ersatzleistung im Sinne des Abs. 1 jene Arbeitszeit zugrunde zu legen, die in dem
  Urlaubsjahr, in dem der Urlaubsanspruch entstanden ist, vom Arbeitnehmer überwiegend zu leisten war.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 27. Dezember 2026, OGH, Rechtssätze zu § 3 (9 Treffer), § 5 und § 6 (57 Treffer); Entscheidungstexte zu
‚Urlaubsersatzleistung Teilzeit‘ (17 Treffer).

* OGH **RS0077541** (`ECLI:AT:OGH0002:1985:RS0077541`), zu § 6 Abs 5: »Nach dem ersten Satz des Abs 5 des § 6 UrlG ist nur ein
  "Kollektivvertrag im Sinne des § 18 Abs 4 ArbVG", also nur ein sogenannter "Generalkollektivvertrag", den Begriff des
  "Entgelts" abweichend von § 6 UrlG regeln könnte, während den einzelnen Branchenkollektivverträgen nach dem zweiten Satz des
  § 6 Abs 5 UrlG nur eine abweichende Regelung der Berechnungsart vorbehalten.« (`abweichung_nach_gegenstand`)
* OGH **RS0077523** (`ECLI:AT:OGH0002:1989:RS0077523`), zu § 5: »Die analoge Anwendung der Bestimmungen des § 5 UrlG ist
  jedenfalls dann gerechtfertigt, wenn der Arbeitnehmer nach den allgemeinen Grundsätzen des Vertragsrechtes von der
  Urlaubsvereinbarung zur Gänze zurücktreten könnte, von diesem Rücktrittsrecht aber nicht Gebrauch machen möchte.« Nicht
  modelliert: ob ein solches Rücktrittsrecht besteht, steht nicht im Gesetz.
* OGH **RS0077535** (`ECLI:AT:OGH0002:1993:RS0077535`), zu § 5 Abs 3: »Unter "Ursache" der Arbeitsunfähigkeit ist nicht die
  Diagnose, sondern nur die Angabe zu verstehen, ob die Arbeitsunfähigkeit auf Krankheit oder Unfall beruht. Die Art der
  Krankheit braucht nicht bescheinigt zu werden.« (Eingaben `aerztlichesZeugnis`, `kassenBestaetigung`; der Inhalt ist nicht
  zerlegt.)

* OGH **RS0112693** (`ECLI:AT:OGH0002:1999:RS0112693`), zu § 3: »Die beschränkte Vordienstzeitenanrechnung nach § 3 Abs 2 Z 1
  iVm § 3 Abs 3 UrlG stellt gemäß § 12 UrlG nur den gesetzlichen Mindeststandard von Arbeitnehmeransprüchen im Sinne einer
  relativ zwingenden Norm dar, wodurch dem Arbeitnehmer günstigere Vereinbarungen keineswegs ausgeschlossen werden.«
* OGH **RS0077333** (`ECLI:AT:OGH0002:1988:RS0077333`), zu § 3 Abs 1: »Dienstzeiten bei demselben Arbeitgeber im Sinne des § 3
  Abs 1 UrlG sind alle Beschäftigungszeiten, die in einem Arbeitsverhältnis zum Inhaber des Unternehmens als Lehrling, Arbeiter
  oder Angestellter zurückgelegt wurden. Es kommt auf die Nämlichkeit des Arbeitgebers an.«
* EuGH 13. März 2019, C-437/17 (Eurothermen): Art. 45 AEUV und Art. 7 Abs 1 der Verordnung Nr. 492/2011 stehen der Begrenzung
  der Anrechnung von Zeiten bei anderen Arbeitgebern auf fünf Jahre nicht entgegen.

## Spannungen

### Vordienstzeiten im Ausland

**Art:** Wortlaut gegen Auslegung.

§ 3 Abs 2 Z 1 rechnet nur Zeiten „im Inland“ an. Der EuGH berichtet in C-437/17 (Rn. 13 und 21) eine ständige
Rechtsprechung, nach der Zeiten bei anderen Arbeitgebern in einem anderen Mitgliedstaat gleich behandelt werden; zu Z 6
(selbständige Erwerbstätigkeit) sagt das nichts. `UrlG.Anspruch.Anrechnung` nimmt die Zeiten als Eingabe; wer eine Zeit im
Ausland einträgt, folgt dieser Rechtsprechung und nicht dem Wortlaut.

### Teilzeit beim Ende: der in Vollzeit erworbene Urlaub

**Art:** Unionsrecht

**Wortlaut:** § 10 Abs 4 UrlG legt die frühere Arbeitszeit nur bei bestimmten Beendigungsarten zugrunde (Eigenkündigung nennt
er nicht), und nur für die Ersatzleistung nach Abs 1 (laufendes Urlaubsjahr).

**Rechtsprechung:** EuGH 22. April 2010, C-486/08 (Zentralbetriebsrat der Landeskrankenhäuser Tirols), zur
Teilzeit-Rahmenvereinbarung (Richtlinie 97/81/EG): Eine Regel widerspricht dem Unionsrecht, nach der der in der Vollzeit
erworbene, nicht ausübbare Urlaub beim Wechsel in Teilzeit »reduziert wird oder der Arbeitnehmer diesen Urlaub nur mehr mit
einem geringeren Urlaubsentgelt verbrauchen kann«. Dagegen OGH 9 ObA 20/14b, 22. 7. 2014
(`ECLI:AT:OGH0002:2014:009OBA00020.14B.0722.000`): »Teilzeitbeschäftigte diskriminierende und unter dem Aspekt der
Teilzeit-Rahmenvereinbarung RL 97/81/EG idF 98/23/EG bedenkliche Effekte sind im dargestellten kalendarischen Urlaubssystem
nicht erkennbar.« Ob § 10 Abs 4 bei Eigenkündigung dem Unionsrecht genügt, ist damit nicht entschieden.

**Modell:** `UrlG.Antritt2.arbeitszeitFuerErsatz` gibt den Wortlaut wieder; das Unionsrecht ist nicht gerechnet.

## Annahmen

* Der aliquote Anspruch im Umstellungszeitraum (Z 3) wird hier in Tagen des Kalenderjahres gerechnet. Wie zu runden ist, sagt
  das Gesetz nicht; das Ergebnis bleibt ein Bruch.
* § 4 Abs 4: Die drei Monate vor dem Antritt sind eine zurückberechnete Frist (`Fristfunktion.rueckwaerts`); beim Rückrechnen
  bleibt der Monatstag, bei fehlendem Tag der Monatsletzte. Die Klage gehört zum Fenster von 56 bis 42 Tagen vor dem Antritt:
  Der spätere Tag (42 Tage davor) ist ebenso zurückberechnet, der frühere (56 Tage davor) der rechnerische Tag, da er das
  Fenster nur eröffnet (Lesart).
* § 2 Abs 4 Z 2: Fällt genau die Hälfte des Arbeitsjahres in jedes Jahr, ist offen, in welchem Jahr das höhere Ausmaß beginnt.

## Nicht modelliert

Die Urlaubsvereinbarung möglichst bis zum Ende des Urlaubsjahres (§ 4 Abs 1 Satz 2) ist eine Leitlinie ohne Folge. Ob die
Frist nach § 2 Abs 4 Z 1 bis 3 im Einzelvertrag auch so vereinbart wurde, ist eine Eingabe.

* @nicht-modelliert 10008376/p4/abs1/satz2: Soll-Regel für die Vereinbarung, ohne eigene Rechtsfolge

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 2 bis 6, 10 UrlG, C-437/17, C-486/08 | `umstellung_beispiel`, `klagefrist_sechs_bis_acht_wochen`, `abweichung_nach_gegenstand`

namespace AustrianLawLean.UrlG.Antritt2

open Grundlagen (Datum)
open Grundlagen.Wertung
open Grundlagen.Fristende (argKalender Fristfunktion)
open UrlG.Ersatzleistung (Beendigung)

/-! ### § 2: Wartezeit, Kürzung, Umstellung -/

/-- § 2 Abs 2 Satz 3: Wird der Anspruch durch eine Zeit ohne Entgelt gekürzt? Nur, wenn ein Gesetz das ausdrücklich sagt.
@key 10008376/p2/abs2/satz3 -/
def durchZeitOhneEntgeltGekuerzt (zeitOhneEntgelt ausdruecklichImGesetz : Bool) : Bool :=
  zeitOhneEntgelt && ausdruecklichImGesetz

/-- § 2 Abs 3: Dienstzeit für Wartezeit, Ausmaß und Urlaubsjahr in Monaten. Die unmittelbar vorangegangenen Arbeits- oder
Lehrverhältnisse zum selben Arbeitgeber zählen mit (`vorher`: Monate und ob unmittelbar vorangegangen).
@key 10008376/p2/abs3 -/
def dienstzeitBeimArbeitgeber (laufend : Nat) (vorher : List (Nat × Bool)) : Nat :=
  laufend + UrlG.Anspruch.summe ((vorher.filter (fun v => v.2)).map (·.1))

/-- Wie die Umstellung des Urlaubsjahres vereinbart wurde. -/
inductive Form where
  | kollektivvertrag
  | betriebsvereinbarung
  | einzelSchriftlich
  | muendlich
  deriving DecidableEq, Repr

/-- § 2 Abs 4 Satz 1: Gilt die Vereinbarung eines anderen Urlaubsjahres? Die Einzelvereinbarung nur schriftlich und nur ohne
Betriebsrat.
@key 10008376/p2/abs4/satz1 -/
def umstellungWirksam (form : Form) (betriebsrat : Bool) : Bool :=
  match form with
  | .kollektivvertrag => true
  | .betriebsvereinbarung => true
  | .einzelSchriftlich => !betriebsrat
  | .muendlich => false

/-- § 2 Abs 4 Z 1: Wer im laufenden Urlaubsjahr begonnen hat und die Wartezeit noch nicht erfüllt, bekommt ein Zwölftel des
Jahresurlaubs je begonnenem Monat (Zähler über 12); ist die Wartezeit erfüllt, den vollen Urlaub. Die Regel wirkt nur, wenn die
Vereinbarung sie vorsieht (`vereinbarungSiehtVor`) und der Vertrag im laufenden Urlaubsjahr begründet wurde; sonst `none`.
@key 10008376/p2/abs4/satz2, 10008376/p2/abs4/z1 -/
def neueintrittZwoelftel (vereinbarungSiehtVor imLaufendenJahrBegruendet : Bool) (jahresurlaub begonneneMonate : Nat)
    (wartezeitErfuellt : Bool) : Option Nat :=
  if vereinbarungSiehtVor && imLaufendenJahrBegruendet then
    some (if wartezeitErfuellt then jahresurlaub * 12 else jahresurlaub * min begonneneMonate 12)
  else none

/-- § 2 Abs 4 Z 2: In welchem Kalenderjahr gebührt das höhere Ausmaß erstmals? In dem, in das der überwiegende Teil des
Arbeitsjahres fällt, das am `beginn` beginnt. `none`, wenn die Vereinbarung das nicht vorsieht, bei genau zwei Hälften oder
ungültigem Datum.
@key 10008376/p2/abs4/z2 -/
def jahrDesHoeherenAusmasses (vereinbarungSiehtVor : Bool) (beginn : Datum) : Option Nat :=
  if vereinbarungSiehtVor && beginn.gueltig && decide (2000 ≤ beginn.jahr) then
    let gesamt := (beginn.plusJahre 1).toTag - beginn.toTag
    let erstes := (⟨beginn.jahr + 1, 1, 1⟩ : Datum).toTag - beginn.toTag
    if gesamt < 2 * erstes then some beginn.jahr
    else if 2 * erstes < gesamt then some (beginn.jahr + 1)
    else none
  else none

/-- § 2 Abs 4 Z 3 Satz 3: Anspruch im Umstellungszeitraum in Werktagen als Bruch: ein voller Anspruch und ein aliquoter für die
Tage vom Beginn des Arbeitsjahres bis zum Beginn des neuen Urlaubsjahres. `none`: mehr als 366 Tage sind nicht möglich.
@key 10008376/p2/abs4/z3/satz1, 10008376/p2/abs4/z3/satz3 -/
def anspruchUmstellung (jahresurlaub tageBisNeuesJahr : Nat) : Option (Nat × Nat) :=
  if tageBisNeuesJahr ≤ 366 then some (jahresurlaub * (365 + tageBisNeuesJahr), 365) else none

/-- § 2 Abs 4 Z 3 Satz 2: Ende des Umstellungszeitraums beim Kalenderjahr: 31. Dezember des Jahres nach dem Beginn des
Arbeitsjahres. Für einen anderen Jahreszeitraum ist das Ende eine Eingabe.
@key 10008376/p2/abs4/z3/satz2 -/
def umstellungsEnde (beginnArbeitsjahr : Datum) : Datum := ⟨beginnArbeitsjahr.jahr + 1, 12, 31⟩

/-- § 2 Abs 4 Z 3: Nur wer zu Beginn des neuen Urlaubsjahres mindestens ein Jahr beim Arbeitgeber war, wird gesondert gerechnet.
Satz 4: Der schon verbrauchte Urlaub aus dem Arbeitsjahr vor der Umstellung wird angerechnet. Ergebnis als Bruch in Werktagen;
`none`: Die Sonderrechnung nach Z 3 gilt nicht oder die Tageszahl ist unmöglich.
@key 10008376/p2/abs4/z3/satz4 -/
def restImUmstellungszeitraum (monateBeimArbeitgeber jahresurlaub tageBisNeuesJahr verbraucht : Nat) : Option (Nat × Nat) :=
  if 12 ≤ monateBeimArbeitgeber then
    (anspruchUmstellung jahresurlaub tageBisNeuesJahr).map (fun a => (a.1 - verbraucht * a.2, a.2))
  else none

/-! ### § 3: Anrechnung -/

/-- § 3 Abs 2 Z 2 Satz 2: Zeitpunkt des möglichen Studienabschlusses.
@key 10008376/p3/abs2/z2/satz2 -/
def moeglicherAbschluss (jahr : Nat) (endetMitSchuljahr : Bool) : Datum :=
  if endetMitSchuljahr then ⟨jahr, 6, 30⟩ else ⟨jahr, 12, 31⟩

/-- § 3 Abs 2 Z 2 Satz 3: Zählt die Zeit an einer vergleichbaren ausländischen Schule wie Schulzeit im Inland? Ja, wenn das
Zeugnis für die Zulassung zur Universität einem inländischen Reifezeugnis gleichwertig ist oder nostrifiziert werden kann.
@key 10008376/p3/abs2/z2/satz3 -/
def auslandsschuleZaehlt (vergleichbar gleichwertig nostrifizierbar : Bool) : Bool :=
  vergleichbar && (gleichwertig || nostrifizierbar)

/-- § 3 Abs 2 Z 4 Satz 2: Haftzeit zählt nicht, soweit während der Haft ein Arbeitsverhältnis aufrecht war, das schon zählt.
@key 10008376/p3/abs2/z4/satz2 -/
def haftMonateAnrechenbar (haftMonate davonMitAufrechtemVerhaeltnis : Nat) : Nat :=
  haftMonate - davonMitAufrechtemVerhaeltnis

/-- § 3 Abs 4: Zusammenfallende Zeiten zählen nur einmal. Die Zeiten sind Paare aus erstem Monat (fortlaufend gezählt) und Zahl
der Monate; das Ergebnis ist die Zahl verschiedener Monate.
@key 10008376/p3/abs4 -/
def monateOhneDoppelzaehlung (zeiten : List (Nat × Nat)) : Nat :=
  ((zeiten.flatMap (fun z => List.range' z.1 z.2)).eraseDups).length

/-! ### § 4: Antritt -/

/-- Wie es zum Urlaubsantritt kommt. -/
inductive Antritt where
  /-- Arbeitgeber und Arbeitnehmer haben den Zeitpunkt vereinbart -/
  | vereinbart
  /-- nur der Arbeitgeber hat ihn bestimmt -/
  | einseitigArbeitgeber
  /-- nur der Arbeitnehmer, ohne die Voraussetzungen des § 4 Abs 4 oder § 16 Abs 3 -/
  | einseitigArbeitnehmer
  deriving DecidableEq, Repr

/-- § 4 Abs 1 Satz 1: Der Zeitpunkt ist zu vereinbaren; keine Seite kann ihn allein festlegen. Die Ausnahmen für den
Arbeitnehmer stehen in § 4 Abs 4 (`antrittOhneEinigung`) und § 16 Abs 3.
@key 10008376/p4/abs1/satz1 -/
def zeitpunktBindet (a : Antritt) : Bool := a = .vereinbart

/-- Der Tag `n` Monate vor `d`; fehlt der Monatstag, der Monatsletzte. -/
def monateZurueck (d : Datum) (n : Nat) : Datum :=
  let gm := d.jahr * 12 + (d.monat - 1) - n
  ⟨gm / 12, gm % 12 + 1, min d.tag (Datum.tageImMonat (gm / 12) (gm % 12 + 1))⟩

/-- § 4 Abs 4: Ist die Bekanntgabe mindestens drei Monate vor dem Antritt erfolgt? Zurückberechnete Frist. -/
def bekanntgabeRechtzeitig (bekannt antritt : Datum) : Wertung :=
  (Fristfunktion.rueckwaerts.ende (argKalender .offen) (Datum.toTag (monateZurueck antritt 3))).rechtzeitig (Datum.toTag bekannt)

/-- § 4 Abs 4: Hindert die Klage? Ja, wenn sie im Fenster von acht bis sechs Wochen vor dem Antritt eingebracht ist. -/
def klageHindert (antritt : Datum) (klage : Option Datum) : Wertung :=
  match klage with
  | none => .nein
  | some k =>
    if Datum.toTag k + 56 < Datum.toTag antritt then .nein
    else (Fristfunktion.rueckwaerts.ende (argKalender .offen) (Datum.toTag antritt - 42)).rechtzeitig (Datum.toTag k)

/-- § 4 Abs 4: Darf der Arbeitnehmer zum vorgeschlagenen Tag antreten? `bekannt` ist der Tag der Bekanntgabe, `antritt` der
gewünschte Antritt, `klage` der Tag, an dem der Arbeitgeber geklagt hat. Die übrigen Voraussetzungen rechnet
`UrlG.Anspruch.selbstantrittMoeglich`. `none`: ungültiges Datum oder Bekanntgabe nach dem Antritt.
@key 10008376/p4/abs4/satz1, 10008376/p4/abs4/satz2 -/
def antrittOhneEinigung (betriebsrat : Bool) (teilWerktage : Nat) (bekannt antritt : Datum) (keineEinigung : Bool)
    (klage : Option Datum) : Option Wertung :=
  if bekannt.gueltig && antritt.gueltig && Datum.le bekannt antritt && klage.all Datum.gueltig then
    some (Wertung.und (.ofBool (UrlG.Anspruch.selbstantrittMoeglich betriebsrat teilWerktage 3 keineEinigung none))
      (Wertung.und (bekanntgabeRechtzeitig bekannt antritt) (Wertung.nicht (klageHindert antritt klage))))
  else none

/-! ### § 5: Krankmeldung und Nachweis -/

/-- Was der Arbeitnehmer bei Krankheit im Urlaub getan hat. -/
structure Meldung where
  /-- nach drei Tagen Krankheit unverzüglich mitgeteilt -/
  unverzueglichGemeldet : Bool
  /-- aus nicht vom Arbeitnehmer zu vertretenden Gründen nicht möglich -/
  verhindert : Bool
  /-- sofort nach Wegfall des Hindernisses nachgeholt -/
  nachgeholt : Bool
  /-- ärztliches Zeugnis ohne schuldhafte Verzögerung bei Dienstantritt vorgelegt -/
  aerztlichesZeugnis : Bool
  /-- Bestätigung des zuständigen Krankenversicherungsträgers ebenso vorgelegt -/
  kassenBestaetigung : Bool
  /-- Erkrankung während eines Urlaubs im Ausland -/
  ausland : Bool
  /-- behördliche Bestätigung, dass ein zugelassener Arzt das Zeugnis ausgestellt hat -/
  behoerdlicheBestaetigung : Bool
  /-- Behandlung in einer Krankenanstalt mit vorgelegter Bestätigung dieser Anstalt -/
  anstaltBestaetigt : Bool
  deriving DecidableEq, Repr

/-- § 5 Abs 3: Sind alle Pflichten erfüllt? Das Ergebnis ist die Eingabe `meldeUndNachweisErfuellt` von
`UrlG.Anspruch.urlaubstageAngerechnet`. Die behördliche Bestätigung verlangt Satz 4 nur für das ärztliche Zeugnis im Ausland;
die Bestätigung der Kasse genügt nach Satz 3 ohne sie.
@key 10008376/p5/abs3/satz1, 10008376/p5/abs3/satz2, 10008376/p5/abs3/satz3, 10008376/p5/abs3/satz4, 10008376/p5/abs3/satz5, 10008376/p5/abs3/satz6 -/
def pflichtenErfuellt (m : Meldung) : Bool :=
  (m.unverzueglichGemeldet || (m.verhindert && m.nachgeholt)) &&
  (m.kassenBestaetigung || (m.aerztlichesZeugnis && (!m.ausland || m.behoerdlicheBestaetigung || m.anstaltBestaetigt)))

/-! ### § 6: Urlaubsentgelt -/

/-- § 6 Abs 6: Wird das Urlaubsentgelt rechtzeitig, nämlich spätestens beim Antritt, gezahlt?
@key 10008376/p6/abs6 -/
def imVorausGezahlt (gezahlt antritt : Datum) : Bool := Datum.le gezahlt antritt

/-- Wer eine abweichende Regel zum Urlaubsentgelt trifft. -/
inductive Quelle where
  | kollektivvertrag18Abs4
  /-- ein anderer Kollektivvertrag, etwa für eine Branche -/
  | kollektivvertragSonst
  | betriebsvereinbarung
  | arbeitsvertrag
  deriving DecidableEq, Repr

/-- Was abweichend geregelt wird (§ 6 Abs 5 Satz 1 und 2). -/
inductive Gegenstand where
  /-- welche Leistungen als Entgelt anzusehen sind -/
  | entgeltbegriff
  /-- wie die Höhe berechnet wird -/
  | berechnungsart
  deriving DecidableEq, Repr

/-- § 6 Abs 5: Darf die Quelle abweichend regeln? Den Entgeltbegriff nur der Kollektivvertrag nach § 18 Abs 4 ArbVG
(Satz 1), die Berechnungsart jeder Kollektivvertrag (Satz 2, RS0077541). Günstigere Regeln anderer Quellen bleiben nach § 12
unberührt und sind hier nicht gefragt.
@key 10008376/p6/abs5/satz1, 10008376/p6/abs5/satz2 -/
def abweichendeRegelungWirksam (g : Gegenstand) (q : Quelle) : Bool :=
  match g with
  | .entgeltbegriff => q = .kollektivvertrag18Abs4
  | .berechnungsart => q = .kollektivvertrag18Abs4 || q = .kollektivvertragSonst

/-! ### § 10 Abs 4: Teilzeit -/

/-- § 10 Abs 4: Die Arbeitszeit (Stunden je Woche), mit der die Ersatzleistung nach Abs 1 gerechnet wird, wenn das Verhältnis
während einer Teilzeit nach MSchG, VKG oder §§ 14a, 14b AVRAG endet. Bei den vier Beendigungen der Ziffern zählt die
Arbeitszeit, die im Jahr des Entstehens des Anspruchs überwiegend zu leisten war, sonst die laufende.
@key 10008376/p10/abs4/satz1, 10008376/p10/abs4/z1, 10008376/p10/abs4/z2, 10008376/p10/abs4/z3, 10008376/p10/abs4/z4, 10008376/p10/abs4/s1 -/
def arbeitszeitFuerErsatz (teilzeit : Bool) (ende : Beendigung) (laufend ueberwiegend : Nat) : Nat :=
  if teilzeit &&
      (ende = .entlassungOhneVerschulden || ende = .begruendeterAustritt || ende = .kuendigungArbeitgeber ||
        ende = .einvernehmlich) then ueberwiegend
  else laufend

/-! ### Sätze -/

/-- Umstellung am 1. Jänner 2026, Arbeitsjahr ab 1. Juli 2025 (184 Tage), 30 Werktage: Der Anspruch liegt zwischen 45 und 46
Werktagen (ein voller und ein halber Urlaub), und was schon verbraucht ist, geht ab. -/
theorem umstellung_beispiel :
    anspruchUmstellung 30 184 = some (30 * 549, 365) ∧ 45 * 365 < 30 * 549 ∧ 30 * 549 < 46 * 365 ∧
    anspruchUmstellung 30 367 = none ∧ restImUmstellungszeitraum 24 30 367 0 = none ∧
    restImUmstellungszeitraum 24 30 184 10 = some (30 * 549 - 10 * 365, 365) ∧
    restImUmstellungszeitraum 11 30 184 0 = none ∧
    umstellungsEnde ⟨2025, 7, 1⟩ = ⟨2026, 12, 31⟩ := by decide

/-- Mehr Verbrauch gibt nie mehr Rest. -/
theorem mehr_verbraucht_nie_mehr_rest (m j t a b : Nat) (h : a ≤ b) (x y : Nat × Nat)
    (hx : restImUmstellungszeitraum m j t a = some x) (hy : restImUmstellungszeitraum m j t b = some y) : y.1 ≤ x.1 := by
  unfold restImUmstellungszeitraum anspruchUmstellung at hx hy
  split at hx
  · rename_i h12
    rw [ite_eq_left h12] at hy
    split at hx
    · rename_i ht
      rw [ite_eq_left ht] at hy
      simp only [Option.map_some, Option.some.injEq] at hx hy
      subst hx; subst hy
      exact Nat.sub_le_sub_left (Nat.mul_le_mul_right _ h) _
    · simp at hx
  · cases hx

/-- Höheres Ausmaß: beginnt das Arbeitsjahr am 1. März, zählt dasselbe Jahr, am 1. Oktober das folgende. -/
theorem hoeheres_ausmass_beispiele :
    jahrDesHoeherenAusmasses true ⟨2026, 3, 1⟩ = some 2026 ∧ jahrDesHoeherenAusmasses true ⟨2026, 10, 1⟩ = some 2027 ∧
    jahrDesHoeherenAusmasses true ⟨2026, 2, 30⟩ = none ∧ jahrDesHoeherenAusmasses false ⟨2026, 3, 1⟩ = none := by
  decide +kernel

/-- Die Klage hindert nur, wenn sie 56 bis 42 Tage vor dem Antritt am 1. Juli 2026 eingebracht wird. -/
theorem klagefrist_sechs_bis_acht_wochen :
    antrittOhneEinigung true 12 ⟨2026, 3, 1⟩ ⟨2026, 7, 1⟩ true (some ⟨2026, 5, 20⟩) = some .nein ∧
    antrittOhneEinigung true 12 ⟨2026, 3, 1⟩ ⟨2026, 7, 1⟩ true (some ⟨2026, 5, 5⟩) = some .ja ∧
    antrittOhneEinigung true 12 ⟨2026, 3, 1⟩ ⟨2026, 7, 1⟩ true (some ⟨2026, 6, 1⟩) = some .ja ∧
    antrittOhneEinigung true 12 ⟨2026, 4, 2⟩ ⟨2026, 7, 1⟩ true none = some .nein := by decide +kernel

/-- Krank im Ausland: Mit ärztlichem Zeugnis allein, ohne behördliche Bestätigung oder Anstaltsbestätigung, ist die Pflicht
nicht erfüllt. -/
theorem ausland_braucht_bestaetigung (a b c : Bool) :
    pflichtenErfuellt ⟨a, b, c, true, false, true, false, false⟩ = false := by
  cases a <;> cases b <;> cases c <;> rfl

/-- Die Bestätigung der Krankenkasse genügt auch im Ausland ohne behördliche Bestätigung. -/
theorem kassenbestaetigung_genuegt_im_ausland :
    pflichtenErfuellt ⟨true, false, false, false, true, true, false, false⟩ = true ∧
    pflichtenErfuellt ⟨true, false, false, false, false, true, false, false⟩ = false := by decide

/-- Wer am dritten Tag nicht melden konnte, erfüllt die Pflicht durch sofortiges Nachholen. -/
theorem nachholen_genuegt :
    pflichtenErfuellt ⟨false, true, true, true, false, false, false, false⟩ = true ∧
    pflichtenErfuellt ⟨false, false, true, true, false, false, false, false⟩ = false ∧
    pflichtenErfuellt ⟨false, true, false, true, false, false, false, false⟩ = false := by decide

/-- Zwei sich überlappende Zeiten (Monate 1 bis 12 und 7 bis 18) zählen als 18 Monate. -/
theorem ueberlappung_einmal : monateOhneDoppelzaehlung [(1, 12), (7, 12)] = 18 := by decide

/-- In der Teilzeit zählt bei Kündigung durch den Arbeitgeber die frühere Arbeitszeit, bei eigener Kündigung die laufende. -/
theorem teilzeit_beendigung :
    arbeitszeitFuerErsatz true .kuendigungArbeitgeber 20 40 = 40 ∧
    arbeitszeitFuerErsatz true .kuendigungArbeitnehmer 20 40 = 20 ∧
    arbeitszeitFuerErsatz false .einvernehmlich 20 40 = 20 := by decide

/-- Allein kann keine Seite den Zeitpunkt festlegen. -/
theorem nur_vereinbarung_bindet :
    zeitpunktBindet .einseitigArbeitgeber = false ∧ zeitpunktBindet .einseitigArbeitnehmer = false ∧
    zeitpunktBindet .vereinbart = true := by decide

theorem umstellung_muendlich_nie (b : Bool) : umstellungWirksam .muendlich b = false := rfl

/-- Ohne Entgelt wird nur gekürzt, wenn ein Gesetz es sagt; nur unmittelbar vorangegangene Zeiten zählen. -/
theorem wartezeit_und_kuerzung :
    durchZeitOhneEntgeltGekuerzt true true = true ∧ durchZeitOhneEntgeltGekuerzt true false = false ∧
    durchZeitOhneEntgeltGekuerzt false true = false ∧ dienstzeitBeimArbeitgeber 12 [(6, true), (24, false)] = 18 := by decide

/-- Wirksamkeit der Umstellung und Zwölftel für neu Eingetretene. -/
theorem umstellung_form_und_zwoelftel :
    umstellungWirksam .kollektivvertrag true = true ∧ umstellungWirksam .betriebsvereinbarung true = true ∧
    umstellungWirksam .einzelSchriftlich false = true ∧ umstellungWirksam .einzelSchriftlich true = false ∧
    neueintrittZwoelftel true true 30 3 false = some 90 ∧ neueintrittZwoelftel true true 30 20 false = some 360 ∧
    neueintrittZwoelftel true true 30 3 true = some 360 ∧ neueintrittZwoelftel false true 30 3 false = none ∧
    neueintrittZwoelftel true false 30 3 false = none := by
  decide

/-- Grenze beim höheren Ausmaß: ab 2. Juli 2026 liegt noch die größere Hälfte im selben Jahr, ab 3. Juli im folgenden; bei 366
Tagen ab 2. Juli 2027 sind es genau zwei Hälften. -/
theorem hoeheres_ausmass_grenze :
    jahrDesHoeherenAusmasses true ⟨2026, 7, 2⟩ = some 2026 ∧ jahrDesHoeherenAusmasses true ⟨2026, 7, 3⟩ = some 2027 ∧
    jahrDesHoeherenAusmasses true ⟨2027, 7, 2⟩ = none ∧ jahrDesHoeherenAusmasses true ⟨2000, 3, 1⟩ = some 2000 ∧
    jahrDesHoeherenAusmasses true ⟨1999, 3, 1⟩ = none := by decide +kernel

/-- Ein Jahr Betriebszugehörigkeit genügt; Studienabschluss, ausländische Schule und Haftzeit. -/
theorem anrechnung_nebenregeln :
    restImUmstellungszeitraum 12 30 0 0 = some (10950, 365) ∧
    moeglicherAbschluss 2026 true = ⟨2026, 6, 30⟩ ∧ moeglicherAbschluss 2026 false = ⟨2026, 12, 31⟩ ∧
    auslandsschuleZaehlt true true false = true ∧ auslandsschuleZaehlt true false true = true ∧
    auslandsschuleZaehlt true false false = false ∧ auslandsschuleZaehlt false true true = false ∧
    haftMonateAnrechenbar 24 6 = 18 := by decide

/-- Genau drei Monate vorher genügen; die Klage am 56. oder 42. Tag vor dem Antritt hindert, am 57. und 41. nicht. Antritt am
28. Februar 2027: Der letzte Tag für die Bekanntgabe ist Samstag, der 28. November 2026; am 30. November ist es zu spät.
Antritt am 8. März 2027: Der 8. Dezember 2026 ist ein Feiertag, also sicher rechtzeitig bis 7. Dezember, am 8. offen. Die
Klage am 42. Tag vor dem Antritt am 6. Juni 2027 (Sonntag, 25. April) ist offen, am Samstag davor sicher. -/
theorem antritt_grenztage :
    antrittOhneEinigung true 12 ⟨2026, 4, 1⟩ ⟨2026, 7, 1⟩ true none = some .ja ∧
    antrittOhneEinigung true 12 ⟨2026, 3, 1⟩ ⟨2026, 7, 1⟩ true (some ⟨2026, 5, 6⟩) = some .nein ∧
    antrittOhneEinigung true 12 ⟨2026, 3, 1⟩ ⟨2026, 7, 1⟩ true (some ⟨2026, 5, 21⟩) = some .ja ∧
    antrittOhneEinigung true 12 ⟨2026, 11, 28⟩ ⟨2027, 2, 28⟩ true none = some .ja ∧
    antrittOhneEinigung true 12 ⟨2026, 11, 30⟩ ⟨2027, 2, 28⟩ true none = some .nein ∧
    bekanntgabeRechtzeitig ⟨2026, 12, 7⟩ ⟨2027, 3, 8⟩ = .ja ∧ bekanntgabeRechtzeitig ⟨2026, 12, 8⟩ ⟨2027, 3, 8⟩ = .offen ∧
    klageHindert ⟨2027, 6, 6⟩ (some ⟨2027, 4, 24⟩) = .ja ∧ klageHindert ⟨2027, 6, 6⟩ (some ⟨2027, 4, 26⟩) = .nein ∧
    klageHindert ⟨2027, 6, 6⟩ (some ⟨2027, 4, 25⟩) = .offen ∧
    antrittOhneEinigung true 12 ⟨2026, 7, 2⟩ ⟨2026, 7, 1⟩ true none = none ∧
    antrittOhneEinigung true 12 ⟨2026, 2, 30⟩ ⟨2026, 7, 1⟩ true none = none := by decide +kernel

/-- Entgeltbegriff: nur der Kollektivvertrag nach § 18 Abs 4 ArbVG. Berechnungsart: jeder Kollektivvertrag (RS0077541),
nie Betriebsvereinbarung oder Arbeitsvertrag. -/
theorem abweichung_nach_gegenstand :
    abweichendeRegelungWirksam .entgeltbegriff .kollektivvertragSonst = false ∧
    abweichendeRegelungWirksam .berechnungsart .kollektivvertragSonst = true ∧
    abweichendeRegelungWirksam .entgeltbegriff .kollektivvertrag18Abs4 = true ∧
    abweichendeRegelungWirksam .berechnungsart .kollektivvertrag18Abs4 = true ∧
    abweichendeRegelungWirksam .berechnungsart .betriebsvereinbarung = false ∧
    abweichendeRegelungWirksam .entgeltbegriff .arbeitsvertrag = false := by decide

/-- Bestätigungen aus dem Ausland, Zahlung beim Antritt, abweichende Berechnung und Teilzeit. -/
theorem nachweis_und_entgelt :
    pflichtenErfuellt ⟨true, false, false, true, false, true, true, false⟩ = true ∧
    pflichtenErfuellt ⟨true, false, false, true, false, true, false, true⟩ = true ∧
    imVorausGezahlt ⟨2026, 7, 1⟩ ⟨2026, 7, 1⟩ = true ∧ imVorausGezahlt ⟨2026, 6, 30⟩ ⟨2026, 7, 1⟩ = true ∧
    imVorausGezahlt ⟨2026, 7, 2⟩ ⟨2026, 7, 1⟩ = false ∧
    arbeitszeitFuerErsatz true .entlassungOhneVerschulden 20 40 = 40 ∧
    arbeitszeitFuerErsatz true .begruendeterAustritt 20 40 = 40 ∧ arbeitszeitFuerErsatz true .einvernehmlich 20 40 = 40 := by
  decide

/-- Monate zurück am Monatsende: Fehlt der Tag, gilt der letzte des Monats. -/
theorem monate_zurueck_monatsende :
    monateZurueck ⟨2027, 5, 31⟩ 3 = ⟨2027, 2, 28⟩ ∧ monateZurueck ⟨2028, 5, 31⟩ 3 = ⟨2028, 2, 29⟩ ∧
    monateZurueck ⟨2027, 12, 31⟩ 3 = ⟨2027, 9, 30⟩ ∧ monateZurueck ⟨2027, 1, 31⟩ 3 = ⟨2026, 10, 31⟩ ∧
    monateZurueck ⟨2027, 3, 31⟩ 4 = ⟨2026, 11, 30⟩ ∧ monateZurueck ⟨2029, 5, 31⟩ 3 = ⟨2029, 2, 28⟩ ∧
    monateZurueck ⟨2032, 5, 31⟩ 3 = ⟨2032, 2, 29⟩ ∧ monateZurueck ⟨2036, 5, 31⟩ 3 = ⟨2036, 2, 29⟩ := by decide

/-- Am Antrittstag bekanntgegeben ist zu spät, aber kein unmöglicher Ablauf; ein Umstellungszeitraum von 366 Tagen ist
möglich, einer von 367 nicht. -/
theorem antritt_am_tag_der_bekanntgabe :
    antrittOhneEinigung true 12 ⟨2027, 6, 7⟩ ⟨2027, 6, 7⟩ true none = some .nein ∧
    anspruchUmstellung 30 366 = some (21930, 365) ∧ anspruchUmstellung 30 367 = none := by decide +kernel

end AustrianLawLean.UrlG.Antritt2

import AustrianLawLean.HDG.Verjaehrung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Heeresdisziplinargesetz 2014: Einspruch, Beschwerde, Aufhebung, Wiederaufnahme, Ladung (§§ 29, 31, 35, 36, 65, 66, 67, 72 HDG)

Keine Rechtsauskunft. Siehe README.

Bund, Gesetzesnummer 20008766.

Fassung: RIS, Bundesrecht, Heeresdisziplinargesetz 2014, Gesetzesnummer `20008766`: § 23 (`NOR40215965`), § 29 (`NOR40215969`), § 31 (`NOR40160854`), § 35 (`NOR40215971`), § 36 (`NOR40215972`),
§ 65 (`NOR40160888`), § 66 (`NOR40218506`), § 67 (`NOR40218507`), § 72 (`NOR40249188`). Abgerufen am 31. Dezember 2026.

## Geltungsbeginn

Die Funktionen, die den Tag der angefochtenen oder aufzuhebenden Entscheidung bzw. der Handlung nehmen, antworten vor dem
Geltungsbeginn mit `offen`. §§ 65 und 67 stehen im Abschnitt über das Kommandantenverfahren; für Erkenntnisse eines Senats
der Bundesdisziplinarbehörde (`senat`) antworten `beschwerdeRechtzeitig` und die Aufhebungsfristen nach § 67 Abs 2 und 3 mit
`offen` (Beschwerdefrist nach dem VwGVG, hier nicht nachgebaut). §§ 65 Abs 1 und 90 sind durch das Wehrdienstreformgesetz (BGBl.
I Nr. 127/2026) in diesen Punkten nicht geändert. Ab 1. Jänner 2027 tragen die §§ 65 und 72 neue Dokumentnummern (`NOR40282404`,
`NOR40282405`); die hier gerechneten Fristen lauten gleich.

* § 65 steht im RIS seit dem 22. Jänner 2014 (`geltungsbeginn`) ohne frühere Fassung. § 67 (`NOR40160890` bis 30. November
  2019) nennt dieselben Fristen und Gründe; geändert hat sich die Bezeichnung des Ministers.
* § 66 Abs 1a (Verzicht) gilt seit dem 1. Dezember 2019 (§ 89 Abs 5). Die Vorfassung (`NOR40160889`) enthält keinen Verzicht;
  ein Verzicht vor diesem Tag wird `offen`.
* § 72 betrifft seit dem 9. Juli 2019 die Senate der Bundesdisziplinarbehörde. Für Verfahren bei der Disziplinarkommission gilt
  nach § 90 Abs 3 bis 30. September 2020 die alte Rechtslage; die Ladungsfrist rechnet das Modell ab dem 1. Oktober 2020
  (`senatsbeginn`).
* § 36 Abs 5 (zehn Jahre) steht in der Vorfassung (`NOR40160859`) für das Kommissionsverfahren gleich.

## Fristen

§ 23 Z 1 HDG wendet die §§ 32 und 33 AVG an. Das Ende einer Frist des Beschuldigten rückt daher nach § 33 Abs 2 AVG auf den
nächsten Werktag. Bei den Fristen der Behörde (§ 67, Höchstfristen) ist eine Verschiebung eine offene Lesart: bis zum
rechnerischen Ende `ja`, nach dem verschobenen `nein`, dazwischen `offen`. Die Tage des Postlaufs zählen nach § 33 Abs 3 AVG
nicht, und nach § 31 HDG auch nicht die Tage des Dienstweges. `eingebracht` ist daher der Tag, an dem die Eingabe zur Post
oder auf den Dienstweg gegeben oder bei der Stelle selbst eingebracht wird. Den Beginn bestimmen § 35 Abs 1 und § 29 Abs 1
(`fristbeginn`).
Berührt eine Frist die Zeit vom 22. März bis 30. April 2020 (COVID-19-Regeln), wird aus einem Versäumnis `offen`.

## Zitate

* **§ 31 HDG 2014:** „Die Tage des Laufes des Dienstweges sind in den Fristenlauf nicht einzurechnen.“
* **§ 35 Abs 1 HDG 2014:** „Die Einbringungsfrist beginnt für jede Partei im Falle 1. der ausschließlich mündlichen Erlassung des
  Bescheides mit dessen Verkündung und 2. der schriftlichen Ausfertigung eines mündlichen Bescheides oder der schriftlichen
  Erlassung eines Bescheides mit der an die Partei erfolgten Zustellung.“
* **§ 35 Abs 2 HDG 2014:** „Auf Grund einer ausschließlich vom Beschuldigten oder zu seinen Gunsten erhobenen Beschwerde darf keine
  strengere Strafe verhängt werden als in der angefochtenen Entscheidung.“
* **§ 29 Abs 1 Satz 3 HDG 2014:** „Ist der Verteidiger zustellbevollmächtigt, so treten die Rechtswirkungen der Zustellung für den
  Beschuldigten mit dem Zeitpunkt der Zustellung an den Verteidiger ein.“
* **§ 65 Abs 1 HDG 2014:** „Die Beschwerdefrist gegen Disziplinarerkenntnisse beträgt zwei Wochen. Gehört der Beschuldigte in jenem
  Zeitpunkt, in dem das Disziplinarerkenntnis gefällt wird, dem Miliz- oder Reservestand an, so beträgt die Beschwerdefrist vier
  Wochen.“
* **§ 66 Abs 1 HDG 2014:** „Die Einspruchsfrist beträgt eine Woche. Gehört der Beschuldigte in jenem Zeitpunkt, in dem die
  Disziplinarverfügung gefällt wird, dem Miliz- oder Reservestand an, so beträgt die Einspruchsfrist zwei Wochen.“
* **§ 66 Abs 1a HDG 2014:** „Ein Einspruch ist nicht mehr zulässig, wenn der Beschuldigte nach Erlassung der Disziplinarverfügung
  ausdrücklich auf den Einspruch verzichtet hat.“
* **§ 66 Abs 2 HDG 2014:** „Im weiteren Verfahren hat die Disziplinarbehörde auf den Inhalt der außer Kraft getretenen
  Disziplinarverfügung keine Rücksicht zu nehmen und darf auch eine andere Strafe aussprechen.“
* **§ 67 Abs 1 HDG 2014:** „Diese Aufhebung ist binnen drei Jahren nach Eintritt der Rechtskraft der Entscheidung zulässig.“
* **§ 67 Abs 2 HDG 2014:** „Diese Aufhebung ist binnen drei Jahren nach dessen Erlassung zulässig.“
* **§ 36 Abs 2 HDG 2014:** „Im Falle der Wiederaufnahme des Verfahrens auf Antrag des Beschuldigten sowie der Wiedereinsetzung in den
  vorigen Stand darf über den Beschuldigten keine strengere als die bereits verhängte Strafe ausgesprochen werden.“
* **§ 36 Abs 5 HDG 2014:** „Die Wiederaufnahmefristen von drei Jahren nach § 69 Abs. 2 und 3 AVG betragen im Senatsverfahren zehn
  Jahre.“
* **§ 72 Abs 5 HDG 2014:** „Die mündliche Verhandlung ist so festzusetzen, dass zwischen ihr und der Zustellung der Ladung an die
  Parteien ein Zeitraum von mindestens zwei Wochen liegt.“

## Rechtsprechung

Abgefragt am 31. Dezember 2026 (Vwgh, Rechtssätze): `HDG 2014 §36`, `§65`, `§66`, `§67` je 0 Treffer; `§72` 1 Treffer
(Ra 2017/09/0047, zur Weisungspflicht bei der Einleitung, nicht zur Ladung).

## Befunde

* **Ladungsfrist:** Ob eine Verhandlung am vierzehnten Tag nach der Zustellung der Ladung genügt, ist nicht entschieden: Zwischen den
  beiden Tagen liegen dann nur 13 volle Tage. Das Modell gibt an diesem Tag `offen`.
* Der Einspruch setzt die Verfügung außer Kraft, und die Behörde darf danach eine andere, auch strengere Strafe aussprechen
  (§ 66 Abs 2). Auf eine Beschwerde nur zugunsten des Beschuldigten darf nicht strenger gestraft werden (§ 35 Abs 2). Nach Wiederaufnahme auf Antrag des Beschuldigten oder Wiedereinsetzung darf sie das nicht (§ 36 Abs 2).

## Nicht modelliert

* @nicht-modelliert 20008766/p36/abs1: Gelegenheit zur Stellungnahme
* @nicht-modelliert 20008766/p65/abs2: Einbringungsstelle nach Übergang der Befugnisse
* @nicht-modelliert 20008766/p65/abs3: Entscheidungsfrist des Bundesverwaltungsgerichtes (sechs Wochen, ohne genannte Folge)
* @nicht-modelliert 20008766/p66/abs3: Einbringungsstelle nach Übergang der Befugnisse
* @nicht-modelliert 20008766/p67/abs4: Aufhebung einer Einstellung (eigene Frist von drei Monaten)
* @nicht-modelliert 20008766/p72/abs1: Zuweisung an den Senat und Erhebungen
* @nicht-modelliert 20008766/p72/abs2: Einleitungsbeschluss oder Einstellung; Beschwerdeentscheidung binnen sechs Wochen
* @nicht-modelliert 20008766/p67/abs2/satz1: wer aufhebt und an wen zurückverwiesen wird (Gründe in `grundErkenntnis`)
* @nicht-modelliert 20008766/p72/abs3/satz1: der Umlaufweg selbst (‚kann‘; Voraussetzungen in `umlaufbeschluss`)
* @nicht-modelliert 20008766/p72/abs3/satz3-4: Form der Zustimmung und Aktenvermerk
* @nicht-modelliert 20008766/p72/abs5/satz2-5: Entscheidung über Beweisanträge, Ort und Zeit, Ladungen
* @nicht-modelliert 20008766/p72/abs4: Mitteilung der Senatszusammensetzung
* @nicht-modelliert 20008766/p72/abs6: Rechtsfolgen der Dienstenthebung
* @nicht-modelliert 20008766/p29/abs1/satz1-2: Zustellung zu eigenen Handen, auch an den Verteidiger
* @nicht-modelliert 20008766/p29/abs2: Zustellfristen im Senatsverfahren und Zustellung an Vorgesetzte und Dienstbehörde
* @nicht-modelliert 20008766/p36/abs4/satz1: die Bewilligung hebt den früheren Bescheid nicht auf (keine eigene Rechtsfolge hier)
* @nicht-modelliert 20008766/p35/abs3: Eintritt der Bundesministerin oder des Bundesministers vor dem Bundesverwaltungsgericht
* @nicht-modelliert 20008766/p35/abs1/satz1-2: Einbringungsstelle und Form (Einspruch schriftlich oder mündlich, Beschwerde nur
  schriftlich); die Funktionen nehmen an, dass richtig eingebracht wurde
* **§ 36 Abs 4 Satz 1:** die Bewilligung hebt den früheren Bescheid nicht auf.
-/

-- Modultabelle: §§ 36 Abs 2 bis 7, 65 Abs 1, 66 Abs 1 bis 2, 67 Abs 1 bis 3 und 5, 72 Abs 3 und 5 HDG 2014 (Einspruch, Beschwerde, Aufhebung, Ladung) | `beschwerde_miliz_laenger`, `ladung_vierzehn_offen`, `einspruch_nach_verzicht_nein`

namespace AustrianLawLean.HDG.Rechtsmittel

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende

def geltungsbeginn : Datum := ⟨2014, 1, 22⟩
def verzichtAb : Datum := ⟨2019, 12, 1⟩
def senatsbeginn : Datum := ⟨2020, 10, 1⟩

/-- Berührt die Frist von `beginn` bis `ende` die Zeit der COVID-19-Fristenregeln 2020? -/
def beruehrtFruehjahr2020 (beginn ende : Datum) : Bool :=
  Datum.le beginn ⟨2020, 4, 30⟩ && Datum.le ⟨2020, 3, 22⟩ ende

/-- Rechtzeitigkeit einer Eingabe des Beschuldigten binnen `tage` Tagen ab `beginn` (§§ 32 Abs 2 und 33 Abs 2 AVG über § 23 HDG).
    Eine Eingabe vor `beginn` ist `offen`. `eingebracht` ist der Tag, an dem die Eingabe auf den Dienstweg oder zur Post
    gegeben wird; die Tage des Dienstweges zählen so nicht mit (§ 31 HDG).
    @key 20008766/p31/t1 -/
def binnenTagen (tage : Nat) (beginn eingebracht : Datum) : Wertung :=
  if Datum.lt eingebracht beginn then .offen
  else
    let ende := fristendeAvg33 (Datum.plusTage beginn tage)
    if Datum.le eingebracht ende then .ja
    else if beruehrtFruehjahr2020 beginn ende then .offen
    else .nein

/-! ## Beschwerde (§ 65) -/

/-! ## Beginn der Frist (§§ 29 Abs 1, 35 Abs 1) -/

/-- Der Tag, mit dem die Frist für den Beschuldigten beginnt: die Verkündung, wenn der Bescheid ausschließlich mündlich erlassen
    wird, sonst die Zustellung, bei einem zustellbevollmächtigten Verteidiger die an diesen. `none`: noch nicht zugestellt.
    @key 20008766/p35/abs1/satz3
    @key 20008766/p35/abs1/z1
    @key 20008766/p35/abs1/z2
    @key 20008766/p29/abs1/satz3 -/
def fristbeginn (ausschliesslichMuendlich : Bool) (verkuendet : Datum) (verteidigerZustellbevollmaechtigt : Bool)
    (zustellungBeschuldigter zustellungVerteidiger : Option Datum) : Option Datum :=
  if ausschliesslichMuendlich then some verkuendet
  else if verteidigerZustellbevollmaechtigt then zustellungVerteidiger
  else zustellungBeschuldigter

def beschwerdeTage (milizOderReserve : Bool) : Nat := if milizOderReserve then 28 else 14

/-- Ist die Beschwerde gegen ein Disziplinarerkenntnis rechtzeitig? `milizOderReserve`: Standeszugehörigkeit, als das Erkenntnis
    gefällt wurde. `erkenntnis`: Tag der Fällung. `senat`: Erkenntnis eines Senats (dort gilt § 65 nicht, `offen`).
    @key 20008766/p65/abs1 -/
def beschwerdeRechtzeitig (senat : Bool) (erkenntnis beginn eingebracht : Datum) (milizOderReserve : Bool) : Wertung :=
  if senat || Datum.lt erkenntnis geltungsbeginn then .offen
  else binnenTagen (beschwerdeTage milizOderReserve) beginn eingebracht

/-! ## Einspruch (§ 66) -/

def einspruchTage (milizOderReserve : Bool) : Nat := if milizOderReserve then 14 else 7

/-- Ist der Einspruch gegen eine Disziplinarverfügung zulässig und rechtzeitig? Hat der Beschuldigte vorher, aber nach der
    Erlassung, ausdrücklich verzichtet (`verzichtetAm`), `nein` (seit 1. Dezember 2019; davor `offen`). Verzicht und Einspruch am
    selben Tag: `offen`. Ein Verzicht nach dem Einspruch nimmt ihm nichts.
    @key 20008766/p66/abs1/satz1
    @key 20008766/p66/abs1/satz3
    @key 20008766/p66/abs1/satz4
    @key 20008766/p66/abs1a -/
def einspruchRechtzeitig (verfuegung beginn eingebracht : Datum) (milizOderReserve : Bool) (verzichtetAm : Option Datum) :
    Wertung :=
  if Datum.lt verfuegung geltungsbeginn then .offen
  else
    let frist := binnenTagen (einspruchTage milizOderReserve) beginn eingebracht
    match verzichtetAm with
    | none => frist
    | some v =>
      if frist = .nein then .nein
      else if Datum.lt v verfuegung || Datum.lt eingebracht v then frist
      else if Datum.lt v eingebracht then (if Datum.lt v verzichtAb then .offen else .nein)
      else .offen

/-- Was der rechtzeitige Einspruch bewirkt. -/
inductive Einspruchsfolge where
  /-- Die Verfügung tritt außer Kraft; das Verfahren läuft als ordentliches Verfahren weiter. -/
  | ausserKraftVerfahrenLaeuft
  /-- Die Verfügung bleibt. -/
  | bleibt
  | offen
  deriving DecidableEq, Repr

/-- @key 20008766/p66/abs1/satz2
    @key 20008766/p66/abs1/satz5
    @key 20008766/p66/abs1/satz6 -/
def einspruchsfolge : Wertung → Einspruchsfolge
  | .ja => .ausserKraftVerfahrenLaeuft
  | .nein => .bleibt
  | .offen => .offen

/-- Auf welchem Weg die Sache erneut verhandelt wird. -/
inductive Neubefassung where
  | nachEinspruch
  /-- Beschwerde, die ausschließlich der Beschuldigte oder jemand zu seinen Gunsten erhoben hat. -/
  | beschwerdeNurZugunsten
  | wiederaufnahmeAufAntragDesBeschuldigten
  | wiedereinsetzung
  | wiederaufnahmeZumNachteil
  deriving DecidableEq, Repr

/-- Darf eine strengere Strafe als die bereits verhängte ausgesprochen werden? Bei der Wiederaufnahme zum Nachteil sagt § 36 Abs 2
    nichts (`offen`). @key 20008766/p36/abs2
    @key 20008766/p66/abs2
    @key 20008766/p35/abs2 -/
def strengereStrafeZulaessig : Neubefassung → Wertung
  | .nachEinspruch => .ja
  | .beschwerdeNurZugunsten => .nein
  | .wiederaufnahmeAufAntragDesBeschuldigten => .nein
  | .wiedereinsetzung => .nein
  | .wiederaufnahmeZumNachteil => .offen

/-! ## Außerordentliche Rechtsmittel (§ 36) -/

inductive Antragsteller where
  | beschuldigter
  | ehegatte
  | eingetragenerPartner
  | verwandterAufOderAbsteigend
  | andere
  | disziplinaranwalt
  deriving DecidableEq, Repr

/-- Wer nach dem Tod des Betroffenen die Wiederaufnahme oder Wiedereinsetzung beantragen darf: auch Ehegatten, eingetragene
    Partner und Verwandte in auf- und absteigender Linie. Von Geschwistern spricht Abs 3 nicht (`andere`: `offen`); auch
    `beschuldigter` und `disziplinaranwalt` sind `offen`, weil Abs 3 nur sagt, wer ‚auch‘ darf.
    @key 20008766/p36/abs3 -/
def antragNachTodMoeglich : Antragsteller → Wertung
  | .ehegatte | .eingetragenerPartner | .verwandterAufOderAbsteigend => .ja
  | _ => .offen

/-- Der Disziplinaranwalt darf die Wiedereinsetzung nicht beantragen; über andere sagt Abs 7 nichts.
    @key 20008766/p36/abs7 -/
def wiedereinsetzungAusgeschlossen (a : Antragsteller) : Bool := a == .disziplinaranwalt

/-- Die Frist nach § 69 Abs 2 und 3 AVG in Jahren. @key 20008766/p36/abs5 -/
def wiederaufnahmeJahre (senatsverfahren : Bool) : Nat := if senatsverfahren then 10 else 3

/-- Hat die weitere Vollstreckung zu unterbleiben? @key 20008766/p36/abs4/satz2 -/
def vollstreckungRuht (bewilligt aufAntragDesBeschuldigten vollstaendigVollstreckt : Bool) : Bool :=
  bewilligt && aufAntragDesBeschuldigten && !vollstaendigVollstreckt

/-- Die Wiederaufnahme zum Nachteil: nur innerhalb der Verjährungsfristen des § 3; die sechs Monate beginnen mit der Kenntnis der
    Disziplinarbehörde vom Wiederaufnahmegrund. @key 20008766/p36/abs6 -/
def wiederaufnahmeZumNachteil (kenntnisVomGrund beendigung wiederaufnahme : Datum) : Wertung :=
  Verjaehrung.einleitungRechtzeitig kenntnisVomGrund beendigung wiederaufnahme

/-! ## Aufhebung durch den Bundesminister (§ 67) -/

/-- Zulässig bis zum rechnerischen Ende `ja`, nach dem nach § 33 Abs 2 AVG verschobenen `nein`, dazwischen `offen`. -/
def hoechstfrist (beginn ende tag : Datum) : Wertung :=
  if Datum.lt tag beginn then .offen
  else
    match rechtzeitigMitOderOhneVerschiebung ende tag with
    | .nein => if beruehrtFruehjahr2020 beginn ende then .offen else .nein
    | w => w

/-- Ist die Aufhebung wegen der Fehler nach Abs 1 (Disziplinarverfügung) noch zulässig? `rechtskraft` ist der Tag des Eintritts,
    `none`: noch nicht rechtskräftig (Abs 1: ‚unabhängig von deren Rechtskraft‘).
    @key 20008766/p67/abs1/s1 -/
def aufhebungVerfuegungFristgerecht (erlassung : Datum) (rechtskraft : Option Datum) (tag : Datum) : Wertung :=
  if Datum.lt erlassung geltungsbeginn || Datum.lt tag erlassung then .offen
  else
    match rechtskraft with
    | none => .ja
    | some r => if Datum.lt tag r then .ja else hoechstfrist r (Datum.plusJahre r 3) tag

/-- Abs 2: drei Jahre ab Erlassung des Disziplinarerkenntnisses. @key 20008766/p67/abs2/s1 -/
def aufhebungErkenntnisFristgerecht (senat : Bool) (erlassung tag : Datum) : Wertung :=
  if senat || Datum.lt erlassung geltungsbeginn then .offen
  else hoechstfrist erlassung (Datum.plusJahre erlassung 3) tag

/-- Liegt ein Grund zur Aufhebung einer Disziplinarverfügung nach Abs 1 vor? @key 20008766/p67/abs1/satz1
    @key 20008766/p67/abs1/z1
    @key 20008766/p67/abs1/z2 -/
def grundVerfuegung (voraussetzungenFehlten strengereStrafe : Wertung) : Wertung :=
  voraussetzungenFehlten.oder strengereStrafe

/-- Grund bei einem Disziplinarerkenntnis (Abs 2): Verfahrensfehler, die zu einer anderen Entscheidung hätten führen können,
    oder Überschreitung der Strafbefugnis. @key 20008766/p67/abs2/z1
    @key 20008766/p67/abs2/z2 -/
def grundErkenntnis (verfahrensfehlerRelevant strafbefugnisUeberschritten : Wertung) : Wertung :=
  verfahrensfehlerRelevant.oder strafbefugnisUeberschritten

/-- Aufhebung wegen grober Verletzung der Strafbemessung (Abs 3). Bei Beschwerde an das Bundesverwaltungsgericht bis zu dessen
    rechtskräftiger Entscheidung (`gerichtRechtskraeftigAm = none`: noch keine), sonst bis drei Monate nach Rechtskraft
    (`rechtskraft = none`: noch nicht rechtskräftig). Am Tag der Gerichtsentscheidung `offen`.
    @key 20008766/p67/abs3 -/
def aufhebungStrafbemessungFristgerecht (senat : Bool) (erlassung : Datum) (beschwerdeErhoben : Bool)
    (gerichtRechtskraeftigAm rechtskraft : Option Datum) (tag : Datum) : Wertung :=
  if senat || Datum.lt erlassung geltungsbeginn || Datum.lt tag erlassung then .offen
  else if beschwerdeErhoben then
    match gerichtRechtskraeftigAm with
    | none => .ja
    | some g => if Datum.lt tag g then .ja else if Datum.lt g tag then .nein else .offen
  else
    match rechtskraft with
    | none => .ja
    | some r => hoechstfrist erlassung (Datum.plusMonate r 3) tag

/-- Eine Aufhebung ist nur schriftlich möglich. @key 20008766/p67/abs5 -/
def aufhebungWirksam (schriftlich : Bool) (grund fristgerecht : Wertung) : Wertung :=
  if schriftlich then grund.und fristgerecht else .nein

/-! ## Ladung und Umlaufbeschluss (§ 72) -/

/-- Liegen zwischen Zustellung der Ladung und der Verhandlung mindestens zwei Wochen? Am vierzehnten Tag `offen`.
    @key 20008766/p72/abs5/satz6 -/
def ladungsfristGewahrt (zugestellt verhandlung : Datum) : Wertung :=
  if Datum.lt zugestellt senatsbeginn then .offen
  else
    if Datum.le (Datum.plusTage zugestellt 15) verhandlung then .ja
    else if verhandlung = Datum.plusTage zugestellt 14 then .offen
    else .nein

/-- Umlaufbeschluss: begründeter Antrag des Vorsitzenden und Zustimmung aller anderen Mitglieder. `none` bei mehr Zustimmungen
    als anderen Mitgliedern oder ohne andere Mitglieder. @key 20008766/p72/abs3/satz2 -/
def umlaufbeschluss (begruendeterAntrag : Bool) (zustimmungen andereMitglieder : Nat) : Option Bool :=
  if andereMitglieder = 0 ∨ andereMitglieder < zustimmungen then none
  else some (begruendeterAntrag && decide (zustimmungen = andereMitglieder))

/-- Ab der Erlassung des Einleitungsbeschlusses können die Parteien Beweisanträge für die mündliche Verhandlung stellen.
    Ein früherer Antrag ist kein solcher Beweisantrag. @key 20008766/p72/abs5/satz1 -/
def beweisantragAbErlassung (erlassung antrag : Datum) : Bool := Datum.le erlassung antrag

/-! ## Sätze -/

/-- Ein Einspruch nach einem ausdrücklichen Verzicht (ab dem 1. Dezember 2019) ist nicht zulässig, auch innerhalb der Frist. -/
theorem einspruch_nach_verzicht_nein (v b e z : Datum) (m : Bool) (hg : Datum.lt v geltungsbeginn = false)
    (h1 : Datum.lt z v = false) (h2 : Datum.lt e z = false) (h3 : Datum.lt z e = true) (hv : Datum.lt z verzichtAb = false) :
    einspruchRechtzeitig v b e m (some z) = .nein := by
  simp [einspruchRechtzeitig, hg, h1, h2, h3, hv]

/-- Die Fristen für Miliz und Reserve sind doppelt so lang. -/
theorem beschwerde_miliz_laenger (m : Bool) :
    beschwerdeTage true = 2 * beschwerdeTage false ∧ einspruchTage true = 2 * einspruchTage false ∧
      einspruchTage m < beschwerdeTage m := by
  cases m <;> decide

/-- Am vierzehnten Tag nach der Zustellung der Ladung ist offen, ob die Frist gewahrt ist. -/
theorem ladung_vierzehn_offen (z v : Datum) (hs : Datum.lt z senatsbeginn = false) (h : v = Datum.plusTage z 14)
    (h15 : Datum.le (Datum.plusTage z 15) v = false) : ladungsfristGewahrt z v = .offen := by
  subst h
  simp [ladungsfristGewahrt, hs, h15]

theorem hdg_beispiel_beschwerde :
    beschwerdeRechtzeitig false ⟨2027, 3, 11⟩ ⟨2027, 3, 11⟩ ⟨2027, 3, 25⟩ false = .ja ∧
    beschwerdeRechtzeitig false ⟨2027, 3, 11⟩ ⟨2027, 3, 11⟩ ⟨2027, 3, 26⟩ false = .nein ∧
    beschwerdeRechtzeitig false ⟨2027, 3, 12⟩ ⟨2027, 3, 12⟩ ⟨2027, 3, 30⟩ false = .ja ∧
    beschwerdeRechtzeitig false ⟨2027, 3, 12⟩ ⟨2027, 3, 12⟩ ⟨2027, 3, 31⟩ false = .nein ∧
    beschwerdeRechtzeitig false ⟨2027, 2, 26⟩ ⟨2027, 2, 26⟩ ⟨2027, 3, 30⟩ true = .ja ∧
    beschwerdeRechtzeitig false ⟨2027, 2, 26⟩ ⟨2027, 2, 26⟩ ⟨2027, 3, 30⟩ false = .nein ∧
    beschwerdeRechtzeitig false ⟨2013, 3, 1⟩ ⟨2013, 3, 1⟩ ⟨2013, 3, 2⟩ false = .offen ∧
    beschwerdeRechtzeitig false ⟨2020, 3, 16⟩ ⟨2020, 3, 16⟩ ⟨2020, 4, 20⟩ false = .offen ∧
    beschwerdeRechtzeitig false ⟨2027, 3, 11⟩ ⟨2027, 3, 11⟩ ⟨2027, 3, 10⟩ false = .offen ∧
    beschwerdeRechtzeitig true ⟨2027, 1, 4⟩ ⟨2027, 1, 4⟩ ⟨2027, 1, 25⟩ false = .offen := by decide +kernel

theorem beispiel_einspruch :
    einspruchRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 1, 4⟩ ⟨2027, 1, 11⟩ false none = .ja ∧
    einspruchRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 1, 4⟩ ⟨2027, 1, 12⟩ false none = .nein ∧
    einspruchRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 1, 4⟩ ⟨2027, 1, 18⟩ true none = .ja ∧
    einspruchRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 1, 4⟩ ⟨2027, 1, 19⟩ true none = .nein ∧
    einspruchRechtzeitig ⟨2026, 12, 30⟩ ⟨2026, 12, 30⟩ ⟨2027, 1, 7⟩ false none = .ja ∧
    einspruchRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 1, 4⟩ ⟨2027, 1, 6⟩ false (some ⟨2027, 1, 5⟩) = .nein ∧
    einspruchRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 1, 4⟩ ⟨2027, 1, 5⟩ false (some ⟨2027, 1, 6⟩) = .ja ∧
    einspruchRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 1, 4⟩ ⟨2027, 1, 5⟩ false (some ⟨2027, 1, 5⟩) = .offen ∧
    einspruchRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 1, 4⟩ ⟨2027, 1, 5⟩ false (some ⟨2027, 1, 3⟩) = .ja ∧
    einspruchRechtzeitig ⟨2019, 11, 4⟩ ⟨2019, 11, 4⟩ ⟨2019, 11, 5⟩ false (some ⟨2019, 11, 4⟩) = .offen ∧
    einspruchsfolge .ja = .ausserKraftVerfahrenLaeuft ∧ einspruchsfolge .nein = .bleibt ∧ einspruchsfolge .offen = .offen := by
  decide +kernel

theorem beispiel_aufhebung :
    aufhebungVerfuegungFristgerecht ⟨2024, 2, 1⟩ (some ⟨2024, 2, 29⟩) ⟨2027, 2, 28⟩ = .ja ∧
    aufhebungVerfuegungFristgerecht ⟨2024, 2, 1⟩ (some ⟨2024, 2, 29⟩) ⟨2027, 3, 1⟩ = .offen ∧
    aufhebungVerfuegungFristgerecht ⟨2024, 2, 1⟩ (some ⟨2024, 2, 29⟩) ⟨2027, 3, 2⟩ = .nein ∧
    aufhebungErkenntnisFristgerecht false ⟨2024, 6, 3⟩ ⟨2027, 6, 3⟩ = .ja ∧
    aufhebungErkenntnisFristgerecht false ⟨2024, 6, 3⟩ ⟨2027, 6, 4⟩ = .nein ∧
    aufhebungStrafbemessungFristgerecht false ⟨2027, 1, 11⟩ false none (some ⟨2027, 1, 29⟩) ⟨2027, 4, 29⟩ = .ja ∧
    aufhebungStrafbemessungFristgerecht false ⟨2027, 1, 11⟩ false none (some ⟨2027, 1, 29⟩) ⟨2027, 4, 30⟩ = .nein ∧
    aufhebungStrafbemessungFristgerecht false ⟨2027, 1, 11⟩ false none none ⟨2029, 1, 1⟩ = .ja ∧
    aufhebungStrafbemessungFristgerecht false ⟨2027, 1, 11⟩ true none (some ⟨2027, 1, 29⟩) ⟨2027, 9, 1⟩ = .ja ∧
    aufhebungStrafbemessungFristgerecht false ⟨2027, 1, 11⟩ true (some ⟨2027, 6, 1⟩) none ⟨2027, 6, 1⟩ = .offen ∧
    aufhebungStrafbemessungFristgerecht false ⟨2027, 1, 11⟩ true (some ⟨2027, 6, 1⟩) none ⟨2027, 6, 2⟩ = .nein ∧
    aufhebungWirksam true .ja .ja = .ja ∧ aufhebungWirksam false .ja .ja = .nein ∧ aufhebungWirksam true .nein .ja = .nein ∧
    grundVerfuegung .nein .ja = .ja ∧ grundErkenntnis .nein .nein = .nein ∧
    aufhebungVerfuegungFristgerecht ⟨2024, 2, 1⟩ none ⟨2029, 1, 1⟩ = .ja ∧
    aufhebungVerfuegungFristgerecht ⟨2024, 2, 1⟩ (some ⟨2024, 2, 29⟩) ⟨2024, 2, 5⟩ = .ja ∧
    aufhebungErkenntnisFristgerecht true ⟨2024, 6, 3⟩ ⟨2027, 6, 3⟩ = .offen ∧
    aufhebungStrafbemessungFristgerecht true ⟨2027, 1, 11⟩ false none none ⟨2029, 1, 1⟩ = .offen := by decide +kernel

theorem beispiel_ladung_umlauf :
    ladungsfristGewahrt ⟨2027, 1, 4⟩ ⟨2027, 1, 17⟩ = .nein ∧ ladungsfristGewahrt ⟨2027, 1, 4⟩ ⟨2027, 1, 18⟩ = .offen ∧
    ladungsfristGewahrt ⟨2027, 1, 4⟩ ⟨2027, 1, 19⟩ = .ja ∧ ladungsfristGewahrt ⟨2020, 9, 30⟩ ⟨2020, 11, 1⟩ = .offen ∧
    umlaufbeschluss true 2 2 = some true ∧ umlaufbeschluss true 1 2 = some false ∧ umlaufbeschluss false 2 2 = some false ∧
    umlaufbeschluss true 3 2 = none ∧ umlaufbeschluss true 0 0 = none ∧
    beweisantragAbErlassung ⟨2027, 1, 4⟩ ⟨2027, 1, 4⟩ = true ∧ beweisantragAbErlassung ⟨2027, 1, 4⟩ ⟨2027, 1, 3⟩ = false := by decide +kernel

theorem hdg_beispiel_wiederaufnahme :
    strengereStrafeZulaessig .nachEinspruch = .ja ∧ strengereStrafeZulaessig .wiedereinsetzung = .nein ∧
    strengereStrafeZulaessig .wiederaufnahmeAufAntragDesBeschuldigten = .nein ∧
    strengereStrafeZulaessig .wiederaufnahmeZumNachteil = .offen ∧
    strengereStrafeZulaessig .beschwerdeNurZugunsten = .nein ∧
    fristbeginn true ⟨2027, 1, 4⟩ false none none = some ⟨2027, 1, 4⟩ ∧
    fristbeginn false ⟨2027, 1, 4⟩ false (some ⟨2027, 1, 8⟩) (some ⟨2027, 1, 6⟩) = some ⟨2027, 1, 8⟩ ∧
    fristbeginn false ⟨2027, 1, 4⟩ true (some ⟨2027, 1, 8⟩) (some ⟨2027, 1, 6⟩) = some ⟨2027, 1, 6⟩ ∧
    fristbeginn false ⟨2027, 1, 4⟩ false none none = none ∧
    antragNachTodMoeglich .ehegatte = .ja ∧ antragNachTodMoeglich .andere = .offen ∧
    wiedereinsetzungAusgeschlossen .disziplinaranwalt = true ∧ wiedereinsetzungAusgeschlossen .beschuldigter = false ∧
    wiederaufnahmeJahre true = 10 ∧ wiederaufnahmeJahre false = 3 ∧
    vollstreckungRuht true true false = true ∧ vollstreckungRuht true false false = false ∧
    vollstreckungRuht true true true = false ∧ vollstreckungRuht false true false = false ∧
    wiederaufnahmeZumNachteil ⟨2027, 1, 11⟩ ⟨2026, 1, 1⟩ ⟨2027, 7, 1⟩ = .ja ∧
    wiederaufnahmeZumNachteil ⟨2027, 1, 11⟩ ⟨2026, 1, 1⟩ ⟨2027, 8, 1⟩ = .offen := by decide +kernel

example : einspruchRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 1, 4⟩ ⟨2027, 1, 6⟩ false (some ⟨2027, 1, 5⟩) = .nein :=
  einspruch_nach_verzicht_nein _ _ _ _ _ (by decide) (by decide) (by decide) (by decide) (by decide)
example : einspruchTage true < beschwerdeTage true := (beschwerde_miliz_laenger true).2.2
example : ladungsfristGewahrt ⟨2027, 1, 4⟩ ⟨2027, 1, 18⟩ = .offen :=
  ladung_vierzehn_offen _ _ (by decide) (by decide +kernel) (by decide +kernel)

end AustrianLawLean.HDG.Rechtsmittel

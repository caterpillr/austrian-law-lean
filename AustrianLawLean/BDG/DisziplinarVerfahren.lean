import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.AVG.WiederaufnahmeVerfahrens
import AustrianLawLean.BDG.Disziplinar

/-!
# Bundesbeamte: Disziplinarverfahren, Anzeige, Verteidigung, Einleitung, Verfügung und Wiederaufnahme (§§ 105 bis 111, 116, 120, 122, 123, 131, 132 BDG 1979)

Fassung: Gesetzesnummer `10008470`. RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Beamten-Dienstrechtsgesetz 1979 (BDG 1979):
§ 105 (`NOR40250366`), § 106 (`NOR12112477`), § 107 (`NOR40270941`), § 108 (`NOR40114895`), § 109 (`NOR40171894`), § 110 (`NOR40250367`),
§ 111 (`NOR40215907`), § 116 (`NOR40145332`), § 120 (`NOR12098917`), § 122 (`NOR12098919`), § 123 (`NOR40215911`), § 131 (`NOR40215920`),
§ 132 (`NOR40215921`).

Geltung: Text, wie er am 1. Jänner 2027 gilt. Personenkreis: Beamtinnen und Beamte des Bundes; nicht Vertragsbedienstete, Landes- und
Gemeindebeamte und Richterinnen und Richter; Soldaten stehen unter dem HDG 2014 (§ 91 Abs 2). Für die Parlamentsgruppe tritt die
Disziplinarkommission ein (§ 104a Abs 3).

Ergänzend gelesen (nicht unter Fassung): § 69 AVG (`NOR40148237`), das Modul dazu ist importiert.

Zitate:
* **§ 109 Abs 1 Satz 1 BDG:** „Der unmittelbar oder mittelbar zur Führung der Dienstaufsicht berufene Vorgesetzte (Dienstvorgesetzte) hat bei jedem
  begründeten Verdacht einer Dienstpflichtverletzung die zur vorläufigen Klarstellung des Sachverhaltes erforderlichen Erhebungen zu pflegen und
  sodann unverzüglich im Dienstwege der Dienstbehörde Disziplinaranzeige zu erstatten.“
* **§ 109 Abs 2 Satz 3 BDG:** „Nach Ablauf von drei Jahren ab Mitteilung an die Beamtin oder den Beamten darf eine Belehrung oder Ermahnung zu keinen
  dienstlichen Nachteilen führen und sind die Aufzeichnungen über die Belehrung oder Ermahnung zu vernichten, wenn die Beamtin oder der Beamte in
  diesem Zeitraum keine weitere Dienstpflichtverletzung begangen hat.“
* **§ 110 Abs 2 Satz 1 BDG:** „Die Dienstbehörde kann von der Erlassung einer Disziplinarverfügung oder der Weiterleitung der Disziplinaranzeige
  absehen, wenn das Verschulden geringfügig ist und die Folgen der Dienstpflichtverletzung unbedeutend sind.“
* **§ 116 Abs 2 BDG:** „§ 69 Abs. 2 und 3 des AVG ist mit der Maßgabe anzuwenden, daß die mit drei Jahren festgesetzten Fristen im
  Disziplinarverfahren zehn Jahre betragen.“
* **§ 116 Abs 3 Satz 2 BDG:** „Im Falle der Wiederaufnahme des Verfahrens auf Antrag des Beschuldigten und im Falle der Wiedereinsetzung in den
  vorigen Stand darf über den Beschuldigten keine strengere als die bereits verhängte Strafe ausgesprochen werden.“
* **§ 131 Schlussteil Satz 3 BDG:** „In der Disziplinarverfügung darf nur der Verweis ausgesprochen oder eine Geldbuße bis zur Höhe eines
  Monatsbezuges, auf den die Beamtin oder der Beamte im Zeitpunkt der Erlassung der Disziplinarverfügung Anspruch hat, verhängt werden.“
* **§ 132 Satz 2 BDG:** „Der rechtzeitige Einspruch setzt die Disziplinarverfügung außer Kraft; die Bundesdisziplinarbehörde hat zu entscheiden, ob
  ein Verfahren einzuleiten ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt (VwGH, Rechtssätze): `ris.py judikatur "BDG 1979 §94" --gericht Vwgh` (die ersten 50 durchsucht); zu §§ 105 bis 111, 116, 120, 122, 123,
131 und 132 wurde nicht gesondert abgefragt.

## Spannungen

### § 109 Abs 2 und Abs 1 Satz 2: Belehrung oder Anzeige bei Verdacht einer Straftat
**Art:** Wortlaut. **Wortlaut:** Abs 2 lässt die Anzeige an die Dienstbehörde entfallen, wenn eine Belehrung oder Ermahnung ausreicht; Abs 1 Satz 2
verlangt bei Verdacht einer von Amts wegen zu verfolgenden Straftat, sofort der Dienstbehörde zu berichten. **Modell:** der Bericht geht vor.

## Befunde

**Annahmen und Lesarten:**
* **Einspruchsfrist (§ 132):** zwei Wochen ab Zustellung; das Ende wird nach § 33 Abs 2 AVG verschoben (§ 105 Z 1 wendet diese Bestimmung an).
  Der Postlauf (§ 33 Abs 3 AVG) bleibt außer Betracht: Eingabe ist der Tag, an dem der Einspruch als eingebracht gilt.
* **Zustellung (§ 108 Abs 2):** Ist die Verteidigung zustellungsbevollmächtigt, wirkt die Zustellung an sie; sonst an die beschuldigte Person selbst.
* **Wiederaufnahme (§ 116 Abs 2):** die zwei Wochen ab Kenntnis bleiben, nur die Höchstfrist wird zehn Jahre; Höchstfrist ohne Verschiebung
  auf den nächsten Werktag.

## Nicht modelliert

* Die Erhebungs-, Verständigungs- und Aktenpflichten ohne Frist oder Zahl sowie § 122 (Aktenverschluss); bei den Stellen je mit Folge.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 105 bis 111, 116, 120, 122, 123, 131, 132 BDG (Verfahrensrecht, Disziplinaranzeige, Verteidigung, Einleitung, Verfügung und Einspruch, Wiederaufnahme) | `bdg_verfuegung_nur_verweis_oder_buesse`, `bdg_rechtzeitiger_einspruch_setzt_ausser_kraft`, `bdg_wiederaufnahme_keine_strengere_strafe`, `bdg_alte_belehrung_nur_auf_antrag`

namespace AustrianLawLean.BDG.DisziplinarVerfahren

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-! ## Anwendbares Verfahrensrecht (§ 105) -/

/-- § 105: Ist eine Bestimmung des AVG auf das Disziplinarverfahren anzuwenden? Ausgenommen sind §§ 2 bis 4, 12, 39 Abs 2a, 41, 42, 44a bis 44g, 51,
    57, 58a, 62 Abs 3, 63 bis 67, 68 Abs 2 und 3, 73 Abs 2 und 3 und 75 bis 79; angewandt wird nur, soweit dieser Abschnitt nicht anderes bestimmt.
    `absatz = 0` meint den ganzen Paragrafen. @key p105/t1/satz1 @key p105/z1 @key p105/s1 -/
def avgAnwendbar (paragraph : Nat) (zusatz : String) (absatz : Nat) : Wertung :=
  let ganz : Bool :=
    (decide (2 ≤ paragraph) && decide (paragraph ≤ 4) && zusatz == "") || (paragraph == 12 && zusatz == "") ||
    (paragraph == 41 && zusatz == "") || (paragraph == 42 && zusatz == "") ||
    (paragraph == 44 && (zusatz == "a" || zusatz == "b" || zusatz == "c" || zusatz == "d" || zusatz == "e" || zusatz == "f" || zusatz == "g")) ||
    (paragraph == 51 && zusatz == "") || (paragraph == 57 && zusatz == "") || (paragraph == 58 && zusatz == "a") ||
    (decide (63 ≤ paragraph) && decide (paragraph ≤ 67) && zusatz == "") || (decide (75 ≤ paragraph) && decide (paragraph ≤ 79) && zusatz == "")
  let teil : List (Nat × Nat) := [(62, 3), (68, 2), (68, 3), (73, 2), (73, 3)]
  if ganz then .nein
  else if paragraph == 39 && zusatz == "" && absatz == 0 then .offen
  else if paragraph == 39 && zusatz == "" && absatz == 2 then .offen
  else if zusatz == "" && teil.contains (paragraph, absatz) then .nein
  else if zusatz == "" && absatz == 0 && teil.any (fun p => p.1 == paragraph) then .offen
  else .ja

/-- § 39 Abs 2a AVG ist gesondert ausgenommen. @key p105/z1 -/
def avgAbs2aAusgenommen : Wertung := .nein

/- @nicht-modelliert p105/z2: Anwendung des Zustellgesetzes; dessen Regeln sind eigene Module
-/

/-! ## Parteien und Verteidigung (§§ 106 bis 108) -/

/-- Rollen im Verfahren. -/
inductive Rolle where
  /-- Beschuldigte Person. -/
  | beschuldigter
  /-- Disziplinaranwaltschaft. -/
  | disziplinaranwalt
  /-- Andere. -/
  | andere
  deriving DecidableEq, Repr

/-- § 106: Parteien sind die beschuldigte Person und die Disziplinaranwaltschaft; die Stellung beginnt mit der Zustellung der Disziplinaranzeige.
    @key p106/t1/satz1 @key p106/t1/satz2 -/
def istPartei (r : Rolle) (zustellungAnzeige : Option Datum) (tag : Datum) : Bool :=
  (r == .beschuldigter || r == .disziplinaranwalt) && (zustellungAnzeige.map (fun z => z.le tag)).getD false

/-- Wer verteidigt. -/
inductive Verteidiger where
  /-- Die beschuldigte Person selbst. -/
  | selbst
  /-- Rechtsanwalt oder Rechtsanwältin. -/
  | rechtsanwalt
  /-- Verteidiger in Strafsachen. -/
  | verteidigerInStrafsachen
  /-- Bedienstete oder Bediensteter. -/
  | bedienstete
  /-- Andere. -/
  | andere
  deriving DecidableEq, Repr

/-- § 107 Abs 1: Zulässige Verteidigung. Wer sonst verteidigen darf, sagt der Absatz nicht. @key p107/abs1 -/
def verteidigungZulaessig (v : Verteidiger) : Wertung := if v == .andere then .offen else .ja

/-- § 107 Abs 2 und 3 Satz 1: Auf Verlangen bestellt die Dienstbehörde eine Beamtin (Dienststand) oder eine Vertragsbedienstete; nur diese
    bestellte Person ist zur Übernahme verpflichtet. @key p107/abs2 @key p107/abs3/satz1 -/
def uebernahmepflicht (aufVerlangenBestellt beamterDienststandOderVertragsbedienstet : Bool) : Bool :=
  aufVerlangenBestellt && beamterDienststandOderVertragsbedienstet

/-- § 107 Abs 3 Satz 2: Keine Belohnung; ersatzfähig ist nur der notwendige und zweckmäßige Aufwand im Interesse der Verteidigung.
    Für Beträge in Cent. @key p107/abs3/satz2 -/
def verguetung (aufwand : Nat) (notwendigUndZweckmaessig : Bool) : Nat := if notwendigUndZweckmaessig then aufwand else 0

/- @nicht-modelliert p107/abs4: Erklärungen im eigenen Namen bleiben trotz Verteidigung möglich; ohne Bedingung
   @nicht-modelliert p107/abs5: Geheimhaltungspflicht der Verteidigung; ohne Rechtsfolge in dieser Bestimmung -/

/-- Wem zuzustellen ist. -/
structure Zustellempfaenger where
  /-- Beschuldigte Person. -/
  beschuldigter : Bool
  /-- Verteidigung. -/
  verteidiger : Bool
  deriving DecidableEq, Repr

/-- § 108 Abs 1 und 2 Satz 1 und 2: Empfänger: ohne Verteidiger die beschuldigte Person zu eigenen Handen; mit Verteidiger beide, bei
    Zustellungsvollmacht nur die Verteidigung. @key p108/abs1 @key p108/abs2/satz1 @key p108/abs2/satz2 -/
def zustellempfaenger (hatVerteidiger zustellungsbevollmaechtigt : Bool) : Zustellempfaenger :=
  if !hatVerteidiger then ⟨true, false⟩ else if zustellungsbevollmaechtigt then ⟨false, true⟩ else ⟨true, true⟩

/-- § 108 Abs 2 Satz 3: Tag, mit dem die Rechtswirkungen für die beschuldigte Person eintreten. @key p108/abs2/satz3 -/
def wirkungstag (bevollmaechtigt : Bool) (anBeschuldigten anVerteidiger : Datum) : Datum :=
  if bevollmaechtigt then anVerteidiger else anBeschuldigten

/-! ## Disziplinaranzeige und Maßnahmen der Dienstbehörde (§§ 109 bis 111) -/

/-- Was die oder der Dienstvorgesetzte nach § 109 zu tun hat. -/
inductive Vorgesetztenschritt where
  /-- Kein begründeter Verdacht: diese Bestimmung verlangt nichts. -/
  | nichts
  /-- Verdacht einer Straftat: keine Erhebungen, sofort der Dienstbehörde berichten (die dann nach § 78 StPO vorgeht). -/
  | sofortBerichten
  /-- Belehrung oder Ermahnung reicht: keine Anzeige, nachweislich mitteilen. -/
  | belehren
  /-- Erheben und unverzüglich Disziplinaranzeige erstatten. -/
  | anzeigen
  /-- Ob Belehrung oder Ermahnung ausreicht, ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- § 109 Abs 1 und 2 Satz 1. @key p109/abs1/satz1 @key p109/abs1/satz2 @key p109/abs1/satz3 @key p109/abs2/satz1 -/
def vorgesetztenSchritt (begruendeterVerdacht strafverdachtVonAmtsWegen : Bool) (belehrungReicht : Wertung) : Vorgesetztenschritt :=
  if !begruendeterVerdacht then .nichts
  else if strafverdachtVonAmtsWegen then .sofortBerichten
  else match belehrungReicht with
    | .ja => .belehren
    | .nein => .anzeigen
    | .offen => .offen

/-- § 109 Abs 2 Satz 2: Die Belehrung oder Ermahnung ist nachweislich mitzuteilen. @key p109/abs2/satz2 -/
def mitteilungNoetig (s : Vorgesetztenschritt) : Bool := s == .belehren

/-- § 109 Abs 2 Satz 3: Drei Jahre ab Mitteilung: ohne weitere Dienstpflichtverletzung keine dienstlichen Nachteile mehr und Vernichtung der
    Aufzeichnungen. Mit weiterer Verletzung oder vor Ablauf sagt der Satz nichts. Für die Vernichtung älterer Aufzeichnungen siehe
    `belehrungZuVernichten`. @key p109/abs2/satz3 -/
def belehrungGetilgt (mitteilung heute : Datum) (weitereDienstpflichtverletzung : Bool) : Option Bool :=
  if weitereDienstpflichtverletzung then none
  else if heute.le (mitteilung.plusJahre 3) then none else some true

/-- § 243 Abs 7 Satz 1: Sind die Aufzeichnungen zu vernichten oder zu löschen? Für vor dem 1. Juli 2015 erteilte Belehrungen oder
    Ermahnungen nur auf Antrag; der Antrag ist notwendig, die Voraussetzungen des § 109 Abs 2 Satz 3 bleiben. Ohne Antrag nein,
    sonst wie `belehrungGetilgt`. @key 10008470/p243/abs7/satz1 -/
def belehrungZuVernichten (erteilt heute : Datum) (weitereDienstpflichtverletzung antrag : Bool) : Option Bool :=
  if erteilt.lt ⟨2015, 7, 1⟩ && !antrag then some false
  else belehrungGetilgt erteilt heute weitereDienstpflichtverletzung

/-- Beidseitig: erteilt am 30. Juni 2015 ohne Antrag nein, mit Antrag ja; ab 1. Juli 2015 auch ohne Antrag ja; vor Ablauf offen. -/
theorem bdg_alte_belehrung_nur_auf_antrag :
    belehrungZuVernichten ⟨2015, 6, 30⟩ ⟨2027, 1, 1⟩ false false = some false ∧
    belehrungZuVernichten ⟨2015, 6, 30⟩ ⟨2027, 1, 1⟩ false true = some true ∧
    belehrungZuVernichten ⟨2015, 7, 1⟩ ⟨2027, 1, 1⟩ false false = some true ∧
    belehrungZuVernichten ⟨2025, 7, 1⟩ ⟨2027, 1, 1⟩ false true = none ∧
    belehrungZuVernichten ⟨2015, 6, 30⟩ ⟨2027, 1, 1⟩ true true = none := by
  decide +kernel

/-- § 109 Abs 3: Abschrift der Anzeige an die beschuldigte Person, außer bei Selbstanzeige. @key p109/abs3 -/
def abschriftZuZustellen (selbstanzeige : Bool) : Bool := !selbstanzeige

/-- Was die Dienstbehörde nach § 110 Abs 1 tut. -/
inductive Behoerdenschritt where
  /-- Disziplinarverfügung. -/
  | disziplinarverfuegung
  /-- Anzeige an die Leitung der Disziplinarbehörde und an die Disziplinaranwaltschaft weiterleiten. -/
  | weiterleiten
  /-- Absehen ist erlaubt (Abs 2); es bleibt Ermessen. -/
  | absehenErlaubt
  deriving DecidableEq, Repr

/-- § 110 Abs 1 und 2 Satz 1: Welche Wege offenstehen. Abs 2 ist ein „kann“: wenn Verschulden geringfügig und Folgen unbedeutend sind, darf
    abgesehen werden, muss aber nicht. `verfuegungNach131`: Ergebnis von `verfuegungZulaessig` (§ 131). @key p110/abs1/satz1 @key p110/abs1/z1 @key p110/abs1/z2 @key p110/abs2/satz1 -/
def erlaubt (s : Behoerdenschritt) (verfuegungNach131 verschuldenGeringfuegig folgenUnbedeutend : Wertung) : Wertung :=
  match s with
  | .disziplinarverfuegung => verfuegungNach131
  | .weiterleiten => .ja
  | .absehenErlaubt => Wertung.und verschuldenGeringfuegig folgenUnbedeutend

/-- § 110 Abs 2 Satz 2: Bei Absehen ist die beschuldigte Person formlos zu verständigen. @key p110/abs2/satz2 -/
def verstaendigungBeiAbsehen : Bool := true

/-- § 111: Selbstanzeige: schriftlicher Antrag bei der eigenen Dienstbehörde, dann Vorgehen nach § 110; auf Verlangen sofort an die Disziplinarbehörde
    und Disziplinaranwaltschaft. @key p111/abs1 @key p111/abs2/satz1 @key p111/abs2/satz2 -/
def selbstanzeigeWirksam (schriftlich beiEigenerDienstbehoerde : Bool) : Bool := schriftlich && beiEigenerDienstbehoerde

/-- § 111 Abs 2 Satz 2: Übermittlung nur auf Verlangen. -/
def selbstanzeigeUebermitteln (wirksam verlangt : Bool) : Bool := wirksam && verlangt

/-! ## Wiederaufnahme und Wiedereinsetzung (§ 116) -/

/-- § 116 Abs 1: Vor der Entscheidung sind die Parteien zu hören. @key p116/abs1 -/
def anhoerungVorEntscheidung : Bool := true

/-- § 116 Abs 2 mit § 69 Abs 2 AVG: Antrag binnen zwei Wochen ab Kenntnis vom Grund (bei Kenntnis zwischen Verkündung und Zustellung erst ab
    Zustellung), nicht mehr nach zehn Jahren ab Erlassung. Das Ende der zwei Wochen wird nach § 33 Abs 2 AVG verschoben. Enden die zehn Jahre an einem
    Samstag, Sonntag oder Feiertag, ist das Ergebnis bis zum nächsten Werktag `offen`. Die Fristenunterbrechung vom Frühjahr 2020 ist nicht berücksichtigt.
    Eingabe `eingebracht` ist der Tag, an dem der Antrag als eingebracht gilt. @key p116/abs2 -/
def wiederaufnahmeAntragRechtzeitig (kenntnis : Datum) (verkuendung zustellung : Option Datum) (erlassung eingebracht : Datum) : Wertung :=
  let beginn := Datum.ofTag (AVG.WiederaufnahmeVerfahrens.beginnFrist kenntnis.toTag (verkuendung.map Datum.toTag) (zustellung.map Datum.toTag))
  Wertung.und (.ofBool (eingebracht.le (Fristende.fristendeAvg33 (beginn.plusTage 14))))
    (Fristende.rechtzeitigMitOderOhneVerschiebung (erlassung.plusJahre 10) eingebracht)

/-- § 116 Abs 2 mit § 69 Abs 3 AVG: Von Amts wegen: nach zehn Jahren ab Erlassung nur mehr aus dem Grund der Z 1 (gerichtlich strafbare Handlung
    oder Erschleichung). @key p116/abs2 -/
def wiederaufnahmeVonAmtsWegen (erlassung heute : Datum) (grundZ1 sonstigerGrund : Wertung) : Wertung :=
  if heute.le (erlassung.plusJahre 10) then Wertung.oder grundZ1 sonstigerGrund else grundZ1

/-- § 116 Abs 3 Satz 1: Zum Nachteil des Beschuldigten nur innerhalb der Fristen des § 94. @key p116/abs3/satz1 -/
def nachteilWiederaufnahmeZulaessig (v : Disziplinar.Verfolgung) (entscheidung : Datum) : Wertung :=
  match Disziplinar.pruefeVerjaehrung v entscheidung with
  | .verfolgbar => .ja
  | .offenFristende | .altesRecht => .offen
  | _ => .nein

/-- § 116 Abs 3 Satz 2: Strafhöchstmaß nach Wiederaufnahme auf Antrag des Beschuldigten oder nach Wiedereinsetzung: die bereits verhängte Strafe
    (`stufe` in aufsteigender Strenge). Für eine amtswegige oder von anderen beantragte Wiederaufnahme sagt der Satz nichts. @key p116/abs3/satz2 -/
def strengsteZulaessigeStufe (aufAntragDesBeschuldigtenOderWiedereinsetzung : Bool) (bisher : Nat) : Option Nat :=
  if aufAntragDesBeschuldigtenOderWiedereinsetzung then some bisher else none

/-- Befund: Auf eigenen Antrag oder nach Wiedereinsetzung gibt es keine strengere Strafe. -/
theorem bdg_wiederaufnahme_keine_strengere_strafe (b m : Nat) (h : strengsteZulaessigeStufe true b = some m) : m ≤ b := by
  simp [strengsteZulaessigeStufe] at h
  omega

/-- § 116 Abs 4: Nach dem Tod: Antragsrecht für Personen mit Versorgungsanspruch nach dem PG 1965; bei Entlassung für die, die ohne diese Strafe
    einen hätten. Für andere sagt die Bestimmung nichts. @key p116/abs4/satz1 @key p116/abs4/satz2 -/
def antragsrechtNachTod (versorgungsanspruch entlassungAusgesprochen anspruchOhneEntlassung : Bool) : Bool :=
  if entlassungAusgesprochen then anspruchOhneEntlassung else versorgungsanspruch

/-- § 116 Abs 5: Die Verfügung der Wiederaufnahme und die Bewilligung der Wiedereinsetzung heben den früheren Bescheid nicht auf. @key p116/abs5 -/
def frueherBescheidAufgehobenDurchVerfuegung : Bool := false

/-! ## Gebühren und Akten (§§ 120, 122) -/

/-- § 120: Schriften und Amtshandlungen auf Grund dieses Abschnitts sind von bundesgesetzlich geregelten Abgaben und Gebühren befreit. Für
    landesrechtliche Abgaben sagt die Bestimmung nichts. @key p120/t1 -/
def abgabenfrei (aufGrundDesAbschnitts bundesgesetzlichGeregelt : Bool) : Wertung :=
  if aufGrundDesAbschnitts && bundesgesetzlichGeregelt then .ja else .offen

/- @nicht-modelliert p122/t1: Akten nach Abschluss unter Verschluss; Ordnungsvorschrift ohne Rechtsfolge -/

/-! ## Einleitung (§ 123) -/

/- @nicht-modelliert p123/abs1/satz1: Nach Einlangen der Anzeige ist der Senat einzuberufen; ohne Frist, das Modul rechnet nichts
   @nicht-modelliert p123/abs1/satz2: Ermittlungen führt die Dienstbehörde im Auftrag des Senatsvorsitzenden; Zuständigkeit -/

/-- Wem der Einleitungsbeschluss zuzustellen ist. -/
inductive Zustellziel where
  /-- Beschuldigte Person. -/
  | beschuldigter
  /-- Disziplinaranwaltschaft. -/
  | disziplinaranwalt
  /-- Dienstbehörde. -/
  | dienstbehoerde
  /-- Andere. -/
  | andere
  deriving DecidableEq, Repr

/-- § 123 Abs 2: Zustellung des Einleitungsbeschlusses; er muss die Anschuldigungspunkte bestimmt anführen und den Senat samt Ersatzmitgliedern
    bekanntgeben. @key p123/abs2/satz1 @key p123/abs2/satz2 -/
def einleitungsbeschlussZuzustellen (z : Zustellziel) : Bool := z != .andere

/-- § 123 Abs 2 Satz 2: Pflichtinhalt. -/
def einleitungsbeschlussVollstaendig (anschuldigungspunkteBestimmt senatSamtErsatz : Bool) : Bool :=
  anschuldigungspunkteBestimmt && senatSamtErsatz

/-- § 123 Abs 3: An die Einleitung geknüpfte Rechtsfolgen anderer Vorschriften treten nur bei Einleitungsbeschluss oder (vorläufiger) Suspendierung
    ein. @key p123/abs3 -/
def einleitungsfolgenTreten (einleitungsbeschluss suspendierung : Bool) : Bool := einleitungsbeschluss || suspendierung

/-! ## Disziplinarverfügung und Einspruch (§§ 131, 132) -/

/-- Angaben für § 131. -/
structure Verfuegungslage where
  /-- Z 1: Geständnis vor Vorgesetzten, Dienststellenleitung oder Dienstbehörde. -/
  gestaendnis : Bool
  /-- Z 2: eindeutige Aktenlage. -/
  eindeutigeAktenlage : Bool
  /-- Z 3: rechtskräftige Strafe durch Straf- oder Verwaltungsgericht wegen des Sachverhalts. -/
  gerichtlichBestraft : Bool
  /-- Schlussteil: Erscheint die Verfügung zur Ahndung ausreichend? -/
  ausreichend : Wertung

/-- § 131: Die Dienstbehörde kann ohne weiteres Verfahren schriftlich eine Verfügung erlassen. Wird kein Fall der Z 1 bis 3 vorgebracht, ist sie
    auf diesem Weg nicht zulässig. @key p131/t1/satz1 @key p131/z1 @key p131/z2 @key p131/z3 @key p131/s1/satz1 -/
def verfuegungZulaessig (l : Verfuegungslage) : Wertung :=
  if l.gestaendnis || l.eindeutigeAktenlage || l.gerichtlichBestraft then l.ausreichend else .nein

/-- § 131 Satz 2: Die Verfügung ist auch der Disziplinaranwaltschaft zuzustellen. @key p131/s1/satz2 -/
def auchAnAnwaltschaft : Bool := true

/-- § 131 letzter Satz: In der Verfügung darf nur ein Verweis oder eine Geldbuße bis zu einem Monatsbezug (Anspruch bei Erlassung) verhängt werden.
    Betrag in Cent. @key p131/s1/satz3 -/
def verfuegungsstrafeZulaessig (s : Disziplinar.Disziplinarstrafe) (betrag monatsbezug : Nat) : Bool :=
  match s with
  | .verweis => true
  | .geldbusse => decide (betrag ≤ monatsbezug)
  | .geldstrafe | .entlassung => false

/-- Befund: Mit der Disziplinarverfügung gibt es weder Entlassung noch Geldstrafe. -/
theorem bdg_verfuegung_nur_verweis_oder_buesse (b m : Nat) :
    verfuegungsstrafeZulaessig .entlassung b m = false ∧ verfuegungsstrafeZulaessig .geldstrafe b m = false := by
  simp [verfuegungsstrafeZulaessig]

/-- § 132 Satz 1: Einspruch binnen zwei Wochen nach Zustellung, durch die beschuldigte Person oder die Disziplinaranwaltschaft.
    @key p132/t1/satz1 -/
def einspruchRechtzeitig (r : Rolle) (zustellung eingebracht : Datum) : Bool :=
  (r == .beschuldigter || r == .disziplinaranwalt) && eingebracht.le (Fristende.fristendeAvg33 (zustellung.plusTage 14))

/-- Stand der Verfügung nach Einspruch. -/
structure NachEinspruch where
  /-- Die Verfügung ist außer Kraft. -/
  ausserKraft : Bool
  /-- Die Bundesdisziplinarbehörde hat über die Einleitung zu entscheiden. -/
  einleitungZuEntscheiden : Bool
  deriving DecidableEq, Repr

/-- § 132 Satz 2. @key p132/t1/satz2 -/
def nachEinspruch (rechtzeitig : Bool) : NachEinspruch := ⟨rechtzeitig, rechtzeitig⟩

/-- Befund: Ein rechtzeitiger Einspruch setzt die Verfügung außer Kraft und bringt die Sache vor die Disziplinarbehörde. -/
theorem bdg_rechtzeitiger_einspruch_setzt_ausser_kraft (r : Rolle) (z e : Datum) (h : einspruchRechtzeitig r z e = true) :
    nachEinspruch (einspruchRechtzeitig r z e) = ⟨true, true⟩ := by
  rw [h]; rfl

example :
    avgAnwendbar 2 "" 0 = .nein ∧ avgAnwendbar 4 "" 0 = .nein ∧ avgAnwendbar 5 "" 0 = .ja ∧ avgAnwendbar 12 "" 0 = .nein ∧
    avgAnwendbar 13 "" 0 = .ja ∧ avgAnwendbar 32 "" 0 = .ja ∧ avgAnwendbar 33 "" 0 = .ja ∧ avgAnwendbar 39 "" 0 = .offen ∧
    avgAnwendbar 39 "" 2 = .offen ∧ avgAnwendbar 39 "" 1 = .ja ∧ avgAbs2aAusgenommen = .nein ∧ avgAnwendbar 41 "" 0 = .nein ∧
    avgAnwendbar 42 "" 0 = .nein ∧ avgAnwendbar 44 "a" 0 = .nein ∧ avgAnwendbar 44 "g" 0 = .nein ∧ avgAnwendbar 44 "" 0 = .ja ∧
    avgAnwendbar 51 "" 0 = .nein ∧ avgAnwendbar 57 "" 0 = .nein ∧ avgAnwendbar 58 "a" 0 = .nein ∧ avgAnwendbar 58 "" 0 = .ja ∧
    avgAnwendbar 62 "" 3 = .nein ∧ avgAnwendbar 62 "" 2 = .ja ∧ avgAnwendbar 62 "" 0 = .offen ∧ avgAnwendbar 63 "" 0 = .nein ∧
    avgAnwendbar 67 "" 0 = .nein ∧ avgAnwendbar 68 "" 2 = .nein ∧ avgAnwendbar 68 "" 1 = .ja ∧ avgAnwendbar 69 "" 0 = .ja ∧
    avgAnwendbar 71 "" 0 = .ja ∧ avgAnwendbar 73 "" 2 = .nein ∧ avgAnwendbar 73 "" 1 = .ja ∧ avgAnwendbar 75 "" 0 = .nein ∧
    avgAnwendbar 79 "" 0 = .nein ∧ avgAnwendbar 80 "" 0 = .ja := by
  decide

example :
    istPartei .beschuldigter (some ⟨2027, 3, 1⟩) ⟨2027, 3, 1⟩ = true ∧ istPartei .beschuldigter (some ⟨2027, 3, 2⟩) ⟨2027, 3, 1⟩ = false ∧
    istPartei .disziplinaranwalt (some ⟨2027, 3, 1⟩) ⟨2027, 4, 1⟩ = true ∧ istPartei .andere (some ⟨2027, 3, 1⟩) ⟨2027, 4, 1⟩ = false ∧
    istPartei .beschuldigter none ⟨2027, 4, 1⟩ = false ∧ verteidigungZulaessig .selbst = .ja ∧ verteidigungZulaessig .rechtsanwalt = .ja ∧
    verteidigungZulaessig .verteidigerInStrafsachen = .ja ∧ verteidigungZulaessig .bedienstete = .ja ∧ verteidigungZulaessig .andere = .offen ∧
    uebernahmepflicht true true = true ∧ uebernahmepflicht false true = false ∧ uebernahmepflicht true false = false ∧
    verguetung 5000 true = 5000 ∧ verguetung 5000 false = 0 ∧ zustellempfaenger false false = ⟨true, false⟩ ∧
    zustellempfaenger false true = ⟨true, false⟩ ∧ zustellempfaenger true false = ⟨true, true⟩ ∧ zustellempfaenger true true = ⟨false, true⟩ ∧
    wirkungstag true ⟨2027, 3, 1⟩ ⟨2027, 3, 5⟩ = ⟨2027, 3, 5⟩ ∧ wirkungstag false ⟨2027, 3, 1⟩ ⟨2027, 3, 5⟩ = ⟨2027, 3, 1⟩ := by
  decide

example :
    vorgesetztenSchritt false false .nein = .nichts ∧ vorgesetztenSchritt true true .ja = .sofortBerichten ∧
    vorgesetztenSchritt true false .ja = .belehren ∧ vorgesetztenSchritt true false .nein = .anzeigen ∧
    vorgesetztenSchritt true false .offen = .offen ∧ mitteilungNoetig .belehren = true ∧ mitteilungNoetig .anzeigen = false ∧
    belehrungGetilgt ⟨2027, 3, 1⟩ ⟨2030, 3, 1⟩ false = none ∧ belehrungGetilgt ⟨2027, 3, 1⟩ ⟨2030, 3, 2⟩ false = some true ∧
    belehrungGetilgt ⟨2027, 3, 1⟩ ⟨2031, 1, 1⟩ true = none ∧ abschriftZuZustellen false = true ∧ abschriftZuZustellen true = false ∧
    erlaubt .absehenErlaubt .nein .ja .ja = .ja ∧ erlaubt .absehenErlaubt .ja .ja .nein = .nein ∧ erlaubt .absehenErlaubt .ja .offen .ja = .offen ∧
    erlaubt .weiterleiten .nein .nein .nein = .ja ∧ erlaubt .disziplinarverfuegung .ja .nein .nein = .ja ∧
    erlaubt .disziplinarverfuegung .nein .ja .ja = .nein ∧ erlaubt .disziplinarverfuegung .offen .ja .ja = .offen ∧ verstaendigungBeiAbsehen = true ∧
    selbstanzeigeWirksam true true = true ∧ selbstanzeigeWirksam false true = false ∧ selbstanzeigeWirksam true false = false ∧
    selbstanzeigeUebermitteln true true = true ∧ selbstanzeigeUebermitteln true false = false ∧
    selbstanzeigeUebermitteln false true = false := by
  decide +kernel

/-- Kenntnis am Montag, 1. März 2027: die zwei Wochen enden am Montag, 15. März. Erlassung am 4. Dezember 2026: die zehn Jahre enden am
    4. Dezember 2036 (ein Donnerstag). -/
example :
    wiederaufnahmeAntragRechtzeitig ⟨2027, 3, 1⟩ none none ⟨2026, 12, 4⟩ ⟨2027, 3, 15⟩ = .ja ∧
    wiederaufnahmeAntragRechtzeitig ⟨2027, 3, 1⟩ none none ⟨2026, 12, 4⟩ ⟨2027, 3, 16⟩ = .nein ∧
    wiederaufnahmeAntragRechtzeitig ⟨2036, 11, 28⟩ none none ⟨2026, 12, 4⟩ ⟨2036, 12, 4⟩ = .ja ∧
    wiederaufnahmeAntragRechtzeitig ⟨2036, 11, 28⟩ none none ⟨2026, 12, 4⟩ ⟨2036, 12, 5⟩ = .nein ∧
    wiederaufnahmeAntragRechtzeitig ⟨2027, 3, 1⟩ (some ⟨2027, 2, 25⟩) (some ⟨2027, 3, 8⟩) ⟨2026, 12, 4⟩ ⟨2027, 3, 22⟩ = .ja ∧
    wiederaufnahmeAntragRechtzeitig ⟨2027, 3, 1⟩ (some ⟨2027, 2, 25⟩) (some ⟨2027, 3, 8⟩) ⟨2026, 12, 4⟩ ⟨2027, 3, 23⟩ = .nein ∧
    wiederaufnahmeVonAmtsWegen ⟨2027, 1, 4⟩ ⟨2037, 1, 4⟩ .nein .ja = .ja ∧ wiederaufnahmeVonAmtsWegen ⟨2027, 1, 4⟩ ⟨2037, 1, 5⟩ .nein .ja = .nein ∧
    wiederaufnahmeVonAmtsWegen ⟨2027, 1, 4⟩ ⟨2037, 1, 5⟩ .ja .nein = .ja := by
  decide +kernel

example :
    nachteilWiederaufnahmeZulaessig Disziplinar.verfolgungMuster ⟨2026, 7, 15⟩ = .ja ∧
    nachteilWiederaufnahmeZulaessig { Disziplinar.verfolgungMuster with verfuegungOderAnzeige := none } ⟨2026, 7, 15⟩ = .nein ∧
    nachteilWiederaufnahmeZulaessig { Disziplinar.verfolgungMuster with kenntnis := ⟨2022, 1, 15⟩ } ⟨2026, 7, 15⟩ = .offen ∧
    anhoerungVorEntscheidung = true ∧ strengsteZulaessigeStufe true 2 = some 2 ∧ strengsteZulaessigeStufe false 2 = none ∧
    antragsrechtNachTod true false false = true ∧ antragsrechtNachTod false false true = false ∧ antragsrechtNachTod true true false = false ∧
    antragsrechtNachTod false true true = true ∧ frueherBescheidAufgehobenDurchVerfuegung = false := by
  decide +kernel

example :
    abgabenfrei true true = .ja ∧ abgabenfrei false true = .offen ∧ abgabenfrei true false = .offen  ∧ einleitungsbeschlussZuzustellen .beschuldigter = true ∧
    einleitungsbeschlussZuzustellen .disziplinaranwalt = true ∧ einleitungsbeschlussZuzustellen .dienstbehoerde = true ∧
    einleitungsbeschlussZuzustellen .andere = false ∧ einleitungsbeschlussVollstaendig true true = true ∧
    einleitungsbeschlussVollstaendig false true = false ∧ einleitungsbeschlussVollstaendig true false = false ∧
    einleitungsfolgenTreten true false = true ∧ einleitungsfolgenTreten false true = true ∧ einleitungsfolgenTreten false false = false ∧
    verfuegungZulaessig ⟨true, false, false, .ja⟩ = .ja ∧ verfuegungZulaessig ⟨false, true, false, .ja⟩ = .ja ∧
    verfuegungZulaessig ⟨false, false, true, .offen⟩ = .offen ∧ verfuegungZulaessig ⟨false, false, false, .ja⟩ = .nein ∧
    verfuegungZulaessig ⟨true, false, false, .nein⟩ = .nein ∧ auchAnAnwaltschaft = true ∧
    verfuegungsstrafeZulaessig .verweis 5 1 = true ∧ verfuegungsstrafeZulaessig .geldbusse 300000 300000 = true ∧
    verfuegungsstrafeZulaessig .geldbusse 300001 300000 = false := by
  decide

/-- Zustellung am Montag, 1. März 2027: der Einspruch ist bis Montag, 15. März rechtzeitig. Zustellung am Montag, 15. März 2027: Ende am
    Ostermontag, 29. März, verschoben auf Dienstag, 30. März. -/
example :
    einspruchRechtzeitig .beschuldigter ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ = true ∧ einspruchRechtzeitig .beschuldigter ⟨2027, 3, 1⟩ ⟨2027, 3, 16⟩ = false ∧
    einspruchRechtzeitig .disziplinaranwalt ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ = true ∧ einspruchRechtzeitig .andere ⟨2027, 3, 1⟩ ⟨2027, 3, 2⟩ = false ∧
    einspruchRechtzeitig .beschuldigter ⟨2027, 3, 15⟩ ⟨2027, 3, 30⟩ = true ∧ einspruchRechtzeitig .beschuldigter ⟨2027, 3, 15⟩ ⟨2027, 3, 31⟩ = false ∧
    nachEinspruch true = ⟨true, true⟩ ∧ nachEinspruch false = ⟨false, false⟩ := by
  decide +kernel

/-- § 105 Z 1: ausgenommen. -/
example : ([(2, "", 0), (3, "", 0), (4, "", 0), (12, "", 0), (41, "", 0), (42, "", 0), (51, "", 0), (57, "", 0), (63, "", 0), (64, "", 0), (65, "", 0), (66, "", 0), (67, "", 0), (75, "", 0), (76, "", 0), (77, "", 0), (78, "", 0), (79, "", 0), (44, "a", 0), (44, "b", 0), (44, "c", 0), (44, "d", 0), (44, "e", 0), (44, "f", 0), (44, "g", 0), (58, "a", 0), (62, "", 3), (68, "", 2), (68, "", 3), (73, "", 2), (73, "", 3)] : List (Nat × String × Nat)).all
    (fun s => avgAnwendbar s.1 s.2.1 s.2.2 == .nein) = true := by
  decide

/-- § 105 Z 1: nur zum Teil ausgenommen. -/
example : ([(39, "", 0), (39, "", 2), (62, "", 0), (68, "", 0), (73, "", 0)] : List (Nat × String × Nat)).all
    (fun s => avgAnwendbar s.1 s.2.1 s.2.2 == .offen) = true := by
  decide

/-- § 105 Z 1: anzuwenden. -/
example : ([(1, "", 0), (5, "", 0), (11, "", 0), (13, "", 0), (40, "", 0), (43, "", 0), (44, "", 0), (50, "", 0), (52, "", 0), (56, "", 0), (58, "", 0), (59, "", 0), (61, "", 0), (69, "", 0), (70, "", 0), (74, "", 0), (80, "", 0), (39, "", 1), (39, "", 3), (62, "", 2), (62, "", 4), (68, "", 1), (68, "", 4), (73, "", 1), (73, "", 4), (44, "h", 0), (58, "b", 0), (39, "a", 0), (72, "", 3), (74, "", 3), (69, "", 2), (67, "a", 0), (12, "a", 0), (41, "a", 0), (57, "a", 0), (72, "", 2), (63, "a", 0)] : List (Nat × String × Nat)).all
    (fun s => avgAnwendbar s.1 s.2.1 s.2.2 == .ja) = true := by
  decide

/-- Der vierzehnte Tag ohne Verschiebung: Kenntnis und Zustellung am Dienstag, 2. März 2027, Ende am Dienstag, 16. März. -/
example : wiederaufnahmeAntragRechtzeitig ⟨2027, 3, 2⟩ none none ⟨2026, 12, 4⟩ ⟨2027, 3, 16⟩ = .ja ∧
    einspruchRechtzeitig .beschuldigter ⟨2027, 3, 2⟩ ⟨2027, 3, 16⟩ = true := by
  decide +kernel

/- Mutationsprüfung (`tools/mutiere.py`, 1. Jänner 2027): 254 Mutanten, 249 gültig, 247 getötet; die zwei Überlebenden vertauschen die Argumente von `Wertung.und` und `Wertung.oder` und sind gleichwertig. -/

end AustrianLawLean.BDG.DisziplinarVerfahren

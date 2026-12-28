import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.FSG.Stichtag
import AustrianLawLean.StVO.Alkohol

/-!
# Strafen nach dem Führerscheingesetz (§§ 37, 37a FSG)

Was kostet das Fahren ohne Führerschein, mit abgenommenem Führerschein oder nach einer Entziehung? Das Modell rechnet den gesetzlichen Strafrahmen, die Freiheitsstrafe und die Ausschlüsse von Ermahnung und Organstrafverfügung. Die Höhe im Einzelfall
bemisst die Behörde.

Fassung: RIS, geltende Fassung am 27. Dezember 2026, CC BY 4.0. § 37 (`NOR40277417`), § 37a (`NOR40108946`) FSG, Gesetzesnummer `10012723`. Die Beträge gelten in diesem Wortlaut seit 19. Jänner 2013 (§ 43 Abs 19; ältester gelesener Stand vom 19. Jänner 2013), für frühere Taten ist
die Antwort `offen`. Der Ausschluss der Ermahnung und der Satz über die technische Unterstützung stehen in dieser Fassung seit 1. September 2026 (§ 43 Abs 36); vorher verwies Abs 5 auf den damals schon aufgehobenen § 21 VStG.

§ 37 Abs 1 FSG: „Wer diesem Bundesgesetz, den auf Grund dieses Bundesgesetzes erlassenen Verordnungen, Bescheiden oder sonstigen Anordnungen zuwiderhandelt, begeht eine Verwaltungsübertretung und ist, sofern in den folgenden Absätzen nichts anderes bestimmt ist,
mit einer Geldstrafe von 36 Euro bis zu 2 180 Euro, im Falle ihrer Uneinbringlichkeit mit einer Ersatzfreiheitsstrafe bis zu sechs Wochen zu bestrafen. Zuwiderhandlungen gegen Bestimmungen nach diesem Bundesgesetz, die einen bestimmten Alkoholgrenzwert zum
Lenken oder Inbetriebnehmen von Kraftfahrzeugen festlegen, sind unbeschadet des Abs. 3 Z 3 jedoch nur dann zu bestrafen, wenn keine Übertretung der StVO 1960 oder des § 37a vorliegt. Dies gilt auch für Zuwiderhandlungen, die auf dem Wege von einer
österreichischen Grenzabfertigungsstelle, die auf ausländischem Gebiet liegt, zur Staatsgrenze begangen werden. Auch der Versuch einer solchen Zuwiderhandlung ist strafbar.“

§ 37 Abs 2 FSG: „Wurde der Täter wegen der gleichen Zuwiderhandlung bereits einmal bestraft, so kann an Stelle der Geldstrafe eine Freiheitsstrafe bis zu sechs Wochen verhängt werden. Wurde der Täter wegen der gleichen Zuwiderhandlung bereits zweimal
bestraft, so können Geld- und Freiheitsstrafen auch nebeneinander verhängt werden. Die Verhängung einer Freiheitsstrafe ist in diesen Fällen aber nur zulässig, wenn es ihrer bedarf, um den Täter von weiteren Verwaltungsübertretungen der gleichen Art
abzuhalten.“

§ 37 Abs 2a FSG: „Eine Geldstrafe von mindestens 20 Euro ist zu verhängen für das Lenken eines Kraftfahrzeuges entgegen der Bestimmungen des § 14 Abs. 1 und 4 und des § 17a Abs. 1 letzter Satz.“

§ 37 Abs 3 FSG: „Eine Mindeststrafe von 363 Euro ist zu verhängen für das Lenken 1. eines Kraftfahrzeuges entgegen der Bestimmung des § 1 Abs. 3, sofern der Lenker überhaupt keine gültige Klasse von Lenkberechtigungen besitzt, 2. eines Kraftfahrzeuges, obwohl
der Führerschein oder vorläufige Führerschein gemäß § 39 vorläufig abgenommen wurde oder 3. eines Kraftfahrzeuges der Klasse D entgegen der Bestimmung des § 20 Abs. 4, sofern nicht auch ein Verstoß gegen § 99 Abs. 1 bis 1b StVO 1960 vorliegt.“

§ 37 Abs 4 FSG: „Eine Mindeststrafe von 726 Euro ist zu verhängen für das Lenken eines Kraftfahrzeuges, obwohl 1. die Lenkberechtigung entzogen wurde oder 2. gemäß § 30 Abs. 1 ein Lenkverbot ausgesprochen wurde. Ebenso ist zu bestrafen, wer entgegen der
Bestimmung des § 11 Abs. 6 vierter Satz unerlaubte technische Unterstützung für Kandidaten für die theoretische Fahrprüfung anbietet, organisiert oder diese durchführt.“

§ 37 Abs 5 FSG: „Bei einer Verwaltungsübertretung nach Abs. 3 Z 2 und 3, nach Abs. 4, sowie nach § 37a finden die Bestimmungen des § 45 Abs. 1 letzter Satz und des § 50 des Verwaltungsstrafgesetzes 1991 - VStG, BGBl. Nr. 52/1991, keine Anwendung.“

§ 37a FSG: „Wer entgegen der Bestimmung des § 14 Abs. 8 ein Kraftfahrzeug in Betrieb nimmt oder lenkt, begeht eine Verwaltungsübertretung und ist, sofern nicht auch ein Verstoß gegen § 99 Abs. 1 bis 1b StVO 1960 vorliegt, mit einer Geldstrafe von
300 Euro bis 3700 Euro, im Falle ihrer Uneinbringlichkeit mit einer Ersatzfreiheitsstrafe bis zu sechs Wochen zu bestrafen.“ (`NOR40108946`)

§ 37 Abs 7 FSG: „Beim Verdacht einer Übertretung der Vorschriften dieses Bundesgesetzes oder der auf Grund dieses Bundesgesetzes erlassenen Verordnungen kann von den Organen des öffentlichen Sicherheitsdienstes und der Straßenaufsicht als vorläufige
Sicherheit gemäß § 37a VStG ein Betrag bis 726 Euro festgesetzt werden.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Verwandte Bestimmungen

Die Stufen der Alkoholisierung rechnet `StVO/Alkohol`, den Strafrahmen des § 37a diese Datei (`strafrahmen37a`), die Entziehung `FSG/Entziehung`. Die vorläufige Sicherheit nach dem VStG rechnet `VStG/Sicherheit37`. Lenken trotz vorläufig abgenommenen Führerscheins oder trotz Entziehung ist auch eine bestimmte Tatsache (§ 7 Abs 3 Z 6 lit a FSG, `FSG/Zuverlaessigkeit7`).
Die vorläufige Abnahme rechnet `FSG/VorlaeufigeAbnahme39`.

## Rechtsprechung

* **VwGH 23. 9. 2004, 2001/02/0262** (`ECLI:AT:VWGH:2004:2001020262.X03`): »Dadurch, dass die belBeh die - strengere - Strafsanktionsnorm des § 37 Abs. 4 Z. 1 und nicht die - mildere - des § 37 Abs. 3 Z. 1 FSG 1997 anzuwenden gehabt hätte (Mindeststrafe im ersten
  Fall S 10.000,--, im zweiten Fall S 5.000,--), wurde der Besch in seinen Rechten nicht verletzt (Hinweis E 15.4. 1991, 91/19/0038).« Das Modell wendet bei entzogener Lenkberechtigung Abs 4 an, auch wenn keine andere gültige Klasse besteht.
* **VwGH 16. 12. 2025, Ro 2025/11/0005** (`ECLI:AT:VWGH:2025:RO2025110005.J01`): Wird der Entziehungsbescheid im Rechtsmittelweg aufgehoben, ist eine danach ausgesprochene Bestrafung wegen Lenkens ohne gültige Lenkberechtigung rechtswidrig. Das Modell
  nimmt an, dass die Entziehung bei `trotzEntziehung` noch besteht.
* **OGH 27. 5. 2004, 12 Os 26/04** (`ECLI:AT:OGH0002:2004:RS0119073`): »Der Verwaltungsstraftatbestand nach § 37 Abs 1 iVm § 1 Abs 3 FSG und der Tatbestand des unbefugten Gebrauchs von Fahrzeugen nach § 136 StGB unterscheiden sich in den jeweils wesentlichen
  Tatbestandsmerkmalen grundlegend voneinander und konkurrieren daher echt.«
* **VwGH 16. 4. 2024, Ra 2021/11/0132** (`ECLI:AT:VWGH:2024:RA2021110132.L02`): »Gemäß § 14 Abs. 1 Z 1 FSG 1997 hat jeder Lenker eines Kraftfahrzeuges den für das von ihm gelenkte Kraftfahrzeug vorgeschriebenen Führerschein mitzuführen, und gemäß § 37 Abs. 2a
  FSG 1997 ist für das Lenken u.a. entgegen der oben zitierten Bestimmung eine Geldstrafe von mindestens € 20,-- zu verhängen.«
* **LVwG Tirol 12. 1. 2026, LVwG-2025/45/2426-5** (`ECLI:AT:LVWGTI:2026:LVwG.2025.45.2426.5`): Wer trotz vorläufig abgenommenen Führerscheins lenkt, verstößt gegen § 39 Abs 5 und wird nach § 37 Abs 3 Z 2 mit mindestens 363 Euro bestraft.

Abgefragt am 27. 12. 2026: VwGH zu „FSG 1997 §37“ (59 Treffer in den Rechtssätzen, Normen durchgesehen), „FSG 1997 §37 Abs3 Z2“ und „§37 Abs5“ (je 0); LVwG zu „FSG 1997 §37 Abs3“ (27) und „§37 Abs4“ (25, die ersten zehn nach Normen
durchgesehen); VfGH zu „FSG 1997 §37“ und „Führerscheingesetz §37“ (je 0); OGH zu „FSG §37“ (1).

## Befunde

**Befund:** Die Mindeststrafe von 363 Euro trifft beim Lenken ohne Lenkberechtigung nur den, der überhaupt keine gültige Klasse hat. Wer mit Klasse B ein Motorrad lenkt, für das er keine Berechtigung hat, fällt in den Rahmen ab 36 Euro
(`fsg_strafe_ohne_klasse`).

**Befund:** Ob die Mindeststrafe von 363 Euro auch gilt, wenn nur der Mopedausweis abgenommen ist, ist offen: Abs 3 Z 2 nennt Führerschein und vorläufigen Führerschein, nach § 41a Abs 6 gilt ein Mopedausweis aber in Österreich als Führerschein
(`fsg_strafe_abgenommen`).

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* Ob auch sonst der Versuch strafbar ist oder nur auf dem Weg von der ausländischen Grenzabfertigungsstelle, lässt der vierte Satz des Abs 1 offen: ‚einer solchen Zuwiderhandlung‘ folgt unmittelbar auf den Satz über diese Fälle. Außerhalb davon antwortet das Modell `offen`.
* Abs 2a, 3 und 4 nennen nur Mindestbeträge. Das Modell nimmt an, dass es bei der Obergrenze von 2 180 Euro und bei der Ersatzfreiheitsstrafe des Abs 1 bleibt.
* § 17a Abs 1 letzter Satz, auf den Abs 2a verweist, lautet: ‚Das Lenken von Kraftfahrzeugen nach Ablauf der Gültigkeit des Führerscheines stellt keine Übertretung nach § 1 Abs. 3 dar.‘ Er enthält selbst kein Verbot; gemeint ist das Lenken mit
  abgelaufenem Führerschein.

## Annahmen

Die Zuordnung der Tat zu einem Tatbestand ist Eingabe; jeder Aufruf prüft genau eine Tat. Treffen mehrere Tatbestände zusammen (etwa abgenommener Führerschein und keine passende Klasse), rechnet das Modell nicht, welche Strafen daneben oder statt
einander verhängt werden. Die außerordentliche Milderung nach § 20 VStG, mit der eine Mindeststrafe unterschritten werden kann, ist nicht modelliert: Die Beträge sind die gesetzlichen Mindeststrafen.

## Nicht modelliert

* Zusammentreffen mehrerer Tatbestände: keine Rechenregel, weil § 37 dazu nichts sagt und das VStG (§ 22) nicht geprüft ist.
* @nicht-modelliert 10012723/p37a/t1/satz2: Bemessung nach Alkoholisierung und Häufigkeit, Ermessen der Behörde.
* @nicht-modelliert 10012723/p37/abs5/satz2: Anmerkung über die Aufhebung des Abs 6.
* @nicht-modelliert 10012723/p37/abs8/satz1: Zufluss der Strafgelder, Gebarung der Gebietskörperschaften.
* @nicht-modelliert 10012723/p37/abs8/satz2: Zweckbindung der Strafgelder.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 37, 37a FSG (Strafausmaß) | `fsg_strafe_allgemein`, `fsg_strafe_ohne_klasse`, `fsg_strafe_abgenommen`, `fsg_strafe_entzogen`, `fsg_strafe_fuehrerschein_vergessen`, `fsg_strafe_klasse_d`, `fsg_strafe_stichtag`, `fsg_strafe_37a`, `fsg_strafe_versuch`, `fsg_strafe_alkoholgrenze`, `fsg_strafe_haft`, `fsg_strafe_ermahnung`, `fsg_strafe_sicherheit`, `fsg_strafe_stichtag_ermahnung`

set_option autoImplicit false

namespace AustrianLawLean.FSG.Strafen37

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Die Tat, soweit § 37 sie unterscheidet. -/
inductive Tat where
  /-- Jede andere Zuwiderhandlung gegen Gesetz, Verordnung, Bescheid oder Anordnung. -/
  | sonstige
  /-- Lenken entgegen § 14 Abs 1 (Führerschein nicht mitgeführt), § 14 Abs 4 oder § 17a Abs 1 letzter Satz. -/
  | mitfuehrenOderGueltigkeit
  /-- Lenken entgegen § 1 Abs 3 ohne passende Klasse; `andereKlasse`: Es besteht eine andere gültige Klasse. -/
  | ohnePassendeKlasse (andereKlasse : Bool)
  /-- Lenken, obwohl der Führerschein (oder vorläufige Führerschein) nach § 39 abgenommen wurde. -/
  | trotzAbnahmeFuehrerschein
  /-- Lenken, obwohl (nur) der Mopedausweis nach § 39 abgenommen wurde. Ob Abs 3 Z 2 das erfasst, ist offen. -/
  | trotzAbnahmeMopedausweis
  /-- Lenken eines Fahrzeugs der Klasse D entgegen § 20 Abs 4; `stvoVerstoss`: auch ein Verstoß gegen § 99 Abs 1 bis 1b StVO. -/
  | klasseDAlkohol (stvoVerstoss : Bool)
  /-- Lenken trotz entzogener Lenkberechtigung. -/
  | trotzEntziehung
  /-- Lenken trotz Lenkverbots nach § 30 Abs 1. -/
  | trotzLenkverbot
  /-- Unerlaubte technische Unterstützung bei der theoretischen Fahrprüfung (§ 11 Abs 6). -/
  | technischeUnterstuetzung
  /-- Übertretung nach § 37a FSG (Alkohol ab 0,5 Promille). -/
  | uebertretung37a
  deriving DecidableEq, Repr

/-- Der Strafrahmen der Geldstrafe. `ersatzWochen` ist die Ersatzfreiheitsstrafe bei Uneinbringlichkeit. -/
inductive Rahmen where
  | geld (mindestEuro hoechstEuro ersatzWochen : Nat)
  /-- Nach diesem Paragrafen nicht zu bestrafen. -/
  | keineStrafeNachParagraf37
  /-- Der Rahmen steht in § 37a FSG (`StVO/Alkohol`). -/
  | nachParagraf37a
  | offen
  deriving DecidableEq, Repr

/-- § 37 Abs 1 bis 4: der Rahmen für die Tat am `tag`. Vor dem 19. Jänner 2013 und bei der technischen Unterstützung vor dem 1. September 2026 `offen`.

* @key 10012723/p37/abs1/satz1
* @key 10012723/p37/abs2a
* @key 10012723/p37/abs3/satz1
* @key 10012723/p37/abs3/z1
* @key 10012723/p37/abs3/z2
* @key 10012723/p37/abs3/z3
* @key 10012723/p37/abs4/satz1
* @key 10012723/p37/abs4/z1
* @key 10012723/p37/abs4/z2
* @key 10012723/p37/abs4/s1

Geprüft wird genau eine Tat. -/
def strafrahmen (t : Tat) (tag : Datum) : Rahmen :=
  if tag.lt ⟨2013, 1, 19⟩ then .offen
  else match t with
    | .sonstige => .geld 36 2180 6
    | .mitfuehrenOderGueltigkeit => .geld 20 2180 6
    | .ohnePassendeKlasse true => .geld 36 2180 6
    | .ohnePassendeKlasse false => .geld 363 2180 6
    | .trotzAbnahmeFuehrerschein => .geld 363 2180 6
    | .trotzAbnahmeMopedausweis => .offen
    | .klasseDAlkohol true => .keineStrafeNachParagraf37
    | .klasseDAlkohol false => .geld 363 2180 6
    | .trotzEntziehung => .geld 726 2180 6
    | .trotzLenkverbot => .geld 726 2180 6
    | .technischeUnterstuetzung => if tag.lt ⟨2026, 9, 1⟩ then .offen else .geld 726 2180 6
    | .uebertretung37a => .nachParagraf37a

/-- § 37a Satz 1: Der Strafrahmen für die Übertretung des § 14 Abs 8 (ab 0,5 Promille), solange nicht auch § 99 Abs 1 bis 1b StVO verletzt ist; `none`, wenn § 37a nicht greift. Vor dem 19. Jänner 2013 `offen`.

* @key 10012723/p37a/t1/satz1 -/
def strafrahmen37a (l : StVO.Alkohol.Lenker) (m : StVO.Alkohol.Messung) (tag : Datum) : Option Rahmen :=
  if tag.lt ⟨2013, 1, 19⟩ then some .offen
  else if StVO.Alkohol.stufe l m = .fsg14Abs8 then some (.geld 300 3700 6) else none

/-- § 37 Abs 1 Satz 2: Ist der Verstoß gegen eine Alkoholgrenze dieses Gesetzes nach § 37 zu bestrafen? Nicht, wenn auch eine Übertretung der StVO oder des § 37a vorliegt. Bei Klasse D (`klasseD`) gilt Abs 3 Z 3: Nur ein Verstoß gegen § 99 Abs 1
bis 1b StVO (`stvo99`) schließt die Strafe aus.

* @key 10012723/p37/abs1/satz2 -/
def alkoholgrenzeStrafbar (klasseD stvo99 stvoSonst uebertretung37a : Bool) : Bool :=
  if klasseD then !stvo99 else !(stvo99 || stvoSonst) && !uebertretung37a

/-- § 37 Abs 1 Satz 3 und 4: Ist der Versuch strafbar? Sicher nur auf dem Weg von der ausländischen Grenzabfertigungsstelle zur Grenze.

* @key 10012723/p37/abs1/satz3
* @key 10012723/p37/abs1/satz4 -/
def versuchStrafbar (aufDemWegZurGrenze : Bool) : Wertung := if aufDemWegZurGrenze then .ja else .offen

/-- Die Freiheitsstrafe nach Abs 2. -/
inductive Freiheitsstrafe where
  | unzulaessig
  /-- An Stelle der Geldstrafe, bis zu sechs Wochen. -/
  | anStelle
  /-- Auch neben der Geldstrafe. -/
  | auchNeben
  | offen
  deriving DecidableEq, Repr

/-- § 37 Abs 2: Darf wegen dieser Zuwiderhandlung eine Freiheitsstrafe verhängt werden? `vorstrafen` zählt die früheren Bestrafungen wegen der gleichen Zuwiderhandlung; `erforderlich`: Braucht es die Freiheitsstrafe, um von weiteren abzuhalten?

* @key 10012723/p37/abs2/satz1
* @key 10012723/p37/abs2/satz2
* @key 10012723/p37/abs2/satz3 -/
def freiheitsstrafe (vorstrafen : Nat) (erforderlich : Wertung) : Freiheitsstrafe :=
  if vorstrafen = 0 then .unzulaessig
  else match erforderlich with
    | .nein => .unzulaessig
    | .offen => .offen
    | .ja => if vorstrafen = 1 then .anStelle else .auchNeben

/-- Die Taten, für die Abs 5 Ermahnung und Organstrafverfügung ausschließt: Abs 3 Z 2 und 3, Abs 4 und § 37a. -/
def ausgeschlosseneTat : Tat → Bool
  | .trotzAbnahmeFuehrerschein => true
  | .klasseDAlkohol stvo => !stvo
  | .trotzEntziehung => true
  | .trotzLenkverbot => true
  | .technischeUnterstuetzung => true
  | .uebertretung37a => true
  | _ => false

/-- § 37 Abs 5 lässt sich nicht sicher anwenden: Lenken der Klasse D mit StVO-Verstoß (§ 37 schweigt, bestraft wird nach der StVO) und nur abgenommener Mopedausweis. -/
def ausschlussOffen : Tat → Bool
  | .klasseDAlkohol true => true
  | .trotzAbnahmeMopedausweis => true
  | _ => false

/-- § 37 Abs 5: Ist eine Ermahnung (§ 45 Abs 1 letzter Satz VStG) ausgeschlossen? Vor dem 1. September 2026 `offen`, außer bei Taten, die nie erfasst waren.

* @key 10012723/p37/abs5/satz1 -/
def ermahnungAusgeschlossen (t : Tat) (tag : Datum) : Wertung :=
  if ausschlussOffen t then .offen else if !ausgeschlosseneTat t then .nein else FSG.Stichtag.seit ⟨2026, 9, 1⟩ tag .ja

/-- § 37 Abs 5: Ist eine Organstrafverfügung (§ 50 VStG) ausgeschlossen? Vor dem 19. Jänner 2013 `offen`, bei der technischen Unterstützung vor dem 1. September 2026. -/
def organstrafverfuegungAusgeschlossen (t : Tat) (tag : Datum) : Wertung :=
  if ausschlussOffen t then .offen else if !ausgeschlosseneTat t then .nein
  else FSG.Stichtag.seit (if t = .technischeUnterstuetzung then ⟨2026, 9, 1⟩ else ⟨2013, 1, 19⟩) tag .ja

/-- § 37 Abs 7: Liegt der Betrag der vorläufigen Sicherheit im Rahmen? Es braucht den Verdacht einer Übertretung; ob die Organe festsetzen, ist Ermessen, und die Voraussetzungen des § 37a VStG prüft diese Funktion nicht.

* @key 10012723/p37/abs7 -/
def sicherheitImRahmen (verdacht : Bool) (betragEuro : Nat) : Bool := verdacht && betragEuro ≤ 726

private def heute : Datum := ⟨2026, 12, 27⟩

/-- Jede andere Zuwiderhandlung: 36 bis 2 180 Euro, Ersatzfreiheitsstrafe bis sechs Wochen; an der Untergrenze ist die Verordnung mit umfasst. -/
theorem fsg_strafe_allgemein : strafrahmen .sonstige heute = .geld 36 2180 6 ∧ strafrahmen .uebertretung37a heute = .nachParagraf37a := by decide

/-- 363 Euro nur, wenn überhaupt keine Klasse besteht; mit einer anderen Klasse gilt der allgemeine Rahmen. -/
theorem fsg_strafe_ohne_klasse :
    strafrahmen (.ohnePassendeKlasse false) heute = .geld 363 2180 6 ∧ strafrahmen (.ohnePassendeKlasse true) heute = .geld 36 2180 6 := by decide

/-- Trotz abgenommenen Führerscheins mindestens 363 Euro; für den Mopedausweis allein ist es offen. -/
theorem fsg_strafe_abgenommen :
    strafrahmen .trotzAbnahmeFuehrerschein heute = .geld 363 2180 6 ∧ strafrahmen .trotzAbnahmeMopedausweis heute = .offen := by decide

/-- § 37a: ab 0,5 Promille 300 bis 3700 Euro, ab 0,8 Promille nach der StVO; darunter und für Fahrräder nicht. -/
theorem fsg_strafe_37a :
    strafrahmen37a {} (.blut 50) heute = some (.geld 300 3700 6) ∧ strafrahmen37a {} (.blut 49) heute = none ∧
    strafrahmen37a {} (.blut 80) heute = none ∧ strafrahmen37a { fahrzeug := .sonstigesFahrzeug } (.blut 60) heute = none ∧
    strafrahmen37a {} (.atemluft 25) ⟨2013, 1, 19⟩ = some (.geld 300 3700 6) ∧ strafrahmen37a {} (.blut 60) ⟨2013, 1, 18⟩ = some .offen := by decide

/-- Trotz Entziehung oder Lenkverbots mindestens 726 Euro, ebenso bei der technischen Unterstützung. -/
theorem fsg_strafe_entzogen :
    strafrahmen .trotzEntziehung heute = .geld 726 2180 6 ∧ strafrahmen .trotzLenkverbot heute = .geld 726 2180 6 ∧
    strafrahmen .technischeUnterstuetzung heute = .geld 726 2180 6 := by decide

/-- Führerschein nicht mitgeführt: mindestens 20 Euro. -/
theorem fsg_strafe_fuehrerschein_vergessen : strafrahmen .mitfuehrenOderGueltigkeit heute = .geld 20 2180 6 := by decide

/-- Klasse D unter Alkohol: 363 Euro nur ohne Verstoß gegen § 99 Abs 1 bis 1b StVO. -/
theorem fsg_strafe_klasse_d :
    strafrahmen (.klasseDAlkohol false) heute = .geld 363 2180 6 ∧ strafrahmen (.klasseDAlkohol true) heute = .keineStrafeNachParagraf37 := by decide

/-- Grenzen der Stichtage: 19. Jänner 2013 für die Beträge, 1. September 2026 für die technische Unterstützung. -/
theorem fsg_strafe_stichtag :
    strafrahmen .trotzEntziehung ⟨2013, 1, 19⟩ = .geld 726 2180 6 ∧ strafrahmen .trotzEntziehung ⟨2013, 1, 18⟩ = .offen ∧
    strafrahmen .technischeUnterstuetzung ⟨2026, 9, 1⟩ = .geld 726 2180 6 ∧ strafrahmen .technischeUnterstuetzung ⟨2026, 8, 31⟩ = .offen := by decide

/-- Versuch: auf dem Weg zur Grenze strafbar, sonst offen. -/
theorem fsg_strafe_versuch : versuchStrafbar true = .ja ∧ versuchStrafbar false = .offen := by decide

/-- Alkoholgrenzen dieses Gesetzes: nur ohne StVO- und § 37a-Übertretung; bei Klasse D schließt nur § 99 Abs 1 bis 1b StVO die Strafe aus. -/
theorem fsg_strafe_alkoholgrenze :
    alkoholgrenzeStrafbar false false false false = true ∧ alkoholgrenzeStrafbar false true false false = false ∧ alkoholgrenzeStrafbar false false true false = false ∧
    alkoholgrenzeStrafbar false false false true = false ∧ alkoholgrenzeStrafbar true false false true = true ∧ alkoholgrenzeStrafbar true false true false = true ∧
    alkoholgrenzeStrafbar true true false false = false := by decide

/-- Freiheitsstrafe: erst ab der zweiten Tat, ab der dritten auch neben der Geldstrafe, und nur wenn es ihrer bedarf. -/
theorem fsg_strafe_haft :
    freiheitsstrafe 0 .ja = .unzulaessig ∧ freiheitsstrafe 1 .ja = .anStelle ∧ freiheitsstrafe 2 .ja = .auchNeben ∧
    freiheitsstrafe 1 .nein = .unzulaessig ∧ freiheitsstrafe 2 .offen = .offen := by decide

/-- Ermahnung und Organstrafverfügung: ausgeschlossen für Abs 3 Z 2 und 3, Abs 4 und § 37a, nicht für das Vergessen des Führerscheins und nicht für das Lenken ohne Klasse. -/
theorem fsg_strafe_ermahnung :
    ermahnungAusgeschlossen .trotzAbnahmeFuehrerschein heute = .ja ∧ ermahnungAusgeschlossen .trotzEntziehung heute = .ja ∧
    ermahnungAusgeschlossen .uebertretung37a heute = .ja ∧ ermahnungAusgeschlossen .mitfuehrenOderGueltigkeit heute = .nein ∧
    ermahnungAusgeschlossen (.ohnePassendeKlasse false) heute = .nein ∧ ermahnungAusgeschlossen .trotzEntziehung ⟨2026, 8, 31⟩ = .offen ∧
    ermahnungAusgeschlossen (.klasseDAlkohol false) heute = .ja ∧ ermahnungAusgeschlossen (.klasseDAlkohol true) heute = .offen ∧
    ermahnungAusgeschlossen .trotzAbnahmeMopedausweis heute = .offen ∧ ermahnungAusgeschlossen .technischeUnterstuetzung heute = .ja ∧
    organstrafverfuegungAusgeschlossen (.klasseDAlkohol true) heute = .offen ∧ organstrafverfuegungAusgeschlossen .trotzAbnahmeMopedausweis heute = .offen ∧
    organstrafverfuegungAusgeschlossen .technischeUnterstuetzung ⟨2026, 8, 31⟩ = .offen ∧ organstrafverfuegungAusgeschlossen .technischeUnterstuetzung ⟨2026, 9, 1⟩ = .ja ∧
    organstrafverfuegungAusgeschlossen .trotzLenkverbot ⟨2013, 1, 19⟩ = .ja ∧ organstrafverfuegungAusgeschlossen .trotzLenkverbot ⟨2013, 1, 18⟩ = .offen ∧
    organstrafverfuegungAusgeschlossen .sonstige heute = .nein := by decide

/-- Vorläufige Sicherheit: höchstens 726 Euro und nur bei Verdacht. -/
theorem fsg_strafe_sicherheit : sicherheitImRahmen true 726 = true ∧ sicherheitImRahmen true 727 = false ∧ sicherheitImRahmen false 100 = false := by decide

/-- Die Stichtage: am Tag selbst gilt die neue Regel. -/
theorem fsg_strafe_stichtag_ermahnung :
    ermahnungAusgeschlossen .trotzEntziehung ⟨2026, 9, 1⟩ = .ja := by decide

end AustrianLawLean.FSG.Strafen37

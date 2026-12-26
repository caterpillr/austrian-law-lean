import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.AVG.Fristen

/-!
# Sicherheitsleistung, vorläufige Sicherheit, Beschlagnahme (§§ 37, 37a, 39 VStG)

Fassung: RIS, geltende Fassung am 26. Dezember 2026, CC BY 4.0, VStG (Gesetzesnummer `10005770`): § 37 (`NOR40147720`), § 37a
(`NOR40205638`), § 39 (`NOR40205640`). § 37 Abs 1, 2, 4 und 5 in dieser Fassung seit 1. Juli 2013, § 37 Abs 3 und § 39 Abs 6 seit
1. Jänner 2014 (§ 69 Abs 19 Z 3 und 4); § 37a Abs 1, Abs 3 erster Satz und Abs 4 und § 39 Abs 2 erster Satz seit 1. Jänner 2019 (§ 69 Abs 20
Z 2). Gerechnet wird die geltende Fassung; die Frist des § 37 Abs 4 und § 37a Abs 5 ist für einen Erlag ab 1. Juli 2013 ausgegeben (§ 69 Abs 19 Z 3).

Zitate:
* **§ 37 Abs 1 Satz 1 VStG:** „Die Behörde kann dem Beschuldigten mit Bescheid auftragen, einen angemessenen Betrag als Sicherheit zu erlegen oder durch Pfandbestellung oder taugliche Bürgen, die sich als Zahler verpflichten, sicherzustellen,“
* **§ 37 Abs 1 Z 1 VStG:** „wenn begründeter Verdacht besteht, dass sich der Beschuldigte der Strafverfolgung oder der Strafvollstreckung entziehen werde, oder“
* **§ 37 Abs 1 Z 2 Satz 1 VStG:** „wenn andernfalls“
* **§ 37 Abs 1 Z 2 lit a VStG:** „die Strafverfolgung oder die Strafvollstreckung voraussichtlich nicht möglich wäre oder“
* **§ 37 Abs 1 Z 2 lit b VStG:** „die Strafverfolgung oder die Strafvollstreckung voraussichtlich einen Aufwand verursachen würde, der gemessen an der Bedeutung des strafrechtlich geschützten Rechtsgutes und der Intensität seiner Beeinträchtigung durch die Tat unverhältnismäßig wäre.“
* **§ 37 Abs 2 Satz 1 VStG:** „Die Sicherheit darf das Höchstmaß der angedrohten Geldstrafe nicht übersteigen.“
* **§ 37 Abs 2 Satz 2 VStG:** „Für den Fall, daß die aufgetragene Sicherheitsleistung nicht unverzüglich erfolgt, kann die Behörde als Sicherheit verwertbare Sachen beschlagnahmen, die dem Anschein nach dem Beschuldigten gehören; ihr Wert soll die Höhe des zulässigen Betrages der Sicherheit nicht übersteigen.“
* **§ 37 Abs 3 VStG:** „Die Beschwerde beim Verwaltungsgericht gegen einen Bescheid gemäß Abs. 1 oder 2 hat keine aufschiebende Wirkung.“
* **§ 37 Abs 4 Satz 1 VStG:** „Die Sicherheit wird frei, wenn das Verfahren eingestellt wird oder die gegen den Beschuldigten verhängte Strafe vollzogen ist, oder nicht binnen zwölf Monaten der Verfall ausgesprochen wurde.“
* **§ 37 Abs 4 Satz 2 VStG:** „Die als Sicherheit beschlagnahmte Sache wird auch frei, wenn vom Beschuldigten die aufgetragene Sicherheit in Geld erlegt oder sonst sichergestellt wird oder ein Dritter Rechte an der Sache glaubhaft macht.“
* **§ 37 Abs 5 Satz 1 VStG:** „Die Sicherheit ist für verfallen zu erklären, sobald feststeht, dass die Strafverfolgung oder die Strafvollstreckung nicht möglich ist.“
* **§ 37 Abs 5 Satz 2 VStG:** „§ 17 ist sinngemäß anzuwenden.“
* **§ 37 Abs 6 Satz 1 VStG:** „Für die Verwertung verfallener Sachen gilt § 18, wobei aus der verfallenen Sicherheit zunächst die allenfalls verhängte Geldstrafe und sodann die Kosten des Strafverfahrens sowie die Verwahrungs- und Verwertungskosten zu decken sind.“
* **§ 37 Abs 6 Satz 2 VStG:** „Nach Abzug dieser Posten verbleibende Restbeträge sind dem Beschuldigten auszufolgen.“
* **§ 37 Abs 6 Satz 3 VStG:** „Im Übrigen gelten für die Widmung der verfallenen Sicherheit dieselben Vorschriften wie für Geldstrafen.“
* **§ 37a Abs 1 Satz 1 VStG:** „Die Organe des öffentlichen Sicherheitsdienstes sind ermächtigt, von Personen, die auf frischer Tat betreten werden, eine vorläufige Sicherheit einzuheben,“
* **§ 37a Abs 1 Z 1 VStG:** „wenn die Voraussetzungen des § 35 Z 1 und 2 für eine Festnahme vorliegen oder“
* **§ 37a Abs 1 Z 2 Satz 1 VStG:** „wenn andernfalls“
* **§ 37a Abs 1 Z 2 lit a VStG:** „die Strafverfolgung oder die Strafvollstreckung erheblich erschwert sein könnte oder“
* **§ 37a Abs 1 Z 2 lit b VStG:** „die Strafverfolgung oder die Strafvollstreckung einen Aufwand verursachen könnte, der gemessen an der Bedeutung des strafrechtlich geschützten Rechtsgutes und der Intensität seiner Beeinträchtigung durch die Tat unverhältnismäßig wäre.“
* **§ 37a Abs 1 Schlussteil Satz 1 VStG:** „Besondere Ermächtigungen in den Verwaltungsvorschriften bleiben unberührt.“
* **§ 37a Abs 1 Schlussteil Satz 2 VStG:** „§ 50 Abs. 3, Abs. 5, Abs. 6 erster Satz sowie Abs. 8 sind sinngemäß anzuwenden.“
* **§ 37a Abs 2 VStG:** „Die vorläufige Sicherheit darf das Höchstmaß der angedrohten Geldstrafe nicht übersteigen.“
* **§ 37a Abs 3 VStG:** „Leistet der Betretene im Fall des Abs. 1 Z 2 die vorläufige Sicherheit nicht, so kann das Organ verwertbare Sachen, die dem Anschein nach dem Betretenen gehören und deren Wert das Höchstmaß der angedrohten Geldstrafe nicht übersteigt, vorläufig sicherstellen.“
* **§ 37a Abs 4 Satz 1 VStG:** „Über die vorläufige Sicherheit ist sofort eine Bescheinigung auszustellen.“
* **§ 37a Abs 4 Satz 2 VStG:** „Die vorläufige Sicherheit ist der Behörde mit der Anzeige unverzüglich vorzulegen.“
* **§ 37a Abs 5 Satz 1 VStG:** „Die vorläufige Sicherheit wird frei, wenn das Verfahren eingestellt wird oder die gegen den Beschuldigten verhängte Strafe vollzogen ist oder wenn nicht binnen zwölf Monaten gemäß § 37 Abs. 5 der Verfall ausgesprochen wird.“
* **§ 37a Abs 5 Satz 2 VStG:** „§ 37 Abs. 4 letzter Satz gilt sinngemäß.“
* **§ 39 Abs 1 VStG:** „Liegt der Verdacht einer Verwaltungsübertretung vor, für die der Verfall von Gegenständen als Strafe vorgesehen ist, so kann die Behörde zur Sicherung des Verfalles die Beschlagnahme dieser Gegenstände anordnen.“
* **§ 39 Abs 2 Satz 1 VStG:** „Bei Gefahr im Verzug können auch die Organe der öffentlichen Aufsicht aus eigener Macht solche Gegenstände vorläufig sicherstellen.“
* **§ 39 Abs 2 Satz 2 VStG:** „Sie haben darüber dem Betroffenen sofort eine Bescheinigung auszustellen und der Behörde die Anzeige zu erstatten.“
* **§ 39 Abs 3 VStG:** „Die Behörde kann an Stelle der Beschlagnahme den Erlag eines Geldbetrages anordnen, der dem Wert der der Beschlagnahme unterliegenden Sache entspricht.“
* **§ 39 Abs 4 VStG:** „Ist die Beschlagnahme anders nicht durchführbar, so können auch dem Verfall nicht unterliegende Behältnisse, in denen sich die mit Beschlag belegten Gegenstände befinden, vorläufig beschlagnahmt werden; sie sind jedoch tunlichst bald zurückzustellen.“
* **§ 39 Abs 5 Satz 1 VStG:** „Unterliegen die beschlagnahmten Gegenstände raschem Verderben oder lassen sie sich nur mit unverhältnismäßigen Kosten aufbewahren und ist ihre Aufbewahrung nicht zur Sicherung des Beweises erforderlich, so können sie öffentlich versteigert oder zu dem von der Behörde zu ermittelnden Preis veräußert werden.“
* **§ 39 Abs 5 Satz 2 VStG:** „Der Erlös tritt an die Stelle der veräußerten Gegenstände.“
* **§ 39 Abs 5 Satz 3 VStG:** „Die Veräußerung wegen unverhältnismäßiger Aufbewahrungskosten unterbleibt, wenn rechtzeitig ein zur Deckung dieser Kosten ausreichender Betrag erlegt wird.“
* **§ 39 Abs 6 VStG:** „Die Beschwerde beim Verwaltungsgericht gegen einen Bescheid gemäß Abs. 1 oder 3 hat keine aufschiebende Wirkung.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 26. Dezember 2026: VwGH (erste acht Treffer; § 37 48, § 37a 39, § 39 237 Treffer), VfGH (§ 37 5 Treffer, alle Kurztexte; § 39 20, die ersten fünf), OGH (§ 39 zwei Treffer, §§ 37, 37a keine), LVwG (§ 37a 110 Treffer, nur Kurztexte gesehen).

* **VwGH Ra 2015/02/0165** (`ECLI:AT:VWGH:2017:RA2015020165.L01`): »Unter Berufung auf die Unmöglichkeit des Strafvollzugs darf der Verfall erst ausgesprochen werden, wenn tatsächlich schon eine Strafe rechtskräftig verhängt worden ist«. Einordnung: gilt für § 37 Abs 5 idF BGBl. I Nr. 33/2013 weiter; `verfallAuszusprechen`.
* **VwGH Ra 2018/11/0073** (`ECLI:AT:VWGH:2018:RA2018110073.L02`): »anders als bei § 37 Abs. 4 VStG, auf den sich die Materialien berufen - nicht mit dem Erlag der Sicherheit beginnen«. Einordnung: Der Rechtssatz betrifft § 7m AVRAG; die Aussage zu § 37 Abs 4 (Fristbeginn mit dem Erlag) ist beiläufig.
* **VfGH A4/2015** (`ECLI:AT:VFGH:2015:A4.2015`): »Die Sicherheitsleistung wurde somit (erst) am 08.03.2015 frei.« Einordnung: Erlag (Einhebung) am 8. März 2014, Verfallsbescheid am 16. Oktober 2014 aufgehoben, frei am 8. März 2015; kein Vorrücken vom Sonntag.
* **VwGH Ra 2016/02/0016** (`ECLI:AT:VWGH:2016:RA2016020016.L01`): »stellt eine Ausübung unmittelbarer behördlicher Befehls- und Zwangsgewalt dar«. Einordnung: Rechtsschutz gegen die vorläufige Sicherheit nach § 37a.
* **VwGH Ra 2021/04/0207** (`ECLI:AT:VWGH:2024:RA2021040207.L01`): »Die Einstellung des Verfahrens und der Eintritt der Vollstreckbarkeitsverjährung werden als solche Fälle genannt, in denen der Zweck der Beschlagnahme wegfällt.« Einordnung: `beschlagnahmeWirkt`.
* **VwGH Ra 2021/04/0206** (`ECLI:AT:VWGH:2024:RA2021040206.L01`): »Die Einstellung des Verwaltungsstrafverfahrens, anlässlich dessen die Beschlagnahme angeordnet wurde«. Einordnung: dasselbe.
* **VfGH B159/88** (`ECLI:AT:VFGH:1988:B159.1988`): »Beschlagnahme gemäß §39 Abs2 VStG als Ausübung unmittelbarer behördlicher Befehls- und Zwangsgewalt vor Verfassungsgerichtshof bekämpfbar.« Einordnung: zum alten Rechtsschutz; heute Verwaltungsgericht (Analogie).
* **OGH RS0103704** (`ECLI:AT:OGH0002:1996:RS0103704`): »Die Beschlagnahme ist das prozessuale Mittel zur Sicherung der Strafe des Verfalls.« Einordnung: Eigentum bleibt, Rückgabe nach Einstellung.
* **OGH RS0059634** (`ECLI:AT:OGH0002:1991:RS0059634`): »Durch die Beschlagnahme bleibt das Eigentum am beschlagnahmten Gegenstand unberührt«. Einordnung: ergänzt RS0103704.

## Frist von zwölf Monaten und Frühjahr 2020

„binnen zwölf Monaten“ (§ 37 Abs 4, § 37a Abs 5) läuft nach der Rechtsprechung ab dem Erlag. Das Modell rechnet den letzten Tag aus dem
Erlagsdatum (§ 32 Abs 2 AVG) und verschiebt ihn nicht: Es geht um das Freiwerden durch bloßen Zeitablauf, und der VfGH (A4/2015) hat eine am
8. März 2014 erlegte Sicherheit am 8. März 2015, einem Sonntag, als frei angesehen. Am letzten Tag selbst ist die Antwort offen (der Verfall kann
an ihm noch ausgesprochen werden). Ob § 1 COVID-19-VwBG (RIS, Gesetzesnummer `20011086`, Unterbrechung aller Fristen in anhängigen
Verfahren bis 30. April 2020) auch diese Frist erfasst, ist hier nicht entschieden. Berührt die Frist den Zeitraum vom 22. März bis
30. April 2020, ist darum nach dem gewöhnlichen Ende bis zum 3. Mai 2021 offen (die längere Lesart: neuer Lauf ab 1. Mai 2020, Ende am
Samstag, 1. Mai 2021, nach § 33 Abs 2 AVG am Montag, 3. Mai); danach ist die Sicherheit unter beiden Lesarten frei. Eine behördliche
Kürzung der Unterbrechung samt neuer Frist (§ 1 Abs 2 COVID-19-VwBG) ist nicht berücksichtigt.

## Befunde

* **Befund:** Die Sicherheit darf nie höher sein als das Höchstmaß der angedrohten Geldstrafe; sie wird nach zwölf Monaten ohne
  rechtzeitigen und nicht aufgehobenen Verfallsausspruch frei (`sicherheit_frei_nach_zwoelf_monaten`, `verspaeteter_verfall_haelt_nicht`).
* **Befund:** Wegen unmöglicher Vollstreckung darf sie erst verfallen, wenn schon eine Strafe rechtskräftig verhängt ist (VwGH).

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **§ 37a Abs 1 Z 1, „§ 35 Z 1 und 2“:** Die Worte können heißen, dass beide Gründe zusammenkommen müssen oder dass jeder genügt. Liegt nur
  einer vor, ist die Antwort offen.
* **§ 39 Abs 5 Satz 1:** Die Voraussetzung, dass die Aufbewahrung zur Beweissicherung nicht erforderlich ist, kann nur zu den Kosten oder auch
  zum raschen Verderben gehören. Verdirbt die Sache rasch, ist sie aber Beweismittel, ist die Antwort offen.

## Annahmen

* Angemessenheit, Verdacht und Gefahr sind Wertungen des Aufrufers.

## Nicht modelliert

* § 17 (Verfall), § 18 (Verwertung, siehe `VStG/Freiheitsstrafe12`), § 50 Abs 3, 5, 6 erster Satz und Abs 8 im Einzelnen, besondere
  Ermächtigungen der Verwaltungsvorschriften.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 37, 37a, 39 VStG, VwGH Ra 2015/02/0165, VfGH A4/2015 | `sicherheit_nicht_ueber_hoechstmass`, `sicherheit_frei_nach_zwoelf_monaten`, `verfall_erst_nach_rechtskraft`, `beschlagnahme_endet`

namespace AustrianLawLean.VStG.Sicherheit37

open AustrianLawLean.AVG.Fristen (Tag tagNr Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder nicht)

/-! ## Sicherheitsleistung (§ 37) -/

/-- § 37 Abs 1 Z 1 und 2: ein Grund für den Auftrag, Sicherheit zu erlegen.
    * @key 10005770/p37/abs1/z1
    * @key 10005770/p37/abs1/z2 -/
def grund37 (entziehungsverdacht nichtMoeglich unverhaeltnismaessigerAufwand : Wertung) : Wertung :=
  oder entziehungsverdacht (oder nichtMoeglich unverhaeltnismaessigerAufwand)

/-- § 37 Abs 1 und 2 Satz 1: Darf die Behörde mit Bescheid diesen Betrag als Sicherheit auftragen? Sie kann, sie muss nicht; „angemessen“ ist
    Wertung.
    * @key 10005770/p37/abs1/satz1
    * @key 10005770/p37/abs2/satz1 -/
def sicherheitZulaessig (grund angemessen : Wertung) (betragCent hoechstmassCent : Nat) : Wertung :=
  if hoechstmassCent < betragCent then .nein else und grund angemessen

/-- **§ 37 Abs 2 Satz 1:** Bis zum Höchstmaß, nicht darüber, auch wenn alles andere vorliegt. -/
theorem sicherheit_nicht_ueber_hoechstmass :
    sicherheitZulaessig (grund37 .ja .nein .nein) .ja 72600 72600 = .ja ∧ sicherheitZulaessig (grund37 .ja .nein .nein) .ja 72601 72600 = .nein ∧
    sicherheitZulaessig (grund37 .nein .nein .nein) .ja 100 72600 = .nein ∧ sicherheitZulaessig (grund37 .nein .ja .nein) .offen 100 72600 = .offen := by
  decide

/-- § 37 Abs 2 Satz 2: Wird die Sicherheit nicht unverzüglich geleistet, kann die Behörde verwertbare Sachen beschlagnahmen, die dem Anschein
    nach dem Beschuldigten gehören. Die Werthöhe ist ein „soll“ und darum keine Grenze der Zulässigkeit.
    * @key 10005770/p37/abs2/satz2 -/
def ersatzbeschlagnahmeZulaessig (nichtUnverzueglich verwertbar anscheinendEigentum : Wertung) : Wertung :=
  und nichtUnverzueglich (und verwertbar anscheinendEigentum)

/-- § 37 Abs 3 und § 39 Abs 6: Die Beschwerde gegen diese Bescheide hat keine aufschiebende Wirkung.
    * @key 10005770/p37/abs3
    * @key 10005770/p39/abs6 -/
def beschwerdeHatAufschiebendeWirkung (bescheidNachSicherungsregel : Bool) : Option Bool :=
  if bescheidNachSicherungsregel then some false else none

/-- **§ 37 Abs 3:** Die Beschwerde hält die Sicherung nicht auf. -/
theorem vstg_keine_aufschiebende_wirkung : beschwerdeHatAufschiebendeWirkung true = some false ∧ beschwerdeHatAufschiebendeWirkung false = none := by
  decide

/-! ## Freiwerden (§ 37 Abs 4, § 37a Abs 5) -/

/-- Der Tag, ab dem die gerechneten Fassungen der Fristregel gelten. -/
def ab2013 : Tag := tagNr 2013 7 1

/-- Ende der zwölf Monate ab dem Erlag nach § 32 Abs 2 AVG, ohne Verschiebung. -/
def monateEnde (erlag : Datum) : Tag := (AustrianLawLean.AVG.Fristen.plusMonate erlag 12).toTag

/-- Letzter Tag der längeren Lesart für eine Frist, die den Zeitraum des COVID-19-VwBG berührt. -/
def coronaEnde : Tag := tagNr 2021 5 3

/-- Berührt die Frist vom Tag nach dem Erlag bis `ende` den Zeitraum 22. März bis 30. April 2020? -/
def coronaZeitraum (erlag ende : Tag) : Bool := decide (erlag ≤ tagNr 2020 4 30) && decide (tagNr 2020 3 22 ≤ ende)

/-- Ist am Tag `heute` die Frist für den Verfallsausspruch ungenutzt abgelaufen? `offen` am letzten Tag, bei einer Frist, die das Frühjahr 2020
    berührt, bis zum 3. Mai 2021, und vor Juli 2013. -/
def fristAbgelaufen (erlag : Datum) (heute : Tag) : Wertung :=
  let ende := monateEnde erlag
  if erlag.toTag < ab2013 then .offen
  else if heute < ende then .nein
  else if coronaZeitraum erlag.toTag ende then (if heute ≤ coronaEnde then .offen else .ja)
  else if heute = ende then .offen
  else .ja

/-- Hält ein Verfallsausspruch (am Tag `verfallAm`, nicht aufgehoben) die Sicherheit fest? `ja`: rechtzeitig ergangen; `nein`: keiner, erst
    nach der Frist oder nach `heute`; `offen`: nur die längere Lesart des Frühjahrs 2020 macht ihn rechtzeitig, oder vor Juli 2013. -/
def rechtzeitigerVerfall (erlag : Datum) (verfallAm : Option Datum) (heute : Tag) : Wertung :=
  match verfallAm with
  | none => .nein
  | some v =>
    if heute < v.toTag then .nein
    else if erlag.toTag < ab2013 then .offen
    else if v.toTag ≤ monateEnde erlag then .ja
    else if coronaZeitraum erlag.toTag (monateEnde erlag) && decide (v.toTag ≤ coronaEnde) then .offen
    else .nein

/-- Warum die Sicherheit frei sein könnte. -/
structure Sicherheitslage where
  verfahrenEingestellt : Bool
  strafeVollzogen : Bool
  /-- Tag des Verfallsausspruchs, der nicht aufgehoben wurde. -/
  verfallAm : Option Datum
  deriving DecidableEq, Repr

/-- § 37 Abs 4 Satz 1 und § 37a Abs 5 Satz 1: Die Sicherheit wird frei, wenn das Verfahren eingestellt, die Strafe vollzogen oder nicht binnen
    zwölf Monaten der Verfall ausgesprochen wurde (der Verfall „nach § 37 Abs 5“ bei der vorläufigen Sicherheit).
    * @key 10005770/p37/abs4/satz1
    * @key 10005770/p37a/abs5/satz1 -/
def sicherheitFrei (l : Sicherheitslage) (erlag : Datum) (heute : Tag) : Wertung :=
  if l.verfahrenEingestellt || l.strafeVollzogen then .ja
  else und (nicht (rechtzeitigerVerfall erlag l.verfallAm heute)) (fristAbgelaufen erlag heute)

/-- **§ 37 Abs 4, § 37a Abs 5:** Erlag am 15. März 2024: am 14. März 2025 nicht frei, am 15. offen, am Sonntag, 16. März, frei; ein
    rechtzeitiger Verfallsausspruch (auch am letzten Tag) hält sie fest, eine Einstellung gibt sie sofort frei. -/
theorem sicherheit_frei_nach_zwoelf_monaten :
    sicherheitFrei ⟨false, false, none⟩ ⟨2024, 3, 15⟩ (tagNr 2025 3 14) = .nein ∧
    sicherheitFrei ⟨false, false, none⟩ ⟨2024, 3, 15⟩ (tagNr 2025 3 15) = .offen ∧
    sicherheitFrei ⟨false, false, none⟩ ⟨2024, 3, 15⟩ (tagNr 2025 3 16) = .ja ∧
    sicherheitFrei ⟨false, false, some ⟨2025, 3, 15⟩⟩ ⟨2024, 3, 15⟩ (tagNr 2025 3 18) = .nein ∧
    sicherheitFrei ⟨true, false, some ⟨2024, 3, 20⟩⟩ ⟨2024, 3, 15⟩ (tagNr 2024 4 1) = .ja ∧
    sicherheitFrei ⟨false, true, none⟩ ⟨2024, 3, 15⟩ (tagNr 2024 4 1) = .ja := by decide

/-- **§ 37 Abs 4:** Ein erst nach Fristende ausgesprochener Verfall hält die Sicherheit nicht fest; ein noch nicht ergangener auch nicht. -/
theorem verspaeteter_verfall_haelt_nicht :
    sicherheitFrei ⟨false, false, some ⟨2025, 3, 16⟩⟩ ⟨2024, 3, 15⟩ (tagNr 2025 3 20) = .ja ∧
    sicherheitFrei ⟨false, false, some ⟨2025, 3, 10⟩⟩ ⟨2024, 3, 15⟩ (tagNr 2025 3 1) = .nein ∧
    sicherheitFrei ⟨false, false, some ⟨2025, 3, 10⟩⟩ ⟨2024, 3, 15⟩ (tagNr 2025 3 9) = .nein := by decide

/-- **Grenzen des rechtzeitigen Verfalls:** Er zählt ab seinem Tag, für Erläge ab dem 1. Juli 2013, und in der längeren Lesart des
    Frühjahrs 2020 bis zum 3. Mai 2021. -/
theorem rechtzeitiger_verfall_grenzen :
    rechtzeitigerVerfall ⟨2024, 3, 15⟩ (some ⟨2025, 3, 10⟩) (tagNr 2025 3 10) = .ja ∧
    rechtzeitigerVerfall ⟨2024, 3, 15⟩ (some ⟨2025, 3, 10⟩) (tagNr 2025 3 9) = .nein ∧
    rechtzeitigerVerfall ⟨2013, 7, 1⟩ (some ⟨2014, 1, 1⟩) (tagNr 2015 1 1) = .ja ∧
    rechtzeitigerVerfall ⟨2013, 6, 30⟩ (some ⟨2014, 1, 1⟩) (tagNr 2015 1 1) = .offen ∧
    rechtzeitigerVerfall ⟨2020, 3, 1⟩ (some ⟨2021, 5, 3⟩) (tagNr 2026 1 1) = .offen ∧
    rechtzeitigerVerfall ⟨2020, 3, 1⟩ (some ⟨2021, 5, 4⟩) (tagNr 2026 1 1) = .nein ∧
    rechtzeitigerVerfall ⟨2024, 3, 15⟩ none (tagNr 2025 3 10) = .nein := by decide

/-- **VfGH A4/2015:** Sicherheit vom 8. März 2014, der Verfallsbescheid wurde am 16. Oktober 2014 aufgehoben (also kein wirksamer Verfall):
    am 7. März 2015 noch nicht frei, am 8. offen (letzter Tag), danach frei. -/
theorem vfgh_a4_2015 :
    sicherheitFrei ⟨false, false, none⟩ ⟨2014, 3, 8⟩ (tagNr 2015 3 7) = .nein ∧
    sicherheitFrei ⟨false, false, none⟩ ⟨2014, 3, 8⟩ (tagNr 2015 3 8) = .offen ∧
    sicherheitFrei ⟨false, false, none⟩ ⟨2014, 3, 8⟩ (tagNr 2015 3 9) = .ja := by decide

/-- **Frühjahr 2020:** Offen nur zwischen dem gewöhnlichen Ende und dem 3. Mai 2021, danach unter beiden Lesarten frei; vor Juli 2013 offen. -/
theorem sicherheit_corona_bis_mai_2021 :
    fristAbgelaufen ⟨2019, 6, 1⟩ (tagNr 2020 5 31) = .nein ∧ fristAbgelaufen ⟨2019, 6, 1⟩ (tagNr 2020 6 1) = .offen ∧
    fristAbgelaufen ⟨2019, 6, 1⟩ (tagNr 2021 5 3) = .offen ∧ fristAbgelaufen ⟨2019, 6, 1⟩ (tagNr 2021 5 4) = .ja ∧
    fristAbgelaufen ⟨2013, 6, 30⟩ (tagNr 2026 1 1) = .offen ∧ fristAbgelaufen ⟨2021, 6, 1⟩ (tagNr 2022 6 2) = .ja ∧
    sicherheitFrei ⟨false, false, some ⟨2021, 4, 1⟩⟩ ⟨2020, 3, 1⟩ (tagNr 2026 1 1) = .offen ∧
    sicherheitFrei ⟨false, false, some ⟨2021, 5, 4⟩⟩ ⟨2020, 3, 1⟩ (tagNr 2026 1 1) = .ja := by decide

/-- § 37 Abs 4 Satz 2 und § 37a Abs 5 Satz 2: Eine beschlagnahmte Sache wird auch frei, wenn die Sicherheit in Geld erlegt oder sonst
    sichergestellt wird oder ein Dritter Rechte an der Sache glaubhaft macht. `nachSatz1`: die Sicherheit ist schon nach Satz 1 frei
    (`sicherheitFrei`).
    * @key 10005770/p37/abs4/satz2
    * @key 10005770/p37a/abs5/satz2 -/
def sacheFrei (nachSatz1 sicherheitInGeld sonstSichergestellt dritterGlaubhaft : Wertung) : Wertung :=
  oder nachSatz1 (oder sicherheitInGeld (oder sonstSichergestellt dritterGlaubhaft))

/-- **§ 37 Abs 4:** Jeder der drei Wege des Satzes 2 genügt neben Satz 1; nicht frei ist die Sache erst, wenn auch Satz 1 verneint. -/
theorem sache_frei_wege :
    sacheFrei .nein .nein .nein .ja = .ja ∧ sacheFrei .nein .ja .nein .nein = .ja ∧ sacheFrei .ja .nein .nein .nein = .ja ∧
    sacheFrei .nein .nein .nein .nein = .nein ∧ sacheFrei .offen .nein .nein .nein = .offen := by decide

/-! ## Verfall (§ 37 Abs 5) und Verteilung (Abs 6) -/

/-- § 37 Abs 5 Satz 1: Die Sicherheit ist für verfallen zu erklären, sobald feststeht, dass die Strafverfolgung oder die Vollstreckung nicht
    möglich ist. Nach VwGH Ra 2015/02/0165 trägt die Unmöglichkeit des Vollzugs den Ausspruch erst, wenn eine Strafe rechtskräftig verhängt ist.
    * @key 10005770/p37/abs5/satz1
    * @nicht-modelliert 10005770/p37/abs5/satz2: Verweis auf § 17 -/
def verfallAuszusprechen (verfolgungUnmoeglich vollzugUnmoeglich strafeRechtskraeftig : Wertung) : Wertung :=
  oder verfolgungUnmoeglich (und vollzugUnmoeglich strafeRechtskraeftig)

/-- **VwGH Ra 2015/02/0165:** Ohne rechtskräftige Strafe genügt die Unmöglichkeit des Vollzugs nicht; die der Verfolgung schon. -/
theorem verfall_erst_nach_rechtskraft :
    verfallAuszusprechen .nein .ja .nein = .nein ∧ verfallAuszusprechen .nein .ja .ja = .ja ∧ verfallAuszusprechen .ja .nein .nein = .ja := by decide

/-- Die Verteilung des Erlöses in Cent. -/
structure Verteilung where
  strafe : Nat
  /-- Verfahrenskosten sowie Verwahrungs- und Verwertungskosten: das Gesetz stellt sie gleich, ihre Reihenfolge ist nicht festgelegt. -/
  kosten : Nat
  restAnBeschuldigten : Nat
  deriving DecidableEq, Repr

/-- § 37 Abs 6: Aus der verfallenen Sicherheit zuerst die Geldstrafe, dann die Verfahrenskosten sowie die Verwahrungs- und Verwertungskosten
    (gemeinsam gerechnet); den Rest erhält der Beschuldigte.
    * @key 10005770/p37/abs6/satz1
    * @key 10005770/p37/abs6/satz2
    * @nicht-modelliert 10005770/p37/abs6/satz3: Verweis auf die Widmungsregeln der Geldstrafen (§ 15) -/
def verteilen (erloes strafe verfahrenskosten verwahrungskosten : Nat) : Verteilung :=
  let s := min strafe erloes
  let k := min (verfahrenskosten + verwahrungskosten) (erloes - s)
  ⟨s, k, erloes - s - k⟩

/-- **§ 37 Abs 6:** Die Strafe geht vor; reicht der Erlös nicht, bleiben die Kosten offen. Die Teile ergeben den Erlös. -/
theorem verteilung_strafe_zuerst :
    verteilen 1000 600 300 200 = ⟨600, 400, 0⟩ ∧ verteilen 500 600 300 200 = ⟨500, 0, 0⟩ ∧ verteilen 2000 600 300 200 = ⟨600, 500, 900⟩ := by
  decide

/-! ## Vorläufige Sicherheit (§ 37a) -/

/-- Die Gründe nach § 37a Abs 1. -/
structure Grundlage37a where
  /-- § 35 Z 1 (unbekannt und nicht feststellbar). -/
  z35eins : Wertung
  /-- § 35 Z 2 (Entziehungsverdacht). -/
  z35zwei : Wertung
  erheblichErschwert : Wertung
  unverhaeltnismaessigerAufwand : Wertung
  deriving DecidableEq, Repr

/-- § 37a Abs 1 Z 1, „Z 1 und 2“: beide Lesarten (beide oder einer genügt); nur bei Übereinstimmung ja oder nein.
    * @key 10005770/p37a/abs1/z1 -/
def festnahmegrund37a (g : Grundlage37a) : Wertung :=
  if und g.z35eins g.z35zwei = oder g.z35eins g.z35zwei then oder g.z35eins g.z35zwei else .offen

/-- § 37a Abs 1 Z 2: andernfalls erhebliche Erschwernis oder unverhältnismäßiger Aufwand.
    * @key 10005770/p37a/abs1/z2 -/
def grund37aZ2 (g : Grundlage37a) : Wertung := oder g.erheblichErschwert g.unverhaeltnismaessigerAufwand

/-- § 37a Abs 1 und 2: Darf das Organ des öffentlichen Sicherheitsdienstes diesen Betrag auf frischer Tat einheben? `besondereErmaechtigung`:
    eine Verwaltungsvorschrift ermächtigt zu dieser Einhebung (die besonderen Ermächtigungen „bleiben unberührt“).
    * @key 10005770/p37a/abs1/satz1
    * @key 10005770/p37a/abs2
    * @nicht-modelliert 10005770/p37a/abs1/s1/satz1: Verweis ohne eigene Rechtsfolge
    * @nicht-modelliert 10005770/p37a/abs1/s1/satz2: Verweis auf § 50 Abs 3, 5, 6 erster Satz und Abs 8 -/
def vorlaeufigeSicherheitZulaessig (organOeffSicherheit : Bool) (frischeTat : Wertung) (g : Grundlage37a) (betragCent hoechstmassCent : Nat)
    (besondereErmaechtigung : Wertung) : Wertung :=
  oder besondereErmaechtigung
    (if !organOeffSicherheit || hoechstmassCent < betragCent then .nein
     else und frischeTat (oder (festnahmegrund37a g) (grund37aZ2 g)))

/-- **§ 37a Abs 1 und 2:** Bis zum Höchstmaß, bei Erschwernis genügt Z 2; bei nur einem Grund des § 35 ist die Antwort offen; eine besondere
    Ermächtigung trägt auch ohne die Voraussetzungen, eine unbekannte macht das Nein offen. -/
theorem vorlaeufige_sicherheit_faelle :
    vorlaeufigeSicherheitZulaessig true .ja ⟨.nein, .nein, .ja, .nein⟩ 100 100 .nein = .ja ∧
    vorlaeufigeSicherheitZulaessig true .ja ⟨.nein, .nein, .ja, .nein⟩ 101 100 .nein = .nein ∧
    vorlaeufigeSicherheitZulaessig true .ja ⟨.ja, .nein, .nein, .nein⟩ 100 100 .nein = .offen ∧
    vorlaeufigeSicherheitZulaessig true .ja ⟨.ja, .ja, .nein, .nein⟩ 100 100 .nein = .ja ∧
    vorlaeufigeSicherheitZulaessig true .nein ⟨.ja, .ja, .nein, .nein⟩ 100 100 .nein = .nein ∧
    vorlaeufigeSicherheitZulaessig false .ja ⟨.ja, .ja, .nein, .nein⟩ 100 100 .nein = .nein ∧
    vorlaeufigeSicherheitZulaessig false .nein ⟨.nein, .nein, .nein, .nein⟩ 101 100 .ja = .ja ∧
    vorlaeufigeSicherheitZulaessig false .ja ⟨.ja, .ja, .nein, .nein⟩ 100 100 .offen = .offen := by decide

/-- § 37a Abs 3: Leistet der auf frischer Tat Betretene im Fall des Abs 1 Z 2 nicht, kann das Organ verwertbare Sachen vorläufig sicherstellen,
    die dem Anschein nach ihm gehören und deren Wert das Höchstmaß nicht übersteigt. `besondereErmaechtigung` wie oben.
    * @key 10005770/p37a/abs3 -/
def vorlaeufigeSicherstellungZulaessig (organOeffSicherheit : Bool) (frischeTat : Wertung) (fallZ2 nichtGeleistet : Bool)
    (verwertbar anscheinend : Wertung) (wertCent hoechstmassCent : Nat) (besondereErmaechtigung : Wertung) : Wertung :=
  oder besondereErmaechtigung
    (if !organOeffSicherheit || !fallZ2 || !nichtGeleistet || hoechstmassCent < wertCent then .nein
     else und frischeTat (und verwertbar anscheinend))

/-- **§ 37a Abs 3:** Nur durch das Organ bei Betretung auf frischer Tat, im Fall der Z 2, bei Nichtleistung und nicht über dem Höchstmaß. -/
theorem sicherstellung_nur_z2 :
    vorlaeufigeSicherstellungZulaessig true .ja true true .ja .ja 100 100 .nein = .ja ∧
    vorlaeufigeSicherstellungZulaessig false .ja true true .ja .ja 100 100 .nein = .nein ∧
    vorlaeufigeSicherstellungZulaessig true .nein true true .ja .ja 100 100 .nein = .nein ∧
    vorlaeufigeSicherstellungZulaessig true .ja false true .ja .ja 100 100 .nein = .nein ∧
    vorlaeufigeSicherstellungZulaessig true .ja true false .ja .ja 100 100 .nein = .nein ∧
    vorlaeufigeSicherstellungZulaessig true .ja true true .ja .ja 101 100 .nein = .nein ∧
    vorlaeufigeSicherstellungZulaessig false .nein false false .nein .nein 101 100 .ja = .ja := by decide

/-- § 37a Abs 4: Bescheinigung sofort und Vorlage an die Behörde mit der Anzeige unverzüglich.
    * @key 10005770/p37a/abs4/satz1
    * @key 10005770/p37a/abs4/satz2 -/
def pflichtenNachEinhebung (bescheinigungSofort vorgelegtUnverzueglich : Wertung) : Wertung := und bescheinigungSofort vorgelegtUnverzueglich

/-! ## Beschlagnahme von Verfallsgegenständen (§ 39) -/

/-- § 39 Abs 1: Die Behörde kann die Beschlagnahme anordnen, wenn der Verdacht einer Übertretung vorliegt, für die Verfall als Strafe
    vorgesehen ist.
    * @key 10005770/p39/abs1 -/
def beschlagnahmeZulaessig (verdacht : Wertung) (verfallVorgesehen : Bool) : Wertung :=
  if verfallVorgesehen then verdacht else .nein

/-- § 39 Abs 2 Satz 1: Bei Gefahr im Verzug können Organe der öffentlichen Aufsicht vorläufig sicherstellen.
    * @key 10005770/p39/abs2/satz1 -/
def organSicherstellungZulaessig (organOeffAufsicht : Bool) (verdacht gefahrImVerzug : Wertung) (verfallVorgesehen : Bool) : Wertung :=
  if organOeffAufsicht then und gefahrImVerzug (beschlagnahmeZulaessig verdacht verfallVorgesehen) else .nein

/-- § 39 Abs 2 Satz 2: Nach der vorläufigen Sicherstellung sind sofort eine Bescheinigung auszustellen und die Anzeige zu erstatten.
    * @key 10005770/p39/abs2/satz2 -/
def pflichtenNachSicherstellung (bescheinigungSofort anzeigeErstattet : Wertung) : Wertung := und bescheinigungSofort anzeigeErstattet

/-- § 39 Abs 3: An Stelle der Beschlagnahme kann der Erlag eines Geldbetrags in Höhe des Sachwerts angeordnet werden.
    * @key 10005770/p39/abs3 -/
def ersatzerlagZulaessig (beschlagnahme : Wertung) (betragCent sachwertCent : Nat) : Wertung :=
  if betragCent = sachwertCent then beschlagnahme else .nein

/-- § 39 Abs 4: Behältnisse mit den beschlagnahmten Gegenständen darin; solche, die nicht dem Verfall unterliegen, nur wenn es anders
    nicht geht.
    * @key 10005770/p39/abs4 -/
def behaeltnisBeschlagnahme (behaeltnisVerfallbar : Bool) (beschlagnahme andersNichtDurchfuehrbar : Wertung) : Wertung :=
  if behaeltnisVerfallbar then beschlagnahme else und beschlagnahme andersNichtDurchfuehrbar

/-- § 39 Abs 5: Darf verkauft werden? `verderb`: rasches Verderben; `teuer`: nur mit unverhältnismäßigen Kosten aufzubewahren;
    `beweisNoetig`: zur Beweissicherung erforderlich; `erlag`: rechtzeitig genügend Kostenbetrag erlegt. Der Erlag hindert nur den Verkauf
    wegen der Kosten.
    * @key 10005770/p39/abs5/satz1
    * @key 10005770/p39/abs5/satz3
    * @nicht-modelliert 10005770/p39/abs5/satz2: Rechtsfolge (der Erlös tritt an die Stelle) ohne Voraussetzung -/
def veraeusserungZulaessig (verderb teuer beweisNoetig : Wertung) (erlag : Bool) : Wertung :=
  let kostenWeg := und (if erlag then .nein else teuer) (nicht beweisNoetig)
  let verderbWeg := verderb
  let eng := oder (und verderbWeg (nicht beweisNoetig)) kostenWeg
  let weit := oder verderbWeg kostenWeg
  if eng = weit then eng else .offen

/-- **§ 39 Abs 5:** Bei Beweisnot nie wegen der Kosten; ein Kostenerlag hindert nur den Kostenweg; verderbliche Beweismittel sind offen. -/
theorem veraeusserung_faelle :
    veraeusserungZulaessig .nein .ja .nein false = .ja ∧ veraeusserungZulaessig .nein .ja .ja false = .nein ∧
    veraeusserungZulaessig .nein .ja .nein true = .nein ∧ veraeusserungZulaessig .ja .nein .nein true = .ja ∧
    veraeusserungZulaessig .ja .nein .ja false = .offen := by decide

/-- Wirkt die Beschlagnahme nach der Rechtsprechung weiter? Nicht, sobald der Verfall rechtskräftig ausgesprochen ist, das Verfahren
    eingestellt, die Vollstreckbarkeit verjährt oder der Zweck aus einem anderen Grund weggefallen ist (etwa weil der Verfall nicht verhängt
    wird). Die vom VwGH genannten Fälle sind nicht abschließend, darum ist der andere Wegfall eine Wertung. -/
def beschlagnahmeWirkt (verfallRechtskraeftig verfahrenEingestellt vollstreckungsverjaehrt : Bool) (sonstigerZweckwegfall : Wertung) : Wertung :=
  if verfallRechtskraeftig || verfahrenEingestellt || vollstreckungsverjaehrt then .nein else nicht sonstigerZweckwegfall

/-- **VwGH Ra 2021/04/0207:** Verfall, Einstellung und Verjährung beenden die Beschlagnahme, ebenso ein anderer Wegfall des Zwecks; ist
    der offen, ist es offen. -/
theorem beschlagnahme_endet :
    beschlagnahmeWirkt true false false .nein = .nein ∧ beschlagnahmeWirkt false true false .nein = .nein ∧
    beschlagnahmeWirkt false false true .nein = .nein ∧ beschlagnahmeWirkt false false false .ja = .nein ∧
    beschlagnahmeWirkt false false false .offen = .offen ∧ beschlagnahmeWirkt false false false .nein = .ja := by decide

/-- **Stichtage der Frist:** Gerechnet wird ab dem Erlag am 1. Juli 2013; der Zeitraum 22. März bis 30. April 2020 ist an beiden Rändern
    eingeschlossen. -/
theorem frist_stichtage :
    fristAbgelaufen ⟨2013, 7, 1⟩ (tagNr 2026 1 1) = .ja ∧ fristAbgelaufen ⟨2013, 6, 30⟩ (tagNr 2026 1 1) = .offen ∧
    coronaZeitraum (tagNr 2020 4 30) (tagNr 2021 4 30) = true ∧ coronaZeitraum (tagNr 2020 5 1) (tagNr 2021 5 1) = false ∧
    coronaZeitraum (tagNr 2019 3 22) (tagNr 2020 3 22) = true ∧ coronaZeitraum (tagNr 2019 3 21) (tagNr 2020 3 21) = false := by decide

/-- **§ 37 Abs 2 Satz 2:** Alle drei Voraussetzungen der Ersatzbeschlagnahme müssen vorliegen. -/
theorem ersatzbeschlagnahme_alle_drei :
    ersatzbeschlagnahmeZulaessig .ja .ja .ja = .ja ∧ ersatzbeschlagnahmeZulaessig .nein .ja .ja = .nein ∧
    ersatzbeschlagnahmeZulaessig .ja .nein .ja = .nein ∧ ersatzbeschlagnahmeZulaessig .ja .ja .nein = .nein := by decide

/-- **§ 37a Abs 3 und 4:** Verwertbarkeit und Anschein müssen beide vorliegen; Bescheinigung und Vorlage sind beide Pflicht. -/
theorem sicherstellung_und_pflichten :
    vorlaeufigeSicherstellungZulaessig true .ja true true .nein .ja 100 100 .nein = .nein ∧
    vorlaeufigeSicherstellungZulaessig true .ja true true .ja .nein 100 100 .nein = .nein ∧
    pflichtenNachEinhebung .ja .ja = .ja ∧ pflichtenNachEinhebung .nein .ja = .nein ∧ pflichtenNachEinhebung .ja .nein = .nein := by decide

/-- **§ 39 Abs 1 bis 4:** Beschlagnahme nur bei Verdacht einer mit Verfall bedrohten Übertretung; Organe der Aufsicht nur bei Gefahr im
    Verzug, dann mit Bescheinigung und Anzeige; der Ersatzerlag entspricht dem Sachwert; fremde Behältnisse nur, wenn es anders nicht geht. -/
theorem beschlagnahme_voraussetzungen :
    beschlagnahmeZulaessig .ja true = .ja ∧ beschlagnahmeZulaessig .ja false = .nein ∧ beschlagnahmeZulaessig .nein true = .nein ∧
    organSicherstellungZulaessig true .ja .ja true = .ja ∧ organSicherstellungZulaessig true .ja .nein true = .nein ∧
    organSicherstellungZulaessig true .nein .ja true = .nein ∧ organSicherstellungZulaessig false .ja .ja true = .nein ∧
    organSicherstellungZulaessig true .ja .ja false = .nein ∧
    pflichtenNachSicherstellung .ja .ja = .ja ∧ pflichtenNachSicherstellung .ja .nein = .nein ∧ pflichtenNachSicherstellung .nein .ja = .nein ∧
    ersatzerlagZulaessig .ja 500 500 = .ja ∧ ersatzerlagZulaessig .ja 501 500 = .nein ∧ ersatzerlagZulaessig .nein 500 500 = .nein ∧
    behaeltnisBeschlagnahme false .ja .nein = .nein ∧ behaeltnisBeschlagnahme false .ja .ja = .ja ∧
    behaeltnisBeschlagnahme false .nein .ja = .nein ∧ behaeltnisBeschlagnahme true .ja .nein = .ja := by decide

end AustrianLawLean.VStG.Sicherheit37

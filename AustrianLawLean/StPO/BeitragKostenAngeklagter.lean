import AustrianLawLean.StPO.BeitragKostenVerteidigung
import AustrianLawLean.StPO.SachlicheZustaendigkeit
import AustrianLawLean.StPO.VorbereitungHauptverhandlung
import AustrianLawLean.StPO.Verfahrensstellen
import AustrianLawLean.StPO.Fristberechnung84

/-!
# Beitrag zu den Kosten der Verteidigung im Hauptverfahren (§ 393a StPO)

Fassung: RIS, geltende Fassung vom 21. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 393a (`NOR40263195`).

Das Modul rechnet, **wann der freigesprochene oder sonst außer Verfolgung gesetzte Angeklagte einen Beitrag zu den Kosten seiner Verteidigung vom Bund erhält** (Abs 1 Satz 1: Freispruch oder Einstellung nach
§ 215 Abs 2, § 227, § 451 Abs 2, § 485 Abs 1 Z 3 oder nach Wiederaufnahme und Erneuerung; nicht, wenn der Angeklagte lediglich auf Grund einer Privatanklage angeklagt war, und nur auf Antrag),
**was der Beitrag umfasst** (Abs 1 Satz 2: nötig gewesene und bestrittene bare Auslagen und, außer beim Verfahrenshilfeverteidiger, ein Beitrag zu den Kosten des Verteidigers), **wie hoch er höchstens ist**
(Abs 2: 30 000, 13 000 und 5 000 Euro je nach Gericht, bei längerer Hauptverhandlung um die Hälfte, bei extremem Umfang auf das Doppelte), **wann der Anspruch ausgeschlossen ist** (Abs 3) und
**binnen welcher Frist der Antrag zu stellen ist** (Abs 4: drei Jahre nach Verständigung, bei sonstigem Ausschluss). Abs 5 verweist auf § 196a Abs 5 und 6. Die Brücken führen zu `StPO.BeitragKostenVerteidigung`
(derselbe Aufbau der Höchstmaße, des Ausschlusses und der Frist beim Ermittlungsverfahren) und zu `StPO.VorbereitungHauptverhandlung` (Kostenersatz nach getrennt geführtem Verfahren,
RS0111320). Wer den Pauschalbeitrag für den Verfahrenshilfeverteidiger trägt (§ 393 Abs 1a, mit denselben Höchstbeträgen), steht in `StPO.KostenVertretung`.

Zitate:
* **§ 393a StPO:**
  * § 393a Abs 1 Satz 1: „Wird ein nicht lediglich auf Grund einer Privatanklage oder der Anklage eines Privatbeteiligten (§ 72) Angeklagter freigesprochen oder das Strafverfahren gemäß § 215 Abs. 2, § 227, § 451 Abs. 2 oder § 485 Abs. 1 Z 3 oder nach einer gemäß § 353, § 362 oder § 363a erfolgten Wiederaufnahme oder Erneuerung des Strafverfahrens eingestellt, so hat ihm der Bund auf Antrag einen Beitrag zu den Kosten der Verteidigung zu leisten.“
  * § 393a Abs 1 Satz 2: „Der Beitrag umfasst die nötig gewesenen und vom Angeklagten bestrittenen baren Auslagen und außer im Fall des § 61 Abs. 2 auch einen Beitrag zu den Kosten des Verteidigers, dessen sich der Angeklagte bedient.“
  * § 393a Abs 2 Satz 1: „Der Beitrag zu den Kosten der Verteidigung ist unter Bedachtnahme auf den Umfang des Verfahrens, die Komplexität der zu lösenden Tat- und Rechtsfragen und das Ausmaß des notwendigen oder zweckmäßigen Einsatzes des Verteidigers festzusetzen.“
  * § 393a Abs 2 Satz 2: „Er darf folgende Beträge nicht übersteigen:“
  * § 393a Abs 2 Z 1: „im Verfahren vor dem Landesgericht als Schöffen- und Geschworenengericht 30 000 Euro,“
  * § 393a Abs 2 Z 2: „im Verfahren vor dem Einzelrichter des Landesgerichts 13 000 Euro,“
  * § 393a Abs 2 Z 3: „im Verfahren vor dem Bezirksgericht 5 000 Euro.“
  * § 393a Abs 2 Schlussteil: „Im Fall längerer Dauer der Hauptverhandlung (§ 221 Abs. 4) kann das jeweilige Höchstmaß des Beitrags um die Hälfte überschritten und im Fall extremen Umfangs des Verfahrens (§ 285 Abs. 2) auf das Doppelte erhöht werden.“
  * § 393a Abs 3 Satz 1: „Der Ersatzanspruch ist ausgeschlossen, soweit der Angeklagte den das Verfahren begründenden Verdacht vorsätzlich herbeigeführt hat oder das Verfahren lediglich deshalb beendet worden ist, weil der Angeklagte die Tat im Zustand der Zurechnungsunfähigkeit begangen hat oder weil die Ermächtigung zur Strafverfolgung in der Hauptverhandlung zurückgenommen worden ist.“
  * § 393a Abs 3 Satz 2: „Der Ersatzanspruch steht auch dann nicht zu, wenn die Strafbarkeit der Tat aus Gründen entfällt, die erst nach Einbringung der Anklageschrift oder des Antrages auf Bestrafung eingetreten sind.“
  * § 393a Abs 4: „Der Antrag ist bei sonstigem Ausschluss innerhalb von drei Jahren nach Verständigung von der Entscheidung oder Verfügung zu stellen.“
  * § 393a Abs 5: „§ 196a Abs. 5 und 6 gilt sinngemäß.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 21. Dezember 2026 (RIS, Justiz, mit Text, erste 10 Treffer). Treffer: § 393a: 17 (gelesen: 10). **Die weiteren 7 Treffer sind nicht gelesen.** Nicht abgefragt: VwGH und VfGH.
* **OGH RS0101439** (`ECLI:AT:OGH0002:1985:RS0101439`, 11Os191/84; 9Os99/86; 14Os91/20v; 2020-11-11; zu § 393a): »Zum Begriff der vom Angeklagten wirklich bestrittenen baren Auslagen: Auch zunächst vom Verteidiger vorgeschossene Barauslagen (hier: für Aktenabschriften) gelten als vom Angeklagten im Rahmen seiner Verteidigung bestritten, wenn sie den Angeklagten bei wirtschaftlicher Betrachtungsweise belasten und er an sich der hiefür Zahlungspflichtige ist. Hingegen bilden alle jene baren Auslagen (Spesen) des Verteidigers (hier: Fahrtkosten), die nach den AHR gesondert oder durch Inanspruchnahme des einfachen oder doppelten Einheitssatzes (§ 23 RATG) in die Kostennote einzusetzen sind, einen Teil des Honoraranspruches des Verteidigers und können daher nur im Rahmen des Pauschalbeitrages abgegolten werden.« Gerechnet in `barauslageErsatzfaehig` (vorgeschossene Aktenabschriften zählen, die Spesen des Verteidigers nur im Pauschalbeitrag).
* **OLG Linz RL0000132** (`ECLI:AT:OLG0459:2013:RL0000132`, 9Bs59/13k; 2013-04-12; Norm StPO § 393a): »Der mit dem persönlichen Erscheinen des Angeklagten vor Gericht verbundene Aufwand ist vom strafprozessualen Kostenbegriff nicht umfasst und generell nicht ersatzfähig. Der Freigesprochene hat nach § 393a StPO keinen Anspruch gegen den Bund auf Ersatz seiner Fahrtkosten als bare Auslagen für die Anreise zur Hauptverhandlung.« Gerechnet in `barauslageErsatzfaehig` (Fahrtkosten des Angeklagten zur Hauptverhandlung nicht ersatzfähig).
* **OLG Linz RL0000127** (`ECLI:AT:OLG0459:2012:RL0000127`, 8Bs107/12k; 2012-10-23; Norm StPO § 393a): »Kein Ersatz der mit der Einholung eines Privatgutachtens, welches sowohl bei der Befragung des (Gerichts‑)Sachverständigen dienlich war als auch in die Urteilsbegründung Eingang fand, verbundenen Kosten, wenn bei diesem eine Befundaufnahme im Vordergrund stand, welche, über entsprechenden Antrag, auch vom (Gerichts‑)Sachverständigen hätte durchgeführt werden können.« Gerechnet in `barauslageErsatzfaehig` (Privatgutachten, Befundaufnahme im Vordergrund).
* **OLG Graz RG0000074** (`ECLI:AT:OLG0639:2011:RG0000074`, 8Bs480/11s; 2011-12-07; Norm StPO § 393a): »Der Ersatz der Kosten eines Privatgutachtens im Rahmen des Barauslagenersatzes nach § 393a StPO kommt dann nicht in Betracht, wenn der später Freigesprochene in der Hauptverhandlung keinen entsprechenden Beweisantrag auf Einholung eines gerichtlichen Sachverständigengutachtens gestellt hat« Gerechnet in `barauslageErsatzfaehig` (Privatgutachten nur bei Beweisantrag auf ein gerichtliches Gutachten).
* **OGH RS0101435** (`ECLI:AT:OGH0002:1994:RS0101435`, 12Os16/94 (12Os17/94); 11Os126/98 (11Os127/98); 1998-11-03; zu § 393a): »Ein in einem ausgeschiedenen Verfahren ergangener Freispruch begründet einen Kostenersatzanspruch nach § 393 a Abs 1 StPO nur dann, wenn auch die übrige Anklage durch Freispruch erledigt ist.« Gerechnet in `anspruchBeiAusgeschiedenemVerfahren` (Freispruch im ausgeschiedenen Verfahren), mit Brücke zu `StPO.VorbereitungHauptverhandlung` (RS0111320: Einstellung nach § 227 Abs 1).
* **OGH RS0111320** (`ECLI:AT:OGH0002:1998:RS0111320`, 11Os126/98 (11Os127/98); 1998-11-03; zu § 393a): »In einem nach § 57 StPO getrennt geführten Verfahren steht dem ehemaligen Beschuldigten nach Einstellung gemäß § 227 Abs 1 StPO (hier aus dem Grund des § 34 Abs 2 StPO) nur dann ein Anspruch auf Kostenersatz nach § 393a StPO zu, wenn das konnexe Verfahren nicht mit einem Schuldspruch geendet hat.« Gerechnet in `StPO.VorbereitungHauptverhandlung.kostenersatzNach393a`; hier nur als Brücke `bruecke_ausgeschiedenes_verfahren`.
* **OGH RS0133372** (`ECLI:AT:OGH0002:2020:RS0133372`, 14Os91/20v; 2020-11-11; zu § 393a): »Art 6 Abs 3 lit c MRK gewährt keinen Anspruch auf (vollen) Ersatz der von einem (rechtskräftig) Freigesprochenen aufgewendeten Verteidigerkosten.« Abgebildet im Satz `beitrag393a_nie_ueber_hoechstmass` (kein Anspruch auf vollen Ersatz: der Beitrag kennt nur Höchstbeträge).
* **OGH RS0133374** (`ECLI:AT:OGH0002:2020:RS0133374`, 14Os91/20v; 2020-11-11; zu § 393a): »Nach Gesetzeslage (§ 393a StPO) und ständiger Rechtsprechung existiert kein durchsetzbarer Anspruch auf (vollen) Ersatz der von einem (rechtskräftig) Freigesprochenen aufgewendeten Verteidigerkosten. Der im Einklang mit dieser Rechtslage stehende Zuspruch eines geringeren als des begehrten Beitrags zu Verteidigerkosten stellt daher keinen Eingriff in eine Forderung (hier: einen Ersatzanspruch gegen den Bund), auf deren Bestehen der Antragsteller legitimerweise hätte vertrauen können, und damit auch keine Verletzung von Art 1 des 1. ZPMRK dar.« Abgebildet im Satz `beitrag393a_nie_ueber_hoechstmass` (derselbe Gedanke zu Art 1 des 1. ZPMRK).

Gelesen und nicht übernommen:
* **§ 393a:** RS0131467 (OGH, 2017; das Beschwerdegericht verletzt § 62a Abs 6 VfGG, wenn es in Kenntnis einer Normanfechtung vor der Entscheidung des Verfassungsgerichtshofs der Beschwerde nicht Folge gibt: Verfahrensrecht des Verfassungsgerichtshofs, kein Rechenschritt des § 393a), RG0000126 (OLG Graz, 2016; keine Antragstellung nach Art 89 Abs 2 B-VG, der Verfassungsgerichtshof habe den Pauschalbeitrag nicht als verfassungswidrig qualifiziert: Verfassungsrecht, Auslegungsfrage ohne Rechenregel).

## Spannungen

### § 393a Abs 1 Satz 2: ‚vom Angeklagten bestrittene bare Auslagen‘ (Wortlaut) gegen vom Verteidiger vorgeschossene Auslagen (Rechtssatz)
**Art:** Ergänzung

**Wortlaut:** § 393a Abs 1 Satz 2: „Der Beitrag umfasst die nötig gewesenen und vom Angeklagten bestrittenen baren Auslagen und außer im Fall des § 61 Abs. 2 auch einen Beitrag zu den Kosten des Verteidigers, dessen sich der Angeklagte bedient.“

**Rechtsprechung:** OGH RS0101439 (`ECLI:AT:OGH0002:1985:RS0101439`): »Zum Begriff der vom Angeklagten wirklich bestrittenen baren Auslagen: Auch zunächst vom Verteidiger vorgeschossene Barauslagen (hier: für Aktenabschriften) gelten als vom Angeklagten im Rahmen seiner Verteidigung bestritten, wenn sie den Angeklagten bei wirtschaftlicher Betrachtungsweise belasten und er an sich der hiefür Zahlungspflichtige ist.« (zur Fassung vor der Strafprozessreform 2008, in der die Bestimmung ebenfalls von „wirklich bestrittenen“ baren Auslagen sprach; Altersvermerk)

**Modell:** Der Text verlangt Auslagen, die der Angeklagte bestritten hat; der Rechtssatz zählt auch vorgeschossene Auslagen des Verteidigers dazu, wenn sie den Angeklagten wirtschaftlich belasten. Das Modell nimmt die wirtschaftliche Belastung als Wertung (Eingabe); sie ist hinreichend, nicht notwendig. Ebenso nimmt es die Aussage des Rechtssatzes auf, dass alle baren Auslagen des Verteidigers, die nach den Autonomen Honorar-Richtlinien oder durch den Einheitssatz abgegolten werden, Teil des Honorars sind und nur im Pauschalbeitrag abgegolten werden.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Nicht lediglich auf Grund einer Privatanklage‘ (Abs 1 Satz 1):** Der Text beschreibt, für wen der Anspruch gegen den Bund besteht; für einen Angeklagten, der lediglich auf Grund einer Privatanklage oder der Anklage eines Privatbeteiligten angeklagt ist, sagt § 393a nichts (`nichtGeregelt`, kein Ausschluss); das Modell schließt nicht aus.
* **‚Soweit‘ (Abs 3 Satz 1):** Der Ausschluss gilt nur insoweit; das Modell trägt nur, ob er überhaupt eingreift, nicht den Teilbetrag.
* **‚Bei sonstigem Ausschluss‘ (Abs 4):** Ob § 84 Abs 1 Z 5 das Ende verschiebt, sagt der Text nicht; das Ergebnis führt beide Enden.
* **‚Längere Dauer der Hauptverhandlung (§ 221 Abs 4)‘ (Abs 2 Schlussteil):** Der Verweis nennt keine Zahl der Tage; das Modell führt das Merkmal als Wertung (Eingabe).

## Befunde

* **Anspruch (`anspruch393a_beispiele`):** Freispruch und die genannten Einstellungen mit Antrag ergeben den Anspruch; ohne Antrag oder bei Schuldspruch nicht; bei Privatanklage sagt § 393a nichts.
* **Höhe (`hoechstmass393a_beispiele`):** Grundbeträge 30 000, 13 000 und 5 000 Euro beidseitig, die Hälfte mehr bei längerer Hauptverhandlung (45 000, 19 500, 7 500 Euro), das Doppelte bei extremem Umfang (60 000, 26 000, 10 000 Euro); eine Erhöhung nur, wenn die Wertung `ja` ist.
* **Ausschluss (`ausschluss393a_beispiele`):** Vorsatz, Zurechnungsunfähigkeit, Zurücknahme der Ermächtigung und späterer Wegfall der Strafbarkeit schließen aus; fehlt jeder Grund, bleibt der Anspruch, wie ihn die Grundlage bestimmt.
* **Frist (`frist393a_beispiele`):** Drei Jahre nach Verständigung, bei sonstigem Ausschluss.
* **Auslagen (`auslagen393a_beispiele`):** Vorgeschossene Aktenabschriften zählen bei wirtschaftlicher Belastung; Spesen des Verteidigers und Fahrtkosten des Angeklagten nie; Privatgutachten nur bei gestelltem Beweisantrag.

**Annahmen:** Alle Wertungen und Tatsachen sind Eingaben (Voreinstellung nur ‚offen‘). Beträge sind Cent.

## Mutationstest

Endstand (`tools/mutiere.py`, `-j 2`, 21. Dezember 2026, Lauf nach den Änderungen aus dem ersten Lauf): 35 Mutanten, 30 gültig, 28 getötet, 2 überlebt, 5 ungültig. Die 2 Überlebenden sind gleichwertig: In `ersatzanspruch` sind Operanden von `Wertung.oder` vertauscht (kommutativ und assoziativ). Sätze ohne brechenden Mutanten: `verfahrenshilfeverteidiger_kein_verteidigerbeitrag` (beweist eine Eigenschaft von `StPO.BeitragKostenVerteidigung.umfasst`, einer Definition eines anderen Moduls; kein Mutant dieser Datei erreicht sie), `bruecke_ausgeschiedenes_verfahren` und `frist393a_beispiele` (von Hand gebrochen: `vonWertungHinreichend` statt `vonWertungNotwendig`; verspätet nur `nichtGeregelt`). Definitionen ohne Killer: keine. Definitionen ohne gültigen Mutanten: `anspruchBeiAusgeschiedenemVerfahren`, `erhoehungMoeglich`, `sicheresHoechstmass`, `antragRechtzeitig`.

## Nicht modelliert

* @nicht-modelliert p393a/abs5: Verweisung auf § 196a Abs 5 (aufschiebende Wirkung der rechtzeitig eingebrachten Beschwerde gegen den Beschluss über den Antrag) und Abs 6 (Vorbehalt weitergehender Rechte nach der StPO, dem Amtshaftungsgesetz und dem Strafrechtlichen Entschädigungsgesetz 2005); die Regel ist in `StPO.BeitragKostenVerteidigung.aufschiebendeWirkungDerBeschwerde` gerechnet, der Vorbehalt ordnet keine eigene Rechtsfolge an, ohne Rechenregel.

Alle übrigen Stellen sind einer Definition oder einem Satz zugeordnet (`@key`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 393a StPO, OGH RS0101439, RS0101435, RS0133372, RS0133374, OLG RL0000132, RL0000127, RG0000074 | `anspruch393a_beispiele`, `hoechstmass393a_beispiele`, `ausschluss393a_beispiele`, `frist393a_beispiele`, `auslagen393a_beispiele`, `beitrag393a_nie_ueber_hoechstmass`, `bruecke_hoechstmass_wie_196a`

namespace AustrianLawLean.StPO.BeitragKostenAngeklagter

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (argKalender Fristkalender Ende)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.StPO.SachlicheZustaendigkeit (Hauptverfahrensgericht)
open AustrianLawLean.StPO.BeitragKostenVerteidigung (Hoechstmass hoechstmassCent antragsfristEnde)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## Abs 1: Anspruch -/

/-- Wie das Hauptverfahren gegen den Angeklagten endet, soweit es für § 393a Abs 1 Satz 1 zählt. -/
inductive Beendigung393a where
  /-- Der Angeklagte wird freigesprochen. -/
  | freispruch
  /-- Einstellung nach § 215 Abs 2. -/
  | einstellung215Abs2
  /-- Einstellung nach § 227. -/
  | einstellung227
  /-- Einstellung nach § 451 Abs 2. -/
  | einstellung451Abs2
  /-- Einstellung nach § 485 Abs 1 Z 3. -/
  | einstellung485Abs1Z3
  /-- Einstellung nach einer Wiederaufnahme (§ 353, § 362) oder Erneuerung (§ 363a). -/
  | einstellungNachWiederaufnahmeOderErneuerung
  /-- Schuldspruch. -/
  | schuldspruch
  /-- Eine andere Beendigung. -/
  | andere
  deriving DecidableEq, Repr

/-- Ob die Beendigung zu den in § 393a Abs 1 Satz 1 genannten zählt. -/
def Beendigung393a.genannt : Beendigung393a → Bool
  | .freispruch | .einstellung215Abs2 | .einstellung227 | .einstellung451Abs2 | .einstellung485Abs1Z3 | .einstellungNachWiederaufnahmeOderErneuerung => true
  | .schuldspruch | .andere => false

/-- § 393a Abs 1 Satz 1: Wird ein nicht lediglich auf Grund einer Privatanklage oder der Anklage eines Privatbeteiligten Angeklagter freigesprochen oder das Verfahren nach einer der genannten Bestimmungen eingestellt, hat ihm der Bund auf Antrag einen Beitrag zu den Kosten der Verteidigung zu leisten (hinreichend: Freispruch oder genannte Einstellung, Antrag, nicht lediglich Privatanklage ergeben `besteht`; sonst `nichtGeregelt`).
    * @key p393a/abs1/satz1 -/
def anspruch (b : Beendigung393a) (lediglichAufGrundPrivatanklage antragGestellt : Bool) : Ausgang :=
  if b.genannt && !lediglichAufGrundPrivatanklage && antragGestellt then .besteht else .nichtGeregelt

/-- Rechtsprechung (RS0101435) zu § 393a Abs 1: Ein in einem ausgeschiedenen Verfahren ergangener Freispruch begründet einen Kostenersatzanspruch nur dann, wenn auch die übrige Anklage durch Freispruch erledigt ist (notwendige Bedingung: fehlt sie, `ausgeschlossen`; ist sie erfüllt, folgt der Anspruch daraus allein nicht, `nichtGeregelt`).
    * Rechtsprechung zu § 393a. -/
def anspruchBeiAusgeschiedenemVerfahren (uebrigeAnklageDurchFreispruchErledigt : Wertung) : Ausgang :=
  vonWertungNotwendig uebrigeAnklageDurchFreispruchErledigt

/-- Die Bar-Auslagen, über die die Rechtsprechung zu § 393a Abs 1 Satz 2 entscheidet. -/
inductive Auslage where
  /-- Vom Verteidiger vorgeschossene Aktenabschriften (RS0101439). -/
  | aktenabschriftenVomVerteidigerVorgeschossen
  /-- Spesen des Verteidigers (zum Beispiel Fahrtkosten), die nach den Autonomen Honorar-Richtlinien gesondert oder durch den Einheitssatz abgegolten werden (RS0101439). -/
  | spesenDesVerteidigers
  /-- Fahrtkosten des Angeklagten zur Hauptverhandlung (RL0000132). -/
  | fahrtkostenDesAngeklagten
  /-- Kosten eines Privatgutachtens (RL0000127, RG0000074). -/
  | privatgutachten
  deriving DecidableEq, Repr

/-- § 393a Abs 1 Satz 2 mit RS0101439, RL0000132, RL0000127, RG0000074: Vom Verteidiger vorgeschossene Aktenabschriften gelten als vom Angeklagten bestritten, wenn sie ihn bei wirtschaftlicher Betrachtung belasten und er der Zahlungspflichtige ist (hinreichend). Spesen des Verteidigers, die nach den Honorar-Richtlinien in die Kostennote gehören, sind Teil des Honorars und werden nur im Pauschalbeitrag abgegolten (`ausgeschlossen` als gesonderte Barauslage). Der mit dem persönlichen Erscheinen des Angeklagten verbundene Aufwand (Fahrtkosten) ist vom strafprozessualen Kostenbegriff nicht umfasst (`ausgeschlossen`). Die Kosten eines Privatgutachtens sind nicht zu ersetzen, wenn der später Freigesprochene in der Hauptverhandlung keinen Beweisantrag auf Einholung eines gerichtlichen Gutachtens gestellt hat (`ausgeschlossen`) und wenn beim Privatgutachten eine Befundaufnahme im Vordergrund stand, die über Antrag auch der gerichtliche Sachverständige hätte durchführen können (Wertung `ja`: `ausgeschlossen`); sonst sagt der Satz nichts. Altersvermerk: RS0101439 stammt von 1985 und zitiert die Fassung vor der Strafprozessreform 2008; die Aussage zu den baren Auslagen bleibt für die heutige Fassung, die dieselbe Wendung verwendet, einschlägig (Annahme).
    * @key p393a/abs1/satz2 -/
def barauslageErsatzfaehig (a : Auslage) (belastetWirtschaftlich : Wertung) (beweisantragAufGerichtsgutachtenGestellt : Bool) (befundaufnahmeImVordergrund : Wertung) : Ausgang :=
  match a with
  | .aktenabschriftenVomVerteidigerVorgeschossen => vonWertungHinreichend belastetWirtschaftlich
  | .spesenDesVerteidigers | .fahrtkostenDesAngeklagten => .ausgeschlossen
  | .privatgutachten =>
    if !beweisantragAufGerichtsgutachtenGestellt then .ausgeschlossen
    else match befundaufnahmeImVordergrund with
      | .ja => .ausgeschlossen
      | .nein => .nichtGeregelt
      | .offen => .offen

/-! ## Abs 2: Höhe -/

/-- § 393a Abs 2 Satz 2 und Z 1 bis 3: Der Beitrag darf im Verfahren vor dem Landesgericht als Schöffen- und Geschworenengericht 30 000 Euro, vor dem Einzelrichter des Landesgerichts 13 000 Euro und vor dem Bezirksgericht 5 000 Euro (in Cent) nicht übersteigen.
    * @key p393a/abs2/satz2
    * @key p393a/abs2/z1
    * @key p393a/abs2/z2
    * @key p393a/abs2/z3 -/
def grundHoechstbetragCent : Hauptverfahrensgericht → Nat
  | .geschworenengericht | .schoeffengericht => 3000000
  | .landesgerichtEinzelrichter => 1300000
  | .bezirksgericht => 500000

/-- Der Höchstbetrag mit Erhöhung: der Grundbetrag, die Hälfte mehr oder das Doppelte (§ 393a Abs 2 Schlussteil).
    * @key p393a/abs2/s1 -/
def hoechstbetragCent (g : Hauptverfahrensgericht) : Hoechstmass → Nat
  | .grundbetrag => grundHoechstbetragCent g
  | .eineinhalbfach => grundHoechstbetragCent g + grundHoechstbetragCent g / 2
  | .doppelt => 2 * grundHoechstbetragCent g

/-- § 393a Abs 2 Schlussteil: Im Fall längerer Dauer der Hauptverhandlung (§ 221 Abs 4) kann das jeweilige Höchstmaß um die Hälfte überschritten und im Fall extremen Umfangs des Verfahrens (§ 285 Abs 2) auf das Doppelte erhöht werden. Ermächtigung (`besteht`), wenn die Voraussetzung vorliegt; sonst `nichtGeregelt`; der Grundbetrag steht immer zu.
    * @key p393a/abs2/s1 -/
def erhoehungMoeglich (h : Hoechstmass) (laengereDauerDerHauptverhandlung extremerUmfang : Wertung) : Ausgang :=
  match h with
  | .grundbetrag => .besteht
  | .eineinhalbfach => vonWertungHinreichend laengereDauerDerHauptverhandlung
  | .doppelt => vonWertungHinreichend extremerUmfang

/-- Das Höchstmaß, das nach den Wertungen sicher gilt: das Doppelte bei feststehendem extremem Umfang, die Hälfte mehr bei feststehender längerer Dauer, sonst der Grundbetrag.
    * @key p393a/abs2/s1 -/
def sicheresHoechstmass (laengereDauerDerHauptverhandlung extremerUmfang : Wertung) : Hoechstmass :=
  if erhoehungMoeglich .doppelt laengereDauerDerHauptverhandlung extremerUmfang = .besteht then .doppelt
  else if erhoehungMoeglich .eineinhalbfach laengereDauerDerHauptverhandlung extremerUmfang = .besteht then .eineinhalbfach
  else .grundbetrag

/-- § 393a Abs 2 Satz 1: Der Beitrag ist unter Bedachtnahme auf den Umfang des Verfahrens, die Komplexität der Tat- und Rechtsfragen und das Ausmaß des notwendigen oder zweckmäßigen Einsatzes des Verteidigers festzusetzen (das Ergebnis dieser Bemessung ist die Eingabe in Cent) und darf das nach den Wertungen sichere Höchstmaß nicht übersteigen.
    * @key p393a/abs2/satz1 -/
def beitragFestgesetzt (g : Hauptverfahrensgericht) (bemessen : Nat) (laengereDauerDerHauptverhandlung extremerUmfang : Wertung) : Nat :=
  min bemessen (hoechstbetragCent g (sicheresHoechstmass laengereDauerDerHauptverhandlung extremerUmfang))

/-! ## Abs 3: Ausschluss -/

/-- § 393a Abs 3: Der Ersatzanspruch ist ausgeschlossen, soweit der Angeklagte den das Verfahren begründenden Verdacht vorsätzlich herbeigeführt hat (Wertung) oder das Verfahren lediglich deshalb beendet worden ist, weil der Angeklagte die Tat im Zustand der Zurechnungsunfähigkeit begangen hat oder weil die Ermächtigung zur Strafverfolgung in der Hauptverhandlung zurückgenommen worden ist (Satz 1); er steht auch nicht zu, wenn die Strafbarkeit der Tat aus Gründen entfällt, die erst nach Einbringung der Anklageschrift oder des Antrags auf Bestrafung eingetreten sind (Satz 2). Liegt keiner der Gründe vor, bleibt es bei der Grundlage; ist einer offen und keiner gegeben, bleibt das Ergebnis offen.
    * @key p393a/abs3/satz1
    * @key p393a/abs3/satz2 -/
def ersatzanspruch (grundlage : Ausgang) (vorsaetzlichHerbeigefuehrt : Wertung) (nurWegenZurechnungsunfaehigkeitBeendet nurWegenRuecknahmeDerErmaechtigungBeendet strafbarkeitEntfaelltNachAnklage : Bool) : Ausgang :=
  match Wertung.oder (Wertung.oder vorsaetzlichHerbeigefuehrt (Wertung.ofBool nurWegenZurechnungsunfaehigkeitBeendet))
      (Wertung.oder (Wertung.ofBool nurWegenRuecknahmeDerErmaechtigungBeendet) (Wertung.ofBool strafbarkeitEntfaelltNachAnklage)) with
  | .ja => .ausgeschlossen
  | .nein => grundlage
  | .offen => .offen

/-! ## Abs 4: Antragsfrist -/

/-- § 393a Abs 4: Der Antrag ist bei sonstigem Ausschluss innerhalb von drei Jahren nach Verständigung von der Entscheidung oder Verfügung zu stellen. Das Ende der Frist berechnet `StPO.BeitragKostenVerteidigung.antragsfristEnde` (drei Jahre nach der Verständigung, rechnerisch der Tag gleicher Zahl; ob § 84 Abs 1 Z 5 das Ende verschiebt, sagt der Text nicht, das Ergebnis führt beide Enden). Notwendige Bedingung: Verspätet ist `ausgeschlossen`; rechtzeitig ist `nichtGeregelt` (die Frist allein begründet den Anspruch nicht); wurde nicht verständigt, beginnt sie nicht (`nichtGeregelt`).
    * @key p393a/abs4 -/
def antragRechtzeitig (k : Fristkalender) (verstaendigung : Option { d : Datum // d.gueltig = true }) (heute : Tag) : Ausgang :=
  match verstaendigung with
  | none => .nichtGeregelt
  | some v =>
    match (antragsfristEnde k v).rechtzeitig heute with
    | .nein => .ausgeschlossen
    | .offen => .offen
    | .ja => .nichtGeregelt

/-! ## Sätze -/

/-- Der festgesetzte Beitrag übersteigt in keinem Fall den Höchstbetrag mit Erhöhung (kein Anspruch auf vollen Ersatz, RS0133372, RS0133374), für jedes Gericht, jede Bemessung und jede Eingabe der Wertungen. -/
theorem beitrag393a_nie_ueber_hoechstmass (g : Hauptverfahrensgericht) (b : Nat) (w1 w2 : Wertung) :
    beitragFestgesetzt g b w1 w2 ≤ hoechstbetragCent g .doppelt ∧ beitragFestgesetzt g b w1 w2 ≤ b := by
  have h : ∀ h : Hoechstmass, hoechstbetragCent g h ≤ hoechstbetragCent g .doppelt := by
    intro h; cases g <;> cases h <;> decide
  unfold beitragFestgesetzt
  exact ⟨Nat.le_trans (Nat.min_le_right _ _) (h _), Nat.min_le_left _ _⟩

/-- Ein Beitrag über dem Grundbetrag setzt voraus, dass die Erhöhung um die Hälfte oder auf das Doppelte möglich ist (Schlussteil von Abs 2), für jedes Gericht. -/
theorem beitrag393a_ueber_grundbetrag_nur_mit_erhoehung (g : Hauptverfahrensgericht) (b : Nat) (w1 w2 : Wertung)
    (h : grundHoechstbetragCent g < beitragFestgesetzt g b w1 w2) :
    erhoehungMoeglich .eineinhalbfach w1 w2 = .besteht ∨ erhoehungMoeglich .doppelt w1 w2 = .besteht := by
  unfold beitragFestgesetzt sicheresHoechstmass at h
  split at h
  · right; assumption
  · split at h
    · left; assumption
    · exfalso
      have := Nat.min_le_right b (hoechstbetragCent g .grundbetrag)
      simp [hoechstbetragCent] at this h
      omega

/-- Ein Verfahrenshilfeverteidiger (§ 61 Abs 2) begründet keinen Beitrag zu den Kosten des Verteidigers (Abs 1 Satz 2 „außer im Fall des § 61 Abs 2“), für jede Eingabe: Der Aufbau ist derselbe wie in § 196a Abs 1 Satz 2.
    * @key p393a/abs1/satz2 -/
theorem verfahrenshilfeverteidiger_kein_verteidigerbeitrag (w : Wertung) (v : Bool) :
    AustrianLawLean.StPO.BeitragKostenVerteidigung.umfasst .verteidigerkosten w v true = .ausgeschlossen := rfl

/-- Brücke zu `StPO.BeitragKostenVerteidigung`: Die Höchstbeträge von § 393a Abs 2 und § 196a Abs 1 Satz 4 und Abs 2 haben dasselbe Verhältnis der Erhöhung (die Hälfte mehr, das Doppelte), für jedes Gericht und jedes Höchstmaß. -/
theorem bruecke_hoechstmass_wie_196a (g : Hauptverfahrensgericht) (h : Hoechstmass) :
    hoechstbetragCent g h * 600000 = grundHoechstbetragCent g * hoechstmassCent h := by
  cases g <;> cases h <;> decide

/-- Brücke zu `StPO.BeitragKostenVerteidigung`: Ohne Zurechnungsunfähigkeit stimmt der Ausschluss des Ersatzanspruchs mit dem in § 196a Abs 3 überein (Vorsatz, Zurücknahme der Ermächtigung, späterer Wegfall der Strafbarkeit), für jede Grundlage und jede Eingabe. -/
theorem bruecke_ersatzanspruch_wie_196a (gr : Ausgang) (v : Wertung) (a b : Bool) :
    ersatzanspruch gr v false a b = AustrianLawLean.StPO.BeitragKostenVerteidigung.ersatzanspruch gr v a b := by
  unfold ersatzanspruch AustrianLawLean.StPO.BeitragKostenVerteidigung.ersatzanspruch
  cases v <;> cases a <;> cases b <;> simp [Wertung.oder, Wertung.ofBool]

/-- Die Zurechnungsunfähigkeit allein schließt den Anspruch aus (Abs 3 Satz 1), für jede Grundlage. -/
theorem zurechnungsunfaehigkeit_schliesst_aus (gr : Ausgang) (v : Wertung) (a b : Bool) :
    ersatzanspruch gr v true a b = .ausgeschlossen := by
  cases v <;> cases a <;> cases b <;> simp [ersatzanspruch, Wertung.oder, Wertung.ofBool]

/-- Brücke zu `StPO.VorbereitungHauptverhandlung`: Der Anspruch bei einem getrennt geführten Verfahren folgt für den Freispruch (RS0101435) und für die Einstellung nach § 227 Abs 1 (RS0111320) demselben Aufbau: notwendig ist, dass das übrige oder konnexe Verfahren nicht mit einem Schuldspruch endete; für jede Wertung. -/
theorem bruecke_ausgeschiedenes_verfahren (w : Wertung) :
    anspruchBeiAusgeschiedenemVerfahren w = AustrianLawLean.StPO.VorbereitungHauptverhandlung.kostenersatzNach393a true true w := by
  cases w <;> rfl

/-! ## Beispiele -/

/-- Beispiele zum Anspruch: Freispruch und jede genannte Einstellung mit Antrag ergeben `besteht`; ohne Antrag, bei Schuldspruch, bei anderer Beendigung oder bei Privatanklage `nichtGeregelt`; im ausgeschiedenen Verfahren nur bei Freispruch auch der übrigen Anklage. -/
theorem anspruch393a_beispiele :
    anspruch .freispruch false true = .besteht ∧ anspruch .einstellung215Abs2 false true = .besteht ∧ anspruch .einstellung227 false true = .besteht ∧
    anspruch .einstellung451Abs2 false true = .besteht ∧ anspruch .einstellung485Abs1Z3 false true = .besteht ∧ anspruch .einstellungNachWiederaufnahmeOderErneuerung false true = .besteht ∧
    anspruch .freispruch false false = .nichtGeregelt ∧ anspruch .schuldspruch false true = .nichtGeregelt ∧ anspruch .andere false true = .nichtGeregelt ∧
    anspruch .freispruch true true = .nichtGeregelt ∧
    anspruchBeiAusgeschiedenemVerfahren .nein = .ausgeschlossen ∧ anspruchBeiAusgeschiedenemVerfahren .ja = .nichtGeregelt ∧ anspruchBeiAusgeschiedenemVerfahren .offen = .offen := by
  decide

/-- Beispiele zur Höhe (Cent), beidseitig: Grundbeträge 3 000 000, 1 300 000, 500 000; die Hälfte mehr 4 500 000, 1 950 000, 750 000; das Doppelte 6 000 000, 2 600 000, 1 000 000; eine Erhöhung nur bei `ja`; ein Beitrag knapp über dem Grundbetrag wird gekappt, solange die Erhöhung nicht feststeht. -/
theorem hoechstmass393a_beispiele :
    grundHoechstbetragCent .geschworenengericht = 3000000 ∧ grundHoechstbetragCent .schoeffengericht = 3000000 ∧ grundHoechstbetragCent .landesgerichtEinzelrichter = 1300000 ∧ grundHoechstbetragCent .bezirksgericht = 500000 ∧
    hoechstbetragCent .schoeffengericht .eineinhalbfach = 4500000 ∧ hoechstbetragCent .landesgerichtEinzelrichter .eineinhalbfach = 1950000 ∧ hoechstbetragCent .bezirksgericht .eineinhalbfach = 750000 ∧
    hoechstbetragCent .schoeffengericht .doppelt = 6000000 ∧ hoechstbetragCent .landesgerichtEinzelrichter .doppelt = 2600000 ∧ hoechstbetragCent .bezirksgericht .doppelt = 1000000 ∧
    erhoehungMoeglich .eineinhalbfach .ja .nein = .besteht ∧ erhoehungMoeglich .eineinhalbfach .nein .ja = .nichtGeregelt ∧ erhoehungMoeglich .eineinhalbfach .offen .nein = .offen ∧
    erhoehungMoeglich .doppelt .nein .ja = .besteht ∧ erhoehungMoeglich .doppelt .ja .nein = .nichtGeregelt ∧ erhoehungMoeglich .grundbetrag .nein .nein = .besteht ∧
    beitragFestgesetzt .bezirksgericht 600000 .nein .nein = 500000 ∧ beitragFestgesetzt .bezirksgericht 500000 .nein .nein = 500000 ∧ beitragFestgesetzt .bezirksgericht 499999 .nein .nein = 499999 ∧
    beitragFestgesetzt .bezirksgericht 600000 .ja .nein = 600000 ∧ beitragFestgesetzt .bezirksgericht 800000 .ja .nein = 750000 ∧ beitragFestgesetzt .bezirksgericht 600000 .offen .nein = 500000 ∧
    beitragFestgesetzt .bezirksgericht 1100000 .nein .ja = 1000000 ∧ beitragFestgesetzt .landesgerichtEinzelrichter 2000000 .nein .ja = 2000000 := by
  decide

/-- Beispiele zum Ausschluss: Vorsatz, Zurechnungsunfähigkeit, Zurücknahme der Ermächtigung und späterer Wegfall der Strafbarkeit schließen aus; fehlt jeder Grund, bleibt die Grundlage; offener Vorsatz bei sonst keinem Grund bleibt offen; ein feststehender Grund schlägt offen. -/
theorem ausschluss393a_beispiele :
    ersatzanspruch .besteht .ja false false false = .ausgeschlossen ∧ ersatzanspruch .besteht .nein true false false = .ausgeschlossen ∧
    ersatzanspruch .besteht .nein false true false = .ausgeschlossen ∧ ersatzanspruch .besteht .nein false false true = .ausgeschlossen ∧
    ersatzanspruch .besteht .nein false false false = .besteht ∧ ersatzanspruch .nichtGeregelt .nein false false false = .nichtGeregelt ∧
    ersatzanspruch .besteht .offen false false false = .offen ∧ ersatzanspruch .besteht .offen true false false = .ausgeschlossen := by
  decide

/-- Beispiele zur Frist: Drei Jahre nach der Verständigung; ohne Verständigung beginnt sie nicht. Kalender `argKalender .offen`: Verständigung am Donnerstag, 10. Dezember 2026, Ende am Montag, 10. Dezember 2029 (Werktag, steht fest): am letzten Tag nichts geregelt (rechtzeitig), einen Tag später ausgeschlossen; Verständigung am Dienstag, 8. Dezember 2026: rechnerisches Ende Samstag, 8. Dezember 2029, nach Z 5 Montag, 10. Dezember 2029, dazwischen offen. -/
theorem frist393a_beispiele :
    antragRechtzeitig (argKalender .offen) (some ⟨⟨2026, 12, 10⟩, by decide⟩) (tagNr 2029 12 10) = .nichtGeregelt ∧
    antragRechtzeitig (argKalender .offen) (some ⟨⟨2026, 12, 10⟩, by decide⟩) (tagNr 2029 12 11) = .ausgeschlossen ∧
    antragRechtzeitig (argKalender .offen) (some ⟨⟨2026, 12, 8⟩, by decide⟩) (tagNr 2029 12 9) = .offen ∧
    antragRechtzeitig (argKalender .offen) none (tagNr 2040 1 1) = .nichtGeregelt := by
  decide +kernel

/-- Beispiele zu den Auslagen: Vorgeschossene Aktenabschriften zählen bei wirtschaftlicher Belastung (`ja`), sonst sagt der Satz nichts; Spesen und Fahrtkosten des Angeklagten nie; ein Privatgutachten ohne Beweisantrag nie, mit Beweisantrag nur dann nicht, wenn die Befundaufnahme im Vordergrund stand. -/
theorem auslagen393a_beispiele :
    barauslageErsatzfaehig .aktenabschriftenVomVerteidigerVorgeschossen .ja true .nein = .besteht ∧
    barauslageErsatzfaehig .aktenabschriftenVomVerteidigerVorgeschossen .nein true .nein = .nichtGeregelt ∧
    barauslageErsatzfaehig .aktenabschriftenVomVerteidigerVorgeschossen .offen true .nein = .offen ∧
    barauslageErsatzfaehig .spesenDesVerteidigers .ja true .nein = .ausgeschlossen ∧ barauslageErsatzfaehig .fahrtkostenDesAngeklagten .ja true .nein = .ausgeschlossen ∧
    barauslageErsatzfaehig .privatgutachten .ja false .nein = .ausgeschlossen ∧ barauslageErsatzfaehig .privatgutachten .nein true .ja = .ausgeschlossen ∧
    barauslageErsatzfaehig .privatgutachten .nein true .nein = .nichtGeregelt ∧ barauslageErsatzfaehig .privatgutachten .nein true .offen = .offen := by
  decide

end AustrianLawLean.StPO.BeitragKostenAngeklagter

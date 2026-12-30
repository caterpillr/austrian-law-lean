import AustrianLawLean.StPO.BeitragKostenVerteidigung
import AustrianLawLean.StPO.SachlicheZustaendigkeit
import AustrianLawLean.StPO.VorbereitungHauptverhandlung
import AustrianLawLean.StPO.Verfahrensstellen
import AustrianLawLean.StPO.Fristberechnung84
import AustrianLawLean.StPO.Nichtigkeitsgruende

/-!
# Beitrag zu den Kosten der Verteidigung im Hauptverfahren (§ 393a StPO)

Fassung: RIS, geltende Fassung vom 30. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 393a (`NOR40283411`).

Das Modul rechnet, **wann der freigesprochene oder sonst außer Verfolgung gesetzte Angeklagte einen Beitrag zu den Kosten seiner Verteidigung vom Bund erhält** (Abs 1 Satz 1: Freispruch oder Einstellung nach
§ 215 Abs 2, § 227, § 451 Abs 2, § 485 Abs 1 Z 3 oder nach Wiederaufnahme und Erneuerung; nicht, wenn der Angeklagte lediglich auf Grund einer Privatanklage angeklagt war, und nur auf Antrag),
**was der Beitrag umfasst** (Abs 1 Satz 2: nötig gewesene und bestrittene bare Auslagen und, außer beim Verfahrenshilfeverteidiger, ein Beitrag zu den Kosten des Verteidigers), **wie hoch er höchstens ist**
(Abs 2: 30 000, 13 000 und 5 000 Euro je nach Gericht, bei längerer Hauptverhandlung um die Hälfte, bei extremem Umfang auf das Doppelte), **wann der Anspruch ausgeschlossen ist** (Abs 3, in der seit 29. Dezember 2026 geltenden
Fassung ohne die Zurechnungsunfähigkeit, und davor) und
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
  * § 393a Abs 3 Satz 1: „Der Ersatzanspruch ist ausgeschlossen, soweit der Angeklagte den das Verfahren begründenden Verdacht vorsätzlich herbeigeführt hat oder das Verfahren lediglich deshalb beendet worden ist, weil die Ermächtigung zur Strafverfolgung in der Hauptverhandlung zurückgenommen worden ist.“

Frühere Fassung des Satzes 1 (bis zum Ablauf des 28. Dezember 2026): Zwischen ‚beendet worden ist‘ und ‚weil die Ermächtigung‘ stand zusätzlich die Wortfolge ‚weil der Angeklagte die Tat im Zustand der Zurechnungsunfähigkeit begangen hat oder‘.
Der VfGH hat sie mit Erkenntnis vom 10. Dezember 2026, G 188/2026-9, als verfassungswidrig aufgehoben; frühere Bestimmungen treten nicht wieder in Kraft (Kundmachung BGBl. I Nr. 121/2026, ausgegeben am 28. Dezember 2026; das Erkenntnis selbst ist nicht gelesen).
Die Aufhebung trat mit Ablauf des Tages der Kundmachung in Kraft (Art 140 Abs 5 B-VG). Auf vorher verwirklichte Tatbestände mit Ausnahme des Anlassfalles ist die alte Fassung weiter anzuwenden, sofern der VfGH nichts anderes ausspricht (Art 140 Abs 7 Satz 2 B-VG, `NOR40152548`);
der kundgemachte Spruch spricht nichts anderes aus.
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
* **OGH RS0101435** (`ECLI:AT:OGH0002:1994:RS0101435`, 12Os16/94 (12Os17/94); 11Os126/98 (11Os127/98); 1998-11-03; zu § 393a): »Ein in einem ausgeschiedenen Verfahren ergangener Freispruch begründet einen Kostenersatzanspruch nach § 393 a Abs 1 StPO nur dann, wenn auch die übrige Anklage durch Freispruch erledigt ist.« Gerechnet in `anspruchBeiAusgeschiedenemVerfahren` (Freispruch im ausgeschiedenen Verfahren), über `anspruchImGetrenntenVerfahren` mit der Sperre des Freispruchs im ausgeschiedenen Verfahren (Satz `ausgeschiedenes_verfahren_freispruch`; Altersvermerk: von 1994, zur Fassung vor der Strafprozessreform).
* **OGH RS0111320** (`ECLI:AT:OGH0002:1998:RS0111320`, 11Os126/98 (11Os127/98); 1998-11-03; zu § 393a): »In einem nach § 57 StPO getrennt geführten Verfahren steht dem ehemaligen Beschuldigten nach Einstellung gemäß § 227 Abs 1 StPO (hier aus dem Grund des § 34 Abs 2 StPO) nur dann ein Anspruch auf Kostenersatz nach § 393a StPO zu, wenn das konnexe Verfahren nicht mit einem Schuldspruch geendet hat.« Gerechnet in `StPO.VorbereitungHauptverhandlung.kostenersatzNach393a` und hier über `anspruchImGetrenntenVerfahren` (Einstellung nach § 227 ruft diese Funktion auf, Satz `bruecke_getrenntes_verfahren_227`; Altersvermerk: von 1998, zur Fassung vor der Strafprozessreform).
* **OGH RS0133372** (`ECLI:AT:OGH0002:2020:RS0133372`, 14Os91/20v; 2020-11-11; zu § 393a): »Art 6 Abs 3 lit c MRK gewährt keinen Anspruch auf (vollen) Ersatz der von einem (rechtskräftig) Freigesprochenen aufgewendeten Verteidigerkosten.« Abgebildet im Satz `beitrag393a_nie_ueber_hoechstmass` (kein Anspruch auf vollen Ersatz: der Beitrag kennt nur Höchstbeträge).
* **OGH RS0133374** (`ECLI:AT:OGH0002:2020:RS0133374`, 14Os91/20v; 2020-11-11; zu § 393a): »Nach Gesetzeslage (§ 393a StPO) und ständiger Rechtsprechung existiert kein durchsetzbarer Anspruch auf (vollen) Ersatz der von einem (rechtskräftig) Freigesprochenen aufgewendeten Verteidigerkosten. Der im Einklang mit dieser Rechtslage stehende Zuspruch eines geringeren als des begehrten Beitrags zu Verteidigerkosten stellt daher keinen Eingriff in eine Forderung (hier: einen Ersatzanspruch gegen den Bund), auf deren Bestehen der Antragsteller legitimerweise hätte vertrauen können, und damit auch keine Verletzung von Art 1 des 1. ZPMRK dar.« Abgebildet im Satz `beitrag393a_nie_ueber_hoechstmass` (derselbe Gedanke zu Art 1 des 1. ZPMRK).

Gelesen und nicht übernommen:
* **§ 393a:** RS0131467 (OGH, 2017; das Beschwerdegericht verletzt § 62a Abs 6 VfGG, wenn es in Kenntnis einer Normanfechtung vor der Entscheidung des Verfassungsgerichtshofs der Beschwerde nicht Folge gibt: Verfahrensrecht des Verfassungsgerichtshofs, kein Rechenschritt des § 393a), RG0000126 (OLG Graz, 2016; keine Antragstellung nach Art 89 Abs 2 B-VG, der Verfassungsgerichtshof habe den Pauschalbeitrag nicht als verfassungswidrig qualifiziert: Verfassungsrecht, Auslegungsfrage ohne Rechenregel).

## Spannungen

**Offen (keine Spannung):** Welches Ereignis bei § 393a der „verwirklichte Tatbestand“ im Sinn des Art 140 Abs 7 B-VG ist (Freispruch, Antrag oder Entscheidung über den Antrag), sagt der Text nicht; das Modell führt es als Eingabe (Wertung `vorDerAufhebungVerwirklicht`).

### § 393a Abs 1 Satz 2: ‚vom Angeklagten bestrittene bare Auslagen‘ (Wortlaut) gegen vom Verteidiger vorgeschossene Auslagen (Rechtssatz)
**Art:** Ergänzung

**Wortlaut:** § 393a Abs 1 Satz 2: „Der Beitrag umfasst die nötig gewesenen und vom Angeklagten bestrittenen baren Auslagen und außer im Fall des § 61 Abs. 2 auch einen Beitrag zu den Kosten des Verteidigers, dessen sich der Angeklagte bedient.“

**Rechtsprechung:** OGH RS0101439 (`ECLI:AT:OGH0002:1985:RS0101439`): »Zum Begriff der vom Angeklagten wirklich bestrittenen baren Auslagen: Auch zunächst vom Verteidiger vorgeschossene Barauslagen (hier: für Aktenabschriften) gelten als vom Angeklagten im Rahmen seiner Verteidigung bestritten, wenn sie den Angeklagten bei wirtschaftlicher Betrachtungsweise belasten und er an sich der hiefür Zahlungspflichtige ist.« (zur Fassung vor der Strafprozessreform 2008, in der die Bestimmung ebenfalls von „wirklich bestrittenen“ baren Auslagen sprach; Altersvermerk)

**Modell:** Der Text verlangt Auslagen, die der Angeklagte bestritten hat; der Rechtssatz zählt auch vorgeschossene Auslagen des Verteidigers dazu, wenn sie den Angeklagten wirtschaftlich belasten. Das Modell nimmt die wirtschaftliche Belastung als Wertung (Eingabe); sie ist hinreichend, nicht notwendig. Ebenso nimmt es die Aussage des Rechtssatzes auf, dass alle baren Auslagen des Verteidigers, die nach den Autonomen Honorar-Richtlinien oder durch den Einheitssatz abgegolten werden, Teil des Honorars sind und nur im Pauschalbeitrag abgegolten werden.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Nicht lediglich auf Grund einer Privatanklage‘ (Abs 1 Satz 1):** Der Text beschreibt, für wen der Anspruch gegen den Bund besteht; für einen Angeklagten, der lediglich auf Grund einer Privatanklage oder der Anklage eines Privatbeteiligten angeklagt ist, sagt § 393a nichts (nicht geregelt, kein Ausschluss); das Modell schließt nicht aus.
* **‚Nötig gewesene‘ und ‚Beitrag zu den Kosten des Verteidigers‘ (Abs 1 Satz 2):** Der Beitrag zu den Kosten des Verteidigers entfällt „im Fall des § 61 Abs. 2“ (Verfahrenshilfeverteidiger); das Modell trägt das als eigene Aussage (`verteidigerbeitragUmfasst`), dieselbe wie bei `BeitragKostenVerteidigung.umfasst` (§ 196a Abs 1 Satz 2) (Satz `bruecke_verteidigerbeitrag_wie_196a`).
* **‚Soweit‘ (Abs 3 Satz 1):** Der Ausschluss gilt nur insoweit; das Modell trägt nur, ob er überhaupt eingreift, nicht den Teilbetrag.
* **‚Bei sonstigem Ausschluss‘ (Abs 4):** Ob § 84 Abs 1 Z 5 das Ende verschiebt, sagt der Text nicht; das Ergebnis führt beide Enden.
* **‚Längere Dauer der Hauptverhandlung (§ 221 Abs 4)‘ (Abs 2 Schlussteil):** Der Verweis nennt keine Zahl der Tage; das Modell führt das Merkmal als Wertung (Eingabe).

## Befunde

* **Anspruch (`anspruch393a_beispiele`):** Freispruch und die genannten Einstellungen mit Antrag ergeben den Anspruch; ohne Antrag oder bei Schuldspruch nicht; bei Privatanklage sagt § 393a nichts.
* **Höhe (`hoechstmass393a_beispiele`):** Grundbeträge 30 000, 13 000 und 5 000 Euro beidseitig, die Hälfte mehr bei längerer Hauptverhandlung (45 000, 19 500, 7 500 Euro), das Doppelte bei extremem Umfang (60 000, 26 000, 10 000 Euro); eine Erhöhung nur, wenn die Wertung ‚ja‘ ist. Der festgesetzte Beitrag ist bei offenen Wertungen eine Spanne (`Beitragshoehe.offen`), sonst ein Betrag.
* **Ausschluss (`ausschluss393a_beispiele`):** Seit 29. Dezember 2026 schließen Vorsatz, Zurücknahme der Ermächtigung und späterer Wegfall der Strafbarkeit aus, die Zurechnungsunfähigkeit nicht mehr; davor verwirklichte Tatbestände außer dem Anlassfall behalten den früheren Grund; ist unklar, ob der Tatbestand davor liegt, bleibt das Ergebnis dort offen, wo die beiden Fassungen verschieden antworten.
* **Frist (`frist393a_beispiele`):** Drei Jahre nach Verständigung, bei sonstigem Ausschluss.
* **Getrenntes Verfahren (`anspruch393a_beispiele`):** Der Freispruch im ausgeschiedenen Verfahren begründet den Anspruch nur, wenn auch die übrige Anklage durch Freispruch erledigt ist; die Einstellung nach § 227 im getrennt geführten Verfahren nach RS0111320.
* **Auslagen (`auslagen393a_beispiele`):** Vorgeschossene Aktenabschriften zählen bei wirtschaftlicher Belastung; Spesen des Verteidigers und Fahrtkosten des Angeklagten nie; Privatgutachten nur bei gestelltem Beweisantrag.

**Annahmen:** Alle Wertungen und Tatsachen sind Eingaben (Voreinstellung nur ‚offen‘). Beträge sind Cent. Bei offener Wertung (längere Dauer, extremer Umfang) steht der Beitrag über dem sicheren Höchstmaß nicht fest: Das Ergebnis ist eine Spanne, kein gekappter Betrag.

## Mutationstest

Endstand (`tools/mutiere.py`, `-j 2`, 21. Dezember 2026, Lauf nach den Änderungen aus dem Review): 49 Mutanten, 42 gültig, 40 getötet, 2 überlebt, 7 ungültig. Die 2 Überlebenden sind gleichwertig: In `BeitragKostenAngeklagter.ersatzanspruch` sind Operanden von `Wertung.oder` vertauscht (kommutativ und assoziativ). Sätze ohne brechenden Mutanten: `getrenntes_verfahren_die_bedingungen_sind_verschieden` und `frist393a_beispiele`; von Hand gebrochen (der Freispruch im ausgeschiedenen Verfahren hängt von der Wertung zum konnexen Verfahren ab; eine verspätete oder rechtzeitige Antragstellung ergibt ‚besteht‘ statt ‚nicht geregelt‘), der Bau scheitert jeweils am Satz. Der Satz `verfahrenshilfeverteidiger_kein_verteidigerbeitrag` hängt jetzt an der eigenen Definition `verteidigerbeitragUmfasst` und ist gebrochen worden. Definitionen ohne Killer: keine. Definitionen ohne gültigen Mutanten: `anspruchBeiAusgeschiedenemVerfahren`, `BeitragKostenAngeklagter.erhoehungMoeglich`, `BeitragKostenAngeklagter.sicheresHoechstmass`, `moeglichesHoechstmass`, `BeitragKostenAngeklagter.antragRechtzeitig`.

Lauf vom 30. Dezember 2026 nach der Aufhebung in § 393a Abs 3 (`-j 1`): 19 Mutanten, 17 gültig, 15 getötet, 2 überlebt, gleichwertig (vertauschte Argumente in einem kommutativen Oder, in `ersatzanspruch` und im Aufruf aus `ersatzanspruchVorDerAufhebung`).

## Nicht modelliert

* @nicht-modelliert p393a/abs5: Verweisung auf § 196a Abs 5 (aufschiebende Wirkung der rechtzeitig eingebrachten Beschwerde gegen den Beschluss über den Antrag) und Abs 6 (Vorbehalt weitergehender Rechte nach der StPO, dem Amtshaftungsgesetz und dem Strafrechtlichen Entschädigungsgesetz 2005); die Regel ist in `StPO.BeitragKostenVerteidigung.aufschiebendeWirkungDerBeschwerde` gerechnet, der Vorbehalt ordnet keine eigene Rechtsfolge an, ohne Rechenregel.

Alle übrigen Stellen sind einer Definition oder einem Satz zugeordnet (`@key`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 393a StPO, OGH RS0101439, RS0101435, RS0133372, RS0133374, OLG RL0000132, RL0000127, RG0000074 | `anspruch393a_beispiele`, `hoechstmass393a_beispiele`, `ausschluss393a_beispiele`, `frist393a_beispiele`, `zurechnungsunfaehigkeit_unerheblich_nach_der_aufhebung`, `auslagen393a_beispiele`, `beitrag393a_nie_ueber_hoechstmass`, `beitrag393a_ueber_grundbetrag_nur_mit_erhoehung`, `bruecke_hoechstmass_wie_196a`, `bruecke_getrenntes_verfahren_227`, `ausgeschiedenes_verfahren_freispruch`, `bruecke_verteidigerbeitrag_wie_196a`, `verfahrenshilfeverteidiger_kein_verteidigerbeitrag`

namespace AustrianLawLean.StPO.BeitragKostenAngeklagter

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (argKalender Fristkalender Ende)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.StPO.SachlicheZustaendigkeit (Hauptverfahrensgericht)
open AustrianLawLean.StPO.BeitragKostenVerteidigung (Hoechstmass hoechstmassCent antragsfristEnde)
open AustrianLawLean.StPO.Nichtigkeitsgruende (geltendmachungMoeglich)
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

/-- Rechtsprechung (RS0101435, RS0111320) zu § 393a Abs 1 bei getrennt geführtem oder ausgeschiedenem Verfahren: Der Anspruch aus § 393a Abs 1 (`anspruch`) wird durch zwei verschiedene Sperren begrenzt, je nach Art der Beendigung. Ein Freispruch in einem ausgeschiedenen Verfahren begründet den Anspruch nur, wenn auch die übrige Anklage durch Freispruch erledigt ist (RS0101435, `anspruchBeiAusgeschiedenemVerfahren`). Die Einstellung nach § 227 Abs 1 in einem nach § 57 getrennt geführten Verfahren begründet ihn nur, wenn das konnexe Verfahren nicht mit einem Schuldspruch geendet hat (RS0111320, `StPO.VorbereitungHauptverhandlung.kostenersatzNach393a`). Die beiden Bedingungen sind nicht dieselbe (Freispruch der übrigen Anklage gegenüber ‚nicht mit Schuldspruch geendet‘, zum Beispiel durch Einstellung); jede wirkt nur bei ihrer Beendigung. Das Ergebnis verbindet die Sperre mit dem Anspruch: `ausgeschlossen`, wenn die einschlägige Sperre ausgeschlossen ist; im Übrigen wie `anspruch`.
    * Rechtsprechung zu § 393a. -/
def anspruchImGetrenntenVerfahren (b : Beendigung393a) (lediglichAufGrundPrivatanklage antragGestellt ausgeschiedenesVerfahren : Bool)
    (uebrigeAnklageDurchFreispruchErledigt : Wertung) (getrenntGefuehrtNach57 : Bool) (konnexesVerfahrenNichtMitSchuldspruchGeendet : Wertung) : Ausgang :=
  geltendmachungMoeglich
    (match b with
      | .freispruch => if ausgeschiedenesVerfahren then anspruchBeiAusgeschiedenemVerfahren uebrigeAnklageDurchFreispruchErledigt else .nichtGeregelt
      | .einstellung227 => AustrianLawLean.StPO.VorbereitungHauptverhandlung.kostenersatzNach393a getrenntGefuehrtNach57 true konnexesVerfahrenNichtMitSchuldspruchGeendet
      | _ => .nichtGeregelt)
    (anspruch b lediglichAufGrundPrivatanklage antragGestellt)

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

/-- § 393a Abs 1 Satz 2 (zweiter Teil): Der Beitrag umfasst außer im Fall des § 61 Abs 2 auch einen Beitrag zu den Kosten des Verteidigers, dessen sich der Angeklagte bedient: Ein Verfahrenshilfeverteidiger nach § 61 Abs 2 begründet ihn nicht (`ausgeschlossen`); sonst `besteht` er, wenn sich der Angeklagte eines Verteidigers bedient, andernfalls `nichtGeregelt`.
    * @key p393a/abs1/satz2 -/
def verteidigerbeitragUmfasst (verteidigerBeigezogen verteidigerNachParagraph61Abs2 : Bool) : Ausgang :=
  if verteidigerNachParagraph61Abs2 then .ausgeschlossen
  else if verteidigerBeigezogen then .besteht else .nichtGeregelt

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

/-- Das Höchstmaß, das auch dann gilt, wenn jede offene Wertung zugunsten der Erhöhung ausgeht: das Doppelte, wenn der extreme Umfang `ja` oder `offen` ist, sonst die Hälfte mehr, wenn die längere Dauer `ja` oder `offen` ist, sonst der Grundbetrag.
    * @key p393a/abs2/s1 -/
def moeglichesHoechstmass (laengereDauerDerHauptverhandlung extremerUmfang : Wertung) : Hoechstmass :=
  if erhoehungMoeglich .doppelt laengereDauerDerHauptverhandlung extremerUmfang ≠ .nichtGeregelt then .doppelt
  else if erhoehungMoeglich .eineinhalbfach laengereDauerDerHauptverhandlung extremerUmfang ≠ .nichtGeregelt then .eineinhalbfach
  else .grundbetrag

/-- Die Höhe des Beitrags nach § 393a Abs 2: Entweder steht der Betrag fest (`betrag`), oder er hängt an einer offenen Wertung (`offen`): Der bemessene Betrag liegt über dem sicheren Höchstmaß, aber das Höchstmaß ist offen; die Kappung liegt dann irgendwo zwischen dem sicheren und dem möglichen Höchstbetrag (beide in Cent). -/
inductive Beitragshoehe where
  | betrag (cent : Nat)
  | offen (sicherBis moeglichBis : Nat)
  deriving DecidableEq, Repr

/-- § 393a Abs 2 Satz 1: Der Beitrag ist unter Bedachtnahme auf den Umfang des Verfahrens, die Komplexität der Tat- und Rechtsfragen und das Ausmaß des notwendigen oder zweckmäßigen Einsatzes des Verteidigers festzusetzen (das Ergebnis dieser Bemessung ist die Eingabe in Cent) und darf das Höchstmaß nicht übersteigen. Liegt der bemessene Betrag unter dem sicheren Höchstmaß, ist er der Beitrag. Sonst ist der Beitrag der gekappte Betrag, wenn das Höchstmaß feststeht (sicheres und mögliches Höchstmaß fallen zusammen); hängt es an einer offenen Wertung (längere Dauer, extremer Umfang), steht der Beitrag nicht fest (`offen` mit der Spanne), kein gekappter Betrag.
    * @key p393a/abs2/satz1 -/
def beitragFestgesetzt (g : Hauptverfahrensgericht) (bemessen : Nat) (laengereDauerDerHauptverhandlung extremerUmfang : Wertung) : Beitragshoehe :=
  let sicher := hoechstbetragCent g (sicheresHoechstmass laengereDauerDerHauptverhandlung extremerUmfang)
  let moeglich := hoechstbetragCent g (moeglichesHoechstmass laengereDauerDerHauptverhandlung extremerUmfang)
  if bemessen ≤ sicher then .betrag bemessen
  else if sicher = moeglich then .betrag sicher
  else .offen sicher moeglich

/-! ## Abs 3: Ausschluss -/

/-- § 393a Abs 3 in der seit 29. Dezember 2026 geltenden Fassung: Der Ersatzanspruch ist ausgeschlossen, soweit der Angeklagte den das Verfahren begründenden Verdacht vorsätzlich herbeigeführt hat (Wertung) oder das Verfahren lediglich deshalb beendet worden ist, weil die Ermächtigung zur Strafverfolgung in der Hauptverhandlung zurückgenommen worden ist (Satz 1); er steht auch nicht zu, wenn die Strafbarkeit der Tat aus Gründen entfällt, die erst nach Einbringung der Anklageschrift oder des Antrags auf Bestrafung eingetreten sind (Satz 2). Liegt keiner der Gründe vor, bleibt es bei der Grundlage; ist einer offen und keiner gegeben, bleibt das Ergebnis offen.
    * @key p393a/abs3/satz1
    * @key p393a/abs3/satz2 -/
def ersatzanspruch (grundlage : Ausgang) (vorsaetzlichHerbeigefuehrt : Wertung) (nurWegenRuecknahmeDerErmaechtigungBeendet strafbarkeitEntfaelltNachAnklage : Bool) : Ausgang :=
  match Wertung.oder vorsaetzlichHerbeigefuehrt
      (Wertung.oder (Wertung.ofBool nurWegenRuecknahmeDerErmaechtigungBeendet) (Wertung.ofBool strafbarkeitEntfaelltNachAnklage)) with
  | .ja => .ausgeschlossen
  | .nein => grundlage
  | .offen => .offen

/-- § 393a Abs 3 in der bis zum Ablauf des 28. Dezember 2026 geltenden Fassung: wie `ersatzanspruch`, zusätzlich ist ausgeschlossen, wenn das Verfahren lediglich deshalb beendet worden ist, weil der Angeklagte die Tat im Zustand der Zurechnungsunfähigkeit begangen hat (vom VfGH aufgehoben, G 188/2026). -/
def ersatzanspruchVorDerAufhebung (grundlage : Ausgang) (vorsaetzlichHerbeigefuehrt : Wertung) (nurWegenZurechnungsunfaehigkeitBeendet nurWegenRuecknahmeDerErmaechtigungBeendet strafbarkeitEntfaelltNachAnklage : Bool) : Ausgang :=
  if nurWegenZurechnungsunfaehigkeitBeendet then .ausgeschlossen
  else ersatzanspruch grundlage vorsaetzlichHerbeigefuehrt nurWegenRuecknahmeDerErmaechtigungBeendet strafbarkeitEntfaelltNachAnklage

/-- Art 140 Abs 7 Satz 2 B-VG zu § 393a Abs 3: Im Anlassfall gilt die neue Fassung. Sonst gilt für vor der Aufhebung (vor dem 29. Dezember 2026) verwirklichte Tatbestände die alte Fassung (`ja`), für spätere die neue (`nein`). Ist unklar, ob der Tatbestand davor verwirklicht war (`offen`; welches Ereignis dafür zählt, sagt der Text nicht), ist das Ergebnis nur dann bestimmt, wenn beide Fassungen dasselbe sagen. -/
def ersatzanspruchNachZeit (anlassfall : Bool) (vorDerAufhebungVerwirklicht : Wertung) (grundlage : Ausgang) (vorsaetzlichHerbeigefuehrt : Wertung)
    (nurWegenZurechnungsunfaehigkeitBeendet nurWegenRuecknahmeDerErmaechtigungBeendet strafbarkeitEntfaelltNachAnklage : Bool) : Ausgang :=
  let neu := ersatzanspruch grundlage vorsaetzlichHerbeigefuehrt nurWegenRuecknahmeDerErmaechtigungBeendet strafbarkeitEntfaelltNachAnklage
  let alt := ersatzanspruchVorDerAufhebung grundlage vorsaetzlichHerbeigefuehrt nurWegenZurechnungsunfaehigkeitBeendet nurWegenRuecknahmeDerErmaechtigungBeendet strafbarkeitEntfaelltNachAnklage
  if anlassfall then neu
  else match vorDerAufhebungVerwirklicht with
    | .ja => alt
    | .nein => neu
    | .offen => if alt = neu then neu else .offen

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

/-- Ein feststehender Beitrag übersteigt in keinem Fall den Höchstbetrag mit Erhöhung und nie den bemessenen Betrag (kein Anspruch auf vollen Ersatz, RS0133372, RS0133374), für jedes Gericht, jede Bemessung und jede Eingabe der Wertungen; bei offenem Höchstmaß liegt die Spanne in diesem Rahmen. -/
theorem beitrag393a_nie_ueber_hoechstmass (g : Hauptverfahrensgericht) (b : Nat) (w1 w2 : Wertung) :
    (∀ n, beitragFestgesetzt g b w1 w2 = .betrag n → n ≤ hoechstbetragCent g .doppelt ∧ n ≤ b) ∧
    (∀ s m, beitragFestgesetzt g b w1 w2 = .offen s m → s ≤ m ∧ m ≤ hoechstbetragCent g .doppelt ∧ s < b) := by
  have h : ∀ h : Hoechstmass, hoechstbetragCent g h ≤ hoechstbetragCent g .doppelt := by
    intro h; cases g <;> cases h <;> decide
  have hsm : hoechstbetragCent g (sicheresHoechstmass w1 w2) ≤ hoechstbetragCent g (moeglichesHoechstmass w1 w2) := by
    cases w1 <;> cases w2 <;> cases g <;> decide
  unfold beitragFestgesetzt
  constructor
  · intro n hn
    simp only at hn
    split at hn
    · rename_i hc
      cases hn
      exact ⟨Nat.le_trans hc (h _), Nat.le_refl _⟩
    · split at hn
      · cases hn
        rename_i hc hd
        exact ⟨h _, by omega⟩
      · cases hn
  · intro sx m hm'
    simp only at hm'
    split at hm'
    · cases hm'
    · split at hm'
      · cases hm'
      · cases hm'
        rename_i hc hd
        exact ⟨hsm, h _, by omega⟩

/-- Ein feststehender Beitrag über dem Grundbetrag setzt voraus, dass die Erhöhung um die Hälfte oder auf das Doppelte möglich ist (Schlussteil von Abs 2), für jedes Gericht. -/
theorem beitrag393a_ueber_grundbetrag_nur_mit_erhoehung (g : Hauptverfahrensgericht) (b : Nat) (w1 w2 : Wertung) (n : Nat)
    (hn : beitragFestgesetzt g b w1 w2 = .betrag n) (h : grundHoechstbetragCent g < n) :
    erhoehungMoeglich .eineinhalbfach w1 w2 = .besteht ∨ erhoehungMoeglich .doppelt w1 w2 = .besteht := by
  unfold beitragFestgesetzt at hn
  simp only at hn
  have hs : n ≤ hoechstbetragCent g (sicheresHoechstmass w1 w2) := by
    split at hn
    · cases hn; assumption
    · split at hn
      · cases hn; exact Nat.le_refl _
      · cases hn
  unfold sicheresHoechstmass at hs
  split at hs
  · right; assumption
  · split at hs
    · left; assumption
    · exfalso
      simp [hoechstbetragCent] at hs
      omega

/-- Brücke zu `StPO.BeitragKostenVerteidigung`: Der Beitrag zu den Kosten des Verteidigers (Abs 1 Satz 2, „außer im Fall des § 61 Abs 2“) folgt demselben Aufbau wie in § 196a Abs 1 Satz 2: `verteidigerbeitragUmfasst` stimmt für jede Eingabe mit `StPO.BeitragKostenVerteidigung.umfasst` für die Verteidigerkosten überein (unabhängig von der Wertung der baren Auslagen). -/
theorem bruecke_verteidigerbeitrag_wie_196a (w : Wertung) (v n : Bool) :
    verteidigerbeitragUmfasst v n = AustrianLawLean.StPO.BeitragKostenVerteidigung.umfasst .verteidigerkosten w v n := by
  unfold verteidigerbeitragUmfasst AustrianLawLean.StPO.BeitragKostenVerteidigung.umfasst
  rfl

/-- Ein Verfahrenshilfeverteidiger nach § 61 Abs 2 begründet keinen Beitrag zu den Kosten des Verteidigers, für jede Eingabe (Abs 1 Satz 2). -/
theorem verfahrenshilfeverteidiger_kein_verteidigerbeitrag (v : Bool) : verteidigerbeitragUmfasst v true = .ausgeschlossen := by
  simp [verteidigerbeitragUmfasst]

/-- Brücke zu `StPO.BeitragKostenVerteidigung`: Die Höchstbeträge von § 393a Abs 2 und § 196a Abs 1 Satz 4 und Abs 2 haben dasselbe Verhältnis der Erhöhung (die Hälfte mehr, das Doppelte), für jedes Gericht und jedes Höchstmaß. -/
theorem bruecke_hoechstmass_wie_196a (g : Hauptverfahrensgericht) (h : Hoechstmass) :
    hoechstbetragCent g h * 600000 = grundHoechstbetragCent g * hoechstmassCent h := by
  cases g <;> cases h <;> decide

/-- Brücke zu `StPO.BeitragKostenVerteidigung`: Der Ausschluss des Ersatzanspruchs stimmt in der geltenden Fassung mit dem in § 196a Abs 3 überein (Vorsatz, Zurücknahme der Ermächtigung, späterer Wegfall der Strafbarkeit), für jede Grundlage und jede Eingabe. Die Zeitpunkte, nach denen der Wegfall zählt, sind verschieden (§ 393a: nach Einbringung der Anklage, § 196a: nach Beginn des Strafverfahrens); jede Seite nimmt ihr eigenes Merkmal als Eingabe. -/
theorem bruecke_ersatzanspruch_wie_196a (gr : Ausgang) (v : Wertung) (a b : Bool) :
    ersatzanspruch gr v a b = AustrianLawLean.StPO.BeitragKostenVerteidigung.ersatzanspruch gr v a b := by
  unfold ersatzanspruch AustrianLawLean.StPO.BeitragKostenVerteidigung.ersatzanspruch
  cases v <;> cases a <;> cases b <;> simp [Wertung.oder, Wertung.ofBool]

/-- Vor der Aufhebung schloss die Zurechnungsunfähigkeit allein den Anspruch aus (Abs 3 Satz 1 der früheren Fassung), für jede Grundlage. -/
theorem zurechnungsunfaehigkeit_schloss_vor_der_aufhebung_aus (gr : Ausgang) (v : Wertung) (a b : Bool) :
    ersatzanspruchVorDerAufhebung gr v true a b = .ausgeschlossen := by
  simp [ersatzanspruchVorDerAufhebung]

/-- Für Tatbestände ab dem 29. Dezember 2026 und im Anlassfall kommt es auf die Zurechnungsunfähigkeit nicht an, für jede Eingabe. -/
theorem zurechnungsunfaehigkeit_unerheblich_nach_der_aufhebung (w : Wertung) (gr : Ausgang) (v : Wertung) (z a b : Bool) :
    ersatzanspruchNachZeit false .nein gr v z a b = ersatzanspruch gr v a b ∧ ersatzanspruchNachZeit true w gr v z a b = ersatzanspruch gr v a b := by
  exact ⟨rfl, rfl⟩

/-- Brücke zu `StPO.VorbereitungHauptverhandlung`: Bei der Einstellung nach § 227 Abs 1 in einem getrennt geführten Verfahren ist der Anspruch `ausgeschlossen`, wenn das konnexe Verfahren mit einem Schuldspruch geendet hat (RS0111320: die Sperre kommt aus `StPO.VorbereitungHauptverhandlung.kostenersatzNach393a`), für jede Eingabe der übrigen Merkmale. -/
theorem bruecke_getrenntes_verfahren_227 (l a aus : Bool) (u : Wertung) :
    anspruchImGetrenntenVerfahren .einstellung227 l a aus u true .nein = .ausgeschlossen := by
  cases l <;> cases a <;> cases aus <;> cases u <;> decide

/-- Bei einem Freispruch in einem ausgeschiedenen Verfahren ist der Anspruch `ausgeschlossen`, wenn die übrige Anklage nicht durch Freispruch erledigt ist (RS0101435), für jede Eingabe der übrigen Merkmale. -/
theorem ausgeschiedenes_verfahren_freispruch (l a b : Bool) (k : Wertung) :
    anspruchImGetrenntenVerfahren .freispruch l a true .nein b k = .ausgeschlossen := by
  cases l <;> cases a <;> cases b <;> cases k <;> decide

/-- Die beiden Rechtssätze sind nicht dieselbe Bedingung und wirken je nur bei ihrer Beendigung: Beim Freispruch ändert die Bedingung der Einstellung (konnexes Verfahren mit Schuldspruch) nichts, bei der Einstellung nach § 227 die Bedingung des Freispruchs (übrige Anklage nicht freigesprochen) nichts; für jede Wertung. -/
theorem getrenntes_verfahren_die_bedingungen_sind_verschieden (u k : Wertung) :
    anspruchImGetrenntenVerfahren .freispruch false true true u true k = anspruchImGetrenntenVerfahren .freispruch false true true u false .ja ∧
    anspruchImGetrenntenVerfahren .einstellung227 false true true u true k = anspruchImGetrenntenVerfahren .einstellung227 false true false .ja true k := by
  cases u <;> cases k <;> decide

/-! ## Beispiele -/

/-- Beispiele zum Anspruch: Freispruch und jede genannte Einstellung mit Antrag ergeben `besteht`; ohne Antrag, bei Schuldspruch, bei anderer Beendigung oder bei Privatanklage `nichtGeregelt`; im ausgeschiedenen Verfahren nur bei Freispruch auch der übrigen Anklage. -/
theorem anspruch393a_beispiele :
    anspruch .freispruch false true = .besteht ∧ anspruch .einstellung215Abs2 false true = .besteht ∧ anspruch .einstellung227 false true = .besteht ∧
    anspruch .einstellung451Abs2 false true = .besteht ∧ anspruch .einstellung485Abs1Z3 false true = .besteht ∧ anspruch .einstellungNachWiederaufnahmeOderErneuerung false true = .besteht ∧
    anspruch .freispruch false false = .nichtGeregelt ∧ anspruch .schuldspruch false true = .nichtGeregelt ∧ anspruch .andere false true = .nichtGeregelt ∧
    anspruch .freispruch true true = .nichtGeregelt ∧
    anspruchBeiAusgeschiedenemVerfahren .nein = .ausgeschlossen ∧ anspruchBeiAusgeschiedenemVerfahren .ja = .nichtGeregelt ∧ anspruchBeiAusgeschiedenemVerfahren .offen = .offen ∧
    anspruchImGetrenntenVerfahren .freispruch false true true .nein false .ja = .ausgeschlossen ∧ anspruchImGetrenntenVerfahren .freispruch false true true .ja true .nein = .besteht ∧
    anspruchImGetrenntenVerfahren .freispruch false true true .offen false .ja = .offen ∧ anspruchImGetrenntenVerfahren .freispruch false true false .nein false .ja = .besteht ∧
    anspruchImGetrenntenVerfahren .einstellung227 false true false .nein true .nein = .ausgeschlossen ∧ anspruchImGetrenntenVerfahren .einstellung227 false true false .nein true .ja = .besteht ∧
    anspruchImGetrenntenVerfahren .einstellung227 false true false .nein false .nein = .besteht ∧ anspruchImGetrenntenVerfahren .einstellung227 false false false .nein true .ja = .nichtGeregelt ∧
    verteidigerbeitragUmfasst true false = .besteht ∧ verteidigerbeitragUmfasst true true = .ausgeschlossen ∧ verteidigerbeitragUmfasst false false = .nichtGeregelt := by
  decide

/-- Beispiele zur Höhe (Cent), beidseitig: Grundbeträge 3 000 000, 1 300 000, 500 000; die Hälfte mehr 4 500 000, 1 950 000, 750 000; das Doppelte 6 000 000, 2 600 000, 1 000 000; eine Erhöhung nur bei `ja`; ein Beitrag knapp über dem Grundbetrag wird gekappt, wenn feststeht, dass die Erhöhung nicht möglich ist, und bleibt offen (mit der Spanne), solange sie offen ist. -/
theorem hoechstmass393a_beispiele :
    grundHoechstbetragCent .geschworenengericht = 3000000 ∧ grundHoechstbetragCent .schoeffengericht = 3000000 ∧ grundHoechstbetragCent .landesgerichtEinzelrichter = 1300000 ∧ grundHoechstbetragCent .bezirksgericht = 500000 ∧
    hoechstbetragCent .schoeffengericht .eineinhalbfach = 4500000 ∧ hoechstbetragCent .landesgerichtEinzelrichter .eineinhalbfach = 1950000 ∧ hoechstbetragCent .bezirksgericht .eineinhalbfach = 750000 ∧
    hoechstbetragCent .schoeffengericht .doppelt = 6000000 ∧ hoechstbetragCent .landesgerichtEinzelrichter .doppelt = 2600000 ∧ hoechstbetragCent .bezirksgericht .doppelt = 1000000 ∧
    erhoehungMoeglich .eineinhalbfach .ja .nein = .besteht ∧ erhoehungMoeglich .eineinhalbfach .nein .ja = .nichtGeregelt ∧ erhoehungMoeglich .eineinhalbfach .offen .nein = .offen ∧
    erhoehungMoeglich .doppelt .nein .ja = .besteht ∧ erhoehungMoeglich .doppelt .ja .nein = .nichtGeregelt ∧ erhoehungMoeglich .grundbetrag .nein .nein = .besteht ∧
    beitragFestgesetzt .bezirksgericht 600000 .nein .nein = .betrag 500000 ∧ beitragFestgesetzt .bezirksgericht 500000 .nein .nein = .betrag 500000 ∧ beitragFestgesetzt .bezirksgericht 499999 .nein .nein = .betrag 499999 ∧
    beitragFestgesetzt .bezirksgericht 600000 .ja .nein = .betrag 600000 ∧ beitragFestgesetzt .bezirksgericht 800000 .ja .nein = .betrag 750000 ∧
    beitragFestgesetzt .bezirksgericht 600000 .offen .nein = .offen 500000 750000 ∧ beitragFestgesetzt .bezirksgericht 500000 .offen .nein = .betrag 500000 ∧
    beitragFestgesetzt .bezirksgericht 900000 .offen .nein = .offen 500000 750000 ∧ beitragFestgesetzt .bezirksgericht 1100000 .offen .offen = .offen 500000 1000000 ∧
    beitragFestgesetzt .bezirksgericht 1100000 .nein .ja = .betrag 1000000 ∧ beitragFestgesetzt .landesgerichtEinzelrichter 2000000 .nein .ja = .betrag 2000000 := by
  decide

/-- Beispiele zum Ausschluss: In der geltenden Fassung schließen Vorsatz, Zurücknahme der Ermächtigung und späterer Wegfall der Strafbarkeit aus; fehlt jeder Grund, bleibt die Grundlage; offener Vorsatz bei sonst keinem Grund bleibt offen; ein feststehender Grund schlägt offen. In der früheren Fassung schließt auch die Zurechnungsunfähigkeit aus; welche Fassung gilt, hängt am Zeitpunkt und am Anlassfall. -/
theorem ausschluss393a_beispiele :
    ersatzanspruch .besteht .ja false false = .ausgeschlossen ∧
    ersatzanspruch .besteht .nein true false = .ausgeschlossen ∧ ersatzanspruch .besteht .nein false true = .ausgeschlossen ∧
    ersatzanspruch .besteht .nein false false = .besteht ∧ ersatzanspruch .nichtGeregelt .nein false false = .nichtGeregelt ∧
    ersatzanspruch .besteht .offen false false = .offen ∧ ersatzanspruch .besteht .offen true false = .ausgeschlossen ∧
    ersatzanspruchVorDerAufhebung .besteht .nein true false false = .ausgeschlossen ∧ ersatzanspruchVorDerAufhebung .besteht .nein false false false = .besteht ∧
    ersatzanspruchNachZeit false .ja .besteht .nein true false false = .ausgeschlossen ∧ ersatzanspruchNachZeit false .nein .besteht .nein true false false = .besteht ∧
    ersatzanspruchNachZeit true .ja .besteht .nein true false false = .besteht ∧ ersatzanspruchNachZeit false .offen .besteht .nein true false false = .offen ∧
    ersatzanspruchNachZeit false .offen .besteht .nein false false false = .besteht ∧ ersatzanspruchNachZeit false .offen .besteht .ja true false false = .ausgeschlossen := by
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

import AustrianLawLean.StPO.ZeugenAussagepflichtBefreiung
import AustrianLawLean.StPO.VernehmungBeschuldigter
import AustrianLawLean.StPO.GerichtErmittlungsverfahren
import AustrianLawLean.StPO.OpferSchutzInformation
import AustrianLawLean.StPO.Protokollierung

/-!
# Kontradiktorische Vernehmung (§ 165 StPO)

Fassung: RIS, geltende Fassung vom 20. Dezember 2026, CC BY 4.0, StPO (Gesetzesnummer `10002326`): § 165 (`NOR40217880`).

Das Modul rechnet, **wann eine kontradiktorische Vernehmung zulässig ist und vom Gericht durchzuführen ist, wer sich beteiligen darf, wie die Beteiligung bei Schutzbedürftigen beschränkt wird (Videoübertragung, Sachverständiger, keine Begegnung), wann die Vernehmung in Abs 3 Art zwingend oder auf Antrag ist, welche Information vorab zu geben und zu protokollieren ist und wie Vollschrift, Verwahrung und Kopien geregelt sind**. Es bindet sich an `StPO.GerichtErmittlungsverfahren` (§ 104 Abs 1 Satz 1), `StPO.OpferSchutzInformation` (§ 66a), `StPO.ZeugenAussagepflichtBefreiung` (§ 156 Abs 1) und `StPO.VernehmungBeschuldigter` (§ 164).

Zitate:
* **§ 165 StPO:**
  * § 165 Abs 1: „Eine kontradiktorische Vernehmung sowie die Ton- oder Bildaufnahme einer solchen Vernehmung des Beschuldigten oder eines Zeugen ist zulässig, wenn zu besorgen ist, dass die Vernehmung in einer Hauptverhandlung aus tatsächlichen oder rechtlichen Gründen nicht möglich sein werde.“
  * § 165 Abs 2 Satz 1: „Die kontradiktorische Vernehmung hat das Gericht auf Antrag der Staatsanwaltschaft in sinngemäßer Anwendung der Bestimmungen der §§ 249 und 250 durchzuführen (§ 104).“
  * § 165 Abs 2 Satz 2: „Das Gericht hat der Staatsanwaltschaft, dem Beschuldigten, dem Opfer, dem Privatbeteiligten und deren Vertretern Gelegenheit zu geben, sich an der Vernehmung zu beteiligen und Fragen zu stellen.“
  * § 165 Abs 3 Satz 1: „Bei der Vernehmung eines besonders schutzbedürftigen Opfers (§ 66a) oder sonst eines Zeugen, auf den die in § 66a erwähnten Kriterien zutreffen, oder sonst im Interesse der Wahrheitsfindung ist auf Antrag der Staatsanwaltschaft oder von Amts wegen die Gelegenheit zur Beteiligung derart zu beschränken, dass die Beteiligten des Verfahrens (Abs. 2) und ihre Vertreter die Vernehmung unter Verwendung technischer Einrichtungen zur Wort- und Bildübertragung mitverfolgen und ihr Fragerecht ausüben können, ohne bei der Befragung anwesend zu sein.“
  * § 165 Abs 3 Satz 2: „Insbesondere beim Vorliegen besonderer Schutzbedürftigkeit kann ein Sachverständiger mit der Befragung beauftragt werden.“
  * § 165 Abs 3 Satz 3: „In jedem Fall ist dafür Sorge zu tragen, dass eine Begegnung des Zeugen mit dem Beschuldigten und anderen Verfahrensbeteiligten möglichst unterbleibt.“
  * § 165 Abs 4: „Einen minderjährigen Zeugen, der durch die dem Beschuldigten zur Last gelegte Straftat in seiner Geschlechtssphäre verletzt worden sein könnte, hat das Gericht in jedem Fall auf die in Abs. 3 beschriebene Art und Weise zu vernehmen, die übrigen besonders schutzbedürftigen Opfer (§ 66a), die in § 156 Abs. 1 Z 1 erwähnten Zeugen sowie Zeugen, auf die die in § 66a Abs. 1 erwähnten Kriterien zutreffen, über ihren Antrag oder jenen der Staatsanwaltschaft.“
  * § 165 Abs 5 Satz 1: „Vor der Vernehmung hat das Gericht den Zeugen überdies darüber zu informieren, dass das Protokoll in der Hauptverhandlung verlesen und Ton- oder Bildaufnahmen der Vernehmung vorgeführt werden können, auch wenn er im weiteren Verfahren die Aussage verweigern sollte.“
  * § 165 Abs 5 Satz 2: „Soweit ein Sachverständiger mit der Durchführung der Befragung beauftragt wurde (Abs. 3), obliegt diesem die Vornahme dieser Information und jener nach § 161 Abs. 1.“
  * § 165 Abs 5 Satz 3: „Auf das Alter und den Zustand des Zeugen ist dabei Rücksicht zu nehmen.“
  * § 165 Abs 5 Satz 4: „Die Informationen und darüber abgegebene Erklärungen sind zu protokollieren.“
  * § 165 Abs 5a Satz 1: „Erfolgt die Vernehmung unter Verwendung technischer Einrichtungen zur Wort- und Bildübertragung, so ist die Aufnahme in jedem Fall unverzüglich in Vollschrift zu übertragen und als Protokoll zum Akt zu nehmen.“
  * § 165 Abs 5a Satz 2: „Im Fall einer Vernehmung eines Zeugen, der durch die dem Beschuldigten zur Last gelegte Straftat in seiner Geschlechtssphäre verletzt worden sein könnte, ist die Aufnahme durch das Gericht (§ 31 Abs. 1) zu verwahren und nach Einbringen der Anklage dem zuständigen Gericht zu übermitteln.“
  * § 165 Abs 5a Satz 3: „Entgegen § 52 Abs. 1 besteht in diesem Fall kein Recht auf Ausfolgung einer Kopie.“
  * § 165 Abs 6: „Im Übrigen sind die Bestimmungen dieses Abschnitts sinngemäß anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 20. Dezember 2026, Justiz, mit Text, erste 10 Treffer je Paragraph (§ 165: 9 Treffer). Nicht abgefragt: VwGH und VfGH.
* § 165, OGH **RS0124478** (`ECLI:AT:OGH0002:2009:RS0124478`, 11Os182/08m (11Os183/08h); 2015-01-15): »Voraussetzung der Zulässigkeit einer kontradiktorischen Vernehmung nach § 165 Abs 1 StPO ist allein die Besorgnis, eine Vernehmung werde in der Hauptverhandlung aus tatsächlichen oder rechtlichen Gründen nicht möglich sein. Der Begriff „zu besorgen" ist keineswegs nur im Sinn einer gesteigerten Wahrscheinlichkeit zu verstehen; die bloße Möglichkeit, dass ein Zeuge in der Hauptverhandlung aus den angeführten Gründen nicht mehr aussagen werde, genügt.« Voraussetzung der Zulässigkeit nach Abs 1 ist allein die Besorgnis, eine Vernehmung werde in der Hauptverhandlung aus tatsächlichen oder rechtlichen Gründen nicht möglich sein; ‚zu besorgen‘ meint nicht nur eine gesteigerte Wahrscheinlichkeit, die bloße Möglichkeit genügt (`besorgnisAusMoeglichkeit`).
* § 165, OGH **RS0118084** (`ECLI:AT:OGH0002:2003:RS0118084`, 14Os94/03; 2024-11-26): »Einen Entfall des Entschlagungsrechts bei Hervorkommen neuer Beweisergebnisse (nach Durchführung einer kontradiktorischen Vernehmung im Sinn des § 162a StPO) sieht das Gesetz nicht vor.« Einen Entfall des Entschlagungsrechts bei Hervorkommen neuer Beweisergebnisse nach einer kontradiktorischen Vernehmung sieht das Gesetz nicht vor (gerechnet in `ZeugenAussagepflichtBefreiung.entfallDerBefreiungDurchNeueErgebnisse`, Brücke `kein_entfall_der_befreiung`).
* § 165, OGH **RS0131839** (`ECLI:AT:OGH0002:2017:RS0131839`, 13Os120/17x; 2024-04-17): »Einen Entfall des Zeugnisverweigerungsrechts bei Hervorkommen neuer Verfahrensergebnisse (nach Durchführung einer kontradiktorischen Vernehmung im Sinn des § 165 StPO) sieht das Gesetz nicht vor. Auch der allfällige Umstand, dass die neuen Verfahrensergebnisse eine Kontrollbeweisführung indizieren, vermag das Fortbestehen des Zeugnisverweigerungsrechts nicht zu tangieren.« Auch ein Hinweis auf Kontrollbeweisführung ändert nichts am Fortbestehen des Zeugnisverweigerungsrechts (ebenso gerechnet in `entfallDerBefreiungDurchNeueErgebnisse`).
* § 165, OLG Graz **RG0000121** (`ECLI:AT:OLG0639:2015:RG0000121`, 9Bs357/15s; 2015-10-29): »Ein allenfalls in seiner sexuellen Integrität verletztes Opfer ist - auch wenn im Gesetzestext selbst eine Erweiterung des § 165 Abs 1 StPO durch dessen Abs 4 nicht deutlich zum Ausdruck gebracht wird - bereits im Ermittlungsverfahren kontradiktorisch einzuvernehmen, wenn dies von diesem oder von der Staatsanwaltschaft beantragt wird.« Ein allenfalls in seiner sexuellen Integrität verletztes Opfer ist, auch wenn Abs 4 die Erweiterung des Abs 1 nicht deutlich zum Ausdruck bringt, bereits im Ermittlungsverfahren kontradiktorisch einzuvernehmen, wenn es oder die Staatsanwaltschaft dies beantragt (`vernehmungNachAbs3`; Oberlandesgericht Graz).
* § 165, OLG Linz **RL0000067** (`ECLI:AT:OLG0459:2008:RL0000067`, 9Bs111/08z; 2008-04-10): »§ 485 Abs 1 Z 2 StPO soll eine voreilige Anklageerhebung (auf Basis eines nicht hinreichend geklärten Sachverhaltes) und die Durchführung einer Hauptverhandlung vermeiden, wenn bei Einbringung des Strafantrages realistischerweise nicht mit einer Verurteilung gerechnet werden kann. Allein der Umstand, dass die Zeugen gemäß § 156 Abs 1 Z 1 StPO von der Pflicht zur Aussage befreit sind, erfordert nicht zwangsläufig eine kontradiktorische Einvernahme gemäß § 165 Abs 1 StPO, wenngleich eine schonende Vernehmung unmündiger Zeugen schon im Ermittlungsverfahren psychische Drucksituationen eher entschärft, als weiteres Zuwarten bis zur Hauptverhandlung.« Allein der Umstand, dass Zeugen nach § 156 Abs 1 Z 1 von der Aussagepflicht befreit sind, erfordert nicht zwangsläufig eine kontradiktorische Einvernahme nach § 165 Abs 1 (`einvernahmeAlleinWegenBefreiung`; Oberlandesgericht Linz, Entscheidung vom 10. April 2008, zur damaligen Fassung des Abs 4 nicht geprüft).
* § 165, OGH **RS0126133** (`ECLI:AT:OGH0002:2010:RS0126133`, 15Os80/10v (15Os109/10h); 2012-03-28): »Die Vernehmung eines Beschuldigten durch einen Rechtspraktikanten ohne zumindest nachträgliche Bestätigung der Angaben durch den Vernommenen vor einer gesetzlich vernehmungsbefugten Person stellt keine zur Durchführung eines Abwesenheitsverfahrens iSd § 427 Abs 1 StPO berechtigende Vernehmung iSd §§ 164, 165 StPO dar.« Die Vernehmung eines Beschuldigten durch einen Rechtspraktikanten ohne nachträgliche Bestätigung vor einer vernehmungsbefugten Person ist keine Vernehmung iSd §§ 164, 165 (gerechnet in `VernehmungBeschuldigter.vernehmungImSinnDerParagraphen164Und165`).
* § 165, OGH **RS0097876** (`ECLI:AT:OGH0002:1996:RS0097876`, 15Os26/96; 1998-04-16): »Bei Vernehmung unmündiger Zeugen durch einen Sachverständigen (§ 162 a Abs 4 letzter Satz StPO) kann dieser auch die Belehrung gemäß § 152 Abs 5 StPO über ein dem Kind zustehendes Entschlagungsrecht erteilen.« Bei Vernehmung unmündiger Zeugen durch einen Sachverständigen kann dieser auch die Belehrung über das Entschlagungsrecht erteilen (zur früheren Fassung; heute ‚obliegt diesem‘ nach Abs 5 Satz 2 die Information und jene nach § 161 Abs 1; `informationDurch`, Brücke `belehrung_durch_sachverstaendigen`).
Gelesen und nicht übernommen:
* RS0128501 (Gegenstand der Befragung muss bekannt gegeben sein, sonst keine kontradiktorische Vernehmung im Umfang des einzelnen Tatvorwurfs, keine Aussagebefreiung nach § 156 Abs 1 Z 2 und keine Verlesungsermächtigung nach § 252 Abs 1 Z 2a): gerechnet in `StPO.ZeugenAussagepflichtBefreiung.aussagebefreiungOpfer` (Gelegenheit zur Teilnahme an der kontradiktorischen Vernehmung; Bekanntgabe von Ort, Zeit und Gegenstand der Befragung als deren Voraussetzung); § 252 ist nicht Gegenstand dieses Moduls.
* RS0130728 (der Inhalt einer Ton- und Bildaufnahme der kontradiktorischen Vernehmung ist dem OGH nur zugänglich, soweit er im Hauptverhandlungsprotokoll, in einer Zusammenfassung nach § 97 Abs 2 oder in einem Protokoll nach § 96 Niederschlag findet): gerechnet in `StPO.Protokollierung.oghZugangZumInhalt` (Rechtsmittelverfahren).
* RS0129161 (die kontradiktorische Vernehmung ist nicht Teil der ‚ganzen Hauptverhandlung‘ iSd § 281 Abs 1 Z 1a): Nichtigkeitsbeschwerde, nicht Gegenstand dieses Moduls.
* RS0097569 (die fehlende anwaltliche Vertretung bei der Zeugenvernehmung durch den Untersuchungsrichter begründet keine Nichtigkeit): zur früheren Rechtslage (Untersuchungsrichter); heute folgt die Verteidigung bei der kontradiktorischen Vernehmung aus § 61 Abs 1 Z 5a (`StPO.Verteidiger`).
Alle 9 Rechtssätze zu § 165 abgefragt; RS0128501 steht bei § 156 und wird dort gerechnet.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Zu besorgen‘ (§ 165 Abs 1):** Der Wortlaut nennt keinen Wahrscheinlichkeitsgrad; der Rechtssatz RS0124478 lässt die bloße Möglichkeit genügen. Das Modell rechnet beides als Eingabe (`besorgnisAusMoeglichkeit`: ‚Möglichkeit oder gesteigerte Wahrscheinlichkeit‘).
* **‚Sinngemäße Anwendung der §§ 249 und 250‘ (§ 165 Abs 2 Satz 1):** Die Verweise betreffen die Hauptverhandlung (§ 249 Zeugenvernehmung, § 250 Vernehmung des Angeklagten) und sind nicht Gegenstand dieses Moduls; das Modell rechnet nur die Durchführung auf Antrag.
* **‚Im Interesse der Wahrheitsfindung‘, ‚sonst Zeugen, auf die die Kriterien zutreffen‘ (§ 165 Abs 3 Satz 1):** Wertungen als Eingabe; ‚auf Antrag der Staatsanwaltschaft oder von Amts wegen‘ schränkt das Gericht nicht ein, die Beschränkung ist in beiden Fällen zu rechnen.
* **‚Über ihren Antrag oder jenen der Staatsanwaltschaft‘ (§ 165 Abs 4):** Der Antrag genügt; ob er nötig ist, hängt vom Zeugen ab (nur beim minderjährigen Zeugen in Geschlechtssphäre ‚in jedem Fall‘).
* **‚Entgegen § 52 Abs 1 besteht in diesem Fall kein Recht auf Ausfolgung einer Kopie‘ (§ 165 Abs 5a Satz 3):** ‚In diesem Fall‘ meint die Vernehmung eines Zeugen, der in der Geschlechtssphäre verletzt worden sein könnte (Satz 2); für die übrigen Fälle sagt Satz 3 nichts.
* **Alter Rechtssatz RS0097876:** Zu einer früheren Fassung (‚kann‘); heute ist es Pflicht des beauftragten Sachverständigen (Abs 5 Satz 2). Das Modell rechnet die heutige Pflicht und führt den Rechtssatz als dazu passende Brücke.

## Befunde

* **Zulässigkeit und Durchführung (`zulaessigkeit_beispiele_165`, `durchfuehrung_beispiele_165`, `besorgnis_beispiele`, `durchfuehrung_wie_104`):** Zulässig bei der Besorgnis (bloße Möglichkeit genügt); das Gericht führt auf Antrag der Staatsanwaltschaft durch; Beteiligungsgelegenheit für Staatsanwaltschaft, Beschuldigten, Opfer, Privatbeteiligten und deren Vertreter.
* **Beschränkung der Beteiligung (`beschraenkung_beispiele_165`, `sachverstaendiger_beispiele_165`, `vernehmung_abs4_beispiele`):** Mitverfolgen und Fragen per Übertragung, keine Anwesenheit; Sachverständiger kann beauftragt werden; keine Begegnung; minderjährige Zeugen in der Geschlechtssphäre in jedem Fall, andere nach Antrag (RG0000121).
* **Information und Aufnahme (`information_beispiele_165`, `belehrung_durch_sachverstaendigen`, `aufnahme_beispiele_165`):** Information vor der Vernehmung (bei Sachverständigen deren Pflicht), Protokollierung, Vollschrift unverzüglich, Verwahrung bei Verletzung der Geschlechtssphäre, kein Recht auf Kopie in diesem Fall.
* **Rechtsprechung (`kein_entfall_der_befreiung`, `einvernahme_wegen_befreiung_beispiele`, `besorgnis_beispiele`):** kein Entfall der Befreiung; keine Zwangsläufigkeit; bloße Möglichkeit genügt als Besorgnis.

**Annahmen:** Alle Wertungen und Tatsachen sind Eingaben. Die Zuständigkeiten der Gerichte und die Hauptverhandlungsvorschriften (§§ 249, 250, 252) stehen nicht in diesem Modul.

## Mutationstest

Siehe den Bericht zum Paket (`reviews/2026-12-20-stpo-paket-06.md`). Endstand (`tools/mutiere.py`, `-j 2`, 20. Dezember 2026): 36 Mutanten, 34 gültig, 32 getötet, 2 überlebt, 2 ungültig. Die 2 Überlebenden vertauschen nur die Operanden oder die Klammerung von `Wertung.und` oder `Wertung.oder` (gleichwertig). Sätze ohne brechenden Mutanten (die geprüften Definitionen haben keinen gültigen Mutanten oder der Satz ist eine Brücke): `zulaessigkeit_beispiele_165`, `sachverstaendiger_beispiele_165`, `kein_entfall_der_befreiung`.

## Nicht modelliert

Alle Stellen sind einer Definition oder einem Satz zugeordnet (`@key`). Nicht abgebildet sind der Inhalt der sinngemäß anwendbaren §§ 249 und 250 sowie die technischen Einzelheiten der Wort- und Bildübertragung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 165 StPO, OGH RS0124478, RS0118084, RS0131839, RS0097876, RS0126133 / OLG Graz RG0000121 / OLG Linz RL0000067 | `zulaessigkeit_beispiele_165`, `besorgnis_beispiele`, `durchfuehrung_beispiele_165`, `durchfuehrung_wie_104`, `beschraenkung_beispiele_165`, `sachverstaendiger_beispiele_165`, `vernehmung_abs4_beispiele`, `einvernahme_wegen_befreiung_beispiele`, `information_beispiele_165`, `aufnahme_beispiele_165`, `im_uebrigen_beispiele`, `kein_entfall_der_befreiung`, `belehrung_durch_sachverstaendigen`

namespace AustrianLawLean.StPO.KontradiktorischeVernehmung

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StPO.Verfahrensstellen
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-- § 165 Abs 1: Eine kontradiktorische Vernehmung sowie die Ton- oder Bildaufnahme einer solchen Vernehmung des Beschuldigten oder eines Zeugen ist zulässig, wenn zu besorgen ist, dass die Vernehmung in einer Hauptverhandlung aus tatsächlichen oder rechtlichen Gründen nicht möglich sein werde (hinreichende Bedingung: `besteht`; sonst `nichtGeregelt`; offen bleibt `offen`).
    * @key p165/abs1 -/
def kontradiktorischeVernehmungZulaessig (besorgnisDassVernehmungInHauptverhandlungNichtMoeglich : Wertung) : Ausgang :=
  vonWertungHinreichend besorgnisDassVernehmungInHauptverhandlungNichtMoeglich

/-- RS0124478 (zu § 165 Abs 1): ‚Zu besorgen‘ ist nicht nur im Sinn einer gesteigerten Wahrscheinlichkeit zu verstehen; die bloße Möglichkeit, dass der Zeuge in der Hauptverhandlung nicht mehr aussagen werde, genügt: Die Besorgnis liegt vor, wenn eines von beiden `ja` ist (feststehend `ja` schlägt `offen`).
    * Rechtsprechung zu § 165 Abs 1 (RS0124478). -/
def besorgnisAusMoeglichkeit (bloszeMoeglichkeit gesteigerteWahrscheinlichkeit : Wertung) : Wertung :=
  Wertung.oder bloszeMoeglichkeit gesteigerteWahrscheinlichkeit

/-- § 165 Abs 2 Satz 1: Die kontradiktorische Vernehmung hat das Gericht auf Antrag der Staatsanwaltschaft in sinngemäßer Anwendung der §§ 249 und 250 durchzuführen (§ 104): `besteht` bei Antrag der Staatsanwaltschaft; ohne Antrag sagt der Satz nichts (`nichtGeregelt`).
    * @key p165/abs2/satz1 -/
def vomGerichtDurchzufuehren (antragDerStaatsanwaltschaft : Bool) : Ausgang :=
  if antragDerStaatsanwaltschaft then .besteht else .nichtGeregelt

/-- Wer sich an der kontradiktorischen Vernehmung beteiligen darf (§ 165 Abs 2 Satz 2). -/
inductive Beteiligter where
  | staatsanwaltschaft
  | beschuldigter
  | opfer
  | privatbeteiligter
  | vertreterDerBeteiligten
  | anderePerson
  deriving DecidableEq, Repr

/-- § 165 Abs 2 Satz 2: Das Gericht hat der Staatsanwaltschaft, dem Beschuldigten, dem Opfer, dem Privatbeteiligten und deren Vertretern Gelegenheit zu geben, sich an der Vernehmung zu beteiligen und Fragen zu stellen (`besteht`); für andere sagt der Satz nichts.
    * @key p165/abs2/satz2 -/
def beteiligungsGelegenheit : Beteiligter → Ausgang
  | .anderePerson => .nichtGeregelt
  | _ => .besteht

/-- Die Weise der Beteiligung bei beschränkter Beteiligung (§ 165 Abs 3 Satz 1). -/
inductive Beteiligungsweise where
  | mitverfolgenPerWortUndBildUebertragung
  | fragerechtAusueben
  | anwesenheitBeiDerBefragung
  deriving DecidableEq, Repr

/-- § 165 Abs 3 Satz 1: Bei der Vernehmung eines besonders schutzbedürftigen Opfers (§ 66a) oder sonst eines Zeugen, auf den die in § 66a erwähnten Kriterien zutreffen, oder sonst im Interesse der Wahrheitsfindung ist auf Antrag der Staatsanwaltschaft oder von Amts wegen die Gelegenheit zur Beteiligung derart zu beschränken, dass die Beteiligten und ihre Vertreter die Vernehmung unter Verwendung technischer Einrichtungen zur Wort- und Bildübertragung mitverfolgen und ihr Fragerecht ausüben können, ohne bei der Befragung anwesend zu sein: Ob die Beschränkung zu erfolgen hat, ist hinreichend bestimmt (`besteht`; sonst `nichtGeregelt`; offen bleibt `offen`); die Weise ergibt Mitverfolgen und Fragerecht (`besteht`), Anwesenheit (`ausgeschlossen`), wenn beschränkt wird. Ohne Beschränkung sagt der Satz nichts.
    * @key p165/abs3/satz1 -/
def beteiligungBeschraenken (schutzbeduerftigOderKriterienTreffenZu interesseDerWahrheitsfindung : Wertung) : Ausgang :=
  vonWertungHinreichend (Wertung.oder schutzbeduerftigOderKriterienTreffenZu interesseDerWahrheitsfindung)

/-- § 165 Abs 3 Satz 1 (zweiter Teil): Die Weise der Beteiligung bei beschränkter Beteiligung. -/
def beteiligungsweiseBeiBeschraenkung : Beteiligungsweise → Ausgang
  | .mitverfolgenPerWortUndBildUebertragung | .fragerechtAusueben => .besteht
  | .anwesenheitBeiDerBefragung => .ausgeschlossen

/-- § 165 Abs 3 Satz 2: Insbesondere beim Vorliegen besonderer Schutzbedürftigkeit kann ein Sachverständiger mit der Befragung beauftragt werden: Die besondere Schutzbedürftigkeit ist hinreichend (`besteht`); ‚insbesondere‘ schränkt nicht ein, sonst `nichtGeregelt`; offen bleibt `offen`.
    * @key p165/abs3/satz2 -/
def sachverstaendigerBeauftragbar (besondereSchutzbeduerftigkeit : Wertung) : Ausgang :=
  vonWertungHinreichend besondereSchutzbeduerftigkeit

/-- § 165 Abs 3 Satz 3: In jedem Fall ist dafür Sorge zu tragen, dass eine Begegnung des Zeugen mit dem Beschuldigten und anderen Verfahrensbeteiligten möglichst unterbleibt (`besteht`, wenn eine Vernehmung nach Abs 3 stattfindet); sonst `nichtGeregelt`.
    * @key p165/abs3/satz3 -/
def begegnungZuVermeiden (vernehmungNachAbs3 : Bool) : Ausgang :=
  if vernehmungNachAbs3 then .besteht else .nichtGeregelt

/-- Welche Zeugen nach Abs 4 in der Art des Abs 3 zu vernehmen sind. -/
inductive Zeugenart where
  | minderjaehrigInGeschlechtssphaereVerletzt
  | besondersSchutzbeduerftigesOpfer
  | zeugeNachParagraph156Abs1Z1
  | zeugeMitKriterienDesParagraph66aAbs1
  | andererZeuge
  deriving DecidableEq, Repr

/-- § 165 Abs 4: Einen minderjährigen Zeugen, der durch die dem Beschuldigten zur Last gelegte Straftat in seiner Geschlechtssphäre verletzt worden sein könnte, hat das Gericht in jedem Fall auf die in Abs 3 beschriebene Art und Weise zu vernehmen (`besteht`), die übrigen besonders schutzbedürftigen Opfer, die in § 156 Abs 1 Z 1 erwähnten Zeugen sowie Zeugen, auf die die in § 66a Abs 1 erwähnten Kriterien zutreffen, über ihren Antrag oder jenen der Staatsanwaltschaft (`besteht` bei Antrag; ohne Antrag `nichtGeregelt`); andere Zeugen: `nichtGeregelt`. (RG0000121: Auch das Opfer in der sexuellen Integrität wird auf Antrag bereits im Ermittlungsverfahren kontradiktorisch vernommen.)
    * @key p165/abs4
    * Rechtsprechung zu § 165 Abs 4 (RG0000121). -/
def vernehmungNachAbs3 (z : Zeugenart) (antragDesZeugenOderDerStaatsanwaltschaft : Bool) : Ausgang :=
  match z with
  | .minderjaehrigInGeschlechtssphaereVerletzt => .besteht
  | .besondersSchutzbeduerftigesOpfer | .zeugeNachParagraph156Abs1Z1 | .zeugeMitKriterienDesParagraph66aAbs1 =>
      if antragDesZeugenOderDerStaatsanwaltschaft then .besteht else .nichtGeregelt
  | .andererZeuge => .nichtGeregelt

/-- RL0000067 (zu § 165 Abs 1): Allein der Umstand, dass Zeugen nach § 156 Abs 1 Z 1 von der Aussagepflicht befreit sind, erfordert nicht zwangsläufig eine kontradiktorische Einvernahme: Gilt nur die Befreiung, besteht diese Pflicht nicht (`ausgeschlossen`); sonst sagt der Rechtssatz nichts (`nichtGeregelt`).
    * Rechtsprechung zu § 165 Abs 1 (RL0000067). -/
def einvernahmeAlleinWegenBefreiung (nurBefreitNachParagraph156Abs1Z1 : Bool) : Ausgang :=
  if nurBefreitNachParagraph156Abs1Z1 then .ausgeschlossen else .nichtGeregelt

/-- Wer die Informationen nach § 165 Abs 5 Satz 1 und § 161 Abs 1 gibt (§ 165 Abs 5 Satz 2). -/
inductive Informierender where
  | gericht
  | sachverstaendiger
  deriving DecidableEq, Repr

/-- § 165 Abs 5 Satz 1: Vor der Vernehmung hat das Gericht den Zeugen überdies darüber zu informieren, dass das Protokoll in der Hauptverhandlung verlesen und Ton- oder Bildaufnahmen der Vernehmung vorgeführt werden können, auch wenn er im weiteren Verfahren die Aussage verweigern sollte (`besteht`, wenn eine Vernehmung bevorsteht); sonst `nichtGeregelt`.
    * @key p165/abs5/satz1 -/
def informationVorDerVernehmung (vernehmungBevorsteht : Bool) : Ausgang :=
  if vernehmungBevorsteht then .besteht else .nichtGeregelt

/-- § 165 Abs 5 Satz 2: Soweit ein Sachverständiger mit der Durchführung der Befragung beauftragt wurde (Abs 3), obliegt diesem die Vornahme dieser Information und jener nach § 161 Abs 1; sonst das Gericht (zur früheren Fassung RS0097876: ‚kann‘ die Belehrung erteilen).
    * @key p165/abs5/satz2
    * Rechtsprechung zu § 165 Abs 5 (RS0097876). -/
def informationDurch (sachverstaendigerMitDerBefragungBeauftragt : Bool) : Informierender :=
  if sachverstaendigerMitDerBefragungBeauftragt then .sachverstaendiger else .gericht

/-- § 165 Abs 5 Satz 3: Auf das Alter und den Zustand des Zeugen ist dabei Rücksicht zu nehmen (`besteht`, wenn die Information erteilt wird); sonst `nichtGeregelt`.
    * @key p165/abs5/satz3 -/
def ruecksichtAufAlterUndZustand (informationWirdErteilt : Bool) : Ausgang :=
  if informationWirdErteilt then .besteht else .nichtGeregelt

/-- Was nach § 165 Abs 5 Satz 4 zu protokollieren ist. -/
inductive Protokollgegenstand where
  | information
  | erklaerungenDazu
  | anderes
  deriving DecidableEq, Repr

/-- § 165 Abs 5 Satz 4: Die Informationen und darüber abgegebene Erklärungen sind zu protokollieren (`besteht`); für anderes sagt der Satz nichts.
    * @key p165/abs5/satz4 -/
def zuProtokollieren : Protokollgegenstand → Ausgang
  | .anderes => .nichtGeregelt
  | _ => .besteht

/-- § 165 Abs 5a Satz 1: Erfolgt die Vernehmung unter Verwendung technischer Einrichtungen zur Wort- und Bildübertragung, so ist die Aufnahme in jedem Fall unverzüglich in Vollschrift zu übertragen und als Protokoll zum Akt zu nehmen (`besteht`); sonst `nichtGeregelt`.
    * @key p165/abs5a/satz1 -/
def vollschriftUnverzueglich (mitTechnischenEinrichtungen : Bool) : Ausgang :=
  if mitTechnischenEinrichtungen then .besteht else .nichtGeregelt

/-- Wo die Aufnahme verwahrt wird (§ 165 Abs 5a Satz 2). -/
inductive Aufnahmeort where
  | beimGerichtNachParagraph31Abs1
  | beimZustaendigenGerichtNachAnklage
  deriving DecidableEq, Repr

/-- § 165 Abs 5a Satz 2: Im Fall einer Vernehmung eines Zeugen, der durch die dem Beschuldigten zur Last gelegte Straftat in seiner Geschlechtssphäre verletzt worden sein könnte, ist die Aufnahme durch das Gericht (§ 31 Abs 1) zu verwahren und nach Einbringen der Anklage dem zuständigen Gericht zu übermitteln (`none` ohne diesen Fall).
    * @key p165/abs5a/satz2 -/
def aufnahmeVerwahrung (zeugeInGeschlechtssphaereVerletzt anklageEingebracht : Bool) : Option Aufnahmeort :=
  if zeugeInGeschlechtssphaereVerletzt then
    (if anklageEingebracht then some .beimZustaendigenGerichtNachAnklage else some .beimGerichtNachParagraph31Abs1)
  else none

/-- § 165 Abs 5a Satz 3: Entgegen § 52 Abs 1 besteht in diesem Fall (Satz 2) kein Recht auf Ausfolgung einer Kopie (`ausgeschlossen`); sonst sagt der Satz nichts (`nichtGeregelt`).
    * @key p165/abs5a/satz3 -/
def kopieAusfolgen (zeugeInGeschlechtssphaereVerletzt : Bool) : Ausgang :=
  if zeugeInGeschlechtssphaereVerletzt then .ausgeschlossen else .nichtGeregelt

/-- § 165 Abs 6: Im Übrigen sind die Bestimmungen dieses Abschnitts (§§ 151 bis 166) sinngemäß anzuwenden (`besteht` für eine Bestimmung des Abschnitts, soweit Abs 1 bis 5a nichts regeln); für Abs 1 bis 5a selbst und für Bestimmungen außerhalb des Abschnitts `nichtGeregelt`. Welche Bestimmung zum Abschnitt gehört, ist Eingabe (keine Paragraphenzahl im Modell): Zum Abschnitt gehört auch § 157 (Recht zur Aussageverweigerung der Berufsgeheimnisträger), der in `RAO.Verschwiegenheit` steht und nicht Teil dieses Pakets ist; seine sinngemäße Anwendung ist hier nur als Verweis geführt, nicht gerechnet. Die ‚Sinngemäßheit‘ übernimmt die Voraussetzungen der jeweiligen Bestimmung; sie wird bei dieser gerechnet, nicht hier.
    * @key p165/abs6 -/
def imUebrigenSinngemaess (bestimmungDesAbschnitts inAbs1Bis5aGeregelt : Bool) : Ausgang :=
  if bestimmungDesAbschnitts && !inAbs1Bis5aGeregelt then .besteht else .nichtGeregelt

/-- Beispiele zu Abs 1: Zulässigkeit bei Besorgnis; die bloße Möglichkeit genügt, auch ohne gesteigerte Wahrscheinlichkeit; beides `nein` ergibt nichts; `offen` bleibt `offen`. -/
theorem zulaessigkeit_beispiele_165 :
    kontradiktorischeVernehmungZulaessig .ja = .besteht ∧ kontradiktorischeVernehmungZulaessig .nein = .nichtGeregelt ∧ kontradiktorischeVernehmungZulaessig .offen = .offen := by
  decide

theorem besorgnis_beispiele :
    kontradiktorischeVernehmungZulaessig (besorgnisAusMoeglichkeit .ja .nein) = .besteht ∧
    kontradiktorischeVernehmungZulaessig (besorgnisAusMoeglichkeit .nein .ja) = .besteht ∧
    kontradiktorischeVernehmungZulaessig (besorgnisAusMoeglichkeit .nein .nein) = .nichtGeregelt ∧
    kontradiktorischeVernehmungZulaessig (besorgnisAusMoeglichkeit .offen .nein) = .offen ∧
    kontradiktorischeVernehmungZulaessig (besorgnisAusMoeglichkeit .offen .ja) = .besteht := by
  decide

/-- Beispiele zu Abs 2: Durchführung auf Antrag, Beteiligung. -/
theorem durchfuehrung_beispiele_165 :
    vomGerichtDurchzufuehren true = .besteht ∧ vomGerichtDurchzufuehren false = .nichtGeregelt ∧
    beteiligungsGelegenheit .staatsanwaltschaft = .besteht ∧ beteiligungsGelegenheit .beschuldigter = .besteht ∧ beteiligungsGelegenheit .opfer = .besteht ∧
    beteiligungsGelegenheit .privatbeteiligter = .besteht ∧ beteiligungsGelegenheit .vertreterDerBeteiligten = .besteht ∧ beteiligungsGelegenheit .anderePerson = .nichtGeregelt := by
  decide

/-- Brücke zu § 104 Abs 1 Satz 1 (`GerichtErmittlungsverfahren.beweisaufnahmeDurchzufuehren`): Das Gericht nimmt die kontradiktorische Vernehmung vor, wenn die gesetzlichen Voraussetzungen vorliegen; § 165 Abs 2 Satz 1 verlangt den Antrag der Staatsanwaltschaft. -/
theorem durchfuehrung_wie_104 :
    vomGerichtDurchzufuehren true = .besteht ∧
    AustrianLawLean.StPO.GerichtErmittlungsverfahren.beweisaufnahmeDurchzufuehren .kontradiktorischeVernehmung .ja = .besteht := by
  decide

/-- Beispiele zu Abs 3: Beschränkung; Weise; Sachverständiger; Begegnung. -/
theorem beschraenkung_beispiele_165 :
    beteiligungBeschraenken .ja .nein = .besteht ∧ beteiligungBeschraenken .nein .ja = .besteht ∧ beteiligungBeschraenken .nein .nein = .nichtGeregelt ∧
    beteiligungBeschraenken .offen .nein = .offen ∧ beteiligungBeschraenken .offen .ja = .besteht ∧
    beteiligungsweiseBeiBeschraenkung .mitverfolgenPerWortUndBildUebertragung = .besteht ∧ beteiligungsweiseBeiBeschraenkung .fragerechtAusueben = .besteht ∧
    beteiligungsweiseBeiBeschraenkung .anwesenheitBeiDerBefragung = .ausgeschlossen ∧
    begegnungZuVermeiden true = .besteht ∧ begegnungZuVermeiden false = .nichtGeregelt := by
  decide

theorem sachverstaendiger_beispiele_165 :
    sachverstaendigerBeauftragbar .ja = .besteht ∧ sachverstaendigerBeauftragbar .nein = .nichtGeregelt ∧ sachverstaendigerBeauftragbar .offen = .offen := by
  decide

/-- Beispiele zu Abs 4 und RG0000121: Minderjährige in der Geschlechtssphäre in jedem Fall; andere bei Antrag; andere Zeugen nichts. -/
theorem vernehmung_abs4_beispiele :
    vernehmungNachAbs3 .minderjaehrigInGeschlechtssphaereVerletzt false = .besteht ∧ vernehmungNachAbs3 .minderjaehrigInGeschlechtssphaereVerletzt true = .besteht ∧
    vernehmungNachAbs3 .besondersSchutzbeduerftigesOpfer true = .besteht ∧ vernehmungNachAbs3 .besondersSchutzbeduerftigesOpfer false = .nichtGeregelt ∧
    vernehmungNachAbs3 .zeugeNachParagraph156Abs1Z1 true = .besteht ∧ vernehmungNachAbs3 .zeugeNachParagraph156Abs1Z1 false = .nichtGeregelt ∧
    vernehmungNachAbs3 .zeugeMitKriterienDesParagraph66aAbs1 true = .besteht ∧ vernehmungNachAbs3 .zeugeMitKriterienDesParagraph66aAbs1 false = .nichtGeregelt ∧
    vernehmungNachAbs3 .andererZeuge true = .nichtGeregelt := by
  decide

/-- Beispiele zu RL0000067: Allein die Befreiung nach § 156 Abs 1 Z 1 erfordert keine kontradiktorische Einvernahme. -/
theorem einvernahme_wegen_befreiung_beispiele :
    einvernahmeAlleinWegenBefreiung true = .ausgeschlossen ∧ einvernahmeAlleinWegenBefreiung false = .nichtGeregelt := by
  decide

/-- Beispiele zu Abs 5 und 5a: Information, Informierender, Rücksicht, Protokollierung, Vollschrift, Verwahrung, Kopie. -/
theorem information_beispiele_165 :
    informationVorDerVernehmung true = .besteht ∧ informationVorDerVernehmung false = .nichtGeregelt ∧
    informationDurch true = .sachverstaendiger ∧ informationDurch false = .gericht ∧
    ruecksichtAufAlterUndZustand true = .besteht ∧ ruecksichtAufAlterUndZustand false = .nichtGeregelt ∧
    zuProtokollieren .information = .besteht ∧ zuProtokollieren .erklaerungenDazu = .besteht ∧ zuProtokollieren .anderes = .nichtGeregelt := by
  decide

/-- Beispiele zu Abs 5a: Vollschrift unverzüglich, Verwahrung beim Gericht bis zur Anklage, danach beim zuständigen Gericht; keine Kopie bei Verletzung in der Geschlechtssphäre. -/
theorem aufnahme_beispiele_165 :
    vollschriftUnverzueglich true = .besteht ∧ vollschriftUnverzueglich false = .nichtGeregelt ∧
    aufnahmeVerwahrung true false = some .beimGerichtNachParagraph31Abs1 ∧ aufnahmeVerwahrung true true = some .beimZustaendigenGerichtNachAnklage ∧
    aufnahmeVerwahrung false false = none ∧ aufnahmeVerwahrung false true = none ∧
    kopieAusfolgen true = .ausgeschlossen ∧ kopieAusfolgen false = .nichtGeregelt := by
  decide

/-- Beispiele zu Abs 6: Die übrigen Bestimmungen des Abschnitts gelten sinngemäß, soweit Abs 1 bis 5a nichts regeln; nicht, wenn Abs 1 bis 5a die Frage regeln, und nicht für Bestimmungen außerhalb des Abschnitts. -/
theorem im_uebrigen_beispiele :
    imUebrigenSinngemaess true false = .besteht ∧ imUebrigenSinngemaess true true = .nichtGeregelt ∧
    imUebrigenSinngemaess false false = .nichtGeregelt ∧ imUebrigenSinngemaess false true = .nichtGeregelt := by
  decide

/-- Brücke zu RS0118084 und RS0131839 (`ZeugenAussagepflichtBefreiung.entfallDerBefreiungDurchNeueErgebnisse`): Die Befreiung eines besonders schutzbedürftigen Opfers nach einer kontradiktorischen Vernehmung (§ 156 Abs 1 Z 2, `aussagebefreiungOpfer`) besteht; neue Ergebnisse nach dieser Vernehmung lassen sie nicht entfallen (`ausgeschlossen`), ohne neue Ergebnisse stellt sich die Frage nicht. -/
theorem kein_entfall_der_befreiung :
    AustrianLawLean.StPO.ZeugenAussagepflichtBefreiung.aussagebefreiungOpfer .ja true .ja true true = .besteht ∧
    AustrianLawLean.StPO.ZeugenAussagepflichtBefreiung.entfallDerBefreiungDurchNeueErgebnisse true = .ausgeschlossen ∧
    AustrianLawLean.StPO.ZeugenAussagepflichtBefreiung.entfallDerBefreiungDurchNeueErgebnisse false = .nichtGeregelt := by
  decide

/-- Brücke zu RS0097876 und § 161 Abs 1: Ist der Sachverständige beauftragt, obliegt ihm die Information nach Abs 5 und nach § 161 Abs 1 (heute Pflicht, früher ‚kann‘). -/
theorem belehrung_durch_sachverstaendigen :
    informationDurch true = .sachverstaendiger ∧ informationDurch false = .gericht := by
  decide

end AustrianLawLean.StPO.KontradiktorischeVernehmung

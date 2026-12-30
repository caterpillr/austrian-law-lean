import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.AlVG.Ruhen
import AustrianLawLean.Grundlagen.Fristende

/-!
# Pension und Arbeitslosengeld: Ausschluss, Vorschuss und Legalzession (Art. 2 §§ 22 und 23 AlVG)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, Arbeitslosenversicherungsgesetz 1977 (AlVG, Gesetzesnummer `10008407`): Art. 2 § 22 (`NOR40144548`), Art. 2 § 23 (`NOR40210700`).

Zum 1. Jänner 2027 (BGBl. I Nr. 62/2026, RIS-Fassung vom 1. Jänner 2027, `NOR40280221`): § 22 Abs 1 Satz 2 (Korridorausnahme)
entfällt, Abs 3 ist neu; die Funktionen rechnen nach dem Tag. Die Übergangsregel steht in § 80 Abs 20 (`NOR40280227`),
in Kraft nach § 79 Abs 193 (`NOR40280226`):
  * § 22 Abs 3 ab 2027: „Der Ausschluss des Anspruches gemäß Abs. 1 gilt auch bei Erfüllung der Anspruchsvoraussetzungen oder
    bei Bezug vergleichbarer ausländischer Pensionsleistungen oder vergleichbarer Pensionsleistungen internationaler
    Organisationen.“
  * § 80 Abs 20: „§ 22 Abs. 1 letzter Satz tritt mit Ablauf des 31. Dezember 2026 außer Kraft. Für Ansprüche, deren
    Leistungsbezug bis Ablauf des 31. Dezember 2026 begonnen hat und keine Unterbrechungen von mehr als 62 Tagen aufweist, ist
    § 22 Abs. 1 letzter Satz weiterhin anzuwenden.“

§ 22 AlVG schließt den Anspruch auf Arbeitslosengeld aus, wenn eine Alterspension, ein Sonderruhegeld oder ein Ruhegenuss bezogen wird oder die Voraussetzungen dafür erfüllt sind, mit einer Ausnahme für die Korridorpension bei bestimmten Beendigungen (ab 2027 nur noch für Bezüge, die bis Ende 2026 begonnen haben) und einer vorläufigen Leistung während des Verfahrens. § 23 regelt den Vorschuss auf Arbeitslosengeld oder Notstandshilfe, solange über einen Antrag auf Pension wegen geminderter Arbeitsfähigkeit oder Alter oder auf Übergangsgeld noch nicht entschieden ist, und den Übergang des Anspruchs auf den Bund. Die Ruhensgründe stehen in `AlVG.Ruhen`; hier nur die Abweichungen für den Vorschuss. Abs 7 (Erstattung der Krankenversicherungsbeiträge) bleibt außen.

Zitate:
* **Art. 2 § 22 AlVG:**
  * § 22 Abs 1 Satz 1: „Arbeitslose, die eine Leistung aus einem der Versicherungsfälle des Alters aus der Pensionsversicherung nach dem Allgemeinen Pensionsgesetz (APG), BGBl. I Nr. 142/2004, dem Allgemeinen Sozialversicherungsgesetz (ASVG), dem Gewerblichen Sozialversicherungsgesetz (GSVG), BGBl. Nr. 560/1978, dem Bauern-Sozialversicherungsgesetz (BSVG) oder dem Bundesgesetz über die Sozialversicherung freiberuflich selbständig Erwerbstätiger (FSVG), BGBl. Nr. 624/1978, ein Sonderruhegeld nach dem Nachtschicht-Schwerarbeitsgesetz (NSchG), BGBl. Nr. 354/1981, oder einen Ruhegenuss aus einem Dienstverhältnis zu einer öffentlich-rechtlichen Körperschaft beziehen oder die Anspruchsvoraussetzungen für eine Pension aus einem der Versicherungsfälle des Alters erfüllen, haben keinen Anspruch auf Arbeitslosengeld.“
  * § 22 Abs 1 Satz 2: „Die Erfüllung der Anspruchsvoraussetzungen für den Bezug einer Korridorpension gemäß § 4 Abs. 2 APG steht dem Anspruch auf Leistungen nach diesem Bundesgesetz für den Zeitraum von einem Jahr, längstens bis zur Erreichung der Anspruchsvoraussetzungen für eine vorzeitige Alterspension bei langer Versicherungsdauer, nicht entgegen, wenn die letzte Beschäftigung“
  * § 22 Abs 1 Z 1: „durch Kündigung des Arbeitgebers,“
  * § 22 Abs 1 Z 2: „durch berechtigten vorzeitigen Austritt,“
  * § 22 Abs 1 Z 3: „durch ungerechtfertigte oder sonstige unverschuldete Entlassung,“
  * § 22 Abs 1 Z 4: „durch Lösung während der Probezeit,“
  * § 22 Abs 1 Z 5: „durch Fristablauf eines befristeten Arbeitsverhältnisses, wenn vor dem befristeten Arbeitsverhältnis kein unbefristetes Arbeitsverhältnis mit demselben Arbeitgeber bestand, oder“
  * § 22 Abs 1 Z 6 Satz 1: „durch einvernehmliche Auflösung, wenn diese“
  * § 22 Abs 1 Z 6 lit a: „zu einem Zeitpunkt erfolgte, zu dem darauf vertraut werden konnte, dass damit keine gegenüber anderen Lösungsarten nachteiligen Auswirkungen in der Arbeitslosenversicherung verbunden sein werden, oder“
  * § 22 Abs 1 Z 6 lit b: „nachweislich unter Umständen erfolgte, welche eine Abstandnahme von der einvernehmlichen Auflösung unzumutbar machten,“
  * § 22 Abs 1 Schlussteil: „beendet wurde.“
  * § 22 Abs 2 Satz 1: „Für die Zeit eines laufenden Verfahrens auf Zuerkennung einer im Abs. 1 genannten Leistung gebührt die Leistung nach diesem Bundesgesetz bis zur rechtskräftigen Entscheidung über den Anspruch auf die im Abs. 1 genannte Leistung nur vorläufig.“
  * § 22 Abs 2 Satz 2: „Bedingung für die Inanspruchnahme der vorläufigen Leistung ist eine Bestätigung des Pensionsversicherungsträgers, dass voraussichtlich eine Leistungspflicht dem Grunde nach binnen zwei Monaten nach dem Stichtag für die Pension nicht festgestellt werden kann.“
  * § 22 Abs 2 Satz 3: „Wird eine im Abs. 1 genannte Leistung zuerkannt, so tritt ein Übergang des Anspruches gemäß § 23 Abs. 6 ein.“
  * § 22 Abs 3: „Der Ausschluss des Anspruches gemäß Abs. 1 gilt auch bei Bezug vergleichbarer ausländischer Leistungen oder Leistungen internationaler Organisationen, wenn diese hinsichtlich der Zuerkennung einer Ausgleichszulage inländischen Leistungen gleich gestellt sind oder diese (insgesamt) monatlich mindestens die Höhe des Ausgleichszulagenrichtsatzes gemäß § 293 Abs. 1 lit. a ASVG erreichen.“
* **Art. 2 § 23 AlVG:**
  * § 23 Abs 1 Satz 1: „Arbeitslosen, die die Zuerkennung“
  * § 23 Abs 1 Z 1: „einer Leistung aus dem Versicherungsfall der geminderten Arbeitsfähigkeit oder der Erwerbsunfähigkeit oder eines Übergangsgeldes aus der gesetzlichen Pensions- oder Unfallversicherung oder“
  * § 23 Abs 1 Z 2: „einer Leistung aus einem der Versicherungsfälle des Alters aus der Pensionsversicherung nach dem Allgemeinen Pensionsgesetz, dem Allgemeinen Sozialversicherungsgesetz, dem Gewerblichen Sozialversicherungsgesetz, dem Bauern-Sozialversicherungsgesetz oder eines Sonderruhegeldes nach dem Nachtschwerarbeitsgesetz“
  * § 23 Abs 1 Schlussteil: „beantragt haben, kann bis zur Entscheidung über ihren Antrag auf diese Leistungen als Vorschuss auf die Leistung Arbeitslosengeld oder Notstandshilfe gewährt werden.“
  * § 23 Abs 2 Satz 1: „Für die vorschussweise Gewährung von Arbeitslosengeld oder Notstandshilfe ist erforderlich, dass“
  * § 23 Abs 2 Z 1: „abgesehen von der Arbeitsfähigkeit, Arbeitswilligkeit und Arbeitsbereitschaft gemäß § 7 Abs. 3 Z 1 die übrigen Voraussetzungen für die Inanspruchnahme dieser Leistungen vorliegen,“
  * § 23 Abs 2 Z 2: „im Hinblick auf die vorliegenden Umstände mit der Zuerkennung der Leistungen aus der Sozialversicherung zu rechnen ist und“
  * § 23 Abs 2 Z 3: „im Fall des Abs. 1 Z 2 überdies eine Bestätigung des Pensionsversicherungsträgers vorliegt, dass voraussichtlich eine Leistungspflicht dem Grunde nach binnen zwei Monaten nach dem Stichtag für die Pension nicht festgestellt werden kann.“
  * § 23 Abs 3: „Mit der Zuerkennung der Leistungen aus der Sozialversicherung im Sinne des Abs. 2 Z 2 ist nur zu rechnen, wenn die jeweils erforderliche Wartezeit erfüllt ist und im Fall einer Leistung aus dem Versicherungsfall der geminderten Arbeitsfähigkeit oder der Erwerbsunfähigkeit überdies ein Gutachten zur Beurteilung der Arbeitsfähigkeit im Wege der Pensionsversicherungsanstalt erstellt wurde und auf Grund dieses oder eines späteren gerichtlichen Gutachtens anzunehmen ist, dass Arbeitsfähigkeit nicht vorliegt.“
  * § 23 Abs 4 Satz 1: „Der Anspruch kann auch durch eine Vertreterin oder einen Vertreter geltend gemacht werden und ruht entgegen § 16 Abs. 1 lit. c nicht während der Unterbringung in einer Heil- oder Pflegeanstalt und entgegen § 16 Abs. 1 lit. g nicht während des der regionalen Geschäftsstelle gemeldeten Aufenthaltes im Ausland.“
  * § 23 Abs 4 Satz 2: „Bei Personen, die aus einem aufrechten Dienstverhältnis keinen Entgeltanspruch mehr haben und deren Anspruch auf Krankengeld erschöpft ist, ist bei Beantragung einer Leistung nach Abs. 1 Z 1 Arbeitslosigkeit anzunehmen.“
  * § 23 Abs 4 Satz 3: „Bei Personen, die nach dem vorigen Satz als arbeitslos gelten, und bei Personen, deren Anspruch auf Arbeitslosengeld (Notstandshilfe) wegen der Unterbringung in einer Heil- oder Pflegeanstalt ruht und deren Anspruch auf Krankengeld erschöpft ist, ist unter der Voraussetzung, dass sich die betroffene Person so rasch wie möglich der Begutachtung unterzieht, bis zum Vorliegen des entsprechenden Gutachtens gemäß Abs. 3 davon auszugehen, dass Arbeitsfähigkeit nicht vorliegt.“
  * § 23 Abs 5 Satz 1: „Der Vorschuss ist in der Höhe des gebührenden Arbeitslosengeldes (der gebührenden Notstandshilfe) zu gewähren.“
  * § 23 Abs 5 Satz 2: „Sofern der regionalen Geschäftsstelle des Arbeitsmarktservice auf Grund einer schriftlichen Mitteilung des Sozialversicherungsträgers bekannt ist, dass die zu erwartende Leistung niedriger sein wird, ist die Vorschussleistung entsprechend zu vermindern.“
  * § 23 Abs 5 Satz 3: „Der Vorschuss ist im Falle des Abs. 1 Z 2 rückwirkend ab dem Stichtag für die Pension zu gewähren, sofern der Pensionswerber den Antrag binnen 14 Tagen nach Ausstellung der Bestätigung gemäß Abs. 2 Z 3 gestellt hat.“
  * § 23 Abs 6 Satz 1: „Hat eine regionale Geschäftsstelle einen Vorschuss nach Abs. 1 oder Arbeitslosengeld oder Notstandshilfe oder eine sonstige Leistung nach diesem Bundesgesetz gewährt, so geht ein Anspruch des Arbeitslosen auf eine Leistung gemäß Abs. 1 Z 1 oder Abs. 1 Z 2 oder auf Rehabilitationsgeld für denselben Zeitraum auf den Bund zugunsten der Gebarung Arbeitsmarktpolitik in der Höhe der von der regionalen Geschäftsstelle gewährten Leistung, mit Ausnahme der Krankenversicherungsbeiträge, über, sobald die regionale Geschäftsstelle beim Träger der Sozialversicherung den Übergang des Anspruches geltend macht (Legalzession).“
  * § 23 Abs 6 Satz 2: „Der Übergang des Anspruches wird nur bis zur Höhe der nachzuzahlenden Beträge wirksam und ist vorrangig zu befriedigen.“
  * § 23 Abs 7: „Die Krankenversicherungsbeiträge, die aus den Mitteln der Arbeitslosenversicherung (§ 42 Abs. 3) für den im Abs. 6 bezeichneten Zeitraum geleistet wurden, sind von den Trägern der gesetzlichen Krankenversicherung im Wege des Dachverbandes zu erstatten, und zwar mit dem nach § 42 Abs. 1 in Verbindung mit § 42 Abs. 5 festgelegten Prozentsatz von jenen Beträgen, die von den Pensionsversicherungsträgern gemäß Abs. 6 rückerstattet wurden.“
  * § 23 Abs 8: „Wird eine Leistung gemäß Abs. 1 oder Rehabilitationsgeld nicht zuerkannt, so gilt der Vorschuss als Arbeitslosengeld oder Notstandshilfe.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer, Normen „AlVG §22“ und „AlVG §23“ (der Vorschlag des Vorbereitungswerkzeugs fand nichts und wurde ersetzt): § 22 (0 Treffer, das heißt nur: unter dieser Norm ist im RIS nichts verzeichnet), § 23 (1 Treffer). Nicht abgefragt: VwGH und VfGH.
* **RS0050735** (`ECLI:AT:OGH0002:1989:RS0050735`, 10ObS118/89; 10ObS45/99m; 10ObS315/00x; 10ObS344/02i; 10ObS117/03h; 2003-04-08), zu § 23: »Die gesetzliche Regelung über die Form der Entscheidung in Verfahren, in denen Grund und Höhe des Anspruches strittig sind, verfolgt nur das Ziel, das Gericht von der genauen Ermittlung der Leistungshöhe zu entlasten; dem Kläger soll bis zur Festsetzung der genauen Höhe der Leistung eine provisorische Leistung in Form eines schätzungsweise ermittelten Betrages zufließen, wobei aber der Rechtsgrund der Leistung durch diese Regelung keine Änderung erfährt. […]« Der Rechtssatz betrifft die vorläufige Zahlung im gerichtlichen Verfahren und verweist mit „§ 23 Abs 2 ALVG“ auf die damalige Absatzzählung (heute Abs 6). Er sagt, dass die vorläufige Zahlung bis auf die Höhe wie die endgültige zu behandeln ist; das Modell trifft dazu keine eigene Aussage (gelesen, nicht modelliert).

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 22 Abs 1 Satz 2: „für den Zeitraum von einem Jahr“: Der Text nennt den Beginn des Jahres nicht; das Modell nimmt ihn als Eingabe (`Pensionsleistungen.korridor_beispiele`).
* § 22 Abs 1 Satz 2 Z 5: „Fristablauf eines befristeten Arbeitsverhältnisses, wenn vor dem befristeten Arbeitsverhältnis kein unbefristetes Arbeitsverhältnis mit demselben Arbeitgeber bestand“: Das Modell zählt nur das unmittelbar davor liegende unbefristete Verhältnis (die Eingabe sagt, ob eines bestand).
* § 23 Abs 1: „kann ... gewährt werden“ ist Ermessen; das Modell gibt nur die Möglichkeit als Wertung zurück (`Pensionsleistungen.vorschuss_moeglich_beispiele`).
* § 23 Abs 5 Satz 2: „entsprechend zu vermindern“: Das Modell vermindert auf die zu erwartende Leistung, wenn sie niedriger ist (`Pensionsleistungen.hoehe_beispiele`).
* § 23 Abs 5 Satz 3: Die 14-Tage-Frist für den Antrag ist eine Frist für eine Handlung der Partei. Ob § 33 Abs 2 AVG (Verfahrensfrist) oder Art 5 EuFrÜb (materiellrechtliche Frist) gilt, sagt das AlVG nicht; nach VwGH 95/18/0786 hängt es davon ab, ob die Frist verfahrens- oder materiellrechtlich ist (nur aus der Anmerkung in `Grundlagen.Fristende` übernommen, die Entscheidung selbst nicht gelesen). Das Modell rechnet beide Regeln und gibt `offen`, wo sie auseinandergehen (24. Dezember, Karfreitag); bei einem Ende an einem Samstag, Sonntag oder Feiertag rücken beide auf den nächsten Werktag (`Pensionsleistungen.rueckwirkend_beispiele`).
* § 23 Abs 7: Der festgelegte Prozentsatz (§ 42 Abs 1 und 5) liegt außerhalb dieses Pakets und ist Eingabe in Hundertstel Prozent (765 = 7,65 vH); eine Rundung nennt der Text nicht, das Ergebnis ist ein Bruch (`Pensionsleistungen.erstattung_beispiele`).
* § 23 Abs 6: „in der Höhe der von der regionalen Geschäftsstelle gewährten Leistung, mit Ausnahme der Krankenversicherungsbeiträge“: **Lesart:** Die Eingabe `gewaehrtEinschliesslichBeitraege` ist das Gewährte einschließlich der Krankenversicherungsbeiträge, die das Modell davon abzieht; wer die ausbezahlte Leistung ohne Beiträge eingibt, gibt die Beiträge mit null ein (`Pensionsleistungen.uebergang_beispiele`).

## Befunde

* **Ausschluss und Beendigungsarten der Korridorausnahme (`Pensionsleistungen.ausschluss_beispiele`, `Pensionsleistungen.beendigung_beispiele`, `Pensionsleistungen.korridor_beispiele`, `Pensionsleistungen.korridor_altfall_beispiele`).**
* **Vorläufige Leistung und Auslandsleistungen (`Pensionsleistungen.vorlaeufig_beispiele`, `Pensionsleistungen.ausland_beispiele`).**
* **Arbeitslosigkeit und Arbeitsfähigkeit beim Vorschuss (`Pensionsleistungen.angenommen_beispiele`, `Pensionsleistungen.vermutung_beispiele`, `Pensionsleistungen.zuerkennung_beispiele`, `Pensionsleistungen.vorschuss_moeglich_beispiele`).**
* **Ruhen, Höhe und Rückwirkung des Vorschusses (`Pensionsleistungen.ruht_beispiele`, `Pensionsleistungen.hoehe_beispiele`, `Pensionsleistungen.rueckwirkend_beispiele`, `Pensionsleistungen.erstattung_beispiele`).**
* **Legalzession (`Pensionsleistungen.uebergang_beispiele`, `Pensionsleistungen.uebergang_hoechstens`, `Pensionsleistungen.giltAlsLeistung_beispiele`).**

**Annahmen:** (1) Beträge sind Cent; der Ausgleichszulagenrichtsatz ist Eingabe. (2) Das Jahr der Korridorausnahme beginnt an einem Tag, den der Aufrufer nennt. (3) Gutachten und Bestätigungen des Pensionsversicherungsträgers sind feststehende Eingaben. (4) Die Zuerkennung (Abs 3) hängt notwendig an der Wartezeit und beim Versicherungsfall der geminderten Arbeitsfähigkeit an einem Gutachten. (5) Für die Übergangsregel des § 80 Abs 20 sind der Tag des Leistungsbezugsbeginns und die längste Unterbrechung in Tagen Eingaben.

## Mutationstest

Geprüft am 16. Dezember 2026 und erneut am 22. Dezember 2026 (Sätze in Hundertstel Prozent, umbenannte Eingaben; gleiche Zahlen) mit tools/mutiere.py (feste Mutationsarten in den Definitionen): 75 Mutanten, 74 gültig, 73 getötet, 1 überlebt, 1 ungültig (Fehler in einer Definition). Sätze ohne brechenden Mutanten: keine. Definitionen ohne Killer: keine. Überlebender (1), gleichwertig: vertauschte Argumente einer Kleene-Disjunktion in beendigungBegruenstigt. Die Kleene-Verknüpfungen der Wertungen sind nach ihrer Tabelle (Grundlagen/Wertung.lean) in beiden Argumenten vertauschbar.

Geprüft am 30. Dezember 2026 mit tools/mutiere.py für die geänderten Definitionen der Korridorausnahme und der Auslandsleistungen: 47 Mutanten, 45 gültig, 45 getötet, 0 überlebt, 2 ungültig (Fehler in einer Definition).

## Nicht modelliert

Keine Stelle ist ausgenommen; alle Stellen sind einer Definition oder einem Satz zugeordnet.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 22, 23 AlVG | `ausschluss_beispiele`, `beendigung_beispiele`, `korridor_beispiele`, `vorlaeufig_beispiele`, `ausland_beispiele`, `angenommen_beispiele`

namespace AustrianLawLean.AlVG.Pensionsleistungen

open AustrianLawLean.Grundlagen.Fristende

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## § 22: Ausschluss bei Pension -/

/-- Abs 1 Satz 1: Wer eine Leistung aus einem Versicherungsfall des Alters (APG, ASVG, GSVG, BSVG, FSVG), ein Sonderruhegeld nach dem NSchG oder einen
    Ruhegenuss aus einem Dienstverhältnis zu einer öffentlich-rechtlichen Körperschaft bezieht oder die Anspruchsvoraussetzungen für eine solche Pension
    erfüllt, hat keinen Anspruch auf Arbeitslosengeld. Hier: ob der Ausschluss besteht (vor Ausnahmen).
    @key art2p22/abs1/satz1 -/
def ausgeschlossen (altersleistungBezug sonderruhegeldBezug ruhegenussBezug anspruchsvoraussetzungenErfuellt : Bool) : Bool :=
  altersleistungBezug || sonderruhegeldBezug || ruhegenussBezug || anspruchsvoraussetzungenErfuellt

/-- Die Arten, wie die letzte Beschäftigung beendet wurde (Abs 1 Satz 2 Z 1 bis 6). -/
inductive Beendigung where
  /-- Z 1: Kündigung des Arbeitgebers. -/
  | kuendigungArbeitgeber
  /-- Z 2: berechtigter vorzeitiger Austritt. -/
  | berechtigterAustritt
  /-- Z 3: ungerechtfertigte oder sonstige unverschuldete Entlassung. -/
  | unverschuldeteEntlassung
  /-- Z 4: Lösung während der Probezeit. -/
  | probezeit
  /-- Z 5: Fristablauf eines befristeten Arbeitsverhältnisses; ob davor ein unbefristetes Arbeitsverhältnis mit demselben Arbeitgeber bestand. -/
  | fristablauf (davorUnbefristetBeimSelbenArbeitgeber : Bool)
  /-- Z 6: einvernehmliche Auflösung, mit den beiden Alternativen als Wertungen: Vertrauen auf fehlende Nachteile (lit a), nachweislich unzumutbare
      Abstandnahme (lit b). -/
  | einvernehmlich (vertrauenAufKeineNachteile abstandnahmeUnzumutbar : Wertung)
  /-- Jede andere Beendigung (etwa Kündigung durch den Arbeitnehmer, verschuldete Entlassung). -/
  | sonstige

/-- Abs 1 Satz 2 Z 1 bis 6: Ob die Art der Beendigung zu den begünstigten gehört. Die Aufzählung ist abschließend: Was nicht aufgezählt ist, gehört
    nicht dazu.
    @key art2p22/abs1/z1, art2p22/abs1/z2, art2p22/abs1/z3, art2p22/abs1/z4, art2p22/abs1/z5, art2p22/abs1/z6/satz1, art2p22/abs1/z6/lita, art2p22/abs1/z6/litb, art2p22/abs1/s1 -/
def beendigungBegruenstigt : Beendigung → Wertung
  | .kuendigungArbeitgeber => .ja
  | .berechtigterAustritt => .ja
  | .unverschuldeteEntlassung => .ja
  | .probezeit => .ja
  | .fristablauf davor => Wertung.ofBool (!davor)
  | .einvernehmlich a b => Wertung.oder a b
  | .sonstige => .nein

/-- § 80 Abs 20 Satz 2: Die Korridorausnahme gilt weiter für Ansprüche, deren Leistungsbezug bis Ablauf des 31. Dezember 2026
    begonnen hat und keine Unterbrechungen von mehr als 62 Tagen aufweist. `laengsteUnterbrechung` in Tagen (0 ohne
    Unterbrechung). -/
def korridorAltfall (bezugsbeginn : Datum) (laengsteUnterbrechung : Nat) : Bool :=
  Datum.le bezugsbeginn ⟨2026, 12, 31⟩ && decide (laengsteUnterbrechung ≤ 62)

/-- § 80 Abs 20: Ob § 22 Abs 1 Satz 2 am Tag `tag` anzuwenden ist: bis 31. Dezember 2026 immer, danach nur für Altfälle. -/
def korridorNochAnwendbar (tag : Datum) (altfall : Bool) : Bool := Datum.le tag ⟨2026, 12, 31⟩ || altfall

/-- Abs 1 Satz 2 (bis 31. Dezember 2026, für Altfälle nach § 80 Abs 20 weiter): Die Erfüllung der Anspruchsvoraussetzungen für eine Korridorpension steht dem Anspruch für den Zeitraum von einem Jahr nicht entgegen,
    längstens bis zur Erreichung der Anspruchsvoraussetzungen für eine vorzeitige Alterspension bei langer Versicherungsdauer, wenn die letzte
    Beschäftigung auf eine der Arten der Z 1 bis 6 beendet wurde. `beginn` ist der Beginn des Jahres (der Text nennt ihn nicht), `langeVersicherung` der Tag,
    an dem die Voraussetzungen der langen Versicherungsdauer erreicht werden (falls bekannt).
    @key art2p22/abs1/satz2 -/
def korridorAusnahme (beendigung : Beendigung) (beginn : Datum) (langeVersicherung : Option Datum) (tag : Datum) (altfall : Bool) :
    Wertung :=
  Wertung.und (beendigungBegruenstigt beendigung)
    (Wertung.ofBool (korridorNochAnwendbar tag altfall && Datum.le beginn tag
      && Datum.le tag (Datum.vortag (Datum.plusJahre beginn 1))
      && match langeVersicherung with
         | none => true
         | some d => Datum.lt tag d))

/-- Abs 2 Satz 1 und 2: Für die Zeit eines laufenden Verfahrens auf Zuerkennung einer Pension gebührt die Leistung nach dem AlVG nur vorläufig, wenn der
    Pensionsversicherungsträger bestätigt, dass eine Leistungspflicht dem Grunde nach binnen zwei Monaten nach dem Stichtag voraussichtlich nicht
    festgestellt werden kann.
    @key art2p22/abs2/satz1, art2p22/abs2/satz2 -/
def vorlaeufigGebuehrt (verfahrenLaeuft bestaetigung : Bool) : Bool := verfahrenLaeuft && bestaetigung

/-- Abs 3, nach dem Tag: Bis 31. Dezember 2026 schließen vergleichbare ausländische Leistungen oder Leistungen
    internationaler Organisationen beim Bezug aus, wenn sie der Ausgleichszulage nach inländischen Leistungen gleichgestellt
    sind oder insgesamt monatlich mindestens den Ausgleichszulagenrichtsatz erreichen (Beträge in Cent). Ab 1. Jänner 2027
    genügt der Bezug oder schon die Erfüllung der Anspruchsvoraussetzungen für eine vergleichbare Pensionsleistung, gleich
    wie hoch sie ist.
    @key art2p22/abs3 -/
def auslandsleistungSchliesstAus (tag : Datum) (bezug anspruchErfuellt gleichgestellt : Bool) (monatlich richtsatz : Nat) : Bool :=
  if Datum.le ⟨2027, 1, 1⟩ tag then bezug || anspruchErfuellt
  else bezug && (gleichgestellt || richtsatz ≤ monatlich)

/-! ## § 23: Vorschuss auf Pensionsleistungen und Legalzession -/

/-- Abs 4 Satz 2: Bei Personen ohne Entgeltanspruch aus einem aufrechten Dienstverhältnis und mit erschöpftem Krankengeld ist bei Beantragung einer Leistung
    nach Abs 1 Z 1 Arbeitslosigkeit anzunehmen.
    @key art2p23/abs4/satz2 -/
def arbeitslosAngenommen (keinEntgeltanspruch krankengeldErschoepft antragZ1 : Bool) : Bool :=
  keinEntgeltanspruch && krankengeldErschoepft && antragZ1

/-- Abs 4 Satz 3: Bis zum Vorliegen des Gutachtens ist davon auszugehen, dass Arbeitsfähigkeit nicht vorliegt, bei Personen, die nach Satz 2 als arbeitslos
    gelten, und bei Personen, deren Anspruch wegen Anstaltsunterbringung ruht und deren Krankengeld erschöpft ist, wenn sich die Person so rasch wie
    möglich der Begutachtung unterzieht.
    @key art2p23/abs4/satz3 -/
def arbeitsfaehigkeitVermutetFehlend (gilAlsArbeitslos anstaltRuhtKrankengeldErschoepft unterziehtSichRasch : Bool) : Bool :=
  (gilAlsArbeitslos || anstaltRuhtKrankengeldErschoepft) && unterziehtSichRasch

/-- Abs 3 und Abs 4 Satz 3: Ob die Arbeitsfähigkeit nicht vorliegt: nach dem Gutachten, solange keines vorliegt nach der Vermutung. -/
def arbeitsfaehigkeitFehlt (gutachten : Option Bool) (vermutung : Bool) : Bool :=
  match gutachten with
  | some b => b
  | none => vermutung

/-- Abs 3: Mit der Zuerkennung ist nur zu rechnen, wenn die Wartezeit erfüllt ist und, bei einer Leistung aus dem Versicherungsfall der geminderten
    Arbeitsfähigkeit oder der Erwerbsunfähigkeit, ein Gutachten erstellt wurde und anzunehmen ist, dass Arbeitsfähigkeit nicht vorliegt. Das Ergebnis ist
    `nein`, wenn eine dieser notwendigen Bedingungen fehlt; sonst entscheidet die Wertung der Umstände (Abs 2 Z 2).
    @key art2p23/abs3, art2p23/abs2/z2 -/
def zuerkennungZuRechnen (umstaende : Wertung) (wartezeit minderungOderUnfaehigkeit arbeitsfaehigkeitFehlt : Bool) : Wertung :=
  if wartezeit && (!minderungOderUnfaehigkeit || arbeitsfaehigkeitFehlt) then umstaende else .nein

/-- Abs 1 und Abs 2: Der Vorschuss kann gewährt werden, wenn die Zuerkennung beantragt ist, die übrigen Voraussetzungen vorliegen (abgesehen von
    Arbeitsfähigkeit, Arbeitswilligkeit und Arbeitsbereitschaft), mit der Zuerkennung zu rechnen ist und im Fall der Altersleistung (Abs 1 Z 2) die
    Bestätigung des Pensionsversicherungsträgers vorliegt. Das Ergebnis ist die Möglichkeit (die Gewährung steht im Ermessen).
    @key art2p23/abs1/satz1, art2p23/abs1/z1, art2p23/abs1/z2, art2p23/abs1/s1, art2p23/abs2/satz1, art2p23/abs2/z1, art2p23/abs2/z3 -/
def vorschussMoeglich (beantragt uebrigeVoraussetzungen : Bool) (zuerkennungZuRechnen : Wertung) (alterspension bestaetigung : Bool) : Wertung :=
  Wertung.und (Wertung.ofBool (beantragt && uebrigeVoraussetzungen && (!alterspension || bestaetigung))) zuerkennungZuRechnen

/-- Abs 4 Satz 1: Der Anspruch ruht entgegen § 16 Abs 1 lit c nicht während der Unterbringung in einer Heil- oder Pflegeanstalt und entgegen lit g nicht
    während des der regionalen Geschäftsstelle gemeldeten Aufenthalts im Ausland; die übrigen Ruhensgründe gelten.
    @key art2p23/abs4/satz1 -/
def ruhtBeiVorschuss (l : AlVG.Ruhen.Lage) (auslandGemeldet : Bool) : Bool :=
  AlVG.Ruhen.ruht { l with unterbringungAnstalt := false, auslandsaufenthalt := l.auslandsaufenthalt && !auslandGemeldet }

/-- Abs 5 Satz 1 und 2: Der Vorschuss beträgt das gebührende Arbeitslosengeld; ist auf Grund einer schriftlichen Mitteilung des Sozialversicherungsträgers
    bekannt, dass die zu erwartende Leistung niedriger sein wird, entsprechend weniger.
    @key art2p23/abs5/satz1, art2p23/abs5/satz2 -/
def vorschussHoehe (gebuehrend : Nat) (erwarteteLeistung : Option Nat) : Nat :=
  match erwarteteLeistung with
  | none => gebuehrend
  | some e => min gebuehrend e

/-- Abs 5 Satz 3: Im Fall der Altersleistung wird der Vorschuss rückwirkend ab dem Stichtag gewährt, wenn der Antrag binnen 14 Tagen nach Ausstellung der
    Bestätigung gestellt wurde (der Ausstellungstag zählt nicht mit). Fällt der letzte Tag auf einen Samstag, Sonntag oder Feiertag, rücken beide in Frage kommenden Regeln
    (§ 33 Abs 2 AVG, Art 5 EuFrÜb) auf den nächsten Werktag; am 24. Dezember und am Karfreitag gehen sie auseinander und das Ergebnis ist `offen`.
    @key art2p23/abs5/satz3 -/
def rueckwirkendAbStichtag (bestaetigung antrag : Datum) : Wertung :=
  rechtzeitigAvgOderArt5 (Datum.plusTage bestaetigung 14) antrag

/-- Abs 6: Der Anspruch auf die Leistung des Sozialversicherungsträgers geht für denselben Zeitraum in der Höhe der gewährten Leistung (ohne Krankenversicherungs-
    beiträge) auf den Bund über, sobald der Übergang geltend gemacht wird, aber nur bis zur Höhe der nachzuzahlenden Beträge (Legalzession). `gewaehrtEinschliesslichBeitraege`
    ist das Gewährte einschließlich der Krankenversicherungsbeiträge (Lesart der Eingabe); die Beiträge werden davon abgezogen.
    @key art2p23/abs6/satz1, art2p23/abs6/satz2, art2p22/abs2/satz3 -/
def uebergang (geltendGemacht : Bool) (gewaehrtEinschliesslichBeitraege krankenversicherungsbeitraege nachzuzahlen : Nat) : Nat :=
  if geltendGemacht then min (gewaehrtEinschliesslichBeitraege - krankenversicherungsbeitraege) nachzuzahlen else 0

/-- Abs 7: Die Träger der Krankenversicherung erstatten die aus der Arbeitslosenversicherung geleisteten Krankenversicherungsbeiträge mit dem festgelegten
    Prozentsatz von den Beträgen, die die Pensionsversicherungsträger nach Abs 6 rückerstattet haben. Das Ergebnis ist ein Bruch (Zähler, Nenner), weil der Text
    keine Rundung nennt; Beträge sind Cent und der Satz steht in Hundertstel Prozent (765 = 7,65 vH).
    @key art2p23/abs7 -/
def erstattungKrankenversicherung (rueckerstattet satzHundertstelProzent : Nat) : Nat × Nat :=
  (rueckerstattet * satzHundertstelProzent, 10000)

/-- Abs 8: Wird die Leistung nicht zuerkannt, gilt der Vorschuss als Arbeitslosengeld oder Notstandshilfe.
    @key art2p23/abs8 -/
def vorschussGiltAlsLeistung (zuerkannt : Bool) : Bool := !zuerkannt

/-! ## Beispiele und Sätze -/

/-- Befund: Der Ausschluss besteht bei jedem der vier Fälle für sich, nicht bei keinem. -/
theorem ausschluss_beispiele :
    ausgeschlossen false false false false = false ∧ ausgeschlossen true false false false = true ∧
    ausgeschlossen false true false false = true ∧ ausgeschlossen false false true false = true ∧
    ausgeschlossen false false false true = true := by decide

/-- Befund: Die Beendigungsarten der Z 1 bis 6: Kündigung, Austritt, Entlassung, Probezeit begünstigen; die Befristung nur ohne davor liegendes unbefristetes
    Verhältnis; die einvernehmliche Auflösung nach einer der beiden Alternativen; sonstige Beendigungen nicht. -/
theorem beendigung_beispiele :
    beendigungBegruenstigt .kuendigungArbeitgeber = .ja ∧ beendigungBegruenstigt .berechtigterAustritt = .ja ∧
    beendigungBegruenstigt .unverschuldeteEntlassung = .ja ∧ beendigungBegruenstigt .probezeit = .ja ∧
    beendigungBegruenstigt (.fristablauf false) = .ja ∧ beendigungBegruenstigt (.fristablauf true) = .nein ∧
    beendigungBegruenstigt (.einvernehmlich .ja .nein) = .ja ∧ beendigungBegruenstigt (.einvernehmlich .nein .ja) = .ja ∧
    beendigungBegruenstigt (.einvernehmlich .nein .nein) = .nein ∧ beendigungBegruenstigt (.einvernehmlich .offen .nein) = .offen ∧
    beendigungBegruenstigt (.einvernehmlich .offen .ja) = .ja ∧ beendigungBegruenstigt .sonstige = .nein := by decide

/-- Befund: Die Korridorausnahme gilt ein Jahr ab dem Beginn, längstens bis zur langen Versicherungsdauer, nur bei begünstigter Beendigung;
    ab 2027 nur noch für Altfälle. -/
theorem korridor_beispiele :
    korridorAusnahme .kuendigungArbeitgeber ⟨2026, 3, 1⟩ none ⟨2026, 3, 1⟩ false = .ja ∧
    korridorAusnahme .kuendigungArbeitgeber ⟨2026, 3, 1⟩ none ⟨2027, 2, 28⟩ true = .ja ∧
    korridorAusnahme .kuendigungArbeitgeber ⟨2026, 3, 1⟩ none ⟨2027, 2, 28⟩ false = .nein ∧
    korridorAusnahme .kuendigungArbeitgeber ⟨2026, 3, 1⟩ none ⟨2027, 3, 1⟩ true = .nein ∧
    korridorAusnahme .kuendigungArbeitgeber ⟨2026, 3, 1⟩ none ⟨2026, 2, 28⟩ true = .nein ∧
    korridorAusnahme .kuendigungArbeitgeber ⟨2026, 3, 1⟩ (some ⟨2026, 9, 1⟩) ⟨2026, 8, 31⟩ false = .ja ∧
    korridorAusnahme .kuendigungArbeitgeber ⟨2026, 3, 1⟩ (some ⟨2026, 9, 1⟩) ⟨2026, 9, 1⟩ false = .nein ∧
    korridorAusnahme .sonstige ⟨2026, 3, 1⟩ none ⟨2026, 6, 1⟩ true = .nein ∧
    korridorAusnahme (.einvernehmlich .offen .nein) ⟨2026, 3, 1⟩ none ⟨2026, 6, 1⟩ false = .offen ∧
    korridorAusnahme (.einvernehmlich .offen .nein) ⟨2026, 3, 1⟩ none ⟨2028, 6, 1⟩ true = .nein := by decide +kernel

/-- Befund (§ 80 Abs 20): Altfall ist, wessen Leistungsbezug bis 31. Dezember 2026 begonnen hat und höchstens 62 Tage
    unterbrochen war; ab 1. Jänner 2027 gilt die Ausnahme nur noch für ihn. -/
theorem korridor_altfall_beispiele :
    korridorAltfall ⟨2026, 12, 31⟩ 0 = true ∧ korridorAltfall ⟨2027, 1, 1⟩ 0 = false ∧
    korridorAltfall ⟨2026, 5, 1⟩ 62 = true ∧ korridorAltfall ⟨2026, 5, 1⟩ 63 = false ∧
    korridorNochAnwendbar ⟨2026, 12, 31⟩ false = true ∧ korridorNochAnwendbar ⟨2027, 1, 1⟩ false = false ∧
    korridorNochAnwendbar ⟨2027, 1, 1⟩ true = true := by decide +kernel

/-- Befund: Die vorläufige Leistung braucht das laufende Verfahren und die Bestätigung. -/
theorem vorlaeufig_beispiele :
    vorlaeufigGebuehrt true true = true ∧ vorlaeufigGebuehrt true false = false ∧
    vorlaeufigGebuehrt false true = false ∧ vorlaeufigGebuehrt false false = false := by decide

/-- Befund: Bis 2026 schließen ausländische Leistungen beim Bezug aus, wenn sie gleichgestellt sind oder den Richtsatz
    erreichen; ab 2027 schon Bezug oder erfüllte Voraussetzungen, auch bei einem Cent. -/
theorem ausland_beispiele :
    auslandsleistungSchliesstAus ⟨2026, 12, 31⟩ true false true 0 100000 = true ∧
    auslandsleistungSchliesstAus ⟨2026, 12, 31⟩ true false false 100000 100000 = true ∧
    auslandsleistungSchliesstAus ⟨2026, 12, 31⟩ true false false 99999 100000 = false ∧
    auslandsleistungSchliesstAus ⟨2026, 12, 31⟩ false true true 100001 100000 = false ∧
    auslandsleistungSchliesstAus ⟨2027, 1, 1⟩ true false false 1 100000 = true ∧
    auslandsleistungSchliesstAus ⟨2027, 1, 1⟩ false true false 0 100000 = true ∧
    auslandsleistungSchliesstAus ⟨2027, 1, 1⟩ false false true 200000 100000 = false := by decide +kernel

/-- Befund: Arbeitslosigkeit gilt als angenommen nur bei allen drei Voraussetzungen. -/
theorem angenommen_beispiele :
    arbeitslosAngenommen true true true = true ∧ arbeitslosAngenommen false true true = false ∧
    arbeitslosAngenommen true false true = false ∧ arbeitslosAngenommen true true false = false := by decide

/-- Befund: Die Vermutung fehlender Arbeitsfähigkeit gilt nur, wenn sich die Person rasch begutachten lässt, und nur bis zum Gutachten. -/
theorem vermutung_beispiele :
    arbeitsfaehigkeitVermutetFehlend true false true = true ∧ arbeitsfaehigkeitVermutetFehlend false true true = true ∧
    arbeitsfaehigkeitVermutetFehlend true true false = false ∧ arbeitsfaehigkeitVermutetFehlend false false true = false ∧
    arbeitsfaehigkeitFehlt (some false) true = false ∧ arbeitsfaehigkeitFehlt (some true) false = true ∧
    arbeitsfaehigkeitFehlt none true = true ∧ arbeitsfaehigkeitFehlt none false = false := by decide

/-- Befund: Die Zuerkennung ist nur bei erfüllter Wartezeit und, bei Minderung, mit Gutachten zu erwarten; ein Nein schlägt offen. -/
theorem zuerkennung_beispiele :
    zuerkennungZuRechnen .ja true false false = .ja ∧
    zuerkennungZuRechnen .ja true true true = .ja ∧
    zuerkennungZuRechnen .ja true true false = .nein ∧
    zuerkennungZuRechnen .ja false false false = .nein ∧
    zuerkennungZuRechnen .offen true false false = .offen ∧
    zuerkennungZuRechnen .offen false false false = .nein ∧
    zuerkennungZuRechnen .nein true false false = .nein := by decide

/-- Befund: Der Vorschuss ist nur möglich bei Antrag und übrigen Voraussetzungen, bei Altersleistung zusätzlich mit Bestätigung. -/
theorem vorschuss_moeglich_beispiele :
    vorschussMoeglich true true .ja false false = .ja ∧
    vorschussMoeglich true true .ja true true = .ja ∧
    vorschussMoeglich true true .ja true false = .nein ∧
    vorschussMoeglich false true .ja false false = .nein ∧
    vorschussMoeglich true false .ja false false = .nein ∧
    vorschussMoeglich true true .offen false false = .offen ∧
    vorschussMoeglich true true .nein false false = .nein ∧
    vorschussMoeglich true false .offen false false = .nein := by decide

/-- Befund: Die Ruhensgründe der Anstaltsunterbringung und des gemeldeten Auslandsaufenthalts entfallen, die anderen nicht. -/
theorem ruht_beispiele :
    ruhtBeiVorschuss { AlVG.Ruhen.Lage.keine with unterbringungAnstalt := true } false = false ∧
    ruhtBeiVorschuss { AlVG.Ruhen.Lage.keine with auslandsaufenthalt := true } true = false ∧
    ruhtBeiVorschuss { AlVG.Ruhen.Lage.keine with auslandsaufenthalt := true } false = true ∧
    ruhtBeiVorschuss { AlVG.Ruhen.Lage.keine with dienst := true } true = true ∧
    ruhtBeiVorschuss { AlVG.Ruhen.Lage.keine with krankengeldOderWochengeld := true, unterbringungAnstalt := true } true = true ∧
    ruhtBeiVorschuss AlVG.Ruhen.Lage.keine true = false := by decide

/-- Befund: Die Höhe des Vorschusses: das gebührende Arbeitslosengeld, bei bekannter niedrigerer Leistung diese. -/
theorem hoehe_beispiele :
    vorschussHoehe 3000 none = 3000 ∧ vorschussHoehe 3000 (some 2000) = 2000 ∧ vorschussHoehe 3000 (some 4000) = 3000 := by decide

/-- Befund: Rückwirkend ab dem Stichtag, wenn der Antrag binnen 14 Tagen nach der Bestätigung gestellt wird. Fällt der 14. Tag auf einen Sonntag
    (Bestätigung am 1. 3. 2026), gilt der Montag, 16. 3., nach beiden Regeln; bei Bestätigung am Samstag, 19. 12. 2026, läuft die Frist bis Montag, 4. 1. 2027. Fällt er auf
    den 24. Dezember (Bestätigung am 10. 12. 2026), ist ein Antrag am 28. 12. offen: nach § 33 Abs 2 AVG rechtzeitig (Montag), nach Art 5 EuFrÜb zu spät; am 24. 12. ja, am 29. 12. nein.
    Ebenso beim Karfreitag (Bestätigung am 20. 3. 2026, der 3. 4.): am 3. 4. ja, bis 7. 4. offen, am 8. 4. nein. Ein Werktag als 14. Tag bleibt unverschoben
    (Bestätigung am 20. 2. 2026: der 6. 3. ist noch fristgerecht, der 7. nicht). -/
theorem rueckwirkend_beispiele :
    rueckwirkendAbStichtag ⟨2026, 3, 1⟩ ⟨2026, 3, 16⟩ = .ja ∧
    rueckwirkendAbStichtag ⟨2026, 3, 1⟩ ⟨2026, 3, 17⟩ = .nein ∧
    rueckwirkendAbStichtag ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ = .ja ∧
    rueckwirkendAbStichtag ⟨2026, 12, 19⟩ ⟨2027, 1, 4⟩ = .ja ∧
    rueckwirkendAbStichtag ⟨2026, 12, 19⟩ ⟨2027, 1, 5⟩ = .nein ∧
    rueckwirkendAbStichtag ⟨2026, 3, 20⟩ ⟨2026, 4, 3⟩ = .ja ∧
    rueckwirkendAbStichtag ⟨2026, 3, 20⟩ ⟨2026, 4, 7⟩ = .offen ∧
    rueckwirkendAbStichtag ⟨2026, 3, 20⟩ ⟨2026, 4, 8⟩ = .nein ∧
    rueckwirkendAbStichtag ⟨2026, 12, 10⟩ ⟨2026, 12, 24⟩ = .ja ∧
    rueckwirkendAbStichtag ⟨2026, 12, 10⟩ ⟨2026, 12, 28⟩ = .offen ∧
    rueckwirkendAbStichtag ⟨2026, 12, 10⟩ ⟨2026, 12, 29⟩ = .nein ∧
    rueckwirkendAbStichtag ⟨2026, 2, 20⟩ ⟨2026, 3, 6⟩ = .ja ∧
    rueckwirkendAbStichtag ⟨2026, 2, 20⟩ ⟨2026, 3, 7⟩ = .nein := by decide +kernel

/-- Befund: Die Erstattung ist der Prozentsatz der rückerstatteten Beträge, ohne Rundung als Bruch. -/
theorem erstattung_beispiele :
    erstattungKrankenversicherung 10000 765 = (7650000, 10000) ∧ erstattungKrankenversicherung 0 765 = (0, 10000) ∧
    erstattungKrankenversicherung 10000 0 = (0, 10000) := by decide

/-- Befund: Der Übergang: nur nach Geltendmachung, ohne Krankenversicherungsbeiträge, höchstens in Höhe der Nachzahlung. -/
theorem uebergang_beispiele :
    uebergang true 5000 500 10000 = 4500 ∧ uebergang true 5000 500 3000 = 3000 ∧
    uebergang false 5000 500 10000 = 0 ∧ uebergang true 5000 0 4500 = 4500 ∧
    uebergang true 500 5000 10000 = 0 := by decide

/-- Befund: Der Übergang überschreitet weder die Nachzahlung noch die gewährte Leistung. -/
theorem uebergang_hoechstens (g : Bool) (gewaehrtEinschliesslichBeitraege kv nachzuzahlen : Nat) :
    uebergang g gewaehrtEinschliesslichBeitraege kv nachzuzahlen ≤ nachzuzahlen ∧
    uebergang g gewaehrtEinschliesslichBeitraege kv nachzuzahlen ≤ gewaehrtEinschliesslichBeitraege := by
  unfold uebergang
  split <;> omega

/-- Befund: Wird die Leistung nicht zuerkannt, gilt der Vorschuss als Leistung nach dem AlVG. -/
theorem giltAlsLeistung_beispiele : vorschussGiltAlsLeistung false = true ∧ vorschussGiltAlsLeistung true = false := by decide

end AustrianLawLean.AlVG.Pensionsleistungen

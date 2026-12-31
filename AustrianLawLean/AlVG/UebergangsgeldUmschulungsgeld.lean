import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.AVG.Fristen

/-!
# Übergangsgeld nach Altersteilzeit und Umschulungsgeld (Art. 2 §§ 39 und 39b AlVG)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, Arbeitslosenversicherungsgesetz 1977 (AlVG, Gesetzesnummer `10008407`): Art. 2 § 39 (`NOR40138037`), Art. 2 § 39b (`NOR40269862`).

Zum 1. Jänner 2027 (BGBl. I Nr. 62/2026, `NOR40280224`, § 79 Abs 193) verlängert § 39b Abs 6 Satz 2 die Aussetzung der
Valorisierung: „In den Jahren 2026 bis einschließlich 2028 erfolgt keine Valorisierung mit dem Anpassungsfaktor (§ 108f
ASVG).“

§ 39 AlVG gibt Personen mit einer Altersteilzeitvereinbarung nach § 27, die vor dem 1. Jänner 2013 wirksam geworden ist, ein Übergangsgeld in Höhe des Arbeitslosengeldes, wenn sie nach dem Ende des Dienstverhältnisses arbeitslos sind und wegen geänderter pensionsrechtlicher Voraussetzungen noch keine Pensionsleistung erhalten; die regionale Geschäftsstelle kann sie für eine bestimmte Zeit von der ständigen Arbeitsbereitschaft befreien. § 39b AlVG gibt Personen mit bescheidmäßig festgestelltem Rechtsanspruch auf berufliche Rehabilitation (§ 253e ASVG) das Umschulungsgeld: Anspruchsbeginn nach vier Wochen, Höhe (Arbeitslosengeld in der Planung, um 22 vH erhöhter Grundbetrag ab der ersten Maßnahme, Mindestbetrag), Mitwirkungspflicht mit der Sanktion des § 10 Abs 1 Z 2, die ausgeschlossenen Bestimmungen und die Valorisierung. Die Verweise auf Bestimmungen des Abschnitts 1 (etwa § 23 Abs 6, § 10) sind nicht nachgebildet; das Arbeitslosengeld selbst steht im Modul `AlVG.Arbeitslosengeld`, die übrigen Module des Pakets 1 (Zumutbarkeit, Sanktionen, Pensionsleistungen, Altersteilzeitgeld) gehören zum AlVG-Paket 1 und sind hier weder importiert noch verlinkt; sie werden nur im Text genannt.

Zitate:
* **Art. 2 § 39 AlVG:**
  * § 39 Abs 1 Satz 1: „Personen, die eine Altersteilzeitvereinbarung im Sinne des § 27 dieses Bundesgesetzes abgeschlossen haben, die vor dem 1. Jänner 2013 wirksam geworden ist, haben bis zur Erfüllung der Voraussetzungen für eine Alterspension Anspruch auf ein Übergangsgeld, wenn sie nach Ende des Dienstverhältnisses arbeitslos im Sinne des § 12 (allenfalls mit Ausnahme des Abs. 3 lit. f) sind und wegen einer Änderung der pensionsrechtlichen Voraussetzungen noch nicht die Anspruchsvoraussetzungen für eine Leistung aus der gesetzlichen Pensionsversicherung erfüllen.“
  * § 39 Abs 1 Satz 2: „Dies gilt auch dann, wenn der Arbeitgeber nur deshalb kein Altersteilzeitgeld gemäß § 27 erhalten hat, weil das der verringerten Arbeitszeit entsprechende Entgelt die Höchstbeitragsgrundlage überschritten hat.“
  * § 39 Abs 1 Satz 3: „Wenn keine Aussicht auf eine Wiedereingliederung in den Arbeitsmarkt in absehbarer Zeit besteht, kann die regionale Geschäftsstelle im Rahmen der Richtlinie des Arbeitsmarktservice (§ 38b AMSG) nach Anhörung des Regionalbeirates festlegen, dass solche Personen sich für eine bestimmte Zeit nicht ständig zur Aufnahme und Ausübung einer Beschäftigung bereithalten (§ 7 Abs. 3 Z 1) müssen.“
  * § 39 Abs 1 Satz 4: „Während dieser Zeit sind § 49 (Kontrollmeldungen) und § 16 Abs. 1 lit. g (Ruhen bei Auslandsaufenthalt) nicht anzuwenden.“
  * § 39 Abs 1 Satz 5: „Die regionale Geschäftsstelle hat für diese Personen nach Anhörung des Regionalbeirates festzulegen, dass sie der Arbeitsvermittlung wieder ständig zur Verfügung stehen müssen, wenn begründete Aussicht auf eine Wiedereingliederung in den Arbeitsmarkt besteht.“
  * § 39 Abs 2: „Das Übergangsgeld nach Altersteilzeit gebührt in der Höhe des Arbeitslosengeldes.“
  * § 39 Abs 3: „§ 23 (Bevorschussung von Leistungen aus der Pensionsversicherung) ist mit der Maßgabe anzuwenden, dass das Übergangsgeld nach Altersteilzeit an die Stelle des Arbeitslosengeldes tritt.“
  * § 39 Abs 4 Satz 1: „Für den Fortbezug von Übergangsgeld nach Altersteilzeit gilt § 19 Abs. 1 mit der Maßgabe, dass an die Stelle des Arbeitslosengeldes das Übergangsgeld nach Altersteilzeit tritt.“
  * § 39 Abs 4 Satz 2: „Im Übrigen gelten für das Übergangsgeld nach Altersteilzeit die für das Arbeitslosengeld festgelegten Bestimmungen.“
  * § 39 Abs 5: „Soweit in anderen Rechtsvorschriften keine gesonderten Regelungen für das Übergangsgeld nach Altersteilzeit getroffen wurden, sind die für das Arbeitslosengeld getroffenen Regelungen oder auf das Arbeitslosengeld bezogenen Regelungen auch auf das Übergangsgeld nach Altersteilzeit anzuwenden.“
* **Art. 2 § 39b AlVG:**
  * § 39b Abs 1 Satz 1: „Personen, für die bescheidmäßig festgestellt wurde, dass ein Rechtsanspruch auf berufliche Maßnahmen der Rehabilitation nach § 253e ASVG (§ 270a ASVG, § 276e ASVG) besteht, haben Anspruch auf Umschulungsgeld, wenn sie zur aktiven Teilnahme an für sie in Betracht kommenden beruflichen Maßnahmen der Rehabilitation bereit sind, bis zur Beendigung dieser Maßnahmen, längstens bis zum Monatsende nach Beendigung der letzten Maßnahme.“
  * § 39b Abs 1 Satz 2: „Das Umschulungsgeld gebührt ab der Feststellung des Pensionsversicherungsträgers, wenn die Geltendmachung binnen vier Wochen danach erfolgt, andernfalls erst ab Geltendmachung.“
  * § 39b Abs 1 Satz 3: „Wenn das Arbeitsmarktservice zur begründeten Auffassung gelangt, dass die Realisierbarkeit beruflicher Maßnahmen der Rehabilitation nicht oder nicht mehr gegeben ist, so gebührt das Umschulungsgeld bis zur neuerlichen Entscheidung des Pensionsversicherungsträgers.“
  * § 39b Abs 1 Satz 4: „Wird eine Leistung des Pensionsversicherungsträgers zuerkannt, so tritt ein Übergang des Anspruches gemäß § 23 Abs. 6 ein.“
  * § 39b Abs 2 Satz 1: „Die beruflichen Maßnahmen der Rehabilitation sind im Rahmen der Feststellung gemäß § 367 Abs. 4 Z 1 und § 253e Abs. 7 ASVG zu gestalten.“
  * § 39b Abs 2 Satz 2: „Einvernehmlich kann davon unter besonderer Berücksichtigung der Nachfrage nach qualifizierten Arbeitskräften auf dem regionalen Arbeitsmarkt und ihrer Eignung für die betroffenen Personen abgewichen werden.“
  * § 39b Abs 3 Satz 1: „Personen, die Umschulungsgeld beziehen, sind verpflichtet, bei der Auswahl, Planung und Durchführung der beruflichen Maßnahmen der Rehabilitation aktiv mitzuwirken.“
  * § 39b Abs 3 Satz 2: „Personen, die dieser Verpflichtung ohne wichtigen Grund nicht nachkommen, erfüllen den Tatbestand des § 10 Abs. 1 Z 2.“
  * § 39b Abs 3 Satz 3: „§ 10 Abs. 1 ist mit der Maßgabe anzuwenden, dass an die Stelle des Anspruches auf Arbeitslosengeld der Anspruch auf Umschulungsgeld tritt.“
  * § 39b Abs 3 Satz 4: „§ 10 Abs. 3 ist mit der Maßgabe anzuwenden, dass ein berücksichtigungswürdigender Fall auch dann vorliegt, wenn eine Ausbildung nach kurzer Unterbrechung fortgesetzt wird und der Ausbildungserfolg durch die Unterbrechung nicht gefährdet ist.“
  * § 39b Abs 3 Satz 5: „§ 10 Abs. 4 ist mit der Maßgabe anzuwenden, dass an die Stelle des Anspruches auf Arbeitslosengeld der Anspruch auf Umschulungsgeld tritt.“
  * § 39b Abs 4 Satz 1: „Das Umschulungsgeld gebührt in der Phase der Auswahl und Planung der beruflichen Maßnahmen der Rehabilitation in der Höhe des Arbeitslosengeldes und ab der Teilnahme an der ersten Maßnahme der beruflichen Rehabilitation in der Höhe des um 22 vH erhöhten Grundbetrages des Arbeitslosengeldes zuzüglich allfälliger Familienzuschläge, mindestens jedoch in der Höhe eines Dreißigstels des monatlichen Existenzminimums gemäß § 291a Abs. 2 Z 1 EO, kaufmännisch gerundet auf einen Cent.“
  * § 39b Abs 4 Satz 2: „Kann eine begonnene Maßnahme, obwohl keine Pflichtverletzung vorliegt, nicht mehr fortgesetzt werden oder liegt zwischen mehreren Maßnahmen aus organisatorischen Gründen ein schulungsfreier Zeitraum, so gebührt das Umschulungsgeld weiterhin in der bisherigen Höhe.“
  * § 39b Abs 4 Satz 3: „Kann nach einer Pflichtverletzung gemäß Abs. 3 eine begonnene Maßnahme nicht mehr fortgesetzt werden, so gebührt das Umschulungsgeld nach Ende des Anspruchsverlustes bis zur Teilnahme an der nächsten beruflichen Maßnahme der Rehabilitation nur in Höhe des Arbeitslosengeldes.“
  * § 39b Abs 5 Satz 1: „Im Übrigen sind auf das Umschulungsgeld die für das Arbeitslosengeld geltenden Bestimmungen mit der Maßgabe anzuwenden, dass an die Stelle des Arbeitslosengeldes das Umschulungsgeld tritt.“
  * § 39b Abs 5 Satz 2: „§ 7 Abs. 1 Z 2 und Z 3, Abs. 3 Z 1, Abs. 4 und Abs. 8, § 8 Abs. 1 erster Satz und Abs. 4, § 9, § 10 Abs. 1 Z 1, Z 3 und Z 4 sowie Abs. 2, § 11, § 12 Abs. 3 lit. f, § 13, § 14, § 15, § 16 Abs. 1 lit. p, § 18, § 19 und § 23 Abs. 1 bis 5 sind jedoch nicht anzuwenden.“
  * § 39b Abs 5 Satz 3: „§ 7 Abs. 7 gilt mit der Maßgabe, dass das wöchentliche Mindeststundenausmaß für die Bereithaltung zur Teilnahme an der Auswahl, Planung und Durchführung der beruflichen Maßnahmen der Rehabilitation gilt.“
  * § 39b Abs 5 Satz 4: „§ 12 Abs. 1 Z 1 ist bei Personen, die aus einem aufrechten Dienstverhältnis keinen Entgeltanspruch mehr haben und deren Anspruch auf eine Geldleistung der Krankenversicherung erschöpft ist, nicht anzuwenden.“
  * § 39b Abs 6 Satz 1: „Der um 22 vH erhöhte Grundbetrag des Arbeitslosengeldes gemäß Abs. 4 ist für die Dauer der Teilnahme an Maßnahmen der beruflichen Rehabilitation jährlich mit Wirksamkeit ab 1. Jänner mit dem Anpassungsfaktor des betreffenden Kalenderjahres (§ 108f ASVG) zu vervielfachen.“
  * § 39b Abs 6 Satz 2: „In den Jahren 2026 und 2027 erfolgt keine Valorisierung mit dem Anpassungsfaktor (§ 108f ASVG).“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer, Normen „AlVG §39“ und „AlVG §39b“ (der Vorschlag des Vorbereitungswerkzeugs fand nichts und wurde ersetzt): § 39 (2 Treffer), § 39b (0 Treffer, das heißt nur: unter dieser Norm ist im RIS nichts verzeichnet). Nicht abgefragt: VwGH und VfGH.
* **RS0109050** (`ECLI:AT:OGH0002:1997:RS0109050`, 10ObS189/97k; 9ObA216/97y; 9ObA271/98p; 1999-02-10), Normen im RIS: § 12 Abs 1, § 12 Abs 6, § 39 Abs 4: »Arbeitslosigkeit setzt voraus, daß das Beschäftigungsverhältnis beendet wurde. Die Beendigung des Arbeitsverhältnisses beziehungsweise die Auflösung des Arbeitsvertrages ist für die Erfüllung des Tatbestandes Arbeitslosigkeit nicht wesentlich. Es ist von einem eigenständigen Begriff des Beschäftigungsverhältnisses im AlVG auszugehen, wobei zwischen vertragsrechtlicher und versicherungsrechtlicher Beendigung des Beschäftigungsverhältnisses unterschieden werden muß.« Der Rechtssatz betrifft den Begriff der Arbeitslosigkeit nach § 12. § 39 Abs 1 Satz 1 verlangt Arbeitslosigkeit „nach Ende des Dienstverhältnisses“; das Modell führt die Arbeitslosigkeit als Wertung (`UebergangsgeldUmschulungsgeld.Lage39.arbeitslos`) und das Ende des Dienstverhältnisses als eigene Tatsache; die Unterscheidung des Rechtssatzes zwischen vertragsrechtlicher und versicherungsrechtlicher Beendigung bleibt in der Wertung (gelesen).
* **RS0106995** (`ECLI:AT:OGH0002:1996:RS0106995`, 4Ob2233/96b; 1996-09-17), Norm im RIS: § 39 Abs 1 Z 2: »Sobald eine geeignete Unterbringungsmöglichkeit für das Kleinkind vorhanden ist, hat das Interesse der Allgemeinheit, diese Sozialausgabe (Sondernotstandshilfe für Mütter oder Väter) einzusparen, Vorrang vor den Bedürfnissen des Kleinkindes.« Der Rechtssatz handelt von der Sondernotstandshilfe; die geltende Fassung des § 39 handelt vom Übergangsgeld nach Altersteilzeit. Er betrifft nach seinem Wortlaut eine frühere Fassung dieser Nummer und wird nicht auf die geltende übertragen (gelesen, nicht modelliert).

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 39 Abs 1 Satz 1 verlangt eine Altersteilzeitvereinbarung „im Sinne des § 27“; Satz 2 sagt, dass der Anspruch auch besteht, wenn der Arbeitgeber „nur deshalb“ kein Altersteilzeitgeld erhalten hat, weil das Entgelt die Höchstbeitragsgrundlage überschritten hat. Fehlt das Altersteilzeitgeld aus einem anderen Grund, sagt der Text nichts; das Modell gibt dann `offen` (`UebergangsgeldUmschulungsgeld.satz2_unerheblich`, `UebergangsgeldUmschulungsgeld.anderer_grund_offen`).
* § 39 Abs 1 Satz 3 bis 5: Ob die Befreiung von der Arbeitsbereitschaft die Wirkung der Festlegung ist oder schon der Umstand fehlender Aussicht, sagt der Text nicht; das Modell lässt die Wirkung erst mit der Festlegung der Geschäftsstelle eintreten. Satz 5 sagt „hat festzulegen“; das Modell führt die Pflicht der Geschäftsstelle als Wertung (`UebergangsgeldUmschulungsgeld.festlegung_beispiele`).
* § 39b Abs 1 Satz 1: „bis zur Beendigung dieser Maßnahmen, längstens bis zum Monatsende nach Beendigung der letzten Maßnahme“: „längstens“ ist eine Obergrenze; das Modell gibt für die Tage nach dem Ende der letzten Maßnahme bis zu dieser Obergrenze `offen`, nicht `ja`. Es liest den Monat, in dem die letzte Maßnahme endet; die Lesart „Ende des folgenden Monats“ gäbe einen späteren Endtag (`UebergangsgeldUmschulungsgeld.monatsende_beispiele`).
* § 39b Abs 1 Satz 2: Eine Geltendmachung vor der Feststellung des Pensionsversicherungsträgers erwähnt der Text nicht; das Modell lässt den Anspruch ab der Feststellung beginnen. Die Vier-Wochen-Frist läuft im Verfahren vor dem Arbeitsmarktservice und wird nach § 33 Abs 2 AVG auf den nächsten Werktag verschoben (`UebergangsgeldUmschulungsgeld.beginn_beispiele`).
* § 39b Abs 1 Satz 3: „bis zur neuerlichen Entscheidung“: Das Modell lässt den Anspruch am Tag der Entscheidung enden (letzter Anspruchstag ist der Vortag).
* § 39b Abs 3 Satz 4: „auch dann“ ist eine hinreichende Bedingung; für andere Fälle gilt § 10 Abs 3 unverändert, das Modell gibt dann `offen`, nicht `nein` (`UebergangsgeldUmschulungsgeld.beruecksichtigung_beispiele`).
* § 39b Abs 4 Satz 1: „mindestens jedoch in der Höhe eines Dreißigstels des monatlichen Existenzminimums“ steht im Satzteil zur Teilnahme; das Modell wendet den Mindestbetrag nur in der Stufe der Teilnahme an (nicht in der Planungsphase und nicht nach Satz 3; Satz 2 behält die bisherige Höhe, also auch den bisherigen Mindestbetrag); die Gegenlesart bezöge ihn auf den ganzen Satz (`UebergangsgeldUmschulungsgeld.mindestbetrag_greift`).
* § 39b Abs 6 Satz 1: Die Valorisierung vervielfacht nur den um 22 vH erhöhten Grundbetrag, nicht die Familienzuschläge und nicht den Mindestbetrag; der Anpassungsfaktor ist der für das Jahr wirksame (Eingabe, in Tausendsteln), in den Jahren 2026 bis 2028 gilt der Faktor 1 (`UebergangsgeldUmschulungsgeld.valorisierung_beispiele`).
* § 39b Abs 4 Satz 1: „in der Höhe des Arbeitslosengeldes“: Das Modell rechnet Grundbetrag und Familienzuschläge zusammen. „Kaufmännisch gerundet auf einen Cent“ bezieht das Modell auf den Gesamtbetrag am Ende (`UebergangsgeldUmschulungsgeld.hoehe_beispiele`).
* § 39b Abs 6 Satz 1: Eine Rundung des vervielfachten Betrags nennt der Text nicht; das Modell gibt das Ergebnis in Tausendstel Cent (`UebergangsgeldUmschulungsgeld.valorisierung_beispiele`). Der Anpassungsfaktor (§ 108f ASVG) ist Eingabe.

## Befunde

* **Anspruch auf Übergangsgeld: feststehende Mängel schlagen offene Wertungen; Satz 2 ist unerheblich für die Vereinbarung (`UebergangsgeldUmschulungsgeld.anspruch39_beispiele`, `UebergangsgeldUmschulungsgeld.satz2_unerheblich`).**
* **Befreiung von der Arbeitsbereitschaft und ihre Wirkung auf die §§ 49 und 16 (`UebergangsgeldUmschulungsgeld.festlegung_beispiele`).**
* **Anspruch auf Umschulungsgeld: Beginn mit Frist von vier Wochen, Ende mit Monatsende, Fortzahlung bis zur neuen Entscheidung (`UebergangsgeldUmschulungsgeld.beginn_beispiele`, `UebergangsgeldUmschulungsgeld.anspruch39b_beispiele`).**
* **Höhe in den Stufen Planung, Teilnahme, Unterbrechung und nach Pflichtverletzung, mit Mindestbetrag (`UebergangsgeldUmschulungsgeld.hoehe_beispiele`, `UebergangsgeldUmschulungsgeld.mindestbetrag_greift`).**
* **Ausgeschlossene Bestimmungen (§ 23 Abs 1 bis 5, nicht Abs 6) (`UebergangsgeldUmschulungsgeld.ausschluss_beispiele`).**
* **Valorisierung mit Aussetzung 2026 bis 2028 (`UebergangsgeldUmschulungsgeld.valorisierung_beispiele`).**

**Annahmen:** (1) Beträge sind Cent je Tag, der Anpassungsfaktor steht in Tausendsteln. (2) Ob eine Altersteilzeitvereinbarung nach § 27 vorliegt, ob die Person arbeitslos nach § 12 ist, ob der pensionsrechtliche Hinderungsgrund auf einer Rechtsänderung beruht und ob Bereitschaft zur Teilnahme besteht, ist Wertung. (3) Die Frist des § 39b Abs 1 Satz 2 ist eine Verfahrensfrist (Verschiebung nach § 33 Abs 2 AVG); das Monatsende des Satzes 1 und der Stichtag 1. Jänner 2013 sind feste Tage ohne Verschiebung. (4) Das Existenzminimum nach § 291a Abs 2 Z 1 EO ist Eingabe (monatlich, Cent).

## Mutationstest

Geprüft am 16. Dezember 2026 mit tools/mutiere.py (feste Mutationsarten in den Definitionen), nach der Überarbeitung aus der Prüfung: 256 Mutanten, 209 gültig, 204 getötet, 5 überlebt, 47 ungültig (Fehler in einer Definition). Die Tabelle `ausgeschlosseneStellen` ist in `ausschluss_tabelle` ein zweites Mal aus dem Wortlaut abgeschrieben und bindet so jede Zahl und Teilbezeichnung; große Eingaben (`hoehe_grosse_eingaben`) binden die Zahlen von `erhoehterBetragMit`. Sätze ohne brechenden Mutanten: `uebergangsgeld_wie_arbeitslosengeld`, `monatsende_beispiele`; Definitionen ohne gültigen Mutanten: `uebergangsgeldTag`, `wiederVerfuegbarkeitGeboten`, `monatsende`, `nichtAnzuwenden`; alle von Hand mutiert (Betrag plus 1, Wertung verneint, Tag auf 28 gesetzt, „alle“ statt „irgendeine“): getötet. Definitionen ohne Killer: keine. Überlebende: `befreiungZulaessig`, `anspruchAm`, `abweichungZulaessig`, `beruecksichtigungswuerdigNachSatz4`, Argumente von `Wertung.und` vertauscht: gleichwertig, weil `Wertung.und` kommutativ ist; `erhoehterBetragMit`, 150000 zu 150001: gleichwertig, weil der Zähler vor der Rundung immer gerade ist (366 mal Grundbetrag mal Faktor plus 300000 mal Zuschläge bzw. 10000 mal Existenzminimum, dazu 150000), die beiden Rundungen sich nur bei einem Zähler mit Rest 149999 modulo 300000 unterscheiden würden.

Geprüft am 30. Dezember 2026 mit tools/mutiere.py für die geänderte Definition `anpassungsfaktor`: 10 Mutanten, 10 gültig, 10 getötet, 0 überlebt.

## Nicht modelliert

* @nicht-modelliert art2p39/abs3: § 23 (Bevorschussung von Leistungen aus der Pensionsversicherung) gilt mit der Maßgabe, dass das Übergangsgeld an die Stelle des Arbeitslosengeldes tritt: Verweis mit Gleichsetzung, ohne eigene Rechenregel.
* @nicht-modelliert art2p39/abs4/satz1: Für den Fortbezug gilt § 19 Abs 1 mit der Maßgabe, dass das Übergangsgeld an die Stelle des Arbeitslosengeldes tritt: Verweis mit Gleichsetzung.
* @nicht-modelliert art2p39/abs4/satz2: Im Übrigen gelten die Bestimmungen für das Arbeitslosengeld: Verweisklausel ohne eigene Regel.
* @nicht-modelliert art2p39/abs5: Anwendung der Regelungen für das Arbeitslosengeld in anderen Rechtsvorschriften auf das Übergangsgeld: Verweis auf andere Vorschriften.
* @nicht-modelliert art2p39b/abs1/satz4: Übergang des Anspruchs nach § 23 Abs 6 bei Zuerkennung einer Pensionsleistung: Verweis auf § 23 Abs 6 (Pensionsleistungen, Paket 1).
* @nicht-modelliert art2p39b/abs3/satz3: § 10 Abs 1 gilt mit dem Anspruch auf Umschulungsgeld an der Stelle des Arbeitslosengeldes: Verweis mit Gleichsetzung.
* @nicht-modelliert art2p39b/abs3/satz5: § 10 Abs 4 gilt mit dem Anspruch auf Umschulungsgeld an der Stelle des Arbeitslosengeldes: Verweis mit Gleichsetzung.
* @nicht-modelliert art2p39b/abs5/satz1: Im Übrigen gelten die Bestimmungen für das Arbeitslosengeld mit dem Umschulungsgeld an seiner Stelle: Verweisklausel ohne eigene Regel.
* @nicht-modelliert art2p39b/abs5/satz3: § 7 Abs 7 gilt mit dem Mindeststundenausmaß für die Bereithaltung zur Teilnahme an den Maßnahmen: Das Mindeststundenausmaß steht in § 7 Abs 7, hier nur die Umwidmung ohne Zahl.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 39, 39b AlVG | `satz2_unerheblich`, `beruecksichtigung_nie_nein`, `mindestbetrag_greift`

namespace AustrianLawLean.AlVG.UebergangsgeldUmschulungsgeld

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.AVG.Fristen (Kalender Tag fristEndeWochen rechtzeitigMitPostlauf tagNr kalender2026)

/-! ## § 39: Übergangsgeld nach Altersteilzeit -/

/-- Warum der Arbeitgeber kein Altersteilzeitgeld nach § 27 erhalten hat (Abs 1 Satz 2). -/
inductive KeinAtzGeldGrund where
  /-- Er hat Altersteilzeitgeld erhalten. -/
  | bezogen
  /-- Er hat keines erhalten, nur weil das Entgelt die Höchstbeitragsgrundlage überschritten hat (Satz 2). -/
  | nurHoechstbeitragsgrundlage
  /-- Er hat keines erhalten, und zwar aus einem anderen Grund. -/
  | andererGrund
  deriving DecidableEq, Repr

/-- Die Lage nach Abs 1 Satz 1. -/
structure Lage39 where
  /-- Es besteht eine Altersteilzeitvereinbarung im Sinn des § 27 (ohne die Frage, ob der Arbeitgeber Altersteilzeitgeld erhielt). -/
  vereinbarungNachParagraph27 : Bool
  /-- Warum der Arbeitgeber kein Altersteilzeitgeld erhielt. -/
  atzGeld : KeinAtzGeldGrund
  /-- Der Tag, an dem die Vereinbarung wirksam wurde. -/
  vereinbarungWirksam : Datum
  /-- Das Dienstverhältnis ist beendet. -/
  dienstverhaeltnisBeendet : Bool
  /-- Arbeitslosigkeit im Sinn des § 12 (allenfalls mit Ausnahme des Abs 3 lit f). -/
  arbeitslos : Wertung
  /-- Die Anspruchsvoraussetzungen auf eine Leistung aus der Pensionsversicherung fehlen noch wegen einer Änderung der pensionsrechtlichen Voraussetzungen. -/
  aenderungUrsaechlich : Wertung
  /-- Die Voraussetzungen für eine Alterspension sind erfüllt. -/
  alterspensionErfuellt : Bool
  deriving Repr

/-- Abs 1 Satz 1 und 2: Eine Vereinbarung im Sinn des § 27 liegt auch vor, wenn der Arbeitgeber nur wegen der Höchstbeitragsgrundlage kein
    Altersteilzeitgeld erhielt; fehlt es aus einem anderen Grund, sagt der Text nichts (`offen`).
    @key art2p39/abs1/satz2 -/
def vereinbarungErfuellt (nach27 : Bool) (g : KeinAtzGeldGrund) : Wertung :=
  match g with
  | .bezogen => Wertung.ofBool nach27
  | .nurHoechstbeitragsgrundlage => Wertung.ofBool nach27
  | .andererGrund => if nach27 then .offen else .nein

/-- Abs 1 Satz 1: Anspruch auf Übergangsgeld hat, wer eine Altersteilzeitvereinbarung nach § 27 hat, die vor dem 1. Jänner 2013 wirksam geworden ist, nach
    dem Ende des Dienstverhältnisses arbeitslos ist, wegen geänderter pensionsrechtlicher Voraussetzungen noch keine Leistung aus der Pensionsversicherung
    erhält und die Voraussetzungen einer Alterspension noch nicht erfüllt („bis zur Erfüllung“). Ein feststehendes `nein` entscheidet vor jeder offenen Wertung.
    @key art2p39/abs1/satz1 -/
def anspruch39 (l : Lage39) : Wertung :=
  Wertung.und (vereinbarungErfuellt l.vereinbarungNachParagraph27 l.atzGeld)
    (Wertung.und (Wertung.ofBool (Datum.lt l.vereinbarungWirksam ⟨2013, 1, 1⟩))
      (Wertung.und (Wertung.ofBool l.dienstverhaeltnisBeendet)
        (Wertung.und l.arbeitslos
          (Wertung.und l.aenderungUrsaechlich (Wertung.ofBool (!l.alterspensionErfuellt))))))

/-- Beispiel: Vereinbarung vom 1. 6. 2012, alles erfüllt. -/
def beispielLage39 : Lage39 :=
  { vereinbarungNachParagraph27 := true, atzGeld := .bezogen, vereinbarungWirksam := ⟨2012, 6, 1⟩, dienstverhaeltnisBeendet := true,
    arbeitslos := .ja, aenderungUrsaechlich := .ja, alterspensionErfuellt := false }

theorem anspruch39_beispiele :
    anspruch39 beispielLage39 = .ja ∧
    -- Stichtag: wirksam am 31. 12. 2012 ja, am 1. 1. 2013 nein
    anspruch39 { beispielLage39 with vereinbarungWirksam := ⟨2012, 12, 31⟩ } = .ja ∧
    anspruch39 { beispielLage39 with vereinbarungWirksam := ⟨2013, 1, 1⟩ } = .nein ∧
    anspruch39 { beispielLage39 with vereinbarungNachParagraph27 := false } = .nein ∧
    anspruch39 { beispielLage39 with dienstverhaeltnisBeendet := false } = .nein ∧
    anspruch39 { beispielLage39 with alterspensionErfuellt := true } = .nein ∧
    -- offene Wertungen machen das Ergebnis offen, ein feststehendes nein schlägt sie
    anspruch39 { beispielLage39 with arbeitslos := .offen } = .offen ∧
    anspruch39 { beispielLage39 with aenderungUrsaechlich := .offen } = .offen ∧
    anspruch39 { beispielLage39 with arbeitslos := .offen, dienstverhaeltnisBeendet := false } = .nein ∧
    anspruch39 { beispielLage39 with aenderungUrsaechlich := .nein } = .nein := by
  decide +kernel

/-- Abs 1 Satz 2: Dass der Arbeitgeber nur wegen der Höchstbeitragsgrundlage kein Altersteilzeitgeld erhielt, ändert den Anspruch nicht. -/
theorem satz2_unerheblich (l : Lage39) :
    anspruch39 { l with atzGeld := .nurHoechstbeitragsgrundlage } = anspruch39 { l with atzGeld := .bezogen } := by
  cases h : l.vereinbarungNachParagraph27 <;> simp [anspruch39, vereinbarungErfuellt]

/-- Fehlt das Altersteilzeitgeld aus einem anderen Grund, ist die Vereinbarung offen (der Text sagt nichts). -/
theorem anderer_grund_offen :
    anspruch39 { beispielLage39 with atzGeld := .andererGrund } = .offen ∧
    anspruch39 { beispielLage39 with atzGeld := .andererGrund, vereinbarungNachParagraph27 := false } = .nein := by
  decide +kernel

/-- Abs 2: Das Übergangsgeld nach Altersteilzeit gebührt in der Höhe des Arbeitslosengeldes (Tagessatz in Cent).
    @key art2p39/abs2 -/
def uebergangsgeldTag (arbeitslosengeld : Nat) : Nat := arbeitslosengeld

theorem uebergangsgeld_wie_arbeitslosengeld : uebergangsgeldTag 4500 = 4500 ∧ uebergangsgeldTag 0 = 0 := ⟨rfl, rfl⟩

/-- Die Festlegung der regionalen Geschäftsstelle zur Arbeitsbereitschaft (Abs 1 Satz 3 bis 5). -/
inductive Festlegung where
  /-- Satz 3: Für eine bestimmte Zeit müssen sich die Personen nicht ständig zur Aufnahme und Ausübung einer Beschäftigung bereithalten. -/
  | befreiung
  /-- Satz 5: Die Personen müssen der Arbeitsvermittlung wieder ständig zur Verfügung stehen. -/
  | wiederVerfuegbarkeit
  /-- Keine Festlegung. -/
  | keine
  deriving DecidableEq, Repr

/-- Abs 1 Satz 3: Die regionale Geschäftsstelle kann im Rahmen der Richtlinie des Arbeitsmarktservice (§ 38b AMSG) nach Anhörung des Regionalbeirats
    festlegen, dass sich die Personen für eine bestimmte Zeit nicht ständig bereithalten müssen, wenn keine Aussicht auf Wiedereingliederung in den
    Arbeitsmarkt in absehbarer Zeit besteht. Ob die Befreiung zulässig ist (die Festlegung selbst ist Ermessen).
    @key art2p39/abs1/satz3 -/
def befreiungZulaessig (aussichtWiedereingliederung imRahmenDerRichtlinie : Wertung) (regionalbeiratAngehoert : Bool) : Wertung :=
  Wertung.und (Wertung.nicht aussichtWiedereingliederung) (Wertung.und imRahmenDerRichtlinie (Wertung.ofBool regionalbeiratAngehoert))

/-- Abs 1 Satz 5: Besteht begründete Aussicht auf Wiedereingliederung, hat die regionale Geschäftsstelle nach Anhörung des Regionalbeirats
    festzulegen, dass die Personen wieder ständig zur Verfügung stehen müssen (Pflicht der Geschäftsstelle).
    @key art2p39/abs1/satz5 -/
def wiederVerfuegbarkeitGeboten (begruendeteAussicht : Wertung) : Wertung := begruendeteAussicht

/-- Ob die Pflicht, sich ständig bereitzuhalten (§ 7 Abs 3 Z 1), besteht: Sie entfällt nur mit der Festlegung einer Befreiung. -/
def bereithaltepflichtBesteht (f : Festlegung) : Bool :=
  match f with
  | .befreiung => false
  | .wiederVerfuegbarkeit => true
  | .keine => true

/-- Abs 1 Satz 4: Während der Zeit der Befreiung sind § 49 (Kontrollmeldungen) und § 16 Abs 1 lit g (Ruhen bei Auslandsaufenthalt) nicht anzuwenden.
    @key art2p39/abs1/satz4 -/
def kontrollmeldungUndAuslandsruhenAnzuwenden (f : Festlegung) : Bool :=
  match f with
  | .befreiung => false
  | .wiederVerfuegbarkeit => true
  | .keine => true

theorem festlegung_beispiele :
    -- Befreiung: keine Aussicht, Richtlinie eingehalten, Regionalbeirat gehört
    befreiungZulaessig .nein .ja true = .ja ∧
    befreiungZulaessig .ja .ja true = .nein ∧
    befreiungZulaessig .nein .ja false = .nein ∧
    befreiungZulaessig .nein .nein true = .nein ∧
    befreiungZulaessig .offen .ja true = .offen ∧
    befreiungZulaessig .offen .ja false = .nein ∧
    wiederVerfuegbarkeitGeboten .ja = .ja ∧ wiederVerfuegbarkeitGeboten .offen = .offen ∧
    -- Wirkung der Festlegung
    bereithaltepflichtBesteht .befreiung = false ∧ bereithaltepflichtBesteht .keine = true ∧
    bereithaltepflichtBesteht .wiederVerfuegbarkeit = true ∧
    kontrollmeldungUndAuslandsruhenAnzuwenden .befreiung = false ∧ kontrollmeldungUndAuslandsruhenAnzuwenden .keine = true ∧
    kontrollmeldungUndAuslandsruhenAnzuwenden .wiederVerfuegbarkeit = true := by
  decide

/-! ## § 39b: Umschulungsgeld -/

/-- Der letzte Tag des Monats von `d`. -/
def monatsende (d : Datum) : Datum := ⟨d.jahr, d.monat, Datum.tageImMonat d.jahr d.monat⟩

theorem monatsende_beispiele :
    monatsende ⟨2026, 2, 3⟩ = ⟨2026, 2, 28⟩ ∧ monatsende ⟨2028, 2, 3⟩ = ⟨2028, 2, 29⟩ ∧
    monatsende ⟨2026, 12, 31⟩ = ⟨2026, 12, 31⟩ ∧ monatsende ⟨2026, 4, 30⟩ = ⟨2026, 4, 30⟩ := by
  decide

/-- Abs 1 Satz 2: Das Umschulungsgeld gebührt ab der Feststellung des Pensionsversicherungsträgers, wenn die Geltendmachung binnen vier Wochen danach
    erfolgt, andernfalls erst ab Geltendmachung. Die Frist läuft im Verfahren vor dem Arbeitsmarktservice; ein freier Endtag verschiebt sich auf den
    nächsten Werktag (§ 33 Abs 2 AVG).
    @key art2p39b/abs1/satz2 -/
def anspruchsbeginn (k : Kalender) (feststellung geltendmachung : Tag) : Tag :=
  if rechtzeitigMitPostlauf (fristEndeWochen k feststellung 4) geltendmachung then feststellung else geltendmachung

theorem beginn_beispiele :
    -- Feststellung Montag 5. 1. 2026: Frist endet Montag 2. 2. 2026
    anspruchsbeginn kalender2026 (tagNr 2026 1 5) (tagNr 2026 2 2) = tagNr 2026 1 5 ∧
    anspruchsbeginn kalender2026 (tagNr 2026 1 5) (tagNr 2026 2 3) = tagNr 2026 2 3 ∧
    -- Feststellung Samstag 5. 12. 2026: Ende Samstag 2. 1. 2027, verschoben auf Montag 4. 1. 2027
    anspruchsbeginn kalender2026 (tagNr 2026 12 5) (tagNr 2027 1 4) = tagNr 2026 12 5 ∧
    anspruchsbeginn kalender2026 (tagNr 2026 12 5) (tagNr 2027 1 5) = tagNr 2027 1 5 := by
  decide +kernel

/-- Die Lage des Umschulungsgeldes nach Abs 1. -/
structure Umschulung where
  /-- Es ist bescheidmäßig festgestellt, dass ein Rechtsanspruch auf berufliche Maßnahmen der Rehabilitation nach § 253e ASVG (§ 270a, § 276e ASVG) besteht. -/
  feststellung : Bool
  /-- Die Person ist zur aktiven Teilnahme an den in Betracht kommenden Maßnahmen bereit. -/
  bereit : Wertung
  /-- Die letzte Maßnahme ist an diesem Tag beendet (`none`: noch nicht beendet). -/
  letzteMassnahmeEnde : Option Datum
  /-- Das Arbeitsmarktservice ist zur begründeten Auffassung gelangt, dass die Realisierbarkeit beruflicher Maßnahmen nicht oder nicht mehr gegeben ist (Satz 3). -/
  realisierbarkeitFehlt : Bool
  /-- Die neuerliche Entscheidung des Pensionsversicherungsträgers ist an diesem Tag ergangen (`none`: noch nicht). -/
  neueEntscheidung : Option Datum
  deriving Repr

/-- Abs 1 Satz 1 und 3: Das Umschulungsgeld gebührt ab dem Beginn bis zur Beendigung der Maßnahmen, „längstens“ bis zum Monatsende nach der letzten
    Maßnahme (Lesart: Monat der Beendigung). „Längstens“ ist eine Obergrenze: Die Tage nach dem Ende der letzten Maßnahme bis zu dieser Obergrenze sind
    `offen` (sie müssen nicht gebühren), danach `nein`; gelangt das Arbeitsmarktservice zur begründeten Auffassung, dass die Realisierbarkeit fehlt, gebührt es bis
    zur neuerlichen Entscheidung (ohne den Tag der Entscheidung). Die Bereitschaft ist Wertung.
    @key art2p39b/abs1/satz1, art2p39b/abs1/satz3 -/
def anspruchAm (u : Umschulung) (beginn tag : Datum) : Wertung :=
  if u.feststellung = false || Datum.lt tag beginn then .nein
  else
    let zeit : Wertung :=
      if u.realisierbarkeitFehlt then
        match u.neueEntscheidung with
        | some e => Wertung.ofBool (Datum.lt tag e)
        | none => .ja
      else
        match u.letzteMassnahmeEnde with
        | some e => if Datum.le tag e then .ja else if Datum.le tag (monatsende e) then .offen else .nein
        | none => .ja
    Wertung.und zeit u.bereit

/-- Beispiel: Maßnahmen laufen noch, Bereitschaft vorhanden. -/
def beispielUmschulung : Umschulung :=
  { feststellung := true, bereit := .ja, letzteMassnahmeEnde := none, realisierbarkeitFehlt := false, neueEntscheidung := none }

theorem anspruch39b_beispiele :
    anspruchAm beispielUmschulung ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ = .ja ∧
    anspruchAm beispielUmschulung ⟨2026, 3, 1⟩ ⟨2026, 2, 28⟩ = .nein ∧
    -- letzte Maßnahme endet am 10. 6. 2026: bis dahin ja, danach bis zur Obergrenze 30. 6. 2026 offen, dann nein
    anspruchAm { beispielUmschulung with letzteMassnahmeEnde := some ⟨2026, 6, 10⟩ } ⟨2026, 3, 1⟩ ⟨2026, 6, 10⟩ = .ja ∧
    anspruchAm { beispielUmschulung with letzteMassnahmeEnde := some ⟨2026, 6, 10⟩ } ⟨2026, 3, 1⟩ ⟨2026, 6, 11⟩ = .offen ∧
    anspruchAm { beispielUmschulung with letzteMassnahmeEnde := some ⟨2026, 6, 10⟩ } ⟨2026, 3, 1⟩ ⟨2026, 6, 30⟩ = .offen ∧
    anspruchAm { beispielUmschulung with letzteMassnahmeEnde := some ⟨2026, 6, 10⟩, bereit := .nein } ⟨2026, 3, 1⟩ ⟨2026, 6, 20⟩ = .nein ∧
    anspruchAm { beispielUmschulung with letzteMassnahmeEnde := some ⟨2026, 6, 10⟩ } ⟨2026, 3, 1⟩ ⟨2026, 7, 1⟩ = .nein ∧
    -- ohne Feststellung kein Anspruch; Bereitschaft nein oder offen
    anspruchAm { beispielUmschulung with feststellung := false } ⟨2026, 3, 1⟩ ⟨2026, 3, 5⟩ = .nein ∧
    anspruchAm { beispielUmschulung with bereit := .nein } ⟨2026, 3, 1⟩ ⟨2026, 3, 5⟩ = .nein ∧
    anspruchAm { beispielUmschulung with bereit := .offen } ⟨2026, 3, 1⟩ ⟨2026, 3, 5⟩ = .offen ∧
    -- Realisierbarkeit fehlt: bis zur neuen Entscheidung (am 15. 9. 2026), den Tag der Entscheidung nicht eingerechnet
    anspruchAm { beispielUmschulung with realisierbarkeitFehlt := true, neueEntscheidung := some ⟨2026, 9, 15⟩, letzteMassnahmeEnde := some ⟨2026, 6, 10⟩ }
      ⟨2026, 3, 1⟩ ⟨2026, 9, 14⟩ = .ja ∧
    anspruchAm { beispielUmschulung with realisierbarkeitFehlt := true, neueEntscheidung := some ⟨2026, 9, 15⟩, letzteMassnahmeEnde := some ⟨2026, 6, 10⟩ }
      ⟨2026, 3, 1⟩ ⟨2026, 9, 15⟩ = .nein ∧
    anspruchAm { beispielUmschulung with realisierbarkeitFehlt := true } ⟨2026, 3, 1⟩ ⟨2027, 1, 1⟩ = .ja := by
  decide +kernel

/-- Abs 2: Die beruflichen Maßnahmen sind im Rahmen der Feststellung zu gestalten; einvernehmlich kann unter besonderer Berücksichtigung der Nachfrage
    nach qualifizierten Arbeitskräften auf dem regionalen Arbeitsmarkt und der Eignung der Betroffenen davon abgewichen werden. Ob eine Abweichung
    zulässig ist.
    @key art2p39b/abs2/satz1, art2p39b/abs2/satz2 -/
def abweichungZulaessig (einvernehmlich : Bool) (beruecksichtigung : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool einvernehmlich) beruecksichtigung

theorem abweichung_beispiele :
    abweichungZulaessig true .ja = .ja ∧ abweichungZulaessig false .ja = .nein ∧
    abweichungZulaessig true .nein = .nein ∧ abweichungZulaessig true .offen = .offen ∧
    abweichungZulaessig false .offen = .nein := by
  decide

/-- Abs 3 Satz 1 und 2: Wer beim Umschulungsgeld bei der Auswahl, Planung und Durchführung nicht aktiv mitwirkt, ohne wichtigen Grund, erfüllt den
    Tatbestand des § 10 Abs 1 Z 2. Ein wichtiger Grund schließt den Tatbestand aus.
    @key art2p39b/abs3/satz1, art2p39b/abs3/satz2 -/
def tatbestandParagraph10Abs1Z2 (mitgewirkt : Bool) (wichtigerGrund : Wertung) : Wertung :=
  if mitgewirkt then .nein else Wertung.nicht wichtigerGrund

theorem tatbestand10_beispiele :
    tatbestandParagraph10Abs1Z2 true .nein = .nein ∧ tatbestandParagraph10Abs1Z2 true .offen = .nein ∧
    tatbestandParagraph10Abs1Z2 false .nein = .ja ∧ tatbestandParagraph10Abs1Z2 false .ja = .nein ∧
    tatbestandParagraph10Abs1Z2 false .offen = .offen := by
  decide

/-- Abs 3 Satz 4: Ein berücksichtigungswürdiger Fall im Sinn des § 10 Abs 3 liegt „auch dann“ vor, wenn eine Ausbildung nach kurzer Unterbrechung
    fortgesetzt wird und der Ausbildungserfolg durch die Unterbrechung nicht gefährdet ist. Das ist eine hinreichende Bedingung: Trifft sie nicht zu,
    bleibt es bei § 10 Abs 3 (`offen`), nicht bei `nein`.
    @key art2p39b/abs3/satz4 -/
def beruecksichtigungswuerdigNachSatz4 (kurzeUnterbrechung : Wertung) (fortgesetzt : Bool) (erfolgNichtGefaehrdet : Wertung) : Wertung :=
  match Wertung.und kurzeUnterbrechung (Wertung.und (Wertung.ofBool fortgesetzt) erfolgNichtGefaehrdet) with
  | .ja => .ja
  | _ => .offen

theorem beruecksichtigung_beispiele :
    beruecksichtigungswuerdigNachSatz4 .ja true .ja = .ja ∧
    beruecksichtigungswuerdigNachSatz4 .nein true .ja = .offen ∧
    beruecksichtigungswuerdigNachSatz4 .ja false .ja = .offen ∧
    beruecksichtigungswuerdigNachSatz4 .ja true .nein = .offen ∧
    beruecksichtigungswuerdigNachSatz4 .offen true .ja = .offen := by
  decide

/-- Nie ein feststehendes `nein`: Satz 4 verneint keinen anderen berücksichtigungswürdigen Fall. -/
theorem beruecksichtigung_nie_nein (a : Wertung) (b : Bool) (c : Wertung) :
    beruecksichtigungswuerdigNachSatz4 a b c ≠ .nein := by
  unfold beruecksichtigungswuerdigNachSatz4
  split <;> simp

/-- Die Stufen der Höhe nach Abs 4. -/
inductive Stufe where
  /-- Satz 1: Phase der Auswahl und Planung der beruflichen Maßnahmen. -/
  | auswahlPlanung
  /-- Satz 1: Ab der Teilnahme an der ersten Maßnahme der beruflichen Rehabilitation. -/
  | teilnahme
  /-- Satz 2: Eine begonnene Maßnahme kann ohne Pflichtverletzung nicht fortgesetzt werden, oder zwischen mehreren Maßnahmen liegt aus organisatorischen
      Gründen ein schulungsfreier Zeitraum. -/
  | ohnePflichtverletzungUnterbrochen
  /-- Satz 3: Nach einer Pflichtverletzung nach Abs 3 kann eine begonnene Maßnahme nicht fortgesetzt werden: nach dem Ende des Anspruchsverlusts bis zur
      Teilnahme an der nächsten Maßnahme. -/
  | nachPflichtverletzung
  deriving DecidableEq, Repr

/-- Abs 4 Satz 1 mit Abs 6 Satz 1: Der Betrag je Tag ab der Teilnahme, wenn der um 22 vH erhöhte Grundbetrag mit dem Anpassungsfaktor (in Tausendsteln)
    vervielfacht wird; die Familienzuschläge und der Mindestbetrag werden nicht vervielfacht. Gerechnet in Dreihunderttausendsteln Cent und am Ende
    kaufmännisch auf einen Cent gerundet.
    @key art2p39b/abs4/satz1, art2p39b/abs6/satz1 -/
def erhoehterBetragMit (grundbetrag zuschlaege existenzminimum faktorTausendstel : Nat) : Nat :=
  (max (366 * grundbetrag * faktorTausendstel + 300000 * zuschlaege) (10000 * existenzminimum) + 150000) / 300000

/-- Abs 6 Satz 2 (in der Fassung ab 1. Jänner 2027): In den Jahren 2026 bis einschließlich 2028 erfolgt keine Valorisierung mit dem Anpassungsfaktor (der Faktor ist dann 1, in Tausendsteln 1000);
    sonst gilt der für das Jahr wirksame Anpassungsfaktor (Eingabe, in Tausendsteln).
    @key art2p39b/abs6/satz2 -/
def anpassungsfaktor (jahr faktorTausendstel : Nat) : Nat := if 2026 ≤ jahr && jahr ≤ 2028 then 1000 else faktorTausendstel

/-- Abs 4 Satz 1: Der um 22 vH erhöhte Grundbetrag des Arbeitslosengeldes zuzüglich der Familienzuschläge, mindestens ein Dreißigstel des monatlichen
    Existenzminimums nach § 291a Abs 2 Z 1 EO, kaufmännisch auf einen Cent gerundet (Tagesbetrag in Cent; gerechnet in Dreihundertsteln Cent und am Ende
    gerundet); ohne Valorisierung (Faktor 1). -/
def erhoehterBetrag (grundbetrag zuschlaege existenzminimum : Nat) : Nat :=
  erhoehterBetragMit grundbetrag zuschlaege existenzminimum 1000

/-- Abs 4: Das Umschulungsgeld je Tag nach der Stufe: Satz 1 in der Planung die Höhe des Arbeitslosengeldes (Grundbetrag und Familienzuschläge), ab der
    Teilnahme der erhöhte Betrag; Satz 2 weiterhin die bisherige Höhe; Satz 3 nach der Pflichtverletzung nur die Höhe des Arbeitslosengeldes.
    @key art2p39b/abs4/satz2, art2p39b/abs4/satz3 -/
def umschulungsgeldTag (s : Stufe) (grundbetrag zuschlaege existenzminimum bisherigeHoehe jahr faktorTausendstel : Nat) : Nat :=
  match s with
  | .auswahlPlanung => grundbetrag + zuschlaege
  | .teilnahme => erhoehterBetragMit grundbetrag zuschlaege existenzminimum (anpassungsfaktor jahr faktorTausendstel)
  | .ohnePflichtverletzungUnterbrochen => bisherigeHoehe
  | .nachPflichtverletzung => grundbetrag + zuschlaege

theorem hoehe_beispiele :
    -- Grundbetrag 3 000, Zuschläge 100, Existenzminimum 100 000 (ein Dreißigstel: 3 333,3)
    umschulungsgeldTag .auswahlPlanung 3000 100 100000 0 2026 1000 = 3100 ∧
    -- 1,22 mal 3 000 = 3 660, dazu 100 = 3 760
    umschulungsgeldTag .teilnahme 3000 100 100000 0 2026 1000 = 3760 ∧
    umschulungsgeldTag .nachPflichtverletzung 3000 100 100000 3760 2026 1000 = 3100 ∧
    umschulungsgeldTag .ohnePflichtverletzungUnterbrochen 3000 100 100000 3760 2026 1000 = 3760 ∧
    umschulungsgeldTag .ohnePflichtverletzungUnterbrochen 3000 100 100000 3100 2026 1000 = 3100 ∧
    -- kaufmännische Rundung: 1,22 mal 3 001 = 3 661,22, gerundet 3 661; 1,22 mal 3 002 = 3 662,44, gerundet 3 662
    erhoehterBetrag 3001 0 0 = 3661 ∧ erhoehterBetrag 3002 0 0 = 3662 ∧
    -- Rundung bei genau einem halben Cent: 1,22 mal 3 025 = 3 690,50, gerundet 3 691
    erhoehterBetrag 3025 0 0 = 3691 := by
  decide

/-- Große Eingaben binden die Zahlen der Rechnung: Zuschläge und Mindestbetrag gehen mit ihrem Gewicht ein, die Rundung auf den Cent ist genau. -/
theorem hoehe_grosse_eingaben :
    erhoehterBetragMit 0 300000 0 1000 = 300000 ∧ erhoehterBetragMit 0 300001 0 1000 = 300001 ∧ erhoehterBetragMit 0 299999 0 1000 = 299999 ∧
    -- Mindestbetrag 2 985 hat ein Dreißigstel von genau 99,5, gerundet 100
    erhoehterBetragMit 0 0 2985 1000 = 100 ∧ erhoehterBetragMit 0 0 2984 1000 = 99 ∧
    -- der Grundbetrag mit Faktor: 3 000 mal 1,22 mal 1,5 = 5 490
    erhoehterBetragMit 3000 0 0 1500 = 5490 := by
  decide

/-- Der Mindestbetrag greift: Liegt der erhöhte Betrag unter einem Dreißigstel des Existenzminimums, gilt dieses; gleich hoch bleibt es beim Betrag. -/
theorem mindestbetrag_greift :
    -- Existenzminimum 150 000: ein Dreißigstel sind 5 000, der erhöhte Betrag 3 760 liegt darunter
    erhoehterBetrag 3000 100 150000 = 5000 ∧
    -- Existenzminimum 112 800: ein Dreißigstel sind 3 760, genau der erhöhte Betrag
    erhoehterBetrag 3000 100 112800 = 3760 ∧
    -- Existenzminimum 112 830: ein Dreißigstel sind 3 761
    erhoehterBetrag 3000 100 112830 = 3761 ∧
    -- Existenzminimum 112 770: ein Dreißigstel sind 3 759, der erhöhte Betrag 3 760 gilt
    erhoehterBetrag 3000 100 112770 = 3760 := by
  decide

/-- Eine Stelle einer Bestimmung des Abschnitts 1: Paragraph, Absatz und Teil (Ziffer, Litera oder Satz). -/
structure Stelle where
  paragraph : Nat
  absatz : Option Nat
  teil : Option String
  deriving DecidableEq, Repr

/-- Abs 5 Satz 2: Die nicht anzuwendenden Bestimmungen: § 7 Abs 1 Z 2 und Z 3, Abs 3 Z 1, Abs 4 und Abs 8; § 8 Abs 1 erster Satz und Abs 4; § 9;
    § 10 Abs 1 Z 1, Z 3 und Z 4 sowie Abs 2; § 11; § 12 Abs 3 lit f; § 13; § 14; § 15; § 16 Abs 1 lit p; § 18; § 19; § 23 Abs 1 bis 5.
    @key art2p39b/abs5/satz2 -/
def ausgeschlosseneStellen : List Stelle :=
  [ ⟨7, some 1, some "Z 2"⟩, ⟨7, some 1, some "Z 3"⟩, ⟨7, some 3, some "Z 1"⟩, ⟨7, some 4, none⟩, ⟨7, some 8, none⟩,
    ⟨8, some 1, some "erster Satz"⟩, ⟨8, some 4, none⟩, ⟨9, none, none⟩,
    ⟨10, some 1, some "Z 1"⟩, ⟨10, some 1, some "Z 3"⟩, ⟨10, some 1, some "Z 4"⟩, ⟨10, some 2, none⟩,
    ⟨11, none, none⟩, ⟨12, some 3, some "lit f"⟩, ⟨13, none, none⟩, ⟨14, none, none⟩, ⟨15, none, none⟩,
    ⟨16, some 1, some "lit p"⟩, ⟨18, none, none⟩, ⟨19, none, none⟩,
    ⟨23, some 1, none⟩, ⟨23, some 2, none⟩, ⟨23, some 3, none⟩, ⟨23, some 4, none⟩, ⟨23, some 5, none⟩ ]

/-- Ob die genannte Stelle `e` die abgefragte Stelle `s` deckt: gleicher Paragraph; fehlt bei `e` der Absatz oder der Teil, deckt `e` alles darunter. -/
def deckt (e s : Stelle) : Bool :=
  e.paragraph == s.paragraph && (e.absatz.isNone || e.absatz == s.absatz) && (e.teil.isNone || e.teil == s.teil)

/-- Ob eine Stelle des Abschnitts 1 auf das Umschulungsgeld nicht anzuwenden ist. -/
def nichtAnzuwenden (s : Stelle) : Bool := ausgeschlosseneStellen.any (deckt · s)

theorem ausschluss_beispiele :
    nichtAnzuwenden ⟨7, some 1, some "Z 2"⟩ = true ∧ nichtAnzuwenden ⟨7, some 1, some "Z 1"⟩ = false ∧
    nichtAnzuwenden ⟨7, some 3, some "Z 1"⟩ = true ∧ nichtAnzuwenden ⟨7, some 3, some "Z 2"⟩ = false ∧
    nichtAnzuwenden ⟨8, some 1, some "erster Satz"⟩ = true ∧ nichtAnzuwenden ⟨8, some 1, some "zweiter Satz"⟩ = false ∧
    nichtAnzuwenden ⟨9, some 2, none⟩ = true ∧ nichtAnzuwenden ⟨10, some 1, some "Z 2"⟩ = false ∧
    nichtAnzuwenden ⟨10, some 1, some "Z 3"⟩ = true ∧ nichtAnzuwenden ⟨10, some 3, none⟩ = false ∧
    nichtAnzuwenden ⟨12, some 3, some "lit f"⟩ = true ∧ nichtAnzuwenden ⟨12, some 3, some "lit e"⟩ = false ∧
    nichtAnzuwenden ⟨16, some 1, some "lit p"⟩ = true ∧ nichtAnzuwenden ⟨16, some 1, some "lit g"⟩ = false ∧
    -- § 23: Abs 1 bis 5 ausgeschlossen, Abs 6 (Übergang des Anspruchs, Abs 1 Satz 4) nicht
    nichtAnzuwenden ⟨23, some 5, none⟩ = true ∧ nichtAnzuwenden ⟨23, some 6, none⟩ = false ∧
    nichtAnzuwenden ⟨17, none, none⟩ = false := by
  decide

/-- Die Tabelle ein zweites Mal aus dem Wortlaut des Abs 5 Satz 2 abgeschrieben, Paragraph für Paragraph; sie bindet jede Zahl und jede Teilbezeichnung. -/
theorem ausschluss_tabelle :
    ausgeschlosseneStellen =
      [ ⟨7, some 1, some "Z 2"⟩, ⟨7, some 1, some "Z 3"⟩, ⟨7, some 3, some "Z 1"⟩, ⟨7, some 4, none⟩, ⟨7, some 8, none⟩,
        ⟨8, some 1, some "erster Satz"⟩, ⟨8, some 4, none⟩, ⟨9, none, none⟩,
        ⟨10, some 1, some "Z 1"⟩, ⟨10, some 1, some "Z 3"⟩, ⟨10, some 1, some "Z 4"⟩, ⟨10, some 2, none⟩,
        ⟨11, none, none⟩, ⟨12, some 3, some "lit f"⟩, ⟨13, none, none⟩, ⟨14, none, none⟩, ⟨15, none, none⟩,
        ⟨16, some 1, some "lit p"⟩, ⟨18, none, none⟩, ⟨19, none, none⟩,
        ⟨23, some 1, none⟩, ⟨23, some 2, none⟩, ⟨23, some 3, none⟩, ⟨23, some 4, none⟩, ⟨23, some 5, none⟩ ] := by
  decide

/-- Abs 5 Satz 4: § 12 Abs 1 Z 1 ist bei Personen, die aus einem aufrechten Dienstverhältnis keinen Entgeltanspruch mehr haben und deren Anspruch auf eine
    Geldleistung der Krankenversicherung erschöpft ist, nicht anzuwenden.
    @key art2p39b/abs5/satz4 -/
def paragraph12Abs1Z1Anzuwenden (keinEntgeltanspruchMehr krankenversicherungErschoepft : Bool) : Bool :=
  !(keinEntgeltanspruchMehr && krankenversicherungErschoepft)

theorem paragraph12_beispiele :
    paragraph12Abs1Z1Anzuwenden true true = false ∧ paragraph12Abs1Z1Anzuwenden true false = true ∧
    paragraph12Abs1Z1Anzuwenden false true = true ∧ paragraph12Abs1Z1Anzuwenden false false = true := by
  decide

theorem valorisierung_beispiele :
    anpassungsfaktor 2025 1033 = 1033 ∧ anpassungsfaktor 2026 1033 = 1000 ∧ anpassungsfaktor 2027 1033 = 1000 ∧ anpassungsfaktor 2028 1033 = 1000 ∧ anpassungsfaktor 2029 1033 = 1033 ∧
    -- 2025 und 2029 mit Faktor 1,033, 2026 bis 2028 ohne Valorisierung (nur der Grundbetrag wird vervielfacht)
    erhoehterBetragMit 3000 0 0 1033 = 3781 ∧ erhoehterBetragMit 3000 0 0 1000 = 3660 ∧
    erhoehterBetragMit 3000 100 0 1033 = 3881 ∧ erhoehterBetragMit 3000 100 0 (anpassungsfaktor 2026 1033) = 3760 := by
  decide

end AustrianLawLean.AlVG.UebergangsgeldUmschulungsgeld

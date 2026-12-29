import AustrianLawLean.ZPO.VerbandsklageUnterlassung619
import AustrianLawLean.ZPO.Kostenentscheidung48
import AustrianLawLean.ZPO.Schiedsverfahren577

/-!
# Verbandsklage auf Abhilfe: Aufsicht, Zuständigkeit, Vergleich, Kostenersatz, Entscheidung, Veröffentlichung und Verjährung (§§ 629 bis 637 ZPO)

Fassung: RIS, geltende Fassung vom 29. Dezember 2026, CC BY 4.0, ZPO (Gesetzesnummer `10001699`): § 629 (`NOR40263863`), § 630 (`NOR40263869`), § 631 (`NOR40263870`), § 632 (`NOR40263871`), § 633 (`NOR40263872`), § 634 (`NOR40263873`), § 635 (`NOR40263874`), § 637 (`NOR40283031`).

Zitate:
* **§ 629 ZPO:**
  * § 629 Abs 1: „Ergeben sich in einem Verbandsklageverfahren auf Abhilfe Bedenken, ob eine Qualifizierte Einrichtung die für sie vorgeschriebenen Kriterien einhält, so hat das Gericht diese Bedenken an die zuständige Aufsicht weiterzuleiten.“
  * § 629 Abs 2: „Leitet das Gericht Bedenken an die zuständige Aufsicht weiter oder erhält es Kenntnis davon, dass die zuständige Aufsicht ein Verfahren gegen die klagende Qualifizierte Einrichtung eingeleitet hat, das auf die Aberkennung der Eigenschaft als Qualifizierte Einrichtung abzielt, weil Bedenken bestehen, so hat es bis zur rechtskräftigen Erledigung eines über diese Bedenken eingeleiteten Verfahrens auch eine begonnene Verhandlung fortzusetzen, darf jedoch die Endentscheidung vor rechtskräftiger Erledigung der Aufsicht über die Bedenken nicht fällen.“
  * § 629 Abs 3 Satz 1: „Wird der klagenden Qualifizierten Einrichtung die Anerkennung als Qualifizierte Einrichtung rechtskräftig aberkannt oder die Qualifizierte Einrichtung rechtskräftig aufgelöst, so hat das Gericht das Verfahren zu beenden und die Klage zurückzuweisen.“
  * § 629 Abs 3 Satz 2: „Das Gericht hat über die Verfahrenskosten in sinngemäßer Anwendung des § 51 zu entscheiden.“
  * § 629 Abs 4: „Mit Beendigung des Verfahrens gemäß Abs. 3 endet die Streitanhängigkeit der Ansprüche der dem Verfahren beigetretenen Verbraucher und die Hemmung der Verjährung dieser Ansprüche.“
* **§ 630 ZPO:**
  * § 630 Abs 1 Satz 1: „Für die Durchführung des Verbandsklageverfahrens auf Abhilfe ist in erster Instanz ohne Rücksicht auf den Wert des Streitgegenstands ausschließlich das Handelsgericht Wien zuständig.“
  * § 630 Abs 1 Satz 2: „In diesen Rechtssachen kommt dem Handelsgericht Wien auch die ausschließliche Zuständigkeit für einstweilige Verfügungen zu.“
  * § 630 Abs 2: „Die Änderung dieses Gerichtsstands durch Vereinbarung der Parteien ist unzulässig.“
  * § 630 Abs 3: „Im Verbandsklageverfahren auf Abhilfe sind § 7 Abs. 2 erster Satz und § 8 Abs. 2 JN nicht anzuwenden.“
* **§ 631 ZPO:**
  * § 631 Abs 1: „Ein Vergleich zwischen der Qualifizierten Einrichtung und der beklagten Partei muss zu seiner Wirksamkeit vom Gericht bestätigt werden.“
  * § 631 Abs 2: „Das Gericht darf einen Vergleich nur dann bestätigen, wenn der Vergleich nicht im Widerspruch zu zwingenden Bestimmungen des nationalen Rechts steht und keine Bestimmungen enthält, die nicht vollstreckbar sind.“
  * § 631 Abs 3: „Ein gerichtlich bestätigter Vergleich bindet auch die beigetretenen Verbraucher.“
  * § 631 Abs 4: „Die durch einen Vergleich erwirkte Abhilfe erfolgt unbeschadet etwaiger weiterer den Verbrauchern gemäß dem Unionsrecht oder dem nationalen Recht zustehender Abhilfe, die nicht Gegenstand dieses Vergleichs war.“
* **§ 632 ZPO:**
  * § 632 Satz 1: „Hat ein Verbraucher, der dem Verfahren beigetreten ist, durch Vorsatz Verfahrenskosten verursacht, so kann das Gericht auf Antrag einer Partei aussprechen, dass der Verbraucher für diese Verfahrenskosten solidarisch mit jener Partei haftet, die zu ihrem Ersatz verurteilt wird.“
  * § 632 Satz 2: „Dieser Antrag ist spätestens mit der Vorlage des Kostenverzeichnisses zu stellen, das die betreffenden Kosten enthält.“
* **§ 633 ZPO:**
  * § 633: „Wenn das Gericht in einem Urteil oder in einem Beschluss der beklagten Partei die Verpflichtung zu einer Leistung auferlegt, so hat es zugleich auszusprechen, dass schuldbefreiend nur an die Qualifizierte Einrichtung geleistet werden kann, wenn und soweit diese das bis zum Schluss der mündlichen Verhandlung erster Instanz beantragt hat.“
* **§ 634 ZPO:**
  * § 634 Abs 1 Satz 1: „Das Gericht hat die Entscheidungen über“
  * § 634 Abs 1 Z 1: „die Durchführung eines Verbandsklageverfahrens auf Abhilfe (§ 626),“
  * § 634 Abs 1 Z 2: „den Zwischenfeststellungsantrag,“
  * § 634 Abs 1 Z 3: „die einzelnen geltend gemachten Ansprüche sowie“
  * § 634 Abs 1 Z 4: „die Bestätigung eines Vergleichs (§ 631)“
  * § 634 Abs 1 Schlussteil: „in der Ediktsdatei zu veröffentlichen.“
  * § 634 Abs 2: „Das Gericht kann über Abs. 1 hinaus auch weitere Entscheidungen oder Informationen im Verbandsklageverfahren auf Abhilfe in der Ediktsdatei veröffentlichen, wenn der Zweck des Verfahrens dies erfordert.“
* **§ 635 ZPO:**
  * § 635 Satz 1: „Der Beitritt eines Verbrauchers zu einer Verbandsklage auf Abhilfe hemmt die Verjährung des im Beitritt geltend gemachten Anspruchs.“
  * § 635 Satz 2: „Der Beitritt hemmt den Ablauf von Verjährungsfristen rückwirkend mit dem Zeitpunkt der Einbringung der Verbandsklage auf Abhilfe bei Gericht.“
  * § 635 Satz 3: „Nach Zurückweisung einer Verbandsklage auf Abhilfe verbleibt einem Verbraucher, der mit einem Anspruch bereits beigetreten war, jedenfalls noch eine Frist von drei Monaten ab Rechtskraft der Zurückweisungsentscheidung, um den Anspruch in einem Einzelverfahren oder durch Beitritt zu einer Verbandsklage geltend machen.“
* **§ 637 ZPO:**
  * § 637 Abs 1: „Mit der Verbandsklagen-Richtlinie-Umsetzungs-Novelle, BGBl. I Nr. 85/2024, wird die Richtlinie 2020/1828/EU des Europäischen Parlaments und des Rates über Verbandsklagen zum Schutz der Kollektivinteressen der Verbraucher und zur Aufhebung der Richtlinie 2009/22/EG, ABl. Nr. L 409 vom 4. Dezember 2022 S. 1 umgesetzt.“
  * § 637 Abs 2: „Mit der Anti-SLAPP-Richtlinie-Umsetzungsnovelle – ASRUN, BGBl. I Nr. 110/2026, wird die Richtlinie (EU) 2024/1069 über den Schutz von Personen, die sich öffentlich beteiligen, vor offensichtlich unbegründeten Klagen oder missbräuchlichen Gerichtsverfahren („strategische Klagen gegen öffentliche Beteiligung“), ABl. Nr. L 2024/1069 vom 16. April 2024 umgesetzt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 19. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 629 (0 Treffer), § 630 (0 Treffer), § 631 (0 Treffer), § 632 (0 Treffer), § 633 (0 Treffer), § 634 (0 Treffer), § 635 (0 Treffer), § 637 (0 Treffer). Zu den §§ 629, 630, 631, 632, 633, 634, 635, 637 gibt es keinen Treffer (0 Treffer heißt nur: Unter der Norm „ZPO §N“ ist im RIS nichts verzeichnet; ob es Rechtsprechung gibt, die die Bestimmung anders zitiert, ist damit nicht geprüft). Nicht abgefragt: VwGH und VfGH.

## Spannungen

Keine Spannung zwischen Wortlaut und Rechtsprechung festgestellt, weil zu den §§ 629 bis 635 und 637 keine Rechtsprechung im RIS (Justiz) unter diesen Normen verzeichnet ist (0 Treffer; das heißt nicht, dass es keine gibt).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Aufsicht (§ 629 Abs 1 und 2):** ‚Bedenken‘ und ‚zuständige Aufsicht‘ sind Wertungen ohne Voreinstellung. Abs 2 nennt zwei Pflichten: die Verhandlung fortzusetzen (`verhandlungFortzusetzen629`) und die Endentscheidung vor Erledigung nicht zu fällen (`endentscheidungZulaessig629`); beide enden mit der rechtskräftigen Erledigung des Aufsichtsverfahrens. Wann die Endentscheidung danach zu fällen ist, sagt der Absatz nicht (‚nicht geregelt‘; Satz `aufsicht629_fortsetzung_und_verbot`).
* **Kosten (§ 629 Abs 3 Satz 2):** ‚In sinngemäßer Anwendung des § 51‘ heißt: Die Kostenfolge nach § 51 wird gerechnet (`kostenfolge51`, Modul `Kostenentscheidung48`). § 51 knüpft an die Aufhebung oder Nichtigerklärung wegen Verschuldens an; § 629 Abs 3 nennt eine Beendigung nach Satz 1. Das Modell setzt die Beendigung an die Stelle der Aufhebung (Annahme; Eingabe `verfahrenNachSatz1Beendet`). Welche Partei im Sinn des § 51 ‚schuld‘ ist (die Einrichtung, die ihre Anerkennung verloren hat, oder der Gegner), sagt der Text nicht; das Verschulden ist Eingabe.
* **Streitanhängigkeit (§ 629 Abs 4):** Der Text sagt nicht, wann genau die Wirkungen enden (mit dem Tag der Beendigung oder danach); das Modell rechnet nur, dass sie enden (`beitrittswirkungenEnden629`), keinen Tag.
* **Gerichtsstand (§ 630):** Der Text ist wortgleich mit § 620; das Ergebnis wird aus § 620 gerechnet (`gericht630`, `jnBestimmungAnzuwenden630`), nicht neu gesetzt. ‚Unzulässig‘ in Abs 2 heißt ausgeschlossen, ohne Rechtsfolge einer Vereinbarung dennoch.
* **Vergleich (§ 631 Abs 1 und 2):** ‚Muss … bestätigt werden‘ ist eine notwendige Bedingung der Wirksamkeit; aus der Bestätigung allein folgt nichts. ‚Nur dann bestätigen, wenn‘ ist ebenfalls notwendig, nicht hinreichend (`bestaetigungZulaessig631`: ausgeschlossen, wo eine Bedingung verletzt ist; ‚nicht geregelt‘ sonst, `offen`, wo eine offen ist und keine verletzt).
* **Solidarhaftung (§ 632):** ‚Kann auf Antrag einer Partei aussprechen‘ ist eine Befugnis (`besteht`), kein Gebot. Der Antrag ‚spätestens mit der Vorlage des Kostenverzeichnisses‘ ist rechtzeitig, wenn er am Tag der Vorlage oder davor gestellt wird; für einen verspäteten Antrag nennt der Text keine Rechtsfolge (‚nicht geregelt‘, kein Ausschluss).
* **Schuldbefreiende Leistung (§ 633):** ‚Bis zum Schluss der mündlichen Verhandlung erster Instanz‘ schließt den Schlusstag ein (Annahme). Dass bei fehlendem Antrag nur an die Einrichtung geleistet werden darf, sagt der Text nicht; ohne Antrag regelt § 633 nichts. ‚Wenn und soweit‘: Der Ausspruch erstreckt sich nur auf den beantragten Teil der Leistung (`Ausspruch633`, Umfang als Kleineres von auferlegter Leistung und Antrag); Leistung und Antrag haben dieselbe Maßeinheit (Annahme), Sätze `entscheidung633_soweit` und `entscheidung633_umfang_hoechstens`.
* **Ediktsdatei (§ 634):** Die Pflicht gilt für die vier genannten Entscheidungen; für weitere Entscheidungen oder Informationen räumt Abs 2 eine Befugnis ein, wenn der Zweck es erfordert (Wertung). Wie lange die Veröffentlichung besteht, sagt § 634 nicht (die Löschung nach vier Monaten nennt § 627 Abs 3 für andere Veröffentlichungen).
* **Hemmung (§ 635 Satz 1 und 2):** Der Text nennt den Beginn der Hemmung (rückwirkend ab der Einbringung der Klage), aber nicht das Ende; das Modell rechnet nur den Beginn (`verjaehrungGehemmtDurchBeitritt635`: ab Einbringung `ja`, davor `nein`). Ein Beitritt vor der Einbringung der Klage ist unmöglich und wird als `offen` ausgegeben (unmögliche Eingabe).
* **Mindestfrist (§ 635 Satz 3):** ‚Jedenfalls noch‘ drei Monate ab Rechtskraft ist eine Untergrenze (`mindestfristGewahrt635`); die Verjährungsfrist selbst bleibt unberührt. Ob das Ende auf einen Werktag verschoben wird, sagt der Text nicht (Rahmen `schiedsMonatsfristEnde`, `offen` dazwischen).
* **§ 637:** Die Bestimmung hält fest, dass die Richtlinie 2020/1828/EU mit der Novelle BGBl. I Nr. 85/2024 umgesetzt wird; sie enthält keinen Rechtssatz mit Rechtsfolge und ist nicht modelliert.

## Befunde

Das Modul `VerbandsklageVerfahren629` bildet §§ 629 bis 635 in Definitionen und Sätzen ab; § 637 ist nicht modelliert. Alle Sätze sind ohne `sorry` bewiesen.

* **Aufsicht und Beendigung (`bedenken629_beispiele`, `aufsicht629_beispiele`, `aufsicht629_fortsetzung_und_verbot`, `beendigung629_beispiele`, `kosten629_beispiele`):** Weiterleitung von Bedenken, Fortsetzung der Verhandlung ohne Endentscheidung bis zur Erledigung, Beendigung bei rechtskräftiger Aberkennung oder Auflösung, Kosten nach § 51, Ende der Wirkungen des Beitritts.
* **Gerichtsstand (`gericht630_beispiele`):** Handelsgericht Wien ausschließlich, keine Vereinbarung, zwei Bestimmungen der Jurisdiktionsnorm nicht anzuwenden (aus § 620).
* **Vergleich und Kostenersatz (`vergleich631_beispiele`, `kostenersatz632_beispiele`):** Wirksamkeit nur mit Bestätigung, Bestätigung nicht bei Widerspruch zu zwingendem Recht oder Nichtvollstreckbarem, Bindung beigetretener Verbraucher, weitere Abhilfe unberührt, Solidarhaftung bei Vorsatz auf rechtzeitigen Antrag.
* **Entscheidung und Veröffentlichung (`entscheidung633_beispiele`, `entscheidung633_soweit`, `entscheidung633_umfang_hoechstens`, `ediktsdatei634_beispiele`):** Ausspruch über schuldbefreiende Leistung an die Einrichtung bei rechtzeitigem Antrag und im beantragten Umfang, Pflicht zur Veröffentlichung der vier Entscheidungen, Befugnis für weitere.
* **Verjährung (`verjaehrung635_beispiele`, `mindestfrist635_beispiele`):** Hemmung rückwirkend ab Einbringung der Klage, Mindestfrist von drei Monaten nach Rechtskraft der Zurückweisung (Ende offen bei freiem Tag).

**Annahmen:**

* Kodierung: Pflicht oder Befugnis erfüllt = `besteht`, ausdrücklich ausgeschlossen = `ausgeschlossen`, ‚Norm schweigt‘ = ‚nicht geregelt‘ (kein Umkehrschluss); ‚nur dann‘ und ‚muss … werden‘ sind notwendige Bedingungen; Wertungen ohne Voreinstellung.
* § 629 Abs 3 Satz 2: Die Beendigung nach Satz 1 tritt an die Stelle der Aufhebung oder Nichtigerklärung in § 51; das Verschulden ist Eingabe.
* § 632 und § 633: Tage sind `Tag`-Zahlen (`AVG.Fristen.tagNr`); ‚spätestens mit‘ und ‚bis zum Schluss‘ schließen den Stichtag ein.
* § 635 Satz 3: Monate zählen nach `Datum.plusMonate`; der Rechtskrafttag zählt nicht mit; Rahmen ohne Verschiebung, nach § 903 ABGB und nach § 126 Abs 2 ZPO (`schiedsMonatsfristEnde`, Modul `Schiedsverfahren577`).
* Keine Rechtsprechung zu den §§ 629 bis 635 und 637 im RIS unter diesen Normen.

## Mutationstest

Lauf am 19. Dezember 2026 (`-j 2`, Verzeichnis `~/scratch/mut/z17/`): 38 Mutanten, 34 gültig, 32 getötet, 2 überlebt, 4 ungültig (Fehler in einer Definition).

* **Überlebende (2):** `bestaetigungZulaessig631` und `weitereAbhilfeUnberuehrt631`: vertauschte Operanden der kommutativen `Wertung.und` (in Lean bewiesen, Hilfsdatei außerhalb des Repos); gleichwertig.
* **Sätze ohne brechenden Mutanten (3/12):** `bedenken629_beispiele`, `gericht630_beispiele`, `ediktsdatei634_beispiele` (ihre Definitionen haben keinen gültigen Werkzeug-Mutanten; Handmutanten brechen sie).
* **Definitionen ohne Killer:** keine.
* **Definitionen ohne gültigen Werkzeug-Mutanten:** `bedenkenWeiterzuleiten629`, `gericht630`, `gerichtsstandsvereinbarung630`, `jnBestimmungAnzuwenden630`, `ediktsdateiPflicht634`, `weitereVeroeffentlichung634`, `mindestfristGewahrt635`; abgedeckt durch elf Handmutanten (eigenes Skript außerhalb des Repos, kein Protokoll im Repository): Ergebnisse vertauscht, `notwendigeBedingung` gegen `folgeWenn`, Fristen um einen Tag verschoben, `Wertung.nicht` entfernt; alle gültig und von mindestens einem Satz getötet.

* **Nachlauf nach der Review-Änderung (19. Dezember 2026, `--def ausspruchNurAnEinrichtungSchuldbefreiend633`, `-j 2`):** 7 Mutanten, 7 gültig, 7 getötet, 0 überlebt; ein Mutant (Umfang 0 gegen 1) überlebte zuerst und wird seit den Fällen mit Umfang 1 in `entscheidung633_soweit` getötet.

## Nicht modelliert

Nicht abgebildet sind die Kriterien der Qualifizierten Einrichtung (QEG), das Aufsichtsverfahren selbst, die Vollstreckbarkeit eines Vergleichs im Einzelnen, die Kostenverzeichnisse und das Ende der Hemmung der Verjährung nach § 635.
* @nicht-modelliert p637/abs1: Umsetzungshinweis (Richtlinie 2020/1828/EU, BGBl. I Nr. 85/2024) ohne Rechtsfolge für Parteien oder Gericht.
* @nicht-modelliert p637/abs2: Umsetzungshinweis (Richtlinie (EU) 2024/1069, BGBl. I Nr. 110/2026) ohne Rechtsfolge für Parteien oder Gericht.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 629 bis 635, 637 ZPO | `bedenken629_beispiele`, `aufsicht629_beispiele`, `aufsicht629_fortsetzung_und_verbot`, `beendigung629_beispiele`, `kosten629_beispiele`, `gericht630_beispiele`, `vergleich631_beispiele`, `kostenersatz632_beispiele`, `entscheidung633_beispiele`, `entscheidung633_soweit`, `entscheidung633_umfang_hoechstens`, `ediktsdatei634_beispiele`, `verjaehrung635_beispiele`, `mindestfrist635_beispiele`

namespace AustrianLawLean.ZPO.VerbandsklageVerfahren629

open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Ende kalender2026)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn ausschlussWenn notwendigeBedingung)
open AustrianLawLean.ZPO.Schiedsverfahren577 (schiedsMonatsfristEnde)
open AustrianLawLean.ZPO.Kostenentscheidung48 (Verschulden51 Kostenfolge51 kostenfolge51)
open AustrianLawLean.ZPO.VerbandsklageUnterlassung619 (Gericht620 JNBestimmung handelsgerichtWienZustaendig jnBestimmungAnzuwenden620)

/-! ## Prozessfähigkeit der Qualifizierten Einrichtung (§ 629) -/

/-- **§ 629 Abs 1:** Ergeben sich in einem Verbandsklageverfahren auf Abhilfe Bedenken, ob eine Qualifizierte Einrichtung die für sie vorgeschriebenen Kriterien einhält, so hat das Gericht diese Bedenken an die zuständige Aufsicht weiterzuleiten: `besteht` die Pflicht bei solchen Bedenken; sonst ‚nicht geregelt‘; `offen`, wenn offen ist, ob Bedenken bestehen.
    * @key p629/abs1 -/
def bedenkenWeiterzuleiten629 (bedenkenBestehen : Wertung) : Ausgang :=
  folgeWenn bedenkenBestehen

/-- Die Lage nach Abs 2: Das Gericht hat Bedenken weitergeleitet oder Kenntnis von einem Aufsichtsverfahren, das auf die Aberkennung zielt. -/
structure Aufsichtslage629 where
  /-- Das Gericht hat Bedenken an die Aufsicht weitergeleitet. -/
  bedenkenWeitergeleitet : Bool
  /-- Das Gericht hat Kenntnis davon, dass die Aufsicht ein auf Aberkennung zielendes Verfahren gegen die klagende Einrichtung eingeleitet hat (weil Bedenken bestehen). -/
  aberkennungsverfahrenBekannt : Bool
  /-- Das Verfahren über die Bedenken ist rechtskräftig erledigt. -/
  rechtskraeftigErledigt : Bool

/-- Ob die Voraussetzung des Abs 2 vorliegt: Bedenken weitergeleitet oder Aberkennungsverfahren bekannt.
    * Keine Stelle des Gesetzes; Baustein. -/
def aufsichtsvoraussetzung629 (l : Aufsichtslage629) : Bool :=
  l.bedenkenWeitergeleitet || l.aberkennungsverfahrenBekannt

/-- **§ 629 Abs 2 (erster Teil):** Das Gericht hat bis zur rechtskräftigen Erledigung des über die Bedenken eingeleiteten Verfahrens auch eine begonnene Verhandlung fortzusetzen: `besteht` die Pflicht zur Fortsetzung, solange die Voraussetzung vorliegt und das Aufsichtsverfahren nicht rechtskräftig erledigt ist; sonst ‚nicht geregelt‘.
    * @key p629/abs2 -/
def verhandlungFortzusetzen629 (l : Aufsichtslage629) : Ausgang :=
  folgeWenn (Wertung.ofBool (aufsichtsvoraussetzung629 l && !l.rechtskraeftigErledigt))

/-- **§ 629 Abs 2 (zweiter Teil):** Das Gericht darf die Endentscheidung vor rechtskräftiger Erledigung der Aufsicht über die Bedenken nicht fällen: `ausgeschlossen`, solange die Voraussetzung vorliegt und das Aufsichtsverfahren nicht rechtskräftig erledigt ist; sonst ‚nicht geregelt‘.
    * Teil der Stelle p629/abs2 (Schlüssel an `verhandlungFortzusetzen629`). -/
def endentscheidungZulaessig629 (l : Aufsichtslage629) : Ausgang :=
  ausschlussWenn (Wertung.ofBool (aufsichtsvoraussetzung629 l && !l.rechtskraeftigErledigt))

/-- **§ 629 Abs 3 Satz 1:** Wird der klagenden Qualifizierten Einrichtung die Anerkennung als Qualifizierte Einrichtung rechtskräftig aberkannt oder die Einrichtung rechtskräftig aufgelöst, so hat das Gericht das Verfahren zu beenden und die Klage zurückzuweisen: `besteht` die Pflicht bei rechtskräftiger Aberkennung oder Auflösung; sonst ‚nicht geregelt‘.
    * @key p629/abs3/satz1 -/
def verfahrenZuBeenden629 (rechtskraeftigAberkannt rechtskraeftigAufgeloest : Bool) : Ausgang :=
  folgeWenn (Wertung.ofBool (rechtskraeftigAberkannt || rechtskraeftigAufgeloest))

/-- **§ 629 Abs 3 Satz 2:** Das Gericht hat über die Verfahrenskosten in sinngemäßer Anwendung des § 51 zu entscheiden: Die Kostenfolge nach § 51 (`kostenfolge51`), wobei die Beendigung nach Satz 1 an die Stelle der Aufhebung oder Nichtigerklärung tritt (Annahme, siehe Spannungen); ohne Beendigung nach Satz 1 `nichtErfasst`.
    * @key p629/abs3/satz2 -/
def kostenentscheidung629 (verfahrenNachSatz1Beendet : Bool) (v : Verschulden51) : Kostenfolge51 :=
  kostenfolge51 verfahrenNachSatz1Beendet v

/-- **§ 629 Abs 4:** Mit Beendigung des Verfahrens gemäß Abs 3 endet die Streitanhängigkeit der Ansprüche der dem Verfahren beigetretenen Verbraucher und die Hemmung der Verjährung dieser Ansprüche: `besteht` (Ende beider Wirkungen) für den Anspruch eines beigetretenen Verbrauchers bei Beendigung nach Abs 3; sonst ‚nicht geregelt‘.
    * @key p629/abs4 -/
def beitrittswirkungenEnden629 (verfahrenNachAbs3Beendet : Bool) (verbraucherBeigetreten : Bool) : Ausgang :=
  folgeWenn (Wertung.ofBool (verfahrenNachAbs3Beendet && verbraucherBeigetreten))

/-! ## Zuständigkeit (§ 630) -/

/-- **§ 630 Abs 1 Satz 1 und 2:** Für die Durchführung des Verbandsklageverfahrens auf Abhilfe ist in erster Instanz ohne Rücksicht auf den Wert des Streitgegenstands ausschließlich das Handelsgericht Wien zuständig (Satz 1), ebenso für einstweilige Verfügungen in diesen Rechtssachen (Satz 2); das Ergebnis ist gleich wie in § 620 (`handelsgerichtWienZustaendig`).
    * @key p630/abs1/satz1
    * @key p630/abs1/satz2 -/
def gericht630 (verbandsklageverfahrenAufAbhilfe : Wertung) : Gericht620 :=
  handelsgerichtWienZustaendig verbandsklageverfahrenAufAbhilfe

/-- **§ 630 Abs 2:** Die Änderung dieses Gerichtsstands durch Vereinbarung der Parteien ist unzulässig: `ausgeschlossen` im Verbandsklageverfahren auf Abhilfe; sonst ‚nicht geregelt‘.
    * @key p630/abs2 -/
def gerichtsstandsvereinbarung630 (verbandsklageverfahren : Wertung) : Ausgang :=
  ausschlussWenn verbandsklageverfahren

/-- **§ 630 Abs 3:** Im Verbandsklageverfahren auf Abhilfe sind § 7 Abs 2 erster Satz und § 8 Abs 2 JN nicht anzuwenden: wie § 620 Abs 3 (`jnBestimmungAnzuwenden620`).
    * @key p630/abs3 -/
def jnBestimmungAnzuwenden630 (verbandsklageverfahren : Wertung) (b : JNBestimmung) : Ausgang :=
  jnBestimmungAnzuwenden620 verbandsklageverfahren b

/-! ## Vergleich (§ 631) -/

/-- **§ 631 Abs 1:** Ein Vergleich zwischen der Qualifizierten Einrichtung und der beklagten Partei muss zu seiner Wirksamkeit vom Gericht bestätigt werden: Ohne gerichtliche Bestätigung ist die Wirksamkeit `ausgeschlossen` (notwendige Bedingung); mit Bestätigung folgt daraus allein nichts (‚nicht geregelt‘).
    * @key p631/abs1 -/
def vergleichWirksam631 (gerichtlichBestaetigt : Bool) : Ausgang :=
  notwendigeBedingung (Wertung.ofBool gerichtlichBestaetigt)

/-- **§ 631 Abs 2:** Das Gericht darf einen Vergleich nur dann bestätigen, wenn er nicht im Widerspruch zu zwingenden Bestimmungen des nationalen Rechts steht und keine Bestimmungen enthält, die nicht vollstreckbar sind: Bei Widerspruch oder nicht vollstreckbaren Bestimmungen ist die Bestätigung `ausgeschlossen`; sonst ‚nicht geregelt‘ (die Bedingungen sind notwendig, nicht hinreichend); `offen`, wo eine offen ist und keine verletzt.
    * @key p631/abs2 -/
def bestaetigungZulaessig631 (widerspruchZuZwingendenBestimmungen enthaeltNichtVollstreckbareBestimmungen : Wertung) : Ausgang :=
  notwendigeBedingung (Wertung.und (Wertung.nicht widerspruchZuZwingendenBestimmungen) (Wertung.nicht enthaeltNichtVollstreckbareBestimmungen))

/-- **§ 631 Abs 3:** Ein gerichtlich bestätigter Vergleich bindet auch die beigetretenen Verbraucher: `besteht` die Bindung bei bestätigtem Vergleich für einen beigetretenen Verbraucher; sonst ‚nicht geregelt‘.
    * @key p631/abs3 -/
def bindungBeigetretenerVerbraucher631 (gerichtlichBestaetigt verbraucherBeigetreten : Bool) : Ausgang :=
  folgeWenn (Wertung.ofBool (gerichtlichBestaetigt && verbraucherBeigetreten))

/-- **§ 631 Abs 4:** Die durch einen Vergleich erwirkte Abhilfe erfolgt unbeschadet etwaiger weiterer den Verbrauchern nach Unionsrecht oder nationalem Recht zustehender Abhilfe, die nicht Gegenstand des Vergleichs war: `besteht` (die weitere Abhilfe bleibt unberührt), wenn sie zusteht und nicht Gegenstand des Vergleichs war; sonst ‚nicht geregelt‘; `offen`, wo eines offen ist und keines fehlt.
    * @key p631/abs4 -/
def weitereAbhilfeUnberuehrt631 (stehtDemVerbraucherZu gegenstandDesVergleichs : Wertung) : Ausgang :=
  folgeWenn (Wertung.und stehtDemVerbraucherZu (Wertung.nicht gegenstandDesVergleichs))

/-! ## Kostenersatz (§ 632) -/

/-- **§ 632 Satz 1 und 2:** Hat ein Verbraucher, der dem Verfahren beigetreten ist, durch Vorsatz Verfahrenskosten verursacht, so kann das Gericht auf Antrag einer Partei aussprechen, dass der Verbraucher für diese Verfahrenskosten solidarisch mit der zum Ersatz verurteilten Partei haftet (Satz 1); der Antrag ist spätestens mit der Vorlage des Kostenverzeichnisses zu stellen, das die betreffenden Kosten enthält (Satz 2): `besteht` die Befugnis bei beigetretenem Verbraucher, Vorsatz und einem Antrag, der spätestens mit der Vorlage des Kostenverzeichnisses gestellt wurde; sonst ‚nicht geregelt‘ (der Text nennt für einen verspäteten Antrag keine Rechtsfolge); `offen`, wenn der Vorsatz offen ist und die übrigen Voraussetzungen vorliegen.
    * @key p632/t1/satz1
    * @key p632/t1/satz2 -/
def solidarhaftung632 (verbraucherBeigetreten : Bool) (vorsatz : Wertung) (antragGestelltAm : Option Tag) (kostenverzeichnisVorgelegtAm : Tag) : Ausgang :=
  match antragGestelltAm with
  | none => .nichtGeregelt
  | some a => folgeWenn (Wertung.und (Wertung.ofBool verbraucherBeigetreten)
      (Wertung.und vorsatz (Wertung.ofBool (decide (a ≤ kostenverzeichnisVorgelegtAm)))))

/-! ## Besonderheiten der Entscheidung (§ 633) -/

/-- Der Antrag der Qualifizierten Einrichtung nach § 633: wann er gestellt wurde und auf welchen Teil der auferlegten Leistung er sich erstreckt (in derselben Einheit wie der Umfang der Leistung, etwa Cent; ‚soweit‘).
    * Keine Stelle des Gesetzes; Eingabe zu § 633. -/
structure Antrag633 where
  /-- Der Tag, an dem der Antrag gestellt wurde. -/
  gestelltAm : Tag
  /-- Der Teil der auferlegten Leistung, für den der Antrag gestellt wurde (Maßeinheit wie bei der Leistung). -/
  beantragterUmfang : Nat

/-- Der Ausspruch nach § 633: der Ausgang (Pflicht besteht oder nicht geregelt) und der Umfang, auf den sich der Ausspruch erstreckt.
    * Keine Stelle des Gesetzes; Ergebnisform zu § 633. -/
structure Ausspruch633 where
  /-- `besteht`, wenn der Ausspruch zu treffen ist, sonst ‚nicht geregelt‘. -/
  ausgang : Ausgang
  /-- Der Teil der auferlegten Leistung, für den schuldbefreiend nur an die Einrichtung geleistet werden kann (0, wenn § 633 nichts anordnet). -/
  umfang : Nat
  deriving DecidableEq, Repr

/-- **§ 633:** Wenn das Gericht in einem Urteil oder Beschluss der beklagten Partei die Verpflichtung zu einer Leistung auferlegt, so hat es zugleich auszusprechen, dass schuldbefreiend nur an die Qualifizierte Einrichtung geleistet werden kann, wenn und soweit diese das bis zum Schluss der mündlichen Verhandlung erster Instanz beantragt hat: Ist eine Leistung auferlegt (`leistungsumfang` > 0) und der Antrag rechtzeitig gestellt (am Schlusstag selbst noch rechtzeitig: ‚bis zum Schluss‘), so `besteht` die Pflicht zum Ausspruch, und zwar nur ‚soweit‘ der Antrag reicht: der Umfang ist das Kleinere von auferlegter Leistung und beantragtem Umfang (ein Antrag über 0 ordnet nichts an, ‚nicht geregelt‘); ohne rechtzeitigen Antrag oder ohne auferlegte Leistung ist § 633 ‚nicht geregelt‘ mit Umfang 0 (der Text nennt keine Rechtsfolge, kein Umkehrschluss).
    * @key p633/t1 -/
def ausspruchNurAnEinrichtungSchuldbefreiend633 (leistungsumfang : Nat) (antrag : Option Antrag633) (schlussDerVerhandlungErsterInstanzAm : Tag) : Ausspruch633 :=
  match antrag with
  | none => { ausgang := .nichtGeregelt, umfang := 0 }
  | some a =>
    let umfang := if a.gestelltAm ≤ schlussDerVerhandlungErsterInstanzAm then min leistungsumfang a.beantragterUmfang else 0
    { ausgang := folgeWenn (Wertung.ofBool (decide (0 < umfang))), umfang := umfang }

/-! ## Veröffentlichungen (§ 634) -/

/-- Die Art der Entscheidung, die § 634 zur Veröffentlichung in der Ediktsdatei vorsieht. -/
inductive Entscheidungsart634 where
  /-- Z 1: die Durchführung eines Verbandsklageverfahrens auf Abhilfe (§ 626). -/
  | durchfuehrung
  /-- Z 2: der Zwischenfeststellungsantrag. -/
  | zwischenfeststellungsantrag
  /-- Z 3: die einzelnen geltend gemachten Ansprüche. -/
  | einzelneAnsprueche
  /-- Z 4: die Bestätigung eines Vergleichs (§ 631). -/
  | vergleichsbestaetigung
  /-- Jede weitere Entscheidung oder Information (Abs 2). -/
  | weitere
  deriving DecidableEq, Repr

/-- **§ 634 Abs 1 Satz 1, Z 1 bis 4 und Schlussteil:** Das Gericht hat die Entscheidungen über die Durchführung, den Zwischenfeststellungsantrag, die einzelnen Ansprüche und die Bestätigung eines Vergleichs in der Ediktsdatei zu veröffentlichen (`besteht`); für weitere Entscheidungen regelt Abs 1 nichts (‚nicht geregelt‘).
    * @key p634/abs1/satz1
    * @key p634/abs1/z1
    * @key p634/abs1/z2
    * @key p634/abs1/z3
    * @key p634/abs1/z4
    * @key p634/abs1/s1 -/
def ediktsdateiPflicht634 : Entscheidungsart634 → Ausgang
  | .weitere => .nichtGeregelt
  | _ => .besteht

/-- **§ 634 Abs 2:** Das Gericht kann über Abs 1 hinaus auch weitere Entscheidungen oder Informationen im Verbandsklageverfahren auf Abhilfe in der Ediktsdatei veröffentlichen, wenn der Zweck des Verfahrens dies erfordert: `besteht` die Befugnis für weitere Entscheidungen, wenn der Zweck es erfordert; sonst ‚nicht geregelt‘ (für die Entscheidungen des Abs 1 gilt dessen Pflicht); `offen`, wenn offen ist, ob der Zweck es erfordert.
    * @key p634/abs2 -/
def weitereVeroeffentlichung634 (a : Entscheidungsart634) (zweckDesVerfahrensErfordertDies : Wertung) : Ausgang :=
  match a with
  | .weitere => folgeWenn zweckDesVerfahrensErfordertDies
  | _ => .nichtGeregelt

/-! ## Verjährung (§ 635) -/

/-- **§ 635 Satz 1 und 2:** Der Beitritt eines Verbrauchers hemmt die Verjährung des im Beitritt geltend gemachten Anspruchs (Satz 1), und zwar rückwirkend mit dem Zeitpunkt der Einbringung der Verbandsklage bei Gericht (Satz 2): Ob die Verjährung am Tag `t` gehemmt ist, wenn der Verbraucher beigetreten ist: `nein` vor der Einbringung der Klage, ab ihr `ja` (das Ende der Hemmung bestimmt § 635 nicht; siehe Spannungen); ein Beitritt vor der Einbringung der Klage ist unmöglich (`offen`).
    * @key p635/t1/satz1
    * @key p635/t1/satz2 -/
def verjaehrungGehemmtDurchBeitritt635 (klageEingebrachtAm beitrittAm : Tag) (t : Tag) : Wertung :=
  if beitrittAm < klageEingebrachtAm then .offen
  else if t < klageEingebrachtAm then .nein
  else .ja

/-- **§ 635 Satz 3:** Nach Zurückweisung einer Verbandsklage auf Abhilfe verbleibt einem Verbraucher, der mit einem Anspruch bereits beigetreten war, jedenfalls noch eine Frist von drei Monaten ab Rechtskraft der Zurückweisungsentscheidung, um den Anspruch in einem Einzelverfahren oder durch Beitritt zu einer Verbandsklage geltend zu machen: das früheste Ende dieser Mindestfrist (die Monate zählen nach `Datum.plusMonate`; die Verschiebung des Endes ist offen, `schiedsMonatsfristEnde`).
    * @key p635/t1/satz3 -/
def mindestfristNachZurueckweisungEnde635 (k : Fristkalender) (zurueckweisungRechtskraeftigAm : Datum) : Ende :=
  schiedsMonatsfristEnde k zurueckweisungRechtskraeftigAm 3

/-- Ob der beigetretene Verbraucher den Anspruch am Tag `t` noch geltend machen kann, soweit die Mindestfrist reicht: `ja` bis zum frühesten Ende, `nein` nach dem spätesten, dazwischen `offen`; die Verjährungsfrist selbst bleibt unberührt (‚jedenfalls‘ ist nur eine Untergrenze).
    * Keine eigene Stelle: Teil von § 635 Satz 3. -/
def mindestfristGewahrt635 (k : Fristkalender) (zurueckweisungRechtskraeftigAm : Datum) (t : Tag) : Wertung :=
  (mindestfristNachZurueckweisungEnde635 k zurueckweisungRechtskraeftigAm).rechtzeitig t

/-! ## Beispiele und Sätze -/

theorem bedenken629_beispiele :
    bedenkenWeiterzuleiten629 .ja = .besteht ∧ bedenkenWeiterzuleiten629 .nein = .nichtGeregelt ∧
    bedenkenWeiterzuleiten629 .offen = .offen := by decide

theorem aufsicht629_beispiele :
    verhandlungFortzusetzen629 { bedenkenWeitergeleitet := true, aberkennungsverfahrenBekannt := false, rechtskraeftigErledigt := false } = .besteht ∧
    verhandlungFortzusetzen629 { bedenkenWeitergeleitet := false, aberkennungsverfahrenBekannt := true, rechtskraeftigErledigt := false } = .besteht ∧
    verhandlungFortzusetzen629 { bedenkenWeitergeleitet := true, aberkennungsverfahrenBekannt := true, rechtskraeftigErledigt := true } = .nichtGeregelt ∧
    verhandlungFortzusetzen629 { bedenkenWeitergeleitet := false, aberkennungsverfahrenBekannt := false, rechtskraeftigErledigt := false } = .nichtGeregelt ∧
    endentscheidungZulaessig629 { bedenkenWeitergeleitet := true, aberkennungsverfahrenBekannt := false, rechtskraeftigErledigt := false } = .ausgeschlossen ∧
    endentscheidungZulaessig629 { bedenkenWeitergeleitet := false, aberkennungsverfahrenBekannt := true, rechtskraeftigErledigt := false } = .ausgeschlossen ∧
    endentscheidungZulaessig629 { bedenkenWeitergeleitet := true, aberkennungsverfahrenBekannt := true, rechtskraeftigErledigt := true } = .nichtGeregelt ∧
    endentscheidungZulaessig629 { bedenkenWeitergeleitet := false, aberkennungsverfahrenBekannt := false, rechtskraeftigErledigt := false } = .nichtGeregelt := by decide

/-- Fortsetzung der Verhandlung und Verbot der Endentscheidung gelten genau gleichzeitig (Abs 2). -/
theorem aufsicht629_fortsetzung_und_verbot (l : Aufsichtslage629) :
    (verhandlungFortzusetzen629 l = .besteht ↔ endentscheidungZulaessig629 l = .ausgeschlossen) := by
  unfold verhandlungFortzusetzen629 endentscheidungZulaessig629
  cases (aufsichtsvoraussetzung629 l && !l.rechtskraeftigErledigt) <;> simp [folgeWenn, ausschlussWenn, Wertung.ofBool]

theorem beendigung629_beispiele :
    verfahrenZuBeenden629 true false = .besteht ∧ verfahrenZuBeenden629 false true = .besteht ∧
    verfahrenZuBeenden629 true true = .besteht ∧ verfahrenZuBeenden629 false false = .nichtGeregelt ∧
    beitrittswirkungenEnden629 true true = .besteht ∧ beitrittswirkungenEnden629 true false = .nichtGeregelt ∧
    beitrittswirkungenEnden629 false true = .nichtGeregelt := by decide

/-- Die Kostenentscheidung des Abs 3 Satz 2 rechnet § 51: Bei Verschulden nur der Klägerin (der Einrichtung) kann ihr der Ersatz auferlegt werden, bei Verschulden beider hebt die Rechtsprechung auf, ohne Beendigung gilt § 51 nicht. -/
theorem kosten629_beispiele :
    kostenentscheidung629 true { klaeger := .ja, beklagter := .nein } = .ersatzAuferlegbar .klaeger ∧
    kostenentscheidung629 true { klaeger := .nein, beklagter := .ja } = .ersatzAuferlegbar .beklagter ∧
    kostenentscheidung629 true { klaeger := .nein, beklagter := .nein } = .gegenseitigAufgehoben ∧
    kostenentscheidung629 true { klaeger := .ja, beklagter := .ja } = .aufgehobenWegenBeiderseitigemVerschulden ∧
    kostenentscheidung629 true { klaeger := .offen, beklagter := .nein } = .offen ∧
    kostenentscheidung629 false { klaeger := .ja, beklagter := .nein } = .nichtErfasst := by decide

theorem gericht630_beispiele :
    gericht630 .ja = .handelsgerichtWien ∧ gericht630 .nein = .nichtGeregelt ∧ gericht630 .offen = .offen ∧
    gerichtsstandsvereinbarung630 .ja = .ausgeschlossen ∧ gerichtsstandsvereinbarung630 .nein = .nichtGeregelt ∧
    gerichtsstandsvereinbarung630 .offen = .offen ∧
    jnBestimmungAnzuwenden630 .ja .paragraph7Abs2Satz1 = .ausgeschlossen ∧
    jnBestimmungAnzuwenden630 .ja .paragraph8Abs2 = .ausgeschlossen ∧
    jnBestimmungAnzuwenden630 .ja .andere = .nichtGeregelt ∧
    jnBestimmungAnzuwenden630 .nein .paragraph7Abs2Satz1 = .nichtGeregelt := by decide

theorem vergleich631_beispiele :
    vergleichWirksam631 false = .ausgeschlossen ∧ vergleichWirksam631 true = .nichtGeregelt ∧
    bestaetigungZulaessig631 .nein .nein = .nichtGeregelt ∧
    bestaetigungZulaessig631 .ja .nein = .ausgeschlossen ∧
    bestaetigungZulaessig631 .nein .ja = .ausgeschlossen ∧
    bestaetigungZulaessig631 .offen .nein = .offen ∧
    bestaetigungZulaessig631 .offen .ja = .ausgeschlossen ∧
    bindungBeigetretenerVerbraucher631 true true = .besteht ∧ bindungBeigetretenerVerbraucher631 true false = .nichtGeregelt ∧
    bindungBeigetretenerVerbraucher631 false true = .nichtGeregelt ∧
    weitereAbhilfeUnberuehrt631 .ja .nein = .besteht ∧ weitereAbhilfeUnberuehrt631 .ja .ja = .nichtGeregelt ∧
    weitereAbhilfeUnberuehrt631 .nein .nein = .nichtGeregelt ∧ weitereAbhilfeUnberuehrt631 .ja .offen = .offen := by decide

theorem kostenersatz632_beispiele :
    solidarhaftung632 true .ja (some (tagNr 2026 3 4)) (tagNr 2026 3 4) = .besteht ∧
    solidarhaftung632 true .ja (some (tagNr 2026 3 3)) (tagNr 2026 3 4) = .besteht ∧
    solidarhaftung632 true .ja (some (tagNr 2026 3 5)) (tagNr 2026 3 4) = .nichtGeregelt ∧
    solidarhaftung632 true .nein (some (tagNr 2026 3 4)) (tagNr 2026 3 4) = .nichtGeregelt ∧
    solidarhaftung632 false .ja (some (tagNr 2026 3 4)) (tagNr 2026 3 4) = .nichtGeregelt ∧
    solidarhaftung632 true .ja none (tagNr 2026 3 4) = .nichtGeregelt ∧
    solidarhaftung632 true .offen (some (tagNr 2026 3 4)) (tagNr 2026 3 4) = .offen ∧
    solidarhaftung632 true .offen (some (tagNr 2026 3 5)) (tagNr 2026 3 4) = .nichtGeregelt := by decide

theorem entscheidung633_beispiele :
    ausspruchNurAnEinrichtungSchuldbefreiend633 100 (some ⟨tagNr 2026 3 4, 100⟩) (tagNr 2026 3 4) = ⟨.besteht, 100⟩ ∧
    ausspruchNurAnEinrichtungSchuldbefreiend633 100 (some ⟨tagNr 2026 3 5, 100⟩) (tagNr 2026 3 4) = ⟨.nichtGeregelt, 0⟩ ∧
    ausspruchNurAnEinrichtungSchuldbefreiend633 100 none (tagNr 2026 3 4) = ⟨.nichtGeregelt, 0⟩ ∧
    ausspruchNurAnEinrichtungSchuldbefreiend633 0 (some ⟨tagNr 2026 3 3, 100⟩) (tagNr 2026 3 4) = ⟨.nichtGeregelt, 0⟩ := by decide

/-- ‚Soweit‘ (§ 633): Beantragt die Einrichtung nur einen Teil der auferlegten Leistung, erstreckt sich der Ausspruch nur auf diesen Teil; beantragt sie mehr, als auferlegt ist, nur auf die auferlegte Leistung; ein Antrag über nichts ordnet nichts an. -/
theorem entscheidung633_soweit :
    ausspruchNurAnEinrichtungSchuldbefreiend633 100 (some ⟨tagNr 2026 3 4, 40⟩) (tagNr 2026 3 4) = ⟨.besteht, 40⟩ ∧
    ausspruchNurAnEinrichtungSchuldbefreiend633 100 (some ⟨tagNr 2026 3 4, 250⟩) (tagNr 2026 3 4) = ⟨.besteht, 100⟩ ∧
    ausspruchNurAnEinrichtungSchuldbefreiend633 100 (some ⟨tagNr 2026 3 4, 1⟩) (tagNr 2026 3 4) = ⟨.besteht, 1⟩ ∧
    ausspruchNurAnEinrichtungSchuldbefreiend633 1 (some ⟨tagNr 2026 3 4, 100⟩) (tagNr 2026 3 4) = ⟨.besteht, 1⟩ ∧
    ausspruchNurAnEinrichtungSchuldbefreiend633 100 (some ⟨tagNr 2026 3 4, 0⟩) (tagNr 2026 3 4) = ⟨.nichtGeregelt, 0⟩ := by decide

/-- Der Umfang des Ausspruchs übersteigt nie die auferlegte Leistung und nie den beantragten Umfang. -/
theorem entscheidung633_umfang_hoechstens (n : Nat) (a : Antrag633) (schluss : Tag) :
    (ausspruchNurAnEinrichtungSchuldbefreiend633 n (some a) schluss).umfang ≤ n ∧
    (ausspruchNurAnEinrichtungSchuldbefreiend633 n (some a) schluss).umfang ≤ a.beantragterUmfang := by
  unfold ausspruchNurAnEinrichtungSchuldbefreiend633
  by_cases h : a.gestelltAm ≤ schluss
  · simp only [h, ite_true]
    exact ⟨Nat.min_le_left _ _, Nat.min_le_right _ _⟩
  · simp only [h, ite_false]
    exact ⟨Nat.zero_le _, Nat.zero_le _⟩

theorem ediktsdatei634_beispiele :
    ediktsdateiPflicht634 .durchfuehrung = .besteht ∧ ediktsdateiPflicht634 .zwischenfeststellungsantrag = .besteht ∧
    ediktsdateiPflicht634 .einzelneAnsprueche = .besteht ∧ ediktsdateiPflicht634 .vergleichsbestaetigung = .besteht ∧
    ediktsdateiPflicht634 .weitere = .nichtGeregelt ∧
    weitereVeroeffentlichung634 .weitere .ja = .besteht ∧ weitereVeroeffentlichung634 .weitere .nein = .nichtGeregelt ∧
    weitereVeroeffentlichung634 .weitere .offen = .offen ∧
    weitereVeroeffentlichung634 .durchfuehrung .ja = .nichtGeregelt := by decide

/-- Rückwirkung: Klage am 4. 3. 2026, Beitritt am 10. 5. 2026; die Hemmung beginnt mit der Einbringung. Ein Beitritt vor der Klage ist unmöglich (`offen`). -/
theorem verjaehrung635_beispiele :
    verjaehrungGehemmtDurchBeitritt635 (tagNr 2026 3 4) (tagNr 2026 5 10) (tagNr 2026 3 3) = .nein ∧
    verjaehrungGehemmtDurchBeitritt635 (tagNr 2026 3 4) (tagNr 2026 5 10) (tagNr 2026 3 4) = .ja ∧
    verjaehrungGehemmtDurchBeitritt635 (tagNr 2026 3 4) (tagNr 2026 5 10) (tagNr 2026 5 10) = .ja ∧
    verjaehrungGehemmtDurchBeitritt635 (tagNr 2026 3 4) (tagNr 2026 3 4) (tagNr 2026 3 4) = .ja ∧
    verjaehrungGehemmtDurchBeitritt635 (tagNr 2026 3 4) (tagNr 2026 3 3) (tagNr 2026 3 4) = .offen := by decide

/-- Zurückweisung rechtskräftig am Mittwoch, 4. 3. 2026: drei Monate bis Donnerstag, 4. 6. 2026 (Fronleichnam: die Verschiebung ist offen). -/
theorem mindestfrist635_beispiele :
    mindestfristGewahrt635 kalender2026 ⟨2026, 3, 4⟩ (tagNr 2026 6 3) = .ja ∧
    mindestfristGewahrt635 kalender2026 ⟨2026, 3, 4⟩ (tagNr 2026 6 4) = .ja ∧
    mindestfristGewahrt635 kalender2026 ⟨2026, 3, 4⟩ (tagNr 2026 6 5) = .offen ∧
    mindestfristGewahrt635 kalender2026 ⟨2026, 3, 4⟩ (tagNr 2026 6 6) = .nein ∧
    mindestfristGewahrt635 kalender2026 ⟨2026, 8, 10⟩ (tagNr 2026 11 10) = .ja ∧
    mindestfristGewahrt635 kalender2026 ⟨2026, 8, 10⟩ (tagNr 2026 11 11) = .nein := by decide

end AustrianLawLean.ZPO.VerbandsklageVerfahren629

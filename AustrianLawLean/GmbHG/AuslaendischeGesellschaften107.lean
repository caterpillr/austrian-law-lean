import AustrianLawLean.GmbHG.Aufloesung84
import AustrianLawLean.GmbHG.Verfahren102
import AustrianLawLean.GmbHG.Liquidation89
import AustrianLawLean.GmbHG.Anmeldung9
import AustrianLawLean.GmbHG.Vertragsaenderung49
import AustrianLawLean.UGB.FirmenbuchFuehrung

/-!
# Zweigniederlassungen ausländischer Gesellschaften (§§ 107, 112, 113, 114 GmbHG)

Das Modul erfasst die inländische Zweigniederlassung einer Gesellschaft mit beschränkter Haftung mit Sitz im Ausland: die Pflicht zur Anmeldung durch die Geschäftsführer (§ 107 Abs 1), den ständigen Vertreter, den Gesellschaften aus Drittstaaten bestellen müssen und Gesellschaften aus der Europäischen Union oder dem Europäischen Wirtschaftsraum bestellen können, mit der Unwirksamkeit einer Beschränkung seiner Vertretungsmacht und der Gesamtvertretung (Abs 2), die Zeichnung der Namensunterschrift (Abs 3), die Beilagen der Anmeldung mit dem Verweis auf § 12 Abs 2 UGB (Abs 4), die einzutragenden Angaben neben § 12 Abs 3 UGB (Abs 5), die Anmeldung von Insolvenzverfahren und Änderungen des Gesellschaftsvertrags mit dem Verweis auf § 51 Abs 1 und 2 (Abs 6) und die Befugnis des ständigen Vertreters zu weiteren Anmeldungen (Abs 7); dazu die gesonderte Buchführung über die inländischen Geschäfte (§ 112), die Auflösung der Zweigniederlassung in sinngemäßer Anwendung des § 86 und ihre Abwicklung nach den Bestimmungen über die Liquidation (§ 113) und die sinngemäße Anwendung des § 102 (§ 114). Die Verweise rechnen über `Aufloesung84.verfuegung86`, `Aufloesung84.berufung86`, `Liquidation89.verteilung91`, `Verfahren102.zuweisung102`, `Vertragsaenderung49.anmeldung51` und `Vertragsaenderung49.veroeffentlichung51`, die Pflichten neben dem UGB über `UGB.FirmenbuchFuehrung` (§ 12 UGB) und `Anmeldung9.fehlendeAngaben11`.

Fassung: RIS, geltende Fassung vom 20. Dezember 2026, CC BY 4.0, GmbHG (Gesetzesnummer `10001720`): § 107 (`NOR40070219`), § 112 (`NOR12023110`), § 113 (`NOR12038619`), § 114 (`NOR12038620`).

Zitate:
* **§ 107 GmbHG:**
  * § 107 Abs 1: „Liegt der Sitz einer Gesellschaft mit beschränkter Haftung im Ausland, so ist die Gesellschaft durch die Geschäftsführer zur Eintragung in das Firmenbuch anzumelden, wenn sie eine inländische Zweigniederlassung hat.“
  * § 107 Abs 2 Satz 1: „Gesellschaften, deren Personalstatut nicht das Recht eines Mitgliedstaats der Europäischen Union oder eines Vertragsstaats des Abkommens über die Schaffung eines Europäischen Wirtschaftsraumes, BGBl. Nr. 909/1993, ist, haben für den gesamten Geschäftsbetrieb der Zweigniederlassung mindestens eine Person zu bestellen, die zur ständigen gerichtlichen und außergerichtlichen Vertretung der Gesellschaft befugt ist und ihren gewöhnlichen Aufenthalt im Inland hat; eine Beschränkung des Umfangs ihrer Vertretungsmacht ist Dritten gegenüber unwirksam.“
  * § 107 Abs 2 Satz 2: „Die Vertretungsbefugnis kann jedoch an mehrere Personen gemeinschaftlich erteilt werden (Gesamtvertretung).“
  * § 107 Abs 2 Satz 3: „Gesellschaften, deren Personalstatut das Recht eines Mitgliedstaats der Europäischen Union oder des Europäischen Wirtschaftsraums ist, können einen solchen ständigen Vertreter bestellen.“
  * § 107 Abs 3: „Die Geschäftsführer der Gesellschaft haben ihre Namensunterschrift zur Aufbewahrung beim Gericht zu zeichnen; wird ein ständiger Vertreter gemäß Abs. 2 bestellt, so hat auch dieser seine Namensunterschrift zur Aufbewahrung beim Gericht zu zeichnen.“
  * § 107 Abs 4 Satz 1: „Für die Anmeldung gilt § 12 Abs. 2 UGB.“
  * § 107 Abs 4 Satz 2: „Der Anmeldung sind der Gesellschaftsvertrag in der geltenden Fassung in öffentlich beglaubigter Abschrift und, sofern der Gesellschaftsvertrag nicht in deutscher Sprache erstellt ist, eine beglaubigte Übersetzung in deutscher Sprache beizufügen.“
  * § 107 Abs 5 Satz 1: „In das Firmenbuch einzutragen sind neben den in § 12 Abs. 3 UGB geforderten auch die Angaben gemäß § 11 und gemäß §§ 3 und 5 FBG mit Ausnahme der Angaben über die Gesellschafter, die von ihnen übernommenen Stammeinlagen und die hierauf geleisteten Einzahlungen sowie der Angaben über die Aufsichtsratsmitglieder.“
  * § 107 Abs 5 Satz 2: „Ist gemäß Abs. 2 ein ständiger Vertreter bestellt, so sind der Name, das Geburtsdatum und die für Zustellungen maßgebliche inländische Geschäftsanschrift dieses Vertreters sowie der Beginn und die Art (Einzel- oder Gesamtvertretung) seiner Vertretungsbefugnis einzutragen.“
  * § 107 Abs 6 Satz 1: „Die Eröffnung oder die Abweisung eines Insolvenz- oder ähnlichen Verfahrens über das Vermögen der Gesellschaft sowie Änderungen des Gesellschaftsvertrags sind zur Eintragung in das Firmenbuch anzumelden.“
  * § 107 Abs 6 Satz 2: „Für die Anmeldung der Änderung des Gesellschaftsvertrags gilt § 51 Abs. 1 und 2 sinngemäß, soweit nicht das ausländische Recht Abweichungen notwendig macht.“
  * § 107 Abs 7 Satz 1: „Für Anmeldungen zur Eintragung in das Firmenbuch, ausgenommen die Anmeldung gemäß Abs. 1, ist neben den Geschäftsführern auch der Vertreter gemäß Abs. 2 befugt.“
  * § 107 Abs 7 Satz 2: „Im übrigen gilt § 12 Abs. 4 UGB.“
* **§ 112 GmbHG:**
  * § 112: „Die für das Inland bestellte Vertretung hat über die inländischen Geschäfte gesondert Bücher zu führen.“
* **§ 113 GmbHG:**
  * § 113 Abs 1: „Die Auflösung der inländischen Zweigniederlassung einer ausländischen Gesellschaft kann in sinngemäßer Anwendung des § 86 erfolgen.“
  * § 113 Abs 2: „Die Abwicklung der Geschäfte der inländischen Zweigniederlassung hat unter sinngemäßer Anwendung der Bestimmungen über die Abwicklung von Gesellschaften mit beschränkter Haftung zu erfolgen.“
* **§ 114 GmbHG:**
  * § 114: „Der § 102 ist auf ausländische Gesellschaften sinngemäß anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 20. Dezember 2026, Justiz, mit Text: § 107 (5 Treffer, alle gelesen), § 112 (1 Treffer, gelesen), § 113 (0 Treffer), § 114 (0 Treffer). 0 Treffer heißen nur, dass unter „GmbHG §113“ und „GmbHG §114“ nichts verzeichnet ist. VwGH/VfGH: nicht abgefragt. Rechtssätze im Wortlaut:
* § 107, OGH **RS0112341** (`ECLI:AT:OGH0002:1999:RS0112341`, 6Ob124/99z; 6Ob123/99b; 6Ob122/99f; 6Ob44/04w; 6Ob43/04y; 6Ob232/07x; 4Ob119/11w; 6Ob185/13v; 9Ob74/21d; 2022-01-27): »Die Rechtsfähigkeit und Handlungsfähigkeit der in einem Mitgliedstaat rechtswirksam errichteten ausländischen juristischen Person ist im Zusammenhang mit der Errichtung einer Zweigniederlassung in Österreich nach jenem Recht zu beurteilen, nach dem die juristische Person gegründet wurde, sofern sich ihr satzungsgemäßer Sitz oder die Hauptverwaltung oder die Hauptniederlassung in einem Mitgliedstaat befinden. Der Umstand, dass sich Hauptverwaltung oder Hauptniederlassung nicht im Gründungsstaat (wohl aber in einem anderen Mitgliedstaat) befinden, steht in diesem Fall einer Anerkennung der Rechtspersönlichkeit der ausländischen Gesellschaft nicht entgegen.« Einordnung: Anerkennung der Rechtspersönlichkeit nach dem Gründungsrecht (Kollisionsrecht und Niederlassungsfreiheit); nicht modelliert. Das Personalstatut ist in `bestellpflicht107` eine Eingabe.
* § 107, OGH **RS0112344** (`ECLI:AT:OGH0002:1999:RS0112344`, 6Ob124/99z; 6Ob123/99b; 6Ob122/99f; 9ObA125/08k; 3Ob108/13y; 2014-01-22): »Der im Zuge der Umsetzung der Zweigniederlassungsrichtlinie durch das EU-GesRÄG neugefasste § 107 steht damit mit Artikel 48 EG (früher Artikel 58 EGV) in Einklang, der die Niederlassungsfreiheit auch Gesellschaften zugesteht, die nach den Rechtsvorschriften eines Mitgliedstaates gegründet wurden und ihren (statutarischen) Sitz in einem Mitgliedstaat haben, und zwar unabhängig davon, ob sich ihr Ort der Hauptverwaltung oder der Hauptniederlassung im Gründungsstaat befindet.« Einordnung: Bestätigt die Vereinbarkeit des § 107 mit der Niederlassungsfreiheit; Quelle, kein eigener Satz. Er belegt, dass § 107 durch das EU-GesRÄG neu gefasst wurde (wichtig für RS0060165).
* § 107, OGH **RS0112342** (`ECLI:AT:OGH0002:1999:RS0112342`, 6Ob124/99z; 6Ob123/99b; 6Ob122/99f; 1999-11-11): »Soweit nach Artikel 13 Abs 3 HGB das Personalstatut der ausländischen juristischen Personen ins Firmenbuch einzutragen ist, ergibt die EU-konforme Auslegung dieses Begriffes im Sinn der dargelegten Grundsätze die Erfassung der Rechtsordnung jenes Mitgliedstaates, in dem sich der statutarische Sitz der juristischen Person befindet und nach dessen Recht sie wirksam gegründet wurde; im vorliegenden Fall ist das Großbritannien.« Einordnung: Betrifft Art 13 Abs 3 HGB (frühere Rechtslage, heute § 12 Abs 3 UGB) und den Begriff des Personalstatuts; im Modell ist das Personalstatut Eingabe (`Personalstatut107`), seine Bestimmung ist nicht gerechnet.
* § 107, OGH **RS0045451** (`ECLI:AT:OGH0002:1975:RS0045451`, 8Ob187/74; 1975-02-12): »Die gesellschaftsrechtlichen Verhältnisse der inländischen Niederlassung einer ausländischen Gesellschaft sind nach österreichischem Recht zu beurteilen. Dies gilt auch für die Vertretungsrechte der inländischen Organe.« Einordnung: Entscheidung von 1975 zu einer früheren Fassung des § 107 (vor dem EU-GesRÄG); Kollisionsrecht, nicht modelliert. Die Vertretungsmacht des ständigen Vertreters regelt heute § 107 Abs 2 selbst (`beschraenkung107`).
* § 107, OGH **RS0060165** (`ECLI:AT:OGH0002:1963:RS0060165`, 7Ob244/63; 1963-09-25): »Eine ausländische (deutsche) GmbH kann nur dann Komplementärin einer inländischen Kommanditgesellschaft sein, wenn sie gemäß § 107 GmbHG die Eintragung einer inländischen Niederlassung erwirkt hat.« Einordnung: Über den Wortlaut hinaus, zu einer früheren Fassung des § 107 (Entscheidung von 1963, vor der Neufassung durch das EU-GesRÄG, siehe RS0112344); Sicht der Rechtsprechung in `komplementaer107` (siehe Spannungen).
* § 112, OGH **RS0022723** (`ECLI:AT:OGH0002:1985:RS0022723`, 6Ob757/83; 1985-11-28): »Adäquat kausale Folgen einer mangelhaften Buchung schuldändernder Vereinbarungen oder schuldtilgender Vorgänge, wie Nachlässe, Rückverrechnungen und Zahlungen, sowie einer Unterlassung der Buchung von Vorschußgewährungen an Dienstnehmer und sonstiger festgestellter Mängel sind sowohl die fachmännische Begutachtung des tatsächlichen Standes der Buchhaltung, die Nachtragung der erforderlichen Buchungsvorgänge, als auch die Verfolgung vermeintlicher Ansprüche ohne Berücksichtigung der nicht verbuchten schuldtilgenden Vorgänge.« Einordnung: Kausalität bei mangelhafter Buchführung (Schadenersatz); betrifft die Folgen einer Verletzung der Buchführungspflicht, nicht ihren Umfang; nicht modelliert.

## Spannungen

### Eine ausländische GmbH ist nur mit eingetragener Niederlassung Komplementärin
**Art:** Ergänzung

**Wortlaut:** § 107 Abs 1 GmbHG: „Liegt der Sitz einer Gesellschaft mit beschränkter Haftung im Ausland, so ist die Gesellschaft durch die Geschäftsführer zur Eintragung in das Firmenbuch anzumelden, wenn sie eine inländische Zweigniederlassung hat.“ (`NOR40070219`)

**Rechtsprechung:** OGH RS0060165, 7Ob244/63 vom 25. 9. 1963: »Eine ausländische (deutsche) GmbH kann nur dann Komplementärin einer inländischen Kommanditgesellschaft sein, wenn sie gemäß § 107 GmbHG die Eintragung einer inländischen Niederlassung erwirkt hat.«

**Modell:** Der geltende Wortlaut ordnet eine Anmeldepflicht an, sagt aber nichts über die Fähigkeit, Komplementärin zu sein (‚nicht geregelt‘). Der Rechtssatz erging 1963 zu einer früheren Fassung, vor der Neufassung durch das EU-GesRÄG (RS0112344), und vor der Anerkennung nach dem Gründungsrecht (RS0112341). `komplementaer107` rechnet beide Sichten: nach der Rechtsprechung ist die Eintragung notwendige Bedingung (ohne sie `ausgeschlossen`). `komplementaer107_wortlaut_und_rechtsprechung` zeigt den Unterschied.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Gesamtvertretung und Aufenthalt (§ 107 Abs 2 Satz 1 und 2):** Satz 1 verlangt ‚mindestens eine Person‘ mit gewöhnlichem Aufenthalt im Inland, Satz 2 erlaubt die gemeinschaftliche Erteilung. Ob dann jede Gesamtvertreterin den Aufenthalt im Inland haben muss oder eine genügt, sagt der Text nicht: `LesartGesamt107`, beide rechnen (`bestellpflichtNach107`), zusammen `bestellpflicht107`; `gesamt107_lesarten` zeigt die Abweichung.
* **‚einen solchen ständigen Vertreter‘ (§ 107 Abs 2 Satz 3):** Ob der Bezug auf Satz 1 auch dessen zweiten Halbsatz (Unwirksamkeit einer Beschränkung) umfasst oder nur die Merkmale des Vertreters, sagt der Text nicht: `LesartSolcher107`, beide rechnen (`beschraenkungNach107`), zusammen `beschraenkung107`; `beschraenkung107_beispiele`.
* **Firmenbuchnummer der Gesellschafter (§ 107 Abs 5 Satz 1):** Das Modell zählt die Firmenbuchnummer eines Gesellschafters (§ 11 Satz 2 ‚gegebenenfalls die Firmenbuchnummer‘) zu den ‚Angaben über die Gesellschafter‘ (Annahme, `angabe11Einzutragen107`).
* **‚ähnliches Verfahren‘ (§ 107 Abs 6 Satz 1):** Ob ein ausländisches Verfahren einem Insolvenzverfahren ähnlich ist, ist eine Wertung (`anmeldepflicht107Abs6`).
* **Sitz der Gesellschaft (§ 114 mit § 102):** § 102 nennt das Gericht ‚für den Sitz der Gesellschaft‘; bei einer ausländischen Gesellschaft liegt der Sitz im Ausland. Welches Gericht sinngemäß zuständig ist (etwa das am Ort der Zweigniederlassung), rechnet das Modell nicht; es rechnet nur die Zuweisung an das Verfahren außer Streitsachen (`zuweisung114`).
* **Abwicklung der Zweigniederlassung (§ 113 Abs 2):** Die Zweigniederlassung ist kein eigener Rechtsträger. Welche Bestimmungen über die Liquidation auf die Abwicklung ihrer Geschäfte passen (Gläubigeraufruf, Sperrfrist, Verteilung an wen), sagt der Text nicht; das Modell rechnet die Sperrfrist des § 91 Abs 3 (`verteilung113`) und lässt die Verteilung an die Gesellschafter offen.

## Befunde

Das Modul `AuslaendischeGesellschaften107` bildet §§ 107, 112, 113 und 114 in Definitionen und Sätzen ab; alle Sätze sind vollständig bewiesen.

* **Abgleich mit `UGB.FirmenbuchFuehrung` (`anmeldepflicht107_wie_12`, `maengel107_und_12`, `vertreter107_und_12`):** Die Anmeldepflicht des § 107 Abs 1 besteht für alle Eingaben genau dann, wenn § 12 Abs 1 UGB die Eintragung verlangt. Fehlt nach § 107 Abs 4 nichts, ist die Anmeldung auch nach § 12 Abs 2 UGB vollständig (für alle Eingaben); umgekehrt nicht (Abschrift und Übersetzung des Gesellschaftsvertrags). Für einen ständigen Vertreter, dessen Befugnis die Zweigniederlassung erfasst, lässt § 12 Abs 3 Satz 3 UGB die Eintragung offen; § 107 Abs 5 Satz 2 verlangt sie.
* **Abgleich mit `GmbHG.Anmeldung9` (`fehlendeAngaben107_teil`, `fehlendeAngaben107_beispiele`):** Was nach § 107 Abs 5 Satz 1 fehlt, fehlt für alle Eingaben auch nach § 11; nicht verlangt sind Gesellschafter, ihre Firmenbuchnummer, Stammeinlagen und Einzahlungen und der Aufsichtsrat.
* **Abgleich mit `GmbHG.Vertragsaenderung49` (`anmeldungAenderung107_wie_51`):** Macht das ausländische Recht keine Abweichung notwendig, rechnet die Anmeldung der Änderung des Gesellschaftsvertrags für alle Eingaben wie § 51 Abs 1; macht es eine notwendig, sagt § 107 Abs 6 nichts. § 51 Abs 3 ist vom Verweis nicht erfasst (`verweis51_107_umfang`).
* **Abgleich mit `GmbHG.Aufloesung84` und `GmbHG.Liquidation89` (`aufloesung113_wie_86`, `berufung113_feiertag`, `verweis113_umfang`, `verteilung113_feiertag`):** Die Auflösung der Zweigniederlassung rechnet für alle Wertungen wie die Auflösung nach § 86 Abs 1, die Berufung wie § 86 Abs 3 (Zustellung am 24. 11. 2026, Ende am 9. 12. nach dem Feiertag), die Verteilung wie § 91 Abs 3 (Veröffentlichung am 8. 9. 2026, Ende rechnerisch am Feiertag 8. 12.).
* **Abgleich mit `GmbHG.Verfahren102` (`zuweisung114_wie_102`):** Für eine ausländische Gesellschaft rechnet § 114 für alle Angelegenheiten wie § 102; für eine inländische sagt § 114 nichts.
* **Ständiger Vertreter (`bestellpflicht107_beispiele`, `gesamt107_lesarten`, `beschraenkung107_beispiele`):** Eine Gesellschaft aus einem Drittstaat muss einen Vertreter mit Aufenthalt im Inland bestellen, eine aus der Europäischen Union kann es. Bei Gesamtvertretung durch zwei Personen, von denen eine im Inland lebt, weichen die Lesarten ab (`offen`).

**Annahmen:**

* Kodierung: Pflicht, Befugnis oder Wirkung = `besteht`, ausdrücklich ausgeschlossen oder unwirksam = `ausgeschlossen`, Norm schweigt = ‚nicht geregelt‘.
* Das Personalstatut, der gewöhnliche Aufenthalt im Inland und die Befugnis zur ständigen gerichtlichen und außergerichtlichen Vertretung sind Tatsachen (Eingaben); ob ein Verfahren einem Insolvenzverfahren ähnlich ist ob das ausländische Recht eine Abweichung notwendig macht und ob die Angaben nach §§ 3 und 5 FBG vollständig eingetragen sind, sind Wertungen.
* Tage als `KalenderTag`. Die Fristen der Verweisziele rechnen in den Zielmodulen (zwei Wochen nach § 86 Abs 3 mit dem Rahmen als Eingabe, drei Monate nach § 91 Abs 3 mit offenem Rahmen).

## Mutationstest

`tools/mutiere.py` mit `-j 1` (voller Lauf): 65 Mutanten, 63 gültig, 56 getötet, 7 überlebt, 2 ungültig.

Alle sieben Überlebenden sind gleichwertig: vertauschte Argumente von `Vertragsaenderung49.beide49` in `bestellpflicht107` und `beschraenkung107` (gleich oder `offen`, also symmetrisch); ein anderes Ziel desselben Zweigs von `verweis51_107` (`abs1` und `abs2`) in `anmeldungAenderung107` und von `verweis113` (Abs 1 bis 3 des § 86) in `aufloesung113` und `berufung113`; vertauschte Argumente von `Nachschuesse72.anwenden73` in `veroeffentlichungAenderung107` (`Vertragsaenderung49.veroeffentlichung51` mit veränderten Bestimmungen ist immer `besteht`) und `abwicklung113` (`verweis113 .abwicklung` ist `besteht`, und `folgeWenn` ergibt nie `ausgeschlossen`).

Nachlauf nach dem Review mit `-j 1` über die neue Definition `angabenVollstaendig107` (Angaben nach §§ 3 und 5 FBG als Wertung): 4 Mutanten, 3 gültig, 3 getötet, 0 überlebt, 1 ungültig.

## Kundmachung auf EVI

**Heute:** § 6 Abs 1 Satz 1 WZEVI-Gesetz (`NOR40252952`): „Die in Bundesgesetzen angeordneten Verlautbarungen in der Wiener Zeitung oder im Amtsblatt zur Wiener Zeitung haben anstelle dieses Mediums auf EVI zu erfolgen.“ (seit 1. Juli 2023, § 12 Abs 1 und 2, `NOR40269681`). EVI ist die Elektronische Verlautbarungs- und Informationsplattform des Bundes. Über den Verweis auf § 51 Abs 2 ist die Verlautbarung heute auf EVI vorzunehmen.

## Nicht modelliert

Nicht abgebildet sind die Anerkennung ausländischer Gesellschaften nach dem Gründungsrecht (RS0112341), die Bestimmung des Personalstatuts (RS0112342), die Folgen mangelhafter Buchführung (RS0022723), der Inhalt der Angaben nach §§ 3 und 5 FBG (nicht gelesen; ob sie eingetragen sind, ist in `angabenVollstaendig107` eine Wertung) und das Gericht am Ort der Zweigniederlassung nach § 114.

* @nicht-modelliert p107/abs7/satz2: Verweis auf § 12 Abs 4 UGB, der seinerseits auf die ‚für einen derartigen Rechtsträger bestehenden inländischen Vorschriften‘ verweist; das Verweisziel ist im Projekt nicht modelliert (`UGB.FirmenbuchFuehrung` führt § 12 Abs 4 als nicht modelliert), und welche Vorschriften es im Einzelnen sind, sagt der Text nicht.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 107, 112, 113, 114 GmbHG, OGH RS0060165 | `anmeldepflicht107_wie_12`, `fehlendeAngaben107_teil`, `aufloesung113_wie_86`, `zuweisung114_wie_102`, `anmeldungAenderung107_wie_51`, `komplementaer107_wortlaut_und_rechtsprechung`

namespace AustrianLawLean.GmbHG.AuslaendischeGesellschaften107

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Ende Regel argKalender)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (ausschlussWenn folgeWenn notwendigeBedingung)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)

/-- Welche Sicht gerechnet wird: der Wortlaut oder die Rechtsprechung (keine Voreinstellung). -/
inductive Sicht107 where
  | wortlaut
  | rechtsprechung
  deriving DecidableEq, Repr

/-! ## Anmeldung der Zweigniederlassung (§ 107 Abs 1, 3 und 7) -/

/-- **§ 107 Abs 1:** Ist die Gesellschaft zur Eintragung in das Firmenbuch anzumelden? Liegt ihr Sitz im Ausland und hat sie eine inländische Zweigniederlassung: `besteht` (durch die Geschäftsführer, `anmeldebefugt107`); sonst sagt Abs 1 nichts (‚nicht geregelt‘).
    * @key p107/abs1 -/
def anmeldepflicht107 (sitzImAusland inlaendischeZweigniederlassung : Bool) : Ausgang :=
  if sitzImAusland && inlaendischeZweigniederlassung then .besteht else .nichtGeregelt

/-- Welche Anmeldung vorgenommen wird. -/
inductive Anmeldung107 where
  /-- Die Anmeldung der Gesellschaft nach Abs 1. -/
  | nachAbs1
  /-- Eine andere Anmeldung zur Eintragung (etwa nach Abs 6). -/
  | andere
  deriving DecidableEq, Repr

/-- Wer handelt. -/
inductive Person107 where
  /-- Ein Geschäftsführer der Gesellschaft. -/
  | geschaeftsfuehrer
  /-- Der nach Abs 2 bestellte ständige Vertreter. -/
  | staendigerVertreter
  /-- Eine andere Person. -/
  | andere
  deriving DecidableEq, Repr

/-- **§ 107 Abs 1 und Abs 7 Satz 1:** Ist die Person zur Anmeldung befugt? Die Geschäftsführer für jede Anmeldung (`besteht`: Abs 1 ‚durch die Geschäftsführer‘, Abs 7 ‚neben den Geschäftsführern‘). Der ständige Vertreter für Anmeldungen ‚ausgenommen die Anmeldung gemäß Abs. 1‘: für diese `ausgeschlossen` (die Ausnahme steht im Text, und Abs 1 nennt nur die Geschäftsführer), sonst `besteht`. Über andere Personen sagt § 107 nichts.
    * @key p107/abs1
    * @key p107/abs7/satz1 -/
def anmeldebefugt107 (a : Anmeldung107) (p : Person107) : Ausgang :=
  match p, a with
  | .geschaeftsfuehrer, _ => .besteht
  | .staendigerVertreter, .nachAbs1 => .ausgeschlossen
  | .staendigerVertreter, .andere => .besteht
  | .andere, _ => .nichtGeregelt

/-- **§ 107 Abs 3:** Hat die Person ihre Namensunterschrift zur Aufbewahrung beim Gericht zu zeichnen? Die Geschäftsführer `besteht`; ‚wird ein ständiger Vertreter gemäß Abs. 2 bestellt‘, auch dieser (`besteht`); andere Personen ‚nicht geregelt‘.
    * @key p107/abs3 -/
def zeichnung107 : Person107 → Ausgang
  | .geschaeftsfuehrer => .besteht
  | .staendigerVertreter => .besteht
  | .andere => .nichtGeregelt

/-! ## Ständiger Vertreter (§ 107 Abs 2) -/

/-- Das Personalstatut der Gesellschaft (Tatsache). -/
inductive Personalstatut107 where
  /-- Das Recht eines Mitgliedstaats der Europäischen Union oder eines Vertragsstaats des Europäischen Wirtschaftsraums. -/
  | euEwr
  /-- Ein anderes Recht. -/
  | drittstaat
  deriving DecidableEq, Repr

/-- Einzel- oder Gesamtvertretung (Abs 2 Satz 2, Abs 5 Satz 2). -/
inductive Vertretungsart107 where
  | einzel
  | gesamt
  deriving DecidableEq, Repr

/-- Die bestellte Vertretung der Zweigniederlassung (Tatsachen ohne Voreinstellung). -/
structure Vertretung107 where
  /-- Einzel- oder Gesamtvertretung. -/
  art : Vertretungsart107
  /-- Zahl der bestellten Personen (0: keine bestellt). -/
  personen : Nat
  /-- Zahl der bestellten Personen mit gewöhnlichem Aufenthalt im Inland. -/
  mitAufenthaltImInland : Nat
  /-- Die Befugnis umfasst die ständige gerichtliche und außergerichtliche Vertretung der Gesellschaft. -/
  staendigGerichtlichUndAussergerichtlich : Bool
  /-- Die Befugnis gilt für den gesamten Geschäftsbetrieb der Zweigniederlassung. -/
  fuerGesamtenGeschaeftsbetrieb : Bool
  deriving DecidableEq, Repr

/-- Wer bei Gesamtvertretung den gewöhnlichen Aufenthalt im Inland haben muss (Lesart, keine Voreinstellung). -/
inductive LesartGesamt107 where
  /-- Jede der gemeinschaftlich befugten Personen. -/
  | jedePerson
  /-- Eine von ihnen genügt (‚mindestens eine Person‘). -/
  | einePersonGenuegt
  deriving DecidableEq, Repr

/-- **§ 107 Abs 2 Satz 1 und 2 (Anforderung, eine Lesart):** Genügt die bestellte Vertretung? Die Befugnis zur ständigen gerichtlichen und außergerichtlichen Vertretung für den gesamten Geschäftsbetrieb der Zweigniederlassung; bei Einzelvertretung mindestens eine Person, davon mindestens eine mit gewöhnlichem Aufenthalt im Inland; bei Gesamtvertretung (‚an mehrere Personen gemeinschaftlich‘) nach der Lesart jede oder eine von ihnen mit Aufenthalt im Inland. Mehr Personen mit Aufenthalt als bestellte Personen oder Gesamtvertretung durch weniger als zwei Personen sind unmöglich: `none`.
    * @key p107/abs2/satz1
    * @key p107/abs2/satz2 -/
def anforderungErfuellt107 (l : LesartGesamt107) (v : Vertretung107) : Option Bool :=
  if v.personen < v.mitAufenthaltImInland then none
  else if v.art = .gesamt ∧ v.personen < 2 then none
  else
    let befugnis := v.staendigGerichtlichUndAussergerichtlich && v.fuerGesamtenGeschaeftsbetrieb
    some (match v.art, l with
      | .einzel, _ => befugnis && decide (1 ≤ v.mitAufenthaltImInland)
      | .gesamt, .jedePerson => befugnis && decide (v.mitAufenthaltImInland = v.personen)
      | .gesamt, .einePersonGenuegt => befugnis && decide (1 ≤ v.mitAufenthaltImInland))

/-- **§ 107 Abs 2 Satz 1 und 3 (Pflicht, eine Lesart):** Muss die Gesellschaft (noch) einen ständigen Vertreter bestellen? Mit einem Personalstatut außerhalb der Europäischen Union und des Europäischen Wirtschaftsraums (‚haben … zu bestellen‘): `besteht`, solange die bestellte Vertretung die Anforderung nicht erfüllt (`anforderungErfuellt107`), sonst ‚nicht geregelt‘. Mit dem Recht eines Mitgliedstaats ‚können‘ die Gesellschaften einen solchen Vertreter bestellen (Satz 3, nur Befugnis): ‚nicht geregelt‘. Unmögliche Vertretung: `none`.
    * @key p107/abs2/satz1
    * @key p107/abs2/satz3 -/
def bestellpflichtNach107 (l : LesartGesamt107) (p : Personalstatut107) (v : Vertretung107) : Option Ausgang :=
  (anforderungErfuellt107 l v).map fun ok =>
    match p with
    | .euEwr => .nichtGeregelt
    | .drittstaat => if ok then .nichtGeregelt else .besteht

/-- **§ 107 Abs 2 (beide Lesarten):** gleich, dann dieser Ausgang; sonst `offen` (`Vertragsaenderung49.beide49`).
    * @key p107/abs2/satz1
    * @key p107/abs2/satz2 -/
def bestellpflicht107 (p : Personalstatut107) (v : Vertretung107) : Option Ausgang := do
  let a ← bestellpflichtNach107 .jedePerson p v
  let b ← bestellpflichtNach107 .einePersonGenuegt p v
  pure (Vertragsaenderung49.beide49 a b)

/-- Was § 107 Abs 2 Satz 3 mit ‚einen solchen ständigen Vertreter‘ übernimmt (Lesart, keine Voreinstellung). -/
inductive LesartSolcher107 where
  /-- Nur die Merkmale des Vertreters nach Satz 1. -/
  | nurMerkmale
  /-- Auch die Unwirksamkeit einer Beschränkung (Satz 1 zweiter Halbsatz). -/
  | mitUnwirksamkeit
  deriving DecidableEq, Repr

/-- Welche Beschränkung der Vertretungsmacht des ständigen Vertreters vorliegt. -/
inductive Beschraenkung107 where
  /-- Gesamtvertretung (Satz 2). -/
  | gesamtvertretung
  /-- Eine andere Beschränkung des Umfangs. -/
  | umfang
  deriving DecidableEq, Repr

/-- **§ 107 Abs 2 Satz 1 zweiter Halbsatz, Satz 2 und 3 (eine Lesart):** Wirkt eine Beschränkung der Vertretungsmacht des bestellten ständigen Vertreters Dritten gegenüber? Eine Beschränkung des Umfangs ist ‚Dritten gegenüber unwirksam‘ (`ausgeschlossen`); die Gesamtvertretung ‚kann jedoch‘ erteilt werden (`besteht`). Bei einem Vertreter, den eine Gesellschaft aus der Europäischen Union nach Satz 3 bestellt, gilt die Unwirksamkeit nach der Lesart `mitUnwirksamkeit`, nach `nurMerkmale` sagt § 107 nichts (‚nicht geregelt‘); die Gesamtvertretung ist in beiden Lesarten möglich.
    * @key p107/abs2/satz1
    * @key p107/abs2/satz2
    * @key p107/abs2/satz3 -/
def beschraenkungNach107 (l : LesartSolcher107) (p : Personalstatut107) (b : Beschraenkung107) : Ausgang :=
  match b, p, l with
  | .gesamtvertretung, _, _ => .besteht
  | .umfang, .drittstaat, _ => .ausgeschlossen
  | .umfang, .euEwr, .mitUnwirksamkeit => .ausgeschlossen
  | .umfang, .euEwr, .nurMerkmale => .nichtGeregelt

/-- **§ 107 Abs 2 (beide Lesarten des Satzes 3):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p107/abs2/satz3 -/
def beschraenkung107 (p : Personalstatut107) (b : Beschraenkung107) : Ausgang :=
  Vertragsaenderung49.beide49 (beschraenkungNach107 .nurMerkmale p b) (beschraenkungNach107 .mitUnwirksamkeit p b)

/-- **OGH RS0060165 (Rechtsprechung zu einer früheren Fassung):** Kann die ausländische GmbH Komplementärin einer inländischen Kommanditgesellschaft sein? Nach dem Wortlaut sagt § 107 dazu nichts (‚nicht geregelt‘). Nach der Rechtsprechung ‚nur dann …, wenn sie gemäß § 107 GmbHG die Eintragung einer inländischen Niederlassung erwirkt hat‘: notwendige Bedingung (ohne Eintragung `ausgeschlossen`, mit ihr ‚nicht geregelt‘). Siehe Spannungen.
    * @key p107/abs1 -/
def komplementaer107 (s : Sicht107) (niederlassungEingetragen : Bool) : Ausgang :=
  match s with
  | .wortlaut => .nichtGeregelt
  | .rechtsprechung => notwendigeBedingung (Wertung.ofBool niederlassungEingetragen)

/-! ## Beilagen und Eintragung (§ 107 Abs 4 und 5) -/

/-- Was der Anmeldung beiliegt (Tatsachen ohne Voreinstellung). -/
structure Beilagen107 where
  /-- Die Angaben nach § 12 Abs 2 UGB (Nachweis des Bestehens, einzutragende Tatsachen). -/
  ugb : UGB.FirmenbuchFuehrung.ZweigniederlassungAnmeldung
  /-- Der Gesellschaftsvertrag in der geltenden Fassung in öffentlich beglaubigter Abschrift. -/
  vertragsabschrift : Bool
  /-- Der Gesellschaftsvertrag ist in deutscher Sprache erstellt. -/
  vertragDeutsch : Bool
  /-- Eine beglaubigte Übersetzung in deutscher Sprache. -/
  uebersetzung : Bool
  deriving DecidableEq, Repr

/-- Was der Anmeldung fehlt. -/
inductive Mangel107 where
  /-- § 12 Abs 2 UGB ist nicht erfüllt (Abs 4 Satz 1). -/
  | paragraph12Abs2Ugb
  /-- Die beglaubigte Abschrift des Gesellschaftsvertrags (Abs 4 Satz 2). -/
  | vertragsabschrift
  /-- Die beglaubigte Übersetzung (Abs 4 Satz 2). -/
  | uebersetzung
  deriving DecidableEq, Repr

/-- **§ 107 Abs 4:** Was fehlt der Anmeldung? Satz 1: ‚Für die Anmeldung gilt § 12 Abs. 2 UGB‘ (gerechnet mit `UGB.FirmenbuchFuehrung.anmeldungVollstaendig`). Satz 2: die beglaubigte Abschrift des Gesellschaftsvertrags und, ‚sofern der Gesellschaftsvertrag nicht in deutscher Sprache erstellt ist‘, die beglaubigte Übersetzung. ‚Beizufügen‘ ist eine Ordnungsvorschrift ohne genannte Rechtsfolge: Die Liste ist kein Ausschlussgrund für die Eintragung.
    * @key p107/abs4/satz1
    * @key p107/abs4/satz2 -/
def maengel107 (b : Beilagen107) : List Mangel107 :=
  (if UGB.FirmenbuchFuehrung.anmeldungVollstaendig b.ugb then [] else [.paragraph12Abs2Ugb]) ++
  (if b.vertragsabschrift then [] else [.vertragsabschrift]) ++
  (if b.vertragDeutsch || b.uebersetzung then [] else [.uebersetzung])

/-- **§ 107 Abs 5 Satz 1 (Angaben nach § 11):** Ist die Angabe nach § 11 einzutragen? Ja (`besteht`), ‚mit Ausnahme der Angaben über die Gesellschafter‘ (Name und Geburtsdatum, die Firmenbuchnummer eines Gesellschafters; Annahme), ‚die von ihnen übernommenen Stammeinlagen und die hierauf geleisteten Einzahlungen sowie der Angaben über die Aufsichtsratsmitglieder‘: diese verlangt Abs 5 nicht (‚nicht geregelt‘). Die Angaben nach §§ 3 und 5 FBG gehen als Wertung in `angabenVollstaendig107` ein.
    * @key p107/abs5/satz1 -/
def angabe11Einzutragen107 : Anmeldung9.Angabe11 → Ausgang
  | .gesellschafter | .firmenbuchnummer | .stammeinlagenUndEinzahlungen | .aufsichtsrat => .nichtGeregelt
  | _ => .besteht

/-- **§ 107 Abs 5 Satz 1:** Was fehlt der Eintragung? ‚neben den in § 12 Abs. 3 UGB geforderten‘ (gerechnet mit `UGB.FirmenbuchFuehrung.eintragungsangaben`, das Register nur, wenn das Personalstatut eine Registereintragung vorsieht) die Angaben nach § 11 (`Anmeldung9.fehlendeAngaben11`), soweit Abs 5 sie verlangt (`angabe11Einzutragen107`). Ergebnis: die fehlenden Angaben nach § 11 und die fehlenden nach § 12 Abs 3 UGB.
    * @key p107/abs5/satz1 -/
def fehlendeAngaben107 (e : Anmeldung9.Eintragung11) (registerVorgesehen : Bool) (ugbEingetragen : List UGB.FirmenbuchFuehrung.Angabe) :
    List Anmeldung9.Angabe11 × List UGB.FirmenbuchFuehrung.Angabe :=
  ((Anmeldung9.fehlendeAngaben11 e).filter (fun a => angabe11Einzutragen107 a = .besteht),
   (UGB.FirmenbuchFuehrung.eintragungsangaben registerVorgesehen).filter (fun a => !ugbEingetragen.contains a))

/-- **§ 107 Abs 5 Satz 1 (vollständig):** Sind alle nach Satz 1 einzutragenden Angaben eingetragen? Es fehlt nichts nach § 11 und § 12 Abs 3 UGB (`fehlendeAngaben107`), und die Angaben ‚gemäß §§ 3 und 5 FBG‘ sind eingetragen. Deren Inhalt rechnet das Modell nicht; ob sie vollständig sind, ist eine Wertung (Eingabe). Kleene-‚und‘.
    * @key p107/abs5/satz1 -/
def angabenVollstaendig107 (e : Anmeldung9.Eintragung11) (registerVorgesehen : Bool) (ugbEingetragen : List UGB.FirmenbuchFuehrung.Angabe)
    (fbgAngabenVollstaendig : Wertung) : Wertung :=
  let f := fehlendeAngaben107 e registerVorgesehen ugbEingetragen
  Wertung.und (Wertung.ofBool (f.1.isEmpty && f.2.isEmpty)) fbgAngabenVollstaendig

/-- Eine Angabe über den ständigen Vertreter (Abs 5 Satz 2). -/
inductive AngabeVertreter107 where
  | name
  | geburtsdatum
  | geschaeftsanschrift
  | beginn
  | art
  deriving DecidableEq, Repr

/-- **§ 107 Abs 5 Satz 2:** Welche Angaben über den ständigen Vertreter fehlen? ‚Ist gemäß Abs. 2 ein ständiger Vertreter bestellt‘: Name, Geburtsdatum, die für Zustellungen maßgebliche inländische Geschäftsanschrift, Beginn und Art (Einzel- oder Gesamtvertretung) der Vertretungsbefugnis, jede, die nicht eingetragen ist. Ohne Vertreter fehlt nichts.
    * @key p107/abs5/satz2 -/
def fehlendeVertreterangaben107 (bestellt : Bool) (eingetragen : List AngabeVertreter107) : List AngabeVertreter107 :=
  if bestellt then [.name, .geburtsdatum, .geschaeftsanschrift, .beginn, .art].filter (fun a => !eingetragen.contains a)
  else []

/-! ## Spätere Anmeldungen (§ 107 Abs 6) -/

/-- Ein Ereignis nach der Eintragung. -/
inductive Ereignis107 where
  /-- Die Eröffnung oder Abweisung eines Verfahrens über das Vermögen der Gesellschaft. -/
  | eroeffnungOderAbweisung
  /-- Eine Änderung des Gesellschaftsvertrags. -/
  | aenderungDesVertrags
  /-- Ein anderes Ereignis. -/
  | anderes
  deriving DecidableEq, Repr

/-- **§ 107 Abs 6 Satz 1:** Ist das Ereignis zur Eintragung anzumelden? Die Eröffnung oder Abweisung eines ‚Insolvenz- oder ähnlichen Verfahrens‘ (Wertung, ob das Verfahren ein solches ist; `folgeWenn`), Änderungen des Gesellschaftsvertrags `besteht`; andere Ereignisse ‚nicht geregelt‘.
    * @key p107/abs6/satz1 -/
def anmeldepflicht107Abs6 (e : Ereignis107) (insolvenzOderAehnlich : Wertung) : Ausgang :=
  match e with
  | .eroeffnungOderAbweisung => folgeWenn insolvenzOderAehnlich
  | .aenderungDesVertrags => .besteht
  | .anderes => .nichtGeregelt

/-- Ein Absatz des § 51, auf den § 107 Abs 6 Satz 2 verweisen könnte. -/
inductive Ziel51_107 where
  | abs1
  | abs2
  | abs3
  deriving DecidableEq, Repr

/-- **§ 107 Abs 6 Satz 2 (Verweis):** Gilt der Absatz des § 51 für die Anmeldung der Änderung? Abs 1 und 2 ‚sinngemäß, soweit nicht das ausländische Recht Abweichungen notwendig macht‘ (Wertung: Kleene-‚nicht‘, `folgeWenn`); Abs 3 nennt der Satz nicht (‚nicht geregelt‘).
    * @key p107/abs6/satz2 -/
def verweis51_107 (abweichungNotwendig : Wertung) : Ziel51_107 → Ausgang
  | .abs1 | .abs2 => folgeWenn (Wertung.nicht abweichungNotwendig)
  | .abs3 => .nichtGeregelt

/-- **§ 107 Abs 6 Satz 2 mit § 51 Abs 1 Satz 1:** Genügt die Anmeldung der Änderung, die `unterzeichnende` von `geschaeftsfuehrer` Geschäftsführern gezeichnet haben? Über den Verweis (`verweis51_107`, `Nachschuesse72.anwenden73`) wie `Vertragsaenderung49.anmeldung51` in der Sicht `s`. Unmögliche Zahlen: `none`.
    * @key p107/abs6/satz2 -/
def anmeldungAenderung107 (s : Vertragsaenderung49.Sicht49) (abweichungNotwendig : Wertung) (geschaeftsfuehrer unterzeichnende : Nat) :
    Option Ausgang :=
  (Vertragsaenderung49.anmeldung51 s geschaeftsfuehrer unterzeichnende).map
    (Nachschuesse72.anwenden73 (verweis51_107 abweichungNotwendig .abs1))

/-- **§ 107 Abs 6 Satz 2 mit § 51 Abs 2:** Wie wird die Eintragung der Änderung veröffentlicht? Über den Verweis wie `Vertragsaenderung49.veroeffentlichung51` (nach § 10 UGB und im Amtsblatt zur Wiener Zeitung); § 51 Abs 3 (Entfall bei unveränderten Bestimmungen) erfasst der Verweis nicht, deshalb rechnet das Modell mit veränderten Bestimmungen.
    * @key p107/abs6/satz2 -/
def veroeffentlichungAenderung107 (abweichungNotwendig : Wertung) (v : Anmeldung9.Veroeffentlichung12) : Ausgang :=
  Nachschuesse72.anwenden73 (verweis51_107 abweichungNotwendig .abs2) (Vertragsaenderung49.veroeffentlichung51 true v)

/-! ## Bücher (§ 112) -/

/-- **§ 112:** Hat die für das Inland bestellte Vertretung über die Geschäfte gesondert Bücher zu führen? Über die inländischen Geschäfte `besteht` die Pflicht; über andere Geschäfte sagt § 112 nichts. Ohne für das Inland bestellte Vertretung: ‚nicht geregelt‘.
    * @key p112/t1 -/
def buecher112 (vertretungFuerDasInlandBestellt inlaendischesGeschaeft : Bool) : Ausgang :=
  if vertretungFuerDasInlandBestellt && inlaendischesGeschaeft then .besteht else .nichtGeregelt

/-! ## Auflösung und Abwicklung der Zweigniederlassung (§ 113) -/

/-- Eine Vorschrift, auf die § 113 verweisen könnte. -/
inductive Ziel113 where
  /-- § 86 Abs 1 (Gründe der Verfügung). -/
  | p86abs1
  /-- § 86 Abs 2 (zuständige Behörde). -/
  | p86abs2
  /-- § 86 Abs 3 (Berufung binnen zwei Wochen). -/
  | p86abs3
  /-- Die Bestimmungen über die Abwicklung (§§ 89 bis 95). -/
  | abwicklung
  /-- Andere Vorschriften über die Auflösung (etwa § 84, § 88). -/
  | andere
  deriving DecidableEq, Repr

/-- **§ 113 Abs 1 und 2 (Verweis):** Gilt die Vorschrift für die inländische Zweigniederlassung? Der ganze § 86 ‚in sinngemäßer Anwendung‘ (Abs 1) und die Bestimmungen über die Abwicklung (Abs 2): `besteht`; andere Vorschriften über die Auflösung nennt § 113 nicht (‚nicht geregelt‘).
    * @key p113/abs1
    * @key p113/abs2 -/
def verweis113 : Ziel113 → Ausgang
  | .andere => .nichtGeregelt
  | _ => .besteht

/-- **§ 113 Abs 1 mit § 86 Abs 1:** Kann die Behörde die Auflösung der inländischen Zweigniederlassung verfügen? Über den Verweis wie `Aufloesung84.verfuegung86` (Grenzen des Wirkungskreises, strafbare Handlung mit Missbrauch).
    * @key p113/abs1 -/
def aufloesung113 (versicherungsgeschaefte politischerVerein strafbareHandlung missbrauchZuBesorgen : Wertung) : Ausgang :=
  Nachschuesse72.anwenden73 (verweis113 .p86abs1)
    (Aufloesung84.verfuegung86 versicherungsgeschaefte politischerVerein strafbareHandlung missbrauchZuBesorgen)

/-- **§ 113 Abs 1 mit § 86 Abs 3:** Kann am Tag `berufung` Berufung gegen die Entscheidung über die Auflösung der Zweigniederlassung ergriffen werden? Über den Verweis wie `Aufloesung84.berufung86` (zwei Wochen, Rahmen `r` als Eingabe; die Behörde nach § 86 Abs 2, `Aufloesung84.zustaendig86`). Berufung vor der Zustellung: `none`.
    * @key p113/abs1 -/
def berufung113 (r : Regel) (k : Fristkalender) (b : Aufloesung84.Behoerde86) (zustellung berufung : KalenderTag) : Option Ausgang :=
  (Aufloesung84.berufung86 r k b zustellung berufung).map (Nachschuesse72.anwenden73 (verweis113 .p86abs3))

/-- **§ 113 Abs 2:** Hat die Abwicklung der Geschäfte der Zweigniederlassung zu erfolgen? Ist die Zweigniederlassung aufgelöst (Wertung), `besteht` die Pflicht über den Verweis auf die Abwicklung (`verweis113`); sonst sagt Abs 2 nichts.
    * @key p113/abs2 -/
def abwicklung113 (aufgeloest : Wertung) : Ausgang :=
  Nachschuesse72.anwenden73 (verweis113 .abwicklung) (folgeWenn aufgeloest)

/-- **§ 113 Abs 2 mit § 91 Abs 3 Satz 1:** Darf am Tag `tag` das Vermögen der Zweigniederlassung verteilt werden? Über den Verweis wie `Liquidation89.verteilung91` (Sperrfrist von drei Monaten ab der Veröffentlichung des Aufrufs, offener Rahmen; danach die Berichtigung und Sicherstellung der Schulden als notwendige Bedingung). Tag vor der Veröffentlichung: `none`.
    * @key p113/abs2 -/
def verteilung113 (k : Fristkalender) (veroeffentlichung : Option KalenderTag) (tag : KalenderTag) (schuldenBerichtigt : Wertung) :
    Option Ausgang :=
  (Liquidation89.verteilung91 k veroeffentlichung tag schuldenBerichtigt).map (Nachschuesse72.anwenden73 (verweis113 .abwicklung))

/-! ## Gericht und Verfahren (§ 114) -/

/-- Die Gesellschaft, um deren Angelegenheit es geht. -/
inductive Gesellschaft114 where
  /-- Eine Gesellschaft mit beschränkter Haftung mit Sitz im Ausland. -/
  | auslaendisch
  /-- Eine Gesellschaft mit Sitz im Inland (für sie gilt § 102 unmittelbar). -/
  | inlaendisch
  deriving DecidableEq, Repr

/-- **§ 114 (Verweis):** Ist § 102 über § 114 anzuwenden? Auf ausländische Gesellschaften ‚sinngemäß‘ (`besteht`); für inländische sagt § 114 nichts (dort gilt § 102 unmittelbar).
    * @key p114/t1 -/
def verweis114 : Gesellschaft114 → Ausgang
  | .auslaendisch => .besteht
  | .inlaendisch => .nichtGeregelt

/-- **§ 114 mit § 102:** Verhandelt und entscheidet der Gerichtshof erster Instanz in Handelssachen im Verfahren außer Streitsachen? Über den Verweis wie `Verfahren102.zuweisung102` (beide Sichten).
    * @key p114/t1 -/
def zuweisung114 (g : Gesellschaft114) (a : Verfahren102.Angelegenheit102) : Ausgang :=
  Nachschuesse72.anwenden73 (verweis114 g) (Verfahren102.zuweisung102 a)

/-! ## Sätze -/

/-- **Abgleich mit `UGB.FirmenbuchFuehrung` (§ 107 Abs 1 und § 12 Abs 1 UGB, für alle Eingaben):** Die Anmeldepflicht besteht genau dann, wenn § 12 Abs 1 UGB die Eintragung verlangt. -/
theorem anmeldepflicht107_wie_12 (a b : Bool) :
    anmeldepflicht107 a b = .besteht ↔ UGB.FirmenbuchFuehrung.eintragungspflichtZweigniederlassung a b = true := by
  cases a <;> cases b <;> decide

/-- **§ 107 Abs 1, 3 und 7:** Sitz im Ausland mit Zweigniederlassung: Pflicht; ohne Zweigniederlassung oder mit Sitz im Inland ‚nicht geregelt‘. Die Geschäftsführer melden an, der ständige Vertreter alles außer der Anmeldung nach Abs 1; beide zeichnen ihre Unterschrift. -/
theorem anmeldung107_beispiele :
    anmeldepflicht107 true true = .besteht ∧ anmeldepflicht107 true false = .nichtGeregelt ∧
    anmeldepflicht107 false true = .nichtGeregelt ∧
    anmeldebefugt107 .nachAbs1 .geschaeftsfuehrer = .besteht ∧ anmeldebefugt107 .andere .geschaeftsfuehrer = .besteht ∧
    anmeldebefugt107 .nachAbs1 .staendigerVertreter = .ausgeschlossen ∧ anmeldebefugt107 .andere .staendigerVertreter = .besteht ∧
    anmeldebefugt107 .andere .andere = .nichtGeregelt ∧ anmeldebefugt107 .nachAbs1 .andere = .nichtGeregelt ∧
    zeichnung107 .geschaeftsfuehrer = .besteht ∧ zeichnung107 .staendigerVertreter = .besteht ∧ zeichnung107 .andere = .nichtGeregelt := by
  decide

/-- Eine Einzelvertreterin mit Aufenthalt im Inland und voller Befugnis. -/
def musterEinzel107 : Vertretung107 := ⟨.einzel, 1, 1, true, true⟩

/-- **§ 107 Abs 2 Satz 1 und 3:** Drittstaat ohne Vertreter: Pflicht; mit einer Einzelvertreterin mit Aufenthalt im Inland: erfüllt; ohne Aufenthalt im Inland oder ohne Befugnis für den gesamten Geschäftsbetrieb: Pflicht. Gesellschaft aus der Europäischen Union: keine Pflicht, auch ohne Vertreter. Unmögliche Eingaben: `none`. -/
theorem bestellpflicht107_beispiele :
    bestellpflicht107 .drittstaat ⟨.einzel, 0, 0, true, true⟩ = some .besteht ∧
    bestellpflicht107 .drittstaat musterEinzel107 = some .nichtGeregelt ∧
    bestellpflicht107 .drittstaat ⟨.einzel, 1, 0, true, true⟩ = some .besteht ∧
    bestellpflicht107 .drittstaat ⟨.einzel, 2, 1, true, true⟩ = some .nichtGeregelt ∧
    bestellpflicht107 .drittstaat ⟨.einzel, 1, 1, true, false⟩ = some .besteht ∧
    bestellpflicht107 .drittstaat ⟨.einzel, 1, 1, false, true⟩ = some .besteht ∧
    bestellpflicht107 .euEwr ⟨.einzel, 0, 0, true, true⟩ = some .nichtGeregelt ∧
    bestellpflicht107 .drittstaat ⟨.einzel, 1, 2, true, true⟩ = none ∧
    bestellpflicht107 .drittstaat ⟨.gesamt, 1, 1, true, true⟩ = none := by decide

/-- **§ 107 Abs 2 Satz 2, Lesarten:** Gesamtvertretung durch zwei Personen, beide im Inland: in beiden Lesarten erfüllt; nur eine im Inland: nach `jedePerson` Pflicht, nach `einePersonGenuegt` erfüllt, zusammen `offen`; keine im Inland: in beiden Pflicht. -/
theorem gesamt107_lesarten :
    bestellpflicht107 .drittstaat ⟨.gesamt, 2, 2, true, true⟩ = some .nichtGeregelt ∧
    bestellpflichtNach107 .jedePerson .drittstaat ⟨.gesamt, 2, 1, true, true⟩ = some .besteht ∧
    bestellpflichtNach107 .einePersonGenuegt .drittstaat ⟨.gesamt, 2, 1, true, true⟩ = some .nichtGeregelt ∧
    bestellpflicht107 .drittstaat ⟨.gesamt, 2, 1, true, true⟩ = some .offen ∧
    bestellpflicht107 .drittstaat ⟨.gesamt, 2, 0, true, true⟩ = some .besteht ∧
    bestellpflicht107 .drittstaat ⟨.gesamt, 2, 2, false, true⟩ = some .besteht := by decide

/-- **Satz (§ 107 Abs 2 Satz 3, für alle Eingaben):** Eine Gesellschaft aus der Europäischen Union oder dem Europäischen Wirtschaftsraum trifft nach § 107 nie die Pflicht zur Bestellung. -/
theorem bestellpflicht107_eu (v : Vertretung107) (a : Ausgang) (h : bestellpflicht107 .euEwr v = some a) : a = .nichtGeregelt := by
  unfold bestellpflicht107 bestellpflichtNach107 at h
  cases hv : anforderungErfuellt107 .jedePerson v <;> cases hw : anforderungErfuellt107 .einePersonGenuegt v <;>
    simp [hv, hw, Vertragsaenderung49.beide49] at h <;> exact h.symm

/-- **§ 107 Abs 2, Beschränkung der Vertretungsmacht:** Drittstaat: eine Beschränkung des Umfangs ist unwirksam, die Gesamtvertretung wirkt. Europäische Union: nach `mitUnwirksamkeit` unwirksam, nach `nurMerkmale` ‚nicht geregelt‘, zusammen `offen`; die Gesamtvertretung wirkt in beiden. -/
theorem beschraenkung107_beispiele :
    beschraenkung107 .drittstaat .umfang = .ausgeschlossen ∧ beschraenkung107 .drittstaat .gesamtvertretung = .besteht ∧
    beschraenkungNach107 .mitUnwirksamkeit .euEwr .umfang = .ausgeschlossen ∧
    beschraenkungNach107 .nurMerkmale .euEwr .umfang = .nichtGeregelt ∧
    beschraenkung107 .euEwr .umfang = .offen ∧ beschraenkung107 .euEwr .gesamtvertretung = .besteht := by decide

/-- **Spannung (RS0060165):** Ohne eingetragene Niederlassung nach der Rechtsprechung keine Komplementärin (`ausgeschlossen`), nach dem Wortlaut ‚nicht geregelt‘; mit eingetragener Niederlassung in beiden ‚nicht geregelt‘ (die Eintragung ist nur notwendig). -/
theorem komplementaer107_wortlaut_und_rechtsprechung :
    komplementaer107 .rechtsprechung false = .ausgeschlossen ∧ komplementaer107 .wortlaut false = .nichtGeregelt ∧
    komplementaer107 .rechtsprechung true = .nichtGeregelt ∧ komplementaer107 .wortlaut true = .nichtGeregelt := by decide

/-- Eine Anmeldung, die § 12 Abs 2 UGB erfüllt. -/
def musterUgb107 : UGB.FirmenbuchFuehrung.ZweigniederlassungAnmeldung := ⟨true, true⟩

/-- **§ 107 Abs 4:** Alles beigelegt, Vertrag deutsch: nichts fehlt. Vertrag englisch ohne Übersetzung: die Übersetzung fehlt; mit Übersetzung nichts. Ohne Abschrift: sie fehlt. Ohne Nachweis des Bestehens: § 12 Abs 2 UGB. -/
theorem maengel107_beispiele :
    maengel107 ⟨musterUgb107, true, true, false⟩ = [] ∧
    maengel107 ⟨musterUgb107, true, false, false⟩ = [.uebersetzung] ∧
    maengel107 ⟨musterUgb107, true, false, true⟩ = [] ∧
    maengel107 ⟨musterUgb107, false, true, false⟩ = [.vertragsabschrift] ∧
    maengel107 ⟨⟨false, true⟩, true, true, false⟩ = [.paragraph12Abs2Ugb] ∧
    maengel107 ⟨⟨true, false⟩, true, true, false⟩ = [.paragraph12Abs2Ugb] := by decide

/-- **Abgleich mit `UGB.FirmenbuchFuehrung` (§ 107 Abs 4 und § 12 Abs 2 UGB, für alle Eingaben):** Fehlt nach § 107 Abs 4 nichts, ist die Anmeldung nach § 12 Abs 2 UGB vollständig. Umgekehrt nicht: Nach § 12 Abs 2 UGB vollständig, nach § 107 fehlt die Übersetzung. -/
theorem maengel107_und_12 (b : Beilagen107) (h : maengel107 b = []) :
    UGB.FirmenbuchFuehrung.anmeldungVollstaendig b.ugb = true ∧
    (UGB.FirmenbuchFuehrung.anmeldungVollstaendig musterUgb107 = true ∧ maengel107 ⟨musterUgb107, true, false, false⟩ ≠ []) := by
  refine ⟨?_, by decide⟩
  unfold maengel107 at h
  cases hu : UGB.FirmenbuchFuehrung.anmeldungVollstaendig b.ugb
  · simp [hu] at h
  · rfl

/-- **§ 107 Abs 5 Satz 1:** Nicht verlangt sind Gesellschafter, Firmenbuchnummer, Stammeinlagen und Aufsichtsrat; verlangt Firma, Sitz, Stammkapital, Geschäftsführer, Vertretungsbefugnis und die übrigen Angaben des § 11. -/
theorem angabe11_107_beispiele :
    angabe11Einzutragen107 .gesellschafter = .nichtGeregelt ∧ angabe11Einzutragen107 .firmenbuchnummer = .nichtGeregelt ∧
    angabe11Einzutragen107 .stammeinlagenUndEinzahlungen = .nichtGeregelt ∧ angabe11Einzutragen107 .aufsichtsrat = .nichtGeregelt ∧
    angabe11Einzutragen107 .gesellschaftsvertrag = .besteht ∧ angabe11Einzutragen107 .firma = .besteht ∧
    angabe11Einzutragen107 .sitz = .besteht ∧ angabe11Einzutragen107 .geschaeftsanschrift = .besteht ∧
    angabe11Einzutragen107 .tagDesAbschlusses = .besteht ∧ angabe11Einzutragen107 .stammkapital = .besteht ∧
    angabe11Einzutragen107 .zeitdauer = .besteht ∧ angabe11Einzutragen107 .geschaeftsfuehrer = .besteht ∧
    angabe11Einzutragen107 .vertretungsbefugnis = .besteht := by decide

/-- Eine Eintragung, der nach § 11 Gesellschafter, Stammeinlagen, Aufsichtsrat und Firmenbuchnummer fehlen und sonst nichts. -/
def musterEintragung107 : Anmeldung9.Eintragung11 :=
  { gesellschaftsvertragEingetragen := true, firma := true, sitz := true, geschaeftsanschrift := true, tagDesAbschlusses := true,
    stammkapital := true, gesellschafter := false, gesellschafterMitFirmenbuchnummer := true, firmenbuchnummer := false,
    stammeinlagenUndEinzahlungen := false, aufsichtsratBestellt := true, aufsichtsrat := false, zeitdauerImVertrag := false,
    zeitdauer := false, geschaeftsfuehrer := true, vertretungsbefugnis := true }

/-- **Abgleich mit `GmbHG.Anmeldung9` (§ 107 Abs 5 Satz 1 und § 11):** Nach § 11 fehlen Gesellschafter, Firmenbuchnummer, Stammeinlagen und Aufsichtsrat; nach § 107 Abs 5 fehlt nichts davon (gerechnet sind hier nur § 11 und § 12 Abs 3 UGB; die Angaben nach §§ 3 und 5 FBG rechnet `angabenVollstaendig107`). Fehlt zusätzlich die Firma, fehlt sie auch nach § 107. Nach § 12 Abs 3 UGB fehlen ohne Eintragungen die Angaben nach FBG, die Tätigkeit, das Personalstatut und, wo vorgesehen, das Register. -/
theorem fehlendeAngaben107_beispiele :
    Anmeldung9.fehlendeAngaben11 musterEintragung107 = [.gesellschafter, .firmenbuchnummer, .stammeinlagenUndEinzahlungen, .aufsichtsrat] ∧
    (fehlendeAngaben107 musterEintragung107 false [.angabenNachFbg, .taetigkeit, .personalstatut]).1 = [] ∧
    (fehlendeAngaben107 { musterEintragung107 with firma := false } false [.angabenNachFbg, .taetigkeit, .personalstatut]).1 = [.firma] ∧
    (fehlendeAngaben107 musterEintragung107 true []).2 = [.angabenNachFbg, .taetigkeit, .personalstatut, .registerUndNummer] ∧
    (fehlendeAngaben107 musterEintragung107 false [.taetigkeit]).2 = [.angabenNachFbg, .personalstatut] := by decide

/-- **§ 107 Abs 5 Satz 1 (vollständig):** Fehlt nach § 11 und § 12 Abs 3 UGB nichts, hängt die Vollständigkeit an den Angaben nach §§ 3 und 5 FBG (`ja`, `nein`, `offen`); fehlt die Firma oder das Personalstatut, ist sie es nicht. -/
theorem angabenVollstaendig107_beispiele :
    angabenVollstaendig107 musterEintragung107 false [.angabenNachFbg, .taetigkeit, .personalstatut] .ja = .ja ∧
    angabenVollstaendig107 musterEintragung107 false [.angabenNachFbg, .taetigkeit, .personalstatut] .nein = .nein ∧
    angabenVollstaendig107 musterEintragung107 false [.angabenNachFbg, .taetigkeit, .personalstatut] .offen = .offen ∧
    angabenVollstaendig107 { musterEintragung107 with firma := false } false [.angabenNachFbg, .taetigkeit, .personalstatut] .ja = .nein ∧
    angabenVollstaendig107 musterEintragung107 false [.angabenNachFbg, .taetigkeit] .offen = .nein := by decide

/-- **Abgleich mit `GmbHG.Anmeldung9` (§ 107 Abs 5 Satz 1, für alle Eingaben):** Jede nach § 107 fehlende Angabe fehlt auch nach § 11 und ist eine, die § 107 verlangt. -/
theorem fehlendeAngaben107_teil (e : Anmeldung9.Eintragung11) (r : Bool) (u : List UGB.FirmenbuchFuehrung.Angabe)
    (a : Anmeldung9.Angabe11) (h : a ∈ (fehlendeAngaben107 e r u).1) :
    a ∈ Anmeldung9.fehlendeAngaben11 e ∧ angabe11Einzutragen107 a = .besteht := by
  simp only [fehlendeAngaben107, List.mem_filter, decide_eq_true_eq] at h
  exact h

/-- **§ 107 Abs 5 Satz 2:** Ein bestellter Vertreter ohne Eintragung: alle fünf Angaben fehlen; mit Name und Geburtsdatum fehlen Anschrift, Beginn und Art; ohne Vertreter fehlt nichts. -/
theorem vertreterangaben107_beispiele :
    fehlendeVertreterangaben107 true [] = [.name, .geburtsdatum, .geschaeftsanschrift, .beginn, .art] ∧
    fehlendeVertreterangaben107 true [.name, .geburtsdatum] = [.geschaeftsanschrift, .beginn, .art] ∧
    fehlendeVertreterangaben107 false [] = [] := by decide

/-- **Abgleich mit `UGB.FirmenbuchFuehrung` (§ 107 Abs 5 Satz 2 und § 12 Abs 3 Satz 3 UGB):** Erstreckt sich die Befugnis eines nicht gesetzlichen Vertreters auf die Zweigniederlassung, lässt § 12 Abs 3 Satz 3 UGB die Eintragung offen (notwendige Bedingung erfüllt); für den ständigen Vertreter verlangt § 107 Abs 5 Satz 2 sie (die Angaben fehlen, solange sie nicht eingetragen sind). -/
theorem vertreter107_und_12 :
    UGB.FirmenbuchFuehrung.vertreterEinzutragen true = .offen ∧ fehlendeVertreterangaben107 true [] ≠ [] := by decide

/-- **§ 107 Abs 6 Satz 1:** Insolvenzverfahren und Vertragsänderung sind anzumelden; ein ähnliches Verfahren bei offener Wertung `offen`; kein solches Verfahren oder ein anderes Ereignis ‚nicht geregelt‘. -/
theorem anmeldepflicht107Abs6_beispiele :
    anmeldepflicht107Abs6 .eroeffnungOderAbweisung .ja = .besteht ∧ anmeldepflicht107Abs6 .eroeffnungOderAbweisung .offen = .offen ∧
    anmeldepflicht107Abs6 .eroeffnungOderAbweisung .nein = .nichtGeregelt ∧
    anmeldepflicht107Abs6 .aenderungDesVertrags .nein = .besteht ∧ anmeldepflicht107Abs6 .anderes .ja = .nichtGeregelt := by decide

/-- **§ 107 Abs 6 Satz 2, Umfang des Verweises (für alle Wertungen):** § 51 Abs 1 und 2 sind erfasst, soweit das ausländische Recht keine Abweichung notwendig macht; § 51 Abs 3 nie. -/
theorem verweis51_107_umfang (w : Wertung) :
    verweis51_107 .nein .abs1 = .besteht ∧ verweis51_107 .nein .abs2 = .besteht ∧
    verweis51_107 .ja .abs1 = .nichtGeregelt ∧ verweis51_107 .offen .abs2 = .offen ∧
    verweis51_107 w .abs3 = .nichtGeregelt := by
  cases w <;> decide

/-- **Abgleich mit `GmbHG.Vertragsaenderung49` (§ 107 Abs 6 Satz 2 und § 51 Abs 1, für alle Eingaben):** Ohne notwendige Abweichung rechnet die Anmeldung der Änderung wie § 51 Abs 1 Satz 1; mit notwendiger Abweichung sagt § 107 nichts. -/
theorem anmeldungAenderung107_wie_51 (s : Vertragsaenderung49.Sicht49) (g u : Nat) :
    anmeldungAenderung107 s .nein g u = Vertragsaenderung49.anmeldung51 s g u ∧
    (∀ a, anmeldungAenderung107 s .ja g u = some a → a = .nichtGeregelt) := by
  constructor
  · unfold anmeldungAenderung107
    cases Vertragsaenderung49.anmeldung51 s g u <;> rfl
  · intro a h
    unfold anmeldungAenderung107 at h
    cases hx : Vertragsaenderung49.anmeldung51 s g u <;> simp [hx] at h
    · exact h.symm

/-- **§ 107 Abs 6 Satz 2 mit § 51 Abs 1 und 2:** Zwei Geschäftsführer, einer zeichnet: nach dem Wortlaut `offen`, nach der Rechtsprechung ausgeschlossen; beide zeichnen: ‚nicht geregelt‘; offene Abweichung bei offenem Ergebnis `offen`. Veröffentlichung im Amtsblatt zur Wiener Zeitung: erforderlich, mit notwendiger Abweichung ‚nicht geregelt‘. -/
theorem anmeldungAenderung107_beispiele :
    anmeldungAenderung107 .wortlaut .nein 2 1 = some .offen ∧ anmeldungAenderung107 .rechtsprechung .nein 2 1 = some .ausgeschlossen ∧
    anmeldungAenderung107 .rechtsprechung .nein 2 2 = some .nichtGeregelt ∧
    anmeldungAenderung107 .rechtsprechung .offen 2 1 = some .offen ∧
    anmeldungAenderung107 .rechtsprechung .offen 2 2 = some .nichtGeregelt ∧
    anmeldungAenderung107 .wortlaut .nein 0 0 = none ∧
    veroeffentlichungAenderung107 .nein .amtsblattZurWienerZeitung = .besteht ∧
    veroeffentlichungAenderung107 .ja .amtsblattZurWienerZeitung = .nichtGeregelt ∧
    veroeffentlichungAenderung107 .nein .nachParagraph10UGB = .besteht := by decide

/-- **§ 112:** Inländische Geschäfte: gesonderte Bücher; andere Geschäfte oder ohne Vertretung für das Inland: ‚nicht geregelt‘. -/
theorem buecher112_beispiele :
    buecher112 true true = .besteht ∧ buecher112 true false = .nichtGeregelt ∧ buecher112 false true = .nichtGeregelt := by decide

/-- **§ 113, Umfang des Verweises:** Der ganze § 86 und die Abwicklung sind erfasst, andere Vorschriften über die Auflösung nicht. -/
theorem verweis113_umfang :
    verweis113 .p86abs1 = .besteht ∧ verweis113 .p86abs2 = .besteht ∧ verweis113 .p86abs3 = .besteht ∧
    verweis113 .abwicklung = .besteht ∧ verweis113 .andere = .nichtGeregelt := by decide

/-- **Abgleich mit `GmbHG.Aufloesung84` (§ 113 Abs 1 und § 86 Abs 1, für alle Wertungen):** Die Auflösung der Zweigniederlassung rechnet wie die Verfügung nach § 86 Abs 1. -/
theorem aufloesung113_wie_86 (v p s m : Wertung) : aufloesung113 v p s m = Aufloesung84.verfuegung86 v p s m := by
  unfold aufloesung113
  cases Aufloesung84.verfuegung86 v p s m <;> rfl

/-- **§ 113 Abs 1:** Versicherungsgeschäfte: Auflösung möglich; strafbare Handlung ohne zu besorgenden Missbrauch: ‚nicht geregelt‘; offen `offen`. Zuständig nach § 86 Abs 2 bei Versicherungsgeschäften der Bundesminister für Finanzen. -/
theorem aufloesung113_beispiele :
    aufloesung113 .ja .nein .nein .nein = .besteht ∧ aufloesung113 .nein .nein .ja .nein = .nichtGeregelt ∧
    aufloesung113 .nein .nein .ja .offen = .offen ∧ aufloesung113 .nein .nein .ja .ja = .besteht ∧
    Aufloesung84.zustaendig86 true = .bundesministerFuerFinanzen := by decide

/-- **§ 113 Abs 1 mit § 86 Abs 3, Fristende am Feiertag:** Zustellung der Entscheidung des Landeshauptmanns am Dienstag, 24. 11. 2026; die zwei Wochen enden rechnerisch am Feiertag 8. 12., nach § 33 AVG am 9. 12.: Berufung am 9. 12. möglich, am 10. 12. nicht mehr, am Tag der Zustellung möglich, davor `none`; gegen den Bundesminister für Finanzen ‚nicht geregelt‘. -/
theorem berufung113_feiertag :
    berufung113 .avg33 (argKalender .offen) .landeshauptmannDesSitzes (kt 2026 11 24) (kt 2026 12 9) = some .besteht ∧
    berufung113 .avg33 (argKalender .offen) .landeshauptmannDesSitzes (kt 2026 11 24) (kt 2026 12 10) = some .ausgeschlossen ∧
    berufung113 .avg33 (argKalender .offen) .landeshauptmannDesSitzes (kt 2026 11 24) (kt 2026 11 24) = some .besteht ∧
    berufung113 .avg33 (argKalender .offen) .landeshauptmannDesSitzes (kt 2026 11 24) (kt 2026 11 23) = none ∧
    berufung113 .avg33 (argKalender .offen) .bundesministerFuerFinanzen (kt 2026 11 24) (kt 2026 12 9) = some .nichtGeregelt := by
  decide +kernel

/-- **§ 113 Abs 2:** Aufgelöst: Abwicklung; nicht aufgelöst: ‚nicht geregelt‘; offen: `offen`. -/
theorem abwicklung113_beispiele :
    abwicklung113 .ja = .besteht ∧ abwicklung113 .nein = .nichtGeregelt ∧ abwicklung113 .offen = .offen := by decide

/-- **§ 113 Abs 2 mit § 91 Abs 3, Fristende am Feiertag:** Aufruf veröffentlicht am Dienstag, 8. 9. 2026; die drei Monate enden rechnerisch am Feiertag, Dienstag, 8. 12. 2026. Am 8. 12. keine Verteilung, am 9. 12. `offen` (Rahmen), am 10. 12. mit berichtigten Schulden ‚nicht geregelt‘, ohne sie ausgeschlossen. Am Tag der Veröffentlichung ausgeschlossen, davor `none`; ohne Veröffentlichung ausgeschlossen. -/
theorem verteilung113_feiertag :
    verteilung113 (argKalender .offen) (some (kt 2026 9 8)) (kt 2026 12 8) .ja = some .ausgeschlossen ∧
    verteilung113 (argKalender .offen) (some (kt 2026 9 8)) (kt 2026 12 9) .ja = some .offen ∧
    verteilung113 (argKalender .offen) (some (kt 2026 9 8)) (kt 2026 12 10) .ja = some .nichtGeregelt ∧
    verteilung113 (argKalender .offen) (some (kt 2026 9 8)) (kt 2026 12 10) .nein = some .ausgeschlossen ∧
    verteilung113 (argKalender .offen) (some (kt 2026 9 8)) (kt 2026 9 8) .ja = some .ausgeschlossen ∧
    verteilung113 (argKalender .offen) (some (kt 2026 9 8)) (kt 2026 9 7) .ja = none ∧
    verteilung113 (argKalender .offen) none (kt 2026 12 10) .ja = some .ausgeschlossen := by
  decide +kernel

/-- **Abgleich mit `GmbHG.Verfahren102` (§ 114 und § 102, für alle Angelegenheiten):** Für eine ausländische Gesellschaft rechnet § 114 wie § 102; für eine inländische sagt § 114 nichts. -/
theorem zuweisung114_wie_102 (a : Verfahren102.Angelegenheit102) :
    zuweisung114 .auslaendisch a = Verfahren102.zuweisung102 a ∧ zuweisung114 .inlaendisch a = .nichtGeregelt := by
  unfold zuweisung114
  cases Verfahren102.zuweisung102 a <;> exact ⟨rfl, rfl⟩

/-- **§ 114 mit § 102:** Eine zugewiesene Angelegenheit der ausländischen Gesellschaft, die keine Rechtsstreitigkeit des Prozessgerichts ist: Verfahren außer Streitsachen; Bucheinsicht ohne Zuweisung: `offen` (Sichten des § 102). -/
theorem zuweisung114_beispiele :
    zuweisung114 .auslaendisch ⟨.sonstige, true, .nein⟩ = .besteht ∧
    zuweisung114 .auslaendisch ⟨.sonstige, true, .ja⟩ = .nichtGeregelt ∧
    zuweisung114 .auslaendisch ⟨.bucheinsicht, false, .nein⟩ = .offen ∧
    zuweisung114 .inlaendisch ⟨.sonstige, true, .nein⟩ = .nichtGeregelt := by decide

end AustrianLawLean.GmbHG.AuslaendischeGesellschaften107

import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.ZPO.Prozessfaehigkeit
import AustrianLawLean.MRG.Verfahren
import AustrianLawLean.AussStrG.Geltung
import AustrianLawLean.AussStrG.Fristen
import AustrianLawLean.AussStrG.Rekurs
import AustrianLawLean.AussStrG.RekursAusspruch
import AustrianLawLean.Grundlagen.GerichtsfristFruehjahr2020

/-!
# Revisionsrekurs und Zulassungsvorstellung (§§ 62 bis 67 AußStrG)

**Die eine Funktion, die sagt, welches Rechtsmittel gegen den Beschluss des Rekursgerichts offensteht, ist `rechtsweg62`.** Dazu die Zulassungsvorstellung, der Aufhebungsbeschluss, Frist, Form, Gründe und Zurückweisung. **Ab wann:** nur, wenn das Datum der Entscheidung erster Instanz nach dem 31. Dezember 2004 liegt (§ 203 Abs 7). Die Wertgrenze 30 000 Euro der §§ 62 und 63 gilt, wenn das Datum der Entscheidung zweiter Instanz nach dem 30. Juni 2009 liegt (BGBl I 52/2009, Art 16 Abs 4; `ZPO.Uebergang2009Bis2018`), davor 20 000 Euro. § 63 Abs 4 lautet seit 23. Mai 2019 neu (keine Begründung).

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, AußStrG (Gesetzesnummer `20003047`): § 62 (`NOR40106033`), § 63 (`NOR40214094`), § 64 (`NOR40046692`), § 65 (`NOR40046693`), § 66 (`NOR40046694`), § 67 (`NOR40046695`). Vorfassungen, Absatz für Absatz verglichen: § 62 (`NOR40046690`, bis 30. Juni 2009, 20 000 Euro), § 63 (`NOR40046691`, bis 30. Juni 2009; `NOR40106034`, bis 22. Mai 2019).

Zitate:
* **§ 62 AußStrG:**
  * § 62 Abs 1: „Gegen einen im Rahmen des Rekursverfahrens ergangenen Beschluss des Rekursgerichts ist der Revisionsrekurs nur zulässig, wenn die Entscheidung von der Lösung einer Rechtsfrage des materiellen Rechts oder des Verfahrensrechts abhängt, der zur Wahrung der Rechtseinheit, Rechtssicherheit oder Rechtsentwicklung erhebliche Bedeutung zukommt, etwa weil das Rekursgericht von der Rechtsprechung des Obersten Gerichtshofs abweicht oder eine solche Rechtsprechung fehlt oder uneinheitlich ist.“
  * § 62 Abs 2 Satz 1: „Der Revisionsrekurs ist jedoch jedenfalls unzulässig“
  * § 62 Abs 2 Z 1: „über den Kostenpunkt,“
  * § 62 Abs 2 Z 2: „über die Verfahrenshilfe sowie“
  * § 62 Abs 2 Z 3: „über die Gebühren.“
  * § 62 Abs 3: „Weiters ist der Revisionsrekurs - außer im Fall des § 63 Abs. 3 - jedenfalls unzulässig, wenn der Entscheidungsgegenstand an Geld oder Geldeswert insgesamt 30 000 Euro nicht übersteigt und das Rekursgericht nach § 59 Abs. 1 Z 2 den ordentlichen Revisionsrekurs für nicht zulässig erklärt hat.“
  * § 62 Abs 4: „Der Abs. 3 gilt nicht, soweit der Entscheidungsgegenstand nicht rein vermögensrechtlicher Natur ist.“
  * § 62 Abs 5: „Hat das Rekursgericht nach § 59 Abs. 1 Z 2 ausgesprochen, dass der ordentliche Revisionsrekurs nicht nach Abs. 1 zulässig ist, so kann dennoch ein Revisionsrekurs erhoben werden, wenn der Entscheidungsgegenstand insgesamt 30 000 Euro übersteigt oder soweit er nicht rein vermögensrechtlicher Natur ist (außerordentlicher Revisionsrekurs).“
* **§ 63 AußStrG:**
  * § 63 Abs 1 Satz 1: „Übersteigt der Entscheidungsgegenstand nicht insgesamt 30 000 Euro und hat das Rekursgericht nach § 59 Abs. 1 Z 2 ausgesprochen, dass der ordentliche Revisionsrekurs nach § 62 Abs. 1 nicht zulässig ist, so kann eine Partei einen Antrag an das Rekursgericht stellen, seinen Ausspruch dahin gehend abzuändern, dass der ordentliche Revisionsrekurs doch für zulässig erklärt werde (Zulassungsvorstellung); der Antrag muss hinreichend erkennen lassen, warum - entgegen dem Ausspruch des Rekursgerichts - nach § 62 Abs. 1 der ordentliche Revisionsrekurs für zulässig erachtet wird.“
  * § 63 Abs 1 Satz 2: „Mit demselben Schriftsatz ist der ordentliche Revisionsrekurs auszuführen.“
  * § 63 Abs 2 Satz 1: „Die Zulassungsvorstellung, verbunden mit dem ordentlichen Revisionsrekurs, ist beim Gericht erster Instanz binnen vierzehn Tagen zu stellen; die Frist beginnt mit der Zustellung der Entscheidung des Rekursgerichts zu laufen.“
  * § 63 Abs 2 Satz 2: „§ 65 Abs. 1 zweiter Satz und Abs. 2 gilt sinngemäß.“
  * § 63 Abs 3: „Erachtet das Rekursgericht die Zulassungsvorstellung für stichhältig, so hat es seinen Ausspruch mit Beschluss abzuändern und auszusprechen, dass der ordentliche Revisionsrekurs doch nach § 62 Abs. 1 zulässig ist; dieser Beschluss ist kurz zu begründen (§ 59 Abs. 3 letzter Satz).“
  * § 63 Abs 4 Satz 1: „Erachtet das Rekursgericht die Zulassungsvorstellung für nicht stichhältig, so hat es diese samt dem ordentlichen Revisionsrekurs mit Beschluss zurückzuweisen; diese Entscheidung bedarf keiner Begründung.“
  * § 63 Abs 4 Satz 2: „Gegen diesen Beschluss ist kein Rechtsmittel zulässig.“
  * § 63 Abs 5 Satz 1: „Erklärt das Rekursgericht den Revisionsrekurs doch für zulässig, so hat es diesen Beschluss den Parteien zuzustellen und, soweit vorgesehen, dem Revisionsrekursgegner die Beantwortung des Revisionsrekurses freizustellen.“
  * § 63 Abs 5 Satz 2: „Davon ist auch das Gericht erster Instanz zu verständigen.“
* **§ 64 AußStrG:**
  * § 64 Abs 1 Satz 1: „Ein Beschluss, mit dem das Rekursgericht einen Beschluss des Gerichtes erster Instanz aufgehoben und diesem eine neuerliche, nach Ergänzung des Verfahrens zu fällende Entscheidung aufgetragen hat, ist nur dann anfechtbar, wenn das Rekursgericht ausgesprochen hat, dass der Revisionsrekurs zulässig ist.“
  * § 64 Abs 1 Satz 2: „Das Rekursgericht darf dies nur aussprechen, wenn es die Voraussetzungen für die Zulässigkeit nach § 62 Abs. 1 und 2 für gegeben erachtet.“
  * § 64 Abs 1 Satz 3: „Dieser Ausspruch kann von Amts wegen oder auf Antrag ergehen und ist kurz zu begründen.“
  * § 64 Abs 2: „Der § 63 ist nicht anzuwenden.“
  * § 64 Abs 3: „Im Fall eines Ausspruchs nach Abs. 1 ist das Verfahren in erster Instanz erst nach Rechtskraft des Aufhebungsbeschlusses fortzusetzen.“
* **§ 65 AußStrG:**
  * § 65 Abs 1 Satz 1: „Die Frist für den Revisionsrekurs beträgt vierzehn Tage.“
  * § 65 Abs 1 Satz 2: „Sie beginnt mit der Zustellung der Entscheidung des Rekursgerichts.“
  * § 65 Abs 1 Satz 3: „Eine nicht aktenkundige Partei, der der Beschluss nicht zugestellt worden ist, kann einen Revisionsrekurs bis zu jenem Zeitpunkt erheben, bis zu dem eine aktenkundige Partei einen Revisionsrekurs erheben oder eine Revisionsrekursbeantwortung erstatten kann.“
  * § 65 Abs 2: „Der Revisionsrekurs ist durch Überreichung eines Schriftsatzes beim Gericht erster Instanz zu erheben; er kann nicht zu gerichtlichem Protokoll erklärt werden.“
  * § 65 Abs 3 Satz 1: „Der Revisionsrekurs hat neben den allgemeinen Erfordernissen eines Anbringens zu enthalten“
  * § 65 Abs 3 Z 1: „die Bezeichnung des Beschlusses, gegen welchen der Revisionsrekurs gerichtet ist;“
  * § 65 Abs 3 Z 2: „die bestimmte Erklärung, inwieweit der Beschluss angefochten wird, die ebenso bestimmte kurze Bezeichnung der Gründe der Anfechtung und die Erklärung, ob die Aufhebung oder welche Abänderung des Beschlusses beantragt wird;“
  * § 65 Abs 3 Z 3: „das tatsächliche Vorbringen und die Beweismittel, durch welche die Revisionsrekursgründe erwiesen werden sollen;“
  * § 65 Abs 3 Z 4: „soweit der Revisionsrekurs auf § 66 Z 4 gestützt wird, ohne Weitläufigkeit die Gründe, aus welchen die rechtliche Beurteilung der Sache unrichtig erscheint;“
  * § 65 Abs 3 Z 5: „die Unterschrift eines Rechtsanwalts oder Notars;“
  * § 65 Abs 3 Z 6: „bei einem außerordentlichen Revisionsrekurs gesondert die Gründe, warum entgegen dem Ausspruch des Rekursgerichts nach § 62 Abs. 1 der Revisionsrekurs für zulässig erachtet wird.“
* **§ 66 AußStrG:**
  * § 66 Abs 1 Satz 1: „In einem Revisionsrekurs kann nur geltend gemacht werden, dass“
  * § 66 Abs 1 Z 1: „ein Fall der §§ 56, 57 Z 1 oder 58 gegeben ist;“
  * § 66 Abs 1 Z 2: „das Rekursverfahren an einem Mangel leidet, der eine erschöpfende Erörterung und gründliche Beurteilung der Sache zu hindern geeignet war;“
  * § 66 Abs 1 Z 3: „der Beschluss des Rekursgerichts in einem wesentlichen Punkt eine tatsächliche Voraussetzung zugrunde legt, welche mit den Akten erster oder zweiter Instanz im Widerspruch steht;“
  * § 66 Abs 1 Z 4: „der Beschluss des Rekursgerichts auf einer unrichtigen rechtlichen Beurteilung der Sache beruht.“
  * § 66 Abs 2: „Neue Tatsachen und Beweismittel können nur zur Unterstützung oder Bekämpfung der Revisionsrekursgründe vorgebracht werden.“
* **§ 67 AußStrG:**
  * § 67: „Ein Revisionsrekurs, der aus einem anderen Grund als wegen des Fehlens der Voraussetzungen nach § 62 Abs. 1 unzulässig ist, ist vom Gericht erster Instanz, allenfalls vom Gericht zweiter Instanz zurückzuweisen; dies gilt auch für eine Zulassungsvorstellung, mit der ein ordentlicher Revisionsrekurs verbunden ist.“

Aus den Vorfassungen:
* § 63 Abs 4 Satz 1 AußStrG (`NOR40106034`): „Erachtet das Rekursgericht die Zulassungsvorstellung für nicht stichhältig, so hat es diese samt dem ordentlichen Revisionsrekurs mit Beschluss zurückzuweisen; dabei kann sich das Rekursgericht mit einem Hinweis auf die Begründung seines aufrechterhaltenen Ausspruchs begnügen, wonach der ordentliche Revisionsrekurs nicht zulässig ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 23. Dezember 2026, Justiz, mit Text, bis zu 50 Treffer je Paragraf (§ 62: 154, davon 50, § 63: 22, § 64: 20, § 65: 45, § 66: 87, davon 50, § 67: 8 Treffer). VfGH zu §§ 62 bis 65 abgefragt (siehe unten). Die Rechtssätze sind nur im Wortlaut gelesen.
* § 62, OGH **RS0121486** (`ECLI:AT:OGH0002:2006:RS0121486`, 4Ob53/06g; 10Ob27/18w; 5Ob72/26p; 2026-10-01): »Eine vom Rekursgericht unzulässiger Weise beschränkte Zulassung des Revisionsrekurses ist als nicht weiter beschränkte Zulassung des Revisionsrekurses gegen die Entscheidung zu verstehen.« Einordnung: im Modell berücksichtigt: eine beschränkte Zulassung wirkt unbeschränkt.
* § 64, OGH **RS0030814** (`ECLI:AT:OGH0002:1994:RS0030814`, 5Ob528/94; 7Ob527/95 (7Ob528/95); 4Ob543/95; 2026-10-28): »Fehlt ein Ausspruch über die Zulässigkeit des Rekurses gegen einen Aufhebungsbeschluss des Rekursgerichts, dann ist auch ein außerordentlicher Revisionsrekurs - unabhängig vom Vorliegen einer erheblichen Rechtsfrage nach § 14 Abs 4 Satz 1 AußStrG - generell unzulässig.« Einordnung: im Modell berücksichtigt in `AustrianLawLean.AussStrG.Revisionsrekurs.rechtsweg62`: ohne Ausspruch kein außerordentlicher Revisionsrekurs gegen den Aufhebungsbeschluss. Der Rechtssatz stammt aus dem alten Recht (§ 14 Abs 4 AußStrG 1854); § 64 Abs 1 Satz 1 sagt heute dasselbe („nur dann anfechtbar“, wenn das Rekursgericht den Revisionsrekurs zugelassen hat).
* § 64, OGH **RS0007218** (`ECLI:AT:OGH0002:1991:RS0007218`, 4Ob530/91; 4Ob543/95; 6Ob44/99k; 2026-09-29): »Diese Regelung gilt nur für "echte" Aufhebungsbeschlüsse, nicht aber für solche Beschlüsse, die zwar nach dem Wortlaut ihres Spruches aufheben, ihrem Sinn und ihrer Funktion nach aber eine Abänderung bedeuten. Diese liegt vor, wenn in der Kassation des erstgerichtlichen Beschlusses zugleich auch schon die abschließende Entscheidung über die Unzulässigkeit oder Unrichtigkeit der Entscheidung des Untergerichtes liegt, so dass über den bisherigen Entscheidungsgegenstand nicht mehr abzusprechen ist, weil dies inhaltlich schon durch den Beschluss des Rekursgerichts geschah.« Einordnung: nur echte Aufhebungsbeschlüsse; im Modell ist die Art Eingabe.
* § 64, OGH **RS0044035** (`ECLI:AT:OGH0002:1970:RS0044035`, 6Ob132/70; 4Ob501/73; 6Ob205/74; 2025-11-26): »Eine in Wahrheit abändernde Entscheidung des Rekursgerichts liegt auch dann vor, wenn in der Aufhebung des erstinstanzlichen Beschlusses zugleich auch die abschließende Entscheidung über die Unzulässigkeit oder die Unrichtigkeit der Entscheidung der ersten Instanz oder über eine in dieser Entscheidung aufgeworfene und für diese Entscheidung ausschlaggebende Frage liegt.« Einordnung: im Modell nicht eigens: eine abändernde ‚Aufhebung‘ ist als sonstiger Beschluss einzugeben.
* § 65, OGH **RS0120077** (`ECLI:AT:OGH0002:2005:RS0120077`, 1Ob130/05g; 7Ob90/05v; 7Ob268/05w; 2026-09-29): »Ist ein entgegen § 6 Abs 2 AußStrG nur vom Betroffenen selbst unterfertigter „Revisions-Rekurs" gegen die Zurückweisung eines Rekurses nicht jedenfalls, sondern nur mangels Vorliegens der Voraussetzungen gemäß § 62 Abs 1 AußStrG unzulässig, ist er dem Erstgericht zur Durchführung des gemäß § 10 Abs 4 AußStrG gebotenen Verbesserungsverfahrens zurückzustellen, weil dieses Rechtsmittel gemäß § 65 Abs 3 Z 5 AußStrG der Unterschrift eines Rechtsanwalts oder Notars bedarf. Sollte die gebotene Verbesserung unterbleiben, wäre der Revisionsrekurs gemäß § 67 erster Satz AußStrG bereits vom Erstgericht zurückzuweisen.« Einordnung: § 6 Abs 2 AußStrG und Unterschrift im Rekurs-Zurückweisungsfall; nicht modelliert.
* § 66, OGH **RS0119918** (`ECLI:AT:OGH0002:2005:RS0119918`, 7Ob82/05t; 6Ob187/06b; 6Ob183/06i; 2026-10-21): »Im Revisionsrekursverfahren herrscht Neuerungsverbot.« Einordnung: im Modell berücksichtigt in `AustrianLawLean.AussStrG.Revisionsrekurs.neuerungZulaessig66`.
* § 66, OGH **RS0108449** (`ECLI:AT:OGH0002:1997:RS0108449`, 9Ob299/97d; 9Ob57/98t; 6Ob245/03b; 2026-10-28): »Die Bekämpfung der Tatsachenfeststellungen mit Revisionsrekurs ist nicht möglich.« Einordnung: im Modell berücksichtigt in `AustrianLawLean.AussStrG.Revisionsrekurs.grundStatthaft66`: die Tatsachenfeststellungen sind nicht bekämpfbar.
* § 66, OGH **RS0122192** (`ECLI:AT:OGH0002:2007:RS0122192`, 4Ob2/07h; 1Ob176/07z; 1Ob157/09h; 2026-10-28): »Der Maxime des Kindeswohls ist im Obsorgeverfahren auch nach Inkrafttreten des AußStrG BGBl I 2003/111 dadurch zu entsprechen, dass der Oberste Gerichtshof aktenkundige Entwicklungen, die die bisherige Tatsachengrundlage wesentlich verändern, - ungeachtet des im Revisionsrekursverfahren an sich herrschenden Neuerungsverbots - auch dann berücksichtigen muss, wenn sie erst nach der Beschlussfassung einer der Vorinstanzen eingetreten sind.« Einordnung: Kindeswohl: aktenkundige Entwicklungen sind zu berücksichtigen; siehe Spannungen.
* § 66, OGH **RS0048056** (`ECLI:AT:OGH0002:1991:RS0048056`, 4Ob510/91; 1Ob623/95; 4Ob14/97f; 2026-10-28): »Der Grundsatz der Bedachtnahme auf das Kindeswohl (§ 178a ABGB) - der oberste Grundsatz jeder Besuchsregelung - erfordert es, dass - auch noch vom OGH - alle während des Verfahrens eingetretenen Entwicklungen voll zu berücksichtigen sind. (Hier: Auslandsbesuchsrecht).« Einordnung: Kindeswohl (§ 178a ABGB aF): wie RS0122192.
* § 66, OGH **RS0006904** (`ECLI:AT:OGH0002:1951:RS0006904`, 1Ob475/51; 2Ob759/54; 2Ob783/54; 2023-03-28): »Neuerungen sind im Rahmen eines außerordentlichen Revisionsrekurses unzulässig.« Einordnung: Neuerungen im außerordentlichen Revisionsrekurs unzulässig; nicht modelliert (älteres Recht).
* § 67, OGH **RS0123439** (`ECLI:AT:OGH0002:2008:RS0123439`, 3Ob47/08w; 3Ob46/08y; 4Ob217/12h; 2026-06-23): »Ein unzulässiger, nicht an den OGH gerichteter Rekurs gegen eine Entscheidung des Obersten Gerichtshofs ist von diesem selbst sofort zurückzuweisen (analog § 523 erster Satz ZPO) und nicht dem angerufenen Gericht vorzulegen.« Einordnung: der OGH weist einen unzulässigen Rekurs gegen seine Entscheidung selbst zurück; nicht modelliert.

Zum VfGH: Der OGH (2Ob157/18d, RS0132332) hat beantragt, die vierzehntägigen Fristen in § 63 Abs 2, § 65 Abs 1 und § 68 Abs 1 aufzuheben. Der VfGH hat in G329/2018 (12. März 2019) die vierzehntägige Frist für Rekurse und Revisionsrekurse im Erbrechtsverfahren vor der Einantwortung nicht als unsachlich angesehen (Rechtssatz im Wortlaut gelesen, Erkenntnis nicht); die Fristen stehen weiter im Text.

Gelesen und ohne Beitrag: erhebliche Rechtsfrage und Einzelfall (RS0115637, RS0108755, RS0043654, RS0074300, RS0044088, RS0088931, RS0036324, RS0110702, RS0107773), Zulassungsvorstellung nach AußStrG 1854 und ZPO (RS0109505, RS0112034, RS0115271, RS0109623, RS0042409, RS0042445, RS0112166, RS0109503, RS0120898, RS0132531), Aufhebung im Zivilprozess und älteren Recht (RS0044098, RS0007219, RS0007094, RS0043903, RS0111919, RS0044033, RS0006737), Revisionsrekursschrift und Verbesserung (RS0107501, RS0036385, RS0036447, RS0041679, RS0119968, RS0006096, RS0043644, RS0043605, RS0043624), Revisionsrekursgründe in anderen Verfahren (RS0053317, RS0007416, RS0042059, RS0006893, RS0120213, RS0043144), Aktenkundige Verlassenschaften (RS0116240, RS0007611, RS0007614, RS0007602, RS0007600, RS0007616).

## Spannungen

### offene-rechtsfrage: Neuerungen zum Kindeswohl im Revisionsrekursverfahren
**Art:** Einschränkung

§ 66 Abs 2 lässt neue Tatsachen nur zur Stützung oder Bekämpfung der Gründe zu; nach OGH RS0122192 sind aktenkundige Entwicklungen im Obsorgeverfahren dennoch zu berücksichtigen. Das Modell gibt für solche Kindeswohlfälle ‚offen‘.

**Wortlautfragen.** § 62 Abs 2 sagt ‚jedoch jedenfalls unzulässig‘ über den Kostenpunkt; ob der Auftrag zum Kostenvorschuss darunter fällt, sagt der Wortlaut nicht (Eingabe). § 63 Abs 1 nennt nur den Wert und den Ausspruch, nicht die rein vermögensrechtliche Natur; wegen § 62 Abs 4 und 5 ist die Zulassungsvorstellung im Modell an die rein vermögensrechtliche Natur gebunden.

## Befunde

* **Für jede Lage gibt es genau einen Rechtsweg (`rechtsweg62`); außerhalb davon keine Zulassungsvorstellung (`ausstr_weg_zulassung_nur_unter_grenze`).**
* **Gegen den Aufhebungsbeschluss gibt es ohne Ausspruch keinen Weg (`ausstr_weg_aufhebung`).**
* **Die Bewertungsgrenze des § 59 Abs 2 lief von 2009 bis 2016 der Wertgrenze nach (`ausstr_bewertung_auseinander`).**
* **Dieselbe Regel im Grundbuchs- und Mietverfahren (`ausstr_weg_mrg`):** § 37 Abs 3 Z 16 MRG ersetzt nur die Wertgrenze (10 000 Euro, rein vermögensrechtlich).

## Annahmen

* Die Art des Beschlusses, der Wert in Cent, der Ausspruch des Rekursgerichts und die Natur des Gegenstands sind Eingaben; bei mehreren Ansprüchen je Anspruch.
* Die Frist rechnet `AussStrG.Fristen` (§ 23).

## Nicht modelliert

* **§ 63 Abs 1 Satz 2** (ein Schriftsatz) und **§ 63 Abs 5** (Zustellung, Freistellung) als Abläufe.
* **§ 65 Abs 3 Z 3 und 4** im Inhalt; nur die Vollständigkeit.

@nicht-modelliert p63/abs1/satz2: Verbindung beider Schriftsätze ohne eigene Rechtsfolge.
@nicht-modelliert p63/abs5/satz2: Verständigung des Erstgerichts.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 62 bis 67 AußStrG, § 37 Abs 3 Z 16 MRG, OGH RS0030814, RS0119918, RS0108449 (Revisionsrekurs, Zulassungsvorstellung, Gründe, Zurückweisung) | `rechtsweg62`, `ausstr_weg_zulassung_nur_unter_grenze`, `ausstr_weg_aufhebung`

namespace AustrianLawLean.AussStrG.Revisionsrekurs

open AustrianLawLean.Grundlagen.GerichtsfristFruehjahr2020 (letzterTag)

open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender kalender2026)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.AussStrG.Geltung (standAb fassungAb Stand)
open AustrianLawLean.AussStrG.Fristen (tagesfrist23)
open AustrianLawLean.AussStrG.RekursAusspruch (bewertungsgrenze59)

/-- Worüber der Beschluss des Rekursgerichts entscheidet. -/
inductive Gegenstand62 where
  | kostenpunkt
  | verfahrenshilfe
  | gebuehren
  /-- Aufhebung mit Auftrag zu neuerlicher Entscheidung nach Ergänzung (§ 64); ‚zulaessigAusgesprochen‘: das Rekursgericht hat den Revisionsrekurs für zulässig erklärt. -/
  | aufhebung (zulaessigAusgesprochen : Bool)
  /-- Alles übrige. -/
  | sonstiges
  deriving DecidableEq, Repr

/-- Die Lage nach der Rekursentscheidung. -/
structure Rechtsmittellage where
  gegenstand : Gegenstand62
  /-- Ist der Entscheidungsgegenstand rein vermögensrechtlicher Natur? -/
  reinVermoegensrechtlich : Wertung
  /-- Wert an Geld oder Geldeswert in Cent (‚none‘: unbekannt). -/
  wertCent : Option Nat
  /-- Ausspruch nach § 59 Abs 1 Z 2 (‚none‘: fehlt). -/
  ordentlichZugelassen : Option Bool

/-- Der offenstehende Rechtsweg. -/
inductive Rechtsweg62 where
  | jedenfallsUnzulaessig
  | ordentlicherRevisionsrekurs
  | zulassungsvorstellung
  | ausserordentlicherRevisionsrekurs
  /-- Aufhebungsbeschluss ohne Ausspruch: unanfechtbar. -/
  | unanfechtbar
  | offen
  deriving DecidableEq, Repr

/-- **§ 62 Abs 1:** Die Wertgrenze der §§ 62 und 63 in Cent nach dem Tag der Entscheidung zweiter Instanz (BGBl I 52/2009, Art 16 Abs 4). Vor 2005 nicht gerechnet.
    * @key 20003047/p62/abs3
    * @key 20003047/p62/abs5 -/
def wertgrenze62 (entscheidungZweiterInstanz : Datum) : Option Nat :=
  match standAb (fassungAb 62 3) entscheidungZweiterInstanz with
  | .geltendeFassung => some 3000000
  | .fruehereFassung => some 2000000
  | .altesRecht => none
  | .nichtInGeltung => none

/-- **§ 62 Abs 3 (mit Abs 4):** Ist der Revisionsrekurs wegen des Werts jedenfalls unzulässig (außer nach § 63 Abs 3)? Rein vermögensrechtlich, Wert nicht über der Grenze, ordentlicher nicht zugelassen.
    * @key 20003047/p62/abs3
    * @key 20003047/p62/abs4 -/
def unzulaessigNachAbs3 (grenzeCent : Nat) (reinVermoegensrechtlich : Bool) (wertCent : Nat) (ordentlichZugelassen : Bool) : Bool :=
  reinVermoegensrechtlich && decide (wertCent ≤ grenzeCent) && !ordentlichZugelassen

/-- Der Weg bei nicht zugelassenem ordentlichem Revisionsrekurs. -/
def wegOhneZulassung62 (grenzeCent : Nat) (rein : Wertung) (wertCent : Option Nat) : Rechtsweg62 :=
  match rein, wertCent with
  | .nein, _ => .ausserordentlicherRevisionsrekurs
  | _, none => .offen
  | r, some w =>
    if grenzeCent < w then .ausserordentlicherRevisionsrekurs
    else match r with
      | .ja => .zulassungsvorstellung
      | _ => .offen

/-- **§§ 62 bis 64: Die eine Funktion, die entscheidet, welches Rechtsmittel offensteht.** Kostenpunkt, Verfahrenshilfe und Gebühren: keines. Aufhebungsbeschluss: nur mit Zulassungsausspruch. Sonst: mit Zulassung der
    ordentliche Revisionsrekurs; ohne Zulassung die Zulassungsvorstellung (rein vermögensrechtlich und nicht über der Grenze) oder der außerordentliche Revisionsrekurs.
    * @key 20003047/p62/abs1
    * @key 20003047/p62/abs2/satz1
    * @key 20003047/p62/abs2/z1
    * @key 20003047/p62/abs2/z2
    * @key 20003047/p62/abs2/z3
    * @key 20003047/p62/abs3
    * @key 20003047/p62/abs4
    * @key 20003047/p62/abs5
    * @key 20003047/p63/abs1/satz1
    * @key 20003047/p64/abs1/satz1
    * @key 20003047/p64/abs2 -/
def rechtsweg62 (grenzeCent : Nat) (l : Rechtsmittellage) : Rechtsweg62 :=
  match l.gegenstand with
  | .kostenpunkt | .verfahrenshilfe | .gebuehren => .jedenfallsUnzulaessig
  | .aufhebung true => .ordentlicherRevisionsrekurs
  | .aufhebung false => .unanfechtbar
  | .sonstiges =>
    match l.ordentlichZugelassen with
    | none => .offen
    | some true => .ordentlicherRevisionsrekurs
    | some false => wegOhneZulassung62 grenzeCent l.reinVermoegensrechtlich l.wertCent

/-- **§ 62 Abs 1:** Liegt eine erhebliche Rechtsfrage vor? Insbesondere bei Abweichen von der Rechtsprechung des OGH, deren Fehlen oder Uneinheitlichkeit; sonst ist die Bedeutung zu beurteilen.
    * @key 20003047/p62/abs1 -/
def erheblicheRechtsfrage62 (entscheidungHaengtDavonAb abweichtVomOGH rechtsprechungFehlt uneinheitlich : Bool) (sonstigeBedeutung : Wertung) : Wertung :=
  if !entscheidungHaengtDavonAb then .nein
  else if abweichtVomOGH || rechtsprechungFehlt || uneinheitlich then .ja
  else sonstigeBedeutung

/-- **§ 63 Abs 2 Satz 1:** Letzter Tag für die Zulassungsvorstellung samt ordentlichem Revisionsrekurs: vierzehn Tage ab Zustellung der Entscheidung des Rekursgerichts.
    War die Frist im Frühjahr 2020 unterbrochen, läuft sie ab 1. Mai 2020 neu (§ 1 Abs 1 1. COVID-19-JuBG; eine abweichende Anordnung des Gerichts nach Abs 2 ist nicht modelliert).
    * @key 20011087/p1/abs1
    * @key 20003047/p63/abs2/satz1
    * @key 20003047/p63/abs2/satz2 -/
def zulassungsfristEnde63 (k : Fristkalender) (zustellung : Tag) : Tag :=
  letzterTag (fun a => tagesfrist23 k a 14) zustellung

/-- Was das Rekursgericht mit der Zulassungsvorstellung tut. -/
inductive Erledigung63 where
  /-- Ausspruch abändern, ordentlichen Revisionsrekurs zulassen, Beschluss kurz begründen und zustellen. -/
  | zulassen
  /-- Zulassungsvorstellung samt Revisionsrekurs zurückweisen. -/
  | zurueckweisen
  | offen
  deriving DecidableEq, Repr

/-- **§ 63 Abs 3 und Abs 4 Satz 1:** Die Erledigung nach der Stichhältigkeit.
    * @key 20003047/p63/abs3
    * @key 20003047/p63/abs4/satz1
    * @key 20003047/p63/abs5/satz1 -/
def erledigung63 : Wertung → Erledigung63
  | .ja => .zulassen
  | .nein => .zurueckweisen
  | .offen => .offen

/-- **§ 63 Abs 4 Satz 2:** Ist gegen die Zurückweisung ein Rechtsmittel zulässig? Nein.
    * @key 20003047/p63/abs4/satz2 -/
def rechtsmittelGegenZurueckweisung63 (e : Erledigung63) : Ausgang := if e = .zurueckweisen then .ausgeschlossen else .nichtGeregelt

/-- **§ 63 Abs 4 Satz 1:** Braucht die Zurückweisung eine Begründung? Seit 23. Mai 2019 nicht; davor nur, soweit ein Hinweis auf den Ausspruch genügte (‚nichtGeregelt‘); vor 2005 offen.
    * @key 20003047/p63/abs4/satz1 -/
def begruendungNoetig63 (beschlussDatum : Datum) : Ausgang :=
  match standAb (fassungAb 63 4) beschlussDatum with
  | .geltendeFassung => .ausgeschlossen
  | .fruehereFassung => .nichtGeregelt
  | .altesRecht => .offen
  | .nichtInGeltung => .offen

/-- **§ 64 Abs 1 Satz 2:** Darf das Rekursgericht beim Aufhebungsbeschluss den Revisionsrekurs zulassen? Nur wenn § 62 Abs 1 und 2 es erlauben.
    * @key 20003047/p64/abs1/satz2
    * @key 20003047/p64/abs1/satz3 -/
def zulassungAusgesprochenDarf64 (erheblicheRechtsfrage : Wertung) (fallDesPar62Abs2 : Bool) : Ausgang :=
  if fallDesPar62Abs2 then .ausgeschlossen
  else match erheblicheRechtsfrage with
    | .ja => .besteht
    | .nein => .ausgeschlossen
    | .offen => .offen

/-- **§ 64 Abs 3:** Darf das Verfahren erster Instanz fortgesetzt werden? Bei zugelassenem Revisionsrekurs erst nach Rechtskraft des Aufhebungsbeschlusses.
    * @key 20003047/p64/abs3 -/
def fortsetzungErsterInstanz64 (zulassungAusgesprochen rechtskraeftig : Bool) : Ausgang :=
  if zulassungAusgesprochen && !rechtskraeftig then .ausgeschlossen else .nichtGeregelt

/-- **§ 65 Abs 1:** Letzter Tag der Revisionsrekursfrist: vierzehn Tage ab Zustellung der Entscheidung des Rekursgerichts.
    War die Frist im Frühjahr 2020 unterbrochen, läuft sie ab 1. Mai 2020 neu (§ 1 Abs 1 1. COVID-19-JuBG; eine abweichende Anordnung des Gerichts nach Abs 2 ist nicht modelliert).
    * @key 20011087/p1/abs1
    * @key 20003047/p65/abs1/satz1
    * @key 20003047/p65/abs1/satz2 -/
def revisionsrekursfristEnde65 (k : Fristkalender) (zustellung : Tag) : Tag :=
  letzterTag (fun a => tagesfrist23 k a 14) zustellung

/-- **§ 65 Abs 1 Satz 3:** Die nicht aktenkundige Partei, der nicht zugestellt wurde: bis zum letzten Zeitpunkt einer aktenkundigen (`Rekurs.nichtAktenkundigBis`).
    * @key 20003047/p65/abs1/satz3 -/
def nichtAktenkundigRevisionsrekursBis65 (enden : List (Option Tag)) : Option Tag := AustrianLawLean.AussStrG.Rekurs.nichtAktenkundigBis enden

/-- Die Form des Revisionsrekurses. -/
inductive Form65 where
  | schriftsatzBeimErstgericht
  | gerichtlichesProtokoll
  deriving DecidableEq, Repr

/-- **§ 65 Abs 2:** Schriftsatz beim Gericht erster Instanz, nicht zu Protokoll.
    * @key 20003047/p65/abs2 -/
def formZulaessig65 : Form65 → Ausgang
  | .schriftsatzBeimErstgericht => .besteht
  | .gerichtlichesProtokoll => .ausgeschlossen

/-- Die Angaben des § 65 Abs 3. -/
structure Inhalt65 where
  /-- Z 1: Bezeichnung des Beschlusses. -/
  beschluss : Bool
  /-- Z 2: Anfechtungserklärung, Gründe, Antrag auf Aufhebung oder Abänderung. -/
  erklaerung : Bool
  /-- Z 3: Vorbringen und Beweismittel zu den Gründen. -/
  vorbringen : Bool
  /-- Z 4: Gründe der unrichtigen rechtlichen Beurteilung. -/
  rechtsausfuehrung : Bool
  /-- Z 5: Unterschrift eines Rechtsanwalts oder Notars. -/
  unterschrift : Bool
  /-- Z 6: Gründe für die Zulässigkeit (nur außerordentlich). -/
  zulaessigkeitsgruende : Bool

/-- **§ 65 Abs 3:** Ist der Inhalt vollständig? Z 4 nur, wenn die unrichtige rechtliche Beurteilung geltend gemacht wird; Z 6 nur beim außerordentlichen Revisionsrekurs.
    * @key 20003047/p65/abs3/satz1
    * @key 20003047/p65/abs3/z1
    * @key 20003047/p65/abs3/z2
    * @key 20003047/p65/abs3/z3
    * @key 20003047/p65/abs3/z4
    * @key 20003047/p65/abs3/z5
    * @key 20003047/p65/abs3/z6 -/
def inhaltVollstaendig65 (i : Inhalt65) (rechtsruege ausserordentlich : Bool) : Bool :=
  i.beschluss && i.erklaerung && i.vorbringen && (!rechtsruege || i.rechtsausfuehrung) && i.unterschrift && (!ausserordentlich || i.zulaessigkeitsgruende)

/-- Ein vollständiger Inhalt. -/
def inhaltVoll65 : Inhalt65 := ⟨true, true, true, true, true, true⟩

/-- Die Rügen im Revisionsrekurs. -/
inductive Ruege66 where
  /-- Z 1: ein Fall der §§ 56, 57 Z 1 oder 58. -/
  | par56o57z1o58
  /-- Z 2: Mangel des Rekursverfahrens, geeignet, die Erörterung zu hindern. -/
  | rekursverfahrensmangel (geeignet : Wertung)
  /-- Z 3: Aktenwidrigkeit in einem wesentlichen Punkt. -/
  | aktenwidrigkeit (wesentlich : Wertung)
  /-- Z 4: unrichtige rechtliche Beurteilung. -/
  | rechtlicheBeurteilung
  /-- Bekämpfung der Beweiswürdigung oder der Feststellungen. -/
  | beweiswuerdigung
  /-- Ein anderer Mangel. -/
  | anderer

/-- **§ 66 Abs 1:** ‚In einem Revisionsrekurs kann nur geltend gemacht werden, dass …‘: Die vier Gründe; die Beweiswürdigung (RS0108449) und andere Mängel nicht.
    * @key 20003047/p66/abs1/satz1
    * @key 20003047/p66/abs1/z1
    * @key 20003047/p66/abs1/z2
    * @key 20003047/p66/abs1/z3
    * @key 20003047/p66/abs1/z4 -/
def grundStatthaft66 : Ruege66 → Ausgang
  | .par56o57z1o58 | .rechtlicheBeurteilung => .besteht
  | .rekursverfahrensmangel w | .aktenwidrigkeit w =>
    match w with
    | .ja => .besteht
    | .nein => .ausgeschlossen
    | .offen => .offen
  | .beweiswuerdigung | .anderer => .ausgeschlossen

/-- **§ 66 Abs 2:** Neue Tatsachen und Beweismittel nur zur Stützung oder Bekämpfung der Gründe; im Kindeswohlfall offen (RS0122192).
    * @key 20003047/p66/abs2 -/
def neuerungZulaessig66 (dientDenGruenden kindeswohlEntwicklung : Bool) : Ausgang :=
  if dientDenGruenden then .nichtGeregelt else if kindeswohlEntwicklung then .offen else .ausgeschlossen

/-- **§ 67:** Ist der Revisionsrekurs (auch die Zulassungsvorstellung) vom Erst-, allenfalls Zweitgericht zurückzuweisen? Bei Unzulässigkeit aus einem anderen Grund als dem Fehlen der Voraussetzungen des § 62 Abs 1.
    * @key 20003047/p67/t1 -/
def zurueckweisungDurchVorinstanz67 (unzulaessig nurWegenPar62Abs1 : Bool) : Ausgang :=
  if unzulaessig && !nurWegenPar62Abs1 then .besteht else .nichtGeregelt

/-- Die Grenze des § 59 Abs 2 und die der §§ 62, 63 fallen von Juli 2009 bis Ende 2016 auseinander. -/
theorem ausstr_bewertung_auseinander :
    wertgrenze62 ⟨2010, 3, 1⟩ = some 3000000 ∧ bewertungsgrenze59 ⟨2010, 3, 1⟩ false = some 2000000 ∧
    wertgrenze62 ⟨2017, 3, 1⟩ = bewertungsgrenze59 ⟨2017, 3, 1⟩ false := by decide

theorem ausstr_wertgrenze :
    wertgrenze62 ⟨2009, 6, 30⟩ = some 2000000 ∧ wertgrenze62 ⟨2009, 7, 1⟩ = some 3000000 ∧ wertgrenze62 ⟨2004, 12, 31⟩ = none := by decide

theorem ausstr_abs3_grenzen :
    unzulaessigNachAbs3 3000000 true 3000000 false = true ∧ unzulaessigNachAbs3 3000000 true 3000001 false = false ∧
    unzulaessigNachAbs3 3000000 false 100 false = false ∧ unzulaessigNachAbs3 3000000 true 100 true = false := by decide

theorem ausstr_weg_feststehend :
    rechtsweg62 3000000 ⟨.kostenpunkt, .ja, some 1, some true⟩ = .jedenfallsUnzulaessig ∧
    rechtsweg62 3000000 ⟨.verfahrenshilfe, .nein, none, some true⟩ = .jedenfallsUnzulaessig ∧
    rechtsweg62 3000000 ⟨.gebuehren, .nein, none, some true⟩ = .jedenfallsUnzulaessig ∧
    rechtsweg62 3000000 ⟨.sonstiges, .ja, some 100, some true⟩ = .ordentlicherRevisionsrekurs ∧
    rechtsweg62 3000000 ⟨.sonstiges, .ja, some 100, none⟩ = .offen := by decide

theorem ausstr_weg_aufhebung :
    rechtsweg62 3000000 ⟨.aufhebung false, .nein, none, some true⟩ = .unanfechtbar ∧
    rechtsweg62 3000000 ⟨.aufhebung true, .ja, some 1, some false⟩ = .ordentlicherRevisionsrekurs := by decide

theorem ausstr_weg_zulassung_nur_unter_grenze :
    rechtsweg62 3000000 ⟨.sonstiges, .ja, some 3000000, some false⟩ = .zulassungsvorstellung ∧
    rechtsweg62 3000000 ⟨.sonstiges, .ja, some 3000001, some false⟩ = .ausserordentlicherRevisionsrekurs ∧
    rechtsweg62 3000000 ⟨.sonstiges, .nein, none, some false⟩ = .ausserordentlicherRevisionsrekurs ∧
    rechtsweg62 3000000 ⟨.sonstiges, .nein, some 1, some false⟩ = .ausserordentlicherRevisionsrekurs ∧
    rechtsweg62 3000000 ⟨.sonstiges, .offen, some 1, some false⟩ = .offen ∧
    rechtsweg62 3000000 ⟨.sonstiges, .offen, some 4000000, some false⟩ = .ausserordentlicherRevisionsrekurs ∧
    rechtsweg62 3000000 ⟨.sonstiges, .ja, none, some false⟩ = .offen := by decide

/-- Im Fall des § 62 Abs 3 steht genau die Zulassungsvorstellung offen. -/
theorem ausstr_weg_abs3 (g w : Nat) (h : unzulaessigNachAbs3 g true w false = true) :
    rechtsweg62 g ⟨.sonstiges, .ja, some w, some false⟩ = .zulassungsvorstellung := by
  have hw : w ≤ g := by simpa [unzulaessigNachAbs3] using h
  simp [rechtsweg62, wegOhneZulassung62, Nat.not_lt.mpr hw]

/-- Das Mietrecht ersetzt nur die Wertgrenze. -/
theorem ausstr_weg_mrg :
    rechtsweg62 AustrianLawLean.MRG.Verfahren.wertgrenzeRevisionsrekurs ⟨.sonstiges, .ja, some 1000000, some false⟩ = .zulassungsvorstellung ∧
    rechtsweg62 AustrianLawLean.MRG.Verfahren.wertgrenzeRevisionsrekurs ⟨.sonstiges, .ja, some 1000001, some false⟩ = .ausserordentlicherRevisionsrekurs := by decide

theorem ausstr_erhebliche_rechtsfrage :
    erheblicheRechtsfrage62 false true true true .ja = .nein ∧ erheblicheRechtsfrage62 true true false false .nein = .ja ∧
    erheblicheRechtsfrage62 true false true false .nein = .ja ∧ erheblicheRechtsfrage62 true false false true .nein = .ja ∧
    erheblicheRechtsfrage62 true false false false .offen = .offen ∧ erheblicheRechtsfrage62 true false false false .nein = .nein := by decide

theorem ausstr_fristen63_65 :
    zulassungsfristEnde63 kalender2026 (tagNr 2026 12 10) = tagNr 2026 12 24 ∧ zulassungsfristEnde63 kalender2026 (tagNr 2026 12 11) = tagNr 2026 12 28 ∧
    revisionsrekursfristEnde65 kalender2026 (tagNr 2026 12 10) = tagNr 2026 12 24 ∧ nichtAktenkundigRevisionsrekursBis65 [some 3, some 8] = some 8 ∧
    nichtAktenkundigRevisionsrekursBis65 [none] = none := by decide

theorem ausstr_erledigung63 :
    erledigung63 .ja = .zulassen ∧ erledigung63 .nein = .zurueckweisen ∧ erledigung63 .offen = .offen ∧
    rechtsmittelGegenZurueckweisung63 .zurueckweisen = .ausgeschlossen ∧ rechtsmittelGegenZurueckweisung63 .zulassen = .nichtGeregelt ∧
    begruendungNoetig63 ⟨2019, 5, 22⟩ = .nichtGeregelt ∧ begruendungNoetig63 ⟨2019, 5, 23⟩ = .ausgeschlossen ∧ begruendungNoetig63 ⟨2004, 12, 31⟩ = .offen := by decide

theorem ausstr_aufhebung64 :
    zulassungAusgesprochenDarf64 .ja false = .besteht ∧ zulassungAusgesprochenDarf64 .nein false = .ausgeschlossen ∧
    zulassungAusgesprochenDarf64 .offen false = .offen ∧ zulassungAusgesprochenDarf64 .ja true = .ausgeschlossen ∧
    fortsetzungErsterInstanz64 true false = .ausgeschlossen ∧ fortsetzungErsterInstanz64 true true = .nichtGeregelt ∧
    fortsetzungErsterInstanz64 false false = .nichtGeregelt := by decide

theorem ausstr_form65 :
    formZulaessig65 .schriftsatzBeimErstgericht = .besteht ∧ formZulaessig65 .gerichtlichesProtokoll = .ausgeschlossen := by decide

theorem ausstr_inhalt65 :
    inhaltVollstaendig65 inhaltVoll65 true true = true ∧
    inhaltVollstaendig65 { inhaltVoll65 with rechtsausfuehrung := false } true false = false ∧
    inhaltVollstaendig65 { inhaltVoll65 with rechtsausfuehrung := false } false false = true ∧
    inhaltVollstaendig65 { inhaltVoll65 with zulaessigkeitsgruende := false } false true = false ∧
    inhaltVollstaendig65 { inhaltVoll65 with zulaessigkeitsgruende := false } false false = true ∧
    inhaltVollstaendig65 { inhaltVoll65 with unterschrift := false } false false = false ∧
    inhaltVollstaendig65 { inhaltVoll65 with vorbringen := false } false false = false ∧
    inhaltVollstaendig65 { inhaltVoll65 with erklaerung := false } false false = false ∧
    inhaltVollstaendig65 { inhaltVoll65 with beschluss := false } false false = false := by decide

theorem ausstr_gruende66 :
    grundStatthaft66 .par56o57z1o58 = .besteht ∧ grundStatthaft66 .rechtlicheBeurteilung = .besteht ∧
    grundStatthaft66 (.rekursverfahrensmangel .ja) = .besteht ∧ grundStatthaft66 (.rekursverfahrensmangel .nein) = .ausgeschlossen ∧
    grundStatthaft66 (.aktenwidrigkeit .offen) = .offen ∧ grundStatthaft66 .beweiswuerdigung = .ausgeschlossen ∧ grundStatthaft66 .anderer = .ausgeschlossen := by decide

theorem ausstr_neuerung66 :
    neuerungZulaessig66 true false = .nichtGeregelt ∧ neuerungZulaessig66 false true = .offen ∧ neuerungZulaessig66 false false = .ausgeschlossen := by decide

theorem ausstr_zurueckweisung67 :
    zurueckweisungDurchVorinstanz67 true false = .besteht ∧ zurueckweisungDurchVorinstanz67 true true = .nichtGeregelt ∧
    zurueckweisungDurchVorinstanz67 false false = .nichtGeregelt := by decide

end AustrianLawLean.AussStrG.Revisionsrekurs

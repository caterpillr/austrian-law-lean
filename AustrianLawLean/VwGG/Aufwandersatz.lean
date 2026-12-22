import AustrianLawLean.Grundlagen.Wertung

/-!
# Aufwandersatz im Verfahren vor dem Verwaltungsgerichtshof (§§ 47 bis 51 VwGG)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, VwGG (Gesetzesnummer `10000795`): § 47 (`NOR40254656`), § 48 (`NOR40148084`), § 49 (`NOR40148142`), § 50 (`NOR40148086`), § 51 (`NOR40148087`).

Zitate:
* **§ 47 VwGG:**
  * § 47 Abs 1: „Die Parteien im Verfahren vor dem Verwaltungsgerichtshof haben einen Anspruch auf Aufwandersatz nach Maßgabe der §§ 47 bis 59.“
  * § 47 Abs 2 Satz 1: „Unbeschadet der folgenden Bestimmungen hat einen Anspruch auf Aufwandersatz“
  * § 47 Abs 2 Z 1: „der Revisionswerber im Fall der Aufhebung des angefochtenen Erkenntnisses oder Beschlusses oder der Entscheidung in der Sache selbst;“
  * § 47 Abs 2 Z 2: „der Rechtsträger im Sinne des Abs. 5 im Fall der Abweisung der Revision.“
  * § 47 Abs 3: „Mitbeteiligte haben einen Anspruch auf Aufwandersatz im Fall der Abweisung der Revision.“
  * § 47 Abs 4: „In den Fällen des Art. 133 Abs. 6 Z 2 und 3 und Abs. 8 B-VG haben der Revisionswerber und der Rechtsträger im Sinne des Abs. 5 keinen Anspruch auf Aufwandersatz.“
  * § 47 Abs 5 Satz 1: „Der dem Revisionswerber zu leistende Aufwandersatz ist von jenem Rechtsträger zu tragen, in dessen Namen die Behörde in dem dem Verfahren vor dem Verwaltungsgericht vorangegangenen Verwaltungsverfahren gehandelt hat.“
  * § 47 Abs 5 Satz 2: „Diesem Rechtsträger fließt auch der Aufwandersatz zu, der auf Grund dieses Bundesgesetzes vom Revisionswerber zu leisten ist.“
* **§ 48 VwGG:**
  * § 48 Abs 1 Satz 1: „Der Revisionswerber hat Anspruch auf Ersatz“
  * § 48 Abs 1 Z 1: „der Kommissionsgebühren und der Eingabengebühr gemäß § 24a, die er im Verfahren vor dem Verwaltungsgerichtshof zu entrichten hat, sowie der Barauslagen des Verwaltungsgerichtshofes, für die er aufzukommen hat;“
  * § 48 Abs 1 Z 2: „des Aufwandes, der für ihn mit der Einbringung der Revision durch einen Rechtsanwalt (Steuerberater oder Wirtschaftsprüfer) verbunden war (Schriftsatzaufwand);“
  * § 48 Abs 1 Z 3: „der Reisekosten (Fahrt- und Aufenthaltskosten), die für ihn mit der Wahrnehmung ihrer Parteirechte in Verhandlungen vor dem Verwaltungsgerichtshof verbunden waren;“
  * § 48 Abs 1 Z 4: „des sonstigen Aufwandes, der für ihn mit der Vertretung durch einen Rechtsanwalt (Steuerberater oder Wirtschaftsprüfer) in Verhandlungen vor dem Verwaltungsgerichtshof verbunden war (Verhandlungsaufwand).“
  * § 48 Abs 2 Satz 1: „Die Partei im Sinne des § 21 Abs. 1 Z 2 hat Anspruch auf Ersatz“
  * § 48 Abs 2 Z 1: „des Aufwandes, der für sie mit der Einbringung der Revisionsbeantwortung verbunden war (Schriftsatzaufwand);“
  * § 48 Abs 2 Z 2: „der Reisekosten (Fahrt- und Aufenthaltskosten), die für sie mit der Wahrnehmung ihrer Parteirechte in Verhandlungen vor dem Verwaltungsgerichtshof verbunden waren;“
  * § 48 Abs 2 Z 3: „des sonstigen Aufwandes, der für sie mit der Wahrnehmung seiner Parteirechte in Verhandlungen vor dem Verwaltungsgerichtshof verbunden war (Verhandlungsaufwand).“
  * § 48 Abs 3 Satz 1: „Ein Mitbeteiligter hat Anspruch auf Ersatz“
  * § 48 Abs 3 Z 1: „der Kommissionsgebühren und der Eingabengebühr gemäß § 24a, die er im Verfahren vor dem Verwaltungsgerichtshof zu entrichten hat, sowie der Barauslagen des Verwaltungsgerichtshofes, für die er aufzukommen hat;“
  * § 48 Abs 3 Z 2: „des Aufwandes, der für ihn mit der Einbringung einer Revisionsbeantwortung durch einen Rechtsanwalt (Steuerberater oder Wirtschaftsprüfer) verbunden war (Schriftsatzaufwand);“
  * § 48 Abs 3 Z 3: „der Reisekosten (Fahrt- und Aufenthaltskosten), die für ihn mit der Wahrnehmung seiner Parteirechte in Verhandlungen vor dem Verwaltungsgerichtshof verbunden waren;“
  * § 48 Abs 3 Z 4: „des sonstigen Aufwandes, der für ihn mit der Vertretung durch einen Rechtsanwalt (Steuerberater oder Wirtschaftsprüfer) in Verhandlungen vor dem Verwaltungsgerichtshof verbunden war (Verhandlungsaufwand).“
* **§ 49 VwGG:**
  * § 49 Abs 1: „Als Ersatz für den Schriftsatz- und den Verhandlungsaufwand gemäß § 48 Abs. 1 Z 2 und 4 sowie Abs. 3 Z 2 und 4 sind Pauschalbeträge zu zahlen, deren Höhe vom Bundeskanzler durch Verordnung in einem Ausmaß festzustellen ist, das den durchschnittlichen Kosten der Einbringung eines der im § 48 Abs. 1 Z 2 sowie Abs. 3 Z 2 genannten Schriftsätze bzw. der Vertretung durch einen Rechtsanwalt entspricht.“
  * § 49 Abs 2 Satz 1: „Als Ersatz für den Vorlage-, den Schriftsatz- und den Verhandlungsaufwand gemäß § 48 Abs. 2 Z 1 und 3 sind Pauschalbeträge zu zahlen, deren Ausmaß vom Bundeskanzler durch Verordnung in einem Ausmaß festzustellen ist, das dem durchschnittlichen Aufwand der Behörden für diese Parteihandlungen entspricht.“
  * § 49 Abs 2 Satz 2: „Die Höhe der Pauschalbeträge für den Schriftsatz- und für den Verhandlungsaufwand darf jedoch die Hälfte der Pauschalbeträge nicht übersteigen, die auf Grund des Abs. 1 als Ersatz für den Schriftsatzaufwand gemäß § 48 Abs. 1 Z 2 bzw. für den Verhandlungsaufwand gemäß § 48 Abs. 1 Z 4 festgestellt werden.“
  * § 49 Abs 3 Satz 1: „Fahrtkosten im Inland (§ 48) sind in dem bei Inanspruchnahme der öffentlichen Verkehrsmittel notwendigen Ausmaß zu ersetzen.“
  * § 49 Abs 3 Satz 2: „Bei Eisenbahnen ist die 1., ansonsten die 2. Tarifklasse maßgebend.“
  * § 49 Abs 3 Satz 3: „Der Fahrpreis ist nach den für das betreffende öffentliche Verkehrsmittel jeweils geltenden Tarifen zu vergüten, wobei bestehende allgemeine Tarifermäßigungen zu berücksichtigen sind.“
  * § 49 Abs 4 Satz 1: „Aufenthaltskosten im Sinne des § 48 sind die mit dem Aufenthalt am Sitz des Verwaltungsgerichtshofes notwendig verbundenen zusätzlichen Kosten für Verpflegung und Unterkunft.“
  * § 49 Abs 4 Satz 2: „Als Ersatz dieser Kosten sind Pauschalbeträge zu zahlen, deren Höhe vom Bundeskanzler durch Verordnung für alle Fälle des § 48 einheitlich in einem Ausmaß festzustellen ist, das der durchschnittlichen Höhe der in Betracht kommenden Kosten entspricht.“
  * § 49 Abs 5 Satz 1: „Hat an einer mündlichen Verhandlung in den Fällen der Abs. 1 und 3 des § 48 im Auftrag der Partei ein Rechtsanwalt (Steuerberater oder Wirtschaftsprüfer) teilgenommen, so sind für die Berechnung der Reisekosten dessen Verhältnisse, ansonsten die Verhältnisse der Partei maßgebend.“
  * § 49 Abs 5 Satz 2: „Neben den Reisekosten eines Rechtsanwaltes (Steuerberaters oder Wirtschaftsprüfers) sind die Reisekosten der von ihm vertretenen Partei nur zu ersetzen, wenn die Partei an der mündlichen Verhandlung auf Grund einer Ladung des Verwaltungsgerichtshofes teilzunehmen hatte.“
  * § 49 Abs 5 Satz 3: „In den Fällen des § 48 Abs. 2 sind für die Berechnung der Reisekosten die Verhältnisse der Partei im Sinne des § 21 Abs. 1 Z 2, im Fall einer Vertretung gemäß § 23 Abs. 3 jedoch die Verhältnisse des mit der Vertretung betrauten Organs (Bundesministerium, Finanzprokuratur) maßgebend.“
  * § 49 Abs 6 Satz 1: „Sind mehrere Mitbeteiligte vorhanden, so sind jene unter ihnen, denen ein Schriftsatz- oder ein Verhandlungsaufwand, Fahrt- oder Aufenthaltskosten erwachsen sind, hinsichtlich des Ersatzes jeder dieser Arten von Aufwendungen als eine Partei anzusehen.“
  * § 49 Abs 6 Satz 2: „Der dieser Partei zustehende Ersatz für Schriftsatz- und für Verhandlungsaufwand ist an die die Partei bildenden Mitbeteiligten zu gleichen Teilen zu leisten.“
  * § 49 Abs 6 Satz 3: „Der Berechnung der Reisekosten sind die Verhältnisse jenes Mitbeteiligten zugrunde zu legen, der die größte Entfernung zurückzulegen hatte.“
  * § 49 Abs 6 Satz 4: „Der so errechnete Betrag für Reisekostenersatz ist an diesen Mitbeteiligten zu zahlen.“
  * § 49 Abs 6 Satz 5: „Die Zahlung hat gegenüber allen Mitbeteiligten, die auf Reisekostenersatz Anspruch haben, schuldbefreiende Wirkung.“
  * § 49 Abs 6 Satz 6: „Welche Ansprüche diese Mitbeteiligten untereinander haben, richtet sich nach dem Verhältnis jener Beträge zueinander, auf die jeder Mitbeteiligte gemäß Abs. 3 im Fall der Abweisung der Revision Anspruch hätte.“
* **§ 50 VwGG:**
  * § 50: „In Fällen, in denen ein Erkenntnis oder ein Beschluss vom Verwaltungsgerichtshof teilweise aufgehoben wurde, ist die Frage des Anspruches auf Aufwandersatz (§ 47) so zu beurteilen, wie wenn das Erkenntnis bzw. der Beschluss zur Gänze aufgehoben worden wäre.“
* **§ 51 VwGG:**
  * § 51: „In Fällen, in denen die Revision nach der Vorlage an den Verwaltungsgerichtshof oder die außerordentliche Revision nach der Einleitung des Vorverfahrens zurückgewiesen oder zurückgezogen wurde, ist die Frage des Anspruches auf Aufwandersatz (§ 47) so zu beurteilen, wie wenn die Revision abgewiesen worden wäre.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 47 bis § 50 (je 0 Treffer; 0 Treffer heißt nur, dass unter der Norm „VwGG §47“ usw. im RIS (Justiz) nichts verzeichnet ist), § 51 (1 Treffer). Nicht abgefragt: VwGH und VfGH. Die Rechtsprechung des VwGH zum Aufwandersatz ist umfangreich und fehlt hier; zur Gebühr nach § 24a (§ 48 Abs 1 Z 1 und Abs 3 Z 1) siehe `AustrianLawLean.VwGG.Eingabengebuehr`, wo VwGH-Rechtssätze zum Zusprechen der Gebühr gelesen sind (etwa Ra 2021/17/0026: die Gebühr ist allen revisionswerbenden Parteien zuzusprechen). Gelesen und nicht übernommen: RS0050408 (§ 51: aus dem Jahr 1955, spricht von „§§ 51 ff VwGG“ im Zusammenhang mit § 11 AHG und mit Verfahren zur Überprüfung von Bescheiden bei Amtshaftungsansprüchen; der Inhalt passt nicht zum heutigen § 51 (Aufwandersatz bei Zurückweisung oder Zurückziehung), vermutlich eine frühere Fassung des Gesetzes).

## Spannungen

**Wortlautfragen, nicht entschieden:**
* **Rechtsträger oder Partei (§ 47 Abs 2 Z 2, § 48 Abs 2):** § 47 nennt den „Rechtsträger im Sinne des Abs. 5“, § 48 Abs 2 die „Partei im Sinne des § 21 Abs. 1 Z 2“ (im Text zum ersten Teil des Gesetzes). Dass beide dieselbe Seite sind, ist eine Lesart; das Modell führt sie als `Partei.parteiNachParagraph21` und fasst sie zusammen.
* **Rest bei „gleichen Teilen“ (§ 49 Abs 6 Satz 2):** Der Ersatz „ist an die die Partei bildenden Mitbeteiligten zu gleichen Teilen zu leisten“; wie ein nicht teilbarer Betrag in Cent verteilt wird, sagt der Text nicht. Das Modell gibt Quotient und Rest getrennt (`gleicheTeile`).
* **Hälfte der Pauschalbeträge (§ 49 Abs 2 Satz 2):** „darf jedoch die Hälfte der Pauschalbeträge nicht übersteigen“: Das Modell rechnet `2 · b ≤ a` ohne Rundung; die Beträge setzt eine Verordnung.
* **Zurückziehung und Zurückweisung ohne Vorlage (§ 51):** Der Paragraph gilt für die Revision nach der Vorlage und für die außerordentliche Revision nach Einleitung des Vorverfahrens. Für Zurückweisung oder Zurückziehung vorher sagt er nichts, und das Modell lässt den Ausgang unverändert (`massgeblicherAusgang`).
* **Gebühren und Behörde (§ 48 Abs 2):** Der Anspruch der Partei nach § 21 Abs 1 Z 2 umfasst die Kosten der Z 1 bis Z 3, aber keine Gebühren und Barauslagen; das Modell zieht daraus keinen Schluss darauf, ob sie solche überhaupt haben kann.

## Befunde

* **Wer hat Anspruch (`anspruch_faelle`):** Der Revisionswerber bei Aufhebung und Entscheidung in der Sache, der Rechtsträger und die Mitbeteiligten bei Abweisung; in den Fällen des Art 133 Abs 6 Z 2 und 3 und Abs 8 B-VG haben Revisionswerber und Rechtsträger keinen Anspruch, die Mitbeteiligten schon (`anspruch_art133_nur_revisionswerber_und_traeger`).
* **Gleichstellung (`massgeblicherAusgang_faelle`):** Eine teilweise Aufhebung gilt als Aufhebung; eine Zurückweisung oder Zurückziehung nach der Vorlage (oder bei außerordentlicher Revision nach Einleitung des Vorverfahrens) gilt als Abweisung; vorher bleibt der Ausgang unverändert (`anspruchNach47bis51_faelle`).
* **Ersatzfähige Kosten (`ersatzfaehig_faelle`):** Gebühren und Barauslagen nur für Revisionswerber und Mitbeteiligte, nicht für die Partei nach § 21 Abs 1 Z 2; Schriftsatz- und Verhandlungsaufwand für Revisionswerber und Mitbeteiligte nur bei Vertretung durch Rechtsanwalt, Steuerberater oder Wirtschaftsprüfer, für die Partei nach § 21 ohne diese Bedingung; Reisekosten für alle.
* **Pauschalen für Behörden (`pauschaleBehoerdeZulaessig_grenzen`):** Höchstens die Hälfte.
* **Fahrtkosten (`tarifklasse_faelle`, `fahrkostenErsatz_faelle`):** Bei der Eisenbahn 1., sonst 2. Klasse; Ermäßigungen werden abgezogen und führen nie unter null.
* **Aufenthaltskosten (`aufenthaltskostenErsatz_faelle`):** Pauschale, wenn der Aufenthalt am Sitz notwendig ist; keine, wenn er es nicht ist; offen, wenn die Notwendigkeit offen ist.
* **Maßgebende Verhältnisse (`massgebendeVerhaeltnisse_faelle`, `parteiReisekostenNebenAnwalt_faelle`):** Beim Rechtsanwalt dessen Verhältnisse, sonst die der Partei; bei der Partei nach § 21 bei Vertretung nach § 23 Abs 3 die des betrauten Organs; neben dem Anwalt die Partei nur bei Ladung.
* **Mehrere Mitbeteiligte (`gleicheTeile_grenzen`, `weitesteEntfernung_faelle`, `innenanteil_faelle`):** Gleiche Teile, Reisekosten nach der größten Entfernung, Innenverhältnis nach den Beträgen, die jeder nach Abs 3 im Fall der Abweisung beanspruchen könnte.

**Annahmen:**
* Beträge sind ganze Cent; die Höhe der Pauschalen setzt der Bundeskanzler per Verordnung fest (§ 49 Abs 1, Abs 2 Satz 1, Abs 4 Satz 2), das ist die VwGH-Aufwandersatzverordnung 2014 (im RIS Bundesrecht konsolidiert); die Beträge sind dort nachzulesen und im Modell Eingabe, nie Konstante.
* Ob ein Schriftsatz „durch einen Rechtsanwalt (Steuerberater oder Wirtschaftsprüfer)“ eingebracht wurde, ist eine Tatsache (Eingabe der Kostenregel).
* Die Art 133 Abs 6 Z 2 und 3 und Abs 8 B-VG sind als Tatsache der Fallgruppe Eingabe der Anspruchsregel; ihre Voraussetzungen stehen im B-VG (Modul zur Gerichtsbarkeit des B-VG).
* § 49 Abs 3 Satz 1: Die Fahrt liegt im Inland, und der Tarifpreis ist der des notwendigen Ausmaßes; weder ‚Inland‘ noch ‚notwendig‘ ist Eingabe (`fahrkostenErsatz` rechnet jede Fahrt).
* § 47 Abs 5: Wer Rechtsträger ist (der, in dessen Namen die Behörde im Verwaltungsverfahren gehandelt hat), ist eine Tatsache; die Zuweisung des Aufwandersatzes an ihn, auch des vom Revisionswerber zu leistenden, ist hier nur zitiert.

## Mutationstest

`tools/mutiere.py` (16. Dezember 2026, dieses Modul): 82 Mutanten, 73 gültig, 73 getötet, 0 überlebt, 9 ungültig (Fehler in einer Definition).
* Sätze ohne brechenden Mutanten: keiner. Definitionen ohne Killer: keine.

## Nicht modelliert

* @nicht-modelliert p47/abs1: Rahmennorm (Anspruch auf Aufwandersatz „nach Maßgabe der §§ 47 bis 59“): Der Anspruch selbst steht in Abs 2 bis 4; die §§ 52 bis 59 (Paket 3, in diesem Modul nicht gelesen) ergänzen ihn
* @nicht-modelliert p47/abs5/satz1: Zuordnung des Aufwandersatzes an den Rechtsträger, in dessen Namen die Behörde gehandelt hat; die Feststellung des Rechtsträgers ist eine Tatfrage ohne Rechenregel
* @nicht-modelliert p47/abs5/satz2: Zuweisung des vom Revisionswerber zu leistenden Aufwandersatzes an denselben Rechtsträger: Zahlungszuordnung ohne Betrag, Frist oder Voraussetzung
* @nicht-modelliert p49/abs1: Verordnungsermächtigung für die Pauschalbeträge (Höhe durch Verordnung des Bundeskanzlers, VwGH-Aufwandersatzverordnung 2014, „durchschnittlichen Kosten“): Betrag ist Eingabe, nicht im Gesetz festgelegt
* @nicht-modelliert p49/abs2/satz1: Verordnungsermächtigung für die Pauschalbeträge der Behörden („durchschnittlichen Aufwand der Behörden“; VwGH-Aufwandersatzverordnung 2014): Betrag ist Eingabe; die Grenze der Hälfte steht in `pauschaleBehoerdeZulaessig`
* @nicht-modelliert p49/abs6/satz1: Fiktion (mehrere Mitbeteiligte gelten für jede Art von Aufwendungen als eine Partei); sie wirkt über die Sätze 2 bis 6, die modelliert sind
* § 49 Abs 3 Satz 1: ‚Inland‘ und das notwendige Ausmaß sind Annahmen der Fahrtkostenregel (siehe Annahmen), nur die Tarifklasse und die Ermäßigung sind gerechnet
* @nicht-modelliert p49/abs6/satz4: Die Zahlung des errechneten Betrags an den Mitbeteiligten mit der größten Entfernung ist nicht gerechnet (`weitesteEntfernung` gibt nur Kilometer)
* @nicht-modelliert p49/abs6/satz5: Schuldbefreiende Wirkung der Zahlung gegenüber allen Mitbeteiligten: Rechtsfolge der Zahlung ohne Betrag und Frist

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 47 bis 51 VwGG (Anspruch auf Aufwandersatz, ersatzfähige Kosten, Pauschalen, Fahrtkosten, mehrere Mitbeteiligte, Teilaufhebung, Zurückweisung und Zurückziehung) | `anspruch_faelle`, `anspruch_art133_nur_revisionswerber_und_traeger`, `massgeblicherAusgang_faelle`, `ersatzfaehig_faelle`, `pauschaleBehoerdeZulaessig_grenzen`, `gleicheTeile_grenzen`

namespace AustrianLawLean.VwGG.Aufwandersatz

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## §§ 47, 50 und 51 VwGG: Anspruch auf Aufwandersatz -/

/-- Die Parteien, die einen Anspruch haben können. -/
inductive Partei where
  /-- Der Revisionswerber. -/
  | revisionswerber
  /-- Die Partei im Sinn des § 21 Abs 1 Z 2 (im Text zum ersten Teil des Gesetzes), gelesen als der Rechtsträger nach § 47 Abs 5. -/
  | parteiNachParagraph21
  /-- Ein Mitbeteiligter. -/
  | mitbeteiligter
  deriving DecidableEq, Repr

/-- Der Ausgang des Verfahrens, soweit der Aufwandersatz an ihn anknüpft. -/
inductive Ausgang where
  /-- Die Revision wird abgewiesen. -/
  | abweisung
  /-- Das angefochtene Erkenntnis oder der angefochtene Beschluss wird zur Gänze aufgehoben. -/
  | aufhebung
  /-- Es wird teilweise aufgehoben. -/
  | teilaufhebung
  /-- Der Verwaltungsgerichtshof entscheidet in der Sache selbst. -/
  | sachentscheidung
  /-- Die Revision wird zurückgewiesen. -/
  | zurueckweisung
  /-- Die Revision wird zurückgezogen. -/
  | zurueckziehung
  /-- Jeder andere Ausgang (etwa Einstellung). -/
  | sonstige
  deriving DecidableEq, Repr

/-- § 50 und § 51 VwGG: Eine teilweise Aufhebung wird für den Anspruch wie eine gänzliche Aufhebung beurteilt (§ 50). Ist die Revision nach der Vorlage an den Verwaltungsgerichtshof oder die außerordentliche Revision
    nach der Einleitung des Vorverfahrens zurückgewiesen oder zurückgezogen worden, wird beurteilt, als wäre sie abgewiesen worden (§ 51). Sonst bleibt der Ausgang unverändert (die Paragraphen sagen nichts).
    @key p50/t1
    @key p51/t1 -/
def massgeblicherAusgang (a : Ausgang) (nachVorlage aoRevision vorverfahrenEingeleitet : Bool) : Ausgang :=
  match a with
  | .teilaufhebung => .aufhebung
  | .zurueckweisung => if (!aoRevision && nachVorlage) || (aoRevision && vorverfahrenEingeleitet) then .abweisung else .zurueckweisung
  | .zurueckziehung => if (!aoRevision && nachVorlage) || (aoRevision && vorverfahrenEingeleitet) then .abweisung else .zurueckziehung
  | .abweisung => .abweisung
  | .aufhebung => .aufhebung
  | .sachentscheidung => .sachentscheidung
  | .sonstige => .sonstige

/-- **Satz (alle Ausgänge, Grenzfälle beidseitig):** Teilaufhebung als Aufhebung; Zurückweisung und Zurückziehung nach der Vorlage oder nach Einleitung des Vorverfahrens bei der außerordentlichen Revision als Abweisung; vorher unverändert;
    die übrigen Ausgänge unverändert. -/
theorem massgeblicherAusgang_faelle :
    massgeblicherAusgang .teilaufhebung false false false = .aufhebung ∧
    massgeblicherAusgang .zurueckweisung true false false = .abweisung ∧ massgeblicherAusgang .zurueckziehung true false false = .abweisung ∧
    massgeblicherAusgang .zurueckweisung false true true = .abweisung ∧ massgeblicherAusgang .zurueckweisung false true false = .zurueckweisung ∧
    massgeblicherAusgang .zurueckziehung false false true = .zurueckziehung ∧ massgeblicherAusgang .zurueckweisung false false false = .zurueckweisung ∧
    massgeblicherAusgang .zurueckziehung false true true = .abweisung ∧ massgeblicherAusgang .zurueckziehung false true false = .zurueckziehung ∧
    massgeblicherAusgang .zurueckweisung false false true = .zurueckweisung ∧
    massgeblicherAusgang .zurueckweisung true true false = .zurueckweisung ∧ massgeblicherAusgang .zurueckziehung true true false = .zurueckziehung ∧
    massgeblicherAusgang .abweisung false false false = .abweisung ∧ massgeblicherAusgang .aufhebung false false false = .aufhebung ∧
    massgeblicherAusgang .sachentscheidung false false false = .sachentscheidung ∧ massgeblicherAusgang .sonstige false false false = .sonstige := by
  decide

/-- Ob ein Anspruch besteht. -/
inductive Anspruch where
  /-- Der Anspruch besteht. -/
  | besteht
  /-- Ausgeschlossen nach Abs 4 (Art 133 Abs 6 Z 2 und 3, Abs 8 B-VG). -/
  | ausgeschlossen
  /-- Abs 2 und 3 begründen für diesen Ausgang keinen Anspruch (kein ausdrücklicher Ausschluss). -/
  | nichtBegruendet
  deriving DecidableEq, Repr

/-- § 47 Abs 2 Satz 1, Z 1 und Z 2, Abs 3 und Abs 4 VwGG: Anspruch hat der Revisionswerber bei Aufhebung oder Entscheidung in der Sache selbst (Z 1), der Rechtsträger bei Abweisung (Z 2), der Mitbeteiligte bei Abweisung (Abs 3);
    in den Fällen des Art 133 Abs 6 Z 2 und 3 und Abs 8 B-VG haben Revisionswerber und Rechtsträger keinen Anspruch (Abs 4), die Mitbeteiligten sind davon nicht betroffen.
    @key p47/abs2/satz1
    @key p47/abs2/z1
    @key p47/abs2/z2
    @key p47/abs3
    @key p47/abs4 -/
def anspruch (p : Partei) (a : Ausgang) (art133Abs6Z2Z3Oder8 : Bool) : Anspruch :=
  match p with
  | .revisionswerber =>
    if art133Abs6Z2Z3Oder8 then .ausgeschlossen
    else (match a with
      | .aufhebung => .besteht
      | .sachentscheidung => .besteht
      | _ => .nichtBegruendet)
  | .parteiNachParagraph21 =>
    if art133Abs6Z2Z3Oder8 then .ausgeschlossen
    else (match a with
      | .abweisung => .besteht
      | _ => .nichtBegruendet)
  | .mitbeteiligter =>
    (match a with
     | .abweisung => .besteht
     | _ => .nichtBegruendet)

/-- **Satz (alle Ausgänge):** Jede Partei mit Ausgang, mit dem sie Anspruch hat, und mit einem, mit dem nicht. -/
theorem anspruch_faelle :
    anspruch .revisionswerber .aufhebung false = .besteht ∧ anspruch .revisionswerber .sachentscheidung false = .besteht ∧
    anspruch .revisionswerber .abweisung false = .nichtBegruendet ∧ anspruch .parteiNachParagraph21 .abweisung false = .besteht ∧
    anspruch .parteiNachParagraph21 .aufhebung false = .nichtBegruendet ∧ anspruch .mitbeteiligter .abweisung false = .besteht ∧
    anspruch .mitbeteiligter .aufhebung false = .nichtBegruendet ∧ anspruch .revisionswerber .sonstige false = .nichtBegruendet := by
  decide

/-- **Satz (Abs 4):** In den Fällen des Art 133 Abs 6 Z 2 und 3 und Abs 8 B-VG hat weder der Revisionswerber noch der Rechtsträger einen Anspruch, gleich welcher Ausgang; der Mitbeteiligte bleibt unberührt. -/
theorem anspruch_art133_nur_revisionswerber_und_traeger (a : Ausgang) :
    anspruch .revisionswerber a true = .ausgeschlossen ∧ anspruch .parteiNachParagraph21 a true = .ausgeschlossen ∧
    anspruch .mitbeteiligter a true = anspruch .mitbeteiligter a false := by
  cases a <;> decide

/-- Der Anspruch mit den Gleichstellungen der §§ 50 und 51: Er richtet sich nach dem maßgeblichen Ausgang. -/
def anspruchNach47bis51 (p : Partei) (a : Ausgang) (nachVorlage aoRevision vorverfahrenEingeleitet art133Abs6Z2Z3Oder8 : Bool) : Anspruch :=
  anspruch p (massgeblicherAusgang a nachVorlage aoRevision vorverfahrenEingeleitet) art133Abs6Z2Z3Oder8

/-- **Satz (Beispiele):** Bei Teilaufhebung hat der Revisionswerber Anspruch; wird die Revision nach der Vorlage zurückgezogen, haben Rechtsträger und Mitbeteiligte Anspruch; vor der Vorlage nicht. -/
theorem anspruchNach47bis51_faelle :
    anspruchNach47bis51 .revisionswerber .teilaufhebung false false false false = .besteht ∧
    anspruchNach47bis51 .parteiNachParagraph21 .zurueckziehung true false false false = .besteht ∧
    anspruchNach47bis51 .mitbeteiligter .zurueckweisung true false false false = .besteht ∧
    anspruchNach47bis51 .mitbeteiligter .zurueckziehung false false false false = .nichtBegruendet ∧
    anspruchNach47bis51 .mitbeteiligter .zurueckweisung false true true false = .besteht ∧
    anspruchNach47bis51 .mitbeteiligter .zurueckweisung false true false false = .nichtBegruendet ∧
    anspruchNach47bis51 .mitbeteiligter .zurueckweisung false false true false = .nichtBegruendet ∧
    anspruchNach47bis51 .mitbeteiligter .zurueckweisung true true false false = .nichtBegruendet := by
  decide

/-! ## § 48 VwGG: Ersatzfähige Kosten -/

/-- Die Arten von Aufwendungen des § 48. -/
inductive Kostenart where
  /-- Kommissionsgebühren, Eingabengebühr nach § 24a und Barauslagen. -/
  | gebuehrenUndBarauslagen
  /-- Schriftsatzaufwand. -/
  | schriftsatzaufwand
  /-- Reisekosten (Fahrt- und Aufenthaltskosten) für Verhandlungen. -/
  | reisekosten
  /-- Verhandlungsaufwand. -/
  | verhandlungsaufwand
  deriving DecidableEq, Repr

/-- § 48 Abs 1 Satz 1, Z 1 bis Z 4, Abs 2 Satz 1, Z 1 bis Z 3 und Abs 3 Satz 1, Z 1 bis Z 4 VwGG: Der Revisionswerber und der Mitbeteiligte haben Anspruch auf Gebühren und Barauslagen, auf den Schriftsatzaufwand bei Einbringung durch einen
    Rechtsanwalt (Steuerberater oder Wirtschaftsprüfer), auf Reisekosten und auf den Verhandlungsaufwand bei Vertretung durch einen solchen; die Partei im Sinn des § 21 Abs 1 Z 2 auf Schriftsatzaufwand der Revisionsbeantwortung, Reisekosten und
    Verhandlungsaufwand, jeweils ohne diese Bedingung und ohne Gebühren. Wahr: Diese Art von Aufwand ist ersatzfähig (vorbehaltlich des Anspruchs nach § 47).
    @key p48/abs1/satz1
    @key p48/abs1/z1
    @key p48/abs1/z2
    @key p48/abs1/z3
    @key p48/abs1/z4
    @key p48/abs2/satz1
    @key p48/abs2/z1
    @key p48/abs2/z2
    @key p48/abs2/z3
    @key p48/abs3/satz1
    @key p48/abs3/z1
    @key p48/abs3/z2
    @key p48/abs3/z3
    @key p48/abs3/z4 -/
def ersatzfaehig (p : Partei) (k : Kostenart) (durchBerufsvertreter : Bool) : Bool :=
  match p, k with
  | .parteiNachParagraph21, .gebuehrenUndBarauslagen => false
  | .parteiNachParagraph21, .schriftsatzaufwand => true
  | .parteiNachParagraph21, .reisekosten => true
  | .parteiNachParagraph21, .verhandlungsaufwand => true
  | _, .gebuehrenUndBarauslagen => true
  | _, .schriftsatzaufwand => durchBerufsvertreter
  | _, .reisekosten => true
  | _, .verhandlungsaufwand => durchBerufsvertreter

/-- **Satz (alle Ausgänge):** Gebühren nur für Revisionswerber und Mitbeteiligten; Schriftsatz- und Verhandlungsaufwand dort nur durch Berufsvertreter, bei der Partei nach § 21 immer; Reisekosten für alle. -/
theorem ersatzfaehig_faelle :
    ersatzfaehig .revisionswerber .gebuehrenUndBarauslagen false = true ∧ ersatzfaehig .mitbeteiligter .gebuehrenUndBarauslagen false = true ∧
    ersatzfaehig .parteiNachParagraph21 .gebuehrenUndBarauslagen true = false ∧
    ersatzfaehig .revisionswerber .schriftsatzaufwand true = true ∧ ersatzfaehig .revisionswerber .schriftsatzaufwand false = false ∧
    ersatzfaehig .mitbeteiligter .verhandlungsaufwand true = true ∧ ersatzfaehig .mitbeteiligter .verhandlungsaufwand false = false ∧
    ersatzfaehig .parteiNachParagraph21 .schriftsatzaufwand false = true ∧ ersatzfaehig .parteiNachParagraph21 .verhandlungsaufwand false = true ∧
    ersatzfaehig .revisionswerber .reisekosten false = true ∧ ersatzfaehig .parteiNachParagraph21 .reisekosten false = true ∧
    ersatzfaehig .mitbeteiligter .reisekosten false = true := by
  decide

/-! ## § 49 VwGG: Pauschalen, Fahrtkosten und mehrere Mitbeteiligte -/

/-- § 49 Abs 2 Satz 2 VwGG: Die Höhe der Pauschalbeträge für den Schriftsatz- und den Verhandlungsaufwand der Behörden darf die Hälfte der Pauschalbeträge nicht übersteigen, die nach Abs 1 für den Schriftsatzaufwand des
    Revisionswerbers (§ 48 Abs 1 Z 2) bzw. den Verhandlungsaufwand (§ 48 Abs 1 Z 4) festgestellt werden (Beträge in Cent, Eingaben).
    @key p49/abs2/satz2 -/
def pauschaleBehoerdeZulaessig (behoerdenpauschale revisionswerberpauschale : Nat) : Bool := decide (2 * behoerdenpauschale ≤ revisionswerberpauschale)

/-- **Satz (Grenzfälle, beidseitig):** Genau die Hälfte zulässig, ein Cent mehr nicht. -/
theorem pauschaleBehoerdeZulaessig_grenzen :
    pauschaleBehoerdeZulaessig 500 1000 = true ∧ pauschaleBehoerdeZulaessig 501 1000 = false ∧ pauschaleBehoerdeZulaessig 0 0 = true := by
  decide

/-- Die Verkehrsmittel des Abs 3. -/
inductive Verkehrsmittel where
  /-- Eisenbahn. -/
  | eisenbahn
  /-- Jedes andere öffentliche Verkehrsmittel. -/
  | anderes
  deriving DecidableEq, Repr

/-- Die Tarifklasse. -/
inductive Tarifklasse where
  /-- Die 1. Tarifklasse. -/
  | erste
  /-- Die 2. Tarifklasse. -/
  | zweite
  deriving DecidableEq, Repr

/-- § 49 Abs 3 Satz 1 und 2 VwGG: Fahrtkosten im Inland sind in dem bei Inanspruchnahme der öffentlichen Verkehrsmittel notwendigen Ausmaß zu ersetzen; bei Eisenbahnen ist die 1., ansonsten die 2. Tarifklasse maßgebend.
    @key p49/abs3/satz1
    @key p49/abs3/satz2 -/
def tarifklasse : Verkehrsmittel → Tarifklasse
  | .eisenbahn => .erste
  | .anderes => .zweite

/-- **Satz (beidseitig).** -/
theorem tarifklasse_faelle : tarifklasse .eisenbahn = .erste ∧ tarifklasse .anderes = .zweite := by decide

/-- § 49 Abs 3 Satz 3 VwGG: Der Fahrpreis ist nach den geltenden Tarifen zu vergüten, wobei bestehende allgemeine Tarifermäßigungen zu berücksichtigen sind (Beträge in Cent). Die Ermäßigung mindert den Ersatz höchstens auf null.
    **Annahme** (§ 49 Abs 3 Satz 1): Die Fahrt liegt im Inland und `tarifpreis` ist der des notwendigen Ausmaßes; beides prüft die Funktion nicht.
    @key p49/abs3/satz3 -/
def fahrkostenErsatz (tarifpreis ermaessigung : Nat) : Nat := tarifpreis - ermaessigung

/-- **Satz (Grenzfälle, beidseitig):** Ohne Ermäßigung der Tarif; mit Ermäßigung abgezogen; eine Ermäßigung über dem Tarif ergibt null. -/
theorem fahrkostenErsatz_faelle :
    fahrkostenErsatz 1000 0 = 1000 ∧ fahrkostenErsatz 1000 250 = 750 ∧ fahrkostenErsatz 1000 1000 = 0 ∧ fahrkostenErsatz 1000 1500 = 0 := by
  decide

/-- § 49 Abs 4 Satz 1 und 2 VwGG: Aufenthaltskosten sind die mit dem Aufenthalt am Sitz des Verwaltungsgerichtshofes notwendig verbundenen zusätzlichen Kosten für Verpflegung und Unterkunft; als Ersatz sind einheitlich Pauschalbeträge zu zahlen
    (`pauschale`, Cent, Eingabe). `some pauschale`: der Aufenthalt war notwendig; `some 0`: er war es nicht; `none`: offen.
    @key p49/abs4/satz1
    @key p49/abs4/satz2 -/
def aufenthaltskostenErsatz (notwendigerAufenthaltAmSitz : Wertung) (pauschale : Nat) : Option Nat :=
  match notwendigerAufenthaltAmSitz with
  | .ja => some pauschale
  | .nein => some 0
  | .offen => none

/-- **Satz (alle Ausgänge).** -/
theorem aufenthaltskostenErsatz_faelle :
    aufenthaltskostenErsatz .ja 4000 = some 4000 ∧ aufenthaltskostenErsatz .nein 4000 = some 0 ∧ aufenthaltskostenErsatz .offen 4000 = none := by
  decide

/-- Wessen Verhältnisse für die Reisekosten maßgebend sind. -/
inductive Verhaeltnisse where
  /-- Die des Rechtsanwalts (Steuerberaters, Wirtschaftsprüfers). -/
  | berufsvertreter
  /-- Die der Partei. -/
  | partei
  /-- Die des mit der Vertretung nach § 23 Abs 3 betrauten Organs (Bundesministerium, Finanzprokuratur). -/
  | betrautesOrgan
  deriving DecidableEq, Repr

/-- § 49 Abs 5 Satz 1 und 3 VwGG: Nahm an der Verhandlung im Auftrag der Partei (Fälle des § 48 Abs 1 und 3) ein Rechtsanwalt (Steuerberater oder Wirtschaftsprüfer) teil, sind für die Reisekosten dessen Verhältnisse maßgebend, sonst die der Partei;
    in den Fällen des § 48 Abs 2 die der Partei nach § 21 Abs 1 Z 2, bei Vertretung nach § 23 Abs 3 die des betrauten Organs.
    @key p49/abs5/satz1
    @key p49/abs5/satz3 -/
def massgebendeVerhaeltnisse (p : Partei) (berufsvertreterNahmTeil vertretungNach23Abs3 : Bool) : Verhaeltnisse :=
  match p with
  | .parteiNachParagraph21 => if vertretungNach23Abs3 then .betrautesOrgan else .partei
  | _ => if berufsvertreterNahmTeil then .berufsvertreter else .partei

/-- **Satz (alle Ausgänge).** -/
theorem massgebendeVerhaeltnisse_faelle :
    massgebendeVerhaeltnisse .revisionswerber true false = .berufsvertreter ∧ massgebendeVerhaeltnisse .revisionswerber false false = .partei ∧
    massgebendeVerhaeltnisse .mitbeteiligter true true = .berufsvertreter ∧ massgebendeVerhaeltnisse .parteiNachParagraph21 false true = .betrautesOrgan ∧
    massgebendeVerhaeltnisse .parteiNachParagraph21 true false = .partei := by
  decide

/-- § 49 Abs 5 Satz 2 VwGG: Neben den Reisekosten eines Rechtsanwalts (Steuerberaters, Wirtschaftsprüfers) sind die Reisekosten der von ihm vertretenen Partei nur zu ersetzen, wenn die Partei an der Verhandlung auf Grund einer Ladung des
    Verwaltungsgerichtshofes teilzunehmen hatte. Wahr: Die Partei-Reisekosten sind (neben dem Berufsvertreter) zu ersetzen.
    @key p49/abs5/satz2 -/
def parteiReisekostenNebenAnwalt (aufGrundLadungTeilnahmepflicht : Bool) : Bool := aufGrundLadungTeilnahmepflicht

/-- **Satz (beidseitig).** -/
theorem parteiReisekostenNebenAnwalt_faelle : parteiReisekostenNebenAnwalt true = true ∧ parteiReisekostenNebenAnwalt false = false := by decide

/-- § 49 Abs 6 Satz 2 VwGG: Der der Partei zustehende Ersatz für Schriftsatz- und für Verhandlungsaufwand ist an die die Partei bildenden Mitbeteiligten zu gleichen Teilen zu leisten. Gibt Quotient und Rest (in Cent) getrennt (siehe Spannungen);
    ohne Mitbeteiligte (`n = 0`) ist nichts zu teilen (`none`).
    @key p49/abs6/satz2 -/
def gleicheTeile (betrag n : Nat) : Option (Nat × Nat) :=
  if n = 0 then none else some (betrag / n, betrag % n)

/-- **Satz (Grenzfälle, beidseitig):** Glatte Teilung, Teilung mit Rest, kein Mitbeteiligter. -/
theorem gleicheTeile_grenzen :
    gleicheTeile 900 3 = some (300, 0) ∧ gleicheTeile 1000 3 = some (333, 1) ∧ gleicheTeile 100 0 = none := by
  decide

/-- § 49 Abs 6 Satz 3 und 4 VwGG: Der Berechnung der Reisekosten sind die Verhältnisse jenes Mitbeteiligten zugrunde zu legen, der die größte Entfernung zurückzulegen hatte; der errechnete Betrag ist an diesen zu zahlen (Zahlung nicht modelliert). Gibt die größte Entfernung
    (in Kilometern), `none` ohne Mitbeteiligte.
    @key p49/abs6/satz3 -/
def weitesteEntfernung (entfernungen : List Nat) : Option Nat :=
  entfernungen.foldl (fun acc e => some (match acc with
    | none => e
    | some a => max a e)) none

/-- **Satz (alle Ausgänge):** Die größte Entfernung; ohne Mitbeteiligte keine. -/
theorem weitesteEntfernung_faelle :
    weitesteEntfernung [120, 340, 80] = some 340 ∧ weitesteEntfernung [50] = some 50 ∧ weitesteEntfernung [] = none := by
  decide

/-- § 49 Abs 6 Satz 6 VwGG: Die Ansprüche der Mitbeteiligten untereinander richten sich nach dem Verhältnis jener Beträge, auf die jeder nach Abs 3 im Fall der Abweisung Anspruch hätte. Gibt den Anteil an einer Zahlung in Cent (ganzzahlig, abgerundet);
    ohne Beträge (Summe 0) ist nichts zu verteilen (`none`).
    @key p49/abs6/satz6 -/
def innenanteil (zahlung eigenerBetrag summeAllerBetraege : Nat) : Option Nat :=
  if summeAllerBetraege = 0 then none else some (zahlung * eigenerBetrag / summeAllerBetraege)

/-- **Satz (Grenzfälle):** Gleiche Beträge halbieren, ungleiche im Verhältnis, keine Beträge nichts. -/
theorem innenanteil_faelle :
    innenanteil 1000 100 200 = some 500 ∧ innenanteil 1000 50 200 = some 250 ∧ innenanteil 1000 0 0 = none := by
  decide

end AustrianLawLean.VwGG.Aufwandersatz

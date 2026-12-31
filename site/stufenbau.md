# Stufenbau der Rechtsordnung

[← Alle Entscheidungsbäume](diagramme.md)

Nicht jede Rechtsvorschrift ist gleich viel wert. Eine Verordnung ändert ein Gesetz grundsätzlich nicht, ein einfaches Gesetz ändert keine Verfassungsbestimmung,
und ein Bescheid steht unter beiden. Diese Ordnung heißt **Stufenbau der Rechtsordnung**. Die Bilder zeigen, wer über wem
steht, wer bei einem Widerspruch gewinnt und was gilt, solange eine rangwidrige Norm noch nicht aufgehoben ist. Der OGH beschreibt sie so (OGH 5 Ob 736/82,
Rechtssatz RS0008916): Aus dem Umstand, dass die Rechtsordnung „verschiedener Formen des Rechts, wie Verfassungsgesetze, Gesetze, Verordnungen“ kennt,
ergebe sich „ein Stufenbau der Rechtserzeugung (Rang der Rechtsquellen), der zur Folge hat, daß Normen höherer Stufe wohl solcher niedrigerer
Rechtsform aufheben können, nicht aber von diesen aufgehoben werden können“.

## Das Bild

<!-- SVG:stufenbau|Diagramm des Stufenbaus: Unionsrecht links in einem gestrichelten Rahmen (Primärrecht über Sekundärrecht), rechts das österreichische Recht von den Baugesetzen über Bundesverfassungsrecht, Landesverfassungsrecht, Bundes- und Landesgesetz, Bundes- und Landesverordnung bis zum Einzelakt; ein gestrichelter Pfeil für den Anwendungsvorrang vom Unionsrecht zum österreichischen Recht; punktierte Linien zwischen Bundes- und Landesgesetz und zwischen Bundes- und Landesverordnung; daneben ein eigener gestrichelter Rahmen „Verwaltungsintern, ohne Rang“ mit den Erlässen und Richtlinien, von dem nur punktierte Linien ohne Pfeilspitze ausgehen -->

So ist das Bild zu lesen:

* Ein **Pfeil** von A nach B heißt: A steht **unmittelbar über** B. Gezeichnet sind nur diese unmittelbaren Beziehungen (im Modul `AustrianLawLean.Grundlagen.Stufenbau.direkt`); wer über wem steht,
  ergibt sich, indem man den Pfeilen folgt (die Rangordnung `AustrianLawLean.Grundlagen.Stufenbau.hoeherB` ist der Abschluss). Die **Höhe im Bild ist keine Rangangabe**, nur die Pfeile zählen.
* An jedem Pfeil steht der **Beleg** aus dem Dateikopf des Moduls (Artikel des B-VG, wo nichts anderes steht). „Lesart“ heißt: Der Wortlaut sagt es nicht
  ausdrücklich, das Modell liest es so (siehe unten).
* Die **grauen punktierten Linien** ohne Pfeilspitze verbinden Stufen, die im Modell **unvergleichbar** sind: Bundes- und Landesgesetz stehen nebeneinander, keines
  über dem anderen, ebenso Bundes- und Landesverordnung. Es gibt weitere unvergleichbare Paare (etwa Landesverfassungsrecht und Bundesgesetz); gezeichnet sind die zwei,
  die das Modul ausdrücklich nennt.
* Der **gestrichelte blaue Pfeil** ist der Anwendungsvorrang des Unionsrechts. Er geht von einem Rahmen zum anderen und gilt für jede nationale Stufe, nicht nur
  für die, an der er endet.
* Der **braune gestrichelte Rahmen** enthält die Erlässe und Richtlinien der Verwaltung. Sie haben **keinen Rang**: Von dort gehen nur punktierte Linien ohne
  Pfeilspitze aus (siehe [Erlässe und Richtlinien](#erlasse-und-richtlinien-der-verwaltung-ohne-rang)).
* Die **Farben** zeigen die Ebene (Unionsrecht blau, Verfassung violett, Gesetz grün, Verordnung gelb, Einzelakt orange); sie sind Gestaltung, keine Aussage.

Das Diagramm wird aus dem Lean-Modell erzeugt (`AustrianLawLean.Grundlagen.Stufenbau.direkt`, Modul [`Grundlagen/StufenbauDiagramm.lean`](AustrianLawLean/Grundlagen/StufenbauDiagramm.lean),
Export wie bei den [Abläufen](diagramme/ablaeufe.html)). Bewiesen ist, dass die Zeichnung zum Modell passt: Es gibt einen Knoten je Stufe, zehn, und einen
für die Erlässe und Richtlinien (`AustrianLawLean.Grundlagen.StufenbauDiagramm.knoten_zahl`), jede unmittelbare Rangbeziehung ist ein Pfeil (`AustrianLawLean.Grundlagen.StufenbauDiagramm.direkt_kante`)
und jeder Rang-Pfeil kommt von einer solchen Beziehung (`AustrianLawLean.Grundlagen.StufenbauDiagramm.rangkante_direkt`, neun Pfeile). Kein Rang-Pfeil verbindet Unionsrecht und nationales Recht
(`AustrianLawLean.Grundlagen.StufenbauDiagramm.direkt_nicht_ueber_die_grenze`); der blaue und der graue Rahmen sind genau die Unionsstufen und die nationalen Stufen, und der gestrichelte Pfeil verbindet sie
in der Richtung, in der das Modell Anwendungsvorrang kennt (`AustrianLawLean.Grundlagen.StufenbauDiagramm.anwendungsvorrang_zwischen_den_gruppen`); die grauen punktierten Linien
verbinden Stufen ohne Rangbeziehung (`AustrianLawLean.Grundlagen.StufenbauDiagramm.unvergleichbar_passt`). Jede Linie an den Erlässen und Richtlinien
ist punktiert und ohne Pfeilspitze (`AustrianLawLean.Grundlagen.StufenbauDiagramm.erlass_linien_ohne_rang`), und im braunen Rahmen steht nur ihr Knoten
(`AustrianLawLean.Grundlagen.StufenbauDiagramm.verwaltungsgruppe_nur_erlass`). Den Text an den Linien prüft kein Satz.

<!-- LEAN:AustrianLawLean/Grundlagen/Stufenbau.lean#direkt -->

<details><summary>DOT-Text (<a href="dot/stufenbau.dot">stufenbau.dot</a>)</summary>

<!-- DOT:stufenbau -->

</details>

## Die Stufen in Alltagssprache

Zehn Stufen (`AustrianLawLean.Grundlagen.Stufenbau.Stufe`). Der Wortlaut steht im Dateikopf des Moduls; hier die wichtigsten Belege.

| Stufe | Was das ist | Beleg im Modul |
|---|---|---|
| **Baugesetze** | Die Grundprinzipien der Bundesverfassung. Mit Bauplänen oder Bauordnungen hat das nichts zu tun. | Art 44 Abs 3 B-VG: „Jede Gesamtänderung der Bundesverfassung […] ist […] einer Abstimmung des gesamten Bundesvolkes zu unterziehen.“ Der Wortlaut nennt nur die „Gesamtänderung“; dass Baugesetze über dem sonstigen Bundesverfassungsrecht stehen, ist eine **Lesart** (VfGH G 72/88, G 75/92). |
| **Sonstiges Bundesverfassungsrecht** | Verfassungsgesetze und Verfassungsbestimmungen in einfachen Gesetzen. | Art 44 Abs 1 B-VG: Sie können vom Nationalrat „nur in Anwesenheit von mindestens der Hälfte der Mitglieder und mit einer Mehrheit von zwei Dritteln der abgegebenen Stimmen beschlossen werden“ und sind „ausdrücklich zu bezeichnen“. |
| **Landesverfassungsrecht** | Die Verfassung eines Landes, als Landesverfassungsgesetz erlassen. | Art 99 Abs 1 B-VG: Die Landesverfassung „kann, insoweit dadurch die Bundesverfassung nicht berührt wird, durch Landesverfassungsgesetz abgeändert werden“. |
| **Einfaches Bundesgesetz** | Ein Gesetz des Bundes ohne Verfassungsrang. | Art 10 Abs 1 B-VG: „Bundessache ist die Gesetzgebung und die Vollziehung in folgenden Angelegenheiten:“. Das Bundesverfassungsrecht ist der Maßstab (Art 140 Abs 1 B-VG). |
| **Einfaches Landesgesetz** | Ein Gesetz eines Landes ohne Verfassungsrang. | Art 15 Abs 1 B-VG: Soweit eine Angelegenheit nicht ausdrücklich dem Bund übertragen ist, „verbleibt sie im selbständigen Wirkungsbereich der Länder“. Maßstab sind Bundes- und Landesverfassungsrecht (Annahme: Art 140 Abs 1 sagt nur „Verfassungswidrigkeit“). |
| **Bundes- und Landesverordnung** | Eine Regel, die nicht das Parlament, sondern eine Verwaltungsbehörde erlässt, und nur auf Grund der Gesetze. | Art 18 Abs 2 B-VG: „Jede Verwaltungsbehörde kann auf Grund der Gesetze innerhalb ihres Wirkungsbereiches Verordnungen erlassen.“ Art 139 Abs 1 B-VG: Der VfGH erkennt über „Gesetzwidrigkeit von Verordnungen“. Ob eine Landesverordnung auch auf Grund eines Bundesgesetzes ergehen kann, ist nicht modelliert. |
| **Einzelakt** | Bescheid oder Urteil, also eine Entscheidung für einen einzelnen Fall (daher der Name); das Modell fasst beide als eine Stufe zusammen. | Art 18 Abs 1 B-VG: „Die gesamte staatliche Verwaltung darf nur auf Grund der Gesetze ausgeübt werden.“ Dass die Verordnung über dem Einzelakt steht, folgt aus Art 18 Abs 2 zusammen mit Art 139 Abs 6 und Art 89 Abs 2, nicht aus Abs 1 allein. |
| **Unionsprimärrecht** | Die Verträge der Union. | Art 263 AEUV: Klagen wegen „Verletzung der Verträge“ gegen Handlungen der Organe; das Primärrecht ist der Maßstab für das Sekundärrecht. |
| **Unionssekundärrecht** | Verordnungen, Richtlinien und Beschlüsse der Union. | Wie Primärrecht. Österreichs Beitritt: Art I Beitritts-BVG ermächtigte die zuständigen Organe, den Beitrittsvertrag abzuschließen; er sagt nichts über einen Vorrang. |

Zwei Dinge fallen auf. Erstens zeigt der Wortlaut des B-VG die Stufen oft nur über die **Prüfung**: Der VfGH erkennt über die Verfassungswidrigkeit von Gesetzen
(Art 140) und die Gesetzwidrigkeit von Verordnungen (Art 139), also prüft die höhere Stufe die niedrigere. Das Modul kennt zwei Arten, die Ordnung zu verstehen
(Wörter von Merkl und Kelsen, hier nicht als Beleg): den Stufenbau nach der **rechtlichen Bedingtheit** (auf welcher Norm beruht eine Norm?) und nach der **derogatorischen
Kraft** (welche Norm kann welche aufheben?). Die Rangordnung folgt der Derogationskraft, soweit RS0008916 und Art 44 sie stützen, und der Bedingtheit, soweit Art 18,
Art 139 und Art 140 sie stützen. Zweitens ist eine **Verordnung kein Gesetz**: Sie ändert ein Gesetz nicht
(`AustrianLawLean.Grundlagen.Stufenbau.verordnung_aendert_gesetz_nicht`); die einzige im Modell ausgeschriebene Ausnahme ist die vorläufige gesetzändernde Verordnung des Bundespräsidenten
nach Art 18 Abs 3 B-VG (`AustrianLawLean.Grundlagen.Stufenbau.notverordnung_ausnahme`), die nie Verfassungsrecht ändern darf (Art 18 Abs 5).

## Erlässe und Richtlinien der Verwaltung: ohne Rang

Die Einkommensteuerrichtlinien oder ein Erlass eines Ministeriums erklären, wie die Verwaltung ein Gesetz versteht. Sie stehen neben dem Stufenbau, nicht darin: Im Modell haben sie
keine Stufe, verdrängen keine Norm und heben keine auf (`AustrianLawLean.Grundlagen.Auslegungsquellen.auslegung_ohne_rang`,
`AustrianLawLean.Grundlagen.Auslegungsquellen.auslegung_verdraengt_keine_norm`). Maßstab bleibt das Gesetz, Art 18 Abs 1 B-VG: „Die gesamte staatliche Verwaltung darf nur auf Grund der
Gesetze ausgeübt werden.“ Was einzelne Richtlinien des Finanzministeriums sagen, sammelt die Seite [Richtlinien](richtlinien.html).

**Wen sie binden.** Ein Erlass kann eine Weisung an nachgeordnete Organe sein; diese sind „an deren Weisungen gebunden“ (Art 20 Abs 1 B-VG, mit Ausnahmen). Gerichte bindet er nicht: Der
OGH sagt über solche generellen Weisungen, sie binden »zwar die untergeordneten Behörden bzw Verwaltungsorgane; sie stellen jedoch keine für Gerichte verbindliche Rechtsquelle dar«
(RS0109975, Beisatz T1, 9 ObA 96/22s). Der VwGH sagt zu den Einkommensteuerrichtlinien, es handle sich »mangels Kundmachung im Bundesgesetzblatt um keine für den VwGH beachtliche
Rechtsquelle«, und: »Erlässe der Finanzverwaltung begründen keine Rechte und Pflichten der Steuerpflichtigen« (97/15/0005, Rechtssatz). Darum führt im Bild die Linie „bindet
Verwaltungsorgane, nicht Gerichte“ zum Einzelakt: Gemeint ist der Bescheid, nicht das Urteil. Im Modell bindet eine solche Weisung das nachgeordnete Organ, nicht das Gericht
(`AustrianLawLean.Grundlagen.StufenbauDiagramm.erlass_passt_zum_modell`).

**Eine EU-Richtlinie ist etwas ganz anderes.** Nur der Name ist gleich:

| | EU-Richtlinie | Richtlinie eines Ministeriums (etwa EStR) |
|---|---|---|
| **Was sie ist** | Rechtsakt der Union, im Bild Teil des Unionssekundärrechts | Auslegungsbehelf der Verwaltung, im Bild im braunen Rahmen |
| **Wen sie bindet** | Die Mitgliedstaaten, Art 288 Abs 3 AEUV: „Die Richtlinie ist für jeden Mitgliedstaat, an den sie gerichtet wird, hinsichtlich des zu erreichenden Ziels verbindlich […]“ | Höchstens Verwaltungsorgane, soweit sie eine Weisung ist |

**Wann ein Erlass doch eine Verordnung ist.** Es zählt der Inhalt, nicht, an wen er sich der Form nach richtet. VfGH V 95/2021: »Für die Qualität als Verordnung ist nicht der formelle Adressatenkreis, sondern
der Inhalt des Verwaltungsaktes maßgeblich.« Dort hatten Teile zweier Erlässe die Beschäftigungsbewilligungen für Asylwerber enger gefasst als das Gesetz; diese Teile waren Verordnungen und mangels
Kundmachung im Bundesgesetzblatt »gesetzwidrig«. Der VfGH stützte sich auch darauf, dass die Erlässe bekannt waren: Sie hatten »durch die Verbreitung und Anwendung durch Behörden
und in der Gerichtsbarkeit auch ein solches Maß an Publizität erreicht, dass sie Eingang in die Rechtsordnung gefunden haben«. Das Modell prüft diese Publizität nicht. Das Gegenbeispiel ist VfGH V 27/2024, ein Erlass über anstößige Wunschkennzeichen: keine Verordnung, »weil damit insgesamt keine über die
gesetzlichen Regelungen hinausgehenden Anordnungen und damit keine Außenwirkung für Rechtsunterworfene getroffen werden«, sondern »eine bloße Auslegungshilfe«. Ist ein Erlass seinem Inhalt
nach eine Verordnung, gehört er im Modell zur Stufe der Bundesverordnung (`AustrianLawLean.Grundlagen.Auslegungsquellen.aussenwirkung_ist_verordnung`,
`AustrianLawLean.Grundlagen.Auslegungsquellen.alsNorm_stufe`), und der VfGH kann ihn nach Art 139 B-VG prüfen. Belege und Grenzen stehen in
[`Grundlagen/Auslegungsquellen.lean`](AustrianLawLean/Grundlagen/Auslegungsquellen.lean).

## Wer gewinnt bei einem Widerspruch?

Widersprechen sich zwei Normen, gibt es im Modell **drei Regeln** (`AustrianLawLean.Grundlagen.Stufenbau.Regel`), die je sagen, welche Norm vorgeht
(`AustrianLawLean.Grundlagen.Stufenbau.siegt`):

<!-- LEAN:AustrianLawLean/Grundlagen/Stufenbau.lean#siegt -->

* **Lex superior, die höhere Stufe geht vor.** Maßstab ist die Rangordnung oben. Beleg: RS0008916 (siehe oben). Das heißt **nicht**, dass die niedrigere Norm
  unanwendbar wäre (siehe Fehlerkalkül).
* **Lex posterior, die spätere Norm geht vor.** Beleg: § 9 ABGB „Gesetze behalten so lange ihre Kraft, bis sie von dem Gesetzgeber abgeändert oder ausdrücklich
  aufgehoben werden.“ und OGH RS0082334: § 9 ABGB „enthält in der Sache den Grundsatz ‚lex posterior derogat legi priori‘, der positivrechtliche Geltung besitzt“.
  Die Frage, ob ein späteres Gesetz dem früheren widerspricht, ist „mit den Mitteln der Auslegung festzustellen“ (RS0082338).
* **Lex specialis, die speziellere Norm geht vor.** Was „spezieller“ heißt, ist im Modell ein **Parameter**, nicht ausdefiniert. Ein ausdrücklicher Satz „lex specialis
  derogat legi generali“ wurde im RIS nicht gefunden; es bleibt bei Annahme und Auslegungspraxis. Genannt wird RS0008785: „Das zeitlich spätere Spezialgesetz geht den
  grundsätzlichen Regeln des ABGB vor.“

Die Regeln können **gegeneinander** entscheiden. Das Modul rechnet zwei Beispiele aus (`AustrianLawLean.Grundlagen.Stufenbau.regelkonflikt_posterior_specialis`,
`AustrianLawLean.Grundlagen.Stufenbau.regelkonflikt_superior_posterior`):

| Fall | Lex superior | Lex posterior | Lex specialis |
|---|---|---|---|
| Ein späteres allgemeines Bundesgesetz (2020) gegen ein früheres besonderes Bundesgesetz (2000) | offen (gleiche Stufe) | das allgemeine geht vor | das besondere geht vor |
| Ein älteres Bundesverfassungsgesetz (1990) gegen ein späteres einfaches Gesetz (2020) | das Verfassungsgesetz geht vor | das einfache Gesetz geht vor | (im Satz nicht behandelt) |

Wer dann gewinnt, sagt eine **Metaregel**: eine Reihenfolge der Regeln (`AustrianLawLean.Grundlagen.Stufenbau.Metaregel`); die erste Regel, die nicht offen lässt, entscheidet
(`AustrianLawLean.Grundlagen.Stufenbau.entscheide`). Die Metaregel ist ein **Parameter**, und ihre Wahl ändert die Antwort
(`AustrianLawLean.Grundlagen.Stufenbau.metaregel_aendert_antwort`): Für das erste Beispiel der Tabelle ergibt lex posterior zuerst das allgemeine, lex specialis zuerst das besondere Gesetz;
mit lex superior, lex specialis und lex posterior (in dieser Reihenfolge) geht das besondere vor. Sind zwei Regeln einig, spielt ihre Reihenfolge keine Rolle
(`AustrianLawLean.Grundlagen.Stufenbau.einig_metaregel_egal`). Das Modell sagt **nicht**, welche Metaregel gilt: Der OGH sagt in RS0008900, im Zweifel hebe das spätere Gesetz auch die
spezielleren eines Rechtsgebietes auf, wenn es selbst eine Kodifikation ist (eine beabsichtigte vollständige und abschließende Regelung eines Rechtsgebietes), und nur
eine allgemeine Klausel wie „unberührt bleiben …“ schließe das aus.

<!-- LEAN:AustrianLawLean/Grundlagen/Stufenbau.lean#entscheide -->

Das Diagramm zeigt den Ablauf für die Metaregel „lex superior, lex specialis, lex posterior“ am ersten Beispiel der Tabelle (das spätere allgemeine gegen das frühere
besondere Bundesgesetz). Der **dicke Rand** markiert den Weg: Lex superior lässt offen, lex specialis entscheidet, die zweite Norm (das besondere Gesetz) geht vor. Der
Weg wird in Lean ausgerechnet und endet für jede Metaregel und jedes Normenpaar im Ausgang von `AustrianLawLean.Grundlagen.Stufenbau.entscheide`
(`AustrianLawLean.Grundlagen.StufenbauDiagramm.konfliktWeg_endet`); der Ausgang „offen“ (keine Regel entscheidet) ist ein eigener gelber Endknoten.

<!-- SVG:stufenbau-konflikt|Diagramm des Normkonflikts: Anfang, drei Regeln nacheinander (lex superior, lex specialis, lex posterior), je mit Ausgängen a geht vor und b geht vor und einer punktierten Kante zur nächsten Regel; Endknoten Norm a geht vor, Norm b geht vor und offen; markiert ist der Weg über lex superior und lex specialis zu Norm b -->

<details><summary>DOT-Text (<a href="dot/stufenbau-konflikt.dot">stufenbau-konflikt.dot</a>)</summary>

<!-- DOT:stufenbau-konflikt -->

</details>

## Das Fehlerkalkül: Was gilt, bis die Norm aufgehoben ist?

Eine Norm, die gegen eine höhere Stufe verstößt, ist deshalb nicht von selbst weg. Das Modul folgt dem Wortlaut: Ist ein Gesetz wegen Verfassungswidrigkeit aufgehoben
worden, sind alle Gerichte und Verwaltungsbehörden an den Spruch des VfGH gebunden; „auf die vor der Aufhebung verwirklichten Tatbestände mit Ausnahme des Anlassfalles
ist jedoch das Gesetz weiterhin anzuwenden, sofern der Verfassungsgerichtshof nicht in seinem aufhebenden Erkenntnis anderes ausspricht“ (Art 140 Abs 7 B-VG, entsprechend
Art 139 Abs 6 für Verordnungen). Im Modell ist darum die **Rangwidrigkeit** kein Argument der Anwendbarkeit
(`AustrianLawLean.Grundlagen.Stufenbau.anwendbarOhneUnionsrecht`, `AustrianLawLean.Grundlagen.Stufenbau.rangwidrigkeit_allein_beendet_nichts`; das ist eine **Modellierungsentscheidung**, die dem Wortlaut entspricht, ihn aber nicht beweist). Erst die Aufhebung beendet die
Anwendbarkeit, und zwar ab dem Tag ihres Inkrafttretens (Art 140 Abs 5 und 7) und, mit Ausnahme des Anlassfalls, nur für Tatbestände ab diesem Tag. Das Wort „Fehlerkalkül“ ist
Begriffsherkunft (Merkl), kein Beleg.

<!-- LEAN:AustrianLawLean/Grundlagen/Stufenbau.lean#anwendbar -->

Das Diagramm zeigt den Ablauf von `AustrianLawLean.Grundlagen.Stufenbau.anwendbar`. **Ob die Norm rangwidrig ist, wird nicht gefragt**; der markierte Weg gehört zum ersten Beispiel der Tabelle. Der Weg
wird ausgerechnet, folgt den Kanten des Diagramms und endet im Ergebnis von `anwendbar` (`AustrianLawLean.Grundlagen.StufenbauDiagramm.fehlerkalkuelWeg_endet`,
`AustrianLawLean.Grundlagen.StufenbauDiagramm.fehlerkalkuelWeg_folgt_kanten`).

<!-- SVG:stufenbau-fehlerkalkuel|Diagramm des Fehlerkalküls: Frage nach der Aufhebung durch den VfGH, Frage nach dem Tatbestand vor dem Tag der Aufhebung und dem Anlassfall, Frage nach entgegenstehendem Unionsrecht; Endknoten anwendbar, nicht anwendbar wegen Aufhebung und nicht anwendbar wegen Anwendungsvorrang; markiert ist der Weg ohne Aufhebung zu anwendbar -->

Die fünf Beispiele des Moduls (`AustrianLawLean.Grundlagen.Stufenbau.fehlerkalkuel_beispiele`), mit demselben Bundesgesetz, das als rangwidrig (verfassungswidrig) angenommen wird:

| Lage | Tag | anwendbar? |
|---|---|---|
| nicht aufgehoben | 6. 12. 2026 | **ja**, trotz Rangwidrigkeit |
| vom VfGH aufgehoben, Aufhebung in Kraft ab 1. 7. 2027 | 30. 6. 2027 | **ja** (Tatbestand vor dem Inkrafttreten) |
| dasselbe | 1. 7. 2027 | nein |
| aufgehoben, Anlassfall | 30. 6. 2027 | nein (im Anlassfall nie anwendbar) |
| nicht aufgehoben, aber unionsrechtswidrig | 6. 12. 2026 | nein (Anwendungsvorrang, siehe unten) |

**Verhältnis zur Konfliktentscheidung:** Lex superior sagt, welche Norm im Konflikt „vorgeht“, wenn man nur die Rangordnung fragt (Maßstab der Prüfung und der
Derogationsbefugnis). Das Fehlerkalkül sagt, ob eine einzelne Norm anzuwenden ist. Beides steht im Modul **nebeneinander und ist nicht zu einer Entscheidungsfunktion verbunden**:
`AustrianLawLean.Grundlagen.Stufenbau.entscheide` beantwortet nicht, welche Norm das Gericht anzuwenden hat. Darum zeigen die beiden Diagramme zwei getrennte Abläufe.

<details><summary>DOT-Text (<a href="dot/stufenbau-fehlerkalkuel.dot">stufenbau-fehlerkalkuel.dot</a>)</summary>

<!-- DOT:stufenbau-fehlerkalkuel -->

</details>

## Das Unionsrecht: Anwendungsvorrang, kein Geltungsvorrang

Das Unionsrecht steht im Modell **nicht in der Rangordnung** (`AustrianLawLean.Grundlagen.Stufenbau.hoeherB`), sondern hat eine eigene Beziehung, den **Anwendungsvorrang**
(`AustrianLawLean.Grundlagen.Stufenbau.anwendungsvorrang`). Er macht eine nationale Norm unanwendbar, ohne sie aufzuheben: Ein unionsrechtswidriges nationales Gesetz gilt weiter, ist aber nicht
anwendbar (`AustrianLawLean.Grundlagen.Stufenbau.unionsrecht_verdraengt_ohne_aufhebung`). Das ist der Unterschied zum Rang: Eine Norm, die gegen eine höhere Stufe verstößt, bleibt bis zur Aufhebung anwendbar; eine Norm, der
unmittelbar anwendbares Unionsrecht entgegensteht, nicht. Dass der Anwendungsvorrang kein Geltungsvorrang ist, ist im Modell zugleich eine Folge der Entscheidung, das Unionsrecht
aus `direkt` herauszulassen (`AustrianLawLean.Grundlagen.Stufenbau.anwendungsvorrang_ist_kein_geltungsvorrang`); die Rechtsfrage beantwortet der Satz nicht.

Die Belege: EuGH 15. 7. 1964, Rs 6/64 (Costa/ENEL): Dem vom Vertrag geschaffenen Recht könnten „keine wie immer gearteten innerstaatlichen Rechtsvorschriften vorgehen“.
EuGH 9. 3. 1978, Rs 106/77 (Simmenthal): Der staatliche Richter muss jede entgegenstehende Bestimmung des nationalen Rechts, „gleichgültig, ob sie früher oder später als die
Gemeinschaftsnorm ergangen ist, unangewendet“ lassen. VfGH E 4329/2019: Eine Gesetzesanwendung, der der „Anwendungsvorrang unmittelbar anwendbaren Unionsrechts“ entgegensteht, „ist einer Gesetzlosigkeit
gleichzuhalten“. Die Verfassungstexte nennen keinen Vorrang (Art I Beitritts-BVG, Art 50 Abs 1 Z 2 B-VG); das ist die **Spannung**, die das Modul beschreibt. Der VfGH-Rechtssatz
betrifft einfache Gesetze: Dass der Anwendungsvorrang auch gegenüber **Verfassungsrecht** gilt, ist im Modell eine **Annahme**, getragen nur vom Wortlaut des EuGH („keine wie immer gearteten
innerstaatlichen Rechtsvorschriften“). Eine VfGH-Aussage zum Verhältnis des Unionsrechts zu Bundesverfassung und Baugesetzen wurde nicht gefunden; darum steht der Pfeil im Bild mit dem Zusatz „Annahme“.

## Was das Modell nicht entscheidet

Das Modul benennt seine Grenzen selbst; hier die wichtigsten (die vollständige Liste steht im Dateikopf unter „Nicht modelliert“ und „Spannungen“, die Sammlung auf der Seite [Spannungen](spannungen.html)).

* **Drei Spannungen.** (1) Anwendungsvorrang des Unionsrechts, obwohl der Verfassungstext keinen Vorrang nennt. (2) Baugesetze: im Wortlaut nur als „Gesamtänderung“, im VfGH-Maßstab als Grenze des
  Verfassungsgesetzgebers (die Rechtssätze G 75/92 und G 72/88 stützen die Lesart, nennen aber weder „Baugesetze“ noch einen Rang). (3) Spätere allgemeine Norm gegen frühere besondere: § 9 ABGB sagt nur „abgeändert oder
  ausdrücklich aufgehoben“, die Vorrangfrage ist die Metaregel, und ihre Wahl ändert die Antwort.
* **Lesarten und Annahmen.** Baugesetze über Bundesverfassungsrecht (Lesart); Bundes- und Landesverfassungsrecht als Maßstab der Landesgesetze (Annahme); Anwendungsvorrang auch gegenüber Verfassungsrecht
  (Annahme); „gleiche Stufe“ als Derogationsbefugnis (Annahme, `AustrianLawLean.Grundlagen.Stufenbau.derogationsbefugt`); ob eine Norm rangwidrig oder unionsrechtswidrig ist, ist ein **Parameter**, kein Ergebnis des Modells.
* **Bund und Land nebeneinander gilt nur im Grundmodell.** Art 15 Abs 1 und Art 10 Abs 1 B-VG geben jeder Angelegenheit im Modell genau einen zuständigen Gesetzgeber
  (`AustrianLawLean.Grundlagen.Stufenbau.jede_angelegenheit_ein_gesetzgeber`; eine Vereinfachung), und Bundes- und Landesgesetz haben keine Rangbeziehung
  (`AustrianLawLean.Grundlagen.Stufenbau.nicht_total`, `AustrianLawLean.Grundlagen.Stufenbau.bundes_und_landesgesetz_unvergleichbar`). Es gilt **nur außerhalb** der Grundsatzgesetzgebung (Art 12), des Übergangs der Zuständigkeit auf den Bund
  (Art 15 Abs 6, Art 16 Abs 4: das Gesetz oder die Maßnahme des Bundes tritt außer Kraft, sobald das Land gehandelt hat; modelliert) und der Art 11 Abs 2 und 5 B-VG. **Art 11 Abs 2 und 5 sind nicht modelliert**; dort gibt es sehr wohl einen Vorrang zwischen Bundes- und Landesgesetz.
* **Nicht modelliert** sind auch: der Vorbehalt des VfGH, in seinem Erkenntnis anderes auszusprechen (Art 140 Abs 7 Satz 2), Völkerrecht und Staatsverträge, Gewohnheitsrecht, Kollektivverträge und Satzungen, Richterrecht,
  Gemeinde- und Selbstverwaltungsrecht, verschiedene Länder (eine Stufe „Landesgesetz“ für alle), die Rechtskraft von Einzelakten (ein Bescheid, der Unionsrecht widerspricht,
  wird nicht schon durch den Anwendungsvorrang unanwendbar) und die Voraussetzung „unmittelbar anwendbar“ beim Anwendungsvorrang (Richtlinien ohne unmittelbare Wirkung).
  Offen ist auch, ob Verwaltungsbehörden eine rechtswidrige Verordnung selbst unangewendet lassen dürfen; Art 89 und 139 B-VG sprechen von Gerichten und vom VfGH.
* **Die Zeichnung** (Anordnung, Farben, Lesbarkeit) macht Graphviz; ob sie gut lesbar ist, prüft kein Satz.

Mehr dazu: der Quelltext [`Grundlagen/Stufenbau.lean`](AustrianLawLean/Grundlagen/Stufenbau.lean) mit Belegen, Rechtsprechung, Spannungen und allen Sätzen, die Übersicht [Inhalt](inhalt.html) mit allen Modulen und ihren wichtigsten Sätzen und die
Seite [Befunde](befunde.html) (Abschnitt „Im Modell kein Landesgesetz über dem Bundesgesetz“).

## Zu dieser Seite

Diese Seite erklärt das Modell des Projekts in [`Grundlagen/Stufenbau.lean`](AustrianLawLean/Grundlagen/Stufenbau.lean) in Bildern: wer über wem steht, wer
bei einem Widerspruch gewinnt und was gilt, solange eine rangwidrige Norm noch nicht aufgehoben ist. **Das Unionsrecht gehört eigentlich nicht zum Umfang des
Projekts** (es modelliert österreichisches Recht), steht aber im Bild, weil der Stufenbau ohne es unvollständig wäre. Alles auf dieser Seite steht im
Modul oder in den dort zitierten Quellen, für die Erlässe und Richtlinien in [`Grundlagen/Auslegungsquellen.lean`](AustrianLawLean/Grundlagen/Auslegungsquellen.lean) und
[`Grundlagen/Unionsrecht.lean`](AustrianLawLean/Grundlagen/Unionsrecht.lean); was nur eine Lesart oder Annahme ist, ist so gekennzeichnet.

Wie alles hier ist es **keine Rechtsauskunft** (siehe [Haftungsausschluss](index.html#haftungsausschluss)). Die Diagramme zeigen, was das Modell rechnet, nicht,
wie ein Gericht entscheiden würde.

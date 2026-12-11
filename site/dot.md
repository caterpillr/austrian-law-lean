# Abläufe

[← Alle Diagramme](diagramme.md)

Viele Rechtsfragen sind **Abläufe**: Eine Partei muss etwas tun, bis zu einem Tag; sie tut es oder nicht; daraus folgt etwas. Diese Seite zeigt
die **Pflichten-Schablone** des Projekts und einen **Export dieser Abläufe als Diagramm** (DOT, gerendert mit Graphviz). Drei Beispiele: die
Nachfrist und der Rücktritt nach § 918 ABGB, die Rücktrittsfrist nach § 3 KSchG und die Eingriffsprüfung bei den Grundrechten.

Wie alles hier ist es **keine Rechtsauskunft** (siehe [Haftungsausschluss](index.html#haftungsausschluss)). Die Diagramme zeigen, was das Modell
rechnet, nicht, wie ein Gericht entscheiden würde.

## Die Schablone

Eine **Pflicht** hat eine Partei, eine Handlung, eine Frist (Beginn und Ende als Datum) und je einen Text für die Folge bei Erfüllung und bei Verletzung.
Die Frist rechnet die Schablone nicht selbst: Ihr Ende kommt aus den Fristenregeln der Grundlagen (`Pflicht.monatsfrist`, `Pflicht.tagesfrist`,
bei den Beispielen unten aus dem jeweiligen Gesetz). Eine Liste von **Ereignissen** (Tag und Art: Handlung vorgenommen, gemahnt, Nachfrist gesetzt,
zurückgetreten) bestimmt den **Zustand** zu einem Stichtag; für den Zustand zählen nur die Handlungen, die anderen Arten liest das Modul des Gesetzes. Der Zustand ist eine dreiwertige `Wertung`, nie ein `Bool`: **erfüllt** (`ja`),
**verletzt** (`nein`) oder **offen**. „Verletzt“ sagt das Modell nur, wenn es das aus Datum und Ereignissen sicher bestimmt: Ob ein
Hinderungsgrund vorliegt (eine Hemmung, ein Grund aus der Sphäre der Gegenseite), ist eine Wertung mit der Voreinstellung `offen`; ohne Angabe
dazu ist eine abgelaufene Frist ohne Handlung `offen`, nicht „verletzt“.

<!-- LEAN:AustrianLawLean/Grundlagen/Pflichtschablone.lean#Pflicht,zustand -->

Bewiesen ist (alles ohne `sorry`, für jede Pflicht und jede Ereignisliste, nicht nur an Beispielen):

* **Eindeutigkeit:** Dieselben Ereignisse in anderer Reihenfolge oder mit Doppelungen ergeben denselben Zustand (`Pflicht.zustand_perm`,
  `Pflicht.zustand_gleiche_ereignisse`).
* **Stabilität und Monotonie:** Ereignisse nach dem Stichtag ändern den Zustand nicht (`Pflicht.zustand_nach_stichtag`). Wer eine offene Wertung (Hinderungsgrund,
  Vorzeitigkeit) entscheidet, ändert ein schon entschiedenes Ergebnis nie (`Pflicht.zustand_bestimmt_bleibt`, aus `Wertung.bestimmt_bleibt`).
* **Einmal verletzt, immer verletzt:** `Pflicht.verletzt_bleibt`. Eine **verspätete Handlung macht die Pflicht nicht rückwirkend rechtzeitig**: Eine
  Handlung nach dem Fristende ändert am Zustand „verletzt“ nichts.
* **Grenzen beidseitig:** Am letzten Tag der Frist ist die Handlung rechtzeitig, am Tag danach nicht; ist ein Hinderungsgrund ausgeschlossen, ist die Pflicht dann verletzt
  (`Pflicht.letzter_tag_erfuellt`, `Pflicht.naechster_tag_verletzt`; für Monatsfristen `Pflicht.monatsfrist_grenzen_allgemein`).

<!-- LEAN:AustrianLawLean/Grundlagen/Pflichtschablone.lean#letzter_tag_erfuellt@,naechster_tag_verletzt@,verletzt_bleibt@ -->

Die Schablone ersetzt nicht die Rechtsgrundlage: Was aus einer verletzten Pflicht folgt (etwa ein Rücktrittsrecht), steht im Modul des Gesetzes, das die
Schablone anwendet. Die Folge-Texte der Pflicht sind nur Beschriftungen und werden nicht gerechnet.

## Der Export

`Diagramm.toDot` (`Grundlagen/Diagramm.lean`) macht aus einem Diagramm den **DOT-Text**: jeder Zustand ein Knoten, jedes Ereignis und jeder Fristablauf
eine beschriftete Kante (**Fristen gestrichelt**), der **Endzustand farbig** (erfüllt grün, verletzt rot, offen gelb, sonst grau); der Zustand zum Stichtag
ist durch einen dicken Rand markiert. Bewiesen ist, dass der Text alle Knoten und Kanten enthält (`zeile_knoten_enthalten`, `zeile_kante_enthalten`), die
Zeilenzahl (`zeilen_laenge`: sechs Zeilen Kopf und Fuß, je eine für jeden Knoten und jede Kante) und, für jede Pflicht, dass genau der Knoten markiert ist, der zum
Zustand gehört (`Pflicht.diagramm_markiert_zustand`). Die Dateien dieser Seite schreibt `tools/dot_export.sh` (ein Lean-Skript und Graphviz); die SVG-Dateien sind eingecheckt,
weil die automatische Prüfung kein Graphviz hat. `tools/dot_export.sh --pruefen` vergleicht die eingecheckten DOT-Dateien mit dem, was Lean heute erzeugt.

## Beispiel 1: Nachfrist und Rücktritt, § 918 ABGB

Der Wortlaut (RIS, geltende Fassung vom 11. 12. 2026, `NOR12018643`):

> **§ 918 Abs 1 ABGB:** „Wenn ein entgeltlicher Vertrag von einem Teil entweder nicht zur gehörigen Zeit, am gehörigen Ort oder auf die bedungene Weise erfüllt wird,
> kann der andere entweder Erfüllung und Schadenersatz wegen der Verspätung begehren oder unter Festsetzung einer angemessenen Frist zur Nachholung den Rücktritt vom
> Vertrag erklären.“

Das Modul (`ABGB/Verzug.lean`) wendet die Schablone zweimal an: die Leistung bis zum Tag der Leistungszeit, dann die **Nachholung** innerhalb der Nachfrist, die als Ereignis
„Nachfrist gesetzt“ in die Liste kommt. Die Voraussetzungen des Rücktritts sind eine `Wertung` aus Entgeltlichkeit, Androhung, Angemessenheit der Nachfrist
(drei Parameter mit Voreinstellung `offen`, im Beispiel mit `ja` angenommen) und dem Zustand der beiden Pflichten. Die Rechtssätze RS0018362 und RS0018375 (die Nachfrist
verlangt die Androhung des Rücktritts) und RS0018340 stehen im Dateikopf. Im Beispiel: Leistungszeit bis 31. 3. 2027, Nachfrist gesetzt am 6. 4. bis 20. 4. 2027, Stichtag 21. 4. 2027
ohne Leistung.

![Diagramm: Leistung offen, rechtzeitig erfüllt, nicht zur gehörigen Zeit erfüllt, Nachfrist läuft, in der Nachfrist nachgeholt, Nachfrist fruchtlos abgelaufen; der letzte Knoten ist markiert](dot/abgb-verzug.svg)

<!-- LEAN:AustrianLawLean/ABGB/Verzug.lean#Lage,Lage.ruecktrittsvoraussetzungen,beispiel,ablaufBeispiel -->

Bewiesen sind unter anderem: Wer rechtzeitig leistet, gibt keinen Rücktrittsgrund (`kein_ruecktritt_bei_rechtzeitiger_leistung`); wer in der Nachfrist leistet, beendet
den Rücktritt (`nachholung_in_nachfrist_vermeidet_ruecktritt`); eine Leistung nach dem Ende der Nachfrist heilt nichts (`beispiel_nachholung`); entscheidet man eine offene
Wertung, bleibt ein entschiedenes Ergebnis gleich (`ruecktritt_bestimmt_bleibt`). Nicht modelliert ist, dass die Nachfrist entbehrlich sein kann (OGH RS0018371) und ein
Rücktritt ohne Nachfrist (RS0018395); die Gründe stehen im Dateikopf. Das Modell verlangt auch nicht, dass die Nachfrist erst nach Ablauf der Leistungszeit gesetzt wird
(eine zu früh gesetzte, fruchtlos abgelaufene Nachfrist zählt wie jede andere), und der Knoten „Nachfrist läuft“ steht auch nach ihrem Ende, solange der Hinderungsgrund offen ist.

<details><summary>DOT-Text (<a href="dot/abgb-verzug.dot">abgb-verzug.dot</a>)</summary>

<!-- DOT:abgb-verzug -->

</details>

## Beispiel 2: Die Rücktrittsfrist, § 3 KSchG

Der Wortlaut (RIS, geltende Fassung vom 11. 12. 2026, `NOR40204682`):

> **§ 3 Abs 1 KSchG:** „Dieser Rücktritt kann bis zum Zustandekommen des Vertrags oder danach binnen 14 Tagen erklärt werden.“ … „Ist die Ausfolgung einer solchen Urkunde
> unterblieben, so steht dem Verbraucher das Rücktrittsrecht für eine Frist von zwölf Monaten und 14 Tagen ab Vertragsabschluss beziehungsweise Warenlieferung zu; wenn der
> Unternehmer die Urkundenausfolgung innerhalb von zwölf Monaten ab dem Fristbeginn nachholt, so endet die verlängerte Rücktrittsfrist 14 Tage nach dem Zeitpunkt, zu dem der
> Verbraucher die Urkunde erhält.“
> **§ 3 Abs 4 KSchG:** „Die Rücktrittsfrist ist gewahrt, wenn die Rücktrittserklärung innerhalb der Frist abgesendet wird.“

Das Modul `KSchG/RuecktrittAblauf.lean` ändert das bestehende Modul `KSchG/Ruecktritt.lean` nicht: Das **Ende der Frist** kommt von dort (`Ruecktritt.fristendeAbDatum`), die Schablone
macht daraus eine Pflicht des Verbrauchers („Rücktritt absenden“) mit Zustand, Ereignissen und Diagramm. Bewiesen ist, dass die Schablone mit der bestehenden Rechnung übereinstimmt
(`KSchG.RuecktrittAblauf.rechtzeitig_iff_tageszahl`: rechtzeitig genau dann, wenn die Tageszahl nicht größer ist als `fristendeAbDatum`), dass die Grenzen beidseitig für **jeden**
Anker und jede Urkundenlage gelten (`KSchG.RuecktrittAblauf.grenzen_beidseitig`) und dass es ohne Rücktrittsrecht nie eine Ausübung gibt (`KSchG.RuecktrittAblauf.kein_recht_nie_ausgeuebt`).
Im Beispiel: Haustürgeschäft am 10. 3. 2027, keine Urkunde, die Frist endet am 24. 3. 2028. Das Diagramm zeigt den Tag danach, 25. 3. 2028, ohne Rücktritt, unter der Annahme „kein
Hinderungsgrund“ (ohne diese Annahme bliebe der Zustand offen).

![Diagramm: Pflicht Rücktritt absenden mit Frist 10. 3. 2027 bis 24. 3. 2028; Endzustände rechtzeitig abgesendet und Frist versäumt, der zweite markiert](dot/kschg-ruecktritt.svg)

<!-- LEAN:AustrianLawLean/KSchG/RuecktrittAblauf.lean#ruecktrittsfrist,ausgeuebt,rechtzeitig_iff_tageszahl@,diagrammBeispiel -->

<details><summary>DOT-Text (<a href="dot/kschg-ruecktritt.dot">kschg-ruecktritt.dot</a>)</summary>

<!-- DOT:kschg-ruecktritt -->

</details>

## Beispiel 3: Die Eingriffsprüfung bei den Grundrechten

Die Prüfung nach Art 8, 10 und 11 EMRK (`EMRK/Eingriff.lean`, siehe [Grundrechte](grundrechte.md)) hat keine Frist, aber eine **Folge von Zuständen**: Schutzbereich, Eingriff, ein
feststehender Mangel, eine offene Stufe. Das Modul `EMRK/EingriffAblauf.lean` zeichnet sie als Diagramm (vier Entscheidungsknoten, zehn Endknoten: „verletzt“ und „offen“ nach Grund
beziehungsweise Stufe aufgeteilt) und rechnet für einen Sachverhalt den **Weg** durch das Diagramm aus. Bewiesen ist für jedes Schema und jeden Sachverhalt, dass der Weg im Ergebnis der Prüfung
endet (`EMRK.EingriffAblauf.pfad_endet_im_ergebnis`) und dass jeder Schritt des Wegs eine Kante des Diagramms ist (`EMRK.EingriffAblauf.pfad_folgt_kanten`), dass jedes Ergebnis einen Endknoten hat und dass
jeder der zehn Endknoten erreichbar ist (`EMRK.EingriffAblauf.endknoten_erreichbar`). „Offen“ ist ein eigener gelber Endknoten, nie „gerechtfertigt“ und nie „verletzt“; „nicht betroffen“ und
„kein Eingriff“ (grau) heißen nur, dass das Grundrecht nicht berührt wird. Im Beispiel: Art 8, Ziel Gesundheit, alle Stufen entschieden außer der Verhältnismäßigkeit; der markierte Weg endet bei „offen:
Verhältnismäßigkeit“.

![Diagramm der Eingriffsprüfung: Schutzbereich, Eingriff, Mangel, offene Stufe und zehn Endknoten; der Weg zu offen Verhältnismäßigkeit ist markiert](dot/emrk-eingriff.svg)

<!-- LEAN:AustrianLawLean/EMRK/EingriffAblauf.lean#pfad,pfad_endet_im_ergebnis@,beispiel,pfadBeispiel -->

<details><summary>DOT-Text (<a href="dot/emrk-eingriff.dot">emrk-eingriff.dot</a>)</summary>

<!-- DOT:emrk-eingriff -->

</details>

## Eine einzelne Pflicht

Zur Probe die Schablone allein, ohne Gesetz: eine Zahlung zwischen 1. und 31. 3. 2027, gezahlt am 10. 3., Stichtag 1. 4. 2027.

![Diagramm einer einzelnen Pflicht mit den Zuständen offen, erfüllt und verletzt; erfüllt ist markiert](dot/pflicht-beispiel.svg)

<details><summary>DOT-Text (<a href="dot/pflicht-beispiel.dot">pflicht-beispiel.dot</a>)</summary>

<!-- DOT:pflicht-beispiel -->

</details>

## Im Vergleich: L4

L4 (Legalese) hat ebenfalls eine Pflichten-Schicht (Partei, `MUST`/`MAY`/`SHANT`, Frist, Folge bei Erfüllung und bei Verletzung, Auswertung über eine Ereignisliste); Einzelheiten und was
wir davon gelesen haben, steht auf der Seite [Verwandte Projekte](verwandte.md). Der Unterschied: Die Schablone hier ist in Lean selbst gebaut, hat den Zustand „offen“ für Wertungen und
Ermessen und ihre Eigenschaften (Eindeutigkeit, Monotonie, Grenzen) sind vom Lean-Kernel geprüft, nicht von einem Solver; ein L4-Diagramm haben wir nicht verglichen.

## Was nicht geprüft ist

* Die Diagramme sind eine Darstellung des Modells; ob sie für Leser verständlich sind, ist an diesen Beispielen von uns angesehen, nicht an Nutzern geprüft.
* Die Schablone kennt keine Werktagsverschiebung (für Erklärungen und Leistungen nach dem ABGB gilt § 903: fällt der letzte Tag auf einen Sonntag oder anerkannten Feiertag, tritt
  vorbehaltlich anderer Vereinbarung der nächste Werktag an seine Stelle; das Fristende der Beispiele hier ist jeweils ein Werktag), keine Hemmung und keine Wertung der Ereignisse „gemahnt“ und „zurückgetreten“; ein Gesetz, das sie braucht, liest sie in seinem Modul
  (Beispiel 1 liest „Nachfrist gesetzt“).
* Die Rechnung der Fristen selbst (Monate, Tage) ist die der Grundlagen und dort bewiesen und geprüft, nicht hier.

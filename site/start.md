# Österreichisches Recht in Lean 4

<div class="warnung" id="haftungsausschluss">
<b>Inoffiziell, keine Rechtsauskunft.</b> Ein privates Hobbyprojekt, ohne Verbindung zur Republik
Österreich, zum Parlament, zum Bundeskanzleramt, zum RIS oder einer anderen Behörde. Die Modelle sind bewusst
stark vereinfacht und können falsch sein. Ein Beweis zeigt nur, dass eine Aussage <i>im Modell</i> gilt, nicht,
dass das Modell das Gesetz richtig wiedergibt. Verbindlich sind ausschließlich die im Bundesgesetzblatt
kundgemachten Texte. Für rechtliche Fragen: eine Rechtsanwältin, ein Rechtsanwalt oder eine Beratungsstelle.
</div>

<!-- EINSTIEG -->

## Worum es geht

Gesetze bestehen zum großen Teil aus Definitionen und Regeln, die aufeinander verweisen. Dieses Projekt schreibt
solche Regeln in [Lean 4](https://lean-lang.org) auf, einer Programmiersprache, in der man auch mathematische
Beweise führen kann. Dann werden **Sätze über die Regeln bewiesen**, und Lean prüft jeden Beweis Schritt für
Schritt. Ein falscher Beweis wird nicht angenommen.

Ein kleines Beispiel. Art 44 Abs 1 B-VG verlangt für ein Verfassungsgesetz „eine Mehrheit von zwei Dritteln der
abgegebenen Stimmen“. In Lean:

```lean
def beschlossen (anwesend ja nein : Nat) : Prop :=
  2 * anwesend ≥ mitglieder ∧ 0 < ja ∧ 3 * ja ≥ 2 * (ja + nein) ∧ ja + nein ≤ anwesend

/-- Wenn mehr als ein Drittel der abgegebenen Stimmen Nein ist, scheitert der Beschluss. -/
theorem sperrminoritaet (a j n : Nat) (h : 3 * n > j + n) : ¬ beschlossen a j n := by
  unfold beschlossen; omega
```

Der Satz gilt für *alle* denkbaren Abstimmungen, nicht nur für ein paar ausprobierte. Und schon das Aufschreiben
zwingt zur Genauigkeit: Die Zahl der Mitglieder des Nationalrates, 183, steht nicht im B-VG, sondern in § 1 der
Nationalrats-Wahlordnung.

## Was dabei herauskommt

Formalisieren macht Dinge sichtbar, die beim Lesen leicht untergehen. Drei Beispiele:

- **Zwei Stichtage beim Wahlrecht.** Das Alter zählt am Wahltag, die Staatsbürgerschaft am Stichtag (§ 21 Abs 2
  NRWO). „Mein Kind ist 16, darf es wählen?“ ist erst beantwortbar, wenn klar ist, *wann* es 16 ist.
- **Die Rundung schlägt den Tarif.** Ohne Rundung bedeutet mehr Einkommen nie weniger netto, das ist bewiesen.
  Weil die festgesetzte Einkommensteuer auf volle Euro gerundet wird (§ 39 Abs 3 EStG), kann im Modell ein Cent
  mehr Einkommen 99 Cent weniger netto bedeuten. Mehr als einen Euro kostet die Rundung nie, auch das ist bewiesen.
- **Zwei Wege zum Ja.** Wohnungseigentümer beschließen mit der Mehrheit aller Anteile oder mit zwei Dritteln der
  abgegebenen Stimmen, die zugleich ein Drittel aller Anteile sind (§ 24 Abs 4 WEG). Bewiesen ist: Keiner der
  Wege umfasst den anderen, ein Antrag und sein Gegenteil können nie beide durchgehen, und wer dagegen ist, muss
  Nein stimmen, denn Wegbleiben kann den Beschluss durchgehen lassen.

Alle 97 Befunde, nach Themen geordnet, stehen auf der Seite [Befunde](befunde.html).

## Fragen an das Gesetz

Mit den erfassten Regeln kann man Fragen stellen, etwa: „Meine Tochter ist am Wahltag 16. Darf sie wählen?“ Die
Frage wird zu einer Aussage, die Antwort zu einem Beweis, den Lean prüft. Wie das geht und was dabei zu beachten
ist, steht auf der Seite [Fragen](fragen.html).

## Fälle

Ein Sachverhalt wie in einer Prüfung im Jusstudium, gelöst über mehrere Gesetze: Im ersten Fall leiht eine
Großmutter ihrem 15-jährigen Enkel ein E-Bike, der verkauft es nachts als seines, die Käuferin verschenkt es
weiter. Im zweiten Fall will ein 16-Jähriger an seinem Geburtstag eine Lehre beginnen und sich vom eigenen
Einkommen ein Moped kaufen — quer durch acht Bundesrechtsmodule. Im dritten Fall bricht ein 15-Jähriger ein
und wird von der überraschten Bewohnerin im Schrecken mit einem Besen abgewehrt — zwischen StGB (Notwehr,
Rücktritt, Körperverletzung, Sachbeschädigung, Einbruch) und § 4 JGG. Im vierten Fall wird das künstliche Bein
(Prothese) einer Person zerstört — ein Entscheidungsbaum durch StGB (§§ 5–7, 15, 28, 83–88, 125–126), ABGB
(§§ 1295, 1323, 1325) und OGH-Rechtsprechung (RS0092466: Implantat vs. abnehmbare Sache, RS0115363: relativ
untauglicher Versuch, RS0031108: vermehrte Bedürfnisse). Im fünften Fall wird ein Patchwork-Nachlass von
360 000 € über gesetzliche Erbfolge, Pflichtteilsminderung (§ 776 ABGB, OGH RS0133874, RS0142811, RS0134105),
Testierfähigkeit einer 16-Jährigen (§ 569 ABGB), die 5/6-Falle des § 744 Abs 1 Satz 2 ABGB und das
außerordentliche Erbrecht des Lebensgefährten (§ 748 ABGB) exakt in Brüchen und Cent durchgerechnet.
Im sechsten Fall prallen **„grober Undank“ (§§ 948, 949 ABGB)**, **Erbunwürdigkeit (§§ 539–542)**,
**Enterbung (§§ 770–773)** und **Familiendiebstahl (§ 166 StGB, OGH RS0134679)** aufeinander — samt
Eintrittsrecht der Enkel (§ 542), Rücktritt vom Versuch (OGH RS0133137) und Asymmetrie der Verzeihung
(§ 773 Abs 1 vs. Abs 2). Im siebten Fall geht es um eine **100 000-€-Schenkung an einen von zwei Söhnen**
`N` Jahre vor dem Tod und um einen **unentgeltlichen Fruchtgenuss** (§§ 509, 752–755, 758 Abs 3,
781–791 ABGB): unbefristete Hinzurechnung bei Kindern (§ 783), VPI-Aufwertung (§ 788), 2-Jahres-Frist
bei Dritten samt Fruchtgenuss-Wende (OGH RS0133711), Pflichtteilsschutz auch bei gesetzlicher Erbfolge
(§ 758 Abs 3 iVm Sachhaftung § 789 Abs 3, §§ 790–791) sowie Mieteinnahmen zu Lebzeiten vs.
fortbestehender Fruchtgenuss (OGH RS0143694, RS0133516). Im achten Fall gerät eine
Probeführerscheinbesitzerin nach der Weihnachtsfeier in eine **Verkehrskontrolle**: 0,6 ‰, 23 km/h zu
schnell im Ortsgebiet, ein zweites Vormerkdelikt und ein überfälliges Pickerl — Geldstrafen nach § 37a FSG
und § 99 StVO, eine Nachschulung, die die besondere Maßnahme des Vormerksystems verdrängt (§ 30b Abs 2
FSG), und die Nachfrist des § 57a KFG, die es ab 19. Mai 2027 nicht mehr gibt. Bewiesen wird nicht nur die Lösung,
sondern auch, wie sie von offenen Umständen abhängt, und Aussagen über alle Varianten des Falls. Mehr auf
der Seite [Fälle](faelle.html).

## Praxisfälle

Lean prüft, dass das Modell in sich stimmt; ob es der Wirklichkeit entspricht, zeigen Tests aus der echten Welt. Ein
**Praxisfall** nimmt eine Entscheidung von OGH, VwGH oder VfGH mit bekanntem Ergebnis, setzt den Sachverhalt und die
Wertungen des Gerichts in das Modell ein und vergleicht das Ergebnis mit dem Spruch. Gewählt werden nur Entscheidungen
auf gefestigter Rechtsprechung (ein Rechtssatz mit mehreren Entscheidungen) und nur, wenn alles Nötige modelliert ist;
geht ein Fall nicht auf, wird er nicht passend gemacht, sondern das Modell korrigiert oder die Abweichung als Spannung
festgehalten. Mehr auf der Seite [Praxisfälle](praxisfaelle.html).

## Steuern und Abgaben

Wie viele Steuern, Abgaben und Gebühren gibt es in Österreich, und auf welchem Gesetz beruhen sie? Die Übersicht
[Steuern und Abgaben](steuern.html) listet sie nach Gruppen auf, jede mit Gesetz, Paragraph und Link in den Text im RIS,
mit Satz oder Betrag nur dort, wo er im Gesetz gelesen wurde, und mit dem Hinweis, ob das Projekt sie im Modell
nachrechnet. Für die oft genannte Zahl „über 100 Steuern“ gibt es keine Quelle; die Seite sagt, was sie zählt.

## Dokumentenprüfungen

Neben einzelnen Fragen und Prüfungsfällen lassen sich auch konkrete Dokumente als Datenstruktur erfassen und
zweistufig prüfen — zuerst auf Vollständigkeit der gesetzlichen Pflichtinhalte, dann auf Rechtskonformität gegen
zwingendes Recht und OGH-Rechtsprechung. Umgesetzt sind bisher Vereinsstatuten (VerG 2002 samt vier
OGH-Rechtssätzen), Wohnungsmietverträge (MRG, ABGB, KSchG inkl. der 5-Jahres-Mindestbefristung für Unternehmer
seit 1. Jänner 2026 samt sieben OGH-Rechtssätzen), Online-Shop-AGB (FAGG, VGG inkl. „Recht auf Reparatur“
2026 mit 36 Monaten Gewährleistung bei Verbesserung, KSchG samt sechs OGH-Rechtssätzen) und Arbeitsverträge /
Dienstzettel (AngG, ABGB § 1159 inkl. freie Dienstnehmer 2026, UrlG, AZG, AVRAG § 2 i. d. F. 2024 samt acht
OGH-Rechtssätzen). Mehr auf der Seite
[Prüfungen](pruefungen.html).

## Was bisher erfasst ist

Aktuell umfasst das Projekt <!-- KENNZAHLEN --> (Rechtsstand <!-- STAND -->). Die vollständige, laufend
wachsende Tabelle aller formalisierten Gesetze, Paragraphen und wichtigsten Sätze steht auf der eigenen
Übersichtsseite [Was bisher erfasst ist](inhalt.html).

Jede Datei beginnt mit dem zitierten Wortlaut aus dem [RIS](https://www.ris.bka.gv.at) und einer Liste dessen, was
**nicht** modelliert ist. Ziele und nächste Schritte stehen im [Plan](plan.html).

## Wie geprüft wird

- Lean prüft jeden Beweis mit seinem Kernel. Es gibt kein `sorry` (unbewiesene Lücke), kein zusätzliches Axiom und
  kein `native_decide` (Rechnen am Kernel vorbei). Das prüft die CI bei jeder Änderung.
- Jeder zitierte Gesetzestext kommt aus dem RIS, nicht aus dem Gedächtnis.
- **Aktualität:** Die Datei [`stand.json`](stand.json) hält fest, welche Fassung jeder Bestimmung zitiert wird.
  Ein Abgleich mit dem RIS meldet neue und schon angekündigte Fassungen sowie neue Rechtsprechung.
  Rechtsstand: <!-- STAND -->.

## Quellen und Lizenz

Code: Apache License 2.0. Gesetzestexte und Rechtsprechung: Rechtsinformationssystem des Bundes (RIS),
<https://www.ris.bka.gv.at>, Lizenz CC BY 4.0; die OGD-Daten des RIS sind nicht die authentische Fassung.
Hinweise auf Fehler im Modell sind sehr willkommen, gerne als
[Issue auf GitHub](https://github.com/haraldschilly/austrian-law-lean/issues).

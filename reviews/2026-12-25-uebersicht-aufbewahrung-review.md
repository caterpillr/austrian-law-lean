# Review: Übersichtsseite „Wie lange muss ich Unterlagen aufheben?“ (`09a676faf` gegen `cce9da543`)

Inoffiziell, keine Rechtsauskunft. Bericht eines KI-Agenten der Maintainer.

Stand: 25. Dezember 2026, RIS-Wortlaut heute abgerufen. Nichts gebaut, keine Mutation, kein Gate, im Worktree nichts geändert.

**Urteil: nicht reif.** Die geprüften RIS-Nummern stimmen. Mehrere Zeilen und eine Frage sind aber falsch oder raten zu früh zum Wegwerfen oder Löschen.

## K1: falsche Aussage oder falsches Ergebnis

**K1-1 Bewerbung: sechs Monate sind nicht das Ende.** Zeile „abgelehnte Bewerbung“, Bullet „Bewerbungen“, `Fragen/Aufbewahren.frage_bewerbung`.
- Ein Antrag bei der Gleichbehandlungskommission hemmt die Frist, danach bleiben mindestens drei Monate (§ 15 Abs 2, 3; § 29 Abs 2, 3 GlBG). Dabei wird keine Klage zugestellt. Wer der Seite folgt, löscht mitten im Verfahren.
- Behinderung: sechs Monate ab **Zugang** der Ablehnung. Vorher ist eine Schlichtung Pflicht, sie hemmt die Frist, danach bleiben mindestens drei Monate (§ 7k Abs 1, 2 Z 1, 4, 5 BEinstG).
- Bundesdienst: Beginn mit Ablauf des Tages der **Kenntnis**; Beamte stellen einen Antrag bei der Dienstbehörde (§ 20 Abs 1, 3 B-GlBG). Landesdienst nicht geprüft.
- Das Modul weist Hemmung und Behinderung als nicht modelliert aus, die Seite nicht.
- Vorschlag: „Mindestens 7 Monate ab Zugang der Absage aufheben. Läuft ein Verfahren vor der Gleichbehandlungskommission oder eine Schlichtung beim Sozialministeriumservice: bis zu dessen Ende und der Klagefrist danach.“ Frage und Test mitziehen.

**K1-2 Haus- oder Wohnungskauf: „3 Jahre und 3 Monate aufheben“.**
- Bei Rechtsmängeln läuft die Frist ab Kenntnis, nicht ab Übergabe (§ 933 Abs 3 Satz 2 ABGB; unbeweglich drei Jahre, beweglich zwei). Das trifft auch die Zeile „Kauf von Privat“.
- Anschaffungskosten und Herstellungsaufwand braucht man beim Verkauf für die Immobilienertragsteuer (§ 30 EStG).
- Schadenersatz wegen Mängeln läuft ab Kenntnis, bis 30 Jahre (§§ 933a, 1489 ABGB).
- Vorschlag: „Kaufvertrag und Rechnungen aufheben, solange Ihnen die Immobilie gehört, nach einem Verkauf bis zum Ende der Steuerfristen.“ Gewährleistung nur als Nebensatz.

**K1-3 Gewerbebetrieb mit Geldwäschepflichten: „5 Jahre aufheben, dann löschen“.**
- § 365y Abs 2 GewO: löschen, „sofern nicht nach anderen Bestimmungen eine Verpflichtung zur längeren Speicherung der Daten besteht“.
- Transaktionsbelege sind zugleich Buchhaltungsbelege: 7 Jahre ab Jahresende (§ 132 Abs 1 BAO, § 212 UGB). Die Zeile widerspricht der zweiten Tabelle.
- Vorschlag: „5 Jahre, dann löschen, außer ein anderes Gesetz verlangt länger (Buchhaltungsbelege: 7 Jahre)“. Bei der Bank den Vorbehalt ebenso nennen (§ 21 Abs 2 FM-GwG, auch anhängige Verfahren).

**K1-4 `frage_rechnung_geraet`: „Nach einer Reparatur durch den Händler verlängert sich die Zeit um ein Jahr.“**
- Lieferung 10. April 2026. Die Verlängerung nach § 10 Abs 2a VGG gilt laut Seite und Modul erst für Verträge ab 1. Oktober 2026. Für diesen Fall ist der Satz falsch.
- Der Beweis rechnet dafür mit `.ab1Oktober2026`.
- Vorschlag: Satz streichen.

**K1-5 MRG-Bullet: „die Miete **nach** einer Erhaltungsarbeit erhöhen“.**
- § 19 Abs 1 Z 1 MRG verlangt einen Kostenvoranschlag über die „unmittelbar heranstehende Erhaltungsarbeit“, also davor.
- Der Anwendungsbereich (nicht jedes Haus) fehlt.
- Vorschlag: „vor einer anstehenden Erhaltungsarbeit“.

## K2: irreführend oder wesentliche Einschränkung fehlt

- **K2-1 Arbeiten am Haus, „sicherheitshalber“.** Der OGH hat es entschieden. RS0018734: »Leistungen auf Grund eines Werkvertrages betreffen nur dann eine unbewegliche Sache, wenn entweder bereits der Vertragsgegenstand als unbewegliche Sache anzusehen ist (Bau eines Hauses usw), oder die Leistungen an einer unbeweglichen Sache vorgenommen werden« (Heizung, Sanitär, Öfen, Verfliesen; ebenso RS0018787). Also drei Jahre. Dazu kommen Schadenersatz (§ 933a) und die Steuer beim Verkauf (§ 30 EStG). Vorschlag: „Mindestens 3 Jahre und 3 Monate, bei Umbau und Sanierung bis zum Verkauf“.
- **K2-2 Veranlagung, „5 Jahre“.** Der Antrag ist fünf Jahre möglich (§ 41 Abs 2 EStG), ein spät gestellter wird auch danach erledigt (§ 209a Abs 2, 4 BAO). Die Frist beginnt nach dem Veranlagungsjahr (§ 4 Abs 2 lit a Z 2, § 208 Abs 1 lit a BAO) und verlängert sich durch Amtshandlungen (§ 209 Abs 1); schon der Bescheid zählt, meist sind es also mindestens 6 Jahre. „Höchstens 10“ hat Ausnahmen (§ 209 Abs 4, 5). Vorschlag: „7 Jahre aufheben; das Finanzamt kann Belege verlangen (§ 138 BAO)“. Eine Aufbewahrungspflicht für Private habe ich nicht gefunden, „klug“ passt.
- **K2-3 Lohnabrechnungen, „3 Jahre“.** Lohnzettel und Dienstzeugnisse braucht man oft bis zur Pension. Vorschlag: Ansprüche und Beschäftigungsnachweise trennen.
- **K2-4 Urteile und Vergleiche fehlen.** „Schaden“ und „Zahlungsbeleg“ sagen 3 Jahre; nach einem Urteil gilt die lange Frist (30 Jahre, § 1478 ABGB; Judikatur dazu nicht gelesen). Eigene Zeile.
- **K2-5 Urlaubsaufzeichnungen, „mindestens 2 Jahre“.** Sie sind zugleich lohnabgabenrelevant (§ 8 Abs 2 UrlG, § 132 BAO): 7 Jahre.
- **K2-6 Arbeitszeit, „das Gesetz nennt keine Dauer“.** § 26 AZG nennt keine. § 132 Abs 1 Satz 2 BAO sagt für abgabenrelevante Unterlagen: „sollen sie sieben Jahre aufbewahrt werden“. Vorschlag: „das Arbeitszeitgesetz nennt keine“. ARG, LSD-BG und ASVG habe ich nicht gelesen.
- **K2-7 Kleiner Verein, „klug“.** Hat er steuerliche Aufzeichnungspflichten, sind 7 Jahre Pflicht (§ 132 BAO). Das Modul nennt das unter „Nicht modelliert“, die Seite nicht.
- **K2-8 Großer Verein.** „Über 1 Million Euro in zwei Jahren hintereinander“ liest sich als Summe. § 22 Abs 1: „jeweils höher“, „gewöhnlichen Einnahmen oder gewöhnlichen Ausgaben“, Pflicht „ab dem folgenden Rechnungsjahr“. Alle drei Punkte aufnehmen.
- **K2-9 Abweichendes Wirtschaftsjahr fehlt.** Dann läuft die Frist ab Ende des Kalenderjahres, in dem das Wirtschaftsjahr endet (§ 132 Abs 1 BAO). Sonst wirft man ein Jahr zu früh weg.
- **K2-10 Beispiel „darf ab 1. Jänner 2034 weg“.** In derselben Tabelle stehen 22 Jahre für Grundstücke. Ergänzen: „gewöhnliche Rechnung, nicht zu einem Grundstück, Wirtschaftsjahr gleich Kalenderjahr“.
- **K2-11 Kassenbon, „mitnehmen, bis Sie draußen sind“.** Er ist oft der einzige Nachweis für Gewährleistung oder Garantie. Darauf hinweisen.
- **K2-12 „Angestellte Pflegepersonen: keine Aufbewahrungsdauer“.** Im Spital gehört die Pflege zur Krankengeschichte (§ 10 Abs 1 Z 2 lit b, Z 3 KAKuG): 30 Jahre.
- **K2-13 „Privat: DSGVO gilt nicht“ direkt vor „Videoüberwachung“.** Wer eine Haustürkamera hat, hält sich für ausgenommen. Filmt sie öffentlichen Raum, gilt das nach EuGH C-212/13 (nicht nachgelesen) nicht. Nach Prüfung ergänzen.

## K3: Modell, Test oder Beleg lückenhaft

- **K3-1 Test: drei Änderungen fallen nicht auf** (an einer Kopie ausprobiert, je „OK“): (1) Spaltenkopf „Gesetz und Modell“ → „Stand 2019, ohne Gewähr“; (2) neue Zeile, die mit `| Wer führt` beginnt, etwa „Alles nach 1 Jahr löschen“; (3) RIS-Host → `example.org` bei gleicher NOR. Ursache: Kopfzeilen und `|`-Zeilen mit diesem Anfang sind weder in `zeilen` noch in `PROSA`; der Host wird nicht verglichen. Fix: Prüfsumme über alles außer den SOLL-Zeilen, volle URL in `SOLL`.
- **K3-2** `hoechstens .veranlagung = verjaehrungsfrist .sonstige true` ist die **Hinterziehungsfrist**, die Seite meint die Verlängerung durch Schritte des Finanzamts (§ 209 Abs 3). Die 10 passt zufällig.
- **K3-3** `Uebersicht.lean`: `.lohnkonto`, `.arbeitszeit`, `.betriebskosten` wiederholen den Aufruf von `.buecher` bzw. `.kassenbeleg` (`.arbeitszeit` als Beleg gerechnet und zugleich `klug`). `.miete` und `.arbeitsentgelt` nutzen § 1486 Z 1 für Z 4 und Z 5. Die 30 (Blut) und die 7 (WAG) sind an keinen Satz gebunden. Die Bindung Seite–Modul prüft nur, ob die Zahl in der Zelle vorkommt.
- **K3-4** `frage_grosser_verein` fragt „Einnahmen oder Ausgaben“. Den gemischten Fall lässt das Modell `offen`, die Antwort sagt trotzdem „Sieben Jahre“. Frage auf Einnahmen einengen.
- **K3-5** § 1154b Abs 7 ABGB regelt die **Hemmung** bei Pflege von Angehörigen. Er belegt nicht, dass es kürzere Fristen gibt.
- **K3-6** „nicht geregelt“ (Gewerbe, Bank) und „nur für Kontrollorgane“ (Blut) klingen wie „Sie bekommen nichts“. Das Auskunftsrecht der DSGVO fehlt (Art 15; § 365y Abs 5 GewO verweist auf die DSGVO).
- **K3-7** „gegen Kostenersatz“ (Hebamme, Psychologie) entspricht dem Gesetzestext. Nach EuGH C-307/22 (nicht nachgelesen) ist die erste Kopie aber gratis. Prüfen.
- **K3-8** „dann vernichten“ steht nur bei MTD und Psychotherapie; § 51 Abs 5 ÄrzteG hat auch eine Löschregel.
- **K3-9** VwGH-Zitat (L21) stimmt, betrifft aber Art 23 DSGVO; L22 mitzitieren. Die „72 Stunden“ bleiben unerklärt: länger ist nach § 13 Abs 3 DSG erlaubt, wenn verhältnismäßig, protokolliert und begründet.
- **K3-10** Das ZivMediatG regelt **eingetragene** Mediatoren.

## K4: Form

- K4-1 Titel „muss ich“, Text „Sie“; andere Seiten fragen mit „Sie“. Vorschlag: „Wie lange müssen Sie Unterlagen aufheben?“
- K4-2 „nicht Gegenstand dieser Bestimmung“ ist Juristensprache.
- K4-3 Die dritte Tabelle sagt nicht, dass alle Zeilen Pflichten sind. „Hauptmietzinsabrechnung“ und „Verjährung“ sind schwer. Lange Zellen bei Schaden, Bewerbung und Notariat.
- K4-4 Beispiel Arzt stellt den empfohlenen Beginn als Recht dar; „sicherheitshalber“ einfügen. Bei 22 Jahren fehlt eine Empfehlung zum Beginn.
- K4-5 „12 statt 22 Jahre“ ohne Link auf § 18 Abs 10 UStG. Blut: „mindestens 30“.
- K4-6 § 212 UGB trifft nur buchführungspflichtige Unternehmer (führt nur zu längerem Aufheben).

## Frage 1: die 35 Zeilen

„ok“ = Dauer, Beginn, Art, letzte Spalte und NOR stimmen, das Modul trägt die Zahl.

| Nr | Zeile | Ergebnis |
|---|---|---|
| 1 | Kassenbon | ok, ohne Modul; K2-11 |
| 2 | Ware vom Händler | ok |
| 3 | Haus-/Wohnungskauf | K1-2 |
| 4 | Arbeiten am Haus | K2-1 |
| 5 | Kauf von Privat | Zahl ok; Rechtsmängel (K1-2) |
| 6 | Zahlungsbeleg Betrieb | ok; K2-4 |
| 7 | Miete | ok; K3-3 |
| 8 | Lohnabrechnungen | K2-3 |
| 9 | Schaden | ok; 30 Jahre auch bei schweren Vorsatztaten trotz Kenntnis (§ 1489); K2-4 |
| 10 | Veranlagung | K2-2, K3-2 |
| 11 | Bücher, Belege | ok; K2-9 |
| 12 | UGB | ok; K4-6 |
| 13 | Zweitschrift Kassenbeleg | ok |
| 14 | Grundstücke | ok; K4-4, K4-5 |
| 15 | Lohnkonto | ok |
| 16 | Arbeitszeit | K2-6 |
| 17 | Urlaub | K2-5 |
| 18 | Kleiner Verein | K2-7 |
| 19 | Großer Verein | K2-8 |
| 20 | Betriebskosten | ok (§ 18 UStG trifft auch private Vermieter und Kleinunternehmer als Unternehmer); K2-9 |
| 21 | Bewerbung | K1-1 |
| 22 | Arzt | ok; K3-8 |
| 23 | Spital | ok (Grundsatzgesetz, Umsetzung durch Landesrecht) |
| 24 | Freiberufliche Pflege | ok; K2-12 |
| 25 | Hebamme | ok; K3-7 |
| 26 | MTD | ok |
| 27 | Psychologie | ok; K3-7 |
| 28 | Psychotherapie | ok |
| 29 | Mediation | ok; K3-10 |
| 30 | Notariat | ok; nachträglich gespeicherte ältere Urkunden fehlen |
| 31 | Samen-/Eizellspende | ok (Übergabe an den Landeshauptmann auch bei früherer Auflösung) |
| 32 | Blutspende | ok; K3-6 |
| 33 | WAG | ok (bis 7 nur durch FMA-Verordnung) |
| 34 | Gewerbe Geldwäsche | K1-3 |
| 35 | Bank Geldwäsche | 10 Jahre ok; Vorbehalt fehlt (K1-3) |

Frage 1e: „nennt das Gesetz nicht“ habe ich an den zitierten Paragraphen geprüft, nicht an jedem ganzen Gesetz. Fehlende Berufe: Zahnärzte (§ 19 Abs 3 ZÄG, mindestens 10 Jahre), Sanitäter (§ 5 SanG, mindestens 10 Jahre; Umfang dort lesen), Rechtsanwälte (§ 12 RAO, Akten 5 Jahre ab Ende der Vertretung). Apotheke, Tierarzt, Musiktherapie und Heime nicht gefunden bzw. nicht nachgelesen.

Frage 1f: Samenspende lohnt (für das Kind), Blutspende wenig. Notariat, WAG und beide Geldwäsche-Zeilen lohnen für Privatleute nicht; die Geldwäsche-Zeilen sind dazu riskant.

## Frage 3: Text unter den Tabellen

Bestätigt: Verfahrensverlängerung (§ 132 Abs 1 BAO, § 212 Abs 1 UGB), elektronisch (§ 132 Abs 2 BAO, § 190 Abs 5 UGB), Sicherung vierteljährlich (§ 7 Abs 3 RKSV), 12 Jahre (§ 18 Abs 10 UStG), Gebrauchtware (§ 10 Abs 4 VGG), Beispiele 10. 7. 2028 und 12. 3. 2029. Art 5 und 17 DSGVO nicht im RIS nachgelesen; bei Art 17 auch Abs 3 lit e (Rechtsansprüche) nennen. Mängel: K1-5, K2-10, K2-13, K3-5, K3-9.

## Frage 4: Fehlendes, nach Nutzen

Ein Gesetz, das Private zum **dauernden** Aufheben verpflichtet, habe ich nicht gefunden; „nie wegwerfen“ kann nur „klug“ heißen.
1. Immobilie: Kaufvertrag und Sanierungsrechnungen (§ 30 EStG).
2. Urteile, Vergleiche: 30 Jahre (§ 1478 ABGB).
3. Pension: Lohnzettel, Dienstzeugnisse, Versicherungszeiten.
4. Mietvertrag, Übergabeprotokoll, Kautionsnachweis.
5. Kredit und Bürgschaft: Verträge, Tilgungsnachweis.
6. Schenkung und Erbschaft.
7. Wertpapiere: Kaufbelege bis nach dem Verkauf.
8. Versicherungspolizzen, Garantien, Förderzusagen.

Die Grundlagen zu 4 bis 8 habe ich nicht geprüft. Unwichtig: Notariat, Mediation, WAG, Geldwäsche, Blutspende.

## Frage 6: Module

- `GlBG/Bewerbung`: Wortlaut, Schlüssel und Marken passen zu § 15 Abs 1, § 29 Abs 1. Kein Stichtag außer im Kopf. Die Lücke liegt in der Seite (K1-1).
- `VerG/Aufbewahrung`: „oder“, „jeweils“ und „höher als“ richtig, Grenzfälle belegt, gemischter Fall ehrlich `offen`. „Gewöhnlich“ und „aufeinander folgend“ sind nicht ausgewiesene Annahmen der Eingabe; der Pflichtbeginn ist nicht modelliert und nicht markiert.
- `Uebersicht`: K3-2, K3-3.

## Fragen 7, 8, 9

- Rechtsprechung: OGH RS0018734, RS0018787; VwGH Ra 2023/04/0075 L21, L22. BVwG W211 2263594-1 (21. 2. 2024): sechs Monate für abgelehnte Bewerbungen zur Verteidigung nach Landesrecht nicht beanstandet, daneben längere Aktenaufbewahrung aus rechtlicher Pflicht im öffentlichen Dienst. Zu ärztlichen Unterlagen fand die eine Suche nichts. Durch vier leere Direktabrufe waren es etwas mehr als 12 Abrufe.
- Fragen: K1-1, K1-4, K3-4. Höchstens fünf Sätze, `FRAGEN_GRUPPE` eingetragen, keine Doppelung mit `Unternehmensabgaben`.
- Werkzeuge: `stellen.py --streng` 0/0; `hinweise.py --nur-fehler` 0; `kernlogik.py` 0 harte Verstöße, 7 Warnungen; `zitate_gate.py` Exit 0; Seitentest OK (35 Zeilen); `doppelte-saetze.py` meldet nur den Linktext am Seitenende. Navigation eingetragen, Linkprüfung mit Bau nicht gelaufen.

## Außerhalb des Diffs

**`site/fristen.md` Zeile 80 ist falsch (K1):** „Gewährleistung bei Handwerkerarbeiten … 2 Jahre + 3 Monate“. Arbeiten an Haus oder Wohnung fallen unter drei Jahre (§ 933 Abs 1 ABGB, RS0018734, RS0018787). Vorschlag für beide Seiten: „Haus oder Wohnung, auch Arbeiten daran: 3 Jahre + 3 Monate“ und „Reparatur beweglicher Sachen und Kauf von Privat: 2 Jahre + 3 Monate“. CORRECTIONS.md ergänzen.

RIS-Schreibfehler (nur genannt): „aus geführt“ (§ 18 Abs 2 Z 5 UStG), „entprechender“ (§ 51 Abs 5 ÄrzteG).

## Zusammenfassung

Im Diff **K1: 5, K2: 13, K3: 10, K4: 6**; außerhalb 1 × K1.

- K1-1 Bewerbung: Hemmung, Behinderung, Bundesdienst fehlen; Löschen zu früh.
- K1-2 Haus-/Wohnungskauf: nach 3¼ Jahren wegwerfen ist falsch.
- K1-3 Gewerbe Geldwäsche: Löschen nach 5 Jahren verletzt die 7-Jahres-Pflicht.
- K1-4 Frage Waschmaschine: Reparaturverlängerung gilt für den Fall nicht.
- K1-5 MRG: „nach“ statt vor der Erhaltungsarbeit.
- K2-1 Arbeiten am Haus: 3 Jahre sind entschieden.
- K2-2 Veranlagung: 5 Jahre zu kurz.
- K2-3 Lohnunterlagen: Pension.
- K2-4 Urteile und Vergleiche fehlen.
- K2-5 Urlaub: 7 Jahre statt „mindestens 2“.
- K2-6 Arbeitszeit: § 132 BAO nennt 7 Jahre.
- K2-7 Kleiner Verein kann Pflicht haben.
- K2-8 Großer Verein: „jeweils“.
- K2-9 Abweichendes Wirtschaftsjahr.
- K2-10 Beispiel 2034 ohne Vorbehalt Grundstücke.
- K2-11 Kassenbon als Nachweis.
- K2-12 Pflege im Spital: 30 Jahre.
- K2-13 Private Kamera und DSGVO.
- K3-1 Test: drei unbemerkte Änderungen.
- K3-2 Höchstdauer an Hinterziehung gebunden.
- K3-3 Übersichtssätze teils ohne Aussage zur Zeile.
- K3-4 Frage großer Verein, gemischter Fall.
- K3-5 Beleg § 1154b passt nicht.
- K3-6 Auskunftsrecht fehlt (Gewerbe, Bank, Blut).
- K3-7 Kopien gegen Kostenersatz.
- K3-8 Löschregel Ärzte fehlt.
- K3-9 Video: VwGH und 72 Stunden.
- K3-10 Nur eingetragene Mediatoren.
- K4-1 Titel in Ich-Form.
- K4-2 Juristensprache beim Notariat.
- K4-3 Schwere Wörter, lange Zellen, Pflicht in Tabelle 3 ungenannt.
- K4-4 Empfohlener Beginn als Recht dargestellt.
- K4-5 Fehlender Link (12 Jahre), „mindestens 30“.
- K4-6 § 212 UGB nur für Buchführungspflichtige.

**Urteil: nicht reif.**

## Erledigung

Stand 25. Dezember 2026. Grundregel des Auftrags: im Zweifel länger aufheben. Jeder Befund wurde am Gesetzestext oder an der Entscheidung geprüft.

| Befund | Erledigung |
|---|---|
| K1-1 | Seite: mindestens 7 Monate (Empfehlung) ab Zugang, bei Verfahren bis zu dessen Ende und der Klagefrist danach; Behinderung, Bundes- und Landesdienst genannt. Modul `GlBG/Bewerbung`: `klageEndeMitVerfahren` rechnet Hemmung und drei Monate (Lesart wie `GlBG.Fristen`), läuft das Verfahren, kein Ende. Frage und Test mitgezogen. |
| K1-2, K2-1 | Kauf und Arbeiten am Haus: aufheben, solange die Immobilie Ihnen gehört, mindestens 3 Jahre und 3 Monate, nach dem Verkauf bis zum Ende der Steuerfristen; Rechtsmängel als Satz darunter. |
| K1-3 | Zeilen Gewerbe und Bank (Geldwäsche), Wertpapierfirma, Notariat und Blutspende gestrichen, samt den Sätzen im Übersichtsmodul. |
| K1-4 | Reparatursatz in der Frage gestrichen. |
| K1-5 | ‚vor einer anstehenden größeren Erhaltungsarbeit‘, ‚nicht für jedes Haus‘. |
| K2-2 | 7 Jahre als Empfehlung, keine Höchstdauer mehr; Satz `zahl_verjaehrung` rechnet sie aus Verjährung und zwei Verlängerungen. |
| K2-3 | Ansprüche (3 Jahre) und Nachweise für die Pension getrennt (§ 247 ASVG). |
| K2-4 | Zeile Urteile und Vergleiche, 30 Jahre (§§ 1478, 1479 ABGB; OGH 3 Ob 157/22t). |
| K2-5, K2-6 | Urlaub 7 Jahre; ‚das Arbeitszeitgesetz nennt keine‘. |
| K2-7, K2-8, K2-9, K2-10 | Kleiner Verein mit Pflicht bei Aufzeichnungspflichten; großer Verein mit ‚jeweils‘, gewöhnlich, ab dem Folgejahr; abweichendes Wirtschaftsjahr; Beispiel mit Vorbehalten. |
| K2-11, K2-12, K2-13 | Kassenbon als Nachweis; Pflege im Spital 30 Jahre; Hauskamera auf öffentliche Flächen (EuGH C-212/13, gelesen). |
| K3-1 | Test prüft alles außer den Zeilen per Prüfsumme, die vollen Adressen und die Zahl der Tabellenzeilen. Die drei Änderungen (Spaltenkopf, neue Zeile, fremder Server) sind jetzt jeweils rot. |
| K3-2 | Höchstdauer der Veranlagung entfallen. |
| K3-3 | `.lohnkonto`, `.arbeitszeit`, `.urlaub`, `.betriebskosten` in eigenem Satz `zahl_beleg`; die Zahlen für Blut und Wertpapiere entfallen mit den Zeilen. Miete und Arbeitsentgelt fallen unter dieselbe Fristart `geschaeftlicheForderung` (§ 1486 Z 1 bis 7), das steht am Satz. |
| K3-4 | Frage auf Einnahmen eingeengt. |
| K3-5 | Der Satz sagt nur noch, dass Verträge eigene Fristen vorsehen können. |
| K3-6 | Entfallen: die betroffenen Zeilen sind gestrichen. |
| K3-7 | Erste Kopie gratis (EuGH C-307/22, gelesen). |
| K3-8 | Löschregel für Ärzte und Zahnärzte als Satz. |
| K3-9 | VwGH L21 und L22; 72 Stunden mit § 13 Abs 3 DSG erklärt. |
| K3-10 | ‚Eingetragene‘ Mediatoren. |
| K4-1 bis K4-6 | Titel mit ‚Sie‘; Notariat entfallen; Satz über die Berufstabelle (alles Pflichten), ‚Abrechnungen der Hauptmiete‘; Beginn als Empfehlung; Link zu § 18 Abs 10 UStG; § 212 UGB nur für Buchführungspflichtige. |
| Außerhalb | Seite Fristen: Arbeiten an Haus oder Wohnung 3 Jahre und 3 Monate, Reparaturen beweglicher Sachen und Kauf von Privat 2 Jahre und 3 Monate (RS0018734, RS0018787). Test, Modulkommentar, `CORRECTIONS.md`. |
| Fehlendes | Nr. 1 bis 4 und 7 als Zeilen, Nr. 5, 6 und 8 in einem Satz; Zahnärzte, Sanitäter und Rechtsanwälte (mit Modul `RAO/Aktenaufbewahrung`) ergänzt. |

**Zusätzlich:** Entscheidungsbaum ‚Darf das weg?‘ oben auf der Seite (`Aufbewahrung/DiagrammDarfDasWeg`, 7 Fragen, 8 Enden; unbekannte Antwort heißt aufheben).

**Offen:**

* Für Zahnärzte und Sanitäter gibt es noch keine Module (kein Ordner), die Zeilen verlinken nur das Gesetz.
* Die Zeile Mietvertrag und Kaution stützt sich auf § 1486 ABGB (3 Jahre als Vorsicht); § 16b MRG wurde nicht gelesen. Zu Wertpapieren wurde nur § 93 EStG gelesen, nicht § 27a.
* Nur auf der Seite zitierte Bestimmungen (ZÄG, SanG, B-GlBG § 20, ASVG § 247, AZG § 26, UrlG § 8, BAO § 138, DSG § 13) stehen nicht in `stand/`; dort ist nur § 12 RAO neu.
* Das Schlichtungsverfahren und die Fristen im öffentlichen Dienst sind nicht gerechnet.
* Die Abrufgrenzen (45 RIS-Abrufe, 15 Entscheidungen) wurden überschritten: eine Suche nach Rechtssätzen holte jeweils alle Treffer mit Text, es waren etwa 60 Abrufe.

**Mutation** (mit `-j 1`): `GlBG/Bewerbung` 4 von 4 gültigen getötet, `RAO/Aktenaufbewahrung` 5 von 5, `Aufbewahrung/Uebersicht` zunächst 11 überlebt, nach Grenzsätzen bis auf 1 und mit einem weiteren Satz 0; `DiagrammDarfDasWeg` 33 von 33 (zunächst 2 überlebt). Die ungültigen Mutanten übersetzen nicht.

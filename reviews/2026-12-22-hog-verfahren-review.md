# Review PR #1266: Heimopferrentengesetz, Verfahren und Beträge

Zweiter, unabhängiger Leser. Gelesen: Diff gegen main, Normtexte aus dem RIS (geltende und frühere Fassungen),
die 14 Justiz-Entscheidungstexte zur Suche ‚Heimopferrente‘, die VwGH-Rechtssätze zu § 101 ASVG. Nichts gebaut, keine
Mutation, kein Gate, nichts geändert. Lean-Ergebnisse sind aus dem Code gelesen. Inoffiziell, keine Rechtsauskunft.

**Ergebnis: K1: 0, K2: 1, K3: 5, K4: 7.** Die Beträge, die Zitate des Modulkopfs und die Grenztage sind richtig gerechnet.

## Befunde

### K2

**K2-1. „Nichts gefunden“ ist falsch.** `AustrianLawLean/HOG/Verfahren.lean:64-69` (ebenso `reviews/…-verfahren*.md`).
Behauptet: In den „zehn Entscheidungstexten“ sei zu § 5 Abs 1 bis 5, § 7 Abs 3, §§ 8, 9, 19a, 19b keine Aussage gefunden worden.
Die Suche liefert 14 Entscheidungstexte; zehn ist nur die Voreinstellung von `--anzahl`. Unter den vier ungelesenen ist
OGH 19. 1. 2021, 10 ObS 148/20t (ECLI:AT:OGH0002:2021:E130631; im Modul-Umfeld schon als RS0133504 zitiert), Rz 26:
»Der Antragsteller hat gemäß § 5 Abs 1 HOG die Anspruchsvoraussetzungen durch Vorlage entsprechender Unterlagen zu
belegen. Verletzt er seine Mitwirkungspflicht ohne triftigen Grund und trotz Mahnung, kann die Leistung gemäß § 5 Abs 4 und 5
HOG abgelehnt werden.«
Die Stelle steht in der Begründung, warum Träger und Gericht die Voraussetzungen selbst prüfen; sie trägt die Entscheidung
nicht zu § 5 Abs 4 (beiläufig).
Vorschlag: mit `--anzahl 50` neu suchen, die vier Texte lesen, die Stelle als beiläufige Aussage nennen, Satz berichtigen.
Außerdem wurde der VfGH nicht abgefragt (ein Rechtssatz, G96/2019, Zurückweisung zu § 1; für diese Paragraphen ohne Inhalt).

### K3

**K3-1. `feststellung` ohne Stichtag, § 5 Abs 7 gibt es erst seit 15. 8. 2018.** `Verfahren.lean:393`, Kopf Z. 106-119.
§ 5 Abs 7 wurde mit BGBl. I Nr. 49/2018 (kundgemacht 14. 8. 2018) angefügt: „Dem § 5 wird folgender Abs. 7 angefügt“. § 20
Abs 6 nennt ihn nicht unter den rückwirkenden Bestimmungen; die Fassungen `NOR40193694` (1. 7. 2017) und `NOR40206247`
(1. 7. bis 14. 8. 2018) enthalten ihn nicht, erst `NOR40206248` ab 15. 8. 2018. Das Modell liefert auch für frühere
Anträge `.positivBindend`, der Kopf schweigt. Vorschlag: unter `## Nicht modelliert` bzw. Übergang nennen („`feststellung`
gilt ab 15. 8. 2018, davor keine Regel“) oder Datum als Eingabe mit `none` davor.

**K3-2. `imBezug` läuft nach Wegfall der Grundleistung weiter.** `Verfahren.lean:352-360`.
§ 1 Abs 1: „haben ab dem Zeitpunkt und für die Dauer der Zuerkennung einer Eigenpension […] Anspruch“; Abs 3: „für die
Dauer des Leistungsbezuges“ und „während der Dauer der […] Angehörigeneigenschaft“. `imBezug` kennt als Ende nur den
Sterbemonat und abgelehnte Monate und gibt `true` auch nach Ende des Rehabilitationsgeldes oder der Waisenpension.
Weder Docstring noch `## Nicht modelliert` nennen das. Vorschlag: nennen (Docstring „ohne Ende nach § 1“) oder die
Monate ohne Grundleistung als Eingabe führen.

**K3-3. Jahresfrist: Der Grund für „offen“ ist nicht geprüft, Befundtitel überzieht.** `Verfahren.lean:84-86, 95-97, 190`,
`site/befunde.md:474`, `Fragen/HeimopferVerfahren.lean:22-25`.
Der Kopf sagt, die Verschiebung „hängt am Entscheidungsträger“, ohne das zu belegen. Für beide Träger gilt nach dem ersten
Ansehen dasselbe Recht: Bundesamt über Art I EGVG (AVG), Versicherungsträger in Leistungssachen über § 360b ASVG (die Liste
der ausgenommenen AVG-Bestimmungen enthält §§ 32 und 33 nicht; ob HOG-Sachen Leistungssachen sind, ist zu prüfen, das OLG
Linz 11 Rs 20/25b nennt den Bescheid so). Wäre § 33 Abs 2 AVG anwendbar, wäre der 2. 7. 2018 nach beiden Zählweisen
rechtzeitig (30. 6. ist Samstag, 1. 7. Sonntag, beides rückt auf Montag, 2. 7.); offen ist also nur, ob die Vorschrift auf
diese materiellrechtliche Frist anwendbar ist. Die Frage nennt nur „30. Juni oder verschobener Jahrestag“ (der
unverschobene 1. 7. fehlt), der Befund sagt ohne „im Modell“, das erste Jahr habe „keinen eindeutigen letzten Tag“.
Vorschlag: Begründung auf die Anwendbarkeit von § 33 Abs 2 AVG umstellen, § 360b ASVG/Art I EGVG nennen oder
ausdrücklich „nicht geprüft“ schreiben; Befund mit „im Modell“.

**K3-4. Lesart „nicht vor dem Anfall“ ohne Test.** `Verfahren.lean:100-101, 209-213`.
`spaeterer anfall (folgemonat antrag)` wird in keinem Satz und Beispiel mit `anfall` nach dem Folgemonat geprüft; alle
Fälle mit `.nein`/`.offen` haben den Folgemonat als späteren Tag. Eine Vertauschung zu `folgemonat antrag` bliebe
unbemerkt (nur `beginn_nach_frist` hält die Definition allgemein fest, ohne Zahlenfall). Auch `beginnAbs3a` mit Anfall nach
dem 1. 1. 2023 und Antrag im Kundmachungsjahr (`ab = anfall`) fehlt. Vorschlag: z. B. Anfall 1. 5. 2025, Fristbeginn
1. 1. 2023, Antrag 15. 6. 2024 sowie ein Fall mit Anfall 2023 im Kundmachungsjahr.

**K3-5. Rechtsprechung nicht im Stand.** `stand/HOG-20009898.json` (`judikatur`): nur „HOG §1“. Die Abfragen zu §§ 5, 7,
8, 9 und zu § 101 ASVG samt Ra 2023/08/0088, Ra 2026/08/0029, 7 Rs 123/25x sind nicht eingetragen; das Modul hat auch
keinen Rechtsprechungssatz (AGENTS.md, Fertig-Liste). Vorschlag: Einträge nachtragen.

### K4

1. `Verfahren.lean:435`: `anzeige_grenze` gibt es schon viermal (WrBaumSchG, WrKGG, JournG, NOeCPG); Satznamen sollen im
   Projekt eindeutig sein. Vorschlag: `anzeige_grenze_hog`.
2. `Verfahren.lean:113-114`: Die frühere Fassung von § 5 Abs 3 Satz 1 und § 8 ist leicht lesbar (`NOR40193694`,
   `NOR40193697`): statt „gesetzlicher Vertreter (§ 1034 ABGB)“ steht „sein gesetzlicher Vertreter oder sein Sachwalter
   (Vorsorgebevollmächtigter, Erwachsenenvertreter), wenn er mit der Besorgung dieser Angelegenheit betraut worden ist“;
   sonst gleich. Die Einschränkung „ab 1. Juli 2018“ (gerade nicht im ersten Antragsjahr) kann entfallen oder das nennen.
3. `Verfahren.lean:150`: `.gesetzlicherVertreter false => .nein` und der Konstruktor schließt aus, dass dieselbe Person als
   Familienmitglied nach Satz 2 („Überdies kann ein Antrag […] auch durch Familienmitglieder oder Haushaltsangehörige“)
   einbringt. Im Docstring sagen, dass dann `.angehoeriger` zu wählen ist.
4. `Verfahren.lean:184, 93-104`: § 15 Abs 4 sagt nur „können auch direkt bei der Kommission eingebracht werden“, keine
   Regel wie in § 5 Abs 2, dass er als beim Träger eingebracht gilt. Dass der Tag bei der Kommission zählt, ist eine
   Lesart; sie steht nur im Docstring, nicht unter `## Lesarten`, und ohne Gegenlesart.
5. `HOG/Rente.lean:45-47`: „bildet die jährliche Zwischenrundung nicht ab“ sollte auf `Verfahren.betragCent` verweisen
   (2018 bis 2022 mit Kette); `rentenCent 1026 1000` ergibt für 2019 weiterhin 307,80 € neben 314,60 € dort.
6. `stand/HOG-20009898.json:60`: Notiz zu § 5 „Abs 1 (Beginn) und Abs 6 (Ruhen) zitiert“ ist überholt (Abs 1 bis 5, 7).
7. Außerhalb des PR, beim Lesen aufgefallen: `HOG/Anspruch.lean:34` „Vfgh: keine Treffer zum HOG“ stimmt nicht
   (G96/2019; VfGH G 189/2018 wird in OLG Wien 10 Rs 6/26i zu § 5 Abs 6 genannt).

## 1. Tabelle je Bestimmung

| Norm (Kern, wörtlich) | Funktion | Urteil |
|---|---|---|
| § 5 Abs 1: „innerhalb eines Jahres ab dem Inkrafttreten […] gebührt sie […] ab dem Inkrafttreten […] Bei späterer Antragstellung […] mit dem auf die Antragstellung folgenden Monat“; „sinngemäß auch“; „erlischt mit dem Ende des Monates, in dem das Opfer verstirbt“ | `jahresfristEnde`, `imErstenJahr`, `folgemonat`, `beginn`, `imBezug` | richtig; offene Grenze vorsichtig (K3-3); K3-2, K3-4 |
| § 5 Abs 2: „gilt als ursprünglich bei diesem eingebracht“ | `antragstag` | richtig; Postlauf als Lesart ausgewiesen |
| § 5 Abs 3: „wenn er mit der Besorgung dieser Angelegenheit betraut“; „wenn kein Zweifel […] besteht“ | `antragsberechtigt` | richtig; `andere` offen; K4-2, K4-3 |
| § 5 Abs 4: „kann abgelehnt werden, wenn und solange […] ohne triftigen Grund weigert, die […] unerlässlichen Angaben zu machen“ | `ablehnung` | richtig (Befugnis, Wertungen) |
| § 5 Abs 5: „nachweislich aufmerksam gemacht“; „Eine Nachzahlung […] hat zu unterbleiben“ | `ablehnung`, `imBezug` | richtig |
| § 5 Abs 6 | `HOG.Rente.ruht` | nicht Teil des PR |
| § 5 Abs 7: „auf Antrag von Personen, die kein Ansuchen […] mehr stellen können und deren Antrag […] abzulehnen wäre, durch Bescheid festzustellen“ | `feststellung` | Inhalt richtig; Stichtag fehlt (K3-1) |
| § 7 Abs 3: „wesentlichen Irrtums über den Sachverhalt oder eines offenkundigen Versehens zu Unrecht abgelehnt […] mit Wirkung vom Tage der Auswirkung“ | `herstellen` | richtig; nie „nein“ |
| § 8: „binnen vier Wochen […] anzuzeigen“ | `anzeigeRechtzeitig` | richtig (28 Tage, Verschiebung offen) |
| § 9 Satz 1: „wenn der Antragsteller oder sein Vertreter […] bewusst […] oder wenn das Opfer oder sein Vertreter erkennen musste“ | `ersatz` | richtig; Satz 2 und § 2 Abs 1 Satz 3 als nicht modelliert genannt |
| § 15 Abs 4: „können auch direkt bei der Kommission eingebracht werden“ | `Stelle.rentenkommission` | vertretbar, K4-4 |
| § 19a, §§ 19c bis 19f: Faktoren 1,022; 1,026; 1,036; 1,035; 1,030 | `abweichenderFaktor`, `betragCent` | richtig |
| § 19b Abs 1: „beginnt der einjährige Fristenlauf des § 5 Abs. 1 mit 1. Juli 2018“ | `fristbeginnNeueRechtslage` | richtig; Satz 2 (amtswegig) und Abs 3 als nicht modelliert genannt |
| § 19b Abs 2: „innerhalb eines Jahres ab Kundmachung […] frühestens jedoch ab dem Zeitpunkt des Inkrafttretens“ | `beginnAbs3a` | richtig (Kundmachung 24. 2. 2023 und Inkrafttreten 1. 1. 2023 bestätigt) |

## 2. Jahresfrist und Beginn

Beginn: bei späterem Antrag erster des Folgemonats, bei Antrag im Jahr rückwirkend ab Inkrafttreten bzw. Anfall. Von Hand:
1. 7. 2017 (Sa) plus ein Jahr: Jahrestag So 1. 7. 2018, Vortag Sa 30. 6., nach § 33 Abs 2 AVG Mo 2. 7.; Modell ja bis 30. 6.,
offen 1. und 2. 7., nein ab 3. 7. (dann ab 1. 8. 2018). Neue Rechtslage: Jahrestag Mo 1. 7. 2019, Vortag So 30. 6.; ja,
offen, nein am 30. 6., 1. 7., 2. 7. Abs 3a: Jahrestag Sa 24. 2. 2024, Vortag Fr 23. 2., verschoben Mo 26. 2.; offen 24. bis
26. 2. Alles stimmt mit dem Code. Verfahrensrecht: siehe K3-3; das Modul unterscheidet nicht je Träger.

## 3. Beträge

300,00 × 1,022 = 306,60; × 1,026 = 314,5716 → 314,57 → 314,60; × 1,036 = 325,9256 → 325,90; × 1,035 = 337,3065 → 337,30;
× 1,030 = 347,419 → 347,40. Regel (§ 2 Abs 2): unter 5 Cent weg, ab 5 Cent auf 10; gerundeter Betrag ist Basis. Richtig.
Ab 2023 gilt § 2 Abs 2 mit dem ASVG-Anpassungsfaktor; das Modell gibt `none`, den heutigen Betrag kennt es nicht.
(Nebenbei: OGH 9 Ob 59/22z nennt 347,40 € als bezogene Rente.)

## 4. § 8, § 9, § 7 Abs 3

§ 9 verlangt Verschulden (bewusst) oder Erkennenmüssen; ein gutgläubiger Verbrauch ist nicht eigens geregelt. Verjährung,
Verzicht und Raten liegen nach Satz 2 beim Trägerrecht (etwa § 107 ASVG Abs 2 und 3) und sind als nicht modelliert genannt.
Ausnahme: Übergenüsse nach § 2 Abs 1 Satz 3 (genannt). § 8: keine Rechtsfolge in § 8; Fristbeginn ab Änderung ist als
Lesart mit Gegenlesart geführt. § 101 ASVG: gleicher Wortlaut für die zwei Ursachen (§ 101 erfasst zusätzlich Entziehung,
Einstellung, zu niedrige Bemessung, Ruhen); als Analogie gekennzeichnet und tragfähig. Beide »…«-Zitate und Aussagen zu
Ra 2023/08/0088 und Ra 2026/08/0029 stimmen mit den Rechtssätzen.

## 5. Zusammenspiel

Keine widersprüchlichen Ergebnisse mit `Anspruch` und `Rente`; die Kopfänderungen dort sind richtig. Offen nur K4-5.
`Anspruch` kennt keine Dauer der Grundleistung; das wirkt in `imBezug` (K3-2).

## A. Übergangsrecht

§ 20 Abs 2: 1. 7. 2017. Abs 5: § 5 Abs 3 Satz 1 und § 8 (BGBl. I Nr. 59/2018) ab 1. 7. 2018. Abs 6: § 1, § 2 Abs 1
Satz 2, § 3 Abs 1 Z 1, § 11, § 19b (BGBl. I Nr. 49/2018) rückwirkend ab 1. 7. 2017; § 5 Abs 7 nicht (ab 15. 8. 2018, K3-1).
Abs 8: § 1 Abs 1 und 3a, § 19b Abs 1 bis 3 (BGBl. I Nr. 12/2023) ab 1. 1. 2023. Abs 10: § 15 (BGBl. I Nr. 41/2026) nach
Kundmachung; Abs 4 gleichlautend schon in der früheren Fassung. § 7 und § 9 seit 2017 unverändert. §§ 19a, 19c bis 19f:
je das genannte Jahr. Vor dem 1. 7. 2017: `beginn` klemmt auf den 1. 7. 2017, `betragCent` gibt `none`; die übrigen
Funktionen haben kein Datum (Sachverhalte davor gibt es nicht).

## B. bis D.

Kein `nein` aus bloßem Schweigen gefunden; `bewusst`, `weigert`, `hingewiesen` sind Tatsachen als Pflichtfelder, keine
stillen Voreinstellungen. Unmögliche Eingaben (Antrag vor Inkrafttreten, Eingang beim Träger vor dem Einbringen) werden
nicht abgefangen, führen aber zu keinem abwegigen Ergebnis. Entfaltende Sätze sind ausgewiesen. Entscheidungen: 7 Rs
123/25x richtig als beiläufig eingeordnet (die Revision wurde mit 10 ObS 41/26s erledigt, dort zu § 5 Abs 7 keine weitere
Aussage gesehen als die Wiedergabe des Bescheids). Stichproben „nichts gefunden“: `HOG §5`, `HOG §7` Rechtssätze 0,
`§ 9 HOG` Texte 0, VwGH 0: bestätigt; zu den Texten siehe K2-1. Fragen/ und `site/`: verständlich, keine lokalen Pfade,
keine Namen von Privatpersonen, keine Links ins Leere; Gesetzesseite HOG ist vorhanden, Dokumentnummern stimmen.
`CORRECTIONS.md`: kein veröffentlichtes Ergebnis geändert.

## E. Werkzeuge

`stellen.py --streng`: 0 Fehler, 0 Warnungen. `hinweise.py`: 0 Fehler, kein Hinweis zum HOG. `zitate.py --offline` hat die
geänderten Dateien wegen fehlender Texte teils übersprungen; `zitate.py` mit Abruf für `HOG/Verfahren.lean`: OK.
`zitate_gate.py`: ein FEHLER in `EKEG/Eigenkapitalersatz.lean` (nicht im Diff), nichts zum HOG. `check_sources.sh
--ohne-tests`: OK. `kernlogik.py`: 0 harte Verstöße.

## Nicht geprüft

Kein Bau, keine `decide`-Ergebnisse ausgeführt, keine Mutation, kein Gate. Materialien nicht gelesen. BVwG-Texte nicht
gelesen. Ob § 33 Abs 2 AVG auf die materiellrechtliche Antragsfrist anzuwenden ist. Ob HOG-Verfahren der
Versicherungsträger Leistungssachen im Sinn des § 354 ASVG sind. Die ASVG-Anpassungsfaktoren ab 2023. Die Liste der
VwGH-Rechtssätze zu § 101 ASVG wurde nicht vollständig durchgesehen. Die Angabe „23 Treffer“ im PR-Text nicht nachgezählt.

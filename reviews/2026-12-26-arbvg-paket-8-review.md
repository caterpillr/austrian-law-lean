# Review ArbVG Paket 8 (Branch arbvg-8 gegen main, Stand 1a660ec70)

Inoffiziell, keine Rechtsauskunft. Bericht eines KI-Agenten der Maintainer.

Nur gelesen. Nichts gebaut: Alle „Modell gibt“-Aussagen sind aus dem Code gelesen, nicht ausgeführt.

## Ergebnis
Nicht reif zum Mergen. Die Zuordnung der Stellen stimmt (nur drei Schlussteile offen), die Aussage „vollständig erfasst“ aber nicht: Mehrere Marken stehen an Funktionen, die den Satz nicht oder nur zum Teil rechnen.

## Fragen, kurz
- § 105 Abs 3b Satz 3, hält `offen`? Nicht so. Es fehlt die Übergangsregel (K1-1), und das OLG Linz wurde nicht gefunden (K1-1).
- `stand/`: nur ergänzt, kein Eintrag entfernt (Diff); `verify/check_sources.sh --ohne-tests` OK.
- Abdeckung: 2137 Stellen, 3 ohne Nennung. „Vollständig erfasst“: nein (Markentabelle).
- Widersprüche: ja, K1-2, K1-3, K1-4, K2-1.
- CORRECTIONS-Zeile § 96 Abs 1 Z 4: am Gesetzestext richtig und ausreichend; keine weiteren Aufrufer von `akkordentgelt` gefunden.

## K1: falsches Rechtsergebnis

### K1-1 Einstellung vor dem 1. Juli 2017 nicht unterschieden
`ArbVG/Kuendigungsschutz105.lean` `personBeiAlter`, `beruecksichtigungAlter`; `Fragen/Kuendigungsverfahren.lean` `frage_kuendigung_im_alter`.
§ 272 Abs 31: „§ 105 Abs. 3b letzter Satz in der Fassung des Bundesgesetzes BGBl. I Nr. 37/2017 gilt für Arbeitnehmer, die nach dem 30. Juni 2017 eingestellt werden.“
Vorfassung (RIS, Stand 1. 6. 2016): „Dies gilt für Arbeitnehmer, die im Zeitpunkt ihrer Einstellung das 50. Lebensjahr vollendet haben, erst ab Vollendung des zweiten Beschäftigungsjahres im Betrieb oder Unternehmen, dem der Betrieb angehört.“
Beispiel: 2015 mit 52 eingestellt. Modell: `gewoehnlich` und `offen`. Richtig: seit 2017 besondere Berücksichtigung und die Hürde. Auch der Kopftext „die der geltende Satz 3 nicht mehr enthält“ verschweigt, dass die alte Regel weitergilt.
Rechtsprechung dazu: OLG Linz 11 Ra 46/25a (23. 2. 2026) wendet wegen Einstellung vor dem 1. 7. 2017 die Änderung nicht an. OLG Linz 11 Ra 27/25g (23. 7. 2025), Einstellung 2018, sagt, eine besondere Berücksichtigung „nach § 105 Abs 3b Satz 1 und 2 ArbVG“ finde nicht statt (Zusatzbegründung; Satz 1 damit mitgenannt). Das spricht für die weite Lesart; OGH dazu nicht gefunden.
Vorschlag: Einstellungsdatum als Eingabe, beide Regeln, Grenztest 30. 6./1. 7. 2017; OLG in Kopf und Spannung; Antwort anpassen.

### K1-2 Tätigkeitsdauer: vier Jahre und Covid fehlen
`ArbVG/Wahlvorbereitung55.lean` `taetigkeitsAblauf`, `angefochtenerFuehrtBis`.
§ 272 Abs 30: Die fünf Jahre „gelten für Organe der Arbeitnehmerschaft, deren Konstituierung nach dem 31. Dezember 2016 erfolgt.“ § 170 Abs 1: Eine Tätigkeitsdauer, „die im Zeitraum von 16. März 2020 bis 31. Oktober 2020 endet, verlängert sich“.
Beginn 1. 6. 2016: Modell 1. 6. 2021, richtig Ablauf 1. 6. 2020 und dann Verlängerung. `Zentralorgane76.arbvgZbrDauer`, `Konzernvertretung88a` und `Fortdauer62b.arbvgEnde2020` rechnen beides.
Vorschlag: diese Bausteine verwenden.

### K1-3 `kuendigungNachAufnahme` schiebt die Kündigungsfrist
`ArbVG/Betriebsvereinbarung97.lean`, § 31 Abs 7 Satz 2: „unter Einhaltung einer einmonatigen Kündigungsfrist“.
Zugang 30. 4. 2026: Modell 1. 6. 2026 (30. 5. ist Samstag). Im Review zu Paket 1 (K1-1) wurde entschieden, dass eine Kündigungsfrist des ArbVG nicht still nach § 33 Abs 2 AVG verschoben wird (RS0028167, RS0028862 als Analogie); `Betriebsvereinbarung.fruehesterKuendigungstermin` rechnet beide Lesarten.
Vorschlag: beide Lesarten, sonst `offen`; Grenztest.

### K1-4 Weiterführen nach Ungültigerklärung widerspricht Paket 2
`Wahlvorbereitung55.fruehererFuehrtBis`, § 61 Abs 2: „höchstens jedoch bis zum Ablauf von drei Monaten“.
Erklärung 2. 5. 2026: Modell 3. 8. (2. 8. ist Sonntag). `Zentralorgane76.arbvgZbrWeiterfuehren` rechnet dieselbe Regel (§ 82 Abs 1 verweist darauf) ohne Verschiebung: 3. 8. `nein`. Auch den Tag der neuen Konstituierung behandelt Paket 2 als `offen`, hier gilt er still als letzter Tag.

### K1-5 Abgewiesene Anfechtung beendet angeblich die Tätigkeit
`Wahlvorbereitung55.angefochtenerFuehrtBis`: Bei jeder `rechtskraft` endet die Tätigkeit an diesem Tag. § 61 Abs 2a regelt nur die Fortsetzung „bis zur rechtskräftigen Entscheidung“; wird die Klage abgewiesen, bleibt der Betriebsrat regulär im Amt. Der Ausgang des Verfahrens ist keine Eingabe.
Vorschlag: Ausgang als Eingabe (abgewiesen: fünf Jahre).

### K1-6 Freistellung im Zentralbetriebsrat übergeht Abs 2
`Betriebsratsmandat115.zentralbetriebsratFreistellung`. § 117 Abs 3: Betriebe, „in denen eine Freistellung von Betriebsratsmitgliedern gemäß Abs. 1 und 2 nicht möglich ist“; Abs 2: bei getrennten Betriebsräten gelten die Zahlen je Gruppe.
Betriebe mit 100+100 (getrennt), 150, 150: Modell zählt nur 300 und gibt `false`; keiner hat eine Freistellung, zusammen 500: richtig `true`.

### K1-7 Übergang ohne Verlangen: `nein`, obwohl Satz nicht gerechnet
`Informationsrechte91.konzernAufschluss`, Marke p108/abs2a/satz1: „Die Informations- und Beratungspflicht des Betriebsinhabers gemäß Abs. 1 und 2 gilt insbesondere auch für die Fälle des Überganges, …“
Die Funktion hat keine Eingabe für Übergang, Verselbständigung, Zusammenschluss oder Aufnahme und gibt ohne Verlangen `nein`, obwohl nach Abs 1 ohne Verlangen zu informieren ist. Der Doc-Text behauptet, sie beantworte das.

### K1-8 Vorläufiger Aufschluss für jeden Betrieb
`Informationsrechte91.vorlaeufigerAufschlussSchuldig`: keine Betriebsart, keine Zahl. § 108 Abs 3 Satz 2 („Geschieht dies nicht …“) hängt an Satz 1 (30 bzw. 70 Arbeitnehmer, Industrie und Bergbau). Sonstiger Betrieb mit 10 Arbeitnehmern: Modell `true`, obwohl `Mitwirkung.jahresabschlussUebermitteln` `false` sagt.

## K2: Typ, Umkehrschluss, Widerspruch, Antworten

- **K2-1** `Betriebsvereinbarung97.sorteNach97`: Bei Z 24/§ 96a wird `kvOderSatzungRegelt` nicht beachtet (`z24 true ja` gibt `erzwingbar`), bei Z 1 bis 6a gibt dieselbe Lage `offen`. § 96a Abs 2 Satz 2: „Im übrigen gelten §§ 32 Abs. 2 und 97 Abs. 2 sinngemäß“, samt „insoweit eine Regelung durch Kollektivvertrag oder Satzung nicht vorliegt“.
- **K2-2** `Informationsrechte91.mitteilungFuerBeiziehungSchuldig`: Voraussetzung `eigeneBeiziehungGeplant` steht so nicht in § 92 Abs 2 Satz 2 („haben einander gegenseitig rechtzeitig Mitteilung zu machen, um dem anderen Teil die Beiziehung seiner Interessenvertretung zu ermöglichen“). Ohne eigene Pläne gibt das Modell `false`.
- **K2-3** `Kuendigungsschutz105.rechtzeitigBeiGericht`: § 105 Abs 4a gilt nur, wenn „der Arbeitnehmer“ klagt. Die Funktion nimmt jede `AnfechtungsFrist`, auch die des Betriebsrats, und gibt bei örtlicher Unzuständigkeit `innerhalbDerFrist`. Vorschlag: `Anfechtender` als Eingabe.
- **K2-4** `Fragen/Kuendigungsverfahren.frage_kuendigung_im_alter`: „Ja“ ohne die Bedingungen, die alles kippen: Zustimmung des Betriebsrats (Abs 6), sechs Monate, zwei Wochen Klagefrist. Falsche Entwarnung. `Kuendigungsanfechtung.sozial` gäbe bei Zustimmung `ausgeschlossenDurchZustimmung`.
- **K2-5** `frage_entlassung_mit_zustimmung`: „Kann ich sie trotzdem anfechten? Ja“ ohne die Frist (zwei Wochen ab Zugang; Arbeitnehmer nach Zustimmung, § 106 Abs 2 Satz 3 mit § 105 Abs 4). Wer das nicht weiß, verliert den Anspruch.
- **K2-6** `Betriebsvereinbarung97.abredeBeschraenktBv`: Name sagt „Abrede beschränkt die BV“, `ja` heißt aber, die Abrede ist nicht ausgeschlossen (`ja ja = nein`). Außerdem gilt eine „aufhebende“ Abrede immer als ungünstiger, obwohl günstigere nach Satz 2 gelten. Vorschlag: umbenennen oder streichen (`einzelvereinbarungGilt` genügt).
- **K2-7** `Informationsrechte91.umstellungsinfoGeeignet`: eine unterbliebene Beratung macht die Information „ungeeignet“. Satz 2 nennt zwei Pflichten.
- **K2-8** `Informationsrechte91.informationBeiBeratung`: `nein`, wenn keine Beratung „fällig“ ist; § 92 Abs 1 Satz 1 verlangt die Information „dabei“, also bei jeder Beratung. Der Doc-Text spricht vom Abstand aus `beratungsAbstandMonate`, den die Funktion nicht prüft.
- **K2-9** `Informationsrechte91.vertreterErsuchen`, `konzernAufschluss`: „erhebliche Auswirkung“ wird auch von der Betriebsänderung verlangt. Der Relativsatz lässt beides zu; Gegenlesart nicht genannt.
- **K2-10** `Betriebsvereinbarung97.gegenstandZulaessig97 .z16`: „nicht nur für einzelne“ und „nicht unter § 96 Abs 1 Z 4“ treffen auch Gewinnbeteiligungssysteme; nach dem Satzbau betreffen sie die Prämien und Entgelte.
- **K2-11** `Betriebsratsmandat115.verschwiegenheit` und `massnahmeUnzulaessig`: `nein` schließt mehr aus, als § 115 sagt (andere Pflichten, andere Verbote). `Informationsrechte91.sachverstaendigeBeiziehbar`: `nein` außerhalb der Änderungsberatung, dazu sagt Abs 1a nichts.
- **K2-12** `Mitwirkung.betriebsaenderung`, jetzt mit Marken p109/abs1/z1 bis z7: verlangt außer bei Verlegung die Wertung `ausmass`; der Text verlangt „von erheblicher Bedeutung“ nur in Z 6. Altbestand, durch die Marken aber als gerechnet ausgewiesen.

## K3: fehlende Prüfung, Marken

- **K3-1** Falsche oder halbe Marken: siehe Tabelle. Vorschlag: falsche entfernen, halbe rechnen oder mit Grund als nicht modelliert nennen.
- **K3-2** `OrganBildung40.angenommen .gemeinsamerBetriebsrat 0 0 0 = true`; `beschlussfaehig` mit 0 Stimmberechtigten `true`; mehr Anwesende als Berechtigte und mehr Ja- als abgegebene Stimmen werden entschieden.
- **K3-3** `Kuendigungsschutz105.entlassungPflichtOffen`: „unverzüglich“ wird nicht geprüft (Verständigung Monate später gibt `false`); der Doc-Text nennt einen Tag `heute`, den es nicht gibt. `beruecksichtigungAlter nein true` (unmöglich) wird entschieden.
- **K3-4** `@nicht-modelliert p30/abs3`: Die Übermittlung ist eine rechenbare Pflicht; die gleichartige aus § 32 Abs 4 Satz 2 wird gerechnet (`offenNachErloeschen`). Die übrigen neuen Zeilen (Soll-Bestimmungen, Kann-Verweise, p109/abs2, p120/abs2) tragen.
- **K3-5** `Betriebsvereinbarung97.bestimmungVerbindlich` hat keinen Tag: `.ab d` gibt auch vor `d` `ja`.

- **K3-6** `Betriebsratsmandat115.verschwiegenheit` und Kopf: Die fünf Treffer zu § 115 Abs 4 blieben ungelesen. RS0051257 (OGH 4 Ob 91/78) ergänzt das Ergebnis: »Die Geheimhaltungspflicht nach § 115 Abs 4 ArbVG wird nicht verletzt, wenn ihre Einhaltung mit der Interessenvertretungsaufgabe des Betriebsrates derart kollidieren würde, daß der Nachteil für die Belegschaft schwerwiegender wäre, als der Nachteil für den von der Nichteinhaltung der Geheimhaltungspflicht Betroffenen.« Das Modell kennt diese Abwägung nicht und nennt sie nicht. RS0051253 (gegenüber jedermann) stützt die Pflicht. Vorschlag: in den Kopf aufnehmen, als Grenze oder Eingabe.

## K4: Text

- **K4-1** Neue Satznamen, die es im Projekt schon gibt: `entlassung_beispiele`, `gericht_beispiele`, `information_beispiele`, `mandat_beispiele`, `organe_beispiele`, `ruecknahme_beispiele`, `sperre_grenzen`, `verbindlich_beispiele`, `verschwiegenheit_beispiele`, `vorsorge_beispiele`.
- **K4-2** `Wahlvorbereitung55.handlungGueltig`: Doc „die nach Beginn gesetzten ja“, der Code gibt `sonstGueltig` zurück.
- **K4-3** `Kuendigungsanfechtung.lean:899` und `:1033`: ‚anderes Motiv wahrscheinlicher‘ in Gesetzesanführung (`tools/zitate.py`); Altbestand in einer geänderten Datei.

## Marken in den älteren Modulen

| Marke | Funktion | Urteil |
| --- | --- | --- |
| p40/abs1/satz1 | organeZuBilden | stimmt |
| p49/abs1 | organeZuBilden | nur zum Teil (Anwesenheit am Versammlungstag, Gruppe fehlen) |
| p40/abs1/satz2, p123/abs1/s1, p123/abs3 | zaehlt…, jugendlich | stimmt |
| p40/abs5, p123/abs1/satz1 | jugendvertretungZuBilden | stimmt |
| p50/abs1/satz1 bis 3, abs2/satz1 und 2 | mitgliederzahl, …NachStand | stimmt |
| p117/abs1 | freistellungMindestens | nur zum Teil (Antrag, Entgelt; Name „Mindestens“) |
| p117/abs2 | freistellungGetrennt | stimmt |
| p120/abs3 | brMandatsschutz | nur zum Teil (nur Ende; Beginn in brSchutzAm) |
| p120/abs4/z1 | ersatzmitgliedSchutzende | stimmt |
| p120/abs1/satz1 | kuendigungWirkung120 | nur zum Teil (Entlassung in der Nachbarfunktion) |
| p122/abs3/satz1 und 2 | entlassungWirkung120 | stimmt |
| p120/abs1/satz3, p121 (alle), p122/abs1 und 2 | voraussetzung121/122 | stimmt |
| p30/abs2 | wirksamkeitsbeginn | stimmt |
| p29/t1, p30/abs1 | bvWirkung | stimmt |
| p31/abs3/satz2 | einzelvereinbarungGilt | stimmt |
| p32/abs1, abs2, p96/abs2/satz1 | bvKuendigung | stimmt |
| p32/abs3/satz1, p96/abs2/satz2 | bvNachwirkung | stimmt |
| p96/abs1, p96a/abs1, p96a/abs2/satz1 | zustimmungsbedarf | stimmt |
| p105/abs3/z2 (satz1, satz2, lita, litb, s1), abs3c, abs6 | sozial | stimmt |
| p105/abs3/satz1, z1 (alle lit), abs5/satz1 und 2 | motivErfolgreich | stimmt (Glaubhaftmachung als Eingabe) |
| p105/abs7 | ausgang | stimmt |
| p105/abs1 | pflichtenBeiKuendigung | stimmt |
| p105/abs2/satz2 | kuendigungAusgesprochen | stimmt |
| p105/abs4/satz2, satz3, satz6 | anfechtungsfrist | stimmt |
| p105/abs4/satz4 | anfechtungsfrist | nur zum Teil (Ausschluss des Sozialvergleichs nicht hier; `betriebW` erledigt ihn) |
| p106/abs2/satz3 | anfechtungsfrist | nur zum Teil („§ 105 Abs. 4 bis 7“; nur Abs 4) |
| p107/t1/satz1 | anfechtungsfrist | stimmt |
| p52/abs1 | aktivWahlberechtigt | stimmt |
| p53/abs1, abs2, abs3, abs5 | wahlbar | stimmt für Arbeitnehmer; Funktionäre nach Abs 4 bekommen `nein` |
| p55/abs4/satz2 bis 5 | unterschriftenNoetig, wahlvorschlagGueltig | stimmt |
| p62 (t1, z1 bis z7) | endetVorzeitig | stimmt |
| p99/abs3/satz1 bis 3 | beratungBeiEinstellung | stimmt |
| p99/abs4/satz1 | pflichten99 | nur zum Teil (Konstante `true`, „unverzüglich“ nicht) |
| p109/abs1/satz1 | pflichten109 | nur zum Teil (Zeitpunkt, Inhalt nicht) |
| p109/abs1/satz2, z1 bis z7 | betriebsaenderung | nur zum Teil (K2-12) |
| p109/abs3/satz1 | betriebsvereinbarung109Moeglich | stimmt |
| Se*-Module | | nur Fließtext ergänzt, keine neuen Marken |

## Wortvergleich der neuen Module

| Funktion | Stelle | Urteil |
| --- | --- | --- |
| beratungGeschuldet, verstaendigungVomAusspruchOffen, personBeiNachtschwerarbeit, klagsruecknahmeWirkt | § 105 | stimmt |
| personBeiAlter, beruecksichtigungAlter | § 105 Abs 3b | Abweichung K1-1 |
| rechtzeitigBeiGericht | § 105 Abs 4a | K2-3 |
| entlassungPflichtOffen | § 106 Abs 1 | K3-3 |
| entlassungAnfechtbar | § 106 Abs 2 | stimmt |
| bestimmungVerbindlich | § 31 Abs 1 | K3-5 |
| geltungFuerPerson, geltungNachUmstrukturierung | § 31 Abs 2, 4 bis 7 | stimmt |
| abredeBeschraenktBv | § 31 Abs 3 | K2-6 |
| kuendigungNachAufnahme | § 31 Abs 7 | K1-3 |
| kuendigungWirktFuer, nachwirktFuer, offenNachErloeschen, zustimmungMit96, schlichtungsstelleEntscheidet | §§ 97 Abs 4, 32, 96a Abs 3, 97 Abs 2 | stimmt |
| nachteiligeAbredeZulaessig | § 32 Abs 3 | stimmt (`offen` am freien Jahrestag) |
| sorteNach97 | § 97 | K2-1; 1a und 1b zu „1 bis 6“: Lesart |
| gegenstandZulaessig97 | § 97 Abs 1, 3 | K2-10 |
| barauslagenErsatz, weisungBindend, verantwortlichGegenueber, konzernFreistellung, uebermittlungOffen, freistellungBleibt…, wahlschutzBeginn/Ende, schutzNachWeiterfuehrung | §§ 115, 117, 120 | stimmt |
| verschwiegenheit, massnahmeUnzulaessig | § 115 | K2-11 |
| zentralbetriebsratFreistellung | § 117 Abs 3 | K1-6 |
| betriebsOrgane, unternehmensOrgane, jugend…Organe, beschlussfaehig, geheim | §§ 40, 123, 49 | stimmt (mit § 42 verglichen) |
| angenommen | § 49 Abs 2 | K3-2 |
| externeZulaessig, saisonbetrieb, gruppeGenuegt, wahlDurchfuehrenBis, offeneAufgaben, verzeichnisseVerletzt, vorschlagEingebracht, unterschriftZurueckziehbar, auflegenOffen, wahlvorstandZuEntheben, darfNachEnthebungEinberufen, neuerWahlvorstandOffen, wahlvorstandFreizeit, taetigkeitsBeginn | §§ 52, 53, 55, 61 | stimmt |
| taetigkeitsAblauf, fruehererFuehrtBis, angefochtenerFuehrtBis | § 61 | K1-2, K1-4, K1-5 |
| handlungGueltig | § 61 Abs 3 | K4-2 |
| auskunftGeschuldet, offeneDatenPflichten, einsichtEinzeldaten, pensionskassenBerichtSchuldig, beratungsunterlagen, personalplanungUnterrichtet, einstellungInformationFaellig, fehlendeAngaben, offenBeiUeberlassung, versetzungMitteilen, gerichtErsetztZustimmung, offenWirtschaftsinfo, fehltAnUmstellungsinfo, nachhaltigkeitOffen, fehltBeiMeldepflichtig, pflichtBeiVeranlassung, zusatzAbgeltung | §§ 91 bis 109 | stimmt |
| abschlussAbschriftBis | § 108 Abs 3 Satz 1 | nur Frist; Schwelle steht in `jahresabschlussUebermitteln` |
| konzernabschlussBis | § 108 Abs 4 | stimmt; Marke p108/abs3/satz3 (Erläuterungen zum Jahresabschluss) falsch |
| vorlaeufigerAufschlussSchuldig, konzernAufschluss, umstellungsinfoGeeignet, mitteilungFuerBeiziehungSchuldig, informationBeiBeratung, vertreterErsuchen, sachverstaendigeBeiziehbar | §§ 92, 108, 109 | K1-7, K1-8, K2-2, K2-7 bis K2-9, K2-11 |

Weitere falsche Marken in neuen Modulen: p108/abs2a/satz1 (K1-7), p108/abs3/satz3; nur zum Teil: p92/abs1/satz1.

## Eigene Grenzfälle (von Hand, Kalender 2026)
- Widerspruch: Verständigung vom Ausspruch 1. 6. 2026: Betriebsrat bis 8. 6., Arbeitnehmer bis 22. 6. Verständigung 17. 12. 2026: rechnerisch 24. 12., Ende 28. 12.; Arbeitnehmer bis 11. 1. 2027.
- Schweigen/Zustimmung: Zugang 18. 9. 2026 bis 2. 10.; Zugang 1. 4. 2026 bis 15. 4.
- Klagsrücknahme: Verständigung 10. 12. 2026: Eintritt bis 28. 12., wirksam ab 29. 12.

## Prüfungen
`tools/zitate.py` (geänderte Lean-Dateien): nur K4-3. `tools/hinweise.py --nur-fehler` 0 Fehler; `tools/stellen.py --streng` 0 Fehler, 16 Warnungen; `verify/zitate_gate.py`, `verify/kernlogik.py`, `verify/check_sources.sh --ohne-tests` ohne neue Fehler.

## Rechtsprechung
RS0132898 und RS0129992 nachgelesen: Zitate und Kette stimmen. § 115 Abs 4: RS0051253, RS0051257, RS0051264 gelesen (K3-6); RS0009007 und RS0104178 nur als Treffer gesehen. § 106: 27 Treffer, Texte nicht gelesen. Beim RS0132898 lässt die Wiedergabe die Einschränkung auf Verhältnisse weg, die in den ersten zwei Jahren enden. Eigene Suchen: § 105 Abs 3b (Entscheidungstexte: fünf Treffer, davon die zwei OLG-Linz oben); § 109 (17 Rechtssätze, die ersten zehn überflogen: Inhalt von Sozialplänen, Betriebsänderung; kein Ergebnis des Pakets widerlegt); §§ 106, 115, 117 mit zusätzlichen Suchworten 0 Rechtssätze.

## Nicht geprüft
- Nichts gebaut, keine Mutation.
- Materialien zu BGBl. I Nr. 37/2017 nicht gelesen.
- VwGH, VfGH nicht abgefragt; OLG nur über die Entscheidungstextsuche zu § 105.
- Ungelesen: die Texte zu § 106 (27), sieben der 17 Rechtssätze zu § 109, zwei zu § 115 Abs 4.
- §§ 121, 122 nicht neu gelesen; `JugendOrgane131a` und die Verfahrensrecht-Module nicht auf Widersprüche verglichen.
- `site/build.py` nicht ausgeführt; `site/befunde.md` ist unverändert.
- Übergangsrecht außer § 272 Abs 30, 31 und § 170 (etwa § 108 Abs 5, § 97 Abs 1 Z 27) nicht geprüft.

## Erledigung

Alle Befunde am Normtext geprüft; alle tragen. Kein Gate, kein Vollbau.

| Befund | Erledigung |
| --- | --- |
| K1-1 | Einstellungs- und Kündigungstag als Eingaben (`ausnahmeAlter`): bis 30. 6. 2017 eingestellt gilt die Vorfassung (nach zwei Jahren volle Regel), ab 1. 7. 2017 die neue. Kündigungen vor dem 1. 7. 2017 `offen`. Die weite Lesart des OLG Linz steht gesondert in `personBeiAlterNachOlgLinz`. |
| K1-2 | `taetigkeitsAblauf` ruft `Zentralorgane76.arbvgZbrDauer` (vier oder fünf Jahre, Verlängerung 2020). |
| K1-3 | `kuendigungNachAufnahme` rechnet beide Lesarten der Monatsfrist, weichen sie ab: `offen`. |
| K1-4 | `fruehererFuehrtWeiter` ruft `arbvgZbrWeiterfuehren` (keine Verschiebung, Tag der neuen Konstituierung `offen`). Weitere Stelle mit derselben Frist nicht gefunden. |
| K1-5 | `angefochtenerImAmt` mit dem Ausgang als Eingabe. |
| K1-6 | `zentralbetriebsratFreistellung` mit getrennten Belegschaften je Gruppe. |
| K1-7 | `verlangterKonzernAufschluss` nur noch für Abs 2; `pflichtenBeiUmstellung` für Abs 2a Satz 1. |
| K1-8 | `vorlaeufigerAufschlussSchuldig` und `abschlussAbschriftBis` mit Betriebsart und Zahl. |
| K2-1 | `sorteNach97`: § 96a beachtet Kollektivvertrag und Satzung. |
| K2-2 | `mitteilungFuerBeiziehungOffen` hängt an der Beratung nach Satz 1, nicht an eigenen Plänen. |
| K2-3 | `rechtzeitigBeiGericht` mit dem Anfechtenden. |
| K2-4, K2-5 | Antworten mit Bedingungen und Klagefrist. |
| K2-6 | `abredeBeschraenktBv` gestrichen; `einzelvereinbarungGilt` trägt auch die Marke zu Satz 1. |
| K2-7 | Eignung der Information und verlangte Beratung getrennt. |
| K2-8 | `informationBeiBeratung` ohne „fällig“. |
| K2-9 | Beide Lesarten des Relativsatzes (`wichtigMitAuswirkung`). |
| K2-10 | Gewinnbeteiligungssysteme ohne die beiden Einschränkungen. |
| K2-11 | `verbotenNach115`, `verschwiegenheitNach115`; `sachverstaendigeBeiziehbar` sonst `offen`. |
| K2-12 | `betriebsaenderung`: Ausmaß nur bei Z 6; kein gelesener Rechtssatz zu § 109 verlangt es für andere Ziffern. Zeile in `CORRECTIONS.md`. |
| K3-1 | Je Marke in der Tabelle ‚Marke, vorher, jetzt‘ des Paketberichts. |
| K3-2 | `beschlussfaehig` und `angenommen` geben bei unmöglichen Zahlen `offen`. |
| K3-3 | `entlassungPflichtOffen` mit ‚unverzüglich‘ als Wertung; unmögliche Alterseingabe `offen`. |
| K3-4 | `Betriebsvereinbarung.bvAusfertigungOffen`. |
| K3-5 | `bestimmungVerbindlich` mit Tag. |
| K3-6 | RS0051257 als Wertung und Spannung, RS0051253 im Kopf. |
| K4-1 | Satznamen mit Präfix `arbvg_`. |
| K4-2 | Doc von `handlungGueltig` berichtigt. |
| K4-3 | Anführungszeichen in `Kuendigungsanfechtung` berichtigt, Text unverändert. |

Mutation (`-j 1`, nur neue und geänderte Funktionen): `Kuendigungsschutz105` 54 von 61 gültigen Mutanten getötet, `Wahlvorbereitung55` 9 von 12,
`Wahlrecht` 13 von 13, `Betriebsvereinbarung` 11 von 12, `Betriebsvereinbarung97` 30 von 30, `Informationsrechte91` 39 von 40, `Mitwirkung` 7 von 7,
`Betriebsratsmandat115` 20 von 23, `OrganBildung40` 63 von 65. Für die Überlebenden sind Beispiele ergänzt; die Mutation wurde danach nicht wiederholt.
Gleichwertig und ohne Beispiel sind `vertreterErsuchen` statt `wichtigMitAuswirkung` und die vertauschten Gruppen in `freistellungGetrennt`. Ohne
gültigen Mutanten: `rechtzeitigBeiGericht`, `informationBeiBeratung`.

Übergangsrecht: § 272 Abs 30, 31, 36, 39, 41 und § 170 Abs 1 in den Köpfen genannt, Abs 30 und 31 gerechnet.

Offen: Die Vorgabe von höchstens 15 Abrufen von Entscheidungen wurde überschritten (etwa 24, vor allem weil die Normsuche zu § 109 jeden Rechtssatz einzeln holt).
Zur Reichweite des § 105 Abs 3b letzter Satz nach neuem Recht wurde keine Entscheidung des OGH gefunden. `zitate_gate.py` meldet ein Fehlzitat in
`Grundlagen/FristendeWerktag.lean`; die Datei wurde nicht geändert.

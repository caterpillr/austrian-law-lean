# Review ArbVG Paket 2 (§§ 43 bis 82), Branch `arbvg-2`

Inoffiziell, keine Rechtsauskunft. Bericht eines KI-Agenten der Maintainer.

Stand 26. 12. 2026. Nur gelesen, nichts gebaut. Pfade relativ zu `AustrianLawLean/`.

**Zahl je Klasse: K1 6, K2 17, K3 8, K4 10.**

## Fragen an die Maintainer (zuerst)

1. Postlauf bei § 59: Soll `arbvgRechtzeitig` den Tag der Aufgabe nehmen (wie OGH RS0052030 zu § 105) oder `offen` geben? So wie jetzt ist die Antwort an Laien falsch (K1-1).
2. § 64 Abs 3 (8 oder 12 Wochen) und Rechnungsprüfer vor 2017: Beide Lesarten sind im Code fest entschieden. AGENTS verlangt `offen` oder eine Eingabe.

## K1: falsches Rechtsergebnis

**K1-1. Postlauf.** `ArbVG/Wahlanfechtung59.lean:160` (`arbvgRechtzeitig`, Annahme Z. 86), `Fragen/BetriebsratInDerPraxis.lean:59`.
Norm: § 169 ArbVG: „Für die Berechnung und den Lauf der in diesem Bundesgesetz festgesetzten Fristen gelten die Bestimmungen der §§ 32 und 33 des Allgemeinen Verwaltungsverfahrensgesetzes 1991“. § 33 Abs 3 AVG rechnet den Postlauf nicht ein.
OGH RS0052030: »In die Anfechtungsfrist der §§ 105 Abs 4 und 107 ArbVG sind gemäß § 169 ArbVG in Verbindung mit § 33 Abs 3 AVG die Tage des Postenlaufes nicht einzurechnen.« RS0051063 (zu § 59) vergleicht die Frist ausdrücklich mit der des § 105 Abs 4. Beide fehlen im Modulkopf.
Folge: Eine am letzten Tag zur Post gegebene Klage ergibt `nein`. Die Antwort sagt »Gemeint ist der Tag des Einlangens bei Gericht«.
Vorschlag: Aufgabetag als Eingabe (`rechtzeitigMitPostlauf`), für § 59 als Übertragung von § 105 kennzeichnen oder `offen`; Antwort ändern. `Kuendigungsverfahren` sagt dazu »nicht geprüft« (Altbestand, eigenes Issue).

**K1-2. Stimmengleichheit im Betriebsausschuss.** `ArbVG/Zentralorgane76.lean:121` (`arbvgAusschussAbstimmung`).
§ 77 Abs 1: „sind, soweit im folgenden nichts anderes bestimmt wird, die §§ 67 Abs. 1, 3 und 4, 68, … sinngemäß anzuwenden.“ § 68 Abs 2: „Bei Stimmengleichheit ist die Meinung angenommen, für die der Vorsitzende gestimmt hat.“
Folge: 3:3 mit Ja des Vorsitzenden ergibt `.abgelehnt` (ein Beispielsatz legt das fest), richtig ist angenommen. Die Beschlussfähigkeit fehlt ebenfalls.
Vorschlag: Parameter `vorsitzJa` wie bei `arbvgMehrheit`.

**K1-3. Tätigkeitsdauer des Zentralbetriebsrats.** `ArbVG/Zentralorgane76.lean:225` (`arbvgZbrDauer`).
§ 82 Abs 1: „§ 61 Abs. 1 zweiter Satz und Abs. 2 sind sinngemäß anzuwenden.“ § 61 Abs 1 Satz 2: „Sie beginnt mit dem Tage der Konstituierung oder mit Ablauf der Tätigkeitsdauer des früheren Betriebsrates, wenn die Konstituierung vor diesem Zeitpunkt erfolgte.“
Folge: Konstituiert sich der neue Zentralbetriebsrat vor Ablauf des alten, liefert die Funktion ein zu frühes Ende. Dazu fehlt § 170 Abs 1 (Ende 16. 3. bis 31. 10. 2020), obwohl `Fortdauer62b` ihn rechnet: Ein 2016 konstituierter Zentralbetriebsrat endet hier 2020 ohne Verlängerung.
Vorschlag: Ablauf des Vorgängers als Eingabe; `arbvgEnde2020` anwenden.

**K1-4. Fortsetzung des Zentralbetriebsrats ohne Beschluss.** `ArbVG/Zentralorgane76.lean:263` (`arbvgZbrFortsetzung`).
§ 82 Abs 4: „so können die Mitglieder der Betriebsräte des Unternehmens die Fortsetzung der Tätigkeit des Zentralbetriebsrates bis zur Beendigung seiner ursprünglichen Tätigkeitsdauer beschließen, wenn“.
Folge: `true` ohne jeden Beschluss der Betriebsratsmitglieder; `beschluss63` ist nur Z 1.
Vorschlag: Eingabe `beschlossen` und »Dauer noch offen«.

**K1-5. Teilnahme an Betriebsratssitzungen.** `ArbVG/Geschaeftsfuehrung66.lean:225` (`arbvgTeilnahmeSitzung`).
§ 128 Abs 4: „Der Jugendvertrauensrat ist berechtigt, an den Sitzungen des Betriebsrates und des Betriebsausschusses durch einen Vertreter mit beratender Stimme teilzunehmen.“ § 22a Abs 8 lit d BEinstG gibt das auch der Behindertenvertrauensperson.
Folge: `arbvgTeilnahmeSitzung false false = false` schließt beide aus, obwohl `arbvgLadungOrdnungsgemaess` ihre Einladung verlangt.
Vorschlag: Art der Person als Eingabe.

**K1-6. Vereinfachte Wahl mit einem Kandidaten.** `ArbVG/Wahlverfahren51.lean:314` (`arbvgErsterWahlgang`).
§ 58 Z 4: „erreicht keiner der Wahlvorschläge (Wahlwerber) die Mehrheit, so ist ein zweiter Wahlgang durchzuführen.“ … „Bei Stimmengleichheit entscheidet das Los.“
Folge (von Hand nachgerechnet): `[4]` bei 10 abgegebenen Stimmen ergibt `.los [0] []`, ein Los ohne Gleichstand und ohne Loskandidaten. `[]` ergibt `.los [] []`.
Vorschlag: eigener Ausgang »nicht geregelt« bei weniger als zwei Wahlwerbern; Grenzfall ergänzen.

## K2: unehrlicher Typ, Umkehrschluss, Widerspruch

**K2-1.** `ArbVG/Fortdauer62b.lean:203` `arbvgAlleErloschen` setzt 6 Wochen fest. § 64 Abs 3: „innerhalb von sechs Wochen nach Ablauf der im § 66 Abs. 1 gesetzten Frist“. Der Kopf nennt die Gegenlesart (8 Wochen). Zwischen Woche 8 und 12 sagt das Modell ohne Vorbehalt `false`. Vorschlag: beide rechnen, bei Abweichung `offen`.

**K2-2.** `ArbVG/Betriebsratsfonds73.lean:45,232`; `site/befunde.md:74`. Die Spannung sagt, das Gesetz sage nicht, ob Rechnungsprüfer ein Organ sind. § 40 Abs 2: „so sind folgende Organe zu bilden:“ … Z 6 „die Rechnungsprüfer.“ (ebenso Abs 3 Z 4, Abs 4 Z 4). Offen kann nur sein, was bei ihnen »Konstituierung« heißt. Vorschlag: Spannung und Befund neu fassen, Ergebnis vor 2017 `offen` oder Lesart als Eingabe.

**K2-3.** `ArbVG/Zentralorgane76.lean:139` `arbvgDarfEinberufenBrv false true = true`. § 78 Abs 2: „kann die Betriebsräteversammlung von jedem Betriebsrat einberufen werden.“ Wer einberuft, ist nicht Eingabe; so darf es jeder. Vorschlag: Einberufer als Aufzählung.

**K2-4.** `ArbVG/Zentralorgane76.lean:200` `arbvgZbrZuErrichten 2 = true`. § 40 Abs 4 verlangt außerdem Betriebe, „die eine wirtschaftliche Einheit bilden und vom Unternehmen zentral verwaltet werden“. Ja aus bloß notwendiger Bedingung.

**K2-5.** `ArbVG/Wahlanfechtung59.lean:123,156`. Der Betriebsinhaber bekommt nach Abs 2 immer `ja`. OGH RS0107223: »Der Betriebsinhaber kann die Wahl des Betriebsrates nur dann anfechten, wenn durch eine unzulässige Wahl die im Betriebsverfassungsrecht vorgesehenen Strukturen verändert wurden.« Fehlt ganz. Vorschlag: Eingabe (`Wertung`).

**K2-6.** `ArbVG/Fortdauer62b.lean:164` `arbvgFortsetzung` fragt nicht nach der Wiederaufnahme. § 63: „Nach Wiederaufnahme eines eingeschränkten oder stillgelegten Betriebes kann“.

**K2-7.** `ArbVG/Fortdauer62b.lean:110` Ohne Betriebsvereinbarung wird das Ende nicht durch `taetigkeitsEnde` begrenzt. Endet die Tätigkeitsdauer zwei Monate nach der Verselbständigung, sagt `arbvgZustaendig` danach noch `ja`.

**K2-8.** `ArbVG/Fortdauer62b.lean:135` `arbvgEndeTrittEin false _ = true`: Aus dem Nichtgreifen der Ausnahme folgt »Ende tritt ein«. § 62b Abs 3 sagt nur, wann es nicht eintritt. Vorschlag: `none`.

**K2-9.** `ArbVG/Versammlung43.lean:216` `arbvgFreistellung .nein true = .nein`. § 47 Abs 1 Satz 2 knüpft nur an die Abhaltung: „Wird die Versammlung während der Arbeitszeit abgehalten, entsteht den Arbeitnehmern für den erforderlichen Zeitraum ein Anspruch auf Arbeitsfreistellung.“ Ob die unzumutbare, trotzdem abgehaltene Versammlung den Anspruch gibt, ist eine Lesart; `offen`.

**K2-10.** `ArbVG/Versammlung43.lean:238` `arbvgRaeumeVonInhaber false _ = .nein` (außerhalb des Betriebs): § 47 Abs 2 sagt dazu nichts. Gleiches Muster: `ArbVG/Geschaeftsfuehrung66.lean:362`, wo `entgeltVerlangt = true` zu `.nein` führt, als entfiele der Anspruch nach § 72, sobald Geld verlangt wird.

**K2-11.** `ArbVG/Geschaeftsfuehrung66.lean:249,260`: Unmögliche Eingaben ergeben `ja` (mehr Stimmen als Anwesende; zwei Mitglieder, `ja = 2` bei einem Anwesenden). Die strengeren Erfordernisse der Geschäftsordnung (§ 68 Abs 2 Satz 1) sind stillschweigend »keine«. Ebenso ohne Schranke: `arbvgGewichtet` mit 0 Gewählten, `arbvgTeilung _ 0 0`.

**K2-12.** Rechtssatz verkürzt, `ArbVG/Geschaeftsfuehrung66.lean:45`: RS0051064 bricht vor dem nächsten Satz ab: »Für die Erklärung der Stellungnahme zur mitgeteilten Kündigungsabsicht (§ 105 ArbVG) ist allerdings ein solcher Beschluß nicht zulässig.« Gerade der Kündigungsfall ist damit ins Gegenteil gerückt.

**K2-13.** `ArbVG/Versammlung43.lean:44`: RS0107225 gilt nach seinem ersten Halbsatz nur »Bei der Beschlußfassung über die Errichtung eines gemeinsamen Betriebsrates«. Der Kopf macht daraus alle Teilversammlungen.

**K2-14.** `ArbVG/Wahlanfechtung59.lean:54`: RS0051164 sagt nichts über »anfechtbar« oder »nichtig«, nur Repräsentationsprinzip, Tätigkeitsdauer und Zwölfwochen-Sollvorschrift. Die Einordnung stammt allein aus RS0051088. Z. 57: RS0105965 verlangt »trotz Hinweises auf die Gesetzwidrigkeit« und einen nicht entkräfteten Vorwurf; beides fehlt, »absolut nichtig« wirkt dadurch automatisch.

**K2-15.** VwGH nicht abgefragt, obwohl einschlägig (Kopf `Geschaeftsfuehrung66`). VwGH 12. 12. 1978, 0207/77: »Dem gutgläubigen Betriebsinhaber gegenüber ist eine vom Betriebsratsobmann im Namen des Betriebsratskollegiums abgegebene Zustimmung zur Kündigung eines Arbeitnehmers daher auch dann wirksam, wenn kein ordnungsgemäßer Betriebsratsbeschluß vorliegt.« Auch VwGH 0189/78 zum Rechnungsprüfer fehlt. Zusammen mit K2-12 als Spannung führen.

**K2-16.** Falsche Stellenschlüssel: `arbvgBeobachten` (`Geschaeftsfuehrung66.lean:327`) trägt `p69/abs3/satz2` („Im übrigen gilt Abs. 2 zweiter Satz.“ meint den Inhalt des Ausschusses, nicht das Beobachten). `arbvgGemeinsamerFonds` (`Betriebsratsfonds73.lean:189`) trägt `p74/abs9`; Abs 9 regelt die Verwendung bestehender Fonds beim gemeinsamen Betriebsrat, nicht den gemeinsamen Fonds. Die Funktion verlangt auch die getrennten Betriebsräte des Abs 10 nicht.

**K2-17.** Übergangsrecht: Die Module rechnen für jedes Datum mit heutigem Text ohne »nicht geregelt«: `arbvgUmlaufZulaessig` (§ 68 Abs 4 ab 1. 1. 2011, § 272 Abs 23), `arbvgBriefwahlRecht` (§ 56 Abs 3 ab 1. 1. 1998, Abs 9), §§ 62b/62c (ab 1. 7. 1993, Abs 4). Die Köpfe nennen die Stichtage teils, keine Funktion nutzt sie.

## K3: fehlende Prüfung

**K3-1.** `@key` ohne Rechnung: `p74/abs5/satz2`, `satz3` (`arbvgInterim`); `p74/abs7/satz1`, `satz2`; `p74/abs8/satz1` bis `satz3` (`arbvgTeilung`); `p74/abs12/*` (`arbvgRevisionsstelle`); `p78/abs1/satz1`, `satz2` (jährlich!), `satz3`, `abs2/satz2`; `p66/abs3/satz1`, `satz3`; `p67/abs3/satz2`, `satz3`; `p58/z3/satz1`; `p69/abs5/satz1`; `p62c/abs2` (nur der Beginn, nicht § 62b Abs 3).

**K3-2.** Konstante oder Eingabe zurück, trotzdem `@key`: `arbvgAnzeigeEmpfaenger`, `arbvgDokumentationspflicht`, `arbvgRevisionsstelle` (Konstanten); `arbvgAusschussBesteht`, `arbvgBeobachten`, `arbvgNichtigkeitsklage` (Identität); `arbvgEinberuferFuehrtVorsitz`, `arbvgZbrErsatz`, `arbvgNeuerWahlvorstandUnverzueglich`, `arbvgGerichtOrdnetSitzungAn`, `arbvgBeideStimmen` (eine Verknüpfung). Urteil: die ersten sechs besser als nicht modelliert oder mit echter Frage (Empfänger vollständig wie § 57).

**K3-3.** »Mangels Einigung« ohne Eingabe: `arbvgZweiVorsitz` (§ 66 Abs 7), `arbvgJeEinMitglied` (§ 76 Abs 4, auch die Voraussetzung »je ein Mitglied« fehlt).

**K3-4.** `arbvgWahlvorstandGroesse` gibt mit Zustimmung fest 3; § 81 Abs 4: „bis auf drei herabgesetzt werden“ erlaubt jede Zahl dazwischen.

**K3-5.** d’Hondt ohne Listenlänge: Zu kurze Listen (mehr Sitze als Wahlwerber) werden weder gerechnet noch genannt (`Wahlverfahren51.lean:142`). `k = 0` ergibt `.keineStimmen`.

**K3-6.** `arbvgTeilung` kennt nur zwei Teile; § 74 Abs 11 meint beliebig viele.

**K3-7.** `arbvgKonstituierungRechtzeitig` prüft die Konstituierung, nicht die Bestellung des Wahlvorstands (§ 54 Abs 1 Satz 2) und nicht »bei Unterbleiben einer Wahlanfechtung«. Name verspricht anderes als der Schlüssel.

**K3-8.** `@nicht-modelliert` mit Lücke: `p66/abs6/satz3` (eigene Rechtsfolge, rechenbar), `p77/abs1` (Verweis mit Folge, siehe K1-2), `p82/abs1/satz2` (ändert das Ergebnis, siehe K1-3).

## K4: Text

**K4-1.** `Fragen/BetriebsratInDerPraxis.lean:31` (Entgelt): kein Ja/Nein am Anfang; »im Modell« ist für Laien unverständlich; falscher Alarm, weil Einzelvertrag und Betriebsratsmitglieder (§ 116, RS0050958) fehlen. »Offen« deckt der Satz nicht. Vorschlag: »Nicht automatisch. Die Teilnahme allein gibt kein Entgelt. Kollektivvertrag oder Betriebsvereinbarung können es vorsehen; für Betriebsratsmitglieder gilt Eigenes.« Ebenso »Entgelt gibt es nur, wenn …« in den Befunden von `Versammlung43`.

**K4-2.** `Fragen/…:50` (Briefwahl): falsche Entwarnung. § 22 Abs 1 Betriebsrats-Wahlordnung: »Der Antrag auf Ausstellung einer Wahlkarte hat spätestens bis zum Ablauf des achten Tages vor dem (ersten) Wahltag beim Vorsitzenden des Wahlvorstandes einzulangen.« Ergänzen: rechtzeitig Wahlkarte beantragen (Verkürzung nach Abs 6 möglich; der Wahlvorstand kann auch von sich aus ausstellen).

**K4-3.** `site/befunde.md:73` Überschrift falsch: Nach einem Zusammenschluss gibt es sehr wohl länger einen gemeinsamen Betriebsrat, nämlich den neu gewählten. Befristet ist nur der übergangsweise einheitliche Betriebsrat.

**K4-4.** Die drei neuen Punkte in `site/befunde.md` enthalten Lean-Namen und lange Sätze (der übrige Bestand hat auch Namen).

**K4-5.** `Wahlverfahren51.lean:224`: »Bei den ersten fünf … an der Leistung der Dienste verhindert«. Das betrifft die ersten vier; bei der Berufsausübung heißt es „an der persönlichen Stimmabgabe verhindert“.

**K4-6.** `Fortdauer62b.lean:119`: Doc nennt `fortbestehendeEinheit`, der Parameter heißt `einheitBesteht`.

**K4-7.** `arbvgEinheitlichEnde`: Doc sagt »bis zur Neuwahl«, die Funktion kennt keine Neuwahl und gibt nur das späteste Ende.

**K4-8.** `Fragen/…:41` (Chef): Die Frage »Chefin oder Chef« trifft auch Vorgesetzte, die selbst Arbeitnehmer sind und dazugehören. Besser »der Betriebsinhaber oder seine Vertretung im Betrieb«.

**K4-9.** `ArbVG/Versammlung43.lean:230`: Name und Doc von `arbvgEntgeltGrundlage` lassen `.keine` als »kein Anspruch« lesen; »keine kollektive Grundlage« sagen.

**K4-10.** `Geschaeftsfuehrung66`: RS0045561 nennt die Einigungsämter; veraltet, Hinweis ergänzen.

## Die Fragen, einzeln

**0.** Stand: nichts verloren (eine entfernte Zeile ist nur das Komma nach `Mitwirkung.lean`); alle Dokumentnummern aller sieben Köpfe stehen in `stand/`. `@key` nicht überall an der rechnenden Funktion (K2-16, K3-1, K3-2).

**1. und 2.** Zahlen und Schwellen der §§ 43 bis 48 stimmen (je Halbjahr/Jahr; mehr als ein Drittel / ein Drittel; zwei Wochen; 20 Arbeitnehmer; Reihenfolge in § 45 Abs 2). Abweichungen: K2-9, K2-10.

**3.** d’Hondt, Los, ein Vorschlag, Wahlvorstand, § 54 Abs 5, § 56 Abs 4 (150; sechs Monate), Schwelle des § 58 stimmen. K1-6, K3-5, K4-2, K4-5.

**4.** Berechtigte und Gründe getrennt richtig; Monatsfrist ab Mitteilung; Verschiebung richtig; Postlauf falsch (K1-1); Betriebsinhaber (K2-5). Frühjahr 2020 bleibt ehrlich offen. Nichtigkeit jederzeit bei rechtlichem Interesse: richtig.

**5.** Vier Monate, Verlängerung bis Ende der Tätigkeitsdauer, ein Jahr, § 64 Z 1 bis 4 und Abs 2 und 4, § 65 Reihenfolge stimmen. K2-1, K2-6, K2-7, K2-8.

**6.** § 66 Fristen und Vorsitz, § 67, Mehrheiten des § 68, § 69 Schwelle und Einhelligkeit, § 71 stimmen. `offen` bei Enthaltungen trägt (eigene Rechtssatz-Suche: 0 Treffer). K1-5, K2-11, K2-12, K2-15.

**7.** Halbes Prozent, Fonds, ein Jahr, sechs Monate, Zahl und Dauer der Rechnungsprüfer stimmen. »Tag der Wahl«: K2-2.

**8.** Stufen des § 80 beidseitig nachgerechnet: 1000→4, 1001→5, 1500→5, 1501→6, 4500→11, 4501→12, 5000→12, 5001→13, 6000→13, 6001→14: richtig. § 79 nur genannt: richtig (Aufgabenkatalog; Z 4 und 5 rechnen andere Funktionen). K1-2 bis K1-4, K2-3, K2-4.

**9. Fristen.** Handlung, verschoben (richtig): § 43 Abs 2, § 45 Abs 2 Z 2, § 54 Abs 5, § 59, § 64 Abs 1 Z 4, § 64 Abs 3, § 66 Abs 1, § 67 Abs 2, § 74 Abs 5 Satz 4 und Abs 11 Satz 2, § 81 Abs 4. Zeitablauf, nicht verschoben (richtig): §§ 62b, 62c, § 75 Abs 2, § 82 Abs 1. Bei § 74 Abs 5 und 11 tritt am Ende eine Rechtsfolge ein, die Verschiebung hängt an der ausstehenden Konstituierung; vertretbar. Innerhalb des Pakets einheitlich. `Betriebsvereinbarung` (§ 32) rechnet für die Kündigungsfrist zwei Lesarten; das ist eine andere Fristart, kein Widerspruch. Den Stand von Paket 1 zu § 17 habe ich nicht geprüft.

**10.** Siehe K2-3, K2-4, K2-8, K2-11, K3-2. Widerspruch zu anderen Modulen: nur innerhalb (K1-5) und zu § 170 (K1-3). Zu `Betriebsrat`, `Wahlrecht`, `Betriebsratsschutz` keiner gefunden. `@nicht-modelliert`: K3-8; alle übrigen Gründe tragen. Das Präfix `arbvg` stört nicht.

**11. Acht Fragen:** 1 Versammlung: gut. 2 Entgelt: K4-1. 3 Chef: K4-8. 4 Briefwahl: K4-2. 5 Frist: K1-1. 6 Zustimmung zur Kündigung: gut. 7 Zwei Mitglieder: gut. 8 Umlage: gut. **Drei Befunde:** 1 gedeckt; 2 Überschrift falsch (K4-3); 3 falsche Begründung (K2-2).

**12. Zitate.** `tools/zitate.py` mit Netz je Modul: OK. Daten und Kennungen der gesehenen Treffer unauffällig. Umschreibungen falsch oder verkürzt: K2-12 bis K2-14. »Nichts verzeichnet« zu §§ 62b, 62c, 63, 70, 76 bis 79, 82 stimmt für die Rechtssätze (je 0, nachgeprüft). Entscheidungstexte gibt es aber (etwa 9ObA88/07t, 8ObA105/97t, 9ObA90/05h, 9ObA41/08g, OLG Graz 7Ra55/25z; nicht auf den Gehalt gelesen).

**13. Eigene Suche.** OGH §§ 45, 54, 56, 59, 60, 62a, 64, 68, 71, 80, 169; VwGH §§ 68, 62b; VfGH »Betriebsratswahl« (0). Funde: K1-1, K2-5, K2-15.

## Von Hand gerechnet, je Modul

| Modul | Fall | Ergebnis |
| --- | --- | --- |
| Versammlung43 | Verlangen am 21. 3. 2026, zwei Wochen | 7. 4. 2026, stimmt |
| Wahlverfahren51 | 100/80/30, 5 Sitze; `[4]` von 10 | 3/2/0 stimmt; Einzelkandidat falsch |
| Wahlanfechtung59 | Mitteilung 25. 11. 2026 | 28. 12. 2026, stimmt |
| Fortdauer62b | Wahl 2. 3. 2026, § 64 Abs 3 | 26. 5. 2026 (Lesart 12 Wochen) |
| Geschaeftsfuehrung66 | 3 Ja, 2 Nein, 2 Enthaltungen | offen, stimmt |
| Betriebsratsfonds73 | 3.000 Euro; 20/21 Arbeitnehmer | 15 Euro; 1/2 Prüfer, stimmt |
| Zentralorgane76 | 5000/5001; 3:3 mit Vorsitz Ja | 12/13 stimmt; Abstimmung falsch |

## Wortvergleich

| Funktion | Stelle | Urteil |
| --- | --- | --- |
| arbvgMindestzahlErfuellt | § 43 Abs 1 | stimmt |
| arbvgDrittelArbeitnehmer, -Betriebsrat, arbvgSondertermin(Ende) | § 43 Abs 2 | stimmt |
| arbvgTeilversammlung, arbvgTeilStimmen | § 44 | stimmt |
| arbvgDarfEinberufen | § 45 | stimmt |
| arbvgVorsitz | § 46 | stimmt |
| arbvgFreistellung | § 47 Abs 1 | K2-9 |
| arbvgEntgeltGrundlage | § 47 Abs 1 | stimmt, Text K4-9 |
| arbvgRaeumeVonInhaber | § 47 Abs 2 | K2-10 |
| arbvgTeilnahme | § 48 | stimmt |
| arbvgVerteilung, arbvgLosAnwenden | § 51 Abs 2 | stimmt, K3-5 |
| arbvgStimmabgabe, arbvgStimmeZulaessig, arbvgEinVorschlagGewaehlt | §§ 51, 56 Abs 2 | stimmt |
| arbvgKonstituierungRechtzeitig | § 54 Abs 1 | K3-7 |
| arbvgNeuerWahlvorstandUnverzueglich, -WahlvorstandZulaessig, -WahlvorstandGewaehlt, -Bestellfrist | § 54 Abs 2 bis 5, § 58 Z 2 | stimmt |
| arbvgBriefwahlRecht | § 56 Abs 3 | stimmt, Text K4-5 |
| arbvgErstmalig, arbvgStimmzettelVerzichtbar | § 56 Abs 4 | stimmt |
| arbvgMitteilungVollstaendig | § 57 | stimmt |
| arbvgVereinfacht, arbvgWahlgaenge, arbvgZweiterWahlgang | § 58 | stimmt |
| arbvgErsterWahlgang | § 58 Z 1, Z 4 | K1-6 |
| arbvgBerechtigt, arbvgAnfechtbar | § 59 | K2-5 |
| arbvgStimmzettelFehler, arbvgGrundAbs1 | § 59 Abs 1 | stimmt |
| arbvgAnfechtungsEnde | § 59 | stimmt |
| arbvgRechtzeitig | § 169 | K1-1 |
| arbvgNichtigkeitsklage | § 60 | stimmt |
| arbvgParteifaehig | § 62a | stimmt |
| arbvgBeibehaltungsEnde, arbvgZustaendig | § 62b | K2-7 |
| arbvgEndeTrittEin | § 62b Abs 3 | K2-8 |
| arbvgEinheitlichEnde, arbvgEinberufungGilt | § 62c | stimmt, K4-7 |
| arbvgFortsetzung | § 63 | K2-6 |
| arbvgErlischt, arbvgAberkennung | § 64 | stimmt |
| arbvgKonstituierungsGrenze, arbvgAlleErloschen | § 64 Abs 3 | K2-1 |
| arbvgNachrueckenFindetStatt, arbvgNaechstes, arbvgOhneVorschlaege | § 65 | stimmt |
| arbvgEnde2020 | § 170 Abs 1 | stimmt |
| arbvgEinberufungRechtzeitig, -DarfEinberufen, -EinberufungDurch, -EinberuferFuehrtVorsitz | § 66 Abs 1, 2 | stimmt |
| arbvgFunktionen, arbvgNeuwahlFunktionaer, arbvgAnzeigeEmpfaenger | § 66 Abs 3, 4, 8 | Inhalt stimmt, K3-1, K3-2 |
| arbvgVorsitzBeiGleichheit, arbvgVorsitzPaarZulaessig | § 66 Abs 5, 6 | stimmt |
| arbvgZweiVorsitz | § 66 Abs 7 | K3-3 |
| arbvgMonatErfuellt, -LadungOrdnungsgemaess, -SitzungVerlangt, -SitzungsFristEnde, -GerichtOrdnetSitzungAn | § 67 | stimmt |
| arbvgTeilnahmeSitzung | § 67 Abs 4 | K1-5 |
| arbvgBeschlussfaehig, arbvgUmlaufZulaessig, arbvgDokumentationspflicht | § 68 | stimmt |
| arbvgMehrheit, arbvgBeschluss | §§ 68, 70 | stimmt, K2-11 |
| arbvgUebertragbar, -AusschussBesetzt, -AusschussBeschluss | § 69 | stimmt |
| arbvgBeobachten | § 69 Abs 5 | Inhalt stimmt, Schlüssel K2-16 |
| arbvgVertritt, arbvgRegelungWirksam | § 71 | stimmt |
| arbvgSachmittel | § 72 | K2-10 |
| arbvgZweckZulaessig, -UmlageZulaessig, -UmlageBeschlussMoeglich, -Einbehalt | § 73 | stimmt |
| arbvgFondsEntstanden, -FondsVertreter, -NotfallregelungVollstaendig, -Interim, -AuflosungOhneBetriebsrat | § 74 Abs 1 bis 5 | stimmt, K3-1 |
| arbvgRevisionsstelle, -SpaetererBeschlussGueltig, -Teilung, -AnspruchErloschen | § 74 Abs 6 bis 12 | Inhalt stimmt, K3-1, K3-6 |
| arbvgGemeinsamerFonds | § 74 Abs 10 | K2-16 |
| arbvgInteressenvertretungFuehrtDurch, arbvgUeberschussZweck | § 74 Abs 13, 14 | stimmt |
| arbvgPrueferZahl, -PrueferWaehlbar, -GemeinsameWahl | § 75 | stimmt |
| arbvgPrueferDauer | § 75 Abs 2 | K2-2 |
| arbvgAusschussBesteht, -EinberufungZulaessig, -Anwesenheit, -VorlaeufigerVorsitz, -StellvertretungZulaessig, -AusschussNeuwahl | § 76 | stimmt |
| arbvgJeEinMitglied | § 76 Abs 4 | K3-3 |
| arbvgAusschussVerlangt, arbvgBeideStimmen | § 77 Abs 2, 3 | stimmt |
| arbvgAusschussAbstimmung | § 77 | K1-2 |
| arbvgDarfEinberufenBrv | § 78 Abs 1, 2 | K2-3 |
| arbvgBrvBeschlussfaehig, -EinfacheMehrheit, -Gewichtet, -Enthebung | § 78 Abs 3 bis 5 | stimmt |
| arbvgZbrGroesse | § 80 | stimmt |
| arbvgZbrZuErrichten | RS0051129 | K2-4 |
| arbvgStimmabgabeZbr, -WahlvorstandAusGroesserem, -ZbrWahlFristEnde | § 81 | stimmt |
| arbvgWahlvorstandGroesse | § 81 Abs 4 | K3-4 |
| arbvgZbrDauer | § 82 Abs 1 | K1-3 |
| arbvgZbrEndet, -ZbrMitgliedschaftEndet, -ZbrErsatz | § 82 Abs 2, 3, 5 | stimmt |
| arbvgZbrFortsetzung | § 82 Abs 4 | K1-4 |

## Prüfungen

Grün: `stellen.py --streng` (134/134, 274/274), `hinweise.py --nur-fehler` (0), `zitate.py --offline` (geänderte Dateien), `zitate_gate.py`, `check_sources.sh --ohne-tests`, `kernlogik.py`, `doppelte-saetze.py` (nichts).

## Nicht geprüft

* Kein Bau, keine Mutation, kein Seitenbau (`site/build.py`: nur die eine neue Gruppenzeile gelesen).
* Volltexte der OGH-Entscheidungen nicht gelesen; die Einordnungen sind gegen die Rechtssätze geprüft. Ob eine Aussage tragend oder obiter war, ist offen. RS0104441, RS0050980, RS0051012 und RS0051004 nur grob abgeglichen.
* Vorfassungen der §§ 75, 82 vor 2017 nicht neu abgerufen.
* Betriebsrats-Wahlordnung nur §§ 22, 23.
* Für ältere Daten nicht geprüft: Kalender (24. Dezember erst ab 2013).
* Die Zahl der RIS-Abrufe lag über den vorgesehenen 30.

## Erledigung

Alle 41 Befunde wurden am Normtext geprüft und umgesetzt; keiner wurde verworfen.

| Befund | Erledigung |
| --- | --- |
| K1-1 | `arbvgRechtzeitig` nimmt Tag des Einlangens und Tag der Aufgabe (maßgeblich die Aufgabe), für § 59 als Übertragung von RS0052030 gekennzeichnet (RS0051063 stellt § 59 daneben). Ebenso `ArbVG.Kuendigungsverfahren.anfechtungRechtzeitig` für die Anfechtung der Kündigung, mit Zeile in `CORRECTIONS.md`, `site/fristen.md` und den Fragen. |
| K1-2 | `arbvgAusschussAbstimmung` rechnet Beschlussfähigkeit, Mehrheit, Stimme des Vorsitzenden (über `arbvgBeschluss`), dann die zweite Abstimmung; unmögliche Zahlen `none`, Enthaltungsfrage `.offen`. |
| K1-3 | `arbvgZbrDauer` beginnt mit dem Späteren von Konstituierung und Ablauf des Vorgängers und wendet § 170 Abs 1 an; neu `arbvgZbrWeiterfuehren` (§ 61 Abs 2). |
| K1-4 | `arbvgZbrFortsetzung` verlangt den Beschluss der Betriebsratsmitglieder und eine noch offene Dauer. |
| K1-5 | Teilnahme an Sitzungen und Ausschüssen mit Personenarten (Jugendvertretung § 128 Abs 4, Behindertenvertrauensperson § 22a Abs 8 lit d BEinstG). |
| K1-6 | Weniger als zwei Kandidaten und keine Mehrheit: `.nichtGeregelt`. |
| K2-1 | `arbvgAlleErloschen` rechnet sechs und zwei Wochen; verschieden: `.offen`. |
| K2-2 | Rechnungsprüfer sind Organe (§ 40, VwGH 0189/78); `arbvgPrueferDauer` gibt für Wahlen 2013 bis 2016 beide Enden an. Spannung neu. |
| K2-3 | `arbvgDarfEinberufenBrv` mit Einberufer und Anlass. |
| K2-4 | `arbvgZbrZuErrichten` verlangt auch wirtschaftliche Einheit und zentrale Verwaltung. |
| K2-5 | Betriebsinhaber nach § 59 Abs 2 nur bei veränderter Struktur (Wertung, RS0107223); als Spannung geführt. |
| K2-6 | `arbvgFortsetzung` verlangt die Wiederaufnahme. |
| K2-7 | Ende der Zuständigkeit immer durch die Tätigkeitsdauer begrenzt. |
| K2-8 | `arbvgEndeTrittEin` gibt außerhalb des geregelten Falls `none`. |
| K2-9 | Unzumutbare, trotzdem abgehaltene Versammlung: Freistellung `.offen`. |
| K2-10 | Räume außerhalb des Betriebs `none`; `arbvgEntgeltFuerSachmittel` statt der Verknüpfung mit dem Entgeltverlangen. |
| K2-11 | Unmögliche Eingaben geben `none` (`arbvgBeschluss`, `arbvgAusschussAbstimmung`, `arbvgTeilung`); Geschäftsordnung als Eingabe. |
| K2-12 | RS0051064 vollständig zitiert. |
| K2-13 | RS0107225 auf den Beschluss über den gemeinsamen Betriebsrat beschränkt. |
| K2-14 | RS0051088, RS0051164 und RS0105965 neu wiedergegeben. |
| K2-15 | VwGH 0207/77 und 0189/78 zitiert; Spannung ‚Zustimmung ohne Beschluss‘ mit `arbvgZustimmungGegenueberInhaber`. |
| K2-16 | `p69/abs3/satz2` als nicht modelliert; Abs 9 eigene Funktion `arbvgBestehendeFonds`, `arbvgGemeinsamerFonds` mit den getrennten Betriebsräten. |
| K2-17 | Stichtage als Prüfung (`none`): §§ 62b, 62c (1. 7. 1993), § 56 Abs 3 (1. 1. 1998), § 68 Abs 4 (1. 1. 2011). |
| K3-1, K3-2 | Echte Funktionen oder `@nicht-modelliert` statt Konstanten und Identitäten (im Einzelnen in den Modulen). |
| K3-3 | Einigung als Eingabe (`arbvgZweiVorsitz`, `arbvgJeEinMitglied`), bei letzterem auch die Voraussetzung. |
| K3-4 | `arbvgWahlvorstandGroesseZulaessig`: jede Größe von drei bis zur Zahl der Betriebsräte mit Zustimmung. |
| K3-5 | d’Hondt mit Zahl der Wahlwerber; zu kurze Liste `.listeZuKurz` (nicht geregelt, auch nicht in der Wahlordnung §§ 27, 28), `k = 0` eigenes Ergebnis. |
| K3-6 | `arbvgTeilung` für beliebig viele Teile. |
| K3-7 | `arbvgBestellungRechtzeitig` prüft die Bestellung samt Vorlauf bis zur Konstituierung. |
| K3-8 | `arbvgStellvertreterNachLos`; §§ 77 Abs 1 und 82 Abs 1 Satz 2 gerechnet. |
| K4-1 | Antwort beginnt mit ‚Nicht automatisch‘; Befund in `Versammlung43` angepasst. |
| K4-2 | Wahlkartenfrist in der Antwort, neu `arbvgWahlkarteRechtzeitig` (§ 22 Betriebsrats-Wahlordnung). |
| K4-3, K4-4 | Drei Befunde-Punkte neu, ohne Modellnamen. |
| K4-5 bis K4-7 | Beschreibungen berichtigt. |
| K4-8 | Frage nach Betriebsinhaber und Vertretung. |
| K4-9 | ‚keine kollektive Grundlage‘ im Text. |
| K4-10 | Hinweis: Einigungsämter veraltet. |

### Offen

* §§ 62b, 62c vor dem 1. Juli 1993: frühere Fassung nicht geprüft, die Funktionen geben nichts an.
* Postlauf bei § 59: kein eigener Rechtssatz, nur die Übertragung.
* Die Frist des § 22 Betriebsrats-Wahlordnung bei freiem achten Tag ist als offen gerechnet; ob § 33 AVG dort gilt, wurde nicht geprüft.
* Stellungnahme zur Kündigung: dass ein vorsorglicher Beschluss nicht zulässig ist, steht in der Spannung, wird aber nicht gesondert gerechnet.
* Weitere VwGH- und VfGH-Abfragen zu §§ 43 bis 82 nicht gemacht.
* Kein Gate, kein Vollbau, kein Seitenbau.

### Mutation

Sieben neue Module und `anfechtungRechtzeitig`: 909 gültige Mutanten, 882 getötet, 27 gleichwertige Überlebende (Einzelheiten im Paketbericht).

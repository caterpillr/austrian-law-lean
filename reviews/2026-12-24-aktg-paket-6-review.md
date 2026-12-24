# Review AktG Paket 6 (§§ 169–208), Branch aktg-6

Inoffiziell, keine Rechtsauskunft. Bericht eines KI-Agenten der Maintainer.

Geprüft: `git diff main...aktg-6` (acht neue Module, zwei Fragen, ein Verweis in `AktG/ErwerbEigenerAktien65.lean`), Paketbericht `reviews/2026-12-24-aktg-paket-6.md`, Gesetzestext aus den Stellen des Pakets und der Gesamtfassung. Nicht gebaut, keine Mutation, kein Gate, im Worktree nichts geändert.

**Urteil: nach kleinem Fix.** Vor dem Merge sollten die Befunde 1 bis 4 behoben sein. Alle Korrekturen sind lokal.

## Befunde

### Klasse 1 (falsches Recht)

1. `10002070/p195/abs2/satz2`, `AktG/Anfechtung195.lean:89` und `:135`. § 195 Abs 2 verweist auf § 100 Abs 3: „Die Ersatzpflicht tritt nicht ein, wenn der Einfluß benutzt wird, um einen Vorteil zu erlangen, der schutzwürdigen Interessen dient.“ Das Modul lässt die Ausnahme als nicht modelliert weg und gibt beim Sondervorteil mit Schädigung und Eignung `ja`. Richtig: ein dritter `Wertung`-Parameter (schutzwürdiges Interesse), der die Anfechtung nach Abs 2 ausschließt.
2. Frage `frage_sicherheit_bei_kapitalherabsetzung_ag178`, `Fragen/Gesellschaften.lean:241–251`. Die Antwort beginnt für jede Kapitalherabsetzung mit ‚Ja‘. Bei der vereinfachten Herabsetzung gilt § 178 nicht (das eigene `giltSinngemaess182 .p178` ist `false`), ebenso nicht bei der vereinfachten Einziehung (§ 192 Abs 3); auch die Ausnahme der Deckungsmasse fehlt. Das beruhigt falsch. Richtig: in Frage oder Antwort ‚ordentliche Kapitalherabsetzung‘ sagen und die vereinfachte ausdrücklich ausnehmen.
3. `10002070/p189/abs2/satz1`, `AktG/VereinfachteHerabsetzung182.lean:270`. `nichtig189` hat nur `erhoehungZugleich`. § 189 setzt nach Abs 1 („Wird im Fall des § 188 …“) und Überschrift die Rückwirkung voraus; die GmbH-Funktion, an die weitergereicht wird, heißt den Parameter `fallDesAbs1`. So sind auch ohne Rückwirkung alle Beschlüsse nach drei Monaten nichtig. Richtig: Parameter `rueckwirkung` wie bei `nichtig188AG`, oder die weite Lesart als Wortlautfrage mit Begründung führen (Abs 2 wiederholt die Bedingung nicht). `veroeffentlichungZulaessig191AG` (`:292`) hat ebenfalls keine Rückwirkungs-Eingabe, der Doc-Text nennt sie.
4. `10002070/p174/abs2/satz3`, `AktG/Schuldverschreibungen174.lean:112`. „Ein Hinweis auf den Beschluß und die Erklärung sind zu veröffentlichen.“ Das Prädikat steht im Plural: neben dem Hinweis ist nach dem Wortlaut die Erklärung selbst zu veröffentlichen. Das Modul sagt nur ‚Hinweis auf Beschluss und Erklärung‘ und führt keine Wortlautfrage. Richtig: nach Wortlaut abbilden oder die zweite Lesart als Wortlautfrage führen.

### Klasse 2 (fehlende Stelle oder unehrlicher Ergebnistyp)

5. `10002070/p172/abs4/satz4`, `AktG/GenehmigtesKapital169.lean:309`. „Der Aktionär bleibt verpflichtet, den Ausgabebetrag der Aktien einzuzahlen.“ steht ohne Eintragungsbedingung; das Modul gibt ohne Eintragung `nichtGeregelt`. Die Lesart ist vertretbar (vor der Eintragung gibt es den neuen Aktionär noch nicht), gehört dann aber als Wortlautfrage in den Kopf.
6. `10002070/p178/abs1/satz1`, `AktG/Kapitalherabsetzung175.lean:196`. Ist `befriedigungVerlangbar ≥ forderung`, kommt `anspruch = ja` mit Betrag 0 heraus. „soweit sie nicht Befriedigung verlangen können“ heißt: kein Anspruch auf Sicherheit. Richtig: `anspruch = nein`.
7. `10002070/p192/abs3`, `AktG/Einziehung192.lean:116`. § 262 Abs 34: die neue Fassung ist erstmals auf Geschäftsjahre anzuwenden, die nach dem 31. Dezember 2015 beginnen. `wege192` wendet sie ab dem Tag 20. Juli 2015 an. Richtig: Beginn des Geschäftsjahres als Eingabe oder für den Übergang `none`.
8. `10002070/p183/t1`, `AktG/VereinfachteHerabsetzung182.lean:148`. „nur zulässig, nachdem“ hat in keiner AktG-Funktion eine Rechtsfolge: `aufzuloesen183` rechnet nur den Betrag, `vereinfachtZulaessig182` fragt die Auflösung nicht ab. Richtig: Zulässigkeit mit der Eingabe ‚aufgelöst‘ (die GmbH-Funktion `voraussetzung183` kann wiederverwendet werden).
9. `10002070/p200/abs2/satz1` und `p202/abs2`, `AktG/Nichtigkeit199.lean:150` und `:225`. Eine rechtzeitig erhobene, bei Fristablauf noch anhängige Nichtigkeitsklage hat keine Eingabe; die Funktionen sagen ‚geheilt‘. OGH 1Ob586/94 (RS0080305) sagt, nach Fristablauf könne sich niemand mehr auf die frühere Nichtigkeit »neu stützen«; das spricht dafür, dass eine anhängige Klage bleibt. Richtig: Eingabe ‚Klage anhängig‘ (`nein` geheilt oder `offen`) oder Wortlautfrage.
10. `10002070/p192/abs2/satz3`, `AktG/Einziehung192.lean:132`. `entgeltWirksam192` kennt den Weg nicht. § 192 Abs 3 erlaubt, die Vorschriften der ordentlichen Herabsetzung nicht zu befolgen; die Sperre nach § 178 Abs 2 wird trotzdem auch auf die vereinfachte Einziehung angewandt, ohne Wortlautfrage. Ohne Entgelt kommt `none`, das sonst ‚Fassung nicht gelesen‘ heißt. Richtig: Weg als Eingabe oder Wortlautfrage; ohne Anlass ein eigener Wert für ‚nicht geregelt‘.
11. `10002070/p198/abs1/satz1`, `AktG/Anfechtung195.lean:240`. „Soweit der Beschluß durch Urteil für nichtig erklärt ist“ fehlt als Eingabe: auch ein klagsabweisendes Urteil ‚wirkt für und gegen alle‘. Richtig: Parameter `fuerNichtigErklaert`, sonst `nichtGeregelt`.
12. `10002070/p203/abs1/z3`, `AktG/Aufloesung203.lean:130` (Kopf ab `:46`). Zum wortgleichen § 84 Abs 1 Z 4 GmbHG gibt es OGH 8Ob9/22i (RS0133941): »Als „Eröffnung des Konkursverfahrens" iSd § 84 Abs 1 Z 4 GmbHG ist auch die Änderung der Bezeichnung von „Sanierungsverfahren“ auf „Konkursverfahren“ anzusehen.« Das Modul ruft die GmbH-Funktion nur in der Wortlaut-Sicht auf (`offen`) und erwähnt die Entscheidung nicht. Richtig: die Entscheidung als Analogie nennen und wie bei der GmbH beide Sichten anbieten.
13. `10002070/p197/abs6/satz2`, `AktG/Anfechtung195.lean:96`. ‚Verfahren über den Streitwertantrag‘ verschweigt Rechtsfolgen: Frist für den Antrag (Schluss der Verhandlung) und Zulässigkeit des Rekurses. Ebenso ist `p181/abs2/satz2` (gemeinsame Eintragung) nicht modelliert, das gleich lautende `p189/abs2/satz2` aber schon. Richtig: modellieren oder die Gründe genauer fassen.

### Klasse 3 (schwacher Satz oder Test)

14. `frage_nicht_teilgenommen_anfechten_ag196`, `Fragen/Gesellschaften.lean:234`. Der erste Satz der Antwort (‚Nein, der Beschluss muss gegen Gesetz oder Satzung verstoßen‘) wird vom Theorem nicht getragen; `anfechtungsgrund195` kommt nicht vor. Richtig: ein Konjunkt dazu.

### Klasse 4 (Prosa)

15. `AktG/Nichtigkeit199.lean:64`. ‚Ohne Eintragung heilt nichts‘ widerspricht § 200 Abs 3 und dem eigenen `heilung200` (Zustellungsmangel, Genehmigung durch den Nichtgeladenen: `ja` ohne Eintragung). Richtig: ‚Durch Zeitablauf heilt ohne Eintragung nichts‘.
16. `AktG/Kapitalherabsetzung175.lean` (Kopf, um `:66`). ‚Übergangsrecht nicht gelesen‘: § 262 Abs 44 ordnet für § 178 Abs 1 und 2 nur das Inkrafttreten mit 1. Dezember 2022 an. Richtig: das sagen; die alte Fassung ist schlicht nicht modelliert.
17. § 262 Abs 16: Die Änderungen des AktRÄG 2009 (u. a. §§ 183, 188 Abs 2, 195 Abs 1a und 4, 196, 199 Abs 1, 200 Abs 1 und 3) gelten nicht für vor dem 1. August 2009 einberufene Hauptversammlungen. Die Module stellen auf den Beschlusstag ab und nennen § 262 nicht. Richtig: ein Satz in den Annahmen.

## Werkzeuge

* `stellen.py --streng` (acht Module): 96/96 Absätze, 202/202 Sätze zugeordnet, 0 Fehler, 0 Warnungen.
* `hinweise.py` (mit und ohne `--nur-fehler`): 0 Fehler, 0 Hinweise, 22 Rechtssatz-Zitate geprüft. Nichts einzuordnen.
* `zitate_gate.py`: keine Fehlzitate in den acht Modulen oder den Fragen (Gesamtbestand 1512 bei Ratsche 1581).
* `kernlogik.py`: 0 harte Verstöße, 3 Warnungen in anderen Gesetzen.
* `doppelte-saetze.py`, `spannung-namen.py`: keine Ausgabe.
* Spannungen heißen ‚Wortlautfragen‘ (gültig), jedes Modul hat ‚## Befunde‘ und den Schlusssatz ‚Keine Rechtsauskunft‘.
* Mutation: nicht ausgeführt (Vorgabe). Die Zahlen des Paketberichts (648/545/6) sind nicht nachgeprüft.

## Wortvergleich

| Funktion | Stelle | Ergebnis |
|---|---|---|
| `kapitalMehrheit`, `alleGattungen` | §§ 169 Abs 2, 149 Abs 2, 175 | stimmt (nur größere Mehrheit, wo so angeordnet; je Gattung nur Kapital, als Annahme geführt) |
| `ermaechtigungAusuebbar169`, `beschlussErmaechtigung169`, `nennbetragZulaessig169` | § 169 Abs 1–3 | stimmt |
| `ausgabeMitZustimmung169`, `stueckzahlGewahrt169` | § 169 | stimmt |
| `vorstandDarfAusschliessen170`, `gilt153Abs4_170`, `hindertAusgabe170` | § 170 | stimmt |
| `entscheidetAktienrechte171`, `anforderungen171`, `berichtRechtzeitig171`, `vorzugsausgabe171` | § 171 | stimmt |
| `sacheinlageAusgabe172`, `eintragungAblehnen172` | § 172 Abs 1, 3 | stimmt |
| `festsetzungSacheinlage172` | § 172 Abs 2 | stimmt; `inZeichnungsschein = false` bei Festsetzung in der Ermächtigung siehe ‚Satz für Satz‘ |
| `sacheinlageUnwirksam172` | § 172 Abs 4 | Befund 5 |
| `satzungMussFestsetzen173` | § 173 | stimmt |
| `ausgabeZulaessig174`, `beschlussAusgabe174`, `ermaechtigungsdauer174` | § 174 Abs 1, 2 S 1, 3 | stimmt |
| `hinterlegung174`, `erklaerungsfrist174` | § 174 Abs 2 S 2, 3 | Frist stimmt; Befund 4 |
| `bezugsrecht174` | § 174 Abs 4 | stimmt |
| `beschlussHerabsetzung175`, `beschlussMaengel175`, `art175` | § 175 | stimmt |
| `anmeldungVollstaendig176`, `herabgesetzt177` | §§ 176, 177 | stimmt |
| `sicherheit178`, `zahlungWirksam178` | § 178 | Befund 6; Zahlung stimmt |
| `kraftlosMoeglich179`, `kraftloserklaerung179`, `verwertungNeuerAktien179` | § 179 | stimmt |
| `unterMindestkapital181`, `nichtig181` | §§ 181, 180 | stimmt; Befund 13 (Abs 2 S 2) |
| `vereinfachtZulaessig182`, `giltSinngemaess182`, `aufzuloesen183` | §§ 182, 183 | Betrag stimmt; Befund 8 |
| `verwendung184` bis `glaeubigerHingewiesen187` | §§ 184–187 | stimmt |
| `rueckwirkung188AG`, `feststellung188`, `nichtig188AG` | § 188 | stimmt |
| `erhoehungAlsVollzogen189`, `erhoehungsBeschlussZulaessig189`, `verfuegung189`, `zeitpunktZulaessig189`, `gemeinsamEingetragen189` | § 189 | stimmt |
| `nichtig189` | § 189 Abs 2 S 1 | Befund 3 |
| `gesonderterAusweis190AG`, `veroeffentlichungZulaessig191AG` | §§ 190, 191 | stimmt bis auf den Hinweis in Befund 3 |
| `einziehungZulaessig192`, `einzelheitenFestgelegt192` | § 192 Abs 1, 2 | stimmt |
| `wege192`, `entgeltWirksam192` | § 192 Abs 2, 3 | Befunde 7, 10 |
| `beschliessendesOrgan192`, `stimmenQuote192`, `beschlussEinziehung192`, `zweckImBeschluss192`, `ruecklagenEinstellung192`, `herabgesetzt193` | §§ 192 Abs 4–6, 193 | stimmt |
| `anfechtungsgrund195` | § 195 Abs 1, 2, 4 | Befund 1, sonst stimmt |
| `alleWahlenAnfechtbar195`, `gliederungsruege…195`, `bewertungsruege…195` | § 195 Abs 1a, 3, 4 | stimmt |
| `befugt196`, `quorum196` | § 196 | stimmt |
| `klageRechtzeitig197`, `klageGegenGesellschaft197`, `sicherheitAnzuordnen197` | § 197 | stimmt |
| `urteilWirkt198`, `urteilsfolgen198`, `schadenersatz198` | § 198 | Befund 11; sonst stimmt |
| `nichtig199` | § 199 | stimmt (samt Verweisen) |
| `heilung200`, `loeschungVonAmtsWegen200` | § 200 | Befund 9; sonst stimmt |
| `klageBefugtNichtigkeit201`, `giltBeiNichtigkeit201` | § 201 | stimmt |
| `jahresabschlussNichtig202`, `heilungJahresabschluss202` | § 202 | Befund 9; sonst stimmt |
| `aufgeloestDurchZeitablauf203`, `aufloesungsBeschluss203`, `aufloesungInsolvenz203` | § 203 | Befund 12; sonst stimmt |
| `anmeldung204`, `abwicklungFindetStatt205` | §§ 204, 205 | stimmt |
| `abwickler206`, `gerichtlicheBestellung206`, `abberufungDurchHauptversammlung206` | § 206 | stimmt |
| `anmeldung207`, `mangelEntgegenhaltbar207`, `glaeubigerAufgerufen208` | §§ 207, 208 | stimmt |

## Rechtsprechung (Einordnung gegen den Rechtssatztext)

| Rechtssatz | Gericht, Geschäftszahl | passt |
|---|---|---|
| RS0109375 | OGH 6Ob200/97y | ja |
| RS0117291 | OGH 7Ob267/02v | ja |
| RS0117292 | OGH 7Ob267/02v | ja |
| RS0129728 | OGH 5Ob4/14w | ja |
| RS0112750 | OGH 6Ob4/99b | ja |
| RS0130088 | OGH 6Ob90/14z | ja |
| RS0049477 | OGH 7Ob703/89 | ja |
| RS0120517 | OGH 7Ob300/05a | ja |
| RS0120516 | OGH 7Ob300/05a | ja |
| RS0127100 | OGH 6Ob31/11v | ja |
| RS0131161 | OGH 6Ob169/16w | ja |
| RS0118362 | OGH 4Ob241/03z | ja |
| RS0119153 | OGH 4Ob85/04k | ja |
| RS0059771 | OGH 6Ob8/74 | ja |
| RS0049471 | OGH 7Ob703/89 | ja |
| RS0121481 | OGH 4Ob101/06s | ja (Relevanztheorie beim Auskunftsrecht) |
| RS0080297 | OGH 1Ob586/94 | ja |
| RS0114611 | OGH 10Ob32/00d | ja |
| RS0049464 | OGH 7Ob703/89 | ja |
| RS0114610 | OGH 10Ob32/00d | ja; betrifft die Einberufung durch ein Vorstandsmitglied ohne Vorstandsbeschluss |
| RS0080299 | OGH 1Ob586/94 | ja |
| RS0080300 | OGH 1Ob586/94 | ja |
| RS0130090 | OGH 6Ob90/14z | ja |
| RS0130091 | OGH 6Ob90/14z | ja |
| RS0049489 | OGH 1Ob676/84 | ja |
| RS0080305 | OGH 1Ob586/94 | ja (siehe Befund 9) |
| RS0049388 | OGH 8Ob605/90 | ja |
| RS0121129 | OGH 6Ob15/05g | ja |
| RS0121130 | OGH 6Ob15/05g | ja |
| RS0117064 | OGH 6Ob164/02i | ja |

VwGH und VfGH zu §§ 174, 192, 196, 199, 203 (Normsuche): kein Treffer, kein Ergebnis ändert sich.

## Zusatzfragen

1. **§§ 169–173:** Fünf Jahre ab Eintragung, Hälfte des bei der Ermächtigung (Eintragung) vorhandenen Kapitals, Mehrheit nur vergrößerbar, Ausschluss des Bezugsrechts mit Bericht zwei Wochen vor dem Aufsichtsratsbeschluss und Zustimmung: stimmt. Sacheinlage ohne Festsetzung nach Eintragung: stimmt; vor Eintragung siehe Befund 5.
2. **§ 174:** Beschluss auch für Genussrechte (Abs 3); die fünf Jahre gelten nur für Wandelschuldverschreibungen; Monatsfrist nach Geschäftsjahresende; Bezugsrecht auch Abs 4. Offen ist nur die Veröffentlichung (Befund 4).
3. **§§ 175–181:** Herabsetzung des Nennbetrags vor Zusammenlegung: 100.000 Aktien, neues Kapital 70.000 € → 0,70 € je Aktie → Zusammenlegung; 10.000 Aktien → 7 € → Nennbetrag genügt. Wirkung mit Eintragung, Forderung vor Eintragung, sechs Monate, Zahlung erst nach Ablauf und Befriedigung oder Sicherheit: stimmt (Befund 6). Alte Fassung vor 1.12.2022: `none`; Befund 16. § 181 Frist und Hemmung: stimmt.
4. **§§ 182–191:** Rücklagen über 10 % aufzulösen, Gewinnsperre mit 4 % und zwei Jahren, drei Monate bei Rückwirkung, § 189: stimmt bis auf Befunde 3 und 8. Die Aussage, § 183 nenne keinen Mindestnennbetrag, trifft zu: bei 50.000 € Kapital und 7.000 € gebundener Rücklage sind nach § 183 2.000 € aufzulösen, während § 186 an 10 % des Mindestkapitals (7.000 €) anknüpft. GmbH-Funktionen werden weiterverwendet, nicht doppelt gerechnet.
5. **§§ 192, 193:** Zwangseinziehung nur mit Satzung vor Zeichnung, Wege des Abs 3, Rücklage nach Abs 5, Zeitpunkt je Fall, Verbindung zu § 65: stimmt; Befunde 7 und 10. OGH 6Ob80/07v (Firmenbuchsache zur vereinfachten Einziehung) ändert kein Ergebnis. Die Normsuche ‚§ 192 AktG‘ liefert nur diese Entscheidung, die Wortsuche Einziehung und Kapitalherabsetzung nur OGH 6Ob90/14z; die übrigen der 30 ungelesenen Entscheidungen sind nicht gelesen.
6. **§§ 195–198:** Klagebefugnis je Ziffer und 5 % stimmen; dass Z 2 nur Nichtteilnehmer erfasst, stützt OGH 1Ob32/10b (kein Befund, könnte zitiert werden). Monatsfrist: Beschluss 4.3.2026, rechnerisches Ende Samstag 4.4.; 5.–7.4. `offen`, ab 8.4. `nein`. ‚Bei Gericht einlangen‘: OGH 5Ob2124/96f behandelt die Frist als materiellrechtlich, maßgebend ist der Eingang; damit kein Postlauf und keine Gerichtsferien, gleich wie bei `GmbHG/Beschlussanfechtung41`. Von den nicht modellierten Absätzen verschweigt nur Abs 6 S 2 eine Rechtsfolge (Befund 13); Abs 3 S 1 (Anordnung zum Zeitpunkt der Klagebeantwortung) ist vertretbar.
7. **§§ 199–202:** Katalog samt Verweisen abschließend, Heilung je Grund (Beurkundung sofort, drei Jahre, Abs 3), nicht eingetragene Beschlüsse, sechs Monate beim Jahresabschluss: stimmt; anhängige Klage Befund 9. Zu Klagen Dritter nach § 201 wurde nichts gefunden, was `nichtGeregelt` widerlegt.
8. **§§ 203–208:** Zum Sanierungsverfahren Befund 12. Die Regierungsvorlage des Insolvenzrechtsänderungs-Begleitgesetzes ersetzt in § 203 Abs 1 Z 3 „des Konkurses“ durch „des Konkursverfahrens“; das stützt, dass die Eröffnung eines Sanierungsverfahrens kein Grund dieser Ziffer ist (Erläuterungen nicht gelesen). Keine Abwicklung bei Insolvenz, Abwickler (5 %, drei Monate), dreimaliger Aufruf: stimmt.
9. **Die zwei Fragen:** Beide beginnen mit Ja oder Nein, verwenden ‚Sie‘ und haben höchstens fünf Sätze in klarer Sprache. Frage zu § 196: richtig, aber der erste Satz ist nicht getragen (Befund 14). Frage zu § 178: falsche Beruhigung (Befund 2). Zu `AktG.Grundzuege` und den Paketen auf main kein Widerspruch gefunden; die 5-%-Rechnung steht dreimal (`quorum196` und `gerichtlicheBestellung206` ohne die Prüfung Grundkapital > 0). Paket 5 (noch nicht auf main) rechnet Ähnliches doppelt: Kapitalmehrheit und Gattungen (§ 149 verlangt je Gattung auch die Stimmenmehrheit, Paket 6 nur das Kapital), Stückzahlverhältnis, Sperre durch ausstehende Einlagen (`ausstehendeSperren149` gegen `hindertAusgabe170`, andere Typen). Vor dem Merge von Paket 5 zusammenführen. Mit Paket 4 keine Namenskollision; dessen Ergebnisse gehen als Eingaben ein. Funktionen, die nur wiedergeben oder auflisten: `giltSinngemaess182`, `giltBeiNichtigkeit201`, `klageBefugtNichtigkeit201`, `loeschungVonAmtsWegen200`, `einzelheitenFestgelegt192`, `anmeldungVollstaendig176`, `hinterlegung174`.
10. **Rechenproben von Hand:**
    * 169–173: Eintragung 5.3.2021, 60 Monate: am 5.3.2026 `ja`, am 6.3. `nein`. Kapital 1.000.000 €: 500.000 € zulässig, mehr nicht.
    * 174: Geschäftsjahresende 31.12.2025, ein Monat: Samstag 31.1.2026, verschoben auf 2.2.2026.
    * 175–181: Eintragung 5.3.2026, sechs Monate: Samstag 5.9.2026, Meldung noch am 7.9. rechtzeitig; Zahlung schon am 6.9. möglich (als Annahme geführt).
    * 182–191: Restkapital 500.000 €, gebundene Rücklagen 80.000 €: 30.000 € aufzulösen.
    * 192/193: unentgeltlich überlassene Aktien mit Betrag 20.000 €: 20.000 € in die gebundene Rücklage.
    * 195–198: Kapital 1.000.000 €: Quorum 50.000 €; Frist siehe Frage 6.
    * 199–202: Jahresabschluss eingereicht 30.6.2025, Mitwirkungsfehler: ab 31.12.2025 geheilt.
    * 203–208: 1.000.000 € Kapital: Minderheit ab 50.000 € und drei Monaten Besitz.
11. **Nicht modellierte Stellen:** Die Begründungen tragen (Verweisungen, Gerichtszuständigkeit, Anmelde- und Formvorschriften, Ermessen) mit den Ausnahmen `p195/abs2/satz2` (Befund 1), `p197/abs6/satz2` und `p181/abs2/satz2` (Befund 13).
12. **Ergebnistypen:** `none` als ‚kein Anlass‘ (Befund 10), Anspruch mit Betrag 0 (Befund 6), fehlende Wertung beim Sondervorteil (Befund 1), fehlende Eingaben (Befunde 3, 8, 9, 11). `ruecklagenEinstellung192 .ordentlich` gibt 0 zurück, was ‚hier nicht angeordnet‘ meint. Sonst kein unzulässiger Umkehrschluss gefunden.
13. **@key:** Die Schlüssel sitzen an Funktionen, die die Stelle abbilden; bei den in Frage 9 genannten Wiedergabe-Funktionen ist das nur eine Auflistung. Einschränkungen: `p183` (Befund 8), `p174/abs2/satz3` (Befund 4).
14. **Schnittstellen und Rechtsprechung:** siehe Frage 9 und die Tabelle.
15. **Übergang:** Vor den gelesenen Fassungen kommt `none`. § 262 wird nicht genannt; Befunde 7, 16, 17.
16. **Werkzeuge und Tests:** siehe ‚Werkzeuge‘. Grenztests fehlen dort, wo Eingaben fehlen (Rückwirkung bei § 189, Befriedigung ≥ Forderung mit Anspruch, anhängige Klage bei § 200). Jedes Modul hat einen verständlichen Befund-Abschnitt.

## Satz für Satz

Geprüft ohne Abweichung: §§ 169, 170 Abs 2 und 3, 171, 173, 174 Abs 1, 2 S 1 und 2, 3 und 4, 175–177, 179, 180, 181 Abs 1, 182, 184–188, 189 Abs 1, 190, 192 Abs 1, 4–6, 193, 196, 197 Abs 2, 198 Abs 1 S 3 und 4 und Abs 2, 199, 200 Abs 1–3, 201, 202, 203 Z 1, 2 und 4, 204–208.

Ohne eigene Nummer: `festsetzungSacheinlage172` gibt bei Festsetzung in der Ermächtigung `inZeichnungsschein = false`, obwohl die Verweisung auf die Zeichnungsvorschriften die Festsetzungen dort ohnehin verlangen kann. Bei `schadenersatz198` sollte `klaeger` die Zahl der Kläger mit Verschulden sein. § 178 rechnet die Meldefrist mit Verschiebung des Endes, andere Fristen des Pakets lassen diese Frage `offen`.

## Eigene Mutanten

Keine (Vorgabe).

## Gegenprobe Offenes Recht

Nicht gemacht.

## Nicht geprüft

* Kein Build, kein Gate, keine Mutation; Theoreme nur gelesen, nicht ausgeführt.
* Die Angaben des Paketberichts zu Mutanten.
* Erläuterungen zum Insolvenzrechtsänderungs-Begleitgesetz; Kommentarliteratur.
* Nicht alle Treffer der Entscheidungssuchen.
* Die Pakete 4 und 5 nur an der Schnittstelle.

## Zahl je Klasse

| Klasse | Zahl |
|---|---|
| 1 | 4 |
| 2 | 9 |
| 3 | 1 |
| 4 | 3 |

**Urteil: nach kleinem Fix.**

## Erledigung

1. Schutzwürdiges Interesse (§ 100 Abs 3) ist eine dritte Wertung in `Mangel195.sondervorteil`; bleibt sie offen, bleibt das Ergebnis offen.
2. Die Antwort zu § 178 sagt ‚Ja, meistens‘ und nimmt die vereinfachte Herabsetzung aus; der Satz trägt das mit `giltSinngemaess182`.
3. Die Rückwirkung ist Eingabe bei `nichtig189` und `veroeffentlichungZulaessig191AG`.
4. `erklaerung174` führt je Lesart, was zu veröffentlichen ist; die zweite Lesart steht als Wortlautfrage.
5. § 172 Abs 4 Satz 4 steht als Wortlautfrage im Kopf.
6. Kann die ganze Forderung verlangt werden, gibt es keinen Anspruch auf Sicherheit.
7. `wege192` bekommt den Beginn des Geschäftsjahres und gibt davor `none`.
8. Neu `zulaessig183` mit der Voraussetzung der GmbH-Funktion.
9. Die anhängige Klage ist Eingabe bei `heilung200` und `heilungJahresabschluss202`; das Ergebnis ist dann `offen`. RS0080305 trägt nach seinem Text kein Nein.
10. `entgeltWirksam192` bekommt den Weg und gibt einen Ausgang: ordentlich `ausgeschlossen`, andere Wege `offen`, ohne Anlass `nichtGeregelt`.
11. `urteilWirkt198` fragt, ob für nichtig erklärt wurde.
12. 8Ob9/22i ist als Analogie aus dem GmbH-Recht genannt, mit beiden Sichten.
13. `streitwert197` und `gemeinsamEingetragen181` sind modelliert.
14. Der Satz zu § 196 trägt den ersten Satz der Antwort mit `anfechtungsgrund195`.
15. Der Kopf sagt ‚Durch Zeitablauf heilt ohne Eintragung nichts‘.
16. Zu § 262 Abs 44 steht, dass er nur das Inkrafttreten anordnet.
17. § 262 Abs 16 steht in den Annahmen; die Module kennen den Tag der Einberufung nicht.

Zur Zusatzfrage 9: Entfallen oder zusammengefasst sind `giltBeiNichtigkeit201`, `klageBefugtNichtigkeit201`, `einzelheitenFestgelegt192`, `anmeldungVollstaendig176` und `hinterlegung174`. `giltSinngemaess182` und `loeschungVonAmtsWegen200` bleiben. Die Fünf-Prozent-Rechnung steht einmal (`Grundzuege.fuenfVomHundert`). Die Frist bei § 178 rückt nach `Regel.zivilrecht`, weil die Meldung eine Erklärung ist. Die Doppelungen mit Paket 5 stehen im Paketbericht unter ‚Folgearbeit‘.

Offen: Die anhängige Klage (§§ 200, 202) und die Sperre auf den anderen Wegen der Einziehung bleiben `offen`. 8Ob9/22i ist nur Analogie. Nicht gelaufen sind Gate, Vollbau, Verweis-Check und Negativkontrollen.

Mutation der geänderten und neuen Definitionen: 151 Mutanten, 128 gültig, 122 getötet, 6 überlebt (ohne Wirkung auf das Verhalten), 23 ungültig.

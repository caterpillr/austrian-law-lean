# Review: ArbVG Paket 5 (§§ 173 bis 207), Zweig `arbvg-5`

Inoffiziell, keine Rechtsauskunft. Bericht eines KI-Agenten der Maintainer.

Zweitleser, 26. Dezember 2026, nur gelesen. Umfang: `git diff main...arbvg-5`. Nichts gebaut, keine Mutation, kein Gate mit Lean.

**Ergebnis: nicht mergen, bevor K1 behoben ist.** K1: 7, K2: 16, K3: 3, K4: 7.

Module abgekürzt: EG176 = `ArbVG/EuropaGruppe176.lean`, VG177 = `Verhandlungsgremium177`, GE183 = `GremiumEnde183`, EV189 = `EuropaVereinbarung189`, ER194 = `EuropaRat194`, ES202 = `EuropaSchluss202`, F = `Fragen/EuropaeischerBetriebsrat`.

## Fragen und falsche Ergebnisse zuerst

### K1: falsches Rechtsergebnis

**K1.1 Klagefrist: Postlauf wird mitgerechnet.** GE183 `arbvgKlageRechtzeitig` (Z. 178 bis 180), Kopf, Befunde, `arbvg_klagefrist`.
§ 169: „Für die Berechnung und den Lauf der in diesem Bundesgesetz festgesetzten Fristen gelten die Bestimmungen der §§ 32 und 33“ AVG. § 33 Abs 3 AVG: Die Tage des Postenlaufes werden nicht eingerechnet. RS0052030 (zu §§ 105 Abs 4, 107) wendet das auf eine Klagefrist des ArbVG an; `site/befunde.md` und `Wahlanfechtung59` sagen dasselbe. Paket 6 (in Arbeit) rechnet die gleichartigen Klagen der SE mit Postaufgabe (RS0052030, Analogie). Die Module widersprechen sich also.
Folge: Aufgabe am 10. April 2026, Einlangen am 14. April: das Modell sagt verspätet.
Vorschlag: `rechtzeitigMitPostlauf` mit Aufgabetag, Übertragung von RS0052030 als Analogie kennzeichnen, Befund und Beispiel ändern.

**K1.2 Mittelbare Kapitalmehrheit fällt weg.** EG176 `arbvgKapitalmehrheit`, `Beteiligung.kapitalEigen`.
§ 176 Abs 3: „wenn ein Unternehmen in bezug auf ein anderes Unternehmen direkt oder indirekt … die Mehrheit des gezeichneten Kapitals dieses Unternehmens besitzt“ (Z 3). Abs 5 nennt zwar nur Stimm- und Ernennungsrechte, „indirekt“ in Abs 3 gilt aber auch für Z 3. Das Modell hat nur eigenes Kapital.
Beispiel: M hat 100 % an T, T hat 60 % des Kapitals (keine Stimm- oder Bestellrechte) an E. Gesetz: Vermutung für M. Modell: keine.
Vorschlag: `kapitalMittelbar` ergänzen; den Befund „nicht das Kapital“ auf die Zurechnung fremder Rechnung nach Abs 5 beschränken.

**K1.3 Vertreter aus Nichtmitgliedstaaten zählen als Mitglieder.** VG177 `arbvgGremiumGroesse`, EV189 `arbvgBetriebsratGroesse`, beide Beispiele (13, 12).
§ 178 Abs 2: „Zusätzlich können den Verhandlungen Arbeitnehmervertreter aus Nichtmitgliedstaaten beigezogen werden, sofern zentrale Leitung und besonderes Verhandlungsgremium dies vereinbaren.“ (§ 192 Satz 2: sinngemäß.) Beigezogen ist nicht entsendet. Wer die Zahl in Anwesenheitsquorum oder Zweidrittelmehrheit einsetzt, rechnet falsch.
Vorschlag: Größe = Sitze nach Abs 1; Beigezogene getrennt ausgeben.

**K1.4 § 206 Abs 9 Z 2: eine Voraussetzung fehlt.** ES202 `arbvgTeilVGilt`.
„… eine Vereinbarung abgeschlossen oder überarbeitet wurde, die eine länderübergreifende Unterrichtung und Anhörung der Arbeitnehmer vorsieht“. Die Funktion kennt nur das Datum. Eine 2010 geschlossene Vereinbarung ohne solche Unterrichtung ergibt `nein` (V. Teil gilt nicht).
Vorschlag: Parameter `laenderuebergreifend`, Grenztest.

**K1.5 § 206: Fristen ohne § 33 Abs 2 AVG.** ES202 `arbvgMitteilenBis`, `arbvgEinbeziehung`, `arbvg_206_stichtage`.
§ 169 gilt auch hier; § 33 Abs 2 AVG in der Fassung von 1997 (NOR12063020): Endet die Frist an Samstag, Sonntag, Feiertag oder Karfreitag, ist der nächste Werktag der letzte Tag. 22. 12. 1996 ist ein Sonntag (richtig: 23. 12.), 22. 3. 1997 ein Samstag (richtig: 24. 3.). Der Satz beweist `arbvgEinbeziehung false ⟨1997, 3, 23⟩ 10 6 = false`: falsch.
Dass es „ohne Verschiebung“ gerechnet ist, steht im Kopf, ist aber weder begründet noch eine offene Lesart.
Vorschlag: Fristbausteine mit Kalender 1996/97 und 2000.

**K1.6 „Pflicht nicht erfüllt“, wo keine besteht.** EG176 `arbvgOrganpflichtErfuellt`, `arbvgLeitungspflicht`.
§ 173 Abs 1 verlangt das Gremium und den Betriebsrat bzw. das Verfahren „nach Maßgabe der Bestimmungen des V. Teiles“. Ohne Antrag oder Vorschlag (§ 177 Abs 1) ist kein Gremium zu errichten; nach einem Beschluss gemäß § 188 Abs 1 gibt es nach § 188 Abs 3 keinen Betriebsrat kraft Gesetzes; bei Altvereinbarungen (§ 206) gilt der V. Teil nicht.
`arbvgOrganpflichtErfuellt ja nein nein nein = nein` auch in diesen Fällen.
Vorschlag: Antrag, Beschluss und Ausnahme als Eingaben, sonst `offen` bzw. „keine Pflicht“.

**K1.7 Frage und Befund zum Gewerkschaftssekretär gelten nur für den Betriebsrat kraft Gesetzes.** F `frage_ebr_gewerkschaftssekretaer`, `site/befunde.md` Punkt 2, VG177 Befunde, EV189.
§ 193 steht im 3. Hauptstück („Europäischer Betriebsrat kraft Gesetzes“, ab § 191). § 191 Abs 2: „Sofern in den Vereinbarungen gemäß den §§ 189 oder 190 nichts anderes bestimmt ist, gelten die Bestimmungen dieses Hauptstückes nicht für diese Vereinbarungen.“ Für den vereinbarten Europäischen Betriebsrat, den Regelfall, gilt das Verbot also nicht.
Vorschlag Antwort: „Beim Europäischen Betriebsrat kraft Gesetzes nur, wenn er selbst Betriebsratsmitglied ist. Gibt es eine Vereinbarung, kommt es auf deren Inhalt an. In das Gremium, das verhandelt, kann er entsendet werden.“

### Zu Frage 2: § 193 mit § 180 Abs 3a und § 53 Abs 4

* Wortlaut: § 193 schränkt nur die „Entsendung von Vertretern der zuständigen freiwilligen Berufsvereinigung oder gesetzlichen Interessenvertretung“ ein. Nach § 179 Abs 1 kommen sonst nur Betriebsratsmitglieder in Betracht. Ohne Betriebsrat bleibt nach dem Wortlaut niemand. Die Lesart ist also textnah.
* § 53 Abs 4 Satz 1: „Sind mindestens vier Betriebsratsmitglieder zu wählen, sind auch Vorstandsmitglieder und Angestellte einer zuständigen freiwilligen Berufsvereinigung der Arbeitnehmer wählbar.“ Gemeint sind also in den Betriebsrat gewählte Gewerkschafter. Vertreter der gesetzlichen Interessenvertretung nennt § 53 Abs 4 nicht; das Modell lässt sie mit `verbandsvertreter true` trotzdem zu.
* Materialien, RV 901 BlgNR 24. GP, zu Z 31 (§ 180 Abs 3a), gelesen: Die Bestimmung regle die Entsendung ‚in das besondere Verhandlungsgremium‘ und schließe die Lücke ‚in Bezug auf die Repräsentation der österreichischen Arbeitnehmer im besonderen Verhandlungsgremium‘. Zum Europäischen Betriebsrat steht dort nichts. Materialien von 1996 zu § 193 nicht gelesen.
* Richtlinie 2009/38/EG, Anhang I Nr 1 lit b: Der Europäische Betriebsrat ‚setzt sich aus Arbeitnehmern‘ des Unternehmens zusammen, ‚die von den Arbeitnehmervertretern aus ihrer Mitte oder, in Ermangelung solcher Vertreter, von der Gesamtheit der Arbeitnehmer gewählt oder benannt werden‘. Danach wäre auch ein Kammerbediensteter nicht vorgesehen, wohl aber ein von der Belegschaft gewählter Arbeitnehmer.

**Urteil:** kein Fehler im Sinn der Fehlerseite (kein falscher Verweis, keine falsche Zahl), sondern eine Lücke mit Spannung zum Unionsrecht. Im Modell soll die Entsendung ohne jeden Betriebsrat `offen` sein, nicht „niemand“ (K2.1).

**Wortlaut für `site/befunde.md`:** „**Europäischer Betriebsrat ohne Betriebsrat: unklar, wer für Österreich kommt.** Das betrifft den Europäischen Betriebsrat, der ohne Vereinbarung kraft Gesetzes entsteht. Gibt es in Österreich keinen Betriebsrat, soll die Arbeiterkammer entsenden. Ihre eigenen Leute darf sie aber nach dem Wortlaut nicht schicken, und eine Regel für andere Beschäftigte fehlt. Nach der EU-Richtlinie müsste hier die Belegschaft selbst wählen.“
(„Arbeiterkammer“ nur, wenn man die Land- und Forstwirtschaft mitdenkt: sonst „gesetzliche Vertretung der Arbeitnehmer“.)

### Zu Frage 3: die zwei anderen Spannungen
Beide tragen. Art 6 Abs 5 lautet wie zitiert; das ArbVG verlangt für den Abschluss nichts Strengeres als § 183 Abs 2; `offen` ist richtig. Anhang I Nr 1 lit f sagt vier Jahre. § 272 Abs 30 nennt § 196 Abs 1 erster Satz und § 201 Abs 1: fünf Jahre für Organe, die nach dem 31. 12. 2016 konstituiert werden, sonst vier. Das Modell rechnet so; die Vorfassungen NOR12112311 und NOR40123126 stimmen.

### Zu Frage 9: Frühjahr 2020
§ 170 Abs 1 spricht von „Organen der betrieblichen Interessenvertretung“, deren „Tätigkeitsdauer“ endet, bis ein Organ „gewählt worden ist“. Das Verhandlungsgremium hat keine ablaufende Tätigkeitsdauer: nicht einschlägig. Beim Europäischen Betriebsrat spricht „gewählt“ dagegen (er wird entsendet), § 175 („Organe der Arbeitnehmerschaft“) und der Zweck eher dafür. Empfehlung: `offen`, wenn das reguläre Ende zwischen 16. 3. und 31. 12. 2020 liegt (Vierjahresorgane von 2016 sind betroffen), wie es Paket 6 für die SE macht. Siehe K2.4.

## K2: unehrlicher Typ, Umkehrschluss, Widerspruch

1. **EV189 `arbvgEntsendbar193`:** entscheidet die Lage ohne Betriebsrat und lässt gesetzliche Vertreter über `istMitglied` zu. Vorschlag: Lage als Eingabe, `Wertung`; § 53 Abs 4 nur für die freiwillige Berufsvereinigung.
2. **EG176 `arbvgUnterrichtungOk`:** § 173 Abs 2 Satz 2 verlangt, dass Zeitpunkt, Weise und Inhalt angemessen sind „und es den Arbeitnehmervertretern ermöglichen, die möglichen Auswirkungen eingehend zu bewerten“ samt Vorbereitung von Anhörungen. Die zweite Voraussetzung fehlt.
3. **VG177 `arbvgEinholen`:** § 177 Abs 3 Satz 3 („ist verpflichtet, die erforderlichen Informationen und Unterlagen bei der zentralen Leitung einzuholen“) kennt die Voraussetzung „liegt örtlich nicht vor“ nicht.
4. **ER194 `arbvgImAmt`:** sagt für Ende 2020 schlicht `nein` (siehe Frage 9).
5. **ES202 `arbvgAlteRegelungGilt`:** `false _ = nein` und „sonst gilt dieses [3. Hauptstück]“. § 203a Abs 3: Während der Verhandlungen gelten die bestehenden Vereinbarungen weiter; mit neuer Vereinbarung gilt diese. Die Begründung zu `@nicht-modelliert p203a/abs3` trägt nicht.
6. **ES202 `arbvgTeilVGilt`, Z 2:** Das Gesetz sagt auch: „auf solche Vereinbarungen sind auch nach dem 5. Juni 2011 die Bestimmungen des V. Hauptstückes in der am 5. Juni 2011 geltenden Fassung anzuwenden“. Ein bloßes `nein` verschweigt das. Eigener Ausgang „alte Fassung“.
7. **ES202 `arbvgAuflegenBis`:** „binnen drei Tagen nach diesem Zeitpunkt“ kann den Stichtag oder die Mitteilung meinen (dann wäre Auflegen erst danach möglich). Als Lesart kennzeichnen oder `offen`.
8. **VG177 `arbvgNaechsterSchritt`:** § 181 Abs 5 knüpft die Verbandsinformation an die Einberufung („unverzüglich nach der Einberufung der Sitzung“), das Modell reiht sie nach die Sitzung.
9. **EG176 `arbvgVorrang`/`arbvgRang`:** beachten weder Abs 6, Abs 7 noch den Gegenbeweis. Eine Bank mit Bestellrecht geht so der wirklichen Mutter mit Stimmenmehrheit vor.
10. **VG177 `arbvgOrganBetrieb`:** mehrere Betriebsräte desselben Unternehmens ohne Betriebsausschuss und ohne Zentralbetriebsrat ergeben still „der Betriebsrat“. Nach § 180 Abs 2 Satz 2 ist Abs 1 nur „sinngemäß“ anzuwenden; wer dann beschließt, ist offen.
11. **EV189 `arbvgDreiJahreOhneVereinbarung`:** `antrag.or vorschlag` nimmt den Antrag auch dann, wenn der Vorschlag früher war. § 191 Abs 1 Z 3 sagt nicht, welcher zählt. Lesart nennen oder `offen`.
12. **ES202 `arbvgRechte205`:** Sprecher und Verfahrensvertreter erhalten die Rechte unabhängig von der Staatsangehörigkeit bzw. Zuordnung zu Österreich. Ob „österreichischen“ in § 205 Abs 1 auch sie erfasst, ist offen (vgl. § 172); der Satz legt `true` fest.
13. **ES202 `arbvgVerfolgbar207`:** „nur zu verfolgen und zu bestrafen, wenn“ ist eine notwendige Bedingung. `true` ohne Prüfung der Subsidiarität (Abs 1) verspricht mehr; umbenennen (etwa „Strafantrag rechtzeitig und berechtigt“).
14. **GE183/ER194 Jahr 2020 bei Klagefristen:** „nicht geprüft“ steht im Kopf, die Funktion liefert trotzdem ein Ergebnis. Paket 6 gibt dort `ungeprueft2020`.
15. **Unmögliche Eingaben:** `arbvgEntsendungsbeschluss 10 5 9 0 = true`, `arbvgAbschlussmehrheit 10 10 20 0 = ja`, `arbvgBeschlussfaehig 0 0 = true`, mehr Anwesende als Mitglieder, `arbvgSitze` mit Staat größer als Gesamtzahl, Verweigerung ohne Antrag oder Vorschlag ergibt Betriebsrat kraft Gesetzes.
16. **Identitäten und Verneinungen mit `@key`:** `arbvgZutritt203` (Identität; Schweigen ohne Unterrichtung wird „nein“), `arbvgNachFristablauf`, `arbvgGesetzlicherWeg` (der Name verspricht mehr: `true` heißt nur „nicht durch § 188 Abs 3 gesperrt“), `arbvgFolge201`. `arbvgKostenBr`, `arbvgMitgliedBr`, `arbvgNachentsendungBr` sind reine Weiterreichungen (als Verweis vertretbar).

## K3: fehlende Prüfung

1. **`@key` ohne Rechnung** (die 112/112 überschätzen): `p173/abs5/satz2` (Umfang und Ebene kommen nicht vor), `p181/abs2/satz1`, `p181/abs4/satz2`, `p196/abs2/z3` und `p196/abs4/z6` (die Monatsfrist der Klage wird für den Europäischen Betriebsrat nirgends gerechnet), `p198/abs2` (keine Eingabe „Leitung außerhalb“; gerechnet wird nur durch Wahl der Eingaben), `p192/t1/satz2` (falsch gerechnet, K1.3).
2. **Kein Rechtsprechungssatz** (AGENTS.md, Mindestumfang: mindestens einer mit ECLI); RS0134580 bis RS0134582 und RS0121875 stehen nur im Kopf.
3. **`PLAN.md`** nicht nachgeführt.

## K4: Text

1. **`site/befunde.md` Punkt 3:** „neu verhandelt wird nach fünf statt vier Jahren“ ist falsch. § 201: Nach fünf Jahren wird nur beschlossen, **ob** verhandelt wird, beim Betriebsrat kraft Gesetzes, und vier Jahre bei Konstituierung vor 2017. Vorschlag: „**Europäischer Betriebsrat: zwei Abweichungen von der EU-Richtlinie.** Für die Vereinbarung genügt nach dem Wortlaut die einfache Mehrheit der abgegebenen Stimmen, die Richtlinie verlangt die Mehrheit aller Mitglieder. Ob neu verhandelt wird, entscheidet der Betriebsrat kraft Gesetzes erst nach fünf statt nach vier Jahren.“ Punkt 2 siehe oben. Punkt 1 ist gedeckt; ergänzen: „in EU und EWR“ und Verhandlungsgremium wie Betriebsrat nennen. Alle drei tragen Lean-Namen (im Auftrag nicht erwünscht).
2. **F `frage_ebr_bankanteile`:** für Laien unverständlich und falsche Entwarnung. Art 3 Abs 5 lit a der Verordnung 139/2004 verlangt vorübergehenden Erwerb zur Veräußerung, grundsätzlich binnen eines Jahres, ohne Stimmrechtsausübung zur Bestimmung des Wettbewerbsverhaltens; lit c betrifft Beteiligungsgesellschaften. Vorschlag: „Meist kommt es darauf an, wozu die Bank die Anteile hält. Hält sie sie nur vorübergehend zum Weiterverkauf und steuert damit nicht das Geschäft, gehören Sie dadurch nicht zur Gruppe. Sonst kann auch eine Bank herrschen.“
3. **F `frage_ebr_berichten`:** „Gegenüber anderen gilt sie“ sagt nicht, was geheim ist. § 115 Abs 4 betrifft Geschäfts- und Betriebsgeheimnisse und vertrauliche persönliche Angelegenheiten. So nennen, sonst entsteht ein falscher Alarm.
4. **F `frage_ebr_sitz_kleines_land`:** „Staat“ muss „EU- oder EWR-Staat“ heißen. Auch sonst nennt keine Antwort, dass österreichisches Recht gemeint ist.
5. **F `frage_ebr_kommt_bei_saeumiger_leitung` und `…_strafantrag`:** Bedingungen fehlen (wirksamer Antrag von 100 Beschäftigten aus zwei Staaten; kein Beschluss nach § 188) bzw. „gerichtlich strafbare Fälle ausgenommen“.
6. **EV189 `## Spannungen` § 193:** Die Wiedergabe von Anhang I Nr 1 lässt den entscheidenden Satz der lit b weg; die RV zu Z 31 ergänzen. VG177: Art 5 Abs 2 lit a gegen § 180 Abs 3a ist eher eine Spannung (Unionsrecht) als eine bloße Wortlautfrage.
7. **GE183 Befunde** „muss … einlangen“: mit K1.1 ändern.

## Wortvergleich

| Funktion | Stelle | Urteil |
| --- | --- | --- |
| `arbvgOrganpflichtErfuellt` | § 173 Abs 1 | Abweichung K1.6 |
| `arbvgUnterrichtungOk` | § 173 Abs 2 S 2 | Abweichung K2.2 |
| `arbvgAnhoerungOk` | § 173 Abs 3 | stimmt |
| `arbvgLaenderuebergreifend` | § 173 Abs 4, 5 | stimmt; Abs 5 S 2 nicht gerechnet |
| `arbvgAuskunftErfuellt` | § 174 Abs 2 | stimmt |
| `arbvgLeitungspflicht` | § 174 Abs 1 | Abweichung K1.6 |
| `arbvgIstGruppe` | § 176 Abs 1 | stimmt |
| `arbvgBestellrecht`, `arbvgStimmenmehrheit` | § 176 Abs 3, 5 | stimmt |
| `arbvgKapitalmehrheit` | § 176 Abs 3 Z 3 | Abweichung K1.2 |
| `arbvgVermutet`, `arbvgBeherrscht` | § 176 Abs 2, 3, 6, 7 | stimmt (bis auf K1.2) |
| `arbvgRang`, `arbvgVorrang` | § 176 Abs 4 | Abweichung K2.9 |
| `arbvgAnwendbaresRecht`, `arbvgInlandsregelVerdraengt` | § 176 Abs 8, 9 | stimmt |
| `arbvgAntragWirksam`, `arbvgGremiumZuErrichten`, `arbvgSprecher` | § 177 Abs 1 | stimmt |
| `arbvgEinbringung`, `arbvgWeiterleitung` | § 177 Abs 2 | stimmt |
| `arbvgAuskunftsrecht` | § 177 Abs 3 S 1, 2 | stimmt |
| `arbvgEinholen` | § 177 Abs 3 S 3 | Abweichung K2.3 |
| `arbvgSitze`, `arbvgSitzeAlle` | § 178 Abs 1 | stimmt |
| `arbvgGremiumGroesse` | § 178 Abs 2 | Abweichung K1.3 |
| `arbvgEntsendbar179`, `arbvgEntsendungsbeschluss` | § 179 | stimmt |
| `arbvgOrganBetrieb` | § 180 Abs 1 | Abweichung K2.10 |
| `arbvgOrganUnternehmen`, `arbvgEntsendeorgan`, `arbvgEinzuladen` | § 180 Abs 2 bis 3a | stimmt |
| `arbvgNaechsterSchritt` | § 181 | Abweichung K2.8 |
| `arbvgSachverstaendigerTeilnahme` | § 182 Abs 2 | stimmt |
| `arbvgBeschlussfaehig`, `arbvgMehrheit183`, `arbvgAbschlussmehrheit` | § 183 | stimmt |
| `arbvgGremiumTaetig` | § 184 Abs 1, 2 | stimmt |
| `arbvgKlagefristEnde` / `arbvgKlageRechtzeitig` | §§ 184, 185 | Ende stimmt / Abweichung K1.1 |
| `arbvgMitgliedImGremium`, `arbvgNachentsendung` | § 185 | stimmt |
| `arbvgKostenTraegt` | § 186 Abs 2 | stimmt (Umfang nach RS0134582) |
| `arbvgAufgabeErfuellt` | § 187 | stimmt |
| `arbvgBeendigungsbeschluss`, `arbvgSperrfristEnde`, `arbvgNeuerAntrag`, `arbvgGesetzlicherWeg` | § 188 | stimmt (Name siehe K2.16) |
| `arbvgFehlendeNummern`, `arbvgVerfahrenVollstaendig` | §§ 189, 190 | stimmt |
| `arbvgSechsMonateVersaeumt`, `arbvgBetriebsratKraftGesetzes` | § 191 Abs 1 | stimmt |
| `arbvgDreiJahreOhneVereinbarung` | § 191 Abs 1 Z 3 | Lesart K2.11 |
| `arbvgHauptstueck3Gilt` | § 191 Abs 2 | stimmt |
| `arbvgBetriebsratGroesse` | § 192 | Abweichung K1.3 |
| `arbvgEntsendbar193` | § 193 | Abweichung K2.1 |
| `arbvgNaechsterSchrittBr`, `arbvgVertretungBr`, `arbvgGeschaeftsordnung`, `arbvgBeschlussBr` | § 194 | stimmt (Vorrang Geschäftsordnung vor Einzelbeauftragung ist Lesart) |
| `arbvgAusschussOk` | § 195 | stimmt |
| `arbvgDauerJahre`, `arbvgBeginnDauer`, `arbvgBrEndet`, `arbvgMitgliedBr`, `arbvgNachentsendungBr` | § 196 | stimmt (Klagefrist fehlt, K3.1) |
| `arbvgImAmt` | § 196 Abs 1 | Abweichung 2020, K2.4 |
| `arbvgKostenBr` | § 197 | stimmt |
| `arbvgBrZustaendig` | § 198 | stimmt; Abs 2 siehe K3.1 |
| `arbvgThema`, `arbvgJahressitzung`, `arbvgAnhoerungBr` | § 199 | stimmt („einmal jährlich“ als Kalenderjahr ist Lesart, nicht genannt) |
| `arbvgAussergewoehnlich`, `arbvgEmpfaenger`, `arbvgTeilnahme200` | § 200 | stimmt |
| `arbvgBeschlussFaelligAm`, `arbvgFolge201` | § 201 | stimmt |
| `arbvgTendenzAnwendbar` | § 202 | stimmt |
| `arbvgAdressat203`, `arbvgZutritt203` | § 203 | stimmt / K2.16 |
| `arbvgWesentlich`, `arbvgNeuverhandlung`, `arbvgMindestgroesse203a` | § 203a Abs 1, 2 | stimmt |
| `arbvgAlteRegelungGilt` | § 203a Abs 4 | Abweichung K2.5 |
| `arbvgVerschwiegenheit` | § 204 | stimmt |
| `arbvgRechte205`, `arbvgSchulung205` | § 205, § 206 Abs 6 | K2.12 / stimmt |
| `arbvgStichtag`, `arbvgAltvereinbarung` | § 206 Abs 1, 7, 8 | stimmt |
| `arbvgMitteilenBis`, `arbvgEinbeziehung` | § 206 Abs 2, 3 | Abweichung K1.5 |
| `arbvgAuflegenBis` | § 206 Abs 2 S 2 | Lesart K2.7 |
| `arbvgTeilVGilt` | § 206 Abs 9 | Abweichung K1.4, K2.6 |
| `arbvgBerechtigt`, `arbvgHoechststrafe`, `arbvgAntragsfrist` | § 207 | stimmt |
| `arbvgVerfolgbar207` | § 207 Abs 2 | K2.13 |

## Fristen (Frage 11)

| Frist | Art | §§ 32, 33 AVG | Modell |
| --- | --- | --- | --- |
| Klage Errichtung/Entsendung, 1 Monat (§§ 184, 185, 196) | Handlung | ja; Postlauf zählt nicht (RS0052030, Analogie) | K1.1; für § 196 nicht gerechnet |
| Neuer Antrag, frühestens 2 Jahre (§ 188) | Sperre | rückt nicht | am Jahrestag `offen`: richtig |
| 6 Monate Verhandlungsbeginn (§ 191 Z 2) | Handlung der Leitung | ja | richtig (10. 9. 2026) |
| 3 Jahre ohne Vereinbarung (§ 191 Z 3) | Handlung | ja | richtig (10. 3. 2026) |
| Amtsdauer 5 bzw. 4 Jahre (§ 196) | Zeitablauf | Verschiebung nicht angeordnet | Jahrestag `offen` |
| Beschluss nach 5 bzw. 4 Jahren (§ 201) | Termin | offen | Kalendertag |
| 3 Monate, 3 Tage, 6 Monate (§ 206) | Handlung | ja | K1.5, K2.7 |
| Strafantrag 6 Wochen (§ 207) | Handlung | ja, Postlauf zählt nicht | richtig (13. 7. 2026) |

Nachgerechnet: Sitze bei 1 000 Beschäftigten: 100 → 1, 101 → 2, 1 000 → 10; 10,01 % (1 001 von 10 000) → 2. Antrag 100/2/2 wirksam, 99 nicht. 3. 3. 2026 plus ein Monat: Karfreitag, Wochenende, Ostermontag, Ende 7. 4.

## Zitate, Rechtsprechung, Werkzeuge

* `zitate.py` (ohne `--offline`) für alle sechs Module OK; `hinweise.py` 0 Fehler (7 Rechtssatzzitate); `stellen.py --streng` 112/112, 206/206; `zitate_gate.py`, `kernlogik.py`, `check_sources.sh --ohne-tests` ohne Fehler; keine doppelten Satznamen gemeldet.
* `stand/`: 36 Einträge neu, keiner der alten verändert; die Dokumentnummern der Köpfe (auch die beiden Vorfassungen) sind vorhanden. `site/build.py`: nur ein Eintrag ergänzt. Keine veröffentlichten Ergebnisse geändert, `CORRECTIONS.md` nicht nötig.
* RS0121874, RS0121875, RS0134580 bis RS0134582: Daten, ECLI und Wiedergabe passen.
* Vermerke ‚0 Treffer‘ stichprobenweise bestätigt (§§ 176, 183, 191, 193, 180, 198, 203a, 206; ‚besonderes Verhandlungsgremium‘ in Entscheidungstexten). Volltextsuche ‚Europäischen Betriebsrates‘ (16 Treffer): OLG Wien 10Ra19/25z und OLG Innsbruck 13Ra17/24h sowie vier geprüfte OGH-Texte behandeln den Europäischen Betriebsrat nicht; VwGH 0 Treffer, VfGH ein nicht einschlägiger. Nichts Widersprechendes gefunden.
* `@nicht-modelliert`: tragfähig bis auf `p203a/abs3` (K2.5). Schwach, aber vertretbar: `p176/abs10`, `p182/abs1`, `p186/abs1` (die Unentgeltlichkeit wäre rechenbar).
* Überschneidung mit `Zentralorgane76`, `Betriebsratsschutz`, `Konzernvertretung88a`: kein Widerspruch gesehen (nur oberflächlich). Mit Paket 6: Widerspruch bei Klagefrist (K1.1) und 2020 (K2.4, K2.14).

## Nicht geprüft

* Kein Lean-Bau, keine Mutation, keine Axiomprüfung; alle Aussagen über Funktionsergebnisse sind vom Code gelesen.
* EuGH C-62/99, C-440/00, C-349/01 (die Module stützen nichts Eigenes darauf).
* Materialien von 1996, zu BGBl. I Nr. 12/2017 und zu § 170; Kalender 1996/97 nur für die zwei genannten Wochentage.
* Fassungen vor dem 6. 6. 2011: Die Funktionen haben kein Stichtagsargument (etwa § 180 Abs 3a, § 201 bis § 203a); für früher antwortet das Modell mit heutigem Recht.
* `Zentralorgane76`, `Betriebsratsschutz`, `Konzernvertretung88a` nicht Satz für Satz verglichen.

## Erledigung

Stand 26. Dezember 2026. Alle Befunde wurden am Normtext nachgeprüft, alle tragen. K3.3 (`PLAN.md`) bleibt der
Hauptsitzung.

### K1

* **K1.1** `arbvgKlageRechtzeitig` nimmt den Aufgabetag und rechnet den Postlauf nicht ein (RS0052030 als Analogie);
  Frühjahr 2020 `offen`. Beispiel im Satz `arbvg_klagefrist`.
* **K1.2** Neues Feld `Beteiligung.kapitalMittelbar`; Beispiel `arbvg_herrschaft_indirektes_kapital`.
* **K1.3** `arbvgGremiumGroesse` und `arbvgBetriebsratGroesse` zählen nur die Sitze; Beigezogene getrennt
  (`arbvgBeigezogen`, `arbvgBeigezogenBr`).
* **K1.4** `arbvgTeilVGilt` verlangt die länderübergreifende Unterrichtung und Anhörung.
* **K1.5** Die Fristen des § 206 verschieben nach § 33 Abs. 2 AVG mit einem Kalender 1996, 1997 und 2000
  (`arbvgKalender206`): 23. Dezember 1996 und 24. März 1997. Weil `Grundlagen.Datum.toTag` erst ab 2000 gilt, wird um
  400 Jahre verschoben gerechnet (`arbvgTagAlt`).
* **K1.6** `arbvgOrganpflichtErfuellt` und `arbvgLeitungspflicht` haben die Eingaben Antrag, Beschluss und Ausnahme
  und den Ausgang `keinePflicht`.
* **K1.7** Frage, Befund der Webseite und Modulbefunde beschränken das Verbot auf den Betriebsrat kraft Gesetzes.

### K2

1. `arbvgEntsendbar193` nimmt Geltung des 3. Hauptstückes und die Lage ohne Betriebsrat als Eingaben und gibt eine
   `Wertung`; § 53 Abs. 4 nur für die freiwillige Berufsvereinigung.
2. Vierte Eingabe in `arbvgUnterrichtungOk`.
3. `arbvgEinholen` ohne die Voraussetzung „liegt örtlich nicht vor“.
4. `arbvgImAmt` ist nach einem regulären Ende zwischen 16. März und 31. Dezember 2020 `offen`.
5. `arbvgAlteRegelungGilt` kennt den Verhandlungsstand; § 203a Abs. 3 und 4 sind modelliert.
6. Ausgang `TeilV.alteFassung`.
7. `arbvgAuflegenBis` als Lesart gekennzeichnet; Satz `arbvg_206_auflegen_lesarten`.
8. Verbandsinformation steht vor der Verhandlungssitzung.
9. `arbvgRang` berücksichtigt Abs. 6, 7 und den Gegenbeweis (`Bewerber`).
10. Mehrere Betriebsräte desselben Unternehmens: `Organ.nichtGeregelt`.
11. `arbvgDreiJahreOhneVereinbarung` ist `offen`, wenn Antrag und Vorschlag verschieden entscheiden.
12. `arbvgRechte205` ist eine `Wertung`.
13. Umbenannt in `arbvgAntragsErfordernisErfuellt207`.
14. Klagefristen im Frühjahr 2020 `offen`.
15. Unmögliche Zahlen geben `none` oder `offen`; Verweigerung ohne Antrag oder Vorschlag gibt `offen`.
16. `arbvgZutritt203`, `arbvgNachFristablauf`, `arbvgGesetzlicherWeg` und `arbvgFolge201` sind entfernt.
    `arbvgKostenBr`, `arbvgMitgliedBr` und `arbvgNachentsendungBr` bleiben als Verweise.

### K3

1. Die `@key` ohne Rechnung sind entfernt und als `@nicht-modelliert` begründet; die Klagefrist des § 196 rechnet
   `arbvgKlageRechtzeitigBr`, § 192 Satz 2 `arbvgBeigezogenBr`.
2. Satz `arbvg_rs0134582_einzelfall` mit ECLI.
3. Offen (Hauptsitzung).

### K4

1. Befunde der Webseite neu gefasst, ohne Lean-Namen.
2. bis 5. Antworten der Fragen neu gefasst; Sätze angepasst.
6. Spannung zu § 193 mit dem Satz aus Anhang I Nr. 1 lit. b und der RV 901 BlgNR 24. GP ergänzt (RV nach der
   Angabe oben, nicht erneut gelesen); neue Spannung zu Art. 5 Abs. 2 lit. a in `Verhandlungsgremium177`.
7. Mit K1.1 geändert.

### Außerdem

`stand/`: `EuropaSchluss202` bei AVG § 33 und FeiertagsruheG § 1 eingetragen, historische Fassung NOR12094414
ergänzt. Keine veröffentlichten Ergebnisse älterer Module geändert.

### Mutation

Geänderte und neue Definitionen, `-j 1`: 506 Mutanten, 482 gültig. Nach ergänzten Testfällen (nur für die
betroffenen Definitionen wiederholt) 296 getötet, 186 überlebt.

* 178 in `arbvgKalender206`: einzelne Tage der Feiertagsliste, die auf keine gerechnete Frist fallen. Die Liste ist
  Datenbestand und nur an den Randtagen der §-206-Fristen gebunden.
* 8 gleichwertig: vertauschte Eingaben, die gleich wirken (`arbvgOrganpflichtErfuellt`, `arbvgLeitungspflicht`,
  `arbvgBeschlussBr`, `arbvgAbschlussmehrheit`, `arbvgBeendigungsbeschluss`), Vermutung statt Kapitalmehrheit an
  dritter Stelle (`arbvgKriteriumRang`), schlechtester Rang 5 statt 4 (zwei bei `arbvgRang`).

### Offen

* `Grundlagen.Datum.toTag` gilt erst ab 2000: Klagefristen nach §§ 184, 185 für Konstituierungen davor sind nicht
  verlässlich.
* `arbvgImAmt` bleibt nach einem regulären Ende 2020 auf Dauer `offen`.
* `arbvgEinzuladen` gibt für `Organ.nichtGeregelt` `false`.
* Kein Gate, kein Vollbau.

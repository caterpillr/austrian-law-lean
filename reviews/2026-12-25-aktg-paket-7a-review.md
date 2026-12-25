# Review AktG Paket 7a (§§ 209 bis 225b), Stand d3e46440f

Inoffiziell, keine Rechtsauskunft. Bericht eines KI-Agenten der Maintainer.

**Urteil: nach kleinem Fix.** 3 Befunde Klasse 1, 6 Klasse 2, 5 Klasse 3, 6 Klasse 4. Geprüft wurde durch Lesen und Nachrechnen von Hand; es wurde nichts gebaut und nichts mutiert.

Kurzformen: ‚A209‘ AktG/Abwickler209, ‚V212‘ Verteilung212, ‚F215‘ Fortsetzung215, ‚N216‘ Nichtigkeit216, ‚V219‘ Verschmelzung219, ‚H221‘ HauptversammlungVerschmelzung221, ‚E223‘ VerschmelzungEintragung223.

## Befunde

### Klasse 1: falsches Recht

1. **§ 220 Abs 2 Z 3 (`p220/abs2/z3`), V219:169–177, `erforderlich220`/`fehlend220`.** `aktienGewaehrt` kennt nur alles oder nichts. § 224 Abs 1 und 2 sagen aber ‚soweit‘: Hat die übernehmende Gesellschaft z. B. 60 Prozent der Aktien der übertragenden, braucht der Vertrag das Umtauschverhältnis **und** die Gründe für die nicht gewährten Aktien. Mit `true` fehlt `gruendeKeineAktien` immer, `fehlend220` meldet einen solchen Vertrag als vollständig. Richtig: zwei Merkmale (‚Aktien werden gewährt‘, ‚für einen Teil werden keine gewährt‘).
2. **§ 221a Abs 6 (`p221a/abs6/satz1`, Satz 2), H221:234–235, `auskunft221a`.** Ergebnis `besteht`, sobald verlangt, in der Versammlung und wesentlich. Das Verweigerungsrecht aus „§ 118 Abs. 3 ist sinngemäß anzuwenden.“ fehlt. Die Begründung ‚Verweis‘ trägt nicht: Die Regel steht schon als `AktG.AblaufStimmrecht.auskunft118` im Repository. Richtig: Verweigerungsgründe als Eingabe (mindestens eine Wertung), sonst ist das `besteht` falsch.
3. **§ 216 Abs 2 mit § 217, N216:199, `klage216`.** `beseitigt` schließt die Klage auch bei `.grundkapitalFehlt` aus, obwohl das Modul selbst diesen Mangel als nicht heilbar rechnet (`heilbar217` = nein, `geheilt217` = nein). Beispiel: `klage216 argKalender .grundkapitalFehlt .ja (kt 2026 2 10) none (some (kt 2026 3 1)) (kt 2026 6 2)` ergibt `ausgeschlossen`. Richtig: `beseitigt` nur bei heilbarem Mangel berücksichtigen, sonst höchstens `offen`.

### Klasse 2: fehlende Stelle oder unehrlicher Ergebnistyp

4. **§ 210 Abs 2 Satz 3 (`p210/abs2/satz3`), A209:158–166, `wirksamMitErmaechtigung210`.** Nur `ausgeschlossen` wird durch die Ermächtigung geändert. Beispiel: `.aufsichtsrat (.gemeinsam 2) true`, 3 Abwickler, 1 handelt, Ermächtigung `.ja` ergibt `offen`, obwohl die Ermächtigung durch Beschluss der Abwickler allein trägt. Richtig: `some .offen` mit `ermaechtigt = .ja` ergibt `besteht`.
5. **§ 213 Abs 1 (`p213/abs1`), V212:166–169.** Fällt der Jahrestag auf einen freien Tag, antwortet das Modul bestimmt, obwohl der Modulkopf die Gegenlesart (Verschiebung) selbst nennt. Beispiel: dritter Aufruf 16. 1. 2026, Jahrestag Samstag 16. 1. 2027: am 17. und 18. 1. ‚nicht geregelt‘. `GmbHG.Liquidation89` lässt genau diese Frage bei der Sperrfrist `offen`. Richtig: an diesen Tagen `offen`.
6. **§ 211 Abs 2 Satz 2 (`p211/abs2/satz2`), A209:259–260.** Der Satz verweist zuerst auf „die §§ 96 Abs. 1 und 104 Abs. 1 bis 3 dieses Bundesgesetzes“. Diese kommen weder in `VorschriftUgb91` noch in einer anderen Funktion noch unter ‚Nicht modelliert‘ vor; die Stelle gilt trotzdem als zugeordnet. § 104 Abs 1 bringt eine Frist (ordentliche Hauptversammlung in den ersten acht Monaten, siehe `AktG.JahresabschlussFeststellung`). Richtig: als eigene Werte aufnehmen oder offen als nicht gerechnet ausweisen.
7. **§ 225 Abs 2 Satz 1 (`p225/abs2/satz1`), E223:272–279.** `Klagestand225.anhaengig` hat keinen Tag. Eine erst nach dem Monat erhobene Klage ergibt ‚keine Erklärung möglich‘, obwohl nach dem Text nur eine „innerhalb eines Monats nach der Beschlußfassung“ erhobene (und nicht zurückgezogene) Klage hindert. Richtig: Tag der Klage als Eingabe.
8. **§ 221 Abs 2 (`p221/abs2/satz1`), H221:129–134.** `beschluss221` antwortet `besteht` (Beschluss kommt zustande). § 215 Abs 1 Satz 2 hat denselben Wortlaut, und dort antwortet `fortsetzungsBeschluss215` richtig nur ‚nicht geregelt‘ (notwendige Bedingung; die einfache Stimmenmehrheit ist nicht geprüft). Richtig: gleicher Ergebnistyp oder die Stimmenmehrheit als Eingabe.
9. **§ 221a Abs 5 Satz 4 (`p221a/abs5/satz4`), H221:227–230.** Der @key hängt an `unterrichtung221a`, gerechnet wird aber nur die Unterrichtung der Aktionäre (Satz 3). Die Pflicht des betroffenen Vorstands gegenüber den anderen Vorständen, „unverzüglich“, hat kein Ergebnis.

### Klasse 3: schwacher Satz oder Test

10. **§ 220b Abs 4 Satz 2, V219:300–301.** `_gemeinsam` ist ein toter Parameter; ‚gemeinsam ist zulässig‘ kommt in keinem Ergebnis vor.
11. **`aufgeld212_unerheblich` (V212:244) und `andererMangel216_unerheblich` (N216:278).** Der erste prüft ein einziges Zahlenbeispiel, behauptet aber allgemein ‚Ein Aufgeld ändert nichts‘. Der zweite ist `rfl` über ein Feld, das keine Funktion liest. Richtig: den ersten allgemein beweisen (oder als Beispiel benennen), das tote Feld samt Satz streichen.
12. **§ 221 Abs 2, H221:130 (`beschlussAG`).** Mehr Zustimmung als vertretenes Kapital wird angenommen (101 von 100, auch 5 von 0 ergibt `besteht`); die §§ 212 und 215 geben in solchen Fällen `none`.
13. **§ 220b Abs 3 und 4, V219:269–274 und 304–309.** `verweis220b` und `vorlage220b` vergleichen freie Zeichenketten mit einer Liste: Ein Tippfehler oder ‚Aufsichtsrat‘ ergibt still ‚nicht geregelt‘. Richtig: Aufzählungstypen.
14. **Fragen (`Fragen.Gesellschaften`).** `frage_ag_aufloesung_geld` rechnet nur § 213; der Satz zur Verteilung nach § 212 ist nicht belegt (`verteilung212` kommt nicht vor, obwohl V212 dafür importiert ist). Bei `frage_ag_fortsetzung` ist ‚Die Satzung darf mehr verlangen‘ nicht belegt (kein Fall mit `satzung`).

### Klasse 4: Prosa

15. **`frage_ag_verschmelzung_aktien`.** ‚die hier nicht gerechnet ist‘ ist ein Satz über das Modell und gehört nicht in eine Antwort. Außerdem fehlt die Monatsfrist, obwohl die Antwort auf die gerichtliche Überprüfung verweist (§ 225e Abs 2: „binnen eines Monats“ ab Bekanntmachung der Eintragung) – ein Leser verliert so leicht den Anspruch. Das Paket 7b hat dazu eine eigene Frage; bis beide gemergt sind, die Frist nennen und den Modellsatz streichen.
16. **`frage_ag_aufloesung_geld`.** ‚ist frühestens am 16. Jänner 2027 zu verteilen‘ klingt nach Pflicht; richtig: ‚darf frühestens … verteilt werden‘. ‚wird nach den Anteilen am Grundkapital verteilt‘ gilt nicht bei ungleich geleisteten Einlagen (§ 212 Abs 3) und Gattungen (Abs 2): ‚in der Regel‘ ergänzen.
17. **§ 216 Abs 1 Satz 1, N216:69 und 149.** Die Stelle ist `@nicht-modelliert`, zugleich rechnet `klaegerBefugt216` genau sie, ohne @key. Richtig: @key setzen, Vermerk streichen.
18. **§ 262 wird in keinem Modul erwähnt.** Nach § 262 Abs 34 gilt § 211 Abs 2 bis 4 in der Fassung 2015 erst für Geschäftsjahre nach dem 31. 12. 2015 (A209 antwortet ab 20. 7. 2015 ohne diese Bedingung); nach Abs 21 gilt § 215 Abs 2 nur für nach dem 30. 6. 2010 eröffnete Insolvenzverfahren (F215 fragt danach nicht). Mindestens im Modulkopf nennen.
19. **§ 221 Abs 1, H221 Befund.** ‚Ohne die Zustimmung jeder Hauptversammlung ist der Vertrag nicht wirksam‘ und `wirksam221` kennen keinen Vorbehalt für § 231 (vereinfachte Verschmelzung, Paket 7b). Auch 7b importiert H221 nicht; der Vorbehalt fehlt nach dem Merge also weiter.
20. **Kleines:** § 220 Abs 2 Z 6 nennt Rechte „oder die für diese Personen vorgesehenen Maßnahmen“, Parameter und Doc-Text nur ‚Rechte‘ (V219:160). § 224 Abs 2: `verzicht : Bool` verliert das ‚soweit‘ (E223:190). Befund in E223: ‚Für Aktien, die die übernehmende … selbst hält‘ sollte ‚Für Aktien der übertragenden Gesellschaft, die …‘ heißen. ‚der Paket 5‘ (E223:109).

## Werkzeuge

* `stellen.py --streng`: sieben neue Module 76/76 Absätze, 159/159 Sätze; mit den zwei GmbHG-Modulen 116/116 und 226/226 (wie im Paketbericht); 0 Fehler, 0 Warnungen.
* `hinweise.py` (auch `--nur-fehler`): 0 Fehler, 0 Hinweise; 7 Rechtssatz-Zitate geprüft, 14 offline nicht prüfbar (siehe Tabelle unten, am RIS nachgeholt).
* `zitate_gate.py`: kein Anstieg (1512 Fehlzitate, Bestand 1581).
* `kernlogik.py`: 0 harte Verstöße; die 3 Warnungen betreffen andere Module.
* Doppelte Satznamen, Namen in Spannungstexten: keine.
* Mutation: nicht gelaufen (Auftrag). Die Zahlen des Paketberichts sind nicht nachgeprüft.
* Grenztests, die fehlen: § 210 Abs 2 Satz 3 bei `offen`; § 213 am freien Jahrestag; § 216 `beseitigt` bei fehlendem Grundkapital; § 221 mehr Zustimmung als vertreten.
* Spannungen: nur ‚Wortlautfragen‘, keine Spannung mit Art. Jeder Modulkopf hat einen verständlichen Befund.

## Wortvergleich

‚stimmt‘ heißt: Merkmale, Verknüpfung, Ausnahmen, Rechtsfolge, Beträge und Doc-Text decken die Stelle.

| Funktion | Stelle | Ergebnis |
|---|---|---|
| neuesGeschaeft209 | § 209 Abs 1 | stimmt (nur letzter Halbsatz; die Pflichten davor sind nicht gerechnet) |
| verstossAbwickler209 | § 209 Abs 3 | stimmt, § 79 gilt ausdrücklich nicht |
| wirksamVertreten210 | § 210 Abs 1, Abs 2 Satz 1, 2 | stimmt |
| wirksamMitErmaechtigung210 | Abs 2 Satz 3 | Befund 4 |
| passivvertretung210, zeichnungFormgerecht210 | Abs 2 Satz 4, Abs 3 | stimmt |
| unwirksamGegenDritte210 | Abs 4 | stimmt |
| prokura210 | Abs 5 | stimmt |
| aufstellung211, ersterSchluss211, beschlussGegenstand211 | § 211 Abs 1, Abs 2 Satz 1 | stimmt |
| ugbVorschrift211 | Abs 2 Satz 2 bis Abs 5 | Befunde 6, 18 |
| pruefung211 | Abs 3 Satz 2 | stimmt (5 Prozent oder 350 000 Euro, wichtiger Grund) |
| grundkapital212, geleistet212, gleicheQuote212, nachAnteilen212, mitUeberschuss212, mitVerlust212, verteilung212 | § 212 Abs 2, 3 | stimmt |
| jahrVerstrichen213, verteilungZulaessig213 | § 213 Abs 1, 3 | Befund 5, sonst stimmt |
| hinterlegung213 | Abs 2 | stimmt |
| schlussAnmeldung214, loeschung214 | § 214 Abs 1 | stimmt |
| aufbewahrung214 | Abs 2 | stimmt (Beginn als Lesart ausgewiesen) |
| einsicht214, nachtragsabwicklung214 | Abs 3, 4 | stimmt |
| fortsetzbar215 | § 215 Abs 1 Satz 1, Abs 2 | stimmt (Befund 18 zum Übergang) |
| mehrheitErreicht215, fortsetzungsBeschluss215 | Abs 1 Satz 2 | stimmt |
| maengelAnmeldung215, wirkung215 | Abs 3, 4 | stimmt |
| liegtVor216, klagegrund216 | § 216 Abs 1 | stimmt |
| klaegerBefugt216 | Abs 1 Satz 1 | stimmt, Befund 17 |
| heilbar217, geheilt217 | § 217 | stimmt |
| abhilfeEnde216, klagefristEnde216, abhilfeVerstrichen216, abhilfeUeberJahr216, klage216 | § 216 Abs 2, 3 | Befund 3, sonst stimmt |
| amtsloeschungTrotzAblauf216 | Abs 3 Satz 2 | stimmt |
| verweis216, einreichung216, eintragung216 | Abs 4 | stimmt (die verwiesenen Regeln selbst rechnet nur die Aufzählung) |
| abwicklung218, nichtigkeitBeruehrt218, einlagenZuLeisten218 | § 218 | stimmt |
| verschmelzbar219, abwicklungAusgeschlossen219 | § 219 | stimmt |
| vertragsgrundlage220 | § 220 Abs 1 | stimmt |
| erforderlich220, fehlend220 | Abs 2 | Befunde 1, 20 |
| schlussbilanzPflichtig220, schlussbilanzRegel220, schlussbilanzFrist220 | Abs 3 | stimmt (Frist siehe Frage 5) |
| berichtspunkte220a, bericht220a | § 220a Satz 1, 2 | stimmt |
| pruefung220b, bestellungZulaessig220b, verhaeltnis220b | § 220b Abs 1 bis 3 | stimmt |
| verweis220b, vorlage220b | Abs 3 Satz 1, Abs 4 Schlussteil | Inhalt stimmt, Befund 13 |
| pruefungsberichtAngaben220b, aktionaersfassung220b | Abs 4, 5 | stimmt |
| pruefungsberichtForm220b | Abs 4 Satz 1, 2 | Befund 10 |
| aufsichtsratPrueft220c | § 220c | stimmt |
| wirksam221 | § 221 Abs 1 | Befund 19 |
| beschluss221 | Abs 2 | Befunde 8, 12 |
| beschlussMitGattungen221, niederschrift221 | Abs 3, 4 | stimmt |
| einMonatVorher221a, bekanntmachung221a, bereitstellung221a | § 221a Abs 1, 1a, 2 | stimmt |
| stichtagZwischenbilanz221a, zwischenbilanzNoetig221a, unterlagen221a | Abs 2, 4 | stimmt |
| inDerVersammlung221a | Abs 5 Satz 1, 2 | stimmt |
| unterrichtung221a | Abs 5 Satz 3, 4 | Befund 9 |
| auskunft221a | Abs 6 | Befund 2 |
| form222 | § 222 | stimmt |
| ausgeschlossen223, pruefung223, prueferDarfVerschmelzungsprueferSein223 | § 223 | stimmt (Liste der Vorschriften vollständig) |
| ohneAktienGewaehrung224, zurAbfindung224, zuzahlungZulaessig224 | § 224 Abs 1, 3, 4, 5 | stimmt |
| absehenDuerfen224 | Abs 2 | stimmt, Befund 20 (‚soweit‘) |
| eintragungDownstream224 | Rechtsprechung | stimmt im Ergebnis (nie mehr als `offen`, wo die Rechtsprechung verneint) |
| beilagen225, beilagenForm225, anmeldestelle225 | § 225 Abs 1 | stimmt |
| klagemonatEnde225, erklaerungMoeglich225 | Abs 2 Satz 1 | Befund 7 |
| vorgehenNach19FBG225, weitereErklaerung225 | Abs 2 Satz 2, 3 | stimmt |
| anmeldbar225Abs2a, gerichtsakte225 | Abs 2a, 3 | stimmt |
| gleichzeitigeEintragungen225a, eintragbarTreuhaender225a | § 225a Abs 1, 2 | stimmt |
| wirkung225a, billigkeit225a, besondereLoeschung225a, wirdAktionaer225a, formmangelGeheilt225a, umtausch225a | Abs 3, 4 | stimmt |
| anfechtungsgrund225b | § 225b | stimmt, nur die genannten Gründe |
| GmbHG ugbVorschrift91 | § 211 Abs 2 Satz 2 | Änderung stimmt: „Für den Jahresabschluß und den Lagebericht gelten sinngemäß“ |
| GmbHG zwischenbilanzNoetig97 | § 221a Abs 2 Z 3 | Änderung stimmt |

## Satz für Satz

In Ordnung: §§ 209, 212, 214, 217, 218, 219, 220a, 220c, 222, 223, 225a, 225b. Mit Befund: § 210 (4), § 211 (6, 18), § 213 (5), § 215 (18), § 216 (3, 17), § 220 (1, 20), § 220b (10, 13), § 221 (8, 12, 19), § 221a (2, 9), § 224 (20), § 225 (7).

## Zusatzfragen

1. **§§ 209 bis 211.** Neue Geschäfte und Wettbewerb stimmen; ‚§ 79 gilt nicht‘ steht in Abs 3. Gemeinschaftliche Vertretung und Einzelbefugnis stimmen (Befund 4 bei der Ermächtigung). Prokura: ‚erlischt und gilt als Handlungsvollmacht‘ ist genau Abs 5 Satz 2, die Anmeldung Satz 3. Erster Schluss: nächster beibehaltener Stichtag, sonst Tag vor dem Jahrestag. Prüfung nur auf Antrag, ab 5 Prozent oder 350 000 Euro, mit wichtigem Grund. Bücher: Abs 4 gilt.
2. **Verteilung von Hand** (Vermögen in Cent): gleiche Quote, 900 auf Anteile 100/200/300 → 150/300/450; Rest: 100 auf drei gleiche → 33/33/33, Rest 1. Ungleiche Einlagen, A 60 voll, B 40 mit 20 geleistet: Vermögen 100 → Überschuss 20, A 72, B 28; Vermögen 40 → Verlust 40, A 36, B 4. A 50 voll, B 50 mit 25, Vermögen 15 → Verlust 60, A 20, B zahlt 5 nach. Vorzugsaktien ohne Vorrecht bei der Verteilung zählen wie Stammaktien, mit Vorrecht ‚nicht geregelt‘. Jahr: ab dem Tag nach dem Jahrestag; freier Tag Befund 5. Sicherheit und Hinterlegung stimmen. Nachtragsabwicklung ohne Wiedereintragung passt zu RS0049400. Die Regel, dass zuerst die Schulden berichtigt werden (§ 212 Abs 1), ist Annahme; `verteilungZulaessig213` prüft sie nicht.
3. **§ 215.** Beide Absätze stimmen; Mehrheit nur vergrößerbar; Wirkung erst mit der Eintragung. Zum Beginn der Verteilung wurde kein Rechtssatz gefunden; RS0049468 betrifft nur die Folge einer begonnenen Verteilung. Übergang § 262 Abs 21: Befund 18.
4. **§§ 216 bis 218.** Gründe abschließend und vollständig; Klagebefugnis, Jahr, drei Monate, Amtslöschung stimmen; heilbar sind Firma und Gegenstand, nicht das Grundkapital. Kombination der Fristen: Aufforderung so spät, dass die drei Monate erst nach dem Jahr enden → spätere Klage `offen`, und zwar zeitlich unbegrenzt (auch Jahre später); das Ende dieser Offenheit sollte als Lesart genannt werden. Rechtsgeschäfte bleiben wirksam.
5. **§§ 219 bis 220c.** Pflichtinhalt: Z 1, 2, 4, 5, 7 stimmen, Z 3 Befund 1, Z 6 Befund 20. Neun Monate: **vorwärts** vom Stichtag (über `spaetesteAnmeldung`). Am Monatsende weicht eine Rückrechnung ab (Stichtag 30. 6. 2026, Anmeldung 31. 3. 2027: Modell ‚verspätet‘, gespiegelt gerechnet rechtzeitig). Der OGH hat in 5 Ob 137/01k die Regel des § 221a ausdrücklich von der Stichtagsformel des § 202 HGB abgegrenzt, die wie § 220 Abs 3 gefasst ist; das Ergebnis ist daher vertretbar, die Frage sollte aber als Wortlautfrage im Kopf stehen. Prüferbestellung stimmt. Verzicht (§ 232) liegt in 7b; § 220c Satz 2 ‚kann entfallen‘ stimmt.
6. **§§ 221, 221a.** Drei Viertel und Gattungen stimmen (Befunde 8, 12). Ein Monat: Versammlung Montag 30. 3. 2026 → rechnerisch Samstag 28. 2.; bis Freitag 27. 2. gewahrt, 28. 2. offen, ab 2. 3. nicht. Zwischenbilanz: **Die Änderung ist richtig.** 5 Ob 137/01k (Volltext gelesen) entscheidet genau zu § 221a Abs 2 Z 3 AktG (über das UmwG), nicht zu § 202 UGB und nicht zur Neunmonatsfrist: Bilanz zum 28. 2., Abschluss am 31. 8., keine Zwischenbilanz; »Da ein dem 31. (8.) entsprechender Tag im Februar fehlt, ist auf den letzten Tag des Monats Februar abzustellen.« Halbjahresbericht stimmt.
7. **§§ 222 bis 225.** ‚soweit‘ ist in Abs 1 als Stückzahl gerechnet, in Abs 2 nicht (Befund 20). Zuzahlung: gewährte Aktien mit 250 000 Euro anteiligem Betrag → höchstens 25 000 Euro, ein Cent mehr ausgeschlossen. Down Stream: RS0112745 (6 Ob 4/99b) leitet die Zulässigkeit ausdrücklich für die AG ab; die Bedingungen aus RS0112744 sind zur GmbH formuliert (mit §§ 54 ff GmbHG), im Ergebnis führt ein Verstoß aber nur zu `offen`. Negativerklärung: Befund 7. Abs 2a stimmt.
8. **§§ 225a, 225b.** Reihenfolge, Treuhänder, die vier Wirkungen, Billigkeit, Heilung stimmen; § 225b nur die genannten Gründe.
9. **Fragen und Schnittstellen.** Fragen: Anrede und klare Antwort am Anfang stimmen, höchstens fünf kurze Sätze; Befunde 14 bis 16. `ugbVorschrift91`: richtig. Doppelt gerechnet wird die Drei-Viertel-Kapitalmehrheit: `mehrheitErreicht215`, `beschlussAG` (§ 221), `Kapitalerhoehung149`, `GenehmigtesKapital169` (§ 169 Abs 2 Satz 2 wortgleich mit § 215 Abs 1 Satz 2). § 223 ist nicht mit den Modulen zu §§ 149 bis 170 verbunden, § 216 Abs 4 nicht mit §§ 197 bis 201 (nur Aufzählung). §§ 203 bis 208 sind nur Annahme. 7b: importiert die 7a-Module nicht; beide Zweige ändern `Fragen/Gesellschaften` und die Wurzeldatei (Merge prüfen). Reine Aufzählungen: `gleichzeitigeEintragungen225a`, `gerichtsakte225`, `verweis216`, `verweis220b`, `vorlage220b`.
10. **Rechenproben.** A209: 3 Abwickler, 2 handeln, ohne Regel → ausgeschlossen; 5 000 000 von 100 000 000 Cent → Prüfung. V212: siehe Frage 2. F215: 150 von 200 Ja → genau drei Viertel, genügt. N216: Eintragung 31. 3. 2025, Aufforderung 30. 11. 2025 → drei Monate bis Montag 2. 3. 2026, Klage ab 3. 3. bis 31. 3. 2026. V219: Stichtag 31. 12. 2025 → Anmeldung bis 30. 9. 2026. H221: siehe Frage 6. E223: Beschluss 31. 1. 2026 → Klagemonat bis Montag 2. 3., Erklärung ab 3. 3.
11. **Nicht modellierte Stellen.**

| Stelle | Grund trägt? |
|---|---|
| § 209 Abs 2 | ja (Pauschalverweis) |
| § 212 Abs 1 | im Wesentlichen ja; die Voraussetzung ‚nach der Berichtigung der Schulden‘ bleibt ungeprüft |
| § 216 Abs 1 Satz 1 | nein, Befund 17 |
| § 220a Satz 3 | schwach: § 118 Abs 3 ist im Repository gerechnet |
| § 220b Abs 2 Satz 3 | ja |
| § 221a Abs 1a Satz 2 | ja |
| § 221a Abs 3 Satz 1 bis 4 | schwach bei Satz 2 (‚nicht erforderlich‘) und Satz 3 (‚dürfen übernommen werden‘): einfache Folgen; Satz 1 und 4 vertretbar |
| § 221a Abs 6 Satz 2 | nein, Befund 2 |
| § 225a Abs 1 Satz 2 | vertretbar (Registerangabe) |
| § 225a Abs 2 Satz 3 | vertretbar |

Ohne Vermerk und ohne Ergebnis: § 209 Abs 1 (Pflichten), § 211 Abs 2 Satz 2 erste Verweisung (Befund 6), § 220c Satz 1 zweiter Halbsatz (§ 118 Abs 3), § 221a Abs 5 Satz 4 (Befund 9).

12. **Ergebnistypen.** Befunde 3, 4, 5, 8; tote Parameter und Felder 10, 11; Aufzählungen siehe Frage 9. Kein Umkehrschluss ohne ‚nur‘ gefunden.
13. **@key.** Nicht wirklich gerechnet: § 211 Abs 2 Satz 2 (teilweise), § 220b Abs 4 Satz 2, § 221a Abs 5 Satz 4. Sonst in Ordnung.
14. **Schnittstellen:** siehe Frage 9.
15. **Übergang.** Vor den gelesenen Fassungen antworten alle geprüften Funktionen `none` (Ausnahme: die GmbHG-Funktionen ohne Datum). §§ 262 ff sind nicht erwähnt (Befund 18).

## Rechtsprechung

| Rechtssatz | Einordnung passt? |
|---|---|
| RS0121129, RS0049328 (§ 210) | passt |
| RS0049468 (§ 213), RS0049388, RS0049400, RS0049390 (§ 214) | passt |
| RS0112036, RS0120497 (§ 215) | passt |
| RS0130661, RS0049474, RS0107697, RS0087477 (§§ 216, 218) | passt |
| RS0117286 (§ 220) | passt |
| RS0113709, RS0116195, RS0129327 (§§ 221 bis 222) | passt |
| RS0112744, RS0112745, RS0125870, RS0112749, RS0123152 (§§ 224, 225a) | passt |
| RS0122219, RS0122220, RS0108209 | passt (nicht gerechnet) |

VwGH und VfGH: §§ 212, 214 keine Treffer; § 215 ein VfGH-Treffer von 1964 (B337/63, Einführungsverordnung zum HGB); § 219 neun und § 225a zehn VwGH-Treffer (Steuerrecht); Gelesen: VwGH 2012/16/0042, 2013/16/0188, Ro 2021/13/0015, Ro 2023/13/0016 (Untergang und Vermögensübergang erst mit Eintragung). Kein gelesener Treffer ändert ein Ergebnis. Die Angabe ‚VwGH und VfGH nicht abgefragt‘ im Paketbericht ist damit nachgeholt.

## Eigene Mutanten

keine (Auftrag).

## Gegenprobe Offenes Recht

nicht gemacht.

## Nicht geprüft

* Kein Bau, kein Gate, keine Mutation: Die Beispiele oben sind am Code nachgerechnet, nicht ausgeführt. Ob der Zweig nach dem Einmischen von main baut, ist offen.
* Entscheidungsvolltexte: nur 5 Ob 137/01k. 6 Ob 178/14s, 6 Ob 253/16y und die Treffer zu § 219 wurden nicht gelesen. Die Obergrenze von 15 Abrufen wurde bei den Rechtssätzen überschritten (rund 40 Dokumente, je 3 Sekunden Pause).
* VwGH-Treffer zu §§ 219, 225a nur in vier Fällen gelesen.
* RIS-Schreibfehler: Überschrift zu § 215 ‚F ortsetzung‘.
* GmbHG-Module außerhalb der zwei Änderungen.

## Zahl je Klasse

Klasse 1: 3 (Nr. 1 bis 3). Klasse 2: 6 (Nr. 4 bis 9). Klasse 3: 5 (Nr. 10 bis 14). Klasse 4: 6 (Nr. 15 bis 20).

## Je Befund eine Zeile

1. K1: § 220 Abs 2 Z 3, teilweise keine Aktien: Gründe fehlen im Pflichtinhalt.
2. K1: § 221a Abs 6, Auskunft ohne die Verweigerungsgründe des § 118 Abs 3.
3. K1: § 216, `beseitigt` schließt die Klage auch beim nicht heilbaren Grundkapital aus.
4. K2: § 210 Abs 2 Satz 3, `offen` trotz Ermächtigung.
5. K2: § 213 Abs 1, freier Jahrestag bestimmt statt `offen`.
6. K2: § 211 Abs 2 Satz 2, Verweis auf §§ 96 und 104 AktG fehlt.
7. K2: § 225 Abs 2, anhängige Klage ohne Tag der Erhebung.
8. K2: § 221 Abs 2, `besteht` statt notwendige Bedingung.
9. K2: § 221a Abs 5 Satz 4 nicht gerechnet.
10. K3: toter Parameter `_gemeinsam`.
11. K3: zwei Unerheblichkeitssätze ohne Gehalt.
12. K3: `beschluss221` nimmt unmögliche Zahlen an.
13. K3: freie Zeichenketten statt Aufzählungstypen.
14. K3: zwei Sätze der Fragen nicht durch den Satz belegt.
15. K4: Verschmelzungsfrage mit Modellsatz und ohne Monatsfrist.
16. K4: Auflösungsfrage: ‚ist zu verteilen‘ und Verteilung ohne Vorbehalt.
17. K4: `@nicht-modelliert` widerspricht `klaegerBefugt216`.
18. K4: Übergang § 262 nicht erwähnt.
19. K4: § 231 als Vorbehalt zu § 221 Abs 1 fehlt.
20. K4: Kleinigkeiten in Doc-Text und Befund.

**Urteil: nach kleinem Fix.** Vor dem Merge mindestens Nr. 1 bis 5 und 15.

## Erledigung

Alle 20 Befunde am Normtext geprüft; alle tragen. Eine Berichtigung zu Nr. 18: § 262 Abs 34 nennt von § 211 nur den Abs 2, nicht die Abs 2 bis 4.

1. `erforderlich220` und `fehlend220` haben das zweite Merkmal `fuerEinenTeilKeine` (`teilweiseKeine220_beispiele`).
2. `auskunft221a` hat `erheblicherNachteil` und `strafbar` und rechnet über `AblaufStimmrecht.auskunft118`; § 220a Satz 3 und § 220c Satz 1 ebenso in `angabeBericht220`.
3. `klage216`: Behebung zählt nur bei heilbarem Mangel, bei offener Heilbarkeit höchstens `offen`.
4. `wirksamMitErmaechtigung210`: `offen` mit Ermächtigung ergibt `besteht`.
5. `jahresEnde213`; `jahrVerstrichen213` gibt eine `Wertung`, der freie Jahrestag lässt die Folgetage offen.
6. `pruefungsfristEnde211` und `hauptversammlungRechtzeitig211` schließen die §§ 96 und 104 an (ab 19. Februar 2026). Tagesordnung und Feststellung sind nicht angeschlossen.
7. `Klagestand225.anhaengig` trägt den Tag der Erhebung; eine nach dem Monat erhobene Klage hindert nicht.
8. `beschluss221` und `beschlussMitGattungen221` verlangen die einfache Stimmenmehrheit als Eingabe.
9. `vorstaendeUnterrichten221a` rechnet Satz 4.
10. Der Parameter ist entfernt; Satz 2 steht in `gemeinsamerBericht220b`.
11. `aufgeld212_unerheblich` gilt jetzt allgemein; `andererMangel216_unerheblich` und das ungelesene Feld sind entfernt.
12. Mehr zustimmendes als vertretenes Kapital: `none` (auch je Gattung).
13. `Vorschrift220b` und `Empfaenger220b` statt Zeichenketten.
14. und 16. Die Sätze der Fragen belegen jetzt die Verteilung nach Anteilen und die größere Satzungsmehrheit.
15. Verschmelzungsfrage ohne Modellsatz, mit Überprüfungsantrag und Monatsfrist (§ 225e Abs 2).
17. `klaegerBefugt216` trägt den `@key`.
18. § 262 Abs 16, 21 und 34 gelesen: Abs 34 sperrt in `ugbVorschrift211` die Vorschriften für den Jahresabschluss für Geschäftsjahre vor 2016, Abs 21 Satz 2 in `fortsetzbar215` die bis 30. Juni 2010 eröffneten Insolvenzverfahren; Abs 16 steht im Modulkopf von `Verschmelzung219`.
19. Vorbehalt § 231 im Doc-Text, Befund und „Nicht modelliert“.
20. Erledigt; zum ‚soweit‘ in § 224 Abs 2 nur ein Hinweis im Doc-Text, die Funktion rechnet je Aktionärsgruppe.

Zusatzfrage 4 (Ende der Offenheit) und 5 (Richtung der neun Monate) stehen als Lesart im jeweiligen Modulkopf.

Geänderte Signaturen (alle in neuen Modulen des Pakets): `erforderlich220`, `fehlend220`, `verweis220b`, `pruefungsberichtForm220b`, `vorlage220b`, `beschluss221`, `beschlussMitGattungen221`, `auskunft221a`, `jahrVerstrichen213`, `verteilungZulaessig213`, `ugbVorschrift211`, `Grund215.konkurs`, `Klagestand225.anhaengig`, `Lage216`.

Mutation nach den Fixes: 583 gültige Mutanten, 25 verbleibende Überlebende, alle beurteilt (Paketbericht, „Mutationstest“).

Offen: Tagesordnung und Feststellung nach § 104 Abs 2 und 3 in der Abwicklung; `wirksamVertreten210` gibt auch ohne Handelnde `offen`, wenn der Aufsichtsrat eine Gesamtvertretung festlegt (außerhalb der Befunde); Zusammenlegung der Rechnungen zur Kapitalmehrheit.

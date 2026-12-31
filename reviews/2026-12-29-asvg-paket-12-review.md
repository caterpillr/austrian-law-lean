# Review ASVG Paket 12 (§§ 85 bis 115, Zweig asvg-12)

Inoffiziell, keine Rechtsauskunft. Nur gelesen, nichts gebaut.

**K1: 4 · K2: 7 · K3: 2 · K4: 2**

Werkzeuge: `vorpruefung.py` 0 Hinweise; `stellen.py --streng` (neue ASVG-Module) 134/134, 287/287, 0/0; `stellen.py` 0 Fehler; `hinweise.py` 0 Fehler; `zitate.py` (mit Abruf, neue ASVG-Module) OK; `kernlogik.py` 0 harte Verstöße; `doppelte-saetze.py` ohne Treffer in den neuen Modulen. BGBl. II 386/2026 gegengelesen: 73, 5, 13, 19, 73 € stimmen.

## K1: falsches Rechtsergebnis

**K1.1 § 114 Abs 6: 73 € statt 50 €.** `ASVG/Zuschlaege113.lean:382` (`berichtigungsZuschlag`), Satz bei Zeile 464.
Norm: „so fällt abweichend von den Abs. 3 und 5 ein Säumniszuschlag in der Höhe von 50 € an“. § 114 Abs 4 wertet nur „die in den Abs. 2 und 3 genannten Beträge“ auf, und die Kundmachung nennt Abs 6 nicht. Das Modell gibt `grund` zurück (2025: 65 €, 2026: 70 €, 2027: 73 €).
Vorschlag: fest `some 5000`, unabhängig vom Jahr; Beispiel anpassen.

**K1.2 Frage „zu viel gezahlt“: falsche Entwarnung.** `Fragen/Leistungsbezug.lean` (`frage_zuviel_gezahlt`).
„Fehlt jeder dieser Gründe, gibt es keine Rückforderung.“ Das gilt nur für § 107. Ohne diese Gründe holt sich der Träger Geld zum Beispiel nach § 92 Abs 2 („ist der Unterschiedsbetrag aufzurechnen“, Anteilspension), § 103 Abs 1 Z 3 und 5 (Vorschüsse; Doppelzahlung bei neu anfallender Leistung) und § 100 Abs 2 Satz 2 (Einbehalt). Das Paket modelliert diese Wege selbst. Außerdem steht „Nach drei Jahren ab Kenntnis des Trägers ist sie verjährt“ ohne Bedingung; hat der Träger vorher geltend gemacht, stimmt das so nicht.
Vorschlag: „Eine Rückforderung nach § 107 gibt es nur … Verrechnen darf der Träger in anderen Fällen trotzdem, etwa beim Jahresausgleich der Anteilspension (§§ 92, 103 ASVG).“ und „Macht der Träger sie nicht binnen drei Jahren ab Kenntnis geltend, ist sie verjährt.“

**K1.3 Frage „Ausland“: „Krankengeld ruht dagegen, außer ein Abkommen oder die Kasse erlaubt es.“** `Fragen/Leistungsbezug.lean` (`frage_ausland`).
In EU, EWR und Schweiz gilt die VO (EG) 883/2004 (Art 7 Aufhebung der Wohnortklauseln, Art 21 Geldleistungen bei Krankheit); der Ruhenstatbestand greift dort nicht ohne Weiteres. Der Modulkopf sagt selbst „Unionsrecht (VO 883/2004) ist hier nicht gelesen“, die Antwort behauptet das Ruhen trotzdem. (VO-Text von mir nicht abgerufen; vor der Übernahme nachlesen.)
Vorschlag: „Beim Krankengeld kommt es auf das Land an: In der EU, im EWR und in der Schweiz gilt Unionsrecht. Sonst ruht es, außer ein Abkommen bestimmt anderes oder die Kasse stimmt zu.“

**K1.4 Fristen-Zeile Pensionsrate: Hemmung falsch beschrieben.** `site/beitraege/fristen/ASVG-12.md:4`.
„Zeiten, in denen Sie gehindert waren, zählen dazu“ liest sich als „werden in das Jahr eingerechnet“. Außerdem fehlt „unabwendbar“: „solange dem Anspruchsberechtigten die Inanspruchnahme … durch ein unabwendbares Hindernis nicht möglich ist“ (bloßes Vergessen reicht nicht, RS0117514).
Vorschlag: „(nur bei einem unabwendbaren Hindernis ruht die Frist so lange)“. Zeilensumme neu rechnen.

## K2: unehrlicher Typ, Umkehrschluss, Widerspruch

**K2.1 `beideRuhen` widerspricht `pensionRuht`.** `ASVG/Ruhen89.lean`. `beideRuhen` wendet § 90 ohne Pensionsart an: bei Alterspension, Anteilspension oder Teilpension ruht dort ein Betrag, `pensionRuht` gibt 0. Auch die Kausalität nach § 90a fehlt (bei einer Arbeitsunfähigkeit ohne Unfallfolge wird trotzdem abgezogen). Vorschlag: aus `versehrtenrenteRuht` und `pensionRuht` zusammensetzen. Daneben: bei § 90 Satz 2 fehlt die Bedingung „wenn während der Dauer der Verwirkung … die Pension anfällt oder wieder auflebt“, obwohl der Satz `@key` trägt.

**K2.2 § 105 Abs 3a Satz 2 und 3.** `ASVG/Auszahlung104.lean` (`sonderzahlung`). Beide tragen `@key`, gerechnet wird nichts (Eingabe `monateMitBezug`). Satz 3 gilt nur „Für den nach § 4a Abs. 8 APG der Teilpension entsprechenden Bestandteil“; der Docstring zählt Teilpensionsmonate für die ganze Sonderzahlung. Vorschlag: `@nicht-modelliert` oder zwei Bestandteile rechnen.

**K2.3 `zuschlagHerabgesetzt`: Ermessen als Ergebnis.** `ASVG/Zuschlaege113.lean:316`. „kann der Teilbetrag … entfallen und … auf bis zu 300 € herabgesetzt werden“: die Funktion gibt bei erfüllter Voraussetzung `(0, ≤30000)` als „Höchstbeträge nach der Herabsetzung“ aus; der Träger muss aber nicht herabsetzen. Höchstbetrag bleibt der volle. Vorschlag: als zulässige Untergrenze benennen. Dass Satz 2 („kann auch … entfallen“) die Voraussetzungen von Satz 1 verlangt, ist eine unbenannte Lesart.

**K2.4 VStG nicht berücksichtigt.** `ASVG/Zuschlaege113.lean:236-245`.
`mindeststrafe` nennt 730 € bzw. 2 180 € als Untergrenze; „Unbeschadet der §§ 20 und 21“: nach § 20 VStG kann die Mindeststrafe bis zur Hälfte unterschritten werden. § 21 VStG ist im geltenden Recht durch § 45 Abs 1 Z 4 (Absehen, Ermahnung) ersetzt; das statt „liefert nichts“ sagen. `verjaehrungsEnde` gibt nur Beginn plus ein Jahr; nach § 31 VStG hindert eine Verfolgungshandlung in diesem Jahr die Verfolgungsverjährung, die Strafbarkeit verjährt nach drei Jahren. Als „Ende der Verjährung“ gelesen ist das eine falsche Entwarnung. Vorschlag: benennen und Verfolgungshandlung als Eingabe.

**K2.5 `@key` ohne Rechnung, Scheinparameter.** `anfallAllgemein` (§ 85 Abs 1, § 86 Abs 1) gibt `getD` der Eingaben zurück und rechnet das Entstehen nicht; `bezugZaehlt` hat den ungenutzten Parameter `_art`; `rehageldErlischt` trägt `p100/abs3/s1` (Verweis auf den Einbehalt), gerechnet wird er nicht, und `p100/abs2/satz2` ist zugleich `@nicht-modelliert`.

**K2.6 Befund „Erst eine Freiheitsstrafe von mehr als einem Monat bringt sie zum Ruhen“.** `site/beitraege/befunde/ASVG-12.md`. Auch die Unterbringung nach § 21 Abs 2, §§ 22, 23 StGB lässt sie ruhen (§ 89 Abs 1 Z 1), was `haftRuht` richtig rechnet. Vorschlag: „Erst eine Freiheitsstrafe oder bestimmte strafrechtliche Unterbringung …“.

**K2.7 § 98 Abs 1 Z 2.** `uebertragungWirksam .geldleistung .unterhalt` ist uneingeschränkt `true`; „mit der Maßgabe, daß § 291b EO sinngemäß anzuwenden ist“ begrenzt die Höhe. Ebenso fehlt bei Abs 2 das Interesse als Eingabe (als Annahme genannt). Vorschlag: Grenze benennen.

## K3: fehlende Prüfung

**K3.1** `rateNichtVerfallen` addiert beliebige `hemmungTage`, auch wenn das Hindernis erst nach Fristablauf lag (ergibt dann `ja`). Annahme nennen oder das Hindernis mit Daten eingeben.

**K3.2** Kleines: `einkommen254` zieht im Krankengeldzweig keine Sonderzahlungen ab; `renteZuLebzeiten` rechnet nur die Höhe, nicht „zeitlich“; der Grund zu `p86/abs3/z1/satz6` und `abs4/satz3` („Verfahrensregel“) trägt schwach, der Antrag wirkt für beide Elternteile und wahrt damit auch die Frist; § 110 befreit nur „bundesrechtlich geregelte“ Abgaben.

## K4: Text

**K4.1** `frage_letzte_pension`: Die Frage nennt weder Sozialversicherung noch Pension („die letzte Zahlung ist noch offen“); die Regel gilt nicht für Lohn oder private Versicherungen. `frage_irrtum_nachzahlung`: „Eine österreichische Versicherung“ wird „Ein österreichischer Sozialversicherungsträger“.

**K4.2** `frage_dienstnehmer_nicht_angemeldet`: Der Zuschlag steht in § 113, genannt ist nur § 111. `frage_haft_pension`: Die halbe Pension bekommen nur Angehörige, die beim Tod Anspruch auf Hinterbliebenenpension hätten.

## Übersichtsseiten: fehlende Zeilen

* Fristen: Dienstleistungsschecks bis Ende des folgenden Kalendermonats an die ÖGK, sonst kein Anspruch aus der Krankenversicherung, außer bei schwerwiegenden Gründen (§ 85 Abs 2).
* Fristen: Leistung der Unfallversicherung binnen zwei Jahren beantragen (oder Unfall melden), sonst fällt sie erst mit dem Antrag an (§ 86 Abs 4).

## Wortvergleich

| Funktion | Stelle | Ergebnis |
|---|---|---|
| anfallAllgemein | 85/1, 86/1 | K2.5 |
| scheckHindert | 85/2 | stimmt |
| hinterbliebenenNachRentner, unfallAnfall, anfallNachWehrdienst, anfallNachEntziehung | 86/2, 4, 5, 6 | stimmt |
| verschollen, alsTotZuBehandeln, todestag | 87 | stimmt |
| selbstbeschaedigt, straftatVerwirkt, strafeReicht, verwirkt, angehoerigeBeguenstigt, haelfteKrankengeld | 88 | stimmt (Abs 3 als Lesart) |
| renteZuLebzeiten | 88/2 b | K3.2 |
| laengerAlsEinenMonat, haftRuht, auslandRuht | 89/1-3 | stimmt (Unionsrecht Eingabe) |
| angehoerigen*, vorrangig | 89/4-6 | stimmt |
| wehrdienstRuht | 89a | stimmt |
| pensionRuht, beideRuhen | 90, 95/2 | K2.1 |
| versehrtenrenteRuht, ruhensbasis | 90a, 95/1 | stimmt |
| erwerbseinkommen, bezugZaehlt, einkommen254 | 91 | K2.5, K3.2 |
| neuZuErmitteln, durchschnittseinkommen, jahresausgleich, ruhtAm | 92, 96 | stimmt |
| erhoehungWirkt, herabsetzungWirkt | 97 | stimmt |
| uebertragungWirksam | 98 | K2.7 |
| entziehung*, rehaGrundErfuellt | 99 | stimmt |
| erlischtVonSelbst, anteilImWegfallsmonat, fruehereErlischt, rehageldErlischt, wietzGeldErlischt | 100 | stimmt (K2.5) |
| herzustellen | 101 | stimmt (nur zugunsten) |
| kvRechtzeitig, erstattungRechtzeitig | 102/1, 2 | stimmt |
| rateNichtVerfallen | 102/3 | K3.1 |
| aufrechnungZulaessig, aufrechenbar | 103 | stimmt |
| rhythmus, verfuegbarAm, barZulaessig, einmaligBis, zurueckhaltenZulaessig | 104 | stimmt |
| sonderzahlung* , fluessigIm, bescheidZuErteilen | 105 | K2.2, sonst stimmt |
| zahlungsempfaenger, andererEmpfaengerZulaessig | 106 | stimmt |
| tatbestand, nichtVerjaehrt, rueckforderung, verzichtOderRatenErlaubt, nachTodRueckforderbar | 107 | stimmt |
| bezugsrang, anteilJePerson, kostenersatzBerechtigt | 107a | stimmt |
| Aufwertung, Anpassung, Gebührenfreiheit | 108-110 | stimmt (K3.2) |
| ordnungswidrig, strafrahmen*, parteien, strafeNach111, dienstgeberHaftet | 111-112a | stimmt |
| mindeststrafe, verjaehrungsEnde | 111 | K2.4 |
| zuschlag | 113/1, 2 | stimmt |
| zuschlagHerabgesetzt | 113/3 | K2.3 |
| betraege, saeumniszuschlag, deckel, nachVerzicht | 114 | stimmt |
| berichtigungsZuschlag | 114/6 | K1.1 |

Keine Abwandlung der §§ 86 bis 107 durch das APG gefunden (Mustersuche in §§ 1 bis 18); § 90 nimmt die Teilpension richtig aus. §§ 99/100: Entziehung nur bei wesentlicher Änderung und die Zeitpunkte stimmen. Pensionsanfall86: kein Widerspruch.

## Nicht geprüft

Bau, Mutation, Gate. Judikatur nur stichprobenartig (Trefferlisten zu §§ 86, 89, 107; Zitate über `zitate.py`), Gericht und Datum der VwGH-Entscheidungen nicht einzeln. Wortlaut der VO 883/2004. Keine früheren Review-Funde mitgeliefert, daher keine Stichprobe dazu. `stand/` nicht im Einzelnen.

# Zweites Review AußStrG Paket 6 (§§ 143 bis 164)

Bericht eines KI-Agenten, 23. Dezember 2026. Inoffiziell, keine Rechtsauskunft.

**Urteil: nach kleinem Fix.** Keine Rechenfunktion gibt für heutige Fälle eine falsche Rechtsfolge aus (bis auf die Verengung in Befund 4). Zu ändern sind ein falscher Doc-Satz, die Übergangsregel des § 207m Abs 1 und drei Lücken.

## Befunde

### Klasse 1: falsches Recht

1. **§ 144 Abs 1 mit § 3 Abs 1 GKoärG** (`AussStrG/Todesfallverfahren.lean:165`, Kopf Zeile 67). Der Doc-Text sagt, bei schriftlicher Abhandlungspflege sei die Eingabe nach § 3 Abs 1 GKoärG „unmittelbar dem Gericht“ ‚vorzulegen‘. Dort steht eine Befugnis: „können die Parteien jederzeit die erforderlichen Erklärungen, Anträge oder Nachweise schriftlich verfassen und unmittelbar dem Gericht vorlegen“. Richtig wäre ‚können‘; `richtigeStelle true .eingabe = .gericht` bleibt als Antwort für den gewählten schriftlichen Weg vertretbar.

### Klasse 2: fehlende Stelle oder unehrlicher Ergebnistyp

2. **§ 207m Abs 1, §§ 145a Abs 3 und 154 Abs 2** (`ZahlungsStatt.lean:164`, `Todesfallverfahren.lean:262`, `Geltung.lean:417`). Die neue Fassung ist auf Verfahren anzuwenden, „die nach dem 30. Juni 2018 anhängig sind oder anhängig werden“. Beide Funktionen nehmen nur den Tag, an dem das Verfahren anhängig wurde, und antworten `none`, wenn er vor dem 1. Juli 2018 liegt, auch für ein damals noch laufendes Verfahren. Richtig wäre eine Eingabe ‚am oder nach dem 1. Juli 2018 anhängig‘ (oder Tag der Handlung). Mitzuändern: Sätze (`ausstr_register`, `ausstr_verteilung_beispiel`), Modulkopf, die vierte neue Zeile in CORRECTIONS.md (‚Verfahren, die vor dem 1. 7. 2018 anhängig wurden, bekommen keine Antwort‘) und die Übergangstabelle im Paketbericht.
3. **§ 143 Abs 1, Todesfälle vor 2005** (`Todesfallverfahren.lean:132`). `einleitung ⟨2004, 1, 1⟩ true .ja .sonst false` ergibt `some .vonAmtsWegen`; die anderen datierten Funktionen des Pakets antworten vor 2005 mit `none`. Richtig wäre `none` auch hier (oder ein ausgewiesener Vorbehalt zu § 205 an dieser Funktion, die ein Datum führt und es im Hauptfall nicht liest).
4. **§ 162 Satz 3** (`Erbrechtsfeststellung.lean:158`). `nachtraeglicheVertretungspflichtMitteilen true true = .nichtGeregelt`. Der Text verlangt ohne Einschränkung: „so hat das Gericht dies den Parteien bekannt zu geben und ihnen zur Bevollmächtigung eines Vertreters eine Frist zu setzen“. Die Ausnahme für anwaltlich Vertretene passt für die Frist, nicht sicher für die Bekanntgabe. Richtig wäre, Bekanntgabe und Fristsetzung zu trennen, oder die Verengung als Lesart zu benennen.
5. **§ 153 Abs 1 Satz 1, Fortsetzungsantrag** (`AbhandlungUnterbleiben.lean:75`). Jeder ‚Antrag auf Fortsetzung‘ beendet im Modell das Unterbleiben. OGH 2 Ob 21/26s (Rz 9 bis 11, Volltext gelesen) verneint die Legitimation eines Enkels, der auf Erb- und Pflichtteil verzichtet hat; die zurückweisende Entscheidung stützt sich darauf. Die Eingabe müsste ‚Antrag eines dazu Berechtigten‘ heißen, mit der Entscheidung im Kopf. Dass 2 Ob 21/26s zur Eintragungsfrage nichts entscheidet, stimmt.

### Klasse 4: Prosa

6. **§ 152 Abs 3** (`Nachlasssicherung.lean:232`). § 111 Abs 2 NO ist seit 1. August 2026 aufgehoben (BGBl. I Nr. 62/2026). Die davor gelesenen Fassungen (2006 bis 31. Juli 2026) regelten dort eine Ausnahme von der Übermittlungspflicht, nichts zur Verwahrung. Die Eingabe `andersNach111NO` und der Ausgang `nachNotariatsordnung` haben heute keinen Anwendungsfall; das gehört in Kopf oder Doc-Text.
7. **§§ 156 Abs 3, 157 Abs 3, Zeitbezug** (`Erbantrittsverfahren.lean:14`). Der Kopf sagt ‚seit 1. August 2018 (`vertreterDurchPflegschaftsgericht` und `saeumnis157` ohne frühere Fassung)‘; `saeumnis157` hat kein Datum. `vertreterDurchPflegschaftsgericht` antwortet davor `none`, obwohl die Vorfassung nur anders formuliert war („sonst Pflegebefohlener“). Richtig wäre, den Satz zu berichtigen.
8. **Frage ‚kleiner Nachlass‘** (`Fragen/Testament.lean`). ‚Gehört ein Grundstück dazu, wird abgehandelt‘ gibt eine Lesart als sicher aus. Vorschlag: ‚nach der hier vertretenen Auslegung‘ ergänzen und ‚wenn niemand, der dazu berechtigt ist, die Fortsetzung beantragt‘ (Befund 5).

## Wortvergleich

| Funktion | Stelle | Ergebnis |
|---|---|---|
| `ausnahmeLage` | § 143 Abs 2 Satz 1 | stimmt |
| `einleitung` | § 143 Abs 1, 2 | Befund 3; sonst stimmt |
| `einstellung143` | § 143 Abs 2 Satz 2 | stimmt |
| `richtigeStelle` | § 144 Abs 1, 2 | Ergebnis vertretbar, Doc: Befund 1 |
| `rechtzeitig144`, `aktVorlegen` | § 144 Abs 1 bis 3 | stimmt |
| `alleAngaben`, `fehlendeAngaben`, `zuErheben` | § 145 Abs 1, 2 | stimmt |
| `ermittlungsweg`, `registerabfrageErledigt` | § 145a Abs 1, 2 | stimmt |
| `beendigungRegistrieren` | § 145a Abs 3 | Wortlaut stimmt, Zeit: Befund 2 |
| `oeffnenBefugt`, `hilfeleistungPflicht`, `sicherzustellen`, `todMelden`, `geheimnisWahren` | § 146 Abs 1 bis 4 | stimmt; Vorfassung zu Abs 4 (‚Amts- oder Berufsgeheimnis‘) bestätigt |
| `sicherung147`, `verfuegungZuUnterlassen`, `sicherungBeiAuslaendischerZustaendigkeit` | § 147 Abs 1, 3, 4 | stimmt |
| `freigabeHoechstens`, `freigabeInBetracht`, `rechtDrittenAusuebbar` | § 148 | stimmt |
| `sperreFreigeben`, `genehmigungDesGerichtsNoetig` | § 149 | stimmt |
| `ausfolgung150` | § 150 | stimmt |
| `uebermittlungspflicht` | § 151 | stimmt |
| `protokollVollstaendig`, `abschriftZuzustellen`, `abschriftZumAkt`, `muendlicheErklaerungErledigt` | § 152 Abs 1, 2, 4 | stimmt |
| `urschriftVerwahren` | § 152 Abs 3 | Befund 6 |
| `wertgrenze`, `wertgrenzeBis2015`, `unterbleiben153` | § 153 Abs 1 | stimmt (Lesart ausgewiesen), Antragsteller: Befund 5 |
| `ermaechtigung153` | § 153 Abs 2 | stimmt (Lesart ausgewiesen) |
| `ueberschuldet`, `ueberlassung154`, `erbantrittNachUeberlassung` | § 154 Abs 1 | stimmt |
| `rangfolge`, `nacheinander`, `verteileNeu`, `Verteilung.gesamt` | § 154 Abs 2 mit §§ 46, 47 IO | stimmt |
| `verteile`, `fassungAbVertreter154` | § 207m Abs 1 | Befund 2 |
| `verstaendigung155`, `beschlussVollstaendig` | § 155 | stimmt |
| `kuratorEntscheidung156`, `kurator156`, `benanntePersonBestellen` | § 156 Abs 1, 2 mit § 5 Abs 2 | stimmt |
| `vertreterDurchPflegschaftsgericht` | § 156 Abs 3 | Wortlaut stimmt, Zeit: Befund 7 |
| `aufforderungWirksam`, `fristZulaessig`, `innerhalbJahr`, `bedenkzeitZulaessig`, `kuratorNachFristablauf` | § 157 | stimmt |
| `saeumnis157` | § 157 Abs 3 | stimmt; Kopf: Befund 7 |
| `bekanntmachung158`, `fristEnde158`, `nachFristUebergebbar` | § 158 | stimmt |
| `erklaerungVollstaendig`, `widerspruch160`, `verfahren160a` | §§ 159 bis 160a | stimmt |
| `feststellbar161`, `erklaerungAbweisen`, `massnahmeFortsetzen`, `beweislast`, `anerkenntnisWiderrufbar` | § 161 (die letzten zwei nach Rechtsprechung) | stimmt |
| `vertretungsgrenze`, `anwaltspflicht162`, `handelnKann162`, `muendlicheVerhandlungNoetig` | § 162 Satz 1, 2 | stimmt |
| `nachtraeglicheVertretungspflichtMitteilen` | § 162 Satz 3 | Befund 4 |
| `gerichtskommissaerVerstaendigen`, `aufforderung163`, `saeumnis163` | § 163 | stimmt |
| `spaeteErklaerung` | § 164 | stimmt |
| `nurRechtsanwalt`, `vertreterBefugt6`, `Verfahrensart6.erbrechtsverfahren` | § 6 Abs 1 bis 3, § 162 Satz 2 | stimmt |
| `inventarErforderlich`, `istBedingt`, `einzuantworten`, `ausgang` | §§ 165, 177; Gesamtmodell | unverändert bzw. stimmt mit §§ 153, 154 |
| `anwendbar205`, neue Zeilen in `fassungAb` | §§ 205, 207k, 207s | stimmt |
| `GKTG/Amtshandlungen.kleine_verlassenschaft` | § 153 Abs 1 | stimmt |

## Fix der Befunde 1 bis 22 des ersten Reviews

| Nr. | Stand |
|---|---|
| 1 (§ 153 Eintragung) | behoben; Gegenlesart ehrlich dargestellt. OGH 2 Ob 83/19y gibt den Satz mit der Bedingung beim Wert wieder, OGH 2 Ob 21/26s (Rz 8) ohne sie und ohne darüber zu entscheiden |
| 2 (Ränge) | behoben, nach § 47 Abs 2 IO; Bestattungskosten sind § 46 Z 7 IO und damit ‚übrige‘ |
| 3 (Bedenkzeit ohne Gründe) | behoben |
| 4 (§ 162 im Rechtsmittel) | behoben |
| 5, 6 (Doc-Texte) | behoben |
| 7 (Gerichtsbarkeit) | behoben |
| 8 (§ 144) | im Ergebnis behoben; Doc-Satz siehe Befund 1 |
| 9 (§ 157 Abs 3 Satz 2) | behoben |
| 10 (Jahr nach Kalender) | behoben; Grenztage von Hand geprüft (1. 3. 2027 ja, 2. 3. 2027 nein, 29. 2. 2028 bis 28. 2. 2029 ja, Jahresende Sonntag offen) |
| 11 bis 14 | behoben |
| 15 (fehlender Hinweis) | behoben, `offen` in §§ 157, 158, 163 gleich |
| 16 (Zeitbezug) | teilweise; bei `verteile` neuer Fehler (Befund 2) |
| 17 (schwache Sätze) | behoben, Rest begründet |
| 18 bis 20, 22 | behoben |
| 21 (Frage) | behoben; Rest siehe Befund 8 |

## Übergangsrecht

| Regel | Ereignis, Stichtag, Grenztage | wo gerechnet | Urteil |
|---|---|---|---|
| § 205 | anhängig nach 31. 12. 2004, nicht früher einleitbar | `anwendbar205`, sonst Vorbehalt je Modul | in Ordnung bis auf Befund 3 |
| § 207k Abs 1, 2 | anhängig ab 1. 1. 2017; 31. 12. / 1. 1. | `registerabfrageErledigt`, `verstaendigung155` | in Ordnung |
| § 207k Abs 3 | Todestag ab 17. 8. 2015; 16. / 17. 8. | je Funktion | in Ordnung |
| § 207m Abs 1 | anhängig nach 30. 6. 2018 oder damals noch anhängig | `verteile`, `beendigungRegistrieren` | Befund 2 |
| Art 16 Abs 5 BGBl. I Nr. 52/2009 | Antrag nach 30. 6. 2009; 30. 6. / 1. 7. | `vertretungsgrenze` | in Ordnung |

## Neu eingeführte Ausgänge

`offen` (Hinweis fehlt, Gleichtag, Jahresende am freien Tag, Lesart der Jahresfrist, Schutzberechtigte, mündliche Verhandlung im Rechtsmittel) ist an jeder gelesenen Stelle begründet; aus keinem feststehenden Ergebnis wurde ein bequemes `offen`. `nichtGeregelt`: Befund 4. `none`: Befunde 2, 3, 7.

## CORRECTIONS.md

Die ‚vorher‘-Angaben der zwölf neuen Zeilen stimmen mit dem Code auf `main`, die ‚nachher‘-Angaben mit dem Zweig. Inhaltlich falsch ist nur die Folge in der Zeile zu § 154 Abs 2 (Befund 2). Keine fehlende Zeile gefunden.

## Fragen

‚Frist versäumt‘, ‚Testament gefunden‘, ‚Konto gesperrt‘ und die Gebührenfrage sind richtig, kurz und verständlich. ‚Kleiner Nachlass‘: Der Weg über die Ermächtigung stimmt (Gericht, § 144 Abs 2; die Angabe zu OGH 2 Ob 83/19y trifft zu); zum Grundstück Befund 8.

## Werkzeuge

* `stellen.py --streng` (sieben Verlassenschaftsmodule, `Geltung`, `Vertretung`, `GKTG/Amtshandlungen`): 112/112 Absätze, 197/197 Sätze, 0 Fehler, 0 Warnungen.
* `hinweise.py` (dieselben): 0 Fehler, 0 Hinweise; 69 Rechtssatz-Zitate geprüft, 3 nicht prüfbar.
* `zitate_gate.py`: nur die zwei bekannten Meldungen zu `FinStrG/Tatbestand.lean`.
* `kernlogik.py`: 0 harte Verstöße, 2 Warnungen (nicht in Modulen dieses Pakets unter den angezeigten).
* Suche nach doppelten Sätzen: keine Ausgabe.
* Mutation: nicht gelaufen (Vorgabe); Zahlen aus dem Paketbericht nicht geprüft.

## Widersprüche

Zu `ABGB/Erbantritt*`, `NO` und `GKTG` keine Gegenaussage gefunden (Stichwortsuche); JN nicht eigens gesucht. NO: siehe Befund 6.

## Eigene Mutanten und Gegenprobe Offenes Recht

Nicht gemacht (Vorgabe).

## Nicht geprüft

Bau, Beweise, Mutation, Gate. ErläutRV 688 nicht selbst gelesen. Rechtsprechung nur OGH 2 Ob 83/19y (Fundstellen zu § 153) und OGH 2 Ob 21/26s neu im Volltext; die übrigen Entscheidungen nicht. Vorfassungen der §§ 143, 147, 150, 152 und 162 nicht neu gelesen.

## Zahl je Klasse

Klasse 1: 1. Klasse 2: 4. Klasse 3: 0. Klasse 4: 3.

## Je Befund eine Zeile

1. § 144: § 3 Abs 1 GKoärG ist eine Befugnis (‚können‘), keine Pflicht.
2. § 207m Abs 1: am 1. 7. 2018 noch laufende Verfahren bekommen zu Unrecht keine Antwort.
3. § 143 Abs 1: Antwort auch für Todesfälle vor 2005.
4. § 162 Satz 3: Bekanntgabe nur an Unvertretene.
5. § 153 Abs 1: Legitimation zum Fortsetzungsantrag fehlt (OGH 2 Ob 21/26s).
6. § 152 Abs 3: § 111 Abs 2 NO ist aufgehoben, nicht vermerkt.
7. §§ 156, 157: Zeitbezug im Kopf stimmt nicht mit dem Code.
8. Frage ‚kleiner Nachlass‘: Lesart als sicher dargestellt.

**Urteil: nach kleinem Fix.**

## Erledigung

Alle acht Befunde wurden am Normtext bzw. an der Entscheidung nachgeprüft; alle tragen.

1. **§ 144:** Doc-Texte sagen ‚können … vorlegen‘ (§ 3 Abs 1 GKoärG, `NOR40114186`). Die Funktion bleibt unverändert.
2. **§ 207m Abs 1:** `verteile` und `beendigungRegistrieren` nehmen den Tag der Verteilung bzw. der Handlung im anhängigen Verfahren; Typen unverändert. Grenztage 30. Juni und 1. Juli 2018. Modulköpfe, `Geltung`, die CORRECTIONS-Zeile und der Paketbericht sind berichtigt. Die übrigen Aufrufer zu § 207m Abs 1 aus den Paketen 1 bis 4 (§§ 4, 6 Abs 2, 13, 19, 20, 82, 102 Abs 3) rechnen mit dem Tag der Verfahrenshandlung bzw. der angefochtenen Entscheidung: kein Fehler. Die §§ 116a bis 142 (Paket 5) wurden nicht geprüft.
3. **§ 143:** `einleitung` antwortet für Todesfälle vor 2005 mit `none`.
4. **§ 162 Satz 3:** Ergebnis `Mitteilung162`: Bekanntgabe immer, Frist nur, soweit ein Vertreter fehlt (Lesart).
5. **§ 153 Abs 1:** Die Eingabe ist der Antrag eines dazu Berechtigten; OGH 2 Ob 21/26s (Rz 9 bis 12, Volltext gelesen) steht im Kopf. Der Feldname `Lage.fortsetzungsantrag` bleibt.
6. **§ 152 Abs 3:** Eingabe und Ausgang `nachNotariatsordnung` entfallen (`urschriftVerwahren : Ausgang`). Fassungen von § 111 NO im Kopf: bis 31. Dezember 2005 stand in Abs 2 die Rückgabe der Urschriften an den Notar, von 1. Jänner 2006 (BGBl I 164/2005) bis 31. Juli 2026 eine Ausnahme von der Übermittlungspflicht, seit 1. August 2026 ist er aufgehoben (BGBl I 62/2026). Offen: Der Verweis geht seit 2006 ins Leere; Übergangsbestimmungen zur Änderung 2006 wurden nicht geprüft.
7. **§§ 156, 157:** Kopf berichtigt.
8. **Frage ‚kleiner Nachlass‘:** ‚niemand, der dazu berechtigt ist‘ und ‚nach der hier vertretenen Auslegung‘.

**Mutation** (nur geänderte Definitionen, `-j 1`): `einleitung` und `beendigungRegistrieren` 19 von 19 gültigen getötet; `nachtraeglicheVertretungspflichtMitteilen` 5 von 5; `fassungAbVertreter154` 4 von 4; `unterbleiben153` 20 von 22, die zwei Überlebenden sind gleichwertig (anderer Absatz bzw. Paragraf in `Geltung.stand` mit demselben Stichtag 17. August 2015). `verteile` und `urschriftVerwahren` haben keinen gültigen Mutanten des Werkzeugs.

**Nicht gelaufen:** Gate, Vollbau, Negativkontrollen.

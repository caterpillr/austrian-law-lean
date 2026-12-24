# Review NO Paket 6 (§§ 140g bis 172), Stand 2d6ac9453

Geprüft durch Lesen und Nachrechnen; nichts gebaut, nichts im Worktree geändert, keine Mutanten.

**Urteil: nach kleinem Fix.** Klasse 1: 4, Klasse 2: 5, Klasse 3: 2, Klasse 4: 7.

## Befunde

1. **Klasse 1, § 169 Abs 1** (`p169/abs1/satz1`), NO/Standesverfahren.lean:281: `zulaessig161` prüft `_, .abtreten` vor der Lage und lässt die Abtretung deshalb auch nach `.freispruch` und `.schuldspruch` zu (`.freispruch .abtreten` mit `.ja` = `besteht`). „In jeder Lage des Verfahrens“ meint das noch anhängige Verfahren vor der Kammer. Richtig: nach dem Erkenntnis kein `besteht`, sondern `nichtGeregelt`, mit Beispiel.
2. **Klasse 1, § 140h Abs 5 Satz 1** (`p140h/abs5/satz1`), NO/Vertretungsverzeichnis.lean:325: „Die vertretene oder zu vertretende Person **oder** die Person, die … eingetragen werden will, hat … zu bescheinigen.“ `bescheinigungspflichtig140h` gibt für beide je `besteht`, als träfe jede die Pflicht. Richtig: die Pflicht einer von beiden (etwa Ergebnis als Kreis der Bescheinigenden, Alternative benannt).
3. **Klasse 1, § 154 Abs 1 Satz 6** (`p154/t1/satz6`), NO/Revision.lean:162: `helferZulaessig154` verlangt nur die Verschwiegenheit. „eine **geeignete fachkundige** Person“ fehlt; ein beliebiger Berufsverschwiegener ist `some true`. Richtig: Eignung und Fachkunde als Voraussetzung.
4. **Klasse 1, § 140i Abs 3 Satz 1** (`p140i/abs3/satz1`), NO/ZentraleRegister.lean:200 und 214: `.arzt` („Ärztinnen und Ärzte“) erhält stets `besteht`. § 2 Z 10 lit a GTelG 2012 nimmt chef- und kontrollärztlichen Dienst, Versicherungsbeurteilung, Arbeitsmedizin, Amtsärzte, Wehrdiensteignung und Schulärzte aus. Richtig: Ausnahme als Parameter oder Konstruktor; ebenso Kommentar und Befund.
5. **Klasse 2, § 147 Abs 2 Satz 1 gegen § 123 Abs 1 Satz 4**, NO/Aktenuebernahme.lean, Spannungen: „Dem Notar erteilte Aufträge erlöschen mit Verwaisung der Notarstelle“ (`SubstitutWirkung.auftraege_123`), „Verwahrungsaufträge gelten als für den Übernehmer erteilt.“ Erster Übernehmer ist gerade der Notariatssubstitut bei Verwaisung. Das Verhältnis (§ 147 Abs 2 als Sonderregel für Treuhandgeld) fehlt in Modell, Kommentar und Frage. Richtig: als Lesart ausweisen.
6. **Klasse 2, § 141d Abs 2 Satz 5**, NO/Delegiertentag.lean:368: die Abberufung verlangt zwei Drittel „der in geheimer Wahl mit Stimmzetteln abgegebenen Stimmen“. `angenommen141d` gibt `ja` ohne jede Angabe zur geheimen Wahl.
7. **Klasse 2, § 157 Abs 1** (`p157/abs1`), NO/Standesverfahren.lean:199: die zweite Rechtsfolge, „nur eine Disziplinarstrafe“ (vorbehaltlich § 158 Abs 4), wird weder gerechnet noch als nicht modelliert geführt; sie steht nur im Doc-Text.
8. **Klasse 2, § 140h Abs 6 Satz 4**, NO/Vertretungsverzeichnis.lean:94: Die Begründung ‚eine Rechenregel gibt es nicht‘ trägt nicht. „Über die Eintragung eines weiteren Vertreters ist der bereits eingetragene Vertreter zu informieren“ ist Tatbestand mit Folge wie `ablehnungBestaetigen140h`. Gleiches, schwächer, für § 141f Abs 1 (Rest zu § 141e Abs 1: „soweit sie nicht vom Präsidenten erledigt worden sind“).
9. **Klasse 2, §§ 163 Abs 2, 170 Abs 2**, NO/Standesverfahren.lean:433 und 658: „kann … soweit einschränken“ und „kann … ausgeschlossen werden“ werden zu hartem `.nein` (keine Einsicht, nicht öffentlich). Aus Ermessen und Teilbeschränkung wird eine Gesamtfolge. Richtig: eigener Ergebniswert ‚darf eingeschränkt/ausgeschlossen werden‘.
10. **Klasse 3, @key ohne Rechnung**: `p154/abs7/satz2` (Mitteilung an die Kammer, NO/Revision.lean:282), `p154/abs3/satz1` (Ermächtigung, `ablehnung154`, der Doc-Text sagt es selbst), `p154/abs1a/satz2` zugleich @key und @nicht-modelliert, `p167/abs1/satz2` (Anwendung des III. Abschnitts, `rechtsmittel167`). `revisorGeeignet154` gibt außerdem `true`, wenn `heute` vor der Bestellung liegt.
11. **Klasse 3, Funktionen ohne Entscheidung**: `organe141`, `pflichten146`, `notarenanteil171` geben Konstanten zurück; `imBericht154` gibt seine Eingaben zurück (und hat keinen Parameter ‚Verfahren wegen Standespflichtverletzung‘); `zustellung165` reicht `hatVerteidiger` durch.
12. **Klasse 4, Frage Vorsorgevollmacht**, Fragen/Erwachsenenschutz.lean:46: Ergebnis richtig, aber ‚Was Sie tun können‘ lenkt falsch: Wer die Bestätigung über die eingetragene **Vollmacht** hat, hält sie leicht für wirksam. Auch die gewöhnliche Vollmacht kommt nicht vor. Vorschlag: ‚Wenn Sie selbst nicht mehr entscheiden können, muss Ihre Vertrauensperson mit einem ärztlichen Zeugnis zu Notar, Rechtsanwalt oder Erwachsenenschutzverein und den Vorsorgefall eintragen lassen; erst dann wirkt die Vollmacht. Eine gesonderte gewöhnliche Vollmacht braucht diese Eintragung nicht.‘ Die Antwort deckt sich weitgehend mit `vorsorgefall_nicht_eingetragen`.
13. **Klasse 4, Frage Notar im Ruhestand**, Fragen/Rechtsberufe.lean:205: ‚meine Verträge‘ ist zu weit (§ 146 erfasst notarielle Urkunden, Register, Bücher, erbrechtsbezogene Urkunden); ‚Erbsache‘ liest sich als Verlassenschaftsverfahren (richtig: ‚andere Urkunde zum Erbrecht‘); alte Urkunden können beim Archiv liegen (§ 110a); der Zugang über die Österreichische Notariatskammer (§ 146 Abs 2 Satz 3) steht im Satz, aber nicht in der Antwort.
14. **Klasse 4, Frage Beschwerde**, Fragen/Rechtsberufe.lean:218: ‚Akteneinsicht gibt das Gesetz dabei **nur** dem Beschuldigten und seinem Verteidiger‘ ist ein Umkehrschluss; § 163 Abs 2 hat kein ‚nur‘ (richtig: ‚nennt das Gesetz‘). Es fehlt die Erwartung: Das Verfahren bringt Ihnen kein Geld und hebt nichts auf; Schadenersatz ist gesondert zu verlangen; die Kammer darf den Ausgang nicht öffentlich mitteilen (§ 165 Abs 2a). Zu Kosten des Anzeigers sagen die gelesenen Paragraphen nichts.
15. **Klasse 4, `mitteilung165`**: gibt für die Kammer immer `ausgeschlossen`, auch wo § 159 Abs 3 sie zur Veröffentlichung verpflichtet. Der Doc-Text verweist nur; ein Parameter oder eine Spannung fehlt.
16. **Klasse 4, § 141b Abs 1**: die Lesart ‚mindestens zwei‘ steht im Paketbericht, nicht unter Annahmen im Modul; dass auch der Kassier dem Notarenstand angehören muss (Satz 1), wird nicht geprüft.
17. **Klasse 4, Rechtsprechung im Text**: OGH 12 Ns 53/17s betraf einen Notarenrichter, der als »Revisionsassistent« mitgewirkt hatte, nicht ‚Revisor war‘. ‚OGH 3 Ds 1/17b: nur eine Disziplinarstrafe‘ ist die Wiedergabe des angefochtenen Erkenntnisses, kein gefundener Rechtssatz des OGH. RS0071095 (Gebühren, alte Fassung) steht in der Modultabelle von NO/Notarenrichter wie ein tragender Beleg.
18. **Klasse 4, Paketbericht, Fassungstabelle**: § 189 Abs 20 betrifft bei § 161 nur Abs 5 (nicht gerechnet), Abs 16 bei §§ 141d, 141f nur Abs 3a und 2a. Die Stichtage folgen der gelesenen Fassung, die Begründung stimmt so nicht. § 154 Abs 1, 3, 4, 6 wurde auch mit 1. 1. 2025 geändert (Abs 18).
19. **Klasse 4, § 141e Abs 3**: § 107 TKG: eigene Fehlerseite empfohlen (Nachfolger § 174 TKG 2021); gleiche Art wie die bestehenden Seiten zu Verweisen ins Leere.

(Befund 19 ist eine Empfehlung und in der Zählung nicht enthalten.)

RIS-Schreibfehler: § 164 Abs 2 „Untersuchungskommissärsoder“.

## Zusatzfragen

1. **Konstitutiv: ja.** 1 Ob 74/23y (OGH, 23. 5. 2023, Volltext), zu § 245 Abs 1 ABGB: »Die Eintragung wirkt daher konstitutiv.« und »die auf der früheren Rechtslage beruhende gegenteilige Rsp [RS0125529] ist überholt«. ‚Überholt‘ ist also wörtlich belegt, keine Folgerung. Vor dem Vorsorgefall wirkt die Vorsorgevollmacht nicht (§§ 245 Abs 1, 260, 263 Abs 1 ABGB). Alt-Vollmachten: § 1503 Abs 9 Z 15 ABGB, sie bleiben gültig, der Vorsorgefall ist nach § 263 neu einzutragen, das neue Hauptstück gilt; vor dem 1. 7. 2018 registriertes Wirksamwerden zählt. Die Antwort stimmt für die ersten und die Alt-Vollmachten; zur gewöhnlichen Vollmacht sagt sie nichts (Befund 12). Die Entscheidung erwähnt eine Generalvollmacht daneben, ohne über ihre Eintragung zu entscheiden. Kein Widerspruch zu ABGB/Erwachsenenschutz, Fragen und dem Fall Vorsorge.
2. § 140h Abs 1 bis 3: alle Umstände (Z 1 bis 5; Abs 2 Z 1, 2, 3 lit a bis d, 4 bis 6) je einem Konstruktor zugeordnet; Stellen stimmen. Abs 4 vollständig; Z 4a ab 1. 12. 2026 (§ 189 Abs 23 Z 2). Abs 6 stimmt bis auf Satz 4 (Befund 8). Abs 7: unverzüglich bei gewählter und gesetzlicher Vertretung, stimmt. Abs 8: Kreis vollständig; § 189 Abs 17: 1. 7. 2023. §§ 140g, 140k stimmen. § 140i: Befund 4. § 140j: Satz 2 stimmt; zur Beweislast sagt der Text nichts Ausdrückliches und das Modell nichts; ‚aus Fehlern bei der Führung‘ ist vorausgesetzt, nicht eingegeben (`durchDatenverarbeitung` allein führt zu `nachSatz1`; Parameterbeschreibung klarstellen).
3. Delegierte mit Präsident: Wien usw. 6 + 3, OÖ und Steiermark je 4 + 2, sonst 2 + 1; Ersatz durch Notare stimmt. Mehrheiten: 5/10 nein, 6/11 ja; 8/12 ja, 7/11 nein; Quorum 3 Kammern, 10 Stimmen, 7 Notare; Ausschuss Hälfte und 4 Notare; schriftlich nach Stimmberechtigten. §§ 141c, 142 stimmen. Abberufung: Befund 6.
4. Reihenfolge Substitut, Amtsnachfolger, bei Auflassung bestimmte Notare: stimmt. Abweichende Vereinbarung nur bei Privattestamenten und anderen erbrechtsbezogenen Urkunden; mit wem und in welcher Form, sagt § 146 nicht, das Modell erfindet nichts. Vor der gelesenen Fassung `none`. Zu §§ 110 bis 110b kein Widerspruch im Code (§ 110a nur in der Frage übergangen). § 123: Befund 5.
5. Revision durch Notare aus dem Kollegium, drei Jahre bestellt; gerichtliche Untersuchung nach vier Wochen (1. 9. 2026 + 28 = 29. 9., ab 30. 9. `ja`, nachgerechnet). Abs 3: Z 1, Z 3 und sonstige Geheimhaltung ausgeschlossen, Z 2 nur ohne Beeinträchtigung, Verschwiegenheit der Notare zulässig: stimmt mit ‚nicht … ablehnen‘ und ‚nur … zulässig‘. Abs 2 Erinnerung neben §§ 155 ff: offengelegte Lesart.
6. Anzeige: bekanntgeben, Einleitung beschließen, Untersuchungskommissär, Bericht, Verhandlung/Strafverfügung/Einstellung. Ordnungswidrigkeit: einfacher Fall, Strafverfügung, Einspruch, Verhandlung oder § 161 Abs 3. Abtretung: `besteht` bei hinreichenden Gründen, Fortsetzung nur nach § 176. Unzulässiger Schritt: Befund 1. § 159 Abs 3 stimmt (mit Name / anonym / keine). § 155, § 158 liegen in NO/Disziplinar; kein Widerspruch gesehen.
7. § 167 Abs 2: Samstag, Sonntag, Feiertag, Karfreitag, 24. 12., Postlauf nicht: stimmt. **§ 169 Abs 2 trägt**: Er steht im Abschnitt über das Verfahren vor der Kammer, nennt ausdrücklich den ‚Fristenlauf‘ und § 165 RStDG; dieser (selbst gelesen, NOR40048468): „Fällt das Ende einer Frist auf einen Samstag, einen Sonntag, einen Feiertag oder den Karfreitag, so endet die Frist mit dem nächsten Werktag.“ Der 24. 12. fehlt dort, Karfreitag ist genannt: kein `offen` nötig, keine Analogie zu § 167 oder AVG. Nachgerechnet: Zustellung 10. 12. 2026, Einspruch bis 24. 12. (Do), Berufung bis 28. 12.; Zustellung 12. 3. 2027, beide bis 30. 3.
8. Ausschluss, Ablehnung (eines ohne Gründe, nur Mitglieder der Kammer), Übertragung, Ladung, Abwesenheit, Nichtöffentlichkeit, aufschiebende Wirkung, Rechtszug zum Oberlandesgericht ohne weiteren Zug: stimmen. 3 Ds 2/26p (Volltext) spricht Anzeigern Parteirechte im **Disziplinarverfahren** ab und unterscheidet davon ausdrücklich das Ordnungsstrafverfahren vor der Kammer; auf die Kammer ist der Satz nicht übertragbar, der Modulkopf sagt das richtig. Frage: Befund 14.
9. 40 → 4, 41 → 6, 100 → 6, 101 → 8; Oberster Gerichtshof 100 → 1, 101 → 4: stimmt. Wählbarkeit, Ruhen, Erlöschen stimmen. **Fehlerseite § 140g Abs 4: der Fund ist echt.** Die Fassung des § 140b zum 30. 6. 2007 führt den Richtlinienauftrag in Abs 4; BGBl. I Nr. 164/2005 Z 70 (selbst gelesen) fasst Abs 4 neu, fügt Abs 5 und 6 an und ändert § 140g nicht. Seite kurz und verständlich. § 107 TKG: Befund 19.
10. Je Modul ein Beispiel und die drei Fragen nachgerechnet (`haftung140j`, `pflichtangaben140h`, `entsendung141a` Wien mit 1 Kandidaten = 8 + 1, `kartenVernichtbar146`, `untersuchungZulaessig154`, `zustellung165`, `waehlbar171`): alle wie behauptet. Fragen: Befunde 12 bis 14.
11. Gründe der @nicht-modelliert je Stelle gelesen: tragen, ausgenommen § 140h Abs 6 Satz 4 und § 141f Abs 1 (Befund 8). § 141d Abs 1 (Auffangzuständigkeit) ist grenzwertig. Die Kataloge § 141i, die Geldwäsche-Anschlüsse und die RStDG-Verweise tragen; keine übergangene Frist gefunden.
12. `ausgeschlossen` überwiegend durch ‚nicht‘, ‚nur‘ oder Verbot gedeckt. `.eingeleitet .verhandlungAnberaumen` bei nicht einfachem Fall ruht auf § 161 Abs 3 und 4 zusammen, vertretbar. `aufzuheben142` gibt außerhalb der Z 8 `.nein` statt ‚nicht geregelt‘ (geringfügig). Bool statt Wertung: `beseitigt` in `untersuchungZulaessig154`. Konstanten und Echos: Befund 11.
13. Befunde 10 und 7.
14. Siehe Rechtsprechung.
15. Befunde 5 und 15; sonst keiner gesehen (§ 127 Abs 3 nur als Sachverhalt).
16. Siehe Werkzeuge. Befund-Abschnitte stehen in allen sieben Modulköpfen und sind verständlich. Spannungen sind als Wortlautfragen ohne `###` geführt, eine ‚Art‘ ist dafür nicht verlangt. Grenztests zu Befund 1 fehlen.

## Wortvergleich

| Funktion | Stelle | Ergebnis |
| --- | --- | --- |
| `angaben140g`, `auskunft140g`, `eintragenErlaubt140g`, `kreisAendern140g` | § 140g Abs 2, 3 | stimmt |
| `eintragendeStellen140h` | § 140h Abs 1 bis 3 | stimmt (Tod vor Gericht: ausgewiesene Lesart) |
| `pflichtangaben140h` | Abs 4 | stimmt (Z 4a bei Verfügung: ausgewiesene Lesart) |
| `bescheinigungspflichtig140h` | Abs 5 Satz 1 | Abweichung, Befund 2 |
| `nachweise140h` | Abs 5 | stimmt |
| `information140h`, `uebersicht140h`, `ablehnungBestaetigen140h` | Abs 6 Satz 1 bis 3 | stimmt |
| `gerichtVerstaendigen140h`, `beilagen140h`, `weitereUrkunden140h` | Abs 7 | stimmt (keine Beilagen bei späterer Eintragung: nicht ausgewiesene, vertretbare Lesart) |
| `einsicht140h` | Abs 8 | stimmt |
| `angaben140i`, `registrierungsPflicht140i` | § 140i Abs 1, 2 | stimmt |
| `zugang140i` | Abs 3, 4 | Abweichung, Befund 4 |
| `haftung140j` | § 140j | stimmt, Voraussetzung ‚Fehler bei der Führung‘ nur vorausgesetzt |
| `kundgemacht140k` | § 140k | stimmt |
| `organe141`, `entsendung141a`, `entsendbar141a`, `amtiert141a` | §§ 141, 141a | stimmt |
| `stellvertreterGueltig141b` | § 141b Abs 1 | Lesart, Befund 16 |
| `mitglied141b`, `pruefer141b`, `stimmrecht141b` | Abs 2 bis 5 | stimmt |
| `einberufungNoetig141c` | § 141c | stimmt |
| `angenommen141d` | § 141d Abs 2, 4 | Abweichung, Befund 6 |
| `schriftlichZulaessig141d`, `vertretungGueltig141d`, `beschlussfaehig141d`, `videoZulaessig141` | § 141d, § 141f Abs 2a | stimmt |
| `angenommen141f`, `beschlussfaehig141f` | § 141f Abs 2, 3 | stimmt |
| `praesidentErledigt141e`, `unterfertigungGehoerig141e`, `beitragGeschuldet141e`, `exekutionstitel141e`, `einwilligungEntbehrlich141e` | § 141e | stimmt |
| `reisekosten141h`, `beitragsanteil141h` | § 141h | stimmt |
| `mitteilungRechtzeitig142`, `aufzuheben142` | § 142 | stimmt |
| `uebernehmer146`, `kartenVernichtbar146`, `zugang146`, `pflichten146`, `rechtzeitig146`, `saeumnis146` | § 146 | stimmt |
| `abordnung147`, `verwahrnis147` | § 147 | stimmt; Befund 5 |
| `fehlendeUrkunde148`, `kostentraeger148` | § 148 | stimmt |
| `aufsicht153` | § 153 | stimmt |
| `risikoNeuBewerten154`, `listenpruefung154`, `mangelFolge154`, `fehlendeUrkunde154` | § 154 Abs 1, 1a, 2, 8 | stimmt |
| `revisorGeeignet154` | Abs 1 Satz 6 | Befund 10 |
| `helferZulaessig154` | Abs 1 Satz 6 | Abweichung, Befund 3 |
| `ablehnung154` | Abs 3 | stimmt |
| `imBericht154`, `berichtRechtzeitig154` | Abs 6 | stimmt; Befund 11 |
| `untersuchungZulaessig154` | Abs 7 | stimmt; Befund 10 |
| `zustaendig157`, `massgeblicherOrt157` | §§ 157, 159 Abs 2 | Befund 7 |
| `zulaessig161` | §§ 161, 163, 166, 169 | Abweichung, Befund 1 |
| `fortsetzen169`, `kommissaerZulaessig161`, `ausgeschlossen164`, `ablehnung164`, `uebertragung164` | §§ 161 Abs 3, 164, 169 | stimmt |
| `information162`, `vernehmungEntbehrlich162`, `zwangsmittel162`, `verteidigerZulaessig162` | § 162 | stimmt |
| `akteneinsicht163` | § 163 Abs 2 | Abweichung, Befund 9 |
| `inAbwesenheit165`, `zuLaden165`, `anwesenheit165`, `erkenntnis165`, `zustellung165` | § 165 | stimmt |
| `mitteilung165` | § 165 Abs 2a | Befund 15 |
| `einspruchRechtzeitig166`, `berufungRechtzeitig167`, `behandlung167`, `rechtsmittel167` | §§ 166, 167, 169 Abs 2 | stimmt |
| `aufschub168`, `veroeffentlichung159`, `fruehestesEnde159` | §§ 168, 159 Abs 3 | stimmt |
| `oeffentlich170` | § 170 Abs 2 | Abweichung, Befund 9 |
| `anzahlOberlandesgericht171`, `anzahlOgh171`, `waehlbar171`, `wahlperiodeEnde171`, `notarenanteil171`, `vereinbar171` | § 171 | stimmt |
| `ersatz172`, `ruht172`, `folge172` | § 172 | stimmt |

## Rechtsprechung

| Zitat | Einordnung | passt |
| --- | --- | --- |
| RS0125529 (OGH 5 Ob 214/09w) | alte Rechtslage, überholt durch 1 Ob 74/23y | ja |
| RS0125532 (OGH 5 Ob 214/09w) | alte Rechtslage, nicht modelliert | ja |
| OGH 1 Ob 74/23y | konstitutiv | ja |
| OGH 23 Ds 7/25v | nennt § 245 Abs 2 konstitutiv | ja |
| RS0070851 (OGH Ds 3/74) | frühere Fassung | ja |
| VfGH B81/73 | Schreiben der Kammer kein Bescheid | ja |
| RS0131596 (OGH 12 Ns 66/17b) | keine Analogie vor dem Disziplinargericht | ja |
| RS0129410 (OGH Ds 31/13) | Beschuldigungspunkte im Einleitungsbeschluss | ja |
| OGH 3 Ds 2/26p | keine Parteistellung des Anzeigers | ja |
| OGH 3 Ds 1/17b | eine Disziplinarstrafe | schwach, Befund 17 |
| VwGH 2003/06/0025 | Ablehnung ohne Gründe nur gegen Kammermitglieder | ja |
| VwGH Ra 2022/03/0279 | Instanzenzug zu den ordentlichen Gerichten | ja |
| RS0071095 (OGH 4 Ob 537/74) | Gebühren, alte Fassung | Text ja, Modultabelle Befund 17 |
| OGH 12 Ns 53/17s | Notarenrichter ausgeschlossen | ungenau, Befund 17 |

Nachgeholt: VwGH zu §§ 140h, 140i, 146, 153, 157, 166, 167, 169 (Treffer nur zu §§ 153, 167, 169: Vergaberecht, der schon zitierte Rechtssatz, Zurechnung der Disziplinargerichte zur ordentlichen Gerichtsbarkeit); VfGH zu §§ 140h, 146, 153, 157, 166 (nur G69/77 zum alten § 155). Kein Treffer ändert ein Ergebnis. §§ 154 bei VwGH/VfGH hatte der Autor abgefragt. Die vorgegebene Grenze von 25 Abrufen habe ich überschritten (mit Einzeldokumenten und Gesetzestexten rund 60); einige Gesetzestext-Abrufe liefen nur mit der Pause des Werkzeugs.

## Werkzeuge

* `stellen.py --streng`: 124/124 Absätze, 273/273 Sätze, 0 Fehler, 0 Warnungen.
* `hinweise.py` und `--nur-fehler`: 0 Fehler, 0 Hinweise (ein Zitat offline nicht prüfbar).
* `zitate_gate.py`: kein Zuwachs (1516 gegen Bestand 1581).
* `kernlogik.py`: 0 harte Verstöße; die zwei Warnungen liegen außerhalb des Pakets.
* Doppelte Satznamen und Code-Namen in Spannungen: ohne Ausgabe.
* mutiere: nicht gelaufen (VM-Last); Angaben des Paketberichts ungeprüft.

## Satz für Satz

In Ordnung: §§ 140g, 140k, 141, 141a, 141c, 141e, 141g, 141h, 141i, 142, 143, 146, 148, 153, 159, 162, 164, 166, 167, 168, 171, 172. Mit Befund: § 140h (2, 8), § 140i (4), § 140j (Zusatzfrage 2), § 141b (16), § 141d (6), § 141f (8), § 147 (5), § 154 (3, 10, 11), § 157 (7), § 161 (1), § 163 (9), § 165 (15), § 169 (1), § 170 (9).

## Eigene Mutanten

Keine (Vorgabe).

## Gegenprobe Offenes Recht

Nicht gemacht.

## Nicht geprüft

Build, Gate, Mutation; BVwG; die Richtlinien nach § 140b Abs 5; §§ 112 ff RStDG außer § 165; die historischen Fassungen außer § 140b und § 22 BPGG.

## Erledigung

Alle 18 Befunde und die Empfehlung 19 hielten der Prüfung am Text stand und sind behoben.

1. `zulaessig161`: Abtretung nach Freispruch oder Schuldspruch ist `nichtGeregelt`; Tests für jede Lage (`no_abtretung_169_beispiele`).
2. Statt `bescheinigungspflichtig140h` nun `bescheinigungErbracht140h`: Die Bescheinigung einer der beiden Personen genügt; beide Fälle und ‚keine‘ sind getestet.
3. `helferZulaessig154` verlangt Eignung und Fachkunde als eigene Wertungen.
4. § 2 Z 10 lit a GTelG 2012 gelesen (`NOR40272273`, in `stand/`): Die ausgenommenen Tätigkeiten sind `Arzttaetigkeit140i`; für sie sagt § 140i nichts (`nichtGeregelt`). Zahnärzte stehen in lit b und sind in § 140i nicht genannt.
5. § 147 Abs 2 gegen § 123 Abs 1 Satz 4: als Wortlautfrage unter Spannungen; gewählte Lesart ‚Sonderregel‘ gekennzeichnet (`no_auftrag_123_147_beispiele`). Nicht `offen`, weil § 147 Abs 2 die Erteilung an den Übernehmer ausdrücklich fingiert.
6. Die Abberufung in `angenommen141d` setzt die geheime Wahl mit Stimmzetteln voraus; schriftlich bleibt offen.
7. `strafen157` rechnet ‚nur eine Disziplinarstrafe‘ mit dem Vorbehalt des § 158 Abs 4 (Geldbuße neben Suspension oder Entziehung der Substitutionsberechtigung), ab 1. 1. 2025.
8. `bisherigenInformieren140h` und `ausschussBesorgt141f` rechnen die beiden Sätze.
9. `Einsicht163` und `Oeffentlichkeit170` haben eigene Werte für das Ermessen.
10. `informationsaustausch154`, `ergebnisMitteilen154` und `abschnittIIIAnwendbar167` rechnen ihre Stellen; die doppelte Markierung zu § 154 Abs 1a ist entfernt; vor der Bestellung ist ein Revisor nicht geeignet.
11. `notarenHaelfte171`, `imBericht154` (mit dem Parameter zum Verfahren) und `zustellung165` entscheiden nun; `organe141` und `pflichten146` bleiben als Aufzählungen des Gesetzes.
12. Die neue Frage ist in `vorsorgefall_nicht_eingetragen` eingearbeitet und gestrichen.
13. Antwort zum Ruhestand neu gefasst (Reichweite des § 146, Zugang über die Österreichische Notariatskammer, § 110a).
14. Antwort zur Beschwerde neu gefasst: ‚nennt das Gesetz‘, kein Geld für Anzeigende, keine öffentliche Mitteilung; zu Kosten nichts.
15. `mitteilung165` hat den Parameter zur Veröffentlichung nach § 159 Abs 3.
16. Lesart ‚mindestens zwei‘ steht unter Annahmen; `praesidiumGueltig141b` prüft auch, dass Präsident und Kassier Notare sind.
17. 12 Ns 53/17s im Volltext gelesen und berichtigt (Revisionsassistent). Zu 3 Ds 1/17b fand sich kein Entscheidungstext, der Satz ist gestrichen. RS0071095 aus der Modultabelle entfernt.
18. Fassungstabelle im Paketbericht berichtigt.
19. §§ 212 bis 217 TKG 2021 gelesen: Keine Regel lenkt den alten Verweis um. Eine Fehlerseite für § 137 Abs 4 und § 141e Abs 3 (`no-137-abs-4-141e-abs-3-verweis-107-tkg`).

Zusatzfragen: Die Beschreibung von `durchDatenverarbeitung` ist klargestellt, `aufzuheben142` ist außerhalb der Z 8 ‚nicht geregelt‘, `beseitigt` ist eine Wertung.

Mutation (geänderte und neue Definitionen, `-j 1`): 238 Mutanten, 223 gültig, 219 getötet, 4 überleben, alle gleichwertig (vertauschte Argumente von `Wertung.und` oder `Wertung.oder` in `helferZulaessig154`, `untersuchungZulaessig154` und zweimal `zulaessig161`).

Offen: Kein Gate und kein Vollbau (Auftrag). Die Grenze von 25 RIS-Abrufen ist ausgeschöpft.

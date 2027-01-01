# Review PR 1636 (Landesrecht, Pflanzenschutz, Wein) – Rechtsstand 1. Jänner 2027

Inoffiziell, keine Rechtsauskunft.

**Funde:** K1: 3 · K2: 6 · K3: 4 · K4: 7
**Vor dem Merge zu beheben:** K1-1, K1-2, K1-3, K2-1, K2-2, K2-3, K2-5, K3-1 (Gate).

## K1 (falsches Rechtsergebnis)

### K1-1 `AustrianLawLean/Fragen/FeldschutzBodenRest.lean:40` – Verständigung in der falschen Richtung
Antwort: „… die Landesregierung ist verständigt, es gibt keine Bekanntmachung …“.
§ 5 Abs 1 Z 2 lit c K-AWSG: „eine Verständigung **der Landesregierung** gemäß § 6 Abs. 1 erfolgt ist“. Nach § 6 Abs 1 verständigt die Landesregierung die Jagdausübungsberechtigten und Jagdschutzorgane. Wer die Antwort liest, meint, eine eigene Meldung an das Land genüge, und schießt ohne Erlaubnis.
Vorschlag: „… die Landesregierung hat Sie über das Schadensereignis verständigt …“. Docstring von `nachSchaden` mit prüfen („Verständigung erfolgt“ nennt den Absender nicht).

### K1-2 `AustrianLawLean/KrntAWSG/Wolf.lean:148` – veröffentlichte Bekanntmachung hebt die Erlaubnis nicht sicher auf
`bekanntmachungLiegtVor = veroeffentlicht ∧ (keinWeitererSchadwolf ∨ neueUmstaende)`. Ist die Bekanntmachung veröffentlicht, der Grund aber `nein` oder `offen` beurteilt, liefert sie `nein`/`offen`, und `nachSchaden` kann `ja` ergeben.
§ 5 Abs 1 Z 2 lit c: „keine Bekanntmachung der Landesregierung gemäß § 6 Abs. 3 vorliegt“. Die Z 1 und 2 des § 6 Abs 3 sind Pflichten der Landesregierung, wann sie bekannt zu machen hat; der Jäger hat nicht zu prüfen, ob der Grund stimmt.
Vorschlag: Das Vorliegen hängt allein an der Veröffentlichung (samt Bezug auf das Schadensereignis); die Gründe in eine eigene Funktion „Bekanntmachung ist zu erlassen“.

### K1-3 `AustrianLawLean/NOeHSchG/Hinweisgeber.lean:168` – Z 5 ohne Landesgesetz-Bezug
`.sonstige 50 = .ja`, Konstruktor „Sonstige juristische Personen (Z 5)“.
§ 9 Abs 1 Z 5: „sonstige **durch Landesgesetz eingerichtete** juristische Personen oder juristische Personen, **deren Organisationsrecht durch Landesgesetz geregelt wird**, sofern …“. Eine gewöhnliche GmbH mit 50 Beschäftigten bekommt `ja` nach Landesrecht (für sie gilt das Bundes-HSchG).
Vorschlag: Eingabe „landesgesetzlich eingerichtet oder organisiert“; sonst `nein` für dieses Gesetz. Docstring wie im Vorarlberger Modul.

## K2 (unehrlicher Typ, Umkehrschluss, Widerspruch)

1. `AustrianLawLean/NOeHSchG/Hinweisgeber.lean:318` `offenlegungNachFrist`: gibt `.nein`, wenn nur Z 1 nicht erfüllt ist. § 8 verbindet Z 1, Z 2, Z 3 mit „oder“ (Vergeltungsgefahr, Gefährdung des öffentlichen Interesses). Der Docstring sagt „nein heißt nur: nicht nach Z 1“, der Name sagt Schutz nach § 8. Vorschlag: `offen` statt `nein` oder Z 2/Z 3 als Wertungen aufnehmen.
2. `AustrianLawLean/BgldKraehenG/Erlegung.lean:113` `erlegungZulaessig`: `true` allein aus der Höchstzahl, ohne Zeitraum (§ 2), Methode (§ 3) und Berechtigung (§ 4). Vorschlag: umbenennen (`kontingentOffen`) oder zu einer Gesamtprüfung verbinden.
3. `AustrianLawLean/SbgKlaerschlamm/Verwendung.lean:214` `rechtzeitigMitFrist`: Fällt der 31. März auf einen freien Tag (31. 3. 2030 ist Sonntag), ist der Eingang am 1. April `nein`. § 6 Abs 2 („bis zum 31. März“) und § 7 Abs 2 sagen zur Verschiebung nichts; die anderen Module des PR geben dort `offen`. Gleich vorgehen.
4. Strafen: `TirolStrassenNum.Nummerierung.strafbar` (Z 179), `ohnePruefzeugnisStrafbar` (Hebeanlagen Z 168) und die Frage zum Straßenschild sagen `ja` ohne Strafmündigkeit (§ 4 VStG, ab 14) und ohne Verschulden. Vorschlag: „Tatbestand erfüllt“ nennen oder Alter als Eingabe; in der Frage „ab 14“.
5. `AustrianLawLean/WeinGFormularV/Formblaetter.lean:174` `begleitdokument` und die Fragen dazu geben ein festes Ergebnis, obwohl der Kopf selbst sagt, die VO (EG) Nr. 436/2009 sei durch die Del. VO (EU) 2018/273 aufgehoben und die Ausnahmen des neuen Rechts seien nicht berücksichtigt. PAKET: „Ist der Vorrang einer anderen Rechtsordnung offen, ist das ganze Ergebnis offen.“ Vorschlag: in den Fragen den Vorbehalt ausdrücklich nennen oder das Ergebnis an eine Wertung binden.
6. `AustrianLawLean/SalzburgHebeanlagen/Hebeanlagen.lean:111` `istAufzug` lässt § 2 Z 1 lit c (reiner Güteraufzug nur, wenn betretbar und mit Innensteuerung) fest weg; Z 1 lit c und Z 4 widersprechen einander. Als Lesart im Kopf genannt, aber ohne Satz, der den Unterschied zeigt. Vorschlag: Eingabe und `offen` für den nicht betretbaren Güteraufzug.

## K3 (fehlende Prüfung)

1. `python3 tools/stellen.py` meldet im Worktree **18 Fehler** (auf main 0): „kein Text für § … im Zwischenspeicher“ für `@nicht-modelliert`-Einträge in `WeinGFormularV/Formblaetter.lean` (§§ 5 bis 8, 10, 11; Z 115–120) und `WeinGKontrollV/Kontrolle.lean` (§§ 2 bis 4; Z 74–76). Diese §§ stehen nicht in `stand/`; einzelne Dokumente holen half nicht. NOR in die Fassungszeile und nach `stand/` aufnehmen, danach erneut laufen lassen. `--streng` meldet zusätzlich NÖ § 10 Abs 1 Satz 1 und § 13 Abs 2 Satz 1 ohne Zuordnung.
2. `SalzburgHebeanlagen/Hebeanlagen.lean:43` „Intervalle … in einer Verordnung, die nicht gelesen ist“: Die Salzburger Hebeanlagenverordnung ist bereits modelliert (`SbgHebV/Pruefintervalle.lean`: jährlich, zwei bzw. drei Jahre, Erstprüfung, Abhilfefristen). Verweisen oder importieren; „Prüffristen“ sonst für Betreiber scheinbar unbekannt.
3. Salzburg § 8 Abs 1 Satz 2 HebeanlG („Unfälle und außergewöhnliche Vorfälle sind … unverzüglich der Behörde und der Inspektionsstelle zu melden“) ist nicht modelliert und fehlt auf der Meldepflichten-Seite (Kärnten steht dort). Ebenso § 7 Abs 3 Klärschlamm-BSV (Durchschrift zehn Jahre aufbewahren): Zahl und Frist, bei unklarem Beginn als `offen` modellierbar.
4. `KrntAWSG/Wolf.lean:153` `verstaendigt` gibt nur seine Eingabe zurück (der zweite Parameter ist ungelesen). Streichen oder in `nachSchaden` den Aktenvermerk als Eingabe benennen.

## K4 (Text)

1. Bgld § 16 Abs 2 bis 4 LDLG verweisen um einen Absatz versetzt (`BgldLDLG/Dienstleistung.lean:32`). Das ist ein Fehler im Gesetz und gehört nach `site/fehler`.
2. `BgldKraehenG/Erlegung.lean:104`: „Die Landesregierung **kann** …“. § 7: „**hat** … herabzusetzen oder die Erlegung zur Gänze einzustellen“ (Pflicht; auch im Befund).
3. `TirolStrassenNum/Bezeichnung.lean:71` und `Nummerierung.lean:140`: „`Datum.toTag` zählt ab 2000“ ist falsch (ab 1600); die daran hängende `offen`-Grenze 2000 ist unbegründet.
4. `Fragen/Saatgut.lean:45`: „… sagt das Gesetz nicht, und die Verjährung ist damit nicht geprüft“ – sinnlos verknüpft; zwei Sätze oder Verjährung streichen.
5. `Fragen/DienstleistungLandesrecht.lean:42`: „gilt für alle landesgesetzlich geregelten Dienstleistungen“. § 1 Abs 1 verlangt zusätzlich einen im EWR niedergelassenen Erbringer.
6. `KrntAWSG/Wolf.lean:76`: Begründung für fehlende Stellen-Tags („nicht als einzige Landes-Norm dieser Nummer erfasst“) trifft nicht zu: 20000931 kommt in `stand/` nur einmal vor.
7. `Fragen/WeinVerordnungen.lean:28`: „Das gilt nicht, wenn Sie Dokumente … verwenden“ steht hinter § 4 Abs 7, § 2 Abs 4 nimmt aber nur Abs 1 aus. Satz umstellen. Bei Versand nach Deutschland fehlt der Hinweis auf die Verständigung drei Tage vorher (§ 4 Abs 4), das Wichtigste für den Versender.

## Fragen: weniger
Streichen oder zusammenlegen: Baustellenaufzug (Antwort steht in der Frage), Tiroler Vier-Wochen-Frage (gleiche Regel wie die Salzburger), Salzburger Frage zum dritten Werktag oder die steirische (eine genügt). Nützlich: Wohnungsbezeichnung melden, Stammdatenblatt, Klärschlammkompost im Winter, Krähen am 16. März, Vorarlberger Schadenersatzfrist, Gemeindeschwellen nur einmal je Land.

## Übersichtsseiten: vorgeschlagene Zeilen (höchstens fünf)
1. Meldepflichten/Fristen: Tirol, Wohnungs- oder Nutzungseinheit-Bezeichnung der Gemeinde mitteilen, ein Monat (§ 4 Abs 8 VerkBezG).
2. Meldepflichten: Kärnten, Tierhalter melden ein Schadensereignis durch Wolf (§ 8 Abs 2 K-AWSG); Vergrämung und Entnahme unverzüglich (§ 4 Abs 3, § 5 Abs 4).
3. Meldepflichten: Salzburg, Unfall an einer Hebeanlage unverzüglich melden (§ 8 Abs 1 HebeanlG).
4. Fristen: Weinbaubetrieb, Stammdatenerhebungsblatt bis 15. Dezember (§ 9 Weingesetz-Formularverordnung).
5. Aufbewahrung: Weinformblätter sieben Jahre (§ 4 Abs 8 Formularverordnung).

NÖ: keine Fristenzeile nötig, das Gesetz nennt für Private keine Anspruchsfrist. Altersgrenzen: nichts gefunden. Beträge: nur Strafen und die Rebengebühr (0,98 Euro je Punkt); keine Zeile nötig.

## Wortvergleich

| Funktion | Stelle | Ergebnis |
|---|---|---|
| NÖ `uebergangPrivat` | § 22 Abs 2 | stimmt |
| NÖ `internePflicht` | § 9 Abs 1 | Z 1–4 stimmen, Z 5 K1-3 |
| NÖ `interneBestaetigungEnde`, `interneRueckmeldungEnde` | § 10 Abs 1 Z 2, 4 | stimmt (7 Tage; 3 Monate ab Bestätigung) |
| NÖ `externeBestaetigung…`, `externeRueckmeldungEnde` | § 13 Abs 2 Z 2, 4 | stimmt |
| NÖ `offenlegungNachFrist` | § 8 Z 1 | K2-1 |
| NÖ `schutzberechtigt`, `identitaetOffenlegbar`, `massnahmeUnwirksam`, `vermutungVergeltung`, Höchststrafe | §§ 5, 6, 15, 16, 17 | stimmt |
| Vbg `internePflicht`, Bestätigung, Rückmeldung 3 bzw. 3/6 Monate | §§ 4, 7 Abs 7, 8 Abs 2, 13 Abs 3 | stimmt |
| Vbg `anspruchEnde`, `unwirksamkeitEnde`, `benachteiligungUntersagt`, `repressalieVermutet`, Strafe 10 000 | §§ 16–18, 21 | stimmt |
| `LandesDLG` Entscheidung, Fiktion, Begehren, Wartefrist, dritter Werktag | Bgld §§ 2, 8, 16; Sbg §§ 3, 10, 17; Stmk §§ 5, 18; Tir § 10, § 17 | stimmt; Fiktion nur, wo das Materiengesetz sie vorsieht |
| Krähen Zeitraum, Höchstzahlen, Methoden, Strafrahmen | §§ 2–5, 7, 8 | Zahlen stimmen; K2-2, K4-2 |
| K-AWSG Vier Wochen, 10 km, 24 Stunden, Vergrämung | §§ 4–8 | stimmt; K1-2, K3-4 |
| Klärschlamm Ausnahmen, Winter, Abstände 5/1/10 m, 50 ha, vier Jahre, 30 kg BSB5 | §§ 3–7 | stimmt; K2-3 |
| Tirol Anzeige 4 Wochen, Mitteilung 1 Monat, 720 Euro, §§ 1, 4, 9 | VerkBezG | stimmt; zweiter Fall der lit c offen ausgewiesen |
| Hebeanlagen § 2, § 5 Abs 3, § 8 Abs 3, § 13, 25 000 Euro | HebeanlG | stimmt; K2-6 |
| PflSchG Aufbewahrung 1 Jahr, 30 000/60 000 Euro | §§ 7, 14 | stimmt |
| RebenVV 64/16/8/16 Punkte, 0,98 Euro, Rundung | § 6 | stimmt |
| Wein Dokumente, Wochenfristen, 3 Tage, 7 Jahre, 31. Juli, 15. Dezember, Datenblatt | §§ 1–4, 9 | stimmt (K2-5) |
| Wein Brennwert (29/17/13/4,2, 0,239), Einspruch 2 Monate | KontrollV §§ 1, 5 | stimmt |

## Stichprobe behobener Punkte
Review Altstadt/Hebeanlagen Nr. 1, 2, 3, 4, 5, 8: alle sechs im Code vorhanden.

## stand/ und Verordnungen
Nur neue Dateien, keine Änderung an fremden. Nummer 20000497 gibt es in Tirol und Oberösterreich; die Dateien sind getrennt und tragen das Land. Zu den Krähen ergab die RIS-Titelsuche „Krähen*“ nur das Gesetz, keine Verordnung mit neuen Höchstzahlen.

## Nicht geprüft
Kein Lean-Bau, Gate oder Mutation. Keine eigene Judikatursuche (der PR stützt sich auf keine Entscheidung). EU-Recht, Kompostverordnung, Jagdgesetze, Pflanzenschutz-Gebührentarif und Materiengesetze zu den Dienstleistungsgesetzen nicht gelesen. Gemeinde-Verordnungen nicht gesucht. Dass die `stand/`-Hashes stimmen, ist nicht nachgerechnet. `hinweise.py` (0), `zitate.py --offline` (OK, 8 Dokumente ohne Text), `vorpruefung.py` (10 Hinweise: Module mit Fristen oder Beträgen ohne Übersichtszeile).

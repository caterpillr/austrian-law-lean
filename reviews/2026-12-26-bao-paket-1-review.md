# Review BAO Paket 1 (§§ 0 bis 41a), Branch bao-1

Inoffiziell, keine Rechtsauskunft. Bericht eines KI-Agenten der Maintainer.

Stand: 26. 12. 2026. Unabhängige zweite Lesung. **Empfehlung: nicht mergen, solange K1 und K2-1 bis K2-3 offen sind.** Falsche Ergebnisse zuerst.

## K1: falsches Rechtsergebnis

### K1-1: § 40a von 2016 bis 14. 8. 2018 mit dem späteren Wortlaut gerechnet
`AustrianLawLean/BAO/Gemeinnuetzigkeit34.lean`, `bao_zuwendungUnschaedlich` (Stichtag nur 1. 1. 2016; Kopf nennt keine Vorfassung).
Damals galt `NOR40178358` (die neue Fassung `NOR40205327` gilt ab 15. 8. 2018), wörtlich: „nicht dadurch, dass sie 1. Mittel (…) begünstigten Einrichtungen im Sinn des § 4a Abs. 3 bis 6 und des § 4b EStG 1988 zur unmittelbaren Förderung **derselben Zwecke wie die zuwendende Körperschaft** zuwendet, 2. Lieferungen oder sonstige Leistungen entgeltlich, aber ohne Gewinnerzielungsabsicht gegenüber Körperschaften erbringt, deren Tätigkeit **dieselben Zwecke** (…) fördert.“
Kein „teilweise, aber nicht überwiegend“, keine bloße Zwecküberschneidung, kein § 4c. Beispiel: 2017, Leistungen 51 von 100 an eine Körperschaft mit denselben Zwecken. Modell `some false`, Gesetz: Z 2 greift.
Vorschlag: für 2016 bis 14. 8. 2018 eine eigene Regel oder `none`; Grenztest 14./15. 8. 2018. Übergangsrecht der Novelle BGBl. I Nr. 62/2018 prüfen.

### K1-2: § 40b (Stipendien und Preise)
Ebenda, `bao_stipendiumUnschaedlich`, `bao_vergabeZulaessig`.
a) Fassung 2016 (`NOR40178359`), wörtlich: „… für der Wissenschaft dienende Forschungsaufgaben oder für der Erwachsenenbildung dienende Lehraufgaben sowie (…) Publikationen (…) oder für Stipendien an Studierende an der betreffenden Einrichtung (…) zur Verfügung stellt, **soweit die Körperschaft die Entscheidung über solche Zuwendungen einer Einrichtung (…) übertragen hat.**“ Das Modell gibt für jeden Tag von 2016 bis 2023 bei `zweckInAlterListe` `some true`, ohne Übertragung. Die „fünf Zwecke“ sind erst die spätere Fassung. § 323 Abs 60 wendet die 2018 geänderte Fassung nur auf offene Verfahren an (mit Satzungsfrist 30. 6. 2019); das ist keine Eingabe. `bao_vergabeZulaessig` hat gar keinen Stichtag (Drittelorgan und Abs 4 gab es 2016 nicht).
b) Ab 2024 gibt `bao_stipendiumUnschaedlich tag false` immer `some true`. § 40b Abs 1 gilt nur für „Betätigung für **gemeinnützige** Zwecke“ (nicht mildtätig oder kirchlich) und Mittel „für die Verwirklichung zumindest eines der von ihr verfolgten begünstigten Zwecke“; Abs 2: „Die Entscheidung (…) **hat** durch ein Organ (…) zu erfolgen“. Ein Stipendium ohne Zweckbezug und ohne richtiges Organ gilt im Modell als unschädlich.
Vorschlag: Zweckbezug, Gemeinnützigkeit und Vergabeentscheidung in eine Funktion; Vorfassungen getrennt oder `none`.

### K1-3: Lohnsteuer und Gleichbehandlung
`GesamtschuldUndHaftung6.lean` (`bao_haftung9`, Feld `gleichbehandlung`), `Fragen/Abgabenhaftung.lean` (`frage_bao_geschaeftsfuehrer`), `site/befunde.md:442`.
VwGH 2000/15/0168 (29. 1. 2004), Rechtssatz: „Die Verpflichtung eines Vertreters nach § 80 BAO hinsichtlich der Lohnsteuer geht über das Gebot der gleichmäßigen Behandlung aller Schulden (bzw. aller Gläubiger) hinaus. (…) dass die Lohnsteuer (…) zur Gänze zu entrichten ist“ (§ 78 Abs 3 EStG). Ebenso Ra 2016/16/0097 (19. 10. 2017), Rz 23 ff. (Volltextauszug).
Das Modell senkt die Haftung auch bei Lohnsteuer, und die Antwort sagt ohne Einschränkung, der Nachweis senke die Haftung. Das ist eine falsche Entwarnung. Der Modulkopf erwähnt nur, die Lohnabgaben seien „nicht abgefragt“.
Vorschlag: Eingabe `lohnsteuer` (dann ganzer Ausfall trotz Nachweis), Antwort und Befund mit „außer bei Lohnsteuer“; Rechtssatz zitieren.

### K1-4: Frage Betriebsübernahme: „Nein“ ist für Steuerabzugsbeträge falsch
`Fragen/Abgabenhaftung.lean`, `frage_bao_betriebsuebernahme`: „Haften Sie für Abgaben, die auf den 31. Dezember 2024 entfallen? **Nein.**“ (Übernahme 15. 6. 2026).
§ 14 Abs 1 lit b: „für Steuerabzugsbeträge, die seit dem Beginn des letzten, vor der Übereignung liegenden Kalenderjahres **abzuführen waren**.“ Lohnsteuer für Dezember 2024 war am 15. 1. 2025 abzuführen: Der Erwerber haftet. Außerdem nennt die Frage § 14 nicht, die Antwort schließt also scheinbar jede Haftung aus.
Vorschlag: Frage auf „nach § 14 BAO“ und eine Abgabe mit Zeitraumbezug (etwa Umsatzsteuer) einschränken; Lohnsteuer in einem Satz nennen.

### K1-5: `bao_ermessen` verlangt Billigkeit und Zweckmäßigkeit je für sich
`ErmessenUndZurechnung20.lean`, `bao_ermessen`: `bao_ermessen true .nein .ja .ja = .nein`.
§ 20: „nach Billigkeit und Zweckmäßigkeit unter Berücksichtigung aller in Betracht kommenden Umstände“. Das ist eine Abwägung. VwGH 2002/14/0082 (24. 9. 2002, Stammrechtssatz 89/13/0249): „liegt eine Ermessensüberschreitung **keinesfalls darin, daß die Beh den Erwägungen der Zweckmäßigkeit gegenüber denen der Billigkeit den Vorrang einräumt**, doch müssen die Zweckmäßigkeitserwägungen mit dem Sinn des Gesetzes im Einklang stehen“; ebenso zur Interessenabwägung 91/14/0150 (7. 8. 1992).
Eine rechtmäßige, unbillige, aber zweckmäßige Entscheidung heißt im Modell rechtswidrig. Vorschlag: eine Wertung „Abwägung vertretbar“ oder `.offen`, wenn die beiden auseinanderfallen; Spannung oder Rechtsprechung dazu aufnehmen.

## K2: unehrlicher Typ, Umkehrschluss, Widerspruch

- **K2-1** `site/befunde.md:442`: nennt „§§ 9 und 9a“. § 9a kennt im Gesetz und in `bao_haftung9a` keinen Gleichbehandlungsnachweis. Der Satz „um wie viel weniger das Finanzamt (…) bekommen hätte“ ist außerdem verdreht: Nach dem Modell ist der Nachweis, um wie viel **mehr** es bekommen hätte. Verschulden fehlt. Vorschlag: „Ein Geschäftsführer, der schuldhaft nicht gezahlt hat, haftet für den ganzen Ausfall, außer er belegt, wie viel weniger zu zahlen gewesen wäre; bei Lohnsteuer hilft auch das nicht.“
- **K2-2** `HaftungUndNachfolge12.lean`, `bao_haftung16`: § 16 verlangt eine „**an der Körperschaft** wesentlich beteiligte Person“. Ob der Unternehmer eine Körperschaft ist, fragt die Funktion nicht; bei einer Personengesellschaft mit Anteil 26/100 sagt sie „haftet“. `kapital = 0` und `anteil > kapital` sind möglich.
- **K2-3** `HaftungUndNachfolge12.lean`, `bao_imZeitraum` (`@key p14/abs1/lita`, `litb`): keine Obergrenze. Ein Tag nach der Übereignung (auch 2030) gibt `true`. „abzuführen waren“ blickt zurück; 2003/15/0117 stellt auf einen „exakten Zeitpunkt“ ab. Vorschlag: Tag der Übereignung als Grenze (Grenztag offen oder begründet), Test.
- **K2-4** `Gemeinnuetzigkeit34.lean`, `bao_dachverband`, `bao_zuwendungUnschaedlich`: `some false` aus „dient (…), **wenn** alle“ (§ 40 Abs 2) und „verliert (…) **nicht dadurch**“ (§ 40a) liest sich als „dient nicht“ bzw. „schadet“. Das sagt der Text so nicht. `none` oder Doc „nicht durch diese Bestimmung“.
- **K2-5** Ebenda: `bao_beguenstigt` und `bao_gemeinnuetzig` sagen `.ja` aus notwendigen bzw. Teilvoraussetzungen; „begünstigt“ braucht auch §§ 39 bis 41. Umbenennen oder Doc deutlich.
- **K2-6** `bao_vergabeorganRichtig 0 0 = true` und damit `bao_vergabeZulaessig` mit leerem Organ zulässig; ebenso `qualifiziert > mitglieder`.
- **K2-7** `GesamtschuldUndHaftung6.lean`, Kopf: ordnet Ro 2022/15/0004 (Akzessorietät) `bao_inanspruchnahmeMoeglich` zu. Die Funktion prüft nur sachliche Haftung und offenen Betrag nach § 8, weder Entstehen noch Erlöschen, und sagt für rein persönliche Haftung `none`. `ErmessenUndZurechnung20.lean`, Kopf: ordnet 99/13/0060 (Billigkeit, Zweckmäßigkeit) `bao_massstab` zu; das ist die § 21-Funktion.

## K3: fehlende Prüfung

- **K3-1** `Gemeinnuetzigkeit34.lean`: Titel und Modultabelle sagen „§§ 34 bis 41a“. § 41 Abs 1 bis 5 ist nirgends gerechnet; `VerG/Statuten.lean` zitiert ihn nur in Richtlinien-Vergleichen. Die Angabe im Autorenbericht „§ 41 steht in `VerG/Statuten`“ trifft nicht zu. Der Kopf nennt zudem „§§ 41, 41a Abs 3“ als nächstes Paket; § 41a hat keine Absätze. Es fehlen Anzeigefrist ein Monat (Abs 3), sechs Monate mit Verlängerung (Abs 4), Rückwirkung (Abs 5, in Kraft 2024).
- **K3-2** `GesamtschuldUndHaftung6.lean`, `bao_haftung11`: ohne Stichtag. Frühere Fassung (`NOR12043782`): „Bei vorsätzlichen Finanzvergehen haften (…) Beteiligte, **wenn sie nicht selbst abgabepflichtig sind**, …“, ohne Landes- und Gemeindevorschriften. Für damals antwortet das Modell falsch; weder Kopf noch Nicht-modelliert erwähnen es. In-Kraft-Tag der neuen Fassung nachlesen.
- **K3-3** `WohnsitzUndSitz26.lean`: Zweitwohnsitzverordnung (BGBl. II Nr. 528/2003, zu § 1 EStG) fehlt ganz, auch unter „Nicht modelliert“. `bao_wohnsitz` und die Frage zur Wohnung brauchen den Hinweis, dass für die Einkommensteuer Ausnahmen gelten. (Verordnungstext nicht gelesen.)
- **K3-4** `WohnsitzUndSitz26.lean`, `bao_haftung27a`: § 323 Abs 83 Satz 2 („auf alle Fälle anzuwenden, in denen der Bescheid (…) noch nicht bekannt gegeben ist“) steht nur sinngemäß im Kopf, ist keine Eingabe.
- **K3-5** `bao_entstehung (.veranlagung j (some t))`: `t` außerhalb des Jahres `j` wird angenommen.

## K4: Text

- **K4-1** `frage_bao_werkseinrichtung`: „Ist er deshalb gemeinnützig?“ ist schief. Die Mitarbeiter kommen im Satz nicht vor (`.ja` für „engeres Band“ ist vorausgesetzt). VwGH Ra 2021/15/0061 spricht von „vorwiegend“; mildtätige Zwecke (§ 37) brauchen keine Allgemeinheit. Vorschlag: „Ist diese Einrichtung gemeinnützig?“
- **K4-2** `bao_erhebungTrotzVerstoss` gibt nur die Eingabe zurück; ebenso `bao_ertraegeGebietskoerperschaft`. Die Sätze dazu sind Definitionswiederholung.
- **K4-3** Rechtsprechung dünn: es fehlen VwGH 2000/15/0168 (K1-3), 89/13/0249 (K1-5), 96/14/0057 (Ermessenswidrig, wenn beim Primärschuldner ohne Schwierigkeiten einbringlich), VfGH E559/2014 (11. 6. 2015, Gleichbehandlung bei § 9, Gleichheitsverletzung), VfGH B287/78 (keine Bedenken gegen §§ 9, 80), VwGH 2003/15/0117 und 94/15/0025 (Zeitpunkt und Begriff der Übereignung, § 14). Von diesen nur die Rechtssätze gelesen.

## Fragen aus dem Auftrag, kurz

- 0: `stand/`: nichts verloren (nur `normen` erweitert), alle Dokumentnummern der Modulköpfe vorhanden. `stellen.py --streng`: 92/92 Absätze, 282/282 Sätze, 0 Fehler.
- 2: § 15 Frist von Hand: Kenntnis 4. 9. 2026, Ende 4. 12. (Freitag); Kenntnis 5. 9., 5. 12. Samstag, Ende 7. 12. Stimmt. Ein Bezug zu § 4 GrEStG ist nicht erkennbar (§ 15 nennt keine andere Norm).
- 3: Sechs Monate ab 1. 3. 2026: 31. 8. nein, 1. 9. offen, 2. 9. ja. Stimmt.
- 7: Stichtag § 22 (1./2. 1. 2019) stimmt mit § 323 Abs 57; § 9a (1. 1. 2013) mit Abs 33; § 39/40/40b neu (1. 1. 2024) mit Abs 80.
- 9: Alle acht Fragen haben Frage und Antwort, Anrede Sie, höchstens fünf Sätze. Beanstandet: K1-3, K1-4, K4-1. Modultabellen: keine Abweichung gefunden.
- CORRECTIONS: nicht nötig, kein veröffentlichtes Ergebnis geändert.

## Wortvergleich

| Funktion | Stelle | Ergebnis |
|---|---|---|
| `bao_wirkung`, `bao_vwgvg`, `bao_mahngebuehrNebengebuehr`, `bao_nebenanspruchEinnahme` | §§ 2, 2a, 3a | stimmt |
| `bao_entstehung`, `bao_restVeranlagung`, `bao_entstehungBeiFestsetzung`, `bao_todestag` | §§ 4, 5 | stimmt (K3-5) |
| `bao_gesamtschuld`, `bao_gesamtschuldDurchHaftung`, `bao_haftungNebenansprueche`, `bao_inanspruchnahmeMoeglich` | §§ 6 bis 8 | stimmt (K2-7 nur Zuordnung) |
| `bao_haftung9` | § 9 | Wortlaut stimmt; Lohnsteuer K1-3 |
| `bao_einflussPflicht`, `bao_haftung9a` | § 9a | stimmt |
| `bao_haftung11` | § 11 | heutiger Wortlaut stimmt; K3-2 |
| `bao_haftung12`, `bao_haftung13` | §§ 12, 13 | stimmt |
| `bao_imZeitraum`, `bao_haftung14` | § 14 | Betrag und Ausnahmen stimmen; Zeitraum K2-3 |
| `bao_anzeigefristEnde`, `bao_haftung15` | § 15 | stimmt |
| `bao_wesentlichBeteiligt`, `bao_haftung16` | § 16 | Viertel stimmt; „Körperschaft“ fehlt K2-2 |
| `bao_sachhaftung17`, `bao_uebergang19`, `bao_umfang19` | §§ 17, 19 | stimmt |
| `bao_ermessen` | § 20 | Abweichung K1-5 |
| `bao_massstab`, `bao_missbrauch*`, `bao_abgabeNachMissbrauch` | §§ 21, 22 | stimmt |
| §§ 23, 24 (sieben Funktionen) | §§ 23, 24 | stimmt (K4-2) |
| `bao_wohnsitz`, `bao_gewoehnlicherAufenthalt`, `bao_pflichtBeginn`, `bao_absehenZulaessig`, `bao_auslandsbeamtenFiktion`, `bao_sitz` | §§ 26, 27 | stimmt (K3-3) |
| `bao_rechtsgebilde27a`, `bao_haftung27a` | § 27a | stimmt (K3-4) |
| `bao_gewerbebetrieb` | § 28 | stimmt; Zusatz nach Ra 2019/13/0124 ist gekennzeichnet |
| `bao_betriebsstaette`, `bao_bahnOderBergbau`, `bao_versorger`, `bao_vermoegensverwaltung`, `bao_geschaeftsbetrieb` | §§ 29 bis 32 | stimmt |
| `bao_beguenstigt`, `bao_nachweisPflicht`, `bao_erfasst34`, §§ 35 bis 38 | §§ 34 bis 38 | stimmt (K2-5) |
| `bao_ausschliesslich`, `bao_ausstattungUnschaedlich`, `bao_leitungUnschaedlich`, `bao_unmittelbar`, `bao_kooperation` | §§ 39, 40 | stimmt |
| `bao_dachverband` | § 40 Abs 2 | K2-4 |
| `bao_zuwendungUnschaedlich` | § 40a | heute stimmig; K1-1, K2-4 |
| `bao_stipendiumUnschaedlich`, `bao_vergabeorganRichtig`, `bao_vergabeZulaessig` | § 40b | K1-2, K2-6 |
| `bao_anzeigeAdressat` | § 41a | stimmt |

## Prüfläufe

`hinweise.py --nur-fehler`: 0 Fehler. `zitate.py --offline` (geänderte Lean-Dateien): OK, Dokumente ohne zwischengespeicherten Text nicht geprüft. `check_sources.sh --ohne-tests`: OK. `zitate_gate.py`, `kernlogik.py`: keine neuen Verstöße in der gesehenen Ausgabe. Doppelte Satznamen: keine gemeldet. Nichts gebaut.

## Nicht geprüft

- Die zitierten Entscheidungen der Modulköpfe nicht einzeln im Volltext (nur Wortlaut über das Werkzeug; Einordnung am Wortlaut im Kopf). Auftragspunkt C ist damit nur zum Teil erfüllt.
- „Nichts gefunden“-Vermerke (§§ 9a, 15) nur mit einer Nachsuche zu § 9a (kein BAO-Treffer zum Inhalt); § 15 nicht nachgesucht.
- OLG, BFG, EuGH nicht gesucht; VfGH und OGH nur mit wenigen Abfragen.
- Übersichtsseiten in `site/` (Abgaben, Vereine) und Widersprüche zu `UStG`, `KStG`, Stiftungsrecht nicht systematisch verglichen.
- Vorfassungen von §§ 15, 16, 27a, 41 nicht gelesen.
- Lean nicht gebaut; Beispielsätze nicht maschinell nachgeprüft.

## Erledigung

Stand: 26. 12. 2026. Jeder Befund wurde am Normtext geprüft; alle tragen.

| Befund | Erledigung |
|---|---|
| K1-1 | `bao_zuwendungUnschaedlich` hat zwei Fassungen (Grenze 15. 8. 2018): vorher nur dieselben Zwecke, ohne § 4c, ohne Obergrenze; Grenztest `bao_zuwendung_grenztag`. |
| K1-2 | `bao_stipendium40b` mit drei Fassungen: gemeinnützige Betätigung, eigener Zweck und Vergabeentscheidung; vor August 2018 nur durch Übertragung, außer im offenen Verfahren (§ 323 Abs 60, samt Satzungsänderung vor dem 30. 6. 2019; ohne Kenntnis `offen`). |
| K1-3 | Neue Eingabe `abgabe`: bei der Lohnsteuer bleibt es beim ganzen Ausfall; bei der Kapitalertragsteuer mit Nachweis `offen` (der gelesene Rechtssatz nennt nur die Abfuhrpflicht); sonst Gleichbehandlung. Frage und Befund angepasst. |
| K1-4 | Frage auf Umsatzsteuer und die Haftung wegen der Übernahme eingeschränkt, Lohnsteuer in einem Satz. |
| K1-5 | Eine Wertung für die Abwägung; VwGH 89/13/0249 im Kopf. |
| K2-1 | Befund neu gefasst, ohne § 9a. |
| K2-2 | `bao_haftung16` verlangt die Körperschaft, fängt unmögliche Kapitalangaben ab und hat einen eigenen Ausgang. |
| K2-3 | `bao_imZeitraum` endet mit der Übereignung; der Tag selbst ist `offen`. |
| K2-4 | §§ 40a, 40b: Ausgang `nichtNachDieserBestimmung`; `bao_dachverband` gibt `none` statt `some false`. |
| K2-5 | Umbenannt in `bao_grundvoraussetzung34` und `bao_zweckGemeinnuetzig`. |
| K2-6 | `bao_vergabeorganRichtig` gibt für ein leeres Organ oder zu viele Qualifizierte `none`. |
| K2-7 | Zuordnungen der Rechtssätze berichtigt. |
| K3-1 | Neues Modul `BAO/Satzung41` (Abs 1 bis 5, Fassung vor und ab 2024); Verweis in `VerG/Statuten`, dort keine Ergebnisse geändert. |
| K3-2 | § 11 mit früherer Fassung bis 25. 3. 2009; liegen Tat und Urteil auf verschiedenen Seiten und gehen die Fassungen auseinander, `offen`. |
| K3-3 | `bao_zweitwohnsitz` nach BGBl. II Nr. 528/2003 (höchstens 70 Tage: kein Wohnsitz), mit `stand/`-Datei; die Frage zur Wohnung nennt die Partner-Ausnahme. |
| K3-4 | `bao_haftung27a` mit dem Tag der Bekanntgabe des Bescheids. |
| K3-5 | Ein Erlöschen außerhalb des Veranlagungsjahres gibt `none`. |
| K4-1 | Frage auf die Einrichtung bezogen. |
| K4-2 | `bao_erhebungTrotzVerstoss` und `bao_ertraegeGebietskoerperschaft` gestrichen, als nicht modelliert vermerkt. |
| K4-3 | Die im Bericht genannten Entscheidungen gelesen (Rechtssätze) und aufgenommen. |

Mutation (`-j 1`, geänderte und neue Definitionen): nach Ergänzung der Tests überleben nur Mutanten ohne
Verhaltensänderung (vertauschte Argumente von `Wertung.und` und `bao_beide`, Monat 0 statt 1 in Stichtagen).

Offen:
* Die schon vorher zitierten Rechtssätze der Modulköpfe wurden in dieser Runde nicht erneut am Text verglichen; im
  Zwischenspeicher fehlen sie, `zitate.py --offline` prüft die Dateien deshalb nicht.
* Nachsuchen: nur Rechtssätze und Trefferlisten; keine VwGH-Volltextsuche, zu §§ 34 bis 36, 38 bis 40a keine neue
  Abfrage; §§ 15, 16 und 27a nicht in früheren Fassungen gelesen.
* Die Grenze von 70 RIS-Abrufen wurde überschritten (grob 100 HTTP-Abrufe).
* Kein Vollbau und kein Gate.


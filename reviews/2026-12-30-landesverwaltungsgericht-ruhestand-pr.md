# Review: Landesverwaltungsrichter, Ruhestand und Ende des Amtes (Kärnten, Niederösterreich, Steiermark, Tirol)

Blindrechnung (erst Gesetzestext, dann Modell): Kärnten, Niederösterreich (15. 6. und 1. 1. 1960, Listendelikt) und Steiermark gleich; abweichend bei der bedingten Strafe von acht Monaten (Befund 3) und in Tirol (Befunde 1 und 2).

## Befunde

### 1 (Klasse 1): Tirol, Übergangsbestimmung zur Altersteilzeit fehlt
`TirLVwG/Ruhestand.lean`, `ruhestandTirol`, `ruhestandTirolAm`; `Fragen.frage_tir_ende`.
Art II Abs 2 LGBl Nr 22/2023 (die Novelle, die den heutigen § 31 schuf; Volltext LGBLA_TI_20230324_22): „Landesverwaltungsrichter, denen vor dem Inkrafttreten dieses Gesetzes eine Altersteilzeit gewährt wurde, treten mit dem in der Erklärung nach § 3f Abs. 2 des Landesbeamtengesetzes 1998 genannten Zeitpunkt in den Ruhestand.“
Eingabe: geboren 15. 3. 1958, Altersteilzeit vor dem 25. 3. 2023 gewährt, erklärter Zeitpunkt später. Modell und Antwort: 31. März 2023. Gesetz: der erklärte Zeitpunkt. Dasselbe trifft jeden späteren Jahrgang mit solcher Altersteilzeit.
Behebung: Eingabe `altersteilzeit` (ohne Voreinstellung) mit dem erklärten Zeitpunkt oder `none`; Art II in Kopf und Quellen, Antwort mit Vorbehalt. Im Prüfblatt ist „§§ 33–36 ohne Wirkung“ entsprechend zu berichtigen: Das Übergangsrecht steht in der Novelle, nicht im Stammgesetz.

### 2 (Klasse 1): Tirol, „28. Februar 2023“ kann nicht das Ende sein
`Fragen.frage_tir_ende_offen`; Kopf `TirLVwG`, Befund „Geburt am 1. eines Monats“.
§ 31 in der heutigen Fassung gilt erst ab 25. März 2023 (Art II Abs 1 LGBl Nr 22/2023). Davor galt: Ruhestand „mit dem Ablauf des Jahres, in dem sie das 65. Lebensjahr vollendet haben“ (LTI40034525).
Eingabe: geboren 1. 3. 1958. Antwort: „mit dem Vortag gerechnet der 28. Februar 2023“. An diesem Tag galt die Monatsregel nicht; die Person war nach altem Recht bis 31. 12. 2023 im Amt. Offen ist also nicht Februar oder März 2023 in dieser Form; welches Ende ab dem 25. März für schon verstrichene Monate gilt, sagt der gelesene Text nicht.
Behebung: Antwort und Befund neu fassen (31. März 2023 nach der Geburtstags-Lesart; nach der Vortag-Lesart nicht geregelt). Auch für Geburten im Jänner und Februar 1958 sagt der Kopf, dass die alte Fassung sie 2023 noch nicht in den Ruhestand treten ließ. Die alte Fassung ist jetzt gelesen; „nicht gelesen“ in Kopf und PR-Text nachführen.

### 3 (Klasse 2): Niederösterreich, „offen“, wo der Wortlaut „nein“ sagt
`endetDurchVerurteilung`, `bedingt_sechs_monate_offen`, `frage_noe_verurteilung_offen`.
§ 5 Abs 2 Z 4 NÖ LVwGG verlangt, dass „die nicht bedingt nachgesehene Freiheitsstrafe sechs Monate übersteigt“ (oder die Strafe ein Jahr). Der Schlussteil betrifft die bedingt nachgesehene „Rechtsfolge der Verurteilung“ (§ 44 Abs 2 StGB), nicht die bedingt nachgesehene Strafe; er ändert keine Schwelle.
Eingabe: Vorsatz, kein Listendelikt, acht Monate ganz bedingt. Modell: `offen`. Gesetz: das Amt endet nicht.
Behebung: `.nein`; Feld `bedingtUeberSechsMonate` und den Satz streichen oder einen Satz „bedingte Strafe bis ein Jahr: nein“ setzen; Lesart im Kopf streichen.

### 4 (Klasse 2): Niederösterreich, Bedingungen des „Ja“ fehlen in Frage und Antwort
`frage_noe_verurteilung_liste`.
Z 3: „mit rechtskräftiger Verurteilung durch ein inländisches Gericht“. Eingabe: nicht rechtskräftiges Urteil oder ausländisches Gericht wegen § 201 StGB. Die Antwort sagt „Ja“, das Amt endet aber nicht. Behebung: „rechtskräftig von einem österreichischen Gericht“ in Frage und Antwort.

### 5 (Klasse 2): Niederösterreich, Wirksamkeit nach § 27 Abs 2
`ruhestandWirksam`; `frage_noe_ende_juni`.
§ 27 Abs 2: „kann erst mit dem Zeitpunkt einer Amtsenthebung gemäß § 5 Abs. 3 Z 2 wirksam werden.“ Er nennt Pensionierung, Versetzung in den Ruhestand und Ausscheidung, nicht den Übertritt von Gesetzes wegen (§ 5 Abs 2 Z 1 nennt „Pensionierung bzw. Übertritt“). Ob die Altersgrenze eine Enthebung braucht, ist offen; die Antwort sagt sicher, die Wirksamkeit hänge davon ab. Außerdem liefert `ruhestandWirksam` bei einer Enthebung vor dem Jahresende (vorzeitige Pensionierung, Z 2) das spätere Jahresende: geboren 15. 6. 1960, Enthebung 30. 6. 2025, Ergebnis 31. 12. 2025, obwohl das Amt mit der Enthebung endet (§ 5 Abs 2 Z 2). Behebung: Funktion auf die Altersgrenze beschränken und bei früherer Enthebung `none`; Antwort als „kann … abhängen“.

### 6 (Klasse 3): Steiermark, Angabe zur Novelle 2026 falsch
Kopf `StmkLVwG`: „die Änderung seit 2026 betrifft nach dem Index nur die Anmerkung“. § 44a Abs 7: LGBl Nr 53/2026 änderte § 34 Abs 2 Z 3 (ab 13. Juni 2026). Z 6 ist gleich geblieben; Satz so fassen.

### 7 (Klasse 3): Prosa
`frage_tir_ende_offen` verweist auf „Lesart im Modul“: die Antwort soll vom Gesetz sprechen. Kopf `NOeLVwG`: „Eine Stichtagsfunktion ist deshalb nicht nötig“, es gibt aber `ruhestandEndeAm`; das Gesetz trat nach § 43 Abs 1 am 1. Jänner 2014 in Kraft, die Funktion sagt für 2014 `none`.

## Geprüft ohne Befund

Zitate (`tools/zitate.py`: OK). Prüfblatt: Steiermark §§ 40–45 (Befund 6), Tirol §§ 33–36 (Befund 1), Kärnten § 30 (Inkrafttreten 1. 1. 2014, keine Altersregel). Rechtsprechung wiederholt: „Landesverwaltungsrichter Altersgrenze Tirol“, VwGH und LVwG, je 0 Treffer in den Rechtssätzen.

## Erledigung (30. Dezember 2026)

| Befund | Ergebnis |
|---|---|
| 1 Altersteilzeit Tirol | behoben: Eingabe `altersteilzeit` mit dem erklärten Zeitpunkt, Satz `tir_altersteilzeit_geht_vor`; Art II Abs 2 im Kopf zitiert (Text LGBLA_TI_20230324_22 nachgelesen) |
| 2 28. Februar 2023 | behoben: Antwort, Befund und Geltungsbeginn neu gefasst |
| 3 bedingte Strafe | behoben: `nein`, Feld und Lesart gestrichen, Satz `bedingte_strafe_bis_ein_jahr_nein` |
| 4 Rechtskraft, inländisches Gericht | in der Frage ergänzt |
| 5 § 27 Abs 2 | `ruhestandWirksam` gibt bei früherer Enthebung `none`; Antwort und Lesart abgeschwächt |
| 6, 7 Prosa | behoben |

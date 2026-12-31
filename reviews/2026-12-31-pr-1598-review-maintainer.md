# Review PR #1598 (Landesrecht-Sammelpaket), 31. Dezember 2026

Inoffiziell, keine Rechtsauskunft. Nur gelesen, nichts gebaut.

| Klasse | Zahl |
| --- | --- |
| K1 falsches Rechtsergebnis | 1 |
| K2 unehrlicher Typ, Umkehrschluss, Widerspruch | 2 |
| K3 fehlende Prüfung oder Regel | 7 |
| K4 Text | 5 |

**Vor dem Merge beheben:** K1-1, K2-1, K2-2, K3-1, K3-2, K3-3, K3-4, K4-1.

## K1

**K1-1: Die Höchstfrist des § 7 Abs 5 NÖ VergNG fehlt.** `site/beitraege/fristen/NoeVergNG.md:3`, `AustrianLawLean/Fragen/VergabeNachpruefung.lean:32`.
Norm: „binnen sechs Wochen ab dem Zeitpunkt …, in dem der Antragsteller vom Zuschlag bzw. vom Widerruf Kenntnis erlangt hat oder Kenntnis erlangen hätte können, längstens jedoch innerhalb eines Zeitraumes von sechs Monaten, nachdem der Zuschlag erteilt oder das Vergabeverfahren widerrufen wurde.“
Zeile und Antwort nennen nur „6 Wochen ab Kenntnis“. Wer fünfeinhalb Monate nach dem Zuschlag davon erfährt, glaubt, noch sechs Wochen zu haben.
Vorschlag: „6 Wochen ab Kenntnis, längstens 6 Monate ab Zuschlag oder Widerruf (Zeiten vor VfGH oder VwGH zählen nicht)“. In der Antwort auch den Widerruf nennen. Prüfsumme nachziehen.

## K2

**K2-1: „Ja“ für 14 Anmeldungen ohne den Haken der Bewilligung.** `AustrianLawLean/OOePflichtschulorgG/Fragen.lean:24`.
§ 37 Abs 3 Oö. POG: „Die Bewilligung ist zu erteilen, wenn 1. die erforderlichen Anmeldungen nach Abs. 1 vorliegen …“ (15, bei sonstigem Nichtzustandekommen 12).
Die Antwort sagt „Ja, nach § 3a Abs 5, mit Bewilligung und Personal“. Ohne die Zwölfer-Alternative gibt es bei 14 keinen Anspruch auf eine neue Bewilligung. Die Lesart „frühere Bewilligung“ steht nur im Modulkopf.
Vorschlag: „Ja, wenn die Schule schon als ganztägige Schule bewilligt ist …“.

**K2-2: Befund zur Kärntner Verzinsung ohne jede Bedingung.** `site/beitraege/befunde/APneu.md` („Kärntner Förderungsgesetze“).
§ 9 Abs 1 K-WFG: Der Fonds hat sich vorzubehalten, dass rückzuerstatten und „vom Tag der Auszahlung … zu verzinsen“ ist, „wenn“ lit a bis c.
„Eine Rückforderung wird mit vier Prozentpunkten … verzinst“ gilt nach dem Gesetz nur bei vereinbartem Vorbehalt und in diesen Fällen, und nur für Förderungen nach dem K-WFG.
Vorschlag: „Förderungen des Kärntner Wirtschaftsförderungsfonds sind ab Auszahlung zu verzinsen, wenn … (vorbehaltene Rückforderung, etwa bei widmungswidriger Verwendung).“

## K3

**K3-1: Keine Stellen-Tags.** Der gesamte Diff enthält weder `@key` noch `@nicht-modelliert`. `tools/stellen.py --streng` meldet deshalb „keine Module mit Stellen-Tags (Opt-in)“, die verlangten 0 Warnungen sind nicht geprüft. PAKET.md § 2 verlangt für jeden Satz einen Tag.

**K3-2: NÖ Vergabe-Pauschalgebührenverordnung fehlt** (Gesetzesnummer 20001206, `LNO40036999`). `AustrianLawLean/NoeVergNG/Fristen.lean:112` sagt nur „Eingabe“.
§ 1 Abs 1 setzt 200 bis 5.000 Euro fest (zum Beispiel Direktvergaben 200, sonstige Liefer- und Dienstleistungen Unterschwelle 800, Bau Unterschwelle 2.500), Abs 2: 50 % für den Teilnahmeantrag. § 2 Abs 1: „gleichzeitig mit der Einbringung“. § 11 Abs 2 Z 3 NÖ VergNG: Feststellungsantrag unzulässig, „wenn trotz Aufforderung zur Verbesserung die Pauschalgebühr … nicht ordnungsgemäß entrichtet wurde“.
Vorschlag: Gebührensätze als Funktion (mit § 21 Abs 3 bis 5), Zeile in den Beträgen, Gebühr in der Frage.

**K3-3: Stmk, hochwertige Datensätze.** `AustrianLawLean/StmkDWG/Entgelt.lean:84` und `:52`.
§ 12a Abs 2 StDWG: „Die nach Abs. 1 bestimmten hochwertigen Datensätze müssen 1. vorbehaltlich des Abs. 3 kostenlos verfügbar sein“.
Genannt ist nur die Befreiung des Abs 3, nicht die Regel. `einnahmenObergrenze` lässt für solche Datensätze ein Entgelt mit Gewinnspanne zu.
Vorschlag: Voraussetzung „kein hochwertiger Datensatz“ (Eingabe) oder wenigstens Kopf und „Nicht modelliert“; Verordnung nach Abs 1 und Durchführungsrechtsakt nennen.

**K3-4: Alltagszeilen fehlen.**
* § 12 Abs 2 StDWG: „binnen zwei Wochen nach Zugang der ablehnenden Mitteilung oder des endgültigen Vertragsangebots“ (Fristen; auch `tools/vorpruefung.py` weist auf das Modul hin).
* § 8 Abs 2 NÖ VergNG: betroffene Unternehmer, etwa der vorgesehene Zuschlagsempfänger, „verlieren ihre Parteistellung, wenn sie nicht binnen zehn Tagen“ begründete Einwendungen erheben (Fristen; bisher nur „Nicht modelliert“).
* Pauschalgebühr nach K3-2 (Beträge).

**K3-5: Eigener Wochenpuffer statt Fristenbaustein.** `AustrianLawLean/BgldLDHG/Kommissionen.lean:161`. `bindungAnVorschlag` gibt sieben Tage lang `offen`, auch wenn das Ende ein Werktag ist (15. Mai 2029 ist ein Dienstag, ein Vorschlag am 16. ist `offen`). `Grundlagen/Fristende` rechnet das. Die Richtung ist vorsichtig.

**K3-6: Unmögliche Eingaben.** `lfBeschluss 0 0 true` (`WrLDHG/Kommissionen.lean:213`), `dkGleichstand 0 0 true` (`:221`) und `beschlussBgld 0 0 true` (`BgldLDHG/Kommissionen.lean:239`) ergeben `ja`: Beschluss ohne Stimme. Vorschlag: `offen`, wenn die Seite des Vorsitzes keine Stimme hat.

**K3-7: Oö. POG, Antwort ab 2011 trotz offener Vorfrage.** `OOePflichtschulorgG/Tagesbetreuung.lean:44`: Ob 15, 12, 10, 8 schon am 1. September 2011 galten, ist laut Kopf „offen, bis die Änderungsnorm gelesen ist“; die Funktionen antworten trotzdem. LGBl. Nr. 60/2012 lesen.

## K4

**K4-1:** `site/beitraege/befunde/APneu.md`: Die neuen Punkte reden über das Modell („Die Modelle zeigen“, „Das Modell zeigt“, „dort steht `offen`, nie `nein`“, „rechnet das Modell nicht nach“, „das Modell gibt dort kein Datum“). Laut PAKET.md sagt ein Befund etwas über das Recht, in zwei bis drei Sätzen.

**K4-2:** `StmkDWG/Verfahren.lean:98` (Docstring) und Kopf nennen als Beginn nur die ablehnende Mitteilung; es fehlt „oder des endgültigen Vertragsangebots“.

**K4-3:** `Fragen/LehrerDiensthoheit.lean:31`: „die Nominierung meiner Vertreterin“ lässt offen, wer fragt (Zentralausschuss, Lehrperson).

**K4-4: Zu viele und zu ähnliche Fragen.** Behalten: NÖ Vergabe (alle drei), Kärnten Alm und Zustimmung 800.000, Stmk (alle drei), Oö. Ganztagsschule. Streichen: `frage_ktn_kein_geburtstag`, eine der zwei Fragen „am Ersten geboren“ (Stmk oder Tirol), `frage_noe_verurteilung_liste`, `frage_bgld_reihenfolge`, `frage_ktn_vizepraesident`, `frage_alm_eignung_offen` (mit `frage_alm_zu_klein` zusammenlegen). Alltagsnutzen fehlt bei Stmk: „Kostet die Weiterverwendung etwas?“ (grundsätzlich unentgeltlich, Grenzkosten möglich, § 6 Abs 1). Ganztagsschule besser auch aus Elternsicht.

**K4-5:** `KrntLWG/Alm.lean:24` Satzbau („zählt nicht … und werden nicht“). `Fragen/StatistikDaten1.lean` trägt den Namen eines Arbeitsbündels statt des Themas (Weiterverwendung Steiermark).

## Mutmaßlicher Verweisfehler Wien § 17 Abs 2 Z 4

Am Wortlaut richtig. Z 4 nennt „§ 13 Abs. 1 Z 2 und 5 sowie § 13 Abs. 3 Z 2“; § 13 Abs 1 (`LWI40013067`, ebenso die Fassung zum 1. Juni 2018, `LWI40010163`) hat keine Ziffern. Die Gruppen stehen in Abs 2 (Z 2 Neue Mittelschulen, Z 5 Volksschulen), passend zu Abs 3 Z 2 (Lehrpersonen an Berufsschulen).
Vorschlag: `site/fehler/wr-ldhg-17-abs-2-z-4-verweis-13-abs-1.md`, Art „Verweis auf das falsche Ziel“, `modul: AustrianLawLean/WrLDHG/Kommissionen.lean`, kurz: „Die Regel zur Verhinderung verweist auf Ziffern in § 13 Abs 1; dieser Absatz hat keine. Gemeint ist vermutlich Abs 2.“ Vor „seit wann“ die Landesgesetzblätter lesen (A 4.8a).

## Wortvergleich (eigener)

| Funktion | Stelle | Ergebnis |
| --- | --- | --- |
| `antragsEnde` | NÖ § 12 Abs 1 | stimmt (10/15 Tage, Beginn als Eingabe) |
| `feststellungsEnde` | § 12 Abs 5 | stimmt |
| `abs7Ende`, `abs7Rechtzeitig` | § 17 Abs 7 | stimmt mit ausgewiesener Lesart |
| `entscheidungGewahrt` | § 19 Abs 2 bis 4 | stimmt, Lesarten ausgewiesen |
| `mutwillenstrafeImRahmen` | § 20 | stimmt (1 %, 20.000 Euro, ≤) |
| `gebuehrenersatzGewahrt` | § 21 Abs 10 | stimmt |
| `verzinsung`, `verzinsungAusgeloest` | K-WFG § 9 Abs 1 bis 3 | stimmt; Basiszinssatz Eingabe |
| `zustimmungErforderlich` | § 35 Abs 3 | stimmt („überschreiten“ strikt) |
| `almNach` | K-LWG § 6b Abs 3 | stimmt („oder“, „zumindest“) |
| `ruhestandEnde` (Ktn) | § 21 Abs 5 | stimmt |
| NÖ `ruhestandEnde`, `endetDurchVerurteilung` | § 5 Abs 2 | stimmt; Geburt 1. 1. `none` |
| Stmk, Tirol Ruhestand | § 34 Abs 2 Z 6, § 31 | stimmt; Geburt am Ersten `none` |
| Bgld Gehalt, Zulagen | § 24, § 37a | Tabelle, Grenzen, Beträge stimmen |
| Ktn Gehalt, Vorrückung | § 24, K-DRG § 143 Abs 2 | Tabelle und Termine stimmen |
| `nominierungRechtzeitig`, `ersatzFristWertung`, `lfBeschluss` | Wien § 14, § 17 Abs 4, § 8 Abs 4 | stimmt bis auf K3-6 |
| Bgld Kommissionen | § 6a, § 16 Abs 4 bis 8 | stimmt bis auf K3-5, K3-6 |
| `pflichtBeginn`, `abs5Befugt`, `einstellenPflicht` | Oö. § 3a Abs 4 bis 6 | stimmt (15/12/10/8), siehe K2-1, K3-7 |
| `bearbeitungsfrist`, `eingabeRechtzeitig` | StDWG §§ 9, 10, 12 | stimmt |
| `gewinnspanneZulaessig`, `einnahmenObergrenze`, Ausschließlichkeit | §§ 3 Z 10, 6 Abs 3, 8, 16a | stimmt bis auf K3-3 |

## Stichprobe behobener Punkte

Im Code vorhanden: COVID-Grenze 30. April in `feststellungsEnde` und `abs7Ende`; `sonst` in `abs7Rechtzeitig` gibt `offen`; `zulage2028` rundet zweimal; Einberufung unter acht Tagen `nein`; `frage_einstellen_neun` auf Start mit 15 eingegrenzt; Stmk-Ruhestand ordnet LGBl. 53/2026 der Z 3 zu. Nebenbei: Die Erledigung zu StDWG Nr 3 sagt, `einnahmenObergrenze` prüfe den Satz der Spanne nicht; der Code deckelt ihn weiterhin mit (rechtlich richtig, Text ungenau).

## Werkzeuge

`stellen.py`: 0 Fehler (217 Warnungen, Bestand nicht verglichen). `hinweise.py`: 0. `zitate.py --offline`: OK, 14 Dokumente ohne Text im Zwischenspeicher. `kernlogik.py`: 0 harte Verstöße. `test_uebersicht_beitraege.py`: OK. `vorpruefung.py`: 3 Hinweise (Bgld und Wien betreffen Behördenfristen, Stmk siehe K3-4). Doppelte Sätze: keine in den neuen Modulen gefunden.

## Nicht geprüft

Lean-Bau, Mutation, Gate. Zitierte Entscheidungen (keine Dokumente abgerufen). COVID-Gesetze. Landesgesetzblätter (Oö. 60/2012, Tirol 22/2023, Kärnten 51/2025, Stmk 103/2026). Fassungen ab 1. Jänner 2027 nur stichprobenweise (NÖ §§ 12, 17, Oö. § 3a, K-LVwG § 24, StDWG § 10, Bgld LVwG § 24: dieselben Dokumente). LDG 1984 und Durchführungsrechtsakt zu hochwertigen Datensätzen.

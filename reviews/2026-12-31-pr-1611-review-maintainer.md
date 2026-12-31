# Review PR 1611: Grundversorgung (Wien, Steiermark, Salzburg), VermG-Fristen, BiDokG-Löschfristen

Unabhängige Lesung, inoffiziell, keine Rechtsauskunft. Nichts gebaut.

**Zahl je Klasse:** K1: 0 · K2: 3 · K3: 7 · K4: 4

**Vor dem Merge:** K3-1, K3-2, K3-3, K2-1, K2-2, K2-3. K3-4 und K3-5 mindestens als Vermerk im Modulkopf.

## K2

**K2-1 Unmöglicher Sachverhalt mit sicherer Antwort.** `AustrianLawLean/Fragen/Grundversorgung2.lean`, `frage_wien_asyl_27_februar` und `…_28_februar`: „Sie haben am 31. Oktober 2026 in Österreich Asyl nach dem Asylgesetz 1997 bekommen (Annahme)“. § 73 Abs 2 AsylG 2005: „Das … Asylgesetz 1997 … tritt mit Ausnahme des § 42 Abs. 1 mit Ablauf des 31. Dezember 2005 außer Kraft.“ Eine Gewährung 2026 nach dem AsylG 1997 gibt es praktisch nicht (allenfalls in Altverfahren nach § 75 Abs 1). Wer die Frage liest, hält „Ja“ für die Antwort auf sein Asyl von 2026; dafür gibt das Modell `offen`.
Vorschlag: Die erste Frage auf den heutigen Fall umstellen („Ob eine Zuerkennung nach heutigem Recht darunter fällt, sagt das Gesetz nicht“, `offen`), die zweite streichen.

**K2-2 `einschraenkungWirksam`** (`WrGrvG/Gesetz.lean`). § 3 Abs 3: „Einem Fremden, der die Aufrechterhaltung der Ordnung … fortgesetzt und nachhaltig gefährdet, kann die Grundversorgung … eingeschränkt oder eingestellt werden.“
- `einschraenkungWirksam false nein = offen`: Fehlt der Grund, ist die Einschränkung ausgeschlossen, mit oder ohne Bescheid (PAKET: fehlende Voraussetzung ist nicht offen).
- `einschraenkungWirksam true nein = nein` unter dem Namen „wirksam“: Ein erlassener, rechtswidriger Bescheid wirkt bis zur Aufhebung.
Vorschlag: nach Zulässigkeit benennen; `grund = nein` ergibt `nein`; `kann` als Befugnis ausweisen (bei `ja` höchstens „zulässig“).

**K2-3 `Gruppe.ohneAufenthalt`** (`WrGrvG/Gesetz.lean`). § 1 Abs 3 Z 4: „Fremde ohne Aufenthaltsrecht, die aus rechtlichen oder tatsächlichen Gründen nicht abschiebbar sind“. Die erste Voraussetzung steckt nur im Konstruktornamen; bei Z 2 wurde sie nach dem ersten Review zur Eingabe. Vorschlag: `ohneAufenthaltsrecht : Bool` auch hier.

## K3

**K3-1 Die fünf Fragen in `Fragen/StatistikRegisterBund.lean` erscheinen nicht auf der Webseite.** Sie stehen als `--`-Zeilenkommentare mit „Frage:“. `site/build.py` (um Zeile 1925) nimmt nur Docstrings mit „**Frage:**“ und „**Antwort:**“; auch `tools/vorpruefung.py` übersieht sie (daher „0 Hinweise“). Vorschlag: auf `/-- **Frage:** … **Antwort:** … -/` umstellen und dabei die Punkte unter K4-1 beachten.

**K3-2 Stellen-Tags.**
- `WrGrvG`, `StmkGrvGDVO` und `SbgFluechtUnterkG` haben **kein einziges** `@key` oder `@nicht-modelliert` (PAKET § 2: jede Stelle). Damit prüft `stellen.py` sie gar nicht. Gesetzesnummer `20000258` ist mehrfach vergeben (K-WZG, Oö. ArchivG): Wiener Schlüssel brauchen die Dokumentnummer (`20000258/p1@LWI40004836/…`).
- `tools/stellen.py --streng` über die beiden getaggten Module: **15 Fehler**. VermG: § 29 Abs 1 Satz 1, Z 1, Z 2; § 37 Abs 1 Satz 1, Z 1, Z 3 bis 6; § 39 Abs 3 Satz 1. BiDokG: § 4 Abs 7 Z 1, Z 2, Schlussteil Satz 1 bis 3. Gerade die gerechneten Zahlen (zwei und 60 Jahre) hängen nicht an ihren Stellen.
- Die Gesamtprüfung meldet 0 Fehler, sobald die RIS-Texte im Zwischenspeicher liegen (vorher 60).

**K3-3 BiDokG: keine Antwort vor dem 1. September 2025, obwohl der Text gleich war.** `BiDokG/Loeschfristen.lean`, `fassungsDatum`. § 4 Abs 7 und 8 sind in den Fassungen zum 1. 1. 2023 (`NOR40230940`) und zum 1. 1. 2025 (`NOR40264679`) in den gelesenen Sätzen wortgleich („… spätestens zwei Jahre nach dem Abgang …“, „… 60 Jahre …“, „… 20 Jahre …“). Damit bekommt heute fast niemand eine Frist: Wer im Juni 2024 abgegangen ist (Löschung bis Juni 2026), erhält `none`, und die Übersichtszeile sagt „Abgang ab 1. September 2025“. Vorschlag: Vorfassungen ab 2021 vergleichen und die Weiche entsprechend vorziehen; § 10 Abs 11 ebenso.

**K3-4 Wien: Vertriebene und EU-Asylrecht fehlen.**
- Ukraine-Vertriebene kommen nirgends vor (Verordnung nach § 62 AsylG 2005, zuletzt geändert mit BGBl II 304/2026). Z 3 nennt nur „eine Verordnung gemäß § 29 Fremdengesetz 1997“, § 6 friert auf den 1. 5. 2004 ein. Der Docstring von `aufenthaltsrecht` nennt nur subsidiär Schutzberechtigte. Die Grundversorgungsvereinbarung nennt Vertriebene ausdrücklich. Vorschlag: Spannung im Kopf, Eingabe `offen`.
- Seit 12. 6. 2026 gelten die Aufnahmerichtlinie (EU) 2024/1346 und die Statusverordnung (EU) 2024/1347. Der zitierte Rechtssatz Ra 2024/17/0141 erging zur alten Aufnahme-RL. Für Einschränkung und Entzug enthält die neue Richtlinie eigene Vorgaben, die weder gerechnet noch erwähnt sind (Wortlaut hier nicht geprüft). Das Steiermärkische Gesetz auf main ist bereits umgestellt (LGBl 43/2026). Vorschlag: unter „Spannungen“ mit Art Unionsrecht nennen.

**K3-5 Stmk: die neuere Grundversorgungsvereinbarung fehlt.** Die Änderung der Art-15a-Vereinbarung (Kundmachung etwa Wien LGBl 2/2025, verrechenbar ab 1. 1. 2024) setzt Kostenhöchstsätze neu fest: Sonderbetreuung 35 € je Tag (DVO: Zusatzpaket 18 €), unbegleitete Minderjährige 112 € bzw. 130 € je Tag (DVO: 39 bis 95 €), Pflege 112 € je Tag (DVO: 2.480 € je Monat). In der LGBl-Liste der Steiermark zu „Grundversorgung“ steht keine neuere Änderung von § 1 DVO als LGBl 71/2022 (64/2026 betrifft §§ 3, 4, Anlage 2). Die gerechneten Beträge stimmen also mit der DVO. Wer sie liest, sollte aber wissen, dass die Vereinbarung (Verrechnung Bund–Länder) höhere Sätze kennt. Vorschlag: Vermerk unter „Spannungen“.

**K3-6 BiDokG: nächstliegendes Löschrecht fehlt.** § 6 Abs 2: Im Datenverbund der Schulen sind Name, Geburtsdatum, E-Mail und bPK sieben Schuljahre, Prüfungsdaten drei Jahre, übrige Daten ein Schuljahr aufzubewahren; „Wenn eine Person nach Ablauf eines Jahres nach dem Ende ihres Schulbesuches die Löschung … beantragt, so sind diese Daten im Datenverbund zu löschen.“ Das ist das einzige hier gefundene Antragsrecht der Betroffenen und steht weder im Modell noch unter „Nicht modelliert“. Auch §§ 5a und 6a nennen Löschzeitpunkte. Vorschlag: mindestens unter „Nicht modelliert“ nennen, besser nachziehen.

**K3-7 Stmk `befugt`, Familienangehörige.** Mit `familienangehoeriger true` ist das Ergebnis immer `offen`, auch beim echten Besuch. § 3 Abs 3 Z 5: „wenn dieser Besuch nicht nur vorgeschoben wird“. Das gehört als `Wertung` in die Eingabe; bei `ja` (nicht vorgeschoben) und glaubhafter Angehörigkeit folgt `ja`.

## K4

**K4-1 Fragen.**
- `frage_stmk_taschengeld`: Die Antwort beginnt mit „Höchstens“, die Webseite stuft sie daher als „offen“ ein. Mit „Ja“/„Nein“ beginnen oder die Einstufung anpassen. Den Satz „Das Modell gibt diesen Betrag nur …“ streichen.
- Zu ähnlich oder ohne Alltagsnutzen: `frage_wien_asyl_28_februar`, eine der beiden Container-Fragen, `frage_sbg_ende`. Nützlich sind Haft, Hauptwohnsitz, Taschengeld, Miete und Wegweisung.
- In `StatistikRegisterBund` „so rechnet das Modell“ durch „wenn die Frist ab der Errichtung läuft“ ersetzen; „Sie übergeben Ihre Forderung“ heißt besser „Sie verlangen Ersatz“.

**K4-2 `site/beitraege/befunde/APneu.md`.** Beide neuen Punkte reden über das Modell („im Modell offen“, „das Modell führt es als offene Wertung“). Beim Wiener Punkt fehlt, dass das VwG Wien (25. 3. 2025, VGW-101/092/3061/2025) einen 2023 subsidiär Schutzberechtigten nach § 1 Abs 3 für schutzbedürftig hielt.

**K4-3 Stmk § 1, Eingang:** „Die Kostenhöchstsätze der Leistungen, die in Geld ausbezahlt werden“. Die Einschränkung auf Geldleistungen fehlt im Modulkopf und bei `hoechstsatz`.

**K4-4 Modultabelle Wien:** `aufenthalt_hilft_nur_ohne_hauptwohnsitz` ist ein `rfl`-Satz (PAKET § 4).

## Wortvergleich

| Funktion | Stelle | Ergebnis |
|---|---|---|
| `asylSchutzZ5`, `viermonatsEnde` | Wr § 1 Abs 3 Z 5 | stimmt (Endtag offen) |
| `Gruppe.asylwerber` | Z 1 | stimmt |
| `Gruppe.negativAbgeschlossen` | Z 2 | stimmt |
| `Gruppe.aufenthaltsrecht` | Z 3 | als Wertung vertretbar; Vertriebene siehe K3-4 |
| `Gruppe.ohneAufenthalt` | Z 4 | Voraussetzung fehlt (K2-3) |
| `ruhtWegAnhaltung` | § 1 Abs 4 | stimmt |
| `ortsbezug` | § 2 Abs 1 | stimmt |
| `einschraenkungWirksam` | § 3 Abs 3 | Abweichung (K2-2) |
| `betrag`, `hoechstsatz` | Stmk § 1 Z 1 bis 11 | alle 19 Beträge stimmen; „in Geld“ fehlt (K4-3) |
| `unterbringungPasst`, `unter14` | § 1a Abs 1, 2 | stimmt (Lesarten benannt) |
| `befugt` | § 3 Abs 2, 3 | K3-7; sonst stimmt |
| `gilt`, `innerhalb` | Sbg § 4 | stimmt |
| `raumordnungZulaessig` | § 2 Z 1 bis 3, § 1 Abs 1 | stimmt |
| `bestandBaubewilligungFrei`, `containerBefreit` | § 3 Abs 1, 2 | stimmt |
| `fallfristRechtzeitig` | VermG § 5 Abs 1 | stimmt (Beginn als Lesart) |
| `festsetzungsantragRechtzeitig` | § 5 Abs 3 | stimmt |
| `richtigstellungDauerOk` | § 29 Abs 1 Z 3 | stimmt (≥ 42 Tage) |
| `naturstandErklaerungNoetig` | § 37 Abs 1 Z 2 | stimmt (> 2 Jahre) |
| `bescheinigungRechtzeitig`, `erklaerungAktuell` | § 39 Abs 1, Abs 3 Z 2 | stimmt |
| `erkenntnisRechtzeitig` | § 51 Abs 3 | stimmt für fünf Jahre Erkenntnis; drei Jahre und Vollstreckung offen ausgewiesen |
| `loeschfristSvNummer`, `…SchulleitungZ1/Z2` | BiDokG § 4 Abs 7, § 10 Abs 11 | Zahlen stimmen; Weiche K3-3 |
| `personenbezugStatistik`, `…LitO` | § 4 Abs 8; § 18 Abs 2 Z 1 lit o | stimmt |
| `zustelladresseSpeicherende`, `studiumMerkmaleSpeicherende` | § 10 Abs 11 | stimmt |

## Geprüft ohne Fund

- Stichprobe von sechs „behobenen“ Funden, alle im Code: Z 5 vor dem 1. 5. 2004 `nein`; „ohne Aufenthaltsrecht“ bei Z 2; Wegweisung in `befugt`; Container nach dem geplanten Abbau `offen`; fünf Jahre statt drei beim Straferkenntnis; keine Wochenendverschiebung bei § 39.
- VwGH Ra 2024/17/0141 (Rechtssatz wörtlich, Wiener Fall) und VwG Wien VGW-101/092/3061/2025 tragen, was zitiert ist.
- Salzburg: in der LGBl-Liste keine Verlängerung oder Novelle nach LGBl 17/2024.
- stand/: Dokumentnummern passen zu den Modulköpfen.
- `hinweise.py` 0 Fehler (1 Hinweis zum Namen `organe_niemals_unbefugt`, unbedenklich), `zitate.py --offline` OK, `kernlogik.py` 0 harte Verstöße.

## Übersichtsseiten: fehlende Zeilen

1. Aufbewahren/Fristen: Löschung im Datenverbund der Schulen auf Antrag ab einem Jahr nach Schulende (BiDokG § 6 Abs 2).
2. Fristen: Planbescheinigung höchstens 18 Monate vor dem Verbücherungsantrag (VermG § 39 Abs 1).
3. Fristen: Naturstandserklärung beim Einlangen höchstens drei Monate alt (§ 39 Abs 3 Z 2).
4. Beträge: Steiermark Grundversorgung Miete 165/330 €, Verpflegung 260/145 €, Taschengeld 40 € (StGVG-DVO § 1 Z 2 bis 4).

## Nicht geprüft

Kein Build. Geltungsende für Vertriebene laut Ratsbeschluss, GVG-B 2005 und der Wortlaut der EU-Rechtsakte; § 31 VStG nicht neu gelesen; Gebühren (§ 47a VermG, TP 9 GGG) und Vermessungsverordnung 2016 inhaltlich; BilDokV 2021 nur §§ 3 bis 7 nach „lösch“ durchsucht (kein Treffer); DSB- und OGH-Zitate; StGVG-Novelle 43/2026 nur am Anfang; SchUG § 77a nur auf Überschneidung (anderer Gegenstand, kein Widerspruch gesehen).

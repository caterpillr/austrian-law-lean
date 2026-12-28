# Review FSG-PV (10012725), §§ 1–6, 8–15, Anlagen 1–6

Unabhängiger zweiter Leser, nur gelesen. Umfang: `git diff main...HEAD`. Nichts gebaut, keine Mutation, kein Gate.
Inoffiziell, keine Rechtsauskunft.

**Ergebnis: nicht mergen, bevor K1 und K2 erledigt sind.** K1: 2 · K2: 8 · K3: 5 · K4: 11.

## Fragen an den Autor

1. Soll `zuEntrichten []` wirklich `nein` sagen, obwohl § 6 Abs 14 Satz 5 und das LVwG Niederösterreich das Gegenteil für Kandidaten ohne bestandene Prüfung zeigen (K1.1)?
2. Ist „kein vorläufiger Führerschein ohne Wunsch nach Ausstellung“ eine Lesart? Sie steht nirgends als solche (K2.1).

## K1 – falsches Rechtsergebnis

### K1.1 `zuEntrichten []` = `nein`
`AustrianLawLean/FSGPV/Pruefungsgebuehr15.lean:226`
Normtext § 6 Abs 14: „… sie ist jedoch erst nach erfolgreichem Absolvieren der praktischen Fahrprüfung für diese oder eine andere Klasse zu entrichten.“ und „Spätestens 18 Monate nach der letzten Fahrprüfung sind alle noch nicht beglichenen Gebühren mit Bescheid vorzuschreiben.“
Die Funktion kennt weder die 18 Monate noch den Bescheid. Wer nie besteht, bekommt auch Jahre später `nein`. Das widerspricht `vorschreibungSpaetestens` im selben Modul und dem zweiten neuen Befund.
LVwG Niederösterreich LVwG-AV-2204/001-2023 (14.08.2023, `ECLI:AT:LVWGNI:2023:LVwG.AV.2204.001.2023`): Kandidat ohne bestandene Prüfung, 480 € bescheidmäßig vorgeschrieben (zweimal 30 € nicht angetreten, siebenmal 60 € nicht bestanden), Beschwerde abgewiesen.
Auch die halbe Gebühr ist nach § 15 Abs 2 „einzuheben oder einzubehalten“.
**Vorschlag:** Eingaben für Ablauf der 18 Monate bzw. Vorschreibung; ohne Bestehen davor höchstens „nach Satz 3 noch nicht“ (`offen`), danach `ja`.

### K1.2 `ablaufZulaessig` verbietet die Wiederholung nur der Fahrt im Verkehr
`AustrianLawLean/FSGPV/Praxispruefung6.lean:105`
§ 6 Abs 10 Satz 2: „… kann der Kandidat bei der folgenden praktischen Prüfung verlangen, nur das Fahren im Verkehr zu wiederholen …“
`ablaufZulaessig tag [.verkehr, .besprechung] true` und `[.verkehr] false` geben `nein`, weil beide Basisabläufe Fahrzeug und Übungen verlangen. Dasselbe Modul erlaubt diese Wiederholung (`nurVerkehrWiederholbar` = `ja`).
**Vorschlag:** Eingabe „nur Verkehr verlangt und zulässig“; Grenztest dafür.

## K2 – unehrlicher Typ, Umkehrschluss, Widerspruch

### K2.1 Kein vorläufiger Führerschein ohne Wunsch: nicht gekennzeichnete Lesart
`Praxispruefung6.lean:294`, `Fragen/Fuehrerscheinpruefung.lean:62`
§ 6 Abs 11 Satz 2: „… ist für jede Klasse, für die die Fahrprüfung bestanden wurde, ein vorläufiger Führerschein gemäß Anlage 2 auszuhändigen.“ Satz 3 fragt, „ob für ihn ein Führerschein ausgestellt werden soll“; Satz 4 nennt als Folge eines Neins nur: „ist ihm kein Kostenblatt (Abs. 14) auszuhändigen“.
Modell (`some []`), Doc („Abs 11 Sätze 3 und 4: … wird nichts ausgehändigt“) und Antwort („wird vorerst nichts ausgehändigt“) stellen das als Regel dar.
**Vorschlag:** als Lesart ausweisen oder `none`; Antwortsatz abschwächen oder streichen.

### K2.2 Krank am Prüfungstag: Antwort sicherer als das Modell
`Fragen/Fuehrerscheinpruefung.lean:37`
Die Antwort sagt ohne Einschränkung „Ja“. Fällt der Vortag auf einen freien Tag (Montagsprüfung), gibt `absageRechtzeitig ⟨2026,12,7⟩ ⟨2026,12,7⟩` `offen` (im eigenen Satz `fsgpv_absage_grenzen`). Der Beispielsatz wählt nur einen Donnerstag.
**Vorschlag:** „Ist der Tag davor ein Sonntag oder Feiertag, ist ungeklärt, ob eine spätere Absage noch reicht.“

### K2.3 Stichtage fehlen
Die Köpfe sagen, vor der Fassung antworte das Modell `offen` oder `none`. Ohne Datum antworten u. a. `frageRichtig`, `zaehltHauptpunkte`, `themenZahl`; `pruefungNoetig`, `fEinteilungErlaubt`, `pruefungsdauerGenuegt`; `zuEntrichten`, `gestundet`, `kostenblattAushaendigen`, `vorschreibungSpaetestens`, `praxisAufteilung`, `verfallenAufteilung`, `herstellungErlaubt`.
Beispiel: `praxisAufteilung 6000 false` gibt 85 % für jede Zeit; bis 2012 waren es 90 % (§ 15 Abs 3 Z 1 lit b, Fassung 2012).
**Vorschlag:** Stichtag als Parameter oder die Grenze je Funktion offen dazuschreiben.

### K2.4 Mindestdauer der Befähigungsprüfung
`PrueferAusbildung8.lean:150`
§ 8 Abs 6 Satz 3 nennt die Mindestzeiten für die „Prüfung zur Erlangung der Prüfberechtigung für die Klasse B“. Für weitere Klassen nennt der Text nur 30 Minuten Praxis (Schlussteil Satz 8), keine Theoriedauer. `pruefungsdauerGenuegt true 20 20 30` ist trotzdem `false`.
Umgekehrt ist bei B `45 45 45` `true`, obwohl Z 1 daneben („sowie“) ein Fachgespräch Verkehrssinnbildung von „ca. 15 Minuten“ verlangt.
**Vorschlag:** Lesart ausweisen bzw. `Wertung` mit `offen`; das zweite Gespräch als Eingabe.

### K2.5 `ja` aus notwendigen Bedingungen
* `kommissionZulaessig` (`PrueferAusbildung8.lean:201`): § 9 Abs 1 verlangt auch „besonders qualifizierten“ Prüfer oder Sachverständige, „vom Landeshauptmann aus dem Personalstand einer Gebietskörperschaft“. Beides fehlt, Ergebnis `ja`.
* `auditorZulaessig` (`:280`): „Zum Auditor dürfen nur Fahrprüfer herangezogen werden, die …“ ist eine notwendige Bedingung. Die Weiterbildung nach dem Schlussteil (alle drei Jahre) wird nicht gefragt.
**Vorschlag:** fehlende Eingaben ergänzen oder bei erfüllten Bedingungen `offen`.

### K2.6 Überwachung von außen
`Praxispruefung6.lean:176`
„mit einer Zugmaschine, einem Kraftrad oder einem Kraftfahrzeug ohne geeigneten Sitz für zu befördernde Personen“. Das Modell verlangt `keinSitzFuerBefoerderte` auch beim Kraftrad und bei der Zugmaschine. Prüfung A auf einem Motorrad mit Soziussitz: `offen`, nach der näher liegenden Lesart `ja`.
**Vorschlag:** Fahrzeugart als Eingabe; die Bezugsfrage als Lesart nennen.

### K2.7 Nebensitzer: `nein` trotz höherer Klasse
`Praxispruefung6.lean:180`
`nebensitzerBerechtigt tag .B [.BE]`, `.B [.C]`, `.C [.CE]`, `.C1 [.C1E]` geben `nein`; `mitumfasstNichtGenannt` erfasst diese Fälle nicht, andere (C1 in C) geben `offen`.
**Vorschlag:** ergänzen oder ausweisen, dass `besitz` alle Klassen vollständig nennen muss.

### K2.8 `gestundet` als Bool
`Pruefungsgebuehr15.lean:236`
§ 6 Abs 14 Satz 4 ordnet nur an, wann gestundet wird. `false` bei einer Klasse heißt nicht „sofort zu zahlen“ (Satz 3). **Vorschlag:** `Wertung`, oder im Doc „false = nicht nach Satz 4“.

## K3 – fehlende Prüfung

### K3.1 „Zu § 15 ist nichts gefunden“ ist falsch
`Pruefungsgebuehr15.lean:30`, Bericht „Rechtsprechung“
LVwG NÖ LVwG-AV-2204/001-2023 (siehe K1.1) wendet § 15 Abs 1 Z 2, Abs 2 und Abs 5 FSG-PV an; tragend stützt es sich auf § 11 Abs 6a FSG. Gefunden mit den Suchworten „Fahrprüfung Prüfungsgebühr“ (Landesverwaltungsgerichte); im Kopf des Treffers steht nur § 11 Abs 6a FSG. Aufnehmen, auch beim Befund „wer nie besteht“.

### K3.2 Kosten des mündlichen Prüfers nicht gerechnet
`Theoriepruefung1.lean:215`
§ 3 Abs 6: „… gemäß § 15 Abs. 1 Z 3 zu ersetzen.“ Verweise werden gerechnet. Z 3 ist heute 90 € (praktische Prüfung C/D). Das Modul zitiert nur. Vorschlag: `tarifCent tag .lkwBus`, in der Antwort „derzeit 90 Euro“, als Lesart, weil Z 3 nach seinem Wortlaut die praktische Prüfung betrifft.

### K3.3 USB-Stick mindestens 32 MB
`Theoriepruefung1.lean:249`: `@key …/p3/abs2/z3` trägt nur die Stückzahl; „mit einer Speicherkapazität von zumindest 32MB“ fehlt.

### K3.4 `pruefungNoetig` für F
`PrueferAusbildung8.lean:131`: § 8 Abs 6 Schlussteil Satz 2: „Eine Prüfung … für weitere Klassen ist nur für die Klassen A, C oder CE erforderlich.“ Das Modell gibt für F `offen`; nach „nur“ ist es `nein` (F steht in Abs 4 unter den weiteren Klassen).

### K3.5 18 Monate fehlen in der ersten Frage
`Fragen/Fuehrerscheinpruefung.lean:16`
„Wie lange das bestandene Modul gilt, regelt die Verordnung an dieser Stelle nicht; lassen Sie nicht zu viel Zeit vergehen.“ § 11 Abs 6 FSG: „Die theoretische Prüfung ist jedenfalls neuerlich abzulegen, wenn die praktische Prüfung nicht innerhalb von 18 Monaten nach Bestehen der theoretischen Prüfung bestanden wurde.“ Das Projekt rechnet das schon (`FSG.Pruefung.theorieGiltNoch`, Fristenseite). Vorschlag: diesen Satz nennen; offen bleibt nur, ab welchem Modul gerechnet wird.

## K4 – Text

1. `frage_muendlich` gibt es schon in `Fragen/JournalistenVertraege.lean`. Umbenennen.
2. Frage „schlecht lesen … mündlich?“: nicht mit „Ja“ beginnen; „Nur wenn …“. Schlecht lesen genügt nach dem Text auch mit Antrag nicht, es braucht den Nachweis „nicht lesen oder … nicht verstehen“.
3. Befund Panne (`site/befunde.md:473`): Die Überschrift gilt nur bei Abbruch wegen Unzumutbarkeit. „Kann die Fahrt … nicht zugemutet werden“ → „Kann Ihnen die Weiterfahrt nicht zugemutet werden“; „dürfen Sie nur … wiederholen“ → „können Sie verlangen, nur … zu wiederholen“.
4. `site/betraege.md:131`: „Theorie je Modul“ → „je Antritt und Modul“; „je Klasse“ bei der Praxis ergänzen.
5. `vernichtenVerfrueht` (`PrueferAusbildung8.lean:266`): Das Doc fragt „lange genug aufbewahrt?“, `ja` bedeutet aber „zu früh“.
6. `abs9Grund` (`Praxispruefung6.lean:245`): Z 5 sagt nur „Klasse A“; A1 und A2 als Lesart ausweisen.
7. `fahrtdauerGenuegt` (`:217`) gibt für AM und F bei jeder Dauer `ja`, weil es keine Mindestdauer gibt; bei AM besser `offen`.
8. `@key` mit halber Regel: `p15/abs2/satz1` steht an der Uhrzeit, die Rechtsfolge (50 %) rechnet `geschuldetCent` ohne diesen Schlüssel; `p12/abs4/satz2` (Weiterbildung vorschreiben, neues Audit) steht an `heranziehungNachAudit`, das das nicht rechnet.
9. Modultabellen: `fsgpv_faelligkeit` (§ 15), `fsgpv_stelle_faelle` und `fsgpv_themenzahlen` (§§ 1–5) fehlen, ebenso in `site/module.md`.
10. `@nicht-modelliert` mit rechenbarem Kern: § 6 Abs 1a (sechs B- oder vier C-Prüfungen), § 6 Abs 6 Sätze 2 und 3 (Fehler ist anzurechnen), § 6 Abs 12 Satz 2 (drei Tage), § 3 Abs 5 Satz 6 (nächster Arbeitstag).
11. Rechtsprechung unvollständig: LVwG Kärnten KLVwG-665/2/2020 (08.06.2020, § 6; VfGH E 2431/2020 abgelehnt) wurde nicht gelesen. Es hat in der Beschwerde gegen die Abweisung des Antrags das Prüfungsergebnis auf Schlüssigkeit und Nachvollziehbarkeit geprüft. Das gehört neben die Sätze aus Niederösterreich und Salzburg („ein eigener Rechtsbehelf …“). Zu § 9 gibt es außerdem VfGH V15/00 und V82/04 (alte Fassung; nur in der Trefferliste gesehen).

## Wortvergleich

| Funktion | Stelle | Ergebnis |
|---|---|---|
| `modulFuer`, `klasseBraucht`, `gwNoetig`, `noetigeModule` | § 1 Abs 3 | stimmt |
| `frageRichtig`, `zaehltHauptpunkte` | § 2 Abs 1 | stimmt; ohne Stichtag (K2.3) |
| `modulBestanden` | § 2 Abs 2 | stimmt (Punkte, je Modul) |
| `hauptfragenGenuegen`, `pruefungszeitMinuten` | §§ 1 Abs 4, 3 Abs 6, 8 | stimmt |
| `anspruchMuendlich`, `hilfspersonBeizustellen` | § 3 Abs 6, 7 | stimmt |
| `kostenDesPrueferZuErsetzen` | § 3 Abs 6 | ohne Betrag (K3.2) |
| `ausstattungErfuellt` | § 3 Abs 2 | Abweichung (K3.3) |
| `wienStelleZulaessig`, `mussAnnehmen`, `aufsichtAnzufordern`, `anzurechnen` | § 3 Abs 3–5 | stimmt |
| `themenZahl` | §§ 4, 5 | stimmt (15, 11, 10, 10, 6, 7, 6) |
| `ablaufZulaessig` | § 6 Abs 1 | Abweichung (K1.2) |
| `ueberpruefungGenuegt`, `uebungenBGenuegen`, `alleUebungenDurchgefuehrt`, `messanlageNoetig` | § 6 Abs 2, 3 | stimmt |
| `teilnahmeGenuegt` | § 6 Abs 4 Sätze 4–6 | stimmt |
| `ueberwachungVonAussenErlaubt` | Satz 7 | Abweichung (K2.6) |
| `nebensitzerBerechtigt` | Satz 8 | Abweichung (K2.7) |
| `zuUngunstenWertbar`, `besprechungZulaessig`, `fahrtdauerGenuegt` | § 6 Abs 5, 6 | stimmt (K4.7) |
| `abs9Grund`, `abbruchlage`, `nurVerkehrWiederholbar` | § 6 Abs 9, 10 | stimmt (K4.6); bei Abs 10 `offen` und Grund nach Abs 9 schließt `darf` das `muss` nicht aus |
| `vorlaeufigeFuehrerscheine` | § 6 Abs 11 | Abweichung (K2.1) |
| `antragZurueckgezogen`, `klassenImVorlaeufigen` | Abs 11 Satz 6, Abs 12 Satz 3 | stimmt |
| `identitaetErlaubtZulassung`, `zugfahrzeugPruefungVorhanden`, `amSelbenTag` | § 14 | stimmt |
| `tarifCent`, `praxisTarif`, `theorieGebuehrCent`, `geschuldetCent` | § 15 Abs 1, 2 | stimmt |
| `absageRechtzeitig` | § 15 Abs 2 | stimmt (Vortag; freier Vortag `offen`) |
| `theorieAufteilung`, `praxisAufteilung`, `verfallenAufteilung`, `jahresdeckelDienstCent` | § 15 Abs 1a, 3, 4 | stimmt (K2.3) |
| `zuEntrichten` | § 6 Abs 14 | Abweichung (K1.1) |
| `vorschreibungSpaetestens`, `kostenblattAushaendigen`, `herstellungErlaubt` | Abs 14, § 15 Abs 5 | stimmt |
| `gestundet` | Abs 14 Satz 4 | Typ (K2.8) |
| `ueTheorie`, `uePraxis` | § 8 Abs 2–5 | stimmt |
| `pruefungNoetig`, `pruefungsdauerGenuegt` | § 8 Abs 6 | Abweichung (K3.4, K2.4) |
| `fEinteilungErlaubt`, `befaehigungWiederholbar`, `befaehigungTheorieGilt`, `befaehigungsGebuehrCent`, `prueferPrueferVerguetungCent` | § 8 Abs 6–9 | stimmt (Lesart zum Monat ausgewiesen) |
| `mitgliedQualifiziert`, `prueferPrueferAusgeschlossen` | § 9 | stimmt |
| `kommissionZulaessig`, `auditorZulaessig` | §§ 9, 12 | Abweichung (K2.5) |
| `theorieAngerechnet`, Weiterbildung, `heranziehungNach…` | §§ 10, 12 | stimmt |
| `einteilung`, `verstaendigungsPflicht` | § 11 | stimmt |
| `vernichtenVerfrueht` | § 11 Abs 4 | Rechnung stimmt, Doc nicht (K4.5) |
| `enthebungNachAbs1`, `wiederbestellungMoeglich` | § 13 | stimmt |

## Antworten zu den Einzelfragen

* **§ 13 Abs 1 und § 128 KFG:** § 128 Abs 1 KFG regelt Bestelldauer, Gutachtenspflicht und Weisungen, die Enthebungsgründe stehen in Abs 2. Der Klammerzusatz gibt mit Abs 1 wenig Sinn, ändert aber kein gerechnetes Ergebnis. Die Fassungen 1998 und 2007 des § 13 enthielten ihn noch nicht. Ohne Blick in das BGBl II, das ihn eingefügt hat, reicht die Wortlautfrage; keine Fehlerseite.
* **Frühere Beträge:** 8,20, 32,70, 50,80 und 100 Euro stimmen (Fassung 2012); die Absageregel galt damals schon.
* **§ 18 Stichtage:** die gewählten Daten sind vereinbar; § 18 Abs 15 Satz 3 ist bei den Ausbildungseinheiten beachtet, bei Befähigungsprüfung und Gebühr nicht geprüft.
* **Befunde:** beide im Kern am Text richtig; der zweite wird durch LVwG NÖ 2204/001-2023 gestützt. Keine Doppelung mit älteren Punkten gesehen.
* **Sieben Fragen:** höchstens fünf Sätze, Anrede „Sie“, Land genannt.
* **Übersichtsseiten:** außer K4.4 nichts Wesentliches vermisst.
* **CORRECTIONS.md:** kein veröffentlichtes Ergebnis geändert.
* **Zweites Modell:** keine echte Doppelung mit `FSG/Pruefung`, `FSG/Fahrpruefung10`, `FSG/Fahrpruefer34` gesehen (nur nach Funktionsnamen verglichen).

## Prüfungen

* `stellen.py --streng`: 0 Fehler (gesamt 21 Warnungen, keine zu FSG-PV).
* `hinweise.py`: 0 Fehler. `zitate.py` mit Netz je neuem Modul: OK; `--offline` für die Fragen: OK.
* `zitate_gate.py`, `check_sources.sh --ohne-tests`, `kernlogik.py`: ohne neue Fehler.
* `ris.py stand --hash-pruefen --gesetz FSG-PV`: 17 Normen, 0 geändert. Gegenüber main keine Dokumentnummer verloren.
* `doppelte-saetze.py`: `frage_muendlich` (K4.1).
* Abfragen zur Rechtsprechung: 8, dazu die Volltexte der zitierten und der neu gefundenen Entscheidungen.

## Nicht geprüft

* Build, Mutation, Gate, `site/build.py`, die Angaben des Berichts dazu.
* Anlagen 1 bis 6 im Original (auch die Stundensummen der Anlage 4).
* BGBl-Originale, Materialien.
* Ob Sonderregeln vom Frühjahr 2020 die 18 Monate nach § 8 Abs 7 verlängern.
* VfGH V15/00, V82/04 im Volltext; weitere Treffer der Suche (LVwG Steiermark 41.15-2954/2020, LVwG Tirol LVwG-2025/20/0997-1).
* LVwG Tirol LVwG-2026/49/2009-8 ist im RIS mit FSG-PV §§ 13, 14 verschlagwortet; nur angelesen, dem Anschein nach ist die FSG-GV gemeint.

## Erledigung

Jeder Befund wurde am Normtext (RIS, 28. Dezember 2026) geprüft. Alle trugen; bei K2.1, K2.6, K2.7 und K4.7 ist die Umsetzung enger als vorgeschlagen.

* **K1.1:** `zuEntrichten` hat Bescheid, Tag der letzten Prüfung und heute als Eingaben: bestanden oder Bescheid `ja`, sonst bis 18 Monate nach der letzten Prüfung `nein` (noch nicht), danach `offen`; vor 2016 `offen`. Beispiel `fsgpv_nie_bestanden` (10. Juni 2028 / 11. Juni 2028).
  Die halbe Gebühr, die nach § 15 Abs 2 einbehalten werden darf, steht bei den Wortlautfragen.
* **K1.2:** `ablaufZulaessig` hat die Eingabe `nurVerkehr` (verlangt und nach `nurVerkehrWiederholbar` zulässig). Beispiel `fsgpv_nur_verkehr`.
* **K2.1:** Ohne Wunsch nach Ausstellung bei nicht allen bestandenen Klassen `none`; Antwortsatz sagt nur das Kostenblatt und lässt den Rest offen. Beispiel `fsgpv_mehrere_klassen`.
* **K2.2:** Antwort um den freien Vortag ergänzt, Montagsprüfung im Satz. `site/fristen.md` sagt in der Spalte zum freien Tag schon „nicht sicher, früher handeln“: unverändert.
* **K2.3:** Geändert haben sich die Aufteilungen (bis 18. Jänner 2013 90 statt 85 Prozent, 25 statt 20 Prozent, anderer Jahresdeckel, am RIS für 1. Dezember 2012 gelesen): `praxisAufteilung`, `jahresdeckelDienstCent`, `verfallenAufteilung` haben einen Tag und geben davor `none`.
  `zuEntrichten`, `pruefungNoetig`, `fEinteilungErlaubt`, `pruefungsdauerGenuegt` antworten ab dem Beginn der gelesenen Fassung; bei den übrigen steht er im Docstring.
* **K2.4:** Mindestzeiten nur für B, das Fachgespräch Verkehrssinnbildung als Wertung; weitere Klassen: unter 30 Minuten Praxis `nein`, sonst `offen`.
* **K2.5:** `kommissionZulaessig` und `auditorZulaessig` geben bei erfüllten Bedingungen `offen`.
* **K2.6:** Fahrzeugart als Eingabe; der Bezug von „ohne geeigneten Sitz“ ist als Lesart genannt und im Beispiel gezeigt.
* **K2.7:** Mitumfasste Klassen über `FSG.Klassen.berechtigt`; `besitz` nennt alle erteilten Klassen. Für D1, D1E und DE bei Besitz von C bleibt `offen`. Die frühere Liste `mitumfasstNichtGenannt` entfällt.
* **K2.8:** `gestundet` ist eine `Wertung`: fehlt eine Voraussetzung `offen`, sonst bis 18 Monate `ja`, danach `nein`. Beispiel `fsgpv_stundung_grenzen`.
* **K3.1:** LVwG NÖ LVwG-AV-2204/001-2023 ganz gelesen und zitiert. Es stützt den Befund „wer nie besteht“: 480 Euro ohne bestandene Prüfung bestätigt. § 6 Abs 14 erörtert es nicht, obwohl der Bescheid mehr als 22 Monate nach der letzten Prüfung erging.
* **K3.2:** `kostenDesPrueferCent` rechnet 90 Euro, als Lesart ausgewiesen.
* **K3.3:** `Pruefungsstelle` hat `usbKapazitaetMB`, mindestens 32.
* **K3.4:** F braucht keine eigene Prüfung.
* **K3.5:** 18 Monate in der Antwort, `FSG.Pruefung.theorieGiltNoch` im Satz.
* **K4.1:** `frage_theorie_muendlich`. **K4.2:** „Nicht unbedingt“. **K4.3, K4.4:** Seiten berichtigt. **K4.5:** Docstring. **K4.6:** A1 und A2 als Lesart. **K4.7:** AM `offen`; F bleibt, weil § 11 FSG dafür keine Mindestdauer nennt.
* **K4.8:** `p15/abs2/satz1` auch an `geschuldetCent`; `p12/abs4/satz2` als nicht modelliert ausgewiesen. **K4.9:** Modultabellen ergänzt.
* **K4.10:** gerechnet: `beistellungAnzufordern` (§ 6 Abs 1a), `fehlerAnzurechnen` (Abs 6), `ablieferungRechtzeitig` (Abs 12), `eintragungRechtzeitig` (§ 3 Abs 5).
* **K4.11:** LVwG Kärnten KLVwG-665/2/2020 gelesen und neben die beiden anderen gestellt. VfGH V15/00 und V82/04 im Volltext gelesen: Zurückweisungen zu einer früheren Fassung des § 9, nicht zitiert.

Alle Antworten der Fragen ohne Paragrafenangaben. Die Antworten auf die beiden Fragen an den Autor: nein (K1.1 berichtigt); ja, es war eine Lesart, jetzt `none`.

**Offen:** ob § 6 Abs 14 Satz 3 die halbe Gebühr erfasst und ob nach 18 Monaten noch vorgeschrieben werden darf; die BGBl-Originale und Anlagen 1 bis 6; kein Gate, kein Vollbau, keine Seite erzeugt.

### Mutation (nur die neuen und geänderten Definitionen, `-j 1`)

| Modul | gültige Mutanten | getötet | überlebt |
|---|---|---|---|
| Pruefungsgebuehr15 | 64 | 64 | 0 |
| Theoriepruefung1 | 42 | 42 | 0 |
| Praxispruefung6 | 74 | 73 | 1 |
| PrueferAusbildung8 | 75 | 75 | 0 |

Im ersten Lauf überlebten drei; für zwei (`nebensitzerBerechtigt`, `eintragungRechtzeitig` am Karfreitag) kamen Beispiele dazu. Der verbleibende ist gleichwertig: `ablieferungRechtzeitig` mit dem Karfreitag als sicher frei gibt dieselben Ergebnisse, weil `inFristVerschiebungOffen` nach dem rechnerischen Ende `ja` und `offen` gleich behandelt.

# Fristende an freien Tagen: WEG §§ 24, 29, 30 und BUAG §§ 13c, 13g (24. Dezember 2026)

## Umfang

Semantische Prüfung (unabhängig) von `WEG/Minderheit`, `WEG/Frist` (Kopf), `Pruefungen/Umlaufbeschluss`,
`Fragen/Wohnungseigentum` (Garagenumbau), `BUAG/Abfertigung` (Fristen) und `site/pruefungen/umlaufbeschluss.md`.
Zuerst Gesetzestext und Signaturen, dann das Modell. Gegengelesen: WEG §§ 16, 24, 25, 29, 30, 36, BUAG §§ 13c, 13g,
RS0135296 und 5 Ob 183/24h, 1 Ob 55/13i, Trefferlisten zu WEG §§ 24, 29, 30 und BUAG §§ 13c, 13g (gespeicherte RIS-Seiten).

## Ergebnis der Grenztage

Monatsende (31. 1. auf 28. 2.), Sonntag, Samstag, Karfreitag (offen), Ostermontag, die Garagenfrage (30. April 2027) und
die BUAG-Beispiele zum 13. und 26. März 2027 stimmen mit der eigenen Rechnung überein.

## Funde

### 1. Klasse 2: Ein nicht existierendes Datum gilt als richtiges Fristende

`Pruefungen/Umlaufbeschluss.fristendeRichtig` vergleicht `Datum.toTag g`. `toTag` zählt über das Monatsende hinaus.
Gegenbeispiel (mit `#eval` nachgerechnet): Anschlag 31. 1. 2027, genannt „29. Februar 2027“ (gibt es nicht): `.ja`,
Befund `.ordnungsgemaess`. Ebenso Anschlag 10. 2. 2027, genannt „38. Februar 2027“: `.ordnungsgemaess`. Die frühere
Fassung verglich die Daten selbst und meldete beides als Mangel. Die Änderung führt das also neu ein. Abhilfe: zusätzlich
verlangen, dass `g` ein vorhandener Tag ist (etwa `Datum.ofTag (Datum.toTag g) = g`), auch für den Zweig `.offen`, dazu
ein Beispiel.

### 2. Klasse 2: Antwort zu Gegenbeispiel 6 widerspricht dem Modell

`gegenbeispiel_falsches_fristende`: Nach „bei Anschlag am 31. Jänner … das Ende ist der Montag, 1. März“ steht „Jedes
andere genannte Datum ist der Mangel `.fristendeFehltOderFalsch`“. Der 28. Februar ist ein anderes Datum und gibt
`.fristendeOffen` (`fristende_am_sonntag_offen`, unmittelbar darunter). Ebenso ist bei Karfreitag der 26. oder 30. März
kein Mangel. Abhilfe: „außer dem unverschobenen Monatstag (offen)“.

### 3. Klasse 3: Satz beweist weniger als Docstring und Name sagen

`WEG/Minderheit.verstaendigt_hat_nie_mehr_zeit`: Der Docstring beginnt mit „Die Frist für Verständigte endet nie später
als die für Nichtverständigte“. Der Satz sagt nichts über das Ende für Verständigte. Er ist `antrag_bis_rechnerisch_rechtzeitig`
mit sechs Monaten, und die Monotonie (`hm`) ist Voraussetzung, nicht bewiesen. Die frühere Fassung sagte „rechtzeitig mit
drei Monaten folgt rechtzeitig mit sechs“, auch für verschobene Tage. Abhilfe: `aufhebungsantragRechtzeitig true a h k = .ja →
aufhebungsantragRechtzeitig false a h k = .ja` beweisen, oder Docstring und Name auf den rechnerischen Tag zurücknehmen.

### 4. Klasse 4: Offenes Fristende verschwindet neben anderen Mängeln

`pruefe` und `bericht`: `.fristendeOffen` erscheint nur, wenn es keinen anderen Mangel gibt. Anschlag 31. 1., genannt
28. 2., nicht übersandt: Der Bericht nennt „1 Mangel“ und als Ende den 1. März, aber nicht, dass offen ist, ob der
genannte 28. Februar genügt.

### 5. Klasse 4: Webseite ohne Vorbehalt

`site/pruefungen/umlaufbeschluss.md`: „Endet der Monat an einem Samstag, Sonntag oder Feiertag, läuft die Frist bis zum
nächsten Werktag.“ Es fehlt der Karfreitag (im Modell offen). Ein Leser, dessen Monat am Karfreitag endet, erfährt nicht,
dass er nicht auf den Dienstag nach Ostern bauen soll.

### 6. Klasse 4: Wortwahl und Reichweite

* `fristende_am_sonntag_offen`: „die Klage ist noch am Montag … rechtzeitig“. § 24 Abs 6 kennt einen Antrag, keine Klage.
* `gegenbeispiel_ohne_fristhinweis`: Im Beispiel fehlen die Angaben. RS0135296 spricht von unrichtigen Angaben. Für das
  Fehlen trägt nur die Begründung von 5 Ob 183/24h (Rz 37, ‚unterlassene oder unrichtige Angabe‘ des Anschlagstags).
  Das sollte dort stehen.

## Ohne Fund

* Zitat »…« zu RS0135296 wörtlich. 1 Ob 55/13i sagt, was die Docstrings ihm zuschreiben (alle materiellrechtlichen
  Fristen des Privatrechts). Die Anwendung auf WEG und BUAG ist als Anwendung gekennzeichnet.
* Trefferlisten nachvollzogen: 64, 23, 24, 1 und 2 Rechtssätze. In den Kurzinformationen kein Rechtssatz zum Fristende an
  einem freien Tag (Suche nach Frist, Samstag, Sonntag, Feiertag).
* Prüfblatt, nicht berührte Zeilen: § 25 Abs 2 (zwei Wochen vor dem Termin, rückwärts) und § 36 Abs 4 (Zeitablauf)
  stimmen. § 16 Abs 5 (Widerspruch binnen zwei Monaten nach Zugang) ist eine Handlungsfrist, also nicht „ohne Wirkung“.
  Sie bleibt nur wegen paralleler Arbeit liegen und sollte nachgeholt werden.
* `Faelle/Wallbox.anfechtung_gemeinsame_anlage` (mit `aufhebungsantragInFrist`) bleibt richtig: 1. Juli 2027 ist ein
  Donnerstag. Keine entfernten Satznamen mehr in Modulen oder Webseite gefunden.

## Erledigung

| Fund | Erledigt |
| --- | --- |
| 1 (nicht existierendes Datum) | `fristendeRichtig` gibt für ein Datum, das es nicht gibt, `nein`; Beispiel in `gegenbeispiel_falsches_fristende`. |
| 2 (Docstring zu weit) | Antwort nennt die geprüften Daten und verweist für den 28. Februar auf `fristende_am_sonntag_offen`. |
| 3 (`verstaendigt_hat_nie_mehr_zeit`) | Allgemein bewiesen (gültige Tage ab 2000), Hypothese zur Monotonie entfällt. |
| 4 (offenes Fristende neben Mängeln) | `bericht` nennt es als eigene Zeile. |
| 5 (Seitentext) | Karfreitag-Vorbehalt ergänzt. |
| 6 (Wortwahl, Rn 37) | ‚der Antrag‘; Rn 37 von 5 Ob 183/24h genannt. |
| § 16 Abs 5 WEG | Nicht in diesem Paket (Datei in Arbeit); als offener Punkt für die Folgearbeit zu Issue #932 festgehalten. |

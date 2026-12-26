# Review: Salzburger Bergsportführergesetz, Befugnis, Pflichten, Ausbildung, Verband, 26. 12. 2026

Unabhängige Gegenprüfung (keine Rechtsauskunft). Zuerst Gesetzestext und eigene Antworten, dann die Module. Die Antworten der Fragen stimmen im Ergebnis; bei Frage 4, 1 und 7 siehe F8, F9. Nichts neu gebaut.

## Klasse 1: falsches Ergebnis

**F1. `SbgBSFG/Umfang.ausgenommen`, `.schulunterricht false`: `offen` auch für ausländische Schulen.** § 1 Abs 2 Z 2: „inländischer Schulen ... und ausländischer Schulen, die solchen inländischen Schulen vergleichbar sind, wenn schulisches Lehrpersonal herangezogen wird“. Jedenfalls für die ausländische Schule gilt der Bedingungssatz: ohne Lehrpersonal keine Ausnahme (`nein`). Offen ist höchstens die inländische. Der Docstring sagt zudem ‚er gilt auch dort, ohne Lehrpersonal offen‘; gilt er, ist das Ergebnis `nein`. Vorschlag: inländisch/ausländisch unterscheiden; ausländisch ohne Lehrpersonal `.nein`.

## Klasse 2: Aussage falsch

**F2. `Ausbildung` (Befund Alter) und `Fragen.frage_lehrgang_vor_geburtstag`: falsche Fundstelle.** Zitiert wird § 902 ABGB. Dessen Abs 2 lässt eine Jahresfrist an dem Tag enden, der „nach seiner Benennung oder Zahl“ dem Ereignistag entspricht (das wäre der Geburtstag, nicht ‚der Tag davor‘). Das Ergebnis stützt eher § 903 Satz 1 („mit dem Anfang dieses Tages erworben“). Vorschlag: § 903 anführen oder die Lesart ohne § 902 begründen.

## Klasse 3: fehlende Voraussetzung, Ungenauigkeit

**F3. `Umfang.bewilligungFrage`, Zweig `.offen`.** Mit `erwerb` und `schilehrer = true` oder `dienstleistung = .ja` kommt `.offen`, obwohl in beiden Lesarten von § 1 Abs 2 keine Bewilligung nötig ist. Vorschlag: dort `.ohneBewilligungZulaessig` (oder eine Sicht ‚Bewilligung nötig?‘ mit `nein`).

**F4. `Ausbildung.anwaerterPraxisErfuellt`, `canyoningPraxisErfuellt`: Wochen als Tätigkeitstage.** § 9 Abs 1 „mindestens sechswöchige Tätigkeit“, § 10 Abs 1 „mindestens zweiwöchige Praxis“. Sechs Wochen Anwärtertätigkeit mit fünf Einsatztagen je Woche (30 Tage) ergeben `false`, zwei Wochen Canyoningpraxis (10 Tage) ebenso. Ob Kalenderdauer oder Einsatztage zählen, sagt der Text nicht. Vorschlag: Eingabe als Kalendertage der Dauer benennen oder dazwischen `offen`.

**F5. `lehrgangZulassung`, `bergfuehrerPruefungZulassung`, `canyoningPruefungZulassung`: `ja` ohne Richtlinien.** § 8 Abs 3 Satz 2: „In den Richtlinien sind außerdem die Anforderungen für die Zulassung zum Ausbildungslehrgang näher zu regeln“; Abs 5 ebenso für die Zulassung zu den Prüfungen. §§ 9 und 10 nennen nur notwendige Bedingungen („dürfen nur“). Vorschlag: Richtlinienanforderungen als Eingabe oder ausgewiesene Annahme.

**F6. `Befugnis` (Diff) und neue Module: § 32 Abs 4 bis 6 aus ‚Nicht modelliert‘ verschwunden.** Der Diff streicht den Punkt ‚Abs 4 und Abs 5, 6‘ ersatzlos. Abs 4 (Bundessportakademie gilt zwei Jahre als Ausbildung und Prüfung) betrifft § 9 Abs 4: `teilgenommen = false` gibt `nein`. Abs 6 (Canyoningpersonen als ordentliche Mitglieder, Verlust nach zwei Jahren) betrifft `Verband.ordentlich`: Wer nach Abs 3 Satz 2 nur weiter tätig sein darf und aufgenommen wurde, erhält `false`. Vorschlag: wieder ausweisen (Altfall), in `ordentlich` die Annahme nennen.

**F7. `Pflichten.pflichtverstossStrafrahmen`: Scheinparameter und überzogene `@key`.** `_v : Verstoss` wird nicht gelesen; die Tags `p7/abs1` bis `abs4` zählen Stellen als modelliert, die ‚Nicht modelliert‘ als bloße Wertung führt (Abs 2 Satz 1 und 3, Abs 3). Vorschlag: Tag auf § 30 Abs 1 Z 4, die Sätze des § 7 einzeln als nicht modelliert.

## Klasse 4: Prosa, kleinere Unschärfe

**F8. `Fragen.frage_hilfe_schwere_gefahr`:** ‚Andere Pflichten, etwa Hilfe herbeizuholen, bleiben unberührt‘: Eine Pflicht zum Herbeiholen ordnet § 7 nicht ausdrücklich an (Abs 4 Satz 2 erlaubt nur das Alleinlassen dafür), kein Satz beweist es. Streichen.

**F9. `frage_canyoning_mit_bergfuehrerschein`** antwortet ‚Nein‘ ohne die im Modulbefund genannte Lesart (§ 4 Abs 1 „insbesondere“ reicht nicht weiter als § 3). In die Antwort aufnehmen.

**F10. `Ausbildung`, Befunde:** (a) ‚Die sechs Wochen sind keine eigene Zulassungsbedingung‘ widerspricht dem `offen` des Modells; besser ‚ob ... ist offen‘. (b) `canyoning_praxis_grenze` beweist nur 13/14 Tage, nicht das Erfordernis der Aufsicht (steckt allein im Namen der Eingabe).

**F11. Abdeckung:** `@key p17/abs1` steht an `inschrift` (Übergabepflicht nicht abgebildet, auch der Name auf dem Abzeichen fehlt), `p8/abs1` an `lehrgangEntfallDarf`, `p29/abs1` an `aufzuheben`. `satzungZuVersagen` und `abbruchPflicht` sind Identitäten.

**F12. `Verband.Mitgliedsart`** ist einwertig: ein zum Ehrenmitglied ernannter Inhaber einer Bewilligung bleibt nach Abs 1 ordentliches Mitglied; `.ehren` gibt ihm weder Beitragspflicht noch Stimme. Abs 7 nimmt Ehrenmitgliedern das Stimmrecht, die Beitragsfrage ist für diese Person nicht `false`. Annahme nennen.

## Prüfblatt

Neu gelesen: § 19a, § 24, § 25 (dort ‚ohne Wirkung‘). § 24 trifft zu. § 19a Abs 3 und 4 (weisungsfrei im eigenen, weisungsgebunden im übertragenen Wirkungsbereich, Auffangregel) und § 25 (Einvernehmen mit dem Canyoning-Vorstandsmitglied) sind Zuständigkeits- und Verfahrensregeln mit Rechtsfolge, nach AGENTS.md Regelungsgehalt, also ‚nicht modelliert‘ statt ‚ohne Wirkung‘ (Klasse 4).
Judikatur wiederholt: Norm ‚Bergsportführer‘, Lvwg: 0 Treffer, wie angegeben.

## Ohne Fund

§ 1 Abs 2 Z 3 (Kunstwand) und Z 4, § 3 Abs 2 (Satzbau), § 4 Abs 1 Satz 2, § 12 Abs 2 (Selbstverweis), § 18 Abs 4 (als Lesart ausgewiesen), § 18 Abs 6 (25 %), § 21 Abs 4, § 22 Abs 2 und 4, § 27 Abs 3. Die Aussagen zur Fassung 2011 bestätigt ein Textvergleich für die modellierten Regeln.

## Erledigung

| Fund | Erledigt |
|---|---|
| F1 | `Anlass.schulunterricht` unterscheidet inländisch und ausländisch; ausländisch ohne Lehrpersonal `nein` (`schule_ohne_lehrpersonal`). |
| F2 | Fundstelle ist jetzt § 903 Satz 1 ABGB (Lesart). |
| F3 | Bei offener Ausnahme und § 3 Abs 2 oder § 6: `ohneBewilligungZulaessig`. |
| F4 | Lesart ausgewiesen: Kalenderdauer, Eingaben `dauerTage` und `dauerAufsichtTage`. |
| F5 | Die Richtlinienanforderungen sind eine Eingabe aller drei Zulassungen. |
| F6 | § 32 Abs 3 bis 6 wieder unter ‚Nicht modelliert‘, Annahmen in `Verband` und `Ausbildung`. |
| F7 | `pflichtverstossStrafrahmen` entfernt; die Sätze des § 7 einzeln als nicht modelliert. |
| F8, F9 | Fragen berichtigt. |
| F10 | Befunde umformuliert. |
| F11 | Zu weite Tags und die zwei Identitäten entfernt, mit `@nicht-modelliert`. |
| F12 | `stimmrecht` hat zwei Eingaben, Doppelrolle `offen`; Annahme beim Beitrag genannt. |
| Prüfblatt | § 19a und § 25 als nicht modelliert geführt. |

Nachtrag nach dem Review: Das Alter rechnet `Ausbildung.achtzehnVollendet` jetzt mit `Grundlagen.Datum.vollendetAmAnfang` (bei Geburt am
29. Februar im Nichtschaltjahr am 28. Februar, nicht mehr `offen`); die Funktionen nennen ihr Datum `stichtag`.

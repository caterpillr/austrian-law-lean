# Review: Bgld. LBwG 2019, zweite Gegenprüfung vor dem PR (Totenbeschau, Überführung, Anlagen, Fragen), 28. 12. 2026

Semantische Prüfung in zwei Schritten (zuerst Gesetzestext, Fragewortlaut und Signaturen mit eigenen Antworten und Grenzfällen, dann Modell). Ohne Lean-Bau. Dateien unter `AustrianLawLean/BgldLBG/` und `AustrianLawLean/Fragen/BestattungOoeBgldRest.lean` (Burgenland). Zusätzlich im RIS nachgelesen: Art. 12 des Gesetzes RGBl. Nr. 49/1868 (`NOR40021298`). Keine Rechtsauskunft.

## Klasse 1: falsche Antwort

* **K1.1** `Anlagen.fremdeZuzulassen` (`AustrianLawLean/BgldLBG/Anlagen.lean`): Der Parameter `eigenerFriedhofOderGemeindeanlage` fasst zwei Umstände zusammen. Besteht in der Ortsgemeinde kein Friedhof der Kirche der verstorbenen Person, aber eine Anlage der Gemeinde, liefert das Modell ohne Familiengrab `some false`. Art. 12 Z 2 des Gesetzes RGBl. Nr. 49/1868, auf den § 33 Abs 6 selbst verweist, sagt: „Keine Religionsgemeinde kann der Leiche eines ihr nicht Angehörigen die anständige Beerdigung auf ihrem Friedhofe verweigern: […] wenn […] ein für Genossen der Kirche oder Religionsgenossenschaft des Verstorbenen bestimmter Friedhof sich nicht befindet.“ Auf eine Gemeindeanlage kommt es dort nicht an. § 33 Abs 6 („ein […] bestimmter Friedhof oder eine Bestattungsanlage der Gemeinde nicht befindet“) lässt zudem zwei Lesarten zu (keines von beiden; eines von beiden fehlt). Vorschlag: zwei Eingaben (`eigenerFriedhof`, `gemeindeAnlage`); Familiengrab oder beides fehlt: `.ja`; beides vorhanden: `.nein`; genau eines fehlt: `.offen`. Art. 12 Z 2 im Doc-Kommentar nennen.

## Klasse 2: fehlende Bedingung oder zu sicher

* **K2.1** `Ueberfuehrung.ueberfuehrungZulaessig`, `keine_ueberfuehrung_vor_befund`: Ohne Befund immer `false`. In den Fällen des § 7 Abs 1 und 2 darf der Befund erst nach der Freigabe ausgestellt werden (§ 8 Abs 2); die Überführung zur behördlich angeordneten Obduktion liegt davor und ist vorausgesetzt (§ 12 Abs 2: „die Kosten der Überführung der Leiche in den nächstgelegenen Obduktionsraum“; § 24 Abs 4: ohne Anzeige). Auch der Abtransport nach § 5 Abs 2 liegt vor dem Befund; das steht nur bei der Frage. Vorschlag: Eingabe für diese Überführung mit Ergebnis `offen` (Wortlaut § 24 Abs 1 Satz 3 gegen § 12 Abs 2), oder mindestens beide Ausnahmefälle in Doc-Kommentar und Kopf als Wortlautfrage nennen.
* **K2.2** Vorbehalt des § 7 VStG nur halb genannt: Kopf von `Anlagen` („strafbar ist er nur, wenn er die Übertretung vorsätzlich veranlasst“), Doc-Kommentar von `auftraggeber_ohne_vorsatz_nicht` („nicht vorsätzlich veranlasst, ist nicht strafbar“) und `frage_bgld_steinmetz` („Anders, wenn Sie […] vorsätzlich veranlassen“). § 7 VStG erfasst auch, wer „vorsätzlich einem anderen die Begehung einer Verwaltungsübertretung erleichtert“. Die Aussage „nur“ ist so falsch. Vorschlag: überall „vorsätzlich veranlasst oder erleichtert“; Parameter etwa `vorsaetzlichBeigetragen`.
* **K2.3** `Ueberfuehrung.implantatEntnahmeZulaessig`: prüft nur die Person. § 22 Abs 3 Satz 1 und 2: Das Feuerbestattungsunternehmen „kann aus Sicherheitsgründen die Entfernung […] veranlassen“. Außerdem sind „operative Eingriffe an der Leiche“ nach § 14 sinngemäß wie Obduktionen zu behandeln (ausgenommen nur §§ 15, 16), was Willenserklärung oder Einverständnis verlangen könnte. `obduktionsrechtGilt` und diese Funktion sagen dazu nichts. Vorschlag: in `…BerechtigtePerson` umbenennen oder Doc-Kommentar „nur die Person; Anlass und das Verhältnis zu § 14 sind nicht geprüft“.
* **K2.4** § 43 Abs 1 (im Prüfblatt „no effect“): Am 1. Jänner 2019 bestehende Friedhofsordnungen waren „binnen zwölf Monaten“ anzupassen. `ueberdeckungGenuegt`, `ruhefristZulaessig`, `fremdeZuzulassen` (Inhalte der Friedhofsordnung nach § 33 Abs 3 und 6) antworten für 2019 so, als gälte die Anpassung schon. Vorschlag: für Stichtage im Jahr 2019 die Übergangsfrist im Kopf nennen oder eine Eingabe „alte Friedhofsordnung“ mit `offen`; Prüfblatt berichtigen.
* **K2.5** `Anlagen.bestattungNachSchliessung`: `geschlossen = false` gibt `some true`. § 31 Abs 2 Satz 1 nennt nur das Verbot nach der Schließung; dass sonst bestattet werden darf, folgt daraus nicht. Vorschlag: Ergebnis als „untersagt wegen Schließung“ benennen (`bestattungUntersagtWegenSchliessung`) oder bei offenem Friedhof `none`.

## Klasse 3: Genauigkeit

* **K3.1** `Anlagen.mehrkostenTraegtGemeinde`: § 34 Abs 4 gilt für die belegten Kühlplätze „in der Aufbahrungshalle einer Gemeinde“. Weder Signatur noch Doc-Kommentar sagen das; `false` bei freien Plätzen kommt aus dem Schweigen. Vorschlag: Doc-Kommentar „nur Halle einer Gemeinde“.
* **K3.2** `Totenbeschau.thanatopraxieZulaessig`, `einbalsamierungZulaessig`, `frage_bgld_thanatopraxie`: § 5 Abs 3 (gewaltsamer Tod oder Verdacht: unveränderte Lage „bis zur Durchführung behördlicher Erhebungen“) ist auch nach der Totenbeschau nicht geprüft. Die Antwort „Ja […] wenn alles Nötige vorliegt“ nennt das nicht. Vorschlag: im Doc-Kommentar und in der Antwort ergänzen.
* **K3.3** `frage_bgld_familiengrab`: Die Frage spricht von „Ihre Beisetzung“; § 33 Abs 6 regelt „die Beerdigung von Leichen“, nicht die Urnenbeisetzung. Vorschlag: „Ihre Beerdigung (Sargbestattung)“.
* **K3.4** `Ueberfuehrung.vermischenZulaessig`: Parameter `sammelbestattung` meint nur die Sammelbestattung nach § 20 Abs 5 (Tot- und Fehlgeburten), nicht das Sammelgrab für Urnen (§ 38 Abs 4). Doc-Kommentar ergänzen.
* **K3.5** `Ueberfuehrung`, „Nicht modelliert“: § 28 fehlt. § 28 Abs 2 erlaubt für Skelettreste eine Gebeinekiste „abweichend von § 25 Abs. 1“; `sargZulaessig` und `transportZulaessig` gelten dafür nicht.
* **K3.6** `gruft_nur_metall` („entscheidet allein“): gilt nur unter `festUndGefahrlos = true` (§ 25 Abs 1). Im Doc-Kommentar nennen.
* **K3.7** `Grab`, „Nicht modelliert“: nennt weiter „§ 32“, obwohl `Anlagen.enteignungMoeglich` § 32 Abs 2 abbildet. „§ 32 Abs 1 und 3“ schreiben.

## Klasse 4: Stil

* **K4.1** Doc-Kommentar von `Ueberfuehrung.Bestattungsrecht`: „`nein` nennt der Text keine Pflicht“, der Konstruktor heißt `keine`.
* **K4.2** `frage_bgld_thanatopraxie`: „nicht Teil des Satzes“ gehört nicht in eine Antwort an Leserinnen und Leser.
* **K4.3** `frage_bgld_ueberfuehrung`: „Abtransport zur Totenbeschau“; § 5 Abs 2 spricht vom Abtransport „vor der Totenbeschau“.

## Erledigung des Reviews vom 27. 12. 2026, nachgeprüft

| Befund | Ergebnis |
|---|---|
| K1.1, K1.2, K1.3, K1.5 | am Text bestätigt |
| K1.4 | Funktion richtig; Prosa nennt das Erleichtern nicht (oben K2.2) |
| K2.1 bis K2.8 | am Text bestätigt (zu K2.4: oben K3.6) |
| K2.9 | Kopf und Doc-Kommentare von `sargZulaessig`, `transportZulaessig` nennen § 29; `ueberfuehrungZulaessig` und `keine_ueberfuehrung_vor_befund` nicht (vom Kopf gedeckt) |
| K3.1, K3.2 | behoben (zur Formulierung: K4.2) |
| K3.3 | in `Anlagen` behoben, in `Grab` nicht (K3.7) |
| K4.1 | bewusst nicht angelegt; der Hinweis steht im Kopf |
| K4.2 | vertretbar belassen (Ausnahme: K3.1) |
| K4.3 | „Nicht modelliert“ und Frage ergänzt; `nein`/`keine` im Doc-Kommentar unverändert (K4.1) |

## Prüfblatt, „no effect“ nachgelesen

§ 4 (Auskunftspflicht) und § 10 (Aufsicht): bestätigt. § 43: nicht bestätigt, Abs 1 wirkt auf die Antworten zum Inhalt der Friedhofsordnung (K2.4).

## Erledigung

| Befund | Was gemacht wurde |
|---|---|
| K1.1 | `fremdeZuzulassen` mit getrennten Eingaben `eigenerFriedhof` und `gemeindeAnlage`; fehlt genau eines, `offen`. |
| K2.1 | Eingabe `zurBehoerdlichenObduktion`: ohne Befund `offen`; Abtransport nach § 5 Abs 2 als nicht erfasst genannt. |
| K2.2 | Überall ‚veranlasst oder erleichtert‘; Parameter `vorsaetzlichBeigetragen`. |
| K2.3 | Umbenannt in `implantatEntnahmeBerechtigtePerson`, Grenze im Doc-Kommentar. |
| K2.4 | Kopf nennt die Übergangsfrist des § 43 Abs 1 für 2019 als Grenze der Aussagen. |
| K2.5 | Umbenannt in `bestattungUntersagtWegenSchliessung`. |
| K3.1 bis K3.7, K4.1 bis K4.3 | Wie vorgeschlagen ergänzt oder berichtigt. |

# Review der Lean-Aussagen: Stadtrechte, Agrargemeinschaften, ElWOG (2. 1. 2027)

Nur Aussagen und Prosa, nicht das Recht; ohne `lake`.

## Klasse 1
1. `KrntElWOG`, `OoeElWOG`, `StmkElWOG` (`Genehmigung`/`Bewilligung`, `Strafen`): Die Modultabellen nennen `krnt_genehmigungspflicht_schwelle`, `krnt_vereinfacht_schwelle`, `krnt_erloeschen_litb`, `krnt_strafe_grossnetz`, `krnt_strafe_genehmigung`, `ooe_bewilligung_frei`, `ooe_erloeschen_frist`, `ooe_strafe_gross`, `ooe_strafe_konzession`, `ooe_strafe_mindest`, `stmk_genehmigung_pv`, `stmk_erloeschen_fristen`, `stmk_strafe_normal`, `stmk_strafe_gross`. Keiner existiert; die sechs Module und `Elektrizitaet/Erloeschen.lean` haben nur `example`, keinen Satz (auch `site/module.md`). Fix: Sätze mit diesen Namen beweisen, neu erzeugen.
2. `Fragen/ElWOGLaender.lean`: Kopf sagt "Stand 2. Jänner 2027", alle Sätze rechnen mit `⟨2026, 1, 2⟩`. 2027 gibt `bewilligungspflicht`/`genehmigungspflicht` bei erneuerbaren Anlagen `offen` (Wasserkraft, PV in `frage_ooe_wasserkraft_350kw`, `frage_ooe_pv_parkdeck`, `frage_stmk_pv_800kwp`). Ebenso die PV-Befunde in `StmkElWOG/Genehmigung.lean` ohne Datum und EABG-Vorbehalt.
3. `erloschenNachFrist` (`erledigt`), Befund in `KrntElWOG/Genehmigung.lean` ("Wer am verschobenen Werktag beginnt, ist rechtzeitig") und Beispiel in `Erloeschen.lean`: Die Verschiebung gilt als offene Lesart, `erledigt = ja` meint aber das verschobene Ende und ergibt sicher `nein`. Fix: Handlungstag als Eingabe oder Lesart mit `offen`.

## Klasse 2
4. `KrntKStR/Sitzung.lean`, `umlauf_fuenf_stimmen`: Docstring "fünf Stimmen, mit oder ohne Stimme des Bürgermeisters" widerspricht dem zweiten Teil des Satzes (stimmberechtigt, ohne seine Stimme: 5 = `nein`). "vier genügen nie" ist nur für einen Fall bewiesen.
5. `Fragen/AgrargemeinschaftStmkTir.lean`, `frage_agr_stmk_teilung_gefaehrdet`: "Ein rein privates Interesse reicht nicht" gilt laut Modulkopf nur für die Singularteilung und ist nirgends modelliert.
6. `StmkAgrG/Fristen.lean`, `umlageRechtzeitigAm`: `erklaert` wird vor dem Datum geprüft, also `nein` auch vor 2014; Docstring und Geltungsbeginn sagen `offen`. Geprüft wird zudem `rechtskraft`, nicht "ein Tag davor".

## Klasse 3
7. `stmk_teilung_hindernis_nein`: "egal was das andere Merkmal" nur für `gefaehrdet = ja` bewiesen, nicht für `abtraeglich = ja`.
8. `tir_formGemaess_ja_nur_mit_allen`: "jede geforderte Angabe", die Sammelbedingung (`sammel` → `gleichartig`) fehlt.
9. `OoeLinzStatut/Gemeinderat.lean`, Geltungsbeginn: "antworten alle Funktionen mit `none`" gilt nicht für `aufloesungW`, `beschlussfaehigW`, `vorlaufLinz`, `stadtsenatStimmberechtigt`.
10. `KrntElWOG/Genehmigung.lean`, Befund: "Vor dem rechnerischen Ende ist die Genehmigung nie erloschen" gilt nur je Regel; `erloschen` kann durch lit d oder eine kürzere Frist früher `ja` sein.
11. `KrntElWOG/Strafen.lean`, Befund "Unter 100 000 Kunden greift für die meisten Pflichten Abs 3": kein Satz, das Modell gibt `offen`; als Lesart des Wortlauts kennzeichnen.
12. `frage_stmk_stillstand_erloeschen`: Antwort nennt die Bedingung "kein anhängiger Verlängerungsantrag" (`anhaengig = nein`) nicht.

## Klasse 4
13. `stadtsenat_acht_stimmen` und `kstr_stadtsenat_acht_ohne_anspruch` entfalten nur Definitionen, stehen aber als Schlüsselsatz in Befunden/Modultabelle. `ausscheidungAntrag` ist eine Identität als `Wertung`.
14. `frage_agr_stmk_gegenleistung`, `frage_agr_stmk_ausgleichung`: "Ja" auf eine Was-/Wann-Frage. `frage_krnt_800kw_vereinfacht` ohne Docstring. Beispiel zu `KrntElWOG.erloschen`: "lit e offen", die Eingabe ist `nein`.

Keine unerfüllbaren Hypothesen, keine `Bool`-/`Wertung`-Voreinstellungen gefunden.

## Erledigung

| Befund | Was getan wurde |
| --- | --- |
| 1, 2 | Siehe Prüfbericht Elektrizitätswirtschaft: Sätze ergänzt, Fragen datiert. |
| 3 (verschobenes Ende) | `erledigt` heißt jetzt: bis zum rechnerischen Ende; dazwischen ist `offen` einzugeben. |
| 4 | Docstring berichtigt, allgemeiner Satz `umlauf_vier_stimmen_nie`. |
| 5, 6, 8 | Siehe Prüfbericht Agrargemeinschaften; Docstring des Satzes zur Zahlungsanordnung eingeschränkt. |
| 7 | `stmk_teilung_hindernis_nein` für beide Hindernisse bewiesen. |
| 9 bis 12 | Texte auf die Sätze beschränkt. |
| 13 | Als ausgewiesen gekennzeichnet oder aus der Modultabelle genommen. |
| 14 | Fragen umformuliert, Docstring ergänzt. |

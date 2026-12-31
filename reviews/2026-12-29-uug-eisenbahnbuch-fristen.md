# Review: UUG (Schiene) und EisbuchG-Verfahrensfristen

Blind gelöst, dann verglichen. Übereinstimmung: Zugkollision mit einem Todesopfer = schwerer Unfall; 20 Jahre ab Abschluss; zwei Monate mit offenem Wochenendfall; keine Anmeldung nach Fristende, keine Erstreckung. Befunde, schwerste zuerst. „bestätigt“ = per `#eval` nachgerechnet. UUG = `UUG/Sicherheitsuntersuchung.lean`, EB = `EisbuchG/Verfahren.lean`, Fragen = `Fragen/OeffisBahn1Rest.lean`.

## Schwer
1. **EB `verlaengerbar` (`.gesuch19`, `.vorlage35`): „nein“, wo das Gesetz die Verlängerung erlaubt** (bestätigt). § 42 Abs 2: „Die Verlängerung dieser Frist kann in Ansehung derjenigen Bezirksgerichtssprengel, in welchen die Anlegung neuer Grundbücher bevorsteht, auch dann bewilligt werden, wenn es sich als zweckmäßig herausstellt, …“.
   Szenario: Unternehmung hat die Verspätung verschuldet, im Sprengel steht die Grundbuchsanlegung bevor: `verlaengerbar .gesuch19 .nein = .nein`, falsch. „Nicht modelliert“ rechtfertigt das „nein“ nicht. Auch `.ja` → „ja“ übergeht Abs 1: „nicht einzuhalten vermag“.
2. **EB `widerspruchFiktiv`, Fragen `frage_bahn_widerspruch_fiktiv`: Anwendungsbereich fehlt.** § 37: „… die Bestimmungen der §§. 24, 25, Absatz 1-3; 26, …“ — § 25 Abs 4 gilt für Bahnen, die schon im Betrieb stehen (§§ 35, 36), gerade nicht. Außerdem § 25 Abs 4: nur „derjenigen Berechtigten, deren nach §. 22, Absatz 6, vorzunehmende Verständigung …“ (Personen nach § 20).
   Szenario: Betriebsbahn, verspätet verständigt: Modell „ja“, Gesetz: keine Fiktion. Die Frageantwort („Wer nicht mindestens 14 Tage … verständigt wurde“) nennt beide Grenzen nicht.
3. **UUG `verwaltungsuebertretung`, `frage_bahn_weitergabe_strafe`: kein Tatbestand.** § 27 Abs 1: „Wer diesem Bundesgesetz … dadurch zuwiderhandelt, dass er Informationen, die nach diesen Bestimmungen geschützt sind, weitergibt, …“. Eingaben sind nur `gerichtlich` und `tat`: Wer nichts getan hat, bekommt „ja“.
   Der Dateikopf behauptet zweimal eine Eingabe „geschützt“ („ist eine Eingabe des Aufrufers“, „nur durch die Eingabe ‚geschützt‘ berührt“); es gibt sie nicht. Die Frage sagt „ohne dass das Gericht zuständig ist“; das Gesetz sagt „sofern nicht eine gerichtlich strafbare Handlung vorliegt“. Die 20 000 Euro stehen in keinem Teil des Satzes.
4. **UUG Dateikopf, „Fassungen“/„Geltungsbeginn“: falsche Zusage.** „Vor diesen Tagen gibt das Modell keine Antwort (`none`)“ — `schwererUnfall`, `untersuchungPflicht`, `stoerung`, `veroeffentlichungSoll`, `berichtBis` haben kein Datum.
   Szenario 2019, Zugkollision, ein Toter: Modell „ja“; § 5 Abs 3 damals (`NOR40194195`) verlangte zusätzlich, dass die Regelung und Steuerung der Sicherheit „eindeutig betroffen sind“.
5. **UUG `SchieneVorfall.sicherheitsauswirkung`, `schwererUnfall`, `frage_bahn_sonstiger_unfall`: Merkmal verengt.** § 5 Abs 3: „… Auswirkungen auf die Regelung der Sicherheit des Betriebes der Eisenbahn, des Betriebes von Schienenfahrzeugen auf der Eisenbahn oder des Verkehrs auf der Eisenbahn oder das Sicherheitsmanagement“. Docstrings, Dateikopf-Zitat und Frage nennen nur die Sicherheit des Betriebes.
   Szenario: fünf Schwerverletzte, offensichtliche Auswirkung nur auf das Sicherheitsmanagement: Wer nach dem Docstring „nein“ eingibt oder die Frage liest, erhält „nicht schwer“; richtig ist „schwer“.
6. **EB `verstaendigungRechtzeitig` rechnet ab dem unverschobenen Endpunkt, `anmeldungRechtzeitig` lässt die Verschiebung offen** (bestätigt). § 25 Abs 4: „nicht mindestens 14 Tage vor Ablauf der Edictalfrist erfolgte“.
   Endpunkt Samstag 11.4.2026: Anmeldung am 13.4. „offen“, Verständigung am 30.3. trotzdem „nein“ und `widerspruchFiktiv … .nein = .ja`. Läuft die Frist erst am 13.4. ab, war der 30.3. rechtzeitig; richtig wäre „offen“.
7. **Fragen `frage_bahn_anmeldung_endpunkt`, Docstring falsch** (bestätigt): Er sagt, die Verschiebung „bleibt im Modell für den Tag danach offen“. Der 13.4.2026 ist ein Montag; `anmeldungRechtzeitig ⟨2026,3,2⟩ ⟨2026,4,13⟩ ⟨2026,4,14⟩ = .nein`.

## Mittel
8. **EB `nachAnschlagErworbenFestgestellt`:** § 23 Abs 1: „Dingliche Rechte, die erst an dem Tage, am welchem das Edict … angeschlagen wird, aber nach diesem Tage …“. Der Wortlaut ist verderbt und nennt den Anschlagstag selbst; Erwerb am Anschlagstag liefert `false`. Die Lesart ist weder genannt noch offen; der Dateikopf zitiert nur den Schluss.
9. **EB Dateikopf:** „Geändert wurden 2002 und 2003 nur § 53 und § 55“ ist falsch: 2003 wurde auch § 44 geändert (§ 55 Abs 3 zu „§ 44 Abs. 5 in der Fassung des Budgetbegleitgesetzes 2003“; `NOR40043973` seit 21.8.2003).
10. **UUG `wiederaufnahmeRechtzeitig`:** § 17: „innerhalb von zehn Jahren nach Fertigstellung …“. Bekanntwerden 2015 bei Fertigstellung 2020 liefert „ja“, Wiederaufnahme anzuordnen (bestätigt).
11. **UUG `aufbewahrungBis`:** § 18 Abs 2 gibt 20 Jahre nur für „Akten einer Sicherheitsuntersuchung“; „Alle anderen Akten sind 10 Jahre aufzubewahren.“ Die Eingabe fehlt: eine andere Akte über einen tödlichen Vorfall bekommt mit `true` 20 Jahre.
12. **UUG `entscheidungRechtzeitig`:** § 9 Abs 3: „entscheidet unverzüglich, spätestens aber zwei Monate …“. „ja“ prüft nur die Höchstfrist; „unverzüglich“ ist nirgends als ungeprüft ausgewiesen.
13. **EB `anmeldungRechtzeitig` (COVID):** „war … gehemmt (§§ 1 und 2 1. COVID-19-JuBG)“ steht als Tatsache da; das Gesetz gehört nicht zu den gelesenen Quellen und fehlt unter „Befunde“/„Geltungsbeginn“. Belegen oder als Annahme kennzeichnen.

## Klein
14. EB „Befunde“, zweiter Punkt („nach Verschiebung … nicht allein wegen eines Wochenendtags“) ist unverständlich und durch keinen Satz gedeckt.
15. EB `recursEnde`: § 43 Abs 3 (Recursbestimmungen „im Verfahren außer Streitsachen“) wird nicht erwähnt, obwohl er für die Rechnung maßgeblich sein kann.
16. EB „Rechtsprechung“: „gibt es keinen Treffer“ bei nur rund zur Hälfte gelesenen Treffern; „in den gelesenen“ ergänzen.
17. UUG: Der Docstring „Ein Unfall bei fünf Schwerverletzten, aber vier, …“ ist sinnlos (gemeint: vier Schwerverletzte).

## Erledigung

| Fund | Erledigung |
| --- | --- |
| 1 (§ 42: Abs 2, ohne Verschulden) | `verlaengerbar`: `.gesuch19`/`.vorlage35` jetzt `oder verschuldenFrei offen`; Beispielsatz angepasst |
| 2 (§ 25 Abs 4 nur Berechtigte nach § 22 Abs 6; § 37 für Bahnen im Betrieb) | `widerspruchFiktiv` hat den Parameter `verpflichtet`; Frage 3 und Befunde angepasst |
| 3 (Verwaltungsübertretung ohne Tat, „geschützt“ ohne Eingabe) | `verwaltungsuebertretung` hat `tatVorliegt`; Frage 4 neu formuliert; Kopf korrigiert |
| 4 (Datum bei den Begriffen) | `schwererUnfallZum` mit Fassungsdatum; Kopf beschreibt, welche Funktionen datiert sind |
| 5 (Alternativen § 5 Abs 3) | `sicherheitsauswirkung` nennt Betrieb, Schienenfahrzeuge, Verkehr und Sicherheitsmanagement |
| 6 (Verständigung ohne Verschiebung des Endpunkts) | `verstaendigungRechtzeitig` rechnet beide Enden des Ablaufs |
| 7 (Frage 1: Tag danach offen) | Antwort und Befund neu: am Montag keine Verschiebung, am Tag danach `nein` |
| § 23 am Anschlagstag | `unberuecksichtigt` gibt `offen` am Anschlagstag |
| § 17 Kenntnis vor Fertigstellung | `offen` |
| § 9 „unverzüglich“ | im Docstring benannt, nicht gerechnet |
| § 18 Akten, die nicht Untersuchungsakten sind | im Docstring benannt |
| COVID-Hemmung ohne Quelle | Kopf und Docstring sagen, dass der Gesetzestext nicht im RIS-Abruf gelesen ist |
| Klein 14 bis 17 | Befunde, Rechtsprechung (in den gelesenen Treffern), § 44-Hinweis, Docstring Schwerverletzte korrigiert |

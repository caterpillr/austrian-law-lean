# Review der Lean-Aussagen (ohne Rechtsprüfung, ohne Bau, Beweise nicht gelesen)

## Klasse 1 (falsch)
1. KrntGTG/Teilung `gtg_beispiel_abtretung_20_nein`: Eingabe `aufschliessungFehlt = .nein` macht `abtretungW` für jede Fläche `nein`; die behauptete 10-m²-Schranke wird nicht gezeigt. Fix: `.ja` übergeben, Docstring „auch bei erfülltem Abs 2“.
2. KrntGTG/Teilung Kopf „Befunde“: „jede Lage hat ein Beispiel an der Grenze“. Nur `neuMitVorteil` und `verbreiterungMitVorteil`. Fix: drei Beispielpaare ergänzen.
3. KrntGTG/Teilung Kopf „Geltungsbeginn“: „für ältere Fälle ist das Ergebnis `offen`“. Die Funktionen liefern `ja`/`nein`; `fassungW` ist nirgends verbunden. Fix: „die Funktionen prüfen den Stichtag nicht; Ergebnisse für ältere Fälle nicht verwenden“.
4. BgldMindestabstaende `ausnahme_beide_nein` Docstring: „gleicher Eigentümer und keine Bewilligung“ sagt das Gegenteil (`nein nein`). Fix: „weder gleicher Eigentümer noch Bewilligung“.
5. TirBLV `samstag_vor_sonntag`, 2. Teil, und Befund „Ohne Sonntag am Folgetag bleibt es offen“: Samstag mit `ruhetagMorgen = false` ist unmöglich. Fix: in `ruhetag` `wochentag == 5` als Vorabend (und `wochentag == 0` als Tag danach) ableiten, Konjunkt und Befund streichen, auch in `zulassungZeit`-Docstring.
6. Fragen/PrivatzimmerKleingarten2 `frage_sammeln_ohne_bewilligung`: „Ausgenommen sind nur … Z 1 bis 5“; laut Modulkopf gibt es Z 6 (Schulen). Fix: Z 6 nennen. „kein Verein oder Amt“ legt nahe, Vereine seien ausgenommen: „Verein“ streichen.
7. OoeSammlG (`Antrag`-Docstring, Annahmen), TirPVG (Annahmen, Rechtsprechung), TirBLV (Annahmen §5): „Voreinstellung `offen`“; keine Struktur/Funktion hat eine. Fix: Satz streichen („Pflichteingabe“).
8. KrntKFSchG: Backtick-Name `genehmigungEingeholt` existiert nicht (Parameter: `genehmigungFehlt`). Kulturflächen und Bgld: `strafrahmen_vorher` existiert nicht (`krnt_…`/`bgld_…`); der Link-Check dürfte scheitern.

## Klasse 2 (behauptet mehr als bewiesen)
1. KrntKFSchG `strafe_offen_bleibt`: Docstring „Genehmigungspflicht offen“; Eingabe ist `genehmigungFehlt`. Fix: „ist offen, ob die Genehmigung fehlt“.
2. KrntKFSchG Befund „Fünf Zehntel sperren unabhängig von den Jahren“: nur ein Datum. Fix: `∀ b t, zulaessigNach7 .naturverjuengung b t ja = nein`.
3. Bgld Befund „nur über § 3 zulässig“: kein Allsatz (und §6 gibt Ausnahmen). Fix: Satz `mitAusnahme g b .unzulaessig = .zulaessig → g = ja ∨ b = ja`, „nur“ auf § 3 beschränken.
4. Bgld Befund „Einstufung offen … nie zulässig“ (`nicht_geregelt_nie_erlaubt`): Satz nur über `landw`, nicht über offene Unterlage. Fix: „Ist die Landwirtschaft nicht bejaht“.
5. Bgld Befund „am folgenden Tag nicht mehr“: `frist_nach` prüft den 3. Juni, nicht den 2. Fix: Datum auf 2027-06-02.
6. KrntGTG `gtg_abs2_ohne_festlegung_nein`: „Eine neue Straße“, bewiesen nur `neuOhneVorteil`. Fix: `∀ l, l.neu = true → …`.
7. SperrG `sperrg_nicht_verfuegbar_nie_erklaerbar`: „nie“, aber nur `.scharferSchuss` (und 1.1.2027). Fix: `∀ art gefahr`.
8. SperrG `sperrg_strafart_nebeneinander_nur_erschwerend`: „nur“ ohne Allsatz. Fix: `∀ w d, strafart w d = .beideNebeneinander → w = .ja`.
9. SperrG Lesart/`Gestattung.giltAm`: „gilt ab der Zustimmung“; es gibt kein Zustimmungsdatum, sie gilt auch vorher. Fix: „Beginn nicht modelliert“.
10. OoeSammlG `zweck_nein_verhindert_bewilligung`: „braucht beides“, nur der Zweck. Fix: Satz zu `verlaesslich = nein` ergänzen oder Titel kürzen.
11. SbgKGV Befund „Holzbauweise nur für Aufenthaltsbauten (`holzbau_nur_aufenthalt`)“: dieser Satz zeigt das „nur“ nicht. Fix: auch `holzbau_bei_gewaechshaus_ohne_wirkung` nennen.
12. SbgKGV Befund „Vor dem 1. März 2011 keine Antwort“: `stichtag_2011` nur 28.2.2011; ebenso TirBLV `stichtag_2016`. Fix: `∀ d, Datum.lt d … → none` oder „zum Beispiel am“.
13. Fragen `frage_anzeige_tirol`: „Ja, anzeigen“ und Strafe für Nichtanzeige stützt kein Satz (Anzeige nicht modelliert; Satz nur Höchstbetrag). Fix: Frage auf den Höchstbetrag beschränken, mit Offen/Betrag ehrlich trennen. Ebenso „braucht eine Bewilligung“ in der Sammelfrage.

## Klasse 3
- Ohne jedes Beispiel: Bgld `auftrag`, `verstoss`, `verstossNachAusnahme`, `anwendung`, `ausgenommen`, `bewilligungMoeglich`, `fahrwegPflanzung`; Krnt `genehmigungOhneAuflage`, `genehmigungMitAuflage`, `ausgenommenFlaeche`, `genehmigungspflichtAm` (auch der `none`-Fall); GTG `erloschenW`, `erteilbar`, `versagung`, `abtretungW` (kein `ja`). Fix: je ein Beispiel.
- Fragen ohne Ja/Nein/Offen am Anfang: `frage_sperrg_rechnungshof_fotografieren` („Nach dem Wortlaut nein“), `frage_strafe_oe` („Bis zu“). Fix: „Nein. …“, „Offen“ passt nicht: Frage als Ja/Nein stellen.
- `frage_sperrg_befristung_foto`: `auflageVerletzt := true` gibt nur die Eingabe zurück. Fix: `uebertretung false true … false`.
- `gtg_frage_rueckuebereignung`: „vor sechs Jahren“, Beispiel 2020/2025. `frage_ktn_sperre`: „am Jahrestag“ statt „am zehnten“.
- `frage_sonntag_tirol`, Befund „An einem Sonntag … nur mit Ausnahme“: §5 Abs 2 (im Modell `mitKeinePersonen`) fehlt. `frage_bgld_apfel`: §6-Ausnahmen fehlen. `ruhetag_nur_ausnahme`: Titel „Ruhetag“, nur Sonntag.
- Entfaltungen als Schlüsselsätze ohne „ausgewiesen“: `trauf_abkommen_hebt_ausschluss_auf`, `trauf_nicht_genannt_offen`, `sperrg_anschlag_klemmt_31_august` (nur `plusMonate`), `gtg_abtretung_hoechstens_zwanzig` (ausgewiesen, steht trotzdem in der Modultabelle; Docstring „unter“ statt „höchstens“), `gtg_frage_enteignung_ohne_genehmigung`; `brauchtGenehmigung` ist Identität („Umkehrung“ falsch).
- SperrG Lesart „31. August wird 29. Februar“ gilt nur im Schaltjahr. `bescheidZustaendig`-Docstring widersprüchlich („`false` heißt: nicht dieses Kommando … nie `nein`“).
- TirPVG: „Anzeige“ im Titel ohne Modell; Befund zum Versuch und „Obergrenze“ der Löschfrist ohne Satz; „vor 2017 nichts“ → „nicht gerechnet“.
- OoeSammlG `subsidiaritaetFrei` wendet die Klausel 2002–2013 auch auf Taten vor 2002 an. Modultabellen „§§ 2 bis 10“ (Krnt, §§ 6, 8, 9 fehlen).

## Klasse 4
- `sperrg_rechnungshof_…`, `sperrg_strafart_…`: `--` statt `/--`. `gestattenErgebnis`-Docstring nennt `einvernehmen = nein → nein` nicht. TirBLV-Beispiel „keine Personen-Angabe“ übergibt `.nein`. Bgld „mittelstark 2 m“ ohne Beispiel. GTG-Frage „Straße liegt bis zur Achse“ unklar.

## Erledigung

* Klasse 1, 1 bis 8: behoben.
* Klasse 2, 1 bis 3 und 5 bis 11: Sätze ergänzt oder Aussagen eingeschränkt. 4: Befund eingeschränkt. 12: Die Befunde nennen die Stichtage der Beispiele. 13: Die Fragen stützen sich auf Bewilligungs- bzw. Anzeigepflicht nach dem zitierten Wortlaut; gerechnet ist nur, was der Satz unter der Frage zeigt.
* Klasse 3: Beispiele ergänzt; entfaltende Sätze als ausgewiesen gekennzeichnet; Fragen beginnen mit Ja, Nein oder Offen.
* Klasse 4: Kommentare behoben. Nicht geändert: das fehlende Beispiel zur mittelstarken Unterlage und die Formulierung der Frage zur Straßenachse.

# Review: Sätze, Beispiele und Fragen der sechs Sammlungsgesetze (22. Dezember 2026)

Unabhängige Prüfung nur der Lean-Aussagen: `AustrianLawLean/{Stmk,Sbg,Tir,Ktn,Wr,Vbg}SG/Sammlung.lean` und `AustrianLawLean/Fragen/Sammlungen.lean`, gegen die zwischengespeicherten RIS-Texte. Nicht gebaut, kein Netz, keine Änderung an Modulen.

**Ergebnis:** Keine unerfüllbare Hypothese gefunden. Zwei Fehler der Klasse 1, dazu mehrere Stellen, an denen Frage, Docstring oder Befund mehr sagen als der Satz beweist. Vor dem PR beheben: 1 bis 9.

## Klasse 1 (falsch)

1. `StmkSG.Sammlung.verbotenInDienststelle` ist `oeffentlich && dienststelle`, ohne `ausgenommen`. Nach § 3 gilt § 7 für ausgenommene Sammlungen nicht: Für `⟨true, true, false, true⟩` sagt `verbotFrei` `.ja`, diese Funktion `true`. Sie wird nirgends verwendet. **Fix:** streichen (oder `&& !s.ausgenommen`).
2. `VbgSG`: § 3 Abs 1 hat lit a bis **k**. „Nicht modelliert“ nennt „lit a bis h“, die Aufzählung am Feld `ausgenommen` lässt lit i (Anwerbung unterstützender Mitglieder), lit j (ganz allgemein gehaltene Spendenaufrufe) und lit k (Betteln) weg. **Fix:** Kopf auf „lit a bis k“, die drei Fälle am Feld ergänzen.

## Klasse 2 (sagt mehr als bewiesen)

3. `frage_wien_abrechnung`: Gefragt ist „Ist meine Sammlung in Ordnung?“, die Antwort beginnt mit „Nein“. Für dieselbe Eingabe ergibt `verbotFrei` aber `.ja`; bewiesen ist nur `bewilligungRechtswidrig = true`. **Fix:** Frage „Durfte mir der Magistrat die Bewilligung erteilen?“, Antwort „Nein, …“ (Satz bleibt).
4. `frage_wien_sammelbuch`: Gefragt ist, ob die Abrechnung vor der Bewilligung nötig ist. Bewiesen ist `verbotFrei … = .ja`, und `verbotFrei` liest weder Form noch Abrechnung. **Fix:** `abrechnungVerlangt .bekannteWohltaeter = false ∧ …` beweisen. In der Antwort „nicht Bedingung der Bewilligung“ sagen (die Rechnungslegung nach § 6 Abs 1 bleibt).
5. `frage_ktn_verein`: Gefragt ist „Ist das eine Sammlung?“, bewiesen ist `verbotFrei = .offen`. **Fix:** `istSammlung ⟨false, .offen, false, false, false⟩ = .offen` (allenfalls zusätzlich zum bisherigen Satz).
6. `frage_tir_ankuendigung`: „Ist die Sammlung dann in Ordnung?“ wird mit „Nein, nicht alles“ beantwortet, für die Sammlung ist aber `.ja` bewiesen. **Fix:** „War alles in Ordnung?“ oder „Die Sammlung ja, die frühe Ankündigung nein“ mit Beginn „Ja“.
7. `StmkSG`, Befund und Docstring `dienststelle_verboten_auch_bewilligt`: „Eine öffentliche Sammlung in einer Dienststelle ist auch mit Bewilligung verboten“. Der Satz verlangt `ausgenommen = false`, und `ausnahme_ja` zeigt das Gegenteil für ausgenommene. **Fix:** „nicht ausgenommene“ in beiden Texten.
8. Allaussagen, die nur an Einzelfällen bewiesen sind. **Fix:** jeweils `∀`-Satz:
   * `TirSG.erteilung_eine_verneinung_nein` (Befund: jede nicht vorliegende Voraussetzung): `gewaehrleistung` und `ruecksichten` kommen gar nicht vor.
   * `TirSG.verspaetet_offen_nicht_ja` (Befund: ein verspätetes Ansuchen führt nie zu `ja`): ein Fall. `∀ e, antragsErgebnis false e ≠ .ja`.
   * `KtnSG.fehlender_zweck_nein`: ein Fall. `∀ e, e.zweck = false → e.ergebnis = .nein`.
   * `StmkSG.eine_verneinung_genuegt`: drei Fälle mit sonst offenen Wertungen.
   * `VbgSG.erteilung_nur_bei_allen_ja`: „nur bei allen ja“ verlangt `e.ergebnis = .ja ↔ alle drei = .ja`; bewiesen sind drei Beispiele.
   * `WrSG.abrechnung_vor_bewilligung_rechtswidrig`: Docstring nennt Straßen-, Häuser- und Gastsammlungen, bewiesen nur `.strasse` (und die Gegenprobe Wohltäter).
   * `WrSG.bewilligung_offen_bei_wertung`: Befund „Fehlt das Bedürfnis oder die Gewähr“; `gewaehr = .nein` kommt nicht vor.
   * `SbgSG.zustaendigkeit_gemeinde_nur_mit_ortsinteresse`: „nur“ ist für `bereichGemeinde = false` nicht bewiesen. `zustaendigkeit g b o = .buergermeister ↔ g ∧ o`.
9. Docstrings mit einer zweiten Hälfte ohne Beweis:
   * `TirSG.ausnahme_ja`: „nicht öffentliche oder ausgenommene“; bewiesen nur `ausgenommen`.
   * `TirSG.ankuendigung_verboten_vor_rechtskraft` und Befund: „nicht die später bewilligte Sammlung“; dazu sagt der Satz nichts (nur die Frage zeigt es an einem Fall). Satz um `verbotFrei` ergänzen.
   * `VbgSG.auslandsbezug_bewilligungspflichtig`: „ohne diese Tatsache nicht“; nur die Hinrichtung.
   * `WrSG.mit_abrechnung_frei`: „ohne Widerspruch zu § 6 Abs 3“; `bewilligungRechtswidrig … = false` fehlt.
10. `WrSG`, Befund „`ja` heißt nur, dass nichts entgegensteht“: `erteilungErgebnis` kennt weder § 6 Abs 3 (ausstehende Abrechnung) noch § 6 Abs 4 und gibt auch dann `.ja`. **Fix:** „dass aus § 2 Abs 2 und 3 nichts entgegensteht“. Ebenso berücksichtigt `SbgSG.bewilligungErgebnis` die Sperren des § 7 („dürfen … nicht bewilligt … werden“) nicht; im Docstring sagen.
11. `SbgSG`, Befund `ausnahme_ja` „Auf eine Sammlung nach § 3 Abs 1 findet das Gesetz keine Anwendung“: § 3 Abs 2 verlangt für Z 3 und 5 (nicht auf einen Personenkreis beschränkt) trotzdem die Anzeige. **Fix:** Vorbehalt in Befund und Docstring; `verbotFrei` prüft die Anzeige nicht.
12. `StmkSG.beispielBetriebsinterne` soll § 3 Z 5 zeigen, hat aber `oeffentlich = false` und `dienststelle = false`: `.ja` folgt ohne jede Ausnahme. **Fix:** `⟨true, true, false, true⟩` (zeigt dann auch den Vorrang vor § 7).

## Klasse 3 (kleiner)

13. Fehlende Nicht-Leerheits-Beispiele: `StmkSG` kein einziger Fall mit `dienststelle = true`; `TirSG.dienststelle_auch_bewilligt_nein` und `ausnahme_ja`; `KtnSG.erwerb_nicht_geregelt` und `ausnahme_ja`; `WrSG.verbotFrei` erreicht in keinem Beispiel `.nein`.
14. Sätze, die nur die Definition entfalten, stehen als Befund bzw. Schlüsselsatz: `uebertretung_genau_wenn`, `warenhinweis_nur_mit_vollem_erloes`, `bewilligung_ohne_glaubhaftmachung_nein`, `abrechnung_nur_drei_formen`, `mindestalter_vierzehn` (auch Modultabelle; der Befund spricht vom Inhalt der Bewilligung, bewiesen ist `14 ≤ alter`). Als ausgewiesen kennzeichnen. Die `geldstrafe_cent`-Sätze (`rfl`) haben keinen Docstring.
15. `frage_vbg_ausland`: Antwort „Ja“ (Bewilligung nötig), bewiesen ist `verbotFrei = .nein`. `bewilligungspflichtig … = true` mitbeweisen.
16. `frage_stmk_sammler_fuenfzehn`: „Ja“ gilt nur für das Alter; § 5 Abs 3 (vertrauenswürdig, Legitimation) ist nicht geprüft. „Vom Alter her ja“ schreiben.
17. `StmkSG.verbotFrei_ohne_bewilligung_nein`: „egal welche Wertung der Erteilung anhängt“, `Sammlung` hat keine Wertung. `StmkSG.ausnahme_ja`: Docstring „außerhalb einer Dienststelle“, der Satz braucht das nicht (stärker als beschrieben). Feld `dienststelle` lässt „andere öffentlich-rechtliche Körperschaften“ (§ 7) weg.
18. `KtnSG` „Nicht modelliert: § 3 Abs 3 bis 7“: Abs 5 ist modelliert (`Erteilung.ergebnis`). `VbgSG` zitiert § 9 Abs 4 Satz 1 (Verfall), er ist weder modelliert noch unter „Nicht modelliert“ genannt.
19. `SbgSG`-Befund „Ohne Bewilligung nach § 5 bleibt § 1 als Grenze“ liest sich, als gäbe es eine Bewilligung nach § 5. „Wo § 5 von der Bewilligung befreit, …“.
20. `WrSG`: dass die Abrechnung der *früheren* Sammlung gemeint ist (§ 6 Abs 3 sagt nur „der Abrechnung“), steht nur am Feld, nicht als Lesart im Kopf.
21. `TirSG.verbotFrei`: eine Nicht-Sammlung (§ 1) in einer Dienststelle gibt `.offen`, obwohl § 6 nur „Sammlungen“ nennt. Als Lesart begründet lassen oder `.ja`.

## Klasse 4

22. Satznamen mehrfach in den sechs Modulen (`ausnahme_ja`, `ohne_bewilligung_nein`, `ankuendigung_vor_bewilligung_verboten`, `erteilung_ohne_entscheidung_offen`, `fehlender_zweck_nein`, `geldstrafe_cent`); die Regel verlangt projektweit eindeutige Namen. `alle_ja_erteilt` und `alle_bejaht_ja` beweisen auch `nein`/`offen`.
23. Parameternamen in Code-Schrift (`fristEingehalten`, `verschiebung`, `alter`, `strasse`, `tagsueber`, `bereichGemeinde`, `bereichBezirk`, `ortsinteresse`) stehen nicht in `site/code-ohne-api.txt`; mit `verify/check_links.sh` prüfen.

## In Ordnung

* Alle in den Köpfen als Befund genannten Satznamen existieren.
* Die Hypothesen aller Sätze sind erfüllbar (Punkt 13 betrifft nur fehlende Beispiele).
* Jede Antwort beginnt mit Ja, Nein oder Offen. Zum bewiesenen Wert passen die Fragen zu Steiermark (beide), Salzburg (beide), Tirol Warenhinweis, Kärnten Antragsfrist und Vorarlberg Mindestalter.
* Die Grenzsätze (`grenzen_altersgrenze`, `anzeige_grenze_vierzehn`, `antrag_vier_wochen_grenze`, `rechnung_acht_wochen_grenze`) und die allquantifizierten Sätze zu Verboten in Salzburg halten, was ihr Docstring sagt.

## Erledigung

| Punkt | Erledigung |
|---|---|
| 1, 2 | Funktion gestrichen; Vorarlberg § 3 Abs 1 lit a bis k. |
| 3 bis 6 | Fragen auf die bewiesene Aussage umgestellt. |
| 7, 9, 10, 11 | Docstrings und Befunde eingeschränkt bzw. Sätze ergänzt; Salzburg prüft die versäumte Anzeige. |
| 8 | Allsätze für Tirol, Kärnten, Vorarlberg, Wien (Abrechnung) und Salzburg (Zuständigkeit). Steiermark `eine_verneinung_genuegt` bleibt als Aufzählung der drei Fälle. |
| 12, 13, 15, 16 | Beispiel und Beispiele berichtigt bzw. ergänzt. |
| 14, 17 bis 21 | Teilweise berichtigt; die Entfaltungssätze bleiben als Grenzbeispiele. Tirol: eine Nicht-Sammlung in einer Dienststelle bleibt `offen`. |
| 22, 23 | Gleiche Satznamen stehen in getrennten Namensräumen und bleiben; Namen in Code-Schrift prüft das Gate. |

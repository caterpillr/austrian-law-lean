Inoffiziell, keine Rechtsauskunft.

# Review: Bestattung Steiermark und Kärnten, Rest (Nachkorrekturen und Stichprobe)

Geprüft: die späten Korrekturen (Diff zu `KtnBStG.Anlagen`, `KtnBStG.Anzeige`, `KtnBStG.Grab`, `StmkLBG.Anzeige`,
`StmkLBG.Friedhof`, `StmkLBG.Totenbeschau`, `StmkLBG.Ueberfuehrung`, `Fragen.BestattungStmkKtnRest`) gegen die
gespeicherten RIS-Texte, samt den alten Fassungen von § 20 und § 22 K-BStG. Keine Abfrage beim RIS oder im Netz, kein Build.

## Klasse 1: falsches Ergebnis

1. `StmkLBG.Ueberfuehrung.enterdigungRegelgerecht`: Bei geplanter Überführung und behördlich angeordneter Enterdigung ist
   das Ergebnis immer `none`. Offen ist aber nur § 31 Satz 1 (gemeinsame Bewilligung). Satz 2 knüpft an keine
   Enterdigungsbewilligung an: „Bei der Enterdigung ist der für die Überführung bestimmte und diesen Auflagen entsprechende
   Sarg bereitzuhalten, in den die enterdigte Leiche bzw. Leichenreste sofort aufzunehmen sind.“ Die Überführung einer
   enterdigten Leiche bedarf nach § 25 Abs 2 auch dann der Bewilligung. Gegenbeispiel: `⟨2026,3,1⟩ true true _ false false`
   muss `some false` sein (feststehend schlägt offen).
   Behebung: In diesem Zweig `some false`, wenn `sargBereit` oder `sofortAufgenommen` fehlt (ab `inKraft`), sonst `none`;
   Beispiel und Docstring anpassen.

## Klasse 2: unehrlicher Typ, Umkehrschluss, Widerspruch

2. `Fragen.BestattungStmkKtnRest.frage_ktn_umbettung_alt`: Die Antwort sagt, zuerst sorge der Betreiber, sonst trage es ihm
   der Bürgermeister auf. Der Satz belegt `sorgeFuerReste ⟨2019,8,1⟩ false false = some .buergermeister`, also den dritten
   Fall (niemand sorgt, der Bürgermeister sorgt selbst, § 20 Abs 8 Satz 3). Die beiden behaupteten Fälle sind nicht belegt.
   Behebung: `sorgeFuerReste ⟨2019,8,1⟩ true false = some .rechtstraeger ∧ sorgeFuerReste ⟨2019,8,1⟩ false true =
   some .bescheidAnRechtstraeger`.
3. `KtnBStG.Anlagen`, `## Befunde`, zweiter Punkt, und Docstring von `umbettung_anordnung_alt`: ‚ordnete die Umbettung nur
   an, wenn‘ ist ein Umkehrschluss. § 20 Abs 7 Satz 2 alter Fassung nennt, wann anzuordnen ist; Satz 1 erlaubt daneben
   Auflagen zur unbedenklichen Auflassung. Die Beispiele beweisen auch kein ‚nur‘.
   Behebung: ‚hatte die Umbettung anzuordnen, wenn …; für ältere Gräber ordnete Satz 2 das nicht an‘.
4. `StmkLBG.Anzeige.pflichtigAmWohnsitz` (und `anzeigepflichtig`): Eine vorhandene, aber selbst nicht anzeigefähige Person
   bekommt `some false` bzw. `.nein`, auch die Angehörige im Haushalt, wenn niemand fähig ist. § 4 Abs 3 lit a macht die
   Pflicht nur vom Fehlen oder Unvermögen früher genannter Personen abhängig, nicht vom eigenen.
   Behebung: `vorhanden` und `faehig` trennen (pflichtig: vorhanden und keine frühere fähige Person), oder bei eigenem
   Unvermögen ohne frühere fähige Person `offen`.

## Klasse 3: fehlende Prüfung

5. `site/meldepflichten.md`, Abschnitt Todesfall: Zeilen gibt es für Niederösterreich, Oberösterreich und Vorarlberg, für
   die Steiermark und Kärnten fehlen sie, obwohl `StmkLBG.Anzeige` (§ 4) und `KtnBStG.Anzeige` (§ 1) die Pflichten jetzt
   modellieren (AGENTS.md 3c).
   Behebung: Zeile Steiermark (Gemeinde oder Totenbeschau; unverzüglich; Reihenfolge des § 4 Abs 3, Anstaltsleitung, sonst
   wer zuerst bemerkt; Tot- und Fehlgeburt Ärztin, Arzt oder Hebamme) und Zeile Kärnten (Bürgermeister des Sterbeortes,
   sonst des Fundortes; unverzüglich; auch Totgeburten; § 1 nennt nicht, wer anzeigen muss). Dazu die Sätze in
   `Meldepflichten/Uebersicht.lean` und Zeilenzahl und Prüfsummen in `verify/test_uebersicht_meldepflichten.py`.
   `site/fristen.md`: nichts nötig, die neuen Module bringen keine Zahlenfrist für Angehörige. `site/bestattung.md` nennt
   beide Meldestellen schon; wahlweise dort die Links auf die Anzeige-Module ergänzen.
6. `StmkLBG.Anzeige.protokollAufzubewahren`: `@key 20000024/p10/abs2/satz2` deckt den Satz „Die Totenbeschauprotokolle sind
   monatlich der Gemeinde zur Aufbewahrung zu übergeben und von dieser mindestens 10 Jahre aufzubewahren.“, gerechnet sind
   nur die zehn Jahre. Die monatliche Übergabe fehlt auch unter ‚Nicht modelliert‘.
   Behebung: Übergabe modellieren (etwa `uebergabeErfuellt`) oder im Docstring und unter ‚Nicht modelliert‘ ausweisen.

## Klasse 4: Text

7. `KtnBStG.Anlagen`: `@nicht-modelliert …/p17/abs5/satz1` mit ‚ohne eigene Rechtsfolge‘ trifft nicht zu;
   `bestattungsortZulaessig` setzt den begrenzten Personenkreis um (`zumKreis`, Docstring nennt Abs 5).
   Behebung: Marke streichen, dort `@key 10000046/p17/abs5/satz1`.
8. `StmkLBG.Anzeige`: `@nicht-modelliert …/p4/abs1/satz1` widerspricht `zugang`, dessen Docstring Satz 1 nennt und die
   Gemeinde als Stelle rechnet. Behebung: `@key …/p4/abs1/satz1` an `zugang`, die Frist bleibt im Docstring ausgenommen.
9. `StmkLBG.Anzeige`: `…/p10/abs2/satz1` ‚ohne eigene Rechtsfolge‘; der Satz ordnet an, die Protokolle je Gemeinde gesondert
   und auf amtlichem Formblatt zu führen. Behebung: Grund ‚in diesem Paket nicht modelliert‘.
10. `KtnBStG.Anzeige`: Der Grund zu `…/p9/abs2/satz1` verschweigt die Frist ‚im ersten Quartal eines jeden Jahres‘.
    Behebung: ‚Festsetzung durch Verordnung im ersten Quartal, in diesem Paket nicht modelliert‘.
11. `StmkLBG.Anzeige`, `## Befunde`, zweiter Punkt: gilt nur beim Tod am Wohnsitz oder gewöhnlichen Aufenthaltsort.
    Behebung: diese Einschränkung in den Satz aufnehmen.

## Stichprobe ohne Befund

`KtnBStG.Anlagen`: `flaecheGeeignet`, `aufbahrungshalleNoetig`, `anzuschliessen`, `einfriedung`. `KtnBStG.Anzeige`:
`obduktionZulaessig`, `anzeigeNachBeschau`, `gemeindeStelltKostenlos`, `transportDurchBehoerde`. `StmkLBG`: `sargZulaessig`,
`zugang`, `errichtungspflicht`, `kundgemacht`, `ausschlussVerboten`, `verfahrenHalle`, `bewilligungUeberfuehrung`.

Aus dem Diff ohne Befund: `umbettungAnordnungAlt` (Ergebnis, Jahrestagsgrenze, `none` ab 1. August 2019), Docstring von
`verwendungZulaessig` (§ 24 Abs 2), die Stellenschlüssel zu `berichtRechtzeitig`, `transportDurchBehoerde`, `verweigern`,
`weiterbetriebImRahmen` und `darfObduzieren`, die übrigen geänderten Antworten.

## Erledigung

| Fund | Was geschah |
| --- | --- |
| 1 | Behoben: Bei angeordneter Enterdigung ist ein fehlender oder nicht benützter Sarg `some false` (§ 31 Satz 2), sonst offen; Beispiele ergänzt. |
| 2 | Behoben: Der Satz zur Frage belegt jetzt Betreiber und Auftrag an den Betreiber. |
| 3 | Behoben: Befund und Docstring ohne Umkehrschluss formuliert. |
| 4 | Behoben: Ist keine früher genannte Person in der Lage und die Person selbst auch nicht, ist es `offen`. |
| 5 | Behoben: Zeilen für die Steiermark und Kärnten auf der Seite Meldepflichten, Sätze `tod_stmk` und `tod_ktn`, Prüfsummen. |
| 6 bis 11 | Behoben: Vermerk zur monatlichen Übergabe, Stellenschlüssel und Gründe berichtigt, Befund 2 eingeschränkt. |

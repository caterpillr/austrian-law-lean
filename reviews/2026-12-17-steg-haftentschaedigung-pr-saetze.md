# Review StEG (Haftentschädigung): Lean-Aussagen (17. 12. 2026)

Reviewer: Claude-Subagent (Gemini nicht verfügbar)

Gegenstand: `AustrianLawLean/StEG/Anspruch.lean`, `Hoehe.lean`, `Verfahren.lean`, `AustrianLawLean/Faelle/Haftentschaedigung.lean`, `AustrianLawLean/Fragen/Haftentschaedigung.lean`. Geprüft nach dem Auftrag nur die Sätze und Beispiele (leere Voraussetzungen, Entfaltungen als Befund, Namen und Docstrings gegen Aussage, Scheinparameter, Wertung zu Bool, Voreinstellungen, Befunde ohne Satz, Mutationsfestigkeit). Offline, nur durch Lesen; kein Build, kein RIS. Alle Funde stehen im Quelltext nachgeprüft. Bezeichner in den Zitaten der Befunde existieren alle.

Positiv vorweg: Keine verdrehte Ungleichung, keine unerfüllbare Hypothese (jede Hypothese hat ein Beispiel, etwa `grenze_rechtskraft`, `beispiel_bindung`), keine `Bool := true/false`-Voreinstellung (nur `gesetzwidrig : Wertung := .offen`), keine Wertung wird über `== .ja` zu Bool gepresst, `Aufforderung.hinreichend` ist Pflichtfeld. Die Rechnungen der Fälle und Fragen sind nachgerechnet und stimmen (120 Tage minus 20 gleich 100; 40 Tage Hemmung vom 1. 10. bis 10. 11. 2026 gleich Ende am 25. 10. 2029; 90 Tage Hemmung vom 1. 12. 2028 gleich 10. 4. 2029).

## Klasse 1: Verdrehte Ungleichungen und falsche Rundung

Keine.

## Klasse 2: Direkte sachliche Widersprüche

Keine.

## Klasse 3: Überzogene Behauptungen und nicht mitbewiesene Teile

**3.1 Befund „Mitverschulden nie bei Verletzung“ lässt die Haftart weg.**
`Anspruch.lean` Z. 60: „Mitverschulden ist bei Verletzung des Art 5 EMRK oder des PersFrBVG nie zu berücksichtigen (`mitverschulden_nie_bei_verletzung`)“. Der Satz (Z. 354 bis 356) gilt nur für `.gesetzwidrig` (fest verdrahtet). Bei ungerechtfertigter Haft bleibt es beachtlich: `minderung l .ungerechtfertigt` mit `verletzungArt5OderPersFrBVG := true` ergibt `mitverschuldenBeachtlich = true` (§ 4 Abs 2 gilt nach dem Wortlaut nur für die gesetzwidrige Haft). Der Befund hat eine versteckte Hypothese; „nie“ ohne Einschränkung. Vorschlag: „bei gesetzwidriger Haft“ in den Befund, dazu ein Gegenstück als Satz oder Beispiel für `.ungerechtfertigt`.

**3.2 `unpraejudizielle_antwort_beendet_nicht` sagt im Namen mehr, als er beweist.**
`Verfahren.lean` Z. 175 bis 191 und Befund Z. 45 („Eine eindeutige Antwort verkürzt die Hemmung, eine nicht eindeutige nicht“, RS0126070). Bewiesen ist nur `klagefristEnde {antwort := some z} ≤ klagefristEnde {antwort := none}`: Eine Antwort verlängert nie (schwach, nicht „verkürzt“). Dass eine nicht eindeutige Antwort die Hemmung nicht beendet, ist keine Aussage des Satzes, sondern die Eingabekonvention (`antwort = none`, Z. 86 und Docstring); die Entscheidung „eindeutig“ trifft der Aufrufer, kein Satz und keine `Wertung` bildet den Rechtssatz ab. Der Name `…beendet_nicht` und die Zuordnung zu RS0126070 versprechen die Abgrenzung, die der Beweis nicht enthält. Vorschlag: Satz umbenennen (`antwort_verlaengert_nie`), im Befund die Konvention als Konvention nennen, die Eindeutigkeit als `Wertung` (mit Offen-Ausgang) oder als ausdrückliche Annahme führen.

**3.3 RS0131057 (und die Felder zu RS0131058 / RS0123973) ohne Satz oder Beispiel; Modultabelle behauptet „vier Rechtssätze“.**
`Ausgang.unterbringungAbgewiesen` (Z. 98, 195) kommt in keinem Satz und keinem Beispiel von Anspruch, Fall oder Fragen vor. Mutant: den Arm `| ... | .unterbringungAbgewiesen => true` auf `false` setzen: alle Sätze bleiben grün. Das Feld `freispruchOhneVerdachtslage` für RS0131058/RS0123973 (Z. 156) wird nur mit „§ 259 Z 3“ geprüft; die Ausdehnung auf § 336 StPO und die Abweisung des Unterbringungsantrags hat keinen Satz. Die Modultabelle (Z. 74) nennt vier Rechtssätze, tatsächlich trägt keiner dieser vier einen eigenen Satz; der einzige Satz mit Rechtsprechungsbezug (`losgeloest_nicht_ungerechtfertigt`) ist die Entfaltung eines Match-Arms (siehe 3.7) und nennt keine ECLI. Der Mindestumfang (Rechtsprechungssatz mit ECLI) ist so nur durch `ganz_angerechnet_nichts` (Hoehe) und den Verfahrenssatz (3.2) erreicht, beide mit den dort genannten Schwächen. Vorschlag: Beispiel `beispiel_unterbringung_abgewiesen` (Anspruch, mit RS0131057 und ECLI im Docstring) und eines für die Gleichstellung bei § 3 Abs 2.

**3.4 `rueckforderbar` liefert `true`, obwohl der Ausgang ausdrücklich nicht modelliert ist.**
`Verfahren.lean` Z. 345 bis 349 und Satz Z. 351 bis 356. Der Docstring räumt ein, dass „ob der Ausgang des Verfahrens die Rückforderung trägt, nicht modelliert“ ist; trotzdem heißt die Funktion `rueckforderbar` und `rueckforderung_grenzen` beweist `rueckforderbar true true true false = true`. Das `true` liest sich wie „rückforderbar“; es heißt nur „die modellierten notwendigen Voraussetzungen liegen vor“ (AGENTS 3.2: „nicht modelliert“ nie als `true`; Namen `…Festgestellt` oder ein dreiwertiger Ausgang). Außerdem sind vier unbenannte positionelle `Bool`-Parameter vertauschbar. Vorschlag: Name `rueckforderungVoraussetzungenErfuellt` (oder Ergebnis mit „Ausgang offen“), benannte Eingaben.

**3.5 `rueckersatzMoeglich`: Umkehrschluss und unvollständige Voraussetzungen.**
`Verfahren.lean` Z. 360 bis 370, Befund Z. 46 („Rückersatz nur bei Vorsatz oder grober Fahrlässigkeit“). § 7 Satz 1 lautet „kann … von Personen, die als seine Organe gehandelt und den Schaden vorsätzlich oder grob fahrlässig verschuldet haben, Rückersatz begehren“. Das ist eine Befugnis für einen bezeichneten Kreis; dass bei leichter Fahrlässigkeit oder ohne Verschulden kein Rückersatz „möglich“ ist, ist ein Umkehrschluss (AGENTS 3.2: Schweigen ist nicht „nein“; die Lesart steht anders als bei § 6 in `Hoehe` nicht unter „Lesarten und Anwendungen“). Zudem liest die Funktion nur den Verschuldensgrad; „Bund hat den Schaden ersetzt“ und „als seine Organe gehandelt“ sind weder Eingabe noch ausgewiesene Annahme (AGENTS: jede Voraussetzung, die der Text an der Stelle nennt). `true` für `.vorsatz` heißt deshalb nicht „Rückersatz möglich“. Der Satz `rueckersatz_nur_bei_vorsatz_oder_grob` ist dazu nur die Entfaltung der Definition (`cases g <;> simp`), ohne Kennzeichnung. Vorschlag: Ergebnis `Option Bool`/`Wertung` oder Name `verschuldensgradGenuegt`, Umkehrschluss als Lesart nennen, die zwei fehlenden Voraussetzungen als Eingaben.

**3.6 „zu wenig“ und „mindestens“ setzen voraus, dass die Minderung den Mindestbetrag nicht unterschreitet; das ist eine unausgewiesene Lesart.**
`Hoehe.lean` Z. 62 bis 64 (`imRahmen`), Fall Z. 21 und 95 bis 98 („1 999,99 Euro sind zu wenig“), Frage 1 („mindestens“). § 3 Abs 2 erlaubt dem Gericht, die Haftung „zu mindern“ oder ganz auszuschließen; der Fall zeigt selbst, dass das Mitverschulden prüfbar bleibt, und rechnet die Minderung „nicht“. Ob eine Minderung unter die 20 Euro je Tag führen darf, sagt der Wortlaut von § 5 Abs 2 nicht; weder `Hoehe` noch der Fall führen das als Lesart oder offen. `imRahmen … = false` („zu wenig“) entscheidet die Lesart „Rahmen ist auch nach Minderung Untergrenze“. Vorschlag: im Kopf von `Hoehe` und im Fall als Lesart nennen, `imRahmen` als „im Rahmen vor Minderung“ benennen und die Aussage „zu wenig“ im Fall entsprechend einschränken.

**3.7 Sätze, die nur eine Definition entfalten, stehen als Befund und als Schlüsselsatz, ohne als Entfaltung ausgewiesen zu sein.**
(AGENTS: Entfaltungen im Docstring kennzeichnen, nicht als Schlüsselsatz in Modultabelle oder Befund.) Betroffen:
- `Anspruch.lean`: `gesetzwidrig_nie_ausgeschlossen` (Z. 325; `pruefeArt` hat im Zweig `.gesetzwidrig` den Konstruktor `ausgeschlossen` schlicht nicht; in Modultabelle Z. 74 und Befund Z. 58), `bindung_gibt_anspruch` (Z. 321, Modultabelle und Befund Z. 59), `mitverschulden_nie_bei_verletzung`, `verdachtslage_nie_nach_259z3` (beide Z. 354 bis 361, Modultabelle und Befund Z. 60), `gesetzwidrig_ohne_ermessen_abs2`, `losgeloest_nicht_ungerechtfertigt` (Z. 316, `simp [ungerechtfertigt, ha]`; als „Satz (Rechtsprechung 1 Ob 116/17s …)“ bezeichnet, ohne ECLI, und er beweist den eigenen Match-Arm, nicht die Rechtsprechung).
- `Hoehe.lean`: `rahmen_additiv` (Z. 72; Befund Z. 29: „Die Höhe hängt nicht an einem Gesamtbetrag, sondern an der Zahl der Tage“ ist die Definition, nicht ein Ergebnis), `imRahmen_iff`, `exekution_nur_unterhalt` (Modultabelle, Befund Z. 32).
- `Verfahren.lean`: `verjaehrt_gdw` (als „ausgewiesen“ gekennzeichnet, aber im Befund Z. 43 als Titel „Verjährung ist ein Fristende, nicht mehr“), `zehn_jahre_nie_kuerzer` (Z. 168; Befund Z. 44 „die Zehnjahresfrist kürzt nie“ folgt daraus, dass die Lesart `max` fest verdrahtet ist; ein Befund über das Recht ist das nicht, sondern über die Lesart).
Der Inhalt ist sachlich richtig; die Behauptung als Befund ohne Kennzeichnung ist das Problem. Vorschlag: im Docstring „(ausgewiesen: Entfaltung der Definition)“, aus Modultabelle und Befund streichen oder den Befund „im Modell“ formulieren. Nur `pruefeArt_offen_gdw`, `anspruch_ohne_ausschluss`, `rechtskraft_haelt_offen`, `aufforderung_verlaengert`, `wiederaufnahme_hemmt`, `kostenersatz_offen_gdw` und die Schnittstellensätze sind echte Sätze (nicht durch `rfl` oder `simp` der Definition allein, mit Mutationswirkung).

## Klasse 4: Kleinere Unschärfen und Mutationsfestigkeit

**4.1 Fall: zwei Sätze hängen nicht an den Daten des Falls.**
`art7_offen` (Fall Z. 83 bis 85) wertet `PersFrBVG.Genugtuung.pruefe (.rechtswidrigkeit .offen)` mit einem hart eingegebenen `.offen`; `lageA.gesetzwidrig` kommt nicht vor, der Satz bricht nicht, wenn man die Wertung im Fall ändert. `kein_kostenersatz` (Z. 113 bis 115) nimmt `⟨.ja, false, false, true⟩`; im Sachverhalt gibt es weder eine Klage noch eine Wertung „hinreichend“, und der Bund antwortet innerhalb der drei Monate. Beide Sätze sind Rechenbeispiele neben dem Fall; im Docstring „hier“/„Fall“ nicht verbunden. Vorschlag: Eingabe aus `lageA.gesetzwidrig` ableiten; den Kostenersatz als ausdrückliche Variante („hätte A erst nach Ablauf geklagt“) kennzeichnen.

**4.2 `beispiel_mehrere_faelle` beweist weniger als der Docstring.**
Anspruch Z. 441 bis 443: „gesetzwidrige und ungerechtfertigte Haft zugleich“, bewiesen ist `anspruchFestgestellt … = true` (mindestens ein Fall). Ein Mutant, der den `.gesetzwidrig`-Zweig bricht, überlebt, weil `.ungerechtfertigt` genügt. Vorschlag: beide `pruefeArt`-Ergebnisse einzeln nennen (`(pruefe l).map …`).

**4.3 Überlebende Mutanten (beidseitige Absicherung fehlt).**
- `ausschluss`: Z 2 und Z 3 greifen bei `.wiederaufnahme` nicht, Z 4 greift bei `.ungerechtfertigt` nicht; kein Satz und kein Beispiel zeigt das (`anspruch_ohne_ausschluss` und `wiederaufnahme_anspruch_ohne_ausschluss` nennen nur die jeweils zuständigen Merkmale). Zusätzliche Ausschlüsse in der Gegenart überleben. Ebenso die Reihenfolge der Ausschlüsse (kein Beispiel mit zwei Gründen).
- `ungerechtfertigt`: Das Weglassen von `l.verdacht`, `l.inlaendischesGericht` oder `l.freiheitsentzug` überlebt; jedes Beispiel setzt sie auf `true` (nur `inlaendischeStelle := false` ist negativ getestet). Ebenso `wiederaufnahmeErfuellt` ohne `inlaendischesGericht`.
- `minderung.mitverschuldenBeachtlich`: das Glied `l.freiheitsentzug &&` hat kein Beispiel (nur eine Wiederaufnahme ohne Freiheitsentzug könnte es zeigen).
- `aufforderungHemmung`: Der Grenzfall „Aufforderung am letzten Tag der Frist (10. Jänner 2029)“ fehlt; `≤` gegen `<` ist nicht unterscheidbar (`beispiel_aufforderung_zu_spaet` nimmt nur den Tag danach). Die Aussage „Antwort nach Ablauf der drei Monate: höchstens bis zum Fristende“ (Lesarten, Z. 32; `min z ende` in `AHG.hemmungTage`) hat in StEG kein Beispiel.
- `Verjaehrung`: Der Fall „Beginn der Zehnjahresfrist mit Anhaltung statt Festnahme“ ist nur Lesart im Text.

**4.4 Tat und Wertung in einem Feld.**
`Aufforderung.hinreichend : Wertung` (Verfahren Z. 253) mischt die Tatsache „aufgefordert“ mit der Wertung „hinreichend deutlich“ (AGENTS: getrennte Felder je Merkmal; § 9 Abs 2 nennt „nicht oder nicht hinreichend deutlich“). Es funktioniert (nicht aufgefordert gleich `.nein`), ist aber nicht getrennt. Ebenso bündelt `anerkanntOderErfuellt : Bool` das „soweit“ des § 9 Abs 2 (ganz oder teilweise) zu einer Tatsache, ohne es unter den Lesarten zu nennen; und `antwort : Option Tag` trägt die Wertung „eindeutig“ (siehe 3.2).

**4.5 Befund „Der Offen-Ausgang hängt genau an der Wertung“ ohne Hypothesen.**
`Anspruch.lean` Z. 61: Der Satz `pruefeArt_offen_gdw` hat außerdem die Bedingungen `a = .gesetzwidrig`, `inlaendischeStelle`, `freiheitsentzug`, `bindend = false`. „Genau an der Wertung“ ist überzeichnet (richtig: nur bei der gesetzwidrigen Haft und wenn die Tatsachen und die fehlende Bindung feststehen).

**4.6 Fragen 5 und 6: Fristende ohne § 903 ABGB und ohne Rechtskraft.**
`frage_frist_drei_jahre` und `frage_aufforderung` (Fragen Z. 41 bis 51): Die Antwort „Bis zum 10. Jänner 2029“ nennt den Vorbehalt nicht, den `Verfahren.lean` unter „Nicht modelliert“ Z. 54 führt (keine Verschiebung des Fristendes). Außerdem nimmt `beispielVerjaehrung` `rechtskraft := none`, obwohl die Frage von einem Freispruch spricht (der notwendig rechtskräftig wird; ohne Wirkung auf das Ergebnis, solange die Rechtskraft vor der Kenntnis liegt, aber nicht gesagt). Vorschlag: einen Satz „(ohne Verschiebung nach § 903 ABGB, Lesart offen)“ in die Antworten.

**4.7 Hemmung durch Wiederaufnahme wirkt unbedingt.**
`klagefristEnde` (Z. 108 bis 109) addiert `wiederaufnahmeTage` immer; für die Aufforderung gilt dagegen die Bedingung „spätestens am letzten Tag“. Für die Wiederaufnahme steht unter „Lesarten“ nur „Dauer als gegebene Zahl“; ob eine Hemmung nach bereits abgelaufener Frist wirkt, ist nicht benannt (die Verjährung ist dann „wiederbelebt“). Ein Satz für den Fall, dass die Wiederaufnahme nach Fristende beginnt, fehlt.

## Befunde ohne Satz, Parameter ohne Wirkung, Voreinstellungen

- Befunde ohne Satz: keiner (alle genannten Bezeichner existieren). Ein Teil beweist weniger als behauptet (3.1, 3.2, 3.7, 4.5).
- Parameter ohne Wirkung: keiner (`pruefeArt_ohne_wertung` belegt die Unabhängigkeit der Fälle 2 und 3 von `gesetzwidrig`).
- Voreinstellungen von Tatsachen: keine.
- Wertung zu Bool: keine; `…Festgestellt` ist ordnungsgemäß benannt, anders als `rueckforderbar` (3.4).

Funde: Klasse 1: 0, Klasse 2: 0, Klasse 3: 7, Klasse 4: 7

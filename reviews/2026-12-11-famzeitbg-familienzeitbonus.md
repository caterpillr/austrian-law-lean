# Semantisches Review vom 11. Dezember 2026: FamZeitbG (Familienzeitbonus), Commit `2e1ce46`

Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md`, `AGENTS.md` (Abschnitt 3, dazu 4.7 und 4.8) und `PAKET.md` („Was du lieferst“, „Häufige Fehler“); Muster in Gliederung und Strenge: `reviews/2026-12-11-pr578-wertungen-teil3.md` und `reviews/2026-12-11-ap192a.md`. Gegenstand: Commit `2e1ce46` (`2e1ce46~1..2e1ce46`) mit vier neuen Dateien (1034 Zeilen): `AustrianLawLean/FamZeitbG/Anspruch.lean`, `AustrianLawLean/FamZeitbG/Hoehe.lean`, `AustrianLawLean/Fragen/Familienzeitbonus.lean`, `AustrianLawLean/Faelle/Papamonat.lean`. Kein `sorry`, kein `axiom`, kein `native_decide`. Die Integration (`AustrianLawLean.lean`, `stand.json`, `site/*`) liegt nicht im Commit, sondern ungetrackt im Arbeitsbaum, und ist hier nur unter „Hinweise“ gestreift.

Dieses Review ändert keine Datei außer sich selbst: kein Code, keine Texte, keine git- oder gh-Aktion. Die Funde sind **nicht** behoben.

## Gesamturteil: übernehmen erst nach Korrekturen

Das Gerüst ist sorgfältig: Die Zitate stimmen mit dem RIS überein (§§ 2, 3, 6, 7, 12 FamZeitbG, auch die Altfassungen von § 3 und § 12 Abs 10). Alle Fristen und Schwellen sind beidseitig abgesichert, und die Wertungen folgen der Regel 3.2 (`ueberhangGering := .offen`, `indiziert` ohne Voreinstellung). Ehrlich ist auch, dass `tagesbetrag` für 2023, 2024 und ab 2029 `none` liefert. Keine Ungleichung ist verdreht.

Der Kern des Pakets ist aber zu großzügig: der anteilige Anspruch nach RS0133955, auf dem der Befund, der Fall und eine Frage stehen. Das Modell gibt einen anteiligen Anspruch für **jede** Zahl fehlender Haushaltstage, auch für 30 von 31 Tagen. Der Rechtssatz verlangt dagegen, dass es „nur an einzelnen Tagen“ fehlt. In genau der Lage von RS0133088 (Krankenhausaufenthalt von Mutter und Kind, die verbleibenden Tage erreichen die gewählte Dauer nicht) liefert das Modell einen Anspruch, wo der Rechtssatz „kein Anspruch“ sagt. Fall 1.15 und die Krankenhaus-Frage stellen das als Ergebnis dar, ohne Hinweis auf eine Lesart. Dazu kommt ein Zweig von `Tageslage.haushalt`, der gegen den eigenen Dateikopf und ohne Beleg „nein“ sagt. Klasse 4 umfasst vor allem nicht ausgewiesene Definitionssätze, unmarkierte Lesarten und eine fehlende Spannung.

Funde: Klasse 1: 0, Klasse 2: 2, Klasse 3: 3, Klasse 4: 11.

## Werkzeuge und Quellen

* **Diff Datei für Datei gelesen** (alle vier Dateien, jede Definition, jeder Satz, jeder Docstring, Kopf, Fragen und Fall).
* **Normtexte** (über `fleet/bin/ris_gate.py tools/ris.py`, Fassung 11. 12. 2026): FamZeitbG § 2 (`NOR40255878`), § 3 (`NOR40269660`), § 6 (`NOR40247545`), § 7 (`NOR40243564`), § 12 (`NOR40279694`), § 12 in der Fassung am 15. 1. 2026 (Abs 10: „2026 und 2027“, wie zitiert) und § 3 in der Fassung am 1. 6. 2024 (`NOR40255880`, 47,82 Euro, wie zitiert). Alle Zitate in den Köpfen stimmen wörtlich. Ausnahme: § 2 Abs 3b ist ohne „[…]“ gekürzt (Fund 15).
* **Rechtsprechung:** `ris.py judikatur "FamZeitbG §2" --gericht Justiz --anzahl 50 --text` (21 Rechtssätze, alle gelesen), dazu zwei Volltextsuchen („anteiliger Anspruch auf Familienzeitbonus“: 3 Treffer; „Familienzeitbonus Mindestbezugsdauer“: 1 Treffer, RS0133088). Die Zitate aus RS0132552, RS0133930, RS0134454, RS0129363, RS0133594, RS0132533, RS0132377, RS0133896, RS0133955 und RS0133088 stimmen wörtlich. RS0129363 ist im RIS tatsächlich auch zu FamZeitbG § 2 Abs 1 Z 5 verschlagwortet. **Entscheidungstexte** liefert `ris.py judikatur` nicht, die Abfragen geben nur Rechtssätze zurück. 10 ObS 113/19v, 10 ObS 161/21f und 10 ObS 44/26g sind daher auch von mir nicht gelesen (siehe Funde 1 und 3).
* **Lean:** alle vier Module mit `BEGRENZT_MAX=4G tools/begrenzt.sh lake build AustrianLawLean.<Modul> --wfail` gebaut, grün. Gegenbeispiele in `/tmp/fzb/T.lean` (`#eval`, außerhalb des Repos), Ergebnisse bei den Funden.
* Nicht gelaufen (außerhalb des Auftrags): `verify/check_sources.sh`, `verify/Axioms.lean`, `verify/check_links.sh`, `ris.py stand`.

## Funde

### Klasse 1 (verdrehte Ungleichungen, falsche Rundungsrichtung): keiner

Jede Ungleichung in beiden Richtungen nachgerechnet, alle stimmen: `dauerZulaessig`, `imRahmen` (Bezug bis Tag `beginn + dauer - 1`, im Rahmen bei `beginn + dauer ≤ 91`), `antragRechtzeitig` (`≤ 120`), `aenderungRechtzeitig` (`≤ 181`), `Vorbeschaeftigung.erfuellt` (`14 < luecken` schadet, „nicht mehr als 14“), `Familienzeit.pruefen` (Deckung genau bei `beginn + dauer ≤ bisTag + 1`), `meldungUnschaedlich` (`≤ nahme + 13`, RS0132533 „ab dem der Unterkunftnahme folgenden Tag … 13 Tagen“), `schnittZweiStunden` (`120 * tage ≤ minuten`, „Mindestausmaß“), `rueckforderungZulaessig` (Bezug 2026, Ablauf 31. 12. 2026, sieben Jahre bis 31. 12. 2033) und `ersatzZulaessig` (`2 * ersatz ≤ bezug`). Die Rechenwerte stimmen ebenfalls: 28 · 54,87 = 1 536,36, 31 · 54,87 = 1 700,97, 27 · 54,87 = 1 481,49, 31 · 22,60 = 700,60, 10. 12. 2026 + 30 = 9. 1. 2027, 22 Tage 2026 / 9 Tage 2027, 1. 3. 2027 + 121 = 30. 6. 2027.

### Klasse 2 (direkte sachliche Widersprüche)

**1. Anteiliger Anspruch ohne die Schranke „nur an einzelnen Tagen“** (`FamZeitbG/Anspruch.lean:559–571` `pruefen`, `:508–511` `Ergebnis.anspruch`, Kopf `:111–117`, `:123–126`).
* *Behauptung:* Kopf und Docstring stützen den anteiligen Anspruch auf RS0133955. `Ergebnis.anspruch`: „nach RS0133955 anteilig, wenn an einzelnen Tagen der Haushalt fehlt“.
* *Rechtssatz:* RS0133955 gewährt den anteiligen Anspruch, wenn es „während des Antragszeitraums **nur an einzelnen Tagen** an der Erfüllung einer der sonstigen Anspruchsvoraussetzungen“ fehlt. RS0133088 (getragen von denselben Entscheidungen 10 ObS 161/21f, 10 ObS 60/22d, 10 ObS 109/22k, 10 ObS 44/26g): „Wenn während des Krankenhausaufenthalts von Mutter und Kind kein Anspruch auf Familienzeitbonus besteht und die verbleibenden Tage, in der Familienzeit beansprucht wird, die vom Kläger gewählte Mindestbezugsdauer nicht erreichen, besteht kein Anspruch auf Familienzeitbonus.“
* *Lean:* `pruefen` gibt `.anspruch n` für jedes `n ≥ 1`, gleich wie viele Tage fehlen. Gegenbeispiel (`#eval`): `pruefen (beispiel (List.replicate 30 .keinHaushalt ++ [.gemeinsamerHaushalt])) = .anspruch 1`, also ein Tag Bonus bei 30 Tagen ohne Haushalt. Das sind nicht mehr „einzelne Tage“, und die verbleibenden Tage (1) erreichen die gewählte Dauer (31) nicht.
* *Vorschlag:* Liegen die Tage ohne Anspruch über „einzelnen Tagen“ oder erreicht die Restzahl die gewählte Dauer nicht, sollte das Ergebnis nicht `.anspruch` sein, sondern ein eigener Offen-Ausgang (oder eine Wertung `nurEinzelneTage : Wertung := .offen`). Entscheiden lässt sich das erst nach den Entscheidungstexten (Issue-Kandidat A). Bis dahin ist die Abgrenzung im Kopf als **Lesart** zu kennzeichnen. Der Satz „die beide verträgt“ (`:123`) ist nicht belegt (siehe Fund 3).

**2. `Tageslage.haushalt` verneint den Haushalt bei Mutter und gesundem Kind im Krankenhaus ohne Beleg und gegen den eigenen Kopf** (`FamZeitbG/Anspruch.lean:443–444`, Docstring `:432–433`, Kopf `:104–106`, Satz `krankenhaus_grenze` `:457–458`).
* *Behauptung im Kopf:* RS0132377 wendet das Modell „nur an, wo Abs 3b nicht greift **und die Indikation verneint ist**“.
* *Lean:* `.mutterUndKindImKrankenhaus a` liefert `.nein`, sobald der Schnitt verfehlt ist, **auch bei `indiziert = .ja`** und bei `.offen`. `krankenhaus_grenze` beweist genau das: `⟨3, .ja, 359, 0⟩ = .nein`. Für den Schwesterfall ohne Kind liefert dieselbe Lage `.offen` (`#eval`: `(.mutterUndKindImKrankenhaus ⟨3, .ja, 180, 0⟩, .andererElternteilImKrankenhaus ⟨3, .ja, 180, 0⟩)` ergibt `(nein, offen)`). Begründet wird das dort mit RS0133015.
* *Rechtsprechung:* RS0133896 (10 ObS 82/21p) sagt für das gesunde Kind beim erkrankten Elternteil nur, der Haushalt sei „nach der generellen Regel des § 2 Abs 3 FamZeitbG **zu prüfen**“, nicht, dass er fehlt. RS0133015 stammt aus derselben Entscheidung 10 ObS 82/21p (und 10 ObS 147/19v): „Im Fall eines unvorhersehbaren, medizinisch erforderlichen stationären Krankenhausaufenthalts des ‚anderen Elternteils‘ während der Familienzeit des Vaters liegt weiterhin ein gemeinsamer Haushalt iSd § 2 Abs 1 Z 3, Abs 3 FamZeitbG vor.“ RS0132377 betrifft den Aufenthalt „nach der Geburt“. Gegenbeispiel: Die Mutter erkrankt am Tag 20 unvorhersehbar und wird mit dem gesunden Kind aufgenommen, der Vater kommt eine Stunde täglich. Das Modell sagt `nein`; nach RS0133015/RS0133896 ist es mindestens offen.
* *Vorschlag:* In diesem Zweig bei `indiziert ≠ .nein` und verfehltem Schnitt `.offen` liefern (wie bei `.andererElternteilImKrankenhaus`). RS0133015 in `## Rechtsprechung` aufnehmen (bisher nur im Docstring `:430`). Kopf und Docstring angleichen.

### Klasse 3 (überzogene Behauptungen, nicht mitbewiesene Teile)

**3. Fall 1.15 und die Krankenhaus-Frage geben den anteiligen Anspruch genau in der Lage von RS0133088 als Ergebnis aus** (`Faelle/Papamonat.lean:27–32`, Satz `lukas_nicht_indiziert` `:86–87`; `Fragen/Familienzeitbonus.lean:40–51` `frage_krankenhaus_nach_geburt`).
* *Behauptung:* „Ist er nicht indiziert, fehlt nach RS0132377 an den vier Tagen der Haushalt, und nach RS0133955 gebühren die übrigen 27 Tage anteilig: 1 481,49 Euro.“ Die Frage: „… und der Bonus gebührt für die übrigen Tage anteilig (RS0133955).“
* *Gegenstand:* Lukas wählt 31 Tage. Mutter und Kind sind nach der Geburt im Krankenhaus, und die verbleibenden 27 Tage erreichen die gewählte Dauer nicht, ja nicht einmal das gesetzliche Mindestmaß von 28 Tagen (§ 3 Abs 2 „ausschließlich … 28, 29, 30 oder 31“). Das ist dem Wortlaut nach der Tatbestand von RS0133088: „kein Anspruch“. Der Kopf von `Anspruch.lean` (`:118–126`) nennt die Abgrenzung selbst eine **Lesart** und sagt, die Entscheidungstexte seien nicht gelesen. Fall, Frage und Befund (`:130–133`) übernehmen sie ohne Hinweis und ohne RS0133088 zu nennen. Nach AGENTS 4.7 sind vor einer solchen Lesart die Entscheidungstexte zu lesen.
* *Vorschlag:* In Fall und Frage die Lesart nennen und RS0133088 daneben stellen. Oder `lukas_nicht_indiziert` nach Fund 1 auf einen Offen-Ausgang umstellen, bis 10 ObS 161/21f bzw. 10 ObS 44/26g gelesen sind.

**4. „Für den ganzen Bezug“ widerspricht RS0133955 bei den übrigen Voraussetzungen und fehlt in `## Nicht modelliert`** (`FamZeitbG/Anspruch.lean:540–557` `hindernis`, Docstring `:540–541`; Felder `familienbeihilfe`, `aufenthalt`, `mittelpunkt`, `kinderbetreuungsgeld` `:480–495`).
* *Behauptung:* „Die festen Voraussetzungen …, die für den ganzen Bezug gelten müssen: … Z 1, Z 2, … Z 5, Z 6.“
* *Rechtssatz:* RS0133955 spricht von „einer der sonstigen Anspruchsvoraussetzungen des § 2“, nicht nur vom Haushalt. Der Index des RIS ordnet den Rechtssatz allerdings nur § 2 Abs 1 Z 4 und Abs 3 zu, die Beschränkung auf den Haushalt ist also vertretbar, aber eine **Lesart**.
* *Lean:* Fehlt Familienbeihilfe (Z 1) oder rechtmäßiger Aufenthalt (Z 6) nur an einzelnen Tagen, lässt sich das nicht eingeben. Wer `false` setzt, bekommt `keinAnspruch .keineFamilienbeihilfe` für den ganzen Bezug (`#eval` bestätigt), wer `true` setzt, bekommt alle Tage. Gegenbeispiel: Familienbeihilfe wird erst ab Tag 2 bezogen. Das Modell gibt 0 oder 31 Tage, RS0133955 dem Wortlaut nach 29 bzw. 30.
* *Vorschlag:* In Kopf und `hindernis` als Lesart kennzeichnen und unter `## Nicht modelliert` aufnehmen („tageweises Fehlen anderer Voraussetzungen als des Haushalts“).

**5. Variante „Beginn am Tag 61“ im Fall hängt an der Lesart der Zählung, die der Fall gerade dort nicht nennt** (`Faelle/Papamonat.lean:22–23`, `:38–42`, `lukas_varianten` `:104–107`).
* *Behauptung:* „31 Tage ab Tag 61 reichen über den 91-Tage-Zeitraum hinaus.“
* *Lean:* `imRahmen 61 31 = false`, weil 61 + 31 = 92 > 91 (letzter Bezugstag 91). Nach der anderen Zählung, die der Kopf von `Anspruch.lean` (`:69–71`) selbst nennt („ergäbe je einen Tag mehr“), liegt Tag 91 noch im Rahmen (`#eval`: `decide (61 + 31 ≤ 92) = true`). Tag 61 ist also genau der Tag, an dem sich die beiden Lesarten unterscheiden. Beim Antrag am Tag 122 sagt der Fall zu Recht „nach beiden Zählungen verspätet“, bei Tag 61 fehlt dieser Vorbehalt.
* *Vorschlag:* Tag 62 nehmen (nach beiden Zählungen außerhalb) oder die Lesart nennen. Eine Vergleichsdefinition wie bei der Antragsfrist (`antragRechtzeitigOhneGeburtstag`) auch für `imRahmen` würde den Unterschied zeigen.

### Klasse 4 (kleinere Unschärfen)

**6. Sätze, die nur eine Definition entfalten, stehen als „Befund“, ohne *ausgewiesen*** (PAKET.md, „Häufige Fehler“). `meldung_drei_plus_zehn` (`Anspruch.lean:378–381`; die Definition `:373` ist schon `meldung ≤ nahme + 13`, der Satz schreibt 13 als 3 + 10), `luecke_am_anfang_schadet` (`:298–301`, erster Zweig von `erfuellt`), `spaetester_beginn` (`:219–226`, `omega` über `imRahmen`), `betrag_2025_bis_2028_gleich` (`Hoehe.lean:144–147`), `ab_2029_offen` (`:149–154`) und `kuerzung_hoechstens_betrag` (`:194–196`, Eigenschaft der `Nat`-Subtraktion; „nie unter null“ gilt schon durch den Typ). Alle sechs stehen in den Befunden des Kopfs bzw. in `site/module.md`. Richtig ausgewiesen sind dagegen `postlauf_zaehlt_nicht` und `anschluss_unerheblich`.

**7. Befund „eine Lücke am Anfang schadet immer“ ohne die Kennzeichnung „Anwendung“** (`Anspruch.lean:145`; Frage `Fragen/Familienzeitbonus.lean:56–58` „nach dem OGH“). RS0129363 spricht vom „sechsmonatigen Zeitraum“ und von „§ 24 Abs 1 Z 2 KBGG“. Der Kopf (`:94`) und der Satz (`:298`) sagen richtig „Anwendung“, der Befund nicht. Die Frage nennt immerhin „zum KBGG“.

**8. Bezugszeitraum des Durchschnitts ist eine unmarkierte Lesart** (`Anspruch.lean:134–136`, `:394–407`, `durchschnitt_gleicht_aus` `:446–451`). § 2 Abs 3a und 3b sagen „durchschnittlich zwei Stunden täglich“, aber nicht, über welchen Zeitraum gemittelt wird. Das Modell mittelt über den ganzen Aufenthalt (`Aufenthalt.tage`, `minutenVater` „insgesamt über den Aufenthalt“). Der Befund „heißt im Schnitt“ stimmt, dass der Schnitt über den ganzen Aufenthalt geht, ist aber Lesart.

**9. Änderungsfrist: andere Wortwahl, gleiche Lesart ohne Begründung** (`Anspruch.lean:196–200`, `aenderung_grenzen` `:252–256`). § 3 Abs 3 letzter Satz sagt „binnen 182 Tagen **ab der Geburt**“, nicht „ab dem Tag der Geburt“ wie bei 91 und 121 Tagen. Die Begründung der Lesart im Kopf (`:60–66`) stützt sich gerade auf „ab dem Tag der Geburt“ und nennt die 182 Tage nicht. `aenderung_grenzen` heißt im Docstring nicht Lesart.

**10. RS0132552 auf einen Überhang vor dem Bezug erstreckt, ohne „Analogie“** (`Anspruch.lean:332–341`). `Familienzeit.ueberhang` zählt Tage „vorher und nachher“, `ueberhangGering = .ja` macht beide unschädlich (`#eval`: `Familienzeit.pruefen ⟨0, 30, false, .ja, .rueckkehr⟩ 3 28 = .ja`). RS0132552 spricht von einer Unterbrechung, die „wenige Tage über den Bezugszeitraum hinausgeht“, RS0133930 von einer Karenz „im Anschluss an“ eine solche Unterbrechung. Beide Rechtssätze sprechen vom Ende her. Ein Überhang vor dem Bezug fällt zudem in die 182 Tage des § 2 Abs 1 Z 5 („unmittelbar vor Bezugsbeginn durchgehend … tatsächlich ausgeübt“). Das Modell verbindet ihn nicht mit `Vorbeschaeftigung.luecken`.

**11. Falscher Docstring zu `jahre_ohne_betrag`** (`Hoehe.lean:156–159`). „2023 und 2024 und **das letzte Jahr vor der Aussetzung** sind nicht im Modell.“ Das letzte Jahr vor der Aussetzung ist 2025, und dafür liefert `tagesbetrag` `some 5487`. Der Satz prüft stattdessen 2016 (vor dem Inkrafttreten, § 12 Abs 1). Vorschlag: „… und 2016 (vor dem Inkrafttreten)“.

**12. Befund „2026 bis 2028“, Satz nur 2026** (`Hoehe.lean:75–76` gegen `gesamt_grenzen_2026` `:174–177`). Für 2027 und 2028 folgt die Aussage erst zusammen mit `betrag_2025_bis_2028_gleich`. Vorschlag: allgemein für `2025 ≤ j ≤ 2028` beweisen oder den Befund auf 2026 beschränken.

**13. Rundung bei der Hälfte des Ersatzes (§ 7 Abs 2) nicht bedacht** (`Hoehe.lean:91`, `ersatzZulaessig` `:138–142`, `ersatz_grenzen` `:206–210`). Der Kopf sagt, die Rundung nach § 6 Abs 2 sei ohne Belang, weil „ganze Tage mal ein Betrag in ganzen Cent … keine Bruchteile eines Cents“ ergeben. Die Hälfte von 1 700,97 Euro ist aber 850,485 Euro. Ob § 6 Abs 2 („die nach diesem Bundesgesetz gebührenden Beträge“) auch für den Ersatz gilt, ist offen. Gilt er, wären 850,49 Euro zulässig. `ersatz_grenzen` entscheidet das Gegenteil („Hälfte ohne Rundung“, `:140`). Das ist eine Lesart und gehört so gekennzeichnet bzw. unter `## Nicht modelliert`.

**14. Nicht-Leerheit: nicht jeder Ausgang erreicht** (`Anspruch.lean:629–640` `pruefen_ausgaenge`; PAKET.md Punkt 3, „jeden Konstruktor“). Kein Beispiel erreicht `Grund.dauerUnzulaessig`, `keineFamilienbeihilfe`, `keinMittelpunkt`, `keinAufenthalt`, `keineVorbeschaeftigung`, `schonBezogen`, `kinderbetreuungsgeld` und `tageNichtPassend`. Ebenso fehlt der Offen-Ausgang über `hindernis … = some .offen` (offener Mittelpunkt, offene Vorbeschäftigung, offener Überhang). `Ergebnis.offen` wird nur über eine offene Tageslage erreicht. Per `#eval` geprüft: `mittelpunkt := .offen` ergibt `.offen`, `familienbeihilfe := false` ergibt `keinAnspruch .keineFamilienbeihilfe`. Die Beispiele fehlen nur.

**15. Zitat § 2 Abs 3b ohne „[…]“ gekürzt** (`Anspruch.lean:39–42`). Im RIS folgt ein zweiter Satz („Ein solcher Krankenhausaufenthalt des anderen Elternteils steht dem Vorliegen einer Familienzeit nach Abs. 4 nicht entgegen.“). Das Zitat endet mit „angenommen.“ und ohne Auslassungszeichen. Bei Abs 3a ist dieser zweite Satz mitzitiert.

**16. Fehlender Abschnitt `## Spannungen`** (AGENTS 4.8; `Anspruch.lean` Kopf). Wortlaut § 3 Abs 2: „Der Familienzeitbonus gebührt **ausschließlich** für eine ununterbrochene Dauer von 28, 29, 30 oder 31 aufeinanderfolgenden Kalendertagen“ (`NOR40269660`). Dagegen RS0133955: „(nur) für die Tage, an denen alle Anspruchsvoraussetzungen erfüllt sind, ein anteiliger Anspruch“. Das Modell folgt der Rechtsprechung und gibt etwa 27 Tage (`lukas_nicht_indiziert`). Das ist eine Spannung der Art „Einschränkung“ bzw. „Höchstgericht“ und gehört mit einem Satz wie `wortlaut x ≠ rechtsprechung x` in den Kopf. Das Verhältnis RS0133955 zu RS0133088 (Funde 1, 3) ist ein zweiter Kandidat, sobald die Entscheidungstexte gelesen sind.

## Gut gelöst

* Die Lesart zur Zählung ist offen ausgewiesen, mit der Gegenlesart als eigener Definition und dem Satz `antragsfrist_lesarten_unterscheiden_sich_nur_am_tag_121`. Die Frage zum Tag 121 antwortet ehrlich mit „Offen“.
* `postlauf_zaehlt_nicht` und `anschluss_unerheblich` sind ausgewiesen, die Rechtssätze RS0132835, RS0133930 und RS0134454 sind wörtlich und passend verwendet.
* `Hoehe.lean` trennt Grundbetrag und geltenden Wert sauber. Die Aussetzung ist gegen die Fassung vom 15. 1. 2026 verglichen (`aussetzung_verlaengert`), 2023, 2024 und ab 2029 sind `none` statt hochgerechnet, und ein Bezug über den Jahreswechsel 2028/2029 liefert keinen Betrag (`jahreswechsel_2029`).
* `meldeg_rechtzeitig_unschaedlich` verknüpft das FamZeitbG mit dem MeldeG-Modell und zeigt mit `meldeg_verspaetet_aber_unschaedlich` die Gegenrichtung.
* `Vorbeschaeftigung.erfuellt` liefert bei einer unbekannten AlV-Leistung (`.andere`) `offen` statt „erfüllt“, und die Reihenfolge in `hindernis` (sicherer Mangel vor Offen) stimmt.

## Hinweise für den Hauptagenten

* Der ungetrackte Befund in `site/befunde.md` („etwa während Mutter und Kind ohne medizinische Indikation im Krankenhaus sind, gebührt der Bonus nach OGH RS0133955 für die übrigen Tage“) fällt unter Fund 3: In genau dieser Lage sagt RS0133088 dem Wortlaut nach „kein Anspruch“, wenn die Resttage die gewählte Dauer nicht erreichen. Der Befund sollte die Einschränkung nennen oder auf das Beispiel `ein_tag_ohne_haushalt_kostet_einen_tag` (ein Tag) beschränkt werden.
* § 12 Abs 10 verweist in der geltenden Fassung auf § 3 Abs 1a und § 6 Abs 4 „in der Fassung … BGBl. I Nr. 174/2022“, in der Fassung vom 15. 1. 2026 noch auf „BGBl. I Nr. 115/2023“. Das Modell vergleicht nur die Jahre, was für die Befunde genügt. Die geänderte Fassungsangabe wäre eine Zeile in `## Befunde` oder `notiz` wert.
* `ris.py judikatur` liefert bei der Justiz nur Rechtssätze. Für Funde 1 und 3 müssen die Entscheidungstexte (10 ObS 113/19v, 10 ObS 161/21f, 10 ObS 44/26g) auf anderem Weg gelesen werden (AGENTS 4.7).
* Der Satz `haushalt_ausgaenge` erreicht für `.kindImKrankenhaus` keinen Offen-Ausgang. Das ist kein Fund, weil die Funktion insgesamt alle drei Werte erreicht, wäre aber eine billige Ergänzung.

## Issue-Kandidaten

### A. Wann gibt es beim Familienzeitbonus einen anteiligen Anspruch, und wann keinen (RS0133955 gegen RS0133088)?
Beispiel: 31 Tage gewählt, Mutter und gesundes Kind vier Tage ohne medizinische Indikation im Krankenhaus, Unterbrechung der Erwerbstätigkeit für alle 31 Tage. Das Modell gibt 27 Tage (`pruefen`, `lukas_nicht_indiziert`). RS0133088 sagt dem Wortlaut nach „kein Anspruch“, RS0133955 verlangt „nur an einzelnen Tagen“. Beide werden von denselben Entscheidungen getragen. Gesucht: die Entscheidungstexte 10 ObS 161/21f und 10 ObS 44/26g zur Abgrenzung. Datei: `FamZeitbG/Anspruch.lean`, `pruefen`, `Ergebnis.anspruch`.

### B. Wie werden die 91, 121 und 182 Tage des § 3 FamZeitbG gezählt?
Beispiel: Geburt 1. 3. 2027, Antrag langt am 30. 6. 2027 ein (Tag 121). Modell: Der Tag der Geburt zählt mit, der Antrag ist verspätet (`antragRechtzeitig`). Nach § 902 ABGB wäre er rechtzeitig. Abgefragt: Suchworte „Familienzeitbonus Tag der Geburt“, „91 Tagen“, „121 Tagen“ bei der Justiz, 0 Treffer. Gesucht: Entscheidung, ErläutRV oder Verwaltungspraxis (als solche gekennzeichnet).

### C. Gemeinsamer Haushalt bei unvorhersehbarem Krankenhausaufenthalt der Mutter mit dem gesunden Kind während der Familienzeit (nach Abs 3b)
Beispiel: Die Mutter erkrankt am Tag 20 und wird mit dem Kind aufgenommen, der Vater betreut sie weniger als zwei Stunden täglich. Das Modell sagt `nein` (`Tageslage.haushalt`, `.mutterUndKindImKrankenhaus`). RS0133015 und RS0133896 (beide 10 ObS 82/21p) verweisen auf die generelle Regel und bejahen sie beim unvorhersehbaren Aufenthalt. Gesucht: ob diese Rechtsprechung nach Einführung von Abs 3b (Geburten ab 1. 11. 2023) fortgilt.

## Erledigung

Alle Funde gegen Code und Rechtssätze nachgeprüft; alle 16 trafen zu. Umgesetzt im Commit nach `2e1ce46`:

| Fund | Erledigung |
|---|---|
| 1 | `Ergebnis` hat einen eigenen Ausgang `anteiligOderKeiner n`: Fehlt an einem Teil der Tage der Haushalt, entscheidet das Modell nicht zwischen RS0133955 (anteilig) und RS0133088 (kein Anspruch); `anspruch` nur, wenn alle Tage erfüllt sind. `anteilig_hoechstens_dauer` beweist beide Teile (anteilig höchstens Dauer, fester Anspruch genau Dauer). Kopf: Abgrenzung offen, keine Lesart „die beide verträgt“ mehr. |
| 2 | `Tageslage.haushalt` bei `.mutterUndKindImKrankenhaus`: `nein` nur bei verneinter Indikation (RS0132377, als Lesart gekennzeichnet), Abs 3b erfüllt → ja, sonst `offen`. RS0133015 in `## Rechtsprechung`; `krankenhaus_grenze` (359 Minuten → `offen`). |
| 3 | Fall 1.15: `lukas_nicht_indiziert` = `anteiligOderKeiner 27`, Text nennt RS0133955 und RS0133088; Krankenhaus-Frage nennt beide; Befund für die Startseite neu gefasst. |
| 4 | `hindernis`: Docstring nennt die Lesart (nur der Haushalt tageweise); neuer Punkt in `## Nicht modelliert`. |
| 5 | Variante im Fall auf Tag 62 (nach beiden Zählungen außerhalb), `imRahmenOhneGeburtstag` und `rahmen_lesarten_unterscheiden_sich_nur_an_einem_tag` neu. |
| 6 | `meldung_drei_plus_zehn`, `luecke_am_anfang_schadet`, `spaetester_beginn`, `betrag_2025_bis_2028_gleich`, `ab_2029_offen`, `kuerzung_hoechstens_betrag` im Docstring und in den Befunden als ausgewiesen gekennzeichnet. |
| 7 | Befund und Frage nennen „Anwendung“ von RS0129363. |
| 8 | Mittelung über den ganzen Aufenthalt als Lesart in Befund und Docstring. |
| 9 | Zählung der 182 Tage („ab der Geburt“) im Abschnitt zur Zählung als Lesart; `aenderung_grenzen` heißt Lesart. |
| 10 | `Familienzeit.pruefen`: RS0132552 nur für einen Überhang nach dem Bezug; ein Überhang vor dem Bezug bleibt `offen` (neues Beispiel in `geringer_ueberhang_schadet_nicht`); `## Nicht modelliert` nennt die fehlende Verbindung zu Z 5. |
| 11 | Docstring von `jahre_ohne_betrag` berichtigt (2016 vor dem Inkrafttreten). |
| 12 | Satz allgemein für jedes Jahr 2025 bis 2028, umbenannt in `gesamt_grenzen_2025_bis_2028`. |
| 13 | Rundung der Hälfte beim Ersatz als offene Lesart in Docstring und `## Nicht modelliert`. |
| 14 | Neuer Satz `pruefen_gruende`: jeder weitere `Grund` und der Offen-Ausgang über `hindernis` (offener Mittelpunkt, offener Überhang); `haushalt_ausgaenge` mit offenem Ausgang bei `.kindImKrankenhaus`. |
| 15 | Zitat § 2 Abs 3b mit „[…]“. |
| 16 | Abschnitt `## Spannungen` im Kopf von `FamZeitbG/Anspruch.lean` (Wortlaut „ausschließlich“ gegen RS0133955, daneben RS0133088), Vergleich `nachWortlaut`/`nachRS0133955` mit `wortlaut_und_rs0133955_verschieden`. |

Hinweise: Der Befund für die Startseite nennt jetzt beide Rechtssätze; die geänderte Fassungsangabe in § 12 Abs 10 steht in den Befunden von `FamZeitbG/Hoehe.lean`. Die Issue-Kandidaten A bis C bleiben offen (Entscheidungstexte nicht gelesen) und stehen im PR-Text unter den offenen Punkten.

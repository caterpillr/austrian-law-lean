# Review der Lean-Aussagen zur Schülerbeihilfe (SchBG)

Reviewer: ein zweites Modell (GPT-5.6), nur die Lean-Aussagen. Branch `pr/schbg-schuelerbeihilfe`, Stand 11. 12. 2026.
Geprüft: `AustrianLawLean/SchBG/Anspruch.lean` (20 Theoreme), `SchBG/Hoehe.lean` (36), `SchBG/Besondere.lean` (8),
`Fragen/Schuelerbeihilfe.lean` (6), `Faelle/Schulbeihilfe.lean` (4); dazu die Zeile „Schülerbeihilfe“ in `site/befunde.md`
(Z. 42) und die SchBG-Zeilen in `site/module.md` (Z. 72–74, 1181).

Methode: Statements und Kopftexte gelesen, Zahlen von Hand nachgerechnet, Stichproben in
einer Testdatei außerhalb des Repositorys mit `#eval` (Ergebnis siehe Funde 1, 3, 7, 9, 12, 19, 21).
Nicht geprüft: Zitate gegen RIS, VwGH-, BVwG- und Verordnungstexte (kein Netz). Geprüft wurde nur die interne
Konsistenz: Die drei Beitragstabellen stimmen mit den „statt“-Beträgen der Verordnung 2026 überein, die
Staffelgrenzen sind arithmetisch stimmig.

## Vorab: Prüfpunkte 5 und 1

* **Punkt 5 (verbotene Konstrukte):** keine Treffer für `sorry`, `axiom`, `native_decide`, `decide +native`,
  `#exit`, `implemented_by`, `debug.`. `decide +kernel` wird in mehreren Theoremen verwendet; das ist nach der
  Vorgabe nicht verboten und hat keine Achsen.
* **Punkt 1 (leere Hypothesen):** Keine Hypothese ist unerfüllbar oder leer. Instanzen: `z3_faengt_auf` mit
  `.drittstaatUebereinkommen .nein` und `true`; `altersgrenze_hoechstens_vierzig` mit `⟨480, false, 0, 0⟩`;
  `selbsterhalter_eltern_egal` mit `erhoehung = some .selbsterhalt` (Beispiel `selbsterhalter_beispiel`);
  `vwgh_ehegatte_muss_selbst_aufgeben` mit `ehegatte.aufgegeben = false` (Beispiel `ehegatte_beispiel`);
  `spaeter_nie_mehr` mit `k = 4`, `l = 5`; `elternstaffel_grenzrate` mit der geordneten Tabelle `betraege2026`
  (per `decide` erfüllt).

## Funde

### Klasse 1: Aussage falsch oder über das Gesetz irreführend

**1. Anspruch.lean:205–214, `schuleFuerHeimbeihilfe`, Zeile 212 (`.sonderschule => 9 ≤ schulstufe`).**
Der Zitatsatz in Z. 43–45 lautet „einer Polytechnischen Schule, einer Sonderschule oder einer mittleren oder höheren
Schule ab der 9. Schulstufe“. Ob „ab der 9. Schulstufe“ nur für die mittlere/höhere Schule gilt oder für alle drei
Schularten, lässt der Wortlaut offen. Das Modell wählt die zweite Lesart, ohne sie zu markieren. Instanz:
`schuleFuerHeimbeihilfe .sonderschule 1 = false` (per `#eval` geprüft). Nach der anderen Lesart wäre das `true`.
Fix: Die Lesart im Docstring (Z. 209–210) als Annahme nennen, oder die Sonderschule ohne Stufengrenze modellieren und
die Grenze als Parameter führen. Vorher RIS-Materialien oder Richtlinien prüfen (Quelle, nicht Sekundärtext).

**2. Hoehe.lean:124–133 (Rechtsprechung BVwG W128 2235160-2), Z. 144 (Befund) und `site/befunde.md` Z. 42.**
Die Entscheidung betrifft einen Antrag im Juni für das **Sommersemester**. Dafür gilt die Halbjahresregel des § 18 Abs 3
(Ende Dezember bzw. Mai), nicht die Unterrichtsjahr-Regel, die das Modell rechnet. Die Entscheidung zeigt nur, dass
der Antragsmonat in diesem Fall mitzählt. Die Aussagen „so auch BVwG W128“ (Z. 144), „Stütze für
`gebuehrendeZehntel`“ (Z. 133) und „gestützt auf das BVwG“ (befunde.md Z. 42) überschätzen die Quelle. Fix: als
Analogie kennzeichnen („analog zur Semesterregel, BVwG W128 2235160-2“) und die Lesart im Befund klar nennen.

### Klasse 2: Prosa verspricht mehr als der Beweis, Ausgänge nicht erreicht

**3. Anspruch.lean:216–222, `schulstufe_grenzen`.**
Der Docstring sagt „in der 8. keines; ab der 10. Schulstufe beides“. Geprüft werden nur: Schulbeihilfe 9 (falsch),
Schulbeihilfe 10 (wahr), Heimbeihilfe 8 (falsch), Heimbeihilfe 9 (wahr). Nicht geprüft: Schulbeihilfe in der 8.,
Heimbeihilfe in der 10. Schulstufe. Fix: zwei Konjunkte ergänzen.

**4. Anspruch.lean:379–386, `grund`: der Ausgang `.offen` für die Schulbeihilfe wird in keinem Beispiel erreicht.**
Die Beispiele (`hak_neunte_und_zehnte`, `weg_offen`, `nicht_beduerftig`) erreichen `.offen` nur bei
Heim- und Fahrtkostenbeihilfe. Instanz: `{ hakSchuelerin 10 with stellung := .ewrOderEu .offen }` ergibt
`⟨.offen, .offen, .offen⟩` (per `#eval` geprüft). Fix: dieses Beispiel aufnehmen.

**5. Hoehe.lean:520–527, `elternVerminderung`: die Zweige `.verheiratet`, `.semesterSelbsterhalt` und
`.elternVerstorben` werden nie ausgerechnet.** Nur `.selbsterhalt` kommt in `selbsterhalter_beispiel` vor. Die
übrigen Fälle stehen nur als Hypothese in `selbsterhalter_eltern_egal`. Fix: Beispiel „verheiratet, Eltern 60 000
Euro“, erwartet 2 878 Euro wie beim Selbsterhalter.

**6. Hoehe.lean:425–431, `absetzbetrag`: die Kategorien `.bis8` und `.auswaertsOderStudium` werden nie gerechnet.**
Beispiele gibt es nur für `.vorschule` (`absetzbetrag_behindert`) und `.nach8` (`absetzbetrag_grenze`). Fix:
Beispiele ergänzen (Beträge 2026: 5 000 bzw. 8 323 Euro).

**7. Hoehe.lean:642–651, `verdoppelt_grenzrate`: der Docstring behauptet „bei beiden Beihilfen zusammen um höchstens
25 %“.** Bewiesen ist nur die Grenzrate je Beihilfe. Die Summe folgt aus dem Beweis, ist aber kein Theorem. Fix: Satz
für `verdoppelt(.schul) + verdoppelt(.heim)` mit der Schranke `50 · d` hinzufügen.

**8. Hoehe.lean:665–668, `betrag_monoton_eltern`, und Befund Z. 149–150 („mehr Elterneinkommen gibt nie mehr
Beihilfe“).** Bewiesen nur für `elternFall`: gemeinsame Bemessungsgrundlage, ohne Erhöhung, ohne eigenes Einkommen.
Getrennte Eltern, Erhöhungen, Ehegatte sind nicht erfasst. Die Aussage stimmt dort wohl auch (die Eltern gehen nur
mit negativem Vorzeichen ein), ist aber nicht bewiesen. Fix: über beliebige `Fall` quantifizieren oder die Prosa auf
`elternFall` einschränken.

**9. Hoehe.lean:673–696 (`schulbeihilfe_null`, `heimbeihilfe_null`, `voller_grundbetrag`) und Befund Z. 151–155;
Fragen.lean:52–54.** Die Befunde „ab 28 604,41 Euro keine Schulbeihilfe mehr“ und „bis 10 506 Euro der volle
Grundbetrag“ sind Punktprüfungen an der Grenze. Die allgemeine Aussage folgt aus `betrag_monoton_eltern`, wird aber
nicht zitiert. Die Frage „Mehr AMS-Leistung bis 1 800 Euro ändert an der Summe nichts“ prüft nur 1 500 Euro.
Fix: Monotonie zitieren oder die Prosa als Punktaussage formulieren.

**10. Besondere.lean:113–121, `ams_ueber_der_haelfte` und `gesamt_formel`; Befund Besondere.lean:44–47 („3/2 · s“).**
Die Hälfte wird per Nat-Division abgerundet. Bei ungeradem Cent-Betrag gilt nicht „3/2 · s“. Instanz: `s = 3`,
`a = 3`: Gesamt 4 Cent statt 4,5 Cent (Lean: `nachAms 3 3 + 3 = 4`, Formel `max 3 (min 6 4) = 4`). Die Rundung ist
keine Vorgabe des Gesetzes und steht nicht als Lesart da; der Befund sagt nur „bei geraden Cent“ in einer Klammer.
Fix: als Lesart kennzeichnen oder eine Hypothese `s % 2 = 0` aufnehmen.

**11. Hoehe.lean:141–144 („Ein Tag zu spät kostet vier Zehntel“) und Hoehe.lean:759–762.**
Das Modell ist monatsgenau (`imMonat k`). Die Aussage über einen Tag wird nicht bewiesen. Fix: „ein Monat zu spät“
bzw. „Antrag im Jänner statt Dezember“ schreiben.

**12. Hoehe.lean:171–181, Annahme (1): „ab etwa 28 600 Euro“.**
Nachgerechnet: `elternstaffel` ergibt bei 28 604,40 Euro 3 789 Euro; die Vergleichsgrenze liegt bei 3 790 Euro,
also bei etwa 28 608 Euro (Steigung 0,25 Euro je Euro). Die Zahl ist ungenau, die Aussage im Kern richtig. Fix:
„etwa 28 608 Euro“.

**13. Fragen.lean:36–40, Antwort zum Ehegatten.** Die Antwort sagt „deine eigenen Erwerbseinkünfte zählen nicht,
wenn du für mindestens ein Jahr zur Aufnahme des Schulbesuchs aufgehört hast“. Der Wortlaut des § 3 Abs 6 verlangt
zusätzlich „vor der ersten Zuerkennung“; `Aufgabe` (Anspruch.lean:304–312) bildet das nicht ab. Fix: Zusatz in der
Antwort oder im Docstring von `Aufgabe`.

**14. Hoehe.lean:439–441, `absetzbetrag_behindert`.** Der Docstring sagt „ein erheblich behindertes Kind unter sechs“.
„Unter sechs“ ist nicht modelliert; die Kategorie `.vorschule` ist eine Eingabe. Fix: „Kind in der Kategorie
`.vorschule`“.

### Klasse 3: Kennzeichnung, Benennung, Typ (Regel Wertung/„ausgewiesen“)

**15. Anspruch.lean:325–330, `vwgh_ehegatte_muss_selbst_aufgeben`, mit Befund Z. 91–92 und Spannung Z. 125–127.**
Der Beweis ist `simp` über die Definitionen `einkuenfteZaehlen` und `ausserBetracht`; er prüft das Modell, nicht den
Rechtssatz. Der Docstring sagt „ausgewiesen“, der Befund nennt es „Rechtsprechungssatz“. Das widerspricht sich.
Fix: Theorem umbenennen (z. B. `modell_ehegatte_ohne_aufgabe_zaehlt`) oder den Befund als Modell-Ergebnis mit
Zitat des Rechtssatzes führen.

**16. Definitionsbeweise als Befund oder Beispiel, ohne „ausgewiesen“.** Diese Theoreme folgen aus `decide`/`rfl` über
Definitionen. Nicht falsch, aber nach Regel als „ausgewiesen“ zu kennzeichnen oder als Modell-Rechnung zu nennen:
* Anspruch.lean: `schulstufe_grenzen` (Befund Z. 85), `altersgrenze_beidseitig`, `altersgrenze_selbsterhalt`,
  `altersgrenze_pflege` (Grenzen „beidseitig“), `ehegatte_beispiel`, `aufgabe_ohne_schulzweck` (Z. 338, „Anwendung“),
  `hak_neunte_und_zehnte`, `weg_offen`, `nicht_beduerftig`, `anspruchsberechtigt_ausgaenge`, `auswaerts_ausgaenge`.
* Hoehe.lean: `absetzbetrag_grenze` (Befund Z. 167–169), `absetzbetrag_behindert`, `freibetrag_gedeckelt`
  (Befund Z. 167–169), `freibetrag_allein`, `halbe_erhoehung_gerundet` (Befund Z. 158–160 und Docstring Z. 601),
  `rundung_grenze`, `eigene_freigrenze`, `ehegatten_freigrenze` („beidseitig“), `antrag_ende_dezember_voll`,
  `antrag_jaenner_sechs_zehntel`, `antrag_juni_und_danach` („Befund, beidseitig“, Z. 759), `jaenner_beispiel`.
Fix: „ausgewiesen (entfaltet die Definition)“ oder „Modell-Rechnung“ in den Docstring, bei Befunden zusätzlich den
Gesetzeswortlaut nennen.

**17. Anspruch.lean:343–351, `wortlautlesart_und_vwgh_verschieden`, `einkuenfteNachSchuelerAufgabe`.** Der Name sagt
„Wortlautlesart“, der Docstring (Z. 343–344) „die vom VwGH verworfene Lesart“, die Spannung (Z. 129–131) „die Lesart“.
Fix: Name zu `alternativeLesart_und_vwgh_verschieden` ändern und den Wortlaut-Bezug in der Spannung begründen.

**18. Anspruch.lean:308–309 (`Aufgabe.zurAufnahmeDesSchulbesuchs : Bool`) und Anspruch.lean:368
(`Antrag.beduerftig : Bool`); Typ statt Wertung.**
* Beide sind Rechtsfragen (Zweck nach BVwG W277; Bedürftigkeit nach § 2 Z 1), keine Tatsachen. Nach Regel gehören sie
  als `Wertung` mit Default `.offen` modelliert.
* Ein `false` wirkt wie „nein“, obwohl es „nicht festgestellt“ heißen kann. Instanz:
  `einkuenfteZaehlen ⟨true, true, false⟩ ⟨false, false, false⟩ = (true, true)` (per `#eval` geprüft): „Zweck nicht
  festgestellt“ und „Zweck verneint“ ergeben dasselbe Ergebnis.
* Der Docstring von `Antrag.beduerftig` (Z. 367–368) sagt „bedürftig nach der Rechnung in `SchBG/Hoehe.lean` (dort
  `Ergebnis.beihilfe`)“. Es gibt keine Verbindung: `beduerftig := true` lässt sich mit `ergebnis … = .keineBeihilfe`
  kombinieren, ohne dass ein Theorem das ausschließt.
Fix: `Wertung` (bzw. `…Festgestellt`) verwenden; `beduerftig` aus `Ergebnis` ableiten, z. B. über eine Funktion
`beduerftigAus : Ergebnis → Wertung`.

**19. Hoehe.lean:506–512, `Fall`: Defaults `erhoehung : Option … := none` (Z. 510) und `behindert : Bool := false`
(Z. 512), obwohl der Docstring (Z. 506–507) „ohne Voreinstellung“ verspricht.** Instanz:
`teilEuro betraege2026 { art := .schul, eltern := .keine, eigeneBemessungsgrundlage := 0,
ehegattenBemessungsgrundlage := 0 } .schul = 1895` (per `#eval`): ohne Angabe von Erhöhung und Behinderung wird still
angenommen, es gebe beides nicht. Fix: Felder ohne Default, oder die Tatsache ausdrücklich in `ohneEinkommen` setzen.

**20. Quellen und Verknüpfung zwischen Modulen.**
* Hoehe.lean:23–29: Die Zitate enden bei Abs 2 Z 3 („[…]“). `Erhoehungsgrund.semesterSelbsterhalt` (Z. 491) ist im
  Kopf nicht belegt.
* Hoehe.lean:262: `absetzAuswaertsOderStudium := 6676` (§ 12 Abs 9 Z 4 in `betraegeGesetz`) ist im Kopf nicht
  zitiert; die Quelle endet bei Z 3 („5 336 Euro“).
* Anspruch.lean:252–253 (`Alter.selbsterhalter`) und Hoehe.lean:488–489 (`Erhoehungsgrund.selbsterhalt`) beschreiben
  dieselbe Tatsache. Es gibt keine Verbindung; eine Kombination mit `selbsterhalter := false` und
  `erhoehung := some .selbsterhalt` ist möglich. Fix: eine Quelle wählen oder eine Konsistenzfunktion ergänzen.

**21. Hoehe.lean:722–730, `getrennt_guenstiger`.** Der Name sagt „getrennt ist günstiger“ als allgemeine Aussage. Der
Docstring nennt sie „Beispiele … nicht allgemein bewiesen“, drei Instanzen. Fix: `getrennt_beispiele` (oder ähnlich).

**22. `site/befunde.md` Z. 42 (Schülerbeihilfe-Zeile) und `site/module.md`.** Die Befundzeile nennt keinen
Theoremnamen. Das macht die Behauptung nicht prüfbar; siehe auch Fund 2. Die SchBG-Zeilen in `module.md`
(Z. 72–74 und 1181) zitieren 15 Namen; alle existieren und passen zu ihrem Inhalt.
Fix: die Namen aus Hoehe.lean (`beide_nie_weniger`, `antrag_jaenner_sechs_zehntel` usw.) in die Befundzeile setzen.

### Klasse 4: Formales

**23. Hoehe.lean:320:** „das am 1. September des Jahres jahr beginnt“ (Tippfehler: „Jahres“).

**24. Hoehe.lean:745–754, `gebuehrendeZehntel`:** `.imMonat 0` ergibt 10. Der Docstring nennt die Monate 1 bis 10;
eine Hypothese `k ≥ 1` fehlt. Fix: Hypothese oder Doc-Notiz.

## Geprüfte Theoreme

Geprüft wurden alle 74 Theoreme der fünf Dateien (Aussage und Docstring); was oben nicht als Fund steht, war ohne
Beanstandung.

## Zusammenfassung der Zählung

* Klasse 1: 2 Funde (1, 2).
* Klasse 2: 12 Funde (3–14).
* Klasse 3: 8 Funde (15–22; Fund 16 umfasst viele Theoreme).
* Klasse 4: 2 Funde (23, 24).
* Keine verbotenen Konstrukte (Punkt 5). Keine leeren Hypothesen (Punkt 1).

---

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 | Lesart gekennzeichnet (Annahme 3, Docstring von `schuleFuerHeimbeihilfe`). |
| 2 | Geändert: als Analogie gekennzeichnet, Gerichtsstelle mit dem Datum 19.06.2020 zitiert. |
| 3 | Geändert: `schulstufe_grenzen` prüft alle sechs Werte. |
| 4 | Geändert: `stellung_offen`. |
| 5 | Geändert: `andere_gruende_beispiel` (verheiratet, Semester-Sonderform, und verstorbene Eltern mit Elterneinkommen in der Eingabe). Der Zweig `elternVerstorben` war schon in `halbe_erhoehung_gerundet` gerechnet. |
| 6 | Geändert: `absetzbetrag_kategorien`. |
| 7 | Geändert: `verdoppelt_grenzrate_beide`. |
| 8 | Geändert: Docstring nennt `elternFall` und seine Annahmen; der Befund sagt „wenn nur Elterneinkommen zählt“. |
| 9 | Geändert: Docstrings verweisen für jede höhere Bemessungsgrundlage auf `betrag_monoton_eltern`; die Frage zur AMS-Leistung verweist auf `ams_ueber_der_haelfte` (für jede Leistung zwischen der Hälfte und dem Eineinhalbfachen). |
| 10 | Geändert: Lesart im Docstring von `nachAms`. |
| 11 | Geändert: „Antrag im Jänner statt im Dezember“. |
| 12 | Geändert: „etwa 28 608 Euro“. |
| 13 | Geändert: „vor der ersten Zuerkennung“ in der Antwort. |
| 14 | Geändert. |
| 15 | Geändert: Der Befund nennt den Satz eine Umsetzung des Rechtssatzes und „ausgewiesen“; der Name bleibt, weil er sagt, was der Rechtssatz verlangt. |
| 16 | Teilweise: Die als „Befund“ bezeichneten Auswertungen (`schulstufe_grenzen`, `halbe_erhoehung_gerundet`, `schulbeihilfe_letzter_euro`, `heimbeihilfe_letzter_euro`, `antrag_ende_dezember_voll`) heißen jetzt „ausgewiesen“ oder „Rechnung im Modell“. Die übrigen sind Grenz- und Nicht-Leerheitsbeispiele, die `PAKET.md` für jede Grenze verlangt, und werden nicht als Befund verkauft. |
| 17 | Geändert: `andere_lesart_und_vwgh_verschieden`; der Docstring sagt, warum der Wortlaut beide Lesarten trägt. |
| 18 | Geändert: Zweck der Berufsaufgabe und Bedürftigkeit sind `Wertung`en; `beduerftigNachRechnung` verbindet die Bedürftigkeit mit der Rechnung. |
| 19 | Geändert: keine Voreinstellungen in `Fall`. |
| 20 | Geändert: Zitate um § 12 Abs 2 Z 3 und Abs 9 Z 4 ergänzt. `Alter.selbsterhalter` (§ 2 Z 2) und `Erhoehungsgrund.selbsterhalt` (§ 12 Abs 2 Z 2) bleiben getrennte Eingaben zweier Bestimmungen; nicht verbunden. |
| 21 | Geändert: `getrennt_beispiele`. |
| 22 | Geändert: Befundzeile nennt die Sätze. |
| 23 | Geändert. |
| 24 | Geändert: Docstring von `Antrag.imMonat`. |

Keine Rechtsauskunft. Siehe README.

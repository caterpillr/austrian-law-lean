# Semantische Gegenprüfung: Landesjagdgesetze (Salzburg, Kärnten, Wien)

Geprüfte Dateien:
- `AustrianLawLean/SbgJagdG/Jagdkarte.lean` (Salzburger Jagdgesetz 1993: §§ 41, 42, 43, 44, 48)
- `AustrianLawLean/KtnJG/Jagdkarte.lean` (Kärntner Jagdgesetz 2000 – K-JG: §§ 37, 38, 40)
- `AustrianLawLean/WrJagdG/Jagdkarte.lean` (Wiener Jagdgesetz: §§ 50, 51, 53)
- `AustrianLawLean/Fragen/Jagdgesetze.lean` (sechs Fragen)

## Kurzüberblick der Prüfpunkte

1. **Wörtliche Zitate:** Alle in Anführungszeichen gesetzten Zitate im Dateikopf aller drei Module stimmen wörtlich mit den RIS-Texten (`LSB40015761`, `LSB40016910`, `LSB40016911`, `LSB40030149`, `LSB40004069`, `LKT40020193`, `LKT40020194`, `LKT40020195`, `LWI40008232`, `LWI40008233`, `LWI40008235`) überein.
2. **Ungleichungen, Konjunktionen/Disjunktionen und Verneinungen:** Alle Altersgrenzen (`16 ≤ lebensjahre`, `lebensjahre < 16`, `lebensjahre < 18`, `18 ≤ lebensjahre`), Geltungsdauern (1, 3 und 14 Tage) sowie die booleschen Verknüpfungen sind richtig herum modelliert und an den Grenzen (15/16 sowie 17/18 Jahre) beidseitig abgesichert. Es fehlen jedoch mehrere gesetzliche Tatbestände und Ausschlussgründe (siehe Klasse 2 und 3).
3. **Kleene-Verknüpfungen:** Die Verknüpfungen (`und`, `oder`, `nicht`, `ofBool`) setzen das Prinzip „feststehende Tatsache / feststehender Verweigerungsgrund schlägt offene Wertung; erfüllte Tatsachen lassen offene Wertung offen“ in allen drei Modulen korrekt um. Ein Befund in `SbgJagdG/Jagdkarte.lean` geht jedoch über den tatsächlich bewiesenen Einzelfall hinaus.
4. **Lesarten und Annahmen:** Die Lesart zu § 37 Abs 4 lit b K-JG (dass die Wiederholungsbefürchtung nur für den Wiederholungsfall gilt) sowie die offene Lesart zu § 48 Abs 3 Satz 2 SbgJagdG (ausländische Jagdgäste) sind im Dateikopf ausdrücklich als Lesart bzw. ungeklärt markiert. Mehrere andere Vereinfachungen und Annahmen fehlen jedoch in `## Annahmen` bzw. in den Antworten unter `Fragen/Jagdgesetze.lean`.

---

## Klasse 1 — Verdrehte Ungleichungen / falsche Rundungsrichtung

Keine Funde.

---

## Klasse 2 — Direkte sachliche Widersprüche

### 2.1 `AustrianLawLean/SbgJagdG/Jagdkarte.lean` (Z. 85–119, `Bewerber`, `verweigerung`, `jahresjagdkarte`): § 44 Abs 1 Z 5 SbgJagdG fehlt vollständig
- **Behauptung im Code/Docstring:** `verweigerung` (Z. 106–109) beansprucht, den Verweigerungsgrund nach § 44 Abs 1 abzubilden („Die feststehenden Tatsachen (Z 1, Z 3) gehen vor, die Wertungen (Z 2, Z 4) bleiben offen“). Unter `## Nicht modelliert` (Z. 66–74) wird § 44 Abs 1 Z 5 nicht genannt.
- **Gesetzestext (`LSB40030149`, § 44 Abs 1 Z 5 SbgJagdG):**
  > „Die Ausstellung der Jahresjagdkarte ist Personen zu verweigern, […] 5. die auf Grund eines Erkenntnisses des Ehrengerichtes der Salzburger Jägerschaft aus dieser ausgeschlossen wurden oder gegen die in einem anderen Bundesland eine gleichartige Maßnahme verhängt wurde, auf die Dauer des Ausschlusses.“
- **Widerspruch / Gegenbeispiel:** Eine Person, die durch Erkenntnis des Ehrengerichts der Salzburger Jägerschaft ausgeschlossen wurde, aber alle übrigen Voraussetzungen erfüllt (`beispielBewerber 30 nein nein`), erhält im Modell `jahresjagdkarte = ja`, obwohl ihr die Jahresjagdkarte zwingend zu verweigern ist.

### 2.2 `AustrianLawLean/KtnJG/Jagdkarte.lean` (Z. 77, Z. 181–191, `Gast`, `gastberechtigt`): § 40 Abs 5 K-JG fehlt und wird unter `## Nicht modelliert` irreführend eingeordnet
- **Behauptung im Code/Docstring:** Der Docstring zu `gastberechtigt` (Z. 189) besagt uneingeschränkt: „§ 40 Abs 1: Der Jagdausübungsberechtigte darf eine Gastkarte ausfolgen, wenn einer der beiden Wege gilt.“ In `## Nicht modelliert` (Z. 77) steht lediglich: „§ 40 Abs 4 bis 8 (Verzeichnis, Formulare) und § 40a.“
- **Gesetzestext (`LKT40020195`, § 40 Abs 5 K-JG):**
  > „(5) An die im § 38 bezeichneten Personen dürfen Jagdgastkarten nicht ausgefolgt werden.“
- **Widerspruch / Gegenbeispiel:** § 40 Abs 5 ist keine bloße Verzeichnis- oder Formularvorschrift, sondern erstreckt sämtliche Ausschlussgründe des § 38 (u. a. Minderjährige unter 16 Jahren, 16- und 17-Jährige ohne Zustimmung, Waffenverbot nach § 12 WaffG, Gefährdung der öffentlichen Sicherheit) auf Jagdgastkarten. Im Modell liefert `gastberechtigt { anderesBundeslandJahreskarte := true, auslandKarteUndHaftpflicht := false }` stets `true`, selbst wenn ein Ausschlussgrund nach § 38 vorliegt.

### 2.3 `AustrianLawLean/KtnJG/Jagdkarte.lean` (Z. 101–104, Z. 115–119, `Bewerber`, `keinesfallsUnverlaesslich`): Übertretung des Waffengesetzes nach § 37 Abs 4 lit b K-JG fehlt im Modell
- **Behauptung im Code/Docstring:** Im Dateikopf (Z. 19) wird der Fall „oder des Waffengesetzes […]“ aus § 37 Abs 4 lit b zitiert. In `Bewerber` (Z. 101–104) und `keinesfallsUnverlaesslich` (Z. 117–119) existieren jedoch nur `litBSchwer` (Weidgerechtigkeit oder verabscheuungswürdige Begehung) und `litBWiederholt` (wiederholte andere Übertretungen). In `## Nicht modelliert` (Z. 68–77) wird diese Auslassung nicht ausgewiesen.
- **Gesetzestext (`LKT40020193`, § 37 Abs 4 lit b K-JG):**
  > „[…] oder des Waffengesetzes bzw. vergleichbarer gesetzlicher Bestimmungen eines anderen Staates […] bestraft worden ist, wenn nach der Eigenart der strafbaren Handlung und nach der Persönlichkeit des Bestraften die Begehung der gleichen oder einer ähnlichen Verwaltungsübertretung zu befürchten ist.“
- **Widerspruch / Gegenbeispiel:** Eine Person, die (einmalig) wegen einer Übertretung des Waffengesetzes bestraft wurde und bei der eine Wiederholung zu befürchten ist (`litBSchwer := false`, `litBWiederholt := false`, `befuerchtet := ja`), bleibt im Modell mit `keinesfallsUnverlaesslich = nein` (und damit bei `verlaesslich = ja` mit `jagdkarte = ja`) zulässig, obwohl § 37 Abs 4 lit b sie als keinesfalls verläßlich einstuft.

### 2.4 `AustrianLawLean/WrJagdG/Jagdkarte.lean` (Z. 47–49, Z. 87–88, Z. 113–114, `altersUnzulaessig`, `## Befunde`): „erforderliche“ Ausnahmebewilligung in § 53 Abs 1 lit b WrJagdG falsch gegen Salzburg abgegrenzt
- **Behauptung im Befund (Z. 47–49):** „Bei 16 und 17 Jahren verweigert § 53 Abs 1 lit b schon, wenn nur eines fehlt, die Zustimmung des gesetzlichen Vertreters oder die waffenrechtliche Ausnahmebewilligung. Kärnten verlangt nur die Zustimmung, Salzburg die Ausnahme nur, wenn sie erforderlich ist.“ Entsprechend verlangt `altersUnzulaessig` (Z. 114) `waffenAusnahme` für 16- und 17-Jährige unbedingt (ohne Feld `waffenAusnahmeNoetig` und ohne entsprechende Deklaration unter `## Annahmen`).
- **Gesetzestext (`LWI40008235`, § 53 Abs 1 lit b WrJagdG):**
  > „b) Jugendlichen vom vollendeten 16. Lebensjahr bis zum vollendeten 18. Lebensjahr, wenn sie ohne Zustimmung des gesetzlichen Vertreters ansuchen oder keine nach den waffenrechtlichen Vorschriften erforderliche Ausnahmebewilligung zum Besitz von Jagdwaffen und Jagdmunition besitzen;“
- **Widerspruch:** Auch das Wiener Jagdgesetz stellt ausdrücklich auf eine „nach den waffenrechtlichen Vorschriften **erforderliche** Ausnahmebewilligung“ ab. Die Gegenüberstellung im Befund, nur Salzburg verlange die Ausnahme „nur, wenn sie erforderlich ist“, widerspricht dem zitierten Wortlaut des § 53 Abs 1 lit b. Wenn für 16- und 17-Jährige unterstellt wird, dass nach § 11 WaffG stets eine Ausnahmebewilligung erforderlich ist, handelt es sich um eine zu deklarierende Annahme, nicht um einen Wortlautunterschied zum Salzburger Gesetz.

### 2.5 `AustrianLawLean/WrJagdG/Jagdkarte.lean` (Z. 82–119, `Bewerber`, `altersUnzulaessig`, `tatsachenVerweigern`): „Entmündigte“ aus § 53 Abs 1 lit a WrJagdG fehlen im Modell
- **Behauptung im Code/Docstring:** Der Docstring zu `tatsachenVerweigern` (Z. 116) behauptet: „§ 53 Abs 1: die Tatsachen, die die Ausstellung verweigern (alle Buchstaben außer lit h).“ In `## Nicht modelliert` (Z. 64–71) wird dieser Teil von lit a nicht genannt.
- **Gesetzestext (`LWI40008235`, § 53 Abs 1 lit a WrJagdG):**
  > „a) Unmündigen, Entmündigten und Jugendlichen unter 16 Jahren;“
- **Widerspruch:** `altersUnzulaessig` (Z. 113–114) prüft nur `b.lebensjahre < 16`. Der Verweigerungsgrund für „Entmündigte“ (historische Bezeichnung im Wr. JagdG 1948 für Personen unter Sachwalterschaft/Erwachsenenvertretung) fehlt in `Bewerber` und `tatsachenVerweigern`, sodass eine volljährige betroffene Person im Modell `landesjagdkarte = ja` erhält.

---

## Klasse 3 — Überzogene Behauptungen / nicht mitbewiesene Teile

### 3.1 `AustrianLawLean/SbgJagdG/Jagdkarte.lean` (Z. 34, Z. 181–193, `Gast`, `gastkarte`): Vorlaufzeit von zwei Wochen in § 48 Abs 3 Satz 1 nicht modelliert und nicht ausgelistet
- **Behauptung im Code/Docstring:** § 48 Abs 3 Satz 1 wird im Dateikopf (Z. 34–36) wörtlich zitiert; `gastkarte` (Z. 190–193) nennt „§ 48 Abs 1 und 3“ als Gegenstand, enthält aber kein Feld für den Abstand zwischen Ausstellung und Geltungsbeginn. Unter `## Nicht modelliert` (Z. 66–74) fehlt ein Hinweis darauf.
- **Gesetzestext (`LSB40004069`, § 48 Abs 3 Satz 1 SbgJagdG):**
  > „Jagdgastkarten dürfen längstens zwei Wochen vor dem Beginn ihrer Geltung und unter der Voraussetzung, daß kein Verweigerungsgrund gemäß § 44 vorliegt, nur an Personen ausgestellt werden, die eine gültige Jahresjagdkarte eines österreichischen Bundeslandes besitzen.“
- **Begründung:** Eine drei Wochen vor Geltungsbeginn ausgestellte Gastkarte ist nach § 48 Abs 3 Satz 1 unzulässig, wird im Modell aber nicht ausgeschlossen und nicht als ausgelassen dokumentiert.

### 3.2 `AustrianLawLean/SbgJagdG/Jagdkarte.lean` (Z. 50–52, Z. 144–147, `feststehend_schlaegt_offen`): Befund behauptet allgemeine Aussage für Z 2 und Z 4, Satz beweist nur einen Einzelfall
- **Behauptung im Befund (Z. 50–52):** „Liegt eine Verurteilung nach Z 1 fest, ist die Karte `nein`, auch wenn die Gefahr nach Z 2 offen ist. Die Wertung der Z 2 und Z 4 bleibt dann ohne Einfluss.“
- **Tatsächliche Aussage im Lean-Code (Z. 145–147):**
  `theorem feststehend_schlaegt_offen : jahresjagdkarte { beispielBewerber 30 offen nein with vorsaetzlichVerurteilt := true } = nein`
- **Begründung:** Das Theorem beweist nur einen einzigen konkreten Wert (`lebensjahre = 30`, `gefahr = offen`, `keineGewaehr = nein`). Es ist weder über `gefahr` noch über `keineGewaehr` (Z 4) oder `b : Bewerber` allquantifiziert; für `keineGewaehr = offen` wird nichts bewiesen.

### 3.3 `AustrianLawLean/SbgJagdG/Jagdkarte.lean` (Z. 55–57, Z. 208–212, `gast_17_nein`, `gast_18_ja`, `gast_lehrling_17_ja`): Befund zur Jahresjagdkarte nicht durch die zitierten Sätze belegt
- **Behauptung im Befund (Z. 55–57):** „Die Ausnahme betrifft nur das Alter, nicht die Voraussetzung der österreichischen Jahresjagdkarte.“
- **Tatsächliche Aussage im Lean-Code (Z. 203–212):** Alle drei genannten Sätze verwenden `gastBeispiel`, in dem `jahreskarteOesterreich := true` fest vorgegeben ist.
- **Begründung:** Zwar trifft die Aussage auf `def gastkarte` zu, sie ist aber durch keinen der zitierten Sätze belegt (es fehlt z. B. ein Satz mit `lehrlingOderFoerstersch := true` und `jahreskarteOesterreich := false`, der `nein` ergibt).

### 3.4 `AustrianLawLean/WrJagdG/Jagdkarte.lean` (Z. 47–49, Z. 155–159, `sechzehn_grenze`): Nur eine der beiden fehlenden Voraussetzungen geprüft
- **Behauptung im Befund (Z. 47–49) und Docstring (Z. 155):** „verweigert § 53 Abs 1 lit b schon, wenn nur eines fehlt, die Zustimmung des gesetzlichen Vertreters oder die waffenrechtliche Ausnahmebewilligung“ / „Mit 16 braucht es Zustimmung und Ausnahme; fehlt eines, ist die Karte `nein`.“
- **Tatsächliche Aussage im Lean-Code (Z. 156–159):** `sechzehn_grenze` prüft nur `beispielBewerber 16 true false nein = nein` (Zustimmung vorhanden, Ausnahme fehlt) und `beispielBewerber 16 true true nein = ja`. Auch `achtzehn_ohne_zustimmung_ja` (Z. 162–165) prüft bei 17 Jahren nur `false false` (beides fehlt).
- **Begründung:** Der Fall „Zustimmung fehlt, Ausnahmebewilligung vorhanden“ (`beispielBewerber 16 false true nein = nein`) ist in keinem Satz mitbewiesen.

### 3.5 `AustrianLawLean/Fragen/Jagdgesetze.lean` (Z. 20–25, `frage_sbg_16_jahresjagdkarte`): Stillschweigende Annahmen in `beispielBewerber` nicht genannt
- **Behauptung in Frage/Antwort (Z. 20–23):** „Ich bin 16 Jahre alt, habe die Jagdprüfung bestanden, den Beitrag an die Salzburger Jägerschaft bezahlt und keine Verurteilung. Bekomme ich in Salzburg eine Jahresjagdkarte? **Antwort:** Ja. Annahme: Keine Verweigerungsgründe nach § 44 Abs 1 Z 2 und Z 4 liegen vor (Gefahr und Gewähr sind entschieden, nicht offen).“
- **Tatsächliche Aussage im Lean-Code (Z. 24–25, i. V. m. `SbgJagdG/Jagdkarte.lean` Z. 122–131):** `beispielBewerber 16 nein nein` setzt zusätzlich `waffenAusnahmeNoetig := false` und `jagdUebertretungSperre := false` voraus.
- **Gesetzestext (`LSB40016910`, § 42 Abs 2 Z 3; `LSB40030149`, § 44 Abs 1 Z 3, 3a, 5 SbgJagdG):**
  > „3. eine allenfalls erforderliche Ausnahmebewilligung gemäß § 11 Abs 2 Waffengesetz vorliegt“
- **Begründung:** Gerade bei einem 16-jährigen Bewerber ist die Annahme `waffenAusnahmeNoetig := false` (oder das Vorliegen der Ausnahmebewilligung nach § 11 Abs 2 WaffG) rechtlich zentral und darf in der Antwort nicht verschwiegen werden. Ebenso fehlen die Annahmen zu § 44 Abs 1 Z 3 und 3a (keine Sperre wegen Jagd-, Naturschutz-, Tierschutzübertretung oder Nachtzielhilfen; die Frage schließt nur eine gerichtliche „Verurteilung“ aus) sowie zu § 44 Abs 1 Z 5 (kein Ehrengerichtsausschluss).

### 3.6 `AustrianLawLean/Fragen/Jagdgesetze.lean` (Z. 36–42, `frage_ktn_17_zustimmung`): Annahme zu § 38 Abs 1 lit d bis j fehlt in der Antwort
- **Behauptung in Frage/Antwort (Z. 36–39):** „**Antwort:** Ja. Annahme: Die Verläßlichkeit ist festgestellt und keine Verurteilung nach § 37 Abs 4 liegt vor.“
- **Tatsächliche Aussage im Lean-Code (Z. 40–42, i. V. m. `KtnJG/Jagdkarte.lean` Z. 130–140):** `beispielBewerber 17 true ja` setzt zusätzlich `ausschliessungFakten := false` voraus.
- **Gesetzestext (`LKT40020193`, § 37 Abs 1; `LKT40020194`, § 38 Abs 1 lit d bis j K-JG):**
  > „und bei denen kein Ausschließungsgrund nach § 38 vorliegt“
- **Begründung:** Die Antwort verschweigt die im Modell getroffene Annahme, dass kein sonstiger Ausschließungsgrund nach § 38 Abs 1 lit d bis j (z. B. Waffenverbot, körperliche/geistige Mängel, Gefährdung der öffentlichen Sicherheit, Entzug) vorliegt. (Zudem betrifft § 37 Abs 4 lit b verwaltungsstrafrechtliche Bestrafungen, nicht nur gerichtliche „Verurteilungen“.)

---

## Klasse 4 — Kleinere Unschärfen

### 4.1 `AustrianLawLean/SbgJagdG/Jagdkarte.lean` (Z. 4, Z. 22–23, Z. 68, Z. 70, Z. 96, Z. 111): Paragraphen- und Zitat-Ungenauigkeiten
- **Docstring `tatsachenErfuellt` (Z. 111):** Verweist auf „§ 42 Abs 4 (Altersgrenze 16)“. Tatsächlich steht die Altersgrenze 16 in **§ 42 Abs 2 Z 1**; § 42 Abs 4 regelt die Begleitpflicht vor Vollendung des 18. Lebensjahres (`LSB40016910`).
- **Dateikopf / `Bewerber`:**
  - In Z. 4 fehlt `§ 43` in der Überschrift („§§ 41, 42, 44, 48“), obwohl § 43 in Z. 7 und Z. 19 zitiert wird.
  - In Z. 22–23 und Z. 96 (`vorsaetzlichVerurteilt`) wird bei § 44 Abs 1 Z 1 (`LSB40030149`) die zweite Alternative („oder die Verurteilung nicht der beschränkten Auskunft aus dem Strafregister unterliegt“) weggelassen, ohne Hinweis unter `## Nicht modelliert`.
  - In Z. 20–21 und Z. 68 heißt es „§ 43 Abs 2 bis 4“, obwohl § 43 (`LSB40016911`) auch einen **Abs 5** enthält.
  - In Z. 70 heißt es „§ 48 Abs 1 Satz 3 bis 5“, obwohl § 48 Abs 1 (`LSB40004069`) nur vier Sätze umfasst (und Satz 2 — Geltung im bezeichneten Jagdjahr / Jahreswechsel — nicht erwähnt wird).

### 4.2 `AustrianLawLean/SbgJagdG/Jagdkarte.lean` (Z. 195–200, `gast_unter_18_ohne_ausnahme`): Abgeschwächte Aussage durch fixiertes `verweigert := nein`
- **Behauptung im Docstring (Z. 195):** „§ 48 Abs 1: Unter 18 nur für Lehrlinge und Försterschüler; sonst scheidet die Gastkarte aus.“
- **Tatsächliche Aussage im Lean-Code (Z. 196–197):** `gastkarte g nein = nein` fixiert `verweigert` auf `nein`, statt allgemein `(v : Wertung) : gastkarte g v = nein` (insbesondere auch für `v = offen`) zu beweisen.

### 4.3 `AustrianLawLean/KtnJG/Jagdkarte.lean` (Z. 97–98, Z. 105–106, Z. 115–119, `Bewerber`, `keinesfallsUnverlaesslich`): Invertierter Bezeichnername und nicht deklarierte Modellvereinfachungen
- **Bezeichnername `keinesfallsUnverlaesslich` (Z. 117):** Sprachlich bedeutet „keinesfalls unverläßlich“ das Gegenteil von „keinesfalls als verläßlich anzusehen“ (§ 37 Abs 4); im Code steht `keinesfallsUnverlaesslich b = ja` jedoch für „keinesfalls verläßlich“ (korrekt negiert in `verlaesslichW`, Z. 123). Zudem fehlt im Docstring von `keinesfallsUnverlaesslich` (Z. 115–116) der Hinweis „(Lesart)“, der im Dateikopf (Z. 56, Z. 65) und bei `weidgerechtigkeit_allein_nein` (Z. 169) steht.
- **Undeklarierte Vereinfachungen in `Bewerber`:**
  - § 38 Abs 1 lit f K-JG (`LKT40020194`: „Personen, deren bisheriges Verhalten besorgen läßt, daß sie die öffentliche Sicherheit gefährden werden“) ist eine Gefahrenprognose, wird aber ohne Hinweis unter `## Annahmen` im `Bool`-Feld `ausschliessungFakten` (Z. 97–98) als feststehende Tatsache behandelt (anders als die parallele Regelung § 44 Abs 1 Z 2 in Salzburg).
  - Ein einziges Feld `befuerchtet : Wertung` (Z. 105–106) deckt sowohl die Straftat-Prognose nach § 37 Abs 4 lit a als auch die Verwaltungsübertretungs-Prognose nach lit b ab, ohne diese Bündelung unter `## Annahmen` zu erwähnen.

### 4.4 `AustrianLawLean/WrJagdG/Jagdkarte.lean` (Z. 57–58, Z. 68–69, Z. 204–208, `gast_ohne_berechtigung`): Unpassender Satzverweis im Befund und falsche Absatz-/Satzangaben
- **Befund (Z. 57–58):** „Gastkarte ohne Mindestalter in § 51 (`gast_ohne_berechtigung`)“ verweist auf `gast_ohne_berechtigung` (Z. 205–208). Dieses Theorem beweist lediglich `gastberechtigt g = false`, wenn beide Berechtigungswege fehlen, und enthält kein Alter.
- **`## Nicht modelliert` (Z. 68–69):**
  - „Ermäßigte Landesjagdkarte (§ 50 Abs 1)“ steht tatsächlich in **§ 50 Abs 6** (`LWI40008232`), nicht in Abs 1.
  - „§ 51 Abs 2 Satz 2“ existiert nicht: § 51 Abs 2 (`LWI40008233`) besteht aus nur einem Satz („Jagdgastkarten gelten für die Dauer von zwei Wochen ab Ausfolgung und nur für das darauf bezeichnete Jagdgebiet.“).

### 4.5 `AustrianLawLean/Fragen/Jagdgesetze.lean` (Z. 28–33, `frage_sbg_17_gastkarte`; Z. 60–62, `frage_wien_gastkarte_dauer`): Fehlende Teilannahme bzw. nicht ausgewiesene Definitionsentfaltung
- **`frage_sbg_17_gastkarte` (Z. 28–33):** Die Frage gibt nur „kein Lehrling“ an, nicht aber „kein Schüler einer Försterschule“. `gastBeispiel 17 false` setzt `lehrlingOderFoerstersch := false` voraus; die Antwort nennt diese Voraussetzung nicht ausdrücklich als Annahme.
- **`frage_wien_gastkarte_dauer` (Z. 60–62):** `theorem frage_wien_gastkarte_dauer : gastGeltungTage = 14 := rfl` entfaltet lediglich die Definition `gastGeltungTage` (im Docstring nicht als Definitionsentfaltung ausgewiesen) und formalisiert weder „ab Ausfolgung“ noch „nur für das darauf bezeichnete Jagdgebiet“ aus der Antwort.

---

Funde: Klasse 1: 0, Klasse 2: 5, Klasse 3: 6, Klasse 4: 5

## Erledigung

Alle Funde der Klassen 2 bis 4 sind geprüft (gegen Code und RIS-Text, Stand 14. 12. 2026) und behoben oder ausdrücklich
als Annahme oder Nicht modelliert ausgewiesen. Klasse 1 hatte keine Funde. Gate danach erneut gelaufen (siehe PR.md).

| Fund | Prüfung | Erledigung |
|---|---|---|
| 2.1 SbgJagdG § 44 Abs 1 Z 5 (Ehrengericht) | Gesetzestext bestätigt | Feld `ehrengerichtAusschluss` in `Bewerber`, in `verweigerung`; Satz `ehrengericht_nein` |
| 2.2 KtnJG § 40 Abs 5 (keine Gastkarte an Personen nach § 38) | Gesetzestext bestätigt (`LKT40020195`) | Feld `ausgeschlossenNach38` in `Gast`, `gastberechtigt` verneint; Satz `ausschluss_schlaegt_gastkarte` |
| 2.3 KtnJG § 37 Abs 4 lit b, Waffengesetz | Gesetzestext bestätigt | Feld `litBWaffen`, Lesart ausgewiesen (Prognosegruppe), Dateikopf „Annahmen“ |
| 2.4 WrJagdG § 53 Abs 1 lit b, „erforderliche“ Ausnahme | Gesetzestext bestätigt; Befund war falsch | Feld `waffenAusnahmeNoetig`; Befund korrigiert (Salzburg verlangt keine Zustimmung, Wien schon); Satz `sechzehn_grenze` um den Fall „Ausnahme ja, Zustimmung nein“ erweitert |
| 2.5 WrJagdG § 53 Abs 1 lit a „Entmündigten“ | Gesetzestext bestätigt | Feld `entmuendigt` (historischer Begriff, Annahme), in `tatsachenVerweigern` |
| 3.1 SbgJagdG § 48 Abs 3 Satz 1 Vorlaufzeit | Gesetzestext bestätigt | Ausgewiesen unter „Nicht modelliert“ (kein Ausstellungszeitpunkt im Modell) |
| 3.2 SbgJagdG `feststehend_schlaegt_offen` nur Einzelfall | Richtig | Allgemeiner Satz `feststehend_verurteilt_nein` (für jede Wertung Z 2 und Z 4) bewiesen; Einzelfall bleibt als Beispiel |
| 3.3 SbgJagdG Lehrling ohne Jahreskarte | Richtig | Satz `gast_lehrling_ohne_karte_nein` ergänzt |
| 3.4 WrJagdG 16 Jahre, Zustimmung fehlt, Ausnahme vorhanden | Richtig | Im Satz `sechzehn_grenze` mitbewiesen |
| 3.5 SbgJagdG Frage 16 Jahre: Annahmen | Richtig | Antwort nennt Waffenausnahme, Z 3/3a und Z 5 als Annahmen |
| 3.6 KtnJG Frage 17 Jahre: Annahme § 38 lit d bis j | Richtig | Antwort nennt die Annahme |
| 4.1 SbgJagdG Kopf und Verweise | Richtig | § 43 in der Überschrift; § 42 Abs 2 Z 1 statt Abs 4 im Docstring; „§ 43 Abs 2 bis 5“; „§ 48 Abs 1 ab Satz 2“; Strafregister-Vorbehalt am Feld und unter „Nicht modelliert“ |
| 4.2 SbgJagdG `gast_unter_18_ohne_ausnahme` | Richtig | Für jedes `v : Wertung` bewiesen |
| 4.3 KtnJG Name `keinesfallsUnverlaesslich` | Name war missverständlich | umbenannt in `keinesfallsNichtVerlaesslich`; Docstring „ja heißt …“; `gefahr` (lit f) als Wertung; Bündelung von `befuerchtet` als Annahme |
| 4.4 WrJagdG Befundverweis, § 50 Abs 6, § 51 Abs 2 | Richtig (§ 50 Abs 6 bestätigt) | Befund ohne falschen Satzverweis; „§ 50 Abs 6“; „§ 51 Abs 2 Satz 2“ entfernt; `rfl`-Satz als Definition ausgewiesen |
| 4.5 Fragen Sbg 17 Försterschüler; Wien `rfl` | Richtig | Annahme genannt; Wien-Frage durch eine Frage zur Gastkarte (Niederösterreich) ersetzt |

# Review: Feuerwehrgesetze der Länder, Funktionen (28. Dezember 2026)

Zwei unabhängige Gegenprüfungen (je ein Agent, zuerst blind aus Normtext und Signaturen). Keine Rechtsauskunft.

## Teil A: Niederösterreich und Steiermark

Keine Rechtsauskunft. Vorgehen: zuerst blind (Signaturen, Fragen, Normtexte), dann Code und Diff. Kein `lake build`,
keine Änderung an Projektdateien.

Kurzurteil: Zitate und die einfachen Grenzwerte stimmen. Zwei Funde hoch (1, 2), fünf mittel (3 bis 7), der Rest niedrig.

### Blindantworten (Schritt 1)

* NÖ, Unterabschnittskommandant: Nein, „deshalb“ nicht (§ 70 Abs 4 nennt ihn nicht). Deckt sich.
* NÖ, Laienrichter: 39,60 € aufgerundet 40 €. Deckt sich.
* Stmk, 40 %: hängt davon ab, ob es eine verpflichtete Betriebsfeuerwehr ist. **Weicht ab** (Fund 1).
* Stmk, Wahlordnung: am 16. April 2026 genehmigt (drei Monate enden Mi 15.4., Beginn mit Vorlage als Annahme). Deckt sich.
* Grenztage: NÖ Zustellung 15.10.2020 `none`, 16.10.2020 Ende 13.11.2020; Zustellung 26.11.2026 → 24.12. ist frei → 28.12.
  Stmk: 65. Lebensjahr bei Geburt am 29.2. und am Monatsersten als offene Zählweise; Fristende am Sonntag oder Feiertag
  als offen (Funde 2, 7, 8).

### Funde

#### 1. HOCH: Quote gilt nur für die verpflichtete Betriebsfeuerwehr
`StmkFwG/Funktionen.lean` `quoteErfuellt`, `quote_grenzen`, Kopf „Lesarten“ und „Befunde“; `Fragen/FeuerwehrFunktionen.lean`
`frage_stmk_quote`.

§ 10 Abs 3 beginnt: „Für das Zahlenverhältnis gemäß Abs. 2 Z 3 …“. Abs 2 betrifft nur die mit Bescheid vorgeschriebene
Betriebsfeuerwehr. Die freiwillige (Abs 1, „sofern nicht Abs. 2 zur Anwendung kommt“) hat keine Quote.

Die Funktion hat dafür keine Eingabe, und kein Docstring, Kopf oder Befund nennt die Voraussetzung. Die Frage „In unserer
steirischen Betriebsfeuerwehr … 40 % … Ist das zulässig?“ wird mit „Offen. Die Grenze ist 50 %“ beantwortet; für eine
freiwillige Betriebsfeuerwehr ist das falsch.

Zwei weitere Ungenauigkeiten an derselben Stelle:
* Das Verhältnis legt der Verpflichtungsbescheid fest (Abs 2 Z 3). `.ja` ab 50 % sagt nichts darüber, ob ein strengerer
  Bescheid eingehalten ist.
* „eigene Beschäftigte“ (Frage, Befund) ist nicht „§ 10a Abs 1 Z 1 und 3“. Z 3 umfasst auch Dienstverhältnisse zum
  Rechtsträger nach § 10 Abs 7 und zu dessen Mitgliedsbetrieben.

Vorschlag: Parameter `verpflichtet : Bool` (bei `false` Ausgang `none`, also „nicht geregelt“). Name oder Docstring auf
„gesetzliche Untergrenze“ beschränken. Frage mit „mit Bescheid vorgeschriebene Betriebsfeuerwehr“ stellen und
„Mitglieder mit Dienstverhältnis nach § 10a Abs 1 Z 1 oder 3“ schreiben.

#### 2. HOCH: Fristenden auf freien Tagen als harte Enden festgeschrieben
`StmkFwG/Funktionen.lean` `ersatzwahlEinberufungRechtzeitig`, `zustimmungsfristEnde`, Satz `ersatzwahl_nach_entlassung`
(zugleich Schlüsselsatz der Modultabelle).

* Der Satz beweist `ersatzwahlEinberufungRechtzeitig ⟨2027,3,1⟩ ⟨2027,3,30⟩ = some false` und nennt den 29.3. als
  letzten Tag. Der 29.3.2027 ist **Ostermontag**. Mit Verschiebung wäre der 30.3. rechtzeitig.
* `zustimmungsfristEnde ⟨2027,1,10⟩ = some ⟨2027,1,31⟩`: Der 31.1.2027 ist ein **Sonntag**.

An beiden Enden hängt eine Handlung. Nach AGENTS.md („Fristen nie von Hand rechnen“, „Fristen: Rahmen, Beginn,
Richtung“) gehört das über `Grundlagen/Fristende` gerechnet, und wo der Text zur Verschiebung schweigt, ist der
Zwischenraum `offen`. Die Lesart „nicht verschoben“ ist nirgends genannt; der Kopf nennt bei § 31 nur den Beginn, bei
§ 41 nichts. `PRUEFBLATT.md` § 2 nennt die 3 Wochen und 4 Wochen „Zeitabläufe bzw. Lesarten“; bloße Zeitabläufe sind
sie nicht.

Dazu: `zustimmungsfristEnde` wiederholt `Mitglieder.inhaberFristRechnerisch` (dort ehrlich „Rechnerisch“ genannt). Den
Beginn (Wahltag) setzt das Modell ein, obwohl der Text keinen nennt; die Funktion liefert trotzdem ein bestimmtes Datum.

Vorschlag: beide mit zweiseitigem Ende (`Ende`, `Wertung`) wie bei den anderen Fristen; Beispiele mit 29.3./30.3.2027 und
31.1./1.2.2027 als `offen`; Lesarten im Kopf.

#### 3. MITTEL: Verständigung `.ja` ohne Tagesordnung und Ort
`StmkFwG/Funktionen.lean` `bekanntgabeRechtzeitig`.

§§ 8 Abs 5 und 12 Abs 5 verlangen beim Ausschuss und bei der Wehrversammlung „schriftlich unter Anführung der
Tagesordnung“. §§ 8 Abs 6 und 12 Abs 6 verlangen bei Wehr- und Wahlversammlung Zeitpunkt **und Ort** samt Tagesordnung.
Eingaben sind nur `schriftlich` und die Daten. Eine schriftliche Mitteilung ohne Tagesordnung ergibt `.ja`. Ungenannt
bleibt auch, an wen (Bürgermeister, Betriebsinhaber, Bereichs- und Abschnittskommandant: kumulativ).

Vorschlag: Parameter `mitTagesordnung`, `mitOrt` (je nach Empfänger), oder die Funktion auf „Vorlauf und Schriftform“
umbenennen und den Rest unter „Nicht modelliert“ führen.

#### 4. MITTEL: „Vertrag zulässig“ ohne Genehmigung und ohne Verpflichtung
`StmkFwG/Funktionen.lean` `ortsfeuerwehrVertragZulaessig`, `vertrag_grenzen`.

§ 10 Abs 8 setzt einen „nach Abs. 2 zur Errichtung … verpflichteten Betrieb“ voraus. Der Vertrag ist dem Bürgermeister
zur Genehmigung vorzulegen, und die Genehmigung ist zu versagen, wenn Ausrüstung und Einsatzstärke der örtlichen
Feuerwehr nicht reichen. Weder Verpflichtung noch Genehmigungsvoraussetzung sind Eingabe oder Annahme. „Genehmigungsverfahren
… nicht modelliert“ deckt eine materielle Versagungsvoraussetzung nicht. Das Ergebnis `.ja` behauptet mehr als geprüft
ist. Die Dauer in ganzen Monaten verliert zudem Tage (36 Monate und 10 Tage).

Vorschlag: Parameter `verpflichtet`, `kapazitaetReicht : Wertung`; oder Name „…Abschliessbar“ mit ausdrücklicher Annahme.

#### 5. MITTEL: Lehrgangsfrist gibt `none` für alle vor dem 20.8.2026 Gewählten
`StmkFwG/Funktionen.lean` `funktionErloschenOhneLehrgang`, Kopf „Geltungsbeginn“.

Die Funktion sperrt nach `ersteWahl`, nicht nach `tag`. Die Fassung vom 19.8.2026 (`LST40000600`, im Review abgerufen)
enthält § 30 Abs 3 Z 4 Sätze 2 bis 4 inhaltlich gleich (zwei Jahre ab der ersten Wahl, Erlöschen mit Ablauf des letzten
Tages). § 50a Abs 6 hat keine Übergangsregel. Für praktisch jeden heute amtierenden Kommandanten mit offener
Verpflichtung sagt das Modell „weiß nicht“. Der Kopf sagt „frühere Fassungen sind nicht gelesen“, obwohl
`StmkFwG.Mitglieder` §§ 25 bis 28 und 30 bis 33 mit der Fassung vom 19.8.2026 verglichen hat.

Zweitens: `lehrgaengeBesucht` sagt nicht „innerhalb der Frist“. Wer nach Fristablauf besucht hat, ergibt mit `true`
„nicht erloschen“, obwohl die Funktion schon erloschen ist.

Vorschlag: nach `tag` sperren (frühere Fassung zitieren), Parameter `fristgerechtBesucht`.

#### 6. MITTEL: `some false` beim eigenen Abschnitt ist ein Umkehrschluss
`NOeFwG/Funktionen.lean` `eigenerAbschnittMoeglich`, `eigener_abschnitt_grenzen`.

§ 62 Abs 2 Satz 2 ist eine Befugnis („können“). Er verbietet nicht, dass Feuerwehren einer kleineren Gemeinde einen
Abschnitt bilden: Nach Abs 1 und Abs 2 Satz 1 bildet der Landesfeuerwehrrat Abschnitte aus Unterabschnitten oder aus
mehreren aneinandergrenzenden Feuerwehren. Bei 20 000 Einwohnern „nicht möglich“ sagt der Text nicht (AGENTS.md,
„kann … gibt eine Befugnis“; „Schweigen ist nicht nein“).

Vorschlag: `none`/`.offen` statt `false`, oder Name „Sonderbefugnis erfüllt“ (`sonderAbschnittBefugnis`).

#### 7. MITTEL: Genehmigungsfiktion, Ende am freien Tag still nicht verschoben
`StmkFwG/Funktionen.lean` `wahlordnungGiltAlsGenehmigt`.

Vorlage 11.1.2026: Die drei Monate enden am Samstag, 11.4.2026. Das Modell sagt am 12.4. `some true`. Ob § 33 Abs 2 AVG
für die Versagungsfrist der Aufsichtsbehörde gilt, ist offen; die Lesart „nicht verschoben“ steht nicht im Kopf.
(„Zeitablauf, an dem keine Handlung hängt“ passt nicht ganz: Am Ende hängt die Versagung.)

Vorschlag: zwischen 11.4. und 13.4. `offen`, oder Lesart mit Gegenlesart nennen und als Beispiel zeigen.

#### 8. NIEDRIG: 65. Lebensjahr
`StmkFwG/Funktionen.lean` `zugskommandantEnde`.
* `.nein` heißt nicht „Funktion besteht“: § 8 Abs 8 Satz 2 (Erlöschen mit der Periode des neuen Kommandanten) fehlt, und
  „jedenfalls“ ist nur eine Obergrenze. `Mitglieder.funktionErloschen` sagt das im Docstring, hier fehlt es.
* Die Zählweise „ab dem Geburtstag“ steht nur in `Mitglieder`, nicht in diesem Kopf. Bei Geburt am 29.2.1964 gilt das
  Alter im Modell schon am 28.2.2029; das ist eine ungenannte Lesart.
* Der Name nennt nur Zugskommandanten, die Regel gilt auch für Gruppenkommandanten.

#### 9. NIEDRIG: `passivNachNichtannahme false = some true`
§ 26 Abs 6 Satz 3 nennt nur den Ausschluss. `true` liest sich als „hat passives Wahlrecht“, obwohl § 30 Abs 3, § 41 Abs 2
usw. ungeprüft sind. Vorschlag: `ausgeschlossenNachNichtannahme` (Negation) oder Ausgang „nicht durch diese Regel“.

#### 10. NIEDRIG: Beschwerde und Einberufung
* `NOeFwG` § 76 Abs 7 sagt „beim Landesverwaltungsgericht angefochten“. Nach § 12 VwGVG (`NOR40147925`, gelesen) sind
  Schriftsätze bis zur Vorlage **bei der belangten Behörde** einzubringen. Das steht nirgends, auch nicht als Wortlautfrage.
  § 7 Abs 4 VwGVG (`NOR40235305`, im Review gelesen) bestätigt den Beginn mit Zustellung (oder mündlicher Verkündung);
  „hier nicht nachgelesen“ kann entfallen.
* `beschwerdeRechtzeitig` gibt für eine Einbringung vor der Zustellung `true`; `ersatzwahlEinberufungRechtzeitig` gibt für
  eine Einberufung vor der Rechtskraft `true`, obwohl der Text „innerhalb von vier Wochen ab Rechtskraft“ sagt.
  Vorschlag: `none`.

#### 11. NIEDRIG: Unmögliche Eingaben
`quoteErfuellt 0 0` und `eigene > gesamt` ergeben `.ja`; `dritteFunktionZulaessig 3 true` ergibt `some true`, obwohl drei
gewählte Funktionen nach Satz 4 nicht vorkommen dürfen. Vorschlag: `none`.

#### 12. NIEDRIG: Kopftexte und „Nicht modelliert“
* `StmkFwG/Mitglieder.lean` „Nicht modelliert“ führt weiter „§§ 29“ und „die Wahlordnung nach § 29“, obwohl § 29 Satz 4
  jetzt modelliert ist.
* Dieselbe Liste sagt, die Behandlung des vom Betriebsinhaber bestimmten Kommandanten sei nicht modelliert; der Docstring
  von `dritteFunktionZulaessig` beansprucht „Sätze 4, 5 und 7“. Satz 8 (nach Ernennung unmittelbar eine Funktion
  zurücklegen, keine vorherige Erklärung) und Satz 6 (Erlöschen mit Annahme) fehlen in beiden Listen.
* NÖ: § 70 Abs 4 wurde aus „Nicht modelliert“ in `Mitglieder` gestrichen, Satz 2 (Erlöschen des zweiten Stellvertreters
  mit der Verbandsfunktion) ist aber weder modelliert noch gelistet. Ebenso ungelistet: Gleichrangigkeit und
  Sonderdienstgrade (§ 41 Abs 3), Vertretung des Unterabschnittskommandanten (§ 62 Abs 3 letzter Satz), Ausschluss durch
  den Kommandanten (§ 76 Abs 5, unabhängig vom Dienstgrad; `disziplinarbehoerde` gilt nur für Strafen nach Abs 3).
* NÖ „Rechtsprechung“: LVwG-AV-35/001-2017 wendet § 67 Abs 2 der **Dienstordnung** an, nicht eine „Feuerwehrordnung“; der
  dort zitierte § 76 Abs 3 hatte die Dienstgrad-Ausnahme noch nicht. LVwG-AV-40/001-2017 (gleicher Tag, § 41, § 76)
  sagt, dass für den Ausschluss nach § 76 Abs 4 und 5 der Kommandant zuständig ist; die Entscheidung fehlt im Kopf und im
  Prüfblatt.
* NÖ „§ 88 ordnet für laufende Funktionen nichts an“: Übergangsrecht steht in § 87 (Abs 5, 6, 11, 12); dort hinschauen
  und so formulieren.
* Befundtitel „Lücke in der Stellvertreterliste“ wertet; belegt ist nur, dass das Amt nicht genannt ist.

### Prüfblatt: Nachprüfung

* Drei nicht als modelliert geführte Bestimmungen neu gelesen: NÖ § 87 (siehe Fund 12; Abs 11 ist in `Mitglieder`
  berücksichtigt), Stmk § 10a (Z 1 bis 5, Abs 3 Ehemalige; siehe Fund 1), Stmk § 50a (Abs 6 bestätigt den 20.8.2026 für
  §§ 8, 10, 12, 26, 30, 31, 40 Abs 1, 41; § 29 nicht genannt; keine Übergangsregel).
* Rechtsprechungsabfrage NÖ wiederholt (LVwG, Suchworte wie im Prüfblatt): 85 Treffer, stimmt. In den Normangaben keine
  Entscheidung zu §§ 44, 55, 61, 62, 66 Abs 4, 70 Abs 4 oder zum Fristbeginn des § 76 Abs 7 (Normliste durchgesehen,
  nicht alle Volltexte gelesen). Die anderen Länder und Gerichte nicht wiederholt.

### Geprüft und in Ordnung

* `tools/zitate.py` für beide Dateien: „OK“. Die Satznummern der Stmk-Zitate (§ 26 Abs 1, § 29, § 31 Abs 3, § 41 Abs 2
  Satz 4) stimmen.
* Vertretungsreihenfolgen §§ 41 Abs 3, 61 Abs 7, 62 Abs 3.
* Rechnungsprüfer (`jahreInFolge < 2`), Laienrichter (18, aktiv in NÖ), Aufrundung samt `aufwand_aufgerundet` und
  Zahlenbeispielen, sechs Sitzungen.
* Liste der Ämter in § 70 Abs 4; Disziplinarzuständigkeit § 76 Abs 3 (alle drei Ausnahmen).
* NÖ-Frist: 28 Tage, § 33 Abs 2 AVG samt 24.12.; Beispiele 3.7./31.7.2026 und 5.12.2026/4.1.2027.
* Stichtage NÖ laut RIS-Dokumenten (1.1.2016, 5.4.2016, 16.10.2020); Stmk 20.8.2026 und 18.2.2012.
* Quote: Grenzen 50 % und 30 % einschließlich (innerhalb der Lesart aus Fund 1); Vertrag 36 Monate und Beitrag gleich den
  Kosten zulässig.
* Vorlauf 3 und 14 Tage samt `rueckwaerts`; 11.9., 31.8.2026.
* § 29 Beispiele 15.4./16.4.2026; Lehrgangsfrist 1.2./2.2.2029; Funktionsgebühren für die vier genannten Funktionen
  (für den Feuerwehrkommandanten ist `false` nur „kein Anspruch nach § 40 Abs 1“).
* Diff an `Mitglieder`/`Pflichten` sonst konsistent; `site/befunde.md` (NÖ-Satz) deckt sich mit dem Modell.

## Teil B: Oberösterreich, Kärnten, Vorarlberg

Geprüft am 28. Dezember 2026 (unabhängige Gegenprüfung). Keine Rechtsauskunft.

Vorgehen: zuerst nur `blind-b.md` und die Normtexte im Zwischenspeicher, eigene Antworten und Grenztage notiert; danach
Module, Fragen, Diff, Prüfblatt. Kein `lake build` (Gate läuft); Aussagen über Ergebnisse stammen aus dem Lesen der
Definitionen. `tools/zitate.py` habe ich nicht laufen lassen.

### Funde

#### Hoch

**1. Falsche Fundstelle: die Einsatzleitung steht in § 24 Abs 1 der Feuerpolizeiordnung, Abs 2 ist aufgehoben.**
Datei: `VbgFwG/Funktionen.lean` (Zitat im Kopf, Docstring von `technischeLeitung`), `Fragen/FeuerwehrFunktionen.lean`
(`frage_vbg_leitung`), `VbgFwG/Mitglieder.lean` (neue Zeile unter „Nicht modelliert“), `PRUEFBLATT.md`.
Warum: `LVB40003640` sagt „§ 24 Abs. 2 aufgehoben durch LGBl.Nr. 28/1979“. Der Satz „Sie steht unbeschadet einer
Sonderregelung gemäß § 34 Abs. 2 …“ steht in Abs 1; auf ihn folgt Abs 3. Am 28.12.2026 mit `ris.py` nachgeprüft.
Vorschlag: überall „§ 24 Abs 1“; in „Nicht modelliert“ „§ 24 Abs 1 Satz 1 und Abs 3 bis 6“ statt „Abs 1 und 3 bis 6“.

**2. OÖ: § 44 gilt nicht für den Feuerwehrkommandanten; die Frage antwortet mit der falschen Norm.**
Datei: `Fragen/FeuerwehrFunktionen.lean`, `frage_ooe_funktion_alter`; `OoeFwG/Funktionen.lean`,
`funktionErloschenAlter`, `funktionErloschenVerhinderung`, Titel und Modultabelle.
Warum: § 44 Abs 1 nennt nur Landes-Feuerwehrkommandant samt Stellvertretung sowie Bezirks- und
Abschnitts-Feuerwehrkommandanten (Abs 3: deren Stellvertreter). Für das Feuerwehrkommando gilt § 26 Abs 1
(`LOO40026874`): keine Altersgrenze und keine Jahresfrist der Verhinderung. Das „Ja“ für den 1961 Geborenen stimmt
nur über § 23 Abs 5 (Reserve mit Ablauf 2026) in Verbindung mit § 26 Abs 1 Z 2 (Ende der aktiven Mitgliedschaft; Ausnahme
§ 24 Abs 4, Schrift- und Kassenführer). Weder Docstring noch Kopf sagen, für wen die §-44-Funktionen gelten. Wer die
Verhinderungsfunktion auf einen Feuerwehrkommandanten anwendet, bekommt `true` ohne Rechtsgrundlage.
Vorschlag: Docstrings, Kopf und Funktionsnamen auf die Organe des Landes-Feuerwehrverbands einschränken. Die Frage
entweder auf den Abschnitts- oder Bezirks-Feuerwehrkommandanten umstellen oder mit § 23 Abs 5 und § 26 Abs 1 Z 2
beantworten (eigene Funktion). `LOO40026874` dann als Quelle führen.

**3. Kärnten: `wahlrecht` gibt jedem aktiven Mitglied bei jeder Wahl `some true`.**
Datei: `KtnFwG/Funktionen.lean`, `wahlrecht`; Satz `einsatz_und_wahlrecht` (`wahlrecht true false false = some true`).
Warum: § 9 Abs 2 Satz 2 („haben ausschließlich aktive Mitglieder“) ist nur eine notwendige Bedingung. Abschnitts-,
Bezirks- und Landeskommandant werden nach §§ 61 Abs 1, 62 Abs 1, 63 Abs 1 nur von Kommandanten gewählt. Ein
einfaches aktives Mitglied mit `wahlDesOrtskommandanten = false` erhält trotzdem „ja“. Außerdem verweist § 59 Abs 5 für
den Stellvertreter sinngemäß auf Abs 1 (aktive Mitglieder und Reserve wählen); für ein Reservemitglied gibt die
Funktion bei dieser Wahl `false`, sofern man sie nicht unter „Ortskommandant“ eingibt.
Ruhende Mitgliedschaft (§ 10 Abs 1) bleibt ungenannt.
Vorschlag: Wahlart als Aufzählung (Ortskommandant, Stellvertreter, Abschnitt/Bezirk/Land, sonstige Abstimmung);
für die Verbandswahlen nicht aus `aktiv` allein „ja“. Mindestens in „berechtigt nach § 9 Abs 2 möglich“ umbenennen und
die Grenze im Docstring nennen. Ruhen unter „Nicht modelliert“.

**4. OÖ: `jugendBetrieb` hat keine Obergrenze; ein 40-Jähriger kann „ja“ in die Jugendgruppe.**
Datei: `OoeFwG/Funktionen.lean`, `jugendBetrieb`.
Warum: § 30 Abs 8 sagt „**Jugendliche** können ab dem 15. Lebensjahr …“. Die Definition rechnet `15 ≤ alter → .ja`,
also `jugendBetrieb 40 .ja … = some .ja`. Das Wort „Jugendliche“ fällt weg.
Vorschlag: ab 18 `.nein`, 16 und 17 nach Lesart (`.ja` oder `.offen`, da ab 16 die aktive Aufnahme möglich ist); Lesart im
Kopf nennen; Grenzfälle 17/18 als Satz.

**5. OÖ: Zustimmung bei Minderjährigen und Beitrittszustimmungen fehlen, Ergebnis trotzdem `.ja`.**
Datei: `OoeFwG/Funktionen.lean`, `betriebsAufnahme` (auch `jugendBetrieb`, `jugendFreiwillige`).
Warum: § 30 Abs 5 Satz 3 verlangt für den Beitritt die Zustimmung des Kommandanten und des Betriebs, bei
Minderjährigen „überdies die ausdrückliche schriftliche Zustimmung“ der gesetzlichen Vertretung; § 23 Abs 2 verlangt
Letztere auch für die Freiwillige Feuerwehr (Jugendgruppenmitglieder sind Mitglieder, § 23 Abs 1).
`betriebsAufnahme true 16 .ja = some .ja` ohne jede Zustimmung. `Mitglieder.aufnahme` führt die Zustimmung als Eingabe,
die neue Funktion nicht. § 30 Abs 7 („dürfen nur … wenn“) ist nur notwendig.
Vorschlag: Eingabe `zustimmungVertreter` (bei Alter unter 18) und, für den freiwilligen Beitritt, die Zustimmung von
Kommandant und Betrieb; sonst die Funktion als „persönliche Voraussetzungen des Abs 7“ benennen und die Zustimmung
im Docstring als nicht geprüft ausweisen.

#### Mittel

**6. Kärnten: `einsatzErlaubt` sagt „erlaubt“, obwohl nur zwei von mehreren Voraussetzungen geprüft sind.**
Datei: `KtnFwG/Funktionen.lean`, `einsatzErlaubt`.
Warum: § 9 Abs 1 Sätze 1 und 2: nur aktive, körperlich und geistig geeignete Mitglieder; die aktive Mitgliedschaft
endet mit Ablauf des Jahres des 65. Lebensjahres. `einsatzErlaubt 80 false false = some true`. Der Docstring nennt
„Sätze 4 bis 6“, Satz 6 (Reserve, Arbeiten im Bedarfsfall) ist nicht modelliert.
Vorschlag: Eingaben `aktiv` und `geeignet : Wertung` (Ergebnis `Option Wertung`), oder als Verbotsfunktion
(„Heranziehung zum Einsatz ausgeschlossen“) führen.

**7. Kärnten: „ihrem Wesen nach unvereinbar“ ist eine Wertung, steht aber als `Bool`.**
Datei: `KtnFwG/Funktionen.lean`, `rechnungsprueferWaehlbar`, Parameter `unvereinbareFunktion`.
Warum: AGENTS 3.2 (unbestimmte Rechtsbegriffe als `Wertung`). Sonst stimmt die Funktion mit § 64 überein
(§ 59 Abs 2 Z 1, 2, 4; ohne Lehrgänge).
Vorschlag: `unvereinbareFunktion : Wertung`, mit `Wertung.nicht` verknüpfen.

#### Niedrig

**8. `OoeFwG/Mitglieder.lean`, „Nicht modelliert“:** nennt weiter „§§ 25, 28, 29 bis 32“, obwohl § 25 Abs 2 und 3 jetzt
in `Funktionen` stehen. Vorschlag: „§ 25 Abs 1 (Abs 2 und 3: `OoeFwG.Funktionen`)“. Die Zeile „§ 20 außer Abs 1 und 6
(`OoeFwG.Funktionen`)“ liest sich, als stünde der Rest dort; umstellen. In `KtnFwG/Funktionen.lean` fehlt unter „Nicht
modelliert“ § 61 Abs 3 und 4 (eine Stimme je Person), während `Mitglieder` „§§ 61 bis 64: `KtnFwG.Funktionen`“ sagt.

**9. `geloebnisAbzulegen`, Eintritt 29. Februar:** `plusMonate ⟨2028,2,29⟩ 12 = 28.2.2029`, das Modell sagt an diesem
Tag `.ja`. Nach § 902 Abs 2 ABGB endet das Jahr erst mit Ablauf des 28.2.; „nach einjährigem Dienst“ ist der 1.3.
Sonderfall; entweder korrigieren oder als Lesart nennen.

**10. `funktionErloschenVerhinderung`:** Zählweise nicht als Lesart genannt. Ist `verhindertSeit` der erste Tag der
Verhinderung (1.7.2026), ist am 1.7.2027 schon mehr als ein Jahr verstrichen; das Modell sagt `false` (zählt den Tag
als Ereignistag). Vorschlag: Parameter im Docstring definieren oder den Randtag offen lassen.

**11. Grenzfälle ohne Satz (Klasse 4):** `rechnungsprueferWaehlbar` 17/18 und 66; `nachweisUeberfaellig` mit
29. Februar; `jugendBetrieb` nach oben (siehe 4).

### Geprüft und in Ordnung

- OÖ: `befehlZuBefolgen` (beide Ausnahmen), `jugendFreiwillige` Altersgrenze (15 offen, 16 nein), `jugendBetrieb`
  Untergrenze (14 offen), `betriebsReserve` (Jahrgang 1961: 2026 nein, 2027 ja; Ruhestand sofort),
  `dienstverhaeltnisEndeIstAustritt`, `austrittWirksamAm` (1.3.2027 + 28 Tage = 29.3.2027, Ostermontag, keine
  Verschiebung bei Zeitablauf), `ehrenvolleEntlassungZuGewaehren` (§ 23 Abs 8; für Betriebsfeuerwehren gilt nach
  § 30 Abs 11 nur Z 1 und 2, die Funktion beansprucht nur § 23), Vorlagefristen (30.9. des Vorjahres; Ende Februar
  samt 29.2.2028; 28.2.2027 Sonntag und 30.9.2028 Samstag offen), `verbandsstrafeZustaendig`, Geltungsdaten
  1.1.2015, 1.12.2024, 1.7.2026.
- Kärnten: `reserveBisSiebzig` (Jahrgang 1961: 2027 bis 2031), `jugendMitgliedschaftEndet`, `leitungGenuegt` als
  Untergrenze, `nachweisUeberfaellig` (sechster Jahrestag, als Lesart genannt), `betriebsmitgliedAlsStellvertreter`,
  `abschnittZusatz`, `bezirkOderLandZusatz` (5 Jahre ohne ganzen Abschnitt: nein), Alter 65 offen, Wahlen ab 1.1.2022.
- Vorarlberg: `uebungenGenuegen` (viermal; `none`, wenn eine Ortsfeuerwehr möglich ist), Reihenfolge in
  `technischeLeitung` (bis auf Fund 1), beide Einreihungsverbote, `freiwilligeBetriebsfeuerwehrZulaessig`.
- Fragen: Kärnten (beide), Vorarlberg (Übungen), OÖ (Austritt) stimmen mit meinen blinden Antworten überein.
- Befunde in den drei Köpfen: Satznamen vorhanden, Aussagen gedeckt.

### Prüfblatt

- Drei dort nicht als modelliert geführte Bestimmungen neu gelesen: OÖ § 26 (führt zu Fund 2), Vbg § 34
  (Abs 2: Ortschaftsfeuerwehren, Verhältnis zur Hauptfeuerwehr in der Brandschutzordnung; die Eingabe
  `sonderregelung` passt), Ktn § 8 (Aufnahmevoraussetzungen; kein Widerspruch zu den neuen Funktionen).
- Rechtsprechungsabfrage Kärnten wiederholt („'Kärntner Feuerwehrgesetz' ODER 'K-FWG'“): LVwG 5 Treffer, VwGH 0
  (nur Rechtssätze). Deckt sich mit dem Prüfblatt; die Normenlisten der Treffer nennen keine der hier modellierten
  Sätze (jüngster Treffer KLVwG-76/16/2026 zu §§ 8, 10 Abs 2). Volltexte nicht gelesen; VfGH und Justiz nicht wiederholt.
- Zeile OÖ „§ 44 Abs 1, 3“ und Zeile Vbg „§ 24 Abs 2“ nach Fund 1 und 2 anpassen.

## Erledigung

| Fund | Was geschah |
|---|---|
| A1 | Parameter `verpflichtet` (sonst `none`); Zahlen ohne Sinn `none`; Frage, Befund und Lesart angepasst. |
| A2 | `zustimmungRechtzeitig` und `ersatzwahlEinberufungRechtzeitig` geben eine `Wertung`; am freien Tag `offen`; Ostermontag und Sonntag als Sätze; Lesart im Kopf. |
| A3 | Eingabe `inhaltVollstaendig`; Empfänger im Docstring als nicht geprüft genannt. |
| A4 | Eingaben `verpflichtet` und `kapazitaetReicht`; Genehmigung im Docstring als nicht geprüft genannt. |
| A5 | Frühere Fassung (`LST40000600`) gelesen, gleicher Inhalt; Funktion gilt für erste Wahlen ab 18. Februar 2012; Eingabe `fristgerechtBesucht`. |
| A6 | Umbenannt in `sonderbefugnisEigenerAbschnitt`; Docstring sagt, dass `false` keinen Abschnitt ausschließt. |
| A7 | Ergebnis `Wertung`; Ende am freien Tag `offen`. |
| A8 | Docstring ergänzt (Zählweise, 29. Februar, `nein` sagt nichts über den Fortbestand). |
| A9 | Umbenannt in `ausgeschlossenNachNichtannahme` (nur diese Regel). |
| A10 | Einbringungsstelle als Lesart im Kopf; Handlungen vor Beginn geben `none`. |
| A11 | Unmögliche Zahlen geben `none`. |
| A12 | Kopftexte und Listen berichtigt (Dienstordnung, § 87, LVwG-AV-40/001-2017, Befundtitel). |
| B1 | Überall § 24 Abs 1. |
| B2 | Auf Verbandsfunktionen eingeschränkt (`verbandsfunktionErloschen…`), Docstrings und Befund nennen den Kreis; Frage auf den Abschnitts-Feuerwehrkommandanten umgestellt. |
| B3 | Abstimmungsart als Eingabe; für Verbandswahlen nur `nein` oder `offen`. |
| B4 | Ab 18 Jahren `offen`; Grenzfälle 17 und 18 als Sätze. |
| B5 | Umbenannt in `betriebsAufnahmeAbs7`; Zustimmungen in den Docstrings als nicht geprüft genannt. |
| B6 | Als Verbot geführt (`einsatzAusgeschlossen`). |
| B7 | `Wertung`. |
| B8 | Listen berichtigt. |
| B9 | Am 29. Februar begonnenes Jahr ist erst am 1. März vollendet; Sätze ergänzt. |
| B10 | Lesart im Docstring. |
| B11 | Grenzfälle 17, 18, 65, 66 ergänzt. |
| Gate | Voranschlag (§ 25 Abs 2 Oö. FWG) als Rückwärtsfrist gerechnet, nicht mehr auf den nächsten Werktag verschoben. |

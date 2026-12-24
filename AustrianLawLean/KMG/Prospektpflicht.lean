import AustrianLawLean.Grundlagen.Wertung

/-!
# Prospektpflicht und Schwellen (§§ 2, 3, 5, 12 KMG 2019)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Kapitalmarktgesetz 2019 (KMG 2019), Gesetzesnummer `20010729`:
§ 2 (`NOR40216514`, ab 1. 1. 2027 `NOR40276838`), § 3 (`NOR40276839`), § 5 (`NOR40276840`), § 12 (`NOR40276847`, ab 1. 1. 2027
`NOR40276848`). Die Zahlen der Schwellen (100 000 Euro, 150 Personen, zwei, fünf und zwölf Millionen Euro) sind in beiden Fassungen
gleich (Abfrage mit `--datum 2027-01-02`); geändert wird zum 1. Jänner 2027 nur das Verfahren (siehe `KMG.Prospektverfahren`).

Zitate:
* **§ 2 Abs 1 KMG 2019 (bis 31. 12. 2026):** „Ein öffentliches Angebot darf im Inland nur erfolgen, wenn spätestens einen Bankarbeitstag davor ein nach den
  Bestimmungen dieses Bundesgesetzes erstellter und kontrollierter Prospekt veröffentlicht wurde.“ Ab 1. 1. 2027 steht dort „gebilligter“ statt „kontrollierter“.
* **§ 2 Abs 3 KMG 2019:** „Geldmarktinstrumente mit einer Laufzeit von weniger als zwölf Monaten unterliegen nicht der Prospektpflicht gemäß § 2.“
* **§ 3 Abs 1 KMG 2019:** „Die Prospektpflicht gemäß § 2 gilt nicht für 1. Anteilscheine von Investmentfonds gemäß § 3 Abs. 2 Z 30 des Investmentfondsgesetzes 2011 – InvFG 2011,
  BGBl. I Nr. 77/2011; […] 2. ein Angebot von Veranlagungen, das sich an Anleger richtet, die bei jedem gesonderten Angebot Veranlagungen ab einem Mindestbetrag von
  100 000 Euro pro Anleger erwerben, sowie ein Angebot von Veranlagungen mit einer Mindeststückelung von 100 000 Euro; 3. ein Angebot von Veranlagungen von einem
  Gesamtgegenwert im Europäischen Wirtschaftsraum (EWR) von weniger als zwei Millionen Euro; in diese Obergrenze sind jeweils die allfälligen Einnahmen aus nach dieser Ziffer
  prospektbefreiten Angeboten von Veranlagungen der letzten zwölf Monate einzubeziehen; 4. ein Angebot von Veranlagungen, das sich ausschließlich an qualifizierte Anleger richtet;
  5. Angebote von Veranlagungen, die sich an weniger als 150 natürliche oder juristische Personen pro EWR-Vertragsstaat richten, bei denen es sich nicht um qualifizierte Anleger handelt.“
* **§ 3 Abs 3 KMG 2019:** „Kann eine geplante Emission dazu führen, dass der aushaftende Betrag aller durch die Ausgabe von gemäß Abs. 1 Z 3 prospektfrei emittierten Veranlagungen
  entgegengenommenen Gelder über einen Betrachtungszeitraum von sieben Jahren insgesamt den Betrag von fünf Millionen Euro übersteigt, so gilt für die entsprechende Emission
  abweichend von Abs. 1 Z 3 die Prospektpflicht gemäß § 2.“
* **§ 5 Abs 3 KMG 2019:** „Sofern das öffentliche Angebot von Veranlagungen einen Gesamtgegenwert im EWR von weniger als zwölf Millionen Euro während eines Zeitraums von zwölf Monaten
  beträgt, kann statt des Prospekts gemäß der Anlage A ein vereinfachter Prospekt gemäß der Anlage D erstellt werden. Kann eine geplante Emission von Veranlagungen dazu führen,
  dass binnen zwölf Monaten der Gesamtgegenwert im EWR durch die Ausgabe von Wertpapieren oder Veranlagungen den Betrag von zwölf Millionen Euro erreicht oder übersteigt, so genügt
  der vereinfachte Prospekt nicht und der erste Satz gilt daher nicht. […] Emissionen gemäß dem Alternativfinanzierungsgesetz – AltFG, BGBl. I Nr. 114/2015, sind einzurechnen.“
* **§ 12 Abs 2 KMG 2019:** „Die Prospektpflicht gemäß Abs. 3 gilt nicht für ein Angebot von Wertpapieren von einem Gesamtgegenwert im EWR von weniger als zwei Millionen Euro; in diese
  Obergrenze sind die allfälligen Einnahmen aus nach dieser Bestimmung prospektbefreiten Angeboten von Wertpapieren der letzten zwölf Monate einzubeziehen.“
* **§ 12 Abs 3 KMG 2019:** „Sofern ein öffentliches Angebot von Wertpapieren einen Gesamtgegenwert im EWR von weniger als zwölf Millionen Euro während eines Zeitraums von zwölf Monaten beträgt,
  ist ein vereinfachter Prospekt gemäß der Anlage D zu erstellen. […] Emissionen von Wertpapieren gemäß AltFG sind einzurechnen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Zusammenhang: Wertpapiere im Sinn des KMG sind übertragbare Wertpapiere nach Art. 2 Buchstabe a der Verordnung (EU) 2017/1129
(§ 1 Abs 1 Z 4); „Veranlagungen“ sind Vermögensrechte, über die keine Wertpapiere ausgegeben werden (§ 1 Abs 1 Z 3). Anschluss: `InvFG.Ausschuettungsgleich` (Investmentfonds), `AktG` und `UGB`
(Wertpapiere und Emittenten), `EStG.Wertpapiere` (Besteuerung der Erträge).

## Verordnung (EU) 2017/1129, Art 1 Abs 4 lit. a bis d

Gelesen über CELLAR (Abruf 24. 12. 2026): konsolidierte Fassung `02017R1129-20260605` und Stammfassung `32017R1129`; lit. a bis d lauten in beiden gleich: nur qualifizierte Anleger (a), weniger als 150 nicht qualifizierte natürliche oder
juristische Personen pro Mitgliedstaat (b), Mindeststückelung von 100 000 EUR (c), Mindestbetrag von 100 000 EUR pro Anleger bei jedem gesonderten Angebot (d). Der Wortlaut steht im Kopf von `KMG.ProspektVO`, dort auch die übrigen Buchstaben.
Die Verordnung gilt nach ihrem Art 49 Abs 2 (mit Ausnahmen, die Art 1 Abs 4 nicht betreffen) ab dem 21. Juli 2019.

## Rechtsprechung

Abgefragt: `ris.py judikatur "KMG 2019 §3"` (0 Treffer), `"KMG §3"` und `"KMG §2"` beim OGH (`Justiz`, je ein Rechtssatz, gelesen). Die Rechtssätze stehen zum KMG in der damaligen Fassung (KMG 1991) und
gelten für das KMG 2019 nur als **Analogie**; für die Schwellen und Zahlen der §§ 3, 5 und 12 KMG 2019 ist bei diesen Abfragen kein Rechtssatz bekannt geworden.
* **OGH RS0125643 (2 Ob 32/09h, ECLI:AT:OGH0002:2009:RS0125643), zu KMG § 1 Abs 1 Z 1 und § 3:** »Von einem öffentlichen Angebot im Sinne des KMG ist grundsätzlich dann auszugehen, wenn es - direkt oder indirekt - an die Allgemeinheit erfolgte« und »Liegt dagegen ein Ausnahmefall nach § 3 KMG vor […], ist von einem öffentlichen Angebot nicht auszugehen.« (Das Modell prüft das öffentliche Angebot nicht, siehe Nicht modelliert.)
* **OGH RS0125644, zu KMG § 2:** »Adressat der Regelungen über die Zulässigkeit des öffentlichen Angebots ist grundsätzlich der Emittent.«
* **BVwG 25. 6. 2015, W204 2010318-1, zu § 3 Abs 1 Z 14 KMG 1991** (die Grenze von 150 Personen; Volltext gelesen, gleichlautend W204 2010321-1; nur **Analogie**): Bei einem Angebot auf einer für jedermann zugänglichen Website half weder ein Hinweis auf wenige Adressaten noch eine Zugriffsstatistik.
  BVwG ECLI:AT:BVWG:2015:W204.2010318.1.00: »Folglich ist irrelevant, wie viele Personen tatsächlich zugegriffen haben, und ist die Bewertung vielmehr anhand jenes unbeschränkten Personenkreises zu tätigen, der auf die Webseite Zugriff hatte.«
  Gezählt wird also der Kreis, an den sich das Angebot richtet, nicht wer zugreift. Die Revision ist nach dem Spruch nicht zulässig; eine Volltextsuche beim VwGH nach beiden Geschäftszahlen am 24. 12. 2026 ergab keinen Treffer.

## Befunde

* **Die Prospektpflicht hängt an vier Zahlen (`prospektpflicht`):** Bei Veranlagungen ist ein Angebot prospektfrei, wenn es sich an Anleger mit Mindestbetrag oder Mindeststückelung von 100 000 Euro richtet,
  einen Gesamtgegenwert unter zwei Millionen Euro hat, nur an qualifizierte Anleger geht oder weniger als 150 nicht qualifizierte Personen je EWR-Vertragsstaat anspricht. Sonst ist ein Prospekt nötig, und
  bis (ausschließlich) zwölf Millionen Euro in zwölf Monaten genügt der vereinfachte Prospekt der Anlage D (`veranlagung_ab_zwoelf_millionen_voller_prospekt`: ab zwölf Millionen Euro die Anlage A).
* **Die Zwei-Millionen-Grenze ist eine „weniger als“-Grenze (`z3_genau_zwei_millionen`):** Bei genau zwei Millionen Euro gilt die Ausnahme nicht; die Einnahmen aus prospektfreien Angeboten der letzten zwölf Monate
  zählen mit (`z3_zaehlt_letzte_zwoelf_monate`). Die Fünf-Millionen-Grenze über sieben Jahre (§ 3 Abs 3) schaltet nur die Ausnahme der Z 3 ab, nicht die der Z 2, 4 und 5 (`z3_sieben_jahre`, `sieben_jahre_nur_z3`).
* **Die Grenzen sind je Ziffer monoton (`z3_mono`, `z5_mono`):** Weniger Gesamtgegenwert oder weniger Angesprochene machen die Ausnahme nie unanwendbar.
* **Bei Wertpapieren regelt das KMG nur die untere Hälfte (`wertpapier_unter_zwei_millionen`):** Unter zwei Millionen Euro gilt keine Prospektpflicht, unter zwölf Millionen ist nach dem Wortlaut des § 12 Abs 3 ein vereinfachter Prospekt zu erstellen (`prospektAnlageD`; **ohne** Prüfung der Befreiungen der Verordnung, siehe Nicht modelliert und
  den nächsten Punkt), darüber gilt die Verordnung (EU) 2017/1129, deren Prospekt das Modell nicht abbildet (`prospektVO`, ehrlicher Ergebnistyp). Ausgewiesen: `wertpapier_zwoelf_millionen_pruefung_der_verordnung` entfaltet die Definition.
* **Tatfrage und Rechtsfrage sind getrennt (`prospektpflichtWertpapierMitVO`, Issues #144 und #780):** Die Tatfrage ‚liegt eine Befreiung nach Art 1 Abs 4 der Verordnung vor‘ wird aus den Feldern von `Angebot`
  abgeleitet (`befreiungNachVOTatfrage`): ja, wenn das Angebot nur an qualifizierte Anleger geht (lit. a), an weniger als 150 nicht qualifizierte Personen je Staat (lit. b) oder eine Mindeststückelung (lit. c) oder einen
  Mindestbetrag je Anleger (lit. d) von 100 000 Euro hat; sonst das, was der Aufrufer über die übrigen Tatbestände des Art 1 Abs 4 sagt (Voreinstellung offen; `KMG.ProspektVO` rechnet sie aus den Tatsachen). Nein gibt es also nur,
  wenn die übrigen Tatbestände ausdrücklich verneint sind (`tatfrage_nein_gdw`). Die Rechtsfrage, ob eine solche Befreiung die Pflicht des § 12 Abs 3 beseitigt, ist eine zweite Eingabe (Voreinstellung offen). Ergebnis nach Kleene-‚und‘ beider: ja gibt `befreitNachVO` (Lesart, keine Pflicht), nein gibt
  `prospektAnlageD`, offen gibt `anlageDVorbehaltlichVO`, nie ‚ist zu erstellen‘ (`mitVO_offen_nie_pflicht`, solange eine Befreiung in Betracht kommt). **Ein feststehender Mangel schlägt Offen:** Steht keine Befreiung fest
  (Tatfrage nein, dazu müssen auch die übrigen Tatbestände verneint sein) oder verneint der Aufrufer die Rechtsfrage, ist das Ergebnis `prospektAnlageD`, auch wenn der andere Teil offen ist (`vo_nein_schlaegt_offen`, `mitVO_kein_tatbestand_schlaegt_offen`). Verfeinern von offen zu ja oder nein ändert ein
  bestimmtes Ergebnis nie (`vo_bestimmt_bleibt`, `mitVO_bestimmt_bleibt`). Alle anderen Ausgänge bleiben gleich (`mitVO_sonst_wie_bisher`); `prospektpflicht` und `prospektpflichtWertpapier` sind unverändert.
  **Verhaltensänderung (Issues #794 und #795):** Ein Angebot nur mit Mindestbetrag oder Mindeststückelung hat jetzt die Tatfrage ja (bisher offen); mit bejahter Rechtsfrage ist das Ergebnis dort `befreitNachVO` (bisher `anlageDVorbehaltlichVO`). Ohne Tatbestand der lit. a bis d ist die Tatfrage jetzt offen (bisher nein), und bei
  offener oder bejahter Rechtsfrage ist das Ergebnis `anlageDVorbehaltlichVO` (bisher `prospektAnlageD`); `prospektAnlageD` wie bisher braucht verneinte übrige Tatbestände (oder eine verneinte Rechtsfrage).
* **Ausgewiesen:** `befreit_gdw_befreiung` entfaltet `prospektpflicht` für Veranlagungen; die `example`-Sätze sind Rechenbeispiele.

**Annahmen:** Alle Geldbeträge in Cent (1 Euro gleich 100). „Gesamtgegenwert im EWR“ ist eine Angabe des Aufrufers; das Modell rechnet nicht in Euro um. Wann eine geplante Emission dazu führen kann, dass fünf Millionen Euro
über sieben Jahre überschritten werden (§ 3 Abs 3), setzt das Modell gleich mit: aushaftender Betrag plus Gesamtgegenwert des Angebots ist größer als fünf Millionen Euro (Lesart; der Wortlaut sagt „kann dazu führen“).
Die Zwölf-Millionen-Grenze (§ 5 Abs 3, § 12 Abs 3) zählt der Aufrufer in `gesamt12MonateCent` (Wertpapiere, Veranlagungen und Emissionen nach AltFG zusammen, wie der zweite Satz sagt). Ob der Anbieter
eine Befreiung auch dann nutzen darf, wenn mehrere Angebote zusammenhängen, ist nicht modelliert (siehe Nicht modelliert).

## Nicht modelliert

* Der Begriff des öffentlichen Angebots (§ 1 Abs 1 Z 1), die Begriffe Veranlagung und Wertpapier (Z 3, 4) und ihre Abgrenzung; ob ein Angebot gesondert zählt (§ 3 Abs 2: jede Weiterveräußerung ist ein gesondertes Angebot).
* Die Ausnahmen für Fondsanteile (§ 3 Abs 1 Z 1 bis 1c) sind nur als Schalter `fondsanteil` abgebildet; die Voraussetzungen der Z 1a bis 1c (ImmoInvFG, Delegierte Verordnung (EU) Nr. 694/2014, ELTIF) prüft das Modell nicht.
* Von der Verordnung (EU) 2017/1129 nur Art. 1 Abs 4 (lit. a bis d hier, die übrigen in `KMG.ProspektVO`); nicht modelliert sind insbesondere Art. 1 Abs 5 und Art. 3 (darunter die Ausnahme des Art. 3 Abs 2 in der Fassung ab 5. 6. 2026). `prospektVO` heißt: maßgebend ist die Verordnung.
  Offen ist (Issue #144, teilweise): ob solche Befreiungen (zum Beispiel Angebote nur an qualifizierte Anleger oder an weniger als 150 Personen je Mitgliedstaat) auch die Pflicht zum vereinfachten Prospekt nach § 12 Abs 3 beseitigen.
  Die Fundstellen entscheiden das nicht. (1) Wortlaut der Verordnung: Art. 1 Abs. 4 der Verordnung (EU) 2017/1129 sagt: „Die Pflicht zur Veröffentlichung eines Prospekts gemäß Artikel 3 Absatz 1 findet keine Anwendung“ auf die genannten Angebote; die Pflicht des § 12 Abs 3 steht
  im nationalen Gesetz (geprüft über EUR-Lex/CELLAR, CELEX `32017R1129` und `32024R2809`: Art. 1 Z 1 lit. b der Verordnung (EU) 2024/2809 fügt in Art. 1 Abs. 4 die Buchstaben da und db ein, lässt den Einleitungssatz von Abs. 4 jedoch unverändert). (2) Vorgängerrecht: Im KMG (alt, Fassung vom 1. 7. 2019, `NOR40204657`, `NOR40204658`)
  gilt § 3 Abs 1 „Die Prospektpflicht gemäß § 2 gilt nicht für“ unter anderem Z 9 (Mindestbetrag 100 000 Euro), Z 11 (qualifizierte Anleger) und Z 14 (weniger als 150 Personen je EWR-Vertragsstaat), und der vereinfachte Prospekt in § 7 Abs 8a
  stand „Abweichend von Abs. 8“, also als Erleichterung innerhalb der Prospektpflicht. Die Materialien zum KMG 2019 (Bericht und Antrag des Finanzausschusses mit den Erläuterungen, 644 der Beilagen XXVI. GP) sagen zu § 12: ‚Die Abs. 2 und 3 übertragen für Wertpapiere § 3 Abs. 1 Z 10 und § 7 Abs. 8a KMG alt.‘
  Das spricht dafür, dass Abs 3 wie die Altregelung nur ein Angebot erfasst, das überhaupt prospektpflichtig ist, ist aber nur Materialien- und Entstehungsbefund (Auslegungshinweis), keine bindende Entscheidung. (3) Die Materialien der Novelle zur Anhebung auf zwölf Millionen Euro (404 der Beilagen XXVIII. GP) behandeln
  die Frage nicht; sie nennen Art. 1 Abs. 4 nur zu § 13 Abs. 4. Rechtsprechung dazu gibt es im RIS nicht (OGH, Abfragen ‚KMG 2019 §12‘ und ‚KMG §7‘: 0 Treffer). `prospektAnlageD` rechnet sie bei Wertpapieren zwischen zwei und zwölf Millionen Euro nicht ein
  (nur die Ausnahme des § 12 Abs 2 unter zwei Millionen Euro); das Ergebnis heißt daher nur ‚nach dem Wortlaut des § 12 Abs 3‘, nicht ‚endgültig zu erstellen‘. Die offene Rechtsfrage steht in
  `prospektpflichtWertpapierMitVO` als Wertung `beseitigtPflicht` (Voreinstellung `offen`, eigener Ausgang `anlageDVorbehaltlichVO`); die Tatfrage leitet `befreiungNachVOTatfrage` aus `Angebot` und `weitere` ab. Ebenso ist der freiwillige Prospekt nach der Verordnung statt des vereinfachten (§ 12 Abs 2 und 3 jeweils zweiter Satz) nicht abgebildet.
* Inhalt und Sprache des Prospekts (§ 5 Abs 1, 2, 4, 5), Werbung (§ 4), Verbraucherrücktritt und Haftung (siehe `KMG.Prospektverfahren`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 2, 3, 5, 12 KMG 2019, OGH RS0125643, RS0125644 | `befreit_gdw_befreiung`, `z3_genau_zwei_millionen`, `z3_zaehlt_letzte_zwoelf_monate`, `sieben_jahre_nur_z3`, `wertpapier_unter_zwei_millionen`, `veranlagung_ab_zwoelf_millionen_voller_prospekt`, `mitVO_offen_nie_pflicht`, `anlageD_nur_bei_verneinung`, `vo_nein_schlaegt_offen`, `vo_bestimmt_bleibt`, `tatfrage_grenzfaelle`

namespace AustrianLawLean.KMG.Prospektpflicht

/-- Worauf sich das Angebot bezieht: auf Veranlagungen (1. Hauptstück KMG 2019) oder auf Wertpapiere (2. Hauptstück). -/
inductive Gegenstand where
  /-- Veranlagungen im Sinn des § 1 Abs 1 Z 3 KMG 2019. -/
  | veranlagung
  /-- Wertpapiere im Sinn des § 1 Abs 1 Z 4 KMG 2019. -/
  | wertpapier
  deriving DecidableEq, Repr

/-- Ein öffentliches Angebot, soweit es für die Schwellen zählt. Alle Felder sind Angaben des Aufrufers; Geldbeträge in Cent. -/
structure Angebot where
  /-- Veranlagungen oder Wertpapiere. -/
  gegenstand : Gegenstand
  /-- Gesamtgegenwert dieses Angebots im EWR (§ 3 Abs 1 Z 3, § 12 Abs 2), in Cent. -/
  gesamtgegenwertCent : Nat
  /-- Einnahmen aus nach derselben Ausnahme prospektbefreiten Angeboten der letzten zwölf Monate (§ 3 Abs 1 Z 3, § 12 Abs 2), in Cent. -/
  vorherBefreit12MonateCent : Nat
  /-- Aushaftender Betrag aller nach § 3 Abs 1 Z 3 prospektfrei emittierten Veranlagungen im Betrachtungszeitraum von sieben Jahren (§ 3 Abs 3), in Cent. -/
  aushaftend7JahreCent : Nat
  /-- Gesamtgegenwert aller Emissionen von Wertpapieren, Veranlagungen und nach dem AltFG binnen zwölf Monaten einschließlich der geplanten Emission (§ 5 Abs 3, § 12 Abs 3), in Cent. -/
  gesamt12MonateCent : Nat
  /-- Anteilscheine eines Fonds nach § 3 Abs 1 Z 1, 1a, 1b oder 1c (Schalter, die Voraussetzungen prüft der Aufrufer). -/
  fondsanteil : Bool
  /-- Kleinster Erwerbsbetrag pro Anleger bei jedem gesonderten Angebot (§ 3 Abs 1 Z 2 erster Halbsatz), in Cent. -/
  mindestbetragCent : Nat
  /-- Mindeststückelung (§ 3 Abs 1 Z 2 zweiter Halbsatz), in Cent. -/
  mindeststueckelungCent : Nat
  /-- Das Angebot richtet sich ausschließlich an qualifizierte Anleger (§ 3 Abs 1 Z 4). -/
  nurQualifizierte : Bool
  /-- Höchste Zahl der angesprochenen Personen, die keine qualifizierten Anleger sind, in einem EWR-Vertragsstaat (§ 3 Abs 1 Z 5). Angesprochen ist der Kreis, an den sich das Angebot richtet, nicht wer zugreift (zum Vorgängerrecht BVwG W204 2010318-1, siehe Kopf). -/
  nichtQualifizierteJeStaat : Nat
  deriving DecidableEq, Repr

/-- Schwelle von 100 000 Euro (§ 3 Abs 1 Z 2), in Cent. -/
def hunderttausendCent : Nat := 10000000

/-- Schwelle von zwei Millionen Euro (§ 3 Abs 1 Z 3, § 12 Abs 2), in Cent. -/
def zweiMillionenCent : Nat := 200000000

/-- Schwelle von fünf Millionen Euro (§ 3 Abs 3), in Cent. -/
def fuenfMillionenCent : Nat := 500000000

/-- Schwelle von zwölf Millionen Euro (§ 5 Abs 3, § 12 Abs 3), in Cent. -/
def zwoelfMillionenCent : Nat := 1200000000

/-- Grund, aus dem ein Angebot von der Prospektpflicht befreit ist (§ 3 Abs 1 Z 1 bis 5, § 12 Abs 2). -/
inductive Befreiung where
  /-- § 3 Abs 1 Z 1 bis 1c: Anteilscheine von Fonds. -/
  | fondsanteile
  /-- § 3 Abs 1 Z 2: Mindestbetrag oder Mindeststückelung von 100 000 Euro. -/
  | hohesMindestinvestment
  /-- § 3 Abs 1 Z 3 (Veranlagungen) und § 12 Abs 2 (Wertpapiere): weniger als zwei Millionen Euro. -/
  | unterZweiMillionen
  /-- § 3 Abs 1 Z 4: nur qualifizierte Anleger. -/
  | nurQualifizierteAnleger
  /-- § 3 Abs 1 Z 5: weniger als 150 nicht qualifizierte Personen je EWR-Vertragsstaat. -/
  | wenigerAls150
  deriving DecidableEq, Repr

/-- Was gilt für das Angebot? Ehrlicher Ergebnistyp: keine Prospektpflicht nach KMG (befreit) und Verordnung maßgebend (nicht modelliert) sind verschiedene Ausgänge. -/
inductive Prospektpflicht where
  /-- Keine Prospektpflicht, aus diesem Grund (der erste zutreffende in der Reihenfolge des Gesetzes). -/
  | befreit (grund : Befreiung)
  /-- Veranlagungen unter zwölf Millionen Euro in zwölf Monaten: Prospekt nach Anlage A, ein vereinfachter Prospekt nach Anlage D genügt (§ 5 Abs 3, „kann“). -/
  | prospektAnlageAOderD
  /-- Veranlagungen ab zwölf Millionen Euro in zwölf Monaten: Prospekt nach Anlage A, der vereinfachte genügt nicht (§ 5 Abs 3 zweiter Satz). -/
  | prospektAnlageA
  /-- Wertpapiere ab zwei und unter zwölf Millionen Euro in zwölf Monaten: Nach dem **Wortlaut** des § 12 Abs 3 ist ein vereinfachter Prospekt nach Anlage D zu erstellen. Das ist das Ergebnis
      **ohne** Prüfung einer Befreiung nach der Verordnung (EU) 2017/1129 (Art 1 Abs 4); ob eine solche Befreiung die Pflicht beseitigt, ist offen (Issue #144) und steht in
      `prospektpflichtWertpapierMitVO`. Nicht als endgültige Pflicht lesen. -/
  | prospektAnlageD
  /-- Wie `prospektAnlageD`, aber ausdrücklich vorbehaltlich einer Befreiung nach der Verordnung: Ob die Pflicht des § 12 Abs 3 besteht, ist offen (nur von `prospektpflichtWertpapierMitVO` erzeugt, wenn
      eine Befreiung nach der Verordnung in Betracht kommt und `beseitigtPflicht` offen ist, oder wenn die Tatfrage offen und die Rechtsfrage nicht verneint ist). Weder ‚Pflicht‘ noch ‚keine Pflicht‘. -/
  | anlageDVorbehaltlichVO
  /-- Lesart des Aufrufers (Tatfrage und `beseitigtPflicht` beide `.ja`): Das Angebot ist nach der Verordnung befreit, und diese Befreiung beseitigt auch die Pflicht zum vereinfachten Prospekt nach § 12 Abs 3. Eine Entscheidung
      dazu gibt es nicht (Issue #144). Das ist nicht `befreit`, denn § 12 Abs 2 und § 3 Abs 1 sind es nicht. -/
  | befreitNachVO
  /-- Wertpapiere ab zwölf Millionen Euro: maßgebend ist die Verordnung (EU) 2017/1129 (§ 12 Abs 1); nicht modelliert. -/
  | prospektVO
  deriving DecidableEq, Repr

/-- § 3 Abs 1 Z 3 samt Abs 3: weniger als zwei Millionen Euro einschließlich der Einnahmen der letzten zwölf Monate, und die fünf Millionen Euro über sieben Jahre
    werden nicht überschritten (Lesart: aushaftender Betrag plus dieses Angebot). -/
def z3 (a : Angebot) : Bool :=
  decide (a.gesamtgegenwertCent + a.vorherBefreit12MonateCent < zweiMillionenCent) &&
  decide (a.aushaftend7JahreCent + a.gesamtgegenwertCent ≤ fuenfMillionenCent)

/-- § 3 Abs 1 Z 5: weniger als 150 nicht qualifizierte Personen je EWR-Vertragsstaat. -/
def z5 (a : Angebot) : Bool := decide (a.nichtQualifizierteJeStaat < 150)

/-- § 3 Abs 1 Z 2: Mindestbetrag oder Mindeststückelung ab 100 000 Euro. -/
def z2 (a : Angebot) : Bool :=
  decide (hunderttausendCent ≤ a.mindestbetragCent) || decide (hunderttausendCent ≤ a.mindeststueckelungCent)

/-- Alle Befreiungen der Veranlagungen, die zutreffen, in der Reihenfolge des § 3 Abs 1 (Z 1, 2, 3, 4, 5). -/
def befreiungenVeranlagung (a : Angebot) : List Befreiung :=
  (if a.fondsanteil then [Befreiung.fondsanteile] else []) ++
  (if z2 a then [Befreiung.hohesMindestinvestment] else []) ++
  (if z3 a then [Befreiung.unterZweiMillionen] else []) ++
  (if a.nurQualifizierte then [Befreiung.nurQualifizierteAnleger] else []) ++
  (if z5 a then [Befreiung.wenigerAls150] else [])

/-- Prospektpflicht bei Veranlagungen nach § 3 Abs 1 und 3, § 5 Abs 3 KMG 2019. -/
def prospektpflichtVeranlagung (a : Angebot) : Prospektpflicht :=
  match befreiungenVeranlagung a with
  | g :: _ => .befreit g
  | [] => if a.gesamt12MonateCent < zwoelfMillionenCent then .prospektAnlageAOderD else .prospektAnlageA

/-- Prospektpflicht bei Wertpapieren nach § 12 Abs 2 und 3 KMG 2019 (ab zwölf Millionen Euro gilt die Verordnung). -/
def prospektpflichtWertpapier (a : Angebot) : Prospektpflicht :=
  if a.gesamtgegenwertCent + a.vorherBefreit12MonateCent < zweiMillionenCent then .befreit .unterZweiMillionen
  else if a.gesamt12MonateCent < zwoelfMillionenCent then .prospektAnlageD
  else .prospektVO

/-- **Tatfrage (Issues #780, #794, #795):** Liegt für das Angebot ein Befreiungstatbestand nach Art 1 Abs 4 der Verordnung (EU) 2017/1129 vor? `ja`, wenn es sich ausschließlich an qualifizierte Anleger richtet (lit. a, `nurQualifizierte`),
    an weniger als 150 nicht qualifizierte Personen je Staat (lit. b, `z5`) oder eine Mindeststückelung (lit. c) oder einen Mindestbetrag je Anleger (lit. d) von 100 000 Euro hat (`z2`). Sonst gilt `weitere`: die Antwort für die Kombination nach Abs 6 und die übrigen
    Tatbestände des Abs 4, für die `Angebot` keine Felder hat (`KMG.ProspektVO.Weitere.tatfrage`). Voreinstellung `offen`: `nein` gibt es nur, wenn sie ausdrücklich verneint sind. -/
def befreiungNachVOTatfrage (a : Angebot) (weitere : Grundlagen.Wertung.Wertung := .offen) : Grundlagen.Wertung.Wertung :=
  if a.nurQualifizierte = true || z5 a || z2 a then .ja
  else weitere

/-- Prospektpflicht bei Wertpapieren mit beiden Fragen als Wertungen: der **Tatfrage** `tatfrage` (liegt eine Befreiung nach der Verordnung vor, siehe `befreiungNachVOTatfrage`) und der **Rechtsfrage** `rechtsfrage`
    (beseitigt eine solche Befreiung die Pflicht zum vereinfachten Prospekt nach § 12 Abs 3? Der Wortlaut des Abs 3 kennt die Ausnahme nicht; im Vorgängerrecht stand der vereinfachte Prospekt innerhalb der Prospektpflicht, § 7 Abs 8a KMG alt
    „Abweichend von Abs. 8“, was eher für ‚ja‘ spricht, aber nur als Entstehungsbefund ist, keine Entscheidung; Issue #144). Die Pflicht entfällt nur, wenn beides `ja` ist (Kleene-‚und‘): `ja` gibt `befreitNachVO`, `nein` gibt `prospektAnlageD`,
    `offen` gibt `anlageDVorbehaltlichVO`. Nur der Ausgang `prospektAnlageD` von `prospektpflichtWertpapier` wird so aufgespalten, alle anderen (befreit unter zwei Millionen Euro, Verordnung ab zwölf Millionen Euro) bleiben gleich.
    Ein `nein` auf einer Seite schlägt ein `offen` auf der anderen (`vo_nein_schlaegt_offen`). -/
def prospektpflichtWertpapierVO (a : Angebot) (tatfrage rechtsfrage : Grundlagen.Wertung.Wertung) : Prospektpflicht :=
  match prospektpflichtWertpapier a, Grundlagen.Wertung.Wertung.und tatfrage rechtsfrage with
  | .prospektAnlageD, .ja => .befreitNachVO
  | .prospektAnlageD, .offen => .anlageDVorbehaltlichVO
  | p, _ => p

/-- Prospektpflicht bei Wertpapieren wie `prospektpflichtWertpapier`, aber mit der Frage, ob eine Befreiung nach der Verordnung (EU) 2017/1129 (Art 1 Abs 4: zum Beispiel Angebote nur an qualifizierte
    Anleger oder an weniger als 150 Personen je Mitgliedstaat) die Pflicht zum vereinfachten Prospekt nach § 12 Abs 3 beseitigt (Issue #144). Die **Tatfrage**, ob eine Befreiung vorliegt, leitet `befreiungNachVOTatfrage` aus `Angebot` ab;
    die **Rechtsfrage**, ob sie die Pflicht beseitigt, ist die Wertung `beseitigtPflicht` (Voreinstellung `offen`): `ja` heißt, sie beseitigt die Pflicht (Lesart des Aufrufers, Ergebnis `befreitNachVO`), `nein` heißt, die Pflicht des Abs 3 besteht
    nach dem Wortlaut (`prospektAnlageD`), `offen` heißt, das Modell entscheidet nicht (`anlageDVorbehaltlichVO`, solange eine Befreiung in Betracht kommt). `weitere` ist die Antwort für die Tatbestände des Art 1 Abs 4 außerhalb der lit. a bis d
    (Voreinstellung `offen`). Steht fest, dass keine Befreiung vorliegt (Tatfrage `nein`), ist das Ergebnis `prospektAnlageD`, gleichgültig, was `beseitigtPflicht` sagt. -/
def prospektpflichtWertpapierMitVO (a : Angebot) (beseitigtPflicht : Grundlagen.Wertung.Wertung := .offen)
    (weitere : Grundlagen.Wertung.Wertung := .offen) : Prospektpflicht :=
  prospektpflichtWertpapierVO a (befreiungNachVOTatfrage a weitere) beseitigtPflicht

/-- Prospektpflicht nach dem KMG 2019 für ein Angebot (je nach Gegenstand). -/
def prospektpflicht (a : Angebot) : Prospektpflicht :=
  match a.gegenstand with
  | .veranlagung => prospektpflichtVeranlagung a
  | .wertpapier => prospektpflichtWertpapier a

/-- § 2 Abs 3: Geldmarktinstrumente mit einer Laufzeit von weniger als zwölf Monaten unterliegen nicht der Prospektpflicht gemäß § 2. -/
def geldmarktinstrumentFrei (laufzeitMonate : Nat) : Bool := decide (laufzeitMonate < 12)

/-! ## Sätze -/

/-- Eine Veranlagung ist genau dann ‚befreit‘, wenn eine der Befreiungen zutrifft; ausgewiesen: entfaltet `prospektpflichtVeranlagung`. -/
theorem befreit_gdw_befreiung (a : Angebot) :
    (∃ g, prospektpflichtVeranlagung a = .befreit g) ↔ befreiungenVeranlagung a ≠ [] := by
  unfold prospektpflichtVeranlagung
  generalize befreiungenVeranlagung a = l
  cases l with
  | nil =>
    refine ⟨?_, fun h => absurd rfl h⟩
    rintro ⟨g, hg⟩
    simp only at hg
    split at hg <;> simp at hg
  | cons g gs => simp

/-- Weniger Gesamtgegenwert macht die Ausnahme der Z 3 nie unanwendbar (Monotonie: trifft sie bei `y` zu, trifft sie bei jedem `x ≤ y` zu). -/
theorem z3_mono (a : Angebot) (x y : Nat) (h : x ≤ y) :
    z3 { a with gesamtgegenwertCent := y } = true → z3 { a with gesamtgegenwertCent := x } = true := by
  intro hz
  unfold z3 at hz ⊢
  simp only [Bool.and_eq_true, decide_eq_true_eq] at hz ⊢
  omega

/-- Weniger angesprochene nicht qualifizierte Personen machen die Ausnahme der Z 5 nie unanwendbar. -/
theorem z5_mono (a : Angebot) (x y : Nat) (h : x ≤ y) :
    z5 { a with nichtQualifizierteJeStaat := y } = true → z5 { a with nichtQualifizierteJeStaat := x } = true := by
  intro hz
  unfold z5 at hz ⊢
  simp only [decide_eq_true_eq] at hz ⊢
  omega

/-- Genau zwei Millionen Euro (ohne frühere Einnahmen) fallen nicht mehr unter die Ausnahme der Z 3 („weniger als“). -/
theorem z3_genau_zwei_millionen (a : Angebot) (h : a.gesamtgegenwertCent = zweiMillionenCent) (h2 : a.vorherBefreit12MonateCent = 0) :
    z3 a = false := by
  unfold z3
  simp [h, h2, zweiMillionenCent]

/-- Die Einnahmen aus prospektfreien Angeboten der letzten zwölf Monate zählen mit: 1,5 Millionen Euro jetzt und 600 000 Euro früher überschreiten die Grenze. -/
theorem z3_zaehlt_letzte_zwoelf_monate (a : Angebot) (h : a.gesamtgegenwertCent = 150000000) (h2 : a.vorherBefreit12MonateCent = 60000000) :
    z3 a = false := by
  unfold z3
  simp [h, h2, zweiMillionenCent]

/-- Sieben-Jahres-Grenze: Sind schon 4,5 Millionen Euro aushaftend und kommt ein Angebot über eine Million Euro dazu, gilt die Ausnahme der Z 3 nicht (§ 3 Abs 3), auch wenn dieses Angebot allein unter zwei Millionen liegt. -/
theorem z3_sieben_jahre (a : Angebot) (h : a.gesamtgegenwertCent = 100000000) (h2 : a.vorherBefreit12MonateCent = 0)
    (h3 : a.aushaftend7JahreCent = 450000000) : z3 a = false := by
  unfold z3
  simp [h, h2, h3, fuenfMillionenCent]

/-- Die Sieben-Jahres-Grenze schaltet nur die Ausnahme der Z 3 ab: Ein Angebot nur an qualifizierte Anleger bleibt befreit (Z 4), auch bei 4,5 Millionen Euro aushaftend. -/
theorem sieben_jahre_nur_z3 (a : Angebot) (hg : a.gegenstand = .veranlagung) (hf : a.fondsanteil = false) (h2 : z2 a = false)
    (h3 : z3 a = false) (h4 : a.nurQualifizierte = true) :
    prospektpflicht a = .befreit .nurQualifizierteAnleger := by
  unfold prospektpflicht prospektpflichtVeranlagung befreiungenVeranlagung
  simp [hg, hf, h2, h3, h4]

/-- Wertpapiere ab zwölf Millionen Euro in zwölf Monaten (und ab zwei Millionen Euro): Das KMG regelt nichts mehr, es gilt die Verordnung; ausgewiesen: entfaltet `prospektpflichtWertpapier`. -/
theorem wertpapier_zwoelf_millionen_pruefung_der_verordnung (a : Angebot) (hg : a.gegenstand = .wertpapier)
    (h1 : zweiMillionenCent ≤ a.gesamtgegenwertCent + a.vorherBefreit12MonateCent) (h2 : zwoelfMillionenCent ≤ a.gesamt12MonateCent) :
    prospektpflicht a = .prospektVO := by
  unfold prospektpflicht prospektpflichtWertpapier
  simp only [hg]
  have : ¬ (a.gesamtgegenwertCent + a.vorherBefreit12MonateCent < zweiMillionenCent) := by omega
  have h' : ¬ (a.gesamt12MonateCent < zwoelfMillionenCent) := by omega
  simp [this, h']

/-- Wertpapiere: Unter zwei Millionen Euro ist das Angebot nie prospektpflichtig nach dem KMG. -/
theorem wertpapier_unter_zwei_millionen (a : Angebot) (hg : a.gegenstand = .wertpapier)
    (h : a.gesamtgegenwertCent + a.vorherBefreit12MonateCent < zweiMillionenCent) :
    prospektpflicht a = .befreit .unterZweiMillionen := by
  unfold prospektpflicht prospektpflichtWertpapier
  simp [hg, h]

/-- Ab zwölf Millionen Euro in zwölf Monaten genügt bei Veranlagungen der vereinfachte Prospekt nicht (§ 5 Abs 3 zweiter Satz): Ist keine Befreiung anwendbar, ist `prospektAnlageA` das Ergebnis. -/
theorem veranlagung_ab_zwoelf_millionen_voller_prospekt (a : Angebot) (hg : a.gegenstand = .veranlagung)
    (hb : befreiungenVeranlagung a = []) (h : zwoelfMillionenCent ≤ a.gesamt12MonateCent) :
    prospektpflicht a = .prospektAnlageA := by
  unfold prospektpflicht prospektpflichtVeranlagung
  have h' : ¬ (a.gesamt12MonateCent < zwoelfMillionenCent) := by omega
  simp [hg, hb, h']

/-- **Bei `nein` wie bisher:** Mit verneinter Rechtsfrage ist das Ergebnis dasselbe wie in `prospektpflichtWertpapier` (Wortlaut des § 12 Abs 3), gleichgültig, was die Tatfrage ist. -/
theorem mitVO_nein_wie_bisher (a : Angebot) (x : Grundlagen.Wertung.Wertung := .offen) :
    prospektpflichtWertpapierMitVO a .nein x = prospektpflichtWertpapier a := by
  unfold prospektpflichtWertpapierMitVO prospektpflichtWertpapierVO
  cases hp : prospektpflichtWertpapier a <;> cases befreiungNachVOTatfrage a x <;> simp [Grundlagen.Wertung.Wertung.und]

/-- **Alle anderen Ausgänge bleiben gleich:** Ist das Ergebnis von `prospektpflichtWertpapier` nicht `prospektAnlageD` (befreit unter zwei Millionen Euro, Verordnung ab zwölf Millionen Euro), ändern Tatfrage und Rechtsfrage
    nichts; nur der Ausgang „vereinfachter Prospekt“ hängt an ihnen. -/
theorem mitVO_sonst_wie_bisher (a : Angebot) (t w : Grundlagen.Wertung.Wertung) (h : prospektpflichtWertpapier a ≠ .prospektAnlageD) :
    prospektpflichtWertpapierVO a t w = prospektpflichtWertpapier a := by
  unfold prospektpflichtWertpapierVO
  cases hp : prospektpflichtWertpapier a <;> cases hu : Grundlagen.Wertung.Wertung.und t w <;> simp_all

/-- Die bisherige Funktion kennt die beiden neuen Ausgänge nicht: Sie liefert weder `anlageDVorbehaltlichVO` noch `befreitNachVO` (Hilfssatz für die Sätze zu `prospektpflichtWertpapierVO`). -/
theorem wertpapier_nie_vorbehalt (a : Angebot) :
    prospektpflichtWertpapier a ≠ .anlageDVorbehaltlichVO ∧ prospektpflichtWertpapier a ≠ .befreitNachVO := by
  unfold prospektpflichtWertpapier
  split <;> try split
  all_goals simp

/-- **Ein feststehender Mangel schlägt Offen (Tatfrage und Rechtsfrage):** Ist die Tatfrage `nein` (keine Befreiung nach der Verordnung) oder die Rechtsfrage `nein` (die Befreiung beseitigt die Pflicht nicht), ist das Ergebnis das
    des Wortlauts (`prospektpflichtWertpapier`), auch wenn die andere Frage offen ist: Es gibt dann weder `anlageDVorbehaltlichVO` noch `befreitNachVO`. -/
theorem vo_nein_schlaegt_offen (a : Angebot) (t w : Grundlagen.Wertung.Wertung) (h : t = .nein ∨ w = .nein) :
    prospektpflichtWertpapierVO a t w = prospektpflichtWertpapier a := by
  unfold prospektpflichtWertpapierVO
  rcases h with rfl | rfl
  · cases w <;> cases hp : prospektpflichtWertpapier a <;> simp [Grundlagen.Wertung.Wertung.und]
  · cases t <;> cases hp : prospektpflichtWertpapier a <;> simp [Grundlagen.Wertung.Wertung.und]

/-- **Kein Befreiungstatbestand, kein Vorbehalt (Issue #780):** Scheiden lit. a bis d nach den Feldern von `Angebot` aus und sind die übrigen Tatbestände verneint (Tatfrage `nein`), ist das Ergebnis bei jeder Rechtsfrage das des Wortlauts
    (`prospektpflichtWertpapier`), nie `anlageDVorbehaltlichVO`. -/
theorem mitVO_kein_tatbestand_schlaegt_offen (a : Angebot) (w x : Grundlagen.Wertung.Wertung) (h : befreiungNachVOTatfrage a x = .nein) :
    prospektpflichtWertpapierMitVO a w x = prospektpflichtWertpapier a :=
  vo_nein_schlaegt_offen a _ _ (Or.inl h)

/-- **Offen ist nie ‚Pflicht‘:** Kommt eine Befreiung nach der Verordnung in Betracht (Tatfrage nicht `nein`) und ist die Rechtsfrage offen, ist das Ergebnis weder `prospektAnlageD` (‚ist zu erstellen‘) noch `befreitNachVO`. -/
theorem mitVO_offen_nie_pflicht (a : Angebot) (x : Grundlagen.Wertung.Wertung) (h : befreiungNachVOTatfrage a x ≠ .nein) :
    prospektpflichtWertpapierMitVO a .offen x ≠ .prospektAnlageD ∧ prospektpflichtWertpapierMitVO a .offen x ≠ .befreitNachVO := by
  obtain ⟨h1, h2⟩ := wertpapier_nie_vorbehalt a
  unfold prospektpflichtWertpapierMitVO prospektpflichtWertpapierVO
  cases hp : prospektpflichtWertpapier a <;> cases ht : befreiungNachVOTatfrage a x <;> simp_all [Grundlagen.Wertung.Wertung.und]

/-- **Der Vorbehalt betrifft genau den Bereich ab zwei und unter zwölf Millionen Euro:** `anlageDVorbehaltlichVO` und `befreitNachVO` kommen nur dort vor, wo `prospektpflichtWertpapier` `prospektAnlageD` liefert. -/
theorem mitVO_vorbehalt_nur_bei_anlageD (a : Angebot) (t w : Grundlagen.Wertung.Wertung)
    (h : prospektpflichtWertpapierVO a t w = .anlageDVorbehaltlichVO ∨ prospektpflichtWertpapierVO a t w = .befreitNachVO) :
    prospektpflichtWertpapier a = .prospektAnlageD := by
  obtain ⟨h1, h2⟩ := wertpapier_nie_vorbehalt a
  unfold prospektpflichtWertpapierVO at h
  cases hp : prospektpflichtWertpapier a <;> cases hu : Grundlagen.Wertung.Wertung.und t w <;> simp_all

/-- **Monotonie (eine getroffene Entscheidung kippt nie):** Ist das Ergebnis bei offenen Wertungen schon entschieden (nicht `anlageDVorbehaltlichVO`), bleibt es bei jeder Entscheidung der offenen Tatfrage oder Rechtsfrage gleich
    (`ja` und `nein` entscheiden, was `offen` lässt, Informationsordnung `⊑`). -/
theorem vo_bestimmt_bleibt (a : Angebot) {t t' w w' : Grundlagen.Wertung.Wertung}
    (ht : Grundlagen.Wertung.Wertung.Verfeinert t t') (hw : Grundlagen.Wertung.Wertung.Verfeinert w w')
    (hb : prospektpflichtWertpapierVO a t w ≠ .anlageDVorbehaltlichVO) :
    prospektpflichtWertpapierVO a t' w' = prospektpflichtWertpapierVO a t w := by
  unfold Grundlagen.Wertung.Wertung.Verfeinert at ht hw
  unfold prospektpflichtWertpapierVO at hb ⊢
  cases hp : prospektpflichtWertpapier a <;> cases t <;> cases t' <;> cases w <;> cases w' <;>
    simp_all [Grundlagen.Wertung.Wertung.und]

/-- **Monotonie in den beiden Wertungen:** Entscheidet man bei `prospektpflichtWertpapierMitVO` die offene Rechtsfrage oder die übrigen Tatbestände, bleibt ein schon bestimmtes Ergebnis gleich. -/
theorem mitVO_bestimmt_bleibt (a : Angebot) {w w' x x' : Grundlagen.Wertung.Wertung} (hw : Grundlagen.Wertung.Wertung.Verfeinert w w')
    (hx : Grundlagen.Wertung.Wertung.Verfeinert x x')
    (hb : prospektpflichtWertpapierMitVO a w x ≠ .anlageDVorbehaltlichVO) :
    prospektpflichtWertpapierMitVO a w' x' = prospektpflichtWertpapierMitVO a w x := by
  have ht : Grundlagen.Wertung.Wertung.Verfeinert (befreiungNachVOTatfrage a x) (befreiungNachVOTatfrage a x') := by
    unfold befreiungNachVOTatfrage
    split
    · exact Grundlagen.Wertung.Wertung.verfeinert_refl _
    · exact hx
  exact vo_bestimmt_bleibt a ht hw hb

/-- **Die Tatfrage `ja`:** genau dann, wenn eine der lit. a bis d aus den Feldern folgt (nur qualifizierte Anleger, weniger als 150 nicht qualifizierte Personen je Staat, Mindeststückelung oder Mindestbetrag von 100 000 Euro) oder
    einer der übrigen Tatbestände bejaht ist. -/
theorem tatfrage_ja_gdw (a : Angebot) (x : Grundlagen.Wertung.Wertung) :
    befreiungNachVOTatfrage a x = .ja ↔ (a.nurQualifizierte = true ∨ z5 a = true ∨ z2 a = true ∨ x = .ja) := by
  unfold befreiungNachVOTatfrage
  by_cases h1 : a.nurQualifizierte = true <;> by_cases h2 : z5 a = true <;> by_cases h3 : z2 a = true <;> simp [h1, h2, h3]

/-- **Die Tatfrage `nein`:** genau dann, wenn lit. a bis d nach den Feldern ausscheiden **und** die übrigen Tatbestände ausdrücklich verneint sind (Issue #795). -/
theorem tatfrage_nein_gdw (a : Angebot) (x : Grundlagen.Wertung.Wertung) :
    befreiungNachVOTatfrage a x = .nein ↔ (a.nurQualifizierte = false ∧ z5 a = false ∧ z2 a = false ∧ x = .nein) := by
  unfold befreiungNachVOTatfrage
  by_cases h1 : a.nurQualifizierte = true <;> by_cases h2 : z5 a = true <;> by_cases h3 : z2 a = true <;> simp_all

/-- **Keine Pflicht ohne Verneinung:** Ist die Rechtsfrage nicht verneint und lautet das Ergebnis dennoch ‚vereinfachter Prospekt ist zu erstellen‘, dann scheiden lit. a bis d aus und die übrigen Tatbestände sind ausdrücklich verneint. -/
theorem anlageD_nur_bei_verneinung (a : Angebot) (w x : Grundlagen.Wertung.Wertung) (hw : w ≠ .nein)
    (h : prospektpflichtWertpapierMitVO a w x = .prospektAnlageD) :
    a.nurQualifizierte = false ∧ z5 a = false ∧ z2 a = false ∧ x = .nein := by
  apply (tatfrage_nein_gdw a x).1
  obtain ⟨h1, h2⟩ := wertpapier_nie_vorbehalt a
  unfold prospektpflichtWertpapierMitVO prospektpflichtWertpapierVO at h
  cases ht : befreiungNachVOTatfrage a x <;> cases w <;> cases hp : prospektpflichtWertpapier a <;>
    simp_all [Grundlagen.Wertung.Wertung.und]

/-- **Bei weniger als 150 nicht qualifizierten Angesprochenen je Mitgliedstaat ist die Tatfrage `ja`** (`z5`), gleichgültig, was die übrigen Felder von `Angebot` sagen. -/
theorem tatfrage_unter_150_ja (a : Angebot) (x : Grundlagen.Wertung.Wertung) (h : a.nichtQualifizierteJeStaat < 150) :
    befreiungNachVOTatfrage a x = .ja := by
  rw [tatfrage_ja_gdw]
  right
  left
  unfold z5
  simpa using h

/-! ## Beispiele (fiktive Zahlen); jeder Ausgang von `prospektpflicht` wird erreicht -/

/-- Ein Angebot von Veranlagungen: 1,8 Millionen Euro, kleine Zeichnungsbeträge (je 500 Euro), 300 nicht qualifizierte Personen in Österreich. -/
def angebotZwei : Angebot :=
  ⟨.veranlagung, 180000000, 0, 0, 180000000, false, 50000, 0, false, 300⟩

/-- Unter zwei Millionen Euro: befreit nach Z 3. -/
example : prospektpflicht angebotZwei = .befreit .unterZweiMillionen := by decide

/-- 2,5 Millionen Euro: keine Befreiung, vereinfachter Prospekt genügt. -/
example : prospektpflicht { angebotZwei with gesamtgegenwertCent := 250000000, gesamt12MonateCent := 250000000 } = .prospektAnlageAOderD := by decide

/-- Beispiel für den Satz `z3_sieben_jahre`: Das Angebot (1 Million Euro) liegt unter zwei Millionen, aber der aushaftende Betrag über sieben Jahre liegt bei 4,5 Millionen Euro. -/
example : prospektpflicht { angebotZwei with gesamtgegenwertCent := 100000000, aushaftend7JahreCent := 450000000, gesamt12MonateCent := 100000000 }
    = .prospektAnlageAOderD := by decide

/-- 15 Millionen Euro Veranlagungen in zwölf Monaten und keine Befreiung: voller Prospekt. -/
example : prospektpflicht { angebotZwei with gesamtgegenwertCent := 1500000000, gesamt12MonateCent := 1500000000 } = .prospektAnlageA := by decide

/-- Beispiel zu `z3_zaehlt_letzte_zwoelf_monate`: 1,5 Millionen Euro jetzt, 600 000 Euro früher. -/
example : prospektpflicht { angebotZwei with gesamtgegenwertCent := 150000000, vorherBefreit12MonateCent := 60000000, gesamt12MonateCent := 210000000 }
    = .prospektAnlageAOderD := by decide

/-- Beispiel zu `z5_mono`: 149 statt 300 angesprochene nicht qualifizierte Personen befreien auch ein Angebot über 2,5 Millionen Euro. -/
example : prospektpflicht { angebotZwei with gesamtgegenwertCent := 250000000, gesamt12MonateCent := 250000000, nichtQualifizierteJeStaat := 149 }
    = .befreit .wenigerAls150 := by decide

/-- Die Grenze von 150 Personen: Bei genau 150 gilt die Ausnahme nicht. -/
example : z5 { angebotZwei with nichtQualifizierteJeStaat := 150 } = false ∧ z5 { angebotZwei with nichtQualifizierteJeStaat := 149 } = true := by decide

/-- 100 000 Euro Mindestbetrag (Z 2), nur qualifizierte Anleger (Z 4) und Fondsanteile (Z 1): je ein Befreiungsgrund. -/
example : prospektpflicht { angebotZwei with gesamtgegenwertCent := 250000000, gesamt12MonateCent := 250000000, mindestbetragCent := 10000000 }
    = .befreit .hohesMindestinvestment := by decide

example : prospektpflicht { angebotZwei with gesamtgegenwertCent := 250000000, gesamt12MonateCent := 250000000, nurQualifizierte := true }
    = .befreit .nurQualifizierteAnleger := by decide

example : prospektpflicht { angebotZwei with gesamtgegenwertCent := 250000000, gesamt12MonateCent := 250000000, fondsanteil := true }
    = .befreit .fondsanteile := by decide

/-- 99 999 Euro Mindestbetrag reichen für Z 2 nicht. -/
example : z2 { angebotZwei with mindestbetragCent := 9999900 } = false := by decide

/-- Wertpapiere: unter zwei Millionen befreit, bis zwölf Millionen vereinfachter Prospekt, darüber die Verordnung. -/
def wertpapierEins : Angebot := { angebotZwei with gegenstand := .wertpapier }

example : prospektpflicht wertpapierEins = .befreit .unterZweiMillionen := by decide

example : prospektpflicht { wertpapierEins with gesamtgegenwertCent := 800000000, gesamt12MonateCent := 800000000 } = .prospektAnlageD := by decide

example : prospektpflicht { wertpapierEins with gesamtgegenwertCent := 1200000000, gesamt12MonateCent := 1200000000 } = .prospektVO := by decide

/-- Ein Angebot von Wertpapieren mit 149 angesprochenen nicht qualifizierten Personen je Staat: Eine Befreiung nach der Verordnung liegt vor (Tatfrage `ja`), die Rechtsfrage bleibt offen. -/
def wertpapierMitBefreiung : Angebot := { wertpapierEins with nichtQualifizierteJeStaat := 149 }

/-- **Tatfrage, Grenzen beidseitig:** Bei 149 nicht qualifizierten Personen je Staat liegt eine Befreiung vor (`ja`), bei 150 und bei 1000 nur dann nicht (`nein`), wenn die übrigen Tatbestände verneint sind, sonst `offen`; nur qualifizierte
    Anleger ist `ja`; Mindestbetrag oder Mindeststückelung von 100 000 Euro ist `ja` (Issue #794), 99 999 Euro nicht. -/
theorem tatfrage_grenzfaelle :
    befreiungNachVOTatfrage { wertpapierEins with nichtQualifizierteJeStaat := 1000 } .nein = .nein ∧
    befreiungNachVOTatfrage { wertpapierEins with nichtQualifizierteJeStaat := 1000 } = .offen ∧
    befreiungNachVOTatfrage { wertpapierEins with nichtQualifizierteJeStaat := 150 } .nein = .nein ∧
    befreiungNachVOTatfrage { wertpapierEins with nichtQualifizierteJeStaat := 149 } .nein = .ja ∧
    befreiungNachVOTatfrage { wertpapierEins with nurQualifizierte := true } .nein = .ja ∧
    befreiungNachVOTatfrage { wertpapierEins with mindestbetragCent := 10000000 } .nein = .ja ∧
    befreiungNachVOTatfrage { wertpapierEins with mindeststueckelungCent := 10000000 } .nein = .ja ∧
    befreiungNachVOTatfrage { wertpapierEins with mindestbetragCent := 9999900 } .nein = .nein ∧
    befreiungNachVOTatfrage { wertpapierEins with mindeststueckelungCent := 9999900 } .nein = .nein := by
  decide

/-- Die Rechtsfrage und die Tatfrage an beiden Grenzen des Wertpapier-Bereichs (Issues #144 und #780): Mit Befreiung (`wertpapierMitBefreiung`, 149 Personen) bei 800 000 000 Cent (acht Millionen Euro) hängt der Ausgang an der Rechtsfrage
    (`ja`: `befreitNachVO`, `nein`: `prospektAnlageD`, `offen` und Voreinstellung: `anlageDVorbehaltlichVO`); ohne Befreiung (`wertpapierEins`, 300 Personen, übrige Tatbestände verneint) ist es bei jeder Rechtsfrage `prospektAnlageD`, ohne diese Verneinung `anlageDVorbehaltlichVO`; unter zwei Millionen Euro
    und ab zwölf Millionen Euro ändert die Rechtsfrage nichts. -/
example :
    prospektpflichtWertpapierMitVO { wertpapierMitBefreiung with gesamtgegenwertCent := 800000000, gesamt12MonateCent := 800000000 } .ja = .befreitNachVO ∧
    prospektpflichtWertpapierMitVO { wertpapierMitBefreiung with gesamtgegenwertCent := 800000000, gesamt12MonateCent := 800000000 } .nein = .prospektAnlageD ∧
    prospektpflichtWertpapierMitVO { wertpapierMitBefreiung with gesamtgegenwertCent := 800000000, gesamt12MonateCent := 800000000 } .offen = .anlageDVorbehaltlichVO ∧
    prospektpflichtWertpapierMitVO { wertpapierMitBefreiung with gesamtgegenwertCent := 800000000, gesamt12MonateCent := 800000000 } = .anlageDVorbehaltlichVO ∧
    prospektpflichtWertpapierMitVO { wertpapierEins with gesamtgegenwertCent := 800000000, gesamt12MonateCent := 800000000 } .ja .nein = .prospektAnlageD ∧
    prospektpflichtWertpapierMitVO { wertpapierEins with gesamtgegenwertCent := 800000000, gesamt12MonateCent := 800000000 } .offen .nein = .prospektAnlageD ∧
    prospektpflichtWertpapierMitVO { wertpapierEins with gesamtgegenwertCent := 800000000, gesamt12MonateCent := 800000000 } = .anlageDVorbehaltlichVO ∧
    prospektpflichtWertpapierMitVO wertpapierMitBefreiung .offen = .befreit .unterZweiMillionen ∧
    prospektpflichtWertpapierMitVO { wertpapierMitBefreiung with gesamtgegenwertCent := 200000000, gesamt12MonateCent := 200000000 } .ja = .befreitNachVO ∧
    prospektpflichtWertpapierMitVO { wertpapierMitBefreiung with gesamtgegenwertCent := 199999999, gesamt12MonateCent := 199999999 } .ja = .befreit .unterZweiMillionen ∧
    prospektpflichtWertpapierMitVO { wertpapierMitBefreiung with gesamtgegenwertCent := 1200000000, gesamt12MonateCent := 1200000000 } .ja = .prospektVO := by
  decide

/-- Ein Mindestbetrag von 100 000 Euro ist eine Befreiung (lit. d): Mit offener Rechtsfrage bleibt das Ergebnis `anlageDVorbehaltlichVO`, mit `ja` ist es `befreitNachVO`, mit `nein` `prospektAnlageD`. -/
example :
    let a := { wertpapierEins with gesamtgegenwertCent := 800000000, gesamt12MonateCent := 800000000, mindestbetragCent := 10000000 }
    prospektpflichtWertpapierMitVO a = .anlageDVorbehaltlichVO ∧ prospektpflichtWertpapierMitVO a .ja = .befreitNachVO ∧
    prospektpflichtWertpapierMitVO a .nein = .prospektAnlageD := by
  decide

/-- Beispiel zu `anlageD_nur_bei_verneinung`: Bei acht Millionen Euro, 300 Personen und verneinten übrigen Tatbeständen ist auch bei offener Rechtsfrage zu erstellen. -/
example : wertpapierEins.nurQualifizierte = false ∧ z5 wertpapierEins = false ∧ z2 wertpapierEins = false ∧ Grundlagen.Wertung.Wertung.nein = .nein :=
  anlageD_nur_bei_verneinung { wertpapierEins with gesamtgegenwertCent := 800000000, gesamt12MonateCent := 800000000 } .offen .nein (by decide) (by decide)

/-- Geldmarktinstrumente: elf Monate Laufzeit frei, zwölf Monate nicht. -/
example : geldmarktinstrumentFrei 11 = true ∧ geldmarktinstrumentFrei 12 = false := by decide

/-- Beispiel zu `befreit_gdw_befreiung`: bei `angebotZwei` gibt es eine Befreiung, beim Angebot über 15 Millionen Euro keine. -/
example : befreiungenVeranlagung angebotZwei ≠ [] := by decide

example : befreiungenVeranlagung { angebotZwei with gesamtgegenwertCent := 1500000000, gesamt12MonateCent := 1500000000 } = [] := by decide

end AustrianLawLean.KMG.Prospektpflicht

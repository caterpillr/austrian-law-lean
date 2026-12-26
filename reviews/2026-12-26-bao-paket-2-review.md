# Review BAO Paket 2 (§§ 42 bis 83), Zweig bao-2, 26. Dezember 2026

Inoffiziell, keine Rechtsauskunft. Bericht eines KI-Agenten der Maintainer.

Umfang: `git diff main...bao-2`. Nichts geändert, nichts gebaut. Pfade sind relativ zum Repository, Module liegen unter `AustrianLawLean/BAO/`.

**Zahl:** K1: 5 · K2: 14 · K3: 8 · K4: 7

Vor dem Merge beheben: K1-1 bis K1-5 und K2-1 bis K2-4.

## K1: falsches Rechtsergebnis

### K1-1 `alsRechtzeitigBeimZielAmt`: jedes Zollamt-Anbringen gilt als rechtzeitig
`Zustaendigkeit49.lean:222`
§ 54a Abs 1 Satz 1: „… für deren Behandlung entweder das Finanzamt für Großbetriebe, **das Amt für den nationalen Emissionszertifikatehandel im Zollamt Österreich** oder das Amt für Betrugsbekämpfung zuständig ist.“
Das Modell gibt für `.zollamt` insgesamt `some true`. Wer eine Zollsache beim Finanzamt Österreich abgibt, bekommt falsche Entwarnung. `bao_anbringen_beim_faoe` beweist das mit.
Vorschlag: eigener Konstruktor oder Eingabe „Sache des Emissionszertifikate-Amts“; sonst `none`.

### K1-2 `zustellEmpfaenger`: nennt den Geschäftsführer als Empfänger
`Vertretung80.lean:244`
§ 81 Abs 7 Satz 1: „… so gilt der nach Abs. 1 bis 5 für die Personenvereinigung (Personengemeinschaft) **Zustellungsbevollmächtigte** auch als gemeinsamer Zustellungsbevollmächtigter …“; Satz 2: „… die nach Abs. 6 **vertretungsbefugte Person** …“.
Beide Zweige geben `some .geschaeftsfuehrer` zurück. Zustellungsbevollmächtigt ist aber die namhaft gemachte oder bestellte Person (Abs 2), nicht kraft dieser Regel der Geschäftsführer. Ist nach Beendigung ein eigener namhaft, kommt `none`, obwohl gerade er Empfänger ist. `bao_fortwirken` beweist die falschen Werte.
Vorschlag: eigener Ergebnistyp (Zustellungsbevollmächtigter der Gemeinschaft, nach Abs 6 Befugte, eigens Namhafter); auch die Bedingung „an alle Gesellschafter gerichtet“ als Eingabe.

### K1-3 `verletzung .mitwirkend .akteninhalt`: „keine Verletzung“
`Geheimhaltung48a.lean:146`, Satz `bao_gesellschaftsdaten`
§ 48a Abs 3 Satz 1: „… wenn sie der Öffentlichkeit unbekannte personenbezogene Daten, die ihr ausschließlich aufgrund dieses Verfahrens anvertraut wurden oder zugänglich geworden sind, unzulässigerweise offenbart oder verwertet.“
Unbekannte Daten aus Akten sind solche Daten. Weil `Gegenstand` sich ausschließende Fälle hat, antwortet das Modell für eine Sachverständige, die Akteninhalt weitergibt, `some false`. Ähnlich beim Beamten: Abs 2 Z 2 (Akteninhalt) verlangt kein „unbekannt“, `.oeffentlichBekannt` gibt aber immer `some false`.
Vorschlag: Art (Daten, Akteninhalt, Beratung) und „öffentlich bekannt“ als getrennte Eingaben.

### K1-4 `bewilligungGilt`: falsche Bemessungsgröße
`Geschaeftsbetrieb45.lean:207-210` („Umsätze … **aller Betriebe** im Jahr“)
§ 45a Satz 1: Umsätze „im Rahmen von land- und forstwirtschaftlichen Betrieben, Gewerbebetrieben und wirtschaftlichen Geschäftsbetrieben **gemäß § 45 Abs. 3**“.
Umsätze unentbehrlicher und entbehrlicher Hilfsbetriebe (etwa kleines Vereinsfest) zählen nicht. Wer der Beschreibung folgt, bekommt fälschlich `.nein`.
Vorschlag: Parameter- und Satzbeschreibung samt Modulkopf berichtigen.

### K1-5 `einordnung`: die Begünstigung geht trotz § 45a und § 44 Abs 2 verloren
`Geschaeftsbetrieb45.lean:122`, Satz `bao_hilfsbetriebe` (`einordnung .nein .nein = ⟨.nein, .ja⟩`)
§ 45 Abs 3: „… so findet § 44 Anwendung.“ § 45a Satz 1: bis 100 000 Euro „so gilt … eine Bewilligung … insoweit als erteilt, als … die Begünstigungen der Körperschaft … jedoch nicht berührt werden.“
Das Feld „Die Begünstigung im Übrigen bleibt“ wird `.nein`, ohne Umsatz oder Bewilligung zu kennen. Für einen Verein mit kleiner Kantine ist das falsch. Der Doc-Text erwähnt § 45a, die Funktion rechnet ihn nicht.
Vorschlag: `bewilligungGilt` und `ausnahme` als Eingabe verbinden, sonst `.offen`.

## K2: Umkehrschluss, unehrlicher Typ, Widerspruch

**K2-1 OG und KG nicht berücksichtigt.** `Vertretung80.lean:173` ff. und Befund „Gesellschaft ohne Rechtspersönlichkeit“. VwGH Ra 2022/13/0023 (15. 12. 2022): eingetragene Personengesellschaften (OG, KG) sind „Personenvereinigung ohne eigene Rechtspersönlichkeit“ iSd § 81 BAO, obwohl das Unternehmensrecht ihnen Rechtspersönlichkeit zuerkennt. Ein Leser schließt das Gegenteil. Vorschlag: `## Spannungen` (Art: Höchstgericht), Befund und Doc-Text ergänzen.

**K2-2 `zulaessigNeu`: Zustimmung oder Rechtspflicht allein ergibt „unzulässig“.** `Geheimhaltung48a.lean:175`. § 48a Abs 4 Satz 1: „… oder sonst eine datenschutzrechtliche Grundlage … vorliegt.“ Zustimmung und rechtliche Verpflichtung sind solche Grundlagen. `musterOffenbarung` mit nur `zustimmung := true` ergibt `.nein`; die Beispiele setzen deshalb immer zusätzlich `datenschutzGrundlage := .ja`. Vorschlag: Zustimmung und Pflicht in die Grundlage einrechnen oder die widersprüchliche Eingabe abfangen.

**K2-3 `zulaessigAlt`: `nein` statt `offen`.** `Geheimhaltung48a.lean:181`. Alte Fassung Abs 4 lit d: „soweit sie nach § 48b Abs. 2, 3 oder 4 befugt ist.“ Nicht gerechnet, trotzdem `.nein`. Vorschlag: `.offen` oder Eingabe.

**K2-4 `geschuetzt`/`verletzung` ohne Stichtag.** Vor dem 1. 9. 2025 (`NOR40230895`) galt anderes: „Verhältnisse oder Umstände“, und nach Abs 3 lit b auch für jeden, dem sie aus Akten zugänglich wurden. `.sonst → none` gibt die neue Fassung für früher aus.

**K2-5 `einschraenkungsrecht false … = true`.** `Datenschutz48e.lean:188`. Art 18 Abs 1 lit a DSGVO setzt das Bestreiten voraus; § 48g Abs 3 sagt nur, wann das Recht endet. Ohne Bestreiten ist „Recht besteht“ ein Umkehrschluss.

**K2-6 `loeschbar … = some true`.** `Datenschutz48e.lean:201`. § 48i: „zumindest drei Jahre lang aufzubewahren“. Nach drei Jahren erlaubt die Bestimmung nichts, sie hindert nur nicht mehr. Vorschlag: `none` oder Name `aufbewahrungNach48iBeendet`.

**K2-7 `begruenstigungNachAbs1 false = true`.** `Geschaeftsfuehrung42.lean:215`. Kein Betrieb ergibt noch keine Begünstigung. Vorschlag: `Option`/`Wertung` („§ 44 Abs 1 hindert nicht“).

**K2-8 `geschaeftsfuehrung` bei Versagung aus anderen Gründen.** `Geschaeftsfuehrung42.lean:142`. § 42 Abs 2 Schlussteil Satz 2: „Dies gilt nicht, wenn …“, also keine Unschuldsvermutung. Das Modell gibt dann `.entspricht false`, endgültig entsprechend, trotz offenen Strafverfahrens (im Satz mitbewiesen). Vorschlag: `.offen false`.

**K2-9 Übergangsrecht fehlt.**
- `ausnahme`: Zeiträume ab Antragstellung und vergangene Zeiträume (§ 44 Abs 2 Satz 2) stehen erst seit 1. 1. 2024 im Text (§ 323 Abs 80); ohne Stichtag.
- `unzureichendSeit` rechnet für jedes Datum, obwohl der Modulkopf sagt, frühere Zeiträume rechne das Modell nicht (§ 43 Abs 2 gibt es seit 2024). Das ist ein Widerspruch.
- `amt`, `grossbetrieb`: §§ 49 bis 63 seit 1. 1. 2021 (§ 323 Abs 63); für 2019 kommt trotzdem das Finanzamt für Großbetriebe.
- §§ 48e bis 48i seit 25. 5. 2018, § 48j seit 1. 7. 2022: keine Funktion kennt den Tag.
- `umsatzGrenze`: die verglichene Fassung des § 45a gilt erst für Umsätze ab 2002 (§ 323 Abs 9).

**K2-10 `befugnisBleibt` ohne die Kernvoraussetzung.** `Vertretung80.lean:239`. § 81 Abs 8 gilt nur „hinsichtlich der vor dem Ausscheiden gelegene Zeiträume und Zeitpunkte betreffenden Maßnahmen“. Für spätere Zeiträume sagt das Modell ebenfalls `true`.

**K2-11 `fruehestens` gilt für jeden Fall.** `Zustaendigkeit49.lean:138`. § 48 Abs 3 Satz 2 gilt nur „Im Fall der Z 1“ (Verständigungsverfahren) und bei „ergebnislos geendet“; beides fehlt. Außerdem wird das Ende nach § 108 Abs 3 verschoben (`fristEnde`), ohne dass Kopf oder Doc-Text diese Lesart nennen; bei einem Sperrzeitraum wäre Offenlassen richtig. Die Zählung 2. 3. 2026 → 21. 4. nein, 22. 4. offen, 23. 4. ja stimmt (von Hand).

**K2-12 `nein`, wo das Gesetz schweigt.** `darfFremdeAmtshandlung`, `darfAufsichtsmassnahme`: für Amt für Betrugsbekämpfung und Prüfdienst `false`, obwohl § 54 Abs 4 sagt: „Sonstige Befugnisse … bleiben unberührt.“ `oertlichBeschraenkt .zollamt = false` widerspricht § 63 Abs 2 (Jungholz, Mittelberg), den dasselbe Modul rechnet. Die Regel steht in § 56 nur für die Finanzämter.

**K2-13 Steuerberater fehlt beim Vollmachtsnachweis.** `Vertretung80.lean:349-371`: nur `berufungAnwaltNotar`. Der Kopf nennt selbst VwGH Ra 2023/15/0078 und § 77 Abs 11 WTBG 2017; dort geht es gerade um eine Steuerberatungsgesellschaft. Der häufigste Vertreter vor dem Finanzamt ist nicht eingebbar. Vorschlag: Konstruktor auf Wirtschaftstreuhänder erweitern.

**K2-14 `@key` an Funktionen, die die Regel nicht rechnen.** (`stellen.py` zählt sie als zugeordnet.)
- `bescheidBehoerdeLandGemeinde` (p44a), `zustaendigKraftAufgabe` (p50, p51, p55), `faoeGibtWeiter` (p54a/abs1/z2, z3; Z 3 ist eine Datenschutzbefugnis), `wirktFort` (p81/abs5, abs10): geben die Eingabe zurück.
- `amt`: die Listen § 60 Abs 2 Z 1 bis 6, § 61 Abs 2 Z 2 bis 15, Abs 3 und 4 stecken in den vorsortierten Eingaben `.faoeJedenfalls`, `.ausgenommen`, `.grossbetriebeJedenfalls`; gerechnet werden sie nicht.
- `zollamtAufgabe` trägt Z 1 bis 11, unterscheidet aber nur `.zoll` und `.altlasten`.
- Vorschlag: Aufzählungen modellieren oder `@nicht-modelliert` mit Grund.

## K3: fehlende Prüfung, fehlende Einordnung

**K3-1 Zwei Fehlerseiten fehlen (AGENTS.md 8a); beide am authentischen BGBl. I Nr. 97/2025 (PDF) geprüft.**
- **§ 323 Abs 86 Satz 2: ja, Fehlerseite.** Wortlaut im BGBl wie im RIS: „Das Finanzamt Österreich tritt mit 1. Jänner 2026 an die Stelle des zum 31. Dezember 2025 zuständig gewesenen Finanzamtes für Großbetriebe, **sofern** der Tatbestand des § 61 Abs. 1 Z 1 oder 2, in der Fassung des Bundesgesetzes BGBl. I Nr. 97/2025, zum Stichtag 31. Dezember 2025 erfüllt ist.“ Wer die neue Grenze von 12,5 Millionen erfüllt, bleibt Großbetrieb; wechseln müssten die, die sie nicht erfüllen.
- **§ 83 Abs 1 → § 86 Abs 1: ja, Fehlerseite, befristet auf 2026.** § 83 neu: „… unter sinngemäßer Anwendung des § 86 Abs. 1 von Amts wegen zu veranlassen.“ § 83 gilt seit 1. 1. 2026 (§ 323 Abs 89), der neue § 86 mit Absätzen erst ab 1. 1. 2027 (§ 323 Abs 88). 2026 hat § 86 keine Absätze und regelt mündliche Anbringen; die Mängelbehebung steht in § 85 Abs 2. Kein Druckfehler, sondern gestaffeltes Inkrafttreten.
- Materialien nicht gelesen.

**K3-2 `### Bezugsgröße der Überleitung 2026`, „Art: Wortlaut“** (`Zustaendigkeit49.lean:52-54`): kein zulässiger Wert (`site/build.py` warnt), und eine Wortlautfrage ohne Rechtssatz ist keine Spannung. Gehört auf die Fehlerseite.

**K3-3 Zwei Spannungen fehlen.**
- VwGH Ra 2024/13/0132, im Kopf von `Geschaeftsbetrieb45` zitiert: „nicht anders als durch den … Geschäftsbetrieb erreichbar“ (§ 45 Abs 2 lit b) wird nicht streng verstanden. Das ist Wortlaut gegen Rechtsprechung.
- VwGH Ra 2023/16/0047 (30. 5. 2023): § 80 Abs 3 hält eine nach Liquidation gelöschte GmbH ohne Abwicklungsbedarf nicht parteifähig. Fehlt ganz; der Befund „Nach der Liquidation … vertritt sie, wer …“ braucht die Einschränkung. Die Recherche des Pakets hat nur Haftungstreffer zu § 80 gesehen.

**K3-4 Voraussetzung fehlt:** `geschaeftsbetriebVeranstaltung` hat keine Eingabe für „Körperschaften …, die die Voraussetzungen einer Begünstigung … im Übrigen erfüllen“ (§ 45 Abs 1a Satz 1); `.ja` folgt aus den übrigen Merkmalen allein.

**K3-5 Parameter ohne Wirkung:** `bao_verpflegung_egal`, `krankenanstalt _gewinnabsicht`, `beguenstigungTrotzVermoegensverwaltung _verwaltet`, `wirktFort`, `vollmachtgeberDirekt`. Dazu reine Durchreichen: `verwalterPflicht`, `darfVerstaendigen`, `unterschriftLeiterGenuegt`, `alsVertreterVerpflichtet`.

**K3-6 Schwache `@nicht-modelliert`-Gründe:**
- p48/abs5: „Ermessen ohne Kriterien“ trifft nicht zu; der Satz nennt Voraussetzungen (Abs 1 nicht anwendbar, Abgabenhoheit mehrerer Staaten, erforderlich, nur Bundesabgaben).
- p54a/abs4, abs5, abs6: „organisatorisch“, haben aber eine eigene Rechtsfolge (Offenbarung dient dem Abgabenverfahren).
- p54a/abs2: Pflicht mit Ausnahme (Zollamt), modellierbar.
- p48c/abs6, abs9, abs10: Befugnisse mit Voraussetzungen, wie das gerechnete Abs 5.
- Die übrigen der 18 in `Zustaendigkeit49` (Leitung, Sitz, Anmerkung, Verweise) tragen.

**K3-7 Namen und Befunde sagen mehr als bewiesen:** `bao_ausnahme_nie_pflicht`, `bao_eigene_sache_nie`, `bao_grunderwerbsteuer_immer_faoe` sind Konjunktionen von Beispielen, keine Allaussagen.

**K3-8 VfGH nicht abgefragt** (im Kopf ehrlich vermerkt). Treffer zu § 48a: UA16/2024 (16. 5. 2024), E3249/2016 (12. 12. 2017, Löschung im Steuerakt, § 48a und § 90), UA2/2015. E3249/2016 gehört zumindest geprüft, ob es in den Kopf soll. Zu § 48f kein Treffer bei VwGH und VfGH.

## K4: Text

**K4-1 Frage „Vereinsfest 73 Stunden“** und Befunde: „mindestens je Katastralgemeinde“ liest sich, als hätte jede Katastralgemeinde eigene 72 Stunden. § 45 Abs 1a Satz 7 und 8: gesondert je „territoriale Untergliederung ohne eigene Rechtspersönlichkeit“; „Die kleinste territoriale Untergliederung umfasst die Katastralgemeinde.“ Außerdem sagt die Antwort „Nein“, obwohl 73 Stunden auf zwei Untergliederungen verteilt zulässig sein können. Vorschlag: in die Frage „Ihr Verein hat keine Untergliederungen“.

**K4-2 Frage „90 000 Euro“:** „alle solchen Betriebe“ ist unklar; gemeint sind Gewerbebetriebe, land- und forstwirtschaftliche Betriebe und sonstige Geschäftsbetriebe zusammen. Das „Nein“ gilt nur, wenn auch zusammen höchstens 100 000 Euro erreicht werden.

**K4-3 Frage „GmbH 11 Millionen“:** Nach § 61 Abs 1 Z 1 genügen auch „die beiden zuletzt … bekannt gegebenen Umsatzerlöse“ (UGB) über 12,5 Millionen. Ohne den Zusatz, dass auch diese darunter liegen, ist das „Nein“ falsche Entwarnung.

**K4-4 `site/befunde.md`, Punkt Vereinsfest:** „bis 100 000 Euro Umsatz“ ohne Angabe, welcher Umsatz, und ohne die Bedingung, dass die Überschüsse dem Zweck dienen.

**K4-5 § 44a verkürzt zitiert** (`Geschaeftsfuehrung42.lean`, Kopf): Es fehlt „Für Landes- und Gemeindeabgaben gilt Folgendes:“, also gerade die Einschränkung.

**K4-6 `@key` mit Rest** `p61/abs1,` (`Zustaendigkeit49.lean:354`).

**K4-7 Befund `bao_72_stunden`** im Kopf: „je Katastralgemeinde gesondert“ ist falsch verkürzt (siehe K4-1).

## Wortvergleich

| Funktion | Stelle | Ergebnis |
|---|---|---|
| `einschlaegig`, `abs1` | § 42 Abs 1, 2 | stimmt |
| `geschaeftsfuehrung` | § 42 Abs 2 | K2-8 |
| `zeitpunktErfuellt`, `verletzung` (§ 43) | § 43 Abs 1, 3 | stimmt |
| `unzureichendSeit` | § 43 Abs 2 | Text stimmt, Stichtag K2-9 |
| `begruenstigungNachAbs1` | § 44 Abs 1 | K2-7 |
| `ausnahme` | § 44 Abs 2 | Ermessen stimmt, Stichtag K2-9 |
| `bescheidBehoerdeLandGemeinde` | § 44a | K2-14, K4-5 |
| `mittelZumZweck`, `unentbehrlich` | § 45 Abs 1, 2 | stimmt |
| `einordnung` | § 45 Abs 3 | K1-5 |
| `dauerImRahmen`, `alleUntergliederungenImRahmen`, `mithilfeUnschaedlich` | § 45 Abs 1a | stimmt |
| `geschaeftsbetriebVeranstaltung` | § 45 Abs 1a | K3-4 |
| `umsatzGrenze` / `bewilligungGilt` | § 45a | Grenze stimmt / K1-4 |
| `krankenanstalt`, `beguenstigungTrotzVermoegensverwaltung` | §§ 46, 47 | stimmt (K3-5) |
| `geschuetzt` | § 48a Abs 1 | stimmt, Stichtag K2-4 |
| `verletzung` | § 48a Abs 2, 3 | K1-3 |
| `zulaessigNeu`, `zulaessigAlt` | § 48a Abs 4 | K2-2, K2-3 |
| `verarbeitung`, `oegkMitteilungPflicht`, `darfAufzeichnungenUebermitteln`, `fmaAuskunft`, `einheitswertDatenWeiterverarbeiten` | §§ 48b bis 48d | stimmt |
| `informationEntfaellt`, `nachholen`, `auskunft`, `begruendungUnterbleibt`, `regelnGelten`, `berichtigung`, `teilnahme` | §§ 48e bis 48j | stimmt, Stichtag K2-9 |
| `einschraenkungsrecht`, `loeschbar` | §§ 48g, 48i | K2-5, K2-6 |
| `antragsbescheid`, `ergebnisbescheid`, `enddatumBescheid`, `aufhebung` | § 48 | stimmt |
| `fruehestens` | § 48 Abs 3 | K2-11 |
| `abgabenbehoerdeDesBundes`, `streitEntscheidet`, `pflichtWeiterleitenOderVerweisen` | §§ 49, 52, 53 | stimmt |
| `darfAufsichtsmassnahme`, `darfFremdeAmtshandlung`, `oertlichBeschraenkt` | §§ 54, 56 | K2-12 |
| `alsRechtzeitigBeimZielAmt` | § 54a | K1-1 |
| `darfUebertragen`, `aufAntragUebertragbar`, `zustaendigAm`, `anJedesFinanzamt`, `zustaendigImBeschwerdeverfahren` | §§ 57 bis 59 | stimmt |
| `grossbetrieb`, `grenzeGrossbetrieb` | § 61 Abs 1 | stimmt (10/12,5 Millionen, jeweils „mehr als“), Stichtag K2-9 |
| `amt`, `zollamtAufgabe`, `imZollgebiet` | §§ 60 bis 63 | Zuordnung stimmt, K2-14 |
| `bauvereinigungsMeldungRechtzeitig` | § 61 Abs 7 | stimmt |
| `befangen`, `folge` | § 76 | stimmt |
| `anordnungGilt`, `partei` | §§ 77, 78 | stimmt |
| `pflichttraeger`, `vertreterNachLiquidation` | § 80 | stimmt nach Text; K3-3 |
| `pflichtige`, `vertretung`, `empfaengtSchriftstuecke`, `zuVerstaendigen`, `widerrufPflicht`, `pflichtigeNachBeendigung` | § 81 | stimmt; K2-1 |
| `befugnisBleibt`, `zustellEmpfaenger` | § 81 Abs 6 bis 8 | K2-10, K1-2 |
| `kuratorantrag` | § 82 | stimmt |
| `vertretenLassen`, `absehenMoeglich`, `vollmachtgeberDirekt` | § 83 | stimmt |
| `nachweis` | § 83 | K2-13 |

## Geprüft und in Ordnung

- Alle 28 Zitierungen von Entscheidungen im RIS nachgelesen: Geschäftszahl und Wortlaut bzw. Inhalt stimmen (bei Ra 2025/16/0033 trägt der Zusatz „hier“ zum Stammrechtssatz die Aussage).
- Justiz: null Treffer zu § 42, § 44, § 48e, § 48f bestätigt. VwGH: kein Treffer zu Vereinsfest (§ 45), § 48f, § 54a.
- `stand/`: nichts entfernt; jede in den Köpfen genannte Dokumentnummer ist vorhanden.
- Fragen: jede hat Frage und Antwort, höchstens fünf Sätze, Anrede „Sie“. Keine doppelten Satznamen. Modultabellen passen zu den Satznamen. Keine Aufrufer außerhalb, kein veröffentlichtes Ergebnis geändert.
- `stellen.py --streng`: 122/122 Absätze, 363/363 Sätze, 0 Fehler. `hinweise.py --nur-fehler`: 0. `check_sources.sh --ohne-tests`: OK. `kernlogik.py`: 0 harte Verstöße. `zitate_gate.py`: keine Fehlermeldung, Bestandshinweis. `zitate.py --offline`: OK, aber je Datei bis zu fünf Dokumente mangels Zwischenspeicher nicht geprüft.

## Nicht geprüft

Vollbau, Lean-Kern (die Sätze wurden nicht gebaut), Gate, Mutation, Webseitenbau. Vereinbarkeit der §§ 48e bis 48i mit Art 15 und 23 DSGVO, EuGH. OLG. Materialien zu BGBl. I Nr. 97/2025. KStG, VerG, EStG § 3 Abs 1 Z 42 und GewO § 2 nicht inhaltlich verglichen, nur nach Verweisen auf §§ 42 bis 47 durchsucht. Entscheidungstexte nur auszugsweise gelesen.

## Erledigung

Stand 26. Dezember 2026. Alle Befunde am Normtext geprüft; alle treffen zu. Es wurden nur Module dieses Pakets geändert, keine davon ist
veröffentlicht, daher keine Zeile in `CORRECTIONS.md`.

### K1

* **K1-1** `alsRechtzeitigBeimZielAmt` hat die Eingaben `tag` und `emissionshandelSache`; beim Zollamt nur das Amt für den
  Emissionszertifikatehandel.
* **K1-2** `zustellEmpfaenger` nennt den Zustellungsbevollmächtigten, die nach Abs 6 befugte oder die eigens namhaft gemachte Person;
  nur bei an alle Gesellschafter gerichteter Ausfertigung, mit Widerspruch nach Satz 3.
* **K1-3** `Gegenstand` und `oeffentlichBekannt` sind getrennte Eingaben. Akteninhalt und Beratung verlangen beim Beamten kein
  ‚unbekannt‘.
* **K1-4** Bemessungsgröße des § 45a in Doc-Text berichtigt (Hilfsbetriebe zählen nicht).
* **K1-5** `einordnung` hat die Eingabe `genehmigung`; `einordnungMit45a` verbindet § 44 Abs 2, § 45 Abs 3 und § 45a
  (`bao_kleine_kantine`). Ohne Angabe offen.

### K2

* **K2-1** Spannung (Höchstgericht) zu VwGH Ra 2022/13/0023; Befund und Doc-Text nennen OG und KG.
* **K2-2** Rechtspflicht, lebenswichtiges Interesse und Zustimmung zählen als datenschutzrechtliche Grundlage (Lesart, im Kopf genannt).
* **K2-3** Neue Eingabe `befugtNach48bAlt` für lit d der alten Fassung.
* **K2-4** `geschuetzt` und `verletzung` nehmen den Tag, vor dem 1. September 2025 `none`.
* **K2-5** `einschraenkungsrechtNach48g`: `some false` oder `none`.
* **K2-6** `aufbewahrungNach48iBeendet` statt `loeschbar`.
* **K2-7** `ausschlussNach44Abs1`.
* **K2-8** Offenes Strafverfahren bei Versagung aus anderem Grund: `.offen false`.
* **K2-9** Stichtage als Eingabe: §§ 48e bis 48i (25. 5. 2018), § 48j und § 54a Abs 1 (1. 7. 2022), §§ 49 bis 63 (1. 1. 2021), § 43 Abs 2
  und § 44 Abs 2 Satz 2 (1. 1. 2024), § 45a (2002); Grenztests an jedem Stichtag.
* **K2-10** `befugnisBleibtNachBeendigung` und `befugnisBleibtNachAusscheiden`.
* **K2-11** `fruehestens` verlangt Verständigungsverfahren und ergebnisloses Ende; zwischen rohem Fristende und dem Tag nach dem
  verschobenen Ende offen.
* **K2-12** `darfAufsichtsmassnahme`, `darfFremdeAmtshandlung`, `oertlichBeschraenkt` geben `none`, wo die Bestimmung schweigt.
* **K2-13** `berufungBerufsrecht` (Rechtsanwalt, Notar, Wirtschaftstreuhänder).
* **K2-14** `Aufgabe` und `ZollAufgabe` zählen §§ 60 bis 63 auf; die Durchreichen sind gestrichen und mit Grund `@nicht-modelliert`.

### K3

* **K3-1** Zwei Seiten unter `site/fehler/` (`issue: keines`, am BGBl. I Nr. 97/2025 geprüft). Kein Issue angelegt, nichts gemeldet.
  Die von AGENTS.md verlangten Issues fehlen damit noch.
* **K3-2** Die Spannung ‚Bezugsgröße‘ ist entfallen.
* **K3-3** Beide Spannungen ergänzt (§ 45 Abs 2 lit b, § 80 Abs 3); der Befund zur Liquidation nennt den Abwicklungsbedarf.
* **K3-4** Eingabe `uebrigeVoraussetzungen`.
* **K3-5** Die Verpflegungshilfe ist eine eigene Eingabe und zählt nur, wenn die Verpflegung nicht übertragen ist. `krankenanstalt` und
  § 47 behalten den wirkungslosen Parameter: Der Text sagt gerade, dass es darauf nicht ankommt, und ein Satz beweist das.
* **K3-6** § 48 Abs 5, § 54a Abs 2 und 4 bis 6, § 48c Abs 6, 9 und 10 sind gerechnet.
* **K3-7** `bao_eigene_sache_nie` und `bao_grunderwerbsteuer_immer_faoe` sind Allaussagen; `bao_ausnahme_nie_pflicht` heißt
  `bao_ausnahme_beispiele`.
* **K3-8** VfGH zu §§ 48a, 80 bis 83 und VwGH zu §§ 45a, 50, 54a abgefragt, in den Köpfen eingeordnet. UA16/2024 und E3249/2016 nur im
  Rechtssatz gelesen.

### K4

K4-1 bis K4-7 umgesetzt (Fragen, `site/befunde.md`, Zitat § 44a, `@key`, Befund zu den 72 Stunden).

### Mutation

`mutiere.py -j 1` über die sechs Module mit geänderten Definitionen (Befangenheit76 hat nur geänderte Sätze):

| Modul | Mutanten / gültig / getötet / überlebt |
|---|---|
| Geschaeftsfuehrung42 | 69 / 62 / 58 / 4 |
| Geschaeftsbetrieb45 | 72 / 69 / 68 / 1 |
| Geheimhaltung48a | 128 / 124 / 119 / 5 |
| Datenschutz48e | 89 / 77 / 75 / 2 |
| Zustaendigkeit49 | 235 / 216 / 215 / 1 |
| Vertretung80 | 123 / 113 / 112 / 1 |

Vier Überlebende waren echte Lücken (`Gegenstand.mitPersonendaten`, zwei Stichtagsmutanten in `verletzung`, `istZiffer5Bis8`); nach
zwei ergänzten Testfällen tötet ein neuer Lauf alle Mutanten dieser drei Definitionen. Die übrigen zehn sind gleichwertig: neun
vertauschen die Seiten von `Wertung.und`/`Wertung.oder`, einer ersetzt in `unzureichendSeit` `≤` durch `<` (bei Gleichheit derselbe
Tag). Ohne gültigen Mutanten: `alleUntergliederungenImRahmen`.

### Offen

* Issues zu den zwei Fehlerseiten.
* Kein Gate, kein Vollbau; `site/build.py` nicht ausgeführt (Modul `markdown` fehlt).

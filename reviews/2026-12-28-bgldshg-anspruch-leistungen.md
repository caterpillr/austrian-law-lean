# Review: Bgld. SHG 2024, Anspruch, Leistungen, Verfahren und Fragen

Inoffiziell, keine Rechtsauskunft. Bericht eines KI-Agenten.

Gelesen: zuerst der Gesetzestext (Gesamtfassung zum 25. 12. 2026, Vorfassungen §§ 10 und 15, LGBl. Nr. 108/2025), dann
`BgldSHG/{Anspruch,Leistungen,Verfahren}.lean` und `Fragen/SozialhilfeBurgenland.lean`. Nichts gebaut, am Code nichts geändert.
Kurzform: `BgldSHG/` = `AustrianLawLean/BgldSHG/`.

**Zahl je Klasse: K1 6 · K2 10 · K3 5 · K4 8.**

Ohne Befund an den Grenztagen: fünf Jahre (1. 3. 2021 zu 1. 3. 2026), stationär (Aufnahmetag nicht, zweiter Tag ja, Entlassungstag
offen), drei Monate ab 2. 2. 2026 (2. 5. Samstag, 4. 5. offen, 5. 5. nein), Beschwerde bei Zustellung 6. 3. 2026 (3. 4. Karfreitag,
Ende 7. 4.), 30. 9. 2024 (`none`), 29./30. 12. 2025 (§ 10 Abs 3).

## K1: falsches Rechtsergebnis

### K1-1 Förderung der Hauskrankenpflege bei der Bezirksverwaltungsbehörde
`BgldSHG/Verfahren.lean`, `zustaendig`.
- Norm, § 39 Abs 1 Z 2: Landesregierung für die „Förderung von Pflegeleistungen (teilstationäre Betreuung, vertragliche
  Kostenersätze, Hauskrankenpflege, Wundmanagement, Kurzzeitpflege)“.
- Ergebnis: `zustaendig .pflegeMobil true` = `.bezirksverwaltungsbehoerde`, denn `foerderungPflege` wird nur bei teilstationär und
  Kurzzeitpflege gelesen. Vertragliche Kostenersätze sind ebenso an die Leistungsart gebunden.
- Vorschlag: `foerderungPflege = true` führt unabhängig von der Leistung zur Landesregierung (mindestens auch bei `.pflegeMobil`);
  Beispiel ergänzen.

### K1-2 Vorläufige Stufe 4 im Erhöhungsverfahren fehlt
`BgldSHG/Leistungen.lean`, `kostenStufe`.
- Norm, § 15 Abs 4: vorläufig nach Stufe 4 „bis zur Wirksamkeit eines rechtskräftigen Pflegegeldbescheides oder bis zum Abschluss
  eines Pflegegelderhöhungsverfahrens“.
- Ergebnis: `kostenStufe (some 2) true = some 2` (auch als Beispiel festgeschrieben). Mit Bescheid Stufe 2, laufender Erhöhung und
  sofortigem Bedarf erlaubt der Text Stufe 4.
- Vorschlag: Eingabe `erhoehungsverfahrenOffen`; dann bei Sofortbedarf und Stufe unter 4 `some 4` (als „kann“ kennzeichnen).

### K1-3 Neues Recht auch für offene Einstellungsverfahren
`BgldSHG/Verfahren.lean`, `neuesRechtAufOffenesVerfahren`.
- Norm, § 48 Abs 3 nennt nur Verfahren auf „Zuerkennung, Weitergewährung, Erhöhung oder Kürzung“; § 48 Abs 7 lässt für
  Kostenersatz, Rückerstattung oder Einstellung zu früher gewährten Leistungen das Bgld. SHG 2000 gelten.
- Ergebnis: Ein offenes Einstellungsverfahren zu einer Leistung des 3. Hauptstücks bekommt `true`.
- Vorschlag: Verfahrensart als Eingabe; Einstellung, Kostenersatz, Rückerstattung zu Altleistungen `false`.

### K1-4 Drittstaats-Angehörige von EWR-Bürgern in den ersten drei Monaten
`BgldSHG/Anspruch.lean`, `ausgeschlossen`.
- Norm, § 6 Abs 6 Z 1: „nicht erwerbstätige Bürger einer Vertragspartei … und deren Familienangehörige“.
- Ergebnis: Der Ausschluss verlangt `p.status == .euEwrSchweiz`. Eine nicht erwerbstätige Ehefrau mit Drittstaatsangehörigkeit
  eines EU-Bürgers (`status := .drittstaat`, `nichtErwerbstaetigErsteDreiMonate := true`, Gleichstellung `.ja`) bekommt `.ja`. Der
  Docstring des Feldes nennt die Angehörigen ausdrücklich.
- Vorschlag: Statusbedingung streichen (das Feld trägt sie) oder eigenes Feld `angehoerigeEinesEwrBuergers`; Beispiel.

### K1-5 Medizinischer Aufenthalt ersetzt auch den Hauptwohnsitz
`BgldSHG/Anspruch.lean`, `wohnsitzErfuellt`, `Person.medizinischAbwesend`.
- Norm, § 6 Abs 4: außer Acht bleiben nur „Änderungen des tatsächlichen Aufenthaltes“; der Hauptwohnsitz (Abs 2) bleibt nötig.
- Ergebnis: `hauptwohnsitzUndAufenthaltBgld := false, medizinischAbwesend := true` ergibt `.ja`, auch ohne Hauptwohnsitz im
  Burgenland; das zusammengelegte Feld kann „Hauptwohnsitz ja, Aufenthalt nein“ nicht ausdrücken.
- Vorschlag: Felder trennen: `(hauptwohnsitz && (aufenthalt || medizinischAbwesend)) || obdachlosMitBestaetigung`.

### K1-6 Beschwerde: „Ja“ gilt nur für Zuerkennungsbescheide
`Fragen/SozialhilfeBurgenland.lean`, `frage_beschwerde`; `BgldSHG/Verfahren.lean`, `aufschiebendeWirkung`.
- Norm, § 43 Abs 2: ohne aufschiebende Wirkung nur „Beschwerden gegen Bescheide über die Zuerkennung“.
- Ergebnis: Die Frage spricht von „einem Bescheid der Bezirkshauptmannschaft“, die Antwort beginnt mit „Ja“ (die Leistung bleibt,
  wie im Bescheid). Bei Einstellung, Kürzung oder Rückerstattung ordnet § 43 nichts Abweichendes an; dann gilt die allgemeine Regel
  des VwGVG (§ 13 Abs 1, aufschiebende Wirkung). `aufschiebendeWirkung false = false` kennt die Bescheidart nicht.
- Vorschlag: Frage auf den Zuerkennungsbescheid einschränken; Funktion mit Bescheidart, sonst `.offen` bzw. „nicht modelliert“.

## K2: Voraussetzungen fehlen, Schweigen als Antwort, Widerspruch

### K2-1 § 15 Abs 2 als harte Bedingung für jede Unterbringung
`BgldSHG/Leistungen.lean`, `unterbringungZulaessig`.
- § 15 Abs 2 ist ein „Bedacht“-Satz nur für Langzeitpflegeeinrichtungen. Im Modell macht `notwendig = .nein` jede Unterbringung
  unzulässig; die Ausschöpfung mobiler und teilstationärer Dienste ist gar keine Eingabe, obwohl der Docstring sie nennt
  (`@key …/p15/abs2`).
- Gegenbeispiel: Zustimmung, geeignete Einrichtung, unfähig zu selbstständigem Leben, keine Langzeitpflege, `notwendig = .nein`
  ergibt `some .nein`, obwohl Abs 1 erfüllt ist.
- Vorschlag: Eingaben `langzeitpflege`, `diensteAusgeschoepft`; Abs 2 nur dort, bei Fehlen `.offen` (Abwägung).

### K2-2 Fördervoraussetzungen ohne § 17 Abs 4 Z 5 bis 7
`BgldSHG/Leistungen.lean`, `foerderungsvoraussetzungen`, `selbstbehaltProzent`.
- Abs 4 nennt „Fördervoraussetzungen und -bedingungen“, darunter Selbstbehalt samt Einkommensteil und Abtretung (Z 5),
  Qualitätsprüfung (Z 6) und Meldungen (Z 7). Keine davon ist Eingabe oder Annahme; `ja` heißt laut Docstring „die
  Voraussetzungen sind erfüllt“, `@key …/p17/abs4` deckt alles.
- `@key …/p17/abs4/z5` steht an einer Funktion, die nur lit a abbildet.
- Vorschlag: Eingabe für die Verpflichtungen nach Z 5 bis 7 oder Annahme im Docstring; Tag auf `z5/lita` senken.

### K2-3 Differenzförderung ohne die verwiesenen Voraussetzungen
`BgldSHG/Leistungen.lean`, `differenzFoerderungCent`.
- § 17 Abs 11 Satz 2: „Es gelten Abs. 4 Z 1, 2, 4 lit. a, e, g und h, Z 6 und 7 lit. b sowie Abs. 6 bis 9.“
- Ergebnis: `some 50000` ohne Staatsangehörigkeit, Hauptwohnsitzdauer oder Eignung.
- Vorschlag: diese Voraussetzungen als Eingaben (Teilprädikat mit `foerderungsvoraussetzungen` teilen).

### K2-4 Bescheidpflicht ohne Rechtsanspruch
`BgldSHG/Verfahren.lean`, `bescheidPflicht`.
- § 42 Abs 6 schränkt eine Pflicht ein („besteht nur, wenn“); er begründet keine. `bescheidPflicht .einmaligGedeckt false true`
  ist `some true`, also Bescheidpflicht für eine einmalige privatrechtliche Leistung, wenn man ihn verlangt, obwohl Abs 5 und § 37
  dort keinen Bescheid vorsehen.
- Vorschlag: bei `.einmaligGedeckt` und `.erhoehungKuerzungEinstellung` ohne Rechtsanspruch `none`.

### K2-5 „kann“ wird zu „endet nicht“
`BgldSHG/Leistungen.lean`, `foerderungEndet`.
- § 17 Abs 8: „kann … auch dann eine Förderung gewährt werden“. Bei `einzelfall = .ja` liefert das Modell `.nein` (endet nicht).
- Vorschlag: `.offen` (Ermessen) oder ein Ergebnis „Weitergewährung möglich“.

### K2-6 Kein Gutachten ab Stufe 4
`BgldSHG/Leistungen.lean`, `gutachtenNoetig`.
- § 15 Abs 3 ersetzt nur die Feststellung der Notwendigkeit. § 18 Abs 1 verlangt „zur Feststellung der Pflege- und
  Betreuungserfordernisse“ ein pflegerisches oder ärztliches Gutachten, auch bei stationärer Pflege. `gutachtenNoetig (some 4) =
  false` sagt „keines einzuholen“.
- Vorschlag: Name und Docstring auf „Gutachten zur Notwendigkeit“ einschränken und § 18 Abs 1 nennen.

### K2-7 § 6 Abs 7 ohne Wohnsitz
`BgldSHG/Anspruch.lean`, `kannPrivatrechtlich`.
- § 6 Abs 2 gilt für alle Leistungen („können … nur Personen gewährt werden“, die Hauptwohnsitz und Aufenthalt im Burgenland
  haben). Die Funktion kennt die Bedingung nicht.
- Vorschlag: Eingabe `wohnsitzErfuellt`.

### K2-8 Urlaubsfrage widerspricht der eigenen Lesart
`Fragen/SozialhilfeBurgenland.lean`, `frage_urlaub_zehn_tage`.
- Antwort: „Ab einer Woche und einem Tag ruht sie.“ Der Kopf von `Verfahren.lean` sagt, ob ab dem ersten oder achten Tag ruht,
  sagt der Text nicht. Außerdem fehlen Miete und Heizung (§ 21 Abs 2) und der Anteil der Angehörigen (Abs 3).
- Vorschlag: „Dauert die Reise länger als eine Woche, ruht die Hilfe; ab welchem Tag, sagt das Gesetz nicht. Miete und Heizung
  werden bis 90 Tage weitergezahlt.“

### K2-9 Bestattungsfrage: Bedingungen fehlen, Subsidiarität nach § 3 Abs 1
`Fragen/…`, `frage_bestattung`; `BgldSHG/Anspruch.lean`, `bestattungUebernahmeCent`.
- Die Antwort sagt „besteht ein Anspruch“, ohne Burgenland-Bezug (§ 6 Abs 2; ob er bei Verstorbenen gilt, sagt der Text nicht)
  und ohne zu sagen, dass auch die fragende Person selbst verpflichtet sein kann.
- § 3 Abs 1 nimmt auch Hilfe aus, die „ohne eine solche Verpflichtung“ geleistet wird (etwa freiwillig zahlende Dritte); die
  Funktion zieht nur Vermögen und Verpflichtete ab.
- Vorschlag: Frage um „lebte im Burgenland“ ergänzen, eigene Verpflichtung nennen; Parameter für freiwillige Leistungen.

### K2-10 Haftdauer in vollen Monaten
`BgldSHG/Verfahren.lean`, `ruhtStrafhaft`; `Anspruch.lean`, `Person.strafhaftMonate`.
- § 21 Abs 1 Z 2: „mehr als sechs Monaten“. Sechs Monate und zwei Wochen sind in vollen Monaten `6`, also `false`. Für die
  Strafhaft bleibt es wegen § 6 ohne Folge, für die vorbeugende Maßnahme nicht.
- Vorschlag: Monate und Resttage als Eingabe oder `mehrAlsSechsMonate : Bool`.

## K3: nicht oder mehr behauptet als modelliert

### K3-1 Identitäten und Konstante als Modell
`amtswegig`, `erstmalsFaellig`, `angehoerigenAnteilGeschuetzt`, `aufschiebendeWirkung` (Identitäten), `verzichtWirksam`
(Konstante), alle mit `@key`. Nach AGENTS.md ist das kein Modell. Vorschlag: echte Eingaben und Ausgang (etwa § 21 Abs 3: Betrag
ungekürzt) oder `@nicht-modelliert` mit Grund.

### K3-2 „bei diesen“ fest entschieden
`sozialhausZweck`: Die Lesart (Personen und Familien) ist benannt, aber ohne Satz, der den Unterschied zeigt; grammatisch näher
liegt auch „Familien“. Vorschlag: Eingabe „Familie“, für Einzelpersonen mit anderer Unterkunft `.offen`.

### K3-3 Prüftakt ohne „soweit kein abweichender Bedarf besteht“
`pruefTakt`, `fachkraft_nie_haeufiger`: Der Vorbehalt in § 17 Abs 4 Z 6 fehlt; Satz und Befund gelten nur ohne ihn. Der Befund
„senkt die Prüfungen“ gilt für Stufe 3 nicht (gleich oft). Vorschlag: Eingabe `abweichenderBedarf` (dann `none`), Befund „nie
häufiger“.

### K3-4 Befund und Frage zum Selbstbehalt
`## Befunde` in `Leistungen.lean` nennt bei `selbstbehalt_antiton` auch steigende Förderstunden; der Satz sagt darüber nichts.
`frage_selbstbehalt` behauptet den Einkommensteil, das Theorem enthält ihn nicht (und Stufen 4 und 6 nicht). Vorschlag: Text
kürzen oder Satz ergänzen.

### K3-5 `minderung_nie_vor_juli`
Docstring: „eine Erhöhung stets ab dem Inkrafttreten“. Der Satz zeigt nur, dass ausschließlich die Minderung ab 1. 7. 2025 wirkt.
Vorschlag: zweiten Teil als Satz (`neubemessungWirksamAb .hoeher = ⟨2024, 10, 1⟩`) oder streichen.

## K4: Prosa, Tags, Tests

1. `Verfahren.lean`, letztes Beispiel zu `bescheidVerlangenRechtzeitig` (`= .offen ∨ = .ja ∨ = .nein`) ist immer wahr. Grenzfall
   mit festem Ergebnis setzen (2. 3. 2026 plus zwei Monate: Samstag 2. 5., 4. 5. `.ja`, 5. 5. `.nein`, nachrechnen).
2. Kopf `Verfahren.lean` nennt `entscheidungsfrist`; die Deklaration heißt `entscheidungRechtzeitig`.
3. Widersprüche: § 7 Abs 4 steht als `@key` (`pflegegeldBeitragCent`) und als `@nicht-modelliert`; § 43 Abs 1 ebenso
   (`verzichtWirksam`, `beschwerdeRechtzeitig`). „Nicht modelliert“ nennt § 38 Abs 3 Z 2 lit b, `antragsberechtigt` bildet ihn ab.
   § 14 Abs 4 und 5 fehlen dort.
4. `@key` zu weit: § 11 Abs 2 (Satz 1 nicht abgebildet), § 11 Abs 3 (Rehabilitation nicht).
5. `wohnsitzZweiJahre`: Unterbrechung in Monaten; sechs Monate und ein Tag lassen sich nicht von sechs Monaten trennen.
6. `ausbildungsFristende` rechnet mit `endeAvgOderArt5`; die Förderung ist privatrechtlich (§ 14 Abs 3, § 37), das AVG gilt nicht.
7. `beschwerdeRechtzeitig` gibt `.ja` auch für eine Einbringung vor der Zustellung; der Postlauf (§ 33 Abs 3 AVG) steht nicht in
   den Lesarten.
8. Unmögliche Eingaben bleiben still (österreichische Person „ausreisepflichtig“, Pflegegeldstufe 9 in
   `foerderungsvoraussetzungen`); `pflegegeldBeitragCent` mit Nenner 0 gibt `some 0`.

## Prüfblatt und Werkzeuge

- „no effect“ nachgelesen: §§ 1 bis 5 stimmt nicht ganz (§ 3 Abs 1 wirkt auf Beträge, K2-9; § 3 Abs 4 Vorrang mobiler und
  teilstationärer Dienste). § 18 stimmt nicht ganz (Gutachten, K2-6). §§ 44 bis 46: § 46 enthält Ja/Nein-Regeln
  (Pfändungsverbot, Übertragung nur mit Zustimmung); „nicht modelliert“ wäre die richtige Marke.
- Rechtsprechung: Die Abfrage konnte nicht live wiederholt werden (Website nur für den Leser, Kontingent erschöpft). Die
  gespeicherten Seiten bestätigen: Norm ‚SHG Bgld 2024‘ 0 Treffer, Suchworte 1 Treffer (Ra 2023/10/0436). Die im Prüfblatt als
  offen genannten Suchen (Ruhen, Unterhaltsverfolgung) fehlen weiter.
- `python3 tools/stellen.py` meldet in diesem Arbeitsbaum Fehler „kein Text … im Zwischenspeicher“ für die neuen Module; die
  Satzabdeckung ist damit ungeprüft. Vor dem Gate die Texte holen.

## Erledigung

| Fund | Erledigung |
|---|---|
| K1.1 | `Verfahren.zustaendig`: Förderung von Pflegeleistungen führt für jede Pflegeart zur Landesregierung. |
| K1.2 | `Leistungen.kostenStufe`: Eingabe für das offene Erhöhungsverfahren, vorläufig mindestens Stufe 4. |
| K1.3 | `Verfahren.neuesRechtAufOffenesVerfahren`: Verfahrensart als Eingabe, Abs 3 und Abs 7 getrennt, sonst `none`. |
| K1.4 | `Anspruch.ausgeschlossen`: Familienangehörige zählen unabhängig von der eigenen Staatsangehörigkeit (außer österreichisch). |
| K1.5 | Hauptwohnsitz und tatsächlicher Aufenthalt sind getrennte Felder; Abs 4 ersetzt nur den Aufenthalt. |
| K1.6 | `aufschiebendeWirkung` nur für Zuerkennungsbescheide, Frage eingeschränkt. |
| K2.1 | `unterbringungZulaessig`: Bedacht nach Abs 2 nur bei Langzeitpflege, fehlende Ausschöpfung gibt `offen`. |
| K2.2 | `foerderungsvoraussetzungen`: Z 5 bis 7 als Eingaben. |
| K2.3 | `differenzFoerderungCent`: verwiesene Voraussetzungen als Wertung im Ergebnis. |
| K2.4 | `bescheidPflicht`: ohne Rechtsanspruch `none`. |
| K2.5 | `foerderungEndet`: ‚kann‘ nach Abs 8 gibt `offen`. |
| K2.6 | umbenannt in `gutachtenFuerNotwendigkeit`, § 18 Abs 1 genannt. |
| K2.7 | `kannPrivatrechtlich` verlangt den Wohnsitz. |
| K2.8 | Frage zum Auslandsaufenthalt neu gefasst. |
| K2.9 | § 3 Abs 1 als Eingabe in `bestattungUebernahmeCent`, Frage mit Burgenland und eigener Zahlungspflicht. |
| K2.10 | `ruhtStrafhaft` mit Monaten und Tagen. |
| K3.1 | Identitäten entfernt und als nicht modelliert geführt. |
| K3.2 | `sozialhausZweck`: bei Einzelpersonen offen. |
| K3.3 | `pruefTakt`: abweichender Bedarf gibt `none`. |
| K3.4, K3.5 | Befunde, Frage und Docstring auf die Sätze beschränkt. |
| K4.1 bis K4.3, K4.5, K4.7, K4.8 | Beispiel mit festen Werten, Namen und Tags berichtigt, Monate und Tage, Antrag vor Zustellung `offen`, Nenner null `none`. |
| K4.4 | Nicht modellierte Sätze des § 11 im Kopf genannt. |
| K4.6 | Unverändert: Die Förderung ist privatrechtlich; `endeAvgOderArt5` rechnet beide Rahmen und lässt die Differenz offen. |
| Prüfblatt | §§ 3 und 18 berichtigt. Eigene Suchen zu Ruhen und Unterhaltsverfolgung fehlen weiter. |

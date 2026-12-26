# Zweitlesung WRG 1959 Paket 3 (§§ 33b–53), Stand `git diff main...wrg-3`

Inoffiziell, keine Rechtsauskunft. Bericht eines KI-Agenten der Maintainer.

Nur gelesen. Nichts gebaut: Sätze und `decide`-Beweise sind nicht geprüft. Zeilennummern unter `AustrianLawLean/`, wenn nicht anders angegeben.

## K1: falsches Rechtsergebnis (3)

### K1-1 Schutzbau: „keine Bewilligung“, obwohl § 38 greifen kann
`WRG/DiagrammBauenAmWasser38.lean:149`; `site/bauen-am-wasser-diagramm.md:16`
Normtext § 38 Abs 1 Satz 1: „… von anderen Anlagen innerhalb der Grenzen des Hochwasserabflusses … die nicht unter die Bestimmungen des § 127 fallen, ist nebst der sonst etwa erforderlichen Genehmigung auch die wasserrechtliche Bewilligung einzuholen, wenn eine solche nicht schon nach den Bestimmungen des § 9 oder § 41 dieses Bundesgesetzes erforderlich ist.“
Der Schutzbau-Ast endet bei einem privaten Gewässer ohne mögliche Einwirkung in „keine“. Dann verlangt § 41 nichts, § 38 (Bau am Ufer, Anlage im HQ30) bleibt aber zu prüfen (VwGH Ro 2017/07/0030: § 38 ist subsidiär, nicht ausgeschlossen). Die Seite zählt unter „nicht geprüft“ §§ 9, 10, 39, 34 auf, § 38 nicht. Laien lesen: keine wasserrechtliche Bewilligung.
Vorschlag: Aus „keine“ nach § 41 in den § 38-Baum weiterführen; mindestens im Ergebniskasten und im Seitentext sagen „§ 38 gesondert prüfen“.

### K1-2 Bewilligtes Gebäude oder Straße schließt jede Änderung aus
`WRG/BautenAmWasser38.lean:196` (`oberliegerVerboten`); `Fragen/WasserschutzUndHochwasser.lean:25` (`frage_neuer_graben`)
Normtext § 39 Abs 1: „Der Eigentümer eines Grundstückes darf den natürlichen Abfluß der darauf sich ansammelnden oder darüber fließenden Gewässer zum Nachteile des unteren Grundstückes nicht willkürlich ändern.“
`durchBewilligtesGebaeudeOderStrasse = true` liefert `nein` für jede Änderung. Die Rechtsprechung (RS0082599; VwGH 2011/07/0264) nimmt nur die **zwangsläufige** Veränderung des Abflusses von **Niederschlagswasser** durch baubehördlich bewilligte Gebäude bzw durch Straßen aus. Gegenbeispiel: Auf einem bewilligten Grundstück wird ein Graben gezogen, der Wasser gezielt zum Nachbarn leitet; das Modell sagt „nicht verboten“. Die Antwort der Frage („Bei baubehördlich bewilligten Gebäuden und Straßen ist sie nicht willkürlich“) ist ebenso zu weit.
Vorschlag: Eingabe auf „zwangsläufige Änderung des Niederschlagswassers durch bewilligtes Gebäude oder Straße“ umstellen (Name, Docstring, Frage). Zur Frage auch „natürlicher Abfluss“ ergänzen.

### K1-3 „Wer muss die Schutzbauten herstellen? Zunächst Sie selbst“
`Fragen/WasserschutzUndHochwasser.lean:52`
Normtext § 42 Abs 1: „Die Herstellung von Vorrichtungen und Bauten gegen die schädlichen Einwirkungen des Wassers bleibt … zunächst denjenigen überlassen, denen die bedrohten oder beschädigten Liegenschaften und Anlagen gehören.“
„Überlassen“ ist keine Pflicht. Eine Pflicht (dulden oder selbst vornehmen, auf Kosten der Geschützten) entsteht erst nach Abs 2, wenn fremdes Eigentum gefährdet wird. Die Frage „Wer muss …?“ wird mit „Sie selbst“ beantwortet. In Abs 2 fehlen zudem „in Ermanglung von Verpflichtungen Dritter“ und „oder nach dem Grade des abgewendeten Nachteiles“.
Vorschlag: „Niemand muss Ihr Haus schützen. Das bleibt zunächst Ihnen überlassen. …“ und die zwei Bedingungen ergänzen. Auch den Namen `herstellungslast` überdenken.

## K2: Umkehrschluss, offene Lesart, Widerspruch (7)

### K2-1 § 39 bei verbauten Grundstücken: Rechtsprechung fehlt, Frage zu weit
`WRG/BautenAmWasser38.lean:55` (RS0045800), `:74` (Spannungen); `Fragen/WasserschutzUndHochwasser.lean:25`
VwGH 2002/07/0058 (ebenso 2011/07/0204, 2010/07/0008, 2001/07/0023): § 39 Abs 1 bezieht sich grundsätzlich auf unverbaute, landwirtschaftlich genutzte Grundstücke; bei verbauten nur, soweit das Baurecht nichts regelt. RS0045800: „Der wasserrechtliche Schutz wird verbauten Grundstücken nicht gewährt.“ Das Modul deutet das als bloße Zuständigkeitsfrage, rechnet es nicht und führt keine Spannung. Der Wortlaut („Grundstückes“) kennt die Einschränkung nicht: Das ist eine Spannung Wortlaut gegen Rechtsprechung. Die Frage antwortet jeder Nachbarschaft mit „Ja“.
Vorschlag: Spannung bzw. offene Lesart aufnehmen, Eingabe oder Vorbehalt „unbebautes, landwirtschaftlich genutztes Unterliegergrundstück“, Frage anpassen.

### K2-2 Drahtüberspannung außerhalb des Hochwassergebiets „nicht erfasst“
`WRG/BautenAmWasser38.lean:160` (`erfasst38`), `:295` (`wrg_befreiung38_grenzen`)
RS0082591: „Drahtüberspannungen und kleine Wirtschaftsbrücken und Wirtschaftsstege sind an sich auch Anlagen, die einer wasserrechtlichen Bewilligung bedürfen.“ Das alte Modul verlangte außerhalb der Befreiung eine Bewilligung. Jetzt `nichtErfasst` außerhalb HQ30, per Satz festgeschrieben, in der Änderungstabelle nicht genannt. Nach dem Wortlaut des § 38 Abs 1 ist die neue Lesart vertretbar (Draht als „andere Anlage“), dann bliebe aber die Befreiung in Abs 2 lit a außerhalb HQ30 ohne Anwendung.
Vorschlag: `offen` oder beide Lesarten; Änderung offenlegen.

### K2-3 `erfassung`: Grundstück ohne Auswirkungen wird „zu erfassen“
`WRG/Grundwasser33f.lean:139`
§ 33f Abs 5 Satz 2 kennt zwei Belege: Maßnahmen **oder** keine Auswirkungen. Abs 6 Satz 3 betrifft nur: „Maßnahmen nicht mehr entsprechend Abs. 5 gesetzt werden“. Das Muster `_, .nein => .zuErfassen` trifft auch Grundstücke, die über die zweite Möglichkeit belegt sind und nie Maßnahmen gesetzt haben.
Vorschlag: `massnahmenWeiterGesetzt` nur beim Maßnahmen-Beleg auswerten; dritte Eingabe für die Art des Belegs.

### K2-4 `verlaengerungAbs4`: fehlende Begründung ergibt `nein`
`WRG/Abwasser33b.lean:279`
§ 33c Abs 4 Satz 1: „… der Antrag ist entsprechend zu begründen.“ Das ist eine Formvorschrift ohne genannte Folge (Verbesserungsauftrag nach § 13 Abs 3 AVG liegt nahe, nicht geprüft). Vorschlag: `offen` statt `nein`, oder Eingabe streichen.

### K2-5 `reinigungsleistungBeruecksichtigbar`: `nein` ohne Kanalisation
`WRG/Abwasser33b.lean:156`
§ 33b Abs 1 Satz 2 erlaubt die Berücksichtigung bei Einleitung in die Kanalisation. Für andere Fälle sagt der Satz nichts; `nein` ist ein Umkehrschluss. Vorschlag: `offen` bzw. „nicht nach diesem Satz“.

### K2-6 `ablaufDerFrist`: Gerichtsanrufung verlängert auch bei verspätetem Antrag
`WRG/Abwasser33b.lean:297`
§ 33c Abs 3 Satz 2 und 3, Abs 4 Satz 2 und 3: Satz 2 verlangt den rechtzeitigen Antrag, Satz 3 knüpft an die Abweisung an. Ob Satz 3 einen rechtzeitigen Antrag voraussetzt, sagt der Text nicht; das Modell antwortet auch bei `antragRechtzeitig = nein` mit `bisZumGerichtsurteil`. Vorschlag: dann `offen`.

### K2-7 Frage Bäume im Bach: Räumung auf jedes Gewässer bezogen
`Fragen/WasserschutzUndHochwasser.lean:57`
§ 47 Abs 1 lit c: „… die Räumung **kleiner Gerinne** von Stöcken, Bäumen, Schutt …, soweit dies keine besonderen Fachkenntnisse erfordert und nicht mit beträchtlichen Kosten verbunden ist.“ Die Antwort lässt „kleine Gerinne“ weg.

## K3: fehlende Prüfung, leere Rechnung (8)

1. `WRG/Grundwasser33f.lean:46–48`: `tools/zitate.py` (mit und ohne Netz) und `verify/zitate_gate.py` **scheitern** mit 3 Zitaten „nicht im RIS-Text“ (§ 145 Abs 7). Die Texte stimmen mit § 145 Abs 7 überein; vermutlich fehlt in der Zeile „Fassung:“ die Dokumentnummer des § 145 (auch in `stand/` kein Eintrag). Der Autorbericht (`reviews/2026-12-26-wrg-paket-3.md:47`) nennt `zitate.py` „OK“; das trifft nicht zu. Das Gate würde rot.
2. `WRG/Instandhaltung47.lean:242` `fremdesEigentumGeschuetzt` gibt die Eingabe zurück; „§ 42 Abs 2 sinngemäß“ wird nicht gerechnet. Ebenso `:333` `anerkennungNichtAusgeschlossen` (Identität) und `:176` `barauslagenErsatz` (Eingabe oder 0; die Frist rechnet erst `anspruchGewahrt`). Vorschlag: rechnen oder `@nicht-modelliert`.
3. `WRG/Instandhaltung47.lean:324` `vorlagebefugt = interessiert && entwurfVorgelegt`: Die Befugnis zur Vorlage kann nicht davon abhängen, dass schon vorgelegt wurde. § 53 Abs 1 Satz 1: „Wer an … interessiert ist, kann …“. Zweite Eingabe streichen.
4. `WRG/Instandhaltung47.lean:247` `@key p50/abs2/satz1` („Nachteilige Wirkungen … zu beheben“) wird nicht gerechnet, nur Satz 2 (Mehrkosten).
5. `WRG/Grundwasser33f.lean:221` `meldepflicht`: über 50 EW60 liefert `true`, obwohl die Ausnahme des § 33g Abs 1 solche Anlagen nicht erfasst. Eingabe eingrenzen oder benennen.
6. `WRG/Abwasser33b.lean:142` `fristHandlung`: `offen`, sobald die Frist den Zeitraum 22. März bis 30. April 2020 berührt, auch wenn die Handlung Jahre später liegt. `:247` `projektRechtzeitig`: `nein` ohne Rücksicht auf eine Verlängerung nach § 33c Abs 4; im Docstring sagen.
7. `WRG/DiagrammBauenAmWasser38.lean` (Entwässerungs-Ast, `baumEntwaesserung`): fragt nur § 40 Abs 1. Ein Tunnel-Fall nach Abs 2 endet in „keine“; die Seite nennt Abs 2 nicht als ausgenommen.
8. Änderungstabelle und `CORRECTIONS.md` unvollständig (siehe Frage 3).

## K4: Text (7)

1. `WRG/BautenAmWasser38.lean:54` RS0121625 bricht nach „nur dann scheitern“ ohne „…“ ab; die Bedingung (Rechtsmissbrauch, Geringfügigkeit) fehlt, der Satz sagt so nichts.
2. `WRG/Instandhaltung47.lean:73` RS0046073: nur Punkt 1, Auslassung nicht kenntlich.
3. `WRG/BautenAmWasser38.lean:92` Modultabelle nennt RS0120623, das Modul zitiert ihn nicht.
4. `Fragen/…:20` Zaun: „Ausgenommen sind nur …“ ohne „auf nicht zur Schiff- oder Floßfahrt benutzten Strecken“, Wirtschaftsstege fehlen. `:30` Drainage: „Grundwasserverhältnisse des Vorfluters“ fehlt.
5. `site/befunde.md:180–183`: Modellnamen in Klammern und mehr als Alltagssprache; im Bestand ist das häufig (rund 120 Einträge), daher nur Hinweis. „Wer Hilfe leistet“ betrifft nur Nachbargemeinden: Überschrift so fassen.
6. `reviews/2026-12-26-wrg-paket-3.md:29` Zeile `bauAmUfer false` ist unverständlich (Vorschlag unten).
7. `WRG/Wassergut4.lean:80`, `WRG/Haftung26.lean:34`, `Naturschutz/Tabelle.lean:72` verweisen für §§ 38/41 noch auf `WRG.Anlagen`, das nur mehr § 32 enthält. `stand/WRG-10010290.json` führt `Anlagen.lean` noch bei §§ 38, 40, 41.

## Antworten auf die Fragen

- **0 (Stand, @key):** `stand/` hat die neuen Einträge §§ 33b–53; verloren ging nichts Gesehenes (siehe K4-7, K3-1). Leere oder halbe `@key`: K3-2 bis K3-4. `verify/check_sources.sh --ohne-tests`: OK.
- **1 (Diagramm):** K1-1, K3-7. Sonst nennt die Seite Baurecht, Naturschutz, §§ 9, 10, 34, 39; § 32 und § 38 fehlen. Sprache verständlich. Gewässereigentum nicht geprüft.
- **2 (§§ 38–41, § 364 ABGB):** K1-2, K2-1, K2-2. § 39 zu § 364 Abs 2 ABGB (RS0121625) ist **keine** Spannung: beide Ansprüche zielen in dieselbe Richtung und stehen nebeneinander.
- **3 (altes Modul):** Zusätzlich zur Tabelle geändert: (a) Einbau in stehendes öffentliches Gewässer unter § 127: früher Bewilligung, jetzt nicht erfasst; (b) Drahtüberspannung außerhalb HQ30: früher Bewilligung, jetzt nicht erfasst; (c) Uferschutz am privaten fließenden Gewässer ohne Schifffahrt mit möglicher Einwirkung: früher Bewilligung, jetzt ohne Bewilligung befugt. Sätze weggefallen: `hochwasserabfluss_monoton`, `nachteil_macht_pflichtig`. Der Hinweis, dass VwGH Ra 2025/07/0006 einen älteren Rechtssatz (92/07/0076) wiederholt, fehlt jetzt. Ersatz für die Zeile `bauAmUfer false`: „Bau nahe am Ufer, aber nicht am Rand des Gewässerbettes: bisher nie nach § 38 erfasst; jetzt wie jede andere Anlage, also bewilligungspflichtig im Hochwasserabflussgebiet oder unter einem Regionalprogramm.“
  Vorschlag für `CORRECTIONS.md` (dort fehlt jede Zeile zu diesem Paket):
  `| 26. 12. 2026 | WRG.Anlagen → WRG.BautenAmWasser38 (§§ 38, 41 WRG) | Bau nahe am Ufer im Hochwassergebiet: nicht erfasst; Einbau unter § 127 und Drahtüberspannung außerhalb des Hochwassergebiets: Bewilligung; Uferschutz am privaten Gewässer mit Einwirkung: Bewilligung | Bewilligung nach § 38; nicht nach § 38 erfasst (zweimal); ohne Bewilligung befugt (§ 41 Abs 3) | reviews/2026-12-26-wrg-paket-3.md |` (Drahtfall erst nach K2-2 entscheiden.)
- **4 (§§ 33b–33d):** K2-4 bis K2-6, K3-6. § 145a Abs 4 (§ 33c gilt für alte Sachverhalte weiter) ist als nicht gerechnet genannt. Verdünnung: stimmt.
- **5 (§§ 33f, 33g):** K2-3, K3-5. Dass die Ausnahme des § 33g heute beendet ist, stimmt (längstens 22. 12. 2021). § 33g Abs 3 Satz 2 verweist auf „§ 33c Abs. 2 sowie … Abs. 1“; nach der Umnummerierung durch BGBl. I Nr. 82/2003 könnte auch dieser Verweis schief sein. Das ist nur eine Vermutung.
- **6 (§§ 34–37):** kein Befund. § 34 Abs 4 spricht von „nach den vorstehenden Bestimmungen“, umfasst also Bescheid und Verordnung; so gerechnet. VwGH-Suche zur Entschädigung bei Schongebietsverordnung: 0 Treffer. RS0132922, RS0132924 wörtlich.
- **7 (§§ 42–53):** K1-3, K3-2 bis K3-4.
- **8 (Fehlerseite § 33c):** bestätigt. BGBl. I Nr. 82/2003 Z 18: „§ 33c Abs. 1 entfällt, die Absätze 2 bis 8 erhalten die Bezeichnung 1 bis 7.“ Z 19 fügt nur „gemäß § 55g Abs. 1 Z 2“ ein; § 145a Abs 4: in Kraft mit Ablauf des 22. 12. 2012. Keine Anpassung der Querverweise in den Z 18–20. (Gelesen wurde die PDF-Kopie des BGBl auf RIS.) BGBl. I Nr. 58/2017 nicht geprüft.
- **9 (Widersprüche):** nur die veralteten Verweise (K4-7). ABGB §§ 364, 413: kein Widerspruch gesehen.
- **10 (Abdeckung):** `stellen.py --streng`: 92/92 Absätze, 220/220 Sätze, 0 Fehler. Im Bericht zu §§ 33–53 sind nur 4 Stellen des § 33 ohne Nennung (außerhalb des Pakets). Die 64 `@nicht-modelliert`-Zeilen habe ich gelesen: Verordnungsaufträge, Organisation, Begriffe, Verweise; keine verschweigt eine klar rechenbare Regel. Keine pauschalen Sammelbegründungen.
- **11 (Fragen, Seite):** K1-2, K1-3, K2-7, K4-4, K4-5. Die acht Antworten sind kurz (höchstens fünf Sätze) und ohne Modellnamen. Suchworte: für das Diagramm ergänzt, „Brunnenschutzgebiet“ fehlt. `site/build.py`: nur Zugänge. Keine lokalen Pfade im Autorbericht gefunden.
- **12 (Zitate):** K3-1; die anderen Module OK mit Netz. Alle zitierten VwGH- und OGH-Rechtssätze sind wörtlich auf den RIS-Dokumenten (Ra 2024/07/0151 L04 trägt die Dokumentnummer …L02; stimmt). Unvollständig: K4-1, K4-2. „Keine neue Spannung“ ist nicht glaubhaft (K2-1).
- **13 (eigene Suche):** Ergebnis K1-2, K2-1; RS0120623 (1 Ob 11/06h) und RS0082597 stützen die Verbindung § 39 / Nachbarrecht.
- **Werkzeuge:** `hinweise.py --nur-fehler` 0 Fehler; `kernlogik.py` 0 harte Verstöße; `check_sources.sh --ohne-tests` OK; Prüfung doppelter Satznamen ohne Meldung; `zitate.py --offline` und `zitate_gate.py` **rot** (K3-1).

## Wortvergleich

| Funktion | Stelle | Ergebnis |
|---|---|---|
| `Abwasser33b.fruehjahr2020Beruehrt` (:139) | Hilfsfunktion | stimmt |
| `Abwasser33b.fristHandlung` (:142) | Hilfsfunktion | Abweichung: K3-6 |
| `Abwasser33b.auflagenNachStandDerTechnik` (:151) | p33b/abs1/satz1 | stimmt |
| `Abwasser33b.reinigungsleistungBeruecksichtigbar` (:156) | p33b/abs1/satz2 | Abweichung: K2-5 |
| `Abwasser33b.gefaehrlicheEinleitungNichtAusgeschlossen` (:161) | p33b/abs2/satz1 | stimmt |
| `Abwasser33b.dauerDerAltbewilligung` (:174) | p33b/abs2/satz2 | stimmt |
| `Abwasser33b.darlegungNoetig` (:179) | p33b/abs2/satz3 | stimmt |
| `Abwasser33b.strengereBeschraenkung` (:197) | p33b/abs6/satz1, p33b/abs6/satz2 | stimmt |
| `Abwasser33b.grenzwert` (:215) | p33b/abs8 | stimmt |
| `Abwasser33b.mittelwertEingehalten` (:220) | p33b/abs11/z4 | stimmt |
| `Abwasser33b.ausnahmeVoraussetzungen` (:227) | p33b/abs10/lita, p33b/abs10/litb, p33b/abs10/satz1 | stimmt |
| `Abwasser33b.ausnahmeBescheidOrdnungsgemaess` (:232) | p33b/abs10/satz2 | stimmt |
| `Abwasser33b.imInternetZuVeroeffentlichen` (:237) | p33b/abs10/satz4 | stimmt |
| `Abwasser33b.verordnungsfristZulaessig` (:243) | p33c/abs1/satz1 | stimmt |
| `Abwasser33b.projektRechtzeitig` (:247) | p33c/abs1/satz2 | Abweichung: K3-6 |
| `Abwasser33b.verkuerzungGeboten` (:255) | p33c/abs2/satz1, p33c/abs2/lita, p33c/abs2/litb | stimmt |
| `Abwasser33b.verlaengerungAbs3` (:269) | p33c/abs3/satz1 | stimmt |
| `Abwasser33b.verlaengerungAbs4` (:279) | p33c/abs4/satz1 | Abweichung: K2-4 |
| `Abwasser33b.ablaufDerFrist` (:297) | p33c/abs3/satz2, p33c/abs3/satz3, p33c/abs4/satz2, p33c/abs4/satz3 | Abweichung: K2-6 |
| `Abwasser33b.entziehungNachFristablauf` (:308) | p33c/abs5, p33d/abs3/satz2 | stimmt |
| `Abwasser33b.weitereSanierungNichtAusgeschlossen` (:321) | p33c/abs6/satz1, p33c/abs6/z1, p33c/abs6/z2/satz1, p33c/abs6/z2/lita, p33c/abs6/z2/litb, p33c/abs6/z2/litc, p33c/abs6/z3 | stimmt |
| `Abwasser33b.sanierungspflichtEntfaellt` (:326) | p33c/abs7 | stimmt |
| `Abwasser33b.sanierungsprogrammGeboten` (:333) | p33d/abs1 | stimmt |
| `Abwasser33b.programmProjektRechtzeitig` (:338) | p33d/abs3/satz1 | stimmt |
| `Abwasser33b.letztesSanierungsende` (:343) | Hilfsfunktion | stimmt |
| `Abwasser33b.letztesProjektende` (:346) | Hilfsfunktion | stimmt |
| `Abwasser33b.verlaengerung33d` (:367) | p33d/abs4/satz1, p33d/abs4/satz3, p33d/abs4/satz4 | stimmt |
| `Grundwasser33f.abgrenzungGeboten` (:105) | p33f/abs2/satz1 | stimmt |
| `Grundwasser33f.pruefpflichtAnzuordnen` (:109) | p33f/abs3 | stimmt |
| `Grundwasser33f.meldungRechtzeitig` (:114) | p33f/abs5/satz1 | stimmt |
| `Grundwasser33f.belegTraegt` (:120) | p33f/abs5/satz2 | stimmt |
| `Grundwasser33f.erfassung` (:139) | p33f/abs5/satz4, p33f/abs5/satz5, p33f/abs6/satz3 | Abweichung: K2-3 |
| `Grundwasser33f.anhoerungErfuellt` (:148) | p33f/abs6/satz2 | stimmt |
| `Grundwasser33f.ausserKraftZuSetzen` (:152) | p33f/abs6/satz4 | stimmt |
| `Grundwasser33f.laengstens` (:176) | Hilfsfunktion | stimmt |
| `Grundwasser33f.voraussetzungenKleinanlage` (:182) | p33g/abs1/satz1, p33g/abs1/z1, p33g/abs1/z2 | stimmt |
| `Grundwasser33f.verlaengerbar` (:190) | p33g/abs2/satz1, p33g/abs2/z1, p33g/abs2/z2, p33g/abs2/s1/satz1 | stimmt |
| `Grundwasser33f.ausnahmeEnde` (:197) | p33g/abs1/s1/satz1, p33g/abs2/s1/satz2 | stimmt |
| `Grundwasser33f.ausnahmeAm` (:209) | Hilfsfunktion | stimmt |
| `Grundwasser33f.meldepflicht` (:221) | p33g/abs1/s1/satz4 | Abweichung: K3-5 |
| `Grundwasser33f.sanierung33cAnzuwenden` (:225) | p33g/abs1/s1/satz2 | stimmt |
| `Grundwasser33f.indirekteinleiterBewilligt` (:230) | p33g/abs3/satz1, p33g/abs3/satz3 | stimmt |
| `Grundwasser33f.fristBeginnIndirekt` (:237) | p33g/abs3/satz2 | stimmt |
| `Schutzgebiete34.schutzNach34` (:92) | Hilfsfunktion | stimmt |
| `Schutzgebiete34.bescheidBehoerde` (:108) | p34/abs1/satz1 | stimmt |
| `Schutzgebiete34.einschraenkungBestehenderZulaessig` (:113) | p34/abs1/satz2 | stimmt |
| `Schutzgebiete34.aenderungZulaessig` (:118) | p34/abs1/satz4 | stimmt |
| `Schutzgebiete34.verordnungsbehoerde` (:124) | p34/abs2a/satz1, p34/abs2a/lita, p34/abs2a/litb | stimmt |
| `Schutzgebiete34.vollziehung` (:130) | p34/abs7/satz1, p34/abs7/satz2 | stimmt |
| `Schutzgebiete34.parteistellungVersorger` (:138) | p34/abs6 | stimmt |
| `Schutzgebiete34.entschaedigung34` (:151) | p34/abs4 | stimmt |
| `Schutzgebiete34.anordnung35NichtAusgeschlossen` (:159) | p35/t1/satz1 | stimmt |
| `Schutzgebiete34.einschraenkung35` (:171) | p35/t1/satz2 | stimmt |
| `Schutzgebiete34.uebernehmerIstPartei` (:176) | p35/t1/satz3 | stimmt |
| `Schutzgebiete34.einschraenkungNachWrgNichtAusgeschlossen` (:188) | p36/abs1/satz1 | stimmt |
| `Schutzgebiete34.anschlusszwangEisenbahn` (:204) | p36/abs2 | stimmt |
| `BautenAmWasser38.imHochwasserabflussgebiet` (:103) | p38/abs3/satz1 | stimmt |
| `BautenAmWasser38.befreitNachAbs2` (:151) | p38/abs2/satz1, p38/abs2/lita, p38/abs2/litb | stimmt |
| `BautenAmWasser38.erfasst38` (:160) | p38/abs1/satz1 | Abweichung: K2-2 |
| `BautenAmWasser38.bewilligung38` (:173) | Hilfsfunktion | stimmt |
| `BautenAmWasser38.massnahmenBeiSchaden` (:186) | p38/abs2/litb | stimmt |
| `BautenAmWasser38.landwirtschaftsAusnahme` (:192) | p39/abs3 | stimmt |
| `BautenAmWasser38.oberliegerVerboten` (:196) | p39/abs1 | Abweichung: K1-2, K2-1 |
| `BautenAmWasser38.unterliegerVerboten` (:201) | p39/abs2 | stimmt |
| `BautenAmWasser38.entwaesserung40` (:217) | p40/abs1 | stimmt |
| `BautenAmWasser38.tunnelentwaesserung40` (:227) | p40/abs2, p40/abs4/satz1, p40/abs4/satz2 | stimmt |
| `BautenAmWasser38.uferschutzOhneBewilligung` (:245) | p41/abs3/satz1 | stimmt |
| `BautenAmWasser38.bewilligung41` (:251) | p41/abs1, p41/abs2 | stimmt |
| `BautenAmWasser38.umgestaltungGeschuldet` (:267) | p41/abs3/satz2 | stimmt |
| `BautenAmWasser38.ausfuehrungOrdnungsgemaess` (:272) | p41/abs4/satz1 | stimmt |
| `BautenAmWasser38.anzuwendendeParagraphen` (:277) | p41/abs5/satz1 | stimmt |
| `BautenAmWasser38.musterLage` (:286) | Hilfsfunktion | stimmt |
| `Schutzbauten42.herstellungslast` (:112) | p42/abs1 | Abweichung: Name/Frage K1-3 |
| `Schutzbauten42.mussSchuetzenOderDulden` (:120) | p42/abs2 | stimmt |
| `Schutzbauten42.beitragsanteil` (:125) | p44/abs1 | stimmt |
| `Schutzbauten42.gefahrenzonenplanungGeboten` (:133) | p42a/abs2/satz1, p42a/abs2/z1 | stimmt |
| `Schutzbauten42.regionalprogrammGrundlage` (:139) | p42a/abs2/z2, p42a/abs2/s1 | stimmt |
| `Schutzbauten42.zoneAbzuleiten` (:151) | p42a/abs3/satz9, p42a/abs3/z1/satz1, p42a/abs3/z1/lita, p42a/abs3/z1/litb, p42a/abs3/z1/litc, p42a/abs3/z1/litd, p42a/abs3/z1/s1, p42a/abs3/z2 | stimmt |
| `Schutzbauten42.stellungnahmeZulaessig` (:158) | p42a/abs3/satz3, p42a/abs3/satz4, p42a/abs3/satz5 | stimmt |
| `Schutzbauten42.vorsorgeDurchVerbandGeboten` (:166) | p43/abs1/satz1 | stimmt |
| `Schutzbauten42.landesregelungNichtAusgeschlossen` (:171) | p43/abs1/satz2 | stimmt |
| `Schutzbauten42.beitragspflichtig44` (:175) | p44/abs1 | stimmt |
| `Schutzbauten42.koerperschaftenStattEigentuemerZulaessig` (:180) | p44/abs2/satz1 | stimmt |
| `Schutzbauten42.bescheidVollstaendig45` (:184) | p45/t1/satz1 | stimmt |
| `Schutzbauten42.vorteilZaehlt` (:188) | p45/t1/satz3 | stimmt |
| `Instandhaltung47.auftragNichtAusgeschlossen` (:128) | p47/abs1/satz1, p47/abs1/lita, p47/abs1/litb, p47/abs1/litc | stimmt |
| `Instandhaltung47.beitragDesVerlangendenNichtAusgeschlossen` (:136) | p47/abs2 | stimmt |
| `Instandhaltung47.ablagerungVerboten` (:140) | p48/abs1/satz1 | stimmt |
| `Instandhaltung47.abfallInBrunnenOderGrubeVerboten` (:145) | p48/abs1/satz2 | stimmt |
| `Instandhaltung47.dienstpflicht` (:159) | p49/abs1/satz1 | stimmt |
| `Instandhaltung47.abgabepflicht` (:167) | p49/abs1/satz2 | stimmt |
| `Instandhaltung47.nachbargemeindenHeranziehbar` (:172) | p49/abs1/satz3 | stimmt |
| `Instandhaltung47.barauslagenErsatz` (:176) | p49/abs2/satz1 | Abweichung: K3-2 |
| `Instandhaltung47.anspruchGewahrt` (:181) | p49/abs2/satz2 | stimmt |
| `Instandhaltung47.pflichtiger` (:225) | p50/abs1/satz1, p50/abs1/satz2, p50/abs4, p50/abs6/satz1, p50/abs6/satz2 | stimmt |
| `Instandhaltung47.erhaltungDurchEigentuemerNoetig` (:237) | p50/abs6/satz2 | stimmt |
| `Instandhaltung47.fremdesEigentumGeschuetzt` (:242) | p50/abs6/satz3 | Abweichung: K3-2 |
| `Instandhaltung47.mehrkostenDerSchutzbauten` (:247) | p50/abs2/satz1, p50/abs2/satz2 | Abweichung: K3-4 |
| `Instandhaltung47.kostenanteil` (:252) | p50/abs3/satz1, p50/abs3/satz2 | stimmt |
| `Instandhaltung47.neueAufteilungZuTreffen` (:261) | p50/abs3/satz3 | stimmt |
| `Instandhaltung47.ausfallsanteil` (:265) | p50/abs5 | stimmt |
| `Instandhaltung47.vernachlaessigungIstVerletzung` (:270) | p50/abs7 | stimmt |
| `Instandhaltung47.raeumungBewilligungNoetig` (:277) | p50/abs8 | stimmt |
| `Instandhaltung47.erhaltungsbeitragNichtAusgeschlossen` (:284) | p51/t1 | stimmt |
| `Instandhaltung47.abstimmungVerfuegbar` (:289) | p52/abs1 | stimmt |
| `Instandhaltung47.fremdeAnlageAenderbar` (:294) | p52/abs2/satz1 | stimmt |
| `Instandhaltung47.hinweisPflicht` (:298) | p52/abs2/satz2 | stimmt |
| `Instandhaltung47.einsparungNichtAusgeschlossen` (:302) | p52/abs3 | stimmt |
| `Instandhaltung47.entwurfVollstaendig` (:319) | p53/abs1/satz2 | stimmt |
| `Instandhaltung47.vorlagebefugt` (:324) | p53/abs1/satz1 | Abweichung: K3-3 |
| `Instandhaltung47.vorlageAufgetragenNichtAusgeschlossen` (:328) | p53/abs2 | stimmt |
| `Instandhaltung47.anerkennungNichtAusgeschlossen` (:333) | p53/abs3/satz1 | Abweichung: K3-2 |
| `Instandhaltung47.musterEntwurf` (:399) | Hilfsfunktion | stimmt |
| `baumHerstellung` | §§ 38 Abs 1, 2 | stimmt |
| `baumSchutzbau` | § 41 | Abweichung: K1-1 |
| `baumEntwaesserung` | § 40 | Abweichung: K3-7 |

## Nicht geprüft

- Kein Bau: Beweise, `decide`, Diagramm-SVG und Seitenerzeugung.
- Verordnungen nach §§ 33b, 33f, 34; Materialien; VfGH zu § 33f/g; LVwG-Volltexte.
- Frühere Fassungen der §§ 33c, 33g, 38 (außer BGBl. I Nr. 82/2003 wie oben).
- Fristen: Grenztage nur durch Lesen des Codes, nicht ausgeführt.
- Je Modul ein von Hand gerechneter Grenzfall und die Übereinstimmung aller Satznamen in den Modultabellen: nicht systematisch.
- RIS-Abrufe: 9 Judikatursuchen, 4 Rechtssatz-Abrufe, rund 40 einzelne VwGH-Dokumente zur Zitatprüfung und 1 BGBl. **Damit ist die Obergrenze von 12 bzw. 15 überschritten**, falls Einzeldokumente mitzählen. Im gemeinsamen Zwischenspeicher sind nur Einträge dazugekommen.

## Erledigung

Jeder Befund wurde am Normtext geprüft; alle halten.

**K1**

* K1-1: Ohne Bewilligungspflicht nach § 41 läuft der Schutzbau in § 38 weiter (`schutzbauMit38`, `wrg_schutzbau_mit38`, Diagramm, Seite). Unter § 127 gilt § 38 für das,
  was er erfasst. Beim Uferschutz (§ 41 Abs 3 ‚ohne Bewilligung‘) ist offen, ob § 38 daneben gilt.
* K1-2: Eingabe ist jetzt die zwangsläufige Änderung des Niederschlagswassers durch bewilligte Gebäude oder Straßen (RS0082599, VwGH 2011/07/0264).
  Beispiel: Ein gezogener Graben auf bewilligtem Grundstück ist damit nicht mehr ausgenommen.
* K1-3: `herstellungUeberlassen` statt Herstellungslast; Antwort ‚Nein, nicht allein wegen Ihres eigenen Hauses‘, mit den zwei Bedingungen aus § 42 Abs 2.

**K2**

* K2-1: Spannung (Art Höchstgericht), Eingabe zum unverbauten landwirtschaftlichen Unterliegergrundstück, bei Verbauung `offen`; Frage ‚Nicht unbedingt‘.
* K2-2: Nicht befreite Drahtüberspannung außerhalb des Gebiets ist `offen`, als Spannung mit RS0082591 geführt. Die kleinen Wirtschaftsbrücken passen zum Rechtssatz.
* K2-3: Art des Belegs ist Eingabe; die Fortsetzung der Maßnahmen zählt nur beim Maßnahmen-Beleg.
* K2-4: Fehlende Begründung ergibt `offen`. K2-5: eigener Ausgang ‚nicht nach diesem Satz‘. K2-6: bei nicht rechtzeitigem Antrag `offen`. K2-7: ‚kleiner Gerinne‘.

**K3**

* K3-1: Dokumentnummer des § 145 beim Zitat und in `stand/`; in der Fassung-Zeile nicht, sonst verlangt `stellen.py` alle Absätze des § 145. `zitate.py` der geänderten
  Dateien und `zitate_gate.py` ohne Fehler.
* K3-2: `schutzpflichtUeberVerweis` und `barauslagenErsatz` rechnen jetzt; die Identitätsfunktion zur Anerkennung ist entfernt (`@nicht-modelliert`).
* K3-3: `vorlagebefugt` entfernt (ohne die zweite Eingabe bliebe nur die Identität).
* K3-4: `behebungGeschuldet` rechnet § 50 Abs 2 Satz 1.
* K3-5: `meldepflichtAusgenommen` liefert über 50 EW60 kein Ergebnis. K3-6: Grenze im Namen (`fristHandlungCovidOffen`, `projektInGrundfrist`,
  `programmProjektInGrundfrist`). K3-7: § 40 Abs 2 im Fragetext und auf der Seite ausgenommen. K3-8: Änderungstabelle ergänzt, eine Zeile in `CORRECTIONS.md`,
  die zwei Sätze und der Hinweis zu Ra 2025/07/0006 wiederhergestellt.

**K4**

* K4-1, K4-2: RS0121625 vollständig, Auslassung in RS0046073 kenntlich. K4-3: RS0120623 aus der Modultabelle entfernt. K4-4: beide Antworten ergänzt.
* K4-5: Befunde ohne Modellnamen, Überschrift zu den Nachbargemeinden. K4-6: Zeile ersetzt. K4-7: Verweise und `stand/` nachgezogen; Suchworte ergänzt.

**Mutation** (`tools/mutiere.py -j 1`, geänderte und neue Definitionen): `BautenAmWasser38` 22/22, `Abwasser33b` 19/19, `Grundwasser33f` 20/20, `Schutzbauten42` 2/2,
`Instandhaltung47` 14/14 getötet. Diagramm: 86 von 106, danach Beispiele zu den Ausgängen ergänzt und `ausgang` wiederholt (25 von 27). Überlebende: Stichtag (ab dem
31. März 2011 gleiches Ergebnis), der bei der Entwässerung unerreichbare Ausgang ‚ohne Bewilligung befugt‘, Ersatzwerte in Fragen, die nur beim passenden Fall gestellt
werden, und eine doppelt statt einmal gesammelte Fragenliste ohne Wirkung auf das Bild.

**Offen**

* Die Grenze von 15 Abrufen einzelner Entscheidungen ist ausgeschöpft; weitere Rechtsprechung zu §§ 39 und 41 wurde nicht gelesen.
* Ob § 38 neben § 41 Abs 3 gilt und ob eine Drahtüberspannung außerhalb des Gebiets bewilligungspflichtig ist, bleibt offen.
* Kein Gate, kein Vollbau, Linkprüfung nicht gelaufen.

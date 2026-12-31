# Review Thema R: Grundstückskauf mit Genehmigung (neun Länder), Wildschaden

Branch `baum-r` gegen `origin/main`. Inoffiziell, keine Rechtsauskunft. Stand der Normtexte: 30. Dezember 2026
(Vergleich mit 1. Jänner 2027 siehe unten). Nichts geändert, nichts gebaut.

Klassen: **K1** falsches Rechtsergebnis, **K2** unehrlich (Umkehrschluss, Widerspruch), **K3** fehlende Prüfung, **K4** Text.
**Zählung: K1 35, K2 8, K3 14, K4 6** (Lean-Befunde L1–L6 eingerechnet; Liste am Ende). Alle Dateien unter `site/`; `dot/x.dot:7` = Zeile 7.

## A. Quer durch die Länder

**Q1 (K1) „Partner“ statt „eingetragene Partner“.** In mehreren Kästen steht nur „Partner“. Die Ausnahmen gelten
(außer Burgenland, Steiermark, teils Oberösterreich) nur für Ehegatten und **eingetragene** Partner. Wer mit dem
Lebensgefährten kauft, liest eine Freistellung. Stellen: `dot/grund-noe-lf.dot:7`, `grund-noe-person.dot:7,8`,
`grund-wien-person.dot:7`, `grund-ktn-*`, `grund-sbg-*`, `grund-vbg-person.dot:7`, `grund-vbg-erben.dot:6`,
`grund-vbg-lf.dot:7`. Vorschlag: überall „eingetragene Partner“. Umgekehrt in der Steiermark: „Lebensgefährten“
(`grund-stmk-lf.dot:8`, `-person.dot:7`, `-erben.dot:6`) ohne die Bedingung des § 4a Z 4 („durch mindestens drei
Jahre hindurch … Haushaltsgemeinschaft“): „Lebensgefährten (3 Jahre)“.

**Q2 (K1) „Miteigentum“ als bloßes Stichwort.** Die Gesetze befreien nur den Erwerb **durch** einen Miteigentümer
bei Aufhebung oder Quotenänderung (Ktn § 8 Abs 2 lit g: „durch Miteigentümer im Zuge der Aufhebung der
Gemeinschaft nach § 830 ABGB oder zur Veränderung der Miteigentumsquoten bei aufrecht bleibender
Miteigentümerschaft“). Wer einen Anteil neu kauft, liest „Ausnahme“. Stellen: Bgld (`grund-bgl-lf.dot:7`, `-bau.dot:8`;
dort § 5 Abs 1 Z 8 „durch eine Miteigentümerin oder einen Miteigentümer“), Ktn, Stmk, Tirol. Vorschlag: „Sie sind schon
Miteigentümer und teilen auf oder ändern die Anteile“.

**Q3 (K1) „Scheidung“ ohne „Aufteilung zwischen den früheren Ehegatten“.** NÖ § 5 Abs 1 Z 6: „innerhalb von zwei Jahren
nach rechtskräftiger Scheidung … **zwischen den seinerzeitigen Ehegatten zur Aufteilung** …“. `grund-noe-lf.dot:7` und
`grund-noe-person.dot:7` fragen „oder binnen 2 Jahren nach Scheidung?“: jede geschiedene Person, die binnen zwei
Jahren irgendetwas kauft, bekommt „keine Genehmigung“. Ebenso Bgld (§ 5 Abs 1 Z 2), Sbg `grund-sbg-person.dot:7`
(§ 24 Abs 2 Z 3), Vbg `-lf.dot:7`, `-person.dot:7` (§ 9 Abs 1 lit b), Tirol-Bau (`grund-tir-bau.dot:8` sagt richtig
„Scheidungsaufteilung“, so überall).

**Q4 (K3) „weiß nicht“ nur im ersten Bild.** Die folgenden Bilder (Person, Land, Bauland, Ausnahmen) kennen nur
ja/nein; der Bericht des Autors sagt „in jedem Bild“, das trifft nicht zu (auch `dot/wildschaden-ausnahmen.dot`).
Die Seiten sagen Unsicheren nur in der Fußzeile etwas. Vorschlag: je Seite ein Satz „Im Zweifel bei einer Ausnahme:
nein wählen (dann Antrag/Anzeige) und binnen der Frist bei der Behörde fragen“, oder „weiß nicht“-Kanten.

**Q5 (K3) Ausländische Gesellschaften, Vereine, Stiftungen** fragt nur Wien. Alle anderen Gesetze zählen sie dazu
(z. B. Sbg § 21 Abs 1 Z 3 „überwiegend im Eigentum von Ausländern“, Tirol § 2 Abs 7 „mindestens zur Hälfte“). Ein Satz
in Frage oder Seitentext.

## B. Länder

### Burgenland
- **B1 (K1)** `grund-bgl-bau.dot:8` „… oder sprechen Interessen dafür?“: § 10 Abs 1 Z 4 „wenn soziale, volkswirtschaftliche
  oder kulturelle Interessen dafür sprechen“ ist eine Wertung der Behörde (Negativbestätigung nur bei Offenkundigkeit,
  § 5 Abs 2 sinngemäß). Wer meint, gute Gründe zu haben, landet bei „Keine Erklärung nötig“. Vorschlag: aus der Frage
  nehmen, in den Kasten „Erklärung“: „Sprechen öffentliche Interessen dafür, kann die Behörde davon befreien.“
  `grundkauf-bgld-diagramm.md:34` „soziale oder wirtschaftliche Gründe“ ist nicht der Wortlaut (K4).
- **B2 (K3)** `grund-bgl-bau.dot:10` sagt nicht, **was** erklärt wird (§ 9 Abs 2: keine Nutzung als Freizeitwohnsitz);
  die Person unterschreibt, ohne die Folge zu kennen. Gleich in Stmk (`grund-stmk-bau.dot:10`, § 17 Abs 2).

### Kärnten
- **KT1 (K1)** Vergrößerung: § 8 Abs 3 „Vergrößerung eines bereits im Eigentum des Erwerbers stehenden Grundstückes …,
  sofern a) … nur zu Zwecken der Arrondierung oder zur Schaffung von Zufahrten, Parkplätzen u. ä. … und b) das Ausmaß …
  innerhalb von zehn Jahren 500 m2 nicht übersteigt.“ In `grund-ktn-lf.dot:8` (und Person) fehlen Zweck und „in 10 Jahren“:
  „bis 500 m² Vergrößerung“.
- **KT2 (K1)** Pacht bis 2 ha: § 8 Abs 2 lit c „die **insgesamt** verpachtete oder überlassene Fläche“; „insgesamt“ fehlt
  in `grund-ktn-lf.dot:8` und `-was.dot:7`.
- **KT3 (K1)** `grund-ktn-lf.dot:7` „Ehegatte oder Partner: … Fruchtgenuss“: nur „an einem land- und forstwirtschaftlichen
  Betrieb als Ganzem“ (§ 8 Abs 2 lit d Z 3, lit e Z 3). Vorschlag: „Fruchtgenuss am ganzen Betrieb“.
- **KT4 (K2)** `grund-ktn-lf.dot:9` „Grundverkehrskommission stellt eine Negativbestätigung aus“: § 18 „Die
  **Bezirksverwaltungsbehörde** hat auf Antrag … zu bestätigen“.
- **KT5 (K3)** Österreicher mit Wohnrecht an Land-/Forstgrund: § 8 Abs 1 nennt Eigentum, Fruchtgenuss, Überlassung der
  Bodennutzung, Baurecht. Ein Wohnrecht (z. B. Übergeber) führt über `-was.dot` in die Genehmigung; ob das stimmt, ist
  fraglich (unsicher).
- **KT6 (K3)** Ausländer-Miete „länger als 3 Jahre“: Zusammenrechnung nach § 13 Abs 1 lit c fehlt.

### Niederösterreich
- **N1 (K1)** `grund-noe-person.dot:10` (Ausländer) nennt als Adresse die Grundverkehrsbehörde. § 20 „Behörde ist die
  **Landesregierung**“, § 22 Abs 1 „innerhalb von drei Monaten ab Vertragsschluss bei der Landesregierung“. Kasten und
  Offen-Kasten korrigieren; Seite `grundkauf-noe-diagramm.md:44` um § 22 ergänzen.
- **N2 (K1)** `grund-noe-lf.dot:8` „Eigentum bis 3000 m² (Weinbau 1000)“: § 5 Abs 1 Z 7 „die katastrale Gesamtfläche
  **aller aneinander angrenzenden** land- und forstwirtschaftlichen Grundstücke“. Die Seite (Z. 27) sagt es richtig,
  der Kasten nicht.
- **N3 (K1, erfundene Pflicht)** `grund-noe-lf.dot:7`: Verschwägerte in gerader Linie (§ 5 Abs 1 Z 5) fehlen: Schwiegerkind
  wird in die Genehmigung geschickt.
- **N4 (K3)** `grund-noe-person.dot:7`: Liegenschaftsteilung (§ 18 Abs 1 Z 4) fehlt.

### Oberösterreich
- **O1 (K1)** `grund-ooe-miete.dot:7` / `-was.dot`: „Pacht über 1 ha“ ohne § 8 Abs 3 Z 1 „allein oder in Verbindung mit
  bereits überlassenen“.
- **O2 (K3)** „Ist der Grund land- oder forstwirtschaftlich?“ ohne die weite Definition des § 2 Abs 1 (auch geeignete,
  nicht zweifelsfrei anders genutzte Flächen).
- **O3 (K4)** `grundkauf-ooe-diagramm.md:5` „Ausländer brauchen die Genehmigung fast immer“: EU-Bürger sind
  gleichgestellt (Z. 43 derselben Seite). Besser „Ausländer außerhalb von EU/EWR meist“.

### Salzburg
- **S1 (K1, schwer)** `grund-sbg-bau.dot:8` und `-erben.dot` „Miteigentum“: § 14 Abs 2 Z 6 „dies gilt **nicht** für Erwerbe
  durch Wohnungseigentümer oder Baurechtswohnungseigentümer, außer zwischen den Partnern einer Eigentümerpartnerschaft“.
  Wer eine Wohnung (Miteigentumsanteil) kauft, liest „keine Anzeige“.
- **S2 (K1)** „Garage“: § 14 Abs 2 Z 2 nur Geschäfte, die **ausschließlich** Stellplätze/Garagen betreffen, die
  **selbständige Wohnungseigentumsobjekte** sind. „bis 100 m² Anbau“: Z 3 ist der **Erwerb von Eigentum** an angrenzenden
  Flächen bis 100 m² (einmal), kein Anbau.
- **S3 (K1)** `grund-sbg-bau.dot:9,11`: Die Erklärung im Vertrag nach § 2 Abs 3 und 4 (bei Bauland: „dass sich auf diesen
  keine Bauten im Sinn von Abs 1 Z 2 befinden“) fehlt in „Keine Pflicht“ und „Selbsterklärung“; auch „Ausländer
  nein“-Erklärung (§ 21 Abs 2). Damit ist „Für Österreicher keine Pflicht“ zu viel.
- **S4 (K2)** `grund-sbg-bau.dot:9`: Selbsterklärung „welche Ausnahme gilt“: nach § 14 Abs 4 Z 2 nur bei Ausnahmen der
  Z 1, 2, 6, 7; bei Z 3 bis 5 braucht es eine Bescheinigung.
- **S5 (K1/K3)** `grund-sbg-lf.dot:6`: Land-/Forstgrund ist auch, was vor höchstens 20 Jahren so genutzt wurde
  (§ 2 Abs 1 Z 1 lit b, c). Frage ergänzen.
- **S6 (K1)** `grund-sbg-lf.dot:7`: „Pacht an einen Landwirt“: § 7 Abs 2 Z 4 verlangt „im Rahmen seines **bestehenden**
  … Betriebs“ **und** „unter ausdrücklicher Berufung auf diese Bestimmung“. „bis 1000 m² Ergänzung“: nur **angrenzende**
  Flächen, frühere Erwerbe zusammen (Z 12).
- **S7 (K3, erfundene Pflicht)** Ausnahmen Wohnrecht für Übergeber (§ 7 Abs 2 Z 1 lit d), Z 6, 7, 16 fehlen.
  `grund-sbg-lf.dot:8` „Behörde kann bescheinigen“: für manche Ausnahmen verlangt § 50 Abs 1 Erklärungen der Parteien (K2).
- **S8 (K1)** `grund-sbg-person.dot:7`: „gemeinsam mit österreichischem Partner“ (nur Ehegatten/eingetragene, § 24 Abs 2
  Z 2); „Scheidung (zwei Jahre)“ ohne Aufteilung (Q3).
- **S9 (K3)** `grund-sbg-person.dot:10` (Anzeige des Ausländers) sagt nichts von den weiteren Pflichten für Land/Forst oder
  Bauland (§ 29). Miete „länger als 6 Monate“ (`-was.dot:7`): § 24 Abs 1 Z 4 erfasst **jede** Bestandgabe; die
  Sechsmonatsgrenze gilt nur für die Ausnahme in Abs 2 (Wohnung/Räume). Z 6 nennt nur „Wohnung, Betriebs-, Lager-
  oder sonstige Räumlichkeiten“ samt Nebenflächen: die kurze Pacht bloßen Grundes bleibt zustimmungsbedürftig.

### Steiermark
- **ST1 (K1)** `grund-stmk-bau.dot:6` „Ist es Bauland?“ und `-person.dot:9`: § 4a Z 5 „Baugrundstücke: a) … Bauland …
  b) **bebaute Grundstücke außerhalb des Baulandes**“. Wochenendhaus im Freiland: „keine Erklärung“ bzw. „keine
  Genehmigung“. Frage: „Bauland oder bebaut?“
- **ST2 (K1)** `grund-stmk-bau.dot:8` „schon vor Festlegung Zweitwohnsitz“: § 18 Abs 1 Z 6 „während eines
  ununterbrochenen Zeitraums von **mindestens einem Jahr** vor … Festlegung … **ausschließlich** als Zweitwohnsitze
  genutzt … **und für eine dauernde Wohnsitznahme ungeeignet**“. Alle drei Merkmale fehlen; Tabelle `…stmk-diagramm.md:34`
  ebenso.
- **ST3 (K4)** `grundkauf-stmk-diagramm.md:34` „Familie wie oben (ohne Schwiegereltern-Regel anders)“: unverständlich und
  falsch; § 18 Abs 1 Z 7 lit b nennt Schwiegereltern und -kinder wie § 6. Kasten `-bau.dot:8` „Familie (wie oben)“ verweist
  auf nichts im Bild.
- **ST4 (K4/K2)** `grund-stmk-bau.dot:9` „Die Behörde bestätigt das auf Antrag (binnen einem Monat)“: der Monat ist die
  Frist **des Antragstellers** (§ 18 Abs 3, § 6 Abs 3). Gleich `-lf.dot:11`.
- **ST5 (K2)** `grund-stmk-erben.dot:8`: Inländer außerhalb des Kreises trifft nur die Beschränkungszone (§ 38); für Land-
  und Forstgrund braucht er nichts. Der Kasten sagt „offen“ ohne das zu sagen; Frist ab Einantwortung und § 39 (Verbücherung
  binnen eines Jahres) nennen.
- **ST6 (K3)** Pacht: § 5 Abs 2 Zusammenrechnung fehlt. In ausgenommenen Katastralgemeinden (`-lf.dot:7`) gilt für
  Baugrund in Beschränkungszonen weiter Abschnitt II (§ 13 Abs 2): „Keine Genehmigung“ sagt nichts davon.

### Tirol
- **T1 (K1, schwer)** `grund-tir-erben.dot:8` und `grundkauf-tirol-diagramm.md:44`: nicht gesetzliche Erben haben **nicht**
  sechs Monate. § 23 Abs 1 „Jedes Rechtsgeschäft **und jeder Rechtsvorgang** … ist vom Rechtserwerber **binnen acht
  Wochen** … anzuzeigen; dies gilt nicht im Fall des § 15 erster Satz“ (nur gesetzliche Erben). Die sechs Monate des § 16
  sind die Frist, dem Verlassenschaftsgericht die Entscheidung vorzulegen; sonst Versteigerung (§ 17).
- **T2 (K1)** `grund-tir-bau.dot:8` und `-vorbehalt.dot:7` nennen „gesetzliche Erben“ als Ausnahme bei Geschäften unter
  Lebenden; § 10 lit a gilt nur für Erben und Vermächtnisnehmer. Wer als künftiger gesetzlicher Erbe kauft, liest „keine
  Erklärung“. In `-vorbehalt.dot:7` fehlt bei „Familie“ zudem die Bedingung „erklärungsfrei erworben oder innerhalb der
  Frist“ (§ 10 lit b).
- **T3 (K3)** `grund-tir-bau.dot:7` „Ist es unbebaut?“: § 2 Abs 3 lit c: Grundstücke nur mit untergeordneten Gebäuden
  (Garage, Schuppen) gelten als unbebaut (Satzteil dort). Ohne Hinweis: „nein“ → keine Erklärung.
- **T4 (K1)** `grund-tir-lf.dot:7` Kleinfläche ohne die Bedingungen „noch nicht unter Anwendung vergrößert“ und
  Raumordnung (§ 5 lit d).
- **T5 (K3)** `grund-tir-lf.dot:9`, `-person.dot:9`: in Vorbehaltsgemeinden zusätzlich die Freizeitwohnsitz-Erklärung
  (§ 14a Abs 1 lit a, c) fehlt im Kasten. `-was.dot:7` „Bauland über 10 Jahre“ (Ausländer): Ausnahme MRG, Befristung und
  Zusammenrechnung (§ 12 Abs 1 lit a Z 5) fehlen.

### Vorarlberg
- **V1 (K1, erfundene Pflicht)** `grund-vbg-was.dot` schickt „Fruchtgenuss, Wohnrecht“ über Person und Grund in
  `-bau.dot`: „Schriftliche Erklärung binnen 3 Monaten“. § 6a Abs 1 nennt nur Eigentum, Baurecht/Bauwerksrechte und
  maßgebliche Unternehmensanteile. In `-bau.dot:6` „Eigentum oder Baurecht an …?“.
- **V2 (K1)** `grund-vbg-person.dot:7` „unbebaute Landfläche bis 300 m² (Teilung bewilligt)“: § 9 Abs 1 lit l „des
  Eigentums an unbebauten **land- oder forstwirtschaftlichen** Grundstücken“. Ein Ausländer mit 250 m² Bauland liest
  „keine Genehmigung“. (Laut Bericht des Autors korrigiert; im Kasten steht weiter „Landfläche“.)
- **V3 (K1)** `grundkauf-vbg-diagramm.md:46` „Tausch, Miteigentum, Realteilung | aus erklärungsfreiem Erwerb“: beim
  Miteigentumsanteil nur, „sofern damit das Recht auf Bebauung nicht verbunden ist“ (§ 6a Abs 2 lit d); Realteilung nur
  im Umfang des bisherigen Anteils (lit e).
- **V4 (K3)** `-bau.dot:7` „bis 3000 m² neben eigenem Betrieb“: Eignung zur Erweiterung fehlt (lit b). `-erben.dot:8`:
  Bei unbebautem Bauland über 800 m² braucht auch ein entfernter Erbe die Bebauungserklärung (§ 15a Abs 1 letzter Satz);
  nicht gesagt. `-was.dot:7` „Ferienräume“: Miete bis drei Jahre ist frei (§ 9 Abs 1 lit e).

### Wien
- **W1 (K2)** `grund-wien-person.dot:7` „oder ein fremder Staat“: § 3 Z 4 nur „soweit Gegenseitigkeit gewährleistet ist“
  und „für Zwecke der Vertretungsbehörden“ (auch internationale Organisationen). `grundkauf-wien-diagramm.md:20` ebenso.
- **W2 (K2)** `-person.dot:8`: Negativbestätigung sieht § 5 Abs 4 nur für § 3 Z 2 und 3 vor, nicht für Ehegatten oder
  fremde Staaten. Eigentümerpartnerschaft (§ 3 Z 1) fehlt (K3).
- **W3 (K4)** `grundkauf-wien-diagramm.md:15` „Grundverkehrsbehörde“: in Wien der Magistrat (§ 4 Abs 1). Einleitung
  „Firma aus dem Ausland“: auch die inländische Firma mit überwiegend ausländischer Beteiligung (§ 2 Z 3).

## C. Wildschaden

- **J1 (K1, schwer)** `wildschaden-diagramm.md:19` „Die Fristen laufen ab dem Tag, an dem Sie den Schaden bemerkt haben“:
  Kärnten § 76 „Kenntnis erhalten hat **oder bei Anwendung gehöriger Sorgfalt hätte erhalten können**“
  (so auch `jagen.md:61` „auch ab möglicher Kenntnis“: Widerspruch zwischen den Seiten). Wien hat keine
  Frist ab Kenntnis. Salzburg und Burgenland haben zusätzlich Höchstfristen ab Schadenseintritt.
- **J2 (K1)** `wildschaden-diagramm.md:43` Salzburg „ganzjährig geschontes Wild“: § 91 Abs 1 lit b nimmt nur die
  **Beutegreifer** aus; bei sonstigem geschontem Wild haftet die Jagd, außer das Land leistet (Abs 5: „**kann**“).
- **J3 (K1)** `dot/wildschaden-ausnahmen.dot:7` geschont → „Meist kein oder nur ein Teil Ersatz“: in NÖ (§ 101 Abs 1
  „vom Wild verursachten Schaden“, keine Schonungsausnahme), Salzburg (Nicht-Beutegreifer, z. B. Biber) und nach dem
  Wortlaut in Vorarlberg (Schalenwild) falsch. „meist“ deckt das nicht: Frage an die Tabelle binden („In Ihrem Land
  laut Tabelle ausgenommen?“).
- **J4 (K1)** `wildschaden-diagramm.md:43` Salzburg: Gärten, Baumschulen, Einzelbäume ohne Schutz fehlen ganz
  (§ 92 Abs 1: „nur insoweit zu ersetzen, als erwiesen ist, daß der Grundbesitzer solche Vorkehrungen getroffen hat“).
- **J5 (K1)** `dot/wildschaden.dot` Wild → „Meist zahlt die Jagd“ fragt die Art nicht: Vorarlberg nur Schalenwild am
  Bewuchs sowie Hasen und Dachse an Feldfrüchten (§ 59 Abs 1 lit b), Wien nur die Liste des § 97, Salzburg keine
  Beutegreifer. Fuchs, Marder, Krähe führen zu „zahlt“. Vorschlag: Frage „Steht das Tier in Ihrem Land auf der Liste?“.
- **J6 (K1)** `dot/wildschaden.dot:8` „Jäger oder Jagdhunde → Die Jagd haftet“: Jagdschaden nur **bei Ausübung der
  Jagd**, durch Jagdausübende, Gäste, Aufsichtsorgane, Treiber und deren Hunde. „bei der Jagd“ ergänzen.
- **J7 (K1)** `wildschaden-diagramm.md:24,52` Kärnten „Wald 6 Monate“, „Schäden bei der Jagd … mit denselben Fristen“:
  § 76 gibt die sechs Monate nur „bei **Wild**schäden an Wald“; Jagdschäden auch im Wald 14 Tage.
- **J8 (K2, unsicher)** `-ausnahmen.dot:8` ruhende Jagd → „Meist kein Ersatz“: Tirol § 54, Vorarlberg § 59 und OÖ § 63
  nennen keine solche Ausnahme (Tabelle auch nicht). Prüfen oder Länder nennen.
- **J9 (K3)** Wien: `jagen.md:71` sagt, wo die Jagd ruht, gebe es in Wien keinen Ersatz; in der neuen Tabelle 2
  fehlt das. Weitere fehlende Einschränkungen in Tabelle 2: OÖ und Tirol Baumschulen; Tirol Alleen/Freilandpflanzungen; Wien
  Baumschulen und Einzelbäume; NÖ Ausnahmen bei fremden Baumarten (Douglasie, Roteiche …, § 105 Abs 1). Tabelle 1: NÖ
  Verlust, wenn beim Antrag mehr als ein Jahr seit Schadenseintritt (§ 112 Abs 2 Z 2); Salzburg Kommission → Gericht
  binnen 4 Wochen (§ 99 Abs 2); OÖ Meldung beim Bürgermeister, wenn niemand erreichbar (§ 67 Abs 2).
- **J10 (K1, gering)** `:55` „Wer Zäune … unwirksam macht, verliert den Anspruch“: Burgenland nur bei vereinbarten
  Maßnahmen ab dann (§ 112 Abs 1), Salzburg/Steiermark nur mit Beweis der Jagd.

In Ordnung gegen den Normtext: die Fristtage aller neun Länder (außer J1, J7), Schlichtungswege Bgld, Ktn, NÖ, OÖ
(Landesgericht, § 68 Abs 5), Sbg, Stmk, Vbg, Wien; Stmk 100 Euro und Wild mit Jagdzeit; Bgld 90 %/50 %/Obergrenze;
Ktn § 74 Abs 4 Liste; Wien § 97 Liste; Tirol keine Meldefrist im Jagdgesetz (Gerichte, § 56).

## D. Jahreswechsel

Maschinenvergleich der neun Grundverkehrs- und neun Jagdgesetze (30.12.2026 gegen 1.1.2027): Unterschiede nur in OÖ
GVG (LGBl 62/2026: § 4 Abs 2 neu gegliedert, neuer Versagungsgrund in Abs 6; Behördenfragen §§ 27, 29) und Salzburger
Jagdgesetz (LGBl 131/2026: Rotwild-Vorlage, Kommissionsgröße). Der Satz auf der OÖ-Seite („nur die Versagungsgründe“)
stimmt.

## E. Lean-Module und „Was bewiesen ist“

- **L1 (K2)** Die Bäume haben über `fragen2` je Frage einen Zweig „offen“, gezeichnet wird er nicht. Die Sätze werten
  also Zweige aus, die es im Bild nicht gibt (deutlich bei `wild_jedes_blatt`: `.melden` steht in keiner
  `wildschaden*.dot`). Die Aussage im Autorenbericht („weiß nicht führt in jedem Bild zum Kasten Offen“) stimmt nicht (Q4).
- **L2 (K1)** `VGVG.Genehmigung.erklaerungspflicht6a` kennt das Recht nicht (§ 6a Abs 1: nur Eigentum, Baurecht,
  Unternehmensanteile, siehe V1) und fasst lit c bis e in ein `Bool`: ein Miteigentumsanteil ist damit auch **mit**
  Bebauungsrecht frei (lit d), die Realteilung ohne Rücksicht auf den Anteil (lit e).
- **L3 (K1)** `SbgGVG.Bauland.selbsterklaerung` gibt bei **jeder** Ausnahme „ja“ (§ 14 Abs 4 Z 2: nur Z 1, 2, 6, 7);
  der Satz `selbsterklaerung_bei_jedem_baugrund` behauptet damit Falsches.
- **L4 (K2)** Seitentexte: „samt 800-m²-Grenze“ (Vbg), „samt den Flächengrenzen“ (NÖ), „samt der Fünf-Hektar-Grenze“
  (Bgld): die Bäume haben keine Flächeneingabe; die Sätze variieren Ja/Nein, die Grenzen gelten nur für das Modell
  (NÖ und Bgld mit festem Wert). Wildschaden: „Die Fristen mit festen Tagen folgen den Modellen“: `wild_fristen` prüft
  nur die Modelle, weder Kasten noch Tabelle. Vorschlag: „Die Sätze prüfen die Weichen. Flächen und Fristen stehen nur
  im Modell, nicht im Bild.“
- **L5 (K4)** Kopf `TGVG/DiagrammKauf.lean`: „Drei Bilder“ (es sind sechs); Befund „Anzeige binnen acht Wochen“
  widerspricht dem Erben-Kasten (T1).
- **L6 (K4)** `Fragen/DiagrammWildschaden.lean`: allgemeine Kästen verweisen (`ris=`) auf einzelne Länder
  (Vereinbarung → Bgld § 105, „zahlt“ → Sbg § 94).

Wortvergleich (Stichprobe der neuen Modellteile gegen den Normtext):

| Definition | Norm | Ergebnis |
|---|---|---|
| `WrAGEG.istAuslaender` | § 2 Z 1–4 | deckt sich |
| `WrAGEG.artErfasst`, `genehmigungNoetig` | § 1 Abs 1 | deckt sich |
| `WrAGEG.ausgenommen`, `ergebnis` | § 3, § 4 Abs 1 | deckt sich (Vereinfachung Z 1 im Kommentar) |
| `SbgGVG.anzeigepflicht14` | § 14 Abs 1, 2 | Recht Z 6 fehlt im Typ; sonst deckt sich |
| `SbgGVG.selbsterklaerung` | § 14 Abs 4 | **falsch** bei Z 3–5 (L3) |
| `SbgGVG.auslaender24`, `erbschaft38` | §§ 24, 28, 38 | Grundzug deckt sich, Ausnahmen nur als Wertung |
| `StmkGVG.erklaerungspflicht16` | §§ 14, 16, 18 | deckt sich (Baugrundstück als Eingabe; Bildfrage falsch, ST1) |
| `StmkGVG.auslaender23` | §§ 23, 26 | deckt sich |
| `VGVG.erklaerungspflicht6a` | § 6a Abs 1, 2 | **unvollständig** (L2) |

## F. Eigene Pflichttabelle gegen die des Autors

Wo der Autor „passt“ schreibt und der Normtext etwas anderes sagt:

| Ergebnis | fehlendes oder falsches Merkmal | Befund |
|---|---|---|
| Land/Forst „keine“ (Ausnahmen) | eingetragene Partner, „durch“ Miteigentümer, Aufteilung, zusammengerechnete Flächen, ganzer Betrieb, Zweck der Vergrößerung | Q1–Q3, KT1–KT3, N2, S6, T4 |
| Bauland „keine Erklärung/Anzeige“ | bebaut außerhalb Bauland, Dauer und Eignung Zweitwohnsitz, Wohnungseigentümer, Garagen, Vertragserklärung, Behördenwertung, gesetzliche Erben | ST1, ST2, S1–S3, B1, T2 |
| Ausländer „keine“, Vbg | „land- oder forstwirtschaftlich“ bei 300 m² | V2 (nicht korrigiert) |
| Erbschaft, Tirol „offen … 6 Monate“ | Anzeige binnen 8 Wochen | T1 |
| Wildschaden „meist zahlt“, „meist kein“, „Jäger: Jagd haftet“ | Tierart je Land, Schonung je Land, „bei Ausübung der Jagd“ | J3, J5, J6 |
| Erbschaft „keine Genehmigung“ (Bgld, Ktn, NÖ, OÖ, Wien), Miete Wien, Wien Inland | — | in Ordnung („unter Lebenden“) |
| „Nicht nach dem Jagdgesetz“ (Vieh) | — | in Ordnung |

## G. Vor dem PR zu beheben

1. Alle K1, zuerst T1 (versäumte Frist, Versteigerung), S1, ST1, N1, Q1–Q3, J1–J5.
2. L2, L3 (Modell und Satz), L4 und L1 samt Satz im Autorenbericht.
3. Jede geänderte Aussage in Kasten, Seitentabelle und Lean-Text gleichziehen.

## H. In Ordnung (stichprobenweise bestätigt)

Antragsfristen (Bgld, NÖ 3 Monate; OÖ, Ktn 4 Wochen; Stmk 1 Monat; Sbg, Vbg 3 Monate; Tirol 8 Wochen), Strafrahmen auf
den Seiten (Bgld 730, Ktn 3 630, NÖ 21 800, OÖ 36 000, Sbg 50 000, Stmk 35 000, Tirol 80 000, Vbg 35 000 Euro),
NÖ-Nutzungsverbot, Vbg nächste Angehörige (§ 28 Abs 3), Wien ohne Frist, Miete ohne Grundbuch, Versteigerungshinweise,
die Erbschaftsaussage „unter Lebenden“. Drei Texte gegen RIS gegengeprüft (Sbg JG § 91, Tirol JG § 54, WrAGEG § 1),
dazu Ktn JG § 76 und Wr JG § 106: gleich.

## I. Nicht geprüft

Rechtsprechung (VfGH, EuGH: nicht abgefragt), Verordnungen (Vorbehaltsgemeinden, Freigebiete, Tirol/Wien zum
Jagdgesetz), Staatsverträge; die SVG-Bilder optisch; Lean nicht gebaut, Skriptprüfungen des Autors nicht wiederholt;
Vollständigkeit der geholten Texte nur an den genannten Stellen; Neuigkeit der Fassungen über den Vergleich 26/27 hinaus;
Übereinstimmung aller `ris=`-Verweise der Länderbäume.

# Review GrEStG Paket 1 (Verfahren), Kopf 4bb65321

Geprüft durch Lesen; nichts gebaut, nichts mutiert. Pfade relativ zu `AustrianLawLean/`.

## Befunde

### Klasse 1 (falsches Recht)

1. **§ 9 Z 3, § 18 Abs 2x Satz 2** (`p9`), `GrEStG/Steuerschuld.lean:203`: `schuldner (.anteile true true)` nennt für jeden Entstehungstag die vereinigende Person. Die neue Z 3 gilt erst seit 1. 1. 2026; davor war bei Erfüllung von Z 1 und Z 2 die Gesellschaft Schuldnerin (ErläutRV 294 BlgNR 28. GP, zu Art 5 Z 4: »Nach derzeitiger Rechtslage ist die Gesellschaft in diesem Fall selbst Steuerschuldner«). Richtig: Stichtagsprüfung wie bei Z 2a, davor die alte Regel oder `none`. Der Docstring verspricht `none` für noch nicht geltende Regeln.
2. **§ 18 Abs 2w Satz 5 und 6** (`p18/abs2w/satz6`), `GrEStG/Uebergang.lean:355`: `aenderungZaehlt .budgetbegleitgesetz2025` liefert für jede Änderung vor dem 1. 7. 2025 `some false`. Satz 6 gilt nur für Kapitalgesellschaften; bei Personengesellschaften ist nach Satz 5 der Fünfjahreszeitraum weiter anzuwenden, die alte Änderung zählt also. Richtig: Gesellschaftsform als Eingabe.
3. **§ 18 Abs 2t Z 2, Abs 2x Satz 2** (`p18/abs2t`, `abs2x/satz2`), `GrEStG/Uebergang.lean:177`: `befreiungZ4ab2020` und `schuldner2026` messen das Inkrafttreten am »Tag der Handlung«. § 3 Abs 1 Z 4 (Befreiung) und § 9 Z 3 (Schuldner) sind materielles Recht; ein Erwerb von 2019, erklärt 2020, bekäme so die neue Befreiung. Richtig: an Verwirklichung bzw. Entstehung anknüpfen oder die Lesart offen führen (Zeitbezogenheit hier nicht an Judikatur geprüft).
4. **Art 79 Abs 2** (`art79/abs2/satz1`), `GrEStG/Uebergang.lean:448`: Ohne Urteil (`none`) und bei Urteil ab 2010 kommt `some true` (»neue Strafbestimmung anzuwenden«). Satz 1 sagt nur, wann sie nicht anzuwenden ist; bei einer Tat vor 2010 gelten §§ 1, 61 StGB auch ohne aufgehobenes Urteil, und eine Tatzeit kennt die Funktion nicht. Richtig: `none` bzw. »nicht durch Abs 2 ausgeschlossen«.

### Klasse 2 (fehlende Stelle, unehrlicher Ergebnistyp)

5. **§ 10 Abs 4 nF letzter Satz; § 10 Abs 2 Satz 5** (`p10/abs2/satz5`), `GrEStG/Erklaerung.lean:209`: `schriftVorzulegen` hat keine Fassung. Ab 2027 ist die Schrift bei den Befreiungen nach § 3 Abs 1 Z 4 oder 5 ohne Verlangen zu übermitteln (`NOR40273544`); diese Pflicht fehlt, auch unter »Nicht modelliert«.
6. **§ 8 Abs 2** (`p8/abs2`), `GrEStG/Steuerschuld.lean:113`: `bedingtUndGenehmigt` verlangt beide Umstände (nur einer da: `nochNicht`), gibt aber bei verschiedenen Tagen `offen`. Wer beide verlangt, hat den Tag: den späteren (erst dann wirksam). Richtig: späterer Tag, oder beide Fälle gleich als Lesart führen.
7. **§§ 10 bis 16, Jahreswechsel 2027**, `GrEStG/Uebergang.lean:222`: Die Lesart »Verfahrensrecht im Zeitpunkt der Handlung« wird nicht genannt, obwohl die ErläutRV die Änderungen »Verfahrensbestimmungen« nennen und `neu .verfahren2027` genau so rechnet. `none` ist als Vorsicht vertretbar; dann gehört die Lesart mit beiden Ergebnissen ins Modul (siehe Befund 10).
8. **§ 18 Abs 2f Satz 4 bis 6, Abs 2n Satz 2** (`abs2f/satz4`, `abs2n/satz2`), `GrEStG/Uebergang.lean:306, 318, 339`: Die Tatbestände fehlen als Eingaben (Schenkung bzw. gemischtes Geschäft; Schenkungsvertrag auf den Todesfall; land- und forstwirtschaftliches Grundstück). Ein gewöhnlicher Kauf von Juli 2014 bekommt das Wahlrecht `ziffer1`, ein Kauf mit Übergabe im August 2008 eine verschobene Steuerschuld.
9. **§ 15 Abs 1 Satz 2** (`p15/abs1/satz2`), `GrEStG/Selbstberechnung.lean:246`: Abrufbare Unterlagen liefern `.gepruefteFristenAbgelaufen`, obwohl keine Frist abgelaufen ist; die Pflicht entfällt aus anderem Grund. Richtig: eigener Ausgang.

### Klasse 3 (schwacher Satz, zwei Antworten)

10. **§ 18 Abs 2x**, `GrEStG/Uebergang.lean:197-222`: Zwei Antworten auf dieselbe Frage: `neu .verfahren2027` mit Handlung 1. 1. 2027 gibt `some true`, `verfahrensfassung` mit Schuld 2026 gibt `none`. Der Docstring »Die einzige Stelle, an der ein zeitliches Regime dieses Gesetzes entschieden wird« ist falsch (weitere Stichtage in `entstehung`, `schuldner`, `erklaerungsFrist`, `nichtfestsetzung`). Richtig: `.verfahren2027` aus `neu` nehmen oder darauf zurückführen.
11. **§ 10 Abs 2 nF**, `GrEStG/Erklaerung.lean:118`: `fristtag_nicht_von_der_fassung_abhaengig` beweist, dass der *Tag im Monat* der Entstehung egal ist (`rfl`), nichts über die Fassung; `fristtag` hat gar kein Fassungsargument. Name, Docstring und Kopf-Befund behaupten anderes. Kein brechender Mutant, im Bericht nur aufgelistet.
12. **§ 10 Abs 1 Satz 5, § 11 Abs 3 Satz 2** (`p10/abs1/satz5`), `GrEStG/Erklaerung.lean:152`: `erklaerungPflicht false true = false` gilt auch bei unrichtigen Angaben; die Gegenantwort steht nur in `erklaerungTrotzSelbstberechnung`. Richtig: Angaben als Eingabe derselben Funktion. Außerdem sagt `befreit_bleibt_erklaerungspflichtig` mehr als er zeigt (keine Befreiung als Eingabe).
13. **§ 11 Abs 1 Satz 2** (`p11/abs1/satz2`), `GrEStG/Selbstberechnung.lean:104`: `selbstberechnungsfrist_nicht_erstreckbar` ist eine Aussage allein über `BAO.Fristen.verlaengerbar` und hängt von keiner Definition des Moduls ab. Ebenso `GrEStG/Gesetzeskopf`: zwei Vergleiche selbst gesetzter Konstanten, kein Rechtsgehalt (§ 0 als nicht modelliert führen).

### Klasse 4 (Prosa, Belege)

14. **§ 17 Abs 1 Z 1 und Abs 3** , `GrEStG/Rueckabwicklung.lean:75`: `ende.jahr < 2000 → offen` ist eine unerklärte Grenze (Kopf nennt nur 1994 und 2009). Richtig: begründen (etwa Kalender) oder streichen.
15. **§§ 10, 11 (Frage Erklärungsfrist)**, `Fragen/Wohnungskauf.lean:229`: Es fehlt, dass die Erklärung durch Notariat oder Rechtsanwalt zu übermitteln ist (§ 10 Abs 2 Satz 1, ab 2027 Abs 3); Laien fehlt damit der praktische Weg. »Ab 1. Jänner 2027 gilt eine neue Fassung« widerspricht `verfahrensfassung = none` für genau diesen Fall.
16. **§ 17 (Frage Rückabwicklung)**, `Fragen/Wohnungskauf.lean:214`: Kein praktischer Weg (Antrag an das Finanzamt, auch nach Selbstberechnung, § 11 Abs 1 Satz 3; Notariat oder Rechtsanwalt). »nur wenn die Steuerschuld entstanden ist« führt irre: ohne Schuld fällt keine Steuer an. Den Satz »andere Gründe haben keine Dreijahresfrist« deckt das Theorem nicht (nur Z 1).
17. **§ 13 Abs 4**, `GrEStG/Selbstberechnung.lean:49`: »Ob die Haftung anders geregelt ist, wurde nicht geprüft«. Jetzt geprüft: BGBl. I Nr. 97/2025 Art 5 Z 8 fasst § 13 neu ohne Haftungssatz, die ErläutRV schweigen dazu; im Art 5 steht er nirgends. Kopf entsprechend ergänzen.
18. `GrEStG/Uebergang.lean:29`: Das Zitat zu VwGH 89/16/0061 bricht mitten im Satz ab und trägt so nichts.
19. **§ 18 Abs 2g, 2t Z 1**, `GrEStG/Uebergang.lean:199`: Beide stehen in `@key` von `neu`, haben aber keine `Regel` (2g nur sinngleich über `erbschaft2008`; 15. 8. 2018 nirgends). Als Regel führen oder als nicht modelliert.
20. Paketbericht: »Der Tag vor `plusMonate` wird durch 15 ersetzt« ist falsch (die zwei Überlebenden ersetzen 1 durch 0 und 2). »Eine Funktion entscheidet je Regel« stimmt nicht (Befund 10).

## Werkzeuge

* **stellen** `--streng`: 67/67 Absätze, 159/159 Sätze zugeordnet; 0 Fehler, 0 Warnungen.
* **hinweise**: 0 Fehler, 0 Hinweise; Rechtssatz-Zitate 1 geprüft, 30 nicht prüfbar (kein Text).
* **mutiere** (Bericht des Autors, zweiter Lauf): 490 gültig, 472 getötet, 18 überlebt, alle 18 nach Durchsicht gleichwertig; keine Definition ohne Killer. Ohne brechenden Mutanten: `fristtag_nicht_von_der_fassung_abhaengig` (Befund 11), `selbstberechnungsfrist_nicht_erstreckbar` (Befund 13), `zugehoer_nach_buergerlichem_recht` und `aufloesende_bedingung_hindert_nicht` (Identität bzw. `rfl`, als Aussage des Textes in Ordnung), `unrichtige_angaben_leben_auf`, `faelligkeit_beispiele`, `summe_mal`, `herabgesetzte_steuer` (unkritisch). Ohne gültigen Mutanten: `neu`, `erklaerungTrotzSelbstberechnung`, `faelligkeit`. Die Liste ist im Paketbericht genannt, aber nicht je Zeile begründet. `Fragen/Wohnungskauf` nicht mutiert.
* **zitate_gate**: Exit 0; 1561 Fehlzitate gegen Bestand 1581, keine Datei über ihrem Bestand.

## Satz für Satz

| § | Ergebnis |
|---|---|
| 0 | Befund 13 |
| 2 | in Ordnung (`grundstueck`/`zugehoer` geben die Eingabe zurück, vom Text gedeckt) |
| 8 | Befund 6; Abs 1, 3, 4 und auflösende Bedingung in Ordnung |
| 9 | Befund 1; Z 1, 2, 2a, 4 in Ordnung; Z 3 ab 2026 stimmt mit `GrEStG/Anteile.schuldner` überein |
| 10 | Befunde 5, 11, 12, 15; Fristen nachgerechnet in Ordnung |
| 11 | Befund 13; Abs 2 (3 Jahre, 5 Jahre, Grenztage) und Abs 3 in Ordnung; `befugt` ohne die Bevollmächtigung durch einen Steuerschuldner (Hinweis) |
| 12 | in Ordnung |
| 13 | Befund 17; Fälligkeit und Verteilung in Ordnung (`verteilung` ohne »im Zweifel« als Eingabe, `anmeldungNoetig` rechnet Satz 1, trägt aber den Schlüssel von Satz 8: Hinweise) |
| 15 | Befund 9 |
| 16 | in Ordnung |
| 17 | Befunde 14, 16; Z 1 bis 4, Abs 2 bis 5 in Ordnung |
| 18 | Befunde 2, 3, 7, 8, 10, 19; Stichtage der Regeln mit dem Text verglichen: stimmen |
| Art 1, Art 5 § 1 | in Ordnung |
| Art 79 | Befund 4 |

## Eigene Mutanten

Keine (VM-Last: ausdrücklich ausgeschlossen).

## Gegenprobe Offenes Recht

Nicht gemacht.

## Zusatzfragen

### 1. Übergangsrecht

| Regel (§ 18) | Ereignis | Stichtag | Grenztage | wo | Urteil |
|---|---|---|---|---|---|
| Abs 1, 2 | Verwirklichung | 1. 7. 1987 | 30. 6. / 1. 7. | `neu` | stimmt |
| 2a | Selbstberechnung | 1. 7. 1999 | 30. 6. / 1. 7. | `neu` | stimmt |
| 2b, 2c, 2d | Verwirklichung | 1. 1. 2000, 2001, 2002 | nur im Satz `stichtage_laut_text` | `neu` | stimmt |
| 2e | Steuerschuld; Jänner 2002: Frist 15. 4. 2002 | 1. 1. 2002 | 31. 12. / 1. 1.; 31. 1. / 1. 2. | `neu`, `jaenner2002Frist` | stimmt |
| 2f S 1 | Steuerschuld | 1. 8. 2008 | in `entstehung` 31. 7. / 1. 8. | `neu` | stimmt |
| 2f S 3, 2g | Tod | 1. 8. 2008 | 31. 7. / 1. 8. | `neu .erbschaft2008` | S 3 stimmt, 2g Befund 19 |
| 2f S 4 bis 6 | Anspruch, Übergabe, Tod | 1. 8. 2008 | ja | eigene Funktionen | Befund 8 |
| 2h | Inkrafttreten | 1. 1. 2011 | nur Stichtag | `neu` | Verfahren, vertretbar |
| 2i, 2j, 2k | Steuerschuld | 1. 1. 2012, 2013 | nur Stichtag | `neu` | stimmt |
| 2l, 2o | Selbstberechnung | 1. 1. 2013, 2015 | nur Stichtag | `neu` | stimmt |
| 2m | Verwirklichung oder Steuerschuld; Wahlrecht | 1. 6. 2014 | 31. 5. / 1. 6. | `neu`, `wahlrecht2014` | stimmt |
| 2n | ebenso; Wahlrechte | 1. 1. 2015 | 31. 12. / 1. 1. | `neu`, `wahlrecht2015` | Befund 8 |
| 2p | Verwirklichung oder Tod; Wahlrecht bei Schuld ab 2016; 95 % | 1. 1. 2016 | ja | `neu`, `wahlrecht2016`, `altbestandErfasst` | stimmt |
| 2q | Steuerschuld | 1. 1. 2016 | nur Stichtag | `neu` | stimmt |
| 2s | Inkrafttreten | 1. 7. 2020 | nur Stichtag | `neu` | gemischt Verfahren und § 18; Anker »Handlung« ungeprüft |
| 2t Z 2 | Inkrafttreten | 1. 1. 2020 | nur Stichtag | `neu` | Befund 3 |
| 2u S 1 | Steuerschuld | 1. 1. 2024 | 31. 12. / 1. 1. (`schuldner`) | `neu`, `schuldner` | stimmt |
| 2v | Steuerschuld | 1. 1. 2026 | nur Stichtag | `neu` | stimmt |
| 2w | Steuerschuld; 75 %; Altänderungen | 1. 7. 2025 | 30. 6. / 1. 7. | `neu`, `altbestandErfasst`, `aenderungZaehlt` | Befund 2; `altbestandErfasst` vergleicht mit dem Stand am Stichtag statt mit dem vor dem Vorgang (80 → 90 → 80 %) |
| 2x S 2 | Inkrafttreten | 1. 1. 2026 | nur Stichtag | `neu` | Befund 3 |
| 2x S 3, Anm. 1 | §§ 10 bis 16 | 1. 1. 2027 | 31. 12. / 1. 1. | `neu`, `verfahrensfassung` | Befunde 7, 10 |
| Art 1 Z 6 | Verwirklichung bzw. Ereignis | 1. 7. 1995, 1. 1. 1994 | ja | `anzuwenden1994` | stimmt |
| Art 79 Abs 2 | Urteil erster Instanz | 1. 1. 2010 | ja | `neueStrafbestimmung` | Befund 4 |
| § 17 | begründendes Ereignis | 1. 1. 1994 / 18. 6. 2009 (Lesegrenzen) | ja | `nichtfestsetzung` | ehrlich offen davor |

**Anwendungsregel 2027:** Am Wortlaut geprüft (BGBl. I Nr. 97/2025 Art 5 Z 13; BGBl. II Nr. 75/2026 hat nur § 1 Verschiebung und § 2 Inkrafttreten; ErläutRV 294 BlgNR 28. GP zu Z 5 bis 13): Es stimmt, es gibt keine. Die ErläutRV sagen, das System von Selbstberechnung und Erklärung solle »nicht verändert werden«.
**Schuld November 2026, Erklärung Jänner 2027:** Der Fristtag ist in beiden Fassungen der 15. 1. 2027. Für die Art der Einbringung spricht der allgemeine Grundsatz für das Recht im Zeitpunkt der Handlung (nicht an Judikatur geprüft); »keine Fassung« ist nur als ausdrücklich genannte offene Lesart richtig (Befund 7). Eine einzige Funktion entscheidet **nicht** (Befund 10).

### 2. § 8
Alle Fälle außer Befund 6 am Text richtig: unbedingt mit Verwirklichung, aufschiebend mit Eintritt, auflösend sofort, Genehmigung (laut VwGH aufschiebende Bedingung) mit Erteilung, Schenkung auf den Todesfall mit dem Tod, Erbanfall mit Rechtskraft der Einantwortung, Vermächtnis mit der Bestätigung. Die Verwirklichung ist Eingabe (vertretbar). § 18 Abs 2f S 4 (Schenkung mit Übergabe nach dem 31. 7. 2008) fließt in `entstehung` nicht ein (historisch).

### 3. § 9
Befund 1. Gesamtschuld nur im Docstring (§ 6 BAO nicht gerechnet). Übereinstimmung mit `Anteile.schuldner` ja, ab 2026.

### 4. §§ 10, 11, 13
Nachgerechnet: November 2026 → 15. 1. 2027 (Fr); Dezember 2026 → 15. 2. 2027 (Mo); März 2026 → 15. 5. (Fr); Juni 2026 → 17. 8. (15. 8. Sa und Feiertag). Fälligkeit nach dem Monat der Selbstberechnung, § 210 Abs 3 BAO: richtig. Ein 24. 12. kommt bei einem 15. nicht vor; Karfreitag kann der 15. 4. sein, hängt am übergebenen Kalender (`kalender2026` deckt nur 2026/27). Erklärungspflichtige, Entfall bei Selbstberechnung: richtig bis auf Befund 12. § 11 Abs 1 S 2: `.nein` nach Fristende ohne Verlängerung, passt zu § 110 BAO; der Satz dazu trägt nicht (Befund 13). `zusatzleistungPflicht` neu `.nein` bei Selbstberechnung ist eine Lesart (ob die ursprüngliche Selbstberechnung die spätere Leistung deckt, sagt Abs 1 nF nicht); als solche kennzeichnen.

### 5. Haftung und Verweis
Der Haftungssatz ist nicht verschoben worden: Er steht weder in § 11 noch in § 13 nF (`NOR40273545`, `NOR40273547`) noch sonst in Art 5 (Befund 17); `offen` ist vertretbar. § 15 Abs 1 »gemäß § 11 Abs. 3«: Fehler im Gesetz, nicht im RIS; die Novelle ändert in § 15 nur Abs 2, die Bestätigung wandert nach § 11 Abs 4.

### 6. § 17
Tatbestände Z 1 bis 4, Abs 2 ohne Z 3, Abs 3 (Ziffern als genannte Lesart), Abs 5 mit beiden Grenzen, keine Anwendung in der Selbstberechnung: am Text in Ordnung. Alle 94 VwGH-Rechtssätze zur Norm (frisch geholt) durchgesehen: **Kein Widerspruch** zu einer Funktion. Verfügungsmacht, Weiterverkauf an einen vorbestimmten Käufer, dieselben Parteien bei Z 1, nicht bei Z 2, Teilaufhebung genügt nicht (»zur Gänze«), Z 1 auch bei Schenkung, Ereignis erst mit tatsächlicher Rückgängigmachung: gedeckt. Nicht erwähnt, aber einschlägig: VwGH 98/16/0115 (RS 1): kein Steuerwegfall für werterhöhende Aufwendungen am rückerworbenen Grundstück (unter »Nicht modelliert« ergänzen); VwGH 2007/16/0143: das gesetzliche Rücktrittsrecht nach § 21 KO ist kein Fall (mit `Mittel` vereinbar).

### 7. § 2
In Ordnung. Baurecht und Superädifikat stehen gleich; Bewertung bleibt bei `BauRG/Wert` bzw. `GrEStG/Steuer`, kein Widerspruch gesehen. Maschinen gehen dem Zugehör vor.

### 8. Nicht modellierte Stellen
Berechtigt: Befreiungsrecht (§ 18 Abs 1 S 2 bis 4), Klarstellungen, Behördenpflichten, Form und Verordnungen. Mit Rechtsfolge, aber vertagt: § 18 Abs 2p S 6, Abs 2w S 5, 7, 8 (Paket 2; S 5 macht schon jetzt `aenderungZaehlt` falsch, Befund 2). Abs 2r, 2u S 2, 2x S 1: Tag folgt aus der Kundmachung; vertretbar, für § 4 Abs 4 und § 7 Abs 2 (24. 12. 2025) aber bestimmbar. Fehlt ganz: § 10 Abs 4 nF letzter Satz (Befund 5).

### 9. Neue Fragen
Stand und Annahmen vorhanden, Ergebnisse richtig; Befunde 15 und 16. Kein Widerspruch zu `Pruefungen/Wohnungskaufvertrag` oder älteren Fragen gefunden (Textsuche). Die Erklärungsfrage nennt ein festes Vertragsdatum; die Antwort trägt auch nach dem 1. 1. 2027, sobald Befund 7 und 15 geklärt sind.

### 10. Rechtsprechung
OGH-Treffer aus `rechtsprechung.md` richtig eingeordnet (§ 10 und § 17 nichts zur Sache, RS0038509/RS0060965 zu § 9, RS0131550 zu §§ 11 f). Zitat-Mangel: Befund 18. Die VwGH-Abfragen zu anderen Paragraphen nicht nachgeholt.

### 11. Häufige Fehler
Umkehrschluss: Befunde 2, 4. Offen statt ableitbar: 6. Funktion ohne Tatbestand: 8. Zwei Antworten: 10, 12. Satz ohne Rechtsgehalt: 11, 13. Keine toten Parameter oder stillen Voreinstellungen gesehen; keine Wertung als `Bool`. Satznamen wie `erklaerung_beispiele` kommen mehrfach vor, aber in verschiedenen Namensräumen (keine Kollision). `jaenner2002Frist` und `verfahrensfassung` nutzt sonst niemand.

### 12. zitate_gate
Keine Datei über ihrem Bestand (Exit 0).

### RIS-Schreibfehler (nur genannt)
§ 11 Abs 2 »Parteienverteter« (bis 2026); § 16 Abs 3 nF fehlender Beistrich nach »ermächtigt«; § 18 Abs 2i »Er-werbsvorgänge«, Abs 2w »BGBI.« und »einer grundstücksbesitzenden Personengesellschaften«.

## Nicht geprüft

Bau, Gate, Mutation, Seitenbau; VwGH-Entscheidungstexte; VwGH-Rechtssätze außer zu § 17; Judikatur zur Zeitbezogenheit beim Jahreswechsel; alte Fassungen vor 2026 zu § 9 (nur über die ErläutRV); Offenes Recht.

## Zusammenfassung

Klasse 1: 4 · Klasse 2: 5 · Klasse 3: 4 · Klasse 4: 7 (zusammen 20).

## Behebung

23. Dezember 2026, Branch `grestg-1`. Jeder Befund wurde am Normtext geprüft (bei B1 zusätzlich § 9 in der Fassung bis 31. Dezember 2025, `NOR40269932`; bei B17 die Kundmachung BGBl. I Nr. 97/2025).

| Befund | Behebung |
|---|---|
| B1 | Behoben. `Anteile.schuldner` und `Steuerschuld.schuldner` nehmen den Tag der Entstehung: bei Z 1 und Z 2 bis 31. 12. 2025 die Gesellschaft, ab 1. 1. 2026 die vereinigende Person; vor dem 1. 7. 2025 kein Ergebnis. |
| B2 | Behoben. Gesellschaftsform als Eingabe, Ergebnis `Zaehlung` (bei Personengesellschaften Fünfjahreszeitraum); `altbestandErfasst` vergleicht mit dem Ausmaß vor dem Vorgang („dadurch … verändert“). |
| B3 | Behoben. VwGH Ra 2019/13/0111 (RS L10) trägt: § 3 Abs 1 Z 4 und § 9 Z 3 knüpfen an die Entstehung an (Folgerung, als solche genannt). |
| B4 | Behoben. Eigener Ergebnistyp `Strafrecht2009` mit `nichtDurchAbs2Ausgeschlossen`. |
| B5 | Behoben. `schriftVorzulegen` nimmt die Fassung; ab 2027 bei den Befreiungen des § 3 Abs 1 Z 4 oder 5 ohne Verlangen. |
| B6 | Behoben. Der spätere Tag (als Lesart genannt). |
| B7 | Behoben. `verfahrensfassung` hängt nur am Tag der Handlung (Folgerung aus Ra 2019/13/0111). |
| B8 | Behoben. Geschäftsart, gemischte Schenkung auf den Todesfall und land- und forstwirtschaftliches Grundstück sind Eingaben. |
| B9 | Behoben. `Aufbewahrung.entfaelltWeilAbrufbar`. |
| B10 | Behoben. `verfahrensfassung` entscheidet über `neu .verfahren2027`; Docstring „einzige Stelle“ berichtigt. |
| B11 | Satz gestrichen, Kopftext ohne ihn. |
| B12 | Behoben. `erklaerungPflicht` nimmt die Richtigkeit der Angaben; `erklaerungTrotzSelbstberechnung` entfällt. |
| B13 | Behoben. Satz gestrichen; Modul `GrEStG/Gesetzeskopf` entfernt, § 0 als nicht modelliert in `GrEStG/Uebergang`. |
| B14 | Grenze `jahr < 2000` gestrichen. |
| B15, B16 | Fragen neu gefasst (Weg über Notariat oder Rechtsanwalt; neue Fassung ab 2027); die Sätze decken die Aussagen. |
| B17 | Kopf ergänzt (Art 5 Z 8). Die Haftung nimmt den Tag der Selbstberechnung; Selbstberechnung 2026 mit Fälligkeit 2027 ist offen. |
| B18 | Zitat bis „gehörig kundtaten“ vervollständigt. |
| B19 | Abs 2g und 2t Z 1 als nicht modelliert geführt. |
| B20 | Paketbericht berichtigt. |

Dazu: VwGH 98/16/0115 und 2007/16/0143 bei § 17; `zusatzleistungPflicht` ab 2027 als Lesart gekennzeichnet; `befugt` mit Bevollmächtigung; Schlüssel von `anmeldungNoetig` auf Satz 1.

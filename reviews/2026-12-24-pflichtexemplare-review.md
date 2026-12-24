# Review: Pflichtexemplare (Commit d538c8d11)

Geprüft gegen RIS, Fassung vom 24. 12. 2026: MedienG §§ 1, 24, 25, 43, 43a, 43b, 43d, 44, 45, 50; PflAV §§ 1 bis 12; UG § 86; HG § 49; FHG § 19; VwGH 98/01/0290 und LVwG NÖ LVwG-AV-1123/001-2023 im Volltext. Nicht gebaut, keine Mutation, kein Gate. Die Zahlen des Mutationslaufs wurden nicht nachgeprüft.

Urteil: **nicht reif** (K1: 6, K2: 7, K3: 9, K4: 7).

## Befunde

### K1: falsches Ergebnis oder falsche Aussage

**K1-1. Seite, ‚Nach Bundesland‘: „Dazu kommen immer 2 Stück an die Nationalbibliothek.“** (kein Gesetzeswortlaut, Satz der Seite)
Beleg: § 8 PflAV, beim sonstigen Medienwerk bekommt die Nationalbibliothek „jeweils ein Bibliotheksstück“. Der Satz steht direkt nach ‚von einem sonstigen Medienwerk ist es überall eines‘ und widerspricht der ersten Tabelle.
Vorschlag: ‚Bei Büchern und Zeitschriften kommen 2 Stück an die Nationalbibliothek, beim sonstigen Medienwerk 1.‘

**K1-2. `ablieferungsfrist` (§ 44 Abs 1a): sicheres Ende, obwohl die zwei Lesarten auseinandergehen.**
Die obere Schranke nimmt das Maximum beider Lesarten, die untere nur die Lesart ‚zwei Monate ab Aufforderung‘. Liegt die Lesart ‚ein Monat ab dem verschobenen ersten Ende‘ früher (Monatsende), verschwindet sie.
Beispiele (nachgerechnet mit derselben Klemm- und Wochenendregel): Aufforderung 31. 5. 2027: Modul ‚am 2. 8. 2027‘, zweite Lesart 30. 7. 2027. Aufforderung 31. 1. 2028: Modul ‚am 31. 3. 2028‘, zweite Lesart 29. 3. 2028.
Das widerspricht dem Docstring, Auslegung 2 des Berichts und der Fristenregel (offen, wenn die Lesarten abweichen und eine Handlung dranhängt).
Vorschlag: untere Schranke als Minimum beider Lesarten; eines der Beispiele aufnehmen.

**K1-3. Online-Medien: § 50 fehlt ganz (Modul und Seite).**
§ 50 wendet auf Z 1 bis 4 nur die aufgezählten Bestimmungen an, „nicht aber die anderen Bestimmungen dieses Bundesgesetzes“; von § 43b nur Abs 1, 2 und 7 im Fall der Z 3. § 43b Abs 3 gilt also nicht für Websites und Newsletter, die als Hilfsmittel dienen (Vereins-, Amts-, Wirtschaftsleben), nicht für ausländische Medienunternehmen (außer fast ausschließliche Inlandsverbreitung), nicht für amtliche und nicht für die der Z 2.
`ablieferung` sagt nach Aufforderung ‚Pflicht‘, etwa für den Mitglieder-Newsletter eines Vereins mit kostenloser Anmeldung. Die Seite (‚Online-Medien‘) nennt keine dieser Ausnahmen.
Vorschlag: `OnlineMedium` um Herkunft und Hilfsmittel nach § 50 erweitern, Seite ergänzen, Beispiele je Ziffer.

**K1-4. Seite, Kosten bei Online-Medien: ‚Bei unentgeltlichen Seiten ohne Erwerbsabsicht und bei jungen Unternehmen (höchstens zwei Jahre) trägt sie alle Kosten‘.**
§ 44 Abs 6 Z 1 verlangt ‚der Allgemeinheit unentgeltlich zur Verfügung gestellt‘, ohne Erwerbsabsicht **„und ohne Zusammenhang mit einer Erwerbstätigkeit“**. Ein gratis Firmenblog bekäme laut Seite alles ersetzt. Außerdem trägt die Nationalbibliothek die Kosten nur, wenn man sie vorher verständigt, sie die Aufforderung wiederholt und die Umstände glaubhaft gemacht werden. Von Verständigen und Wiederholen sagt der Satz für diese Gruppe nichts.
Vorschlag: alle Voraussetzungen nennen. Der Docstring von `schwelleCent` gehört ebenso ergänzt.

**K1-5. Seite: ‚Jedes Medienwerk braucht ein Impressum‘.**
§ 50 zählt §§ 24 und 25 nicht zu den anwendbaren Bestimmungen (bei Z 4 nur § 25 Abs 5). Schülerzeitungen, Fahrpläne, Vereins-Hilfsmittel, amtliche und ausländische Medienwerke brauchen kein Impressum nach § 24. Die Seite selbst behandelt diese ‚kleinen Werke‘.
Vorschlag: ‚Außer den Werken nach § 50 MedienG braucht jedes Medienwerk …‘

**K1-6. Seite, Vergütung: ‚Nur bei einem Ladenpreis über 145 Euro (sonstige Medienwerke: 72 Euro) zahlt die Bibliothek …‘.**
§ 44 Abs 4 letzter Satz: Auch bis 72 Euro ist bei nicht zurückgestellten sonstigen Medienwerken der nachgewiesene Lizenzaufwand zu ersetzen. `verguetung` rechnet das selbst.
Vorschlag: ‚Nur‘ streichen oder den Lizenzaufwand nennen.

### K2: fehlende Voraussetzung

**K2-1. `ablieferung` übergeht § 44 Abs 5 Satz 2 und Abs 6.** Bei Kosten über der Schwelle hat die Ablieferung „nur zu erfolgen, wenn die Österreichische Nationalbibliothek ihre Aufforderung wiederholt.“ Das Modul gibt trotzdem ‚Pflicht‘. Der Grund bei @nicht-modelliert p44/abs5/satz2 (‚Wiederholung der Aufforderung und Folgekosten‘) trägt nicht, weil es eine Voraussetzung der Pflicht ist (Lehre 25). Vorschlag: Eingaben für Kosten, klein und wiederholte Aufforderung; eigener Ausgang ‚erst verständigen‘.

**K2-2. § 43b Abs 3, Einleitung und Z 2.** Nirgends wird verlangt, dass es ein periodisches elektronisches Medium nach § 1 Abs 1 Z 5a lit b oder c ist (Website oder mindestens viermal im Jahr). Ein Newsletter, der zweimal im Jahr kommt, ist nicht erfasst. Die Seite sagt ‚oder eine kostenlose Anmeldung hat‘ und lässt „sich seiner Art nach an die Allgemeinheit richtet“ weg: Ein geschlossener Mitgliederbereich wäre danach erfasst. Vorschlag: Eingabe im Modul, beide Worte auf die Seite.

**K2-3. § 43b Abs 4 Z 3 mit § 25 Abs 5.** Ausgenommen ist auch die „Präsentation des Medieninhabers“ (etwa die Selbstdarstellung eines Betriebs). Seite (‚nur Persönliches‘) und Feldname lassen das weg. ‚Geeignet … die öffentliche Meinungsbildung zu beeinflussen‘ ist eine Wertung, `ohneMeinungsbildung` ist aber Bool (Lehre 2). Vorschlag: `Wertung`, Text ergänzen.

**K2-4. Seite, Hersteller.** § 43 Abs 2 setzt voraus, dass das Werk „im Ausland verlegt wird und erscheint“. Die Seite sagt nur ‚im Ausland verlegt‘. Ferner ‚Das Bundesland richtet sich nach dem Verlags- oder Erscheinungsort‘: Beim Hersteller entscheidet der Herstellungsort (§§ 1, 8 PflAV). Vorschlag: beides ergänzen.

**K2-5. Seite, ‚Wer ist verpflichtet?‘** Als Definition steht nur § 1 Abs 1 Z 8 lit b („sonst …“). Der Regelfall lit a (wer ein Medienunternehmen betreibt, also der Verlag) fehlt.

**K2-6. Kleine Werke, § 12 Z 4 PflAV und § 5.** Werbematerial und Preisinformationen des **Tourismus** gehen als sonstiges Medienwerk an die Nationalbibliothek, als Druckwerk nicht (§ 5 Z 5 lit a, Z 6). `Kleinwerk` kann das nicht ausdrücken. Der Docstring von `handelskatalog` sagt ‚und ähnliche‘, was in keiner der beiden Stellen steht, und lässt Landkarten, Briefmarken und Ton- und Bildträger weg. Auf der Seite fehlen bei den Hilfsmitteln ‚wissenschaftlich‘ (§ 5 Z 4) und die Ausnahmen innerbetriebliche Fahrpläne (Z 2) und zum inneren Dienstgebrauch gekennzeichnete Amtssachen (Z 7).

**K2-7. `verguetung` kennt `klein` nicht.** § 44 gilt nach § 50 für Werke der Z 4 nicht. Ein Auktionskatalog über 145 Euro, der nach § 5 Z 6 an die Nationalbibliothek geht, bekommt im Modell ‚hälfte‘. Vorschlag: `Werk` oder `klein` als Eingabe.

### K3: Text

1. Seite und `strafe .kleinesWerk`: Bei der Strafe ist ‚offen‘ zu schwach. § 45 gehört zu den nach § 50 nicht anwendbaren Bestimmungen, eine Strafe ohne anwendbare Strafnorm gibt es nicht. Offen ist die Frist. Vorschlag: ‚keine Strafe nach § 45‘; wer die Gegenlesart halten will (Pflicht ‚nach § 43‘ über Abs 4), sollte sie im Modul nennen.
2. ‚Werke ausländischer Medienunternehmen …‘ und ‚trifft die Pflicht den Hersteller‘ lesen sich für Laien als Widerspruch. Beim Herstellersatz ‚außer § 50 (ausländische Medienunternehmen)‘ anfügen.
3. ‚Für bestimmte Aushänge, Wirtschaftsdrucke und Handelskataloge gelten eigene Regeln‘ sagt nichts. Sie gehen als Druckwerk ebenfalls an die Nationalbibliothek (§ 5 Z 3, 5, 6). Die Stückzahl für kleine Werke (2, sonstiges Medienwerk 1) fehlt.
4. ‚so auch VwGH 7. 9. 2000, 98/01/0290‘: Das Erkenntnis erging zum Recht vor BGBl. I Nr. 105/1997, zur Verordnung 1981 und zu 1 600 S. ‚Zur früheren Rechtslage‘ dazuschreiben (Lehre 10).
5. ‚reiner Unterhaltung‘: § 7 sagt „primär“ und verlangt, dass keine gedanklichen Inhalte mitgeteilt werden.
6. Online: Es fehlen § 43b Abs 4 Z 4 (kein öffentliches Interesse) und Abs 5 Z 2 (Kosten außer Verhältnis zum Wert); ‚unzumutbar‘ heißt im Gesetz ‚nicht mit angemessenem Aufwand‘. ‚Schon gedruckt abgeliefert‘ ist zu eng (Z 1: „im Rahmen eines Medienwerks“). ‚Kostet die erste Ablieferung mehr als 250 Euro‘: gemeint sind nur die einmaligen unvermeidlichen Kosten.
7. ‚Beispiele dazu stehen bei den [Fragen]‘: Dort gibt es nur eine Frage zur Offenlegung einer privaten Website, keine zum Impressum von Buch oder Zeitschrift.
8. Abschlussarbeiten: Nicht gesagt wird, dass die Satzung die elektronische Form vorschreiben kann (§ 86 UG, § 49 HG) und dass eine Sperre bis fünf Jahre beantragt werden kann (§ 86 Abs 4 UG, § 49 Abs 3 HG, § 19 Abs 3 FHG). Bei der Universität sind auch künstlerische Arbeiten erfasst, nicht Massenvervielfältigbares ist ausgenommen.
9. § 4 PflAV: Abzuliefern ist von **jeder Auflage**; das fehlt auf der Seite und ist für Herausgeber wichtig.

### K4: Kleines

1. Bekannt: ‚zwei Bibliotheken des Bundeslands‘ (Wien und Innsbruck liegen für drei Länder außerhalb).
2. Karfreitag (im Modul offen) steht nicht auf der Seite.
3. `fristFuer` gibt `none` für ‚keine Pflicht‘, ‚kleines Werk, Frist offen‘ und ‚vor der Fassung‘. Kopf und Satzname sprechen von ‚offen‘.
4. `ablieferungsfrist`: Die Rechtzeitigkeit der Verständigung (‚vor Ablauf dieser Frist‘) hat keinen eigenen Tag als Eingabe (Lehre 21).
5. Die Marke `p43b/abs4` steht an `zugangslage`, gerechnet wird Abs 4 in `ablieferung`.
6. Die vier Antworten nennen keinen praktischen Weg (etwa die Ablieferungsseite der Nationalbibliothek). `frage_selbstverlag` nennt die Monatsfrist, der Satz beweist sie nicht.
7. Der Link zur Universitätsbibliothek Klagenfurt antwortet automatischen Abfragen mit 444; vor Veröffentlichung im Browser ansehen (steht schon im Bericht).

## Antworten zu den Fragen

### 1. Bibliotheken und Stückzahlen (§§ 1, 8 PflAV)
Werte: Stelle periodisch / sonstiges Druckwerk. Die Nationalbibliothek hat überall 2 / 2. Die Seite hat die Spalten in der Reihenfolge Buch / Zeitschrift.

| Land | § 1 PflAV | Modul | Seite (Buch/Zeitschrift) | § 8 |
|---|---|---|---|---|
| Burgenland | Landesbibliothek 3/2, UB Wien 2/1 | stimmt | 2/3, 1/2 stimmt | stimmt |
| Kärnten | Landesbibliothek 2/1, UB Klagenfurt 3/2 | stimmt | 1/2, 2/3 stimmt | stimmt |
| Niederösterreich | Landesbibliothek 3/2, UB Wien 2/1 | stimmt | 2/3, 1/2 stimmt | stimmt |
| Oberösterreich | Landesbibliothek 3/2, UB Linz 2/1 | stimmt | 2/3, 1/2 stimmt | stimmt |
| Salzburg | Landesarchiv 2/1, UB Salzburg 3/2 | stimmt | 1/2, 2/3 stimmt | stimmt |
| Steiermark | Landesbibliothek 2/1, UB Graz 3/2 | stimmt | 1/2, 2/3 stimmt | stimmt |
| Tirol | Landesarchiv 2/1, ULB Tirol 3/2 | stimmt | 1/2, 2/3 stimmt | stimmt |
| Vorarlberg | Landesbibliothek 3/2, ULB Tirol 2/1 | stimmt | 2/3, 1/2 stimmt | stimmt |
| Wien | Wienbibliothek 2/1, UB Wien 3/2 | stimmt | 1/2, 2/3 stimmt | stimmt |

§ 8: je ein Stück an die drei Stellen; Modul und erste Seitentabelle stimmen. Nur der Satz in K1-1 ist falsch.

### 2. Funktionen

| Funktion | Stelle | stimmt / Abweichung |
|---|---|---|
| `stellenDruck` | § 1 PflAV | stimmt |
| `stellenMedien` | § 8 PflAV | stimmt |
| `angebote` | §§ 2 Abs 1, 9 Abs 1 PflAV | stimmt |
| `periodisch` | § 1 Abs 1 Z 5 | stimmt |
| `selbstverlegerIstMedieninhaber` | § 1 Abs 1 Z 3, Z 8 lit b | stimmt |
| `einordnung` | § 43a Abs 1, 3; §§ 6, 7 PflAV | stimmt |
| `Herkunft` | § 50 Z 1 bis 3 | stimmt für Druckwerke und Medienwerke |
| `Kleinwerk`, `kleinwerkAnNationalbibliothek` | §§ 5, 12 PflAV | Tourismus fehlt (K2-6), sonst stimmt |
| `pflichtiger` | § 43 Abs 1, 2 | stimmt |
| `abzuliefern`, `nurNationalbibliothek`, `summe` | §§ 1, 8 PflAV | stimmt |
| `pflicht` | §§ 43, 43a, 50; §§ 5, 12 PflAV | stimmt (siehe Frage 4) |
| `angebotErfuellt` | § 43 Abs 3; §§ 2 Abs 2, 9 Abs 2 PflAV | stimmt |
| `monatsfristEnde` | Art 5 EuFrÜb | stimmt |
| `ablieferungsfristEnde` | § 44 Abs 1 Satz 1 | stimmt |
| `uebermittlungsfristEnde` | § 44 Abs 1 Satz 2; §§ 2, 9 PflAV | stimmt |
| `rechtzeitig` | | stimmt |
| `fristFuer` | § 44 Abs 1, § 50 | stimmt, K4-3 |
| `grenzeCent`, `verguetung` | § 44 Abs 3, 4 | Beträge, Grenzen und Lizenzaufwand stimmen; § 50 fehlt (K2-7) |
| `strafe` | § 45 Abs 2, 4; 2 180 Euro | stimmt außer kleines Werk (K3-1) |
| `zugangslage` | § 43b Abs 3 | Z 2 und Medientyp verkürzt (K2-2) |
| `ablieferung` | § 43b Abs 3 bis 5 | § 50, § 44 Abs 5/6, Medientyp fehlen (K1-3, K2-1, K2-2) |
| `ablieferungsfrist` | § 44 Abs 1a | falsch am Monatsende (K1-2) |
| `schwelleCent`, `verstaendigungNoetig`, `anteilNationalbibliothek` | § 44 Abs 5, 6 | Rechnung stimmt, Docstring von `klein` unvollständig (K1-4) |
| `sperreZulaessig` | § 43d Abs 1 | stimmt |

### 3. §§ 5, 12 PflAV mit § 50 Z 4
§ 1 gilt nicht unmittelbar, § 5 Satz 2 verweist aber für die Zahl darauf: „die dieser nach § 1 zustehende Stückzahl“. Beim Druckwerk bekommt die Nationalbibliothek also 2 Stück. Nach § 12 sind es „jeweils ein Stück“. Je Art: Schülerzeitung, Fahrplan (nicht innerbetrieblich), kulturell/wissenschaftlich/religiös/Verein, Amt oder Interessenvertretung: Druckwerk 2, sonstiges 1. Aushang (geselliges Leben) und Wirtschaftshilfsmittel: nur Druckwerk, 2. Handelskataloge der genannten Branchen: 2 bzw. 1. Tourismus: nur als sonstiges Medienwerk, 1 (fehlt, K2-6). Andere Hilfsmittel: nichts. Anbieten entfällt. Modul stimmt bis auf den Tourismus.

### 4. § 43 Abs 2 gegen § 50 Z 1
‚Keine Pflicht‘ trägt. § 50 nimmt von § 43 nur Abs 4 mit, Abs 2 gilt für diese Medien also nicht. § 43 Abs 2 wird nicht leer: Er trifft weiter Werke, die nicht von einem ausländischen Medienunternehmen stammen (etwa ein im Ausland verlegender Einzelner ohne Unternehmen), und die fast nur im Inland verbreiteten. Die Anmerkung im RIS zu § 50 (nicht ausführbare Novellenanweisung) ändert den geltenden Wortlaut ‚Medienunternehmen‘ nicht. Auf der Seite wirken die beiden Sätze für Laien widersprüchlich (K3-2).

### 5. § 44
Abs 1: Beginn der Verbreitung bzw. Herstellung: stimmt. Anbieten in derselben Frist, Übermittlung binnen eines weiteren Monats ab Einlangen: stimmt. Verschiebung: Das Modul nimmt Art 5 EuFrÜb (gesetzliche Frist, vor deren Ablauf zu handeln ist, in einer Verwaltungssache). Das passt; § 33 AVG ist auf Verfahrensfristen zugeschnitten und würde den Karfreitag mitnehmen, den das Modul offen lässt, was vertretbar ist. Abs 1a: zusätzlicher Monat richtig erfasst, zwei Lesarten am Monatsende falsch verrechnet (K1-2). Abs 3, 4: Hälfte, sechs Wochen, ‚übersteigt‘: stimmt. Abs 5: über 250 Euro verständigen, Anteil darüber: stimmt; fehlende Wiederholung als Voraussetzung (K2-1). Abs 6: alle Kosten ab dem ersten Cent: Rechnung stimmt, Voraussetzungen im Text verkürzt (K1-4).

### 6. §§ 43b, 45
Aufforderung als Entstehungsvoraussetzung: stimmt. Ausnahmen Abs 4 Z 1 bis 4 im Modul vorhanden, Abs 5 Z 1 und 2 zusammengefasst, vertretbar. Strafe erst nach Bescheid: trägt (§ 45 Abs 2 nennt § 43b nicht). ‚Kostenlose Anmeldung‘ trägt als Kurzform von Abs 3 Z 2 nur zusammen mit ‚richtet sich an die Allgemeinheit‘ (K2-2). § 50 fehlt (K1-3). § 43d Abs 1: stimmt.

### 7. Seite, Satz für Satz

| Satz (gekürzt) | Stelle | Ergebnis |
|---|---|---|
| Von jedem Buch und jeder Zeitschrift … auf eigene Kosten … | §§ 43, 50; § 1 PflAV | verkürzt: ‚verlegt‘ und Ausnahmen fehlen oben; K4-1 |
| Zusätzlich anbieten an Parlament und Bundeskanzleramt | § 43 Abs 1 Z 2 | stimmt |
| Für beides ein Monat ab Verbreitung | § 44 Abs 1 | stimmt |
| Stand, verbindlich ist der kundgemachte Text | | in Ordnung |
| Medieninhaber ist, wer gestaltet und Herstellung, Verbreitung … | § 1 Abs 1 Z 8 | unvollständig (K2-5) |
| Selbstverlag, sofern größerer Personenkreis und Massenherstellung | Z 3, Z 8 lit b | stimmt |
| Ausland verlegt, Inland hergestellt: Hersteller | § 43 Abs 2 | ‚und erscheint‘ fehlt (K2-4), K3-2 |
| Mehrere Orte: der erstgenannte | §§ 3, 10 PflAV | stimmt (für sonstige Medienwerke § 10) |
| Periodisch … | § 1 Abs 1 Z 5 | stimmt |
| Sonstiges Medienwerk vor allem CD-ROM, DVD | § 6 | stimmt |
| Tabelle: Nationalbibliothek 2/2/1 | §§ 1, 8 | stimmt |
| Tabelle: Landesstelle, Universitätsbibliothek | §§ 1, 8 | stimmt |
| Tabelle: Parlament und Bundeskanzleramt je 1, 1 Monat | §§ 2, 9; § 44 Abs 1 | stimmt |
| Monatsfrist ab Verbreitung, beim Hersteller ab Herstellung | § 44 Abs 1 | stimmt |
| Freier Tag: nächster Werktag | Art 5 EuFrÜb | stimmt, K4-2 |
| Verlangen binnen Monat, Übermittlung binnen weiterem Monat | § 43 Abs 1 Z 2, § 44 Abs 1 | stimmt |
| Zeitschriften: laufender Bezug | § 43 Abs 3 | stimmt |
| Gebunden und broschiert: nur gebunden | § 4 PflAV | stimmt, K3-9 |
| Bundesland nach Verlags- oder Erscheinungsort | §§ 1, 8 | Herstellungsort fehlt (K2-4) |
| Sonstiges Medienwerk überall eines | § 8 | stimmt |
| Dazu immer 2 an die Nationalbibliothek | § 8 | falsch (K1-1) |
| Tabelle nach Bundesland | §§ 1 | stimmt |
| Beispiel Buch aus Wien 2/1/2 | § 1 | stimmt |
| Schülerzeitungen, Fahrpläne, Hilfsmittel nur an die Nationalbibliothek | §§ 5, 12 | Lücken (K2-6) |
| Andere Hilfsmittel, etwa Fahrscheine: keine Pflicht | § 5 Satz 1 | stimmt |
| Aushänge, Wirtschaftsdrucke, Kataloge: eigene Regeln | § 5 Z 3, 5, 6 | leer (K3-3) |
| Ob dieselbe Frist und Strafe gelten, ist offen | §§ 5, 45, 50 | Frist offen stimmt, Strafe K3-1 |
| Nationalbibliothek darf selbst sammeln | § 43b Abs 1, 2 | stimmt (verkürzt) |
| Abliefern erst nach Aufforderung und nur bei … | § 43b Abs 3, 5 | K1-3, K2-1, K2-2 |
| Bei unzumutbarem Aufwand keine Aufforderung | Abs 5 | unvollständig (K3-6) |
| Nichts bei Ton/Video, Persönlichem, schon Gedrucktem | Abs 4 | K2-3, K3-6 |
| Frist ein Monat ab Aufforderung, Verlängerung | § 44 Abs 1a | stimmt |
| Über 250 Euro vorher verständigen, sie trägt den Rest | § 44 Abs 5 | im Kern stimmt, K3-6; ohne Wiederholung keine Ablieferung fehlt |
| Unentgeltlich bzw. junge Unternehmen: alle Kosten | Abs 6 | falsch verkürzt (K1-4) |
| Grundsätzlich gratis; nur über 145/72 Euro | § 44 Abs 3, 4 | K1-6 |
| so auch VwGH 98/01/0290 | | K3-4 |
| Reine Tonträger und Filme nicht | § 43a Abs 1 | stimmt |
| Programme, reine Unterhaltung nicht; Lernspiele ja | § 7 | K3-5 |
| Amtliche Werke, fremde Staaten, internationale Einrichtungen | § 50 Z 2, 3 | stimmt |
| Ausländische Medienunternehmen | § 50 Z 1 | stimmt, K3-2 |
| Bibliothek kann Bescheid verlangen | § 45 Abs 1 | stimmt |
| Geldstrafe bis 2 180 Euro | § 45 Abs 2 | stimmt |
| Online: Strafe erst nach Bescheid | § 45 Abs 2 | stimmt |
| Jedes Medienwerk Impressum: Inhaber, Hersteller, Orte | § 24 Abs 1, § 50 | K1-5 |
| Zeitschriften: Anschriften, Herausgeber, Offenlegung | § 24 Abs 2, § 25 | stimmt; die Anschrift der Redaktion könnte genannt werden. Die Erleichterung für kleine Medien (§ 25 Abs 5) betrifft nur elektronische |
| Beispiele bei den Fragen | | K3-7 |
| Keine ISBN/ISSN-Pflicht im MedienG | | im gelesenen Umfang stimmt |
| Universität, Dissertation zusätzlich Nationalbibliothek | § 86 Abs 1, 2 UG | stimmt, K3-8 |
| Pädagogische Hochschule: Masterarbeit | § 49 HG | stimmt, K3-8 |
| Fachhochschule: Masterarbeit | § 19 Abs 3 FHG | stimmt, K3-8 |

Bibliotheksnamen: entsprechen §§ 1 und 8 PflAV. Die Links antworten (Klagenfurt: K4-7). Wohin man schickt, ist über die Links für Buch und Zeitschrift nachvollziehbar; die meisten führen auf Startseiten.

### 8. Die vier Fragen
Selbstverlag, Vereinszeitung, teures Buch: richtig und ausreichend kurz. Newsletter: richtig nur, wenn er nicht unter § 50 fällt (Vereins-Newsletter, K1-3) und mindestens viermal im Jahr kommt; ‚das Gesetz sie erlaubt‘ ist schwer verständlich. Praktischer Weg fehlt (K4-6).

### 9. offen, nicht geregelt, none, keine
`pflichtiger = none` und `monatsfristEnde = none` sind dokumentiert. `fristFuer` vermischt drei Lagen (K4-3). ‚keine‘ bei `ablieferung` ist in den Fällen Abs 4 und 5 berechtigt. Bool statt Wertung: `ohneMeinungsbildung` (K2-3). Marken: bis auf K4-5 wird dort gerechnet. Nicht-modelliert-Gründe: p44/abs5/satz2 trägt nicht (K2-1); die übrigen tragen.

### 10. Rechtsprechung
VwGH 98/01/0290: Aussage passt (unentgeltlich außer im Vergütungsfall; § 43 Abs 1 Z 1, § 44 Abs 3 MedienG alt, Verordnung 1981). Im Volltext steht »Von diesem Ausnahmefall abgesehen ist demnach kostenlos, "auf eigene Kosten" im Sinne des § 1 der Verordnung BGBl. Nr. 544/1981, abzuliefern«; das Zitat im Modul hat die Form des Rechtssatzes. Auf der Seite fehlt der Hinweis auf die alte Rechtslage (K3-4).
LVwG NÖ AV-1123/001-2023: Bescheid ersatzlos behoben, weil die Leistungsfrist nach § 59 Abs 2 AVG fehlte. Aussage passt.

### 11. Werkzeuge
`tools/stellen.py --streng` (neue Lean-Dateien): 68/68 Absätze, 148/148 Sätze, 0 Fehler. `tools/hinweise.py --nur-fehler` (ganzes Repo): 0 Fehler. `tools/zitate.py` (neue Dateien und Seite): OK. `verify/kernlogik.py`: 0 harte Verstöße, 2 bestehende Warnungen. `verify/test_pflichtexemplare.py`: 2 Tests OK; er prüft nur die Tabellen, nicht die Sätze daneben (deshalb blieb K1-1 unbemerkt). `site/build.py`: Seite in Seitenliste und Menü eingetragen, in Ordnung; die Seite wurde hier nicht gebaut.

## Gate

Volles Gate am 24. Dezember 2026 auf `1131517de`: alle Spalten 0, auch die Negativkontrollen.

# Review PR #1606

Inoffiziell, keine Rechtsauskunft. Nur gelesen, nichts gebaut, kein Gate, keine Mutation. Stichtag 31. 12. 2026.
Pfade sind relativ zum Repo; ohne Vorsatz unter `AustrianLawLean/`.

## Zahl je Klasse

| Klasse | Zahl |
|---|---|
| K1 (falsches Rechtsergebnis) | 3 |
| K2 (unehrlicher Typ, Umkehrschluss, Widerspruch) | 4 |
| K3 (fehlende Prüfung) | 6 |
| K4 (Text) | 7 |

**Vor dem Merge zu beheben:** K1-1 bis K1-3, K2-1 bis K2-4, K3-1 (`stellen.py --streng`), K3-2 (ElWG 2025 und EABG
mindestens als Vorbehalt in Modulen und Fragen).

## K1

### K1-1 `sonstigeVermoegenswerte` kennt den Kostenzuschuss nicht
`KtnChancG/Einkommen.lean` (`def sonstigeVermoegenswerte`).
§ 18 Abs 1 Satz 2 K-ChG: „§ 6 ist mit der Maßgabe zu beachten, dass das verwertbare Vermögen des Menschen mit
Behinderung außer Ansatz zu bleiben hat.“
Die Funktion hat nur `inEinrichtung` und gibt bei einem Kostenzuschuss `.zaehlt wert`. `anrechenbareErsparnisse` im selben
Modul hat den Parameter `kostenzuschuss` und gibt dort 0.
Vorschlag: Parameter `kostenzuschuss` ergänzen, dann `.frei`; Beispiel oder Satz dazu.

### K1-2 Frist beim Geschenknehmer gibt „nein“, wo das Modul „offen“ sagt
`KtnChancG/Ersatz.lean:221-232` (`fristEnde`, `rechtzeitigGestellt`), Lesart im Kopf, Zeilen 26-28.
§ 19a Abs 1 K-ChG: „wurde verwertbares Vermögen verschenkt oder ohne entsprechende Gegenleistung übertragen, so endet die
Frist drei Jahre nach der Schenkung oder Übert[ragung]“.
Bei einer Schenkung vor der Leistung liefert `fristEnde` Schenkung + 3 Jahre, auch wenn das vor dem Leistungsjahr liegt.
`rechtzeitigGestellt` sagt dann `.nein`, obwohl der Anspruch erst später entsteht. Der Kopf sagt „die Frage bleibt offen“.
Vorschlag: endet die Frist vor dem Ende des Leistungsjahres, `some .offen`.

### K1-3 Erbenersatz ohne die Art der Leistung
`KtnChancG/Ersatz.lean:123` (`ersatzErben`).
§ 19 Abs 2 Satz 1 K-ChG bindet den Übergang an die Leistungen nach Abs 1 („für alle Leistungen nach Abs. 1“).
`ersatzBezieher` prüft das über `erfasst : Bezug → Bool` (Zeile 90), `ersatzErben` nicht. Erben nach einem Bezug, der nicht
erfasst ist (etwa nach §§ 12, 16, nicht stationär nach § 13a, oder unter der Schwelle bei § 8), bekommen einen Betrag.
Vorschlag: `Bezug` als Eingabe, nicht erfasst gibt `some 0`; Leistungsdatum wie bei `ersatzBezieher` prüfen.

## K2

### K2-1 `unterhaltsErsatz` gibt „ja“, nur weil keine Ausnahme greift
`KtnChancG/Ersatz.lean:152`.
Ersatz aus Unterhalt besteht nur im Rahmen der Unterhaltspflicht; nach § 19a Abs 2 ist „auf deren wirtschaftliche
Verhältnisse und ihre sonstigen Sorgepflichten Bedacht zu nehmen“. Keine Eingabe fragt, ob ein Unterhaltsanspruch besteht
oder die Person leistungsfähig ist. Vorschlag: Eingabe `unterhaltsanspruch : Wertung` und mit `.und` verbinden, sonst
höchstens `.offen`.

### K2-2 `rueckerstattungGeschuldet` sagt „nein“, obwohl Kostenersatz möglich bleibt
`KtnChancG/Pflichten.lean:127` und `ohne_verletzung_keine_rueckerstattung` (Zeile 281).
Die Beschreibung fragt nach „Rückerstattung oder Ersatz“. Ohne Anzeigeverletzung, unwahre oder verschwiegene Angaben ist
die Antwort `.nein`; der Kostenersatz nach § 19 Abs 1 (lit c, d: nachträgliches Einkommen und Vermögen) hängt davon nicht
ab. Vorschlag: „oder Ersatz“ streichen und auf `KtnChancG.Ersatz` verweisen.

### K2-3 Lesart zu § 73 Abs 3 Sbg. LEG als Tatsache
`SbgLEG/Strafen.lean:45` und `:114` (`sbg_klein_mindest_null`), Lesart Zeilen 25-29.
Das Modul nennt selbst die Gegenlesart (10 000 € Mindeststrafe für § 30 Abs 3 unabhängig von der Kundenzahl) und rechnet
trotzdem eine Seite; Befund und Satz sagen „Ohne Großnetz hat keine Tat eine Mindeststrafe“.
Vorschlag: für `z6a30` im kleinen Netz offen (`none`) oder den Satz auf die übrigen Tatbestände beschränken.

### K2-4 § 10 Stmk. FlUGG nur zur Hälfte
`StmkFleischUGG/Gesetz.lean:157-161`.
§ 10: „Aufsichtsorgane, die ihre Verpflichtungen gemäß § 5 Abs. 1 und 2 verletzen, begehen eine Verwaltungsübertretung“.
Eingabe und Beschreibung nennen nur § 5 Abs 1; wer nur Abs 2 verletzt, bekommt bei wörtlicher Eingabe
`.nichtDieserTatbestand`. Vorschlag: Eingabe auf „§ 5 Abs 1 oder 2“ erweitern und benennen.

## K3

1. **`tools/stellen.py --streng` über die Module des PR: 36 Fehler** (ohne `--streng`: 0 Fehler). 25 in
   `KtnChancG/Einkommen.lean` (§ 6 Abs 4 lit a bis l, Abs 8), 8 bei `KrntIPPC/Aenderung.lean` und
   `Betreiberpflichten.lean` (§ 5 Abs 3 K-IPPC-AnlG), 3 in `KrntVStR/Sitzung.lean` (§ 36 Abs 2 Satz 6, § 38 Abs 2 Satz 1
   und 3). Auch mit allen `KtnChancG`-Modulen bleiben es 36. PAKET.md verlangt 0. Gründe stehen teils in Prosa („Nicht
   modelliert“), aber nicht als `@nicht-modelliert` oder `@key`.
2. **ElWG 2025 und EABG fehlen** (`Elektrizitaet/Strafrahmen.lean`, `SbgLEG/Strafen.lean`, `VbgEWG/Strafen.lean`,
   `Fragen/ElektrizitaetLaender.lean`). Nach § 1 ElWG (BGBl. I Nr. 91/2025, Verfassungsbestimmung) sind dessen
   Bestimmungen bis auf eine Aufzählung Bundessache; § 188 Abs 1 hebt das ElWOG 2010 auf; § 177 enthält eigene
   Verwaltungsstrafen für Netzbetreiber. Ob die Netzzugangs-Tatbestände der Länder (§ 73 Abs 1 Z 6 Sbg, § 62 Abs 1 lit c
   Vbg) noch angewendet werden, ist nicht geprüft; die Fragen antworten mit „Ja“ und „Nein“ ohne Vorbehalt. Ab 1. 1. 2027
   braucht nach § 13 EABG die Errichtung, der Betrieb und die Änderung von Energieanlagen eine Genehmigung nach diesem
   Bundesgesetz (Übergang § 63); das berührt § 73 Abs 1 Z 10 Sbg und § 62 Abs 1 lit a, b Vbg samt
   `frage_vbg_aenderung_ohne_bewilligung`. Vorschlag: Vorbehalt in Kopf, Befunden und Fragen, oder die Fragen zum
   Netzzugang streichen.
3. **RL (EU) 2024/1785** (Änderung der Industrieemissionsrichtlinie, Umsetzung bis 1. 7. 2026) wird bei den
   IPPC-Modulen Burgenland und Kärnten nicht erwähnt. Schwellen in den Anhängen können sich ändern.
4. **Oö. Gemeinde-Unfallfürsorge:** Für laufende Fälle bis 25 % ist BGBl. II Nr. 245/1999 maßgebend; nicht gelesen
   (`OoGemUnfallVO/Abfindung.lean:28`, im Modul offengelegt). Die Tabelle nützt nur Altfällen.
5. **StmkZLG, Postlauf:** Das Modul rechnet Fristenden nach § 33 Abs 2 AVG, sagt aber nicht, ob der eingegebene Tag die
   Aufgabe oder das Einlangen ist; § 33 Abs 3 AVG (Tage des Postlaufs zählen nicht) fehlt.
6. **KrntFleischUG, `istErklaerung`:** ebenso zum Antragstag nichts über den Postlauf (§ 108 Abs 4 BAO).

## K4

1. `Fragen/ElektrizitaetLaender.lean:22` und `:32`: `frage_sbg_netzzugang_klein` und `_mindest` haben dieselbe Aussage.
   `_mindest` streichen.
2. `KtnChancG/Kuerzung.lean`: `ausmass` gibt bis 50 v. H. „zulässig“, ohne „stufenweise“ und ohne Tatbestand;
   `verwirkungsRahmen` ohne die Voraussetzung, dass andere Gesetze ausreichend Vorsorge treffen. Im Namen oder Text sagen.
3. `KtnChancG/Einkommen.lean:131` `freibetragKostenbeitrag`: Beschreibung „nebeneinander“, das Gesetz sagt „oder“; die
   Funktion antwortet nur, wenn beide Beträge gleich sind. Beschreibung angleichen.
4. K-ChG: § 330a ASVG (kein Pflegeregress) wird nirgends erwähnt. Ein Satz im Kopf von `Ersatz.lean`, dass er die hier
   gerechneten Fälle nicht berührt oder wo er sie berührt.
5. `TirSBBAV/Abschluss.lean:31`: Die Lücke zwischen § 24 und § 21 ist enger als beschrieben: schon eine Teilprüfung nach
   § 19 Abs 3 und drei nach § 20 Abs 2 übersteigen die Grenze, ohne dass § 21 greift.
6. `BgldIPPC/Seveso.lean:103`: Name `untere_klasse_kein_bericht` klingt verneinend, der Satz endet auf `some true`
   (Hinweis von `hinweise.py`).
7. Gesetzesnummern sind je Land mehrfach vergeben (20000218, 20000005, 20000433, 20000607). Stellenschlüssel wie
   `20000218/p19/...` sind damit mehrdeutig; `saetze.py KtnChancG "§ 50"` traf ein steirisches Gesetz. Nur `p20` trägt
   `@LKT…`. Kein Fehler im Rechtsergebnis; eigenes Issue.

## Wortvergleich (eigene Stichprobe gegen den RIS-Text)

| Funktion | Stelle | Ergebnis |
|---|---|---|
| `erfasst`, `anlassTraegt`, `ersatzBezieher` | K-ChG § 19 Abs 1, 2a | stimmt |
| `ersatzErben` | § 19 Abs 2 | Abweichung K1-3 |
| `unterhaltsErsatz` | § 19 Abs 3, 3a, § 19a Abs 2 | Abweichung K2-1 |
| `fristEnde` | § 19a Abs 1 | Abweichung K1-2 |
| `nothilfeErfasst`, `nothilfeHoehe`, `geschenknehmerErsatz`, `uebergangHoehe` | §§ 19, 20, Anlage 1 | stimmt |
| `sonstigeVermoegenswerte` | § 6 Abs 8, § 18 Abs 1 | Abweichung K1-1 |
| `anrechenbareErsparnisse`, Freibeträge | § 6 Abs 4, 4a, 8, 8a | stimmt |
| Anzeige, Einstellung, Strafen | §§ 25, 26, 29, 50 | stimmt (Rückerstattung: K2-2) |
| Abfindungstabelle, `abfindbar`, `massstab` | GUFG § 29, VO LGBl 3/1972 | stimmt, alle Werte |
| `rahmen` Salzburg | § 73 Abs 1 bis 3 | Listen stimmen; K2-3 |
| `rahmen` Vorarlberg | § 62 Abs 1 bis 4 | stimmt |
| IPPC/Seveso Burgenland | Schwellen, Fristen | stimmt |
| IPPC Kärnten | §§ 1 bis 3, 6b, 7, 9, 9c | stimmt |
| Zusammenlegung | ZLG §§ 14, 20, 27, 37 | stimmt (Lesarten benannt) |
| Sozialbetreuungsberufe | Tir §§ 19 bis 24 | stimmt |
| Fleischgebühren Kärnten | Verordnung, alle Tarife | stimmt |
| Fleischgebühren Steiermark | VO §§ 2 bis 4, Gesetz § 2 Abs 3 | stimmt |
| Strafrahmen Fleisch Steiermark | § 10 | Abweichung K2-4 |
| Villacher Stadtrecht, Sportbeirat | §§ 19 bis 39, Statut §§ 4, 5, 7 | stimmt (Annahmen benannt) |

## Stichprobe aus den mitgelieferten Reviews

Sechs behobene Punkte nachgesehen, alle im Code: K-ChG F6 (`ersatzErben` stationär), K-ChG F4 (ältere Zeiten offen),
ZLG Nr 6 (Anspruch über lit a offen), ZLG Nr 7 (Fassung nach Rechtskraft), Stadtrechte Nr 1 (`nachFuenftemJahr`),
Stadtrechte Nr 9 (über 45 offen).

## Fragen

Die Antworten sind bis auf K3-2 haltbar. Zu viele und zu ähnliche Fragen gibt es bei Fleisch (mehrere reine
Tarifbeträge) und Elektrizität (sechs Fragen an Netzbetreiber, für den Alltag ohne Nutzen: Netzzugang auf höchstens zwei
kürzen). Nützlich im Alltag: K-ChG (Ersparnisse, Elternkosten, Abwesenheit, Ermahnung), Zusammenlegung (Zweimonatsfrist),
Sozialbetreuungsberufe (Wiederholung), IPPC (Anzeige vor Änderung).

## Übersichtsseiten (Vorschläge, höchstens fünf)

1. Fristen: Bescheid verlangen binnen zwei Wochen (K-FlUGG § 12 Abs 1).
2. Fristen: zwei Monate nach Übernahme, Wertausgleich und Neubewertung (ZLG Stmk § 37 Abs 1, § 20 Abs 3).
3. Meldepflichten: Änderung einer IPPC-Anlage vier Wochen vorher (K-IPPC-AnlG § 3 Abs 4; Bgld. IAG § 4 Abs 3).
4. Beträge: Fleischuntersuchung (Steiermark Pauschale 37,60 und 14,20 €; Kärnten Basis 13,97 €).
5. Beträge: Ersparnis-Freibetrag im K-ChG (20-facher Richtsatz, § 6 Abs 8 lit b).

`vorpruefung.py` nennt dazu 14 Fristen- und Betragsfunktionen ohne Verweis in einer Übersicht.

## Werkzeuge

`stellen.py`: 0 Fehler. `stellen.py --streng`: 36 Fehler (K3-1). `hinweise.py` (Dateien des PR): 0 Fehler, 1 Hinweis.
`kernlogik.py`: 0 harte Verstöße. `doppelte-saetze.py`: nichts gemeldet. `zitate.py --offline`: je ein nicht gefundener
Gesetzestitel in Anführungszeichen in `OoGemUnfallVO/Abfindung.lean:51`, `SbgLEG/Strafen.lean:39`,
`VbgEWG/Strafen.lean:38`; hängt vom Zwischenspeicher ab, im Gate prüfen. `stand/`: nur Zugänge, nichts verloren.

## Nicht geprüft

- Kärntner Mindeststandard-Verordnung 2020 (kein Text im RIS-Dokument); weitere Verordnungen zum K-ChG mit Beträgen
  2026/2027 wurden per Titelsuche nicht gefunden.
- Ob die Landesbestimmungen zum Netzzugang neben dem ElWG 2025 noch gelten; Ausführungsgesetze der Länder dazu.
- BGBl. II Nr. 245/1999; Valorisierung 2027 in der Steiermark (keine Kundmachung gefunden); Mindestgebühren der
  VO (EU) 2017/625.
- Bgld. IAG § 12 Abs 2 Z 2; § 27 Abs 8 ZLG (20 v. H.); zitierte Entscheidung KLVwG-1761/7/2019. Die drei
  VwGH-Zahlen zum ZLG sind im RIS vorhanden.
- Mögliche Mitzählung der StGO-Stellen wegen der Nummernkollision.

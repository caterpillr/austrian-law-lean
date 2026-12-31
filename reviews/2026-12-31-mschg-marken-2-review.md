# Review MSchG Paket 2 (§§ 29 bis 50), Branch `mschg-marken-2`, Stand `b13bddd0e`

Unabhängig geprüft am 31. Dezember 2026. Nur gelesen: kein Bau, keine Mutation, kein Gate, nichts am Repo geändert. Keine Rechtsauskunft.

**Befunde: K1: 2 · K2: 7 · K3: 6 · K4: 3.** Vor dem PR beheben: K1-1, K1-2, K2-1 bis K2-6.

## K1: falsches Rechtsergebnis

### K1-1 Ferienhemmung fehlt: rechtzeitige Berufung und Kostenrekurs gelten als verspätet
`MarkSchG/Verfahren.lean`, `rechtsmittelRechtzeitig` (Z. 273-278), Theorem `rechtsmittelfrist_beispiele` (Z. 360-361).
- § 141 Abs 2 PatG (über § 40 MSchG): „Für das Berufungsverfahren gelten die Bestimmungen der ZPO sinngemäß mit Ausnahme des § 461 Abs. 2 ZPO“. Ebenso § 142 Abs 3 (Rekurs, über § 41 Abs 3) und § 143 (Revision, Revisionsrekurs, über § 42).
- § 222 Abs 1 ZPO: „Zwischen dem 15. Juli und dem 17. August sowie dem 24. Dezember und dem 6. Jänner werden die Notfristen im Berufungs- und Revisionsverfahren sowie im Rekurs- und Revisionsrekursverfahren gehemmt. Fällt der Anfang dieses Zeitraums in den Lauf einer solchen Notfrist oder der Beginn einer solchen Notfrist in diesen Zeitraum, so wird die Notfrist um die ganze Dauer oder um den bei ihrem Beginn noch übrigen Teil dieses Zeitraums verlängert.“
- Beispiel im Code: Kostenrekurs, Zustellung 4. Jänner 2027, eingebracht 19. Jänner 2027 = `.nein`. Die Frist beginnt in der Hemmung und endet erst um den 20./21. Jänner. **Der Satz beweist eine falsche Verspätung.**
- Berufung, Zustellung 1. Juli 2027: Das Modell sagt ab 2. September `.nein`, tatsächlich läuft die Frist um 34 Tage länger (Anfang Oktober).
- Nicht betroffen: Rekurs und Revisionsrekurs gegen die Rechtsabteilung (§§ 139, 140 PatG: AußStrG; § 23 Abs 1 AußStrG nimmt § 222 ZPO aus).
- Unsicherheit: Eine Entscheidung dazu habe ich nicht gefunden (drei Volltextsuchen; zwei OLG-Treffer ohne Bezug geprüft, zwei OPM-Treffer nicht geöffnet); der Befund ruht auf dem Wortlaut.
- Vorschlag: Hemmung für `endentscheidungNichtigkeit`, `kostenNichtigkeit`, `gesondertAnfechtbarNichtigkeit`, `berufungsurteilOLG` rechnen (ein vorhandener Baustein in `Grundlagen` wäre zu suchen), sonst für Tage nach dem rechnerischen Ende im betroffenen Fenster `.offen`. Testsatz ändern.

### K1-2 Duldung läuft schon vor der Eintragung der jüngeren Marke
`Loeschung.lean`, `duldungsEinwand` (Z. 130-133), Frage `frage_nach_fuenf_jahren_duldung`.
- § 30 Abs 3: „die Benutzung der jüngeren **eingetragenen** Marke während eines Zeitraumes von fünf aufeinanderfolgenden Jahren“; ebenso §§ 31 Abs 2, 32 Abs 2 („der eingetragenen Marke“).
- EuGH C-482/09 (Budvar) Rn 62: Die Frist beginnt erst mit Eintragung der jüngeren Marke, gutgläubiger Anmeldung, Benutzung und Kenntnis von Eintragung und Benutzung.
- Folge: Benutzung seit 2019 bekannt, Eintragung 2025, Antrag 2027: `.ja`, also `.abweisen`. Richtig: Antrag nicht verwirkt.
- Vorschlag: Eingabe als „seit wann Kenntnis von Eintragung und Benutzung nach der Eintragung“ fassen oder Eintragungstag als Parameter (Beginn = späterer der beiden Tage); Docstring, Frage und Antwort („eingetragene“) anpassen.

## K2: unehrlicher Typ, Widerspruch, falsche Angabe

### K2-1 § 30 Abs 5: schwache ältere Marke weist auch Doppelidentität und Bekanntheitsschutz ab
`Loeschung.lean` Z. 164-166, `Antrag30.einwand` / `ausgang30`.
- Zweiter Fall des Abs 5: „keine hinreichende Unterscheidungskraft erworben hat, um zu einer **Verwechslungsgefahr** gemäß Abs. 1 zu führen“. Art 8 Buchst b RL 2015/2436 beschränkt diesen Fall auf Anträge wegen Verwechslungsgefahr.
- `ausgang30 {doppelteIdentitaet := .ja, schwacheAeltereMarke := .ja}` = `.abweisen`.
- Der Feld-Docstring lässt außerdem die Bedingung des ersten Falls weg: „und nicht bis zu diesem Zeitpunkt Unterscheidungskraft im Sinne des § 33 Abs. 2 erworben hat“. Wer „wäre nach § 4 Abs 1 Z 3 bis 5 löschbar gewesen“ mit `.ja` füllt, obwohl die Marke durchgesetzt war, erhält fälschlich `.abweisen`.
- Vorschlag: zwei Felder (absoluter Grund ohne Durchsetzung; zu schwach für Verwechslung). Das zweite wirkt nur, wenn der Grund allein die Verwechslungsgefahr ist.

### K2-2 § 29b Abs 3 gegen Art 44 und 16 Abs 2 RL 2015/2436
`Widerspruch.lean`, `benutzungsnachweisNoetig` (Z. 211).
- Die Richtlinie verlangt den Nachweis erst, wenn die Fünfjahresfrist nach Art 16 abgelaufen ist; sie zählt ab Ende der Widerspruchsfrist bzw. Ende des Widerspruchsverfahrens. Das Modell zählt ab Registrierung (so der österreichische Wortlaut).
- Im Fenster dazwischen: `true`, ohne Glaubhaftmachung `widerspruchErfolg` = `.nein`; unionsrechtlich wäre kein Nachweis nötig.
- Die Modul-„Spannung“ nennt nur § 30 Abs 6 und behauptet keinen Unionsrechtsbezug; „Richtlinie nicht gelesen“.
- Vorschlag: im Fenster `Wertung.offen` und die Richtlinie unter „Spannungen“ nennen.

### K2-3 Verspätete Benutzungseinrede zählt
`Widerspruch.lean`, `benutzungsnachweisNoetig`/`widerspruchErfolg`.
- § 29b Abs 1 Satz 2: „Innerhalb dieser Frist hat der Markeninhaber gegebenenfalls auch die Einrede der mangelnden Benutzung … zu erheben.“ Der Schlüssel `p29b/abs1/satz2` steht auf `widerspruchErfolg`, aber keine Eingabe fragt, ob die Einrede in der Frist kam (`verlangt : Bool`).
- Folge: späte Einrede, `glaubhaft = .nein` ergibt `.nein` (Widerspruch scheitert).
- Vorschlag: Eingabe in `verlangtInDerFrist` umbenennen und im Docstring sagen, oder eigener Parameter.

### K2-4 `schonfristBeginn` kann ein laufendes Widerspruchsverfahren nicht ausdrücken
`Verfall.lean` Z. 88-91. § 33a Abs 1a: ohne Widerspruch ab Ende der Widerspruchsfrist, sonst erst „nach rechtskräftiger Entscheidung eines Widerspruchsverfahrens“. `none` steht sowohl für „kein Widerspruch“ als auch (naheliegend) für „noch nicht erledigt“. Ein Verfahren, das seit mehr als fünf Jahren läuft, liefert „Verfall ja“. Vorschlag: eigener Typ mit `keinWiderspruch | anhaengig | erledigt d`; bei `anhaengig` `.nein`.

### K2-5 „Die Funktion antwortet dort offen“ stimmt nur für zwei Funktionen
Kopf `Verfall.lean` (Geltung) und `Loeschung.lean` (Geltung, „dort offen“). Ein Datum prüfen nur `verfallWegenNichtbenutzung` und `ausgang30`. `verfallAlsGattungsbezeichnung`, `verfallWegenIrrefuehrung`, `frueherVerfallstag`, `wirkung`, `loeschung32a`, `loeschungAusUnterlassungsanspruch`, `loeschung33`, `nichtbenutzungsEinwand`, `agentenGrund`, `mitGegenschrift` antworten auch für Anträge vor dem 14. Jänner 2019 (§ 77f Abs 1: altes Recht; für §§ 34a, 39 ausdrücklich Satz 2). `mitGegenschrift false` umgeht die Datumsgrenze von `ausgang30`. Vorschlag: Datum ergänzen oder den Satz auf die zwei Funktionen beschränken.

### K2-6 „Im Volltext gelesen“ widerspricht dem Bericht
`Widerspruch.lean` (4Ob189/14v, 4Ob176/24x) und `Verfall.lean` (4Ob186/21p, 4Ob98/14m) sagen „Im Volltext gelesen“; der Bericht des Autors sagt zu allen vier „Nur Ausschnitte“. Entweder ganz lesen oder die Module ändern. Inhaltlich (Stichprobe an Ausschnitten) trägt 4Ob189/14v Punkt 3 die Aussage zur bekannten Marke (alte Fassung).

### K2-7 `Schutz.loeschbarWegenNichtbenutzung` widerspricht `Verfall.verfallWegenNichtbenutzung`
`Schutz.lean` Z. 944 kennt keine Schonfrist: ohne Benutzung `true`, auch bei einer gerade eingetragenen Marke. `Verfall` sagt `nein`. Das Paket schreibt in `Schutz.lean`, die Schonfrist sei in `Verfall` gerechnet, lässt aber die alte Funktion (mit `@key p33a/abs1`) und ihre Nutzer (`Fragen/Wettbewerb.lean`, `Faelle/Sonnenbrot.lean`) unverbunden. Altbestand, durch das Paket sichtbar. Vorschlag: Docstring „setzt voraus, dass die Schonfrist vorbei ist“ oder an `Verfall` binden.

## K3: fehlende Prüfung

- **K3-1** `Verfahren.lean` Z. 269/278 und Zweifel: Gesondert anfechtbare Beschlüsse haben eine Frist: § 142 Abs 3 PatG verweist auf die ZPO, § 521 Abs 1 ZPO: „Die Rekursfrist beträgt 14 Tage“ (vier Wochen nur bei Endbeschluss und Aufhebungsbeschluss nach § 519 Abs 1 Z 2). RW0000832 (OLG Wien 34R47/15d, 2015) stützt sich selbst auf § 521 ZPO; § 521 gilt heute unverändert mit 14 Tagen. Ebenso ist das Wochenende nicht offen: § 126 Abs 2 ZPO (für AußStrG-Sachen über § 23 AußStrG) verschiebt auf den nächsten Werktag. „offen“ ist vorsichtig, aber vermeidbar (K1-1 mit erledigen).
- **K3-2** `Loeschung.lean`, `loeschung32a`: „vorbehaltlich deren späterer Eintragung“ fehlt. Bei anhängigem oder später abgewiesenem Antrag auf die Angabe kommt `.ja`. Vorschlag: Eingabe und Ausgang „vorbehaltlich“ wie bei § 30 Abs 2a.
- **K3-3** `Widerspruch.lean`, `einigungsfristBis`: „insgesamt maximal sechs Monaten“. `min monate 6` gilt je Aufruf; ein zweiter Antrag bekommt wieder sechs Monate. Eingabe „schon gewährte Monate“.
- **K3-4** `zwingendeUnterbrechung`: ein Verfallsantrag **vor** der Zustellung liefert `.ja`; der Satz sagt „innerhalb einer Frist von zwei Monaten ab Zustellung“. Besser `.offen`.
- **K3-5** Fragen: Es fehlt die dringlichste: „Gegen meine Marke wurde Widerspruch erhoben, was muss ich tun?“ (§ 29b Abs 1 Satz 3: ohne Äußerung in der gesetzten Frist wird die Marke ohne weiteres Verfahren aufgehoben; Benutzungseinrede in derselben Frist). Gleiches für den Löschungsantrag (§ 39 Abs 3 und Abs 1a: Gegenschrift und Einreden).
- **K3-6** Übersicht „Fristen“, Vorschläge: Äußerung auf einen Widerspruch (Frist vom Patentamt; § 29b Abs 1); Gegenschrift samt Einreden (§ 39 Abs 1a, 3); Rekurs gegen den Widerspruchsbeschluss, zwei Monate (§ 139 Z 2 PatG); Berufung gegen die Nichtigkeitsabteilung, zwei Monate samt Hemmung (§ 141 Abs 2 Z 2 PatG).

## K4: Text

- **K4-1** Antworten: `frage_kosten_widerspruch` beginnt mit „Offen, soweit …“ (klare Antwort zuerst: „An das Patentamt 230 Euro“); 219 Euro nur, wenn Sie die Verhandlung beantragen (nicht bei Anberaumung von Amts wegen). `frage_nach_fuenf_jahren_duldung` sagt zuerst „Nein“ auf „seit Jahren“: besser „Nein, wenn es schon fünf Jahre sind …“. `frage_aehnliche_marke_widerspruch` sagt „Ja“, ohne früher angemeldet und Verwechslungsgefahr zu nennen; der Satz zur internationalen Frist ist nicht bewiesen. `frage_loeschung_wegen_nichtbenutzung` verschweigt, dass Sie die Benutzung nachweisen müssen (§ 33a Abs 5). `Marke.lean` (Firmenname/Domain): „schon als Ihr Kennzeichen galt“ braucht „bei der Anmeldung der anderen Marke“ und „für gleiche oder ähnliche Waren“.
- **K4-2** `loeschung32` und Modulzitat zu 34R145/15s: „früher als Unternehmenskennzeichen führte“ liest sich als „ehemals“. Entscheidend ist „früher als der Antragsteller“.
- **K4-3** `Verfahren.lean` Zweifel: § 122 Abs 1 PatG habe ich gelesen, er bestätigt die §§ 40 bis 55 ZPO (Abs 2: Rücknahme, Vorbehalt § 117). Der Vermerk „nicht gelesen“ kann entfallen. Beträge-Zeile 661 Euro: „für einen Antrag gegen eine Marke, je weitere Marke 320 Euro“.

## Wortvergleich (Pflichttabelle)

| Funktion | Stelle | Ergebnis |
|---|---|---|
| widerspruchsfrist(International) | § 29a Abs 1-3 | stimmt; Wochenende und Monatsende offen |
| rechtTaugt | § 29a Abs 1, 1a | stimmt; Abs 1a Satz 2 (Unionsmarke) ohne eigene Rechnung |
| widerspruchEingebracht | Abs 3-5 | stimmt |
| benutzungsnachweisNoetig | § 29b Abs 3 | Wortlaut stimmt; K2-2, K2-3 |
| widerspruchErfolg | § 29b Abs 1, 3 | K2-3 |
| zwingendeUnterbrechung / einigungsfristBis | Abs 3, 3a | K3-4 / K3-3 |
| widerspruchErledigt, muendlicheVerhandlung | Abs 6, 2 | stimmt |
| loeschungNach29 | § 29 | stimmt (`offen` statt nein) |
| duldungsEinwand | §§ 30-32 | K1-2 |
| nichtbenutzungsEinwand | § 30 Abs 6 | stimmt |
| Antrag30, ausgang30 | §§ 30, 34a Abs 2, 39 Abs 1a | Einredenausschluss nur für Abs 3, 5, 6: stimmt; K2-1 |
| mitGegenschrift, agentenGrund, agentenVerfuegung | §§ 39 Abs 3, 30a | stimmt; K2-5 |
| loeschung31 / 32 / 32a | §§ 31, 32, 32a | 31 stimmt; K4-2; K3-2 |
| loeschungAusUnterlassungsanspruch, loeschung33 | §§ 32b, 32c, 33 | stimmt |
| schonfristBeginn / Vorbei | § 33a Abs 1a, 1b, § 77f Abs 3 | K2-4; 1b ist Eingabe |
| verfallWegen…, formZaehlt, nichtBenutzteWaren | §§ 33a-33c, 34a Abs 1 | stimmt (K2-7) |
| wirkung, frueherVerfallstag | § 34a Abs 3, 4 | stimmt |
| zustaendig, rechtsmittel | §§ 35, 37-42 | stimmt |
| rechtsmittelfrist / Rechtzeitig | PatG §§ 139-143 | K1-1, K3-1 |
| kosten | §§ 29b Abs 7, 35 Abs 5, PatG 122, 139, 140 | stimmt |
| einsichtNach50 | § 50 | stimmt |

Keine der Funktionen mit `@key` gibt nur ihre Eingabe zurück, mit Ausnahme der sachlich gewollten Auffangzweige. Die `@nicht-modelliert`-Gründe (Organisation, Verfahrensablauf, fremdes Gesetz) tragen.

## Bestätigt

- Gebühren: § 23 PAG 150 (erhöht 156) + 74 (§ 14 TP 10 Abs 1 Z 1 GebG) = 230; Nichtigkeitsantrag 320 + 341 (Z 5, je Antrag) = 661; PAG § 28 Abs 2: Gebühr je Schutzrecht. 219 Euro wie Patentamtsseite. Keine elektronische Ermäßigung in TP 10 gefunden. Schriftengebühr auch bei Zurückziehung fällig (Patentamt).
- MSchG, PatG, PAG: Bestimmungslisten zum 2. Jänner 2027 gleich wie zum 31. Dezember 2026.
- 33R79/22p: Volltextsuche nach Geschäftszahl und „CLINDAC“ findet keine OGH-Entscheidung dazu.
- Verordnungen: RIS-Titelsuche „Patentamtsverordnung“, „Patentamtsgebühren“, „PAGV“, „Zahlung der Patentamtsgebühren“, „Valorisierung“, „Widerspruch“ ergab keine einschlägige konsolidierte Verordnung. Die Valorisierungsverordnung steht im Patentblatt (§ 31 Abs 3 PAG); ihre Fundstelle habe ich nicht selbst gelesen.
- `stellen.py --streng` auf den vier Modulen: 200/200 Sätze, 0 Fehler. `zitate.py --offline` auf den neuen Dateien: OK. Der Gesamtlauf von `stellen.py` meldet Fehler nur wegen fehlender Texte im Zwischenspeicher, keine davon im MSchG.
- `stand/`: nur Ergänzungen (die entfernten Zeilen sind Kommaänderungen).

## Nicht geprüft

Bau, Mutation, Gate. §§ 117, 128a ff, 130, 142 PatG im Einzelnen (nur so weit oben genannt; § 130 nicht). VwGH/VfGH. EuGH zur ernsthaften Benutzung und zu C-466/20. Art 5, 17 bis 19, 45, 47 RL. UMV. Materialien. Entscheidungen 4Ob186/21p, 4Ob176/24x, 4Ob98/14m, 33R79/22p und 34R145/15s nur in Ausschnitten. Patentamtsverordnung (Einbringung, Zahlung; § 30 PAG) nicht gefunden. Vorprüfung nicht gelaufen.

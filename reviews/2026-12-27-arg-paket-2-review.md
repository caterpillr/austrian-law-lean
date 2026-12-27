# Review ARG Paket 2 (§§ 19 bis 34), `main...arg-2`

Inoffiziell, keine Rechtsauskunft. Bericht eines KI-Agenten der Maintainer (zweiter Leser).

Ergebnis: **vor dem Merge nachbessern.** K1: 1, K2: 6, K3: 2, K4: 5. Die Werkzeuge sind grün. Nichts gebaut; Aussagen über Funktionswerte folgen aus dem Code und den mitbewiesenen Beispielen.
Pfade relativ zu `AustrianLawLean/ARG/`, wenn nicht anders angegeben.

## Fragen an die Autorin oder den Autor

1. Ist `zurechenbarZurWoche` als „beide Wochen zugleich“ gemeint? Der Wortlaut („kann auch der zweiten Woche zugerechnet werden“) trägt das nicht eindeutig (K2.2).
2. Sollen die Funktionen zu § 22b nur im Fall des § 22a Abs 2 antworten, wie `abweichung22c` es tut (K2.1)?

## K1: falsches Rechtsergebnis

### K1.1 Grenzüberschreitendes Zugpersonal darf laut Modell per Kollektivvertrag abweichen
`KollektivvertragRuhezeit19.lean:167` `verkehrAbweichungOk`, `:198` `durchrechnungGedeckt`, `:209` `verkehrAbgeltungOk`; `par19FuerZugpersonal` (`:324`) ist nirgends angeschlossen.
§ 19a: „Für Arbeitnehmer gemäß § 18f Abs. 1 Z 3 AZG ist § 19 mit Ausnahme von Abs. 2 Z 2 und 3 nicht anzuwenden. Diese haben statt dessen Anspruch auf die Gewährung einer 36stündigen wöchentlichen Ruhezeit pro Kalenderwoche.“
`verkehrAbweichungOk .eisenbahn .nein .kollektivvertrag = .ja`, und `durchrechnungGedeckt` deckt damit auch für dieses Personal eine ausgefallene Wochenruhe (`[72 h, 0]` in zwei Wochen: `ja`). Tatsächlich gelten 36 Stunden in jeder Woche.
Vorschlag: Eingabe `zugpersonal18f`; dann für Abs 1 und Abs 2 Z 1 `nein`, für Abs 2 Z 2 und 3 wie bisher. Grenzsatz dazu.

## K2: Umkehrschluss, unehrlicher Typ, Widerspruch

### K2.1 § 22b ohne die gemeinsame Voraussetzung
`LenkerWochenruhe22a.lean:146` `ruhezeit22b`, `:161` `ausgleichRechtzeitig`, `:204` `abstandOk`.
§ 22a Abs 2: „In diesem Fall gelten stattdessen die §§ 22b und 22c.“
`abstandOk ⟨2026,9,1⟩ 12 true true true false = some true` ohne Frage, ob Linienverkehr bis 50 km mit verlängerter Lenkzeit vorliegt. Im Gelegenheitsverkehr gilt aber in der Regel die Verordnung (EG) Nr. 561/2006 mit eigenen, engeren Bedingungen für zwölf Tage. Die Wortlautfrage zu Abs 3 Satz 2 ist richtig erkannt (nach § 22a passt der Satz nicht zum Geltungsbereich); gerade deshalb ist ein glattes `true` nicht gedeckt.
Vorschlag: `Regelwerk` als Eingabe wie bei `abweichung22c`, sonst `none`; bei Abs 3 Satz 2 `offen` statt `some true`.

### K2.2 Eine Ruhe zählt für zwei Wochen
`LenkerWochenruhe22a.lean:186–193`, `arg_lenker_zweite_woche` (`:313`: „zählt für beide Wochen“).
§ 22b Abs 2: „… kann auch der zweiten Woche zugerechnet werden.“
Funktion, Docstring („kann beiden zugerechnet werden“) und Satz geben für beide Wochen `true`. Damit ließe sich Abs 1 Satz 1 („in jeder Woche“) zweimal mit derselben Ruhe erfüllen. Das „auch“ lässt sich ebenso als Wahlrecht (erste oder zweite Woche) lesen; so ist es in Art 8 Abs 9 der Verordnung ausdrücklich geregelt (aus Kenntnis, nicht nachgelesen).
Vorschlag: „einer der beiden Wochen“; die Doppelzählung `offen` lassen und als Wortlautfrage führen.

### K2.3 Samstag: Jugendliche fehlen
`Fragen/ArbeitAmSamstag.lean` (Modegeschäft, Friseur), `site/befunde.md:36`.
§ 1 Abs 2 Z 6 lit c: Ausgenommen sind Arbeitnehmer, für die „das Bundesgesetz über die Beschäftigung von Kindern und Jugendlichen 1987“ gilt.
„Ja, bis 19 Uhr“ liest auch ein Lehrling unter 18; für ihn gilt § 22f nicht. Falsche Entwarnung.
Vorschlag: „Sie sind volljährig“ in beide Fragen, im Befund „Erwachsene“.

### K2.4 „unbedingt notwendige“ Abschlussarbeiten fehlt
`Fragen/ArbeitAmSamstag.lean` (beide Antworten: „Abschluss- und Aufräumarbeiten“), `site/befunde.md:36` („nur für Abschlussarbeiten“), Docstrings `handelBis`, `dienstleistungGedeckt`, Kopfzeile 33.
§ 3 Abs 2: „… für Arbeitnehmer, die mit unbedingt notwendigen Abschluß-, Reinigungs-, Instandhaltungs- oder Instandsetzungsarbeiten beschäftigt sind, spätestens Samstag um 15 Uhr zu beginnen.“
§ 22f verweist auf diese Arbeiten. Ohne „unbedingt notwendig“ wirkt jede Aufräumarbeit gedeckt; „Aufräumarbeiten“ steht nicht im Gesetz, Instandhaltung fehlt in der Kopfzeile.
Vorschlag: „für unbedingt notwendige Abschluss-, Reinigungs- und Instandhaltungsarbeiten“; Parameter entsprechend benennen.

### K2.5 Erhöhter Strafrahmen für jede Vorschrift
`StrafenUndUebergang27.lean:241–254` `abs2bGreift`.
§ 27 Abs 2b: „… wenn die wöchentliche Ruhezeit weniger als 24 Stunden betragen hat …“
Der Rahmen 218 bis 3 600 Euro greift für jede `Pflicht`, sobald `ruhe` angegeben ist, etwa `.abs1 .p24bis25a (some (600, false))` (Aushang, Aufzeichnung). Gemeint sind Übertretungen, die die Wochenruhe selbst betreffen.
Vorschlag: `ruhe` nur bei Vorschriften zur Wochenruhe berücksichtigen, sonst Rahmen des Abs 1, oder die Lesart ausweisen.

### K2.6 Dienstrecht ohne „Gebietskörperschaft“
`KollektivvertragRuhezeit19.lean:167`, `arg_wer_abweichen_darf`.
§ 19 Abs 3: „In Betrieben von Gebietskörperschaften können dienstrechtliche Vorschriften … Regelungen im Sinne der Abs. 1 und 2 treffen.“
`verkehrAbweichungOk .schlafwagen .nein .dienstrechtZwingend = .ja` ist mitbewiesen; ob der Betrieb einer Gebietskörperschaft gehört, wird nicht gefragt. Bei § 21 Abs 4 ebenso.
Vorschlag: eigene Eingabe `betriebGebietskoerperschaft`.

## K3: fehlende Prüfung

### K3.1 OGH 9 ObA 25/14p zum freien Samstag nicht ausgewertet
`SamstagUndAufzeichnungen22f.lean`, Rechtsprechung. Gelesen (Volltext): Nach dem KV-Handel hat nach einem Samstagnachmittag im Einzelhandel (bei Verkaufsstellen mit mehr als einem offenen Samstagnachmittag im Monat, mit Ausnahmen) der folgende Samstag frei zu bleiben; wird trotzdem gearbeitet, gebührt daraus keine „Ruhetagsentschädigung“, die Arbeit selbst war bezahlt. Über Zuschläge wurde nicht entschieden. Die gesetzliche Freistellung ist mit BGBl I 2003/48 entfallen.
Das beantwortet die häufigste Laienfrage (freie Samstage). Vorschlag: in Rechtsprechung und Befund aufnehmen.

### K3.2 § 22e ohne Geltung des DHG
`LenkerWochenruhe22a.lean:266`. Das AZG-Gegenstück (Zweig `azg-2`, `grund15fImDHG`) antwortet `offen`, wenn das Dienstnehmerhaftpflichtgesetz nicht gilt; `minderungsgrund22e` fragt das nicht.
Vorschlag: gleich bauen oder im Docstring sagen.

## K4: Text

1. Frage Strafe: „Blieb Ihre wöchentliche Ruhe unter 24 Stunden …“ lässt „und war das nicht erlaubt“ weg (§ 27 Abs 2b: „soweit nicht eine kürzere Ruhezeit zulässig ist“). Die Befunde-Seite hat es richtig.
2. Frage Aufzeichnung: a) § 25 Abs 1 betrifft Arbeit in der Ruhezeit; in die Frage gehört „Ihr Sonntag wäre eigentlich frei gewesen“. b) „gilt für die Form eine Sonderregel“ verharmlost: Nach § 26 Abs 5a AZG ist dann nur die Einhaltung zu bestätigen und sind nur Abweichungen laufend aufzuzeichnen.
3. Frage Friseur: „Eine Verordnung oder ein Kollektivvertrag kann mehr zulassen“ verschweigt, dass der Kollektivvertrag auch einschränken kann (§ 22f Abs 3).
4. `site/befunde.md:36`: „wer sie nicht einhält, kann bestraft werden“ liest sich, als treffe es die Beschäftigten. Vorschlag: „Arbeitgeber, die sie nicht einhalten, …“. Zuschläge regelt der Kollektivvertrag; § 22f sagt dazu nichts.
5. `StrafenUndUebergang27.lean`: Der Grund „Stichtag geht in keine Rechenregel ein“ stimmt nicht für `p33a/abs6` (2000, `apothekeAbgeltungGedeckt`), `p33a/abs14/satz1` (§ 19a, `zugJahrOk`) und `p33a/abs22` (18. Februar 2016, `gelesenAb`). Zudem gibt `.abs2` vor dem 1. Juni 2022 `none`, obwohl die Vorfassung (mit engerem Tatbestand, Art 8 Abs 6 bis 7 und Art 12 Satz 2) gelesen wurde; das sollte der Docstring sagen.

## Wortvergleich

| Funktion | Stelle | Ergebnis |
|---|---|---|
| `Verkehrsbetrieb.erfasst` | § 19 Abs 1 | stimmt |
| `verkehrAbweichungOk` | § 19 Abs 1, 3 | Abweichung K1.1, K2.6 |
| `apothekeAbweichungOk` | § 21 Abs 1, 4 | Abs 1 stimmt, Abs 4 wie K2.6 |
| `bewachungAbweichungOk` | § 22 Abs 1 | stimmt |
| `durchschnittErreicht`, `durchrechnungGedeckt` | §§ 19, 21, 22 Abs 2 Z 1 | stimmt (ganze Wochen als Annahme ausgewiesen; Analogie im Kopf ausgewiesen), siehe K1.1 |
| `ersatzruheLageAbweichendOk`, `verkehrAbgeltungOk`, `bewachungAbgeltungOk`, `apothekeAbgeltungGedeckt` | je Abs 2 Z 2, 3 | stimmt |
| `ruferreichbarkeitOk` | § 21 Abs 3 | stimmt |
| `mindestRuheRegel`, `arbeitsfreieTageOk`, `bekanntgabeRechtzeitig`, `abschnitte2bis4Ausgeschlossen` | § 19 Abs 4, 5 | stimmt |
| `mindestRuhetageZehntel`, `binnenRuhetageReichen`, `binnenLangerZeitraumOk` | § 19 Abs 6 | stimmt |
| `par19FuerZugpersonal`, `zugJahrOk` | § 19a | Zahlen stimmen (36; 12 mit Sa und So; 12 weitere; 28); Anschluss K1.1 |
| `wochenruheRegelwerk` | § 22a | stimmt |
| `ruhezeit22b`, `ausgleichMinuten`, `ausgleichBis`, `ausgleichRechtzeitig`, `ausgleichBlockOk`, `ausgleichOrtOk` | § 22b Abs 1 | Inhalt stimmt, Voraussetzung K2.1 |
| `zurechenbarZurWoche` | § 22b Abs 2 | Abweichung K2.2 |
| `abstandOk` | § 22b Abs 3 | Abweichung K2.1 |
| `abweichung22c`, `vermerkOrt`, `dienstzettelHinweiseOk` | §§ 22c, 22d | stimmt |
| `minderungsgrund22e` | § 22e | stimmt, K3.2 |
| `abs1GiltFuer`, `samstagNachmittagGedeckt`, `handelBis`, `dienstleistungGedeckt`, `mitKollektivvertrag` | § 22f | Zeiten stimmen; Wortlaut K2.4 |
| `aushangOk`, `aufzeichnungPflicht`, `aufzeichnungVollstaendig`, `anBordPflicht`, `seeschiffZusatzOk`, `zustaendigeStelle` | §§ 24 bis 26 | stimmt |
| `Pflicht.erfasst` | § 27 Abs 1 | stimmt |
| `rahmenAbs2c`, `strafrahmen27` | § 27 Abs 1 bis 2c | Beträge stimmen; K2.5 |
| `anzeigeAn`, `angabeAusreichend`, `tatortIstFeststellungsort` | § 27 Abs 3 bis 5 | stimmt |
| `anrechenbarAufAbgeltung`, `anrechenbarAufFeiertagsentgelt`, `karfreitagSonderregelUnwirksam` | §§ 28, 33a Abs 28 | stimmt |

## Antworten auf die Einzelfragen (soweit kein Befund)

* `stand/`: nichts verloren (bei § 27 nur umsortiert); alle in den vier Köpfen zitierten Dokumentnummern stehen darin.
* §§ 22c, 22d gegen §§ 15d, 17c AZG (`azg-2`): gleiche Frage, gleiche Antwort. §§ 22e/15f beim Dienstzettel ebenso (bis auf K3.2).
* Verweise ins Leere wie bei § 15f AZG: § 22e nennt keine Paragraphen des § 27, sondern § 22d und „die Bestimmungen über die wöchentliche Ruhezeit“. Kein solches Problem.
* § 27 Abs 2a mit dem Rahmen des Abs 1: vertretbar und als Lesart ausgewiesen. Subsidiarität ebenso.
* Zweite Modelle: Strafrahmen und Samstagende stimmen mit `OeZG`, Ruferreichbarkeit mit `SchichtUndErsatzruhe5`.
* Fristen: nur materielle (dritte Folgewoche, zehn Tage, sechs/zwölf Tage); kein Fall des § 33 AVG, Frühjahr 2020 ohne Belang.
* Von Hand an Grenzen: Verkürzung am Donnerstag, 31. 12. 2026 → Ausgleich bis Sonntag, 24. 1. 2027; 24 Stunden Ruhe genau → kein erhöhter Rahmen; 31 Arbeitstage → 9,4 Ruhetage; Verkauf bis 18 Uhr → Abschluss bis 19 Uhr, 19:01 nein. Alles passt zum Code.
* `@nicht-modelliert`: sonst richtige Gründe, keine weitere rechenbare, heute wirkende Regel gesehen (Ausnahme K4.5).
* Befunde-Seite: je höchstens fünf Sätze, keine Lean-Namen, keine Dublette zum Samstag gefunden. Der Lenker-Punkt ist richtig.
* Modultabellen passen, `site/build.py` nur ein Zusatz, `CORRECTIONS.md` nicht betroffen.

## Zitate, ECLI, Rechtsprechung

`tools/zitate.py` mit Netz für die fünf Dateien: OK.
Am Dokument gelesen und in der Einordnung bestätigt: Ra 2016/11/0093 L02; Ro 2016/11/0013 (Rechtssätze J03 und J05); 2009/11/0067 X01; Ro 2015/11/0005 J02; 90/19/0491 X01; VfGH B 239/92; 9 ObA 25/14p; RS0112423 (aus dem Zwischenspeicher).
Eigene Abfragen: VwGH ‚ARG §27‘ 55 (nur die Liste mit Normenzeilen), §19 0, §22b 0, §25 1; die Trefferzahlen der Köpfe stimmen insoweit. VwGH-Suchworte zur Lenker-Wochenruhe 0. Justiz-Volltext zum Samstag 1 (9 ObA 25/14p). VfGH 0 zu ‚§22f‘, 3 zu Suchworten (G66/11, G439/97 zum alten § 22d, B 239/92). Zusammen 16 Abrufe.

## Werkzeuge

`stellen.py --bericht` (359 Stellen, 0 ohne Nennung), `--streng` (184/184, 353/353), `hinweise.py --nur-fehler` 0, `zitate.py --offline` OK (21 Dokumente dort ohne Text), `zitate_gate.py` ohne Zuwachsmeldung, `check_sources.sh --ohne-tests` OK, `kernlogik.py` 0 harte Verstöße, `doppelte-saetze.py` ohne Treffer.

## Nicht geprüft

* Nichts gebaut, kein Gate, keine Mutation; die Angaben des Autors dazu sind ungeprüft.
* Nur über `zitate.py` geprüft, Einordnung nicht am Dokument gelesen: Ra 2016/11/0093 L01 und L03, Ro 2016/11/0013 J01 und J04, 91/19/0270, 95/11/0012, 97/11/0188, 95/11/0411, 92/18/0503, 2012/11/0159, 97/11/0028, 93/11/0107, VfGH B 1231/86. Die Grenze der Abrufe war erreicht; das sollte nachgeholt werden.
* Die 35 vom Autor nicht gelesenen VwGH-Rechtssätze zu § 27: nur Liste gesehen, keiner gelesen. OLG nicht abgefragt.
* Ob noch Verordnungen der Landeshauptleute nach § 32 Abs 2 bestehen (nur eine Titelsuche für Tirol, ohne Aussagekraft).
* Richtlinie 2014/112/EU und Verordnung (EG) Nr. 561/2006 nicht erneut gelesen. `ApG`, `EisbG`, `LAG` nicht im Einzelnen verglichen.

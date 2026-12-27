# Review FSG Paket 1 (§§ 1 bis 4c), Stand 27. Dezember 2026

Nur gelesen, nichts gebaut. Umfang: `git diff mschg-3...fsg-1`.

**Ergebnis: K1 4, K2 9, K3 2, K4 8. Vor dem Zusammenführen sollten mindestens die K1 behoben werden.**

## K1: falsches Rechtsergebnis

### K1-1 Entscheidungsbaum gibt falsche Entwarnung (Suchtgift, verweigerter Alkotest, Entziehung in der Probezeit)
`AustrianLawLean/FSG/DiagrammProbezeit.lean:86-88`, `site/dot/probefuehrerschein.dot` (Blatt `b-keine`).
Das Blatt sagt: „Keine Nachschulung wegen der Probezeit. Strafe, Vormerkung und Entziehung drohen trotzdem.“ Wer unter Suchtgift fährt oder den Alkotest verweigert, kommt über „Alkohol: nein“ und „schwerer Verstoß: nein“ dorthin.
Normtext § 24 Abs 3 Satz 2 FSG: „Die Behörde hat unbeschadet der Bestimmungen des Abs. 3a eine Nachschulung anzuordnen: 1. wenn die Entziehung in der Probezeit (§ 4) erfolgt“.
VwGH Ra 2021/11/0001 (`…L02`, gelesen): Suchtgift, Lenkberechtigung für Anfänger, ein Monat Entziehung, Nachschulung nach § 24 Abs 3 Z 1 zwingend. Das Modul `Probezeit4` zitiert diese Entscheidung selbst.
Vorschlag: vor dem Blatt fragen „Wird Ihnen wegen dieses Verstoßes der Führerschein entzogen?“; bei Ja: Nachschulung nach § 24 Abs 3 (Folge für die Probezeit nur mit Beleg, sonst offen). Mindestens das Blatt: „Keine Nachschulung nach § 4. Wird der Führerschein entzogen, kommt in der Probezeit trotzdem eine.“ Dasselbe auf der Diagrammseite und als Befund.

### K1-2 EWR-Führerschein: `nein` für zulässige Lenker
`AustrianLawLean/FSG/Geltung1.lean:228-235` (`mindestalterEwr`, `auslandsberechtigung`), gerechnet mit `Mindestalter.standard`.
Normtext § 1 Abs 4 Satz 2: „… wenn der Lenker das in § 6 Abs. 1 genannte Mindestalter erreicht hat.“ § 6 Abs 1 Z 4: Klasse A „vollendetes 20. Lebensjahr bei vorangegangenem zweijährigem Besitz der Klasse A2“; Z 8 und 10: C/CE 21, D/DE 24, „ausgenommen in den Fällen des § 20 Abs. 2“ bzw. „Abs. 3“.
Beispiel: 22 Jahre, EWR-Klasse A nach zwei Jahren A2: Modell `.nein`, richtig `.ja`. Ebenso Berufskraftfahrer mit C ab 18 oder D ab 21.
Vorschlag: `Mindestalter.Ausnahmen` als Eingabe durchreichen; ohne Angabe bei A (20 bis 23), C/CE (18 bis 20), D/DE (21 bis 23) `.offen`. F (16, nur landwirtschaftlich) mitprüfen.

### K1-3 § 3 Abs 1a: zweites Modell, das anders antwortet als `FSG.Erteilung`
`AustrianLawLean/FSG/Anhaenger2.lean:134-149` (`grundklasse`, `vorbesitz`). `FSG/Erteilung.lean:147-159` hat bereits `grundklasse` und `vorbesitzErfuellt` und rechnet mit `Klassen.berechtigt` (Äquivalenzen).
Normtext § 2 Abs 3 Z 3: „die Lenkberechtigung für die Klasse C umfasst auch die Klasse C1, die Klasse CE die Klasse C1E, die Klasse D die Klasse D1 und die Klasse DE die Klasse D1E“.

| Eingabe | `vorbesitz` (neu) | `vorbesitzErfuellt` (alt) |
|---|---|---|
| C1E bei Besitz [C] | `.offen` | `true` |
| C1E bei Besitz [B, C] | `.offen` | `true` |
| D1E bei Besitz [D] | `.offen` | `true` |
| CE bei Besitz [B] | `.offen` | `false` |

Vorschlag: neue Funktion samt zweiter `grundklasse` streichen und die `@key` an die alte setzen; soll „und/oder“ als offene Lesart gelten, dort ändern.

### K1-4 Zweite Ausbildungsphase: Reihenfolge ignoriert, `ja` aus halben Bedingungen
`AustrianLawLean/FSG/Mehrphasen4a.lean:227-238` (`zaehlt`).
Normtext § 4b Abs 1 bis 3: „folgende Inhalte in der genannten Reihenfolge zu umfassen“.
Das Training zählt ohne erste Perfektionsfahrt (`vorher = none` ergibt `.ja`); die letzte Fahrt der Klasse B prüft nur den Abstand zur ersten, nicht das Training; bei der vorgezogenen B wird `vorher` gar nicht gelesen (letzte Fahrt ohne Training: `.ja`).
Vorschlag: Tage aller früheren Stufen als Eingabe; fehlt eine oder liegt sie später, `.offen` (die Folge eines Verstoßes gegen die Reihenfolge ist nicht geregelt), dazu Tests.

## K2: unehrlicher Typ, Umkehrschluss, Widerspruch

1. **Keine Stichtage in §§ 4a bis 4c** (`Mehrphasen4a.lean:173`, `:271`). Die Funktionen antworten für jede Erteilung. § 43 Abs 13: §§ 4a bis 4c „treten mit 1. Jänner 2003 in Kraft“; § 41a Abs 8: Vorstufe A oder A, erteilt vor dem 19. Jänner 2013, nach den früheren Bestimmungen. VwGH 2012/11/0018 (`…X01`) nennt damals bei Klasse A neun statt 14 Monate. Der Kopf sagt „das Modell prüft diese Fälle nicht“, gerechnet wird trotzdem. Vorschlag: Erteilungstag prüfen, davor `offen`.
2. **§ 1: nur Z 5a hat einen Stichtag** (`Geltung1.lean:106`, `:188`, `:215`). § 43 Abs 36: § 1 Abs 3 in der Fassung BGBl. I Nr. 18/2026 gilt seit 1. September 2026. Die Vorfassung (gelesen zum 31. August 2026) kennt die Justizwache nicht: `sicherheitsdienst` gibt ihr auch für früher ein Ja. § 1 Abs 2a KFG hatte am 1. Jänner 2025 die L1e-B-Ausnahme noch nicht. Vorschlag: Stichtage im Kopf nennen, Tag-Parameter, davor `offen`.
3. **Rechtsprechung im Kopf weiter als der Rechtssatz, Modell sagt anderes** (`Probezeit4.lean:54`). „Nach einem bezahlten Organmandat ist keine Rechtskraft abzuwarten“ steht ohne Einschränkung. Ra 2023/11/0032 (`…L03` bis `…L05`) betrifft § 4 Abs 3 Satz 2, also das Handy (Z 2a). Das Modell und sein Test sagen beim Tempo mit bezahltem Organmandat `.abwarten`; nach `…L04` kann dann aber keine rechtskräftige Bestrafung mehr kommen. Vorschlag: „beim Handy (Z 2a)“ ergänzen; andere Verstöße mit bezahltem Organmandat `.offen` statt `.abwarten`, im Baum ebenso.
4. **`mitAndererKlasse` sagt `false`, wo es nichts zu sagen hat** (`Anhaenger2.lean:91-95`). Für `.B`, `.F`, `.BE`, `.CE` usw. kommt `false`; der Test hält `mitAndererKlasse .B true 100 1 = false` fest, während `mitKlasseB` für 100 kg `true` gibt. Vorschlag: `Wertung` oder eigener Eingabetyp nur mit AM, A1, A2, A, C1, C, D1, D.
5. **§ 1 Abs 1a Z 2: Voraussetzung fehlt** (`Geltung1.lean:109`). „mit denen im Rahmen ihrer bestimmungsgemäßen Verwendung Straßen mit öffentlichem Verkehr nur überquert oder auf ganz kurzen Strecken …“. Die bestimmungsgemäße Verwendung ist weder Eingabe noch Annahme.
6. **§ 4 Abs 5** (`Probezeit4.lean:267`): `.nein` unter drei Verlängerungen liest sich als „kein amtsärztliches Gutachten“. § 24 Abs 4 kann es trotzdem verlangen („Bestehen Bedenken …“). Name oder Docstring auf „nicht nach Abs 5“ einschränken.
7. **§ 4c Abs 3** (`Mehrphasen4a.lean:323`): `nachholenNachWiedererteilung 18 false = false` liest sich als „muss nicht“. Abs 3 sagt zu kürzeren Entziehungen nichts. `Wertung` mit `offen`, oder im Doc-Text „Abs 3 begründet die Pflicht nicht“.
8. **§ 4a Abs 2** (`Mehrphasen4a.lean:94`): Zuzug mit ausländischem Führerschein liefert immer `[]`, auch wenn später in Österreich erstmals eine andere Klasse (etwa A) erworben wird. Abs 2 nennt den Fall nicht ausdrücklich: `offen` oder als Annahme ausweisen.
9. **Satznamen doppelt** (`Probezeit4.lean:114` `probezeit_grenzen`, `:255` `verlaengerung_faelle`): den ersten gibt es schon in `StVO/Geschwindigkeit.lean` und `HbG/Beendigung.lean`, den zweiten in `VfGG/KlageVermoegensrechtlichVfGH.lean`. Umbenennen, Modultabelle nachziehen.

## K3: fehlende Prüfung

1. **Vier Monate nach der Anordnung fehlen auf der Fristen-Seite** (`site/fristen.md:33-35`). § 4c Abs 2 Satz 5: „nicht innerhalb von weiteren vier Monaten“, danach Entziehung. Die härteste Frist der zweiten Phase steht weder als Zeile noch im Absatz. Zeile samt Satz in `Alltagsfristen.Uebersicht` ergänzen.
2. **`sicherheitsdienst` ohne Fahrzeug** (`Geltung1.lean:215`): Ob es ein Fahrzeug des Sicherheitsdienstes oder der Justizwache ist, ist keine Eingabe (anders als bei `mitFuenfeinhalbTonnen`); die Bestätigungen von Innen- und Justizministerium werden nicht unterschieden.

## K4: Text

1. `site/altersgrenzen.md:91`: „Fahrzeuge mit höchstens 10 km/h“. § 1 Abs 5 sagt „Kraftfahrzeugen“; so liest man auch Fahrrad und E-Scooter mit. Vorschlag: „Kraftfahrzeuge (nicht Fahrräder oder E-Scooter) mit höchstens 10 km/h Bauartgeschwindigkeit auf öffentlichen Straßen“.
2. `Fragen/ProbefuehrerscheinMehrphasen.lean:46`: Frage „Welchen Anhänger dürfen Sie ziehen?“, Antwort „Nicht unbedingt: …“. Auf Ja/Nein umstellen („Dürfen Sie mit B jeden Anhänger ziehen?“, „Nein.“). Der letzte Satz („gilt das für schwerere Anhänger, und darüber braucht es die Klasse BE“) ist unverständlich.
3. `site/probefuehrerschein-diagramm.md:13-14`: „Missachten eines Überholverbots“ ist zu weit; lit d erfasst nur die mit Verkehrszeichen (§ 52 lit a Z 4a, 4c) kundgemachten. Beim „Halt“-Zeichen auch rotes Licht und Zeichen der Polizei nennen.
4. `site/fristen.md:33`: „Die Lenkberechtigung wird entzogen“ um „bis zur Nachschulung“ ergänzen (§ 24 Abs 3 Satz 7); die vier Monate gelten nicht für die bei einer Entziehung angeordnete Nachschulung (§ 24 Abs 3 Z 1, Ra 2021/11/0001).
5. `site/altersgrenzen.md` (Dreirad mit B): „nur in Österreich und in Staaten, die das anerkennen“ (§ 2 Abs 4 Z 1) fehlt.
6. Frage Feuerwehr: „Daneben erlaubt es der Feuerwehrführerschein“ klarer: „Sonst geht es mit B und Feuerwehrführerschein, nur für Feuerwehrfahrzeuge.“
7. Frage Handy: nach „verlängert sich die Probezeit um ein Jahr“ ergänzen „oder beginnt neu, wenn sie schon abgelaufen ist“.
8. Zeichnung, Kasten Alkohol: die Atemluftgrenze und „auch in Fahrtpausen“ fehlen (auf der Seite darunter stehen sie).

## Fragen des Auftrags

- **stand/ und `@key`:** keine Zeile aus `stand/` entfernt, alle in den vier Modulköpfen genannten NOR-Nummern stehen dort. `@key` mit halber oder ohne Rechnung: `p1/abs1a/z2` (K2-5), `p4c/abs2/satz4` (nur ein Zahlenbeispiel als Satz), `p3/abs1a` doppelt modelliert (K1-3), `p4b` ohne Reihenfolge (K1-4).
- **§ 4:** Dauer, § 41 Abs 12 (Fassung zum 30. Juni 2017 nachgelesen: zwei Jahre), Klassen ohne AM und F, Liste des Abs 6 vollständig, Grenzen 20/21, 40/41 km/h, 0,10/0,11 Promille, 0,05/0,06 mg/l, Tat in der Probezeit mit späterer Bestrafung, Verlängerung gegen Neubeginn: stimmt. „Anzuordnen“ ist zwingend (Ra 2023/11/0173 `L02`, Ra 2025/11/0198 `L02`). Suchtgift: K1-1. Organmandat: K2-3. Anonymverfügung wird nicht behandelt. Mehrere Verstöße: je Verstoß eine weitere Verlängerung (Ra 2025/11/0198 `L03`), im Modell über den Zeitraum als Eingabe.
- **Baum:** Fragen und Blätter stimmen mit `nachschulung` überein; zu weite Entwarnung nach K1-1. Ab 0,5 Promille und Abs 7 ohne Unfall landet man richtig auf der Ja-Seite.
- **§§ 4a bis 4c:** Zeiträume, Abstände, 12/14 Monate, zweimal vier Monate, Verlängerung, Ermessen beim Absehen stimmen am Text. Randtage nachgerechnet (10. Juli 2027 Samstag, 15. Mai 2028 Montag, 1. Oktober 2028 Sonntag). Befreiung nach Z 1 offen zu lassen ist vertretbar.
- **§ 1:** 10 km/h, E-Bike 250 W und 25 km/h, E-Scooter, öffentliche Straßen, 5 500 kg (vier Bedingungen, Anhängerwege), Nicht-EWR offen: stimmt. Probleme: K1-2, K2-2, K2-5, K3-2.
- **§§ 2, 3:** B-Anhänger (750/3 500/4 250 kg, sieben Einheiten, Genehmigungsvorbehalt), F, BE nach Z 9 und 10 stimmen. Dreirad mit B: 21 Jahre, keine Leistungsgrenze im Text. Probleme: K1-3, K2-4.
- **Fristen und Altersgrenzen:** K3-1, K4-1, K4-4, K4-5. Die 16 Jahre stehen in § 1 Abs 5 Satz 2, für Kraftfahrzeuge.
- **Fehler- und Abweichungsseite:** bestätigt. BGBl. I Nr. 129/2002 (PDF) druckt „Z l und 2“; BGBl. I Nr. 61/2011 Z 17 fügt nach „verkehrspsychologische Gruppengespräch“ ein. Die geltende Fassung und die zum 31. August 2026 haben die Lücke.
- **Abdeckung:** `stellen.py --bericht`: 0 Stellen ohne Nennung. Die Verweise auf `FSG.Klassen`, `Mindestalter`, `Erteilung`, `Entziehung` wurden an den Namen geprüft, nicht Funktion für Funktion nachgerechnet.
- **Befunde:** die drei neuen sind gedeckt und ohne Lean-Namen; beim ersten fehlt „nach rechtskräftiger Strafe“.
- **Zitate:** `zitate.py` mit RIS „OK“, `hinweise.py` 0 Fehler. Gelesen und passend: Ra 2025/11/0198 L01, L03; Ra 2021/11/0001 L02; Ra 2023/11/0173 L02; 2012/11/0018 X01, X02; Ra 2022/11/0021 L01; LVwG NÖ AV-314/001-2022 (das wörtliche Zitat steht im Rechtssatz). Ra 2023/11/0032: K2-3.
- **Eigene Suche:** VfGH (‚Führerscheingesetz Probezeit‘, 7 Treffer) und OGH (‚Probeführerschein Nachschulung‘, 2 Treffer): nur die Trefferlisten gesehen, keine Texte gelesen.

## Wortvergleich

| Funktion | Stelle | Ergebnis |
|---|---|---|
| `ausgenommen`, `fsgGilt`, `gegenausnahmen` | § 1 Abs 1, 1a | Abweichung Z 2 (K2-5), Stichtage (K2-2) |
| `mitFeuerwehrfuehrerschein`, `feuerwehrAnhaenger` | § 1 Abs 3 Satz 2, 3 | stimmt (§ 32a nennt keine Gewichtsgrenze) |
| `mitFuenfeinhalbTonnen`, `anhaengerBisFuenfeinhalb` | § 1 Abs 3 Satz 4 ff | stimmt für die geltende Fassung |
| `sicherheitsdienst` | Schlussteil Satz 4 | Abweichung (K3-2, K2-2) |
| `mindestalterEwr`, `auslandsberechtigung` | § 1 Abs 4 | Abweichung (K1-2) |
| `giltAlsOesterreichisch`, `langsam_ab_sechzehn` | § 1 Abs 4 Satz 4, Abs 5 | stimmt |
| `mitKlasseB`, `mitKlasseF`, `beAusBundF`, `beOhneFahrschulausbildung` | § 2 Abs 2, Abs 3 Z 9, 10 | stimmt |
| `mitAndererKlasse` | § 2 Abs 2 Z 1, 3 | Abweichung (K2-4) |
| `vorbesitz` | § 3 Abs 1a | Abweichung (K1-3) |
| `giltImStaat`, `dreiradMitB` | § 2 Abs 4, Abs 1 Z 5 lit b | stimmt |
| `dauerJahre`, `unterliegtProbezeit`, `auslaendischErfasst`, `probezeit` | § 4 Abs 1, 2 | stimmt |
| `schwerVerstoss`, `abs7Verletzt` | § 4 Abs 6, 7 | stimmt („ziffernmäßig festgesetzt“ stillschweigend vorausgesetzt) |
| `nachschulung`, `nachAnordnung` | § 4 Abs 3 | stimmt am Wortlaut; Kopftext K2-3 |
| `gutachtenNoetig` | § 4 Abs 5 | Benennung (K2-6) |
| `nachschulungRechtzeitig` | § 4 Abs 8 | stimmt |
| `zweige` | § 4a Abs 1, 2 | K2-8 |
| `befreitAbs3`, `trainingstag`, `stufen`, `mindestabstand` | § 4a Abs 3, 4, § 4b | stimmt |
| `zaehlt` | § 4b | Abweichung (K1-4) |
| `stichtag`, `nachfristEnde`, `stand`, `entziehungFaellig`, `absehenMoeglich` | § 4c Abs 2 | stimmt; Stichtage fehlen (K2-1) |
| `nachholenNachWiedererteilung` | § 4c Abs 3 | K2-7 |
| `darfPerfektionsfahrten`, `darfSicherheitstraining`, `eignungBis`, `behoerdeAnrufbar` | § 4a Abs 5, 6 | stimmt |

## Werkzeuge
`stellen.py --streng` FSG: 56/56 Absätze, 286/286 Sätze, 0 Fehler. `check_sources.sh --ohne-tests` und `kernlogik.py`: ohne Fehler. `zitate_gate.py`: keine Zeile zu den FSG-Dateien. `doppelte-saetze.py`: K2-9.

## Nicht geprüft
- Kein Bau, kein Gate, keine Mutation; `site/build.py` nicht ausgeführt (nur der Diff gelesen).
- FSG-Durchführungsverordnung, Nachschulungsverordnung, § 23.
- Welcher Tag als Erteilung zählt (§ 13, vorläufiger Führerschein).
- Ob eine nach § 24 Abs 3 Z 1 angeordnete Nachschulung die Probezeit verlängert.
- Verschiebung auf den Werktag bei den Fristen des § 4c; Volltexte von OGH und VfGH.
- Zur Vorgabe bei den Abrufen: 14 für die eigene Suche, dazu einige zum Nachlesen der zitierten Stellen. Beim letzten Nachlesen (LVwG zu § 4b) wurde entgegen der Vorgabe einmal `--text` verwendet; das waren rund 20 zusätzliche Dokumentabrufe.

## Erledigung

Alle 23 Befunde wurden am Normtext geprüft (RIS); alle tragen. Gebaut wurden nur die geänderten Module und ihre Aufrufer, kein Gate, kein Vollbau.

| Befund | Erledigung |
|---|---|
| K1-1 | Neue Eingabe `entziehungInProbezeit` in `nachschulung` mit Folge `nachEntziehung`; im Baum die Frage nach der Entziehung vor ‚keine Nachschulung‘ und auch bei noch nicht rechtskräftiger Strafe (sonst sagte das Blatt ‚erst nach Rechtskraft‘); Baum gleich Funktion bewiesen; Beispiel `nachschulung_bei_entziehung`; eigene Frage und Befund. Ob diese Nachschulung die Probezeit verlängert, bleibt offen (ein Suchlauf VwGH, ein Suchlauf LVwG-Entscheidungstexte, Rechtssätze L02 und L04 zu Ra 2021/11/0001: nichts dazu). |
| K1-2 | `auslandsberechtigung` nimmt `Mindestalter.Ausnahmen` (`none`: offen zwischen dem Alter mit allen und ohne Ausnahmen); F mitgeprüft. Beispiel: 22 Jahre, Klasse A nach zwei Jahren A2 ergibt `ja` (`ewr_alter`). |
| K1-3 | `vorbesitz` und die zweite `grundklasse` gestrichen; `vorbesitzNachAbs1a` ist die Anwendung von `FSG.Erteilung.vorbesitzErfuellt` (Satz, `@key` dort). C1E mit C gilt jetzt als erfüllt (`voraussetzungsklassen`). |
| K1-4 | `zaehlt` nimmt die Tage der früheren Stufen; fehlt eine oder liegt sie später: `offen` (`reihenfolge_und_abstand`). |
| K2-1 | Stichtage für §§ 4a bis 4c (19. Jänner 2013; § 4a Abs 3 1. Juli 2017; Zehnjahresfrist 1. September 2026); davor `offen`. |
| K2-2 | Jede Regel des § 1 mit eigenem Stichtag (Modulkopf); ein Baustein `FSG.Stichtag.seit`. |
| K2-3 | L03 bis L05 gelesen und im Kopf genau wiedergegeben (Ausnahme des Satz 2 nur für das Handy); Tempo nach bezahltem Organmandat: `offen`, im Baum eigenes Blatt. |
| K2-4 | `mitAndererKlasse` ist eine `Wertung`; andere Klassen `offen`. |
| K2-5 | `arbeitsgeraet` verlangt die bestimmungsgemäße Verwendung als `Wertung`. |
| K2-6 | Umbenannt in `gutachtenNachAbs5`; Doc-Text: `nein` heißt nur nicht nach Abs 5, § 24 Abs 4 bleibt. |
| K2-7 | `Wertung`: höchstens 18 Monate `offen`. |
| K2-8 | `zweige`: Zuzug mit späterem Ersterwerb `none`. |
| K2-9 | `probezeit_dauer_grenzen`, `probezeit_verlaengerung_faelle`. |
| K3-1 | Zeile ‚Fehlende Stufen … nach der Anordnung‘ (4 Monate) samt `anordnungsFristEnde`, Satz und Test. |
| K3-2 | Fahrzeugart und bestätigendes Ministerium sind Eingaben. |
| K4-1, K4-5 | Altersgrenzen-Seite ergänzt; die zwei Prüfsummen (`langsamFahrzeug`, `dreiradB`) ändern sich nur durch diese Ergänzungen. |
| K4-2, K4-6, K4-7 | Fragen neu: Ja/Nein, ‚oder beginnt neu‘, Feuerwehrführerschein klarer. |
| K4-3, K4-8 | Diagrammseite und Zeichnung: Überholverbot nur mit Verkehrszeichen, ‚Halt‘ samt Rotlicht und Polizei, Atemluft und Fahrtpausen. |
| K4-4 | Fristenzeile ‚bis zur Nachschulung‘; die vier Monate gelten nicht für die bei einer Entziehung angeordnete Nachschulung. |
| Befunde-Seite, erster Punkt | ‚nach rechtskräftiger Strafe‘ ergänzt; alle Punkte gekürzt, ohne Lean-Namen. |
| Nicht geprüft: Tag der Erteilung | § 13 Abs 1: mit der bestandenen praktischen Fahrprüfung (mit Ausnahmen); in den Köpfen und in der Frage zur Perfektionsfahrt. |

Geänderte Signaturen (nur Module dieses Pakets): `nachschulung` und `lageZu` (eine Eingabe mehr), `gutachtenNoetig` → `gutachtenNachAbs5`, `gegenausnahmen` (Tag, `Option`), `mitFeuerwehrfuehrerschein`, `feuerwehrAnhaenger`, `mitFuenfeinhalbTonnen`, `anhaengerBisFuenfeinhalb`, `giltAlsOesterreichisch` (Tag, `Wertung`), `sicherheitsdienst`, `auslandsberechtigung`, `mindestalterEwr` → `alterEwr`, `Fall.arbeitsgeraet`, `vorbesitz` → `vorbesitzNachAbs1a`, `mitAndererKlasse`, `zweige`, `zaehlt`, `eignungBis`, `nachholenNachWiedererteilung`.

Offen: Probezeit-Verlängerung durch die Nachschulung nach § 24 Abs 3 Z 1; Nachschulung nach bezahltem Organmandat außerhalb des Handys; § 4a Abs 2 bei späterem Ersterwerb; Fassungsstände zwischen den gelesenen sind nicht einzeln geprüft; `darfPerfektionsfahrten`, `behoerdeAnrufbar`, `darfSicherheitstraining`, `absehenMoeglich` und die reinen Datumsrechnungen (`fenster`, `lage`, `stichtag`, `nachfristEnde`) haben keinen Stichtag.

Mutation (`tools/mutiere.py`, `-j 1`, nur die neuen und geänderten Definitionen):

| Modul | Mutanten | gültig | getötet | überlebt |
|---|---|---|---|---|
| `Stichtag` | 2 | 2 | 2 | 0 |
| `Geltung1` | 120 | 114 | 108 | 6 |
| `Anhaenger2` | 7 | 6 | 6 | 0 |
| `Mehrphasen4a` | 84 | 70 | 66 | 4 |
| `Probezeit4` | 34 | 32 | 32 | 0 |
| `DiagrammProbezeit` | 8 | 5 | 5 | 0 |

Von den zehn Überlebenden waren acht vertauschte Stichtage ohne Beispiel am ersten Geltungstag; diese Beispiele sind ergänzt, der Nachlauf tötet sie. Zwei sind gleichwertig: in `alterEwr` die Angabe L17 (wirkt nur bei Klasse B, die vorher abgefangen ist) und in `zaehlt` der Zweig ‚frühere Stufe nicht gefunden‘ (unerreichbar, weil die Reihenfolgeprüfung vorher alle Stufen verlangt). Ohne gültigen Mutanten: `vorbesitzNachAbs1a`, `Blatt.folge`.

# Sichtung der neuen und geänderten Rechtssätze nach dem RIS-Abgleich vom 10. Dezember 2026 (elf Stellen, 29 Rechtssätze)

Quelle A (Aktualisierung): `python3 tools/ris.py stand` meldete am 10. 12. 2026 im Abschnitt „Rechtsprechung“ elf Stellen mit neuen oder geänderten Rechtssätzen. Jede Stelle wurde so gesichtet:

1. Volltext der Rechtssätze mit `python3 tools/ris.py judikatur "<Norm>" --gericht <Justiz|Vfgh|Vwgh> --anzahl 100 --text` geholt (VwGH und VfGH: Rechtssatz mit ECLI aus der Meldung; OGH: `RS`-Nummer).
2. Geprüft, welche Module die Norm zitieren (`stand.json`, `dateien`, `grep` in `AustrianLawLean/`) und ob ein Satz, eine Annahme, eine Lesart oder ein Docstring nun falsch, zu eng oder zu ergänzen ist.
3. Wo etwas zu ergänzen war: Köpfe der Module (Abschnitt „Rechtsprechung“, „Nicht modelliert“) und, bei ABGB § 6, ein Rechtssatzwert mit wörtlichem Auszug. **Keine Rechtsfolge und kein Satz wurde geändert oder erfunden.**
4. Alle gesichteten Rechtssätze sind in `stand.json` unter `gesichtet` eingetragen (die Schlüssel `<ID>@<Geändert>` so, wie `ris.py stand` sie meldet; 29 Schlüssel an elf Einträgen, bei KBGG § 5b und VGG § 6 dazu eine `notiz`).

**Wortlaut-Prüfung.** `tools/zitate.py` prüft nur Normtexte (NOR…) und meldet bei Rechtssatzzitaten Fehlalarme (bekannt, siehe AGENTS.md, Notizen). Deshalb habe ich jedes neue Zitat in „…“ (35 Stücke, an `[…]` getrennt) mit einem eigenen Skript gegen den gespeicherten RIS-Volltext der Rechtssätze und gegen den Zwischenspeicher der Normtexte geprüft: alle gefunden (die vier Fehlmeldungen betreffen die Überschrift „Nicht modelliert“, dreimal, und ein altes Zitat daneben, das nur im Diff stand). `zitate.py` meldet an den geänderten Dateien nur die bekannten Rechtssatz-Fehlalarme, keine Normzitate.

## Ergebnis auf einen Blick

| Stelle | Rechtssätze | Wirkung aufs Modell | Änderung |
|---|---|---|---|
| KBGG § 5b (Justiz) | RS0042656 (8ObA13/26h) | nein: ZPO § 502, klare Regelung, nichts zum Partnerschaftsbonus | Satz im Kopf von `KBGG/Kinderbetreuungsgeld.lean`, `notiz` |
| EMRK Art 11 (VfGH) | E1498/2026 | nein: Koalitionsfreiheit und Beurteilungsspielraum, im Modell „Nicht modelliert“ | Bullet im Kopf von `EMRK/Eingriff.lean` |
| NAG § 11 (VwGH) | Ra 2023/22/0017 L03 bis L10, Ra 2024/22/0067 L01, L02 | nein: Gefährdung, Abwägung und Hindernis Z 5 sind Parameter; die Rechtssätze widersprechen nichts | drei Bullets im Kopf von `NAG/Voraussetzungen.lean`, „Nicht modelliert“ um § 21 ergänzt |
| B-VG Art 140 (VfGH) | G189/2026 ua, G160/2026, G181/2026 | nein: nur Zulässigkeit der Anträge, laut Kopf nicht modelliert | Absatz im Kopf von `Grundlagen/Stufenbau.lean` |
| B-VG Art 139 (VfGH) | V62/2026 ua, V269/2025 | nein: dasselbe | derselbe Absatz |
| Wr. GebrauchsabgabeG § 2 (VfGH) | V62/2026 ua | nein: Individualantrag, kein Erlaubnisverfahren im Modell | Bullet im Kopf von `GemeindeAbg/Gebrauchsabgabe.lean` |
| FPG § 52 (VwGH) | Ra 2024/22/0050 L01 bis L03, Ra 2024/22/0067 L01 | nein: Gefahr nach Abs 5 und Abs 4 Z 1 sind Parameter; die Rechtssätze bestätigen das | vier Bullets im Kopf von `FPG/Rueckkehr.lean`, „Nicht modelliert“ ergänzt |
| FPG § 53 (VwGH) | Ra 2024/22/0050 L02 | nein: bestätigt „Ziffern sind Indizien, Gefahr ist Parameter“ | ein Bullet im Kopf von `FPG/Einreiseverbot.lean` |
| BFA-VG § 9 (VwGH) | Ra 2023/22/0017 L08, L09 (dazu L05, L06), Ra 2024/22/0067 L01 | nein: Abwägung nach Abs 2 ist Parameter; Tilgung wirkt in Abs 6 anders als in der Abwägung | fünf Bullets im Kopf von `BFAVG/Privatleben.lean`, „Nicht modelliert“ ergänzt |
| VGG § 6 (Justiz) | RS0018547, RS0018070 (8Ob29/26m) | nein: alte ABGB-Rechtssätze, im RIS neu mit VGG § 6 verschlagwortet; Entscheidungstext nicht im RIS | Absatz im Kopf von `VGG/Mangel.lean` (ergänzt die frühere Angabe „kein Treffer“) |
| ABGB § 6 (VwGH) | Ra 2026/01/0124 L04, L05 | L05: schon im Modell (`vwghWortsinnZweck`); L04: neuer Beleg, kein neuer Satz | **`vwghMaterialienHinweis`** in `ABGB/Auslegung.lean`, als weiterer Beleg der Methode `Methode.historisch` |

Geändert wurde nur Prosa in Dateiköpfen und ein neuer Rechtssatzwert samt einer Zeile in `Methode.beleg`; `lake build AustrianLawLean --wfail` und alle Prüfungen laufen durch (siehe unten).

## 1. KBGG § 5b (Justiz): RS0042656

**Rechtssatz (wörtlich):** „Trotz Fehlens einer ausdrücklichen Rechtsprechung des Obersten Gerichtshofs zu einer konkreten Fallgestaltung liegt dann keine erhebliche Rechtsfrage vor, wenn das Gesetz selbst eine klare, das heißt eindeutige Regelung trifft.“ Normen laut RIS: ZPO § 502 ff und KBGG § 5b; jüngste Entscheidung jetzt 8ObA13/26h (25. 6. 2026), Meldung deshalb „geändert“.

**Wirkung aufs Modell: nein.** Der Satz betrifft die Zulässigkeit der Revision, nicht den Partnerschaftsbonus. Der Kopf von `KBGG/Kinderbetreuungsgeld.lean` hatte RS0042656 schon als „betrifft § 502 ZPO“ benannt; jetzt steht der Wortlaut dort, mit dem Vermerk, dass das RIS § 5b nur unter den Normen führt.

**Änderung:** Absatz im Kopf; `stand.json`: `gesichtet` und `notiz`.

## 2. EMRK Art 11 (VfGH): E1498/2026 (22. 9. 2026)

**Rechtssatz (Leitsatz):** „Ablehnung der Behandlung einer Beschwerde betreffend die Voraussetzungen für die Erlangung der Kollektivvertragsfähigkeit von Berufsvereinigungen der Arbeitgeber- und Arbeitnehmer“. Aus dem Rechtssatz: „Nach der Rsp des EGMR kommt den Mitgliedstaaten bei Eingriffen in die – von Art11 EMRK mitumfasste – Koalitionsfreiheit angesichts dessen, dass in diesem Bereich "heikle soziale und politische Fragestellungen berührt werden und ein angemessener Ausgleich zwischen den Interessen von Arbeitnehmern und Arbeitgebern gefunden werden muss", grundsätzlich ein weiter Beurteilungsspielraum zu.“ Dazu: § 4 Abs 2 Z 2 ArbVG mache die Regelung nicht unverhältnismäßig; ohne mündliche Verhandlung vertretbar.

**Wirkung aufs Modell: nein.** `EMRK/Eingriff.lean` prüft Art 11 im Schema Schutzbereich, Eingriff, gesetzliche Grundlage, Ziel, Verhältnismäßigkeit; Beispiele und Fälle betreffen die Versammlungsfreiheit. Den „Beurteilungsspielraum der Staaten“ führt der Kopf schon unter „Nicht modelliert“. Der Rechtssatz stützt das; er ist zudem ein Ablehnungsbeschluss ohne Sachentscheidung. Das ArbVG-Modul (`ArbVG/Kuendigungsanfechtung.lean`) zitiert weder § 4 noch die Kollektivvertragsfähigkeit.

**Änderung:** Bullet im Kopf mit dem Wortlaut und dem Hinweis auf Koalitionsfreiheit statt Versammlungsfreiheit.

## 3. NAG § 11 (VwGH): Ra 2023/22/0017 (17. 11. 2026) und Ra 2024/22/0067 (4. 11. 2026)

| ECLI | Inhalt | Verhältnis zu `NAG/Voraussetzungen.lean` |
|---|---|---|
| `RA2023220017.L03` | Es ist nicht rechtswidrig, über einen Antrag nach § 21 Abs 3 im Spruch nicht ausdrücklich abzusprechen, sondern nach einer Prüfung nach Art 8 EMRK nur den Hauptantrag abzuweisen | Verfahren zu § 21, nicht modelliert; gesichtet, nicht übernommen |
| `.L04` | „Der Gesetzgeber verweist in § 21 Abs. 3 Z 2 NAG ausdrücklich auf § 11 Abs. 3 NAG, weshalb die diesbezüglichen Grundsätze auch in diesem Kontext zum Tragen kommen“ | übernommen im Kopf; die Abwägung ist ein Eingabewert von `pruefen` |
| `.L05` | Aufenthaltsdauer unter fünf Jahren hat „für sich betrachtet noch keine maßgebliche Bedeutung“ für die Abwägung (§ 9 Abs 2 Z 1 BFA-VG) | siehe 9 (BFA-VG) |
| `.L06` | mehrjährige Unterbrechung: keine „Verdichtung“ der Interessen wie bei durchgehendem Aufenthalt | siehe 9 |
| `.L08` | Trennung der Ehepartner nur bei „sehr großem Gewicht“ des öffentlichen Interesses | siehe 9 |
| `.L09` | Berücksichtigung auch länger zurückliegender Verurteilungen „unabhängig von einer allfälligen Tilgung“ | siehe 9 |
| `.L10` | Materialien (ErläutRV 952 BlgNR 22. GP) zu § 11 Abs 1 Z 5: Fälle, die zur Inlandsantragstellung berechtigt sind, dann aber rechtswidrig länger im Bundesgebiet bleiben | übernommen im Kopf; Hindernis Z 5 bleibt Wahrheitswert |
| `Ra 2024/22/0067.L01` | Gefährdung nach § 11 Abs 4 Z 1: „eine das Gesamtverhalten des Fremden berücksichtigende Prognosebeurteilung“, bei Verurteilungen aus dem zugrunde liegenden Fehlverhalten mit Art und Schwere der Straftat | übernommen; `oeffentlichesInteresseGewahrt` ist Parameter |
| `.L02` | „[…] können durchaus auch länger zurückliegende Straftaten berücksichtigt werden, ebenso schließt eine schon erfolgte Tilgung einer Verurteilung deren Berücksichtigung nicht aus“ | übernommen; siehe Issue-Kandidat „Getilgte Verurteilung“ |

**Wirkung aufs Modell: nein.** Das Modul rechnet nur Richtsatz und Unterhalt und verknüpft Hindernisse, Voraussetzungen und Abs 3 (Art 8) mit Wahrheitswerten. Gefährdung (Abs 4 Z 1) und Abwägung (Abs 3) sind Parameter; die Rechtssätze beschreiben, wie sie zu bilden sind, und widersprechen keinem Satz.

**Änderung:** drei Bullets im Kopf („Am 10. Dezember 2026 zusätzlich gesichtet“), „Nicht modelliert“ um § 21 NAG ergänzt.

## 4. B-VG Art 140 und Art 139 (VfGH) und Wr. GebrauchsabgabeG § 2

| ECLI | Inhalt |
|---|---|
| `G189.2026` (ua, 7. 10. 2026) | Parteiantrag nach Art 140 Abs 1 Z 1 lit d unzulässig, weil aus Anlass eines Rechtsmittels gegen eine Entscheidung zweiter Instanz gestellt; Individualantrag nur subsidiär („kein anderer zumutbarer Weg“) |
| `G181.2026` (21. 9. 2026) | Parteiantrag auf Aufhebung von Bestimmungen der EO unzulässig wegen § 62a Abs 1 Z 9 VfGG (Exekutionsverfahren) |
| `G160.2026` (22. 9. 2026) | Gerichtsantrag auf Aufhebung des § 49a Oö BauO 1994 unzulässig: „Der VfGH kann über dieselben Bedenken gegen dieselbe Bestimmung nur einmal absprechen“ (Rechtskraft von G148/2025 ua) |
| `V62.2026` (ua, 22. 9. 2026) | Individualanträge gegen die Zonierungsverordnung Innere Stadt II unzulässig, weil ein Antrag auf Gebrauchserlaubnis (§ 2 Abs 1 GAG, Tarif D Post 5) mit Weg über das Verwaltungsgericht zumutbar ist; „Für die Frage der Zumutbarkeit ist es belanglos, ob das Beschreiten dieses Weges für den Betroffenen in der Sache selbst wegen der bestehenden einfachgesetzlichen Rechtslage aussichtsreich ist.“ |
| `V269.2025` (21. 9. 2026) | Einstellung nach Zurückziehung des Antrags des LVwG Niederösterreich auf Aufhebung von Bestimmungen eines Bebauungsplans |

**Wirkung aufs Modell: nein.** `Grundlagen/Stufenbau.lean` modelliert die Rangordnung und die Wirkung der Aufhebung (Art 139 Abs 5 und 6, Art 140 Abs 5 und 7), nicht die Zulässigkeit der Anträge; der Kopf nennt „das Verfahren der Aufhebung (Antragsberechtigte, Prüfungsumfang …)“ ausdrücklich als nicht modelliert. Alle fünf Rechtssätze sind Zulässigkeitsentscheidungen oder eine Einstellung; keiner spricht über die Geltung einer Norm. `GemeindeAbg/Gebrauchsabgabe.lean` rechnet Abgabe und Tarif; das Erlaubnisverfahren und der Rechtsschutz fehlen im Modell (der Kopf nennt schon VfGH G51/2024 als Parteiantrags-Ablehnung ohne Modellbezug).

**Änderung:** in `Stufenbau.lean` ein Absatz bei „Nicht modelliert“ (die fünf ECLI mit kurzen wörtlichen Zitaten, Hinweis „gesichtet, ohne Modelländerung“); in `Gebrauchsabgabe.lean` ein Bullet bei „Rechtsprechung“ (V62/2026 ua).

## 5. FPG § 52 und § 53 (VwGH): Ra 2024/22/0050 (16. 11. 2026) und Ra 2024/22/0067 (4. 11. 2026)

**Rechtssätze (Stammrechtssätze, kurz):**

* `RA2024220050.L01`: „Eine Rückstufung setzt in einem ersten Schritt voraus, dass § 28 Abs. 1 NAG 2005 überhaupt zur Anwendung kommt, was nur dann der Fall ist, wenn die Voraussetzungen des § 52 Abs. 5 FrPolG 2005 erfüllt sind.“
* `.L02` (§ 52 Abs 5 und § 53 Abs 3): „Die Tatbestände des § 53 Abs. 3 FPG, die per se nur das Vorliegen eines geringeren Gefährdungsmaßstabs ("schwerwiegende Gefahr für die öffentliche Ordnung und Sicherheit") annehmen lassen, können auch eine Gefährdung im Sinn des § 52 Abs. 5 FPG indizieren. Es ist aber in jedem Einzelfall zu prüfen, ob tatsächlich eine "gegenwärtige, hinreichend schwere Gefahr für die öffentliche Ordnung oder Sicherheit" vorliegt“; Prognose aus dem Gesamtverhalten; „Es ist nicht auf die bloße Tatsache einer Verurteilung oder Bestrafung des Fremden, sondern auf die Art und Schwere der zugrunde liegenden Straftaten und das sich daraus ergebende Persönlichkeitsbild abzustellen“.
* `.L03` (Abs 5): bei einer zur Gänze bedingt nachgesehenen Freiheitsstrafe liege „eine solche Gefahr im Sinn des § 52 Abs. 5 FrPolG 2005 in der Regel nicht vor“.
* `Ra 2024/22/0067.L01` (§ 52 Abs 4 Z 1): Prognoseurteil über das Gesamtverhalten, im Einzelfall.

**Wirkung aufs Modell: nein, sie bestätigen die Modellierung.** `FPG/Rueckkehr.lean`: Die Gefahr des Abs 5 ist als Ganzes der Wahrheitswert `daueraufenthaltGefahr`, der nachträgliche Versagungsgrund des Abs 4 Z 1 der Wahrheitswert `abs4Z1`; keine Folgerung aus den Ziffern des § 53 Abs 3. `FPG/Einreiseverbot.lean` behandelt die Ziffern des Abs 3 als Indizien (`abs3Indiz`) und die Gefahr als Parameter (`schwerwiegendeGefahr`). L02 stützt genau diese Trennung: der Maßstab des Abs 5 ist ein anderer, die Ziffern führen nicht von selbst zur Gefahr. L03 ist eine Regel für die Prognose („in der Regel“), die das Modell nicht rechnet. Die Rückstufung nach § 28 NAG (L01) ist nicht modelliert.

**Änderung:** vier Bullets in `Rueckkehr.lean` (Wortlaut, Modellbezug), „Nicht modelliert“ um die Rückstufung und die Regel zur bedingten Strafe ergänzt; ein Bullet in `Einreiseverbot.lean` mit dem Wortlaut von L02 und dem Hinweis, dass beide Gefahr-Wahrheitswerte nicht ineinander umrechenbar sind.

## 6. BFA-VG § 9 (VwGH): Ra 2023/22/0017 L08, L09 (dazu L05, L06) und Ra 2024/22/0067 L01

**Rechtssätze:**

* `RA2023220017.L05` (zu Abs 2 Z 1): „Einer Aufenthaltsdauer von weniger als fünf Jahren kommt für sich betrachtet noch keine maßgebliche Bedeutung für die durchzuführende Interessenabwägung zu“; zugleich könne „nicht gesagt werden“, dass bei Unterschreiten einer Mindestdauer „jedenfalls von einem deutlichen Überwiegen der öffentlichen Interessen“ auszugehen sei.
* `.L06`: bei einer mehrjährigen Unterbrechung nicht (mehr) „Verdichtung“ der persönlichen Interessen wie bei durchgehendem Aufenthalt.
* `.L08`: „Eine Trennung der Ehepartner ist nur dann gerechtfertigt, wenn dem öffentlichen Interesse an der Vornahme einer aufenthaltsbeendenden Maßnahme ein sehr großes Gewicht beizumessen ist, wie etwa bei Straffälligkeit des Fremden“ (Hinweise) „oder bei einer von Anfang an beabsichtigten Umgehung der Regelungen über eine geordnete Zuwanderung und den "Familiennachzug"“.
* `.L09` (Abs 2 Z 6, 7): „Unabhängig von einer allfälligen Tilgung ist die Berücksichtigung auch länger zurückliegender Verurteilungen bzw. des zugrunde liegenden strafbaren Verhaltens bei der Beurteilung der Gesamtpersönlichkeit des Fremden nicht zu beanstanden, da gemäß § 9 Abs. 2 Z 6 BFA-VG die Frage der strafgerichtlichen Unbescholtenheit für die Beurteilung des Privat- und Familienlebens heranzuziehen ist, ohne dass das Gesetz insofern für das zeitliche Zurückliegen […] eine Grenze setzt“.
* `Ra 2024/22/0067.L01`: Prognosebeurteilung „anhand der Umstände des Einzelfalles“ (im RIS auch unter § 9).

**Wirkung aufs Modell: nein.** Die Abwägung nach Abs 1 und 2 ist im Modell Parameter (`Abwaegung.dringendGeboten`); das Modell rechnet nur die Folge des Ausspruchs und die gesetzlichen Sperren des Abs 5 und 6. Zwei Verhältnisse sind aber festzuhalten:

* Die Fristen des Modells (60 und 96 Monate) sind Sperren des Gesetzes, keine Schwelle der Abwägung. L05 sagt, unter fünf Jahren habe die Dauer „für sich betrachtet noch keine maßgebliche Bedeutung“; das Modell schließt aus `Sperre.keine` nichts auf die Zulässigkeit (so steht es schon im Kopf).
* **Tilgung wirkt unterschiedlich.** Abs 6 Satz 2 ordnet § 73 StGB an: der Parameter `voraussetzungenAbs53Abs3` setzt voraus, dass der Aufrufer die Tilgung schon berücksichtigt hat (schon im Kopf). In der Abwägung nach Abs 2 Z 6 ist die Tilgung nach L09 keine Grenze. Dass beides auseinandergeht, steht jetzt in „Nicht modelliert“.

**Änderung:** fünf Bullets im Kopf („Am 10. Dezember 2026 zusätzlich gesichtet“), eine Zeile bei „Nicht modelliert“.

## 7. VGG § 6 (Justiz): RS0018547 und RS0018070 (8Ob29/26m)

**Rechtssätze (wörtlich):**

* RS0018547 (ABGB § 922, VGG § 4, VGG § 6): „Eine Leistung ist nur dann mangelhaft im Sinne des § 922 ABGB, wenn sie qualitativ oder quantitativ hinter dem Geschuldeten, das heißt dem Vertragsinhalt, zurückbleibt.“
* RS0018070 (ABGB § 914, § 923, VGG § 6 Abs 1): „Die Zusage des Verkäufers, die verkaufte Heizung funktioniere, umfaßt nach redlicher Verkehrsübung auch deren vorschriftsgemäßen Zustand, also neben der technischen auch die rechtliche Mängelfreiheit, somit, daß die Anlage betriebssicher und kommissioniert ist.“

**Prüfung der Herkunft.** Beide Rechtssätze sind alt (1990 und 1980) und stammen aus dem ABGB (§§ 922, 923); sie stehen jetzt unter „VGG §6“, weil das RIS die Entscheidung 8Ob29/26m als jüngste zuordnet. Der Entscheidungstext war am 10. 12. 2026 im RIS nicht abrufbar (die Abfrage mit `Geschaeftszahl=8Ob29/26m` liefert nur die zwei Rechtssätze). Ob 8Ob29/26m das VGG anwendet, ist daher nicht geprüft; als Auslegung des VGG sind die Rechtssätze nicht belegt.

**Wirkung aufs Modell: nein.** `VGG/Mangel.lean` modelliert die objektiven Eigenschaften des § 6 und die Aktualisierungspflicht des § 7 (§ 6 Abs 1: „zusätzlich zu den vertraglich vereinbarten Eigenschaften“); die vertraglich vereinbarten Eigenschaften (§ 5) und ihre Auslegung stehen unter „Nicht modelliert“. RS0018547 passt zu § 6 Abs 1 (als Lesart des Modells gekennzeichnet, nicht als Inhalt des Rechtssatzes). RS0018070 betrifft die Auslegung einer Zusage, also die vereinbarten Eigenschaften, nicht § 6.

**Änderung:** Absatz im Kopf (die zwei Rechtssätze wörtlich, Herkunft, Grenze der Aussage); der Satz „kein Treffer“ aus der früheren Abfrage bleibt stehen. `stand.json`: `notiz`.

## 8. ABGB § 6 (VwGH): Ra 2026/01/0124 (5. 11. 2026), L04 und L05

* **L05** (`RA2026010124.L05`, GRS wie Ro 2020/15/0016 RS 1): „Bei der Interpretation einer Gesetzesnorm ist auf den Wortsinn und insbesondere auch auf den Zweck der Regelung, auf den Zusammenhang mit anderen Normen sowie die Absicht des Gesetzgebers abzustellen.“ **Schon im Modell:** `vwghWortsinnZweck` in `ABGB/Auslegung.lean` (dieselbe ECLI, derselbe Wortlaut, 4 Entscheidungen als Untergrenze). Gesichtet, keine Änderung.
* **L04** (`RA2026010124.L04`, GRS wie Ro 2022/06/0008 RS 1): „Erläuterungen zur Regierungsvorlage können im Rahmen der Interpretation des Gesetzes einen Hinweis auf das Verständnis des Gesetzes bieten. Dabei bewirkt die Bindung der Verwaltung nach Art. 18 B-VG einen Vorrang des Gesetzeswortlautes, wobei § 6 ABGB auf die Bedeutung des Wortlauts in seinem Zusammenhang verweist (vgl. etwa VwGH 10.5.2023, Ra 2022/01/0314, mwN).“ Dieser Rechtssatz stand nicht im Modul.

**Wirkung aufs Modell (besondere Aufmerksamkeit laut Auftrag): kein neuer Satz, ein neuer Beleg.** Die VwGH-Linie „Wortlautvorrang wegen Art 18 B-VG“ ist im Modul bereits belegt (`vwghWortlautVorrang`, Ra 2023/04/0058 L03; `vwghWortlautgrenze`, `vwghEindeutigerWortlaut`, `vwghGrundlegendeRegeln`, `vwgh98060240`) und als Beispielrangfolge `rangVwgh` abgebildet. L04 sagt dasselbe und ergänzt, dass die Erläuterungen zur Regierungsvorlage ein Hinweis auf das Verständnis sind, ohne den Wortlautvorrang zu brechen. Das widerspricht dem Modell nicht und ändert keinen Satz: Die Methode „Materialien (historische Auslegung)“ war bisher nur mit den OGH-Rechtssätzen RS0008776 und RS0008800 belegt; die VwGH-Seite fehlte, obwohl die Frage „Materialien im öffentlichen Recht“ gerade dort wichtig ist.

**Änderung (in `ABGB/Auslegung.lean`):**

* neuer Rechtssatzwert **`vwghMaterialienHinweis`** (ECLI `…RA2026010124.L04`, Normen `ABGB §6`, `B-VG Art18`, `VwRallg`, wörtlicher Leitsatz); Entscheidungszahl nach der Zählweise von `Grundlagen/Rechtssatz.lean` (die ersten 20 Treffer): **2** (Ra 2026/01/0124 und Ra 2023/02/0015). Unter den ersten 100 Treffern tragen den Stammrechtssatz vier weitere (Ro 2022/01/0010, Ra 2023/01/0359, Ro 2024/01/0003, Ro 2022/06/0008 selbst); das steht im Docstring, die Untergrenze 2 bleibt der Zählweise treu;
* `Methode.beleg .historisch` hat den neuen Rechtssatz als dritten Beleg (`[rs0008776, rs0008800, vwghMaterialienHinweis]`); die Sätze `wortsinn_schwelle` und `groessenschluss_nur_einzelentscheidungen` sind unberührt (sie betreffen andere Methoden);
* Docstring von `Methode.historisch` und Absatz „Materialien“ im Kopf ergänzt (mit dem Hinweis, dass es sich mit `vwghWortlautVorrang` und `rangVwgh` deckt und am Modell nichts ändert).

Nicht aufgenommen: das Gegenstück „Stehen die Materialien aber in eindeutigem Widerspruch zum Wortlaut des Gesetzes, sind sie für die Auslegung bedeutungslos“ (Ro 2020/15/0016 J02), weil es nicht in der Meldung steht; es wäre ein Kandidat für eine spätere Vertiefung (siehe unten).

## Prüfungen (Gate)

| Prüfung | Ergebnis |
|---|---|
| `lake build AustrianLawLean --wfail` (`BEGRENZT_MAX=5G`) | Build completed successfully (2465 jobs), keine Warnungen |
| `verify/check_sources.sh` | OK: Quellen |
| `lake env lean verify/Axioms.lean` | OK: 163 841 Deklarationen, nur `propext`, `Classical.choice`, `Quot.sound` |
| `python3 verify/test_ris.py` | 6 Tests, OK |
| `verify/check_links.sh` | OK: alle Verweise auf die API sind auflösbar |
| `python3 tools/zitate.py` an den geänderten Dateien | nur die bekannten Rechtssatz-Fehlalarme (Rechtssatzzitate sind kein Normtext); alle neuen Rechtssatzzitate durch eigenes Skript gegen den RIS-Volltext bestätigt |
| Gezielter Abgleich der elf Stellen (dieselbe Logik wie `ris.py stand`, nur diese Normen, 16 RIS-Abfragen) | alle elf Stellen **0 offen** |

Kein `sorry`, kein neues Axiom, kein `native_decide`; nichts in `paket/`; keine git- oder gh-Aktion. Ein vollständiger Lauf von `ris.py stand` wurde nicht gemacht (Dauer, RIS-Last); der Eintrag ABGB § 184 (Normen-Abschnitt der Meldung) gehört zum Aktualisierungs-Arbeitspaket (`reviews/2026-12-10-ris-aktualisierung.md`).

Geänderte Dateien: `AustrianLawLean/ABGB/Auslegung.lean`, `BFAVG/Privatleben.lean`, `EMRK/Eingriff.lean`, `FPG/Einreiseverbot.lean`, `FPG/Rueckkehr.lean`, `GemeindeAbg/Gebrauchsabgabe.lean`, `Grundlagen/Stufenbau.lean`, `KBGG/Kinderbetreuungsgeld.lean`, `NAG/Voraussetzungen.lean`, `VGG/Mangel.lean`, `stand.json`, diese Datei.

## Issue-Kandidaten

### Getilgte Verurteilung: Ziffer des § 53 Abs 3 FPG ausgeschlossen, Gefährdungsprognose offen
§ 53 Abs 6 FPG: „Eine gemäß Abs. 3 maßgebliche Verurteilung liegt nicht vor, wenn sie bereits getilgt ist. § 73 StGB gilt.“ Das Modell (`FPG/Einreiseverbot.lean`, `getilgt_zaehlt_nicht`) rechnet getilgte Verurteilungen nicht als Ziffer. Nach VwGH Ra 2024/22/0067 (ECLI:AT:VWGH:2026:RA2024220067.L02, zu § 11 Abs 4 Z 1 NAG und § 52 Abs 4 Z 1 FPG): „[…] ebenso schließt eine schon erfolgte Tilgung einer Verurteilung deren Berücksichtigung nicht aus“; nach Ra 2023/22/0017 (`.L09`, zu § 9 Abs 2 Z 6 BFA-VG): „Unabhängig von einer allfälligen Tilgung ist die Berücksichtigung auch länger zurückliegender Verurteilungen […] nicht zu beanstanden“. Frage: Gilt das auch für die Gefährdungsprognose nach § 53 Abs 3 (Einreiseverbot) und § 52 Abs 5 FPG, wo die Ziffer wegen der Tilgung ausscheidet, die Gefahr als Prognose aber bestehen kann? Beispiel: eine bereits getilgte Verurteilung zu drei Monaten unbedingt, sonst keine Taten. Das Modell nimmt an: Die Ziffer fehlt (`abs3Z1` ist `false`), `schwerwiegendeGefahr` ist Parameter, also bleibt das Ergebnis offen; es sagt nichts darüber, ob der Parameter wegen der getilgten Tat `true` sein darf. Datei und Deklaration: `FPG/Einreiseverbot.lean` (`abs3Z1`, `schwerwiegendeGefahr`), `FPG/Rueckkehr.lean` (`daueraufenthaltGefahr`), `BFAVG/Privatleben.lean` (`voraussetzungenAbs53Abs3`). Im RIS bisher gelesen: die Rechtssätze oben (Ra 2023/22/0017, Ra 2024/22/0067, Ra 2024/22/0050), nicht die Entscheidungstexte. Hilfreich wäre eine Entscheidung (Volltext) oder ein Rechtssatz, der die Tilgung im Zusammenhang mit § 53 Abs 3 und Abs 6 FPG ausdrücklich behandelt; wenn Wortlaut und Rechtsprechung so auseinandergehen, wäre das ein Eintrag unter „Spannungen“.

### VGG § 6: 8Ob29/26m, sobald der Entscheidungstext im RIS steht
RS0018547 („Eine Leistung ist nur dann mangelhaft im Sinne des § 922 ABGB, wenn sie qualitativ oder quantitativ hinter dem Geschuldeten, das heißt dem Vertragsinhalt, zurückbleibt.“) und RS0018070 (Zusage „die verkaufte Heizung funktioniere“ umfasst auch die rechtliche Mängelfreiheit) führt das RIS seit 2026 unter VGG § 6 (8Ob29/26m). Frage: Wendet 8Ob29/26m das VGG an, und sagt die Entscheidung etwas zum Verhältnis von § 5 (vereinbarte Eigenschaften), § 6 (objektiv erforderliche Eigenschaften) und Rechtsmängeln (Kommissionierung, vorschriftsgemäßer Zustand)? Beispiel: ein verkaufter Kessel ohne die vorgeschriebene Abnahme; Mangel nach § 5 (Zusage) oder § 6 (üblicherweise Zwecke)? Das Modell nimmt an: Rechtsmängel kommen nicht vor, die Merkmale sind Eingaben (`Objektiv`, `befund`). Datei: `VGG/Mangel.lean`. Gesucht und gelesen: nur die zwei Rechtssätze; Entscheidungstext war nicht abrufbar. Hilfreich: der Volltext von 8Ob29/26m (Sachverhalt, anzuwendendes Recht).

### Werkzeug: `ris.py stand` nur für einzelne Normen und mit ECLI in der Meldung
Die Meldung nennt je Rechtssatz einen Schlüssel `ID@Geändert`; die ID kann gegenüber der ECLI versetzt sein (Beispiel: ECLI `…RA2023220017.L06` hat die ID `JWR_2023220017_20261117L05`), und bei den OGH-Rechtssätzen mit sehr langer Geschäftszahlenliste (RS0042656, RS0018547) steht die ganze Liste in der Zeile. Außerdem gibt es keine Option, `stand` auf einzelne Normen zu beschränken: für die Nacharbeit musste ich die Schleife in einem Skript außerhalb des Repos nachbauen (16 statt etwa 2 100 Abfragen). Vorschlag: `ris.py stand --norm "<Norm>" [--gericht …]` für den gezielten Nachlauf, und in der Meldung nur die jüngste Geschäftszahl und die ECLI zeigen. Das ist ein Werkzeug-Wunsch, keine Rechtsfrage.

### Materialien und Wortlaut beim VwGH: Gegenstück zu `vwghMaterialienHinweis`
Neben dem neu aufgenommenen Rechtssatz (Materialien als Hinweis, Vorrang des Wortlauts) steht beim VwGH Ro 2020/15/0016 J02: „Stehen die Materialien aber in eindeutigem Widerspruch zum Wortlaut des Gesetzes, sind sie für die Auslegung bedeutungslos (vgl. VwGH 13.2.2018, Ra 2017/02/0219; vgl. auch RIS-Justiz RS0008795).“ Frage: Soll `ABGB/Auslegung.lean` auch diesen Rechtssatz als Wert führen und im `Methode.historisch`-Zweig der Entscheidung (`zulaessige`) bedingt wirken lassen (Materialien nur, soweit sie dem Wortlaut nicht eindeutig widersprechen)? Beispiel: Die Erläuterungen sagen A, der Wortlaut eindeutig B. Das Modell nimmt an: Das Argument aus den Materialien ist als solches ausgewiesen (`Grundlagen.Auslegungsquellen.Gruendung`), die Rangfolge ist Parameter, nur der VwGH-Satz zum eindeutigen Wortlaut ist als Regel eingebaut. Datei: `ABGB/Auslegung.lean`. Gelesen: die Meldung zu Ra 2026/01/0124 (L04, L05) und die ersten 100 Treffer der Abfrage `ABGB §6` beim VwGH; die weiteren ca. 380 Treffer nicht. Hilfreich: eine Durchsicht der übrigen Treffer nach „Materialien“ und „Wortlaut“ (Suchworte) und die OGH-Gegenstücke RS0008795, RS0008768.

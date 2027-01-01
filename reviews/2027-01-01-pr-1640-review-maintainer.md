# Review PR #1640 (Stand 972d99665, Rechtsstand 1. Jänner 2027)

Inoffiziell, keine Rechtsauskunft.

**Funde: K1: 1, K2: 4, K3: 9, K4: 6.**
**Vor dem Merge beheben:** K1-1, K2-1 bis K2-4, K3-1, K3-2, K3-3, K3-7.

## K1: falsches Rechtsergebnis

**K1-1. Tirol, Verlängerung: „und“ statt „oder“.** `Fragen/WeiterverwendungLaender.lean:66`: „bei umfangreichen **und** komplexen Anträgen kann sie die Frist auf acht Wochen verlängern“.
§ 5 Abs 5 Satz 2 IWG Tirol: „Kann diese Frist aufgrund des Umfangs **oder** der Komplexität des Antrages nicht eingehalten werden, so ist der Antrag spätestens innerhalb von acht Wochen zu erledigen.“
Wer das liest, hält eine rechtmäßige Verlängerung für unzulässig und die Stelle für säumig. Auch „kann sie verlängern“ ist nicht der Wortlaut: Die längere Frist hängt am Nicht-einhalten-Können, und die Person ist binnen drei Wochen mit Gründen zu verständigen (Satz 3).
Vorschlag: „Kann die Frist wegen des Umfangs oder der Komplexität nicht eingehalten werden, sind es acht Wochen; darüber muss man Sie binnen drei Wochen mit Gründen verständigen.“ (Das Wiener Gesetz sagt dagegen „umfangreichen und komplexen“.)

## K2: unehrlicher Typ, Umkehrschluss, Widerspruch

**K2-1. Wien, Verlängerung ohne Tatbestand.** `WienWIWG/Ersuchen.lean:112`, `verlaengerteBearbeitungsEnde`: liefert acht Wochen ohne Eingabe für „Bei umfangreichen und komplexen Ersuchen“ (§ 6 Abs 5 Satz 1). Bei einem einfachen Ersuchen ist das Ergebnis falsch; der Docstring sagt nur, es werde nicht geprüft. Vorschlag: Pflichteingabe (Wertung), `nein` bzw. Grundfrist, wenn das Merkmal fehlt.

**K2-2. Tirol, Archiv: „Ja“ nur aus dem Ablauf der Schutzfrist.** `Fragen/ArchivSbgTirVlbg.lean:39`: Frage „Dürfen Sie sie … einsehen?“, Antwort „Ja, die Schutzfrist … ist dann abgelaufen; ob Sie tatsächlich einsehen dürfen, prüft das Archiv“. § 10 Abs 3 Tiroler Archivgesetz: Das Recht auf Zugang besteht nicht, u. a. wenn die Geheimhaltung weiter erforderlich ist oder ein unverhältnismäßiger Aufwand entsteht. Die Antwort widerspricht sich. Vorschlag: „Die Schutzfrist ist dann abgelaufen. Ob Sie einsehen dürfen, ist noch offen: …“, oder nach der Schutzfrist statt nach der Einsicht fragen. Dieselbe Einschränkung gilt in Salzburg (§ 5 Abs 4) und gehört in die Salzburger Antwort.

**K2-3. Salzburg, Ausschreibung: „nein“ aus schweigendem bzw. eingeschränktem Text.** `SbgObjV/Auswahl.lean:376`, `internBewerbenZulaessig false true = false`: § 2 Abs 3 sagt nur „Eine Bewerbung steht bei interner Ausschreibung allen Landesbediensteten offen, die …“ (kein „nur“; der Docstring nennt den Umkehrschluss selbst). `:356`, `externAusschreibenZulaessig … true ja false = nein`: § 2 Abs 1 Satz 2 sagt „**grundsätzlich** zuerst intern“; ob es daneben weitere Ausnahmen gibt, ist offen. Vorschlag: im zweiten Fall `offen` oder das „grundsätzlich“ als benannte Lesart; im ersten `Wertung` mit `offen`.

**K2-4. Befund überzogen.** `site/beitraege/befunde/APneu.md:128`: „In Kärnten zählen für den Höchstbezug Gehalt und Erfolgsprämien zusammen“. § 2 Abs 3 Satz 2 K-StBesG begrenzt nur Anstalten und Fonds sowie Unternehmungen, die nicht überwiegend im Wettbewerb stehen oder überwiegend aus Budgetmitteln finanziert werden. Für die übrigen gibt es keinen Höchstbezug. Bedingung in den ersten Satz.

## K3: fehlende Prüfung

**K3-1. Der PR bricht `tools/stellen.py` (Blocker).** Ganzes Repo: 7 Fehler. Alle stammen aus `NOeBZG/Abstand.lean` und `NOeBZG/Strafen.lean`: „20000612/p7: § 7 gibt es mehrmals (in stand.json: LNO40004728, LTI40046125)“, ebenso § 14. Ursache ist das neue `stand/TIWG-20000612.json` (dieselbe Gesetzesnummer wie das NÖ BZG). Fix: die NÖ-Schlüssel mit `@LNO…` schreiben.
Weitere neue Kollisionen ohne Fehler: 20000316 (K-StBesG / Stmk LAKG), 20000068 (Oö StBesG / Bgld, Stmk), 20000576 (Sbg ArchivG / Wien), 20000697 (Tir ArchivG / Kärnten, Wien). Fremde `stand/`-Dateien ändert der PR nicht; es sind nur neue Dateien dazugekommen.

**K3-2. Sieben Gesetze ohne jedes Stellen-Tag.** `BgldLKFG`, `NOeLKFG`, `OoeLKFG`, `SbgArchivG`, `TirArchivG`, `VlbgArchivG`, `TirIWG` haben weder `@key` noch `@nicht-modelliert`. `stellen.py --streng` (171/171, 352/352) sieht nur die getaggten Dateien. `TirIWG` begründet das mit der mehrdeutigen Gesetzesnummer; `20000612/p5@LTI40037749/…` löst das.

**K3-3. Drei Vertragsschablonenverordnungen fehlen.** Im RIS mit Fassung 1. 1. 2027: Kärntner Vertragsschablonenverordnung (20000325), Oö. Landes-Vertragsschablonenverordnung (20000137), Steiermärkische Vertragsschablonenverordnung (20000537). Nur die burgenländische ist modelliert. Sie enthalten eigene Grenzen:
* Kärnten § 3 Abs 3 Z 4: Höchstbeträge nach Klassen („LH-Bezug abzgl. 50%“ bis 30 VZÄ oder 10 Mio. €, „abzgl. 20%“ bis 200 VZÄ oder 50 Mio. €); erfolgsabhängig höchstens „2 Monatsgehälter“, im Wettbewerb höchstens 70 %. `hoechstbezugGewahrt` kann also `ja` sagen, obwohl die Klasse überschritten ist.
* Alle drei: Befristung, halbjährige Kündigung zum Quartalsende, Urlaub höchstens 36 Werktage, Fortzahlung höchstens sechs Monate, Pensionsbeitrag 10 % u. a.
Mindestens in Köpfen und Fragen nennen, besser als Gruppe zur burgenländischen modellieren.

**K3-4. Salzburger Objektivierungsgesetz 2017 fehlt** (20001096; die Verordnung setzt es voraus). § 3 Abs 7: „Die Bewerbungsfrist darf nicht weniger als zwei Wochen ab Erscheinen der Ausschreibung betragen.“ Das ist die alltagsnächste Frist dieses Themas. Folgepaket oder im Kopf nennen.

**K3-5. Fristenregeln nicht gerechnet.** Neubeginn nach Präzisierung und „gilt als nicht eingebracht“ (Wien § 6 Abs 2 Satz 2 und 3; Tirol § 5 Abs 2 Satz 2 und 3). `TirIWG/Verfahren.lean:111` `vertragsangebotBearbeitung` rechnet nur vier Wochen, obwohl § 14 Abs 2 Satz 3 ganz auf § 5 Abs 5 verweist (also auch acht). Beides ist modellierbar.

**K3-6. Gründe und Voraussetzungen bei IWG.** `IWG/Gemeinsam.lean:80`: „ohne Zahl im Modell“ für § 13 Abs 3 Satz 2, obwohl der Satz „elften Jahr“ und „alle sieben Jahre“ enthält und `kulturUeberpruefungFaellig` einen Teil rechnet. Das Verbot ausschließlicher Vereinbarungen (Wien § 13 Abs 1, Tirol § 13 Abs 1) ist gar nicht gerechnet. `:117` `grenzkostenZulaessig` und `einnahmenZulaessig` haben keine Eingabe für die Ausnahmen (Einnahmestellen, Bibliotheken, Museen, Archive, Forschungsdaten); für eine Einnahmestelle wäre `grenzkostenZulaessig = false` falsch.

**K3-7. Fehler im Tiroler Gesetzestext gehört auf `site/fehler`.** § 7 Abs 3 Satz 1 und Abs 4 verweisen auf „Abs. 3 lit. a und b“. Das authentische LGBl. Nr. 101/2021 (kundgemacht 14. 7. 2021) hat denselben Wortlaut: Es ist ein Fehler des Gesetzes, keine RIS-Abweichung. Die Lesart „Abs 2 lit a und b“ ist tragfähig. Zusätzlich prüfen: § 13 Abs 7 verweist auf „Abs. 2 zweiter Satz“ (Abs 2 hat nur einen Satz) und „Ausnahme des Abs. 4“ (Abs 4 ist keine Ausnahme).

**K3-8. Eingaben.** `SbgObjV/Auswahl.lean:307` `endauswahl` reiht weiterhin unzulässige Punkte (etwa 60 fachlich), ein Fund des mitgelieferten Reviews, der nicht in der Erledigung steht. Archiv Salzburg/Tirol: `geburt` ist Pflichtfeld, „Geburtstag unbekannt“ ist nicht ausdrückbar. `vorauswahlAusscheiden` nimmt ein Ergebnis an, das nicht in der Liste steht.

**K3-9. Keine Übersichtszeile** (`vorpruefung.py`: 9 Hinweise). Vorschlag, höchstens drei:
1. `fristen`: Wien, Ablehnung der Weiterverwendung: Bescheid beantragen binnen vier Wochen ab Zugang (§ 15 Abs 1 WIWG 2022; beim Vertragsangebot § 16 Abs 1, ebenfalls vier Wochen).
2. `fristen`: Tirol, dasselbe: zwei Wochen ab Zustellung, schriftlich und begründet (§ 14 Abs 4 IWG 2021).
3. `fristen`: Archivgut in Salzburg und Tirol: Schutzfrist 20 Jahre ab letzter Bearbeitung; bei besonderen Datenkategorien ohne Zustimmung bis zum Tod, Todestag nicht feststellbar: 100 Jahre nach der Geburt (§ 4 Sbg, § 9 Tir).

## K4: Text

1. Aussagen über das Modell bzw. „Lesart“ in Fragen und Befunden: `WeiterverwendungLaender` („das Modell rechnet nur …“, „das Modell rechnet beide Tage“), `ArchivSbgTirVlbg` („hier nicht modelliert“, „weil die Lesart …“, „Am Jahrestag selbst entscheidet die Lesart“, „Diese Fassung ist nicht gelesen, deshalb beantwortet das Modell die Frage nicht“), `LandtagsklubsFinanzierung` NÖ („nicht gerechnet“), `APneu.md` Archive („die das Modell nicht rechnet“).
2. `LandtagsklubsFinanzierung.lean:74`, Oö. Antrag für 2027: Die Frist ist seit gestern abgelaufen; das sagen und den nächsten Termin nennen (31. 12. 2027 für 2028). Der Wochenendsatz ist überflüssig (31. 12. 2026 war ein Donnerstag).
3. Wien: Zwei Fragen sprechen nur von „Mein Antrag“, ohne „auf Weiterverwendung“ (Sonntag, Verlängerung); der Personenkreis fehlt.
4. Rechtsprechung: Stellenbesetzung weiterhin ohne Justiz-Suche (Verträge; offener Fund des mitgelieferten Reviews). Vorarlberg nennt LVwG-383-1/2025-R12 (Aussage in 6.3 geprüft), nicht aber LVwG-488-4/2026-R16 (ebenfalls § 15 Abs 2); nicht ganz gelesen.
5. 35 Fragen sind zu viele. Nützlich im Alltag: Antwortfrist und Rechtsschutz bei der Weiterverwendung, Schutzfristen und Zugang beim Archiv, Salzburger Auswahlverfahren (zwei). Streichen oder zusammenlegen: Oö. Anpassung 2026/2027, Bgld. Neuberechnung und Regierungsmitglied, NÖ Anteil, Bgld. Urlaub/Abfertigung, je eine der doppelten Archiv-Aktenfragen (Salzburg/Tirol) und Wochenendfragen.
6. `stand/Ooe-LKFG-10000338.json` hat eine von Hand geschriebene `notiz` (laut PAKET nur für aufgehobene Paragraphen).

## Wortvergleich

| Funktion | Stelle | Ergebnis |
|---|---|---|
| `punkteZulaessig`, `hoechstpunkte` | ObjV § 3 Abs 4 | stimmt (30/60/90 bzw. 60/60/120); Vorfassung 1. 1. 2025 gleich |
| `vorauswahlAusscheiden` | § 3 Abs 2 Satz 4 | stimmt („drei besten“, Befugnis; davor „fünf“, jetzt `offen`) |
| `frauenVorzug`, `anteilUnterHaelfte` | § 4 Abs 2, § 7 Abs 3 Z 1 | stimmt |
| `vorrangArbeitslos`, `vorrangFamilie`, `endauswahl` | § 7 Abs 1, 3 | stimmt, siehe K3-8 |
| `externAusschreiben…`, `internBewerben…` | § 2 Abs 1, 3 | K2-3 |
| `maximalentfernungMoeglich` | § 6 | stimmt (≥ 15 km) |
| `z1Beteiligung`, `z3Beteiligung`, `hoechstbezugGilt`, `…Gewahrt` | K-StBesG §§ 1, 2 | stimmt zum Gesetz; K3-3 |
| `besitzstandGreift`, `befristungZulaessig` | § 1 Abs 4, § 2 Abs 4 | stimmt (Lesarten benannt) |
| `ooeLandes…`, `ooeGemeinde…`, `massgeblicheSchablone`, `andereRahmen…` | Oö StBesG §§ 2, 4 | stimmt |
| `stmkGeltung`, `stmkHoechstbezug…`, `bgldBeteiligung` | Stmk §§ 1, 2; Bgld § 1 | stimmt |
| `befristungGewahrt` bis `risikenGewahrt`, `kuendigungsEnde` | Bgld VS §§ 3, 4 | stimmt |
| `bearbeitungsEnde` (Wien), `bearbeitungsFrist` (Tirol) | § 6 Abs 3; § 5 Abs 5 | stimmt |
| `verlaengerte…` (Wien) | § 6 Abs 5 | K2-1 |
| `antragFrist`, `bescheidFrist`, `aufsichtsFrist`, `neuesAngebotFrist` | Wien §§ 15, 16 | stimmt (4/4/8/2 Wochen) |
| `verlangenFrist`, `bescheidFrist`, `saeumnis` | Tirol § 14 | stimmt |
| `einnahmenZulaessig`, `grenzkostenZulaessig` | Wien § 8, Tirol § 7 | Rechnung stimmt; K3-6 |
| Ausschließlichkeit, Fristen | Wien § 13, § 14 Abs 2; Tirol § 13, § 15 Abs 3 | stimmt |
| `lage`, `sperrfristFunktion` (Sbg, Tir) | Sbg § 4; Tir § 9 | stimmt |
| `angebotSpaetestens`, `bereitstellenSpaetestens` | Sbg § 3 Abs 1; Tir §§ 5–7 | stimmt (30/10 bzw. 20 Jahre; Beginn ist Lesart) |
| Vlbg-Funktionen | §§ 6, 10 Abs 2, 15 Abs 2 | stimmt |
| `zaehlendeMitglieder`, `teilbetragCent?`, `zahlungstermine`, `monatserstesNach` | Bgld LKFG §§ 2, 3 | stimmt |
| NÖ-Funktionen | §§ 1–3 | stimmt (282 Cent nur Untergrenze, ausgewiesen) |
| Oö-Funktionen | §§ 1–5; LGBl. 122/2026 | stimmt; LGBl. selbst gelesen: „entfällt für die Jahre 2026 und 2027“, ab 1. 1. 2027 |

## Werkzeuge, Stichprobe

* `stellen.py --streng` (getaggte Module): 0/0. `stellen.py`: 7 Fehler (K3-1). `hinweise.py`: 0. `zitate.py --offline`: OK (79 Dokumente ohne Text übersprungen, vor dem Nachladen). `kernlogik.py`: 0 harte Verstöße, 17 Warnungen im Bestand. Keine neuen gleich lautenden Satznamen (`gilt_ab` als `def` gibt es im Bestand mehrfach je Namensraum). `test_gesetze.py`: OK.
* Sechs behobene Punkte des Stellen-Reviews (1, 2, 3, 4, 10, 12) stehen im Code.

## Nicht geprüft

Bau, Mutation, Gate, Webseitenbau; `zitate.py` ohne `--offline`; Vorfassungen außer ObjV § 3, Bgld VS § 3, K-StBesG §§ 1, 2; Salzburger Gleichbehandlungsgesetz gegenüber den Vorrangregeln der ObjV; Verhältnis zur VO (EU) 2022/868 (die Landesgesetze nehmen sie nicht auf; kein Fund); Vertragsschablonenverordnungen der Gemeinden; Rechtsprechung außer der genannten Stichprobe.

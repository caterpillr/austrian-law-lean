# Review PR #1613 (unabhängiger Leser, nur gelesen, nichts gebaut)

Inoffiziell, keine Rechtsauskunft.

**Funde: K1: 1 · K2: 4 · K3: 7 · K4: 9**
Vor dem Merge beheben: K1-1, K2-1, K2-2, K3-1, K3-2, K3-3, K3-4. Der Rest kann nachfolgen.

Werkzeuge: `stellen.py` 0 Fehler; `stellen.py --streng` (PR-Module) 1 Fehler (K4-9); `hinweise.py` 0 Fehler, 1 Hinweis; `kernlogik.py` 0 harte Verstöße; `zitate.py --offline` 4 Treffer in `site/module.md` außerhalb der neuen Zeilen, viele Dateien mangels Zwischenspeicher nicht geprüft.

## K1 (falsches Rechtsergebnis)

**K1-1 · `site/beitraege/fristen/StHKanlG.md:2`, Spalte „Folge“: „Die Behörde kann weitere Schritte anordnen“.** Das ist eine falsche Entwarnung. § 23 Abs 5 StHKanlG: „Die Behörde hat der/dem Verfügungsberechtigten der Anlage die unverzügliche Behebung der gemäß Abs. 4 angezeigten Mängel mit Bescheid aufzutragen oder […] Bei fruchtlosem Ablauf der Frist ist die Stilllegung der Anlage aufzutragen.“ Nach Abs 4 Z 3 muss die prüfberechtigte Person die Behörde verständigen.
Vorschlag: „Meldung an die Behörde; sie trägt die Behebung mit Bescheid auf, bei fruchtlosem Ablauf dieser Frist die Stilllegung“.

## K2 (unehrlicher Typ, Umkehrschluss, Widerspruch)

**K2-1 · `KtnJG/Verwertung.lean:152` `alsBieterZuzulassen` gibt `ja` aus bloß notwendigen Bedingungen.** § 28 Abs 2: „Als Bieter ist **nur** zuzulassen, wer das Vadium ordnungsgemäß erlegt hat und nachweist, daß er […] erfüllt.“ Vorschlag: bei erfüllten Bedingungen `offen`, oder Name und Docstring auf „Voraussetzungen des § 28 Abs 2 erfüllt“. Dasselbe Muster („darf nur“) haben `KtnJG/Pacht.lean:206` `geeignet`, `:234` und `:246`; dort sagt der Docstring „Darf … verpachtet werden?“ statt „Eignung nach § 18“.

**K2-2 · `Verwertung.lean:186` `vadiumZurueck` gibt `false`, wo der Text schweigt.** § 28 Abs 9 sagt nur, dass der Ersteher das Vadium „nach fristgerechtem Ersatz […] und nach fristgerechtem Erlag“ zurückerhält. Bei verspätetem Ersatz sagt er nicht, dass es verfällt; nach § 27 „haftet“ es nur. Bei Anrechnung mit Zustimmung ist auch ein Überschuss nicht geregelt. Vorschlag: `Wertung` mit `offen` statt `false`.

**K2-3 · `Verwertung.lean:372` `beschlussWirksam` gibt `true` allein aus der Zustimmung.** Gemeinderatsbeschluss und bei lit a/b die Genehmigung (§ 33 Abs 5) fehlen; nur der Docstring schränkt ein. Vorschlag: umbenennen (`zustimmungLiegtVor`).

**K2-4 · Zwei Antworten ab 50 MW.** `StmkHKanlG.Ueberpruefung.wiederkehrend` gibt dort `widerspruch`, `StmkHKanlVO.Ueberpruefung.umfassend` (`:146`) dagegen `jaehrlich`. Vorschlag: im Docstring von `umfassend` den Widerspruch nennen oder dort angleichen, mit Satz.

## K3 (fehlende Prüfung)

**K3-1 · Keine Stellen-Tags in fünf Modulen:** `InvKG/Genehmigungspflicht`, `DevG/Inlaender`, `KLTGO/Anfragen`, `SLTGOG/Anfragen`, `StmkLTGO/Anfragen` haben weder `@key` noch `@nicht-modelliert`. Damit prüft `stellen.py` dort keine Vollständigkeit (PAKET.md § 2).

**K3-2 · Vier-Wochen-Frist der Erstüberprüfung fehlt, obwohl der Satz als gerechnet getaggt ist** (`StmkHKanlG/Ueberpruefung.lean:61` und `:145`). § 20 Abs 1: „binnen vier Wochen nach Erstinbetriebnahme […] durchführen zu lassen“. Der Grund („Verschiebung nicht geregelt“) trägt nicht: Solche Enden rechnet der PR anderswo mit `offen`. Das ist die wichtigste Frist für Hauseigentümer. Vorschlag: Fristfunktion, Übersichtszeile; ebenso prüfen für § 23 Abs 2.

**K3-3 · `stand/` unvollständig:** § 10 Abs 3 StHKanlVO (`LST40028448`), in `verordnungsAusnahme` (`:138`) gerechnet, und § 19 Abs 1 StHKanlG (`LST40028419`), darauf gestützt, stehen weder unter „Fassung:“ noch in `stand/`. Eine Novelle der Ausnahmen bliebe unbemerkt.

**K3-4 · RIS-Indizes fehlen** (`indizes`) in `stand/DevG-2004-20003062.json`, `InvKG-20011250.json`, `StHKanlG-20001304.json`, `StHKanlVO-20001306.json` (`ris.py indizes --speichern`).

**K3-5 · `Verwertung.lean:405` `einwendungRechtzeitig` (ebenso `beschwerdeRechtzeitig`) urteilt nach dem Eingang.** Ob der Postlauf zählt (§ 33 Abs 3 AVG), ist bei einem Verfahren der Gemeinde nicht belegt. Ein am 13. Tag aufgegebener, am 16. Tag eingelangter Brief ergibt `nein`. Vorschlag: als Annahme nennen oder diesen Fall `offen`.

**K3-6 · `KtnJG/Pacht.lean:186` und Eignungsnachweis sind freie Eingaben,** obwohl `KtnJG/Jagdkarte.lean` die Verweigerung nach §§ 37, 38 bereits rechnet. Vorschlag: importieren oder begründen.

**K3-7 · DevG: Definition ohne Rechtsfolge.** Wer „Inländer“ ist, erfährt nicht, was daraus folgt (etwa Meldepflichten an die OeNB nach den Meldeverordnungen, mit Schwellen und Fristen). Für Leser bringt das Modul so wenig; entweder die Meldepflicht ergänzen oder die DevG-Frage streichen. Der Teil der Z 11 zu juristischen Personen fehlt. Die Meldeverordnungen habe ich nicht gelesen.

## K4 (Text)

1. `site/beitraege/befunde/APneu.md:78`: „(die Ausnahme für Klimaanlagen ist nicht modelliert)“ spricht über das Modell. Streichen.
2. `Fragen/JagdpachtKaernten.lean:48`: § 33 Abs 3 verlangt „**mündlich** vor dem Gemeindeamt persönlich“. In der Antwort ergänzen: „Ein Brief genügt nicht.“
3. `Fragen/JagdpachtKaernten.lean:39`: Bei der Kündigung aus wirtschaftlichen Gründen fehlen der Nachweis und die halbjährige Frist zum Jahresende (Zugang bis 30. Juni).
4. `Fragen/LandtagAnfragen.lean:34, 43, 60`: Der Personenkreis fehlt („als Mitglied des Landtages“). Bürger können diese Anfragen nicht stellen.
5. Fragen insgesamt: Die sechs Landtagsfragen betreffen nur Abgeordnete. Vorschlag: höchstens zwei behalten (schriftliche Antwortfrist Kärnten und Salzburg); Aktuelle Stunde, Verweis und Akteneinsicht streichen. Die Aktuelle-Stunde-Antwort spricht außerdem vom „Modell“. Für Bürger wären Petitionen nützlich; sie sind nicht modelliert. Die Karenz nach § 6a K-LTGO ist ebenfalls nur für Abgeordnete.
6. `Fragen/Aussenwirtschaft.lean`, erste Frage: Es fehlen Folge und nächster Schritt (Antrag, kein Vollzug vor Genehmigung, Folgen ohne Genehmigung). Vorher §§ 6, 7, 25 bis 27 InvKG lesen.
7. `InvKG`: Unionsrecht fehlt im Kopf. Die Verordnung (EU) 2019/452 gilt, die Verordnung (EU) 2026/1386 ersetzt sie ab 17. Jänner 2028 (Datum nach Websuche, nicht am Amtsblatt geprüft). Unter „Geltungsbeginn“ nennen.
8. § 2 Abs 1 Z 3 lit c InvKG verweist auf „§ 1 lit. d“ statt „§ 1 Z 3 lit. d“. Am PDF prüfen, dann nach `site/fehler/` oder auf die Kandidatenliste.
9. `stellen.py --streng`: `20001304/p1/abs3/satz2` (Anmerkungszeile „Anm.: in der Fassung …“) ohne Zuordnung. Außerdem meldet `hinweise.py` den Satznamen `ruecknahme_nach_antwort_nicht`.

## Übersichtsseiten: fehlende Zeilen (höchstens fünf)

| Zeile | Fundstelle |
| --- | --- |
| Steiermark: neue Heizung binnen 4 Wochen ab Erstinbetriebnahme prüfen lassen | § 20 Abs 1 StHKanlG |
| Kärnten: Jagdpachtvertrag (nicht Gemeindejagd) binnen 8 Tagen vorlegen | § 16 Abs 3 K-JG |
| Kärnten, Gemeindejagd: Kaution binnen 2 Wochen erlegen | § 32 Abs 1 K-JG |
| Kärnten: Jagdpacht zum Jahresende kündigen, bis 30. Juni | §§ 22, 23 K-JG |
| Altersgrenzen: Jagdpacht in Kärnten erst ab 21 | § 18 Abs 1 lit c K-JG |

## Wortvergleich

| Funktion | Stelle | Ergebnis |
| --- | --- | --- |
| `formEntspricht`, `genehmigungZuErteilen`, `vorlageRechtzeitig`, `genehmigtDurchFristablauf`, `nichtig` | § 16 | stimmt (Gemeindejagd vorsichtig `offen`) |
| `pachtende`, `restVerpachtbar`, `pachtjahrEnde` | § 17 | stimmt (Lesart zum Rest genannt) |
| `geeignet`, `mitpachtZulaessig`, `juristischePersonZulaessig`, `jagdgesellschaftZulaessig`, `gemeindeDarfPachten` | § 18 | Bedingungen stimmen; K2-1, K3-6 |
| `hoechstzahl`, `nichtAngerechnet` | § 19 | stimmt |
| `unterverpachtungZuBewilligen`, `neuerPachtzins` | §§ 20, 21 | stimmt |
| Kündigung und Erlöschen nach Tod | § 22 | stimmt |
| `mussAufloesen`, `fortsetzungDerUebrigen`, Kündigungsgründe | § 23 | stimmt |
| `versteigerungErlaubt`, Bedingungen, Kundmachung, `vadiumZulaessig` | §§ 24 bis 27 | stimmt |
| `alsBieterZuzulassen`, Vorzug, `ergebnislos`, `vadiumZurueck` | § 28 | K2-1, K2-2; sonst stimmt |
| Vorrang, neue Versteigerung, Beschwerde, Beschluss | §§ 29, 30 | stimmt |
| Kosten, Kaution, `behoerdeVerfuegt` | §§ 31, 32 | stimmt (höherer Betrag und „oder“ als Lesart ausgewiesen) |
| Freie Hand, Zwei Drittel, Einwendungen | § 33 Abs 1 bis 5 | stimmt; K2-3, K3-5 |
| `versteigerungNachVersagung` | § 33 Abs 6 | stimmt („oder“ richtig `offen`) |
| Jagdverwalter, Abrechnung, Verfall, Beitrag | §§ 34, 35 | stimmt |
| `erstpruefung`, `wiederkehrend`, `zweijaehrigeKontrolle` | §§ 20, 21 StHKanlG | stimmt; K3-2 |
| `mangelfristHoechstWochen`, `verlaengerung`, `inspektionspflicht` | §§ 23, 24 StHKanlG | stimmt |
| `verordnungsAusnahme` | § 10 Abs 3 StHKanlVO | stimmt; K3-3 |
| `einfach`, `umfassend`, `inspektionsIntervall` | §§ 11 bis 13a StHKanlVO | stimmt mit ausgewiesenen Lesarten; K2-4. Vorrang der engeren Ziffer bei Gas unter 26 kW, aber `offen` bei Warmwasserbereitern ab 50 kW: nicht ganz gleichmäßig |
| Schwellen 10/25/50, Kleinstunternehmen (unter 10 und unter 2 Mio), Zurechnung Z 1 bis 4, gemeinsamer und mittelbarer Erwerb | §§ 1, 2, 4, 5 InvKG | stimmt; Anlage ist Eingabe; „ja“ beim Erwerb des ganzen Unternehmens ist benannte Lesart |
| 1 Ob 87/26i, OLG Wien 15 R 108/25z | Entscheidungstexte | Gericht, Zahl, Zitat und Inhalt stimmen |
| `inlaender` | § 1 Abs 1 Z 11 DevG | stimmt für natürliche Personen; K3-7 |
| Monatsfrist, mündliche Antwort, Akteneinsicht, Dringlichkeitsanfrage, Karenz | §§ 6a, 22, 24, 24a K-LTGO | stimmt |
| Antwortfrist 6 bzw. 7 Wochen, Verweis, dringliche Anfrage, Fragestunde | §§ 77 bis 78a LTGOG | stimmt |
| Besprechung, dringliche Anfrage, Befragung, Aktuelle Stunde | §§ 67 bis 69, 71 GeoLT | stimmt (`befragungZulaessig` lässt 0 Fragen zu, unerheblich) |

## Stichprobe „behoben“ (6 von 6 im Code)

§ 28 Abs 2 zweiter Weg nur für Drittstaatsangehörige; `beiGemeindejagdOffen`; Tag der Entscheidung in § 25 Abs 2; `antragNachAbs6a`; `dringlichkeitBegruendet`; `verordnungsAusnahme`.

## Sonst

* `stand/`: nur neue Dateien, nichts verloren. Gleiche Gesetzesnummern in anderen Ländern (20000013, 20000230) stehen in eigenen Dateien; keine Kollision gesehen. Der PR enthält keine neuen Fehlerseiten.
* Kundmachungen ab 2027: Stichprobe zum 1. 7. 2027 (K-JG §§ 18, 33; StHKanlG § 20; StHKanlVO § 11; InvKG § 2; DevG § 1) zeigt dieselben Dokumente.
* Jagdfragen und Übersicht „Jagen“ auf main: kein Widerspruch und keine doppelte Rechnung gefunden außer K3-6.

## Nicht geprüft

* Kärntner Verordnungen (Vertragsmuster, Versteigerungsbedingungen, Kundmachungsmuster) und ob sie weitere Fristen oder Beträge festlegen.
* EG-K, GewO, Feuerungsanlagen-Verordnung und EABG im Wortlaut; Vergleich mit den Kärntner und burgenländischen Heizungsmodulen; § 24a StHKanlG.
* OeNB-Meldeverordnungen, InvKG §§ 6 bis 9 und 25 bis 29, Anlage 1.
* Landtage: §§ 19, 49 bis 51 K-LTGO, §§ 63, 64, 79, 80 LTGOG, §§ 9, 30, 31, 33, 40, 57, 64, 66 GeoLT nicht am Text verglichen; Regeln zur tagungsfreien Zeit nur in den erfassten Paragraphen gesucht (keine gefunden).
* Rechtsprechung zum K-JG nicht am Volltext nachgelesen.

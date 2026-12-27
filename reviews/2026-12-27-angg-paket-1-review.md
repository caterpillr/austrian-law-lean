# Review: AngG Paket 1 (`git diff main...angg-1`)

Inoffiziell, keine Rechtsauskunft. Bericht eines KI-Agenten der Maintainer.

Stand 27. Dezember 2026. Nur gelesen, nichts gebaut. Pfade ohne Vorsatz liegen unter `AustrianLawLean/`.
Klassen: K1 falsches Rechtsergebnis, K2 unehrlicher Typ, Umkehrschluss oder Widerspruch, K3 fehlende Prüfung oder Beleg, K4 Text.

**Urteil: so nicht mergen.** Es gibt 12 K1-Befunde, und das neue Diagramm hat kein Bild (K3-1).

## K1: falsche Rechtsergebnisse

**K1-1 `AngG/Austritt26.lean:173` `entlassungZulaessig9`.** § 9 Abs 2: „Weibliche Angestellte dürfen wegen der durch ihre Schwangerschaft … oder ihre Niederkunft verursachten Dienstverhinderung nicht entlassen werden.“ `.nein` ergibt `.ja`, und `angg_entlassungsschutz` beweist das. Eine Entlassung aus anderem Grund ist damit noch nicht zulässig (§ 27 AngG, MSchG). Vorschlag: `.ja` → `.nein`, sonst `.offen`.

**K1-2 `AngG/Aufloesung19.lean:178` `ruecktrittDienstgeber`.** § 30 Abs 2: „Außer diesem Falle kann der Dienstgeber vor Antritt des Dienstes vom Vertrage zurücktreten …“, Satz 2 „Das gleiche gilt, wenn ein Grund vorliegt …“. `ruecktrittDienstgeber false true .nein 0 .ja = .ja`: Rücktritt nach Dienstantritt, als Satz bewiesen. Vorschlag: `angetreten = true` → `.nein` auch beim Entlassungsgrund. Außerdem fehlt „der vereinbarte Tag ist schon da“: vor diesem Tag liefert „nicht angetreten“ bereits `.ja`.

**K1-3 `AngG/Aufloesung19.lean:196` `entgeltAb`.** § 30 Abs 3 Satz 2 und 3: Verzögerung „infolge Verschuldens des Dienstgebers oder infolge eines diesen treffenden Zufalles um mehr als vierzehn Tage“, dann „Tritt der Angestellte im letzteren Fall … den Dienst an“. Die 14 Tage fehlen. Zwei Tage Verzug geben nach dem Modell das Entgelt nach § 30. Vorschlag: Tageszahl als Eingabe; unter der Grenze `none` (§ 30 sagt dazu nichts).

**K1-4 `AngG/Abfertigung23a.lean:92` `anspruch23a`.** § 23a Abs 7: „Im übrigen gilt der § 23 sinngemäß“; § 23 Abs 1: „Hat das Dienstverhältnis ununterbrochen drei Jahre gedauert“. `anspruch23a true 0 .invaliditaetspension = true` (ebenso Z 3 und 4). Der Befund im Kopf („keine Mindestdauer“) führt irre. Vorschlag: `3 ≤ dienstjahre` für Z 2 bis 4, Grenzfälle 2 und 3.

**K1-5 `AngG/Abfertigung23a.lean:159` `entgeltAbs4a`.** § 23a Abs 4a: „vom Durchschnitt der in den letzten fünf Jahren geleisteten Arbeitszeit … auszugehen“. Gerechnet wird der Durchschnitt bezahlter Beträge (`summeCent / monate`). Nach Gehaltserhöhungen ist das zu niedrig. Vorschlag: mittlere Arbeitszeit bilden und mit dem Entgelt je Arbeitszeit rechnen; auf fünf Jahre begrenzen.

**K1-6 `AngG/Provision10.lean:73` `genehmigt`.** § 10 Abs 2: „wenn dieser nicht ohne Verzug, nachdem er vom Abschluß des Geschäftes Kenntnis erhalten hat, dem Dritten erklärt …“. `genehmigt true false _ = some .ja`, auch ohne Kenntnis und bevor die Überlegungszeit um ist. Vorschlag: Kenntnis und „Verzug eingetreten“ als Eingaben.

**K1-7 `AngG/Pflichten6.lean:199` `auftragUntersagt`.** § 7 Abs 4: „Aufträge, die in das Gebiet der geschäftlichen Tätigkeit des Dienstgebers fallen“. Diese Voraussetzung ist keine Eingabe. Ein fachfremder Auftrag mit beeinträchtigtem Interesse gilt als untersagt. Vorschlag: Eingabe ergänzen.

**K1-8 `AngG/Aufloesung19.lean:84` `probeLoesbar`.** Beginn 31. 1. 2027: `plusMonate` kürzt auf den 28. 2., `vortag` zieht noch einen Tag ab. Letzter Probetag ist damit der 27. 2.; der Monat (§ 902 Abs 2 ABGB) reicht bis zum 28. 2. Gleiches bei 29. und 30. 1. sowie 31. 3. Derselbe Rand steckt in `ende20Abs5` (`AngG/Austritt26.lean:182`). Vorschlag: Monatsklemme gesondert behandeln, Grenzfall ergänzen.

**K1-9 `AngG/Aufloesung19.lean:221` `ersatz31`.** § 31 Abs 1: „falls die vereinbarte Dienstdauer drei Monate nicht übersteigt“. Befristung 1. 1. bis 1. 4. 2027 (drei Monate und ein Tag) gilt als nicht übersteigend, `angg_ruecktritt_ersatz` beweist es. `uebersteigtDreiMonate` (`ABGB/DienstvertragAufloesung.lean:215`) rechnet ab einem Ereignistag; die Befristung zählt den ersten Tag mit. Vorschlag: eigene Zählung mit beiden Randtagen.

**K1-10 `AngG/Provision10.lean:111` `abrechnungstag`.** § 10 Abs 4 rechnet „die zu zahlenden Provisionen“ ab; nach Abs 3 ist die Verkaufsprovision erst mit der Zahlung erworben. Die Funktion nimmt das Geschäftsdatum. Verkauf im Februar, Zahlung im Mai: Abrechnung 31. 3., vor dem Erwerb. Liegt der Austritt vor dem Geschäft, liegt auch die Abrechnung davor. „mangels Vereinbarung“ ist keine Eingabe. Vorschlag: Erwerbstag als Eingabe.

**K1-11 `AngG/DiagrammFristlos26.lean:54, 90, 132` Mitverschulden.** Grundlose Entlassung und irgendein eigenes Verschulden führen zu „ERMESSEN DES RICHTERS“. RS0116864 (im ABGB-Modul und auf der Seite zitiert): § 32 ist „grundsätzlich nur bei berechtigter vorzeitiger Auflösung“ anwendbar, sonst nur mit zusätzlichem, für den Ausspruch kausalem Verhalten. Die Seite schreibt nur „enger“. Das ist ein falscher Alarm. `ABGB` hat dafür `anwendbar1162cRspr`. Vorschlag: im Baum nach dem kausalen Zusammenwirken fragen, sonst Entschädigung.

**K1-12 `Fragen/AngestellteProvisionUndZeugnis.lean:37` und `site/befunde.md:33`.** „Nach der Rechtsprechung beginnt die Frist bei später fälligen Ansprüchen erst mit der Fälligkeit, dann ist die Klage rechtzeitig.“ Das gilt nur für den später fälligen Teil. Die ersten drei Monate sind sofort fällig (§ 29 Abs 2) und am 15. 10. verfallen. Das ist eine falsche Entwarnung. Vorschlag: „Für den später fälligen Teil ja, für den sofort fälligen nein.“

## K2: Umkehrschlüsse, unehrliche Typen, Widersprüche

**K2-1 Diagrammtexte** (`AngG/DiagrammFristlos26.lean:82–133`, `site/fristlos-diagramm.md`): Die Überschrift verspricht „bis wann klagen“. Die Anfechtung der Entlassung binnen zwei Wochen (§ 106 Abs 2 iVm § 105 Abs 4 ArbVG) fehlt ganz. Ebenso fehlt, dass eine verspätet ausgesprochene Entlassung unberechtigt ist (RS0031799). Der Kasten „Entgelt für Geleistetes nur, soweit nicht wertlos“ lässt weg, dass § 28 Abs 2 nur „noch nicht fällig[es]“ Entgelt betrifft.

**K2-2 `AngG/Austritt26.lean:141` `arbeitEinstellen`.** 50 Tage vor der Entbindung ergibt sich `false`. § 3 Abs 1 MSchG: „in den letzten acht Wochen vor der voraussichtlichen Entbindung … nicht beschäftigt werden“. `false` schließt aus, was sogar geboten ist. Vorschlag: `Option`, MSchG nennen. Eine Niederkunft in der Vergangenheit wird auch beantwortet.

**K2-3 `AngG/Geltung1.lean:265, 253`.** `angestellterStatus .nichtGeregelt false = .keiner`: aus „nicht geregelt“ wird „nein“. `journalistenGVorrang false _ = .nein`: Art. 7 Z 1 sagt zu Nicht-Redakteuren nichts.

**K2-4 `AngG/Geltung1.lean:171, 199`.** `taetigkeit = .untergeordnet` (oder `.sonstige`) mit `vorwiegend = .nein` ergibt `giltNicht`. „Untergeordnet, aber nicht vorwiegend“ schließt nach § 1 Abs 2 nicht aus. Vorschlag: `vorwiegend = .nein` bei nicht genannter Art → `offen`.

**K2-5 `AngG/Provision10.lean:68, 88, 136`.** § 10 Abs 1: „Ist bedungen, daß der Angestellte … Provision erhalten soll“. Ohne diese Eingabe gibt `satz10 none (some 30) = some 30`, und `direktgeschaeft` sagt `.ja`.

**K2-6 `AngG/Aufloesung19.lean:122` `hoechsteVerlaengerung`.** `.offen .offen` ergibt 3 Monate: offen wird wie ja behandelt. Kein Test.

**K2-7 Fristen ohne Kalender** (AGENTS: „Fristen nie von Hand rechnen“). `fristAnnahme` (`AngG/Abfertigung23a.lean:126`): Annahme 2. 1. 2027, der 56. Tag ist Samstag, der 27. 2.; eine Erklärung am Montag, 1. 3., gilt als verspätet (§ 903 ABGB). `fristKarenz` (Zeile 136) ist eine Rückwärtsfrist ohne „offen“ an freien Tagen. `fristendeNach9a` (`AngG/Pflichten6.lean:232`) liefert im eigenen Beispiel den Karfreitag 2027 als festen Tag.

**K2-8 Vor 2000 zählt `plusTage` falsch**, ohne Sperre: `raeumungsfrist false`, `ende20Abs5`, `arbeitEinstellen`, `fristAnnahme`.

**K2-9 Zweites Modell zur selben Frist.** `rechtzeitig34` (`AngG/Aufloesung19.lean:254`) verschiebt freie Endtage, `rechtzeitig1162d` (`ABGB/DienstvertragAufloesung.lean:286`) nicht. Ereignis 4. 3. 2027, Klage 6. 9.: AngG rechtzeitig, ABGB verspätet. RS0029697 (im ABGB-Modul) wendet das Fristengesetz auf beide an.

**K2-10 `AngG/Provision10.lean:162` `entschaedigung12`.** RS0028047 (im Kopf): „setzt ein schuldhaftes Verhalten des Arbeitgebers voraus“. Verschulden wird nicht geprüft.

**K2-11 Wertungen als `Bool`:** `ersatzausloesend` („ohne wichtigen Grund“, „schuldbares Verhalten“), `wichtigeGruendeBeimDritten`, `durchVerhaltenDg`.

**K2-12 `AngG/Pflichten6.lean:283`.** „soweit es die Art der Beschäftigung zuläßt“ wird auch auf Heizung und Sitzplätze erstreckt (zweiter „daß“-Satz). Diese Lesart ist nicht genannt. `wohnraumZulaessig false _ = .ja` (Zeile 278) antwortet, wo keine Pflicht besteht.

**K2-13 `AngG/Zeugnis39.lean:81` `stehtEntgegen 6 0 .nein = .nein`** (ebenso 20 0, 30 0): „ganzer Paragraf“ gibt Entwarnung, obwohl § 40 Teile davon nennt. Vorschlag: dort `offen`.

**K2-14 `AngG/Geltung1.lean:215, 220`.** §§ 72, 77, 84 meinen die alte Gewerbeordnung (1859); ohne diese Angabe liest man die GewO 1994, und jede beliebige Zahl „bleibt“. `abgbErgaenzt` gibt nur die Eingabe zurück und trägt `@key`.

## K3: fehlende Prüfung oder Beleg

**K3-1 `site/dot/fristlos.dot` und `fristlos.svg` fehlen.** `site/fristlos-diagramm.md:14` bindet das SVG ein. `svg_inline` in `site/build.py` meldet dann einen Fehler, und `tools/dot_export.sh --pruefen` schlägt fehl (aus dem Code gelesen, nicht ausgeführt). Vor dem Merge erzeugen.

**K3-2 „Keine passende Entscheidung“ zu Verkäuferinnen ist falsch** (`AngG/Geltung1.lean:30`, Bericht). OGH 19. 12. 1978, 4 Ob 106/78 (`ECLI:AT:OGH0002:1978:0040OB00106.78.1219.000`): Verkäuferin („Ladnerin“), die eine Bäckereifiliale führt; nach Prüfung des Einzelfalls Angestellte nach § 1 Abs 1 AngG. Tragend entschieden, in den Entscheidungstexten auffindbar. In 9 ObA 194/90 war die kaufmännische Tätigkeit einer Verkäuferin unbestritten (nicht entschieden). Ordinationshilfe: auch ich fand nichts. Kellner: ein Treffer (10 ObS 217/99f), nicht gelesen.

**K3-3 `AngG/Provision10.lean:125`:** `@key art1p14/abs1` (Abrechnung nach Bilanz, „mangels Vereinbarung“) wird nicht gerechnet, nur Abs 2.

**K3-4 `AngG/Abfertigung23a.lean:149`:** `@key …/abs3/z1` (Geburt, Schutzfrist) rechnet nichts; „lebendes Kind“ und bei Z 2 „zweite Lebensjahr noch nicht vollendet“ fehlen.

**K3-5 `@key` an bloßem Durchreichen oder ODER:** `grund26`, `entschaedigung12`, `teilraeumungSofort`, `entgeltNach6` (nur Entgelt, nicht Art und Umfang der Dienste).

**K3-6 § 26 Z 2 ohne Rechtsprechung.** Zur Nachfrist bei Entgeltrückstand gibt es Rechtssätze, etwa RS0028939 (nach längerem Dulden Aufforderung mit Fristsetzung). Kopf und Diagramm sagen dazu nichts.

**K3-7 `frage_eigenes_geschaeft`** (`Fragen/AngestellteProvisionUndZeugnis.lean`) behauptet, Handelsgeschäfte im Geschäftszweig seien verboten und mit Bewilligung sei beides erlaubt, beweist das aber nicht vollständig (es fehlt `.handelsgeschaeftImZweig = .verboten`).

**K3-8 `@nicht-modelliert`:** § 8 Abs 9 lit b und c sind Rechenregeln mit Folge für Einzelne (lit c Satz 2: voller plus anteiliger Anspruch). § 10 Abs 5 wäre wie § 14 Abs 2 modellierbar.

**K3-9 `AngG/Provision10.lean:147` `bemessung`:** Eine Vereinbarung, die auch beim Abschluss gewährte Nachlässe nicht abziehen lässt, ist nicht darstellbar.

## K4: Text

**K4-1 `frage_eigenes_geschaeft`** (`Fragen/AngestellteProvisionUndZeugnis.lean:29`): „gleich in welcher Branche“, „Angestellte nach § 1“, „§ 2i AVRAG“ versteht ein Laie nicht. „Nicht unbedingt“ auf „Dürfen Sie?“ ist kein klares Ja, Nein oder Offen. Ob freie Berufe oder Kleingewerbe als „kaufmännisches Unternehmen“ zählen, sagt die Antwort nicht.
**K4-2** Provisionsfrage (Zeile 52): „mangels“ und „erworben“ sind keine Alltagssprache; dass bei anderen Geschäften die ganze Provision schon mit Abschluss erworben ist, fehlt.
**K4-3** Keine der fünf Antworten nennt Österreich.
**K4-4 `site/befunde.md:32`:** „Ein Stichtag allein“: RS0028850 gilt nur für Zahlungen, die nicht an eine besondere Leistung geknüpft sind; die Bedingung fehlt. Zeile 35 („Nicht unbedingt: Ein zweiter Job …“) ist keine klare Antwort und hat „§ 1“-Jargon.
**K4-5 `AngG/AbfertigungAlt.lean:74, 125`:** „nicht modelliert“ (lit b bis d, Z 2 bis 4, Raten, Väter, Abs 4a) stimmt nicht mehr.
**K4-6 `frage_klagefrist`** gibt es schon in `Fragen/Kleingartengesetz.lean`.
**K4-7 `AngG/Geltung1.lean:45`:** § 907 Abs 1 UGB sagt, Kaufleute gelten als Unternehmer, nicht, dass „Kaufmann“ in anderen Gesetzen den Unternehmer meint. Als offene Lesart kennzeichnen.
**K4-8 `AVRAG/Konkurrenzklausel.lean:103–106` (vorbestehend):** Die nicht gefundenen Zitate sind Materialien bzw. Kundmachung in „…“. Materialien gehören nach Hausstil in ‚…‘; die Kundmachung braucht ihre Dokumentnummer.

## Zu den Fragen des Auftrags

* **0 (Bericht, stand, @key):** `stand/AngG-10008069.json` ist neu, nichts ging verloren. @key: K3-3 bis K3-5, K2-14.
* **1 (§§ 1–5, 42):** § 5-Logik und § 42 Abs 3 und 4 stimmen; Befunde K2-3, K2-4, K2-14.
* **2 (§§ 6–13):** Reihenfolge in § 6 Abs 1 und Verweis in § 6 Abs 3 stimmen; § 7 Abs 1 und 4 sind getrennt, § 7 Abs 3 und § 13 stimmen. Befund K1-7.
* **3 (§§ 10–16):** § 11 Abs 3, §§ 15, 16 stimmen. Befunde K1-6, K1-10, K2-5.
* **4 (§§ 19–34):** Fristbeginn nach § 34 je Anspruchsart stimmt; die Spannung dazu ist mit RS0028739 und RS0029690 (Ketten bis 2023) gedeckt. § 29 rechnet richtig (Lesart B, RS0028296). Befunde K1-2, K1-3, K1-8, K1-9.
* **5 (§§ 26, 23a):** K1-1, K1-4, K1-5, K2-2, K2-7.
* **6 (§§ 39, 40):** § 39 und die Liste in `inVierzig` stimmen (17a siehe unten). Befund K2-13.
* **7 (Diagramm):** K1-11, K2-1, K3-1.
* **8 (zweite Modelle):** K2-9; bei § 32 Wortlaut und Rechtsprechung (K1-11).
* **9 (Abdeckung, §§ 17a, 33, 35):** Gründe bei `@nicht-modelliert` meist tragfähig (K3-8). RIS meldet für die drei Paragrafen „Nichts gefunden“.
* **10 (Fragen, befunde.md):** K1-12, K4-1 bis K4-4.
* **11 (Zitate):** K4-8. Keine abweichende ECLI.
* **12 (Rechtsprechung):** K3-2, K3-6.

## Sonst geprüft

* §§ 17a, 33, 35 AngG: Abruf am 27. 12. 2026. Ob und wann aufgehoben, ist damit nicht belegt. § 40 nennt 17a und 35 weiterhin.
* Alle in den Köpfen genannten Dokumentnummern der AngG-Module stehen in `stand/`.
* RS-Zitate der Köpfe von Geltung1, Pflichten6, Provision10, Aufloesung19, Zeugnis39 gegen den Rechtssatztext gelesen: Die Wiedergaben tragen.

## Wortvergleich

| Funktion | Stelle | Ergebnis |
|---|---|---|
| `geltung`, `ausgenommen5`, `ausschluss` | §§ 1–5, Art. 2 | im Kern stimmt; K2-4 |
| `abfertigungAltGilt`, `anwendbarAb`, `neuesAcht`, `abs2Alt` | § 42, Art. 10 | stimmt |
| `gewoBleibt`, `abgbErgaenzt` | § 42 Abs 1, 2 | K2-14 |
| `journalistenGVorrang`, `angestellterStatus` | Art. 7 Z 1, § 1 | K2-3 |
| `verbot7`, `folgen7`, `rechtzeitig`, `entlassungsgrundZ3` | §§ 7, 13 Abs 3 | stimmt |
| `auftragUntersagt` | § 7 Abs 4 | K1-7 |
| `fristendeNach9a` | § 9a | Inhalt stimmt; K2-7 |
| `annahmeVerboten`, `herausgabe13` | § 13 | stimmt |
| `kostenSchutz`, `wohnraumZulaessig`, `arbeitsraumOrdnungsgemaess` | § 18 | K2-12 |
| `genehmigt`, `abrechnungstag` | § 10 Abs 2, 4 | K1-6, K1-10 |
| `satz10`, `provisionErworben`, `direktgeschaeft` | §§ 10, 11 | K2-5 |
| `volleProvisionAbs3`, `bemessung` | § 11 Abs 3, 4 | K2-11, K3-9 |
| `entschaedigung12`, `buechereinsicht` | §§ 12, 14 | K2-10, K3-3 |
| `zahlungstage`, `haelften`, `anteil` | §§ 15, 16 | stimmt |
| `endetDurchZeitablauf`, `fruehestesEnde21` | §§ 19 Abs 1, 21 | stimmt |
| `probeLoesbar` | § 19 Abs 2 | K1-8 |
| `raeumungsfrist`, `teilraeumungSofort` | § 24 Abs 1, 3 | stimmt; K2-8, K3-5 |
| `hoechsteVerlaengerung` | § 24 Abs 2 | K2-6 |
| `dienstgeberErsatz`, `teilentgelt28`, `kuendigungsentschaedigung`, `gesamt29` | §§ 28, 29 | stimmt |
| `ruecktrittDienstgeber`, `entgeltAb` | § 30 | K1-2, K1-3 |
| `ruecktrittAngestellter`, `ruecktrittInsolvenz`, `dienstgeberErsatz31` | §§ 30, 31 | stimmt |
| `ersatz31` | § 31 | K1-9 |
| `richterErmessen`, `rechtzeitig34` | §§ 32, 34 | Wortlaut stimmt; K1-11, K2-9 |
| `grund26`, `grund27` | §§ 26, 27 | stimmt; K3-5, K3-6 |
| `entlassungZulaessig9` | § 9 Abs 2 | K1-1 |
| `ende20Abs5` | § 20 Abs 5 | Rand wie K1-8 |
| `arbeitEinstellen`, `einsatzFortzahlung` | § 8 | K2-2; `einsatzFortzahlung = false` liest sich als „kein Anspruch“, obwohl Abs 3 bleibt |
| `restTage`, `restUnfallTage`, `wochenBeiDiesemDienstgeber`, `tageMitEntgelt`, `tageImEintrittsjahr`, `verlangbar37` | §§ 8, 37 Abs 3 | stimmt |
| `ausschluss23Abs3`, `abzugAbs5`, `entgeltAbs8`, `dienstjahreOhneGeringfuegige`, `hoechstRaten`, `ratenBeginn` | §§ 23, 23a | stimmt |
| `anspruch23a`, `entgeltAbs4a` | § 23a Abs 1, 4a | K1-4, K1-5 |
| `elternaustritt`, `fristAnnahme`, `fristKarenz` | § 23a Abs 3–5 | K3-4, K2-7 |
| `zeugnis39`, `ausfolgung39`, `inVierzig` | §§ 39, 40 | stimmt |
| `stehtEntgegen` | § 40 | K2-13 |

## Werkzeuge

`stellen.py --streng`: 0 Fehler, 18 Warnungen. `stellen.py --bericht --paragraphen AngG 1-42`: 0 ohne Nennung. `hinweise.py` (geänderte Dateien): 0 Fehler, 8 Zitate nicht prüfbar. `zitate.py`: nur K4-8 (bei `ABGB/DienstvertragAufloesung.lean` fehlt für 31 Dokumente der zwischengespeicherte Text). `zitate_gate.py`: 1503 bei Bestand 1581. `kernlogik.py`: keine harten Verstöße. `module_erzeugen.py --pruefen`: in Ordnung.

## Rechtsprechung: Umfang der eigenen Suche

13 Aufrufe von `ris.py judikatur` (Justiz, einmal VfGH), Stand 27. 12. 2026. Drei davon holten Texte mit, die Zahl der einzelnen RIS-Abrufe liegt daher **über der Grenze von 14**.

## Nicht geprüft

* Kein Bau, kein Gate, keine Mutation; `check_sources.sh` und `site/build.py` nicht ausgeführt. Ergebnisse der Funktionen sind aus dem Code gelesen, nicht ausgewertet.
* VwGH nicht abgefragt. Zu §§ 7, 10, 39 nicht eigens gesucht; zu § 16 nur eine leere Suche.
* VfGH G10/89 (nennt § 5 AngG, Eisenbahnen) nicht gelesen; vor dem Merge ansehen.
* Ältere Fassungen von §§ 1 und 2 (vor 1993); `geltung` hat keinen Stichtag.
* Ob das MSchG bei Stillpausen mehr gibt als § 8 Abs 7.
* Die Funktionen in `AVRAG.Konkurrenzklausel` und `AngG.Arbeitsvertrag`, auf die `@nicht-modelliert` verweist, nur stichprobenweise.

## Erledigung

Stand: 27. Dezember 2026. Gebaut wurden nur die geänderten Module und ihre Aufrufer (`--wfail`), kein Gate, kein Vollbau.

### K1

* **K1-1:** `entlassungZulaessig9` gibt nur bei `.ja` ein `.nein`, sonst `.offen` (`angg_entlassungsschutz`).
* **K1-2:** `ruecktrittDienstgeber` nimmt `tagGekommen` und `ernstlicheWeigerung`; nach dem Dienstantritt immer `.nein`, vor dem Tag genügt das Nichtantreten nicht. Ob eine vorhersehbare Verzögerung vorher genügt, ist `.offen` (`angg_ruecktritt`).
* **K1-3:** `entgeltAb` verlangt mehr als vierzehn Tage, sonst `none`.
* **K1-4:** Z 2 bis 4 verlangen drei Jahre (§ 23a Abs 7 mit § 23 Abs 1); Befund im Kopf berichtigt. § 23a Abs 1 selbst nennt die zehn Jahre nur in Z 1.
* **K1-5:** `entgeltAbs4a` rechnet die mittlere Arbeitszeit der letzten 60 Monate ohne Karenzmonate mal Stundensatz (`angg_eltern_entgelt`).
* **K1-6:** `genehmigt` nimmt Kenntnis und Verzug; ohne Kenntnis gilt nichts als genehmigt.
* **K1-7:** `auftragUntersagt` nimmt `imGeschaeftsgebiet`.
* **K1-8, K1-9:** neu `monateLetzterTag` (erster Tag zählt mit), verwendet in `probeLoesbar`, `ersatz31` und `ende20Abs5`; Grenzfälle 28. bis 31. Jänner, 31. März, Schaltjahr (`angg_monate_letzter_tag`, `angg_probe_monatsende`).
* **K1-10:** `abrechnungstag` nimmt den Erwerbstag und „anderes vereinbart“; Austritt vor dem Erwerb: `none` (dazu sagt § 10 Abs 4 nichts).
* **K1-11:** Der Baum folgt RS0116864 (`anwendbar1162cRspr`): Ermessen nur bei einem zusätzlichen Beitrag.
* **K1-12:** Frage und Befunde trennen sofort fällige (verloren) und später fällige Ansprüche.

### K2

* **K2-1:** Baum fragt, ob ohne Zögern entlassen wurde (RS0031799); Kästen und Seite nennen die zwei Wochen nach § 106 ArbVG samt Betriebsratsschwelle; § 28 Abs 2 mit „noch nicht fällig“.
* **K2-2:** `arbeitEinstellen` hat drei Ausgänge (`recht8`, `verbotMSchG`, `nichtGeregelt`).
* **K2-3:** `angestellterStatus .nichtGeregelt false = .offen`; `journalistenGVorrang` ist `none` für Nicht-Redakteure.
* **K2-4:** Nicht genannte Art ohne bejahtes Überwiegen: `.offen` (`angg_nicht_genannt_offen`).
* **K2-5:** `satz10`, `provisionErworben`, `direktgeschaeft` nehmen `bedungen`.
* **K2-6:** `hoechsteVerlaengerung : Option Nat`; offene Wertungen geben `none`.
* **K2-7:** `fristAnnahme`, `fristKarenz` (Wertung) und `fristendeNach9a` (`Grundlagen.Fristende.Ende`) rechnen mit dem Kalender.
* **K2-8:** hier nicht gelöst; die Tageszählung vor 2000 wird in `Grundlagen.Datum` eigens behoben. Offen bleibt das für `raeumungsfrist`, `ende20Abs5`, `arbeitEinstellen`, `fristAnnahme` und `fristendeNach9a`.
* **K2-9:** ein Rechenkern, `ABGB.DienstvertragAufloesung.rechtzeitig1162d` (Verschiebung nach RS0029697, Hemmung 2020); `AngG.Aufloesung19.rechtzeitig34` ruft ihn auf. Das ändert ein veröffentlichtes Ergebnis, Zeile in `CORRECTIONS.md`.
* **K2-10:** `entschaedigung12` prüft auch das Verschulden (RS0028047).
* **K2-11:** `volleProvisionAbs3` und `ersatz31` nehmen Wertungen und geben (Wertung, Betrag).
* **K2-12:** Lesart im Docstring benannt, bei verneinter Zumutbarkeit und fehlender Heizung `.offen`; `wohnraumZulaessig` ist `none` ohne Überlassung.
* **K2-13:** teilweise genannte Paragrafen mit `abs = 0`: `.offen`, sofern nicht günstiger.
* **K2-14:** `abgbErgaenzt` entfernt, § 42 Abs 1 als `@nicht-modelliert`; alte Gewerbeordnung (1859) genannt.

### K3

* **K3-1:** `site/dot/fristlos.dot` und `.svg` erzeugt (Export nur dieses Bildes, `dot -Grankdir=TB`), Bild angesehen.
* **K3-2:** 4 Ob 106/78 als Einzelfall und VfGH G10/89 im Kopf von `Geltung1`.
* **K3-3:** `abrechnungsgrundlage14` rechnet § 14 Abs 1.
* **K3-4:** `anlassRechtzeitig` (lebend geboren, Schutzfrist; Kind unter zwei, acht Wochen); `elternaustritt` nimmt und gibt Wertungen.
* **K3-5:** `@key` bei `grund26` und `teilraeumungSofort` entfernt, je `@nicht-modelliert` mit Grund; `entgeltNach6` ist jetzt `inhaltNach6` für Dienste und Entgelt; `entschaedigung12` rechnet nach K2-10.
* **K3-6:** `entgeltGrund26Z2` (RS0028939) und Satz auf der Diagrammseite.
* **K3-7:** der fehlende Fall steht im Satz der Frage.
* **K3-8:** `jahrDesHoeherenAnspruchs` (lit b), `mindestUmstellung` (lit c Satz 2, Abzug von der Summe als Lesart), `buchauszug10` (§ 10 Abs 5).
* **K3-9:** `bemessung` nimmt die Vereinbarung oder den Gebrauch in beide Richtungen.

### K4

* **K4-1 bis K4-3:** die Fragen neu formuliert, jede nennt Österreich.
* **K4-4:** beide Befunde berichtigt.
* **K4-5:** Kopf und Docstring von `AbfertigungAlt` berichtigt.
* **K4-6:** `frage_angg_klagefrist`.
* **K4-7:** als offene Lesart gekennzeichnet.
* **K4-8:** Materialien und Kundmachung in ‚…‘; eine Dokumentnummer der Kundmachung wurde nicht nachgetragen.

### §§ 17a, 33, 35 AngG

§ 17a wurde durch Art. VIII Abs 1 Z 1 UrlG (BGBl. 390/1976) aufgehoben. Zu §§ 33 und 35 fand sich im RIS weder eine Fassung noch ein Rechtssatz; der Grund ist nicht belegt. § 40 nennt 17a und 35 weiter; ohne authentische Kundmachung gibt es dafür keine Fehlerseite (`Zeugnis39`).

### Mutation

`tools/mutiere.py -j 1` über die geänderten Definitionen: 428 Mutanten, 374 gültig, 360 getötet, 14 überlebt (Stand vor den nachgezogenen Grenzfällen: 26 überlebt in denselben Läufen). Die 14 sind gleichwertig:

* vertauschte Argumente einer symmetrischen Verknüpfung (`Wertung.oder`, `Wertung.und`, Produkt): `ruecktrittDienstgeber` (2), `provisionErworben` (2), `volleProvisionAbs3`;
* Gleichstände: `probeLoesbar`, `abrechnungstag`, `fristendeNach9a` (2; `+ 15` und `≤` treffen nur den Tag, an dem beide Zweige dasselbe liefern);
* `fristKarenz`: rückwärts wirkt die Karfreitagswertung nicht;
* `DiagrammFristlos26.ausgang` (4): `.nein` zu `.offen` vor einem Vergleich mit `= .ja`.

### Nicht geprüft

Gate, Vollbau, Negativkontrollen und `verify/check_snapshots.sh` liefen nicht. `stellen.py --streng`, `zitate_gate`, `hinweise`, `kernlogik`, `hash_gate`, `test_ris`, `test_gesetze`, `check_sources.sh --ohne-tests` liefen ohne Fehler.

## Gate

Volles Gate am 27. Dezember 2026 auf `e1e6a6277`: alle Spalten 0, auch die Negativkontrollen (gelaufen und grün).

# Review UrhG Paket 6, §§ 94 bis 116 und Artikel (Branch `urhg-6`, Stand `cd254112d`)

Inoffiziell, keine Rechtsauskunft. Nur gelesen; kein Bau, keine Mutation, kein Gate.

**Zahl je Klasse:** K1: 7 · K2: 6 · K3: 2 · K4: 5

## K1 (falsches Rechtsergebnis)

### K1-1 `berneSchutz`: `nein`, obwohl die Übereinkunft schützt (`UrhG/Geltungsbereich.lean`)
* **Art. 4 RBÜ fehlt:** „Auch wenn die Voraussetzungen des Artikels 3 nicht vorliegen, sind durch diese Übereinkunft geschützt: a) die Urheber von Filmwerken, deren Hersteller seinen Sitz oder seinen gewöhnlichen Aufenthalt in einem Verbandsland hat; b) die Urheber von Werken der Baukunst, die in einem Verbandsland errichtet sind, oder von Werken der graphischen und plastischen Künste, die Bestandteile eines in einem Verbandsland gelegenen Grundstücks sind.“
* **Art. 5 Abs. 3 Satz 2 fehlt:** „Gehört der Urheber eines auf Grund dieser Übereinkunft geschützten Werkes nicht dem Ursprungsland des Werkes an, so hat er in diesem Land die gleichen Rechte wie die inländischen Urheber.“ Die Funktion verlangt aber `nicht oesterreichIstUrsprungsland`. Beispiel: Filmwerk eines österreichischen Herstellers (Art. 5 Abs. 4 lit. c sublit. i: Österreich ist Ursprungsland), unveröffentlicht, Urheber aus einem Nichtverbandsland. Art. 4 und Art. 5 Abs. 3 geben ihm Inländerrechte, das Modell sagt `berneSchutz = nein` und, ohne andere Anknüpfung, `werkGeschuetzt = nein`.
* Der Docstring („`nein` heißt nur: Die Übereinkunft hilft nicht“) ist damit falsch.
* **Vorschlag:** Eingabe für die Art.-4-Fälle; Österreich als Ursprungsland nur sperrend, wenn der Urheber Österreicher ist (dann greift § 94 ohnehin), sonst Inländerbehandlung.

### K1-2 `berneSchutz`: `ja` ohne Art. 18 Abs. 2
„Ist jedoch ein Werk infolge Ablaufs der Schutzfrist, die ihm vorher zustand, in dem Land, in dem der Schutz beansprucht wird, Gemeingut geworden, so erlangt es dort nicht von neuem Schutz.“ Gerechnet ist nur Abs. 1 (gemeinfrei im Ursprungsland). Ein in Österreich schon freies, im Ursprungsland noch geschütztes Werk ergibt `ja`. Abs. 3 überlässt die Durchführung Sonderabkommen bzw. den Ländern. **Vorschlag:** zweite Eingabe „in Österreich nicht schon durch Fristablauf frei“ (Übergangsregeln beachten, also nicht automatisch `nein`).

### K1-3 Drittstaaten: `nein` aus § 96, § 97 Abs. 2, § 99 Abs. 3 ohne Unionsrecht (beide Geltungsmodule, Kopftexte, Fragen, Befund)
* EuGH 24. 10. 2024, C-227/23 (Kwantum), Volltext gelesen, Tenor 2: Art. 2 lit. a und Art. 4 Abs. 1 RL 2001/29 mit Art. 17 Abs. 2 und 52 Abs. 1 GRC verwehren es den Mitgliedstaaten, die materielle Gegenseitigkeit des Art. 2 Abs. 7 RBÜ auf ein Werk der angewandten Kunst eines Drittstaatsangehörigen aus einem Drittstaat anzuwenden; „Es ist allein Sache des Unionsgesetzgebers …“, diese Rechte einzuschränken. Tenor 3: auch Art. 351 AEUV hilft nicht (USA).
* OGH 20. 2. 2026, 4 Ob 166/25b (Kläger in China): „Nach der Rechtsprechung des EuGH (vgl Rechtssache C-227/23, Kwantum), ist die Richtlinie 2001/29/EG (InfoRL) ungeachtet des Umstands anzuwenden, dass der Kläger als Urheber seinen Wohnsitz in China hat.“ §§ 94 bis 96 habe ich in den geprüften Textstellen nicht erörtert gefunden.
* Das Modell sagt für einen Drittstaatsurheber ohne Anknüpfung `werkGeschuetzt = nein` und beweist das als `urhg_ohne_anknuepfung_kein_schutz`. Weder Modul noch Bericht erwähnen Kwantum.
* **Einordnung:** Kwantum entscheidet die Gegenseitigkeit nach Art. 2 Abs. 7 RBÜ. Dass die Begründung die Gegenseitigkeit des § 96 für die harmonisierten Rechte (Vervielfältigung, Verbreitung, öffentliche Wiedergabe) ebenso trifft, ist mein Schluss, naheliegend, aber nicht entschieden. Für Künstler und Tonträgerhersteller (Art. 2 und 3 RL 2001/29) gilt dieselbe Überlegung.
* **Vorschlag:** mindestens `offen` statt `nein`, wo alles an der Gegenseitigkeit hängt, Spannung im Kopf, Beispielsatz und Antworten anpassen.

### K1-4 `sendeverguetungZugaenglich` (§ 99 Abs. 5): `nein` entgegen RAAP
EuGH 8. 9. 2020, C-265/19 (RAAP), Tenor gelesen: Art. 8 Abs. 2 RL 2006/115 steht entgegen, dass ein Mitgliedstaat Drittstaatskünstler von der angemessenen Vergütung ausschließt (Tenor 1, im Licht des WPPT) bzw. den Anspruch von Künstlern und Tonträgerherstellern aus Vorbehaltsstaaten einschränkt (Tenor 2); Einschränkungen darf nur der Unionsgesetzgeber vorsehen. § 99 Abs. 5 („Ausländer jedenfalls nur nach Maßgabe von Staatsverträgen“) rechnet das Modell unbedingt (`sendeverguetungZugaenglich (.mensch .drittstaat) nein = nein`), ohne Spannung. Wie weit Tenor 1 die Hersteller aus Staaten ohne jeden Vertrag erfasst, ist offen. **Vorschlag:** `offen` und Spannung; auch § 97 Abs. 2 (Beteiligung ausübender Künstler) erwähnen.

### K1-5 Schutzfristenvergleich entfällt bei § 95 und Gegenseitigkeit (`endeNachVergleich`, Kopf „Lesarten“)
* Kopf: „Beruht er auf dem Erscheinen in Österreich (§ 95), wird nicht verglichen (Lesart: Österreich ist dann Ursprungsland, Art. 5 Abs 4 RBÜ).“ Das stimmt nicht allgemein: Nach § 9 Abs. 2 ist auch das binnen 30 Tagen im In- und Ausland erschienene Werk ein inländisches; erschienen z. B. zuerst in den USA, zwei Wochen später in Österreich, ist Ursprungsland nach Art. 5 Abs. 4 lit. a das Land mit der **kürzesten** Schutzdauer, nicht notwendig Österreich.
* Art. 7 Abs. 1 RL 2006/116 ist zwingend und hängt nicht an der Anknüpfung: Bei Drittland als Ursprungsland und Nicht-Unionsbürger „endet der in den Mitgliedstaaten gewährte Schutz spätestens mit dem Tag, an dem der Schutz im Ursprungsland des Werkes endet“ (Ausnahme nur Abs. 3, Altbestand 1993). Bei Schutz nach § 95 oder Gegenseitigkeit liefert `nurDurchStaatsvertrag = nein` dennoch exakt die volle österreichische Dauer. In der UrhG-Nov 1996 habe ich keine Umsetzung gefunden; RS0073497 wendet Art. 7 RBÜ unmittelbar an.
* **Vorschlag:** bei Drittland-Ursprung `min` oder Spanne; Art. 7 Abs. 1 und 2 (Leistungsschutz) als Spannung nennen.

### K1-6 Altes mechanisches Recht ohne zeitlichen Anwendungsbereich (`UrhG/Altwerke.lean`, `mechanischesRechtErfasst`)
§ 108 Satz 2 und 3 betreffen nur das **vor dem 1. Juli 1936** eingeräumte Recht. Die Funktion hat weder Datum noch Eingabe „eingeräumt“: `mechanischesRechtErfasst .rundfunk nein = .ausgeschlossen` gilt damit auch für einen Vertrag von 2026, und `.wiedergabeFuerGehoer` ergibt immer `.besteht`, auch ohne jede Einräumung. **Vorschlag:** Vertragstag und „Recht eingeräumt“ als Eingaben, sonst `nichtAusDieser`.

### K1-7 Fragen und Befund zur alten Lizenz: Verlängerung 2013 gibt es für gewöhnliche Werke nicht (`Fragen/UrheberrechtGeltung.lean` `urhg_alte_lizenz_2010`, `befunde/UrhG.md`)
§ 116 Abs. 1: Die Novelle BGBl. I Nr. 150/2013 ändert nur § 60 (Werkverbindung Musik mit Text), § 67 und § 76. Die Frage „Mein Verlag … hat 2010 eine bezahlte Lizenz erworben. Darf er das Werk auch während der 2013 verlängerten Schutzfrist nutzen?“ wird mit „Ja, aber nur gegen eine angemessene Vergütung“ beantwortet. Für einen Roman, ein Bild usw. wurde nichts verlängert; es gibt keinen Verlängerungszeitraum, also auch keine Vergütung dafür; nach Ablauf der unveränderten Frist ist das Werk frei. RS0130318 betrifft eben Textwerke in Werkverbindungen. Der Befund („Eine alte bezahlte Lizenz läuft in der Verlängerung weiter, aber nicht umsonst“) hat denselben Fehler. **Vorschlag:** Frage und Befund auf Liedtext bzw. Komposition mit Text, Darbietung, Schallträger beschränken und die Voraussetzung (§ 116 Abs. 2, am 1. 11. 2013 noch geschützt) nennen.

## K2 (unehrlicher Typ, Umkehrschluss, Widerspruch)

1. **`filmherstellerRecht`, § 104 Satz 2** (`Altwerke.lean`): Das Geltendmachen binnen Jahresfrist ist nur notwendig („so muß er sein Recht bei sonstigem Verlust … geltend machen“). Die Funktion schließt damit den Hersteller aus: `geltendGemacht = some t` ergibt `.ausgeschlossen`, ohne dass der Urheber ein Recht haben muss (Satz 1: Rechte beim Hersteller, außer einschränkende Vereinbarung). Der Kopf nennt das Lesart, die Funktion rechnet es sicher. Vorschlag: `offen`.
2. **US-Roman** (`urhg_roman_aus_den_usa`): „Ist der Roman zuerst oder auch in Österreich erschienen, ist er schon deshalb geschützt.“ „Auch“ ist zu weit: § 9 Abs. 2 erfasst nur das Erscheinen binnen 30 Tagen; eine österreichische Ausgabe Jahre später macht das Werk (nach dem Gegenschluss) nicht zum inländischen. Vorschlag: „zuerst oder binnen 30 Tagen auch in Österreich“.
3. **Schweizer Datenbank** (`urhg_datenbank_aus_der_schweiz`): Die Person „wohnt in der Schweiz“; die Antwort „Nein“ setzt Drittstaatsangehörigkeit voraus, die die Frage nicht nennt (eine Deutsche in Zürich ist nach § 99c erfasst). Außerdem fehlt, dass die Datenbank als Datenbankwerk urheberrechtlich (§ 40f, Berner Übereinkunft) geschützt sein kann; „Ist sie geschützt? Nein“ ist für Laien falsch lesbar. Vorschlag: „als Schweizer Staatsbürger, und nur zum Herstellerschutz“.
4. **Sängerin 2005** (`urhg_label_2005`): Die Antwort „Ja“ verschweigt die Gegenrechte genau dieser Lage: Kündigung nach 50 Jahren (§ 76 Abs. 7, unverzichtbar) und die jährliche Zusatzvergütung bei Pauschalentgelt (§ 76 Abs. 8, unverzichtbar, 20 %). Auch die 70 Jahre setzen voraus, dass der Tonträger binnen 50 Jahren erschienen oder wiedergegeben ist (§ 76 Abs. 5). „Für Urheberinnen ist die Vermutung umgekehrt“ betrifft nur Werkverbindungen.
5. **`verlaengerungsverfuegung .verguetungsanspruch`**: Die Schlüssel Art. 2 Abs. 3 (1972) und Art. 3 Abs. 3 (1953) sprechen nur von Werknutzungsrecht und Bewilligung; `.nichtErfasst` für Verfügungen über Vergütungsansprüche kommt dort aus dem Schweigen. Vorschlag: nur für § 116 Abs. 3 rechnen, sonst `offen`.
6. **Falsche Nachweise (Tags):**
   * `Darbietungen.verwertungsEnde` trägt § 109 Abs. 1 und § 110 Abs. 1 („§§ 66 bis 72 gelten … auch dann, wenn … vor dem Inkrafttreten stattgefunden hat“). Die Funktion rechnet nur das Fristende aus dem Jahr; für Vorträge vor 1973 sagt Art. 2 Abs. 4 (1972) überdies, wem die Rechte zustehen (nicht modelliert).
   * `Datenbankwerke.dienstgeberRechtDatenbankwerk` trägt Art. 4 Abs. 1 der Novelle 1998 („§§ 40f bis 40h gelten auch für Datenbankwerke, die vor dem 1. Jänner 1998 geschaffen worden sind“), gibt aber für vor dem 1. März 1993 geschaffene `offen` und kennt den 1. Jänner 1998 nicht. Ob Art. 4 Abs. 1 für diese Werke gerade `ja/nein` ergibt (Art. 2 Abs. 5 von 1993 nennt nur Computerprogramme), sollte der Autor entscheiden; so ist der Satz nicht gerechnet.
   * Die übrigen neuen Tags habe ich an der Funktion geprüft: im Kern tragfähig. Schwach, aber nicht falsch: § 112 an `schutzEnde` (rechnet nur das Ende), § 116 Abs. 13 Satz 1 an `ab2022` (nur das Datum).

## K3 (fehlende Prüfung, fehlende Stellen)

1. **UrhG-Nov 1996 (BGBl. Nr. 151/1996) Art. VII, VIII Abs. 1, 3, 4 und Art. IX fehlen** ohne Vermerk, weil das RIS sie nicht als Übergangsartikel führt; Wortlaut liegt vor. Art. VIII Abs. 3 (alte Verfügungen erfassen die Verlängerung im Zweifel nicht, Fortnutzung gegen Vergütung, auch über Vergütungsansprüche), Abs. 4 (wiederaufgelebter Schutz: vor dem 1. Juli 1995 begonnene und vorhandene Stücke), Art. IX (nachgelassene Werke, auch EWR-Wiederaufleben). Art. VIII Abs. 2 ist nur teilweise in `Schutzdauer` berücksichtigt; Art. VI in `Filmwerke`. Das ist praktisch die wichtigste Verlängerung (Lichtbild, Film, Rundfunk, EWR-Wiederaufleben); die Aussage „UrhG vollständig“ bzw. „letztes Paket“ ist so nicht gedeckt.
2. **„Ziffer nicht gelesen“ ist lesbar (1993, BGBl. Nr. 93):** Art. I Z 5 bis 7 sind die Vergütungsansprüche in § 45 Abs. 3, § 51 Abs. 2 und § 54 Abs. 2 (Schulbuch- u. ä. Nutzungen), die nach Art. 2 Abs. 6 für vor dem 1. März 1993 erstmals verbreitete Stücke nicht gelten; Z 8 bis 11 sind die Verweise auf § 16a in § 67 Abs. 2, § 74 Abs. 7, § 76 Abs. 6, § 76a Abs. 5. Die Vermerke zu `art2@NOR12160286/abs4, abs6` sind zu berichtigen, Abs. 6 ließe sich rechnen. (Die Ziffern der Novellen 1953 und 1972 habe ich nicht gelesen.)

**Fehlende naheliegende Fragen (höchstens drei):** „Sind Fotos einer Urheberin aus den USA/China in Österreich geschützt?“ (nach K1-3 offen zu beantworten); „Ein Werk ist im Herkunftsland schon frei, darf ich es hier nutzen?“ (Fristenvergleich); „Ich habe meinem Label alles übertragen, kann ich nach 50 Jahren heraus?“.

## K4 (Text, Kleines)

1. `darbietungGeschuetzt`: ein einziger Wert „Künstler oder Veranstalter“, obwohl § 97 Abs. 2 „österreichischer Staatsbürger“ je Rechtsinhaber meint.
2. `filmVerlaengerungsverguetung`: rechnet nur den Ausschluss der Vergütung, nicht die Erstreckung der §§ 38, 69 auf die Verlängerung (erster Halbsatz).
3. § 99c: RL 96/9 Art. 11 Abs. 1 schützt auch bei gewöhnlichem Aufenthalt in der Gemeinschaft; `offen` statt `ja` ist vorsichtig, aber nach der Richtlinie klar. 
4. Befund „Auftritte im Ausland … braucht ein Nicht-EWR-Angehöriger einen Staatsvertrag oder die Gegenseitigkeit“: Nach K1-3/K1-4 nicht uneingeschränkt.
5. `altLiedtextNutzbar`/`stueckFrei1953`: Eingaben ohne Werkart (Liedtext „zu einem Werke der Tonkunst“ steht nur im Namen); unschädlich.

## Wortvergleich (Kurzfassung)

| Funktion | Stelle | Ergebnis |
| --- | --- | --- |
| `staatsbuergerschaftGenuegt`, `einUrheberGenuegt` | § 94, RS0121119 | stimmt |
| `gegenseitigkeit` | § 96 Abs 1, § 101 Abs 3 | Wortlaut stimmt; K1-3 |
| `werkGeschuetzt` | §§ 95, 96, 99b | Wortlaut stimmt; K1-3 |
| `berneSchutz` | RBÜ 3, 5, 18 | K1-1, K1-2 |
| `endeNachVergleich` | § 96 Abs 2, RBÜ 7 | K1-5 |
| `darbietungGeschuetzt` | § 97 | stimmt mit Wortlaut; K1-3, K4-1 |
| `inlaendisch`, `lichtbildGeschuetzt`, `schalltraegerGeschuetzt` | §§ 98, 99 | stimmt; K1-3 |
| `sendeverguetungZugaenglich` | § 99 Abs 5 | K1-4 |
| `rundfunkGeschuetzt` | § 99a | stimmt |
| `herstellerErfasst`, `datenbank…`, `presse…` | §§ 99c, 99d | stimmt (K4-3) |
| `nachrichtenschutzZugang`, `titelschutzZugang` | § 100 | stimmt |
| `altwerkErfasst`, `alsInlandsErschienen`, `werknutzungImZweifel`, `neueBefugnisErfasst` | §§ 101 bis 103 | stimmt |
| `filmherstellerRecht` | § 104 | K2-1 |
| `altExemplarFrei`, `massstabBeschaffenheit`, `bearbeiterRechtBestehtNoch`, `altAufnahmeNutzungsrecht` | §§ 106, 108, 109/110, Art 4 (2003) | stimmt |
| `mechanischesRechtErfasst` | § 108 S 2, 3 | K1-6 |
| `neueFristGilt`, `darbietungsverfuegung`, `wiederaufgelebtStueckFrei`, `verbundeneNutzungVerlangbar`, `altesStueckVermietbar`, `stueckFrei1953`, `bleibtUngeschuetzt1953`, `neueBefugnis1953` | § 116, Art 2 | stimmt |
| `verlaengerungsverfuegung` | § 116 Abs 3 u. a. | K2-5 |

**In Ordnung:** § 116-Stichtage und Endtage (1. 11. 2011/2013, Jahresende), § 98 Abs 2, §§ 99a/99d, RS0130318 (Leitsatz stimmt), Beispielsätze rechnen, was sie sagen; `stellen.py --streng` (4 neue Module) 111/111 Absätze, 165/165 Sätze, 0 Fehler; `zitate.py --offline` und `hinweise.py` ohne Befund; Satznamen mit `urhg_`.

## Nicht geprüft

Bau, Mutation, `alle.sh`, `kernlogik.py`, vollständiger `stellen.py`-Lauf; `vorpruefung.py`; `stand/`-Datei nur auf reine Ergänzung (keine Löschzeilen); 4 Ob 413/81 und 4 Ob 50/15d nicht im Volltext (nur Rechtssätze), 4 Ob 173/19y nur die einschlägigen Stellen; VwGH/VfGH; Suche zu Übergangsartikeln unter den Änderungsgesetzen; Rom-Abkommen, TRIPS, WCT, WPPT (Wortlaut); Novellen 1953 und 1972 (Ziffern); weitere EuGH-Urteile über die zwei genannten hinaus.

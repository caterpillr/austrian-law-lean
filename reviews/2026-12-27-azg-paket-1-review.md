# Review AZG Paket 1 (§§ 1 bis 12d), `main...azg-1`

Inoffiziell, keine Rechtsauskunft. Bericht eines KI-Agenten der Maintainer.

Ergebnis: **nicht mergen.** K1: 7, K2: 14, K3: 7, K4: 7. Die Werkzeuge sind grün; die Fehler liegen zwischen Wortlaut und Modell.
Dateipfade relativ zu `AustrianLawLean/AZG/`, sofern nicht anders angegeben. Nichts gebaut; die Aussagen über Funktionswerte folgen aus dem Code und den mitbewiesenen Beispielen.

## K1: falsches Rechtsergebnis

### K1.1 Saisonbetrieb ohne ‚Jahreszeitenwechsel‘
`Ruhepausen11.lean:131` `saisonbetrieb`.
Text § 12 Abs 2b: „Saisonbetriebe im Sinne des Abs. 2a sind Betriebe, die aufgrund des Jahreszeitenwechsels 1. nur zu bestimmten Zeiten im Jahr offen haben … oder 2. …“
Die gemeinsame Voraussetzung beider Ziffern fehlt. `saisonbetrieb true 0 false = true` gilt auch für einen Betrieb, der aus anderem Grund nur zeitweise offen hat.
Vorschlag: Eingabe `wegenJahreszeitenwechsel`, mit `.und` vor beiden Ziffern; Grenzsatz dazu.

### K1.2 Verkürzung beim Schichtwechsel
`Ruhepausen11.lean:153` `schichtwechselVerkuerzung`.
Text § 12 Abs 2c: „… einmal im Schichtturnus bei Schichtwechsel auf eine Schichtlänge, jedoch auf nicht weniger als acht Stunden verkürzt werden.“
Verlangt wird `neueRuhe = schichtlaenge`. Folge: Bei 8-Stunden-Schichten sind 9 Stunden Ruhe (weniger verkürzt) „nein“ (mitbewiesen: `true 0 8 9 = false`). Bei Schichten unter 8 Stunden ist gar keine Verkürzung möglich, obwohl gerade dafür die Untergrenze 8 dasteht.
Vorschlag: zulässig, wenn `max schichtlaenge 8 ≤ neueRuhe` (und unter 11), Turnusbedingung wie bisher.

### K1.3 Kurzpausen doppelt gezählt
`Ruhepausen11.lean:112` `arbeitszeitMinuten anwesenheit ruhepausen kurzpausen = anwesenheit - ruhepausen + kurzpausen`.
Text § 11 Abs 6: „Kurzpausen im Sinne der Abs. 3 und 4 gelten als Arbeitszeit.“ § 2 Abs 1 Z 1: „die Zeit vom Beginn bis zum Ende der Arbeit ohne die Ruhepausen“.
Die Kurzpause liegt in der Anwesenheit. 510 Minuten, 30 Ruhepause, 10 Kurzpause sind 480 Minuten, nicht 490. Der Befund ‚Kurzpausen erhöhen die Arbeitszeit‘ ist falsch.
Vorschlag: `anwesenheit - ruhepausen`; Satz: die Kurzpause wird nicht abgezogen.

### K1.4 Geld für nicht ausgeglichene Ruhezeit ohne Ende des Arbeitsverhältnisses
`Ruhepausen11.lean:145` `ausgleichGeld`.
Text § 12 Abs 2a: „Ist dieser Ausgleich bis zum Ende des Arbeitsverhältnisses nicht erfolgt, so gebührt … eine geldwerte Zahlung …“
Die Voraussetzung ‚Arbeitsverhältnis beendet‘ fehlt: `ausgleichGeld false 4000 1000 = 5000` auch im laufenden Arbeitsverhältnis.
Vorschlag: Eingabe `beendet`; laufend ergibt nichts aus diesem Satz.

### K1.5 Wochenstunden bei Schichtarbeit ohne Kollektivvertrag
`Normalarbeitszeit4.lean:365` `schichtWochenHoechst` gibt ohne Kollektivvertrag 40.
Text § 4a Abs 1: „Die wöchentliche Normalarbeitszeit darf 1. innerhalb des Schichtturnusses oder 2. … im Durchschnitt 40 Stunden … nicht überschreiten.“
Ohne Kollektivvertrag gilt nur der Durchschnitt; einzelne Wochen dürfen über 40 liegen. Dasselbe Modul sagt das selbst: `schichtDurchschnittOk 40 [56,24] = true`.
Vorschlag: 56 mit Kollektivvertrag, sonst keine eigene Wochengrenze dieser Ziffer (`none` bzw. ‚nach Abs 1 nur Durchschnitt‘); Beispiel `= 40` streichen.

### K1.6 § 20 AZG fehlt: Ablehnungsrecht auch im Notfall
`Ueberstunden7.lean:169` `pflicht`, `DiagrammUeberstunden.lean:83` (Baum), `:95`, `Fragen/ArbeitszeitImAlltag.lean:22`, `site/befunde.md:99`, `site/ueberstunden-diagramm.md`.
Text § 20 Abs 1: „In außergewöhnlichen Fällen finden die Bestimmungen der §§ 3 bis 5a, 7 bis 9, 11, 12, … keine Anwendung auf vorübergehende und unaufschiebbare Arbeiten, die a) zur Abwendung einer unmittelbaren Gefahr … oder bei Notstand sofort vorgenommen werden müssen, oder b) …“
`pflicht` hat den Eingang `notstand`, gibt aber bei mehr als zehn Stunden und Ablehnung trotzdem „nein“. Der Baum fragt den Notfall erst nach der Zehn-Stunden-Frage und sagt bei einem 11-Stunden-Notfall „Nein. Sie dürfen die Überstunden ohne Grund ablehnen.“ Wer sich darauf verlässt, riskiert die Entlassung.
Vorschlag: § 20 als eigene Frage bzw. Eingabe vor § 7 Abs 6 und § 9 (mit den Voraussetzungen der lit a und b); im Text der Kästen und auf der Seite den Notfall nennen. § 20 aus Paket 2 vorziehen oder das Ergebnis im Notfall offen lassen.

### K1.7 § 12a Abs 7 wird nicht gerechnet
`Normalarbeitszeit4.lean:271` `.arbeitsbereitschaftAmt`.
Text § 12a Abs 7: „§ 5 Abs. 3 ist auf Nachtarbeitnehmer nicht anzuwenden.“
Das Modell gibt auch Nachtarbeitnehmern ⟨12, 60⟩. `Nachtarbeit12a.paragraf5Abs3Anwendbar` ist nirgends angeschlossen.
Vorschlag: Eingabe `nachtarbeitnehmer` im Konstruktor, bei `ja` bleibt `regel`, bei `offen` `none`.

## K2: unehrlicher Typ, Umkehrschluss, Widerspruch

### K2.1 Frage ‚60 Stunden‘: zu glattes Nein
`Fragen/ArbeitszeitImAlltag.lean:16-22`. „Nein.“ gilt nicht allgemein: Die Stunden bis 10 am Tag bzw. 50 in der Woche können geschuldet sein; bei Arbeitsbereitschaft (§ 5) können bis 60 Stunden Normalarbeitszeit sein, dann sind es keine Überstunden; im Notfall gilt § 20.
Vorschlag: „Nicht ohne Weiteres. Die Überstunden über zehn Stunden am Tag oder 50 in der Woche dürfen Sie ohne Grund ablehnen, außer in Notfällen. Bis dorthin kommt es auf Ihren Vertrag und Ihre Gründe an.“

### K2.2 Befunde-Seite: ‚Ohne Grund erst über zehn Stunden‘
`site/befunde.md:99`. „Ohne Grund darf man erst ablehnen, wenn …“ ist falsch: Ohne Pflicht aus Vertrag, Kollektivvertrag oder Betriebsvereinbarung braucht man unter zehn Stunden keinen Grund (RS0051419, im Modul selbst `azg_ohne_vertrag_keine_pflicht`). Auch ‚Darunter zählen Vertrag und persönliche Gründe‘ ist für Laien unverständlich.
Vorschlag: „Über zehn Stunden am Tag oder 50 in der Woche dürfen Sie Überstunden immer ohne Grund ablehnen, außer in Notfällen. Darunter kommt es darauf an, ob Sie zu Überstunden verpflichtet sind und ob wichtige persönliche Gründe dagegen sprechen.“

### K2.3 Baum: wessen Stunden, welche Stunden
`DiagrammUeberstunden.lean:78-99`.
a) Ablehnen kann man nach § 7 Abs 6 die Überstunden, „durch“ die zehn bzw. 50 Stunden überschritten werden. `Arbeitszeit.wahlrechtsStunden` zählt bei denselben Worten des § 10 Abs 4 nur die Stunden darüber; Baum und `pflicht` sagen dagegen „Nein“ zur ganzen Überstundenarbeit (8 Stunden geleistet, 3 verlangt: wer alle drei ablehnt, kann eine geschuldete Leistung verweigern). Vorschlag: „Die Stunden über zehn bzw. 50 dürfen Sie ohne Grund ablehnen. Für die Stunden davor …“, oder die Frage offen lassen und als Lesart nennen.
b) Der Baum fragt nie, ob die längere Zeit überhaupt Überstunde ist (verlängerte Normalarbeitszeit, § 6 Abs 1). Bei 12 Stunden Normalarbeitszeit nach § 5 ist „Nein“ falscher Alarm in die gefährliche Richtung.
c) `.nurAusnahmen` (über 12 bzw. 60) verschweigt das Ablehnungsrecht, obwohl es dort erst recht besteht, soweit die Stunden ausnahmsweise erlaubt sind.

### K2.4 Baum: ‚Wer deshalb kündigt‘
`DiagrammUeberstunden.lean:95`, `site/dot/ueberstunden.*`. „Wer deshalb kündigt: binnen zwei Wochen klagen.“ heißt: Wer selbst kündigt, soll klagen. Gemeint ist: „Werden Sie deshalb gekündigt: binnen zwei Wochen klagen.“

### K2.5 Baum: ‚In der Regel ja‘ ohne Teilzeit, Schwangere
`DiagrammUeberstunden.lean:76,98`. Das Bild führt Teilzeitbeschäftigte (§ 19d Abs 3, nirgends modelliert) und Schwangere (Überstundenverbot nach MSchG) zu „In der Regel ja“. Die Einschränkung steht nur im Seitentext, nicht im Bild. Vorschlag: in den ersten Kasten ‚Nicht für Teilzeit, Schwangere, Stillende und unter 18‘.

### K2.6 Ruhezeit Gastgewerbe: ‚nein‘ trotz Kollektivvertrag
`Ruhepausen11.lean:123,209`. Außerhalb des Abs 2a verlangt die Funktion 660 Minuten; § 12 Abs 2 erlaubt mit Kollektivvertrag bis 8 Stunden. `azg_ruhezeit_elf_grenze` (‚reichen 659 Minuten nicht‘) und der Befund ‚sonst elf‘ gelten nur ohne Kollektivvertrag; `Ruhezeiten.taeglicheRuhezeit` antwortet anders. Vorschlag: dorthin verweisen und deren Eingaben durchreichen.

### K2.7 § 12 Abs 2a ohne Stichtag
`Ruhepausen11.lean:123`. Kopf: „gilt in dieser Fassung ab 1. September 2018“, keine Funktion hat ein Datum. Die Vorfassung verlangte einen Kollektivvertrag, Vollzeit und einen Saisonbetrieb (gelesen, Fassung 1. August 2018). Für 2017 ist `ruhezeitGastOk true true 180 480 = true` falsch. Vorschlag: Stichtag, davor `offen`.

### K2.8 ‚Vorher antwortet dieses Modul nicht‘ stimmt nicht
`Ueberstunden7.lean:13`. Ein Datum haben nur `ablehnung`, `pflicht`, `nachParagraf7`. `tagHoechst`, `tagUeberZwoelfMoeglich`, `wocheUeberSechzigMoeglich`, `ueberZwoelf`, `bewilligungMoeglich`, `anfechtungRechtzeitig` antworten für jede Zeit (`anfechtungRechtzeitig` mit Zugang 2017 gibt `ja`, obwohl es das Recht nicht gab). Ebenso `Geltungsbereich1.zusammenVerstoesse` (`:352`): 11 Stunden im Jahr 2017 ergeben keinen Verstoß, damals galten 10 und 50 (§ 9 Fassung 1. August 2018). Auch `gleitzeit`-fremde Funktionen in `Normalarbeitszeit4` (§ 4 Abs 7 ist seit 2018 geändert; § 4 und § 4a seit 2008, § 34 Abs 21) haben keinen Stichtag.

### K2.9 48-Stunden-Schnitt trotz Arbeitsbereitschaft
`Ueberstunden7.lean:221` `nachParagraf7` mit `bereitschaft = true` verlangt den 17-Wochen-Schnitt. § 9 Abs 5 Z 1: „Abs. 4 ist nicht anzuwenden bei … Arbeitsbereitschaft (§§ 5 und 7 Abs. 3)“; das Modul hat selbst `schnitt48Gilt .arbeitsbereitschaft = false`. Ob § 7 Abs 1 Satz 1 den Schnitt für diese Fälle eigenständig verlangt, ist zumindest offen. Vorschlag: bei Bereitschaft und Schnitt über 48 `offen` mit Spannung; Grenztest.

### K2.10 Z 6 neben Z 1
`Geltungsbereich1.lean:234`. Z 6: „…, soweit sie nicht unter Z. 1 fallen“. Docstring: das ordne nur den Vorrang. Der Code setzt keinen Vorrang um: Mit `[.z1 .gebietskoerperschaft false true, .z6 .ja .ja]` (Lehrkraft, Vertrag mit Gemeinde, Kollektivvertrag) gilt das AZG „nein“, obwohl Z 6 für Fälle der Z 1 nicht greift. Vorschlag: liegt Z 1 vor, Z 6 nicht anwenden, oder `offen`.

### K2.11 Einarbeiten: Zweck fehlt
`Normalarbeitszeit4.lean:250`. § 4 Abs 3: „Fällt in Verbindung mit Feiertagen die Arbeitszeit an Werktagen aus, um den Arbeitnehmern eine längere zusammenhängende Freizeit zu ermöglichen, …“. Nur `feiertagsausfall` ist Eingabe; zehn Stunden folgen aus einer nur notwendigen Bedingung.

### K2.12 Regelungsebene im Handel
`Normalarbeitszeit4.lean:287`. `ebenen (.handel ..)` nennt Kollektivvertrag und Betriebsvereinbarung. § 4 Abs 4 Satz 1 erlaubt vier Wochen bis 44 Stunden unmittelbar (so auch `hoechstNormal`); nur die Verlängerung des Zeitraums braucht den Kollektivvertrag. Ebenso fraglich `.gesetz` für § 4 Abs 2 Satz 1 (der Satz sagt nicht, wer kürzen darf).

### K2.13 Umkehrschluss Zeitguthaben
`Normalarbeitszeit4.lean:346` `guthabenIstUeberstunde = guthaben - uebertragbar`. § 6 Abs 1a sagt nur, was keine Überstunde ist („gelten nicht als Überstunden“). Dass der Rest Überstunden sind, steht dort nicht. Vorschlag: nur die übertragbaren Stunden als ‚keine Überstunde‘ ausgeben, oder die Annahme mit Beleg nennen.

### K2.14 ‚Keine zusätzliche Ruhe‘ bei unzulässiger Überschreitung
`Nachtarbeit12a.lean:142` `zusatzRuheMinuten5 tage false = 0`. § 12a Abs 5 regelt die Ruhe „In diesen Fällen“ (zugelassene Überschreitung). Zum unzulässigen Überschreiten sagt er nichts; 0 behauptet, es gebühre nichts. Vorschlag: `none`.

## K3: fehlende Prüfung

1. `Nachtarbeit12a.lean:129,137,142`: § 12a Abs 4 gilt nur für Nachtarbeitnehmer, Abs 5 nur für Nachtschwerarbeiter; beides ist keine Eingabe.
2. `Normalarbeitszeit4.lean:211`: § 4 Abs 6 „Für Arbeitnehmer, die nicht unter Abs. 4 fallen“ fehlt. § 4 Abs 1 (10 Stunden durch Kollektivvertrag) bei Handel und Durchrechnung nur über `mitWeiterer`, das niemand aufruft; die Tabelle zeigt 9.
3. Unmögliche Eingaben werden entschieden: `ausgleichRechtzeitig2a` mit Ausgleich vor der Verkürzung `ja` (anders als `Ruhezeiten.ausgleichRechtzeitig`); `nachParagraf7` mit `tagesStunden > wochenStunden` oder mehr Überstunden als Wochenstunden; `handel` mit Zeitraum unter vier Wochen.
4. `@key` ohne eigene Rechnung: `benachteiligungVerboten` (p7/abs6/satz2), `zweiterArzt` (p4a/abs4/z2/satz2), `Arbeitszeit.abgeltung` (p10/abs4/satz1, die Schwelle 10/50 ist Eingabe); halb: `zeitausgleichMinuten` (p10/abs1/z2/satz2, ‚gesondert auszuzahlen‘ fehlt), `guthabenIstUeberstunde` (p4/abs7, ‚mehrmalige Übertragung‘ und Zeitschulden).
5. Übergangsrecht: § 32c Abs 10 („Bestehende Gleitzeitvereinbarungen bleiben aufrecht. Regelungen in Kollektivverträgen und Betriebsvereinbarungen, die … günstigere Bestimmungen vorsehen, werden … nicht berührt.“) ist nirgends genannt, betrifft aber § 4b Abs 4, § 7 und § 10.
6. `Arbeitszeit.normalarbeitszeitZulaessig` (jetzt mit `@key p3/abs1`) sagt für 44 oder 50 Wochenstunden `false`, `Normalarbeitszeit4.hoechstNormal` erlaubt sie. Der Berichtssatz ‚Widersprüche keiner‘ stimmt nicht (auch K1.7, K2.3 a, K2.6).
7. Fehlende Grenztests: `schnittUeberAcht`/Zusatzruhe für Nichtnachtarbeitnehmer, Bereitschaft mit Schnitt über 48, Z 1 zusammen mit Z 6, Notfall mit mehr als zehn Stunden.

## K4: Text

1. `Arbeitszeit.lean:92-93`: Begründungen zu § 3 Abs 2 vertauscht. Satz 2 ist das Stundenentgelt, Satz 3 sind Akkord-, Stück- und Gedinglöhne; ‚Prämien‘ kommen nicht vor.
2. `Geltungsbereich1.lean:67`: RS0051284 ohne den zweiten Satz zitiert („Die Weisungen dürfen aber nicht so weit gehen, …“), der die Aussage begrenzt. ‚zur alten Z 8‘: die Entscheidungskette reicht bis 2024.
3. `site/befunde.md:98`: Bei den 48 Nächten fehlt ‚sofern der Kollektivvertrag nichts anderes vorsieht‘; im letzten Satz ‚regelmäßig oder in 30 Nächten‘ ergänzen.
4. `Geltungsbereich1.lean:105`: „Dann gilt das Kinder- und Jugendlichen-Beschäftigungsgesetz“ ist nicht bewiesen und nicht allgemein richtig (eigener Geltungsbereich des KJBG).
5. `Fragen/ArbeitszeitImAlltag.lean:54`: Der Anspruch setzt ein Verlangen voraus und geht auf einen geeigneten Tagesarbeitsplatz; beides ergänzen.
6. `Fragen/ArbeitszeitImAlltag.lean:33`: Antwort setzt zwei Arbeitsverhältnisse voraus (nicht freier Dienstvertrag); in die Frage schreiben.
7. `site/altersgrenzen.md`: 50. Lebensjahr (§ 12b Abs 1) noch nicht eingetragen (im Bericht vermerkt).

## Antworten auf die Einzelfragen (soweit kein Befund)

- `stand/`: nur Zusätze; jede in den AZG-Modulen zitierte NOR steht in `stand/`.
- § 1 zwischen 2005 und 31. August 2018: Z 7 aufgehoben (`nein`), Z 8 alt über `z8Alt`; am Wortlaut der Fassung 1. August 2018 richtig. Z 2 verwies damals auf das LAG 1984 (Ergebnis gleich).
- § 1 Abs 2 Z 7, Z 8 (‚und‘/‚oder‘), § 1a, § 2 Abs 1: stimmen. Lesart zur Entscheidungsbefugnis ist offengelegt.
- Ohne Betriebsrat schriftliche Vereinbarung: § 4 Abs 8 und § 4b Abs 2; so modelliert. Gleitzeit zwölf Stunden: beide Bedingungen, richtig.
- § 9 Abs 2, 3, 5: Listen stimmen Fall für Fall. § 7 Abs 1 (20, 12, 48/17), Abs 3 (13/60), § 8 stimmen.
- § 7 Abs 6 Frist: Freitag 2. Jänner 2026 → Freitag 16.; Samstag 3. → Montag 19.; richtig. Beginn als Lesart gekennzeichnet.
- § 12a: 3 bis 7 Uhr ergibt 120 bzw. 180 Minuten; Zusatzruhe [600, 600, 360] ergibt 80 Minuten; Frist Tag 700: 728 `ja`, 735 `nein`; richtig.
- Zweite Modelle LAG, KJBG, MSchG, UrlG: kein weiterer Widerspruch gefunden (nur überflogen).
- `@nicht-modelliert`: außer K4.1 tragen die Gründe; keine rechenbare Regel mit Folge für Einzelne darunter.

## Wortvergleich

| Funktion | Stelle | Ergebnis |
|---|---|---|
| `nah`, `arbeitszeitFrei`, `azgGilt`, `paragraf19Bleibt` | § 1 | stimmt |
| `trifftZu` | § 1 Abs 2 | Z 6 neben Z 1: K2.10 |
| `bvErsetztKv`, `kvOderBv` | § 1a | stimmt |
| `tagesarbeitszeit`, `wochenarbeitszeit`, `gesamtWoche` | § 2 | stimmt |
| `zusammenVerstoesse` | § 2 Abs 2 | Stichtag: K2.8 |
| `einarbeitenTag`, `durchrechnungWoche` | § 4 Abs 3, 6, 9 | stimmt |
| `hoechstNormal` | §§ 4 bis 5a | K1.7, K2.11, K3.2; sonst stimmt |
| `ebenen` | §§ 4 bis 5a | K2.12 |
| `zeitausgleichTeilungOk` | § 4 Abs 5 | stimmt |
| `guthabenIstUeberstunde` | § 6 Abs 1a | K2.13 |
| `schichtTag`, `zweiterArzt`, `schichtDurchschnittOk` | § 4a | stimmt |
| `schichtWochenHoechst` | § 4a Abs 4 | K1.5 |
| `gleitzeit*` | § 4b | stimmt |
| `heranziehungZulaessig`, `ablehnung` | §§ 6 Abs 2, 7 Abs 6 | stimmt |
| `pflicht` | § 7 Abs 6 | K1.6 |
| `anfechtung*` | § 7 Abs 6 | stimmt (Stichtag K2.8) |
| `tagHoechst`, `wochenUeberstundenOk`, `bewilligungMoeglich`, § 8, § 9, § 10 | §§ 7 bis 10 | stimmt |
| `nachParagraf7` | § 7 | K2.9 |
| `kurzpausen`, `nachtschwerPauseOk` | § 11 Abs 3, 4 | stimmt |
| `arbeitszeitMinuten` | § 11 Abs 6 | K1.3 |
| `ruhezeitGastOk` | § 12 Abs 2a | K2.6, K2.7 |
| `saisonbetrieb` | § 12 Abs 2b | K1.1 |
| `ausgleichGeld` | § 12 Abs 2a Satz 4 | K1.4 |
| `schichtwechselVerkuerzung` | § 12 Abs 2c | K1.2 |
| `ausgleichRechtzeitig2a`, `schichtAusgleich`, `mindestRuheNach5a`, `ausnahmeVonWochenruhe` | § 12 | stimmt (K3.3) |
| `nachtarbeit*`, `dreiStundenNacht`, `zusatzRuhe*4`, `zusatzRuheRechtzeitig`, § 12b, `versetzung`, `informationspflicht` | §§ 12a bis 12d | stimmt (K3.1) |
| `zusatzRuheMinuten5` | § 12a Abs 5 | K2.14 |

## Zitate, Rechtsprechung, Werkzeuge

- Alle zitierten OGH-Rechtssätze und die vier VwGH-Zitate nachgelesen: Wortlaut und Gericht stimmen; Einordnung bis auf K4.2 in Ordnung.
- Eigene Suche (13 Abfragen): OLG Innsbruck 15 Ra 28/25t (2025) wendet die neue Z 8 an und fehlt im Kopf (er durchsuchte nur Rechtssätze); ein Ergebnis hängt daran nicht. Justiz-Volltext zu ‚Arbeitszeitgesetz Nachtarbeitnehmer‘: 9ObA3/08v (nicht gelesen). Zum Ablehnungsrecht nach § 7 Abs 6 und zur Gleitzeit ohne wirksame Vereinbarung nichts gefunden. VfGH mit Langform: 5 ältere Treffer, keiner zu diesem Paket ersichtlich (nur Trefferliste).
- `zitate.py` (mit Netz) OK; `stellen.py` 181 Stellen ohne Lücke, `--streng` 0 Fehler; `check_sources.sh --ohne-tests`, `kernlogik.py`, `doppelte-saetze.py` ohne Befund zum Paket.

## Nicht geprüft

Bau, Gate, Mutation, Axiome; `site/build.py` nicht ausgeführt (Diff nur Zusätze); Bild `site/dot/ueberstunden.svg` nicht gerendert; 9ObA51/26d, 9ObA31/20d, 9ObA159/95 nicht gelesen; VwGH zu §§ 7, 9, 11 nicht gelesen; EuGH (kein Ergebnis dieses Pakets hängt erkennbar daran); Materialien zu BGBl I 53/2018 nicht gelesen (für K2.3 a wären sie einschlägig).

## Erledigung

Stand 27. Dezember 2026. Alle 35 Befunde wurden am Normtext geprüft; keiner war unbegründet.

| Befund | Erledigung |
|---|---|
| K1.1 | `saisonbetrieb` verlangt den Jahreszeitenwechsel vor beiden Ziffern; Grenzsatz. |
| K1.2 | Verkürzung zulässig ab `max schichtlaenge 8` Stunden; unter acht nie. |
| K1.3 | Kurzpausen werden nicht abgezogen und nicht addiert. |
| K1.4 | `ausgleichGeld` fragt, ob das Arbeitsverhältnis beendet ist; laufend `none`. |
| K1.5 | Ohne Kollektivvertrag keine eigene Wochengrenze (`none`), mit ihm 56. |
| K1.6 | § 20 Abs 1 lit a und b als Eingabe vor § 7 Abs 6 und § 9 (Modul, Baum, Seiten, Frage, Befunde-Seite). Die Anzeige und der Rest des § 20 bleiben Paket 3. |
| K1.7 | Arbeitsbereitschaft im Amt fragt nach Nachtarbeitnehmern (§ 12a Abs 7). |
| K2.1 | Antwort ‚Nicht unbedingt‘ mit Notfall und den Stunden bis zur Schwelle. |
| K2.2 | Vorschlag übernommen. |
| K2.3 | a) Ohne Grund ablehnbar sind die Stunden über der Schwelle (`ohneGrundAblehnbareStunden`), gestützt auf die Begründung zu AA-34; die weitere Lesart steht als Wortlautfrage. b) Der Baum fragt zuerst, ob es Überstunden sind. c) Das Kästchen über zwölf bzw. 60 nennt das Ablehnungsrecht. |
| K2.4 | ‚Werden Sie deshalb gekündigt‘. |
| K2.5 | Die Ausnahmen stehen im ersten Kasten. |
| K2.6 | `ruhezeitGastOk` verwendet `Ruhezeiten.taeglicheRuhezeit`. |
| K2.7 | Stichtag 1. September 2018, davor `offen`. |
| K2.8 | Stichtage 2008 bzw. 2018 an den Entscheidungsfunktionen, Dateiköpfe berichtigt; reine Hilfsrechnungen sind als undatiert genannt. |
| K2.9 | Bei Arbeitsbereitschaft mit Schnitt über 48 `offen`, mit Spannung. |
| K2.10 | Z 6 wird nicht angewendet, wenn Z 1 greift. |
| K2.11 | Zweck ‚längere zusammenhängende Freizeit‘ ist Eingabe. |
| K2.12 | Regelungsebenen für Handel und Freizeitverteilung berichtigt. |
| K2.13 | Es wird nur ausgegeben, was keine Überstunde ist. |
| K2.14 | Bei unzulässiger Überschreitung `none`. |
| K3.1 | Nachtarbeitnehmer und Nachtschwerarbeiter sind Eingaben. |
| K3.2 | ‚Nicht unter Abs 4‘ ist Eingabe; zehn Stunden durch Kollektivvertrag bei Handel und Durchrechnung. |
| K3.3 | Unmögliche Eingaben werden nicht mehr mit `ja` beantwortet. |
| K3.4 | `zweiterArzt` und `benachteiligungVerboten` rechnen; neu `zeitausgleich`; `@key` des § 10 Abs 4 an die rechnende Funktion. |
| K3.5 | § 32c Abs 10 genannt und in `gleitzeitTag` als Eingabe. |
| K3.6 | Umbenannt in `normalarbeitszeitImGrundfall`; Berichtssatz berichtigt. |
| K3.7 | Grenztests ergänzt. |
| K4.1 | Begründungen berichtigt. |
| K4.2 | Zweiter Satz des Rechtssatzes und Reichweite der Kette ergänzt. |
| K4.3 | Ergänzt. |
| K4.4 | Die Aussage zum KJBG ist gestrichen. |
| K4.5 | Verlangen und geeigneter Arbeitsplatz genannt. |
| K4.6 | Zwei Arbeitsverhältnisse stehen in der Frage. |
| K4.7 | Zeile auf `site/altersgrenzen.md`. |

Aus der Durchsicht nachgetragen: OLG Innsbruck 15 Ra 28/25t und OGH 9ObA3/08v.

Offen:
* § 7 Abs 6: nur die Stunden über der Schwelle oder die ganze verlangte Überstundenarbeit (Wortlautfrage).
* § 20 außer der Ausnahme nach Abs 1 (Paket 3).
* Fassungen vor den Stichtagen werden nicht nachgerechnet.

## Gate

Volles Gate am 27. Dezember 2026 auf `3ad7d019f`: alle Spalten 0, auch die Negativkontrollen (gelaufen und grün).

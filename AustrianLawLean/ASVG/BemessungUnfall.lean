import AustrianLawLean.ASVG.Versehrtenrente
import AustrianLawLean.ASVG.Beitragsgrundlage
import AustrianLawLean.Grundlagen.Wertung

/-!
# Bemessungsgrundlage der Unfallversicherung (§§ 178 bis 182 ASVG) und Versehrtenrente der Höhe nach

Fassung: RIS, geltende Fassung am 6. Dezember 2026, CC BY 4.0. Allgemeines Sozialversicherungsgesetz
(ASVG, Gesetzesnummer 10008147) § 178 (`NOR40190891`), § 179 (`NOR40034247`), § 180 (`NOR12093667`),
§ 181 (`NOR40188790`), § 181b (`NOR40188791`), § 182 (`NOR12093671`), § 205 (`NOR12093698`), § 108
(`NOR40248131`), § 108f (`NOR40190813`), § 814 (`NOR40275023`). Kundmachung BGBl. II Nr. 263/2025
Art. 1 § 1 (`NOR40272988`) und Art. 1 § 2 (`NOR40272989`), im Bundesgesetzblatt-PDF vollständig
gelesen. Verordnungen BGBl. II Nr. 226/2025 (Anpassungsfaktor 2026) und BGBl. II Nr. 308/2026
(Anpassungsfaktor 2027), beide im Bundesgesetzblatt-PDF gelesen (eine Dokumentnummer nennt das RIS
für sie nicht).

Zitate:
* **§ 178 Abs 1 ASVG:** „Bei der Ermittlung der Bemessungsgrundlage nach den §§ 179 bis 182 sind alle
  Dienstverhältnisse, Erwerbstätigkeiten und sonstigen Tätigkeiten, sofern sie in die Unfallversicherung
  nach diesem Bundesgesetz oder nach dem Bauern-Sozialversicherungsgesetz einbezogen sind, zu
  berücksichtigen, auch wenn sie nebeneinander ausgeübt werden.“
* **§ 178 Abs 2 ASVG:** „Die Bemessungsgrundlage beträgt jährlich höchstens das 360fache der im
  letzten Kalenderjahr vor dem Eintritt des Versicherungsfalles geltenden täglichen
  Höchstbeitragsgrundlage in der Unfallversicherung (§ 45 Abs. 1) zuzüglich allfälliger nach § 179 zu
  berücksichtigender Sonderzahlungen bis zum 60fachen dieser täglichen Höchstbeitragsgrundlage
  (§ 54 Abs. 1).“
* **§ 179 Abs 1 ASVG:** „In der Unfallversicherung ist Bemessungsgrundlage, soweit sie nicht nach
  § 181 zu ermitteln ist, die Summe der allgemeinen Beitragsgrundlagen im letzten Kalenderjahr vor dem
  Eintritt des Versicherungsfalles. Dieser Summe sind die im letzten Kalenderjahr vor dem Eintritt des
  Versicherungsfalles angefallenen Sonderzahlungen hinzuzurechnen, soweit von diesen Sonderbeiträge
  fällig geworden sind.“
* **§ 179 Abs 2 ASVG:** „Hat die Versicherung im letzten Kalenderjahr vor dem Eintritt des
  Versicherungsfalles mindestens sechs Wochen gedauert, so ist Bemessungsgrundlage jener Betrag, der
  sich bei Anwendung des Abs. 1 ergeben würde, wenn die Versicherung während des gesamten letzten
  Kalenderjahres vor dem Eintritt des Versicherungsfalles bestanden hätte.“
* **§ 179 Abs 3 ASVG:** „Kann Abs. 2 nicht angewendet werden, aber hat die Versicherung vor dem
  Eintritt des Versicherungsfalles insgesamt mindestens sechs Wochen gedauert, so ist
  Bemessungsgrundlage jener Betrag, der sich ergeben würde, wenn die Versicherung während des gesamten
  Kalenderjahres des Eintrittes des Versicherungsfalles bestanden hätte.“
* **§ 179 Abs 4 und 5 ASVG:** „Hat die Versicherung vor dem Eintritt des Versicherungsfalles insgesamt
  kürzer als sechs Wochen gedauert, so ist die Bemessungsgrundlage auf Grund jener Beitragsgrundlagen
  zu errechnen, die für Versicherte derselben Art mit ähnlicher Ausbildung in derselben Gegend
  zutreffen.“ „Die nach den Abs. 1 bis 4 ermittelte Bemessungsgrundlage ist mit dem Anpassungsfaktor
  des Kalenderjahres des Eintrittes des Versicherungsfalles zu vervielfachen.“
* **§ 180 Abs 1 und 2 ASVG** (Auszug): „Befand sich der Versicherte zur Zeit des Eintrittes des
  Versicherungsfalles noch in einer Berufs- oder Schulausbildung, so wird von dem Zeitpunkt ab, in dem
  die begonnene Ausbildung voraussichtlich abgeschlossen gewesen wäre, die Bemessungsgrundlage
  jeweils nach der Beitragsgrundlage errechnet, die für Personen gleicher Ausbildung durch
  Kollektivvertrag festgesetzt ist oder sonst von ihnen in der Regel erreicht wird;“ „Die Bestimmung
  des Abs. 1 ist entsprechend für Versicherte anzuwenden, die zur Zeit des Eintrittes des
  Versicherungsfalles noch nicht 30 Jahre alt waren, sofern die Errechnung der Bemessungsgrundlage auf
  diese Art für den Versicherten günstiger ist.“
* **§ 181 Abs 1 und 2 ASVG** (Auszug): „Für die gemäß § 8 Abs. 1 Z 3 lit. a Teilversicherten, die
  selbständig erwerbstätig sind, gilt als Bemessungsgrundlage ein Betrag von 15 198,91 € (Anm. 1) im
  Kalenderjahr. An die Stelle dieses Betrages tritt ab 1. Jänner eines jeden Jahres der unter
  Bedachtnahme auf § 108 Abs. 6 mit dem jeweiligen Anpassungsfaktor (§ 108f) vervielfachte Betrag.“
  „Für die gemäß § 3 des Bauern-Sozialversicherungsgesetzes und § 8 Abs. 1 Z 3 lit. d Teilversicherten
  gilt als Bemessungsgrundlage 1. zur Bemessung der Versehrtenrenten an Schwerversehrte (§ 205
  Abs. 4) und der Witwen(Witwer)renten ein Betrag von 9 550,66 € (Anm. 2) im Kalenderjahr, 2. in allen
  übrigen Fällen ein Betrag von 4 774,97 € (Anm. 3) im Kalenderjahr.“
* **§ 181 Abs 5 ASVG:** „Kommen für Versicherte mehrere der in Abs. 1 bis 4 genannten
  Bemessungsgrundlagen in Betracht, so sind sie unbeschadet der Bestimmungen des § 178
  zusammenzurechnen.“
* **§ 181b ASVG:** „Für die nach § 8 Abs. 1 Z 3 lit. h, i und l in der Unfallversicherung
  Teilversicherten gilt als Bemessungsgrundlage für Barleistungen, a) die nach Vollendung des 15., aber
  vor Vollendung des 18. Lebensjahres gebühren, ein Betrag von 7 598,87 € (Anm. 1) ; b) die nach
  Vollendung des 18., aber vor Vollendung des 24. Lebensjahres gebühren, ein Betrag von 10 132,80 €
  (Anm. 2) ; c) die nach Vollendung des 24. Lebensjahres gebühren, ein Betrag von 15 198,91 €
  (Anm. 3) . An die Stelle dieser Beträge treten ab 1. Jänner eines jeden Jahres die unter
  Bedachtnahme auf § 108 Abs. 6 mit dem jeweiligen Anpassungsfaktor (§ 108f) vervielfachten Beträge.
  Die Bemessungsgrundlage nach § 180 hat für die nach § 8 Abs. 1 Z 3 lit. h, i und l in der
  Unfallversicherung Teilversicherten außer Betracht zu bleiben.“
* **§ 182 Satz 1 ASVG:** „Kann die Bemessungsgrundlage nach den §§ 179 bis 181b nicht errechnet werden
  oder würde ihre Errechnung nach diesen Bestimmungen eine Unbilligkeit bedeuten, so ist sie nach
  billigem Ermessen festzustellen.“
* **§ 108 Abs 6 ASVG:** „Zur Vervielfachung mit der Aufwertungszahl oder mit dem Anpassungsfaktor ist
  der am 31. Dezember des vorangegangenen Jahres geltende feste Betrag heranzuziehen; wird jedoch der
  feste Betrag mit 1. Jänner eines Jahres in Geltung gesetzt, so ist dieser Betrag zur Vervielfachung
  heranzuziehen. Der vervielfachte Betrag ist auf Cent zu runden.“
* **§ 108 Abs 3 ASVG** (Anmerkung 2): „gemäß BGBl. II Nr. 417/2024 für 2025: 215,00 € gemäß
  BGBl. II Nr. 263/2025 für 2026: 231,00 €“
* **§ 205 Abs 2 ASVG:** „Die Rente beträgt jährlich, solange der Versehrte infolge des Arbeitsunfalles
  oder der Berufskrankheit 1. völlig erwerbsunfähig ist, 66⅔ v. H. der Bemessungsgrundlage
  (Vollrente); 2. teilweise erwerbsunfähig ist, den Teil der Vollrente, der dem Grade der Minderung
  der Erwerbsfähigkeit entspricht (Teilrente).“
* **Kundmachung BGBl. II Nr. 263/2025, Art. 1 § 2 Z 35 bis 41:** „im § 181 Abs. 1 statt 26 144,25 €
  mit 26 850,14 €,“ „im § 181 Abs. 2 Z 1 statt 16 609,20 € mit 17 057,65 €,“ „im § 181 Abs. 2 Z 2
  statt 8 303,97 € mit 8 528,18 €,“ „im § 181 Abs. 6 statt 8 303,97 € mit 8 528,18 €,“ „im § 181b
  lit. a statt 13 071,11 € mit 13 424,03 €,“ „im § 181b lit. b statt 17 429,83 € mit 17 900,44 €,“
  „im § 181b lit. c statt 26 144,25 € mit 26 850,14 €,“
* **Verordnung BGBl. II Nr. 226/2025:** „wird der Anpassungsfaktor für das Jahr 2026 mit 1,027
  festgesetzt.“ **Verordnung BGBl. II Nr. 308/2026:** „wird der Anpassungsfaktor für das Jahr 2027 mit
  1,034 festgesetzt.“
* **§ 814 Abs 1 ASVG** (Pensionsanpassung 2026): „Abweichend von § 108h Abs. 1 erster Satz sowie Abs. 2
  und 2a ist die Pensionserhöhung für das bzw. im Kalenderjahr 2026 nicht mit dem Anpassungsfaktor,
  sondern wie folgt vorzunehmen:“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Beträge 2026 (Kundmachung, nicht hochgerechnet)

Die Beträge stehen in der Kundmachung BGBl. II Nr. 263/2025 und in den Anmerkungen zu §§ 181 und 181b.
Der Anpassungsfaktor 2026 beträgt 1,027 (BGBl. II Nr. 226/2025). Er gilt unverändert für die festen
Beträge der Unfallversicherung: Die Sonderregel der Pensionserhöhung 2026 (§ 814 ASVG: 2,7 Prozent
bis 2 500 Euro, darüber 67,50 Euro) betrifft nur die Pensionserhöhung, nicht diese Beträge. Die
Beträge 2026 sind die Beträge 2025 mal 1,027, auf Cent gerundet (kaufmännisch; `festbetraege_2026_aus_2025`
rechnet es für alle sieben Beträge nach; die Rundung nennt § 108 Abs 6 nur als „auf Cent zu runden“).
Die Beträge 2027 stehen in BGBl. II Nr. 386/2026 (23. Dezember 2026), Art. 1 § 2 Z 36 bis 42 (gelesen am 30. Dezember 2026); sie ergeben
sich aus den Beträgen 2026 mal 1,034 (Anpassungsfaktor 2027, BGBl. II Nr. 308/2026; `festbetraege_2027_aus_2026`).

## Rechtsprechung

Abgefragt am 6. Dezember 2026: OGH (Justiz) zu ASVG § 179 (10 Treffer), § 178 (2), § 181b (3), § 205
(11, nur die Liste gesehen); VwGH zu § 179 (0 Treffer). Die Rechtssätze wurden im RIS im Wortlaut
gelesen, die Entscheidung 10ObS156/98h im Volltext.
* **Materialien:** ErläutRV 1183 BlgNR 21. GP (Parlament, im Volltext gelesen), Zu den Z 27 bis 30 und 83 (§§
  178 Abs 2, 179): Bemessungsgrundlage sei die Summe der Beitragsgrundlagen im letzten Kalenderjahr vor dem
  Versicherungsfall; „Durch die Vorverlegung des nun primär geltenden Bemessungsgrundlagenzeitraumes auf das
  letzte Kalenderjahr vor dem Eintritt des Versicherungsfalles muss auch die Höchstbemessungsgrundlage in
  systemkonformer Weise auf diesen Zeitraum bezogen sein.“ Das stützt die Höchstbeitragsgrundlage des letzten
  Kalenderjahres als Grenze (`hbgTag2025` für 2026). Zur Reihenfolge von Anpassung und Kappung sagen die
  Materialien nichts; sie bleibt eine Lesart (`kappung_reihenfolge`).
* **OGH RS0084400** (10ObS28/92 u. a.): »Für die Geldleistungen der Unfallversicherung nach dem ASVG
  ist der Bemessungszeitraum immer ein volles Jahr.« Das ist das Rechenziel der Abs 2 und 3
  (`hochrechnen`).
* **OGH RS0084423** (10ObS28/92, 10ObS131/02s): Abs 2 und 3 sind »eine notwendige Rechenregel, die -
  weil die Unfallversicherung (nach dem ASVG) nur eine Jahresbemessungsgrundlage kennt - zu einem
  fiktiven Jahreseinkommen führt.«
* **OGH RS0110072** (10ObS82/98a, 10ObS170/02a): »Für sämtliche Geldleistungen aus der
  Unfallversicherung kommt stets nur ein und dieselbe Bemessungsgrundlage in Betracht.
  Bemessungszeitraum ist stets ein volles Jahr. Einkünfte werden bis zur Höchstbeitragsgrundlage
  herangezogen.« (`bemessung_le_hoechst`)
* **OGH RS0110094** (10ObS156/98h u. a.): »Wenn die Grundlagen für die Errechnung der
  Bemessungsgrundlage nach den §§ 179 bis 181b ASVG zur Verfügung stehen, kann die Ermittlung der
  Bemessungsgrundlage nach § 182 ASVG nur einen Ausnahmsfall bilden.« Das Modell liefert `ermessen`
  nur, wo § 181b keinen Betrag nennt.
* **OGH RS0084405** (10ObS226/90 u. a.): § 182 gilt »nicht nur dann ..., wenn sie nach den §§ 179 bis
  181b nicht errechnet werden kann (§ 182 Satz 1 Halbsatz 1), sondern auch dann, wenn ihre
  Errechnung nach diesen Bestimmungen eine Unbilligkeit bedeuten würde (§ 182 Satz 1 Halbsatz 2).«
  (nicht modelliert: Unbilligkeit)
* **OGH RS0110095** (10ObS156/98h, 10ObS131/02s, 10ObS32/23p): »Grundsätzlich ist immer dann, wenn das
  Dienstverhältnis noch nicht 6 Wochen gedauert hat, die Bemessungsgrundlage nach § 179 Abs 3 ASVG heranzuziehen.« Mit dem Beisatz zu 10ObS32/23p: „Nunmehr § 179 Abs 4 ASVG.“ Der Rechtssatz meint also die Fassung vor der Umnummerierung; er stützt `vergleichsperson` für weniger als sechs Wochen und ist keine Abweichung vom heutigen Wortlaut. Beisatz zu 10ObS131/02s: Die Bestimmung stelle »nicht auf den tatsächlichen Verdienst, sondern auf einen objektiven Vergleich mit Versicherten
  derselben Art mit ähnlicher Ausbildung in derselben Gegend« ab.
* **OGH RS0084418** (10ObS28/92): Bei mehrfacher Versicherung sind Einkünfte auch aus Arbeitsverhältnissen, die noch kein volles Jahr gedauert haben, im Sinn des § 179 Abs 2 oder 3 »voll zu berücksichtigen«; die Entscheidung 10ObS156/98h rechnet zu einer Bemessungsgrundlage nach
  § 179 Abs 3 zusätzlich die nach § 181 Abs 2 hinzu und nennt das „der Bestimmung des § 178 Abs 1“
  entsprechend (`zusammenrechnung`).
* **OGH RS0115810** (10ObS314/01a): »Auch hinsichtlich der Sonderzahlungen sind nur jene
  Höchstbeitragsgrundlagen zu berücksichtigen, die im Sinne des § 45 Abs 1 ASVG und des § 108b
  (nunmehr § 108 Abs 1 und 3) ASVG für den jeweiligen Zeitraum festgesetzt sind.«
* **Keine Rechtsprechung gefunden** zur Reihenfolge von Anpassung (§ 179 Abs 5) und Kappung (§ 178
  Abs 2): Gesucht wurden § 178 und § 179 (OGH und VwGH) wie oben. Das Modell kappt nach der Anpassung
  (`bemessung`); die andere Reihenfolge ist `bemessungKappungDavor`, der Unterschied
  `kappung_reihenfolge`. Issue #97, teilweise: Weitere Volltextsuchen im OGH-Bestand (Justiz;
  „Höchstbemessungsgrundlage Unfallversicherung Anpassungsfaktor“, „Versehrtenrente Höchstbeitragsgrundlage
  aufgewertet Anpassungsfaktor“: je 0 Treffer; „Bemessungsgrundlage 179 Abs 5 ASVG“: ein Rechtssatz, der
  nur eine Liste von Geschäftszahlen zeigt) fanden keine Entscheidung zur Reihenfolge. Zur Normgeschichte:
  § 178 Abs 2 (Kalenderjahr vor dem Versicherungsfall, Sonderzahlungen bis zum 60fachen) und § 179 Abs 5
  stehen schon in der Fassung vom 1. 6. 2003, fehlen aber in der vom 1. 6. 2002; beide kamen also mit
  derselben Novelle (Materialien: ErläutRV 1183 BlgNR 21. GP, siehe oben), und die Reihenfolge stand nie ausdrücklich da. Ein
  Wortlauthinweis, kein Beleg: § 179 Abs 5 vervielfacht „die nach den Abs. 1 bis 4 ermittelte
  Bemessungsgrundlage“, nennt also § 178 Abs 2 nicht unter dem, was vervielfacht wird. § 178 Abs 2
  begrenzt „die Bemessungsgrundlage“, ohne den Anpassungsschritt zu erwähnen. Parallelnormen mit
  ausdrücklicher Reihenfolge wurden nicht gefunden (GSVG § 178 ist eine Ersatzregel, keine Bemessung;
  BSVG und B-KUVG nicht im Einzelnen durchgesehen).

## Spannungen

Keine festgestellt. Die einzige Stelle, die auf den ersten Blick vom Wortlaut abweicht (RS0110095:
„noch nicht 6 Wochen“, § 179 Abs 3), betrifft laut Beisatz die frühere Nummerierung, jetzt Abs 4.

## Befunde

* **Die Höchstbemessungsgrundlage deckelt die Rente (`bemessung_le_hoechst`):** Die Bemessungsgrundlage
  beträgt höchstens das 360fache der täglichen Höchstbeitragsgrundlage des letzten Kalenderjahres vor
  dem Versicherungsfall und die Sonderzahlungen höchstens das 60fache, zusammen das 420fache. Für einen
  Unfall im Jahr 2026 ist das die Höchstbeitragsgrundlage 2025 (215 Euro): 77 400 plus 12 900 Euro.
  Die Vollrente beträgt davon zwei Drittel.
* **Der Anpassungsfaktor kann bei Spitzenverdienern verpuffen (`kappung_reihenfolge`):** Wird nach
  der Anpassung gekappt (Lesart des Modells), erhöht der Faktor 1,027 die Bemessungsgrundlage eines
  Versicherten, der im Vorjahr schon die Höchstgrundlage erreicht hat, nicht mehr
  (`kappung_danach_le_davor`); bei Kappung vor der Anpassung läge sie 2,7 Prozent über dem 360fachen.
  Der Wortlaut des § 178 Abs 2 entscheidet das nicht ausdrücklich, Rechtsprechung dazu wurde nicht
  gefunden.
* **Kurze Versicherung (`abs2_hat_vorrang`, `unter_sechs_wochen_vergleichsperson`):** Dauerte die
  Versicherung im letzten Kalenderjahr mindestens sechs Wochen (42 Tage), rechnet das Modell das Jahr
  hoch (`hochrechnen`); sonst nach Abs 3 das Jahr des Versicherungsfalles; unter sechs Wochen
  insgesamt wird verglichen (Abs 4, nicht modelliert, Ergebnis `vergleichsperson`).
* **Schüler und Studierende bekommen feste, mit dem Alter steigende Beträge (`schueler_monoton`):**
  2026 sind es 13 424,03 Euro (ab 15), 17 900,44 Euro (ab 18) und 26 850,14 Euro (ab 24). Das Alter ist
  das bei der Leistung (die Rente steigt, wenn die Person 18 oder 24 wird). Unter 15 nennt § 181b keinen
  Betrag (`schueler_unter_15`): das Modell liefert dann `ermessen` (§ 182), eine Lücke des § 181b, die das
  Modell nach dem Wortlaut des § 182 so füllt (keine Rechtsprechung gefunden). Issue #98, teilweise:
  Die Lücke ist keine Randerscheinung, sondern im Gesetz angelegt. Teilversichert sind nach § 8 Abs 1 Z 3
  lit h alle „Schüler an Schulen im Sinne des Schulorganisationsgesetzes“ (also auch Volksschüler) und
  nach lit l „Kinder, die im letzten Jahr vor Schulpflicht eine institutionelle Kinderbetreuungseinrichtung
  [...] im Ausmaß von 16 Stunden oder mehr besuchen“ (§ 8, `NOR40276429`, RIS-Fassung vom 9. Dezember 2026);
  § 181b lit a beginnt aber erst ab „Vollendung des 15.“ Lebensjahr. Für diese Personen kann die
  Bemessungsgrundlage „nach den §§ 179 bis 181b nicht errechnet werden“ (Wortlaut § 182 Satz 1), so dass
  der Wortlaut zu § 182 führt. Die Normgeschichte hilft nicht: Die Fassungen vom 1. 1. 2000, 1. 1. 2010
  und 1. 1. 2020 kennen ebenfalls erst ab 15 Jahren einen Betrag. Offen bleibt, ob das Gericht für das
  Ermessen den Betrag der Gruppe ab 15 als Maßstab nimmt (so für § 181 OGH RS0116805, 10ObS170/02a:
  Ausgang von der festen Bemessungsgrundlage auch bei Ermessen nach § 182 für einen nichtversicherten
  Selbständigen; für Schüler unter 15 Analogie, keine Entscheidung gefunden) oder die Vergleichsperson
  des § 179 Abs 4. Volltextsuchen im OGH-Bestand (Schülerunfall, Schüler Bemessungsgrundlage, Kindergarten
  Unfallversicherung Bemessungsgrundlage) und die Fassungen von 2000, 2010, 2020 ergaben nichts zu Kindern
  unter 15; die ErläutRV zur 32. ASVG-Novelle wurden nicht gefunden. Bei 50 v. H. Minderung
  der Erwerbsfähigkeit beträgt die Jahresrente einer 16jährigen Schülerin 2026 447 467 Cent
  (`schuelerin_rente`), das sind 4 474,67 Euro. Die Schwelle für den Rentenanspruch liegt für diese
  Gruppe bei 50 v. H. (§ 203 Abs 2, `ASVG/Versehrtenrente`).
* **Beträge aus der Kundmachung (`festbetraege_2026_aus_2025`):** Alle sieben festen Beträge der
  Kundmachung ergeben sich aus den Beträgen 2025 mal 1,027, kaufmännisch auf Cent gerundet.

**Annahmen:** (1) Geld in Cent als Jahresbeträge. (2) Eine Versicherungsdauer wird in Tagen von 30-Tage-
Monaten gezählt (§ 44 Abs 2), das Jahr hat 360 Tage; „sechs Wochen“ sind 42 Tage (das Gesetz nennt
keine Zählweise). Die Hochrechnung rechnet laufendes Entgelt und Sonderzahlungen im selben Verhältnis
hoch (Annahme; Abs 2 und 3 sagen „jener Betrag, der sich bei Anwendung des Abs. 1 ergeben würde“). (3) Die Anpassung rundet
auf Cent kaufmännisch wie § 108 Abs 6 (für diese Rechnung steht das nicht im Gesetz). (4) Die tägliche
Höchstbeitragsgrundlage der Unfallversicherung ist die des § 108 Abs 3 (die Anmerkungen nennen nur einen
Betrag). (5) Die Beträge nach § 180 (Ausbildung, unter 30) sind Eingaben, die Beträge nach § 181 Abs 3
und 4 ebenfalls.

## Nicht modelliert

* § 182: Wie das Gericht nach billigem Ermessen rechnet; die Maßstäbe (Fähigkeiten, Ausbildung, Lebensstellung) wägt das Modell nicht.
* @nicht-modelliert 10008147/p178/abs1a: Wiedereingliederungsteilzeit; welche Beitragsgrundlage nach dieser Anrechnung gilt, ist Eingabe.
* @nicht-modelliert 20013024/art1p1/t1: Kundmachung BGBl. II Nr. 263/2025, Art. 1 § 1: Aufwertungszahl, Höchstbeitragsgrundlage und
  Aufwertungsfaktoren; die Höchstbeitragsgrundlage steht in `ASVG.Beitragsgrundlage`.
* @nicht-modelliert 20013024/art1p1/z1: wie Art. 1 § 1.
* @nicht-modelliert 20013024/art1p1/z2: wie Art. 1 § 1.
* @nicht-modelliert 20013024/art1p1/z3: wie Art. 1 § 1.
* @nicht-modelliert 20013024/art1p2/t1: Einleitung der Liste der festen Beträge.
* @nicht-modelliert 20013024/art1p2/z1-34: feste Beträge zu anderen Bestimmungen des ASVG.
* @nicht-modelliert 20013024/art1p2/z42-72: feste Beträge zu anderen Bestimmungen des ASVG.
* @nicht-modelliert 10008147/p181b/s1/satz3: Anmerkung des RIS mit den Beträgen früherer Jahre; die Beträge 2026 und 2027 stehen oben.
* @nicht-modelliert 10008147/p181b/litc/s1: Fortsetzung derselben Anmerkung.
* @nicht-modelliert 10008147/p181/abs6/satz3: Anmerkung des RIS mit den Beträgen früherer Jahre.
* Die Rechnung nach § 179 Abs 4 (Vergleichsperson) und die Ermessensfeststellung nach § 182,
  Zusammenrechnung mehrerer Tätigkeiten im Einzelnen (nur als Summe der Teile, `zusammenrechnung`),
  mehrere Teilversicherungen im Einzelnen, § 181 Abs 3 und 4 (360faches einer Beitragsgrundlage nach
  §§ 76b, 74), § 181a, Höherversicherung (§ 77 Abs 4, § 20).
* Wer zu welcher Gruppe gehört (`§ 8 Abs 1 Z 3` lit. a, d, h, i, k, l), die Anrechnung von Kinder-
  zeiten und Wiedereingliederungsteilzeit (§ 178 Abs 1a), Pensionsanpassung (Rentenerhöhung nach
  § 108h), Rentenzahlung in Raten (Jahresbetrag), Integritätsabgeltung, Hinterbliebenenrenten.
* Die Anpassung der festen Beträge ab 2028 (nicht kundgemacht).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 178 bis 182, 205 ASVG, Kundmachung BGBl. II Nr. 263/2025, OGH RS0084400, RS0110072, RS0110094 | `festbetraege_2026_aus_2025`, `bemessung_le_hoechst`, `kappung_reihenfolge`, `abs2_hat_vorrang`, `unter_sechs_wochen_vergleichsperson`, `schueler_monoton`

namespace AustrianLawLean.ASVG.BemessungUnfall

open AustrianLawLean.ASVG

/-! ## Beträge und Aufwertung -/

/-- Anpassungsfaktor 2026 in Promille: 1,027 (Verordnung BGBl. II Nr. 226/2025, § 108 Abs 5, § 108f). -/
def anpassungsfaktor2026 : Nat := 1027

/-- Anpassungsfaktor 2027 in Promille: 1,034 (Verordnung BGBl. II Nr. 308/2026). -/
def anpassungsfaktor2027 : Nat := 1034

/-- Tägliche Höchstbeitragsgrundlage 2025 in Cent: 215 Euro (§ 108 Abs 3, Anm 2). Für einen
    Versicherungsfall im Jahr 2026 ist es die Höchstbeitragsgrundlage des letzten Kalenderjahres
    vor dem Versicherungsfall (§ 178 Abs 2). -/
def hbgTag2025 : Nat := 21500

/-- Vervielfachung mit einem Faktor in Promille, auf Cent kaufmännisch gerundet (§ 108 Abs 6 Satz 2
    „auf Cent zu runden“; kaufmännisch ist eine Annahme, siehe `festbetraege_2026_aus_2025`). -/
def aufwerten (promille betrag : Nat) : Nat := (betrag * promille + 500) / 1000

/-- § 181 Abs 1 (2026): 26 850,14 Euro (Kundmachung BGBl. II Nr. 263/2025, Art. 1 § 2 Z 35). -/
def fest181Abs1_2026 : Nat := 2685014
/-- § 181 Abs 2 Z 1 (2026): 17 057,65 Euro (Z 36): Schwerversehrte und Witwen(Witwer)renten. -/
def fest181Abs2Z1_2026 : Nat := 1705765
/-- § 181 Abs 2 Z 2 und Abs 6 (2026): 8 528,18 Euro (Z 37 und 38). -/
def fest181Abs2Z2_2026 : Nat := 852818
/-- § 181b lit a (2026): 13 424,03 Euro (Z 39). -/
def fest181bA_2026 : Nat := 1342403
/-- § 181b lit b (2026): 17 900,44 Euro (Z 40). -/
def fest181bB_2026 : Nat := 1790044
/-- § 181b lit c (2026): 26 850,14 Euro (Z 41). -/
def fest181bC_2026 : Nat := 2685014

/-! ## § 179: Jahresbemessungsgrundlage -/

/-- Die Beitragsdaten eines Kalenderjahres (§ 179 Abs 1): Summe der allgemeinen Beitragsgrundlagen,
    angefallene Sonderzahlungen mit fällig gewordenen Sonderbeiträgen, und Versicherungstage (30-Tage-
    Monate, höchstens 360).
    @key 10008147/p179/abs1/satz1
    @key 10008147/p179/abs1/satz2 -/
structure Jahr where
  /-- Summe der allgemeinen Beitragsgrundlagen in Cent. -/
  laufend : Nat
  /-- Sonderzahlungen, von denen Sonderbeiträge fällig wurden, in Cent. -/
  sonder : Nat := 0
  /-- Versicherungstage im Jahr. -/
  tage : Nat
  deriving DecidableEq, Repr

/-- „Mindestens sechs Wochen“ als 42 Tage (Annahme). -/
def sechsWochen : Nat := 42

/-- § 179 Abs 2 und 3: Hochrechnung auf das ganze Jahr (360 Tage): laufendes Entgelt und
    Sonderzahlungen je mal 360 durch die Versicherungstage, abgerundet. -/
def hochrechnen (j : Jahr) : Nat × Nat :=
  (j.laufend * 360 / min j.tage 360, j.sonder * 360 / min j.tage 360)

/-- § 179 Abs 1 bis 3: Die Jahresgrundlage (laufend, Sonderzahlungen) oder `none`, wenn die
    Versicherung insgesamt kürzer als sechs Wochen dauerte (Abs 4, nicht modelliert).
    `letztes` ist das letzte Kalenderjahr vor dem Versicherungsfall, `unfalljahr` das Jahr des
    Versicherungsfalles, `gesamtTage` die gesamte Dauer der Versicherung vor dem Versicherungsfall.
    @key 10008147/p179/abs2
    @key 10008147/p179/abs3 -/
def grundlage179 (letztes unfalljahr : Jahr) (gesamtTage : Nat) : Option (Nat × Nat) :=
  if sechsWochen ≤ letztes.tage then some (hochrechnen letztes)
  else if sechsWochen ≤ gesamtTage && 0 < unfalljahr.tage then some (hochrechnen unfalljahr)
  else none

/-- § 179 Abs 5 mit § 178 Abs 2: Anpassung mit dem Faktor des Jahres des Versicherungsfalles
    (`faktor`, Promille), danach Kappung: laufend höchstens das 360fache, Sonderzahlungen höchstens
    das 60fache der täglichen Höchstbeitragsgrundlage des letzten Kalenderjahres (`hbg`). Lesart des
    Modells: Die Kappung wirkt auf die angepasste Grundlage.
    @key 10008147/p178/abs2
    @key 10008147/p179/abs5 -/
def bemessung (hbg faktor : Nat) (t : Nat × Nat) : Nat :=
  min (aufwerten faktor t.1) (360 * hbg) + min (aufwerten faktor t.2) (60 * hbg)

/-- Die andere Lesart: erst kappen (§ 178 Abs 2), dann anpassen (§ 179 Abs 5). -/
def bemessungKappungDavor (hbg faktor : Nat) (t : Nat × Nat) : Nat :=
  aufwerten faktor (min t.1 (360 * hbg)) + aufwerten faktor (min t.2 (60 * hbg))

/-- Ergebnis der Bemessung. Ein Nicht-Ergebnis hat einen eigenen Grund. -/
inductive Ergebnis where
  /-- Die Bemessungsgrundlage in Cent je Jahr. -/
  | betrag (cent : Nat)
  /-- Weniger als sechs Wochen Versicherung: Vergleich mit Versicherten derselben Art (§ 179 Abs 4;
      nicht modelliert). -/
  | vergleichsperson
  /-- Kein Betrag in §§ 179 bis 181b errechenbar: billiges Ermessen (§ 182). -/
  | ermessen
  deriving DecidableEq, Repr

/-- Bemessungsgrundlage eines Dienstnehmers nach §§ 178, 179.
    @key 10008147/p179/abs4 -/
def unselbstaendig (hbg faktor : Nat) (letztes unfalljahr : Jahr) (gesamtTage : Nat) : Ergebnis :=
  match grundlage179 letztes unfalljahr gesamtTage with
  | some t => .betrag (bemessung hbg faktor t)
  | none => .vergleichsperson

/-! ## § 180: Ausbildung und unter 30 -/

/-- § 180: Befand sich der Versicherte beim Versicherungsfall in Ausbildung (`inAusbildung`), gilt
    ab dem voraussichtlichen Ende der Ausbildung (`nachAbschluss`) die Grundlage `alternativ`
    (nach Kollektivvertrag oder üblichem Verdienst; Eingabe), sonst `normal`. War er unter 30
    (`unter30`) und nicht in Ausbildung, gilt der günstigere Betrag. Danach Kappung bei der
    Höchstgrenze nach § 178 Abs 2 (hier als 420faches der Höchstbeitragsgrundlage, die Aufteilung
    in laufend und Sonderzahlungen ist bei einer einzigen Zahl nicht möglich).
    @key 10008147/p180/abs1
    @key 10008147/p180/abs2 -/
def mitAusbildung (hbg : Nat) (inAusbildung nachAbschluss unter30 : Bool) (alternativ normal : Nat) : Nat :=
  min (420 * hbg)
    (if inAusbildung then (if nachAbschluss then alternativ else normal)
     else if unter30 then max normal alternativ else normal)

/-! ## § 181: feste Beträge, Zusammenrechnung -/

/-- Gruppen mit festen Beträgen nach § 181 (2026). -/
inductive Gruppe where
  /-- Abs 1: Teilversicherte nach § 8 Abs 1 Z 3 lit a, selbständig erwerbstätig. -/
  | selbstaendigLitA
  /-- Abs 2 Z 1: Bauern und lit d, für Versehrtenrenten an Schwerversehrte und Witwen(Witwer)renten. -/
  | bauernSchwerversehrtOderWitwe
  /-- Abs 2 Z 2: Bauern und lit d, alle übrigen Fälle. -/
  | bauernUebrige
  /-- Abs 6: Teilversicherte nach lit k ohne andere Bemessungsgrundlage. -/
  | litK
  deriving DecidableEq, Repr

/-- Der feste Betrag 2026 in Cent (§ 181 Abs 1, 2, 6 mit Kundmachung BGBl. II Nr. 263/2025).
    @key 20013024/art1p2/z35-38 -/
def fest2026 : Gruppe → Nat
  | .selbstaendigLitA => fest181Abs1_2026
  | .bauernSchwerversehrtOderWitwe => fest181Abs2Z1_2026
  | .bauernUebrige => fest181Abs2Z2_2026
  | .litK => fest181Abs2Z2_2026

/-- § 181 Abs 5 mit § 178 Abs 1: Kommen mehrere Bemessungsgrundlagen in Betracht, werden sie
    zusammengerechnet („unbeschadet des § 178“: laufende Teile höchstens das 360fache, Sonderzahlungen
    höchstens das 60fache der täglichen Höchstbeitragsgrundlage `hbg`).
    @key 10008147/p178/abs1
    @key 10008147/p181/abs5 -/
def zusammenrechnung (hbg : Nat) (laufendeTeile : List Nat) (sonder : Nat) : Nat :=
  min (laufendeTeile.foldl (· + ·) 0) (360 * hbg) + min sonder (60 * hbg)

/-- § 181 Abs 3 und 4: Das 360fache der Beitragsgrundlage (§ 76b Abs 1 bzw. § 74 Abs 2; welche gilt, ist Eingabe).
    @key 10008147/p181/abs3
    @key 10008147/p181/abs4 -/
def grundlage360fach (beitragsgrundlageTag : Nat) : Nat := 360 * beitragsgrundlageTag

example : grundlage360fach 5000 = 1800000 := by decide

/-! ## § 181b: Schüler, Studierende, Kinder im letzten Kindergartenjahr -/

/-- § 181b (2026): fester Betrag nach dem Alter (vollendete Lebensjahre) zur Zeit der Leistung:
    ab 15 bis 17 lit a, ab 18 bis 23 lit b, ab 24 lit c. Unter 15 nennt § 181b keinen Betrag. -/
def schueler2026 (alter : Nat) : Ergebnis :=
  if alter < 15 then .ermessen
  else if alter < 18 then .betrag fest181bA_2026
  else if alter < 24 then .betrag fest181bB_2026
  else .betrag fest181bC_2026

/-! ## Rente (§ 205) -/

/-- Jahresrente in Cent bei Minderung `grad` (v. H.) aus dem Ergebnis der Bemessung (§ 205 Abs 2 mit
    `Versehrtenrente.jahresrente`); `none`, wenn es keinen Betrag gibt. -/
def rente (e : Ergebnis) (grad : Nat) : Option Nat :=
  match e with
  | .betrag b => some (Versehrtenrente.jahresrente b grad)
  | _ => none

/-! ## Sätze -/

/-- Die Anpassung erhöht nie, wenn der Faktor mindestens 1,000 beträgt. -/
theorem aufwerten_ge (f b : Nat) (h : 1000 ≤ f) : b ≤ aufwerten f b := by
  unfold aufwerten
  have : b * 1000 ≤ b * f := Nat.mul_le_mul_left b h
  omega

/-- Mehr Betrag ergibt nie eine niedrigere Anpassung. -/
theorem aufwerten_monoton (f a b : Nat) (h : a ≤ b) : aufwerten f a ≤ aufwerten f b := by
  unfold aufwerten
  apply Nat.div_le_div_right
  have : a * f ≤ b * f := Nat.mul_le_mul_right f h
  omega

/-! ## Beträge 2027 und § 181 im Einzelnen -/

/-- § 181 Abs 1 (2027): 27 763,04 Euro (BGBl. II Nr. 386/2026, Z 36). -/
def fest181Abs1_2027 : Nat := 2776304
/-- § 181 Abs 2 Z 1 (2027): 17 637,61 Euro (Z 37). -/
def fest181Abs2Z1_2027 : Nat := 1763761
/-- § 181 Abs 2 Z 2 und Abs 6 (2027): 8 818,14 Euro (Z 38 und 39). -/
def fest181Abs2Z2_2027 : Nat := 881814
/-- § 181b lit a (2027): 13 880,45 Euro (Z 40). -/
def fest181bA_2027 : Nat := 1388045
/-- § 181b lit b (2027): 18 509,05 Euro (Z 41). -/
def fest181bB_2027 : Nat := 1850905
/-- § 181b lit c (2027): 27 763,04 Euro (Z 42). -/
def fest181bC_2027 : Nat := 2776304

/-- § 181 Abs 1, 2 und 6 mit dem Jahr des Betrags: feste Bemessungsgrundlage in Cent; `none` außerhalb 2026 und 2027.
    @key 10008147/p181/abs1/satz1
    @key 10008147/p181/abs1/satz2
    @key 10008147/p181/abs2/satz1
    @key 10008147/p181/abs2/z1
    @key 10008147/p181/abs2/z2
    @key 10008147/p181/abs2/s1
    @key 10008147/p181/abs6/satz2 -/
def festJahr (jahr : Nat) (g : Gruppe) : Option Nat :=
  if jahr = 2026 then some (fest2026 g)
  else if jahr = 2027 then some (match g with
    | .selbstaendigLitA => fest181Abs1_2027
    | .bauernSchwerversehrtOderWitwe => fest181Abs2Z1_2027
    | .bauernUebrige => fest181Abs2Z2_2027
    | .litK => fest181Abs2Z2_2027)
  else none

/-- § 181 Abs 1 Satz 3: Wer als selbständig Teilversicherter (lit a) höherversichert ist, bei dem erhöht sich die Grundlage um die der
    Beitragszahlung nach § 77 Abs 4 zugrunde gelegten Beträge.
    @key 10008147/p181/abs1/satz3 -/
def mitHoeherversicherung (fest hoeherBeitragsgrundlage : Nat) (hoeherversichert : Bool) : Nat :=
  if hoeherversichert then fest + hoeherBeitragsgrundlage else fest

/-- § 181 Abs 6 Satz 1: Für lit k gilt der feste Betrag nur, wenn aus anderen Dienstverhältnissen oder Erwerbstätigkeiten keine
    Bemessungsgrundlage ermittelt werden kann; sonst die ermittelte (`andere`).
    @key 10008147/p181/abs6/satz1 -/
def grundlageLitK (jahr : Nat) (andere : Option Nat) : Option Nat :=
  match andere with
  | some a => some a
  | none => festJahr jahr .litK

/-- § 181b mit dem Jahr des Betrags, nach dem Alter zur Zeit der Leistung; unter 15 Jahren und außerhalb 2026/2027 ohne Betrag (`ermessen`
    bzw. `none`). Nach dem Schlussteil Satz 2 bleibt § 180 für diese Gruppe außer Betracht: Das Ergebnis hängt nicht von den Angaben zu
    Ausbildung und Alter unter 30 (`mitAusbildung`) ab.
    @key 10008147/p181b/t1/satz1
    @key 10008147/p181b/lita
    @key 10008147/p181b/litb
    @key 10008147/p181b/litc/satz1
    @key 10008147/p181b/s1/satz1
    @key 10008147/p181b/s1/satz2
    @key 20013024/art1p2/z39-41 -/
def schuelerJahr (jahr alter : Nat) : Option Ergebnis :=
  if jahr = 2026 then some (schueler2026 alter)
  else if jahr = 2027 then some (
    if alter < 15 then .ermessen
    else if alter < 18 then .betrag fest181bA_2027
    else if alter < 24 then .betrag fest181bB_2027
    else .betrag fest181bC_2027)
  else none

/-- § 179 Abs 1 Satz 3: Bei Teilversicherten nach § 7 Z 3 lit b zählen die Sonderzahlungen, als ob Beiträge wie für Vollversicherte zu
    entrichten wären (`faelligWieVollversichert`); sonst nur, soweit Sonderbeiträge fällig geworden sind.
    @key 10008147/p179/abs1/satz3 -/
def angerechneteSonderzahlung (sonder : Nat) (teilversichertZ3litB beitragFaelligGeworden faelligWieVollversichert : Bool) : Nat :=
  if (if teilversichertZ3litB then faelligWieVollversichert else beitragFaelligGeworden) then sonder else 0

/-- Die Beitragsdaten eines Jahres für `grundlage179`: die Sonderzahlungen nach § 179 Abs 1 Satz 2 und 3 angerechnet. -/
def jahrMitSonderzahlungen (laufend sonder tage : Nat)
    (teilversichertZ3litB beitragFaelligGeworden faelligWieVollversichert : Bool) : Jahr :=
  { laufend := laufend, tage := tage
    sonder := angerechneteSonderzahlung sonder teilversichertZ3litB beitragFaelligGeworden faelligWieVollversichert }

/-! ## § 182: billiges Ermessen -/

/-- § 182 Satz 1: Ist die Grundlage nach billigem Ermessen festzustellen? Ja, wenn sie nach §§ 179 bis 181b nicht errechnet werden kann, sonst
    je nach Unbilligkeit (nur Ausnahmsfall, RS0110094).
    @key 10008147/p182/t1/satz1 -/
def ermessen182 (errechenbar : Bool) (unbilligkeit : AustrianLawLean.Grundlagen.Wertung.Wertung) :
    AustrianLawLean.Grundlagen.Wertung.Wertung :=
  if errechenbar then unbilligkeit else .ja

/-- Die Erwerbstätigkeit, die beim Ermessen zu berücksichtigen ist. -/
inductive Erwerbstaetigkeit182 where
  | ausgeuebteZurZeitDesVersicherungsfalles
  | gleichartigeOderVergleichbare
  deriving DecidableEq, Repr

/-- § 182 Satz 2: Neben Fähigkeiten, Ausbildung und Lebensstellung die Erwerbstätigkeit zur Zeit des Versicherungsfalles, oder, soweit die
    Person nicht gegen Entgelt tätig war, eine gleichartige oder vergleichbare.
    @key 10008147/p182/t1/satz2 -/
def massstabErwerbstaetigkeit (gegenEntgeltTaetig : Bool) : Erwerbstaetigkeit182 :=
  if gegenEntgeltTaetig then .ausgeuebteZurZeitDesVersicherungsfalles else .gleichartigeOderVergleichbare

/-- Alle Beträge 2027 sind die Beträge 2026 mal 1,034, kaufmännisch auf Cent gerundet. -/
theorem festbetraege_2027_aus_2026 :
    aufwerten anpassungsfaktor2027 fest181Abs1_2026 = fest181Abs1_2027 ∧
    aufwerten anpassungsfaktor2027 fest181Abs2Z1_2026 = fest181Abs2Z1_2027 ∧
    aufwerten anpassungsfaktor2027 fest181Abs2Z2_2026 = fest181Abs2Z2_2027 ∧
    aufwerten anpassungsfaktor2027 fest181bA_2026 = fest181bA_2027 ∧
    aufwerten anpassungsfaktor2027 fest181bB_2026 = fest181bB_2027 ∧
    aufwerten anpassungsfaktor2027 fest181bC_2026 = fest181bC_2027 := by
  decide

example : festJahr 2026 .litK = some 852818 ∧ festJahr 2027 .selbstaendigLitA = some 2776304 ∧
    festJahr 2027 .bauernSchwerversehrtOderWitwe = some 1763761 ∧ festJahr 2027 .bauernUebrige = some 881814 ∧
    festJahr 2027 .litK = some 881814 ∧ festJahr 2025 .litK = none ∧ festJahr 2028 .litK = none ∧
    mitHoeherversicherung 2685014 500000 true = 3185014 ∧ mitHoeherversicherung 2685014 500000 false = 2685014 ∧
    grundlageLitK 2027 none = some 881814 ∧ grundlageLitK 2027 (some 100) = some 100 ∧ grundlageLitK 2030 none = none := by decide

example : schuelerJahr 2027 14 = some .ermessen ∧ schuelerJahr 2027 15 = some (.betrag 1388045) ∧
    schuelerJahr 2027 17 = some (.betrag 1388045) ∧ schuelerJahr 2027 18 = some (.betrag 1850905) ∧
    schuelerJahr 2027 23 = some (.betrag 1850905) ∧ schuelerJahr 2027 24 = some (.betrag 2776304) ∧
    schuelerJahr 2026 18 = some (.betrag 1790044) ∧ schuelerJahr 2028 18 = none := by decide

example : grundlage179 (jahrMitSonderzahlungen 270000 100 90 false false true) { laufend := 0, tage := 0 } 90 = some (1080000, 0) ∧
    grundlage179 (jahrMitSonderzahlungen 270000 100 90 true false true) { laufend := 0, tage := 0 } 90 = some (1080000, 400) := by decide

example : angerechneteSonderzahlung 100 false true false = 100 ∧ angerechneteSonderzahlung 100 false false true = 0 ∧
    angerechneteSonderzahlung 100 true false true = 100 ∧ angerechneteSonderzahlung 100 true true false = 0 := by decide

open AustrianLawLean.Grundlagen.Wertung in
example : ermessen182 false .nein = .ja ∧ ermessen182 true .nein = .nein ∧ ermessen182 true .offen = .offen ∧
    ermessen182 true .ja = .ja ∧ massstabErwerbstaetigkeit true = .ausgeuebteZurZeitDesVersicherungsfalles ∧
    massstabErwerbstaetigkeit false = .gleichartigeOderVergleichbare := by decide

/-- Alle sieben festen Beträge 2026 der Kundmachung sind die Beträge 2025 mal 1,027, kaufmännisch
    auf Cent gerundet (Beträge 2025 aus den Anmerkungen zu §§ 181 und 181b). -/
theorem festbetraege_2026_aus_2025 :
    aufwerten anpassungsfaktor2026 2614425 = fest181Abs1_2026 ∧
    aufwerten anpassungsfaktor2026 1660920 = fest181Abs2Z1_2026 ∧
    aufwerten anpassungsfaktor2026 830397 = fest181Abs2Z2_2026 ∧
    aufwerten anpassungsfaktor2026 1307111 = fest181bA_2026 ∧
    aufwerten anpassungsfaktor2026 1742983 = fest181bB_2026 ∧
    aufwerten anpassungsfaktor2026 2614425 = fest181bC_2026 := by
  decide

/-- Die Bemessungsgrundlage ist höchstens das 420fache der täglichen Höchstbeitragsgrundlage des
    letzten Kalenderjahres (360fach laufend plus 60fach Sonderzahlungen, § 178 Abs 2). -/
theorem bemessung_le_hoechst (hbg f : Nat) (t : Nat × Nat) : bemessung hbg f t ≤ 420 * hbg := by
  unfold bemessung
  have h1 : min (aufwerten f t.1) (360 * hbg) ≤ 360 * hbg := Nat.min_le_right _ _
  have h2 : min (aufwerten f t.2) (60 * hbg) ≤ 60 * hbg := Nat.min_le_right _ _
  omega

/-- Mit Anpassung vor der Kappung gerechnet ist die Grundlage nie niedriger als mit Kappung nach der
    Anpassung (Faktor mindestens 1,000, laufender Teil). Beide Lesarten unterscheiden sich nur bei
    Verdienern an der Grenze. -/
theorem kappung_danach_le_davor (f c x : Nat) (h : 1000 ≤ f) :
    min (aufwerten f x) c ≤ aufwerten f (min x c) := by
  by_cases hx : x ≤ c
  · have : min x c = x := Nat.min_eq_left hx
    rw [this]; exact Nat.min_le_left _ _
  · have : min x c = c := Nat.min_eq_right (by omega)
    rw [this]
    exact Nat.le_trans (Nat.min_le_right _ _) (aufwerten_ge f c h)

/-- Ohne Anpassung (Faktor 1,000) stimmt die Kappung mit der Kappung in `Versehrtenrente` überein
    (`bemessungsgrundlageMitSonderzahlung`). -/
theorem ohne_anpassung_wie_versehrtenrente (hbg l s : Nat) :
    bemessungKappungDavor hbg 1000 (l, s)
      = Versehrtenrente.bemessungsgrundlageMitSonderzahlung hbg l s := by
  unfold bemessungKappungDavor aufwerten Versehrtenrente.bemessungsgrundlageMitSonderzahlung
  simp only
  omega

/-- Reihenfolge von Kappung und Anpassung: Ein Verdiener genau an der Grenze (77 400 Euro laufend,
    Höchstbeitragsgrundlage 2025) hat nach der Anpassung 77 400 Euro (gekappt), vor der Anpassung
    79 489,80 Euro. Unter der Grenze (36 000 Euro) gibt es keinen Unterschied. -/
theorem kappung_reihenfolge :
    bemessung hbgTag2025 anpassungsfaktor2026 (7740000, 0) = 7740000 ∧
    bemessungKappungDavor hbgTag2025 anpassungsfaktor2026 (7740000, 0) = 7948980 ∧
    bemessung hbgTag2025 anpassungsfaktor2026 (3600000, 0)
      = bemessungKappungDavor hbgTag2025 anpassungsfaktor2026 (3600000, 0) := by
  decide

/-- Hat die Versicherung im letzten Kalenderjahr mindestens sechs Wochen gedauert, hängt das
    Ergebnis nicht von den Daten des Jahres des Versicherungsfalles und der Gesamtdauer ab (Abs 2
    vor Abs 3). -/
theorem abs2_hat_vorrang (hbg f : Nat) (l u u' : Jahr) (g g' : Nat) (h : sechsWochen ≤ l.tage) :
    unselbstaendig hbg f l u g = unselbstaendig hbg f l u' g' := by
  unfold unselbstaendig grundlage179
  simp [h]

/-- Dauerte die Versicherung insgesamt kürzer als sechs Wochen, wird verglichen (Abs 4). -/
theorem unter_sechs_wochen_vergleichsperson (hbg f : Nat) (l u : Jahr) (g : Nat)
    (h1 : l.tage < sechsWochen) (h2 : g < sechsWochen) :
    unselbstaendig hbg f l u g = .vergleichsperson := by
  unfold unselbstaendig grundlage179
  have a : ¬ sechsWochen ≤ l.tage := by omega
  have b : ¬ sechsWochen ≤ g := by omega
  simp [a, b]

/-- Bei durchgehender Versicherung im ganzen Jahr (360 Tage) bleibt die Jahressumme unverändert. -/
theorem ganzes_jahr_unveraendert (l s : Nat) :
    hochrechnen { laufend := l, sonder := s, tage := 360 } = (l, s) := by
  unfold hochrechnen
  simp

/-- Ab 15 steigt der Betrag des § 181b mit dem Alter nie sinkend: Wer älter ist, hat nie weniger. -/
theorem schueler_monoton (a b x y : Nat) (ha : 15 ≤ a) (hab : a ≤ b)
    (hx : schueler2026 a = .betrag x) (hy : schueler2026 b = .betrag y) : x ≤ y := by
  unfold schueler2026 fest181bA_2026 fest181bB_2026 fest181bC_2026 at hx hy
  by_cases a1 : a < 18 <;> by_cases a2 : a < 24 <;> by_cases b1 : b < 18 <;> by_cases b2 : b < 24 <;>
    simp [a1, a2, b1, b2, show ¬ a < 15 by omega, show ¬ b < 15 by omega] at hx hy <;> omega

/-- Unter 15 Jahren nennt § 181b keinen Betrag. -/
theorem schueler_unter_15 (a : Nat) (h : a < 15) : schueler2026 a = .ermessen := by
  simp [schueler2026, h]

/-- Die Teilrente einer Bemessung ist nie höher als die Vollrente aus derselben Bemessung. -/
theorem rente_le_vollrente (b g : Nat) (h : g ≤ 100) :
    ∃ r, rente (.betrag b) g = some r ∧ r ≤ Versehrtenrente.vollrente b :=
  ⟨_, rfl, Versehrtenrente.teilrente_le_vollrente b g h⟩

/-! ## Beispiele (Nicht-Leerheit) -/

/-- Unfall 2026, ein Dienstnehmer mit durchgehender Versicherung 2025, 36 000 Euro laufend und
    6 000 Euro Sonderzahlungen: mal 1,027 sind es 36 972 und 6 162 Euro, zusammen 43 134 Euro; bei 30 v.
    H. Minderung eine Jahresrente von 8 626,80 Euro (862 680 Cent). -/
theorem dienstnehmer_beispiel :
    unselbstaendig hbgTag2025 anpassungsfaktor2026
      { laufend := 3600000, sonder := 600000, tage := 360 } { laufend := 0, tage := 0 } 360
      = .betrag 4313400 ∧
    rente (.betrag 4313400) 30 = some 862680 := by
  decide

/-- Alle drei Ausgänge: Betrag, Vergleichsperson, Ermessen. -/
example :
    unselbstaendig hbgTag2025 anpassungsfaktor2026
      { laufend := 3600000, tage := 360 } { laufend := 0, tage := 0 } 360 = .betrag 3697200 ∧
    unselbstaendig hbgTag2025 anpassungsfaktor2026
      { laufend := 0, tage := 0 } { laufend := 100000, tage := 20 } 20 = .vergleichsperson ∧
    schueler2026 12 = .ermessen := by
  decide

/-- Abs 2: Seit 1. Oktober 2025 versichert (90 Tage in 2025, 90 000 Cent je Monat Beitragsgrundlage,
    zusammen 270 000 Cent): hochgerechnet auf das Jahr 1 080 000 Cent. Abs 3: Im letzten Jahr nur
    20 Tage, insgesamt aber 100 Tage (davon 80 im Jahr des Unfalls, 240 000 Cent): hochgerechnet auf
    das Unfalljahr 1 080 000 Cent. -/
example :
    hochrechnen { laufend := 270000, tage := 90 } = (1080000, 0) ∧
    grundlage179 { laufend := 270000, tage := 90 } { laufend := 0, tage := 0 } 90
      = some (1080000, 0) ∧
    grundlage179 { laufend := 60000, tage := 20 } { laufend := 240000, tage := 80 } 100
      = some (1080000, 0) := by
  decide

/-- Schülerin, 16, Schulunfall 2026, 50 v. H. Minderung der Erwerbsfähigkeit: Grundlage 13 424,03
    Euro, Jahresrente 447 467 Cent (4 474,67 Euro, abgerundet). Mit 18 gilt lit b: 17 900,44 Euro,
    Rente 596 681 Cent. -/
theorem schuelerin_rente :
    schueler2026 16 = .betrag 1342403 ∧ rente (schueler2026 16) 50 = some 447467 ∧
    schueler2026 18 = .betrag 1790044 ∧ rente (schueler2026 18) 50 = some 596681 ∧
    schueler2026 24 = .betrag 2685014 ∧ rente (schueler2026 14) 50 = none := by
  decide

/-- Zusammenrechnung nach § 178 Abs 1 und § 181 Abs 5: Dienstverhältnis (laufend 20 000 Euro,
    hochgerechnet) und landwirtschaftlicher Betrieb (8 528,18 Euro nach Abs 2 Z 2): 28 528,18 Euro. -/
example : zusammenrechnung hbgTag2025 [2000000, fest2026 .bauernUebrige] 0 = 2852818 := by decide

/-- § 180: Eine 22jährige, die in der Lehre verunglückt: Nach dem voraussichtlichen Lehrabschluss gilt
    der Kollektivvertragsbetrag (30 000 Euro), vorher der tatsächliche (18 000 Euro); eine
    Unter-30jährige ohne Ausbildung bekommt den günstigeren (hier 25 000 gegen 20 000). -/
example :
    mitAusbildung hbgTag2025 true true true 3000000 1800000 = 3000000 ∧
    mitAusbildung hbgTag2025 true false true 3000000 1800000 = 1800000 ∧
    mitAusbildung hbgTag2025 false false true 2500000 2000000 = 2500000 ∧
    mitAusbildung hbgTag2025 false false false 2500000 2000000 = 2000000 := by
  decide

/-- Anpassungsfaktor 2027 (1,034): ein fester Betrag von 100 000 Cent ergäbe 103 400 Cent (nur als
    Rechenbeispiel; die Beträge 2027 stehen seit BGBl. II Nr. 386/2026 fest). -/
example : aufwerten anpassungsfaktor2027 100000 = 103400 := by decide

end AustrianLawLean.ASVG.BemessungUnfall

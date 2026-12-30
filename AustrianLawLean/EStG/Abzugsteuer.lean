import AustrianLawLean.KStG.Koerperschaftsteuer

/-!
# Abzugsteuer bei beschränkter Steuerpflicht: Satz, Bemessung, Haftung und Abgeltung (§§ 99 bis 102 EStG 1988)

Fassung: RIS, geltende Fassung vom 8. Dezember 2026 (Stichtag des Pakets 7. Dezember 2026), CC BY 4.0. Einkommensteuergesetz 1988
(EStG 1988, Gesetzesnummer 10004570) § 98 (`NOR40205210`), § 99 (`NOR40274901`), § 100 (`NOR40254931`), § 101 (`NOR40217581`), § 102
(`NOR40274903`); Körperschaftsteuergesetz 1988 (KStG 1988) § 24 in der Fassung ab 1. Jänner 2028 (`NOR40279876`; die geltende Fassung
`NOR40269397` hat keinen Abs 2a). § 99 und § 100 haben für 2027 keine andere Fassung; § 99 Abs 2 Z 2 enthält in der Fußnote den Wert für 2027,
der Betrag 2 463 Euro gilt für 2026. Die Bundesabgabenordnung § 204 (`NOR40246305`) regelt die Rundung.

Zitate:
* **§ 99 Abs 1 Z 1 bis 5 und 7 EStG (Auszug):** „Die Einkommensteuer beschränkt Steuerpflichtiger wird durch Steuerabzug erhoben
  (Abzugsteuer): 1. Bei Einkünften aus im Inland ausgeübter oder verwerteter selbständiger Tätigkeit als Schriftsteller, Vortragender,
  Künstler, Architekt, Sportler, Artist oder Mitwirkender an Unterhaltungsdarbietungen, wobei es gleichgültig ist, an wen die Vergütungen für
  die genannten Tätigkeiten geleistet werden.“ „4. Bei Aufsichtsratsvergütungen. 5. Bei Einkünften aus im Inland ausgeübter kaufmännischer
  oder technischer Beratung und bei Einkünften aus der Gestellung von Arbeitskräften zur inländischen Arbeitsausübung.“ „7. Bei Einkünften im
  Sinne des § 27 Abs. 2 Z 4, wenn die stille Beteiligung an einem inländischen Unternehmen besteht.“
* **§ 99 Abs 2 Z 1 EStG:** „Der Abzugsteuer unterliegt der volle Betrag der Einnahmen (Betriebseinnahmen) oder Gewinnanteile. Vom Schuldner
  übernommene Abzugsteuer unterliegt als weiterer Vorteil ebenfalls dem Steuerabzug.“
* **§ 99 Abs 2 Z 2 EStG:** „Mit den Einnahmen (Betriebseinnahmen) unmittelbar zusammenhängende Ausgaben (Betriebsausgaben oder Werbungskosten)
  können vom vollen Betrag der Einnahmen (Betriebseinnahmen) abgezogen werden, wenn sie ein in einem Mitgliedstaat der Europäischen Union oder
  Staat des Europäischen Wirtschaftsraumes ansässiger beschränkt Steuerpflichtiger vor dem Zufließen der Einkünfte dem Schuldner der Einkünfte
  schriftlich mitgeteilt hat. Ist der Empfänger der als Ausgaben geltend gemachten Beträge beschränkt steuerpflichtig und übersteigen die
  Ausgaben beim Empfänger den Betrag von 2 463 Euro (Anm. 1) , ist ein Abzug vom vollen Betrag der Einnahmen nicht zulässig, wenn die
  steuerliche Erfassung beim Empfänger zur inländischen Besteuerung nicht ausreichend sichergestellt ist.“ Fußnote: „gemäß BGBl. II Nr. 260/2026
  für 2027: 2 519 Euro“.
* **§ 100 Abs 1 EStG:** „Die Abzugsteuer gemäß § 99 beträgt 20%, bei Einkünften gemäß § 99 Abs. 1 Z 6 und 7 jedoch 27,5%. In den Fällen des
  § 99 Abs. 2 Z 2 beträgt die Abzugsteuer 20% von den zugeflossenen Einkünften, soweit diese einen Betrag von 20 000 Euro im Kalenderjahr nicht
  übersteigen; für den übersteigenden Teil beträgt die Abzugsteuer 25%.“
* **§ 100 Abs 1a EStG:** „Ist der Schuldner der Abzugsteuer (§ 100 Abs. 2 erster Satz) eine Körperschaft im Sinne des § 1 Abs. 1 des
  Körperschaftsteuergesetzes 1988, gilt Folgendes: 1. In den Fällen des § 99 Abs. 2 Z 2 beträgt die Abzugsteuer 24% für im Kalenderjahr 2023
  zugeflossene Einkünfte und 23% für ab dem Kalenderjahr 2024 zugeflossene Einkünfte. 2. In den Fällen des § 99 Abs. 1 Z 6 und 7 kann die
  Abzugsteuer in Höhe der Steuersätze gemäß Z 1 einbehalten werden.“
* **§ 100 Abs 2 und 3 EStG:** „Schuldner der Abzugsteuer ist der Empfänger der Einkünfte gemäß § 99 Abs. 1. Der Schuldner dieser Einkünfte (in
  den Fällen des § 99 Abs. 3 die zum Steuerabzug zugelassene Person) haftet für die Einbehaltung und Abfuhr der Steuerabzugsbeträge im Sinne
  des § 99.“ „Dem Empfänger der Einkünfte ist die Abzugsteuer ausnahmsweise vorzuschreiben, wenn 1. der Schuldner die geschuldeten Beträge
  nicht vorschriftsmäßig gekürzt hat und die Haftung nach Abs. 2 nicht oder nur erschwert durchsetzbar wäre oder 2. der Empfänger weiß, daß
  der Schuldner (in den Fällen des § 99 Abs. 3 die zum Steuerabzug zugelassene Person) die einbehaltene Abzugsteuer nicht vorschriftsmäßig
  abgeführt hat, und dies dem Finanzamt nicht unverzüglich mitteilt.“
* **§ 100 Abs 4 Z 1 und 2 EStG:** „Der Steuerabzug ist vom Schuldner vorzunehmen, 1. bei Einkünften im Sinne des § 99 Abs. 1 Z 1, 3, 4, 5 und
  7 in jenem Zeitpunkt, in dem sie dem Empfänger zufließen, 2. bei Einkünften im Sinne des § 99 Abs. 1 Z 2 am Tag nach Aufstellung des
  Jahresabschlusses, in dem der Gewinnanteil ermittelt wird“
* **§ 101 Abs 1 EStG (Auszug):** „Der Schuldner hat die innerhalb eines Kalendermonates gemäß § 99 einbehaltenen Steuerbeträge unter der
  Bezeichnung „Steuerabzug gemäß § 99 EStG“ spätestens am 15. Tag nach Ablauf des Kalendermonates an sein Finanzamt abzuführen.“
* **§ 102 Abs 1 EStG (Auszug):** „Zur Einkommensteuer sind zu veranlagen: 1. Einkünfte eines beschränkt Steuerpflichtigen, von denen kein
  Steuerabzug vom Arbeitslohn, vom Kapitalertrag oder nach den §§ 99 bis 101 vorzunehmen ist. 2. a) Steuerabzugspflichtige Einkünfte eines
  beschränkt Steuerpflichtigen, die – zu den Betriebseinnahmen eines inländischen Betriebes, – zu den Einkünften aus der Beteiligung an einem
  Unternehmen als stiller Gesellschafter oder – zu den Gewinnanteilen gemäß § 99 Abs. 1 Z 2 gehören.“ „3. Nicht unter Z 2 lit. b fallende
  lohnsteuerpflichtige Einkünfte oder Einkünfte, von denen eine Abzugsteuer nach § 99 Abs. 1 Z 1, 3, 4, 5, oder 6 zu erheben ist, über Antrag
  des beschränkt Steuerpflichtigen“ „Der Antrag kann innerhalb von fünf Jahren ab dem Ende des Veranlagungszeitraumes gestellt werden.“
  „Bei der Veranlagung der steuerabzugspflichtigen Einkünfte nach Z 2 und 3 sind die durch Steuerabzug einbehaltenen Beträge anzurechnen.“
* **§ 24 Abs 2 KStG (geltende Fassung):** „Die Körperschaftsteuer für Einkünfte, die dem Steuerabzug unterliegen, gilt bei beschränkt
  Steuerpflichtigen durch den Steuerabzug als abgegolten, außer es ergibt sich aus den Vorschriften des Einkommensteuergesetzes 1988, daß eine
  Veranlagung zu erfolgen hat.“
* **§ 24 Abs 2a KStG (ab 1. Jänner 2028):** „Die Körperschaftsteuer nicht unter § 7 Abs. 3 fallender unbeschränkt Steuerpflichtiger und
  beschränkt Steuerpflichtiger gemäß § 1 Abs. 3 Z 1, ausgenommen in den Fällen des § 99 Abs. 2 Z 1 des Einkommensteuergesetzes 1988, gilt nicht
  als abgegolten, wenn die abgezogenen Steuern niedriger sind als die auf die zugrunde liegenden Einkünfte entfallende Steuerschuld, die sich
  bei Anwendung von § 22 Abs. 1 im Rahmen der Veranlagung ergäbe.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Verwaltungspraxis (Richtlinie, kein Gesetz):** EStR 2000 Rz 8006 und 8007 (BMF-Findok, Fassung 24 ab 21. 4. 2026, GZ 2026-0.265.879; Abschnitt 30.2.2.4, Kapitelfassung ab 13. 3. 2024; abgerufen am 14. 12. 2026; Quelle: Bundesministerium für Finanzen, Findok):
* **EStR 2000 Rz 8006** (Register-Id `bmf-findok/estr-2000/rz-8006`): „Die Abzugsteuer gemäß § 99 EStG 1988 beträgt 20% der Einnahmen ohne Berücksichtigung von Ausgaben (Bruttobesteuerung).“ Und: „Für Einkünfte aus nicht öffentlich angebotenen Anteilen an Immobilienfonds (§ 99 Abs. 1 Z 6 EStG 1988) und Gewinnanteilen aus stillen Beteiligungen an inländischen Unternehmen (§ 99 Abs. 1 Z 7 EStG 1988) beträgt der Steuersatz jedoch 27,5%“. Verhältnis zum modellierten Gesetz (§ 100 Abs 1 und 1a EStG 1988, `NOR40254931`): **deckt** die Sätze 20 % und 27,5 %, die Nettobesteuerung mit 20 % bis 20 000 Euro und 25 % darüber (`steuerNettoStaffel`, `grenzeStaffel`) sowie den Satz von 23 % (24 % für 2023) bei einer Körperschaft als Empfänger (`satzKoerperschaftNetto`). Die Richtlinie sagt „Einkünfteempfänger“, wo § 100 Abs 1a vom Schuldner der Abzugsteuer spricht; nach § 100 Abs 2 erster Satz ist das der Empfänger der Einkünfte, die beiden Fassungen stimmen also überein.
* **EStR 2000 Rz 8007** (Register-Id `bmf-findok/estr-2000/rz-8007`): „Vom Schuldner übernommene Abzugsteuer unterliegt als weiterer Vorteil ebenfalls dem Steuerabzug.“ Aus dem Beispiel zur Bruttobesteuerung (10 000 Euro zugesichert, der Veranstalter trägt die Abzugsteuer): „beträgt diese rechnerisch 25% des ausbezahlten Betrages, nämlich 2.500 Euro“. Verhältnis zum modellierten Gesetz (§ 99 Abs 2 Z 1 Satz 2 EStG 1988, `NOR40274901`): **deckt** den Satz und das Beispiel: `hochgerechnet` rechnet `netto × 1000 / (1000 − Satz)`, bei 10 000 Euro netto und 20 % also 12 500 Euro und 2 500 Euro Abzugsteuer (`uebernommen_nie_weniger`). Das Beispiel zur Nettobesteuerung (4 000 Euro netto, 6 000 Euro Ausgaben, Abzugsteuer 1 000 Euro) ist nicht nachgerechnet.

## Rechtsprechung

Abgefragt: `ris.py judikatur "EStG 1988 §99" --gericht Vwgh` (44 Treffer, davon die einschlägigen unten).
* **VwGH Ra 2020/13/0089 (RS L01, ECLI:AT:VWGH:2021:RA2020130089.L01)**, im Wortlaut: »Die Steuerabzugstatbestände des § 99 Abs. 1 EStG 1988
  stellen eine besondere Form der Erhebung der Einkommensteuer dar und setzen daher eine Steuerpflicht nach § 98 EStG 1988 voraus«.
* **VwGH Ra 2020/13/0089 (RS L02, ECLI:AT:VWGH:2021:RA2020130089.L02)**, im Wortlaut: »Der Abzugsteuer unterliegt grundsätzlich der volle Betrag
  der Betriebseinnahmen (§ 99 Abs. 2 Z 1 EStG 1988; Bruttoabzugsbesteuerung). Eine Nettoabzugsbesteuerung - Besteuerung der Betriebseinnahmen
  abzüglich der damit unmittelbar zusammenhängenden Betriebsausgaben - ist nur unter näher genannten Voraussetzungen zulässig (§ 99 Abs. 2 Z 2
  EStG 1988).«
* **VwGH Ra 2020/13/0089 (RS L06, ECLI:AT:VWGH:2021:RA2020130089.L06)**, im Wortlaut: »Eine Anrechnung der durch Steuerabzug einbehaltenen
  Beträge im Rahmen der Veranlagung kommt nur insoweit in Betracht, als die Abzugsteuern eine Vorentrichtung der Einkommensteuer
  (Körperschaftsteuer) darstellen.«
* **VwGH Ra 2024/15/0034 (RS L05, ECLI:AT:VWGH:2025:RA2024150034.L05)**, im Wortlaut: »Die Abzugsteuer nach § 99 EStG 1988 stellt, gleich wie die
  Lohnsteuer oder die Kapitalertragsteuer, eine besondere Erhebungsform der Einkommen- bzw. Körperschaftsteuer dar. Welche der beiden Steuern
  zur Anwendung kommt, bestimmt sich dabei nach der Rechtsform des Primärschuldners (vgl. § 24 Abs. 2 und 3 KStG 1988).«
* **VwGH Ra 2020/15/0055 (RS L02, ECLI:AT:VWGH:2022:RA2020150055.L02)**, im Wortlaut: »Bei der Haftung nach § 100 Abs. 2 EStG 1988 für
  Steuerabzugsbeträge nach § 99 Abs. 1 Z 5 EStG 1988 aus der Gestellung von Arbeitskräften ist die Identität der Sache durch die Person des
  Gestellers und den Zeitraum, dem die Steuerabzugspflicht jeweils zugeordnet wird, festgelegt.«

Kein Praxisfall mit Beträgen: Die Rechtssätze nennen keine Zahlen.

## Befunde

* **Die Staffel des § 100 Abs 1 Satz 2 gilt für die Fälle des Nettoabzugs und hat keinen Sprung (`netto_staffel_monoton`,
  `netto_staffel_teilt`):** „In den Fällen des § 99 Abs. 2 Z 2“ meint die Nettoabzugsbesteuerung (Abzug der unmittelbar zusammenhängenden
  Ausgaben vom vollen Betrag; so nennt es auch VwGH Ra 2020/13/0089, RS L02), nicht die Gewinnanteile des § 99 Abs 1 Z 2. Dort beträgt die
  Abzugsteuer 20 % der zugeflossenen Einkünfte bis 20 000 Euro im Kalenderjahr und nur für den übersteigenden Teil 25 %, nicht für das Ganze. Die
  Gewinnanteile (Abs 1 Z 2) tragen ohne Nettoabzug den Satz von 20 % (`gewinnanteile_zwanzig`).
* **Ist der Empfänger eine Körperschaft, gilt in den Fällen des Nettoabzugs Abs 1a Z 1 (`koerperschaft_netto_ab_2024`):** 24 % für 2023, 23 % ab
  2024, ohne Staffel. Abs 1a sagt „Schuldner der Abzugsteuer (§ 100 Abs. 2 erster Satz)“; das ist nach Abs 2 erster Satz der Empfänger der
  Einkünfte, nicht der Schuldner der Vergütung. Für Jahre vor 2023 gibt das Modell kein Ergebnis (`none`, die Vorschrift nennt nur 2023 und ab 2024).
* **Bei Z 6 und 7 darf eine Körperschaft als Empfänger mit dem niedrigeren Satz einbehalten werden (`z67_koerperschaft_wahl`):** Abs 1a Z 2 sagt
  „kann“; das Modell nimmt die Wahl als Eingabe (`waehltNiedrigen`). Trifft bei Z 6 oder 7 zugleich der Nettoabzug zu, geht Satz 2 des Abs 1
  („In den Fällen des § 99 Abs. 2 Z 2“) dem Satz von 27,5 % vor (Lesart; der Wortlaut sagt nicht, welcher Satz bei einer Überschneidung gilt).
* **Übernommene Abzugsteuer erhöht die Bemessungsgrundlage (`uebernommen_nie_weniger`):** Wer vereinbart, dass der Schuldner die Steuer trägt,
  schuldet auf den hochgerechneten Betrag; `netto × 1000 / (1000 − Satz)`, kaufmännisch gerundet. Bei 20 % werden aus 80 000 Euro netto
  100 000 Euro brutto und 20 000 Euro Steuer.
* **Der Nettoabzug hängt an zwei Voraussetzungen (`ohne_mitteilung_brutto`, `netto_nie_mehr_als_brutto`):** EU- oder EWR-Ansässigkeit des
  Empfängers und schriftliche Mitteilung vor dem Zufließen. Fehlt eine, ist der volle Betrag die Bemessungsgrundlage. Die Betragsgrenze
  für den Abzug von Ausgaben beträgt 2 463 Euro (2026) und 2 519 Euro (2027); für andere Jahre gibt das Modell keinen Wert (`nettoGrenze`).
* **Z 2 und Z 7 sind immer zu veranlagen, die anderen nur auf Antrag (`z2_z7_pflicht`, `antrag_nur_bei`):** Nach § 102 Abs 1 Z 2 lit a und Z 3
  EStG; der Antrag ist bis fünf Jahre nach Ablauf des Veranlagungszeitraums möglich (`antragBis`). Gehören die Einkünfte zu den
  Betriebseinnahmen eines inländischen Betriebes, ist ebenfalls zu veranlagen.
* **Ab 2028 gilt die Abgeltung bei Körperschaften nur noch bei ausreichendem Abzug (`abgeltung_ab_2028`):** § 24 Abs 2a KStG nimmt der
  Körperschaft die Abgeltungswirkung, wenn die abgezogenen Steuern niedriger sind als die Steuer, die sich bei Veranlagung mit dem Satz des
  § 22 Abs 1 KStG ergäbe. Vor 2028 gilt § 24 Abs 2 KStG: abgegolten, außer die Veranlagung ist vorgeschrieben.
* **Lesart (Verweis in § 24 Abs 2a KStG):** Die Ausnahme „in den Fällen des § 99 Abs. 2 Z 1 des Einkommensteuergesetzes 1988“ liest das Modell
  als die Fälle der Bruttoabzugsbesteuerung (voller Betrag der Einnahmen, Abs 2 Z 1; so benennt VwGH Ra 2020/13/0089, RS L02, die Z 1, und
  § 100 Abs 1 und 1a sprechen von „den Fällen des § 99 Abs. 2 Z 2“ für den Nettoabzug); Abs 2a trifft danach die Fälle, in denen der Nettoabzug nach
  Z 2 angewendet wurde (`bruttoabzug`). Die Gegenlesart, die Ausnahme meine den Tatbestand § 99 Abs 1 Z 1 (Künstler, Vortragende und
  Ähnliche), ist nicht ausgeschlossen. Materialien und Rechtsprechung dazu gibt es nicht gefunden (Issue-Kandidat).
* **Die Vorschriften der Entlastung an der Quelle, die der VwGH in Ra 2020/13/0089 (RS L05, L08, L09) anwendet, sind aufgehoben:** § 5 Abs 1 Z 4
  und Abs 3 der DBA-Entlastungsverordnung (Gesetzesnummer 20004176, NOR40246888) sind durch BGBl. II Nr. 318/2022 aufgehoben (Anmerkung im
  RIS-Text). Die Rechtssätze zur Arbeitskräftegestellung werden deshalb hier nicht verwendet.

**Annahmen:** Beträge in Cent. Die Zuordnung der Einkünfte zu einem Tatbestand des § 99 Abs 1 ist Eingabe; ebenso, ob der Empfänger eine
Körperschaft im Sinn des § 1 Abs 1 KStG ist, ob er in der EU oder im EWR ansässig ist und ob die Mitteilung rechtzeitig war. Die Steuer wird nach
§ 204 Abs 2 BAO kaufmännisch auf Cent gerundet. Die Steuerschuld nach § 24 Abs 2a KStG verwendet die geltende Körperschaftsteuer-Berechnung des
Moduls `KStG.Koerperschaftsteuer` (ganze Cent, abgerundet) auf die übergebenen Einkünfte allein; die Staffel ab 1 Million Euro (24 %) trifft
nach dem Gesetz das ganze Einkommen des Jahres, nicht die einzelne Einkunft, und ist hier nicht abgebildet.

## Nicht modelliert

* § 102 Abs 1 Z 2 lit b EStG (Veranlagung lohnsteuerpflichtiger Einkünfte nach § 70 Abs 2 Z 1): Ab 1. Jänner 2027 (`NOR40282690`) kommt ein vierter Spiegelstrich dazu („ein Aktivitätsfreibetrag nach § 105a berücksichtigt wurde, aber die Voraussetzungen nicht vorlagen oder ein nicht zustehender Betrag berücksichtigt wurde“); die Beträge der lit b sind im Modell nicht abgebildet; den Spiegelstrich rechnet `Aktivitaetsfreibetrag.zuUnrechtBeruecksichtigt`.
* Die Abgrenzung der Tatbestände des § 99 Abs 1 (insbesondere „ausgeübt oder verwertet“, § 28 Abs 1 Z 3, Beratung, Gestellung), Z 6 (Immobilien
  bestimmter Gebilde), die Verordnung zur Gegenseitigkeit (§ 99 Abs 1a), die zugelassene juristische Person für Urheberrechte (§ 99 Abs 3),
  Doppelbesteuerungsabkommen, die DBA-Entlastungsverordnung und die Entlastung an der Quelle, die Rückerstattung und die Befreiung nach § 99a
  (Zinsen und Lizenzgebühren), der Zeitpunkt des Steuerabzugs nach § 100 Abs 4 Z 3 (Investmentgebilde), die Anmeldung (§ 101 Abs 3), die
  Aufzeichnungen (§ 101 Abs 2), die Veranlagungsvorschriften des § 102 Abs 2 und 3 (Betriebsausgaben, Sonderausgaben, Verlustabzug, Tarif) und die
  Einkünfte aus Kapitalvermögen mit Kapitalertragsteuer.

**Ab 1. Jänner 2027** (`NOR40282707`, § 124b Z 505): § 99 Abs 2 Z 2 nennt 2 519 Euro selbst (wie im Modell für 2027).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 98 bis 102 EStG 1988, § 24 Abs 2 und 2a KStG (Abzugsteuer bei beschränkter Steuerpflicht: Satz 20 und 27,5 Prozent, Staffel und Körperschaftssatz in den Fällen des Nettoabzugs, Nettoabzug, Haftung, Veranlagung, Abgeltung ab 2028), VwGH Ra 2020/13/0089, Ra 2024/15/0034, Ra 2020/15/0055 | `netto_staffel_monoton`, `netto_staffel_teilt`, `koerperschaft_netto_ab_2024`, `gewinnanteile_zwanzig`, `z67_koerperschaft_wahl`, `uebernommen_nie_weniger`, `ohne_mitteilung_brutto`, `netto_nie_mehr_als_brutto`, `z2_z7_pflicht`, `antrag_nur_bei`, `abgeltung_vor_2028`, `abgeltung_ab_2028`

namespace AustrianLawLean.EStG.Abzugsteuer

open AustrianLawLean.KStG.Koerperschaftsteuer

/-- § 204 Abs 1 und 2 BAO: kaufmännische Rundung eines Bruchs `z / n` auf ganze Einheiten: `(2 z + n) / (2 n)`. -/
def rundeKaufm (z n : Nat) : Nat := (2 * z + n) / (2 * n)

/-! ## Tatbestände (§ 99 Abs 1) -/

/-- § 99 Abs 1 Z 1 bis 7 EStG: die Fälle des Steuerabzugs. -/
inductive Tatbestand where
  /-- Z 1: selbständige Tätigkeit als Schriftsteller, Vortragender, Künstler, Architekt, Sportler, Artist oder Mitwirkender an Unterhaltungsdarbietungen. -/
  | kuenstler
  /-- Z 2: Gewinnanteile von Gesellschaftern einer ausländischen Gesellschaft, die an einer inländischen Personengesellschaft beteiligt ist. -/
  | gewinnanteile
  /-- Z 3: Einkünfte nach § 28 Abs 1 Z 3 (Überlassung von Rechten). -/
  | rechte
  /-- Z 4: Aufsichtsratsvergütungen. -/
  | aufsichtsrat
  /-- Z 5: kaufmännische oder technische Beratung, Gestellung von Arbeitskräften. -/
  | beratung
  /-- Z 6: Einkünfte nach § 98 Abs 1 Z 5 lit d aus Immobilien bestimmter Gebilde. -/
  | immobilien
  /-- Z 7: stille Beteiligung an einem inländischen Unternehmen. -/
  | stilleBeteiligung
  deriving DecidableEq, Repr

/-! ## Satz (§ 100 Abs 1 und 1a) -/

/-- § 100 Abs 1 Satz 1: der Satz in Tausendstel (200 sind 20 %), für alle Fälle ohne Nettoabzug. Z 6 und 7: 27,5 %. -/
def grundsatz (t : Tatbestand) : Nat :=
  if t = .immobilien ∨ t = .stilleBeteiligung then 275 else 200

/-- § 100 Abs 1a Z 1: der Satz in den Fällen des § 99 Abs 2 Z 2 (Nettoabzug), wenn der Empfänger eine Körperschaft ist: 24 % für 2023,
    23 % ab 2024; vorher `none`. Abs 1a Z 2 nennt dieselben Sätze für Z 6 und 7 (Wahl). -/
def satzKoerperschaftNetto (jahr : Nat) : Option Nat :=
  if jahr = 2023 then some 240 else if 2024 ≤ jahr then some 230 else none

/-- § 100 Abs 1 Satz 2: die Grenze von 20 000 Euro im Kalenderjahr, in Cent. -/
def grenzeStaffel : Nat := 2000000

/-- § 100 Abs 1 Satz 2: Steuer in den Fällen des § 99 Abs 2 Z 2 (Nettoabzug), wenn der Empfänger keine Körperschaft ist, in Cent: 20 % der
    zugeflossenen Einkünfte bis 20 000 Euro im Kalenderjahr (einschließlich der schon in diesem Jahr zugeflossenen Einkünfte `schon`), 25 % für
    den übersteigenden Teil; auf Cent gerundet. `zufluss` sind die Einkünfte nach Abzug der Ausgaben (siehe `bemessung`). -/
def steuerNettoStaffel (schon zufluss : Nat) : Nat :=
  let platz := grenzeStaffel - min schon grenzeStaffel
  let unten := min zufluss platz
  rundeKaufm (unten * 200 + (zufluss - unten) * 250) 1000

/-- Die Steuer in Cent aus der Bemessungsgrundlage `b`. Eingaben: ob der Nettoabzug nach § 99 Abs 2 Z 2 angewendet wurde (`nettoabzug`; dann
    gilt § 100 Abs 1 Satz 2 und Abs 1a Z 1, siehe `bemessung`), ob der Empfänger eine Körperschaft ist (Abs 1a), ob bei Z 6 und 7 und einer
    Körperschaft als Empfänger der niedrigere Satz gewählt wird (Abs 1a Z 2), und die schon im Jahr zugeflossenen Einkünfte beim Nettoabzug. Ohne
    Nettoabzug gilt der Satz des Abs 1 Satz 1 (20 %, bei Z 6 und 7 27,5 %); trifft der Nettoabzug mit Z 6 oder 7 zusammen, geht Satz 2 vor (Lesart).
    `none` beim Nettoabzug oder bei der Wahl und einer Körperschaft vor 2023 (nicht modelliert). -/
def steuer (jahr : Nat) (koerperschaft waehltNiedrigen nettoabzug : Bool) (schon : Nat) (t : Tatbestand) (b : Nat) : Option Nat :=
  if nettoabzug then
    if koerperschaft then (satzKoerperschaftNetto jahr).map (fun s => rundeKaufm (b * s) 1000)
    else some (steuerNettoStaffel schon b)
  else if koerperschaft ∧ waehltNiedrigen ∧ (t = .immobilien ∨ t = .stilleBeteiligung) then
    (satzKoerperschaftNetto jahr).map (fun s => rundeKaufm (b * s) 1000)
  else some (rundeKaufm (b * grundsatz t) 1000)

/-! ## Bemessung (§ 99 Abs 2) -/

/-- Eine Ausgabe, die vom Betrag abgezogen werden soll (§ 99 Abs 2 Z 2). -/
structure Ausgabe where
  /-- Der Betrag in Cent. -/
  betrag : Nat
  /-- Der Empfänger der Ausgabe ist beschränkt steuerpflichtig. -/
  empfaengerBeschraenkt : Bool
  /-- Die steuerliche Erfassung beim Empfänger zur inländischen Besteuerung ist ausreichend sichergestellt. -/
  erfassungSichergestellt : Bool
  deriving DecidableEq, Repr

/-- § 99 Abs 2 Z 2 Satz 2: Die Grenze für Ausgaben, die beim Empfänger zu prüfen sind: 2 463 Euro (2026), 2 519 Euro (2027, BGBl. II Nr. 260/2026),
    in Cent; für andere Jahre `none`. -/
def nettoGrenze (jahr : Nat) : Option Nat :=
  if jahr = 2026 then some 246300 else if jahr = 2027 then some 251900 else none

/-- § 99 Abs 2 Z 2 Satz 2: Eine Ausgabe ist abziehbar, außer der Empfänger ist beschränkt steuerpflichtig, die Ausgaben beim Empfänger
    übersteigen die Grenze `grenze` und die steuerliche Erfassung ist nicht ausreichend sichergestellt. -/
def abziehbar (grenze : Nat) (a : Ausgabe) : Bool :=
  !(a.empfaengerBeschraenkt && decide (grenze < a.betrag) && !a.erfassungSichergestellt)

/-- Summe der abziehbaren Ausgaben. -/
def abziehbareSumme (grenze : Nat) : List Ausgabe → Nat
  | [] => 0
  | a :: r => (if abziehbar grenze a then a.betrag else 0) + abziehbareSumme grenze r

/-- § 99 Abs 2 Z 1 und 2: Die Bemessungsgrundlage in Cent. Der Nettoabzug setzt voraus, dass der Empfänger in der EU oder im EWR ansässig ist
    und die Ausgaben vor dem Zufließen schriftlich mitgeteilt hat; sonst gilt der volle Betrag. Ein Abzug geht nicht unter null. -/
def bemessung (grenze : Nat) (euEwr mitgeteilt : Bool) (einnahmen : Nat) (ausgaben : List Ausgabe) : Nat :=
  if euEwr && mitgeteilt then einnahmen - abziehbareSumme grenze ausgaben else einnahmen

/-- § 99 Abs 2 Z 1 Satz 2: Wird die Abzugsteuer vom Schuldner übernommen, ist der Betrag auf `netto × 1000 / (1000 − Satz)` hochzurechnen
    (`satz` in Tausendstel, kaufmännisch gerundet). -/
def hochgerechnet (netto satz : Nat) : Nat := rundeKaufm (netto * 1000) (1000 - satz)

/-! ## Haftung (§ 100 Abs 2 und 3) und Abfuhr (§ 101 Abs 1) -/

/-- Wer die Abzugsteuer zu zahlen hat, wenn sie nicht ordnungsgemäß einbehalten wurde. -/
inductive Inanspruchnahme where
  /-- Der Schuldner der Einkünfte haftet (§ 100 Abs 2). -/
  | schuldnerHaftet
  /-- Dem Empfänger ist sie ausnahmsweise vorzuschreiben (§ 100 Abs 3). -/
  | empfaenger
  deriving DecidableEq, Repr

/-- § 100 Abs 3: Vorschreibung an den Empfänger, wenn Z 1 der Schuldner nicht vorschriftsmäßig gekürzt hat und die Haftung nicht oder nur
    erschwert durchsetzbar wäre, oder Z 2 der Empfänger weiß, dass die einbehaltene Steuer nicht abgeführt wurde, und das nicht unverzüglich
    mitteilt. Sonst haftet der Schuldner der Einkünfte. -/
def inanspruchnahme (nichtGekuerzt haftungErschwert weissNichtAbgefuehrt unverzueglichMitgeteilt : Bool) : Inanspruchnahme :=
  if (nichtGekuerzt && haftungErschwert) || (weissNichtAbgefuehrt && !unverzueglichMitgeteilt) then .empfaenger else .schuldnerHaftet

/-- § 101 Abs 1: Abfuhr bis zum 15. Tag nach Ablauf des Kalendermonats; das Ergebnis ist Jahr und Monat, in dem der 15. liegt. -/
def abfuhrMonat (jahr monat : Nat) : Nat × Nat :=
  if monat = 12 then (jahr + 1, 1) else (jahr, monat + 1)

/-! ## Veranlagung und Abgeltung (§ 102 EStG, § 24 KStG) -/

/-- Ob und wie der beschränkt Steuerpflichtige nach dem Steuerabzug zu veranlagen ist. -/
inductive Veranlagung where
  /-- Zwingend (§ 102 Abs 1 Z 2 lit a). -/
  | pflicht
  /-- Nur auf Antrag, sonst bleibt es beim Steuerabzug (§ 102 Abs 1 Z 3). -/
  | aufAntrag
  deriving DecidableEq, Repr

/-- § 102 Abs 1 Z 2 lit a und Z 3: Z 2 (Gewinnanteile) und Z 7 (stille Beteiligung) sowie Einkünfte, die zu den Betriebseinnahmen eines inländischen
    Betriebes gehören, sind zu veranlagen; die übrigen Fälle (Z 1, 3, 4, 5, 6) nur auf Antrag. -/
def veranlagung (t : Tatbestand) (inlandBetrieb : Bool) : Veranlagung :=
  if inlandBetrieb || t = .gewinnanteile || t = .stilleBeteiligung then .pflicht else .aufAntrag

/-- § 102 Abs 1 Z 3 Satz 3: Der Antrag kann bis zum Ablauf von fünf Jahren ab dem Ende des Veranlagungszeitraums (Kalenderjahr `jahr`)
    gestellt werden, also bis zum Ende des Kalenderjahres `jahr + 5`. -/
def antragBis (jahr : Nat) : Nat := jahr + 5

/-- § 24 Abs 2 und 2a KStG: Gilt die Körperschaftsteuer durch den Steuerabzug als abgegolten? Bis 2027: ja (soweit keine Veranlagung vorgeschrieben ist).
    Ab 2028 nicht, wenn die abgezogenen Steuern (`abgezogen`) niedriger sind als die Steuer auf die zugrunde liegenden Einkünfte nach § 22 Abs 1
    KStG; ausgenommen die Fälle von § 99 Abs 2 Z 1 EStG (Lesart: Bruttoabzug, `bruttoabzug`, siehe Befunde). `none`, wenn die Steuer nach
    § 22 Abs 1 KStG für das Jahr nicht modelliert ist (ab 2028 kommt das nicht vor). -/
def abgegolten (jahr : Nat) (bruttoabzug : Bool) (abgezogen einkuenfte : Nat) : Option Bool :=
  if jahr < 2028 then some true
  else match steuerJahr jahr einkuenfte with
    | some soll => some (bruttoabzug || decide (soll ≤ abgezogen))
    | none => none

/-! ## Beispiele (jeder Ausgang) -/

/-- Ohne Nettoabzug: Z 5 (Beratung) 100 000 Euro, 20 %: 20 000 Euro; Z 7 (stille Beteiligung) 100 000 Euro, 27,5 %: 27 500 Euro; Z 2 (Gewinnanteile)
    30 000 Euro: 20 %, also 6 000 Euro, auch bei einer Körperschaft als Empfänger (Abs 1a gilt nur in den Fällen des Nettoabzugs). -/
example :
    steuer 2026 false false false 0 .beratung 10000000 = some 2000000 ∧
    steuer 2026 false false false 0 .stilleBeteiligung 10000000 = some 2750000 ∧
    steuer 2026 false false false 0 .gewinnanteile 3000000 = some 600000 ∧
    steuer 2026 true false false 0 .gewinnanteile 3000000 = some 600000 := by decide

/-- Nettoabzug, Empfänger keine Körperschaft: 30 000 Euro zugeflossene Einkünfte (nach Abzug der Ausgaben): 20 % von 20 000 Euro und 25 % von
    10 000 Euro: 4 000 + 2 500 = 6 500 Euro. Wenn 15 000 Euro im Jahr schon zugeflossen sind: 20 % von 5 000 Euro und 25 % von 25 000 Euro:
    1 000 + 6 250 = 7 250 Euro. -/
example :
    steuer 2026 false false true 0 .beratung 3000000 = some 650000 ∧
    steuer 2026 false false true 1500000 .beratung 3000000 = some 725000 := by decide

/-- Nettoabzug, Körperschaft als Empfänger: 23 % ab 2024, 24 % für 2023, vorher nicht modelliert. -/
example :
    steuer 2026 true false true 0 .beratung 3000000 = some 690000 ∧
    steuer 2023 true false true 0 .beratung 3000000 = some 720000 ∧
    steuer 2022 true false true 0 .beratung 3000000 = none := by decide

/-- Z 6 und 7, Körperschaft als Empfänger: Wahl des niedrigeren Satzes (23 %). -/
example :
    steuer 2026 true true false 0 .immobilien 10000000 = some 2300000 ∧
    steuer 2026 true false false 0 .immobilien 10000000 = some 2750000 := by decide

/-- Nettoabzug: Ausgaben von 30 000 Euro bei EU-Ansässigkeit und rechtzeitiger Mitteilung mindern von 100 000 Euro auf 70 000 Euro; ohne
    Mitteilung oder bei Ansässigkeit in einem Drittstaat bleibt es bei 100 000 Euro; eine Ausgabe über der Grenze an einen nicht erfassten
    beschränkt Steuerpflichtigen ist nicht abziehbar. -/
example :
    bemessung 246300 true true 10000000 [⟨3000000, false, false⟩] = 7000000 ∧
    bemessung 246300 true false 10000000 [⟨3000000, false, false⟩] = 10000000 ∧
    bemessung 246300 false true 10000000 [⟨3000000, false, false⟩] = 10000000 ∧
    bemessung 246300 true true 10000000 [⟨3000000, true, false⟩] = 10000000 ∧
    bemessung 246300 true true 10000000 [⟨3000000, true, true⟩] = 7000000 ∧
    bemessung 246300 true true 10000000 [⟨246300, true, false⟩] = 9753700 := by decide

/-- Grenze des Nettoabzugs für 2026, 2027 und andere Jahre. -/
example : nettoGrenze 2026 = some 246300 ∧ nettoGrenze 2027 = some 251900 ∧ nettoGrenze 2025 = none := by decide

/-- Übernommene Abzugsteuer: 80 000 Euro netto bei 20 % werden 100 000 Euro brutto, die Steuer darauf beträgt 20 000 Euro. -/
example : hochgerechnet 8000000 200 = 10000000 ∧ rundeKaufm (hochgerechnet 8000000 200 * 200) 1000 = 2000000 := by decide

/-- Haftung: Normalfall Haftung des Schuldners der Einkünfte; die beiden Ausnahmen des Abs 3 gehen an den Empfänger. -/
example :
    inanspruchnahme false false false false = .schuldnerHaftet ∧
    inanspruchnahme true false false false = .schuldnerHaftet ∧
    inanspruchnahme true true false false = .empfaenger ∧
    inanspruchnahme false false true false = .empfaenger ∧
    inanspruchnahme false false true true = .schuldnerHaftet := by decide

/-- Abfuhr im Folgemonat, bei Dezember im Jänner des Folgejahres. -/
example : abfuhrMonat 2026 5 = (2026, 6) ∧ abfuhrMonat 2026 12 = (2027, 1) := by decide

/-- Veranlagung: Z 2 und Z 7 und Betriebseinnahmen eines inländischen Betriebes zwingend, die übrigen Fälle auf Antrag, bis fünf Jahre nach dem Ende
    des Veranlagungszeitraums. -/
example :
    veranlagung .gewinnanteile false = .pflicht ∧ veranlagung .stilleBeteiligung false = .pflicht ∧
    veranlagung .kuenstler true = .pflicht ∧ veranlagung .kuenstler false = .aufAntrag ∧
    veranlagung .immobilien false = .aufAntrag ∧ antragBis 2026 = 2031 := by decide

/-- Abgeltung bei Körperschaften: 2027 immer, 2028 nur bei ausreichendem Abzug (23 % von 100 000 Euro sind 23 000 Euro),
    in den Fällen des Bruttoabzugs (Lesart) immer. -/
example :
    abgegolten 2027 false 0 10000000 = some true ∧
    abgegolten 2028 false 2299999 10000000 = some false ∧
    abgegolten 2028 false 2300000 10000000 = some true ∧
    abgegolten 2028 true 0 10000000 = some true := by decide

/-! ## Sätze -/

/-- Hilfssatz: Die kaufmännische Rundung ist monoton im Zähler. -/
theorem rundeKaufm_monoton {z1 z2 : Nat} (n : Nat) (h : z1 ≤ z2) : rundeKaufm z1 n ≤ rundeKaufm z2 n := by
  unfold rundeKaufm
  exact Nat.div_le_div_right (by omega)

/-- Befund: Die Staffel des Nettoabzugs hat keinen Sprung: Mit dem Zufluss steigt die Steuer (schwach). -/
theorem netto_staffel_monoton (schon : Nat) {a b : Nat} (h : a ≤ b) : steuerNettoStaffel schon a ≤ steuerNettoStaffel schon b := by
  unfold steuerNettoStaffel
  apply rundeKaufm_monoton
  simp only [grenzeStaffel]
  omega

/-- Befund: Die Staffel teilt den Betrag: Bei einem Zufluss, der in den Raum bis 20 000 Euro passt, gilt nur der Satz von 20 %. -/
theorem netto_staffel_teilt (schon zufluss : Nat) (h : schon + zufluss ≤ grenzeStaffel) :
    steuerNettoStaffel schon zufluss = rundeKaufm (zufluss * 200) 1000 := by
  unfold steuerNettoStaffel
  simp only [grenzeStaffel] at h ⊢
  have h1 : min zufluss (2000000 - min schon 2000000) = zufluss := by omega
  simp only [h1, Nat.sub_self, Nat.zero_mul, Nat.add_zero]

/-- Befund: Ist der Empfänger eine Körperschaft, gilt in den Fällen des Nettoabzugs ab 2024 ein Satz von 23 %, ohne Staffel (§ 100 Abs 1a Z 1). -/
theorem koerperschaft_netto_ab_2024 (jahr schon b : Nat) (t : Tatbestand) (h : 2024 ≤ jahr) :
    steuer jahr true false true schon t b = some (rundeKaufm (b * 230) 1000) := by
  have h1 : jahr ≠ 2023 := by omega
  simp [steuer, satzKoerperschaftNetto, h1, h]

/-- Befund: Gewinnanteile (§ 99 Abs 1 Z 2) tragen ohne Nettoabzug den Satz von 20 %, auch bei einer Körperschaft als Empfänger; die Staffel und der
    Satz der Körperschaft des § 100 Abs 1 Satz 2 und Abs 1a Z 1 gelten nur in den Fällen des § 99 Abs 2 Z 2. (Definitionssatz, ausgewiesen: wertet die
    Definition aus, die Aussage steckt im Wortlaut und in der Definition.) -/
theorem gewinnanteile_zwanzig (jahr : Nat) (k w : Bool) (schon b : Nat) :
    steuer jahr k w false schon .gewinnanteile b = some (rundeKaufm (b * 200) 1000) := by
  simp [steuer, grundsatz]

/-- Befund: Bei Z 6 und 7 mit einer Körperschaft als Empfänger ist der niedrigere Satz nie höher als der Grundsatz von 27,5 % (die Wahl nützt oder
    ändert nichts); ab 2023 gibt es ein Ergebnis. -/
theorem z67_koerperschaft_wahl (jahr b : Nat) (t : Tatbestand) (ht : t = .immobilien ∨ t = .stilleBeteiligung) (hj : 2023 ≤ jahr) :
    ∃ x y, steuer jahr true true false 0 t b = some x ∧ steuer jahr true false false 0 t b = some y ∧ x ≤ y := by
  have hs : ∃ s, satzKoerperschaftNetto jahr = some s ∧ s ≤ 275 := by
    unfold satzKoerperschaftNetto
    by_cases h : jahr = 2023
    · exact ⟨240, by simp [h], by omega⟩
    · exact ⟨230, by simp [h, show 2024 ≤ jahr by omega], by omega⟩
  obtain ⟨s, hs1, hs2⟩ := hs
  have hg : grundsatz t = 275 := by simp [grundsatz, ht]
  refine ⟨rundeKaufm (b * s) 1000, rundeKaufm (b * 275) 1000, ?_, ?_, ?_⟩
  · simp [steuer, ht, hs1]
  · simp [steuer, hg]
  · exact rundeKaufm_monoton _ (Nat.mul_le_mul_left _ hs2)

/-- Befund: Übernommene Abzugsteuer macht den Betrag nie kleiner als den Nettobetrag (bei Satz unter 100 %). -/
theorem uebernommen_nie_weniger (netto satz : Nat) (h : satz < 1000) : netto ≤ hochgerechnet netto satz := by
  unfold hochgerechnet rundeKaufm
  have h1 : 0 < 1000 - satz := by omega
  apply (Nat.le_div_iff_mul_le (by omega)).2
  have : netto * (2 * (1000 - satz)) ≤ 2 * (netto * 1000) := by
    have : (2 * (1000 - satz)) ≤ 2 * 1000 := by omega
    calc netto * (2 * (1000 - satz)) ≤ netto * (2 * 1000) := Nat.mul_le_mul_left _ this
      _ = 2 * (netto * 1000) := Nat.mul_left_comm netto 2 1000
  omega

/-- Befund: Ohne EU- oder EWR-Ansässigkeit oder ohne rechtzeitige Mitteilung ist der volle Betrag die Bemessungsgrundlage. (Definitionssatz, ausgewiesen: wertet die Definition aus, die Aussage steckt im Wortlaut und in der Definition.) -/
theorem ohne_mitteilung_brutto (grenze : Nat) (euEwr mitgeteilt : Bool) (e : Nat) (as : List Ausgabe)
    (h : ¬ (euEwr = true ∧ mitgeteilt = true)) : bemessung grenze euEwr mitgeteilt e as = e := by
  unfold bemessung
  by_cases h1 : euEwr = true
  · have h2 : mitgeteilt = false := by
      cases hm : mitgeteilt
      · rfl
      · exact absurd ⟨h1, hm⟩ h
    simp [h1, h2]
  · simp [Bool.eq_false_iff.2 h1]

/-- Befund: Die Bemessungsgrundlage ist nie höher als der volle Betrag. (Definitionssatz, ausgewiesen: wertet die Definition aus, die Aussage steckt im Wortlaut und in der Definition.) -/
theorem netto_nie_mehr_als_brutto (grenze : Nat) (euEwr mitgeteilt : Bool) (e : Nat) (as : List Ausgabe) :
    bemessung grenze euEwr mitgeteilt e as ≤ e := by
  unfold bemessung
  split <;> omega

/-- Befund: Die Tatbestände Z 2 (Gewinnanteile) und Z 7 (stille Beteiligung) des § 99 Abs 1 sind immer zu veranlagen (§ 102 Abs 1 Z 2 lit a). (Definitionssatz, ausgewiesen: wertet die Definition aus, die Aussage steckt im Wortlaut und in der Definition.) -/
theorem z2_z7_pflicht (b : Bool) : veranlagung .gewinnanteile b = .pflicht ∧ veranlagung .stilleBeteiligung b = .pflicht := by
  simp [veranlagung]

/-- Befund: Auf Antrag und nur auf Antrag veranlagt wird bei den Tatbeständen Z 1, 3, 4, 5, 6, soweit die Einkünfte nicht zu den Betriebseinnahmen
    eines inländischen Betriebes gehören. (Definitionssatz, ausgewiesen: wertet die Definition aus, die Aussage steckt im Wortlaut und in der Definition.) -/
theorem antrag_nur_bei (t : Tatbestand) (b : Bool) (h : veranlagung t b = .aufAntrag) :
    b = false ∧ t ≠ .gewinnanteile ∧ t ≠ .stilleBeteiligung := by
  unfold veranlagung at h
  by_cases h1 : (b || decide (t = .gewinnanteile) || decide (t = .stilleBeteiligung)) = true
  · simp [h1] at h
  · simp only [Bool.or_eq_true, decide_eq_true_eq, not_or] at h1
    exact ⟨by simpa using h1.1.1, h1.1.2, h1.2⟩

/-- Befund: Bis einschließlich 2027 gilt die Körperschaftsteuer durch den Steuerabzug als abgegolten. (Definitionssatz, ausgewiesen: wertet die Definition aus, die Aussage steckt im Wortlaut und in der Definition.) -/
theorem abgeltung_vor_2028 (jahr : Nat) (h : jahr < 2028) (k : Bool) (a e : Nat) : abgegolten jahr k a e = some true := by
  simp [abgegolten, h]

/-- Befund: Ab 2028 gilt die Abgeltung nicht, wenn der Abzug niedriger ist als die Steuer nach § 22 Abs 1 KStG (und kein Bruttoabzug vorliegt, Lesart). (Definitionssatz, ausgewiesen: wertet die Definition aus, die Aussage steckt im Wortlaut und in der Definition.) -/
theorem abgeltung_ab_2028 (jahr abgezogen einkuenfte soll : Nat) (h : 2028 ≤ jahr)
    (hs : steuerJahr jahr einkuenfte = some soll) (hl : abgezogen < soll) : abgegolten jahr false abgezogen einkuenfte = some false := by
  have h1 : ¬ jahr < 2028 := by omega
  have h2 : ¬ soll ≤ abgezogen := by omega
  simp [abgegolten, h1, hs, h2]

end AustrianLawLean.EStG.Abzugsteuer

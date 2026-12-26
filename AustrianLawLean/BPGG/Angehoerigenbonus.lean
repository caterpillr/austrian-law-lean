import AustrianLawLean.AVG.Fristen
import AustrianLawLean.BPGG.Anpassung
import AustrianLawLean.BPGG.AnrechnungRuhenRueckforderung
import AustrianLawLean.BPGG.Entscheidungstraeger
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Angehörigenbonus für pflegende nahe Angehörige (§§ 21g, 21h BPGG)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, BPGG (Gesetzesnummer `10008859`): § 21g (`NOR40277593`), § 21h (`NOR40277594`).

Das Modul erfasst den Angehörigenbonus: den monatlichen Bonus für nahe Angehörige, die eine Person mit Pflegegeld mindestens der Stufe 4 zu Hause pflegen und dafür in der Pensionsversicherung selbst- oder weiterversichert sind (§ 21g), und den Bonus für die übrigen pflegenden nahen Angehörigen, der zusätzlich eine Pflegedauer von mindestens einem Jahr und eine Einkommensgrenze verlangt (§ 21h). Der Betrag wird jährlich mit dem Anpassungsfaktor des § 108f ASVG vervielfacht und auf volle 10 Cent gerundet; das Modell rechnet ihn mit den Bausteinen von `AustrianLawLean.BPGG.Anpassung` (die Faktoren stehen dort). Die Einkommensgrenze wird mit der Aufwertungszahl (§ 108a ASVG) vervielfacht; ihre Werte für 2025 und 2026 nennt der Gesetzestext in der Anmerkung und sind hier Parameter. Die Zuständigkeiten der Entscheidungsträger stehen in `AustrianLawLean.BPGG.Entscheidungstraeger`, die Pflegegeldstufen in `AustrianLawLean.BPGG.Pflegegeld`.

Zitate:
* **§ 21g BPGG:**
  * § 21g Abs 1: „Personen, die einen nahen Angehörigen oder eine nahe Angehörige mit Anspruch auf Pflegegeld zumindest in Höhe der Stufe 4 nach § 5 dieses Gesetzes in häuslicher Umgebung pflegen und sich aufgrund dieser Tätigkeit gemäß § 18a oder § 18b ASVG in der Pensionsversicherung selbstversichert haben oder gemäß § 77 Abs. 6 ASVG, § 28 Abs. 6 BSVG oder § 33 Abs. 9 GSVG in der Pensionsversicherung weiterversichert haben, gebührt der Angehörigenbonus monatlich in Höhe von 125 Euro … .“
  * § 21g Abs 2 Satz 1: „Der Angehörigenbonus ist von Amts wegen bei Vorliegen der Voraussetzungen gem. Abs. 1 höchstens für ein Jahr rückwirkend jedoch frühestens ab 1. Juli 2023 an die anspruchsberechtigte Person durch den für die Selbstversicherung nach § 18a oder § 18b ASVG bzw. den für die Weiterversicherung gemäß § 77 Abs. 6 ASVG, § 28 Abs. 6 BSVG oder § 33 Abs. 9 GSVG zuständigen Entscheidungsträger zur Auszahlung zu bringen.“
  * § 21g Abs 2 Satz 2: „In jenen Fällen, in denen sowohl eine Selbstversicherung in der Pensionsversicherung nach § 18a oder § 18b ASVG, als auch eine Weiterversicherung in der Pensionsversicherung nach § 77 Abs. 6 ASVG, § 28 Abs. 6 BSVG oder § 33 Abs. 9 GSVG vorliegt, gebührt der Angehörigenbonus nur einmal.“
  * § 21g Abs 3 Satz 1: „Über die Gewährung oder Entziehung des Angehörigenbonus entscheidet der jeweils zuständige Entscheidungsträger nach Abs. 2 mittels Bescheid.“
  * § 21g Abs 3 Satz 2: „In jenen Fällen, in denen sowohl eine Selbstversicherung in der Pensionsversicherung nach § 18a oder § 18b ASVG, als auch eine Weiterversicherung in der Pensionsversicherung nach § 77 Abs. 6 ASVG, § 28 Abs. 6 BSVG oder § 33 Abs. 9 GSVG vorliegt, richtet sich die Zuständigkeit nach der Selbstversicherung.“
  * § 21g Abs 3 Satz 3: „Die Zuständigkeit zur Gewährung des Angehörigenbonus wird durch eine später erworbene zusätzliche Selbstversicherung in der Pensionsversicherung nach § 18a oder § 18b ASVG nicht berührt.“
  * § 21g Abs 3a Satz 1: „Der Anspruch auf Angehörigenbonus endet mit dem Ende des Kalendermonats, in dem“
  * § 21g Abs 3a Z 1: „die Selbstversicherung gemäß § 18a oder § 18b ASVG oder die Weiterversicherung gemäß § 77 Abs. 6 ASVG, § 28 Abs. 6 BSVG oder § 33 Abs. 9 GSVG für die Pflege der pflegebedürftigen Person nach Abs. 1 endet,“
  * § 21g Abs 3a Z 2: „der Anspruch der pflegebedürftigen Person nach Abs. 1 auf Pflegegeld ab der Stufe 4 endet,“
  * § 21g Abs 3a Z 3: „die sonstigen Voraussetzungen gemäß Abs. 1 wegfallen,“
  * § 21g Abs 3a Z 4: „die pflegebedürftige Person nach Abs. 1 verstirbt.“
  * § 21g Abs 4: „Die Entscheidungsträger sind ermächtigt, die für die Durchführung des nach Abs. 1 gewährten Angehörigenbonus in Abs. 5 angeführten, personenbezogenen Daten zu verarbeiten.“
  * § 21g Abs 5 Satz 1: „Im Zuge der Vollziehung dürfen folgende Datenarten verarbeitet werden:“
  * § 21g Abs 5 Z 1 Satz 1: „personenbezogene Daten der pflegebedürftigen Person:“
  * § 21g Abs 5 Z 1 lit a: „Name,“
  * § 21g Abs 5 Z 1 lit b: „Sozialversicherungsnummer,“
  * § 21g Abs 5 Z 1 lit c: „Geburtsdatum,“
  * § 21g Abs 5 Z 1 lit d: „Geschlecht,“
  * § 21g Abs 5 Z 1 lit e: „Pflegegeldstufe;“
  * § 21g Abs 5 Z 2 Satz 1: „personenbezogene Daten der pflegenden Angehörigen:“
  * § 21g Abs 5 Z 2 lit a: „Name,“
  * § 21g Abs 5 Z 2 lit b: „Sozialversicherungsnummer,“
  * § 21g Abs 5 Z 2 lit c: „Geburtsdatum,“
  * § 21g Abs 5 Z 2 lit d: „Geschlecht,“
  * § 21g Abs 5 Z 2 lit e: „Adresse,“
  * § 21g Abs 5 Z 2 lit f: „Verwandtschaftsverhältnis zur pflegebedürftigen Person,“
  * § 21g Abs 5 Z 2 lit g: „Vorliegen einer Selbstversicherung in der Pensionsversicherung gem. § 18a oder § 18b ASVG oder einer Weiterversicherung in der Pensionsversicherung gem. § 77 Abs. 6 ASVG, § 28 Abs. 6 BSVG oder § 33 Abs. 9 GSVG,“
  * § 21g Abs 5 Z 2 lit h: „Kontodaten.“
  * § 21g Abs 6: „Die Entscheidungsträger sind ermächtigt, die in Abs. 5 Z 1 angeführten Datenarten der pflegebedürftigen Person im Einzelfall zur Feststellung eines Anspruches nach Abs. 1 aus der Anwendung Pflegegeldinformation – PFIF des Dachverbandes der Sozialversicherungsträger abzufragen.“
  * § 21g Abs 7: „Der Angehörigenbonus gilt nicht als Einkommen im Sinne von bundesgesetzlichen Vorschriften und ist unpfändbar und unverpfändbar.“
  * § 21g Abs 8: „§ 9 Abs. 3 erster Satz, § 10 auch iVm § 39 ASVG, § 19 GSVG und § 17 BSVG, § 11, § 17 Abs. 2, § 18 Abs. 4, § 21, § 23, § 24, § 26 und § 27 Abs. 5 sind sinngemäß anzuwenden.“
  * § 21g Abs 9 Satz 1: „Der in Abs. 1 genannte Betrag ist mit Wirkung vom 1. Jänner 2025 und in der Folge mit Wirkung vom 1. Jänner jeden Jahres mit dem Anpassungsfaktor (§ 108f ASVG) zu vervielfachen und auf volle 10 Cent zu runden.“
  * § 21g Abs 9 Satz 2: „Der Vervielfachung sind die für das jeweils vorangegangene Jahr ermittelten und gerundeten Beträge zugrunde zu legen.“
  * § 21g Abs 9 Satz 3: „Der Bundesminister für Soziales, Gesundheit, Pflege und Konsumentenschutz hat den sich ergebenden Betrag für jedes Jahr durch Verordnung festzustellen.“
  * § 21g Abs 9 Satz 4: „Diese Verordnung kann auch rückwirkend in Kraft gesetzt werden.“
  * § 21g Abs 9 Satz 5: „(______________ Anm. 1: gemäß BGBl. II Nr. 417/2024 für 2025: 130,80 € gemäß BGBl. II Nr. 263/2025 für 2026: 134,30 €)“
* **§ 21h BPGG:**
  * § 21h Abs 1 Satz 1: „Personen, die einen nahen Angehörigen oder eine nahe Angehörige mit Anspruch auf Pflegegeld zumindest in Höhe der Stufe 4 nach § 5 dieses Gesetzes in häuslicher Umgebung seit mindestens einem Jahr überwiegend pflegen und keinen Anspruch auf einen Angehörigenbonus nach § 21g dieses Gesetzes haben, gebührt der Angehörigenbonus monatlich in Höhe von 125 Euro … .“
  * § 21h Abs 1 Satz 2: „Der Angehörigenbonus kann aufgrund eines Pflegefalles nur einem pflegenden nahen Angehörigen zuerkannt werden.“
  * § 21h Abs 1 Satz 3: „Einem pflegenden Angehörigen kann der Angehörigenbonus nur aufgrund eines Pflegefalls zuerkannt werden.“
  * § 21h Abs 2 Satz 1: „Der Anspruch nach Abs. 1 besteht nur, wenn“
  * § 21h Abs 2 Z 1: „der nahe Angehörige oder die nahe Angehörige die Person mit Anspruch auf Pflegegeld seit mindestens einem Jahr vor dem Beginn des Anspruchs auf den Angehörigenbonus überwiegend gepflegt hat und in diesem Zeitraum ein Anspruch auf Pflegegeld zumindest in Höhe der Stufe 4 bestanden hat und“
  * § 21h Abs 2 Z 2 Satz 1: „das monatliche Netto-Jahresdurchschnittseinkommen des nahen Angehörigen oder der nahen Angehörigen im Kalenderjahr, welches der Antragstellung vorangeht, einen Betrag von 1.500 Euro … pro Monat nicht übersteigt.“
  * § 21h Abs 2 Z 2 Satz 2: „Für die Ermittlung der Höhe dieses Einkommens ist der § 264 Abs. 5 ASVG sinngemäß anzuwenden und vom Jahresbruttoeinkommen die einbehaltenen SV-Beiträge, Kammerumlage, Wohnbauförderung und die insgesamt einbehaltene Lohnsteuer oder die Einkommensteuer in Abzug zu bringen.“
  * § 21h Abs 2 Z 2 Satz 3: „Als monatliches Netto-Jahresdurchschnittseinkommen gilt ein Zwölftel des so ermittelten Betrages.“
  * § 21h Abs 2 Z 2 Satz 4: „Der Nachweis ist durch den letzten rechtskräftigen Einkommensteuerbescheid, durch Lohnzettel, eine Einnahmen-Ausgaben-Rechnung, eine Einkommensteuererklärung, eine wahrheitsgemäße Erklärung über das Einkommen oder durch Bestätigungen der, die Einkommen auszahlenden Stellen, zu erbringen.“
  * § 21h Abs 3: „Der Angehörigenbonus ist auf Antrag bei Vorliegen der Voraussetzungen gem. Abs. 1 und 2 ein Jahr rückwirkend gerechnet ab dem auf die Antragstellung folgenden Monat, frühestens ab 1. Juli 2023, an die anspruchsberechtigte Person durch den zuständigen Entscheidungsträger zur Auszahlung zu bringen, sofern die Voraussetzungen gem. Abs. 1 und 2 am auf die Antragstellung folgenden Monatsersten noch vorliegen.“
  * § 21h Abs 4: „Über die Gewährung, Entziehung oder Ablehnung des Angehörigenbonus entscheidet der jeweils für das Pflegegeld der gepflegten Person zuständige Entscheidungsträger mittels Bescheid.“
  * § 21h Abs 5: „Die zuständigen Entscheidungsträger sind ermächtigt, die für die Durchführung der nach Abs. 1 gewährten Zuwendung in Abs. 6 angeführten, personenbezogenen Daten zu verarbeiten.“
  * § 21h Abs 6 Satz 1: „Im Zuge der Vollziehung dürfen folgende Datenarten verarbeitet werden:“
  * § 21h Abs 6 Z 1 Satz 1: „personenbezogene Daten der pflegebedürftigen Person:“
  * § 21h Abs 6 Z 1 lit a: „Name,“
  * § 21h Abs 6 Z 1 lit b: „Sozialversicherungsnummer,“
  * § 21h Abs 6 Z 1 lit c: „Geburtsdatum,“
  * § 21h Abs 6 Z 1 lit d: „Geschlecht,“
  * § 21h Abs 6 Z 1 lit e: „Pflegegeldstufe und Pflegebedarf (§§ 32 und 33),“
  * § 21h Abs 6 Z 1 lit f: „Adresse;“
  * § 21h Abs 6 Z 2 Satz 1: „personenbezogene Daten des pflegenden nahen Angehörigen oder der pflegenden nahen Angehörigen:“
  * § 21h Abs 6 Z 2 lit a: „Name,“
  * § 21h Abs 6 Z 2 lit b: „Sozialversicherungsnummer,“
  * § 21h Abs 6 Z 2 lit c: „Geburtsdatum,“
  * § 21h Abs 6 Z 2 lit d: „Geschlecht,“
  * § 21h Abs 6 Z 2 lit e: „Adresse,“
  * § 21h Abs 6 Z 2 lit f: „Verwandtschaftsverhältnis zur pflegebedürftigen Person,“
  * § 21h Abs 6 Z 2 lit g: „Netto-Jahresdurchschnittseinkommen und monatliche Nettoeinkommen; Bruttoeinkommen und einbehaltene SV-Beiträge, Kammerumlage, Wohnbauförderung sowie die insgesamt einbehaltene Lohnsteuer oder die Einkommensteuer,“
  * § 21h Abs 6 Z 2 lit h: „Kontodaten,“
  * § 21h Abs 6 Z 2 lit i: „Vorliegen eines Angehörigenbonus nach § 21g BPGG,“
  * § 21h Abs 6 Z 2 lit j: „Pflegegeldstufe und Pflegebedarf (§§ 32 und 33).“
  * § 21h Abs 7: „Die zuständigen Entscheidungsträger sind ermächtigt, die in Abs. 6 Z 1 lit a bis e angeführten Datenarten im Einzelfall aus der Anwendung Pflegegeldinformation – PFIF des Dachverbandes der Sozialversicherungsträger und für die in Abs. 6 Z 2 angeführten Datenarten im Einzelfall aus anderen Datenbanken des Dachverbandes der Sozialversicherungsträger, abzufragen.“
  * § 21h Abs 8: „Der Angehörigenbonus gilt nicht als Einkommen im Sinne von bundesgesetzlichen Vorschriften und ist unpfändbar und unverpfändbar.“
  * § 21h Abs 9: „Ein Wegfall der Voraussetzungen gemäß Abs. 1 und 2 ist dem zuständigen Entscheidungsträger binnen 4 Wochen zu melden und führt zu einer Entziehung des Angehörigenbonus durch den zuständigen Entscheidungsträger.“
  * § 21h Abs 9a Satz 1: „Der Anspruch auf Angehörigenbonus endet mit dem Ende des Kalendermonats,“
  * § 21h Abs 9a Z 1: „der vor dem Beginn des Anspruches des pflegenden nahen Angehörigen oder der pflegenden nahen Angehörigen auf Angehörigenbonus nach § 21g dieses Gesetzes liegt,“
  * § 21h Abs 9a Z 2: „der vor dem Beginn des gemäß § 48g Abs. 9 dieses Gesetzes vorrangigen Anspruches auf Angehörigenbonus nach § 21g dieses Gesetzes für die pflegebedürftige Person nach Abs. 1 liegt,“
  * § 21h Abs 9a Z 3: „in dem der Anspruch der pflegebedürftigen Person nach Abs. 1 auf Pflegegeld ab der Stufe 4 endet,“
  * § 21h Abs 9a Z 4: „in dem die Pflege der pflegebedürftigen Person nach Abs. 1 in häuslicher Umgebung endet,“
  * § 21h Abs 9a Z 5: „in dem die überwiegende Pflege der pflegebedürftigen Person nach Abs. 1 endet,“
  * § 21h Abs 9a Z 6: „in dem eine der sonstigen Voraussetzungen gemäß Abs. 1 und 2 Z 1 wegfällt,“
  * § 21h Abs 9a Z 7: „in dem nach der Gewährung festgestellt wird, dass die Einkommensgrenze gemäß Abs. 2 Z 2 in einem vorangegangenen Kalenderjahr überschritten wurde,“
  * § 21h Abs 9a Z 8: „in dem die pflegebedürftige Person nach Abs. 1 verstirbt.“
  * § 21h Abs 10: „§ 9 Abs. 3 erster Satz, § 10, § 11, § 17 Abs. 2, § 18 Abs. 4, § 21, § 23, § 24, § 25 Abs. 1, § 26 und § 27 Abs. 5 sind sinngemäß anzuwenden.“
  * § 21h Abs 11 Satz 1: „Der in Abs. 2 Z 2 genannte Betrag ist mit Wirkung vom 1. Jänner 2025 und in der Folge mit Wirkung vom 1. Jänner jeden Jahres mit der Aufwertungszahl (§ 108a ASVG), der in Abs. 1 genannte Betrag ist mit Wirkung vom 1. Jänner 2025 und in der Folge mit Wirkung vom 1. Jänner jeden Jahres mit dem Anpassungsfaktor (§ 108f ASVG) zu vervielfachen und auf volle 10 Cent zu runden.“
  * § 21h Abs 11 Satz 2: „Der Vervielfachung sind die für das jeweils vorangegangene Jahr ermittelten und gerundeten Beträge zugrunde zu legen.“
  * § 21h Abs 11 Satz 3: „Der Bundesminister für Soziales, Gesundheit, Pflege und Konsumentenschutz hat die sich ergebenden Beträge für jedes Jahr durch Verordnung festzustellen.“
  * § 21h Abs 11 Satz 4: „Diese Verordnung kann auch rückwirkend in Kraft gesetzt werden.“
  * § 21h Abs 11 Satz 5: „(______________ Anm. 1: gemäß BGBl. II Nr. 417/2024 für 2025: 130,80 € gemäß BGBl. II Nr. 263/2025 für 2026: 134,30 € Anm. 2: für 2025: 1 594,50 € für 2026: 1 710,90 €)“

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 21g (0 Treffer), § 21h (2 Treffer). Nicht abgefragt: VwGH und VfGH. Rechtssätze im Wortlaut:
* § 21h, OGH **RS0142813** (`ECLI:AT:OGH0002:2025:RS0142813`, 10ObS132/25x; 10ObS114/25z; 2025-12-09): »Der Anspruch auf Angehörigenbonus nach § 21h BPGG entsteht, wenn die übrigen Voraussetzungen des § 21h Abs 1 und 2 BPGG erfüllt sind, mit Ablauf des Jahreszeitraums nach § 21h Abs 2 Z 1 BPGG und gebührt dann für Zeiträume vor oder nach dem Ablauf des Jahreszeitraums, sofern in diesen Zeiträumen die Voraussetzungen des § 21h Abs 1 und 2 BPGG vorlagen bzw vorliegen. Für solche Zeiträume gebührt der Angehörigenbonus maximal ein Jahr rückwirkend, gerechnet ab dem auf die Antragstellung folgenden Monat und frühestens ab 1. 7. 2023. § 21h Abs 1 Satz 1 BPGG ist nicht dahin auszulegen, dass die Pflege im Sinn dieser Bestimmung noch im Zeitpunkt der Antragstellung aufrecht sein muss.« Einordnung: Das Modell folgt dem Rechtssatz: Die Pflege muss bei der Antragstellung nicht mehr aufrecht sein, und der Bonus gebührt höchstens ein Jahr rückwirkend ab dem Monat nach der Antragstellung (`erstenMonatH`, Spannung unten).
* § 21h, OGH **RS0143682** (`ECLI:AT:OGH0002:2026:RS0143682`, 10ObS139/25a; 2026-02-11): »Dem Gerichtshof der Europäischen Union wird gemäß Art 267 AEUV folgende Frage zur Vorabentscheidung vorgelegt: Stehen Art 5 lit b VO 883/2004 und Art 7 VO 883/2004 der Anwendung einer nationalen Rechtsvorschrift wie § 21h BPGG entgegen, die den Anspruch einer in Österreich unselbständig erwerbstätigen Person, die mit dem pflegebedürftigen Kind und dem in Deutschland erwerbstätigen Vater des Kindes in Deutschland wohnt, auf eine für die Pflege des pflegebedürftigen Kindes gebührende Geldleistung davon abhängig macht, dass die pflegebedürftige Person Anspruch auf Pflegegeld nach österreichischem Recht hat, der wiederum voraussetzt, dass die pflegebedürftige Person ihren gewöhnlichen Aufenthalt in Österreich hat?« Einordnung: Vorlagefrage an den Gerichtshof der Europäischen Union; sie entscheidet nichts. Das Modell lässt die unionsrechtliche Frage (Koordinierungsverordnung, Aufenthalt der pflegebedürftigen Person im Ausland) offen und rechnet nur nach dem Wortlaut des § 21h.

## Spannungen

### Die Pflege muss bei der Antragstellung nicht mehr aufrecht sein
**Art:** Höchstgericht

**Wortlaut:** § 21h Abs 1 Satz 1: „Personen, die einen nahen Angehörigen oder eine nahe Angehörige mit Anspruch auf Pflegegeld zumindest in Höhe der Stufe 4 nach § 5 dieses Gesetzes in häuslicher Umgebung seit mindestens einem Jahr überwiegend pflegen und keinen Anspruch auf einen Angehörigenbonus nach § 21g dieses Gesetzes haben, gebührt der Angehörigenbonus monatlich“ (`NOR40277594`)

**Rechtsprechung:** OGH 10 ObS 132/25x, 9. 12. 2025 (RS0142813): »§ 21h Abs 1 Satz 1 BPGG ist nicht dahin auszulegen, dass die Pflege im Sinn dieser Bestimmung noch im Zeitpunkt der Antragstellung aufrecht sein muss.«

**Modell:** Das Modell folgt dem Rechtssatz: Die Voraussetzungen werden je Monat des Bezugs geprüft (`anspruch21hImMonat`), nicht zum Zeitpunkt des Antrags; der Antrag begrenzt nur den Beginn (`erstenMonatH`). Der Satz `pflege_beim_antrag_unerheblich` zeigt, dass der Antragszeitpunkt die Prüfung eines Monats ab dem ersten Bezugsmonat nicht ändert (`anspruchFuerMonat`); nach Abs 3 gewährt `bezugsbeginn` nur, wenn die Voraussetzungen am Monatsersten nach dem Antrag noch vorliegen.

## Befunde

* **Betrag nach Regel (`bonusBetrag_2025_2026`):** 125 Euro, ab 2025 mit dem Anpassungsfaktor vervielfacht und auf volle 10 Cent gerundet: 130,80 Euro für 2025 und 134,30 Euro für 2026; beide Werte stimmen mit der Anmerkung des Gesetzes überein.
* **Selbstversicherung geht vor (`zustaendig21g_beispiele`):** Liegen Selbst- und Weiterversicherung vor, gebührt der Bonus nur einmal und die Zuständigkeit richtet sich nach der Selbstversicherung, außer diese wurde erst später erworben (dann bleibt es bei der Weiterversicherung).
* **Einkommensgrenze beidseitig (`einkommensgrenze_beispiele`):** Das monatliche Netto-Jahresdurchschnittseinkommen darf die Grenze nicht übersteigen; liegt es genau auf der Grenze, besteht der Anspruch.
* **Ende zum Monatsletzten (`endeAnspruch21g_beispiele`, `endeAnspruch21h_beispiele`):** Der Anspruch endet mit dem Ende des Kalendermonats, in dem der Endgrund eintritt (Schaltjahr eingeschlossen); bei § 21h Abs 9a Z 1 und 2 mit dem Ende des Monats vor dem Beginn des Anspruchs nach § 21g, im Jänner mit dem 31. Dezember des Vorjahres; das erste Ereignis zählt.
* **Rückwirkung höchstens ein Jahr, frühestens ab Juli 2023 (`erstenMonatH_beispiele`).**

**Annahmen:**

* **Betrag für spätere Jahre:** Die Regel gibt den Betrag nur bis zu dem Jahr, für das ein Anpassungsfaktor in `AustrianLawLean.BPGG.Anpassung.faktor` steht; für andere Jahre ist das Ergebnis `none`. Die tatsächlichen Beträge stellt jedes Jahr eine Verordnung fest (§ 21g Abs 9 Satz 3), das Modell rechnet nur die Regel und prüft sie an den im Gesetz genannten Werten.
* **Einkommensgrenze:** Die Werte 1 594,50 Euro für 2025 und 1 710,90 Euro für 2026 stammen aus der Anmerkung zu § 21h Abs 11, der Wert 1 789,60 Euro für 2027 aus BGBl. II Nr. 386/2026
  (kundgemacht am 23. Dezember 2026, abgerufen am 26. Dezember 2026,
  https://www.ris.bka.gv.at/Dokumente/BgblAuth/BGBLA_2026_II_386/BGBLA_2026_II_386.html); dort auch der Bonus 2027 von 138,90 Euro, den die Regel ebenfalls ergibt. Ihre Berechnung aus der Aufwertungszahl wird nicht nachgerechnet (Parameter).
* **Rückwirkung bei § 21g (Abs 2):** Der Wortlaut sagt nicht, von welchem Zeitpunkt aus höchstens ein Jahr rückwirkend zu zählen ist; das Modell zählt vom Monat der Zuerkennung (`erstenMonatG`, Parameter `entscheidungsMonat`).
* **Verfahrensrecht (§ 24):** Die Meldefrist des § 21h Abs 9 rechnet im AVG-Zweig nach den AVG-Bausteinen, im ASVG-Zweig ist das Ergebnis offen (`none`), siehe `AustrianLawLean.BPGG.Entscheidungstraeger` und `AustrianLawLean.BPGG.AnrechnungRuhenRueckforderung`; zuständig sind nach § 21g die Sozialversicherungsträger, nach § 21h der Entscheidungsträger des Pflegegeldes.
* **Zeitpunkt der Selbstversicherung:** Ob die Selbstversicherung nach der Begründung der Zuständigkeit erworben wurde, ist eine Eingabe (`selbstversicherungSpaeterErworben`).
* Überwiegende Pflege (§ 21h Abs 1 und Abs 2 Z 1) und das Bestehen von Stufe 4 im Jahreszeitraum sind Wertungen mit Voreinstellung offen; die Einkommensbestandteile (Brutto, Sozialversicherungsbeiträge, Kammerumlage, Wohnbauförderung, Steuer) liefert der Aufrufer in Cent.
* Monate werden als Monatszähler (Jahr mal zwölf plus Monat minus eins) geführt.

## Nicht modelliert

* @nicht-modelliert p21g/abs3/satz1: Der jeweils zuständige Entscheidungsträger entscheidet über Gewährung oder Entziehung mittels Bescheid; Zuständigkeits- und Formvorschrift.
* @nicht-modelliert p21g/abs4: Ermächtigung der Entscheidungsträger zur Verarbeitung personenbezogener Daten; Datenschutzvorschrift ohne Rechenregel.
* @nicht-modelliert p21g/abs5: Aufzählung der Datenarten; Datenschutzvorschrift ohne Rechenregel.
* @nicht-modelliert p21g/abs6: Ermächtigung zur Abfrage der Datenarten aus der Anwendung PFIF; Datenschutzvorschrift ohne Rechenregel.
* @nicht-modelliert p21g/abs7: Der Bonus gilt nicht als Einkommen und ist unpfändbar und unverpfändbar; Rechtsfolge außerhalb des BPGG-Modells (Einkommensbegriffe und Exekutionsordnung).
* @nicht-modelliert p21g/abs8: Sinngemäße Anwendung von § 9 Abs 3 erster Satz, § 10 (auch iVm § 39 ASVG, § 19 GSVG, § 17 BSVG), § 11, § 17 Abs 2, § 18 Abs 4, §§ 21, 23, 24, 26, 27 Abs 5; Sinngemäße Anwendung anderer Vorschriften des BPGG und der Sozialversicherungsgesetze auf den Bonus; welche Teile (Anzeigepflicht, Rückersatz, Auszahlung, Ruhen, Verfahren) im Einzelnen passen, sagt das Gesetz nicht. Die Regeln der §§ 10 und 11 stehen in `AustrianLawLean.BPGG.AnrechnungRuhenRueckforderung` für das Pflegegeld; ihre Übertragung auf den Bonus ist eine nicht belegte Lesart und deshalb nicht modelliert (nur die Meldefrist des § 21h Abs 9 ist eigens geregelt und modelliert).
* @nicht-modelliert p21g/abs9/satz3: Der Bundesminister stellt den Betrag jährlich durch Verordnung fest; Zuständigkeit ohne Rechenregel (die Rechenregel steht in Satz 1 und 2).
* @nicht-modelliert p21g/abs9/satz4: Die Verordnung kann rückwirkend in Kraft gesetzt werden; Ermächtigung ohne Rechenregel.
* @nicht-modelliert p21g/abs9/satz5: Anmerkung mit den festgestellten Beträgen (2025: 130,80 Euro, 2026: 134,30 Euro); die Werte sind als Prüfsätze in `bonusBetrag_2025_2026` verwendet, keine eigene Vorschrift.
* @nicht-modelliert p21h/abs2/z2/satz4: Zulässige Nachweise des Einkommens (Einkommensteuerbescheid, Lohnzettel, Einnahmen-Ausgaben-Rechnung, Erklärung und weitere); Beweismittelvorschrift ohne Rechenregel.
* @nicht-modelliert p21h/abs4: Der für das Pflegegeld der gepflegten Person zuständige Entscheidungsträger entscheidet mittels Bescheid über Gewährung, Entziehung oder Ablehnung; Zuständigkeits- und Formvorschrift.
* @nicht-modelliert p21h/abs5: Ermächtigung zur Verarbeitung personenbezogener Daten; Datenschutzvorschrift ohne Rechenregel.
* @nicht-modelliert p21h/abs6: Aufzählung der Datenarten; Datenschutzvorschrift ohne Rechenregel.
* @nicht-modelliert p21h/abs7: Ermächtigung zur Abfrage der Datenarten aus der Anwendung PFIF und anderen Datenbanken des Dachverbands; Datenschutzvorschrift ohne Rechenregel.
* @nicht-modelliert p21h/abs8: Der Bonus gilt nicht als Einkommen und ist unpfändbar und unverpfändbar; Rechtsfolge außerhalb des BPGG-Modells.
* @nicht-modelliert p21h/abs10: Sinngemäße Anwendung von § 9 Abs 3 erster Satz, §§ 10, 11, 17 Abs 2, 18 Abs 4, 21, 23, 24, 25 Abs 1, 26 und 27 Abs 5; Sinngemäße Anwendung anderer Vorschriften des BPGG auf den Bonus; welche Teile von §§ 10 und 11 (Anzeige, Rückersatz) und der übrigen Verweise passen, sagt das Gesetz nicht; ihre Übertragung ist eine nicht belegte Lesart und nicht modelliert (siehe `AustrianLawLean.BPGG.AnrechnungRuhenRueckforderung` für das Pflegegeld).
* @nicht-modelliert p21h/abs11/satz3: Der Bundesminister stellt die Beträge jährlich durch Verordnung fest; Zuständigkeit ohne Rechenregel.
* @nicht-modelliert p21h/abs11/satz5: Anmerkung mit den festgestellten Beträgen und der Einkommensgrenze für 2025 und 2026; die Werte sind als Prüfsätze in `bonusBetrag_2025_2026` und `einkommensgrenze_jahre` verwendet, keine eigene Vorschrift.
* @nicht-modelliert p21h/abs11/satz4: Die Verordnung kann rückwirkend in Kraft gesetzt werden; Ermächtigung ohne Rechenregel.

## Mutationstest

Lauf mit `python3 tools/mutiere.py` über dieses Modul (16. Dezember 2026): 146 Mutanten, 137 gültig, 130 getötet, 7 überlebt, 9 ungültig.

* **Überlebende:** Sieben Überlebende, alle gleichwertig: das Datum `2023-07-01` mit Tag 2 in `erstenMonatG` und `erstenMonatH` (der Monatszähler ignoriert den Tag); zwei Änderungen des Tages im Aufruf von `endeKalendermonat` in `endeVormonat` (die Funktion ignoriert den Tag); `Datum.lt` statt `Datum.le` in `frueher` (bei gleichen Daten gleiches Ergebnis); zwei vertauschte Argumente bei einer kommutativen Verknüpfung (`anpassen` mit Faktor und Betrag, `Wertung.und` in `anspruch21hImMonat`).
* **Sätze ohne brechenden Mutanten:** `endeKalendermonat_beispiele` und `endeKalendermonat_gleicher_monat`: `endeKalendermonat` hat für das Werkzeug keinen gültigen Mutanten. Von Hand geprüft: `⟨d.jahr, d.monat, d.tag⟩` statt der Zahl der Tage bricht beide Sätze und `endeAnspruch21g_beispiele`.
* **Definitionen ohne gültigen Mutanten:** `endeKalendermonat` (siehe oben) und `fruehestes` (Rekursion über eine Liste); von Hand geprüft: das Verdrehen von früher und später in `fruehestes` bricht `endeAnspruch21g_beispiele`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 21g, 21h BPGG, OGH RS0142813, RS0143682 | `bonusBetrag_2025_2026`, `bonusNachJahren_beispiele`, `einkommensgrenze_jahre`, `anspruch21g_beispiele`

namespace AustrianLawLean.BPGG.Angehoerigenbonus

open AustrianLawLean.AVG.Fristen (Datum Tag Kalender fristEndeWochen kalender2026 tagNr)
open AustrianLawLean.BPGG.Anpassung (anpassen faktor)
open AustrianLawLean.BPGG.AnrechnungRuhenRueckforderung (monatNr)
open AustrianLawLean.BPGG.Entscheidungstraeger (Verfahren nachVerfahren)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Betrag (§ 21g Abs 1 und 9, § 21h Abs 1 und 11) -/

/-- Der Bonus nach `n` jährlichen Anpassungen seit 2024 in Cent: 125 Euro im Jahr 2024, danach je Jahr vervielfacht mit dem Anpassungsfaktor (Tausendstel) und auf volle 10 Cent
gerundet (Rundung und Faktoren von `AustrianLawLean.BPGG.Anpassung`; `none`, wenn für ein Jahr kein Faktor bekannt ist). Der Vervielfachung liegt der für das jeweils vorangegangene
Jahr gerundete Betrag zugrunde.
@key p21g/abs9/satz1
@key p21g/abs9/satz2 -/
def bonusNachJahren : Nat → Option Nat
  | 0 => some 12500
  | n + 1 => (bonusNachJahren n).bind fun b => (faktor (2025 + n)).map fun f => anpassen f b

/-- **§ 21g Abs 1 und § 21h Abs 1, Abs 11 Satz 1 und 2:** Der Angehörigenbonus des Jahres in Cent: 125 Euro für 2023 und 2024 (seit 1. Juli 2023; die Zahl der Jahre seit 2024 ist für 2023 null),
danach fortgeschrieben; vor 2023 gibt es ihn nicht.
@key p21g/abs1
@key p21h/abs1/satz1
@key p21h/abs11/satz1
@key p21h/abs11/satz2 -/
def bonusBetrag (jahr : Nat) : Option Nat :=
  if jahr < 2023 then none else bonusNachJahren (jahr - 2024)

/-- Die Einkommensgrenze des § 21h Abs 2 Z 2 in Cent je Monat: 1 500 Euro, mit der Aufwertungszahl fortgeschrieben; die Werte für 2025 (1 594,50 Euro) und 2026 (1 710,90 Euro)
nennt die Anmerkung zu § 21h Abs 11, den Wert für 2027 (1 789,60 Euro) BGBl. II Nr. 386/2026; sie sind Parameter, für andere Jahre `none` (2024 und früher: 1 500 Euro).
@key p21h/abs2/z2/satz1
@key p21h/abs11/satz1 -/
def einkommensgrenze (jahr : Nat) : Option Nat :=
  if jahr < 2023 then none
  else if jahr ≤ 2024 then some 150000
  else if jahr = 2025 then some 159450
  else if jahr = 2026 then some 171090
  else if jahr = 2027 then some 178960
  else none

/-! ## Anspruch nach § 21g -/

/-- Die Tatsachen zum Anspruch auf den Bonus. -/
structure Pflegeverhaeltnis where
  /-- Ist die gepflegte Person naher Angehöriger? -/
  naherAngehoeriger : Bool
  /-- Pflegegeldstufe (Nummer) der gepflegten Person; 0 ohne Pflegegeld. -/
  stufeNr : Nat
  /-- Wird in häuslicher Umgebung gepflegt? -/
  haeuslicheUmgebung : Bool
  /-- Aufgrund der Pflege in der Pensionsversicherung nach § 18a oder § 18b ASVG selbstversichert? -/
  selbstversichert : Bool
  /-- Aufgrund der Pflege nach § 77 Abs 6 ASVG, § 28 Abs 6 BSVG oder § 33 Abs 9 GSVG weiterversichert? -/
  weiterversichert : Bool
  deriving DecidableEq, Repr

/-- **§ 21g Abs 1:** Wer einen nahen Angehörigen mit Pflegegeld mindestens der Stufe 4 in häuslicher Umgebung pflegt und deswegen selbst- oder weiterversichert ist, hat Anspruch auf den Bonus.
@key p21g/abs1 -/
def anspruch21g (v : Pflegeverhaeltnis) : Bool :=
  v.naherAngehoeriger && decide (4 ≤ v.stufeNr) && v.haeuslicheUmgebung && (v.selbstversichert || v.weiterversichert)

/-- Wer für den Bonus nach § 21g zuständig ist. -/
inductive Traeger where
  /-- Der für die Selbstversicherung nach § 18a oder § 18b ASVG zuständige Entscheidungsträger. -/
  | selbstversicherung
  /-- Der für die Weiterversicherung zuständige Entscheidungsträger. -/
  | weiterversicherung
  /-- Kein Anspruch, keine Zuständigkeit. -/
  | keiner
  deriving DecidableEq, Repr

/-- **§ 21g Abs 2 Satz 2, Abs 3 Satz 2 und 3:** Liegen Selbst- und Weiterversicherung vor, gebührt der Bonus nur einmal und die Zuständigkeit richtet sich nach der Selbstversicherung. Die Zuständigkeit
wird aber durch eine später erworbene zusätzliche Selbstversicherung nicht berührt: Besteht schon die Weiterversicherung, bleibt der Träger der Weiterversicherung zuständig, wenn die Selbstversicherung erst
danach erworben wurde (`selbstversicherungSpaeterErworben`, Zeitpunkt nach der Begründung der Zuständigkeit).
@key p21g/abs2/satz1
@key p21g/abs2/satz2
@key p21g/abs3/satz2
@key p21g/abs3/satz3 -/
def zustaendig21g (v : Pflegeverhaeltnis) (selbstversicherungSpaeterErworben : Bool) : Traeger :=
  if anspruch21g v = false then .keiner
  else if v.selbstversichert = true && !(v.weiterversichert = true && selbstversicherungSpaeterErworben = true) then .selbstversicherung
  else .weiterversicherung

/-- Der erste Monat, für den der Bonus nach § 21g von Amts wegen gewährt wird: höchstens ein Jahr (zwölf Monate) vor dem Monat der Zuerkennung, nicht vor dem Beginn der
Voraussetzungen und frühestens im Juli 2023 (Monatszähler).
@key p21g/abs2/satz1 -/
def erstenMonatG (entscheidungsMonat anspruchsbeginnMonat : Nat) : Nat :=
  max (max anspruchsbeginnMonat (entscheidungsMonat - 12)) (monatNr ⟨2023, 7, 1⟩)

/-- Das Ende des Kalendermonats des Datums (letzter Tag des Monats). -/
def endeKalendermonat (d : Datum) : Datum := ⟨d.jahr, d.monat, AustrianLawLean.AVG.Fristen.tageImMonat d.jahr d.monat⟩

/-- Das Ende des Kalendermonats, der vor dem Monat des Datums liegt (Monatsletzter des Vormonats; im Jänner der 31. Dezember des Vorjahres). -/
def endeVormonat (d : Datum) : Datum :=
  if d.monat ≤ 1 then ⟨d.jahr - 1, 12, 31⟩ else endeKalendermonat ⟨d.jahr, d.monat - 1, 1⟩

/-- Der frühere von zwei Terminen. -/
def frueher (a b : Datum) : Datum := if AustrianLawLean.Grundlagen.Datum.le a b = true then a else b

/-- Das früheste Datum einer Liste, `none` bei leerer Liste. -/
def fruehestes : List Datum → Option Datum
  | [] => none
  | d :: ds => some ((fruehestes ds).elim d (frueher d))

/-- Die Ereignisse, die den Anspruch nach § 21g beenden (jeweils der Tag des Ereignisses, `none`, wenn es nicht eintritt). -/
structure Ereignisse21g where
  /-- Z 1: Die Selbst- oder Weiterversicherung für die Pflege endet. -/
  versicherungEndet : Option Datum := none
  /-- Z 2: Der Anspruch der gepflegten Person auf Pflegegeld ab Stufe 4 endet. -/
  pflegegeldEndet : Option Datum := none
  /-- Z 3: Die sonstigen Voraussetzungen des Abs 1 fallen weg. -/
  voraussetzungWegfall : Option Datum := none
  /-- Z 4: Die pflegebedürftige Person verstirbt. -/
  tod : Option Datum := none
  deriving DecidableEq, Repr

/-- **§ 21g Abs 3a:** Der Anspruch endet mit dem Ende des Kalendermonats, in dem das erste der Ereignisse (Z 1 bis 4) eintritt; `none`, wenn keines eintritt.
@key p21g/abs3a/satz1
@key p21g/abs3a/z1
@key p21g/abs3a/z2
@key p21g/abs3a/z3
@key p21g/abs3a/z4 -/
def endeAnspruch21g (e : Ereignisse21g) : Option Datum :=
  fruehestes ([e.versicherungEndet, e.pflegegeldEndet, e.voraussetzungWegfall, e.tod].filterMap (fun o => o.map endeKalendermonat))

/-! ## Anspruch nach § 21h -/

/-- Die Tatsachen zum Anspruch nach § 21h für einen Monat. -/
structure Lage21h where
  /-- Pflege eines nahen Angehörigen in häuslicher Umgebung? -/
  naherAngehoeriger : Bool
  /-- Pflegegeldstufe (Nummer) im Monat. -/
  stufeNr : Nat
  /-- Haushaltsumgebung: häusliche Umgebung. -/
  haeuslicheUmgebung : Bool
  /-- Wird (seit mindestens einem Jahr) überwiegend gepflegt? (Wertung, Abs 1 Satz 1 und Abs 2 Z 1.) -/
  ueberwiegendSeitEinemJahr : Wertung := .offen
  /-- Bestand im Jahreszeitraum vor dem Beginn des Anspruchs durchgehend ein Anspruch auf Pflegegeld mindestens der Stufe 4? (Wertung, Abs 2 Z 1.) -/
  stufe4ImJahreszeitraum : Wertung := .offen
  /-- Besteht ein (vorrangiger) Anspruch auf den Bonus nach § 21g? -/
  anspruch21gBesteht : Bool
  /-- Wird der Bonus für denselben Pflegefall schon einem anderen nahen Angehörigen zuerkannt? (Abs 1 Satz 2) -/
  anderePersonFuerPflegefall : Bool
  /-- Erhält der Pflegende den Bonus schon für einen anderen Pflegefall? (Abs 1 Satz 3) -/
  anderenPflegefallMitBonus : Bool
  /-- Jahresnettoeinkommen des Vorjahres der Antragstellung in Cent (Brutto minus Sozialversicherungsbeiträge, Kammerumlage, Wohnbauförderung und Lohn- oder Einkommensteuer). -/
  jahresnetto : Nat
  /-- Einkommensgrenze je Monat in Cent. -/
  grenzeMonat : Nat
  deriving DecidableEq, Repr

/-- **§ 21h Abs 2 Z 2 Satz 2 und 3:** Das Jahresnettoeinkommen ist das Jahresbruttoeinkommen abzüglich Sozialversicherungsbeiträge, Kammerumlage, Wohnbauförderung und
Lohn- oder Einkommensteuer (Cent, nie negativ).
@key p21h/abs2/z2/satz2 -/
def jahresnettoEinkommen (brutto sv kammer wohnbau steuer : Nat) : Nat := brutto - sv - kammer - wohnbau - steuer

/-- **§ 21h Abs 2 Z 2 Satz 1 bis 3:** Das monatliche Netto-Jahresdurchschnittseinkommen (ein Zwölftel) darf die Grenze nicht übersteigen; verglichen wird ohne Rundung
(Jahresnetto höchstens zwölfmal die Grenze).
@key p21h/abs2/z2/satz1
@key p21h/abs2/z2/satz3 -/
def einkommensgrenzeEingehalten (jahresnetto grenzeMonat : Nat) : Bool := decide (jahresnetto ≤ 12 * grenzeMonat)

/-- **§ 21h Abs 1 und 2:** Anspruch im Monat: Pflege eines nahen Angehörigen mit mindestens Stufe 4 in häuslicher Umgebung seit mindestens einem Jahr überwiegend (Wertung), kein Anspruch
nach § 21g, nicht schon ein anderer Angehöriger für denselben Fall und nicht schon ein anderer Fall für diesen Angehörigen, und die Einkommensgrenze. Ein feststehendes „nein“ schlägt die
offene Wertung. Der Zeitpunkt der Antragstellung geht nicht ein (Spannung). Nach Abs 2 Z 1 muss außerdem im Jahreszeitraum mindestens Stufe 4 bestanden haben (`stufe4ImJahreszeitraum`).
@key p21h/abs1/satz1
@key p21h/abs1/satz2
@key p21h/abs1/satz3
@key p21h/abs2/satz1
@key p21h/abs2/z1
@key p21h/abs2/z2/satz1 -/
def anspruch21hImMonat (l : Lage21h) : Wertung :=
  if l.naherAngehoeriger = false || decide (l.stufeNr < 4) || l.haeuslicheUmgebung = false || l.anspruch21gBesteht = true ||
      l.anderePersonFuerPflegefall = true || l.anderenPflegefallMitBonus = true ||
      einkommensgrenzeEingehalten l.jahresnetto l.grenzeMonat = false then .nein
  else Wertung.und l.ueberwiegendSeitEinemJahr l.stufe4ImJahreszeitraum

/-- **§ 21h Abs 3 und RS0142813:** Der erste Monat, für den der Bonus gewährt wird: höchstens ein Jahr rückwirkend, gerechnet ab dem auf die Antragstellung folgenden Monat, nicht vor dem Beginn
der Voraussetzungen und frühestens im Juli 2023 (Monatszähler).
@key p21h/abs3 -/
def erstenMonatH (antragMonat anspruchsbeginnMonat : Nat) : Nat :=
  max (max anspruchsbeginnMonat (antragMonat + 1 - 12)) (monatNr ⟨2023, 7, 1⟩)

/-- Der Beginn des Bezugs nach Abs 3: ob der Bonus gewährt wird und ab welchem Monat. -/
structure Bezugsbeginn where
  /-- Gewährt? -/
  gewaehrt : Wertung
  /-- Der erste Monat (Monatszähler), wenn gewährt wird. -/
  ersterMonat : Nat
  deriving DecidableEq, Repr

/-- **§ 21h Abs 3:** Der Bonus wird nur gewährt, wenn die Voraussetzungen der Abs 1 und 2 auch am auf die Antragstellung folgenden Monatsersten noch vorliegen (Wertung); dann ab dem
ersten Monat nach `erstenMonatH`.
@key p21h/abs3 -/
def bezugsbeginn (antragMonat anspruchsbeginnMonat : Nat) (voraussetzungenAmMonatsersten : Wertung) : Bezugsbeginn :=
  ⟨voraussetzungenAmMonatsersten, erstenMonatH antragMonat anspruchsbeginnMonat⟩

/-- Der Anspruch für einen Monat bei einem Antrag: Liegt der Monat vor dem ersten Bezugsmonat, gebührt nichts; sonst gilt die Prüfung des Monats (`anspruch21hImMonat`),
unabhängig davon, ob die Pflege beim Antrag noch aufrecht ist (RS0142813).
@key p21h/abs3 -/
def anspruchFuerMonat (l : Lage21h) (monat antragMonat anspruchsbeginnMonat : Nat) : Wertung :=
  if monat < erstenMonatH antragMonat anspruchsbeginnMonat then .nein else anspruch21hImMonat l

/-- Die Ereignisse, die den Anspruch nach § 21h beenden (jeweils der Tag des Ereignisses; bei Z 1 und 2 der Beginn des vorrangigen Anspruchs nach § 21g; `none`, wenn es nicht eintritt). -/
structure Ereignisse21h where
  /-- Z 1: Beginn des Anspruchs der pflegenden Person auf den Bonus nach § 21g. -/
  beginn21gPflegende : Option Datum := none
  /-- Z 2: Beginn des vorrangigen Anspruchs nach § 21g für die pflegebedürftige Person. -/
  beginn21gVorrangig : Option Datum := none
  /-- Z 3: Der Anspruch auf Pflegegeld ab Stufe 4 endet. -/
  pflegegeldEndet : Option Datum := none
  /-- Z 4: Die Pflege in häuslicher Umgebung endet. -/
  haeuslichePflegeEndet : Option Datum := none
  /-- Z 5: Die überwiegende Pflege endet. -/
  ueberwiegendePflegeEndet : Option Datum := none
  /-- Z 6: Eine der sonstigen Voraussetzungen der Abs 1 und 2 Z 1 fällt weg. -/
  voraussetzungWegfall : Option Datum := none
  /-- Z 7: Es wird nach der Gewährung festgestellt, dass die Einkommensgrenze in einem vorangegangenen Kalenderjahr überschritten wurde (Tag der Feststellung). -/
  einkommensgrenzeUeberschritten : Option Datum := none
  /-- Z 8: Die pflegebedürftige Person verstirbt. -/
  tod : Option Datum := none
  deriving DecidableEq, Repr

/-- **§ 21h Abs 9a:** Der Anspruch endet mit dem Ende des Kalendermonats, in dem das erste Ereignis eintritt; bei Z 1 und 2 mit dem Ende des Kalendermonats, der vor dem Beginn des Anspruchs nach § 21g liegt;
`none`, wenn keines eintritt.
@key p21h/abs9a/satz1
@key p21h/abs9a/z1
@key p21h/abs9a/z2
@key p21h/abs9a/z3
@key p21h/abs9a/z4
@key p21h/abs9a/z5
@key p21h/abs9a/z6
@key p21h/abs9a/z7
@key p21h/abs9a/z8 -/
def endeAnspruch21h (e : Ereignisse21h) : Option Datum :=
  fruehestes
    ([e.beginn21gPflegende, e.beginn21gVorrangig].filterMap (fun o => o.map endeVormonat) ++
     [e.pflegegeldEndet, e.haeuslichePflegeEndet, e.ueberwiegendePflegeEndet, e.voraussetzungWegfall, e.einkommensgrenzeUeberschritten, e.tod].filterMap
       (fun o => o.map endeKalendermonat))

/-- **§ 21h Abs 9:** Der Wegfall der Voraussetzungen ist dem Entscheidungsträger binnen vier Wochen zu melden (Frist wie bei Wochenfristen; im AVG-Zweig mit Verschiebung nach § 33 Abs 2 AVG, im ASVG-Zweig `none`, siehe
`AustrianLawLean.BPGG.AnrechnungRuhenRueckforderung`).
@key p21h/abs9 -/
def meldungEnde (v : Verfahren) (k : Kalender) (wegfall : Tag) : Option Tag := nachVerfahren v (fristEndeWochen k wegfall 4)

/-! ## Sätze -/

/-- Der Betrag nach Regel: 125 Euro bis 2024, 130,80 Euro für 2025, 134,30 Euro für 2026 (stimmen mit der Anmerkung des Gesetzes überein); vor 2023 kein Bonus. -/
theorem bonusBetrag_2025_2026 :
    bonusBetrag 2022 = none ∧ bonusBetrag 2023 = some 12500 ∧ bonusBetrag 2024 = some 12500 ∧ bonusBetrag 2025 = some 13080 ∧ bonusBetrag 2026 = some 13430 := by
  decide

/-- Die Rundung wirkt jedes Jahr auf den bereits gerundeten Vorjahresbetrag: 125 Euro mal 1,046 ergibt 130,75, gerundet 130,80; mal 1,027 ergibt 134,33, gerundet 134,30; mit dem
ungerundeten Zwischenwert wäre es 134,28, gerundet ebenfalls 134,30, aber nicht in jedem Jahr (hier ohne Unterschied). -/
theorem bonusNachJahren_beispiele : bonusNachJahren 0 = some 12500 ∧ bonusNachJahren 1 = some 13080 ∧ bonusNachJahren 2 = some 13430 := by
  decide

/-- Die Einkommensgrenze: 1 500 Euro, 1 594,50 Euro (2025), 1 710,90 Euro (2026), 1 789,60 Euro (2027); sonst unbekannt. -/
theorem einkommensgrenze_jahre :
    einkommensgrenze 2022 = none ∧ einkommensgrenze 2023 = some 150000 ∧ einkommensgrenze 2024 = some 150000 ∧ einkommensgrenze 2025 = some 159450 ∧
    einkommensgrenze 2026 = some 171090 ∧ einkommensgrenze 2027 = some 178960 ∧
    einkommensgrenze 2028 = none := by
  decide

/-- Beispiel: naher Angehöriger, Stufe 4, häuslich, selbstversichert. -/
def beispielG : Pflegeverhaeltnis :=
  { naherAngehoeriger := true, stufeNr := 4, haeuslicheUmgebung := true, selbstversichert := true, weiterversichert := false }

/-- Anspruch nach § 21g: alle Voraussetzungen; ohne nahen Angehörigen, mit Stufe 3, außerhalb der häuslichen Umgebung oder ohne Versicherung kein Anspruch; Weiterversicherung genügt. -/
theorem anspruch21g_beispiele :
    anspruch21g beispielG = true ∧ anspruch21g { beispielG with naherAngehoeriger := false } = false ∧
    anspruch21g { beispielG with stufeNr := 3 } = false ∧ anspruch21g { beispielG with stufeNr := 7 } = true ∧
    anspruch21g { beispielG with haeuslicheUmgebung := false } = false ∧
    anspruch21g { beispielG with selbstversichert := false } = false ∧
    anspruch21g { beispielG with selbstversichert := false, weiterversichert := true } = true := by
  decide

/-- Zuständigkeit: bei Selbstversicherung diese, auch wenn zugleich Weiterversicherung besteht, außer die Selbstversicherung wurde erst später erworben (Abs 3 Satz 3); sonst die Weiterversicherung; ohne Anspruch keine. -/
theorem zustaendig21g_beispiele :
    zustaendig21g beispielG false = .selbstversicherung ∧ zustaendig21g { beispielG with weiterversichert := true } false = .selbstversicherung ∧
    zustaendig21g { beispielG with selbstversichert := false, weiterversichert := true } false = .weiterversicherung ∧
    zustaendig21g { beispielG with selbstversichert := false } false = .keiner ∧
    zustaendig21g { beispielG with weiterversichert := true } true = .weiterversicherung ∧
    zustaendig21g beispielG true = .selbstversicherung ∧
    zustaendig21g { beispielG with selbstversichert := false, weiterversichert := true } true = .weiterversicherung ∧
    zustaendig21g { beispielG with stufeNr := 3, weiterversichert := true } true = .keiner := by
  decide

/-- Rückwirkung bei § 21g: Zuerkennung im Mai 2025: ein Jahr zurück ist Mai 2024; war der Anspruch später, gilt dessen Beginn; vor Juli 2023 nie. -/
theorem erstenMonatG_beispiele :
    erstenMonatG (monatNr ⟨2025, 5, 1⟩) (monatNr ⟨2020, 1, 1⟩) = monatNr ⟨2024, 5, 1⟩ ∧
    erstenMonatG (monatNr ⟨2025, 5, 1⟩) (monatNr ⟨2024, 9, 1⟩) = monatNr ⟨2024, 9, 1⟩ ∧
    erstenMonatG (monatNr ⟨2024, 2, 1⟩) (monatNr ⟨2020, 1, 1⟩) = monatNr ⟨2023, 7, 1⟩ ∧
    erstenMonatG (monatNr ⟨2024, 8, 1⟩) (monatNr ⟨2020, 1, 1⟩) = monatNr ⟨2023, 8, 1⟩ := by
  decide

/-- Der Anspruch endet zum Monatsletzten, auch im Schaltjahr und im Dezember. -/
theorem endeKalendermonat_beispiele :
    endeKalendermonat ⟨2024, 2, 10⟩ = ⟨2024, 2, 29⟩ ∧ endeKalendermonat ⟨2025, 2, 10⟩ = ⟨2025, 2, 28⟩ ∧
    endeKalendermonat ⟨2026, 12, 1⟩ = ⟨2026, 12, 31⟩ ∧ endeKalendermonat ⟨2026, 4, 30⟩ = ⟨2026, 4, 30⟩ := by
  decide

/-- Die Endegründe nach § 21g Abs 3a: Das erste Ereignis zählt; der Anspruch endet am Monatsletzten dieses Ereignisses; ohne Ereignis kein Ende. -/
theorem endeAnspruch21g_beispiele :
    endeAnspruch21g {} = none ∧
    endeAnspruch21g { tod := some ⟨2026, 5, 10⟩ } = some ⟨2026, 5, 31⟩ ∧
    endeAnspruch21g { versicherungEndet := some ⟨2026, 2, 3⟩ } = some ⟨2026, 2, 28⟩ ∧
    endeAnspruch21g { pflegegeldEndet := some ⟨2024, 2, 3⟩ } = some ⟨2024, 2, 29⟩ ∧
    endeAnspruch21g { voraussetzungWegfall := some ⟨2026, 12, 31⟩ } = some ⟨2026, 12, 31⟩ ∧
    endeAnspruch21g { tod := some ⟨2026, 5, 10⟩, pflegegeldEndet := some ⟨2026, 4, 20⟩, versicherungEndet := some ⟨2026, 8, 1⟩ } = some ⟨2026, 4, 30⟩ ∧
    endeAnspruch21g { tod := some ⟨2026, 5, 10⟩, voraussetzungWegfall := some ⟨2026, 3, 20⟩ } = some ⟨2026, 3, 31⟩ := by
  decide

/-- Die Endegründe nach § 21h Abs 9a: Z 1 und 2 enden mit dem Vormonat des Beginns nach § 21g (im Jänner mit dem 31. Dezember des Vorjahres), die übrigen Gründe mit dem Monat des Ereignisses;
das erste Ereignis zählt. -/
theorem endeAnspruch21h_beispiele :
    endeAnspruch21h {} = none ∧
    endeAnspruch21h { beginn21gPflegende := some ⟨2026, 5, 10⟩ } = some ⟨2026, 4, 30⟩ ∧
    endeAnspruch21h { beginn21gVorrangig := some ⟨2026, 1, 15⟩ } = some ⟨2025, 12, 31⟩ ∧
    endeAnspruch21h { beginn21gPflegende := some ⟨2026, 2, 10⟩ } = some ⟨2026, 1, 31⟩ ∧
    endeAnspruch21h { beginn21gPflegende := some ⟨2026, 3, 10⟩ } = some ⟨2026, 2, 28⟩ ∧
    endeAnspruch21h { beginn21gPflegende := some ⟨2026, 12, 10⟩ } = some ⟨2026, 11, 30⟩ ∧
    endeAnspruch21h { beginn21gPflegende := some ⟨2024, 3, 10⟩ } = some ⟨2024, 2, 29⟩ ∧
    endeAnspruch21h { pflegegeldEndet := some ⟨2026, 5, 10⟩ } = some ⟨2026, 5, 31⟩ ∧
    endeAnspruch21h { haeuslichePflegeEndet := some ⟨2026, 6, 10⟩ } = some ⟨2026, 6, 30⟩ ∧
    endeAnspruch21h { ueberwiegendePflegeEndet := some ⟨2026, 7, 10⟩ } = some ⟨2026, 7, 31⟩ ∧
    endeAnspruch21h { voraussetzungWegfall := some ⟨2026, 8, 10⟩ } = some ⟨2026, 8, 31⟩ ∧
    endeAnspruch21h { einkommensgrenzeUeberschritten := some ⟨2026, 9, 10⟩ } = some ⟨2026, 9, 30⟩ ∧
    endeAnspruch21h { tod := some ⟨2026, 10, 10⟩ } = some ⟨2026, 10, 31⟩ ∧
    endeAnspruch21h { tod := some ⟨2026, 10, 10⟩, beginn21gPflegende := some ⟨2026, 11, 1⟩ } = some ⟨2026, 10, 31⟩ ∧
    endeAnspruch21h { tod := some ⟨2026, 10, 10⟩, einkommensgrenzeUeberschritten := some ⟨2026, 3, 1⟩ } = some ⟨2026, 3, 31⟩ := by
  decide

/-- Das Ende des Kalendermonats liegt im selben Jahr und Monat; der Tag ist die Zahl der Tage des Monats. -/
theorem endeKalendermonat_gleicher_monat (d : Datum) :
    (endeKalendermonat d).jahr = d.jahr ∧ (endeKalendermonat d).monat = d.monat ∧
    (endeKalendermonat d).tag = AustrianLawLean.AVG.Fristen.tageImMonat d.jahr d.monat := ⟨rfl, rfl, rfl⟩

/-- Das Jahresnettoeinkommen: Abzüge, nie negativ. -/
theorem jahresnettoEinkommen_beispiele :
    jahresnettoEinkommen 2400000 300000 10000 5000 200000 = 1885000 ∧ jahresnettoEinkommen 100 200 0 0 0 = 0 := by
  decide

/-- Einkommensgrenze, beidseitig: Bei 1 710,90 Euro Monatsgrenze (2026) liegt das Jahresnetto von 12 mal 171090 genau auf der Grenze (Anspruch); ein Cent mehr nicht. -/
theorem einkommensgrenze_beispiele :
    einkommensgrenzeEingehalten (12 * 171090) 171090 = true ∧ einkommensgrenzeEingehalten (12 * 171090 + 1) 171090 = false ∧
    einkommensgrenzeEingehalten 0 171090 = true := by
  decide

/-- Beispiel für § 21h (Monat 2026): Stufe 4, häuslich, seit einem Jahr überwiegend, kein Anspruch nach § 21g, Einkommen unter der Grenze. -/
def beispielH : Lage21h :=
  { naherAngehoeriger := true, stufeNr := 4, haeuslicheUmgebung := true, ueberwiegendSeitEinemJahr := .ja, anspruch21gBesteht := false,
    anderePersonFuerPflegefall := false, anderenPflegefallMitBonus := false, jahresnetto := 1200000, grenzeMonat := 171090, stufe4ImJahreszeitraum := .ja }

/-- Anspruch nach § 21h: alle Voraussetzungen ja; jede fehlende nein; ein feststehendes „nein“ schlägt die offene Wertung; die offene Wertung bleibt offen. -/
theorem anspruch21hImMonat_beispiele :
    anspruch21hImMonat beispielH = .ja ∧
    anspruch21hImMonat { beispielH with naherAngehoeriger := false } = .nein ∧
    anspruch21hImMonat { beispielH with stufeNr := 3 } = .nein ∧
    anspruch21hImMonat { beispielH with stufeNr := 5 } = .ja ∧
    anspruch21hImMonat { beispielH with haeuslicheUmgebung := false } = .nein ∧
    anspruch21hImMonat { beispielH with anspruch21gBesteht := true } = .nein ∧
    anspruch21hImMonat { beispielH with anderePersonFuerPflegefall := true } = .nein ∧
    anspruch21hImMonat { beispielH with anderenPflegefallMitBonus := true } = .nein ∧
    anspruch21hImMonat { beispielH with jahresnetto := 12 * 171090 + 1 } = .nein ∧
    anspruch21hImMonat { beispielH with jahresnetto := 12 * 171090 } = .ja ∧
    anspruch21hImMonat { beispielH with ueberwiegendSeitEinemJahr := .nein } = .nein ∧
    anspruch21hImMonat { beispielH with ueberwiegendSeitEinemJahr := .offen } = .offen ∧
    anspruch21hImMonat { beispielH with ueberwiegendSeitEinemJahr := .offen, stufeNr := 2 } = .nein ∧
    anspruch21hImMonat { beispielH with stufe4ImJahreszeitraum := .nein } = .nein ∧
    anspruch21hImMonat { beispielH with stufe4ImJahreszeitraum := .nein, stufeNr := 5 } = .nein ∧
    anspruch21hImMonat { beispielH with stufe4ImJahreszeitraum := .offen } = .offen ∧
    anspruch21hImMonat { beispielH with stufe4ImJahreszeitraum := .ja } = .ja := by
  decide

/-- Die Pflege muss beim Antrag nicht mehr aufrecht sein (RS0142813): Für jeden Monat ab dem ersten Bezugsmonat hängt der Anspruch nur von den Tatsachen des Monats ab, nicht vom Antragszeitpunkt;
zwei Anträge mit verschiedenem Antragsmonat führen für Monate ab beiden ersten Bezugsmonaten zum selben Ergebnis, und vor dem ersten Bezugsmonat gebührt nichts. -/
theorem pflege_beim_antrag_unerheblich (l : Lage21h) (monat antrag1 antrag2 beginn : Nat)
    (h1 : erstenMonatH antrag1 beginn ≤ monat) (h2 : erstenMonatH antrag2 beginn ≤ monat) :
    anspruchFuerMonat l monat antrag1 beginn = anspruchFuerMonat l monat antrag2 beginn ∧
    anspruchFuerMonat l monat antrag1 beginn = anspruch21hImMonat l ∧
    (monat < erstenMonatH antrag1 beginn → anspruchFuerMonat l monat antrag1 beginn = .nein) := by
  unfold anspruchFuerMonat
  have n1 : ¬ monat < erstenMonatH antrag1 beginn := by omega
  have n2 : ¬ monat < erstenMonatH antrag2 beginn := by omega
  refine ⟨?_, ?_, ?_⟩
  · simp [n1, n2]
  · simp [n1]
  · intro h; simp [h]

/-- Der Bezugsbeginn nach Abs 3: Der erste Monat nach der Rückwirkung; gewährt wird nur, wenn die Voraussetzungen am Monatsersten nach dem Antrag noch vorliegen (Wertung). -/
theorem bezugsbeginn_beispiele :
    bezugsbeginn (monatNr ⟨2025, 5, 20⟩) (monatNr ⟨2020, 1, 1⟩) .ja = ⟨.ja, monatNr ⟨2024, 6, 1⟩⟩ ∧
    (bezugsbeginn (monatNr ⟨2025, 5, 20⟩) (monatNr ⟨2020, 1, 1⟩) .nein).gewaehrt = .nein ∧
    (bezugsbeginn (monatNr ⟨2025, 5, 20⟩) (monatNr ⟨2020, 1, 1⟩) .offen).gewaehrt = .offen := by
  decide

/-- Anspruch für einen Monat bei Antrag im Mai 2025 und früherem Beginn: der Monat vor dem ersten Bezugsmonat (Mai 2024) nicht, der erste (Juni 2024) und spätere schon. -/
theorem anspruchFuerMonat_beispiele :
    anspruchFuerMonat beispielH (monatNr ⟨2024, 5, 1⟩) (monatNr ⟨2025, 5, 20⟩) (monatNr ⟨2020, 1, 1⟩) = .nein ∧
    anspruchFuerMonat beispielH (monatNr ⟨2024, 6, 1⟩) (monatNr ⟨2025, 5, 20⟩) (monatNr ⟨2020, 1, 1⟩) = .ja ∧
    anspruchFuerMonat beispielH (monatNr ⟨2025, 6, 1⟩) (monatNr ⟨2025, 5, 20⟩) (monatNr ⟨2020, 1, 1⟩) = .ja := by
  decide

/-- Rückwirkung bei § 21h: Antrag im Mai 2025: ein Jahr ab dem Folgemonat Juni 2025 zurück ist Juni 2024; frühestens Juli 2023; nicht vor Beginn der Voraussetzungen. -/
theorem erstenMonatH_beispiele :
    erstenMonatH (monatNr ⟨2025, 5, 20⟩) (monatNr ⟨2020, 1, 1⟩) = monatNr ⟨2024, 6, 1⟩ ∧
    erstenMonatH (monatNr ⟨2025, 5, 20⟩) (monatNr ⟨2024, 10, 1⟩) = monatNr ⟨2024, 10, 1⟩ ∧
    erstenMonatH (monatNr ⟨2024, 3, 20⟩) (monatNr ⟨2020, 1, 1⟩) = monatNr ⟨2023, 7, 1⟩ ∧
    erstenMonatH (monatNr ⟨2024, 6, 20⟩) (monatNr ⟨2020, 1, 1⟩) = monatNr ⟨2023, 7, 1⟩ ∧
    erstenMonatH (monatNr ⟨2024, 7, 20⟩) (monatNr ⟨2020, 1, 1⟩) = monatNr ⟨2023, 8, 1⟩ := by
  decide

/-- Die Meldung binnen vier Wochen: Wegfall Mittwoch, 2. 12. 2026, Ende Mittwoch, 30. 12. 2026; Wegfall Samstag, 2. 5. 2026: Ende verschoben auf Montag, 1. 6. 2026. -/
theorem meldungEnde_beispiele :
    meldungEnde .avg kalender2026 (tagNr 2026 12 2) = some (tagNr 2026 12 30) ∧ meldungEnde .avg kalender2026 (tagNr 2026 5 2) = some (tagNr 2026 6 1) ∧
    meldungEnde .asvg kalender2026 (tagNr 2026 12 2) = none := by
  decide +kernel

end AustrianLawLean.BPGG.Angehoerigenbonus

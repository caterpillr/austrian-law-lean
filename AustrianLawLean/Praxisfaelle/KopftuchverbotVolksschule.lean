import AustrianLawLean.BVG.Gleichheit
import AustrianLawLean.BVG.Individualantrag
import AustrianLawLean.BVG.SchuleNeutralitaet
import AustrianLawLean.EMRK.Religionsfreiheit
import AustrianLawLean.Grundlagen.Datum

/-!
# Praxisfall 28: Kopftuchverbot an Volksschulen (VfGH G4/2020, früherer § 43a SchUG)

Der VfGH hebt auf Individualanträge von Schülerinnen und Eltern den früheren § 43a SchUG (Fassung BGBl. I Nr. 54/2019) als verfassungswidrig auf: Das Verbot, bis zum Ende des Schuljahres, in dem das 10. Lebensjahr vollendet wird, weltanschaulich oder religiös geprägte Bekleidung mit
Verhüllung des Hauptes zu tragen, wurde vom VfGH einschränkend als Verbot einer Verhüllung des Hauptes nach islamischer Tradition ausgelegt und verstieß nach seinem Erkenntnis gegen den Gleichheitssatz, das Recht auf Religionsfreiheit und das Gebot der religiösen und weltanschaulichen Neutralität.
**Diese Entscheidung betrifft die frühere Fassung. Sie sagt nichts darüber, ob der seit 1. 9. 2026 geltende § 43a SchUG verfassungsmäßig ist** (`SchUG/Kopftuchverbot.lean`); das Modell überträgt sie nicht. Der Fall hält keine Meinung zum Kopftuch oder zu einer Religion: Er rechnet nach, was der Rechtssatz des VfGH an Wertungen enthält.

## Entscheidung

* **Gericht, Geschäftszahl, Datum:** VfGH G4/2020 (G4/2020-27), 11. 12. 2020 (ein Freitag)
* **ECLI:** ECLI:AT:VFGH:2020:G4.2020, Sammlungsnummer 20435
* **RIS-Dokumentnummer:** JFT_20201211_20G00004_00 (Rechtssatz: JFR_20201211_20G00004_01)
* **Angewandter Rechtssatz (RIS):** „Eine Regelung, die eine bestimmte religiöse oder weltanschauliche Überzeugung selektiv herausgreift, indem sie eine solche gezielt privilegiert oder benachteiligt, bedarf daher im Hinblick auf das Gebot der religiösen und weltanschaulichen Neutralität einer besonderen sachlichen Rechtfertigung.“
* **Tragende Stellen (RIS-Rechtssatz):** „Die selektive Verbotsregelung gemäß §43a SchUG, welche bloß bei Mädchen ansetzt und ihnen bis zum Ende des Schuljahres, in welchem sie das 10. Lebensjahr vollenden, das Tragen eines islamischen Kopftuches untersagt, ist von vornherein nicht geeignet, die vom Gesetzgeber selbst formulierte Zielsetzung zu erreichen.“ Und: „Das Abstellen auf eine bestimmte Religion oder Weltanschauung und ihren spezifischen Ausdruck in einer (und nur dieser) Art der Bekleidung, die noch dazu mit anderen nicht verbotenen Bekleidungsgewohnheiten in der einen oder anderen Weise vergleichbar ist, ist mit dem Neutralitätsgebot nicht vereinbar.“
* **Spruch:** I. 1. „§43a des Bundesgesetzes über die Ordnung von Unterricht und Erziehung in den im Schulorganisationsgesetz geregelten Schulen (Schulunterrichtsgesetz – SchUG), BGBl Nr 472/1986 (WV), idF BGBl I Nr 54/2019 wird als verfassungswidrig aufgehoben.“ 2. „Frühere gesetzliche Bestimmungen treten nicht wieder in Kraft.“ II. Der Bund ersetzt die mit € 3.640,80 bestimmten Prozesskosten binnen 14 Tagen. Zur Begründung: Der VfGH nennt den Verstoß „gegen Art7 B-VG und Art2 StGG in Verbindung mit Art9 Abs1 EMRK und Art14 Abs2 StGG“; „Bei diesem Ergebnis erübrigt sich ein Eingehen auf die weiteren im Antrag dargelegten Bedenken.“

## Sachverhalt

Nach der Darstellung der Entscheidung (Vorbringen der Antragsteller, keine eigenen Feststellungen des VfGH): Nach der früheren Fassung war Schülerinnen und Schülern bis zum Ende des Schuljahres, in dem sie das 10. Lebensjahr vollenden, das Tragen weltanschaulich oder religiös geprägter Bekleidung, mit der eine
Verhüllung des Hauptes verbunden ist, untersagt. Bei einem Verstoß hatte die Bildungsdirektion die Erziehungsberechtigten unverzüglich, jedenfalls innerhalb von vier Schultagen, zu einem verpflichtenden Gespräch zu laden; bei einem weiteren Verstoß oder bei Nichtbefolgen der Ladung drohte den Erziehungsberechtigten eine Verwaltungsstrafe
bis zu 440 €, im Fall der Uneinbringlichkeit eine Ersatzfreiheitsstrafe bis zu zwei Wochen. Antragsteller waren zwei Schülerinnen (die Drittantragstellerin und die Sechstantragstellerin) und ihre Eltern (Individualanträge nach Art 140 Abs 1 Z 1 lit c B-VG).

## Wertungen des Gerichts

* **Zulässigkeit (Wertung des VfGH):** Das Verbot trifft die Schülerinnen, die bisher ungehindert ein Kopftuch tragen konnten, „unmittelbar und aktuell“ in ihrer durch Art 9 EMRK geprägten Rechtssphäre, ebenso die Eltern; „Den Antragstellerinnen und Antragstellern steht und stand kein anderer zumutbarer Weg zur Verfügung, ihre Bedenken ob der Verfassungsmäßigkeit der angefochtenen Regelung an den VfGH heranzutragen.“ Das Modell rechnet: alle Voraussetzungen `ja`, also `zulaessig`.
* **Neutralitätsmaßstab (Wertung des VfGH):** Die Regelung greift eine bestimmte Überzeugung selektiv heraus (`selektiv`: `ja`) und hat keine ausreichende Rechtfertigung (`gerechtfertigt`: `nein`: „von vornherein nicht geeignet“): `nichtVereinbar`.
* **Art 9 EMRK (Wertung des VfGH, soweit der Rechtssatz sie trägt):** Eingriff in den durch Art 9 geprägten Bereich: ja; Verhältnismäßigkeit: `nein` („von vornherein nicht geeignet, die vom Gesetzgeber selbst formulierte Zielsetzung zu erreichen“). Der Rechtssatz erkennt zwar eine „gewichtige, verfassungsrechtlich allgemein (Art7 Abs2 B-VG) und der Schule im Besonderen (Art14 Abs5a B-VG) vorgegebene Zielsetzung“ an (Vermeidung geschlechtlicher Segregation), ordnet sie aber keinem Ziel aus dem Katalog des Art 9 Abs 2 EMRK zu; das Modell setzt das Ziel „Rechte und Freiheiten anderer“ ein (**Annahme des Modells**, nicht Aussage des VfGH) und lässt die Frage, ob das Ziel verfolgt wird, `offen`; ein feststehender Mangel (unverhältnismäßig) schlägt das Offene.
* **Gleichheitssatz (Wertung des VfGH):** Der VfGH nennt den Verstoß gegen Art 7 B-VG und Art 2 StGG; das Modell rechnet die allgemeine Schablone (Satz 1, keine Anknüpfung an ein Merkmal der Liste, Annahme des Modells) mit vergleichbaren Lagen (`ja`) und fehlender Rechtfertigung (`nein`): `verboten` nach Satz 1.

## Ergebnis

Spruch: § 43a in der Fassung BGBl. I Nr. 54/2019 wird als verfassungswidrig aufgehoben. Das Modell kommt mit den Wertungen des VfGH zum selben Ergebnis: zulässig, nicht vereinbar mit dem Neutralitätsgebot, Art 9 EMRK verletzt (unverhältnismäßig), Gleichheitssatz verletzt (Satz 1). Der Spruch stützt sich formal auf Art 7 B-VG und Art 2 StGG **in Verbindung mit** Art 9 Abs 1 EMRK und Art 14 Abs 2 StGG
(Gleichheit und Neutralität), nicht auf eine gesonderte Verletzung des Art 9 EMRK; die Zeile „Art 9 EMRK verletzt“ im Modell folgt dem Leitsatz („Verstoß … gegen den Gleichheitsgrundsatz und das Recht auf Religionsfreiheit“). Das ist eine Nachrechnung der **Wertungen des VfGH**,
keine Prognose für die geltende Fassung.

## Verwendete Module

* `AustrianLawLean.BVG.Individualantrag`: `pruefe`, `Sachverhalt`
* `AustrianLawLean.BVG.SchuleNeutralitaet`: `pruefe`
* `AustrianLawLean.EMRK.Religionsfreiheit`: `pruefeArt9`, `sachverhalt`
* `AustrianLawLean.BVG.Gleichheit`: `pruefe`, `Sachverhalt`
* `AustrianLawLean.Grundlagen.Datum`: `wochentag`

## Nicht nachgerechnet

* Die Prüfung der Verfassungsmäßigkeit des geltenden § 43a SchUG, die weiteren Bedenken des Antrags (Art 8 EMRK, Elternrecht, Bestimmtheit, Art 14 Abs 5a B-VG im Einzelnen), die Gründe des VfGH zu Anwendungsbereich und Auslegung („Verhüllung des Hauptes“ einschränkend als Verhüllung nach islamischer Tradition) und die Gesetzesmaterialien.
* Die Kostenentscheidung im Einzelnen (nur die Summe nachgerechnet) und die Wirkung der Aufhebung nach Art 140 Abs 5 bis 7 B-VG.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Praxisfaelle.KopftuchverbotVolksschule

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.EMRK.Religionsfreiheit

/-- Tag der Entscheidung. -/
def entscheidung : Datum := ⟨2020, 12, 11⟩

/-- Der Entscheidungstag war ein Freitag (`Datum.wochentag` 4). -/
theorem entscheidung_freitag : entscheidung.wochentag = 4 := by decide

/-- Die Zahlen der Entscheidung: Alter 10 Jahre (Ende des Schuljahres, in dem das 10. Lebensjahr vollendet wird), Ladung innerhalb von 4 Schultagen, Strafe bis 440 € (44 000 Cent), Ersatzfreiheitsstrafe bis zu zwei Wochen (14 Tage). -/
def altersgrenzeJahre : Nat := 10
/-- Ladung innerhalb von 4 Schultagen (früherer § 43a Abs 2). -/
def ladungSchultage : Nat := 4
/-- Strafe bis zu 440 € in Cent (früherer § 43a Abs 3). -/
def strafeMaxCent : Nat := 44000
/-- Ersatzfreiheitsstrafe bis zu zwei Wochen in Tagen. -/
def ersatzfreiheitsstrafeTage : Nat := 14

/-- Die frühere Altersgrenze (10 Jahre) ist nicht die geltende (14 Jahre, `SchUG.Kopftuchverbot`): Die Zahlen unterscheiden sich, die Entscheidung gilt der früheren Regelung. Grenzen: 440 € sind die Obergrenze, 440,01 € darüber. -/
theorem zahlen_der_fruehen_regelung :
    altersgrenzeJahre = 10 ∧ altersgrenzeJahre ≠ 14 ∧ ladungSchultage = 4 ∧ decide (strafeMaxCent ≤ 44000) = true ∧
    decide (44001 ≤ strafeMaxCent) = false ∧ ersatzfreiheitsstrafeTage = 2 * 7 := by
  decide

/-- Die Kosten laut Spruch in Cent: 3.640,80 €. Darin enthalten: Streitgenossenzuschlag 654 €, Umsatzsteuer 566,80 €, Eingabengebühr 240 €; der Rest (2 180 €) ist im Spruch nicht aufgeschlüsselt (Nachrechnung: 364 080 − 65 400 − 56 680 − 24 000). -/
def kostenCent : Nat := 364080

/-- Nachrechnung der Kosten: Die Umsatzsteuer von 566,80 € ist 20 % von 2 834 € (Rest 2 180 € plus Streitgenossenzuschlag 654 €; Lesart der Nachrechnung, keine Angabe des VfGH), und die Summe ist 3.640,80 €. Grenzen beidseitig: Ein Cent mehr oder weniger stimmt nicht. -/
theorem kosten_nachgerechnet :
    65400 + 56680 + 24000 + 218000 = kostenCent ∧ 56680 * 5 = (218000 + 65400) ∧ 65400 + 56680 + 24000 + 218001 ≠ kostenCent ∧
    65400 + 56680 + 24000 + 217999 ≠ kostenCent := by
  decide

/-- Die Zulässigkeit nach den Wertungen des VfGH: Das Verbot war in Kraft und für die Schülerinnen wirksam („unmittelbar und aktuell“); die Interessen aktuell beeinträchtigt; kein anderer zumutbarer Weg (Rechtssatz). `wirksamOhneEntscheidung := .ja`
    ist eine Annahme des Modells aus dem „unmittelbar“ des Rechtssatzes (ohne Bescheid oder Entscheidung wirksam, das der Rechtssatz nicht eigens sagt). -/
def sachverhaltAntrag : BVG.Individualantrag.Sachverhalt :=
  { behauptung := true, wirksamOhneEntscheidung := .ja, inKraft := true, wirksamFuerAntragsteller := .ja, vorwirkungen := .nein,
    aktuellBeeintraechtigt := .ja, keinAndererWeg := .ja }

/-- Der Sachverhalt nach Art 9 EMRK nach den Wertungen des VfGH: Religion (`ja`), Eingriff, Grundlage (Gesetz, `ja`), Ziel „Rechte und Freiheiten anderer“ (Annahme des Modells), Zielverfolgung `offen`, Verhältnismäßigkeit `nein`. -/
def sachverhaltArt9 : EMRK.Eingriff.Sachverhalt Art9Ziel :=
  sachverhalt { religion := .ja } true .ja (some .rechteUndFreiheitenAnderer) .offen .nein

/-- Der Gleichheitssatz nach den Wertungen des VfGH: Staatsbürgerin (Drittantragstellerin österreichische Staatsbürgerin nach dem Vorbringen), Differenzierung, vergleichbare Lagen `ja`, Rechtfertigung `nein`. -/
def sachverhaltGleichheit : BVG.Gleichheit.Sachverhalt :=
  { staatsbuerger := true, anknuepfung := none, differenziert := true, vergleichbar := .ja, rechtfertigung := .nein }

/-- Das Ergebnis nach den Wertungen des VfGH: zulässig; Neutralitätsgebot verletzt (`nichtVereinbar`); Art 9 EMRK verletzt (unverhältnismäßig; das offene Ziel schlägt den Mangel nicht); Gleichheitssatz verboten nach Satz 1. -/
theorem ergebnis_nach_g4 :
    BVG.Individualantrag.pruefe sachverhaltAntrag = .zulaessig ∧
    BVG.SchuleNeutralitaet.pruefe { selektiv := .ja, gerechtfertigt := .nein } = .nichtVereinbar ∧
    pruefeArt9 sachverhaltArt9 = .verletzt .unverhaeltnismaessig ∧
    BVG.Gleichheit.pruefe sachverhaltGleichheit = .verboten .satz1 := by
  decide

/-- Gegenprobe: Ohne die Wertungen des VfGH bleibt es offen. Ist die Rechtfertigung offen, ist der Neutralitätsmaßstab `offen`; die Verhältnismäßigkeit offen: `offen` bei Art 9 EMRK (die Zielverfolgung ist ohnehin offen); ohne die Wertung zum zumutbaren Weg ist der Antrag `offen`. -/
theorem gegenprobe :
    BVG.SchuleNeutralitaet.pruefe { selektiv := .ja, gerechtfertigt := .offen } = .offen ∧
    pruefeArt9 { sachverhaltArt9 with verhaeltnismaessig := .offen } = .offen .ziel ∧
    BVG.Individualantrag.pruefe { sachverhaltAntrag with keinAndererWeg := .offen } = .offen .keinAndererWeg := by
  decide

end AustrianLawLean.Praxisfaelle.KopftuchverbotVolksschule

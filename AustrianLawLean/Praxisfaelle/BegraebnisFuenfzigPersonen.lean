import AustrianLawLean.EMRK.Religionsfreiheit
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.EMRK.Eingriff

/-!
# Praxisfall 27: Begräbnis mit höchstens 50 Personen (Art 9 und Art 8 EMRK, 2. COVID-19-Notmaßnahmenverordnung)

Der VfGH stellt auf Antrag einer Person, die wegen der Beschränkung nicht am Begräbnis ihrer Tante teilnehmen konnte, fest, dass die Wortfolge „mit höchstens 50 Personen“ in § 12 Abs 1 Z 7 der 2. COVID-19-Notmaßnahmenverordnung gesetzwidrig war (die Verordnung war schon außer Kraft getreten): Die
Beschränkung der Teilnehmerzahl bei Begräbnissen war in ihrer konkreten Ausgestaltung unverhältnismäßig (Art 8 und Art 9 EMRK).

## Entscheidung

* **Gericht, Geschäftszahl, Datum:** VfGH V2/2021, 24. 6. 2021
* **ECLI:** ECLI:AT:VFGH:2021:V2.2021
* **RIS-Dokumentnummer:** JFT_20210624_21V00002_00 (Rechtssatz: JFR_20210624_21V00002_01)
* **Angewandter Rechtssatz (RIS):** „Der VfGH bezweifelt nicht, dass die Beschränkung der Teilnahme an Begräbnissen (auch) von Familienangehörigen durch §12 Abs1 Z7 der 2. COVID-19-NotMV auf einer gesetzlichen Grundlage (§5 COVID-19-MG) beruht, legitime Ziele verfolgt und zur Zielerreichung geeignet ist. Anders als die verordnungserlassende Behörde ist der VfGH jedoch der Auffassung, dass die Beschränkung der Teilnehmerzahl in der konkreten Ausgestaltung bei gesamthafter Betrachtung unverhältnismäßig war“.
* **Tragende Stelle (RIS-Volltext):** „Die letzte Verabschiedung von nahestehenden Verstorbenen gilt vielen Menschen als wesentlich und ist weder wiederhol- noch substituierbar.“ Zum Schutzbereich: Die Regelung greife „in den Schutzbereich des Grundrechtes auf Achtung des Privat- und Familienlebens (Art8 EMRK) ein“ und, „soweit sie Begräbnisse nach religiösem Ritus erfasst, auch in den Schutzbereich der verfassungsgesetzlich gewährleisteten Religionsfreiheit“.
* **Spruch:** Die Wortfolge „mit höchstens 50 Personen“ in § 12 Abs 1 Z 7 der 2. COVID-19-NotMV, BGBl II Nr 598/2020, „war gesetzwidrig“. Die Antragstellerin erhält Kostenersatz von € 2.856,– binnen 14 Tagen.

## Sachverhalt

Nach der Darstellung der Entscheidung (Vorbringen der Antragstellerin; keine eigenen Feststellungen des VfGH): Die Verordnung wurde am 22. Dezember 2020 kundgemacht und trat am 26. Dezember 2020 in Kraft (bis Ablauf des 4. Jänner 2021). Die Tante der Antragstellerin starb am 25. Dezember 2020; ihr Begräbnis fand am 30. Dezember 2020
statt. Wegen der Beschränkung auf 50 Personen konnten Nichten und andere Verwandte nicht teilnehmen. Der Antrag nach Art 139 Abs 1 Z 3 B-VG wurde am 4. Jänner 2021 eingebracht.

## Wertungen des Gerichts

* **Schutzbereich (Wertung des VfGH):** Art 8 EMRK betroffen (`ja`); Art 9 EMRK betroffen, soweit Begräbnisse nach religiösem Ritus erfasst sind. Ob das auch für ein nichtreligiöses Begräbnis gilt, sagt der VfGH nicht: Das Modell setzt den Schutzbereich von Art 9 dann auf `offen`, nicht auf `nein`.
* **Gesetzliche Grundlage (Wertung des VfGH):** § 5 COVID-19-MG; `ja`. **Legitime Ziele, Eignung (Wertung des VfGH):** „legitime Ziele“, ohne sie im Rechtssatz zu nennen (in der Entscheidung nennt der Bundesminister in seiner Äußerung den „Schutz der Gesundheit“ und den Schutz der Rechte anderer auf Leben und Gesundheit; ob der VfGH das so übernimmt, sagt der Rechtssatz nicht). Das Modell setzt das Ziel `gesundheit` ein (**Annahme des Modells**: Der Rechtssatz nennt kein Ziel aus dem Katalog des Art 9 Abs 2 EMRK; die Einordnung als Gesundheit folgt dem Zweck der Verordnung, der Eindämmung von COVID-19), Zielverfolgung `ja`.
* **Verhältnismäßigkeit (Wertung des VfGH):** `nein`: „bei gesamthafter Betrachtung unverhältnismäßig“, mit dem besonderen Gewicht des Eingriffs („weder wiederhol- noch substituierbar“) und dem Vergleich mit den Versammlungen und den Ausnahmetatbeständen in § 12.
* **Totenwache und Totenmesse (Wertung des VfGH):** Nach § 15 Abs 1 Z 4 der Verordnung gilt sie für Veranstaltungen zur Religionsausübung nicht; die Antragstellerin war daher nicht gehindert, an „Gebeten bei einer Totenwache in der Leichenhalle“ und an der Totenmesse teilzunehmen. Betroffen war sie durch § 12 Abs 1 Z 7, soweit er Begräbnisse im engeren Sinn (Zug zum Friedhof und Grablegung) erfasst. Das Modell rechnet das nicht nach.

## Ergebnis

Spruch: Die Wortfolge war gesetzwidrig. Das Modell kommt mit den Wertungen des VfGH zum selben Ergebnis: `verletzt`, Mangel `unverhaeltnismaessig`, nach Art 9 EMRK (religiöser Ritus) und nach Art 8 EMRK.

## Verwendete Module

* `AustrianLawLean.EMRK.Religionsfreiheit`: `pruefeArt9`, `sachverhalt`, `Lebensbereich`
* `AustrianLawLean.EMRK.Eingriff`: `pruefe`, `art8`
* `AustrianLawLean.Grundlagen.Datum`: `toTag`, `le`

## Nicht nachgerechnet

* Die Zulässigkeit des Individualantrags, die Prüfung der Ausgangsregelung (§ 1), der Betretungsverbote (§ 5), der Freizügigkeit und der Erwerbsfreiheit, die Dokumentation der Entscheidungsgrundlagen und der Vergleich mit den Versammlungen (Gleichheitssatz).
* Das COVID-19-Maßnahmengesetz, die Folgeverordnungen und ihre Verlängerungen (bis 24. Jänner 2021), die Aufhebung selbst (Rechtsfolge nach Art 139 B-VG) und die Kosten.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Praxisfaelle.BegraebnisFuenfzigPersonen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.EMRK
open AustrianLawLean.EMRK.Religionsfreiheit

/-- Tag der Kundmachung der 2. COVID-19-NotMV. -/
def kundmachung : Datum := ⟨2020, 12, 22⟩
/-- Tag des Inkrafttretens. -/
def inkrafttreten : Datum := ⟨2020, 12, 26⟩
/-- Letzter Tag der ursprünglichen Geltungsdauer („mit Ablauf des 4. Jänner 2021“). Spätere Verlängerungen sind nicht modelliert. -/
def geltungsEnde : Datum := ⟨2021, 1, 4⟩
/-- Tag des Todes der Tante. -/
def tod : Datum := ⟨2020, 12, 25⟩
/-- Tag des Begräbnisses. -/
def begraebnis : Datum := ⟨2020, 12, 30⟩
/-- Tag der Antragstellung. -/
def antrag : Datum := ⟨2021, 1, 4⟩
/-- Tag der Entscheidung des VfGH. -/
def entscheidung : Datum := ⟨2021, 6, 24⟩

/-- Die Zahlen der Entscheidung: vier Tage von der Kundmachung bis zum Inkrafttreten, fünf Tage vom Tod bis zum Begräbnis, 171 Tage von der Antragstellung bis zur Entscheidung. -/
theorem zahlen_der_entscheidung :
    inkrafttreten.toTag - kundmachung.toTag = 4 ∧ begraebnis.toTag - tod.toTag = 5 ∧
    entscheidung.toTag - antrag.toTag = 171 := by
  decide

/-- Lag der Tag in der ursprünglichen Geltungsdauer (26. Dezember 2020 bis 4. Jänner 2021)? -/
def inGeltung (d : Datum) : Bool := Datum.le inkrafttreten d && Datum.le d geltungsEnde

/-- Grenzen beidseitig: am 25. Dezember 2020 noch nicht, am 26. Dezember 2020 ja; am 4. Jänner 2021 ja, am 5. Jänner 2021 nicht mehr (ursprüngliche Geltungsdauer); das Begräbnis lag mittendrin. -/
theorem geltung_grenzen :
    inGeltung ⟨2020, 12, 25⟩ = false ∧ inGeltung ⟨2020, 12, 26⟩ = true ∧
    inGeltung ⟨2021, 1, 4⟩ = true ∧ inGeltung ⟨2021, 1, 5⟩ = false ∧ inGeltung begraebnis = true := by
  decide

/-- Die Teilnehmergrenze der angefochtenen Wortfolge „mit höchstens 50 Personen“: erlaubt sind höchstens 50. -/
def innerhalbGrenze (teilnehmer : Nat) : Bool := decide (teilnehmer ≤ 50)

/-- Grenzen beidseitig: 50 Personen noch innerhalb der Grenze, 51 nicht mehr. -/
theorem grenze_fuenfzig : innerhalbGrenze 50 = true ∧ innerhalbGrenze 51 = false := by decide

/-- Der Sachverhalt nach den Wertungen des VfGH: Schutzbereich nach dem Lebensbereich (Art 9) bzw. Art 8 (`ja`), Eingriff, Grundlage `ja`, Ziel `gesundheit` (Annahme des Modells), Zielverfolgung `ja`, Verhältnismäßigkeit `nein`. -/
def sachverhaltArt9 (l : Lebensbereich) : Eingriff.Sachverhalt Art9Ziel :=
  sachverhalt l true .ja (some .gesundheit) .ja .nein

/-- Dasselbe für Art 8 EMRK (Schutzbereich `ja`, Ziel Gesundheit). -/
def sachverhaltArt8 : Eingriff.Sachverhalt Eingriff.Ziel :=
  { schutzbereich := .ja, eingriff := true, gesetzlicheGrundlage := .ja, ziel := some .gesundheit, zielVerfolgt := .ja,
    verhaeltnismaessig := .nein }

/-- Das Ergebnis: Begräbnis nach religiösem Ritus: verletzt, unverhältnismäßig, nach Art 9 und nach Art 8 EMRK. -/
theorem ergebnis_religioeses_begraebnis :
    pruefeArt9 (sachverhaltArt9 { religion := .ja }) = .verletzt .unverhaeltnismaessig ∧
    Eingriff.pruefe Eingriff.art8 sachverhaltArt8 = .verletzt .unverhaeltnismaessig := by
  decide

/-- Ein Begräbnis ohne religiösen Ritus: Art 8 EMRK verletzt (der VfGH nennt Art 8 unabhängig vom Ritus), für Art 9 ist der Schutzbereich offen, nicht `nein`
    (der VfGH sagt dazu nichts). -/
theorem ergebnis_nichtreligioeses_begraebnis :
    pruefeArt9 (sachverhaltArt9 {}) = .offen .schutzbereich ∧
    Eingriff.pruefe Eingriff.art8 sachverhaltArt8 = .verletzt .unverhaeltnismaessig := by
  decide

/-- Wertungen verfeinern, Ergebnis kippt nicht: Wäre die Verhältnismäßigkeit offen geblieben, wäre das Ergebnis offen (nie „gerechtfertigt“); mit `ja` gerechtfertigt (die Gegenprobe: die Wertung des VfGH trägt das Ergebnis). -/
theorem gegenprobe :
    pruefeArt9 { sachverhaltArt9 { religion := .ja } with verhaeltnismaessig := .offen } = .offen .verhaeltnismaessigkeit ∧
    pruefeArt9 { sachverhaltArt9 { religion := .ja } with verhaeltnismaessig := .ja } = .gerechtfertigt := by
  decide

end AustrianLawLean.Praxisfaelle.BegraebnisFuenfzigPersonen

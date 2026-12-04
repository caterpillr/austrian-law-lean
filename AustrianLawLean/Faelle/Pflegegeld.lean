import AustrianLawLean.BPGG.Pflegegeld
import AustrianLawLean.ASVG.Pflichtversicherung
import AustrianLawLean.APG.Pensionskonto
import AustrianLawLean.AlVG.Arbeitslosengeld

/-!
# Fall 2.5: Pflegegeld für die Mutter

## Sachverhalt

Lena arbeitet in Vollzeit als Angestellte und verdient 2 800 Euro brutto im Monat (vierzehnmal im Jahr).
Ihre Mutter Hilde, Pensionistin, wohnt allein und braucht seit Jahresbeginn 2026 Hilfe: im Durchschnitt 80
Stunden Pflege im Monat, voraussichtlich auf Dauer. Im Juli 2026 verschlechtert sich ihr Zustand auf 130
Stunden, später (nach einer Demenzdiagnose) auf 190 Stunden mit dauernder Anwesenheit einer Pflegeperson
wegen Eigengefährdung. Lena beantragt jeweils die Erhöhung des Pflegegeldes. Weil sie die Pflege neben der
Vollzeit nicht mehr schafft, reduziert sie ihre Arbeitszeit auf eine geringfügige Beschäftigung mit 500
Euro im Monat.

Welche Stufe und welchen Betrag bekommt Hilde, ab wann wirkt die Erhöhung? Was ändert sich für Lenas
Versicherung, ihre Anwartschaft auf Arbeitslosengeld und ihre spätere Pension? Gibt es Abhilfe?

## Was der Fall zeigt

* **Stufen (`hilde_stufen`):** 80 Stunden ergeben Stufe 1 (206,20 Euro im Jahr 2026), 130 Stunden Stufe 3
  (592,60 Euro), 190 Stunden mit dauernder Anwesenheit wegen Eigengefährdung Stufe 6 (1 685,40 Euro).
  Über 180 Stunden ohne ein solches Merkmal wäre es nur Stufe 4. Die Beträge für 2027 stehen noch nicht
  fest.
* **Wirksamkeit (`hilde_erhoehung_wirkt_ab`):** Die Erhöhung wirkt ab dem Monat nach der Geltendmachung
  (§ 9 Abs 5 Z 2 BPGG); ein im Juli (Monat 7) gestellter Antrag wirkt ab August.
* **Geringfügig heißt nur unfallversichert (`lena_versicherung`):** Mit 500 Euro im Monat (unter der
  Grenze, im Modell 551,10 Euro für 2026, siehe `ASVG/Pflichtversicherung.lean`) ist Lena nicht mehr kranken- und pensionsversichert, auch nicht
  arbeitslosenversichert. Nimmt sie eine zweite Beschäftigung mit 300 Euro an, zählen beide zusammen (800
  Euro) und beide sind wieder vollversichert.
* **Abhilfe (`lena_abhilfe`):** Da Hilde mindestens Stufe 3 hat, kann sich Lena für die Zeit der Pflege in
  der Pensionsversicherung selbst versichern (§ 18b ASVG), sofern ihre Arbeitskraft erheblich beansprucht
  wird (Parameter); in der Krankenversicherung steht ihr die Selbstversicherung nach § 19a ASVG offen.
  Bei Stufe 1 oder 2 (Hildes Lage im Jänner) hätte sie § 18b nicht gehabt.
* **Pension (`lena_pension`):** Ein Jahr mit 2 800 Euro mal 14 (39 200 Euro) bringt 697,76 Euro
  Teilgutschrift, auf die Pension im Monat umgelegt 49,84 Euro (vor Aufwertung und Abschlag). Ein Jahr als nur geringfügig Beschäftigte bringt ohne
  Pensionsversicherung nichts auf das Konto. Was die Selbstversicherung nach § 18b gutschreibt, ist
  nicht modelliert.
* **Arbeitslosengeld (`lena_anwartschaft`):** Hat Lena nach einem Jahr Geringfügigkeit noch 52 Wochen
  Beschäftigung in den letzten 24 Monaten, ist die Anwartschaft bei erstmaliger Inanspruchnahme noch
  erfüllt; nach 18 Monaten Geringfügigkeit (26 Wochen) nicht mehr.

## Verwendete Normen

RIS, geltende Fassung am 4. Dezember 2026, CC BY 4.0. Der Wortlaut steht in den importierten Modulen:
BPGG § 4 (`NOR40168007`), § 5 (`NOR40215950`), § 9 (`NOR40130107`), Verordnung BGBl. II Nr. 263/2025
Art. 3 § 1 (`NOR40273001`); ASVG § 5 (`NOR40264322`), § 7 (`NOR40276428`), § 18b (`NOR40250330`), § 19a
(`NOR40088140`); APG § 11 (`NOR40071308`), § 12 (`NOR40060236`), § 5 (`NOR40270638`); AlVG § 1
(`NOR40269857`), § 14 (`NOR40210695`).

## Nicht modelliert

* Ob Hilde zum Personenkreis des § 3 BPGG gehört (Pensionsbezug), die Begutachtung, die Einstufungsverordnung
  und der Erschwerniszuschlag für Demenz (§ 4 Abs 5 und 6 BPGG, hier steckt er in den angenommenen
  Stunden).
* Die Beiträge zur Selbstversicherung, die Beitragsgrundlage, wer sie zahlt, und die Gutschrift auf dem
  Pensionskonto für die Zeit der Selbstversicherung; ob Lena „nahe Angehörige“ ist (Parameter, hier ja),
  Pflegekarenz und Pflegeteilzeit (AVRAG), Pflegekarenzgeld und die Abfertigung neu.
* Die Rahmenfristerstreckung (§ 15 AlVG), die Kündigung wegen Arbeitszeitreduktion und die Zustimmung des
  Dienstgebers; Lenas Pensionsalter (Jahrgang und Abschläge, siehe `APG.Pension`).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Faelle.Pflegegeld

open BPGG.Pflegegeld ASVG.Pflichtversicherung

/-- Hildes Pflegebedarf im Jänner 2026: 80 Stunden. -/
def hildeJaenner : Pflegebedarf := { minutenMonat := stunden 80 }

/-- Nach der Verschlechterung im Juli: 130 Stunden. -/
def hildeJuli : Pflegebedarf := { minutenMonat := stunden 130 }

/-- Nach der Demenzdiagnose: 190 Stunden, dauernde Anwesenheit wegen Eigengefährdung. -/
def hildeDemenz : Pflegebedarf := { minutenMonat := stunden 190, dauerndeAnwesenheit := true }

/-- Teil 1: Die Stufen und die Beträge 2026; über 180 Stunden ohne Merkmal nur Stufe 4. -/
theorem hilde_stufen :
    stufe hildeJaenner = .s1 ∧ betrag2026 (stufe hildeJaenner) = 20620 ∧
    stufe hildeJuli = .s3 ∧ betrag2026 (stufe hildeJuli) = 59260 ∧
    stufe hildeDemenz = .s6 ∧ betrag2026 (stufe hildeDemenz) = 168540 ∧
    stufe { hildeDemenz with dauerndeAnwesenheit := false } = .s4 := by
  decide

/-- Teil 2: Die Erhöhung wegen der Verschlechterung im Juli (Monat 7) wirkt ab August (Monat 8); eine
    Herabsetzung wirkte erst ab September. -/
theorem hilde_erhoehung_wirkt_ab : wirksamAb true 7 = 8 ∧ wirksamAb false 7 = 9 := by
  decide

/-- Lenas Beschäftigung: vollzeit 2 800 Euro, danach geringfügig 500 Euro. -/
def lenaVollzeit : Beschaeftigung := { art := .dienstnehmer, entgelt := 280000 }

/-- Lena nach der Reduktion. -/
def lenaGeringfuegig : Beschaeftigung := { art := .dienstnehmer, entgelt := 50000 }

/-- Teil 3: Vollzeit vollversichert (und arbeitslosenversichert); mit 500 Euro nur unfallversichert und
    nicht arbeitslosenversichert; mit einer zweiten Beschäftigung zu 300 Euro zusammen 800 Euro: wieder
    vollversichert und arbeitslosenversichert. -/
theorem lena_versicherung :
    versicherung grenze2026 lenaVollzeit 0 = .vollversichert ∧
    versicherung grenze2026 lenaGeringfuegig 0 = .nurUnfallversichert ∧
    AlVG.Arbeitslosengeld.arbeitslosenversichert grenze2026 lenaVollzeit 0 = true ∧
    AlVG.Arbeitslosengeld.arbeitslosenversichert grenze2026 lenaGeringfuegig 0 = false ∧
    versicherung grenze2026 lenaGeringfuegig 30000 = .vollversichert ∧
    AlVG.Arbeitslosengeld.arbeitslosenversichert grenze2026 lenaGeringfuegig 30000 = true := by
  decide

/-- Lena als Pflegende: nahe Angehörige, erhebliche Beanspruchung (Annahme). -/
def lena : Pflegende := { naherAngehoeriger := true, erheblicheBeanspruchung := true }

/-- Teil 4: Abhilfe. Bei Hildes Stufe 3 (ab Juli) und Stufe 6 kann sich Lena nach § 18b ASVG in der
    Pensionsversicherung selbstversichern, bei Stufe 1 im Jänner nicht; die Selbstversicherung nach § 19a
    ASVG in der Kranken- und Pensionsversicherung steht ihr als geringfügig Beschäftigte offen (wenn sie
    sonst nirgends pflichtversichert ist und keine Pension bezieht). -/
theorem lena_abhilfe :
    pflegeSelbstversicherung (stufe hildeJaenner) lena = false ∧
    pflegeSelbstversicherung (stufe hildeJuli) lena = true ∧
    pflegeSelbstversicherung (stufe hildeDemenz) lena = true ∧
    selbstversicherungGeringfuegig (geringfuegig grenze2026 lenaGeringfuegig 0) true false false = true := by
  decide

/-- Teil 5: Pension. Ein Jahr Vollzeit (2 800 Euro mal 14 gleich 39 200 Euro, 3 920 000 Cent) ergibt
    697,76 Euro Teilgutschrift, durch 14 geteilt 49,84 Euro Pension im Monat; ohne Beitragsgrundlage
    (geringfügig, keine Pensionsversicherung) ist die Teilgutschrift 0. -/
theorem lena_pension :
    APG.Pensionskonto.teilgutschrift ASVG.Beitragsgrundlage.hbgTag2026 3920000 = 69776 ∧
    APG.Pensionskonto.pensionMonat (APG.Pensionskonto.teilgutschrift ASVG.Beitragsgrundlage.hbgTag2026
      3920000) = 4984 ∧
    APG.Pensionskonto.teilgutschrift ASVG.Beitragsgrundlage.hbgTag2026 0 = 0 := by
  decide

/-- Teil 6: Arbeitslosengeld-Anwartschaft. Nach zwölf Monaten Geringfügigkeit hat Lena in den letzten 24
    Monaten noch 52 Wochen Beschäftigung (erstmalige Inanspruchnahme: erfüllt); nach 18 Monaten nur noch
    26 Wochen (nicht erfüllt, in zwölf Monaten 0 Wochen). -/
theorem lena_anwartschaft :
    AlVG.Arbeitslosengeld.anwartschaft true 46 ⟨52, 0⟩ = true ∧
    AlVG.Arbeitslosengeld.anwartschaft true 46 ⟨26, 0⟩ = false := by
  decide

end AustrianLawLean.Faelle.Pflegegeld

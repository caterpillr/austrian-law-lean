import AustrianLawLean.OTPG.Grundsaetze
import AustrianLawLean.OTPG.Verstorbene
import AustrianLawLean.OTPG.Lebendspende
import AustrianLawLean.OTPG.Strafbestimmungen
import AustrianLawLean.PatVG.Patientenverfuegung

/-!
# Fall 1.11: Die Niere für den Onkel und die Frage, wer Organe nach dem Tod verweigern kann

## Sachverhalt

Gerhard Brandl (61) braucht eine Spenderniere. Sein Neffe Jonas, geboren am 6. Dezember 2008, will ihm
am Montag, 7. Dezember 2026, eine Niere spenden; er ist aufgeklärt (Arzt, umfassend, mündlich und
schriftlich), hat schriftlich eingewilligt, datiert und unterschrieben, ist untersucht, und ein ernstes
Risiko besteht nicht. Die Eltern sind einverstanden. Am Samstag, 5. Dezember, wäre die Entnahme schon
einmal vorgesehen gewesen. Gerhards Cousine Clara bietet ebenfalls eine Niere an, aber nur gegen 15 000
Euro, und sie will nebenbei den Verdienstentgang für zwei Wochen Krankenstand ersetzt haben.

Später im Winter stirbt Gerhards Vater Josef (84) im Spital. Seine Patientenverfügung lehnt künstliche
Beatmung ab (nach Errichtung ohne Belehrung, daher nur beachtlich, nicht verbindlich); eine
Organspende erwähnt sie nicht. Im Widerspruchsregister ist er nicht eingetragen; seine Kinder wollen
„das nicht“. Der Tod ist von einer unbeteiligten Ärztin festgestellt, die Entnahmeeinheit hat beim
Register angefragt. Und Gerhards Enkelin Mia (15) verunglückt; ihre Eltern haben sie vor drei Jahren im
Widerspruchsregister eintragen lassen.

Was gilt für Jonas am 5. und am 7. Dezember, für Clara und für Josef und Mia? Und was droht, wenn
trotzdem entnommen wird?

## Was der Fall zeigt

Vier Module des OTPG und zwei Anschlüsse an vorhandene Module:

* **Der Geburtstag entscheidet (`jonas_am_5_und_6_dezember`):** Am 5. Dezember ist Jonas 17 (nach
  `Grundlagen/Lebensalter.lean`), die Entnahme unzulässig nach § 8 Abs 1 OTPG, auch wenn die Eltern
  zustimmen. Am 6. Dezember ist er 18 und, weil sonst alles erfüllt ist (einschließlich der
  vermuteten Entscheidungsfähigkeit nach § 24 Abs 2 Satz 2 ABGB, `entscheidungsfaehig := true`, und
  der im Sachverhalt gesetzten Wertungen), kommt das Modell auf `zulaessig`. Das ist ein Ergebnis
  über die modellierten Hürden, kein ärztliches Urteil.
* **Geld:** Die 15 000 Euro für die Niere sind verboten und das Geschäft ist nichtig (§ 4 Abs 2, 5);
  der Verdienstentgang ist als angemessene Entschädigung eines lebenden Spenders ausgenommen (§ 4 Abs 3).
  Wer 15 000 Euro verspricht, begeht eine Verwaltungsübertretung nach § 18 Abs 2 Z 1 (bis zu 36 340
  Euro; `clara`).
* **Josef: Angehörige können nicht widersprechen (`josef`):** Weder die Patientenverfügung (sie
  lehnt Behandlung ab, nicht Organspende; Status nach `PatVG` nur beachtlich, Annahme: die Wissenschaft hat sich nicht
  wesentlich geändert) noch der Wunsch der
  Kinder ist eine Erklärung im Sinn des § 5 Abs 1 Satz 3. Die Entnahme ist nach dem Wortlaut nicht
  unzulässig. Hätte die Patientenverfügung die Organspende **ausdrücklich** abgelehnt und läge sie den
  Ärzten vor, wäre sie dagegen eine Erklärung (Anwendung des Wortlauts, nicht Rechtsprechung; das
  Modell trägt sie dann als `vomVerstorbenen` und `liegtAerztenVor` ein).
* **Mia: Der Vertreter kann vorsorgen (`mia`):** Der Widerspruch der Eltern als gesetzliche Vertreter
  vor ihrem Tod, im Register eingetragen, macht die Entnahme unzulässig. Wird trotzdem entnommen, ist es
  Abs 2 Z 4 (bis zu 36 340 Euro).

## Verwendete Normen

RIS, geltende Fassung am 5. Dezember 2026, CC BY 4.0. Der Wortlaut steht in den importierten Modulen:
OTPG § 4 (`NOR40277942`), § 5 (`NOR40144654`), § 6 (`NOR40203870`), § 7 (`NOR40203871`), § 8
(`NOR40144657`), § 9 (`NOR40144658`), § 18 (`NOR40277947`); PatVG § 2 (`NOR40211860`) und
§§ 3 bis 10 im Modul `PatVG/Patientenverfuegung.lean`; ABGB § 21 (`NOR40192976`), §§ 902 und 903
(`NOR12018626`, `NOR12018627`).

## Nicht modelliert

* Das Alter am Stichtag rechnet das Modell nach §§ 902, 903 ABGB aus dem Kalenderdatum; Uhrzeit und
  Zeitzonen der Entnahme sind nicht modelliert.
* Die Kriterien der Todesfeststellung (Hirntod), die Eignung des Organs, die Zuteilung nach
  Eurotransplant, die Echtheitsprüfung, wenn Josefs Kinder berichten, er habe mündlich abgelehnt (nach der
  Verwaltungsinformation des Ministeriums zählt eine so überbrachte Erklärung, siehe
  `OTPG/Verstorbene`, `muendliche_erklaerung_ueber_angehoerige`; im Fall wollen die Kinder es nur selbst
  nicht); Rückabwicklung des nichtigen Geschäfts mit Clara; Strafrecht außerhalb des OTPG.
* Die Nachsorge für Jonas (§ 9) und die Täterschaft im Verwaltungsstrafverfahren.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Faelle.Spenderniere

open Grundlagen OTPG

/-- Jonas, geboren am 6. Dezember 2008. -/
def jonasGeburt : Datum := ⟨2008, 12, 6⟩

/-- Jonas’ Spende, vollständig und unterschrieben (Annahmen: entscheidungsfähig über
    `entscheidungsfaehig := true` nach der Zweifelsvermutung bei Volljährigen gemäß § 24 Abs 2 Satz 2
    ABGB sowie die Wertungen wie im Sachverhalt: freiwillig `.ja`, umfassend aufgeklärt `.ja`, kein
    ernstes Risiko `.nein`): Alter ist eine Frage des Stichtags. -/
def jonas (stichtag : Datum) : Lebendspende.Spende :=
  { Lebendspende.vollstaendig with lebensalter := Datum.lebensalter jonasGeburt stichtag }

/-- Teil 1: Am 5. Dezember 2026 ist Jonas 17 und die Entnahme unzulässig (§ 8 Abs 1), am 6. Dezember
    18 und sie ist nach den modellierten Hürden unter den genannten Annahmen (`entscheidungsfaehig := true`
    nach der Zweifelsvermutung bei Volljährigen gemäß § 24 Abs 2 Satz 2 ABGB sowie die gesetzten Wertungen)
    zulässig (bliebe etwa das Risiko offen, meldet das Modell `wertungOffen` bzw. bei `Verstoss.ausSpende`
    `offen`). Der Verstoß einer Entnahme am 5. wäre Abs 2 Z 8 mit bis zu 36 340 Euro (`Verstoss.ausSpende`). -/
theorem jonas_am_5_und_6_dezember :
    Datum.lebensalter jonasGeburt ⟨2026, 12, 5⟩ = 17 ∧
    (jonas ⟨2026, 12, 5⟩).ergebnis = .unzulaessigMinderjaehrig ∧
    Strafbestimmungen.Verstoss.ausSpende (jonas ⟨2026, 12, 5⟩) = .verstoss .a2z8 ∧
    Datum.lebensalter jonasGeburt ⟨2026, 12, 6⟩ = 18 ∧
    (jonas ⟨2026, 12, 6⟩).ergebnis = .zulaessig ∧
    (jonas ⟨2026, 12, 7⟩).ergebnis = .zulaessig ∧
    ({ jonas ⟨2026, 12, 6⟩ with ernstesRisiko := .offen } : Lebendspende.Spende).ergebnis
      = .wertungOffen ∧
    Strafbestimmungen.Verstoss.ausSpende { jonas ⟨2026, 12, 6⟩ with ernstesRisiko := .offen }
      = .offen := by
  decide

/-- Teil 2: Clara. 15 000 Euro für die Niere sind verboten und nichtig und, wenn versprochen, Abs 2
    Z 1 mit bis zu 36 340 Euro und strafbarem Versuch; der Verdienstentgang ist als angemessene
    Entschädigung ausgenommen. Mit Gewinnzusage ist die Spende selbst auch nicht zulässig. -/
theorem clara :
    Grundsaetze.Leistung.gewinnOderVorteil.beurteilung true = .verbotenNichtig ∧
    Strafbestimmungen.Verstoss.ausLeistung .gewinnOderVorteil = some .a2z1 ∧
    (Strafbestimmungen.Verstoss.a2z1).hoechststrafe false = 36340 ∧
    (Strafbestimmungen.Verstoss.a2z1).versuchStrafbar = some true ∧
    (Grundsaetze.Leistung.entschaedigung true).beurteilung true = .erlaubt ∧
    ({ Lebendspende.vollstaendig with gewinnZugewendetOderVersprochen := true }
      : Lebendspende.Spende).ergebnis = .unzulaessigNichtFreiwilligOderEntgeltlich := by
  decide

/-- Josefs Patientenverfügung: höchstpersönlich und entscheidungsfähig errichtet, aber ohne
    dokumentierte Aufklärung und Form (§§ 5, 6 PatVG): nur beachtlich. **Annahme:** Die medizinische Wissenschaft
    hat sich im Hinblick auf den Inhalt nicht wesentlich geändert (§ 10 Abs 1 Z 3 PatVG, ausdrücklich `.nein`);
    bei offener Wertung wäre der Status `unwirksamkeitOffen`. -/
def josefsVerfuegung : PatVG.Patientenverfuegung.Verfuegung :=
  { wissenschaftWesentlichGeaendert := .nein }

/-- Teil 3: Josef. Die Patientenverfügung ist nur beachtlich, und weder sie noch der Wunsch der
    Kinder ist eine Erklärung nach § 5 Abs 1 Satz 3 OTPG. Mit festgestelltem Tod und
    Registerabfrage ist die Entnahme zulässig (Annahme: die Entnahmeeinheit ist geeignet, `.ja`; die Wertung
    ist seit AP 177 eine `Wertung`). Läge dagegen eine ausdrückliche, den Ärzten vorliegende
    Ablehnung vor (hier als Erklärung eingetragen), wäre sie unzulässig. -/
theorem josef :
    PatVG.Patientenverfuegung.status josefsVerfuegung 0 = .beachtlich ∧
    ({ todFestgestellt := true, registerAbgefragt := true, entnahmeeinheitGeeignet := .ja,
       widerspruch := { vonAngehoerigen := true } } : Verstorbene.Entnahme).ergebnis = .zulaessig ∧
    ({ todFestgestellt := true, registerAbgefragt := true, entnahmeeinheitGeeignet := .ja,
       widerspruch := { vomVerstorbenen := true, liegtAerztenVor := true } }
        : Verstorbene.Entnahme).ergebnis = .unzulaessigWiderspruch := by
  decide

/-- Teil 4: Mia (15). Der Widerspruch der Eltern vor ihrem Tod, im Register eingetragen, macht die
    Entnahme unzulässig; eine trotzdem durchgeführte Entnahme ist Abs 2 Z 4 (bis 36 340 Euro). -/
theorem mia :
    let e : Verstorbene.Entnahme :=
      { todFestgestellt := true, registerAbgefragt := true,
        widerspruch := { vomVertreterVorTod := true, imRegister := true } }
    e.ergebnis = .unzulaessigWiderspruch ∧
    Strafbestimmungen.Verstoss.ausEntnahme e.ergebnis = .verstoss .a2z4 ∧
    (Strafbestimmungen.Verstoss.a2z4).hoechststrafe false = 36340 := by
  decide

end AustrianLawLean.Faelle.Spenderniere

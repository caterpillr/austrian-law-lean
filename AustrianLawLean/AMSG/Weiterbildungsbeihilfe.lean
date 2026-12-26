import AustrianLawLean.AVRAG.Weiterbildung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.DatumZurueck

/-!
# Weiterbildungsbeihilfe (§ 37e AMSG)

Fassung: RIS, geltende Fassung am 5. Dezember 2026, CC BY 4.0. Arbeitsmarktservicegesetz (AMSG,
Gesetzesnummer 10008905): § 37e (`NOR40272313`), in dieser Fassung seit 1. Jänner 2026. Dieselbe
Fassung gilt mit `--datum 2027-06-01`; eine künftige Fassung ist nicht kundgemacht. Das ist die
heutige Förderung der Bildungskarenz und Bildungsteilzeit (politisch „Weiterbildungszeit“), die das
Weiterbildungsgeld und das Bildungsteilzeitgeld des AlVG (siehe `AlVG.Weiterbildungsgeld`) abgelöst hat.

Zitate:
* **§ 37e Abs 1 AMSG:** „Personen, die eine Bildungskarenz gemäß § 11 AVRAG oder eine Bildungsteilzeit
  gemäß § 11a AVRAG oder nach gleichartigen bundes- oder landesgesetzlichen Regelungen in Anspruch
  nehmen, kann vom Arbeitsmarktservice eine Weiterbildungsbeihilfe zur (teilweisen) Sicherung des
  Lebensunterhaltes gewährt werden.“
* **§ 37e Abs 2 Satz 1 und 4 AMSG:** „Der Verwaltungsrat hat auf Vorschlag des Vorstandes eine
  Richtlinie hinsichtlich der näheren Voraussetzungen sowie der Höhe und Dauer der
  Weiterbildungsbeihilfe festzulegen.“ und „Der Antrag auf Gewährung der Weiterbildungsbeihilfe kann
  frühestens drei Monate vor Beginn der Bildungskarenz oder Bildungsteilzeit gestellt werden.“
* **§ 37e Abs 3 AMSG:** „Das Ausmaß der Weiterbildungsmaßnahme muss mindestens 20 Wochenstunden, bei
  Personen mit Betreuungsverpflichtungen für Kinder bis zum vollendeten siebenten Lebensjahr, für die
  keine längere Betreuungsmöglichkeit besteht, mindestens 16 Wochenstunden betragen.“
* **§ 37e Abs 4 AMSG:** „Abweichend von § 34 Abs. 6 kann auch für Hochschulausbildungen oder
  Ausbildungen an einer Lehranstalt, deren Lehrprogramme zu staatlich anerkannten Lehrzielen führen,
  Weiterbildungsbeihilfe gewährt werden. Personen, die ein Master- oder Diplomstudium abgeschlossen
  haben, müssen mindestens 208 Wochen arbeitslosenversicherungspflichtig beschäftigt gewesen sein.
  Erfolgt die Weiterbildung in Form eines Studiums an einer im § 3 des Studienförderungsgesetzes 1992
  (StudFG), BGBl. Nr. 305/1992, genannten Einrichtung, so ist nach jeweils sechs Monaten (nach jedem
  Semester) ein Nachweis über die Ablegung von Prüfungen aus Pflicht- und Wahlfächern im Gesamtumfang
  von 20 ECTS-Punkten zu erbringen. Bei Personen mit Betreuungsverpflichtungen für Kinder bis zum
  vollendeten siebenten Lebensjahr, für die keine längere Betreuungsmöglichkeit besteht, sind 16
  ECTS-Punkte nachzuweisen.“
* **§ 37e Abs 5 AMSG:** „Vor Beginn der Bildungskarenz oder der Bildungsteilzeit muss die Person aus
  dem gemäß § 11 AVRAG karenzierten Arbeitsverhältnis oder dem Arbeitsverhältnis mit herabgesetzter
  Arbeitszeit gemäß § 11a AVRAG ununterbrochen zwölf Monate arbeitslosenversicherungspflichtig
  beschäftigt gewesen sein; bei einem befristeten Arbeitsverhältnis in einem Saisonbetrieb muss sie
  ununterbrochen drei Monate arbeitslosenversicherungspflichtig beschäftigt gewesen sein. Zeiten des
  Bezuges von Wochengeld und Kinderbetreuungsgeld zählen als arbeitslosenversicherungspflichtige
  Beschäftigungszeiten, ausgenommen diese Zeiten liegen in den letzten 26 Wochen vor Beginn der
  Bildungskarenz oder Bildungsteilzeit.“
* **§ 37e Abs 6 AMSG:** „Die Höhe der Weiterbildungsbeihilfe ist in der Richtlinie des
  Arbeitsmarktservice als einkommensabhängiges Stufenmodell festzulegen. Die Weiterbildungsbeihilfe wird
  für Personen, die eine Bildungskarenz vereinbart haben, mindestens in Höhe von 40,40 Euro täglich und
  höchstens in Höhe von 67,94 Euro täglich gewährt. Die Weiterbildungsbeihilfe ist ab dem Jahr 2026
  jährlich mit dem Anpassungsfaktor gemäß § 108f ASVG zu vervielfachen und kaufmännisch auf einen Cent
  zu runden.“
* **§ 37e Abs 7 AMSG:** „Arbeitgeber, die mit Beschäftigten, deren monatliches Bruttoentgelt die
  Hälfte der Höchstbeitragsgrundlage (§ 45 ASVG) beträgt oder übersteigt, eine Bildungskarenz
  vereinbaren, haben 15 Prozent der Weiterbildungsbeihilfe monatlich an die karenzierten Beschäftigten
  zu leisten. Die Weiterbildungsbeihilfe des Arbeitsmarktservice reduziert sich im gleichen Ausmaß.
  Zuschussleistungen des Arbeitgebers sind nur in einem Ausmaß zulässig, das die Geringfügigkeitsgrenze
  gemäß § 5 Abs. 2 ASVG nicht überschreitet. […] Personen, deren monatliches Bruttoentgelt weniger als
  die Hälfte der Höchstbeitragsgrundlage beträgt, haben vor der Weiterbildungsmaßnahme an einer
  Bildungsberatung teilzunehmen.“
* **§ 37e Abs 8 Satz 3 AMSG:** „Gebührt eine Weiterbildungsbeihilfe, besteht kein Anspruch auf einen
  Zusatzbetrag gemäß § 20 Abs. 6 AlVG.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

VwGH, Abfrage `ris.py judikatur "AMSG §37e" --gericht Vwgh`: keine einschlägige Entscheidung gesehen
(die Norm gilt in dieser Fassung erst seit 2025/2026). Dazu keine Aussage.

## Befunde

* **Kann, nicht muss (`Entscheidung`):** Das Modell liefert nie „gebührt“. Sind alle Voraussetzungen
  erfüllt, ist das Ergebnis `moeglich`: Das AMS „kann“ gewähren (Ermessen, kein Rechtsanspruch). Jede
  fehlende Voraussetzung hat einen eigenen Grund (`beispiele_gruende`).
* **20 Stunden Kurs sind Pflicht, auch bei Bildungsteilzeit (`kurs_zu_klein_nie_moeglich`):** Abs 3
  gilt für Bildungskarenz und Bildungsteilzeit; eine Weiterbildungsmaßnahme unter 20 (bei Betreuung
  16) Wochenstunden schließt die Beihilfe aus, einen Ersatz durch zusätzliche Lernzeiten wie früher
  nach § 26 AlVG kennt § 37e nicht.
* **Höhe zwischen 40,40 und 67,94 Euro (`karenz_hoehe_in_grenzen`):** Bei Bildungskarenz liegt die
  Beihilfe zwischen den gesetzlichen Grenzen; bei Bildungsteilzeit nennt das Gesetz keine Grenzen,
  nur die Richtlinie.
* **Der Arbeitgeber zahlt 15 Prozent, nur bei Bildungskarenz (`ams_anteil_hoechstens_beihilfe`,
  `teilzeit_kein_ag_anteil`):** Vereinbart ein Arbeitgeber eine Bildungskarenz mit einem Beschäftigten, dessen
  Bruttoentgelt mindestens die Hälfte der Höchstbeitragsgrundlage beträgt, zahlt das AMS nur 85 Prozent,
  der Arbeitgeber 15 Prozent; die Summe bleibt die Beihilfe. Bei Bildungsteilzeit nennt Abs 7 Satz 1 keinen
  Arbeitgeberanteil.

**Annahmen:** (1) Beträge in Cent. Die Grenzen 40,40 und 67,94 Euro sind die Gesetzesbeträge; ab 2026
sind sie mit dem Anpassungsfaktor zu vervielfachen. Der Aufwertungsfaktor steht nicht im Gesetz und
wird nicht hochgerechnet: Der Aufrufer übergibt die geltenden Grenzen (`min`, `max`). (2) Die Stufe der
Beihilfe (Richtlinie, einkommensabhängig) ist ein Parameter; die Richtlinie wurde nicht gelesen.
(3) Zeiten in Wochen und Monaten als Zahl. (4) Die Zeit des Bezugs von Wochengeld oder
Kinderbetreuungsgeld zählt nur dann als Beschäftigungszeit, wenn sie nicht in den letzten 26 Wochen vor
Beginn liegt; das Modell nimmt dafür zwei Eingaben (Monate insgesamt, davon in den letzten 26 Wochen),
rechnet in Monaten und nimmt 26 Wochen als sechs Monate (**Annahme**). (5) „Gleichartige bundes- oder
landesgesetzliche Regelungen“ sind nicht modelliert (Parameter `bildungsfreistellung`).

## Nicht modelliert

* Die Richtlinie des Verwaltungsrats (Stufen, Dauer, nähere Voraussetzungen; Abs 2), Ermessensgründe
  des AMS, die Höhe bei Bildungsteilzeit, Abs 7 Sätze 4 und 5 (Sozialversicherungsbeiträge,
  Zuschussleistungen), Abs 8 Satz 1 und 2 (Sozialversicherung), die Ausnahme von § 34 Abs 6 im Einzelnen.
* Die Zuständigkeit und das Verfahren, Rückforderung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 37e AMSG (Weiterbildungsbeihilfe, Kann-Leistung) | `kurs_zu_klein_nie_moeglich`, `karenz_hoehe_in_grenzen`, `karenz_hoehe_monoton`, `anteile_summe`

namespace AustrianLawLean.AMSG.Weiterbildungsbeihilfe

open AVRAG.Weiterbildung

/-- Warum die Beihilfe nicht möglich ist. -/
inductive Grund where
  /-- Keine Bildungskarenz und keine Bildungsteilzeit nach §§ 11, 11a AVRAG (oder gleichartig),
      Abs 1. -/
  | keineFreistellung
  /-- Weniger als 20 (bei Betreuung 16) Wochenstunden Weiterbildungsmaßnahme (Abs 3). -/
  | kursZuKlein
  /-- Master- oder Diplomstudium abgeschlossen und weniger als 208 Wochen
      arbeitslosenversicherungspflichtig beschäftigt (Abs 4 Satz 2). -/
  | zuWenigWochenNachStudium
  /-- Weniger als 12 (Saison: 3) Monate Vorbeschäftigung (Abs 5). -/
  | vorbeschaeftigungZuKurz
  /-- Antrag früher als drei Monate vor Beginn (Abs 2 Satz 4). -/
  | antragZuFrueh
  /-- Keine Bildungsberatung bei Bruttoentgelt unter der Hälfte der Höchstbeitragsgrundlage
      (Abs 7 Satz 6). -/
  | bildungsberatungFehlt
  deriving DecidableEq, Repr

/-- Ergebnis: nicht möglich (mit Grund) oder möglich. „Möglich“ ist keine Zusage: § 37e Abs 1 ist eine
    Kann-Bestimmung („kann vom Arbeitsmarktservice … gewährt werden“). -/
inductive Entscheidung where
  | nichtMoeglich (grund : Grund)
  | moeglich
  deriving DecidableEq, Repr

/-- Angaben zur Person und zur Maßnahme. -/
structure Antrag where
  /-- Bildungskarenz oder Bildungsteilzeit (oder gleichartig) wird in Anspruch genommen (Abs 1). -/
  freistellung : Bool := true
  /-- Wochenstunden der Weiterbildungsmaßnahme (Abs 3). -/
  wochenstunden : Nat
  /-- Betreuungsverpflichtung für Kinder bis zum vollendeten siebenten Lebensjahr ohne längere
      Betreuungsmöglichkeit (Abs 3, Abs 4). -/
  betreuung : Bool := false
  /-- Master- oder Diplomstudium abgeschlossen (Abs 4 Satz 2). -/
  studiumAbgeschlossen : Bool := false
  /-- Wochen arbeitslosenversicherungspflichtiger Beschäftigung (für Abs 4 Satz 2). -/
  wochenBeschaeftigt : Nat := 0
  /-- Monate ununterbrochen arbeitslosenversicherungspflichtig beschäftigt im Arbeitsverhältnis
      (Abs 5), ohne Zeiten des Wochengeld- oder Kinderbetreuungsgeldbezugs. -/
  monateBeschaeftigt : Nat
  /-- Monate Wochengeld- oder Kinderbetreuungsgeldbezug, die nach Abs 5 Satz 2 mitzählen (nicht in den
      letzten 26 Wochen vor Beginn). -/
  monateWochengeldMitzaehlend : Nat := 0
  /-- Befristetes Arbeitsverhältnis in einem Saisonbetrieb (drei statt zwölf Monate). -/
  saison : Bool := false
  /-- Tag des Antrags und Beginn der Freistellung (Abs 2 Satz 4: frühestens drei Monate vor Beginn; rückwärts gerechnet,
      ein freier Tag verschiebt nichts). -/
  antragTag : AustrianLawLean.Grundlagen.Datum := ⟨2027, 1, 1⟩
  beginn : AustrianLawLean.Grundlagen.Datum := ⟨2027, 1, 1⟩
  /-- Bruttoentgelt (Cent monatlich) und Höchstbeitragsgrundlage (Cent monatlich), Abs 7. -/
  bruttoMonat : Nat := 0
  hbgMonat : Nat := 0
  /-- Teilnahme an einer Bildungsberatung (Abs 7 Satz 6). -/
  bildungsberatung : Bool := false
  /-- Es ist eine Bildungskarenz (nicht Bildungsteilzeit) vereinbart: Nur dann gelten die Grenzen des
      Abs 6 Satz 2 und der Arbeitgeberanteil des Abs 7 Satz 1. -/
  karenz : Bool := true
  deriving Repr

/-- Abs 7: Bruttoentgelt mindestens die Hälfte der Höchstbeitragsgrundlage. -/
def mindestensHaelfteHbg (a : Antrag) : Bool := decide (a.hbgMonat ≤ 2 * a.bruttoMonat)

/-- § 37e Abs 1 bis 5 und 7 (Satz 6) AMSG: Sind die Voraussetzungen erfüllt, ist die Beihilfe
    „möglich“ (Kann-Leistung). Prüfungsreihenfolge: Abs 1, Abs 2 Satz 4, Abs 3, Abs 4 Satz 2, Abs 5,
    Abs 7 Satz 6. -/
def pruefe (a : Antrag) : Entscheidung :=
  if !a.freistellung then .nichtMoeglich .keineFreistellung
  else if AustrianLawLean.Grundlagen.Datum.lt a.antragTag (AustrianLawLean.Grundlagen.DatumZurueck.monateZurueck a.beginn 3)
    then .nichtMoeglich .antragZuFrueh
  else if a.wochenstunden < (if a.betreuung then 16 else 20) then .nichtMoeglich .kursZuKlein
  else if a.studiumAbgeschlossen && a.wochenBeschaeftigt < 208
    then .nichtMoeglich .zuWenigWochenNachStudium
  else if a.monateBeschaeftigt + a.monateWochengeldMitzaehlend < (if a.saison then 3 else 12)
    then .nichtMoeglich .vorbeschaeftigungZuKurz
  else if !mindestensHaelfteHbg a && !a.bildungsberatung then .nichtMoeglich .bildungsberatungFehlt
  else .moeglich

/-- § 37e Abs 4 Satz 3 und 4: Pflichtumfang eines Studiums je Semester in ECTS-Punkten: 20, bei
    Betreuungsverpflichtung 16. -/
def ectsJeSemester (betreuung : Bool) : Nat := if betreuung then 16 else 20

/-- § 37e Abs 4 Satz 3: Der Studiennachweis eines Semesters genügt. -/
def studiumNachweis (betreuung : Bool) (ects : Nat) : Bool := decide (ectsJeSemester betreuung ≤ ects)

/-- § 37e Abs 6 Satz 2: Bei Bildungskarenz liegt die Beihilfe zwischen dem Mindest- und dem Höchstbetrag
    (Cent pro Tag). `stufe` ist der einkommensabhängige Betrag laut Richtlinie, `mini` und `maxi` sind
    die (aufgewerteten) Grenzen; die Gesetzesbeträge sind 4040 und 6794. -/
def karenzHoehe (stufe mini maxi : Nat) : Nat := min maxi (max mini stufe)

/-- § 37e Abs 7 Satz 1: Der Arbeitgeber, der mit einem Beschäftigten eine Bildungskarenz vereinbart, zahlt
    15 Prozent der Beihilfe (abgerundet, **Annahme**: das Gesetz nennt keine Rundung), wenn das
    Bruttoentgelt mindestens die Hälfte der Höchstbeitragsgrundlage ist. Bei Bildungsteilzeit gibt es
    nach dem Wortlaut keinen Arbeitgeberanteil. -/
def agAnteil (a : Antrag) (beihilfe : Nat) : Nat :=
  if a.karenz && mindestensHaelfteHbg a then beihilfe * 15 / 100 else 0

/-- § 37e Abs 7 Satz 2: Die Beihilfe des AMS reduziert sich um den Arbeitgeberanteil. -/
def amsAnteil (a : Antrag) (beihilfe : Nat) : Nat := beihilfe - agAnteil a beihilfe

/-! ## Sätze -/

/-- Abs 3: Eine Weiterbildungsmaßnahme unter 16 Wochenstunden ist nie genug, mit oder ohne
    Betreuungspflicht; unter 20 Stunden ohne Betreuungspflicht. -/
theorem kurs_zu_klein_nie_moeglich (a : Antrag) (h : a.wochenstunden < 16) :
    pruefe a ≠ .moeglich := by
  unfold pruefe
  repeat' split
  all_goals simp_all
  all_goals omega

/-- Abs 6 Satz 2: Die Bildungskarenz-Beihilfe liegt zwischen den Grenzen, wenn diese geordnet sind. -/
theorem karenz_hoehe_in_grenzen (stufe mini maxi : Nat) (h : mini ≤ maxi) :
    mini ≤ karenzHoehe stufe mini maxi ∧ karenzHoehe stufe mini maxi ≤ maxi := by
  unfold karenzHoehe
  omega

/-- Abs 6 Satz 1 und 2: Mehr Einkommen (höhere Stufe) ergibt nie weniger Beihilfe. -/
theorem karenz_hoehe_monoton (s s' mini maxi : Nat) (h : s ≤ s') :
    karenzHoehe s mini maxi ≤ karenzHoehe s' mini maxi := by
  unfold karenzHoehe
  omega

/-- Abs 7: Arbeitgeber- und AMS-Anteil zusammen ergeben die Beihilfe. -/
theorem anteile_summe (a : Antrag) (b : Nat) : agAnteil a b + amsAnteil a b = b := by
  unfold amsAnteil agAnteil
  split <;> omega

/-- Abs 7 Satz 1: Bei Bildungsteilzeit zahlt der Arbeitgeber nichts und das AMS die ganze Beihilfe. -/
theorem teilzeit_kein_ag_anteil (a : Antrag) (h : a.karenz = false) (b : Nat) :
    agAnteil a b = 0 ∧ amsAnteil a b = b := by
  simp [agAnteil, amsAnteil, h]

/-- Abs 7: Das AMS zahlt nie mehr als die Beihilfe. -/
theorem ams_anteil_hoechstens_beihilfe (a : Antrag) (b : Nat) : amsAnteil a b ≤ b := by
  unfold amsAnteil
  omega

/-! ## Beispiele: Nicht-Leerheit, jeder Ausgang -/

/-- Zwanzig Wochenstunden Kurs, zwei Jahre Beschäftigung, Brutto über der halben Höchstbeitragsgrundlage
    (Annahme der Zahlen: 6 000 und 9 000 Euro): möglich. -/
theorem beispiel_moeglich :
    pruefe { wochenstunden := 20, monateBeschaeftigt := 24, bruttoMonat := 600000,
             hbgMonat := 900000 } = .moeglich := by decide

/-- § 37e Abs 2 Satz 4: Grenztage. Beginn am 13. 6. 2027: ab dem 13. 3. 2027 (ein Samstag; er verschiebt nichts) ist der
    Antrag nicht zu früh, am 12. 3. ist er es. -/
theorem antrag_grenztage :
    pruefe { wochenstunden := 20, monateBeschaeftigt := 24, bruttoMonat := 600000, hbgMonat := 900000,
             antragTag := ⟨2027, 3, 13⟩, beginn := ⟨2027, 6, 13⟩ } = .moeglich ∧
    pruefe { wochenstunden := 20, monateBeschaeftigt := 24, bruttoMonat := 600000, hbgMonat := 900000,
             antragTag := ⟨2027, 3, 12⟩, beginn := ⟨2027, 6, 13⟩ } = .nichtMoeglich .antragZuFrueh := by
  decide +kernel

/-- Jeder Grund. -/
theorem beispiele_gruende :
    pruefe { freistellung := false, wochenstunden := 20, monateBeschaeftigt := 24 }
      = .nichtMoeglich .keineFreistellung ∧
    pruefe { wochenstunden := 20, monateBeschaeftigt := 24, antragTag := ⟨2027, 3, 12⟩, beginn := ⟨2027, 6, 13⟩ }
      = .nichtMoeglich .antragZuFrueh ∧
    pruefe { wochenstunden := 12, monateBeschaeftigt := 24 } = .nichtMoeglich .kursZuKlein ∧
    pruefe { wochenstunden := 16, monateBeschaeftigt := 24, betreuung := true,
             bruttoMonat := 600000, hbgMonat := 900000 } = .moeglich ∧
    pruefe { wochenstunden := 20, monateBeschaeftigt := 24, studiumAbgeschlossen := true,
             wochenBeschaeftigt := 207 } = .nichtMoeglich .zuWenigWochenNachStudium ∧
    pruefe { wochenstunden := 20, monateBeschaeftigt := 11 } = .nichtMoeglich .vorbeschaeftigungZuKurz ∧
    pruefe { wochenstunden := 20, monateBeschaeftigt := 24, bruttoMonat := 200000,
             hbgMonat := 900000 } = .nichtMoeglich .bildungsberatungFehlt := by decide

/-- Ausnahmen: Saisonbetrieb mit drei Monaten, mitzählendes Wochengeld, Studium mit 208 Wochen,
    Bildungsberatung. -/
theorem beispiele_ausnahmen :
    pruefe { wochenstunden := 20, monateBeschaeftigt := 3, saison := true, bruttoMonat := 600000,
             hbgMonat := 900000 } = .moeglich ∧
    pruefe { wochenstunden := 20, monateBeschaeftigt := 6, monateWochengeldMitzaehlend := 6,
             bruttoMonat := 600000, hbgMonat := 900000 } = .moeglich ∧
    pruefe { wochenstunden := 20, monateBeschaeftigt := 24, studiumAbgeschlossen := true,
             wochenBeschaeftigt := 208, bruttoMonat := 600000, hbgMonat := 900000 } = .moeglich ∧
    pruefe { wochenstunden := 20, monateBeschaeftigt := 24, bruttoMonat := 200000, hbgMonat := 900000,
             bildungsberatung := true } = .moeglich := by decide

/-- Höhe: Unter dem Mindestbetrag wird der Mindestbetrag (40,40 Euro) gewährt, darüber der Höchstbetrag
    (67,94 Euro) nicht überschritten; dazwischen die Stufe. -/
theorem hoehe_beispiele :
    karenzHoehe 3000 4040 6794 = 4040 ∧ karenzHoehe 5000 4040 6794 = 5000 ∧
    karenzHoehe 9000 4040 6794 = 6794 := by decide

/-- Studiumsnachweis: 20 bzw. 16 ECTS-Punkte. -/
theorem studium_beispiele :
    studiumNachweis false 20 = true ∧ studiumNachweis false 19 = false ∧
    studiumNachweis true 16 = true ∧ studiumNachweis true 15 = false := by decide

/-- Arbeitgeberanteil: 15 Prozent von 50 Euro sind 7,50 Euro; das AMS zahlt 42,50 Euro; bei geringem
    Entgelt oder bei Bildungsteilzeit zahlt der Arbeitgeber nichts. -/
theorem anteil_beispiele :
    agAnteil { wochenstunden := 20, monateBeschaeftigt := 24, bruttoMonat := 600000,
               hbgMonat := 900000 } 5000 = 750 ∧
    amsAnteil { wochenstunden := 20, monateBeschaeftigt := 24, bruttoMonat := 600000,
                hbgMonat := 900000 } 5000 = 4250 ∧
    agAnteil { wochenstunden := 20, monateBeschaeftigt := 24, bruttoMonat := 200000,
               hbgMonat := 900000 } 5000 = 0 ∧
    agAnteil { wochenstunden := 20, monateBeschaeftigt := 24, bruttoMonat := 600000,
               hbgMonat := 900000, karenz := false } 5000 = 0 := by decide

end AustrianLawLean.AMSG.Weiterbildungsbeihilfe

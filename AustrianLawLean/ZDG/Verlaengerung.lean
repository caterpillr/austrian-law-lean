import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Verlängerung des Zivildienstes (§ 1 Abs 5 bis 7, § 7b ZDG)

Fassung: RIS, geltende Fassung am 30. Dezember 2026, CC BY 4.0, Gesetzesnummer `10005603`, mit BGBl. I Nr. 126/2026 (ausgegeben am
28. Dezember 2026).
Fassung: ZDG § 1 (`NOR40282446`), § 7b (`NOR40282473`), § 12c (`NOR40282456`).

Zitate:
* **§ 1 Abs 5 Z 1 ZDG** (angefügter Halbsatz): „wird durch Verordnung des Bundesministers für Landesverteidigung die Unterschreitung
  von 13.875 Wehrpflichtigen, welche in einem Kalenderjahr den Grundwehrdienst erstmalig angetreten haben, festgestellt, so wird der
  Zivildienst mit Zuweisungstermin ab dem 1. Jänner des übernächsten Jahres verpflichtend um zwei Monate verlängert;“
* **§ 1 Abs 5a Satz 1 und 2 ZDG:** „Der ordentliche Zivildienst kann auf Antrag des Zivildienstpflichtigen um zwei Monate über die
  Dauer nach Abs. 5 Z 1 hinaus geleistet werden. Dies gilt nicht für Zivildienstpflichtige, deren ordentlicher Zivildienst sich nach
  Abs. 5 Z 1 verlängert.“
* **§ 1 Abs 6 ZDG:** „Ab Inkrafttreten der Verlängerung des Zivildienstes aufgrund § 1 Abs. 5 Z 1 ist dem Zivildienstpflichtigen auf
  Antrag vor der Zuweisung die Teilung des elfmonatigen ordentlichen Zivildienstes zu gewähren, wenn der Zivildienstpflichtige die
  Zustimmung zur Teilung durch die Einrichtung nach § 8 Abs. 3 gleichzeitig mit dem Antrag einbringt.“
* **§ 1 Abs 7 Satz 1 ZDG:** „Der ordentliche Zivildienst dauert in diesem Fall im ersten Teil neun Monate und im zweiten Teil zwei
  Monate.“
* **§ 12c Abs 4 Satz 1 und 3 bis 5 ZDG:** „Für Zivildienstpflichtige, die bis zum Beginn des 6. Monats der Zivildienstleistung eine
  Vereinbarung mit einem Rechtsträger des Zivildienstes über eine ehrenamtliche Ersatzleistung im Ausmaß von 400 Stunden der
  Zivildienstserviceagentur vorlegen, endet, sofern sie bereits zugewiesen sind, die in Rechtskraft erwachsene Zuweisung für elf
  Monate nach neun Monaten.“ „Die ehrenamtliche Ersatzleistung ist beim selben Träger zu erbringen. Zivildienstpflichtige, die binnen
  fünf Jahren nach Ende der Zuweisung zum ordentlichen Zivildienst anhand der vom Rechtsträger ausgestellten Bescheinigung nachweisen,
  dass sie eine ehrenamtliche Ersatzleistung im Ausmaß von 400 Stunden erbracht haben, sind zur Leistung des ordentlichen Zivildienstes
  daher nicht mehr heranzuziehen.“
* **§ 12c Abs 5 Satz 2 und 3 ZDG:** „Liegt der Nachweis über die vollständig erbrachte ehrenamtliche Ersatzleistung innerhalb von
  fünf Jahren nach dem Ende der Zuweisung der Zivildienstserviceagentur nicht vor, sind zwei Monate als ordentlicher Zivildienst
  verpflichtend zu erbringen. Gleiches gilt, wenn die Vereinbarung zwischen dem Zivildienstpflichtigen und dem Rechtsträger aufgelöst
  wird.“
* **§ 7b Abs 1 und 3 ZDG:** „Der Antrag nach § 1 Abs. 5a ist spätestens drei Monate vor Ablauf des ordentlichen Zivildienstes bei
  der Zivildienstserviceagentur einzubringen und bedarf der Zustimmung des Rechtsträgers der Einrichtung.“ „Wird sie nicht
  vollständig geleistet, so gilt der ordentliche Zivildienst mit Ablauf der Dauer nach § 1 Abs. 5 Z 1 als geleistet.“
* **§ 7b Abs 4 Satz 1 und Abs 5 Satz 1 und 2 ZDG:** „Der Zivildienstleistende kann den Antrag nach § 1 Abs. 5a bei der
  Zivildienstserviceagentur bis zum Beginn der Leistung der verlängerten Dienstzeit bedingungslos schriftlich widerrufen.“ „Der
  Zivildienstleistende kann anlasslos die einseitige Kündigung der Leistung der verlängerten Dienstzeit gegenüber der
  Zivildienstserviceagentur schriftlich aussprechen. Die Kündigung tritt mit Ablauf des Tages der Einbringung in Kraft.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

§ 76c Abs 41 und 42 ZDG nennen als Tag des Inkrafttretens der Novelle ‚XX. XXXX. 202X‘; so steht es schon im Bundesgesetzblatt. Das
Modell nimmt wie bei § 76c Abs 39 an (**Lesart**): Ohne bestimmten Tag gilt Art 49 Abs 1 B-VG, also der Ablauf des Tages der
Kundmachung: seit dem 29. Dezember 2026 (`abNovelle2026`). Die Gegenlesart (noch nicht in Kraft) rechnet das Modell nicht.

**Stand der Verordnung:** Am 30. Dezember 2026 war keine Verordnung über die Unterschreitung im RIS gefunden (nicht gesondert
durchsucht: die Bundesgesetzblätter nach dem 30. Dezember 2026). Die Verlängerung ist deshalb Eingabe (`verlaengerungAb`): der erste
Zuweisungstermin, ab dem sie gilt, oder keine.

## Spannungen

**Welches ist das „übernächste Jahr“?** Der Halbsatz nennt ein Kalenderjahr, in dem die Zahl erreicht oder unterschritten wird, und die
Feststellung durch Verordnung. Das Modell zählt vom gezählten Kalenderjahr (`abAusZaehljahr`); nach einer anderen Lesart zählte das Jahr
der Verordnung. Wird die Verordnung erst ein Jahr später erlassen, weicht der Beginn um ein Jahr ab.

## Befunde

* **Ohne Verordnung bleibt alles bei neun Monaten (`ohne_verordnung_keine_verlaengerung`).**
* **Die Grenze liegt bei 13 875 (`unterschritten_grenze`):** 13 875 Wehrpflichtige genügen, 13 874 nicht.

## Nicht modelliert

* @nicht-modelliert 10005603/p1/t1: Zivildiensterklärung, siehe `ZDG.Zivildiensterklaerung`.
* @nicht-modelliert 10005603/p1/z1: Gewissensgründe als Inhalt der Erklärung, siehe `ZDG.Zivildiensterklaerung`.
* @nicht-modelliert 10005603/p1/z2: Zivildienstwille als Inhalt der Erklärung, siehe `ZDG.Zivildiensterklaerung`.
* @nicht-modelliert 10005603/p1/abs2: Ausübung und Ruhen des Rechts, siehe `ZDG.Zivildiensterklaerung`.
* @nicht-modelliert 10005603/p1/abs3: Form und Ausschluss der Erklärung, siehe `ZDG.Zivildiensterklaerung`.
* @nicht-modelliert 10005603/p1/abs4: Befreiung von der Wehrpflicht, siehe `ZDG.Zivildiensterklaerung`.
* @nicht-modelliert 10005603/p1/abs5/satz1-3: Zivildienst außerhalb des Bundesheeres und Geldansprüche, Einleitung zur Dauer.
* @nicht-modelliert 10005603/p1/abs5a/satz3: Verweis auf § 7b.
* @nicht-modelliert 10005603/p1/abs6/satz2: keine zusätzliche Teilung nach § 7 Abs 3.
* @nicht-modelliert 10005603/p1/abs7/satz2-3: Träger des zweiten Teils und Festlegung im Zuweisungsbescheid.
* @nicht-modelliert 10005603/p7b/abs2: Anschluss und Ausbildung während der Verlängerung, ohne Zahl.
* @nicht-modelliert 10005603/p7b/abs3: Entscheidung durch Bescheid und Stellung der verlängerten Dienstzeit.
* @nicht-modelliert 10005603/p7b/abs4/satz2: Wirksamkeit des Widerrufs; `widerrufMoeglich` prüft nur den Zeitpunkt.
* @nicht-modelliert 10005603/p7b/abs5/satz3-4: Ansprüche nach Wirksamkeit der Kündigung.
* @nicht-modelliert 10005603/p12c/abs1: Freiwilligendienst statt Zivildienst, gerechnet in `ZDG.Freiwilligendienst`.
* @nicht-modelliert 10005603/p12c/abs2: Zertifikat und Anrechnung, gerechnet in `ZDG.Freiwilligendienst`.
* @nicht-modelliert 10005603/p12c/abs3: Verordnungsermächtigung und Zahl 590, ohne Folge im Modell.
* @nicht-modelliert 10005603/p12c/abs4/satz2: Zuweisung noch nicht Zugewiesener.
* @nicht-modelliert 10005603/p12c/abs4/satz3: Träger der Ersatzleistung.
* @nicht-modelliert 10005603/p12c/abs4/satz5: Ansprüche während der Ersatzleistung.
* @nicht-modelliert 10005603/p12c/abs5/satz1: Verpflichtung zur Ersatzleistung.
* Die Verordnung selbst, ihr Zeitpunkt und die Zählung der Grundwehrdiener.
* § 7b Abs 2 (Anschluss, Ausbildung), Entscheidung durch Bescheid (Abs 3 Satz 1), Folgen der Kündigung für Ansprüche (Abs 5
  Satz 3 und 4).
* § 1 Abs 7 Satz 2 und 3 (zweiter Teil beim selben Träger, Festlegung im Zuweisungsbescheid); § 7 Abs 3 neben der Teilung (Abs 6
  Satz 2 schließt eine zusätzliche Teilung aus).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 1 Abs 5 bis 7, § 7b, § 12c Abs 4 und 5 ZDG | `ohne_verordnung_keine_verlaengerung`, `unterschritten_grenze`, `kuendigung_beidseitig`, `nachzuholen_faelle`

namespace AustrianLawLean.ZDG.Verlaengerung

open Grundlagen Grundlagen.Datum Grundlagen.Wertung

/-- Lesart zu § 76c Abs 41 und 42 (‚XX. XXXX. 202X‘): in Kraft seit dem 29. Dezember 2026. -/
def abNovelle2026 : Datum := ⟨2026, 12, 29⟩

/-- § 1 Abs 5 Z 1 Halbsatz 2: Ist die Zahl der Wehrpflichtigen, die in einem Kalenderjahr den Grundwehrdienst erstmalig antraten,
    unterschritten? -/
def unterschritten (antretende : Nat) : Bool := antretende < 13875

/-- Lesart: Die Verlängerung beginnt mit dem Zuweisungstermin ab dem 1. Jänner des zweiten Jahres nach dem gezählten Jahr; ohne
    Unterschreitung keine. -/
def abAusZaehljahr (jahr antretende : Nat) : Option Datum :=
  if unterschritten antretende then some ⟨jahr + 2, 1, 1⟩ else none

/-- § 1 Abs 5 Z 1: Verlängert sich der ordentliche Zivildienst bei diesem Zuweisungstermin? `verlaengerungAb` ist der erste
    Zuweisungstermin, ab dem die durch Verordnung festgestellte Verlängerung gilt (`none`: keine Verordnung).
    @key 10005603/p1/abs5/z1 -/
def verlaengert (verlaengerungAb : Option Datum) (zuweisung : Datum) : Bool :=
  match verlaengerungAb with
  | none => false
  | some ab => !Datum.lt zuweisung ab

/-- § 1 Abs 5a mit § 7b Abs 1: Ist eine freiwillige Verlängerung ausgeschlossen? `.nein`: vor dem 29. Dezember 2026, bei Diensten,
    die sich schon nach Abs 5 Z 1 verlängern, bei Antritt vor 2006 (Abs 5 Z 2) oder bei Verfügung durch die Zivildienstkommission
    (Z 3), und wenn für den Antrag am Tag `heute` die Frist von drei Monaten vor `ende` (letzter Diensttag) abgelaufen ist. Sonst
    `.offen`: Antrag, Zustimmung des Rechtsträgers und Bescheid sind noch nötig, ein Recht folgt daraus nicht.
    @key 10005603/p1/abs5a/satz1-2
    @key 10005603/p1/abs5/z2
    @key 10005603/p1/abs5/z3 -/
def freiwilligeVerlaengerung (verlaengerungAb : Option Datum) (antritt zuweisung heute ende : Datum) (kommissionVerfuegt : Bool) :
    Wertung :=
  if Datum.lt heute abNovelle2026 || verlaengert verlaengerungAb zuweisung || Datum.lt antritt ⟨2006, 1, 1⟩ || kommissionVerfuegt ||
      Datum.lt ende (Datum.plusMonate heute 3) then .nein
  else .offen

/-- § 7b Abs 1: Ist der Antrag spätestens drei Monate vor Ablauf des ordentlichen Zivildienstes (`ende`: letzter Diensttag) und mit
    Zustimmung des Rechtsträgers eingebracht? **Lesart:** drei Monate vorwärts vom Antragstag (§ 903 ABGB-Zählung), keine
    Verschiebung.
    @key 10005603/p7b/t1 -/
def antragZulaessig (antrag ende : Datum) (zustimmungRechtstraeger : Bool) : Bool :=
  zustimmungRechtstraeger && !Datum.lt ende (Datum.plusMonate antrag 3)

/-- § 7b Abs 4: Kann der Antrag noch widerrufen werden? Bis zum Beginn der verlängerten Dienstzeit (`beginn`: ihr erster Tag).
    **Lesart:** der erste Tag selbst zählt nicht mehr dazu.
    @key 10005603/p7b/abs4/satz1 -/
def widerrufMoeglich (heute beginn : Datum) : Bool := Datum.lt heute beginn

/-- § 7b Abs 5: Die Kündigung der verlängerten Dienstzeit wirkt mit Ablauf des Tages der Einbringung; anlasslos. Bestehen am Tag
    `tag` nach einer Kündigung vom Tag `eingebracht` noch Dienstpflichten?
    @key 10005603/p7b/abs5/satz1-2 -/
def dienstpflichtNachKuendigung (eingebracht tag : Datum) : Bool := !Datum.lt eingebracht tag

/-- § 1 Abs 6 und 7: Teile der Dauer in Monaten, wenn die Teilung zu gewähren ist. Nur bei verlängertem (elfmonatigem) Dienst, auf
    Antrag vor der Zuweisung mit gleichzeitig eingebrachter Zustimmung der Einrichtung.
    @key 10005603/p1/abs6/satz1
    @key 10005603/p1/abs7/satz1 -/
def teilung (verlaengerungAb : Option Datum) (zuweisung : Datum) (antragVorZuweisung zustimmung : Bool) : Option (Nat × Nat) :=
  if verlaengert verlaengerungAb zuweisung && antragVorZuweisung && zustimmung then some (9, 2) else none

/-- Befund: Ohne Verordnung verlängert sich nichts, und es gibt keine Teilung. -/
theorem ohne_verordnung_keine_verlaengerung (z : Datum) (a b : Bool) :
    verlaengert none z = false ∧ teilung none z a b = none := by
  simp [verlaengert, teilung]

/-- Befund: 13 875 Wehrpflichtige lösen nichts aus, 13 874 schon (Beginn zwei Jahre nach dem gezählten Jahr). -/
theorem unterschritten_grenze :
    unterschritten 13875 = false ∧ unterschritten 13874 = true ∧ abAusZaehljahr 2027 13874 = some ⟨2029, 1, 1⟩ ∧
    abAusZaehljahr 2027 13875 = none := by decide

/-- Befund: Die Kündigung wirkt erst mit Ablauf des Tages: Am Tag der Einbringung besteht die Pflicht noch, am Folgetag nicht. -/
theorem kuendigung_beidseitig :
    dienstpflichtNachKuendigung ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ = true ∧
    dienstpflichtNachKuendigung ⟨2027, 3, 1⟩ ⟨2027, 3, 2⟩ = false := by decide

/-- Beispiele: Verlängerung beidseitig am Termin; freiwillig ab 29. 12. 2026 möglich (`offen`), nicht am Tag davor, nicht zusätzlich
    zur verpflichtenden, nicht bei Antritt vor 2006 oder Kommissionsverfügung, nicht nach Ende der Antragsfrist; Antrag genau drei Monate vor dem Ende, einen Tag später nicht, ohne Zustimmung nie; Widerruf bis zum Vortag;
    Teilung 9 und 2 nur mit Antrag und Zustimmung. -/
example :
    verlaengert (some ⟨2029, 1, 1⟩) ⟨2028, 12, 31⟩ = false ∧ verlaengert (some ⟨2029, 1, 1⟩) ⟨2029, 1, 1⟩ = true ∧
    freiwilligeVerlaengerung none ⟨2027, 1, 4⟩ ⟨2027, 1, 4⟩ ⟨2026, 12, 29⟩ ⟨2027, 9, 30⟩ false = .offen ∧
    freiwilligeVerlaengerung none ⟨2027, 1, 4⟩ ⟨2027, 1, 4⟩ ⟨2026, 12, 28⟩ ⟨2027, 9, 30⟩ false = .nein ∧
    freiwilligeVerlaengerung (some ⟨2029, 1, 1⟩) ⟨2029, 1, 1⟩ ⟨2029, 1, 1⟩ ⟨2029, 3, 1⟩ ⟨2029, 11, 30⟩ false = .nein ∧
    freiwilligeVerlaengerung none ⟨2006, 1, 1⟩ ⟨2006, 1, 1⟩ ⟨2027, 1, 4⟩ ⟨2027, 9, 30⟩ false = .offen ∧
    freiwilligeVerlaengerung none ⟨2005, 12, 31⟩ ⟨2005, 12, 31⟩ ⟨2027, 1, 4⟩ ⟨2027, 9, 30⟩ false = .nein ∧
    freiwilligeVerlaengerung none ⟨2027, 1, 4⟩ ⟨2027, 1, 4⟩ ⟨2027, 1, 4⟩ ⟨2027, 9, 30⟩ true = .nein ∧
    freiwilligeVerlaengerung none ⟨2027, 1, 4⟩ ⟨2027, 1, 4⟩ ⟨2027, 6, 30⟩ ⟨2027, 9, 30⟩ false = .offen ∧
    freiwilligeVerlaengerung none ⟨2027, 1, 4⟩ ⟨2027, 1, 4⟩ ⟨2027, 7, 1⟩ ⟨2027, 9, 30⟩ false = .nein ∧
    antragZulaessig ⟨2027, 6, 30⟩ ⟨2027, 9, 30⟩ true = true ∧ antragZulaessig ⟨2027, 7, 1⟩ ⟨2027, 9, 30⟩ true = false ∧
    antragZulaessig ⟨2027, 6, 30⟩ ⟨2027, 9, 30⟩ false = false ∧
    widerrufMoeglich ⟨2027, 9, 30⟩ ⟨2027, 10, 1⟩ = true ∧ widerrufMoeglich ⟨2027, 10, 1⟩ ⟨2027, 10, 1⟩ = false ∧
    teilung (some ⟨2029, 1, 1⟩) ⟨2029, 1, 1⟩ true true = some (9, 2) ∧
    teilung (some ⟨2029, 1, 1⟩) ⟨2029, 1, 1⟩ false true = none ∧
    teilung (some ⟨2029, 1, 1⟩) ⟨2029, 1, 1⟩ true false = none := by decide

/-! ## Ehrenamtliche Ersatzleistung bei elf Monaten (§ 12c Abs 4 und 5) -/

/-- § 12c Abs 4: Ist die Vereinbarung über die 400 Stunden rechtzeitig vorgelegt (bis zum Beginn des sechsten Monats ab `beginn`)?
    **Lesart:** Der erste Tag des sechsten Monats zählt noch.
    @key 10005603/p12c/abs4/satz1 -/
def ersatzVorlageRechtzeitig (beginn vorlage : Datum) : Bool := !Datum.lt (Datum.plusMonate beginn 5) vorlage

/-- § 12c Abs 4 und 5: Monate, die noch als ordentlicher Zivildienst zu leisten sind. Bei Auflösung der Vereinbarung oder nach fünf
    Jahren ohne Nachweis zwei; mit Nachweis keine; solange die fünf Jahre laufen und nichts vorliegt, ist die Verpflichtung gehemmt
    und noch nicht entschieden (`none`).
    @key 10005603/p12c/abs4/satz4
    @key 10005603/p12c/abs5/satz2-3 -/
def nachzuholendeMonate (nachgewiesen aufgeloest fristAbgelaufen : Bool) : Option Nat :=
  if aufgeloest then some 2
  else if nachgewiesen then some 0
  else if fristAbgelaufen then some 2
  else none

/-- Befund: Die Auflösung schlägt den Nachweis; ohne Nachweis und in der Frist ist noch nichts entschieden. -/
theorem nachzuholen_faelle :
    nachzuholendeMonate true false false = some 0 ∧ nachzuholendeMonate false false true = some 2 ∧
    nachzuholendeMonate true true true = some 2 ∧ nachzuholendeMonate false false false = none := by decide

/-- Beispiele: Vorlage am Beginn des sechsten Monats ja, am Tag danach nein. -/
example :
    ersatzVorlageRechtzeitig ⟨2029, 1, 1⟩ ⟨2029, 6, 1⟩ = true ∧ ersatzVorlageRechtzeitig ⟨2029, 1, 1⟩ ⟨2029, 6, 2⟩ = false := by
  decide

end AustrianLawLean.ZDG.Verlaengerung

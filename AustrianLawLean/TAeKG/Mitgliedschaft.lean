import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Mitgliedschaft zur Tierärztekammer und Kammerumlage (§§ 9, 10 und 35 TÄKG)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Tierärztekammergesetz (TÄKG, Gesetzesnummer `20007942`), geltende Fassung am 31. Dezember 2026: § 9
(`NOR40237570`), § 10 (`NOR40233141`), § 35 (`NOR40150271`); in Kraft seit 27. August 2021, 1. Juni 2021 und 1. Jänner 2014.
Gelesen: diese Bestimmungen im Wortlaut, §§ 11 bis 18 und §§ 25, 26 in der Gesamtfassung; im Vergleich die früheren Fassungen
`NOR40141826`, `NOR40150270` und `NOR40237568` des § 9.

Zitate (wörtlich, Auszug):
* § 9 Abs 1: „in die von der Tierärztekammer geführte Tierärzteliste eingetragen worden sind“
* § 9 Abs 2: „Die Mitgliedschaft endet mit Ablauf des in der Erklärung genannten Tages, frühestens aber mit Ablauf des Tages
  der dem Tag folgt, an dem die Erklärung der Tierärztekammer nachweislich zugegangen ist.“
* § 10 Abs 4: „binnen einer Woche durch schriftliche Mitteilung bekanntzugeben“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

§ 9 gilt in der geltenden Fassung seit 27. August 2021 (die Gesellschafter-Regel des Schlussteils kam mit ihr), § 10 seit
1. Juni 2021, § 35 seit 1. Jänner 2014. `ordentlichAm` und `umlagebefreit` rechnen ab dem 27. August 2021,
für frühere Tage geben sie `none`. `letzterTag` und `meldungRechtzeitig` prüfen kein Fassungsdatum; sie gelten für Erklärungen und
Änderungen ab dem 27. August 2021. § 10 Abs 4 gilt nach § 86 Abs 7 schon ab 1. Juni 2021, das BGBl. I Nr. 171/2021 ist aber erst am
26. August 2021 kundgemacht; für die Zeit dazwischen sagt das Modell nichts.

## Rechtsprechung

Abgefragt am 1. Jänner 2027 im RIS: `judikatur "TÄKG"` (Vwgh) 0 Treffer, `judikatur "TierärztekammerG"` (Vwgh) 6 Treffer,
`judikatur "TierärztekammerG 2012"` (Vwgh) 1 Treffer, (Lvwg) 12 Treffer. Keine davon legt §§ 9, 10 Abs 4 oder 35 Abs 2
aus; die Treffer zum Vorgängergesetz (TierärztekammerG 1949) werden nicht übertragen.

## Befunde

* **Pflichtmitglied auch ohne Berufsausübung:** Wer befristet die Berufsausübung untersagt bekam, als Angestellter
  stellenlos und arbeitssuchend gemeldet ist oder durch eine Kammerfunktion oder ein öffentliches Amt verhindert ist, bleibt
  Mitglied (§ 9 Abs 2 letzter Satz), obwohl Abs 1 Z 2 und Z 3 Berufsausübung und Berufssitz oder Dienstort verlangen (`bleibt_trotz_untaetigkeit`).
* **Kein Ende vor dem Zugang:** Eine Erklärung mit früherem Tag wirkt frühestens mit Ablauf des Tages nach dem Zugang
  (`ende_nie_vor_zugang`).

## Annahmen (Lesarten)

(1) „Bereich der Tierärztekammer“ ist die Eingabe `sitzImBereich`. (2) Die Amts-, Grenz- und Militärtierärzte nach Abs 3 sind
mit einer weiteren tierärztlichen Tätigkeit Mitglied (`weitereTaetigkeit`), und für diese Tätigkeit gelten die übrigen
Merkmale des Abs 1. (3) Die Wochenfrist des § 10 Abs 4 endet eine Woche nach der Änderung; fällt das Ende auf einen freien Tag,
bleibt es zwischen ihm und dem nächsten Werktag `offen` (Gegenlesart: § 33 Abs 2 AVG gilt nur im Verfahren). (4) „Bleiben“
setzt eine frühere Pflichtmitgliedschaft voraus (`warPflichtmitglied`) und die Eintragung in die Liste. (5) Die
Befreiung nach § 35 Abs 2 setzt Pflichtmitgliedschaft und Antrag voraus; die Untersagung muss durch Erkenntnis der
Disziplinarkommission ausgesprochen sein.

## Nicht modelliert

* § 9 Abs 5 bis 8 (Abteilungen, Streit über die Zugehörigkeit), § 10 Abs 1 bis 3, 5 bis 7 (Rechte und Pflichten ohne
  Rechenregel), § 11 (Schlichtung), §§ 12 bis 14 (Wirkungsbereich, Organe), § 35 Abs 1 und 3 bis 5 (Höhe und Einbringung der
  Umlage: die Umlagenordnung der Kammer ist nicht im Modell).
-/

-- Modultabelle: §§ 9, 10 Abs 4 und 35 Abs 2 TÄKG (Mitgliedschaft, Ende, Meldefrist, Befreiung von der Umlage) | `bleibt_trotz_untaetigkeit`, `ende_nie_vor_zugang`

namespace AustrianLawLean.TAeKG.Mitgliedschaft

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende

/-- § 9 gilt in dieser Fassung seit dem 27. August 2021. -/
def fassung9 : Datum := ⟨2021, 8, 27⟩

/-- Tatsachen zur Mitgliedschaft nach § 9. -/
structure Person where
  /-- In der Tierärzteliste eingetragen (Abs 1 Z 1). -/
  eingetragen : Bool
  /-- Übt den tierärztlichen Beruf aus (Abs 1 Z 2). -/
  ausuebt : Bool
  /-- Berufssitz oder Dienstort im Bereich der Kammer (Abs 1 Z 3). -/
  sitzImBereich : Bool
  /-- Amts-, Grenz- oder Militärtierarzt (Abs 3 Satz 1). -/
  amtlich : Bool
  /-- Neben der behördlichen oder dienstlichen eine weitere tierärztliche Tätigkeit (Abs 3 Satz 2). -/
  weitereTaetigkeit : Bool
  /-- Gesellschafter einer Tierärztegesellschaft mit Ordination oder privater Tierklinik im Bereich (Schlussteil des Abs 1). -/
  gesellschafterMitOrdination : Bool
  /-- Berufsausübung durch Erkenntnis der Disziplinarkommission befristet entzogen (Abs 2). -/
  befristetEntzogen : Bool
  /-- Stellenlos geworden, vorher im Arbeitsverhältnis und als arbeitssuchend gemeldet (Abs 2). -/
  arbeitssuchend : Bool
  /-- An der Ausübung durch Kammerfunktion, öffentliches Amt oder Mandat verhindert (Abs 2). -/
  durchAmtVerhindert : Bool
  /-- War vor dem Eintritt dieser Umstände Pflichtmitglied (Abs 2: „bleiben“). -/
  warPflichtmitglied : Bool
  /-- Berufseinstellung oder Ende des Gesellschaftsverhältnisses erklärt und der letzte Tag der Mitgliedschaft abgelaufen
      (Abs 2 Z 1). -/
  endeErklaert : Bool

/-- § 9 Abs 2 letzter Satz: Umstände, unter denen die Pflichtmitgliedschaft trotz fehlender Ausübung bleibt. -/
def Person.bleibt (p : Person) : Bool := p.befristetEntzogen || p.arbeitssuchend || p.durchAmtVerhindert

/-- § 9 Abs 1 bis 3: ordentliches Mitglied. Der Ausschluss nach Abs 3 gilt nicht für eine weitere tierärztliche Tätigkeit;
    der Schlussteil erfasst eingetragene Gesellschafter mit Ordination oder Tierklinik im Bereich. Wer Pflichtmitglied war, bleibt
    es unter den Umständen des Abs 2 auch ohne Ausübung, Berufssitz oder Dienstort, solange er in der Liste steht und die Mitgliedschaft nicht
    geendet hat: durch Erklärung (Abs 2 Z 1, `endeErklaert`) oder Streichung (Abs 2 Z 2).
@key 20007942/p9/abs1
@key 20007942/p9/abs3
@nicht-modelliert 20007942/p9/abs5: Gliederung in zwei Abteilungen, Organisationsnorm.
@nicht-modelliert 20007942/p9/abs6: Zuordnung zur Abteilung der Selbständigen.
@nicht-modelliert 20007942/p9/abs7: Zuordnung zur Abteilung der Angestellten.
@nicht-modelliert 20007942/p9/abs8: Streitfälle über die Abteilung entscheidet der Vorstand; Verfahren. -/
def ordentlich (p : Person) : Bool :=
  p.eingetragen && !p.endeErklaert &&
    ((p.ausuebt && p.sitzImBereich && (!p.amtlich || p.weitereTaetigkeit)) || (p.warPflichtmitglied && p.bleibt)
      || p.gesellschafterMitOrdination)

/-- § 9 in dieser Fassung am Tag `stichtag`; `none` vor dem 27. August 2021. -/
def ordentlichAm (stichtag : Datum) (p : Person) : Option Bool :=
  if Datum.le fassung9 stichtag then some (ordentlich p) else none

/-- § 9 Abs 2 letzter Satz: Wer Pflichtmitglied war und befristet nicht ausüben darf, stellenlos und arbeitssuchend oder amtlich
    verhindert ist, bleibt Mitglied, auch ohne Ausübung und ohne Berufssitz.
@key 20007942/p9/abs2 -/
theorem bleibt_trotz_untaetigkeit (p : Person) (h : p.eingetragen = true) (hw : p.warPflichtmitglied = true)
    (hb : p.bleibt = true) (he : p.endeErklaert = false) : ordentlich p = true := by
  unfold ordentlich
  simp [h, hw, hb, he]

/-- § 9 Abs 4: außerordentliches Mitglied durch Erklärung: nicht ordentlich, in der Liste, Wohnsitz im Bereich.
@key 20007942/p9/abs4 -/
def ausserordentlichMoeglich (p : Person) (wohnsitzImBereich erklaert : Bool) : Bool :=
  !ordentlich p && p.eingetragen && wohnsitzImBereich && erklaert

/-- § 9 Abs 2 mit der Erklärung der Berufseinstellung: Die Mitgliedschaft endet mit Ablauf des genannten Tages, frühestens
    aber mit Ablauf des Tages, der dem Zugang folgt. Rückgabe: der letzte Tag der Mitgliedschaft. -/
def letzterTag (genannt zugang : Datum) : Datum :=
  if Datum.le (zugang.plusTage 1) genannt then genannt else zugang.plusTage 1

/-- Das Ende liegt nie vor dem Tag nach dem Zugang. -/
theorem ende_nie_vor_zugang (genannt zugang : Datum) :
    Datum.le (zugang.plusTage 1) (letzterTag genannt zugang) = true := by
  unfold letzterTag
  split
  · assumption
  · simp [Datum.le]

/-- § 10 Abs 4: Meldung an die Kammer binnen einer Woche ab der Änderung; am freien Tag zwischen Ende und nächstem Werktag
    `offen` (Annahme 3).
@key 20007942/p10/abs4
@nicht-modelliert 20007942/p10/abs1: Anspruch auf Interessenvertretung und Beratung ohne Rechenregel.
@nicht-modelliert 20007942/p10/abs2: Verweis auf das Wahlrecht (§§ 20 und 21, Modul `AustrianLawLean.TAeKG.Wahlen`).
@nicht-modelliert 20007942/p10/abs3: Rechte der außerordentlichen Mitglieder (Publikationsorgan, Ausweis).
@nicht-modelliert 20007942/p10/abs5: Umlage- und Beitragspflicht ohne Rechenregel; die Ausnahmen stehen im 4. Hauptstück.
@nicht-modelliert 20007942/p10/abs6: Pflicht zur Einhaltung der Vorschriften.
@nicht-modelliert 20007942/p10/abs7: Vorrang dienstlicher Obliegenheiten. -/
def meldungRechtzeitig (aenderung meldung : Datum) : Wertung :=
  match rechtzeitigMitOderOhneVerschiebung (aenderung.plusTage 7) meldung with
  | .nein =>
    if Datum.le aenderung ⟨2020, 4, 30⟩ && Datum.le ⟨2020, 3, 22⟩ (aenderung.plusTage 7) && Datum.le meldung ⟨2020, 5, 15⟩
    then .offen else .nein
  | w => w

/-- § 35 Abs 2 letzter Satz: Auf Antrag jedenfalls zu befreien: Pflichtmitglieder mit befristeter Untersagung und stellenlos
    gewordene, als arbeitssuchend gemeldete Pflichtmitglieder, für die Dauer dieser Umstände. `none` vor dem 27. 8. 2021, weil die
    Pflichtmitgliedschaft davor nach anderen Fassungen des § 9 zu beurteilen ist.
    Eine Befreiung aus anderem Grund nach der Umlagenordnung bleibt unberührt (`nein` heißt nur: nicht nach diesem Satz).
@key 20007942/p35/abs2
@nicht-modelliert 20007942/p35/abs1: Einhebung der Umlage; keine Rechenregel.
@nicht-modelliert 20007942/p35/abs3: Regelung von Fälligkeit und Verzugszinsen in der Umlagenordnung.
@nicht-modelliert 20007942/p35/abs4: Bescheid des Vorstands und Beschwerde an das Verwaltungsgericht.
@nicht-modelliert 20007942/p35/abs5: Einbringung rückständiger Umlagen im Verwaltungsweg. -/
def umlagebefreit (stichtag : Datum) (p : Person) (antrag : Bool) : Option Bool :=
  if Datum.le fassung9 stichtag then some (ordentlich p && (p.befristetEntzogen || p.arbeitssuchend) && antrag) else none

/-! ## Beispiele -/

/-- Muster: eingetragene, ausübende Tierärztin mit Sitz im Bereich. -/
def musterPerson : Person :=
  { eingetragen := true, ausuebt := true, sitzImBereich := true, amtlich := false, weitereTaetigkeit := false,
    gesellschafterMitOrdination := false, befristetEntzogen := false, arbeitssuchend := false, durchAmtVerhindert := false,
    warPflichtmitglied := true, endeErklaert := false }

example : ordentlich musterPerson = true := by decide
example : ordentlich { musterPerson with ausuebt := false, arbeitssuchend := true, endeErklaert := true } = false := by decide
example : ordentlich { musterPerson with amtlich := true } = false := by decide
example : ordentlich { musterPerson with amtlich := true, weitereTaetigkeit := true } = true := by decide
example : ordentlich { musterPerson with eingetragen := false } = false := by decide
example : ordentlich { musterPerson with sitzImBereich := false } = false := by decide
example : ordentlich { musterPerson with ausuebt := false } = false := by decide
example : ordentlich { musterPerson with ausuebt := false, sitzImBereich := false, gesellschafterMitOrdination := true } = true := by
  decide
example : ordentlich { musterPerson with eingetragen := false, gesellschafterMitOrdination := true } = false := by decide
example : ordentlich { musterPerson with ausuebt := false, sitzImBereich := false, arbeitssuchend := true } = true := by decide
example : ordentlich { musterPerson with ausuebt := false, arbeitssuchend := true, warPflichtmitglied := false } = false := by decide
example : ordentlich { musterPerson with ausuebt := false, arbeitssuchend := true } = true := by decide
/-- Beispiel zu `bleibt_trotz_untaetigkeit`: befristet entzogen, sie übt nicht aus und bleibt Mitglied. -/
example : ordentlich { musterPerson with ausuebt := false, befristetEntzogen := true } = true :=
  bleibt_trotz_untaetigkeit _ (by decide) (by decide) (by decide) (by decide)
example : ordentlich { musterPerson with ausuebt := false, durchAmtVerhindert := true } = true := by decide
example : ausserordentlichMoeglich { musterPerson with sitzImBereich := false, ausuebt := false } true true = true := by decide
example : ausserordentlichMoeglich musterPerson true true = false := by decide
example : ausserordentlichMoeglich { musterPerson with eingetragen := false } true true = false := by decide
example : ausserordentlichMoeglich { musterPerson with ausuebt := false } false true = false := by decide
example : ausserordentlichMoeglich { musterPerson with ausuebt := false } true false = false := by decide
example : ordentlichAm ⟨2021, 8, 26⟩ musterPerson = none := by decide +kernel
example : ordentlichAm ⟨2021, 8, 27⟩ musterPerson = some true := by decide +kernel

/-- Beispiel: Erklärung mit genanntem Tag 31. März 2027, zugegangen am 10. März: letzter Tag ist der 31. März. -/
example : letzterTag ⟨2027, 3, 31⟩ ⟨2027, 3, 10⟩ = ⟨2027, 3, 31⟩ := by decide +kernel
/-- Beispiel zu `ende_nie_vor_zugang`: ein zurückliegender Tag wirkt erst mit Ablauf des 11. März. -/
example : letzterTag ⟨2027, 3, 1⟩ ⟨2027, 3, 10⟩ = ⟨2027, 3, 11⟩ := by decide +kernel
example : letzterTag ⟨2027, 3, 10⟩ ⟨2027, 3, 10⟩ = ⟨2027, 3, 11⟩ := by decide +kernel

/-- Beispiel (Frühjahr 2020): Änderung am 23. März 2020, Meldung am 6. April 2020: wegen der COVID-19-Regeln `offen`. -/
example : meldungRechtzeitig ⟨2020, 3, 23⟩ ⟨2020, 4, 6⟩ = .offen := by decide +kernel
/-- Beispiel: Änderung am Montag, 1. März 2027, Meldung bis Montag, 8. März, rechtzeitig, am 9. März nicht. -/
example : meldungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 8⟩ = .ja := by decide +kernel
example : meldungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 9⟩ = .nein := by decide +kernel
/-- Beispiel: Das Ende fällt auf Samstag, den 13. März 2027: am Montag, 15. März, ist es `offen`. -/
example : meldungRechtzeitig ⟨2027, 3, 6⟩ ⟨2027, 3, 15⟩ = .offen := by decide +kernel

example : umlagebefreit ⟨2027, 1, 1⟩ { musterPerson with ausuebt := false, arbeitssuchend := true } true = some true := by decide +kernel
example : umlagebefreit ⟨2027, 1, 1⟩ { musterPerson with ausuebt := false, befristetEntzogen := true } true = some true := by decide +kernel
example : umlagebefreit ⟨2027, 1, 1⟩ { musterPerson with ausuebt := false, arbeitssuchend := true } false = some false := by decide +kernel
example : umlagebefreit ⟨2027, 1, 1⟩ musterPerson true = some false := by decide +kernel
example : umlagebefreit ⟨2027, 1, 1⟩ { musterPerson with eingetragen := false, arbeitssuchend := true } true = some false := by decide +kernel
example : umlagebefreit ⟨2021, 8, 26⟩ musterPerson true = none := by decide +kernel

end AustrianLawLean.TAeKG.Mitgliedschaft

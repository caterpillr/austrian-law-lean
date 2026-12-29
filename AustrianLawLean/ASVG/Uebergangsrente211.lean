import AustrianLawLean.ASVG.Rentenanfall204
import AustrianLawLean.ASVG.Versehrtenrente

/-!
# Übergangsrente, Übergangsbetrag und Versehrtengeld (§§ 211, 212 ASVG)

Fassung: RIS, geltende Fassung vom 29. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`): § 211 (`NOR12093705`), § 212 (`NOR40188792`).

Zitate:
* **§ 211 ASVG:**
  * § 211 Abs 1 Satz 1: „Versicherten, für die bei der Fortsetzung ihrer bisherigen Beschäftigung die Gefahr besteht, daß eine Berufskrankheit entsteht oder sich verschlechtert, kann, um ihnen den Übergang zu einer anderen Erwerbstätigkeit, die sie dieser Gefahr nicht aussetzt, zu ermöglichen und eine hiedurch verursachte Minderung des Verdienstes oder sonstige wirtschaftliche Benachteiligung auszugleichen, längstens für zwei Jahre eine Übergangsrente bis zur Höhe der Vollrente gewährt werden.“
  * § 211 Abs 1 Satz 2: „An Stelle dieser zeitlichen Rente kann ein dem einzelnen Fall angemessener Übergangsbetrag gewährt werden, der höchstens den Betrag der Jahresvollrente erreichen darf.“
  * § 211 Abs 1 Satz 3: „Der Übergangsbetrag kann auch in Teilbeträgen ausgezahlt werden.“
  * § 211 Abs 2: „Eine allfällige Versehrtenrente gebührt neben der Übergangsrente.“
  * § 211 Abs 3 Satz 1: „In den Fällen des Abs. 1 können außerdem berufliche und soziale Maßnahmen der Rehabilitation gewährt werden.“
  * § 211 Abs 3 Satz 2: „Die §§ 198 bis 201a sind entsprechend anzuwenden.“
* **§ 212 ASVG:**
  * § 212 Abs 1 Satz 1: „Der Träger der Unfallversicherung kann bis zum Ablauf eines Jahres nach dem Eintritt des Versicherungsfalles an Stelle der Versehrtenrente Versehrtengeld gewähren, wenn zu erwarten ist, daß über diese Zeit hinaus eine Versehrtenrente nicht gebührt.“
  * § 212 Abs 1 Satz 2: „Besteht kein Anspruch auf Versehrtenrente, kann der Träger der Unfallversicherung für die Dauer der durch den Arbeitsunfall oder die Berufskrankheit verursachten Arbeitsunfähigkeit Versehrtengeld gewähren, wenn und solange der Versehrte keinen Anspruch auf Krankengeld aus der Krankenversicherung hat und keinen Arbeitsverdienst oder keine Einkünfte aus der die Versicherung begründenden Beschäftigung bezieht.“
  * § 212 Abs 2 Satz 1: „Das Versehrtengeld wird für Personen, die nach diesem Bundesgesetz krankenversichert sind, in der Höhe des sonst dem Versicherten in der Krankenversicherung gemäß § 141 gebührenden Krankengeldes gewährt; das Versehrtengeld ist auf Ersuchen des Unfallversicherungsträgers vom zuständigen Krankenversicherungsträger gegen Ersatz auszuzahlen.“
  * § 212 Abs 2 Satz 2: „Für andere Versehrte beträgt das tägliche Versehrtengeld den 60. Teil eines Zwölftels der Bemessungsgrundlage in der Unfallversicherung.“
  * § 212 Abs 2 Satz 3: „§ 208 gilt entsprechend.“
  * § 212 Abs 3 Satz 1: „Die nach § 8 Abs. 1 Z 3 lit. h, i und l Teilversicherten, außer in den Fällen des § 175 Abs. 5 Z 2, erhalten als einmalige Leistung ein Versehrtengeld, wenn die Folgen eines Arbeitsunfalles oder einer Berufskrankheit über drei Monate nach dem Eintritt des Versicherungsfalles hinaus eine Minderung der Erwerbsfähigkeit von mindestens 20 v. H. verursachen.“
  * § 212 Abs 3 Satz 2: „Dieses Versehrtengeld wird nach dem Grad der nach Abschluß der Heilbehandlung bestehenden Minderung der Erwerbsfähigkeit bemessen und beträgt bei einer Minderung der Erwerbsfähigkeit von 20 vH bis unter 30 vH 521,79 € … , 30 vH bis unter 40 vH 1 135,00 € … , 40 vH 2 095,16 € … , und für je weitere 10 vH 523,68 € … .“
  * § 212 Abs 3 Satz 3: „An die Stelle dieser Beträge treten ab 1. Jänner eines jeden Jahres, erstmals ab 1. Jänner 1984, die unter Bedachtnahme auf § 108 Abs. 6 mit dem jeweiligen Anpassungsfaktor (§ 108f) vervielfachten Beträge.“
  * § 212 Abs 3 Satz 4: „Auf eine aus demselben Versicherungsfall anfallende Versehrtenrente ist das Versehrtengeld insoweit anzurechnen, als es den Betrag übersteigt, der bei früherem Anfall dieser Rente für die Zeit bis zu dem im § 204 Abs. 4 bestimmten Zeitpunkt gebührt hätte.“
  * § 212 Abs 3 Satz 5: „(________________________ Anm. 1: gemäß BGBl. II Nr. 391/2016 für 2017: 685,70 € gemäß BGBl. II Nr. 339/2017 für 2018: 696,67 € gemäß BGBl. II Nr. 329/2018 für 2019: 710,60 € gemäß BGBl. II Nr. 348/2019 für 2020: 723,39 € gemäß BGBl. II Nr. 576/2020 für 2021: 734,24 € gemäß BGBl. II Nr. 590/2021 für 2022: 747,46 € gemäß BGBl. II Nr. 459/2022 für 2023: 790,81 € gemäß BGBl. II Nr. 407/2023 für 2024: 867,52 € gemäß BGBl. II Nr. 417/2024 für 2025: 907,43 € gemäß BGBl. II Nr. 263/2025 für 2026: 931,93 € Anm. 2: für 2017: 1 491,55 € für 2018: 1 515,41 € für 2019: 1 545,72 € für 2020: 1 573,54 € für 2021: 1 597,14 € für 2022: 1 625,89 € für 2023: 1 720,19 € für 2024: 1 887,05 € für 2025: 1 973,85 € für 2026: 2 027,14 € Anm. 3: für 2017: 2 753,31 € für 2018: 2 797,36 € für 2019: 2 853,31 € für 2020: 2 904,67 € für 2021: 2 948,24 € für 2022: 3 001,31 € für 2023: 3 175,39 € für 2024: 3 483,40 € für 2025: 3 643,64 € für 2026: 3 742,02 € Anm. 4: für 2017: 688,20 € für 2018: 699,21 € für 2019: 713,19 € für 2020: 726,03 € für 2021: 736,92 € für 2022: 750,18 € für 2023: 793,69 € für 2024: 870,68 € für 2025: 910,73 € für 2026: 935,32 €)“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Die Beträge des § 212 Abs 3 für 2017 bis 2026 stehen in der Anmerkung zum Gesetzestext (Kundmachungen BGBl. II; 2026: BGBl. II Nr. 263/2025).

## Rechtsprechung

Abgefragt am 29. Dezember 2026, Justiz (§ 211: 1 Treffer, § 212: 3). VwGH und VfGH nicht abgefragt.

* **OGH RS0085430** (`ECLI:AT:OGH0002:1995:RS0085430`): Die frühere Tätigkeit wirkt auf die Minderung der Erwerbsfähigkeit in der Regel nicht; die Aufgabe des Berufs kann zur Rehabilitation und zur Übergangsrente führen.
* **OGH RS0123299** (`ECLI:AT:OGH0002:2008:RS0123299`): Schüler und Studierende erhalten das Versehrtengeld nur, wenn die Minderung von mindestens 20 vom Hundert über drei Monate hinaus besteht und auch nach Abschluss der Heilbehandlung noch besteht.
* **OGH RS0083675** (`ECLI:AT:OGH0002:1995:RS0083675`): Ein Schüler mit 40 vom Hundert hat Anspruch auf Versehrtengeld, aber nicht auf Versehrtenrente.
* **OGH RS0107802** (`ECLI:AT:OGH0002:1997:RS0107802`): Klageänderung im Verfahren; nicht einschlägig.

## Befunde

* Übergangsrente und Übergangsbetrag sind Kann-Leistungen mit zwei Deckeln: höchstens zwei Jahre, höchstens die Vollrente (`asvg_211_deckel`).
* Das einmalige Versehrtengeld für Schule und Studium staffelt sich nach dem Grad nach der Heilbehandlung (`asvg_212_stufen`).

## Spannungen

* **‚Für je weitere 10 vH‘.** Ob ein angebrochener Zehnerschritt zählt, sagt der Text nicht; gerechnet werden nur volle zehn Punkte über 40.

## Annahmen

* ‚Bis zum Ablauf eines Jahres‘: bis zum Jahrestag (offen am Jahrestag, wie in `ASVG.Rentenaenderung183.nachJahrestag`).
* Das tägliche Versehrtengeld ist in Cent nach unten und oben gerundet angegeben (der Text nennt keine Rundung).
* Gerechnet ab 1. Jänner 1986 (§ 211, BGBl. Nr. 111/1986) bzw. ab 1. Jänner 2017 (§ 212 idF BGBl. II); Beträge außerhalb 2017 bis 2026 nicht angegeben (`none`).

## Nicht modelliert

* Die sinngemäße Anwendung der §§ 198 bis 201a auf die Rehabilitation; die Rechnungen stehen in `ASVG.RehabilitationUnfall198`.
* Die Höhe des Krankengeldes nach § 141 (Eingabe); die Auszahlung durch den Krankenversicherungsträger.

Keine Rechtsauskunft. Siehe README.

## Nicht zugeordnete Stellen

* @nicht-modelliert 10008147/p211/abs3/satz2: Sinngemäße Anwendung der §§ 198 bis 201a (Rechnungen in ASVG.RehabilitationUnfall198).
-/

-- Modultabelle: §§ 211, 212 ASVG, OGH RS0123299, RS0083675 | `asvg_211_deckel`, `asvg_212_stufen`, `asvg_212_anrechnung`

namespace AustrianLawLean.ASVG.Uebergangsrente211

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung

/-- Ergebnis einer Befugnis des Trägers. -/
inductive Befugnis where
  | kann
  | ausgeschlossen
  | offen
  deriving DecidableEq, Repr

/-- § 211 Abs 1 Satz 1 und 2: Kann eine Übergangsrente oder ein Übergangsbetrag gewährt werden? `gefahr`: Bei Fortsetzung der
    Beschäftigung entsteht oder verschlechtert sich eine Berufskrankheit; `uebergang`: Die Leistung soll den Übergang zu
    einer ungefährlichen Erwerbstätigkeit ermöglichen und eine dadurch verursachte Verdienstminderung oder
    Benachteiligung ausgleichen. -/
def befugnis (tag : Datum) (gefahr uebergang : Wertung) : Befugnis :=
  if Datum.lt tag ⟨1986, 1, 1⟩ then .offen
  else match Wertung.und gefahr uebergang with
    | .ja => .kann
    | .nein => .ausgeschlossen
    | .offen => .offen

/-- § 211 Abs 1 Satz 1: Hält sich eine Übergangsrente in den Grenzen (höchstens zwei Jahre, höchstens die Vollrente)?
    `jahresbetrag` in Cent je Jahr, `monate` die Dauer.
    @key 10008147/p211/abs1/satz1 -/
def renteZulaessig (tag : Datum) (gefahr uebergang : Wertung) (bgl jahresbetrag monate : Nat) : Befugnis :=
  match befugnis tag gefahr uebergang with
  | .kann => if decide (monate ≤ 24) && decide (jahresbetrag ≤ Versehrtenrente.vollrente bgl) then .kann
             else .ausgeschlossen
  | b => b

/-- § 211 Abs 1 Satz 2 und 3: Der Übergangsbetrag an Stelle der Rente darf die Jahresvollrente nicht übersteigen, auch bei
    Auszahlung in Teilbeträgen; ‚angemessen‘ ist eine Wertung.
    @key 10008147/p211/abs1/satz2
    @key 10008147/p211/abs1/satz3 -/
def betragZulaessig (tag : Datum) (gefahr uebergang angemessen : Wertung) (bgl : Nat) (teilbetraege : List Nat) : Befugnis :=
  match befugnis tag gefahr uebergang with
  | .kann =>
    if Versehrtenrente.vollrente bgl < teilbetraege.foldl (· + ·) 0 then .ausgeschlossen
    else match angemessen with
      | .ja => .kann
      | .nein => .ausgeschlossen
      | .offen => .offen
  | b => b

/-- § 211 Abs 2: Die Versehrtenrente gebührt neben der Übergangsrente, ohne Anrechnung.
    @key 10008147/p211/abs2 -/
def gesamtbezug (versehrtenrente uebergangsrente : Nat) : Nat := versehrtenrente + uebergangsrente

/-- § 211 Abs 3 Satz 1: Außerdem können berufliche und soziale Maßnahmen der Rehabilitation gewährt werden.
    @key 10008147/p211/abs3/satz1 -/
def rehabilitation (tag : Datum) (gefahr uebergang : Wertung) : Befugnis := befugnis tag gefahr uebergang

/-! ## § 212: Versehrtengeld -/

/-- § 212 Abs 1 Satz 1: An Stelle der Versehrtenrente kann bis zum Ablauf eines Jahres Versehrtengeld gewährt werden, wenn zu
    erwarten ist, dass über diese Zeit hinaus keine Rente gebührt.
    @key 10008147/p212/abs1/satz1 -/
def statt (versFall tag : Datum) (keineRenteDanachZuErwarten : Wertung) : Befugnis :=
  if Datum.lt tag ⟨2017, 1, 1⟩ then .offen
  else match Wertung.und (Wertung.nicht (if Datum.lt (Datum.plusJahre versFall 1) tag then .ja
      else if tag = Datum.plusJahre versFall 1 then .offen else .nein)) keineRenteDanachZuErwarten with
    | .ja => .kann
    | .nein => .ausgeschlossen
    | .offen => .offen

/-- § 212 Abs 1 Satz 2: Ohne Rentenanspruch kann während der verursachten Arbeitsunfähigkeit Versehrtengeld gewährt werden,
    wenn kein Krankengeldanspruch besteht und weder Arbeitsverdienst noch Einkünfte aus der Beschäftigung bezogen werden.
    @key 10008147/p212/abs1/satz2 -/
def waehrendArbeitsunfaehigkeit (tag : Datum) (rentenanspruch arbeitsunfaehig krankengeld einkuenfte : Bool) : Befugnis :=
  if Datum.lt tag ⟨2017, 1, 1⟩ then .offen
  else if !rentenanspruch && arbeitsunfaehig && !krankengeld && !einkuenfte then .kann else .ausgeschlossen

/-- § 212 Abs 2 Satz 1 und 2: das Versehrtengeld je Tag in Cent (untere und obere Rundung): für nach dem ASVG
    Krankenversicherte in der Höhe des Krankengeldes nach § 141 (`krankengeld`), sonst der 60. Teil eines Zwölftels der
    Bemessungsgrundlage. Vor 2017 `none`.
    @key 10008147/p212/abs2/satz1
    @key 10008147/p212/abs2/satz2 -/
def taeglich (tag : Datum) (krankenversichert : Bool) (krankengeld bgl : Nat) : Option (Nat × Nat) :=
  if Datum.lt tag ⟨2017, 1, 1⟩ then none
  else if krankenversichert then some (krankengeld, krankengeld) else some (bgl / 720, (bgl + 719) / 720)

/-- § 212 Abs 2 Satz 3: § 208 gilt entsprechend (Ruhen bei Anstaltspflege).
    @key 10008147/p212/abs2/satz3 -/
def versehrtengeldRuht (tag : Datum) (anstaltspflegeWegenFolgen : Bool) (geld vorher : Nat) : Option Nat :=
  Rentenanfall204.ruht tag anstaltspflegeWegenFolgen geld vorher

/-- § 212 Abs 3 Satz 2 und 3: die Beträge in Cent (20 bis unter 30, 30 bis unter 40, 40, je weitere 10 v. H.) der Jahre
    2017 bis 2026; sonst nicht angegeben.
    @key 10008147/p212/abs3/satz2
    @key 10008147/p212/abs3/satz3
    @key 10008147/p212/abs3/satz5 -/
def betraege : Nat → Option (Nat × Nat × Nat × Nat)
  | 2017 => some (68570, 149155, 275331, 68820)
  | 2018 => some (69667, 151541, 279736, 69921)
  | 2019 => some (71060, 154572, 285331, 71319)
  | 2020 => some (72339, 157354, 290467, 72603)
  | 2021 => some (73424, 159714, 294824, 73692)
  | 2022 => some (74746, 162589, 300131, 75018)
  | 2023 => some (79081, 172019, 317539, 79369)
  | 2024 => some (86752, 188705, 348340, 87068)
  | 2025 => some (90743, 197385, 364364, 91073)
  | 2026 => some (93193, 202714, 374202, 93532)
  | _ => none

/-- Das einmalige Versehrtengeld nach Abs 3 in Cent für das Jahr `jahr` und die Minderung nach Abschluss der Heilbehandlung
    `grad`; unter 20 v. H. keines. -/
def einmaligBetrag (jahr grad : Nat) : Option Nat :=
  match betraege jahr with
  | none => none
  | some (a, b, c, je) =>
    if grad < 20 then none
    else if grad < 30 then some a
    else if grad < 40 then some b
    else some (c + (grad - 40) / 10 * je)

/-- § 212 Abs 3 Satz 1 mit RS0123299: Anspruch auf das einmalige Versehrtengeld. `teilversichert`: nach § 8 Abs 1 Z 3 lit
    h, i oder l, außer in den Fällen des § 175 Abs 5 Z 2. Die Minderung von mindestens 20 v. H. muss über drei Monate nach
    dem Eintritt hinaus bestehen (`letzterTag`) und nach Abschluss der Heilbehandlung (`gradNachBehandlung`). Für
    Versicherungsfälle vor 2017 `offen`.
    @key 10008147/p212/abs3/satz1 -/
def einmaligAnspruch (teilversichert : Bool) (grad gradNachBehandlung : Nat) (versFall letzterTag : Datum) : Wertung :=
  if Datum.lt versFall ⟨2017, 1, 1⟩ then .offen
  else Wertung.ofBool (teilversichert && decide (20 ≤ grad) && Datum.lt (Versehrtenrente.dreiMonateNach versFall) letzterTag &&
    decide (20 ≤ gradNachBehandlung))

/-- § 212 Abs 3 Satz 4: Auf eine Versehrtenrente aus demselben Versicherungsfall wird das Versehrtengeld angerechnet,
    soweit es übersteigt, was bei früherem Anfall der Rente bis zum Zeitpunkt des § 204 Abs 4 gebührt hätte
    (`fiktiv`).
    @key 10008147/p212/abs3/satz4 -/
def anrechnung (versehrtengeld fiktiv : Nat) : Nat := versehrtengeld - fiktiv

/-! ## Sätze -/

/-- § 211 Abs 1: höchstens 24 Monate und höchstens die Vollrente; ohne die Gefahr keine Leistung. -/
theorem asvg_211_deckel :
    renteZulaessig ⟨2026, 1, 1⟩ .ja .ja 3000000 2000000 24 = .kann ∧
    renteZulaessig ⟨2026, 1, 1⟩ .ja .ja 3000000 2000000 25 = .ausgeschlossen ∧
    renteZulaessig ⟨2026, 1, 1⟩ .ja .ja 3000000 2000001 12 = .ausgeschlossen ∧
    renteZulaessig ⟨2026, 1, 1⟩ .nein .ja 3000000 100 1 = .ausgeschlossen ∧
    renteZulaessig ⟨2026, 1, 1⟩ .ja .offen 3000000 100 1 = .offen ∧
    betragZulaessig ⟨2026, 1, 1⟩ .ja .ja .ja 3000000 [1000000, 1000000] = .kann ∧
    betragZulaessig ⟨2026, 1, 1⟩ .ja .ja .ja 3000000 [1000000, 1000001] = .ausgeschlossen ∧
    betragZulaessig ⟨2026, 1, 1⟩ .ja .ja .nein 3000000 [100] = .ausgeschlossen ∧
    betragZulaessig ⟨2026, 1, 1⟩ .ja .ja .offen 3000000 [100] = .offen ∧
    rehabilitation ⟨2026, 1, 1⟩ .ja .ja = .kann ∧ rehabilitation ⟨1985, 12, 31⟩ .ja .ja = .offen := by decide

/-- § 211 Abs 2: Die Versehrtenrente wird durch die Übergangsrente nicht kleiner. -/
theorem asvg_211_daneben (v u : Nat) : gesamtbezug v u - u = v := by simp [gesamtbezug]

/-- § 212 Abs 1: die beiden Kann-Fälle mit ihren Grenzen. -/
theorem asvg_212_kann :
    statt ⟨2025, 3, 1⟩ ⟨2026, 2, 28⟩ .ja = .kann ∧ statt ⟨2025, 3, 1⟩ ⟨2026, 3, 1⟩ .ja = .offen ∧
    statt ⟨2025, 3, 1⟩ ⟨2026, 3, 2⟩ .ja = .ausgeschlossen ∧ statt ⟨2025, 3, 1⟩ ⟨2026, 2, 1⟩ .nein = .ausgeschlossen ∧
    waehrendArbeitsunfaehigkeit ⟨2026, 1, 1⟩ false true false false = .kann ∧
    waehrendArbeitsunfaehigkeit ⟨2026, 1, 1⟩ true true false false = .ausgeschlossen ∧
    waehrendArbeitsunfaehigkeit ⟨2026, 1, 1⟩ false false false false = .ausgeschlossen ∧
    waehrendArbeitsunfaehigkeit ⟨2026, 1, 1⟩ false true true false = .ausgeschlossen ∧
    waehrendArbeitsunfaehigkeit ⟨2026, 1, 1⟩ false true false true = .ausgeschlossen ∧
    waehrendArbeitsunfaehigkeit ⟨2016, 12, 31⟩ false true false false = .offen ∧
    statt ⟨2015, 3, 1⟩ ⟨2016, 1, 1⟩ .ja = .offen := by decide

/-- § 212 Abs 2: Krankengeldhöhe für Versicherte, sonst Bemessungsgrundlage durch 720; Ruhen wie bei der Rente. -/
theorem asvg_212_taeglich :
    taeglich ⟨2026, 1, 1⟩ true 5000 3600000 = some (5000, 5000) ∧ taeglich ⟨2026, 1, 1⟩ false 5000 3600000 = some (5000, 5000) ∧
    taeglich ⟨2026, 1, 1⟩ false 0 3600001 = some (5000, 5001) ∧
    taeglich ⟨2016, 12, 31⟩ false 0 3600001 = none ∧ taeglich ⟨2017, 1, 1⟩ true 1 0 = some (1, 1) ∧
    versehrtengeldRuht ⟨2026, 1, 1⟩ true 5000 3000 = some 2000 ∧
    versehrtengeldRuht ⟨2026, 1, 1⟩ false 5000 3000 = none := by decide

/-- § 212 Abs 3: die Stufen 2026 (931,93, 2 027,14, 3 742,02 und je 935,32 Euro). -/
theorem asvg_212_stufen :
    einmaligBetrag 2026 19 = none ∧ einmaligBetrag 2026 20 = some 93193 ∧ einmaligBetrag 2026 29 = some 93193 ∧
    einmaligBetrag 2026 30 = some 202714 ∧ einmaligBetrag 2026 39 = some 202714 ∧
    einmaligBetrag 2026 40 = some 374202 ∧ einmaligBetrag 2026 49 = some 374202 ∧
    einmaligBetrag 2026 50 = some 467734 ∧ einmaligBetrag 2026 100 = some 935394 ∧
    einmaligBetrag 2027 50 = none ∧ einmaligBetrag 2016 50 = none ∧ einmaligBetrag 2017 20 = some 68570 := by
  decide

/-- § 212 Abs 3 Satz 1: Anspruch nur bei Teilversicherung, 20 v. H. über drei Monate und danach. -/
theorem asvg_212_anspruch :
    einmaligAnspruch true 20 20 ⟨2026, 1, 15⟩ ⟨2026, 4, 16⟩ = .ja ∧
    einmaligAnspruch true 20 20 ⟨2026, 1, 15⟩ ⟨2026, 4, 15⟩ = .nein ∧
    einmaligAnspruch true 19 20 ⟨2026, 1, 15⟩ ⟨2026, 8, 1⟩ = .nein ∧
    einmaligAnspruch true 20 19 ⟨2026, 1, 15⟩ ⟨2026, 8, 1⟩ = .nein ∧
    einmaligAnspruch false 80 80 ⟨2026, 1, 15⟩ ⟨2026, 8, 1⟩ = .nein ∧
    einmaligAnspruch true 40 40 ⟨2026, 1, 15⟩ ⟨2026, 8, 1⟩ = .ja ∧
    einmaligAnspruch true 40 40 ⟨2016, 12, 31⟩ ⟨2026, 8, 1⟩ = .offen ∧ einmaligAnspruch true 40 40 ⟨2017, 1, 1⟩ ⟨2026, 8, 1⟩ = .ja ∧
    Versehrtenrente.anspruch true 40 12 = false := by decide

/-- § 212 Abs 3 Satz 4: Angerechnet wird nur der Überschuss über das fiktiv Gebührende. -/
theorem asvg_212_anrechnung : anrechnung 374202 100000 = 274202 ∧ anrechnung 93193 200000 = 0 := by decide

/-- §§ 211 und 212: Die ersten gerechneten Tage sind der 1. Jänner 1986 und der 1. Jänner 2017. -/
theorem asvg_212_stichtage :
    befugnis ⟨1986, 1, 1⟩ .ja .ja = .kann ∧ statt ⟨2016, 6, 1⟩ ⟨2017, 1, 1⟩ .ja = .kann ∧
    statt ⟨2016, 6, 1⟩ ⟨2016, 12, 31⟩ .ja = .offen ∧
    waehrendArbeitsunfaehigkeit ⟨2017, 1, 1⟩ false true false false = .kann := by decide

/-- § 212 Abs 3 Satz 5: die kundgemachten Beträge der Jahre 2017 bis 2025 in Cent. -/
theorem asvg_212_betragstabelle :
    betraege 2017 = some (68570, 149155, 275331, 68820) ∧
    betraege 2018 = some (69667, 151541, 279736, 69921) ∧
    betraege 2019 = some (71060, 154572, 285331, 71319) ∧
    betraege 2020 = some (72339, 157354, 290467, 72603) ∧
    betraege 2021 = some (73424, 159714, 294824, 73692) ∧
    betraege 2022 = some (74746, 162589, 300131, 75018) ∧
    betraege 2023 = some (79081, 172019, 317539, 79369) ∧
    betraege 2024 = some (86752, 188705, 348340, 87068) ∧
    betraege 2025 = some (90743, 197385, 364364, 91073) :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

end AustrianLawLean.ASVG.Uebergangsrente211

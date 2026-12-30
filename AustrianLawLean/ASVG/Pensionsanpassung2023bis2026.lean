import AustrianLawLean.ASVG.Pensionsanpassung2027
import AustrianLawLean.ASVG.Zuschlaege113
import AustrianLawLean.Grundlagen.Wertung

/-!
# Pensionsanpassungen 2023 bis 2027 (§§ 775, 783, 790, 807, 814, 815, 823 ASVG)

Fassung: RIS, geltende Fassung am 30. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`): § 775 (`NOR40248142`), § 783 (`NOR40252086`), § 790 (`NOR40256478`), § 807 (`NOR40265291`), § 814 (`NOR40275023`), § 815 (`NOR40272325`), § 823 (`NOR40279636`).
Die Anpassung 2027 (§ 823) steht in `ASVG.Pensionsanpassung2027`; dieses Modul benützt sie für 2027.

Zitate:
* **§ 775 Abs 1 ASVG:** „wenn es nicht mehr als 5 670 € monatlich beträgt, um 5,8%;“ „wenn es über 5 670 € monatlich beträgt, um 328,86 €.“
* **§ 775 Abs 6 ASVG:** „dass die erstmalige Anpassung mindestens in jener Höhe gebührt, die sich aus der Vervielfachung mit dem Faktor 1,029 ergibt“
* **§ 783 Abs 3 ASVG:** „§ 108h Abs. 1a ist bei den Pensionsanpassungen für die Kalenderjahre 2024 und 2025 nicht anzuwenden.“
* **§ 790 Abs 1 ASVG:** „wenn es nicht mehr als 5 850 € monatlich beträgt, um 9,7%;“ „wenn es über 5 850 € monatlich beträgt, um 567,45 €.“
* **§ 807 Abs 1 ASVG:** „wenn es nicht mehr als 6 060 € monatlich beträgt, um 4,6%;“ „wenn es über 6 060 € monatlich beträgt, um 278,76 €.“
* **§ 814 Abs 1 ASVG:** „wenn es nicht mehr als 2 500 € monatlich beträgt, um 2,7%;“ „wenn es über 2 500 € monatlich beträgt, um 67,50 €.“ „Auf den so ermittelten Erhöhungsbetrag ist § 108h Abs. 1a erster Satz entsprechend anzuwenden.“
* **§ 775 Abs 3 ASVG:** „so ist jede einzelne Pension entweder mit dem Prozentsatz nach Abs. 1 Z 1 oder – im Fall des Abs. 1 Z 2 – mit jenem Prozentsatz zu erhöhen, der dem Anteil von 328,86 € am Gesamtpensionseinkommen entspricht.“
* **§ 775 Abs 4 ASVG:** „die mit dem Hundertsatz von 60 bemessene Pension mit dem Anpassungsfaktor für das Kalenderjahr 2023 zu vervielfachen.“
* **§ 823 Abs 2 Satz 3 ASVG:** „wenn die pensionsbeziehende Person am 31. Dezember 2026 darauf Anspruch hat.“
* **§ 823 Abs 2 Z 3 ASVG:** „eine Teilpension nach § 4a APG in der Höhe, die sich bei Teilung der Teilpension durch jenen Faktor ergibt, der dem prozentuellen Ausmaß der Arbeitszeitreduktion nach § 4a Abs. 3 APG entspricht.“
* **§ 815 ASVG:** „darf die Erhöhung nach § 814 Abs. 1 unter Heranziehung des Gesamtpensionseinkommens nach § 814 Abs. 2 und unter Berücksichtigung des § 814 Abs. 3 nicht überschreiten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

OGH (RIS Justiz), abgefragt am 30. Dezember 2026. Rechtssätze unter der Norm: §§ 775, 783, 790, 807, 814, 815 je 0 Treffer. Volltextsuche mit
‚Pensionsanpassung UND Gesamtpensionseinkommen UND Aliquotierung‘: 5 Treffer, davon zwei gelesen (die Entscheidungen der OLG nicht). VwGH und VfGH nicht abgefragt.
* **10 ObS 21/26z (19. Mai 2026), zu § 790 Abs 2 Satz 3:** Eine vom Sonderpensionenbegrenzungsgesetz erfasste Betriebspension, die nur nach vertraglicher Zusage
  anzupassen ist, ist nicht nach einem ‚Materiengesetz‘ anzupassen und zählt nicht zum Gesamtpensionseinkommen; keine Analogie: »eine Anpassung der
  (Sonder-)Pension auf gesetzlicher Grundlage voraussetzt.« Der Wortlaut ‚Materiengesetz‘ steht auch in § 807 und § 814, nicht in § 775.
* **10 ObS 23/24s (12. März 2024), zu § 775 Abs 1 und 6:** außerordentliche Revision zurückgewiesen; die Anpassung 2023 mit 2,9 % war in dritter Instanz nicht
  mehr strittig. Gegen die Aliquotierung nach § 108h Abs 1a verweist der OGH auf VfGH G 197/2023 (nicht gelesen).

## Befunde

* **An keiner Grenze ein Sprung (`asvg_anpassung_ohne_sprung`):** In jedem Jahr 2023 bis 2027 ist der Fixbetrag der Prozentsatz von der Grenze.
* **2024 und 2025 volle erste Anpassung (`asvg_erste_anpassung_je_jahr`):** auch bei Stichtag im Vorjahr; 2026 und 2027 nur die Hälfte.

## Annahmen und Lesarten

* Beträge in Cent; Rundung auf Cent kaufmännisch (der Wortlaut sagt dazu nichts).
* 2023, erste Anpassung (Stichtag 2022): § 108h Abs 1a in der damaligen Fassung ist nicht gelesen; § 775 Abs 6 gibt nur die Untergrenze 1,029.
  Gerechnet wird sie nur bis zur Grenze von 5 670 Euro. Darüber ist offen, wie sich die Untergrenze zum Fixbetrag verhält.
  Die Untergrenze ist für eine einzige Pension gerechnet (Gesamtpensionseinkommen gleich Pension).
* ‚Stichtag im Vorjahr‘ meint den für § 108h Abs 1a maßgeblichen Stichtag (bei Hinterbliebenenpensionen kann es der Stichtag der Stammleistung sein, siehe
  `ASVG.Pensionsanpassung2027`).
* Die Aufteilung nach Abs 3 rechnet den Anteil am Gesamtpensionseinkommen; § 790 und § 807 haben keine Aliquotierung des Anteils.
* Deckel der Sonderpensionen: ‚Stichtag im Vorjahr‘ ist auch dort Eingabe (ob und wann eine Sonderpension einen Stichtag im Sinn des § 108h Abs 1a hat,
  sagt der Text nicht). 2026 ist der Anteil dann halbiert (§ 814 Abs 1 Schlussteil), 2023 `none`.
* Teilpension 2027: § 823 Abs 2 Z 3 teilt durch den Faktor, der dem Ausmaß der Arbeitszeitreduktion ‚nach § 4a Abs. 3 APG‘ entspricht. § 4a Abs 3 APG nennt
  Spannen der Reduktion (25 bis 40, 40,01 bis 60, 60,01 bis 75 %) und je Spanne einen Anteil (25, 50, 75 %). Ob die tatsächliche Reduktion oder der Anteil der
  Spanne gemeint ist, ist nicht eindeutig. Gerechnet wird nur, wo beides zusammenfällt (genau 25, 50 oder 75 %), sonst `none`.

## Nicht modelliert

* @nicht-modelliert 10008147/p775/abs3/satz2: Aliquotierung des Anteils 2023 nach § 108h Abs 1a erster Satz; dessen damalige Fassung ist nicht gelesen.
* @nicht-modelliert 10008147/p775/abs1/s1: Die Erhöhung nach Abs 1 gilt auch in den Fällen des Abs 6; die Rechnung des Abs 6 steht in `erstmalig`.
* @nicht-modelliert 10008147/p775/abs5/satz1-2: Meldungen der auszahlenden Stellen an den Pensionsversicherungsträger bis 31. Dezember 2022; die Frist ist abgelaufen.
* @nicht-modelliert 10008147/p775/abs7/satz2: Zählt landesgesetzliche Leistungen zur Deckelung der Sonderpensionen; welche das sind, steht im Landesrecht.
* @nicht-modelliert 10008147/p790/abs5/satz1-2: Meldungen der auszahlenden Stellen; Frist abgelaufen.
* @nicht-modelliert 10008147/p790/abs6/satz2: Landesgesetzliche Sonderpensionen, siehe § 775 Abs 7 Satz 2.
* @nicht-modelliert 10008147/p807/abs5/satz1-2: Meldungen der auszahlenden Stellen; Frist abgelaufen.
* @nicht-modelliert 10008147/p807/abs6/satz2: Landesgesetzliche Sonderpensionen.
* @nicht-modelliert 10008147/p814/abs5/satz1-2: Meldungen der auszahlenden Stellen; Frist abgelaufen.
* @nicht-modelliert 10008147/p815/t1/satz2: Landesgesetzliche Sonderpensionen.

## Mutationstest

`tools/mutiere.py`, 30. Dezember 2026: 118 Mutanten über das ganze Modul, 108 gültig, 101 getötet, 7 überlebt; die geänderten Funktionen (`zaehlt`,
`sonderErhoehungZulaessig`, `teilpensionHeranzuziehen`) erneut: 56 Mutanten, 52 gültig, alle getötet. Die nach dem ersten Lauf ergänzten Sätze (`asvg_anpassung_rundung`) töten die Rundungs-, Halbierungs- und
Dezemberhöhen-Mutanten sowie die um 1 erhöhten Grenzen. Gleichwertig und daher nicht tötbar: die um 1 verringerte Grenze und `≤` statt `<` in
`erhoehung` (an der Grenze ist Prozentsatz gleich Fixbetrag, auch in `anteil`), Rundungskonstante 5001 (alle Sätze sind Vielfache von 10 Hundertsteln
Prozent, ein Rest 4999 kommt nicht vor) und die vertauschten Argumente in `hinterbliebeneOhneAuszahlung` (Multiplikation).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 775, 783, 790, 807, 814, 815, 823 ASVG (Pensionsanpassungen 2023 bis 2027) | `asvg_anpassung_ohne_sprung`, `asvg_erste_anpassung_je_jahr`, `asvg_anpassung_anteil_bis_grenze`

set_option autoImplicit false

namespace AustrianLawLean.ASVG.Pensionsanpassung2023bis2026

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Die Werte eines Jahres: Grenze des monatlichen Gesamtpensionseinkommens und Fixbetrag in Cent, Prozentsatz in Hundertsteln Prozent. -/
structure Werte where
  grenze : Nat
  satz : Nat
  fixbetrag : Nat
  deriving DecidableEq, Repr

/-- § 775 Abs 1, § 790 Abs 1, § 807 Abs 1, § 814 Abs 1, § 823 Abs 1: die Werte je Kalenderjahr; andere Jahre `none`.

    @key 10008147/p775/abs1/satz1
    @key 10008147/p775/abs1/z1
    @key 10008147/p775/abs1/z2
    @key 10008147/p790/abs1/satz1
    @key 10008147/p790/abs1/z1
    @key 10008147/p790/abs1/z2
    @key 10008147/p807/abs1/satz1
    @key 10008147/p807/abs1/z1
    @key 10008147/p807/abs1/z2
    @key 10008147/p814/abs1/satz1
    @key 10008147/p814/abs1/z1
    @key 10008147/p814/abs1/z2 -/
def werte : Nat → Option Werte
  | 2023 => some ⟨567000, 580, 32886⟩
  | 2024 => some ⟨585000, 970, 56745⟩
  | 2025 => some ⟨606000, 460, 27876⟩
  | 2026 => some ⟨250000, 270, 6750⟩
  | 2027 => some ⟨Pensionsanpassung2027.grenze, Pensionsanpassung2027.satzHundertstelProzent, Pensionsanpassung2027.fixbetrag⟩
  | _ => none

/-- Erhöhung des Gesamtpensionseinkommens im Jahr `jahr` in Cent (ohne Sonderregeln für die erste Anpassung); für 2027 die Funktion des § 823.

    @key 10008147/p775/abs1/satz1
    @key 10008147/p790/abs1/satz1
    @key 10008147/p807/abs1/satz1
    @key 10008147/p814/abs1/satz1 -/
def erhoehung (jahr gesamt : Nat) : Option Nat :=
  if jahr = 2027 then some (Pensionsanpassung2027.erhoehung gesamt)
  else (werte jahr).map fun w => if gesamt ≤ w.grenze then (gesamt * w.satz + 5000) / 10000 else w.fixbetrag

/-- Ergebnis der Anpassung für die Pension, auch bei der ersten Anpassung. -/
inductive Ergebnis where
  /-- Dieser Betrag in Cent. -/
  | betrag (cent : Nat)
  /-- Mindestens dieser Betrag in Cent; die genaue Höhe ist nicht gerechnet. -/
  | mindestens (cent : Nat)
  /-- Nicht entschieden oder Jahr nicht erfasst. -/
  | offen
  deriving DecidableEq, Repr

/-- Die Erhöhung mit den Regeln zur ersten Anpassung (`stichtagImVorjahr`): 2023 mindestens 2,9 % (§ 775 Abs 6, bis zur Grenze; darüber offen),
    2024 und 2025 ungekürzt (§ 783 Abs 3), 2026 und 2027 die Hälfte (§ 814 Abs 1 und § 823 Abs 1 mit § 108h Abs 1a erster Satz).

    @key 10008147/p775/abs6
    @key 10008147/p783/abs3
    @key 10008147/p814/abs1/s1 -/
def erstmalig (jahr : Nat) (stichtagImVorjahr : Bool) (gesamt : Nat) : Ergebnis :=
  if jahr = 2027 then .betrag (Pensionsanpassung2027.erhoehungMitStichtag stichtagImVorjahr gesamt)
  else match erhoehung jahr gesamt with
    | none => .offen
    | some e =>
      if !stichtagImVorjahr then .betrag e
      else if jahr = 2023 then (if gesamt ≤ 567000 then .mindestens ((gesamt * 29 + 500) / 1000) else .offen)
      else if jahr = 2026 then .betrag ((e + 1) / 2)
      else .betrag e

/-- § 775 Abs 3, § 790 Abs 3, § 807 Abs 3, § 814 Abs 3, § 823 Abs 3: Erhöhung einer einzelnen Pension `pension`, die Teil des
    Gesamtpensionseinkommens `gesamt` ist: bis zur Grenze mit demselben Prozentsatz, darüber mit dem Anteil des Fixbetrags am Gesamteinkommen.
    `none`, wenn das Jahr fehlt, die Pension größer als das Ganze ist oder es kein Einkommen gibt.
    Die Halbierung der ersten Anpassung (`erstmalig`) ist hier nicht berücksichtigt.

    @key 10008147/p775/abs3/satz1
    @key 10008147/p790/abs3
    @key 10008147/p807/abs3
    @key 10008147/p814/abs3
    @key 10008147/p823/abs3 -/
def anteil (jahr gesamt pension : Nat) : Option Nat :=
  if gesamt = 0 ∨ gesamt < pension then none
  else (werte jahr).map fun w =>
    if gesamt ≤ w.grenze then (pension * w.satz + 5000) / 10000 else (2 * pension * w.fixbetrag + gesamt) / (2 * gesamt)

/-- § 775 Abs 7, § 790 Abs 6, § 807 Abs 6, § 815: Eine Sonderpension (vom Sonderpensionenbegrenzungsgesetz erfasst) darf um höchstens den Anteil
    nach Abs 3 erhöht werden. Bei Stichtag im Vorjahr ist der Deckel 2026 halbiert (§ 814 Abs 1) und 2023 nicht gerechnet (`none`); 2024 und 2025 gibt es
    keine Halbierung (§ 783 Abs 3). 2027 ist hier nicht erfasst.

    @key 10008147/p775/abs7/satz1
    @key 10008147/p790/abs6/satz1
    @key 10008147/p807/abs6/satz1
    @key 10008147/p815/t1/satz1 -/
def sonderErhoehungZulaessig (jahr : Nat) (stichtagImVorjahr : Bool) (gesamt pension erhoehung : Nat) : Option Bool :=
  if jahr = 2027 ∨ (jahr = 2023 ∧ stichtagImVorjahr) then none
  else (anteil jahr gesamt pension).map fun a => decide (erhoehung ≤ if jahr = 2026 ∧ stichtagImVorjahr then (a + 1) / 2 else a)

/-- § 775 Abs 4, § 790 Abs 4, § 807 Abs 4, § 814 Abs 4: Bei Hinterbliebenenpensionen ohne Auszahlungsbetrag wird die mit 60 % bemessene Pension
    mit dem Anpassungsfaktor vervielfacht (`faktorTausendstel`, aus der Verordnung des Jahres).

    @key 10008147/p775/abs4
    @key 10008147/p790/abs4
    @key 10008147/p807/abs4
    @key 10008147/p814/abs4 -/
def hinterbliebeneOhneAuszahlung (pension60 faktorTausendstel : Nat) : Nat := Zuschlaege113.festerBetrag pension60 faktorTausendstel

/-- Was zum Gesamtpensionseinkommen zählen kann (§ 775 Abs 2 und die gleichlautenden Absätze der späteren Jahre). -/
inductive Posten where
  /-- Pension aus der gesetzlichen Pensionsversicherung; `befristetBisJahresende`: endet mit 31. Dezember des Vorjahres;
      `hinterbliebeneOhneBetrag`: Hinterbliebenenpension ohne Auszahlungsbetrag nach § 264 Abs 2 oder 6a. -/
  | gesetzlichePension (befristetBisJahresende hinterbliebeneOhneBetrag : Bool)
  /-- Leistung nach dem Sonderpensionenbegrenzungsgesetz. `anspruchZumJahresende` verlangt jedes Jahr; `anzupassen` nur 2023 bis 2026 (ab 2024
      ‚nach dem jeweiligen Materiengesetz‘; eine nur vertraglich anzupassende Betriebspension erfüllt das nicht, 10 ObS 21/26z), 2027 nicht. -/
  | sonderpension (anspruchZumJahresende anzupassen : Bool)
  /-- Ruhe- oder Versorgungsbezug nach dem Bundestheater- oder Bundesbahn-Pensionsgesetz, der im Dezember gebührt und zum 1. Jänner angepasst wird. -/
  | theaterOderBahnbezug (gebuehrtImDezember anzupassen : Bool)
  | kinderzuschuss
  | ausgleichszulage
  | bonus299a
  deriving DecidableEq, Repr

/-- Zählt der Posten im Jahr `jahr`? Der Abs 2 nimmt die aufgezählten Leistungen aus und nennt die einbezogenen. `none`: Jahr nicht erfasst.

    @key 10008147/p775/abs2/satz1
    @key 10008147/p775/abs2/satz2
    @key 10008147/p775/abs2/satz3
    @key 10008147/p775/abs2/s1
    @key 10008147/p790/abs2/satz1
    @key 10008147/p790/abs2/satz2
    @key 10008147/p790/abs2/satz3
    @key 10008147/p790/abs2/s1
    @key 10008147/p807/abs2/satz1
    @key 10008147/p807/abs2/satz2
    @key 10008147/p807/abs2/satz3
    @key 10008147/p814/abs2/satz1
    @key 10008147/p814/abs2/satz2
    @key 10008147/p814/abs2/satz3
    @key 10008147/p814/abs2/s1
    @key 10008147/p823/abs2/satz1
    @key 10008147/p823/abs2/satz2
    @key 10008147/p823/abs2/satz3
    @key 10008147/p823/abs2/s1 -/
def zaehlt (jahr : Nat) (p : Posten) : Option Bool :=
  if (werte jahr).isNone then none
  else some <| match p with
    | .gesetzlichePension befristet ohneBetrag => !befristet && !ohneBetrag
    | .sonderpension anspruch anzupassen => anspruch && (decide (jahr = 2027) || anzupassen)
    | .theaterOderBahnbezug dez anzupassen => dez && anzupassen
    | .kinderzuschuss | .ausgleichszulage | .bonus299a => false

/-- Höhe, mit der eine Hinterbliebenen- oder Invaliditätspension ins Gesamtpensionseinkommen eingeht: die im Dezember mit den Erhöhungen,
    Verminderungen oder der Teilpension gebührende Höhe (§ 264 Abs 6, 6a; § 254 Abs 6, 7).

    @key 10008147/p775/abs2/satz4
    @key 10008147/p775/abs2/z1
    @key 10008147/p775/abs2/z2
    @key 10008147/p790/abs2/satz4
    @key 10008147/p790/abs2/z1
    @key 10008147/p790/abs2/z2
    @key 10008147/p807/abs2/satz4
    @key 10008147/p807/abs2/z1
    @key 10008147/p807/abs2/z2
    @key 10008147/p814/abs2/satz4
    @key 10008147/p814/abs2/z1
    @key 10008147/p814/abs2/z2
    @key 10008147/p823/abs2/satz4
    @key 10008147/p823/abs2/z1
    @key 10008147/p823/abs2/z2 -/
def hoeheImDezember (bemessen erhoehung verminderung : Nat) : Option Nat :=
  if verminderung ≤ bemessen + erhoehung then some (bemessen + erhoehung - verminderung) else none

/-- § 823 Abs 2 Z 3 (ab 2027): Höhe in Cent, mit der eine Teilpension nach § 4a APG ins Gesamtpensionseinkommen eingeht. `reduktion` ist die
    Arbeitszeitreduktion in Hundertsteln Prozent. Gerechnet nur bei genau 25, 50 oder 75 % (siehe Annahmen), sonst `none`.

    @key 10008147/p823/abs2/z3 -/
def teilpensionHeranzuziehen (teilpension reduktion : Nat) : Option Nat :=
  if reduktion = 2500 then some (teilpension * 4)
  else if reduktion = 5000 then some (teilpension * 2)
  else if reduktion = 7500 then some ((teilpension * 4 + 1) / 3)
  else none

/-! ## Sätze -/

/-- **Satz (kein Sprung an der Grenze, in jedem Jahr):** Knapp unter und über der Grenze ist die Erhöhung der Fixbetrag. -/
theorem asvg_anpassung_ohne_sprung :
    (erhoehung 2023 567000, erhoehung 2023 567001) = (some 32886, some 32886) ∧
    (erhoehung 2024 585000, erhoehung 2024 585001) = (some 56745, some 56745) ∧
    (erhoehung 2025 606000, erhoehung 2025 606001) = (some 27876, some 27876) ∧
    (erhoehung 2026 250000, erhoehung 2026 250001) = (some 6750, some 6750) ∧
    (erhoehung 2027 693000, erhoehung 2027 693001) = (some 20444, some 20444) := by decide

/-- **Satz (erste Anpassung je Jahr, 2 000 Euro Gesamtpensionseinkommen, Stichtag im Vorjahr):** 2023 mindestens 58 Euro, 2024 voll 194 Euro,
    2025 voll 92 Euro, 2026 die Hälfte 27 Euro, 2027 die Hälfte 29,50 Euro. -/
theorem asvg_erste_anpassung_je_jahr :
    erstmalig 2023 true 200000 = .mindestens 5800 ∧ erstmalig 2023 true 567000 = .mindestens 16443 ∧
    erstmalig 2023 true 567001 = .offen ∧ erstmalig 2023 false 200000 = .betrag 11600 ∧
    erstmalig 2024 true 200000 = .betrag 19400 ∧ erstmalig 2025 true 200000 = .betrag 9200 ∧
    erstmalig 2026 true 200000 = .betrag 2700 ∧ erstmalig 2027 true 200000 = .betrag 2950 ∧
    erstmalig 2022 false 200000 = .offen ∧ erstmalig 2028 true 200000 = .offen ∧ erhoehung 2022 1 = none := by decide

/-- **Satz (Aufteilung):** Bis zur Grenze bekommt jede Pension denselben Prozentsatz. -/
theorem asvg_anpassung_anteil_bis_grenze (jahr gesamt pension : Nat) (w : Werte) (hw : werte jahr = some w)
    (h : pension ≤ gesamt) (h0 : gesamt ≠ 0) (hg : gesamt ≤ w.grenze) :
    anteil jahr gesamt pension = some ((pension * w.satz + 5000) / 10000) := by
  have h' : ¬(gesamt = 0 ∨ gesamt < pension) := by omega
  simp [anteil, h', hw, hg]

/-- Beispiele zur Aufteilung: über der Grenze bekommt eine Pension von 4 000 Euro bei 8 000 Euro Gesamteinkommen 2023 die Hälfte von 328,86 Euro. -/
theorem asvg_anpassung_anteil_beispiele :
    anteil 2023 800000 400000 = some 16443 ∧ anteil 2023 800000 800000 = some 32886 ∧ anteil 2023 800000 800001 = none ∧
    anteil 2023 0 0 = none ∧ anteil 2022 800000 1 = none ∧ anteil 2024 200000 100000 = some 9700 ∧
    anteil 2026 300000 100000 = some 2250 := by decide

/-- **Satz (Deckel der Sonderpensionen):** Mehr als der Anteil ist nicht zulässig, genau der Anteil schon; 2026 ist er bei Stichtag im Vorjahr halbiert,
    2023 dann nicht gerechnet. -/
theorem asvg_sonderpension_deckel :
    sonderErhoehungZulaessig 2023 false 800000 400000 16443 = some true ∧
    sonderErhoehungZulaessig 2023 false 800000 400000 16444 = some false ∧
    sonderErhoehungZulaessig 2023 true 800000 400000 1 = none ∧
    sonderErhoehungZulaessig 2024 true 200000 100000 9700 = some true ∧
    sonderErhoehungZulaessig 2025 true 200000 100000 4600 = some true ∧
    sonderErhoehungZulaessig 2026 true 200000 100000 1350 = some true ∧
    sonderErhoehungZulaessig 2026 true 200000 100000 1351 = some false ∧
    sonderErhoehungZulaessig 2026 false 200000 100000 2700 = some true ∧
    sonderErhoehungZulaessig 2026 true 200000 100100 1352 = some true ∧
    sonderErhoehungZulaessig 2027 false 800000 400000 1 = none ∧ sonderErhoehungZulaessig 2022 false 800000 400000 1 = none := by decide

/-- **Satz (Zählung):** Ausgleichszulage, Kinderzuschuss, Bonus und befristete Pensionen zählen nicht; die Sonderpension braucht 2023 bis 2026 Anspruch
    und Anpassung, 2027 nur den Anspruch. -/
theorem asvg_gesamtpension_posten :
    zaehlt 2023 (.gesetzlichePension false false) = some true ∧ zaehlt 2026 (.gesetzlichePension true false) = some false ∧
    zaehlt 2027 (.gesetzlichePension false true) = some false ∧ zaehlt 2024 (.sonderpension true true) = some true ∧
    zaehlt 2023 (.sonderpension true false) = some false ∧ zaehlt 2026 (.sonderpension true false) = some false ∧
    zaehlt 2027 (.sonderpension true false) = some true ∧ zaehlt 2027 (.sonderpension false true) = some false ∧
    zaehlt 2025 (.sonderpension false true) = some false ∧
    zaehlt 2027 (.theaterOderBahnbezug true true) = some true ∧ zaehlt 2027 (.theaterOderBahnbezug false true) = some false ∧
    zaehlt 2027 (.theaterOderBahnbezug true false) = some false ∧
    zaehlt 2027 .kinderzuschuss = some false ∧ zaehlt 2023 .ausgleichszulage = some false ∧ zaehlt 2025 .bonus299a = some false ∧
    zaehlt 2022 .kinderzuschuss = none ∧ zaehlt 2028 (.gesetzlichePension false false) = none := by decide

/-- **Satz (Teilpension):** Bei halber Arbeitszeit zählt eine Teilpension von 4 000 Euro mit 8 000 Euro; bei 40 % Reduktion ist der Divisor nicht eindeutig. -/
theorem asvg_teilpension_heranziehen :
    teilpensionHeranzuziehen 400000 5000 = some 800000 ∧ teilpensionHeranzuziehen 100000 2500 = some 400000 ∧
    teilpensionHeranzuziehen 300000 7500 = some 400000 ∧ teilpensionHeranzuziehen 100000 7500 = some 133333 ∧
    teilpensionHeranzuziehen 200000 7500 = some 266667 ∧ teilpensionHeranzuziehen 100000 4000 = none ∧
    teilpensionHeranzuziehen 100000 2501 = none ∧ anteil 2027 800000 400000 = some 10222 := by decide

/-- Beispiele zur Dezemberhöhe und zum Faktor: eine mit 60 % bemessene Pension von 1 000 Euro steigt mit dem Faktor 1,029 auf 1 029 Euro. -/
theorem asvg_hinterbliebene_faktor :
    hinterbliebeneOhneAuszahlung 100000 1029 = 102900 ∧ hinterbliebeneOhneAuszahlung 100000 1058 = 105800 ∧
    hoeheImDezember 100000 5000 0 = some 105000 ∧ hoeheImDezember 100000 0 30000 = some 70000 ∧
    hoeheImDezember 100 0 101 = none := by decide

/-- **Satz (Rundung und Grenzfälle):** Ein halber Cent wird aufgerundet; knapp über der Grenze wird mit dem Fixbetrag aufgeteilt, nicht mit dem
    Prozentsatz; die halbe erste Anpassung 2026 rundet auf; die Dezemberhöhe kann genau null sein. -/
theorem asvg_anpassung_rundung :
    erhoehung 2023 250 = some 15 ∧ erstmalig 2023 true 500 = .mindestens 15 ∧ erstmalig 2023 true 431 = .mindestens 12 ∧
    anteil 2023 567001 250 = some 14 ∧ anteil 2024 585001 500 = some 48 ∧ anteil 2025 606001 250 = some 11 ∧
    anteil 2026 250001 500 = some 13 ∧ erstmalig 2026 true 100100 = .betrag 1352 ∧
    hoeheImDezember 100 0 100 = some 0 ∧ hoeheImDezember 100000 5000 100000 = some 5000 := by decide

end AustrianLawLean.ASVG.Pensionsanpassung2023bis2026

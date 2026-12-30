import AustrianLawLean.StbG.Verleihung
import AustrianLawLean.Grundlagen.Datum

/-!
# Staatsbürgerschaft: Erwerb außerhalb der Verleihung nach Aufenthaltsjahren (§§ 7, 10a, 16, 17, 57, 58c StbG)

Fassung: RIS, geltende Fassung am 30. Dezember 2026, CC BY 4.0; bis zum 1. Jänner 2030 keine weitere kundgemachte Fassung, Gesetzesnummer `10005579`. StbG 1985 § 7 (`NOR40154227`),
§ 10a (`NOR40193317`), § 16 (`NOR40278076`), § 17 (`NOR40154206`), § 57 (`NOR40154285`), § 58c (`NOR40243224`), § 12 Abs 1 Z 2 (`NOR40205575`), § 13 (`NOR40076030`) und § 60 (`NOR40278078`).

Außerdem gelesen: § 10 Abs 4 (`NOR40278073`) und § 64a Abs 35 (`NOR40278079`). Nur diese Absätze werden hier verwendet; die Paragraphen sind
nicht Absatz für Absatz zugeordnet, deshalb ohne Stellen-Tags.

Zitate:
* **§ 7 Abs 1 StbG:** „Kinder erwerben die Staatsbürgerschaft mit dem Zeitpunkt der Geburt, wenn in diesem Zeitpunkt“ die Mutter Staatsbürgerin ist (Z 1) oder
  der Vater Staatsbürger ist und Vater nach § 144 Abs 1 ABGB (Ehemann, Anerkenntnis, gerichtliche Feststellung) ist (Z 2 bis 4).
* **§ 57 Abs 1 und 2 StbG:** Erwerb durch Anzeige, wer „zumindest in den letzten 15 Jahren von einer österreichischen Behörde fälschlich als Staatsbürger
  behandelt wurde und dies nicht zu vertreten hat“; „Die Anzeige ist binnen sechs Monaten ab Kenntnis der fälschlichen Behandlung gemäß Abs. 1 einzubringen.“
* **§ 58c Abs 5 StbG:** „Die Abs. 3 und 4 gelten nicht, wenn der Fremde die Staatsbürgerschaft nicht mehr besitzt, weil er eine fremde Staatsangehörigkeit erworben
  hat (§ 27), es sei denn, der Fremde wusste zum Zeitpunkt des Erwerbs der fremden Staatsangehörigkeit nicht, dass er im Besitz der Staatsbürgerschaft ist. Die Abs. 3 und 4 gelten weiters nicht, wenn der Fremde die Staatsbürgerschaft nach §§ 32 bis 34 oder 37 verloren hat.“

* **§ 64a Abs 35 StbG:** Die §§ 46 Abs. 1, 58c und 66 in der Fassung BGBl. I Nr. 48/2022 treten mit dem Monatsersten nach Kundmachung in Kraft (1. Mai 2022).
  „§ 58c Abs. 5 ist auf Sachverhalte anzuwenden, in denen die Staatsbürgerschaft ab Inkrafttreten dieses Bundesgesetzes verloren wurde.“
* **§ 60 StbG:** „Die §§ 7a, 11a Abs. 1 Z 1 und 2 und Abs. 2 und 3, 13, 16, […] sind auf eingetragene Partnerschaften und eingetragene Partner sinngemäß anzuwenden.“
  Wo dieses Modul „Ehegatte“, „Ehe“ oder „Heirat“ sagt (§§ 13, 16), ist die eingetragene Partnerschaft mitgemeint.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Annahmen

Ob die Verfolgung vorlag und ob eine Behandlung zu vertreten ist, sind Eingaben. Die übrigen Voraussetzungen (§ 10 Abs 1 Z 2 bis 6 und 8, Abs 2) sind nicht Teil dieser Funktionen.

## Nicht modelliert

Geburt im Ausland mit sonstiger Staatenlosigkeit (§ 7 Abs 3), Legitimation (§ 7a), Fundkinder (§ 8), Regeln für Geburten vor dem 1. September 1983, §§ 14 und 59, § 10 Abs 4 Z 2, Anzeige nach § 64a.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 7, 10 Abs 4, 10a, 12 Abs 1 Z 2, 13, 16, 17, 57, 58c, 64a Abs 35 StbG | `falschbehandlung_frist`, `ausschluss58c_bei_wissen`

set_option autoImplicit false

namespace AustrianLawLean.StbG.Erwerb

open Grundlagen
open Grundlagen.Datum

/-! ## Nicht modellierte Bestimmungen

@nicht-modelliert 10005579/p60/t1: Gleichstellung der eingetragenen Partner; die Funktionen unterscheiden nicht zwischen Ehe und Partnerschaft.
@nicht-modelliert 10005579/p12/abs1/satz1: Einleitung; die Voraussetzungen des § 10 stehen in `StbG.Verleihung`.
@nicht-modelliert 10005579/p12/abs1/z1: siehe Modul `StbG.Verleihung` (30 und 15 Jahre).
@nicht-modelliert 10005579/p12/abs1/z3: Anspruch des Kindes eines schon österreichischen Elternteils, nur im Text der Baumseite genannt.
@nicht-modelliert 10005579/p10a/abs1: Nachweise selbst, in `StbG.Verleihung.nachweiseErfuellt`.
@nicht-modelliert 10005579/p10a/abs4: Ersatz des Deutschnachweises, Teil des Nachweises.
@nicht-modelliert 10005579/p10a/abs4a: Ersatz des Prüfungsnachweises, Teil des Nachweises.
@nicht-modelliert 10005579/p10a/abs5: Prüfung durch die Landesregierung, Verfahren.
@nicht-modelliert 10005579/p10a/abs6: Verordnungsermächtigung.
@nicht-modelliert 10005579/p10a/abs7: Vorbereitung und Verfahren.
@nicht-modelliert 10005579/p17/abs3/satz2: Begriff der erheblichen Behinderung, Wertung; Parameter `erheblichBehindertMitSorge`.
@nicht-modelliert 10005579/p17/abs3/satz3: Nachweis durch den Amtsarzt, Verfahren.
@nicht-modelliert 10005579/p7/abs1/s1: Rückwirkung von Anerkenntnis und Feststellung binnen acht Wochen; `vaterNachAbgb` meint die Lage bei der Geburt.
@nicht-modelliert 10005579/p16/abs2: Sonderfall der Erstreckung, nicht gefragt.
@nicht-modelliert 10005579/p17/abs1a: Sonderfall der Erstreckung auf Kinder.
@nicht-modelliert 10005579/p17/abs2: Sonderfall der Erstreckung auf Kinder.
@nicht-modelliert 10005579/p17/abs4: Sonderfall der Erstreckung.
@nicht-modelliert 10005579/p57/abs1: Voraussetzungen der Anzeige, Wertungen.
@nicht-modelliert 10005579/p57/abs4: Wirkung der Anzeige.
@nicht-modelliert 10005579/p57/abs5: Erstreckung.
@nicht-modelliert 10005579/p58c/abs1: Personenkreis, Tatsachen.
@nicht-modelliert 10005579/p58c/abs1a: Personenkreis, Tatsachen.
@nicht-modelliert 10005579/p58c/abs2: Personenkreis, Tatsachen.
@nicht-modelliert 10005579/p58c/abs3: Anzeige der Nachkommen, Tatsachen.
@nicht-modelliert 10005579/p58c/abs4: Anzeige, Tatsachen.
@nicht-modelliert 10005579/p58c/abs6: Verfahren.
@nicht-modelliert 10005579/p58c/abs7: Verfahren.
@nicht-modelliert 10005579/p58c/abs8: Verfahren.
@nicht-modelliert 10005579/p58c/abs9: Verfahren.
@nicht-modelliert 10005579/p58c/abs10: Verfahren.
@nicht-modelliert 10005579/p7/abs2: Geburt nach dem Tod eines Elternteils, Sonderfall.
@nicht-modelliert 10005579/p7/abs3: Erwerb im Ausland bei sonst eintretender Staatenlosigkeit, nur im Text. -/

/-- § 7 Abs 1: Erwerb mit der Geburt. `mutter` und `vaterStaatsbuerger` meinen den Zeitpunkt der Geburt; `vaterNachAbgb` heißt: Er ist Vater nach § 144
    Abs 1 ABGB (Ehe, Anerkenntnis oder gerichtliche Feststellung).
    @key 10005579/p7/abs1/satz1
    @key 10005579/p7/abs1/z1
    @key 10005579/p7/abs1/z2
    @key 10005579/p7/abs1/z3
    @key 10005579/p7/abs1/z4 -/
def abstammung (mutter vaterStaatsbuerger vaterNachAbgb : Bool) : Bool := mutter || (vaterStaatsbuerger && vaterNachAbgb)

/-- § 57 Abs 1 und 3: die nötige Zahl von Jahren fälschlicher Behandlung; wer Grundwehr-, Ausbildungs- oder ordentlichen Zivildienst geleistet hat, braucht
    keine.
    @key 10005579/p57/abs3 -/
def falschbehandlungJahre (dienstGeleistet : Bool) : Nat := if dienstGeleistet then 0 else 15

/-- § 57 Abs 2: letzter Tag der Sechsmonatsfrist ab Kenntnis (ohne Verschiebung am Wochenende, § 33 AVG ist nicht geprüft; wer den Tag nutzt, ist auf der
    sicheren Seite).
    @key 10005579/p57/abs2 -/
def anzeigeBis (kenntnis : Datum) : Datum := plusMonate kenntnis 6

/-- § 58c Abs 5 mit § 64a Abs 35 Satz 2: Sperrt die eigene frühere Staatsbürgerschaft der Nachkommen den Weg nach Abs 3 und 4? `verlustAb` ist der Tag
    des Verlusts: Abs 5 gilt nur für Verluste ab dem 1. Mai 2022. `verlustDurch27` heißt: durch Erwerb einer fremden Staatsangehörigkeit verloren;
    `wusste`: beim Erwerb wusste er, dass er sie hatte; `entziehungOderVerzicht`: §§ 32 bis 34 oder 37.
    @key 10005579/p58c/abs5/satz1
    @key 10005579/p58c/abs5/satz2 -/
def gesperrt58c (verlustAb : Datum) (verlustDurch27 wusste entziehungOderVerzicht : Bool) : Bool :=
  Datum.le ⟨2022, 5, 1⟩ verlustAb && ((verlustDurch27 && wusste) || entziehungOderVerzicht)

/-- § 10a Abs 3: Bei Minderjährigen im Pflichtschulalter gelten die Nachweise als erbracht.
    `primarschule`: besucht oder im vorigen Semester besucht; `sekundarschule` mit positivem Deutsch.
    @key 10005579/p10a/abs3/satz1
    @key 10005579/p10a/abs3/z1
    @key 10005579/p10a/abs3/z2 -/
def schuelerNachweise (minderjaehrig primarschule sekundarschule deutschPositiv : Bool) : Bool :=
  minderjaehrig && (primarschule || (sekundarschule && deutschPositiv))

/-- § 10a Abs 2: Ausnahmen von den Nachweisen. `fallZ1`: Fall der §§ 10 Abs 4 oder 6, 11a Abs 2, 13, 57, 58c oder 59; `unmuendig`: unter 14 bei der
    Antragstellung; `gesundheit`: wegen dauerhaft schlechten Gesundheitszustands nicht möglich, mit amtsärztlichem Gutachten; `handlungsunfaehig`: aus
    anderem Grund als allein wegen des Alters nicht selbst handlungsfähig.
    @key 10005579/p10a/abs2 -/
def ausnahme10a (fallZ1 unmuendig gesundheit handlungsunfaehig : Bool) : Bool := fallZ1 || unmuendig || gesundheit || handlungsunfaehig

/-- § 16 Abs 1 Z 2: Status bei der Antragstellung: niedergelassen, Flüchtlingseigenschaft oder Lichtbildausweis nach § 5 ASG.
    @key 10005579/p16/abs1/z2/satz1
    @key 10005579/p16/abs1/z2/lita
    @key 10005579/p16/abs1/z2/litb
    @key 10005579/p16/abs1/z2/litc -/
def statusZ2 (niedergelassen fluechtling lichtbildausweis : Bool) : Bool := niedergelassen || fluechtling || lichtbildausweis

/-- § 16 Abs 1: Erstreckung auf den Ehegatten (§ 60: auch den eingetragenen Partner) im gemeinsamen Haushalt: sechs Jahre Aufenthalt, Status nach Z 2,
    Lebensgemeinschaft nicht aufgehoben, keine Fremdheit durch Entziehung (§§ 32, 33), Ehe seit fünf Jahren. Die §§ 10 Abs 1 Z 2 bis 8, Abs 2 und 3 sind
    zusätzlich nötig.
    @key 10005579/p16/abs1/satz1
    @key 10005579/p16/abs1/z1
    @key 10005579/p16/abs1/z3
    @key 10005579/p16/abs1/z4
    @key 10005579/p16/abs1/z5 -/
def erstreckungEhegatte (haushalt : Bool) (aufenthaltMonate : Nat) (statusNachAbs1Z2 aufgehoben entzogen : Bool) (eheJahre : Nat) : Bool :=
  haushalt && 72 ≤ aufenthaltMonate && statusNachAbs1Z2 && !aufgehoben && !entzogen && 5 ≤ eheJahre

/-- § 17 Abs 1 und 3: Erstreckung auf Kinder der Mutter (§ 143 ABGB) oder des Vaters (§ 144 Abs 1 ABGB), der die Staatsbürgerschaft verliehen wird: minderjährig
    (bei erheblicher Behinderung mit Haushalt oder Sorgepflicht entfällt das), ledig, nicht durch Entziehung Fremde; dazu § 16 Abs 1 Z 2 (Status).
    @key 10005579/p17/abs1/satz1
    @key 10005579/p17/abs1/z1
    @key 10005579/p17/abs1/z2
    @key 10005579/p17/abs1/s1
    @key 10005579/p17/abs3/satz1 -/
def erstreckungKind (mutterOderVater minderjaehrig erheblichBehindertMitSorge ledig entzogen statusNachAbs1Z2 : Bool) : Bool :=
  mutterOderVater && (minderjaehrig || erheblichBehindertMitSorge) && ledig && !entzogen && statusNachAbs1Z2

/-- § 12 Abs 2: Anspruch des unmündigen Kindes eines österreichischen Vaters, bei dem § 7 nicht greift. Verlangt sonst nur § 10 Abs 1 Z 5 und 6.
    `vaterBeiGeburtStaatsbuerger`: Z 2; `anerkanntOderFestgestellt`: Z 3 (§ 144 Abs 1 Z 2 oder 3 ABGB); `fallPar7`: Z 4; `niedergelassenOderVaterImAusland`:
    Z 1 (rechtmäßig niedergelassen) oder der Schlussteil (Vater seit zwölf Monaten im Ausland).
    @key 10005579/p12/abs2 -/
def anspruchUnmuendigesKind (unmuendig vaterBeiGeburtStaatsbuerger anerkanntOderFestgestellt fallPar7 niedergelassenOderVaterImAusland : Bool) : Bool :=
  unmuendig && vaterBeiGeburtStaatsbuerger && anerkanntOderFestgestellt && !fallPar7 && niedergelassenOderVaterImAusland

example : anspruchUnmuendigesKind true true true false true = true ∧ anspruchUnmuendigesKind false true true false true = false ∧
    anspruchUnmuendigesKind true false true false true = false ∧ anspruchUnmuendigesKind true true false false true = false ∧
    anspruchUnmuendigesKind true true true true true = false ∧ anspruchUnmuendigesKind true true true false false = false := by decide

/-! ## Frühere Staatsbürger -/

/-- § 10 Abs 4 Z 1: Von der Wartezeit (Abs 1 Z 1) und dem Hindernis der Verwaltungsstrafen (Abs 2 Z 2) ist abzusehen: Aufenthalt im Bundesgebiet,
    mindestens zehn Jahre ununterbrochen Staatsbürger, nicht durch Entziehung (§§ 32 bis 34) verloren. -/
def ohneWartezeit (aufenthalt : Bool) (jahreUnunterbrochen : Nat) (durchEntziehung : Bool) : Bool :=
  aufenthalt && 10 ≤ jahreUnunterbrochen && !durchEntziehung

/-- § 12 Abs 1 Z 2: Anspruch nach Verlust ohne volle Handlungsfähigkeit (nicht durch Entziehung nach §§ 32 oder 33), seither fremd, rechtmäßig hier, Antrag
    binnen zwei Jahren nach Erlangung der vollen Handlungsfähigkeit. Die §§ 10 Abs 1 Z 2 bis 8, Abs 2 und 3 sind zusätzlich nötig.
    @key 10005579/p12/abs1/z2 -/
def anspruchAlsKindVerloren (nichtVollHandlungsfaehig durchEntziehung seitherFremd rechtmaessig : Bool) (erlangung antrag : Datum) : Bool :=
  nichtVollHandlungsfaehig && !durchEntziehung && seitherFremd && rechtmaessig && Datum.le antrag (plusMonate erlangung 24)

/-- § 13 (§ 60: auch eingetragene Partner): Anspruch nach Verlust durch Heirat mit einem Fremden, Erwerb seiner Staatsangehörigkeit während der Ehe
    oder gleichzeitigen Erwerb derselben fremden Staatsangehörigkeit mit dem Ehegatten (Z 1 lit a bis c), seither fremd, Ehe aufgelöst, Antrag binnen fünf Jahren danach.
    @key 10005579/p13/t1/satz1
    @key 10005579/p13/z1
    @key 10005579/p13/z2
    @key 10005579/p13/z3
    @key 10005579/p13/z4 -/
def anspruchNachEhe (verlorenDurchEhe seitherFremd aufgeloest : Bool) (aufloesung antrag : Datum) : Bool :=
  verlorenDurchEhe && seitherFremd && aufgeloest && Datum.le antrag (plusMonate aufloesung 60)

/-- Grenzbeispiele für § 64a Abs 35: der 30. April und der 1. Mai 2022. -/
example : gesperrt58c ⟨2022, 4, 30⟩ true true true = false ∧ gesperrt58c ⟨2022, 5, 1⟩ true true false = true ∧
    gesperrt58c ⟨2022, 5, 1⟩ true false false = false ∧ gesperrt58c ⟨2022, 5, 1⟩ false true false = false ∧
    gesperrt58c ⟨2022, 5, 1⟩ false false true = true := by decide

example : ausnahme10a false false false false = false ∧ ausnahme10a true false false false = true ∧ ausnahme10a false true false false = true ∧
    ausnahme10a false false true false = true ∧ ausnahme10a false false false true = true := by decide

example : statusZ2 false false false = false ∧ statusZ2 true false false = true ∧ statusZ2 false true false = true ∧ statusZ2 false false true = true := by
  decide

example : ohneWartezeit true 10 false = true ∧ ohneWartezeit true 9 false = false ∧ ohneWartezeit false 10 false = false ∧
    ohneWartezeit true 10 true = false := by decide

example : anspruchAlsKindVerloren true false true true ⟨2027, 3, 1⟩ ⟨2029, 3, 1⟩ = true ∧
    anspruchAlsKindVerloren true false true true ⟨2027, 3, 1⟩ ⟨2029, 3, 2⟩ = false ∧
    anspruchAlsKindVerloren false false true true ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ = false ∧
    anspruchAlsKindVerloren true true true true ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ = false ∧
    anspruchAlsKindVerloren true false false true ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ = false ∧
    anspruchAlsKindVerloren true false true false ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ = false := by decide

example : anspruchNachEhe true true true ⟨2027, 3, 1⟩ ⟨2032, 3, 1⟩ = true ∧ anspruchNachEhe true true true ⟨2027, 3, 1⟩ ⟨2032, 3, 2⟩ = false ∧
    anspruchNachEhe false true true ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ = false ∧ anspruchNachEhe true false true ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ = false ∧
    anspruchNachEhe true true false ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ = false := by decide

/-- **Befund:** Wer Grundwehrdienst oder ordentlichen Zivildienst geleistet hat, braucht für die Anzeige keine 15 Jahre; die Anzeigefrist ist sechs Monate. -/
theorem falschbehandlung_frist :
    falschbehandlungJahre false = 15 ∧ falschbehandlungJahre true = 0 ∧ anzeigeBis ⟨2027, 1, 15⟩ = ⟨2027, 7, 15⟩ := by decide

/-- **Befund:** Nachkommen, die selbst wissentlich durch Erwerb einer fremden Staatsangehörigkeit verloren haben, scheiden aus; wer nichts wusste, nicht. -/
theorem ausschluss58c_bei_wissen :
    gesperrt58c ⟨2023, 1, 1⟩ true true false = true ∧ gesperrt58c ⟨2023, 1, 1⟩ true false false = false ∧ gesperrt58c ⟨2021, 1, 1⟩ true true false = false := by
  decide

example : abstammung true false false = true ∧ abstammung false true true = true ∧ abstammung false true false = false ∧
    abstammung false false true = false := by decide

example : schuelerNachweise true true false false = true ∧ schuelerNachweise true false true true = true ∧
    schuelerNachweise true false true false = false ∧ schuelerNachweise false true true true = false := by decide

example : erstreckungEhegatte true 72 true false false 5 = true ∧ erstreckungEhegatte false 72 true false false 5 = false ∧
    erstreckungEhegatte true 71 true false false 5 = false ∧ erstreckungEhegatte true 72 false false false 5 = false ∧
    erstreckungEhegatte true 72 true true false 5 = false ∧ erstreckungEhegatte true 72 true false true 5 = false ∧
    erstreckungEhegatte true 72 true false false 4 = false := by decide

example : erstreckungKind true true false true false true = true ∧ erstreckungKind true false true true false true = true ∧
    erstreckungKind true false false true false true = false ∧ erstreckungKind true true false false false true = false ∧
    erstreckungKind true true false true true true = false ∧ erstreckungKind true true false true false false = false ∧
    erstreckungKind false true false true false true = false := by decide

end AustrianLawLean.StbG.Erwerb

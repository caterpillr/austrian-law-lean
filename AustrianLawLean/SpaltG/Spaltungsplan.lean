import AustrianLawLean.GmbHG.Verschmelzung96
import AustrianLawLean.AktG.Glaeubiger226

/-!
# Spaltung: Arten, Spaltungsplan, Kapital und Haftung der Organe (§§ 1 bis 3 SpaltG)

Fassung: RIS, Bundesgesetz über die Spaltung von Kapitalgesellschaften (Gesetzesnummer `10003416`), geltende Fassung am 25. Dezember 2026, CC BY 4.0. § 1 (`NOR12038570`), § 2 (`NOR40070276`), § 3 (`NOR40130166`), Art. 11 § 1 (`NOR40098053`), Art. 11 § 2 (`NOR40109024`).

* **Wer sich spalten kann:** eine AG oder eine GmbH. Sie überträgt Vermögen auf neue oder bestehende Kapitalgesellschaften. Dafür bekommen ihre Gesellschafter dort Anteile.
* **Aufspaltung:** Sie überträgt alles und erlischt. **Abspaltung:** Sie überträgt einen Teil und besteht weiter.
* **Der Spaltungsplan** legt fest, was wohin kommt. Er hat elf Punkte, die immer nötig sind, und zwei, die vom Fall abhängen.
* **Die Schlussbilanz** darf bei der Anmeldung höchstens neun Monate alt sein.
* **Das Kapital bleibt erhalten:** Nennkapital und gebundene Rücklagen dürfen zusammengerechnet nicht kleiner werden.
* **Vorstand und Aufsichtsrat** haften, wenn sie nicht beweisen, dass sie sorgfältig waren.

## Rechtsprechung

Abfrage am 25. Dezember 2026 nach Norm zu §§ 1 bis 19 SpaltG (Justiz, VwGH, VfGH), gelesen als Rechtssätze.

* **OGH RS0113261** (6 Ob 31/00b): Es muss kein ganzer Betrieb sein. Auch einzelne Sachen, Rechte, Beteiligungen und Schulden können übertragen werden (`spaltbar` fragt deshalb nicht danach).
* **OGH RS0112576** (2 Ob 237/99p): Die Zuordnung ist das Kernstück des Plans; »es genügt, wenn die zu übertragenden Vermögensteile bestimmbar sind«.
* **OGH RS0119657** (4 Ob 241/04a, zuletzt 7 Ob 199/25b): Der Plan ist so auszulegen, wie ihn ein verständiger Dritter verstehen durfte.
* **OGH RS0113010** (5 Ob 23/99i): Der Spaltungsstichtag legt nur den Wechsel in der Rechnungslegung fest. Übertragen wird erst mit der Eintragung (`SpaltG.Eintragung`).

**Materialien** (1252 BlgNR XXIV. GP, Erläuterungen zu BGBl. I Nr. 53/2011): Bei der Spaltung zur Neugründung hat ‚jedenfalls eine Gründungsprüfung zu erfolgen‘. Ein Verzicht darauf ist nicht vorgesehen.

## Befunde

* **Ein Verweis geht seit 2011 ins Leere** (`spaltg_organhaftung_wer`): Schadenersatz vom Vorstand bekommen nach § 3 Abs 5 nur Gesellschafter, die § 225c Abs 3 Z 2 AktG erfüllen. Der Verfassungsgerichtshof hat diese Ziffer aufgehoben.
* **Was für die Summe gilt, gilt nicht für jede Gesellschaft** (`spaltg_kapital`): Die abspaltende Gesellschaft darf danach weniger Kapital haben, wenn die neuen Gesellschaften den Rest haben.

## Auslegung

* **§ 1 Abs 2 Z 1:** Bei der Aufspaltung spricht das Gesetz von anderen Kapitalgesellschaften in der Mehrzahl. Ob eine einzige genügt, ist `offen`.
* **§ 2 Abs 1 Z 4 und 13:** Diese Punkte sind nur nötig, wenn das Kapital herabgesetzt wird oder eine Barabfindung anzubieten ist.
* **§ 2 Abs 2 Satz 3:** Fällt das Ende der neun Monate auf einen freien Tag, ist das Ergebnis dazwischen `offen`, wie bei der Verschmelzung (`GmbHG.Verschmelzung96`).
* **§ 3 Abs 5 Satz 3:** Die aufgehobene Z 2 verlangte eine Mindestbeteiligung. Ob seither jeder Gesellschafter den Ersatz verlangen kann oder die alte Grenze weiter gilt, ist für kleine Beteiligungen `offen`.

## Zeitlicher Bereich

`schlussbilanzFrist` rechnet für Stichtage ab 1. Jänner 2007 und gibt für Stichtage von 1. Juni 2019 bis 30. September 2020 kein Ergebnis, weil im Frühjahr 2020 Sonderregeln für solche Fristen galten. `organhaftungVerjaehrt` rechnet ab 2007. Die übrigen Funktionen haben kein Datum und geben den heutigen Text wieder, der in diesen Teilen spätestens seit August 2011 gilt.

## Nicht modelliert

* @nicht-modelliert p1/abs2/s1: Dass die Gesellschafter dafür neue Anteile bekommen, gehört zu jeder Spaltung (`Punkt.gewaehrung`).
* @nicht-modelliert p2/abs2/satz2: Für die Schlussbilanz gelten die Regeln des UGB über den Jahresabschluss.
* @nicht-modelliert p3/abs3/satz1: Für die neuen Gesellschaften gelten die Gründungsregeln ihrer Rechtsform (`AktG`, `GmbHG`).
* @nicht-modelliert p3/abs3/satz2: Gründer ist die übertragende Gesellschaft.
* @nicht-modelliert p3/abs1/satz3: Bindung der Rücklagen nach § 229 Abs 7 UGB auch bei kleinen GmbH.
* @nicht-modelliert p3/abs4/satz2: Ablauf der Gründungsprüfung nach dem AktG.
* @nicht-modelliert p3/abs4/satz4: Der Gründungsbericht entfällt.
* @nicht-modelliert p3/abs5/satz1: Haftung gegenüber den Gesellschaften nach § 41 AktG.
* @nicht-modelliert art11p1/t1: Hinweis auf umgesetzte Richtlinien.
* @nicht-modelliert art11p2/t1: Hinweis auf umgesetzte Richtlinien.
* Steuern (`UmgrStG.Spaltung`), das Arbeitsrecht bei Betriebsübergang.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1 bis 3 SpaltG, OGH RS0113261, RS0112576, RS0119657, RS0113010 (Aufspaltung und Abspaltung, Inhalt des Spaltungsplans, bare Zuzahlung bis zehn Prozent, Schlussbilanz höchstens neun Monate alt, Erhaltung von Nennkapital und Rücklagen, Haftung von Vorstand und Aufsichtsrat) | `spaltg_arten`, `spaltg_plan`, `spaltg_plan_vollstaendig`, `spaltg_plan_elf`, `spaltg_zuzahlung`, `spaltg_schlussbilanz`, `spaltg_kapital`, `spaltg_restvermoegen`, `spaltg_organhaftung`, `spaltg_organhaftung_wer`

namespace AustrianLawLean.SpaltG.Spaltungsplan

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und nicht)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender argKalender)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)

/-! ## Arten (§ 1) -/

/-- Was mit der übertragenden Gesellschaft geschieht. -/
inductive Art where
  /-- Sie überträgt alles und erlischt. -/
  | aufspaltung
  /-- Sie überträgt einen Teil und besteht weiter. -/
  | abspaltung
  deriving DecidableEq, Repr

/-- **§ 1 Abs 1 bis 3:** Kann sich die Gesellschaft so spalten? `neue` und `bestehende`: auf wie viele neue und schon bestehende Kapitalgesellschaften sie Vermögen überträgt. Beides zugleich ist erlaubt.
    * @key p1/abs1
    * @key p1/abs2/satz1
    * @key p1/abs2/z1
    * @key p1/abs2/z2
    * @key p1/abs3 -/
def spaltbar (kapitalgesellschaft : Bool) (art : Art) (neue bestehende : Nat) : Ausgang :=
  if !kapitalgesellschaft || neue + bestehende == 0 then .ausgeschlossen
  else match art with
    | .abspaltung => .besteht
    | .aufspaltung => if neue + bestehende = 1 then .offen else .besteht

/-! ## Der Spaltungsplan (§ 2 Abs 1 und 3) -/

/-- Was im Spaltungsplan stehen muss (§ 2 Abs 1 Z 1 bis 13). -/
inductive Punkt where
  /-- Firma, Sitz und die Satzungen aller Beteiligten. -/
  | firmaSitzSatzungen
  /-- Erklärung über die Übertragung gegen Anteile. -/
  | uebertragung
  /-- Umtauschverhältnis, Aufteilung der Anteile, Zuzahlungen. -/
  | umtauschverhaeltnis
  /-- Einzelheiten der Herabsetzung des Kapitals. -/
  | herabsetzung
  /-- Wie die neuen Anteile gewährt werden. -/
  | gewaehrung
  /-- Ab wann die Anteile am Gewinn teilnehmen. -/
  | gewinnAb
  /-- Spaltungsstichtag. -/
  | stichtag
  /-- Rechte einzelner Gesellschafter und Inhaber besonderer Rechte. -/
  | besondereRechte
  /-- Vorteile für Organe und Prüfer. -/
  | vorteile
  /-- Genaue Beschreibung und Zuordnung des Vermögens. -/
  | zuordnung
  /-- Was mit vergessenen Vermögensteilen geschieht. -/
  | auffangregel
  /-- Schlussbilanz, Eröffnungsbilanzen, bei der Abspaltung auch eine Spaltungsbilanz. -/
  | bilanzen
  /-- Bedingungen der Barabfindung. -/
  | barabfindung
  deriving DecidableEq, Repr

/-- Die dreizehn Punkte in der Reihenfolge des Gesetzes. -/
def punkte : List Punkt :=
  [.firmaSitzSatzungen, .uebertragung, .umtauschverhaeltnis, .herabsetzung, .gewaehrung, .gewinnAb, .stichtag, .besondereRechte, .vorteile, .zuordnung, .auffangregel, .bilanzen, .barabfindung]

/-- Umstände, von denen der Inhalt des Plans abhängt. -/
structure Fall where
  /-- Die übertragende Gesellschaft setzt ihr Nennkapital herab. -/
  herabgesetzt : Bool
  /-- Die Anteile werden anders verteilt als bisher (§ 8 Abs 3). -/
  nichtVerhaeltniswahrend : Bool
  /-- Eine neue Gesellschaft hat eine andere Rechtsform (§ 11). -/
  rechtsformuebergreifend : Bool
  /-- Alle Gesellschafter haben schriftlich in einer gesonderten Erklärung auf die Barabfindung verzichtet. -/
  alleVerzichten : Bool
  deriving DecidableEq, Repr

/-- **§ 2 Abs 1 Satz 2:** Muss dieser Punkt im Plan stehen?
    * @key p2/abs1/satz1
    * @key p2/abs1/satz2
    * @key p2/abs1/z4
    * @key p2/abs1/z13 -/
def noetig (f : Fall) : Punkt → Bool
  | .herabsetzung => f.herabgesetzt
  | .barabfindung => (f.nichtVerhaeltniswahrend || f.rechtsformuebergreifend) && !f.alleVerzichten
  | _ => true

/-- Was im Plan noch fehlt.
    * @key p2/abs1/z1
    * @key p2/abs1/z2
    * @key p2/abs1/z5
    * @key p2/abs1/z6
    * @key p2/abs1/z7
    * @key p2/abs1/z8
    * @key p2/abs1/z9
    * @key p2/abs1/z10
    * @key p2/abs1/z11
    * @key p2/abs1/z12 -/
def planFehlt (f : Fall) (enthalten : List Punkt) : List Punkt := punkte.filter fun p => noetig f p && !enthalten.contains p

/-- Wer den Gesellschaftern zusätzlich Geld zahlt. -/
inductive Zahler where
  | beteiligteGesellschaft
  | dritter
  deriving DecidableEq, Repr

/-- **§ 2 Abs 1 Z 3 und Abs 3:** Ist die bare Zuzahlung zulässig (Beträge in Cent)? Eine beteiligte Gesellschaft darf höchstens zehn Prozent des Grundkapitals zahlen, das auf die gewährten Anteile entfällt. Dritte dürfen unbeschränkt zahlen; ihre Erklärung braucht eine beglaubigte Unterschrift.
    * @key p2/abs1/z3
    * @key p2/abs3 -/
def zuzahlungZulaessig (z : Zahler) (betrag anteiligesKapital : Nat) (beglaubigt : Bool) : Bool :=
  match z with
  | .beteiligteGesellschaft => decide (10 * betrag ≤ anteiligesKapital)
  | .dritter => beglaubigt

/-- **§ 2 Abs 2:** Ist die Spaltung rechtzeitig angemeldet? Der Stichtag der Schlussbilanz darf höchstens neun Monate vor der Anmeldung liegen. Anmeldung vor dem Stichtag oder Stichtag außerhalb des zeitlichen Bereichs: kein Ergebnis.
    * @key p2/abs2/satz1
    * @key p2/abs2/satz3 -/
def schlussbilanzFrist (k : Fristkalender) (stichtag anmeldung : KalenderTag) : Option Wertung :=
  if Datum.lt anmeldung.1 stichtag.1 || Datum.lt stichtag.1 ⟨2007, 1, 1⟩ || (Datum.le ⟨2019, 6, 1⟩ stichtag.1 && Datum.le stichtag.1 ⟨2020, 9, 30⟩) then none
  else some ((GmbHG.Verschmelzung96.anmeldungEnde96 k stichtag).rechtzeitig anmeldung.1.toTag)

/-! ## Kapital (§ 3 Abs 1, 2 und 4) -/

/-- Kapital einer Gesellschaft in Cent. -/
structure Kapital where
  nennkapital : Nat
  gebundeneRuecklagen : Nat
  deriving DecidableEq, Repr

/-- **§ 3 Abs 1 und 2:** Bleibt das Kapital erhalten? `nachher`: alle beteiligten Gesellschaften nach der Spaltung, bei der Abspaltung auch die übertragende. `ordentlichHerabgesetzt`: um wie viel die übertragende Gesellschaft ihr Nennkapital nach den Regeln der ordentlichen Kapitalherabsetzung gesenkt hat; nur insoweit darf die Summe kleiner werden.
    * @key p3/abs1/satz1
    * @key p3/abs1/satz2
    * @key p3/abs2/satz1
    * @key p3/abs2/satz2 -/
def kapitalErhalten (vorher : Kapital) (nachher : List Kapital) (ordentlichHerabgesetzt : Nat) : Bool :=
  decide (vorher.nennkapital ≤ (nachher.map (·.nennkapital)).sum + ordentlichHerabgesetzt) && decide (vorher.gebundeneRuecklagen ≤ (nachher.map (·.gebundeneRuecklagen)).sum)

/-- **§ 3 Abs 4 Satz 1:** Reicht das Vermögen, das der abspaltenden Gesellschaft bleibt? Sein tatsächlicher Wert ohne Schulden muss Nennkapital und gebundene Rücklagen nach der Spaltung decken. Das prüft der Gründungsprüfer; er darf zugleich Spaltungsprüfer sein.
    * @key p3/abs4/satz1
    * @key p3/abs4/satz3 -/
def restvermoegenReicht (nettoaktivvermoegen : Nat) (nachher : Kapital) : Bool := decide (nachher.nennkapital + nachher.gebundeneRuecklagen ≤ nettoaktivvermoegen)

/-! ## Haftung von Vorstand und Aufsichtsrat (§ 3 Abs 5) -/

/-- **§ 3 Abs 5 Satz 2:** Muss das Mitglied von Vorstand oder Aufsichtsrat der übertragenden Gesellschaft einem Gesellschafter den Schaden ersetzen? `sorgfaltBewiesen`: Es hat bewiesen, dass es sorgfältig war.
    * @key p3/abs5/satz2 -/
def organhaftung (schadenDurchSpaltung sorgfaltBewiesen : Wertung) : Ausgang := folgeWenn (und schadenDurchSpaltung (nicht sorgfaltBewiesen))

/-- **§ 3 Abs 5 Satz 3:** Gehört der Gesellschafter zu denen, die Ersatz verlangen können? Verwiesen wird auf eine Mindestbeteiligung, die es seit 10. November 2011 nicht mehr gibt. Wer sie erreicht, ist jedenfalls berechtigt; für die anderen ist es `offen`. Vor diesem Tag kein Ergebnis.
    * @key p3/abs5/satz3 -/
def ersatzberechtigt (tag : Datum) (m : AktG.Ueberpruefung225c.Minderheit225c) : Option Ausgang :=
  if Datum.lt tag AktG.Ueberpruefung225c.aufhebungZ2 then none
  else some (if AktG.Ueberpruefung225c.mindestbeteiligungErfuellt225c m then .besteht else .offen)

/-- **§ 3 Abs 5 Satz 4:** Wird der Ersatz am Tag `klage` noch rechtzeitig verlangt? Fünf Jahre ab der Bekanntmachung der Eintragung. `straftat`: Der Schaden kommt aus einer schweren Straftat.
    * @key p3/abs5/satz4 -/
def organhaftungRechtzeitig (k : Fristkalender) (bekanntgemacht klage : KalenderTag) (straftat : Wertung) : Option Wertung :=
  if Datum.lt klage.1 bekanntgemacht.1 then none else AktG.Glaeubiger226.rechtzeitig227 k bekanntgemacht.1 klage.1 straftat

/-! ## Beispiele und Sätze -/

/-- **§ 1:** Abspalten kann eine GmbH auch auf eine einzige neue Gesellschaft. Ein Verein oder eine OG kann sich nicht spalten. -/
theorem spaltg_arten :
    spaltbar true .abspaltung 1 0 = .besteht ∧ spaltbar true .abspaltung 0 1 = .besteht ∧ spaltbar true .aufspaltung 1 1 = .besteht ∧ spaltbar true .aufspaltung 2 0 = .besteht ∧
    spaltbar true .aufspaltung 0 1 = .offen ∧ spaltbar false .abspaltung 1 0 = .ausgeschlossen ∧ spaltbar true .abspaltung 0 0 = .ausgeschlossen := by
  decide

/-- **§ 2 Abs 1:** Eine Barabfindung gehört nur in den Plan, wenn die Anteile anders verteilt werden oder die Rechtsform wechselt und nicht alle verzichtet haben. -/
theorem spaltg_plan :
    planFehlt ⟨false, false, false, false⟩ (punkte.erase .zuordnung) = [.zuordnung] ∧ planFehlt ⟨true, false, false, false⟩ (punkte.erase .herabsetzung) = [.herabsetzung] ∧
    planFehlt ⟨false, true, false, false⟩ (punkte.erase .barabfindung) = [.barabfindung] ∧ planFehlt ⟨false, false, true, false⟩ (punkte.erase .barabfindung) = [.barabfindung] ∧
    planFehlt ⟨false, true, true, true⟩ (punkte.erase .barabfindung) = [] := by
  decide

/-- **§ 2 Abs 1:** Die Liste enthält alle 13 Punkte des Gesetzes, jeden einmal. -/
theorem spaltg_plan_vollstaendig (p : Punkt) : punkte.contains p = true ∧ punkte.length = 13 := by
  cases p <;> decide

/-- **§ 2 Abs 1:** Elf Punkte sind in jedem Fall nötig. -/
theorem spaltg_plan_elf (f : Fall) : (punkte.filter (noetig ⟨false, false, false, false⟩)).length = 11 ∧ ∀ p, noetig ⟨false, false, false, false⟩ p = true → noetig f p = true := by
  refine ⟨by decide, ?_⟩
  intro p; cases p <;> simp [noetig]

/-- **§ 2 Abs 1 Z 3:** Auf 100.000 Euro Grundkapital darf eine beteiligte Gesellschaft 10.000 Euro zuzahlen, keinen Cent mehr. Ein Dritter darf mehr zahlen, wenn seine Unterschrift beglaubigt ist. -/
theorem spaltg_zuzahlung :
    zuzahlungZulaessig .beteiligteGesellschaft 1000000 10000000 false = true ∧ zuzahlungZulaessig .beteiligteGesellschaft 1000001 10000000 true = false ∧
    zuzahlungZulaessig .dritter 5000000 10000000 true = true ∧ zuzahlungZulaessig .dritter 1 10000000 false = false := by
  decide

/-- **§ 2 Abs 2:** Bei einer Schlussbilanz zum 31. Dezember 2025 kann bis Mittwoch, 30. September 2026, angemeldet werden. -/
theorem spaltg_schlussbilanz :
    schlussbilanzFrist (argKalender .offen) (kt 2025 12 31) (kt 2026 9 30) = some .ja ∧ schlussbilanzFrist (argKalender .offen) (kt 2025 12 31) (kt 2026 10 1) = some .nein ∧
    schlussbilanzFrist (argKalender .offen) (kt 2025 12 31) (kt 2025 12 30) = none ∧ schlussbilanzFrist (argKalender .offen) (kt 2025 12 31) (kt 2025 12 31) = some .ja ∧ schlussbilanzFrist (argKalender .offen) (kt 2006 12 31) (kt 2007 3 1) = none ∧ schlussbilanzFrist (argKalender .offen) (kt 2007 1 1) (kt 2007 3 1) = some .ja ∧
    schlussbilanzFrist (argKalender .offen) (kt 2019 5 31) (kt 2019 9 2) = some .ja ∧ schlussbilanzFrist (argKalender .offen) (kt 2019 6 1) (kt 2019 9 2) = none ∧
    schlussbilanzFrist (argKalender .offen) (kt 2020 9 30) (kt 2020 12 1) = none ∧ schlussbilanzFrist (argKalender .offen) (kt 2020 10 1) (kt 2020 12 1) = some .ja := by
  decide +kernel

/-- **§ 3 Abs 1 und 2:** Eine GmbH mit 100.000 Euro Stammkapital und 20.000 Euro gebundenen Rücklagen spaltet ab. Danach hat sie 60.000 Euro und die neue 40.000 Euro: Das genügt. Mit 39.999,99 Euro genügt es nur, wenn der fehlende Cent ordentlich herabgesetzt wurde. Bei den Rücklagen hilft das nicht. -/
theorem spaltg_kapital :
    kapitalErhalten ⟨10000000, 2000000⟩ [⟨6000000, 1000000⟩, ⟨4000000, 1000000⟩] 0 = true ∧ kapitalErhalten ⟨10000000, 2000000⟩ [⟨6000000, 1000000⟩, ⟨3999999, 1000000⟩] 0 = false ∧
    kapitalErhalten ⟨10000000, 2000000⟩ [⟨6000000, 1000000⟩, ⟨3999999, 1000000⟩] 1 = true ∧ kapitalErhalten ⟨10000000, 2000000⟩ [⟨6000000, 1000000⟩, ⟨4000000, 999999⟩] 1 = false := by
  decide

/-- **§ 3 Abs 4:** Hat die abspaltende GmbH danach 60.000 Euro Stammkapital und 10.000 Euro gebundene Rücklagen, muss ihr Vermögen nach Abzug der Schulden 70.000 Euro wert sein. -/
theorem spaltg_restvermoegen : restvermoegenReicht 7000000 ⟨6000000, 1000000⟩ = true ∧ restvermoegenReicht 6999999 ⟨6000000, 1000000⟩ = false := by
  decide

/-- **§ 3 Abs 5:** Der Vorstand haftet, solange er seine Sorgfalt nicht beweist. Ist die Eintragung am 2. März 2026 bekannt gemacht, kann bis Montag, 3. März 2031, geklagt werden, weil der 2. März ein Sonntag ist. -/
theorem spaltg_organhaftung :
    organhaftung .ja .nein = .besteht ∧ organhaftung .ja .ja = .nichtGeregelt ∧ organhaftung .nein .nein = .nichtGeregelt ∧ organhaftung .ja .offen = .offen ∧
    organhaftungRechtzeitig (argKalender .offen) (kt 2026 3 2) (kt 2031 3 3) .nein = some .ja ∧ organhaftungRechtzeitig (argKalender .offen) (kt 2026 3 2) (kt 2031 3 4) .nein = some .nein ∧
    organhaftungRechtzeitig (argKalender .offen) (kt 2026 3 2) (kt 2031 3 4) .offen = some .offen ∧ organhaftungRechtzeitig (argKalender .offen) (kt 2026 3 2) (kt 2026 3 1) .nein = none ∧ organhaftungRechtzeitig (argKalender .offen) (kt 2026 3 2) (kt 2026 3 2) .nein = some .ja := by
  decide +kernel

/-- **§ 3 Abs 5 Satz 3:** Wer ein Prozent des Kapitals hält, erfüllt auch die aufgehobene Grenze. Für weniger lässt das Gesetz die Frage offen. -/
theorem spaltg_organhaftung_wer :
    ersatzberechtigt ⟨2026, 3, 2⟩ ⟨100000, 10000000, false⟩ = some .besteht ∧ ersatzberechtigt ⟨2026, 3, 2⟩ ⟨99999, 10000000, false⟩ = some .offen ∧
    ersatzberechtigt ⟨2011, 11, 10⟩ ⟨99999, 10000000, false⟩ = some .offen ∧ ersatzberechtigt ⟨2011, 11, 9⟩ ⟨99999, 10000000, false⟩ = none := by
  decide

end AustrianLawLean.SpaltG.Spaltungsplan

import AustrianLawLean.TirBSFG.Befugnis

/-!
# Tiroler Bergsportführergesetz: Verwaltungsstrafen und Disziplinarstrafen (§§ 35, 37)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Tiroler Landesrecht, Stand 30. Dezember 2026 (Gesetzesnummer 10000261). Modelliert: § 37 Abs 1 lit a und Abs 2
(`LTI40049900`, ab 1. Jänner 2024; gleicher Inhalt in `LTI40046095`, 3. Juli 2021 bis 31. Dezember 2023), § 35 Abs 1, 6 und 9
(`LTI40053630`, ab 3. Jänner 2026; gleicher Inhalt in `LTI40034891`, 1. Jänner 2014 bis 2. Jänner 2026).
(CC BY 4.0)

Zitate (wörtlich):
* **§ 37 Abs 1 lit a**: „Tätigkeiten nach § 1 Abs. 1 ausübt, ohne dazu nach § 2 Abs. 1, 2 oder 3 oder nach § 2a Abs. 1 oder 3 befugt
  zu sein, wobei das Anbieten von Bergsportführertätigkeiten der Ausübung dieser Tätigkeiten gleichzuhalten ist,“
* **§ 37 Abs 2**: „Verwaltungsübertretungen nach Abs. 1 sind von der Bezirksverwaltungsbehörde mit Geldstrafe bis zu 3.000,– Euro zu
  ahnden.“
* **§ 35 Abs 1**: „Der Disziplinarausschuß hat über Mitglieder des Tiroler Bergsportführerverbandes, die durch ihr Verhalten das Ansehen
  ihres Standes schädigen oder die ihre Pflichten gegenüber dem Verband verletzen, eine Disziplinarstrafe zu verhängen.“
* **§ 35 Abs 6**: „a) der Verweis,“ „b) Geldstrafen bis zu 1.000,– Euro und“ „c) der Ausschluß aus dem Tiroler Bergsportführerverband.“
* **§ 35 Abs 9**: „Wenn seit der Begehung der Tat mehr als drei Jahre verstrichen sind, darf eine Disziplinarstrafe nicht mehr verhängt
  oder eine verhängte Disziplinarstrafe nicht mehr vollstreckt werden.“

## Annahmen und Lesarten

1. **§ 37 Abs 1 lit a**: Ob jemand befugt ist, kommt aus `Befugnis.ausuebung` (§§ 1, 2, 2a). `ausgeschlossen` erfüllt lit a, auch wenn
   die Tätigkeit nur angeboten wird, sofern sie überhaupt eine Befugnis verlangt (§ 25a Abs 5); `nichtAusgeschlossen` erfüllt ihn nicht, `offen` bleibt offen. Verschulden (§ 5 VStG),
   Verjährung (§ 31 VStG) und andere Ausschlussgründe sind nicht geprüft.
2. **Drei Jahre (§ 35 Abs 9)**: Am Tag, an dem drei Jahre seit der Tat vollendet sind, sind noch nicht ‚mehr als drei Jahre‘
   verstrichen; ab dem Folgetag sind sie es (Lesart, 29. Februar: Klemmregel). Ein Ende am Wochenende wird nicht verschoben
   (keine fristgebundene Handlung einer Partei, der Text ordnet nichts an).
3. **Stichtag**: Bei § 37 ist `stichtag` der Tag der Tat (§ 1 Abs 1 VStG), bei § 35 Abs 9 der Tag, an dem verhängt oder vollstreckt
   werden soll. Für Handlungstage vor dem 1. Jänner 2024 gibt das Modell kein Urteil: Dreijahresfristen, die durch das Frühjahr
   2020 laufen, können verlängert sein; ab 2024 sind sie in jedem Fall abgelaufen oder begannen danach.

## Geltungsbeginn

§ 37 Abs 1 lit a und Abs 2 lauten seit 3. Juli 2021 gleich; davor `offen`. § 35 Abs 1, 6 und 9 lauten seit 1. Jänner 2014
gleich (die Novelle LGBl. Nr. 3/2026 betrifft den Ausschuss); das Modell urteilt ab dem 1. Jänner 2024 (Annahme 3).

## Rechtsprechung

Abfrage beim LVwG vom 30. Dezember 2026 (Wortsuche ‚Bergsportführergesetz‘, 19 Treffer, die zehn neuesten durchsucht): Zwei Entscheidungen
wenden § 37 Abs 1 lit a und Abs 2 auf das Anbieten bzw. Führen ohne Befugnis an, LVwG Tirol 11. März 2026, LVwG-2025/28/2329-8
(ECLI:AT:LVWGTI:2026:LVwG.2025.28.2329.8), und 3. Februar 2020, LVwG-2018/27/2570-4 (ECLI:AT:LVWGTI:2020:LVwG.2018.27.2570.4).
Keine davon weicht vom Modell ab. Die übrigen neun Treffer sind nicht geöffnet. Zu § 35 nennt die Liste der Rechtssätze keine.

## Nicht modelliert

* **§ 37 Abs 1 lit b bis g**: Bezeichnungen, Abzeichen, Ausweise und Pflichten (Sachverhalte sind Eingaben ohne eigene Rechtsfolge
  außer der Strafe); lit h und i betreffen die Heranziehung von Helfern.
* **§ 35 Abs 2 bis 5, 7 und 8**: Zusammensetzung des Ausschusses, Disziplinaranwalt, Verfahren.

Keine Rechtsauskunft. Siehe README.

## Stellen ohne eigene Rechnung

@nicht-modelliert 10000261/p37@LTI40049900/abs1/litb: Führen der Bezeichnungen ohne Befugnis, Tatfrage ohne eigene Rechnung
@nicht-modelliert 10000261/p37@LTI40049900/abs1/litc: Abzeichen und Ausweise
@nicht-modelliert 10000261/p37@LTI40049900/abs1/litd: Pflichten der Berg- und Schiführer
@nicht-modelliert 10000261/p37@LTI40049900/abs1/lite: Verstoß eines Anwärters gegen § 14 Abs 2
@nicht-modelliert 10000261/p37@LTI40049900/abs1/litf: Pflichten der übrigen Befugten
@nicht-modelliert 10000261/p37@LTI40049900/abs1/litg: Bezeichnung im Geschäftsverkehr
@nicht-modelliert 10000261/p37@LTI40049900/abs1/lith: Unterstützung durch Helfer
@nicht-modelliert 10000261/p37@LTI40049900/abs1/liti: Heranziehung von Helfern entgegen § 3 Abs 4
@nicht-modelliert 10000261/p35@LTI40053630/abs2/satz1-5: Zusammensetzung des Ausschusses
@nicht-modelliert 10000261/p35@LTI40053630/abs3/satz1-2: Disziplinaranwalt
@nicht-modelliert 10000261/p35@LTI40053630/abs3a/satz1-5: Amtsdauer und Verzicht
@nicht-modelliert 10000261/p35@LTI40053630/abs3b/satz1-2: Unterrichtung der Landesregierung
@nicht-modelliert 10000261/p35@LTI40053630/abs4: Weisungsfreiheit
@nicht-modelliert 10000261/p35@LTI40053630/abs5/satz1-3: Beschlussfassung
@nicht-modelliert 10000261/p35@LTI40053630/abs7/satz1-2: Dauer des Ausschlusses und Mitteilung
@nicht-modelliert 10000261/p35@LTI40053630/abs8/satz1-3: Ablauf des Verfahrens
@nicht-modelliert 10000261/p35@LTI40053630/abs9/satz1: Parteien
@nicht-modelliert 10000261/p35@LTI40053630/abs9/satz4: Verweis auf das AVG
@nicht-modelliert 10000261/p35@LTI40053630/abs9/satz5-6: Einbringung und Verwendung der Geldstrafen

-/

-- Modultabelle: §§ 35, 37 Tiroler Bergsportführergesetz | `disziplin_grenzen`, `disziplin_verjaehrt_nach_drei_jahren`

namespace AustrianLawLean.TirBSFG.Strafen

open AustrianLawLean.Grundlagen

/-! ## § 37: Verwaltungsstrafen -/

/-- Erster Tag der modellierten Fassung von § 37. -/
def strafAb : Datum := ⟨2021, 7, 3⟩

/-- § 37 Abs 2: Höchststrafe in Cent (3 000 Euro). -/
def hoechststrafeCent : Nat := 300000

/-- Ergebnis für den Tatbestand des § 37 Abs 1 lit a. -/
inductive Tatbestand where
  | erfuellt
  | nichtErfuellt
  | offen
  deriving DecidableEq, Repr

/-- § 37 Abs 1 lit a: `a` ist das Ergebnis von `Befugnis.ausuebung`; `ausgeuebt` oder `angeboten` sind die Tathandlungen.
`befugnisNoetig` ist `false`, wenn die Tätigkeit keine Befugnis verlangt (§ 25a Abs 5, `Befugnisse.befugnisNachAbs5Noetig`).

@key 10000261/p37@LTI40049900/abs1/satz1
@key 10000261/p37@LTI40049900/abs1/lita
@key 10000261/p37@LTI40049900/abs1/s1 -/
def tatbestandA (stichtag : Datum) (a : Befugnis.Ausuebung) (befugnisNoetig ausgeuebt angeboten : Bool) : Tatbestand :=
  if stichtag.lt strafAb then .offen
  else if !befugnisNoetig || !(ausgeuebt || angeboten) then .nichtErfuellt
  else match a with
    | .ausgeschlossen => .erfuellt
    | .nichtAusgeschlossen => .nichtErfuellt
    | .offen => .offen

/-- § 37 Abs 2: Zulässige Geldstrafe für eine Übertretung nach Abs 1 (`none`: vor dem 3. Juli 2021).

@key 10000261/p37@LTI40049900/abs2 -/
def geldstrafeZulaessig (stichtag : Datum) (cent : Nat) : Option Bool :=
  if stichtag.lt strafAb then none else some (decide (cent ≤ hoechststrafeCent))

/-- Das Anbieten wird wie die Ausübung behandelt (ausgewiesen: entfaltet nur die Definition). -/
theorem tirbsfg_anbieten_gleich_ausueben (s : Datum) (a : Befugnis.Ausuebung) (n : Bool) :
    tatbestandA s a n false true = tatbestandA s a n true false := by
  simp [tatbestandA]

example : tatbestandA ⟨2026, 3, 1⟩ .ausgeschlossen true false true = .erfuellt := by decide
example : tatbestandA ⟨2026, 3, 1⟩ .nichtAusgeschlossen true true false = .nichtErfuellt := by decide

/-- Verlangt die Tätigkeit keine Befugnis, ist lit a nicht erfüllt. -/
theorem ohne_befugnispflicht :
    tatbestandA ⟨2026, 3, 1⟩ .ausgeschlossen false true false = .nichtErfuellt := by decide

/-- Die Höchststrafe ist eingeschlossen, ein Cent mehr nicht. -/
theorem tirbsfg_strafe_grenze :
    geldstrafeZulaessig ⟨2026, 1, 1⟩ 300000 = some true ∧ geldstrafeZulaessig ⟨2026, 1, 1⟩ 300001 = some false := by
  decide

/-- Vor dem 3. Juli 2021 gibt das Modell kein Urteil, weder über Tatbestand oder Strafrahmen. -/
theorem straf_fassung_grenze :
    tatbestandA ⟨2021, 7, 2⟩ .ausgeschlossen true true false = .offen
    ∧ tatbestandA ⟨2021, 7, 3⟩ .ausgeschlossen true true false = .erfuellt
    ∧ geldstrafeZulaessig ⟨2021, 7, 2⟩ 100 = none := by
  decide

/-- Ohne Tathandlung kein Tatbestand, auch wenn die Befugnis fehlt oder offen ist. -/
theorem ohne_handlung (s : Datum) (a : Befugnis.Ausuebung) (n : Bool) (h : s.lt strafAb = false) :
    tatbestandA s a n false false = .nichtErfuellt := by
  simp [tatbestandA, h]

/-! ## § 35: Disziplinarstrafen -/

/-- Die drei Disziplinarstrafen des § 35 Abs 6. -/
inductive Disziplinarstrafe where
  | verweis
  | geldstrafe (cent : Nat)
  | ausschluss
  deriving DecidableEq, Repr

/-- § 35 Abs 6 lit b: Höchstbetrag in Cent (1 000 Euro). -/
def disziplinarHoechstCent : Nat := 100000

/-- Erster Tag der modellierten Fassung von § 35. -/
def disziplinarAb : Datum := ⟨2024, 1, 1⟩

/-- § 35 Abs 9: Darf am `handlungstag` noch verhängt oder vollstreckt werden? Nur bis einschließlich dem Tag, an dem drei Jahre
seit der Tat vollendet sind.

@key 10000261/p35@LTI40053630/abs9/satz3 -/
def nichtVerjaehrt (tat handlungstag : Datum) : Bool :=
  handlungstag.le (tat.plusJahre 3)

/-- § 35 Abs 1, 6 und 9: Stehen die geprüften Voraussetzungen dem Verhängen der Strafe nicht entgegen? (Für das Vollstrecken gilt
nur die Frist des Abs 9, `nichtVerjaehrt`.) `mitglied`: Mitglied des Verbands
(Abs 1); `verhandelt`: das Erkenntnis beruht auf einer mündlichen Verhandlung (Abs 9 Satz 2). `verstoss` ist die Feststellung eines Verhaltens nach Abs 1
(Ansehen des Standes oder Pflichten gegenüber dem Verband). `none`: vor der Fassung.

@key 10000261/p35@LTI40053630/abs1
@key 10000261/p35@LTI40053630/abs6/satz1
@key 10000261/p35@LTI40053630/abs6/lita
@key 10000261/p35@LTI40053630/abs6/litb
@key 10000261/p35@LTI40053630/abs6/litc
@key 10000261/p35@LTI40053630/abs9/satz2 -/
def disziplinarZulaessig (tat handlungstag : Datum) (mitglied verstoss verhandelt : Bool) (s : Disziplinarstrafe) :
    Option Bool :=
  if handlungstag.lt disziplinarAb then none
  else
    let hoehe : Bool := match s with
      | .geldstrafe c => decide (c ≤ disziplinarHoechstCent)
      | _ => true
    some (mitglied && verstoss && verhandelt && hoehe && tat.le handlungstag && nichtVerjaehrt tat handlungstag)

/-- § 35 Abs 9: Liegt der Handlungstag nach dem Jahrestag (drei Jahre nach der Tat), ist jede Strafe unzulässig. -/
theorem disziplin_verjaehrt_nach_drei_jahren (tat h : Datum) (m v e : Bool) (s : Disziplinarstrafe)
    (hf : h.lt disziplinarAb = false) (hv : nichtVerjaehrt tat h = false) :
    disziplinarZulaessig tat h m v e s = some false := by
  simp [disziplinarZulaessig, hf, hv]

example : disziplinarZulaessig ⟨2023, 6, 15⟩ ⟨2026, 6, 16⟩ true true true .verweis = some false :=
  disziplin_verjaehrt_nach_drei_jahren _ _ _ _ _ _ (by decide) (by decide)

/-- Am Jahrestag ist der Ausschluss noch zulässig, die Geldstrafe bis einschließlich 1 000 Euro; ohne Mitgliedschaft oder
Verhandlung nicht. -/
theorem disziplin_grenzen :
    disziplinarZulaessig ⟨2023, 6, 15⟩ ⟨2026, 6, 15⟩ true true true .ausschluss = some true
    ∧ disziplinarZulaessig ⟨2025, 6, 15⟩ ⟨2026, 6, 15⟩ true true true (.geldstrafe 100000) = some true
    ∧ disziplinarZulaessig ⟨2025, 6, 15⟩ ⟨2026, 6, 15⟩ true true true (.geldstrafe 100001) = some false
    ∧ disziplinarZulaessig ⟨2025, 6, 15⟩ ⟨2026, 6, 15⟩ true false true .verweis = some false
    ∧ disziplinarZulaessig ⟨2025, 6, 15⟩ ⟨2026, 6, 15⟩ false true true .verweis = some false
    ∧ disziplinarZulaessig ⟨2025, 6, 15⟩ ⟨2026, 6, 15⟩ true true false .verweis = some false
    ∧ disziplinarZulaessig ⟨2023, 6, 15⟩ ⟨2023, 12, 31⟩ true true true .verweis = none := by
  decide

end AustrianLawLean.TirBSFG.Strafen

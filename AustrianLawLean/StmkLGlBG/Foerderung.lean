import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Steiermärkisches Landes-Gleichbehandlungsgesetz 2023: Ausschreibung (§ 7), bevorzugte Aufnahme, Bestellung und Ausbildung (§§ 13, 14), Gleichstellungsprogramm (§ 16)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, in Kraft am 31. 12. 2026 (Gesetzesnummer 20001756). Quellen (RIS, Landesnormen, CC BY 4.0): § 7 (LST40036339, seit
22. 7. 2026), § 13 (LST40036342, seit 22. 7. 2026), § 14 (LST40030727, seit 1. 6. 2023), § 16 (LST40036343, seit 22. 7. 2026).

## Anwendungsbereich

Der 2. und der 4. Teil gelten für Bedienstete und Bewerberinnen und Bewerber zum Land, zu einer Gemeinde oder einem Gemeindeverband
(§ 2 Abs 1). Für Lehrerinnen und Lehrer an öffentlichen Pflichtschulen und an land- und forstwirtschaftlichen Berufs- und Fachschulen
gelten nur die §§ 41, 46 und 49 (§ 2 Abs 3); für sie sagen die Funktionen dieses Moduls nichts. Ob jemand darunter fällt, wird
vorausgesetzt und nicht geprüft.

## Geltungsbeginn

Die Funktionen geben die Fassung seit dem 22. 7. 2026 (LGBl. Nr. 70/2026, § 58a Abs 2) wieder; `feststehendeMaengelAm`, `vorrangAm` und
`gemeindeProgrammFehlt` geben für frühere Tage `none`. Vergleich mit der Fassung vom 21. 7. 2026: § 7 Abs 3 verlangte das ‚monatliche Mindestgehalt‘ statt des Mindestentgelts;
§ 13 Abs 2 nannte Bewerberinnen und Bewerber und hatte statt ‚Entlohnungsgruppe‘ das Wort ‚Dienstzweig‘, § 13 Abs 3 nur
Bewerberinnen; § 16 Abs 3 erhob jedes dritte Jahr für sechs Jahre mit
Anpassung nach drei Jahren; die Gemeinden mussten das Programm nach Abs 4 nicht als Verordnung erlassen. § 7 Abs 4 und § 13 Abs 4
sind inhaltlich gleich. § 14 gilt seit 1. 6. 2023.

## Lesarten und Annahmen

* **Geschlecht bei § 13 Abs 2 und 3.** Die beiden Absätze sprechen von ‚Bewerbern‘, ohne ein Geschlecht zu nennen; das Ziel eines
  ausgewogenen Verhältnisses lässt sich nur durch den Vorzug des schwächer vertretenen Geschlechts erreichen. Für diese Personen rechnet
  `vorrang`; für Angehörige des stärker vertretenen Geschlechts bleibt das Ergebnis offen, weil der Wortlaut sie nicht ausschließt.
* **Arbeitstage bei § 7 Abs 4.** Die Zahl der seit dem Einlangen vergangenen Arbeitstage ist eine Eingabe; welche Tage Arbeitstage sind
  (Samstag, Karfreitag, 24. Dezember), sagt das Gesetz nicht.
* **Gründe nach § 13 Abs 4.** Gründe mit unmittelbar oder mittelbar diskriminierender Wirkung zählen nicht (Satz 3).

## Befunde

* **Die Aus- und Weiterbildung kennt keine Härteklausel.** § 13 Abs 4 nimmt nur die Abs 2 und 3 aus; die bevorzugte Zulassung zur
  Ausbildung nach § 14 steht ohne Ausnahme.
* **Einwände ohne geregelte Folge.** Erhebt die oder der Gleichbehandlungsbeauftragte innerhalb der zehn Arbeitstage Einwände, sagt § 7 Abs 4
  nicht, ob sie dennoch kundgemacht werden darf; `kundmachung` gibt dann ‚nicht geregelt‘ aus. Die Folge einer trotz Einwänden
  verwendeten Formulierung, die § 7 Abs 1 bis 3 widerspricht, steht in § 24 Abs 1 (Wiederholung der Ausschreibung auf Verlangen; die
  Frist dafür ist in `StmkLGlBG/Fristen.lean`).

## Rechtsprechung

Zum Vorgängergesetz (Landes-Gleichbehandlungsgesetz) hat der VwGH (Beschluss 10. 9. 2009, 2009/12/0147) entschieden, dass eine
Verletzung des Gleichbehandlungsgebotes beim beruflichen Aufstieg nur zu Ersatz und Entschädigung führen kann und der oder dem
Übergangenen keine Parteistellung im Ernennungs- oder Betrauungsverfahren gibt. `vorrang` sagt daher, was die Dienstgeberseite zu
beachten hat, nicht, dass die Person einen Anspruch auf die Stelle hat. Zum Gesetz von 2023 ist keine Entscheidung gefunden
(Suche im Abschnitt von `StmkLGlBG/Organe.lean`).

## Nicht modelliert

* § 7 Abs 1 Satz 2 und die Formulierung der Ausschreibung im Einzelnen: eine Wertung je Text, nur als Eingabe.
* § 13 Abs 1 (Hinwirkungspflicht) und § 16 Abs 1 und 2 (Erlassung und Inhalt des Programms): Aufgaben ohne Rechtsfolge im Einzelfall.
-/

-- Modultabelle: § 7, § 13 Abs 2 bis 4, § 14, § 16 Abs 3 und 4 Steiermärkisches Landes-Gleichbehandlungsgesetz 2023 | `kundmachung`, `vorrang`, `ausbildungsVorrang`, `programmStichtag`, `gemeindeProgrammFehlt`

namespace AustrianLawLean.StmkLGlBG.Foerderung

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung

/-- Ab diesem Tag gilt die gerechnete Fassung (LGBl. Nr. 70/2026, § 58a Abs 2). -/
def geltungsbeginn : Datum := ⟨2026, 7, 22⟩

/-! ## Ausschreibung (§ 7) -/

/-- Die Angaben einer Ausschreibung, die § 7 Abs 1 bis 3 verlangt. -/
structure Ausschreibung where
  /-- Führt die Formulierung zu einer Diskriminierung (Abs 1 Satz 1)? -/
  diskriminierend : Wertung
  /-- Enthält sie zusätzliche Anmerkungen, die auf einen Diskriminierungsgrund schließen lassen (Abs 1 Satz 2)? -/
  anmerkungen : Wertung
  /-- Sind die Personenbezeichnungen geschlechtsneutral (Abs 2)? -/
  neutral : Bool
  /-- Ist ein bestimmtes Geschlecht unverzichtbare Voraussetzung der Tätigkeit (Abs 2 Satz 2)? -/
  geschlechtUnverzichtbar : Wertung
  /-- Ist das Mindestentgelt bekannt gegeben (Abs 3)? -/
  mindestentgelt : Bool

/-- Mängel einer Ausschreibung. -/
inductive Mangel where
  /-- § 7 Abs 1 Satz 1: diskriminierende Formulierung. -/
  | diskriminierung
  /-- § 7 Abs 1 Satz 2: Anmerkungen zu einem Diskriminierungsgrund. -/
  | anmerkung
  /-- § 7 Abs 2: nicht geschlechtsneutral. -/
  | nichtNeutral
  /-- § 7 Abs 3: Mindestentgelt fehlt. -/
  | keinMindestentgelt
  deriving DecidableEq, Repr

/-- Der Befund zur Neutralität (§ 7 Abs 2): neutral oder mit unverzichtbarem Geschlecht ist in Ordnung.
@key 20001756/p7@LST40036339/abs2 -/
def neutralitaet (a : Ausschreibung) : Wertung := (Wertung.ofBool a.neutral).oder a.geschlechtUnverzichtbar

/-- Die feststehenden Mängel einer Ausschreibung: was nach den Eingaben sicher fehlt oder zu viel ist.
@key 20001756/p7@LST40036339/abs1
@key 20001756/p7@LST40036339/abs3 -/
def feststehendeMaengel (a : Ausschreibung) : List Mangel :=
  (if a.diskriminierend = .ja then [.diskriminierung] else []) ++
  (if a.anmerkungen = .ja then [.anmerkung] else []) ++
  (if neutralitaet a = .nein then [.nichtNeutral] else []) ++
  (if a.mindestentgelt then [] else [.keinMindestentgelt])

/-- Ein Muster ohne Mangel. -/
def musterSauber : Ausschreibung := ⟨.nein, .nein, true, .nein, true⟩

/-- Ein Muster mit allen vier Mängeln. -/
def musterSchlecht : Ausschreibung := ⟨.ja, .ja, false, .nein, false⟩

example : feststehendeMaengel musterSauber = [] := by decide
example : feststehendeMaengel musterSchlecht = [.diskriminierung, .anmerkung, .nichtNeutral, .keinMindestentgelt] := by decide
example : feststehendeMaengel { musterSauber with neutral := false, geschlechtUnverzichtbar := .ja } = [] := by decide
example : feststehendeMaengel { musterSauber with neutral := false, geschlechtUnverzichtbar := .offen } = [] := by decide
example : feststehendeMaengel { musterSauber with diskriminierend := .offen } = [] := by decide

/-- **Satz:** Ohne Mindestentgelt hat jede Ausschreibung einen feststehenden Mangel, was auch sonst gilt. -/
theorem ohne_mindestentgelt_mangelhaft (a : Ausschreibung) (h : a.mindestentgelt = false) :
    Mangel.keinMindestentgelt ∈ feststehendeMaengel a := by
  simp [feststehendeMaengel, h]

example : Mangel.keinMindestentgelt ∈ feststehendeMaengel { musterSauber with mindestentgelt := false } :=
  ohne_mindestentgelt_mangelhaft _ rfl

/-- `feststehendeMaengel` mit dem Tag der Ausschreibung: vor dem 22. 7. 2026 nicht gerechnet. -/
def feststehendeMaengelAm (stichtag : Datum) (a : Ausschreibung) : Option (List Mangel) :=
  if Datum.lt stichtag geltungsbeginn then none else some (feststehendeMaengel a)

example : feststehendeMaengelAm ⟨2026, 7, 21⟩ musterSauber = none := by decide +kernel
example : feststehendeMaengelAm ⟨2026, 7, 22⟩ musterSauber = some [] := by decide +kernel

/-- Was mit der Kundmachung einer Ausschreibung ist (§ 7 Abs 4). -/
inductive Kundmachung where
  /-- Sie ist noch nicht an die Gleichbehandlungsbeauftragte oder den Gleichbehandlungsbeauftragten übermittelt. -/
  | ersteUebermitteln
  /-- Die zehn Arbeitstage laufen noch. -/
  | abwarten
  /-- Die Frist ist ohne Einwände vergangen: Sie kann kundgemacht werden. -/
  | darfKundgemacht
  /-- Innerhalb der Frist wurden Einwände erhoben: Der Text regelt die Folge nicht. -/
  | nichtGeregelt
  /-- Die Eingaben widersprechen sich: Der Einwand liegt nach den vergangenen Arbeitstagen. -/
  | unmoeglicheEingabe
  deriving DecidableEq, Repr

/-- § 7 Abs 4: Die Ausschreibung ist vor der Kundmachung zu übermitteln. `vergangen` sind die vollendeten Arbeitstage seit dem Einlangen,
`einwandAm` der Arbeitstag, an dem Einwände erhoben wurden (`none`: keine). Einwände nach dem zehnten Arbeitstag zählen nicht.
@key 20001756/p7@LST40036339/abs4 -/
def kundmachung (uebermittelt : Bool) (vergangen : Nat) (einwandAm : Option Nat) : Kundmachung :=
  if !uebermittelt then .ersteUebermitteln
  else match einwandAm with
    | some n => if vergangen < n then .unmoeglicheEingabe else if n ≤ 10 then .nichtGeregelt else .darfKundgemacht
    | none => if 10 ≤ vergangen then .darfKundgemacht else .abwarten

example : kundmachung false 30 none = .ersteUebermitteln := by decide
example : kundmachung true 9 none = .abwarten := by decide
example : kundmachung true 10 none = .darfKundgemacht := by decide
example : kundmachung true 12 (some 10) = .nichtGeregelt := by decide
example : kundmachung true 12 (some 11) = .darfKundgemacht := by decide
example : kundmachung true 3 (some 11) = .unmoeglicheEingabe := by decide

/-- **Satz:** Vor der Übermittlung darf keine Ausschreibung kundgemacht werden, gleich wie viel Zeit vergangen ist. -/
theorem ohne_uebermittlung_nie (n : Nat) (e : Option Nat) : kundmachung false n e ≠ .darfKundgemacht := by
  simp [kundmachung]

example : kundmachung false 100 none ≠ .darfKundgemacht := ohne_uebermittlung_nie 100 none

/-! ## Bevorzugte Aufnahme und Bestellung (§ 13 Abs 2 bis 4) -/

/-- Der Sachverhalt einer Auswahl zwischen einer Person und der oder dem bestgeeigneten Mitbewerber. -/
structure Auswahl where
  /-- Ist in der Funktions- oder Entlohnungsgruppe ein ausgewogenes Verhältnis erreicht? -/
  ausgewogen : Wertung
  /-- Gehört die Person dem schwächer vertretenen Geschlecht an? -/
  schwaecherVertreten : Bool
  /-- Ist sie nicht geringer geeignet als die bestgeeignete Mitbewerberin oder der bestgeeignete Mitbewerber? -/
  nichtGeringerGeeignet : Wertung
  /-- Liegen in der Person der Mitbewerberin oder des Mitbewerbers so schwerwiegende Gründe vor, dass die Nichtberücksichtigung eine
  unzumutbare Härte wäre (Abs 4 Satz 1)? -/
  haerte : Wertung
  /-- Haben diese Gründe eine unmittelbar oder mittelbar diskriminierende Wirkung (Abs 4 Satz 3)? -/
  haerteDiskriminierend : Wertung

/-- Eine Härte, die zählt: schwerwiegende Gründe ohne diskriminierende Wirkung. -/
def haerteZaehlt (a : Auswahl) : Wertung := a.haerte.und a.haerteDiskriminierend.nicht

/-- § 13 Abs 2 und 3 mit der Härteklausel des Abs 4: Ist die Person bevorzugt aufzunehmen oder zu bestellen? Für Angehörige des
stärker vertretenen Geschlechts bleibt die Antwort offen (Lesart im Kopf), soweit nicht schon eine andere Voraussetzung fehlt
(dann nein).
@key 20001756/p13@LST40036342/abs2
@key 20001756/p13@LST40036342/abs3
@key 20001756/p13@LST40036342/abs4/satz1
@key 20001756/p13@LST40036342/abs4/satz3 -/
def vorrang (a : Auswahl) : Wertung :=
  let kern := (a.ausgewogen.nicht).und (a.nichtGeringerGeeignet.und (haerteZaehlt a).nicht)
  if a.schwaecherVertreten then kern else kern.und .offen

/-- `vorrang` mit dem Tag der Auswahlentscheidung: vor dem 22. 7. 2026 nicht gerechnet. -/
def vorrangAm (stichtag : Datum) (a : Auswahl) : Option Wertung :=
  if Datum.lt stichtag geltungsbeginn then none else some (vorrang a)

/-- § 13 Abs 4 Satz 2: Wird die Härte herangezogen, ist die Begründung schriftlich festzuhalten.
@key 20001756/p13@LST40036342/abs4/satz2 -/
def schriftlicheBegruendungFehlt (a : Auswahl) (schriftlich : Bool) : Bool :=
  decide (haerteZaehlt a = .ja) && !schriftlich

/-- Ein Muster, in dem alles für den Vorzug spricht. -/
def musterAuswahl : Auswahl := ⟨.nein, true, .ja, .nein, .nein⟩

example : vorrang musterAuswahl = .ja := by decide
example : vorrangAm ⟨2026, 7, 21⟩ musterAuswahl = none ∧ vorrangAm ⟨2026, 7, 22⟩ musterAuswahl = some .ja := by decide +kernel
example : vorrang { musterAuswahl with ausgewogen := .ja } = .nein := by decide
example : vorrang { musterAuswahl with nichtGeringerGeeignet := .nein } = .nein := by decide
example : vorrang { musterAuswahl with haerte := .ja } = .nein := by decide
example : vorrang { musterAuswahl with haerte := .ja, haerteDiskriminierend := .ja } = .ja := by decide
example : vorrang { musterAuswahl with haerte := .ja, haerteDiskriminierend := .offen } = .offen := by decide
example : vorrang { musterAuswahl with schwaecherVertreten := false } = .offen := by decide
example : vorrang { musterAuswahl with schwaecherVertreten := false, ausgewogen := .ja } = .nein := by decide
example : schriftlicheBegruendungFehlt { musterAuswahl with haerte := .ja } false = true := by decide
example : schriftlicheBegruendungFehlt { musterAuswahl with haerte := .ja } true = false := by decide
example : schriftlicheBegruendungFehlt musterAuswahl false = false := by decide

/-- **Satz (ausgewogenes Verhältnis):** Ist das Verhältnis ausgewogen, gibt es keinen Vorzug, wie gut die Person auch geeignet ist. -/
theorem kein_vorrang_bei_ausgewogen (a : Auswahl) (h : a.ausgewogen = .ja) : vorrang a = .nein := by
  cases a with
  | mk g s e hr hd =>
    subst h
    cases s <;> cases e <;> cases hr <;> cases hd <;> rfl

example : vorrang ⟨.ja, true, .ja, .nein, .nein⟩ = .nein := kein_vorrang_bei_ausgewogen _ rfl

/-- **Satz (geringere Eignung):** Wer geringer geeignet ist, wird nicht bevorzugt, auch bei deutlicher Unterrepräsentation. -/
theorem kein_vorrang_bei_geringerer_eignung (a : Auswahl) (h : a.nichtGeringerGeeignet = .nein) : vorrang a = .nein := by
  cases a with
  | mk g s e hr hd =>
    subst h
    cases g <;> cases s <;> cases hr <;> cases hd <;> rfl

example : vorrang ⟨.nein, true, .nein, .nein, .nein⟩ = .nein := kein_vorrang_bei_geringerer_eignung _ rfl

/-! ## Aus- und Weiterbildung (§ 14) -/

/-- § 14: Bei Unterrepräsentation sind Bedienstete des unterrepräsentierten Geschlechts zu qualifizierenden Aus- und
Weiterbildungsmaßnahmen bevorzugt zuzulassen, bis das Verhältnis ausgewogen ist. `qualifiziert`: Die Maßnahme qualifiziert zur
Übernahme höherwertiger Verwendungen oder Funktionen. Eine Härteklausel nennt der Text nicht.
@key 20001756/p14@LST40030727/t1 -/
def ausbildungsVorrang (unterrepraesentiert : Wertung) (eigenesGeschlechtUnterrepraesentiert : Bool) (qualifiziert : Wertung) : Wertung :=
  unterrepraesentiert.und ((Wertung.ofBool eigenesGeschlechtUnterrepraesentiert).und qualifiziert)

example : ausbildungsVorrang .ja true .ja = .ja := by decide
example : ausbildungsVorrang .nein true .ja = .nein := by decide
example : ausbildungsVorrang .ja false .ja = .nein := by decide
example : ausbildungsVorrang .ja true .nein = .nein := by decide
example : ausbildungsVorrang .offen true .ja = .offen := by decide

/-! ## Gleichstellungsprogramm (§ 16 Abs 3 und 4) -/

/-- Die Zahlen des § 16 Abs 3: Erhebung zum 31. Dezember jedes vierten Jahres, Laufzeit acht Jahre, Anpassung nach je vier Jahren. -/
def laufzeitJahre : Nat := 8

/-- Abstand der Anpassungen in Jahren (§ 16 Abs 3 letzter Satz). -/
def anpassungNachJahren : Nat := 4

/-- Ist `jahr` ein Jahr, in dem zum 31. Dezember die Anteile zu erheben sind, wenn `erstesJahr` eine solche Erhebung war? Vor
`erstesJahr` und für Reihen, die vor 2026 beginnen (damals galt der Dreijahresrhythmus), sagt die Funktion nichts.
@key 20001756/p16@LST40036343/abs3 -/
def programmStichtag (erstesJahr jahr : Nat) : Option Bool :=
  if erstesJahr < 2026 || jahr < erstesJahr then none else some ((jahr - erstesJahr) % anpassungNachJahren == 0)

example : programmStichtag 2026 2030 = some true := by decide
example : programmStichtag 2026 2029 = some false := by decide
example : programmStichtag 2026 2025 = none := by decide
example : programmStichtag 2023 2027 = none := by decide

/-- § 16 Abs 4: Gemeinden und Gemeindeverbände haben ein Programm durch Verordnung zu erlassen, soweit es geboten ist. `ja`: Es
fehlt. Vor dem 22. 7. 2026 (keine Verordnungsform) nicht gerechnet.
@key 20001756/p16@LST40036343/abs4 -/
def gemeindeProgrammFehlt (stichtag : Datum) (geboten : Wertung) (alsVerordnungErlassen : Bool) : Option Wertung :=
  if Datum.lt stichtag geltungsbeginn then none else some (geboten.und (Wertung.ofBool (!alsVerordnungErlassen)))

example : gemeindeProgrammFehlt ⟨2027, 1, 1⟩ .ja false = some .ja ∧ gemeindeProgrammFehlt ⟨2027, 1, 1⟩ .ja true = some .nein ∧
    gemeindeProgrammFehlt ⟨2027, 1, 1⟩ .nein false = some .nein ∧ gemeindeProgrammFehlt ⟨2027, 1, 1⟩ .offen false = some .offen ∧
    gemeindeProgrammFehlt ⟨2026, 7, 21⟩ .ja false = none := by decide +kernel

/-!
@nicht-modelliert 20001756/p13/abs4/satz4: Fundstellenvermerk.
@nicht-modelliert 20001756/p13@LST40036342/abs1: Hinwirkungspflicht von Land und Gemeinden, ohne Rechtsfolge im Einzelfall.
@nicht-modelliert 20001756/p16@LST40036343/abs1: Pflicht der Landesregierung, das Programm zu erlassen; ohne Frist.
@nicht-modelliert 20001756/p16@LST40036343/abs2: Inhalt des Programms.
-/

end AustrianLawLean.StmkLGlBG.Foerderung

import AustrianLawLean.WG.Wehrpflicht

/-!
# Stellung: Stellungspflicht und Beschluss der Stellungskommission (§§ 17, 18 WG 2001)

Fassung: RIS, geltende Fassung am 5. Dezember 2026, CC BY 4.0. WG 2001 § 17 (`NOR40155277`),
§ 18 (`NOR40155278`).

Zitate:
* **§ 17 Abs 2 WG 2001:** „Die Stellungskommissionen haben die Eignung der Personen nach Abs. 1 zum
  Wehrdienst auf Grund der ärztlichen und psychologischen Untersuchungen mit einem der folgenden
  Beschlüsse festzustellen: „Tauglich“ oder „Vorübergehend untauglich“ oder „Untauglich“. Zu den
  Beschlüssen der Stellungskommission bedarf es der Anwesenheit aller Mitglieder und der Mehrheit der
  Stimmen. Ein auf „Tauglich“ lautender Beschluss bedarf jedenfalls der Zustimmung des Arztes.“
* **§ 18 Abs 1 WG 2001:** „Wehrpflichtige sind, sofern nicht ausdrücklich anderes bestimmt ist,
  verpflichtet, sich der Stellung bei der Stellungskommission zu unterziehen. […] Die Gesamtdauer der
  Stellung darf einschließlich der zur An- und Rückreise notwendigen Zeit vier Tage nicht
  überschreiten.“
* **§ 18 Abs 1b WG 2001:** „Bei Personen, die 1. eine dauernde schwere körperliche oder geistige
  Behinderung aufweisen oder 2. einer militärmedizinischen Untersuchung außerhalb des Stellungsverfahrens
  unterzogen wurden, kann auf Grund eines amtsärztlichen Zeugnisses über ihren Gesundheitszustand vom
  persönlichen Erscheinen vor der Stellungskommission Abstand genommen werden.“
* **§ 18 Abs 3 WG 2001:** „Von der Stellungspflicht sind, sofern sie einer gesetzlich anerkannten
  Kirche oder Religionsgesellschaft angehören, befreit 1. ausgeweihte Priester, 2. Personen, die auf
  Grund absolvierter theologischer Studien im Seelsorgedienst oder in einem geistlichen Lehramt tätig
  sind, 3. Ordenspersonen, die die ewigen Gelübde abgelegt haben, und 4. Studierende der Theologie, die
  sich auf ein geistliches Amt vorbereiten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "WehrG 2001 §17"` und `"WehrG 2001 §17 Abs2"` beim VwGH (35 Treffer).
* **VwGH Ro 2014/11/0021** (Rechtssatz, `ECLI:AT:VWGH:2014:RO2014110021.J01`; Stammrechtssatz GRS wie
  2007/11/0061): „Ein Stellungspflichtiger, der auf Grund seines körperlichen und geistigen Zustandes
  keine militärische Ausbildung erfahren und demnach keinen militärischen Dienst verrichten kann, ist
  nicht zum Wehrdienst geeignet. […]“ Das Modell übernimmt die Eignung als gegebenen Beschluss; die
  medizinische Beurteilung selbst ist nicht modelliert.
* **VwGH 2009/11/0112** (Rechtssatz, Normen WehrG 2001 §17 Abs2, §18 Abs1): Entscheidungen zum
  Beschluss der Stellungskommission; der Wortlaut wird hier nicht zitiert.

## Befunde

* **Ein Beschluss „Tauglich“ geht nie gegen den Arzt (`tauglich_braucht_arzt`).** Stimmen Offizier
  und Psychologe für „Tauglich“, der Arzt aber nicht, ergibt sich nach dem Gesetzestext kein gültiger
  Beschluss „Tauglich“; das Modell gibt dann `none` zurück (`offizier_psychologe_ohne_arzt`), nicht
  „tauglich“ und nicht „untauglich“. Was die Kommission dann beschließt, sagt § 17 nicht.
* **Ohne alle drei Mitglieder gibt es keinen Beschluss (`abwesenheit_kein_beschluss`).**
* **Wer nicht wehrpflichtig ist, muss nicht zur Stellung (`stellungspflichtig_nur_wehrpflichtige`),
  und ein Priester einer anerkannten Kirche ist befreit (`geistlicher_befreit`).**

**Annahmen:** (1) „Mehrheit der Stimmen“ heißt: mindestens zwei der drei Mitglieder stimmen für
denselben Beschluss; bei drei verschiedenen Stimmen gibt es keine Mehrheit. (2) Ob eine Kirche
„gesetzlich anerkannt“ ist, bringt der Aufrufer mit.

## Nicht modelliert

* Zusammensetzung und Bestellung der Kommission (§ 15 Abs 2, 3), Wünsche zur Zuteilung und Erhebungen
  (§ 17 Abs 1), fachärztliche Untersuchung (§ 17 Abs 2 Satz 4).
* Die Aufforderung zur Stellung (Frist, Ort), die Inhalte der Stellungspflicht nach Abs 1a, die Duldung
  der Blutabnahme (Abs 2, Verfassungsbestimmung) und der Ablauf nach § 18a, § 18b.
* Die Rechtsfolgen der Stellung auf die Zivildiensterklärung stehen in `ZDG.Zivildiensterklaerung`.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.WG.Stellung

/-- Die drei möglichen Beschlüsse der Stellungskommission (§ 17 Abs 2 Satz 1). -/
inductive Eignung where
  /-- „Tauglich“. -/
  | tauglich
  /-- „Vorübergehend untauglich“. -/
  | vorUebergehendUntauglich
  /-- „Untauglich“. -/
  | untauglich
  deriving DecidableEq, Repr

/-- § 17 Abs 2 Satz 2: Mehrheit der Stimmen, hier: mindestens zwei von drei Mitgliedern stimmen gleich;
    sonst keine Mehrheit. -/
def mehrheit (a b c : Eignung) : Option Eignung :=
  if a = b then some a else if a = c then some a else if b = c then some b else none

/-- § 17 Abs 2: Beschluss der Stellungskommission aus den Stimmen von Vorsitzendem (Offizier), Arzt
    und Psychologen. Es braucht die Anwesenheit aller Mitglieder (Satz 2) und eine Mehrheit; ein
    Beschluss „Tauglich“ braucht jedenfalls die Zustimmung des Arztes (Satz 3). Gibt es keinen
    gültigen Beschluss, ist das Ergebnis `none`. -/
def beschluss (alleAnwesend : Bool) (offizier arzt psychologe : Eignung) : Option Eignung :=
  if alleAnwesend then
    match mehrheit offizier arzt psychologe with
    | some .tauglich => if arzt = .tauglich then some .tauglich else none
    | r => r
  else none

/-- § 18 Abs 3: die Gruppen, die einer anerkannten Kirche oder Religionsgesellschaft angehören und von
    der Stellungspflicht befreit sind. -/
inductive Geistlicher where
  /-- Z 1: ausgeweihte Priester. -/
  | priester
  /-- Z 2: im Seelsorgedienst oder geistlichen Lehramt tätige Personen mit theologischem Studium. -/
  | seelsorger
  /-- Z 3: Ordenspersonen mit ewigen Gelübden. -/
  | ordensperson
  /-- Z 4: Studierende der Theologie, die sich auf ein geistliches Amt vorbereiten. -/
  | theologiestudent
  deriving DecidableEq, Repr

/-- § 18 Abs 1 und 3: Stellungspflichtig ist, wer wehrpflichtig ist (Parameter, siehe
    `Wehrpflicht.wehrpflichtig`) und nicht als Angehöriger einer gesetzlich anerkannten Kirche in einer
    der Gruppen des Abs 3 befreit ist. -/
def stellungspflichtig (wehrpflichtig kircheAnerkannt : Bool) (gruppe : Option Geistlicher) : Bool :=
  wehrpflichtig && !(kircheAnerkannt && gruppe.isSome)

/-- § 18 Abs 1 Satz 3: Die Gesamtdauer der Stellung (mit An- und Rückreise) beträgt höchstens vier
    Tage. -/
def dauerZulaessig (tage : Nat) : Bool := tage ≤ 4

/-- § 18 Abs 1b: Von der persönlichen Anwesenheit vor der Kommission kann (Ermessen) Abstand genommen
    werden, wenn ein amtsärztliches Zeugnis vorliegt und entweder eine dauernde schwere Behinderung
    besteht oder eine militärmedizinische Untersuchung außerhalb des Stellungsverfahrens erfolgte.
    Das Ergebnis sagt nur, ob die Behörde Abstand nehmen darf. -/
def abstandMoeglich (amtsaerztlichesZeugnis dauerndeSchwereBehinderung militaermedizinischUntersucht : Bool) :
    Bool :=
  amtsaerztlichesZeugnis && (dauerndeSchwereBehinderung || militaermedizinischUntersucht)

/-- Beispiele: Einstimmig tauglich; Offizier und Psychologe tauglich, aber der Arzt nicht (kein gültiger
    Beschluss); Arzt und Psychologe vorübergehend untauglich; alle drei verschieden; ein Mitglied
    fehlt. -/
example :
    beschluss true .tauglich .tauglich .tauglich = some .tauglich ∧
    beschluss true .tauglich .untauglich .tauglich = none ∧
    beschluss true .tauglich .vorUebergehendUntauglich .vorUebergehendUntauglich
      = some .vorUebergehendUntauglich ∧
    beschluss true .untauglich .vorUebergehendUntauglich .tauglich = none ∧
    beschluss true .tauglich .untauglich .untauglich = some .untauglich ∧
    beschluss false .tauglich .tauglich .tauglich = none := by
  decide

/-- Befund: Ein Beschluss „Tauglich“ bedarf der Zustimmung des Arztes. -/
theorem tauglich_braucht_arzt (b : Bool) (o a p : Eignung)
    (h : beschluss b o a p = some .tauglich) : a = .tauglich := by
  cases b <;> cases o <;> cases a <;> cases p <;> simp_all [beschluss, mehrheit]

/-- Befund: Ohne Anwesenheit aller Mitglieder gibt es keinen Beschluss. -/
theorem abwesenheit_kein_beschluss (o a p : Eignung) : beschluss false o a p = none := by
  simp [beschluss]

/-- Befund: Offizier und Psychologe für „Tauglich“, der Arzt für „Untauglich“: kein gültiger Beschluss. -/
theorem offizier_psychologe_ohne_arzt :
    beschluss true .tauglich .untauglich .tauglich = none ∧
    beschluss true .tauglich .vorUebergehendUntauglich .tauglich = none := by
  decide

/-- Befund: Stimmen alle drei gleich, ist das der Beschluss (die Anwesenheit aller vorausgesetzt). -/
theorem einstimmig_beschluss (e : Eignung) : beschluss true e e e = some e := by
  cases e <;> simp [beschluss, mehrheit]

/-- Befund: Wer nicht wehrpflichtig ist, ist nicht stellungspflichtig. -/
theorem stellungspflichtig_nur_wehrpflichtige (k : Bool) (g : Option Geistlicher) :
    stellungspflichtig false k g = false := by
  simp [stellungspflichtig]

/-- Befund: Ein Wehrpflichtiger in einer Gruppe des § 18 Abs 3, der einer anerkannten Kirche angehört,
    ist von der Stellungspflicht befreit; gehört er keiner anerkannten Kirche an, nicht. -/
theorem geistlicher_befreit (g : Geistlicher) :
    stellungspflichtig true true (some g) = false ∧ stellungspflichtig true false (some g) = true := by
  simp [stellungspflichtig]

/-- Beispiele: Stellungspflichtig ist ein Wehrpflichtiger ohne Befreiung; vier Tage sind zulässig, fünf
    nicht; Abstand vom Erscheinen nur mit Zeugnis und einem der beiden Gründe. -/
example :
    stellungspflichtig true true none = true ∧
    dauerZulaessig 4 = true ∧ dauerZulaessig 5 = false ∧
    abstandMoeglich true true false = true ∧ abstandMoeglich true false false = false ∧
    abstandMoeglich false true true = false := by
  decide

end AustrianLawLean.WG.Stellung

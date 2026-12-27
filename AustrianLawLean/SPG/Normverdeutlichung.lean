/-!
# Meldeverpflichtung zur Normverdeutlichung (§ 38b SPG)

Fassung: RIS, geltende Fassung am 4. Dezember 2026, CC BY 4.0. Sicherheitspolizeigesetz (Gesetzesnummer `10005792`), § 38b (`NOR40185376`).

Zitate:
* **§ 38b Abs 1 Satz 1 SPG:** „Die Sicherheitsbehörden sind ermächtigt, einem Menschen, der einen
  gefährlichen Angriff gegen die sexuelle Integrität und Selbstbestimmung oder einen gefährlichen
  Angriff unter Anwendung von Gewalt begangen hat, und von dem aufgrund bestimmter Tatsachen
  anzunehmen ist, er werde künftig gefährliche Angriffe begehen, mit Bescheid aufzuerlegen, zu einem
  bestimmten Zeitpunkt bei einer Dienststelle persönlich zu erscheinen, um ihn nachweislich über
  rechtskonformes Verhalten zu belehren.“
* **§ 38b Abs 2 SPG:** „Der Bescheid ist zu eigenen Handen zuzustellen. Soweit erforderlich, kann die
  Zustellung auch durch Organe des öffentlichen Sicherheitsdienstes erfolgen. Wer nicht durch
  Krankheit oder sonstige begründete Hindernisse vom Erscheinen abgehalten ist, hat der aufgetragenen
  Verpflichtung Folge zu leisten und kann zur Erfüllung der Meldeverpflichtung vorgeführt werden, wenn
  dies im Bescheid angedroht ist.“
* **§ 38b Abs 3 SPG:** „Eines Bescheides bedarf es dann nicht, wenn der Betroffene auch aus dem für
  die Meldeverpflichtung maßgeblichen Grund angehalten wird oder zur Vernehmung nach der StPO bereits
  in der Dienststelle anwesend ist.“
* **§ 38b Abs 4 Satz 1 SPG:** „Wenn der Betroffene die Belehrung stört, behindert oder sonst unmöglich
  macht oder nach durchgeführter Belehrung erneut einen gefährlichen Angriff begeht, kann ihm mit
  Bescheid auferlegt werden, sich mehrmals innerhalb eines Zeitraums von längstens sechs Monaten bei
  einer Dienststelle zur Durchführung der Belehrung nach Abs. 1 zu melden; eine wiederholte Anordnung
  ist zulässig.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Keine. Gesucht in der Judikatur des VwGH (4. Dezember 2026) und des VfGH (27. Dezember 2026) nach § 38b SPG;
das Modell setzt nur den Wortlaut um.

## Befunde

* **Ohne Prognose nie (`ohne_prognose_nie`):** Die Auflage nach Abs 1 setzt neben dem begangenen
  Angriff die Annahme künftiger gefährlicher Angriffe voraus.
* **Wiederholung nur nach Störung oder neuem Angriff (`wiederholung_nur_nach_stoerung`).**
* **Vorführung nur, wenn angedroht und kein Hindernis (`vorfuehrung_nur_wenn_angedroht`).**
* **Bescheid nicht nötig, wenn ohnehin angehalten oder vernommen (`bescheid_entfaellt_bei_anhaltung`).**
* **Verweis ins Leere:** § 38b Abs 4 Satz 2 sagt „§ 49e Abs. 2 gilt“. § 49e SPG ist seit 1. Dezember 2021 aufgehoben. Die
  letzte Fassung (`NOR40185378`) verlangte in Abs 2, bei Zeitpunkt und Dienststelle „die persönlichen Lebensumstände und
  Bedürfnisse des Betroffenen zu berücksichtigen“. Ob das weiter gilt, sagt das Gesetz nicht. Außer Kraft gesetzt hat § 49e BGBl. I Nr. 148/2021
  (§ 94 Abs 52 SPG).

## Nicht modelliert

* @nicht-modelliert p38b/abs1/satz2, p38b/abs2/satz1, p38b/abs2/satz2: Inhalt der Belehrung und Zustellung.
* @nicht-modelliert p38b/abs4/satz2: Verweis auf den aufgehobenen § 49e Abs 2 (siehe Befunde).
* „Gefährlicher Angriff“, „bestimmte Tatsachen“ und die Prognose sind Parameter. Der Inhalt der
  Belehrung (Abs 1 Satz 2, Rahmenbedingungen nach § 31 NAG), die Zustellung zu eigenen Handen,
  Rechtsschutz, die Verweisung auf § 49e Abs 2 (Abs 4 Satz 2) und die Verwaltungsübertretung bei
  Nichtbefolgung.
* Die Zahl der Meldungen innerhalb der sechs Monate („mehrmals“) legt der Wortlaut nicht fest.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 38b SPG | `ohne_prognose_nie`, `wiederholung_nur_nach_stoerung`, `vorfuehrung_nur_wenn_angedroht`, `bescheid_entfaellt_bei_anhaltung`

namespace AustrianLawLean.SPG.Normverdeutlichung

/-- Die Lage des Betroffenen für § 38b Abs 1 SPG. Unbestimmte Begriffe sind Parameter. -/
structure Lage where
  /-- Er hat einen gefährlichen Angriff gegen die sexuelle Integrität und Selbstbestimmung oder einen
      gefährlichen Angriff unter Anwendung von Gewalt begangen. -/
  angriffBegangen : Bool
  /-- Aufgrund bestimmter Tatsachen ist anzunehmen, dass er künftig gefährliche Angriffe begehen
      wird. -/
  prognose : Bool
  deriving DecidableEq, Repr

/-- § 38b Abs 1 Satz 1 SPG: Die Sicherheitsbehörde darf die Meldeverpflichtung mit Bescheid
    auferlegen.
    * @key p38b/abs1/satz1 -/
def darfAuferlegen (l : Lage) : Bool := l.angriffBegangen && l.prognose

/-- § 38b Abs 3 SPG: Ein Bescheid ist nötig, außer der Betroffene wird aus dem maßgeblichen Grund
    angehalten oder ist zur Vernehmung nach der StPO bereits in der Dienststelle.
    * @key p38b/abs3 -/
def bescheidNoetig (angehalten schonVernommen : Bool) : Bool := !(angehalten || schonVernommen)

/-- § 38b Abs 2 Satz 3 SPG: Vorführung zur Erfüllung der Meldeverpflichtung: nur, wenn sie im
    Bescheid angedroht ist und der Betroffene nicht durch Krankheit oder sonstige begründete
    Hindernisse abgehalten ist.
    * @key p38b/abs2/satz3 -/
def vorfuehrbar (angedroht hindernis : Bool) : Bool := angedroht && !hindernis

/-- § 38b Abs 4 Satz 1 SPG: Mehrere Meldungen innerhalb von längstens sechs Monaten können auferlegt
    werden, wenn der Betroffene die Belehrung stört, behindert oder unmöglich macht oder nach
    durchgeführter Belehrung erneut einen gefährlichen Angriff begeht.
    * @key p38b/abs4/satz1 -/
def wiederholteMeldung (stoert neuerAngriff : Bool) (zeitraumMonate : Nat) : Bool :=
  (stoert || neuerAngriff) && decide (zeitraumMonate ≤ 6)

/-- Beispiele: jeder Ausgang kommt vor. -/
example :
    darfAuferlegen ⟨true, true⟩ = true ∧ darfAuferlegen ⟨true, false⟩ = false ∧
    darfAuferlegen ⟨false, true⟩ = false ∧
    bescheidNoetig false false = true ∧ bescheidNoetig true false = false ∧
    bescheidNoetig false true = false ∧
    vorfuehrbar true false = true ∧ vorfuehrbar true true = false ∧ vorfuehrbar false false = false ∧
    wiederholteMeldung true false 6 = true ∧ wiederholteMeldung false true 3 = true ∧
    wiederholteMeldung false false 3 = false ∧ wiederholteMeldung true false 7 = false := by
  decide

/-- Befund: Ohne Prognose kann die Meldeverpflichtung nicht auferlegt werden. -/
theorem ohne_prognose_nie (a : Bool) : darfAuferlegen ⟨a, false⟩ = false := by
  simp [darfAuferlegen]

/-- Befund: Eine wiederholte Meldeverpflichtung setzt eine Störung oder einen neuen Angriff voraus. -/
theorem wiederholung_nur_nach_stoerung (s n : Bool) (m : Nat) (h : wiederholteMeldung s n m = true) :
    s = true ∨ n = true := by
  cases s <;> cases n <;> simp_all [wiederholteMeldung]

/-- Befund: Vorführung nur bei Androhung im Bescheid und ohne begründetes Hindernis (beide Teile). -/
theorem vorfuehrung_nur_wenn_angedroht (a h : Bool) (hv : vorfuehrbar a h = true) :
    a = true ∧ h = false := by
  cases a <;> cases h <;> simp_all [vorfuehrbar]

/-- Befund: Wird der Betroffene ohnehin angehalten oder ist er schon zur Vernehmung in der
    Dienststelle, braucht es keinen Bescheid (beide Teile). -/
theorem bescheid_entfaellt_bei_anhaltung (a v : Bool) :
    bescheidNoetig true v = false ∧ bescheidNoetig a true = false := by
  simp [bescheidNoetig]

end AustrianLawLean.SPG.Normverdeutlichung

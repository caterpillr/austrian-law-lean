import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Auskunft, Abgabenbefreiung und Beurkundung (§§ 39, 41, 44 B-KJHG 2013)

Fassung: RIS, geltende Fassung vom 13. Dezember 2026, CC BY 4.0. Bundes-Kinder- und Jugendhilfegesetz 2013 (B-KJHG 2013),
BGBl. I Nr. 69/2013, Gesetzesnummer `20008375`, 2. Teil (unmittelbar anzuwendendes Bundesrecht): § 39 (`NOR40149674`, Fassung ab
1. 5. 2013), § 41 (`NOR40149676`, ab 1. 5. 2013), § 44 (`NOR40149679`, ab 1. 5. 2013).

Zitate:
* **§ 39 B-KJHG 2013:** „Wirkt eine gegenüber Kindern, Jugendlichen und jungen Erwachsenen unterhaltspflichtige Person an der
  Ermittlung ihrer Einkommens- und Vermögensverhältnisse nicht ausreichend mit, so haben die Träger der Sozialversicherung, das
  Arbeitsmarktservice sowie die Arbeitgeber und Arbeitgeberinnen auf Ersuchen des Kinder- und Jugendhilfeträgers im Einzelfall
  über das Versicherungs- und Beschäftigungsverhältnis sowie Geldleistungen aufgrund von Arbeitslosigkeit Auskunft zu geben.“
* **§ 41 B-KJHG 2013:** „Eingaben an den Kinder- und Jugendhilfeträger, Beurkundungen und Ausfertigungen, die vom Kinder- und
  Jugendhilfeträger errichtet und beurkundet werden, sowie Vereinbarungen gemäß § 42 sind von Stempel- und Rechtsgebühren sowie
  sonstigen Verwaltungsabgaben des Bundes befreit.“
* **§ 44 Abs 1 B-KJHG 2013:** „Erklärungen über die Anerkennung der Vaterschaft sowie damit im Zusammenhang stehende Erklärungen
  hat jeder Kinder- und Jugendhilfeträger zu beurkunden und zu beglaubigen.“
* **§ 44 Abs 2 B-KJHG 2013:** „Der Kinder- und Jugendhilfeträger hat Ausfertigungen der von ihm beurkundeten Erklärungen über die
  Anerkennung der Vaterschaft sowie damit im Zusammenhang stehende Erklärungen und der ihm dafür übergebenen beglaubigten
  Erklärungen der zuständigen Personenstandsbehörde zu übermitteln.“
* **§ 44 Abs 3 B-KJHG 2013:** „Erklärungen über die Zustimmung zur Adoption von Kindern und Jugendlichen und damit im
  Zusammenhang stehende Erklärungen hat jeder Kinder- und Jugendhilfeträger zu beurkunden und zu beglaubigen. Hat ein Kinder- und
  Jugendhilfeträger eine solche Zustimmung beurkundet, so hat er auch ihren Widerruf zu beurkunden. Auf Ersuchen des zuständigen
  Kinder- und Jugendhilfeträgers oder des Gerichts ist diesen eine beglaubigte Abschrift der Erklärung zu übermitteln.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "B-KJHG 2013 §39"` bei `Justiz` (13. 12. 2026, 0 Treffer) sowie `§41` und `§44` bei `Justiz` und
`Vwgh` (22. 12. 2026, Rechtssätze je 0 Treffer). Eine Wortsuche in den Entscheidungstexten liefert zu §§ 41 und 44 Treffer, die nicht
gelesen sind (sie trifft auch Paragraphen anderer Gesetze); daher gibt es keinen Rechtsprechungssatz, und ‚keine Rechtsprechung‘ wird
nicht behauptet. Die Sätze dieser Datei sind Gesetzessätze und Lesarten.

## Modell

* **§ 39 (Auskunft):** `auskunft` unterscheidet, wer fragt und wer antworten muss, welcher Gegenstand und ob die unterhaltspflichtige
  Person „nicht ausreichend“ mitwirkt (Wertung). Der Wortlaut nennt drei Gegenstände (Versicherungsverhältnis,
  Beschäftigungsverhältnis, Geldleistungen aufgrund von Arbeitslosigkeit). Die Höhe des Einkommens nennt er nicht (Vermögen ist im Modell ein „sonstiger“ Gegenstand);
  ob das „Beschäftigungsverhältnis“ das Entgelt umfasst, sagt § 39 nicht, und der Zweck (Ermittlung der Einkommens- und
  Vermögensverhältnisse) spricht nicht eindeutig dagegen. Das Modell führt sie deshalb als `offen` (`auskunft_einkommenshoehe_offen`),
  nicht als `nein`. **Lesart:** Jeder Geber kann zu jedem Gegenstand ersucht werden; der Wortlaut ordnet sie nicht zu
  (`auskunft_arbeitgeber_arbeitslosigkeit` zeigt, wo eine Zuordnung anders ausginge).
* **§ 41 (Befreiung):** `befreiung` fragt nach Schriftstück und Abgabe. „des Bundes“ steht nach den „sonstigen Verwaltungsabgaben“;
  Stempel- und Rechtsgebühren führt das Modell als Bundesabgaben. Verwaltungsabgaben der Länder und Gemeinden sind nicht genannt.
* **§ 44 (Beurkundung):** `beurkundung` unterscheidet die Erklärungen; beim Widerruf der Zustimmung besteht die Pflicht für den Träger, der
  die Zustimmung beurkundet hat (Abs 3 Satz 2); für einen anderen Träger ist das Ergebnis `offen`.

## Befunde

* **Die Auskunftspflicht nach § 39 hat sechs Voraussetzungen zugleich** (ausgewiesen, `auskunft_ja_gdw`): genannter Auskunftgeber und Gegenstand, Ersuchen des Trägers,
  Einzelfall, unterhaltspflichtige Person, Mitwirkung nicht ausreichend. Fehlt etwa das Ersuchen, ist das Ergebnis `nein`, auch wenn die Mitwirkung
  offen ist (`auskunft_nein_wenn_kein_ersuchen`). Die Einkommenshöhe bleibt bei sonst erfüllten Voraussetzungen offen.
* **Befreit sind im Modell genau die genannten Fälle** (ausgewiesen, `befreit_gdw`): eines der drei genannten Schriftstücke und Stempelgebühr,
  Rechtsgebühr oder Verwaltungsabgabe des Bundes. Wer eine Abgabe als `sonstige` eingibt (etwa eine Gerichtsgebühr), ordnet sie selbst
  ein; was „Rechtsgebühren“ umfasst, sagt das Modell nicht. `nichtBefreitNachDieserNorm` sagt nur das; ob eine andere Vorschrift befreit,
  bleibt offen.
* **Widerruf der Adoptionszustimmung:** Den beurkundenden Träger verpflichtet Abs 3 Satz 2. Bei einem anderen Träger ist das Ergebnis
  `offen`: Der Wortlaut sagt nicht, ob der Widerruf eine „damit im Zusammenhang stehende Erklärung“ nach Satz 1 ist.

## Nicht modelliert

* Der Begriff der unterhaltspflichtigen Person (Grundlage im Familienrecht) und der „jungen Erwachsenen“ (der 2. Teil bestimmt ihn nicht;
  § 4 stand im 1. Teil, der seit 1. 1. 2020 außer Kraft ist, siehe `BKJHG/Mitteilung`); Gegenstand der Auskunft nur im Wortlaut.
* Wie die Auskunft erteilt wird, Frist, Datenschutz (§ 40), Amtshilfe (§ 38), die Vereinbarungen nach § 42 und das gerichtliche
  Verfahren nach § 43 (Pflegschaftsgericht, kein Ersatz der Verfahrenskosten), die Beglaubigung selbst und das Personenstandsrecht
  (§ 44 Abs 2 und Abs 3 Satz 3: Übermittlungspflichten, nicht modelliert).
* Ob eine Erklärung mit der Anerkennung oder Zustimmung „im Zusammenhang“ steht (§ 44 Abs 1 und 3): Wer die Art der Erklärung wählt,
  entscheidet das.
* Rechtsfolgen bei Verstößen; Bundesabgaben im Einzelnen (GebG, Gerichtsgebühren); Ländergebühren.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 39, 41, 44 B-KJHG 2013 | `auskunft_monoton`, `auskunft_arbeitgeber_arbeitslosigkeit`

namespace AustrianLawLean.BKJHG.Verfahren

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.WertungSchnittstelle (Monoton)

/-! ## § 39: Auskunft bei fehlender Mitwirkung -/

/-- Wer zur Auskunft aufgefordert wird. -/
inductive Auskunftgeber where
  /-- „die Träger der Sozialversicherung“. -/
  | sozialversicherungstraeger
  /-- „das Arbeitsmarktservice“. -/
  | arbeitsmarktservice
  /-- „die Arbeitgeber und Arbeitgeberinnen“. -/
  | arbeitgeber
  /-- Jede andere Stelle (etwa Banken, Finanzamt, Vermieter): von § 39 nicht genannt. -/
  | sonstige
  deriving DecidableEq, Repr

/-- Worüber Auskunft verlangt wird. -/
inductive Gegenstand where
  /-- „über das Versicherungs- und Beschäftigungsverhältnis“: Versicherungsverhältnis. -/
  | versicherungsverhaeltnis
  /-- „über das Versicherungs- und Beschäftigungsverhältnis“: Beschäftigungsverhältnis. -/
  | beschaeftigungsverhaeltnis
  /-- „Geldleistungen aufgrund von Arbeitslosigkeit“. -/
  | geldleistungArbeitslosigkeit
  /-- Höhe des Einkommens aus dem Beschäftigungsverhältnis (Entgelt): im Wortlaut nicht genannt (Reichweite von
      „Beschäftigungsverhältnis“ ungeklärt). Vermögen ist kein Fall dieses Konstruktors, sondern `sonstiges`. -/
  | einkommenshoehe
  /-- Alles andere. -/
  | sonstiges
  deriving DecidableEq, Repr

/-- Die Tatsachen und die Wertung eines Auskunftsersuchens (Tatsachen sind Pflichtfelder). -/
structure Ersuchen where
  /-- Wer ersucht wurde. -/
  geber : Auskunftgeber
  /-- Worüber. -/
  gegenstand : Gegenstand
  /-- „auf Ersuchen des Kinder- und Jugendhilfeträgers“ (Tatsache). -/
  vomTraegerErsucht : Bool
  /-- „im Einzelfall“ (als Tatsache geführt: kein pauschales Ersuchen; die Grenze zieht, wer die Eingabe setzt). -/
  imEinzelfall : Bool
  /-- Es geht um eine „gegenüber Kindern, Jugendlichen und jungen Erwachsenen unterhaltspflichtige Person“ (Tatsache). -/
  unterhaltspflichtigePerson : Bool
  /-- Mitwirkung „nicht ausreichend“ (Wertung; Voreinstellung `offen`). -/
  mitwirkungFehlt : Wertung := .offen

/-- Der Geber ist in § 39 genannt. -/
def Auskunftgeber.genannt : Auskunftgeber → Bool
  | .sonstige => false
  | _ => true

/-- Der Gegenstand ist in § 39 genannt (Lesart: Aufzählung der drei Gegenstände). -/
def Gegenstand.genannt : Gegenstand → Bool
  | .versicherungsverhaeltnis | .beschaeftigungsverhaeltnis | .geldleistungArbeitslosigkeit => true
  | _ => false

/-- Ob der Gegenstand von § 39 erfasst ist: `ja` für die drei genannten, `offen` für die Höhe des Einkommens aus dem Beschäftigungsverhältnis (der
    Wortlaut nennt sie nicht; ob „Beschäftigungsverhältnis“ das Entgelt umfasst, sagt § 39 nicht), `nein` für alles andere. -/
def Gegenstand.erfasst : Gegenstand → Wertung
  | .versicherungsverhaeltnis | .beschaeftigungsverhaeltnis | .geldleistungArbeitslosigkeit => .ja
  | .einkommenshoehe => .offen
  | .sonstiges => .nein

/-- **§ 39:** Auskunftspflicht. `ja`: Sie besteht. `nein`: Nach § 39 besteht sie nicht (andere Rechtsgrundlagen bleiben
    unberührt, das ist kein Verbot). `offen`: Es hängt an der Wertung der fehlenden Mitwirkung oder daran, ob die Einkommenshöhe
    vom Wortlaut erfasst ist. Geber und Gegenstand sind frei kombinierbar (der Wortlaut ordnet sie nicht zu). -/
def auskunft (e : Ersuchen) : Wertung :=
  if e.geber.genannt && e.vomTraegerErsucht && e.imEinzelfall && e.unterhaltspflichtigePerson then
    Wertung.und e.gegenstand.erfasst e.mitwirkungFehlt
  else .nein

/-- Ausgewiesen (**Einkommenshöhe offen**): Die Höhe des Einkommens ist im Wortlaut nicht genannt; das Modell führt sie als
    offen, nie als `ja`, auch wenn alles andere feststeht und die Mitwirkung fehlt. -/
theorem auskunft_einkommenshoehe_offen (e : Ersuchen) (h : e.gegenstand = .einkommenshoehe) (hg : e.geber.genannt = true)
    (h1 : e.vomTraegerErsucht = true) (h2 : e.imEinzelfall = true) (h3 : e.unterhaltspflichtigePerson = true)
    (hm : e.mitwirkungFehlt = .ja) : auskunft e = .offen := by
  unfold auskunft
  simp [h, hg, h1, h2, h3, hm, Gegenstand.erfasst, Wertung.und]

/-- **Satz (kein Ersuchen, feststehend):** Ohne Ersuchen des Trägers keine Pflicht, auch bei offener Mitwirkung. -/
theorem auskunft_nein_wenn_kein_ersuchen (e : Ersuchen) (h : e.vomTraegerErsucht = false) : auskunft e = .nein := by
  unfold auskunft
  simp [h]

/-- Ausgewiesen (**Pflicht genau bei den Voraussetzungen und fehlender Mitwirkung**): `ja` genau dann, wenn Geber und Gegenstand genannt
    sind, Ersuchen, Einzelfall und unterhaltspflichtige Person feststehen und die Mitwirkung als fehlend gewertet ist. -/
theorem auskunft_ja_gdw (e : Ersuchen) :
    auskunft e = .ja ↔
      (e.geber.genannt = true ∧ e.gegenstand.genannt = true ∧ e.vomTraegerErsucht = true ∧ e.imEinzelfall = true ∧
        e.unterhaltspflichtigePerson = true ∧ e.mitwirkungFehlt = .ja) := by
  unfold auskunft
  have hg : e.gegenstand.erfasst = .ja ↔ e.gegenstand.genannt = true := by
    cases e.gegenstand <;> simp [Gegenstand.erfasst, Gegenstand.genannt]
  by_cases hb : (e.geber.genannt && e.vomTraegerErsucht && e.imEinzelfall && e.unterhaltspflichtigePerson) = true
  · simp only [hb, ↓reduceIte]
    simp only [Bool.and_eq_true] at hb
    obtain ⟨⟨⟨a, b⟩, c⟩, d⟩ := hb
    constructor
    · intro h
      have h' : e.gegenstand.erfasst = .ja ∧ e.mitwirkungFehlt = .ja := by
        revert h
        cases e.gegenstand.erfasst <;> cases e.mitwirkungFehlt <;> simp [Wertung.und]
      exact ⟨a, hg.1 h'.1, b, c, d, h'.2⟩
    · rintro ⟨_, h2, _, _, _, h6⟩
      rw [hg.2 h2, h6]
      rfl
  · have hn : (if (e.geber.genannt && e.vomTraegerErsucht && e.imEinzelfall && e.unterhaltspflichtigePerson) = true then
        Wertung.und e.gegenstand.erfasst e.mitwirkungFehlt else Wertung.nein) = Wertung.nein := by
      simp [hb]
    rw [hn]
    constructor
    · intro h
      exact absurd h (by decide)
    · rintro ⟨h1, _, h3, h4, h5, _⟩
      exact absurd (by simp [h1, h3, h4, h5]) hb

/-- **Satz (Monotonie):** Wird die Wertung „Mitwirkung fehlt“ entschieden, verfeinert sich das Ergebnis; ein entschiedenes Ergebnis
    ändert sich nicht.  -/
theorem auskunft_monoton (e : Ersuchen) :
    Monoton (fun w : Wertung => auskunft { e with mitwirkungFehlt := w }) := by
  intro a a' h
  have h' : Wertung.Verfeinert a a' := h
  show Wertung.Verfeinert (auskunft { e with mitwirkungFehlt := a }) (auskunft { e with mitwirkungFehlt := a' })
  unfold auskunft
  cases (e.geber.genannt && e.vomTraegerErsucht && e.imEinzelfall && e.unterhaltspflichtigePerson)
  · exact Or.inr rfl
  · exact Wertung.und_mono (Or.inr rfl) h'

/-- Beispiel: Der Träger ersucht den Arbeitgeber im Einzelfall um Auskunft über das Beschäftigungsverhältnis; die Mitwirkung der
    unterhaltspflichtigen Person fehlt (als `ja` angenommen). -/
def arbeitgeberAuskunft : Ersuchen where
  geber := .arbeitgeber
  gegenstand := .beschaeftigungsverhaeltnis
  vomTraegerErsucht := true
  imEinzelfall := true
  unterhaltspflichtigePerson := true
  mitwirkungFehlt := .ja

/-- **Beispiel (`ja`):** Die Auskunftspflicht besteht. -/
example : auskunft arbeitgeberAuskunft = .ja := by decide

/-- **Beispiel (`offen`):** Ist die Mitwirkung nicht entschieden, ist das Ergebnis offen. -/
example : auskunft { arbeitgeberAuskunft with mitwirkungFehlt := .offen } = .offen := by decide

/-- **Beispiel (`nein`, Mitwirkung genügt):** Wirkt die Person ausreichend mit, keine Pflicht. -/
example : auskunft { arbeitgeberAuskunft with mitwirkungFehlt := .nein } = .nein := by decide

/-- **Beispiel (`nein`, Bank):** Eine Bank ist in § 39 nicht genannt; feststehend `nein`, auch bei offener Mitwirkung. -/
example : auskunft { arbeitgeberAuskunft with geber := .sonstige, mitwirkungFehlt := .offen } = .nein := by decide

/-- **Beispiel (Einkommenshöhe):** Die Höhe des Einkommens nennt der Wortlaut nicht: offen. -/
example : auskunft { arbeitgeberAuskunft with gegenstand := .einkommenshoehe } = .offen := by decide

/-- **Beispiel (Grenzen der Voraussetzungen):** Fehlt der Einzelfall oder die unterhaltspflichtige Person, besteht keine Pflicht. -/
example : auskunft { arbeitgeberAuskunft with imEinzelfall := false } = .nein ∧
    auskunft { arbeitgeberAuskunft with unterhaltspflichtigePerson := false } = .nein := by decide

/-- **Lesart (Geber und Gegenstand frei kombinierbar):** Auch der Arbeitgeber ist nach dieser Lesart zu Geldleistungen aufgrund von
    Arbeitslosigkeit auskunftspflichtig. Eine Lesart, die jedem Geber nur seine eigenen Gegenstände zuordnet, käme hier zu „nein“. -/
theorem auskunft_arbeitgeber_arbeitslosigkeit :
    auskunft { arbeitgeberAuskunft with gegenstand := .geldleistungArbeitslosigkeit } = .ja := by decide

/-- **Beispiel (sonstiger Gegenstand):** Nach etwas anderem wird nicht Auskunft geschuldet. -/
example : auskunft { arbeitgeberAuskunft with gegenstand := .sonstiges, mitwirkungFehlt := .offen } = .nein := by decide

/-- **Beispiel (andere Geber und Gegenstände):** Sozialversicherungsträger, Arbeitsmarktservice, Versicherungsverhältnis und
    Geldleistung aus Arbeitslosigkeit sind erfasst. -/
example : auskunft { arbeitgeberAuskunft with geber := .sozialversicherungstraeger, gegenstand := .versicherungsverhaeltnis } = .ja ∧
    auskunft { arbeitgeberAuskunft with geber := .arbeitsmarktservice, gegenstand := .geldleistungArbeitslosigkeit } = .ja := by
  decide

/-! ## § 41: Befreiung von Abgaben -/

/-- Welches Schriftstück. -/
inductive Schriftstueck where
  /-- „Eingaben an den Kinder- und Jugendhilfeträger“. -/
  | eingabeAnTraeger
  /-- „Beurkundungen und Ausfertigungen, die vom Kinder- und Jugendhilfeträger errichtet und beurkundet werden“. -/
  | beurkundungDesTraegers
  /-- „Vereinbarungen gemäß § 42“. -/
  | vereinbarungNachParagraph42
  /-- Jedes andere Schriftstück. -/
  | sonstiges
  deriving DecidableEq, Repr

/-- Welche Abgabe. -/
inductive Abgabe where
  /-- Stempelgebühren des Bundes. -/
  | stempelgebuehr
  /-- Rechtsgebühren des Bundes. -/
  | rechtsgebuehr
  /-- Sonstige Verwaltungsabgaben des Bundes. -/
  | verwaltungsabgabeBund
  /-- Verwaltungsabgaben der Länder oder Gemeinden: § 41 nennt nur den Bund. -/
  | verwaltungsabgabeLandGemeinde
  /-- Andere Abgaben (etwa Gerichtsgebühren, Steuern). -/
  | sonstige
  deriving DecidableEq, Repr

/-- Ergebnis zu § 41. -/
inductive Befreiung where
  /-- § 41: befreit. -/
  | befreit
  /-- Nach § 41 nicht befreit; das sagt nichts über andere Vorschriften. -/
  | nichtBefreitNachDieserNorm
  deriving DecidableEq, Repr

/-- **§ 41:** Befreiung von Stempel- und Rechtsgebühren sowie sonstigen Verwaltungsabgaben des Bundes (Lesart: „des Bundes“ gilt für
    alle drei). -/
def befreiung (s : Schriftstueck) (a : Abgabe) : Befreiung :=
  match s, a with
  | .sonstiges, _ => .nichtBefreitNachDieserNorm
  | _, .stempelgebuehr => .befreit
  | _, .rechtsgebuehr => .befreit
  | _, .verwaltungsabgabeBund => .befreit
  | _, _ => .nichtBefreitNachDieserNorm

/-- Ausgewiesen: Eine Verwaltungsabgabe eines Landes oder einer Gemeinde ist von § 41 für kein Schriftstück
    erfasst. -/
theorem befreiung_land_gemeinde_nicht (s : Schriftstueck) :
    befreiung s .verwaltungsabgabeLandGemeinde = .nichtBefreitNachDieserNorm := by
  cases s <;> rfl

/-- Ausgewiesen: Jedes andere Schriftstück ist nach § 41 nicht befreit, bei jeder Abgabe. -/
theorem befreiung_sonstiges_nicht (a : Abgabe) : befreiung .sonstiges a = .nichtBefreitNachDieserNorm := by
  cases a <;> rfl

/-- Ausgewiesen (**befreit genau dann**): Befreit nach § 41 ist genau ein genanntes Schriftstück (nicht `sonstiges`) bei Stempelgebühr,
    Rechtsgebühr oder Verwaltungsabgabe des Bundes. -/
theorem befreit_gdw (s : Schriftstueck) (a : Abgabe) :
    befreiung s a = .befreit ↔ s ≠ .sonstiges ∧ (a = .stempelgebuehr ∨ a = .rechtsgebuehr ∨ a = .verwaltungsabgabeBund) := by
  cases s <;> cases a <;> decide

/-- **Beispiel:** Eine Beurkundung des Trägers ist von der Verwaltungsabgabe des Bundes befreit (`befreit_gdw` angewandt). -/
example : befreiung .beurkundungDesTraegers .verwaltungsabgabeBund = .befreit :=
  (befreit_gdw _ _).2 (by decide)

/-- **Beispiel:** Eine Eingabe an den Träger ist von der Stempelgebühr befreit, von einer Gemeindeabgabe nicht. -/
example : befreiung .eingabeAnTraeger .stempelgebuehr = .befreit ∧
    befreiung .eingabeAnTraeger .verwaltungsabgabeLandGemeinde = .nichtBefreitNachDieserNorm := by decide

/-- **Beispiel:** Eine Vereinbarung nach § 42 ist von Rechtsgebühren befreit, eine Gerichtsgebühr (sonstige Abgabe) nicht aus § 41. -/
example : befreiung .vereinbarungNachParagraph42 .rechtsgebuehr = .befreit ∧
    befreiung .vereinbarungNachParagraph42 .sonstige = .nichtBefreitNachDieserNorm := by decide

/-! ## § 44: Beurkundung von Vaterschaftsanerkennung und Adoptionszustimmung -/

/-- Welche Erklärung beurkundet werden soll. -/
inductive Erklaerung where
  /-- Abs 1: Anerkennung der Vaterschaft und damit im Zusammenhang stehende Erklärungen. -/
  | vaterschaftsanerkennung
  /-- Abs 3 Satz 1: Zustimmung zur Adoption von Kindern und Jugendlichen und damit im Zusammenhang stehende Erklärungen. -/
  | adoptionszustimmung
  /-- Abs 3 Satz 2: Widerruf einer Zustimmung. -/
  | widerrufAdoptionszustimmung
  /-- Jede andere Erklärung. -/
  | sonstige
  deriving DecidableEq, Repr

/-- Ergebnis zu § 44. -/
inductive Beurkundung where
  /-- Der Träger hat zu beurkunden; nach Abs 1 und Abs 3 Satz 1 auch zu beglaubigen. Abs 3 Satz 2 (Widerruf) nennt nur das
      Beurkunden. -/
  | pflicht
  /-- § 44 begründet keine Pflicht; das sagt nichts über Befugnisse nach anderen Vorschriften. -/
  | keinePflichtNachDieserNorm
  /-- Der Wortlaut entscheidet nicht (Widerruf bei einem Träger, der die Zustimmung nicht beurkundet hat). -/
  | offen
  deriving DecidableEq, Repr

/-- **§ 44 Abs 1 und 3:** Beurkundungspflicht des Trägers. `traegerHatZustimmungBeurkundet` ist die Tatsache, dass **dieser** Träger
    die Zustimmung beurkundet hat (nur dann gilt Satz 2 für den Widerruf). -/
def beurkundung (e : Erklaerung) (traegerHatZustimmungBeurkundet : Bool) : Beurkundung :=
  match e with
  | .vaterschaftsanerkennung => .pflicht
  | .adoptionszustimmung => .pflicht
  | .widerrufAdoptionszustimmung => if traegerHatZustimmungBeurkundet then .pflicht else .offen
  | .sonstige => .keinePflichtNachDieserNorm

/-- Ausgewiesen (zwei Zweige der Definition): Satz 2 verpflichtet den Träger, der die Zustimmung beurkundet hat, auch zur
    Beurkundung des Widerrufs. Bei einem anderen Träger lässt der Wortlaut offen, ob der Widerruf unter „damit im Zusammenhang
    stehende Erklärungen“ (Satz 1) fällt; das Modell entscheidet das nicht. -/
theorem widerruf_beim_beurkundenden_traeger :
    beurkundung .widerrufAdoptionszustimmung true = .pflicht ∧
      beurkundung .widerrufAdoptionszustimmung false = .offen := by decide

/-- Ausgewiesen: Bei diesen zwei Erklärungen hängt die Pflicht nicht davon
    ab, ob der Träger eine Zustimmung beurkundet hat. „Jeder Träger“ (Abs 1, Abs 3 Satz 1) ist im Typ nicht ausgedrückt, weil das
    Modell keinen Träger-Parameter kennt; es nimmt den Wortlaut so, dass es auf den einzelnen Träger nicht ankommt. -/
theorem vaterschaft_zustimmung_ohne_widerrufsangabe (b : Bool) :
    beurkundung .vaterschaftsanerkennung b = .pflicht ∧ beurkundung .adoptionszustimmung b = .pflicht := by
  exact ⟨rfl, rfl⟩

/-- **Beispiel:** Eine andere Erklärung (etwa ein Mietvertrag) ist nicht erfasst. -/
example : beurkundung .sonstige true = .keinePflichtNachDieserNorm := by decide

end AustrianLawLean.BKJHG.Verfahren

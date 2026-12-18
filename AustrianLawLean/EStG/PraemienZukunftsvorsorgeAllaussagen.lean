import AustrianLawLean.EStG.PraemienZukunftsvorsorge

/-!
# Prämien nach §§ 108d bis 108g EStG 1988: Allaussagen statt Einzelwerte

Dieses Modul beweist Aussagen über `EStG.PraemienZukunftsvorsorge` für **alle** Eingaben (Aufwendungen, Anschaffungskosten, Verordnungsbeträge,
Prämien, Tage), wo das Ausgangsmodul einzelne Werte prüft (`sonderpraemie_beispiele`, `lehrlingspraemie_beispiele`, `erstattung_beispiele`,
`praemienhoehe_grenzen`). Es ändert keine Definition und fügt dem Gesetzestext nichts hinzu; Wortlaut, Fassungsdatum (15. Dezember 2026) und
Dokumentnummern (`NOR40069485`, `NOR40051941`, `NOR40099707`, `NOR40263380`) stehen im Kopf von `EStG.PraemienZukunftsvorsorge`.

Alle Sätze gelten für das **Modell**; Rundung (Abrunden auf ganze Cent) ist dort eine Lesart, das Gesetz sagt dazu nichts. Was ein Satz über das
Gesetz sagt, steht in seinem Docstring. Sätze, die nur eine Definition entfalten, sind als ‚ausgewiesen‘ gekennzeichnet.

## Befunde

* **Sonderprämie § 108d (`sonderpraemie_abrundung`, `sonderpraemie_mono`, `sonderpraemie_le_aufwendung`, `sonderpraemie_koerperschaft_le`,
  `sonderpraemie_gebaeude_le`, `sonderpraemie_teilung`):** Im Modell ist die Prämie für jede Aufwendung die abgerundete Prozentzahl (kein Cent fehlt und
  keiner zu viel), wächst mit den Aufwendungen nie nachlassend, übersteigt sie nie, ist für Körperschaften nie höher als für Steuerpflichtige im Sinn des § 1
  EStG und für Gebäude nie höher als für sonstige Wirtschaftsgüter. Teilt man die Aufwendungen auf zwei Verzeichnisse auf, ist die Summe der Prämien nie höher
  als die Prämie der Summe und um höchstens einen Cent niedriger (Annahme: Abrunden je Verzeichnis; das Gesetz sagt zur Rundung nichts).
* **Investitionszuwachsprämie § 108e (`differenz_null_gdw`, `differenz_mono_summe`, `investitionszuwachs_gdw_jahr`, `investitionszuwachspraemie_abrundung`):**
  Der Investitionszuwachs besteht im Modell nur für 2002 bis 2004 (für jedes andere Jahr `none`); die Differenz ist genau dann null, wenn die begünstigten Kosten (abzüglich der Kosten mit anderem Anspruch) den Dreijahresdurchschnitt nicht
  übersteigen, sie fällt nie bei höheren Kosten, und sie steigt nie bei höherem Durchschnitt oder höheren Kosten mit anderem Anspruch.
  Die Prämie ist die abgerundete Zehntel-Zahl und nie höher als ein Zehntel der Kosten (Lesart: Abrunden).
* **Lehrlingsausbildungsprämie § 108f (`praemienhoehe_zwischen`, `praemienhoehe_ohne_mangelberuf`, `lehrlingspraemie_betrag_eigenschaften`,
  `lehrlingspraemie_verordnung_unerheblich`):** Der Prämienbetrag liegt für jede Verordnung zwischen 1 000 und 2 000 Euro (Lesart: Kappung einer Verordnung außerhalb dieses Bereichs, der Wortlaut schweigt dazu), die Verordnung ist ohne Mangelberuf
  unerheblich, und ein Betrag wird nur zugesprochen, wenn kein Lehrlingsfreibetrag geltend gemacht wird, das Lehrverhältnis vor dem 28. Juni 2008 begann
  und das Veranlagungsjahr nicht nach 2012 liegt. Ob eine Prämie überhaupt zusteht, hängt weder von Mangelberuf noch von der Verordnung ab.
  Die Frist des Abs 4 liefert nur dann einen nichtleeren Zeitraum, wenn die Rechtskraft nach dem Ende des Wirtschaftsjahres liegt (`geltendmachung_fenster`).
* **Zukunftsvorsorge § 108g (`erstattung_gdw_voraussetzungen`, `erstattung_nur_laufend`, `erstattung_hoechstleistung`, `erstattung_saettigung`,
  `erstattung_mono_praemie`, `verzicht_unter_fuenfzig`):** Eine Erstattung gibt es im Modell genau dann, wenn die geprüften Voraussetzungen vorliegen (der Antrag nach Abs 1 und 3 ist nicht geprüft); Einmalprämien (jeder Art) und
  Bezieher einer Alterspension bekommen nie eine. Die Erstattung ist nie höher als der Satz auf die Höchstleistung, steigt mit der Prämie nie fallend und bleibt
  ab der Höchstleistung gleich. Unter 50 Jahren zählt nur der Verzicht auf zehn Jahre. Annahme: der Prozentsatz nach § 108 und die Höchstbeitragsgrundlage
  sind Parameter des Modells; die Beispielwerte in den `example`s sind angenommen und nicht der Kundmachung entnommen.

## Nicht modelliert

Die Wertungen, ob ein Wirtschaftsgut prämienbegünstigt ist (`praemienbeguenstigt`), die Prämienverfahren über Abgabenkonto und Bundesabgabenordnung, die
Quotenbänder und Veranlagungsvorschriften des § 108h und die Verfügungen des § 108i sind hier nicht neu behandelt. Der Prozentsatz nach § 108 Abs 1 und
die Höchstbeitragsgrundlage bleiben Parameter; welche Werte sie in einem Jahr haben, steht nicht in diesem Modul.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 108d bis 108g EStG (Allaussagen) | `sonderpraemie_teilung`, `lehrlingspraemie_betrag_eigenschaften`, `differenz_anti_durchschnitt`, `erstattung_saettigung`

namespace AustrianLawLean.EStG.PraemienZukunftsvorsorge

open AustrianLawLean.Grundlagen (Datum)

/-! ## § 108d: Sonderprämie -/

/-- Die Sonderprämie ist die abgerundete Prozentzahl der Aufwendungen: `100 * Prämie ≤ Aufwendungen * Prozentsatz < 100 * (Prämie + 1)` für jede
    Aufwendung (Lesart: Abrunden auf ganze Cent; ausgewiesen als Entfaltung von `sonderpraemieCent`, mit der Division-Eigenschaft statt der Definition). -/
theorem sonderpraemie_abrundung (art : Steuerpflichtiger) (gut : Gut) (a : Nat) :
    100 * sonderpraemieCent art gut a ≤ a * sonderpraemieProzent art gut ∧
    a * sonderpraemieProzent art gut < 100 * (sonderpraemieCent art gut a + 1) := by
  unfold sonderpraemieCent
  generalize a * sonderpraemieProzent art gut = x
  omega

/-- Mehr Aufwendungen ergeben nie eine niedrigere Sonderprämie. -/
theorem sonderpraemie_mono (art : Steuerpflichtiger) (gut : Gut) (a b : Nat) (h : a ≤ b) :
    sonderpraemieCent art gut a ≤ sonderpraemieCent art gut b :=
  Nat.div_le_div_right (Nat.mul_le_mul_right _ h)

/-- Die Sonderprämie übersteigt die Aufwendungen nie (alle Prozentsätze des § 108d Abs 2 liegen unter 100 %). -/
theorem sonderpraemie_le_aufwendung (art : Steuerpflichtiger) (gut : Gut) (a : Nat) :
    sonderpraemieCent art gut a ≤ a := by
  cases art <;> cases gut <;> simp only [sonderpraemieCent, sonderpraemieProzent] <;> omega

/-- Für Körperschaften ist die Sonderprämie bei gleichen Aufwendungen nie höher als für Steuerpflichtige im Sinn des § 1 EStG
    (3 % gegen 5 % bei Gebäuden, 5 % gegen 10 % bei sonstigen Wirtschaftsgütern). -/
theorem sonderpraemie_koerperschaft_le (gut : Gut) (a : Nat) :
    sonderpraemieCent .koerperschaft gut a ≤ sonderpraemieCent .einkommensteuer gut a := by
  unfold sonderpraemieCent
  exact Nat.div_le_div_right (Nat.mul_le_mul_left _ (by cases gut <;> decide))

/-- Für Gebäude ist die Sonderprämie bei gleichen Aufwendungen nie höher als für sonstige Wirtschaftsgüter. -/
theorem sonderpraemie_gebaeude_le (art : Steuerpflichtiger) (a : Nat) :
    sonderpraemieCent art .gebaeude a ≤ sonderpraemieCent art .sonstiges a := by
  unfold sonderpraemieCent
  exact Nat.div_le_div_right (Nat.mul_le_mul_left _ (by cases art <;> decide))

/-- Werden die Aufwendungen auf zwei Verzeichnisse verteilt, ist die Summe der abgerundeten Prämien nie höher als die Prämie der Summe und um höchstens
    einen Cent niedriger (Lesart: Abrunden je Verzeichnis; § 108d sagt zur Rundung nichts). -/
theorem sonderpraemie_teilung (art : Steuerpflichtiger) (gut : Gut) (a b : Nat) :
    sonderpraemieCent art gut a + sonderpraemieCent art gut b ≤ sonderpraemieCent art gut (a + b) ∧
    sonderpraemieCent art gut (a + b) ≤ sonderpraemieCent art gut a + sonderpraemieCent art gut b + 1 := by
  unfold sonderpraemieCent
  rw [Nat.add_mul]
  generalize a * sonderpraemieProzent art gut = x
  generalize b * sonderpraemieProzent art gut = y
  omega

/-- Beispiel zu `sonderpraemie_teilung`: Zwei Verzeichnisse mit je 1,50 Euro für ein Gebäude (Einkommensteuer, 5 %) ergeben 7 + 7 Cent, eines mit 3,00 Euro
    15 Cent; die Differenz von einem Cent ist erreicht. Beispiel zu `sonderpraemie_mono`: 99,99 Euro gegen 100,00 Euro bei sonstigen Wirtschaftsgütern. -/
example :
    sonderpraemieCent .einkommensteuer .gebaeude 150 + sonderpraemieCent .einkommensteuer .gebaeude 150 = 14 ∧
    sonderpraemieCent .einkommensteuer .gebaeude 300 = 15 ∧
    sonderpraemieCent .einkommensteuer .sonstiges 9999 = 999 ∧
    sonderpraemieCent .einkommensteuer .sonstiges 10000 = 1000 := by decide

/-! ## § 108e: Investitionszuwachsprämie -/

/-- Ausgewiesen (Entfaltung von `differenz`): Die Differenz ist genau dann null, wenn die begünstigten Kosten abzüglich der Kosten mit anderem Anspruch den Dreijahresdurchschnitt nicht
    übersteigen (§ 108e Abs 3 Z 2 Satz 2, Höchstgrenze in Höhe der Differenz; eine negative Differenz ist kein Zuwachs). -/
theorem differenz_null_gdw (s a d : Nat) : differenz s a d = 0 ↔ s ≤ a + d := by
  unfold differenz
  omega

/-- Höhere Gesamtkosten ergeben nie eine kleinere Differenz. -/
theorem differenz_mono_summe (s s' a d : Nat) (h : s ≤ s') : differenz s a d ≤ differenz s' a d := by
  unfold differenz
  omega

/-- Mehr Kosten mit anderem Anspruch ergeben nie eine größere Differenz (Z 2 Satz 1). -/
theorem differenz_anti_anderer_anspruch (s a a' d : Nat) (h : a ≤ a') : differenz s a' d ≤ differenz s a d := by
  unfold differenz
  omega

/-- Ein höherer Dreijahresdurchschnitt ergibt nie eine größere Differenz. -/
theorem differenz_anti_durchschnitt (s a d d' : Nat) (h : d ≤ d') : differenz s a d' ≤ differenz s a d := by
  unfold differenz
  omega

/-- Der Investitionszuwachs besteht genau für die Kalenderjahre 2002, 2003 und 2004; für jedes andere Jahr nennt Abs 3 keinen (`none`). Ausgewiesen als
    Entfaltung der Fallunterscheidung in `investitionszuwachs`, hier mit der Allaussage über alle Jahre. -/
theorem investitionszuwachs_gdw_jahr (jahr s a d : Nat) :
    investitionszuwachs jahr s a d ≠ none ↔ 2002 ≤ jahr ∧ jahr ≤ 2004 := by
  unfold investitionszuwachs
  by_cases h : 2002 ≤ jahr ∧ jahr ≤ 2004 <;> simp [h]

/-- Ausgewiesen (Entfaltung von `investitionszuwachspraemieCent`): Die Prämie ist die abgerundete Zehntelzahl des Zuwachses: `10 * Prämie ≤ Zuwachs < 10 * (Prämie + 1)` (Lesart: Abrunden auf ganze Cent). -/
theorem investitionszuwachspraemie_abrundung (z : Nat) :
    10 * investitionszuwachspraemieCent z ≤ z ∧ z < 10 * (investitionszuwachspraemieCent z + 1) := by
  unfold investitionszuwachspraemieCent
  omega

/-- Die Prämie für ein Jahr mit Zuwachs ist nie höher als ein Zehntel der Gesamtkosten. -/
theorem investitionszuwachspraemie_le_zehntel (jahr s a d z : Nat) (h : investitionszuwachs jahr s a d = some z) :
    investitionszuwachspraemieCent z ≤ s / 10 := by
  unfold investitionszuwachs at h
  split at h
  · cases h
    unfold investitionszuwachspraemieCent differenz
    omega
  · cases h

/-- Beispiel: 2003 bei Kosten von 50 000,00 Euro, davon 10 000,00 Euro mit anderem Anspruch, und einem Durchschnitt von 30 000,00 Euro ergibt einen Zuwachs von
    10 000,00 Euro und eine Prämie von 1 000,00 Euro; 2005 gibt es keinen Zuwachs; liegt der Durchschnitt bei 40 000,00 Euro, ist die Differenz null. -/
example :
    investitionszuwachs 2003 5000000 1000000 3000000 = some 1000000 ∧
    investitionszuwachspraemieCent 1000000 = 100000 ∧
    investitionszuwachs 2005 5000000 1000000 3000000 = none ∧
    differenz 5000000 1000000 4000000 = 0 := by decide

/-- Die mehrjährige Anschaffung oder Herstellung: Werden die Teilbeträge in zwei Listen aufgeteilt, ist die Summe der Teilsummen die Gesamtsumme
    (§ 108e Abs 3 Z 1 Satz 1). Ausgewiesen als Eigenschaft der Summe. -/
theorem ahkMehrjaehrig_append (xs ys : List Nat) :
    ahkMehrjaehrig (xs ++ ys) = ahkMehrjaehrig xs + ahkMehrjaehrig ys := by
  have h : ∀ (zs : List Nat) (n : Nat), zs.foldl (· + ·) n = n + zs.foldl (· + ·) 0 := by
    intro zs
    induction zs with
    | nil => intro n; simp
    | cons z zs ih =>
      intro n
      simp only [List.foldl_cons]
      rw [ih (n + z), ih (0 + z)]
      omega
  unfold ahkMehrjaehrig
  rw [List.foldl_append, h ys]

/-! ## § 108f: Lehrlingsausbildungsprämie -/

/-- Die Prämienhöhe liegt im Modell für jede Verordnung und jeden Mangelberuf zwischen 1 000 und 2 000 Euro (Abs 2 Satz 4: Erhöhung auf bis zu 2 000 Euro). Lesart: eine Verordnung über 2 000 Euro wird auf 2 000 Euro gekappt und eine unter 1 000 Euro nicht berücksichtigt; der Wortlaut sagt dazu nichts. -/
theorem praemienhoehe_zwischen (m : Bool) (v : Option Nat) :
    100000 ≤ praemienhoeheCent m v ∧ praemienhoeheCent m v ≤ 200000 := by
  cases m <;> cases v <;> simp only [praemienhoeheCent] <;> omega

/-- Ohne Mangelberuf ist die Verordnung unerheblich: der Betrag ist 1 000 Euro. -/
theorem praemienhoehe_ohne_mangelberuf (v : Option Nat) : praemienhoeheCent false v = 100000 := by
  cases v <;> rfl

/-- Eine höhere Verordnung ergibt für Mangelberufe nie eine niedrigere Prämienhöhe. -/
theorem praemienhoehe_mono (v w : Nat) (h : v ≤ w) :
    praemienhoeheCent true (some v) ≤ praemienhoeheCent true (some w) := by
  simp only [praemienhoeheCent]
  omega

/-- Liegt die verordnete Höhe zwischen 1 000 und 2 000 Euro, gilt sie unverändert; darunter gilt 1 000 Euro und darüber 2 000 Euro. -/
theorem praemienhoehe_verordnung (v : Nat) :
    (100000 ≤ v → v ≤ 200000 → praemienhoeheCent true (some v) = v) ∧
    (v ≤ 100000 → praemienhoeheCent true (some v) = 100000) ∧
    (200000 ≤ v → praemienhoeheCent true (some v) = 200000) := by
  simp only [praemienhoeheCent]
  omega

/-- Ein zugesprochener Betrag hat die Höhe nach `praemienhoeheCent`, liegt zwischen 1 000 und 2 000 Euro, und es sind erfüllt: kein Lehrlingsfreibetrag, Beginn des
    Lehrverhältnisses vor dem 28. Juni 2008, Veranlagungsjahr nicht nach 2012, Aufwendungen abziehbar, Lehrverhältnis aufrecht, definitiv, nicht schon in
    Anspruch genommen. -/
theorem lehrlingspraemie_betrag_eigenschaften (j : Jahr) (m : Bool) (v : Option Nat) (c : Nat)
    (h : lehrlingspraemie j m v = .betrag c) :
    c = praemienhoeheCent m v ∧ 100000 ≤ c ∧ c ≤ 200000 ∧
    j.lehrlingsfreibetragGeltendGemacht = false ∧ Datum.lt j.lehrverhaeltnisBeginn ⟨2008, 6, 28⟩ = true ∧
    j.veranlagungsjahr ≤ 2012 ∧ j.aufwendungenAbziehbar = true ∧ j.lehrverhaeltnisAufrecht = true ∧
    j.definitivNachProbezeit = true ∧ j.imJahrSchonInAnspruch = false := by
  have key : (j.lehrlingsfreibetragGeltendGemacht = false ∧ Datum.lt j.lehrverhaeltnisBeginn ⟨2008, 6, 28⟩ = true ∧
      j.veranlagungsjahr ≤ 2012 ∧ j.aufwendungenAbziehbar = true ∧ j.lehrverhaeltnisAufrecht = true ∧
      j.definitivNachProbezeit = true ∧ j.imJahrSchonInAnspruch = false) ∧ c = praemienhoeheCent m v := by
    unfold lehrlingspraemie at h
    by_cases h1 : j.aufwendungenAbziehbar = true <;> by_cases h2 : j.lehrverhaeltnisAufrecht = true <;>
      by_cases h3 : j.definitivNachProbezeit = true <;> by_cases h4 : j.imJahrSchonInAnspruch = true <;>
      by_cases h5 : j.lehrlingsfreibetragGeltendGemacht = true <;>
      by_cases h6 : Datum.lt j.lehrverhaeltnisBeginn ⟨2008, 6, 28⟩ = true <;>
      by_cases h7 : 2012 < j.veranlagungsjahr <;> simp_all <;> omega
  obtain ⟨⟨h5, h6, h7, h1, h2, h3, h4⟩, hc⟩ := key
  have hr := praemienhoehe_zwischen m v
  exact ⟨hc, by omega, by omega, h5, h6, h7, h1, h2, h3, h4⟩

/-- Ob eine Prämie zusteht, hängt weder vom Mangelberuf noch von der Verordnung ab; nur die Höhe tut es. -/
theorem lehrlingspraemie_anspruch_unabhaengig (j : Jahr) (m m' : Bool) (v v' : Option Nat) (c : Nat)
    (h : lehrlingspraemie j m v = .betrag c) :
    lehrlingspraemie j m' v' = .betrag (praemienhoeheCent m' v') := by
  have := lehrlingspraemie_betrag_eigenschaften j m v c h
  obtain ⟨_, _, _, h5, h6, h7, h1, h2, h3, h4⟩ := this
  unfold lehrlingspraemie
  simp [h1, h2, h3, h4, h5, h6, Nat.not_lt.mpr h7]

/-- Ohne Mangelberuf ist die Verordnung für den ganzen Anspruch unerheblich (Allaussage über alle Jahre und Verordnungen). -/
theorem lehrlingspraemie_verordnung_unerheblich (j : Jahr) (v w : Option Nat) :
    lehrlingspraemie j false v = lehrlingspraemie j false w := by
  unfold lehrlingspraemie
  rw [praemienhoehe_ohne_mangelberuf, praemienhoehe_ohne_mangelberuf]

/-- Mit Mangelberuf ist der Betrag nie niedriger als ohne (jede Verordnung). -/
theorem praemienhoehe_mangelberuf_ge (v : Option Nat) : praemienhoeheCent false v ≤ praemienhoeheCent true v := by
  rw [praemienhoehe_ohne_mangelberuf]
  exact (praemienhoehe_zwischen true v).1

/-- Ist die Geltendmachung nach Abs 4 Satz 1 zulässig, liegt die Rechtskraft nach dem Ende des Wirtschaftsjahres (nur diese Richtung ist bewiesen; dass das Fenster sonst nicht leer ist, zeigt nur das Beispiel unten). -/
theorem geltendmachung_fenster (ende e r : Datum) :
    geltendmachungZulaessig ende e r = true → Datum.lt ende r = true := by
  simp only [geltendmachungZulaessig, Datum.lt, Datum.le, Bool.and_eq_true, Bool.or_eq_true, decide_eq_true_eq,
    beq_iff_eq]
  omega

/-- Liegt die Rechtskraft nicht nach dem Wirtschaftsjahresende, ist jede Geltendmachung unzulässig. -/
theorem geltendmachung_leer (ende r : Datum) (h : Datum.le r ende = true) (e : Datum) :
    geltendmachungZulaessig ende e r = false := by
  cases hz : geltendmachungZulaessig ende e r with
  | false => rfl
  | true =>
    have h1 := geltendmachung_fenster ende e r hz
    have h2 := Datum.lt_eq_false_of_le ende r h
    rw [h1] at h2
    cases h2

/-- Beispiel zu `geltendmachung_fenster`: Wirtschaftsjahr bis 31. 12. 2010, Rechtskraft 1. 6. 2012: Einreichung am 1. 1. 2011 zulässig; Rechtskraft schon am
    31. 12. 2010: keine Einreichung zulässig. -/
example :
    geltendmachungZulaessig ⟨2010, 12, 31⟩ ⟨2011, 1, 1⟩ ⟨2012, 6, 1⟩ = true ∧
    geltendmachungZulaessig ⟨2010, 12, 31⟩ ⟨2011, 1, 1⟩ ⟨2010, 12, 31⟩ = false ∧
    geltendmachungZulaessig ⟨2010, 12, 31⟩ ⟨2010, 12, 31⟩ ⟨2010, 12, 31⟩ = false := by decide

/-! ## § 108g: Zukunftsvorsorge -/

/-- Ausgewiesen (Entfaltung von `erstattungCent`): Eine Erstattung gibt es im Modell genau dann, wenn `erstattungVoraussetzungen` gilt; der Antrag nach Abs 1 und 3 ist darin nicht geprüft. -/
theorem erstattung_gdw_voraussetzungen (z : Zukunftsvorsorge) (p hb s : Nat) :
    erstattungCent z p hb s ≠ none ↔ erstattungVoraussetzungen z = true := by
  unfold erstattungCent
  by_cases h : erstattungVoraussetzungen z = true <;> simp [h]

/-- Einmalprämien (Übertragung und Überweisung) und jede andere Beitragsart als der laufende Beitrag bekommen nie eine Erstattung. -/
theorem erstattung_nur_laufend (z : Zukunftsvorsorge) (h : z.beitragsart ≠ .laufend) (p hb s : Nat) :
    erstattungCent z p hb s = none := by
  have : erstattungVoraussetzungen z = false := by
    unfold erstattungVoraussetzungen
    simp [h]
  simp [erstattungCent, this]

/-- Wer eine gesetzliche Alterspension bezieht, bekommt nie eine Erstattung. -/
theorem erstattung_nicht_bei_alterspension (z : Zukunftsvorsorge) (h : z.beziehtAlterspension = true) (p hb s : Nat) :
    erstattungCent z p hb s = none := by
  have : erstattungVoraussetzungen z = false := by
    unfold erstattungVoraussetzungen
    simp [h]
  simp [erstattungCent, this]

/-- Unter 50 Jahren bei der Antragstellung zählt nur der Verzicht auf zehn Jahre (Z 3 gilt nur ab 50). -/
theorem verzicht_unter_fuenfzig (z : Zukunftsvorsorge) (h : z.alterBeiAntrag < 50) :
    verzichtErklaert z = true ↔ z.verzichtZehnJahre = true := by
  unfold verzichtErklaert
  have : ¬ 50 ≤ z.alterBeiAntrag := by omega
  simp [this]

/-- Für jede Prämie ist der Erstattungsbetrag nie höher als der Satz auf die Höchstleistung des Abs 2 (Prämie nur bis zu dieser Grenze). -/
theorem erstattung_hoechstleistung (z : Zukunftsvorsorge) (p hb s e : Nat) (h : erstattungCent z p hb s = some e) :
    e ≤ hoechstleistungCent hb * erstattungssatzBp s / 10000 := by
  unfold erstattungCent at h
  split at h
  · cases h
    exact Nat.div_le_div_right (Nat.mul_le_mul_right _ (Nat.min_le_right _ _))
  · cases h

/-- Die Erstattung ist nie höher als die Prämie, solange der Satz höchstens 100 % beträgt (Satz in Basispunkten ≤ 10 000). -/
theorem erstattung_le_praemie (z : Zukunftsvorsorge) (p hb s e : Nat) (hs : erstattungssatzBp s ≤ 10000)
    (h : erstattungCent z p hb s = some e) : e ≤ p := by
  unfold erstattungCent at h
  split at h
  · cases h
    have h1 : min p (hoechstleistungCent hb) * erstattungssatzBp s ≤ min p (hoechstleistungCent hb) * 10000 :=
      Nat.mul_le_mul_left _ hs
    have h2 : min p (hoechstleistungCent hb) * 10000 / 10000 ≤ p := by
      rw [Nat.mul_div_cancel _ (by decide)]
      exact Nat.min_le_left _ _
    exact Nat.le_trans (Nat.div_le_div_right h1) h2
  · cases h

/-- Eine höhere Prämie ergibt nie eine niedrigere Erstattung (beide Fälle erstattungsfähig; die Voraussetzungen hängen nicht von der Prämie ab). -/
theorem erstattung_mono_praemie (z : Zukunftsvorsorge) (p q hb s e f : Nat) (hpq : p ≤ q)
    (he : erstattungCent z p hb s = some e) (hf : erstattungCent z q hb s = some f) : e ≤ f := by
  by_cases hv : erstattungVoraussetzungen z = true
  · simp only [erstattungCent, hv, ite_true, Option.some.injEq] at he hf
    subst he
    subst hf
    exact Nat.div_le_div_right (Nat.mul_le_mul_right _ (by omega : min p (hoechstleistungCent hb) ≤ min q (hoechstleistungCent hb)))
  · simp [erstattungCent, hv] at he

/-- Ab der Höchstleistung ändert eine höhere Prämie die Erstattung nicht mehr (Sättigung durch Abs 2). -/
theorem erstattung_saettigung (z : Zukunftsvorsorge) (p q hb s : Nat) (hp : hoechstleistungCent hb ≤ p) (hpq : p ≤ q) :
    erstattungCent z p hb s = erstattungCent z q hb s := by
  unfold erstattungCent
  have h1 : min p (hoechstleistungCent hb) = hoechstleistungCent hb := Nat.min_eq_right hp
  have h2 : min q (hoechstleistungCent hb) = hoechstleistungCent hb := Nat.min_eq_right (Nat.le_trans hp hpq)
  rw [h1, h2]

/-- Die Höchstleistung steigt mit der Höchstbeitragsgrundlage nie fallend. -/
theorem hoechstleistung_mono (a b : Nat) (h : a ≤ b) : hoechstleistungCent a ≤ hoechstleistungCent b := by
  unfold hoechstleistungCent
  exact Nat.div_le_div_right (Nat.mul_le_mul_right _ (Nat.mul_le_mul_left _ h))

/-- Beispiel (angenommene Beitragsgrundlage von 6 000 Euro je Monat und Prozentsatz nach § 108 von 0, keine Kundmachungswerte): Höchstleistung 3 304,80 Euro,
    Erstattung bei Prämie 1 000,00 Euro 27,50 Euro, bei Prämie 3 304,80 Euro und bei Prämie 10 000,00 Euro je 90,88 Euro (Sättigung). -/
example :
    hoechstleistungCent 600000 = 330480 ∧
    erstattungCent beispielZukunftsvorsorge 100000 600000 0 = some 2750 ∧
    erstattungCent beispielZukunftsvorsorge 330480 600000 0 = some 9088 ∧
    erstattungCent beispielZukunftsvorsorge 1000000 600000 0 = some 9088 := by decide

end AustrianLawLean.EStG.PraemienZukunftsvorsorge

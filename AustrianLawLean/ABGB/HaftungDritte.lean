import AustrianLawLean.ABGB.Schadenersatz
import AustrianLawLean.Grundlagen.Wertung

/-!
# Haftung für Gehilfen, Gebäude, Wege und Tiere (ABGB §§ 1313a, 1315, 1319, 1319a, 1320)

Fassung: RIS, geltende Fassung am 4. Dezember 2026, CC BY 4.0. ABGB § 1313a (`NOR12019056`),
§ 1315 (`NOR12019058`), § 1319 (`NOR12019062`), § 1319a (`NOR12019063`), § 1320 (`NOR40216683`).

Zitate:
* **§ 1313a ABGB:** „Wer einem andern zu einer Leistung verpflichtet ist, haftet ihm für das
  Verschulden seines gesetzlichen Vertreters sowie der Personen, deren er sich zur Erfüllung bedient,
  wie für sein eigenes.“
* **§ 1315 ABGB:** „Überhaupt haftet derjenige, welcher sich einer untüchtigen oder wissentlich einer
  gefährlichen Person zur Besorgung seiner Angelegenheiten bedient, für den Schaden, den sie in dieser
  Eigenschaft einem Dritten zufügt.“
* **§ 1319 ABGB:** „Wird durch Einsturz oder Ablösung von Teilen eines Gebäudes oder eines anderen auf
  einem Grundstück aufgeführten Werkes jemand verletzt oder sonst ein Schaden verursacht, so ist der
  Besitzer des Gebäudes oder Werkes zum Ersatze verpflichtet, wenn die Ereignung die Folge der
  mangelhaften Beschaffenheit des Werkes ist und er nicht beweist, daß er alle zur Abwendung der
  Gefahr erforderliche Sorgfalt angewendet habe.“
* **§ 1319a Abs 1 Satz 1 und 2 ABGB:** „Wird durch den mangelhaften Zustand eines Weges ein Mensch
  getötet, an seinem Körper oder an seiner Gesundheit verletzt oder eine Sache beschädigt, so haftet
  derjenige für den Ersatz des Schadens, der für den ordnungsgemäßen Zustand des Weges als Halter
  verantwortlich ist, sofern er oder einer seiner Leute den Mangel vorsätzlich oder grobfahrlässig
  verschuldet hat. Ist der Schaden bei einer unerlaubten, besonders auch widmungswidrigen, Benützung
  des Weges entstanden und ist die Unerlaubtheit dem Benützer entweder nach der Art des Weges oder
  durch entsprechende Verbotszeichen, eine Abschrankung oder eine sonstige Absperrung des Weges
  erkennbar gewesen, so kann sich der Geschädigte auf den mangelhaften Zustand des Weges nicht
  berufen.“
* **§ 1319a Abs 3 ABGB:** „Ist der mangelhafte Zustand durch Leute des Haftpflichtigen verschuldet
  worden, so haften auch sie nur bei Vorsatz oder grober Fahrlässigkeit.“
* **§ 1320 Abs 1 ABGB:** „Wird jemand durch ein Tier beschädigt, so ist derjenige dafür
  verantwortlich, der es dazu angetrieben, gereizt oder zu verwahren vernachlässigt hat. Derjenige,
  der das Tier hält, ist verantwortlich, wenn er nicht beweist, daß er für die erforderliche
  Verwahrung oder Beaufsichtigung gesorgt hatte.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "ABGB §1320" --gericht Justiz` (OGH, zahlreiche Rechtssätze zu § 1320).
* **OGH RS0030291:** »Die Haftung des Tierhalters nach § 1320 ABGB ist grundsätzlich
  Verschuldenshaftung und nicht Erfolgshaftung.«
* **OGH RS0105089:** »Der Tierhalter hat bei der Verwahrung und Beaufsichtigung des Tieres die
  objektiv erforderliche Sorgfalt einzuhalten. Er hat daher zu beweisen, dass er sich nicht
  rechtswidrig verhielt; misslingt ihm dieser Beweis, haftet er für sein rechtswidriges, wenn auch
  schuldloses Verhalten.«
* **OGH RS0030365:** »Das Erfordernis einer ordnungsgemäßen Verwahrung darf nicht überspannt werden.
  Es kann vom Tierhalter nicht eine Verwahrung von in der Regel gutmütigen und ungefährlichen
  Haustieren verlangt werden, die jede nur denkbare Beschädigung mit Sicherheit ausschließt, sondern
  es müssen jene Vorkehrungen als genügend angesehen werden, die vom Tierhalter unter Berücksichtigung
  des bisherigen Verhaltens des Tieres billigerweise erwartet werden können.«
* **OGH RS0030041:** »Die Aufsicht über einen Hund muß nicht immer darin bestehen, daß er an die Leine
  gelegt wird. Wenn er den Befehlen seiner Aufsichtsperson gehorcht, genügt es, daß ihn die
  Aufsichtsperson stets im Auge behält, um ihn durch Zuruf zu leiten, soweit es die Sicherung des
  Verkehrs erfordert.«
* **Anwendung (keine Rechtsprechung):** Wie viel Verwahrung „erforderlich“ ist, ist Einzelfall
  (RS0030567: »richtet sich immer nach den Umständen des Einzelfalls«); das Modell nimmt dafür einen
  Parameter. Die Einstufung von Tierschaden-Fällen unter § 1320 Abs 1 Satz 1 oder Satz 2 ist nicht
  modelliert.

* **OGH RS0009113** (nur Rechtssatz, ständig, zuletzt 2025): Die juristische Person hafte für das Verschulden der Personen,
  »die in ihrer Organisation eine leitende Stellung innehaben und dabei mit eigenverantwortlicher Entscheidungsbefugnis
  ausgestattet sind«. Im Volltext gelesen die Stellen in OGH 4 Ob 208/23a (Zurechnung bejaht für den abfallrechtlichen
  Geschäftsführer) und 7 Ob 24/25t (ein Skipper ohne leitende Stellung wurde nicht zugerechnet), abgefragt am
  30. Dezember 2026.

## Befunde

* **Der Tierhalter muss sich entlasten (`halter_ohne_beweis_haftet`):** Bleibt offen, ob der Halter
  für die erforderliche Verwahrung oder Beaufsichtigung gesorgt hatte, haftet er (Satz 2). Der
  Geschädigte muss dagegen bei § 1295 sein Verschulden beweisen (vgl. `Schadenersatz.zweifel_ausserhalb_vertrag`).
* **Wegehalter haftet nur für grobes Verschulden (`wegehalter_leicht_haftet_nicht`):** Bei leichter
  Fahrlässigkeit haftet der Wegehalter nicht; bei unerlaubter, erkennbar unerlaubter Benützung auch
  nicht bei grobem Verschulden (`unerlaubte_benuetzung_schliesst_aus`).
* **Gehilfen werden zugerechnet, aber nur im Schuldverhältnis (`gehilfe_ohne_schuldverhaeltnis`):**
  Wer verpflichtet ist, haftet für den Gehilfen wie für sich (§ 1313a); ohne Verpflichtung bleibt es
  bei § 1315 (nur untüchtige oder wissentlich gefährliche Gehilfen).
* **Gebäudehalter muss sich entlasten (`gebaeude_beweislast`):** Mangel und Ereignis (Folge des
  Mangels) trägt der Geschädigte; die erforderliche Sorgfalt muss der Besitzer beweisen.

**Annahmen:** (1) Mängel, Erforderlichkeit der Sorgfalt, Untüchtigkeit und Gefährlichkeit sind
Parameter (Tatsachen bzw. unbestimmte Rechtsbegriffe). (2) Wer „Besitzer“, „Halter“ oder „Leute“ ist,
steht fest und ist nicht Teil des Modells.

## Nicht modelliert

* § 1320 Abs 2 (Alm- und Weidewirtschaft): Maßstab für die erforderliche Verwahrung; steckt im
  Parameter `verwahrungBewiesen`. Antreiben, Reizen und Vernachlässigen (Satz 1) sind nur ein Bool.
* Die Definition des Weges (§ 1319a Abs 2), die Frage, wer „Leute“ sind (Abs 3 ist als
  `leuteHaften` nur der Grad), und Sondergesetze (Forstgesetz, Skipisten, Rechtsprechung zum Winterdienst).
* Die Mithaftung des Geschädigten (§ 1304), siehe `Schadenersatz.ersatz`; Rückgriff.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1313a, 1315, 1319, 1319a, 1320 ABGB, OGH RS0105089, RS0030291 | `halter_ohne_beweis_haftet`, `wegehalter_leicht_haftet_nicht`, `leute_wie_halter`, `halter_entfaellt_nur_mit_beweis`

namespace AustrianLawLean.ABGB.HaftungDritte

open Schadenersatz

/-- Ergebnis einer Haftungsprüfung dieser Norm. „Keine Haftung nach dieser Norm“ ist nicht
    „erlaubt“: Andere Anspruchsgrundlagen (§ 1295, EKHG, Vertrag) bleiben offen. -/
inductive Haftung where
  /-- Ersatzpflicht nach dieser Norm. -/
  | haftet
  /-- Tatbestand der Norm nicht erfüllt. -/
  | keinTatbestand
  /-- Der Tatbestand liegt vor, die Haftung entfällt aber (Entlastung, Ausschluss, zu geringes
      Verschulden). -/
  | entfaellt
  deriving DecidableEq, Repr

/-! ## Gehilfen (§§ 1313a, 1315) -/

/-- Repräsentantenhaftung (OGH RS0009113): Eine juristische Person haftet für das Verschulden einer Person in leitender
    Stellung mit eigenverantwortlicher Entscheidungsbefugnis wie für eigenes. Alle drei Merkmale sind Wertungen. -/
def repraesentantenHaftung (juristischePerson leitendeStellung eigeneEntscheidung : Grundlagen.Wertung.Wertung) :
    Grundlagen.Wertung.Wertung :=
  Grundlagen.Wertung.Wertung.und juristischePerson (Grundlagen.Wertung.Wertung.und leitendeStellung eigeneEntscheidung)

/-- Repräsentantenhaftung nur, wenn alle drei Merkmale feststehen; fehlt eines, nicht; ist eines offen und keines verneint, offen. -/
example :
    repraesentantenHaftung .ja .ja .ja = .ja ∧ repraesentantenHaftung .nein .ja .ja = .nein ∧
    repraesentantenHaftung .ja .nein .ja = .nein ∧ repraesentantenHaftung .ja .ja .nein = .nein ∧
    repraesentantenHaftung .offen .ja .ja = .offen := by
  decide

/-- § 1313a: Wer einem anderen zu einer Leistung verpflichtet ist, haftet für das Verschulden seines
    gesetzlichen Vertreters und der Erfüllungsgehilfen wie für eigenes. `verpflichtet`: es besteht
    eine Verbindlichkeit gegenüber dem Geschädigten; `gehilfeVerschulden`: Grad des Verschuldens des
    Vertreters oder Gehilfen bei der Erfüllung. Gibt den zugerechneten Verschuldensgrad zurück
    (`keines` bedeutet hier: es wird nichts zugerechnet, weil § 1313a nicht greift; es heißt nicht, dass
    der Gehilfe schuldlos gehandelt hat). -/
def zugerechnetesVerschulden (verpflichtet : Bool) (gehilfeVerschulden : Verschuldensgrad) :
    Verschuldensgrad :=
  if verpflichtet then gehilfeVerschulden else .keines

/-- § 1315: Haftung für untüchtige oder wissentlich gefährliche Personen, deren man sich zur
    Besorgung seiner Angelegenheiten bedient, für den Schaden, den sie „in dieser Eigenschaft“ einem
    Dritten zufügen. Tüchtigkeit ist unbestimmt (Parameter). Untüchtigkeit oder wissentliche
    Gefährlichkeit gehört zum Tatbestand: Fehlt sie oder handelt die Person nicht „in dieser
    Eigenschaft“, ist § 1315 nicht erfüllt (`.keinTatbestand`); andere Anspruchsgrundlagen bleiben offen. -/
def haftungBesorgungsgehilfe (untuechtig wissentlichGefaehrlich inDieserEigenschaft : Bool) : Haftung :=
  if inDieserEigenschaft && (untuechtig || wissentlichGefaehrlich) then .haftet
  else .keinTatbestand

/-- Befund (§ 1313a): Ohne Verbindlichkeit wird das Verschulden des Gehilfen nicht zugerechnet; mit
    Verbindlichkeit gilt es wie eigenes. -/
theorem gehilfe_ohne_schuldverhaeltnis (g : Verschuldensgrad) :
    zugerechnetesVerschulden false g = .keines ∧ zugerechnetesVerschulden true g = g := by
  simp [zugerechnetesVerschulden]

/-- Beispiele zu § 1315: tüchtiger und nicht gefährlicher Gehilfe: Tatbestand nicht erfüllt; untüchtiger:
    Haftung; außerhalb der Eigenschaft: kein Tatbestand. -/
example :
    haftungBesorgungsgehilfe false false true = .keinTatbestand ∧
    haftungBesorgungsgehilfe true false true = .haftet ∧
    haftungBesorgungsgehilfe false true true = .haftet ∧
    haftungBesorgungsgehilfe true true false = .keinTatbestand := by
  decide

/-! ## Gebäude (§ 1319) -/

/-- § 1319: Einsturz oder Ablösung von Teilen eines Gebäudes oder Werkes verursacht Schaden; der
    Besitzer haftet, wenn das Ereignis die Folge der mangelhaften Beschaffenheit ist und er nicht
    beweist, dass er alle zur Abwendung der Gefahr erforderliche Sorgfalt angewendet hat. -/
def haftungGebaeude (einsturzOderAbloesung folgeDesMangels sorgfaltBewiesen : Bool) : Haftung :=
  if !(einsturzOderAbloesung && folgeDesMangels) then .keinTatbestand
  else if sorgfaltBewiesen then .entfaellt
  else .haftet

/-- Befund (§ 1319): Ohne Beweis der Sorgfalt haftet der Besitzer; mit Beweis nicht; ohne Mangel als
    Ursache kein Tatbestand. -/
theorem gebaeude_beweislast :
    haftungGebaeude true true false = .haftet ∧ haftungGebaeude true true true = .entfaellt ∧
    haftungGebaeude true false false = .keinTatbestand := by decide

/-! ## Wege (§ 1319a) -/

/-- § 1319a Abs 1: Der Halter des Weges haftet für einen mangelhaften Zustand nur bei Vorsatz oder
    grober Fahrlässigkeit (er selbst oder seine Leute); bei einer unerlaubten Benützung, deren
    Unerlaubtheit erkennbar war, kann sich der Geschädigte auf den Mangel nicht berufen.
    `mangelhaft`: Zustand nicht angemessen und zumutbar (§ 1319a Abs 2, unbestimmt, Parameter). -/
def haftungWegehalter (mangelhaft : Bool) (grad : Verschuldensgrad) (erkennbarUnerlaubt : Bool) :
    Haftung :=
  if !mangelhaft then .keinTatbestand
  else if erkennbarUnerlaubt then .entfaellt
  else if grad.mindestensGrob then .haftet
  else .entfaellt

/-- Befund (§ 1319a Abs 1): Bei bloß leichter Fahrlässigkeit haftet der Wegehalter nicht. -/
theorem wegehalter_leicht_haftet_nicht (erk : Bool) :
    haftungWegehalter true .leicht erk ≠ .haftet := by
  cases erk <;> decide

/-- Befund (§ 1319a Abs 1 Satz 2): Bei erkennbar unerlaubter Benützung haftet der Wegehalter nicht,
    auch nicht bei Vorsatz. -/
theorem unerlaubte_benuetzung_schliesst_aus (g : Verschuldensgrad) :
    haftungWegehalter true g true = .entfaellt := by
  simp [haftungWegehalter]

/-- Beispiele zu § 1319a: Mangel mit grober Fahrlässigkeit und erlaubter Benützung: Haftung; leicht:
    keine; ohne Mangel: kein Tatbestand. -/
example :
    haftungWegehalter true .grob false = .haftet ∧ haftungWegehalter true .vorsatz false = .haftet ∧
    haftungWegehalter true .leicht false = .entfaellt ∧
    haftungWegehalter false .vorsatz false = .keinTatbestand := by
  decide

/-- § 1319a Abs 3: Die Leute des Haftpflichtigen haften selbst ebenfalls nur bei Vorsatz oder grober
    Fahrlässigkeit. -/
def leuteHaften (g : Verschuldensgrad) : Bool := g.mindestensGrob

/-- Die Leute haften nach Abs 3 genau dann, wenn auch der Halter nach Abs 1 bei erlaubter Benützung
    und Mangel haften würde. -/
theorem leute_wie_halter (g : Verschuldensgrad) :
    leuteHaften g = true ↔ haftungWegehalter true g false = .haftet := by
  cases g <;> simp [leuteHaften, haftungWegehalter, Verschuldensgrad.mindestensGrob,
    Verschuldensgrad.rang]

/-! ## Tiere (§ 1320 Abs 1) -/

/-- Das Verhalten der Beteiligten bei einem Tierschaden (§ 1320 Abs 1). -/
structure Tierschaden where
  /-- Jemand wurde durch ein Tier beschädigt. -/
  beschaedigtDurchTier : Bool
  /-- Satz 1: Die Person hat das Tier dazu angetrieben, gereizt oder zu verwahren vernachlässigt. -/
  angetriebenGereiztOderVernachlaessigt : Bool
  /-- Satz 2: Die Person hält das Tier. -/
  istHalter : Bool
  /-- Satz 2: Der Halter beweist, dass er für die erforderliche Verwahrung oder Beaufsichtigung
      gesorgt hatte. Was erforderlich ist, ist unbestimmt (Parameter, siehe RS0030365). -/
  verwahrungBewiesen : Bool
  deriving DecidableEq, Repr

/-- § 1320 Abs 1 für eine bestimmte Person: Verantwortlich ist, wer das Tier angetrieben, gereizt oder
    zu verwahren vernachlässigt hat (Satz 1); der Halter, wenn er nicht beweist, dass er für die
    erforderliche Verwahrung oder Beaufsichtigung gesorgt hatte (Satz 2). -/
def haftungTier (t : Tierschaden) : Haftung :=
  if !t.beschaedigtDurchTier then .keinTatbestand
  else if t.angetriebenGereiztOderVernachlaessigt then .haftet
  else if t.istHalter then (if t.verwahrungBewiesen then .entfaellt else .haftet)
  else .keinTatbestand

/-- Befund (§ 1320 Abs 1 Satz 2): Der Halter, der nicht beweist, dass er für die erforderliche
    Verwahrung oder Beaufsichtigung gesorgt hatte, haftet, auch wenn ihn kein Verschulden trifft
    (RS0105089). -/
theorem halter_ohne_beweis_haftet :
    haftungTier ⟨true, false, true, false⟩ = .haftet ∧
    haftungTier ⟨true, false, true, true⟩ = .entfaellt := by
  decide

/-- Befund (§ 1320 Abs 1): Wer das Tier gereizt hat, haftet auch dann, wenn er nicht Halter ist; ein
    Nicht-Halter, der nichts getan hat, nicht. Ohne Tierschaden greift die Norm nicht. -/
theorem nicht_halter_nur_bei_satz_eins :
    haftungTier ⟨true, true, false, false⟩ = .haftet ∧
    haftungTier ⟨true, false, false, false⟩ = .keinTatbestand ∧
    haftungTier ⟨false, true, true, false⟩ = .keinTatbestand := by
  decide

/-- Befund (§ 1320 Abs 1): Entfällt die Haftung des Halters, so hat er die erforderliche Verwahrung
    bewiesen und das Tier nicht angetrieben, gereizt oder zu verwahren vernachlässigt (Satz 1). -/
theorem halter_entfaellt_nur_mit_beweis (a b : Bool) :
    haftungTier ⟨true, a, true, b⟩ = .entfaellt → a = false ∧ b = true := by
  cases a <;> cases b <;> simp [haftungTier]

end AustrianLawLean.ABGB.HaftungDritte

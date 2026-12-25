import AustrianLawLean.ZivMediatG.Eintragung

/-!
# Ausbildungseinrichtungen und Lehrgänge für Mediation (§§ 23 bis 28, 33 Abs 3 ZivMediatG)

Zivilrechts-Mediations-Gesetz (ZivMediatG), BGBl. I Nr. 29/2003, Gesetzesnummer 20002753. Fassung: RIS, geltende Fassung am
25. Dezember 2026, CC BY 4.0. § 23 (`NOR40041428`), § 24 (`NOR40041429`), § 25 (`NOR40041430`), § 26 (`NOR40041431`), § 27
(`NOR40041432`), § 28 (`NOR40041433`), § 33 (`NOR40240417`).

Zitate:
* **§ 24 Abs 2 ZivMediatG:** „Der Bewerber hat den Inhalt der Ausbildung, Anzahl und Qualifikation des Lehrpersonals und die Finanzierung der Einrichtung oder des Lehrgangs darzutun. Bei einer Ausbildungseinrichtung ist nachzuweisen, dass die Nachhaltigkeit der Ausbildungstätigkeit gewährleistet ist.“
* **§ 24 Abs 3 ZivMediatG:** „Ist auf Grund des Nachweises des Bewerbers das Erreichen der Ausbildungsziele sowie im Fall einer Ausbildungseinrichtung die Nachhaltigkeit ihrer Tätigkeit gewährleistet, so hat der Bundesminister für Justiz, erforderlichenfalls nach Befassung des Beirats, die Ausbildungseinrichtung oder den Lehrgang für die Dauer von längstens fünf Jahren in die Liste einzutragen.“
* **§ 25 Abs 1 Satz 1 und 2 ZivMediatG:** „Eine Ausbildungseinrichtung kann frühestens ein Jahr und spätestens drei Monate vor Ablauf der Eintragungsdauer schriftlich die Aufrechterhaltung der Eintragung für weitere zehn Jahre begehren. Sie bleibt bis zur Entscheidung über den fristgerecht gestellten Antrag in die Liste eingetragen.“
* **§ 25 Abs 2 Satz 1 ZivMediatG:** „Die Eintragung ist aufrechtzuerhalten, wenn sich aus den Berichten (§ 27) der Ausbildungseinrichtung ergibt, dass die Eignung weiter gewährleistet ist, und keine der Voraussetzungen nach § 28 vorliegt.“
* **§ 27 ZivMediatG:** „Zum Nachweis der Nachhaltigkeit der Tätigkeit haben die eingetragenen Ausbildungseinrichtungen dem Bundesminister für Justiz bis längstens 1. Juli eines jeden Jahres schriftlich über Umfang, Inhalt und Erfolg der Ausbildungstätigkeit des vergangenen Jahres zu berichten.“
* **§ 28 Abs 1 ZivMediatG:** „Der Bundesminister für Justiz hat, erforderlichenfalls nach Einholung eines Gutachtens des Beirats, mit Bescheid eine Ausbildungseinrichtung oder einen Lehrgang von der Liste zu streichen, wenn ihm zur Kenntnis gelangt, dass eine der Voraussetzungen der Eintragung weggefallen ist oder nicht bestanden hat, die Ausbildungsziele im Wesentlichen nicht erreicht werden, ausgestellte Zeugnisse wiederholt grobe Unrichtigkeiten enthalten, eine Ausbildungseinrichtung trotz Mahnung gegen ihre Berichtspflicht verstößt oder die Nachhaltigkeit ihrer Tätigkeit nicht gewährleistet ist.“
* **§ 28 Abs 2 ZivMediatG:** „Darüber hinaus ist eine Ausbildungseinrichtung oder ein Lehrgang im Fall eines Verzichts oder wegen Ablaufs der Frist (§ 25 Abs. 1) von der Liste zu streichen.“
* **§ 33 Abs 3 ZivMediatG:** „Der VI. Abschnitt tritt mit 1. Jänner 2004 in Kraft.“

## Geltungsbeginn

VI. Abschnitt seit 1. Jänner 2004 (§ 33 Abs 3), unveränderte Fassung.

## Lesarten

* **„Spätestens drei Monate vor Ablauf“** (§ 25 Abs 1): derselbe Wortlaut wie § 13 Abs 2; das Modell rechnet das Fenster mit
  derselben Funktion `ZivMediatG.Eintragung.antragRechtzeitigW` (freier Tag am letzten Tag: `offen`, siehe dort).
* **Nur Einrichtungen:** § 25 Abs 1 und § 27 nennen nur die Ausbildungseinrichtung. Ob ein Lehrgang die Aufrechterhaltung begehren kann
  oder berichten muss, sagt der Text nicht; das Modell gibt für Lehrgänge `none` (nicht geregelt), nicht `nein`.
  Ebenso `offen` bleibt, ob ein Antrag eines Lehrgangs die Streichung wegen Fristablaufs hindert (§ 28 Abs 2 verweist auch beim Lehrgang
  auf die „Frist (§ 25 Abs. 1)“).
* **§ 28 Abs 1, „eine Ausbildungseinrichtung … oder die Nachhaltigkeit ihrer Tätigkeit“:** Die Gründe Berichtspflicht und
  Nachhaltigkeit gelten nur für Einrichtungen; die ersten drei Gründe für beide.
* **Bericht „bis längstens 1. Juli“:** Fällt der Tag auf ein Wochenende, verschiebt sich das Ende nach § 33 Abs 2 AVG wie nach Art 5
  EuFrÜb auf den nächsten Werktag (`Fristende.rechtzeitigAvgOderArt5`; beide Regeln gehen am 1. Juli nie auseinander). Ob der Bericht über
  das Jahr der Eintragung für die volle Zeit zu erstatten ist, ist nicht geregelt.
* **Höchstdauer (§ 24 Abs 3):** Das Ende wird nach § 902 Abs 2 ABGB vom Tag der Eintragung gerechnet (wie bei § 13 Abs 1; **Lesart**).
* **Eingang des Berichts:** Gerechnet wird der Tag des Einlangens. Ob der Postlauf nach § 33 Abs 3 AVG nicht zählt (dann genügte die
  Aufgabe bis zum letzten Tag), ist nicht modelliert.
* **Aufrechterhaltung (§ 25 Abs 2):** „wenn“ nennt eine hinreichende Bedingung; liegt ein Streichungsgrund vor, ist nach § 28 ohnehin
  zu streichen (`nein`). Fehlt nur der Nachweis der Eignung aus den Berichten, sagt Satz 1 nichts: `offen`.

## Rechtsprechung

Abgefragt am 25. 12. 2026: VwGH und BVwG zu `ZivMediatG 2003` §§ 24, 25, 28 und BVwG zu § 29: keine Rechtssätze (0 Treffer).

## Befunde

* **Für Lehrgänge ist die Verlängerung nicht geregelt** (`lehrgang_nicht_geregelt`): § 24 Abs 3 trägt auch Lehrgänge „für die
  Dauer von längstens fünf Jahren“ ein, § 25 Abs 1 nennt für weitere zehn Jahre nur die Ausbildungseinrichtung.
* **Berichts- und Nachhaltigkeitsmängel streichen nur Einrichtungen** (`berichtsgrund_nur_einrichtung`).

## Nicht modelliert

* § 23 (Führung und elektronische Kundmachung der Liste, Ausnahme abgelaufener Einträge von der Kundmachung).
* § 26 (Zeugnisse): Ausstellungspflicht ohne Frist; unrichtige Zeugnisse sind Streichungsgrund (§ 28 Abs 1).
* § 28 Abs 3 (Evidenz) und die Befassung des Beirats (Abs 1, § 24 Abs 3, § 25 Abs 2 Satz 2).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 24, 25, 27, 28 ZivMediatG | `eintragung_einrichtung_gdw`, `dauer_grenzen_mediat`, `bericht_grenzen_mediat`, `berichtsgrund_nur_einrichtung`

namespace AustrianLawLean.ZivMediatG.Ausbildungseinrichtung

open Grundlagen Grundlagen.Wertung Grundlagen.Wertung.Wertung

/-- Einrichtung oder Lehrgang (§ 24 Abs 1). -/
inductive Art where
  | einrichtung
  | lehrgang
  deriving DecidableEq, Repr

/-! ## Eintragung (§ 24) -/

/-- Der Antrag auf Eintragung einer Einrichtung oder eines Lehrgangs. -/
structure Bewerbung where
  /-- Einrichtung oder Lehrgang. -/
  art : Art
  /-- § 24 Abs 1: schriftlicher Antrag. -/
  schriftlich : Bool
  /-- § 24 Abs 2 Satz 1: Inhalt, Lehrpersonal (Anzahl und Qualifikation) und Finanzierung sind dargetan. -/
  darlegungen : Bool
  /-- § 24 Abs 3: Das Erreichen der Ausbildungsziele ist auf Grund der Nachweise gewährleistet (Wertung). -/
  ausbildungsziele : Wertung := .offen
  /-- § 24 Abs 2 Satz 2 und Abs 3: Die Nachhaltigkeit ist gewährleistet (nur Einrichtung; Wertung). -/
  nachhaltigkeit : Wertung := .offen
  deriving DecidableEq, Repr

/-- § 24 Abs 3: Ist einzutragen? `nein` heißt Versagung mit Bescheid (Satz 2). Ohne schriftlichen Antrag und Darlegungen ist nichts
    gewährleistet. -/
def Bewerbung.eintragung (b : Bewerbung) : Wertung :=
  Wertung.und (Wertung.ofBool (b.schriftlich && b.darlegungen))
    (Wertung.und b.ausbildungsziele (if b.art = .einrichtung then b.nachhaltigkeit else .ja))

/-- **Einrichtung:** einzutragen genau dann, wenn Antrag, Darlegungen, Ausbildungsziele und Nachhaltigkeit feststehen. -/
theorem eintragung_einrichtung_gdw (b : Bewerbung) (h : b.art = .einrichtung) :
    b.eintragung = .ja ↔
      b.schriftlich = true ∧ b.darlegungen = true ∧ b.ausbildungsziele = .ja ∧ b.nachhaltigkeit = .ja := by
  obtain ⟨a, s, d, z, n⟩ := b
  subst h
  cases s <;> cases d <;> cases z <;> cases n <;> decide

/-- **Lehrgang:** Die Nachhaltigkeit zählt nicht. -/
theorem lehrgang_ohne_nachhaltigkeit (w : Wertung) :
    ({ art := .lehrgang, schriftlich := true, darlegungen := true, ausbildungsziele := .ja, nachhaltigkeit := w } : Bewerbung).eintragung
      = .ja := by cases w <;> decide

/-- Beispiele: Einrichtung mit offener Nachhaltigkeit offen, mit verneinter nein; ohne Darlegungen nein. -/
theorem eintragung_beispiele :
    ({ art := .einrichtung, schriftlich := true, darlegungen := true, ausbildungsziele := .ja } : Bewerbung).eintragung = .offen ∧
    ({ art := .einrichtung, schriftlich := true, darlegungen := true, ausbildungsziele := .ja, nachhaltigkeit := .nein } : Bewerbung).eintragung = .nein ∧
    ({ art := .einrichtung, schriftlich := true, darlegungen := false, ausbildungsziele := .ja, nachhaltigkeit := .ja } : Bewerbung).eintragung = .nein := by
  decide

/-- § 24 Abs 3: Ist eine Eintragung bis `ende`, begonnen am `beginn`, mit der Höchstdauer vereinbar? „längstens fünf Jahren“
    (Ende nach § 902 Abs 2 ABGB, `plusJahre`). `none`, wenn das Ende vor dem Beginn liegt (unmögliche Eingabe). -/
def dauerZulaessig (beginn ende : Datum) : Option Bool :=
  if Datum.lt ende beginn then none else some (Datum.le ende (Datum.plusJahre beginn 5))

/-- **Höchstdauer (beide Seiten):** Fünf Jahre sind zulässig, ein Tag mehr nicht, ein kürzeres Ende auch. -/
theorem dauer_grenzen_mediat :
    dauerZulaessig ⟨2026, 3, 1⟩ ⟨2031, 3, 1⟩ = some true ∧ dauerZulaessig ⟨2026, 3, 1⟩ ⟨2031, 3, 2⟩ = some false ∧
    dauerZulaessig ⟨2026, 3, 1⟩ ⟨2028, 1, 1⟩ = some true ∧ dauerZulaessig ⟨2028, 2, 29⟩ ⟨2033, 2, 28⟩ = some true ∧
    dauerZulaessig ⟨2026, 3, 1⟩ ⟨2026, 2, 28⟩ = none ∧ dauerZulaessig ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ = some true := by decide

/-! ## Aufrechterhaltung (§ 25) -/

/-- § 25 Abs 1: Ist der Antrag auf weitere zehn Jahre rechtzeitig? `none` für Lehrgänge (§ 25 nennt nur Einrichtungen). -/
def antragRechtzeitig (art : Art) (ende antrag : Datum) : Option Wertung :=
  match art with
  | .einrichtung => some (ZivMediatG.Eintragung.antragRechtzeitigW ende antrag)
  | .lehrgang => none

/-- Lehrgänge sind von § 25 Abs 1 nicht erfasst (ausgewiesen: folgt aus der Definition). -/
theorem lehrgang_nicht_geregelt (ende antrag : Datum) : antragRechtzeitig .lehrgang ende antrag = none := rfl

/-- **Fenster (beide Seiten):** Endet die Eintragung am 15. 6. 2032, ist ein Antrag am 15. 6. 2031 und am 15. 3. 2032 (Montag)
    rechtzeitig, am 14. 6. 2031 zu früh und am 16. 3. 2032 zu spät. -/
theorem fenster_beispiele_mediat :
    antragRechtzeitig .einrichtung ⟨2032, 6, 15⟩ ⟨2031, 6, 15⟩ = some .ja ∧
    antragRechtzeitig .einrichtung ⟨2032, 6, 15⟩ ⟨2032, 3, 15⟩ = some .ja ∧
    antragRechtzeitig .einrichtung ⟨2032, 6, 15⟩ ⟨2031, 6, 14⟩ = some .nein ∧
    antragRechtzeitig .einrichtung ⟨2032, 6, 15⟩ ⟨2032, 3, 16⟩ = some .nein := by decide +kernel

/-! ## Streichung (§ 28) -/

/-- Die Lage einer eingetragenen Einrichtung oder eines Lehrgangs, soweit § 28 an sie anknüpft. -/
structure Lage where
  /-- Einrichtung oder Lehrgang. -/
  art : Art
  /-- Abs 1: eine Voraussetzung der Eintragung ist weggefallen oder hat nicht bestanden (Wertung). -/
  voraussetzungWeg : Wertung := .offen
  /-- Abs 1: die Ausbildungsziele werden im Wesentlichen nicht erreicht (Wertung). -/
  zieleVerfehlt : Wertung := .offen
  /-- Abs 1: ausgestellte Zeugnisse enthalten wiederholt grobe Unrichtigkeiten (Wertung). -/
  zeugnisseUnrichtig : Wertung := .offen
  /-- Abs 1: Verstoß gegen die Berichtspflicht trotz Mahnung (nur Einrichtung; Tatsache). -/
  berichtTrotzMahnung : Bool
  /-- Abs 1: Die Nachhaltigkeit ist nicht gewährleistet (nur Einrichtung; Wertung). -/
  nachhaltigkeitFehlt : Wertung := .offen
  deriving DecidableEq, Repr

/-- § 28 Abs 1: Ist mit Bescheid zu streichen? Kleene-`oder` der Gründe; die beiden letzten nur bei Einrichtungen. -/
def Lage.streichungAbs1 (l : Lage) : Wertung :=
  Wertung.oder l.voraussetzungWeg
    (Wertung.oder l.zieleVerfehlt
      (Wertung.oder l.zeugnisseUnrichtig
        (if l.art = .einrichtung then Wertung.oder (Wertung.ofBool l.berichtTrotzMahnung) l.nachhaltigkeitFehlt else .nein)))

/-- § 28 Abs 2: Ist wegen Verzichts oder Ablaufs der Frist zu streichen? Der Ablauf ist der Tag nach dem Ende. Ein fristgerecht
    gestellter, noch nicht entschiedener Antrag auf Aufrechterhaltung hält die Einrichtung in der Liste (§ 25 Abs 1 Satz 2). Für den
    Lehrgang ist das `offen`: § 25 Abs 1 nennt nur die Einrichtung, § 28 Abs 2 spricht aber auch beim Lehrgang vom „Ablaufs der
    Frist (§ 25 Abs. 1)“. -/
def streichungAbs2 (art : Art) (verzicht : Bool) (ende stichtag : Datum) (fristgerechterAntragUnentschieden : Bool) : Wertung :=
  if verzicht then .ja
  else if !Datum.lt ende stichtag then .nein
  else if !fristgerechterAntragUnentschieden then .ja
  else match art with
    | .einrichtung => .nein
    | .lehrgang => .offen

/-- Eine unbeanstandete Lage (alle Gründe verneint). -/
def sauber (a : Art) : Lage :=
  { art := a, voraussetzungWeg := .nein, zieleVerfehlt := .nein, zeugnisseUnrichtig := .nein,
    berichtTrotzMahnung := false, nachhaltigkeitFehlt := .nein }

/-- **Berichts- und Nachhaltigkeitsmängel** streichen die Einrichtung, nicht den Lehrgang. -/
theorem berichtsgrund_nur_einrichtung :
    { sauber .einrichtung with berichtTrotzMahnung := true }.streichungAbs1 = .ja ∧
    { sauber .lehrgang with berichtTrotzMahnung := true }.streichungAbs1 = .nein ∧
    { sauber .einrichtung with nachhaltigkeitFehlt := .ja }.streichungAbs1 = .ja ∧
    { sauber .lehrgang with nachhaltigkeitFehlt := .ja }.streichungAbs1 = .nein := by decide

/-- Die anderen Gründe gelten für beide, und ein festgestellter Grund schlägt einen offenen. -/
theorem gruende_beide :
    (∀ a : Art, (sauber a).streichungAbs1 = .nein ∧ { sauber a with voraussetzungWeg := .ja }.streichungAbs1 = .ja ∧
      { sauber a with zieleVerfehlt := .ja }.streichungAbs1 = .ja ∧ { sauber a with zeugnisseUnrichtig := .ja }.streichungAbs1 = .ja ∧
      { sauber a with zieleVerfehlt := .offen }.streichungAbs1 = .offen) ∧
    { sauber .lehrgang with voraussetzungWeg := .offen, zeugnisseUnrichtig := .ja }.streichungAbs1 = .ja := by
  refine ⟨fun a => ?_, by decide⟩
  cases a <;> decide

/-- **Ablauf (beide Seiten):** Am letzten Tag ist nicht zu streichen, am Tag danach schon; ein anhängiger Antrag hält die
    Einrichtung, beim Lehrgang bleibt es offen; der Verzicht streicht immer. -/
theorem ablauf_grenzen_mediat :
    streichungAbs2 .einrichtung false ⟨2031, 3, 1⟩ ⟨2031, 3, 1⟩ false = .nein ∧
    streichungAbs2 .einrichtung false ⟨2031, 3, 1⟩ ⟨2031, 3, 2⟩ false = .ja ∧
    streichungAbs2 .einrichtung false ⟨2031, 3, 1⟩ ⟨2031, 3, 2⟩ true = .nein ∧
    streichungAbs2 .lehrgang false ⟨2031, 3, 1⟩ ⟨2031, 3, 2⟩ true = .offen ∧
    streichungAbs2 .lehrgang false ⟨2031, 3, 1⟩ ⟨2031, 3, 2⟩ false = .ja ∧
    streichungAbs2 .einrichtung true ⟨2031, 3, 1⟩ ⟨2026, 1, 1⟩ true = .ja := by decide

/-- § 25 Abs 2: Ist die Eintragung einer Einrichtung aufrechtzuerhalten? `ja`, wenn die Berichte die Eignung belegen und kein Grund
    nach § 28 vorliegt und die Aufrechterhaltung schriftlich und rechtzeitig begehrt ist (`begehren`, § 25 Abs 1); `nein`, wenn ein
    Grund nach § 28 Abs 1 feststeht, verzichtet wurde (§ 28 Abs 2) oder ein solches Begehren fehlt; sonst `offen`. Für Lehrgänge
    `none` (§ 25 nennt sie nicht). -/
def Lage.aufrechterhaltung (l : Lage) (eignungAusBerichten begehren : Wertung) (verzicht : Bool) : Option Wertung :=
  if l.art = .lehrgang then none
  else if l.streichungAbs1 = .ja || verzicht || begehren = .nein then some .nein
  else if Wertung.und begehren (Wertung.und eignungAusBerichten (Wertung.nicht l.streichungAbs1)) = .ja then some .ja
  else some .offen

theorem aufrechterhaltung_faelle :
    (sauber .einrichtung).aufrechterhaltung .ja .ja false = some .ja ∧
    (sauber .einrichtung).aufrechterhaltung .nein .ja false = some .offen ∧
    (sauber .einrichtung).aufrechterhaltung .offen .ja false = some .offen ∧
    (sauber .einrichtung).aufrechterhaltung .ja .offen false = some .offen ∧
    (sauber .einrichtung).aufrechterhaltung .ja .nein false = some .nein ∧
    (sauber .einrichtung).aufrechterhaltung .ja .ja true = some .nein ∧
    { sauber .einrichtung with zieleVerfehlt := .ja }.aufrechterhaltung .ja .ja false = some .nein ∧
    { sauber .einrichtung with zieleVerfehlt := .offen }.aufrechterhaltung .ja .ja false = some .offen ∧
    (sauber .lehrgang).aufrechterhaltung .ja .ja false = none := by decide

/-! ## Jahresbericht (§ 27) -/

/-- § 27: Ist der Bericht über das Jahr `jahr` am `eingang` rechtzeitig? Frist: 1. Juli des Folgejahres, an freien Tagen verschoben.
    `eingang` ist der Tag des Einlangens (der Postlauf nach § 33 Abs 3 AVG ist nicht modelliert). `none` für Lehrgänge (§ 27 nennt nur
    die Ausbildungseinrichtung) und für Jahre vor 2004 (der VI. Abschnitt gilt seit 1. Jänner 2004). -/
def berichtRechtzeitig (art : Art) (jahr : Nat) (eingang : Datum) : Option Wertung :=
  if art = .lehrgang ∨ jahr < 2004 then none else some (Fristende.rechtzeitigAvgOderArt5 ⟨jahr + 1, 7, 1⟩ eingang)

/-- **Grenzen (beide Seiten):** Für das Jahr 2025 ist der 1. 7. 2026 (Mittwoch) rechtzeitig, der 2. 7. zu spät. Der 1. 7. 2029 ist
    ein Sonntag: am Montag, 2. 7., noch rechtzeitig, am 3. 7. zu spät. -/
theorem bericht_grenzen_mediat :
    berichtRechtzeitig .einrichtung 2025 ⟨2026, 7, 1⟩ = some .ja ∧ berichtRechtzeitig .einrichtung 2025 ⟨2026, 7, 2⟩ = some .nein ∧
    berichtRechtzeitig .einrichtung 2028 ⟨2029, 7, 2⟩ = some .ja ∧ berichtRechtzeitig .einrichtung 2028 ⟨2029, 7, 3⟩ = some .nein ∧
    berichtRechtzeitig .einrichtung 2003 ⟨2004, 7, 1⟩ = none ∧ berichtRechtzeitig .einrichtung 2004 ⟨2005, 7, 1⟩ = some .ja ∧
    berichtRechtzeitig .lehrgang 2025 ⟨2026, 7, 1⟩ = none := by decide +kernel

end AustrianLawLean.ZivMediatG.Ausbildungseinrichtung

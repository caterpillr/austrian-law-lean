import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Salzburg: Wettunternehmergesetz, Ausschlussgründe der Zuverlässigkeit (§ 7)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Salzburg, Gesetzesnummer 20001086, geltende Fassung am 29. Dezember 2026.
Dokumentnummer: § 7 LSB40022694 (ab 2. August 2019).

Zitate (wörtlich, gekürzt mit …):
* **§ 7 Abs 1** (LSB40022694): „Die erforderliche Zuverlässigkeit ist nicht gegeben, wenn der Betreffende“
* **§ 7 Abs 1 Z 1** (LSB40022694): „von einem ordentlichen Gericht zu einer Freiheitsstrafe von mehr als drei Monaten oder zu einer
  Geldstrafe von mehr als 180 Tagessätzen verurteilt worden ist und die Verurteilung weder getilgt ist noch der Beschränkung der
  Auskunft aus dem Strafregister (§ 6 des Tilgungsgesetzes 1972) unterliegt;“
* **§ 7 Abs 1 Z 3** (LSB40022694): „über ihn wegen eines solchen Finanzvergehens eine Geldstrafe von mehr als 800 Euro oder neben
  einer Geldstrafe eine Freiheitsstrafe verhängt wurde und wenn seit der Bestrafung noch nicht fünf Jahre vergangen sind“
* **§ 7 Abs 1 Z 4** (LSB40022694): „mehr als einmal von einer inländischen Behörde oder einem Verwaltungsgericht wegen Übertretungen
  von jugendschutzrechtlichen Bestimmungen bestraft worden ist;“
* **§ 7 Abs 1 Z 7** (LSB40022694): „gemäß § 34 Abs 2 Z 3 oder von einer zuständigen Behörde bzw Verwaltungsgericht eines anderen
  Bundeslandes wegen einer Übertretung von vergleichbaren Bestimmungen zur Verhinderung von Geldwäsche und Terrorismusbekämpfung
  bestraft wurde;“
* **§ 7 Abs 2** (LSB40022694): „Die erforderliche Zuverlässigkeit ist ferner nicht gegeben, wenn der Betreffende von einem
  ausländischen Gericht oder einer ausländischen Behörde verurteilt oder bestraft worden ist und diese Verurteilung oder Bestrafung
  angesichts ihrer Höhe oder des zugrunde liegenden Delikts einer Verurteilung oder Bestrafung nach Abs 1 Z 1 bis 8 oder 9
  entspricht.“

## Lesarten

* **§ 7 als hinreichende Gründe.** Der Text nennt, wann die Zuverlässigkeit nicht gegeben ist. Das Modell gibt darum nur an, ob
  ein Grund des § 7 vorliegt; `nein` heißt ‚kein Grund nach § 7‘, nicht ‚zuverlässig‘.
* **Z 1, beide Strafarten nebeneinander.** Der Text nennt Freiheitsstrafe **oder** Geldstrafe mit je eigener Grenze. Sind beide
  verhängt und überschreitet keine für sich die Grenze, sagt er nicht, ob zusammengerechnet wird: `offen`.
* **Z 3, fünf Jahre.** „noch nicht fünf Jahre vergangen“ zählt ab dem Tag der Bestrafung: vor dem fünften Jahrestag läuft die
  Frist, ab dem Tag danach nicht mehr; am Jahrestag selbst bleibt es `offen`. Ob „Bestrafung“ den Tag der Verhängung oder der
  Rechtskraft meint, ist Sache der Eingabe.
* **Z 4 und 5, getilgte Verwaltungsstrafen.** „mehr als einmal … bestraft worden ist“ nennt keine Frist. Sind mindestens zwei
  Bestrafungen nicht getilgt, ist der Grund erfüllt. Wird die zweite Bestrafung erst mit getilgten erreicht, ist die Antwort
  `offen`: Ob getilgte Verwaltungsstrafen hier noch zählen, sagt der Text nicht.
* **Ausländische und inländische Bestrafungen zusammen.** § 7 Abs 2 sagt nicht, ob eine ausländische und eine inländische
  Bestrafung zusammen „mehr als einmal“ ergeben. Das Modell zählt sie nicht zusammen; wer so einen Fall hat, gibt
  `auslandEntsprechend := .offen` ein.
* **Z 9, „innerhalb der letzten fünf Jahre“.** Die fünf Jahre beziehen sich auf das Verhalten. Am fünften Jahrestag bleibt es
  `offen`.

## Geltungsbeginn

§ 7 gilt in dieser Fassung seit 2. August 2019 (LGBl Nr 47/2019, § 39 Abs 1). Die Fassung davor (LSB40019366, ab 1. Juni 2017)
war anders aufgebaut (nur Z 1 bis 4; Z 4 fasste Jugendschutz-, wettrechtliche Übertretungen und das Glücksspielgesetz
zusammen) und ist nicht modelliert: Für einen Stichtag vor dem 2. August 2019 gibt `ausschlussgrund` den Wert `offen` aus.

## Befunde

* **Eine Freiheitsstrafe von genau drei Monaten und eine Geldstrafe von genau 180 Tagessätzen schließen je für sich nicht aus**
  (§ 7 Abs 1 Z 1).
* **Eine einzige Verurteilung wegen § 168 StGB schließt unabhängig von der Strafhöhe aus, solange sie nicht getilgt ist**
  (§ 7 Abs 1 Z 2).

## Rechtsprechung

Zu § 7 ist keine Entscheidung gefunden (RIS, VwGH und LVwG, Normsuche und Volltextsuche, Abfragen vom 30. Dezember 2026).

## Nicht modelliert

* § 7 Abs 1 Z 10, Dauer der Maßnahme nach § 34 Abs 5: nur als Wertung `abberufungWirkt`.
* § 7 Abs 2 Satz 2 (Fiktion der Anwendbarkeit des Tilgungsgesetzes): liegt in der Eingabe `getilgt` der ausländischen
  Verurteilung.
* Die Tilgung selbst (Tilgungsgesetz 1972) ist Eingabe.
* @nicht-modelliert 20001086/p7/abs2/satz2: Fiktion zur Tilgung ausländischer Entscheidungen; liegt in der Eingabe `auslandEntsprechend`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 7 S.WuG | `slbg_zuverlaessigkeit_grenze_z1`, `slbg_zuverlaessigkeit_eingriff_reicht`

namespace AustrianLawLean.SlbgWettUG

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen

/-- Beginn der geprüften Fassung des § 7 (LSB40022694). -/
def fassung7Beginn : Datum := ⟨2019, 8, 2⟩

/-- Verurteilung durch ein ordentliches Gericht (§ 7 Abs 1 Z 1). Die Freiheitsstrafe ist in Monaten und zusätzlichen Tagen
    angegeben. -/
structure Verurteilung where
  freiheitsstrafeMonate : Nat
  freiheitsstrafeZusatzTage : Nat
  tagessaetze : Nat
  getilgt : Wertung
  auskunftBeschraenkt : Wertung

/-- „mehr als drei Monaten“ (§ 7 Abs 1 Z 1). -/
def Verurteilung.ueberDreiMonate (v : Verurteilung) : Bool :=
  decide (3 < v.freiheitsstrafeMonate) || (decide (v.freiheitsstrafeMonate = 3) && decide (0 < v.freiheitsstrafeZusatzTage))

/-- @key 20001086/p7/abs1/z1
    § 7 Abs 1 Z 1: Erreicht die Strafe die Grenze, zählt sie, solange sie weder getilgt noch von der Auskunft ausgenommen
    ist. Zwei Strafarten unter ihren Grenzen sind `offen`. -/
def grundZ1 (v : Verurteilung) : Wertung :=
  let hoehe : Wertung :=
    if v.ueberDreiMonate || decide (180 < v.tagessaetze) then .ja
    else if (decide (0 < v.freiheitsstrafeMonate) || decide (0 < v.freiheitsstrafeZusatzTage)) && decide (0 < v.tagessaetze) then .offen
    else .nein
  Wertung.und hoehe (Wertung.und (Wertung.nicht v.getilgt) (Wertung.nicht v.auskunftBeschraenkt))

/-- Bestrafung wegen eines Finanzvergehens nach § 7 Abs 1 Z 3. Beträge in Euro-Cent. -/
structure Finanzstrafe where
  genanntesVergehen : Wertung
  geldstrafeCent : Nat
  freiheitsstrafeDaneben : Bool
  bestraftAm : Datum

/-- Läuft die Fünfjahresfrist ab `beginn` am `stichtag` noch? Am fünften Jahrestag `offen`. -/
def innerhalbFuenfJahren (beginn stichtag : Datum) : Wertung :=
  if Datum.lt stichtag (Datum.plusJahre beginn 5) then .ja
  else if Datum.lt (Datum.plusJahre beginn 5) stichtag then .nein
  else .offen

/-- @key 20001086/p7/abs1/z3
    § 7 Abs 1 Z 3: Geldstrafe über 800 Euro, oder Freiheitsstrafe neben einer Geldstrafe, und noch keine fünf Jahre. -/
def grundZ3 (s : Finanzstrafe) (stichtag : Datum) : Wertung :=
  let hoehe : Wertung :=
    Wertung.ofBool (decide (80000 < s.geldstrafeCent) || (s.freiheitsstrafeDaneben && decide (0 < s.geldstrafeCent)))
  Wertung.und s.genanntesVergehen (Wertung.und hoehe (innerhalbFuenfJahren s.bestraftAm stichtag))

/-- @key 20001086/p7/abs1/z4
    @key 20001086/p7/abs1/z5
    § 7 Abs 1 Z 4 und 5: „mehr als einmal … bestraft“. -/
def grundMehrfach (ungetilgt getilgt : Nat) : Wertung :=
  if 2 ≤ ungetilgt then .ja else if 2 ≤ ungetilgt + getilgt then .offen else .nein

/-- § 7 Abs 1 Z 9: Verhalten als Entscheidungsträger innerhalb der letzten fünf Jahre, für das die juristische Person bestraft
    wurde. -/
structure VerbandsVerhalten where
  /-- @key 20001086/p7/abs1/z9
    Entscheidungsträger im Sinn des § 34b Abs 1 Z 2 -/
  alsEntscheidungstraeger : Wertung
  verbandBestraft : Wertung
  verhaltenAm : Datum

def grundZ9 (v : VerbandsVerhalten) (stichtag : Datum) : Wertung :=
  Wertung.und v.alsEntscheidungstraeger (Wertung.und v.verbandBestraft (innerhalbFuenfJahren v.verhaltenAm stichtag))

/-- Die Tatsachen zu einer Person nach § 7 Abs 1 und 2. Verurteilungen und Bestrafungen stehen als Listen, weil jede einzelne
    den Grund erfüllen kann. Was nicht vorliegt, wird ausdrücklich als `[]`, `0` oder `.nein` angegeben. -/
structure Vorleben where
  /-- Z 1 -/
  verurteilungen : List Verurteilung
  /-- Z 2: je Verurteilung wegen § 168 StGB ein Eintrag: Ist sie getilgt? -/
  glueckspielGetilgt : List Wertung
  /-- Z 3 -/
  finanzstrafen : List Finanzstrafe
  /-- Z 4 -/
  jugendschutzUngetilgt : Nat
  jugendschutzGetilgt : Nat
  /-- Z 5: Übertretungen wettrechtlicher Bestimmungen **und** solcher des Glücksspielgesetzes, zusammen gezählt, ohne die
      Bestrafungen nach § 34 Abs 2 Z 3 und vergleichbaren Bestimmungen -/
  wettrechtUngetilgt : Nat
  wettrechtGetilgt : Nat
  /-- Z 6: Gewerbe-, Wirtschaftstreuhand-, Bilanzbuchhaltungs- oder Finanzmarkt-Geldwäscherecht -/
  geldwaescheBerufsstrafe : Wertung
  /-- Z 7 -/
  wettGeldwaescheStrafe : Wertung
  /-- Z 8: je Bestrafung nach §§ 165, 278a bis 278d StGB ein Eintrag: Ist sie getilgt? -/
  geldwaescheGetilgt : List Wertung
  /-- Z 9 -/
  verbandsVerhalten : List VerbandsVerhalten
  /-- Z 10: Abberufung oder Funktionsverbot nach § 34 Abs 5, noch in Kraft -/
  abberufungWirkt : Wertung
  /-- § 7 Abs 2: ausländische Verurteilung, die einem Fall des Abs 1 Z 1 bis 9 entspricht (mit Tilgung) -/
  auslandEntsprechend : Wertung

/-- Liegt nach mindestens einem Eintrag ein Grund vor? Ohne Eintrag `nein`. -/
def irgendeiner (l : List Wertung) : Wertung := l.foldr Wertung.oder .nein

/-- Ein einziger Eintrag mit `ja` genügt. -/
theorem irgendeiner_ja (l : List Wertung) (h : Wertung.ja ∈ l) : irgendeiner l = .ja := by
  induction l with
  | nil => cases h
  | cons x xs ih =>
    have oder_ja : ∀ y : Wertung, Wertung.oder y .ja = .ja := by intro y; cases y <;> rfl
    rcases List.mem_cons.mp h with h | h
    · subst h; rfl
    · show Wertung.oder x (irgendeiner xs) = .ja
      rw [ih h, oder_ja]

/-- @key 20001086/p7/abs1/z2
    @key 20001086/p7/abs1/z6
    @key 20001086/p7/abs1/z7
    @key 20001086/p7/abs1/z8
    @key 20001086/p7/abs1/z10
    @key 20001086/p7/abs2/satz1
    Die Gründe des § 7 ohne Fassungsprüfung: Liegt einer vor, ist die Antwort `ja`. -/
def gruende (p : Vorleben) (stichtag : Datum) : Wertung :=
  [ irgendeiner (p.verurteilungen.map grundZ1),
    irgendeiner (p.glueckspielGetilgt.map Wertung.nicht),
    irgendeiner (p.finanzstrafen.map (grundZ3 · stichtag)),
    grundMehrfach p.jugendschutzUngetilgt p.jugendschutzGetilgt,
    grundMehrfach p.wettrechtUngetilgt p.wettrechtGetilgt,
    p.geldwaescheBerufsstrafe,
    p.wettGeldwaescheStrafe,
    irgendeiner (p.geldwaescheGetilgt.map Wertung.nicht),
    irgendeiner (p.verbandsVerhalten.map (grundZ9 · stichtag)),
    p.abberufungWirkt,
    p.auslandEntsprechend ].foldr Wertung.oder .nein

/-- @key 20001086/p7/abs1/satz1
    § 7: Liegt am `stichtag` ein Ausschlussgrund vor? Vor dem 2. August 2019 `offen`. -/
def ausschlussgrund (p : Vorleben) (stichtag : Datum) : Wertung :=
  if Datum.lt stichtag fassung7Beginn then .offen else gruende p stichtag

/-- Eine unbescholtene Person. -/
def musterVorleben : Vorleben :=
  { verurteilungen := [], glueckspielGetilgt := [], finanzstrafen := [],
    jugendschutzUngetilgt := 0, jugendschutzGetilgt := 0, wettrechtUngetilgt := 0, wettrechtGetilgt := 0,
    geldwaescheBerufsstrafe := .nein, wettGeldwaescheStrafe := .nein, geldwaescheGetilgt := [], verbandsVerhalten := [], abberufungWirkt := .nein, auslandEntsprechend := .nein }

/-- Ohne jeden Eintrag liegt kein Ausschlussgrund vor. -/
example : ausschlussgrund musterVorleben ⟨2026, 12, 30⟩ = .nein := by decide

/-- § 7 Abs 1 Z 1: Genau drei Monate und genau 180 Tagessätze liegen nicht über der Grenze, ein Tag oder ein Tagessatz mehr
    schon (ungetilgt, Auskunft nicht beschränkt). -/
theorem slbg_zuverlaessigkeit_grenze_z1 :
    grundZ1 ⟨3, 0, 0, .nein, .nein⟩ = .nein ∧ grundZ1 ⟨3, 1, 0, .nein, .nein⟩ = .ja ∧
    grundZ1 ⟨0, 0, 180, .nein, .nein⟩ = .nein ∧ grundZ1 ⟨0, 0, 181, .nein, .nein⟩ = .ja ∧
    grundZ1 ⟨2, 0, 100, .nein, .nein⟩ = .offen := by
  decide

/-- Eine getilgte oder von der Auskunft ausgenommene Verurteilung zählt nach Z 1 nie, wie hoch die Strafe auch war. -/
theorem slbg_zuverlaessigkeit_getilgt_zaehlt_nicht (m t s : Nat) (a : Wertung) :
    grundZ1 ⟨m, t, s, .ja, a⟩ = .nein ∧ grundZ1 ⟨m, t, s, a, .ja⟩ = .nein := by
  have und_nein : ∀ x : Wertung, Wertung.und x .nein = .nein := by intro x; cases x <;> rfl
  have innen1 : Wertung.und (Wertung.nicht .ja) (Wertung.nicht a) = .nein := by cases a <;> rfl
  have innen2 : Wertung.und (Wertung.nicht a) (Wertung.nicht .ja) = .nein := by cases a <;> rfl
  constructor
  · simp only [grundZ1, innen1, und_nein]
  · simp only [grundZ1, innen2, und_nein]

example : grundZ1 ⟨24, 0, 0, .ja, .nein⟩ = .nein := (slbg_zuverlaessigkeit_getilgt_zaehlt_nicht 24 0 0 .nein).1

/-- § 7 Abs 1 Z 2: Eine ungetilgte Verurteilung wegen § 168 StGB genügt, gleichgültig, wie viele getilgte daneben stehen und was
    sonst vorliegt. -/
theorem slbg_zuverlaessigkeit_eingriff_reicht (p : Vorleben) (stichtag : Datum)
    (hf : Datum.lt stichtag fassung7Beginn = false) (h : Wertung.nein ∈ p.glueckspielGetilgt) :
    ausschlussgrund p stichtag = .ja := by
  have oder_ja : ∀ x : Wertung, Wertung.oder x .ja = .ja := by intro x; cases x <;> rfl
  have ja_oder : ∀ x : Wertung, Wertung.oder .ja x = .ja := by intro x; cases x <;> rfl
  have h2 : irgendeiner (p.glueckspielGetilgt.map Wertung.nicht) = .ja :=
    irgendeiner_ja _ (List.mem_map.mpr ⟨.nein, h, rfl⟩)
  unfold ausschlussgrund gruende
  rw [hf, h2]
  simp only [Bool.false_eq_true, ite_false, List.foldr, ja_oder, oder_ja]

example : ausschlussgrund { musterVorleben with glueckspielGetilgt := [.ja, .nein] } ⟨2026, 12, 30⟩ = .ja :=
  slbg_zuverlaessigkeit_eingriff_reicht _ _ (by decide) (by decide)

/-- Eine getilgte Verurteilung verdeckt eine ungetilgte daneben nicht (§ 7 Abs 1 Z 1). -/
theorem slbg_zuverlaessigkeit_getilgt_verdeckt_nicht :
    ausschlussgrund { musterVorleben with verurteilungen := [⟨48, 0, 0, .ja, .nein⟩, ⟨12, 0, 0, .nein, .nein⟩] }
      ⟨2026, 12, 30⟩ = .ja := by
  decide

/-- § 7 Abs 1 Z 3: 800 Euro Geldstrafe genügen nicht, ein Cent mehr genügt; eine Freiheitsstrafe neben einer kleinen Geldstrafe
    genügt. -/
theorem slbg_zuverlaessigkeit_finanzstrafe_grenze :
    grundZ3 ⟨.ja, 80000, false, ⟨2025, 3, 10⟩⟩ ⟨2026, 12, 30⟩ = .nein ∧
    grundZ3 ⟨.ja, 80001, false, ⟨2025, 3, 10⟩⟩ ⟨2026, 12, 30⟩ = .ja ∧
    grundZ3 ⟨.ja, 100, true, ⟨2025, 3, 10⟩⟩ ⟨2026, 12, 30⟩ = .ja := by
  decide

/-- Die fünf Jahre des § 7 Abs 1 Z 3: am Vortag des Jahrestags läuft die Frist, am Jahrestag ist es offen, danach nicht mehr. -/
theorem slbg_zuverlaessigkeit_fuenf_jahre :
    innerhalbFuenfJahren ⟨2021, 12, 30⟩ ⟨2026, 12, 29⟩ = .ja ∧
    innerhalbFuenfJahren ⟨2021, 12, 30⟩ ⟨2026, 12, 30⟩ = .offen ∧
    innerhalbFuenfJahren ⟨2021, 12, 30⟩ ⟨2026, 12, 31⟩ = .nein := by
  decide

/-- § 7 Abs 1 Z 4 und 5: Eine einzige Bestrafung genügt nicht, zwei ungetilgte genügen immer. -/
theorem slbg_zuverlaessigkeit_mehr_als_einmal (g : Nat) :
    grundMehrfach 1 0 = .nein ∧ grundMehrfach 0 1 = .nein ∧ grundMehrfach 2 g = .ja ∧ grundMehrfach 1 1 = .offen := by
  refine ⟨by decide, by decide, by simp [grundMehrfach], by decide⟩

example : grundMehrfach 2 3 = .ja := (slbg_zuverlaessigkeit_mehr_als_einmal 3).2.2.1

/-- Vor der geprüften Fassung sagt das Modell nichts (§ 39 Abs 1). -/
theorem slbg_zuverlaessigkeit_vor_fassung (p : Vorleben) :
    ausschlussgrund p ⟨2019, 8, 1⟩ = .offen := by
  have h : Datum.lt ⟨2019, 8, 1⟩ fassung7Beginn = true := by decide
  unfold ausschlussgrund; rw [h]; rfl

example : ausschlussgrund musterVorleben ⟨2019, 8, 1⟩ = .offen := slbg_zuverlaessigkeit_vor_fassung _

/-- Nicht-Leerheit: Finanzstrafe, Verbandsverhalten und Jugendschutz erreichen ihre Ausgänge. -/
example : ausschlussgrund { musterVorleben with verbandsVerhalten := [⟨.ja, .ja, ⟨2023, 1, 5⟩⟩] } ⟨2026, 12, 30⟩ = .ja ∧
    ausschlussgrund { musterVorleben with jugendschutzUngetilgt := 1, jugendschutzGetilgt := 1 } ⟨2026, 12, 30⟩ = .offen ∧
    ausschlussgrund { musterVorleben with finanzstrafen := [⟨.ja, 500000, false, ⟨2019, 5, 2⟩⟩] } ⟨2026, 12, 30⟩ = .nein := by
  decide

end AustrianLawLean.SlbgWettUG

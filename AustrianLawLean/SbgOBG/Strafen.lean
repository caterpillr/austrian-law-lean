import AustrianLawLean.Ortsbild.Verjaehrung
import AustrianLawLean.SbgOBG.Bewilligung
import AustrianLawLean.Grundlagen.Wertung

/-!
# Salzburger Ortsbildschutzgesetz 1999: Strafen und Verjährung (§ 37)

Fassung: RIS, Landesrecht Salzburg, Gesetzesnummer 20000004, abgerufen am 16. Dezember 2026; § 37 `LSB40009893`, § 39
`LSB40000221` (abgerufen am 23. Dezember 2026).

**Geltungsbeginn:** wie `SbgOBG.Bewilligung.geltungsbeginn` (1. August 2025). Maßgeblich ist der Tag, an dem das Verhalten
endet, bei andauerndem Verhalten der Tag des Erkenntnisses; davor `none`.

Zitate (§ 37 Abs 1): „1. Ankündigungen entgegen den §§ 4, 5 und 9 anbringt oder ändert oder Ankündigungen nach Ablauf der
Berechtigungsdauer nicht entfernt; 2. Ankündigungsanlagen entgegen den §§ 6 Abs. 1 und 9 errichtet oder ändert oder
Ankündigungsanlagen nach Ablauf der Berechtigungsdauer nicht entfernt; 3. eine Antennentragmastenanlage entgegen § 10 Abs. 1
errichtet oder ändert; 4. Bauten oder Bauteile entgegen § 12 Abs. 2 oder § 31 Abs. 1 beseitigt oder ändert, wenn nicht eine
Verwaltungsübertretung nach dem Baupolizeigesetz vorliegt; 5. Umgestaltungen entgegen § 15 Abs. 1 oder § 34 Abs. 1 vornimmt
oder zulässt;“ […] „7. den auf Grund dieses Gesetzes ergangenen Bescheiden oder behördlichen Anordnungen zuwiderhandelt.“
(§ 37 Abs 2): „in den Fällen des Abs. 1 Z 1 und 6 mit Geldstrafe bis 5.000 € und für den Fall der Uneinbringlichkeit mit
Ersatzfreiheitsstrafe bis zu einer Woche; 2. in den Fällen des Abs. 1 Z 2 und 7 mit Geldstrafe bis 10.000 € und für den Fall
der Uneinbringlichkeit mit Ersatzfreiheitsstrafe bis zu zwei Wochen; 3. in den Fällen des Abs. 1 Z 3, 4 und 5 mit
Geldstrafe bis 25.000 € und für den Fall der Uneinbringlichkeit mit Ersatzfreiheitsstrafe bis zu fünf Wochen.“
(§ 37 Abs 3): „In den Fällen des Abs. 1 Z 1 bis 5 endet der strafbare Tatbestand jeweils erst mit der Beseitigung des
rechtswidrigen Zustandes.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

(§ 39 Abs 5): „§ 30 Abs. 2 und 3 in der Fassung des Gesetzes LGBl Nr 61/1996 ist auf Verwaltungsübertretungen anzuwenden,
bei denen der rechtswidrige Zustand nach dem im Abs. 4 genannten Zeitpunkt herbeigeführt wird.“ (§ 39 Abs 4: 1. September 1996.)

**Lesart zum Übergang:** Nach dem Aufbau des Gesetzes ist § 30 Abs 2 und 3 der Vorgänger der heutigen Regel des § 37 Abs 3
(Strafbestimmung mit Fortdauern bis zur Beseitigung). Die Novelle LGBl Nr 61/1996 ist im RIS nicht abrufbar und nicht
gelesen. Wurde der Zustand bis zum 1. September 1996 herbeigeführt, antwortet das Modell für Z 1 bis 5 mit
`nichtModelliert`; nach VwGH 93/06/0241 ist die Errichtung, nicht die Verwendung, die Tat.

**Lesart:** § 37 Abs 3 knüpft an die Beseitigung des rechtswidrigen Zustandes. Ob eine nachträgliche Bewilligung den Zustand
ebenfalls beendet, sagt der Text nicht (anders Kärnten, § 15 Abs 4 K-OBG); das Modell nimmt als Ende nur den vom Aufrufer
festgestellten Tag `beseitigtAm` (`pruefeVerjaehrung`, Wortlautlesart). `pruefeVerjaehrungMitBewilligung` rechnet auch die
Gegenlesart und antwortet `none`, wo beide auseinandergehen.

## Rechtsprechung

Abgefragt am 22. 12. 2026 (`OrtsbildschutzG Slbg 1975`, `Vwgh`, 49 Treffer). Zur Strafnorm des Vorgängergesetzes (§ 28 Abs 1
lit b OrtsbildschutzG 1975), für § 37 Abs 1 nur eine **Analogie** (der Rechtssatz zum Plakatwechsel betrifft nur die
Strafbarkeit der Anlage, also Z 2; ein Plakat auf einer nicht bewilligten Anlage kann Z 1 erfüllen):

* VwGH 13. 12. 1990, 89/06/0114: Die Höchststrafe kommt nicht schon dann in Betracht, wenn die Erschwerungsgründe die
  Milderungsgründe überwiegen, sondern nur dann, wenn überdies eine erhebliche Verletzung der geschützten Interessen erfolgt ist
  oder die Tat erhebliche nachteilige Folgen hatte (`hoechststrafeZulaessig`).
* VwGH 13. 2. 1992, 91/06/0140: Fehlen bei sehr vielen Werbeanlagen angemessene Vorkehrungen gegen die Versäumung der
  erforderlichen Schritte, liegt ein Maß an Sorglosigkeit vor, das »als … grobe Fahrlässigkeit (und damit als ein
  Erschwerungsgrund im Sinne des § 19 Abs 2 VStG) gewertet werden kann«; nicht modelliert.
* VwGH 20. 11. 1997, 93/06/0241: Der Wechsel der Plakate auf einer ohne Bewilligung errichteten Anlage begründet keine neue
  Übertretung.

## Befunde

* **Solange der Zustand andauert, verjährt nichts** (ausgewiesen, `solange_nicht_beseitigt_nie_verjaehrt`): Für Z 1 bis 5 beginnt die Frist
  erst mit der Beseitigung. Für Z 6 und 7 nennt § 37 Abs 3 keine solche Regel; das Modell rechnet mit dem angegebenen Ende des
  Verhaltens (`bescheid_ab_tatende`). Ob ein nicht befolgter Auftrag ein andauerndes Verhalten ist, ist nicht geprüft.
* **Drei Strafrahmen nach Ziffer** (ausgewiesen): Die Ersatzfreiheitsstrafe ist in keinem Fall länger
  als fünf Wochen.

## Nicht modelliert

* Abs 1 Z 6 als Tatsache (Behinderung der Besichtigung), Abs 2 letzter Satz (Erschwerungsgrund), Abs 4 (Verfall).
* Bemessung, Verschulden und Konkurrenz (VStG). Z 4 setzt voraus, dass keine Übertretung nach dem Baupolizeigesetz vorliegt;
  diese selbst ist nicht geprüft.
* Frühere Fassungen und ihr Übergang (§ 39 Abs 3, § 40 Abs 1 und 4): Vor dem Geltungsbeginn antwortet das Modell nicht.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 37 Salzburger Ortsbildschutzgesetz 1999 | `solange_nicht_beseitigt_nie_verjaehrt`

namespace AustrianLawLean.SbgOBG.Strafen

open AustrianLawLean.Ortsbild.Verjaehrung
open AustrianLawLean.SbgOBG.Bewilligung
open AustrianLawLean.VStG.Verjaehrung
open AustrianLawLean.AVG.Fristen
open AustrianLawLean.Grundlagen.Wertung

/-- Die Verstöße nach § 37 Abs 1 Z 1 bis 7. -/
inductive Verstoss where
  | ankuendigung
  | ankuendigungsanlage
  | antennenmast
  | bautenAendern
  | umgestaltung
  | behinderung
  | bescheid
  deriving DecidableEq, Repr

/-- § 37 Abs 2: Höchstbetrag der Geldstrafe in Euro. `none`: vor dem Geltungsbeginn. -/
def geldstrafeBis (tatTag : Datum) (v : Verstoss) : Option Nat :=
  geltend tatTag <|
    match v with
    | .ankuendigung | .behinderung => 5000
    | .ankuendigungsanlage | .bescheid => 10000
    | .antennenmast | .bautenAendern | .umgestaltung => 25000

/-- § 37 Abs 2: Höchstmaß der Ersatzfreiheitsstrafe in Wochen, ohne Zeitprüfung (Hilfsdefinition). -/
def ersatzWochenInhalt : Verstoss → Nat
  | .ankuendigung | .behinderung => 1
  | .ankuendigungsanlage | .bescheid => 2
  | .antennenmast | .bautenAendern | .umgestaltung => 5

/-- § 37 Abs 2: Höchstmaß der Ersatzfreiheitsstrafe in Wochen. `none`: vor dem Geltungsbeginn. -/
def ersatzWochen (tatTag : Datum) (v : Verstoss) : Option Nat := geltend tatTag (ersatzWochenInhalt v)

/-- § 37 Abs 1 Z 4: strafbar nur, wenn keine Übertretung nach dem Baupolizeigesetz vorliegt. `none`: vor dem
Geltungsbeginn. -/
def strafbarNachDiesemGesetz (tatTag : Datum) (v : Verstoss) (baupolizeiuebertretung : Bool) : Option Bool :=
  geltend tatTag (!(decide (v = .bautenAendern) && baupolizeiuebertretung))

/-- § 37 Abs 3: Bei Z 1 bis 5 endet der Tatbestand erst mit der Beseitigung. Hilfsdefinition ohne Zeitprüfung. -/
def dauertBisBeseitigung : Verstoss → Bool
  | .behinderung | .bescheid => false
  | _ => true

/-- § 39 Abs 4: Tag, nach dem die Regel zum Fortdauern (Abs 5) herbeigeführte Zustände erfasst. -/
def uebergang1996 : Datum := ⟨1996, 9, 1⟩

/-- § 37 Abs 3 mit § 31 VStG: `herbeigefuehrtAm`: Tag, an dem der rechtswidrige Zustand herbeigeführt wurde (nur für Z 1 bis 5
von Bedeutung); `beseitigtAm`: Tag der Beseitigung (Z 1 bis 5); `tatEnde`: Ende des Verhaltens bei Z 6 und 7. `none`: das
Verhalten endete (oder, wenn es andauert, das Erkenntnis wurde erlassen) vor dem Geltungsbeginn. -/
def pruefeVerjaehrung (v : Verstoss) (kalender : Option Kalender) (herbeigefuehrtAm : Datum) (beseitigtAm : Option Datum)
    (tatEnde : Datum) (nichtEingerechnet : Nat) (handlungen : List Tag) (erlassen : Tag) : Option Ergebnis :=
  let ende := if dauertBisBeseitigung v then beseitigtAm else some tatEnde
  if (match ende with | some e => e.toTag | none => erlassen) < geltungsbeginn.toTag then none
  else if dauertBisBeseitigung v && Grundlagen.Datum.le herbeigefuehrtAm uebergang1996 then some .nichtModelliert
  else some (pruefeDauer kalender ende nichtEingerechnet handlungen erlassen)

/-- Verjährung unter beiden Lesarten zur nachträglichen Bewilligung (`bewilligtAm`, Tag der Rechtskraft): Nur die Beseitigung
beendet den Tatbestand (Wortlaut), oder auch die Bewilligung. `none`: die Lesarten gehen auseinander (oder vor dem
Geltungsbeginn). -/
def pruefeVerjaehrungMitBewilligung (v : Verstoss) (kalender : Option Kalender) (herbeigefuehrtAm : Datum)
    (beseitigtAm bewilligtAm : Option Datum) (tatEnde : Datum) (nichtEingerechnet : Nat) (handlungen : List Tag)
    (erlassen : Tag) : Option Ergebnis :=
  let frueher : Option Datum := match beseitigtAm, bewilligtAm with
    | some a, some b => some (if a.toTag ≤ b.toTag then a else b)
    | some a, none => some a
    | none, b => b
  let w := pruefeVerjaehrung v kalender herbeigefuehrtAm beseitigtAm tatEnde nichtEingerechnet handlungen erlassen
  if w = pruefeVerjaehrung v kalender herbeigefuehrtAm frueher tatEnde nichtEingerechnet handlungen erlassen then w else none

/-- Ausgewiesen (folgt aus der Definition). **Nie verjährt, solange nicht beseitigt** (Z 1 bis 5): Kein Zeitablauf führt zur
Verjährung. -/
theorem solange_nicht_beseitigt_nie_verjaehrt (v : Verstoss) (hv : dauertBisBeseitigung v = true) (kal : Option Kalender)
    (herbei tatEnde : Datum) (n : Nat) (hs : List Tag) (erlassen : Tag) (a : Ausgang) :
    pruefeVerjaehrung v kal herbei none tatEnde n hs erlassen ≠ some (.geprueft a) := by
  simp only [pruefeVerjaehrung, hv, ↓reduceIte]
  split
  · simp
  · split
    · simp
    · exact fun h => solange_dauert_nie_verjaehrt kal n hs erlassen a (Option.some.inj h)

/-- Ausgewiesen (Zahlenbeispiel): Bei Z 7 rechnet das Modell ab dem angegebenen Tatende (1. März 2027), bei Z 1 ab der
Beseitigung, die hier fehlt. -/
theorem bescheid_ab_tatende :
    pruefeVerjaehrung .bescheid (some kalender2026) ⟨2027, 1, 4⟩ none ⟨2027, 3, 1⟩ 0 [] (tagNr 2028 6 1)
      = some (.geprueft .verfolgungsverjaehrt) ∧
    pruefeVerjaehrung .ankuendigung (some kalender2026) ⟨2027, 1, 4⟩ none ⟨2027, 3, 1⟩ 0 [] (tagNr 2028 6 1)
      = some .dauert := by
  decide +kernel

/-- Ausgewiesen: Das Höchstmaß der Ersatzfreiheitsstrafe beträgt mindestens eine und höchstens fünf Wochen. -/
theorem ersatz_hoechstens_fuenf (tag : Datum) (v : Verstoss) (w : Nat) (h : ersatzWochen tag v = some w) :
    1 ≤ w ∧ w ≤ 5 := by
  simp only [ersatzWochen, geltend] at h
  split at h
  · simp at h
  · obtain rfl := Option.some.inj h
    cases v <;> decide

/-- VwGH 89/06/0114 (**Analogie** zum Vorgängergesetz): Höchststrafe nur, wenn die Erschwerungsgründe überwiegen *und* das
Ortsbild erheblich verletzt wurde oder die Tat erhebliche nachteilige Folgen hatte. Notwendig, nicht hinreichend: daher nie
`ja`. `none`: vor dem Geltungsbeginn. -/
def hoechststrafeZulaessig (tatTag : Datum) (erschwerungUeberwiegt erheblicheVerletzung erheblicheFolgen : Wertung) :
    Option Wertung :=
  geltend tatTag <|
    match Wertung.und erschwerungUeberwiegt (Wertung.oder erheblicheVerletzung erheblicheFolgen) with
    | .nein => .nein
    | _ => .offen

/-- Ausgewiesen. **Erschwerung allein genügt nicht:** Ohne erhebliche Verletzung und ohne erhebliche Folgen kommt die
Höchststrafe nicht in Betracht. -/
theorem erschwerung_allein_genuegt_nicht (e : Wertung) : hoechststrafeZulaessig ⟨2027, 1, 4⟩ e .nein .nein = some .nein := by
  cases e <;> decide +kernel

/-- Beispiele. -/
example : let t : Datum := ⟨2027, 1, 4⟩
    geldstrafeBis t .antennenmast = some 25000 ∧ geldstrafeBis t .ankuendigung = some 5000 ∧
    geldstrafeBis t .bescheid = some 10000 ∧ ersatzWochen t .ankuendigung = some 1 ∧
    ersatzWochen t .bescheid = some 2 ∧ ersatzWochen t .umgestaltung = some 5 ∧
    strafbarNachDiesemGesetz t .bautenAendern true = some false ∧
    strafbarNachDiesemGesetz t .bautenAendern false = some true ∧
    strafbarNachDiesemGesetz t .ankuendigung true = some true ∧
    hoechststrafeZulaessig t .ja .ja .nein = some .offen ∧ hoechststrafeZulaessig t .nein .ja .ja = some .nein := by
  decide +kernel

/-- Übergang nach § 39 Abs 5: Zustand bis zum 1. September 1996 herbeigeführt: nicht modelliert; ab dem 2. September wie
sonst. Bei Z 7 spielt der Tag keine Rolle. -/
example : pruefeVerjaehrung .ankuendigung (some kalender2026) ⟨1996, 9, 1⟩ none ⟨2027, 3, 1⟩ 0 [] (tagNr 2028 6 1)
      = some .nichtModelliert ∧
    pruefeVerjaehrung .ankuendigung (some kalender2026) ⟨1996, 9, 2⟩ none ⟨2027, 3, 1⟩ 0 [] (tagNr 2028 6 1)
      = some .dauert ∧
    pruefeVerjaehrung .bescheid (some kalender2026) ⟨1990, 1, 1⟩ none ⟨2027, 3, 1⟩ 0 [] (tagNr 2028 6 1)
      = some (.geprueft .verfolgungsverjaehrt) := by decide +kernel

/-- Grenztage zum Geltungsbeginn: Beseitigung am 31. Juli oder 1. August 2025; Verstöße vor dem Geltungsbeginn. -/
theorem sbg_strafen_geltungsbeginn_grenze :
    pruefeVerjaehrung .ankuendigung none ⟨2020, 1, 1⟩ (some ⟨2025, 7, 31⟩) ⟨2025, 7, 31⟩ 0 [] (tagNr 2027 1 4) = none ∧
    pruefeVerjaehrung .ankuendigung none ⟨2020, 1, 1⟩ (some ⟨2025, 8, 1⟩) ⟨2025, 8, 1⟩ 0 [] (tagNr 2027 1 4)
      = some (.geprueft .verfolgungsverjaehrt) ∧
    geldstrafeBis ⟨2025, 7, 31⟩ .ankuendigung = none ∧ ersatzWochen ⟨2025, 7, 31⟩ .ankuendigung = none ∧
    strafbarNachDiesemGesetz ⟨2025, 7, 31⟩ .ankuendigung true = none ∧
    hoechststrafeZulaessig ⟨2025, 7, 31⟩ .ja .ja .ja = none := by decide +kernel

/-- Die Lesarten zur nachträglichen Bewilligung. -/
example : pruefeVerjaehrungMitBewilligung .ankuendigung (some kalender2026) ⟨2027, 1, 4⟩ none none ⟨2027, 3, 1⟩ 0 []
      (tagNr 2028 6 1) = some .dauert ∧
    pruefeVerjaehrungMitBewilligung .ankuendigung (some kalender2026) ⟨2027, 1, 4⟩ none (some ⟨2027, 3, 1⟩) ⟨2027, 3, 1⟩ 0 []
      (tagNr 2028 6 1) = none ∧
    pruefeVerjaehrungMitBewilligung .ankuendigung (some kalender2026) ⟨2027, 1, 4⟩ (some ⟨2027, 3, 1⟩) (some ⟨2027, 4, 1⟩)
      ⟨2027, 3, 1⟩ 0 [] (tagNr 2028 6 1) = some (.geprueft .verfolgungsverjaehrt) := by decide +kernel

example : pruefeVerjaehrung .ankuendigung (some kalender2026) ⟨2027, 1, 4⟩ none ⟨2027, 3, 1⟩ 0 [] (tagNr 2040 1 1)
    ≠ some (.geprueft .strafbarkeitsverjaehrt) :=
  solange_nicht_beseitigt_nie_verjaehrt .ankuendigung rfl _ _ _ _ _ _ _

example : hoechststrafeZulaessig ⟨2027, 1, 4⟩ .ja .nein .nein = some .nein := erschwerung_allein_genuegt_nicht _

/-- Ohne Bewilligung entscheidet in beiden Lesarten die Beseitigung. -/
example : pruefeVerjaehrungMitBewilligung .ankuendigung (some kalender2026) ⟨2027, 1, 4⟩ (some ⟨2027, 3, 1⟩) none ⟨2027, 3, 1⟩
    0 [] (tagNr 2028 6 1) = some (.geprueft .verfolgungsverjaehrt) := by decide +kernel

end AustrianLawLean.SbgOBG.Strafen

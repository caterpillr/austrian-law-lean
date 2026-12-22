import AustrianLawLean.Ortsbild.Verjaehrung
import AustrianLawLean.Grundlagen.Wertung

/-!
# Salzburger Ortsbildschutzgesetz 1999: Strafen und Verjährung (§ 37)

Fassung: RIS, Landesrecht Salzburg, Gesetzesnummer 20000004, abgerufen am 16. Dezember 2026; § 37 `LSB40009893`.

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
  erforderlichen Schritte, liegt grobe Fahrlässigkeit vor; nicht modelliert.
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
* Übergang: § 39 Abs 3 und 5 (Verwaltungsübertretungen nach den Novellen von 1992 und 1996), § 40 Abs 1 und 4 (Fassungen
  von 2002 und 2009); die Beträge für frühere Taten sind nicht geprüft.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 37 Salzburger Ortsbildschutzgesetz 1999 | `solange_nicht_beseitigt_nie_verjaehrt`

namespace AustrianLawLean.SbgOBG.Strafen

open AustrianLawLean.Ortsbild.Verjaehrung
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

/-- § 37 Abs 2: Höchstbetrag der Geldstrafe in Euro. -/
def geldstrafeBis : Verstoss → Nat
  | .ankuendigung | .behinderung => 5000
  | .ankuendigungsanlage | .bescheid => 10000
  | .antennenmast | .bautenAendern | .umgestaltung => 25000

/-- § 37 Abs 2: Höchstmaß der Ersatzfreiheitsstrafe in Wochen. -/
def ersatzWochen : Verstoss → Nat
  | .ankuendigung | .behinderung => 1
  | .ankuendigungsanlage | .bescheid => 2
  | .antennenmast | .bautenAendern | .umgestaltung => 5

/-- § 37 Abs 1 Z 4: strafbar nur, wenn keine Übertretung nach dem Baupolizeigesetz vorliegt. -/
def strafbarNachDiesemGesetz (v : Verstoss) (baupolizeiuebertretung : Bool) : Bool :=
  !(decide (v = .bautenAendern) && baupolizeiuebertretung)

/-- § 37 Abs 3: Bei Z 1 bis 5 endet der Tatbestand erst mit der Beseitigung. -/
def dauertBisBeseitigung : Verstoss → Bool
  | .behinderung | .bescheid => false
  | _ => true

/-- § 37 Abs 3 mit § 31 VStG: `beseitigtAm`: Tag der Beseitigung des rechtswidrigen Zustandes (Z 1 bis 5); `tatEnde`: Ende des
Verhaltens bei Z 6 und 7. -/
def pruefeVerjaehrung (v : Verstoss) (kalender : Option Kalender) (beseitigtAm : Option Datum) (tatEnde : Datum)
    (nichtEingerechnet : Nat) (handlungen : List Tag) (erlassen : Tag) : Ergebnis :=
  pruefeDauer kalender (if dauertBisBeseitigung v then beseitigtAm else some tatEnde) nichtEingerechnet handlungen erlassen

/-- Verjährung unter beiden Lesarten zur nachträglichen Bewilligung (`bewilligtAm`, Tag der Rechtskraft): Nur die Beseitigung
beendet den Tatbestand (Wortlaut), oder auch die Bewilligung. `none`: die Lesarten gehen auseinander. -/
def pruefeVerjaehrungMitBewilligung (v : Verstoss) (kalender : Option Kalender) (beseitigtAm bewilligtAm : Option Datum)
    (tatEnde : Datum) (nichtEingerechnet : Nat) (handlungen : List Tag) (erlassen : Tag) : Option Ergebnis :=
  let frueher : Option Datum := match beseitigtAm, bewilligtAm with
    | some a, some b => some (if a.toTag ≤ b.toTag then a else b)
    | some a, none => some a
    | none, b => b
  let w := pruefeVerjaehrung v kalender beseitigtAm tatEnde nichtEingerechnet handlungen erlassen
  if w = pruefeVerjaehrung v kalender frueher tatEnde nichtEingerechnet handlungen erlassen then some w else none

/-- Ausgewiesen (folgt aus der Definition). **Nie verjährt, solange nicht beseitigt** (Z 1 bis 5): Kein Zeitablauf führt zur Verjährung. -/
theorem solange_nicht_beseitigt_nie_verjaehrt (v : Verstoss) (hv : dauertBisBeseitigung v = true) (kal : Option Kalender)
    (tatEnde : Datum) (n : Nat) (hs : List Tag) (erlassen : Tag) (a : Ausgang) :
    pruefeVerjaehrung v kal none tatEnde n hs erlassen ≠ .geprueft a := by
  simp only [pruefeVerjaehrung, hv, ↓reduceIte]
  exact solange_dauert_nie_verjaehrt kal n hs erlassen a

/-- Ausgewiesen (Zahlenbeispiel): Bei Z 7 rechnet das Modell ab dem angegebenen Tatende (1. März 2027), bei Z 1 ab der
Beseitigung, die hier fehlt. -/
theorem bescheid_ab_tatende :
    pruefeVerjaehrung .bescheid (some kalender2026) none ⟨2027, 3, 1⟩ 0 [] (tagNr 2028 6 1)
      = .geprueft .verfolgungsverjaehrt ∧
    pruefeVerjaehrung .ankuendigung (some kalender2026) none ⟨2027, 3, 1⟩ 0 [] (tagNr 2028 6 1) = .dauert := by
  decide +kernel

/-- Ausgewiesen: Das Höchstmaß der Ersatzfreiheitsstrafe beträgt mindestens eine und höchstens fünf Wochen. -/
theorem ersatz_hoechstens_fuenf (v : Verstoss) : 1 ≤ ersatzWochen v ∧ ersatzWochen v ≤ 5 := by
  cases v <;> decide

/-- VwGH 89/06/0114 (**Analogie** zum Vorgängergesetz): Höchststrafe nur, wenn die Erschwerungsgründe überwiegen *und* das
Ortsbild erheblich verletzt wurde oder die Tat erhebliche nachteilige Folgen hatte. Notwendig, nicht hinreichend: daher nie
`ja`. -/
def hoechststrafeZulaessig (erschwerungUeberwiegt erheblicheVerletzung erheblicheFolgen : Wertung) : Wertung :=
  match Wertung.und erschwerungUeberwiegt (Wertung.oder erheblicheVerletzung erheblicheFolgen) with
  | .nein => .nein
  | _ => .offen

/-- Ausgewiesen. **Erschwerung allein genügt nicht:** Ohne erhebliche Verletzung und ohne erhebliche Folgen kommt die Höchststrafe nicht in
Betracht. -/
theorem erschwerung_allein_genuegt_nicht (e : Wertung) : hoechststrafeZulaessig e .nein .nein = .nein := by
  cases e <;> rfl

/-- Beispiele. -/
example : geldstrafeBis .antennenmast = 25000 ∧ geldstrafeBis .ankuendigung = 5000 ∧
    strafbarNachDiesemGesetz .bautenAendern true = false ∧ strafbarNachDiesemGesetz .bautenAendern false = true ∧
    strafbarNachDiesemGesetz .ankuendigung true = true ∧
    hoechststrafeZulaessig .ja .ja .nein = .offen ∧ hoechststrafeZulaessig .nein .ja .ja = .nein := by decide

example : pruefeVerjaehrung .ankuendigung (some kalender2026) none ⟨2027, 3, 1⟩ 0 [] (tagNr 2040 1 1)
    ≠ .geprueft .strafbarkeitsverjaehrt :=
  solange_nicht_beseitigt_nie_verjaehrt .ankuendigung rfl _ _ _ _ _ _

end AustrianLawLean.SbgOBG.Strafen

import AustrianLawLean.EheG.Scheidung
import AustrianLawLean.EheG.Verschuldensausspruch
import AustrianLawLean.Grundlagen.Datum

/-!
# Unterhalt nach Scheidung wegen Verschuldens: der Grundsatz (§ 66 EheG)

Wer allein oder überwiegend schuldig ist, schuldet dem anderen den angemessenen Unterhalt, soweit dessen Einkünfte nicht
reichen. Sind beide gleich schuldig, gilt § 66 nicht (§ 68, Paket 2). Die Höhe und die Billigkeit (§§ 67 bis 80) folgen in
Paket 2.

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, EheG (Gesetzesnummer `10001871`): § 66 (`NOR12024806`).

Zitate:
* **§ 66 EheG:** „Der allein oder überwiegend schuldige Ehegatte hat dem anderen, soweit dessen Einkünfte aus Vermögen und die
  Erträgnisse einer Erwerbstätigkeit, die von ihm den Umständen nach erwartet werden kann, nicht ausreichen, den nach den
  Lebensverhältnissen der Ehegatten angemessenen Unterhalt zu gewähren.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 23. Dezember 2026 (Justiz): § 66: 132 Treffer, 30 gelesen; die übrigen sind nicht gelesen.
* **RS0110630** (`ECLI:AT:OGH0002:1998:RS0110630`, 6Ob233/98b): »Nach dem klaren, unmissverständlichen Wortlaut des § 66 EheG ist
  der Unterhaltsanspruch des schuldlos geschiedenen Ehegatten gegenüber eigenen Einkünften und eigenem Vermögen subsidiär.«
  Pensionseinkommen zählt in voller Höhe. Einordnung: in `unterhaltsrest` (`pension`).
* **RS0057339** (`ECLI:AT:OGH0002:1993:RS0057339`, 6Ob587/93): Nach Erreichen der Frühpensionsvoraussetzungen ist eine weitere
  Vollzeitarbeit nicht mehr zumutbar. **RS0057391** (`ECLI:AT:OGH0002:1991:RS0057391`), **RS0080396**
  (`ECLI:AT:OGH0002:1995:RS0080396`): Zumutbarkeit nach den Umständen (Alter, Gesundheit, Ausbildung, Kinder, Arbeitsmarkt).
  Einordnung: Eingabe `erwartbareErtraege`.
* **RS0047108** (`ECLI:AT:OGH0002:1954:RS0047108`): Ruhen bei Lebensgemeinschaft; **RS0120509** (`ECLI:AT:OGH0002:2006:RS0120509`):
  aus Not erzieltes Einkommen; beide nicht modelliert (siehe unten).
* Orientierungswerte, **RS0012492** (`ECLI:AT:OGH0002:1991:RS0012492`, 8Ob635/90): »Der von der überwiegenden Rechtsprechung der
  Gerichte zweiter Instanz bei der Unterhaltsbemessung üblicherweise zugrunde gelegte 40 Prozent - Anteil des schlechter
  verdienenden Ehegatten am Familiennettoeinkommen ist als grundsätzliche Orientierungshilfe bei der Unterhaltsbemessung zu
  billigen, ebenso der Drittelanteil des einkommenslosen Ehegatten am Nettoeinkommen des anderen Ehegatten.« Der Rechtssatz
  nennt auch § 94 ABGB. Einordnung: nicht gerechnet; die Höhe gehört zu Paket 2.
* **RS0117322** (`ECLI:AT:OGH0002:2003:RS0117322`): § 68a; Paket 2. **RS0047421**, **RS0047414**, **RS0106933**, **RS0057355**,
  **RS0047461**, **RS0047586**, **RS0130891**, **RS0106843**, **RS0131934**, **RS0109823**, **RS0108463**, **RS0051492**,
  **RS0016497**, **RS0042688**, **RS0119332**: Bemessung und Vergleiche; nicht gesondert modelliert.

## Spannungen

Keine zwischen Wortlaut und den gelesenen Rechtssätzen gefunden; die Prozentwerte sind Richtlinien, keine Regel.

## Annahmen

* Der angemessene Unterhalt (`angemessen`), die Vermögenseinkünfte und die erwartbaren Erträge sind Monatsbeträge in Cent;
  ist einer unbekannt (`none`), ist auch der Rest unbekannt.
* Die alte Fassung (Art XXIII § 3 Abs 5 BGBl 280/1978) gilt, wenn das Urteil vor dem 1. Juli 1978 rechtskräftig wurde oder die
  mündliche Verhandlung vorher geschlossen war; ihr Wortlaut ist nicht gelesen.

## Nicht modelliert

* Die Bemessung in Prozent, Anspannung im Detail, Verwirkung, Unterhaltsvereinbarungen (§ 80).
* Das Ruhen des Anspruchs, solange die berechtigte Person in einer Lebensgemeinschaft lebt (RS0047108): `UnterhaltWegfall.ruht`
  rechnet es, dieses Modul nicht.
* Eigeneinkommen, das die berechtigte Person nur aus Not wegen Unterhaltsverletzungen erzielen muss, mindert nach RS0120509
  nicht; `vermoegenseinkuenfte` und `erwartbareErtraege` sind ohne solches Einkommen anzugeben.
* §§ 67 bis 79: Paket 2.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 66 EheG (Wer zahlt, was angerechnet wird) | `ehegBeideSchuldigKein66`, `ehegUnterhaltSubsidiaer`, `ehegUnterhaltVerhandlungGrenze`

namespace AustrianLawLean.EheG.UnterhaltGrundsatz

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.EheG.Scheidung (Schuldausspruch)
open AustrianLawLean.EheG.Verschuldensausspruch (Partei)

/-- § 66: Wer ist der allein oder überwiegend schuldige Ehegatte? `none`: keiner (beide gleich schuldig, dann § 68). -/
def pflichtiger : Schuldausspruch → Option Partei
  | .beklagterSchuldig => some .beklagter
  | .beklagterUeberwiegt => some .beklagter
  | .klaegerUeberwiegt => some .klaeger
  | .beideSchuldig => none

/-- Gilt § 66 in der heutigen Fassung? Nicht, wenn das Urteil vor dem 1. Juli 1978 rechtskräftig wurde oder die mündliche
    Verhandlung davor geschlossen war (Art XXIII § 3 Abs 5 BGBl 280/1978). `schlussDerVerhandlung`: `none`, wenn das Urteil
    schon vorliegt und dafür kein Tag angegeben ist. Abs 5 gilt ebenso für § 67 und die Aufteilung (§§ 81 ff); nach Abs 6 ist
    dann das bisher geltende Recht maßgeblich (nicht gerechnet).
    * @key 10001871/art23p3/abs5
    * @key 10001871/art23p3/abs6 -/
def neuesRecht (rechtskraft : Datum) (schlussDerVerhandlung : Option Datum) : Bool :=
  !Datum.lt rechtskraft ⟨1978, 7, 1⟩ &&
    (match schlussDerVerhandlung with | some s => !Datum.lt s ⟨1978, 7, 1⟩ | none => true)

/-- § 66: Der Betrag, der nach dieser Bestimmung geschuldet wird: bei allein oder überwiegend Schuldigen der angemessene
    Unterhalt, soweit die Einkünfte aus Vermögen, die erwartbaren Erträge und die Pension (RS0110630) nicht reichen; bei gleich
    Schuldigen nichts nach § 66. `none`: ein Betrag ist unbekannt, oder § 66 in dieser Fassung gilt nicht (`neuesRecht` mit
    `rechtskraft` und `schlussDerVerhandlung`; das alte Recht rechnet das Modell nicht). Alle in Cent pro Monat.
    * @key 10001871/p66/t1 -/
def unterhaltsrest (rechtskraft : Datum) (schlussDerVerhandlung : Option Datum) (s : Schuldausspruch)
    (angemessen vermoegenseinkuenfte erwartbareErtraege pension : Option Nat) : Option Nat := do
  if !neuesRecht rechtskraft schlussDerVerhandlung then none
  if (pflichtiger s).isNone then return 0
  let a ← angemessen
  let v ← vermoegenseinkuenfte
  let e ← erwartbareErtraege
  let p ← pension
  pure (a - (v + e + p))

/-- Sind beide gleich schuldig, ist keiner nach § 66 verpflichtet, sonst genau der allein oder überwiegend schuldige. -/
theorem ehegBeideSchuldigKein66 (s : Schuldausspruch) : pflichtiger s = none ↔ s = .beideSchuldig := by
  cases s <;> simp [pflichtiger]

/-- Wer überwiegend oder allein schuldig ist, ist der Pflichtige. -/
theorem ehegPflichtigerNachAusspruch :
    pflichtiger .beklagterSchuldig = some .beklagter ∧ pflichtiger .beklagterUeberwiegt = some .beklagter ∧
    pflichtiger .klaegerUeberwiegt = some .klaeger := by decide

/-- Der Unterhalt ist subsidiär: eigene Einkünfte mindern ihn, bis nichts bleibt; reichen sie, schuldet der Pflichtige nichts. -/
theorem ehegUnterhaltSubsidiaer :
    unterhaltsrest ⟨2027, 1, 1⟩ none .beklagterSchuldig (some 150000) (some 10000) (some 80000) (some 0) = some 60000 ∧
    unterhaltsrest ⟨2027, 1, 1⟩ none .klaegerUeberwiegt (some 150000) (some 0) (some 160000) (some 0) = some 0 ∧
    unterhaltsrest ⟨2027, 1, 1⟩ none .beklagterUeberwiegt (some 150000) (some 0) (some 80000) (some 80000) = some 0 ∧
    unterhaltsrest ⟨2027, 1, 1⟩ none .beklagterSchuldig (some 150000) none (some 80000) (some 0) = none ∧
    unterhaltsrest ⟨2027, 1, 1⟩ none .beideSchuldig (some 150000) (some 0) (some 0) (some 0) = some 0 := by decide

/-- Für Urteile nach altem Recht antwortet die Funktion nicht, auch nicht bei gleich Schuldigen. -/
theorem ehegUnterhaltAltfallOhneAntwort (s : Schuldausspruch) (a v e p : Option Nat) :
    unterhaltsrest ⟨1978, 6, 30⟩ none s a v e p = none ∧ unterhaltsrest ⟨1978, 7, 1⟩ (some ⟨1978, 6, 30⟩) s a v e p = none := by
  have h1 : neuesRecht ⟨1978, 6, 30⟩ none = false := by decide
  have h2 : neuesRecht ⟨1978, 7, 1⟩ (some ⟨1978, 6, 30⟩) = false := by decide
  constructor <;> simp [unterhaltsrest, h1, h2]

/-- Die Fassung 1978: ein am 30. Juni 1978 rechtskräftiges Urteil folgt dem alten Recht. -/
theorem ehegUnterhaltNeuesRechtGrenze :
    neuesRecht ⟨1978, 6, 30⟩ none = false ∧ neuesRecht ⟨1978, 7, 1⟩ none = true ∧
    neuesRecht ⟨1979, 1, 1⟩ (some ⟨1978, 6, 30⟩) = false := by decide

/-- Auch eine am 30. Juni 1978 geschlossene Verhandlung führt zum alten Recht, eine am 1. Juli geschlossene nicht. -/
theorem ehegUnterhaltVerhandlungGrenze :
    neuesRecht ⟨1978, 7, 1⟩ (some ⟨1978, 6, 30⟩) = false ∧ neuesRecht ⟨1978, 7, 1⟩ (some ⟨1978, 7, 1⟩) = true := by decide

end AustrianLawLean.EheG.UnterhaltGrundsatz

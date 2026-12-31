import AustrianLawLean.Grundlagen.Datum

/-!
# Wiener Kinder- und Jugendhilfegesetz 2013 (WKJHG 2013): Verwaltungsübertretungen (§ 53)

Fassung: RIS, abgerufen am 28. Dezember 2026. § 53: LWI40018335 (ab 28. 8. 2026). Frühere Fassung: LWI40004895 (abgerufen
zum 1. 1. 2014); nach dem Vergleich beider Abrufe unterscheidet sich nur die Überschrift des Hauptstücks, der Text der
Abs 1 bis 5 ist gleich. Gesetzesnummer 20000259. Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

§ 53 (Wortlaut):
„3. HAUPTSTÜCK Schluss-, Straf- und Übergangsbestimmungen § 53. (1) Eine Verwaltungsübertretung begeht und ist mit
einer Geldstrafe bis zu EUR 10.000,– zu bestrafen, wer 1. unbefugt oder entgeltlich Pflegeplätze oder eine Adoption
vermittelt, 2. die Pflege eines Pflegekindes fortsetzt, obwohl die Pflegebewilligung widerrufen wurde, 3. eine
sozialpädagogische Einrichtung oder ein Krisenzentrum ohne die erforderliche Bewilligung errichtet oder betreibt. (2)
Eine Verwaltungsübertretung begeht und ist mit einer Geldstrafe bis zu EUR 2.100,– zu bestrafen, wer 1. ein Pflegekind
unter 14 Jahren ohne die erforderliche Pflegebewilligung aufnimmt, 2. eine genehmigungspflichtige Änderung ohne
Bewilligung durchführt, 3. die nach diesem Gesetz vorgesehenen Aufsichten, Eignungsfeststellungen und -beurteilungen
behindert. (3) Eine Verwaltungsübertretung begeht und ist mit einer Geldstrafe bis zu EUR 1.500,– zu bestrafen, wer 1.
Gebote oder Verbote der gemäß § 46 Abs. 3 erlassenen Verordnung nicht befolgt, 2. gegen Auflagen, Bedingungen und
Befristungen in Bescheiden, die auf Grund dieses Gesetzes erlassen wurden, verstößt. (4) Eine Verwaltungsübertretung
begeht und ist mit einer Geldstrafe bis zu EUR 500,– zu bestrafen, wer gegen die Meldepflicht gemäß § 48 verstößt. (5)
Der Versuch ist strafbar.“

## Lesarten

* **Höchstbeträge.** Das Gesetz nennt nur Höchstbeträge („bis zu“). Geld in Cent.
* **Versuch** (Abs 5): strafbar, ohne eigenen Betrag.

## Rechtsprechung

Abgefragt am 28. 12. 2026: `ris.py judikatur "KJHG Wr 2013" --gericht Lvwg` (12 Treffer) und `--gericht Vwgh`
(4 Treffer); keiner nennt § 53. Keine Rechtsprechung zu § 53 im Modell.

## Geltungsbeginn

Seit dem Inkrafttreten des WKJHG 2013 am 16. 12. 2013 (§ 57 Abs 1) gelten dieselben Höchstbeträge. Vor diesem Tag geben die
Funktionen `none`. Für am 16. 12. 2013 anhängige Verfahren gilt § 56 Abs 3 (Günstigkeit), das Modell rechnet ihn nicht.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* § 53 Abs 3 Z 1 straft Verstöße gegen die „gemäß § 46 Abs. 3 erlassenen Verordnung“. § 46 Abs 3 regelt die Bewilligung; die
  Ermächtigung zur Verordnung steht in § 46 Abs 5 (so auch im Abruf zum 1. 1. 2014). Das Modell führt die Übertretung unter
  dem Wortlaut und entscheidet die Verweisfrage nicht.

## Nicht modelliert

* Ob eine der Handlungen vorliegt; § 31 VStG (Verjährung), §§ 20 und 45 VStG, § 16 VStG (Ersatzfreiheitsstrafe).
* Ein Vorrang strengerer Strafdrohungen: § 53 sagt dazu nichts.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 53 WKJHG 2013 | `betraege_nach_absatz`

namespace AustrianLawLean.WKJHG.Strafen

open AustrianLawLean.Grundlagen

/-- § 57 Abs 1: Inkrafttreten. -/
def giltAb : Datum := ⟨2013, 12, 16⟩

/-- Die Übertretungen des § 53 Abs 1 bis 4. -/
inductive Uebertretung where
  /-- Abs 1 Z 1: unbefugt oder entgeltlich Pflegeplätze oder Adoption vermitteln. -/
  | vermittlung
  /-- Abs 1 Z 2: Pflege trotz Widerrufs fortsetzen. -/
  | pflegeTrotzWiderruf
  /-- Abs 1 Z 3: Einrichtung oder Krisenzentrum ohne Bewilligung. -/
  | einrichtungOhneBewilligung
  /-- Abs 2 Z 1: Pflegekind unter 14 ohne Pflegebewilligung aufnehmen. -/
  | pflegekindOhneBewilligung
  /-- Abs 2 Z 2: genehmigungspflichtige Änderung ohne Bewilligung. -/
  | aenderungOhneBewilligung
  /-- Abs 2 Z 3: Aufsicht oder Eignungsfeststellung behindern. -/
  | behinderung
  /-- Abs 3 Z 1: Gebote oder Verbote der Verordnung nicht befolgen. -/
  | verordnung
  /-- Abs 3 Z 2: gegen Auflagen, Bedingungen oder Befristungen verstoßen. -/
  | auflagen
  /-- Abs 4: gegen die Meldepflicht des § 48 verstoßen. -/
  | meldepflicht
  deriving DecidableEq, Repr

/-- Der Absatz des § 53. -/
def absatz : Uebertretung → Nat
  | .vermittlung | .pflegeTrotzWiderruf | .einrichtungOhneBewilligung => 1
  | .pflegekindOhneBewilligung | .aenderungOhneBewilligung | .behinderung => 2
  | .verordnung | .auflagen => 3
  | .meldepflicht => 4

/-- Der Höchstbetrag in Cent; `none` vor dem Inkrafttreten. -/
def hoechststrafe (u : Uebertretung) (tattag : Datum) : Option Nat :=
  if tattag.lt giltAb then none
  else some (match u with
    | .vermittlung | .pflegeTrotzWiderruf | .einrichtungOhneBewilligung => 10000 * 100
    | .pflegekindOhneBewilligung | .aenderungOhneBewilligung | .behinderung => 2100 * 100
    | .verordnung | .auflagen => 1500 * 100
    | .meldepflicht => 500 * 100)

/-- Die Höchstbeträge je Absatz: 10 000, 2100, 1500 und 500 Euro. -/
theorem betraege_nach_absatz (u : Uebertretung) (tattag : Datum) (h : tattag.lt giltAb = false) :
    hoechststrafe u tattag = some (match absatz u with
      | 1 => 10000 * 100 | 2 => 2100 * 100 | 3 => 1500 * 100 | _ => 500 * 100) := by
  cases u <;> simp [hoechststrafe, h, absatz]

/-! ## Beispiele -/

example : hoechststrafe .vermittlung ⟨2027, 1, 4⟩ = some 1000000 := by decide
example : hoechststrafe .pflegekindOhneBewilligung ⟨2027, 1, 4⟩ = some 210000 := by decide
example : hoechststrafe .verordnung ⟨2027, 1, 4⟩ = some 150000 := by decide
example : hoechststrafe .meldepflicht ⟨2027, 1, 4⟩ = some 50000 := by decide
example : hoechststrafe .meldepflicht ⟨2013, 12, 16⟩ = some 50000 :=
  betraege_nach_absatz _ _ (by decide)
example : hoechststrafe .meldepflicht ⟨2013, 12, 15⟩ = none := by decide

end AustrianLawLean.WKJHG.Strafen

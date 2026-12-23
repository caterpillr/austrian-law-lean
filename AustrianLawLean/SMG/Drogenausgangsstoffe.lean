import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.SMG.Geltung

/-!
# Suchtmittelgesetz: Verkehr und Gebarung mit Drogenausgangsstoffen (§§ 17 bis 22 SMG)

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, SMG (Gesetzesnummer `10011040`): § 17 (`NOR40103124`), § 18 (`NOR40103127`), § 19 (`NOR40176823`), § 20 (`NOR40103130`), § 21 (`NOR40103131`), § 22 (`NOR40103133`).

Zitate:
* **§ 17 SMG:**
  * § 17 Satz 1: „Wirtschaftsbeteiligte haben im Rahmen der erforderlichen Sorgfalt Vorkehrungen zur Verhinderung der Abzweigung von Drogenausgangsstoffen zur unerlaubten Herstellung von Suchtmitteln zu treffen, insbesondere ihren Vorrat an Drogenausgangsstoffen durch geeignete, den jeweiligen Umständen entsprechende Maßnahmen gegen unbefugte Entnahme zu sichern.“
  * § 17 Satz 2: „Die Bezirksverwaltungsbehörde hat mit Bescheid Sicherungsmaßnahmen anzuordnen, die sich nach der Art und Menge der Drogenausgangsstoffe richten, wenn Umstände vorliegen, die die Annahme rechtfertigen, dass ein Vorrat an Drogenausgangsstoffen nicht oder nur unzulänglich gesichert wird.“
* **§ 18 SMG:**
  * § 18: „Wirtschaftsbeteiligte haben den Sicherheitsbehörden auf Verlangen alle Auskünfte zu erteilen, soweit dies zur Verhütung und Verfolgung der unerlaubten Herstellung von Suchtmitteln und der damit im Zusammenhang stehenden Straftaten erforderlich ist.“
* **§ 19 SMG:**
  * § 19 Abs 1 Satz 1: „Die gemäß § 23 Abs. 2 für die Überwachung des Verkehrs und der Gebarung mit Drogenausgangsstoffen zuständigen Behörden sind befugt, bei den Wirtschaftsbeteiligten“
  * § 19 Abs 1 Z 1: „in Räumlichkeiten und Einrichtungen, insbesondere auch Beförderungsmitteln, in oder mit denen der Verkehr mit Drogenausgangsstoffen durchgeführt wird, jederzeit Nachschau zu halten sowie“
  * § 19 Abs 1 Z 2: „alle Auskünfte und Unterlagen, die zur Überwachung des Verkehrs und der Gebarung mit Drogenausgangsstoffen erforderlich sind, zu verlangen sowie die nach den einschlägigen, unmittelbar anwendbaren Rechtsakten der Europäischen Union zu führenden Unterlagen und Aufzeichnungen einzusehen und hieraus Abschriften oder Ablichtungen anzufertigen oder Ausdrucke von automationsunterstützt verarbeiteten Daten zu verlangen.“
  * § 19 Abs 2 Satz 1: „Soweit es zur Überwachung des Verkehrs und der Gebarung mit Drogenausgangsstoffen erforderlich ist, sind die mit der Überwachung beauftragten Organe befugt, Proben nach ihrer Auswahl zum Zwecke der Untersuchung zu fordern oder zu entnehmen.“
  * § 19 Abs 2 Satz 2: „Soweit nicht ausdrücklich darauf verzichtet wird, ist ein Teil der Probe, oder sofern die Probe nicht oder ohne Gefährdung des Untersuchungszwecks nicht in Teile von gleicher Qualität teilbar ist, ein zweites Stück der gleichen Art wie das als Probe entnommene zurückzulassen.“
  * § 19 Abs 3 Satz 1: „Zurückzulassende Proben sind amtlich zu verschließen oder zu versiegeln.“
  * § 19 Abs 3 Satz 2: „Sie sind mit dem Datum der Probenahme zu versehen.“
  * § 19 Abs 4 Satz 1: „Die Überwachung der Ein-, Aus- und Durchfuhr von Drogenausgangsstoffen obliegt den Zollbehörden.“
  * § 19 Abs 4 Satz 2: „Diese haben die Annahme der Zollanmeldung abzulehnen, wenn gegen die einschlägigen, die Ein-, Aus- und Durchfuhr von Drogenausgangsstoffen regelnden, unmittelbar anwendbaren Rechtsakte der Europäischen Union verstoßen wird.“
  * § 19 Abs 4 Satz 3: „In diesem Fall darf über den Drogenausgangsstoff nur mit Zustimmung der Zollbehörde verfügt werden.“
* **§ 20 SMG:**
  * § 20: „Wirtschaftsbeteiligte sind verpflichtet, bei der Durchführung der Überwachung mitzuwirken, insbesondere auf Verlangen des mit der Überwachung beauftragten Organs die Orte zu bezeichnen, an denen der Verkehr mit Drogenausgangsstoffen stattfindet, und den mit der Überwachung beauftragten Organen den Zutritt zu diesen zu gestatten, Auskünfte zu erteilen sowie die Einsicht in Unterlagen und Aufzeichnungen und die Entnahme von Proben zu ermöglichen.“
* **§ 21 SMG:**
  * § 21 Abs 1: „Drogenausgangsstoffe – erforderlichenfalls einschließlich der Behältnisse – sind sicherzustellen oder vorläufig zu beschlagnahmen, wenn der begründete Verdacht einer Straftat nach § 32 oder eines schwerwiegenden Verstoßes gegen § 17 erster Satz, § 44 Abs. 2 Z 2 bis 4 oder Abs. 3 Z 3 bis 5, 9 oder 10 dieses Bundesgesetzes vorliegt.“
  * § 21 Abs 2: „Das die Sicherstellung oder die vorläufige Beschlagnahme durchführende Organ hat, je nachdem, ob der Verdacht einer Straftat oder einer Verwaltungsübertretung vorliegt, der Staatsanwaltschaft unverzüglich über die Sicherstellung oder vorläufige Beschlagnahme zu berichten oder von der Verwaltungsbehörde unverzüglich einen förmlichen Beschlagnahmebescheid einzuholen.“
  * § 21 Abs 3 Satz 1: „Sichergestellte oder beschlagnahmte Drogenausgangsstoffe sind so zu verschließen und zu kennzeichnen, dass ihre Veränderung ohne Verletzung des Verschlusses oder der Kennzeichnung nicht möglich ist.“
  * § 21 Abs 3 Satz 2: „Dem bisherigen Verfügungsberechtigten ist eine Bescheinigung über die Art und Menge der sichergestellten oder beschlagnahmten Drogenausgangsstoffe und den Ort der Lagerung auszuhändigen.“
  * § 21 Abs 3 Satz 3: „Die Bestimmungen der Strafprozeßordnung 1975, BGBl. Nr. 631, und des Verwaltungsstrafgesetzes 1991, BGBl. Nr. 52, bleiben unberührt.“
* **§ 22 SMG:**
  * § 22: „Das Chemikaliengesetz, BGBl. I Nr. 53/1997, bleibt von den Bestimmungen dieses Bundesgesetzes unberührt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 23. Dezember 2026, Justiz (Rechtssätze zu §§ 17 bis 22): 0 Treffer.

## Spannungen

* **Art:** Verweis ins Ungefähre.
  **Wortlaut:** § 21 Abs 1 nennt den Verdacht „einer Straftat nach § 32 oder eines schwerwiegenden Verstoßes gegen“ die genannten Bestimmungen.
  **Rechtsprechung:** keine gefunden.
  **Modell:** Ob ‚schwerwiegend‘ auch für den Verdacht einer Straftat nach § 32 gilt, lässt die Wortfolge nicht zu (er steht vor ‚oder eines schwerwiegenden Verstoßes‘); die Schwere ist nur bei den Verstößen eine Wertung.

* **Art:** Verweis ins Ungefähre.
  **Wortlaut:** § 21 Abs 1 nennt Verstöße gegen „§ 44 Abs. 2 Z 2 bis 4“.
  **Rechtsprechung:** keine gefunden.
  **Modell:** § 44 Abs 2 wurde mit 1. Jänner 2016 neu gefasst und nummeriert (BGBl. I Nr. 144/2015), § 21 nicht angepasst.
  Bis 31. Dezember 2015 (`NOR40103154`) waren Z 2 bis 4: Kategorie 1 ohne Erlaubnis, Abgabe an Unbefugte, Kategorie 2 ohne
  Registrierung. Seit 1. Jänner 2016 (`NOR40176838`, geltend `NOR40193989`) sind Z 2 bis 4: kein Verantwortlicher bei Kategorie 2, Kategorie 1 ohne Erlaubnis,
  Abgabe an Unbefugte; Kategorie 2 ohne Registrierung steht in Z 5 und ist nicht mehr genannt. Das Modell folgt dem
  Wortlaut (Ziffern 2 bis 4).

## Befunde

* **Bei einer Straftat nach § 32 genügt der begründete Verdacht (`smgSicherstellungStraftat`), bei den Verstößen muss er schwerwiegend sein (`smgSicherstellungVerstoss`).**
* **Nach Sicherstellung geht der Weg zur Staatsanwaltschaft oder zur Verwaltungsbehörde, je nach Verdacht (`smgWeg`).**
* **Nach einer Ablehnung durch die Zollbehörde darf nur mit ihrer Zustimmung verfügt werden (`smgZollAblehnung`).**

**Annahmen:** ‚begründet‘, ‚schwerwiegend‘ und ‚erforderlich‘ sind Wertungen.

## Nicht modelliert

* Die unmittelbar anwendbaren EU-Verordnungen und die Strafbestimmungen der §§ 32 und 44 (Paket 2).
* @nicht-modelliert p21/abs3/satz3: Vorbehalt der StPO und des VStG.
* @nicht-modelliert p17/t1/satz1: Allgemeine Sorgfalts- und Sicherungspflicht ohne weitere Unterscheidung.
* @nicht-modelliert p20/t1: Mitwirkungspflicht auf Verlangen ohne weitere Unterscheidung.
* @nicht-modelliert p22/t1: Vorbehalt des Chemikaliengesetzes.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 17 bis 22 SMG (Vorkehrungen, Überwachung, Sicherstellung bei Drogenausgangsstoffen) | `smgSicherstellungStraftat`, `smgSicherstellungVerstoss`, `smgZollAblehnung`, `smgWeg`

namespace AustrianLawLean.SMG.Drogenausgangsstoffe

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

def heute : Datum := ⟨2026, 12, 23⟩

/-- Ergebnis zu § 17 Satz 2. -/
inductive Anordnung where
  /-- Die Bezirksverwaltungsbehörde hat Sicherungsmaßnahmen mit Bescheid anzuordnen. -/
  | durchBescheid
  | keine
  | offen
  deriving DecidableEq, Repr

/-- § 17 Satz 2: Anordnung, wenn Umstände die Annahme rechtfertigen, dass ein Vorrat nicht oder nur unzulänglich gesichert wird.

    @key p17/t1/satz2 -/
def anordnung (tag : Datum) (umstaendeRechtfertigenAnnahme : Wertung) : Option Anordnung :=
  Geltung.ab Geltung.ab2008 tag
    (match umstaendeRechtfertigenAnnahme with | .ja => .durchBescheid | .nein => .keine | .offen => .offen)

/-- § 18: Auskünfte an Sicherheitsbehörden auf Verlangen, soweit erforderlich.

    @key p18/t1 -/
def auskunftPflicht (tag : Datum) (verlangt : Bool) (erforderlich : Wertung) : Option Wertung :=
  Geltung.ab Geltung.ab2008 tag (if verlangt then erforderlich else .nein)

/-- Befugnisse und Proben nach § 19 Abs 1 und 2. -/
inductive Befugnis where
  /-- Abs 1 Z 1: jederzeit Nachschau halten. -/
  | nachschau
  /-- Abs 1 Z 2 erster Fall: Auskünfte und Unterlagen verlangen, soweit zur Überwachung erforderlich. -/
  | auskunftUnterlagen
  /-- Abs 1 Z 2 zweiter Fall: die nach den EU-Rechtsakten zu führenden Unterlagen und Aufzeichnungen einsehen,
      Abschriften, Ausdrucke. -/
  | euUnterlagen
  /-- Abs 2: Proben fordern oder entnehmen, soweit erforderlich. -/
  | probe
  deriving DecidableEq, Repr

/-- § 19 Abs 1 und Abs 2 Satz 1: Die Befugnis steht den für die Überwachung zuständigen Behörden (§ 23 Abs 2) bei
    Wirtschaftsbeteiligten zu; Auskünfte, Unterlagen und Proben nur, soweit erforderlich.

    @key p19/abs1/satz1
    @key p19/abs1/z1
    @key p19/abs1/z2
    @key p19/abs2/satz1 -/
def befugt (tag : Datum) (b : Befugnis) (zustaendigeBehoerde bei : Bool) (erforderlich : Wertung) : Option Wertung :=
  Geltung.ab Geltung.ab2008 tag
    (if !(zustaendigeBehoerde && bei) then .nein
     else match b with
      | .probe | .auskunftUnterlagen => erforderlich
      | .nachschau | .euUnterlagen => .ja)

/-- Was von der Probe zurückbleibt. -/
inductive Rest where
  /-- Ein Teil der Probe. -/
  | teil
  /-- Ein zweites Stück gleicher Art. -/
  | zweitesStueck
  /-- Nichts, weil ausdrücklich verzichtet wurde. -/
  | keiner
  deriving DecidableEq, Repr

/-- § 19 Abs 2 Satz 2: Zurücklassen.

    @key p19/abs2/satz2 -/
def zuruecklassen (tag : Datum) (verzichtet teilbarOhneGefaehrdung : Bool) : Option Rest :=
  Geltung.ab Geltung.ab2008 tag
    (if verzichtet then .keiner else if teilbarOhneGefaehrdung then .teil else .zweitesStueck)

/-- § 19 Abs 3: Zurückgelassene Proben sind versiegelt oder verschlossen und datiert.

    @key p19/abs3/satz1
    @key p19/abs3/satz2 -/
def ordnungsgemaessZurueckgelassen (tag : Datum) (verschlossenOderVersiegelt datiert : Bool) : Option Bool :=
  Geltung.ab Geltung.ab2008 tag (verschlossenOderVersiegelt && datiert)

/-- Ergebnis zu § 19 Abs 4. -/
inductive Verfuegung where
  /-- Verstoß und keine Zustimmung: Über den Stoff darf nicht verfügt werden. -/
  | nurMitZustimmung
  /-- Abs 4 steht nicht entgegen; andere Bestimmungen (etwa § 21) können es. -/
  | vonAbs4NichtBeschraenkt
  deriving DecidableEq, Repr

/-- § 19 Abs 4: Bei Verstoß gegen die EU-Rechtsakte hat die Zollbehörde die Zollanmeldung abzulehnen; dann darf über den Stoff
    nur mit ihrer Zustimmung verfügt werden.

    @key p19/abs4/satz1
    @key p19/abs4/satz2
    @key p19/abs4/satz3 -/
def verfuegen (tag : Datum) (verstossGegenEuRecht zustimmungZoll : Bool) : Option Verfuegung :=
  Geltung.ab Geltung.ab2008 tag
    (if verstossGegenEuRecht && !zustimmungZoll then .nurMitZustimmung else .vonAbs4NichtBeschraenkt)

/-- Die in § 21 Abs 1 genannten Anlässe. -/
inductive Anlass where
  /-- Straftat nach § 32. -/
  | straftatParagraf32
  /-- Verstoß gegen § 17 erster Satz. -/
  | paragraf17Satz1
  /-- Verstoß gegen § 44 Abs 2 mit der Ziffer. -/
  | paragraf44Abs2 (ziffer : Nat)
  /-- Verstoß gegen § 44 Abs 3 mit der Ziffer. -/
  | paragraf44Abs3 (ziffer : Nat)
  deriving DecidableEq, Repr

/-- Ist der Verstoß in § 21 Abs 1 genannt? -/
def genannt : Anlass → Bool
  | .straftatParagraf32 | .paragraf17Satz1 => true
  | .paragraf44Abs2 z => z == 2 || z == 3 || z == 4
  | .paragraf44Abs3 z => z == 3 || z == 4 || z == 5 || z == 9 || z == 10

/-- § 21 Abs 1: Drogenausgangsstoffe sind sicherzustellen oder vorläufig zu beschlagnahmen.

    @key p21/abs1 -/
def sicherzustellen (tag : Datum) (a : Anlass) (verdachtBegruendet schwerwiegend : Wertung) : Option Wertung :=
  Geltung.ab Geltung.ab2008 tag
    (if !genannt a then .nein
     else match a with
      | .straftatParagraf32 => verdachtBegruendet
      | _ => Wertung.und verdachtBegruendet schwerwiegend)

/-- Wer informiert wird (§ 21 Abs 2). -/
inductive Weg where
  /-- Unverzüglich Bericht an die Staatsanwaltschaft. -/
  | berichtStaatsanwaltschaft
  /-- Unverzüglich förmlicher Beschlagnahmebescheid der Verwaltungsbehörde. -/
  | beschlagnahmebescheid
  deriving DecidableEq, Repr

/-- @key p21/abs2 -/
def weg (tag : Datum) (verdachtStraftat : Bool) : Option Weg :=
  Geltung.ab Geltung.ab2008 tag (if verdachtStraftat then .berichtStaatsanwaltschaft else .beschlagnahmebescheid)

/-- § 21 Abs 3 Satz 1 und 2: versiegeln, kennzeichnen und Bescheinigung über Art, Menge und Lagerort aushändigen.

    @key p21/abs3/satz1
    @key p21/abs3/satz2 -/
def sicherungOrdnungsgemaess (tag : Datum) (verschlossenUndGekennzeichnet : Bool)
    (bescheinigungArt bescheinigungMenge bescheinigungOrt : Bool) : Option Bool :=
  Geltung.ab Geltung.ab2008 tag
    (verschlossenUndGekennzeichnet && bescheinigungArt && bescheinigungMenge && bescheinigungOrt)

theorem smgAnordnungUndAuskunft :
    anordnung heute .ja = some .durchBescheid ∧ anordnung heute .nein = some .keine ∧ anordnung heute .offen = some .offen
      ∧ auskunftPflicht heute true .ja = some .ja ∧ auskunftPflicht heute false .ja = some .nein
      ∧ auskunftPflicht heute true .offen = some .offen ∧ anordnung ⟨2008, 12, 19⟩ .ja = none := by decide

theorem smgBefugnisse :
    ([Befugnis.nachschau, .auskunftUnterlagen, .euUnterlagen, .probe].map fun b => befugt heute b true true .nein)
        = [some .ja, some .nein, some .ja, some .nein]
      ∧ befugt heute .auskunftUnterlagen true true .offen = some .offen
      ∧ befugt heute .probe true true .ja = some .ja ∧ befugt heute .nachschau false true .ja = some .nein
      ∧ befugt heute .nachschau true false .ja = some .nein
      ∧ befugt ⟨2008, 12, 19⟩ .nachschau true true .ja = none
      ∧ befugt ⟨2008, 12, 20⟩ .nachschau true true .ja = some .ja := by decide

theorem smgProben :
    zuruecklassen heute false true = some .teil ∧ zuruecklassen heute false false = some .zweitesStueck
      ∧ zuruecklassen heute true true = some .keiner
      ∧ ordnungsgemaessZurueckgelassen heute true true = some true
      ∧ ordnungsgemaessZurueckgelassen heute true false = some false
      ∧ ordnungsgemaessZurueckgelassen heute false true = some false
      ∧ zuruecklassen ⟨2008, 12, 19⟩ false false = none := by decide

theorem smgZollAblehnung :
    verfuegen heute true false = some .nurMitZustimmung ∧ verfuegen heute true true = some .vonAbs4NichtBeschraenkt
      ∧ verfuegen heute false false = some .vonAbs4NichtBeschraenkt ∧ verfuegen ⟨2008, 12, 19⟩ true false = none
      ∧ verfuegen ⟨2008, 12, 20⟩ true false = some .nurMitZustimmung := by decide

/-- § 32 genügt mit begründetem Verdacht. -/
theorem smgSicherstellungStraftat :
    sicherzustellen heute .straftatParagraf32 .ja .nein = some .ja
      ∧ sicherzustellen heute .straftatParagraf32 .offen .ja = some .offen
      ∧ sicherzustellen heute .straftatParagraf32 .nein .ja = some .nein := by decide

/-- Verstöße: nur die genannten und nur schwerwiegende. -/
theorem smgSicherstellungVerstoss :
    ((List.range 15).map fun z => genannt (.paragraf44Abs2 z))
        = [false, false, true, true, true, false, false, false, false, false, false, false, false, false, false]
      ∧ ((List.range 15).map fun z => genannt (.paragraf44Abs3 z))
        = [false, false, false, true, true, true, false, false, false, true, true, false, false, false, false]
      ∧ sicherzustellen heute .paragraf17Satz1 .ja .ja = some .ja
      ∧ sicherzustellen heute .paragraf17Satz1 .ja .nein = some .nein
      ∧ sicherzustellen heute (.paragraf44Abs2 1) .ja .ja = some .nein
      ∧ sicherzustellen ⟨2008, 12, 19⟩ .paragraf17Satz1 .ja .ja = none := by decide

theorem smgWeg :
    weg heute true = some .berichtStaatsanwaltschaft ∧ weg heute false = some .beschlagnahmebescheid
      ∧ sicherungOrdnungsgemaess heute true true true true = some true
      ∧ sicherungOrdnungsgemaess heute false true true true = some false
      ∧ sicherungOrdnungsgemaess heute true false true true = some false
      ∧ sicherungOrdnungsgemaess heute true true false true = some false
      ∧ sicherungOrdnungsgemaess heute true true true false = some false := by decide

end AustrianLawLean.SMG.Drogenausgangsstoffe

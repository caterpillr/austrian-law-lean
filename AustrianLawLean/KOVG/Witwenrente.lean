import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.KOVG.Leistungsbetrag

/-!
# Witwen- und Witwerversorgung (§§ 34 bis 38 KOVG 1957)

Fassung: RIS, geltende Fassung am 26. Dezember 2026. Kriegsopferversorgungsgesetz 1957 (KOVG), BGBl. Nr. 152/1957,
Gesetzesnummer 10008166: § 34 (`NOR12094321`, seit 1. 1. 1982), § 35 (`NOR40065051`, seit 1. 1. 2005), § 35a (`NOR12094323`,
seit 1. 1. 1982), § 67 (`NOR40019716`), § 111 (`NOR40170123`, seit 1. 7. 2015), § 36 (`NOR40067146`), § 37 (`NOR40067150`) und § 38 (`NOR40067151`, alle seit 1. 7. 2005). Quelle aller
Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Zitate:
* **§ 34 KOVG:** „Ist der Tod die unmittelbare oder mittelbare Folge einer Dienstbeschädigung, so wird Hinterbliebenenrente
  (Witwenrente, Witwerrente, Waisenrente, Elternrente) gewährt.“
* **§ 36 KOVG:** „Witwen (Witwer) nach Schwerbeschädigten ist der Anspruch auf Witwen(Witwer)rente auch gewahrt, wenn der
  Tod nicht die Folge einer Dienstbeschädigung war.“
* **§ 37 Abs 2 Z 2 KOVG:** „eine erst nach dem schädigenden Ereignisse geschlossene Ehe noch nicht ein Jahr gedauert hat“.
* **§ 38 Abs 1 Satz 1 KOVG:** „Im Falle der Wiederverehelichung erlischt der Anspruch auf Witwen(Witwer)versorgung; an die
  Stelle des Anspruches auf Witwen(Witwer)versorgung tritt ein Anspruch auf Abfertigung in der Höhe des 35fachen
  Monatsbetrages der Grundrente (§ 35 Abs. 2), die der Witwe (dem Witwer) im Monate der Wiederverehelichung zustand.“

* **§ 111 Abs 2 KOVG:** die für Ehegatten und Witwen oder Witwer maßgebenden §§ 34 bis 38 (und weitere) sind „auf eingetragene
  Partner nach dem Bundesgesetz über die eingetragene Partnerschaft“ sinngemäß anzuwenden.
* **§ 67 KOVG:** „sind auf Beträge von vollen 10 Cent zu runden; hiebei sind Beträge unter 5 Cent zu vernachlässigen und
  Beträge von 5 Cent an auf 10 Cent zu ergänzen.“

## Geltungsbeginn

Gerechnet wird mit den oben genannten Fassungen; für Tage davor geben die Funktionen `none`. Inkrafttreten nach § 115 Abs 9
und 10 (§ 35 Abs 3 seit 1. 1. 2005, §§ 36 und 37 und die Aufhebung des früheren § 38 Abs 1 letzter Satz seit 1. 7. 2005).
Übergangsregel (Art. III einer früheren Novelle): Wer nach § 38 in der bis 31. 12. 1981 geltenden Fassung abgefertigt wurde,
fällt nicht unter `lebtAuf` (`none` für ein Erlöschen vor 1982). Ansprüche und Todesfälle vor den genannten Tagen sind nicht
gerechnet.

## Rechtsprechung

* VwGH 91/09/0178, 30. 10. 1991 (`ECLI:AT:VWGH:1991:1991090178`): Die Aufzählung der Unterarten in § 34 ist taxativ; Witwe
  ist nur, wer mit dem Verstorbenen im Zeitpunkt seines Todes in rechtlich aufrechter Ehe lebte, nicht die Lebensgefährtin. Für
  eingetragene Partner gilt seit 1. 1. 2010 § 111 Abs 2.
* VwGH 1437/70, 18. 12. 1970: Die Versorgung nach § 37 Abs 1 setzt eine im Zeitpunkt des Todes aufrechte, nicht bloß eine
  ruhende Unterhaltsverpflichtung voraus.
* VwGH 90/09/0083, 22. 11. 1990, und 81/09/0043, 28. 4. 1982: § 38 Abs 2 Z 1 stellt auf den Anspruch auf Versorgung
  schlechthin ab, nicht auf den ausgezahlten Betrag; auch der Anspruch gegen einen Sozialversicherungsträger zählt.
* VwGH 1948/62, 10. 10. 1963 (zu § 35a in der Fassung BGBl. Nr. 319/1961, **Analogie**): Zum Einkommen nach § 35a Abs 2
  gehören auch Witwengrundrente und Zusatzrente.

## Befunde

* **Eine Lebensgefährtin bekommt keine Witwenrente (`lebensgefaehrtin_nie`):** auch wenn der Tod Folge der
  Dienstbeschädigung war; eingetragene Partner sind dagegen gleichgestellt (`partner_wie_witwe`).
* **Die Ehe muss nur dann ein Jahr gedauert haben, wenn sie nach dem schädigenden Ereignis geschlossen wurde, und auch dann
  nicht, wenn ein versorgungsberechtigtes Kind daraus stammt (`ehe_vor_ereignis_keine_jahresfrist`, `kind_hebt_jahresfrist`).**
* **Die Abfertigung bei Wiederverehelichung ist das 35fache der Grundrente des Monats (`abfertigung_fuenfunddreissig`); wer
  einen Schwerbeschädigten heiratet, verliert die Rente nicht (`heirat_schwerbeschaedigter`).**

**Annahmen:** (1) Die Ehedauer von einem Jahr ist sicher erfüllt, wenn der Tod nach dem Jahrestag liegt, sicher nicht, wenn er
vor dem Vortag liegt; am Vortag und am Jahrestag bleibt es `offen` (der Text nennt keine Zählweise). Ebenso die zweieinhalb
Jahre (30 Monate) nach § 38 Abs 2 Z 3. (2) Die Höhe der Grundrente für erwerbsunfähige Schwerbeschädigte (§ 11 Abs 1) und der
Richtsatz nach § 293 ASVG sind Eingaben. (3) Die Zulage nach § 35a (zwei Drittel, Halbierung) wird in ganzen Cent
gerechnet und dann nach § 67 auf 10 Cent gerundet. (3a) Die Beträge, die vom Einkommen abhängen, werden nur bei der Erstfestsetzung
gerechnet (`erstfestsetzung`): Seit 1. 2. 2017 werden zuerkannte Renten nicht mehr neu bemessen, sondern als
Leistungsbetrag fortgeführt (§ 113j Abs 1 Z 1 bis 3); sonst `none`. (4) Gerechnet wird nur für die hier gelesene Fassung; vor deren Beginn `none`.

## Nicht modelliert

* § 35 Abs 4 (Entscheidung von Amts wegen über die Zusatzrente), § 35a Abs 4 (Witwen nach vor 1950 bzw. 1960 Verstorbenen).
* Ob der Tod Folge der Dienstbeschädigung war (Kausalität, `KOVG.Anspruch`) und ob Gemeinschaft aus alleinigem Verschulden
  fehlte: Eingaben.
* § 38 Abs 3 Satz 2 und 3 (Witwen aus der Zeit vor 1950), § 38 Abs 4 (günstigere Versorgung bei mehreren Ansprüchen).

@nicht-modelliert 10008166/p111/abs1: Verweise auf andere Bundesgesetze in der jeweiligen Fassung.
@nicht-modelliert 10008166/p35/abs4: Entscheidung von Amts wegen; kein Rechenschritt.
@nicht-modelliert 10008166/p38/abs3/satz2: Witwen aus der Zeit vor 1950.
@nicht-modelliert 10008166/p38/abs3/satz3: Fälligkeit dieser Altfälle.
@nicht-modelliert 10008166/p38/abs4: günstigere Versorgung: Vergleich zweier Ansprüche ohne eigene Rechenregel.
@nicht-modelliert 10008166/p35a/abs4: Witwen nach vor dem 1. 1. 1950 bzw. 1. 7. 1960 Verstorbenen; nur Altfälle von damals.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 34 bis 38 KOVG, VwGH 91/09/0178, 90/09/0083 | `lebensgefaehrtin_nie`, `kind_hebt_jahresfrist`, `abfertigung_fuenfunddreissig`

namespace AustrianLawLean.KOVG.Witwenrente

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.KOVG.Leistungsbetrag (zeitpunkt)

/-- § 67 KOVG: auf volle 10 Cent, unter 5 Cent weg, ab 5 Cent auf.
@key 10008166/p67 -/
def runden10 (cent : Nat) : Nat := (cent + 5) / 10 * 10

/-- § 67: 4 Cent weg, 5 Cent auf. -/
theorem runden_grenze : runden10 104 = 100 ∧ runden10 105 = 110 ∧ runden10 93603 = 93600 := by decide

/-- Ist eine Dauer, die am Tag `ende` abläuft (Jahrestag), am `stichtag` erfüllt? Nach `ende` `.ja`, vor dem Vortag `.nein`,
am Vortag und am Jahrestag `.offen` (Annahme 1). -/
def dauerErfuellt (ende stichtag : Datum) : Wertung :=
  if Datum.lt stichtag (Datum.vortag ende) then .nein
  else if Datum.lt ende stichtag then .ja else .offen

/-- Beide Seiten des Jahrestags. -/
theorem kovg_dauer_grenzen :
    dauerErfuellt ⟨2026, 3, 1⟩ ⟨2026, 2, 27⟩ = .nein ∧ dauerErfuellt ⟨2026, 3, 1⟩ ⟨2026, 2, 28⟩ = .offen ∧
    dauerErfuellt ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ = .offen ∧ dauerErfuellt ⟨2026, 3, 1⟩ ⟨2026, 3, 2⟩ = .ja := by decide

/-- § 34 Satz 1 und 2 und § 36 KOVG: Ist der Tod im Sinn der Hinterbliebenenrente berücksichtigt? `folge`: Folge einer
Dienstbeschädigung (§ 34 Satz 1); `anerkanntesLeidenMitRente`: an einem als Dienstbeschädigung anerkannten Leiden gestorben,
für das bis zum Tod Anspruch auf Beschädigtenrente bestand (§ 34 Satz 2, gilt stets); `schwerbeschaedigt`: der Verstorbene war
Schwerbeschädigter (§ 36).
@key 10008166/p34
@key 10008166/p36 -/
def todZaehlt (folge anerkanntesLeidenMitRente schwerbeschaedigt : Bool) : Bool :=
  folge || anerkanntesLeidenMitRente || schwerbeschaedigt

/-- § 34 und § 36: ein Tod ohne Zusammenhang zählt für die Witwe nur bei einem Schwerbeschädigten. -/
theorem tod_zaehlt_beispiel :
    todZaehlt false true false = true ∧ todZaehlt false false true = true ∧ todZaehlt false false false = false := by decide

/-- Die Stellung der Person zum Verstorbenen. -/
inductive Stellung where
  /-- Im Zeitpunkt des Todes in rechtlich aufrechter Ehe. -/
  | witwe
  /-- Ehe für nichtig erklärt, aufgehoben oder geschieden. `unterhaltAufrecht`: Unterhalt zur Zeit des Todes auf Grund
  Urteils, Vergleichs oder vorher eingegangener Verpflichtung geschuldet und nicht bloß ruhend (§ 37 Abs 1). `aufgeloest`: Tag,
  an dem die Ehe endete; bis dahin läuft die Ehedauer. -/
  | geschieden (unterhaltAufrecht : Bool) (aufgeloest : Datum)
  /-- Im Zeitpunkt des Todes eingetragener Partner (§ 111 Abs 2). -/
  | eingetragenerPartner
  | lebensgefaehrtin
  deriving DecidableEq, Repr

/-- § 37 Abs 1 und 2 KOVG: die Lage der Ehe.
* `alleinschuld`: Die Ehegatten lebten aus alleinigem Verschulden der überlebenden Person nicht in ehelicher Gemeinschaft.
* `ereignisVorEhe`: Die Ehe wurde erst nach dem schädigenden Ereignis geschlossen.
* `kind`: Der Ehe entstammt ein versorgungsberechtigtes Kind.
* `frueherVerheiratet`: Die Personen waren schon früher miteinander verheiratet und der Anspruch wäre bei Fortdauer der
  früheren Ehe nicht ausgeschlossen gewesen. -/
structure Ehe where
  stellung : Stellung
  alleinschuld : Bool
  ereignisVorEhe : Bool
  heirat : Datum
  tod : Datum
  kind : Bool
  frueherVerheiratet : Bool
  deriving DecidableEq, Repr

/-- § 37 Abs 1: Endete die Ehe ohne aufrechten Unterhaltsanspruch? -/
def ohneUnterhalt : Stellung → Bool
  | .geschieden false _ => true
  | _ => false

/-- § 37 Abs 2 Z 2: der Tag, bis zu dem die Ehe (Partnerschaft) gedauert hat. -/
def eheEnde (e : Ehe) : Datum :=
  match e.stellung with
  | .geschieden _ a => a
  | _ => e.tod

/-- § 34, § 36 und § 37 KOVG: Gebührt Witwen- oder Witwerrente dem Grunde nach? `tod`: `todZaehlt`. `none` vor dem 1. 7. 2005
(Fassung der §§ 36 und 37), für eingetragene Partner vor dem 1. 1. 2010 (§ 111 Abs 2) und bei einem Tod vor der Heirat.
`.offen` nur am Rand der Jahresfrist.
@key 10008166/p37/abs1
@key 10008166/p37/abs2
@key 10008166/p37/abs1/z1
@key 10008166/p37/abs1/z2
@key 10008166/p37/abs2/z1
@key 10008166/p37/abs2/z2
@key 10008166/p111/abs2 -/
def anspruch (stichtag : Datum) (tod : Bool) (e : Ehe) : Option Wertung :=
  if Datum.lt stichtag ⟨2005, 7, 1⟩ || Datum.lt e.tod e.heirat ||
      (e.stellung == .eingetragenerPartner &&
        (Datum.lt stichtag ⟨2010, 1, 1⟩ || Datum.lt e.tod ⟨2010, 1, 1⟩)) then none
  else some (
    if !tod then .nein
    else if e.stellung == .lebensgefaehrtin || ohneUnterhalt e.stellung then .nein
    else if e.alleinschuld then .nein
    else if !e.ereignisVorEhe || e.kind || e.frueherVerheiratet then .ja
    else dauerErfuellt (Datum.plusJahre e.heirat 1) (eheEnde e))

/-- Ehe 2000, Ereignis vorher, Tod 2026. -/
def musterEhe : Ehe :=
  { stellung := .witwe, alleinschuld := false, ereignisVorEhe := false, heirat := ⟨2000, 5, 1⟩, tod := ⟨2026, 3, 2⟩,
    kind := false, frueherVerheiratet := false }

/-- Nach dem Ereignis am 1. 3. 2025 geheiratet. -/
def musterSpaet : Ehe := { musterEhe with ereignisVorEhe := true, heirat := ⟨2025, 3, 1⟩, tod := ⟨2026, 2, 27⟩ }

/-- § 37: alle Ausgänge. -/
theorem kovg_anspruch_beispiele :
    anspruch ⟨2026, 3, 3⟩ true musterEhe = some .ja ∧ anspruch ⟨2026, 3, 3⟩ false musterEhe = some .nein ∧
    anspruch ⟨2026, 3, 3⟩ true musterSpaet = some .nein ∧
    anspruch ⟨2026, 3, 3⟩ true { musterSpaet with tod := ⟨2026, 3, 1⟩ } = some .offen ∧
    anspruch ⟨2026, 3, 3⟩ true { musterSpaet with tod := ⟨2026, 3, 2⟩ } = some .ja ∧
    anspruch ⟨2026, 3, 3⟩ true { musterEhe with stellung := .geschieden true ⟨2020, 1, 1⟩ } = some .ja ∧
    anspruch ⟨2026, 3, 3⟩ true { musterEhe with stellung := .geschieden false ⟨2020, 1, 1⟩ } = some .nein ∧
    anspruch ⟨2026, 3, 3⟩ true { musterEhe with alleinschuld := true } = some .nein ∧
    anspruch ⟨2005, 6, 30⟩ true musterEhe = none ∧
    anspruch ⟨2026, 3, 3⟩ true { musterEhe with heirat := ⟨2026, 3, 3⟩ } = none ∧
    anspruch ⟨2026, 12, 26⟩ true { musterSpaet with stellung := .geschieden true ⟨2025, 5, 1⟩, tod := ⟨2026, 6, 1⟩ } =
      some .nein := by decide

/-- § 111 Abs 2: Der eingetragene Partner steht der Witwe gleich. -/
theorem partner_wie_witwe :
    anspruch ⟨2026, 12, 26⟩ true { musterEhe with stellung := .eingetragenerPartner } = anspruch ⟨2026, 12, 26⟩ true musterEhe := by
  decide

/-- § 34 mit VwGH 91/09/0178: Die Lebensgefährtin bekommt nie Witwenrente. -/
theorem lebensgefaehrtin_nie (tod : Bool) (e : Ehe) (h : e.stellung = .lebensgefaehrtin) (a : Wertung)
    (ha : anspruch ⟨2026, 12, 26⟩ tod e = some a) : a = .nein := by
  have hd : Datum.lt ⟨2026, 12, 26⟩ ⟨2005, 7, 1⟩ = false := by decide
  simp [anspruch, hd, h] at ha
  exact ha.2.symm

/-- Zu `lebensgefaehrtin_nie`. -/
example : Wertung.nein = .nein :=
  lebensgefaehrtin_nie true { musterEhe with stellung := .lebensgefaehrtin } rfl _ (by decide)

/-- § 37 Abs 2 Z 2: Eine vor dem Ereignis geschlossene Ehe braucht keine Dauer, auch nicht bei Tod am Hochzeitstag. -/
theorem ehe_vor_ereignis_keine_jahresfrist (heirat tod : Datum) (hv : Datum.lt tod heirat = false) :
    anspruch ⟨2026, 12, 26⟩ true { musterEhe with heirat := heirat, tod := tod } = some .ja := by
  have hd : Datum.lt ⟨2026, 12, 26⟩ ⟨2005, 7, 1⟩ = false := by decide
  have hs : (Stellung.witwe == Stellung.lebensgefaehrtin) = false := by decide
  simp [anspruch, hd, hv, musterEhe, ohneUnterhalt, hs]

/-- Zu `ehe_vor_ereignis_keine_jahresfrist`. -/
example : anspruch ⟨2026, 12, 26⟩ true { musterEhe with heirat := ⟨2026, 5, 1⟩, tod := ⟨2026, 5, 1⟩ } = some .ja :=
  ehe_vor_ereignis_keine_jahresfrist _ _ (by decide)

/-- § 37 Abs 2 Z 2: Ein versorgungsberechtigtes Kind aus der Ehe hebt die Jahresfrist auf, egal wie kurz die Ehe war. -/
theorem kind_hebt_jahresfrist (heirat tod : Datum) (hv : Datum.lt tod heirat = false) :
    anspruch ⟨2026, 12, 26⟩ true { musterSpaet with heirat := heirat, tod := tod, kind := true } = some .ja := by
  have hd : Datum.lt ⟨2026, 12, 26⟩ ⟨2005, 7, 1⟩ = false := by decide
  have hs : (Stellung.witwe == Stellung.lebensgefaehrtin) = false := by decide
  simp [anspruch, hd, hv, musterSpaet, musterEhe, ohneUnterhalt, hs]

/-- Zu `kind_hebt_jahresfrist`. -/
example : anspruch ⟨2026, 12, 26⟩ true { musterSpaet with heirat := ⟨2026, 1, 1⟩, tod := ⟨2026, 2, 1⟩, kind := true } =
    some .ja := kind_hebt_jahresfrist _ _ (by decide)

/-! ## Höhe (§ 35) -/

/-- § 35 Abs 2 KOVG mit § 63 Abs 3 und 4: Grundrente der Witwe: 40 vH der Grundrente für erwerbsunfähige Schwerbeschädigte
(`erwerbsunfaehig`, in Cent), auf volle 10 Cent gerundet (unter 5 Cent weg, ab 5 Cent aufwärts).
@key 10008166/p35/abs1
@key 10008166/p35/abs2 -/
def grundrente (erwerbsunfaehig : Nat) : Nat := (erwerbsunfaehig * 40 / 100 + 5) / 10 * 10

/-- § 35 Abs 2: 1 000,00 € ergeben 400,00 €; 412,93 € ergeben 165,20 €. -/
theorem grundrente_beispiele : grundrente 100000 = 40000 ∧ grundrente 41293 = 16520 ∧ grundrente 41285 = 16510 ∧
    grundrente 41288 = 16520 := by decide

/-- § 35 Abs 2 KOVG: die Witwengrundrente in Cent im Jahr des Stichtags (`KOVG.Rente.erwerbsunfaehigCent`: 2026 und 2027;
sonst `none`). -/
def grundrenteAm (stichtag : Datum) : Option Nat :=
  (AustrianLawLean.KOVG.Rente.erwerbsunfaehigCent stichtag).map grundrente

/-- § 35 Abs 2: 2026 sind es 313,50 € (BGBl. II Nr. 247/2025), 2027 324,20 € (BGBl. II Nr. 409/2026 Art. I § 3 Abs 3). -/
theorem kovg_witwengrundrente_2027 :
    grundrenteAm ⟨2026, 12, 31⟩ = some 31350 ∧ grundrenteAm ⟨2027, 1, 1⟩ = some 32420 ∧
    grundrenteAm ⟨2028, 1, 1⟩ = none := by decide

/-- § 35 Abs 3 KOVG: Zusatzrente in Cent: Richtsatz (§ 293 Abs 1 Satz 1 lit b ASVG), je waisenrentenberechtigtem Kind um den
Kinderbetrag erhöht (beide Beträge vorher nach § 63 Abs 3 gerundet, Satz 2), minus das Einkommen ohne die Grundrente, das
Ergebnis nach § 67 gerundet. `none` vor dem 1. 1. 2005 und, seit
§ 113j gilt, außer bei der Erstfestsetzung.
@key 10008166/p35/abs3 -/
def zusatzrente (stichtag : Datum) (erstfestsetzung : Bool) (richtsatz kinderbetrag kinder einkommenOhneGrundrente : Nat) :
    Option Nat :=
  if Datum.lt stichtag ⟨2005, 1, 1⟩ || (!erstfestsetzung && Datum.le zeitpunkt stichtag) then none
  else some (runden10 (runden10 richtsatz + kinder * runden10 kinderbetrag - einkommenOhneGrundrente))

/-- § 35 Abs 3: mit angenommenen Werten 1 200 € Richtsatz, 200 € je Kind und 900 € Einkommen: 700 € bei zwei Kindern. -/
theorem zusatzrente_beispiel :
    zusatzrente ⟨2026, 1, 1⟩ true 120000 20000 2 90000 = some 70000 ∧
    zusatzrente ⟨2026, 1, 1⟩ true 120000 20000 0 120000 = some 0 ∧
    zusatzrente ⟨2026, 1, 1⟩ true 130839 0 0 90005 = some 40840 ∧
    zusatzrente ⟨2026, 1, 1⟩ false 120000 20000 0 0 = none ∧ zusatzrente ⟨2016, 1, 1⟩ false 120000 20000 0 0 = some 120000 ∧
    zusatzrente ⟨2004, 12, 31⟩ true 120000 20000 0 0 = none := by decide

/-! ## Zulage für Witwen nach Pflegezulagenbeziehern (§ 35a) -/

/-- § 35a KOVG: die Lage.
* `zwoelfMonate`: in den letzten zwei Jahren vor dem Tod insgesamt zwölf Monate Pflegezulage der Stufe III bis V oder
  gleich hohe Blindenzulage bezogen.
* `fuenfJahreAnspruch`: vor dem Tod ununterbrochen fünf Jahre lang rechtskräftiger Anspruch auf eine dieser Zulagen.
* `eheFuenfJahre`: Die Ehe dauerte mindestens fünf Jahre (Abs 1); `gemeinschaftBisTod`.
* `eheMitHilflosemUnterFuenfJahre`: Die Ehe mit dem hilflosen (blinden) Ehegatten dauerte weniger als fünf Jahre (Abs 3).
* `altersunterschiedUeber30`, `kind` (versorgungsberechtigtes Kind aus der Ehe), `beantragt`. -/
structure Zulage where
  zwoelfMonate : Bool
  fuenfJahreAnspruch : Bool
  eheFuenfJahre : Bool
  gemeinschaftBisTod : Bool
  eheMitHilflosemUnterFuenfJahre : Bool
  altersunterschiedUeber30 : Bool
  kind : Bool
  beantragt : Bool
  deriving DecidableEq, Repr

/-- § 35a Abs 1 KOVG: Gebührt die Zulage dem Grunde nach?
@key 10008166/p35a/abs1 -/
def zulageDemGrunde (z : Zulage) : Bool :=
  z.beantragt && (z.zwoelfMonate || z.fuenfJahreAnspruch) && z.eheFuenfJahre && z.gemeinschaftBisTod

/-- § 35a Abs 3 KOVG: Halbierung bei kurzer Ehe mit dem hilflosen Ehegatten oder mehr als 30 Jahren Altersunterschied, außer
mit versorgungsberechtigtem Kind.
@key 10008166/p35a/abs3 -/
def halbiert (z : Zulage) : Bool :=
  (z.eheMitHilflosemUnterFuenfJahre || z.altersunterschiedUeber30) && !z.kind

/-- § 35a Abs 2 und 3 KOVG: monatliche Zulage in Cent. `stufenbetrag`: Betrag der Pflege- oder Blindenzulage, die dem
Verstorbenen beim Tod zuerkannt war; `einkommen`: nach § 13, mit Grundrente und Zusatzrente (VwGH 1948/62, Analogie);
`renten`: Grundrente plus Zusatzrente. Die Zulage gebührt, soweit das Einkommen die Summe aus Renten und zwei Dritteln nicht
erreicht, höchstens zwei Drittel (bei Halbierung die Hälfte). `none`, wenn sie dem Grunde nach nicht gebührt, und, seit § 113j gilt, außer bei der
Erstfestsetzung. Lesart: Die Halbierung wirkt auf den errechneten Betrag; gerundet nach § 67.
@key 10008166/p35a/abs2 -/
def zulageCent (z : Zulage) (stichtag : Datum) (erstfestsetzung : Bool) (stufenbetrag renten einkommen : Nat) :
    Option Nat :=
  if Datum.lt stichtag ⟨1982, 1, 1⟩ || !zulageDemGrunde z || (!erstfestsetzung && Datum.le zeitpunkt stichtag) then none
  else
    let zwei := stufenbetrag * 2 / 3
    let voll := min zwei (renten + zwei - einkommen)
    some (runden10 (if halbiert z then voll / 2 else voll))

/-- Alle Voraussetzungen, volle Höhe. -/
def musterZulage : Zulage :=
  { zwoelfMonate := true, fuenfJahreAnspruch := false, eheFuenfJahre := true, gemeinschaftBisTod := true,
    eheMitHilflosemUnterFuenfJahre := false, altersunterschiedUeber30 := false, kind := false, beantragt := true }

/-- § 35a: volle, gekappte, halbe und keine Zulage (Stufenbetrag 900 €, Renten 1 000 €). -/
theorem zulage_beispiele :
    zulageCent musterZulage ⟨2026, 1, 1⟩ true 90000 100000 100000 = some 60000 ∧ zulageCent musterZulage ⟨2026, 1, 1⟩ true 90000 100000 130000 = some 30000 ∧
    zulageCent musterZulage ⟨2026, 1, 1⟩ true 90000 100000 160000 = some 0 ∧ zulageCent musterZulage ⟨2026, 1, 1⟩ true 90000 100000 0 = some 60000 ∧
    zulageCent { musterZulage with altersunterschiedUeber30 := true } ⟨2026, 1, 1⟩ true 90000 100000 0 = some 30000 ∧
    zulageCent { musterZulage with altersunterschiedUeber30 := true, kind := true } ⟨2026, 1, 1⟩ true 90000 100000 0 = some 60000 ∧
    zulageCent { musterZulage with eheFuenfJahre := false } ⟨2026, 1, 1⟩ true 90000 100000 0 = none ∧
    zulageCent { musterZulage with zwoelfMonate := false, fuenfJahreAnspruch := true } ⟨2026, 1, 1⟩ true 90000 100000 0 = some 60000 ∧
    zulageCent { musterZulage with beantragt := false } ⟨2026, 1, 1⟩ true 90000 100000 0 = none ∧
    zulageCent musterZulage ⟨2026, 1, 1⟩ false 90000 100000 0 = none := by decide

/-! ## Wiederverehelichung (§ 38) -/

/-- § 38 Abs 1 und 3 KOVG: die Folge einer Wiederverehelichung. -/
inductive Heiratsfolge where
  /-- Der Anspruch erlischt; an seine Stelle tritt die Abfertigung in Cent. -/
  | abfertigung (cent : Nat)
  /-- Die Versorgung bleibt; eine Zulage nach § 35a ist auf die Dauer der Ehe einzustellen (§ 38 Abs 3 Satz 1). -/
  | bleibtOhneZulage
  deriving DecidableEq, Repr

/-- § 38 Abs 1 und 3 KOVG: `grund` ist der Monatsbetrag der Grundrente im Monat der Wiederverehelichung, `schwer`: Die neue
Ehe (oder eingetragene Partnerschaft, § 111 Abs 2) wird mit einem Schwerbeschädigten geschlossen. Bis wann die Rente noch
gezahlt wird, rechnet `Leistungsbeginn.gezahltNachErloeschen`. `none` vor dem 1. 7. 2005.
@key 10008166/p38/abs1
@key 10008166/p38/abs3/satz1 -/
def heirat (stichtag : Datum) (grund : Nat) (schwer : Bool) : Option Heiratsfolge :=
  if Datum.lt stichtag ⟨2005, 7, 1⟩ then none
  else some (if schwer then .bleibtOhneZulage else .abfertigung (35 * grund))

/-- § 38 Abs 1: 165,20 € Grundrente ergeben 5 782 € Abfertigung. -/
theorem abfertigung_fuenfunddreissig :
    heirat ⟨2026, 1, 1⟩ 16520 false = some (.abfertigung 578200) ∧ heirat ⟨2005, 6, 30⟩ 16520 false = none := by decide

/-- § 38 Abs 3: Wer einen Schwerbeschädigten heiratet, verliert die Versorgung nicht. -/
theorem heirat_schwerbeschaedigter : heirat ⟨2026, 1, 1⟩ 16520 true = some .bleibtOhneZulage := by decide

/-- § 38 Abs 2 KOVG: die aufgelöste neue Ehe.
* `antrag`; `aufgeloest`: durch Tod, Scheidung, Aufhebung oder Nichtigerklärung.
* `vollerAnspruchAusNeuerEhe`: Versorgung oder Unterhalt aus dieser Ehe in Höhe der vollen Witwenversorgung (§§ 35, 36),
  brutto und auch gegen einen Sozialversicherungsträger (VwGH 90/09/0083, 81/09/0043).
* `eigenesVerschulden`: alleiniges oder überwiegendes Verschulden an der Auflösung (bei Nichtigerklärung: nicht schuldlos).
* `abfertigungBezogen`, `erloschen`: Tag des seinerzeitigen Erlöschens. -/
structure Aufloesung where
  antrag : Bool
  aufgeloest : Bool
  vollerAnspruchAusNeuerEhe : Bool
  eigenesVerschulden : Bool
  abfertigungBezogen : Bool
  erloschen : Datum
  deriving DecidableEq, Repr

/-- § 38 Abs 2 KOVG: Lebt die Versorgung wieder auf? Die zweieinhalb Jahre (30 Monate) laufen nur bei Abfertigung. `none` vor
dem 1. 7. 2005 und bei Erlöschen mit Abfertigung vor 1982 (Übergangsregel).
@key 10008166/p38/abs2
@key 10008166/p38/abs2/z1
@key 10008166/p38/abs2/z2
@key 10008166/p38/abs2/z3 -/
def lebtAuf (stichtag : Datum) (a : Aufloesung) : Option Wertung :=
  if Datum.lt stichtag ⟨2005, 7, 1⟩ || (a.abfertigungBezogen && Datum.lt a.erloschen ⟨1982, 1, 1⟩) then none
  else some (
    if !(a.antrag && a.aufgeloest) || a.vollerAnspruchAusNeuerEhe || a.eigenesVerschulden then .nein
    else if a.abfertigungBezogen then dauerErfuellt (Datum.plusMonate a.erloschen 30) stichtag
    else .ja)

/-- Erlöschen am 10. 1. 2024 mit Abfertigung. -/
def musterAufloesung : Aufloesung :=
  { antrag := true, aufgeloest := true, vollerAnspruchAusNeuerEhe := false, eigenesVerschulden := false,
    abfertigungBezogen := true, erloschen := ⟨2024, 1, 10⟩ }

/-- § 38 Abs 2: die Grenze der zweieinhalb Jahre und die Ausschlüsse. -/
theorem kovg_wiederaufleben_beispiele :
    lebtAuf ⟨2026, 7, 8⟩ musterAufloesung = some .nein ∧ lebtAuf ⟨2026, 7, 9⟩ musterAufloesung = some .offen ∧
    lebtAuf ⟨2026, 7, 10⟩ musterAufloesung = some .offen ∧ lebtAuf ⟨2026, 7, 11⟩ musterAufloesung = some .ja ∧
    lebtAuf ⟨2024, 2, 1⟩ { musterAufloesung with abfertigungBezogen := false } = some .ja ∧
    lebtAuf ⟨2026, 12, 1⟩ { musterAufloesung with vollerAnspruchAusNeuerEhe := true } = some .nein ∧
    lebtAuf ⟨2026, 12, 1⟩ { musterAufloesung with eigenesVerschulden := true } = some .nein ∧
    lebtAuf ⟨2026, 12, 1⟩ { musterAufloesung with antrag := false } = some .nein ∧
    lebtAuf ⟨2005, 6, 30⟩ musterAufloesung = none ∧
    lebtAuf ⟨2026, 1, 1⟩ { musterAufloesung with erloschen := ⟨1981, 12, 31⟩ } = none := by decide

end AustrianLawLean.KOVG.Witwenrente

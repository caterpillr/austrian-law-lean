import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Gemeinde-Vertragsbedienstetengesetz 2012 Tirol (G-VBG 2012): Vorrückung, Vorrückungsstichtag, Überstellung (§§ 43 bis 45)

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Tiroler Gemeinde-Vertragsbedienstetengesetz 2012 (Gesetzesnummer 20000488), Gesamtfassung vom
27. Dezember 2026. § 43 `LTI40041585` (seit 1. Jänner 2020), § 44 `LTI40055642` und § 45 `LTI40055643` (beide seit
1. September 2026), § 44a `LTI40051684` (seit 1. Jänner 2025), § 157 `LTI40055658`,
§ 86 `LTI40045380`, § 115 `LTI40053716`, § 121 `LTI40052241`, § 149 `LTI40055657`,
§ 124 `LTI40053091`. Frühere Fassungen (nur zum
Vergleich gelesen): § 43 `LTI40038521` (bis Ende 2019, mit demselben Zeitraum) und `LTI40032229` (Fassung 2012: fünf
Jahre für den zweiten Schritt), § 44 `LTI40049689`, `LTI40041541`, `LTI40032230`, § 45 `LTI40051789`.

**§ 43 G-VBG:** Abs 1 „beträgt der für die Vorrückung in die zweite bis 19. Entlohnungsstufe erforderliche Zeitraum
jeweils zwei Jahre und jener für die Vorrückung in die 20. Entlohnungsstufe sechs Jahre.“ Abs 2 „Die Vorrückung findet
an dem auf die Vollendung des zwei- oder sechsjährigen Zeitraumes folgenden 1. Jänner oder 1. Juli statt
(Vorrückungstermin).“ „Die zwei- oder sechsjährige Frist gilt auch dann als am Vorrückungstermin vollstreckt, wenn sie
vor dem Ablauf des dem Vorrückungstermin folgenden 31. März bzw. 30. September endet.“ Abs 3 „rückt nach zwei Jahren in
der Entlohnungsstufe 3 in die Entlohnungsstufe 3a und nach einem Jahr in dieser Entlohnungsstufe in die Entlohnungsstufe
4 vor.“

**§ 44 G-VBG:** Abs 1 „Zeiten nach dem 30. Juni des Jahres, in dem nach der Aufnahme in die erste Schulstufe neun
Schuljahre absolviert worden sind oder worden wären“. Abs 3 „können im öffentlichen Interesse so weit zur Gänze
vorangesetzt werden, als die Tätigkeit für die erfolgreiche Verwendung des Vertragsbediensteten von besonderer Bedeutung
ist.“ Abs 4 „Sonstige Zeiten sind bis zu drei Jahren zur Gänze und bis zu weiteren drei Jahren zur Hälfte
voranzusetzen.“ Abs 8 „nicht innerhalb von drei Monaten nach dem Tag der im Abs. 7 genannten Belehrung mit“, „spätestens
bis zum Ablauf eines Jahres nach dem Tag der Belehrung zu erbringen.“

**§ 44a G-VBG:** „um bis zu drei Entlohnungsstufen höher eingestuft werden“.

**Andere Bestimmungen:** § 121: Für Gesundheits- und Sozialbetreuungsberufe an Krankenanstalten und in Heimen nach
§ 115 (Dienstbeginn nach dem 31. Dezember 2019, Überführung oder Wechsel) gelten die §§ 43 bis 45 nicht. § 86 Abs 1:
„Die Zeit eines Karenzurlaubes ist, soweit im Folgenden nichts anderes bestimmt wird, für Rechte, die von der Dauer des
Dienstverhältnisses abhängen, nicht zu berücksichtigen.“ § 149 Abs 1: Bei Eintritt vor dem 1. Oktober 1995 in ein
ununterbrochenes Dienstverhältnis zu Gebietskörperschaften gilt statt § 44 das VBG 1948. § 149 Abs 4: Bei Dienstbeginn
vor dem 1. September 2026 gelten die §§ 44, 45 und 65 „in der am 31. August 2026 geltenden Fassung weiter“.

**§ 45 G-VBG:** Abs 3 „eine nach Maßgabe des Erreichens eines höheren Monatsentgelts einzuziehende Ergänzungszulage“,
Abs 4 „keine Ergänzungszulage“. Frühere Fassung (`LTI40051789`) Abs 3: bei Überstellung in die Entlohnungsgruppe a ist
die Zeit nur in dem „vier Jahre übersteigenden Ausmaß bei abgeschlossener Hochschulbildung“ bzw. „sechs Jahre
übersteigenden Ausmaß in den übrigen Fällen“ anzusetzen.

**Geltungsbereich (§ 1 G-VBG):** vorausgesetzt, nicht geprüft (Vertragsbedienstete der Gemeinden ohne die Stadt
Innsbruck und der Gemeindeverbände).

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Gesucht am 27. Dezember 2026 in den Rechtssätzen (Norm) der Justiz und des LVwG nach §§ 44, 48, 50, 64 und nach dem
Gesetz insgesamt: keine Treffer.

## Geltungsbeginn

§ 157 Abs 9: Die §§ 44 und 45 in der Fassung der Dienstrechts-Novelle 2026 „sind auf Dienstverhältnisse anzuwenden, die
ab dem 1. September 2026 beginnen.“ Für frühere Dienstverhältnisse gibt `angerechnetHalbmonate` deshalb `none`: Deren
Vorrückungsstichtag folgt der viel längeren früheren Fassung, die nicht modelliert ist. Die Überstellung in die
Entlohnungsgruppe a ist für beide Fassungen gerechnet. Die Vorrückungstermine sind erst ab 2020 gerechnet.

## Befunde

* **Ein Vorrückungsstichtag am 1. April kostet ein halbes Jahr (`stichtag_erster_april`):** Endet der Zweijahreszeitraum
  mit Ablauf des 31. März, endet er nicht „vor dem Ablauf“ dieses Tages; es zählt erst der 1. Juli (**Lesart** zum
  Wortlaut „vor dem Ablauf“).
* **Sonstige Zeiten bringen höchstens viereinhalb Jahre (`sonstige_hoechstens`):** Drei Jahre zur Gänze, drei weitere
  zur Hälfte; alles darüber zählt nicht.
* **Ohne Matura ein Jahr später (`ohne_matura_ein_jahr_spaeter`):** In der Gruppe b kommt ab der Stufe 4 jede Stufe ein
  Jahr nach dem Termin der Grundregel.

## Nicht modelliert

* Der Vorrückungsstichtag für Dienstverhältnisse, die vor dem 1. September 2026 begonnen haben (§ 44 früherer
  Fassungen), samt den Übergangsregeln der Landesgesetze LGBl 83/2016 und 62/2025.
* § 44 Abs 5 und 6 (nach früheren Vorschriften unwirksame und doppelt erfasste Zeiten): Die eingegebenen Zeiten sind
  darum schon bereinigt. Abs 7 und 9 (Belehrung, Eintrag im Dienstvertrag).
* § 43 Abs 3 Satz 2 und § 157 Abs 3 (Stufen 9a und 13a für Verträge aus der Zeit vor 2012).
* § 86 Abs 2 bis 5 (welche Karenzzeiten trotzdem zählen): `stufeAm` bekommt die nicht zählenden Monate als Eingabe.
* § 149 Abs 1 (VBG 1948 § 26 statt § 44) und Abs 2 und 3.
* Dass ein Stichtag an einem Tag, den der Monat nicht hat, auf den Monatsletzten fällt, ist eine **Lesart**.
* § 45a (Wechsel in das Entlohnungsschema Gesundheit und Sozialbetreuung; §§ 122 bis 127 nicht modelliert).
* @nicht-modelliert 20000488/p149/abs1: Eintritt vor dem 1. Oktober 1995: VBG 1948 § 26; nur als Eingabe `alt149`.
* @nicht-modelliert 20000488/p149/abs2: Gleichgestellte Zeiten für die Anwendung dieser Altregel.
* @nicht-modelliert 20000488/p149/abs3: Jubiläumsstichtag, nicht Gegenstand dieses Moduls.
* @nicht-modelliert 20000488/p44/abs5: Früher unwirksame Zeiten: Die Eingaben sind bereinigt.
* @nicht-modelliert 20000488/p44/abs6: Verbot der doppelten Berücksichtigung: Die Eingaben sind bereinigt.
* @nicht-modelliert 20000488/p44/abs7: Belehrung und Feststellung; der Tag der Belehrung ist Eingabe.
* @nicht-modelliert 20000488/p44/abs9: Anführung im Dienstvertrag.
* @nicht-modelliert 20000488/p45/abs1: Begriff der Überstellung; Voraussetzung als Eingaben.
* @nicht-modelliert 20000488/p45/abs3/satz2: Dienstzulagen für eine Verwendung zählen nicht: Die eingegebenen Entgelte sind ohne sie.
* @nicht-modelliert 20000488/p43/abs3/satz2: Überstellung in eine höhere Stufe als 3a (§ 157 Abs 3 sinngemäß).
-/

-- Modultabelle: §§ 43 bis 45 G-VBG 2012 Tirol: Vorrückung, Vorrückungsstichtag, Überstellung | `stichtag_erster_april`, `sonstige_hoechstens`

namespace AustrianLawLean.TirGVBG.Vorrueckung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende

/-! ## Wer dem 8. Abschnitt unterliegt (§§ 115, 121) -/

/-- § 115: Gesundheits- oder Sozialbetreuungsberuf an einer Krankenanstalt oder in einem Altenwohn- oder Pflegeheim
    (`berufInEinrichtung`), mit Dienstbeginn nach dem 31. Dezember 2019 oder Überführung nach § 158 oder Wechsel nach § 45a
    (`uebergeleitet`). Für diese gelten nach § 121 die §§ 37, 39 bis 47, 54, 58, 60, 61, 63, 68 und 68a nicht.
    @key 20000488/p115
    @key 20000488/p121 -/
def achterAbschnitt (berufInEinrichtung uebergeleitet : Bool) (dienstbeginn : Datum) : Bool :=
  berufInEinrichtung && (Datum.lt ⟨2019, 12, 31⟩ dienstbeginn || uebergeleitet)

/-! ## Vorrückung (§ 43) -/

/-- § 43 Abs 1 und 3: die Jahre ab dem Vorrückungsstichtag, nach deren Ablauf die Entlohnungsstufe `stufe` (1 bis 20)
    erreicht ist; `ohneMatura` gilt für die Gruppe b ohne Reifeprüfung.
    @key 20000488/p43/abs1/satz1
    @key 20000488/p43/abs1/satz2 -/
def jahreBis (stufe : Nat) (ohneMatura : Bool) : Nat :=
  let grund := if stufe ≤ 19 then 2 * (stufe - 1) else 36 + 6
  if ohneMatura && decide (4 ≤ stufe) then grund + 1 else grund

/-- § 43 Abs 2: Vorrückungstermin zu dem Tag `jahrestag`, an dem sich der Stichtag zum `n`-ten Mal jährt. Der Zeitraum
    endet am Vortag. Er endet „vor dem Ablauf“ des 31. März, wenn der Jahrestag spätestens der 31. März ist, und vor dem
    Ablauf des 30. September, wenn der Jahrestag spätestens der 30. September ist (**Lesart** zur Zählung: ein Zeitraum
    ab dem Stichtag endet am Vortag des Jahrestags).
    @key 20000488/p43/abs2/satz1
    @key 20000488/p43/abs2/satz2 -/
def termin (jahrestag : Datum) : Datum :=
  if jahrestag.monat ≤ 3 then ⟨jahrestag.jahr, 1, 1⟩
  else if jahrestag.monat ≤ 9 then ⟨jahrestag.jahr, 7, 1⟩
  else ⟨jahrestag.jahr + 1, 1, 1⟩

/-- Der Vorrückungstermin in die Entlohnungsstufe `stufe` bei dem Vorrückungsstichtag `stichtag`.
    @key 20000488/p43/abs1 -/
def terminStufe (stichtag : Datum) (stufe : Nat) (ohneMatura : Bool) : Datum :=
  termin (stichtag.plusJahre (jahreBis stufe ohneMatura))

/-- § 86 Abs 1: Der Stichtag, verschoben um die Monate `nichtWirksam`, die nicht zählen (**Lesart**). -/
def wirksamerStichtag (stichtag : Datum) (nichtWirksam : Nat) : Datum := stichtag.plusMonate nichtWirksam

/-- § 43: die am Tag `tag` erreichte Entlohnungsstufe (1 bis 20). Vor dem 1. Jänner 2020 ist die frühere Fassung maßgebend
    und nicht modelliert (`none`); im 8. Abschnitt gilt § 43 nicht (`none`). `nichtWirksam` sind die vor `tag` liegenden
    Monate Karenzurlaub, die nach § 86 nicht zählen; sie verschieben den Stichtag (`wirksamerStichtag`, **Lesart**). Die Stufe 3a der Gruppe b ohne
    Matura zählt hier als 3 (`inStufe3a`). Für Gruppe b ohne Reifeprüfung mit Vertrag aus der Zeit vor 2012 (§ 157 Abs 3,
    Stufen 9a und 13a, nicht gerechnet) und für übernommene Bedienstete (§ 5) kann die Stufe abweichen.
    @key 20000488/p86/abs1 -/
def stufeAm (abschnitt8 : Bool) (nichtWirksam : Nat) (stichtag tag : Datum) (ohneMatura : Bool) : Option Nat :=
  if abschnitt8 || Datum.lt tag ⟨2020, 1, 1⟩ then none
  else some (1 + ((List.range' 2 19).filter fun k =>
    Datum.le (terminStufe (wirksamerStichtag stichtag nichtWirksam) k ohneMatura) tag).length)

/-- § 43 Abs 3: ob eine Person der Gruppe b ohne Reifeprüfung am Tag `tag` in der Zwischenstufe 3a ist: in der Stufe 3 nach
    `stufeAm`, ab dem Termin nach sechs Jahren. Die nicht zählenden Monate `nichtWirksam` verschieben den Stichtag wie dort.
    Vor 2020 und im 8. Abschnitt (§ 121): `none`.
    @key 20000488/p43/abs3/satz1 -/
def inStufe3a (abschnitt8 : Bool) (nichtWirksam : Nat) (stichtag tag : Datum) : Option Bool :=
  (stufeAm abschnitt8 nichtWirksam stichtag tag true).map fun stufe =>
    stufe == 3 && Datum.le (termin ((wirksamerStichtag stichtag nichtWirksam).plusJahre 6)) tag

/-- 3a nur, wenn die Stufe 3 erreicht ist (folgt unmittelbar aus der Definition). -/
theorem stufe3a_nur_in_stufe3 (a : Bool) (n : Nat) (s t : Datum) (h : inStufe3a a n s t = some true) :
    stufeAm a n s t true = some 3 := by
  unfold inStufe3a at h
  cases hs : stufeAm a n s t true with
  | none => simp [hs] at h
  | some k =>
    simp [hs] at h
    simp [h.1]

/-! ## Vorrückungsstichtag (§ 44, Dienstverhältnisse ab 1. September 2026) -/

/-- § 44 Abs 1: der erste Tag, ab dem Zeiten überhaupt zählen: der 1. Juli nach neun Schuljahren ab dem Schuleintritt im
    Herbst des Jahres `schuleintritt`.
    @key 20000488/p44/abs1 -/
def zeitenAb (schuleintritt : Nat) : Datum := ⟨schuleintritt + 9, 7, 1⟩

/-- § 44 Abs 3 lit a und b: Die Zeit ist zur Gänze voranzusetzen, weil sie im unmittelbar vorangegangenen
    Gemeinde-Dienstverhältnis schon voll berücksichtigt war und die maßgebende Verwendung weiter ausgeübt wird.
    @key 20000488/p44/abs3/satz2 -/
def mussVoll (vorher gleich : Bool) : Bool := vorher && gleich

/-- § 44 Abs 2 bis 4: die Halbmonate, die für `oeffentlichMonate`, `praesenzMonate` und die übrigen Zeiten voranzusetzen
    sind. Die Zeiten nach Abs 4 werden zusammengezählt: bis 36 Monate zur Gänze, die nächsten bis 36 Monate zur Hälfte.
    @key 20000488/p44/abs2/lita
    @key 20000488/p44/abs2/litb
    @key 20000488/p44/abs4 -/
def sonstigeHalbmonate (monate : Nat) : Nat := 2 * min monate 36 + min (monate - 36) 36

/-- § 44 Abs 2 bis 4: angerechnete Halbmonate. `taetigkeit` ist die Zeit nach Abs 3 mit ihrer Wertung. Muss sie voll zählen,
    zählt sie voll; ist sie nicht von besonderer Bedeutung, zählt sie wie die übrigen Zeiten; steht die Bedeutung fest, ohne
    Pflicht zur vollen Anrechnung, oder ist sie offen, entscheidet die Gemeinde nach Abs 3 Satz 1 („können“): `none`.
    Dienstverhältnisse vor dem 1. September 2026 fallen unter die frühere Fassung (§ 149 Abs 4), `alt149` (Eintritt vor dem
    1. Oktober 1995 ohne Unterbrechung) unter das VBG 1948, der 8. Abschnitt unter eigene Regeln: jeweils `none`.
    @key 20000488/p149/abs4
    @key 20000488/p44/abs3/satz1
    @key 20000488/p44/abs2
    @key 20000488/p44/abs3 -/
def angerechnetHalbmonate (abschnitt8 alt149 : Bool) (dienstbeginn : Datum) (oeffentlich praesenz taetigkeit sonstige : Nat)
    (bedeutung : Wertung) (vorher gleich : Bool) : Option Nat :=
  if abschnitt8 || alt149 || Datum.lt dienstbeginn ⟨2026, 9, 1⟩ then none
  else
    let fest := 2 * (oeffentlich + praesenz)
    if taetigkeit == 0 then some (fest + sonstigeHalbmonate sonstige)
    else if mussVoll vorher gleich then some (fest + 2 * taetigkeit + sonstigeHalbmonate sonstige)
    else match bedeutung with
      | .nein => some (fest + sonstigeHalbmonate (taetigkeit + sonstige))
      | _ => none

/-- § 44 Abs 1: der Vorrückungsstichtag, wenn ganze Monate angerechnet sind: Anstellungstag minus angerechnete Monate.
    Bei einem halben Monat sagt der Text nicht, wie viele Tage das sind: `none`. -/
def vorrueckungsstichtag (anstellung : Datum) (halbmonate : Nat) : Option Datum :=
  if halbmonate % 2 ≠ 0 then none
  else
    let m := halbmonate / 2
    let gesamt := anstellung.jahr * 12 + (anstellung.monat - 1)
    if gesamt < m then none
    else
      let neu := gesamt - m
      some ⟨neu / 12, neu % 12 + 1, min anstellung.tag (Datum.tageImMonat (neu / 12) (neu % 12 + 1))⟩

/-- § 44 Abs 8: ob die Fristen für eine Vordienstzeit gewahrt sind: Mitteilung binnen drei Monaten und Nachweis bis zum Ablauf
    eines Jahres nach dem Tag der Belehrung. `ja` heißt nur: die Fristen sind gewahrt. Ob die Zeit nach Abs 1 bis 4 zählt und
    in welchem Ausmaß, ist damit nicht gesagt. Die Verschiebung eines Fristendes an einem freien Tag folgt der Regel des
    Zivilrechts (**Lesart**); ist der Karfreitag erheblich, kann die Antwort `offen` sein. Bei Dienstbeginn vor dem
    1. September 2026 gilt die frühere Fassung: `none`. Für den 8. Abschnitt gilt statt § 44 Abs 8 der gleich lautende § 124
    Abs 5.
    @key 20000488/p44/abs8/satz1
    @key 20000488/p44/abs8/satz2
    @key 20000488/p44/abs8/satz3 -/
def fristenGewahrt (dienstbeginn belehrung mitteilung nachweis : Datum) : Option Wertung :=
  if Datum.lt dienstbeginn ⟨2026, 9, 1⟩ then none else
  let m := Regel.zivilrecht.ende argKalender (belehrung.plusMonate 3).toTag
  let n := Regel.zivilrecht.ende argKalender (belehrung.plusJahre 1).toTag
  some (Wertung.und (m.rechtzeitig mitteilung.toTag) (n.rechtzeitig nachweis.toTag))

/-! ## Höhere Einstufung (§ 44a) -/

/-- § 44a: ob die Einstufung `neu` statt `regulaer` zulässig ist: höchstens drei Stufen höher, und nur wenn es zur Gewinnung
    einer besonders erfahrenen und qualifizierten Person erforderlich ist und die Erfahrung besonders geeignet ist. Eine
    Pflicht besteht nicht („kann“). Vor 2025 und im 8. Abschnitt, wo § 44a nicht gilt (§ 121 lit d; dort § 124 Abs 2 ohne
    Grenze von drei Stufen): `none`.
    @key 20000488/p44a -/
def hoeherZulaessig (stichtag : Datum) (abschnitt8 : Bool) (regulaer neu : Nat) (erforderlich geeignet : Wertung) :
    Option Wertung :=
  if abschnitt8 || Datum.lt stichtag ⟨2025, 1, 1⟩ then none
  else some (if neu < regulaer then .nein
    else if neu == regulaer then .ja
    else if regulaer + 3 < neu then .nein
    else Wertung.und erforderlich geeignet)

/-! ## Überstellung (§ 45) -/

/-- § 45 Abs 3 (frühere Fassung: Abs 4) und Abs 4, 5 (früher 5, 6): die Ergänzungszulage in Cent. `neuesSchema` oder
    `niedrigereGruppe` ist die Voraussetzung. Keine Zulage, wenn für dieselbe Verwendung mehrere Schemata oder Gruppen in Betracht
    kommen oder eine Verwendungsänderung nach § 18 Abs 5 lit b zugrunde liegt. Eine Überstellung in eine höhere Gruppe desselben
    Schemas nennt der Text nicht: `none`, ebenso im 8. Abschnitt, wo § 45 nicht gilt (§ 121 lit e).
    @key 20000488/p45/abs3/satz1
    @key 20000488/p45/abs4
    @key 20000488/p45/abs5 -/
def ergaenzungszulage (abschnitt8 : Bool) (altCent neuCent : Nat)
    (neuesSchema niedrigereGruppe mehrereInBetracht ausVerwendungsaenderung : Bool) : Option Nat :=
  if abschnitt8 || !(neuesSchema || niedrigereGruppe) then none
  else if mehrereInBetracht || ausVerwendungsaenderung then some 0
  else some (altCent - neuCent)

/-- § 45 Abs 2 und frühere Fassung Abs 3: die Monate der bisherigen Zeit, die nach der Überstellung in die Gruppe a zählen.
    Für Dienstverhältnisse ab 1. September 2026 zählt nach Abs 2 die ganze Zeit; davor nur das vier Jahre (mit
    Hochschulbildung) oder sechs Jahre übersteigende Ausmaß. Im 8. Abschnitt gilt § 45 nicht: `none`.
    @key 20000488/p45/abs2 -/
def monateInGruppeA (abschnitt8 : Bool) (dienstbeginn : Datum) (hochschule : Bool) (monate : Nat) : Option Nat :=
  if abschnitt8 then none
  else some (if Datum.lt dienstbeginn ⟨2026, 9, 1⟩ then monate - (if hochschule then 48 else 72) else monate)

/-! ## Sätze -/

/-- Ein Stichtag am 31. März: Der Jahrestag nach zwei Jahren ist der 31. März, die Vorrückung schon am 1. Jänner. -/
theorem stichtag_ende_maerz :
    terminStufe ⟨2025, 3, 31⟩ 2 false = ⟨2027, 1, 1⟩ := by decide +kernel

/-- Ein Stichtag am 1. April: erst am 1. Juli (**Lesart**, siehe Befunde). -/
theorem stichtag_erster_april :
    terminStufe ⟨2025, 4, 1⟩ 2 false = ⟨2027, 7, 1⟩ := by decide +kernel

/-- Die Grenze zum nächsten Jänner: 30. September wirkt am 1. Juli, 1. Oktober erst im folgenden Jänner. -/
theorem stichtag_grenze_september :
    terminStufe ⟨2025, 9, 30⟩ 2 false = ⟨2027, 7, 1⟩ ∧ terminStufe ⟨2025, 10, 1⟩ 2 false = ⟨2028, 1, 1⟩ := by decide +kernel

/-- Die 20. Stufe braucht 42 Jahre, die 19. nur 36. -/
theorem letzter_schritt_sechs_jahre : jahreBis 20 false = jahreBis 19 false + 6 ∧ jahreBis 19 false = 36 := by decide

/-- Jeder Schritt bis zur 19. Stufe braucht zwei Jahre. -/
theorem schritt_zwei_jahre (k : Nat) (h1 : 1 ≤ k) (h2 : k ≤ 18) : jahreBis (k + 1) false = jahreBis k false + 2 := by
  have a : k + 1 ≤ 19 := by omega
  have b : k ≤ 19 := by omega
  simp [jahreBis, a, b]
  omega

/-- Ohne Matura kommt jede Stufe ab der vierten ein Jahr später. -/
theorem ohne_matura_ein_jahr_spaeter (k : Nat) (h : 4 ≤ k) : jahreBis k true = jahreBis k false + 1 := by
  simp [jahreBis, h]

/-- Davor gibt es keinen Unterschied. -/
theorem ohne_matura_unten_gleich (k : Nat) (h : k < 4) : jahreBis k true = jahreBis k false := by
  have : ¬ 4 ≤ k := by omega
  simp [jahreBis, this]

example : jahreBis 5 true = jahreBis 5 false + 1 := ohne_matura_ein_jahr_spaeter 5 (by decide)
example : jahreBis 3 false = jahreBis 2 false + 2 := schritt_zwei_jahre 2 (by decide) (by decide)
example : jahreBis 3 true = jahreBis 3 false := ohne_matura_unten_gleich 3 (by decide)

/-- § 44 Abs 4: Sonstige Zeiten bringen höchstens 54 Monate (viereinhalb Jahre). -/
theorem sonstige_hoechstens (m : Nat) : sonstigeHalbmonate m ≤ 108 := by
  unfold sonstigeHalbmonate; omega

/-- Ab sechs Jahren ist das Höchstmaß erreicht. -/
theorem sonstige_voll_ab_72 (m : Nat) (h : 72 ≤ m) : sonstigeHalbmonate m = 108 := by
  unfold sonstigeHalbmonate; omega

/-- Mehr sonstige Zeit zählt nie weniger. -/
theorem sonstige_monoton (a b : Nat) (h : a ≤ b) : sonstigeHalbmonate a ≤ sonstigeHalbmonate b := by
  unfold sonstigeHalbmonate; omega

example : sonstigeHalbmonate 100 = 108 := sonstige_voll_ab_72 100 (by decide)
example : sonstigeHalbmonate 12 ≤ sonstigeHalbmonate 48 := sonstige_monoton 12 48 (by decide)
example : sonstigeHalbmonate 36 = 72 ∧ sonstigeHalbmonate 37 = 73 := by decide

/-- § 45: Keine Ergänzungszulage, wenn beide Schemata für dieselbe Verwendung in Betracht kommen. -/
theorem keine_zulage_bei_wahl (a n : Nat) (s g v : Bool) (h : (s || g) = true) :
    ergaenzungszulage false a n s g true v = some 0 := by
  simp [ergaenzungszulage, h]

/-- Die Ergänzungszulage füllt genau auf das bisherige Entgelt auf, wenn keine Ausnahme greift. -/
theorem zulage_fuellt_auf (a n : Nat) (s g : Bool) (h : (s || g) = true) (hle : n ≤ a) :
    ergaenzungszulage false a n s g false false = some (a - n) ∧ n + (a - n) = a := by
  constructor
  · simp [ergaenzungszulage, h]
  · omega

example : ergaenzungszulage false 300000 280000 true false true false = some 0 := keine_zulage_bei_wahl _ _ _ _ _ rfl
example : ergaenzungszulage false 300000 280000 true false false false = some 20000 ∧ 280000 + 20000 = 300000 :=
  zulage_fuellt_auf 300000 280000 true false rfl (by decide)

/-! ## Beispiele -/

example : termin ⟨2028, 1, 1⟩ = ⟨2028, 1, 1⟩ := by decide
example : stufeAm false 0 ⟨2020, 5, 1⟩ ⟨2022, 6, 30⟩ false = some 1 := by decide +kernel
example : stufeAm false 0 ⟨2020, 5, 1⟩ ⟨2022, 7, 1⟩ false = some 2 := by decide +kernel
example : stufeAm false 0 ⟨1980, 1, 1⟩ ⟨2026, 9, 1⟩ false = some 20 := by decide +kernel
example : stufeAm false 0 ⟨1980, 1, 1⟩ ⟨2019, 12, 31⟩ false = none := by decide +kernel
example : stufeAm false 0 ⟨2020, 1, 1⟩ ⟨2026, 1, 1⟩ false = some 4 ∧ stufeAm false 36 ⟨2020, 1, 1⟩ ⟨2026, 1, 1⟩ false = some 2 ∧
    stufeAm true 0 ⟨2020, 1, 1⟩ ⟨2026, 1, 1⟩ false = none := by decide +kernel
example : achterAbschnitt true false ⟨2020, 1, 1⟩ = true ∧ achterAbschnitt true false ⟨2019, 12, 31⟩ = false ∧
    achterAbschnitt true true ⟨2019, 12, 31⟩ = true ∧ achterAbschnitt false true ⟨2026, 1, 1⟩ = false := by decide
example : inStufe3a false 0 ⟨2020, 1, 15⟩ ⟨2026, 6, 1⟩ = some true := by decide +kernel
example : inStufe3a false 0 ⟨2020, 1, 15⟩ ⟨2027, 1, 1⟩ = some false := by decide +kernel
-- 36 Monate Karenz ohne Wirkung: am 1. Juli 2020 ist erst die Stufe 2 erreicht, nicht 3a.
example : inStufe3a false 0 ⟨2014, 1, 1⟩ ⟨2020, 7, 1⟩ = some true ∧ inStufe3a false 36 ⟨2014, 1, 1⟩ ⟨2020, 7, 1⟩ = some false ∧
    stufeAm false 36 ⟨2014, 1, 1⟩ ⟨2020, 7, 1⟩ true = some 2 := by decide +kernel
example : stufeAm false 0 ⟨2020, 1, 15⟩ ⟨2026, 6, 1⟩ true = some 3 := stufe3a_nur_in_stufe3 _ _ _ _ (by decide +kernel)
example : zeitenAb 2010 = ⟨2019, 7, 1⟩ := by decide
example : angerechnetHalbmonate false false ⟨2026, 9, 1⟩ 12 6 0 48 .offen false false = some (36 + 72 + 12) := by decide
example : angerechnetHalbmonate false false ⟨2026, 8, 31⟩ 12 6 0 48 .offen false false = none := by decide
example : angerechnetHalbmonate false false ⟨2026, 9, 1⟩ 0 0 24 0 .offen true true = some 48 := by decide
example : angerechnetHalbmonate false false ⟨2026, 9, 1⟩ 0 0 24 24 .nein false false = some 84 := by decide
example : angerechnetHalbmonate false false ⟨2026, 9, 1⟩ 0 0 24 0 .ja false false = none := by decide
example : vorrueckungsstichtag ⟨2026, 9, 1⟩ 120 = some ⟨2021, 9, 1⟩ := by decide
example : vorrueckungsstichtag ⟨2026, 9, 1⟩ 121 = none := by decide
example : fristenGewahrt ⟨2026, 9, 1⟩ ⟨2026, 9, 1⟩ ⟨2026, 12, 1⟩ ⟨2027, 9, 1⟩ = some .ja := by decide +kernel
example : fristenGewahrt ⟨2026, 9, 1⟩ ⟨2026, 9, 1⟩ ⟨2026, 12, 2⟩ ⟨2027, 9, 1⟩ = some .nein := by decide +kernel
example : fristenGewahrt ⟨2026, 9, 1⟩ ⟨2026, 9, 1⟩ ⟨2026, 12, 1⟩ ⟨2027, 9, 2⟩ = some .nein := by decide +kernel
example : angerechnetHalbmonate false true ⟨2026, 9, 1⟩ 0 0 0 1 .nein false false = none := by decide
example : fristenGewahrt ⟨2020, 1, 2⟩ ⟨2020, 1, 2⟩ ⟨2020, 5, 4⟩ ⟨2020, 6, 1⟩ = none := by decide +kernel
example : hoeherZulaessig ⟨2026, 1, 1⟩ false 5 2 .ja .ja = some .nein ∧
    hoeherZulaessig ⟨2026, 1, 1⟩ false 5 5 .nein .nein = some .ja := by decide
example : hoeherZulaessig ⟨2026, 1, 1⟩ false 2 5 .ja .ja = some .ja ∧ hoeherZulaessig ⟨2026, 1, 1⟩ false 2 6 .ja .ja = some .nein ∧
    hoeherZulaessig ⟨2026, 1, 1⟩ false 2 4 .offen .ja = some .offen ∧ hoeherZulaessig ⟨2026, 1, 1⟩ true 2 6 .ja .ja = none := by
  decide
example : ergaenzungszulage false 300000 280000 false false false false = none := by decide
example : ergaenzungszulage false 250000 280000 true false false false = some 0 := by decide
example : monateInGruppeA false ⟨2026, 8, 31⟩ true 60 = some 12 ∧ monateInGruppeA false ⟨2026, 8, 31⟩ false 60 = some 0 ∧
    monateInGruppeA false ⟨2026, 9, 1⟩ true 60 = some 60 ∧ monateInGruppeA true ⟨2026, 9, 1⟩ true 60 = none := by decide

-- Grenztage: 1. Jänner 2020, der Sechsjahrestermin der Stufe 3a und der 1. September 2026.
example : stufeAm false 0 ⟨2010, 1, 1⟩ ⟨2020, 1, 1⟩ false = some 6 := by decide +kernel
example : inStufe3a false 0 ⟨2020, 1, 15⟩ ⟨2025, 6, 1⟩ = some false ∧ inStufe3a false 0 ⟨2020, 1, 15⟩ ⟨2026, 1, 1⟩ = some true := by
  decide +kernel
example : fristenGewahrt ⟨2026, 8, 31⟩ ⟨2026, 9, 1⟩ ⟨2026, 9, 1⟩ ⟨2026, 9, 1⟩ = none := by decide +kernel

end AustrianLawLean.TirGVBG.Vorrueckung

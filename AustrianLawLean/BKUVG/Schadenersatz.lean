import AustrianLawLean.ASVG.Legalzession332
import AustrianLawLean.ASVG.DienstgeberRegress334
import AustrianLawLean.BKUVG.Pflichtversicherung

/-!
# Beamten-Kranken- und Unfallversicherung: Schadenersatz und Haftung (§§ 125 bis 127a B-KUVG)

Fassung: Gesetzesnummer `10008215`. RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Beamten-Kranken- und Unfallversicherungsgesetz (B-KUVG), BGBl. Nr. 200/1967:
§ 125 (`NOR40062266`), § 126 (`NOR12095613`), § 127 (`NOR12095614`), § 127a (`NOR40211640`).

Wer nach dem B-KUVG Leistungen bekommt und den Schaden auch von jemand anderem verlangen kann, verliert diesen Anspruch insoweit an die
Versicherungsanstalt. Schmerzengeld bleibt. Für die nach § 1 Abs 1 Z 25 bis 37 versicherten Dienstnehmerinnen und Dienstnehmer gilt daneben das
Haftungsprivileg des Dienstgebers nach den §§ 333 bis 335 ASVG. Gleiche Regeln sind importiert (`ASVG.Legalzession332`,
`ASVG.Dienstgeberhaftung`, `ASVG.DienstgeberRegress334`).

Zitate:
* **§ 125 Abs 1 Satz 1:** „geht der Anspruch auf die Versicherungsanstalt insoweit über, als diese Leistungen zu erbringen hat oder darüber hinaus als freiwillige Leistung erbringt.“
* **§ 125 Abs 1 Satz 4:** „Ansprüche auf Schmerzengeld gehen auf die Versicherungsanstalt nicht über.“
* **§ 125 Abs 3:** „gegen einen Dienstnehmer, der im Zeitpunkt des schädigenden Ereignisses in derselben Dienststätte wie der Verletzte oder Getötete beschäftigt war, nur geltend machen“
* **§ 127:** „gelten die Bestimmungen des § 1489 des Allgemeinen Bürgerlichen Gesetzbuches.“
* **§ 127a Abs 1:** „unbeschadet der Bestimmungen der §§ 125 bis 127 die §§ 333 bis 335 ASVG anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 1. Jänner 2027 mit `ris.py judikatur "B-KUVG §125"` beim OGH (4 Rechtssätze, alle gelesen) und beim VwGH (0); `"§127a"` bei beiden 0.
§ 126 und § 127 nicht abgefragt.
* **OGH RS0133763 (ECLI:AT:OGH0002:2021:RS0133763):** »Erbringt der öffentlich‑rechtliche Dienstgeber Leistungen an einen infolge (teilweisen) Fremdverschuldens dienstunfähig gewordenen Beamten, die sonst typischerweise ein Sozialversicherungsträger im eigenen Wirkungsbereich zu erbringen hat, sind die sozialversicherungsrechtlichen Legalzessionsnormen analog anzuwenden. Die Analogie erstreckt sich auf das Quotenvorrecht.« Der Satz betrifft den Dienstgeber, nicht die Anstalt; er bestätigt das Quotenvorrecht, das das Modell aus `ASVG.Legalzession332` übernimmt.
* RS0086035 (zu § 125 Abs 3: Verhältnis zum AHG), RS0032718 (Zession auch nach dem Schadensfall) und RS0086033 (keine Rückwirkung beim Inkrafttreten 1967) sind nicht gerechnet.

## Spannungen

### § 127a Abs 1 und der Anspruch nach § 333 ASVG

**Art:** Wortlaut. **Wortlaut:** § 125 hat keinen Satz wie § 332 Abs 3 ASVG, wonach ein Anspruch nach § 333 ASVG nicht übergeht; § 127a erklärt nur die §§ 333 bis 335 ASVG für anwendbar. **Rechtsprechung:** keine gefunden. **Modell:** Bei einem Anspruch nach § 333 ASVG ist der Übergang offen.

### Verjährung des Ersatzanspruchs gegen den Dienstgeber

**Art:** Wortlaut. **Wortlaut:** § 127 verweist für alle Ersatzansprüche nach dem B-KUVG auf § 1489 ABGB; § 127a übernimmt § 337 Abs 1 ASVG (drei Jahre ab rechtskräftiger Feststellung) nicht. **Rechtsprechung:** keine gefunden. **Modell:** § 1489 ABGB, als Lesart.

## Annahmen

1. Die Leistung der Anstalt ist je Schadensposten als gleichartiger und zeitlich gedeckter Betrag Eingabe (wie `ASVG.Legalzession332`).
2. ‚Personen, denen … Leistungen zustehen‘ erfasst auch Angehörige, die einen eigenen Anspruch haben (§ 56).
3. Wer unter § 127a Abs 2 fällt (Lehrling, Dienstnehmer nach § 1 Abs 6), unterläge als Dienstnehmer der Pflichtversicherung nach Z 25 bis 37; ob das zutrifft, ist Eingabe.

## Nicht modelliert

* Der Zeitpunkt des Übergangs und die Wirkung von Zahlung, Vergleich und Verzicht (wie beim ASVG, dort teils nach Rechtsprechung).
* § 335 Abs 2 bis 3 ASVG (Haftung juristischer Personen und Gleichgestellter): über `ASVG.DienstgeberRegress334`.

## Mutationsprüfung

`tools/mutiere.py`: die Mutanten in `haftung127a` und `ersatzAnDieAnstalt` werden durch die Beispiele zu § 127a Abs 2 getötet. Gleichwertig sind die
Vertauschungen in `bleibt125` und `leistungMitFonds125` (Summen, deshalb `leistungMitFonds125` ohne Killer).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 125 bis 127a B-KUVG, OGH RS0133763 | `bkuvg_schmerzengeld_bleibt`, `bkuvg_kollege_nur_bei_grob_oder_verkehr`, `bkuvg_privileg_nur_fuer_dienstnehmer`

namespace AustrianLawLean.BKUVG.Schadenersatz

open AustrianLawLean.ABGB.Schadenersatz (Verschuldensgrad)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.ASVG.Legalzession332
open AustrianLawLean.ASVG.Dienstgeberhaftung
open AustrianLawLean.BKUVG.Pflichtversicherung (Nr)

/-! ## Übergang des Anspruchs (§ 125 Abs 1 und 2) -/

/-- § 125 Abs 1 Sätze 1 und 4: Der auf die Anstalt übergehende Teil eines Ersatzanspruchs nach anderen Vorschriften (`anspruch`, nach
    Mitverschulden, Cent) bei der Leistung, die die Anstalt zu erbringen hat (`pflichtleistung`), und der darüber hinaus erbrachten
    freiwilligen Leistung. `berechtigt`: der Person stehen Leistungen nach dem B-KUVG zu, sonst regelt § 125 nichts (`none`). `anspruchNach333`:
    der Anspruch richtet sich nach § 333 ASVG gegen den Dienstgeber; dafür ist offen (`none`, siehe Spannungen). Schmerzengeld bleibt.
    @key p125/abs1/satz1
    @key p125/abs1/satz4 -/
def uebergang125 (berechtigt anspruchNach333 : Bool) (art : Posten) (anspruch pflichtleistung freiwillig : Nat) : Option Nat :=
  if !berechtigt || anspruchNach333 then none else some (uebergang art false anspruch (pflichtleistung + freiwillig))

/-- Was der verletzten Person nach dem Übergang bleibt. -/
def bleibt125 (berechtigt anspruchNach333 : Bool) (art : Posten) (anspruch pflichtleistung freiwillig : Nat) : Option Nat :=
  (uebergang125 berechtigt anspruchNach333 art anspruch pflichtleistung freiwillig).map (anspruch - ·)

/-- § 125 Abs 1 Satz 2: Zur Leistung zählen auch die nach § 148 Z 2 ASVG verrechneten Aufwendungen des Landesgesundheitsfonds.
    @key p125/abs1/satz2 -/
def leistungMitFonds125 (anstalt fonds : Nat) : Nat := leistungMitFonds anstalt fonds

/-- § 125 Abs 1 Satz 3: Der nicht durch die Sozialversicherung gedeckte Teil der Regresseinnahmen geht abzüglich des anteiligen
    Verwaltungskostenersatzes an den Fonds.
    @key p125/abs1/satz3 -/
def ueberweisungAnFonds125 (ungedeckt verwaltungskostenAnteil : Nat) : Nat := ueberweisungAnFonds ungedeckt verwaltungskostenAnteil

/-- § 125 Abs 2: Soweit die Anstalt Zahlungen anrechnet, die der Ersatzpflichtige in Unkenntnis des Übergangs geleistet hat, erlischt der
    übergegangene Anspruch (die Anstalt kann anrechnen; `angerechnet` ist ihre Wahl, höchstens das Gezahlte).
    @key p125/abs2/satz1
    @key p125/abs2/satz2 -/
def anspruchNachAnrechnung125 (uebergegangen gezahlt angerechnet : Nat) (inUnkenntnis : Bool) : Nat :=
  anspruchNachAnrechnung uebergegangen gezahlt angerechnet inUnkenntnis

/-! ## Regress gegen Kolleginnen und Kollegen (§ 125 Abs 3 und 4) -/

/-- § 125 Abs 3 und 4: Gegen eine Person, die beim Ereignis in derselben Dienststätte beschäftigt war, nur bei Vorsatz oder grober
    Fahrlässigkeit (dann ohne diese Grenze) oder bei einem Verkehrsmittel mit erhöhter Haftpflicht (dann höchstens bis zur Haftpflichtsumme).
    Andere Personen beschränkt Abs 3 nicht. Anders als § 332 Abs 6 ASVG nennt § 125 keine Mitschüler.
    @key p125/abs3/satz1
    @key p125/abs3/z1
    @key p125/abs3/z2
    @key p125/abs4 -/
def regress125 (selbeDienststaette : Bool) (verschulden : Verschuldensgrad) (verkehrsmittel : Bool) (haftpflichtsumme : Nat) : Regress :=
  regressKollege selbeDienststaette verschulden verkehrsmittel haftpflichtsumme

/-! ## Zusammentreffen und Verjährung (§§ 126, 127) -/

/-- § 126: Reicht die Haftpflichtsumme nicht, geht das gerichtlich festgestellte Schmerzengeld vor; die Träger teilen den Rest im Verhältnis
    ihrer Forderungen. Die weitere Haftung des Ersatzpflichtigen bleibt unberührt.
    @key p126/t1/satz1
    @key p126/t1/satz2 -/
def anteil126 (summe festgestelltesSchmerzengeld forderung alleForderungen : Nat) : Nat :=
  anteil336 summe festgestelltesSchmerzengeld forderung alleForderungen

/-- § 127: Für die Verjährung gilt § 1489 ABGB; wessen Kenntnis zählt, ist mit dem Fall vorzugeben.
    @key p127/t1 -/
def verjaehrung127 (f : ABGB.VerjaehrungSchadenersatz.Fall) (klage : AustrianLawLean.AVG.Fristen.Tag) : Wertung :=
  verjaehrung337Abs2 f klage

/-! ## Haftungsprivileg des Dienstgebers (§ 127a) -/

/-- § 127a: Sind die §§ 333 bis 335 ASVG anzuwenden? Für die nach § 1 Abs 1 Z 25 bis 37 Versicherten (samt Z 34 lit a bis c) und für Lehrlinge
    (Z 38) und Dienstnehmer nach § 1 Abs 6, sofern sie als Dienstnehmer der Pflichtversicherung nach Z 25 bis 37 unterliegen würden. Für andere,
    etwa Beamte, regelt § 127a nichts (`false`).
    @key p127a/abs1
    @key p127a/abs2 -/
def privilegGilt (nr : Nr) (alsDienstnehmerZ25bis37 : Bool) : Bool :=
  match nr with
  | .z n => (decide (25 ≤ n) && decide (n ≤ 37)) || (decide (n = 38) && alsDienstnehmerZ25bis37)
  | .z34ab | .z34c => true
  | .abs6 => alsDienstnehmerZ25bis37
  | .z14a | .z14b => false

/-- § 127a mit § 333 ASVG: Was die verletzte Person vom Dienstgeber bekommt (`none`: für sie gilt § 333 ASVG nicht nach § 127a; andere
    Regeln, etwa die Amtshaftung, sind damit nicht beurteilt). -/
def haftung127a (nr : Nr) (alsDienstnehmerZ25bis37 : Bool) (f : Fall) (schaden uvLeistung versicherungssumme : Nat) : Option Ergebnis :=
  if privilegGilt nr alsDienstnehmerZ25bis37 then some (ergebnis f schaden uvLeistung versicherungssumme) else none

/-- § 127a mit § 334 Abs 1 ASVG: Haftet der Dienstgeber der Anstalt für ihre Leistungen? Vorsatz oder grobe Fahrlässigkeit (`none`, wenn
    § 127a nicht gilt). -/
def ersatzAnDieAnstalt (nr : Nr) (alsDienstnehmerZ25bis37 arbeitsunfallOderBK : Bool) (schaediger : Schaediger)
    (vorsatz grobeFahrlaessigkeit : Wertung) : Option Wertung :=
  if privilegGilt nr alsDienstnehmerZ25bis37 then some (ASVG.DienstgeberRegress334.haftet334 arbeitsunfallOderBK schaediger vorsatz grobeFahrlaessigkeit)
  else none

/-! ## Sätze -/

/-- § 125 Abs 1 Satz 4: Schmerzengeld bleibt ganz, bei jeder Leistung der Anstalt. -/
theorem bkuvg_schmerzengeld_bleibt (a l f : Nat) :
    uebergang125 true false .schmerzengeld a l f = some 0 ∧ bleibt125 true false .schmerzengeld a l f = some a := by
  simp [uebergang125, bleibt125, uebergang]

/-- § 125 Abs 3: Ohne Verkehrsmittel und ohne Vorsatz oder grobe Fahrlässigkeit kein Regress gegen die Kollegin der Dienststätte; bei
    Verkehrsmittel und leichtem Verschulden höchstens die Haftpflichtsumme. -/
theorem bkuvg_kollege_nur_bei_grob_oder_verkehr (s : Nat) :
    regress125 true .leicht false s = .ausgeschlossen ∧ regress125 true .grob false s = .keineBeschraenkungNachAbs5 ∧
    regress125 true .vorsatz false s = .keineBeschraenkungNachAbs5 ∧ regress125 true .leicht true s = .bisVersicherungssumme s := by
  simp [regress125, regressKollege]

/-- § 127a: Das Haftungsprivileg gilt genau für Z 25 bis 37 (samt Z 34) und, sofern sie so versichert wären, Lehrlinge und Abs 6. -/
theorem bkuvg_privileg_nur_fuer_dienstnehmer (n : Nat) (h : n < 25) (b : Bool) : privilegGilt (.z n) b = false := by
  have h1 : ¬ 25 ≤ n := by omega
  have h2 : ¬ n = 38 := by omega
  simp [privilegGilt, h1, h2]

/-! ## Beispiele -/

/-- § 127a Abs 2: Bei Lehrlingen und Abs 6 entscheidet, ob sie als Dienstnehmer unter Z 25 bis 37 fielen. -/
example :
    let f : Fall := { schaden := .koerper, arbeitsunfallOderBK := true, schaediger := .dienstgeber, verschulden := .grob }
    haftung127a (.z 38) true f 1000 400 0 = some .keinErsatz ∧ haftung127a (.z 38) false f 1000 400 0 = none ∧
    ersatzAnDieAnstalt .abs6 true true .dienstgeber nein ja = some ja ∧ ersatzAnDieAnstalt .abs6 false true .dienstgeber nein ja = none := by decide

/-- Übergang: Anspruch 1 000, Pflichtleistung 400, freiwillig 100; über die Leistung hinaus nichts; ohne Anspruch nichts geregelt; § 333 offen. -/
example : uebergang125 true false .heilungskosten 1000 400 100 = some 500 ∧ bleibt125 true false .heilungskosten 1000 400 100 = some 500 ∧
    uebergang125 true false .verdienstentgang 300 400 100 = some 300 ∧ uebergang125 true false .sachschaden 1000 0 0 = some 0 ∧
    uebergang125 false false .heilungskosten 1000 400 100 = none ∧ uebergang125 true true .heilungskosten 1000 400 100 = none ∧
    bleibt125 false false .heilungskosten 1000 400 100 = none := by decide

/-- Fonds und Anrechnung. -/
example : leistungMitFonds125 100 40 = 140 ∧ ueberweisungAnFonds125 100 10 = 90 ∧ anspruchNachAnrechnung125 500 300 1000 true = 200 ∧
    anspruchNachAnrechnung125 500 300 100 true = 400 ∧ anspruchNachAnrechnung125 500 300 300 false = 500 := by decide

/-- Regress und Konkurrenz: andere Personen unbeschränkt; Haftpflichtsumme 1 000, Schmerzengeld 400, Forderungen 600 und 300. -/
example : regress125 false .keines false 0 = .keineBeschraenkungNachAbs5 ∧ anteil126 1000 400 600 900 = 400 ∧ anteil126 1000 400 300 900 = 200 ∧
    anteil126 1000 100 600 900 = 600 := by decide

/-- § 127: Kenntnis am 1. März 2023: am 1. März 2026 (Sonntag) noch, am 3. März 2026 zu spät. -/
example :
    let w : ABGB.VerjaehrungSchadenersatz.Wissen := { tatsaechlich := some ⟨2023, 3, 1⟩ }
    let f : ABGB.VerjaehrungSchadenersatz.Fall :=
      { handlung := ⟨2023, 3, 1⟩, schadenseintritt := ⟨2023, 3, 1⟩, schaden := w, schaediger := w, ursache := w,
        geburt := .volljaehrig, hindernis := .keines }
    verjaehrung127 f (AVG.Fristen.Datum.toTag ⟨2026, 3, 1⟩) = ja ∧ verjaehrung127 f (AVG.Fristen.Datum.toTag ⟨2026, 3, 3⟩) = nein := by
  decide +kernel

/-- § 127a: die Gruppen; Z 24 und Z 38 ohne Dienstnehmereigenschaft nicht. -/
example : privilegGilt (.z 25) false = true ∧ privilegGilt (.z 37) false = true ∧ privilegGilt (.z 24) true = false ∧
    privilegGilt (.z 38) true = true ∧ privilegGilt (.z 38) false = false ∧ privilegGilt (.z 39) true = false ∧
    privilegGilt .z34ab false = true ∧ privilegGilt .z34c false = true ∧ privilegGilt .abs6 true = true ∧
    privilegGilt .abs6 false = false ∧ privilegGilt .z14a true = false ∧ privilegGilt .z14b true = false := by decide

/-- § 127a: Grobe Fahrlässigkeit des Dienstgebers gibt der verletzten Person nichts, der Anstalt aber Ersatz; ein Beamter fällt nicht darunter. -/
example :
    let f : Fall := { schaden := .koerper, arbeitsunfallOderBK := true, schaediger := .dienstgeber, verschulden := .grob }
    haftung127a (.z 30) false f 1000 400 0 = some .keinErsatz ∧ haftung127a (.z 1) false f 1000 400 0 = none ∧
    ersatzAnDieAnstalt (.z 30) false true .dienstgeber nein ja = some ja ∧
    ersatzAnDieAnstalt (.z 30) false true .dienstgeber nein nein = some nein ∧
    ersatzAnDieAnstalt (.z 1) false true .dienstgeber ja ja = none := by decide

end AustrianLawLean.BKUVG.Schadenersatz

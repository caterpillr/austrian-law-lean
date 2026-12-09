import AustrianLawLean.NVG.Pension

/-!
# Notarversorgung: Witwen(Witwer)pension, Waisenpension, Bestattungskostenbeitrag und Kinderzuschuss (§§ 62, 65, 67, 68 NVG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Notarversorgungsgesetz (NVG 2020, BGBl. I Nr. 100/2018, zuletzt geändert durch BGBl. I Nr. 50/2025):
§ 62 (`NOR40210788`), § 65 (`NOR40239101`), § 67 (`NOR40210793`), § 68 (`NOR40210794`), zum Verweis auf § 64 (Kinder, `NOR40210790`) und § 60 (`NOR40210786`).
Eine kundgemachte künftige Fassung dieser Paragraphen gibt es nicht (abgefragt: Fassung vom 2. Jänner 2027). Die Eurobeträge sind die Werte von 2020; die Anpassungsfaktoren (§ 23)
stehen nicht im Gesetzestext und sind Parameter.

Zitate:
* **§ 62 Abs 1:** „Die Witwen(Witwer)pension beträgt 1. für die Witwe/den Witwer und für den früheren Ehegatten/die frühere Ehegattin, bei dem/der die Voraussetzungen nach Abs. 6 zutreffen, 60%,
  2. für den früheren Ehegatten/die frühere Ehegattin, bei dem/der die Voraussetzungen nach Abs. 6 nicht zutreffen, 50% der Pension, auf die die (ehemalig) in die Vorsorge einbezogene Person bei ihrem Tod Anspruch gehabt hat oder gehabt hätte.“
* **§ 62 Abs 2 Satz 1:** „Wurde der Tod der in die Vorsorge einbezogenen Person durch einen Dienstunfall verursacht, so ist die für die Bemessung der Witwen(Witwer)pension maßgebende Pension nach Abs. 1 um einen 360 Versorgungsmonaten
  entsprechenden Steigerungsbetrag einschließlich der Versorgungsmonate, die aus dem Grund des Dienstunfalles im Steigerungsbetrag bereits berücksichtigt wurden, zu erhöhen.“
* **§ 62 Abs 3:** „Die Witwen(Witwer)pension nach Abs. 1 Z 2 darf den gegen die (ehemalig) in die Vorsorge einbezogene Person bei ihrem Tod bestehenden Anspruch auf Unterhalt (Unterhaltsbeitrag) sowie die der Witwe/dem Witwer aus demselben
  Versorgungsfall gebührende Witwen(Witwer)pension nicht übersteigen.“
* **§ 62 Abs 4:** „Die Witwen(Witwer)pensionen nach Abs. 1 Z 1 und 2 dürfen zusammen nicht höher sein als 80% der Pension, auf die die (ehemalig) in die Vorsorge einbezogene Person bei ihrem Tod Anspruch gehabt hat oder gehabt hätte,
  und zwar unter Berücksichtigung einer Erhöhung des Steigerungsbetrages nach Abs. 2; andernfalls sind sie innerhalb dieses Höchstausmaßes verhältnismäßig zu kürzen. Dabei gebührt eine Witwen(Witwer)pension nach Abs. 1 Z 1 jedenfalls
  mindestens im Ausmaß des nach Abs. 5 jeweils geltenden Mindestbetrages.“
* **§ 62 Abs 5:** „Die Witwen(Witwer)pension nach Abs. 1 Z 1 gebührt mindestens im Ausmaß von je 2 045,87 €; an die Stelle dieses Betrages tritt ab 1. Jänner eines jeden Jahres der unter Bedachtnahme auf § 25 mit dem jeweiligen Anpassungsfaktor
  (§ 23) vervielfachte Betrag.“
* **§ 62 Abs 6 Satz 1:** „Dem früheren Ehegatten/der früheren Ehegattin gebührt nach Abs. 1 Z 1 60%, wenn a) das auf Scheidung lautende Urteil den Ausspruch nach § 61 Abs. 3 EheG enthält, b) die Ehe mindestens fünfzehn Jahre gedauert und
  c) der frühere Ehegatte/die frühere Ehegattin im Zeitpunkt des Eintrittes der Rechtskraft des Scheidungsurteiles das 40. Lebensjahr vollendet hat.“ Satz 2: „Die unter lit. c genannte Voraussetzung entfällt, wenn aa) der frühere Ehegatte/die frühere
  Ehegattin seit dem Zeitpunkt des Eintrittes der Rechtskraft des Scheidungsurteiles erwerbsunfähig ist oder bb) nach dem Tod des Mannes/der Frau eine Waisenpension für ein Kind im Sinne des § 64 Abs. 2 anfällt, […]“
* **§ 65:** „Die Waisenpension beträgt für jedes einfach verwaiste Kind 15%, für jedes doppelt verwaiste Kind 30% der Pension, auf die die (ehemalig) in die Vorsorge einbezogene Person bei ihrem Tod Anspruch gehabt hat oder gehabt hätte.
  § 62 Abs. 2 ist entsprechend anzuwenden. Die Waisenpension beträgt für jedes einfach verwaiste Kind mindestens 795,75 € und für jedes doppelt verwaiste Kind mindestens 1 591,22 €; an die Stelle dieser Beträge treten ab 1. Jänner eines jeden
  Jahres die unter Bedachtnahme auf § 25 mit dem jeweiligen Anpassungsfaktor (§ 23) vervielfachten Beträge.“
* **§ 67 Abs 1 Satz 1:** „Anspruch auf Bestattungskostenbeitrag hat nach dem Tod der in die Vorsorge einbezogenen Person, des Empfängers/der Empfängerin einer Alters(Berufsunfähigkeits)pension oder der Witwe/des Witwers (§ 60 Abs. 1 Z 1)
  oder des hinterbliebenen eingetragenen Partners/der hinterbliebenen eingetragenen Partnerin die Person, die die Kosten der Bestattung bestritten hat, bis zur Höhe dieser Kosten.“
* **§ 67 Abs 2 (Auszug):** „Der Bestattungskostenbeitrag beträgt 1. beim Tod der in die Vorsorge einbezogenen Person oder des Empfängers/der Empfängerin einer Alters(Berufsunfähigkeits)pension das Neunfache,
  2. beim Tod der Witwe/des Witwers (§ 60 Abs. 1 Z 1) oder des hinterbliebenen eingetragenen Partners/der hinterbliebenen eingetragenen Partnerin das Viereinhalbfache des im Zeitpunkt des Todes […] jeweils nach § 52 Abs. 1 Z 1 als Grundbetrag
  geltenden Betrages.“
* **§ 67 Abs 3:** „Einer juristischen Person, die die Kosten der Bestattung auf Grund gesetzlicher, satzungsmäßiger oder vertraglicher Verpflichtung bestritten hat, steht ein Anspruch auf Bestattungskostenbeitrag nicht zu. In diesem Fall oder wenn keine
  Bestattungskosten erwachsen sind oder wenn diese die Höhe des Bestattungskostenbeitrages nicht erreichen, gebührt der Bestattungskostenbeitrag oder der verbliebene Rest der Reihe nach 1. der Witwe/dem Witwer (§ 60 Abs. 1 Z 1) oder dem
  hinterbliebenen eingetragenen Partner/der hinterbliebenen eingetragenen Partnerin, 2. den Kindern (§ 64 Abs. 2) ohne Rücksicht auf ihr Lebensalter; fehlen solche Berechtigte, so verbleibt der Betrag der Versorgungsanstalt.“
* **§ 68 Satz 1:** „Der auf eine Alters(Berufsunfähigkeits)pension oder auf Berufsunfähigkeitsgeld anspruchsberechtigten Person gebührt für jedes Kind (§ 64 Abs. 2) ein Kinderzuschuss von 10% der Pension bzw. des Berufsunfähigkeitsgeldes,
  mindestens 431,86 €; an die Stelle dieses Betrages tritt ab 1. Jänner eines jeden Jahres der unter Bedachtnahme auf § 25 mit dem jeweiligen Anpassungsfaktor (§ 23) vervielfachte Betrag.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur` zu `"NVG §62"`, `"NVG §65"`, `"NVG §67"` und `"NVG §68"` beim Obersten Gerichtshof und beim Verwaltungsgerichtshof: keine Treffer. Damit gibt es keinen Praxisfall.

## Befunde

* **Der Mindestbetrag der Witwenpension geht der Kürzung auf 80 % vor (`mindestbetrag_nach_kuerzung`, `beispiel_witwen`):** § 62 Abs 4 Satz 2 sagt „jedenfalls mindestens“; das Modell wendet ihn nach der verhältnismäßigen Kürzung an. Dann können die Witwenpensionen zusammen mehr als 80 % der maßgebenden Pension betragen: Im Beispiel beträgt die Summe 3 276,63 € bei einer Höchstgrenze von 3 200 €.
* **Die Witwenpension liegt bei 60 % der Pension des Verstorbenen (`witwe_sechzig_prozent`):** der frühere Ehegatte erhält 60 % (bei den Voraussetzungen des Abs 6) oder 50 %; im zweiten Fall höchstens den Unterhaltsanspruch und höchstens die Witwenpension (`frueher_ohne_abs6_hoechstens_unterhalt`).
* **Die Voraussetzungen des Abs 6 sind drei, der dritte Punkt entfällt unter zwei Bedingungen (`abs6_ehedauer_15_jahre`):** Die Ehe muss mindestens 15 Jahre gedauert haben, 14 Jahre und 11 Monate genügen nicht.
* **Waisenpension: 15 % einfach, 30 % doppelt, mindestens ein fester Betrag (`waisenpension_mindestens_mindestbetrag`, `doppelt_nie_weniger`):** Der Mindestbetrag greift bei fast allen Pensionen (Zahlen im Beispiel).
* **Bestattungskostenbeitrag: das Neunfache des Grundbetrags, beim Tod der Witwe das Viereinhalbfache (`bestattung_aufteilung`):** Der Beitrag gebührt bis zur Höhe der Kosten; ein Rest geht an Witwe, dann Kinder, dann an die Anstalt (`rest_empfaenger_reihenfolge`).
* **Kinderzuschuss: 10 % der Pension, mindestens 431,86 € je Kind (`kinderzuschuss_mindestens`):** Der feste Mindestbetrag greift bei jeder Pension unter 4 318,60 € (im Gesetzesstand von 2020), also auch bei der Mindestpension von 2 955,17 € (`kinderzuschuss_greift_bei_mindestpension`).
* **Bei Tod durch Dienstunfall kommen 360 Versorgungsmonate dazu (`massgebend_nie_weniger`).**

Als „ausgewiesen“ gekennzeichnete Befunde entfalten nur die Definition (`decide` oder Umformung der Definition); sie sind keine zusätzliche Aussage über das Gesetz. Mehr als die Definition zeigen: `verhaeltnis_summe` und die Beispiele.

**Annahmen und Lesarten:**
* **Erhöhung bei Dienstunfall:** „Einschließlich der Versorgungsmonate, die aus dem Grund des Dienstunfalles im Steigerungsbetrag bereits berücksichtigt wurden“ liest das Modell so, dass die Erhöhung insgesamt 360 Monate beträgt: Zur Pension kommen 360 minus die bereits berücksichtigten Monate mal Steigerungsbetrag (Lesart).
* **Reihenfolge Kürzung und Mindestbetrag:** erst verhältnismäßige Kürzung auf 80 %, danach der Mindestbetrag für Z 1 (Lesart zu „Dabei … jedenfalls mindestens“).
* **Rundung:** Prozentsätze (60 %, 50 %, 15 %, 30 %, 10 %, 80 %) und die verhältnismäßige Kürzung auf Cent abgerundet; das Viereinhalbfache kaufmännisch gerundet (Lesart). Das Gesetz nennt keine Rundung, außer § 25 für angepasste feste Beträge.
* **Grenze in Abs 3:** Besteht keine Witwe/kein Witwer, entfällt die Obergrenze durch deren Pension; der Unterhaltsanspruch bleibt Grenze. Als „gebührende Witwenpension“ nimmt das Modell die 60-%-Pension der Witwe vor Kürzung auf 80 % und vor dem Mindestbetrag (Lesart).
* **Ehedauer in Kalendermonaten, Voraussetzungen als Wahrheitswerte** (Scheidungsurteil mit Ausspruch nach § 61 Abs 3 EheG, 40. Lebensjahr, Erwerbsunfähigkeit, Waisenpension für ein Kind aus der Ehe).

## Nicht modelliert

* Anspruch auf Witwen(Witwer)pension (§ 60: Ausschlussgründe bei Eheschließung nach 65, spätere Ehe, Rente aus früherer Ehe), Wiederverehelichung und Abfertigung (§ 63), Abfindung (§ 66), Ruhen und Erlöschen.
* Aufteilung eines Bestattungskostenbeitrags bei mehreren Kostentragenden im Verhältnis der Aufwendungen (§ 67 Abs 1 Satz 2) und die „fehlenden“ Kosten; Kinder nach § 64 Abs 2 und 3 (Hausgemeinschaft, Ausbildung bis 27) und Kinderzuschuss über 18 hinaus auf Antrag.
* Anpassung der laufenden Pensionen nach § 23 und die tatsächlichen Anpassungsfaktoren.
* § 62 Abs 2 Satz 2 (§ 52 Abs 4 und 5 entsprechend).


Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.NVG.Hinterbliebene

open AustrianLawLean.NVG.Beitrag
open AustrianLawLean.NVG.Pension

/-- § 62 Abs 5 (Gesetzesstand 2020): der Mindestbetrag der Witwen(Witwer)pension nach Abs 1 Z 1 in Cent (2 045,87 €). -/
def witwenMindestBasis : Nat := 204587

/-- § 65 (Gesetzesstand 2020): der Mindestbetrag der Waisenpension für ein einfach verwaistes Kind in Cent (795,75 €). -/
def waiseEinfachMindestBasis : Nat := 79575

/-- § 65 (Gesetzesstand 2020): der Mindestbetrag der Waisenpension für ein doppelt verwaistes Kind in Cent (1 591,22 €). -/
def waiseDoppeltMindestBasis : Nat := 159122

/-- § 68 (Gesetzesstand 2020): der Mindestbetrag des Kinderzuschusses je Kind in Cent (431,86 €). -/
def kinderzuschussMindestBasis : Nat := 43186

/-- § 62 Abs 2: die für die Bemessung maßgebende Pension in Cent. `p` ist die Pension, auf die die einbezogene Person bei ihrem Tod Anspruch hatte; war ein Dienstunfall Todesursache, kommt ein
    360 Versorgungsmonaten entsprechender Steigerungsbetrag hinzu, abzüglich der Monate, die im Steigerungsbetrag wegen des Dienstunfalls schon stecken (`bereits`; Lesart: insgesamt 360 Monate). -/
def massgebend (b : Betraege) (p : Nat) (todDurchDienstunfall : Bool) (bereits : Nat) : Nat :=
  if todDurchDienstunfall then p + b.steigerung * (360 - bereits) else p

/-- Befund (ausgewiesen: entfaltet die Definition): Die maßgebende Pension ist nie niedriger als die Pension des Verstorbenen. -/
theorem massgebend_nie_weniger (b : Betraege) (p : Nat) (d : Bool) (bereits : Nat) : p ≤ massgebend b p d bereits := by
  unfold massgebend
  split <;> omega

/-- § 62 Abs 6: Gebührt dem früheren Ehegatten 60 %? Scheidungsurteil mit Ausspruch nach § 61 Abs 3 EheG, Ehedauer von mindestens 15 Jahren (180 Kalendermonaten) und
    (40. Lebensjahr bei Rechtskraft vollendet, oder seither erwerbsunfähig, oder Waisenpension für ein Kind aus der Ehe in Hausgemeinschaft). -/
def abs6 (urteilAbs3 : Bool) (ehedauerMonate : Nat) (alter40 erwerbsunfaehig waisenpensionKind : Bool) : Bool :=
  urteilAbs3 && decide (180 ≤ ehedauerMonate) && (alter40 || erwerbsunfaehig || waisenpensionKind)

/-- Befund: Eine Ehe von 14 Jahren und 11 Monaten (179 Monaten) genügt nicht für 60 % des früheren Ehegatten. -/
theorem abs6_ehedauer_15_jahre :
    abs6 true 179 true true true = false ∧ abs6 true 180 true false false = true ∧ abs6 true 180 false true false = true ∧
    abs6 true 180 false false false = false := by
  decide

/-- § 62 Abs 4 Satz 1: die verhältnismäßig gekürzte Einzelpension: Übersteigt die Summe `summe` der Witwenpensionen das Höchstausmaß `hoechst`, wird jede Pension mit `hoechst / summe` multipliziert (abgerundet, Lesart). -/
def verhaeltnis (hoechst summe r : Nat) : Nat := if summe ≤ hoechst then r else r * hoechst / summe

/-- Befund: Die verhältnismäßige Kürzung erhöht keine Pension. -/
theorem verhaeltnis_nie_mehr (hoechst summe r : Nat) : verhaeltnis hoechst summe r ≤ r := by
  unfold verhaeltnis
  split
  · exact Nat.le_refl _
  · rename_i h
    calc r * hoechst / summe ≤ r * summe / summe := Nat.div_le_div_right (Nat.mul_le_mul_left _ (by omega))
      _ = r := Nat.mul_div_cancel _ (by omega)

/-- Befund: Übersteigt die Summe zweier Pensionen das Höchstausmaß, ist die Summe der gekürzten Pensionen nie höher als das Höchstausmaß. -/
theorem verhaeltnis_summe (hoechst a b : Nat) (h : hoechst < a + b) :
    verhaeltnis hoechst (a + b) a + verhaeltnis hoechst (a + b) b ≤ hoechst := by
  unfold verhaeltnis
  have h' : ¬ (a + b ≤ hoechst) := by omega
  simp only [h', ↓reduceIte]
  have hlt : 0 < a + b := by omega
  have h1 : (a + b) * (a * hoechst / (a + b)) ≤ a * hoechst := Nat.mul_div_le _ _
  have h2 : (a + b) * (b * hoechst / (a + b)) ≤ b * hoechst := Nat.mul_div_le _ _
  have h5 : (a + b) * hoechst = a * hoechst + b * hoechst := Nat.add_mul _ _ _
  generalize a * hoechst / (a + b) = x at *
  generalize b * hoechst / (a + b) = y at *
  have h3 : (a + b) * (x + y) ≤ (a + b) * hoechst := by
    rw [Nat.mul_add]
    omega
  exact Nat.le_of_mul_le_mul_left h3 hlt

/-- Die Witwen(Witwer)pensionen nach § 62 in Cent je Monat. -/
structure Witwenpensionen where
  /-- Pension der Witwe oder des Witwers (Z 1, 60 %). -/
  witwe : Nat
  /-- Pension des früheren Ehegatten (Z 1 mit 60 % bei Erfüllung des Abs 6, sonst Z 2 mit 50 %). -/
  frueher : Nat
  deriving DecidableEq, Repr

/-- Der frühere Ehegatte: ob Abs 6 erfüllt ist und sein Unterhaltsanspruch (Cent) gegen die verstorbene Person. -/
structure Frueher where
  /-- Die Voraussetzungen des Abs 6 treffen zu (60 %). -/
  abs6 : Bool
  /-- Der Anspruch auf Unterhalt (Unterhaltsbeitrag) bei ihrem Tod in Cent je Monat. -/
  unterhalt : Nat
  deriving DecidableEq, Repr

/-- § 62 Abs 1 und 3: die Pension des früheren Ehegatten vor Kürzung in Cent: 60 % bei Erfüllung des Abs 6; sonst 50 %, höchstens der Unterhaltsanspruch und, falls eine Witwe oder ein Witwer Anspruch hat, höchstens deren Pension `r1`. -/
def fruehererRoh (m : Nat) (witwe : Bool) (f : Frueher) (r1 : Nat) : Nat :=
  if f.abs6 then m * 60 / 100 else if witwe then min (m * 50 / 100) (min f.unterhalt r1) else min (m * 50 / 100) f.unterhalt

/-- § 62 Abs 1, 3, 4, 5: die Witwen(Witwer)pensionen in Cent je Monat, `m` die maßgebende Pension, `witwe` ob eine Witwe oder ein Witwer Anspruch hat, `frueher` der frühere Ehegatte (falls anspruchsberechtigt),
    `mindest` der Mindestbetrag des Abs 5 (angepasst). Erst Abs 1 und 3, dann verhältnismäßige Kürzung auf 80 % (Abs 4 Satz 1), dann der Mindestbetrag für Pensionen nach Z 1 (Abs 4 Satz 2, Lesart). -/
def witwenpensionen (m : Nat) (witwe : Bool) (frueher : Option Frueher) (mindest : Nat) : Witwenpensionen :=
  let r1 := if witwe then m * 60 / 100 else 0
  let rf := match frueher with
    | none => 0
    | some f => fruehererRoh m witwe f r1
  let hoechst := m * 80 / 100
  let k1 := verhaeltnis hoechst (r1 + rf) r1
  let kf := verhaeltnis hoechst (r1 + rf) rf
  { witwe := if witwe then max k1 mindest else 0
    frueher := match frueher with
      | none => 0
      | some f => if f.abs6 then max kf mindest else kf }

/-- Befund (ausgewiesen: entfaltet die Definition): Die Witwe oder der Witwer allein erhält 60 % der maßgebenden Pension, wenn dieser Betrag den Mindestbetrag erreicht. -/
theorem witwe_sechzig_prozent (m mindest : Nat) (h : mindest ≤ m * 60 / 100) :
    (witwenpensionen m true none mindest).witwe = m * 60 / 100 := by
  simp only [witwenpensionen, verhaeltnis, ↓reduceIte]
  split <;> omega

/-- Befund (ausgewiesen: entfaltet die Definition; der Vorrang vor der Kürzung ist Lesart): Der Mindestbetrag der Witwe oder des Witwers gilt auch nach der Kürzung: Die Pension nach Z 1 liegt nie unter dem Mindestbetrag. -/
theorem mindestbetrag_nach_kuerzung (m : Nat) (frueher : Option Frueher) (mindest : Nat) :
    mindest ≤ (witwenpensionen m true frueher mindest).witwe := by
  simp only [witwenpensionen, ↓reduceIte]
  omega

/-- Befund: Der frühere Ehegatte ohne die Voraussetzungen des Abs 6 erhält nie mehr als seinen Unterhaltsanspruch. -/
theorem frueher_ohne_abs6_hoechstens_unterhalt (m : Nat) (witwe : Bool) (unterhalt mindest : Nat) :
    (witwenpensionen m witwe (some ⟨false, unterhalt⟩) mindest).frueher ≤ unterhalt := by
  simp only [witwenpensionen, Bool.false_eq_true, ↓reduceIte]
  refine Nat.le_trans (verhaeltnis_nie_mehr _ _ _) ?_
  unfold fruehererRoh
  simp only [Bool.false_eq_true, ↓reduceIte]
  split <;> omega

/-- § 65 mit § 62 Abs 2: die Waisenpension je Kind in Cent: 15 % (einfach verwaist) oder 30 % (doppelt verwaist) der maßgebenden Pension `m`, mindestens der (angepasste) Mindestbetrag `mindest`. -/
def waisenpension (m : Nat) (doppelt : Bool) (mindest : Nat) : Nat :=
  max (if doppelt then m * 30 / 100 else m * 15 / 100) mindest

/-- Befund (ausgewiesen: entfaltet die Definition): Die Waisenpension erreicht stets den Mindestbetrag. -/
theorem waisenpension_mindestens_mindestbetrag (m : Nat) (d : Bool) (mindest : Nat) : mindest ≤ waisenpension m d mindest := by
  unfold waisenpension
  exact Nat.le_max_right _ _

/-- Befund: Bei gleichem Mindestbetrag ist die Waisenpension eines doppelt verwaisten Kindes nie niedriger als die eines einfach verwaisten. -/
theorem doppelt_nie_weniger (m mindest : Nat) : waisenpension m false mindest ≤ waisenpension m true mindest := by
  unfold waisenpension
  simp only [Bool.false_eq_true, ↓reduceIte]
  omega

/-- Wen betrifft der Tod? Davon hängt die Höhe des Bestattungskostenbeitrags ab (§ 67 Abs 2). -/
inductive Todesfall where
  /-- Tod der einbezogenen Person oder des Pensionsempfängers: das Neunfache des Grundbetrags. -/
  | einbezogenOderPensionist
  /-- Tod der Witwe/des Witwers (§ 60 Abs 1 Z 1) oder des hinterbliebenen eingetragenen Partners: das Viereinhalbfache. -/
  | witweOderWitwer
  deriving DecidableEq, Repr

/-- § 67 Abs 2: der Bestattungskostenbeitrag in Cent: Neun- oder Viereinhalbfaches des Grundbetrags `grund` nach § 52 Abs 1 Z 1 (angepasst) zum Zeitpunkt des Todes (das Viereinhalbfache kaufmännisch gerundet). -/
def bestattungsbeitrag (t : Todesfall) (grund : Nat) : Nat :=
  match t with
  | .einbezogenOderPensionist => 9 * grund
  | .witweOderWitwer => rundeKaufm (9 * grund) 2

/-- Die Aufteilung des Bestattungskostenbeitrags in Cent: an die Person, die die Kosten getragen hat, und der Rest. -/
structure Aufteilung where
  /-- Betrag an die Person, die die Kosten bestritten hat. -/
  traeger : Nat
  /-- Rest nach Abs 3 (Witwe, Kinder oder Anstalt). -/
  rest : Nat
  deriving DecidableEq, Repr

/-- § 67 Abs 1 und 3: Der Beitrag `beitrag` gebührt dem Träger der Kosten bis zur Höhe seiner Kosten `kosten`; eine juristische Person, die aus gesetzlicher, satzungsmäßiger oder vertraglicher Verpflichtung zahlt,
    hat keinen Anspruch (der ganze Beitrag ist Rest). -/
def aufteilung (beitrag kosten : Nat) (juristischePerson : Bool) : Aufteilung :=
  if juristischePerson then ⟨0, beitrag⟩ else ⟨min beitrag kosten, beitrag - min beitrag kosten⟩

/-- Befund: Träger und Rest ergeben zusammen genau den Beitrag; der Träger erhält nie mehr als seine Kosten. -/
theorem bestattung_aufteilung (beitrag kosten : Nat) (jp : Bool) :
    (aufteilung beitrag kosten jp).traeger + (aufteilung beitrag kosten jp).rest = beitrag ∧
    (jp = false → (aufteilung beitrag kosten jp).traeger ≤ kosten) := by
  unfold aufteilung
  cases jp <;> simp <;> omega

/-- Wer erhält den Rest (§ 67 Abs 3)? -/
inductive Empfaenger where
  /-- Witwe, Witwer oder eingetragener Partner (Z 1). -/
  | witwe
  /-- Die Kinder, ohne Rücksicht auf ihr Lebensalter (Z 2). -/
  | kinder
  /-- Die Versorgungsanstalt. -/
  | anstalt
  deriving DecidableEq, Repr

/-- § 67 Abs 3: Der Rest gebührt der Reihe nach der Witwe oder dem Witwer, dann den Kindern; fehlen beide, bleibt er der Anstalt. -/
def restEmpfaenger (witwe kinder : Bool) : Empfaenger :=
  if witwe then .witwe else if kinder then .kinder else .anstalt

/-- Befund (ausgewiesen: entfaltet die Definition): Die Witwe geht den Kindern vor, die Anstalt kommt zuletzt. -/
theorem rest_empfaenger_reihenfolge :
    restEmpfaenger true true = .witwe ∧ restEmpfaenger false true = .kinder ∧ restEmpfaenger false false = .anstalt := by
  decide

/-- § 68: der Kinderzuschuss je Kind in Cent: 10 % der Pension `p`, mindestens der (angepasste) Mindestbetrag `mindest`. -/
def kinderzuschuss (p mindest : Nat) : Nat := max (p * 10 / 100) mindest

/-- Befund (ausgewiesen: entfaltet die Definition): Der Kinderzuschuss je Kind beträgt mindestens den Mindestbetrag und mindestens 10 % der Pension. -/
theorem kinderzuschuss_mindestens (p mindest : Nat) : mindest ≤ kinderzuschuss p mindest ∧ p * 10 / 100 ≤ kinderzuschuss p mindest := by
  unfold kinderzuschuss
  exact ⟨Nat.le_max_right _ _, Nat.le_max_left _ _⟩

/-- Befund: Im Gesetzesstand von 2020 greift der Mindestbetrag von 431,86 € bei jeder Pension unter 4 318,60 €, also auch bei der Mindestpension von 2 955,17 €: Dort sind 10 % nur 295,51 €. -/
theorem kinderzuschuss_greift_bei_mindestpension :
    kinderzuschuss 295517 kinderzuschussMindestBasis = 43186 ∧ 295517 * 10 / 100 = 29551 := by
  decide

/-! ## Beispiele -/

/-- Beispiel (Witwenpensionen, jeder Ausgang), maßgebende Pension 4 000 € (400 000 Cent), Mindestbetrag 2 045,87 € (Gesetzesstand 2020): Die Witwe allein 2 400 €. Mit einem früheren Ehegatten ohne Abs 6 (Unterhalt 1 500 €):
    der frühere Ehegatte bekommt höchstens 1 500 € (die Hälfte wären 2 000 €); die Summe von 3 900 € übersteigt 80 % (3 200 €): verhältnismäßig 1 969,23 € für die Witwe und 1 230,76 € für den früheren Ehegatten; die Witwe hebt der Mindestbetrag
    auf 2 045,87 €, so dass die Summe 3 276,63 € beträgt. Mit Abs 6: beide 60 %, gekürzt auf je 1 600 €; die Witwe hebt der Mindestbetrag auf 2 045,87 €, der frühere Ehegatte ebenso. -/
theorem beispiel_witwen :
    witwenpensionen 400000 true none witwenMindestBasis = ⟨240000, 0⟩ ∧
    witwenpensionen 400000 true (some ⟨false, 150000⟩) witwenMindestBasis = ⟨204587, 123076⟩ ∧
    witwenpensionen 400000 true (some ⟨true, 150000⟩) witwenMindestBasis = ⟨204587, 204587⟩ ∧
    witwenpensionen 400000 false (some ⟨false, 150000⟩) witwenMindestBasis = ⟨0, 150000⟩ := by
  decide

/-- Beispiel (Dienstunfall, maßgebende Pension): Pension 4 000 €, Tod durch Dienstunfall, keine Dienstunfall-Monate bisher berücksichtigt: plus 360 mal 3,11 € = 1 119,60 €, zusammen 5 119,60 €;
    wurden schon 270 Monate berücksichtigt: plus 90 Monate (279,90 €). -/
theorem beispiel_massgebend :
    massgebend (betraege []) 400000 true 0 = 511960 ∧ massgebend (betraege []) 400000 true 270 = 427990 ∧
    massgebend (betraege []) 400000 false 0 = 400000 := by
  decide

/-- Beispiel (Waisenpension, Gesetzesstand 2020), maßgebende Pension 4 000 €: einfach verwaist 15 % = 600 €, aber der Mindestbetrag von 795,75 € gilt; doppelt verwaist 30 % = 1 200 €, auch hier gilt der Mindestbetrag von 1 591,22 €.
    Bei einer Pension von 6 000 € ergibt 30 % 1 800 €. -/
theorem beispiel_waisen :
    waisenpension 400000 false waiseEinfachMindestBasis = 79575 ∧ waisenpension 400000 true waiseDoppeltMindestBasis = 159122 ∧
    waisenpension 600000 true waiseDoppeltMindestBasis = 180000 := by
  decide

/-- Beispiel (Bestattung, jeder Ausgang), Grundbetrag 1 028,74 €: beim Tod der einbezogenen Person das Neunfache (9 258,66 €); beim Tod der Witwe das Viereinhalbfache (4 629,33 €).
    Kosten 7 000 €: 7 000 € an den Träger, Rest 2 258,66 €; Kosten 12 000 €: der volle Beitrag; juristische Person: alles Rest; Rest an die Witwe, sonst Kinder, sonst Anstalt. -/
theorem beispiel_bestattung :
    bestattungsbeitrag .einbezogenOderPensionist 102874 = 925866 ∧ bestattungsbeitrag .witweOderWitwer 102874 = 462933 ∧
    aufteilung 925866 700000 false = ⟨700000, 225866⟩ ∧ aufteilung 925866 1200000 false = ⟨925866, 0⟩ ∧
    aufteilung 925866 0 true = ⟨0, 925866⟩ := by
  decide

end AustrianLawLean.NVG.Hinterbliebene

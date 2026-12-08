import AustrianLawLean.FLAG.BeitragLandwirtschaft
import AustrianLawLean.GrStG.Steuer

/-!
# Abgabe von land- und forstwirtschaftlichen Betrieben (Art I §§ 1 bis 8 Bundesgesetz BGBl. Nr. 166/1960)

Fassung: RIS, Bundesrecht in der geltenden Fassung vom 7. Dezember 2026 (Abruf am 8. 12. 2026), CC BY 4.0. Bundesgesetz über eine Abgabe von land- und forstwirtschaftlichen Betrieben
(Abkürzung im RIS `AbglufBG`, Gesetzesnummer 10003917): Art I § 1 (`NOR12043569`), § 2 (`NOR12043570`), § 3 (`NOR40137508`, ab 1. 4. 2012), § 4 (`NOR12043572`), § 5 (`NOR12043573`), § 7 (`NOR12043575`), § 8 (`NOR12043576`).
Grundsteuergesetz 1955 § 9 (`NOR12042542`) für den Schuldner, § 2 (`NOR40100995`) nur im Abschnitt „Nicht modelliert“. Die Fassung ab 1. Jänner 2027 (Abruf mit `--datum 2027-01-01`) hat für alle Bestimmungen dieselben Dokumentnummern und denselben Text:
**der Satz von 600 vH gilt seit 1. 1. 2013 ohne Enddatum** (`satz_2026_2027_gleich`). Die Abgabe ist eine ausschließliche Bundesabgabe (Art I § 8; FAG 2024 § 9 Z 1). Sie ist **nicht** der Beitrag von land- und forstwirtschaftlichen Betrieben
nach § 44 FLAG 1967 (`AustrianLawLean.FLAG.BeitragLandwirtschaft`, 125 vH, für den Ausgleichsfonds für Familienbeihilfen), obwohl beide am selben Messbetrag anknüpfen.

Zitate (Wortlaut RIS):
* **Art I § 1:** „Gegenstand der Abgabe sind 1. die land- und forstwirtschaftlichen Betriebe im Sinne des § 1 Abs. 2 Z. 1 des Grundsteuergesetzes 1955, BGBl. Nr. 149, und 2. die Grundstücke im Sinne des § 1 Abs. 2 Z. 2 des Grundsteuergesetzes 1955, soweit es sich um unbebaute Grundstücke handelt, die nachhaltig land- und forstwirtschaftlich genutzt werden.“
* **Art I § 2:** „Bemessungsgrundlage für die Abgabe ist a) hinsichtlich der im § 1 Z. 1 angeführten Betriebe der für Zwecke der Grundsteuer festgesetzte Meßbetrag und b) hinsichtlich der im § 1 Z. 2 angeführten Grundstücke ein besonderer Meßbetrag, der sich nach den Vorschriften des Grundsteuergesetzes 1955 ergeben würde, wenn das Grundstück als land- und forstwirtschaftliches Vermögen im Sinne des Bewertungsgesetzes 1955, BGBl. Nr. 148, bewertet worden wäre.“
* **Art I § 3:** „Die Abgabe beträgt 150 vH, ab 1. Jänner 1962 175 vH, ab 1. Jänner 1963 200 vH, ab 1. Jänner 1965 225 vH, ab 1. Jänner 1967 245 vH, ab 1. Jänner 1968 345 vH, ab 1. Jänner 1985 400 vH und ab 1. Jänner 2013 600 vH der Bemessungsgrundlage nach § 2. Der Jahresbetrag der Abgabe ist mit Bescheid festzusetzen.“
* **Art I § 4:** „Abgabeschuldner ist derjenige, der für den im § 1 bezeichneten Abgabegegenstand gemäß § 9 des Grundsteuergesetzes 1955 Schuldner der Grundsteuer ist. Für Grundbesitz, den der Abgabeschuldner nicht selbst bewirtschaftet, kann der Abgabeschuldner von demjenigen, der den Grundbesitz bewirtschaftet, die Rückerstattung der Abgabe verlangen.“
* **Art I § 7 und § 8:** „Hinsichtlich der Entrichtung der Abgabe gelten sinngemäß die Bestimmungen der §§ 29 und 30 des Grundsteuergesetzes 1955.“ „Die Abgabe ist eine ausschließliche Bundesabgabe im Sinne des § 6 Z. 1 des Finanz-Verfassungsgesetzes 1948, BGBl. Nr. 45.“
* **§ 44 Abs 1 und 2 FLAG 1967 (`NOR40217822`, siehe `AustrianLawLean.FLAG.BeitragLandwirtschaft`):** „im Ausmaß von 125 v. H. der Beitragsgrundlage zu entrichten“; „Die Beiträge sind von dem Grundstückeigentümer zu entrichten.“
* **§ 9 Abs 1 GrStG 1955:** „Schuldner der Grundsteuer ist: 1. Der Eigentümer oder, wenn der Steuergegenstand ein grundstücksgleiches Recht ist, der Berechtigte.“ „2. wenn die Betriebsmittel oder Gebäude eines land- und forstwirtschaftlichen Betriebes (§ 1 Abs. 2 Z 1) einem anderen als dem Eigentümer des Grund und Bodens gehören, der Eigentümer des Grund und Bodens für den gesamten Betrieb; 3. im Falle des Baurechtes oder des Erbpachtrechtes der Berechtigte für den Grund und Boden und, wenn dieser bebaut ist, auch für die darauf stehenden Gebäude.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt (8. 12. 2026): beim VwGH `ris.py judikatur "AbglufBG"` und beim VfGH `"AbglufBG Art1"`: kein Treffer; die Volltextsuche „Abgabe von land- und forstwirtschaftlichen Betrieben“ beim VwGH ergibt drei Rechtssätze, die diese Abgabe nicht betreffen (Beamte, § 44 FLAG).
Zum **Beitrag** nach § 44 FLAG, der am selben Messbetrag anknüpft: VwGH 22. 12. 2004, 2000/15/0031 (ECLI:AT:VWGH:2004:2000150031.X01): „Beitragsgrundlage ist im ersten Fall der vom Einheitswert des Betriebes abgeleitete Grundsteuermessbetrag (§ 44 Abs. 1 FLAG)“ (das Wort „Beitragsgrundlage“ steht für den Beitrag nach FLAG; für die Abgabe sagt der Wortlaut „Bemessungsgrundlage“); VwGH 24. 4. 2014, 2011/15/0033 (ECLI:AT:VWGH:2014:2011150033.X02): „Die hier zu beurteilenden Beiträge von land- und forstwirtschaftlichen Betrieben nach § 44 FLAG sind (innerstaatlich) Abgaben iSd F-VG.“
**Keine Rechtsprechung zur Abgabe selbst** (nicht gefunden: eine Entscheidung zum Bundesgesetz BGBl. Nr. 166/1960; Gesetzesnummer 10003917 hat im RIS auch keine VfGH-Treffer). **Kein Praxisfall.**

## Befunde

* **Die Abgabe ist das Sechsfache des Grundsteuermessbetrags (`abgabe_ist_600`, `abgabe_sechsfach_exakt`):** 600 vH seit 1. 1. 2013, davor 400 vH (ab 1985), 345 vH (ab 1968) und weiter zurück bis 150 vH (`satz_stufen`). Der Betrag ist ab 2013 immer ganzzahlig in Cent, weil 600 vH ein Vielfaches von 100 sind; für die älteren Stufen (etwa 245 vH) legt der Wortlaut keine Rundung fest (Annahme 2).
* **Beitrag und Abgabe treffen denselben Gegenstand mit demselben Messbetrag, aber mit verschiedenen Sätzen (`gleicher_gegenstand`, `beitrag_nie_mehr_als_abgabe`):** 125 vH (Beitrag nach § 44 FLAG, für den Ausgleichsfonds für Familienbeihilfen) und 600 vH (Abgabe); ein Betrieb mit 100 Euro Messbetrag zahlt 125 Euro Beitrag und 600 Euro Abgabe (`beide_nebeneinander`); `beispiel_betrieb` rechnet vom Einheitswert aus.
  Eine Bestimmung, die die eine Abgabe auf die andere anrechnet oder eine von beiden ausschließt, steht im gelesenen Wortlaut nicht; das Modell nimmt als **Lesart** an, dass beide nebeneinander anfallen (Summe 725 vH, `beide_nebeneinander`).
* **Der Abgabeschuldner ist der Grundsteuerschuldner (Art I § 4), der Beitragsschuldner der „Grundstückeigentümer“ (§ 44 Abs 2 FLAG):** Beim Baurecht ist nach § 9 Abs 1 Z 3 GrStG der Berechtigte Grundsteuerschuldner, damit auch Abgabeschuldner (`schuldner_baurecht`); ob der Beitrag nach FLAG dann den Grundstückseigentümer oder den Berechtigten trifft, ist im Wortlaut nicht ausdrücklich geregelt (`sinngemäß` Grundsteuergesetz). Das Modell sagt zum Beitragsschuldner nichts.
* **Wer nicht selbst bewirtschaftet, kann sich den Betrag zurückholen (Art I § 4 zweiter Satz, `rueckerstattung_moeglich`):** vom Bewirtschafter, nicht vom Staat.

**Annahmen:** (1) Beträge in Cent; der Messbetrag ist Eingabe (aus dem Einheitswert mit `GrStG.Steuer.messbetrag`, Art `landForst`, oder bei unbebauten Grundstücken der besondere Messbetrag). (2) Die Abgabe wird auf ganze Cent abgerundet; der Wortlaut regelt keine Rundung, ab 2013 ist die Rundung ohne Wirkung. (3) Der besondere Messbetrag nach Art I § 2 lit b wird nach der Messzahl für land- und forstwirtschaftliche Betriebe (§ 19 Z 1 GrStG) gerechnet
(**Lesart**: Der Wortlaut sagt „wenn das Grundstück als land- und forstwirtschaftliches Vermögen … bewertet worden wäre“; der hypothetische Einheitswert ist Eingabe). (4) Beide Abgaben (Abgabe und Beitrag nach § 44 FLAG) fallen nebeneinander an (Lesart, siehe Befunde).

## Nicht modelliert

* Die Ermittlung des Einheitswerts und Messbetrags (Bewertungsgesetz 1955, GrStG), die Befreiungen der Grundsteuer (§ 2 und § 3 GrStG; Art I verweist nur für Schuldner, Haftung und Entrichtung auf das Grundsteuergesetz, nicht auf dessen Befreiungen; **ob sie auf die Abgabe durchschlagen, ist nicht gelesen**, Rechtsprechung dazu nicht gefunden), die Festsetzung des Jahresbetrags mit Bescheid und seine Geltung im Hauptveranlagungszeitraum (§ 3), Haftung (§ 5), Zuständigkeit (§ 6), Fälligkeit und Entrichtung (§ 7 mit §§ 29, 30 GrStG), Zerlegung auf Gemeinden.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.LFAbgabe.Betriebe

open AustrianLawLean.FLAG.BeitragLandwirtschaft (Objekt)

/-- Art I § 3: Der Satz in vH der Bemessungsgrundlage im Jahr `jahr` (Stufen ab 1. Jänner: 1960 150, 1962 175, 1963 200, 1965 225, 1967 245, 1968 345, 1985 400, 2013 600); vor 1960 kein Satz (`none`). -/
def satzVH (jahr : Nat) : Option Nat :=
  ((([(1960, 150), (1962, 175), (1963, 200), (1965, 225), (1967, 245), (1968, 345), (1985, 400), (2013, 600)] : List (Nat × Nat)).filter
    (fun p => p.1 ≤ jahr)).getLast?).map (·.2)

/-- Der Ausgang. -/
inductive Ergebnis where
  /-- Nicht erfasst (Gegenstand nach Art I § 1 nicht gegeben), nicht: null Euro. -/
  | nichtErfasst
  /-- Für das Jahr ist kein Satz modelliert. -/
  | satzNichtModelliert
  /-- Der Jahresbetrag in Cent. -/
  | abgabe (cent : Nat)
  deriving DecidableEq, Repr

/-- Art I § 3 und § 2: Der Jahresbetrag in Cent: Satz in vH mal Messbetrag (Cent), auf ganze Cent abgerundet (Annahme 2). -/
def abgabeBetrag (jahr messbetrag : Nat) : Option Nat := (satzVH jahr).map (fun s => messbetrag * s / 100)

/-- Art I § 1: Erfasst sind land- und forstwirtschaftliche Betriebe (Z 1) und unbebaute, nachhaltig land- und forstwirtschaftlich genutzte Grundstücke (Z 2); ein sonstiges Grundstück ist nicht erfasst. Der Gegenstand ist derselbe wie beim Beitrag nach § 44 FLAG. -/
def ergebnis (jahr : Nat) (o : Objekt) (messbetrag : Nat) : Ergebnis :=
  match o with
  | .sonstiges => .nichtErfasst
  | _ =>
    match abgabeBetrag jahr messbetrag with
    | some c => .abgabe c
    | none => .satzNichtModelliert

/-- Art I § 2: Der Messbetrag eines Betriebs (Z 1, lit a) aus dem Einheitswert (Cent) nach der Messzahl für land- und forstwirtschaftliche Betriebe; `none` bei Messbetrag unter 15 Cent (nicht festzustellen, § 18 GrStG). Für Z 2 gilt Annahme 3 (hypothetischer Einheitswert). -/
def messbetragAusEinheitswert (einheitswertCent : Nat) : Option Nat :=
  GrStG.Steuer.messbetrag .landForst einheitswertCent

/-- Art I § 4 erster Satz: Der Abgabeschuldner ist der Grundsteuerschuldner nach § 9 Abs 1 GrStG. -/
def abgabeSchuldner (k : GrStG.Steuer.Konstellation) : GrStG.Steuer.Schuldner := GrStG.Steuer.schuldner k

/-- Art I § 4 zweiter Satz: Wer den Grundbesitz nicht selbst bewirtschaftet, kann vom Bewirtschafter die Rückerstattung der Abgabe verlangen. -/
def rueckerstattungMoeglich (selbstBewirtschaftet : Bool) : Bool := !selbstBewirtschaftet

/-! ## Beispiele und Sätze -/

/-- Ausgewiesen (Zahlenbeispiele zu Art I § 3, Wortlaut der Stufen): Die Sätze 1960 bis 2013 und später; vor 1960 kein Satz. -/
theorem satz_stufen :
    satzVH 1959 = none ∧ satzVH 1960 = some 150 ∧ satzVH 1961 = some 150 ∧ satzVH 1962 = some 175 ∧ satzVH 1963 = some 200 ∧
    satzVH 1965 = some 225 ∧ satzVH 1967 = some 245 ∧ satzVH 1968 = some 345 ∧ satzVH 1985 = some 400 ∧
    satzVH 2012 = some 400 ∧ satzVH 2013 = some 600 ∧ satzVH 2026 = some 600 := by decide

/-- Befund: Der Satz für 2026 und der Satz der Fassung ab 1. 1. 2027 sind gleich (kein Enddatum, kein Valorisierungsmechanismus). -/
theorem satz_2026_2027_gleich : satzVH 2026 = satzVH 2027 := by decide

/-- Befund: Ab 2013 ist die Abgabe das Sechsfache des Messbetrags (für jeden Messbetrag, ohne Rundungsrest). -/
theorem abgabe_ist_600 (jahr m : Nat) (h : 2013 ≤ jahr) : ∃ s, satzVH jahr = some s ∧ s = 600 ∧ abgabeBetrag jahr m = some (6 * m) := by
  have h6 : 6 * m = m * 600 / 100 := by omega
  have : satzVH jahr = some 600 := by
    unfold satzVH
    have : ∀ j, 2013 ≤ j → ((([(1960, 150), (1962, 175), (1963, 200), (1965, 225), (1967, 245), (1968, 345), (1985, 400), (2013, 600)] : List (Nat × Nat)).filter
        (fun p => p.1 ≤ j)).getLast?).map (·.2) = some 600 := by
      intro j hj
      simp only [List.filter, List.getLast?]
      have a1 : decide (1960 ≤ j) = true := by simp; omega
      have a2 : decide (1962 ≤ j) = true := by simp; omega
      have a3 : decide (1963 ≤ j) = true := by simp; omega
      have a4 : decide (1965 ≤ j) = true := by simp; omega
      have a5 : decide (1967 ≤ j) = true := by simp; omega
      have a6 : decide (1968 ≤ j) = true := by simp; omega
      have a7 : decide (1985 ≤ j) = true := by simp; omega
      have a8 : decide (2013 ≤ j) = true := by simp; omega
      simp [a1, a2, a3, a4, a5, a6, a7, a8]
    exact this jahr h
  refine ⟨600, this, rfl, ?_⟩
  unfold abgabeBetrag
  rw [this]
  simp [h6]

/-- Befund: Der Betrag 600 vH eines Messbetrags von 100 Euro (10 000 Cent) ist 600 Euro (60 000 Cent); 245 vH von 3 Cent wären 7,35 Cent, abgerundet 7 (Rundung des Modells, nur für alte Stufen von Bedeutung). -/
theorem abgabe_sechsfach_exakt :
    abgabeBetrag 2026 10000 = some 60000 ∧ abgabeBetrag 2026 0 = some 0 ∧ abgabeBetrag 2026 3 = some 18 ∧
    abgabeBetrag 1967 3 = some 7 ∧ abgabeBetrag 1959 3 = none := by decide

/-- Der Gegenstand der Abgabe ist derselbe wie der des Beitrags nach § 44 FLAG (beide Objekte erfasst, sonstiges Grundstück nicht): Betrieb und unbebautes Grundstück ergeben bei gleichem Messbetrag denselben Betrag, ein sonstiges Grundstück keinen. -/
theorem gleicher_gegenstand :
    ergebnis 2026 .betrieb 10000 = .abgabe 60000 ∧ ergebnis 2026 .unbebautesGrundstueck 10000 = .abgabe 60000 ∧
    ergebnis 2026 .sonstiges 10000 = .nichtErfasst ∧ ergebnis 1959 .betrieb 10000 = .satzNichtModelliert ∧
    FLAG.BeitragLandwirtschaft.ergebnis .betrieb 10000 = .beitrag 12500 ∧
    FLAG.BeitragLandwirtschaft.ergebnis .sonstiges 10000 = .nichtErfasst := by decide

/-- Befund: Der Beitrag nach § 44 FLAG (125 vH) ist auf demselben Messbetrag nie höher als die Abgabe (600 vH, ab 2013), für jeden Messbetrag. -/
theorem beitrag_nie_mehr_als_abgabe (m : Nat) : FLAG.BeitragLandwirtschaft.beitragBetrag m ≤ 6 * m := by
  unfold FLAG.BeitragLandwirtschaft.beitragBetrag FLAG.BeitragLandwirtschaft.rundeKaufm
  omega

/-- Lesart: Beide Abgaben fallen nebeneinander an: Abgabe 600 Euro und Beitrag 125 Euro bei einem Messbetrag von 100 Euro, zusammen 725 Euro (7,25 mal der Messbetrag, Summe der Sätze 725 vH). -/
theorem beide_nebeneinander :
    abgabeBetrag 2026 10000 = some 60000 ∧ FLAG.BeitragLandwirtschaft.beitragBetrag 10000 = 12500 ∧ 60000 + 12500 = 72500 := by decide

/-- Beispiel (erfundene Zahl): Ein Betrieb mit einem Einheitswert von 10 000 Euro (1 000 000 Cent): Messzahl 1,6 vom Tausend für die ersten 3 650 Euro (5,84 Euro) und 2 vom Tausend für den Rest (12,70 Euro), zusammen 18,54 Euro (1 854 Cent) Messbetrag; die Abgabe 2026 ist das Sechsfache, 111,24 Euro; der Beitrag nach § 44 FLAG 125 vH, 23,175 Euro, kaufmännisch gerundet 23,18 Euro. -/
theorem beispiel_betrieb :
    messbetragAusEinheitswert 1000000 = some 1854 ∧ abgabeBetrag 2026 1854 = some 11124 ∧
    FLAG.BeitragLandwirtschaft.beitragBetrag 1854 = 2318 := by decide

/-- Ein Messbetrag unter 15 Cent wird nicht festgestellt (kein Messbetrag, keine Abgabe aus dem Einheitswert); `none` ist nicht „null Euro“. -/
theorem kleiner_messbetrag : messbetragAusEinheitswert 5000 = none := by decide

/-- Befund: Der Abgabeschuldner ist der Grundsteuerschuldner: beim Baurecht der Berechtigte, bei fremden Betriebsmitteln der Eigentümer des Grund und Bodens, sonst der Eigentümer. -/
theorem schuldner_baurecht :
    abgabeSchuldner .baurecht = .baurechtsberechtigter ∧ abgabeSchuldner .luFBetriebsmittelFremd = .eigentuemerDesGrundes ∧
    abgabeSchuldner .eigentuemer = .eigentuemer := by decide

/-- Art I § 4 zweiter Satz: Nur wer nicht selbst bewirtschaftet, kann die Rückerstattung verlangen (beide Ausgänge). -/
theorem rueckerstattung_moeglich :
    rueckerstattungMoeglich true = false ∧ rueckerstattungMoeglich false = true := by decide

/-- Befund: Mit dem Messbetrag steigt die Abgabe (schwach monoton, für jedes Jahr und alle Messbeträge, soweit ein Satz modelliert ist). -/
theorem abgabe_monoton (jahr : Nat) {a b : Nat} (h : a ≤ b) :
    ∀ x, abgabeBetrag jahr a = some x → ∃ y, abgabeBetrag jahr b = some y ∧ x ≤ y := by
  intro x hx
  unfold abgabeBetrag at hx ⊢
  cases hs : satzVH jahr with
  | none => simp [hs] at hx
  | some s =>
    simp only [hs, Option.map_some, Option.some.injEq] at hx
    refine ⟨b * s / 100, by simp, ?_⟩
    rw [← hx]
    exact Nat.div_le_div_right (Nat.mul_le_mul_right _ h)

end AustrianLawLean.LFAbgabe.Betriebe

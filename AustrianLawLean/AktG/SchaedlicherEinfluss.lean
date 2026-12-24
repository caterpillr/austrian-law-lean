import AustrianLawLean.AktG.EinberufungFristen

/-!
# Aktiengesellschaft: Schädigender Einfluss zum eigenen Vorteil (§§ 100 und 101 AktG)

Wer seinen Einfluss auf die Gesellschaft nutzt, um sich oder anderen **Sondervorteile** (Vorteile, die nicht der Gesellschaft dienen) zu verschaffen, und dazu ein
Organmitglied zum Schaden bestimmt, haftet. Das Modul rechnet die Voraussetzungen, die Mithaftenden, den Verzicht, den Anspruch der Gläubiger und die
Verjährung.

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, AktG (Gesetzesnummer `10002070`): § 100 (`NOR12027345`), § 101 (`NOR40119924`). § 101 gilt in dieser Fassung seit 1. August 2010; die Funktionen antworten ab diesem Tag.

Zitate:
* **§ 100 AktG:**
  * § 100 Abs 1: „Wer zu dem Zwecke, für sich oder einen anderen gesellschaftsfremde Sondervorteile zu erlangen, vorsätzlich unter Ausnutzung seines Einflusses auf die Gesellschaft ein Mitglied des Vorstands oder des Aufsichtsrats dazu bestimmt, zum Schaden der Gesellschaft oder ihrer Aktionäre zu handeln, ist zum Ersatz des daraus entstehenden Schadens verpflichtet.“
  * § 100 Abs 2 Satz 1: „Neben ihm haften als Gesamtschuldner die Mitglieder des Vorstands und des Aufsichtsrats, wenn sie unter Verletzung ihrer Pflichten (§§ 84, 99) gehandelt haben.“
  * § 100 Abs 2 Satz 2: „Sollte der gesellschaftsfremde Sondervorteil für einen anderen erreicht werden, so haftet auch dieser als Gesamtschuldner, wenn er die Beeinflussung vorsätzlich veranlaßt hat.“
  * § 100 Abs 3: „Die Ersatzpflicht tritt nicht ein, wenn der Einfluß benutzt wird, um einen Vorteil zu erlangen, der schutzwürdigen Interessen dient.“
  * § 100 Abs 4: „Für die Aufhebung der Ersatzpflicht gegenüber der Gesellschaft gilt sinngemäß § 84 Abs. 4 Satz 3 und 4.“
* **§ 101 AktG:**
  * § 101 Abs 1 Satz 1: „Die Ersatzpflicht besteht auch gegenüber den Gläubigern der Gesellschaft, soweit sie von dieser keine Befriedigung erlangen können.“
  * § 101 Abs 1 Satz 2: „Den Gläubigern gegenüber wird die Ersatzpflicht durch einen Verzicht oder Vergleich der Gesellschaft nicht aufgehoben.“
  * § 101 Abs 1 Satz 3: „Ist über das Vermögen der Gesellschaft das Insolvenzverfahren eröffnet, so übt während dessen Dauer der Masse- oder Sanierungsverwalter das Recht der Gläubiger aus.“
  * § 101 Abs 2: „Die Ansprüche aus den Vorschriften dieses Abschnittes verjähren in fünf Jahren.“
  * § 101 Abs 3: „Die Vorschriften dieses Abschnittes gelten nicht, wenn gesellschaftsfremde Sondervorteile durch Stimmrechtsausübung verfolgt werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen (24. Dezember 2026), `--gericht Justiz`: ‚AktG §100‘ und ‚AktG §101‘ je ein Treffer; Suche ‚Sondervorteil UND § 100 AktG‘ ohne Treffer.

* **OGH RS0029390** (2Ob591/94, `ECLI:AT:OGH0002:1994:RS0029390`), zu §§ 100 und 101: »Soweit der Aktionär durch eine Schädigung der Gesellschaft und die dadurch bedingte Verminderung des Wertes seiner Aktien einen Schaden erleidet, kann er diesen Schaden nicht ersetzt verlangen, weil es sich um einen mittelbaren Schaden handelt.«
  Entspricht `mittelbarerAktionaersschaden100`.

## Spannungen

### `verjaehrungRechtzeitig101`: Beginn der Frist

§ 101 Abs 2 nennt nur die Dauer von fünf Jahren, nicht ihren Beginn. Ohne festgestellten Beginn bleibt das Ergebnis offen.

### `aufhebung100`: ‚erst nach fünf Jahren‘

Gelesen wird: Am fünften Jahrestag der Entstehung ist der Verzicht noch nicht zulässig, erst am Tag danach. Die Ausnahme des Insolvenzvergleichs hebt nur die
zeitliche Schranke auf, nicht die Zustimmung der Hauptversammlung und das Widerspruchsrecht.

## Befunde

* **Haftung nur bei Vorsatz und Ausnutzung von Einfluss (`ersatzpflicht_beispiele100`).** Ein schutzwürdiges Interesse schließt sie aus. Abstimmen in der Hauptversammlung ist kein Fall dieses Abschnitts.
* **Vorstand und Aufsichtsrat haften mit, wenn sie pflichtwidrig mitgemacht haben (`mithaftung_beispiele100`).**
* **Verzicht erst nach fünf Jahren und mit Zustimmung (`verzicht_grenze100`);** gegenüber Gläubigern wirkt er nie.
* **Gläubiger nur für den Ausfall (`glaeubiger_beispiele101`).**
* **Ein Aktionär kann den Wertverlust seiner Aktien nicht einklagen (`mittelbarerAktionaersschaden100`).**

**Annahmen:** (1) Die Merkmale des Abs 1 sind festgestellt. (2) Die Frist wird wie eine Frist für eine Handlung behandelt.

## Nicht modelliert

* Schadenshöhe, Verursachung, das Verhältnis zu den allgemeinen Haftungsregeln und frühere Fassungen des § 101.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 100–101 AktG, OGH RS0029390 | `ersatzpflicht_beispiele100`, `mithaftung_beispiele100`, `verzicht_grenze100`, `glaeubiger_beispiele101`, `verjaehrung_beispiele101`

namespace AustrianLawLean.AktG.SchaedlicherEinfluss

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Regel argKalender)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.AktG.EinberufungFristen (seitTag)

/-- Beginn der gelesenen Fassung des § 101 (§ 100 gilt unverändert seit 1966). -/
def fassung101 : Datum := ⟨2010, 8, 1⟩

/-! ## Die Ersatzpflicht (§ 100) -/

/-- **§ 100 Abs 1 und 3, § 101 Abs 3:** Haftet, wer ein Organmitglied zum Schaden der Gesellschaft bestimmt? Alle vier Merkmale müssen vorliegen; die Ausnahme
    für schutzwürdige Interessen (Abs 3) ist eine Wertung; bei Verfolgung des Vorteils durch Stimmrechtsausübung gilt der Abschnitt nicht (§ 101 Abs 3).
    * @key p100/abs1
    * @key p100/abs3
    * @key p101/abs3 -/
def ersatzpflicht100 (tag : Datum) (zweckSondervorteil vorsaetzlich einflussAusgenutzt organZumSchadenBestimmt : Bool)
    (schutzwuerdigeInteressen : Wertung) (durchStimmrechtsausuebung : Bool) : Option Ausgang :=
  seitTag fassung101 tag (
    if durchStimmrechtsausuebung then .ausgeschlossen
    else if !(zweckSondervorteil && vorsaetzlich && einflussAusgenutzt && organZumSchadenBestimmt) then .ausgeschlossen
    else match schutzwuerdigeInteressen with
      | .ja => .ausgeschlossen
      | .nein => .besteht
      | .offen => .offen)

/-- **§ 100 Abs 2 Satz 1:** Haftet ein Vorstands- oder Aufsichtsratsmitglied als Gesamtschuldner neben dem Einflussnehmer? Wenn es pflichtwidrig (§§ 84, 99)
    gehandelt hat und die Ersatzpflicht nach Abs 1 besteht.
    * @key p100/abs2/satz1 -/
def organHaftetMit100 (tag : Datum) (ersatzpflicht : Ausgang) (pflichtwidrigNach84oder99 : Bool) : Option Ausgang :=
  seitTag fassung101 tag (
    if !pflichtwidrigNach84oder99 then .ausgeschlossen
    else match ersatzpflicht with
      | .besteht => .besteht
      | .offen => .offen
      | _ => .ausgeschlossen)

/-- **§ 100 Abs 2 Satz 2:** Haftet der andere, für den der Sondervorteil erreicht wird, als Gesamtschuldner? Nur wenn er die Beeinflussung vorsätzlich veranlasst
    hat und die Ersatzpflicht besteht.
    * @key p100/abs2/satz2 -/
def beguenstigterHaftetMit100 (tag : Datum) (ersatzpflicht : Ausgang) (vorteilFuerAnderen vorsaetzlichVeranlasst : Bool) : Option Ausgang :=
  seitTag fassung101 tag (
    if !(vorteilFuerAnderen && vorsaetzlichVeranlasst) then .ausgeschlossen
    else match ersatzpflicht with
      | .besteht => .besteht
      | .offen => .offen
      | _ => .ausgeschlossen)

/-- **§ 100 Abs 4 mit § 84 Abs 4 Satz 3 und 4:** Kann die Gesellschaft auf den Anspruch verzichten oder sich vergleichen? Erst nach fünf Jahren seit der
    Entstehung (außer der Ersatzpflichtige ist zahlungsunfähig oder überschuldet und vergleicht sich zu deren Überwindung), nur mit Zustimmung der
    Hauptversammlung und ohne Widerspruch einer Minderheit von 20 % des Grundkapitals.
    * @key p100/abs4 -/
def aufhebung100 (tag : Datum) (verzichtAm entstanden : Datum) (hauptversammlungStimmtZu : Bool) (widerspruchAnteil grundkapital : Nat)
    (insolvenzVergleich : Bool) : Option Ausgang :=
  seitTag fassung101 tag (
    if (insolvenzVergleich || Datum.lt (Datum.plusJahre entstanden 5) verzichtAm) && hauptversammlungStimmtZu
        && !(decide (0 < grundkapital) && decide (grundkapital ≤ 5 * widerspruchAnteil))
    then .besteht else .ausgeschlossen)

/-- **OGH RS0029390 (zu §§ 100, 101):** Kann ein Aktionär den Schaden verlangen, der nur im Wertverlust seiner Aktien durch die Schädigung der Gesellschaft
    liegt? Nein, er ist mittelbar. Über andere Schäden sagt der Satz nichts. -/
def mittelbarerAktionaersschaden100 (nurWertminderungDurchSchaedigungDerGesellschaft : Bool) : Ausgang :=
  if nurWertminderungDurchSchaedigungDerGesellschaft then .ausgeschlossen else .nichtGeregelt

/-! ## Gläubiger, Verjährung (§ 101) -/

/-- **§ 101 Abs 1 Satz 1:** Wie viel (Cent) kann ein Gläubiger vom Ersatzpflichtigen verlangen? Nur, soweit er von der Gesellschaft keine Befriedigung erlangen
    kann, höchstens seine Forderung und höchstens den Schaden.
    * @key p101/abs1/satz1 -/
def glaeubigerAnspruch101 (tag : Datum) (schaden forderung vonGesellschaftErlangbar : Nat) : Option Nat :=
  seitTag fassung101 tag (min schaden (forderung - vonGesellschaftErlangbar))

/-- **§ 101 Abs 1 Satz 2:** Hebt ein Verzicht oder Vergleich der Gesellschaft die Ersatzpflicht gegenüber den Gläubigern auf? Nein.
    * @key p101/abs1/satz2 -/
def aufhebungGegenGlaeubiger101 (tag : Datum) (verzichtOderVergleichDerGesellschaft : Bool) : Option Ausgang :=
  seitTag fassung101 tag (if verzichtOderVergleichDerGesellschaft then .ausgeschlossen else .nichtGeregelt)

/-- Wer das Recht der Gläubiger ausübt. -/
inductive Ausuebender101 where
  | glaeubiger
  | masseOderSanierungsverwalter
  deriving DecidableEq, Repr

/-- **§ 101 Abs 1 Satz 3:** Während eines Insolvenzverfahrens über die Gesellschaft übt der Verwalter das Recht aus.
    * @key p101/abs1/satz3 -/
def ausuebung101 (tag : Datum) (insolvenzverfahrenEroeffnetUndOffen : Bool) : Option Ausuebender101 :=
  seitTag fassung101 tag (if insolvenzverfahrenEroeffnetUndOffen then .masseOderSanierungsverwalter else .glaeubiger)

/-- **§ 101 Abs 2:** Ist die Geltendmachung am Tag `geltend` noch innerhalb der fünf Jahre? Den Beginn nennt das Gesetz nicht: ohne ihn offen. Ist er bekannt, wird
    ein freier letzter Tag nach § 903 ABGB verschoben.
    * @key p101/abs2 -/
def verjaehrungRechtzeitig101 (k : Fristkalender) (tag : Datum) (beginn : Option Datum) (geltend : Datum) : Option Wertung :=
  seitTag fassung101 tag (match beginn with
    | none => .offen
    | some b => (Regel.zivilrecht.ende k (Datum.plusJahre b 5).toTag).rechtzeitig geltend.toTag)

/-! ## Sätze -/

/-- **Die Ersatzpflicht:** alle Merkmale und kein schutzwürdiges Interesse: besteht; schutzwürdig: ausgeschlossen; offen: offen; ein fehlendes Merkmal oder
    Stimmrechtsausübung: ausgeschlossen. -/
theorem ersatzpflicht_beispiele100 :
    ersatzpflicht100 fassung101 true true true true .nein false = some .besteht ∧
    ersatzpflicht100 fassung101 true true true true .ja false = some .ausgeschlossen ∧
    ersatzpflicht100 fassung101 true true true true .offen false = some .offen ∧
    ersatzpflicht100 fassung101 false true true true .nein false = some .ausgeschlossen ∧
    ersatzpflicht100 fassung101 true false true true .nein false = some .ausgeschlossen ∧
    ersatzpflicht100 fassung101 true true false true .nein false = some .ausgeschlossen ∧
    ersatzpflicht100 fassung101 true true true false .nein false = some .ausgeschlossen ∧
    ersatzpflicht100 fassung101 true true true true .nein true = some .ausgeschlossen ∧
    ersatzpflicht100 ⟨2010, 7, 31⟩ true true true true .nein false = none := by decide

/-- **Wer mithaftet.** -/
theorem mithaftung_beispiele100 :
    organHaftetMit100 fassung101 .besteht true = some .besteht ∧ organHaftetMit100 fassung101 .offen true = some .offen ∧
    organHaftetMit100 fassung101 .ausgeschlossen true = some .ausgeschlossen ∧ organHaftetMit100 fassung101 .besteht false = some .ausgeschlossen ∧
    beguenstigterHaftetMit100 fassung101 .besteht true true = some .besteht ∧
    beguenstigterHaftetMit100 fassung101 .besteht true false = some .ausgeschlossen ∧
    beguenstigterHaftetMit100 fassung101 .besteht false true = some .ausgeschlossen ∧
    beguenstigterHaftetMit100 fassung101 .offen true true = some .offen ∧
    beguenstigterHaftetMit100 fassung101 .nichtGeregelt true true = some .ausgeschlossen ∧
    organHaftetMit100 ⟨2010, 7, 31⟩ .besteht true = none ∧ beguenstigterHaftetMit100 ⟨2010, 7, 31⟩ .besteht true true = none := by decide

/-- **Verzicht:** am fünften Jahrestag noch nicht, am Tag danach schon; 20 % Widerspruch verhindern ihn; ohne Zustimmung nie; im Insolvenzvergleich ohne
    Wartezeit. -/
theorem verzicht_grenze100 :
    aufhebung100 fassung101 ⟨2030, 3, 4⟩ ⟨2025, 3, 4⟩ true 0 1000 false = some .ausgeschlossen ∧
    aufhebung100 fassung101 ⟨2030, 3, 5⟩ ⟨2025, 3, 4⟩ true 0 1000 false = some .besteht ∧
    aufhebung100 fassung101 ⟨2030, 3, 5⟩ ⟨2025, 3, 4⟩ true 200 1000 false = some .ausgeschlossen ∧
    aufhebung100 fassung101 ⟨2030, 3, 5⟩ ⟨2025, 3, 4⟩ true 199 1000 false = some .besteht ∧
    aufhebung100 fassung101 ⟨2030, 3, 5⟩ ⟨2025, 3, 4⟩ false 0 1000 false = some .ausgeschlossen ∧
    aufhebung100 fassung101 ⟨2026, 3, 5⟩ ⟨2025, 3, 4⟩ true 0 1000 true = some .besteht ∧
    aufhebung100 fassung101 ⟨2030, 3, 5⟩ ⟨2025, 3, 4⟩ true 0 0 false = some .besteht ∧
    aufhebung100 ⟨2010, 7, 31⟩ ⟨2030, 3, 5⟩ ⟨2025, 3, 4⟩ true 0 1000 false = none := by decide

/-- **Gläubiger:** Forderung 100 000 Euro, von der Gesellschaft 30 000 zu haben, Schaden 50 000 Euro: verlangt werden können 50 000; bei Schaden 90 000 nur die
    offenen 70 000. -/
theorem glaeubiger_beispiele101 :
    glaeubigerAnspruch101 fassung101 5000000 10000000 3000000 = some 5000000 ∧
    glaeubigerAnspruch101 fassung101 9000000 10000000 3000000 = some 7000000 ∧
    glaeubigerAnspruch101 fassung101 9000000 10000000 10000000 = some 0 ∧
    aufhebungGegenGlaeubiger101 fassung101 true = some .ausgeschlossen ∧ aufhebungGegenGlaeubiger101 fassung101 false = some .nichtGeregelt ∧
    ausuebung101 fassung101 true = some .masseOderSanierungsverwalter ∧ ausuebung101 fassung101 false = some .glaeubiger ∧
    mittelbarerAktionaersschaden100 true = .ausgeschlossen ∧ mittelbarerAktionaersschaden100 false = .nichtGeregelt ∧
    glaeubigerAnspruch101 ⟨2010, 7, 31⟩ 1 1 0 = none ∧ aufhebungGegenGlaeubiger101 ⟨2010, 7, 31⟩ true = none ∧
    ausuebung101 ⟨2010, 7, 31⟩ true = none := by decide

/-- **Fünf Jahre:** Beginn 3. März 2025: bis 4. März 2030 (der 3. ist ein Sonntag) rechtzeitig, am 5. nicht; ohne Beginn offen. -/
theorem verjaehrung_beispiele101 :
    verjaehrungRechtzeitig101 (argKalender .offen) fassung101 (some ⟨2025, 3, 3⟩) ⟨2030, 3, 4⟩ = some .ja ∧
    verjaehrungRechtzeitig101 (argKalender .offen) fassung101 (some ⟨2025, 3, 3⟩) ⟨2030, 3, 5⟩ = some .nein ∧
    verjaehrungRechtzeitig101 (argKalender .offen) fassung101 none ⟨2030, 3, 5⟩ = some .offen ∧
    verjaehrungRechtzeitig101 (argKalender .offen) ⟨2010, 7, 31⟩ none ⟨2030, 3, 5⟩ = none := by decide

/-- **Gläubiger bekommen nie mehr als den Schaden und nie mehr als ihre Forderung** (§ 101 Abs 1 Satz 1). -/
theorem glaeubiger_hoechstens101 (t : Datum) (s f b x : Nat) (h : glaeubigerAnspruch101 t s f b = some x) : x ≤ s ∧ x ≤ f := by
  simp only [glaeubigerAnspruch101, seitTag] at h
  split at h
  · exact absurd h (by simp)
  · injection h with h'; omega

/-- **Grenzen:** erster Tag der Fassung; kleinstes Grundkapital. -/
theorem grenzen101 :
    ausuebung101 ⟨2010, 8, 1⟩ false = some .glaeubiger ∧
    aufhebung100 fassung101 ⟨2030, 3, 5⟩ ⟨2025, 3, 4⟩ true 1 1 false = some .ausgeschlossen := by decide

end AustrianLawLean.AktG.SchaedlicherEinfluss

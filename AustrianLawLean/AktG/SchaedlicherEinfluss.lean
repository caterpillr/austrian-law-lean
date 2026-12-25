import AustrianLawLean.AktG.EinberufungFristen
import AustrianLawLean.Grundlagen.HemmungFruehjahr2020

/-!
# Aktiengesellschaft: Schädigender Einfluss zum eigenen Vorteil (§§ 100 und 101 AktG)

Wer seinen Einfluss auf die Gesellschaft nutzt, um sich oder anderen **Sondervorteile** (Vorteile, die nicht der Gesellschaft dienen) zu verschaffen, und dazu ein
Organmitglied zum Schaden bestimmt, haftet. Das Modul rechnet die Voraussetzungen, die Mithaftenden, den Verzicht, den Anspruch der Gläubiger und die
Verjährung.

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, AktG (Gesetzesnummer `10002070`): § 100 (`NOR12027345`), § 101 (`NOR40119924`). § 100 gilt seit 1. Jänner 1966, § 101 in dieser Fassung seit 1. August 2010. Die Funktionen zu § 100 Abs 1 bis 3 antworten ab 1. Jänner 1966, die zu § 100 Abs 4 und § 101 ab 1. August 2010 (§ 84 Abs 4, auf den § 100 Abs 4 verweist, wurde damals geändert).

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
* **OGH RS0034409** (8Ob276/66; 2Ob356/74; 6Ob3/15g, `ECLI:AT:OGH0002:1966:RS0034409`), zum gleich gebauten § 84 Abs 6: »Bei Vorliegen der Voraussetzungen der dreißigjährigen Verjährung nach § 1489 ABGB findet die Verjährung nach § 84 Abs 6 AktG nicht statt.«
  Die Entscheidung 6Ob3/15g (2015) gibt außerdem wieder, dass die Frist des § 84 Abs 6 nach ständiger Rechtsprechung mit der Kenntnis von Schaden und Schädiger beginnt (2Ob356/74), und hält die in 2Ob356/74 vertretene
  Verdrängung der langen Frist nicht aufrecht. § 101 Abs 2 verweist darauf nicht; zu ihm ist nichts entschieden, soweit gelesen.

## Spannungen

### Verjährung nach § 101 Abs 2 und die lange Frist des § 1489 ABGB
**Art:** Analogie

**Wortlaut:** § 101 Abs 2 AktG „Die Ansprüche aus den Vorschriften dieses Abschnittes verjähren in fünf Jahren.“ (`NOR40119924`)

**Rechtsprechung:** OGH RS0034409 (8Ob276/66; 2Ob356/74; 6Ob3/15g) zum gleich gebauten § 84 Abs 6: »Bei Vorliegen der Voraussetzungen der dreißigjährigen Verjährung nach § 1489 ABGB findet die Verjährung nach § 84 Abs 6 AktG nicht statt.«

**Modell:** `verjaehrungRechtzeitig101` überträgt das nicht als feststehend: nach fünf Jahren ist das Ergebnis bei möglicher Straftat offen, sonst nein.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* `aufhebung100`: ‚erst nach fünf Jahren‘: Am fünften Jahrestag der Entstehung ist der Verzicht noch nicht zulässig, erst am Tag danach. Die Ausnahme des Insolvenzvergleichs hebt nur die
  zeitliche Schranke auf, nicht die Zustimmung der Hauptversammlung und das Widerspruchsrecht.

## Befunde

* **Haftung nur bei Vorsatz und Ausnutzung von Einfluss (`ersatzpflicht_beispiele100`).** Ein schutzwürdiges Interesse schließt sie aus. Abstimmen in der Hauptversammlung ist kein Fall dieses Abschnitts.
* **Vorstand und Aufsichtsrat haften mit, wenn sie pflichtwidrig mitgemacht haben (`mithaftung_beispiele100`).**
* **Verzicht erst nach fünf Jahren und mit Zustimmung (`verzicht_grenze100`);** gegenüber Gläubigern wirkt er nie.
* **Nach fünf Jahren ist nicht alles verjährt: Bei möglicher Straftat bleibt das Ergebnis offen (`verjaehrung_beispiele101`).**
* **Gläubiger nur für den Ausfall (`glaeubiger_beispiele101`).**
* **Ein Aktionär kann den Wertverlust seiner Aktien nicht einklagen (`mittelbarerAktionaersschaden100`).**

**Annahmen:** (1) Die Merkmale des Abs 1 sind festgestellt. (2) Die Frist wird wie eine Frist für eine Handlung behandelt und beginnt mit der Kenntnis. (3) Ob eine Straftat im Sinn des § 1489 Satz 2 ABGB in Frage kommt, ist eine Wertung.

## Nicht modelliert

* Schadenshöhe, Verursachung, das Verhältnis zu den allgemeinen Haftungsregeln (außer § 1489 Satz 2 als Vorbehalt), die dreißigjährige Frist selbst und frühere Fassungen des § 101.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 100–101 AktG, OGH RS0029390 | `ersatzpflicht_beispiele100`, `mithaftung_beispiele100`, `verzicht_grenze100`, `glaeubiger_beispiele101`, `verjaehrung_beispiele101`

namespace AustrianLawLean.AktG.SchaedlicherEinfluss

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Regel argKalender)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.AktG.EinberufungFristen (seitTag)

/-- § 100 und § 101 Abs 3 gelten unverändert seit 1. Jänner 1966. -/
def fassung100 : Datum := ⟨1966, 1, 1⟩
/-- Beginn der gelesenen Fassung des § 101 (und des § 84 Abs 4, auf den § 100 Abs 4 verweist). -/
def fassung101 : Datum := ⟨2010, 8, 1⟩

/-! ## Die Ersatzpflicht (§ 100) -/

/-- **§ 100 Abs 1 und 3, § 101 Abs 3:** Haftet, wer ein Organmitglied zum Schaden der Gesellschaft oder ihrer Aktionäre bestimmt? Alle vier Merkmale müssen vorliegen; die Ausnahme
    für schutzwürdige Interessen (Abs 3) ist eine Wertung; bei Verfolgung des Vorteils durch Stimmrechtsausübung gilt der Abschnitt nicht (§ 101 Abs 3).
    * @key p100/abs1
    * @key p100/abs3
    * @key p101/abs3 -/
def ersatzpflicht100 (tag : Datum) (zweckSondervorteil vorsaetzlich einflussAusgenutzt organZumSchadenBestimmt : Bool)
    (schutzwuerdigeInteressen : Wertung) (durchStimmrechtsausuebung : Bool) : Option Ausgang :=
  seitTag fassung100 tag (
    if durchStimmrechtsausuebung then .ausgeschlossen
    else if !(zweckSondervorteil && vorsaetzlich && einflussAusgenutzt && organZumSchadenBestimmt) then .ausgeschlossen
    else match schutzwuerdigeInteressen with
      | .ja => .ausgeschlossen
      | .nein => .besteht
      | .offen => .offen)

/-- **§ 100 Abs 2 Satz 1:** Haftet ein Vorstands- oder Aufsichtsratsmitglied als Gesamtschuldner neben dem Einflussnehmer? Wenn es pflichtwidrig (§§ 84, 99)
    gehandelt hat und die Ersatzpflicht nach Abs 1 besteht. Sonst sagt der Satz nichts: eine Haftung aus anderem Grund bleibt möglich.
    * @key p100/abs2/satz1 -/
def organHaftetMit100 (tag : Datum) (ersatzpflicht : Ausgang) (pflichtwidrigNach84oder99 : Bool) : Option Ausgang :=
  seitTag fassung100 tag (
    if !pflichtwidrigNach84oder99 then .nichtGeregelt
    else match ersatzpflicht with
      | .besteht => .besteht
      | .offen => .offen
      | _ => .nichtGeregelt)

/-- **§ 100 Abs 2 Satz 2:** Haftet der andere, für den der Sondervorteil erreicht wird, als Gesamtschuldner? Wenn er die Beeinflussung vorsätzlich veranlasst
    hat und die Ersatzpflicht besteht; sonst sagt der Satz nichts.
    * @key p100/abs2/satz2 -/
def beguenstigterHaftetMit100 (tag : Datum) (ersatzpflicht : Ausgang) (vorteilFuerAnderen vorsaetzlichVeranlasst : Bool) : Option Ausgang :=
  seitTag fassung100 tag (
    if !(vorteilFuerAnderen && vorsaetzlichVeranlasst) then .nichtGeregelt
    else match ersatzpflicht with
      | .besteht => .besteht
      | .offen => .offen
      | _ => .nichtGeregelt)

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

/-- **§ 101 Abs 1 Satz 1 und 2:** Wie viel (Cent) kann ein Gläubiger vom Ersatzpflichtigen verlangen? Nur, soweit er von der Gesellschaft keine Befriedigung erlangen
    kann, höchstens seine Forderung und höchstens den Schaden. Ein Verzicht oder Vergleich der Gesellschaft hebt die Ersatzpflicht gegenüber den Gläubigern nicht auf
    (Satz 2) und ist darum keine Eingabe.
    * @key p101/abs1/satz1
    * @key p101/abs1/satz2 -/
def glaeubigerAnspruch101 (tag : Datum) (schaden forderung vonGesellschaftErlangbar : Nat) : Option Nat :=
  seitTag fassung101 tag (min schaden (forderung - vonGesellschaftErlangbar))

/-- Wer das Recht der Gläubiger ausübt. -/
inductive Ausuebender101 where
  | glaeubiger
  | masseOderSanierungsverwalter
  deriving DecidableEq, Repr

/-- **§ 101 Abs 1 Satz 3:** Während eines Insolvenzverfahrens über die Gesellschaft übt der Verwalter das Recht aus.
    * @key p101/abs1/satz3 -/
def ausuebung101 (tag : Datum) (insolvenzverfahrenEroeffnetUndOffen : Bool) : Option Ausuebender101 :=
  seitTag fassung101 tag (if insolvenzverfahrenEroeffnetUndOffen then .masseOderSanierungsverwalter else .glaeubiger)

/-- **§ 101 Abs 2:** Ist die Geltendmachung am Tag `geltend` noch rechtzeitig? Den Beginn nennt der Text nicht; angenommen ist der Tag der Kenntnis von Schaden und
    Schädiger (so zum gleich gebauten § 84 Abs 6 die Rechtsprechung, siehe Spannungen). Ohne Kenntnis: offen. Bis zum fünften Jahrestag (freie Tage nach § 903 ABGB
    verschoben) rechtzeitig. Danach: nein, außer eine Straftat im Sinn des § 1489 Satz 2 ABGB kommt in Frage (`straftat1489`), dann offen: ob die dreißigjährige Frist
    neben § 101 Abs 2 gilt, hat für § 101 keine gelesene Entscheidung gesagt. Die Tage vom 22. März bis 30. April 2020 zählen nach § 2 1. COVID-19-JuBG nicht mit.
    * @key p101/abs2
    * @key 20011087/p2/t1 -/
def verjaehrungRechtzeitig101 (k : Fristkalender) (tag : Datum) (kenntnis : Option Datum) (geltend : Datum) (straftat1489 : Wertung) : Option Wertung :=
  seitTag fassung101 tag (match kenntnis with
    | none => .offen
    | some b =>
      match (AustrianLawLean.Grundlagen.HemmungFruehjahr2020.endeMonate .zivilrecht k b (fun d => Datum.plusJahre d 5)).rechtzeitig geltend.toTag with
      | .ja => .ja
      | w => if straftat1489 = .nein then w else .offen)

/-! ## Sätze -/

/-- **Die Ersatzpflicht:** alle Merkmale und kein schutzwürdiges Interesse: besteht; schutzwürdig: ausgeschlossen; offen: offen; ein fehlendes Merkmal oder
    Stimmrechtsausübung: ausgeschlossen. -/
theorem ersatzpflicht_beispiele100 :
    ersatzpflicht100 fassung100 true true true true .nein false = some .besteht ∧
    ersatzpflicht100 fassung100 true true true true .ja false = some .ausgeschlossen ∧
    ersatzpflicht100 fassung100 true true true true .offen false = some .offen ∧
    ersatzpflicht100 fassung100 false true true true .nein false = some .ausgeschlossen ∧
    ersatzpflicht100 fassung100 true false true true .nein false = some .ausgeschlossen ∧
    ersatzpflicht100 fassung100 true true false true .nein false = some .ausgeschlossen ∧
    ersatzpflicht100 fassung100 true true true false .nein false = some .ausgeschlossen ∧
    ersatzpflicht100 fassung100 true true true true .nein true = some .ausgeschlossen ∧
    ersatzpflicht100 ⟨2000, 1, 1⟩ true true true true .nein false = some .besteht ∧
    ersatzpflicht100 ⟨1965, 12, 31⟩ true true true true .nein false = none := by decide

/-- **Wer mithaftet:** besteht nur bei Pflichtwidrigkeit bzw. vorsätzlicher Veranlassung, sonst regelt Abs 2 nichts. -/
theorem mithaftung_beispiele100 :
    organHaftetMit100 fassung100 .besteht true = some .besteht ∧ organHaftetMit100 fassung100 .offen true = some .offen ∧
    organHaftetMit100 fassung100 .ausgeschlossen true = some .nichtGeregelt ∧ organHaftetMit100 fassung100 .besteht false = some .nichtGeregelt ∧
    beguenstigterHaftetMit100 fassung100 .besteht true true = some .besteht ∧
    beguenstigterHaftetMit100 fassung100 .besteht true false = some .nichtGeregelt ∧
    beguenstigterHaftetMit100 fassung100 .besteht false true = some .nichtGeregelt ∧
    beguenstigterHaftetMit100 fassung100 .offen true true = some .offen ∧
    beguenstigterHaftetMit100 fassung100 .nichtGeregelt true true = some .nichtGeregelt ∧
    organHaftetMit100 ⟨1965, 12, 31⟩ .besteht true = none ∧ beguenstigterHaftetMit100 ⟨1965, 12, 31⟩ .besteht true true = none := by decide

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
    ausuebung101 fassung101 true = some .masseOderSanierungsverwalter ∧ ausuebung101 fassung101 false = some .glaeubiger ∧
    mittelbarerAktionaersschaden100 true = .ausgeschlossen ∧ mittelbarerAktionaersschaden100 false = .nichtGeregelt ∧
    glaeubigerAnspruch101 ⟨2010, 7, 31⟩ 1 1 0 = none ∧
    ausuebung101 ⟨2010, 7, 31⟩ true = none := by decide

/-- **Fünf Jahre:** Kenntnis am 3. März 2025: bis 4. März 2030 (der 3. ist ein Sonntag) rechtzeitig, am 5. ohne Straftat nicht, mit möglicher Straftat offen; ohne
    Kenntnis offen. -/
theorem verjaehrung_beispiele101 :
    verjaehrungRechtzeitig101 (argKalender .offen) fassung101 (some ⟨2025, 3, 3⟩) ⟨2030, 3, 4⟩ .nein = some .ja ∧
    verjaehrungRechtzeitig101 (argKalender .offen) fassung101 (some ⟨2025, 3, 3⟩) ⟨2030, 3, 5⟩ .nein = some .nein ∧
    verjaehrungRechtzeitig101 (argKalender .offen) fassung101 (some ⟨2025, 3, 3⟩) ⟨2030, 3, 5⟩ .ja = some .offen ∧
    verjaehrungRechtzeitig101 (argKalender .offen) fassung101 (some ⟨2025, 3, 3⟩) ⟨2030, 3, 5⟩ .offen = some .offen ∧
    verjaehrungRechtzeitig101 (argKalender .offen) fassung101 none ⟨2030, 3, 5⟩ .nein = some .offen ∧
    verjaehrungRechtzeitig101 (argKalender .offen) ⟨2010, 7, 31⟩ none ⟨2030, 3, 5⟩ .nein = none := by decide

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

/-- **Erster Tag der Fassung von § 100:** 1. Jänner 1966. -/
theorem erster_tag100 : ersatzpflicht100 ⟨1966, 1, 1⟩ true true true true .nein false = some .besteht := by decide

/-- Frühjahr 2020: Kenntnis am 1. April 2015: die fünf Jahre enden rechnerisch am 1. April 2020, mit den 40 Tagen am 11. Mai. -/
theorem verjaehrung101_fruehjahr2020 :
    verjaehrungRechtzeitig101 (argKalender .offen) fassung101 (some ⟨2015, 4, 1⟩) ⟨2020, 5, 11⟩ .nein = some .ja ∧
    verjaehrungRechtzeitig101 (argKalender .offen) fassung101 (some ⟨2015, 4, 1⟩) ⟨2020, 5, 12⟩ .nein = some .nein := by decide +kernel

end AustrianLawLean.AktG.SchaedlicherEinfluss

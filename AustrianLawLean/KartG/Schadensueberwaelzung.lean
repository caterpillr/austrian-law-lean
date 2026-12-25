import AustrianLawLean.KartG.Schadenersatz

/-!
# Wenn der überhöhte Preis weitergegeben wurde (§ 37f KartG)

Fassung: RIS, Kartellgesetz 2005 (Gesetzesnummer `20004174`), geltende Fassung am 25. Dezember 2026, CC BY 4.0. § 37f (`NOR40192521`). Für alte Schäden wird § 37a in der Fassung vom 1. März 2013 (`NOR40146424`) genannt.

Ein Kartell verlangt zu viel. Der Händler zahlt das und erhöht seinen eigenen Preis. Wer hat dann den Schaden?

* **Klagt der Händler,** kann das Kartellmitglied einwenden, dass er den Aufschlag weitergegeben hat. Das muss das Kartellmitglied beweisen. Der Händler kann trotzdem den Gewinn verlangen, der ihm entging, etwa weil er weniger verkauft hat.
* **Klagt der Kunde des Händlers,** muss er die Weitergabe beweisen. Das Gesetz hilft ihm: Stehen Verstoß, Aufschlag und Kauf fest, wird die Weitergabe vermutet.
* **Streitverkündung:** Damit das Kartellmitglied nicht zweimal zahlt, kann es den anderen Abnehmer in den Prozess hineinziehen. Der ist dann an das Ergebnis gebunden.
* **Dasselbe gilt spiegelbildlich,** wenn ein Einkaufskartell Lieferanten zu wenig zahlt.

Wer Abnehmer ist und wer haftet, rechnet `KartG.Schadenersatz`.

## Rechtsprechung

Abfrage am 25. Dezember 2026 nach Norm und im Volltext zu § 37f (Justiz, VwGH, VfGH): kein Rechtssatz. OLG Wien 5 R 191/23d ist im Volltext gelesen; dort ging es um eine Streitverkündung an einen anderen Beteiligten, nicht an einen Abnehmer.

**Materialien** (Auslegungshilfe): ErläutRV 1522 BlgNR XXV. GP zu § 37f. Weitergegeben ist ein Aufschlag nur, wenn der höhere Preis auf dem Verstoß beruht und nicht auf eigenen Anstrengungen des Händlers.

## Befunde

* **Wer den Aufschlag weitergibt, verliert nicht jeden Anspruch** (`kartg_weitergabe_einrede`): Der entgangene Gewinn bleibt.
* **Für die Vermutung muss der Kunde drei Dinge beweisen,** dafür nicht die Weitergabe selbst (`kartg_weitergabe_vermutet`). Das Kartellmitglied kann sie leichter entkräften als sonst: Es genügt, das Gegenteil glaubhaft zu machen.
* **Wem der Streit zu spät verkündet wurde,** der ist nicht nach dieser Regel gebunden (`kartg_streitverkuendung_bindung`).

## Auslegung

* **§ 37f Abs 1:** Was nicht bewiesen ist, gilt als nicht weitergegeben. Es gibt nie weniger als null Ersatz.
* **§ 37f Abs 4 Schlussteil:** Beruht das erste Urteil nur auf der Vermutung des Abs 3, wäre der Händler nach den Erläuterungen nicht gebunden; das Gesetz nimmt diesen Fall nicht aus. Eine Entscheidung dazu ist nicht bekannt, das Modell sagt `offen`.
* **Preisaufschlag:** Der Unterschied zwischen dem bezahlten Preis und dem Preis, den es im Wettbewerb gegeben hätte (`preisschadenCent`).

## Zeitlicher Bereich

* § 37f gilt für Schäden, die ab 27. Dezember 2016 entstanden sind (§ 86 Abs 9). Für ältere geben die Funktionen `none`. Bei Verstößen ab 1. März 2013 sagt die damalige Fassung des § 37a nur, dass der Anspruch nicht schon deshalb ausgeschlossen ist, weil die Ware weiterveräußert wurde.

## Nicht modelliert

* @nicht-modelliert p37f/abs5: Bei einem Einkaufskartell gelten Abs 1 bis 4 sinngemäß für Lieferanten. Dieselben Funktionen gelten dann mit vertauschten Rollen; den Preisschaden rechnet `preisschadenCent` für beide Seiten.
* Wie die Höhe von Aufschlag und Weitergabe geschätzt wird (§ 273 ZPO).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 37f KartG (Weitergabe des Preisaufschlags: Einrede, Beweislast, Vermutung, Streitverkündung) | `kartg_preisschaden`, `kartg_weitergabe_einrede`, `kartg_weitergabe_nie_zu_viel`, `kartg_weitergabe_vermutet`, `kartg_streitverkuendung_bindung`

namespace AustrianLawLean.KartG.Schadensueberwaelzung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder nicht)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.KartG.Schadenersatz (Abnehmer)

/-! ## Der Preis -/

/-- Auf welcher Seite des Markts der Verstoß wirkt. -/
inductive Seite where
  /-- Die Beteiligten verkaufen zu teuer. -/
  | verkauf
  /-- Die Beteiligten kaufen zu billig ein (Abs 5). -/
  | einkauf
  deriving DecidableEq, Repr

/-- § 37f Abs 1 und 5: Der Schaden aus dem Preis allein, für beide Seiten des Markts. `tatsaechlich`: der vereinbarte Preis, `wettbewerb`: der Preis ohne den Verstoß, beide in Cent. -/
def preisschadenCent (s : Seite) (tatsaechlich wettbewerb : Nat) : Nat :=
  match s with
  | .verkauf => tatsaechlich - wettbewerb
  | .einkauf => wettbewerb - tatsaechlich

/-- Wer 120 Euro statt 100 Euro zahlt, hat 20 Euro Schaden. Wer als Lieferant 80 Euro statt 100 Euro bekommt, ebenso. -/
theorem kartg_preisschaden :
    preisschadenCent .verkauf 12000 10000 = 2000 ∧ preisschadenCent .einkauf 8000 10000 = 2000 ∧ preisschadenCent .verkauf 8000 10000 = 0 ∧ preisschadenCent .einkauf 12000 10000 = 0 := by
  decide

/-! ## Klage des unmittelbaren Abnehmers (Abs 1) -/

/-- § 37f Abs 1: Wie viel bekommt der Kläger? `aufschlagCent`: der überhöhte Teil des Preises. `weitergegebenCent`: was er davon weitergegeben hat, soweit der Beklagte das eingewendet und bewiesen hat. `gewinnCent`: der Gewinn, der ihm entgangen ist. `none`: Schaden vor dem 27. Dezember 2016.
    * @key p37f/abs1/satz1, p37f/abs1/satz2, p37f/abs1/satz3 -/
def ersatzCent (schaden : KalenderTag) (aufschlagCent weitergegebenCent gewinnCent : Nat) : Option Nat :=
  if schaden.val.lt (kt 2016 12 27).val then none else some (aufschlagCent - weitergegebenCent + gewinnCent)

/-- Ein Händler hat 50.000 Euro zu viel gezahlt. Beweist das Kartellmitglied, dass er 30.000 Euro weitergegeben hat, bekommt er 20.000 Euro. Hat er zusätzlich 5.000 Euro Gewinn verloren, sind es 25.000 Euro. Hat er alles weitergegeben, bleibt ihm der entgangene Gewinn. -/
theorem kartg_weitergabe_einrede :
    ersatzCent (kt 2020 5 4) 5000000 0 0 = some 5000000 ∧ ersatzCent (kt 2020 5 4) 5000000 3000000 0 = some 2000000 ∧ ersatzCent (kt 2020 5 4) 5000000 3000000 500000 = some 2500000 ∧ ersatzCent (kt 2020 5 4) 5000000 5000000 500000 = some 500000 ∧
    ersatzCent (kt 2016 12 27) 5000000 6000000 0 = some 0 ∧ ersatzCent (kt 2016 12 26) 5000000 0 0 = none := by
  decide

/-- Teilen sich Händler und Kunde den Aufschlag richtig auf, zahlt das Kartellmitglied zusammen genau den Aufschlag und den entgangenen Gewinn, nie doppelt. -/
theorem kartg_weitergabe_nie_zu_viel (s : KalenderTag) (aufschlag weitergegeben gewinn h : Nat) (hw : weitergegeben ≤ aufschlag) (he : ersatzCent s aufschlag weitergegeben gewinn = some h) : h + weitergegeben = aufschlag + gewinn := by
  unfold ersatzCent at he
  split at he
  · cases he
  · simp only [Option.some.injEq] at he; omega

/-! ## Klage des mittelbaren Abnehmers (Abs 2 und 3) -/

/-- § 37f Abs 2 und 3: Ist davon auszugehen, dass der Aufschlag an den mittelbaren Abnehmer weitergegeben wurde? `bewiesen`: Er hat die Weitergabe selbst bewiesen. Sonst hilft die Vermutung, wenn er `verletzung`, `aufschlag` (für die unmittelbaren Abnehmer) und `ware` (Kauf der betroffenen Ware oder von etwas, das sie enthält) nachweist und der Beklagte das Gegenteil nicht glaubhaft macht. `none`: Schaden vor dem 27. Dezember 2016.
    * @key p37f/abs2, p37f/abs3/z1, p37f/abs3/z2, p37f/abs3/z3, p37f/abs3/satz1, p37f/abs3/s1/satz1, p37f/abs3/s1/satz2 -/
def weitergabeAnzunehmen (schaden : KalenderTag) (bewiesen verletzung aufschlag ware gegenteilGlaubhaft : Wertung) : Option Wertung :=
  if schaden.val.lt (kt 2016 12 27).val then none else some (oder bewiesen (und (und verletzung (und aufschlag ware)) (nicht gegenteilGlaubhaft)))

/-- Weist die Kundin eines Händlers Kartell, Aufschlag und Kauf nach, wird die Weitergabe vermutet. Fehlt einer dieser drei Beweise, muss sie die Weitergabe selbst beweisen. Macht das Kartellmitglied glaubhaft, dass der Händler nichts weitergegeben hat, fällt die Vermutung weg. -/
theorem kartg_weitergabe_vermutet :
    weitergabeAnzunehmen (kt 2016 12 27) .nein .ja .ja .ja .nein = some .ja ∧ weitergabeAnzunehmen (kt 2020 5 4) .nein .nein .ja .ja .nein = some .nein ∧ weitergabeAnzunehmen (kt 2020 5 4) .nein .ja .nein .ja .nein = some .nein ∧ weitergabeAnzunehmen (kt 2020 5 4) .nein .ja .ja .nein .nein = some .nein ∧
    weitergabeAnzunehmen (kt 2020 5 4) .nein .ja .ja .ja .ja = some .nein ∧ weitergabeAnzunehmen (kt 2020 5 4) .ja .nein .nein .nein .ja = some .ja ∧ weitergabeAnzunehmen (kt 2020 5 4) .nein .ja .ja .ja .offen = some .offen ∧ weitergabeAnzunehmen (kt 2016 12 26) .ja .ja .ja .ja .nein = none := by
  decide

/-! ## Streitverkündung (Abs 4) -/

/-- § 37f Abs 4: Kann der Beklagte diesem Abnehmer zur Frage der Weitergabe den Streit verkünden? Klagt ein unmittelbarer Abnehmer, dann einem mittelbaren, und umgekehrt. Für andere sagt Abs 4 nichts; dort gilt § 21 ZPO allein.
    * @key p37f/abs4/z1, p37f/abs4/z2 -/
def streitverkuendung (klaeger empfaenger : Abnehmer) : Ausgang :=
  match klaeger, empfaenger with
  | .unmittelbar, .mittelbar | .mittelbar, .unmittelbar => .besteht
  | .offen, _ | _, .offen => .offen
  | _, _ => .nichtGeregelt

/-- § 37f Abs 4 Schlussteil: Ist der Abnehmer, dem der Streit verkündet wurde, an die rechtskräftige Entscheidung über die Weitergabe gebunden? `rechtzeitig`: Der Streit wurde ihm rechtzeitig verkündet. `nurVermutung`: Das Gericht hat die Weitergabe nur wegen der Vermutung des Abs 3 angenommen; die gibt es nur, wenn ein mittelbarer Abnehmer klagt.
    * @key p37f/abs4/satz1, p37f/abs4/s1 -/
def gebunden (klaeger empfaenger : Abnehmer) (rechtzeitig : Wertung) (rechtskraeftig nurVermutung : Bool) : Ausgang :=
  match streitverkuendung klaeger empfaenger with
  | .besteht => match rechtzeitig, rechtskraeftig with
    | .nein, _ | _, false => .nichtGeregelt
    | .offen, true => .offen
    | .ja, true => if nurVermutung && klaeger = .mittelbar then .offen else .besteht
  | a => a

/-- Klagt der Händler, kann das Kartellmitglied dessen Kunden den Streit verkünden. Der Kunde ist dann an das Urteil gebunden, wenn das rechtzeitig war. Klagt der Kunde und wurde die Weitergabe nur vermutet, ist offen, ob das den Händler bindet. -/
theorem kartg_streitverkuendung_bindung :
    streitverkuendung .unmittelbar .mittelbar = .besteht ∧ streitverkuendung .mittelbar .unmittelbar = .besteht ∧ streitverkuendung .mittelbar .mittelbar = .nichtGeregelt ∧ streitverkuendung .unmittelbar .unmittelbar = .nichtGeregelt ∧ streitverkuendung .unmittelbar .keiner = .nichtGeregelt ∧ streitverkuendung .offen .mittelbar = .offen ∧ streitverkuendung .unmittelbar .offen = .offen ∧
    gebunden .unmittelbar .mittelbar .ja true false = .besteht ∧ gebunden .unmittelbar .mittelbar .nein true false = .nichtGeregelt ∧ gebunden .unmittelbar .mittelbar .ja false false = .nichtGeregelt ∧ gebunden .unmittelbar .mittelbar .offen true false = .offen ∧ gebunden .mittelbar .unmittelbar .ja true true = .offen ∧ gebunden .mittelbar .unmittelbar .ja true false = .besteht ∧ gebunden .unmittelbar .mittelbar .ja true true = .besteht ∧ gebunden .mittelbar .mittelbar .ja true false = .nichtGeregelt := by
  decide

end AustrianLawLean.KartG.Schadensueberwaelzung

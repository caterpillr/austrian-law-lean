import AustrianLawLean.BAO.Fristen
import AustrianLawLean.FinStrG.Geltung

/-!
# Fälligkeit und Einbringung der Geldstrafe, Verwertung verfallener Sachen (§§ 171 bis 174 FinStrG)

Fassung: RIS, geltende Fassung am 24. Dezember 2026, CC BY 4.0. § 171 `NOR40144947`, § 172 `NOR40144948`, § 173 `NOR12043203`, § 174 `NOR40218786`.

* **§ 171 Abs 1:** Geldstrafen und Wertersätze werden „mit Ablauf eines Monats nach Rechtskraft der Entscheidung fällig“; an einem „Samstag, Sonntag, gesetzlichen Feiertag, Karfreitag oder 24. Dezember“ „gilt als Fälligkeitstag der nächste Tag, der nicht einer der vorgenannten Tage ist“.
* **§ 171 Abs 3:** Stand bei der Entscheidung noch nicht fest, ob der Verfall vollziehbar ist, „wird der Wertersatz fällig, wenn die verfallenen Gegenstände nicht in den Gewahrsam der Finanzstrafbehörde gebracht werden können“. Kommt nur ein Teil zustande, bestimmt die Behörde den Betrag „durch Bescheid“; „für die Fälligkeit dieses Wertersatzes gilt Abs. 1 sinngemäß“.
* **§ 171 Abs 4:** Bei anerkannten Pfand- oder Zurückbehaltungsrechten sind die Sachen zu verwerten und „die gesicherten Forderungen aus dem Erlös zu befriedigen“, nach ihrem Rang; „Forderungen mit gleichem Rang, die im Erlös keine Deckung finden, sind im Verhältnis ihrer Höhe zu befriedigen“. Was dafür „aufgewendet worden ist, ist mit Bescheid vom Bestraften als Wertersatz einzufordern“.
* **§ 171 Abs 5:** Für „Zwangs- und Ordnungsstrafen“ gilt die Bundesabgabenordnung.
* **§ 172 Abs 1:** Einhebung, Sicherung und Einbringung obliegen den Finanzstrafbehörden; es gelten „die Bundesabgabenordnung und die Abgabenexekutionsordnung sinngemäß“.
* **§ 172 Abs 2:** „Ein Sicherstellungsauftrag darf erst nach Einleitung des Finanzstrafverfahrens (§ 82 Abs. 3 und § 83 Abs. 3) erlassen werden.“
* **§ 173:** Stirbt der Beschuldigte „vor Eintritt der Rechtskraft“, „ist das Strafverfahren einzustellen“. Stirbt der Bestrafte danach, „geht die Verbindlichkeit zur Entrichtung von Geldstrafen, Wertersätzen und Kosten nicht auf die Erben über“.
* **§ 174 Abs 1:** Verfallene Sachen sind wie gepfändete zu verwerten. Sie können, „wenn sie nicht nach § 171 Abs. 4 zu verwerten sind, für die Deckung des Sachaufwandes des Bundes verwendet werden“. Was „weder verwertet noch verwendet werden“ kann, ist „zu vernichten“.
* **§ 174 Abs 2:** „In Grenznähe für verfallen erklärte Sachen, die raschem Verderben unterliegen, sind von Organen der Zollstellen auf kurzem Weg bestmöglich zu verwerten.“

## Rechtsprechung

Abfragen am 24. Dezember 2026 nach Norm (VwGH/Justiz/VfGH): § 171 (0/0/0), § 172 (36/0/2), § 173 (7/0/4), § 174 (0/0/0). Die Zahlen zählen Rechtssätze und Entscheidungstexte zusammen; gelesen sind die Rechtssätze. Das Bundesfinanzgericht ist nicht durchsucht.

* **VwGH 2003/13/0084** (X01, X02): Raten und Stundung nach § 212 BAO gibt es auch für Geldstrafen, aber nur, wenn die Härte »über die mit jeder Bestrafung zwangsläufig verbundene und gewollte Härte hinausgeht«. Maßgebend ist »allein die sachgerechte Verwirklichung des Strafzweckes«: weder eine »bequeme« Ratenzahlung noch der »Ruin der wirtschaftlichen Existenz«.
* **VwGH 2001/16/0371** (X02): Raten, mit denen die Strafe nie bezahlt wäre, bedeuten »die Uneinbringlichkeit der Geldstrafe«. **VwGH 2009/16/0093** (X04, X06): Zahlungserleichterungen nur auf Antrag; rund sechs Jahre Laufzeit waren nicht zu lang.
* **VwGH 2012/16/0083** (X01): Für Geldstrafen und Kosten gilt auch der Säumniszuschlag nach § 217 BAO. **VwGH 84/16/0113** (X04): ebenso Stundungszinsen.
* **VwGH 93/16/0171** (X01): Für die Sicherung einer Geldstrafe genügen »Entscheidungen im Verdachtsbereich«.
* **VwGH 92/16/0016** (X01): § 172 Abs 1 nennt den Werterlag nicht; er ist »wie eine verfallsbedrohte Ware zu behandeln«.
* **VwGH 2002/13/0044** (X01): Stirbt der Bestrafte, wird auch seine Beschwerde beim Gerichtshof gegenstandslos, wenn die Geldstrafe »noch nicht bezahlt ist«. **VfGH B 714/97:** ebenso, weil »kein Rechtsträger vorhanden« ist, der seine Rechte fortsetzt; auf die Zahlung stellt der VfGH nicht ab. **VfGH B 420/78:** »keine Bedenken gegen §§165 Abs3 und 173«.
* **VwGH 2002/15/0014** (X02): Geldstrafen sind von der Restschuldbefreiung nach einem Konkurs ausgenommen (ergangen zu § 58 Z 2 der Konkursordnung in der Fassung der KO-Novelle 1993).

**Materialien** (Auslegungshilfe): ErläutRV 1534 BlgNR XXVII. GP, Zu Z 26 und 29: Für die Einbringung von Geldstrafen, Wertersätzen, Zwangs- und Ordnungsstrafen und für die Haftung ‚kann‘ die Amtshilfe der Abgabenbehörden in Anspruch genommen werden.

## Befunde

* **Ein Gläubiger mit schlechterem Rang bekommt erst etwas, wenn alle vor ihm voll befriedigt sind** (`schlechterer_rang_wartet`), und insgesamt wird nie mehr verteilt als der Erlös (`verteilung_hoechstens_erloes`).
* **Bei Pfandrechten zahlt der Bestrafte als Wertersatz nur, was die Gläubiger wirklich bekommen haben** (`wertersatz_ist_auszahlung`), nicht den Wert der Sache.
* **Die Strafe stirbt mit dem Bestraften** (`finanz_tod_beispiele`), die hinterzogene Abgabe nicht: § 173 nennt nur Geldstrafen, Wertersätze und Kosten.

## Auslegung

* **Wertersatz, wenn keine der verfallenen Sachen zustande kommt:** Lesart 1: Er wird mit dem Tag fällig, an dem das feststeht, denn Abs 3 Satz 1 verweist anders als Satz 2 nicht auf Abs 1. Lesart 2: Auch dann frühestens einen Monat nach der Rechtskraft (Abs 1 gilt für alle Wertersätze). Steht es erst nach diesem Monat fest, führen beide zum selben Tag; vorher ist das Ergebnis `spaetestens`.
* **Einleitung und Sicherstellungsauftrag am selben Tag:** Es kommt auf die Reihenfolge an: `offen`.
* **Tod am Tag des Eintritts der Rechtskraft:** `offen`; es kommt auf die Uhrzeit an.
* **Zwangs- und Ordnungsstrafen nach dem Tod:** § 173 nennt sie nicht. Lesart 1: Sie sind höchstpersönlich wie die Geldstrafe. Lesart 2: Es gilt die Rechtsnachfolge des § 19 BAO. `offen`.
* **Cent-Beträge** werden bei der verhältnismäßigen Befriedigung abgerundet; das Gesetz sagt dazu nichts.

## Zeitlicher Bereich

* § 171 Abs 1 bis 5 gelten inhaltlich unverändert seit 1. Jänner 1986 (`NOR12043201`; bis Ende 2013 mit dem Wort „erster Instanz“). Die Amtshilfe der Abgabenbehörden steht seit 15. Dezember 2012 im Gesetz (`NOR40143696`), § 174 nennt seit 2021 „Zollstellen“ statt der Zollgrenzdienststellen.

## Nicht modelliert

* Die zwangsweise Abnahme verfallener Sachen und die Hilfe der Polizei (§ 171 Abs 2), die Amtshilfe der Abgabenbehörden (§ 172 Abs 1), der Ablauf der Verwertung nach der Abgabenexekutionsordnung.
* Zahlungserleichterungen, Säumniszuschläge, Stundungszinsen und die übrigen Voraussetzungen des Sicherstellungsauftrags: Sie stehen in der BAO (`BAO.Zahlungsfolgen`) und gelten sinngemäß.
* Wann die Einbringung verjährt: `Vollstreckungsverjaehrung`. Wann Verfall und Wertersatz verhängt werden: `Verfall`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 171, 172 Abs 2, 173, 174 FinStrG (Fälligkeit von Geldstrafe und Wertersatz, Rang der Pfandgläubiger, Tod des Bestraften, Verwertung), VwGH 2003/13/0084, 2002/13/0044 | `verteilung_hoechstens_erloes`, `schlechterer_rang_wartet`, `finstrg_faelligkeit_beispiele`, `finanz_tod_beispiele`

namespace AustrianLawLean.FinStrG.Geldstrafenvollzug

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung

/-! ## Fälligkeit (§ 171) -/

/-- § 171 Abs 1: Fälligkeitstag einer Geldstrafe oder eines Wertersatzes. -/
def faelligAm (k : AVG.Fristen.Kalender) (rechtskraft : Datum) : Datum := Datum.ofTag (BAO.Fristen.fristEnde k (.monate 1) rechtskraft)

/-- Was aus den verfallenen Gegenständen geworden ist, wenn die Vollziehbarkeit des Verfalls noch ungewiss war (Abs 3). -/
inductive Einbringung where
  /-- Es steht noch nicht fest, ob sie in den Gewahrsam der Behörde kommen. -/
  | ungewiss
  /-- Alle sind im Gewahrsam der Behörde. -/
  | alle
  /-- Nur ein Teil. `bescheid`: Rechtskraft des Bescheids über den Betrag, wenn es ihn schon gibt. -/
  | teil (bescheid : Option Datum)
  /-- Keiner; das steht seit diesem Tag fest. -/
  | keiner (feststehtSeit : Datum)
  deriving DecidableEq, Repr

/-- Warum auf Wertersatz erkannt wurde. -/
inductive Wertersatzgrund where
  /-- Der Wertersatz tritt an die Stelle des Verfalls (§ 19 Abs 1). -/
  | stattVerfall
  /-- Neben dem Verfall, weil dessen Vollziehbarkeit ungewiss war (§ 19 Abs 2 erster Fall). -/
  | ungewisserVollzug (e : Einbringung)
  /-- Neben dem Verfall, weil Rechte Dritter anerkannt wurden (§ 19 Abs 2 zweiter Fall). `bescheid`: Rechtskraft des Bescheids, der den Betrag einfordert. -/
  | rechteDritter (bescheid : Option Datum)
  deriving DecidableEq, Repr

/-- Fälligkeit des Wertersatzes. -/
inductive Faelligkeit where
  | am (tag : Datum)
  /-- Je nach Lesart schon am ersten oder erst am zweiten Tag. -/
  | spaetestens (frueher spaeter : Datum)
  /-- Noch nicht fällig; es fehlt ein Bescheid oder die Gewissheit über den Verfall. -/
  | nochNicht
  /-- Er wird nicht fällig, weil der Verfall ganz vollzogen ist. -/
  | nie
  deriving DecidableEq, Repr

/-- § 171 Abs 1, 3 und 4: Wann wird der Wertersatz fällig? `rechtskraft`: Rechtskraft der Strafentscheidung. -/
def wertersatzFaellig (k : AVG.Fristen.Kalender) (rechtskraft : Datum) : Wertersatzgrund → Faelligkeit
  | .stattVerfall => .am (faelligAm k rechtskraft)
  | .ungewisserVollzug .ungewiss => .nochNicht
  | .ungewisserVollzug .alle => .nie
  | .ungewisserVollzug (.teil none) => .nochNicht
  | .ungewisserVollzug (.teil (some b)) => .am (faelligAm k b)
  | .ungewisserVollzug (.keiner s) => if Datum.lt s (faelligAm k rechtskraft) then .spaetestens s (faelligAm k rechtskraft) else .am s
  | .rechteDritter none => .nochNicht
  | .rechteDritter (some b) => .am (faelligAm k b)

/-- Beispiele. Ein Monat nach dem 24. November 2026 ist der 24. Dezember; fällig wird die Strafe am Montag, 28. Dezember. -/
theorem finstrg_faelligkeit_beispiele :
    let k := AVG.Fristen.kalender2026
    let r : Datum := ⟨2026, 11, 24⟩
    let w := wertersatzFaellig k r
    faelligAm k ⟨2026, 11, 23⟩ = ⟨2026, 12, 23⟩ ∧ faelligAm k r = ⟨2026, 12, 28⟩ ∧ faelligAm k ⟨2026, 11, 27⟩ = ⟨2026, 12, 28⟩ ∧ faelligAm k ⟨2026, 11, 29⟩ = ⟨2026, 12, 29⟩ ∧
    w .stattVerfall = .am ⟨2026, 12, 28⟩ ∧ w (.ungewisserVollzug .ungewiss) = .nochNicht ∧ w (.ungewisserVollzug .alle) = .nie ∧ w (.ungewisserVollzug (.teil none)) = .nochNicht ∧ w (.ungewisserVollzug (.teil (some ⟨2026, 11, 30⟩))) = .am ⟨2026, 12, 30⟩ ∧
    w (.ungewisserVollzug (.keiner ⟨2026, 12, 21⟩)) = .spaetestens ⟨2026, 12, 21⟩ ⟨2026, 12, 28⟩ ∧ w (.ungewisserVollzug (.keiner ⟨2026, 12, 28⟩)) = .am ⟨2026, 12, 28⟩ ∧ w (.ungewisserVollzug (.keiner ⟨2027, 1, 14⟩)) = .am ⟨2027, 1, 14⟩ ∧
    w (.rechteDritter none) = .nochNicht ∧ w (.rechteDritter (some ⟨2026, 11, 30⟩)) = .am ⟨2026, 12, 30⟩ := by
  decide +kernel

/-! ## Erlös und Rang (§ 171 Abs 4) -/

/-- Forderungen desselben Rangs: voll, wenn der Rest reicht, sonst im Verhältnis ihrer Höhe (Cent, abgerundet). -/
def zahleRang (rest : Nat) (forderungen : List Nat) : List Nat :=
  if forderungen.sum ≤ rest then forderungen else forderungen.map fun f => f * rest / forderungen.sum

/-- § 171 Abs 4 Satz 1 bis 3: Auszahlung an die Gläubiger, geordnet nach Rang (der beste zuerst). -/
def befriedigung : Nat → List (List Nat) → List (List Nat)
  | _, [] => []
  | rest, r :: rs => zahleRang rest r :: befriedigung (rest - r.sum) rs

/-- § 171 Abs 4 Satz 4: Betrag, der vom Bestraften als Wertersatz einzufordern ist. -/
def wertersatzNachVerwertung (erloes : Nat) (raenge : List (List Nat)) : Nat := ((befriedigung erloes raenge).map List.sum).sum

/-- Hilfssatz: Die abgerundeten Anteile ergeben zusammen höchstens den Rest. -/
theorem anteile_mal_summe (rest s : Nat) : ∀ fs : List Nat, (fs.map fun f => f * rest / s).sum * s ≤ fs.sum * rest
  | [] => by simp
  | f :: fs => by
    have ih := anteile_mal_summe rest s fs
    have h := Nat.div_mul_le_self (f * rest) s
    simp only [List.map_cons, List.sum_cons, Nat.add_mul]
    omega

/-- Ein Rang bekommt nie mehr als den Rest und nie mehr als seine Forderungen. -/
theorem rang_hoechstens (rest : Nat) (fs : List Nat) : (zahleRang rest fs).sum ≤ min rest fs.sum := by
  unfold zahleRang
  split
  · omega
  · rename_i h
    have hp : 0 < fs.sum := by omega
    have h1 := anteile_mal_summe rest fs.sum fs
    have h2 : (fs.map fun f => f * rest / fs.sum).sum ≤ rest := by
      apply Nat.le_of_mul_le_mul_right _ hp
      rw [Nat.mul_comm rest]
      exact h1
    omega

/-- **Satz:** An alle Gläubiger zusammen wird nie mehr verteilt als der Erlös. -/
theorem verteilung_hoechstens_erloes : ∀ (raenge : List (List Nat)) (erloes : Nat), wertersatzNachVerwertung erloes raenge ≤ erloes
  | [], _ => by simp [wertersatzNachVerwertung, befriedigung]
  | r :: rs, e => by
    have ih := verteilung_hoechstens_erloes rs (e - r.sum)
    have h := rang_hoechstens e r
    unfold wertersatzNachVerwertung at ih ⊢
    simp only [befriedigung, List.map_cons, List.sum_cons]
    omega

/-- **Satz:** Deckt der Erlös den ersten Rang nicht, bekommen alle folgenden nichts. -/
theorem schlechterer_rang_wartet (erloes : Nat) (r : List Nat) (rs : List (List Nat)) (h : erloes ≤ r.sum) : wertersatzNachVerwertung (erloes - r.sum) rs = 0 := by
  have := verteilung_hoechstens_erloes rs (erloes - r.sum)
  omega

/-- **Befund:** Erlös 10 000 Euro. Der erste Rang (4 000) bekommt alles, der zweite (6 000 und 3 000) zwei Drittel, der dritte nichts; der Bestrafte schuldet 10 000 Euro Wertersatz. Bei höherem Erlös schuldet er nur die Summe der Forderungen. -/
theorem wertersatz_ist_auszahlung :
    befriedigung 1000000 [[400000], [600000, 300000], [100000]] = [[400000], [400000, 200000], [0]] ∧ wertersatzNachVerwertung 1000000 [[400000], [600000, 300000], [100000]] = 1000000 ∧
    befriedigung 2000000 [[400000], [600000, 300000], [100000]] = [[400000], [600000, 300000], [100000]] ∧ wertersatzNachVerwertung 2000000 [[400000], [600000, 300000], [100000]] = 1400000 ∧
    befriedigung 100 [[100, 100, 100]] = [[33, 33, 33]] := by
  decide +kernel

/-! ## Sicherstellungsauftrag vor der Rechtskraft (§ 172 Abs 2) -/

/-- § 172 Abs 2: Ist die Voraussetzung der Einleitung erfüllt? `ja` heißt nur, dass diese Sperre nicht greift; die übrigen Voraussetzungen stehen in § 232 BAO. -/
def nachEinleitung (einleitung : Option Datum) (auftrag : Datum) : Wertung :=
  match einleitung with
  | none => .nein
  | some e => if Datum.lt e auftrag then .ja else if e = auftrag then .offen else .nein

/-- Grenztage. -/
theorem finanz_sicherstellung_beispiele :
    nachEinleitung none ⟨2026, 12, 1⟩ = .nein ∧ nachEinleitung (some ⟨2026, 12, 2⟩) ⟨2026, 12, 1⟩ = .nein ∧ nachEinleitung (some ⟨2026, 12, 1⟩) ⟨2026, 12, 1⟩ = .offen ∧ nachEinleitung (some ⟨2026, 11, 30⟩) ⟨2026, 12, 1⟩ = .ja := by
  decide

/-! ## Tod (§ 173) -/

/-- Schulden aus dem Strafverfahren. -/
inductive Schuld where
  | geldstrafe
  | wertersatz
  | kosten
  | zwangsOderOrdnungsstrafe
  deriving DecidableEq, Repr

/-- Was mit dem Tod geschieht. -/
inductive Todesfolge where
  /-- Das Strafverfahren ist einzustellen. -/
  | einstellung
  /-- Die Schuld geht nicht auf die Erben über. -/
  | nichtAufErben
  | offen
  deriving DecidableEq, Repr

/-- § 173: Folge des Todes für eine noch offene Schuld. `rechtskraft`: Tag, an dem Erkenntnis oder Strafverfügung rechtskräftig wurde, falls das vor dem Tod oder am selben Tag geschah. -/
def todesfolge (tod : Datum) (rechtskraft : Option Datum) (s : Schuld) : Todesfolge :=
  if s = .zwangsOderOrdnungsstrafe then .offen
  else match rechtskraft with
    | none => .einstellung
    | some r => if Datum.lt tod r then .einstellung else if tod = r then .offen else .nichtAufErben

/-- Beispiele zu jeder Schuld und den Grenztagen. -/
theorem finanz_tod_beispiele :
    let t : Datum := ⟨2026, 12, 10⟩
    todesfolge t none .geldstrafe = .einstellung ∧ todesfolge t (some ⟨2026, 12, 11⟩) .geldstrafe = .einstellung ∧ todesfolge t (some t) .geldstrafe = .offen ∧ todesfolge t (some ⟨2026, 12, 9⟩) .geldstrafe = .nichtAufErben ∧
    todesfolge t (some ⟨2026, 12, 9⟩) .wertersatz = .nichtAufErben ∧ todesfolge t (some ⟨2026, 12, 9⟩) .kosten = .nichtAufErben ∧ todesfolge t (some ⟨2026, 12, 9⟩) .zwangsOderOrdnungsstrafe = .offen := by
  decide

/-! ## Verwertung verfallener Gegenstände (§ 174) -/

/-- Was mit einem verfallenen Gegenstand geschehen darf. -/
inductive Verbleib where
  /-- Verwertung wie bei gepfändeten Sachen. -/
  | verwertung
  /-- Verwendung für den Sachaufwand des Bundes. -/
  | verwendungBund
  /-- Rasche Verwertung durch die Zollstelle (Abs 2). -/
  | kurzerWeg
  | vernichtung
  deriving DecidableEq, Repr

/-- Eigenschaften eines verfallenen Gegenstands. -/
structure Verfallsgut where
  /-- Er kann verwertet werden. -/
  verwertbar : Bool
  /-- Er kann für den Sachaufwand des Bundes verwendet werden. -/
  verwendbar : Bool
  /-- Pfand- oder Zurückbehaltungsrechte Dritter sind anerkannt (§ 171 Abs 4). -/
  rechteDritter : Bool
  /-- Er wurde in Grenznähe für verfallen erklärt. -/
  inGrenznaehe : Bool
  /-- Er unterliegt raschem Verderben. -/
  verderblich : Bool
  deriving DecidableEq, Repr

/-- § 174: zulässige Wege. Haben Dritte anerkannte Rechte, darf der Bund die Sache nicht für sich verwenden. -/
def verbleib (g : Verfallsgut) : List Verbleib :=
  let verwenden := g.verwendbar && !g.rechteDritter
  if g.verwertbar && g.inGrenznaehe && g.verderblich then [.kurzerWeg]
  else if !g.verwertbar && !verwenden then [.vernichtung]
  else (if g.verwertbar then [.verwertung] else []) ++ (if verwenden then [.verwendungBund] else [])

/-- Beispiele zu jeder Eigenschaft. -/
theorem verbleib_beispiele :
    let g : Verfallsgut := ⟨true, true, false, false, false⟩
    verbleib g = [.verwertung, .verwendungBund] ∧ verbleib { g with rechteDritter := true } = [.verwertung] ∧ verbleib { g with verwendbar := false } = [.verwertung] ∧ verbleib { g with verwertbar := false } = [.verwendungBund] ∧ verbleib { g with verwertbar := false, verwendbar := false } = [.vernichtung] ∧
    verbleib { g with verwertbar := false, rechteDritter := true } = [.vernichtung] ∧ verbleib { g with inGrenznaehe := true, verderblich := true } = [.kurzerWeg] ∧ verbleib { g with verderblich := true } = [.verwertung, .verwendungBund] ∧ verbleib { g with inGrenznaehe := true } = [.verwertung, .verwendungBund] ∧
    verbleib { g with inGrenznaehe := true, verderblich := true, verwertbar := false, verwendbar := false } = [.vernichtung] := by
  decide

end AustrianLawLean.FinStrG.Geldstrafenvollzug

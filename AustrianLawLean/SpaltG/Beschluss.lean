import AustrianLawLean.GmbHG.Verschmelzung96
import AustrianLawLean.AktG.HauptversammlungVerschmelzung221

/-!
# Spaltung: Beschluss und besondere Zustimmungen (§§ 8 und 10 SpaltG)

Fassung: RIS, Bundesgesetz über die Spaltung von Kapitalgesellschaften (Gesetzesnummer `10003416`), geltende Fassung am 25. Dezember 2026, CC BY 4.0. § 8 (`NOR40109022`), § 10 (`NOR12038579`).

* **Drei Viertel** genügen, wenn alle überall im selben Verhältnis beteiligt bleiben.
* **Neun Zehntel des gesamten Kapitals** braucht es zusätzlich, wenn die Anteile anders verteilt werden.
* **Alle müssen zustimmen,** wenn dabei eine kleine Gruppe mit höchstens zehn Prozent abgespalten wird oder wenn sie überwiegend Geld und Wertpapiere bekommt.
* **Drei Monate** lang können fehlende Zustimmungen nachgereicht werden, mit beglaubigter Unterschrift.
* **Sonderrechte** Einzelner dürfen nicht ohne sie wegfallen, außer die neuen Gesellschaften geben ihnen gleichwertige Rechte.

## Rechtsprechung

Abfrage am 25. Dezember 2026 nach Norm zu §§ 1 bis 19 SpaltG (Justiz, VwGH, VfGH), gelesen als Rechtssätze: keiner zu §§ 8 oder 10.

* **OGH RS0113261** (6 Ob 31/00b) betrifft § 1: Die Mehrheit darf die nicht verhältniswahrende Spaltung statt einer verschmelzenden Umwandlung wählen; das ist keine Umgehung.

**Materialien** (1334 BlgNR XXII. GP, Erläuterungen zu BGBl. I Nr. 75/2006): Die Zustimmung aller soll verhindern, ‚durch Mehrheitsbeschluss die überstimmte Minderheit in eine der Gesellschaften abzudrängen‘. Gehen die zustimmenden Gesellschafter dort zumindest mehrheitlich mit, bleibt es bei neun Zehnteln. Die Z 2 soll Gesellschaften treffen, in denen für die Minderheit vor allem Geld liegt.

## Befunde

* **Neun Zehntel der Anwesenden genügen nicht** (`spaltg_anwesende_genuegen_nicht`): Die neun Zehntel rechnen sich vom gesamten Kapital. Wer nicht kommt, zählt wie ein Nein.
* **Die kleine Gruppe hat ein Veto, aber auch jeder andere** (`spaltg_alle`): Das Gesetz verlangt dann alle Gesellschafter, nicht nur die Betroffenen.

## Auslegung

* **§ 8 Abs 3 Z 1:** Überwiegend heißt hier: mehr als die Hälfte der Anteile an dieser Gesellschaft. Die Grenze von einem Zehntel gilt für die Gruppe zusammen.
* **§ 8 Abs 3 Z 2:** Ob vor allem Geld, Wertpapiere und nicht betrieblich genutztes Vermögen übertragen wird, ist eine Eingabe.
* **20. Mai 2006:** Ein Beschluss an diesem Tag folgt dem neuen Recht, wie bei der Umwandlung (`UmwG.Uebergang`).
* **§ 8 Abs 3 letzter Satz:** Fällt das Ende der drei Monate auf einen freien Tag, gelten beide Regeln für solche Tage; wo sie auseinandergehen, ist das Ergebnis `offen`.
* **§ 10 Abs 2:** Verglichen werden Stimmen. Verlangt eine Satzung eine höhere Mehrheit des vertretenen Kapitals, ist statt der Stimmen das Kapital einzusetzen.

## Zeitlicher Bereich

`kapitalGenuegt` und `nachgereicht` rechnen für Beschlüsse ab 20. Mai 2006, `dreiViertelAG` ab 1. August 2009; davor kein Ergebnis. `dreiViertelGmbH` und § 10 haben kein Datum; ihr Text gilt seit 1. Juli 1996.

## Nicht modelliert

* @nicht-modelliert p8/abs4/satz2: Der Plan gehört in die Niederschrift und in die Zustimmungserklärungen.
* Der frühere § 8 Abs 3, der bis 19. Mai 2006 galt; die Anfechtung des Beschlusses (`SpaltG.Barabfindung`, `SpaltG.Eintragung`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 8 und 10 SpaltG (Mehrheit von drei Vierteln, neun Zehntel des gesamten Kapitals oder Zustimmung aller bei nicht verhältniswahrender Spaltung, Nachreichen der Zustimmung in drei Monaten, Sonderrechte, Vinkulierung) | `spaltg_drei_viertel`, `spaltg_verteilung`, `spaltg_neun_zehntel`, `spaltg_anwesende_genuegen_nicht`, `spaltg_alle`, `spaltg_nachreichen`, `spaltg_sonderrechte`

namespace AustrianLawLean.SpaltG.Beschluss

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (oder ofBool)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender argKalender)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.GmbHG.Verschmelzung96 (Quote99 Form99)

/-! ## Die Mehrheit von drei Vierteln (§ 8 Abs 1 und 2) -/

/-- **§ 8 Abs 1:** Haben in der GmbH drei Viertel der abgegebenen Stimmen zugestimmt? `ausgeschlossen`: nein. Enthaltungen können `offen` machen, wenn es auf sie ankommt. Der Vertrag kann mehr verlangen.
    * @key p8/abs1/satz1
    * @key p8/abs1/satz2 -/
def dreiViertelGmbH (ja nein enthaltungen : Nat) : Ausgang := GmbHG.Verschmelzung96.mehrheit98 ja nein enthaltungen

/-- **§ 8 Abs 1 und 2:** Kommt der Beschluss in der AG zustande? Drei Viertel des vertretenen Kapitals, oder mehr nach der Satzung (`satzungProzent`), und die Mehrheit der Stimmen. Gibt es mehrere Gattungen von Aktien mit Stimmrecht, muss jede so zustimmen (`gattungen`: zustimmendes und vertretenes Kapital).
    * @key p8/abs1/satz1
    * @key p8/abs1/satz2
    * @key p8/abs2 -/
def dreiViertelAG (tag : Datum) (zustimmend vertreten satzungProzent : Nat) (stimmenmehrheit weitereErfordernisse : Wertung) (gattungen : List (Nat × Nat)) : Option Ausgang :=
  AktG.HauptversammlungVerschmelzung221.beschlussMitGattungen221 tag zustimmend vertreten satzungProzent stimmenmehrheit weitereErfordernisse gattungen

/-! ## Wenn die Anteile anders verteilt werden (§ 8 Abs 3) -/

/-- Wie viel Zustimmung vom gesamten Kapital nötig ist. -/
inductive Verteilung where
  /-- Alle bleiben überall gleich beteiligt. -/
  | verhaeltniswahrend
  /-- Neun Zehntel des gesamten Nennkapitals. -/
  | neunZehntel
  /-- Alle Gesellschafter. -/
  | alle
  deriving DecidableEq, Repr

/-- Eine Gruppe von Gesellschaftern, die an einer der Gesellschaften beteiligt wird. -/
structure Gruppe where
  /-- Ihr gemeinsamer Anteil an der übertragenden Gesellschaft. -/
  bisher : Nat
  /-- Nennkapital der übertragenden Gesellschaft. -/
  nennkapital : Nat
  /-- Ihr gemeinsamer Anteil an einer oder mehreren beteiligten Gesellschaften, auf die es ankommt. Bei der Abspaltung kann das auch die übertragende sein. -/
  dort : Nat
  /-- Nennkapital dieser Gesellschaften nach der Spaltung. -/
  nennkapitalDort : Nat
  /-- Diese Gesellschaft bekommt überwiegend Wertpapiere, Geld oder anderes nicht betrieblich genutztes Vermögen. -/
  vorAllemGeld : Bool
  deriving DecidableEq, Repr

/-- **§ 8 Abs 3 Z 1 und 2:** Braucht es wegen dieser Gruppe die Zustimmung aller? Die Gruppe hält höchstens ein Zehntel und bekommt entweder mehr als die Hälfte an einer oder mehreren beteiligten Gesellschaften, oder sie ist dort beteiligt und diese bekommt vor allem Geld.
    * @key p8/abs3/z1
    * @key p8/abs3/z2/satz1 -/
def kleineGruppe (g : Gruppe) : Bool :=
  decide (10 * g.bisher ≤ g.nennkapital) && (decide (g.nennkapitalDort < 2 * g.dort) || (decide (0 < g.dort) && g.vorAllemGeld))

/-- **§ 8 Abs 3 Satz 1 und 2:** Welche Zustimmung ist zusätzlich nötig?
    * @key p8/abs3/satz1
    * @key p8/abs3/satz2 -/
def verteilung (verhaeltniswahrend : Bool) (gruppen : List Gruppe) : Verteilung :=
  if verhaeltniswahrend then .verhaeltniswahrend else if gruppen.any kleineGruppe then .alle else .neunZehntel

/-- **§ 8 Abs 3:** Reicht die Zustimmung, gerechnet vom gesamten Nennkapital? Nachgereichte Zustimmungen zählen mit. Anteile, die die Gesellschaft selbst hält (`eigene`), gehören keinem Gesellschafter: Bei der Zustimmung aller fehlen sie nicht, beim gesamten Nennkapital zählen sie mit. Beschluss vor dem 20. Mai 2006 oder unmögliche Zahlen: kein Ergebnis.
    * @key p8/abs3/satz1
    * @key p8/abs3/satz2 -/
def kapitalGenuegt (beschluss : Datum) (v : Verteilung) (eigene nennkapital zustimmend : Nat) : Option Bool :=
  if Datum.lt beschluss ⟨2006, 5, 20⟩ || decide (nennkapital ≤ eigene) || decide (nennkapital < zustimmend + eigene) then none
  else some (match v with
    | .verhaeltniswahrend => true
    | .neunZehntel => decide (9 * nennkapital ≤ 10 * zustimmend)
    | .alle => decide (nennkapital ≤ zustimmend + eigene))

/-- **§ 8 Abs 3 letzter Satz, Abs 4 Satz 1:** Zählt eine Zustimmung, die nach der Versammlung kommt? Sie muss in drei Monaten bei der Gesellschaft ankommen und eine gerichtlich oder notariell beglaubigte Unterschrift haben. `form`: wie unterschrieben ist. Beschluss vor dem 20. Mai 2006 oder Ankunft vor dem Beschluss: kein Ergebnis.
    * @key p8/abs3/z2/satz2
    * @key p8/abs4/satz1 -/
def nachgereicht (k : Fristkalender) (beschluss angekommen : KalenderTag) (form : Form99) : Option Wertung :=
  if Datum.lt beschluss.1 ⟨2006, 5, 20⟩ || Datum.lt angekommen.1 beschluss.1 then none
  else some (if form = .andere then .nein else (GmbHG.Verschmelzung96.zustimmungsfristEnde99 k beschluss).rechtzeitig angekommen.1.toTag)

/-! ## Besondere Zustimmungen (§ 10) -/

/-- **§ 10 Abs 1:** Ist der Beschluss ohne diese Zustimmung unwirksam? Ja (`ausgeschlossen`), wenn die Spaltung ein Recht aus dem Vertrag beeinträchtigt, etwa auf Geschäftsführung oder auf Bestellung von Organen, und die beteiligten Gesellschaften kein gleichwertiges Recht vorsehen.
    * @key p10/abs1 -/
def ohneSonderberechtigten (beeintraechtigt gleichwertigeRechte : Wertung) (zugestimmt : Bool) : Ausgang :=
  GmbHG.Verschmelzung96.zustimmungRechte99 true beeintraechtigt gleichwertigeRechte zugestimmt

/-- **§ 10 Abs 2:** Verlangt der Vertrag für andere Beschlüsse mehr als drei Viertel (`verlangt`), gilt das auch für die Spaltung. Ist es erreicht? Die Ausnahme gilt, wenn die beteiligten Gesellschaften die Minderheit gleich schützen. `ausgeschlossen`: nicht erreicht. Verlangt der Vertrag nicht mehr als drei Viertel: `nichtGeregelt`.
    * @key p10/abs2 -/
def hoehereMehrheit (verlangt : Quote99) (minderheitGeschuetzt : Wertung) (ja nein enthaltungen : Nat) : Option Ausgang :=
  if verlangt.nenner = 0 ∨ verlangt.nenner < verlangt.zaehler then none
  else some (if verlangt.zaehler * 4 ≤ verlangt.nenner * 3 then .nichtGeregelt
    else match oder (GmbHG.Verschmelzung96.erreicht99 verlangt ja nein enthaltungen) minderheitGeschuetzt with
      | .ja => .nichtGeregelt
      | .nein => .ausgeschlossen
      | .offen => .offen)

/-- **§ 10 Abs 3:** Waren die Anteile frei übertragbar und sind sie es in einer neuen Gesellschaft nicht mehr, müssen alle zustimmen. `ausgeschlossen`: Es fehlt jemand.
    * @key p10/abs3 -/
def neueVinkulierung (freiUebertragbar inDerNeuenBeschraenkt : Bool) (gesellschafter zustimmende : Nat) : Option Ausgang :=
  GmbHG.Verschmelzung96.zustimmungAbs4_99 freiUebertragbar inDerNeuenBeschraenkt gesellschafter zustimmende

/-- **§ 10 Abs 4:** Gilt eine Zustimmung nach den vorhergehenden Vorschriften, die außerhalb der Versammlung erteilt wird? Beglaubigte Unterschrift, Ankunft spätestens in drei Monaten; der Plan muss beiliegen, sonst ist es höchstens `offen`.
    * @key p10/abs4/satz1
    * @key p10/abs4/satz2 -/
def ausserhalbErteilt (k : Fristkalender) (form : Form99) (planBeigelegt : Bool) (beschluss angekommen : KalenderTag) : Ausgang :=
  GmbHG.Verschmelzung96.zustimmungAusserhalb99 k form planBeigelegt beschluss angekommen

/-! ## Beispiele und Sätze -/

/-- **§ 8 Abs 1 und 2:** 75 von 100 Stimmen genügen, 74 nicht. In der AG scheitert der Beschluss, wenn eine Gattung nicht mit drei Vierteln zustimmt. -/
theorem spaltg_drei_viertel :
    dreiViertelGmbH 75 25 0 = .nichtGeregelt ∧ dreiViertelGmbH 74 26 0 = .ausgeschlossen ∧
    dreiViertelAG ⟨2026, 3, 2⟩ 75 100 75 .ja .ja [] = some .besteht ∧ dreiViertelAG ⟨2026, 3, 2⟩ 74 100 75 .ja .ja [] = some .ausgeschlossen ∧
    dreiViertelAG ⟨2026, 3, 2⟩ 80 100 75 .ja .ja [(65, 80), (15, 20)] = some .besteht ∧ dreiViertelAG ⟨2026, 3, 2⟩ 80 100 75 .ja .ja [(66, 80), (14, 20)] = some .ausgeschlossen ∧
    dreiViertelAG ⟨2009, 7, 31⟩ 75 100 75 .ja .ja [] = none := by
  decide +kernel

/-- **§ 8 Abs 3:** Ein Gesellschafter mit zehn Prozent soll die abgespaltene Gesellschaft allein bekommen: Alle müssen zustimmen. Bei elf Prozent genügen neun Zehntel. Bekommt er dort nur die Hälfte, kommt es darauf an, ob vor allem Geld übertragen wird. -/
theorem spaltg_verteilung :
    verteilung false [⟨10, 100, 100, 100, false⟩] = .alle ∧ verteilung false [⟨11, 100, 100, 100, true⟩] = .neunZehntel ∧ verteilung false [⟨10, 100, 50, 100, false⟩] = .neunZehntel ∧
    verteilung false [⟨10, 100, 51, 100, false⟩] = .alle ∧ verteilung false [⟨10, 100, 50, 100, true⟩] = .alle ∧ verteilung false [⟨10, 100, 0, 100, true⟩] = .neunZehntel ∧ verteilung false [⟨10, 100, 1, 100, true⟩] = .alle ∧
    verteilung true [⟨10, 100, 10, 100, true⟩] = .verhaeltniswahrend ∧ verteilung false [] = .neunZehntel := by
  decide

/-- **§ 8 Abs 3:** Bei 100 Anteilen genügen 90, wenn die Verteilung anders ist als bisher, und 99 genügen nicht, wenn alle nötig sind. -/
theorem spaltg_neun_zehntel :
    kapitalGenuegt ⟨2026, 3, 2⟩ .neunZehntel 0 100 90 = some true ∧ kapitalGenuegt ⟨2026, 3, 2⟩ .neunZehntel 0 100 89 = some false ∧ kapitalGenuegt ⟨2026, 3, 2⟩ .alle 0 100 99 = some false ∧ kapitalGenuegt ⟨2026, 3, 2⟩ .alle 0 100 100 = some true ∧
    kapitalGenuegt ⟨2026, 3, 2⟩ .verhaeltniswahrend 0 100 1 = some true ∧ kapitalGenuegt ⟨2006, 5, 20⟩ .neunZehntel 0 100 90 = some true ∧ kapitalGenuegt ⟨2006, 5, 19⟩ .neunZehntel 0 100 90 = none ∧
    kapitalGenuegt ⟨2026, 3, 2⟩ .alle 0 0 0 = none ∧ kapitalGenuegt ⟨2026, 3, 2⟩ .alle 0 100 101 = none ∧
    kapitalGenuegt ⟨2026, 3, 2⟩ .alle 10 100 90 = some true ∧ kapitalGenuegt ⟨2026, 3, 2⟩ .alle 10 100 89 = some false ∧ kapitalGenuegt ⟨2026, 3, 2⟩ .neunZehntel 10 100 89 = some false ∧ kapitalGenuegt ⟨2026, 3, 2⟩ .alle 10 100 91 = none ∧ kapitalGenuegt ⟨2026, 3, 2⟩ .alle 100 100 0 = none := by
  decide

/-- **§ 8 Abs 3 Satz 1:** Vertreten sind 80 von 100 Anteilen und alle stimmen zu. Drei Viertel der Stimmen sind erreicht, die neun Zehntel des gesamten Kapitals nicht. -/
theorem spaltg_anwesende_genuegen_nicht : dreiViertelGmbH 80 0 0 = .nichtGeregelt ∧ kapitalGenuegt ⟨2026, 3, 2⟩ .neunZehntel 0 100 80 = some false := by
  decide +kernel

/-- **§ 8 Abs 3 Satz 2:** Sind alle nötig, scheitert der Beschluss an jedem fehlenden Anteil eines Gesellschafters, egal wem er gehört. `e`: Anteile der Gesellschaft selbst. -/
theorem spaltg_alle (n e z : Nat) (hz : z + e < n) : kapitalGenuegt ⟨2026, 3, 2⟩ .alle e n z = some false := by
  have h1 : ¬ n ≤ e := by omega
  have h2 : ¬ n < z + e := by omega
  have h3 : ¬ n ≤ z + e := by omega
  have h4 : Datum.lt ⟨2026, 3, 2⟩ ⟨2006, 5, 20⟩ = false := by decide
  simp [kapitalGenuegt, h1, h2, h3, h4]

/-- **§ 8 Abs 3 und 4:** Beschluss am 2. März 2026: Wer nicht dabei war, kann bis Dienstag, 2. Juni 2026, mit beglaubigter Unterschrift zustimmen. -/
theorem spaltg_nachreichen :
    nachgereicht (argKalender .offen) (kt 2026 3 2) (kt 2026 6 2) .notariellBeglaubigt = some .ja ∧ nachgereicht (argKalender .offen) (kt 2026 3 2) (kt 2026 6 3) .notariellBeglaubigt = some .nein ∧
    nachgereicht (argKalender .offen) (kt 2026 3 2) (kt 2026 6 2) .andere = some .nein ∧ nachgereicht (argKalender .offen) (kt 2026 3 2) (kt 2026 3 1) .notariellBeglaubigt = none ∧ nachgereicht (argKalender .offen) (kt 2026 3 2) (kt 2026 3 2) .notariellBeglaubigt = some .ja ∧
    nachgereicht (argKalender .offen) (kt 2006 5 20) (kt 2006 6 1) .gerichtlichBeglaubigt = some .ja ∧ nachgereicht (argKalender .offen) (kt 2006 5 19) (kt 2006 6 1) .gerichtlichBeglaubigt = none := by
  decide +kernel

/-- **§ 10:** Wer laut Vertrag ein Recht auf die Geschäftsführung hat, muss zustimmen, wenn ihm die neue Gesellschaft das nicht gibt. Verlangt der Vertrag für andere Beschlüsse vier Fünftel, gilt das auch hier. Und waren die Anteile bisher frei verkäuflich, müssen alle zustimmen, wenn das in der neuen Gesellschaft nicht mehr so ist. -/
theorem spaltg_sonderrechte :
    ohneSonderberechtigten .ja .nein false = .ausgeschlossen ∧ ohneSonderberechtigten .ja .ja false = .nichtGeregelt ∧ ohneSonderberechtigten .ja .nein true = .nichtGeregelt ∧ ohneSonderberechtigten .ja .offen false = .offen ∧
    hoehereMehrheit ⟨4, 5⟩ .nein 80 20 0 = some .nichtGeregelt ∧ hoehereMehrheit ⟨4, 5⟩ .nein 79 21 0 = some .ausgeschlossen ∧ hoehereMehrheit ⟨4, 5⟩ .ja 79 21 0 = some .nichtGeregelt ∧ hoehereMehrheit ⟨4, 5⟩ .offen 79 21 0 = some .offen ∧
    hoehereMehrheit ⟨3, 4⟩ .nein 10 90 0 = some .nichtGeregelt ∧ hoehereMehrheit ⟨1, 0⟩ .nein 1 0 0 = none ∧ hoehereMehrheit ⟨6, 5⟩ .nein 1 0 0 = none ∧ hoehereMehrheit ⟨1, 1⟩ .nein 99 1 0 = some .ausgeschlossen ∧
    neueVinkulierung true true 3 2 = some .ausgeschlossen ∧ neueVinkulierung true true 3 3 = some .nichtGeregelt ∧ neueVinkulierung false true 3 2 = some .nichtGeregelt ∧ neueVinkulierung true false 3 2 = some .nichtGeregelt ∧
    ausserhalbErteilt (argKalender .offen) .notariellBeglaubigt true (kt 2026 3 2) (kt 2026 6 2) = .besteht ∧ ausserhalbErteilt (argKalender .offen) .notariellBeglaubigt true (kt 2026 3 2) (kt 2026 6 3) = .ausgeschlossen ∧
    ausserhalbErteilt (argKalender .offen) .notariellBeglaubigt false (kt 2026 3 2) (kt 2026 6 2) = .offen ∧ ausserhalbErteilt (argKalender .offen) .andere true (kt 2026 3 2) (kt 2026 6 2) = .ausgeschlossen := by
  decide +kernel

end AustrianLawLean.SpaltG.Beschluss

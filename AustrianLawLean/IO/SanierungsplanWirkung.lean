import AustrianLawLean.IO.AufhebungWirkungen
import AustrianLawLean.IO.ForderungenMitverpflichtete
import AustrianLawLean.IO.SanierungsplanInhalt
import AustrianLawLean.ZPO.FristenFestsetzung
import AustrianLawLean.ZPO.Revisionszulaessigkeit502

/-!
# Was der bestätigte Sanierungsplan bewirkt und wie gegen Bürgen Exekution geführt wird (§§ 156, 156c IO)

Fassung: RIS, Insolvenzordnung (Gesetzesnummer `10001736`), geltende Fassung am 24. Dezember 2026, CC BY 4.0. § 156 (`NOR40117982`), § 156c (`NOR40118034`).

Benachbarte Bestimmungen, hier nur als Eingabe oder Rechengröße: ausgeschlossene Ansprüche (§ 58, `NOR40236923`), Teilnahme von Gläubiger und Bürgen (§§ 17, 18) in `IO.ForderungenMitverpflichtete`, Bindung und Exekution aus dem Anmeldungsverzeichnis (§§ 60, 61) in `IO.AufhebungWirkungen`, Verzug (§ 156a) in `IO.SanierungsplanVerzug`, Aufrechnung im Verfahren (§§ 19, 20) in `IO.Aufrechnung`, Kürzung nach dem Zahlungsplan (§ 197) in `IO.Schuldenregulierung`.

* **§ 156 Abs 1:** Der Schuldner wird „von der Verbindlichkeit befreit, seinen Gläubigern den Ausfall, den sie erleiden, nachträglich zu ersetzen“. Das gilt auch gegenüber Gläubigern, die nicht teilgenommen oder dagegen gestimmt haben.
* **§ 156 Abs 2:** Ebenso „gegenüber den Bürgen und anderen Rückgriffsberechtigten“.
* **§ 156 Abs 3:** Andere Bestimmungen im Plan gelten nur, soweit sie der gleichen Behandlung nicht widersprechen.
* **§ 156 Abs 4:** Wer „nur aus Verschulden des Schuldners im Sanierungsplan unberücksichtigt geblieben“ ist, kann den vollen Betrag verlangen.
* **§ 156 Abs 5:** Zinsen seit der Eröffnung und Kosten der Teilnahme entfallen; Geldstrafen und Schenkungen werden „nicht berührt“.
* **§ 156c:** Gegen Personen, die sich „als Mitschuldner oder als Bürgen und Zahler“ zum Plan verpflichtet haben, ist Exekution aus dem Anmeldungsverzeichnis möglich, wenn sie sich schriftlich gegenüber dem Gericht verpflichtet haben, „bei Vermeidung unmittelbarer Zwangsvollstreckung zu erfüllen“.

## Rechtsprechung

Abfrage am 24. Dezember 2026 nach Norm (Justiz), IO/KO: § 156 12/63, § 156c 0/0; VwGH zur IO: § 156 21, § 156c 0; VfGH je 0. Je Norm sind höchstens die 20 jüngsten Rechtssätze gelesen; dazu Suche in den Entscheidungstexten. Der heutige § 156c stand in der Konkursordnung (KO, bis 30. Juni 2010) als § 156a; Rechtssätze zu KO und Ausgleichsordnung (AO) sind so gekennzeichnet. Im Volltext gelesen: 6 Ob 179/14p, 3 Ob 70/17s, 3 Ob 189/14m, 17 Ob 5/21s, 10 Ob 11/18t, OLG Innsbruck 1 R 12/26p, 15 Ra 18/26y.

* **OGH 6 Ob 179/14p** (verstärkter Senat, 2015): Wer im Verfahren nicht aufrechnet, »kann er nach rechtskräftiger Bestätigung des Sanierungsplans und Aufhebung des Insolvenzverfahrens regelmäßig nur mehr mit der Sanierungsplanquote seiner Forderung aufrechnen«.
* **OGH 17 Ob 5/21s** (2021, zum Zahlungsplan), **RS0052293, RS0027281** (zu AO und KO): Für den vollen Betrag darf den Gläubiger gar kein Verschulden treffen, auch »ein leichtes Mitverschulden« schadet. Wer die Bekanntmachung der Eröffnung nicht beachtet, handelt in der Regel fahrlässig.
* **OLG Innsbruck 1 R 12/26p** (2026, zur Restschuldbefreiung und zu § 156 Abs 4): Der Gläubiger muss beweisen, dass nur der Schuldner schuld war.
* **OGH RS0052128** (zur AO): Der erlassene Teil bleibt als natürliche Schuld bestehen, »die von den Gläubigern zwar nicht eingeklagt und verrechnet, aber vom Schuldner bezahlt und auch verbürgt werden kann«.
* **VwGH Ra 2022/08/0166** (2024, zum Zahlungsplan) und **Ra 2020/15/0015** (2022; von beiden nur die Rechtssätze gelesen): ebenso zur natürlichen Schuld und zur Aufrechnung nur mit der Quote.
* **OGH RS0001231** (zu KO und AO): Im Prozess wird der Plan nur beachtet, wenn der Schuldner ihn einwendet.
* **OGH 3 Ob 70/17s, RS0131661** (2017, zum Zahlungsplan): Aus einer Forderung, die für das Verfahren in Geld geschätzt wurde, wird nicht wieder die alte, auch wenn sie wieder auflebt.
* **OGH RS0123575** (zur KO, 2008) und **OLG Innsbruck 15 Ra 18/26y** (2026): Ab der Fälligkeit der Quote laufen Zinsen; ein gerichtlicher Erlag hält sie nicht auf.
* **OGH RS0065365** (zur KO): Aus dem Verzeichnis gibt es gegen den Bürgen des Plans Exekution »nur zur Hereinbringung der Zwangsausgleichsquote«, nicht für den wieder aufgelebten Teil. **RS0000144** (zur KO): ohne die schriftliche Erklärung gar nicht. **RS0000149** (zur KO): Der Bestätigungsbeschluss ist kein Titel.

**Materialien** (Auslegungshilfe): ErläutRV 612 BlgNR XXIV. GP: Der Verzug ist seit 2010 eigens in § 156a geregelt.

## Befunde

* **Auch wer nicht mitgemacht hat, bekommt nur die Quote** (`io_plan_nachlass`).
* **Der volle Betrag ist die große Ausnahme** (`io_plan_vergessen`): Wer die Insolvenzdatei nicht angesehen hat, ist meist mitschuld.
* **Aufrechnen muss man rechtzeitig** (`io_plan_aufrechnung`).

## Auslegung

* **Rückgriff des Bürgen** (§ 156 Abs 2 mit §§ 17, 18): Solange der Gläubiger nicht voll befriedigt ist, steht ihm die Quote der ganzen Forderung zu, die bei der Eröffnung offen war. Der Bürge bekommt daneben nur die Quote für das, was er davor gezahlt hat, und einen Überschuss. Der Schuldner zahlt so für dieselbe Schuld nie mehr als die Quote (`io_plan_nie_mehr_als_die_quote`).
* **„regelmäßig“** (6 Ob 179/14p): Der OGH ließ offen, was gilt, wenn jemand schon vor der Bestätigung außerhalb eines Prozesses bedingt aufgerechnet hat. Die Funktion setzt voraus, dass die Aufrechnung an sich zulässig war.
* **Beweis des Verzugs** (§ 156c Abs 2): Er ist für die Bewilligung nicht nötig; der Verpflichtete kann sich später mit Klage wehren.

## Zeitlicher Bereich

* §§ 156 und 156c gelten so, wenn der Antrag auf einen Sanierungsplan nach dem 30. Juni 2010 eingelangt ist (§ 273 Abs 5, `NOR40118062`; `IO.SanierungsplanAntrag.neuesRecht`). Davor regelte § 156 KO (`NOR12037261`) auch den Verzug und § 156a KO (`NOR12023400`) die Exekution. Die Funktionen kennen diesen Stichtag nicht.

## Nicht modelliert

* Gesellschafter und Erben (§§ 164, 164a), Einwendungen in der Exekution, Schätzung nach §§ 14, 15.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 156, 156c IO (Nachlass, Rückgriff, vergessene Forderung, Aufrechnung, Exekution gegen Bürgen), OGH 6 Ob 179/14p, 17 Ob 5/21s | `io_plan_nachlass`, `io_plan_rueckgriff`, `io_plan_nie_mehr_als_die_quote`, `io_plan_klauseln`, `io_plan_vergessen`, `io_plan_aufrechnung`, `io_plan_rest`, `io_plan_exekution_buerge`, `io_plan_exekution_betrag`, `io_plan_exekution_verzug`

namespace AustrianLawLean.IO.SanierungsplanWirkung

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.IO.AufhebungWirkungen (bindung zweiteExekution)
open AustrianLawLean.IO.ForderungenMitverpflichtete (auszahlungCent ersatzCent teilnahmeCent ueberschussCent)
open AustrianLawLean.IO.SanierungsplanInhalt (quoteCent)
open AustrianLawLean.ZPO.FristenFestsetzung (befugnis)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn)

/-! ## Der Nachlass (§ 156) -/

/-- Worauf jemand Anspruch hat. -/
inductive Anspruch where
  /-- Insolvenzforderung, gleich ob angemeldet und wie abgestimmt wurde. -/
  | insolvenzforderung
  /-- Masseforderung (§ 150 Abs 1). -/
  | masseforderung
  /-- Zinsen seit der Eröffnung oder Kosten der Teilnahme (§ 58 Z 1). -/
  | zinsenOderKosten
  /-- Geldstrafe, Schenkung oder, bei einer Verlassenschaft, Vermächtnis (§ 58 Z 2 und 3). -/
  | strafeOderSchenkung
  deriving DecidableEq, Repr

/-- § 156 Abs 1 und 5: Was der Schuldner darauf nach dem bestätigten Plan insgesamt zahlen muss, in Cent.
    * @key p156/abs1
    * @key p156/abs5/satz1
    * @key p156/abs5/satz2 -/
def schuldetCent (betrag promille : Nat) : Anspruch → Nat
  | .insolvenzforderung => quoteCent betrag promille
  | .masseforderung | .strafeOderSchenkung => betrag
  | .zinsenOderKosten => 0

/-- 10.000 Euro bei 20 Prozent. -/
theorem io_plan_nachlass :
    let s := schuldetCent 1000000 200
    s .insolvenzforderung = 200000 ∧ s .masseforderung = 1000000 ∧ s .zinsenOderKosten = 0 ∧ s .strafeOderSchenkung = 1000000 := by
  decide

/-- § 156 Abs 1 mit § 18 Abs 1: Was der Gläubiger auf Grund des Plans vom Schuldner bekommt, wenn auch ein Bürge zahlt, in Cent. `vorher`, `nachher`: was der Bürge vor und nach der Eröffnung an ihn gezahlt hat. -/
def anGlaeubigerCent (forderung promille vorher nachher : Nat) : Nat := auszahlungCent forderung vorher nachher (promille * 10)

/-- § 156 Abs 2 mit §§ 17 und 18: Was der Bürge auf Grund des Plans vom Schuldner bekommt, in Cent. `forderung`: die ganze Forderung vor jeder Zahlung des Bürgen. Vorausgesetzt ist, dass ihm voller Rückgriff zusteht. Ist der Gläubiger noch nicht voll befriedigt, bekommt der Bürge die Quote nur für das vor der Eröffnung Gezahlte (RS0118698), dazu einen Überschuss nach § 18 Abs 2.
    * @key p156/abs2 -/
def rueckgriffCent (forderung promille vorher nachher : Nat) : Nat :=
  quoteCent (ersatzCent vorher nachher forderung (teilnahmeCent forderung vorher nachher ≠ 0)) promille + ueberschussCent forderung vorher nachher (promille * 10)

/-- Kredit 50.000 Euro, Quote 20 Prozent, also 10.000 Euro. Die Mutter zahlt nach der Eröffnung alles: Sie bekommt vom Sohn 10.000 Euro. Zahlt sie nur 3.000 oder 40.000, steht die ganze Quote noch der Bank zu. Zahlt sie 46.000, braucht die Bank nur noch 4.000, und 6.000 gehen an die Mutter. Hat sie 20.000 vor der Eröffnung gezahlt, bekommt sie dafür 4.000 und die Bank 6.000. -/
theorem io_plan_rueckgriff :
    let r := rueckgriffCent 5000000 200
    let g := anGlaeubigerCent 5000000 200
    r 0 5000000 = 1000000 ∧ g 0 5000000 = 0 ∧ r 0 300000 = 0 ∧ g 0 300000 = 1000000 ∧ r 0 4000000 = 0 ∧ g 0 4000000 = 1000000 ∧ r 0 4600000 = 600000 ∧ g 0 4600000 = 400000 ∧
    r 2000000 0 = 400000 ∧ g 2000000 0 = 600000 ∧ r 2000000 2700000 = 700000 ∧ g 2000000 2700000 = 300000 ∧ r 2000000 3000000 = 1000000 := by
  decide

/-- Gläubiger und Bürge bekommen vom Schuldner zusammen nie mehr als die Quote der Forderung. -/
theorem io_plan_nie_mehr_als_die_quote (f p v n : Nat) (h : v + n ≤ f) : anGlaeubigerCent f p v n + rueckgriffCent f p v n ≤ quoteCent f p := by
  have e : ∀ x : Nat, x * (p * 10) / 10000 = x * p / 1000 := fun x => by
    rw [← Nat.mul_assoc]; exact Nat.mul_div_mul_right (x * p) 1000 (by decide : 0 < 10)
  have hs : v * p + (f - v) * p = f * p := by rw [← Nat.add_mul]; congr 1; omega
  unfold anGlaeubigerCent rueckgriffCent auszahlungCent ueberschussCent quoteCent ersatzCent
  rw [e]
  by_cases ht : teilnahmeCent f v n = 0
  · have hm : min (v + n) f * p ≤ f * p := Nat.mul_le_mul_right _ (Nat.min_le_right _ _)
    simp only [ht, ne_eq, not_true_eq_false, decide_false, Nat.zero_mul]
    simp only [Bool.false_eq_true, ite_false]
    omega
  · have hv : teilnahmeCent f v n = f - v := by unfold teilnahmeCent at ht ⊢; simp only at ht ⊢; split <;> simp_all
    have hm : min v f * p = v * p := by rw [Nat.min_eq_left (by omega)]
    simp only [ne_eq, ht, not_false_eq_true, decide_true, ite_true]
    rw [hv, hm]
    omega

/-- § 156 Abs 3: Gilt eine Klausel im Plan, die von Abs 1 oder 2 abweicht? `gleichbehandlungVerletzt`: Sie widerspricht § 150.
    * @key p156/abs3 -/
def klauselGilt (gleichbehandlungVerletzt : Wertung) : Ausgang := befugnis gleichbehandlungVerletzt.nicht

/-- Mehr für alle darf der Plan versprechen, mehr für einen nicht. -/
theorem io_plan_klauseln : klauselGilt .nein = .besteht ∧ klauselGilt .ja = .ausgeschlossen ∧ klauselGilt .offen = .offen := by
  decide

/-- § 156 Abs 4 mit 17 Ob 5/21s: Kann der Gläubiger den vollen Betrag verlangen, weil seine Forderung im Plan fehlt? `schuldner`: Der Schuldner hat es verschuldet. `glaeubiger`: Den Gläubiger trifft ein Mitverschulden, und sei es leicht; etwa weil er die Insolvenzdatei nicht beachtet hat. `aufgehoben`: Das Verfahren ist aufgehoben.
    * @key p156/abs4 -/
def vollerBetrag (schuldner glaeubiger : Wertung) (aufgehoben : Bool) : Ausgang := folgeWenn ((Wertung.ofBool aufgehoben).und (schuldner.und glaeubiger.nicht))

/-- Beide schuld heißt: nur die Quote. -/
theorem io_plan_vergessen : vollerBetrag .ja .nein true = .besteht ∧ vollerBetrag .ja .ja true = .nichtGeregelt ∧ vollerBetrag .nein .nein true = .nichtGeregelt ∧ vollerBetrag .ja .offen true = .offen ∧ vollerBetrag .ja .nein false = .nichtGeregelt := by
  decide

/-- 6 Ob 179/14p: Bis zu welchem Betrag kann der Gläubiger aufrechnen, in Cent? `imVerfahren`: Er hat es noch während des Insolvenzverfahrens erklärt. `gegenforderung`: was er selbst schuldet. -/
def aufrechenbarCent (forderung promille gegenforderung : Nat) (imVerfahren : Bool) : Nat := min gegenforderung (if imVerfahren then forderung else quoteCent forderung promille)

/-- Forderung 10.000 Euro, eigene Schuld 8.000 Euro: Im Verfahren ist die Schuld weg, nach dem Plan mit 20 Prozent sind es nur 2.000 Euro. -/
theorem io_plan_aufrechnung : aufrechenbarCent 1000000 200 800000 true = 800000 ∧ aufrechenbarCent 1000000 200 800000 false = 200000 ∧ aufrechenbarCent 1000000 200 100000 false = 100000 ∧ aufrechenbarCent 500000 200 800000 true = 500000 := by
  decide

/-- Was mit dem erlassenen Teil der Schuld noch geschehen soll. -/
inductive Rest where
  /-- Der Gläubiger klagt ihn ein. -/
  | einklagen
  /-- Der Gläubiger rechnet damit auf. -/
  | aufrechnen
  /-- Der Schuldner zahlt ihn freiwillig. -/
  | freiwilligZahlen
  /-- Jemand verbürgt sich dafür. -/
  | verbuergen
  deriving DecidableEq, Repr

/-- RS0052128 (zur AO) mit RS0001231: Geht das? `eingewendet`: Der Schuldner beruft sich im Prozess auf den Plan. -/
def mitDemRest (eingewendet : Bool) : Rest → Ausgang
  | .einklagen | .aufrechnen => if eingewendet then .ausgeschlossen else .besteht
  | .freiwilligZahlen | .verbuergen => .besteht

/-- Wer im Prozess schweigt, wird voll verurteilt. -/
theorem io_plan_rest : mitDemRest true .einklagen = .ausgeschlossen ∧ mitDemRest true .aufrechnen = .ausgeschlossen ∧ mitDemRest false .einklagen = .besteht ∧ mitDemRest true .freiwilligZahlen = .besteht ∧ mitDemRest true .verbuergen = .besteht := by
  decide

/-! ## Exekution gegen Mitschuldner und Bürgen des Plans (§ 156c) -/

/-- Wie sich jemand für die Erfüllung des Plans verpflichtet hat. -/
inductive Erklaerung where
  /-- Nicht schriftlich oder nicht gegenüber dem Insolvenzgericht. -/
  | formlos
  /-- Schriftlich gegenüber dem Gericht, aber ohne sich der Zwangsvollstreckung zu unterwerfen. -/
  | ohneUnterwerfung
  /-- Schriftlich gegenüber dem Gericht und ausdrücklich „bei Vermeidung unmittelbarer Zwangsvollstreckung“. `mitschuldnerOderZahler`: Er haftet als Mitschuldner oder als Bürge und Zahler, nicht bloß als gewöhnlicher Bürge. -/
  | mitUnterwerfung (mitschuldnerOderZahler : Bool)
  deriving DecidableEq, Repr

/-- § 156c Abs 1: Ist gegen ihn Exekution aus dem Anmeldungsverzeichnis möglich? `festgestellt`: Die Forderung ist festgestellt. `bestritten`: Der Schuldner hat sie ausdrücklich bestritten. `rechtskraeftig`: Die Bestätigung ist rechtskräftig. `andereLaeuft`: Für dieselbe Forderung läuft schon eine Exekution aus einem anderen Titel (§ 61 letzter Satz).
    * @key p156c/abs1/satz1
    * @key p156c/abs1/satz2 -/
def exekutionGegenBuergen (festgestellt bestritten rechtskraeftig andereLaeuft : Bool) (e : Erklaerung) : Ausgang :=
  if zweiteExekution andereLaeuft = .ausgeschlossen then .ausgeschlossen
  else if festgestellt && !bestritten && rechtskraeftig && e = .mitUnterwerfung true then .besteht else .nichtGeregelt

/-- Ohne die Unterwerfung muss man den Bürgen klagen, ebenso den gewöhnlichen Bürgen, der nicht als Bürge und Zahler haftet. -/
theorem io_plan_exekution_buerge :
    let x := exekutionGegenBuergen
    x true false true false (.mitUnterwerfung true) = .besteht ∧ x true false true false (.mitUnterwerfung false) = .nichtGeregelt ∧ x true false true false .ohneUnterwerfung = .nichtGeregelt ∧ x true false true false .formlos = .nichtGeregelt ∧ x false false true false (.mitUnterwerfung true) = .nichtGeregelt ∧ x true true true false (.mitUnterwerfung true) = .nichtGeregelt ∧ x true false false false (.mitUnterwerfung true) = .nichtGeregelt ∧ x true false true true (.mitUnterwerfung true) = .ausgeschlossen := by
  decide

/-- RS0065365 (zur KO): Für welchen Betrag, in Cent? Auch wenn die Forderung gegen den Schuldner wieder aufgelebt ist, nur für den Rest der Quote. -/
def exekutionsbetragCent (forderung promille gezahlt : Nat) : Nat := quoteCent forderung promille - gezahlt

/-- 10.000 Euro, 20 Prozent, 500 Euro bezahlt: 1.500 Euro. -/
theorem io_plan_exekution_betrag : exekutionsbetragCent 1000000 200 50000 = 150000 ∧ exekutionsbetragCent 1000000 200 200000 = 0 := by
  decide

/-- Was der Gläubiger für die Exekution belegen oder klären muss. -/
inductive Nachweis where
  /-- Dass der Schuldner in Verzug ist. -/
  | verzug
  /-- Dass die festgestellte Forderung besteht. `bestritten`: Der Schuldner hat sie ausdrücklich bestritten. -/
  | forderung (bestritten : Bool)
  deriving DecidableEq, Repr

/-- § 156c Abs 2 und 3 mit § 60 Abs 2: Ist der Nachweis entbehrlich? Die Feststellung bindet auch den Bürgen des Plans.
    * @key p156c/abs2
    * @key p156c/abs3 -/
def nachweisEntbehrlich : Nachweis → Bool
  | .verzug => true
  | .forderung bestritten => bindung true bestritten .gericht = .besteht

/-- Den Verzug muss er nicht beweisen. -/
theorem io_plan_exekution_verzug : nachweisEntbehrlich .verzug = true ∧ nachweisEntbehrlich (.forderung false) = true ∧ nachweisEntbehrlich (.forderung true) = false := by
  decide

end AustrianLawLean.IO.SanierungsplanWirkung

import AustrianLawLean.LAG.Urlaub
import AustrianLawLean.Grundlagen.Lesarten

/-!
# Landarbeitsgesetz 2021: Verlängerung der Urlaubsverjährung um die Karenz, in Kalendertagen (§ 100 Abs 7 LAG)

Fassung: RIS, geltende Fassung am 12. Dezember 2026, Landarbeitsgesetz 2021 (LAG), CC BY 4.0. § 100 (`NOR40232719`), § 35
(`NOR40255855`), § 36 (`NOR40255856`).

Das Modul `LAG.Urlaub` rechnet die Verlängerung der Verjährungsfrist in ganzen Monaten (`LAG.Urlaub.rechnerischAbgelaufen`, Parameter
`karenzMonate`). Eine Karenz nach den §§ 35 bis 39 LAG muss aber nicht in ganzen Monaten aufgehen: Sie beginnt etwa im Anschluss an
die Frist des § 172 Abs 1 und 2 (§ 35 Abs 2 Z 1) und dauert höchstens bis zum Ablauf des 22. Lebensmonats des Kindes (§ 35 Abs 1; in den Fällen
des § 35 Abs 1a und 8 bis zur Vollendung bzw. zum Ablauf des 24. Lebensmonats); dauert sie bis dahin, hängt ihr Ende am Geburtstag, nicht am Beginn. Dieses Modul führt die Karenz deshalb als Zeiträume mit erstem und letztem Tag
(`Karenzteil`) und verlängert die Frist um deren Kalendertage (`rechnerischAbgelaufen`). Es ändert `LAG.Urlaub` nicht, sondern vergleicht beide
Rechnungen (`lesarten_abstand`).

**‚Verjährt‘ heißt in diesem Modul nur: Die Frist ist rechnerisch abgelaufen.** Ob der Anspruch bei einer Klage verjährt ist, sagt allein
`LAG.Urlaub.verjaehrt`: Dort rückt ein freier letzter Tag, und eine behauptete Hemmung zählt; die Karenz geht mit ihren Tagen und Monaten ein. Am Sonntag,
1. 9. 2030, ist die Frist im Beispiel unten nach 20 Monaten rechnerisch abgelaufen, die Klage am Montag aber rechtzeitig.

Zitate:
* **§ 100 Abs 7 LAG:** „Der Urlaubsanspruch verjährt nach Ablauf von zwei Jahren ab dem Ende des Urlaubsjahres, in dem er entstanden ist.
  Diese Frist verlängert sich bei Inanspruchnahme einer Karenz gemäß den §§ 35 bis 39 um den Zeitraum der Karenz.“
* **§ 35 Abs 1 Satz 1 LAG:** „Der Arbeitnehmerin bzw. dem Arbeitnehmer ist auf Verlangen Karenz gegen Entfall des Arbeitsentgelts bis zum
  Ablauf des 22. Lebensmonats ihres bzw. seines Kindes, soweit im Folgenden nicht anderes bestimmt ist, zu gewähren, wenn sie bzw. er mit
  dem Kind im gemeinsamen Haushalt lebt.“
* **§ 35 Abs 5 LAG:** „Die Karenz muss mindestens zwei Monate betragen.“
* **§ 36 Abs 1 Satz 1 und 3 LAG:** „Die Karenz nach § 35 kann zweimal geteilt und abwechselnd von den Elternteilen in Anspruch genommen
  werden.“ „Ein Karenzteil muss mindestens zwei Monate betragen und beginnt zu dem in § 35 Abs. 2 oder 3 vorgesehenen Zeitpunkt oder im
  unmittelbaren Anschluss an eine Karenz des anderen Elternteils.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 12. 12. 2026 (Gericht `Justiz`): `ris.py judikatur "LAG 2021 §100"` und `"LAG §100"` (je 0 Treffer); `"UrlG §4 Abs5"`
(8 Rechtssätze zur Parallelbestimmung des UrlG, keiner zur Verlängerung um die Karenz); `"UrlG §4" --suchworte "Karenz"`,
`"MSchG §15" --suchworte "Urlaub verjährt"`, `--suchworte "Verjährung des Urlaubsanspruchs Karenz"` und `--suchworte "Karenz Urlaubsjahr"`
(je 0 Treffer). Gefunden ist damit keine Entscheidung, die sagt, wie der „Zeitraum der Karenz“ zu rechnen ist; beide Rechnungen (ganze
Monate in `LAG.Urlaub`, Kalendertage hier) sind Lesarten.

Gefunden, aber nicht modelliert: **OGH RS0113021** (`ECLI:AT:OGH0002:2000:RS0113021`, zu § 4 Abs 5 UrlG): »Ist der Arbeitnehmer infolge
übermäßig langen Krankenstandes gehindert, auf Urlaub zu gehen, verjährt sein Urlaubsanspruch nicht innerhalb der Frist des § 4 Abs 5
1. Satz UrlG; während des Krankenstandes ist die Verjährung gehemmt, sodass ihm bei Beendigung des Dienstverhältnisses im Krankenstand
Urlaubsentschädigung für den gesamten seit Beginn des Krankenstandes noch offenen Urlaubsanspruch zusteht.« Gelesen ist nur der Rechtssatz,
der Entscheidungstext war über die Schnittstelle nicht zu finden. Eine Übertragung auf § 100 Abs 7 LAG wäre eine **Analogie**; das Modell
kennt keine Hemmung durch Krankenstand.

## Befunde

* **Jeder Karenztag zählt genau einen Tag (Rechnung der Lesart, ausgewiesen; `abgelaufen_iff`, `letzter_tag`, `jeder_karenztag_zaehlt`):** Für jedes Ende des
  Urlaubsjahres und jeden gültigen Stichtag ab 2000 ist der Anspruch mit `t` Karenztagen genau dann verjährt, wenn der Stichtag mehr
  als `t` Tage nach dem Ende der Zweijahresfrist liegt. Ein Karenztag mehr schiebt den Eintritt um genau einen Tag hinaus. Ohne Karenz
  rechnet das Modul wie `LAG.Urlaub.rechnerischAbgelaufen` (`ohne_karenz_wie_monate`), mehr Karenz verjährt nie früher (`karenztage_nie_frueher`,
  `teil_nie_frueher`).
* **Ganze Monate gegen Kalendertage: höchstens drei Tage bei zwei Monaten (`lesarten_abstand`, `abstand_scharf_zwei_monate`,
  `abstand_scharf`):** Dauert die Karenz `k` ganze Monate (vom Beginn bis zum Vortag des Tages gleicher Benennung, `Karenzteil.ganzeMonate`),
  so endet die Frist nach den beiden Lesarten höchstens `monateObergrenze k - monateUntergrenze k` Tage auseinander: bei zwei Monaten drei
  Tage, bei sechs Monaten drei, bei zwölf Monaten einer, bei 18 Monaten vier. Wer nach der einen Lesart verjährt ist, ist es nach der anderen
  spätestens so viele Tage später (`spaetestens_nach_abstand`). Die Schranke wird für jedes `k` von 1 bis 23 in beiden Richtungen erreicht:
  Die Lesart in Tagen kann also um genau so viele Tage früher wie später enden. Beispiel: Urlaubsjahr bis 31. 12. 2026, Karenz 1. 7. bis
  31. 8. 2027 (62 Tage): nach Monaten am 1. 3. 2029 verjährt, nach Tagen erst am 4. 3. 2029.
* **Eine Karenz, die nicht in ganzen Monaten aufgeht, muss keine Zahl von Monaten treffen (Beispiel, `keine_monatszahl_trifft`):** Karenz
  6. 5. 2027 bis 9. 1. 2029 (615 Tage) nach einem Urlaubsjahr bis 31. 12. 2026: Die Frist endet nach Tagen am 7. 9. 2030; mit 20 Monaten
  endete sie am 31. 8. 2030, mit 21 am 30. 9. 2030, und für jede Zahl von Monaten ist das Ende ein anderer Tag. Allgemein gilt das nicht:
  Urlaubsjahr bis 1. 7. 2027, Karenz 1. 2. bis 2. 4. 2028 (62 Tage, keine ganzen Monate) endet nach Tagen genau wie mit zwei Monaten am
  1. 9. 2029 (`monatszahl_kann_treffen`).

## Sicht über beide Lesarten (Paket I)

`abgelaufenLesarten` stellt die Rechnung in ganzen Monaten (`LAG.Urlaub.rechnerischAbgelaufen`, erste Lesart) und die in Kalendertagen (`abgelaufenMitKarenz`
mit `Karenzteil.ganzeMonate`, zweite) für dieselbe Karenz nebeneinander; `abgelaufenW` ist `ja`, wenn nach beiden verjährt, `nein`, wenn nach
beiden nicht, und `offen`, wenn sie verschieden ausgehen (Satz `abgelaufenW_offen_gdw`). Zahlen (Gitter in Lean, nachgerechnet, nicht als Satz im Repo): Urlaubsjahr bis
31. 12. 2026, Karenz von 2, 6, 12 oder 18 ganzen Monaten, beginnend am Ersten jedes der zwölf Monate des Jahres 2027, Stichtage an jedem Tag vom 1. 1. 2029 bis
zum 1. 1. 2032 (1 096 Tage): 52 608 Eingaben, davon 84 mit verschiedenen Lesarten; die Sicht ist 38 712 Mal `ja`, 13 812 Mal `nein`, 84 Mal `offen`. Die
Abweichung betrifft also nur wenige Tage um das Ende der Frist (`lesarten_abstand`).

## Annahmen und Lesarten

1. **Zwei Jahre** wie in `LAG.Urlaub` (Annahme 3 dort): Die Frist endet mit Ablauf des Tages, der durch seine Benennung dem Ende des
   Urlaubsjahres zwei Jahre später entspricht (Klemmregel am Monatsende, `Datum.plusMonate`). Das LAG ordnet keine Fristberechnung an.
2. **„Um den Zeitraum der Karenz“** wird hier als Zahl der Kalendertage der Karenz gelesen, beide Randtage eingeschlossen
   (`Karenzteil.tage`), um die das Ende der Zweijahresfrist hinausgeschoben wird (`fristende`). Das ist eine **Lesart**, ebenso wie die Rechnung
   in ganzen Monaten in `LAG.Urlaub`. Eine dritte Rechnung, erst die Karenz und dann die zwei Jahre (Klemmregel an einem anderen Tag), ist nicht
   modelliert.
3. **Welche Karenz zählt,** entscheidet das Modell nicht: Übergeben werden die Karenzteile, um die sich die Frist verlängert. Der Wortlaut sagt
   nicht, ob eine Karenz vor dem Ende des Urlaubsjahres, nach dem Ende der Frist oder eine aufgeschobene Karenz (§ 37) mitzählt, und nicht,
   ob die Karenz des anderen Elternteils zählt (das Modell nimmt in den Beispielen nur die eigene). Die übergebenen Teile überschneiden
   sich nicht; überschneidende Tage zählt `karenzTage` doppelt.
4. Ein Karenzteil, dessen letzter Tag vor dem ersten liegt, hat 0 Tage. Daten ab 2000.
5. **Ganze Monate** (`Karenzteil.ganzeMonate`, nur für den Vergleich mit `LAG.Urlaub`): vom Beginn bis zum Vortag des Tages gleicher
   Benennung `k` Monate später, mit der Klemmregel am Monatsende. Beginnt die Karenz am 29. bis 31. und fehlt dieser Tag im Zielmonat, endet
   sie danach einen Tag vor dem Monatsende (zwei Monate ab 31. 12. 2026: bis 27. 2. 2027, 59 Tage); liest man »bis zum letzten Tag
   des Zielmonats«, ist es ein Tag mehr. Die Schranken von `ganzeMonate_tage` gelten für diese Konvention; die Zeugen in `abstand_scharf`
   beginnen am Monatsersten, wo sie nicht greift.

## Nicht modelliert

* Ob die Verjährung ohne Hinweis des Betriebs überhaupt eintritt (Kopf von `LAG.Urlaub`, Issue #178), die Hemmung durch langen
  Krankenstand (RS0113021, zum UrlG, siehe oben), die Voraussetzungen der Karenz selbst (§§ 35 bis 39: Haushalt, Meldung, Mindestdauer von
  zwei Monaten, Ende am Lebensmonat des Kindes), die gleichzeitige Karenz beider Elternteile (§ 36 Abs 2).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 100 Abs 7 LAG: Verlängerung der Verjährungsfrist um die Karenz in Kalendertagen (§§ 35, 36 LAG), Vergleich mit der Rechnung in ganzen Monaten | `abgelaufen_iff`, `letzter_tag`, `jeder_karenztag_zaehlt`, `verlaengerung_monate`, `lesarten_abstand`, `abstand_scharf`, `keine_monatszahl_trifft`, `abgelaufenW`, `abgelaufenW_offen_gdw`

namespace AustrianLawLean.LAG.UrlaubKarenz

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Ein Karenzteil nach den §§ 35 bis 39 LAG: erster und letzter Tag der Karenz (beide eingeschlossen). § 36 Abs 1 erlaubt, die Karenz
    „zweimal“ zu teilen; jeder Teil ist ein eigener `Karenzteil`. -/
structure Karenzteil where
  /-- Erster Tag der Karenz. -/
  beginn : Datum
  /-- Letzter Tag der Karenz. -/
  ende : Datum
  deriving DecidableEq, Repr

/-- Kalendertage eines Karenzteils, beide Randtage eingeschlossen (Lesart, Annahme 2; 0, wenn der letzte Tag vor dem ersten liegt). -/
def Karenzteil.tage (k : Karenzteil) : Nat := Datum.toTag k.ende + 1 - Datum.toTag k.beginn

/-- Eine Karenz von `k` ganzen Monaten ab `b`: vom Tag `b` bis zum Vortag des Tages gleicher Benennung `k` Monate später (Klemmregel am
    Monatsende, `Datum.plusMonate`). So sind die ganzen Monate gemeint, mit denen `LAG.Urlaub.rechnerischAbgelaufen` rechnet (Lesart; Randfall bei Beginn am 29. bis 31.:
    Annahme 5). -/
def Karenzteil.ganzeMonate (b : Datum) (k : Nat) : Karenzteil := ⟨b, Datum.vortag (b.plusMonate k)⟩

/-- Summe der Kalendertage aller Karenzteile. -/
def karenzTage : List Karenzteil → Nat
  | [] => 0
  | k :: ks => k.tage + karenzTage ks

/-- § 100 Abs 7 LAG, Lesart in Kalendertagen: letzter Tag der Verjährungsfrist für ein Urlaubsjahr, das am `ende` endet, bei `tage`
    Kalendertagen Karenz: das Ende der Zweijahresfrist (Satz 1, Tag gleicher Benennung, Annahme 1), um `tage` Tage hinausgeschoben (Satz 2,
    „verlängert sich … um den Zeitraum der Karenz“, Annahme 2). -/
def fristende (ende : Datum) (tage : Nat) : Datum := UrlG.Verjaehrung.letzterTagTage ende tage

/-- § 100 Abs 7 LAG, Lesart in Kalendertagen, nur die Rechnung: Liegt der `stichtag` nach dem letzten Tag der Frist (`fristende`)? Ein freier letzter
    Tag und eine Hemmung fehlen; ob der Anspruch verjährt ist, sagt `LAG.Urlaub.verjaehrt`. -/
def rechnerischAbgelaufen (ende stichtag : Datum) (tage : Nat) : Bool := Datum.lt (fristende ende tage) stichtag

/-- § 100 Abs 7 LAG, Lesart in Kalendertagen, mit den Karenzteilen, um die sich die Frist verlängert (welche das sind, entscheidet das Modell
    nicht, Annahme 3). -/
def abgelaufenMitKarenz (ende stichtag : Datum) (teile : List Karenzteil) : Bool := rechnerischAbgelaufen ende stichtag (karenzTage teile)

/-! ## Tageszahlen -/

/-- Hilfssatz (ausgewiesen: entfaltet `fristende` mit `Datum.toTag_plusTage`): Der letzte Tag der Frist liegt genau `tage` Tageszahlen nach
    dem Ende der Zweijahresfrist. -/
theorem toTag_fristende (ende : Datum) (tage : Nat) :
    Datum.toTag (fristende ende tage) = Datum.toTag (ende.plusMonate 24) + tage :=
  Datum.toTag_plusTage _ _

/-- Hilfssatz (ausgewiesen): Der letzte Tag der Frist ist ein gültiges Datum ab 2000. -/
theorem fristende_gueltig (ende : Datum) (tage : Nat) :
    (fristende ende tage).gueltig = true ∧ 2000 ≤ (fristende ende tage).jahr := by
  unfold fristende UrlG.Verjaehrung.letzterTagTage Datum.plusTage
  exact ⟨(Datum.ofTag_spec _).1, (Datum.ofTag_spec _).2.1⟩

/-- Hilfssatz (ausgewiesen): `n` Tage nach einem Datum ist ein gültiges Datum ab 2000. -/
theorem plusTage_gueltig_jahr (d : Datum) (n : Nat) :
    (d.plusTage n).gueltig = true ∧ 2000 ≤ (d.plusTage n).jahr := by
  unfold Datum.plusTage
  exact ⟨(Datum.ofTag_spec _).1, (Datum.ofTag_spec _).2.1⟩

/-- Hilfssatz (Kalender): Der Vortag eines gültigen Datums ab 2000, das nicht der 1. 1. 2000 ist, hat die vorige Tageszahl. -/
theorem toTag_vortag (d : Datum) (hd : d.gueltig = true) (h2000 : 2000 ≤ d.jahr) (hpos : 0 < Datum.toTag d) :
    Datum.toTag (Datum.vortag d) + 1 = Datum.toTag d := by
  have hd' := hd
  simp only [Datum.gueltig, Bool.and_eq_true, decide_eq_true_eq] at hd'
  obtain ⟨⟨⟨h1, h2⟩, h3⟩, h4⟩ := hd'
  obtain ⟨j, m, t⟩ := d
  simp only at h1 h2 h3 h4 h2000
  by_cases ht : 1 < t
  · simp only [Datum.vortag, ht, ite_true, Datum.toTag]
    omega
  · by_cases hm : 1 < m
    · simp only [Datum.vortag, ht, hm, ite_true, ite_false, Datum.toTag]
      have hs := Datum.tageVorMonat_succ j (m - 1) (by omega) (by omega)
      rw [show m - 1 + 1 = m by omega] at hs
      have hp := Datum.tageImMonat_pos j (m - 1) (by omega) (by omega)
      omega
    · have hm1 : m = 1 := by omega
      have ht1 : t = 1 := by omega
      subst hm1 ht1
      have hj : 2001 ≤ j := by
        refine Nat.lt_of_le_of_ne h2000 ?_
        intro hj
        subst hj
        simp [Datum.toTag, Datum.tageVorJahr, Datum.tageVorMonat] at hpos
      simp only [Datum.vortag, ht, Datum.toTag]
      have hs := Datum.tageVorJahr_succ (j - 1) (by omega)
      rw [show j - 1 + 1 = j by omega] at hs
      have hdz := Datum.tageVorMonat_dezember (j - 1)
      have h0 : Datum.tageVorMonat j 1 = 0 := by simp [Datum.tageVorMonat]
      rw [h0]
      cases hsj : Datum.schaltjahr (j - 1) <;> simp only [hsj] at hs hdz <;> simp <;> omega

/-! ## Die Frist in Kalendertagen -/

/-- **Befund (§ 100 Abs 7, Lesart in Kalendertagen, allgemein): genau `tage` Tage nach dem Ende der Zweijahresfrist.** Für jedes Ende des
    Urlaubsjahres (die Tageszählung ist ab 2000 sinnvoll, Annahme 4), jeden gültigen Stichtag ab 2000 und jede Zahl `t` von Karenztagen:
    Der Anspruch ist genau dann verjährt, wenn die Tageszahl des Stichtags größer ist als die des Endes der Zweijahresfrist plus `t`. -/
theorem abgelaufen_iff (ende stichtag : Datum) (t : Nat) (hs : stichtag.gueltig = true) (hs2 : 2000 ≤ stichtag.jahr) :
    rechnerischAbgelaufen ende stichtag t = true ↔ Datum.toTag (ende.plusMonate 24) + t < Datum.toTag stichtag := by
  have hf := fristende_gueltig ende t
  have hft := toTag_fristende ende t
  constructor
  · intro h
    have := Datum.toTag_lt _ _ hf.1 hs hf.2 h
    omega
  · intro h
    exact Datum.lt_of_toTag_lt _ _ hf.1 hs hs2 (by omega)

/-- Beispiel zu `abgelaufen_iff`: Urlaubsjahr bis 31. 12. 2026, 62 Tage Karenz: Die Zweijahresfrist endet am 31. 12. 2028; am 3. 3. 2029 (62 Tage
    danach) ist der Anspruch nicht verjährt, am 4. 3. 2029 (63 Tage danach) verjährt. -/
example : rechnerischAbgelaufen ⟨2026, 12, 31⟩ ⟨2029, 3, 3⟩ 62 = false ∧ rechnerischAbgelaufen ⟨2026, 12, 31⟩ ⟨2029, 3, 4⟩ 62 = true := by
  refine ⟨?_, (abgelaufen_iff _ _ 62 (by decide) (by decide)).2 (by decide)⟩
  cases h : rechnerischAbgelaufen ⟨2026, 12, 31⟩ ⟨2029, 3, 3⟩ 62 with
  | false => rfl
  | true =>
    have := (abgelaufen_iff _ _ 62 (by decide) (by decide)).1 h
    exact absurd this (by decide)

/-- **Befund (§ 100 Abs 7, Lesart in Kalendertagen, beidseitig, allgemein): Am letzten Tag der Frist ist der Anspruch nicht verjährt, am Tag
    danach schon.** Für jedes Ende des Urlaubsjahres und jede Zahl `t` von Karenztagen (ausgewiesen: folgt aus der Definition `fristende` der Lesart und der
    Tageszählung, kein Befund über das Gesetz). -/
theorem letzter_tag (ende : Datum) (t : Nat) :
    rechnerischAbgelaufen ende (fristende ende t) t = false ∧ rechnerischAbgelaufen ende (Datum.plusTage (fristende ende t) 1) t = true := by
  have hf := fristende_gueltig ende t
  have hp := plusTage_gueltig_jahr (fristende ende t) 1
  have h1 := toTag_fristende ende t
  have h2 := Datum.toTag_plusTage (fristende ende t) 1
  constructor
  · cases h : rechnerischAbgelaufen ende (fristende ende t) t with
    | false => rfl
    | true =>
      have := (abgelaufen_iff ende _ t hf.1 hf.2).1 h
      omega
  · exact (abgelaufen_iff ende _ t hp.1 hp.2).2 (by omega)

/-- Beispiel zu `letzter_tag`: Urlaubsjahr bis 31. 12. 2026, 615 Tage Karenz: letzter Tag der Frist 7. 9. 2030, verjährt ab 8. 9. 2030. -/
example : fristende ⟨2026, 12, 31⟩ 615 = ⟨2030, 9, 7⟩ ∧ Datum.plusTage ⟨2030, 9, 7⟩ 1 = ⟨2030, 9, 8⟩ ∧
    rechnerischAbgelaufen ⟨2026, 12, 31⟩ ⟨2030, 9, 7⟩ 615 = false ∧ rechnerischAbgelaufen ⟨2026, 12, 31⟩ ⟨2030, 9, 8⟩ 615 = true := by
  have h := letzter_tag ⟨2026, 12, 31⟩ 615
  have e1 : fristende ⟨2026, 12, 31⟩ 615 = ⟨2030, 9, 7⟩ := by decide +kernel
  have e2 : Datum.plusTage ⟨2030, 9, 7⟩ 1 = ⟨2030, 9, 8⟩ := by decide +kernel
  rw [e1, e2] at h
  exact ⟨e1, e2, h⟩

/-- **Befund (§ 100 Abs 7, Lesart in Kalendertagen, allgemein): Mehr Karenztage lassen den Anspruch nie früher verjähren.** Für jedes Ende des
    Urlaubsjahres, jeden gültigen Stichtag und `t ≤ t'`: Ist der Anspruch mit `t'` Karenztagen verjährt, dann auch mit `t`. Das
    sagt schon der Wortlaut („verlängert sich“); der Satz zeigt, dass die Lesart in Tagen ihn einhält. -/
theorem karenztage_nie_frueher (ende stichtag : Datum) (t t' : Nat) (h : t ≤ t') (hs : stichtag.gueltig = true)
    (hv : rechnerischAbgelaufen ende stichtag t' = true) :
    rechnerischAbgelaufen ende stichtag t = true := by
  have hs2 : 2000 ≤ stichtag.jahr := by
    have hf := (fristende_gueltig ende t').2
    unfold rechnerischAbgelaufen Datum.lt at hv
    simp only [Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at hv
    omega
  have := (abgelaufen_iff ende stichtag t' hs hs2).1 hv
  exact (abgelaufen_iff ende stichtag t hs hs2).2 (by omega)

/-- Beispiel zu `karenztage_nie_frueher`: Urlaubsjahr bis 31. 12. 2026: mit 62 Karenztagen am 4. 3. 2029 verjährt, also auch mit 10. -/
example : rechnerischAbgelaufen ⟨2026, 12, 31⟩ ⟨2029, 3, 4⟩ 10 = true :=
  karenztage_nie_frueher _ _ 10 62 (by decide) (by decide)
    ((abgelaufen_iff _ _ 62 (by decide) (by decide)).2 (by decide))

/-- **Befund (§ 100 Abs 7, Lesart in Kalendertagen, allgemein): Jeder Karenztag zählt.** Für jedes Ende des Urlaubsjahres und
    jede Zahl `t`: Am letzten Tag der Frist mit `t + 1` Karenztagen ist der Anspruch mit `t` Karenztagen schon verjährt, mit `t + 1` noch nicht.
    Ein Karenztag mehr schiebt den Eintritt also um genau einen Tag; ein Monat Karenz verlängert in `LAG.Urlaub` um 28 bis 31 Tage
    (`verlaengerung_monate`). Ausgewiesen: Das folgt aus der Definition `fristende` der Lesart in Kalendertagen; es ist kein Befund über das
    Gesetz, sondern zeigt, wie die Lesart rechnet. -/
theorem jeder_karenztag_zaehlt (ende : Datum) (t : Nat) :
    rechnerischAbgelaufen ende (fristende ende (t + 1)) t = true ∧ rechnerischAbgelaufen ende (fristende ende (t + 1)) (t + 1) = false := by
  have hf := fristende_gueltig ende (t + 1)
  have h1 := toTag_fristende ende (t + 1)
  exact ⟨(abgelaufen_iff ende _ t hf.1 hf.2).2 (by omega), (letzter_tag ende (t + 1)).1⟩

/-- Beispiel zu `jeder_karenztag_zaehlt`: Urlaubsjahr bis 31. 12. 2026: am 3. 3. 2029 mit 61 Karenztagen verjährt, mit 62 nicht. -/
example : rechnerischAbgelaufen ⟨2026, 12, 31⟩ ⟨2029, 3, 3⟩ 61 = true ∧ rechnerischAbgelaufen ⟨2026, 12, 31⟩ ⟨2029, 3, 3⟩ 62 = false := by
  have h := jeder_karenztag_zaehlt ⟨2026, 12, 31⟩ 61
  have e : fristende ⟨2026, 12, 31⟩ (61 + 1) = ⟨2029, 3, 3⟩ := by decide +kernel
  rw [e] at h
  exact h

/-- **Befund (§ 100 Abs 7, allgemein): Ohne Karenz rechnen beide Lesarten gleich.** Für jedes gültige Ende des Urlaubsjahres ab 2000 und jeden
    Stichtag ist `rechnerischAbgelaufen ende stichtag 0` dasselbe wie `LAG.Urlaub.rechnerischAbgelaufen ende stichtag 0`. -/
theorem ohne_karenz_wie_monate (ende stichtag : Datum) (he : ende.gueltig = true) (he2 : 2000 ≤ ende.jahr) :
    rechnerischAbgelaufen ende stichtag 0 = LAG.Urlaub.rechnerischAbgelaufen ende stichtag 0 := by
  have hk := (Datum.plusMonate_klemmt ende 24 he).1
  have hj : 2000 ≤ (ende.plusMonate 24).jahr := by simp only [Datum.plusMonate]; omega
  unfold rechnerischAbgelaufen fristende UrlG.Verjaehrung.letzterTagTage LAG.Urlaub.rechnerischAbgelaufen
  rw [Datum.plusTage_null _ hk hj]

/-- Beispiel zu `ohne_karenz_wie_monate`: Urlaubsjahr bis 31. 12. 2026, ohne Karenz am 1. 1. 2029 nach beiden Lesarten verjährt. -/
example : rechnerischAbgelaufen ⟨2026, 12, 31⟩ ⟨2029, 1, 1⟩ 0 = true := by
  rw [ohne_karenz_wie_monate _ _ (by decide) (by decide)]
  exact (LAG.Urlaub.ablauf_grenzen).2.1

/-- **Befund (§ 100 Abs 7, Lesart in Kalendertagen, allgemein): Ein weiterer Karenzteil verkürzt nie.** Für jedes Ende des Urlaubsjahres, jeden
    gültigen Stichtag, jeden Karenzteil und jede Liste weiterer Teile: Ist der Anspruch mit dem zusätzlichen Teil verjährt, dann auch ohne ihn
    (ausgewiesen: Folge von `karenztage_nie_frueher`). -/
theorem teil_nie_frueher (ende stichtag : Datum) (k : Karenzteil) (ks : List Karenzteil) (hs : stichtag.gueltig = true)
    (h : abgelaufenMitKarenz ende stichtag (k :: ks) = true) :
    abgelaufenMitKarenz ende stichtag ks = true :=
  karenztage_nie_frueher ende stichtag _ _ (by simp only [karenzTage]; omega) hs h

/-- Beispiel zu `teil_nie_frueher` (§ 36 Abs 1, geteilte Karenz): Urlaubsjahr bis 31. 12. 2026; zwei eigene Karenzteile, 6. 5. 2027 bis
    5. 3. 2028 (305 Tage) und 6. 9. 2028 bis 9. 1. 2029 (126 Tage), zusammen 431 Tage: letzter Tag der Frist 7. 3. 2030, am 8. 3. 2030
    verjährt, also auch nur mit dem ersten Teil. -/
example : karenzTage [⟨⟨2027, 5, 6⟩, ⟨2028, 3, 5⟩⟩, ⟨⟨2028, 9, 6⟩, ⟨2029, 1, 9⟩⟩] = 431 ∧
    fristende ⟨2026, 12, 31⟩ 431 = ⟨2030, 3, 7⟩ ∧
    abgelaufenMitKarenz ⟨2026, 12, 31⟩ ⟨2030, 3, 8⟩ [⟨⟨2027, 5, 6⟩, ⟨2028, 3, 5⟩⟩] = true := by
  refine ⟨by decide +kernel, by decide +kernel, ?_⟩
  apply teil_nie_frueher _ _ ⟨⟨2028, 9, 6⟩, ⟨2029, 1, 9⟩⟩ _ (by decide)
  exact (abgelaufen_iff _ _ _ (by decide) (by decide)).2 (by decide)

/-! ## Ganze Monate gegen Kalendertage -/

/-- **Befund (Kalender): Eine Karenz von `k` ganzen Monaten hat `monateUntergrenze k` bis `monateObergrenze k` Kalendertage.** Für jeden gültigen
    Beginn ab 2000 und jedes `k ≥ 1`: Der Karenzteil `Karenzteil.ganzeMonate b k` hat so viele Tage wie die Monatsfrist von `b` bis zum Tag gleicher
    Benennung (`Datum.monate_laenge`): zwei Monate 59 bis 62 Tage. Liest man die Mindestdauer „zwei Monate“ (§ 35 Abs 5, § 36 Abs 1) so
    (Lesart), sind das je nach Beginn 59 bis 62 Kalendertage. -/
theorem ganzeMonate_tage (b : Datum) (k : Nat) (hb : b.gueltig = true) (hb2 : 2000 ≤ b.jahr) (hk : 1 ≤ k) :
    (Karenzteil.ganzeMonate b k).tage = Datum.toTag (b.plusMonate k) - Datum.toTag b ∧
    Datum.monateUntergrenze k ≤ (Karenzteil.ganzeMonate b k).tage ∧
    (Karenzteil.ganzeMonate b k).tage ≤ Datum.monateObergrenze k := by
  have hl := Datum.monate_laenge b k hb hb2
  have hu : 28 ≤ Datum.monateUntergrenze k := by
    simp only [Datum.monateUntergrenze]
    rcases Nat.lt_or_ge k 12 with h | h
    · rw [Nat.div_eq_of_lt h, Nat.mod_eq_of_lt h]
      obtain rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl :
          k = 1 ∨ k = 2 ∨ k = 3 ∨ k = 4 ∨ k = 5 ∨ k = 6 ∨ k = 7 ∨ k = 8 ∨ k = 9 ∨ k = 10 ∨ k = 11 := by omega
      all_goals simp [Datum.monateUntergrenzeRest]
    · have : 1 ≤ k / 12 := Nat.le_div_iff_mul_le (by omega) |>.2 (by omega)
      omega
  have hv := toTag_vortag (b.plusMonate k) (Datum.plusMonate_klemmt b k hb).1
    (by simp only [Datum.plusMonate]; omega) (by omega)
  have ht : (Karenzteil.ganzeMonate b k).tage = Datum.toTag (b.plusMonate k) - Datum.toTag b := by
    simp only [Karenzteil.tage, Karenzteil.ganzeMonate]
    omega
  rw [ht]
  omega

/-- Beispiel zu `ganzeMonate_tage`: Zwei Monate ab 1. 7. 2027 sind 1. 7. bis 31. 8. 2027, 62 Tage; ab 1. 1. 2029 sind es 1. 1. bis 28. 2. 2029,
    59 Tage. -/
example : Karenzteil.ganzeMonate ⟨2027, 7, 1⟩ 2 = ⟨⟨2027, 7, 1⟩, ⟨2027, 8, 31⟩⟩ ∧ (Karenzteil.ganzeMonate ⟨2027, 7, 1⟩ 2).tage = 62 ∧
    Karenzteil.ganzeMonate ⟨2029, 1, 1⟩ 2 = ⟨⟨2029, 1, 1⟩, ⟨2029, 2, 28⟩⟩ ∧ (Karenzteil.ganzeMonate ⟨2029, 1, 1⟩ 2).tage = 59 ∧
    59 ≤ (Karenzteil.ganzeMonate ⟨2027, 7, 1⟩ 2).tage ∧ (Karenzteil.ganzeMonate ⟨2027, 7, 1⟩ 2).tage ≤ 62 :=
  ⟨by decide, by decide, by decide, by decide, (ganzeMonate_tage _ 2 (by decide) (by decide) (by decide)).2⟩

/-- Hilfssatz zu `verlaengerung_monate` (weniger als zwölf Monate): Der Beweis geht alle Paare aus Monat des Urlaubsjahresendes und Zahl der
    Monate durch, jeweils mit und ohne Schaltjahr in den beteiligten Jahren. -/
theorem verlaengerung_unter_zwoelf (d : Datum) (k : Nat) (hd : d.gueltig = true) (h2000 : 2000 ≤ d.jahr) (hk : k < 12) :
    Datum.toTag (d.plusMonate 24) + Datum.monateUntergrenzeRest k ≤ Datum.toTag (d.plusMonate (24 + k)) ∧
    Datum.toTag (d.plusMonate (24 + k)) ≤ Datum.toTag (d.plusMonate 24) + Datum.monateObergrenzeRest k := by
  obtain ⟨j, m, t⟩ := d
  simp only [Datum.gueltig, Bool.and_eq_true, decide_eq_true_eq] at hd
  obtain ⟨⟨⟨h1, h2⟩, h3⟩, h4⟩ := hd
  simp only at h1 h2 h3 h4 h2000
  have hs : Datum.tageVorJahr (j + 3) = Datum.tageVorJahr (j + 2) + (if Datum.schaltjahr (j + 2) then 366 else 365) :=
    Datum.tageVorJahr_succ (j + 2) (by omega)
  obtain rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl :
      m = 1 ∨ m = 2 ∨ m = 3 ∨ m = 4 ∨ m = 5 ∨ m = 6 ∨ m = 7 ∨ m = 8 ∨ m = 9 ∨ m = 10 ∨ m = 11 ∨ m = 12 := by
    omega
  all_goals simp only [Datum.tageImMonat] at h4
  all_goals (try (replace h4 : t ≤ 29 := by split at h4 <;> omega))
  all_goals
    obtain rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl :
        k = 0 ∨ k = 1 ∨ k = 2 ∨ k = 3 ∨ k = 4 ∨ k = 5 ∨ k = 6 ∨ k = 7 ∨ k = 8 ∨ k = 9 ∨ k = 10 ∨ k = 11 := by
      omega
  all_goals
    simp only [Datum.plusMonate, Nat.reduceAdd, Nat.reduceSub, Nat.reduceDiv, Nat.reduceMod, Nat.add_zero]
    simp only [Datum.toTag, Datum.tageVorMonat, Datum.tageImMonat, Datum.monateUntergrenzeRest,
      Datum.monateObergrenzeRest]
    generalize Datum.schaltjahr (j + 2) = s1 at *
    generalize Datum.schaltjahr (j + 3) = s2 at *
    cases s1 <;> cases s2 <;> simp at hs ⊢ <;> omega

/-- **Befund (Monatslesart, allgemein): `k` Monate Karenz verlängern die Frist von `LAG.Urlaub` um `monateUntergrenze k` bis
    `monateObergrenze k` Tage.** Für jedes gültige Ende des Urlaubsjahres ab 2000 und jedes `k`: Das Ende der Frist mit `k` Monaten Karenz
    (`plusMonate ende (24 + k)`, wie in `LAG.Urlaub.rechnerischAbgelaufen`) liegt so viele Tage nach dem Ende ohne Karenz (`plusMonate ende 24`). Das gilt auch
    für ein Urlaubsjahr, das am 29. Februar endet (dort ist das Ende ohne Karenz der 28. Februar, mit Karenz kann es wieder der 29. sein). -/
theorem verlaengerung_monate (d : Datum) (k : Nat) (hd : d.gueltig = true) (h2000 : 2000 ≤ d.jahr) :
    Datum.toTag (d.plusMonate 24) + Datum.monateUntergrenze k ≤ Datum.toTag (d.plusMonate (24 + k)) ∧
    Datum.toTag (d.plusMonate (24 + k)) ≤ Datum.toTag (d.plusMonate 24) + Datum.monateObergrenze k := by
  induction k using Nat.strongRecOn with
  | ind k ih =>
    by_cases hk : k < 12
    · have h := verlaengerung_unter_zwoelf d k hd h2000 hk
      simp only [Datum.monateUntergrenze, Datum.monateObergrenze, Nat.div_eq_of_lt hk, Nat.mod_eq_of_lt hk]
      omega
    · have h := ih (k - 12) (by omega)
      have hz := Datum.plusMonate_zwoelf_mehr d (24 + (k - 12)) hd h2000
      rw [show 24 + (k - 12) + 12 = 24 + k by omega] at hz
      have hu : Datum.monateUntergrenze k = Datum.monateUntergrenze (k - 12) + 365 := by
        simp only [Datum.monateUntergrenze]
        rw [show k / 12 = (k - 12) / 12 + 1 by omega, show k % 12 = (k - 12) % 12 by omega]
        omega
      have ho : Datum.monateObergrenze k = Datum.monateObergrenze (k - 12) + 366 := by
        simp only [Datum.monateObergrenze]
        rw [show k / 12 = (k - 12) / 12 + 1 by omega, show k % 12 = (k - 12) % 12 by omega]
        omega
      omega

/-- Beispiel zu `verlaengerung_monate`: Urlaubsjahr bis 29. 2. 2024: ohne Karenz endet die Frist am 28. 2. 2026, mit einem Monat Karenz am
    29. 3. 2026, 29 Tage später (zwischen 28 und 31). -/
example : (⟨2024, 2, 29⟩ : Datum).plusMonate 24 = ⟨2026, 2, 28⟩ ∧ (⟨2024, 2, 29⟩ : Datum).plusMonate (24 + 1) = ⟨2026, 3, 29⟩ ∧
    Datum.toTag ((⟨2024, 2, 29⟩ : Datum).plusMonate 24) + 28 ≤ Datum.toTag ((⟨2024, 2, 29⟩ : Datum).plusMonate (24 + 1)) ∧
    Datum.toTag ((⟨2024, 2, 29⟩ : Datum).plusMonate (24 + 1)) ≤ Datum.toTag ((⟨2024, 2, 29⟩ : Datum).plusMonate 24) + 31 :=
  ⟨by decide, by decide, verlaengerung_monate _ 1 (by decide) (by decide)⟩

/-- **Befund (§ 100 Abs 7, Vergleich der Lesarten, allgemein): Monate und Kalendertage enden höchstens `monateObergrenze k -
    monateUntergrenze k` Tage auseinander.** Für jedes gültige Ende des Urlaubsjahres ab 2000, jedes `k` und jede Zahl `tage` von Karenztagen
    zwischen `monateUntergrenze k` und `monateObergrenze k` (so viele hat jede Karenz von `k` ganzen Monaten, `ganzeMonate_tage`): Das Ende der
    Frist nach Tagen (`fristende ende tage`) und nach Monaten (`plusMonate ende (24 + k)`, `LAG.Urlaub.rechnerischAbgelaufen`) liegen in beiden Richtungen
    höchstens so viele Tage auseinander: bei zwei und bei sechs Monaten drei, bei zwölf einer, bei 18 vier. Scharf für `k` von 1 bis 23
    (`abstand_scharf`). -/
theorem lesarten_abstand (ende : Datum) (k tage : Nat) (he : ende.gueltig = true) (he2 : 2000 ≤ ende.jahr)
    (hu : Datum.monateUntergrenze k ≤ tage) (ho : tage ≤ Datum.monateObergrenze k) :
    Datum.toTag (fristende ende tage) ≤
      Datum.toTag (ende.plusMonate (24 + k)) + (Datum.monateObergrenze k - Datum.monateUntergrenze k) ∧
    Datum.toTag (ende.plusMonate (24 + k)) ≤
      Datum.toTag (fristende ende tage) + (Datum.monateObergrenze k - Datum.monateUntergrenze k) := by
  have h := verlaengerung_monate ende k he he2
  rw [toTag_fristende]
  omega

/-- Beispiel zu `lesarten_abstand`: Urlaubsjahr bis 31. 12. 2026, Karenz zwei Monate, 1. 7. bis 31. 8. 2027 (62 Tage): Die Frist endet nach Tagen
    am 3. 3. 2029, nach Monaten am 28. 2. 2029; die Schranke für zwei Monate ist 62 − 59 = 3 Tage. -/
example : fristende ⟨2026, 12, 31⟩ 62 = ⟨2029, 3, 3⟩ ∧ (⟨2026, 12, 31⟩ : Datum).plusMonate (24 + 2) = ⟨2029, 2, 28⟩ ∧
    Datum.monateObergrenze 2 - Datum.monateUntergrenze 2 = 3 ∧
    Datum.toTag (fristende ⟨2026, 12, 31⟩ 62) ≤ Datum.toTag ((⟨2026, 12, 31⟩ : Datum).plusMonate (24 + 2)) + 3 :=
  ⟨by decide +kernel, by decide, by decide, (lesarten_abstand _ 2 62 (by decide) (by decide) (by decide) (by decide)).1⟩

/-- **Befund (§ 100 Abs 7, Vergleich der Lesarten, allgemein): Wer nach der einen Lesart verjährt ist, ist es nach der anderen spätestens
    `monateObergrenze k - monateUntergrenze k` Tage später.** Für jedes gültige Ende des Urlaubsjahres ab 2000, jeden gültigen Stichtag, jedes `k`
    und jede Zahl `tage` von Karenztagen wie in `lesarten_abstand`: (1) Ist der Anspruch nach Monaten (`LAG.Urlaub.rechnerischAbgelaufen … k`) am Stichtag
    verjährt, so ist er nach Tagen so viele Tage später verjährt; (2) umgekehrt. -/
theorem spaetestens_nach_abstand (ende stichtag : Datum) (k tage : Nat) (he : ende.gueltig = true) (he2 : 2000 ≤ ende.jahr)
    (hs : stichtag.gueltig = true) (hu : Datum.monateUntergrenze k ≤ tage) (ho : tage ≤ Datum.monateObergrenze k) :
    (LAG.Urlaub.rechnerischAbgelaufen ende stichtag k = true →
      rechnerischAbgelaufen ende (stichtag.plusTage (Datum.monateObergrenze k - Datum.monateUntergrenze k)) tage = true) ∧
    (rechnerischAbgelaufen ende stichtag tage = true →
      LAG.Urlaub.rechnerischAbgelaufen ende (stichtag.plusTage (Datum.monateObergrenze k - Datum.monateUntergrenze k)) k = true) := by
  have hab := lesarten_abstand ende k tage he he2 hu ho
  have hp := plusTage_gueltig_jahr stichtag (Datum.monateObergrenze k - Datum.monateUntergrenze k)
  have hst := Datum.toTag_plusTage stichtag (Datum.monateObergrenze k - Datum.monateUntergrenze k)
  have hk := (Datum.plusMonate_klemmt ende (24 + k) he).1
  have hkj : 2000 ≤ (ende.plusMonate (24 + k)).jahr := by simp only [Datum.plusMonate]; omega
  have hf := fristende_gueltig ende tage
  constructor
  · intro h
    have h1 := Datum.toTag_lt _ _ hk hs hkj h
    exact Datum.lt_of_toTag_lt _ _ hf.1 hp.1 hp.2 (by omega)
  · intro h
    have h1 := Datum.toTag_lt _ _ hf.1 hs hf.2 h
    exact Datum.lt_of_toTag_lt _ _ hk hp.1 hp.2 (by omega)

/-- **Befund (beidseitig, an zwei Beispielen mit zwei Monaten Karenz): Die drei Tage werden in beiden Richtungen erreicht.**
    (1) Urlaubsjahr bis 31. 12. 2026, Karenz 1. 7. bis 31. 8. 2027 (62 Tage): nach Monaten am 1. 3. 2029 verjährt, nach Tagen erst am 4. 3. 2029
    (am 3. 3. noch nicht). (2) Urlaubsjahr bis 1. 7. 2027, Karenz 1. 1. bis 28. 2. 2029 (59 Tage): nach Tagen am 30. 8. 2029 verjährt, nach
    Monaten erst am 2. 9. 2029 (am 1. 9. noch nicht). -/
theorem abstand_scharf_zwei_monate :
    (Karenzteil.ganzeMonate ⟨2027, 7, 1⟩ 2).tage = 62 ∧
    LAG.Urlaub.rechnerischAbgelaufen ⟨2026, 12, 31⟩ ⟨2029, 3, 1⟩ 2 = true ∧
    rechnerischAbgelaufen ⟨2026, 12, 31⟩ ⟨2029, 3, 3⟩ 62 = false ∧ rechnerischAbgelaufen ⟨2026, 12, 31⟩ ⟨2029, 3, 4⟩ 62 = true ∧
    (Karenzteil.ganzeMonate ⟨2029, 1, 1⟩ 2).tage = 59 ∧
    rechnerischAbgelaufen ⟨2027, 7, 1⟩ ⟨2029, 8, 30⟩ 59 = true ∧
    LAG.Urlaub.rechnerischAbgelaufen ⟨2027, 7, 1⟩ ⟨2029, 9, 1⟩ 2 = false ∧ LAG.Urlaub.rechnerischAbgelaufen ⟨2027, 7, 1⟩ ⟨2029, 9, 2⟩ 2 = true := by
  decide

/-- **Befund (scharf für `k` von 1 bis 23, in beiden Richtungen): Die Schranke von `lesarten_abstand` wird erreicht.** (1) Nach Tagen um
    `monateObergrenze k - monateUntergrenze k` später: Urlaubsjahr bis 31. 1. 2027 (die Monate verlängern um `monateUntergrenze k`), Karenz von
    `k` Monaten ab 1. 3., 1. 7. oder 1. 5. 2027, also mit Beginn innerhalb der laufenden Frist (`monateObergrenze k` Tage, wie in `Datum.monate_obergrenze_erreicht`). (2) Nach Tagen um
    ebenso viel früher: Urlaubsjahr bis 1. 3., 1. 7. oder 1. 5. 2025 (die Monate verlängern um `monateObergrenze k`), Karenz von `k` Monaten ab
    1. 2. 2026, ebenfalls mit Beginn innerhalb der laufenden Frist (`monateUntergrenze k` Tage; bei großem `k` endet sie nach dem Ende der
    unverlängerten Frist, welche Karenz zählt, entscheidet das Modell nicht, Annahme 3). Der Satz nennt die Verlängerung nach Monaten und die
    Tage der Karenz je Fall; der Abstand ist ihre Differenz. Geprüft an diesen Daten für jedes `k` (Kernel-`decide`). -/
theorem abstand_scharf :
    (∀ k ∈ [1, 3, 5, 6, 8, 10, 11, 12, 13, 15, 17, 18, 20, 22, 23],
      Datum.toTag ((⟨2027, 1, 31⟩ : Datum).plusMonate (24 + k)) =
        Datum.toTag ((⟨2027, 1, 31⟩ : Datum).plusMonate 24) + Datum.monateUntergrenze k ∧
      (Karenzteil.ganzeMonate ⟨2027, 3, 1⟩ k).tage = Datum.monateObergrenze k ∧
      Datum.toTag ((⟨2025, 3, 1⟩ : Datum).plusMonate (24 + k)) =
        Datum.toTag ((⟨2025, 3, 1⟩ : Datum).plusMonate 24) + Datum.monateObergrenze k ∧
      (Karenzteil.ganzeMonate ⟨2026, 2, 1⟩ k).tage = Datum.monateUntergrenze k) ∧
    (∀ k ∈ [2, 4, 7, 14, 16, 19],
      Datum.toTag ((⟨2027, 1, 31⟩ : Datum).plusMonate (24 + k)) =
        Datum.toTag ((⟨2027, 1, 31⟩ : Datum).plusMonate 24) + Datum.monateUntergrenze k ∧
      (Karenzteil.ganzeMonate ⟨2027, 7, 1⟩ k).tage = Datum.monateObergrenze k ∧
      Datum.toTag ((⟨2025, 7, 1⟩ : Datum).plusMonate (24 + k)) =
        Datum.toTag ((⟨2025, 7, 1⟩ : Datum).plusMonate 24) + Datum.monateObergrenze k ∧
      (Karenzteil.ganzeMonate ⟨2026, 2, 1⟩ k).tage = Datum.monateUntergrenze k) ∧
    (∀ k ∈ [9, 21],
      Datum.toTag ((⟨2027, 1, 31⟩ : Datum).plusMonate (24 + k)) =
        Datum.toTag ((⟨2027, 1, 31⟩ : Datum).plusMonate 24) + Datum.monateUntergrenze k ∧
      (Karenzteil.ganzeMonate ⟨2027, 5, 1⟩ k).tage = Datum.monateObergrenze k ∧
      Datum.toTag ((⟨2025, 5, 1⟩ : Datum).plusMonate (24 + k)) =
        Datum.toTag ((⟨2025, 5, 1⟩ : Datum).plusMonate 24) + Datum.monateObergrenze k ∧
      (Karenzteil.ganzeMonate ⟨2026, 2, 1⟩ k).tage = Datum.monateUntergrenze k) := by
  decide

/-- **Befund (§ 100 Abs 7, an einem Beispiel, für jede Zahl von Monaten): Eine Karenz, die nicht in ganzen Monaten aufgeht, kann die Rechnung
    in Monaten verfehlen; im Beispiel trifft keine Zahl von Monaten sie.** Urlaubsjahr bis 31. 12. 2026, Karenz 6. 5. 2027 bis 9. 1. 2029 (615
    Tage): Nach Tagen endet die Frist am 7. 9. 2030. Für jede Zahl `k` von Monaten endet sie in `LAG.Urlaub` an einem anderen Tag: bis 20
    Monate spätestens am 31. 8. 2030, ab 21 Monaten frühestens am 30. 9. 2030. Allgemein gilt das nicht (`monatszahl_kann_treffen`). -/
theorem keine_monatszahl_trifft (k : Nat) :
    (Karenzteil.mk ⟨2027, 5, 6⟩ ⟨2029, 1, 9⟩).tage = 615 ∧ fristende ⟨2026, 12, 31⟩ 615 = ⟨2030, 9, 7⟩ ∧
    (k ≤ 20 → Datum.toTag ((⟨2026, 12, 31⟩ : Datum).plusMonate (24 + k)) ≤ Datum.toTag (⟨2030, 8, 31⟩ : Datum)) ∧
    (21 ≤ k → Datum.toTag (⟨2030, 9, 30⟩ : Datum) ≤ Datum.toTag ((⟨2026, 12, 31⟩ : Datum).plusMonate (24 + k))) ∧
    (⟨2026, 12, 31⟩ : Datum).plusMonate (24 + k) ≠ fristende ⟨2026, 12, 31⟩ 615 := by
  have e20 : (⟨2026, 12, 31⟩ : Datum).plusMonate (24 + 20) = ⟨2030, 8, 31⟩ := by decide
  have e21 : (⟨2026, 12, 31⟩ : Datum).plusMonate (24 + 21) = ⟨2030, 9, 30⟩ := by decide
  have hu : k ≤ 20 → Datum.toTag ((⟨2026, 12, 31⟩ : Datum).plusMonate (24 + k)) ≤ Datum.toTag (⟨2030, 8, 31⟩ : Datum) := by
    intro hk
    rw [← e20]
    exact Datum.plusMonate_mono_monate ⟨2026, 12, 31⟩ (24 + k) (24 + 20) (by decide) (by decide) (by omega)
  have ho : 21 ≤ k → Datum.toTag (⟨2030, 9, 30⟩ : Datum) ≤ Datum.toTag ((⟨2026, 12, 31⟩ : Datum).plusMonate (24 + k)) := by
    intro hk
    rw [← e21]
    exact Datum.plusMonate_mono_monate ⟨2026, 12, 31⟩ (24 + 21) (24 + k) (by decide) (by decide) (by omega)
  refine ⟨by decide +kernel, by decide +kernel, hu, ho, ?_⟩
  intro h
  have ht := congrArg Datum.toTag h
  rw [toTag_fristende] at ht
  have h24 : Datum.toTag ((⟨2026, 12, 31⟩ : Datum).plusMonate 24) + 615 = Datum.toTag (⟨2030, 9, 7⟩ : Datum) := by decide
  have a : Datum.toTag (⟨2030, 8, 31⟩ : Datum) + 7 = Datum.toTag (⟨2030, 9, 7⟩ : Datum) := by decide
  have b : Datum.toTag (⟨2030, 9, 7⟩ : Datum) + 23 = Datum.toTag (⟨2030, 9, 30⟩ : Datum) := by decide
  rcases Nat.lt_or_ge k 21 with hk | hk
  · have := hu (by omega)
    omega
  · have := ho hk
    omega

/-- **Gegenstück zu `keine_monatszahl_trifft` (an einem Beispiel): Eine Karenz, die nicht in ganzen Monaten aufgeht, kann eine Zahl von Monaten
    auch genau treffen.** Urlaubsjahr bis 1. 7. 2027, Karenz 1. 2. bis 2. 4. 2028 (62 Tage; zwei ganze Monate ab 1. 2. 2028 enden am 31. 3. 2028):
    Nach Tagen und mit zwei Monaten endet die Frist am 1. 9. 2029. Das ist ein Zufall des Kalenders: Die Rechnung nach Monaten hängt nur vom
    Ende des Urlaubsjahres ab, und Juli und August 2029 haben zusammen 62 Tage; als zwei ganze Monate gerechnet hätte die Karenz 60 Tage. -/
theorem monatszahl_kann_treffen :
    (Karenzteil.mk ⟨2028, 2, 1⟩ ⟨2028, 4, 2⟩).tage = 62 ∧ Karenzteil.ganzeMonate ⟨2028, 2, 1⟩ 2 = ⟨⟨2028, 2, 1⟩, ⟨2028, 3, 31⟩⟩ ∧
    fristende ⟨2027, 7, 1⟩ 62 = ⟨2029, 9, 1⟩ ∧ (⟨2027, 7, 1⟩ : Datum).plusMonate (24 + 2) = ⟨2029, 9, 1⟩ := by
  decide +kernel

/-! ## Sicht über beide Lesarten (Paket I) -/

/-- Ist die Frist am `stichtag` rechnerisch abgelaufen, wenn die Karenz `k` ganze Monate ab `beginn` dauert (§ 100 Abs 7 LAG)? Nach beiden
    Lesarten: erste in ganzen Monaten (`LAG.Urlaub.rechnerischAbgelaufen`), zweite in Kalendertagen (`abgelaufenMitKarenz` mit
    `Karenzteil.ganzeMonate`). Der Abstand der Fristenden beträgt höchstens `monateObergrenze k - monateUntergrenze k` Tage
    (`lesarten_abstand`); nur an diesen Tagen ist das Ergebnis abhängig. -/
def abgelaufenLesarten (ende stichtag beginn : Datum) (k : Nat) : Grundlagen.Lesarten.Lesartergebnis Bool :=
  Grundlagen.Lesarten.vergleich (Urlaub.rechnerischAbgelaufen ende stichtag k)
    (abgelaufenMitKarenz ende stichtag [Karenzteil.ganzeMonate beginn k])

/-- Sicht auf ‚rechnerisch abgelaufen?‘: `ja`, wenn nach beiden Lesarten abgelaufen, `nein`, wenn nach beiden nicht, `offen`, wenn die Lesarten verschieden
    ausgehen. Ob die Verjährung ohne Hinweis des Betriebs überhaupt eintritt, ist hier wie in `LAG.Urlaub` nicht modelliert (Issue #178);
    `ja` heißt »die Frist ist abgelaufen«. -/
def abgelaufenW (ende stichtag beginn : Datum) (k : Nat) : Wertung :=
  Grundlagen.Lesarten.sichtBool (Urlaub.rechnerischAbgelaufen ende stichtag k) (abgelaufenMitKarenz ende stichtag [Karenzteil.ganzeMonate beginn k])

/-- **Satz (Sicht offen ⇔ Lesarten verschieden):** `abgelaufenW` ist genau dann `offen`, wenn die Rechnung in ganzen Monaten und die in
    Kalendertagen verschieden ausgehen. -/
theorem abgelaufenW_offen_gdw (ende stichtag beginn : Datum) (k : Nat) :
    abgelaufenW ende stichtag beginn k = .offen ↔
      Urlaub.rechnerischAbgelaufen ende stichtag k ≠ abgelaufenMitKarenz ende stichtag [Karenzteil.ganzeMonate beginn k] :=
  Grundlagen.Lesarten.sichtBool_offen_gdw _ _

/-- Beispiel zu `abgelaufenW`, jeder Ausgang (Urlaubsjahr bis 31. 12. 2026, Karenz 1. 7. bis 31. 8. 2027, zwei Monate, 62 Tage): am 28. 2. 2029
    ist nach beiden Lesarten noch nichts verjährt (`nein`), vom 1. bis zum 3. 3. 2029 nur nach Monaten (`offen`: die Frist in Tagen endet
    erst mit Ablauf des 3. 3. 2029), ab dem 4. 3. 2029 nach beiden (`ja`). -/
theorem abgelaufenW_beispiele :
    abgelaufenW ⟨2026, 12, 31⟩ ⟨2029, 2, 28⟩ ⟨2027, 7, 1⟩ 2 = .nein ∧
    abgelaufenW ⟨2026, 12, 31⟩ ⟨2029, 3, 1⟩ ⟨2027, 7, 1⟩ 2 = .offen ∧
    abgelaufenW ⟨2026, 12, 31⟩ ⟨2029, 3, 3⟩ ⟨2027, 7, 1⟩ 2 = .offen ∧
    abgelaufenW ⟨2026, 12, 31⟩ ⟨2029, 3, 4⟩ ⟨2027, 7, 1⟩ 2 = .ja ∧
    abgelaufenLesarten ⟨2026, 12, 31⟩ ⟨2029, 3, 3⟩ ⟨2027, 7, 1⟩ 2 = .abhaengig true false := by
  decide +kernel

end AustrianLawLean.LAG.UrlaubKarenz

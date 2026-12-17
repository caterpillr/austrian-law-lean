import AustrianLawLean.AHG.Haftung
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Haftentschädigung nach dem StEG 2005: Verjährung, Aufforderung, Wiederaufnahme, Rückersatz (§§ 7, 8, 9, 11, 12 StEG)

Fassung: RIS, geltende Fassung am 13. Dezember 2026, CC BY 4.0. Strafrechtliches Entschädigungsgesetz 2005 (Gesetzesnummer 20003749):
§ 7 (`NOR40057730`), § 8 (`NOR40057731`), § 9 (`NOR40057732`), § 11 (`NOR40057734`), § 12 (`NOR40057735`). Keine kundgemachte künftige Fassung gefunden.

Zitate:
* **§ 7 Satz 1:** „Hat der Bund der geschädigten Person den Schaden ersetzt, so kann er von Personen, die als seine Organe gehandelt und den Schaden vorsätzlich oder grob fahrlässig verschuldet haben, Rückersatz begehren.“
* **§ 8 Abs 1:** „Ein Ersatzanspruch nach § 1 Abs. 1 verjährt in drei Jahren nach Ablauf des Tages, an dem der geschädigten Person die anspruchsbegründenden Voraussetzungen bekannt geworden sind, keinesfalls aber vor einem Jahr nach Rechtskraft der Entscheidung oder Verfügung, aus der der Ersatzanspruch abgeleitet wird. Sind der geschädigten Person diese Voraussetzungen nicht bekannt geworden oder ist der Schaden aus einer gerichtlich strafbaren Handlung entstanden, die nur vorsätzlich begangen werden kann und mit mehr als einjähriger Freiheitsstrafe bedroht ist, so verjährt ein solcher Ersatzanspruch erst in zehn Jahren nach der Festnahme oder der Anhaltung.“
* **§ 8 Abs 2:** „Die Verjährung wird durch eine Aufforderung gemäß § 9 für die dort bestimmte Frist oder, wenn die Aufforderung innerhalb dieser Frist beantwortet wird, bis zur Zustellung der Antwort an die geschädigte Person gehemmt. Gleiches gilt bei Wiederaufnahme eines Strafverfahrens zum Nachteil der geschädigten Person (§ 11) bis zur Rechtskraft der Entscheidung im wiederaufgenommenen Strafverfahren.“
* **§ 9 Abs 1:** „Die geschädigte Person soll den Bund, vertreten durch die Finanzprokuratur, zunächst schriftlich auffordern, ihr binnen drei Monaten eine Erklärung zukommen zu lassen, ob er den Ersatzanspruch anerkennt oder ganz oder zum Teil ablehnt.“
* **§ 9 Abs 2:** „Hat die geschädigte Person den Bund zur Anerkennung eines Anspruchs nicht oder nicht hinreichend deutlich aufgefordert oder die Klage vor Ablauf der Frist von drei Monaten erhoben oder den Anspruch erst im Lauf eines Rechtsstreits geltend gemacht, so steht dem Bund, soweit er den Ersatzanspruch anerkennt oder erfüllt, für die Dauer von drei Monaten ab Geltendmachung, längstens jedoch bis zum Schluss der mündlichen Streitverhandlung, Kostenersatz nach § 45 ZPO zu.“
* **§ 11 Abs 1 Satz 1 und 3:** „Wird ein Strafverfahren zum Nachteil der geschädigten Person wiederaufgenommen, so ist die Erklärung nach § 9 Abs. 1 oder die Zahlung einer anerkannten Entschädigung bis zur rechtskräftigen Beendigung des wiederaufgenommenen Strafverfahrens aufzuschieben.“ und „Vor Eintritt der Rechtskraft der Entscheidung im wiederaufgenommenen Strafverfahren kann der Entschädigungsanspruch nicht mit Klage geltend gemacht werden.“
* **§ 11 Abs 2:** „Nach Rechtskraft der Entscheidung im wiederaufgenommenen Strafverfahren sind die nach Abs. 1 aufgeschobenen Rechtshandlungen nachzuholen, das unterbrochene Gerichtsverfahren fortzusetzen oder bereits geleistete Entschädigungen zurückzufordern, sofern die geschädigte Person diese Beträge nicht gutgläubig verbraucht hat.“
* **§ 12 Abs 2:** „Die geschädigte Person kann einen Ersatzanspruch nach § 1 Abs. 1 gegen das Organ, das ihr den Schaden zufügte, im ordentlichen Rechtsweg nicht geltend machen.“

## Rechtsprechung

Abfrage `ris.py judikatur "StEG 2005 §8"` (Justiz, 2 Rechtssätze, im RIS gelesen); zu §§ 7, 9, 11 und 12 keine eigene Abfrage (Ergebnis der Abfrage zu § 8: RS0126070 nennt auch § 9 Abs 1).
* **OGH RS0126070** (ECLI:AT:OGH0002:2010:RS0126070): »§ 8 Abs 2 StEG 2005 regelt ebenso wie § 6 Abs 1 AHG eine Fortlaufhemmung. Diese wird durch die Antwort des Bundes auf das Aufforderungsschreiben (§ 9 Abs 1 StEG 2005) nur beendet, wenn die Antwort den Ersatzanspruch eindeutig (- ganz oder teilweise -) entweder anerkennt oder ablehnt. Ein ‚unpräjudizielles‘ Vergleichsanbot ist nicht ausreichend.« Im Modell bedeutet `Verjaehrung.antwort = none` auch eine nicht eindeutige Antwort (Satz `unpraejudizielle_antwort_beendet_nicht`).
* **OGH RS0126596** (ECLI:AT:OGH0002:2010:RS0126596): »Stellt der Europäische Gerichtshof für Menschenrechte (EGMR) die Konventionswidrigkeit einer Verurteilung zu einer Freiheitsstrafe durch ein österreichisches Gericht [...] fest, ist für die Verjährung des Entschädigungsanspruchs nach § 2 Abs 1 Z 3 StEG 2005 nicht auf die Kenntnis der Entscheidung des EGMR abzustellen. Der Anspruch verjährt in der Regel in 3 Jahren nach Ablauf des Tages, an dem der Geschädigte nach Wiederaufnahme oder Erneuerung des Verfahrens Kenntnis von der nachträglichen Einstellung des Verfahrens, von seinem Freispruch oder der Verhängung einer milderen Strafe oder vorbeugenden Maßnahme erhält [...]«. Das Modell nimmt `kenntnis` als gegebenes Datum; wann die »vollständige Kenntnis« eintritt, entscheidet der Aufrufer.

## Lesarten und Anwendungen (nicht im Wortlaut)

* **Beginn und Ende der Dreijahresfrist (Anwendung, wie im AHG-Modell):** „in drei Jahren nach Ablauf des Tages“: Letzter Tag der Klage ist der Tag, der drei Jahre nach dem Tag der Kenntnis dasselbe Datum trägt (`Grundlagen.Datum.plusJahre`, Fristende nach der Rechenregel des Moduls `AHG.Haftung`).
* **Zehnjahresfrist (Lesart):** Satz 2 sagt, der Anspruch verjähre dann „erst in zehn Jahren nach der Festnahme oder der Anhaltung“. Das Modell liest „erst“ als Verlängerung: Das Fristende ist das **spätere** von dem Ende nach Satz 1 (drei Jahre ab Kenntnis, mindestens ein Jahr nach Rechtskraft) und dem Ende zehn Jahre nach der Festnahme; die Zehnjahresfrist verkürzt also nie (`zehn_jahre_nie_kuerzer`). Der Wortlaut sagt nicht, ob Satz 2 das Mindestjahr nach Rechtskraft verdrängt; ein Rechtssatz dazu wurde nicht gefunden. Der Unterschied tritt nur auf, wenn die Rechtskraft mehr als neun Jahre nach der Festnahme eintritt (`beispiel_zehn_jahre_lesart`). Ist die Kenntnis nie eingetreten, setzt der Aufrufer `kenntnis` auf den Tag der Festnahme (die drei Jahre sind dann ohne Wirkung).
* **Beginn der Zehnjahresfrist (Lesart):** „nach der Festnahme oder der Anhaltung“ liest das Modell als Tag der Festnahme oder, bei einer Anhaltung ohne vorangegangene Festnahme, als deren Beginn; ob bei lang dauernder Anhaltung deren Ende maßgeblich sein könnte, sagt der Wortlaut nicht.
* **Hemmung nur vor Fristende (Anwendung):** Das Modell lässt die Hemmung nur wirken, wenn die Aufforderung spätestens am letzten Tag der Frist ergeht (einschließlich der Verlängerung durch eine Wiederaufnahme zum Nachteil); eine bereits abgelaufene Frist wird nicht wiederbelebt (wie in `AHG.Haftung.klagefristEnde`; der Wortlaut „gehemmt“ sagt es nicht).
* **Dauer der Hemmung (Anwendung):** „für die dort bestimmte Frist“ (drei Monate nach § 9 Abs 1) rechnet das Modell mit `AHG.Haftung.aufforderungsfristEnde` (Monatsfrist ab dem Tag der Aufforderung); die Hemmung dauert bis zum Fristende oder, bei Antwort, bis zu deren Zustellung, höchstens bis zum Fristende (Wortlaut: „innerhalb dieser Frist beantwortet“).
* **Hemmung bei Wiederaufnahme (Anwendung):** Das Modell nimmt die Dauer der Hemmung als gegebene Zahl der Tage (`wiederaufnahmeTage`); wann sie beginnt, sagt § 8 Abs 2 Satz 2 nicht ausdrücklich.
* **Zusammentreffen beider Hemmungen (Lesart):** Das Modell addiert die Tage der Hemmung durch die Aufforderung und die der Wiederaufnahme; überschneiden sie sich, zählt es die gemeinsamen Tage doppelt (`klagefristEnde` ist dann eher zu spät als zu früh). Das Gesetz regelt das Zusammentreffen nicht.

## Wertungen und Offen-Ausgang (AGENTS.md 3.2)

* **„hinreichend deutlich“ (§ 9 Abs 2)** ist eine Wertung (`Aufforderung.hinreichend`, Pflichtfeld, kein Standardwert). Feststehende Gründe schlagen offen: Hat die geschädigte Person vor Ablauf der drei Monate geklagt oder den Anspruch erst im Rechtsstreit geltend gemacht, steht der Kostenersatz fest, gleich was die Wertung ist (`klage_vor_frist_entscheidet`).
* `KostenErgebnis` hat die Instanz `Verfeinerbar` (flach); `kostenersatz_monoton` und `kostenersatz_exakt` sind bewiesen.

## Befunde

* **Verjährung ist ein Fristende, nicht mehr (`verjaehrt_gdw`):** Der Anspruch ist am Tag `klage` verjährt, wenn dieser Tag nach dem Ende der Klagefrist liegt (`klagefristEnde`); am letzten Tag ist er es nicht, am Tag danach ja (`grenze_drei_jahre`).
* **Die Aufforderung verkürzt die Klagefrist nie (`aufforderung_verlaengert`)**, und bis ein Jahr nach Rechtskraft gilt der Anspruch immer als nicht verjährt, mit oder ohne Hemmung und Zehnjahresfrist (`rechtskraft_haelt_offen`); die Zehnjahresfrist kürzt nie (`zehn_jahre_nie_kuerzer`).
* **Eine eindeutige Antwort verkürzt die Hemmung, eine nicht eindeutige nicht (`unpraejudizielle_antwort_beendet_nicht`, RS0126070).**
* **Rückersatz nur bei Vorsatz oder grober Fahrlässigkeit (`rueckersatz_nur_bei_vorsatz_oder_grob`).**
* **Klage während der Wiederaufnahme (`klage_erst_nach_rechtskraft`):** Solange ein Strafverfahren zum Nachteil der geschädigten Person wiederaufgenommen und nicht rechtskräftig beendet ist, ist die Klage nicht erhebbar; die Verjährung ist währenddessen gehemmt (`wiederaufnahme_hemmt`).
* **Grenzen des Befunds:** Die Sätze gelten für die Rechenregeln des Modells (Lesarten und Anwendungen oben), nicht als Aussage über jeden Einzelfall.

## Nicht modelliert

* Die Dauer des Kostenersatzes („für die Dauer von drei Monaten ab Geltendmachung, längstens jedoch bis zum Schluss der mündlichen Streitverhandlung“), die Höhe nach § 45 ZPO, die Verfahrenshilfe (§ 9 Abs 1 Satz 2), die Verordnung nach § 9 Abs 3.
* Die Verweise des § 7 Satz 2 auf §§ 3 bis 6 Abs 2 AHG und des § 12 Abs 1 auf §§ 9, 10, 13, 14 AHG (die Rückersatzverjährung steht im `AHG.Haftung`-Modell nach § 6 Abs 2 AHG), die Zuständigkeit (§ 9 AHG), die Pflicht zur Verständigung der Finanzprokuratur (§ 11 Abs 1 Satz 2, Abs 3).
* Eine Verschiebung des Fristendes auf einen Sonntag, Feiertag oder Samstag (§ 903 ABGB): Ob sie für diese Verjährungsfrist gilt, sagen weder § 8 StEG noch die zitierten Rechtssätze; das Modell rechnet das Datum ohne Verschiebung (`klagefristEnde` ist dann in diesem Fall möglicherweise zu früh) und nimmt keine Lesart vorweg.
* Was „Verjährung“ im Streit bedeutet (Einwendung), das Verhältnis zu den allgemeinen Hemmungsgründen des ABGB, Zinsen.
* § 12 Abs 2 (kein Anspruch gegen das Organ im ordentlichen Rechtsweg) und sein Verhältnis zum Amtshaftungsgesetz (§ 1 Abs 2 StEG); § 2 Abs 2 (das schädigende Organ haftet nicht).
* Ob nach der Rechtskraft des wiederaufgenommenen Verfahrens überhaupt zurückzufordern ist (Ausgang des Verfahrens, § 11 Abs 2): `rueckforderbar` prüft nur den Verbrauch in gutem Glauben und die Verfahrenslage.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 7, 8, 9, 11, 12 StEG; OGH RS0126070, RS0126596 | `aufforderung_verlaengert`, `rechtskraft_haelt_offen`, `unpraejudizielle_antwort_beendet_nicht`, `grenze_drei_jahre`, `kostenersatz_offen_gdw`

namespace AustrianLawLean.StEG.Verfahren

open AustrianLawLean.AVG.Fristen
open AustrianLawLean.AHG.Haftung (hemmungTage aufforderungsfristEnde)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.WertungSchnittstelle
open AustrianLawLean.ABGB.Schadenersatz (Verschuldensgrad)

/-! ## Verjährung (§ 8) -/

/-- Eingaben zur Verjährung eines Ersatzanspruchs nach § 8 StEG. Alle Felder sind Pflichtfelder ohne Voreinstellung. -/
structure Verjaehrung where
  /-- Tag, an dem der geschädigten Person die anspruchsbegründenden Voraussetzungen bekannt geworden sind (Abs 1 Satz 1); sind sie nie bekannt geworden, der Tag der Festnahme (Lesart, ohne Wirkung neben der Zehnjahresfrist). -/
  kenntnis : Datum
  /-- Tag der Festnahme oder, ohne Festnahme, des Beginns der Anhaltung (Abs 1 Satz 2, Lesart zum Beginn). -/
  festnahme : Datum
  /-- Abs 1 Satz 2: Die Voraussetzungen sind der geschädigten Person nicht bekannt geworden oder der Schaden stammt aus einer nur vorsätzlich begehbaren, mit mehr als einjähriger Freiheitsstrafe bedrohten Handlung. -/
  zehnJahre : Bool
  /-- Tag der Rechtskraft der Entscheidung oder Verfügung, aus der der Ersatzanspruch abgeleitet wird, falls es eine gibt (Abs 1 Satz 1). -/
  rechtskraft : Option Datum
  /-- Tag der schriftlichen Aufforderung nach § 9 Abs 1, falls sie erging (Abs 2 Satz 1). -/
  aufforderung : Option Datum
  /-- Tag der Zustellung einer eindeutigen Antwort des Bundes innerhalb der Frist (Abs 2 Satz 1, RS0126070); `none` bei keiner oder nicht eindeutiger Antwort. -/
  antwort : Option Tag
  /-- Abs 2 Satz 2: Zahl der Tage, in denen ein Strafverfahren zum Nachteil der geschädigten Person wiederaufgenommen war (bis zur Rechtskraft), sonst 0. -/
  wiederaufnahmeTage : Nat

/-- § 8 Abs 1 (Lesart zu Satz 2): Letzter Tag der Klage ohne Hemmung. Satz 1: drei Jahre ab Kenntnis, aber nicht vor einem Jahr nach Rechtskraft (das spätere Ende);
    Satz 2 (`zehnJahre`): nicht vor zehn Jahren nach der Festnahme (das spätere Ende von beiden, siehe Lesarten oben). -/
def fristEndeOhneHemmung (v : Verjaehrung) : Nat :=
  let satz1 :=
    max (plusJahre v.kenntnis 3).toTag
      (match v.rechtskraft with
       | some r => (plusJahre r 1).toTag
       | none => 0)
  if v.zehnJahre then max satz1 (plusJahre v.festnahme 10).toTag else satz1

/-- § 8 Abs 2 (Anwendung): Zahl der Tage der Hemmung durch die Aufforderung; sie wirkt nur, wenn die Aufforderung spätestens am letzten Tag der Frist ergeht (einschließlich der Tage der Wiederaufnahme). -/
def aufforderungHemmung (v : Verjaehrung) : Nat :=
  match v.aufforderung with
  | some a => if a.toTag ≤ fristEndeOhneHemmung v + v.wiederaufnahmeTage then hemmungTage a v.antwort else 0
  | none => 0

/-- § 8 Abs 1 und 2: Letzter Tag der Klage unter Einrechnung beider Hemmungen. -/
def klagefristEnde (v : Verjaehrung) : Nat :=
  fristEndeOhneHemmung v + aufforderungHemmung v + v.wiederaufnahmeTage

/-- § 8: Der Ersatzanspruch ist verjährt, wenn der Tag der Klage nach dem Ende der Klagefrist liegt. -/
def verjaehrt (v : Verjaehrung) (klage : Tag) : Bool :=
  klagefristEnde v < klage

/-- **Satz (Verjährung genau nach dem Fristende):** Verjährt ist der Anspruch genau dann, wenn der Tag der Klage nach dem Ende der Klagefrist liegt (ausgewiesen, Definition). -/
theorem verjaehrt_gdw (v : Verjaehrung) (klage : Tag) : verjaehrt v klage = true ↔ klagefristEnde v < klage := by
  simp [verjaehrt]

/-- **Satz (Aufforderung verkürzt nie):** Eine Aufforderung verkürzt die Klagefrist nie; die Klagefrist mit Aufforderung ist mindestens so lang wie ohne. -/
theorem aufforderung_verlaengert (v : Verjaehrung) (a : Datum) :
    klagefristEnde { v with aufforderung := none } ≤ klagefristEnde { v with aufforderung := some a } := by
  simp only [klagefristEnde, aufforderungHemmung, fristEndeOhneHemmung]
  split <;> simp

/-- Mehr Tage der Wiederaufnahme verkürzen die Hemmung durch die Aufforderung nie (die Aufforderung darf dann auch später ergehen). -/
theorem aufforderungHemmung_mono (v : Verjaehrung) (n : Nat) :
    aufforderungHemmung v ≤ aufforderungHemmung { v with wiederaufnahmeTage := v.wiederaufnahmeTage + n } := by
  have hf : fristEndeOhneHemmung { v with wiederaufnahmeTage := v.wiederaufnahmeTage + n } = fristEndeOhneHemmung v := rfl
  unfold aufforderungHemmung
  cases h : v.aufforderung with
  | none => simp
  | some a =>
    show (if a.toTag ≤ fristEndeOhneHemmung v + v.wiederaufnahmeTage then hemmungTage a v.antwort else 0) ≤
      (if a.toTag ≤ fristEndeOhneHemmung v + (v.wiederaufnahmeTage + n) then hemmungTage a v.antwort else 0)
    split
    · rename_i h1
      split
      · exact Nat.le_refl _
      · rename_i h2
        exact absurd (Nat.le_trans h1 (Nat.add_le_add_left (Nat.le_add_right _ _) _)) h2
    · exact Nat.zero_le _

/-- **Satz (Wiederaufnahme hemmt):** Jeder weitere Tag, in dem ein Strafverfahren zum Nachteil wiederaufgenommen war, verlängert die Klagefrist um mindestens einen Tag. -/
theorem wiederaufnahme_hemmt (v : Verjaehrung) (n : Nat) :
    klagefristEnde v + n ≤ klagefristEnde { v with wiederaufnahmeTage := v.wiederaufnahmeTage + n } := by
  have h1 := aufforderungHemmung_mono v n
  have h2 : fristEndeOhneHemmung { v with wiederaufnahmeTage := v.wiederaufnahmeTage + n } = fristEndeOhneHemmung v := rfl
  unfold klagefristEnde
  rw [h2]
  show _ + _ + v.wiederaufnahmeTage + n ≤ _ + _ + (v.wiederaufnahmeTage + n)
  omega

/-- **Satz (Ablaufhemmung durch Rechtskraft):** Bis ein Jahr nach der Rechtskraft ist der Anspruch nie verjährt (Abs 1 Satz 1 „keinesfalls aber vor“), gleich ob die Zehnjahresfrist gilt
    und ob es Hemmungen gibt. -/
theorem rechtskraft_haelt_offen (v : Verjaehrung) (r : Datum) (klage : Nat)
    (hr : v.rechtskraft = some r) (hk : klage ≤ (plusJahre r 1).toTag) : verjaehrt v klage = false := by
  have hf : ((plusJahre r 1).toTag : Nat) ≤ fristEndeOhneHemmung v := by
    unfold fristEndeOhneHemmung
    simp only [hr]
    split
    · exact Nat.le_trans (Nat.le_max_right _ _) (Nat.le_max_left _ _)
    · exact Nat.le_max_right _ _
  have h2 : fristEndeOhneHemmung v ≤ klagefristEnde v := by unfold klagefristEnde; omega
  simp only [verjaehrt]
  rw [decide_eq_false_iff_not]
  exact Nat.not_lt.mpr (Nat.le_trans hk (Nat.le_trans hf h2))

/-- **Satz (Zehnjahresfrist verkürzt nie):** Gilt Satz 2 (`zehnJahre`), ist das Fristende nie früher als ohne. -/
theorem zehn_jahre_nie_kuerzer (v : Verjaehrung) :
    fristEndeOhneHemmung { v with zehnJahre := false } ≤ fristEndeOhneHemmung { v with zehnJahre := true } := by
  simp only [fristEndeOhneHemmung]
  simp
  omega

/-- **Satz (RS0126070):** Eine eindeutige Antwort beendet die Hemmung früher: Mit Antwort ist die Klagefrist nie länger als ohne (eine nicht eindeutige
    Antwort ist `antwort = none` und hemmt bis zum Ende der drei Monate). -/
theorem unpraejudizielle_antwort_beendet_nicht (v : Verjaehrung) (z : Tag) :
    klagefristEnde { v with antwort := some z } ≤ klagefristEnde { v with antwort := none } := by
  have hf : ∀ w, fristEndeOhneHemmung { v with antwort := w } = fristEndeOhneHemmung v := fun _ => rfl
  have h : aufforderungHemmung { v with antwort := some z } ≤ aufforderungHemmung { v with antwort := none } := by
    unfold aufforderungHemmung
    simp only [hf]
    cases v.aufforderung with
    | none => simp
    | some a =>
      simp only []
      split
      · simp only [hemmungTage]; omega
      · exact Nat.le_refl _
  unfold klagefristEnde
  exact Nat.add_le_add (Nat.add_le_add (Nat.le_of_eq ((hf _).trans (hf _).symm)) h) (Nat.le_refl _)

/-- Beispiel: Kenntnis am 10. Jänner 2026, keine Rechtskraft, keine Aufforderung. -/
def beispielVerjaehrung : Verjaehrung where
  kenntnis := ⟨2026, 1, 10⟩
  festnahme := ⟨2025, 11, 1⟩
  zehnJahre := false
  rechtskraft := none
  aufforderung := none
  antwort := none
  wiederaufnahmeTage := 0

/-- **Satz (Grenze der Dreijahresfrist, beidseitig):** Am 10. Jänner 2029 (letzter Tag) ist der Anspruch nicht verjährt, am 11. Jänner 2029 ja. -/
theorem grenze_drei_jahre :
    verjaehrt beispielVerjaehrung (tagNr 2029 1 10) = false ∧ verjaehrt beispielVerjaehrung (tagNr 2029 1 11) = true := by decide

/-- **Satz (Ablaufhemmung, Grenze):** Mit Rechtskraft am 15. März 2028 ist der Anspruch am 15. März 2029 nicht verjährt (obwohl drei Jahre ab Kenntnis am 10. Jänner 2029
    abgelaufen sind), am 16. März 2029 ja. -/
theorem grenze_rechtskraft :
    verjaehrt { beispielVerjaehrung with rechtskraft := some ⟨2028, 3, 15⟩ } (tagNr 2029 3 15) = false ∧
    verjaehrt { beispielVerjaehrung with rechtskraft := some ⟨2028, 3, 15⟩ } (tagNr 2029 3 16) = true := by decide

/-- **Satz (Zehnjahresfrist):** Mit `zehnJahre` endet die Frist am 1. November 2035, nicht am 10. Jänner 2029 (Festnahme am 1. November 2025). -/
theorem grenze_zehn_jahre :
    verjaehrt { beispielVerjaehrung with zehnJahre := true } (tagNr 2035 11 1) = false ∧
    verjaehrt { beispielVerjaehrung with zehnJahre := true } (tagNr 2035 11 2) = true := by decide

/-- **Beispiel (Lesart zu Satz 2):** Liegt die Rechtskraft am 1. Dezember 2035 mehr als neun Jahre nach der Festnahme (1. November 2025), endet die Frist nach dem Modell
    am 1. Dezember 2036 (ein Jahr nach der Rechtskraft); wer Satz 2 als eigene Frist anstelle von Satz 1 liest, käme auf den 1. November 2035. -/
theorem beispiel_zehn_jahre_lesart :
    klagefristEnde { beispielVerjaehrung with zehnJahre := true, rechtskraft := some ⟨2035, 12, 1⟩ } = tagNr 2036 12 1 ∧
    (plusJahre beispielVerjaehrung.festnahme 10).toTag = tagNr 2035 11 1 := by decide

/-- **Satz (Wiederaufnahme verlängert die Frist für die Aufforderung, Grenze):** 100 Tage Wiederaufnahme verschieben das Fristende auf den 20. April 2029; eine Aufforderung am 1. Februar 2029
    (nach dem 10. Jänner 2029, aber vor dem 20. April 2029) hemmt noch: Die Frist endet dann 89 Tage später, am 18. Juli 2029. -/
theorem beispiel_aufforderung_in_wiederaufnahme :
    verjaehrt { beispielVerjaehrung with wiederaufnahmeTage := 100, aufforderung := some ⟨2029, 2, 1⟩ } (tagNr 2029 7 18) = false ∧
    verjaehrt { beispielVerjaehrung with wiederaufnahmeTage := 100, aufforderung := some ⟨2029, 2, 1⟩ } (tagNr 2029 7 19) = true := by decide

/-- **Satz (Aufforderung, beidseitig):** Aufforderung am 1. Dezember 2028 (vor dem letzten Tag, dem 10. Jänner 2029) hemmt bis zum 1. März 2029 (drei Monate, 90 Tage):
    Die Klagefrist endet am 10. April 2029 statt am 10. Jänner 2029. Eine Antwort, die am 15. Dezember 2028 zugestellt wird, beendet die Hemmung nach 14 Tagen:
    Die Klagefrist endet dann am 24. Jänner 2029. -/
theorem beispiel_aufforderung :
    verjaehrt { beispielVerjaehrung with aufforderung := some ⟨2028, 12, 1⟩ } (tagNr 2029 4 10) = false ∧
    verjaehrt { beispielVerjaehrung with aufforderung := some ⟨2028, 12, 1⟩ } (tagNr 2029 4 11) = true ∧
    verjaehrt { beispielVerjaehrung with aufforderung := some ⟨2028, 12, 1⟩, antwort := some (tagNr 2028 12 15) } (tagNr 2029 1 24) = false ∧
    verjaehrt { beispielVerjaehrung with aufforderung := some ⟨2028, 12, 1⟩, antwort := some (tagNr 2028 12 15) } (tagNr 2029 1 25) = true := by decide

/-- **Satz (Aufforderung nach Fristende hemmt nichts, Anwendung):** Eine Aufforderung am 11. Jänner 2029, einen Tag nach dem letzten Tag, hemmt nicht. -/
theorem beispiel_aufforderung_zu_spaet :
    verjaehrt { beispielVerjaehrung with aufforderung := some ⟨2029, 1, 11⟩ } (tagNr 2029 1 11) = true := by decide

/-- **Satz (Wiederaufnahme, Grenze):** 100 Tage Wiederaufnahme verschieben das Fristende vom 10. Jänner 2029 auf den 20. April 2029. -/
theorem beispiel_wiederaufnahme :
    verjaehrt { beispielVerjaehrung with wiederaufnahmeTage := 100 } (tagNr 2029 4 20) = false ∧
    verjaehrt { beispielVerjaehrung with wiederaufnahmeTage := 100 } (tagNr 2029 4 21) = true := by decide

/-! ## Aufforderung und Kostenersatz (§ 9 Abs 2) -/

/-- Eingaben zum Kostenersatz des Bundes nach § 9 Abs 2. Alle Felder sind Pflichtfelder ohne Voreinstellung. -/
structure Aufforderung where
  /-- Die geschädigte Person hat den Bund aufgefordert, und zwar „hinreichend deutlich“ (Wertung). -/
  hinreichend : Wertung
  /-- Die Klage wurde vor Ablauf der Frist von drei Monaten erhoben. -/
  klageVorFrist : Bool
  /-- Der Anspruch wurde erst im Lauf eines Rechtsstreits geltend gemacht. -/
  erstImStreit : Bool
  /-- Der Bund erkennt den Ersatzanspruch (soweit) an oder erfüllt ihn. -/
  anerkanntOderErfuellt : Bool

/-- Ergebnis zum Kostenersatz. `offen` ist weder Kostenersatz noch kein Kostenersatz. -/
inductive KostenErgebnis where
  /-- Dem Bund steht Kostenersatz nach § 45 ZPO zu (Dauer und Höhe nicht modelliert). -/
  | kostenersatz
  /-- Kein Kostenersatz nach § 9 Abs 2. -/
  | keinKostenersatz
  /-- Nicht entschieden: „hinreichend deutlich“ ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- § 9 Abs 2: Kostenersatz steht dem Bund zu, soweit er anerkennt oder erfüllt und die Aufforderung fehlte oder nicht hinreichend deutlich war, die Klage vor Fristablauf
    erhoben wurde oder der Anspruch erst im Rechtsstreit geltend gemacht wurde. Feststehende Gründe (Klage vor der Frist, erst im Streit) schlagen die offene Wertung. -/
def kostenersatz (a : Aufforderung) : KostenErgebnis :=
  if !a.anerkanntOderErfuellt then .keinKostenersatz
  else if a.klageVorFrist || a.erstImStreit then .kostenersatz
  else match a.hinreichend with
    | .ja => .keinKostenersatz
    | .nein => .kostenersatz
    | .offen => .offen

/-- **Satz (feststehend schlägt offen):** Hat die geschädigte Person vor Ablauf der drei Monate geklagt und erkennt der Bund an, steht der Kostenersatz fest, gleich was die Wertung ist. -/
theorem klage_vor_frist_entscheidet (a : Aufforderung) (h1 : a.klageVorFrist = true) (h2 : a.anerkanntOderErfuellt = true) :
    kostenersatz a = .kostenersatz := by
  simp [kostenersatz, h1, h2]

/-- **Satz (kein Kostenersatz ohne Anerkenntnis):** Erkennt der Bund nicht an und erfüllt er nicht, gibt es keinen Kostenersatz, gleich was sonst feststeht. -/
theorem kein_kostenersatz_ohne_anerkenntnis (a : Aufforderung) (h : a.anerkanntOderErfuellt = false) :
    kostenersatz a = .keinKostenersatz := by
  simp [kostenersatz, h]

/-- **Satz (offen genau bei offener Wertung):** Das Ergebnis ist genau dann `offen`, wenn der Bund anerkennt, weder zu früh geklagt noch erst im Streit geltend gemacht wurde
    und die Wertung offen ist. -/
theorem kostenersatz_offen_gdw (a : Aufforderung) :
    kostenersatz a = .offen ↔
      (a.anerkanntOderErfuellt = true ∧ a.klageVorFrist = false ∧ a.erstImStreit = false ∧ a.hinreichend = .offen) := by
  unfold kostenersatz
  cases a.anerkanntOderErfuellt <;> cases a.klageVorFrist <;> cases a.erstImStreit <;> cases a.hinreichend <;> simp

instance : Verfeinerbar KostenErgebnis := Verfeinerbar.flach KostenErgebnis.offen

/-- **Satz (Monotonie, Schnittstelle):** Entscheidet man die Wertung „hinreichend deutlich“, verfeinert sich das Ergebnis. -/
theorem kostenersatz_monoton (a : Aufforderung) :
    Monoton (fun w : Wertung => kostenersatz { a with hinreichend := w }) := by
  intro w w' h
  have hh : w = Wertung.offen ∨ w = w' := h
  show kostenersatz { a with hinreichend := w } = .offen ∨ kostenersatz { a with hinreichend := w } = kostenersatz { a with hinreichend := w' }
  rcases hh with rfl | rfl
  · cases h1 : a.anerkanntOderErfuellt <;> cases h2 : a.klageVorFrist <;> cases h3 : a.erstImStreit <;>
      simp [kostenersatz]
  · exact Or.inr rfl

/-- **Satz (Exaktheit, Schnittstelle):** Ist das Ergebnis nicht entschieden, führen `ja` und `nein` zu verschiedenen entschiedenen Ergebnissen. -/
theorem kostenersatz_exakt (a : Aufforderung) :
    Exakt (fun w : Wertung => kostenersatz { a with hinreichend := w }) := by
  intro w hne
  have h0 : kostenersatz { a with hinreichend := w } = .offen := by
    simpa [Verfeinerbar.Entschieden, Verfeinerbar.flach] using hne
  obtain ⟨h1, h2, h3, h4⟩ := (kostenersatz_offen_gdw { a with hinreichend := w }).1 h0
  dsimp only at h1 h2 h3 h4
  subst h4
  refine ⟨.ja, .nein, Or.inl rfl, Or.inl rfl, ?_, ?_, ?_⟩ <;>
    simp [Verfeinerbar.Entschieden, Verfeinerbar.Verfeinert, kostenersatz, h1, h2, h3]

/-- **Beispiel (alle Ausgänge):** Ordentliche Aufforderung und Klage nach der Frist: kein Kostenersatz; mangelhafte Aufforderung: Kostenersatz; zu frühe Klage:
    Kostenersatz, auch bei offener Wertung; offene Wertung ohne feststehenden Grund: offen; ohne Anerkenntnis: keiner. -/
theorem beispiel_kostenersatz :
    kostenersatz ⟨.ja, false, false, true⟩ = .keinKostenersatz ∧
    kostenersatz ⟨.nein, false, false, true⟩ = .kostenersatz ∧
    kostenersatz ⟨.offen, true, false, true⟩ = .kostenersatz ∧
    kostenersatz ⟨.offen, false, true, true⟩ = .kostenersatz ∧
    kostenersatz ⟨.offen, false, false, true⟩ = .offen ∧
    kostenersatz ⟨.nein, true, true, false⟩ = .keinKostenersatz := by decide

/-! ## Wiederaufnahme zum Nachteil (§ 11) -/

/-- § 11 Abs 1 Satz 3: Die Klage ist erst nach der Rechtskraft der Entscheidung im wiederaufgenommenen Strafverfahren erhebbar, wenn ein Strafverfahren zum Nachteil
    der geschädigten Person wiederaufgenommen wurde. -/
def klageErhebbar (wiederaufgenommenZumNachteil rechtskraeftigBeendet : Bool) : Bool :=
  !wiederaufgenommenZumNachteil || rechtskraeftigBeendet

/-- **Satz (Klage erst nach Rechtskraft):** Wird das Strafverfahren zum Nachteil wiederaufgenommen und ist es nicht rechtskräftig beendet, ist die Klage nicht erhebbar; sonst ist sie es. -/
theorem klage_erst_nach_rechtskraft :
    klageErhebbar true false = false ∧ klageErhebbar true true = true ∧ klageErhebbar false false = true := by decide

/-- § 11 Abs 2 (Teil): Bereits geleistete Entschädigungen sind nach Rechtskraft der Entscheidung im wiederaufgenommenen Strafverfahren zurückzufordern, sofern die geschädigte Person sie nicht
    gutgläubig verbraucht hat. Geprüft sind nur die Verfahrenslage (zum Nachteil wiederaufgenommen und rechtskräftig beendet), die Leistung und der Verbrauch; ob der Ausgang des Verfahrens die Rückforderung
    trägt, ist nicht modelliert. -/
def rueckforderbar (wiederaufgenommenZumNachteil rechtskraeftigBeendet bereitsGeleistet gutglaeubigVerbraucht : Bool) : Bool :=
  wiederaufgenommenZumNachteil && rechtskraeftigBeendet && bereitsGeleistet && !gutglaeubigVerbraucht

/-- **Satz (Rückforderung, § 11 Abs 2, Grenzen):** Nur bei rechtskräftig beendeter Wiederaufnahme zum Nachteil und nur, was geleistet und nicht gutgläubig verbraucht wurde (notwendige Voraussetzungen;
    ob der Ausgang des Verfahrens sie trägt, bleibt offen). -/
theorem rueckforderung_grenzen :
    rueckforderbar true true true false = true ∧ rueckforderbar true true true true = false ∧
    rueckforderbar true true false false = false ∧ rueckforderbar true false true false = false ∧
    rueckforderbar false true true false = false := by decide

/-! ## Rückersatz (§ 7) -/

/-- § 7 Satz 1: Der Bund kann von seinen Organen Rückersatz begehren, wenn sie den Schaden vorsätzlich oder grob fahrlässig verschuldet haben. -/
def rueckersatzMoeglich : Verschuldensgrad → Bool
  | .vorsatz => true
  | .grob => true
  | .leicht => false
  | .keines => false

/-- **Satz (Rückersatz nur bei Vorsatz oder grober Fahrlässigkeit):** Bei leichter Fahrlässigkeit und ohne Verschulden gibt es keinen Rückersatz. -/
theorem rueckersatz_nur_bei_vorsatz_oder_grob (g : Verschuldensgrad) :
    rueckersatzMoeglich g = true ↔ (g = .vorsatz ∨ g = .grob) := by
  cases g <;> simp [rueckersatzMoeglich]

end AustrianLawLean.StEG.Verfahren

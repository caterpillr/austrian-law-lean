import AustrianLawLean.IO.Anfechtungsanspruch
import AustrianLawLean.IO.SanierungsplanVerzug

/-!
# Betrug und neue Insolvenz nach dem Sanierungsplan (§§ 158 bis 163 IO)

Fassung: RIS, Insolvenzordnung (Gesetzesnummer `10001736`), geltende Fassung am 24. Dezember 2026, CC BY 4.0. § 158 (`NOR40117991`), § 159 (`NOR40117992`), § 160 (`NOR40117993`), § 161 (`NOR40117994`), § 162 (`NOR40117995`), § 163 (`NOR40117996`).

Benachbarte Bestimmungen, hier nur als Eingabe oder Rechengröße: Frist der Anfechtung (§ 43 Abs 2) in `IO.Anfechtungsanspruch`, Wiederaufleben bei Verzug (§ 156a Abs 3) in `IO.SanierungsplanVerzug`, verbotene Sonderabsprachen (§ 150a) in `IO.SanierungsplanInhalt`, Vorstrafe vor dem Plan (§ 141 Abs 2 Z 2) in `IO.SanierungsplanAntrag`.

* **§ 158:** Wird der Schuldner wegen betrügerischer Krida verurteilt und wird das „innerhalb zweier Jahre nach der Bestätigung des Sanierungsplans rechtskräftig“, fällt der Nachlass für alle weg. Das Gericht stellt das „von Amts wegen oder auf Antrag eines Insolvenzgläubigers“ fest. Das Insolvenzverfahren geht nur auf Antrag weiter, und nur, wenn die Kosten gedeckt sind.
* **§ 159:** Daran nehmen auch Gläubiger aus der Zwischenzeit teil, die alten „mit dem noch nicht getilgten Betrag ihrer ursprünglichen Forderungen“.
* **§ 160:** Als Eintritt der Zahlungsunfähigkeit gilt „der Tag des ersten strafgerichtlichen Erkenntnisses“, „wenn nicht inzwischen Zahlungsunfähigkeit eingetreten ist“.
* **§ 161:** Kam der Plan durch Betrug oder verbotene Vorteile zustande, kann ein unbeteiligter Gläubiger „innerhalb dreier Jahre nach Eintritt der Rechtskraft der Bestätigung“ den Ausfall einklagen.
* **§ 162:** Dafür ist das Insolvenzgericht zuständig.
* **§ 163:** Kommt es sonst zu einer neuen Insolvenz, bleibt gutgläubig Erhaltenes beim Gläubiger; die alte Forderung ist im Verhältnis der bezahlten Quote getilgt.

## Rechtsprechung

Abfrage am 24. Dezember 2026 nach Norm (Justiz), IO/KO: § 158 1/1, § 159 0/3, § 160 0/0, § 161 0/2, § 162 0/0, § 163 0/0; VwGH und VfGH zur IO: je 0. Dazu Suche in den Entscheidungstexten. Das Gesetz hieß bis 30. Juni 2010 Konkursordnung (KO); Rechtssätze dazu sind so gekennzeichnet. Im Volltext gelesen: 8 Ob 65/21y, 3 Ob 208/05t, 8 Ob 65/16s, 9 ObA 50/12m, 8 Ob 50/19i, 17 Ob 12/25a, OLG Wien 3 R 44/25z, OLG Wien 4 R 137/24g.

* **OGH 8 Ob 65/21y, RS0133728** (2021): »§ 158 IO gilt auch im Zahlungsplanverfahren.« Die Lehre war gespalten.
* **OGH 3 Ob 208/05t, RS0120437** (zur KO, 2005): Auch ein Zahlungsplan kann nach § 161 für unwirksam erklärt werden, wenn sich das Vermögensverzeichnis später als unrichtig herausstellt (nebenbei gesagt); das geht nicht im Exekutionsverfahren.
* **OGH 8 Ob 65/16s** (2017): Taucht nach einem Sanierungsplan Vermögen auf, gibt es keine Nachtragsverteilung; in Betracht kommt § 161 (Nebenbemerkung, der Fall betraf einen Zahlungsplan).
* **OGH 17 Ob 12/25a** (2025), der **OLG Wien 3 R 44/25z** (2025) bestätigt: In einem neuen Insolvenzverfahren läuft für die Anfechtung eine neue Jahresfrist. Mit der Wiederaufnahme nach § 160 hat das nichts zu tun.
* **OGH 9 ObA 50/12m** (2012) und **OLG Wien 4 R 137/24g** (2024): § 163 schützt vor der Rückzahlung; die Forderung aus dem alten Plan nimmt nach § 163 Abs 2 am neuen Verfahren teil (beides nur nebenbei). **OGH 8 Ob 50/19i** (2019): Wer seinen Zahlungsplan nicht erfüllen kann, darf ein neues Verfahren ohne Sperrfrist beantragen.
* **OGH RS0065387, RS0064955** (zur KO, 1956): Der Beschluss über die Wiederaufnahme wirkt erst ab der Kundmachung. Zinsen von der ursprünglichen Forderung können begehrt werden, soweit sie nicht verjährt sind.

**Materialien** (Auslegungshilfe): ErläutRV 612 BlgNR XXIV. GP 28: Neu ist nur die Feststellung durch das Insolvenzgericht (§ 158 Abs 2); zu §§ 159 bis 161 ‚wurden lediglich terminologische Anpassungen vorgenommen‘.

## Befunde

* **Betrug kommt teurer als Zahlungsverzug** (`io_nichtig_rest`, `io_nichtig_nie_weniger`): Von 10.000 Euro mit 20 % Quote sind 1.000 bezahlt. Bei Verzug oder neuer Insolvenz bleiben 5.000 Euro offen, nach § 158 sind es 9.000.
* **Zwei verschiedene Anfangstage** (`io_nichtig_zwei_jahre`, `io_unwirksam_klage`): § 158 zählt ab der Bestätigung, § 161 ab ihrer Rechtskraft.
* **Mit der Nichtigkeit allein beginnt noch kein neues Verfahren** (`io_nichtig_wiederaufnahme`).

## Auslegung

* **Zwei Jahre** (§ 158 Abs 1): Bis zum Ende muss niemand handeln, das Strafurteil wird rechtskräftig oder nicht. Das Modell liest sie als bloßen Zeitablauf, der an einem freien Tag nicht länger wird. Die Bestätigung ist der Tag des Beschlusses.
* **Verurteilung des Geschäftsführers** (§ 158 Abs 1): § 141 Abs 3 stellt für die Vorstrafe auf die Organe einer juristischen Person ab, § 158 nennt nur den Schuldner. Eine Entscheidung fand sich nicht; Antwort `offen`.
* **Drei Jahre** (§ 161 Abs 1): eine Klagefrist; endet sie an einem Samstag, Sonntag oder Feiertag, zählt noch der nächste Werktag.
* **Hemmung der Anfechtungsfrist** (§ 160 Abs 2): Sie läuft „von der Bestätigung“ bis zur Wiederaufnahme nicht. § 43 Abs 2 hemmt schon ab der Annahme des Plans, nennt als Ende aber die Versagung. Das Modell gibt den frühesten und den spätesten möglichen letzten Tag aus.
* **Zahlungsunfähigkeit in der Zwischenzeit** (§ 160 Abs 1): Ist sie bis zur Wiederaufnahme wirklich eingetreten, gilt der wirkliche Tag, auch wenn er nach dem Strafurteil liegt. Das Urteil ersetzt nur einen Tag, den es sonst nicht gäbe.
* **Getilgter Bruchteil** (§ 163 Abs 2): Das Modell rechnet mit derselben Formel wie bei § 156a Abs 3.

## Zeitlicher Bereich

* Für diese Bestimmungen gilt der Stichtag des Plans: Antrag nach dem 30. Juni 2010 eingelangt (§ 273 Abs 5, `NOR40118062`; `IO.SanierungsplanAntrag.neuesRecht`). Die KO hatte davor im Wesentlichen gleiche Regeln. Die Funktionen kennen diesen Stichtag nicht.

## Nicht modelliert

* Bekanntmachungen und Anmerkungen (§ 158 Abs 3), Aufrechnung in der Zwischenzeit (§ 160 Abs 1), Strafrecht.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 158, 159, 160, 161, 162, 163 IO (Nichtigkeit, Wiederaufnahme, Unwirksamerklärung, neue Insolvenz), OGH 8 Ob 65/21y, 17 Ob 12/25a | `io_nichtig_zwei_jahre`, `io_nichtig_feststellung`, `io_nichtig_wiederaufnahme`, `io_nichtig_teilnahme`, `io_nichtig_rest`, `io_nichtig_nie_weniger`, `io_nichtig_pruefung`, `io_nichtig_zahlungsunfaehigkeit`, `io_nichtig_anfechtungsfrist`, `io_unwirksam_klage`, `io_unwirksam_frist`, `io_unwirksam_ausfall`, `io_plan_klage_zustaendigkeit`, `io_plan_neue_insolvenz`

namespace AustrianLawLean.IO.SanierungsplanNichtigkeit

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (argKalender Fristfunktion)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.IO.Anfechtungsanspruch (jahresfristEnde)
open AustrianLawLean.IO.SanierungsplanInhalt (quoteCent)
open AustrianLawLean.IO.SanierungsplanVerzug (restNachVerzugCent)
open AustrianLawLean.ZPO.FristenFestsetzung (befugnis)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn ausschlussWenn)

/-! ## Nichtigkeit nach einer Verurteilung (§ 158) -/

/-- Wer wegen betrügerischer Krida verurteilt wurde. -/
inductive Verurteilter where
  /-- Der Schuldner selbst. -/
  | schuldner
  /-- Ein Geschäftsführer oder anderes Organ der insolventen juristischen Person. -/
  | organ
  deriving DecidableEq, Repr

/-- § 158 Abs 1: Hebt die Verurteilung den Nachlass auf? `bestaetigung`: Tag, an dem das Gericht den Plan bestätigt hat. `rechtskraft`: Tag, an dem die Verurteilung rechtskräftig wurde, `none` ohne sie. Gilt auch beim Zahlungsplan (8 Ob 65/21y).
    * @key p158/abs1 -/
def nichtig (v : Verurteilter) (bestaetigung : Datum) (rechtskraft : Option Datum) : Wertung :=
  match rechtskraft with
  | none => .nein
  | some tag =>
    let zeit := (Wertung.ofBool (Datum.le bestaetigung tag)).und ((Fristfunktion.zeitablauf.ende (argKalender .offen) (bestaetigung.plusJahre 2).toTag).rechtzeitig tag.toTag)
    if v = .schuldner then zeit else zeit.und .offen

/-- Bestätigung am 2. Juni 2025: Eine Verurteilung, die am 2. Juni 2027 rechtskräftig wird, zählt noch, einen Tag später nicht mehr. Das gilt auch, wenn der letzte Tag ein Samstag ist (5. Juni 2027). -/
theorem io_nichtig_zwei_jahre :
    let n := nichtig .schuldner ⟨2025, 6, 2⟩
    n (some ⟨2027, 6, 2⟩) = .ja ∧ n (some ⟨2027, 6, 3⟩) = .nein ∧ n (some ⟨2025, 6, 2⟩) = .ja ∧ n (some ⟨2025, 6, 1⟩) = .nein ∧ n none = .nein ∧ nichtig .schuldner ⟨2025, 6, 5⟩ (some ⟨2027, 6, 5⟩) = .ja ∧ nichtig .schuldner ⟨2025, 6, 5⟩ (some ⟨2027, 6, 7⟩) = .nein ∧
    nichtig .organ ⟨2025, 6, 2⟩ (some ⟨2026, 6, 2⟩) = .offen ∧ nichtig .organ ⟨2025, 6, 2⟩ (some ⟨2027, 6, 3⟩) = .nein := by
  decide +kernel

/-- Wodurch das Gericht tätig wird. -/
inductive Anstoss where
  /-- Von Amts wegen. -/
  | amtswegen
  /-- Antrag eines Insolvenzgläubigers. -/
  | insolvenzglaeubiger
  /-- Antrag von jemand anderem. -/
  | anderer
  deriving DecidableEq, Repr

/-- § 158 Abs 2 Satz 1: Muss das Insolvenzgericht die Nichtigkeit feststellen?
    * @key p158/abs2/satz1
    * @nicht-modelliert p158/abs2/satz2: Bekanntmachung. -/
def feststellen (n : Wertung) : Anstoss → Ausgang
  | .amtswegen | .insolvenzglaeubiger => befugnis n
  | .anderer => .nichtGeregelt

/-- § 158 Abs 2 Satz 3: Ist das Insolvenzverfahren wieder aufzunehmen? Nur ein Insolvenzgläubiger kann das beantragen. `kostendeckend`: Es gibt genug Vermögen für die Kosten. `vorschuss`: Es wird ein angemessener Kostenvorschuss geleistet.
    * @key p158/abs2/satz3
    * @nicht-modelliert p158/abs3: Bekanntmachung und Benachrichtigungen wie bei der Eröffnung. -/
def wiederaufnehmen (n : Wertung) (a : Anstoss) (kostendeckend : Wertung) (vorschuss : Bool) : Ausgang :=
  if a = .insolvenzglaeubiger then befugnis (n.und (kostendeckend.oder (Wertung.ofBool vorschuss))) else .ausgeschlossen

/-- Feststellen muss das Gericht von sich aus. -/
theorem io_nichtig_feststellung : feststellen .ja .amtswegen = .besteht ∧ feststellen .ja .insolvenzglaeubiger = .besteht ∧ feststellen .nein .insolvenzglaeubiger = .ausgeschlossen ∧ feststellen .ja .anderer = .nichtGeregelt ∧ feststellen .offen .amtswegen = .offen := by
  decide

/-- Wieder aufgenommen wird nur auf Antrag und nur mit gedeckten Kosten. -/
theorem io_nichtig_wiederaufnahme : wiederaufnehmen .ja .insolvenzglaeubiger .ja false = .besteht ∧ wiederaufnehmen .ja .insolvenzglaeubiger .nein true = .besteht ∧ wiederaufnehmen .ja .insolvenzglaeubiger .nein false = .ausgeschlossen ∧ wiederaufnehmen .ja .amtswegen .ja true = .ausgeschlossen ∧ wiederaufnehmen .nein .insolvenzglaeubiger .ja true = .ausgeschlossen ∧ wiederaufnehmen .ja .insolvenzglaeubiger .offen false = .offen := by
  decide

/-! ## Das wieder aufgenommene Verfahren (§§ 159, 160) -/

/-- Wann ein Anspruch entstanden ist. -/
inductive Entstanden where
  /-- Alte Insolvenzforderung, für die der Plan galt. -/
  | vorDemPlan
  /-- Zwischen der Aufhebung und der Wiederaufnahme. -/
  | zwischen
  /-- Nach der Wiederaufnahme. -/
  | danach
  deriving DecidableEq, Repr

/-- § 159 Abs 1 und 2: Womit nimmt der Gläubiger am wieder aufgenommenen Verfahren teil, in Cent? `gezahlt`: was er vom Schuldner schon bekommen hat. `none`: Nach § 159 nimmt er nicht teil.
    * @key p159/abs1
    * @key p159/abs2 -/
def teilnahmeCent (forderung gezahlt : Nat) : Entstanden → Option Nat
  | .vorDemPlan | .zwischen => some (forderung - gezahlt)
  | .danach => none

/-- Wer dem Schuldner nach dem Plan noch geliefert hat, ist auch dabei. -/
theorem io_nichtig_teilnahme : teilnahmeCent 1000000 100000 .vorDemPlan = some 900000 ∧ teilnahmeCent 500000 0 .zwischen = some 500000 ∧ teilnahmeCent 500000 0 .danach = none := by
  decide

/-- 10.000 Euro, Quote 20 %, 1.000 Euro bezahlt: nach § 158 bleiben 9.000 Euro, bei Verzug oder neuer Insolvenz 5.000. Ist die Quote ganz bezahlt, bleiben 8.000 Euro oder nichts. -/
theorem io_nichtig_rest : teilnahmeCent 1000000 100000 .vorDemPlan = some 900000 ∧ restNachVerzugCent 1000000 200 100000 = 500000 ∧ teilnahmeCent 1000000 200000 .vorDemPlan = some 800000 ∧ restNachVerzugCent 1000000 200 200000 = 0 := by
  decide

/-- Bei Nichtigkeit steht dem Gläubiger nie weniger zu als bei bloßem Verzug, wie hoch Forderung, Quote und Zahlung auch sind. -/
theorem io_nichtig_nie_weniger (forderung promille gezahlt : Nat) (h : promille ≤ 1000) : restNachVerzugCent forderung promille gezahlt ≤ forderung - gezahlt := by
  unfold restNachVerzugCent
  have hq : quoteCent forderung promille ≤ forderung := by
    unfold quoteCent
    exact Nat.div_le_of_le_mul (by rw [Nat.mul_comm 1000]; exact Nat.mul_le_mul_left _ h)
  by_cases hp : quoteCent forderung promille ≤ gezahlt
  · simp [hp]
  · have hpos : 0 < quoteCent forderung promille := by omega
    have : gezahlt ≤ forderung * gezahlt / quoteCent forderung promille := by
      rw [Nat.le_div_iff_mul_le hpos, Nat.mul_comm]
      exact Nat.mul_le_mul_right _ hq
    simp only [hp, ite_false]
    omega

/-- § 159 Abs 3 Satz 2: Ist die Forderung noch einmal zu prüfen? `frueherGeprueft`: Sie wurde schon im ersten Verfahren geprüft.
    * @key p159/abs3/satz2
    * @nicht-modelliert p159/abs3/satz1: Das Verfahren wird nur wiederholt, soweit es notwendig ist; davon hängt ab, ob eine noch nicht geprüfte Forderung zu prüfen ist. -/
def neuPruefen (frueherGeprueft : Bool) : Ausgang := if frueherGeprueft then .ausgeschlossen else .nichtGeregelt

/-- Geprüft bleibt geprüft. -/
theorem io_nichtig_pruefung : neuPruefen true = .ausgeschlossen ∧ neuPruefen false = .nichtGeregelt := by
  decide

/-- § 160 Abs 1: Welcher Tag gilt für die Anfechtung von Handlungen aus der Zwischenzeit als Eintritt der Zahlungsunfähigkeit? `erstesUrteil`: Tag des ersten Strafurteils, das den Schuldner verurteilt, auch wenn es noch nicht rechtskräftig war. `inzwischen`: Tag, an dem er zwischen der Aufhebung und der Wiederaufnahme wirklich zahlungsunfähig wurde, auch nach dem Urteil; `none`, wenn das nicht geschah.
    * @key p160/abs1 -/
def zahlungsunfaehigAb (erstesUrteil : Datum) (inzwischen : Option Datum) : Datum := inzwischen.getD erstesUrteil

/-- Der wirkliche Tag geht vor, ob er vor oder nach dem Urteil liegt. -/
theorem io_nichtig_zahlungsunfaehigkeit : zahlungsunfaehigAb ⟨2027, 3, 1⟩ none = ⟨2027, 3, 1⟩ ∧ zahlungsunfaehigAb ⟨2027, 3, 1⟩ (some ⟨2026, 12, 1⟩) = ⟨2026, 12, 1⟩ ∧ zahlungsunfaehigAb ⟨2027, 3, 1⟩ (some ⟨2027, 5, 1⟩) = ⟨2027, 5, 1⟩ := by
  decide

/-- § 160 Abs 2 mit § 43 Abs 2: Frühester und spätester letzter Tag der Jahresfrist für die Anfechtung, vor der Verschiebung auf einen Werktag. `ab`: Tag, ab dem das Jahr zählt. Gehemmt ist sie von der Bestätigung (so § 160) oder schon ab der Annahme (so § 43) bis zur Wiederaufnahme.
    * @key p160/abs2 -/
def anfechtungsfristEnde (ab annahme bestaetigung wiederaufnahme : Datum) : Option (Datum × Datum) :=
  match jahresfristEnde ab (.versagt bestaetigung wiederaufnahme), jahresfristEnde ab (.versagt annahme wiederaufnahme) with
  | some (frueh, _), some (_, spaet) => some (frueh, spaet)
  | _, _ => none

/-- Eröffnung mit 1. Februar 2026, Annahme am 1. Juni, Bestätigung am 15. Juni 2026, Wiederaufnahme am 15. Juni 2027: Die Hemmung dauert 365 bis 380 Tage. Wurde der Plan erst nach Ablauf des Jahres bestätigt, hilft die Hemmung nicht mehr. -/
theorem io_nichtig_anfechtungsfrist : anfechtungsfristEnde ⟨2026, 2, 1⟩ ⟨2026, 6, 1⟩ ⟨2026, 6, 15⟩ ⟨2027, 6, 15⟩ = some (⟨2028, 2, 1⟩, ⟨2028, 2, 16⟩) ∧ anfechtungsfristEnde ⟨2026, 2, 1⟩ ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ ⟨2027, 12, 1⟩ = some (⟨2027, 2, 1⟩, ⟨2027, 2, 1⟩) := by
  decide +kernel

/-! ## Klage auf den Ausfall (§§ 161, 162) -/

/-- Wer nach § 161 klagt. -/
structure Klaeger where
  /-- Er hat am Betrug oder an der verbotenen Absprache teilgenommen. -/
  beteiligt : Wertung
  /-- Er konnte die Tatsachen im Bestätigungsverfahren ohne sein Verschulden nicht vorbringen. -/
  ohneVerschuldenGehindert : Wertung
  deriving DecidableEq, Repr

/-- Jemand, der erst später davon erfuhr. -/
def ahnungslos : Klaeger := ⟨.nein, .ja⟩

/-- § 161: Kann der Insolvenzgläubiger mit einer Klage an diesem Tag den Ausfall verlangen? `rechtskraft`: Tag, an dem die Bestätigung rechtskräftig wurde. `erschlichen`: Der Plan kam durch betrügerische Handlungen oder verbotene Vorteile für einzelne zustande. `nichtig`: Es liegt ein Fall des § 158 vor, dann gilt § 161 nicht.
    * @key p161/abs1
    * @key p161/abs2 -/
def ausfallKlagen (rechtskraft klage : Datum) (erschlichen nichtig : Wertung) (k : Klaeger) : Ausgang :=
  befugnis (((Fristfunktion.zivilrecht.ende (argKalender .offen) (rechtskraft.plusJahre 3).toTag).rechtzeitig klage.toTag).und (erschlichen.und (nichtig.nicht.und (k.beteiligt.nicht.und k.ohneVerschuldenGehindert))))

/-- Wer mitgemacht hat oder es im Verfahren hätte sagen können, geht leer aus. -/
theorem io_unwirksam_klage :
    let a := ausfallKlagen ⟨2027, 6, 1⟩ ⟨2028, 6, 1⟩
    a .ja .nein ahnungslos = .besteht ∧ a .nein .nein ahnungslos = .ausgeschlossen ∧ a .ja .ja ahnungslos = .ausgeschlossen ∧ a .ja .nein { ahnungslos with beteiligt := .ja } = .ausgeschlossen ∧ a .ja .nein { ahnungslos with ohneVerschuldenGehindert := .nein } = .ausgeschlossen ∧ a .ja .nein { ahnungslos with ohneVerschuldenGehindert := .offen } = .offen := by
  decide +kernel

/-- Rechtskraft am 13. September 2024: Die drei Jahre enden am Montag, dem 13. September 2027. Rechtskraft am 28. August 2024: Der 28. August 2027 ist ein Samstag, es zählt noch Montag, der 30. Am Karfreitag, 26. März 2027, ist offen, ob noch der Dienstag nach Ostern zählt. -/
theorem io_unwirksam_frist :
    let a := fun r k => ausfallKlagen r k .ja .nein ahnungslos
    a ⟨2024, 9, 13⟩ ⟨2027, 9, 13⟩ = .besteht ∧ a ⟨2024, 9, 13⟩ ⟨2027, 9, 14⟩ = .ausgeschlossen ∧ a ⟨2024, 8, 28⟩ ⟨2027, 8, 30⟩ = .besteht ∧ a ⟨2024, 8, 28⟩ ⟨2027, 8, 31⟩ = .ausgeschlossen ∧ a ⟨2024, 10, 26⟩ ⟨2027, 10, 27⟩ = .besteht ∧ a ⟨2024, 10, 26⟩ ⟨2027, 10, 28⟩ = .ausgeschlossen ∧ a ⟨2024, 3, 26⟩ ⟨2027, 3, 30⟩ = .offen ∧ a ⟨2024, 3, 26⟩ ⟨2027, 3, 31⟩ = .ausgeschlossen := by
  decide +kernel

/-- § 161 Abs 1: Was er als Ausfall einklagen kann, in Cent. Die Quote behält er daneben.
    * @key p161/abs1 -/
def ausfallCent (forderung promille : Nat) : Nat := forderung - quoteCent forderung promille

/-- 10.000 Euro, Quote 20 %: Der Ausfall ist 8.000 Euro. -/
theorem io_unwirksam_ausfall : ausfallCent 1000000 200 = 800000 ∧ ausfallCent 1000000 1000 = 0 := by
  decide

/-- Ansprüche rund um einen erschlichenen Plan. -/
inductive Anspruch162 where
  /-- Rückforderung nach § 150a gegen den Schuldner. -/
  | rueckforderung
  /-- Klage nach § 161 gegen den Schuldner. -/
  | ausfall
  /-- Klage gegen jemand anderen, etwa einen bevorzugten Gläubiger. -/
  | gegenDritte
  deriving DecidableEq, Repr

/-- § 162: Ist das Insolvenzgericht zuständig?
    * @key p162/t1 -/
def insolvenzgericht : Anspruch162 → Ausgang
  | .rueckforderung | .ausfall => .besteht
  | .gegenDritte => .nichtGeregelt

/-- Für Klagen gegen andere gelten die allgemeinen Regeln. -/
theorem io_plan_klage_zustaendigkeit : insolvenzgericht .rueckforderung = .besteht ∧ insolvenzgericht .ausfall = .besteht ∧ insolvenzgericht .gegenDritte = .nichtGeregelt := by
  decide

/-! ## Neue Insolvenz vor der letzten Rate (§ 163) -/

/-- § 163 Abs 1: Muss der frühere Insolvenzgläubiger zurückgeben, was er aus dem Plan bekommen hat? `erfuellt`: Der Plan war bei der neuen Eröffnung schon vollständig erfüllt. `nichtig`: Es liegt ein Fall des § 158 vor. `gutglaeubig`: Er hat es im guten Glauben bezogen. Für einen erfüllten Plan, für § 158 und für bösgläubig Bezogenes sagt die Stelle nichts.
    * @key p163/abs1 -/
def zurueckgeben (erfuellt : Bool) (nichtig gutglaeubig : Wertung) : Ausgang := ausschlussWenn ((Wertung.ofBool !erfuellt).und (nichtig.nicht.und gutglaeubig))

/-- § 163: Was der Gläubiger gutgläubig bekommen hat, behält er. Mit welchem Rest er am neuen Verfahren teilnimmt (Abs 2), rechnet `IO.SanierungsplanVerzug.restNachVerzugCent`: 10.000 Euro, Quote 3.000 Euro, davon 1.000 bezahlt: Ein Drittel ist getilgt, 6.666,67 Euro bleiben.
    * @key p163/abs2 -/
theorem io_plan_neue_insolvenz : zurueckgeben false .nein .ja = .ausgeschlossen ∧ zurueckgeben false .nein .nein = .nichtGeregelt ∧ zurueckgeben false .nein .offen = .offen ∧ zurueckgeben true .nein .ja = .nichtGeregelt ∧ zurueckgeben false .ja .ja = .nichtGeregelt ∧ restNachVerzugCent 1000000 300 100000 = 666667 ∧ restNachVerzugCent 1000000 300 300000 = 0 ∧ restNachVerzugCent 1000000 300 0 = 1000000 := by
  decide

end AustrianLawLean.IO.SanierungsplanNichtigkeit

import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Tiroler Straßengesetz: Rückübereignung, Rückerstattung und Kostenersatz (§§ 73, 74)

Fassung: RIS, Landesrecht Tirol, Stichtag 24. Dezember 2026 (CC BY 4.0), Gesetzesnummer 20000250. Geltende Dokumente: § 73 `LTI40036982`
(gültig ab 1. 6. 2015), § 74 `LTI40036983` (gültig ab 1. 1. 2015, beide LGBl. Nr. 187/2014).
Zitate (RIS, Landesrecht Tirol, Gesetzesnummer 20000250):
* **§ 73 Abs 1:** „Ein Antrag auf Rückübereignung kann innerhalb von zwei Jahren nach dem Ablauf der im Ausspruch über die Enteignung nach § 70 Abs. 2 lit. b festgesetzten Frist bzw. der im § 44 Abs. 6 festgelegten Frist für die Wirksamkeit der Straßenbaubewilligung bzw. nach der Fertigstellung des Vorhabens, längstens jedoch innerhalb von zehn Jahren nach dem rechtskräftigen Ausspruch über die Enteignung gestellt werden.“
* **§ 73 Abs 2 Satz 1:** „Rechte, die nach § 71 Abs. 4 erloschen sind, leben im Falle einer Rückübereignung nach Abs. 1 lit. a nicht wieder auf.“
* **§ 73 Abs 3 Satz 2:** „Im Fall einer Rückübereignung nach Abs. 1 lit. a sind Werterhöhungen oder Wertminderungen des Gegenstandes der Enteignung, die in der Zwischenzeit eingetreten sind und nicht auf einer Änderung der Flächenwidmung beruhen, zu berücksichtigen.“
* **§ 73 Abs 5:** „Wird dem Antrag auf Rückübereignung stattgegeben, so hat der Enteigner die Verfahrenskosten zu tragen.“
* **§ 74:** „Dem Enteigneten und dem Nebenberechtigten gebührt voller Kostenersatz, soweit der Enteignungsantrag ab- oder zurückgewiesen oder in einem nicht nur geringfügigen Umfang zurückgezogen wird. In allen anderen Fällen gebührt dem Enteigneten und dem Nebenberechtigten eine Pauschalvergütung in Höhe von 1,5 v. H. der festgesetzten Vergütung, mindestens aber von 500,– Euro und höchstens von 7.500,– Euro.“

Keine Rechtsauskunft. Siehe README.

## Rechtsprechung

VwGH-Rechtssätze, RIS-Normsuche vom 24. 12. 2026 (`LStG Tir`): § 73 3 Treffer, § 74 13 Treffer (die sechs jüngsten gesehen). OGH, VfGH und Entscheidungstexte nicht abgefragt.
* VwGH 90/06/0024, ECLI:AT:VWGH:1990:1990060024.X01: Das Vorhaben ist im Enteignungsbescheid genau zu beschreiben, weil sonst die Rückübereignung nach § 73 beeinträchtigt wäre. VwGH 92/04/0069: § 73 sieht die Rückübereignung auf Antrag des Enteigneten vor. Zu den Fristen sagen sie nichts.
* VwGH Ro 2016/06/0005, ECLI:AT:VWGH:2017:RO2016060005.J03: Aufwendungen im Verfahren über den Kostenersatz selbst sind nicht ersatzfähig. Den Umfang des vollen Ersatzes rechnet das Modell nicht.

## Fristende an freien Tagen

Die Zwei- und die Zehnjahresfrist des § 73 Abs 1 sind Erklärungsfristen (Antrag auf Rückübereignung) und materiellrechtlich, weil mit ihnen der Anspruch endet. Nach VwGH 95/18/0786 gilt für materiellrechtliche Fristen nicht § 33 Abs 2 AVG, wohl aber Art 5
EuFrÜb (`Grundlagen.Fristende`, `Regel.zivilrecht`); keine Entscheidung zu diesem Gesetz. `offen` bleiben der Karfreitag und der
24. Dezember.

## Geltungsbeginn

§ 73 ist für Aussprüche ab dem 1. 6. 2015, § 74 ab dem 1. 1. 2015 modelliert; davor sagen die Funktionen `none` (frühere Fassungen § 73 ab
1. 4. 1989 und 1. 1. 2014, § 74 vier ab 1. 4. 1989, nicht ausgewertet).

## Befunde

* **Die Zehnjahresgrenze schneidet die Zweijahresfrist ab (`zehn_jahre_kappen`):** Wird das Vorhaben erst spät fertig, kann die Frist kürzer als zwei Jahre oder schon abgelaufen sein.
* **Die Pauschale liegt zwischen 500 und 7 500 Euro (`pauschale_grenzen`).**

## Nicht modelliert

* §§ 61 bis 72 (Zulässigkeit, Vergütung, Vollzug) stehen in `AustrianLawLean.TirStrG.Enteignungsverfahren`.
* @nicht-modelliert 20000250/p73/abs4: Verweis auf den Vollzug nach § 71, nicht modelliert
* **COVID-19:** Lief die Frist über den 22. 3. bis 30. 4. 2020, antwortet das Modell in den 44 Tagen nach dem rechnerischen Ende `offen`
  (`mitHemmung`); die Rechtsfrage ist nicht geprüft.
* § 73 Abs 4 (Vollzug), § 70 Abs 2 lit b und § 44 Abs 6 (die Fristen selbst sind Eingabe); Bemessung der Wertänderungen nach § 73 Abs 3.
-/

-- Modultabelle: §§ 73, 74 Tiroler Straßengesetz (Rückübereignung binnen zwei und höchstens zehn Jahren, Rückerstattung der Vergütung, Pauschalvergütung 1,5 Prozent) | `zehn_jahre_kappen`, `pauschale_grenzen`

namespace AustrianLawLean.TirStrG.Enteignung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Regel Ende)

/-- Ab diesem Tag gilt die modellierte Fassung (1. 6. 2015, siehe `## Geltungsbeginn`). -/
def giltAb : Datum := ⟨2015, 6, 1⟩
/-- Ab diesem Tag gilt die modellierte Fassung (1. 1. 2015, siehe `## Geltungsbeginn`). -/
def giltAb74 : Datum := ⟨2015, 1, 1⟩

/-- Ist `tag` innerhalb der Frist mit dem rechnerischen Ende `ende`? Materiellrechtliche Frist, vor deren Ablauf zu handeln ist
    (siehe `## Fristende an freien Tagen`): Ein Ende an einem Samstag, Sonntag oder Feiertag rückt nach Art 5 EuFrÜb auf den nächsten
    Werktag (VwGH 95/18/0786). `offen` bleiben der Karfreitag (Notifikation offen) und der 24. Dezember (§ 33 Abs 2 AVG nennt ihn, Art 5
    nicht). -/
def bisEnde (k : Fristkalender) (ende : Datum) (tag : Datum) : Wertung :=
  if tag.jahr < 2000 then .ja -- liegt vor jedem Fristende; gerechnet wird erst ab 2000
  else (Ende.aus (Regel.zivilrecht.ende k ende.toTag).frueh (Regel.avg33.ende k ende.toTag).spaet).rechtzeitig tag.toTag

/-- Die drei Gründe des § 73 Abs 1 mit dem Tag, ab dem die Zweijahresfrist läuft. -/
inductive Grund where
  /-- Das Vorhaben wurde nicht in der Frist des § 70 Abs 2 lit b ausgeführt; `ablauf` ist deren Ende. -/
  | fristAbgelaufen (ablauf : Datum)
  /-- Die Straßenbaubewilligung ist nach § 44 Abs 6 erloschen; `erloschen` ist der Tag des Erlöschens. -/
  | bewilligungErloschen (erloschen : Datum)
  /-- Nach der Fertigstellung wurde der Gegenstand nur in geringerem Umfang benötigt. -/
  | geringererUmfang (fertigstellung : Datum)
  deriving DecidableEq, Repr

/-- Der Tag, ab dem die zwei Jahre laufen. -/
def Grund.beginn : Grund → Datum
  | .fristAbgelaufen d | .bewilligungErloschen d | .geringererUmfang d => d

/-- **COVID-Unterbrechung als offene Frage:** Lief die Frist (`beginn` bis `ende`) über den Zeitraum 22. 3. bis 30. 4. 2020, dann wird
    ein ‚verspätet‘ für die 44 Tage nach `ende` (40 Tage und Verschiebung am Ende) zu `offen`: Ob das Verwaltungsrechtliche
    COVID-19-Begleitgesetz diese Frist erfasst (Text hier nicht gelesen), entscheidet das Modell nicht. -/
def mitHemmung (beginn ende tag : Datum) (w : Wertung) : Wertung :=
  if w == .nein && beginn.le ⟨2020, 4, 30⟩ && Datum.le ⟨2020, 3, 22⟩ ende && decide (2000 ≤ tag.jahr ∧ tag.toTag ≤ ende.toTag + 44) then .offen else w

/-- **§ 73 Abs 1 Satz 2**: Ist der Antrag am `tag` rechtzeitig: binnen zwei Jahren nach dem Beginn und längstens binnen zehn Jahren
    nach dem rechtskräftigen Ausspruch (`ausspruch`). `none`, wenn der Ausspruch vor dem Geltungsbeginn der Fassung liegt. Ein Tag vor
    dem Beginn ist noch kein Antragstag („nach dem Ablauf“).
    @key 20000250/p73/abs1 -/
def antragRechtzeitig (k : Fristkalender) (grund : Grund) (ausspruch tag : Datum) : Option Wertung :=
  if ausspruch.lt giltAb then none
  else some <|
    if tag.le grund.beginn then .nein
    else Wertung.und (mitHemmung grund.beginn (grund.beginn.plusJahre 2) tag (bisEnde k (grund.beginn.plusJahre 2) tag))
      (mitHemmung ausspruch (ausspruch.plusJahre 10) tag (bisEnde k (ausspruch.plusJahre 10) tag))

/-- **§ 73 Abs 5**: Bei Stattgabe trägt der Enteigner die Verfahrenskosten. Für andere Ausgänge sagt der Absatz nichts: `none`.
    @key 20000250/p73/abs5 -/
def enteignerTraegtVerfahrenskosten (stattgegeben : Bool) : Option Bool := if stattgegeben then some true else none

/-! ## § 73 Abs 2 und 3: Erloschene Rechte und Rückerstattung der Vergütung -/

/-- Die Art der Rückübereignung nach § 73 Abs 1. -/
inductive Uebereignungsart where
  /-- lit a: Das Eigentum wird dem Enteigneten wieder eingeräumt. -/
  | eigentum
  /-- lit b: Das dem Enteigner eingeräumte Recht wird entzogen. -/
  | rechtEntzogen
  /-- lit c: Das beschränkte oder entzogene Recht wird dem Enteigneten wieder eingeräumt. -/
  | rechtWiedereingeraeumt
  deriving DecidableEq, Repr

/-- **§ 73 Abs 2 Satz 1**: Leben die nach § 71 Abs 4 erloschenen Rechte wieder auf? Bei der Rückübereignung des Eigentums (lit a) nein;
    für lit b und c sagt der Absatz nichts: `none`. `none` auch vor dem Geltungsbeginn.
    @key 20000250/p73/abs2/satz1 -/
def erloscheneRechteLebenAuf (ausspruch : Datum) : Uebereignungsart → Option Bool
  | .eigentum => if ausspruch.lt giltAb then none else some false
  | _ => none

/-- Was die Rückübereignung an Geld nach sich zieht. -/
inductive Rueckerstattung where
  /-- Kein Anspruch des Enteigners: nicht stattgegeben oder der frühere Rechtszustand nicht wiederhergestellt. -/
  | keine
  /-- Übereinkommen vor der Behörde (Betrag in Cent). -/
  | uebereinkommen (cent : Nat)
  /-- Rückerstattung der Vergütung nach § 65 Abs 1 lit a und Abs 2 lit b ohne Anpassung. -/
  | betrag (cent : Nat)
  /-- Werterhöhungen oder Wertminderungen sind zu berücksichtigen; das Gesetz nennt keine Rechenregel. `ausgang`: die empfangenen
      Vergütungen in Cent. -/
  | zuBemessen (ausgang : Nat)
  /-- Ob Wertänderungen eingetreten sind, ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- Die Angaben zu § 73 Abs 3. -/
structure Rueckfall where
  stattgegeben : Bool
  /-- Der frühere Rechtszustand ist wiederhergestellt. -/
  wiederhergestellt : Bool
  art : Uebereignungsart
  /-- Vor der Behörde abgeschlossenes und in einer Niederschrift beurkundetes Übereinkommen (Betrag in Cent). -/
  uebereinkommen : Option Nat
  /-- Vergütung nach § 65 Abs 1 lit a in Cent; bei teilweiser Aufhebung (Abs 1 ‚der betreffende Teil davon‘) der darauf
      entfallende Teil. -/
  verguetung1a : Nat
  /-- Vergütung nach § 65 Abs 2 lit b in Cent. -/
  verguetung2b : Nat
  /-- Zwischenzeitliche Werterhöhungen oder Wertminderungen, die nicht auf einer Änderung der Flächenwidmung beruhen. -/
  wertaenderung : Wertung
  /-- Das Erlöschen von Rechten hat den Verkehrswert erhöht (Abs 2 Satz 2). -/
  erhoehtDurchErloeschen : Wertung

/-- **§ 73 Abs 3**: Welcher Rückerstattungsanspruch besteht? Wertänderungen zählen nur bei der Rückübereignung des Eigentums (lit a).
    `none`: vor dem Geltungsbeginn.
    @key 20000250/p73/abs3
    @key 20000250/p73/abs2/satz2 -/
def rueckerstattung (ausspruch : Datum) (r : Rueckfall) : Option Rueckerstattung :=
  if ausspruch.lt giltAb then none
  else some <|
    if !r.stattgegeben || !r.wiederhergestellt then .keine
    else match r.uebereinkommen with
      | some c => .uebereinkommen c
      | none =>
        if r.art = .eigentum then
          match Wertung.oder r.wertaenderung r.erhoehtDurchErloeschen with
          | .ja => .zuBemessen (r.verguetung1a + r.verguetung2b)
          | .nein => .betrag (r.verguetung1a + r.verguetung2b)
          | .offen => .offen
        else .betrag (r.verguetung1a + r.verguetung2b)

/-- **Im Modell spielen Wertänderungen außerhalb der lit a keine Rolle** (Abs 3 nennt sie nur für lit a). -/
theorem wertaenderung_nur_bei_eigentum (a : Datum) (r : Rueckfall) (w1 w2 : Wertung) (h : r.art ≠ .eigentum) :
    rueckerstattung a { r with wertaenderung := w1, erhoehtDurchErloeschen := w2 } = rueckerstattung a r := by
  simp [rueckerstattung, h]

/-- Muster: Eigentum zurück, ohne Wertänderungen. -/
def musterRueckfall : Rueckfall :=
  { stattgegeben := true, wiederhergestellt := true, art := .eigentum, uebereinkommen := none, verguetung1a := 1000000,
    verguetung2b := 200000, wertaenderung := .nein, erhoehtDurchErloeschen := .nein }

example : rueckerstattung ⟨2020, 1, 1⟩ musterRueckfall = some (.betrag 1200000)
    ∧ rueckerstattung ⟨2020, 1, 1⟩ { musterRueckfall with wertaenderung := .ja } = some (.zuBemessen 1200000)
    ∧ rueckerstattung ⟨2020, 1, 1⟩ { musterRueckfall with erhoehtDurchErloeschen := .ja } = some (.zuBemessen 1200000)
    ∧ rueckerstattung ⟨2020, 1, 1⟩ { musterRueckfall with wertaenderung := .offen } = some .offen
    ∧ rueckerstattung ⟨2020, 1, 1⟩ { musterRueckfall with art := .rechtEntzogen, wertaenderung := .ja } = some (.betrag 1200000)
    ∧ rueckerstattung ⟨2020, 1, 1⟩ { musterRueckfall with uebereinkommen := some 5 } = some (.uebereinkommen 5)
    ∧ rueckerstattung ⟨2020, 1, 1⟩ { musterRueckfall with stattgegeben := false } = some .keine
    ∧ rueckerstattung ⟨2020, 1, 1⟩ { musterRueckfall with wiederhergestellt := false } = some .keine
    ∧ rueckerstattung ⟨2015, 5, 31⟩ musterRueckfall = none := by decide
example : rueckerstattung ⟨2020, 1, 1⟩ { { musterRueckfall with art := .rechtWiedereingeraeumt } with wertaenderung := .ja, erhoehtDurchErloeschen := .ja }
    = rueckerstattung ⟨2020, 1, 1⟩ { musterRueckfall with art := .rechtWiedereingeraeumt } :=
  wertaenderung_nur_bei_eigentum _ _ _ _ (by decide)
example : erloscheneRechteLebenAuf ⟨2020, 1, 1⟩ .eigentum = some false ∧ erloscheneRechteLebenAuf ⟨2020, 1, 1⟩ .rechtEntzogen = none
    ∧ erloscheneRechteLebenAuf ⟨2015, 5, 31⟩ .eigentum = none := by decide

/-- Ergebnis des Kostenersatzes nach § 74. -/
inductive Ersatz where
  /-- Voller Kostenersatz. -/
  | voll
  /-- Pauschalvergütung in Tausendstel Cent. -/
  | pauschal (milliCent : Nat)
  deriving DecidableEq, Repr

/-- **§ 74 Satz 2 und 3**: Voller Ersatz bei Ab- oder Zurückweisung oder einer nicht nur geringfügigen Zurückziehung des
    Enteignungsantrags; sonst 1,5 vH der festgesetzten Vergütung, mindestens 500 und höchstens 7 500 Euro. `none`: ob die
    Zurückziehung geringfügig ist, ist offen. Beträge in Cent, die Pauschale in Tausendstel Cent (damit 1,5 vH ohne Rundung bleibt).
    **Lesart:** „soweit“ teilt bei teilweiser Abweisung den Ersatz; das Modell rechnet nur den Fall, dass der Antrag insgesamt
    betroffen ist (`abgewiesenOderZurueckgewiesen`), Teilfälle nicht. **Lesart:** Satz 1 spricht von den Kosten der
    ‚rechtsfreundlichen Vertretung und sachverständigen Beratung‘; das Modell gibt die Pauschale des Satzes 3, ohne zu prüfen, ob
    solche Kosten entstanden sind (Gegenlesart: ohne Vertretung oder Beratung kein Ersatz).
    @key 20000250/p74 -/
def ersatz (abgewiesenOderZurueckgewiesen : Bool) (zurueckgezogenErheblich : Wertung) (verguetungCent : Nat) : Option Ersatz :=
  if abgewiesenOderZurueckgewiesen then some .voll
  else match zurueckgezogenErheblich with
    | .ja => some .voll
    | .nein => some (.pauschal (min (750000 * 1000) (max (50000 * 1000) (verguetungCent * 15))))
    | .offen => none

/-- **Die Zehnjahresgrenze kappt die Zweijahresfrist**: Liegt der Antragstag nach den zehn Jahren, ist er verspätet, auch wenn die
    zwei Jahre noch laufen. -/
theorem zehn_jahre_kappen (k : Fristkalender) (g : Grund) (a t : Datum) (h : a.lt giltAb = false)
    (h10 : mitHemmung a (a.plusJahre 10) t (bisEnde k (a.plusJahre 10) t) = .nein) (hb : t.le g.beginn = false) : antragRechtzeitig k g a t = some .nein := by
  unfold antragRechtzeitig
  simp only [h, Bool.false_eq_true, ite_false, hb, h10]
  cases mitHemmung g.beginn (g.beginn.plusJahre 2) t (bisEnde k (g.beginn.plusJahre 2) t) <;> rfl

/-- **Die Pauschale liegt nie unter 500 und nie über 7 500 Euro.** -/
theorem pauschale_grenzen (w : Wertung) (v n : Nat) (h : ersatz false w v = some (.pauschal n)) :
    50000 * 1000 ≤ n ∧ n ≤ 750000 * 1000 := by
  cases w <;> simp [ersatz] at h
  subst h; omega

/-- `ersatz` mit Stichtag: `none` vor dem Geltungsbeginn der Fassung (`giltAb74`). -/
def ersatzAm (tag : Datum) (abgewiesenOderZurueckgewiesen : Bool) (zurueckgezogenErheblich : Wertung) (verguetungCent : Nat) : Option (Option Ersatz) :=
  if tag.lt giltAb74 then none else some (ersatz abgewiesenOderZurueckgewiesen zurueckgezogenErheblich verguetungCent)

/-- Kalender ohne Feiertage für die Beispiele. -/
def beispielKalender : Fristkalender := {}

example : antragRechtzeitig beispielKalender (.fristAbgelaufen ⟨2020, 5, 4⟩) ⟨2016, 1, 1⟩ ⟨2022, 5, 4⟩ = some .ja ∧
    antragRechtzeitig beispielKalender (.fristAbgelaufen ⟨2020, 5, 4⟩) ⟨2016, 1, 1⟩ ⟨2022, 5, 5⟩ = some .nein ∧
    antragRechtzeitig beispielKalender (.fristAbgelaufen ⟨2020, 5, 4⟩) ⟨2016, 1, 1⟩ ⟨2020, 5, 4⟩ = some .nein ∧
    antragRechtzeitig beispielKalender (.geringererUmfang ⟨2025, 6, 2⟩) ⟨2016, 3, 1⟩ ⟨2026, 6, 1⟩ = some .nein ∧
    antragRechtzeitig beispielKalender (.geringererUmfang ⟨2025, 6, 2⟩) ⟨2016, 3, 1⟩ ⟨2026, 3, 3⟩ = some .offen ∧
    antragRechtzeitig beispielKalender (.bewilligungErloschen ⟨2025, 6, 2⟩) ⟨2016, 3, 1⟩ ⟨2026, 3, 2⟩ = some .ja ∧
    antragRechtzeitig beispielKalender (.fristAbgelaufen ⟨2020, 5, 4⟩) ⟨2015, 5, 31⟩ ⟨2021, 1, 1⟩ = none := by decide +kernel
example : antragRechtzeitig beispielKalender (.geringererUmfang ⟨2025, 6, 2⟩) ⟨2016, 3, 1⟩ ⟨2026, 6, 1⟩ = some .nein :=
  zehn_jahre_kappen beispielKalender _ _ _ (by decide) (by decide +kernel) (by decide)
-- Karfreitag 3. 4. 2026 (zwei Jahre ab 3. 4. 2024): am Donnerstag ja, am Dienstag nach Ostern offen, am Mittwoch nein.
open AustrianLawLean.Grundlagen.Fristende in
example : antragRechtzeitig argKalender (.fristAbgelaufen ⟨2024, 4, 3⟩) ⟨2020, 1, 2⟩ ⟨2026, 4, 2⟩ = some .ja ∧
    antragRechtzeitig argKalender (.fristAbgelaufen ⟨2024, 4, 3⟩) ⟨2020, 1, 2⟩ ⟨2026, 4, 7⟩ = some .offen ∧
    antragRechtzeitig argKalender (.fristAbgelaufen ⟨2024, 4, 3⟩) ⟨2020, 1, 2⟩ ⟨2026, 4, 8⟩ = some .nein := by decide +kernel
example : ersatz true .nein 100 = some .voll ∧ ersatz false .ja 100 = some .voll ∧ ersatz false .offen 100 = none ∧
    ersatz false .nein 100000 = some (.pauschal 50000000) ∧ ersatz false .nein 10000000 = some (.pauschal 150000000) ∧
    ersatz false .nein 100000000 = some (.pauschal 750000000) ∧ ersatzAm ⟨2014, 12, 31⟩ true .nein 1 = none ∧
    ersatzAm ⟨2015, 1, 1⟩ true .nein 1 = some (some .voll) := by decide
example : enteignerTraegtVerfahrenskosten true = some true ∧ enteignerTraegtVerfahrenskosten false = none := by decide

-- Ein Tag vor 2000 liegt vor jedem Fristende, das das Modul rechnet.
example : bisEnde beispielKalender ⟨2025, 1, 1⟩ ⟨1999, 12, 31⟩ = .ja := by decide +kernel

end AustrianLawLean.TirStrG.Enteignung

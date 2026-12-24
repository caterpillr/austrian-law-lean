import AustrianLawLean.IO.Bekanntmachung
import AustrianLawLean.ZPO.FristenFestsetzung

/-!
# Lohn und Existenzminimum im Privatkonkurs (§ 189b IO)

Fassung: RIS, Insolvenzordnung (Gesetzesnummer `10001736`), geltende Fassung am 24. Dezember 2026, CC BY 4.0. § 189b (`NOR40233196`).

Benachbarte Bestimmungen, hier nur als Eingabe oder Rechengröße: Zusammenrechnung, Erhöhung und Herabsetzung des unpfändbaren Freibetrags (§§ 292, 292a, 292b EO) in `EO.Zusammenrechnung292`, Höhe des Freibetrags in `EO.Existenzminimum`, Fristbeginn mit der Bekanntmachung (§ 257) in `IO.Bekanntmachung`, was dem Schuldner zu überlassen ist (§ 5) in `IO.WirkungEroeffnung`.

* **Abs 1:** Das Insolvenzgericht kann „auf Antrag oder von Amts wegen“ mehrere Bezüge zusammenrechnen und den unpfändbaren Freibetrag erhöhen oder herabsetzen.
* **Abs 2:** „auf Antrag“ entscheidet es, ob Unterhaltspflichten zählen und ob ein Bezug pfändbar ist.
* **Abs 3:** Entscheidungen des Exekutionsgerichts bleiben „bei Eröffnung des Insolvenzverfahrens“ wirksam. Der Gläubiger, in dessen Verfahren sie ergangen sind, und der Schuldner können sie „nur bei Änderung der Umstände“ abändern lassen.
* **Abs 4:** Der Beschluss ist „öffentlich bekanntzumachen“ und dem Arbeitgeber, dem Schuldner und dem Antragsteller zuzustellen.

## Rechtsprechung

Abfrage am 24. Dezember 2026 nach Norm (Justiz), IO: § 189b 1; VwGH und VfGH je 0. Dazu Suche in den Entscheidungstexten. Im Volltext gelesen: 8 Ob 26/25v, 8 Ob 113/23k, 8 Ob 97/12s.

* **OGH 8 Ob 26/25v, RS0135477** (2025): Der Mehraufwand muss noch nicht angefallen sein; es genügt ein konkreter Bedarf, den er sich ohne die Erhöhung nicht leisten kann. Abzuwägen ist mit den Interessen der Gläubiger. Nebenbei gesagt: Hat der Schuldner die Erhöhung schon mit den »verfahrenseinleitenden Anträgen« verlangt, »gilt« sie »für das gesamte Insolvenzverfahren ab dessen Eröffnung«. Im entschiedenen Fall kam der Antrag erst nach der Eröffnung, und einen Beginn legte der OGH nicht fest.
* **OGH 8 Ob 113/23k** (2023, zu einem Revisionsrekurs): Die 14 Tage für das Rechtsmittel beginnen am Tag nach der Bekanntmachung in der Insolvenzdatei, gleich wann der Brief kommt.
* **OGH 8 Ob 97/12s** (2013, vor § 189b): Im Schuldenregulierungsverfahren sind mehrere Bezüge auf Antrag zusammenzurechnen, »in analoger Anwendung« des § 292 EO.

**Materialien** (Auslegungshilfe): ErläutRV 770 BlgNR XXVII. GP: Die amtswegige Entscheidung ist gewollt, weil der OGH eine Zusammenrechnung ‚nur auf Antrag‘ zuließ.

## Befunde

* **Ein früher Antrag bringt Geld zurück** (`io_privat_lohn_rueckwirkung`): Wer die Erhöhung gleich mit dem Insolvenzantrag verlangt, bekommt nach einer allgemeinen Aussage des OGH den Mehrbetrag für alle Monate seit der Eröffnung.
* **Alte Entscheidungen gelten weiter** (`io_privat_lohn_abaendern`): Nur ein Gläubiger, der damals nicht beteiligt war, kann sie ohne geänderte Umstände angreifen.

## Auslegung

* **Rückwirkung der Erhöhung:** Für Anträge zu Beginn des Verfahrens folgt das Modell der Aussage in 8 Ob 26/25v, die dort nicht entscheidend war. Zu späteren Anträgen sagt der OGH nichts Bestimmtes; `erhoehungNachzahlung` gibt dann eine Spanne von nichts bis zu allen Monaten seit der Eröffnung.
* **Abänderung von Amts wegen** (Abs 3): Der Text nennt nur den Antrag, Abs 1 lässt aber Entscheidungen von Amts wegen allgemein zu: `offen`.
* **Obergrenze:** Zurück kommt höchstens, was vom Lohn abgezogen wurde.

## Zeitlicher Bereich

* § 189b gilt für Verfahren, die nach dem 30. Juni 2021 eröffnet wurden (§ 282 Abs 2, `NOR40233199`). Davor geben die Funktionen `none`; auf Antrag wurde nach 8 Ob 97/12s auch da zusammengerechnet.

## Nicht modelliert

* Die Voraussetzungen der §§ 292 bis 292b EO selbst und die freie Überzeugung nach § 273 ZPO.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 189b IO (Existenzminimum im Privatkonkurs: Zusammenrechnung, Erhöhung, Abänderung, Rekursfrist), 8 Ob 113/23k, 8 Ob 97/12s, OGH RS0135477 | `io_privat_lohn_antrag`, `io_privat_lohn_abaendern`, `io_privat_lohn_rueckwirkung`, `io_privat_lohn_rueckwirkung_grenze`, `io_privat_lohn_rekurs`

namespace AustrianLawLean.IO.PrivatinsolvenzEinkommen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.IO.Bekanntmachung (rekursRechtzeitig)
open AustrianLawLean.ZPO.FristenFestsetzung (befugnis)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-- Worüber das Gericht entscheiden soll. -/
inductive Gegenstand where
  /-- Mehrere Bezüge zusammenrechnen (Abs 1 Z 1). -/
  | zusammenrechnen
  /-- Den Freibetrag erhöhen (Abs 1 Z 2). -/
  | erhoehen
  /-- Den Freibetrag herabsetzen (Abs 1 Z 3). -/
  | herabsetzen
  /-- Ob Unterhaltspflichten zu berücksichtigen sind (Abs 2 Z 1). -/
  | unterhaltspflicht
  /-- Ob und wie weit ein Bezug pfändbar ist (Abs 2 Z 2). -/
  | pfaendbarkeit
  deriving DecidableEq, Repr

/-- § 189b Abs 1 und 2: Kann das Gericht darüber auch ohne Antrag entscheiden? `none`: Das Verfahren wurde vor dem 1. Juli 2021 eröffnet.
    * @key p189b/abs1
    * @key p189b/abs1/z1
    * @key p189b/abs1/z2
    * @key p189b/abs1/z3
    * @key p189b/abs2
    * @key p189b/abs2/z1
    * @key p189b/abs2/z2 -/
def ohneAntrag (eroeffnung : Datum) (g : Gegenstand) : Option Ausgang :=
  if Datum.lt eroeffnung ⟨2021, 7, 1⟩ then none else match g with
    | .zusammenrechnen | .erhoehen | .herabsetzen => some .besteht
    | .unterhaltspflicht | .pfaendbarkeit => some .ausgeschlossen

/-- Beim Freibetrag ja, bei Unterhaltspflichten nein. -/
theorem io_privat_lohn_antrag :
    let o := ohneAntrag ⟨2027, 3, 1⟩
    o .zusammenrechnen = some .besteht ∧ o .erhoehen = some .besteht ∧ o .herabsetzen = some .besteht ∧ o .unterhaltspflicht = some .ausgeschlossen ∧ o .pfaendbarkeit = some .ausgeschlossen ∧ ohneAntrag ⟨2021, 6, 30⟩ .erhoehen = none ∧ ohneAntrag ⟨2021, 7, 1⟩ .erhoehen = some .besteht := by
  decide

/-- Wer eine Entscheidung des Exekutionsgerichts abändern lassen will. -/
inductive Antragsteller where
  /-- Der Schuldner. -/
  | schuldner
  /-- Der Gläubiger, in dessen Exekutionsverfahren sie ergangen ist. -/
  | damaligerGlaeubiger
  /-- Ein anderer Gläubiger. -/
  | andererGlaeubiger
  /-- Niemand; das Gericht will es von sich aus tun. -/
  | niemand
  deriving DecidableEq, Repr

/-- § 189b Abs 3: Kann das Insolvenzgericht die alte Entscheidung abändern? Bis dahin bleibt sie wirksam. `geaendert`: Die Umstände haben sich seither geändert. `none`: Das Verfahren wurde vor dem 1. Juli 2021 eröffnet.
    * @key p189b/abs3/satz1
    * @key p189b/abs3/satz2 -/
def abaendern (eroeffnung : Datum) (geaendert : Wertung) (a : Antragsteller) : Option Ausgang :=
  if Datum.lt eroeffnung ⟨2021, 7, 1⟩ then none else some (match a with
    | .schuldner | .damaligerGlaeubiger => befugnis geaendert
    | .andererGlaeubiger => .besteht
    | .niemand => .offen)

/-- Wer schon beteiligt war, braucht neue Umstände, etwa ein Kind oder eine Krankheit. -/
theorem io_privat_lohn_abaendern :
    let a := abaendern ⟨2027, 3, 1⟩
    a .nein .schuldner = some .ausgeschlossen ∧ a .ja .schuldner = some .besteht ∧ a .nein .damaligerGlaeubiger = some .ausgeschlossen ∧ a .offen .damaligerGlaeubiger = some .offen ∧ a .nein .andererGlaeubiger = some .besteht ∧ a .ja .niemand = some .offen ∧ abaendern ⟨2021, 6, 30⟩ .ja .schuldner = none ∧ abaendern ⟨2021, 7, 1⟩ .ja .schuldner = some .besteht := by
  decide

/-- RS0135477 (nicht tragend): Was bekommt der Schuldner für die Monate seit der Eröffnung zurück, wenn der Freibetrag erhöht wird, in Cent, mindestens und höchstens? `mitEroeffnungsantrag`: Er hat die Erhöhung gleich mit den Anträgen zu Beginn verlangt. `monate`: volle Monate von der Eröffnung bis zum Beschluss. `erhoehung`, `abgezogen`: je Monat. -/
def erhoehungNachzahlung (mitEroeffnungsantrag : Bool) (monate erhoehung abgezogen : Nat) : Nat × Nat :=
  let alles := monate * min erhoehung abgezogen
  (if mitEroeffnungsantrag then alles else 0, alles)

/-- 120 Euro mehr im Monat, 200 Euro wurden abgezogen, sechs Monate: 720 Euro. Wurde erst später beantragt, ist es nicht geklärt. -/
theorem io_privat_lohn_rueckwirkung :
    erhoehungNachzahlung true 6 12000 20000 = (72000, 72000) ∧ erhoehungNachzahlung false 6 12000 20000 = (0, 72000) ∧ erhoehungNachzahlung true 6 12000 5000 = (30000, 30000) ∧ erhoehungNachzahlung true 0 12000 20000 = (0, 0) := by
  decide

/-- Nie kommt mehr zurück, als abgezogen wurde. -/
theorem io_privat_lohn_rueckwirkung_grenze (b : Bool) (m e a : Nat) : (erhoehungNachzahlung b m e a).1 ≤ (erhoehungNachzahlung b m e a).2 ∧ (erhoehungNachzahlung b m e a).2 ≤ m * a := by
  refine ⟨?_, Nat.mul_le_mul_left _ (Nat.min_le_right _ _)⟩
  cases b <;> simp [erhoehungNachzahlung]

/-- 8 Ob 113/23k: Bekannt gemacht am 19. September 2023. Ein Revisionsrekurs am 3. Oktober ist rechtzeitig, einer am 4. nicht mehr, auch wenn der Brief später kam. Für den Rekurs gilt dieselbe Frist.
    * @nicht-modelliert p189b/abs4: Bekanntmachung und Zustellung des Beschlusses; gerechnet wird nur, wann die Frist für das Rechtsmittel endet. -/
theorem io_privat_lohn_rekurs :
    rekursRechtzeitig true (some ⟨2023, 9, 19⟩) (some ⟨2023, 9, 22⟩) ⟨2023, 10, 3⟩ = true ∧ rekursRechtzeitig true (some ⟨2023, 9, 19⟩) (some ⟨2023, 9, 22⟩) ⟨2023, 10, 4⟩ = false := by
  decide +kernel

end AustrianLawLean.IO.PrivatinsolvenzEinkommen

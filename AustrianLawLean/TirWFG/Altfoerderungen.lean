import AustrianLawLean.TirWFG.Eigentum

/-!
# Tiroler Wohnbauförderungsgesetz 1991: was für Förderungen nach früheren Gesetzen gilt (§ 45 TWFG 1991)

Fassung: RIS, Landesrecht Tirol, Wohnbauförderungsgesetz 1991 (Gesetzesnummer 20000205), Fassung vom 28. Dezember 2026:
§ 45 (`LTI40040209`, in Kraft seit 1. Oktober 2017). Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Zitate (wörtlich, Auszüge in „…“):
* **Abs 1:** Die früheren Vorschriften sind „mit Ausnahme der Bestimmungen über Eigenmittelersatzdarlehen – weiterhin anzuwenden. Anstelle der
  Bestimmungen über die Wohnbeihilfe sowie der Bestimmungen über die Kosten der Erhaltung gelten jedoch die §§ 11 sowie 27 Abs. 1 lit. d
  dieses Gesetzes.“
* **Abs 2 Satz 2:** „Wurde nach diesen Gesetzen neben dem Förderungskredit auch ein Eigenmittelersatzdarlehen gewährt, so darf die Einwilligung
  zur Löschung des Veräußerungsverbotes erst erteilt werden, wenn das Eigenmittelersatzdarlehen zur Gänze zurückgezahlt ist.“
* **Abs 3:** „sofern keine Änderung in den ursprünglichen Voraussetzungen für die Gewährung der Förderung eingetreten ist, mindestens die in
  Aussicht gestellte Förderung zu gewähren.“
* **Abs 8 (Auszug):** „einen jährlichen Verwaltungskostenbeitrag von 1 v.H. des ursprünglichen Kreditbetrages zu leisten. Neue Förderungen aus
  dem Tiroler Landeswohnbaufonds dürfen nicht mehr gewährt werden.“

## Geltungsbeginn

Die Funktionen, die den Tag der Beurteilung nehmen, antworten vor dem 1. Oktober 2017 (Fassung `LTI40040209`) mit `none`. Das Gesetz selbst
ist am 1. Oktober 1991 in Kraft getreten (`inkrafttreten`); auf diesen Tag stellt Abs 3 ab. Die Fassung vom 30. September 2017 weicht nur in einer zitierten Fundstelle ab.

## Rechtsprechung

Abgefragt am 28. Dezember 2026 (RIS): VwGH ‚Wohnbauförderungsgesetz Tirol Eigenmittelersatzdarlehen‘ und ‚Eigenmittelersatzdarlehen Tirol‘ (drei
Treffer, keiner zum TWFG 1991), Justiz ‚Eigenmittelersatzdarlehen‘ (21 Treffer, die zehn neuesten gelesen) und ‚Wohnbauförderung Tirol
Veräußerungsverbot‘ (sechs Treffer, alle gelesen), VwGH und LVwG ‚Wohnbauförderungsbeirat‘ (kein Treffer). Die Volltexte sind nach den
Suchworten durchgesehen; keiner wendet § 45 an. Das OLG Innsbruck (17. April 2025, 1 R 7/25a, ECLI:AT:OLG0819:2025:00100R00007.25A.0417.000,
zweite Instanz) stützt sich auf § 25 TWFG 1991: Nach acht Jahren und voller Rückzahlung muss das Land die Löschung des Veräußerungsverbotes
bewilligen (vgl. `Eigentum.loeschungsAnspruch`).
Norm-Abfragen ‚TWFG 1991 §6‘, ‚§12‘, ‚§45‘ und ‚WohnbauförderungsG Tir 1991‘ (VwGH, Justiz): kein Treffer. Volltext VwGH ‚Tiroler
Wohnbauförderungsgesetz 1991‘: neun Treffer, keiner legt eine der hier modellierten Bestimmungen aus. Nach VwGH 9. Juni 1994, 94/06/0100
(Beschluss), werden Förderungen nach diesem Gesetz nicht in der Hoheitsverwaltung gewährt; das Modell verschiebt Fristen daher nach der
Zivilrechtsregel, nicht nach dem AVG.

## Lesarten

* **Abs 1 und Abs 9 nebeneinander:** Abs 9 ordnet die dort genannten Bestimmungen „auch“ für frühere Förderungen an. Für sie antwortet das
  Modell mit diesem Gesetz, auch wenn Abs 1 sonst das frühere Recht weitergelten lässt. Für §§ 11 und 27 Abs 1 lit d sagt Abs 1 das selbst.
* **Abs 4 (Gesetz 1954):** Welche Vorschriften weiter gelten, ergibt sich erst aus § 36 Abs 1 lit c WBFG 1968; das Modell antwortet dort
  `ungeklaert`, wo nicht Abs 5 oder Abs 9 das neue Gesetz anordnen.
* **Die Listen sind verschieden:** Abs 1 nennt die Gesetze 1968, 1984, Wohnungsverbesserung, Wohnhaussanierung und Stadterneuerung, Abs 9 die
  Gesetze 1954, 1968, 1984, Wohnhaussanierung und Landeswohnbaufonds. Wo ein Gesetz nur in einer Liste steht, gilt nur diese Anordnung.
* **Abs 3 „mindestens die in Aussicht gestellte Förderung“:** eine Untergrenze, keine Höhe. Sie setzt voraus, dass sich nichts geändert hat;
  ist das offen, ist die Untergrenze offen.
* **Abs 8 „höchstens 2 v.H. verzinsten“:** zwei Prozent genau sind erfasst.

## Befunde

* **Beim Eigenmittelersatzdarlehen hält die Löschung an, auch wenn § 25 Abs 5 nicht gilt** (`loeschung_emd_offen`): Für Förderungen nach den
  Gesetzen 1968 und 1984 sagt `Eigentum.loeschungsAnspruch` nichts (`none`), Abs 2 verbietet aber die Einwilligung, solange das Darlehen nicht
  zur Gänze zurückgezahlt ist.

## Nicht modelliert

* Der Inhalt der früheren Gesetze selbst (Abs 1, 4 und 8): Das Modell sagt nur, welches Recht gilt.
* Abs 2 Satz 1 (§ 2 Abs 2 „kann“ bei der Endabrechnung), Abs 6 (Organe), Abs 7 (Auflösung eines Fonds), Abs 11 (Verweisungen).
* Abs 5 Satz 3 (schrittweise Verringerung alter Wohnbeihilfen für Eigenheime): ohne Stufen und Frist.
* Abs 8: der Rest zur Geschäftsführung und zur Überweisung an das Land.
* Abs 9 Satz 2 (Eintritt in eine alte Förderung im Ausmaß der nach diesem Gesetz zulässigen Förderung): die zulässige Förderung ist Sache der
  Richtlinien.
* @nicht-modelliert 20000205/p45/abs2/satz1: § 2 Abs 2 „kann“ bei der Endabrechnung angewendet werden; Ermessen.
* @nicht-modelliert 20000205/p45/abs5/satz3: schrittweise Verringerung alter Wohnbeihilfen ohne Stufen und Frist.
* @nicht-modelliert 20000205/p45/abs6: Fortbestellung von Organen des Jahres 1991.
* @nicht-modelliert 20000205/p45/abs7: Auflösung eines Fonds.
* @nicht-modelliert 20000205/p45/abs11: Verweisungen in anderen Gesetzen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 45 Abs 1 bis 5, 8, 9 TWFG 1991 | `regelQuelle`, `loeschungAlt`, `verwaltungskostenbeitrag`

namespace AustrianLawLean.TirWFG.Altfoerderungen

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.TirWFG.Kuendigung (Recht)

/-- Inkrafttreten des TWFG 1991. -/
def inkrafttreten : Datum := ⟨1991, 10, 1⟩

/-- Beginn der geltenden Fassung des § 45 (`LTI40040209`). -/
def fassung45 : Datum := ⟨2017, 10, 1⟩

/-- Die in § 45 genannten früheren Förderungsgrundlagen. -/
inductive Gesetz where
  | wfg1954
  | wfg1968
  | wfg1984
  /-- Wohnungsverbesserungsgesetz. -/
  | wohnungsverbesserung
  /-- Wohnhaussanierungsgesetz. -/
  | wohnhaussanierung
  /-- Bundesgesetz zur Förderung der Erhaltung und Verbesserung von Wohnhäusern sowie der Stadterneuerung. -/
  | stadterneuerung
  /-- Gesetz über die Errichtung eines Tiroler Landeswohnbaufonds. -/
  | landeswohnbaufonds
  deriving DecidableEq, Repr

/-- Abs 1: Gesetze, deren Vorschriften nach schriftlicher Zusicherung weiter gelten. -/
def inAbs1 : Gesetz → Bool
  | .wfg1968 | .wfg1984 | .wohnungsverbesserung | .wohnhaussanierung | .stadterneuerung => true
  | _ => false

/-- Abs 9 Satz 1: Gesetze, für deren Förderungen die aufgezählten Bestimmungen auch gelten. -/
def inAbs9 : Gesetz → Bool
  | .wfg1954 | .wfg1968 | .wfg1984 | .wohnhaussanierung | .landeswohnbaufonds => true
  | _ => false

/-- Die Bestimmung, nach der gefragt wird. -/
inductive Bestimmung where
  /-- Wohnbeihilfe (§ 11). -/
  | wohnbeihilfe
  /-- Kosten der Erhaltung (§ 27 Abs 1 lit d). -/
  | erhaltungskosten
  /-- Eigenmittelersatzdarlehen. -/
  | eigenmittelersatz
  /-- § 2 Abs 2, Abs 6 letzter Satz oder Abs 11. -/
  | par2
  /-- § 5 Abs 2, § 9 Abs 1 lit a, § 12 Abs 3, § 17 Abs 6, § 18, § 20 Abs 9. -/
  | par5_9_12_17_18_20
  /-- § 22 Abs 3 und 4 (Vorrang und Entfall der Sicherstellung). -/
  | sicherstellung22
  /-- § 23 Abs 4 bis 6. -/
  | par23Abs4bis6
  /-- § 23 Abs 1 bis 3 (Kündigungsgründe). -/
  | par23Abs1bis3
  /-- § 25 Abs 2 bis 4. -/
  | par25Abs2bis4
  /-- § 25 Abs 5. -/
  | par25Abs5
  /-- § 27 Abs 3, 5, 6 und 7. -/
  | par27Abs3bis7
  /-- § 30 oder § 31. -/
  | par30oder31
  deriving DecidableEq, Repr

/-- Abs 5: Gesetze, für deren noch bestehende Förderungen das Land Beihilfen in sinngemäßer Anwendung dieses Gesetzes gewährt. -/
def inAbs5 : Gesetz → Bool
  | .wfg1954 | .wfg1968 | .wfg1984 | .wohnungsverbesserung | .wohnhaussanierung => true
  | _ => false

/-- Nennt Abs 9 Satz 1 die Bestimmung? -/
def abs9Liste : Bestimmung → Bool
  | .par2 | .par5_9_12_17_18_20 | .sicherstellung22 | .par23Abs4bis6 | .par25Abs2bis4 | .par27Abs3bis7 | .par30oder31
  | .erhaltungskosten => true
  | _ => false

/-- Welches Recht gilt. -/
inductive Quelle where
  /-- Die Bestimmung dieses Gesetzes. -/
  | dieses
  /-- Die früheren Vorschriften gelten weiter. -/
  | frueher
  /-- § 45 ordnet für diese Förderung nichts an. -/
  | nichtGeregelt
  /-- Abs 4 lässt für das Gesetz 1954 nur bestimmte Vorschriften (§ 36 Abs 1 lit c WBFG 1968) weiter gelten; welche Fragen sie betreffen,
      sagt dieses Gesetz nicht. -/
  | ungeklaert
  deriving DecidableEq, Repr

/-- § 45 Abs 1, 4, 5, 8 und 9: Nach welchem Recht ist die Frage für eine Förderung nach einem früheren Gesetz zu beurteilen? `zugesichert`:
    Vor dem 1. Oktober 1991 wurde eine schriftliche Zusicherung erteilt (Abs 1, 4) bzw. eine Förderung gewährt (Abs 5, 8, 9).
    @key 20000205/p45/abs1
    @key 20000205/p45/abs5/satz1
    @key 20000205/p45/abs9/satz1 -/
def regelQuelle (heute : Datum) (g : Gesetz) (zugesichert : Bool) (b : Bestimmung) : Option Quelle :=
  if Datum.lt heute fassung45 then none
  else some <|
    if !zugesichert then .nichtGeregelt
    else if inAbs9 g && abs9Liste b then .dieses
    else if inAbs5 g && b = .wohnbeihilfe then .dieses
    else if inAbs1 g && (b = .wohnbeihilfe || b = .erhaltungskosten) then .dieses
    else if g = .landeswohnbaufonds then .frueher
    else if g = .wfg1954 then .ungeklaert
    else if b = .eigenmittelersatz then .nichtGeregelt
    else if inAbs1 g then .frueher
    else .nichtGeregelt

/-- § 45 Abs 2 Satz 2 und § 33 Abs 2: die Einwilligung zur Löschung des Veräußerungsverbotes bei einer Förderung nach den
    Gesetzen 1968 oder 1984. Solange ein Eigenmittelersatzdarlehen offen ist, steht `nein` fest; sonst gilt, was
    `Eigentum.loeschungsAnspruch` für frühere Förderungen sagt. `none` für andere Gesetze.
    @key 20000205/p45/abs2/satz2 -/
def loeschungAlt (heute : Datum) (g : Gesetz) (emdGewaehrt emdZurGaenzeZurueck : Bool) (l : Eigentum.Loeschung) : Option Wertung :=
  if Datum.lt heute fassung45 || !(g = .wfg1968 || g = .wfg1984) then none
  else if emdGewaehrt && !emdZurGaenzeZurueck then some .nein
  else Eigentum.loeschungsAnspruch .frueher heute l

/-- § 45 Abs 3 Satz 1: Untergrenze der Förderung (Cent) für ein vor dem 1. Oktober 1991 nach den Gesetzen 1984 oder Wohnhaussanierung in
    Aussicht gestelltes Vorhaben. `none`, wenn Abs 3 nichts gewährleistet; `some (w, betrag)`: die Untergrenze gilt nach `w`.
    @key 20000205/p45/abs3 -/
def mindestFoerderung (heute : Datum) (g : Gesetz) (inAussichtGestelltAm : Datum) (unveraendert : Wertung) (betragCent : Nat) :
    Option (Wertung × Nat) :=
  if Datum.lt heute fassung45 || !(g = .wfg1984 || g = .wohnhaussanierung) || !Datum.lt inAussichtGestelltAm inkrafttreten
      || unveraendert = .nein then none
  else some (unveraendert, betragCent)

/-- § 45 Abs 3 Satz 2: Nimmt Abs 3 das Vorhaben von der Mindestnutzfläche des § 2 Abs 2 aus? (`false` sagt nicht, dass sie gilt: § 2 Abs 2
    hat eigene Ausnahmen.)
    @key 20000205/p45/abs3 -/
def mindestflaecheAusgenommen (heute baubewilligtAm : Datum) : Option Bool :=
  if Datum.lt heute fassung45 then none else some (Datum.lt baubewilligtAm inkrafttreten)

/-- § 45 Abs 4: Für Zusicherungen nach dem Gesetz 1954 gelten die dort genannten Vorschriften dieses alten Gesetzes weiter.
    @key 20000205/p45/abs4 -/
def quelle1954 (heute : Datum) (schriftlicheZusicherung : Bool) : Option Quelle :=
  if Datum.lt heute fassung45 then none else some (if schriftlicheZusicherung then .frueher else .nichtGeregelt)

/-- § 45 Abs 5 Satz 2: Bei Beihilfen für Wohnungen mit alter Bundesförderung zählt auch das Eigenmittelersatzdarlehen zum Wohnungsaufwand.
    @key 20000205/p45/abs5/satz2 -/
def wohnungsaufwandCent (heute : Datum) (sonstigerAufwandCent emdBelastungCent : Nat) : Option Nat :=
  if Datum.lt heute fassung45 then none else some (sonstigerAufwandCent + emdBelastungCent)

/-- § 45 Abs 8: Jährlicher Verwaltungskostenbeitrag in Cent für einen Kredit aus dem Landeswohnbaufonds (Zinssatz in Tausendstel-Prozent).
    Er trifft nur unverzinsliche und höchstens mit 2 v.H. verzinste Kredite; sonst nennt Abs 8 keinen (`none`).
    @key 20000205/p45/abs8 -/
def verwaltungskostenbeitrag (heute : Datum) (ursprungCent : Nat) (zinsTausendstel : Nat) : Option Rat :=
  if Datum.lt heute fassung45 || decide (2000 < zinsTausendstel) then none else some ((ursprungCent : Rat) / 100)

/-- § 45 Abs 8: Dürfen aus dem Landeswohnbaufonds noch neue Förderungen gewährt werden? -/
def neueFondsFoerderung (heute : Datum) : Option Bool :=
  if Datum.lt heute fassung45 then none else some false

/-- § 45 Abs 10 steht in `Eigentum.nachlassZuBeruecksichtigen`. -/
example : Eigentum.nachlassZuBeruecksichtigen ⟨2016, 3, 1⟩ ⟨2026, 3, 1⟩ false = true := by decide

/-! ## Beispiele und Sätze -/

def heute2026 : Datum := ⟨2026, 12, 28⟩

/-- Kein früheres Gesetz bekommt die Kündigungsgründe des § 23 Abs 1 bis 3 über § 45. -/
theorem kuendigungsgruende_nie_dieses (g : Gesetz) (z : Bool) : regelQuelle heute2026 g z .par23Abs1bis3 ≠ some .dieses := by
  cases g <;> cases z <;> decide

/-- Der Zins nach der Kündigung (§ 23 Abs 4 bis 6) richtet sich bei genau den Gesetzen des Abs 9 nach diesem Gesetz. -/
theorem zins_nach_kuendigung_gdw (g : Gesetz) : regelQuelle heute2026 g true .par23Abs4bis6 = some .dieses ↔ inAbs9 g = true := by
  cases g <;> decide

/-- Wohnbeihilfe und Erhaltungskosten: nach Abs 1 gilt dieses Gesetz; bei den Gesetzen des Abs 1 laufen die Bestimmungen über
    Eigenmittelersatzdarlehen nicht nach altem Recht weiter. -/
theorem quellen_beispiele :
    regelQuelle heute2026 .wfg1984 true .wohnbeihilfe = some .dieses ∧
    regelQuelle heute2026 .wfg1984 true .par23Abs1bis3 = some .frueher ∧
    regelQuelle heute2026 .wfg1984 true .eigenmittelersatz = some .nichtGeregelt ∧
    regelQuelle heute2026 .wfg1954 true .wohnbeihilfe = some .dieses ∧
    regelQuelle heute2026 .wfg1954 true .par23Abs1bis3 = some .ungeklaert ∧
    regelQuelle heute2026 .landeswohnbaufonds true .eigenmittelersatz = some .frueher ∧
    regelQuelle heute2026 .landeswohnbaufonds true .wohnbeihilfe = some .frueher ∧
    regelQuelle heute2026 .wfg1954 true .par25Abs2bis4 = some .dieses ∧
    regelQuelle heute2026 .wfg1954 true .erhaltungskosten = some .dieses ∧
    regelQuelle heute2026 .stadterneuerung true .erhaltungskosten = some .dieses ∧
    regelQuelle heute2026 .stadterneuerung true .par25Abs2bis4 = some .frueher ∧
    regelQuelle heute2026 .landeswohnbaufonds true .par25Abs5 = some .frueher ∧
    regelQuelle heute2026 .wfg1984 false .par25Abs2bis4 = some .nichtGeregelt ∧
    regelQuelle ⟨2017, 9, 30⟩ .wfg1984 true .wohnbeihilfe = none ∧
    quelle1954 heute2026 true = some .frueher ∧ quelle1954 heute2026 false = some .nichtGeregelt := by decide

/-- Muster: Verbot seit 2000, Kredit zurückgezahlt, keine begünstigte Rückzahlung. -/
def musterLoeschung : Eigentum.Loeschung :=
  { einverleibtAm := ⟨2000, 1, 10⟩, zurueckgezahlt := true, zuschuesseLaufen := false, wieEigenheim := false,
    beguenstigtZurueckgezahltAm := none }

/-- Ohne § 45 Abs 2 sagt das Eigentumsmodul nichts; mit offenem Eigenmittelersatzdarlehen steht das `nein` fest. -/
theorem loeschung_emd_offen :
    Eigentum.loeschungsAnspruch .frueher heute2026 musterLoeschung = none ∧
    loeschungAlt heute2026 .wfg1984 true false musterLoeschung = some .nein ∧
    loeschungAlt heute2026 .wfg1984 true true musterLoeschung = none ∧
    loeschungAlt heute2026 .wfg1984 false false musterLoeschung = none ∧
    loeschungAlt heute2026 .wfg1954 true false musterLoeschung = none := by decide

theorem loeschung_emd_allgemein (l : Eigentum.Loeschung) : loeschungAlt heute2026 .wfg1968 true false l = some .nein := by
  simp [loeschungAlt, fassung45, heute2026, Datum.lt]

example : loeschungAlt heute2026 .wfg1968 true false musterLoeschung = some .nein := loeschung_emd_allgemein _

theorem zusage_und_flaeche :
    mindestFoerderung heute2026 .wfg1984 ⟨1991, 9, 30⟩ .ja 500000 = some (.ja, 500000) ∧
    mindestFoerderung heute2026 .wfg1984 ⟨1991, 10, 1⟩ .ja 500000 = none ∧
    mindestFoerderung heute2026 .wfg1968 ⟨1991, 9, 30⟩ .ja 500000 = none ∧
    mindestFoerderung heute2026 .wohnhaussanierung ⟨1991, 9, 30⟩ .offen 500000 = some (.offen, 500000) ∧
    mindestFoerderung heute2026 .wohnhaussanierung ⟨1991, 9, 30⟩ .nein 500000 = none ∧
    mindestflaecheAusgenommen heute2026 ⟨1991, 9, 30⟩ = some true ∧ mindestflaecheAusgenommen heute2026 ⟨1991, 10, 1⟩ = some false ∧
    wohnungsaufwandCent heute2026 30000 5000 = some 35000 := by decide

theorem fonds_beitrag :
    verwaltungskostenbeitrag heute2026 1000000 0 = some 10000 ∧ verwaltungskostenbeitrag heute2026 1000000 2000 = some 10000 ∧
    verwaltungskostenbeitrag heute2026 1000000 2001 = none ∧ neueFondsFoerderung heute2026 = some false := by
  decide +kernel

end AustrianLawLean.TirWFG.Altfoerderungen

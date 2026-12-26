import AustrianLawLean.KtnSHG.Fassungen
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung
/-!
# K-SHG 2021: Antrag, Soforthilfe, Bescheid, Hilfeplan, Übertragung (§§ 21 Abs 9, 22, 27, 31 Abs 1, 4 und 5)

Fassung: RIS, Stand 26. Dezember 2026, CC BY 4.0. Kärntner Sozialhilfegesetz 2021 (Gesetzesnummer 20000380), § 21
(`LKT40019900`), § 22 (`LKT40015161`), § 27 (`LKT40018068`; davor `LKT40015166`), § 31 (`LKT40015170`).

Zitate (wörtlich, Auszüge):
* **§ 21 Abs 9 Satz 1:** „Ansprüche auf Leistungen nach diesem Gesetz dürfen weder gepfändet noch verpfändet werden.“
* **§ 22 Abs 1 Satz 1 (Auszug):** „Bei einem Bedarf nach Leistungen gemäß § 12 für voraussichtlich mehr als drei Monate ist von
  der Behörde ein individueller Bedarfs- und Hilfeplan zu erstellen“
* **§ 27 Abs 1 (Auszug):** „bei Gefahr in Verzug oder mangelnder Geschäftsfähigkeit ist die Zustimmung des Hilfesuchenden als
  gegeben anzunehmen.“
* **§ 27 Abs 4 (Auszug):** „dass der Antrag mit fruchtlosem Ablauf der von der Behörde aufgetragenen Frist zur Behebung der Mängel
  als zurückgezogen gilt.“
* **§ 31 Abs 1 (Auszug):** „ist die unmittelbar erforderliche Soforthilfe mit Mandatsbescheid“
* **§ 31 Abs 5 Satz 1 (Auszug):** „soweit daraus keine Minderung der bisher bezogenen Leistung oder keine Einstellung der Leistung
  resultiert.“
* **§ 6 Abs 8 (seit 1. Mai 2023, `LKT40018058`, jetzt `LKT40019895`):** „abweichend von § 21 Abs. 1 Leistungen nach §§ 12 und 16 Abs. 1 und 2
  im Wege der Privatwirtschaftsverwaltung zuzuerkennen sind und abweichend von § 25 Abs. 5 Ersatzansprüche im Zivilrechtsweg
  geltend zu machen sind.“

## Geltungsbeginn
Seit 1. Jänner 2021; davor `none`. § 27 Abs 1 lautete bis 30. April 2023 (`LKT40015166`): „Leistungen nach diesem Gesetz setzen
einen Antrag voraus, sind aber auch ohne einen solchen anzubieten“. § 14 (Heizzuschuss), den § 27 Abs 3 noch nennt, ist seit
1. April 2025 entfallen (`LKT40019898`); nach Art. V Abs. 3 LGBl. Nr. 82/2024 gilt für anhängige Verfahren die frühere Fassung,
also auch deren § 27 Abs 3. Der Verweis in der heutigen Fassung hat daher keinen Anwendungsfall.

## Rechtsprechung
Abgefragt am 26. 12. 2026 unter „SHG Krnt 2021“ beim LVwG Kärnten: §§ 22 und 27 keine Treffer; § 31 zwei Treffer:
KLVwG-118/2/2024 (22. Jänner 2024, Abs 4) und KLVwG-94/5/2022 (10. März 2022, Abs 3 und § 10 Abs 4). Zur Bescheidpflicht und zum
Mandatsbescheid sagen die modellierten Regeln dort nichts anderes.

## Befunde
* **§ 27 Abs 3 nennt weiter Anträge auf Leistungen nach § 14, obwohl § 14 seit 1. April 2025 entfallen ist.** Das Modell gibt für
  Anträge ab diesem Tag an, dass es die Leistung nicht mehr gibt (`paragraph14_weg`); anhängige Verfahren laufen nach der früheren
  Fassung.
* **Seit 1. Mai 2023 kann ein Verfahren auch ohne Antrag von Amts wegen laufen (`antragOderAmtswegig_fassung`):** vorher setzte das Gesetz
  einen Antrag voraus und verlangte nur, die Leistung anzubieten.

## Nicht modelliert
* Ob eine Gefahr in Verzug oder mangelnde Geschäftsfähigkeit vorliegt und wie weit der Lebensunterhalt gefährdet ist (§ 31
  Abs 1, „wenn und insoweit“): Eingaben; die Höhe der Soforthilfe.
* Die Weiterleitung selbst, die Form der Anzeige, das Verfahren des § 57 AVG (Vorstellung) gegen den Mandatsbescheid.
* § 31 Abs 3 (Auflagen, Bedingungen, Befristungen: nur „kann“), der Inhalt des Hilfeplans und seine Überprüfung in
  „angemessenen Abständen“ (§ 22 Abs 1).
* § 22 Abs 1 Satz 3: Bei Änderungen des Hilfebedarfs oder wenn andere Maßnahmen nötig sind, ist ein neuer Plan auszuarbeiten.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 21 Abs 9, 22, 27, 31 Abs 1, 4, 5 K-SHG 2021 (Antrag, Soforthilfe, Bescheid, Hilfeplan) | `antragOderAmtswegig_fassung`, `bescheid_pflicht_ausnahme`
namespace AustrianLawLean.KtnSHG.Antrag
open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.KtnSHG.Fassungen

/-- Die Angaben zu § 27 Abs 1. -/
structure Anlauf where
  antrag : Bool
  zustimmungAmtswegig : Bool
  gefahrInVerzug : Bool
  mangelndeGeschaeftsfaehigkeit : Bool

/-- § 27 Abs 1: Darf auf Antrag oder von Amts wegen vorgegangen werden? Ob die Leistung zusteht (§§ 6 und 7), prüft die Funktion
    nicht. Bis 30. April 2023 nur auf Antrag (angeboten werden musste sie auch sonst).
    Seit 1. Mai 2023 auf Antrag oder mit Zustimmung von Amts wegen; die Zustimmung gilt bei Gefahr in Verzug oder mangelnder
    Geschäftsfähigkeit als gegeben. `none` vor 2021. -/
def antragOderAmtswegig (stichtag : Datum) (a : Anlauf) : Option Bool :=
  (fassung stichtag).map (fun f =>
    if f = .stamm then a.antrag
    else a.antrag || a.zustimmungAmtswegig || a.gefahrInVerzug || a.mangelndeGeschaeftsfaehigkeit)

/-- Muster: kein Antrag, keine Zustimmung, kein Sonderfall. -/
def musterAnlauf : Anlauf :=
  { antrag := false, zustimmungAmtswegig := false, gefahrInVerzug := false, mangelndeGeschaeftsfaehigkeit := false }

theorem antragOderAmtswegig_fassung :
    antragOderAmtswegig ⟨2023, 4, 30⟩ { musterAnlauf with zustimmungAmtswegig := true } = some false ∧
    antragOderAmtswegig ⟨2023, 5, 1⟩ { musterAnlauf with zustimmungAmtswegig := true } = some true ∧
    antragOderAmtswegig ⟨2023, 4, 30⟩ { musterAnlauf with gefahrInVerzug := true } = some false ∧
    antragOderAmtswegig ⟨2023, 5, 1⟩ { musterAnlauf with gefahrInVerzug := true } = some true ∧
    antragOderAmtswegig ⟨2023, 5, 1⟩ { musterAnlauf with mangelndeGeschaeftsfaehigkeit := true } = some true ∧
    antragOderAmtswegig ⟨2026, 1, 1⟩ musterAnlauf = some false ∧ antragOderAmtswegig ⟨2026, 1, 1⟩ { musterAnlauf with antrag := true } = some true := by
  decide

/-- Ein Antrag genügt in jeder Fassung. -/
theorem ktn_antrag_genuegt (s : Datum) (a : Anlauf) (h : a.antrag = true) : antragOderAmtswegig s a = (fassung s).map (fun _ => true) := by
  unfold antragOderAmtswegig; cases fassung s with
  | none => rfl
  | some f => simp [h]

example : antragOderAmtswegig ⟨2021, 6, 1⟩ { musterAnlauf with antrag := true } = some true := by decide

/-- Wo der Antrag eingebracht wird (§ 27 Abs 2). `imSprengel` = die Person hält sich im Wirkungsbereich der Stelle auf;
    nur dann ist es eine der in Abs 2 genannten Stellen. -/
inductive Stelle where
  | gemeinde (imSprengel : Bool)
  | bezirksverwaltungsbehoerde (imSprengel : Bool)
  | landesregierung
  /-- Eine in Abs 2 nicht genannte Stelle. -/
  | andere
  deriving DecidableEq, Repr

/-- Der Ausgang der Einbringung. -/
inductive Einbringung where
  | richtig
  /-- Die genannte, aber unzuständige Stelle muss unverzüglich an die zuständige Behörde weiterleiten. -/
  | weiterleiten
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 27 Abs 2: Genannt sind die Gemeinde und die Bezirksverwaltungsbehörde des Aufenthalts und die Landesregierung. Ist eine
    genannte Stelle im Einzelfall unzuständig (`zustaendig = false`), muss sie unverzüglich weiterleiten. Für andere Stellen,
    auch eine Gemeinde außerhalb des Aufenthalts, sagt Abs 2 nichts (`nichtGeregelt`; dort gilt § 6 AVG). -/
def einbringen (stelle : Stelle) (zustaendig : Bool) : Einbringung :=
  match stelle with
  | .gemeinde true | .bezirksverwaltungsbehoerde true | .landesregierung => if zustaendig then .richtig else .weiterleiten
  | .gemeinde false | .bezirksverwaltungsbehoerde false | .andere => .nichtGeregelt

theorem einbringen_faelle :
    einbringen (.gemeinde true) true = .richtig ∧ einbringen (.gemeinde true) false = .weiterleiten ∧
    einbringen (.bezirksverwaltungsbehoerde true) false = .weiterleiten ∧ einbringen .landesregierung true = .richtig ∧
    einbringen (.gemeinde false) false = .nichtGeregelt ∧ einbringen .andere false = .nichtGeregelt := by decide

/-- § 27 Abs 3 und § 14: Gibt es die Leistung nach § 14 noch für einen Antrag an diesem Tag? Seit 1. April 2025 entfallen.
    `none` vor 2021. -/
def paragraph14Besteht (antragstag : Datum) : Option Bool :=
  (fassung antragstag).map (fun _ => Datum.lt antragstag ⟨2025, 4, 1⟩)

theorem paragraph14_weg :
    paragraph14Besteht ⟨2025, 3, 31⟩ = some true ∧ paragraph14Besteht ⟨2025, 4, 1⟩ = some false := by decide

/-- Der Stand eines Mängelbehebungsauftrags (§ 27 Abs 4). -/
inductive Mangel where
  | behoben
  | fristLaeuft
  /-- Der Antrag gilt als zurückgezogen. -/
  | zurueckgezogen
  deriving DecidableEq, Repr

/-- § 27 Abs 4: `fristende` = letzter Tag der von der Behörde gesetzten Frist (rechnerisch); fällt er auf einen freien Tag, endet
    sie am nächsten Werktag (§ 33 Abs 2 AVG). `behobenAm` = Tag, an dem die Verbesserung als eingebracht gilt (der Postlauf nach
    § 33 Abs 3 AVG ist darin schon berücksichtigt). -/
def maengelstand (fristende : Datum) (behobenAm : Option Datum) (heute : Datum) : Option Mangel :=
  (fassung fristende).map (fun _ =>
    let ende := fristendeAvg33 fristende
    match behobenAm with
    | some b => if Datum.le b ende then .behoben else .zurueckgezogen
    | none => if Datum.le heute ende then .fristLaeuft else .zurueckgezogen)

/-- Der 14. März 2026 ist ein Samstag: Verbesserung am Montag, 16. März, ist rechtzeitig, am Dienstag nicht. -/
theorem maengel_wochenende :
    maengelstand ⟨2026, 3, 14⟩ (some ⟨2026, 3, 16⟩) ⟨2026, 4, 1⟩ = some .behoben ∧
    maengelstand ⟨2026, 3, 14⟩ (some ⟨2026, 3, 17⟩) ⟨2026, 4, 1⟩ = some .zurueckgezogen ∧
    maengelstand ⟨2026, 3, 14⟩ none ⟨2026, 3, 16⟩ = some .fristLaeuft ∧
    maengelstand ⟨2026, 3, 14⟩ none ⟨2026, 3, 17⟩ = some .zurueckgezogen ∧
    maengelstand ⟨2020, 3, 14⟩ none ⟨2020, 3, 17⟩ = none := by decide +kernel

/-- § 31 Abs 1: Soforthilfe mit Mandatsbescheid, wenn (und soweit) der Lebensunterhalt gefährdet ist. Ausgewiesen: gibt die Wertung weiter.
`ausAbs7`: Leistung an eine Person nach § 6 Abs 7; sie wird privatwirtschaftlich zuerkannt (§ 6 Abs 8), das Modell gibt `none`. -/
def soforthilfe (stichtag : Datum) (lebensunterhaltGefaehrdet : Wertung) (ausAbs7 : Bool) : Option Wertung :=
  if ausAbs7 then none else (fassung stichtag).map (fun _ => lebensunterhaltGefaehrdet)

example : soforthilfe ⟨2026, 1, 1⟩ offen false = some offen ∧ soforthilfe ⟨2026, 1, 1⟩ ja false = some ja ∧
    soforthilfe ⟨2026, 1, 1⟩ ja true = none := by decide

/-- Worüber nach § 31 Abs 4 mit schriftlichem Bescheid abzusprechen ist. -/
inductive Gegenstand where
  /-- Leistungen nach §§ 12 und 16 Abs 1 oder 2. -/
  | leistung
  | eigeneMittel
  /-- Kürzungen nach § 11 oder § 13. -/
  | kuerzung
  /-- Rückerstattungspflichten (§ 34 Abs 5). -/
  | rueckerstattung
  /-- Einstellung (§ 34 Abs 6). -/
  | einstellung
  /-- Alles andere, etwa eine Leistung nach § 15. -/
  | sonstiges
  deriving DecidableEq, Repr

/-- § 31 Abs 4 und 5: Muss die Behörde schriftlich mit Bescheid absprechen? `anpassung` = Neubemessung einer Dauerleistung wegen
    der Anpassung regelmäßiger gesetzlicher Leistungen, die in die Berechnung eingehen; `schlechter` = daraus folgt eine Minderung
    oder Einstellung; `verlangt` = rechtzeitig ausdrücklich verlangt (`KtnSHG.Verfahren.bescheidVerlangenBis`).
    Die Ausnahme des Abs 5 betrifft nur die Neubemessung der Leistung (**Lesart**: Kürzung, Rückerstattung, Einstellung und
    eigene Mittel sind keine Neubemessung). Bei Gegenständen außerhalb der Liste sagt Abs 4 nichts (`none`). `ausAbs7`: Leistung an eine Person nach § 6 Abs 7, die
    privatwirtschaftlich zuerkannt wird (§ 6 Abs 8): `none`. -/
def bescheidPflicht (stichtag : Datum) (g : Gegenstand) (anpassung schlechter verlangt ausAbs7 : Bool) : Option Bool :=
  if ausAbs7 then none else
  match fassung stichtag, g with
  | none, _ => none
  | some _, .sonstiges => none
  | some _, .leistung => some (!anpassung || schlechter || verlangt)
  | some _, _ => some true

theorem bescheid_pflicht_ausnahme :
    bescheidPflicht ⟨2026, 1, 1⟩ .leistung true false false false = some false ∧
    bescheidPflicht ⟨2026, 1, 1⟩ .leistung true true false false = some true ∧
    bescheidPflicht ⟨2026, 1, 1⟩ .leistung true false true false = some true ∧
    bescheidPflicht ⟨2026, 1, 1⟩ .leistung false false false false = some true ∧
    bescheidPflicht ⟨2026, 1, 1⟩ .rueckerstattung true false false false = some true ∧
    bescheidPflicht ⟨2026, 1, 1⟩ .sonstiges false true true false = none ∧
    bescheidPflicht ⟨2020, 12, 31⟩ .kuerzung false false false false = none ∧
    bescheidPflicht ⟨2026, 1, 1⟩ .kuerzung false true false true = none := by decide

/-- Bei den in § 31 Abs 4 genannten Gegenständen braucht eine Verschlechterung den Bescheid (außer bei Leistungen nach § 6 Abs 7). -/
theorem verschlechterung_bescheid (s : Datum) (g : Gegenstand) (a v : Bool) (h : g ≠ .sonstiges) :
    bescheidPflicht s g a true v false = (fassung s).map (fun _ => true) := by
  unfold bescheidPflicht
  cases fassung s with
  | none => cases g <;> rfl
  | some _ => cases g <;> first | (exact absurd rfl h) | (cases a <;> cases v <;> rfl) | rfl

example : bescheidPflicht ⟨2026, 1, 1⟩ .kuerzung true true false false = some true := by decide

/-- Der Hilfeplan (§ 22). -/
inductive Plan where
  | zuErstellen
  | darfAbsehen
  | keinePflicht
  deriving DecidableEq, Repr

/-- § 22: Ein Plan ist bei voraussichtlich mehr als drei Monaten Bedarf zu erstellen; abgesehen werden darf, wenn nur
    Sachleistungen erbracht werden oder die Person nach Information verzichtet. `bedarfMonate` sind volle Monate der erwarteten
    Dauer, `angebrochen` sagt, ob dazu noch ein Teil eines Monats kommt: Drei Monate und ein Tag sind mehr als drei Monate. -/
def hilfeplan (stichtag : Datum) (bedarfMonate : Nat) (angebrochen nurSachleistungen verzichtNachInformation : Bool) : Option Plan :=
  (fassung stichtag).map (fun _ =>
    if bedarfMonate < 3 || (bedarfMonate == 3 && !angebrochen) then .keinePflicht
    else if nurSachleistungen || verzichtNachInformation then .darfAbsehen
    else .zuErstellen)

theorem ktn_hilfeplan_grenze :
    hilfeplan ⟨2026, 1, 1⟩ 2 true false false = some .keinePflicht ∧ hilfeplan ⟨2026, 1, 1⟩ 3 false false false = some .keinePflicht ∧
    hilfeplan ⟨2026, 1, 1⟩ 3 true false false = some .zuErstellen ∧ hilfeplan ⟨2026, 1, 1⟩ 4 false false false = some .zuErstellen ∧
    hilfeplan ⟨2026, 1, 1⟩ 4 false true false = some .darfAbsehen ∧ hilfeplan ⟨2026, 1, 1⟩ 4 false false true = some .darfAbsehen ∧
    hilfeplan ⟨2020, 12, 31⟩ 4 false false false = none := by decide

/-- § 21 Abs 9 Satz 2: Ohne Zustimmung der Behörde ist die Übertragung unwirksam („nur mit Zustimmung“). Ob sie mit Zustimmung
    auch nach den übrigen Regeln wirksam ist, sagt der Satz nicht (`none`). -/
def uebertragungWirksam (stichtag : Datum) (zustimmung : Bool) : Option Bool :=
  match fassung stichtag with
  | none => none
  | some _ => if zustimmung then none else some false

/-- § 21 Abs 9 Satz 1: Ansprüche auf Leistungen dürfen weder gepfändet noch verpfändet werden. -/
def pfaendbar (stichtag : Datum) : Option Bool :=
  (fassung stichtag).map (fun _ => false)

/-- Ausgewiesen: am 1. Jänner 2026 nicht pfändbar, vor 2021 keine Aussage. -/
theorem nicht_pfaendbar : pfaendbar ⟨2026, 1, 1⟩ = some false ∧ pfaendbar ⟨2020, 12, 31⟩ = none := by decide

/-- § 21 Abs 9 Satz 3: Die Zustimmung ist zu erteilen, wenn die Übertragung im Interesse der Person liegt und der Erfolg der
    Leistung nicht gefährdet wird. -/
def zustimmungZuErteilen (stichtag : Datum) (imInteresse erfolgGefaehrdet : Wertung) : Option Wertung :=
  (fassung stichtag).map (fun _ => und imInteresse (nicht erfolgGefaehrdet))

theorem ktn_zustimmung_grenzen :
    zustimmungZuErteilen ⟨2026, 1, 1⟩ ja nein = some ja ∧ zustimmungZuErteilen ⟨2026, 1, 1⟩ ja ja = some nein ∧
    zustimmungZuErteilen ⟨2026, 1, 1⟩ nein offen = some nein ∧ zustimmungZuErteilen ⟨2026, 1, 1⟩ ja offen = some offen := by decide

example : uebertragungWirksam ⟨2026, 1, 1⟩ false = some false ∧ uebertragungWirksam ⟨2026, 1, 1⟩ true = none := by decide

end AustrianLawLean.KtnSHG.Antrag

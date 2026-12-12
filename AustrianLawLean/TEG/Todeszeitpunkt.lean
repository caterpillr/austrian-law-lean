import AustrianLawLean.TEG.Verschollenheit

/-!
# Todeserklärung: Zeitpunkt des Todes, Lebensvermutung, gleichzeitiger Tod (§§ 9 bis 11 TEG, § 536 ABGB)

Quelle: Todeserklärungsgesetz 1950, BGBl. Nr. 23/1951, Gesetzesnummer 10001905; Allgemeines bürgerliches Gesetzbuch,
Gesetzesnummer 10001622; RIS, Fassung vom 12. Dezember 2026, CC BY 4.0.

* **§ 9 TEG** (`NOR12025198`): „(1) Die Todeserklärung begründet die Vermutung, daß der Verschollene in dem im Beschluß
  festgestellten Zeitpunkt gestorben ist. (2) Als Zeitpunkt des Todes ist der Zeitpunkt festzustellen, der nach dem
  Ergebnis der Ermittlungen der wahrscheinlichste ist. (3) Läßt sich ein solcher Zeitpunkt nicht angeben, so ist als
  Zeitpunkt des Todes festzustellen: a) in den Fällen des § 3 das Ende des fünften Jahres oder, wenn der Verschollene
  das achtzigste Lebensjahr vollendet hätte, des dritten Jahres nach dem letzten Jahre, in dem der Verschollene den
  vorhandenen Nachrichten zufolge noch gelebt hat; b) in den Fällen des § 4 der Zeitpunkt, in dem der Verschollene
  vermißt worden ist; c) in den Fällen der §§ 5 und 6 der Zeitpunkt, in dem das Schiff untergegangen, das Luftfahrzeug
  zerstört oder das sonstige die Verschollenheit begründende Ereignis eingetreten oder – falls dies nicht feststellbar
  ist – der Verschollene zuerst vermißt worden ist; d) in den Fällen des § 7 der Beginn der Lebensgefahr. (4) Ist die
  Todeszeit nur dem Tage nach festgestellt, so gilt das Ende des Tages als Zeitpunkt des Todes.“
* **§ 10 TEG** (`NOR12025199`): „Solange ein Verschollener nicht für tot erklärt ist, wird vermutet, daß er bis zu dem
  im § 9 Abs. 3, 4 genannten Zeitpunkt weiter lebt oder gelebt hat.“
* **§ 11 TEG** (`NOR12025200`): „Kann nicht bewiesen werden, daß von mehreren gestorbenen oder für tot erklärten
  Menschen der eine den anderen überlebt hat, so wird vermutet, daß sie gleichzeitig gestorben sind.“
* **§ 536 ABGB** (`NOR40172820`): „(1) Der Erbe erwirbt das Erbrecht (Erbanfall) mit dem Tod des Verstorbenen
  (Erbfall) oder mit dem Eintritt einer aufschiebenden Bedingung (§§ 696 und 703). (2) Wenn ein möglicher Erbe vor dem
  Erbanfall verstirbt, erwirbt er kein Erbrecht; es kann daher auch nicht auf seine Erben übergehen.“

## Rechtsprechung

Abgefragt (RIS, Justiz, 12. 12. 2026): `TEG §9`, `TEG §11`, `TEG §21` (Rechtssätze mit Text).

* **OGH RS0075748** (2Ob493/54; `ECLI:AT:OGH0002:1954:RS0075748`): „Die Vermutung nach § 9 Abs 1 erbringt den vollen
  Beweis für den Todeszeitpunkt. Daher ist § 11 wegen Fehlens seiner Voraussetzung nicht anwendbar, wenn die in
  Betracht kommenden Todeszeitpunkte auf Grund dieser Vermutung als bewiesen gelten.“ Im Modell: `reihenfolge` nimmt
  zuerst die festgestellten Todestage (`ausTodestagen`), § 11 nur, wenn sie nichts ergeben
  (`rs0075748_todestage_gehen_vor`).
* **OGH RS0132994** (2Ob62/19k; `ECLI:AT:OGH0002:2019:RS0132994`): „Ist strittig, ob eine Person die andere überlebt
  hat, so machen die Sterbeurkunden nach § 292 Abs 1 ZPO vollen Beweis für die darin bezeugten Todeszeitpunkte. Die
  Kommorientenvermutung des § 11 TEG ist daher nur dann anwendbar, wenn bewiesen wird, dass zumindest einer der in den
  Sterbeurkunden genannten Todeszeitpunkte unrichtig ist.“ Im Modell ebenso über `ausTodestagen` (Todestage aus
  Sterbeurkunde oder Todeserklärung, in ganzen Tagen).
* **OGH RS0037876** (1Ob32/67; `ECLI:AT:OGH0002:1967:RS0037876`, Normen `ABGB §536; TEG §11`): „Ehegatten, von denen
  vermutet wird, daß sie gleichzeitig gestorben sind, können einander nicht beerbt haben.“ Im Modell:
  `rs0037876_gleichzeitig_kein_erbe`.
* **OGH RS0075755** (1Ob904/51 und weitere; `ECLI:AT:OGH0002:1951:RS0075755`): „Die Lebensvermutung streitet bis zu dem
  im Beschluß über die Todeserklärung bezeichneten Tag (Todestag oder Tag, den der Abwesende nicht überlebt hat).“ Im
  Modell: `lebtVermutet` bis zum Ende des Todestags (`lebensvermutung_grenze`).
* **OGH RS0075723** (6Ob54/60 und weitere; `ECLI:AT:OGH0002:1961:RS0075723`): „Läßt sich der vermutliche
  Todeszeitpunkt nicht feststellen, dann ist er auf den Beginn der Lebensgefahr festzusetzen […].“ Bestätigt den
  Wortlaut des § 9 Abs 3 lit d (Quelle, kein eigener Satz).
* **OGH RS0075686** (1Ob546/57; `ECLI:AT:OGH0002:1957:RS0075686`): Bei § 4 kommt der Zeitpunkt des § 9 Abs 3 „nur dann
  in Betracht, wenn sich nicht gemäß § 9 Abs 2 TEG ein anderer Zeitpunkt als der wahrscheinlichste feststellen läßt“.
  Bestätigt den Vorrang des Abs 2 (Quelle; im Modell `todeszeitpunkt`).
* **OGH RS0068459** (3Ob204/58; 1Ob94/66; `ECLI:AT:OGH0002:1958:RS0068459`): „Im Falle der Todeserklärung des Mieters
  ist der gemäß § 9 TodeserklärungsG 1950 festgesetzte Tag maßgebend.“ (Zum Mietengesetz; Quelle dafür, dass der
  festgestellte Tag als Todestag in andere Rechtsverhältnisse eingeht.)

## Spannungen

### Gleichzeitig Verstorbene beerben einander nicht, obwohl § 536 Abs 2 ABGB nur das Vorversterben nennt
**Art:** Ergänzung

**Wortlaut:** § 536 Abs 2 ABGB: „Wenn ein möglicher Erbe vor dem Erbanfall verstirbt, erwirbt er kein Erbrecht“
(`NOR40172820`); § 11 TEG: Kann das Überleben nicht bewiesen werden, „so wird vermutet, daß sie gleichzeitig gestorben
sind“ (`NOR12025200`).

**Rechtsprechung:** OGH 1Ob32/67, 13. 4. 1967, RS0037876 (`ECLI:AT:OGH0002:1967:RS0037876`): „Ehegatten, von denen
vermutet wird, daß sie gleichzeitig gestorben sind, können einander nicht beerbt haben.“ Der Rechtssatz erging zur
Fassung des § 536 ABGB vor dem Erbrechts-Änderungsgesetz 2015; eine Entscheidung zur geltenden Fassung wurde nicht
gesucht.

**Modell:** Das Modell folgt dem Rechtssatz: Erben setzt Überleben voraus (`erbtVon`). Nach dem Wortlaut des Abs 2
allein (`wortlautKeinErbrecht`) schlösse nur das Vorversterben aus; beim gleichzeitigen Tod gingen beide
Formulierungen auseinander (`wortlaut_ne_rechtsprechung_gleichzeitig`).

## Befunde

* **Der vermutete Todestag liegt immer vor dem frühesten Tag der Todeserklärung (`litA_vor_todeserklaerung`):** Nach
  § 9 Abs 3 lit a ist der Todeszeitpunkt bei allgemeiner Verschollenheit das Ende des fünften (ab 80: des dritten)
  Jahres nach dem letzten Lebensjahr; die Todeserklärung ist nach § 3 frühestens nach zehn (ab 80: fünf) Jahren
  zulässig. Für jeden Tag, an dem die Frist des § 3 abgelaufen ist, liegt der Todeszeitpunkt davor. Bei 80 Jahren sind
  es drei von fünf Jahren, nicht die Hälfte.
* **Die 80 Jahre in § 9 Abs 3 lit a: zwei Lesarten (`litA_lesarten_verschieden`):** § 3 Abs 1 sagt „zur Zeit der
  Todeserklärung“ (`NOR12025192`), § 9 Abs 3 lit a sagt nur „das achtzigste Lebensjahr vollendet hätte“. Bezogen auf den Tag der
  Todeserklärung (`litAErklaerung`, Lesart des Modells, wie in § 3) und bezogen auf den Todeszeitpunkt selbst
  (`litATodestag`) gehen die Lesarten auseinander: Geburt 1. 6. 1945, letztes Lebenszeichen 2020, Todeserklärung am
  1. 7. 2026 ergibt Ende 2023 oder Ende 2025.
* **Lebensvermutung bis zum Ende des Todestags (`lebensvermutung_grenze`):** Am festgestellten Todestag wird noch
  vermutet, dass der Verschollene lebt (§ 9 Abs 4: Ende des Tages), am Tag danach nicht mehr.
* **Wer vor dem Todestag eines Erblassers für tot erklärt ist, erbt nicht (`erbe_stirbt_vorher_kein_erbrecht`):**
  Liegt der vermutete Todestag des Verschollenen vor dem Tod des Erblassers, erwirbt er nach § 536 Abs 2 ABGB kein
  Erbrecht; derselbe Verschollene erbt, wenn der Erblasser früher starb.
* **Nie beide (`nie_beide_erben`):** Von zwei Menschen kann höchstens einer den anderen beerben; bei gleichem Todestag
  (nach § 9 Abs 4 dasselbe Tagesende) oder unbewiesener Reihenfolge (§ 11) keiner.

## Nicht modelliert

* Die Ermittlung des wahrscheinlichsten Zeitpunkts (§ 9 Abs 2): Eingabe (`Option Datum`).
* Uhrzeiten: Das Modell rechnet in Tagen; nach § 9 Abs 4 gilt das Ende des Tages. Todeszeitpunkte mit Stunde aus einer
  Sterbeurkunde (RS0132994) sind nur als Tag abgebildet; zwei Todesfälle am selben Tag ergeben im Modell keinen Beweis
  der Reihenfolge.
* Die Widerlegung der Vermutung des § 9 Abs 1 und die Aufhebung oder Berichtigung (§§ 23 bis 25, siehe
  `TEG/Verfahren.lean`); Erbverzicht, Anwachsung und Ersatzerbschaft nach dem Ausfall eines Erben.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.TEG.Todeszeitpunkt

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Datum
open AustrianLawLean.TEG.Verschollenheit

/-! ## § 9: Zeitpunkt des Todes -/

/-- § 9 Abs 3 lit a TEG (Lesart des Modells): Ende des fünften Jahres nach dem letzten Lebensjahr `y`, oder des
    dritten, wenn der Verschollene am Tag der Todeserklärung `erklaerung` das 80. Lebensjahr vollendet hätte (Bezug
    wie in § 3 Abs 1). Das Jahresende ist der 31. Dezember; nach § 9 Abs 4 gilt dessen Ende. -/
def litAErklaerung (geburt erklaerung : Datum) (y : Nat) : Datum :=
  ⟨y + (if achtzigVollendet geburt erklaerung then 3 else 5), 12, 31⟩

/-- § 9 Abs 3 lit a TEG (andere Lesart, zum Vergleich): Das 80. Lebensjahr wird am Ende des dritten Jahres geprüft, also
    am möglichen Todeszeitpunkt selbst. -/
def litATodestag (geburt : Datum) (y : Nat) : Datum :=
  ⟨y + (if achtzigVollendet geburt ⟨y + 3, 12, 31⟩ then 3 else 5), 12, 31⟩

/-- § 9 Abs 3 TEG: der Ersatzzeitpunkt nach dem Tatbestand der Todeserklärung (lit a bis d); `none`, wenn die Lage die
    Tatsachen des Tatbestands nicht enthält. -/
def ersatzzeitpunkt (l : Lage) (erklaerung : Datum) : Tatbestand → Option Datum
  | .allgemein => some (litAErklaerung l.geburt erklaerung l.letztesJahr)
  | .krieg => l.krieg.map (·.vermisstAm)
  | .see => l.see.map (fun s => s.untergang.getD s.zuerstVermisst)
  | .luft => l.luft.map (fun f => f.ereignis.getD f.zuerstVermisst)
  | .gefahr => l.gefahr.map (·.beginn)

/-- § 9 Abs 2 und 3 TEG: der festzustellende Zeitpunkt des Todes. Lässt sich ein wahrscheinlichster Zeitpunkt angeben
    (`wahrscheinlichster`, Ergebnis der Ermittlungen), ist er es (Abs 2, RS0075686); sonst der Ersatzzeitpunkt (Abs 3). -/
def todeszeitpunkt (l : Lage) (erklaerung : Datum) (tb : Tatbestand) (wahrscheinlichster : Option Datum) :
    Option Datum :=
  match wahrscheinlichster with
  | some d => some d
  | none => ersatzzeitpunkt l erklaerung tb

/-- **Satz (vermuteter Todestag vor der Todeserklärung):** Für jeden Verschollenen und jeden Tag `t`, an dem die Frist
    des § 3 abgelaufen ist, liegt der Todeszeitpunkt nach § 9 Abs 3 lit a (Lesart des Modells) vor `t`. -/
theorem litA_vor_todeserklaerung (geburt t : Datum) (y : Nat) (h : frist3 geburt y t = true) :
    lt (litAErklaerung geburt t y) t = true := by
  simp only [frist3, Bool.and_eq_true] at h
  have h1 : y + fristJahre3 geburt t < t.jahr := of_decide_eq_true h.1
  unfold litAErklaerung
  unfold fristJahre3 at h1
  by_cases ha : achtzigVollendet geburt t = true
  · simp only [ha, ite_true] at h1 ⊢
    simp only [lt, Bool.or_eq_true, decide_eq_true_eq]
    exact Or.inl (by omega)
  · simp only [ha, Bool.false_eq_true, ite_false] at h1 ⊢
    simp only [lt, Bool.or_eq_true, decide_eq_true_eq]
    exact Or.inl (by omega)

/-- **Beispiel (§ 9 Abs 3 lit a, beide Längen):** letztes Lebenszeichen 2014, Geburt 1980: Todeszeitpunkt Ende 2019,
    Todeserklärung frühestens 1. 1. 2025. Geburt 1. 3. 1940, letztes Lebenszeichen 2018, Todeserklärung am 1. 1. 2024:
    Todeszeitpunkt Ende 2021. -/
theorem litA_beispiele :
    litAErklaerung ⟨1980, 5, 10⟩ ⟨2025, 1, 1⟩ 2014 = ⟨2019, 12, 31⟩ ∧
    litAErklaerung ⟨1940, 3, 1⟩ ⟨2024, 1, 1⟩ 2018 = ⟨2021, 12, 31⟩ := by
  decide

/-- **Satz (zwei Lesarten der 80 Jahre in § 9 Abs 3 lit a):** Geburt 1. 6. 1945, letztes Lebenszeichen 2020,
    Todeserklärung am 1. 7. 2026 (dann 81, Frist des § 3: fünf Jahre, abgelaufen). Auf den Tag der Todeserklärung
    bezogen: Ende 2023; auf den Todeszeitpunkt bezogen (Ende 2023 wäre er erst 78): Ende 2025. -/
theorem litA_lesarten_verschieden :
    frist3 ⟨1945, 6, 1⟩ 2020 ⟨2026, 7, 1⟩ = true ∧
    litAErklaerung ⟨1945, 6, 1⟩ ⟨2026, 7, 1⟩ 2020 = ⟨2023, 12, 31⟩ ∧
    litATodestag ⟨1945, 6, 1⟩ 2020 = ⟨2025, 12, 31⟩ := by
  decide

/-- **Beispiel (§ 9 Abs 2 vor Abs 3; lit d):** Bei der Bergsteigerin (`Verschollenheit.bergsteigerin`) ist ohne
    wahrscheinlichsten Zeitpunkt der Beginn der Lebensgefahr, der 14. 2. 2026, festzustellen; ist ein wahrscheinlichster
    Zeitpunkt ermittelt (etwa 15. 2. 2026), dieser. Bei der allgemeinen Verschollenheit ergibt sich Ende 2031. -/
theorem todeszeitpunkt_beispiele :
    todeszeitpunkt bergsteigerin ⟨2027, 3, 1⟩ .gefahr none = some ⟨2026, 2, 14⟩ ∧
    todeszeitpunkt bergsteigerin ⟨2027, 3, 1⟩ .gefahr (some ⟨2026, 2, 15⟩) = some ⟨2026, 2, 15⟩ ∧
    todeszeitpunkt bergsteigerin ⟨2037, 1, 1⟩ .allgemein none = some ⟨2031, 12, 31⟩ ∧
    todeszeitpunkt bergsteigerin ⟨2027, 3, 1⟩ .krieg none = none := by
  decide

/-! ## § 10: Lebensvermutung -/

/-- § 10 TEG und § 9 Abs 4: Bis zum Ende des Todestags `todestag` wird vermutet, dass der Verschollene lebt
    (RS0075755); an einem Tag `tag` also, wenn `tag` nicht nach dem Todestag liegt. -/
def lebtVermutet (todestag tag : Datum) : Bool := le tag todestag

/-- **Satz (Lebensvermutung, Grenze):** Todestag 14. 2. 2026: an diesem Tag wird noch vermutet, dass der Verschollene
    lebt, am 15. 2. 2026 nicht mehr. -/
theorem lebensvermutung_grenze :
    lebtVermutet ⟨2026, 2, 14⟩ ⟨2026, 2, 14⟩ = true ∧ lebtVermutet ⟨2026, 2, 14⟩ ⟨2026, 2, 15⟩ = false := by
  decide

/-! ## § 11: gleichzeitiger Tod; § 536 ABGB -/

/-- Wer hat wen überlebt? -/
inductive Folge where
  /-- A hat B überlebt. -/
  | aUeberlebtB
  /-- B hat A überlebt. -/
  | bUeberlebtA
  /-- Gleichzeitig gestorben (bewiesen oder nach § 11 vermutet). -/
  | gleichzeitig
  deriving DecidableEq, Repr

/-- Was die festgestellten Todestage beweisen (§ 9 Abs 1 und 4, RS0075748; Sterbeurkunde, RS0132994): verschiedene
    Tage beweisen die Reihenfolge; am selben Tag ist nach § 9 Abs 4 für beide das Ende des Tages maßgeblich, also
    derselbe Zeitpunkt. -/
def ausTodestagen (a b : Datum) : Folge :=
  if lt a b then .bUeberlebtA else if lt b a then .aUeberlebtB else .gleichzeitig

/-- § 11 TEG: Reihenfolge, wenn nur ein Beweis anderer Art vorliegen kann (`bewiesen`, etwa Zeugen); ohne Beweis wird
    gleichzeitiger Tod vermutet. -/
def nachParagraph11 (bewiesen : Option Folge) : Folge := bewiesen.getD .gleichzeitig

/-- Reihenfolge: Sind beide Todestage festgestellt, entscheiden sie (RS0075748, RS0132994); sonst § 11. -/
def reihenfolge (todestagA todestagB : Option Datum) (bewiesen : Option Folge) : Folge :=
  match todestagA, todestagB with
  | some a, some b => ausTodestagen a b
  | _, _ => nachParagraph11 bewiesen

/-- § 536 Abs 2 ABGB mit RS0037876: A beerbt B nur, wenn A den B überlebt hat. -/
def erbtVon (f : Folge) : Bool := f == .aUeberlebtB

/-- § 536 Abs 2 ABGB, nur der Wortlaut: A erwirbt kein Erbrecht, wenn A vor B (dem Erbanfall) verstirbt. -/
def wortlautKeinErbrecht (f : Folge) : Bool := f == .bUeberlebtA

/-- Die Reihenfolge aus der Sicht von B. -/
def tausche : Folge → Folge
  | .aUeberlebtB => .bUeberlebtA
  | .bUeberlebtA => .aUeberlebtB
  | .gleichzeitig => .gleichzeitig

/-- **Satz (RS0075748, Todestage gehen § 11 vor):** Sind beide Todestage festgestellt und verschieden, entscheiden sie,
    auch gegen einen behaupteten anderen Beweis; nur ohne festgestellte Todestage greift § 11. -/
theorem rs0075748_todestage_gehen_vor (b : Option Folge) :
    reihenfolge (some ⟨2026, 2, 14⟩) (some ⟨2026, 3, 1⟩) b = .bUeberlebtA ∧
    reihenfolge none (some ⟨2026, 3, 1⟩) none = .gleichzeitig ∧
    reihenfolge none (some ⟨2026, 3, 1⟩) (some .aUeberlebtB) = .aUeberlebtB := by
  rcases b with _ | f
  · decide
  · cases f <;> decide

/-- **Satz (RS0037876):** Wird gleichzeitiger Tod vermutet, beerbt keiner den anderen. -/
theorem rs0037876_gleichzeitig_kein_erbe :
    erbtVon (nachParagraph11 none) = false ∧ erbtVon (tausche (nachParagraph11 none)) = false := by
  decide

/-- **Satz (Spannung, Wortlaut gegen Rechtsprechung):** Beim gleichzeitigen Tod schließt der Wortlaut des § 536 Abs 2
    ABGB den Erwerb nicht aus (kein Vorversterben), nach RS0037876 erbt aber keiner. Bei den anderen Reihenfolgen
    stimmen beide überein. -/
theorem wortlaut_ne_rechtsprechung_gleichzeitig :
    wortlautKeinErbrecht .gleichzeitig = false ∧ erbtVon .gleichzeitig = false ∧
    (∀ f : Folge, f ≠ .gleichzeitig → (wortlautKeinErbrecht f = !erbtVon f)) := by
  refine ⟨rfl, rfl, ?_⟩
  intro f hf
  cases f <;> simp_all [wortlautKeinErbrecht, erbtVon]

/-- **Satz (nie beide):** Für jede Reihenfolge beerbt höchstens einer den anderen. -/
theorem nie_beide_erben (f : Folge) : ¬ (erbtVon f = true ∧ erbtVon (tausche f) = true) := by
  cases f <;> decide

/-- **Satz (wer vorher stirbt, erbt nicht):** Für alle Todestage `a` (Verschollener, etwa nach § 9 festgestellt) und `b`
    (Erblasser): Liegt `a` vor `b`, erbt der Verschollene nicht; liegt `a` nach `b`, erbt er. -/
theorem erbe_stirbt_vorher_kein_erbrecht (a b : Datum) :
    (lt a b = true → erbtVon (reihenfolge (some a) (some b) none) = false) ∧
    (lt b a = true → lt a b = false → erbtVon (reihenfolge (some a) (some b) none) = true) := by
  refine ⟨fun h => ?_, fun h h' => ?_⟩
  · simp [reihenfolge, ausTodestagen, h, erbtVon]
  · simp [reihenfolge, ausTodestagen, h, h', erbtVon]

/-- **Beispiel:** Die Bergsteigerin ist mit Todestag 14. 2. 2026 für tot erklärt, ihre Mutter stirbt am 1. 3. 2026: Die
    Bergsteigerin hat die Mutter nicht überlebt und erbt nicht (§ 536 Abs 2 ABGB); stirbt die Mutter am 13. 2. 2026,
    erbt sie. Gleicher Todestag: keine erbt. -/
theorem erbe_beispiele :
    erbtVon (reihenfolge (some ⟨2026, 2, 14⟩) (some ⟨2026, 3, 1⟩) none) = false ∧
    erbtVon (reihenfolge (some ⟨2026, 2, 14⟩) (some ⟨2026, 2, 13⟩) none) = true ∧
    erbtVon (reihenfolge (some ⟨2026, 2, 14⟩) (some ⟨2026, 2, 14⟩) none) = false ∧
    erbtVon (tausche (reihenfolge (some ⟨2026, 2, 14⟩) (some ⟨2026, 2, 14⟩) none)) = false := by
  decide

end AustrianLawLean.TEG.Todeszeitpunkt

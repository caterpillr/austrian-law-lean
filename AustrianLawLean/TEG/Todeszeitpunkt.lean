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

* **§ 538 ABGB** (`NOR40172823`): „Erbfähig ist, wer rechtsfähig und erbwürdig ist.“

## Rechtsprechung

Abgefragt (RIS, Justiz, 12. 12. 2026): `TEG §9`, `TEG §10`, `TEG §11`, `TEG §21` (Rechtssätze mit Text).

* **OGH RS0075748** (2Ob493/54; `ECLI:AT:OGH0002:1954:RS0075748`): „Die Vermutung nach § 9 Abs 1 erbringt den vollen
  Beweis für den Todeszeitpunkt. Daher ist § 11 wegen Fehlens seiner Voraussetzung nicht anwendbar, wenn die in
  Betracht kommenden Todeszeitpunkte auf Grund dieser Vermutung als bewiesen gelten.“ Im Modell: `reihenfolge` nimmt
  zuerst verschiedene festgestellte Todestage, § 11 nur, wenn sie nichts ergeben (`rs0075748_todestage_gehen_vor`).
* **OGH RS0132994** (2Ob62/19k; `ECLI:AT:OGH0002:2019:RS0132994`): „Ist strittig, ob eine Person die andere überlebt
  hat, so machen die Sterbeurkunden nach § 292 Abs 1 ZPO vollen Beweis für die darin bezeugten Todeszeitpunkte. Die
  Kommorientenvermutung des § 11 TEG ist daher nur dann anwendbar, wenn bewiesen wird, dass zumindest einer der in den
  Sterbeurkunden genannten Todeszeitpunkte unrichtig ist.“ Im Modell ebenso, aber nur tagesgenau: Todestage an
  verschiedenen Tagen beweisen die Reihenfolge; am selben Tag entscheidet ein anderer Beweis (etwa die Uhrzeit), sonst
  § 11.
* **OGH RS0075752** (Rkv7/54; 1Ob182/55; `ECLI:AT:OGH0002:1954:RS0075752`): „Die Vermutung des Todes oder des Todestages
  kann durch Gegenbeweis im Einzelrechtsstreit mit Wirkung für die Parteien im Rahmen dieses Rechtsstreites widerlegt
  werden.“ Alle Sätze dieses Moduls über den Todestag gelten für die Vermutung des § 9 Abs 1, solange sie nicht
  widerlegt ist.
* **OGH RS0037876** (1Ob32/67; `ECLI:AT:OGH0002:1967:RS0037876`, Normen `ABGB §536; TEG §11`): „Ehegatten, von denen
  vermutet wird, daß sie gleichzeitig gestorben sind, können einander nicht beerbt haben.“ Im Modell:
  `rs0037876_gleichzeitig_kein_erbe`.
* **OGH RS0075755** (1Ob904/51 und weitere; `ECLI:AT:OGH0002:1952:RS0075755`): „Die Lebensvermutung streitet bis zu dem
  im Beschluß über die Todeserklärung bezeichneten Tag (Todestag oder Tag, den der Abwesende nicht überlebt hat).“ Im
  Modell: `lebtVermutet` bis zum Ende des Todestags (`lebensvermutung_grenze`).
* **OGH RS0008116** (1Ob70/51; `ECLI:AT:OGH0002:1951:RS0008116`): „Auch einem verschollenen Erben, der möglicherweise vor
  dem Erblasser gestorben ist, ist der Nachlaß einzuantworten, solange der Verschollene nicht für tot erklärt oder die
  Beweisführung des Todes erfolgt ist.“ (Quelle zur Lebensvermutung vor der Todeserklärung; nicht modelliert.)
* **OGH RS0075723** (6Ob54/60 und weitere; `ECLI:AT:OGH0002:1960:RS0075723`): „Läßt sich der vermutliche
  Todeszeitpunkt nicht feststellen, dann ist er auf den Beginn der Lebensgefahr festzusetzen […].“ Bestätigt den
  Wortlaut des § 9 Abs 3 lit d (Quelle, kein eigener Satz).
* **OGH RS0075686** (1Ob546/57; `ECLI:AT:OGH0002:1957:RS0075686`): Bei § 4 kommt der Zeitpunkt des § 9 Abs 3 „nur dann
  in Betracht, wenn sich nicht gemäß § 9 Abs 2 TEG ein anderer Zeitpunkt als der wahrscheinlichste feststellen läßt“.
  Bestätigt den Vorrang des Abs 2 (Quelle; im Modell `todestag`).
* **OGH RS0087603** (6Ob434/60 und weitere; `ECLI:AT:OGH0002:1961:RS0087603`): Ob bei Konkurrenz zwischen allgemeiner und
  besonderer Verschollenheit die Wahl der Bestimmung, „demnach auch der Feststellung des Todestages (§ 9 leg cit)“, dem
  Gericht oder den Parteien zusteht, dazu besteht „weder eine ausdrückliche gesetzliche Vorschrift“ noch eine „derart
  klare Lösung“. RS0075700 (`ECLI:AT:OGH0002:1961:RS0075700`): „Kein Wahlrecht des Antragstellers“. Im Modell: Ist am Tag
  der Todeserklärung mehr als ein Tatbestand erfüllt, ist der Todestag offen (`todestag`, `konkurrenz_offen`).
* **OGH RS0068459** (3Ob204/58; 1Ob94/66; `ECLI:AT:OGH0002:1958:RS0068459`): „Im Falle der Todeserklärung des Mieters
  ist der gemäß § 9 TodeserklärungsG 1950 festgesetzte Tag maßgebend.“ (Zum Mietengesetz; Quelle dafür, dass der
  festgestellte Tag als Todestag in andere Rechtsverhältnisse eingeht.)

## Spannungen

### Gleichzeitig Verstorbene beerben einander nicht, obwohl § 536 Abs 2 ABGB nur das Vorversterben nennt
**Art:** Ergänzung

**Wortlaut:** § 536 Abs 2 ABGB: „Wenn ein möglicher Erbe vor dem Erbanfall verstirbt, erwirbt er kein Erbrecht“
(`NOR40172820`); § 11 TEG: Kann das Überleben nicht bewiesen werden, „so wird vermutet, daß sie gleichzeitig gestorben
sind“ (`NOR12025200`). Zum Wortlaut gehören auch § 536 Abs 1 ABGB (Erwerb „mit dem Tod des Verstorbenen“) und § 538
ABGB: „Erbfähig ist, wer rechtsfähig und erbwürdig ist.“ (`NOR40172823`); aus ihnen lässt sich dasselbe Ergebnis
begründen. Die Gegenüberstellung unten betrifft nur den Wortlaut des § 536 Abs 2.

**Rechtsprechung:** OGH 1Ob32/67, 13. 4. 1967, RS0037876 (`ECLI:AT:OGH0002:1967:RS0037876`): „Ehegatten, von denen
vermutet wird, daß sie gleichzeitig gestorben sind, können einander nicht beerbt haben.“ Der Rechtssatz erging zur
Fassung des § 536 ABGB vor dem Erbrechts-Änderungsgesetz 2015; eine Entscheidung zur geltenden Fassung wurde nicht
gesucht.

**Modell:** Das Modell folgt dem Rechtssatz: Erben setzt Überleben voraus (`ueberlebt`). Nach dem Wortlaut des Abs 2
allein (`wortlautKeinErbrecht`) schlösse nur das Vorversterben aus; beim gleichzeitigen Tod gingen beide
Formulierungen auseinander (`wortlaut_ne_rechtsprechung_gleichzeitig`).

## Befunde

Alle Befunde gelten für die Vermutung des § 9 Abs 1, solange sie nicht widerlegt ist (RS0075752).

* **Bei allgemeiner Verschollenheit ohne Ermittlungsergebnis liegt der vermutete Todestag vor jedem Tag, an dem die
  Todeserklärung zulässig ist (`litA_vor_todeserklaerung`):** Nach § 9 Abs 3 lit a ist der Todeszeitpunkt das Ende des
  fünften (ab 80: des dritten) Jahres nach dem letzten Lebensjahr (Lesart des Modells zu den 80 Jahren, siehe unten);
  die Frist des § 3 beträgt zehn (ab 80: fünf) Jahre. Für jeden Tag, an dem die Frist des § 3 abgelaufen ist, liegt der
  Todeszeitpunkt davor. Bei 80 Jahren sind es drei von fünf Jahren, nicht die Hälfte. Für einen wahrscheinlichsten
  Zeitpunkt nach § 9 Abs 2 gilt der Satz nicht.
* **Die 80 Jahre in § 9 Abs 3 lit a: zwei Lesarten (`litA_lesarten_verschieden`):** § 3 Abs 1 sagt „zur Zeit der
  Todeserklärung“ (`NOR12025192`), § 9 Abs 3 lit a sagt nur „das achtzigste Lebensjahr vollendet hätte“. Bezogen auf den
  Tag der Todeserklärung (`litAErklaerung`, Lesart des Modells, wie in § 3) und bezogen auf das Ende des dritten Jahres
  (`litATodestag`) gehen die Lesarten auseinander: Geburt 1. 6. 1945, letztes Lebenszeichen 2020, Todeserklärung am
  1. 7. 2026 ergibt Ende 2023 oder Ende 2025. Gegen die Lesart des Modells spricht § 10: Er verweist für Verschollene,
  die noch nicht für tot erklärt sind, auf den Zeitpunkt des § 9 Abs 3, und für sie gibt es keinen Tag der
  Todeserklärung; das Modell lässt § 10 dort ohne Bezugstag (`lebtVermutet` nimmt den Todestag als Eingabe). Die
  Vergleichslesart prüft am Ende des dritten Jahres; geprüft am Ende des fünften Jahres käme bei einem 80. Geburtstag
  zwischen beiden Jahresenden das jeweils andere Ergebnis heraus (sie ist insofern nicht eindeutig).
* **Der Todestag hängt am Tatbestand, und bei Konkurrenz ist er offen (`todestag_beispiele`, `konkurrenz_offen`):** Die
  Bergsteigerin (`Verschollenheit.bergsteigerin`): Mit bejahter Lebensgefahr ist am 27. 4. 2027 nur § 7 erfüllt, der
  Todestag ist der Beginn der Lebensgefahr (14. 2. 2026); mit verneinter Lebensgefahr ist am 1. 1. 2037 nur § 3 erfüllt,
  Todestag Ende 2031; mit offener Lebensgefahr ist er offen. Am 1. 1. 2037 mit bejahter Lebensgefahr sind § 3 und § 7
  erfüllt: Das Modell gibt `offen` aus (RS0087603). Ein nach § 8 ausgeschlossener Tatbestand liefert keinen Todestag.
* **Lebensvermutung bis zum Ende des Todestags (`lebensvermutung_grenze`):** Am festgestellten Todestag wird noch
  vermutet, dass der Verschollene lebt (§ 9 Abs 4: Ende des Tages), am Tag danach nicht mehr.
* **Wer vor dem Erblasser gestorben ist, erwirbt kein Erbrecht (`erbe_stirbt_vorher_kein_erbrecht`):** Liegt der
  Todestag des möglichen Erben vor dem des Erblassers, erwirbt er nach § 536 Abs 2 ABGB kein Erbrecht; liegt er danach,
  ist die Voraussetzung des Überlebens erfüllt (ob er erbt, hängt am Berufungsgrund und an der Erbfähigkeit, nicht
  modelliert).
* **Nie beide (`nie_beide_erben`):** Von zwei Menschen hat höchstens einer den anderen überlebt, also kann höchstens
  einer den anderen beerben; bei unbewiesener Reihenfolge (§ 11) keiner.

## Nicht modelliert

* Die Ermittlung des wahrscheinlichsten Zeitpunkts (§ 9 Abs 2): Eingabe (`Option Datum`). Welcher Tatbestand den
  Todestag bestimmt, wenn am Tag der Todeserklärung mehrere erfüllt sind: offen (RS0087603).
* Uhrzeiten: Das Modell rechnet in Tagen; nach § 9 Abs 4 gilt bei einer Todeserklärung das Ende des Tages. Zwei
  Todesfälle am selben Tag beweisen im Modell keine Reihenfolge; ein anderer Beweis (etwa Uhrzeiten aus Sterbeurkunden,
  RS0132994) ist Eingabe. Bei zwei Todeserklärungen mit Todestag am selben Tag ergibt § 9 Abs 4 dasselbe Tagesende;
  dann ist kein anderer Beweis einzugeben.
* Die Widerlegung der Vermutung des § 9 Abs 1 (RS0075752) und die Aufhebung oder Berichtigung (§§ 23 bis 25, siehe
  `TEG/Verfahren.lean`); Berufungsgrund, Erbfähigkeit (§ 538 ABGB), Erbverzicht, Anwachsung und Ersatzerbschaft.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.TEG.Todeszeitpunkt

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Datum
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.TEG.Verschollenheit

/-! ## § 9: Zeitpunkt des Todes -/

/-- § 9 Abs 3 lit a TEG (Lesart des Modells): Ende des fünften Jahres nach dem letzten Lebensjahr `y`, oder des
    dritten, wenn der Verschollene am Tag der Todeserklärung `erklaerung` das 80. Lebensjahr vollendet hätte (Bezug
    wie in § 3 Abs 1). Das Jahresende ist der 31. Dezember; nach § 9 Abs 4 gilt dessen Ende. -/
def litAErklaerung (geburt erklaerung : Datum) (y : Nat) : Datum :=
  ⟨y + (if achtzigVollendet geburt erklaerung then 3 else 5), 12, 31⟩

/-- § 9 Abs 3 lit a TEG (andere Lesart, zum Vergleich): Das 80. Lebensjahr wird am Ende des dritten Jahres geprüft. -/
def litATodestag (geburt : Datum) (y : Nat) : Datum :=
  ⟨y + (if achtzigVollendet geburt ⟨y + 3, 12, 31⟩ then 3 else 5), 12, 31⟩

/-- § 9 Abs 3 TEG: der Ersatzzeitpunkt nach dem Tatbestand der Todeserklärung (lit a bis d); `none`, wenn der
    Tatbestand nicht anwendbar ist (`anwendbar`, etwa nach § 8) oder die Lage seine Tatsachen nicht enthält. -/
def ersatzzeitpunkt (l : Lage) (erklaerung : Datum) (tb : Tatbestand) : Option Datum :=
  if anwendbar l tb then
    match tb with
    | .allgemein => some (litAErklaerung l.geburt erklaerung l.letztesJahr)
    | .krieg => l.krieg.map (·.vermisstAm)
    | .see => l.see.map (fun s => s.untergang.getD s.zuerstVermisst)
    | .luft => l.luft.map (fun f => f.ereignis.getD f.zuerstVermisst)
    | .gefahr => l.gefahr.map (·.beginn)
  else none

/-- Ist der Tatbestand `tb` am Tag `tag` erfüllt (anwendbar und Frist abgelaufen, mit den Wertungen des § 4 Abs 2 und
    § 7)? Dreiwertig; die Wertung der Verschollenheit (§ 1) gehört zu jedem Tatbestand und ist hier nicht eingerechnet. -/
def erfuellt (l : Lage) (tag : Datum) (w : Wertungen) : Tatbestand → Wertung
  | .krieg => Wertung.oder (Wertung.ofBool (anwendbar l .krieg && fristNach l .krieg tag))
      (Wertung.und (Wertung.ofBool (fristKriegAbs2 l tag)) w.hoheWahrscheinlichkeit)
  | .gefahr => Wertung.und (Wertung.ofBool (fristGefahr l tag)) w.lebensgefahr
  | tb => Wertung.ofBool (anwendbar l tb && fristNach l tb tag)

/-- Der festzustellende Todestag. -/
inductive Todestag where
  /-- Ein bestimmter Tag (§ 9 Abs 2 oder Abs 3). -/
  | fest (d : Datum)
  /-- Offen: eine Wertung entscheidet, welcher Tatbestand erfüllt ist, oder mehrere sind erfüllt (RS0087603). -/
  | offen
  /-- Kein Tatbestand ist erfüllt (keine Todeserklärung). -/
  | keiner
  deriving DecidableEq, Repr

/-- Alle Tatbestände in der Reihenfolge der §§ 3 bis 7. -/
def alleTatbestaende : List Tatbestand := [.allgemein, .krieg, .see, .luft, .gefahr]

/-- § 9 Abs 2 und 3 TEG: der Todestag einer Todeserklärung am Tag `erklaerung`. Lässt sich ein wahrscheinlichster
    Zeitpunkt angeben (`wahrscheinlichster`), ist er es (Abs 2, RS0075686). Sonst der Ersatzzeitpunkt (Abs 3) des einzigen
    erfüllten Tatbestands; ist ein Tatbestand offen oder sind mehrere erfüllt, ist der Todestag offen (RS0087603). -/
def todestag (l : Lage) (erklaerung : Datum) (w : Wertungen) (wahrscheinlichster : Option Datum) : Todestag :=
  match wahrscheinlichster with
  | some d => .fest d
  | none =>
    let ja := alleTatbestaende.filter (fun t => erfuellt l erklaerung w t == .ja)
    let off := alleTatbestaende.filter (fun t => erfuellt l erklaerung w t == .offen)
    if !off.isEmpty then .offen
    else match ja with
      | [] => .keiner
      | [t] => match ersatzzeitpunkt l erklaerung t with
        | some d => .fest d
        | none => .keiner
      | _ => .offen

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
    bezogen: Ende 2023; auf das Ende des dritten Jahres bezogen (dann wäre er 78): Ende 2025. -/
theorem litA_lesarten_verschieden :
    frist3 ⟨1945, 6, 1⟩ 2020 ⟨2026, 7, 1⟩ = true ∧
    litAErklaerung ⟨1945, 6, 1⟩ ⟨2026, 7, 1⟩ 2020 = ⟨2023, 12, 31⟩ ∧
    litATodestag ⟨1945, 6, 1⟩ 2020 = ⟨2025, 12, 31⟩ := by
  decide

/-- **Satz (Todestag nach Tatbestand, jeder Ausgang):** Bergsteigerin (`Verschollenheit.bergsteigerin`): Mit bejahter
    Lebensgefahr am 27. 4. 2027 der 14. 2. 2026 (§ 9 Abs 3 lit d); mit offener Lebensgefahr offen; mit verneinter
    Lebensgefahr am 27. 4. 2027 kein erfüllter Tatbestand, am 1. 1. 2037 Ende 2031 (lit a); mit einem wahrscheinlichsten
    Zeitpunkt dieser (§ 9 Abs 2). -/
theorem todestag_beispiele :
    todestag bergsteigerin ⟨2027, 4, 27⟩ ((.offen, .ja), .ja) none = .fest ⟨2026, 2, 14⟩ ∧
    todestag bergsteigerin ⟨2027, 4, 27⟩ ((.offen, .offen), .ja) none = .offen ∧
    todestag bergsteigerin ⟨2027, 4, 27⟩ ((.offen, .nein), .ja) none = .keiner ∧
    todestag bergsteigerin ⟨2037, 1, 1⟩ ((.offen, .nein), .ja) none = .fest ⟨2031, 12, 31⟩ ∧
    todestag bergsteigerin ⟨2027, 4, 27⟩ ((.offen, .ja), .ja) (some ⟨2026, 2, 15⟩) = .fest ⟨2026, 2, 15⟩ := by
  decide

/-- **Satz (Konkurrenz offen, RS0087603):** Am 1. 1. 2037 sind bei bejahter Lebensgefahr § 3 und § 7 erfüllt; der Todestag
    ist offen (Ende 2031 oder 14. 2. 2026). -/
theorem konkurrenz_offen :
    erfuellt bergsteigerin ⟨2037, 1, 1⟩ ((.offen, .ja), .ja) .allgemein = .ja ∧
    erfuellt bergsteigerin ⟨2037, 1, 1⟩ ((.offen, .ja), .ja) .gefahr = .ja ∧
    todestag bergsteigerin ⟨2037, 1, 1⟩ ((.offen, .ja), .ja) none = .offen := by
  decide

/-- **Satz (§ 8: kein Todestag aus einem ausgeschlossenen Tatbestand):** Beim Matrosen im Krieg ist § 5 nicht anwendbar,
    der Ersatzzeitpunkt nach § 5 ist `none`; nach § 4 ist es der Tag des Vermisstwerdens. -/
theorem ausgeschlossen_kein_todestag :
    ersatzzeitpunkt matroseImKrieg ⟨2026, 6, 1⟩ .see = none ∧
    ersatzzeitpunkt matroseImKrieg ⟨2026, 6, 1⟩ .krieg = some ⟨2025, 5, 3⟩ ∧
    todestag matroseImKrieg ⟨2026, 6, 1⟩ ((.ja, .offen), .ja) none = .fest ⟨2025, 5, 3⟩ := by
  decide

/-! ## § 10: Lebensvermutung -/

/-- Lebensvermutung bis zum Ende des Todestags `todestag`: an einem Tag `tag`, der nicht nach dem Todestag liegt. Vor der
    Todeserklärung ist `todestag` der Zeitpunkt des § 9 Abs 3 und 4 (§ 10 TEG); nach der Todeserklärung der im Beschluss
    bezeichnete Tag (RS0075755, § 9 Abs 1 und 4). -/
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

/-- § 11 TEG: Reihenfolge nach einem anderen Beweis (`bewiesen`, etwa Uhrzeiten oder Zeugen); ohne Beweis wird
    gleichzeitiger Tod vermutet. -/
def nachParagraph11 (bewiesen : Option Folge) : Folge := bewiesen.getD .gleichzeitig

/-- Reihenfolge: Sind beide Todestage festgestellt (Todeserklärung, § 9 Abs 1, RS0075748; Sterbeurkunde, RS0132994) und
    liegen sie an verschiedenen Tagen, entscheiden sie. Am selben Tag oder ohne zwei festgestellte Todestage entscheidet
    ein anderer Beweis, sonst die Vermutung des § 11. -/
def reihenfolge (todestagA todestagB : Option Datum) (bewiesen : Option Folge) : Folge :=
  match todestagA, todestagB with
  | some a, some b =>
    if lt a b then .bUeberlebtA else if lt b a then .aUeberlebtB else nachParagraph11 bewiesen
  | _, _ => nachParagraph11 bewiesen

/-- § 536 Abs 2 ABGB mit RS0037876: Hat A den B überlebt? Nur dann kann A den B beerben; ob A erbt, hängt zusätzlich am
    Berufungsgrund und an der Erbfähigkeit (§ 538 ABGB, nicht modelliert). -/
def ueberlebt (f : Folge) : Bool := f == .aUeberlebtB

/-- § 536 Abs 2 ABGB, nur der Wortlaut des Abs 2: A erwirbt kein Erbrecht, wenn A vor B (dem Erbanfall) verstirbt. -/
def wortlautKeinErbrecht (f : Folge) : Bool := f == .bUeberlebtA

/-- Die Reihenfolge aus der Sicht von B. -/
def tausche : Folge → Folge
  | .aUeberlebtB => .bUeberlebtA
  | .bUeberlebtA => .aUeberlebtB
  | .gleichzeitig => .gleichzeitig

/-- **Satz (RS0075748, Todestage gehen § 11 vor):** Sind beide Todestage festgestellt und verschieden, entscheiden sie,
    auch gegen einen behaupteten anderen Beweis; am selben Tag entscheidet der andere Beweis, ohne ihn § 11. -/
theorem rs0075748_todestage_gehen_vor (b : Option Folge) :
    reihenfolge (some ⟨2026, 2, 14⟩) (some ⟨2026, 3, 1⟩) b = .bUeberlebtA ∧
    reihenfolge none (some ⟨2026, 3, 1⟩) none = .gleichzeitig ∧
    reihenfolge none (some ⟨2026, 3, 1⟩) (some .aUeberlebtB) = .aUeberlebtB ∧
    reihenfolge (some ⟨2026, 2, 14⟩) (some ⟨2026, 2, 14⟩) (some .aUeberlebtB) = .aUeberlebtB ∧
    reihenfolge (some ⟨2026, 2, 14⟩) (some ⟨2026, 2, 14⟩) none = .gleichzeitig := by
  rcases b with _ | f
  · decide
  · cases f <;> decide

/-- **Satz (RS0037876):** Wird gleichzeitiger Tod vermutet, hat keiner den anderen überlebt; keiner kann den anderen
    beerben. -/
theorem rs0037876_gleichzeitig_kein_erbe :
    ueberlebt (nachParagraph11 none) = false ∧ ueberlebt (tausche (nachParagraph11 none)) = false := by
  decide

/-- **Satz (Spannung, Wortlaut des § 536 Abs 2 gegen Rechtsprechung):** Beim gleichzeitigen Tod schließt der Wortlaut
    des Abs 2 den Erwerb nicht aus (kein Vorversterben), nach RS0037876 kann aber keiner erben. Bei den anderen
    Reihenfolgen stimmen beide überein. -/
theorem wortlaut_ne_rechtsprechung_gleichzeitig :
    wortlautKeinErbrecht .gleichzeitig = false ∧ ueberlebt .gleichzeitig = false ∧
    (∀ f : Folge, f ≠ .gleichzeitig → (wortlautKeinErbrecht f = !ueberlebt f)) := by
  refine ⟨rfl, rfl, ?_⟩
  intro f hf
  cases f <;> simp_all [wortlautKeinErbrecht, ueberlebt]

/-- **Satz (nie beide):** Für jede Reihenfolge hat höchstens einer den anderen überlebt, also kann höchstens einer den
    anderen beerben. -/
theorem nie_beide_erben (f : Folge) : ¬ (ueberlebt f = true ∧ ueberlebt (tausche f) = true) := by
  cases f <;> decide

/-- **Satz (wer vorher stirbt, erwirbt kein Erbrecht):** Für alle Todestage `a` (möglicher Erbe) und `b` (Erblasser):
    Liegt `a` vor `b`, hat der mögliche Erbe nicht überlebt und erwirbt nach § 536 Abs 2 ABGB kein Erbrecht; liegt `a`
    nach `b`, ist die Voraussetzung des Überlebens erfüllt. -/
theorem erbe_stirbt_vorher_kein_erbrecht (a b : Datum) :
    (lt a b = true → ueberlebt (reihenfolge (some a) (some b) none) = false) ∧
    (lt b a = true → lt a b = false → ueberlebt (reihenfolge (some a) (some b) none) = true) := by
  refine ⟨fun h => ?_, fun h h' => ?_⟩
  · simp [reihenfolge, h, ueberlebt]
  · simp [reihenfolge, h, h', ueberlebt]

/-- **Beispiel:** Vermuteter Todestag der Bergsteigerin 14. 2. 2026, ihre Mutter stirbt am 1. 3. 2026: Die
    Bergsteigerin hat die Mutter nach der Vermutung nicht überlebt; stirbt die Mutter am 13. 2. 2026, hat sie sie
    überlebt. Gleicher Tag ohne anderen Beweis: keine hat die andere überlebt. -/
theorem erbe_beispiele :
    ueberlebt (reihenfolge (some ⟨2026, 2, 14⟩) (some ⟨2026, 3, 1⟩) none) = false ∧
    ueberlebt (reihenfolge (some ⟨2026, 2, 14⟩) (some ⟨2026, 2, 13⟩) none) = true ∧
    ueberlebt (reihenfolge (some ⟨2026, 2, 14⟩) (some ⟨2026, 2, 14⟩) none) = false ∧
    ueberlebt (tausche (reihenfolge (some ⟨2026, 2, 14⟩) (some ⟨2026, 2, 14⟩) none)) = false := by
  decide

end AustrianLawLean.TEG.Todeszeitpunkt

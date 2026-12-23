import AustrianLawLean.BauRG.Bestellung

/-!
# Baurechtsgesetz: Erlöschen des Baurechts (Verzug, Entschädigung für das Bauwerk, Pfandsicherheit)

Fassung: RIS, geltende Fassung vom 22. Dezember 2026, CC BY 4.0, BauRG (RGBl. Nr. 86/1912, Gesetzesnummer `10001732`): § 4 (`NOR12035383`), § 7 (`NOR12023178`), § 9 (`NOR12035386`).
§ 7 gilt in dieser Form seit 1. Jänner 1978, § 9 seit 1. Juli 1990. Die frühere Fassung von § 9 (`NOR12023180`, in Kraft bis
30. Juni 1990) hat denselben Wortlaut, nur ohne Absatzbezeichnungen (im RIS gelesen): Für ältere Baurechte gilt bei der Entschädigung
dasselbe, ohne Unterschied nach dem Bestellungstag. Die Änderung des § 7 durch Art. X BGBl. Nr. 403/1977 (in Kraft seit 1. Jänner
1978, Art. XVIII § 1 Abs 1) strich nur den Verweis auf § 230 ABGB (‚§ 230 und‘); eine Übergangsbestimmung zum Baurecht enthält das
Gesetz nicht (PDF des BGBl. im RIS gelesen). Die Funktion fragt daher keinen Stichtag ab.

**§ 7 BauRG** (NOR12023178): „Ein Pfandrecht an einem Baurecht ist als gesetzmäßig sicher (§ 1374 a. b. G. B.) anzusehen,
wenn die Belastung nicht die Hälfte des Wertes des Baurechtes übersteigt und die Schuld durch die vereinbarten Annuitäten
oder durch gleichmäßige in Zeitabschnitten von höchstens einem Jahre fällige Ratenzahlungen spätestens im fünften Jahre vor
Erlöschen des Baurechtes berichtigt sein wird.“

**§ 1374 ABGB** (NOR40013404, gelesen, Fassung vom 13. 12. 2026), Satz 1: „Niemand ist verpflichtet, eine Sache, die zur
Sicherstellung dienen soll, in einem höheren Wert als der Hälfte ihres Verkehrswertes zum Pfand anzunehmen.“

**§ 9 BauRG** (NOR12035386): „(1) Bei Erlöschen des Baurechtes fällt das Bauwerk an den Grundeigentümer. Gesetzliche
Pfand- und Vorzugsrechte, die auf dem Baurecht haften, gehen auf das Grundstück über, sobald das Baurecht erlischt.
(2) Mangels anderer Vereinbarung ist dem Bauberechtigten eine Entschädigung in der Höhe eines Viertelteiles des
vorhandenen Bauwertes zu leisten.“

## Rechtsprechung

Abfragen im RIS (Justiz) am 13. 12. 2026: „BauRG §9“ (1 Treffer), „BauRG §4“ (9 Treffer).

* **RS0129004** (OGH, 1 Ob 90/13m; ECLI:AT:OGH0002:2013:RS0129004): »Das „Erlöschen“ des Baurechts wegen qualifizierten
  Zahlungsverzugs iSd § 4 Abs 2 BauRG führt noch nicht zum Untergang der dinglichen Position des Bauberechtigten, sondern
  begründet nur einen Löschungstitel. Ist eine Löschung nicht erfolgt, kann der Bauberechtigte von einem titellos
  benützenden Dritten Räumung und Zahlung eines Benützungsentgelts verlangen.« Das Modell folgt dem für die Frage, was ein
  zulässiger Verzug auslöst (`verzugsfolge`); das Weitere (Löschung selbst, Räumungsanspruch) ist nicht modelliert.
* **RS0108048** (OGH, 3 Ob 2032/96m; ECLI:AT:OGH0002:1997:RS0108048): »Durch Vereinigung von Baurecht und Eigentum in einer
  Hand entsteht ein Eigentümer-Baurecht.« Nicht modelliert.

Zu § 9 Abs 2 (Entschädigung) und zu § 7 fanden sich keine Rechtssätze (Abfragen „BauRG §9“: nur RS0108048, das den
Viertelteil nicht berührt). Zu § 7 am 23. 12. 2026 abgefragt: „BauRG §7“ in den Rechtssätzen (Justiz und VwGH) und in den
Entscheidungstexten (Justiz, mit Normfilter, auch mit den Suchworten „Baurecht UND Annuitäten“), je 0 Treffer; die Justiz führt die
Norm bei neueren Entscheidungstexten nicht. Die Suchworte ohne Normfilter geben 6 Treffer (Justiz), überwiegend zum Wohnrecht; keiner
entscheidet, in welchem Abstand Annuitäten fällig sein müssen. 1 Ob 239/53 (OGH, 1. 4. 1953;
ECLI:AT:OGH0002:1953:0010OB00239.53.0401.000) gibt § 7 nur im Vorbeigehen wieder (Frage dort: Mündelsicherheit eines
Liegenschaftsanteils).

## Befunde

* **Ein Viertel des Bauwerts, abgerundet (`viertel_grenzen`, `entschaedigung_viertel`):** Mangels Vereinbarung gebührt für
  jeden Bauwert in Cent `bauwert / 4` (*Lesart* der Rundung: das Gesetz regelt sie nicht; abgerundet auf ganze Cent). Das
  Ergebnis liegt nie über einem Viertel und weniger als einen Cent darunter; die Entschädigung nimmt mit dem Bauwert nie ab
  (`entschaedigung_mono`). Eine Vereinbarung geht vor (`vereinbarung_geht_vor`, folgt aus der Definition), auch eine
  Entschädigung von null.
* **Kein Titel unter zwei Jahren Rückstand (`kein_titel_unter_zwei_jahren`):** Für jede Verfallsklausel und jeden Rückstand
  von weniger als zwei vollen Jahren entsteht nie ein Löschungstitel (`verzugsfolge`); bei einer unzulässigen Klausel
  bleibt die Folge ausdrücklich unentschieden (`klauselUnzulaessig`: sie widerspricht § 4 Abs 2, RS0052489).
* **Annuitäten und Jahresgrenze (`abstand_ueber_jahr`, `annuitaet_ueber_jahr_offen`):** Die Grenze „höchstens einem Jahre“ steht im Wortlaut bei den
  gleichmäßigen Raten. Für Raten mit größerem Abstand ist die Bedingung nicht erfüllt (`nein`); für Annuitäten mit größerem
  Abstand antwortet das Modell `offen` (*Lesart* offen gelassen: ob „Annuitäten“ schon jährliche Leistungen voraussetzt oder
  ohne Grenze gilt, sagt der Wortlaut nicht).
* **Pfandsicherheit, zwei Lesarten (`lesartStreng_impl_lax`):** „Spätestens im fünften Jahre vor Erlöschen“ lässt sich als
  Ende des fünften Jahres vor dem Erlöschen (`lax`: letzte Rate spätestens vier Jahre vor dem Erlöschen) oder als dessen
  Beginn (`streng`: fünf Jahre vorher) lesen. Für gültige Kalendertage gilt: Ist die Tilgung in der strengen
  Lesart rechtzeitig, dann auch in der laxen (`lesartStreng_impl_lax`), nicht umgekehrt; `lesarten_unterscheiden_sich` zeigt
  eine letzte Rate, bei der nur die laxe Lesart die Tilgung als rechtzeitig ansieht. Eine Quelle für die Lesart fand sich nicht.

## Nicht modelliert

* § 7: Ob die Raten „gleichmäßig“ sind oder Annuitäten vereinbart sind, geht als Tatsache ein (`Tilgungsart`); die
  Tagesgrenze des Erlöschens (mit Beginn oder Ablauf des Tages) ist nicht festgelegt: Je nach Zählweise ist eine der beiden
  Lesarten an ihrer Grenze um einen Tag verschoben.
* § 7: Wert des Baurechts (er ist eine Eingabe; die Bewertungsregeln der §§ 16 bis 18 gehören zur Gebühr, nicht hierher),
  Folgen der Mündelsicherheit.
* § 9 Abs 1, §§ 8 und 10 stehen in `BauRG/Rechtsstellung.lean`. Begriff „vorhandener Bauwert“ (Bewertung; Eingabe in Cent).
* Löschung selbst und Räumungsanspruch (RS0129004).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 4 Abs 2, 7, 9 BauRG, § 1374 ABGB, OGH RS0129004 | `entschaedigung_viertel`, `kein_titel_unter_zwei_jahren`, `titel_gdw`, `lesartStreng_impl_lax`, `annuitaet_ueber_jahr_offen`

namespace AustrianLawLean.BauRG.Erloeschen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.BauRG.Bestellung

/-! ## § 9 Abs 2: Entschädigung -/

/-- § 9 Abs 2: Entschädigung für das Bauwerk in Cent. `vereinbart = some e`: die Vereinbarung geht vor („Mangels anderer
    Vereinbarung“), auch `some 0`; `none`: ein Viertelteil des vorhandenen Bauwertes, *Lesart:* abgerundet auf ganze Cent.
    @key 10001732/p9/abs2 -/
def entschaedigung (vereinbart : Option Nat) (bauwert : Nat) : Nat :=
  match vereinbart with
  | some e => e
  | none => bauwert / 4

/-- **Satz (gesetzliche Entschädigung):** Für jeden Bauwert in Cent liegt die Entschädigung nie über einem Viertel des
    Bauwerts und weniger als einen Cent darunter (`4 · E ≤ B < 4 · E + 4`, der Rest `B − 4 · E` beträgt höchstens drei Cent). -/
theorem entschaedigung_viertel (bauwert : Nat) :
    4 * entschaedigung none bauwert ≤ bauwert ∧ bauwert < 4 * entschaedigung none bauwert + 4 := by
  simp only [entschaedigung]
  omega

/-- **Satz (Monotonie):** Ein höherer Bauwert führt mangels Vereinbarung nie zu einer niedrigeren Entschädigung. -/
theorem entschaedigung_mono (a b : Nat) (h : a ≤ b) : entschaedigung none a ≤ entschaedigung none b := by
  simp only [entschaedigung]
  omega

/-- **Satz (Vereinbarung geht vor):** Mit Vereinbarung ist der Bauwert ohne Einfluss. -/
theorem vereinbarung_geht_vor (e a b : Nat) : entschaedigung (some e) a = entschaedigung (some e) b := rfl

/-- **§ 9 Abs 2, genaue Werte:** Bauwert 240 000 € (24 000 000 Cent): 60 000 €; Bauwert 7 Cent: 1 Cent (abgerundet); Bauwert
    3 Cent: 0 Cent; vereinbarter Ausschluss: 0. Nicht durch eine Rundung verdeckt ist das erste Beispiel. -/
theorem viertel_grenzen :
    entschaedigung none 24000000 = 6000000 ∧ entschaedigung none 7 = 1 ∧ entschaedigung none 3 = 0 ∧
    entschaedigung (some 0) 24000000 = 0 ∧ entschaedigung (some 1000) 24000000 = 1000 := by decide

/-! ## § 4 Abs 2: Folge des Bauzinsverzugs -/

/-- Folge eines Bauzinsrückstands nach dem Vertrag. -/
inductive Verzugsfolge where
  /-- Der Vertrag enthält keine Verfallsklausel. -/
  | keineKlausel
  /-- Klausel zulässig, aber der Rückstand erreicht sie nicht. -/
  | rueckstandReichtNicht
  /-- Klausel zulässig und erreicht: Löschungstitel (RS0129004), kein Untergang des Rechts ohne Löschung. -/
  | loeschungstitel
  /-- Klausel entspricht nicht § 4 Abs 2: Die Folge entscheidet das Modell nicht. -/
  | klauselUnzulaessig
  deriving DecidableEq, Repr

/-- Folge eines Rückstands von `rueckstandJahre` vollen Jahren bei der Klausel `verfall` (§ 4 Abs 2 mit RS0129004;
    *Anwendung:* RS0129004 betrifft den „qualifizierten“ Zahlungsverzug nach § 4 Abs 2; dass ein Rückstand, der die
    vereinbarte Klausel erreicht, den Löschungstitel auslöst, ist die Anwendung auf die vereinbarte Klausel). -/
def verzugsfolge (verfall : Option Nat) (rueckstandJahre : Nat) : Verzugsfolge :=
  match verfall with
  | none => .keineKlausel
  | some n =>
    if verfallZulaessig (some n) then (if n ≤ rueckstandJahre then .loeschungstitel else .rueckstandReichtNicht)
    else .klauselUnzulaessig

/-- **Satz (kein Titel unter zwei Jahren):** Bei weniger als zwei vollen Jahren Rückstand entsteht für keine Klausel ein
    Löschungstitel. -/
theorem kein_titel_unter_zwei_jahren (verfall : Option Nat) (r : Nat) (h : r < 2) :
    verzugsfolge verfall r ≠ .loeschungstitel := by
  cases verfall with
  | none => simp [verzugsfolge]
  | some n =>
    simp only [verzugsfolge, verfallZulaessig, decide_eq_true_eq]
    by_cases h2 : 2 ≤ n <;> by_cases h3 : n ≤ r <;> simp [h2, h3] <;> omega

/-- **Satz (Titel genau ab der vereinbarten Schwelle):** Bei einer zulässigen Klausel entsteht der Löschungstitel genau
    dann, wenn der Rückstand die vereinbarte Zahl voller Jahre erreicht. -/
theorem titel_gdw (n r : Nat) (h : verfallZulaessig (some n) = true) :
    verzugsfolge (some n) r = .loeschungstitel ↔ n ≤ r := by
  simp only [verzugsfolge, h, ite_true]
  split <;> simp_all

/-- Nicht-Leerheit: jeder Ausgang von `verzugsfolge`, und beide Seiten der Schwelle bei einer Klausel von zwei Jahren. -/
theorem verzugsfolge_ausgaenge :
    verzugsfolge none 5 = .keineKlausel ∧ verzugsfolge (some 2) 1 = .rueckstandReichtNicht ∧
    verzugsfolge (some 2) 2 = .loeschungstitel ∧ verzugsfolge (some 3) 2 = .rueckstandReichtNicht ∧
    verzugsfolge (some 1) 1 = .klauselUnzulaessig := by decide

/-! ## § 7: Pfandrecht am Baurecht als gesetzmäßig sicher -/

/-- Lesart von „spätestens im fünften Jahre vor Erlöschen des Baurechtes“ (§ 7). -/
inductive Lesart where
  /-- Die Schuld ist spätestens am Ende des fünften Jahres vor dem Erlöschen berichtigt: letzte Rate vier Jahre vorher. -/
  | lax
  /-- Die Schuld ist spätestens am Beginn des fünften Jahres vor dem Erlöschen berichtigt: letzte Rate fünf Jahre vorher. -/
  | streng
  deriving DecidableEq, Repr

/-- § 7, letzter Teil: Die letzte Rate liegt (in der Lesart) rechtzeitig vor dem Erlöschen (`Datum.plusJahre` mit
    Klemmregel). Die Daten müssen gültige Kalendertage sein; die Funktion prüft das nicht. -/
def tilgungRechtzeitig (l : Lesart) (letzteRate erloschen : Datum) : Bool :=
  match l with
  | .lax => Datum.le (Datum.plusJahre letzteRate 4) erloschen
  | .streng => Datum.le (Datum.plusJahre letzteRate 5) erloschen

/-- § 7: Der Abstand zweier Leistungen in angefangenen Monaten, mindestens eins: Ohne Abstand gibt es keine Zeitabschnitte,
    darum ist null keine mögliche Eingabe. -/
structure Abstand where
  /-- Zahl der angefangenen Monate. -/
  monate : Nat
  /-- Mindestens ein Monat. -/
  positiv : 0 < monate
  deriving DecidableEq, Repr

instance (n : Nat) : OfNat Abstand (n + 1) := ⟨⟨n + 1, Nat.succ_pos n⟩⟩

/-- § 7: Wie die Schuld berichtigt wird (Tatsache). -/
inductive Tilgungsart where
  /-- „durch die vereinbarten Annuitäten“. -/
  | annuitaeten (abstandMonate : Abstand)
  /-- „durch gleichmäßige in Zeitabschnitten von höchstens einem Jahre fällige Ratenzahlungen“. -/
  | gleichmaessigeRaten (abstandMonate : Abstand)
  /-- Jede andere Tilgung (etwa endfällig in einem Betrag). -/
  | sonstige
  deriving DecidableEq, Repr

/-- § 7: Ist die Tilgungsart eine der beiden des Wortlauts? Abstände in angefangenen Monaten (`Abstand`; zwölf Monate und zwei Wochen zählen als 13). Gleichmäßige Raten bis zu zwölf Monaten Abstand: ja, darüber nein.
    Annuitäten bis zu zwölf Monaten: ja. Annuitäten mit größerem Abstand: `offen` (die Jahresgrenze steht im Wortlaut nur bei den
    Raten; ob „Annuitäten“ jährliche Leistungen voraussetzt, ist nicht entschieden). Sonstige: nein. -/
def tilgungsartPasst : Tilgungsart → Wertung
  | .annuitaeten n => if n.monate ≤ 12 then .ja else .offen
  | .gleichmaessigeRaten n => Wertung.ofBool (decide (n.monate ≤ 12))
  | .sonstige => .nein

/-- **Satz (jeder Abstand über einem Jahr):** Annuitäten sind dann `offen`, gleichmäßige Raten `nein`. -/
theorem abstand_ueber_jahr (n : Abstand) (h : 12 < n.monate) :
    tilgungsartPasst (.annuitaeten n) = .offen ∧ tilgungsartPasst (.gleichmaessigeRaten n) = .nein := by
  have h' : ¬ n.monate ≤ 12 := Nat.not_le.2 h
  simp [tilgungsartPasst, h', Wertung.ofBool]

/-- Beispiel: 24 Monate. -/
example : tilgungsartPasst (.annuitaeten 24) = .offen ∧ tilgungsartPasst (.gleichmaessigeRaten 24) = .nein :=
  abstand_ueber_jahr 24 (by decide)

/-- Grenzen: null Monate gibt es nicht; ein und zwölf Monate genügen; dreizehn sind bei Annuitäten `offen`, bei Raten `nein`. -/
example : (¬ ∃ a : Abstand, a.monate = 0) ∧
    tilgungsartPasst (.annuitaeten 1) = .ja ∧ tilgungsartPasst (.gleichmaessigeRaten 1) = .ja ∧
    tilgungsartPasst (.annuitaeten 12) = .ja ∧ tilgungsartPasst (.gleichmaessigeRaten 12) = .ja ∧
    tilgungsartPasst (.annuitaeten 13) = .offen ∧ tilgungsartPasst (.gleichmaessigeRaten 13) = .nein :=
  ⟨fun ⟨a, h⟩ => Nat.lt_irrefl 0 (h ▸ a.positiv), by decide⟩

/-- § 7: Das Pfandrecht ist als gesetzmäßig sicher anzusehen, wenn (1) die Belastung nicht die Hälfte des Wertes des
    Baurechtes übersteigt (`2 · belastung ≤ wert`, Beträge in Cent), (2) die Schuld durch die vereinbarten Annuitäten oder durch
    gleichmäßige, höchstens jährlich fällige Raten berichtigt wird (`tilgungsartPasst`) und (3) die Schuld spätestens im fünften
    Jahr vor dem Erlöschen berichtigt sein wird. *Lesart:* Das Gesetz sagt „als gesetzmäßig sicher (§ 1374 a. b. G. B.) anzusehen,
    wenn“; ob die Bedingungen auch notwendig sind, regelt es nicht, die Funktion beantwortet nur, ob sie erfüllt sind (`nein`
    heißt: nicht nach § 7 sicher, kein Umkehrschluss).
    @key 10001732/p7/t1 -/
def pfandsicherheitErfuellt (l : Lesart) (belastung wert : Nat) (art : Tilgungsart) (letzteRate erloschen : Datum) : Wertung :=
  Wertung.und (Wertung.ofBool (decide (2 * belastung ≤ wert)))
    (Wertung.und (tilgungsartPasst art) (Wertung.ofBool (tilgungRechtzeitig l letzteRate erloschen)))

/-- Zwischenbehauptung: `plusJahre d 4` liegt nicht nach `plusJahre d 5`. -/
theorem plusJahre_vier_le_fuenf (d : Datum) (hd : d.gueltig = true) :
    Datum.le (Datum.plusJahre d 4) (Datum.plusJahre d 5) = true := by
  have h := hd
  simp only [Datum.gueltig, Bool.and_eq_true, decide_eq_true_eq] at h
  simp only [Datum.le, Datum.plusJahre, Datum.plusMonate, Bool.or_eq_true, Bool.and_eq_true, beq_iff_eq]
  left
  apply decide_eq_true
  omega

/-- **Satz (die strenge Lesart verlangt mehr):** Ist die Tilgung in der strengen Lesart rechtzeitig, dann auch in der laxen
    (für gültige Kalendertage). -/
theorem lesartStreng_impl_lax (letzteRate erloschen : Datum) (hl : letzteRate.gueltig = true)
    (he : erloschen.gueltig = true) (h : tilgungRechtzeitig .streng letzteRate erloschen = true) :
    tilgungRechtzeitig .lax letzteRate erloschen = true := by
  simp only [tilgungRechtzeitig] at h ⊢
  have p4 := (Datum.plusMonate_klemmt letzteRate (12 * 4) hl).1
  have p5 := (Datum.plusMonate_klemmt letzteRate (12 * 5) hl).1
  have h45 := plusJahre_vier_le_fuenf letzteRate hl
  have e1 := (Datum.le_iff_schluessel _ _ p4 p5).1 h45
  have e2 := (Datum.le_iff_schluessel _ _ p5 he).1 h
  exact (Datum.le_iff_schluessel _ _ p4 he).2 (Nat.le_trans e1 e2)

/-- **Satz (die Bedingungen, und nur sie):** Das Pfandrecht ist im Modell genau dann gesetzmäßig sicher, wenn die Belastung die
    Hälfte des Wertes nicht übersteigt, die Tilgungsart passt und die letzte Rate in der gewählten Lesart rechtzeitig vor dem
    Erlöschen liegt. -/
theorem pfandsicherheit_gdw (l : Lesart) (belastung wert : Nat) (art : Tilgungsart) (letzteRate erloschen : Datum) :
    pfandsicherheitErfuellt l belastung wert art letzteRate erloschen = .ja ↔
      (2 * belastung ≤ wert ∧ tilgungsartPasst art = .ja ∧ tilgungRechtzeitig l letzteRate erloschen = true) := by
  unfold pfandsicherheitErfuellt
  by_cases h : 2 * belastung ≤ wert <;> cases tilgungsartPasst art <;> cases tilgungRechtzeitig l letzteRate erloschen <;>
    simp [h, Wertung.und, Wertung.ofBool]

/-- **Satz (Pfandsicherheit, Belastungsgrenze beidseitig):** Bei einem Baurecht im Wert von 200 000 € (20 000 000 Cent)
    genügt eine Belastung von 100 000 € (10 000 000 Cent), eine um einen Cent höhere nicht; Raten alle 12 Monate genügen, alle
    13 nicht (letzte Rate 1. 3. 2050, Erlöschen 1. 3. 2100: 50 Jahre). -/
theorem pfand_grenzen :
    pfandsicherheitErfuellt .lax 10000000 20000000 (.gleichmaessigeRaten 12) ⟨2050, 3, 1⟩ ⟨2100, 3, 1⟩ = .ja ∧
    pfandsicherheitErfuellt .lax 10000001 20000000 (.gleichmaessigeRaten 12) ⟨2050, 3, 1⟩ ⟨2100, 3, 1⟩ = .nein ∧
    pfandsicherheitErfuellt .lax 10000000 20000000 (.gleichmaessigeRaten 13) ⟨2050, 3, 1⟩ ⟨2100, 3, 1⟩ = .nein ∧
    pfandsicherheitErfuellt .lax 10000000 20000000 .sonstige ⟨2050, 3, 1⟩ ⟨2100, 3, 1⟩ = .nein := by decide

/-- **Satz (Annuitäten über ein Jahr):** Annuitäten im Abstand von zwölf Monaten genügen, im Abstand von dreizehn Monaten ist das
    Ergebnis `offen`, während gleichmäßige Raten im selben Abstand nicht genügen; eine zu hohe Belastung oder eine zu späte
    Tilgung ist auch bei offener Tilgungsart `nein`. -/
theorem annuitaet_ueber_jahr_offen :
    pfandsicherheitErfuellt .lax 10000000 20000000 (.annuitaeten 12) ⟨2050, 3, 1⟩ ⟨2100, 3, 1⟩ = .ja ∧
    pfandsicherheitErfuellt .lax 10000000 20000000 (.annuitaeten 13) ⟨2050, 3, 1⟩ ⟨2100, 3, 1⟩ = .offen ∧
    pfandsicherheitErfuellt .lax 10000000 20000000 (.gleichmaessigeRaten 13) ⟨2050, 3, 1⟩ ⟨2100, 3, 1⟩ = .nein ∧
    pfandsicherheitErfuellt .lax 10000001 20000000 (.annuitaeten 13) ⟨2050, 3, 1⟩ ⟨2100, 3, 1⟩ = .nein ∧
    pfandsicherheitErfuellt .lax 10000000 20000000 (.annuitaeten 13) ⟨2097, 3, 1⟩ ⟨2100, 3, 1⟩ = .nein := by decide

/-- **Satz (Pfandsicherheit, ungerader Wert und späte Tilgung):** Bei einem Baurecht im Wert von 20 000 001 Cent genügt eine Belastung von
    10 000 000 Cent, 10 000 001 Cent (mehr als die Hälfte) nicht; liegt die letzte Rate nur drei Jahre vor dem Erlöschen (1. 3. 2097, Erlöschen
    1. 3. 2100), fehlt die Sicherheit in beiden Lesarten, bei vier Jahren (1. 3. 2096) nur in der strengen. -/
theorem pfand_ungerade_und_spaet :
    pfandsicherheitErfuellt .lax 10000000 20000001 (.gleichmaessigeRaten 12) ⟨2050, 3, 1⟩ ⟨2100, 3, 1⟩ = .ja ∧
    pfandsicherheitErfuellt .lax 10000001 20000001 (.gleichmaessigeRaten 12) ⟨2050, 3, 1⟩ ⟨2100, 3, 1⟩ = .nein ∧
    pfandsicherheitErfuellt .lax 10000000 20000000 (.gleichmaessigeRaten 12) ⟨2097, 3, 1⟩ ⟨2100, 3, 1⟩ = .nein ∧
    pfandsicherheitErfuellt .streng 10000000 20000000 (.gleichmaessigeRaten 12) ⟨2097, 3, 1⟩ ⟨2100, 3, 1⟩ = .nein ∧
    pfandsicherheitErfuellt .lax 10000000 20000000 (.gleichmaessigeRaten 12) ⟨2096, 3, 1⟩ ⟨2100, 3, 1⟩ = .ja ∧
    pfandsicherheitErfuellt .streng 10000000 20000000 (.gleichmaessigeRaten 12) ⟨2096, 3, 1⟩ ⟨2100, 3, 1⟩ = .nein := by decide

/-- **Satz (Zeitgrenze, beide Lesarten):** Letzte Rate am 1. 3. 2096, Erlöschen am 1. 3. 2100: laxe Lesart erfüllt (vier
    Jahre vorher), strenge nicht (nur vier, nicht fünf Jahre); bei Erlöschen schon am 28. 2. 2100 ist dieselbe Rate auch in
    der laxen Lesart einen Tag zu spät. Letzte Rate 1. 3. 2095: beide erfüllt; 2. 3. 2095: in der strengen Lesart einen Tag zu
    spät. Das ist die Stelle, an der die beiden Lesarten verschieden ausgehen. -/
theorem lesarten_unterscheiden_sich :
    tilgungRechtzeitig .lax ⟨2096, 3, 1⟩ ⟨2100, 3, 1⟩ = true ∧ tilgungRechtzeitig .streng ⟨2096, 3, 1⟩ ⟨2100, 3, 1⟩ = false ∧
    tilgungRechtzeitig .lax ⟨2096, 3, 1⟩ ⟨2100, 2, 28⟩ = false ∧
    tilgungRechtzeitig .streng ⟨2095, 3, 1⟩ ⟨2100, 3, 1⟩ = true ∧ tilgungRechtzeitig .lax ⟨2095, 3, 1⟩ ⟨2100, 3, 1⟩ = true ∧
    tilgungRechtzeitig .streng ⟨2095, 3, 2⟩ ⟨2100, 3, 1⟩ = false := by decide

end AustrianLawLean.BauRG.Erloeschen

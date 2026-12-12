import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Fachhochschulgesetz: Prüfungen, Zeugnisse, Wiederholung, Rechtsschutz (§§ 13 bis 18, 21 FHG)

Fassung: RIS, Fachhochschulgesetz (Gesetzesnummer 10009895), gelesen am 13. Dezember 2026: § 13 (`NOR40261609`, gültig ab 1. Juli 2024),
§ 14 (`NOR40129978`), § 15 (`NOR40129979`), § 17 (`NOR40225392`), § 18 (`NOR40225393`, gültig ab 1. Jänner 2021), § 21 (`NOR40129985`).
Historisch: § 18 in der Fassung vom 13. Juni 2019 (`NOR40129982`), abgefragt mit `--datum 2019-06-13`; die Fassung ab 1. Jänner 2021 lautet
anders (siehe „Spannungen“).

Zitate:
* **§ 13 Abs 6 Satz 1 FHG:** „Den Studierenden ist Einsicht in die Beurteilungsunterlagen und in die Prüfungsprotokolle zu gewähren, wenn die
  Studierenden dies binnen sechs Monaten ab Bekanntgabe der Beurteilung verlangen.“
* **§ 13 Abs 7 FHG:** „Wenn die Beurteilungsunterlagen […] den Studierenden nicht ausgehändigt werden, ist sicherzustellen, dass diese mindestens
  sechs Monate ab der Bekanntgabe der Beurteilung aufbewahrt werden.“
* **§ 15 Abs 2 Satz 4 FHG:** „Das Prüfungsprotokoll ist mindestens ein Jahr ab der Bekanntgabe der Beurteilung aufzubewahren.“
* **§ 15 Abs 3 FHG:** „Bei mündlichen kommissionellen Prüfungen haben dem Prüfungssenat wenigstens drei Personen anzugehören. Bei einer geraden
  Anzahl der Senatsmitglieder ist der oder dem Vorsitzenden des Prüfungssenates ein Dirimierungsrecht einzuräumen. […]“
* **§ 17 Abs 4 FHG:** „Die Zeugnisse sind unverzüglich, längstens jedoch innerhalb von vier Wochen nach Erbringung der zu beurteilenden Leistung,
  Sammelzeugnisse sind binnen vier Wochen nach Ablauf des Semesters auszustellen.“
* **§ 18 Abs 1 Satz 1 und 2 FHG:** „Eine nicht bestandene abschließende Prüfung einer Lehrveranstaltung kann zweimal wiederholt werden, wobei die zweite
  Wiederholung als kommissionelle Prüfung durchzuführen ist, die mündlich oder schriftlich durchgeführt werden kann. In der Satzung können zusätzliche
  Wiederholungsmöglichkeiten vorgesehen werden.“
* **§ 18 Abs 3 FHG:** „Nicht bestandene abschließende Gesamtprüfungen gemäß § 16 Abs. 1 und 2 können zweimal wiederholt werden. In der Satzung können
  zusätzliche Wiederholungsmöglichkeiten vorgesehen werden.“
* **§ 18 Abs 4 Satz 1 und 2 FHG (geltende Fassung):** „Studierenden steht einmalig das Recht auf Wiederholdung eines Studienjahres in Folge einer negativ
  beurteilten kommissionellen Prüfung zu. Die Wiederholung ist bei der Studiengangsleitung binnen eines Monats ab Mitteilung des Prüfungsergebnisses bekannt
  zu geben.“ (so im Original, „Wiederholdung“)
* **§ 18 Abs 4 Satz 1 und 2 FHG (Fassung vom 13. Juni 2019, historisch, `NOR40129982`):** „Die einmalige Wiederholung eines Studienjahres in Folge einer negativ
  beurteilten kommissionellen Prüfung ist möglich. Eine Wiederholung ist bei der Studiengangsleitung zu beantragen.“
* **§ 21 Satz 1 und 2 FHG:** „Gegen die Beurteilung einer Prüfung kann nicht berufen werden. Wenn die Durchführung einer negativ beurteilten Prüfung einen
  Mangel aufweist, kann von der oder dem Studierenden innerhalb von zwei Wochen eine Beschwerde bei der Studiengangsleitung eingebracht werden, welche die
  Prüfung aufheben kann.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 13. 12. 2026: `ris.py judikatur "FHStG"` bei Justiz (2 Treffer), VwGH (25 Treffer, zehn angesehen) und VfGH (0 Treffer); dazu `FHStG §20` bei VwGH (2 Treffer).

* **OGH 13. 6. 2019, 4 Ob 93/19h** (`ECLI:AT:OGH0002:2019:RS0132736`), Rechtssatz zu § 18 Abs 4 FHStG (Normbezeichnung im RIS; die Fassung ist die
  vom 13. Juni 2019, `NOR40129982`): „§ 18 Abs 4 FHStG räumt keinen, das Ermessen der Studiengangsleitung ausschließenden unbedingten Rechtsanspruch auf
  Wiederholung eines Studienjahres ein.“ Der Entscheidungstext wurde nicht gelesen (nur die beiden Rechtssätze); der Rechtssatz bezieht sich auf die alte
  Fassung („ist möglich“, „zu beantragen“). Ob er auf die geltende Fassung („steht … das Recht … zu“) übertragbar ist, entscheidet das Modell nicht: Das ist eine
  Analogie (Parameter `uebertragung`), siehe „Spannungen“.
* **OGH 13. 6. 2019, 4 Ob 93/19h** (`ECLI:AT:OGH0002:2019:RS0132735`), Rechtssatz zu § 18 FHStG: „Die Entscheidung des Kollegiums der Fachhochschule über eine
  Beschwerde gegen eine Entscheidung der Studiengangsleitung in Studien-, insbesondere Prüfungsangelegenheiten ist als privatrechtliches
  Streitentscheidungsverfahren aus dem privatrechtlichen Ausbildungsverhältnis aufgrund des Ausbildungsvertrags aufzufassen; den gebotenen Rechtsschutz
  gewährleisten bei Streitigkeiten aus dem privatrechtlichen Ausbildungsverhältnis die ordentlichen Gerichte.“ Im Modell nicht abgebildet (Rechtsweg).
* **VwGH 27. 3. 2014, Ro 2014/10/0034** (`ECLI:AT:VWGH:2014:RO2014100034.J01`), Rechtssatz (zu FHStG § 20, Normbezeichnung im RIS): Dritten Personen kommt
  in Verfahren zur Nichtigerklärung von Beurteilungen weder ein Rechtsanspruch noch ein rechtliches Interesse zu. Betrifft § 20 FHG (Ungültigerklärung), nicht modelliert.

## Spannungen

### Die geltende Fassung spricht von einem „Recht“ auf Wiederholung des Studienjahres, der OGH verneinte zur alten Fassung einen unbedingten Rechtsanspruch
**Art:** Novelle

**Wortlaut:** § 18 Abs 4 FHG in der Fassung ab 1. Jänner 2021: „Studierenden steht einmalig das Recht auf Wiederholdung eines Studienjahres in Folge einer negativ
beurteilten kommissionellen Prüfung zu.“ (`NOR40225393`); in der Fassung vom 13. Juni 2019: „Die einmalige Wiederholung eines Studienjahres in Folge einer negativ
beurteilten kommissionellen Prüfung ist möglich.“ (`NOR40129982`).

**Rechtsprechung:** OGH 4 Ob 93/19h (13. 6. 2019), RS0132736: „§ 18 Abs 4 FHStG räumt keinen, das Ermessen der Studiengangsleitung ausschließenden unbedingten
Rechtsanspruch auf Wiederholung eines Studienjahres ein.“

**Modell:** `jahrWiederholungWortlaut` folgt dem Wortlaut der geltenden Fassung (Recht, bei erfüllten Voraussetzungen `.ja`); `jahrWiederholungMitRS` wendet das Ermessen aus dem
Rechtssatz an, soweit man ihn auf die geltende Fassung überträgt (`uebertragung`, Wertung). `wortlaut_ne_rs` zeigt den Unterschied an einem Beispiel. Das Modell entscheidet
nicht, ob die Novelle die Rechtslage geändert hat.

## Befunde

* **Fristen scharf (`einsicht_grenze`, `zeugnis_grenze`, `beschwerde_grenze`, `jahrWiederholung_frist_grenze`):** Sechs Monate (Einsicht), vier Wochen (Zeugnis), zwei Wochen (Beschwerde) und
  ein Monat (Bekanntgabe der Wiederholung des Studienjahres) sind am letzten Tag noch rechtzeitig, am nächsten Tag nicht mehr. Monatsfristen mit Klemmregel für den Monatsletzten
  (`einsicht_monatsende`): Bekanntgabe am 31. März, Fristende am 30. September.
* **Wiederholungen (`lage`):** Eine Prüfung einer Lehrveranstaltung kann zweimal wiederholt werden, die zweite Wiederholung ist kommissionell; danach bleibt nach dem Gesetz kein weiterer Antritt,
  außer die Satzung sieht zusätzliche vor (dann `zusaetzlichLautSatzung`, ohne zu sagen, in welcher Form). Der Wortlaut sagt nicht, was nach der letzten negativen Beurteilung geschieht;
  § 18 Abs 5 setzt einen Ausschluss „wegen der negativen Beurteilung bei der letzten zulässigen Wiederholung“ voraus, ordnet ihn aber nicht an (`keineMehr` bedeutet nur, dass § 18 keine weitere Wiederholung vorsieht).
* **Satzung kann nur ausweiten (`lage_satzung_mono`):** Mit mehr zusätzlichen Wiederholungen aus der Satzung ist nie weniger möglich.
* **Kommissionen (`senat_zulaessig`, `dirimierung_noetig`):** Der Senat hat wenigstens drei Personen; bei gerader Zahl ist ein Dirimierungsrecht einzuräumen, bei ungerader nicht nötig
  (Lesung: „Dirimierungsrecht“ als Stichentscheid; der Wortlaut nennt es nicht näher).

## Nicht modelliert

* Gesamte Prüfungsorganisation (§ 13 Abs 1 bis 4: Termine, Methoden), § 14 (Unterbrechung des Studiums auf Antrag, Ermessen), § 16 (Form der Gesamtprüfungen), § 17 Abs 1 bis 3 (Noten),
  § 19 (Abschlussarbeiten), § 20 (Ungültigerklärung), das Verfahren und die Wirkung der Beschwerde nach § 21 (Aufhebung ist Ermessen; „kann“), der Rechtsweg zu den ordentlichen Gerichten.
* § 18 Abs 2 (Lehrveranstaltungen mit immanentem Prüfungscharakter: Nachfrist als erste, kommissionelle Prüfung als zweite Wiederholung, ohne ausdrückliche Satzungsöffnung) und § 21 Satz 5
  (ein aufgehobener Antritt zählt nicht auf die zulässige Zahl, also nicht in `n` von `lage`): Der Aufrufer zählt `n` ohne aufgehobene Antritte.
* Wer den Verlust einer Antrittsmöglichkeit beurteilt (§ 13 Abs 5: das „nicht ausreichend begründete Nicht-Antreten“ ist eine Wertung).
* Wann eine Frist beginnt, wo das Gesetz es nicht sagt: § 21 sagt „innerhalb von zwei Wochen“ ohne Beginn; das Modell nimmt als Beginn den Tag der Bekanntgabe der Beurteilung an (Lesart, Eingabe `beginn`).
  Verschiebung eines Fristendes auf einen Werktag ist nicht modelliert.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.FHG.Pruefungen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.WertungSchnittstelle (Monoton)

/-! ## Fristen -/

/-- § 13 Abs 6 Satz 1 FHG: Ob das Verlangen auf Einsicht „binnen sechs Monaten ab Bekanntgabe der Beurteilung“ gestellt ist (Fristende nach Monaten mit
    Klemmregel, am Fristende noch rechtzeitig; Lesart: Der Tag der Bekanntgabe zählt nicht mit). -/
def einsichtRechtzeitig (bekanntgabe verlangt : Datum) : Bool :=
  bekanntgabe.le verlangt && verlangt.le (bekanntgabe.plusMonate 6)

/-- § 17 Abs 4 FHG: Ob das Zeugnis „innerhalb von vier Wochen nach Erbringung der zu beurteilenden Leistung“ ausgestellt ist (28 Tage; Lesart: vier Wochen gleich 28 Tage,
    am 28. Tag noch rechtzeitig). Gilt auch für das Sammelzeugnis mit dem Ablauf des Semesters als Bezugstag. -/
def zeugnisRechtzeitig (leistung ausgestellt : Datum) : Bool :=
  leistung.le ausgestellt && ausgestellt.le (leistung.plusTage 28)

/-- § 21 Satz 2 FHG: Ob die Beschwerde „innerhalb von zwei Wochen“ eingebracht ist; `beginn` ist der Tag der Bekanntgabe der Beurteilung (Lesart, nicht im Wortlaut). -/
def beschwerdeRechtzeitig (beginn eingebracht : Datum) : Bool :=
  beginn.le eingebracht && eingebracht.le (beginn.plusTage 14)

/-- § 18 Abs 4 Satz 2 FHG (geltende Fassung): Ob die Wiederholung des Studienjahres „binnen eines Monats ab Mitteilung des Prüfungsergebnisses“ bekannt gegeben ist. -/
def jahrWiederholungFristgerecht (mitteilung bekanntgegeben : Datum) : Bool :=
  mitteilung.le bekanntgegeben && bekanntgegeben.le (mitteilung.plusMonate 1)

/-- Grenze beidseitig: Bekanntgabe am 1. September 2026, Einsicht am 1. März 2027 (letzter Tag) ist rechtzeitig, am 2. März nicht. -/
theorem einsicht_grenze :
    einsichtRechtzeitig ⟨2026, 9, 1⟩ ⟨2027, 3, 1⟩ = true ∧ einsichtRechtzeitig ⟨2026, 9, 1⟩ ⟨2027, 3, 2⟩ = false := by decide

/-- Monatsende: Bei Bekanntgabe am 31. März 2026 endet die Frist am 30. September 2026 (der 31. September gibt es nicht). -/
theorem einsicht_monatsende :
    einsichtRechtzeitig ⟨2026, 3, 31⟩ ⟨2026, 9, 30⟩ = true ∧ einsichtRechtzeitig ⟨2026, 3, 31⟩ ⟨2026, 10, 1⟩ = false := by decide

/-- Grenze beidseitig: Leistung am 1. Juni 2026, Zeugnis am 29. Juni (28. Tag danach) rechtzeitig, am 30. Juni nicht. -/
theorem zeugnis_grenze :
    zeugnisRechtzeitig ⟨2026, 6, 1⟩ ⟨2026, 6, 29⟩ = true ∧ zeugnisRechtzeitig ⟨2026, 6, 1⟩ ⟨2026, 6, 30⟩ = false := by decide

/-- Grenze beidseitig: Beginn am 1. Juni 2026, Beschwerde am 15. Juni rechtzeitig, am 16. Juni nicht. -/
theorem beschwerde_grenze :
    beschwerdeRechtzeitig ⟨2026, 6, 1⟩ ⟨2026, 6, 15⟩ = true ∧ beschwerdeRechtzeitig ⟨2026, 6, 1⟩ ⟨2026, 6, 16⟩ = false := by decide

/-- Grenze beidseitig: Mitteilung am 15. Juli 2026, Bekanntgabe am 15. August rechtzeitig, am 16. August nicht. -/
theorem jahrWiederholung_frist_grenze :
    jahrWiederholungFristgerecht ⟨2026, 7, 15⟩ ⟨2026, 8, 15⟩ = true ∧
    jahrWiederholungFristgerecht ⟨2026, 7, 15⟩ ⟨2026, 8, 16⟩ = false := by decide

/-! ## Kommissionelle Prüfung (§ 15 Abs 3) -/

/-- § 15 Abs 3 Satz 1 FHG: Der Prüfungssenat hat wenigstens drei Personen. -/
def senatZulaessig (n : Nat) : Bool := decide (3 ≤ n)

/-- § 15 Abs 3 Satz 2 FHG: Bei einer geraden Anzahl der Senatsmitglieder ist der oder dem Vorsitzenden ein Dirimierungsrecht einzuräumen. -/
def dirimierungNoetig (n : Nat) : Bool := decide (3 ≤ n) && decide (n % 2 = 0)

/-- Grenze beidseitig: drei Personen genügen, zwei nicht. -/
theorem senat_zulaessig :
    senatZulaessig 3 = true ∧ senatZulaessig 2 = false ∧ senatZulaessig 4 = true := by decide

/-- Beispiele: Dirimierungsrecht bei gerader Zahl. -/
theorem dirimierung_noetig :
    dirimierungNoetig 4 = true ∧ dirimierungNoetig 3 = false ∧ dirimierungNoetig 5 = false ∧ dirimierungNoetig 6 = true := by decide

/-! ## Wiederholung nach § 18 -/

/-- Lage vor dem nächsten Antritt. -/
inductive Lage where
  /-- Noch kein negativer Antritt: erster Antritt. -/
  | ersterAntritt
  /-- Erste Wiederholung (bei einer Prüfung einer Lehrveranstaltung nicht kommissionell; Gesamtprüfungen sind nach § 16 ohnehin kommissionell). -/
  | ersteWiederholung
  /-- Zweite Wiederholung (kommissionell bei einer Prüfung einer Lehrveranstaltung, Abs 1 Satz 1). -/
  | zweiteWiederholung
  /-- Weiterer Antritt auf Grund der Satzung (Form nicht im Gesetz geregelt). -/
  | zusaetzlichLautSatzung
  /-- § 18 sieht keine weitere Wiederholung vor. Das heißt nicht, dass das Gesetz den Ausschluss anordnet (Abs 5 setzt ihn nur voraus). -/
  | keineMehr
  deriving DecidableEq, Repr

/-- § 18 Abs 1 und 3 FHG: Lage nach `n` negativen Antritten, wenn die Satzung `zusaetzlich` weitere Wiederholungen vorsieht. Die Zahlen (zwei Wiederholungen) gelten für die
    abschließende Prüfung einer Lehrveranstaltung (Abs 1) und die Gesamtprüfungen (Abs 3, `lage` mit demselben Zählen, aber ohne kommissionelle zweite Wiederholung: die Gesamtprüfung ist nach § 16
    ohnehin kommissionell). -/
def lage (n zusaetzlich : Nat) : Lage :=
  if n = 0 then .ersterAntritt
  else if n = 1 then .ersteWiederholung
  else if n = 2 then .zweiteWiederholung
  else if n ≤ 2 + zusaetzlich then .zusaetzlichLautSatzung
  else .keineMehr

/-- Grenzen beidseitig und jeder Ausgang: nach zwei negativen Antritten die zweite Wiederholung, nach drei keine mehr (ohne Satzung); mit einer Zusatzmöglichkeit nach der Satzung eine,
    nach vier keine mehr. -/
theorem lage_beispiele :
    lage 0 0 = .ersterAntritt ∧ lage 1 0 = .ersteWiederholung ∧ lage 2 0 = .zweiteWiederholung ∧
    lage 3 0 = .keineMehr ∧ lage 3 1 = .zusaetzlichLautSatzung ∧ lage 4 1 = .keineMehr := by decide

/-- Hilfswert: Ob nach `n` negativen Antritten noch ein Antritt möglich ist. -/
def antrittMoeglich (n zusaetzlich : Nat) : Bool := lage n zusaetzlich != .keineMehr

/-- Satz: Nach `n` negativen Antritten ist ein weiterer Antritt genau dann möglich, wenn `n ≤ 2 + z` ist (zwei Wiederholungen nach dem Gesetz, `z` zusätzliche nach der Satzung). -/
theorem antrittMoeglich_iff (n z : Nat) : antrittMoeglich n z = true ↔ n ≤ 2 + z := by
  unfold antrittMoeglich lage
  by_cases h0 : n = 0 <;> by_cases h1 : n = 1 <;> by_cases h2 : n = 2 <;> by_cases h3 : n ≤ 2 + z <;>
    simp [h0, h1, h2, h3] <;> omega

/-- Satz (Satzung kann nur ausweiten): Mit mehr zusätzlichen Wiederholungen aus der Satzung ist nie weniger möglich. -/
theorem lage_satzung_mono (n z z' : Nat) (h : z ≤ z') (hm : antrittMoeglich n z = true) :
    antrittMoeglich n z' = true := by
  rw [antrittMoeglich_iff] at hm ⊢
  omega

/-- Satz: Ohne zusätzliche Möglichkeit in der Satzung gibt es genau drei Antritte (ein Erstantritt und zwei Wiederholungen): Nach `n` negativen Antritten ist ein weiterer
    Antritt genau dann möglich, wenn `n ≤ 2`. -/
theorem drei_antritte (n : Nat) : antrittMoeglich n 0 = true ↔ n ≤ 2 := by
  rw [antrittMoeglich_iff]

/-- Wiederholung des Studienjahres nach Wortlaut der geltenden Fassung (Abs 4 Satz 1): Das Recht besteht einmalig, nach negativer kommissioneller Prüfung. `schonGenutzt`: das Recht wurde
    schon einmal ausgeübt; `negativKommissionell`: die Wiederholung folgt einer negativ beurteilten kommissionellen Prüfung (Tatsachen). Ergebnis `.ja`: Recht besteht; `.nein`: nicht. -/
def jahrWiederholungWortlaut (schonGenutzt negativKommissionell : Bool) : Wertung :=
  Wertung.ofBool (!schonGenutzt && negativKommissionell)

/-- Wie `jahrWiederholungWortlaut`, aber mit dem Ermessen der Studiengangsleitung, wenn man den Rechtssatz RS0132736 (zur Fassung 2019) auf die geltende Fassung überträgt
    (Analogie, Parameter `uebertragung`: `.ja`: übertragen, `.nein`: nicht, `.offen`: nicht entschieden). `ermessen`: ob die Studiengangsleitung im Einzelfall zustimmt (Wertung). -/
def jahrWiederholungMitRS (schonGenutzt negativKommissionell : Bool) (uebertragung ermessen : Wertung) : Wertung :=
  match jahrWiederholungWortlaut schonGenutzt negativKommissionell with
  | .ja => Wertung.oder (Wertung.nicht uebertragung) ermessen
  | w => w

/-- Der Unterschied: Wer die Voraussetzungen erfüllt, hat nach dem Wortlaut das Recht (`.ja`); überträgt man den Rechtssatz und die Studiengangsleitung verweigert, ist das Ergebnis `.nein`
    (kein unbedingter Rechtsanspruch); überträgt man ihn nicht, bleibt es beim Wortlaut. -/
theorem wortlaut_ne_rs :
    jahrWiederholungWortlaut false true = .ja ∧
    jahrWiederholungMitRS false true .ja .nein = .nein ∧
    jahrWiederholungMitRS false true .nein .nein = .ja ∧
    jahrWiederholungMitRS false true .ja .ja = .ja ∧
    jahrWiederholungMitRS false true .offen .nein = .offen := by decide

/-- Fehlen die Voraussetzungen (schon genutzt oder keine negative kommissionelle Prüfung), besteht das Recht auch bei zustimmender Studiengangsleitung nicht (feststehend schlägt offen). -/
theorem jahrWiederholung_ohne_voraussetzung (u e : Wertung) :
    jahrWiederholungMitRS true true u e = .nein ∧ jahrWiederholungMitRS false false u e = .nein := by
  cases u <;> cases e <;> decide

open AustrianLawLean.Grundlagen.WertungSchnittstelle in
/-- Satz (Monotonie, Schnittstelle): Entscheidet man die Wertung zur Ermessensausübung der Studiengangsleitung, verfeinert sich das Ergebnis. -/
theorem jahrWiederholungMitRS_monoton (s n : Bool) (u : Wertung) :
    Monoton (fun e : Wertung => jahrWiederholungMitRS s n u e) := by
  intro a a' h
  simp only [Grundlagen.WertungSchnittstelle.Verfeinerbar.Verfeinert, Wertung.Verfeinert] at h ⊢
  cases s <;> cases n <;> cases u <;> cases a <;> cases a' <;> simp_all [jahrWiederholungMitRS, jahrWiederholungWortlaut, Wertung.ofBool, Wertung.oder, Wertung.nicht]

end AustrianLawLean.FHG.Pruefungen

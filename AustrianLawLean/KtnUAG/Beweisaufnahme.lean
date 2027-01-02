/-!
# Kärnten: Beschlüsse, Beugestrafen und Dauer der Beweisaufnahme (K-UAG § 8, § 9 Abs 2, § 36 Abs 1, § 40, § 44)

Keine Rechtsauskunft. Siehe README.

Quelle: Gesetz über Untersuchungsausschüsse des Kärntner Landtages (Gesetzesnummer 20000278), geltende Fassung am
2. Jänner 2027, RIS. Dokumentnummern: § 8 `LKT40010510`, § 9 `LKT40010511`, § 36 `LKT40010538`, § 40 `LKT40010542`
(Fassung seit 27. Februar 2016, nicht geändert), § 44 `LKT40010546`.

Wortlaut (wörtlich):
* **§ 8 Abs 1:** „Zu einem Beschluss des Untersuchungsausschusses ist, soweit in Abs. 2 nicht anderes bestimmt ist, die Anwesenheit von mindestens der Hälfte der Mitglieder und mehr als die Hälfte der abgegebenen Stimmen erforderlich.“
* **§ 8 Abs 2:** „Abweichend von Abs. 1 ist zu einem Beschluss über“ die Vertraulicherklärung einer nichtöffentlichen Sitzung (§ 9 Abs. 2) und die Bestellung eines Sachverständigen (§ 36 Abs. 1); „eine Mehrheit von zwei Dritteln der abgegebenen Stimmen erforderlich“ (der Schlussteil gilt für beide Punkte).
* **§ 10:** „Soweit dieses Gesetz nichts anderes bestimmt, ist das Gesetz über die Geschäftsordnung des Kärntner Landtages (K-LTGO), LGBl. Nr. 87/1996, in der jeweils geltenden Fassung, auf die Tätigkeit der Untersuchungsausschüsse anzuwenden.“ (`LKT40010512`)
* **§ 65 Abs 2 K-LTGO** (`LKT12004117`, wie im Modul `KLTGO.Beschluss`): „Stimmenthaltung gilt als Gegenstimme.“
* **§ 36 Abs 1 (Auszug):** „… kann der Untersuchungsausschuss diesen mit einer Mehrheit von zwei Dritteln der abgegebenen Stimmen bestellen.“
* **§ 40 Abs 1:** „Die Beweisaufnahme endet, sofern dies nicht früher mit Feststellung des Obmanns gemäß § 11 Abs. 3 geschieht, spätestens zwölf Monate nach dem Tag der Einsetzung des Untersuchungsausschusses, …“
* **§ 40 Abs 2:** „Sofern die Beweisaufnahme nicht vorher gesetzlich endet, darf sie vor Ablauf der zwölfmonatigen Frist gemäß Abs. 1 erster Satz durch Beschluss des Untersuchungsausschusses einmalig um höchstens sechs Monate verlängert werden.“
* **§ 44 Abs 1:** „Als Beugestrafe wegen Nichtbefolgung einer Ladung als Auskunftsperson kommt eine Geldstrafe in der Höhe von 500 Euro bis 5.000 Euro, im Wiederholungsfall in der Höhe von 2.000 Euro bis 10.000 Euro in Betracht.“
* **§ 44 Abs 2:** „Als Beugestrafe wegen ungerechtfertigter Verweigerung der Aussage zu einer zulässigen Frage kommt eine Geldstrafe bis zu 1.000 Euro in Betracht.“

## Geltungsbeginn

Die Funktionen gelten für die geltende Fassung. Frühere Fassungen dieser Vorschriften sind nicht verglichen.

**Übergang:** Nach Anl. 1, Artikel IV Abs 3 (Novelle LGBl Nr 18/2024) wird ein Ausschuss, der beim Inkrafttreten schon beantragt
oder eingesetzt war, nach der bis dahin geltenden Rechtslage geführt. Die Funktionen sind für Ausschüsse gedacht, deren
Verfahren nach dem 8. März 2024 begonnen hat. Ob ein Ausschuss davor begonnen hat, ist keine Eingabe dieses Moduls (`offen`).

## Lesarten

**Abgegebene Stimmen (§ 8 Abs 1):** § 8 Abs 1 sagt nicht, ob eine Stimmenthaltung eine abgegebene Stimme ist. Das Modell bildet
beides: `enthaltungZaehlt = false` zählt nur Ja und Nein, `true` zählt die Enthaltungen in den Nenner der Mehrheit, nicht als Ja.
Beispiel unten: zehn Anwesende, vier Ja, drei Nein, drei Enthaltungen. Bei der ersten Lesart genügen die Ja-Stimmen (4 von 7),
bei der zweiten nicht (4 von 10 ist nicht mehr als die Hälfte).

**Geschäftsordnung des Landtages:** Nach § 10 gilt das Gesetz über die Geschäftsordnung des Kärntner Landtages (K-LTGO)
subsidiär, „Soweit dieses Gesetz nichts anderes bestimmt“. § 65 Abs 2 K-LTGO sagt: „Stimmenthaltung gilt als Gegenstimme.“
Das spricht für die zweite Lesart (`true`), weil eine Gegenstimme im Nenner steht und nicht als Ja zählt (im Modell ist die Enthaltung wie eine Nein-Stimme zu zählen, die Schwelle bleibt gleich). Ob § 65 Abs 2 auf
Ausschüsse passt, sagt der Text des K-UAG nicht; das Modell entscheidet es nicht. Welche Lesart gilt, ist deshalb `offen`
(die Geschäftsordnung stützt die zweite).

**Anwesenheit bei Abs 2 (offen):** § 8 Abs 2 nennt nur die Mehrheit der abgegebenen Stimmen. Ob das Anwesenheitsquorum des
Abs 1 auch für die Zwei-Drittel-Fälle gilt, sagt der Text nicht; die Funktion `zweiDrittelMehrheit` prüft es nicht (`offen`).

**Leere Abstimmung (§ 8 Abs 2):** Zwei Drittel von null Stimmen sind nicht als Beschluss gemeint; das Modell verlangt mindestens
eine abgegebene Stimme.

## Rechtsprechung

Abfrage im RIS nach dem Titel des Gesetzes (Vwgh, Lvwg, Vfgh): keine Entscheidung zu §§ 8, 36, 40 oder 44 dieses Gesetzes.

## Befunde

* **Zwei Drittel nur mit Stimmen (`zweiDrittel_ohne_stimmen`):** Null Stimmen erreichen keine Zwei-Drittel-Mehrheit.
* **Zwei Drittel sind mehr als die Hälfte (`zweiDrittel_impl_mehrheit`):** Jede Vertraulicherklärung und jede Bestellung
  mit zwei Dritteln der abgegebenen Stimmen erreicht auch die einfache Mehrheit, nicht umgekehrt (zwei von drei gegen eins).
* **Enthaltung als Lesart (`enthaltung_entscheidet`):** Bei der Beschlussmehrheit entscheidet die Lesart der Enthaltung
  über das Ergebnis; das Beispiel zeigt einen Fall, in dem beide Lesarten verschieden ausgehen. Die Geschäftsordnung
  (§ 10 mit § 65 Abs 2 K-LTGO) stützt die zweite Lesart, der Ausschuss-Text tut es nicht ausdrücklich.
* **Beugestrafe erstmals und wiederholt (`wiederholt_unter_2000_nein`):** Nach einer Wiederholung gilt die höhere
  Untergrenze von 2 000 Euro. 1 500 Euro sind erstmals zulässig, im Wiederholungsfall nicht.
* **Zwölf Monate und eine Verlängerung (`zweite_verlaengerung_nein`):** Die Beweisaufnahme endet nach höchstens 18 Monaten,
  und die Verlängerung ist einmal möglich.

## Nicht modelliert

* § 9 Abs 1 und 3 (Öffentlichkeit, Rechtsbeistand, Regierungsmitglieder bei nichtöffentlichen Sitzungen):
  nicht modelliert, weil sie keine Schwelle nennen.
* § 40 Abs 1 Satz 1 vorletzter Halbsatz: „jedenfalls aber fünf Monate vor Ablauf der Gesetzgebungsperiode“ und das Ende bei
  Auflösung des Landtages (Art 14 K-LVG). Diese Fristen hängen an Wahltermin und Landtagsperiode und brauchen das Datum der
  Einsetzung; nicht gerechnet.
* § 40 Abs 1 (Feststellung des Obmanns nach § 11 Abs 3): ein früheres Ende ist nicht modelliert.
* § 32 (Einwendungen gegen die Niederschrift, eine Woche ab Übermittlung) und § 46 Abs 2, § 47 Abs 2 (Fristen zum
  Landesverwaltungsgericht): Fristenlauf nicht modelliert; die Zählweise (Kalender oder Werktage, Ende an Feiertagen) ist nicht geprüft.
* § 40 Abs 2: Die Verlängerung setzt voraus, dass die Beweisaufnahme nicht vorher gesetzlich endet (Auflösung, Ende der
  Periode). Das ist eine Annahme, keine Eingabe: `verlaengerungZulaessig` prüft es nicht.
* § 44 hat keine Untergrenze in Abs 2 (bis zu 1 000 Euro): das Modell zeigt nur die Obergrenze.
* Die Ladung selbst (§ 15 bis § 17) und die Sachverständigen-Gebühren (§ 43): nicht modelliert.
* § 34 und § 34a (Vorlage von Akten durch Behörden, Anstalten und Unternehmungen, Frist von zwei Wochen, Beteiligung ab
  50 v.H.): nicht modelliert. Zu § 34a ist eine Entscheidung gefunden, die das Gebiet berührt, aber nicht § 34a selbst
  auslegt: VfGH UA5/2015 (ECLI:AT:VFGH:2015:UA5.2015, 1. Juli 2015) über die Akten einer Landesholding ohne hoheitliche
  Befugnisse und den Organbegriff des Art 53 Abs 3 B-VG. Sie bleibt für eine spätere Fassung von § 34a zu lesen.
* Übergang nach Anl. 1 Art IV Abs 3 (siehe Geltungsbeginn): kein Eingabewert für den Stand vor dem Inkrafttreten.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: K-UAG § 8, § 36 Abs 1, § 40, § 44: Beschluss, Zwei-Drittel-Mehrheit, Dauer der Beweisaufnahme, Beugestrafe | `beschlussGueltig`, `zweiDrittelMehrheit`, `verlaengerungZulaessig`, `beugestrafeLadungZulaessig`

namespace AustrianLawLean.KtnUAG.Beweisaufnahme

/-- Beschluss des Ausschusses (§ 8 Abs 1): Mindestens die Hälfte der `n` Mitglieder ist anwesend (`n ≤ 2 · anwesend`), und
    mehr als die Hälfte der abgegebenen Stimmen ist Ja (`abgegeben < 2 · ja`). Abgegeben sind Ja und Nein; mit
    `enthaltungZaehlt` zählen zusätzlich die `enthaltung` (Lesart, siehe Kopf). Anwesend kann nicht mehr als `n` sein;
    sonst gibt die Funktion `false`. -/
def beschlussGueltig (n anwesend ja nein enthaltung : Nat) (enthaltungZaehlt : Bool) : Bool :=
  let abgegeben := if enthaltungZaehlt then ja + nein + enthaltung else ja + nein
  decide (anwesend ≤ n) && decide (n ≤ 2 * anwesend) && decide (0 < abgegeben) && decide (abgegeben < 2 * ja)

/-- Zwei Drittel der abgegebenen Stimmen (§ 8 Abs 2 für die Vertraulicherklärung nach § 9 Abs 2 und die Bestellung nach
    § 36 Abs 1): `ja` von `abgegeben` Stimmen, mit mindestens einer Stimme und `2 · abgegeben ≤ 3 · ja`. -/
def zweiDrittelMehrheit (ja abgegeben : Nat) : Bool :=
  decide (0 < abgegeben) && decide (2 * abgegeben ≤ 3 * ja)

/-- Verlängerung der Beweisaufnahme (§ 40 Abs 2): einmal, vor Ablauf der Frist, um höchstens sechs Monate. -/
def verlaengerungZulaessig (schonVerlaengert vorAblauf : Bool) (monate : Nat) : Bool :=
  !schonVerlaengert && vorAblauf && decide (1 ≤ monate) && decide (monate ≤ 6)

/-- Höchstdauer der Beweisaufnahme in Monaten nach der Einsetzung (§ 40 Abs 1 und 2): zwölf, mit Verlängerung achtzehn. -/
def hoechstdauerMonate (verlaengert : Bool) : Nat :=
  if verlaengert then 18 else 12

/-- Beugestrafe für eine Ladung (§ 44 Abs 1): 500 bis 5 000 Euro, im Wiederholungsfall 2 000 bis 10 000 Euro. Beträge in
    ganzen Euro. -/
def beugestrafeRahmen (wiederholt : Bool) : Nat × Nat :=
  if wiederholt then (2000, 10000) else (500, 5000)

/-- Beugestrafe für ein Ladung-Nichterscheinen innerhalb des Rahmens (§ 44 Abs 1). -/
def beugestrafeLadungZulaessig (wiederholt : Bool) (betrag : Nat) : Bool :=
  decide ((beugestrafeRahmen wiederholt).1 ≤ betrag) && decide (betrag ≤ (beugestrafeRahmen wiederholt).2)

/-- Beugestrafe wegen Aussageverweigerung (§ 44 Abs 2): bis zu 1 000 Euro. -/
def beugestrafeVerweigerungZulaessig (betrag : Nat) : Bool :=
  decide (betrag ≤ 1000)

-- Beschluss (§ 8 Abs 1)

theorem beschluss_halbe_anwesend : beschlussGueltig 36 18 10 8 0 false = true ∧
    beschlussGueltig 36 17 10 8 0 false = false := by
  decide

/-- Enthaltung als Lesart: Bei zehn Anwesenden und 4 Ja, 3 Nein, 3 Enthaltungen entscheidet die Lesart über den Beschluss. -/
theorem enthaltung_entscheidet : beschlussGueltig 10 10 4 3 3 false = true ∧
    beschlussGueltig 10 10 4 3 3 true = false := by
  decide

-- Zwei Drittel (§ 8 Abs 2, § 9 Abs 2, § 36 Abs 1)

theorem zweiDrittel_zwei_von_drei : zweiDrittelMehrheit 2 3 = true ∧ zweiDrittelMehrheit 1 2 = false := by
  decide

theorem zweiDrittel_ohne_stimmen : zweiDrittelMehrheit 0 0 = false := by
  decide

/-- Zwei Drittel sind mehr als die Hälfte: Aus `2 · abgegeben ≤ 3 · ja` und mindestens einer Stimme folgt `abgegeben < 2 · ja`. -/
theorem zweiDrittel_impl_mehrheit (ja abgegeben : Nat) (h : zweiDrittelMehrheit ja abgegeben = true) :
    abgegeben < 2 * ja := by
  simp only [zweiDrittelMehrheit, Bool.and_eq_true, decide_eq_true_eq] at h
  omega

-- Dauer (§ 40)

theorem verlaengerung_sechs_ja : verlaengerungZulaessig false true 6 = true ∧
    verlaengerungZulaessig false true 7 = false := by
  decide

theorem zweite_verlaengerung_nein : verlaengerungZulaessig true true 3 = false := by
  decide

theorem hoechstdauer_achtzehn : hoechstdauerMonate true = 18 ∧ hoechstdauerMonate false = 12 := by
  decide

-- Beugestrafe (§ 44)

theorem wiederholt_unter_2000_nein : beugestrafeLadungZulaessig true 1500 = false ∧
    beugestrafeLadungZulaessig false 1500 = true := by
  decide

theorem ladung_strafe_obergrenze : beugestrafeLadungZulaessig false 5000 = true ∧
    beugestrafeLadungZulaessig false 5001 = false := by
  decide

theorem verweigerung_bis_1000 : beugestrafeVerweigerungZulaessig 1000 = true ∧
    beugestrafeVerweigerungZulaessig 1001 = false := by
  decide

end AustrianLawLean.KtnUAG.Beweisaufnahme

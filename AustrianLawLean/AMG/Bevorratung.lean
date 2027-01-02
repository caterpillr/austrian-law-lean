import AustrianLawLean.Grundlagen.Datum

/-!
# Arzneimittel: Entschädigung für Bevorratung, befristet bis 31. Dezember 2027 (§§ 94k, 94l, § 95 Abs 23 AMG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Arzneimittelgesetz (AMG, Gesetzesnummer `10010441`): § 94k (`NOR40259210`), § 94l (`NOR40259211`), § 95 (`NOR40271157`).
Die Paragraphen 94k und 94l stehen in der Fassung vom 9. Dezember 2026 im Gesetz, bei einer Abfrage mit Fassungsdatum 1. Juni 2028 dagegen nicht mehr (die Liste der Bestimmungen nennt
„bis 2027-12-31“). Nach den Fassungsabfragen des RIS gibt es § 94k erst ab 1. Jänner 2024 (am 31. Dezember 2023 „nichts gefunden“, am 1. Jänner 2024 vorhanden; das Gesetz nennt nur „dem der Kundmachung folgenden Tag“ des BGBl. I Nr. 193/2023). Das ist die „zweite Fassung“ dieses Moduls: Bis 31. Dezember 2027 gelten die Bestimmungen, danach sind sie ausgelaufen und nur auf die bis dahin entstandenen Ansprüche weiter anwendbar.

Zitate:
* **§ 94k Abs 1 AMG:** „Wird der Zulassungsinhaber, der Inhaber einer Registrierung, der Arzneimittel-Großhändler oder Arzneimittel-Vollgroßhändler auf Grund einer Verordnung gemäß § 57a Abs. 2 zur
  Bevorratung von Arzneispezialitäten verpflichtet, gebührt ihm auf Antrag eine Entschädigung für die dadurch entstandenen, über die für die Deckung des Bedarfs der Patienten im Inland übliche
  Bevorratung hinausgehenden, Mehrkosten.“
* **§ 94k Abs 2 AMG:** „Mehrkosten gemäß Abs. 1 sind 1. entstandene Mehrkosten für die Lagerung, höchstens jedoch in Hohe von 5 % des Fabrikabgabepreises pro Arzneispezialität, und 2. Kosten in Höhe des
  3-Monats-Euribor-Satzes zuzüglich 0,25 Prozentpunkte, berechnet auf den Fabrikabgabepreis pro Arzneispezialität.“
* **§ 94k Abs 3 AMG:** „Der Antrag ist bis 31. Dezember jedes Jahres für die im Vorjahr anfallenden Kosten zu stellen.“ Nach § 94l Abs 3 („§ 94k Abs. 3 bis 6 gilt.“) gilt das auch für die Entschädigung nach § 94l.
* **§ 94l Abs 1 und 2 AMG:** „Wird der Arzneimittel-Großhändler oder Arzneimittel-Vollgroßhändler auf Grund einer Verordnung gemäß § 57a Abs. 3 zur Bevorratung von Wirk- oder Hilfsstoffen verpflichtet,
  gebührt ihm auf Antrag eine Entschädigung für die Kosten von auf Grund einer Überschreitung des Verfalldatums nicht abgegebener Wirkstoffe.“ „Kosten gemäß Abs. 1 sind 1. der Einkaufspreis des nicht abgegebenen
  Wirkstoffs, 2. Kosten in Höhe des 3-Monats-Euribor-Satzes zuzüglich 0,25 Prozentpunkte, berechnet auf den Einkaufspreis des nicht abgegebenen Wirkstoffs, 3. Entsorgungskosten, und 4. entstandene Lagerkosten,
  höchstens jedoch in Höhe von 5 % des Einkaufspreises, abzüglich des aus dem Verkauf des zu bevorratenden Wirkstoffs erzielten Gewinns.“
* **§ 95 Abs 23 AMG:** „§ 94k und § 94l in der Fassung des Bundesgesetzes BGBl. I Nr. 193/2023 treten mit dem der Kundmachung folgenden Tag in Kraft und mit 31. Dezember 2027 außer Kraft. Sie sind auf
  Ansprüche, die bis zum Ablauf des 31. Dezember 2027 entstanden sind, weiterhin anwendbar.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "AMG §94k" --gericht Vwgh` (0 Treffer, 9. Dezember 2026). Eine Rechtsprechung zu den Entschädigungsansprüchen wurde nicht gefunden.

## Spannungen

### § 94l Abs 2: Wovon wird der Gewinn abgezogen?

**Art:** Materialien

**Wortlaut:** „abzüglich des aus dem Verkauf des zu bevorratenden Wirkstoffs erzielten Gewinns“ steht als Schlussteil nach der Aufzählung Z 1 bis 4, gehört im RIS also zu allen Ziffern. **Rechtsprechung:** keine
gefunden. Materialien (AB 2367 BlgNR XXVII. GP zu § 94l): „Im Gegensatz zur Bevorratung der Endprodukte fließen bei der Lagerung von Wirkstoffen die Mehrkosten (insbesondere laufende Lagerkosten) in die Gestaltung des
Preises ein, sodass die Kosten für die verpflichtende Lagerung durch den Verkauf gedeckt werden.“ und zu ersetzen seien „der Wert der verfallenen Wirkstoffe (in Höhe des Einkaufspreises), die Mehrkosten für das gebundene
Kapital sowie die Entsorgungskosten“. **Modell:** Beide Lesarten; Abzug von der Summe (Schlussteil) als untere, Abzug nur von den Lagerkosten als obere Grenze.

## Annahmen (Lesart)

* **Verpflichtung und Antrag:** Dass die Pflicht zur Bevorratung aus einer Verordnung nach § 57a besteht, der Antragsteller zu den genannten gehört und der Antrag gestellt ist, setzt die Rechnung voraus.
* **Zeitpunkt der Entstehung:** Wann der Anspruch „entstanden“ ist (mit der Pflicht aus der Verordnung, mit dem Anfall der Kosten oder mit dem Antrag), sagt das Gesetz nicht; das Modell nimmt den Tag der Entstehung als Parameter (`entstehung`).
* **Euribor:** Der 3-Monats-Euribor-Satz ist ein Marktwert, den das Gesetz nicht festlegt; Parameter in Basispunkten (`euribor3MBp`, ganzzahlig, 1 Basispunkt = 0,01 Prozentpunkte). Ein negativer Gesamtsatz wird als null genommen (kein Abzug von den Mehrkosten, Annahme).
* **Zeitraum der Zinskosten:** Der Wortlaut nennt keinen Zeitraum („berechnet auf den Fabrikabgabepreis pro Arzneispezialität“). Das Modell wendet den Satz auf den Preis an, ohne Zeitanteil (die Zeit, für die bevorratet wurde, ist nicht modelliert; ein Jahressatz auf einen kürzeren
  Zeitraum wäre geringer).
* **Rundung:** Beträge in ganzen Cent, abgerundet (5 % und Zinsen); das Gesetz sagt nichts zur Rundung.
* **§ 94l Abs 2, Abzug des Gewinns:** Siehe Spannungen. Bis zur Höhe der gedeckelten Lagerkosten geben beide Lesarten dasselbe; übersteigt der Gewinn sie, gibt das Modell die Spanne.
* **Anspruch erst ab 1. Jänner 2024:** Ein Anspruch, der vor dem Inkrafttreten der §§ 94k und 94l entstanden sein soll, besteht nach ihnen nicht (`ersterTag`, 1. Jänner 2024, aus den Fassungsabfragen des RIS erschlossen, nicht aus dem Bundesgesetzblatt gelesen).
* **Fristende der Antragsfrist:** Das Modell verschiebt den 31. Dezember nicht, wenn er auf einen Samstag, Sonntag oder Feiertag fällt (der 31. Dezember 2028 ist ein Sonntag); ob § 33 Abs 2 AVG auf diese Antragsfrist anzuwenden ist und den Antrag bis zum nächsten Werktag zuließe, ist offen (keine Rechtsprechung gefunden). Das Modell ist hier strenger als das Gesetz vielleicht verlangt (Lesart).
* **Antragsfrist:** „bis 31. Dezember jedes Jahres für die im Vorjahr anfallenden Kosten“: Für die Kosten des Jahres `j` ist der Antrag bis 31. Dezember des Jahres `j + 1` zu stellen; ob der Antrag nach dem Außerkrafttreten für Kosten des Jahres 2027 noch bis 31. Dezember 2028
  gestellt werden kann, folgt aus der Weiteranwendung nach § 95 Abs 23 (Lesart).

## Befunde

* **Befristung (`keine_neuen_ansprueche_ab_2028`):** Ein Anspruch, der nach dem 31. Dezember 2027 entsteht, besteht nach den §§ 94k und 94l nicht mehr; was vorher entstanden ist, bleibt anwendbar (`alte_ansprueche_bleiben`).
* **Beide Fassungen geben für Altansprüche dasselbe (`fassungen_gleich_fuer_altansprueche`):** Für einen Anspruch, der zwischen 1. Jänner 2024 und 31. Dezember 2027 entstanden ist, ist die Anwendbarkeit in der Fassung vom 9. Dezember 2026 und in der Fassung von 2028 gleich. Das folgt nur daraus, dass `anwendbar` vom Tag der Entstehung abhängt und nicht vom Stichtag der Fassung (ausgewiesen: entfaltet die Definition; die Weiteranwendung selbst steht in § 95 Abs 23).
* **Sätze, die nur die Definition entfalten**, sind in den Docstrings als „ausgewiesen“ gekennzeichnet (`keine_neuen_ansprueche_ab_2028`, `alte_ansprueche_bleiben`, `fassungen_gleich_fuer_altansprueche`, `lager_gedeckelt`).
* **Die Lagerkosten sind gedeckelt (`lager_gedeckelt`):** Der Lagerkostenteil der Mehrkosten nach § 94k überschreitet nie 5 % des Fabrikabgabepreises.
* **Antragsfrist (`antrag_beispiele`):** Für Kosten des Jahres 2026 ist der Antrag bis 31. Dezember 2027 zu stellen.

## Nicht modelliert

* @nicht-modelliert p94k/abs3/satz2: Beilage der Nachweise zum Antrag.
* @nicht-modelliert p94k/abs3/satz3: Bestätigung durch einen unabhängigen Wirtschaftsprüfer; Nachweisvorschrift.
* @nicht-modelliert p94k/abs4: Nichtigkeit von Bescheiden bei unrichtigen Angaben (§ 68 Abs 4 Z 4 AVG); Wirkung richtet sich nach dem AVG.
* @nicht-modelliert p94k/abs5: Zuständigkeit des Bundesamts.
* @nicht-modelliert p94k/abs6: Verordnungsermächtigung.
* Die Verordnung nach § 57a Abs 2 und 3 (Pflicht zur Bevorratung selbst: ob und wann sie besteht, Umfang), die Frage, welche Mehrkosten über die übliche Bevorratung „hinausgehen“, der Nachweis der Kosten durch einen unabhängigen Wirtschaftsprüfer (§ 94k Abs 3 Satz 2 und 3), die Nichtigkeit
  von Bescheiden bei unrichtigen Angaben (Abs 4), die Verordnung zur Berechnung (Abs 6), das Verfahren vor dem Bundesamt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 94k, 94l, § 95 Abs 23 AMG (Entschädigung für Bevorratung, befristet bis 31. Dezember 2027, zwei Fassungen, Antragsfrist, Deckel 5 Prozent, Euribor) | `keine_neuen_ansprueche_ab_2028`, `alte_ansprueche_bleiben`, `keine_ansprueche_vor_2024`, `fassungen_gleich_fuer_altansprueche`, `lager_gedeckelt`

namespace AustrianLawLean.AMG.Bevorratung

open AustrianLawLean.Grundlagen (Datum)

/-- Der letzte Tag, an dem ein Anspruch noch „bis zum Ablauf des 31. Dezember 2027“ entstehen kann (§ 95 Abs 23). -/
def letzterTag : Datum := ⟨2027, 12, 31⟩

/-- Der erste Tag, an dem §§ 94k und 94l im Gesetz stehen (1. Jänner 2024; aus den Fassungsabfragen des RIS erschlossen, siehe Dateikopf). -/
def ersterTag : Datum := ⟨2024, 1, 1⟩

/-- Gelten §§ 94k und 94l am Stichtag der Fassung noch im Gesetz? Sie treten mit 31. Dezember 2027 außer Kraft (§ 95 Abs 23): bis dahin ja. -/
def imGesetz (stichtag : Datum) : Bool := Datum.le stichtag letzterTag

/-- Sind §§ 94k und 94l auf einen Anspruch anzuwenden, der am Tag `entstehung` entstanden ist? Ja, wenn er nach dem Inkrafttreten (`ersterTag`) und bis zum Ablauf des 31. Dezember 2027 entstanden ist (§ 95 Abs 23 Satz 2); die Fassung
    des Stichtags spielt dann keine Rolle, weil die Weiteranwendung auch nach dem Außerkrafttreten gilt.
    * @key p95/abs23/satz1
    * @key p95/abs23/satz2 -/
def anwendbar (entstehung : Datum) : Bool := Datum.le ersterTag entstehung && Datum.le entstehung letzterTag

/-- Ergebnis: Betrag in Cent oder kein Anspruch nach diesen Paragraphen. -/
inductive Entschaedigung where
  /-- Der Anspruch besteht mit diesem Betrag (Cent). -/
  | betrag (cent : Nat)
  /-- Kein Anspruch nach §§ 94k, 94l: Der Anspruch ist vor dem 1. Jänner 2024 oder nach dem 31. Dezember 2027 entstanden. -/
  | keinAnspruch
  /-- Die Höhe hängt von der Lesart ab (§ 94l Abs 2, Abzug des Gewinns): zwischen `unten` und `oben` (Cent). -/
  | spanne (unten oben : Nat)
  deriving DecidableEq, Repr

/-- Der Zinssatz in Basispunkten: 3-Monats-Euribor-Satz zuzüglich 0,25 Prozentpunkte (25 Basispunkte); ein negativer Wert wird als 0 genommen (Annahme). -/
def zinssatzBp (euribor3MBp : Int) : Nat := (euribor3MBp + 25).toNat

/-- Zinskosten auf einen Preis in Cent (§ 94k Abs 2 Z 2, § 94l Abs 2 Z 2): Preis mal Satz, abgerundet, ohne Zeitanteil (siehe Dateikopf). -/
def zinsen (preisCent : Nat) (euribor3MBp : Int) : Nat := preisCent * zinssatzBp euribor3MBp / 10000

/-- Der gedeckelte Lagerkostenteil: tatsächliche Mehrkosten, höchstens 5 % des Preises (§ 94k Abs 2 Z 1 und § 94l Abs 2 Z 4), abgerundet. -/
def lagerGedeckelt (lagerCent preisCent : Nat) : Nat := min lagerCent (preisCent * 5 / 100)

/-- § 94k Abs 1 und 2: Entschädigung für die Mehrkosten der Bevorratung einer Arzneispezialität, in Cent. `lagerMehrkostenCent`: tatsächlich entstandene Mehrkosten der Lagerung, `fapCent`: Fabrikabgabepreis,
    `entstehung`: Tag der Entstehung des Anspruchs.
    * @key 10010441/p94k/abs1
    * @key p94k/abs2/satz1
    * @key p94k/abs2/z1
    * @key p94k/abs2/z2 -/
def mehrkosten (entstehung : Datum) (lagerMehrkostenCent fapCent : Nat) (euribor3MBp : Int) : Entschaedigung :=
  if anwendbar entstehung then .betrag (lagerGedeckelt lagerMehrkostenCent fapCent + zinsen fapCent euribor3MBp)
  else .keinAnspruch

/-- § 94l Abs 1 und 2: Entschädigung für nicht abgegebene Wirkstoffe, in Cent: Einkaufspreis, Zinsen darauf, Entsorgungskosten und gedeckelte Lagerkosten, abzüglich des Gewinns (nicht unter null). Übersteigt der Gewinn die Lagerkosten,
    ist die Höhe zwischen dem Abzug von der Summe und dem Abzug nur von den Lagerkosten offen.
    * @key p94l/abs1
    * @key p94l/abs2/satz1
    * @key p94l/abs2/z1
    * @key p94l/abs2/z2
    * @key p94l/abs2/z3
    * @key p94l/abs2/z4
    * @key p94l/abs2/s1 -/
def wirkstoffKosten (entstehung : Datum) (einkaufspreisCent entsorgungCent lagerCent gewinnCent : Nat) (euribor3MBp : Int) : Entschaedigung :=
  if anwendbar entstehung then
    let ohneLager := einkaufspreisCent + zinsen einkaufspreisCent euribor3MBp + entsorgungCent
    let lager := lagerGedeckelt lagerCent einkaufspreisCent
    if gewinnCent ≤ lager then .betrag (ohneLager + lager - gewinnCent) else .spanne (ohneLager + lager - gewinnCent) ohneLager
  else .keinAnspruch

/-- § 94k Abs 3: Der späteste Tag für den Antrag auf Entschädigung der Kosten des Jahres `kostenjahr`: der 31. Dezember des folgenden Jahres.
    * @key p94k/abs3/satz1
    * @key p94l/abs3 -/
def antragSpaetestens (kostenjahr : Nat) : Datum := ⟨kostenjahr + 1, 12, 31⟩

/-- Ist der Antrag am Tag `heute` für die Kosten des Jahres `kostenjahr` rechtzeitig? -/
def antragRechtzeitig (kostenjahr : Nat) (heute : Datum) : Bool := Datum.le heute (antragSpaetestens kostenjahr)

/-- Befund: Ein Anspruch, der nach dem 31. Dezember 2027 entsteht, besteht nach §§ 94k und 94l nicht mehr (ausgewiesen: entfaltet die Definition). -/
theorem keine_neuen_ansprueche_ab_2028 (e : Datum) (h : Datum.le e letzterTag = false) (l f : Nat) (z : Int) :
    mehrkosten e l f z = .keinAnspruch := by
  simp [mehrkosten, anwendbar, h]

/-- Befund: Ein zwischen 1. Jänner 2024 und dem Ablauf des 31. Dezember 2027 entstandener Anspruch bleibt anwendbar, auch nach dem Außerkrafttreten (ausgewiesen: entfaltet die Definition). -/
theorem alte_ansprueche_bleiben (e : Datum) (h0 : Datum.le ersterTag e = true) (h : Datum.le e letzterTag = true) (l f : Nat) (z : Int) :
    mehrkosten e l f z = .betrag (lagerGedeckelt l f + zinsen f z) := by
  simp [mehrkosten, anwendbar, h0, h]

/-- Befund: Ein Anspruch, der vor dem Inkrafttreten (1. Jänner 2024) entstanden sein soll, besteht nach §§ 94k und 94l nicht (ausgewiesen: entfaltet die Definition). -/
theorem keine_ansprueche_vor_2024 (e : Datum) (h : Datum.le ersterTag e = false) (l f : Nat) (z : Int) :
    mehrkosten e l f z = .keinAnspruch := by
  simp [mehrkosten, anwendbar, h]

/-- Befund (ausgewiesen: entfaltet die Definition): Für Altansprüche geben die Fassung vom 9. Dezember 2026 und die Fassung von 2028 dasselbe: Das Ergebnis hängt nur vom Tag der Entstehung ab, nicht vom Stichtag der Fassung; beide Fassungen
    sind hier als „im Gesetz“ bzw. „nicht mehr im Gesetz“ abgebildet (`imGesetz`). -/
theorem fassungen_gleich_fuer_altansprueche :
    imGesetz ⟨2026, 12, 9⟩ = true ∧ imGesetz ⟨2028, 6, 1⟩ = false ∧
    anwendbar ⟨2027, 12, 31⟩ = true ∧ anwendbar ⟨2028, 1, 1⟩ = false ∧
    anwendbar ⟨2024, 1, 1⟩ = true ∧ anwendbar ⟨2023, 12, 31⟩ = false := by
  decide

/-- Befund: Der Lagerkostenteil überschreitet nie 5 % des Preises (ausgewiesen: entfaltet die Definition). -/
theorem lager_gedeckelt (l f : Nat) : lagerGedeckelt l f ≤ f * 5 / 100 := Nat.min_le_right _ _

/-- Beispiele (fiktive Zahlen, Euribor 2,00 % = 200 Basispunkte, also Satz 2,25 %): Fabrikabgabepreis 100 Euro, Lagermehrkosten 8 Euro, entstanden im Jahr 2026: Lagerteil höchstens 5 Euro, Zinsen 2,25 Euro, zusammen 7,25 Euro
    (725 Cent). Mit Lagermehrkosten von 3 Euro: 3 + 2,25 = 5,25 Euro. Ein Anspruch von 2028: kein Anspruch. -/
theorem mehrkosten_beispiele :
    mehrkosten ⟨2026, 11, 1⟩ 800 10000 200 = .betrag 725 ∧
    mehrkosten ⟨2026, 11, 1⟩ 300 10000 200 = .betrag 525 ∧
    mehrkosten ⟨2027, 12, 31⟩ 800 10000 200 = .betrag 725 ∧
    mehrkosten ⟨2028, 1, 1⟩ 800 10000 200 = .keinAnspruch ∧
    mehrkosten ⟨2023, 12, 31⟩ 800 10000 200 = .keinAnspruch ∧
    mehrkosten ⟨2024, 1, 1⟩ 800 10000 200 = .betrag 725 ∧
    zinssatzBp 200 = 225 ∧ zinssatzBp (-100) = 0 := by
  decide

/-- Beispiel Wirkstoffe (fiktive Zahlen): Einkaufspreis 200 Euro, Entsorgung 10 Euro, Lagerkosten 15 Euro (gedeckelt auf 10 Euro), Gewinn 3 Euro, Euribor 2,00 %: 20 000 + 450 + 1 000 + (1 000 − 300) = 22 150 Cent. -/
theorem wirkstoff_beispiele :
    wirkstoffKosten ⟨2027, 6, 1⟩ 20000 1000 1500 300 200 = .betrag 22150 ∧
    wirkstoffKosten ⟨2028, 6, 1⟩ 20000 1000 1500 300 200 = .keinAnspruch ∧
    wirkstoffKosten ⟨2023, 12, 31⟩ 20000 1000 1500 300 200 = .keinAnspruch := by
  decide

/-- Gewinn bis zu den gedeckelten Lagerkosten (1 000) ist eindeutig; darüber gibt es eine Spanne zwischen Abzug von der Summe und nur von den Lagerkosten. -/
theorem wirkstoff_gewinn_ueber_lagerkosten :
    wirkstoffKosten ⟨2027, 6, 1⟩ 20000 1000 1500 1000 200 = .betrag 21450 ∧
    wirkstoffKosten ⟨2027, 6, 1⟩ 20000 1000 1500 1001 200 = .spanne 21449 21450 ∧
    wirkstoffKosten ⟨2027, 6, 1⟩ 20000 1000 1500 30000 200 = .spanne 0 21450 := by
  decide

/-- Beispiele zur Antragsfrist: Für Kosten des Jahres 2026 ist der Antrag bis 31. Dezember 2027 zu stellen. -/
theorem antrag_beispiele :
    antragSpaetestens 2026 = ⟨2027, 12, 31⟩ ∧ antragRechtzeitig 2026 ⟨2027, 12, 31⟩ = true ∧
    antragRechtzeitig 2026 ⟨2028, 1, 1⟩ = false := by
  decide

end AustrianLawLean.AMG.Bevorratung

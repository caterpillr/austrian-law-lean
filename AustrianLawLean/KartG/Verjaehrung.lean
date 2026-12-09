import AustrianLawLean.AVG.Fristen

/-!
# Kartellgesetz 2005: Verjährung der Geldbuße (§ 33 KartG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Kartellgesetz 2005 (KartG 2005) § 33 (`NOR40236039`). Eine Abfrage mit `--datum 2028-01-01`
liefert dieselbe Dokumentnummer; eine kundgemachte künftige Fassung gibt es nicht.

Zitate:
* **§ 33 Abs 1 KartG:** „Eine Geldbuße darf nur verhängt werden, wenn der Antrag binnen fünf Jahren ab Beendigung der Rechtsverletzung gestellt wurde. Diese
  Frist wird unterbrochen, sobald mindestens einem an der Rechtsverletzung beteiligten Unternehmer oder einer beteiligten Unternehmervereinigung eine auf Ermittlung
  oder Verfolgung der Rechtsverletzung gerichtete Handlung der Bundeswettbewerbsbehörde bekannt gegeben wird. Mit jeder Unterbrechung beginnt die Frist neu zu
  laufen; sie endet jedoch jedenfalls zehn Jahre ab Beendigung der Rechtsverletzung. Die Dauer eines Verfahrens vor einem Gericht wird in die Frist nicht
  eingerechnet.“
* **§ 33 Abs 2 KartG:** „Die Verjährung der Rechtsverletzung wird überdies für die Dauer eines Verfahrens vor einer Wettbewerbsbehörde eines EU-Mitgliedstaats oder
  EWR-Vertragsstaats oder vor der Kommission wegen desselben nach Art. 101 oder 102 AEUV verbotenen Verhaltens gehemmt. Die Hemmung der Verjährungsfrist beginnt mit
  der Mitteilung der ersten förmlichen Ermittlungshandlung an mindestens einen Unternehmer, gegen den sich das Verfahren richtet, und endet mit der Entscheidung
  über die Abstellung oder Feststellung, die Annahme einer Verpflichtungszusage oder die Geldbuße oder mit dem Abschluss eines bei einer Rechtsmittelinstanz
  anhängigen Verfahrens. Sie gilt für alle Unternehmer oder Unternehmervereinigungen, die an der Rechtsverletzung beteiligt waren. Die Verjährungsfrist endet jedoch
  jedenfalls zehn Jahre ab Beendigung der Rechtsverletzung.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "KartG 2005 §33" --gericht Justiz --text` (ein Rechtssatz):
* **OGH RS0130390** (zu § 33 KartG 2005): „Bei fortgesetzten Delikten, also solchen Verstößen, die aus mehreren Teilhandlungen bestehen, die in ihrer Begehungsweise gleichartig
  sind, in einem nahen zeitlichen Zusammenhang stehen und von einem Gesamtvorsatz getragen sind, beginnt die Verjährungsfrist erst mit Beendigung des letzten Teilakts zu laufen.“
  Das Modell nimmt als Beginn die „Beendigung der Rechtsverletzung“ als Eingabe (bei einem fortgesetzten Delikt: den Tag des letzten Teilakts).

## Modellannahmen

* Der Tag der Beendigung der Rechtsverletzung ist Eingabe. Die Frist von fünf Jahren endet am Tag gleicher Zahl fünf Jahre danach (`plusJahre`, mit Klemmregel für den 29. Februar); eine
  Verschiebung wegen Samstag, Sonntag oder Feiertag ist **nicht** modelliert (Lesart: eine Frist des materiellen Rechts; das Gesetz sagt dazu nichts).
* Die Unterbrechungen (Abs 1 Satz 2 und 3) sind eine nach Tagen **aufsteigend geordnete** Liste der Tage, an denen eine auf Ermittlung oder Verfolgung gerichtete Handlung der
  Bundeswettbewerbsbehörde mindestens einem Beteiligten bekannt gegeben wurde. Eine Unterbrechung wirkt nur, wenn sie innerhalb der gerade laufenden Frist liegt; sie lässt die Frist neu
  beginnen. Eine Unterbrechung nach Ablauf der Frist lässt die verjährte Rechtsverletzung nicht wieder aufleben (Lesart).
* Die Dauer eines Gerichtsverfahrens (Abs 1 letzter Satz) und die Hemmung nach Abs 2 (Verfahren einer anderen Wettbewerbsbehörde oder der Kommission) sind als Zahl von Tagen Eingabe; sie
  verlängern das Ende der fünfjährigen Frist. Die absolute Grenze von zehn Jahren nach der Beendigung gilt „jedenfalls“ und deckelt das Ergebnis, auch bei der Dauer eines Gerichtsverfahrens
  (Lesart; im Abs 1 steht der Satz über das Gericht nach dem Satz über die zehn Jahre).
* Der Antrag ist rechtzeitig, wenn der Tag der Antragstellung nicht nach dem Ende der Frist liegt.

## Befunde

* Jede Unterbrechung schiebt das Ende hinaus (`unterbrechung_beispiele`), aber nie über zehn Jahre nach der Beendigung (`nie_ueber_zehn_jahre`).
* Wird die Rechtsverletzung vier Jahre nach Beendigung durch ein Auskunftsverlangen unterbrochen, hat die Behörde wieder fünf Jahre, bis höchstens zehn Jahre nach Beendigung
  (`unterbrechung_beispiele`).
* Offen ist, ob die Dauer eines Gerichtsverfahrens die Zehnjahresgrenze hinausschieben kann: Abs 1 stellt den Satz über das Gericht hinter den Satz über die zehn Jahre, Abs 2 sagt für die Hemmung ausdrücklich „jedenfalls zehn Jahre“.
  `nie_ueber_zehn_jahre` gilt im Modell auch bei Gerichtsdauer; das ist die Lesart des Moduls (siehe Modellannahmen), keine Aussage des Gesetzes.
* **Ausgewiesen:** `nie_ueber_zehn_jahre` entfaltet `min` in `verjaehrungsEnde`; `verjaehrungsEnde_monoton` ist Monotonie derselben Definition. Gehalt haben nur die Beispiele.
* Die Hemmung wegen eines Verfahrens einer anderen Wettbewerbsbehörde verlängert die Frist nur bis zum Ende der zehn Jahre (`hemmung_beispiele`).

## Nicht modelliert

* Die Zurechnung der Unterbrechung auf alle Beteiligten (Abs 1: es genügt die Bekanntgabe an einen), die Verjährung von Zwangsgeldern und Strafen der Bundeswettbewerbsbehörde (WettbG § 11a),
  die Verjährung der Vollstreckung der Geldbuße, Beginn und Ende der Hemmung im Einzelnen, Verschiebung eines Fristendes auf einen Werktag.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.KartG.Verjaehrung

open AustrianLawLean.AVG.Fristen

/-- § 33 Abs 1 KartG: Das Ende der fünfjährigen Frist ohne Hemmung, wenn sie am Tag `beginn` beginnt und die Unterbrechungen `us` (aufsteigend) eintreten: Jede Unterbrechung innerhalb der laufenden
    Frist lässt die Frist neu beginnen. -/
def fristEnde5 (beginn : Tag) : List Tag → Tag
  | [] => (plusJahre (Datum.ofTag beginn) 5).toTag
  | u :: us =>
    if u ≤ (plusJahre (Datum.ofTag beginn) 5).toTag then fristEnde5 u us
    else (plusJahre (Datum.ofTag beginn) 5).toTag

/-- § 33 Abs 1 und 2 KartG: Das Ende der Verjährungsfrist: das Ende der Fünfjahresfrist (mit Unterbrechungen), verlängert um die Tage, die nicht eingerechnet werden (Gerichtsverfahren)
    oder die gehemmt sind (Abs 2), höchstens aber der Tag zehn Jahre nach Beendigung der Rechtsverletzung. -/
def verjaehrungsEnde (ende : Tag) (unterbrechungen : List Tag) (nichtEingerechnetTage : Nat) : Tag :=
  min (fristEnde5 ende unterbrechungen + nichtEingerechnetTage) (plusJahre (Datum.ofTag ende) 10).toTag

/-- Das Ergebnis der Prüfung der Verjährung. -/
inductive Antrag where
  /-- Der Antrag auf Verhängung einer Geldbuße ist rechtzeitig gestellt. -/
  | rechtzeitig
  /-- Verjährt: Der Antrag wurde nach dem Ende der Frist gestellt. -/
  | verjaehrt
  deriving DecidableEq, Repr

/-- § 33 Abs 1 KartG: Der Antrag am Tag antragAm ist rechtzeitig, wenn er nicht nach dem Ende der Verjährungsfrist gestellt wird. -/
def pruefe (ende : Tag) (unterbrechungen : List Tag) (nichtEingerechnetTage : Nat) (antragAm : Tag) : Antrag :=
  if antragAm ≤ verjaehrungsEnde ende unterbrechungen nichtEingerechnetTage then .rechtzeitig else .verjaehrt

/-- Die absolute Grenze: Ein Antrag nach Ablauf von zehn Jahren seit der Beendigung der Rechtsverletzung ist immer verjährt, was auch unterbrochen oder gehemmt wurde
    (für die Hemmung nach Abs 2 sagt das der Wortlaut; für die Dauer eines Gerichtsverfahrens nach Abs 1 ist es die Lesart dieses Moduls). Ausgewiesen: entfaltet `min`. -/
theorem nie_ueber_zehn_jahre (ende : Tag) (us : List Tag) (n antragAm : Tag) (h : (plusJahre (Datum.ofTag ende) 10).toTag < antragAm) :
    pruefe ende us n antragAm = .verjaehrt := by
  have h2 := Nat.min_le_right (fristEnde5 ende us + n) (plusJahre (Datum.ofTag ende) 10).toTag
  have h3 : ¬ antragAm ≤ verjaehrungsEnde ende us n := by
    unfold verjaehrungsEnde
    exact Nat.not_le.2 (Nat.lt_of_le_of_lt h2 h)
  simp [pruefe, h3]

/-- Eine längere Hemmung oder Nichteinrechnung verkürzt die Frist nie: Das Ende der Verjährungsfrist ist monoton in den nicht eingerechneten Tagen. -/
theorem verjaehrungsEnde_monoton (ende : Tag) (us : List Tag) (n n' : Nat) (h : n ≤ n') :
    verjaehrungsEnde ende us n ≤ verjaehrungsEnde ende us n' := by
  unfold verjaehrungsEnde
  exact Nat.le_min.2 ⟨Nat.le_trans (Nat.min_le_left _ _) (by omega), Nat.min_le_right _ _⟩

/-- Beispiele: Ende der Rechtsverletzung am 1. März 2020: ohne Unterbrechung endet die Frist am 1. März 2025; wird am 1. März 2024 ein Auskunftsverlangen bekannt gegeben, am 1. März 2029; eine
    zweite Unterbrechung am 1. Juni 2028 schiebt sie weiter auf den 1. Juni 2033, aber die absolute Grenze ist der 1. März 2030. Eine Unterbrechung nach Ablauf (2. April 2025) ändert nichts. -/
theorem unterbrechung_beispiele :
    verjaehrungsEnde (tagNr 2020 3 1) [] 0 = tagNr 2025 3 1 ∧
    verjaehrungsEnde (tagNr 2020 3 1) [tagNr 2024 3 1] 0 = tagNr 2029 3 1 ∧
    verjaehrungsEnde (tagNr 2020 3 1) [tagNr 2024 3 1, tagNr 2028 6 1] 0 = tagNr 2030 3 1 ∧
    verjaehrungsEnde (tagNr 2020 3 1) [tagNr 2025 4 2] 0 = tagNr 2025 3 1 ∧
    pruefe (tagNr 2020 3 1) [] 0 (tagNr 2025 3 1) = .rechtzeitig ∧
    pruefe (tagNr 2020 3 1) [] 0 (tagNr 2025 3 2) = .verjaehrt ∧
    pruefe (tagNr 2020 3 1) [tagNr 2024 3 1] 0 (tagNr 2027 3 2) = .rechtzeitig := by
  decide

/-- Beispiele zur Hemmung und zur Nichteinrechnung: Läuft ein Verfahren der Kommission 400 Tage, verlängert sich die Frist (hier Ende 1. März 2020, Hemmung 400 Tage) auf den 5. April 2026;
    liegt die Verlängerung hinter der absoluten Grenze (1. März 2030), gilt die Grenze: 3 000 Tage Hemmung ergeben den 1. März 2030. -/
theorem hemmung_beispiele :
    verjaehrungsEnde (tagNr 2020 3 1) [] 400 = tagNr 2026 4 5 ∧
    verjaehrungsEnde (tagNr 2020 3 1) [] 3000 = tagNr 2030 3 1 := by
  decide

end AustrianLawLean.KartG.Verjaehrung

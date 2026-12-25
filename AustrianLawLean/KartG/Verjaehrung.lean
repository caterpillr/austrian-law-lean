import AustrianLawLean.AHG.Haftung
import AustrianLawLean.AVG.Fristen

/-!
# Kartellgesetz 2005: Verjährung der Geldbuße (§ 33 KartG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Kartellgesetz 2005 (KartG 2005) § 33 (`NOR40236039`). Eine Abfrage mit `--datum 2028-01-01`
liefert dieselbe Dokumentnummer; eine kundgemachte künftige Fassung gibt es nicht. Im Frühjahr 2020 galt § 33 mit demselben Text wie heute Abs 1 (`NOR40192501`, Abfrage mit `--datum 2020-04-15`); Abs 2 kam später dazu.
Dazu § 2 des 1. COVID-19-Justiz-Begleitgesetzes (`NOR40221458`), Fassung vom 1. Mai 2020.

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
* **§ 2 1. COVID-19-JuBG:** „Die Zeit vom Inkrafttreten dieses Bundesgesetzes bis zum Ablauf des 30. April 2020 wird in die Zeit, in der bei einem Gericht eine Klage oder ein Antrag zu erheben oder eine Erklärung abzugeben ist, nicht
  eingerechnet.“ In Kraft getreten ist das Gesetz am 22. März 2020 (`NOR40221468`).

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "KartG 2005 §33" --gericht Justiz --text` (ein Rechtssatz):
* **OGH RS0130390** (zu § 33 KartG 2005): »Bei fortgesetzten Delikten, also solchen Verstößen, die aus mehreren Teilhandlungen bestehen, die in ihrer Begehungsweise gleichartig
  sind, in einem nahen zeitlichen Zusammenhang stehen und von einem Gesamtvorsatz getragen sind, beginnt die Verjährungsfrist erst mit Beendigung des letzten Teilakts zu laufen.«
  Das Modell nimmt als Beginn die „Beendigung der Rechtsverletzung“ als Eingabe (bei einem fortgesetzten Delikt: den Tag des letzten Teilakts).

## Modellannahmen

* Der Tag der Beendigung der Rechtsverletzung ist Eingabe. Die Frist von fünf Jahren endet am Tag gleicher Zahl fünf Jahre danach (`plusJahre`, mit Klemmregel für den 29. Februar); eine
  Verschiebung wegen Samstag, Sonntag oder Feiertag ist **nicht** modelliert (Lesart: eine Frist des materiellen Rechts; das Gesetz sagt dazu nichts).
* Die Unterbrechungen (Abs 1 Satz 2 und 3) sind eine nach Tagen **aufsteigend geordnete** Liste der Tage, an denen eine auf Ermittlung oder Verfolgung gerichtete Handlung der
  Bundeswettbewerbsbehörde mindestens einem Beteiligten bekannt gegeben wurde. Eine Unterbrechung wirkt nur, wenn sie innerhalb der gerade laufenden Frist liegt; sie lässt die Frist neu
  beginnen. Eine Unterbrechung nach Ablauf der Frist lässt die verjährte Rechtsverletzung nicht wieder aufleben (Lesart).
* Die Dauer eines Gerichtsverfahrens (Abs 1 letzter Satz) und die Hemmung nach Abs 2 (Verfahren einer anderen Wettbewerbsbehörde oder der Kommission) sind als Zahl von Tagen Eingabe; sie
  verlängern das Ende der fünfjährigen Frist. Die absolute Grenze von zehn Jahren nach der Beendigung gilt „jedenfalls“ und deckelt das Ergebnis, auch bei der Dauer eines Gerichtsverfahrens
  (Lesart; im Abs 1 steht der Satz über das Gericht nach dem Satz über die zehn Jahre). **Die Gegenlesart** („zehn Jahre plus Gerichtsdauer“, `verjaehrungsEndeGerichtLesart`) ist
  ebenfalls vertretbar, siehe Befunde; welche gilt, ist nicht entschieden.
* **Frühjahr 2020:** Den Antrag auf eine Geldbuße stellen die Amtsparteien beim Kartellgericht, also bei einem Gericht. Lief die Frist zwischen 22. März und 30. April 2020, zählen diese Tage nicht mit, höchstens 40
  (`mitFruehjahr2020`, gerechnet mit `AHG.Haftung.covidTage`). Der Bericht des Budgetausschusses zu § 2 (112 der Beilagen XXVII. GP) nennt „Verjährungsfristen“ als erstes Beispiel für die gehemmten Fristen. Das gilt hier auch
  für die Grenze von zehn Jahren: § 2 nimmt keine Frist zum Antrag aus und ist das spätere, besondere Gesetz; „jedenfalls“ in § 33 regelt das Verhältnis zur Unterbrechung und Hemmung nach dem KartG. Das ist eine Lesart, eine Entscheidung dazu
  ist nicht bekannt.
* Hemmungstage und Tage eines Gerichtsverfahrens, die selbst zwischen 22. März und 30. April 2020 liegen, gibt der Aufrufer nicht an: Das Modell rechnet diesen Zeitraum schon ein, jeder Tag zählt nur einmal. Ob eine Unterbrechung noch in die Frist fällt,
  prüft das Modell ohne die eingegebenen Tage, weil es nicht weiß, wann sie lagen.
* Der Antrag ist rechtzeitig, wenn der Tag der Antragstellung nicht nach dem Ende der Frist liegt.

## Befunde

* Jede Unterbrechung schiebt das Ende hinaus (`unterbrechung_beispiele`), aber nie über zehn Jahre nach der Beendigung, wobei die Tage des Frühjahrs 2020 nicht mitzählen (`nie_ueber_zehn_jahre`).
* Endete die Verletzung vor dem 30. April 2020 und lief die Frist im Frühjahr 2020 noch, kann der Antrag bis zu 40 Tage später kommen (`kartg_geldbusse_verjaehrung_fruehjahr_2020`, `mitFruehjahr2020_hoechstens`); danach begonnene Fristen ändern sich nicht (`mitFruehjahr2020_danach`).
* Wird die Rechtsverletzung vier Jahre nach Beendigung durch ein Auskunftsverlangen unterbrochen, hat die Behörde wieder fünf Jahre, bis höchstens zehn Jahre nach Beendigung
  (`unterbrechung_beispiele`).
* **Offen (Lesart, gestützt auf Materialien und Unionsrecht, keine Entscheidung): Schiebt die Dauer eines Gerichtsverfahrens die Zehnjahresgrenze hinaus?** Der Wortlaut des Abs 1 („sie endet jedoch jedenfalls zehn Jahre ab Beendigung der Rechtsverletzung.
  Die Dauer eines Verfahrens vor einem Gericht wird in die Frist nicht eingerechnet.“) bleibt mehrdeutig: Der Satz über das Gericht steht hinter dem Satz über die zehn Jahre, und „in die Frist“ kann die
  Fünfjahresfrist oder die Frist samt Zehnjahresgrenze meinen; Abs 2 sagt für die Hemmung dagegen ausdrücklich „jedenfalls zehn Jahre“. Die Materialien sprechen eher für die Gegenlesart: Die Erläuterungen
  zum Ministerialentwurf 230/ME XXV. GP (zu Z 3, § 33; nicht die Regierungsvorlage) sagen, die Regelung ergänze die Unterbrechung „durch eine absolute Verjährungsfrist von in der Regel zehn Jahren (Art. 25 Abs. 5 zweiter Satz)
  und die Anordnung, dass die Verfolgungsverjährung während eines anhängigen Gerichtsverfahrens ruht“ und „bildet diese europarechtliche Bestimmung auch für das nationale Verfahrensrecht ab“; „Wesentlich ist auch, dass
  die Dauer eines Zwischenverfahrens vor einem Gericht nicht in die Frist eingerechnet werden soll.“ („Deshalb soll weder ein Verfahren vor dem Bundesverwaltungsgericht oder den Gerichtshöfen öffentlichen Rechts noch ein
  Verfahren vor dem Kartell- oder Kartellobergericht in die Verjährungszeit eingerechnet werden.“) Art 25 Abs 5 der Verordnung (EG) Nr. 1/2003, die § 33 nachbildet, sagt (Wortlaut am Amtsblatt gelesen, konsolidierte Fassung): „Die Verjährung tritt jedoch spätestens mit dem Tag ein, an dem die doppelte Verjährungsfrist verstrichen ist, ohne dass die Kommission eine Geldbuße oder ein Zwangsgeld festgesetzt hat. Diese Frist verlängert sich um den Zeitraum, in dem die Verjährung gemäß Absatz 6 ruht.“ (Abs 6: Ruhen, „solange wegen der Entscheidung der Kommission ein Verfahren vor dem Gerichtshof anhängig ist“; das stützt die Gegenlesart). Weder der Ministerialentwurf noch die Regierungsvorlage zum KaWeRÄG 2017 (1522 der Beilagen XXV. GP) sagen ausdrücklich, dass sich
  die absolute Zehnjahresfrist um die Gerichtsdauer verlängert; Materialien binden die Gerichte nicht. **Issue #149, teilweise (Materialien, keine Entscheidung):** Die Regierungsvorlage 1522 der Beilagen XXV. GP (KaWeRÄG 2017) enthält zu Z 5 (§ 33) denselben Wortlaut wie der Ministerialentwurf (Art 25 Abs 5 zweiter Satz, „Ruhen“ während eines Gerichtsverfahrens, „Wesentlich ist auch, dass die Dauer eines Zwischenverfahrens vor einem Gericht nicht in die Frist eingerechnet werden soll.“) und begründet die Zehnjahresgrenze mit: „Da die Verjährungsfrist für den (zunächst) unentdeckt gebliebenen Kartellanten ohnedies mit zehn Jahren nach Beendigung der Rechtsverletzung begrenzt ist, bedeutet die vorgeschlagene Regelung keine unzumutbare Beschränkung des Rechtsschutzes.“ Die Regierungsvorlage 951 der Beilagen XXVII. GP (KaWeRÄG 2021, zu § 33 Abs 2) gibt § 33 Abs 1 wieder („Die Frist beginnt mit jeder Unterbrechung neu zu laufen, endet jedoch jedenfalls zehn Jahre ab Beendigung der Rechtsverletzung. Die Dauer eines Verfahrens vor einem Gericht wird in die Frist nicht eingerechnet.“) und sagt zur Hemmung nach Abs 2: „Auch dafür soll es aber bei der absoluten Verjährungsfrist von zehn Jahren ab Beendigung der Rechtsverletzung bleiben.“ Zur Gerichtsdauer und der Zehnjahresgrenze äußert sich keine der Vorlagen ausdrücklich; im RIS (Norm KartG 2005 §33, Justiz) steht nur RS0130390 (Fristbeginn), und der Entscheidungstext 16 Ok 6/23b (OGH 16. 10. 2024) behandelt die Verjährung nicht. Das Issue bleibt offen. Das Modell hält deshalb an `min` fest: `nie_ueber_zehn_jahre` gilt im Modell auch bei Gerichtsdauer; das ist die Lesart des Moduls
  (siehe Modellannahmen), keine Aussage des Gesetzes. Die Gegenlesart rechnet `verjaehrungsEndeGerichtLesart` (zehn Jahre plus Gerichtsdauer; `gerichtslesarten_beispiel`).
* **Ausgewiesen:** `nie_ueber_zehn_jahre` entfaltet `min` in `verjaehrungsEnde`; `verjaehrungsEnde_monoton` ist Monotonie derselben Definition. Gehalt haben nur die Beispiele.
* Die Hemmung wegen eines Verfahrens einer anderen Wettbewerbsbehörde verlängert die Frist nur bis zum Ende der zehn Jahre (`hemmung_beispiele`).

## Nicht modelliert

* Verstöße, die vor dem 1. Jänner 2006 endeten: Für sie gilt § 143c KartG 1988 mit drei Jahren (§ 87 Abs 2). In die Funktionen dieses Moduls darf man sie nicht einsetzen. Dauerte der Verstoß über diesen Tag hinaus, gilt § 33 (OGH 16 Ok 2/15b, `KartG.Uebergangsrecht.bussrecht`).
* @nicht-modelliert 20004174/p33/abs2/satz2, 20004174/p33/abs2/satz3: Beginn und Ende der Hemmung und für wen sie gilt; die gehemmten Tage sind Eingabe.
* Die Zurechnung der Unterbrechung auf alle Beteiligten (Abs 1: es genügt die Bekanntgabe an einen), die Verjährung von Zwangsgeldern und Strafen der Bundeswettbewerbsbehörde (WettbG § 11a),
  die Verjährung der Vollstreckung der Geldbuße, Beginn und Ende der Hemmung im Einzelnen, Verschiebung eines Fristendes auf einen Werktag.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 33 KartG, § 2 1. COVID-19-JuBG, OGH RS0130390 | `kartg_geldbusse_verjaehrung_fruehjahr_2020`, `nie_ueber_zehn_jahre`, `verjaehrungsEnde_monoton`, `unterbrechung_beispiele`, `hemmung_beispiele`

namespace AustrianLawLean.KartG.Verjaehrung

open AustrianLawLean.AVG.Fristen
open AustrianLawLean.AHG.Haftung (covidTage covidVon covidBis covidTage_mono)
open AustrianLawLean.Grundlagen.Fristende (argKalender)

/-- § 2 1. COVID-19-JuBG: Das Ende einer Frist, die am Tag `beginn` beginnt und sonst am Tag `ende` endet: Die Zeit vom 22. März bis 30. April 2020 zählt nicht mit, wenn die Frist damals lief (höchstens 40 Tage).
    * @key 20011087/p2/t1 -/
def mitFruehjahr2020 (beginn ende : Tag) : Tag := ende + covidTage .zivilrecht (argKalender .offen) false false beginn ende

/-- Der Tag `jahre` Jahre nach dem Tag `t`. -/
def jahreNach (t : Tag) (jahre : Nat) : Tag := (plusJahre (Datum.ofTag t) jahre).toTag

/-- § 33 Abs 1 Satz 2 und 3 KartG: Der Tag, an dem die laufende Fünfjahresfrist begonnen hat: die Beendigung (`beginn`) oder die letzte Unterbrechung. Eine Unterbrechung (`us`, aufsteigend) wirkt nur, wenn sie in die gerade laufende Frist fällt.
    * @key 20004174/p33/abs1/satz2, 20004174/p33/abs1/satz3 -/
def letzterBeginn (beginn : Tag) : List Tag → Tag
  | [] => beginn
  | u :: us => if u ≤ mitFruehjahr2020 beginn (jahreNach beginn 5) then letzterBeginn u us else beginn

/-- § 33 Abs 1 KartG: Das Ende der fünfjährigen Frist mit den Unterbrechungen `us`, verlängert um `tage` nicht eingerechnete oder gehemmte Tage und um die Tage des Frühjahrs 2020.
    * @key 20004174/p33/abs1/satz1 -/
def fristEnde5 (beginn : Tag) (us : List Tag) (tage : Nat) : Tag :=
  mitFruehjahr2020 (letzterBeginn beginn us) (jahreNach (letzterBeginn beginn us) 5 + tage)

/-- § 33 Abs 1 und 2 KartG: Das Ende der Verjährungsfrist: das Ende der Fünfjahresfrist (mit Unterbrechungen), verlängert um die Tage, die nicht eingerechnet werden (Gerichtsverfahren)
    oder die gehemmt sind (Abs 2), höchstens aber der Tag zehn Jahre nach Beendigung der Rechtsverletzung. Bei beiden Grenzen zählt die Zeit vom 22. März bis 30. April 2020 nicht mit.
    * @key 20004174/p33/abs1/satz3, 20004174/p33/abs1/satz4, 20004174/p33/abs2/satz1, 20004174/p33/abs2/satz4 -/
def verjaehrungsEnde (ende : Tag) (unterbrechungen : List Tag) (nichtEingerechnetTage : Nat) : Tag :=
  min (fristEnde5 ende unterbrechungen nichtEingerechnetTage) (mitFruehjahr2020 ende (jahreNach ende 10))

/-- Gegenlesart zu § 33 Abs 1 letzter Satz: Die Dauer eines Gerichtsverfahrens (`gerichtTage`) schiebt auch die absolute Zehnjahresgrenze hinaus (so die Materialien zum Ministerialentwurf 230/ME XXV. GP
    und Art 25 Abs 5 der Verordnung (EG) Nr. 1/2003; **Lesart**, keine Entscheidung); die Hemmung nach Abs 2 (`hemmungTage`) verlängert nur die Fünfjahresfrist und bleibt an „jedenfalls zehn Jahre“ gebunden
    (ohne die Gerichtsdauer). -/
def verjaehrungsEndeGerichtLesart (ende : Tag) (unterbrechungen : List Tag) (gerichtTage hemmungTage : Nat) : Tag :=
  min (fristEnde5 ende unterbrechungen (gerichtTage + hemmungTage)) (mitFruehjahr2020 ende (jahreNach ende 10 + gerichtTage))

/-- Das Ergebnis der Prüfung der Verjährung. -/
inductive Antrag where
  /-- Der Antrag auf Verhängung einer Geldbuße ist rechtzeitig gestellt. -/
  | rechtzeitig
  /-- Verjährt: Der Antrag wurde nach dem Ende der Frist gestellt. -/
  | verjaehrt
  deriving DecidableEq, Repr

/-- § 33 Abs 1 KartG: Der Antrag am Tag antragAm ist rechtzeitig, wenn er nicht nach dem Ende der Verjährungsfrist gestellt wird.
    * @key 20004174/p33/abs1/satz1 -/def pruefe (ende : Tag) (unterbrechungen : List Tag) (nichtEingerechnetTage : Nat) (antragAm : Tag) : Antrag :=
  if antragAm ≤ verjaehrungsEnde ende unterbrechungen nichtEingerechnetTage then .rechtzeitig else .verjaehrt

/-- Die Tage des Frühjahrs 2020 verlängern eine Frist um höchstens 40 Tage. -/
theorem mitFruehjahr2020_hoechstens (beginn ende : Tag) : mitFruehjahr2020 beginn ende ≤ ende + 40 := by
  refine Nat.add_le_add_left ?_ ende
  simp only [covidTage, Bool.false_eq_true, ite_false]
  split
  · exact Nat.le_trans (Nat.sub_le_sub_left (Nat.le_max_right _ _) _) (by decide)
  · exact Nat.zero_le _

/-- Beginnt eine Frist am 30. April 2020 oder später, ändert sich nichts. -/
theorem mitFruehjahr2020_danach (beginn ende : Tag) (h : covidBis ≤ beginn) : mitFruehjahr2020 beginn ende = ende := by
  have h0 : covidBis - max beginn (covidVon - 1) = 0 := Nat.sub_eq_zero_of_le (Nat.le_trans h (Nat.le_max_left _ _))
  simp only [mitFruehjahr2020, covidTage, Bool.false_eq_true, ite_false, h0, ite_self]
  rfl

/-- Endet eine Frist ohne die Tage des Frühjahrs 2020 später, endet sie auch mit ihnen später. -/
theorem mitFruehjahr2020_monoton (beginn ende ende' : Tag) (h : ende ≤ ende') : mitFruehjahr2020 beginn ende ≤ mitFruehjahr2020 beginn ende' :=
  Nat.add_le_add h (covidTage_mono _ _ _ _ (Nat.le_refl _) h)

/-- Die absolute Grenze: Ein Antrag nach Ablauf von zehn Jahren seit der Beendigung der Rechtsverletzung (ohne die Tage vom 22. März bis 30. April 2020) ist immer verjährt, was auch unterbrochen oder gehemmt wurde
    (für die Hemmung nach Abs 2 sagt das der Wortlaut; für die Dauer eines Gerichtsverfahrens nach Abs 1 ist es die Lesart dieses Moduls). Ausgewiesen: entfaltet `min`. -/
theorem nie_ueber_zehn_jahre (ende : Tag) (us : List Tag) (n antragAm : Tag) (h : mitFruehjahr2020 ende (jahreNach ende 10) < antragAm) :
    pruefe ende us n antragAm = .verjaehrt := by
  have h3 : ¬ antragAm ≤ verjaehrungsEnde ende us n := Nat.not_le.2 (Nat.lt_of_le_of_lt (Nat.min_le_right _ _) h)
  simp [pruefe, h3]

/-- Eine längere Hemmung oder Nichteinrechnung verkürzt die Frist nie: Das Ende der Verjährungsfrist ist monoton in den nicht eingerechneten Tagen. -/
theorem verjaehrungsEnde_monoton (ende : Tag) (us : List Tag) (n n' : Nat) (h : n ≤ n') :
    verjaehrungsEnde ende us n ≤ verjaehrungsEnde ende us n' :=
  Nat.le_min.2 ⟨Nat.le_trans (Nat.min_le_left _ _) (mitFruehjahr2020_monoton _ _ _ (Nat.add_le_add_left h _)), Nat.min_le_right _ _⟩

/-- Beispiele: Ende der Rechtsverletzung am 1. März 2021: ohne Unterbrechung endet die Frist am 1. März 2026; wird am 1. März 2025 ein Auskunftsverlangen bekannt gegeben, am 1. März 2030; eine
    zweite Unterbrechung am 1. Juni 2029 schiebt sie weiter auf den 1. Juni 2034, aber die absolute Grenze ist der 1. März 2031. Eine Unterbrechung am letzten Tag wirkt, eine nach Ablauf (2. März 2026) ändert nichts. -/
theorem unterbrechung_beispiele :
    verjaehrungsEnde (tagNr 2021 3 1) [] 0 = tagNr 2026 3 1 ∧
    verjaehrungsEnde (tagNr 2021 3 1) [tagNr 2025 3 1] 0 = tagNr 2030 3 1 ∧
    verjaehrungsEnde (tagNr 2021 3 1) [tagNr 2025 3 1, tagNr 2029 6 1] 0 = tagNr 2031 3 1 ∧
    verjaehrungsEnde (tagNr 2021 3 1) [tagNr 2026 3 1] 0 = tagNr 2031 3 1 ∧
    verjaehrungsEnde (tagNr 2021 3 1) [tagNr 2026 3 2] 0 = tagNr 2026 3 1 ∧
    pruefe (tagNr 2021 3 1) [] 0 (tagNr 2026 3 1) = .rechtzeitig ∧
    pruefe (tagNr 2021 3 1) [] 0 (tagNr 2026 3 2) = .verjaehrt ∧
    pruefe (tagNr 2021 3 1) [tagNr 2025 3 1] 0 (tagNr 2028 3 2) = .rechtzeitig := by
  decide

/-- Frühjahr 2020 (§ 2 1. COVID-19-JuBG): Endete die Rechtsverletzung am 1. März 2020, endet die Fünfjahresfrist 40 Tage später, am 10. April 2025; eine Unterbrechung an diesem Tag wirkt noch. Endete die Verletzung am 29. April 2020, ist es
    ein Tag mehr, ab dem 30. April 2020 keiner. Eine Frist, die am 21. März 2020 ablief, blieb abgelaufen; wäre sie am 22. März abgelaufen, lief sie bis 1. Mai 2020. Auch die zehn Jahre werden länger: Nach dem Ende am 1. April 2010 und
    zwei Unterbrechungen war erst der 11. Mai 2020 der letzte Tag. -/
theorem kartg_geldbusse_verjaehrung_fruehjahr_2020 :
    verjaehrungsEnde (tagNr 2020 3 1) [] 0 = tagNr 2025 4 10 ∧
    verjaehrungsEnde (tagNr 2020 3 1) [tagNr 2025 4 10] 0 = tagNr 2030 4 10 ∧
    verjaehrungsEnde (tagNr 2020 3 1) [tagNr 2025 4 11] 0 = tagNr 2025 4 10 ∧
    verjaehrungsEnde (tagNr 2020 4 29) [] 0 = tagNr 2025 4 30 ∧
    verjaehrungsEnde (tagNr 2020 4 30) [] 0 = tagNr 2025 4 30 ∧
    verjaehrungsEnde (tagNr 2015 3 21) [] 0 = tagNr 2020 3 21 ∧
    verjaehrungsEnde (tagNr 2015 3 22) [] 0 = tagNr 2020 5 1 ∧
    verjaehrungsEnde (tagNr 2015 3 22) [tagNr 2020 4 1] 0 = tagNr 2025 4 30 ∧
    verjaehrungsEnde (tagNr 2015 3 1) [] 20 = tagNr 2020 3 21 ∧
    verjaehrungsEnde (tagNr 2015 3 1) [] 21 = tagNr 2020 5 1 ∧
    verjaehrungsEnde (tagNr 2010 4 1) [tagNr 2014 4 1, tagNr 2018 4 1] 0 = tagNr 2020 5 11 ∧
    pruefe (tagNr 2020 3 1) [] 0 (tagNr 2025 4 10) = .rechtzeitig ∧
    pruefe (tagNr 2020 3 1) [] 0 (tagNr 2025 4 11) = .verjaehrt := by
  decide

/-- Beispiele zur Hemmung und zur Nichteinrechnung: Läuft ein Verfahren der Kommission 400 Tage, verlängert sich die Frist (hier Ende 1. März 2021, Hemmung 400 Tage) auf den 5. April 2027;
    liegt die Verlängerung hinter der absoluten Grenze (1. März 2031), gilt die Grenze: 3 000 Tage Hemmung ergeben den 1. März 2031. -/
theorem hemmung_beispiele :
    verjaehrungsEnde (tagNr 2021 3 1) [] 400 = tagNr 2027 4 5 ∧
    verjaehrungsEnde (tagNr 2021 3 1) [] 3000 = tagNr 2031 3 1 := by
  decide

/-- Beide Lesarten zur Gerichtsdauer (Ende der Rechtsverletzung 1. März 2021, keine Hemmung nach Abs 2): Bei 3 000 Tagen Gerichtsverfahren endet die Frist nach der Lesart des Moduls (`min`) am 1. März 2031; nach der
    Gegenlesart liegt die Zehnjahresgrenze um die Gerichtsdauer später, die Frist endet dann am 18. Mai 2034 (1. März 2026 plus 3 000 Tage). Bei 400 Tagen kommen beide auf den 5. April 2027. Bei Ende am 1. März 2020 kommen
    in beiden Lesarten 40 Tage dazu. -/
theorem gerichtslesarten_beispiel :
    verjaehrungsEnde (tagNr 2021 3 1) [] 3000 = tagNr 2031 3 1 ∧
    verjaehrungsEndeGerichtLesart (tagNr 2021 3 1) [] 3000 0 = tagNr 2034 5 18 ∧
    verjaehrungsEndeGerichtLesart (tagNr 2021 3 1) [tagNr 2025 3 1, tagNr 2029 6 1] 400 0 = tagNr 2032 4 4 ∧
    verjaehrungsEndeGerichtLesart (tagNr 2021 3 1) [] 400 3000 = tagNr 2032 4 4 ∧
    verjaehrungsEnde (tagNr 2021 3 1) [] 400 = tagNr 2027 4 5 ∧
    verjaehrungsEndeGerichtLesart (tagNr 2021 3 1) [] 400 0 = tagNr 2027 4 5 ∧
    verjaehrungsEnde (tagNr 2020 3 1) [] 3000 = tagNr 2030 4 10 ∧
    verjaehrungsEndeGerichtLesart (tagNr 2020 3 1) [] 3000 0 = tagNr 2033 6 27 := by
  decide

/-- Die Gegenlesart liegt nie vor der Lesart des Moduls (ohne Hemmung nach Abs 2): Wer die Gerichtsdauer auch hinter die Zehnjahresgrenze schiebt, kommt auf ein Ende, das nicht früher liegt. -/
theorem gerichtslesart_nie_frueher (ende : Tag) (us : List Tag) (n : Nat) :
    verjaehrungsEnde ende us n ≤ verjaehrungsEndeGerichtLesart ende us n 0 :=
  Nat.le_min.2 ⟨Nat.min_le_left _ _, Nat.le_trans (Nat.min_le_right _ _) (mitFruehjahr2020_monoton _ _ _ (Nat.le_add_right _ _))⟩

end AustrianLawLean.KartG.Verjaehrung

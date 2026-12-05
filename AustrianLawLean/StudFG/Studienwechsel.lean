import AustrianLawLean.StudFG.Beihilfe

/-!
# Studienwechsel und Rückzahlung der Studienbeihilfe (§§ 17, 48, 50, 51 StudFG)

Fassung: RIS, geltende Fassung am 4. Dezember 2026, Studienförderungsgesetz 1992
(Gesetzesnummer `10009824`). § 17 (`NOR40244263`), § 48 (`NOR40244308`), § 50
(`NOR40244309`), § 51 (`NOR40244283`).

Zitate:
* **§ 17 Abs 1 StudFG:** „Ein günstiger Studienerfolg liegt nicht vor, wenn der Studierende 1. das
  Studium öfter als zweimal gewechselt hat oder 2. das Studium nach dem dritten Semester Semester
  (nach dem zweiten Ausbildungsjahr) gewechselt hat oder 3. nach einem Studienwechsel aus dem
  vorhergehenden Studium keinen günstigen Studienerfolg nachgewiesen hat, bis zum Nachweis eines
  günstigen Studienerfolges aus dem neuen Studium.“ (Das doppelte „Semester“ steht so im RIS.)
* **§ 17 Abs 2 StudFG:** „Nicht als Studienwechsel im Sinne des Abs. 1 gelten: 1. Studienwechsel, bei
  welchen die gesamte Studienzeit des vor dem Studienwechsel betriebenen Studiums für die
  Anspruchsdauer des nach dem Studienwechsel betriebenen Studiums berücksichtigt wird, weil auf
  Grund der besuchten Lehrveranstaltungen und absolvierten Prüfungen Gleichwertigkeit nach Inhalt
  und Umfang der Anforderungen gegeben ist, 2. Studienwechsel, die durch ein unabwendbares Ereignis
  ohne Verschulden des Studierenden zwingend herbeigeführt wurden, 3. Studienwechsel, die unmittelbar
  nach Absolvierung der Reifeprüfung einer höheren Schule erfolgen, wenn für das während des
  Besuchs der höheren Schule betriebene Studium keine Studienbeihilfe bezogen wurde, 4. die
  Aufnahme eines Masterstudiums oder eines kombinierten Master- und Doktoratsstudiums gemäß § 15
  Abs. 2, 5. die Aufnahme eines Doktoratsstudiums gemäß § 15 Abs. 3.“
* **§ 17 Abs 3 StudFG:** „Ein Studienwechsel im Sinne des Abs. 1 Z 2 ist nicht mehr zu beachten,
  wenn die Studierenden danach so viele Semester zurückgelegt haben, wie sie in dem gemäß Abs. 1
  Z 2 zu spät gewechselten Studium verbracht haben. Anerkannte Prüfungen aus dem verspätet
  gewechselten Vorstudium verkürzen diese Wartezeiten; dabei ist auf ganze Semester aufzurunden.“
* **§ 48 Abs 2 StudFG:** „Die Nachweise gemäß Abs. 1 müssen zum Ausschluss der
  Rückzahlungsverpflichtung wenigstens das halbe Stundenausmaß jener Nachweise umfassen, die für den
  weiteren Bezug von Studienbeihilfe gefordert werden.“
* **§ 50 Abs 2 Z 3 StudFG:** „Der Anspruch auf Studienbeihilfe erlischt mit dem Ende des letzten
  Monats jenes Semesters (halben Ausbildungsjahres), […] 3. nach dem der Studierende ein anderes
  Studium aufnimmt; dies gilt auch für den Wechsel der in § 3 genannten Einrichtungen; das Erlöschen
  tritt nicht ein, wenn die Voraussetzungen für den Anspruch auf Studienbeihilfe zum Zeitpunkt des
  Studienwechsels vorliegen.“
* **§ 51 Abs 1 Z 5 StudFG:** „Studierende haben zurückzuzahlen: […] 5. den gesamten Betrag der
  erhaltenen Studienbeihilfe, der in den ersten beiden Semestern insgesamt, in den ersten beiden
  Semestern eines Masterstudiums oder in den ersten beiden Semestern eines Doktoratsstudiums bezogen
  wurde, wenn nicht wenigstens Studiennachweise in dem in § 48 Abs. 2 festgelegten Ausmaß vorgelegt
  werden;“
* **§ 51 Abs 3 Z 1 StudFG:** „Im Fall des Abs. 1 Z 5 und 6 entfällt die Rückforderung, wenn der
  Studierende 1. sein Studium weiter betreibt und längstens in der Antragsfrist des fünften
  Semesters ab Studienbeginn wieder einen günstigen Studienerfolg gemäß § 20 Abs. 1 Z 2 und Z 5,
  § 23 Z 2 und § 24 Z 2 nachweist oder […]“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

* **VwGH Ra 2022/16/0036 (2025-09-09), Rechtssatz 1** (`ECLI:AT:VWGH:2025:RA2022160036.L01`): „Zwar
  folgt aus § 17 Abs. 1 Z 2 StudFG, dass ein Studienwechsel nach dem dritten inskribierten Semester
  zu einem Verlust des Anspruchs auf Familienbeihilfe führt, jedoch ist dieser Verlust nicht
  endgültig, da aus § 17 Abs. 3 StudFG folgt, dass ein solcher Anspruch (bei Vorliegen der übrigen
  Voraussetzungen) nach Ablauf der Wartezeit, die sich nach der Anzahl der Semester bestimmt, die im
  "zu spät" gewechselten Studium zurückgelegt wurden, wieder besteht.“ (Das Verfahren betraf die
  Familienbeihilfe, die auf § 17 StudFG verweist; die Auslegung des § 17 gilt auch hier.)
* **VwGH Ra 2022/16/0036 (2025-09-09), Rechtssatz 2** (`ECLI:AT:VWGH:2025:RA2022160036.L02`): „Nach dem
  klaren Wortlaut des § 17 Abs. 3 StudFG kommt es auf die Anzahl der Semester "in dem gemäß Abs. 1
  Z 2 zu spät gewechselten Studium" an […]“
* **VwGH Ro 2023/10/0024 (2024-11-07), Rechtssatz** (`ECLI:AT:VWGH:2024:RO2023100024.J01`): „[…] Liegt
  demnach auch nur eine anerkannte Prüfung vor, so ist - lege non distinguente - auf ganze Semester
  aufzurunden.“
* **VwGH Ra 2024/16/0076 (2025-02-06), Stammrechtssatz** (`ECLI:AT:VWGH:2025:RA2024160076.L01`): „Nach
  § 17 Abs. 2 Z 2 StudFG liegt kein schädlicher Studienwechsel vor, wenn dieser durch ein unabwendbares
  Ereignis ohne Verschulden des Studierenden zwingend herbeigeführt wurde. Dies ist nach der
  Rechtsprechung des Verwaltungsgerichtshofes der Fall, wenn ein Ereignis eintritt, das eine
  erfolgreiche Fortsetzung des bisher betriebenen Studiums unmöglich macht […]“

## Befunde

* **Wechsel nach drei Semestern ist schädlich, nach zwei nicht (`wechsel_nach_drittem_schaedlich`,
  `wechsel_nach_zweitem_unschaedlich`):** Wer drei Semester studiert hat und dann das Studium
  wechselt, hat nach § 17 Abs 1 Z 2 keinen günstigen Studienerfolg und deshalb keine Studienbeihilfe
  (§ 6 Z 3). Wer schon nach zwei Semestern wechselt, nicht, sofern es höchstens der zweite Wechsel
  ist und ein günstiger Studienerfolg aus dem Vorstudium (oder schon aus dem neuen Studium) vorliegt
  (Abs 1 Z 1 und 3).
  Maßstab ist die Auslegung des VwGH („nach dem dritten inskribierten Semester“); der Zusatz „nach
  dem zweiten Ausbildungsjahr“ im Gesetzestext wird dabei nicht modelliert.
* **Die Sperre dauert so lange wie das verspätet gewechselte Studium (`wartezeit_drei_semester`):**
  Nach drei Semestern im Vorstudium bleibt der Wechsel drei weitere Semester zu beachten. Anerkannte
  Prüfungen verkürzen die Wartezeit, sodass schon eine einzige anerkannte Prüfung ein ganzes Semester
  bringt (`eine_pruefung_verkuerzt`, VwGH Ro 2023/10/0024). Das Modell rundet die **Summe** der
  anerkannten ECTS auf (eigene Lesart): Zwei Prüfungen zu je 5 ECTS verkürzen dann zusammen um ein
  Semester, 31 ECTS um zwei, 90 ECTS um die gesamte Wartezeit (`wartezeit_drei_semester`). Der VwGH
  sagt nur, dass schon eine Prüfung genügt; ob die Summe oder jede Prüfung einzeln aufgerundet wird
  (dann brächten zwei Prüfungen zwei Semester), hat er nicht ausdrücklich entschieden.
* **Die Beihilfe erlischt, nicht die bisherige Auszahlung (`erloeschen_bei_schaedlichem_wechsel`):**
  Der Anspruch erlischt mit dem Ende des Semesters, in dem das andere Studium aufgenommen wurde; für
  die Semester davor muss nichts zurückgezahlt werden, wenn in den ersten beiden Semestern wenigstens
  das halbe Ausmaß an Nachweisen (15 ECTS im Bachelor) erbracht wurde (`keine_rueckzahlung_ab_15`).
* **Ein dritter Wechsel ist immer schädlich (`dritter_wechsel_schaedlich`).**
* **Ausnahmen:** Wechsel in ein Master- oder Doktoratsstudium, unabwendbare Ereignisse, ein Wechsel
  mit voller Anerkennung der bisherigen Studienzeit und ein Wechsel unmittelbar nach der Matura sind
  nach Abs 2 keine Studienwechsel (`ausnahme_macht_unschaedlich`).

**Annahmen:** (1) Die Semester des Vorstudiums sind die inskribierten Semester. (2) Die Umrechnung
anerkannter Prüfungen in Semester nimmt 30 ECTS je Semester (§ 18 Abs 5, eigene Anwendung) und rundet
auf (die Summe, nicht jede Prüfung einzeln: eigene Lesart, vom VwGH nicht ausdrücklich entschieden);
der VwGH hat bestätigt, dass auch eine einzige anerkannte Prüfung auf ein ganzes Semester aufgerundet
wird. (3) Die „Hälfte“ des Nachweises nach § 48 Abs 2 wird in ECTS gerechnet (das Gesetz
spricht vom „Stundenausmaß“; Anwendung). (4) Ob ein Ausnahmegrund nach Abs 2 vorliegt, entscheidet
der Aufrufer; das Modell wertet nur die Folge.

## Nicht modelliert

* § 17 Abs 2 Z 1 im Einzelnen (Gleichwertigkeit nach Inhalt und Umfang), § 15 (Vorstudienzeiten,
  Anspruchsdauer nach dem Wechsel), Studienwechsel zwischen den Einrichtungen des § 3.
* Die Wirkung auf die Familienbeihilfe (§ 2 Abs 1 lit b FLAG verweist auf § 17 StudFG).
* § 51 Abs 1 Z 1 bis 4 und 6, Abs 2 bis 6 (Erschleichung, Aufrechnung, Stundung, Verzinsung,
  Verjährung), § 51 Abs 3 Z 2, Rückforderung für Master und Doktorat (nur die Ausmaße des Bachelors
  sind modelliert).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.StudFG.Studienwechsel

open Beihilfe

/-! ## Schädlicher Studienwechsel (§ 17) -/

/-- § 17 Abs 2: Ausnahmen, in denen der Wechsel nicht als Studienwechsel gilt. -/
structure Ausnahmen where
  /-- Z 1: gesamte Studienzeit des Vorstudiums wird für die Anspruchsdauer berücksichtigt
      (Gleichwertigkeit). -/
  gleichwertig : Bool := false
  /-- Z 2: unabwendbares Ereignis ohne Verschulden, das den Wechsel zwingend herbeiführt. -/
  unabwendbaresEreignis : Bool := false
  /-- Z 3: unmittelbar nach der Reifeprüfung, ohne Beihilfebezug im Vorstudium. -/
  nachReifepruefung : Bool := false
  /-- Z 4: Aufnahme eines Masterstudiums oder kombinierten Master- und Doktoratsstudiums. -/
  master : Bool := false
  /-- Z 5: Aufnahme eines Doktoratsstudiums. -/
  doktorat : Bool := false
  deriving DecidableEq, Repr

/-- Liegt eine Ausnahme nach Abs 2 vor? -/
def Ausnahmen.liegtVor (a : Ausnahmen) : Bool :=
  a.gleichwertig || a.unabwendbaresEreignis || a.nachReifepruefung || a.master || a.doktorat

/-- Der Studienwechsel. -/
structure Wechsel where
  /-- Zahl der Wechsel vor diesem (Abs 1 Z 1: „öfter als zweimal“ heißt: mit diesem mindestens
      drei). -/
  fruehere : Nat := 0
  /-- Semester im verlassenen Studium (inskribiert). -/
  semesterImVorstudium : Nat
  /-- Seit dem Wechsel zurückgelegte Semester (Abs 3). -/
  semesterSeitWechsel : Nat := 0
  /-- ECTS der aus dem Vorstudium anerkannten Prüfungen (Abs 3 Satz 2). -/
  anerkannteEcts : Nat := 0
  /-- Abs 1 Z 3: Aus dem vorhergehenden Studium wurde ein günstiger Studienerfolg nachgewiesen. -/
  vorstudiumErfolg : Bool := true
  /-- Abs 1 Z 3: Im neuen Studium wurde bereits ein günstiger Studienerfolg nachgewiesen. -/
  neuesStudiumErfolg : Bool := false
  ausnahmen : Ausnahmen := {}
  deriving DecidableEq, Repr

/-- Gründe, aus denen der günstige Studienerfolg fehlt. -/
inductive Grund where
  /-- Abs 1 Z 1: öfter als zweimal gewechselt. -/
  | zuOft
  /-- Abs 1 Z 2: nach dem dritten Semester gewechselt (und die Wartezeit nach Abs 3 läuft noch). -/
  | zuSpaet
  /-- Abs 1 Z 3: nach dem Wechsel kein günstiger Studienerfolg aus dem Vorstudium nachgewiesen,
      bis zum Nachweis aus dem neuen Studium. -/
  | vorstudiumOhneErfolg
  deriving DecidableEq, Repr

/-- § 17 Abs 3 Satz 2: Anerkannte Prüfungen in Semestern, aufgerundet (30 ECTS je Semester). -/
def anerkannteSemester (ects : Nat) : Nat := (ects + 29) / 30

/-- § 17 Abs 3: Wartezeit in Semestern: so viele Semester, wie im Vorstudium verbracht wurden,
    abzüglich der Semester der anerkannten Prüfungen. -/
def wartezeit (semesterImVorstudium anerkannteEcts : Nat) : Nat :=
  semesterImVorstudium - anerkannteSemester anerkannteEcts

/-- § 17 Abs 1 Z 2 mit Abs 3: Der Wechsel erfolgte nach dem dritten Semester und ist noch zu
    beachten. -/
def zuSpaetBeachtlich (w : Wechsel) : Bool :=
  decide (3 ≤ w.semesterImVorstudium) &&
    decide (w.semesterSeitWechsel < wartezeit w.semesterImVorstudium w.anerkannteEcts)

/-- § 17 Abs 1 und 2: Gründe, aus denen kein günstiger Studienerfolg vorliegt. Leer heißt: der
    Studienwechsel steht einem günstigen Studienerfolg nicht entgegen (der Nachweis der ECTS nach § 20
    ist davon unabhängig). -/
def gruende (w : Wechsel) : List Grund :=
  if w.ausnahmen.liegtVor then []
  else
    (if decide (2 ≤ w.fruehere) then [.zuOft] else []) ++
    (if zuSpaetBeachtlich w then [.zuSpaet] else []) ++
    (if !w.vorstudiumErfolg && !w.neuesStudiumErfolg then [.vorstudiumOhneErfolg] else [])

/-- Beispiele: Wechsel nach zwei Semestern in Ordnung; nach drei Semestern zu spät; der dritte Wechsel
    ist zu oft; ohne Erfolg im Vorstudium: Z 3; Ausnahme macht alles unschädlich; Wartezeit
    abgelaufen (drei Semester danach). -/
example :
    gruende { semesterImVorstudium := 2 } = [] ∧
    gruende { semesterImVorstudium := 3 } = [.zuSpaet] ∧
    gruende { semesterImVorstudium := 2, fruehere := 2 } = [.zuOft] ∧
    gruende { semesterImVorstudium := 2, vorstudiumErfolg := false } = [.vorstudiumOhneErfolg] ∧
    gruende { semesterImVorstudium := 2, vorstudiumErfolg := false, neuesStudiumErfolg := true } = [] ∧
    gruende { semesterImVorstudium := 3, ausnahmen := { unabwendbaresEreignis := true } } = [] ∧
    gruende { semesterImVorstudium := 3, semesterSeitWechsel := 3 } = [] ∧
    gruende { semesterImVorstudium := 3, semesterSeitWechsel := 2 } = [.zuSpaet] ∧
    gruende { semesterImVorstudium := 3, fruehere := 2, vorstudiumErfolg := false } =
      [.zuOft, .zuSpaet, .vorstudiumOhneErfolg] := by
  decide

/-- Befund (VwGH Ra 2022/16/0036): Ein Wechsel nach dem dritten Semester ist ohne Ausnahme sofort
    schädlich. -/
theorem wechsel_nach_drittem_schaedlich (n : Nat) (h : 3 ≤ n) :
    Grund.zuSpaet ∈ gruende { semesterImVorstudium := n } := by
  have h1 : zuSpaetBeachtlich { semesterImVorstudium := n } = true := by
    simp [zuSpaetBeachtlich, wartezeit, anerkannteSemester]
    omega
  simp [gruende, h1, Ausnahmen.liegtVor]

/-- Befund: Ein Wechsel nach höchstens zwei Semestern ist nicht schädlich, wenn es höchstens der
    zweite Wechsel ist (Abs 1 Z 1) und aus dem Vorstudium oder schon aus dem neuen Studium ein
    günstiger Studienerfolg nachgewiesen ist (Abs 1 Z 3). Ohne diesen Nachweis bleibt der Grund
    `.vorstudiumOhneErfolg` (siehe das Beispiel oben). -/
theorem wechsel_nach_zweitem_unschaedlich (w : Wechsel) (h : w.semesterImVorstudium ≤ 2)
    (hf : w.fruehere < 2) (he : w.vorstudiumErfolg = true ∨ w.neuesStudiumErfolg = true) :
    gruende w = [] := by
  have h1 : zuSpaetBeachtlich w = false := by
    simp [zuSpaetBeachtlich]
    omega
  have h2 : ¬ (2 ≤ w.fruehere) := by omega
  have h3 : (!w.vorstudiumErfolg && !w.neuesStudiumErfolg) = false := by
    rcases he with he | he <;> simp [he]
  simp [gruende, h1, h2, h3]

/-- Befund: Ein dritter Wechsel ist ohne Ausnahme immer schädlich (Abs 1 Z 1). -/
theorem dritter_wechsel_schaedlich (n k : Nat) (h : 2 ≤ k) :
    Grund.zuOft ∈ gruende { semesterImVorstudium := n, fruehere := k } := by
  simp [gruende, Ausnahmen.liegtVor, h]

/-- Befund: Liegt eine Ausnahme nach Abs 2 vor, ist der Wechsel nie schädlich. -/
theorem ausnahme_macht_unschaedlich (w : Wechsel) (h : w.ausnahmen.liegtVor = true) :
    gruende w = [] := by
  simp [gruende, h]

/-- Befund: Die Wartezeit beträgt nach drei Semestern im Vorstudium und ohne Anerkennung genau
    drei Semester; mit 5 ECTS (eine Prüfung) zwei, mit 10 ECTS (zwei Prüfungen zu je 5 ECTS) ebenfalls
    nur zwei, mit 30 ECTS zwei, mit 31 ECTS eins, mit 90 ECTS null. Das Modell rundet die Summe der
    anerkannten ECTS auf (Lesart; bei Aufrunden jeder Prüfung einzeln wären es für zwei Prüfungen
    eine Wartezeit von einem Semester). -/
theorem wartezeit_drei_semester :
    wartezeit 3 0 = 3 ∧ wartezeit 3 5 = 2 ∧ wartezeit 3 10 = 2 ∧ wartezeit 3 30 = 2 ∧
    wartezeit 3 31 = 1 ∧ wartezeit 3 90 = 0 := by
  decide

/-- Befund (VwGH Ro 2023/10/0024): Schon eine anerkannte Prüfung (also mindestens 1 ECTS) verkürzt
    die Wartezeit um mindestens ein ganzes Semester (solange sie nicht schon null ist). -/
theorem eine_pruefung_verkuerzt (s e : Nat) (hs : 1 ≤ s) (he : 1 ≤ e) :
    wartezeit s e < wartezeit s 0 := by
  unfold wartezeit anerkannteSemester
  omega

/-! ## Folgen für die Beihilfe (§ 6, § 50 Abs 2 Z 3) -/

/-- Wirkt der Studienwechsel auf die Studienbeihilfe? Die Voraussetzungen nach § 6 im neuen Studium:
    günstiger Studienerfolg nur, wenn `gruende` leer und der ECTS-Nachweis (hier als Parameter
    `erfolgImNeuenStudium`, in den ersten beiden Semestern genügt die Zulassung) erbracht ist. -/
def beihilfeAntragNachWechsel (w : Wechsel) (sozialBeduerftig altersgrenzeOk erfolgImNeuenStudium :
    Bool) : Antrag :=
  { sozialBeduerftig := sozialBeduerftig
    guenstigerStudienerfolg := (gruende w).isEmpty && erfolgImNeuenStudium
    altersgrenzeOk := altersgrenzeOk }

/-- § 50 Abs 2 Z 3: Der Anspruch auf Studienbeihilfe erlischt mit dem Ende des Semesters, nach dem
    ein anderes Studium aufgenommen wird, außer die Voraussetzungen für den Anspruch liegen zum
    Zeitpunkt des Studienwechsels vor. -/
def erloeschenDurchWechsel (a : Antrag) : Bool := !demGrundeNachMoeglich a

/-- Befund: Bei einem schädlichen Wechsel erlischt der Anspruch, es gibt auch bei sonst
    erfüllten Voraussetzungen keine weitere Beihilfe. -/
theorem erloeschen_bei_schaedlichem_wechsel (w : Wechsel) (s a e : Bool)
    (h : gruende w ≠ []) :
    erloeschenDurchWechsel (beihilfeAntragNachWechsel w s a e) = true := by
  have : (gruende w).isEmpty = false := by
    cases hg : gruende w with
    | nil => exact absurd hg h
    | cons _ _ => rfl
  simp [erloeschenDurchWechsel, demGrundeNachMoeglich, fehlende, beihilfeAntragNachWechsel, this]

/-- Beispiele: Wechsel nach zwei Semestern mit Erfolg im neuen Studium: Beihilfe bleibt
    möglich; nach drei Semestern: erloschen; nach Ablauf der Wartezeit wieder möglich. -/
example :
    erloeschenDurchWechsel (beihilfeAntragNachWechsel { semesterImVorstudium := 2 } true true true)
      = false ∧
    erloeschenDurchWechsel (beihilfeAntragNachWechsel { semesterImVorstudium := 3 } true true true)
      = true ∧
    erloeschenDurchWechsel
      (beihilfeAntragNachWechsel { semesterImVorstudium := 3, semesterSeitWechsel := 3 }
        true true true) = false := by
  decide

/-! ## Rückzahlung (§ 48 Abs 2, § 51 Abs 1 Z 5, Abs 3 Z 1) -/

/-- § 48 Abs 2: Mindestnachweis in ECTS, um die Rückzahlung der Beihilfe aus den ersten beiden
    Semestern auszuschließen: die Hälfte der für den weiteren Bezug geforderten (30 im Bachelor,
    also 15). Aufgerundet. -/
def mindestNachweisRueckzahlung (erforderlich : Nat) : Nat := (erforderlich + 1) / 2

/-- § 51 Abs 1 Z 5 mit Abs 3 Z 1: Muss die Beihilfe der ersten beiden Semester zurückgezahlt
    werden? Ja, wenn weniger als das halbe Ausmaß nachgewiesen wurde, außer das Studium wird weiter
    betrieben und binnen der Frist des fünften Semesters wieder günstiger Studienerfolg
    nachgewiesen. -/
def rueckzahlungErsteSemester (erforderlich nachgewiesen : Nat)
    (weiterBetriebenUndErfolgBisSemester5 : Bool) : Bool :=
  decide (nachgewiesen < mindestNachweisRueckzahlung erforderlich) &&
    !weiterBetriebenUndErfolgBisSemester5

/-- Beispiele: mit 15 ECTS im Bachelor keine Rückzahlung, mit 14 schon, es sei denn, der Erfolg
    kommt bis zum fünften Semester nach. -/
example :
    rueckzahlungErsteSemester 30 15 false = false ∧
    rueckzahlungErsteSemester 30 14 false = true ∧
    rueckzahlungErsteSemester 30 14 true = false ∧
    mindestNachweisRueckzahlung 30 = 15 := by
  decide

/-- Befund: Wer in den ersten beiden Semestern mindestens 15 ECTS nachgewiesen hat, muss nichts
    zurückzahlen. Ein späterer Studienwechsel (auch ein schädlicher) ändert daran nichts, er ist
    in dieser Regel kein Tatbestand (§ 51 Abs 1 Z 5 knüpft nur an die Nachweise der ersten beiden
    Semester an). -/
theorem keine_rueckzahlung_ab_15 (n : Nat) (h : 15 ≤ n) (b : Bool) :
    rueckzahlungErsteSemester 30 n b = false := by
  have : ¬ (n < mindestNachweisRueckzahlung 30) := by
    unfold mindestNachweisRueckzahlung; omega
  simp [rueckzahlungErsteSemester, this]

end AustrianLawLean.StudFG.Studienwechsel

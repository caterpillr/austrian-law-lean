import AustrianLawLean.StudFG.Beihilfe
import AustrianLawLean.Grundlagen.WertungSchnittstelle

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

* **VwGH Ra 2022/16/0036 (2025-09-09), Rechtssatz 1** (`ECLI:AT:VWGH:2025:RA2022160036.L01`): »Zwar
  folgt aus § 17 Abs. 1 Z 2 StudFG, dass ein Studienwechsel nach dem dritten inskribierten Semester
  zu einem Verlust des Anspruchs auf Familienbeihilfe führt, jedoch ist dieser Verlust nicht
  endgültig, da aus § 17 Abs. 3 StudFG folgt, dass ein solcher Anspruch (bei Vorliegen der übrigen
  Voraussetzungen) nach Ablauf der Wartezeit, die sich nach der Anzahl der Semester bestimmt, die im
  "zu spät" gewechselten Studium zurückgelegt wurden, wieder besteht.« (Das Verfahren betraf die
  Familienbeihilfe, die auf § 17 StudFG verweist; die Auslegung des § 17 gilt auch hier.)
* **VwGH Ra 2022/16/0036 (2025-09-09), Rechtssatz 2** (`ECLI:AT:VWGH:2025:RA2022160036.L02`): »Nach dem
  klaren Wortlaut des § 17 Abs. 3 StudFG kommt es auf die Anzahl der Semester "in dem gemäß Abs. 1
  Z 2 zu spät gewechselten Studium" an […]«
* **VwGH Ro 2023/10/0024 (2024-11-07), Rechtssatz** (`ECLI:AT:VWGH:2024:RO2023100024.J01`): »[…] Liegt
  demnach auch nur eine anerkannte Prüfung vor, so ist - lege non distinguente - auf ganze Semester
  aufzurunden.«
* **VwGH Ra 2024/16/0076 (2025-02-06), Stammrechtssatz** (`ECLI:AT:VWGH:2025:RA2024160076.L01`): »Nach
  § 17 Abs. 2 Z 2 StudFG liegt kein schädlicher Studienwechsel vor, wenn dieser durch ein unabwendbares
  Ereignis ohne Verschulden des Studierenden zwingend herbeigeführt wurde. Dies ist nach der
  Rechtsprechung des Verwaltungsgerichtshofes der Fall, wenn ein Ereignis eintritt, das eine
  erfolgreiche Fortsetzung des bisher betriebenen Studiums unmöglich macht […]«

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
  mit voller Anerkennung der bisherigen Studienzeit und der unmittelbar nach der Matura vollzogene Wechsel eines schon während
  der Schulzeit betriebenen Studiums (ohne Beihilfe dafür) sind
  nach Abs 2 keine Studienwechsel (`ausnahme_macht_unschaedlich`).
* **Das unabwendbare Ereignis ist eine Wertung (`gruende_wie_bisher`, `gruende_monoton`, `gruende_exakt`,
  `gruende_offen_beispiele`):** Ob ein Ereignis unabwendbar war und den Wechsel zwingend herbeigeführt hat,
  beurteilt die Behörde aus den Umständen (VwGH Ra 2024/16/0076: Ereignis, das die erfolgreiche Fortsetzung des
  Studiums unmöglich macht). Im Modell steht es auf `offen`, bis es jemand entscheidet. Liegen Gründe nach
  Abs 1 vor und ist keine andere Ausnahme erfüllt, sind die Gründe dann offen (`gruende` ist `none`).
  Gibt es keinen Grund oder greift eine feststehende Ausnahme, bleibt der Wechsel unschädlich, auch wenn das
  Ereignis offen ist (`gruende_feststehend_schlaegt_offen`). Für die Beihilfe-Prüfung gilt dasselbe: Fehlt der Nachweis im
  neuen Studium, scheitert Z 3 in jeder Entscheidung des Ereignisses, der Antrag steht fest
  (`beihilfeAntragNachWechsel_ohne_erfolg_entschieden`); sonst ist er genau dann offen, wenn die Entscheidungen des
  Ereignisses verschiedene Anträge ergeben (`beihilfeAntragNachWechsel_monoton_exakt`). Bis 12. 12. 2026 blieb der Antrag
  auch ohne Nachweis offen (Issue 820, `CORRECTIONS.md`).

**Annahmen:** (1) Die Semester des Vorstudiums sind die inskribierten Semester. (2) Die Umrechnung
anerkannter Prüfungen in Semester nimmt 30 ECTS je Semester (§ 18 Abs 5, eigene Anwendung) und rundet
auf (die Summe, nicht jede Prüfung einzeln: eigene Lesart, vom VwGH nicht ausdrücklich entschieden);
der VwGH hat bestätigt, dass auch eine einzige anerkannte Prüfung auf ein ganzes Semester aufgerundet
wird. (3) Die „Hälfte“ des Nachweises nach § 48 Abs 2 wird in ECTS gerechnet (das Gesetz
spricht vom „Stundenausmaß“; Anwendung). (4) Ob ein Ausnahmegrund nach Abs 2 vorliegt, entscheidet
der Aufrufer; das Modell wertet nur die Folge. Ob ein Ereignis „unabwendbar“ ist und den Wechsel „zwingend“
herbeigeführt hat (Z 2), ist eine Wertung der Umstände und im Modell offen, bis jemand entscheidet.

## Nicht modelliert

* § 17 Abs 2 Z 1 im Einzelnen (Gleichwertigkeit nach Inhalt und Umfang), § 15 (Vorstudienzeiten,
  Anspruchsdauer nach dem Wechsel), Studienwechsel zwischen den Einrichtungen des § 3.
* Die Wirkung auf die Familienbeihilfe (§ 2 Abs 1 lit b FLAG verweist auf § 17 StudFG).
* § 51 Abs 1 Z 1 bis 4, Abs 2 und 4 bis 6 (Erschleichung, Aufrechnung, Stundung, Verzinsung, Verjährung).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 17, 48, 50, 51 StudFG, VwGH Ra 2022/16/0036, Ro 2023/10/0024, Ra 2024/16/0076 | `wechsel_nach_drittem_schaedlich`, `wechsel_nach_zweitem_unschaedlich`, `eine_pruefung_verkuerzt`, `erloeschen_bei_schaedlichem_wechsel`, `gruende_wie_bisher`, `gruende_exakt` (offenes unabwendbares Ereignis: Ergebnis `none`), `beihilfeAntragNachWechsel_monoton_exakt`, `beihilfeAntragNachWechsel_ohne_erfolg_entschieden`

namespace AustrianLawLean.StudFG.Studienwechsel

open Beihilfe
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Schädlicher Studienwechsel (§ 17) -/

/-- § 17 Abs 2: Ausnahmen, in denen der Wechsel nicht als Studienwechsel gilt. -/
structure Ausnahmen where
  /-- Z 1: gesamte Studienzeit des Vorstudiums wird für die Anspruchsdauer berücksichtigt
      (Gleichwertigkeit). -/
  gleichwertig : Bool := false
  /-- Z 2: unabwendbares Ereignis ohne Verschulden, das den Wechsel zwingend herbeiführt. Eine Wertung der Umstände;
      Voreinstellung offen. -/
  unabwendbaresEreignis : Wertung := .offen
  /-- Z 3: Ein **schon während des Besuchs der höheren Schule betriebenes** Studium wird unmittelbar nach der Reifeprüfung
      gewechselt, und für dieses Studium wurde keine Studienbeihilfe bezogen. Ein nach der Matura begonnenes Studium fällt nicht
      darunter. -/
  nachReifepruefung : Bool := false
  /-- Z 4: Aufnahme eines Masterstudiums oder kombinierten Master- und Doktoratsstudiums gemäß § 15 Abs 2, also nach
      abgeschlossenem Vorstudium und in den Fristen. -/
  master : Bool := false
  /-- Z 5: Aufnahme eines Doktoratsstudiums gemäß § 15 Abs 3, also nach abgeschlossenem Studium und in den Fristen. -/
  doktorat : Bool := false
  deriving DecidableEq, Repr

/-- Liegt eine Ausnahme nach Abs 2 vor? Die Ausnahmen Z 1, 3, 4 und 5 sind Tatsachen, Z 2 ist eine Wertung; verknüpft wird mit
    dem Kleene-`oder`: Steht eine Tatsachen-Ausnahme fest, ist das Ergebnis `ja`, auch wenn Z 2 offen ist. -/
def Ausnahmen.liegtVorW (a : Ausnahmen) : Wertung :=
  Wertung.oder (Wertung.ofBool (a.gleichwertig || a.nachReifepruefung || a.master || a.doktorat)) a.unabwendbaresEreignis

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

/-- § 17 Abs 1: Gründe, aus denen kein günstiger Studienerfolg vorliegt, ohne die Ausnahmen des Abs 2 zu prüfen (nur Tatsachen). -/
def gruendeOhneAusnahme (w : Wechsel) : List Grund :=
  (if decide (2 ≤ w.fruehere) then [.zuOft] else []) ++
  (if zuSpaetBeachtlich w then [.zuSpaet] else []) ++
  (if !w.vorstudiumErfolg && !w.neuesStudiumErfolg then [.vorstudiumOhneErfolg] else [])

/-- § 17 Abs 1 und 2: Gründe, aus denen kein günstiger Studienerfolg vorliegt. `some []` heißt: der Studienwechsel steht
    einem günstigen Studienerfolg nicht entgegen (der Nachweis der ECTS nach § 20 ist davon unabhängig); `none` heißt: offen,
    denn es liegen Gründe nach Abs 1 vor, und ob die Ausnahme Z 2 (unabwendbares Ereignis, eine Wertung) sie aufhebt, ist offen.
    Gibt es keinen Grund, ist der Wechsel unschädlich, gleich was die Ausnahmen sind. -/
def gruende (w : Wechsel) : Option (List Grund) :=
  if (gruendeOhneAusnahme w).isEmpty then some []
  else match w.ausnahmen.liegtVorW with
    | .ja => some []
    | .nein => some (gruendeOhneAusnahme w)
    | .offen => none

/-- Beispiele: Wechsel nach zwei Semestern in Ordnung (auch bei offenem Ereignis); nach drei Semestern zu spät, sofern nichts
    ausnimmt; der dritte Wechsel ist zu oft; ohne Erfolg im Vorstudium: Z 3; Ausnahme macht alles unschädlich; Wartezeit
    abgelaufen (drei Semester danach). -/
example :
    gruende { semesterImVorstudium := 2 } = some [] ∧
    gruende { semesterImVorstudium := 3, ausnahmen := { unabwendbaresEreignis := .nein } } = some [.zuSpaet] ∧
    gruende { semesterImVorstudium := 2, fruehere := 2, ausnahmen := { unabwendbaresEreignis := .nein } } = some [.zuOft] ∧
    gruende { semesterImVorstudium := 2, vorstudiumErfolg := false, ausnahmen := { unabwendbaresEreignis := .nein } } =
      some [.vorstudiumOhneErfolg] ∧
    gruende { semesterImVorstudium := 2, vorstudiumErfolg := false, neuesStudiumErfolg := true } = some [] ∧
    gruende { semesterImVorstudium := 3, ausnahmen := { unabwendbaresEreignis := .ja } } = some [] ∧
    gruende { semesterImVorstudium := 3, semesterSeitWechsel := 3 } = some [] ∧
    gruende { semesterImVorstudium := 3, semesterSeitWechsel := 2, ausnahmen := { unabwendbaresEreignis := .nein } } =
      some [.zuSpaet] ∧
    gruende { semesterImVorstudium := 3, fruehere := 2, vorstudiumErfolg := false,
              ausnahmen := { unabwendbaresEreignis := .nein } } = some [.zuOft, .zuSpaet, .vorstudiumOhneErfolg] := by
  decide

/-- Befund (VwGH Ra 2022/16/0036): Ein Wechsel nach dem dritten Semester ist, wenn keine Ausnahme nach Abs 2 vorliegt (alle
    Ausnahmen entschieden und nicht erfüllt), sofort schädlich. -/
theorem wechsel_nach_drittem_schaedlich (n : Nat) (h : 3 ≤ n) :
    ∃ l, gruende { semesterImVorstudium := n, ausnahmen := { unabwendbaresEreignis := .nein } } = some l ∧
      Grund.zuSpaet ∈ l := by
  have h1 : zuSpaetBeachtlich { semesterImVorstudium := n, ausnahmen := { unabwendbaresEreignis := .nein } } = true := by
    simp [zuSpaetBeachtlich, wartezeit, anerkannteSemester]
    omega
  refine ⟨[.zuSpaet], ?_, by simp⟩
  simp [gruende, gruendeOhneAusnahme, h1, Ausnahmen.liegtVorW, Wertung.oder, Wertung.ofBool]

/-- Befund: Ein Wechsel nach höchstens zwei Semestern ist nicht schädlich, wenn es höchstens der
    zweite Wechsel ist (Abs 1 Z 1) und aus dem Vorstudium oder schon aus dem neuen Studium ein
    günstiger Studienerfolg nachgewiesen ist (Abs 1 Z 3). Das gilt unabhängig von den Ausnahmen (auch bei offenem
    Ereignis). Ohne diesen Nachweis bleibt der Grund `.vorstudiumOhneErfolg` (siehe das Beispiel oben). -/
theorem wechsel_nach_zweitem_unschaedlich (w : Wechsel) (h : w.semesterImVorstudium ≤ 2)
    (hf : w.fruehere < 2) (he : w.vorstudiumErfolg = true ∨ w.neuesStudiumErfolg = true) :
    gruende w = some [] := by
  have h1 : zuSpaetBeachtlich w = false := by
    simp [zuSpaetBeachtlich]
    omega
  have h2 : ¬ (2 ≤ w.fruehere) := by omega
  have h3 : (!w.vorstudiumErfolg && !w.neuesStudiumErfolg) = false := by
    rcases he with he | he <;> simp [he]
  simp [gruende, gruendeOhneAusnahme, h1, h2, h3]

/-- Befund: Ein dritter Wechsel ist ohne Ausnahme (entschieden und nicht erfüllt) immer schädlich (Abs 1 Z 1). -/
theorem dritter_wechsel_schaedlich (w : Wechsel) (h : 2 ≤ w.fruehere) (hn : w.ausnahmen.liegtVorW = .nein) :
    ∃ l, gruende w = some l ∧ Grund.zuOft ∈ l := by
  have hne : (gruendeOhneAusnahme w).isEmpty = false := by simp [gruendeOhneAusnahme, h]
  refine ⟨gruendeOhneAusnahme w, ?_, by simp [gruendeOhneAusnahme, h]⟩
  simp [gruende, hne, hn]

/-- Befund: Liegt eine Ausnahme nach Abs 2 vor (`ja`), ist der Wechsel nie schädlich. -/
theorem ausnahme_macht_unschaedlich (w : Wechsel) (h : w.ausnahmen.liegtVorW = .ja) :
    gruende w = some [] := by
  unfold gruende
  split <;> simp [h]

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
    `erfolgImNeuenStudium`, in den ersten beiden Semestern genügt die Zulassung) erbracht ist. `none`, wenn `gruende` offen ist
    (das unabwendbare Ereignis steht aus) **und** der Nachweis im neuen Studium erbracht ist: Fehlt er, scheitert Z 3
    in jeder Entscheidung des Ereignisses (`guenstigerStudienerfolg` ist `false`), und das Ereignis ändert den Antrag nicht
    (feststehend schlägt offen, `beihilfeAntragNachWechsel_exakt`). -/
def beihilfeAntragNachWechsel (w : Wechsel) (sozialBeduerftig altersgrenzeOk erfolgImNeuenStudium :
    Bool) : Option Antrag :=
  match gruende w with
  | some g =>
    some { sozialBeduerftig := sozialBeduerftig
           guenstigerStudienerfolg := g.isEmpty && erfolgImNeuenStudium
           altersgrenzeOk := altersgrenzeOk }
  | none =>
    if erfolgImNeuenStudium then none
    else some { sozialBeduerftig := sozialBeduerftig
                guenstigerStudienerfolg := false
                altersgrenzeOk := altersgrenzeOk }

/-- § 50 Abs 2 Z 3: Der Anspruch auf Studienbeihilfe erlischt mit dem Ende des Semesters, nach dem
    ein anderes Studium aufgenommen wird, außer die Voraussetzungen für den Anspruch liegen zum
    Zeitpunkt des Studienwechsels vor. -/
def erloeschenDurchWechsel (a : Antrag) : Bool := !demGrundeNachMoeglich a

/-- Befund: Bei einem schädlichen Wechsel (es liegt mindestens ein Grund vor, und keine Ausnahme greift) erlischt der Anspruch,
    es gibt auch bei sonst erfüllten Voraussetzungen keine weitere Beihilfe. -/
theorem erloeschen_bei_schaedlichem_wechsel (w : Wechsel) (s a e : Bool) (g : Grund) (gs : List Grund)
    (h : gruende w = some (g :: gs)) :
    (beihilfeAntragNachWechsel w s a e).map erloeschenDurchWechsel = some true := by
  simp [beihilfeAntragNachWechsel, h, erloeschenDurchWechsel, demGrundeNachMoeglich, fehlende]

/-- Beispiele: Wechsel nach zwei Semestern mit Erfolg im neuen Studium: Beihilfe bleibt
    möglich (auch bei offenem Ereignis); nach drei Semestern: erloeschen, wenn das Ereignis verneint ist, und offen, solange
    es offen ist; nach Ablauf der Wartezeit wieder möglich. -/
example :
    (beihilfeAntragNachWechsel { semesterImVorstudium := 2 } true true true).map erloeschenDurchWechsel
      = some false ∧
    (beihilfeAntragNachWechsel { semesterImVorstudium := 3, ausnahmen := { unabwendbaresEreignis := .nein } } true true true).map
      erloeschenDurchWechsel = some true ∧
    beihilfeAntragNachWechsel { semesterImVorstudium := 3 } true true true = none ∧
    (beihilfeAntragNachWechsel { semesterImVorstudium := 3, ausnahmen := { unabwendbaresEreignis := .ja } } true true true).map
      erloeschenDurchWechsel = some false ∧
    (beihilfeAntragNachWechsel { semesterImVorstudium := 3, semesterSeitWechsel := 3 }
        true true true).map erloeschenDurchWechsel = some false := by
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

/-! ## Abbruch nach dem ersten Semester und verspätete Vorlage (§ 48 Abs 3, § 51 Abs 1 Z 6, Abs 3 Z 2) -/

/-- § 48 Abs 3: Wer im ersten Semester Beihilfe bezogen hat und danach nicht unmittelbar weiter studiert, braucht zum Ausschluss
    der Rückzahlung Nachweise im Umfang von sieben ECTS.
    @key p48/abs3/satz1 -/
def mindestNachweisAbbruch : Nat := 7

/-- § 51 Abs 1 Z 6 mit Abs 3 Z 1 und 2: Ist die Beihilfe des ersten Semesters nach Abbruch oder Unterbrechung zurückzuzahlen?
    Nicht bei mindestens sieben ECTS, nicht, wenn die Nachweise rechtzeitig erworben und nur zu spät vorgelegt wurden, und nicht,
    wenn das Studium weiter betrieben und bis zur Antragsfrist des fünften Semesters wieder günstiger Studienerfolg nachgewiesen wird.
    @key p51/abs1/z6 -/
def rueckzahlungNachAbbruch (nachgewiesen : Nat) (rechtzeitigErworben weiterBetriebenUndErfolgBisSemester5 : Bool) : Bool :=
  decide (nachgewiesen < mindestNachweisAbbruch) && !rechtzeitigErworben && !weiterBetriebenUndErfolgBisSemester5

/-- § 51 Abs 3 Z 2 bei den ersten beiden Semestern: Wurden die nötigen Nachweise rechtzeitig erworben, aber zu spät vorgelegt,
    entfällt die Rückforderung.
    @key p51/abs3/z2 -/
def rueckzahlungNachVorlage (erforderlich nachgewiesen : Nat) (rechtzeitigErworben weiterBetriebenUndErfolgBisSemester5 : Bool) : Bool :=
  rueckzahlungErsteSemester erforderlich nachgewiesen weiterBetriebenUndErfolgBisSemester5 && !rechtzeitigErworben

/-- Beispiele: Bachelor, Master und Doktorat brauchen die Hälfte (15, 10, 6 ECTS); nach Abbruch genügen 7 ECTS; rechtzeitig
    erworbene, spät vorgelegte Nachweise genügen. -/
example :
    mindestNachweisRueckzahlung 30 = 15 ∧ mindestNachweisRueckzahlung 20 = 10 ∧ mindestNachweisRueckzahlung 12 = 6 ∧
    rueckzahlungNachAbbruch 7 false false = false ∧ rueckzahlungNachAbbruch 6 false false = true ∧
    rueckzahlungNachAbbruch 6 true false = false ∧ rueckzahlungNachAbbruch 6 false true = false ∧
    rueckzahlungNachVorlage 30 14 false false = true ∧ rueckzahlungNachVorlage 30 14 true false = false := by
  decide

/-! ## Offenes unabwendbares Ereignis (Wertung) -/

/-- **Satz (Verhalten wie bisher):** Ist das Ereignis entschieden, rechnet `gruende` wie die frühere Bool-Fassung
    (`unabwendbaresEreignis : Bool`, `ja` als `true`): Liegt eine Ausnahme vor, gibt es keine Gründe; sonst die Gründe nach
    Abs 1. -/
theorem gruende_wie_bisher (w : Wechsel) (h : w.ausnahmen.unabwendbaresEreignis ≠ .offen) :
    gruende w = some (if (w.ausnahmen.gleichwertig || decide (w.ausnahmen.unabwendbaresEreignis = .ja) ||
        w.ausnahmen.nachReifepruefung || w.ausnahmen.master || w.ausnahmen.doktorat) = true then []
      else gruendeOhneAusnahme w) := by
  unfold gruende Ausnahmen.liegtVorW
  cases hu : w.ausnahmen.unabwendbaresEreignis <;> rw [hu] at h <;> try exact absurd rfl h
  all_goals
    cases hE : (gruendeOhneAusnahme w).isEmpty <;> cases hg : w.ausnahmen.gleichwertig <;>
      cases hn : w.ausnahmen.nachReifepruefung <;> cases hm : w.ausnahmen.master <;>
      cases hd : w.ausnahmen.doktorat <;> simp_all [Wertung.oder, Wertung.ofBool]

/-- **Satz (feststehend schlägt offen, § 17 Abs 1 und 2):** Gibt es keinen Grund nach Abs 1 oder greift eine Ausnahme aus einer
    Tatsache (Z 1, 3, 4 oder 5), ist der Wechsel unschädlich, auch wenn das unabwendbare Ereignis (Z 2) offen ist. -/
theorem gruende_feststehend_schlaegt_offen (w : Wechsel)
    (h : gruendeOhneAusnahme w = [] ∨
      (w.ausnahmen.gleichwertig || w.ausnahmen.nachReifepruefung || w.ausnahmen.master || w.ausnahmen.doktorat) = true) :
    gruende w = some [] := by
  rcases h with h | h
  · simp [gruende, h]
  · have : w.ausnahmen.liegtVorW = .ja := by simp [Ausnahmen.liegtVorW, h, Wertung.oder, Wertung.ofBool]
    exact ausnahme_macht_unschaedlich w this

/-- Der Wechsel als Eingabe: `w'` verfeinert `w`, wenn es sich nur im unabwendbaren Ereignis unterscheidet und dieses
    verfeinert; entschieden heißt: das Ereignis ist nicht `offen`. -/
instance : Grundlagen.WertungSchnittstelle.Verfeinerbar Wechsel :=
  ⟨fun w w' => ∃ c, w' = { w with ausnahmen := { w.ausnahmen with unabwendbaresEreignis := c } } ∧
      Wertung.Verfeinert w.ausnahmen.unabwendbaresEreignis c,
   fun w => w.ausnahmen.unabwendbaresEreignis ≠ .offen⟩

/-- Die Gründe als flacher Ergebnistyp: `none` ist der Offen-Ausgang, jedes `some` ist entschieden. -/
instance : Grundlagen.WertungSchnittstelle.Verfeinerbar (Option (List Grund)) :=
  Grundlagen.WertungSchnittstelle.Verfeinerbar.flach none

/-- Hilfssatz: Der Wechsel ist genau dann unschädlich oder entschieden, wenn die Gründe leer sind oder die Ausnahmen entscheiden:
    als Wertung (`ja`: unschädlich, `nein`: die Gründe, `offen`: offen) zerlegt in eine Tatsache und das Ereignis. -/
private theorem unschaedlich_monoton_exakt :
    Grundlagen.WertungSchnittstelle.Monoton (fun w : Wechsel =>
      Wertung.oder (Wertung.ofBool (gruendeOhneAusnahme w).isEmpty) w.ausnahmen.liegtVorW) ∧
    Grundlagen.WertungSchnittstelle.Exakt (fun w : Wechsel =>
      Wertung.oder (Wertung.ofBool (gruendeOhneAusnahme w).isEmpty) w.ausnahmen.liegtVorW) := by
  have hfix : ∀ w w' : Wechsel, Grundlagen.WertungSchnittstelle.Verfeinerbar.Verfeinert w w' →
      (fun c => Wertung.oder (Wertung.ofBool (gruendeOhneAusnahme w').isEmpty)
        (Wertung.oder (Wertung.ofBool (w'.ausnahmen.gleichwertig || w'.ausnahmen.nachReifepruefung || w'.ausnahmen.master ||
          w'.ausnahmen.doktorat)) c)) =
      (fun c => Wertung.oder (Wertung.ofBool (gruendeOhneAusnahme w).isEmpty)
        (Wertung.oder (Wertung.ofBool (w.ausnahmen.gleichwertig || w.ausnahmen.nachReifepruefung || w.ausnahmen.master ||
          w.ausnahmen.doktorat)) c)) := by
    rintro w _ ⟨c, rfl, _⟩; rfl
  refine ⟨Grundlagen.WertungSchnittstelle.Monoton.zerlegt
      (g := fun (w : Wechsel) (c : Wertung) => Wertung.oder (Wertung.ofBool (gruendeOhneAusnahme w).isEmpty)
        (Wertung.oder (Wertung.ofBool (w.ausnahmen.gleichwertig || w.ausnahmen.nachReifepruefung || w.ausnahmen.master ||
          w.ausnahmen.doktorat)) c))
      (r := fun (w : Wechsel) => w.ausnahmen.unabwendbaresEreignis)
      (fun w c c' h => Wertung.oder_mono (Wertung.verfeinert_refl _) (Wertung.oder_mono (Wertung.verfeinert_refl _) h))
      hfix (by rintro w _ ⟨c, rfl, hc⟩; exact hc),
    Grundlagen.WertungSchnittstelle.Exakt.zerlegt
      (g := fun (w : Wechsel) (c : Wertung) => Wertung.oder (Wertung.ofBool (gruendeOhneAusnahme w).isEmpty)
        (Wertung.oder (Wertung.ofBool (w.ausnahmen.gleichwertig || w.ausnahmen.nachReifepruefung || w.ausnahmen.master ||
          w.ausnahmen.doktorat)) c))
      (r := fun (w : Wechsel) => w.ausnahmen.unabwendbaresEreignis)
      (fun w => Grundlagen.WertungSchnittstelle.Exakt.ofBool_oder _
        (Grundlagen.WertungSchnittstelle.Exakt.ofBool_oder _ Grundlagen.WertungSchnittstelle.exakt_wertung))
      hfix (fun w c h => ⟨{ w with ausnahmen := { w.ausnahmen with unabwendbaresEreignis := c } }, ⟨c, rfl, h⟩, rfl⟩)⟩

/-- **Satz (Monotonie und Exaktheit, `gruende`, Schnittstelle):** Entscheidet man das unabwendbare Ereignis, verfeinern sich die
    Gründe: `none` darf sich entscheiden, Entschiedenes bleibt. Und sie sind genau dann offen, wenn zwei Verfeinerungen des
    Ereignisses verschieden ausgehen (`Grundlagen.WertungSchnittstelle.offen_gdw`). Aus
    `Grundlagen.WertungSchnittstelle.flach_monoton_exakt`. -/
theorem gruende_monoton_exakt :
    Grundlagen.WertungSchnittstelle.Monoton gruende ∧ Grundlagen.WertungSchnittstelle.Exakt gruende := by
  obtain ⟨hm, he⟩ := unschaedlich_monoton_exakt
  exact Grundlagen.WertungSchnittstelle.flach_monoton_exakt (none : Option (List Grund))
    (fun w : Wechsel => Wertung.oder (Wertung.ofBool (gruendeOhneAusnahme w).isEmpty) w.ausnahmen.liegtVorW)
    (fun _ => some []) (fun w => some (gruendeOhneAusnahme w))
    (fun w => by
      unfold gruende
      cases hE : (gruendeOhneAusnahme w).isEmpty <;> cases hl : w.ausnahmen.liegtVorW <;>
        simp_all [Wertung.oder, Wertung.ofBool])
    hm he (fun _ _ _ => rfl) (by rintro w _ ⟨c, rfl, _⟩; rfl)
    (fun _ => by simp) (fun _ => by simp)
    (fun w hw => by
      have hE : (gruendeOhneAusnahme w).isEmpty = false := by
        revert hw
        cases hE : (gruendeOhneAusnahme w).isEmpty <;> simp [Wertung.oder, Wertung.ofBool]
      have : gruendeOhneAusnahme w ≠ [] := by intro h; simp [h] at hE
      simpa using this.symm)

/-- **Satz (Monotonie, `gruende`):** Aus `gruende_monoton_exakt`. -/
theorem gruende_monoton : Grundlagen.WertungSchnittstelle.Monoton gruende := gruende_monoton_exakt.1

/-- **Satz (Exaktheit, `gruende`):** Aus `gruende_monoton_exakt`. -/
theorem gruende_exakt : Grundlagen.WertungSchnittstelle.Exakt gruende := gruende_monoton_exakt.2

/-- **Satz (Vollständigkeit, `gruende`, Schnittstelle):** Ist das Ereignis entschieden, sind die Gründe nie `none`. -/
theorem gruende_vollstaendig : Grundlagen.WertungSchnittstelle.Vollstaendig gruende :=
  Grundlagen.WertungSchnittstelle.Exakt.vollstaendig
    (by rintro w _ hw ⟨c, rfl, hc⟩
        have := Wertung.gleich_wenn_bestimmt hc hw
        rw [← this])
    gruende_exakt

/-- Nicht-Leerheit von `Verfeinerbar.Entschieden` für `Wechsel` (`gruende_vollstaendig`). -/
example :
    let w : Wechsel := { semesterImVorstudium := 2, ausnahmen := { unabwendbaresEreignis := .nein } }
    Grundlagen.WertungSchnittstelle.Verfeinerbar.Entschieden w ∧
    Grundlagen.WertungSchnittstelle.Verfeinerbar.Entschieden (gruende w) := by
  have h : Grundlagen.WertungSchnittstelle.Verfeinerbar.Entschieden
      ({ semesterImVorstudium := 2, ausnahmen := { unabwendbaresEreignis := .nein } } : Wechsel) := by
    intro h; cases h
  exact ⟨h, gruende_vollstaendig _ h⟩

/-- Der Beihilfe-Antrag als flacher Ergebnistyp: `none` ist der Offen-Ausgang. -/
instance : Grundlagen.WertungSchnittstelle.Verfeinerbar (Option Antrag) :=
  Grundlagen.WertungSchnittstelle.Verfeinerbar.flach none

/-- **Satz (Monotonie und Exaktheit der Beihilfe-Prüfung, Schnittstelle):** `beihilfeAntragNachWechsel` ist monoton (ein offener Antrag
    darf sich entscheiden, ein entschiedener bleibt) und exakt: Der Antrag ist genau dann offen (`none`), wenn der Nachweis im neuen
    Studium erbracht ist und zwei Entscheidungen des unabwendbaren Ereignisses verschiedene Anträge ergeben (`ja`: Z 3 erfüllt,
    `nein`: die Gründe bleiben, Z 3 fehlt; `Grundlagen.WertungSchnittstelle.offen_gdw`). Ohne den Nachweis ist der Antrag nie
    offen (`beihilfeAntragNachWechsel_ohne_erfolg_entschieden`). Aus `Grundlagen.WertungSchnittstelle.flach_monoton_exakt`. -/
theorem beihilfeAntragNachWechsel_monoton_exakt (s a e : Bool) :
    Grundlagen.WertungSchnittstelle.Monoton (fun w => beihilfeAntragNachWechsel w s a e) ∧
    Grundlagen.WertungSchnittstelle.Exakt (fun w => beihilfeAntragNachWechsel w s a e) := by
  cases e
  · -- ohne Nachweis im neuen Studium: der Antrag steht immer fest
    have hc : ∀ w : Wechsel, beihilfeAntragNachWechsel w s a false =
        some { sozialBeduerftig := s, guenstigerStudienerfolg := false, altersgrenzeOk := a } := by
      intro w
      unfold beihilfeAntragNachWechsel
      cases hg : gruende w <;> simp
    refine ⟨?_, ?_⟩
    · intro w w' _
      show beihilfeAntragNachWechsel w s a false = none ∨
        beihilfeAntragNachWechsel w s a false = beihilfeAntragNachWechsel w' s a false
      right; rw [hc w, hc w']
    · intro w hn
      apply absurd _ hn
      show beihilfeAntragNachWechsel w s a false ≠ none
      rw [hc w]; simp
  · obtain ⟨hm, he⟩ := unschaedlich_monoton_exakt
    exact Grundlagen.WertungSchnittstelle.flach_monoton_exakt (none : Option Antrag)
      (fun w : Wechsel => Wertung.oder (Wertung.ofBool (gruendeOhneAusnahme w).isEmpty) w.ausnahmen.liegtVorW)
      (fun _ => some { sozialBeduerftig := s, guenstigerStudienerfolg := true, altersgrenzeOk := a })
      (fun _ => some { sozialBeduerftig := s, guenstigerStudienerfolg := false, altersgrenzeOk := a })
      (fun w => by
        unfold beihilfeAntragNachWechsel gruende
        cases hE : (gruendeOhneAusnahme w).isEmpty <;> cases hl : w.ausnahmen.liegtVorW <;>
          simp_all [Wertung.oder, Wertung.ofBool])
      hm he (by rintro w _ ⟨c, rfl, _⟩; rfl) (by rintro w _ ⟨c, rfl, _⟩; rfl)
      (fun _ => by simp) (fun _ => by simp)
      (fun _ _ => by simp)

/-- **Satz (Monotonie, Beihilfe-Prüfung):** Aus `beihilfeAntragNachWechsel_monoton_exakt`. -/
theorem beihilfeAntragNachWechsel_monoton (s a e : Bool) :
    Grundlagen.WertungSchnittstelle.Monoton (fun w => beihilfeAntragNachWechsel w s a e) :=
  (beihilfeAntragNachWechsel_monoton_exakt s a e).1

/-- **Satz (Exaktheit, Beihilfe-Prüfung):** Aus `beihilfeAntragNachWechsel_monoton_exakt`. -/
theorem beihilfeAntragNachWechsel_exakt (s a e : Bool) :
    Grundlagen.WertungSchnittstelle.Exakt (fun w => beihilfeAntragNachWechsel w s a e) :=
  (beihilfeAntragNachWechsel_monoton_exakt s a e).2

/-- **Satz (feststehend schlägt offen, Beihilfe-Prüfung):** Fehlt der Nachweis im neuen Studium, ist der Antrag nie offen, gleich wie
    das unabwendbare Ereignis steht: Z 3 (günstiger Studienerfolg) scheitert in jeder Entscheidung des Ereignisses. -/
theorem beihilfeAntragNachWechsel_ohne_erfolg_entschieden (w : Wechsel) (s a : Bool) :
    beihilfeAntragNachWechsel w s a false =
      some { sozialBeduerftig := s, guenstigerStudienerfolg := false, altersgrenzeOk := a } := by
  unfold beihilfeAntragNachWechsel
  cases hg : gruende w <;> simp

/-- **Beispiel (offenes Ereignis, AP 209c):** Nach drei Semestern ohne weitere Ausnahme hängt der Studienerfolg am offenen
    Ereignis: `gruende` ist `none` (voreingestellt), mit `ja` leer, mit `nein` der Grund `zuSpaet`. Eine Tatsachen-Ausnahme
    (Master) oder fehlende Gründe schlagen das Offene. Der Antrag ist nur dann offen, wenn der Nachweis im neuen Studium
    erbracht ist (`true`: `none`, die beiden Entscheidungen des Ereignisses ergeben verschiedene Anträge); fehlt er (`false`),
    steht der Antrag mit `guenstigerStudienerfolg := false` fest, in beiden Entscheidungen gleich. Auch ohne Gründe (zwei
    Semester) und mit entschiedenem Ereignis ist der Antrag entschieden, mit und ohne Nachweis. -/
theorem gruende_offen_beispiele :
    ({ semesterImVorstudium := 3 } : Wechsel).ausnahmen.unabwendbaresEreignis = .offen ∧
    gruende { semesterImVorstudium := 3 } = none ∧
    gruende { semesterImVorstudium := 3, ausnahmen := { unabwendbaresEreignis := .ja } } = some [] ∧
    gruende { semesterImVorstudium := 3, ausnahmen := { unabwendbaresEreignis := .nein } } = some [.zuSpaet] ∧
    gruende { semesterImVorstudium := 3, ausnahmen := { master := true } } = some [] ∧
    gruende { semesterImVorstudium := 3, ausnahmen := { gleichwertig := true } } = some [] ∧
    gruende { semesterImVorstudium := 3, ausnahmen := { nachReifepruefung := true } } = some [] ∧
    gruende { semesterImVorstudium := 3, ausnahmen := { doktorat := true } } = some [] ∧
    gruende { semesterImVorstudium := 2 } = some [] ∧
    gruende { semesterImVorstudium := 2, fruehere := 2 } = none ∧
    gruende { semesterImVorstudium := 2, vorstudiumErfolg := false } = none ∧
    beihilfeAntragNachWechsel { semesterImVorstudium := 3 } true true true = none ∧
    beihilfeAntragNachWechsel { semesterImVorstudium := 3, ausnahmen := { unabwendbaresEreignis := .ja } } true true true
      ≠ beihilfeAntragNachWechsel { semesterImVorstudium := 3, ausnahmen := { unabwendbaresEreignis := .nein } } true true
        true ∧
    beihilfeAntragNachWechsel { semesterImVorstudium := 3 } true true false =
      some { sozialBeduerftig := true, guenstigerStudienerfolg := false, altersgrenzeOk := true } ∧
    beihilfeAntragNachWechsel { semesterImVorstudium := 3, ausnahmen := { unabwendbaresEreignis := .ja } } true true false
      = beihilfeAntragNachWechsel { semesterImVorstudium := 3, ausnahmen := { unabwendbaresEreignis := .nein } } true true
        false ∧
    beihilfeAntragNachWechsel { semesterImVorstudium := 2 } true true true =
      some { sozialBeduerftig := true, guenstigerStudienerfolg := true, altersgrenzeOk := true } ∧
    beihilfeAntragNachWechsel { semesterImVorstudium := 2 } true true false =
      some { sozialBeduerftig := true, guenstigerStudienerfolg := false, altersgrenzeOk := true } := by
  decide

end AustrianLawLean.StudFG.Studienwechsel

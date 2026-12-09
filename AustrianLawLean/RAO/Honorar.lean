import AustrianLawLean.Grundlagen.Datum

/-!
# Rechtsanwälte: Honorarvereinbarung, Quota litis und Vergütung des bestellten Rechtsanwalts (§ 16 RAO, § 879 Abs 2 Z 2 ABGB)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Rechtsanwaltsordnung (RAO) § 16 (`NOR40221681`, in Kraft seit 1. April 2020); ABGB § 879 (`NOR12018602`).
Eine später kundgemachte Fassung von RAO § 16 gibt es nicht (abgefragt mit `--datum 2029-06-01`: dieselbe Dokumentnummer).

Zitate:
* **§ 16 Abs 1 RAO:** „Der Rechtsanwalt kann sein Honorar mit der Partei frei vereinbaren. Er ist jedoch nicht berechtigt, eine ihm anvertraute Streitsache ganz oder teilweise an sich zu lösen.“
* **§ 16 Abs 2 RAO (Satz 2):** „Er hat an die von ihm vertretene oder verteidigte Partei, vorbehaltlich weitergehender verfahrensrechtlicher Vorschriften, nur so weit einen Entlohnungsanspruch, als ihr der unterlegene Gegner Kosten ersetzt.“ (Satz 1 betrifft den nach den §§ 45 oder 45a bestellten Rechtsanwalt.)
* **§ 16 Abs 4 RAO (Satz 1 bis 3):** „In Verfahren, in denen der nach den §§ 45 oder 45a bestellte Rechtsanwalt innerhalb eines Jahres ab dem ersten von ihm geleisteten Verhandlungstag mehr als zehn Verhandlungstage oder insgesamt mehr als 50 Verhandlungsstunden tätig wird, hat er unter den Voraussetzungen des Abs. 3 für alle jährlich darüber hinausgehenden Leistungen an die Rechtanwaltskammer Anspruch auf eine angemessene Vergütung. Auf Antrag des Rechtsanwalts ist bei Verfahren, in denen das Gericht unter Heranziehung von § 285 Abs. 2 StPO eine Verlängerung der Frist zur Ausführung des Rechtsmittels beschließt, die Tätigkeit zur Erstellung der Rechtsmittelschrift in Ansehung jeder vollen Woche, um die die Rechtsmittelfrist verlängert wurde, der Teilnahme an zehn Verhandlungsstunden gleichzuhalten; Entsprechendes gilt im Fall der Verlängerung der Frist für die Gegenausführung zum Rechtsmittel unter Heranziehung von § 285 Abs. 4 zweiter Satz StPO. Der Antrag auf Vergütung ist vom Rechtsanwalt bei sonstigem Ausschluss bis spätestens zum 31. März des auf das abgelaufene Kalenderjahr, in dem der Rechtsanwalt seine Leistungen erbracht hat, folgenden Jahres bei der Rechtsanwaltskammer einzubringen.“
* **§ 879 Abs 2 Z 2 ABGB:** „Insbesondere sind folgende Verträge nichtig: […] 2. wenn ein Rechtsfreund eine ihm anvertraute Streitsache ganz oder teilweise an sich löst oder sich einen bestimmten Teil des Betrages versprechen läßt, der der Partei zuerkannt wird;“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "RAO §16" --gericht Justiz --text` (17 Treffer, die ersten zehn gelesen).
* **OGH RS0038729 (Stammrechtssatz):** „Die Vereinbarung, daß ein Rechtsanwalt für die Vertretung in einer Rückstellungssache 1/10 des ersiegten Kapitals bekommen solle, verstößt gegen das Verbot der quota litis und zieht absolute Nichtigkeit dieser Vereinbarung nach sich.“ Und: „Mangels einer erlaubten Vereinbarung können daher auch in einer Rückstellungssache nur tarifmäßige Vertretungskosten begehrt werden.“ Der Satz betrifft die Rückstellungssache; die Übertragung auf andere Streitsachen ist **Anwendung** (der Wortlaut des § 879 Abs 2 Z 2 ABGB ist allgemein).
* **OGH RS0024529:** „Das ‚Ansichlösen‘ der Streitsache ist jede auch nur teilweise Übertragung des Eigentums oder Zession sowie jede anderweitige Verfügung, durch die der Rechtsanwalt Teilhaber der Streitsache wird.“
* **OGH RS0038371:** „Auch ein zivilrechtlich zulässiges Erfolgshonorar darf zu dem für den Fall des Mißerfolges vereinbarten Entgelt nicht in krassem Mißverhältnis stehen; das Erfolgshonorar darf nicht etwa so gestaffelt sein, daß es einer Streitanteilsvereinbarung gleichkommt.“
* **OGH RS0119465:** „Der unabhängig von einer Honorarforderung erfolgende Verkauf der in Streit verfangenen Sache an den Rechtsanwalt ist von § 16 Abs 1 RAO und § 879 Abs 2 Z 2 ABGB nicht umfasst.“
* **OGH RS0038770:** „Die standeswidrige Vereinbarung eines zu hohen Honorars durch einen Rechtsanwalt muss nicht sittenwidrig sein. Ihre Sittenwidrigkeit ist nach § 879 Abs 2 Z 4 ABGB zu beurteilen.“

## Befunde

* Der **Anteil am Zuerkannten** (Quota litis) und das **Ansichlösen** der Streitsache sind verboten, ein **reines Erfolgshonorar** nicht ohne Weiteres: es ist verboten, wenn es einer Streitanteilsvereinbarung gleichkommt (RS0038371, Parameter `gleichtStreitanteil`); nach demselben Rechtssatz darf es außerdem zum Entgelt für den Misserfolg nicht in krassem Missverhältnis stehen. Diese zweite Schranke ist nicht modelliert; `erfolgshonorar false` heißt deshalb nur „frei vereinbar nach § 16 Abs 1“, nicht „unbedenklich“. Das Modell kennt dafür drei Ausgänge statt „erlaubt“ und „verboten“ (`Beurteilung`); „frei vereinbar“ sagt nicht, dass das Honorar auch sittengemäß ist (RS0038770: § 879 Abs 2 Z 4 ABGB bleibt offen).
* Bei einer Quota-litis-Vereinbarung bleibt nach RS0038729 nur der Tarif (`anspruch_quota_litis_tarif`); für das Ansichlösen sagt das Modell dazu nichts (`none`).
* Die **Zehn-Stunden-Regel** des Abs 4 macht aus einer Fristverlängerung von drei vollen Wochen allein 30 Verhandlungsstunden (`wochen_stunden`): sie bringt schon einen Teil der 50 Stunden, ohne dass ein Verhandlungstag stattgefunden hat.
* Sätze, die nur Definitionen entfalten (ausgewiesen): `frei_nur_ohne_verbot`, `ohne_bestellung_keine_obergrenze`, `bestellter_hoechstens_ersatz`, `antrag_am_31_maerz_rechtzeitig`.

## Annahmen und Lesarten

* Beträge in Cent. „Tarif“ ist ein Parameter (der Anspruch nach dem Rechtsanwaltstarifgesetz oder den Autonomen Honorar-Kriterien ist nicht modelliert).
* **Frist nach Abs 4 Satz 3:** „bis spätestens zum 31. März“ ist der 31. März des auf das Leistungsjahr folgenden Jahres, einschließlich dieses Tages. Das Gesetz nennt keine Verlängerung bei Samstag, Sonntag oder Feiertag; ob § 125 oder § 126 ZPO sinngemäß gilt, ist offen (**Issue-Kandidat**). Das Modell verschiebt nicht.
* **Verhandlungsstunden:** Abs 4 sagt „mehr als zehn Verhandlungstage oder insgesamt mehr als 50 Verhandlungsstunden“; das Modell zählt ganze Verhandlungstage und volle Stunden und lässt Teilstunden und die Zählung innerhalb eines Jahres ab dem ersten Verhandlungstag als Eingabe. Zur Gleichhaltung der Rechtsmittelfrist rechnet es volle Wochen mal zehn Stunden, wie im Wortlaut; dass die Gleichhaltung „auf Antrag des Rechtsanwalts“ erfolgt (Abs 4 Satz 2), ist nicht modelliert (die Wochen sind Eingabe).
* **Bestellter Rechtsanwalt:** Die Obergrenze nach Abs 2 Satz 2 steht unter dem Vorbehalt „weitergehender verfahrensrechtlicher Vorschriften“; `none` heißt deshalb nicht „unbegrenzt“, sondern von dieser Bestimmung nicht begrenzt.

## Nicht modelliert

* Die Voraussetzungen des Abs 3 und die Höhe der angemessenen Vergütung (Entscheidung des Ausschusses), der Vorschuss nach Abs 4, die Rückerstattung, Abs 5 (Amtsverteidiger), die Honorarbemessung nach Tarif und die Kostenvorschüsse im Verhältnis zur Partei (im RAO nicht gefunden; die Berufsrichtlinien sind nicht modelliert).
* Die Disziplinarfolgen eines zu hohen Honorars (Disziplinarstatut, nicht im Auftrag).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.RAO.Honorar

open AustrianLawLean.Grundlagen

/-- Eine Honorarvereinbarung zwischen Rechtsanwalt und Partei, soweit § 16 Abs 1 RAO und § 879 Abs 2 Z 2 ABGB sie unterscheiden. -/
inductive Vereinbarung where
  /-- Honorar nach Zeit, Pauschale oder festem Betrag: „frei vereinbaren“. -/
  | zeitOderPauschale
  /-- Erfolgshonorar; `gleichtStreitanteil` sagt, ob es so gestaffelt ist, dass es einer Streitanteilsvereinbarung gleichkommt (OGH RS0038371; das krasse Missverhältnis zum Entgelt bei Misserfolg ist nicht modelliert). -/
  | erfolgshonorar (gleichtStreitanteil : Bool)
  /-- Der Rechtsanwalt lässt sich einen bestimmten Teil des der Partei zuerkannten Betrags versprechen (Quota litis). -/
  | anteilAmZuerkannten
  /-- Der Rechtsanwalt löst die anvertraute Streitsache ganz oder teilweise an sich (OGH RS0024529). -/
  | streitsacheAnSichLoesen
  deriving DecidableEq, Repr

/-- Beurteilung der Vereinbarung nach § 16 Abs 1 RAO und § 879 Abs 2 Z 2 ABGB. -/
inductive Beurteilung where
  /-- Nach § 16 Abs 1 Satz 1 frei vereinbar; Sittenwidrigkeit nach § 879 Abs 2 Z 4 ABGB bleibt offen (OGH RS0038770). -/
  | freiVereinbar
  /-- Anteil am Zuerkannten: Verbot der Quota litis, nichtig (§ 879 Abs 2 Z 2 ABGB; RS0038729). -/
  | quotaLitisVerboten
  /-- Ansichlösen der Streitsache: nach § 16 Abs 1 Satz 2 nicht berechtigt, nichtig nach § 879 Abs 2 Z 2 ABGB. -/
  | ansichloesenVerboten
  deriving DecidableEq, Repr

/-- § 16 Abs 1 RAO, § 879 Abs 2 Z 2 ABGB: Beurteilung einer Honorarvereinbarung. Ein Erfolgshonorar, das einem Streitanteil gleichkommt, wird wie die Quota litis behandelt (RS0038371). -/
def beurteile : Vereinbarung → Beurteilung
  | .zeitOderPauschale => .freiVereinbar
  | .erfolgshonorar false => .freiVereinbar
  | .erfolgshonorar true => .quotaLitisVerboten
  | .anteilAmZuerkannten => .quotaLitisVerboten
  | .streitsacheAnSichLoesen => .ansichloesenVerboten

/-- (ausgewiesen: entfaltet `beurteile`) Frei vereinbar ist genau, was weder Anteil am Zuerkannten noch Ansichlösen noch ein einem Streitanteil gleichkommendes Erfolgshonorar ist. -/
theorem frei_nur_ohne_verbot (v : Vereinbarung) :
    beurteile v = .freiVereinbar ↔ (v = .zeitOderPauschale ∨ v = .erfolgshonorar false) := by
  cases v with
  | erfolgshonorar g => cases g <;> simp [beurteile]
  | _ => simp [beurteile]

/-- Anspruch des Rechtsanwalts in Cent bei einer Vereinbarung (Anwendung von OGH RS0038729): frei vereinbar: das Vereinbarte; Quota litis: nur der Tarif; Ansichlösen: das Modell sagt dazu nichts (`none`). -/
def anspruchCent (v : Vereinbarung) (vereinbartCent tarifCent : Nat) : Option Nat :=
  match beurteile v with
  | .freiVereinbar => some vereinbartCent
  | .quotaLitisVerboten => some tarifCent
  | .ansichloesenVerboten => none

/-- Befund (Anwendung von RS0038729): Bei einer Quota-litis-Vereinbarung gebührt nur der Tarif, auch wenn mehr vereinbart war. -/
theorem anspruch_quota_litis_tarif (vereinbart tarif : Nat) :
    anspruchCent .anteilAmZuerkannten vereinbart tarif = some tarif := by
  simp [anspruchCent, beurteile]

/-- § 16 Abs 2 Satz 2 RAO: Obergrenze des Entlohnungsanspruchs des nach §§ 45 oder 45a bestellten Rechtsanwalts gegen die Partei in Cent: so weit, als ihr der unterlegene Gegner Kosten ersetzt.
    `none`: von dieser Bestimmung nicht begrenzt (der Rechtsanwalt ist nicht bestellt; weitergehende verfahrensrechtliche Vorschriften bleiben vorbehalten). -/
def obergrenzeGegenPartei (bestellt : Bool) (kostenersatzCent : Nat) : Option Nat :=
  if bestellt then some kostenersatzCent else none

/-- (ausgewiesen: entfaltet `obergrenzeGegenPartei`) Ohne Bestellung begrenzt Abs 2 den Anspruch nicht. -/
theorem ohne_bestellung_keine_obergrenze (ersatz : Nat) : obergrenzeGegenPartei false ersatz = none := by
  simp [obergrenzeGegenPartei]

/-- (ausgewiesen: entfaltet `obergrenzeGegenPartei`) Der bestellte Rechtsanwalt darf von der Partei höchstens den ersetzten Betrag fordern. -/
theorem bestellter_hoechstens_ersatz (ersatz : Nat) : obergrenzeGegenPartei true ersatz = some ersatz := by
  simp [obergrenzeGegenPartei]

/-- § 16 Abs 4 Satz 2 RAO: Verhandlungsstunden, die einer Fristverlängerung gleichgehalten werden: zehn Stunden je voller Woche der Verlängerung der Rechtsmittelfrist und der Frist für die Gegenausführung (nach dem Gesetz „auf Antrag des Rechtsanwalts“; der Antrag ist nicht modelliert, die Wochen sind Eingabe). -/
def gleichgehalteneStunden (wochenRechtsmittel wochenGegenausfuehrung : Nat) : Nat :=
  10 * (wochenRechtsmittel + wochenGegenausfuehrung)

/-- § 16 Abs 4 Satz 1 und 2 RAO: Der bestellte Rechtsanwalt hat Anspruch auf Vergütung, wenn er innerhalb eines Jahres mehr als zehn Verhandlungstage oder insgesamt mehr als 50 Verhandlungsstunden (einschließlich der gleichgehaltenen) tätig wird.
    Die Voraussetzungen des Abs 3 werden vorausgesetzt. -/
def verguetungsanspruch (verhandlungstage verhandlungsstunden wochenRechtsmittel wochenGegenausfuehrung : Nat) : Bool :=
  10 < verhandlungstage || 50 < verhandlungsstunden + gleichgehalteneStunden wochenRechtsmittel wochenGegenausfuehrung

/-- Befund: Drei volle Wochen Verlängerung der Rechtsmittelfrist entsprechen 30 Verhandlungsstunden. -/
theorem wochen_stunden : gleichgehalteneStunden 3 0 = 30 := by decide

/-- Befund: Mehr Verhandlungstage, -stunden oder Wochen führen nie dazu, dass der Anspruch wegfällt. -/
theorem verguetung_monoton (t1 t2 s1 s2 w1 w2 g1 g2 : Nat) (ht : t1 ≤ t2) (hs : s1 ≤ s2) (hw : w1 ≤ w2) (hg : g1 ≤ g2)
    (h : verguetungsanspruch t1 s1 w1 g1 = true) : verguetungsanspruch t2 s2 w2 g2 = true := by
  unfold verguetungsanspruch gleichgehalteneStunden at *
  simp only [Bool.or_eq_true, decide_eq_true_eq] at *
  omega

/-- § 16 Abs 4 Satz 3 RAO: Letzter Tag für den Antrag auf Vergütung für Leistungen im Kalenderjahr `leistungsjahr`: der 31. März des folgenden Jahres (ohne Verschiebung, siehe Annahmen). -/
def antragsfristEnde (leistungsjahr : Nat) : Datum := ⟨leistungsjahr + 1, 3, 31⟩

/-- § 16 Abs 4 Satz 3 RAO: Der Antrag ist rechtzeitig, wenn er spätestens am letzten Tag eingebracht wird („bei sonstigem Ausschluss“). -/
def antragRechtzeitig (leistungsjahr : Nat) (eingebracht : Datum) : Bool :=
  eingebracht.le (antragsfristEnde leistungsjahr)

/-- (ausgewiesen: entfaltet `antragRechtzeitig`) Am 31. März selbst ist der Antrag rechtzeitig, am 1. April nicht. -/
theorem antrag_am_31_maerz_rechtzeitig :
    antragRechtzeitig 2026 ⟨2027, 3, 31⟩ = true ∧ antragRechtzeitig 2026 ⟨2027, 4, 1⟩ = false := by decide

example :
    beurteile .zeitOderPauschale = .freiVereinbar ∧ beurteile (.erfolgshonorar false) = .freiVereinbar ∧
    beurteile (.erfolgshonorar true) = .quotaLitisVerboten ∧ beurteile .anteilAmZuerkannten = .quotaLitisVerboten ∧
    beurteile .streitsacheAnSichLoesen = .ansichloesenVerboten := by
  decide

/-- Honorar von 10 % des Erstrittenen bei einem Tarif von 3 000 Euro: nur der Tarif gebührt; bei freier Vereinbarung das Vereinbarte; beim Ansichlösen gibt das Modell keinen Anspruch an. -/
example :
    anspruchCent .anteilAmZuerkannten 1000000 300000 = some 300000 ∧
    anspruchCent .zeitOderPauschale 400000 300000 = some 400000 ∧
    anspruchCent .streitsacheAnSichLoesen 400000 300000 = none := by
  decide

/-- Zehn Verhandlungstage genügen noch nicht, elf schon; 50 Stunden noch nicht, 51 schon; vier Wochen Fristverlängerung (40 Stunden) plus elf Stunden sind 51. -/
example :
    verguetungsanspruch 10 50 0 0 = false ∧ verguetungsanspruch 11 0 0 0 = true ∧ verguetungsanspruch 0 51 0 0 = true ∧
    verguetungsanspruch 0 11 4 0 = true ∧ verguetungsanspruch 0 10 4 0 = false := by
  decide

example : obergrenzeGegenPartei true 80000 = some 80000 ∧ obergrenzeGegenPartei false 80000 = none := by decide

end AustrianLawLean.RAO.Honorar

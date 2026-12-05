import AustrianLawLean.GmbHG.Gesellschafter

/-!
# FlexCo: Anteile, Unternehmenswert-Anteile, Form, Textform (FlexKapGG §§ 1 bis 12)

Fassung: RIS, geltende Fassung am 4. Dezember 2026, CC BY 4.0. FlexKapGG § 1 (`NOR40258596`), § 3
(`NOR40258598`), § 4 (`NOR40258599`), § 5 (`NOR40258600`), § 7 (`NOR40258602`), § 9
(`NOR40258604`), § 10 (`NOR40258605`), § 11 (`NOR40258606`), § 12 (`NOR40258607`).

Zitate:
* **§ 1 Abs 2 FlexKapGG:** „Soweit in diesem Bundesgesetz keine abweichenden Regelungen getroffen
  werden, sind auf die FlexKapG die für Gesellschaften mit beschränkter Haftung geltenden
  Bestimmungen anzuwenden.“
* **§ 3 FlexKapGG:** „Die Stammeinlagen der einzelnen Gesellschafterinnen müssen abweichend von § 6
  Abs. 1, § 54 Abs. 3 und § 58 GmbHG mindestens 1 Euro betragen und dürfen nicht unter diesen Betrag
  herabgesetzt werden.“
* **§ 4 FlexKapGG:** „Eine FlexKapG kann gemäß § 9a GmbHG vereinfacht gegründet werden.“
* **§ 5 FlexKapGG:** „Auf jede bar zu leistende Stammeinlage muss abweichend von § 10 Abs. 1 erster
  Satz GmbHG mindestens ein Viertel, jedenfalls aber ein Betrag von 1 Euro eingezahlt sein; soweit auf
  eine Stammeinlage weniger als 1 Euro bar zu leisten ist, muss die Bareinlage voll eingezahlt sein.“
* **§ 7 FlexKapGG:** „(1) Im Gesellschaftsvertrag kann abweichend von § 34 Abs. 1 GmbHG vorgesehen
  werden, dass für eine Abstimmung im schriftlichen Weg das Einverständnis aller Gesellschafterinnen
  nicht erforderlich ist. In diesem Fall muss für eine gültige schriftliche Beschlussfassung allen
  stimmberechtigten Gesellschafterinnen eine Teilnahme an der Abstimmung ermöglicht werden. (2) Der
  Gesellschaftsvertrag kann auch vorsehen, dass für die Stimmabgabe die Einhaltung der Textform (§ 13
  Abs. 2 AktG) ausreicht.“
* **§ 9 Abs 1 FlexKapGG:** „Der Gesellschaftsvertrag kann die Ausgabe von Unternehmenswert-Anteilen
  vorsehen; diese dürfen nur in einem Ausmaß ausgegeben werden, das 25% des Stammkapitals nicht
  erreicht.“
* **§ 9 Abs 2 FlexKapGG:** „Die Stammeinlagen der einzelnen Unternehmenswert-Beteiligten und der
  geringste Nennbetrag bei Stückanteilen müssen abweichend von § 3 und § 13 mindestens 1 Cent
  betragen. Bei der Übernahme eines Unternehmenswert-Anteils ist die Stammeinlage sofort in voller
  Höhe zu leisten.“
* **§ 9 Abs 3 Satz 1 FlexKapGG:** „Unternehmenswert-Beteiligte haben Anspruch auf ihren Anteil am
  Bilanzgewinn und am Liquidationserlös nach dem Verhältnis ihrer eingezahlten Stammeinlagen.“
* **§ 9 Abs 4 Satz 2 FlexKapGG:** „Ihnen steht abgesehen von den Fällen des Abs. 5 kein Stimmrecht und
  kein Recht auf Anfechtung oder Nichtigerklärung von Gesellschafterinnenbeschlüssen zu.“
* **§ 9 Abs 5 Satz 1 FlexKapGG:** „Gesellschafterinnenbeschlüsse, die eine Änderung der Rechte der
  Unternehmenswert-Beteiligten nach Abs. 3 oder eine Umwandlung von Unternehmenswert-Anteilen in
  Geschäftsanteile nach Abs. 9 bewirken, können nur mit Zustimmung aller davon betroffenen
  Unternehmenswert-Beteiligten gefasst werden;“
* **§ 9 Abs 6 Satz 1 FlexKapGG:** „Für die Übernahme oder die Übertragung von Unternehmenswert-Anteilen
  reicht die Einhaltung der Schriftform.“
* **§ 10 Abs 1 FlexKapGG:** „Im Gesellschaftsvertrag ist vorzusehen, dass die
  Unternehmenswert-Beteiligten ein Mitverkaufsrecht haben, wenn die Gründungsgesellschafterinnen ihre
  Geschäftsanteile mehrheitlich veräußern (Abs. 2).“
* **§ 10 Abs 2 Satz 2 und 3 FlexKapGG:** „Beabsichtigen eine oder mehrere Gründungsgesellschafterinnen,
  diese Geschäftsanteile mehrheitlich an eine oder mehrere Dritte zu verkaufen, so haben sie dafür zu
  sorgen und im Sinn des § 880a zweiter Fall ABGB zu garantieren, dass die Erwerberinnen auch den
  Unternehmenswert-Beteiligten den Erwerb ihrer Anteile entsprechend der Höhe ihrer jeweils
  eingezahlten Stammeinlagen zum gleichen Preis und zu gleichen Konditionen anbieten. Ist der nunmehr
  vereinbarte Kaufpreis niedriger als der oder die Preise, die bei einem oder mehreren vorangegangenen
  Verkäufen durch Gründungsgesellschafterinnen an Dritte erzielt wurden, muss ein Preis angeboten
  werden, der dem nach den Verkaufsvolumina gewichteten Durchschnitt aus den höheren Preisen bei
  vorangegangenen Verkäufen und dem Preis beim nunmehrigen Verkauf entspricht.“
* **§ 11 Abs 1 FlexKapGG:** „Vor der erstmaligen Übernahme oder dem erstmaligen Erwerb eines
  Unternehmenswert-Anteils in einer bestimmten Gesellschaft durch eine Mitarbeiterin ist diese von der
  Gesellschaft über die Natur des Unternehmenswert-Anteils und die wesentlichen Punkte des
  Gesellschaftsvertrags in rechtlicher und wirtschaftlicher Hinsicht zu belehren. Dazu ist der
  Mitarbeiterin eine nachvollziehbar gestaltete Information nachweislich zwei Wochen vor Zeichnung
  oder Übernahme des Unternehmenswert-Anteils auszuhändigen.“
* **§ 11 Abs 2 FlexKapGG:** „Im Gesellschaftsvertrag ist auch festzulegen, an wen und zu welchen
  Konditionen Mitarbeiterinnen ihre Unternehmenswert-Anteile veräußern können, wenn das
  Beschäftigungsverhältnis mit der Gesellschaft beendet wird.“
* **§ 12 Abs 1 FlexKapGG:** „Ein Rechtsgeschäft betreffend die Übertragung von Geschäftsanteilen (§ 76
  Abs. 2 GmbHG) kann auch in der Form abgeschlossen werden, dass eine Notarin oder eine Rechtsanwältin
  eine Urkunde darüber errichtet. Die Notarin oder die Rechtsanwältin hat dabei die Zulässigkeit der
  Anteilsübertragung zu überprüfen und beide Parteien über die Rechtsfolgen ihrer Erklärungen und
  mögliche weitere Voraussetzungen für die Wirksamkeit der Übertragung zu belehren.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Aktuelle Beträge, im RIS geprüft:** Das Mindeststammkapital der FlexCo bleibt 10 000 Euro (§ 6
Abs 1 Satz 2 GmbHG gilt, § 3 FlexKapGG weicht nur bei der Mindest-Stammeinlage ab) und auch die
Mindesteinzahlung von insgesamt 5 000 Euro (§ 10 Abs 1 Satz 2 GmbHG; § 5 FlexKapGG weicht nur vom
ersten Satz ab). Die Mindeststammeinlage ist 1 Euro, bei Unternehmenswert-Anteilen 1 Cent.

## Rechtsprechung

Keine eigene.

## Befunde

* **Die FlexCo ist beim Gründungskapital nicht billiger (`flexco_kapital_wie_gmbh`):** Nur die
  Stückelung ist freier (1 Euro statt 70 Euro je Einlage); Stammkapital 10 000 Euro und Einzahlung von
  5 000 Euro insgesamt gelten wie bei der GmbH.
* **Anteilsabtretung: Notarin oder Anwältin (`flexco_form_weiter_als_gmbh`):** Bei der FlexCo genügt
  statt des Notariatsakts eine Urkunde einer Notarin oder Rechtsanwältin; was bei der GmbH formgerecht
  ist, ist es auch bei der FlexCo, nicht umgekehrt. Unternehmenswert-Anteile brauchen nur Schriftform.
* **Unternehmenswert-Anteile: Gewinn ja, Stimme nein (`uwa_hat_kein_stimmrecht`):** Sie bleiben
  unter 25 % des Stammkapitals, sind sofort voll einzuzahlen, vermitteln keine Stimme (außer bei
  Änderung ihrer Rechte), aber Gewinn und Liquidationserlös.
* **Schriftlich ohne alle (`schriftlich_weiter_als_gmbh`):** Wenn der Gesellschaftsvertrag es vorsieht,
  genügt bei der FlexCo für schriftliche Beschlüsse, dass alle teilnehmen können; die
  Einverständnisgrenze des § 34 Abs 1 GmbHG fällt weg, die Textform genügt für die Stimmabgabe.
* **Mitverkaufsrecht (`mitverkauf_preis_nie_unter_neupreis`):** Der anzubietende Preis ist nie
  niedriger als der neue Kaufpreis (im Modell vorausgesetzt: Beim neuen Verkauf werden überhaupt
  Anteile verkauft, Volumen größer null); waren frühere Preise höher, ist es der volumengewichtete
  Durchschnitt.

**Annahmen:** Das Stammkapital im Sinn der 25-%-Grenze umfasst auch die Stammeinlagen der
Unternehmenswert-Anteile; „erreicht“ heißt: 25 % selbst sind schon zu viel. Eine Mitarbeiterin ist
im Modell eine Person mit Beschäftigungsverhältnis, Details sind Parameter. Preise und Volumina in
ganzen Cent bzw. Anteilen.

## Nicht modelliert

* Stückanteile (§ 13), Teilung (§ 14), eigene Anteile (§§ 15 bis 18), bedingte Kapitalerhöhung und
  Anteilsoptionen (§§ 19, 20), genehmigtes Kapital (§ 21), Finanzierungsformen (§ 22), Einziehung
  (§§ 23, 24), Umwandlung (§§ 25, 26).
* Anteilsbuch, Namens- und Anteilsliste (§ 9 Abs 7, 8), Umwandlung in Geschäftsanteile (§ 9 Abs 9),
  Informationsrechte (§ 9 Abs 4), Haftungsausschluss (§ 9 Abs 2 Satz 3), Gleichbehandlungsklausel
  (§ 9 Abs 5 Satz 3).
* Firma (§ 2), Aufsichtsrat (§ 6), Steuerrecht der Mitarbeiterbeteiligung, Evaluierung 2027 (§ 28
  Abs 2).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.FlexKapGG.Anteile

open GmbHG GmbHG.Gruendung GmbHG.Gesellschafter

/-- § 3: Mindeststammeinlage der FlexKapG, 1 Euro in Cent. -/
def mindestStammeinlageFlex : Nat := 100

/-- § 9 Abs 2: Mindeststammeinlage eines Unternehmenswert-Beteiligten, 1 Cent. -/
def mindestStammeinlageUwa : Nat := 1

/-- §§ 3 und 5 mit § 1 Abs 2: Die Prüfung eines Gesellschaftsvertrags bei der FlexKapG ist die der
    GmbH, nur mit 1 Euro als Mindestbetrag. -/
def maengelFlex (v : Vertrag) : List Mangel := maengel mindestStammeinlageFlex v

/-- § 5 mit § 10 Abs 1 GmbHG: Einzahlung bei der FlexKapG. -/
def einzahlungOkFlex (ausnahme : Bool) (es : List Einlage) : Bool :=
  einzahlungOk mindestStammeinlageFlex ausnahme es

/-- Ein Unternehmenswert-Anteil (§ 9). Beträge in Cent. -/
structure Uwa where
  /-- Stammeinlage. -/
  einlage : Nat
  /-- Eingezahlt. -/
  eingezahlt : Nat
  deriving DecidableEq, Repr

/-- § 9 Abs 2: mindestens 1 Cent, sofort voll eingezahlt. -/
def Uwa.ok (u : Uwa) : Bool :=
  decide (mindestStammeinlageUwa ≤ u.einlage) && decide (u.einlage ≤ u.eingezahlt)

/-- § 9 Abs 1: Unternehmenswert-Anteile insgesamt unter 25 % des Stammkapitals (hier: Summe der
    Unternehmenswert-Anteile `uwa`, gemessen am gesamten Stammkapital `kapital`). -/
def uwaVolumenOk (uwa kapital : Nat) : Bool := decide (4 * uwa < kapital)

/-- Art eines Anteils. -/
inductive Anteilsart where
  | geschaeftsanteil
  | unternehmenswertAnteil
  deriving DecidableEq, Repr

/-- § 9 Abs 4 Satz 2: Unternehmenswert-Beteiligte haben kein Stimmrecht (außer § 9 Abs 5). -/
def hatStimmrecht : Anteilsart → Bool
  | .geschaeftsanteil => true
  | .unternehmenswertAnteil => false

/-- § 9 Abs 5 Satz 1: Beschlüsse über die Änderung ihrer Rechte (Abs 3) oder die Umwandlung in
    Geschäftsanteile (Abs 9) brauchen die Zustimmung aller betroffenen Unternehmenswert-Beteiligten.
    Nicht modelliert: Satz 3 (keine Zustimmung nötig, wenn der Gesellschaftsvertrag die
    Gleichbehandlung mit den Gründungsgesellschafterinnen vorsieht und bei Einräumung ausdrücklich
    vorbehalten wurde, dass später ausgegebene Anteile besser gestellt sein dürfen), und weitere Fälle
    nach dem Gesellschaftsvertrag. Der Parameter ist darum nur im Regelfall ohne Gleichbehandlungsklausel
    die Antwort. -/
def zustimmungUwaNoetig (aenderungRechteOderUmwandlung : Bool) : Bool := aenderungRechteOderUmwandlung

/-- § 12 Abs 1 und § 9 Abs 6: Formgerecht ist bei Geschäftsanteilen der Notariatsakt oder die Urkunde
    einer Notarin oder Rechtsanwältin; bei Unternehmenswert-Anteilen genügt die Schriftform (und jede
    strengere Form). -/
def formgerechtFlex (a : Anteilsart) (f : Form) : Bool :=
  match a with
  | .geschaeftsanteil => decide (f = .notariatsakt) || decide (f = .anwaltsurkunde)
  | .unternehmenswertAnteil =>
      decide (f = .notariatsakt) || decide (f = .anwaltsurkunde) || decide (f = .schriftlich)

/-- § 7: Schriftliche Abstimmung ist zulässig, wenn alle einverstanden sind (§ 34 Abs 1 GmbHG), oder
    wenn der Gesellschaftsvertrag das Einverständnis aller entbehrlich macht und allen
    Stimmberechtigten die Teilnahme ermöglicht wurde. -/
def schriftlichZulaessigFlex (vertragLockert alleEinverstanden teilnahmeAllenMoeglich : Bool) : Bool :=
  alleEinverstanden || (vertragLockert && teilnahmeAllenMoeglich)

/-- § 7 Abs 2: Die Textform (E-Mail) genügt für die Stimmabgabe nur, wenn der Gesellschaftsvertrag
    es vorsieht. `unterschrieben`: die Stimme wurde unterschrieben abgegeben. -/
def stimmabgabeFormOk (vertragTextform unterschrieben : Bool) : Bool := unterschrieben || vertragTextform

/-- § 11: Die Mitarbeiterin ist zu belehren, die Information mindestens 14 Tage vor Zeichnung
    nachweislich auszuhändigen, und der Gesellschaftsvertrag regelt die Veräußerung bei Ende des
    Beschäftigungsverhältnisses. -/
def mitarbeiterBeteiligungOk (tageVorZeichnung : Nat) (nachweislich austrittsRegel : Bool) : Bool :=
  decide (14 ≤ tageVorZeichnung) && nachweislich && austrittsRegel

/-- Ein Verkauf der Gründungsgesellschafterinnen: Volumen und Preis. -/
structure Verkauf where
  volumen : Nat
  preis : Nat
  deriving DecidableEq, Repr

/-- § 10 Abs 1: Das Mitverkaufsrecht entsteht, wenn die Gründungsgesellschafterinnen ihre Anteile
    mehrheitlich veräußern (mehr als die Hälfte der Anteile der Gründerinnen). -/
def mitverkaufsrecht (verkauftVonGruenderinnen anteileDerGruenderinnen : Nat) : Bool :=
  decide (anteileDerGruenderinnen < 2 * verkauftVonGruenderinnen)

/-- Summe der Volumina. -/
def summeV : List Verkauf → Nat
  | [] => 0
  | v :: vs => v.volumen + summeV vs

/-- Summe der Volumen mal Preis. -/
def summeVP : List Verkauf → Nat
  | [] => 0
  | v :: vs => v.volumen * v.preis + summeVP vs

/-- § 10 Abs 2 Satz 2 und 3: Der den Unternehmenswert-Beteiligten anzubietende Preis: der neue Preis,
    wenn kein früherer höher war, sonst der nach Volumina gewichtete Durchschnitt der höheren früheren
    Preise und des neuen Preises (abgerundet auf Cent). -/
def angebotspreis (neu : Verkauf) (frueher : List Verkauf) : Nat :=
  let hoehere := frueher.filter fun v => decide (neu.preis < v.preis)
  if hoehere.isEmpty then neu.preis
  else summeVP (neu :: hoehere) / summeV (neu :: hoehere)

/-! ## Sätze und Beispiele -/

/-- Befund: Die FlexCo gründet man mit denselben 10 000 Euro und 5 000 Euro Einzahlung wie die GmbH;
    nur die einzelne Stammeinlage darf 1 Euro statt 70 Euro betragen. Ein Viertel von 10 000 Euro
    (2 500 Euro) reicht nicht, es müssen insgesamt 5 000 Euro sein; eine Einlage von 1 Euro ist bei der
    FlexCo erlaubt, bei der GmbH nicht. -/
theorem flexco_kapital_wie_gmbh :
    einzahlungOkFlex false [bareinlage 990000 247500, bareinlage 10000 2500] = false ∧
    einzahlungOkFlex false [bareinlage 990000 495000, bareinlage 10000 5000] = true ∧
    einzahlungOkFlex false [bareinlage 800000 200000, bareinlage 100 100] = false ∧
    stammeinlagenOk mindestStammeinlageFlex [bareinlage 990000 0, bareinlage 100 0] = true ∧
    stammeinlagenOk mindestStammeinlage [bareinlage 990000 0, bareinlage 100 0] = false := by
  decide

/-- Befund: Auch bei der FlexCo gilt: richtig eingezahlt heißt mindestens 5 000 Euro insgesamt und ein
    Viertel der Bareinlagen. -/
theorem flexco_mindesteinzahlung (es : List Einlage) (h : einzahlungOkFlex false es = true) :
    mindestEinzahlungGesamt ≤ summe Einlage.eingezahlt es ∧
    summe Einlage.bar es ≤ 4 * summe Einlage.eingezahlt es :=
  viertel_und_fuenftausend _ es h

/-- Befund (§ 12): Was bei der GmbH formgerecht ist, ist es auch bei der FlexCo; die Urkunde einer
    Anwältin gibt es nur bei der FlexCo; Unternehmenswert-Anteile brauchen nur Schriftform. -/
theorem flexco_form_weiter_als_gmbh :
    (∀ g f, formgerecht g f = true → formgerechtFlex .geschaeftsanteil f = true ∨
      g = .verpfaendung) ∧
    formgerecht .abtretung .anwaltsurkunde = false ∧
    formgerechtFlex .geschaeftsanteil .anwaltsurkunde = true ∧
    formgerechtFlex .geschaeftsanteil .schriftlich = false ∧
    formgerechtFlex .unternehmenswertAnteil .schriftlich = true ∧
    formgerechtFlex .unternehmenswertAnteil .muendlich = false := by
  refine ⟨?_, by decide, by decide, by decide, by decide, by decide⟩
  intro g f h
  cases g <;> cases f <;> simp_all [formgerecht, brauchtNotariatsakt, formgerechtFlex]

/-- Befund (§ 9 Abs 4): Unternehmenswert-Anteile vermitteln kein Stimmrecht, Geschäftsanteile schon;
    Änderungen der Gewinnrechte brauchen die Zustimmung der Betroffenen. -/
theorem uwa_hat_kein_stimmrecht :
    hatStimmrecht .unternehmenswertAnteil = false ∧ hatStimmrecht .geschaeftsanteil = true ∧
    zustimmungUwaNoetig true = true ∧ zustimmungUwaNoetig false = false := by decide

/-- Befund (§ 9 Abs 1 und 2): 24 % Unternehmenswert-Anteile gehen, 25 % nicht; 1 Cent geht, voll
    eingezahlt muss sein. -/
theorem uwa_grenzen :
    uwaVolumenOk 2400 10000 = true ∧ uwaVolumenOk 2500 10000 = false ∧
    ({ einlage := 1, eingezahlt := 1 } : Uwa).ok = true ∧
    ({ einlage := 100, eingezahlt := 50 } : Uwa).ok = false ∧
    ({ einlage := 0, eingezahlt := 0 } : Uwa).ok = false := by decide

/-- Befund (§ 7): Mit Lockerung im Gesellschaftsvertrag genügt bei der FlexCo die Teilnahmemöglichkeit
    statt des Einverständnisses aller; was bei der GmbH schriftlich zulässig ist, ist es bei der FlexCo
    erst recht. -/
theorem schriftlich_weiter_als_gmbh (l a t : Bool) :
    schriftlichZulaessig a = true → schriftlichZulaessigFlex l a t = true := by
  cases a <;> simp [schriftlichZulaessig, schriftlichZulaessigFlex]

/-- Beispiele zu § 7 und § 11. -/
example :
    schriftlichZulaessigFlex true false true = true ∧ schriftlichZulaessigFlex false false true = false ∧
    schriftlichZulaessigFlex true false false = false ∧
    stimmabgabeFormOk true false = true ∧ stimmabgabeFormOk false false = false ∧
    mitarbeiterBeteiligungOk 14 true true = true ∧ mitarbeiterBeteiligungOk 13 true true = false ∧
    mitarbeiterBeteiligungOk 20 true false = false := by decide

/-- Hilfssatz: Ist jeder Preis mindestens `q`, so ist die Summe aus Volumen mal Preis mindestens `q`
    mal die Summe der Volumina. -/
private theorem summeVP_ge (q : Nat) :
    ∀ l : List Verkauf, (∀ v ∈ l, q ≤ v.preis) → q * summeV l ≤ summeVP l
  | [], _ => by simp [summeV, summeVP]
  | v :: vs, h => by
    have h1 := h v (by simp)
    have h2 := summeVP_ge q vs (fun w hw => h w (by simp [hw]))
    simp only [summeV, summeVP, Nat.mul_add]
    have h3 : v.volumen * q ≤ v.volumen * v.preis := Nat.mul_le_mul_left _ h1
    rw [Nat.mul_comm q v.volumen]
    omega

/-- Befund (§ 10 Abs 2): Den Unternehmenswert-Beteiligten ist nie weniger als der neue Kaufpreis
    anzubieten, sofern beim neuen Verkauf ein positives Volumen verkauft wird (`0 < neu.volumen`). -/
theorem mitverkauf_preis_nie_unter_neupreis (neu : Verkauf) (frueher : List Verkauf)
    (hv : 0 < neu.volumen) : neu.preis ≤ angebotspreis neu frueher := by
  unfold angebotspreis
  simp only
  split
  · exact Nat.le_refl _
  · rename_i hne
    have hpos : 0 < summeV (neu :: frueher.filter fun v => decide (neu.preis < v.preis)) := by
      simp only [summeV]; omega
    rw [Nat.le_div_iff_mul_le hpos]
    have := summeVP_ge neu.preis (neu :: frueher.filter fun v => decide (neu.preis < v.preis))
      (by
        intro v hv'
        simp only [List.mem_cons, List.mem_filter, decide_eq_true_eq] at hv'
        rcases hv' with rfl | ⟨_, h⟩
        · exact Nat.le_refl _
        · omega)
    exact this

/-- Beispiele zu § 10: Frühere Verkäufe 100 Anteile zu 10 Euro (1 000 Cent), neu 100 zu 6 Euro: die
    Unternehmenswert-Beteiligten erhalten das Angebot zu 8 Euro; war der frühere Preis niedriger,
    gilt der neue; das Mitverkaufsrecht entsteht erst bei mehr als der Hälfte. -/
theorem mitverkauf_beispiele :
    angebotspreis ⟨100, 600⟩ [⟨100, 1000⟩] = 800 ∧
    angebotspreis ⟨100, 600⟩ [⟨100, 500⟩] = 600 ∧
    angebotspreis ⟨100, 600⟩ [] = 600 ∧
    mitverkaufsrecht 51 100 = true ∧ mitverkaufsrecht 50 100 = false := by decide

end AustrianLawLean.FlexKapGG.Anteile

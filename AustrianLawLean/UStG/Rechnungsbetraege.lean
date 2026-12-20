import AustrianLawLean.UStG.Steuersatz
import AustrianLawLean.Grundlagen.Datum

/-!
# Steuergruppen und Fremdwährungsbelege
UStG § 11 Abs 1 Z 3 lit f und Abs 5, § 20 Abs 6.
Nettopositionen in Cent, Steuersatz je Position bereits materiell bestimmt.
Vergleich von Abrundung und kaufmännischer Rundung je Position oder Gruppe. Die Rundung (`Steuersatz.Rundung`) und
die Ebene (je Posten oder je Gruppe) sind Eingaben ohne Voreinstellung: Das UStG schreibt keine Rundung vor.
Keine Rechtsauskunft. Siehe README.

Fassung: RIS 20.12.2026, UStG 1994 § 11 (NOR40273699), § 20 (NOR40218715).

Zitate:
* **§ 11 Abs 1 Z 3 lit f Satz 2 UStG:** „Wird die Rechnung in einer anderen Währung als Euro ausgestellt, ist der Steuerbetrag nach Anwendung einer dem § 20 Abs. 6 entsprechenden Umrechnungsmethode zusätzlich in Euro anzugeben.“
* **§ 11 Abs 1 Z 3 lit f Satz 3 UStG:** „Steht der Betrag in Euro im Zeitpunkt der Rechnungsausstellung noch nicht fest, hat der Unternehmer nachvollziehbar anzugeben, welche Umrechnungsmethode gemäß § 20 Abs. 6 angewendet wird.“
* **§ 11 Abs 1 Z 3 lit f Satz 4 UStG:** „Der Vorsteuerabzug (§ 12) bemisst sich nach dem in Euro angegebenen oder jenem Betrag in Euro, der sich nach der ausgewiesenen Umrechnungsmethode ergibt;“
* **§ 11 Abs 5 UStG:** „In einer Rechnung über Lieferungen und sonstige Leistungen, die verschiedenen Steuersätzen unterliegen, sind die Entgelte und Steuerbeträge nach Steuersätzen zu trennen.“ „Wird der Steuerbetrag durch Maschinen (zB Fakturierautomaten) ermittelt und durch diese in der Rechnung angegeben, so ist der Ausweis des Steuerbetrages in einer Summe zulässig, wenn für die einzelnen Posten der Rechnung der Steuersatz angegeben ist.“
* **§ 20 Abs 6 UStG:** „Werte in einer anderen Währung als Euro sind auf Euro nach dem Kurs umzurechnen, den der Bundesminister für Finanzen als Durchschnittskurs für den Zeitraum festsetzt, in dem die Leistung ausgeführt, das Entgelt oder ein Teil des Entgeltes vor Ausführung der Leistung (§ 19 Abs. 2 Z 1 lit. a) vereinnahmt wird oder – bei der Besteuerung nach vereinnahmten Entgelten (§ 17) – das Entgelt vereinnahmt wird.“ „Der Unternehmer kann stattdessen auch den letzten, von der Europäischen Zentralbank veröffentlichten, Umrechnungskurs anwenden.“ „Weiters ist der Unternehmer berechtigt, die Umrechnung nach dem Tageskurs vorzunehmen, wenn die einzelnen Beträge durch Bankmitteilungen oder Kurszettel belegt werden.“

Weitere Bezugspunkte, jeweils nur im beschriebenen Umfang:
* UStG 1994 § 19 (NOR40273700)

## Rechtsprechung
EuGH C-484/06 Koninklijke Ahold und C-302/07 Wetherspoon entscheiden keine konkrete österreichische Rundungsmethode. Die Varianten erlauben einen Vergleich ohne Wahl eines verbindlichen Verfahrens.

## Mutationstest

`tools/mutiere.py` (20. Dezember 2026): 55 Mutanten, 50 gültig, 50 getötet, 0 überlebt, 5 ungültig. Keine Zeile offen.

## Nicht modelliert
Prüfung der Darstellung und Umrechnung. Steuerbarkeit, Satzwahl und andere Rechnungsmerkmale werden vorausgesetzt.
Die ausgewiesenen Stellen sind Bezugspunkte der jeweiligen Teilprüfung.
@nicht-modelliert 10004873/p11/abs1/z1-2, 10004873/p11/abs1/z2a, 10004873/p11/abs1/z3/satz1, 10004873/p11/abs1/z3/lita, 10004873/p11/abs1/z3/litb, 10004873/p11/abs1/z3/litc: Prüfung der Darstellung und Umrechnung. Steuerbarkeit, Satzwahl und andere Rechnungsmerkmale werden vorausgesetzt.
@nicht-modelliert 10004873/p11/abs1/z3/litd, 10004873/p11/abs1/z3/lite, 10004873/p11/abs1/z3/litf/satz1, 10004873/p11/abs1/z3/litg, 10004873/p11/abs1/z3/lith: Prüfung der Darstellung und Umrechnung. Steuerbarkeit, Satzwahl und andere Rechnungsmerkmale werden vorausgesetzt.
@nicht-modelliert 10004873/p11/abs1/z3/liti, 10004873/p11/abs1/z4, 10004873/p11/abs1a, 10004873/p11/abs2-4, 10004873/p11/abs6-15, 10004873/p20/abs1-3: Prüfung der Darstellung und Umrechnung. Steuerbarkeit, Satzwahl und andere Rechnungsmerkmale werden vorausgesetzt.
@nicht-modelliert 10004873/p20/abs7: Prüfung der Darstellung und Umrechnung. Steuerbarkeit, Satzwahl und andere Rechnungsmerkmale werden vorausgesetzt.

## Befunde

* **Bei angegebenem Euro-Betrag zählt dieser, nicht das Modell (`bemessung_angabe_unabhaengig`):** § 11 Abs 1 Z 3
  lit f Satz 4 knüpft den Vorsteuerabzug an den in Euro angegebenen Betrag. Das Modell rechnet ihn deshalb nicht
  weg und lehnt ihn nicht ab; ob er zur Umrechnung nach Kurs und gewählter Rundung passt, zeigt getrennt
  `abgleich` (`Abgleich.weichtAb`). Kurs, Rundung und Zeitraum ändern den Abzugsbetrag nicht.
* **Der Tageskurs trägt nur mit Beleg (`tageskurs_nur_belegt`):** Ohne Bankmitteilung oder Kurszettel stützt
  § 20 Abs 6 Satz 3 diese Methode nicht (`Umrechnung.tageskursNichtBelegt`). Das sagt nichts über die Höhe des
  Betrags.
* **Der Durchschnittskurs gilt nur für seinen Zeitraum (`bmf_kurs_nur_im_zeitraum`):** Liegt der Bezugstag nach
  § 20 Abs 6 Satz 1 (`bezug`) nicht im Zeitraum des Kurses, trägt dieser Kurs nicht.
* **Mehrere Sätze verlangen getrennte Beträge (`gesamt_nur_unter_bedingung`):** Ein Summenausweis ist nach § 11
  Abs 5 Satz 2 nur bei Maschinen mit Satzangabe je Posten zulässig; das Modell verlangt hier zusätzlich getrennte
  Entgelte (Satz 1). Fehlt die Trennung, ist das Ergebnis `Passung.trennungFehlt`.
* **Die Summe der abgerundeten Einzelsteuern liegt nie über der Steuer auf die Summe
  (`einzelsteuern_hoechstens_gruppe`).** Wie weit beide auseinanderliegen, hängt an der Rundung, die das Gesetz nicht
  vorschreibt: `Passung.weichtAb` heißt nur, dass der Betrag von der gewählten Annahme abweicht.
* Rundung je Posten und je Gruppe sind getrennte Modellannahmen. Bei Teilanzahlungen ist jeder zeitlich getrennte
  Teilbetrag mit eigenem Datum zu prüfen. Externe Kurse werden nicht aus dem Gesetz abgeleitet. Art 91 MwStSystRL gibt
  den Bezug zum Steueranspruch vor. Fremdwährungen mit anderer Unterteilung als hundert Untereinheiten (etwa Yen: eine
  Untereinheit je Haupteinheit) geben die Unterteilung als Eingabe an (Zahl der Untereinheiten je Haupteinheit).
-/
-- Modultabelle: Gemischte Sätze und Fremdwährungsbelege | `einzelsteuern_hoechstens_gruppe`, `gesamt_nur_unter_bedingung`, `tageskurs_nur_belegt`, `bmf_kurs_nur_im_zeitraum`, `bemessung_angabe_unabhaengig`
namespace AustrianLawLean.UStG.Rechnungsbetraege
open AustrianLawLean.Grundlagen
open AustrianLawLean.UStG.Steuersatz (Satz Rundung steuer)

/-- Eine Position der Rechnung: Steuersatz und Entgelt in Cent. -/
abbrev Posten := Satz × Nat

/-- Die Ebene der Rundung ist eine Rechenannahme: jede Position für sich oder die Summe je Steuersatz. -/
inductive Ebene where
  /-- Die Steuer wird je Posten gerundet und die gerundeten Beträge werden addiert. -/
  | jePosten
  /-- Die Steuer wird auf die Summe der Entgelte je Steuersatz gerundet. -/
  | jeGruppe
  deriving DecidableEq, Repr

/-- Entgelt und Steuer der Posten zu einem Steuersatz: die Summe der Entgelte und die Steuer nach der gewählten Ebene
    und Rundung. -/
def gruppe (ps : List Posten) (s : Satz) (ebene : Ebene) (r : Rundung) : Nat × Nat :=
  let werte := (ps.filter (fun p => decide (p.1 = s))).map Prod.snd
  (werte.sum, match ebene with
    | .jePosten => (werte.map (r.steuer s)).sum
    | .jeGruppe => r.steuer s werte.sum)

/-- Der Ausweis der Beträge in der Rechnung. -/
inductive Ausweis where
  /-- Entgelt und Steuer getrennt je Steuersatz. -/
  | getrennt (werte : Satz → Nat × Nat)
  /-- Der Steuerbetrag steht in einer Summe: Er wurde von einer Maschine ermittelt und ausgegeben, für die Posten ist der
      Steuersatz angegeben, und die Entgelte sind getrennt. -/
  | gesamt (maschine satzJePosten entgelteGetrennt : Bool) (steuerCent : Nat)

/-- Der Ausgang des Vergleichs eines Ausweises mit der Rechnung nach der gewählten Annahme. Jeder Ausgang hat genau eine
    Bedeutung. -/
inductive Passung where
  /-- Der Ausweis ist getrennt oder zulässig zusammengefasst, und die Beträge stimmen mit der gewählten Rundung. -/
  | passt
  /-- Die Beträge weichen von der Steuer nach gewählter Rundung und Ebene ab. Das Gesetz schreibt keine Rundung vor: Das
      sagt nichts über die Zulässigkeit. -/
  | weichtAb
  /-- Mehrere Steuersätze, aber weder getrennt ausgewiesen noch zulässig zusammengefasst (§ 11 Abs 5). -/
  | trennungFehlt
  /-- Unmögliche Eingabe: eine Rechnung ohne Posten. -/
  | keinePosten
  deriving DecidableEq, Repr

/-- § 11 Abs 5: Steuerbeträge nach Steuersätzen getrennt (Satz 1) oder bei Maschinenausweis in einer Summe (Satz 2); die
    Beträge werden mit der gewählten Rundung verglichen. Der Maschinenausweis bei mehreren Sätzen setzt hier
    zusätzlich getrennte Entgelte voraus (aus Satz 1).
    @key 10004873/p11/abs5/satz1, 10004873/p11/abs5/satz2
    -/
def passend (ps : List Posten) (a : Ausweis) (ebene : Ebene) (r : Rundung) : Passung :=
  if ps.isEmpty then .keinePosten
  else match a with
  | .getrennt f =>
      if [Satz.normal, .zehn, .dreizehn, .viereinhalbNeun, .jungholzMittelberg].all
          (fun s => decide (f s = gruppe ps s ebene r)) then .passt else .weichtAb
  | .gesamt m j e t =>
      let saetze := (ps.map Prod.fst).eraseDups
      if !(decide (saetze.length = 1) || (m && j && e)) then .trennungFehlt
      else if t = (saetze.map fun s => (gruppe ps s ebene r).2).sum then .passt else .weichtAb

/-- Ein Summenausweis bei mehreren Sätzen passt nur, wenn er maschinell mit Satzangabe je Posten und mit getrennten
    Entgelten erfolgt (notwendige Bedingung aus § 11 Abs 5). -/
theorem gesamt_nur_unter_bedingung (ps : List Posten) (m j e : Bool) (t : Nat) (ebene : Ebene) (r : Rundung)
    (h : passend ps (.gesamt m j e t) ebene r = .passt) :
    (ps.map Prod.fst).eraseDups.length = 1 ∨ (m = true ∧ j = true ∧ e = true) := by
  unfold passend at h
  by_cases hp : ps.isEmpty = true
  · simp [hp] at h
  · simp only [hp] at h
    by_cases hc : (decide ((ps.map Prod.fst).eraseDups.length = 1) || (m && j && e)) = true
    · simp only [Bool.or_eq_true, decide_eq_true_eq, Bool.and_eq_true] at hc
      rcases hc with hc | ⟨⟨h1, h2⟩, h3⟩
      · exact Or.inl hc
      · exact Or.inr ⟨h1, h2, h3⟩
    · simp only [Bool.not_eq_true] at hc
      simp [hc] at h

/-- Hilfssatz: Die Summe der abgerundeten Einzelsteuern liegt nie über der Steuer auf die Summe. -/
theorem summe_einzelsteuern (s : Satz) (l : List Nat) : (l.map (steuer s)).sum ≤ steuer s l.sum := by
  induction l with
  | nil => simp [steuer]
  | cons a t ih =>
    simp only [List.map_cons, List.sum_cons]
    have h := (Steuersatz.steuer_zwei_positionen s a t.sum).1
    omega

/-- Bei Abrundung ist die Steuer je Posten höchstens die Steuer je Gruppe: Wer die Beträge je Posten rundet, weist nie
    mehr Steuer aus als bei Rundung der Summe. Wie viel weniger, hängt an den Beträgen; das Gesetz schreibt keine Ebene
    vor. -/
theorem einzelsteuern_hoechstens_gruppe (ps : List Posten) (s : Satz) :
    (gruppe ps s .jePosten .abschneiden).2 ≤ (gruppe ps s .jeGruppe .abschneiden).2 := by
  simp only [gruppe]
  exact summe_einzelsteuern s _

/-- Der Bezugstag der Umrechnung nach § 20 Abs 6 Satz 1. -/
inductive Bezugstag where
  /-- Der Tag, in dessen Zeitraum der Kurs gilt. -/
  | tag (d : Datum)
  /-- Istbesteuerung und das Entgelt ist noch nicht vereinnahmt: Der Bezug steht noch nicht fest. -/
  | nochNichtVereinnahmt
  /-- Unmögliche Eingabe: ungültiges Datum. -/
  | ungueltig
  deriving DecidableEq, Repr

/-- Der Bezugstag für die Umrechnung nach dem Zeitraum, in dem die Leistung ausgeführt wird, das Entgelt vor der
    Leistung vereinnahmt wird (§ 19 Abs 2 Z 1 lit a Satz 2) oder bei Istbesteuerung vereinnahmt wird. Sind
    Istbesteuerung und Steuerschuld des Leistungsempfängers beide gegeben, gilt § 19 Abs 2 Z 1 lit b Satz 2: Für noch nicht vereinnahmte
    Entgelte entsteht die Steuerschuld mit Ablauf des Leistungsmonats; bei Zahlung vor der Leistung bleibt die Zahlung
    maßgeblich. Eingaben: ob Istbesteuerung vorliegt und ob der Leistungsempfänger die Steuer schuldet (§ 19 Abs 1
    zweiter Satz, Abs 1a bis 1e).
    @key 10004873/p20/abs6/satz1, 10004873/p19/abs2/z1/lita/satz2, 10004873/p19/abs2/z1/litb/satz2
    -/
def bezug (leistung : Datum) (eingang : Option Datum) (istbesteuerer empfaengerSchuldet : Bool) : Bezugstag :=
  let ist := istbesteuerer && !empfaengerSchuldet
  if !leistung.gueltig then .ungueltig
  else match eingang with
    | none => if ist then .nochNichtVereinnahmt else .tag leistung
    | some p => if !p.gueltig then .ungueltig else .tag (if ist || p.lt leistung then p else leistung)

/-- Die Umrechnungsmethode nach § 20 Abs 6. -/
inductive Kurs where
  /-- Satz 1: der Durchschnittskurs des Bundesministers für Finanzen für den Zeitraum von Beginn bis Ende
      (jeweils einschließlich). -/
  | bmfDurchschnitt (von bis : Datum)
  /-- Satz 2: der letzte von der Europäischen Zentralbank veröffentlichte Umrechnungskurs. -/
  | letzterEZB
  /-- Satz 3: der Tageskurs, belegt oder nicht durch Bankmitteilungen oder Kurszettel. -/
  | tag (belegt : Bool)
  deriving DecidableEq, Repr

/-- Die Ausgänge der Umrechnung. -/
inductive Umrechnung where
  /-- Der Betrag in Euro-Cent als Bruch aus Zähler und Nenner; die Rundung ist nicht Teil der Umrechnung. -/
  | bruch (zaehler nenner : Nat)
  /-- Der Tageskurs ist nicht durch Bankmitteilung oder Kurszettel belegt; Satz 3 deckt die Methode nicht. -/
  | tageskursNichtBelegt
  /-- Der Bezugstag liegt nicht im Zeitraum des Durchschnittskurses; dieser Kurs trägt nicht. -/
  | kursZeitraumPasstNicht
  /-- Der Bezugstag steht noch nicht fest (Istbesteuerung, Entgelt noch nicht vereinnahmt). -/
  | bezugOffen
  /-- Unmögliche Eingabe: Kurs oder Unterteilung null, ungültiges Datum. -/
  | unmoeglich
  deriving DecidableEq, Repr

/-- § 20 Abs 6: Umrechnung eines Betrags in der kleinsten Untereinheit einer Fremdwährung in Euro-Cent. Der Kurs steht
    als Bruch (Zähler durch Nenner) in Haupteinheiten je Euro, die Unterteilung ist die Zahl der Untereinheiten je
    Haupteinheit (100 bei den meisten Währungen, 1 beim Yen; Eingabe ohne Voreinstellung). Der Durchschnittskurs
    verlangt, dass der Bezugstag in seinem Zeitraum liegt; der Tageskurs, dass er belegt ist.
    @key 10004873/p20/abs6/satz1, 10004873/p20/abs6/satz2, 10004873/p20/abs6/satz3
    -/
def umrechnen (k : Kurs) (tag : Bezugstag) (betrag einheitenJeHaupt kursZ kursN : Nat) : Umrechnung :=
  if einheitenJeHaupt = 0 ∨ kursZ = 0 ∨ kursN = 0 then .unmoeglich
  else
    let bruch := Umrechnung.bruch (betrag * 100 * kursN) (einheitenJeHaupt * kursZ)
    match k with
    | .tag false => .tageskursNichtBelegt
    | .tag true => bruch
    | .letzterEZB => bruch
    | .bmfDurchschnitt von bis =>
      match tag with
      | .ungueltig => .unmoeglich
      | .nochNichtVereinnahmt => .bezugOffen
      | .tag d => if von.gueltig && bis.gueltig && von.le d && d.le bis then bruch else .kursZeitraumPasstNicht

/-- Der Tageskurs trägt nur mit Beleg: ohne Bankmitteilung oder Kurszettel ist er nicht gedeckt, mit Beleg ergibt sich
    ein Betrag (bei möglichen Eingaben). -/
theorem tageskurs_nur_belegt (t : Bezugstag) (b e z n : Nat) (he : 0 < e) (hz : 0 < z) (hn : 0 < n) :
    umrechnen (.tag false) t b e z n = .tageskursNichtBelegt ∧
    umrechnen (.tag true) t b e z n = .bruch (b * 100 * n) (e * z) := by
  have h : ¬ (e = 0 ∨ z = 0 ∨ n = 0) := by omega
  simp [umrechnen, h]

/-- Der Durchschnittskurs trägt nur im Zeitraum, für den ihn der Bundesminister festsetzt: Ergibt sich ein Betrag, liegt der
    Bezugstag zwischen Beginn und Ende des Zeitraums. -/
theorem bmf_kurs_nur_im_zeitraum (von bis d : Datum) (b e z n x y : Nat)
    (h : umrechnen (.bmfDurchschnitt von bis) (.tag d) b e z n = .bruch x y) :
    von.le d = true ∧ d.le bis = true := by
  unfold umrechnen at h
  dsimp only at h
  split at h <;> try contradiction
  split at h
  · rename_i hc
    simp only [Bool.and_eq_true] at hc
    exact ⟨hc.1.2, hc.2⟩
  · contradiction

/-- Der Ausweis des Euro-Betrags in einer Rechnung in Fremdwährung (§ 11 Abs 1 Z 3 lit f Satz 2 bis 4). -/
inductive Euroausweis where
  /-- Der Betrag in Euro-Cent steht in der Rechnung. -/
  | angegeben (cent : Nat)
  /-- Der Betrag in Euro steht noch nicht fest; die Rechnung nennt die Umrechnungsmethode; das Feld sagt, ob sie
      nachvollziehbar angegeben ist (Satz 3). -/
  | methode (nachvollziehbar : Bool)
  deriving DecidableEq, Repr

/-- Die Grundlage des Vorsteuerabzugs nach Satz 4. -/
inductive Bemessung where
  /-- Der Betrag in Euro-Cent als Bruch aus Zähler und Nenner. -/
  | betrag (zaehler nenner : Nat)
  /-- Weder ein Euro-Betrag noch eine nachvollziehbare Methode: Satz 4 nennt keinen Betrag, und das Gesetz sagt nicht,
      wie der Abzug dann zu bemessen ist. -/
  | methodeFehlt
  /-- Die ausgewiesene Methode ist nicht anwendbar (die Umrechnung liefert nie einen Betrag). -/
  | nichtAnwendbar (u : Umrechnung)
  deriving DecidableEq, Repr

/-- § 11 Abs 1 Z 3 lit f Satz 4: Der Vorsteuerabzug bemisst sich nach dem in Euro angegebenen Betrag, sonst nach
    dem Betrag, der sich nach der ausgewiesenen Methode ergibt. Lesart: Satz 3 betrifft nur den Fall, dass der Betrag in
    Euro noch nicht feststeht; steht er in der Rechnung, zählt er, und die Methode bleibt unberücksichtigt. Ob er zur
    Umrechnung nach Kurs und gewählter Rundung passt, zeigt getrennt `abgleich`.
    @key 10004873/p11/abs1/z3/litf/satz2, 10004873/p11/abs1/z3/litf/satz3, 10004873/p11/abs1/z3/litf/satz4
    -/
def bemessung (a : Euroausweis) (k : Kurs) (tag : Bezugstag) (betrag einheitenJeHaupt kursZ kursN : Nat) : Bemessung :=
  match a with
  | .angegeben c => .betrag c 1
  | .methode false => .methodeFehlt
  | .methode true =>
    match umrechnen k tag betrag einheitenJeHaupt kursZ kursN with
    | .bruch z n => .betrag z n
    | u => .nichtAnwendbar u

/-- Steht der Betrag in Euro in der Rechnung, bemisst sich der Abzug nach ihm: Kurs, Zeitraum, Bezugstag, Betrag und
    Rundung ändern daran nichts (§ 11 Abs 1 Z 3 lit f Satz 4, erste Alternative). -/
theorem bemessung_angabe_unabhaengig (c : Nat) (k k' : Kurs) (t t' : Bezugstag) (b b' e e' z z' n n' : Nat) :
    bemessung (.angegeben c) k t b e z n = bemessung (.angegeben c) k' t' b' e' z' n' := by
  simp [bemessung]

/-- Der Ausgang des Vergleichs eines angegebenen Euro-Betrags mit der Umrechnung nach Kurs und gewählter Rundung. -/
inductive Abgleich where
  /-- Der angegebene Betrag ist der Betrag der Umrechnung nach der gewählten Rundung. -/
  | gleich
  /-- Der angegebene Betrag weicht von der Umrechnung nach der gewählten Rundung ab (Betrag nach dem Modell in Euro-Cent). Das Gesetz
      schreibt keine Rundung vor; Satz 4 bleibt beim angegebenen Betrag. -/
  | weichtAb (modell : Nat)
  /-- Die Umrechnung liefert keinen Betrag; ein Vergleich entfällt. -/
  | nichtBeurteilbar (u : Umrechnung)
  deriving DecidableEq, Repr

/-- Vergleich des angegebenen Euro-Betrags mit der Umrechnung nach der gewählten Rundung (Rechenannahme, keine
    Vorschrift). -/
def abgleich (r : Rundung) (angegeben : Nat) (u : Umrechnung) : Abgleich :=
  match u with
  | .bruch z n => if r.quotient z n = angegeben then .gleich else .weichtAb (r.quotient z n)
  | u => .nichtBeurteilbar u

private def muster : List Posten := [(.normal,10000),(.zehn,10000)]

/-- Eine Position über 100,03 Euro bei 20 %: kaufmännisch 20,01 Euro, abgeschnitten 20,00 Euro. Bei der Passung geht es
    nur um die Annahme, nicht um die Zulässigkeit. -/
example : passend [(.normal,10003)] (.gesamt false false false 2001) .jePosten .kaufmaennisch = .passt ∧
    passend [(.normal,10003)] (.gesamt false false false 2001) .jePosten .abschneiden = .weichtAb ∧
    passend [(.normal,10003)] (.gesamt false false false 2000) .jePosten .abschneiden = .passt ∧
    passend [(.normal,10003)] (.gesamt false false false 2000) .jePosten .kaufmaennisch = .weichtAb := by decide

/-- Drei Posten über je 4 Cent bei 20 %: je Posten gerundet 0 Cent (abgeschnitten) oder je 1 Cent (kaufmännisch,
    zusammen 3), je Gruppe 12 Cent Entgelt ergeben 2 Cent. Die Ebene allein ändert den Betrag. -/
example : passend [(.normal,4),(.normal,4),(.normal,4)] (.gesamt false false false 2) .jeGruppe .abschneiden = .passt ∧
    passend [(.normal,4),(.normal,4),(.normal,4)] (.gesamt false false false 0) .jePosten .abschneiden = .passt ∧
    passend [(.normal,4),(.normal,4),(.normal,4)] (.gesamt false false false 3) .jePosten .kaufmaennisch = .passt ∧
    passend [(.normal,4),(.normal,4),(.normal,4)] (.gesamt false false false 2) .jePosten .abschneiden = .weichtAb := by
  decide

/-- Mehrere Sätze: getrennt passt, ein Summenausweis nur mit Maschine, Satzangabe und getrennten Entgelten; ein leerer
    Posten-Satz ist eine unmögliche Eingabe. -/
example : passend muster (.gesamt true true true 3000) .jePosten .abschneiden = .passt ∧
    passend muster (.gesamt true false true 3000) .jePosten .abschneiden = .trennungFehlt ∧
    passend muster (.gesamt false true true 3000) .jePosten .abschneiden = .trennungFehlt ∧
    passend muster (.gesamt true true false 3000) .jePosten .abschneiden = .trennungFehlt ∧
    passend muster (.getrennt (fun _ => (10000,1500))) .jePosten .abschneiden = .weichtAb ∧
    passend muster (.getrennt (fun s => gruppe muster s .jePosten .abschneiden)) .jePosten .abschneiden = .passt ∧
    passend [] (.gesamt true true true 0) .jePosten .abschneiden = .keinePosten ∧
    -- Jeder Satz wird einzeln geprüft: Ein falscher Betrag allein beim ersten oder beim letzten Satz genügt.
    passend [(.normal,10000)] (.getrennt (fun s => if s = .normal then (10000,1999) else (0,0))) .jePosten .abschneiden = .weichtAb ∧
    passend [(.normal,10000)] (.getrennt (fun s => if s = .normal then (10000,2000) else (0,0))) .jePosten .abschneiden = .passt ∧
    passend [(.jungholzMittelberg,10000)] (.getrennt (fun s => if s = .jungholzMittelberg then (10000,1999) else (0,0))) .jePosten .abschneiden = .weichtAb ∧
    passend [(.jungholzMittelberg,10000)] (.getrennt (fun s => if s = .jungholzMittelberg then (10000,1900) else (0,0))) .jePosten .abschneiden = .passt := by decide

/-- Der Bezugstag: Zahlung vor der Leistung zählt, Zahlung danach bei Sollbesteuerung nicht, bei Istbesteuerung ohne
    Zahlung ist der Bezug offen, bei Reverse Charge zählt für noch nicht vereinnahmte Entgelte der Leistungsmonat. -/
example : bezug ⟨2026,1,15⟩ (some ⟨2026,1,10⟩) false false = .tag ⟨2026,1,10⟩ ∧
    bezug ⟨2026,1,15⟩ (some ⟨2026,2,10⟩) false false = .tag ⟨2026,1,15⟩ ∧
    bezug ⟨2026,1,15⟩ (some ⟨2026,2,10⟩) true false = .tag ⟨2026,2,10⟩ ∧
    bezug ⟨2026,1,15⟩ (some ⟨2026,2,10⟩) true true = .tag ⟨2026,1,15⟩ ∧
    bezug ⟨2026,1,15⟩ none true false = .nochNichtVereinnahmt ∧
    bezug ⟨2026,1,15⟩ none false false = .tag ⟨2026,1,15⟩ ∧
    bezug ⟨2026,2,30⟩ none false false = .ungueltig ∧
    bezug ⟨2026,1,15⟩ (some ⟨2026,2,30⟩) false false = .ungueltig := by decide

/-- Umrechnung: 101 Fremdwährungs-Cent bei zwei Währungseinheiten je Euro sind 50,5 Euro-Cent (Abrundung 50,
    kaufmännisch 51); 16 000 Yen bei 160 Yen je Euro sind 100 Euro. Ein Durchschnittskurs gilt nur im Zeitraum, ein
    unbelegter Tageskurs gar nicht. -/
example : umrechnen .letzterEZB (.tag ⟨2026,1,15⟩) 101 100 2 1 = .bruch 10100 200 ∧
    Rundung.abschneiden.quotient 10100 200 = 50 ∧ Rundung.kaufmaennisch.quotient 10100 200 = 51 ∧
    umrechnen .letzterEZB .ungueltig 16000 1 160 1 = .bruch 1600000 160 ∧
    umrechnen (.bmfDurchschnitt ⟨2026,1,1⟩ ⟨2026,1,31⟩) (.tag ⟨2026,1,15⟩) 100 100 1 1 = .bruch 10000 100 ∧
    umrechnen (.bmfDurchschnitt ⟨2026,1,1⟩ ⟨2026,1,31⟩) (.tag ⟨2026,2,1⟩) 100 100 1 1 = .kursZeitraumPasstNicht ∧
    umrechnen (.bmfDurchschnitt ⟨2026,1,1⟩ ⟨2026,1,31⟩) .nochNichtVereinnahmt 100 100 1 1 = .bezugOffen ∧
    umrechnen (.tag false) (.tag ⟨2026,1,15⟩) 100 100 1 1 = .tageskursNichtBelegt ∧
    umrechnen (.tag true) (.tag ⟨2026,1,15⟩) 101 100 92 100 = .bruch 1010000 9200 ∧
    umrechnen .letzterEZB (.tag ⟨2026,1,15⟩) 42 100 1 0 = .unmoeglich ∧
    umrechnen .letzterEZB (.tag ⟨2026,1,15⟩) 42 0 1 1 = .unmoeglich ∧
    umrechnen (.bmfDurchschnitt ⟨2026,1,1⟩ ⟨2026,1,31⟩) .ungueltig 100 100 1 1 = .unmoeglich := by decide

/-- Satz 4: Der angegebene Betrag zählt (auch wenn er von der Rundung abweicht); fehlt er, zählt die Methode; ohne
    nachvollziehbare Methode bleibt es offen; der Abgleich zeigt die Abweichung vom Modell, ohne den Betrag abzulehnen. -/
example :
    let k := Kurs.letzterEZB
    let t := Bezugstag.tag ⟨2026,1,15⟩
    bemessung (.angegeben 50) k t 101 100 2 1 = .betrag 50 1 ∧
    bemessung (.angegeben 99) k t 101 100 2 1 = .betrag 99 1 ∧
    bemessung (.methode true) k t 101 100 2 1 = .betrag 10100 200 ∧
    bemessung (.methode false) k t 101 100 2 1 = .methodeFehlt ∧
    bemessung (.methode true) (.tag false) t 101 100 2 1 = .nichtAnwendbar .tageskursNichtBelegt ∧
    abgleich .abschneiden 50 (umrechnen k t 101 100 2 1) = .gleich ∧
    abgleich .kaufmaennisch 50 (umrechnen k t 101 100 2 1) = .weichtAb 51 ∧
    abgleich .kaufmaennisch 51 (umrechnen k t 101 100 2 1) = .gleich ∧
    abgleich .abschneiden 50 (umrechnen (.tag false) t 101 100 2 1) = .nichtBeurteilbar .tageskursNichtBelegt := by
  decide

end AustrianLawLean.UStG.Rechnungsbetraege

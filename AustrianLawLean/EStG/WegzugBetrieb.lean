import AustrianLawLean.EStG.Tarif
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Richtlinie

/-!
# Wegzug des Betriebs: Überführung ins Ausland und Ratenzahlung (§ 6 Z 6 EStG 1988)

Fassung: RIS, geltende Fassung am 30. Dezember 2026, CC BY 4.0. EStG 1988 § 6 (`NOR40254928`), § 98
(`NOR40205210`), § 27 (`NOR40282696`, für den Verweis in lit h).
Zitate ohne Änderungsvermerk wurden am 5. Dezember 2026 gelesen, damals: § 27 `NOR40278425`.

Zitate:
* **§ 6 Z 6 lit a Satz 1 EStG** (gekürzt): „Werden Wirtschaftsgüter eines im Inland gelegenen Betriebes
  (Betriebsstätte) ins Ausland in einen anderen Betrieb (Betriebsstätte) überführt oder werden im Inland
  gelegene Betriebe (Betriebsstätten) ins Ausland verlegt, sind die ins Ausland überführten Wirtschaftsgüter
  mit den Werten anzusetzen, die im Falle einer Lieferung an einen vom Steuerpflichtigen völlig
  unabhängigen Betrieb angesetzt worden wären, wenn […]“
* **§ 6 Z 6 lit b EStG:** „Treten sonstige Umstände ein, die zu einer Einschränkung des Besteuerungsrechts
  der Republik Österreich im Verhältnis zu anderen Staaten führen, sind Wirtschaftsgüter ebenfalls mit den
  nach lit. a maßgebenden Werten anzusetzen.“
* **§ 6 Z 6 lit c EStG:** „Die Abgabenschuld gemäß lit. a und b ist auf Antrag in folgenden Fällen in Raten
  zu entrichten: – bei Überführung von Wirtschaftsgütern innerhalb eines Betriebes desselben
  Steuerpflichtigen oder Verlegung von Betrieben oder Betriebsstätten im Sinne der lit. a in einen
  EU/EWR-Staat; – bei einer Einschränkung des Besteuerungsrechts der Republik Österreich im Sinne der lit.
  b gegenüber einem EU/EWR-Staat.“
* **§ 6 Z 6 lit d Satz 1 EStG:** „Die Raten gemäß lit. c sind für Wirtschaftsgüter des Anlagevermögens
  gleichmäßig über einen Zeitraum von fünf Jahren zu entrichten, wobei die erste Rate mit Ablauf eines
  Monats nach Bekanntgabe des Abgabenbescheides und die weiteren Raten jeweils am 30. Juni der Folgejahre
  fällig werden; dabei ist § 205 der Bundesabgabenordnung nicht anzuwenden.“
* **§ 6 Z 6 lit d Satz 2 EStG:** „Offene Raten sind insoweit fällig zu stellen als – Wirtschaftsgüter,
  Betriebe oder Betriebsstätten veräußert werden, auf sonstige Art ausscheiden oder in einen Staat außerhalb
  des EU/EWR-Raumes überführt oder verlegt werden, – der Ort der Geschäftsleitung einer Körperschaft in
  einen Staat außerhalb des EU/EWR-Raumes verlegt wird, – der Steuerpflichtige Insolvenz anmeldet oder
  abgewickelt wird oder – der Steuerpflichtige eine Rate binnen zwölf Monaten ab Eintritt der Fälligkeit
  nicht oder in zu geringer Höhe entrichtet. Der Eintritt dieser Umstände ist der zuständigen
  Abgabenbehörde binnen drei Monaten ab Eintritt anzuzeigen.“
* **§ 6 Z 6 lit e EStG:** „Die Raten gemäß lit. c sind für Wirtschaftsgüter des Umlaufvermögens gleichmäßig
  über einen Zeitraum von zwei Jahren zu entrichten, wobei die erste Rate mit Ablauf eines Monats nach
  Bekanntgabe des Abgabenbescheides und die zweite Rate am 30. Juni des Folgejahres fällig wird.“
* **§ 6 Z 6 lit h EStG:** „Abweichend von lit. f und g sind bei Wirtschaftsgütern, für die die Abgabenschuld
  nicht festgesetzt worden ist oder gemäß § 16 Abs. 1a des Umgründungssteuergesetzes nicht entstanden ist,
  die fortgeschriebenen Buchwerte anzusetzen; § 27 Abs. 6 Z 1 lit. e ist sinngemäß anzuwenden.“
* **§ 98 Abs 1 Z 3 EStG** (gekürzt): „Einkünfte aus Gewerbebetrieb (§ 23), – für den im Inland eine
  Betriebsstätte unterhalten wird oder – für den im Inland ein ständiger Vertreter bestellt ist oder – bei dem
  im Inland unbewegliches Vermögen vorliegt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage: `ris.py judikatur "EStG 1988 §6 Z6" --gericht Vwgh` (3 Rechtssätze, alle zu VwGH 2005/15/0076).
* **VwGH 2005/15/0076 (RS X01, ECLI:AT:VWGH:2008:2005150076.X01)**, im Wortlaut: »§ 6 Z. 6 EStG 1988 gilt auch
  für die vollständige Verlegung von Betrieben vom Inland in das Ausland. Unter die Bestimmung fällt somit
  auch die Verlegung des Betriebes ins Ausland beim Belassen des Wohnsitzes im Inland.«
* **VwGH 2005/15/0076 (RS X02, ECLI:AT:VWGH:2008:2005150076.X02)**, im Wortlaut: »§ 6 Z. 6 EStG 1988 will
  hintanhalten, dass in Österreich eingetretene Wertsteigerungen der Besteuerung entzogen werden.«
* **VwGH 2005/15/0076 (RS X04, ECLI:AT:VWGH:2008:2005150076.X04)**, im Wortlaut: Die Benachteiligung bei Betriebsverlegung in einen anderen Staat »ist dann gerechtfertigt, wenn es sich bei dem Staat, in welchen
  der Betrieb verlegt wird, um einen solchen handelt, mit dem keine Amtshilfe und damit kein
  Informationsaustausch besteht«. (Zur alten Fassung ohne Ratenzahlung; sie erklärt, warum das Gesetz
  EU/EWR-Staaten und andere Staaten unterschiedlich behandelt. Das ist **Lehre**, kein Satz des Modells.)

## Verwaltungspraxis (Richtlinie, bindet keine Gerichte)

EStR 2000 Rz 2518b (BMF-Findok, Fassung 24 ab 21. 4. 2026, GZ 2026-0.265.879; Abschnitt 6.13.5 (Ratenzahlungskonzept ab dem 1.1.2016,
§ 6 Z 6 lit. c bis e EStG 1988 idF JStG 2018), Kapitelfassung ab 21. 4. 2026; abgerufen am 13. 12. 2026; Register-Id
`bmf-findok/estr-2000/rz-2518b`, im Lean-Code `stelleRz2518b`; die frühere Angabe in diesem Kopf, die Randzahl sei durch den
EStR-Wartungserlass 2018 eingefügt worden und im Wartungserlass 2024 nicht geändert, steht nicht im Register; nach
`konzepte/bmf-richtlinien.md` (Abschnitt 1.2) ist der Text in allen acht Fassungen seit 2018 derselbe):
„Entsprechend der bisherigen Rechtslage (siehe Rz 2517c) ist die Möglichkeit der Entrichtung der Steuerschuld in Raten bei der
Überführung von Wirtschaftsgütern oder Betriebsstätten auf Überführungen innerhalb eines einheitlichen Betriebes desselben
Steuerpflichtigen (einschließlich der grenzüberschreitenden Verlegung des einheitlichen Betriebes als solchem) eingeschränkt.“ Das
entspricht dem Wortlaut von lit c erster Teilstrich. Die Randzahl sagt nichts zu EU/EWR-Staaten, zum Antrag oder zu lit b; das Modell
bildet sie deshalb nur für die Überführung an einen anderen Rechtsträger ab (`beurteileRaten`): Dort sagen Gesetz und Richtlinie dasselbe
(Verhältnis `deckt`, `rz_2518b_deckt_verbundenen`), sonst regelt die Randzahl den Fall nicht (`none`, Verhältnis `offen`). Eine
Entscheidung eines Gerichts dazu fand sich nicht (VwGH-Rechtssätze zu § 6 Z 6 nur zur Altfassung, RIS 5. 12. 2026). Eine Richtlinie
bindet kein Gericht.

## Befunde

* **Bleibt der Betrieb im Inland, löst der Wegzug der Person nichts nach § 6 Z 6 aus
  (`bleibt_im_inland_kein_tatbestand`).** **Anwendung** (nicht im Wortlaut): Z 6 knüpft an Überführung oder
  Verlegung ins Ausland oder an Umstände, die das Besteuerungsrecht einschränken; ob Letzteres bei einer
  inländischen Betriebsstätte (§ 98 Abs 1 Z 3) und einem Doppelbesteuerungsabkommen vorliegt, ist Parameter
  der Lage (`Lage`).
* **Ratenzahlung gibt es nur auf Antrag und nur in einen EU/EWR-Staat (`raten_nur_eu_auf_antrag`).** Ein
  Drittstaat (etwa Dubai) macht die ganze Schuld sofort fällig.
* **Überführung an einen anderen Rechtsträger mit Verbindung nach lit a gibt keine Raten
  (`verbundener_keine_raten`):** Ein Einzelunternehmer, der ein Wirtschaftsgut an eine EU-Kapitalgesellschaft
  überführt, an der er zu mehr als 25 % beteiligt ist, löst den Tatbestand aus (lit a, dritter Teilstrich),
  bekommt aber keine Raten: lit c nennt nur die Überführung „innerhalb eines Betriebes desselben
  Steuerpflichtigen“ und die Verlegung von Betrieben oder Betriebsstätten, und EStR 2000 Rz 2518b sagt dasselbe
  (nach Gesetz und nach Richtlinie nebeneinander: `beurteileRaten`, Verhältnis `deckt`, `rz_2518b_deckt_verbundenen`; in allen anderen Lagen
  regelt die Randzahl den Fall nicht, Verhältnis `offen`, `rz_2518b_deckt_oder_offen`).
* **Anlagevermögen fünf, Umlaufvermögen zwei Jahre** (`ratenAnzahl`); die Raten sind gleichmäßig auf den
  Cent (`raten_gleichmaessig`) und ergeben zusammen die Schuld (`raten_summe`). Die erste Rate ist einen
  Monat nach dem Bescheid fällig, die weiteren am 30. Juni der Folgejahre (`ratenTermine`).
* **Jedes der in lit d genannten Ereignisse stellt offene Raten fällig** (`faelligstellung`), auch der
  Verzug von zwölf Monaten (`rate_verzug_nach_zwoelf_monaten`). Das Gesetz sagt „insoweit“: Bei der
  Veräußerung einzelner Wirtschaftsgüter werden nur die darauf entfallenden Raten fällig; das Modell kennt nur
  Ja oder Nein (ganzer Betrieb).
* **Ohne aufgedeckte stille Reserven gibt es keine Schuld**, mit Reserven wächst sie mit dem Tarif
  (`keine_reserve_keine_schuld`, `schuld_monoton`).

## Nicht modelliert

* Die vier Verbindungen von lit a im Einzelnen (gleicher Steuerpflichtiger, Mitunternehmer, wesentliche
  Beteiligung, gemeinsame Kontrolle; das Modell unterscheidet nur „innerhalb eines Betriebes“ von „an einen
  anderen Rechtsträger“, `Lage.ueberfuehrtAnVerbundenen`), sonstige Leistungen, Fremdvergleichswert (als
  Eingabe), § 16 Abs 1a UmgrStG.
* Anteilige Zuordnung der Schuld auf Anlage- und Umlaufvermögen: **Annahme** (im Verhältnis der
  aufgedeckten stillen Reserven), der Wortlaut sagt nur, dass die Raten je Vermögensart so lange laufen.
* Rate „in zu geringer Höhe“, Bekanntgabe des Bescheides als Datum (Eingabe), lit f und g im Einzelnen
  (Zuzug), Besteuerungsrecht nach Abkommen, Anspruchszinsen (lit d: § 205 BAO nicht anzuwenden, hier nur im
  Zitat).
* Einkommensteuer als Tarifsteuer des Jahres: Die Schuld ist hier der Unterschied der Tarifsteuer mit und
  ohne aufgedeckte Reserven (**Annahme**, keine Absetzbeträge, keine begünstigten Einkünfte).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 6 Z 6 EStG (Überführung ins Ausland, Raten über fünf bzw. zwei Jahre, Fälligstellung), § 98 Abs 1 Z 3, VwGH 2005/15/0076; EStR 2000 Rz 2518b (Richtlinie, Findok; Raten nach lit c: nach Gesetz / nach Richtlinie) | `raten_summe`, `raten_gleichmaessig`, `raten_nur_eu_auf_antrag`, `schuld_monoton`, `rz_2518b_deckt_verbundenen`, `rz_2518b_deckt_oder_offen`

namespace AustrianLawLean.EStG.WegzugBetrieb

open Grundlagen

/-- Zielstaat: EU/EWR-Staat oder anderer Staat (lit c „EU/EWR-Staat“). -/
inductive Zielstaat where
  | euEwr
  | drittstaat
  deriving DecidableEq, Repr

/-- Ist der Staat ein EU/EWR-Staat? -/
def Zielstaat.istEuEwr : Zielstaat → Bool
  | .euEwr => true
  | .drittstaat => false

/-- Lage des Betriebs nach dem Wegzug des Inhabers (§ 6 Z 6 lit a und b). -/
inductive Lage where
  /-- Betrieb oder Betriebsstätte bleibt im Inland und das Besteuerungsrecht Österreichs bleibt
      bestehen (Parameter; **Anwendung**, siehe Dateikopf). -/
  | bleibtImInland
  /-- lit a: Überführung von Wirtschaftsgütern innerhalb eines Betriebes desselben Steuerpflichtigen oder
      Verlegung des Betriebs in den Staat `ziel` (nur dafür gibt lit c erster Teilstrich Raten). -/
  | ueberfuehrt (ziel : Zielstaat)
  /-- lit a (zweiter bis vierter Teilstrich): Überführung an einen anderen Rechtsträger mit Verbindung nach
      lit a (Mitunternehmer, Beteiligung über 25 %, gemeinsame Kontrolle) in den Staat `ziel`. Tatbestand ja,
      Raten nein (lit c erster Teilstrich; EStR 2000 Rz 2518b). -/
  | ueberfuehrtAnVerbundenen (ziel : Zielstaat)
  /-- lit b: sonstiger Umstand, der das Besteuerungsrecht gegenüber `ziel` einschränkt. -/
  | sonstigerUmstand (ziel : Zielstaat)
  deriving DecidableEq, Repr

/-- Liegt ein Tatbestand des § 6 Z 6 lit a oder b vor (Ansatz mit den Fremdvergleichswerten)? -/
def tatbestand : Lage → Bool
  | .bleibtImInland => false
  | .ueberfuehrt _ => true
  | .ueberfuehrtAnVerbundenen _ => true
  | .sonstigerUmstand _ => true

/-- § 6 Z 6 lit c: Raten gibt es nur auf Antrag und nur bei Überführung innerhalb eines Betriebes,
    Verlegung oder Einschränkung gegenüber einem EU/EWR-Staat; die Überführung an einen Verbundenen gibt
    keine Raten (erster Teilstrich, EStR 2000 Rz 2518b). -/
def ratenMoeglich (l : Lage) (antrag : Bool) : Bool :=
  antrag && match l with
    | .bleibtImInland => false
    | .ueberfuehrt z => z.istEuEwr
    | .ueberfuehrtAnVerbundenen _ => false
    | .sonstigerUmstand z => z.istEuEwr

/-- § 6 Z 6 lit a: aufgedeckte stille Reserve (Cent) = Fremdvergleichswert minus Buchwert; bei einem
    Wert unter dem Buchwert ist sie negativ. -/
def aufgedeckt (fremdvergleichswert buchwert : Nat) : Int := (fremdvergleichswert : Int) - buchwert

/-- Abgabenschuld (Cent) aus der Aufdeckung: Tarifsteuer des Jahres mit den aufgedeckten Reserven
    minus Tarifsteuer ohne sie (**Annahme**, siehe Dateikopf; `laufend` = Einkommen ohne Aufdeckung in
    Cent). -/
def schuld (t : Tarif.Tarif) (laufend reserve : Nat) : Nat :=
  100 * (Tarif.festgesetzt t (laufend + reserve) - Tarif.festgesetzt t laufend)

/-- Anzahl der Raten: lit d fünf für das Anlagevermögen, lit e zwei für das Umlaufvermögen. -/
def ratenAnzahl (anlagevermoegen : Bool) : Nat := if anlagevermoegen then 5 else 2

/-- Die `i`-te Rate (ab 0) von `n` gleichmäßigen Raten der Schuld (Cent): Ganzzahlanteil, die ersten
    `schuld % n` Raten einen Cent mehr (die Rundung ist **Annahme**, das Gesetz sagt „gleichmäßig“). -/
def ratenBetrag (schuld n i : Nat) : Nat := schuld / n + (if i < schuld % n then 1 else 0)

/-- Alle Raten. -/
def ratenListe (schuld n : Nat) : List Nat := (List.range n).map (ratenBetrag schuld n)

/-- Fälligkeiten (lit d und e): erste Rate mit Ablauf eines Monats nach Bekanntgabe des Bescheides,
    jede weitere am 30. Juni der Folgejahre (**Lesart** von „Folgejahre“: die Jahre nach dem Jahr der
    Bekanntgabe, eine je Rate). -/
def ratenTermine (bescheid : Datum) (n : Nat) : List Datum :=
  (List.range n).map fun i => if i = 0 then Datum.plusMonate bescheid 1 else ⟨bescheid.jahr + i, 6, 30⟩

/-- Restschuld (Cent) nach `bezahlt` bezahlten Raten. -/
def restSchuld (schuld n bezahlt : Nat) : Nat := ((ratenListe schuld n).drop bezahlt).sum

/-- Ereignisse, die offene Raten fällig stellen (lit d Satz 2). -/
inductive Ereignis where
  | veraeussertOderAusgeschieden
  | inDrittstaatUeberfuehrt
  | geschaeftsleitungInDrittstaat
  | insolvenz
  | rateZwoelfMonateOffen
  | keines
  deriving DecidableEq, Repr

/-- Werden offene Raten fällig gestellt? -/
def faelligstellung : Ereignis → Bool
  | .keines => false
  | _ => true

/-- Frist zur Anzeige eines Ereignisses: drei Monate ab Eintritt (lit d letzter Satz). -/
def anzeigefrist (eintritt : Datum) : Datum := Datum.plusMonate eintritt 3

/-- Verzug im Sinn von lit d vierter Teilstrich: Die Rate ist zwölf Monate nach der Fälligkeit noch
    nicht (ganz) bezahlt. `zahlung = none`: noch nicht bezahlt, `stichtag` ist der Prüftag. -/
def rateVerzug (faelligkeit : Datum) (zahlung : Option Datum) (stichtag : Datum) : Bool :=
  match zahlung with
  | some z => Datum.lt (Datum.plusMonate faelligkeit 12) z
  | none => Datum.lt (Datum.plusMonate faelligkeit 12) stichtag

/-- lit h (mit § 27 Abs 6 Z 1 lit e): Bei nicht festgesetzter Schuld gilt weiter der ursprüngliche
    (fortgeschriebene) Wert, höchstens der gemeine Wert beim Wiedereintritt; sonst der gemeine Wert. -/
def wiedereintrittWert (nichtFestgesetzt : Bool) (urspruenglich gemeinerWert : Nat) : Nat :=
  if nichtFestgesetzt then min urspruenglich gemeinerWert else gemeinerWert

/-! ## Sätze -/

/-- Bleibt der Betrieb im Inland, gibt es keinen Tatbestand und keine Ratenzahlung. -/
theorem bleibt_im_inland_kein_tatbestand (antrag : Bool) :
    tatbestand .bleibtImInland = false ∧ ratenMoeglich .bleibtImInland antrag = false := by
  cases antrag <;> exact ⟨rfl, rfl⟩

/-- Raten gibt es nur mit Antrag und nur bei EU/EWR. -/
theorem raten_nur_eu_auf_antrag :
    ratenMoeglich (.ueberfuehrt .euEwr) true = true ∧
    ratenMoeglich (.ueberfuehrt .euEwr) false = false ∧
    ratenMoeglich (.ueberfuehrt .drittstaat) true = false ∧
    ratenMoeglich (.sonstigerUmstand .euEwr) true = true ∧
    ratenMoeglich (.sonstigerUmstand .drittstaat) true = false := by decide

/-- Überführung an einen Verbundenen in den EU/EWR-Raum: Tatbestand, aber auch mit Antrag keine Raten
    (Gegenstück zu `ueberfuehrt`, das mit Antrag Raten gibt). -/
theorem verbundener_keine_raten :
    tatbestand (.ueberfuehrtAnVerbundenen .euEwr) = true ∧
    ratenMoeglich (.ueberfuehrtAnVerbundenen .euEwr) true = false ∧
    ratenMoeglich (.ueberfuehrt .euEwr) true = true := by decide

/-- Ohne Antrag gibt es nie Raten. -/
theorem keine_raten_ohne_antrag (l : Lage) : ratenMoeglich l false = false := by
  cases l <;> simp [ratenMoeglich]

/-- Anlagevermögen fünf Jahre, Umlaufvermögen zwei. -/
theorem ratenAnzahl_werte : ratenAnzahl true = 5 ∧ ratenAnzahl false = 2 := by decide

/-- Gleichmäßig: Zwei Raten unterscheiden sich um höchstens einen Cent. -/
theorem raten_gleichmaessig (s n i : Nat) :
    s / n ≤ ratenBetrag s n i ∧ ratenBetrag s n i ≤ s / n + 1 := by
  unfold ratenBetrag
  split <;> omega

/-- Summe der ersten `k` Raten. -/
theorem raten_teilsumme (s n : Nat) (k : Nat) :
    ((List.range k).map (ratenBetrag s n)).sum = k * (s / n) + min k (s % n) := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [List.range_succ, List.map_append, List.sum_append, ih]
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, ratenBetrag]
    split <;> simp [Nat.succ_mul] <;> omega

/-- Die Raten ergeben zusammen genau die Schuld (für mindestens eine Rate). -/
theorem raten_summe (s n : Nat) (hn : 0 < n) : (ratenListe s n).sum = s := by
  unfold ratenListe
  rw [raten_teilsumme]
  have h1 : s % n < n := Nat.mod_lt _ hn
  have h2 : n * (s / n) + s % n = s := Nat.div_add_mod s n
  have h3 : min n (s % n) = s % n := Nat.min_eq_right (Nat.le_of_lt h1)
  rw [h3]; omega

/-- Beispiel: 30 250 Euro in fünf Raten (6 050 Euro). -/
theorem raten_beispiel :
    ratenListe 3025000 5 = [605000, 605000, 605000, 605000, 605000] ∧
    ratenListe 1001 5 = [201, 200, 200, 200, 200] := by decide

/-- Fälligkeiten: Bescheid am 15. März 2028: erste Rate 15. April 2028, dann 30. Juni 2029 bis 2032. -/
theorem termine_beispiel :
    ratenTermine ⟨2028, 3, 15⟩ 5 =
      [⟨2028, 4, 15⟩, ⟨2029, 6, 30⟩, ⟨2030, 6, 30⟩, ⟨2031, 6, 30⟩, ⟨2032, 6, 30⟩] := by decide

/-- Jedes genannte Ereignis stellt offene Raten fällig, sonst nicht. -/
theorem faelligstellung_alle :
    faelligstellung .veraeussertOderAusgeschieden = true ∧ faelligstellung .inDrittstaatUeberfuehrt = true ∧
    faelligstellung .geschaeftsleitungInDrittstaat = true ∧ faelligstellung .insolvenz = true ∧
    faelligstellung .rateZwoelfMonateOffen = true ∧ faelligstellung .keines = false := by decide

/-- Nach zwei Raten bleibt die Restschuld; nach allen ist sie null. -/
theorem rest_beispiel :
    restSchuld 3025000 5 2 = 1815000 ∧ restSchuld 3025000 5 5 = 0 := by decide

/-- Verzug: Fälligkeit 30. Juni 2029; am 30. Juni 2030 noch kein Verzug, am 1. Juli 2030 schon; eine
    Zahlung am 1. Juli 2030 kommt zu spät. -/
theorem rate_verzug_nach_zwoelf_monaten :
    rateVerzug ⟨2029, 6, 30⟩ none ⟨2030, 6, 30⟩ = false ∧
    rateVerzug ⟨2029, 6, 30⟩ none ⟨2030, 7, 1⟩ = true ∧
    rateVerzug ⟨2029, 6, 30⟩ (some ⟨2030, 7, 1⟩) ⟨2030, 7, 1⟩ = true ∧
    rateVerzug ⟨2029, 6, 30⟩ (some ⟨2029, 9, 1⟩) ⟨2030, 7, 1⟩ = false := by decide

/-- Anzeige binnen drei Monaten: Ereignis am 30. November 2029 ergibt den 28. Februar 2030
    (Klemmregel von `plusMonate`). -/
theorem anzeigefrist_beispiel : anzeigefrist ⟨2029, 11, 30⟩ = ⟨2030, 2, 28⟩ := by decide

/-- Ohne aufgedeckte Reserve keine Schuld. -/
theorem keine_reserve_keine_schuld (t : Tarif.Tarif) (laufend : Nat) : schuld t laufend 0 = 0 := by
  simp [schuld]

/-- Mehr aufgedeckte Reserve, nie weniger Schuld. -/
theorem schuld_monoton (t : Tarif.Tarif) (laufend : Nat) {r r' : Nat} (h : r ≤ r') :
    schuld t laufend r ≤ schuld t laufend r' := by
  have := Tarif.festgesetzt_monoton t (x := laufend + r) (y := laufend + r') (by omega)
  unfold schuld
  have h2 : Tarif.festgesetzt t (laufend + r) - Tarif.festgesetzt t laufend ≤
      Tarif.festgesetzt t (laufend + r') - Tarif.festgesetzt t laufend := by omega
  exact Nat.mul_le_mul_left 100 h2

/-- Nicht-Leerheit von `schuld_monoton`: Bei 80 000 Euro laufendem Einkommen 2027 und 50 000 Euro
    aufgedeckten Reserven ist die Schuld positiv. -/
theorem schuld_beispiel : 0 < schuld Tarif.tarif2027 8000000 5000000 := by decide

/-- Wiedereintritt: bei nicht festgesetzter Schuld höchstens der gemeine Wert, sonst genau dieser. -/
theorem wiedereintritt_werte :
    wiedereintrittWert true 5000000 7000000 = 5000000 ∧ wiedereintrittWert true 5000000 3000000 = 3000000 ∧
    wiedereintrittWert false 5000000 3000000 = 3000000 := by decide

/-! ## Verwaltungspraxis: Raten nach lit c, nach Gesetz und nach Richtlinie (EStR 2000 Rz 2518b; Richtlinie, bindet kein Gericht)

Die Richtlinie steht neben dem Gesetz, nicht in ihm: `ratenMoeglich` und die Sätze oben bleiben unverändert (`Grundlagen.Richtlinie`). -/

/-- Die Fundstelle EStR 2000 Rz 2518b (Findok, Fassung 24 ab 21. 4. 2026, abgerufen 13. 12. 2026; Register
    `bmf-findok/estr-2000/rz-2518b`): Die Möglichkeit der Entrichtung in Raten ist bei der Überführung auf Überführungen „innerhalb eines
    einheitlichen Betriebes desselben Steuerpflichtigen“ eingeschränkt. -/
def stelleRz2518b : Richtlinie.Stelle where
  id := "bmf-findok/estr-2000/rz-2518b"
  richtlinie := "EStR 2000"
  rz := "2518b"
  fassung := ⟨2026, 4, 21⟩
  abgerufen := ⟨2026, 12, 13⟩

/-- Ob die Abgabenschuld in Raten entrichtet werden kann (lit c). -/
inductive Ratenzahlung where
  | moeglich
  | ausgeschlossen
  deriving DecidableEq, Repr

/-- Die Ratenzahlung aus dem Ergebnis von `ratenMoeglich`. -/
def Ratenzahlung.ofBool : Bool → Ratenzahlung
  | true => .moeglich
  | false => .ausgeschlossen

/-- Wirkungsordnung: `a` gewährt mindestens so viel wie `b`, wenn aus „`b` ist möglich“ folgt „`a` ist möglich“. -/
def Ratenzahlung.gewaehrtMindestens (a b : Ratenzahlung) : Prop := b = .moeglich → a = .moeglich

instance : DecidableRel Ratenzahlung.gewaehrtMindestens := fun a b =>
  inferInstanceAs (Decidable (b = .moeglich → a = .moeglich))

/-- Was EStR 2000 Rz 2518b zur Ratenzahlung sagt (Richtlinie, kein Gesetz, bindet kein Gericht): Die Möglichkeit der Entrichtung in Raten ist bei
    der Überführung auf Überführungen „innerhalb eines einheitlichen Betriebes desselben Steuerpflichtigen“ (einschließlich der Verlegung
    des einheitlichen Betriebes als solchem) eingeschränkt. Die Überführung an einen anderen Rechtsträger gehört nicht dazu: `some
    .ausgeschlossen`. Zu allen anderen Lagen sagt die Randzahl nichts (nichts zum EU/EWR-Staat, zum Antrag, zu lit b): `none`. Dass die
    Überführung innerhalb eines Betriebes Raten *gibt*, steht in der Randzahl nicht (sie sagt nur, dass nur diese Raten geben können). -/
def nachRichtlinie : Lage → Option Ratenzahlung
  | .ueberfuehrtAnVerbundenen _ => some .ausgeschlossen
  | _ => none

/-- Die Ratenzahlung nach Gesetz (`ratenMoeglich`, lit c) und nach Richtlinie (`nachRichtlinie`) nebeneinander; das Verhältnis wird in der
    Wirkungsordnung `Ratenzahlung.gewaehrtMindestens` berechnet (`Richtlinie.Beurteilung.aus`), ohne Regelung der Richtlinie ist es `offen`. -/
def beurteileRaten (l : Lage) (antrag : Bool) : Richtlinie.Beurteilung Ratenzahlung :=
  Richtlinie.Beurteilung.aus Ratenzahlung.gewaehrtMindestens (Ratenzahlung.ofBool (ratenMoeglich l antrag)) (nachRichtlinie l)

/-- **Satz (Rz 2518b deckt den Wortlaut bei der Überführung an einen Verbundenen):** Bei der Überführung an einen anderen Rechtsträger mit
    Verbindung nach lit a (in jeden Zielstaat, mit und ohne Antrag) sagen Gesetz und Richtlinie dasselbe, Verhältnis `deckt`: keine
    Raten. -/
theorem rz_2518b_deckt_verbundenen (z : Zielstaat) (antrag : Bool) :
    (beurteileRaten (.ueberfuehrtAnVerbundenen z) antrag).nachGesetz = .ausgeschlossen ∧
    (beurteileRaten (.ueberfuehrtAnVerbundenen z) antrag).nachRichtlinie = some .ausgeschlossen ∧
    (beurteileRaten (.ueberfuehrtAnVerbundenen z) antrag).verhaeltnis = .deckt := by
  cases antrag <;> cases z <;> decide

/-- **Satz (sonst regelt die Randzahl den Fall nicht):** In jeder anderen Lage (kein Verbundener) ist `nachRichtlinie = none` und das
    Verhältnis `offen`, nie `deckt`: Rz 2518b bestätigt weder die Beschränkung auf EU/EWR-Staaten noch den Antrag noch lit b. -/
theorem rz_2518b_schweigt_sonst (l : Lage) (antrag : Bool) (h : ∀ z, l ≠ .ueberfuehrtAnVerbundenen z) :
    nachRichtlinie l = none ∧ (beurteileRaten l antrag).verhaeltnis = .offen := by
  cases l with
  | ueberfuehrtAnVerbundenen z => exact absurd rfl (h z)
  | bleibtImInland => exact ⟨rfl, rfl⟩
  | ueberfuehrt z => exact ⟨rfl, rfl⟩
  | sonstigerUmstand z => exact ⟨rfl, rfl⟩

/-- **Satz (deckt oder offen):** Das Verhältnis der Richtlinie zum Gesetz ist in jeder Lage und mit oder ohne Antrag `deckt` oder `offen`: Wo die
    Randzahl etwas sagt, sagt sie dasselbe wie das Gesetz (nie `enger`, `weiter` oder `weichtAb`). -/
theorem rz_2518b_deckt_oder_offen (l : Lage) (antrag : Bool) :
    (beurteileRaten l antrag).verhaeltnis = .deckt ∨ (beurteileRaten l antrag).verhaeltnis = .offen := by
  cases l with
  | ueberfuehrtAnVerbundenen z => exact Or.inl (rz_2518b_deckt_verbundenen z antrag).2.2
  | bleibtImInland => exact Or.inr rfl
  | ueberfuehrt z => exact Or.inr rfl
  | sonstigerUmstand z => exact Or.inr rfl

/-- **Satz (die Richtlinie gewährt nie mehr Raten als das Gesetz):** Sagt die Richtlinie etwas, dann gewährt das Gesetz mindestens so viel
    (Wirkungsordnung `Ratenzahlung.gewaehrtMindestens`). -/
theorem rz_2518b_nicht_weiter (l : Lage) (antrag : Bool) (r : Ratenzahlung) (h : nachRichtlinie l = some r) :
    Ratenzahlung.gewaehrtMindestens (Ratenzahlung.ofBool (ratenMoeglich l antrag)) r := by
  cases l <;> simp only [nachRichtlinie, Option.some.injEq, reduceCtorEq] at h
  subst h
  intro hm
  cases hm

/-- Nicht-Leerheit: Überführung an einen Verbundenen in den EU/EWR-Raum mit Antrag: keine Raten nach Gesetz und nach Richtlinie
    (`deckt`). Überführung innerhalb des Betriebes in den EU/EWR-Raum mit Antrag: Raten nach Gesetz, die Richtlinie sagt dazu nichts
    (`offen`), ebenso lit b und der Fall, dass der Betrieb im Inland bleibt. -/
theorem rz_2518b_beispiele :
    (beurteileRaten (.ueberfuehrtAnVerbundenen .euEwr) true).verhaeltnis = .deckt ∧
    (beurteileRaten (.ueberfuehrt .euEwr) true).nachGesetz = .moeglich ∧
    (beurteileRaten (.ueberfuehrt .euEwr) true).nachRichtlinie = none ∧
    (beurteileRaten (.ueberfuehrt .euEwr) true).verhaeltnis = .offen ∧
    (beurteileRaten (.sonstigerUmstand .euEwr) true).verhaeltnis = .offen ∧
    (beurteileRaten .bleibtImInland true).verhaeltnis = .offen := by
  decide

end AustrianLawLean.EStG.WegzugBetrieb

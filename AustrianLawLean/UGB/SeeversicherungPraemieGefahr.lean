import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Seeversicherung: Prämie, andere Reise und Änderung der Gefahr (§§ 812 bis 814 UGB)

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 812 (`NOR12022349`), § 813 (`NOR12022350`), § 814 (`NOR12022351`).

Zum Vergleich und zum Ausschluss zitiert (geltende Fassung vom 24. Dezember 2026), VersVG (Gesetzesnummer `10001979`): § 186 (`NOR12037726`).

Fünftes Buch ‚Seehandel‘, Zehnter Abschnitt ‚Versicherung gegen die Gefahren der Seeschifffahrt‘, Dritter Titel ‚Verpflichtungen des Versicherten aus dem Versicherungsvertrage‘. Laut RIS in Kraft seit 1. März 1939. **Geltung:** formell geltendes Recht, selten angewendet, so in OGH 7Ob116/17k, 7Ob212/10t und 6Ob295/98w (§§ 474 bis 480; nach der RIS-Anmerkung zu § 662 gibt es keine österreichischen Häfen).

**Versicherungsvertragsgesetz.** Das VersVG ist auf die Seeversicherung nicht anzuwenden (§ 186 VersVG). Seine Regeln werden nicht übernommen.

**Lesarten.** § 813 Abs 1 nennt für andere Versicherungen nur eine notwendige Bedingung (‚nur dann, wenn‘): Ist sie erfüllt, lautet das Ergebnis ‚nichtAusgeschlossen‘. § 814 Abs 2 Z 3 (Gebot der Menschlichkeit) betrifft die Abweichung vom Weg; das Modell zählt dazu auch den fremden Hafen.

Zitate:
* **§ 812 UGB:**
  * § 812 Abs 1: „Die Prämie ist, sofern nicht ein anderes vereinbart ist, sofort nach dem Abschlusse des Vertrags und, wenn eine Police verlangt wird, gegen Auslieferung der Police zu zahlen.“
  * § 812 Abs 2: „Zur Zahlung der Prämie ist der Versicherungsnehmer verpflichtet.“
* **§ 813 UGB:**
  * § 813 Abs 1: „Wird statt der versicherten Reise, bevor die Gefahr für den Versicherer zu laufen begonnen hat, eine andere Reise angetreten, so ist der Versicherer bei der Versicherung von Schiff und Fracht von jeder Haftung frei, bei anderen Versicherungen trägt er die Gefahr für die andere Reise nur dann, wenn die Veränderung der Reise weder von dem Versicherten noch in dessen Auftrag oder mit dessen Zustimmung bewirkt ist.“
  * § 813 Abs 2 Satz 1: „Wird die versicherte Reise verändert, nachdem die Gefahr für den Versicherer zu laufen begonnen hat, so haftet der Versicherer nicht für die nach der Veränderung der Reise eintretenden Unfälle.“
  * § 813 Abs 2 Satz 2: „Er haftet jedoch für diese Unfälle, wenn die Veränderung weder von dem Versicherten noch in dessen Auftrag oder mit dessen Zustimmung bewirkt oder wenn sie durch einen Notfall verursacht ist, es sei denn, daß sich der Notfall auf eine Gefahr gründet, die der Versicherer nicht zu tragen hat.“
  * § 813 Abs 3 Satz 1: „Die Reise ist verändert, sobald der Entschluß, sie nach einem anderen Bestimmungshafen zu richten, zur Ausführung gebracht wird, sollten sich auch die Wege nach beiden Bestimmungshäfen noch nicht geschieden haben.“
  * § 813 Abs 3 Satz 2: „Diese Vorschrift gilt sowohl für die Fälle des Abs. 1 als für die Fälle des Abs. 2.“
* **§ 814 UGB:**
  * § 814 Abs 1: „Wenn von dem Versicherten oder in dessen Auftrag oder mit dessen Zustimmung der Antritt oder die Vollendung der Reise ungebührlich verzögert, von dem der versicherten Reise entsprechenden Wege abgewichen oder ein Hafen angelaufen wird, dessen Angehung als in der versicherten Reise begriffen nicht erachtet werden kann, oder wenn der Versicherte in anderer Weise eine Vergrößerung oder Veränderung der Gefahr veranlaßt, namentlich eine in dieser Beziehung erteilte besondere Zusage nicht erfüllt, so haftet der Versicherer nicht für die später sich ereignenden Unfälle.“
  * § 814 Abs 2 Satz 1: „Diese Wirkung tritt jedoch nicht ein:“
  * § 814 Abs 2 Z 1: „wenn anzunehmen ist, daß die Vergrößerung oder Veränderung der Gefahr keinen Einfluß auf den späteren Unfall hat üben können;“
  * § 814 Abs 2 Z 2: „wenn die Vergrößerung oder Veränderung der Gefahr, nachdem die Gefahr für den Versicherer bereits zu laufen begonnen hat, durch einen Notfall verursacht ist, es sei denn, daß sich der Notfall auf eine Gefahr gründet, die der Versicherer nicht zu tragen hat;“
  * § 814 Abs 2 Z 3: „wenn der Schiffer zu der Abweichung von dem Wege durch das Gebot der Menschlichkeit genötigt worden ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026 (RIS-Judikatur, Justiz, Rechtssätze): je ‚UGB §N‘ und ‚HGB §N‘ für die Paragraphen dieses Pakets (§§ 779 bis 814): 0 Treffer. Wortsuchen (Justiz, VwGH, VfGH; Rechtssätze und Entscheidungstexte): ‚Seeversicherung‘ 0 Rechtssätze und 2 Entscheidungstexte der Justiz, ‚Transportversicherung‘ 33 und 120 (Justiz; im Land- und Binnenverkehr, nicht zur Seeversicherung durchgesehen), VwGH und VfGH zur Seeversicherung 0. Zu §§ 812 bis 814 nichts.

## Spannungen

Keine Spannung zwischen Wortlaut und Rechtsprechung belegt.

**Wortlautfragen ohne Rechtssatz** (nicht als Spannung geführt):
* § 812 Abs 2 nennt nur den Versicherungsnehmer als Schuldner; ob der Versicherte bei fremder Rechnung haftet, sagt der Absatz nicht.
* § 813 Abs 2 nennt keine Folge für Unfälle vor der Veränderung.
* § 814 sagt nicht, wer den Einfluss auf den Unfall beweist.

## Befunde

* **Befund:** Die Prämie ist, wenn nichts anderes vereinbart ist, gleich nach Abschluss zu zahlen; der Versicherungsnehmer schuldet sie (`praemie_812`).
* **Befund:** Ändert der Versicherte Reise oder Gefahr selbst, haftet der Versicherer für spätere Unfälle meist nicht; Ausnahmen gelten etwa bei einem Notfall oder einer Hilfeleistung für Menschen in Not (`nach_beginn_813`, `ausnahmen_814`).

## Nicht modelliert

* Die Frage, ob eine Verzögerung ungebührlich ist (Eingabe).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 812 bis 814 UGB (Seeversicherung: Prämie, andere oder veränderte Reise, Gefahränderung) | `praemie_812`, `nach_beginn_813`, `faelle_814`, `ausnahmen_814`

namespace AustrianLawLean.UGB.SeeversicherungPraemieGefahr

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Prämie (§ 812) -/

/-- Wann die Prämie zu zahlen ist. -/
inductive Faelligkeit where
  /-- Zum vereinbarten Zeitpunkt. -/
  | vereinbart (tag : Datum)
  /-- Sofort nach dem Abschluss. -/
  | sofortNach (abschluss : Datum)
  /-- Wird eine Police verlangt: gegen Auslieferung der Police (‚none‘: noch nicht ausgeliefert). -/
  | gegenPolice (auslieferung : Option Datum)
  deriving DecidableEq, Repr

/-- § 812 Abs 1.

@key 10001702/p812/abs1 -/
def faelligkeit (vereinbart : Option Datum) (abschluss : Datum) (policeVerlangt : Bool) (policeAusgeliefert : Option Datum) :
    Faelligkeit :=
  match vereinbart with
  | some t => .vereinbart t
  | none => if policeVerlangt then .gegenPolice policeAusgeliefert else .sofortNach abschluss

/-- Wer die Prämie schulden kann. -/
inductive Person where
  | versicherungsnehmer
  | versicherter
  deriving DecidableEq, Repr

/-- § 812 Abs 2: Der Versicherungsnehmer ist zur Zahlung verpflichtet; über den Versicherten sagt der Satz nichts.

@key 10001702/p812/abs2 -/
def schuldetPraemie : Person → Wertung
  | .versicherungsnehmer => .ja
  | .versicherter => .offen

/-! ## Andere oder veränderte Reise (§ 813) -/

/-- § 813 Abs 3: Die Reise ist verändert, sobald der Entschluss, sie nach einem anderen Bestimmungshafen zu richten, ausgeführt wird, auch wenn sich die Wege noch nicht geschieden haben.

@key 10001702/p813/abs3/satz1
@key 10001702/p813/abs3/satz2 -/
def reiseVeraendert (entschlussAndererHafen ausgefuehrt : Wertung) : Wertung :=
  Wertung.und entschlussAndererHafen ausgefuehrt

/-- Die Haftung bei anderer oder veränderter Reise. -/
inductive Haftung where
  /-- Keine Haftung. -/
  | frei
  /-- Der Versicherer haftet (bzw. trägt die Gefahr). -/
  | haftet
  /-- Die notwendige Bedingung ist erfüllt; der Satz schließt die Haftung nicht aus, sagt aber nicht mehr. -/
  | nichtAusgeschlossen
  /-- Der Tatbestand liegt nicht vor (keine andere oder veränderte Reise, Unfall vor der Veränderung). -/
  | nichtBetroffen
  | offen
  deriving DecidableEq, Repr

/-- § 813 Abs 1: andere Reise, angetreten bevor die Gefahr zu laufen begonnen hat. Schiff und Fracht: frei. Andere Versicherungen: Gefahr nur, wenn die Veränderung weder vom Versicherten noch in dessen Auftrag oder mit dessen Zustimmung bewirkt ist.

@key 10001702/p813/abs1 -/
def andereReiseVorBeginn (schiffOderFracht : Bool) (veraendert bewirkt : Wertung) : Haftung :=
  match veraendert with
  | .nein => .nichtBetroffen
  | .offen => .offen
  | .ja =>
    if schiffOderFracht then .frei
    else match bewirkt with
      | .ja => .frei
      | .nein => .nichtAusgeschlossen
      | .offen => .offen

/-- § 813 Abs 2: veränderte Reise nach Beginn der Gefahr. Keine Haftung für spätere Unfälle, außer die Veränderung ist nicht vom Versicherten bewirkt oder durch einen Notfall verursacht, der nicht auf einer Gefahr beruht, die der Versicherer nicht zu tragen hat.

@key 10001702/p813/abs2/satz1
@key 10001702/p813/abs2/satz2 -/
def veraendertNachBeginn (veraendert : Wertung) (unfallNachVeraenderung : Bool) (bewirkt notfall notfallAusFremderGefahr : Wertung) :
    Haftung :=
  match veraendert with
  | .nein => .nichtBetroffen
  | .offen => .offen
  | .ja =>
    if !unfallNachVeraenderung then .nichtBetroffen
    else match Wertung.oder bewirkt.nicht (Wertung.und notfall notfallAusFremderGefahr.nicht) with
      | .ja => .haftet
      | .nein => .frei
      | .offen => .offen

/-! ## Gefahränderung (§ 814) -/

/-- Die Fälle des § 814 Abs 1. -/
inductive Fall where
  /-- Ungebührliche Verzögerung des Antritts oder der Vollendung der Reise. -/
  | verzoegerung (ungebuehrlich : Wertung)
  /-- Abweichung von dem der Reise entsprechenden Weg. -/
  | abweichung
  /-- Anlaufen eines Hafens, der nicht als in der Reise begriffen gelten kann. -/
  | fremderHafen
  /-- Andere Vergrößerung oder Veränderung der Gefahr, namentlich eine nicht erfüllte besondere Zusage. -/
  | sonstigeGefahr (vergroessertOderVeraendert : Wertung)
  deriving DecidableEq, Repr

/-- Liegt der Tatbestand des Abs 1 vor? `veranlasst`: vom Versicherten, in seinem Auftrag oder mit seiner Zustimmung (bei der anderen Vergrößerung: vom Versicherten veranlasst). -/
def tatbestand814 (fall : Fall) (veranlasst : Wertung) : Wertung :=
  match fall with
  | .verzoegerung u => Wertung.und veranlasst u
  | .abweichung => veranlasst
  | .fremderHafen => veranlasst
  | .sonstigeGefahr v => Wertung.und veranlasst v

/-- § 814 Abs 2 Z 3: nur für die Abweichung von dem Weg (auch den fremden Hafen), wenn der Schiffer durch das Gebot der Menschlichkeit genötigt war. -/
def menschlichkeit (fall : Fall) (genoetigt : Wertung) : Wertung :=
  match fall with
  | .abweichung | .fremderHafen => genoetigt
  | _ => .nein

/-- Die Umstände der Ausnahmen des Abs 2. -/
structure Ausnahmen where
  /-- Z 1: anzunehmen, dass die Änderung keinen Einfluss auf den späteren Unfall hat üben können. -/
  keinEinfluss : Wertung
  nachGefahrbeginn : Bool
  durchNotfall : Wertung
  notfallAusFremderGefahr : Wertung
  menschlichkeitGenoetigt : Wertung
  deriving DecidableEq, Repr

/-- § 814: Ist der Versicherer für den Unfall befreit? Nur für später sich ereignende Unfälle; nicht, wenn eine Ausnahme des Abs 2 greift.

@key 10001702/p814/abs1
@key 10001702/p814/abs2/satz1
@key 10001702/p814/abs2/z1
@key 10001702/p814/abs2/z2
@key 10001702/p814/abs2/z3 -/
def befreitNach814 (fall : Fall) (veranlasst : Wertung) (unfallSpaeter : Bool) (a : Ausnahmen) : Wertung :=
  let z2 := Wertung.und (Wertung.ofBool a.nachGefahrbeginn)
    (Wertung.und a.durchNotfall a.notfallAusFremderGefahr.nicht)
  let ausnahme := Wertung.oder a.keinEinfluss (Wertung.oder z2 (menschlichkeit fall a.menschlichkeitGenoetigt))
  Wertung.und (Wertung.ofBool unfallSpaeter) (Wertung.und (tatbestand814 fall veranlasst) ausnahme.nicht)

/-! ## Sätze -/

/-- **Befund (§ 812):** Vereinbarung geht vor; sonst sofort, mit Police gegen Auslieferung; Schuldner ist der Versicherungsnehmer. -/
theorem praemie_812 :
    faelligkeit (some ⟨2026, 5, 1⟩) ⟨2026, 1, 1⟩ true none = .vereinbart ⟨2026, 5, 1⟩ ∧
      faelligkeit none ⟨2026, 1, 1⟩ false none = .sofortNach ⟨2026, 1, 1⟩ ∧
      faelligkeit none ⟨2026, 1, 1⟩ true none = .gegenPolice none ∧
      faelligkeit none ⟨2026, 1, 1⟩ true (some ⟨2026, 1, 9⟩) = .gegenPolice (some ⟨2026, 1, 9⟩) ∧
      schuldetPraemie .versicherungsnehmer = .ja ∧ schuldetPraemie .versicherter = .offen := by decide

/-- **Befund (§ 813 Abs 1, 3):** Vor Gefahrbeginn ist der Versicherer bei Schiff und Fracht frei, bei anderen nur bei bewirkter Veränderung. -/
theorem vor_beginn_813 :
    reiseVeraendert .ja .ja = .ja ∧ reiseVeraendert .ja .nein = .nein ∧ reiseVeraendert .nein .ja = .nein ∧
      andereReiseVorBeginn true .ja .nein = .frei ∧ andereReiseVorBeginn false .ja .ja = .frei ∧
      andereReiseVorBeginn false .ja .nein = .nichtAusgeschlossen ∧ andereReiseVorBeginn false .ja .offen = .offen ∧
      andereReiseVorBeginn true .nein .ja = .nichtBetroffen ∧ andereReiseVorBeginn true .offen .ja = .offen := by decide

/-- **Befund (§ 813 Abs 2):** Nach Beginn haftet er für spätere Unfälle nur bei nicht bewirkter Veränderung oder Notfall aus getragener Gefahr. -/
theorem nach_beginn_813 :
    veraendertNachBeginn .ja true .ja .nein .nein = .frei ∧ veraendertNachBeginn .ja true .nein .nein .nein = .haftet ∧
      veraendertNachBeginn .ja true .ja .ja .nein = .haftet ∧ veraendertNachBeginn .ja true .ja .ja .ja = .frei ∧
      veraendertNachBeginn .ja true .ja .ja .offen = .offen ∧ veraendertNachBeginn .ja true .offen .nein .nein = .offen ∧
      veraendertNachBeginn .ja false .ja .nein .nein = .nichtBetroffen ∧
      veraendertNachBeginn .nein true .ja .nein .nein = .nichtBetroffen ∧
      veraendertNachBeginn .offen true .ja .nein .nein = .offen := by decide

/-- Muster: keine Ausnahme. -/
def musterAusnahmen : Ausnahmen := ⟨.nein, true, .nein, .nein, .nein⟩

/-- **Befund (§ 814 Abs 1):** Jeder Fall braucht die Veranlassung, die Verzögerung die Ungebühr; nur für spätere Unfälle. -/
theorem faelle_814 :
    befreitNach814 .abweichung .ja true musterAusnahmen = .ja ∧ befreitNach814 .abweichung .nein true musterAusnahmen = .nein ∧
      befreitNach814 .fremderHafen .ja true musterAusnahmen = .ja ∧
      befreitNach814 (.verzoegerung .nein) .ja true musterAusnahmen = .nein ∧
      befreitNach814 (.verzoegerung .ja) .ja true musterAusnahmen = .ja ∧
      befreitNach814 (.sonstigeGefahr .ja) .ja true musterAusnahmen = .ja ∧
      befreitNach814 (.sonstigeGefahr .nein) .ja true musterAusnahmen = .nein ∧
      befreitNach814 .abweichung .ja false musterAusnahmen = .nein ∧
      befreitNach814 .abweichung .offen true musterAusnahmen = .offen := by decide

/-- **Befund (§ 814 Abs 2):** Die drei Ausnahmen; der Notfall nur nach Gefahrbeginn und nicht aus einer nicht getragenen Gefahr; Menschlichkeit nur bei Abweichung. -/
theorem ausnahmen_814 :
    befreitNach814 .abweichung .ja true { musterAusnahmen with keinEinfluss := .ja } = .nein ∧
      befreitNach814 .abweichung .ja true { musterAusnahmen with durchNotfall := .ja } = .nein ∧
      befreitNach814 .abweichung .ja true { musterAusnahmen with durchNotfall := .ja, notfallAusFremderGefahr := .ja } = .ja ∧
      befreitNach814 .abweichung .ja true { musterAusnahmen with durchNotfall := .ja, nachGefahrbeginn := false } = .ja ∧
      befreitNach814 .abweichung .ja true { musterAusnahmen with menschlichkeitGenoetigt := .ja } = .nein ∧
      befreitNach814 .fremderHafen .ja true { musterAusnahmen with menschlichkeitGenoetigt := .ja } = .nein ∧
      befreitNach814 (.sonstigeGefahr .ja) .ja true { musterAusnahmen with menschlichkeitGenoetigt := .ja } = .ja ∧
      befreitNach814 .abweichung .ja true { musterAusnahmen with keinEinfluss := .offen } = .offen := by decide

end AustrianLawLean.UGB.SeeversicherungPraemieGefahr

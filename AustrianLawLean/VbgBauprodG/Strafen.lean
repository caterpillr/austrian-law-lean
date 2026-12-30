import AustrianLawLean.Grundlagen.Datum

/-!
# Vorarlberger Bauproduktegesetz: Strafbestimmungen (§ 36)

Keine Rechtsauskunft. Siehe README.

Fassung: § 36 (`LVB40044891`), Gesetzesnummer `20000747` (RIS, Landesrecht Vorarlberg), in Kraft seit 25. 2. 2025
(LGBl. Nr. 10/2025). Frühere Fassungen des § 36 (Fassungen LGBl. Nr. 47/2019, 49/2021 und 44/2023 nach der Anmerkung
„*)“) sind nicht gelesen und nicht modelliert: `ergebnis` gibt für Taten vor dem 25. 2. 2025 `nichtGeregelt` aus.

Wortlaut (§ 36):
* Abs 1, Eingang: „Eine Übertretung begeht, sofern die Tat nicht den Tatbestand einer in die Zuständigkeit der ordentlichen
  Gerichte fallenden strafbaren Handlung bildet, wer“ (lit a bis y).
* Abs 2: „Übertretungen nach Abs. 1 lit. o, q und t sind von der Bezirkshauptmannschaft mit einer Geldstrafe bis zu 14.000 Euro,
  sonstige Übertretungen nach Abs. 1 mit Geldstrafen bis zu 50.000 Euro … zu bestrafen.“
* Abs 3: „Übertretungen nach Abs. 1 sind, soweit der dadurch geschaffene rechtswidrige Zustand anhält, Dauerdelikte.“
* Abs 5: Verfall möglich bei lit a bis n, p, r, s, u, v und w.
* Abs 1 lit y: „den in Entscheidungen, ausgenommen Entscheidungen nach § 33, getroffenen Anordnungen …“. § 33 trägt die
  Überschrift „Kosten“ und enthält Bescheide des Instituts (Kostenvorschreibung in Abs 1 Satz 3, weitere in Abs 2 und 3). Welche
  Entscheidungen nach § 33 gemeint sind, rechnet das Modell nicht; das sagt die Eingabe `entscheidungNach33`.

Annahmen: Der Strafrahmen ist eine Höchststrafe („bis zu“); der Wortlaut nennt keinen Mindestbetrag, und das Modell setzt
keinen; `hoechst` liefert nur die Obergrenze. Die Tatzeit ist der Tag, an dem die Tat beginnt (Eingabe). Ob die Tat eine
gerichtlich strafbare Handlung ist und ob eine Anordnung eine Entscheidung nach § 33 ist, sind Tatfragen; sie kommen
als Eingaben. Dauerdelikt: das Modell rechnet nicht, bis wann der Zustand anhält („soweit“ ist Tatfrage).

## Rechtsprechung

Die Suche nach dem Titel „Bauproduktegesetz“ (Vwgh, Lvwg, Vfgh) fand keinen Rechtssatz. Die am 30. 12. 2026 gelaufene Norm- und
Wortsuche fand keine Entscheidung, die § 36 nennt.

## Geltungsbeginn

Die Fassung des § 36 (`LVB40044891`, LGBl. Nr. 10/2025) gilt seit 25. 2. 2025 (Kopf des RIS-Dokuments). § 37 Abs 3 und 4
haben Übergangsregeln nur bis 31. 12. 2013; sie betreffen keine Tat nach 2025. Taten vor dem 25. 2. 2025: `ergebnis` gibt
`nichtGeregelt` aus, ohne die älteren Fassungen zu rechnen.

## Befunde

* Die Höchststrafen sind nach Buchstaben gestaffelt: 14.000 Euro für lit o, q und t, 50.000 Euro für die übrigen Buchstaben
  a bis y (`hoechst_14000_50000`). Lit t (14.000) und lit u (50.000) liegen nebeneinander.
* Verfall ist für die 14.000-Euro-Fälle ausgeschlossen (`verfall_nicht_bei_14000`).
* Lit y nimmt Entscheidungen nach § 33 aus (Wortlaut); welche Entscheidungen das sind, ist Tatfrage (Eingabe).

## Nicht modelliert

* Anwendungsbereich: § 1 Abs 2 und § 4 (§ 5, Teil von lit k, nur für Serienprodukte). Die Pflichten der §§ 17 und 19 bis 21
  gelten nach § 16 Abs 2 nur für Hersteller, Importeure, Lieferanten und Händler mit Sitz in Vorarlberg; `ergebnis` setzt
  voraus, dass der Buchstabe erfüllt ist.
* Lit v verweist auf § 23 Abs 2; das Verbot des Inverkehrbringens steht in § 23 Abs 1. Das Modell rechnet den Rahmen für
  lit v, ohne den Verweis zu deuten.
* Versuch ist strafbar (Abs 6): nur vollendete Taten.
* Wann ein Zustand endet (Dauerdelikt, Abs 3 „soweit“) und die Verjährung; § 31 VStG nicht gerechnet.
* Lit x (Verordnung (EU) 2024/1252, kritische Rohstoffe) im Einzelnen: Tatbestand nur als Buchstabe.
* Lit y: welche Entscheidungen unter § 33 fallen, rechnet das Modell nicht; die Eingabe `entscheidungNach33` ist die Tatfrage.
* Abs 5 (Verfall nur, wenn der Wirtschaftsakteur nicht sicherstellt, dass die Produkte nicht auf den Markt kommen) ist nicht als Bedingung modelliert; `verfallMoeglich` sagt nur, welche Buchstaben erfasst sind.
* Die Strafbarkeit setzt voraus, dass die Tat den Buchstaben erfüllt (Eingabe, nicht geprüft).
* Ersatzfreiheitsstrafe bis sechs Wochen (Abs 2, nur als Text); Strafbemessung (VStG § 19).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 36 Vorarlberger Bauproduktegesetz (Strafrahmen 14.000 und 50.000 Euro, Verfall, Subsidiarität; Fassung ab 25. 2. 2025) | `hoechst_14000_50000`, `verfall_nicht_bei_14000`

namespace AustrianLawLean.VbgBauprodG.Strafen

open AustrianLawLean.Grundlagen (Datum)

/-- Die Buchstaben des Abs 1 (lit a bis y). -/
def litera : List Char :=
  ['a', 'b', 'c', 'd', 'e', 'f', 'g', 'h', 'i', 'j', 'k', 'l', 'm',
   'n', 'o', 'p', 'q', 'r', 's', 't', 'u', 'v', 'w', 'x', 'y']

/-- Höchststrafe in Euro (Abs 2): 14.000 für lit o, q und t, 50.000 für die übrigen Buchstaben von a bis y; `none` sonst. -/
def hoechst (c : Char) : Option Nat :=
  if c ∈ ['o', 'q', 't'] then some 14000
  else if c ∈ litera then some 50000
  else none

/-- Verfall nach Abs 5 (lit a bis n, p, r, s, u, v und w). -/
def verfallLitera : List Char :=
  ['a', 'b', 'c', 'd', 'e', 'f', 'g', 'h', 'i', 'j', 'k', 'l', 'm', 'n',
   'p', 'r', 's', 'u', 'v', 'w']

def verfallMoeglich (c : Char) : Bool := decide (c ∈ verfallLitera)

/-- Abs 3 erfasst alle Übertretungen nach Abs 1 (lit a bis y), „soweit der dadurch geschaffene rechtswidrige Zustand anhält“. Das Modell
    rechnet nicht, wie lange der Zustand anhält; es sagt nur, welche Buchstaben Dauerdelikte sein können. -/
def dauerdelikt (c : Char) : Bool := decide (c ∈ litera)

/-- Inkrafttreten der modellierten Fassung (LGBl. Nr. 10/2025). -/
def inkraft : Datum := ⟨2025, 2, 25⟩

/-- Ergebnis für eine Tat, die am `tatbeginn` anfängt, Buchstabe `c`. -/
inductive Ergebnis where
  /-- Übertretung nach § 36 Abs 1, Höchststrafe in Euro. -/
  | hoechstStrafe (euro : Nat)
  /-- Die Tat bildet den Tatbestand einer gerichtlich strafbaren Handlung (Abs 1, Eingang): keine Übertretung nach § 36. -/
  | gerichtlichStrafbar
  /-- Die Tat betrifft eine Entscheidung nach § 33 (Eingabe), die lit y ausnimmt: keine Strafe nach § 36 Abs 1 lit y. -/
  | nichtNachDieserNorm
  /-- Das Modell sagt nichts: der Buchstabe ist kein Tatbestand des Abs 1, oder die Tat liegt vor dem 25. 2. 2025. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- `gerichtlich` und `entscheidungNach33` sind Tatfragen (Eingaben); `entscheidungNach33` gilt nur für lit y. Der Zeitpunkt
kommt vor der Ausnahme: vor dem 25. 2. 2025 gibt das Modell `nichtGeregelt` aus. -/
def ergebnis (tatbeginn : Datum) (c : Char) (gerichtlich entscheidungNach33 : Bool) : Ergebnis :=
  if Datum.lt tatbeginn inkraft then .nichtGeregelt
  else match hoechst c with
    | some e =>
      if gerichtlich then .gerichtlichStrafbar
      else if (c == 'y') && entscheidungNach33 then .nichtNachDieserNorm
      else .hoechstStrafe e
    | none => .nichtGeregelt

/-! ## Sätze und Beispiele -/

/-- Lit o, q und t: 14.000 Euro; die übrigen Buchstaben von a bis y: 50.000 Euro (Abs 2; Entfaltung der Definition). -/
theorem hoechst_14000_50000 :
    (∀ c ∈ ['o', 'q', 't'], hoechst c = some 14000) ∧
    (∀ c ∈ litera, c ∉ ['o', 'q', 't'] → hoechst c = some 50000) := by
  decide

/-- Lit t (14.000 Euro) und lit u (50.000 Euro) liegen nebeneinander; das Beispiel zeigt den Sprung. -/
theorem beispiel_t_u :
    hoechst 't' = some 14000 ∧ hoechst 'u' = some 50000 := by
  decide

/-- Verfall fällt bei lit o, q und t aus, also bei den 14.000-Euro-Fällen (Entfaltung der Definition). -/
theorem verfall_nicht_bei_14000 :
    ∀ c ∈ ['o', 'q', 't'], verfallMoeglich c = false := by
  decide

/-- Jeder Buchstabe mit Verfallsmöglichkeit (Abs 5) steht in der Liste des Abs 1, auf die Abs 3 (Dauerdelikt) verweist;
nur eine Teillisten-Beziehung, keine rechtliche Folgerung. -/
theorem vlbg_verfall_nur_dauerdelikt :
    ∀ c ∈ verfallLitera, dauerdelikt c = true := by
  decide

/-- Beispiel lit t, Tat im Jahr 2026, keine gerichtliche Strafbarkeit: höchstens 14.000 Euro. -/
theorem beispiel_t_2026 :
    ergebnis ⟨2026, 3, 1⟩ 't' false false = .hoechstStrafe 14000 := by
  decide

/-- Beispiel lit y mit einer Entscheidung nach § 33 (Eingabe), im Jahr 2026: keine Strafe nach § 36 Abs 1 lit y. -/
theorem beispiel_y_33 :
    ergebnis ⟨2026, 3, 1⟩ 'y' false true = .nichtNachDieserNorm := by
  decide

/-- Beispiel gerichtliche Straftat: keine Übertretung nach § 36. -/
theorem beispiel_vlbg_gerichtlich :
    ergebnis ⟨2026, 3, 1⟩ 'u' true false = .gerichtlichStrafbar := by
  decide

/-- Vor dem 25. 2. 2025 sagt das Modell nichts; am 25. 2. 2025 gilt die Fassung. -/
theorem stichtag_2025 :
    ergebnis ⟨2025, 2, 24⟩ 'u' false false = .nichtGeregelt ∧
    ergebnis ⟨2025, 2, 25⟩ 'u' false false = .hoechstStrafe 50000 := by
  decide

end AustrianLawLean.VbgBauprodG.Strafen

import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Vorarlberger Bauproduktegesetz: Strafbestimmungen (§ 36)

Keine Rechtsauskunft. Siehe README.

Fassung: § 36 (`LVB40044891`), Gesetzesnummer `20000747` (RIS, Landesrecht Vorarlberg), in Kraft seit 25. 2. 2025
(LGBl. Nr. 10/2025). Frühere Fassungen des § 36 (Fassungen LGBl. Nr. 47/2019, 49/2021 und 44/2023 nach der Anmerkung
„*)“) sind nicht gelesen und nicht gerechnet: `ergebnis` gibt `offen` aus, wenn die Tat vor dem 25. 2. 2025 endet.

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
keinen; `hoechst` liefert nur die Obergrenze. Maßgeblich ist die Zeit der Tat (VStG § 1 Abs 2), bei einem Dauerdelikt
(Abs 3) das Ende des rechtswidrigen Zustands (VwGH unten); `tatende` ist dieser Tag, bei einer Tat ohne andauernden Zustand
der Tag der Tat, bei noch andauerndem Zustand der Tag, für den gefragt wird. Ein `tatende` vor dem `tatbeginn` ergibt
`offen`. Die Ausnahme für ein zur Zeit der Entscheidung günstigeres Recht rechnet das Modell nicht. Ob die Tat eine
gerichtlich strafbare Handlung ist und ob eine Anordnung eine Entscheidung nach § 33 ist, sind Tatfragen; sie kommen
als Eingaben. Bis wann der Zustand anhält, ist Tatfrage („soweit“, Eingabe `tatende`).

## Rechtsprechung

* **VwGH 96/05/0107** (7. 3. 2000, VwSlg 15360 A/2000, ECLI:AT:VWGH:2000:1996050107.X05): »Für die Frage, wann die Zeit der Tat bzw Begehung der Tat bei einem fortgesetzten Delikt und Dauerdelikt war, ist das Tatende bzw der letzte Teilakt entscheidend« (zum VStG § 1 Abs 2; der Rechtssatz betrifft eine Wiener Bauordnung, nicht dieses Gesetz).

Die Suche nach dem Titel „Bauproduktegesetz“ (Vwgh, Lvwg, Vfgh) fand keinen Rechtssatz. Die am 30. 12. 2026 gelaufene Norm- und
Wortsuche fand keine Entscheidung, die § 36 nennt.

## Geltungsbeginn

Die Fassung des § 36 (`LVB40044891`, LGBl. Nr. 10/2025) gilt seit 25. 2. 2025 (Kopf des RIS-Dokuments). § 37 Abs 3 und 4
haben Übergangsregeln nur bis 31. 12. 2013; sie betreffen keine Tat nach 2025. Endet eine Tat vor dem 25. 2. 2025, gibt
`ergebnis` `offen` aus; die älteren Fassungen werden nicht gerechnet.

## Befunde

* Die Höchststrafen sind nach Buchstaben gestaffelt: 14.000 Euro für lit o, q und t, 50.000 Euro für die übrigen Buchstaben
  a bis y (`hoechst_14000_50000`). Lit t (14.000) und lit u (50.000) liegen nebeneinander.
* Verfall ist für die 14.000-Euro-Fälle ausgeschlossen (`verfall_nicht_bei_14000`).
* Lit y nimmt Entscheidungen nach § 33 aus (Wortlaut); welche Entscheidungen das sind, ist Tatfrage (Eingabe).

## Nicht modelliert

* Anwendungsbereich: § 1 Abs 2 und § 4 (§ 5, Teil von lit k, nur für Serienprodukte). Der 5. Abschnitt (§§ 16 bis 21) gilt nach
  § 16 Abs 2 nur für Hersteller, Importeure, Lieferanten und Händler mit Sitz in Vorarlberg; wen die einzelne Pflicht trifft,
  sagt der jeweilige Paragraph (etwa § 21 nur Hersteller). `ergebnis` setzt voraus, dass der Buchstabe erfüllt ist.
* Lit v verweist auf § 23 Abs 2; das Verbot des Inverkehrbringens steht in § 23 Abs 1. Das Modell rechnet den Rahmen für
  lit v, ohne den Verweis zu deuten.
* Die Strafe für den Versuch (Abs 6) und wann ein Versuch vorliegt (VStG § 8); Verjährung.
* Lit x (Verordnung (EU) 2024/1252, kritische Rohstoffe) im Einzelnen: Tatbestand nur als Buchstabe.
* Lit y: welche Entscheidungen unter § 33 fallen, rechnet das Modell nicht; die Eingabe `entscheidungNach33` ist die Tatfrage.
* Die Strafbarkeit setzt voraus, dass die Tat den Buchstaben erfüllt (Eingabe, nicht geprüft).
* Strafbemessung (VStG § 19).

@nicht-modelliert 20000747/p36/abs1/lita: Tatbestand; ob die Tat den Buchstaben erfüllt, ist eine Tatfrage (Eingabe).
@nicht-modelliert 20000747/p36/abs1/litb: Tatbestand; ob die Tat den Buchstaben erfüllt, ist eine Tatfrage (Eingabe).
@nicht-modelliert 20000747/p36/abs1/litc: Tatbestand; ob die Tat den Buchstaben erfüllt, ist eine Tatfrage (Eingabe).
@nicht-modelliert 20000747/p36/abs1/litd: Tatbestand; ob die Tat den Buchstaben erfüllt, ist eine Tatfrage (Eingabe).
@nicht-modelliert 20000747/p36/abs1/lite: Tatbestand; ob die Tat den Buchstaben erfüllt, ist eine Tatfrage (Eingabe).
@nicht-modelliert 20000747/p36/abs1/litf: Tatbestand; ob die Tat den Buchstaben erfüllt, ist eine Tatfrage (Eingabe).
@nicht-modelliert 20000747/p36/abs1/litg: Tatbestand; ob die Tat den Buchstaben erfüllt, ist eine Tatfrage (Eingabe).
@nicht-modelliert 20000747/p36/abs1/lith: Tatbestand; ob die Tat den Buchstaben erfüllt, ist eine Tatfrage (Eingabe).
@nicht-modelliert 20000747/p36/abs1/liti: Tatbestand; ob die Tat den Buchstaben erfüllt, ist eine Tatfrage (Eingabe).
@nicht-modelliert 20000747/p36/abs1/litj: Tatbestand; ob die Tat den Buchstaben erfüllt, ist eine Tatfrage (Eingabe).
@nicht-modelliert 20000747/p36/abs1/litk: Tatbestand; ob die Tat den Buchstaben erfüllt, ist eine Tatfrage (Eingabe).
@nicht-modelliert 20000747/p36/abs1/litl: Tatbestand; ob die Tat den Buchstaben erfüllt, ist eine Tatfrage (Eingabe).
@nicht-modelliert 20000747/p36/abs1/litm: Tatbestand; ob die Tat den Buchstaben erfüllt, ist eine Tatfrage (Eingabe).
@nicht-modelliert 20000747/p36/abs1/litn: Tatbestand; ob die Tat den Buchstaben erfüllt, ist eine Tatfrage (Eingabe).
@nicht-modelliert 20000747/p36/abs1/lito: Tatbestand; ob die Tat den Buchstaben erfüllt, ist eine Tatfrage (Eingabe).
@nicht-modelliert 20000747/p36/abs1/litp: Tatbestand; ob die Tat den Buchstaben erfüllt, ist eine Tatfrage (Eingabe).
@nicht-modelliert 20000747/p36/abs1/litq: Tatbestand; ob die Tat den Buchstaben erfüllt, ist eine Tatfrage (Eingabe).
@nicht-modelliert 20000747/p36/abs1/litr: Tatbestand; ob die Tat den Buchstaben erfüllt, ist eine Tatfrage (Eingabe).
@nicht-modelliert 20000747/p36/abs1/lits: Tatbestand; ob die Tat den Buchstaben erfüllt, ist eine Tatfrage (Eingabe).
@nicht-modelliert 20000747/p36/abs1/litt: Tatbestand; ob die Tat den Buchstaben erfüllt, ist eine Tatfrage (Eingabe).
@nicht-modelliert 20000747/p36/abs1/litu: Tatbestand; ob die Tat den Buchstaben erfüllt, ist eine Tatfrage (Eingabe).
@nicht-modelliert 20000747/p36/abs1/litv: Tatbestand; ob die Tat den Buchstaben erfüllt, ist eine Tatfrage (Eingabe).
@nicht-modelliert 20000747/p36/abs1/litw: Tatbestand; ob die Tat den Buchstaben erfüllt, ist eine Tatfrage (Eingabe).
@nicht-modelliert 20000747/p36/abs1/litx: Tatbestand; ob die Tat den Buchstaben erfüllt, ist eine Tatfrage (Eingabe).
@nicht-modelliert 20000747/p36/abs4: Zufluss und Verwendung der Geldstrafen; keine Rechtsfolge für die Person, die bestraft wird.
@nicht-modelliert 20000747/p36/abs6/satz2: Anmerkung zu den Änderungen, kein Regelungsinhalt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 36 Vorarlberger Bauproduktegesetz (Strafrahmen 14.000 und 50.000 Euro, Verfall, Subsidiarität; Fassung ab 25. 2. 2025) | `hoechst_14000_50000`, `verfall_nicht_bei_14000`

namespace AustrianLawLean.VbgBauprodG.Strafen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Die Buchstaben des Abs 1 (lit a bis y). -/
def litera : List Char :=
  ['a', 'b', 'c', 'd', 'e', 'f', 'g', 'h', 'i', 'j', 'k', 'l', 'm',
   'n', 'o', 'p', 'q', 'r', 's', 't', 'u', 'v', 'w', 'x', 'y']

/-- Höchststrafe in Euro für lit o, q und t (Abs 2). -/
def hoechstKlein : Nat := 14000

/-- Höchststrafe in Euro für die übrigen Buchstaben (Abs 2). -/
def hoechstRegel : Nat := 50000

/-- Höchststrafe in Euro (Abs 2): 14.000 für lit o, q und t, 50.000 für die übrigen Buchstaben von a bis y; `none` sonst.

@key 20000747/p36/abs2
-/
def hoechst (c : Char) : Option Nat :=
  if c ∈ ['o', 'q', 't'] then some hoechstKlein
  else if c ∈ litera then some hoechstRegel
  else none

/-- Ersatzfreiheitsstrafe bei Uneinbringlichkeit höchstens sechs Wochen (Abs 2). -/
def ersatzfreiheitHoechstWochen : Nat := 6

/-- Die Buchstaben des Abs 5 (lit a bis n, p, r, s, u, v und w). -/
def verfallLitera : List Char :=
  ['a', 'b', 'c', 'd', 'e', 'f', 'g', 'h', 'i', 'j', 'k', 'l', 'm', 'n',
   'p', 'r', 's', 'u', 'v', 'w']

/-- @key 20000747/p36/abs5 -/
def verfallMoeglich (c : Char) : Bool := decide (c ∈ verfallLitera)

/-- Abs 5: Darf das Produkt für verfallen erklärt werden? Nur bei den Buchstaben des Abs 5, nur bei einer Übertretung
    nach § 36 (nicht, wenn die Tat gerichtlich strafbar ist) und nur, wenn der Wirtschaftsakteur nicht sicherstellt, dass das
    Produkt nicht bereitgestellt wird (`sichergestellt`). `ja` heißt: möglich, nicht: geschuldet. -/
def verfall (c : Char) (gerichtlich : Bool) (sichergestellt : Wertung) : Wertung :=
  if gerichtlich || !verfallMoeglich c then .nein else sichergestellt.nicht

/-- Abs 3: Übertretungen nach Abs 1 sind, „soweit der dadurch geschaffene rechtswidrige Zustand anhält“, Dauerdelikte. Ob ein
    solcher Zustand entstanden ist und anhält, ist Tatfrage; die Funktion sagt nur, welche Buchstaben Dauerdelikte sein können.

@key 20000747/p36/abs3
-/
def dauerdeliktMoeglich (c : Char) : Bool := decide (c ∈ litera)

/-- Abs 6 Satz 1: Auch der Versuch ist strafbar.

@key 20000747/p36/abs6/satz1
-/
def versuchStrafbar (c : Char) : Bool := decide (c ∈ litera)

/-- Inkrafttreten der modellierten Fassung (LGBl. Nr. 10/2025). -/
def inkraft : Datum := ⟨2025, 2, 25⟩

/-- Ergebnis für eine Tat, Buchstabe `c`. -/
inductive Ergebnis where
  /-- Übertretung nach § 36 Abs 1, Höchststrafe in Euro. -/
  | hoechstStrafe (euro : Nat)
  /-- Die Tat bildet den Tatbestand einer gerichtlich strafbaren Handlung (Abs 1, Eingang): keine Übertretung nach § 36. -/
  | gerichtlichStrafbar
  /-- Die Tat betrifft eine Entscheidung nach § 33 (Eingabe), die lit y ausnimmt: keine Strafe nach § 36 Abs 1 lit y. -/
  | nichtNachDieserNorm
  /-- Der Buchstabe ist kein Tatbestand des Abs 1. -/
  | keinTatbestand
  /-- Offen: die Tat endet vor der gerechneten Fassung (frühere Fassung nicht gerechnet), oder die Daten sind unmöglich. -/
  | offen
  deriving DecidableEq, Repr

/-- Tat von `tatbeginn` bis `tatende` (Ende des rechtswidrigen Zustands). `gerichtlich` und `entscheidungNach33` sind
Tatfragen (Eingaben); `entscheidungNach33` gilt nur für lit y. Der Zeitpunkt kommt vor der Ausnahme.

@key 20000747/p36/abs1/satz1
@key 20000747/p36/abs1/lity
-/
def ergebnis (tatbeginn tatende : Datum) (c : Char) (gerichtlich entscheidungNach33 : Bool) : Ergebnis :=
  if Datum.lt tatende tatbeginn then .offen
  else if Datum.lt tatende inkraft then .offen
  else match hoechst c with
    | some e =>
      if gerichtlich then .gerichtlichStrafbar
      else if (c == 'y') && entscheidungNach33 then .nichtNachDieserNorm
      else .hoechstStrafe e
    | none => .keinTatbestand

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
    ∀ c ∈ verfallLitera, dauerdeliktMoeglich c = true := by
  decide

/-- Stellt der Wirtschaftsakteur sicher, dass das Produkt nicht bereitgestellt wird, gibt es keinen Verfall. -/
theorem vlbg_kein_verfall_bei_sicherstellung (c : Char) (g : Bool) : verfall c g .ja = .nein := by
  unfold verfall; split <;> rfl

/-- Beispiel lit t, Tat im Jahr 2026, keine gerichtliche Strafbarkeit: höchstens 14.000 Euro. -/
theorem beispiel_t_2026 :
    ergebnis ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ 't' false false = .hoechstStrafe 14000 := by
  decide

/-- Beispiel lit y mit einer Entscheidung nach § 33 (Eingabe), im Jahr 2026: keine Strafe nach § 36 Abs 1 lit y. -/
theorem beispiel_y_33 :
    ergebnis ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ 'y' false true = .nichtNachDieserNorm := by
  decide

/-- Beispiel gerichtliche Straftat: keine Übertretung nach § 36. -/
theorem beispiel_vlbg_gerichtlich :
    ergebnis ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ 'u' true false = .gerichtlichStrafbar := by
  decide

/-- Endet die Tat vor dem 25. 2. 2025, ist es offen; dauert sie am 25. 2. 2025 noch an, gilt die Fassung. -/
theorem stichtag_2025 :
    ergebnis ⟨2025, 2, 24⟩ ⟨2025, 2, 24⟩ 'u' false false = .offen ∧
    ergebnis ⟨2025, 2, 24⟩ ⟨2025, 2, 25⟩ 'u' false false = .hoechstStrafe 50000 := by
  decide

/-- Kein Tatbestand, unmögliche Daten, andere Buchstaben als y mit Eingabe nach § 33. -/
example : ergebnis ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ 'z' false false = .keinTatbestand ∧
    ergebnis ⟨2026, 3, 1⟩ ⟨2026, 2, 28⟩ 'u' false false = .offen ∧
    ergebnis ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ 'u' false true = .hoechstStrafe 50000 := by
  decide

example : ersatzfreiheitHoechstWochen = 6 := rfl

example : verfall 'a' false .nein = .ja ∧ verfall 'a' false .offen = .offen ∧ verfall 'a' true .nein = .nein ∧
    verfall 'o' false .nein = .nein ∧ verfall 'w' false .nein = .ja ∧ verfall 'x' false .nein = .nein := by
  decide

example : versuchStrafbar 'a' = true ∧ versuchStrafbar 'y' = true ∧ versuchStrafbar 'z' = false ∧
    dauerdeliktMoeglich 'z' = false := by
  decide

-- Mutation: `vlbg_verfall_nur_dauerdelikt` vergleicht zwei feste Listen und hat deshalb keinen brechenden Mutanten.
example : dauerdeliktMoeglich 'o' = true ∧ dauerdeliktMoeglich 'x' = true := by decide

end AustrianLawLean.VbgBauprodG.Strafen

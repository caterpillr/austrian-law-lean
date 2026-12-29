import AustrianLawLean.GemeindeOrdnung.Beschluss
import AustrianLawLean.GemeindeOrdnung.Sitzungsfristen

/-!
# Oö. Gemeindeordnung 1990: Wahl des Gemeindevorstands (§§ 25 bis 29)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Oberösterreich, Oö. Gemeindeordnung 1990, Gesetzesnummer `10000288`, abgerufen am 28. Dezember 2026:
§ 25 (`LOO40002353`), § 26 (`LOO40002393`), § 27 (`LOO40002394`), § 28 (`LOO40002395`), alle seit 1. Jänner 2002, und
§ 29 (`LOO40025955`, seit 1. Juli 2025; gelesen auch `LOO40002354`, 2002 bis 30. Juni 2025). Quelle aller Zitate:
Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Zitate:
* **§ 25 Abs 3:** „Kommt bei der ersten Wahl eine absolute Stimmenmehrheit der anwesenden Mitglieder des Gemeinderates nicht
  zustande, so ist eine zweite Wahl vorzunehmen.“
* **§ 25 Abs 6:** „Wurde bei der zweiten Wahl nur ein Wahlvorschlag erstattet und hat sich für diesen keine absolute
  Stimmenmehrheit der anwesenden Mitglieder des Gemeinderates ergeben, so ist eine dritte Wahl durchzuführen.“ „In der dritten
  Wahl entscheidet die relative Mehrheit der abgegebenen gültigen Stimmen.“
* **§ 25 Abs 7:** „so gilt derjenige als gewählt, der auf dem Wahlvorschlag jener Fraktion aufscheint, die über die größere Anzahl
  von Mandaten im Gemeinderat verfügt.“
* **§ 26 Abs 2:** „Jede Fraktion erhält so viele Mandate, wie die Wahlzahl in der Zahl ihrer Mandate im Gemeinderat enthalten ist.
  Gibt die Berechnung unter Zugrundelegung der Mandate der einzelnen Fraktionen im Gemeinderat nicht den Ausschlag, so sind der
  Berechnung die Parteisummen (§ 25 Abs. 4 letzter Satz) zugrunde zu legen.“
* **§ 27 Abs 2:** „Ist nur ein Vizebürgermeister zu wählen, so ist er von den Gemeinderatsmitgliedern der stärksten im
  Gemeinderat vertretenen Fraktion zu wählen.“
* **§ 27 Abs 3:** „Verfügt jedoch die zweitstärkste Fraktion über weniger als ein Sechstel der Mandate im Gemeinderat, so ist der
  zweite Vizebürgermeister von allen Gemeinderatsmitgliedern nach den im § 25 bestimmten Grundsätzen zu wählen.“
* **§ 27 Abs 4:** „Verfügt jedoch die zweitstärkste Fraktion über wenigstens ein Sechstel der Mandate im Gemeinderat, so kommt ihr
  zumindest der dritte Vizebürgermeister zu.“
* **§ 28 Abs 2 und 3:** „Voraussetzung für die Wählbarkeit in den Gemeindevorstand ist überdies die österreichische
  Staatsbürgerschaft.“ „sind auf die Dauer von fünf Jahren seit der Rechtswirksamkeit der Enthebung in einen Gemeindevorstand
  nicht wählbar.“
* **§ 29 Abs 1:** „Wahlvorschläge im Sinne der §§ 25 bis 27 sind nur gültig, wenn sie von der absoluten Mehrheit jener Mitglieder
  des Gemeinderates unterzeichnet sind, die der Fraktion angehören“ „unterzeichnet es mehrere, so sind alle von ihm geleisteten
  Unterschriften ungültig.“
* **§ 29 Abs 2:** „die Anwesenheit von jeweils zwei Drittel der dabei Wahlberechtigten und die absolute Stimmenmehrheit der
  anwesenden Wahlberechtigten erforderlich.“

## Geltungsbeginn

Jede Funktion nimmt den Tag der Wahl und gibt vor dem 1. Jänner 2002 `none`; § 29 Abs 1 bis 5 lauten seither gleich (2025 wurde
nur die Kundmachung in Abs 6 geändert). Ältere Fassungen sind nicht gelesen.

## Lesarten

* **Beschlussfähigkeit.** `nachWahlgang` verlangt sie als Eingabe (§ 50 Abs 1); `stichwahl` setzt sie voraus.
* **Gleichstand nach § 26 Abs 2.** „so sind der Berechnung die Parteisummen … zugrunde zu legen“ lässt zwei Lesarten: die ganze
  Verteilung neu nach den Parteisummen rechnen, oder die Parteisummen nur zwischen den gleich hohen Zahlen entscheiden lassen.
  `vorstandsmandate` gibt das Ergebnis nur, wenn beide übereinstimmen; sonst `offen` (`ooe_parteisummen_lesarten`).
* **Stärke der Fraktionen (§ 27, § 29 Abs 5).** Die Fraktionen werden nach Mandaten, dann nach Parteisummen geordnet übergeben;
  ist die Liste nicht so geordnet oder sind zwei Fraktionen in beidem gleich, ist das Ergebnis `offen` (Los).
* **Ein Sechstel.** „Weniger als ein Sechstel der Mandate“: `6 * m < gesamt`.
* **Fünf Jahre.** Der Tag des fünften Jahrestags der Enthebung bleibt `offen` (die Stelle sagt nicht, ob er noch gesperrt ist).

## Rechtsprechung

Suche im RIS (`Oö. GemO 1990 §25`, `§26`, `§27`, `§28`, `§29`, Vfgh und Vwgh, 28. Dezember 2026): kein Rechtssatz zu diesen
Paragraphen.

## Befunde

* **Ein Gleichstand der Zahlen kann offen bleiben (`ooe_parteisummen_lesarten`).** Die beiden Lesarten des § 26 Abs 2 verteilen
  in manchen Fällen verschieden.
* **Die Hälfte der Fraktion reicht nicht (`ooe_unterschriften_mehrheit`).** Ein Wahlvorschlag braucht mehr als die Hälfte; wer zwei
  Vorschläge unterschreibt, zählt nirgends.

## Nicht modelliert

* § 25 Abs 1 und 2 (Fälle und Einreichung), Abs 4 (Auswahl für die engere Wahl), Abs 8 (ohne gültigen Vorschlag), § 26 Abs 3
  (Wahlvorschlag für die übrigen Mitglieder), § 27 Abs 5, § 28 Abs 1 im Übrigen, § 29 Abs 4, 6 und 7 (Kundmachung, Meldung).
-/

-- Modultabelle: §§ 25 bis 29 Oö. GemO | `ooe_parteisummen_lesarten`, `ooe_unterschriften_mehrheit`

namespace AustrianLawLean.OoeGO.Vorstandswahl

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.GemeindeOrdnung.Beschluss
open AustrianLawLean.GemeindeOrdnung.Sitzungsfristen

/-- Beginn der gelesenen Fassungen. -/
def beginn : Datum := ⟨2002, 1, 1⟩

/-! ## § 25: Wahl des Bürgermeisters durch den Gemeinderat -/

/-- Der nächste Schritt nach einem Wahlgang ohne absolute Mehrheit. -/
inductive Schritt where
  | gewaehlt
  | zweiteWahl
  | engereWahl
  | dritteWahl
  deriving DecidableEq, Repr

/-- § 25 Abs 3 und 6: `stimmen` sind die Stimmen des vorne liegenden Bewerbers, `zweiterWahlgang` sagt, ob es der zweite war,
`einVorschlag`, ob beim zweiten nur ein Wahlvorschlag erstattet wurde. Ein Wahlgang setzt die Beschlussfähigkeit des
Gemeinderats voraus (§ 50 Abs 1, Eingabe, etwa aus `OoeGO.Gemeinderat.beschlussfaehig`); steht sie nicht fest oder fehlt sie,
sagt das Modell nichts (`some none`). -/
def nachWahlgang (stichtag : Datum) (beschlussfaehig : Wertung) (stimmen anwesend : Nat) (zweiterWahlgang einVorschlag : Bool) :
    Option (Option Schritt) :=
  seit beginn stichtag
    (if beschlussfaehig ≠ .ja ∨ anwesend = 0 ∨ anwesend < stimmen then none
     else if anwesend < 2 * stimmen then some .gewaehlt
     else if !zweiterWahlgang then some .zweiteWahl
     else if einVorschlag then some .dritteWahl
     else some .engereWahl)

/-- Ausgang der engeren oder der dritten Wahl zwischen zwei Bewerbern (§ 25 Abs 5 bis 7). -/
inductive Sieger where
  | erster
  | zweiter
  | los
  deriving DecidableEq, Repr

/-- § 25 Abs 5 und 7: mehr Stimmen; bei Gleichstand die Fraktion mit mehr Mandaten, dann die höhere Parteisumme, dann das Los.
`s` sind Stimmen, `m` Gemeinderatsmandate und `p` Parteisummen der beiden Fraktionen. -/
def stichwahl (stichtag : Datum) (s1 s2 m1 m2 p1 p2 : Nat) : Option Sieger :=
  seit beginn stichtag
    (if s2 < s1 then .erster else if s1 < s2 then .zweiter
     else if m2 < m1 then .erster else if m1 < m2 then .zweiter
     else if p2 < p1 then .erster else if p1 < p2 then .zweiter else .los)

/-! ## § 26: Verteilung der Vorstandsmandate -/

/-- Eine Fraktion: Mandate im Gemeinderat und Parteisumme. -/
structure Fraktion where
  mandate : Nat
  stimmen : Nat
  deriving DecidableEq, Repr

/-- Quotient `zahl / teiler` mit Zusatzschlüssel für den Gleichstand. -/
structure Quot where
  zahl : Nat
  teiler : Nat
  neben : Nat
  fraktion : Nat
  deriving Repr

/-- `a` ist mindestens so hoch wie `b`: zuerst die Quotienten, dann der Zusatzschlüssel. -/
def Quot.mindestens (a b : Quot) : Bool :=
  b.zahl * a.teiler < a.zahl * b.teiler || (b.zahl * a.teiler == a.zahl * b.teiler && b.neben ≤ a.neben)

/-- Die Quotienten aller Fraktionen mit positiver Zahl; `zahl` und `neben` wählen die beiden Grundlagen der Rechnung. -/
def quotienten (zahl neben : Fraktion → Nat) (f : List Fraktion) (sitze : Nat) : List Quot :=
  (f.zipIdx.map (fun x => if zahl x.1 = 0 then [] else
    (List.range sitze).map (fun i => Quot.mk (zahl x.1) (i + 1) (neben x.1) x.2))).flatten

/-- D'Hondt: Zahl der Sitze je Fraktion; `none` bei einem Gleichstand an der Grenze oder wenn zu wenige Zahlen da sind. -/
def dhondt (zahl neben : Fraktion → Nat) (f : List Fraktion) (sitze : Nat) : Option (List Nat) :=
  let q := quotienten zahl neben f sitze
  let gewinner := q.filter (fun x => decide ((q.filter (fun y => y.mindestens x && !(x.mindestens y))).length < sitze))
  if sitze = 0 ∨ gewinner.length ≠ sitze then none
  else some ((List.range f.length).map (fun i => (gewinner.filter (fun x => x.fraktion == i)).length))

/-- Die beiden Lesarten des § 26 Abs 2 Satz 6: ganz neu nach Parteisummen rechnen, oder nur den Gleichstand entscheiden. -/
def lesartNeu (f : List Fraktion) (sitze : Nat) : Option (List Nat) :=
  match dhondt Fraktion.mandate (fun _ => 0) f sitze with
  | some v => some v
  | none => dhondt Fraktion.stimmen (fun _ => 0) f sitze

/-- Zweite Lesart: die Parteisummen entscheiden nur zwischen gleich hohen Zahlen. -/
def lesartStichentscheid (f : List Fraktion) (sitze : Nat) : Option (List Nat) :=
  dhondt Fraktion.mandate Fraktion.stimmen f sitze

/-- § 26 Abs 2: Mandate im Gemeindevorstand je Fraktion (Reihenfolge wie übergeben). `some none` heißt offen: die Lesarten
gehen auseinander oder das Los entscheidet. -/
def vorstandsmandate (stichtag : Datum) (f : List Fraktion) (sitze : Nat) : Option (Option (List Nat)) :=
  seit beginn stichtag
    (match lesartNeu f sitze, lesartStichentscheid f sitze with
     | some a, some b => if a = b then some a else none
     | _, _ => none)

/-- § 26 Abs 1: Gehört der Bürgermeister einer anspruchsberechtigten Fraktion an, ist er auf ihre Liste anzurechnen. -/
def nochZuBesetzen (stichtag : Datum) (mandateDerFraktion : Nat) (buergermeisterDerFraktion : Bool) : Option Nat :=
  seit beginn stichtag (mandateDerFraktion - if buergermeisterDerFraktion && decide (0 < mandateDerFraktion) then 1 else 0)

/-! ## § 27: Vizebürgermeister -/

/-- Wer die Vizebürgermeister wählt: je Fraktion eine Zahl, dazu die Zahl der vom ganzen Gemeinderat gewählten. -/
structure Vize where
  jeFraktion : List Nat
  vomGemeinderat : Nat
  deriving DecidableEq, Repr

/-- Sind die Fraktionen nach § 29 Abs 5 absteigend geordnet, ohne Gleichstand in Mandaten und Parteisumme? -/
def geordnet : List Fraktion → Bool
  | a :: b :: r => (b.mandate < a.mandate || (a.mandate == b.mandate && b.stimmen < a.stimmen)) && geordnet (b :: r)
  | _ => true

/-- § 27 Abs 2 bis 4: Verteilung bei einem, zwei oder drei Vizebürgermeistern; `gesamt` ist die Zahl der
Gemeinderatsmandate. `some none`: offen (Los, falsche Reihenfolge) oder eine Zahl, die das Gesetz nicht zulässt (§ 27 kennt ein bis drei; § 24 Abs 2
verlangt bei 31 oder 37 Mandaten mindestens zwei). Ob die Zahl im Übrigen zur Vorstandsgröße passt, prüft
`Vorstand.vizebuergermeisterZulaessig`; hier ist sie vorausgesetzt. -/
def vizebuergermeister (stichtag : Datum) (f : List Fraktion) (gesamt anzahl : Nat) : Option (Option Vize) :=
  seit beginn stichtag
    (if !geordnet f || f.isEmpty || gesamt = 0 || decide (anzahl = 1 ∧ (gesamt = 31 ∨ gesamt = 37)) then none
     else
      let n := f.length
      let zweiteStark := match f[1]? with
        | some z => decide (gesamt ≤ 6 * z.mandate)
        | none => false
      let nurErste := (List.range n).map (fun i => if i = 0 then 1 else 0)
      if anzahl = 1 then some ⟨nurErste, 0⟩
      else if anzahl = 2 then
        if zweiteStark then some ⟨(List.range n).map (fun i => if i ≤ 1 then 1 else 0), 0⟩
        else some ⟨nurErste, 1⟩
      else if anzahl = 3 then
        match lesartNeu f 3, lesartStichentscheid f 3 with
        | some a, some b =>
          if a ≠ b then none
          else if zweiteStark && a[1]? == some 0 then
            some ⟨(a.zipIdx.map (fun x => if x.2 = 0 then x.1 - 1 else if x.2 = 1 then x.1 + 1 else x.1)), 0⟩
          else some ⟨a, 0⟩
        | _, _ => none
      else none)

/-! ## § 28: Wählbarkeit -/

/-- Weg des Vorschlags nach § 28 Abs 1. -/
inductive Weg where
  /-- lit a: eine anspruchsberechtigte Fraktion schlägt eines ihrer Mitglieder vor. -/
  | eigeneFraktion
  /-- lit b: Mitglied einer nicht anspruchsberechtigten Fraktion, bei einer Wahl nach § 26 gemeinsam vorgeschlagen. -/
  | gemeinsam
  /-- § 29 Abs 3 und 4: Das Besetzungsrecht ist auf den ganzen Gemeinderat übergegangen; wählbar sind dann nicht nur die
  Mitglieder der betreffenden Fraktion. -/
  | nachUebergang
  | anders
  deriving DecidableEq, Repr

/-- § 28 Abs 1 bis 3: Ist die Person in den Gemeindevorstand wählbar? `enthoben` ist der Tag der Wirksamkeit einer
Enthebung nach § 61 Abs 4 (vor diesem Tag sperrt sie nicht), `wahlNach26` sagt, ob es eine Wahl nach § 26 ist. -/
def waehlbar (stichtag : Datum) (mitgliedDesGemeinderats oesterreicher : Bool) (weg : Weg) (wahlNach26 : Bool)
    (enthoben : Option Datum) : Option Wertung :=
  seit beginn stichtag
    (let wegOk := match weg with
      | .eigeneFraktion => true
      | .gemeinsam => wahlNach26
      | .nachUebergang => true
      | .anders => false
     let sperre : Wertung := match enthoben with
      | none => .ja
      | some e =>
        if Datum.lt stichtag e then .ja
        else if Datum.lt stichtag (e.plusMonate 60) then .nein
        else if stichtag = e.plusMonate 60 then .offen else .ja
     Wertung.und (Wertung.ofBool (mitgliedDesGemeinderats && oesterreicher && wegOk)) sperre)

/-! ## § 29: Wahlvorschläge und Teilwahlen -/

/-- § 29 Abs 1 letzter Satz: Gezählt werden nur Unterschriften von Mitgliedern, die für diese Stelle in diesem Wahlgang genau
einen Vorschlag unterschrieben haben. Jeder Eintrag ist die Zahl der von einem Mitglied unterschriebenen Vorschläge. -/
def zaehlendeUnterschriften (jeMitglied : List Nat) : Nat := (jeMitglied.filter (· == 1)).length

/-- Mehr als die Hälfte der Fraktion hat gültig unterschrieben (§ 29 Abs 1). -/
def mehrheitUnterschrieben (jeMitglied : List Nat) (fraktionsstaerke : Nat) : Wertung :=
  pruefeZahl (zaehlendeUnterschriften jeMitglied) fraktionsstaerke
    (mehrAlsHaelfte (zaehlendeUnterschriften jeMitglied) fraktionsstaerke)

/-- § 29 Abs 1 Satz 1 und 2: mehr als die Hälfte der vorschlagsberechtigten Fraktion; im Fall des § 28 Abs 1 lit b überdies
mehr als die Hälfte der nicht anspruchsberechtigten Fraktion (`zweite`: ihre Unterschriften und Stärke, sonst `none`). -/
def vorschlagGueltig (stichtag : Datum) (jeMitglied : List Nat) (fraktionsstaerke : Nat)
    (zweite : Option (List Nat × Nat)) : Option Wertung :=
  seit beginn stichtag
    (match zweite with
     | none => mehrheitUnterschrieben jeMitglied fraktionsstaerke
     | some z => Wertung.und (mehrheitUnterschrieben jeMitglied fraktionsstaerke) (mehrheitUnterschrieben z.1 z.2))

/-- § 29 Abs 2: Teilwahl mit zwei Dritteln Anwesenheit und absoluter Mehrheit der anwesenden Wahlberechtigten. -/
def teilwahl (stichtag : Datum) (stimmen anwesend berechtigte : Nat) : Option Wertung :=
  seit beginn stichtag
    (if anwesend < stimmen ∨ berechtigte < anwesend ∨ berechtigte = 0 then .offen
     else Wertung.ofBool (mindestensZweiDrittel anwesend berechtigte && mehrAlsHaelfte stimmen anwesend))

/-- § 29 Abs 3 und 4: Geht das Besetzungsrecht auf den ganzen Gemeinderat über? Nur, wenn die Fraktion allein
vorschlagsberechtigt ist und kein gültiger Vorschlag eingeht oder weniger als zwei Drittel der Wahlberechtigten anwesend sind. -/
def rechtGehtUeber (stichtag : Datum) (alleinVorschlagsberechtigt vorschlagEingebrachtUndGueltig : Bool)
    (anwesend berechtigte : Nat) : Option Wertung :=
  seit beginn stichtag
    (if berechtigte < anwesend ∨ berechtigte = 0 then .offen
     else Wertung.ofBool (alleinVorschlagsberechtigt &&
       (!vorschlagEingebrachtUndGueltig || !mindestensZweiDrittel anwesend berechtigte)))

/-! ## Sätze und Beispiele -/

/-- § 25: absolute Mehrheit der Anwesenden; nach dem zweiten Wahlgang engere oder dritte Wahl. -/
example : nachWahlgang ⟨2027, 1, 1⟩ .ja 13 25 false false = some (some .gewaehlt) ∧
    nachWahlgang ⟨2027, 1, 1⟩ .ja 12 25 false false = some (some .zweiteWahl) ∧
    nachWahlgang ⟨2027, 1, 1⟩ .ja 12 24 true false = some (some .engereWahl) ∧
    nachWahlgang ⟨2027, 1, 1⟩ .ja 12 24 true true = some (some .dritteWahl) ∧
    nachWahlgang ⟨2027, 1, 1⟩ .ja 0 0 true true = some none ∧
    stichwahl ⟨2027, 1, 1⟩ 12 12 10 8 900 1000 = some .erster ∧
    stichwahl ⟨2027, 1, 1⟩ 12 12 9 9 900 1000 = some .zweiter ∧
    stichwahl ⟨2027, 1, 1⟩ 12 12 9 9 900 900 = some .los ∧
    stichwahl ⟨2001, 12, 31⟩ 1 0 1 1 1 1 = none := by decide +kernel

/-- Stimmen alle Anwesenden zu, ist gewählt; ein Vorschlag außerhalb der Wege des § 28 Abs 1 macht nicht wählbar. -/
example : nachWahlgang ⟨2027, 1, 1⟩ .ja 25 25 false false = some (some .gewaehlt) ∧
    waehlbar ⟨2027, 1, 4⟩ true true .anders true none = some .nein := by decide +kernel

/-- § 50 Abs 1: Zwei Stimmen von zwei Anwesenden wählen in einem Gemeinderat mit 37 Mitgliedern niemanden. -/
example : nachWahlgang ⟨2027, 1, 1⟩ .nein 2 2 false false = some none ∧
    nachWahlgang ⟨2027, 1, 1⟩ .offen 2 2 false false = some none := by decide +kernel

/-- § 26: Fraktionen mit 15, 9, 4 und 3 von 31 Sitzen, sieben Vorstandsmandate: nach d'Hondt 4, 2, 1, 0. -/
example : vorstandsmandate ⟨2027, 1, 1⟩ [⟨15, 1⟩, ⟨9, 1⟩, ⟨4, 1⟩, ⟨3, 1⟩] 7 = some (some [4, 2, 1, 0]) ∧
    vorstandsmandate ⟨2027, 1, 1⟩ [⟨19, 1⟩, ⟨18, 1⟩] 9 = some (some [5, 4]) ∧
    vorstandsmandate ⟨2027, 1, 1⟩ [⟨10, 500⟩, ⟨10, 500⟩] 3 = some none ∧
    vorstandsmandate ⟨2027, 1, 1⟩ [⟨10, 600⟩, ⟨5, 300⟩] 3 = some (some [2, 1]) ∧
    vorstandsmandate ⟨2001, 1, 1⟩ [⟨10, 600⟩] 3 = none := by decide +kernel

/-- § 26 Abs 2 Satz 6: Bei 6 und 3 Mandaten stehen für das zweite Vorstandsmandat 6 / 2 und 3 / 1 gleichauf. Die Parteisummen
(1.000 und 501) als Stichentscheid geben 2 und 0; neu nach Parteisummen gerechnet 1 und 1. Darum `offen`. -/
theorem ooe_parteisummen_lesarten :
    lesartStichentscheid [⟨6, 1000⟩, ⟨3, 501⟩] 2 = some [2, 0] ∧
    lesartNeu [⟨6, 1000⟩, ⟨3, 501⟩] 2 = some [1, 1] ∧
    vorstandsmandate ⟨2027, 1, 1⟩ [⟨6, 1000⟩, ⟨3, 501⟩] 2 = some none := by decide +kernel

/-- § 26 Abs 1: Der Bürgermeister belegt einen Platz seiner Fraktion. -/
example : nochZuBesetzen ⟨2027, 1, 1⟩ 4 true = some 3 ∧ nochZuBesetzen ⟨2027, 1, 1⟩ 4 false = some 4 ∧
    nochZuBesetzen ⟨2027, 1, 1⟩ 0 true = some 0 := by decide +kernel

/-- § 27: Ein Vizebürgermeister für die stärkste Fraktion; bei zwei entscheidet ein Sechstel (31 Mandate: 6 reichen, 5 nicht);
bei drei erhält die zweite zumindest den dritten. -/
example : vizebuergermeister ⟨2027, 1, 1⟩ [⟨15, 900⟩, ⟨10, 500⟩] 25 1 = some (some ⟨[1, 0], 0⟩) ∧
    vizebuergermeister ⟨2027, 1, 1⟩ [⟨20, 900⟩, ⟨11, 500⟩] 31 1 = some none ∧
    vizebuergermeister ⟨2027, 1, 1⟩ [⟨25, 900⟩, ⟨6, 500⟩] 31 2 = some (some ⟨[1, 1], 0⟩) ∧
    vizebuergermeister ⟨2027, 1, 1⟩ [⟨26, 900⟩, ⟨5, 500⟩] 31 2 = some (some ⟨[1, 0], 1⟩) ∧
    vizebuergermeister ⟨2027, 1, 1⟩ [⟨30, 900⟩, ⟨7, 500⟩] 37 3 = some (some ⟨[2, 1], 0⟩) ∧
    vizebuergermeister ⟨2027, 1, 1⟩ [⟨20, 900⟩, ⟨11, 500⟩] 31 3 = some (some ⟨[2, 1], 0⟩) ∧
    vizebuergermeister ⟨2027, 1, 1⟩ [⟨31, 900⟩, ⟨6, 500⟩] 37 3 = some (some ⟨[3, 0], 0⟩) ∧
    vizebuergermeister ⟨2027, 1, 1⟩ [⟨11, 500⟩, ⟨20, 900⟩] 31 1 = some none ∧
    vizebuergermeister ⟨2027, 1, 1⟩ [⟨20, 900⟩] 31 4 = some none := by decide +kernel

/-- § 28 Abs 3: Vor der Wirksamkeit der Enthebung besteht die Sperre noch nicht, ab ihr schon. -/
example : waehlbar ⟨2027, 1, 4⟩ true true .eigeneFraktion false (some ⟨2027, 1, 5⟩) = some .ja ∧
    waehlbar ⟨2027, 1, 4⟩ true true .eigeneFraktion false (some ⟨2027, 1, 4⟩) = some .nein := by decide +kernel

/-- § 28: Österreichische Staatsbürgerschaft und Weg; die Sperre von fünf Jahren nach einer Enthebung. -/
example : waehlbar ⟨2027, 1, 4⟩ true true .eigeneFraktion false none = some .ja ∧
    waehlbar ⟨2027, 1, 4⟩ true false .eigeneFraktion false none = some .nein ∧
    waehlbar ⟨2027, 1, 4⟩ true true .gemeinsam true none = some .ja ∧
    waehlbar ⟨2027, 1, 4⟩ true true .nachUebergang false none = some .ja ∧
    waehlbar ⟨2027, 1, 4⟩ true false .nachUebergang false none = some .nein ∧
    waehlbar ⟨2027, 1, 4⟩ true true .gemeinsam false none = some .nein ∧
    waehlbar ⟨2027, 1, 4⟩ true true .eigeneFraktion false (some ⟨2022, 1, 5⟩) = some .nein ∧
    waehlbar ⟨2027, 1, 4⟩ true true .eigeneFraktion false (some ⟨2022, 1, 4⟩) = some .offen ∧
    waehlbar ⟨2027, 1, 5⟩ true true .eigeneFraktion false (some ⟨2022, 1, 4⟩) = some .ja := by decide +kernel

/-- § 29 Abs 1: Von zehn Mitgliedern genügen sechs Unterschriften, fünf nicht; wer zwei Vorschläge unterschreibt, zählt nicht. -/
theorem ooe_unterschriften_mehrheit :
    vorschlagGueltig ⟨2027, 1, 1⟩ (List.replicate 6 1) 10 none = some .ja ∧
    vorschlagGueltig ⟨2027, 1, 1⟩ (List.replicate 5 1) 10 none = some .nein ∧
    vorschlagGueltig ⟨2027, 1, 1⟩ (2 :: List.replicate 5 1) 10 none = some .nein ∧
    vorschlagGueltig ⟨2027, 1, 1⟩ (List.replicate 11 1) 10 none = some .offen ∧
    vorschlagGueltig ⟨2027, 1, 1⟩ (List.replicate 6 1) 10 (some (List.replicate 3 1, 4)) = some .ja ∧
    vorschlagGueltig ⟨2027, 1, 1⟩ (List.replicate 6 1) 10 (some (List.replicate 2 1, 4)) = some .nein := by decide +kernel

/-- § 29 Abs 2 und 3: zwei Drittel Anwesenheit (6 von 9) und absolute Mehrheit der Anwesenden; sonst geht das Recht über. -/
example : teilwahl ⟨2027, 1, 1⟩ 4 6 9 = some .ja ∧ teilwahl ⟨2027, 1, 1⟩ 3 6 9 = some .nein ∧
    teilwahl ⟨2027, 1, 1⟩ 4 5 9 = some .nein ∧
    rechtGehtUeber ⟨2027, 1, 1⟩ true true 6 9 = some .nein ∧ rechtGehtUeber ⟨2027, 1, 1⟩ true true 5 9 = some .ja ∧
    rechtGehtUeber ⟨2027, 1, 1⟩ true false 9 9 = some .ja ∧ rechtGehtUeber ⟨2027, 1, 1⟩ false false 0 9 = some .nein := by
  decide +kernel

end AustrianLawLean.OoeGO.Vorstandswahl

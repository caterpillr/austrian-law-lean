import AustrianLawLean.OoeLBG.Totenbeschau

/-!
# Oö. Leichenbestattungsgesetz 1985: Bestattungspflicht, Anatomie und Aufbahrung

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Oö. Leichenbestattungsgesetz 1985, Gesetzesnummer 10000224, Fassung vom 27. Dezember 2026, CC BY 4.0. § 15
(`LOO40024874`) und § 16 (`LOO40024875`), in Kraft seit 19. April 2024.

**§ 15 Abs 1 Satz 4:** „Die Bewilligung ist zu erteilen, wenn dagegen weder sanitätspolizeiliche Bedenken bestehen, noch die
Pietät verletzt wird.“

**§ 15 Abs 3:** „Die Abgabe der Leiche an ein anatomisches Universitätsinstitut ist unzulässig, wenn 1. der Gemeinde eine
schriftliche Erklärung der verstorbenen Person oder ihrer gesetzlichen Vertreterin bzw. ihres gesetzlichen Vertreters
vorliegt, in der dies ausdrücklich ausgeschlossen wird, 2. dadurch eine allenfalls anzuordnende Obduktion vereitelt würde
oder 3. dagegen sanitätspolizeiliche Bedenken bestehen.“

**§ 16 Abs 1 Satz 5:** „Die Aufbahrung der Leiche im Sterbehaus ist ohne Zustimmung der Totenbeschauerin bzw. des
Totenbeschauers bis längstens 24 Stunden nach dem Eintritt des Todes zulässig.“

## Geltungsbeginn

Beide Paragraphen gelten in dieser Fassung seit 19. April 2024; davor geben die Funktionen `none`.

## Rechnung (Lesarten)

* **§ 16 Abs 1:** ‚bis längstens 24 Stunden‘ in ganzen Stunden; die 24. Stunde ist noch zulässig. Nach Ablauf ist die
  Aufbahrung im Sterbehaus nur mit Zustimmung zulässig.
* **§ 15 Abs 2:** ‚nicht rechtzeitig‘ (Fristen des Abs 1, siehe `OoeLBG.Fristen`) ist Eingabe.

## Rechtsprechung

Abfragen am 27. Dezember 2026: Suchworte ‚Leichenbestattungsgesetz‘ und ‚Bestattungswesengesetz Burgenland‘ bei Vwgh, Justiz und
Vfgh (Rechtssätze; die Treffer des Vfgh betreffen die Steiermark, Wien und das B-VG) und beim Lvwg (Entscheidungstexte: zwei zu
Tirol, eine zu § 33 Bgld. LBwG, siehe `BgldLBG.Anlagen`); nach Norm bei Vwgh und Lvwg zu §§ 10, 15 und 31 Oö. und §§ 11 und
19 Bgld. (ein Treffer, zu § 31 Oö., siehe `OoeLBG.Anlagen`). Zu den hier modellierten Bestimmungen fand sich keine Entscheidung.

## Nicht modelliert

* § 15 Abs 1 Satz 1 und 2 (Fristen: `OoeLBG.Fristen`), Satz 5 (Inhalt der Auflagen der Bewilligung), Abs 2 Satz 3 (Verständigung des anatomischen Instituts), Abs 6 (Bestattungspflicht
  für Tot- und Fehlgeburten, Leichen- und Körperteile; Übergabe an das Bestattungsunternehmen), Abs 4 (Rangfolge der Angehörigen:
  `OoeLBG.Grab.festlegungsberechtigt`).
* § 16 Abs 2 Satz 3 (Bedingungen und Auflagen für religiöse Aufbahrungen).
* Ob Pietät verletzt wird und ob sanitätspolizeiliche oder sonstige ernste Bedenken bestehen: Wertungen.
* Die Verjährung und der Rechtsweg beim Rückgriff (§ 15 Abs 5).
-/

-- Modultabelle: §§ 15, 16 Oö. Leichenbestattungsgesetz 1985 | `bewilligung_ohne_bedenken`, `anatomie_ausgeschlossen`, `sterbehaus_grenze`

namespace AustrianLawLean.OoeLBG.Pflicht

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.OoeLBG.Grab (ab inKraft)

/-- § 15 Abs 1 Satz 3 bis 5: Ist die Bewilligung einer späteren Bestattung zu erteilen? Sie ist zu erteilen, wenn weder
sanitätspolizeiliche Bedenken bestehen noch die Pietät verletzt wird (Satz 4, `ja`). Sonst ist das Ergebnis `offen`: Satz 5
verlangt die Bewilligung mit Auflagen, soweit Gefahren und Pietätsverletzungen so vermieden werden. -/
def spaeteBestattungZuBewilligen (stichtag : Datum) (bedenken pietaetVerletzt : Wertung) : Option Wertung :=
  ab inKraft stichtag (if bedenken == .nein && pietaetVerletzt == .nein then .ja else .offen)

/-- Wer für die Bestattung Sorge trägt (§ 15 Abs 2). -/
inductive Sorge where
  | angehoerige
  /-- Die Gemeinde des Sterbeorts, hilfsweise die der Auffindung. -/
  | gemeinde
  deriving DecidableEq, Repr

/-- § 15 Abs 2: die nächsten Angehörigen; fehlen sie oder kommen sie nicht rechtzeitig nach, die Gemeinde. -/
def sorge (stichtag : Datum) (angehoerigeVorhanden rechtzeitig : Bool) : Option Sorge :=
  ab inKraft stichtag (if angehoerigeVorhanden && rechtzeitig then .angehoerige else .gemeinde)

/-- § 15 Abs 3: Ist die Abgabe an ein anatomisches Universitätsinstitut unzulässig? -/
def anatomieUnzulaessig (stichtag : Datum) (schriftlichAusgeschlossen obduktionVereitelt bedenken : Bool) : Option Bool :=
  ab inKraft stichtag (schriftlichAusgeschlossen || obduktionVereitelt || bedenken)

/-- § 15 Abs 5 Satz 1 und 4: Rückgriff der Gemeinde. -/
inductive Rueckgriff where
  /-- Kein Rückgriff nach diesem Absatz. -/
  | keiner
  /-- Aufforderung; bei Nichtzahlung können die Kosten mit Bescheid vorgeschrieben werden. -/
  | aufforderung
  | bescheid
  deriving DecidableEq, Repr

/-- § 15 Abs 5. `gemeindeHatGesorgt`: die Gemeinde hat nach Abs 2 gesorgt; `pflichtige`: Zahl der nach Abs 4 Verpflichteten. -/
def rueckgriff (stichtag : Datum) (gemeindeHatGesorgt : Bool) (pflichtige : Nat) (nachAufforderungUnbezahlt : Bool) :
    Option Rueckgriff :=
  ab inKraft stichtag <|
    if !gemeindeHatGesorgt || pflichtige == 0 then .keiner
    else if nachAufforderungUnbezahlt then .bescheid
    else .aufforderung

/-- § 15 Abs 5 Satz 2: Mehrere Verpflichtete haften solidarisch. -/
def solidarisch (stichtag : Datum) (pflichtige : Nat) : Option Bool :=
  ab inKraft stichtag (decide (2 ≤ pflichtige))

/-- Der Gegenstand der Bestattungspflicht (§ 15 Abs 6). -/
inductive Gegenstand where
  | leiche
  | totOderFehlgeburt
  | koerperteil
  deriving DecidableEq, Repr

/-- § 15 Abs 7: Darf er in Ordination oder Krankenanstalt hygienisch verwahrt und einer Sammelbestattung zugeführt werden?
`hygienisch`: die Verwahrung ist hygienisch einwandfrei. -/
def sammelbestattungNachVerwahrung (stichtag : Datum) (g : Gegenstand) (imOrdinationsOderAnstaltsbetrieb hygienisch : Bool) :
    Option Bool :=
  ab inKraft stichtag <|
    match g with
    | .leiche => false
    | _ => imOrdinationsOderAnstaltsbetrieb && hygienisch

/-- Wo aufgebahrt werden soll. -/
inductive Ort where
  | leichenhalle
  | sterbehaus
  | sonst
  deriving DecidableEq, Repr

/-- § 16 Abs 1 und 2 mit § 5 Abs 2. `stunden`: seit dem Tod; `zugestimmt`: Zustimmung der Totenbeschauerin oder des
Totenbeschauers (vor der Totenbeschau auch der Ärztin oder des Arztes nach § 5 Abs 1 Z 2) oder, nach Versagung, Entscheidung
des Bürgermeisters auf Antrag, dass keine Bedenken entgegenstehen; `bedenken`: sanitätspolizeiliche oder sonstige ernste
Bedenken; `kirchlich`: Aufbahrung in der Weise, die eine anerkannte Kirche oder Religionsgesellschaft für bestimmte Angehörige
vorschreibt (Abs 2; die Anzeige nach `anzeigeNoetig` kommt dazu). Im Sterbehaus ist die Aufbahrung bis 24 Stunden nach dem Tod
ohne Zustimmung zulässig (Abs 1 Satz 5). Vor der Totenbeschau verlangt § 5 Abs 2 für jede Aufbahrung eine Zustimmung; ob Satz 5
das für die ersten 24 Stunden im Sterbehaus durchbricht, ist `offen`. -/
def aufbahrungZulaessig (stichtag : Datum) (ort : Ort) (stunden : Nat) (beschauErfolgt zugestimmt kirchlich : Bool)
    (bedenken : Wertung) : Option Wertung :=
  ab inKraft stichtag <|
    if ort == .sterbehaus && decide (stunden ≤ 24) then (if beschauErfolgt || zugestimmt then .ja else .offen)
    else if !beschauErfolgt && !zugestimmt then .nein
    else if kirchlich then .ja
    else match ort with
    | .leichenhalle => .ja
    | _ => if zugestimmt then Wertung.nicht bedenken else .nein

/-- § 16 Abs 2 Satz 2: Eine religiös vorgeschriebene Aufbahrung, die nicht nach Abs 1 erfolgt, ist dem Bürgermeister vorher
anzuzeigen. -/
def anzeigeNoetig (stichtag : Datum) (religioeseVorschrift nachAbs1 : Bool) : Option Bool :=
  ab inKraft stichtag (religioeseVorschrift && !nachAbs1)

/-! ## Sätze -/

/-- § 15 Abs 1 Satz 4 bindet: Ohne Bedenken und ohne Pietätsverletzung ist zu bewilligen; bestehen Bedenken, sagt Satz 4
allein nichts (Satz 5: Auflagen). -/
theorem bewilligung_ohne_bedenken (stichtag : Datum) (h : Datum.le inKraft stichtag = true) (p : Wertung) :
    spaeteBestattungZuBewilligen stichtag .nein .nein = some .ja ∧
    spaeteBestattungZuBewilligen stichtag .ja p = some .offen := by
  cases p <;> simp [spaeteBestattungZuBewilligen, ab, h] <;> decide

example : spaeteBestattungZuBewilligen ⟨2026, 1, 1⟩ .ja .offen = some .offen :=
  (bewilligung_ohne_bedenken _ (by decide) _).2

theorem ooe_bewilligung_faelle :
    spaeteBestattungZuBewilligen ⟨2026, 1, 1⟩ .nein .ja = some .offen ∧
    spaeteBestattungZuBewilligen ⟨2026, 1, 1⟩ .nein .offen = some .offen ∧
    spaeteBestattungZuBewilligen ⟨2024, 4, 18⟩ .nein .nein = none := by decide

/-- § 15 Abs 3: Jeder der drei Gründe reicht. -/
theorem anatomie_ausgeschlossen :
    anatomieUnzulaessig ⟨2026, 1, 1⟩ true false false = some true ∧
    anatomieUnzulaessig ⟨2026, 1, 1⟩ false true false = some true ∧
    anatomieUnzulaessig ⟨2026, 1, 1⟩ false false true = some true ∧
    anatomieUnzulaessig ⟨2026, 1, 1⟩ false false false = some false ∧
    anatomieUnzulaessig ⟨2024, 4, 18⟩ true false false = none := by decide

/-- § 15 Abs 2, 5 und 7. -/
theorem sorge_und_rueckgriff :
    sorge ⟨2026, 1, 1⟩ true true = some .angehoerige ∧ sorge ⟨2026, 1, 1⟩ true false = some .gemeinde ∧
    sorge ⟨2026, 1, 1⟩ false true = some .gemeinde ∧
    rueckgriff ⟨2026, 1, 1⟩ true 1 false = some .aufforderung ∧ rueckgriff ⟨2026, 1, 1⟩ true 2 true = some .bescheid ∧
    rueckgriff ⟨2026, 1, 1⟩ false 2 true = some .keiner ∧ rueckgriff ⟨2026, 1, 1⟩ true 0 true = some .keiner ∧
    solidarisch ⟨2026, 1, 1⟩ 2 = some true ∧ solidarisch ⟨2026, 1, 1⟩ 1 = some false ∧
    sammelbestattungNachVerwahrung ⟨2026, 1, 1⟩ .koerperteil true true = some true ∧
    sammelbestattungNachVerwahrung ⟨2026, 1, 1⟩ .totOderFehlgeburt true true = some true ∧
    sammelbestattungNachVerwahrung ⟨2026, 1, 1⟩ .totOderFehlgeburt false true = some false ∧
    sammelbestattungNachVerwahrung ⟨2026, 1, 1⟩ .koerperteil true false = some false ∧
    sammelbestattungNachVerwahrung ⟨2026, 1, 1⟩ .leiche true true = some false := by decide

/-- § 16 Abs 1: im Sterbehaus 24 Stunden ohne Zustimmung, danach nur mit Zustimmung; anderswo immer nur mit Zustimmung. -/
theorem sterbehaus_grenze :
    aufbahrungZulaessig ⟨2026, 1, 1⟩ .sterbehaus 24 true false false .ja = some .ja ∧
    aufbahrungZulaessig ⟨2026, 1, 1⟩ .sterbehaus 25 true false false .nein = some .nein ∧
    aufbahrungZulaessig ⟨2026, 1, 1⟩ .sterbehaus 25 true true false .nein = some .ja ∧
    aufbahrungZulaessig ⟨2026, 1, 1⟩ .sterbehaus 25 true true false .ja = some .nein ∧
    aufbahrungZulaessig ⟨2026, 1, 1⟩ .sterbehaus 25 true true false .offen = some .offen ∧
    aufbahrungZulaessig ⟨2026, 1, 1⟩ .sonst 1 true false false .nein = some .nein ∧
    aufbahrungZulaessig ⟨2026, 1, 1⟩ .sonst 1 true true false .nein = some .ja ∧
    aufbahrungZulaessig ⟨2026, 1, 1⟩ .sterbehaus 24 true true false .ja = some .ja ∧
    aufbahrungZulaessig ⟨2026, 1, 1⟩ .leichenhalle 100 true false false .ja = some .ja ∧
    aufbahrungZulaessig ⟨2026, 1, 1⟩ .leichenhalle 2 false false false .nein = some .nein ∧
    aufbahrungZulaessig ⟨2026, 1, 1⟩ .leichenhalle 2 false true false .nein = some .ja ∧
    aufbahrungZulaessig ⟨2026, 1, 1⟩ .sonst 2 false false true .nein = some .nein ∧
    aufbahrungZulaessig ⟨2026, 1, 1⟩ .sterbehaus 2 false false false .nein = some .offen ∧
    aufbahrungZulaessig ⟨2026, 1, 1⟩ .sonst 30 true false true .nein = some .ja ∧
    anzeigeNoetig ⟨2026, 1, 1⟩ true false = some true ∧ anzeigeNoetig ⟨2026, 1, 1⟩ true true = some false ∧
    anzeigeNoetig ⟨2026, 1, 1⟩ false false = some false := by decide

end AustrianLawLean.OoeLBG.Pflicht

import AustrianLawLean.SchBG.Hoehe
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Schülerbeihilfe: Unterstützung, Rückzahlung, Verjährung und Strafe (§§ 20a, 21 und 23 SchBG)

Fassung: RIS, geltende Fassung am 25. Dezember 2026, Schülerbeihilfengesetz 1983, BGBl. Nr. 455/1983
(Gesetzesnummer `10009531`), Art. II § 20a (`NOR40247495`), § 21 (`NOR12121105`), § 23 (`NOR40019359`). Historisch zum
Vergleich: § 20a (`NOR40087598`), § 23 (`NOR12121107`, Höchststrafe in Schilling).

Zitate:
* **§ 20a Satz 2 SchBG:** „Die außerordentliche Unterstützung soll für ein Schuljahr 112 Euro (Anm. 1) nicht
  unterschreiten und den Grundbetrag der Schulbeihilfe, bei einem Schulbesuch außerhalb des Wohnortes der Eltern die
  Grundbeträge der Schul- und Heimbeihilfe zusammen, nicht überschreiten.“
* **§ 21 Abs 2 SchBG:** „Im Falle eines neuen Beihilfenanspruches ist die Rückzahlungsforderung gegen diesen
  aufzurechnen. Ist eine Aufrechnung nicht möglich oder tunlich, so ist Stundung bis zu einem Jahr zu gewähren oder die
  Rückzahlung in Teilbeträgen zu gestatten.“
* **§ 21 Abs 3 SchBG:** „Die Begünstigungen des Abs. 2 gelten nicht für den Fall der Erschleichung. In diesem Fall
  sind die empfangenen Beträge ab deren Erhalt mit 4 vH zu verzinsen und zwei Wochen nach Rechtskraft des Bescheides zur
  Rückzahlung fällig.“
* **§ 21 Abs 5 SchBG:** „Rückzahlungsansprüche verjähren in drei Jahren. Die Verjährung beginnt mit Ablauf des Jahres,
  in dem die letzte gesetzlich nicht gebührende Beihilfenrate ausbezahlt wurde. Der Lauf der Verjährungsfrist ist
  gehemmt, solange sich der Rückzahlungsverpflichtete im Ausland aufhält.“
* **§ 23 SchBG:** „Wer wissentlich unwahre oder unvollständige Angaben macht und dadurch eine Beihilfe erlangt oder zu
  erlangen sucht und wer hiebei wissentlich Hilfe leistet, macht sich einer Verwaltungsübertretung schuldig und wird mit
  einer Geldstrafe bis zu 2 180 € oder mit Freiheitsstrafe bis zu sechs Wochen bestraft, falls die Tat nicht nach anderen
  Bestimmungen mit strengeren Strafen bedroht ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

§ 21 Abs 4 SchBG führt im RIS-Text den Satz über die Rückzahlung der Beihilfen doppelt („Das gleiche gilt für die
Rückzahlung der Beihilfen.“ nach dem ersten Satz); das Modell liest ihn als Wiederholung ohne eigene Folge.

## Rechtsprechung

* **BVwG 10. 5. 2022, W203 2232967-2** (ECLI:AT:BVWG:2022:W203.2232967.2.00, Verwaltungsgericht): In welchen Fällen eine
  ausgezahlte Heimbeihilfe zurückzuzahlen ist, ist in § 21 abschließend geregelt (`ohne_grund_keine_rueckzahlung`);
  die Rückforderung von 294 Euro nach Abbruch mit Ende des Wintersemesters (`rueckforderung_w203`).
* **BVwG 1. 8. 2024, I413 2296270-1** (ECLI:AT:BVWG:2024:I413.2296270.1.00): Rückforderung von 625 Euro nach
  Abbruch (§ 21 Abs 1 Z 2, § 18 Abs 2).
* **VwGH 6. 5. 1996, 95/10/0195** (ECLI:AT:VWGH:1996:1995100195.X02): Die Haftung der nach § 14 Abs 2
  Einbringenden im Rückzahlungsfall (§ 21 Abs 1 und 4).
* Abfragen vom 25. 12. 2026 (`"SchBeihG 1983 §21"`): VwGH ein Rechtssatz (oben), BVwG fünf Entscheidungen; `§20` und
  `§23` beim VwGH ohne Rechtssatz.

## Befunde

* **Ohne einen der vier Gründe des § 21 Abs 1 gibt es keine Rückforderung (`ohne_grund_keine_rueckzahlung`).**
* **Die Begünstigungen entfallen nur bei Erschleichung, nicht schon, weil die Angaben unwahr waren
  (`begünstigung_ohne_erschleichung`).** Z 1 nennt „veranlaßt oder erschlichen“; Abs 3 nur die Erschleichung.
* **Die Verjährung ist kürzestens drei volle Jahre nach dem Jahr der letzten Rate (`verjaehrung_mindestens`), ein
  Auslandsaufenthalt schiebt sie hinaus (`verjaehrung_hemmung_schiebt`).**

## Geltungsbeginn

§ 21 steht in der Fassung seit 1. September 1985 im RIS; `verjaehrungEnde` gibt für frühere Raten `none`. § 20a: Die
Mindestbeträge je Schuljahr folgen aus § 20a und den Anmerkungen mit den Verordnungen, seit 1. September 2022
(§ 26 Abs 22 Z 1); davor `none`. § 23 lautet seit 1. September 2001 auf Euro (§ 26 Abs 7 Z 2); für frühere Taten
`none` (damals 30 000 S).

## Nicht modelliert

* § 21 Abs 6 (Exekutionstitel, Vertretung durch die Finanzprokuratur).
* Unterbrechung der Verjährung und Hemmungen nach anderen Gesetzen (etwa die COVID-19-Hemmungen 2020).
* Zinsen für angebrochene Jahre (`zinsenCent` rechnet volle Jahre; wie Teiljahre zu rechnen sind, sagt Abs 3 nicht).
* § 23: die Verfolgungs- und Strafbarkeitsverjährung nach § 31 VStG (ein Jahr) und die Konkurrenz mit § 146 StGB
  (nur als Wertung „strenger bedroht“).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 20a, 21 und 23 SchBG, BVwG W203 2232967-2 | `ohne_grund_keine_rueckzahlung`, `verjaehrung_mindestens`, `mindestbetrag_je_schuljahr`

namespace AustrianLawLean.SchBG.Rueckzahlung

open Grundlagen (Datum)
open Grundlagen.Wertung (Wertung)
open SchBG.Hoehe (betraegeFuerSchuljahr)

/-! ## Außerordentliche Unterstützung (§ 20a) -/

/-- Mindestbetrag der Unterstützung in Euro für das Schuljahr, das am 1. September von `j` beginnt (§ 20a mit den
Verordnungen aus der Anmerkung); `none` außerhalb 2022 bis 2026.

@key 10009531/art2p20a -/
def mindestbetrag : Nat → Option Nat
  | 2022 => some 112
  | 2023 => some 118
  | 2024 => some 129
  | 2025 => some 135
  | 2026 => some 139
  | _ => none

/-- § 20a: Höchstbetrag in Euro: der Grundbetrag der Schulbeihilfe, außerhalb des Wohnortes der Eltern mit dem der
Heimbeihilfe. Nur für die Schuljahre mit modellierten Beträgen (2025, 2026), sonst `none`.

@key 10009531/art2p20a -/
def hoechstbetrag (schuljahr : Nat) (auswaerts : Bool) : Option Nat :=
  (betraegeFuerSchuljahr schuljahr).map fun b => if auswaerts then b.grundSchul + b.grundHeim else b.grundSchul

/-- Ob ein Betrag im Rahmen des Soll-Satzes liegt. Ein Anspruch besteht nach § 20a nicht; „nein“ heißt nur, dass
der Betrag außerhalb des Rahmens liegt. `none`, wenn Grenzen für das Schuljahr nicht modelliert sind.

@key 10009531/art2p20a -/
def imRahmen (schuljahr : Nat) (auswaerts : Bool) (euro : Nat) : Option Bool :=
  match mindestbetrag schuljahr, hoechstbetrag schuljahr auswaerts with
  | some min, some max => some (decide (min ≤ euro) && decide (euro ≤ max))
  | _, _ => none

theorem mindestbetrag_je_schuljahr :
    mindestbetrag 2021 = none ∧ mindestbetrag 2022 = some 112 ∧ mindestbetrag 2023 = some 118 ∧
    mindestbetrag 2024 = some 129 ∧ mindestbetrag 2025 = some 135 ∧ mindestbetrag 2026 = some 139 ∧
    mindestbetrag 2027 = none := by decide

/-- **Grenze beidseitig (2026/27):** 138 Euro zu wenig, 139 und 1 895 im Rahmen, 1 896 darüber; auswärts bis
4 210 Euro. -/
theorem rahmen_2026 :
    imRahmen 2026 false 138 = some false ∧ imRahmen 2026 false 139 = some true ∧
    imRahmen 2026 false 1895 = some true ∧ imRahmen 2026 false 1896 = some false ∧
    imRahmen 2026 true 4210 = some true ∧ imRahmen 2026 true 4211 = some false ∧
    imRahmen 2024 false 500 = none := by decide

/-! ## Rückzahlung (§ 21 Abs 1) -/

/-- Der Grund der Rückzahlung. -/
inductive Grund where
  /-- Z 1: Gewährung durch unvollständige oder unwahre Angaben maßgebender Tatsachen veranlasst oder erschlichen. -/
  | unwahreAngaben
  /-- Z 2: Minderungsgrund oder Nichtbestehen eines Anspruches nach § 18 Abs 2. -/
  | minderungOderWegfall
  /-- Z 3: Steuerbescheide nachträglich abgeändert. -/
  | steuerbescheid
  /-- Z 4: nachträglich höhere Unterhaltsleistung (§ 12 Abs 5 Z 2 lit b). -/
  | hoehererUnterhalt
  /-- keiner der vier. -/
  | keiner
  deriving DecidableEq, Repr

/-- § 21 Abs 1: Rückzuzahlender Betrag in Cent. `empfangen` = ausbezahlt, `gebuehrt` = was richtigerweise zustand.
Bei Z 1 ist es die ganze durch die Angaben veranlasste Beihilfe (`empfangen`); bei Z 2 bis 4 das zu viel Empfangene.

@key 10009531/art2p21/abs1 -/
def rueckzahlungCent (g : Grund) (empfangen gebuehrt : Nat) : Nat :=
  match g with
  | .unwahreAngaben => empfangen
  | .minderungOderWegfall | .steuerbescheid | .hoehererUnterhalt => empfangen - gebuehrt
  | .keiner => 0

/-- **Rechtsprechung, BVwG W203 2232967-2** (abschließende Regelung): ohne Grund keine Rückzahlung, auch wenn mehr
empfangen wurde. -/
theorem ohne_grund_keine_rueckzahlung (e g : Nat) : rueckzahlungCent .keiner e g = 0 := rfl

/-- **Satz:** Nie wird mehr zurückverlangt, als empfangen wurde. -/
theorem hoechstens_das_empfangene (r : Grund) (e g : Nat) : rueckzahlungCent r e g ≤ e := by
  cases r <;> simp [rueckzahlungCent] <;> omega

/-- **Rechtsprechung, BVwG W203 2232967-2:** Heimbeihilfe 735 Euro im Schuljahr, Abbruch mit Ende des
Wintersemesters nach sechs Monaten: 294 Euro zurück. -/
theorem rueckforderung_w203 : rueckzahlungCent .minderungOderWegfall 73500 44100 = 29400 := by decide

example : rueckzahlungCent .steuerbescheid 100000 120000 = 0 := by decide
example : rueckzahlungCent .unwahreAngaben 100000 100000 = 100000 := by decide
example : rueckzahlungCent .hoehererUnterhalt 100000 60000 = 40000 := by decide
example : rueckzahlungCent .keiner 100000 0 ≤ 100000 := hoechstens_das_empfangene _ _ _

/-! ## Begünstigungen und Zinsen (§ 21 Abs 2 und 3) -/

/-- Wie die Forderung eingebracht wird. -/
inductive Einbringung where
  /-- Aufrechnung gegen den neuen Anspruch. -/
  | aufrechnung
  /-- Stundung bis zu einem Jahr oder Teilbeträge. -/
  | stundungOderRaten
  /-- Erschleichung: keine Begünstigung, Zinsen und Fälligkeit nach Abs 3. -/
  | ohneBeguenstigung
  /-- von einer Wertung abhängig. -/
  | offen
  deriving DecidableEq, Repr

/-- § 21 Abs 2 und 3. `neuerAnspruch`: es gibt einen neuen Beihilfenanspruch; `aufrechnungTunlich`: Aufrechnung
möglich und tunlich. Ohne neuen Anspruch ist eine Aufrechnung nicht möglich (**Lesart**: dann Stundung oder Raten).

@key 10009531/art2p21/abs2
@key 10009531/art2p21/abs3/satz1 -/
def einbringung (erschlichen : Wertung) (neuerAnspruch : Bool) (aufrechnungTunlich : Wertung) : Einbringung :=
  match erschlichen with
  | .ja => .ohneBeguenstigung
  | .offen => .offen
  | .nein =>
    if !neuerAnspruch then .stundungOderRaten
    else match aufrechnungTunlich with
      | .ja => .aufrechnung
      | .nein => .stundungOderRaten
      | .offen => .offen

/-- **Satz:** Die Begünstigungen entfallen genau bei festgestellter Erschleichung; unwahre Angaben ohne Erschleichung
lassen sie. -/
theorem begünstigung_ohne_erschleichung (e a : Wertung) (n : Bool) :
    einbringung e n a = .ohneBeguenstigung ↔ e = .ja := by
  cases e <;> cases n <;> cases a <;> simp [einbringung]

example : einbringung .nein true .ja = .aufrechnung ∧ einbringung .nein true .nein = .stundungOderRaten ∧
    einbringung .nein false .ja = .stundungOderRaten ∧ einbringung .nein true .offen = .offen ∧
    einbringung .offen false .nein = .offen := by decide

/-- § 21 Abs 3 Satz 2: Zinsen in Cent für volle Jahre ab Erhalt, 4 vH je Jahr, ohne Zinseszins (**Lesart**: „vH“ je
Jahr, der Text nennt keinen Zeitraum); nur bei Erschleichung.

@key 10009531/art2p21/abs3/satz2 -/
def zinsenCent (erschlichen : Bool) (betragCent volleJahre : Nat) : Nat :=
  if erschlichen then betragCent * 4 * volleJahre / 100 else 0

example : zinsenCent true 100000 3 = 12000 ∧ zinsenCent false 100000 3 = 0 ∧ zinsenCent true 100000 0 = 0 := by
  decide

/-- § 21 Abs 3 Satz 2: Fälligkeit bei Erschleichung, zwei Wochen nach Rechtskraft, als Paar: rechnerischer Tag und
Tag nach Verschiebung an freien Tagen (§ 33 Abs 2 AVG); welcher gilt, sagt das Modell nicht (**Lesart**: Zahlungsfrist).

@key 10009531/art2p21/abs3/satz2 -/
def faelligkeit (rechtskraft : Datum) : Datum × Datum :=
  let r := Datum.plusTage rechtskraft 14
  (r, Grundlagen.Fristende.fristendeAvg33 r)

/-- **Beispiele:** Rechtskraft am Montag, 1. Februar 2027: fällig am 15. Februar. Rechtskraft am Samstag, 2. Jänner
2027: rechnerisch Samstag, 16. Jänner, verschoben Montag, 18. Jänner. -/
theorem faelligkeit_beispiele :
    faelligkeit ⟨2027, 2, 1⟩ = (⟨2027, 2, 15⟩, ⟨2027, 2, 15⟩) ∧
    faelligkeit ⟨2027, 1, 2⟩ = (⟨2027, 1, 16⟩, ⟨2027, 1, 18⟩) := by decide +kernel

/-! ## Haftung (§ 21 Abs 4) -/

/-- Die Personen, nach denen § 21 Abs 4 fragt. -/
inductive Haftende where
  | schueler
  /-- nach § 14 Abs 2 Einbringende: die Erziehungsberechtigten eines minderjährigen Schülers. -/
  | einbringendNachPar14Abs2
  /-- wer durch Verletzung der Offenlegungs- und Wahrheitspflicht (§ 15 Abs 4) an der Erschleichung teilgenommen hat. -/
  | teilnehmer
  /-- jemand anderer. -/
  | sonstige
  deriving DecidableEq, Repr

/-- § 21 Abs 1 und 4: Wer nach § 21 zur Rückzahlung haftet, mit dem Schüler zur ungeteilten Hand; die Teilnahme an
der Erschleichung ist eine Wertung.

@key 10009531/art2p21/abs4 -/
def haftet : Haftende → Wertung → Wertung
  | .schueler, _ => .ja
  | .einbringendNachPar14Abs2, _ => .ja
  | .teilnehmer, teilgenommen => teilgenommen
  | .sonstige, _ => .nein

/-- **Satz:** Schüler und Einbringende haften unabhängig von der Wertung zur Teilnahme. -/
theorem schueler_und_eltern_immer (w : Wertung) :
    haftet .schueler w = .ja ∧ haftet .einbringendNachPar14Abs2 w = .ja := ⟨rfl, rfl⟩

example : haftet .teilnehmer .offen = .offen ∧ haftet .sonstige .ja = .nein := by decide

/-! ## Verjährung (§ 21 Abs 5) -/

/-- § 21 Abs 5: letzter Tag der Verjährungsfrist. Sie beginnt mit Ablauf des Jahres der letzten nicht gebührenden
Rate (also mit dem 1. Jänner danach) und dauert drei Jahre; `auslandTage` sind die während des Laufs im Ausland
verbrachten Tage, um die sie sich verlängert. `none` für Raten vor dem 1. September 1985.

@key 10009531/art2p21/abs5 -/
def verjaehrungEnde (letzteRate : Datum) (auslandTage : Nat) : Option Datum :=
  if Datum.lt letzteRate ⟨1985, 9, 1⟩ then none
  else some (Datum.plusTage ⟨letzteRate.jahr + 3, 12, 31⟩ auslandTage)

/-- Ob am Tag `heute` verjährt ist. Nach dem rechnerischen Ende, aber bis zum nächsten Werktag, ist es `offen`
(**Lesart**: ob eine Verjährungsfrist wie in § 903 ABGB auf den Werktag rückt, sagt der Text nicht). -/
def verjaehrt (letzteRate heute : Datum) (auslandTage : Nat) : Option Wertung :=
  (verjaehrungEnde letzteRate auslandTage).map fun ende =>
    if Datum.le heute ende then .nein
    else if Datum.le heute (Grundlagen.Fristende.fristendeAvg33 ende) then .offen
    else .ja

/-- **Grenze beidseitig:** Letzte Rate im Juni 2026: die Frist läuft bis Montag, 31. Dezember 2029; am 1. Jänner
2030 ist sie abgelaufen, verschoben auf den nächsten Werktag wird nichts. Letzte Rate 2025: das Ende ist Sonntag, der
31. Dezember 2028; am Dienstag, 2. Jänner 2029, ist es offen, am Mittwoch verjährt. -/
theorem verjaehrung_beispiele :
    verjaehrt ⟨2026, 6, 15⟩ ⟨2029, 12, 31⟩ 0 = some .nein ∧ verjaehrt ⟨2026, 6, 15⟩ ⟨2030, 1, 1⟩ 0 = some .ja ∧
    verjaehrt ⟨2025, 6, 15⟩ ⟨2028, 12, 31⟩ 0 = some .nein ∧ verjaehrt ⟨2025, 6, 15⟩ ⟨2029, 1, 2⟩ 0 = some .offen ∧
    verjaehrt ⟨2025, 6, 15⟩ ⟨2029, 1, 3⟩ 0 = some .ja ∧ verjaehrt ⟨1985, 8, 31⟩ ⟨1990, 1, 1⟩ 0 = none := by
  decide +kernel

/-- **Beispiel zur Hemmung:** 100 Tage im Ausland verschieben das Ende vom 31. Dezember 2029 auf den 10. April 2030. -/
theorem verjaehrung_hemmung_schiebt :
    verjaehrungEnde ⟨2026, 6, 15⟩ 100 = some ⟨2030, 4, 10⟩ ∧
    verjaehrt ⟨2026, 6, 15⟩ ⟨2030, 4, 10⟩ 100 = some .nein := by decide +kernel

/-- **Satz:** Ohne Auslandsaufenthalt endet die Frist am 31. Dezember des dritten Jahres nach dem Jahr der letzten
Rate, für jede Rate ab September 1985, also mindestens drei volle Jahre nach Ablauf dieses Jahres. -/
theorem verjaehrung_mindestens (r : Datum) (h : Datum.lt r ⟨1985, 9, 1⟩ = false) :
    verjaehrungEnde r 0 = some (Datum.plusTage ⟨r.jahr + 3, 12, 31⟩ 0) := by
  simp [verjaehrungEnde, h]

example : verjaehrungEnde ⟨2026, 1, 1⟩ 0 = some (Datum.plusTage ⟨2029, 12, 31⟩ 0) :=
  verjaehrung_mindestens _ (by decide)

/-! ## Strafe (§ 23) -/

/-- Der Strafrahmen: Geldstrafe bis zu `geldEuro` oder Freiheitsstrafe bis zu `freiheitWochen`. -/
structure Rahmen where
  geldEuro : Nat
  freiheitWochen : Nat
  deriving DecidableEq, Repr

/-- § 23: Strafbarkeit als Verwaltungsübertretung, für den, der die Angaben macht, wie für den, der dabei Hilfe leistet. `wissentlich` und `strengerBedroht` (die Tat ist nach anderen
Bestimmungen mit strengeren Strafen bedroht) sind Wertungen. `none` für Taten vor dem 1. September 2001.

@key 10009531/art2p23 -/
def strafbar (wissentlich strengerBedroht : Wertung) (tat : Datum) : Option Wertung :=
  if Datum.lt tat ⟨2001, 9, 1⟩ then none
  else some (Wertung.und wissentlich (Wertung.nicht strengerBedroht))

/-- Der Rahmen der Strafe, wenn sie zu verhängen ist.

@key 10009531/art2p23 -/
def strafrahmen (tat : Datum) : Option Rahmen :=
  if Datum.lt tat ⟨2001, 9, 1⟩ then none else some ⟨2180, 6⟩

example : strafbar .ja .nein ⟨2026, 10, 1⟩ = some .ja ∧
    strafbar .ja .ja ⟨2026, 10, 1⟩ = some .nein ∧
    strafbar .nein .nein ⟨2026, 10, 1⟩ = some .nein ∧
    strafbar .offen .nein ⟨2026, 10, 1⟩ = some .offen ∧
    strafbar .ja .nein ⟨2001, 8, 31⟩ = none := by decide

/-- **Grenze beidseitig:** am 31. August 2001 nicht modelliert, ab 1. September 2001 bis 2 180 Euro oder sechs Wochen. -/
theorem strafrahmen_grenze :
    strafrahmen ⟨2001, 8, 31⟩ = none ∧ strafrahmen ⟨2001, 9, 1⟩ = some ⟨2180, 6⟩ := by decide

end AustrianLawLean.SchBG.Rueckzahlung

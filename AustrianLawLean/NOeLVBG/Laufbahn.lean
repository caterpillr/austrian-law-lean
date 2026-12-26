import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# NÖ LVBG: Jubiläumsbelohnung und Übernahme in das unkündbare Dienstverhältnis (§§ 54, 57)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Niederösterreich, Landes-Vertragsbedienstetengesetz, Gesetzesnummer 20000667, abgerufen am
25. Dezember 2026. Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. § 54 (`LNO40071300`, seit
30. Jänner 2024), § 57 (`LNO40006160`), § 71 Abs 15 (`LNO40085439`).

Zitate:
* **§ 54 Abs 2**: „Dem Vertragsbediensteten gebührt eine Jubiläumsbelohnung jeweils im Monat November des Jahres, in dem er eine
  Dienstzeit von 25, 30 und von 40 Jahren vollendet. Jene beträgt bei einer Dienstzeit von 25 Jahren 300 v.H., von 30 Jahren 100 v.H.
  und bei einer Dienstzeit von 40 Jahren 300 v.H.“ des Monatsentgeltes samt Zulagen, Kinderzuschuss und eines der Familienbeihilfe
  entsprechenden Betrages.
* **§ 54 Abs 4**: „Die Jubiläumsbelohnung für eine Dienstzeit von 25, 30 und 40 Jahren gebührt schon, wenn der Vertragsbedienstete
  diesen Zeitraum vollendet hat und sein Dienstverhältnis vor November endet.“
* **§ 54 Abs 5**: „Die Jubiläumsbelohnung wird erst ausbezahlt, wenn der Vertragsbedienstete mindestens fünf Jahre beim Land
  Niederösterreich Dienst geleistet hat.“
* **§ 54 Abs 7**: „nach Vollendung einer Dienstzeit von 20 Jahren aus den Gründen des § 60 Abs. 1 lit.d, lit.f, Abs. 2 oder Abs. 3
  endet, gebührt ihm eine Jubiläumsbelohnung wie bei einer Dienstzeit von 25 Jahren, jedoch im Ausmaß von 1/25 pro Dienstjahr.“
* **§ 54 Abs 8**: „Der Vertragsbedienstete verliert den Anspruch auf die Jubiläumsbelohnung, wenn er ohne wichtigen Grund vorzeitig
  austritt oder aus seinem Verschulden entlassen wird.“
* **§ 57 Abs 1**: „Der Vertragsbedienstete ist in ein unkündbares Dienstverhältnis zu übernehmen, wenn a) die Dienstzeit zehn Jahre
  gedauert hat, b) er die für seinen Dienstzweig vorgeschriebene Dienstprüfung erfolgreich abgelegt hat, c) die Dienstbeschreibung für
  die letzten zwei Jahre mindestens auf “Durchschnitt” lautet und d) er für seine Verwendung gesundheitlich geeignet ist.“
* **§ 57 Abs 2**: „Werden die für die Übernahme in das unkündbare Dienstverhältnis gemäß Abs. 1 lit. a geforderten Voraussetzungen in
  der Zeit zwischen 2. Oktober und 1. April (beide Daten einschließlich) erfüllt, so findet die Übernahme am 1. Jänner, sonst am
  1. Juli statt.“

## Für wen

Das NÖ LVBG betrifft ältere Dienstverhältnisse. Am 1. Juli 2006 trat das NÖ Landes-Bedienstetengesetz in Kraft (§ 218 Abs 1
NÖ LBG, `LNO40084496`), das nach seinem § 1 (`LNO40057911`) auch für privatrechtliche Dienstverhältnisse zum Land gilt; wer am 1. Juli
2006 nach dem NÖ LVBG beschäftigt war, kann in das NÖ LBG wechseln (§ 70a Abs 1 LVBG, `LNO40006175`). Ab welchem Eintrittstag von
vornherein das NÖ LBG gilt, sagt keine der gelesenen Bestimmungen; welches Gesetz für ein Dienstverhältnis gilt, ist im Dienstvertrag nachzusehen. Wer mit einer
übernommenen Krankenanstalt zum Land kommt, wird nach § 219 Abs 1 NÖ LBG (`LNO40008139`) Vertragsbediensteter nach dem NÖ LVBG.
Sonderverträge (§ 3) können abweichen. Das Modell prüft nicht, ob das Gesetz auf eine Person anwendbar ist.

## Geltungsbeginn

`jubilaeum` und die Funktionen zu Abs 7 nehmen den Tag der Fälligkeit bzw. des Endes und geben vor dem 30. Jänner 2024 `none`: Die
frühere Fassung des Abs 5 („gebührt erst“) lässt den Anspruch selbst später entstehen. Für Dienstverhältnisse vor dem
1. Juli 2011 (Kundmachung von LGBl. 2300-47 am 20. Juni 2011) rechnet § 71 Abs 15 die Dienstzeit anders; die Dienstjahre sind
Eingabe. `termin` nimmt den Tag, an dem die zehn Jahre erfüllt sind, und gibt vor 2015 `none`; `zuUebernehmen` hat keinen
Stichtag.

## Rechtsprechung

Abgefragt am 25. 12. 2026 mit ‚NÖ LVBG‘ (Justiz sieben, Vwgh zwei Rechtssätze): keiner zu §§ 54 oder 57.

## Befunde

* **Das 30-Jahr-Jubiläum ist ein Drittel der anderen** (`jubilaeum_hoehen`): 300, 100 und 300 v.H.
* **Die anteilige Belohnung nach Abs 7** beträgt bei 20 Dienstjahren vier Fünftel der vollen (`anteil_grenzen`).
* **Der Übernahmetermin ist im Jahr offen.** § 57 Abs 2 nennt den Monat, nicht das Jahr: Nach der Lesart des nächstgelegenen Termins
  liegt er bei Erfüllung im März im abgelaufenen Jänner, nach der des folgenden Termins ein Jahr später (`uebernahme_lesarten`).

## Lesarten

* § 54 Abs 2: Der Grundbetrag ist die Summe aus Bezügen und dem der Familienbeihilfe entsprechenden Betrag (Eingabe).
* § 54 Abs 7: ‚Dienstjahr‘ sind vollendete Jahre; ab 25 Jahren gilt Abs 2 und nicht Abs 7.
* § 57 Abs 1 lit a: zehn Jahre als 120 vollendete Monate (Eingabe in Monaten).

## Nicht modelliert

* § 46 (Umwandlung der Jubiläumsbelohnung in Freistellung) und § 49 Abs 2 (Sonderurlaub kann unberücksichtigt bleiben): Die Jahre
  sind Eingabe.
* § 54 Abs 1 (Anerkennung, Ermessen), Abs 3 (welche Zeiten zählen), Abs 4 Satz 1 und 2 (Anwendung des § 49 Abs 5 DPL 1972), Abs 6
  (durchschnittliches Beschäftigungsausmaß).
* § 57 Abs 1 Satz 2 (welche Zeiten zur Dienstzeit zählen), § 58 (gesundheitlich nicht geeignete Bedienstete).
-/

-- Modultabelle: §§ 54 Abs 2, 5, 7, 8 und 57 NÖ LVBG (Jubiläumsbelohnung, Übernahme) | `jubilaeum_hoehen`, `anteil_grenzen`, `uebernahme_lesarten`, `verlust_abs8`

namespace AustrianLawLean.NOeLVBG.Laufbahn

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Beginn der modellierten Fassung des § 54. -/
def fassungsbeginn54 : Datum := ⟨2024, 1, 30⟩

/-- § 54 Abs 2: Hundertsatz nach der vollendeten Dienstzeit in Jahren; `none` für andere Jahre. -/
def satzProzent (jahre : Nat) : Option Nat :=
  if jahre = 25 then some 300 else if jahre = 30 then some 100 else if jahre = 40 then some 300 else none

/-- 300, 100 und 300 v.H.; dazwischen nichts. -/
theorem jubilaeum_hoehen :
    satzProzent 25 = some 300 ∧ satzProzent 30 = some 100 ∧ satzProzent 40 = some 300 ∧ satzProzent 24 = none ∧
    satzProzent 35 = none := by decide

/-- Angaben zur Auszahlung. -/
structure Stand where
  /-- Vollendete Jahre Dienstzeit, für die das Jubiläum eintritt. -/
  dienstjahre : Nat
  /-- Jahre Dienstleistung beim Land Niederösterreich (Abs 5). -/
  jahreBeimLand : Nat
  /-- Grundbetrag in Cent (Bezüge des November bzw. des letzten Monats samt Familienbeihilfebetrag). -/
  grundCent : Nat
  /-- Ohne wichtigen Grund vorzeitig ausgetreten (Abs 8)? -/
  unbegruendeterAustritt : Wertung
  /-- Aus seinem Verschulden entlassen (Abs 8)? -/
  verschuldeteEntlassung : Wertung

/-- Was gebührt. -/
inductive Ergebnis where
  /-- Betrag in Cent, sofort auszahlbar. -/
  | betrag (cent : Nat)
  /-- Gebührt, wird aber erst nach fünf Jahren beim Land ausbezahlt (Abs 5). -/
  | aufgeschoben (cent : Nat)
  /-- Anspruch verloren (Abs 8). -/
  | verloren
  /-- Kein Jubiläumsjahr. -/
  | keinJubilaeum
  /-- Hängt von einer offenen Wertung ab. -/
  | offen
  deriving DecidableEq, Repr

/-- § 54 Abs 2, 4, 5 und 8 zum Tag der Fälligkeit. Bei 35 bis unter 40 Dienstjahren `offen`: § 54 Abs 4 wendet für die 40-Jahre-Belohnung
§ 49 Abs 5 DPL 1972 sinngemäß an (bei Ende mit Pensionsleistung), das ist nicht modelliert. -/
def jubilaeum (stichtag : Datum) (s : Stand) : Option Ergebnis :=
  if Datum.lt stichtag fassungsbeginn54 then none else
  some <|
    match satzProzent s.dienstjahre with
    | none =>
      if 35 ≤ s.dienstjahre ∧ s.dienstjahre < 40 then
        match Wertung.oder s.unbegruendeterAustritt s.verschuldeteEntlassung with
        | .ja => .verloren
        | _ => .offen
      else .keinJubilaeum
    | some p =>
      match Wertung.oder s.unbegruendeterAustritt s.verschuldeteEntlassung with
      | .ja => .verloren
      | .offen => .offen
      | .nein =>
        if s.jahreBeimLand < 5 then .aufgeschoben (s.grundCent * p / 100) else .betrag (s.grundCent * p / 100)

/-- Beispiel: 25 Dienstjahre, zehn beim Land, Grundbetrag 3 000 Euro. -/
def beispielStand : Stand := ⟨25, 10, 300000, .nein, .nein⟩

/-- 9 000 Euro; mit vier Jahren beim Land aufgeschoben, mit fünf nicht; vor der Fassung `none`. -/
theorem jubilaeum_beispiele :
    jubilaeum ⟨2026, 11, 1⟩ beispielStand = some (.betrag 900000) ∧
    jubilaeum ⟨2026, 11, 1⟩ { beispielStand with jahreBeimLand := 4 } = some (.aufgeschoben 900000) ∧
    jubilaeum ⟨2026, 11, 1⟩ { beispielStand with jahreBeimLand := 5 } = some (.betrag 900000) ∧
    jubilaeum ⟨2026, 11, 1⟩ { beispielStand with dienstjahre := 30 } = some (.betrag 300000) ∧
    jubilaeum ⟨2026, 11, 1⟩ { beispielStand with dienstjahre := 29 } = some .keinJubilaeum ∧
    jubilaeum ⟨2026, 11, 1⟩ { beispielStand with dienstjahre := 37 } = some .offen ∧
    jubilaeum ⟨2026, 11, 1⟩ { beispielStand with dienstjahre := 37, verschuldeteEntlassung := .ja } = some .verloren ∧
    jubilaeum ⟨2023, 11, 1⟩ beispielStand = none := by decide

/-- § 54 Abs 8: Austritt ohne wichtigen Grund oder verschuldete Entlassung kosten den Anspruch, ein offener Grund lässt ihn offen. -/
theorem verlust_abs8 :
    jubilaeum ⟨2026, 11, 1⟩ { beispielStand with unbegruendeterAustritt := .ja } = some .verloren ∧
    jubilaeum ⟨2026, 11, 1⟩ { beispielStand with verschuldeteEntlassung := .ja } = some .verloren ∧
    jubilaeum ⟨2026, 11, 1⟩ { beispielStand with verschuldeteEntlassung := .offen } = some .offen ∧
    jubilaeum ⟨2026, 11, 1⟩ { beispielStand with unbegruendeterAustritt := .offen, verschuldeteEntlassung := .ja } =
      some .verloren := by decide

/-- § 54 Abs 5 und 7: Ende durch § 60 Abs 1 lit d oder f, Abs 2 oder Abs 3 nach 20 Dienstjahren: 1/25 der Belohnung für 25 Jahre
je Dienstjahr, in Cent abgerundet; ausbezahlt wird erst nach fünf Jahren Dienst beim Land (Abs 5, auch für die anteilige
Belohnung; **Lesart**). `none`, wenn Abs 7 nicht gilt (Ende aus anderem Grund, unter 20 Jahren, oder 25 Jahre schon erreicht,
dann gilt Abs 2; **Lesart**) und vor dem Fassungsbeginn. `stichtag` ist der Tag des Endes. -/
def anteilCent (stichtag : Datum) (endegrundAbs7 : Bool) (dienstjahre jahreBeimLand grundCent : Nat) : Option Ergebnis :=
  if Datum.lt stichtag fassungsbeginn54 then none
  else if endegrundAbs7 && decide (20 ≤ dienstjahre) && decide (dienstjahre < 25) then
    some (if jahreBeimLand < 5 then .aufgeschoben (grundCent * 3 * dienstjahre / 25) else .betrag (grundCent * 3 * dienstjahre / 25))
  else none

/-- Bei 20 Jahren vier Fünftel, bei 24 das 24/25-Fache; bei 19, ab 25, bei anderem Grund und vor der Fassung nichts aus Abs 7.
Mit vier Jahren beim Land ist die Auszahlung aufgeschoben, mit fünf nicht. -/
theorem anteil_grenzen :
    anteilCent ⟨2026, 3, 2⟩ true 20 10 300000 = some (.betrag 720000) ∧ anteilCent ⟨2026, 3, 2⟩ true 24 10 300000 = some (.betrag 864000) ∧
    anteilCent ⟨2026, 3, 2⟩ true 20 4 300000 = some (.aufgeschoben 720000) ∧ anteilCent ⟨2026, 3, 2⟩ true 20 5 300000 = some (.betrag 720000) ∧
    anteilCent ⟨2026, 3, 2⟩ true 19 10 300000 = none ∧ anteilCent ⟨2026, 3, 2⟩ true 25 10 300000 = none ∧
    anteilCent ⟨2026, 3, 2⟩ false 22 10 300000 = none ∧ anteilCent ⟨2024, 1, 29⟩ true 22 10 300000 = none ∧
    anteilCent ⟨2024, 1, 30⟩ true 20 10 300000 = some (.betrag 720000) := by decide

/-- Die anteilige Belohnung übersteigt nie die volle. -/
theorem anteil_hoechstens_voll (t : Datum) (j b g c : Nat) (h : anteilCent t true j b g = some (.betrag c)) : c ≤ g * 3 := by
  unfold anteilCent at h
  split at h
  · simp at h
  · split at h
    · rename_i hj
      simp only [Bool.true_and, Bool.and_eq_true, decide_eq_true_eq] at hj
      split at h
      · simp at h
      · simp only [Option.some.injEq, Ergebnis.betrag.injEq] at h
        subst h
        apply Nat.div_le_of_le_mul
        rw [Nat.mul_comm 25]
        exact Nat.mul_le_mul_left _ (by omega)
    · simp at h

example : (720000 : Nat) ≤ 300000 * 3 := anteil_hoechstens_voll ⟨2026, 3, 2⟩ 20 10 300000 720000 (by decide)

/-- § 57 Abs 1: die vier Voraussetzungen. -/
structure Voraussetzungen where
  /-- Vollendete Monate Dienstzeit (lit a). -/
  dienstMonate : Nat
  /-- Vorgeschriebene Dienstprüfung abgelegt, oder keine vorgeschrieben (lit b)? -/
  dienstpruefung : Bool
  /-- Dienstbeschreibung der letzten zwei Jahre mindestens ‚Durchschnitt‘ (lit c)? -/
  beschreibungDurchschnitt : Bool
  /-- Gesundheitlich geeignet (lit d)? -/
  geeignet : Wertung

/-- § 57 Abs 1: Ist zu übernehmen? -/
def zuUebernehmen (v : Voraussetzungen) : Wertung :=
  if v.dienstMonate < 120 || v.dienstpruefung = false || v.beschreibungDurchschnitt = false then .nein else v.geeignet

/-- 119 Monate reichen nicht, 120 schon; bei offener Eignung offen, bei feststehendem Mangel nein. -/
theorem zuUebernehmen_beispiele :
    zuUebernehmen ⟨119, true, true, .ja⟩ = .nein ∧ zuUebernehmen ⟨120, true, true, .ja⟩ = .ja ∧
    zuUebernehmen ⟨120, true, true, .offen⟩ = .offen ∧ zuUebernehmen ⟨120, false, true, .offen⟩ = .nein ∧
    zuUebernehmen ⟨120, true, false, .ja⟩ = .nein := by decide

/-- Liegt der Tag der Erfüllung im Fenster 2. Oktober bis 1. April (Jännertermin)? -/
def jaennerFenster (d : Datum) : Bool :=
  decide (d.monat < 4 ∨ (d.monat = 4 ∧ d.tag ≤ 1) ∨ 10 < d.monat ∨ (d.monat = 10 ∧ 2 ≤ d.tag))

/-- § 57 Abs 2, Lesart ‚nächstgelegener Termin‘: der 1. Jänner bzw. 1. Juli, der höchstens rund drei Monate vom Tag entfernt ist. -/
def terminNaechstgelegen (d : Datum) : Datum :=
  if jaennerFenster d then (if 10 ≤ d.monat then ⟨d.jahr + 1, 1, 1⟩ else ⟨d.jahr, 1, 1⟩) else ⟨d.jahr, 7, 1⟩

/-- § 57 Abs 2, Lesart ‚folgender Termin‘: der erste 1. Jänner bzw. 1. Juli nach dem Tag (am Termin selbst Erfülltes wirkt erst ein
Jahr später). -/
def terminFolgend (d : Datum) : Datum :=
  if jaennerFenster d then ⟨d.jahr + 1, 1, 1⟩
  else if d.monat < 7 then ⟨d.jahr, 7, 1⟩ else ⟨d.jahr + 1, 7, 1⟩

/-- Beide Lesarten; `none` vor 2015. Stimmen sie überein, steht der Termin fest. -/
def termin (erfuellt : Datum) : Option (Datum × Datum) :=
  if erfuellt.jahr < 2015 then none else some (terminNaechstgelegen erfuellt, terminFolgend erfuellt)

/-- Die Grenzen des Fensters und der Unterschied der Lesarten: Erfüllt am 1. April liegt der nächstgelegene Jänner zurück und die
Lesarten gehen auseinander, ebenso am 1. Oktober; am 2. April und am 2. Oktober stimmen sie überein. -/
theorem uebernahme_lesarten :
    termin ⟨2026, 4, 1⟩ = some (⟨2026, 1, 1⟩, ⟨2027, 1, 1⟩) ∧ termin ⟨2026, 4, 2⟩ = some (⟨2026, 7, 1⟩, ⟨2026, 7, 1⟩) ∧
    termin ⟨2026, 10, 1⟩ = some (⟨2026, 7, 1⟩, ⟨2027, 7, 1⟩) ∧ termin ⟨2026, 10, 2⟩ = some (⟨2027, 1, 1⟩, ⟨2027, 1, 1⟩) ∧
    termin ⟨2014, 6, 1⟩ = none := by decide

end AustrianLawLean.NOeLVBG.Laufbahn

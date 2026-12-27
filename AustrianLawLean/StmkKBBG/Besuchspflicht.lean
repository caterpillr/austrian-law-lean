import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.Grundlagen.Fristende

/-!
# Steiermärkisches Kinderbildungs- und -betreuungsgesetz 2019: verpflichtendes Kinderbetreuungsjahr (§§ 10, 36 bis 38)

Keine Rechtsauskunft. Siehe README.

Wortlaut aus dem RIS, Gesetzesnummer 20001503, Fassung ab 14. 9. 2026 (LGBl. Nr. 95/2019, zuletzt geändert durch
LGBl. Nr. 83/2026), abgerufen am 25. 12. 2026, CC BY 4.0. Gekürzte Stellen sind mit „[…]“ markiert.

§ 10, Dokumentnummer LST40036574: „Das Betriebsjahr beginnt am zweiten Montag im September und endet am Sonntag vor dem
zweiten Montag im September des Folgejahres.“

§ 36 Abs 1, Dokumentnummer LST40036585: „Die Eltern (Erziehungsberechtigten) sind verpflichtet, dafür Sorge zu tragen, dass
ihr Kind, das seinen Hauptwohnsitz in der Steiermark hat und das zwischen dem 1. September des Vorjahres und dem 31. August
des laufenden Kalenderjahres das 5. Lebensjahr vollendet, im darauffolgenden Kinderbetreuungsjahr eine der institutionellen
Kinderbildungs- und -betreuungseinrichtungen gemäß Abs. 2 besucht.“

§ 36 Abs 3, Dokumentnummer LST40036585: „[…] Sie sind verpflichtet, bis spätestens 15. März vor Beginn der
Besuchspflicht 1. der Hauptwohnsitzgemeinde des Kindes bekanntzugeben, welche Kinderbildungs- und -betreuungseinrichtung
das Kind besuchen wird, oder 2. bei der Hauptwohnsitzgemeinde einen Antrag auf Zuweisung eines Platzes zu stellen.“

§ 37 Abs 1 Z 1, Dokumentnummer LST40036586: „Ausgenommen von der Verpflichtung zum Besuch einer institutionellen
Kinderbildungs- und -betreuungseinrichtung sind: 1. Kinder, die die Volksschule nach § 7 Schulpflichtgesetz 1985, BGBl.
Nr. 76/1985, vorzeitig besuchen; […]“

§ 37 Abs 3, Dokumentnummer LST40036586: „Um eine Ausnahme gemäß Abs. 1 Z 2 bis 4 in Anspruch zu nehmen, haben die Eltern
(Erziehungsberechtigten) einen Antrag an die für den Hauptwohnsitz des Kindes zuständige Bezirksverwaltungsbehörde zu stellen.
[…] Der Antrag ist bis spätestens 31. Dezember vor Beginn des verpflichtenden Kinderbetreuungsjahres bei der
Hauptwohnsitzgemeinde des Kindes einzubringen […].“

§ 38 Abs 1, Dokumentnummer LST40025115: „Die gemäß § 36 verpflichteten Eltern (Erziehungsberechtigten) haben dafür Sorge zu
tragen, dass ihr Kind die Einrichtung an fünf Tagen pro Woche für insgesamt 20 Stunden besucht.“

## Geltungsbeginn

* § 36 Abs 1 hat seit 14. 9. 2020 denselben Wortlaut wie heute (LST40025113 zum Vergleich). Modelliert wird daher ab diesem
  Stichtag (`fassungAb`); für frühere Stichtage gibt `pflichtZum` `nichtModelliert`.
* § 36 Abs 3 und § 37 Abs 2 lauten seit 14. 9. 2026 „bis spätestens 15. März“. Vorher hieß es „bis spätestens 30. April“
  (§ 36 Abs 3 in LST40025113, gültig vom 14. 9. 2020 bis 13. 9. 2026; § 37 Abs 2 in LST40025114, Fassung vor 14. 9. 2026).
  Das Modell nennt die Frist nach dem Beginnjahr: für Betriebsjahre ab 2027 gilt der 15. März, für 2026 und früher der
  30. April (`bekanntgabeFrist`). Ob die Änderung auch für Betriebsjahre galt, die vor dem 14. 9. 2026 begonnen haben,
  sagt der Änderungsbefehl nicht; Übergangsbestimmungen zu diesem Punkt sind in § 68c und § 69a Abs 11 nicht zu finden
  (§ 68c betrifft Betriebe).
* § 10 (Betriebsjahr) lautet in der Fassung vom 13. 9. 2026 (LST40025087) für den Ganzjahresbetrieb gleich; geändert hat die
  Novelle vor allem die Jahresbetriebe, die nach der Novelle nicht mehr genannt sind.
* § 38 Abs 1 (LST40025115) gilt unverändert seit 14. 9. 2020.

## Rechtsprechung

* **LVwG Steiermark 23. 5. 2022, LVwG 41.25-5860/2022, ECLI:AT:LVWGST:2022:LVwG.41.25.5860.2022** (§ 37 Abs 5, tragend):
  Ein Antrag auf Ausnahme zur häuslichen Erziehung, der nach dem 31. Dezember ohne begründeten Ausnahmefall einlangt, ist
  verspätet; die Zurückweisung wurde bestätigt. Rechtssatz: »Bei einer ausnahmsweise späteren Antragseinbringung iSd § 37
  Abs 5 StKBBG 2019 betreffend die Ausnahme von der Verpflichtung zum Besuch einer institutionellen Kinderbildungs- und
  betreuungseinrichtung muss ein kausaler Zusammenhang zwischen dem Sachverhalt, der einen Ausnahmefall begründen soll, und
  der späteren Antragseinbringung vorliegen.« Das Erkenntnis verlangt außerdem Unvorhersehbarkeit und zitiert § 13 AVG.
* **LVwG Steiermark 7. 11. 2022, LVwG 41.25-7341/2022, ECLI:AT:LVWGST:2022:LVwG.41.25.7341.2022** (Rückerstattung eines
  Elternbeitrags, Nebenpunkt): gibt §§ 36 bis 38 wieder; die vorzeitige Einschulung ist eine Ausnahme von der Besuchspflicht
  nach § 37 Abs 1 Z 1.
* VfGH 5. 10. 2011, G75/11: Individualantrag gegen das verpflichtende Kinderbetreuungsjahr im Vorgängergesetz (§§ 33a ff
  StKBBG alt) als unzulässig zurückgewiesen; keine Entscheidung zu §§ 36 bis 38.

Abgefragt am 25. 12. 2026. Entscheidungstexte: ‚häusliche Erziehung 37 StKBBG‘ (Lvwg) 2 Treffer, Norm „StKBBG 2019 §37“
(Lvwg) 2 Treffer, ‚Kinderbildungs- und -betreuungsgesetz Besuchspflicht‘ Vwgh 0, Vfgh 1 (G75/11). Unter diesen Abfragen ist
keine Entscheidung zum Alter nach § 36 Abs 1.

## Lesart

* **Das Kinderbetreuungsjahr nach dem Fenster.** § 36 Abs 1 nennt das Fenster „zwischen dem 1. September des Vorjahres und dem 31. August des
  laufenden Kalenderjahres“ und das „im darauffolgenden Kinderbetreuungsjahr“. Das Modell liest das laufende Kalenderjahr als das
  Jahr, in dem das Fenster endet; die Pflicht beginnt dann mit dem Betriebsjahr im September dieses Jahres (`fensterJahr`).
  Der Sinn ist der Besuch in dem Jahr, das der Schulpflicht vorangeht. Die Gegenlesart (Beginn ein Jahr später) würde Kinder in die
  Schulzeit verlegen; das Modell folgt ihr nicht.
* **Vollendung des Lebensjahres, offen am 1. September.** Nach der Ablaufregel (`Datum.vollendetBisAblauf`, VwGH 95/08/0240,
  dort zu einem anderen Gesetz) hat ein am 1. September geborenes Kind das 5. Lebensjahr mit Ablauf des 31. August vollendet;
  nach der Gegenlesart erst mit dem Geburtstag (VwGH 2601/77, 84/03/0354, ebenfalls zu anderen Gesetzen, siehe
  `Grundlagen/Lebensalter.lean`). Das Fenster hängt am Tag der Vollendung; `pflicht` gibt dort `offen`
  (wie `OoeKBBG/Kindergartenpflicht.lean`).
* **Umfang als Untergrenze.** „an fünf Tagen pro Woche für insgesamt 20 Stunden“: fünf oder mehr Tage und mindestens 20 Stunden
  erfüllen den Umfang (Lesart, dass mehr Besuch die Pflicht nicht verletzt). Weniger Tage oder Stunden erfüllen ihn nicht;
  mehr als sieben Tage sind unmöglich (`offen`).
* **Antragsfrist 31. Dezember.** Der Antrag geht an die Bezirksverwaltungsbehörde (Einbringung bei der Gemeinde). Das Modell
  liest das Verwaltungsverfahren nach dem AVG; ein freier letzter Tag rückt nach § 33 Abs 2 AVG (`antragsfrist`,
  `Regel.avg33`). Der 31. 12. 2022 ist ein Samstag, das Ende daher Montag, der 2. 1. 2023.
* **Bekanntgabe und Anzeige an die Gemeinde** (§ 36 Abs 3, § 37 Abs 2) sind keine Anträge an eine Behörde in einem
  Verfahren. Ob ein Fristende an einem freien Tag rückt, ist offen; das Modell antwortet zwischen dem genannten Tag und dem
  nächsten Werktag `offen` (`bekanntgabeRechtzeitig`).

## Befunde

* **Am 1. September entscheidet das Gesetz den Beginn nicht.** Ein am 1. 9. 2020 geborenes Kind beginnt je nach Zählweise 2025
  oder 2026; am 31. 8. geboren 2025, am 2. 9. geboren 2026.
* **Zwei Fristen, zwei Fassungen.** Die Bekanntgabefrist der Steiermark ist seit 14. 9. 2026 der 15. März, vorher der
  30. April (`bekanntgabeFrist`). Für das Betriebsjahr 2026 gilt nach dem Modell der 30. April 2026.
* **Die Ausnahme nach § 37 Abs 1 Z 2 bis 6 nimmt das Kind nur mit Bescheid aus** (Abs 3 bis 5); ohne Bescheid bleibt
  die Pflicht. Das Modell führt die Bewilligung als Tatsache (`ausnahmeBewilligt`).

## Nicht modelliert

* § 36 Abs 2 (anerkannte Einrichtungen, Praxiskindergärten), Abs 3 Satz 3 (spätere Antragstellung), § 37 Abs 1 Z 2 bis 6 im
  Einzelnen (Behinderung, Entfernung, Tageseltern mit 20 Wochenstunden, häusliche Erziehung und Sprachförderbedarf).
* § 37 Abs 2 (Anzeige bei vorzeitigem Schulbesuch): die Anzeige ist Pflicht ohne genannte Folge; das Modell macht sie nicht
  zur Voraussetzung (Ordnungsvorschrift).
* § 38 Abs 2 (Fernbleiben, Urlaub bis fünf Wochen, ärztliche Bestätigung) und § 10 Abs 2 (Jahresbetrieb, nicht mehr im Gesetz).
* Schulfreie Tage und Ferien nach § 36 Abs 1 Satz 2 (Schulzeit-Ausführungsgesetz): nicht gezählt.
* Gruppengröße, Personal, Betrieb und Strafrahmen stehen in eigenen Modulen (`StmkKBBG.Gruppen`, `StmkKBBG.Personal`,
  `StmkKBBG.Betrieb`).
* Kosten, Förderung, Folgen eines Verstoßes und Übergangsbestimmungen außer § 68c und § 69a (nur gelesen, nicht angewendet).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 10, 36 bis 38 StKBBG 2019 (Steiermark): Kinderbetreuungsjahr nach dem Fenster 1. 9. bis 31. 8. (Geburt am 1. 9. offen), Umfang fünf Tage mit 20 Stunden, Bekanntgabe 15. März (seit 14. 9. 2026), Antrag 31. Dezember (nach AVG verschoben) | `stmk_pflicht_alle`, `stmk_grenze_31_august`, `frist_wechsel`

namespace AustrianLawLean.StmkKBBG.Besuchspflicht

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)

/-- Die Tatsachen, aus denen § 36 Abs 1 und § 37 die Pflicht ableiten. Jedes Feld ist Pflicht; es gibt bewusst keine
Voreinstellung. -/
structure Kind where
  /-- Hauptwohnsitz in der Steiermark (§ 36 Abs 1). -/
  hauptwohnsitzSteiermark : Bool
  /-- Geburtstag des Kindes. -/
  geburt : Datum
  /-- Vorzeitiger Besuch der Volksschule (§ 37 Abs 1 Z 1; befreit ohne Bescheid). -/
  vorzeitigVolksschule : Bool
  /-- Eine Ausnahme nach § 37 Abs 1 Z 2 bis 6 ist durch Bescheid bewilligt (Abs 3 bis 5). -/
  ausnahmeBewilligt : Bool

/-- Ergebnis der Frage, ob und in welchem Kinderbetreuungsjahr die Pflicht beginnt. -/
inductive Pflicht where
  /-- Keine Pflicht: Hauptwohnsitz fehlt, Ausnahme nach § 37 Abs 1 Z 1 oder bewilligte Ausnahme (feststehend). -/
  | nichtPflichtig
  /-- Die Pflicht beginnt im Betriebsjahr, das im September des Jahres `j` beginnt (Lesart im Kopf). -/
  | beginntIn (j : Nat)
  /-- Die Pflicht beginnt im Jahr `j1` oder `j2` (offen: Geburt am 1. September). -/
  | offen (j1 j2 : Nat)
  /-- Für den Stichtag gilt eine Fassung, die dieses Modell nicht erfasst (vor `fassungAb`). -/
  | nichtModelliert
  deriving DecidableEq, Repr

/-- § 36 Abs 1 („zwischen dem 1. September des Vorjahres und dem 31. August des laufenden Kalenderjahres“): das Jahr `j`,
dessen Fenster `[1. 9. (j-1); 31. 8. j]` den Tag enthält, mit dem das fünfte Lebensjahr vollendet ist (Ablauf des Vortags
des fünften Geburtstags, wie in `Grundlagen/Lebensalter.lean`). Liegt dieser Tag bis einschließlich 31. August, ist das
Fenster sein Jahr, sonst das folgende Jahr. -/
def fensterJahr (geburt : Datum) : Nat :=
  let letzter := Datum.vortag (Datum.geburtstag geburt 5)
  if Datum.le letzter ⟨letzter.jahr, 8, 31⟩ then letzter.jahr else letzter.jahr + 1

/-- Wie `fensterJahr`, aber nach der Gegenlesart zur Vollendung: erst mit dem fünften Geburtstag (Kopf, Lesart). -/
def fensterJahrGeburtstag (geburt : Datum) : Nat :=
  let g5 := Datum.geburtstag geburt 5
  if Datum.le g5 ⟨g5.jahr, 8, 31⟩ then g5.jahr else g5.jahr + 1

/-- Die Pflicht nach § 36 Abs 1 und § 37 (Lesart im Kopf): ein Beginnjahr, wenn beide Zählweisen zur Vollendung übereinstimmen,
sonst `offen`. -/
def pflicht (k : Kind) : Pflicht :=
  if !k.hauptwohnsitzSteiermark || k.vorzeitigVolksschule || k.ausnahmeBewilligt then .nichtPflichtig
  else if fensterJahr k.geburt = fensterJahrGeburtstag k.geburt then .beginntIn (fensterJahr k.geburt)
  else .offen (fensterJahr k.geburt) (fensterJahrGeburtstag k.geburt)

/-- Erste Fassung, die dieses Modell erfasst: § 36 Abs 1 in der Fassung vom 14. 9. 2020 (LST40025113, gleicher Wortlaut wie
heute). Für einen Stichtag davor gibt es keine Aussage des Modells. -/
def fassungAb : Datum := ⟨2020, 9, 14⟩

/-- Die Pflicht am Stichtag `stichtag` (der Tag, an dem die Frage beantwortet wird): vor `fassungAb` und für ein Betriebsjahr
vor 2021 `nichtModelliert`, sonst `pflicht`. -/
def pflichtZum (stichtag : Datum) (k : Kind) : Pflicht :=
  if Datum.lt stichtag fassungAb || fensterJahr k.geburt < 2021 then .nichtModelliert else pflicht k

/-- § 10 Satz 1: der zweite Montag im September des Jahres `j`. Der erste Montag ist `1 + (7 - Wochentag) mod 7` (Montag = 0). -/
def betriebsjahrBeginn (j : Nat) : Datum :=
  let erster := 1 + (7 - Datum.wochentag ⟨j, 9, 1⟩) % 7
  ⟨j, 9, erster + 7⟩

/-- § 38 Abs 1: `tage` Tage mit insgesamt `stunden` Stunden in der Woche. Fünf oder mehr Tage mit mindestens 20 Stunden erfüllen
den Umfang; weniger nicht (Untergrenzen, Kopf). Mehr als sieben Tage sind unmöglich (`offen`). -/
def umfang (tage stunden : Nat) : Wertung :=
  if 7 < tage then .offen else if 5 ≤ tage ∧ 20 ≤ stunden then .ja else .nein

/-- § 36 Abs 3 Satz 2 und § 37 Abs 2: der im Gesetz genannte Kalendertag vor Beginn des Betriebsjahres `j`, ab 2027 der
15. März (Fassung ab 14. 9. 2026), für 2021 bis 2026 der 30. April; für frühere Betriebsjahre `none` (nicht verglichen). Ob
er an einem freien Tag rückt: `bekanntgabeRechtzeitig`. -/
def bekanntgabeFrist (j : Nat) : Option Datum :=
  if j < 2021 then none else if j ≤ 2026 then some ⟨j, 4, 30⟩ else some ⟨j, 3, 15⟩

/-- § 36 Abs 3 und § 37 Abs 2: Ist eine Bekanntgabe oder Anzeige am Tag `eingang` für das Betriebsjahr `j` rechtzeitig (ohne den
späteren Antrag in begründeten Fällen)? `ja` bis zum genannten Tag, `nein` nach dem nächsten Werktag, dazwischen `offen`
(Kopf, Lesart); vor 2021 `offen`. -/
def bekanntgabeRechtzeitig (eingang : Datum) (j : Nat) : Wertung :=
  match bekanntgabeFrist j with
  | none => .offen
  | some d => rechtzeitigMitOderOhneVerschiebung d eingang

/-- § 37 Abs 3 bis 5: Antrag „bis spätestens 31. Dezember vor Beginn des verpflichtenden Kinderbetreuungsjahres“, an einem freien
Tag nach § 33 Abs 2 AVG auf den nächsten Werktag verschoben (**Lesart**, Kopf). -/
def antragsfrist (j : Nat) : Datum :=
  Grundlagen.Fristende.fristendeAvg33 ⟨j - 1, 12, 31⟩

/-! ## Muster -/

/-- Muster: am 1. September 2020 geboren, Hauptwohnsitz in der Steiermark, keine Ausnahme. Ein Muster, keine Feststellung
über ein reales Kind. -/
def musterKind : Kind :=
  ⟨true, ⟨2020, 9, 1⟩, false, false⟩

/-! ## Für alle Geburtstage -/

/-- Hilfssatz: Vortag des fünften Geburtstags eines gültigen Geburtsdatums. -/
private theorem stmk_vortag_fuenfter (g : Datum) (hg : g.gueltig = true) :
    Datum.vortag (Datum.geburtstag g 5) =
      if g.tag = 1 then
        (if 1 < g.monat then ⟨g.jahr + 5, g.monat - 1, Datum.tageImMonat (g.jahr + 5) (g.monat - 1)⟩
         else ⟨g.jahr + 4, 12, 31⟩)
      else ⟨g.jahr + 5, g.monat, min g.tag (Datum.tageImMonat (g.jahr + 5) g.monat) - 1⟩ := by
  simp only [Datum.gueltig, Bool.and_eq_true, decide_eq_true_eq] at hg
  have h28 : 28 ≤ Datum.tageImMonat (g.jahr + 5) g.monat := by
    have h1 : 1 ≤ g.monat := hg.1.1.1
    have h2 : g.monat ≤ 12 := hg.1.1.2
    have : g.monat = 1 ∨ g.monat = 2 ∨ g.monat = 3 ∨ g.monat = 4 ∨ g.monat = 5 ∨ g.monat = 6 ∨ g.monat = 7 ∨
        g.monat = 8 ∨ g.monat = 9 ∨ g.monat = 10 ∨ g.monat = 11 ∨ g.monat = 12 := by omega
    rcases this with h | h | h | h | h | h | h | h | h | h | h | h <;> rw [h] <;> simp only [Datum.tageImMonat] <;>
      (try split) <;> omega
  have ht : 1 ≤ g.tag := hg.1.2
  unfold Datum.vortag Datum.geburtstag
  by_cases h1 : g.tag = 1
  · have hm : min g.tag (Datum.tageImMonat (g.jahr + 5) g.monat) = 1 := by omega
    have hm' : min 1 (Datum.tageImMonat (g.jahr + 5) g.monat) = 1 := by omega
    simp [h1, hm']
  · have hm : 1 < min g.tag (Datum.tageImMonat (g.jahr + 5) g.monat) := by omega
    simp [h1, hm]

/-- Für jedes gültige Geburtsdatum: Wer bis zum 1. September geboren ist, fällt in das fünfte Jahr nach dem Geburtsjahr, wer ab
dem 2. September geboren ist, in das sechste (§ 36 Abs 1, Lesart im Kopf). -/
theorem fensterJahr_alle (g : Datum) (hg : g.gueltig = true) :
    fensterJahr g = if g.monat ≤ 8 ∨ (g.monat = 9 ∧ g.tag = 1) then g.jahr + 5 else g.jahr + 6 := by
  have hm : 1 ≤ g.monat ∧ g.monat ≤ 12 := by
    simp only [Datum.gueltig, Bool.and_eq_true, decide_eq_true_eq] at hg; omega
  unfold fensterJahr
  rw [stmk_vortag_fuenfter g hg]
  by_cases h1 : g.tag = 1
  · by_cases h2 : 1 < g.monat
    · simp only [ite_eq_left h1, ite_eq_left h2, Datum.le, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq, Nat.lt_irrefl, true_and, false_or]
      have h31 : Datum.tageImMonat (g.jahr + 5) (g.monat - 1) ≤ 31 := by
        unfold Datum.tageImMonat; split <;> (repeat' split) <;> omega
      (repeat' split) <;> omega
    · simp only [ite_eq_left h1, ite_eq_right h2, Datum.le, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq, Nat.lt_irrefl, true_and, false_or]
      (repeat' split) <;> omega
  · simp only [ite_eq_right h1, Datum.le, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq, Nat.lt_irrefl, true_and, false_or]
    have h31 : Datum.tageImMonat (g.jahr + 5) g.monat ≤ 31 := by
      unfold Datum.tageImMonat; split <;> (repeat' split) <;> omega
    have ht : 1 ≤ g.tag := by
      simp only [Datum.gueltig, Bool.and_eq_true, decide_eq_true_eq] at hg; omega
    (repeat' split) <;> omega

/-- Gegenlesart zur Vollendung für jedes Geburtsdatum: Wer bis zum 31. August geboren ist, fällt in das fünfte Jahr
nach dem Geburtsjahr, sonst in das sechste. -/
theorem fensterJahrGeburtstag_alle (g : Datum) :
    fensterJahrGeburtstag g = if g.monat ≤ 8 then g.jahr + 5 else g.jahr + 6 := by
  have h31 : Datum.tageImMonat (g.jahr + 5) g.monat ≤ 31 := by
    unfold Datum.tageImMonat; split <;> (repeat' split) <;> omega
  have hm : min g.tag (Datum.tageImMonat (g.jahr + 5) g.monat) ≤ 31 := by omega
  unfold fensterJahrGeburtstag Datum.geburtstag
  simp only [Datum.le, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq, Nat.lt_irrefl, true_and, false_or]
  (repeat' split) <;> omega

/-- **Für jedes gültige Geburtsdatum eines nicht ausgenommenen Kindes mit Hauptwohnsitz in der Steiermark:** nur bei Geburt am
1. September ist das Beginnjahr offen. -/
theorem stmk_pflicht_alle (g : Datum) (hg : g.gueltig = true) :
    pflicht ⟨true, g, false, false⟩ =
      if g.monat = 9 ∧ g.tag = 1 then .offen (g.jahr + 5) (g.jahr + 6)
      else .beginntIn (if g.monat ≤ 8 then g.jahr + 5 else g.jahr + 6) := by
  have h1 := fensterJahr_alle g hg
  have h2 := fensterJahrGeburtstag_alle g
  simp only [pflicht, h1, h2, Bool.not_true, Bool.or_self, Bool.false_eq_true, ↓reduceIte]
  by_cases h9 : g.monat = 9 ∧ g.tag = 1
  · have e1 : g.monat ≤ 8 ∨ (g.monat = 9 ∧ g.tag = 1) := Or.inr h9
    have e2 : ¬ g.monat ≤ 8 := by omega
    simp only [ite_eq_left e1, ite_eq_right e2, ite_eq_left h9]
    rw [ite_eq_right (by omega)]
  · rw [ite_eq_right h9]
    by_cases h8 : g.monat ≤ 8
    · simp [h8]
    · have e : ¬ (g.monat ≤ 8 ∨ (g.monat = 9 ∧ g.tag = 1)) := by omega
      simp only [ite_eq_right e, ite_eq_right h8, ↓reduceIte]

/-! ## Grenzen und Beispiele (Stichproben, keine allgemeinen Beweise) -/

/-- Die Grenze am 1. September: der 31. 8. 2020 beginnt 2025, der 2. 9. 2020 erst 2026; am 1. 9. 2020 ist es offen. -/
theorem stmk_grenze_31_august :
    pflicht ⟨true, ⟨2020, 8, 31⟩, false, false⟩ = .beginntIn 2025 ∧ pflicht musterKind = .offen 2025 2026 ∧
    pflicht ⟨true, ⟨2020, 9, 2⟩, false, false⟩ = .beginntIn 2026 := by
  decide

/-- Der zweite Montag im September: 2025 der 8. September, 2026 der 14. September (die Novelle trat am 14. 9. 2026 in Kraft). -/
theorem betriebsjahr_beginn :
    betriebsjahrBeginn 2025 = ⟨2025, 9, 8⟩ ∧ betriebsjahrBeginn 2026 = ⟨2026, 9, 14⟩ := by
  decide

/-- Eine Ausnahme nach § 37 Abs 1 Z 1 oder eine bewilligte Ausnahme nimmt das Muster aus der Pflicht. -/
theorem muster_ausgenommen :
    pflicht { musterKind with vorzeitigVolksschule := true } = .nichtPflichtig ∧
    pflicht { musterKind with ausnahmeBewilligt := true } = .nichtPflichtig := by
  decide

/-- Umfang: fünf Tage mit 20 Stunden erfüllen ihn, mehr auch; vier Tage oder 19 Stunden nicht; acht Tage sind unmöglich. -/
theorem stmk_umfang_grenzen :
    umfang 5 20 = .ja ∧ umfang 5 30 = .ja ∧ umfang 4 20 = .nein ∧ umfang 5 19 = .nein ∧ umfang 8 20 = .offen := by
  decide

/-- Bekanntgabefrist: 2026 gilt noch der 30. April, ab Betriebsjahr 2027 der 15. März. -/
theorem frist_wechsel :
    bekanntgabeFrist 2020 = none ∧ bekanntgabeFrist 2026 = some ⟨2026, 4, 30⟩ ∧
    bekanntgabeFrist 2027 = some ⟨2027, 3, 15⟩ := by
  decide

/-- Der 30. April 2022 ist ein Samstag: an ihm rechtzeitig, am Montag, 2. Mai, offen, am 3. Mai verspätet. -/
theorem stmk_bekanntgabe_grenze :
    bekanntgabeRechtzeitig ⟨2022, 4, 30⟩ 2022 = .ja ∧ bekanntgabeRechtzeitig ⟨2022, 5, 2⟩ 2022 = .offen ∧
    bekanntgabeRechtzeitig ⟨2022, 5, 3⟩ 2022 = .nein ∧ bekanntgabeRechtzeitig ⟨2020, 4, 30⟩ 2020 = .offen := by
  decide +kernel

/-- Antragsfrist: für 2027 Donnerstag, 31. Dezember 2026; für 2023 wegen Samstag, 31. Dezember 2022, erst Montag, 2. Jänner 2023. -/
theorem stmk_antragsfrist_wochenende :
    antragsfrist 2027 = ⟨2026, 12, 31⟩ ∧ antragsfrist 2023 = ⟨2023, 1, 2⟩ := by
  decide +kernel

/-! ## Sätze -/

/-- Eine Ausnahme nach § 37 Abs 1 Z 1 oder eine bewilligte Ausnahme nach Abs 3 bis 5 nimmt das Kind aus der Pflicht, unabhängig
von Geburtstag und Hauptwohnsitz (ausgewiesen: folgt aus der Definition von `pflicht`). -/
theorem ausnahme_nichtPflichtig (k : Kind) (h : k.vorzeitigVolksschule = true ∨ k.ausnahmeBewilligt = true) :
    pflicht k = .nichtPflichtig := by
  unfold pflicht
  rcases h with h | h <;> simp [h]

/-! ## Ränder -/

/-- Fassungsgrenze: am ersten Tag der Fassung und für ein Beginnjahr 2021 wird gerechnet, davor nicht (auch nicht, wenn die
Gegenlesart 2021 nennt); sieben Tage sind noch möglich. -/
theorem stmk_raender :
    pflichtZum fassungAb { musterKind with geburt := ⟨2016, 3, 1⟩ } = .beginntIn 2021 ∧
    pflichtZum ⟨2020, 9, 13⟩ { musterKind with geburt := ⟨2016, 3, 1⟩ } = .nichtModelliert ∧
    pflichtZum ⟨2026, 1, 1⟩ { musterKind with geburt := ⟨2015, 3, 1⟩ } = .nichtModelliert ∧
    pflichtZum ⟨2026, 1, 1⟩ { musterKind with geburt := ⟨2015, 9, 1⟩ } = .nichtModelliert ∧
    umfang 7 20 = .ja := by
  decide

end AustrianLawLean.StmkKBBG.Besuchspflicht

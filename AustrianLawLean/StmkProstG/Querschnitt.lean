import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.LandesProstitution.Gemeinsam

/-!
# Steiermärkisches Prostitutionsgesetz (Querschnitt: Alter, Orte, Meldung, Erlöschen, Strafrahmen)

Fassung: RIS, Steiermärkisches Prostitutionsgesetz, LGBl. Nr. 16/1998 zuletzt geändert durch LGBl. Nr. 68/2025,
abgefragt am 20. Dezember 2026. Gesetzesnummer 20000301. Dokumentnummern: § 3 LST40033176, § 7 LST40004763,
§ 8 LST40004764, § 10 LST40033178, § 11a LST40004768, § 15 LST40033179 (Fassung LGBl. Nr. 97/2024).

§ 3 Abs 1 des Steiermärkischen Prostitutionsgesetzes: „Personen, die das 18. Lebensjahr noch nicht
vollendet haben, und Personen, gegen deren Prostitutionsausübung pflegschaftsbehördliche Bedenken
bestehen, dürfen die Prostitution weder ausüben noch anbahnen.“

§ 3 Abs 2 Z 2: Ausübung zulässig „in Wohnungen (Zimmern) von Personen, die die Dienste einer die Prostitution ausübenden Person ausschließlich für sich in Anspruch nehmen („Hausbesuche“), sofern sich in solchen Wohnungen (Zimmern) Kinder oder Jugendliche nicht aufhalten.“

§ 7 Z 1: „in der Nähe des beabsichtigten Standortes keine der nachfolgend angeführten Einrichtungen mit
direktem Blickkontakt gelegen ist: Schulen, Kindergärten, Heime für Kinder oder Jugendliche, Jugendzentren,
Kinderspiel- und Kindersportplätze“.

§ 8 Abs 1 Satz 1: „Eine Bordellbewilligung erlischt, wenn der Betrieb des Bordells nicht innerhalb eines
Jahres nach Rechtskraft der Bewilligung aufgenommen oder für mehr als sechs Monate unterbrochen worden
ist.“

§ 10 Abs 2 Z 3 lit a: „längstens binnen drei Tagen nach Aufnahme der Prostitution sowie Aufnahme des
Dienstverhältnisses“ Vor- und Familiennamen, Geburtsdatum, Geburtsort, Wohnanschrift und Aufenthaltsberechtigung
schriftlich bekanntzugeben.

§ 11a Abs 1: „In Verfahren nach § 9 gilt die Genehmigung eines Antrages von Gesetzes wegen als erteilt, wenn
der Bescheid nicht innerhalb der Entscheidungsfrist von drei Monaten erlassen wurde.“

§ 15 Abs 2 Z 1: „in den Fällen des Abs. 1 Z 1 bis 8 Geldstrafe von 500 Euro bis 10 000 Euro, im
Wiederholungsfall Geldstrafe von 1 000 Euro bis 20 000 Euro; 2. in den Fällen des Abs. 1 Z 9 bis 12
Geldstrafe bis zu 3 000 Euro, im Wiederholungsfall Geldstrafe bis zu 6 000 Euro.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

* Auslegung (über den Wortlaut hinaus): LVwG Steiermark 30.33-547/2024, 2. Mai 2024, ECLI:AT:LVWGST:2024:LVwG.30.33.547.2024 (zu § 3 Abs 4 Z 3
  und § 10): »Lediglich das Wissen über eine verbotene Werbung für Bordelle macht den Inhaber einer
  Bordellbewilligung noch nicht zum verwaltungsstrafrechtlich Verantwortlichen für die nicht unter § 10 Stmk
  ProstG subsumierbare Übertretung des § 3 Abs 4 Z 3 Stmk ProstG.« Das Modell bildet die Werbeverbote nicht ab.
* Abgefragt: `ris.py judikatur` mit den Suchworten „Prostitution“ (VfGH, VwGH, LVwG) und „Bordellbewilligung“
  (VwGH, LVwG). Zur Genehmigungsfiktion des § 11a kein Rechtssatz im Ergebnis; VwGH 2006/09/0050 zu § 7 Z 1 (Blickkontakt) steht in
  `StmkProstG.Verfahren`.

## Befunde

* **Die Altersgrenze ist ausdrücklich das 18. Lebensjahr (§ 3 Abs 1)**, dieselbe Grenze wie in § 21 Abs 2 ABGB. Das Modell rechnet aus Geburtstag und Stichtag
  über `Grundlagen.Lebensalter`: am 18. Geburtstag ist das Lebensjahr vollendet (`stmk_ausuebungVerboten_grenze`).
* **Die Genehmigungsfiktion nach drei Monaten gilt nach dem Wortlaut nur für Verfahren nach § 9 (§ 11a Abs 1)**, also für die
  Bestellung einer verantwortlichen Vertreterin oder eines verantwortlichen Vertreters (nach § 9 Abs 1 Satz 2 bedarf die Bestellung ‚der Bewilligung der Behörde‘, Fassung
  vom 20. Dezember 2026), nicht für die Bordellbewilligung nach § 4. Ob die Bordellbewilligung ohne Fiktion auskommt, ist im
  Gesetz nicht geregelt; das Modell sagt dazu nichts. Die Fiktion setzt den Antrag ohne Mängel (Abs 4: die Frist beginnt erst
  mit dem Einlangen eines mängelfreien Antrags), die gesicherte Zustellung (Abs 2) und die Fristverlängerung (Abs 3) in die Rechnung
  (`stmk_fiktion_grenze`, `fiktion_ohne_zustellung`).
* **Die Abstandsregel des § 7 Z 1 ist kein Zahlenwert:** „in der Nähe“ und „direkter Blickkontakt“ sind zwei unbestimmte
  Merkmale. Der Standort ist nur beanstandet, wenn eine genannte Einrichtung in der Nähe liegt **und** direkter Blickkontakt besteht;
  das Modell führt zwei Wertungen und entscheidet beide nicht (`standort_frei`, `standort_blickkontakt_nein`).
* **Drei Tage für die Meldung neuer Personen, Erlöschen nach einem Jahr und sechs Monaten:** Die Fristen
  des § 8 und § 10 Abs 2 Z 3 rechnet das Modell mit Datum über `Grundlagen.Fristende` (Monate mit `Datum.plusMonate`) und gibt
  eine `Wertung`; ob ein Fristende auf einem freien Tag verschoben wird, ist offen (`meldung_drei_tage_grenze`, `stmk_erloeschen_grenze`).
  Die gemeinsame Rechnung für Steiermark und Kärnten steht in `LandesProstitution.Gemeinsam.erloschen`.
  Die Unterbrechung „für mehr als sechs Monate“ zählt vom ersten Tag der Unterbrechung; der Tag, ab dem es „mehr als sechs Monate“
  sind, ist eine Zählweise-Annahme (Lesart).

## Nicht modelliert

* § 15 Abs 1 Z 9 bis 12 im Einzelnen (der Versuch nach Abs 3, die Verlässlichkeit nach § 6 Z 3, § 8 Abs 2, § 11 und § 16 Abs 3, 4 und
  § 16b stehen in `StmkProstG.Verfahren`).
* § 3 Abs 2 Z 1 und Abs 3 (Anbahnung und Ausübung nur in bewilligten Örtlichkeiten), Abs 2 Z 2 (Hausbesuche; nur zitiert), Abs 4 (Verbote der
  Wohnungsprostitution, der Kennzeichnung und der Werbung) und Abs 5 (Ausweis nach § 10 Abs 1 Z 2).
* § 4 Abs 4 und Abs 5 (Antrag, Unterlagen), § 5 (mündliche Verhandlung, Ortsaugenschein), § 6 Z 1 und 2, § 7 Z 2 bis 6 (Schiffe, Wohnwagen,
  Gebäude mit anderen Zwecken, Hygiene, Brandschutz), § 9 (verantwortliche Vertretung im Einzelnen), § 10 Abs 3 bis 5
  (Zutritt, Auskunft), § 13 (Verordnungen), § 15 Abs 1 (Einzelne Tatbestände mit
  Strafrahmen; im Modell nur die Höchst- und Mindestbeträge der Ziffern 1 bis 12).
* § 11a Abs 5 und 6 (Bestätigung des Eintritts der Genehmigung, Anwendung der §§ 68 bis 70 AVG) und die Einzelheiten der elektronischen Zustellung nach Abs 2; § 9 Abs 2 (persönliche Voraussetzungen der Vertreterin oder des Vertreters).
* § 8 Abs 1 Satz 2 (vorherige Anzeige von Aufnahme, Unterbrechung und Wiederaufnahme des Betriebs).
* § 1 (Geltungsbereich) und § 2 (Begriffe); das Modell setzt voraus, dass das Gesetz anwendbar ist. § 4 Abs 1 bis 3 (Bewilligungspflicht für
  Bordelle und deren Änderung), § 10 Abs 1 (Überlassung der Räume nur an Personen ohne Verbot nach § 3 Abs 1 und mit Ausweis), § 10 Abs 2 Z 1,
  Z 2 und Z 3 lit b, § 12 (Behörden), § 14 (Mitwirkung der Sicherheitsorgane), §§ 15a und 15b, § 16 Abs 1 und 2, § 16a, § 16c (Übergang, Bezeichnungen),
  § 17 und § 18 (Inkrafttreten und Inkrafttreten der Novellen; für die Beispiele ab 2027 gilt die zitierte geltende Fassung).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 3, 7 Z 1, 8, 10 Abs 2 Z 3 lit a, 11a, 15 Stmk ProstG, LVwG Steiermark 30.33-547/2024 | `stmk_ausuebungVerboten_grenze`, `meldung_drei_tage_grenze`, `stmk_erloeschen_grenze`, `stmk_fiktion_grenze`, `mindest_unter_hoechst`, `stmk_wiederholung_nie_niedriger`

namespace AustrianLawLean.StmkProstG

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.LandesProstitution.Gemeinsam

/-- § 3 Abs 1 Stmk ProstG: Ausübung und Anbahnung verboten, wer das 18. Lebensjahr noch nicht vollendet hat (aus Geburtstag und Stichtag über
`Grundlagen.Lebensalter` gerechnet) oder gegen wessen Prostitutionsausübung pflegschaftsbehördliche Bedenken bestehen (Tatsache ohne
Voreinstellung). `none`: Stichtag vor der Geburt oder kein Kalendertag. -/
def ausuebungVerboten (geburt stichtag : Datum) (pflegschaftsBedenken : Bool) : Option Bool :=
  (unter18 geburt stichtag).map (fun u => u || pflegschaftsBedenken)

/-- Grenze am 18. Geburtstag (1. 3. 2009): am Vortag verboten, am Geburtstag nicht (ohne pflegschaftsbehördliche Bedenken). -/
theorem stmk_ausuebungVerboten_grenze :
    ausuebungVerboten ⟨2009, 3, 1⟩ ⟨2027, 2, 28⟩ false = some true ∧
    ausuebungVerboten ⟨2009, 3, 1⟩ ⟨2027, 3, 1⟩ false = some false := by decide +kernel

/-- Nicht-Leerheit: pflegschaftsbehördliche Bedenken wirken auch bei Volljährigen. -/
example : ausuebungVerboten ⟨1980, 5, 5⟩ ⟨2027, 3, 1⟩ true = some true := by decide +kernel

/-- § 7 Z 1 Stmk ProstG: „in der Nähe des beabsichtigten Standortes keine der nachfolgend angeführten Einrichtungen mit direktem
Blickkontakt gelegen ist“. Zwei unbestimmte Merkmale, je eine Wertung (Nähe: eine genannte Einrichtung liegt in der Nähe;
Blickkontakt: direkter Blickkontakt zu ihr). Der Standort ist frei, wenn nicht beides zutrifft. Steht eines der Merkmale fest
nicht vor, ist der Standort frei, auch wenn das andere offen ist (feststehend schlägt offen). -/
def standortFrei (naehe blickkontakt : Wertung) : Wertung :=
  Wertung.nicht (Wertung.und naehe blickkontakt)

/-- Fehlt der Blickkontakt (oder die Nähe), ist der Standort frei, auch bei offenem anderem Merkmal; sind beide offen, bleibt es offen;
liegt beides vor, ist er nicht frei. -/
theorem standort_frei :
    standortFrei .offen .nein = .ja ∧ standortFrei .nein .offen = .ja ∧ standortFrei .offen .offen = .offen ∧
    standortFrei .ja .ja = .nein := by decide

/-- Der Standort ist nie frei, wenn Nähe und Blickkontakt feststehen; bei fehlendem Blickkontakt ist er es für jede Wertung der Nähe. -/
theorem standort_blickkontakt_nein (naehe : Wertung) : standortFrei naehe .nein = .ja := by
  cases naehe <;> decide

/-- § 10 Abs 2 Z 3 lit a Stmk ProstG: Bekanntgabe „längstens binnen drei Tagen nach Aufnahme“. Eingaben: der Tag der Aufnahme und
der Tag der Bekanntgabe. Der Tag der Aufnahme zählt nicht mit (Lesart, § 32 Abs 1 AVG); das Ende ist der dritte Tag danach. -/
def meldungRechtzeitig (aufnahme bekanntgabe : Datum) : Wertung :=
  Fristende.rechtzeitigMitOderOhneVerschiebung (Datum.plusTage aufnahme 3) bekanntgabe

/-- Aufnahme am Montag, 1. 3. 2027: der dritte Tag danach (Donnerstag, 4. 3.) ist `ja`, der 5. 3. `nein`. Fällt der dritte Tag auf einen
Samstag (Aufnahme am Mittwoch, 3. 3. 2027, Ende Samstag, 6. 3.), ist die Bekanntgabe am Montag, 8. 3. `offen`. -/
theorem meldung_drei_tage_grenze :
    meldungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 4⟩ = .ja ∧ meldungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 5⟩ = .nein ∧
    meldungRechtzeitig ⟨2027, 3, 3⟩ ⟨2027, 3, 6⟩ = .ja ∧ meldungRechtzeitig ⟨2027, 3, 3⟩ ⟨2027, 3, 8⟩ = .offen ∧
    meldungRechtzeitig ⟨2027, 3, 3⟩ ⟨2027, 3, 9⟩ = .nein := by decide +kernel

/-- § 8 Abs 1 Satz 1 Stmk ProstG: die Bordellbewilligung erlischt, wenn der Betrieb des Bordells nicht innerhalb eines Jahres nach Rechtskraft
der Bewilligung aufgenommen oder für mehr als sechs Monate unterbrochen worden ist; gerechnet über `LandesProstitution.Gemeinsam.erloschen`
(dieselbe Regel wie § 9 Satz 1 K-PRG).

Grenzen: Rechtskraft am 4. 1. 2027 (Montag), das Jahr endet am Dienstag, 4. 1. 2028. Wer am 4. 1. 2028 noch nicht aufgenommen hat, ist nicht
erloschen, am 5. 1. 2028 ja. Die Aufnahme am letzten Tag wahrt die Frist. Rechtskraft am 1. 12. 2026, Aufnahme am 15. 12. 2026: eine Unterbrechung ab
4. 1. 2027 dauert bis 4. 7. 2027 (Sonntag) genau sechs Monate: am 4. 7. nicht erloschen, am Montag, 5. 7. `offen` (das Ende, Sonntag 4. 7., rückt eventuell
auf den 5. 7.), am 6. 7. „mehr als sechs Monate“. Eine Aufnahme vor der Rechtskraft und eine Unterbrechung vor der Aufnahme sind keine möglichen Eingaben (`none`). -/
theorem stmk_erloeschen_grenze :
    erloschen ⟨2027, 1, 4⟩ none none ⟨2028, 1, 4⟩ = some .nein ∧ erloschen ⟨2027, 1, 4⟩ none none ⟨2028, 1, 5⟩ = some .ja ∧
    erloschen ⟨2027, 1, 4⟩ (some ⟨2028, 1, 4⟩) none ⟨2028, 6, 1⟩ = some .nein ∧
    erloschen ⟨2026, 12, 1⟩ (some ⟨2026, 12, 15⟩) (some ⟨2027, 1, 4⟩) ⟨2027, 7, 4⟩ = some .nein ∧
    erloschen ⟨2026, 12, 1⟩ (some ⟨2026, 12, 15⟩) (some ⟨2027, 1, 4⟩) ⟨2027, 7, 5⟩ = some .offen ∧
    erloschen ⟨2026, 12, 1⟩ (some ⟨2026, 12, 15⟩) (some ⟨2027, 1, 4⟩) ⟨2027, 7, 6⟩ = some .ja ∧
    erloschen ⟨2027, 1, 4⟩ (some ⟨2026, 12, 15⟩) none ⟨2027, 3, 1⟩ = none ∧
    erloschen ⟨2027, 1, 4⟩ none (some ⟨2027, 2, 1⟩) ⟨2027, 7, 6⟩ = none ∧
    erloschen ⟨2026, 12, 1⟩ (some ⟨2026, 12, 15⟩) (some ⟨2026, 12, 10⟩) ⟨2027, 1, 10⟩ = none := by decide +kernel

/-- § 11a Abs 1 Stmk ProstG mit Abs 2 bis 4: Die Genehmigung eines Antrags in Verfahren nach § 9 gilt als erteilt, wenn der Bescheid nicht
innerhalb der Entscheidungsfrist von drei Monaten ergeht.
* Beginn: das Einlangen eines **mängelfreien** Antrags (Abs 4 Satz 2).
* Abs 3: die einmalige Verlängerung (in Monaten, null ohne wirksame Verlängerung; die Mitteilung vor Ablauf der Frist ist eine
  Voraussetzung, die das Modell als erfüllt annimmt, wo es eine Verlängerung eingibt).
* Abs 2: die gesicherte Zustellung (Wertung).
Die Fiktion tritt ein, wenn die Zustellung gesichert ist (Abs 2) und der Bescheid nicht innerhalb der Frist erging (ein später Bescheid
oder keiner bis zum heutigen Tag). Die Fiktion ist auf Verfahren nach § 9 beschränkt. `none`: eine Zeitfolge, die es nicht geben kann (ein Bescheid vor dem
Einlangen oder nach dem heutigen Tag, das Einlangen nach dem heutigen Tag). -/
def fiktionVertreter (einlangenMaengelfrei : Datum) (verlaengerungMonate : Nat) (bescheidAm : Option Datum) (heute : Datum)
    (zustellungGesichert : Wertung) : Option Wertung :=
  if zeitfolgeMitErledigung einlangenMaengelfrei heute bescheidAm then
    let ende := Datum.plusMonate einlangenMaengelfrei (3 + verlaengerungMonate)
    let beurteilt := bescheidAm.getD heute
    some (Wertung.und zustellungGesichert
      (Wertung.nicht (Fristende.rechtzeitigMitOderOhneVerschiebung ende beurteilt)))
  else none

/-- Grenze: mängelfreier Antrag am Montag, 8. 3. 2027; die Frist endet Dienstag, 8. 6. Am 8. 6. ist die Fiktion `nein`, am 9. 6. `ja`; ein
Bescheid am 8. 6. schließt sie aus; eine einmalige Verlängerung um einen Monat verschiebt das Ende auf den 8. 7. Fällt das Ende auf einen
Sonntag (Antrag am 13. 3. 2027, Ende Sonntag 13. 6.), ist die Fiktion am Montag, 14. 6. `offen`. Ein Bescheid vor dem Einlangen ist keine mögliche
Eingabe (`none`). -/
theorem stmk_fiktion_grenze :
    fiktionVertreter ⟨2027, 3, 8⟩ 0 none ⟨2027, 6, 8⟩ .ja = some .nein ∧
    fiktionVertreter ⟨2027, 3, 8⟩ 0 none ⟨2027, 6, 9⟩ .ja = some .ja ∧
    fiktionVertreter ⟨2027, 3, 8⟩ 0 (some ⟨2027, 6, 8⟩) ⟨2027, 6, 30⟩ .ja = some .nein ∧
    fiktionVertreter ⟨2027, 3, 8⟩ 1 none ⟨2027, 6, 9⟩ .ja = some .nein ∧
    fiktionVertreter ⟨2027, 3, 13⟩ 0 none ⟨2027, 6, 14⟩ .ja = some .offen ∧
    fiktionVertreter ⟨2027, 3, 8⟩ 0 (some ⟨2027, 3, 1⟩) ⟨2027, 6, 30⟩ .ja = none := by decide +kernel

/-- Ohne gesicherte Zustellung (Abs 2) tritt die Fiktion nicht ein: `nein`, bei offener Zustellung `offen`. -/
theorem fiktion_ohne_zustellung :
    fiktionVertreter ⟨2027, 3, 8⟩ 0 none ⟨2027, 6, 9⟩ .nein = some .nein ∧
    fiktionVertreter ⟨2027, 3, 8⟩ 0 none ⟨2027, 6, 9⟩ .offen = some .offen := by decide +kernel

/-- Strafrahmen § 15 Abs 1 und 2 Stmk ProstG. Ziffern 1 bis 8: Geldstrafe 500 bis 10.000 Euro, im Wiederholungsfall
1.000 bis 20.000 Euro. Ziffern 9 bis 12: bis 3.000 Euro, im Wiederholungsfall bis 6.000 Euro. Andere Ziffern:
nicht geregelt (`none`). -/
def hoechststrafe (ziffer : Nat) (wiederholt : Bool) : Option Nat :=
  if 1 ≤ ziffer ∧ ziffer ≤ 8 then some (if wiederholt then 20000 else 10000)
  else if 9 ≤ ziffer ∧ ziffer ≤ 12 then some (if wiederholt then 6000 else 3000)
  else none

/-- Mindeststrafe § 15 Abs 2 Z 1 für die Ziffern 1 bis 8: 500 Euro, im Wiederholungsfall 1.000 Euro. Für die
Ziffern 9 bis 12 ist keine Untergrenze genannt (`none`). -/
def mindeststrafe (ziffer : Nat) (wiederholt : Bool) : Option Nat :=
  if 1 ≤ ziffer ∧ ziffer ≤ 8 then some (if wiederholt then 1000 else 500) else none

/-- Wo § 15 Abs 2 eine Untergrenze nennt, liegt sie unter der Höchststrafe, für jede Ziffer und mit oder ohne Wiederholung. -/
theorem mindest_unter_hoechst (z : Nat) (w : Bool) (a b : Nat)
    (ha : mindeststrafe z w = some a) (hb : hoechststrafe z w = some b) : a < b := by
  unfold mindeststrafe at ha
  unfold hoechststrafe at hb
  by_cases h : 1 ≤ z ∧ z ≤ 8
  · simp only [h] at ha hb
    cases w <;> simp at ha hb <;> omega
  · simp [h] at ha

/-- Nicht-Leerheit: Ziffer 4 (Bordell ohne Bewilligung) trägt bis 10.000 Euro, im Wiederholungsfall bis 20.000. -/
example : hoechststrafe 4 false = some 10000 ∧ hoechststrafe 4 true = some 20000 := by decide

/-- Die Ziffern 1 bis 8 und 9 bis 12 (ausgewiesen: gibt die Definitionen wieder). Ziffer 9 (Anzeige des Betriebs nicht erstattet) trägt nur bis 3.000 Euro,
Ziffer 13 ist nicht geregelt. -/
theorem strafe_ziffer_grenze :
    mindeststrafe 4 false = some 500 ∧ mindeststrafe 4 true = some 1000 ∧
    hoechststrafe 8 false = some 10000 ∧ hoechststrafe 9 false = some 3000 ∧
    hoechststrafe 12 true = some 6000 ∧ hoechststrafe 13 false = none ∧ hoechststrafe 0 false = none := by decide

/-- Die Wiederholung senkt die Höchststrafe nie, für alle Ziffern 0 bis 12 (außerhalb: nicht geregelt). -/
theorem stmk_wiederholung_nie_niedriger :
    (List.range 13).all (fun z =>
      match hoechststrafe z false, hoechststrafe z true with
      | some a, some b => decide (a ≤ b)
      | none, none => true
      | _, _ => false) = true := by decide

end AustrianLawLean.StmkProstG

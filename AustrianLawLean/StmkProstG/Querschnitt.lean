import AustrianLawLean.Grundlagen.Wertung

/-!
# Steiermärkisches Prostitutionsgesetz (Querschnitt: Alter, Orte, Meldung, Erlöschen, Strafrahmen)

Fassung: RIS, Steiermärkisches Prostitutionsgesetz, LGBl. Nr. 16/1998 zuletzt geändert durch LGBl. Nr. 68/2025,
abgefragt am 15. Dezember 2026. Gesetzesnummer 20000301. Dokumentnummern: § 3 LST40033176, § 8 LST40004764,
§ 10 LST40033178, § 11a LST40004768, § 15 LST40033179 (Fassung LGBl. Nr. 97/2024), § 7 LST40004763.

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
  und § 10): „Lediglich das Wissen über eine verbotene Werbung für Bordelle macht den Inhaber einer
  Bordellbewilligung noch nicht zum verwaltungsstrafrechtlich Verantwortlichen für die nicht unter § 10 Stmk
  ProstG subsumierbare Übertretung des § 3 Abs 4 Z 3 Stmk ProstG.“ Das Modell bildet die Werbeverbote nicht ab.
* Abgefragt: `ris.py judikatur` mit den Suchworten „Prostitution“ (VfGH, VwGH, LVwG) und „Bordellbewilligung“
  (VwGH, LVwG). Zur Abstandsregel des § 7 Z 1 und zur Genehmigungsfiktion des § 11a kein Rechtssatz im Ergebnis.

## Befunde

* **Die Altersgrenze ist ausdrücklich das 18. Lebensjahr (§ 3 Abs 1)**, dieselbe Grenze wie in § 21 Abs 2 ABGB. Das Modell zählt vollendete Lebensjahre (`ausuebungVerboten_grenze`).
* **Die Genehmigungsfiktion nach drei Monaten gilt nach dem Wortlaut nur für Verfahren nach § 9 (Abs 2 bis 4 des § 11a unter „Nicht modelliert“), also für die
  Bestellung einer verantwortlichen Vertreterin oder eines verantwortlichen Vertreters**, nicht für die
  Bordellbewilligung nach § 4 (`fiktion_grenze` gilt nur für § 9). Ob die Bordellbewilligung dann ohne
  Fiktion auskommt, ist im Gesetz nicht geregelt; das Modell sagt dazu nichts.
* **Die Abstandsregel des § 7 Z 1 ist kein Zahlenwert:** „in der Nähe“ und „direkter Blickkontakt“ sind
  unbestimmte Begriffe. Das Modell reicht eine Wertung unverändert durch (`standortNaheOffen`); es entscheidet
  die Nähe nicht.
* **Drei Tage für die Meldung neuer Personen, Erlöschen nach einem Jahr und sechs Monaten:** Die Fristen
  des § 8 und § 10 Abs 2 Z 3 sind ganze Zahlen im Modell (Tage, Monate); Lesart der Zählung (`meldung_drei_tage_grenze`,
  `erloeschen_grenze`).

## Nicht modelliert

* § 15 Abs 3 (Versuch der Ziffern 1 bis 8 strafbar) und § 15 Abs 1 Z 9 bis 12 im Einzelnen.
* § 3 Abs 2 Z 1 und Abs 3 (Anbahnung und Ausübung nur in bewilligten Örtlichkeiten), Abs 4 (Verbote der
  Wohnungsprostitution, der Kennzeichnung und der Werbung) und Abs 5 (Ausweis nach § 10 Abs 1 Z 2).
* § 4 Abs 4 und Abs 5 (Antrag, Unterlagen), § 5 (mündliche Verhandlung, Ortsaugenschein), § 6 (persönliche
  Voraussetzungen im Einzelnen: Verurteilungen, Verwaltungsübertretungen), § 7 Z 2 bis 6 (Schiffe, Wohnwagen,
  Gebäude mit anderen Zwecken, Hygiene, Brandschutz), § 9 (verantwortliche Vertretung im Einzelnen), § 10 Abs 3 bis 6
  (Zutritt, Auskunft, Hausverbot), § 11 (Schließung), § 13 (Verordnungen), § 15 Abs 1 (Einzelne Tatbestände mit
  Strafrahmen; im Modell nur die Höchst- und Mindestbeträge der Ziffern 1 bis 12).
* Die Genehmigungsfiktion in § 11a Abs 2 (Zustelladresse im Inland oder elektronische Zustellung), Abs 3 (einmalige Verlängerung der Frist) und Abs 4 (Frist läuft erst ab einem mängelfreien Antrag).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.StmkProstG

open AustrianLawLean.Grundlagen

/-- § 3 Abs 1 Stmk ProstG: das 18. Lebensjahr noch nicht vollendet (vollendete Lebensjahre als Eingabe). -/
def unter18 (vollendeteJahre : Nat) : Bool := decide (vollendeteJahre < 18)

/-- § 3 Abs 1 Stmk ProstG: Ausübung und Anbahnung verboten bei unter 18 oder pflegschaftsbehördlichen
Bedenken (Tatsache ohne Voreinstellung). -/
def ausuebungVerboten (vollendeteJahre : Nat) (pflegschaftsBedenken : Bool) : Bool :=
  unter18 vollendeteJahre || pflegschaftsBedenken

/-- Grenze am 18. Geburtstag: bei 17 Lebensjahren verboten, bei 18 nicht (ohne pflegschaftsbehördliche
Bedenken). -/
theorem ausuebungVerboten_grenze :
    ausuebungVerboten 17 false = true ∧ ausuebungVerboten 18 false = false := by decide

/-- Nicht-Leerheit: pflegschaftsbehördliche Bedenken wirken auch bei Volljährigen. -/
example : ausuebungVerboten 40 true = true := by decide

/-- § 7 Z 1 Stmk ProstG: die Nähe zu Schulen, Kindergärten und ähnlichen Einrichtungen mit direktem
Blickkontakt ist ein unbestimmter Begriff. Das Modell reicht die Wertung der Nähe unverändert durch;
es gibt keine Zahl und keine Entscheidung über die Nähe. -/
def standortNaheOffen (nahe : Wertung.Wertung) : Wertung.Wertung := nahe

/-- Nicht-Leerheit: `offen` bleibt `offen`. -/
example : standortNaheOffen .offen = .offen := rfl

/-- § 10 Abs 2 Z 3 lit a Stmk ProstG: Bekanntgabe längstens binnen drei Tagen nach Aufnahme. Lesart: gezählt
werden ganze Tage ab der Aufnahme, der dritte Tag ist der letzte rechtzeitige. -/
def meldungRechtzeitig (tageNachAufnahme : Nat) : Bool := decide (tageNachAufnahme ≤ 3)

theorem meldung_drei_tage_grenze :
    meldungRechtzeitig 3 = true ∧ meldungRechtzeitig 4 = false := by decide

/-- § 8 Abs 1 Stmk ProstG: die Bordellbewilligung erlischt, wenn der Betrieb nicht innerhalb eines Jahres
aufgenommen oder für mehr als sechs Monate unterbrochen wurde. Gezählt in ganzen Monaten (Lesart). -/
def erloescht (monateBisAufnahme monateUnterbrochen : Nat) : Bool :=
  decide (12 < monateBisAufnahme) || decide (6 < monateUnterbrochen)

theorem erloeschen_grenze :
    erloescht 12 0 = false ∧ erloescht 13 0 = true ∧
    erloescht 0 6 = false ∧ erloescht 0 7 = true := by decide

/-- § 11a Abs 1 Stmk ProstG (Lesart): die Genehmigung gilt als erteilt, wenn der Bescheid in Verfahren nach
§ 9 nicht innerhalb von drei Monaten ergeht. Die Fiktion ist auf § 9 beschränkt. -/
def fiktionVertreter (monateSeitAntrag : Nat) (bescheidErgangen : Bool) : Bool :=
  !bescheidErgangen && decide (3 ≤ monateSeitAntrag)

/-- Die Fiktion gilt im Verfahren nach § 9 bei Ablauf der drei Monate, nicht bei einem Bescheid. -/
theorem fiktion_grenze :
    fiktionVertreter 3 false = true ∧ fiktionVertreter 2 false = false ∧
    fiktionVertreter 3 true = false := by decide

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

/-- Die Untergrenze liegt unter der Höchststrafe, in beiden Fällen. -/
theorem mindest_unter_hoechst :
    mindeststrafe 4 false = some 500 ∧ mindeststrafe 4 true = some 1000 ∧
    hoechststrafe 4 false = some 10000 ∧ hoechststrafe 4 true = some 20000 := by decide

/-- Nicht-Leerheit: Ziffer 4 (Bordell ohne Bewilligung) trägt bis 10.000 Euro, im Wiederholungsfall bis 20.000. -/
example : hoechststrafe 4 false = some 10000 ∧ hoechststrafe 4 true = some 20000 := by decide

/-- Ziffer 9 (Anzeige des Betriebs nicht erstattet) trägt nur bis 3.000 Euro, Ziffer 13 ist nicht geregelt. -/
theorem strafe_ziffer_grenze :
    hoechststrafe 8 false = some 10000 ∧ hoechststrafe 9 false = some 3000 ∧
    hoechststrafe 12 true = some 6000 ∧ hoechststrafe 13 false = none := by decide

/-- Die Wiederholung senkt die Höchststrafe nie, für alle Ziffern 0 bis 12 (außerhalb: nicht geregelt). -/
theorem wiederholung_nie_niedriger :
    (List.range 13).all (fun z =>
      match hoechststrafe z false, hoechststrafe z true with
      | some a, some b => decide (a ≤ b)
      | none, none => true
      | _, _ => false) = true := by decide

end AustrianLawLean.StmkProstG

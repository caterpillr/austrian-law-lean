import AustrianLawLean.GGG.TarifBetraege

/-!
# Tarifposten 13 und 13a: Privatanklage, Mediengesetz und Rechtsmittel gegen Behörden (GGG § 32)

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, GGG (Gesetzesnummer `10002667`): Art. 1 § 32 (`NOR40280379`).

Zitate:
* **TP 13 lit a GGG:** „Privatanklage und Anträge des Privatanklägers auf Erlassung vermögensrechtlicher Anordnungen nach § 445 StPO
  287 Euro“.
* **TP 13 Anm 4 GGG:** „Die Eingabengebühr nach Tarifpost 13 lit. b Z 1 ist in gleicher Höhe auch für Berufungsanmeldungen zu
  entrichten; in diesen Fällen entfällt eine Gebührenpflicht für die Einbringung der Berufungsausführung.“
* **TP 13a Anm 4 GGG:** „Wenn der Rechtsmittelwerber wegen Verfahrenshilfe oder aus anderen Gründen (§ 10) von der Entrichtung der
  Gebühren befreit ist, so ist in zwei- oder mehrseitigen Verfahren der Gegner zur Zahlung dieser Gebühren verpflichtet, soweit ihm
  die Kosten des Rechtsmittelverfahrens auferlegt sind oder soweit er die Kosten durch Vergleich übernommen hat. Im Zweifel ist die
  Hälfte der Gebühr einzuheben.“

## Befunde

**Befund:** Wer eine Berufung schon mit Gebühr angemeldet hat, zahlt für die Ausführung nichts mehr
(`ggg32_tp13_anmeldung_statt_ausfuehrung`).

## Rechtsprechung

Abfrage beim RIS am 24. Dezember 2026: `GGG TP13` beim VwGH 21 Treffer, die ersten 10 im Volltext gelesen.

* VwGH 26. November 2025, Ro 2023/16/0005: Der Privatankläger schuldet die Gebühr auch dann, wenn das Verfahren ohne Schuldspruch
  endet; ein Kostenbeschluss im Grundverfahren bindet im Gebührenverfahren nicht.
* VwGH 30. März 1998, 97/16/0522, zu einer alten Fassung: Die Berufungsanmeldung steht der Ausführung gebührenrechtlich gleich
  (Anm 4). Trägt `ggg32_tp13_anmeldung_statt_ausfuehrung`.
* VwGH 26. April 2018, Ro 2016/16/0022: Sonstige Anträge nach dem MedienG sind nach TP 13 lit c gebührenpflichtig; mehrere
  getrennte Anträge nach § 20 MedienG kosten je eine Gebühr.

## Nicht modelliert

* TP 13 Anm 1 bis 3 und 5 sowie TP 13a Anm 3 (aufgehoben).
* Die Zuweisung der Verfahren zu den Ziffern der TP 13a (welche Behörde, welches Gesetz): Eingabe.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ Art. 1 32 GGG, Tarifposten 13 und 13a | `ggg32_tp13_anmeldung_statt_ausfuehrung`

namespace AustrianLawLean.GGG.TarifStrafUndBehoerden

open AustrianLawLean.Grundlagen AustrianLawLean.GGG.TarifBetraege

/-- TP 13. -/
inductive Tp13 where
  /-- a: Privatanklage, vermögensrechtliche Anordnung nach § 445 StPO. -/
  | privatanklage
  /-- b Z 1: Berufung (ohne Nichtigkeitsbeschwerde); `privatanklage`: im Strafverfahren auf Grund einer Privatanklage. -/
  | berufung (privatanklage : Bool)
  /-- b Z 2. -/
  | nichtigkeitsbeschwerde (privatanklage : Bool)
  /-- c: sonstige Anträge nach dem Mediengesetz. -/
  | mediengesetz
  /-- d: Rechtsmittel gegen Entscheidungen nach c. -/
  | mediengesetzRechtsmittel
  deriving DecidableEq, Repr

def betrag13 : Tp13 → Betrag
  | .privatanklage => ⟨28700, 35300, 37300⟩
  | .berufung _ => ⟨57600, 70900, 74900⟩
  | .nichtigkeitsbeschwerde _ => ⟨86200, 106100, 112200⟩
  | .mediengesetz => ⟨8700, 10700, 11300⟩
  | .mediengesetzRechtsmittel => ⟨17500, 21500, 22700⟩

/-- TP 13 mit Anm 4: Für die Berufungsanmeldung fällt die Gebühr der Berufung an; dann kostet die Ausführung nichts.
    TP 13 steht unter den Strafverfahren auf Grund von Privatanklagen: für andere Berufungen und Nichtigkeitsbeschwerden
    keine Antwort.
    @key 10002667/art1p32/t1/satz1, art1p32/t1/satz2, art1p32/lita/satz1 -/
def gebuehr13 (v : Tp13) (ausfuehrungNachAngemeldeterBerufung : Bool) (tag : Datum) : Option Nat :=
  if v = .berufung false ∨ v = .nichtigkeitsbeschwerde false then none
  else if v = .berufung true ∧ ausfuehrungNachAngemeldeterBerufung then (if Datum.lt tag beginn then none else some 0)
  else (betrag13 v).am tag

/-- TP 13a. -/
inductive Tp13a where
  | patentamtEinseitig
  | patentamtMehrseitig
  | patentamtRevisionsrekurs
  | nichtigkeitsabteilungBerufung
  | nichtigkeitsabteilungRevision
  | nichtigkeitsabteilungRekurs
  | nichtigkeitsabteilungRevisionsrekurs
  /-- b: Berufung gegen den Ausschuss der Rechtsanwaltskammer (§§ 5a, 30 Abs 4, 34 Abs 3 RAO). -/
  | rechtsanwaltskammer
  /-- c: Notariatskammer (§§ 117a Abs 4, 118a Abs 3 NO). -/
  | notariatskammer
  /-- d: §30a ÜbG. -/
  | uebernahmeRekurs
  | uebernahmeRevisionsrekurs
  deriving DecidableEq, Repr

/-- @key 10002667/art1p32/z1/liti -/
def betrag13a : Tp13a → Betrag
  | .patentamtEinseitig => ⟨41800, 51400, 54300⟩
  | .patentamtMehrseitig => ⟨59400, 73100, 77300⟩
  | .patentamtRevisionsrekurs => ⟨80000, 98400, 104000⟩
  | .nichtigkeitsabteilungBerufung => ⟨80000, 98400, 104000⟩
  | .nichtigkeitsabteilungRevision => ⟨117700, 144800, 153100⟩
  | .nichtigkeitsabteilungRekurs => ⟨44700, 55000, 58100⟩
  | .nichtigkeitsabteilungRevisionsrekurs => ⟨60000, 73800, 78000⟩
  | .rechtsanwaltskammer => ⟨58900, 72500, 76600⟩
  | .notariatskammer => ⟨41200, 50700, 53600⟩
  | .uebernahmeRekurs => ⟨1430000, 1759400, 1859800⟩
  | .uebernahmeRevisionsrekurs => ⟨1800000, 2214600, 2341000⟩

/-- TP 13a mit Anm 1 (lit d nur Sachentscheidungen) und 2 (gemeinsames Rechtsmittel: nur einmal).
    @key 10002667/art1p32/t1/satz3, art1p32/s1/satz1, art1p32/s1/satz2 -/
def gebuehr13a (v : Tp13a) (zwischenentscheidung : Bool) (tag : Datum) : Option Nat :=
  if zwischenentscheidung ∧ (v = .uebernahmeRekurs ∨ v = .uebernahmeRevisionsrekurs) then
    (if Datum.lt tag beginn then none else some 0)
  else (betrag13a v).am tag

/-- TP 13a Anm 2: Wird ein gemeinsames Rechtsmittel erhoben, ist die Gebühr nur einmal zu entrichten (die Parteien haften zur
    ungeteilten Hand), sonst je Rechtsmittel. -/
def rechtsmittelGebuehrParteien (gemeinsam : Bool) (parteien gebuehr : Nat) : Nat :=
  if parteien = 0 then 0 else if gemeinsam then gebuehr else parteien * gebuehr

/-- TP 13a Anm 4: Der Gegner eines befreiten Rechtsmittelwerbers zahlt im zwei- oder mehrseitigen Verfahren, soweit ihm die Kosten
    auferlegt sind oder er sie durch Vergleich übernommen hat (`anteil` in Prozent; `none`: im Zweifel, dann die Hälfte). Sonst sagt
    die Anmerkung nichts (keine Antwort). -/
def gegnerZahlt (rechtsmittelwerberBefreit mehrseitig : Bool) (anteil : Option Nat) (gebuehr : Nat) : Option Nat :=
  if !rechtsmittelwerberBefreit || !mehrseitig then none
  else match anteil with
    | some p => some (gebuehr * p / 100)
    | none => some (gebuehr / 2)

theorem ggg32_tp13_anmeldung_statt_ausfuehrung :
    gebuehr13 (.berufung true) false ⟨2026, 12, 24⟩ = some 74900 ∧ gebuehr13 (.berufung true) true ⟨2026, 12, 24⟩ = some 0 := by
  decide

example : (betrag13 .privatanklage).am ⟨2023, 8, 1⟩ = some 28700 := by decide
example : (betrag13 .privatanklage).am ⟨2025, 4, 1⟩ = some 35300 := by decide
example : (betrag13 .privatanklage).am ⟨2026, 12, 24⟩ = some 37300 := by decide
example : (betrag13 (.berufung true)).am ⟨2023, 8, 1⟩ = some 57600 := by decide
example : (betrag13 (.berufung true)).am ⟨2025, 4, 1⟩ = some 70900 := by decide
example : (betrag13 (.berufung true)).am ⟨2026, 12, 24⟩ = some 74900 := by decide
example : (betrag13 (.nichtigkeitsbeschwerde true)).am ⟨2023, 8, 1⟩ = some 86200 := by decide
example : (betrag13 (.nichtigkeitsbeschwerde true)).am ⟨2025, 4, 1⟩ = some 106100 := by decide
example : (betrag13 (.nichtigkeitsbeschwerde true)).am ⟨2026, 12, 24⟩ = some 112200 := by decide
example : (betrag13 .mediengesetz).am ⟨2023, 8, 1⟩ = some 8700 := by decide
example : (betrag13 .mediengesetz).am ⟨2025, 4, 1⟩ = some 10700 := by decide
example : (betrag13 .mediengesetz).am ⟨2026, 12, 24⟩ = some 11300 := by decide
example : (betrag13 .mediengesetzRechtsmittel).am ⟨2023, 8, 1⟩ = some 17500 := by decide
example : (betrag13 .mediengesetzRechtsmittel).am ⟨2025, 4, 1⟩ = some 21500 := by decide
example : (betrag13 .mediengesetzRechtsmittel).am ⟨2026, 12, 24⟩ = some 22700 := by decide
example : (betrag13a .patentamtEinseitig).am ⟨2023, 8, 1⟩ = some 41800 := by decide
example : (betrag13a .patentamtEinseitig).am ⟨2025, 4, 1⟩ = some 51400 := by decide
example : (betrag13a .patentamtEinseitig).am ⟨2026, 12, 24⟩ = some 54300 := by decide
example : (betrag13a .patentamtMehrseitig).am ⟨2023, 8, 1⟩ = some 59400 := by decide
example : (betrag13a .patentamtMehrseitig).am ⟨2025, 4, 1⟩ = some 73100 := by decide
example : (betrag13a .patentamtMehrseitig).am ⟨2026, 12, 24⟩ = some 77300 := by decide
example : (betrag13a .patentamtRevisionsrekurs).am ⟨2023, 8, 1⟩ = some 80000 := by decide
example : (betrag13a .patentamtRevisionsrekurs).am ⟨2025, 4, 1⟩ = some 98400 := by decide
example : (betrag13a .patentamtRevisionsrekurs).am ⟨2026, 12, 24⟩ = some 104000 := by decide
example : (betrag13a .nichtigkeitsabteilungBerufung).am ⟨2023, 8, 1⟩ = some 80000 := by decide
example : (betrag13a .nichtigkeitsabteilungBerufung).am ⟨2025, 4, 1⟩ = some 98400 := by decide
example : (betrag13a .nichtigkeitsabteilungBerufung).am ⟨2026, 12, 24⟩ = some 104000 := by decide
example : (betrag13a .nichtigkeitsabteilungRevision).am ⟨2023, 8, 1⟩ = some 117700 := by decide
example : (betrag13a .nichtigkeitsabteilungRevision).am ⟨2025, 4, 1⟩ = some 144800 := by decide
example : (betrag13a .nichtigkeitsabteilungRevision).am ⟨2026, 12, 24⟩ = some 153100 := by decide
example : (betrag13a .nichtigkeitsabteilungRekurs).am ⟨2023, 8, 1⟩ = some 44700 := by decide
example : (betrag13a .nichtigkeitsabteilungRekurs).am ⟨2025, 4, 1⟩ = some 55000 := by decide
example : (betrag13a .nichtigkeitsabteilungRekurs).am ⟨2026, 12, 24⟩ = some 58100 := by decide
example : (betrag13a .nichtigkeitsabteilungRevisionsrekurs).am ⟨2023, 8, 1⟩ = some 60000 := by decide
example : (betrag13a .nichtigkeitsabteilungRevisionsrekurs).am ⟨2025, 4, 1⟩ = some 73800 := by decide
example : (betrag13a .nichtigkeitsabteilungRevisionsrekurs).am ⟨2026, 12, 24⟩ = some 78000 := by decide
example : (betrag13a .rechtsanwaltskammer).am ⟨2023, 8, 1⟩ = some 58900 := by decide
example : (betrag13a .rechtsanwaltskammer).am ⟨2025, 4, 1⟩ = some 72500 := by decide
example : (betrag13a .rechtsanwaltskammer).am ⟨2026, 12, 24⟩ = some 76600 := by decide
example : (betrag13a .notariatskammer).am ⟨2023, 8, 1⟩ = some 41200 := by decide
example : (betrag13a .notariatskammer).am ⟨2025, 4, 1⟩ = some 50700 := by decide
example : (betrag13a .notariatskammer).am ⟨2026, 12, 24⟩ = some 53600 := by decide
example : (betrag13a .uebernahmeRekurs).am ⟨2023, 8, 1⟩ = some 1430000 := by decide
example : (betrag13a .uebernahmeRekurs).am ⟨2025, 4, 1⟩ = some 1759400 := by decide
example : (betrag13a .uebernahmeRekurs).am ⟨2026, 12, 24⟩ = some 1859800 := by decide
example : (betrag13a .uebernahmeRevisionsrekurs).am ⟨2023, 8, 1⟩ = some 1800000 := by decide
example : (betrag13a .uebernahmeRevisionsrekurs).am ⟨2025, 4, 1⟩ = some 2214600 := by decide
example : (betrag13a .uebernahmeRevisionsrekurs).am ⟨2026, 12, 24⟩ = some 2341000 := by decide
example : gebuehr13 .privatanklage true ⟨2026, 12, 24⟩ = some 37300 := by decide
example : gebuehr13 (.nichtigkeitsbeschwerde true) false ⟨2026, 12, 24⟩ = some 112200 := by decide
example : gebuehr13 (.berufung true) true ⟨2023, 7, 31⟩ = none := by decide
example : gebuehr13a .uebernahmeRekurs true ⟨2026, 12, 24⟩ = some 0 := by decide
example : gebuehr13a .uebernahmeRevisionsrekurs true ⟨2026, 12, 24⟩ = some 0 := by decide
example : gebuehr13a .patentamtEinseitig true ⟨2026, 12, 24⟩ = some 54300 := by decide
example : gebuehr13a .uebernahmeRekurs false ⟨2026, 12, 24⟩ = some 1859800 := by decide
example : gebuehr13a .uebernahmeRekurs true ⟨2023, 7, 31⟩ = none := by decide
example : rechtsmittelGebuehrParteien true 3 100 = 100 := by decide
example : rechtsmittelGebuehrParteien false 3 100 = 300 := by decide
example : rechtsmittelGebuehrParteien true 0 100 = 0 := by decide
example : gebuehr13 (.berufung false) false ⟨2026, 12, 24⟩ = none := by decide
example : gebuehr13 (.nichtigkeitsbeschwerde false) true ⟨2026, 12, 24⟩ = none := by decide
example : gegnerZahlt false true none 100 = none := by decide
example : gegnerZahlt true false none 100 = none := by decide
example : gegnerZahlt true true (some 75) 1000 = some 750 := by decide
example : gegnerZahlt true true none 1000 = some 500 := by decide

/-! ### Grenzfälle -/

example : gebuehr13 (.berufung true) true ⟨2023, 8, 1⟩ = some 0 := by decide
example : gebuehr13a .uebernahmeRekurs true ⟨2023, 8, 1⟩ = some 0 := by decide

end AustrianLawLean.GGG.TarifStrafUndBehoerden

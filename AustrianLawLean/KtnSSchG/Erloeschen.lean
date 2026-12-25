import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.Grundlagen.Wertung

/-!
# Kärntner Schischulgesetz: Zurücknahme und Erlöschen der Bewilligung (§§ 7 Abs 5, 13)

Fassung: RIS, Landesrecht Kärnten, geltende Fassung am 25. Dezember 2026, Gesetzesnummer 10000216. Dokumentnummern: § 7
`LKT40016792` (ab 9. 8. 2022), § 13 `LKT12004192` (ab 11. 6. 2010).

* **§ 7 Abs 5 K-SSchG:** „Stirbt der Bewilligungsinhaber, so erlischt die Bewilligung.“
* **§ 13 Abs 1 lit f K-SSchG:** Die Bewilligung ist zurückzunehmen, wenn der Inhaber den Betrieb „nicht innerhalb eines Jahres aufnimmt oder durch zwei aufeinanderfolgende Jahre aussetzt.“
* **§ 13 Abs 2 K-SSchG:** Bei Verlust der Eignung ist, „solange der Bewilligungsinhaber das 65. Lebensjahr noch nicht erreicht hat, von der Zurücknahme der Bewilligung abzusehen, wenn er trotzdem weiterhin imstande ist, den Betrieb seiner Schischule ohne Nachteile für diesen zu leiten.“
* **§ 13 Abs 3 K-SSchG:** Der Verzicht wirkt „mit dem Einlangen der Erklärung bei der Landesregierung oder mit dem in der Erklärung angegebenen Zeitpunkt.“

## Geltungsbeginn

`zuruecknahme`, `verzichtWirksam` und `absehen` geben für einen Tag vor dem 11. Juni 2010 (§ 13) `none` aus, `todErlischt`
vor dem 9. August 2022 (§ 7). Die früheren Fassungen sind nicht gelesen.

## Rechtsprechung

Abfrage im RIS am 25. Dezember 2026 (Normsuche ‚SchischulG Krnt‘ bei Vwgh, Lvwg und Justiz): keine Entscheidung zu den hier
modellierten Bestimmungen in der geltenden Fassung.

## Befunde

* **Die Ausnahme endet mit 65 (`ktn_absehen_grenze`):** Ab dem 65. Geburtstag gibt es das Absehen nach Abs 2 nicht mehr, auch
  wenn die Leitung ohne Nachteile möglich wäre. **Lesart:** ‚das 65. Lebensjahr erreicht‘ wie ‚vollendet‘.

## Nicht modelliert

* § 7 Abs 5 Satz 2 (Vertreter auf Antrag der Hinterbliebenen bis Saisonende), Abs 6 (Gesellschaften).
* § 13 Abs 1 lit a bis e: die Wertungen ‚wiederholt‘ und ‚schwerwiegend‘ sind Eingaben.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 7 Abs 5, 13 Kärntner Schischulgesetz (Zurücknahme, Verzicht, Altersgrenze 65) | `ktn_absehen_grenze`, `ktn_aussetzen_grenze`

namespace AustrianLawLean.KtnSSchG.Erloeschen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Inkrafttreten der Fassung des § 13. -/
def inkraft2010 : Datum := ⟨2010, 6, 11⟩

/-- Inkrafttreten der Fassung des § 7. -/
def inkraft2022 : Datum := ⟨2022, 8, 9⟩

/-- Die Gründe des § 13 Abs 1 lit a bis f. -/
structure Gruende where
  /-- lit a: persönliche oder sachliche Voraussetzung fehlt (ohne den Eignungsverlust, bei dem nach Abs 2 abzusehen ist). -/
  voraussetzungFehlt : Wertung
  /-- lit a: kein Geschäftsführer oder Leiter entgegen § 7 Abs 4 bestellt. -/
  keinNachfolger : Bool
  /-- lit a: wiederholt schwerwiegend gegen das Gesetz verstoßen. -/
  schwererVerstoss : Wertung
  /-- lit b: nicht persönlich geleitet (außer § 7 Abs 2, 4, 5). -/
  nichtPersoenlich : Wertung
  /-- lit c: erforderlichen Fortbildungslehrgang nicht besucht. -/
  fortbildungFehlt : Bool
  /-- lit d: festgestellte Mängel nicht fristgerecht behoben. -/
  maengelNichtBehoben : Bool
  /-- lit e: wiederholt wegen Übertretung bestraft. -/
  wiederholtBestraft : Wertung
  /-- lit f: Tag der Erteilung der Bewilligung. -/
  erteilt : Datum
  /-- lit f: Tag der Aufnahme des Betriebs; `none`: noch nicht aufgenommen. -/
  aufgenommen : Option Datum
  /-- lit f: aufeinanderfolgende volle Jahre der Aussetzung. -/
  ausgesetzteJahre : Nat

/-- § 13 Abs 1 lit f: nicht innerhalb eines Jahres ab der Erteilung aufgenommen (**Lesart:** das Jahr endet am Jahrestag) oder
    durch zwei aufeinanderfolgende Jahre ausgesetzt. Wurde erst nach dem Jahr aufgenommen, ist offen, ob das noch zur
    Zurücknahme führt. -/
def betriebRuht (tag : Datum) (g : Gruende) : Wertung :=
  let aufnahme : Wertung :=
    match g.aufgenommen with
    | some a => if Datum.le a (g.erteilt.plusJahre 1) then nein else offen
    | none => if Datum.lt (g.erteilt.plusJahre 1) tag then ja else nein
  oder aufnahme (ofBool (decide (2 ≤ g.ausgesetzteJahre)))

/-- § 13 Abs 1: Ist die Bewilligung zurückzunehmen? `voraussetzungFehlt` umfasst nicht den Eignungsverlust, von dem nach Abs 2
    abzusehen ist (`absehen`). Bewilligungen, die bei Inkrafttreten der Novelle LGBl Nr 34/2010 in Gebieten bestanden, die
    kein Schigebiet sind, bleiben aufrecht, solange die sonstigen Voraussetzungen vorliegen (Art II Abs 6): Dann ist das
    Fehlen des Schigebiets keine fehlende Voraussetzung. `none` vor dem 11. 6. 2010. -/
def zuruecknahme (tag : Datum) (g : Gruende) : Option Wertung :=
  if Datum.lt tag inkraft2010 then none
  else some <|
    oder g.voraussetzungFehlt (oder (ofBool g.keinNachfolger) (oder g.schwererVerstoss (oder g.nichtPersoenlich
      (oder (ofBool g.fortbildungFehlt) (oder (ofBool g.maengelNichtBehoben) (oder g.wiederholtBestraft (betriebRuht tag g)))))))

/-- § 13 Abs 2: Ist trotz fehlender körperlicher oder gesundheitlicher Eignung von der Zurücknahme abzusehen? Nur unter 65 und
    wenn die Leitung ohne Nachteile möglich ist. `none` vor dem 11. 6. 2010. -/
def absehen (geburt tag : Datum) (leitungOhneNachteile : Wertung) : Option Wertung :=
  if Datum.lt tag inkraft2010 then none
  else some (und (ofBool (!Datum.vollendetAmAnfang geburt tag 65)) leitungOhneNachteile)

/-- § 13 Abs 3: Ab wann wirkt der Verzicht? Mit dem Einlangen oder mit dem in der Erklärung genannten Tag (ein früherer als das
    Einlangen ist nicht möglich: **Lesart**). `none` vor dem 11. 6. 2010. -/
def verzichtWirksam (einlangen : Datum) (genannt : Option Datum) : Option Datum :=
  if Datum.lt einlangen inkraft2010 then none
  else some <| match genannt with
    | none => einlangen
    | some d => if Datum.lt d einlangen then einlangen else d

/-- § 7 Abs 5: Mit dem Tod einer natürlichen Person als Inhaber erlischt die Bewilligung (juristische Personen, Abs 6, sind
    nicht erfasst). Ausgewiesen: keine Rechnung. `none` vor dem 9. 8. 2022. -/
def todErlischt (tag : Datum) : Option Bool :=
  if Datum.lt tag inkraft2022 then none else some true

/-! ## Sätze und Beispiele -/

/-- Muster: kein Grund. -/
def musterGruende : Gruende := ⟨nein, false, nein, nein, false, false, nein, ⟨2015, 1, 1⟩, some ⟨2015, 12, 1⟩, 0⟩

/-- Unter 65 ist abzusehen, ab dem 65. Geburtstag nicht. -/
theorem ktn_absehen_grenze :
    absehen ⟨1961, 2, 1⟩ ⟨2026, 1, 31⟩ ja = some ja ∧ absehen ⟨1961, 2, 1⟩ ⟨2026, 2, 1⟩ ja = some nein ∧
    absehen ⟨1961, 2, 1⟩ ⟨2026, 1, 31⟩ offen = some offen ∧ absehen ⟨1961, 2, 1⟩ ⟨2010, 6, 10⟩ ja = none := by
  decide +kernel

/-- Aussetzen: ein Jahr genügt nicht, zwei Jahre schon; ohne Aufnahme erst nach dem Jahrestag der Erteilung. -/
theorem ktn_aussetzen_grenze :
    zuruecknahme ⟨2026, 1, 1⟩ musterGruende = some nein ∧
    zuruecknahme ⟨2026, 1, 1⟩ { musterGruende with ausgesetzteJahre := 1 } = some nein ∧
    zuruecknahme ⟨2026, 1, 1⟩ { musterGruende with ausgesetzteJahre := 2 } = some ja ∧
    zuruecknahme ⟨2026, 1, 1⟩ { musterGruende with erteilt := ⟨2025, 1, 1⟩, aufgenommen := none } = some nein ∧
    zuruecknahme ⟨2026, 1, 2⟩ { musterGruende with erteilt := ⟨2025, 1, 1⟩, aufgenommen := none } = some ja ∧
    zuruecknahme ⟨2026, 1, 1⟩ { musterGruende with aufgenommen := some ⟨2016, 1, 1⟩ } = some nein ∧
    zuruecknahme ⟨2026, 1, 1⟩ { musterGruende with aufgenommen := some ⟨2016, 1, 2⟩ } = some offen ∧
    zuruecknahme ⟨2026, 1, 1⟩ { musterGruende with maengelNichtBehoben := true } = some ja ∧
    zuruecknahme ⟨2026, 1, 1⟩ { musterGruende with fortbildungFehlt := true } = some ja ∧
    zuruecknahme ⟨2026, 1, 1⟩ { musterGruende with schwererVerstoss := offen } = some offen ∧
    zuruecknahme ⟨2010, 6, 10⟩ musterGruende = none := by
  decide

/-- Verzicht: mit dem Einlangen, oder mit dem späteren genannten Tag. -/
example :
    verzichtWirksam ⟨2026, 3, 1⟩ none = some ⟨2026, 3, 1⟩ ∧ verzichtWirksam ⟨2026, 3, 1⟩ (some ⟨2026, 4, 30⟩) = some ⟨2026, 4, 30⟩ ∧
    verzichtWirksam ⟨2026, 3, 1⟩ (some ⟨2026, 1, 1⟩) = some ⟨2026, 3, 1⟩ ∧ todErlischt ⟨2026, 1, 1⟩ = some true := by
  decide

end AustrianLawLean.KtnSSchG.Erloeschen

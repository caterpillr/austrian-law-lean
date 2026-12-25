import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.LandesProstitution.Gemeinsam
import AustrianLawLean.NOeProstG.Querschnitt

/-!
# NÖ Prostitutionsgesetz (Verfahren: Anzeigepflicht, Strafen neben dem Strafrecht, Überwachung, verdeckter Einsatz)

Fassung: RIS, Landesrecht konsolidiert Niederösterreich, „Fassung vom 25.12.2026“; Gesetzesnummer 20000520. Dokumentnummern:
§ 4 LNO40055596, § 6 LNO40055598, § 9 LNO40055602, § 10 LNO40055603 (je in Kraft seit 14. April 2021). Abgefragt am
25. Dezember 2026.

§ 4 NÖ Prostitutionsgesetz: „Verfügungsberechtigte über Gebäude, Gebäudeteile oder Räumlichkeiten, in denen die Prostitution durch
eine oder mehrere Personen wiederkehrend angebahnt oder ausgeübt werden soll, müssen dies unter Angabe des Vor- und Familiennamens,
des Geburtsdatums, des Wohnortes und der Staatsbürgerschaft der Betreiberin oder des Betreibers des Prostitutionslokales vorher der
Gemeinde schriftlich anzeigen.“

§ 6 Abs 2 NÖ Prostitutionsgesetz: „Keine Verwaltungsübertretung liegt vor, wenn die jeweilige Tathandlung (Unterlassung) zugleich
den Tatbestand einer in die Zuständigkeit der Gerichte fallenden strafbaren Handlung bildet.“

§ 9 Abs 4 NÖ Prostitutionsgesetz: „Auf Verlangen ist den Betroffenen binnen 24 Stunden eine Bescheinigung über die Vornahme der
Amtshandlung mit Angabe der Gründe dafür auszustellen.“

§ 9 Abs 5 NÖ Prostitutionsgesetz: „Der Einsatz von Organen des öffentlichen Sicherheitsdienstes, die ihre amtliche Stellung oder
ihren Auftrag weder offen legen noch erkennen lassen, ist nur zulässig, wenn und soweit ein begründeter Verdacht für eine strafbare
Tat gemäß § 6 vorliegt und dies zur Ermittlung oder Aufklärung einer strafbaren Tat gemäß § 6 erforderlich ist.“

§ 10 Abs 1 NÖ Prostitutionsgesetz: „Dieses Gesetz tritt am 1. Oktober 1984 in Kraft.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

* VwGH 29. 4. 2015, Ro 2014/03/0071, ECLI:AT:VWGH:2015:RO2014030071.J03 (zu § 4 in der Fassung von 1984): Die Anzeige ist ein
  Anbringen nach § 13 AVG; ist die Anbahnung oder Ausübung nach einer (auch später erlassenen) Verordnung der Gemeinde
  unzulässig, hat die Behörde sie der anzeigenden Partei mit Bescheid zu untersagen. Die Untersagung ist nicht modelliert.
* VwGH 18. 5. 2010, 2007/09/0203, ECLI:AT:VWGH:2010:2007090203.X02 (zu §§ 4 und 6 Z 2 in der Fassung von 1984, zur Frage,
  was eine geschlechtliche Handlung ist). Unter den Treffern der Abfrage nach ‚ProstG NÖ 1984 §6‘ (25. Dezember 2026) betrifft keiner
  § 6 Abs 2; zu § 9 wurde nicht eigens abgefragt.

## Geltungsbeginn

* Das Gesetz gilt seit 1. Oktober 1984. Die Bestimmungen gelten in der Fassung LGBl. Nr. 27/2021 seit 14. April 2021; die
  früheren Fassungen sind nicht gelesen, die Funktionen mit Stichtag geben davor `none`.

## Befunde

* **Die Anzeige muss vorher kommen:** Ein Tag nach der Aufnahme ist zu spät (`anzeige_vorher`); am selben Tag sagt der Text nichts
  über die Uhrzeit, das Ergebnis bleibt offen.
* **Der verdeckte Einsatz braucht Verdacht und Erforderlichkeit, beides** (`verdeckt_nur_mit_beidem`).

## Nicht modelliert

* Die Untersagung mit Bescheid nach einer Anzeige (VwGH Ro 2014/03/0071), § 4 Satz 2 (juristische Personen: Daten), § 5 (Verordnungen der Gemeinde), § 7 und § 8 (Mitwirkung, Daten), § 9 Abs 1 bis 3
  (Befugnisse), § 10 Abs 2 (Verordnungen vor dem Inkrafttreten). § 10 Abs 3 ist in `NOeProstG.Querschnitt`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 4, 6 Abs 2, 9 Abs 4 und 5 NÖ Prostitutionsgesetz | `anzeige_vorher`, `verdeckt_nur_mit_beidem`

namespace AustrianLawLean.NOeProstG.Verfahren

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.LandesProstitution.Gemeinsam (zeitfolge)

/-- Die Fassung LGBl. Nr. 27/2021 gilt am Stichtag: seit 14. April 2021. -/
def ab2021 (t : Datum) : Bool := zeitfolge ⟨2021, 4, 14⟩ t

/-- § 4 Satz 1: Ist die schriftliche Anzeige an die Gemeinde „vorher“ erfolgt? `anzeige`: der Tag des Einlangens (`none`: keine
Anzeige), `beginn`: der Tag, ab dem in den Räumen wiederkehrend angebahnt oder ausgeübt wird. Am selben Tag bleibt das Ergebnis
`offen`. `none`: Beginn vor der Fassung 2021. -/
def anzeigeVorher (anzeige : Option Datum) (beginn : Datum) : Option Wertung :=
  if ab2021 beginn then
    some (match anzeige with
      | none => .nein
      | some a => if Datum.lt a beginn then .ja else if Datum.le a beginn then .offen else .nein)
  else none

theorem anzeige_vorher :
    anzeigeVorher (some ⟨2026, 3, 1⟩) ⟨2026, 3, 2⟩ = some .ja ∧
    anzeigeVorher (some ⟨2026, 3, 2⟩) ⟨2026, 3, 2⟩ = some .offen ∧
    anzeigeVorher (some ⟨2026, 3, 3⟩) ⟨2026, 3, 2⟩ = some .nein ∧
    anzeigeVorher none ⟨2026, 3, 2⟩ = some .nein ∧
    anzeigeVorher none ⟨2021, 4, 13⟩ = none := by decide

/-- § 6 Abs 1 mit Abs 2: Höchststrafe in Euro, wenn die Tat eine Verwaltungsübertretung ist; sonst `none`: Die Tat ist gerichtlich
strafbar (dann keine Verwaltungsübertretung) oder liegt vor dem 14. April 2021. -/
def hoechststrafeNebenStrafrecht (tat : Datum) (gerichtlichStrafbar wiederholt : Bool) : Option Nat :=
  if ab2021 tat && !gerichtlichStrafbar then some (NOeProstG.hoechststrafe wiederholt) else none

example : hoechststrafeNebenStrafrecht ⟨2026, 1, 1⟩ false false = some 3600 := by decide
example : hoechststrafeNebenStrafrecht ⟨2026, 1, 1⟩ false true = some 7200 := by decide
example : hoechststrafeNebenStrafrecht ⟨2026, 1, 1⟩ true false = none := by decide
example : hoechststrafeNebenStrafrecht ⟨2021, 4, 13⟩ false false = none := by decide

/-- § 6 Abs 2: Liegt eine Verwaltungsübertretung vor? Nein, wenn die Tat auch gerichtlich strafbar ist. `tatbestandNach6`: die Tat
erfüllt einen Tatbestand des § 6 Abs 1 (Tatsache). -/
def uebertretungVor (tat : Datum) (tatbestandNach6 gerichtlichStrafbar : Bool) : Option Bool :=
  if ab2021 tat then some (tatbestandNach6 && !gerichtlichStrafbar) else none

example : uebertretungVor ⟨2026, 1, 1⟩ true true = some false := by decide
example : uebertretungVor ⟨2026, 1, 1⟩ true false = some true := by decide

/-- § 9 Abs 4: Ist die auf Verlangen auszustellende Bescheinigung noch binnen 24 Stunden ausgestellt? `stunden`: Stunden seit dem
Verlangen (Lesart: die Frist läuft ab dem Verlangen; der Text sagt nur „binnen 24 Stunden“). -/
def bescheinigungRechtzeitig (stichtag : Datum) (stunden : Nat) : Option Bool :=
  if ab2021 stichtag then some (decide (stunden ≤ 24)) else none

example : bescheinigungRechtzeitig ⟨2026, 1, 1⟩ 24 = some true ∧ bescheinigungRechtzeitig ⟨2026, 1, 1⟩ 25 = some false ∧
    bescheinigungRechtzeitig ⟨2021, 4, 13⟩ 1 = none := by decide

/-- § 9 Abs 5: Zulässigkeit des verdeckten Einsatzes. `verdacht`: begründeter Verdacht einer Tat nach § 6; `erforderlich`: zur
Ermittlung oder Aufklärung erforderlich. „nur … wenn und soweit“: Fehlt eines, ist er unzulässig (`nein`); liegen beide vor, ist er
damit noch nicht in jedem Umfang zulässig („soweit“), das Ergebnis bleibt `offen`. -/
def verdecktZulaessig (stichtag : Datum) (verdacht erforderlich : Wertung) : Option Wertung :=
  if ab2021 stichtag then some (if Wertung.und verdacht erforderlich = .nein then .nein else .offen) else none

theorem verdeckt_nur_mit_beidem (w : Wertung) :
    verdecktZulaessig ⟨2026, 1, 1⟩ .nein w = some .nein ∧ verdecktZulaessig ⟨2026, 1, 1⟩ w .nein = some .nein ∧
    verdecktZulaessig ⟨2026, 1, 1⟩ .ja .ja = some .offen := by
  cases w <;> decide

end AustrianLawLean.NOeProstG.Verfahren

import AustrianLawLean.Grundlagen.Bienenfrist

/-!
# Kärntner Bienenwirtschaftsgesetz (K-BiWG): Meldepflichten, Wanderung, Wanderbescheinigung (§ 5, § 7, § 8, § 9)

Fassung: RIS, Landesrecht Kärnten, Fassung vom 25. Dezember 2026, CC BY 4.0. Kärntner Bienenwirtschaftsgesetz (Gesetzesnummer
`20000208`, LGBl.Nr. 63/2007). Dokumentnummern: § 5 `LKT40012608`, § 7 `LKT40005220`, § 8 `LKT40005221`, § 9 `LKT40009219`.

Zitate (wörtlich, Fassung vom 25. Dezember 2026):
* **§ 5 Abs 2 Satz 1:** „Die Bienenhalter sind verpflichtet, dem Bürgermeister bis längstens 15. April jeden Jahres den
  Standort, die Anzahl und, sofern andere Bienenvölker als jene der Rasse “Carnica” (Apis mellifera carnica) gehalten werden,
  die Rasse der Bienenvölker bekannt zu geben.“
* **§ 7 Abs 2:** „Die Wanderung mit Bienen innerhalb des Gebietes der Gemeinde des Standortes des Heimbienenstandes unterliegt
  nicht den Vorschriften dieses Abschnittes.“
* **§ 8 Abs 1:** „Die beabsichtigte Aufstellung von Wanderbienenständen ist dem Bürgermeister der Gemeinde, in der der
  Bienenstand aufgestellt werden soll, vom Bienenhalter längstens zwei Wochen vor der geplanten Aufstellung des Bienenstandes
  unter Vorlage einer Wanderbescheinigung sowie unter Angabe des Ortes der geplanten Aufstellung und der Anzahl der Bienenstöcke
  anzuzeigen.“
* **§ 9 Abs 1 Satz 2:** „Die Gültigkeitsdauer der Wanderbescheinigung ist auf das jeweilige Kalenderjahr beschränkt.“

## Rechtsprechung

Abgefragt am 25. Dezember 2026 im RIS (Suchworte ‚Bienenwanderung‘ und ‚Wanderbienenstand‘; Vwgh, Lvwg, Justiz, Vfgh): zu §§ 5,
7, 8 und 9 keine Rechtssätze; die Lvwg-Treffer (KLVwG-1175/12/2021, KLVwG-1830/20/2020) betreffen §§ 12 und 18.
Beim LVwG zusätzlich im Entscheidungstext (25. Dezember 2026, alle Treffer angesehen) nach ‚Bienenstand‘, ‚Bienenzucht‘, ‚Bienenzuchtgesetz‘, ‚Bienenhaltung‘, ‚Bienenwanderung‘, ‚Wanderbienenstand‘, ‚Heimbienenstand‘ und ‚Belegstelle‘, ‚Bienenwirtschaftsgesetz‘ und ‚Bienenrasse‘:
zu §§ 7 bis 9 keine Entscheidung gefunden; LVwG Kärnten 17. 10. 2023, KLVwG-741/13/2023, betrifft § 5 Abs 4 und §§ 11 und 17.

**Annahmen (Lesarten):** (1) ‚Längstens zwei Wochen vor‘ liest das Modell als Vorlauf von wenigstens 14 Tagen (eine spätere
Anzeige ist nach dem Wortlaut verspätet); die Wendung ‚längstens‘ könnte auch als frühester Zeitpunkt verstanden werden, das
Modell folgt der Ordnung der Vorschrift (Anzeige mit Zeit für die Untersagung binnen einer Woche). (2) Die Wochenfrist des § 8
Abs 2 beginnt mit dem Einlangen; ob ihr Ende auf einem freien Tag rückt, ist offen. (3) Die Ausnahme für die Wanderung in der
Heimatgemeinde erfasst §§ 8 und 9, weil sie ‚dieses Abschnittes‘ (III) gilt; § 9 Abs 1 nennt ‚jede Wanderung innerhalb
Kärntens‘, das Modell folgt § 7 Abs 2 als der spezielleren Regel. (4) Die Bescheinigung gilt im Kalenderjahr ihrer Ausstellung.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt): § 7 Abs 2 nimmt die Wanderung in der Heimatgemeinde
vom ganzen III. Abschnitt aus, § 9 Abs 1 Satz 1 verlangt die Wanderbescheinigung für ‚jede Wanderung mit Bienen innerhalb
Kärntens‘. § 9 Abs 3 lässt bei einer fremden Bescheinigung die Vorlage der Entscheidung nach § 11 entfallen, Abs 1 lit. e
verlangt ihre Angabe.

## Geltungsbeginn

§§ 7 und 8 gelten seit 1. Jänner 2008, § 9 (`LKT40009219`) seit 1. Jänner 2014 und § 5 (`LKT40012608`) seit 1. Dezember 2018.
Die Rechnungen zu § 8 und § 9 antworten ab 1. Jänner 2014, die zu § 5 ab 1. Dezember 2018; für frühere Tage `none`.
Rechnungen ohne Tag als Eingabe (Untersagungsgründe, Bescheinigung) beschreiben die Fassung vom 25. Dezember 2026. Fristrechnungen antworten erst für Tage ab 2000 (`Grundlagen.Bienenfrist`),
auch wenn die Bestimmung länger gilt.

## Nicht modelliert

§ 5 Abs 1 (‚unverzüglich‘ melden: keine Frist in Tagen), § 5 Abs 3 bis 5 (Kennzeichnung, Aufsicht, Beförderung), die Übermittlung der Daten, § 9 Abs 4 (Verordnung über Form und
Kennzeichnung), § 10 (Ermächtigung von Ausstellungsstellen), § 6 (Raubbienen, im Kern wie in `VbgBZG.Zucht`).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 5, 7, 8, 9 K-BiWG | `ktn_anzeige_zwei_wochen`, `ktn_heimatgemeinde_frei`

namespace AustrianLawLean.KtnBiWG.Wanderung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Datum
open AustrianLawLean.Grundlagen.Bienenfrist
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Geltungsbeginn der modellierten Fassung. -/
def geltungsbeginn : Datum := ⟨2014, 1, 1⟩

/-- § 7 Abs 2: Unterliegt die Wanderung den §§ 7 bis 10? Nur außerhalb der Gemeinde des Heimbienenstandes. -/
def unterliegtAbschnitt (innerhalbHeimatgemeinde : Bool) : Bool := !innerhalbHeimatgemeinde

/-- § 8 Abs 1: Ist die Anzeige am Tag `anzeige` für eine Aufstellung am Tag `aufstellung` rechtzeitig (zwei Wochen Vorlauf)? -/
def anzeigeRechtzeitig (anzeige aufstellung : Datum) : Option Wertung :=
  if le geltungsbeginn anzeige then vorlaufW 14 anzeige aufstellung else none

/-- § 8 Abs 2: Ist die Untersagung (oder die Auflage) am Tag `bescheid` noch innerhalb einer Woche nach Einlangen der Anzeige? -/
def untersagungRechtzeitig (einlangen bescheid : Datum) : Option Wertung :=
  if le geltungsbeginn einlangen && le einlangen bescheid then bisW (plusTage einlangen 7) bescheid else none

/-- § 8 Abs 2: Die Aufstellung ist zu untersagen, wenn keine Wanderbescheinigung vorliegt oder §§ 4, 12 oder 13 verletzt
würden, sofern sich die Einhaltung nicht durch Bedingungen oder Auflagen sichern lässt. -/
def untersagen (bescheinigungVorgelegt verletztGesetz durchAuflagenSicherbar : Bool) : Bool :=
  !bescheinigungVorgelegt || (verletztGesetz && !durchAuflagenSicherbar)

/-- Die Unterlagen des § 9 Abs 2. `krankheitsfreiJahr`: Jahr der Bescheinigung über die Freiheit von anzeigepflichtigen
Krankheiten, `none`: keine; `andereRasse`: nicht nur Carnica; `entscheidung11`: die Entscheidung nach § 11 liegt vor;
`fremdeBescheinigung`: eine entsprechende Bescheinigung eines anderen Bundeslandes, EU-Staats oder EWR-Staats. -/
structure Unterlagen where
  krankheitsfreiJahr : Option Nat
  /-- § 9 Abs 2 lit a, zweite Form: eine gültige Bescheinigung nach Art 8 lit b der Richtlinie 92/65/EWG (kein Jahr genannt). -/
  euBescheinigung : Bool
  versichert : Bool
  andereRasse : Bool
  entscheidung11 : Bool
  fremdeBescheinigung : Bool

/-- § 9 Abs 1 bis 3: Sind die Voraussetzungen für die Ausstellung im Jahr `jahr` erfüllt? Eine fremde Bescheinigung ersetzt
die Vorlage der Unterlagen nach Abs 2 lit. a bis c (Abs 3), also auch der Entscheidung nach § 11. Bei anderen Rassen ohne
diese Entscheidung verlangt aber Abs 1 lit. e ihre Angabe in der Bescheinigung: dann `offen`. -/
def bescheinigungAuszustellen (jahr : Nat) (u : Unterlagen) : Wertung :=
  if !(u.fremdeBescheinigung || ((u.krankheitsfreiJahr == some jahr || u.euBescheinigung) && u.versichert)) then .nein
  else if !u.andereRasse || u.entscheidung11 then .ja
  else if u.fremdeBescheinigung then .offen
  else .nein

/-- § 9 Abs 1 Satz 2: Gilt eine im Jahr `ausgestellt.jahr` ausgestellte Bescheinigung am Tag `tag`? -/
def bescheinigungGilt (ausgestellt tag : Datum) : Bool := le ausgestellt tag && tag.jahr == ausgestellt.jahr

/-- § 5 Abs 2: Ist die jährliche Meldung am Tag `meldung` rechtzeitig (bis längstens 15. April)? -/
def jahresmeldungRechtzeitig (meldung : Datum) : Option Wertung :=
  if le ⟨2018, 12, 1⟩ meldung then bisW ⟨meldung.jahr, 4, 15⟩ meldung else none

/-- § 8 Abs 1 und 2: zwei Wochen Vorlauf, eine Woche für die Untersagung. -/
theorem ktn_anzeige_zwei_wochen :
    anzeigeRechtzeitig ⟨2027, 5, 3⟩ ⟨2027, 5, 17⟩ = some .ja ∧ anzeigeRechtzeitig ⟨2027, 5, 3⟩ ⟨2027, 5, 16⟩ = some .nein ∧
    anzeigeRechtzeitig ⟨2013, 5, 3⟩ ⟨2013, 6, 17⟩ = none ∧
    untersagungRechtzeitig ⟨2027, 5, 3⟩ ⟨2027, 5, 10⟩ = some .ja ∧
    untersagungRechtzeitig ⟨2027, 5, 3⟩ ⟨2027, 5, 11⟩ = some .nein := by decide +kernel

/-- § 7 Abs 2 und § 8 Abs 2: In der Heimatgemeinde gelten die Regeln nicht; Untersagung ohne Bescheinigung, sonst nur, wenn
Auflagen die Verletzung nicht sichern. -/
theorem ktn_heimatgemeinde_frei :
    unterliegtAbschnitt true = false ∧ unterliegtAbschnitt false = true ∧
    untersagen false false true = true ∧ untersagen true false false = false ∧
    untersagen true true true = false ∧ untersagen true true false = true := by decide

/-- § 9: Die Seuchenbescheinigung des Sachverständigen muss aus dem laufenden Jahr sein, die Bescheinigung nach Art 8 lit b
ersetzt sie; eine fremde Bescheinigung ersetzt die Vorlage; fehlt bei anderen Rassen dann die
Entscheidung nach § 11, ist es offen; die Gültigkeit endet mit dem Jahr. -/
theorem ktn_wanderbescheinigung :
    bescheinigungAuszustellen 2027 ⟨some 2027, false, true, false, false, false⟩ = .ja ∧
    bescheinigungAuszustellen 2027 ⟨some 2026, false, true, false, false, false⟩ = .nein ∧
    bescheinigungAuszustellen 2027 ⟨some 2027, false, true, true, false, false⟩ = .nein ∧
    bescheinigungAuszustellen 2027 ⟨some 2027, false, true, true, true, false⟩ = .ja ∧
    bescheinigungAuszustellen 2027 ⟨none, false, false, false, false, true⟩ = .ja ∧
    bescheinigungAuszustellen 2027 ⟨none, false, false, true, false, true⟩ = .offen ∧
    bescheinigungAuszustellen 2027 ⟨none, true, true, false, false, false⟩ = .ja ∧
    bescheinigungAuszustellen 2027 ⟨some 2026, true, true, false, false, false⟩ = .ja ∧
    bescheinigungAuszustellen 2027 ⟨none, true, false, false, false, false⟩ = .nein ∧
    bescheinigungGilt ⟨2027, 3, 1⟩ ⟨2027, 12, 31⟩ = true ∧ bescheinigungGilt ⟨2027, 3, 1⟩ ⟨2028, 1, 1⟩ = false := by decide

/-- § 5 Abs 2: bis 15. April (ein Donnerstag 2027). -/
theorem ktn_jahresmeldung :
    jahresmeldungRechtzeitig ⟨2027, 4, 15⟩ = some .ja ∧ jahresmeldungRechtzeitig ⟨2027, 4, 16⟩ = some .nein := by decide +kernel

end AustrianLawLean.KtnBiWG.Wanderung

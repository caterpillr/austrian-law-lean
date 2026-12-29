import AustrianLawLean.Grundlagen.GrundverkehrFrist

/-!
# Salzburger Jagdgesetz 1993: Neufeststellung, Teilung, Jagdeinschluss, Vorpachtrecht und Abrundung (§§ 15 bis 18)

Fassung: RIS, geltende Fassung am 28. Dezember 2026 (CC BY 4.0). Jagdgesetz 1993 (Gesetzesnummer 10000930): § 15
(`LSB40016896`, seit 1. März 2015), § 16 (`LSB12008341`, seit 1. Jänner 1994), § 17 (`LSB40023011`, seit 16. Oktober 2019),
§ 18 (`LSB40016898`, seit 1. März 2015).

* **§ 15 Abs 2 (Auszug):** „Jedenfalls ist ein Übersichtsplan des Jagdgebietes oder der Änderung im Katastermaßstab und ein Grundbuchauszug, der nicht älter als sechs Monate sein darf, vorzulegen.“
* **§ 15 Abs 6 (Auszug):** „Stimmen alle betroffenen Jagdgebietsinhaber und Jagdinhaber den Änderungen zu, können diese auch mit einem Zeitpunkt während der laufenden Jagdperiode in Wirksamkeit gesetzt werden.“
* **§ 16 Abs 1 (Auszug):** „wenn die Fläche der sich ergebenden Gemeinschaftsjagdgebiete für eine zweckmäßige Ausübung der Jagd geeignet ist, diese Teile untereinander räumlich klar abtrennbar und jeweils mindestens 300 ha groß sind.“
* **§ 17 Abs 1 (Auszug):** „Diese Änderungen werden mit Beginn der nächstfolgenden Jagdperiode wirksam, wenn der Antrag bis spätestens sechs Monate vor Ablauf der laufenden Jagdperiode bei der Behörde einlangt.“
* **§ 17 Abs 2 (Auszug):** „Ein Jagdeinschluß ist gegeben, wenn ein das Ausmaß von 115 ha nicht erreichender Teil eines Gemeinschaftsjagdgebietes entweder“
* **§ 17 Abs 3 Z 1 (Auszug):** „a) sein (ihr) Eigentumsanteil oder Miteigentumsanteil an der Fläche des Jagdeinschlusses mindestens ein Drittel beträgt und b) das Eigenjagdgebiet zusammenhängend zumindest an ein Fünftel des Umfangs des Jagdeinschlusses grenzt;“
* **§ 18 Abs 3:** „Durch die Abrundung, den Austausch oder die Angliederung von Jagdgebietsteilen dürfen die betroffenen Jagdgebiete nach Vornahme der Abrundung oder des Austausches nicht unter ein Mindestausmaß von 115 ha herabgesetzt werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Jagdperiode

§ 5: neun Jahre, Jagdjahr gleich Kalenderjahr. § 162 Abs 12: Die 2019 laufende Jagdperiode begann am 1. Jänner 2016; die
folgende beginnt daher am 1. Jänner 2025 und endet am 31. Dezember 2033.

## Geltungsbeginn

Das Gesetz trat am 1. Jänner 1994 in Kraft (§ 161 Abs 1). Jede Funktion mit `stichtag` rechnet nur ab dem Beginn der hier
zitierten Fassung und sagt davor `none`; die früheren Fassungen (etwa § 17 Abs 3 vor dem 16. Oktober 2019) sind nicht
modelliert. § 17 Abs 3 einer früheren Fassung hat der VfGH aufgehoben (VfSlg 15.579/1999; VwGH 2000/03/0246).

## Frühjahr 2020

Die Zweimonatsfrist der Behörde nach § 18 Abs 1 kann nach § 1 Abs 1 oder § 2 Abs 1 Z 2 COVID-19-VwBG (`NOR40222502`,
`NOR40222503`) verlängert worden sein; ein sonst zu später Tag bis dahin ist `offen`. Der Antrag nach § 17 Abs 1 endet am
30. Juni vor der nächsten Jagdperiode (2024 und 2033) und berührt 2020 nicht. Das Alter des Grundbuchauszugs (§ 15 Abs 2) ist
keine Frist, in der jemand handeln muss.

## Rechtsprechung

Abfrage der Rechtssätze des VwGH unter „JagdG Slbg 1993“ am 28. Dezember 2026.
VwGH Ra 2018/03/0035, ECLI:AT:VWGH:2018:RA2018030035.L06.1: Ein bloßer Punktzusammenhang ändert nichts daran, dass die Flächen
einen Jagdeinschluss bilden; dort auch: Längenzüge bewirken keine vollständige Umschließung. Umschlossen heißt in
`jagdeinschluss` also: ohne Längenzug, ein Punktzusammenhang ist ohne Bedeutung (Eingabe `umschlossen`).
VwGH Ra 2018/03/0035, ECLI:AT:VWGH:2018:RA2018030035.L12: Die Eignung zur Mitbewirtschaftung ist kein Zuteilungskriterium
(`vorpachtberechtigt` kennt sie nicht).
VwGH 2012/03/0132, ECLI:AT:VWGH:2014:2012030132.X01: Eine Abrundung darf nur für die laufende Jagdperiode verfügt werden
(Fassung vor dem 1. März 2015; zum Einvernehmen siehe Spannungen).

## Spannungen

### Abrundung in der laufenden Jagdperiode: Verweis auf § 15 Abs 6 und Rechtssatz zur früheren Fassung
**Art:** Novelle

**Wortlaut:** § 18 Abs 2: „Für das Verfahren gilt § 15 Abs 4 bis 6 sinngemäß.“ § 15 Abs 6 in der geltenden Fassung lässt eine
Wirkung während der laufenden Periode zu, wenn alle betroffenen Jagdgebietsinhaber und Jagdinhaber zustimmen (`LSB40016898`, `LSB40016896`).

**Rechtsprechung:** VwGH 2012/03/0132, ECLI:AT:VWGH:2014:2012030132.X01: »für eine Abrundung nach § 18 Abs 2 Slbg JagdG 1993 während der laufenden Jagdperiode eine einvernehmliche Antragstellung iSd § 15 Abs 5 Slbg JagdG 1993 nicht erforderlich ist«

**Modell:** ohne Zustimmung aller `offen` (`abrundung_ohne_einvernehmen`).

## Befunde

* **Ein Jagdeinschluss beginnt unter 115 ha** (`einschluss_grenze_sbg`), und dieselbe Zahl ist die Untergrenze für die
  Abrundung (`abrundung_grenze`).
* **Zwei gleich starke Bewerber lässt das Modell offen** (`vorpacht_gleichstand`): § 17 Abs 3a entscheidet nach Anteil,
  dann nach der längeren Grenze, und als letzten Maßstab wieder nach der Länge der Grenze. Sind beide gleich, löst auch er
  nichts. Ob dann ein Dritter mit längerer Grenze zum Zug kommt, der den Anteil nicht erreicht, lässt das Modell offen.
* **Der Antrag auf Änderung des Vorpachtrechts am 30. Juni 2033** (ein Donnerstag) wirkt für die am 31. Dezember 2033
  endende Periode noch für die
  nächste (`vorpachtantrag_grenze`, **Lesart**: sechs Monate vor Ablauf sind 1. Juli bis 31. Dezember).

## Nicht modelliert

* § 12 bis § 14 (Zusammenhang und Bildung der Gebiete), § 15a (Verfahren von Amts wegen), § 15 Abs 3 bis 5 und 7.
* § 16 Abs 2 bis 4 (Vereinigung, Verfügung von Amts wegen, Anhörungen).
* § 17 Abs 3 Z 2 und 3 (Agrargemeinschaft): nur als Eingabe `erfuellt` eines Bewerbers; Abs 5 bis 8 (Beschwerde,
  Vertragsinhalt, Zutritt, Übergang).
* § 18 Abs 1 Satz 1 und 2 und Abs 2 (Austausch und Pachtzins).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 15 bis 18 Salzburger Jagdgesetz 1993 (Teilung, Jagdeinschluss, Vorpachtrecht, Abrundung) | `einschluss_grenze_sbg`, `vorpacht_gleichstand`

namespace AustrianLawLean.SbgJagdG.Jagdgebiet

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (argKalender Fristfunktion rechtzeitigMitOderOhneVerschiebung)
open AustrianLawLean.Grundlagen.GrundverkehrFrist (offenBis beruehrt2020 endeMitOderOhne verlaengertEntscheidung spaeter)

/-- Ab wann die Fassungen von 2015 und 2019 gelten. -/
def seit2015 : Datum := ⟨2015, 3, 1⟩
/-- § 17 in der geltenden Fassung. -/
def seit2019 : Datum := ⟨2019, 10, 16⟩

/-- § 15 Abs 2: Der Grundbuchauszug darf nicht älter als sechs Monate sein. Vorgelegt am `vorlage`, ausgestellt am
`ausgestellt` (**Lesart**: sechs Monate nach Kalendermonaten, der Tag sechs Monate nach der Ausstellung zählt noch). -/
def auszugAktuell (stichtag ausgestellt vorlage : Datum) : Option Bool :=
  if Datum.lt stichtag seit2015 then none else some (Datum.le vorlage (Datum.plusMonate ausgestellt 6))

/-- § 16 Abs 1: eine Fläche, die durch die Teilung entsteht. -/
structure Teil where
  /-- Größe in Hektar (abgerundet). -/
  ha : Nat
  /-- Räumlich abgesondert gelegen (nur für die Ausnahme von 300 ha). -/
  abgesondert : Bool
  /-- Keine jagdbetriebliche Beeinträchtigung für eines der entstehenden Gebiete (nur für die Ausnahme). -/
  ohneBeeintraechtigung : Wertung

/-- § 16 Abs 1: erfüllt ein Teil die Größe: ab 300 ha ja; ab 115 ha nur abgesondert und ohne Beeinträchtigung. -/
def Teil.gross (t : Teil) : Wertung :=
  if 300 ≤ t.ha then .ja
  else if 115 ≤ t.ha && t.abgesondert then t.ohneBeeintraechtigung
  else .nein

/-- § 16 Abs 1: Darf die Jagdbehörde auf Antrag teilen? `ja` heißt nur, dass die Voraussetzungen erfüllt sind (die Behörde
„kann“). `geeignet` und `abtrennbar` sind Wertungen; mit weniger als zwei entstehenden Gebieten liegt keine Teilung vor. -/
def teilungMoeglich (antrag : Bool) (geeignet abtrennbar : Wertung) (teile : List Teil) : Wertung :=
  (Wertung.ofBool (antrag && decide (2 ≤ teile.length))).und <| geeignet.und <| abtrennbar.und <| teile.foldr (fun t w => t.gross.und w) .ja

/-- § 17 Abs 2: Jagdeinschluss: unter 115 ha und ganz von Eigenjagden umschlossen oder teils von ihnen, sonst von den
Gemeindegrenzen umgrenzt. `umschlossen` ist ohne Längenzüge zu verstehen (VwGH Ra 2018/03/0035). -/
def jagdeinschluss (ha : Nat) (umschlossen teilsGemeindegrenze : Bool) : Bool :=
  decide (ha < 115) && (umschlossen || teilsGemeindegrenze)

/-- § 17 Abs 3 und 3a: ein angrenzendes Eigenjagdgebiet als Bewerber um das Vorpachtrecht. -/
structure Bewerber where
  /-- Kennung. -/
  nr : Nat
  /-- Eigentums- oder Miteigentumsanteil an der Fläche des Einschlusses in Quadratmetern (nicht gerundet). -/
  anteilM2 : Nat
  /-- Zusammenhängende gemeinsame Grenze mit dem Einschluss in Metern. -/
  grenzeM : Nat
  /-- Die Voraussetzungen der Z 2 oder 3 (Agrargemeinschaft) sind erfüllt. -/
  erfuellt : Bool

/-- § 17 Abs 3 Z 1 lit a und b (oder Z 2 bzw. 3 über `erfuellt`): Anteil mindestens ein Drittel, Grenze mindestens ein
Fünftel des Umfangs. -/
def qualifiziert (flaecheM2 umfangM : Nat) (b : Bewerber) : Bool :=
  b.erfuellt || (decide (flaecheM2 ≤ 3 * b.anteilM2) && decide (umfangM ≤ 5 * b.grenzeM))

/-- Die Bewerber mit dem größten Wert `f`. -/
def beste (f : Bewerber → Nat) (l : List Bewerber) : List Bewerber :=
  l.filter fun b => l.all fun c => f c ≤ f b

/-- § 17 Abs 3 und 3a: Wem steht das Vorpachtrecht zu? Ein einziges umgrenzendes Eigenjagdgebiet: dessen Inhaber. Sonst unter
den Qualifizierten der größte Anteil, dann die längere Grenze; ohne Qualifizierte die längste Grenze. `none` heißt: Das Modell
weiß es nicht (kein Bewerber oder Gleichstand in allen Merkmalen). -/
def vorpachtberechtigt (stichtag : Datum) (flaecheM2 umfangM : Nat) : List Bewerber → Option Nat
  | [] => none
  | [b] => if Datum.lt stichtag seit2019 then none else some b.nr
  | l =>
    if Datum.lt stichtag seit2019 then none else
      let q := l.filter (qualifiziert flaecheM2 umfangM)
      let k := if q.isEmpty then beste (·.grenzeM) l else beste (·.grenzeM) (beste (·.anteilM2) q)
      match k with
      | [b] => some b.nr
      | _ => none

/-- § 17 Abs 1: der letzte Tag für den Antrag, wenn die laufende Jagdperiode am 31. Dezember `endJahr` endet (**Lesart**:
30. Juni). Zurückberechnete Frist: Sie rückt nie nach hinten; fällt der 30. Juni auf einen freien Tag, ist der Antrag bis zum
vorangehenden Werktag rechtzeitig und danach bis zum rechnerischen Tag offen. -/
def vorpachtantragRechtzeitig (endJahr : Nat) (eingelangt : Datum) : Wertung :=
  if Datum.lt eingelangt ⟨2000, 1, 1⟩ then .offen else
    (Fristfunktion.rueckwaertsBehoerde.ende argKalender (⟨endJahr, 6, 30⟩ : Datum).toTag).rechtzeitig eingelangt.toTag

/-- § 17 Abs 1: Wirkt die Änderung schon in der nächsten Jagdperiode (`ja`) oder erst in der übernächsten (`nein`)? -/
def aenderungNaechstePeriode (endJahr : Nat) (eingelangt : Datum) : Wertung :=
  vorpachtantragRechtzeitig endJahr eingelangt

/-- § 15 Abs 6: Die Feststellung wirkt in der laufenden Periode nur, wenn alle betroffenen Jagdgebietsinhaber und
Jagdinhaber zustimmen; sonst ab der nächsten. `none` vor dem 1. März 2015 (frühere Fassung: gemeinsamer Antrag). -/
def inLaufenderPeriodeMoeglich (stichtag : Datum) (zustimmungen : List Bool) : Option Bool :=
  if Datum.lt stichtag seit2015 then none else some (!zustimmungen.isEmpty && zustimmungen.all id)

/-- § 18 Abs 2 iVm § 15 Abs 6: Ist eine Wirkung in der laufenden Periode möglich? Mit Zustimmung aller ja. Ohne sie bei
einer Neufeststellung nein; bei einer Abrundung `offen`: Nach dem Wortlaut gilt § 15 Abs 6 sinngemäß, nach VwGH
2012/03/0132 (zur früheren Fassung) braucht es kein Einvernehmen (siehe Dateikopf, Spannungen). -/
def laufendePeriodeOffen (stichtag : Datum) (abrundung : Bool) (zustimmungen : List Bool) : Option Wertung :=
  (inLaufenderPeriodeMoeglich stichtag zustimmungen).map fun alle =>
    if alle then .ja else if abrundung then .offen else .nein

/-- § 18 Abs 3: Ist das Mindestausmaß gewahrt? Kein betroffenes Jagdgebiet darf durch die Abrundung unter 115 ha
herabgesetzt werden (Paare aus Größe vorher und nachher in Quadratmetern; 115 ha sind 1 150 000 m²). Ein schon kleineres Gebiet, das nicht
verkleinert wird, wird nicht herabgesetzt. `true` heißt nicht, dass die Abrundung im Übrigen zulässig ist. -/
def mindestmassGewahrt (gebiete : List (Nat × Nat)) : Bool :=
  gebiete.all fun g => decide (1150000 ≤ g.2) || decide (g.1 ≤ g.2)

/-- § 18 Abs 1: Die Jagdbehörde kann eine angezeigte Vereinbarung bei Verstoß gegen Abs 3 binnen zwei Monaten für
ungültig erklären (**Lesart**: Beginn mit dem Einlangen der Anzeige). `nein`, wenn kein Verstoß vorliegt. Lief die Frist
im Frühjahr 2020, ist ein sonst zu später Tag bis zum verlängerten Ende `offen` (§ 1 Abs 1, § 2 Abs 1 Z 2 COVID-19-VwBG). -/
def ungueltigErklaerungNochMoeglich (angezeigt heute : Datum) (gebiete : List (Nat × Nat)) : Wertung :=
  let ende := Datum.plusMonate angezeigt 2
  (Wertung.ofBool !(mindestmassGewahrt gebiete)).und
    (offenBis (rechtzeitigMitOderOhneVerschiebung ende heute) (beruehrt2020 angezeigt ende)
      (endeMitOderOhne (spaeter (verlaengertEntscheidung angezeigt ende) (Datum.plusMonate ⟨2020, 5, 1⟩ 2))) heute)

/-! ## Sätze und Beispiele -/

/-- § 17 Abs 2: Bei 115 ha ist es kein Einschluss mehr, bei 114 ha schon. -/
theorem einschluss_grenze_sbg : jagdeinschluss 114 true false = true ∧ jagdeinschluss 115 true false = false := by decide

/-- Ohne Umschließung und ohne Gemeindegrenze gibt es keinen Einschluss, wie klein die Fläche auch ist. -/
theorem einschluss_braucht_umgrenzung (ha : Nat) : jagdeinschluss ha false false = false := by simp [jagdeinschluss]

/-- § 18 Abs 3: Herabsetzen auf 115 ha ist möglich, auf 114 ha nicht; ein schon kleineres Gebiet, das nicht verkleinert
wird, verstößt nicht. -/
theorem abrundung_grenze : mindestmassGewahrt [(2000000, 1150000), (4000000, 4850000)] = true ∧
    mindestmassGewahrt [(4000000, 4850001), (2000000, 1149999)] = false ∧ mindestmassGewahrt [(1000000, 1000000)] = true ∧
    mindestmassGewahrt [(1149999, 1140000)] = false := by decide

/-- § 17 Abs 3a: Sind Anteil und Grenze gleich, gibt das Modell keinen Berechtigten an. -/
theorem vorpacht_gleichstand :
    vorpachtberechtigt ⟨2026, 1, 1⟩ 90 1000 [⟨1, 40, 300, false⟩, ⟨2, 40, 300, false⟩] = none := by decide

/-- Der größte Anteil geht vor der längsten Grenze (Z 1 vor Z 2 des Abs 3a). -/
example : vorpachtberechtigt ⟨2026, 1, 1⟩ 90 1000 [⟨1, 45, 250, false⟩, ⟨2, 40, 700, false⟩] = some 1 := by decide
/-- Bei gleichem Anteil entscheidet die längere Grenze. -/
example : vorpachtberechtigt ⟨2026, 1, 1⟩ 90 1000 [⟨1, 40, 250, false⟩, ⟨2, 40, 700, false⟩] = some 2 := by decide
/-- Erfüllt niemand die Voraussetzungen (ein Drittel, ein Fünftel), so geht es nach der längsten Grenze. -/
example : vorpachtberechtigt ⟨2026, 1, 1⟩ 90 1000 [⟨1, 29, 250, false⟩, ⟨2, 10, 190, false⟩, ⟨3, 0, 560, false⟩] = some 3 := by
  decide
/-- Die Grenzen der Qualifikation: ein Drittel und ein Fünftel sind erreicht, ein Hektar und ein Meter weniger nicht. -/
example : qualifiziert 90 1000 ⟨1, 30, 200, false⟩ = true ∧ qualifiziert 90 1000 ⟨1, 29, 200, false⟩ = false ∧
    qualifiziert 90 1000 ⟨1, 30, 199, false⟩ = false := by decide
/-- Vor dem 16. Oktober 2019 rechnet das Modell nicht. -/
example : vorpachtberechtigt ⟨2019, 10, 15⟩ 90 1000 [⟨1, 45, 250, false⟩] = none ∧
    vorpachtberechtigt ⟨2019, 10, 16⟩ 90 1000 [⟨1, 45, 250, false⟩] = some 1 := by decide

/-- § 16 Abs 1: 300 ha je Teil genügen; 299 ha nur, wenn der Teil abgesondert liegt und nicht beeinträchtigt. -/
example : teilungMoeglich true .ja .ja [⟨300, false, .offen⟩, ⟨500, false, .offen⟩] = .ja ∧
    teilungMoeglich true .ja .ja [⟨299, false, .ja⟩, ⟨500, false, .offen⟩] = .nein ∧
    teilungMoeglich true .ja .ja [⟨115, true, .ja⟩, ⟨500, false, .offen⟩] = .ja ∧
    teilungMoeglich true .ja .ja [⟨114, true, .ja⟩, ⟨500, false, .offen⟩] = .nein ∧
    teilungMoeglich true .ja .ja [⟨115, true, .offen⟩, ⟨500, false, .offen⟩] = .offen ∧
    teilungMoeglich false .ja .ja [⟨500, false, .ja⟩, ⟨500, false, .ja⟩] = .nein ∧
    teilungMoeglich true .ja .ja [⟨900, false, .ja⟩] = .nein ∧ teilungMoeglich true .ja .ja [] = .nein := by decide

/-- § 17 Abs 1: am 30. Juni rechtzeitig, am 1. Juli nicht mehr. Die Jagdperiode, die am 1. Jänner 2025 begann (§ 162
Abs 12 und § 5), endet am 31. Dezember 2033; der 30. Juni 2033 ist ein Donnerstag. -/
theorem vorpachtantrag_grenze :
    aenderungNaechstePeriode 2033 ⟨2033, 6, 30⟩ = .ja ∧ aenderungNaechstePeriode 2033 ⟨2033, 7, 1⟩ = .nein := by
  decide +kernel

/-- § 17 Abs 1: Der 30. Juni 2029 ist ein Samstag: Freitag ist rechtzeitig, der Samstag offen, der Montag zu spät. -/
example : vorpachtantragRechtzeitig 2029 ⟨2029, 6, 29⟩ = .ja ∧ vorpachtantragRechtzeitig 2029 ⟨2029, 6, 30⟩ = .offen ∧
    vorpachtantragRechtzeitig 2029 ⟨2029, 7, 2⟩ = .nein := by decide +kernel

/-- § 15 Abs 2: Sechs Monate nach der Ausstellung zählen noch, der Tag danach nicht. -/
example : auszugAktuell ⟨2026, 9, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 9, 1⟩ = some true ∧
    auszugAktuell ⟨2026, 9, 2⟩ ⟨2026, 3, 1⟩ ⟨2026, 9, 2⟩ = some false ∧
    auszugAktuell ⟨2015, 2, 28⟩ ⟨2015, 1, 1⟩ ⟨2015, 2, 28⟩ = none := by decide

/-- § 15 Abs 6: eine Gegenstimme verhindert die Wirkung in der laufenden Periode. -/
example : inLaufenderPeriodeMoeglich ⟨2026, 1, 1⟩ [true, true] = some true ∧
    inLaufenderPeriodeMoeglich ⟨2026, 1, 1⟩ [true, false] = some false ∧
    inLaufenderPeriodeMoeglich ⟨2026, 1, 1⟩ [] = some false ∧ inLaufenderPeriodeMoeglich ⟨2015, 2, 28⟩ [true] = none ∧
    inLaufenderPeriodeMoeglich ⟨2015, 3, 1⟩ [true] = some true := by decide

/-- Rechtsprechungssatz (VwGH 2012/03/0132, ECLI:AT:VWGH:2014:2012030132.X01): Widerspricht jemand, ist eine
Neufeststellung in der laufenden Periode ausgeschlossen, eine Abrundung bleibt offen. -/
theorem abrundung_ohne_einvernehmen :
    laufendePeriodeOffen ⟨2026, 1, 1⟩ true [true, false] = some .offen ∧
    laufendePeriodeOffen ⟨2026, 1, 1⟩ false [true, false] = some .nein := by decide
example : laufendePeriodeOffen ⟨2026, 1, 1⟩ false [true, true] = some .ja ∧
    laufendePeriodeOffen ⟨2015, 2, 28⟩ true [] = none := by decide

/-- § 18 Abs 1: Zwei Monate nach der Anzeige noch möglich, danach nicht; ohne Verstoß nie. -/
example : ungueltigErklaerungNochMoeglich ⟨2026, 1, 9⟩ ⟨2026, 3, 9⟩ [(2000000, 1000000), (4000000, 5000000)] = .ja ∧
    ungueltigErklaerungNochMoeglich ⟨2026, 1, 9⟩ ⟨2026, 3, 10⟩ [(2000000, 1000000), (4000000, 5000000)] = .nein ∧
    ungueltigErklaerungNochMoeglich ⟨2026, 1, 9⟩ ⟨2026, 2, 1⟩ [(3000000, 2000000), (4000000, 5000000)] = .nein := by decide +kernel

/-- § 18 Abs 1: Anzeige am 10. Februar 2020, die zwei Monate endeten am 10. April. Am 20. April ist offen, ob die Behörde
noch eingreifen kann, am 2. Juli (nach zwei Monaten ab dem 1. Mai) nicht mehr. -/
example : ungueltigErklaerungNochMoeglich ⟨2020, 2, 10⟩ ⟨2020, 4, 20⟩ [(2000000, 1000000)] = .offen ∧
    ungueltigErklaerungNochMoeglich ⟨2020, 2, 10⟩ ⟨2020, 7, 2⟩ [(2000000, 1000000)] = .nein := by decide +kernel

example : ungueltigErklaerungNochMoeglich ⟨2020, 2, 10⟩ ⟨2020, 7, 1⟩ [(2000000, 1000000)] = .offen := by decide +kernel

end AustrianLawLean.SbgJagdG.Jagdgebiet

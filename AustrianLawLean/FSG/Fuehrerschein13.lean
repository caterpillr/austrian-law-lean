import AustrianLawLean.FSG.Antrag5
import AustrianLawLean.FSG.Gesundheit8
import AustrianLawLean.FSG.Pruefung

/-!
# Vorläufiger Führerschein, Zustellung, Mitführen, Abliefern (§§ 13, 14 FSG)

Wer händigt den vorläufigen Führerschein aus, wo gilt er, wohin kommt der neue Führerschein, und was muss man beim Fahren dabeihaben? Wann die Lenkberechtigung als erteilt gilt, die vier Wochen und
der Feststellungsantrag stehen in `FSG/Pruefung`, die Bestätigung nach einem Verlust in `FSG/Meldungen`, die Alkoholgrenze in `StVO/Alkohol`.

Fassung: RIS, geltende Fassung am 27. Dezember 2026, CC BY 4.0. § 13 (`NOR40277339`) FSG, § 14 (`NOR40277402`) FSG, Gesetzesnummer `10012723`. Gelesen sind diese Fassungen; für frühere Zeiten sagt das
Modell nichts.

§ 13 Abs 1 Satz 2 und 3 FSG: „Nach der Fahrprüfung hat der Fahrprüfer dem Kandidaten den vorläufigen Führerschein für die Klasse(n) auszuhändigen, für die er die praktische Fahrprüfung bestanden hat
oder die er bereits besitzt. Für den Fall, dass der Kandidat zur praktischen Fahrprüfung für die Klasse B mit einem Fahrzeug mit automatischer Kraftübertragung antritt ohne dass dies der Behörde
vorher mitgeteilt wurde, ist der vorläufige Führerschein nicht vom Fahrprüfer sondern von der Behörde auszuhändigen.“

§ 13 Abs 2 FSG: „Der vorläufige Führerschein gilt bis zur Zustellung des Führerscheines, unbeschadet der Bestimmung des § 15 Abs. 1 jedoch längstens für die Dauer von vier Wochen ab Aushändigung und
berechtigt zum Lenken von Kraftfahrzeugen für die jeweilige Klasse innerhalb Österreichs. Die vierwöchige Frist kann nicht verlängert werden. Der vorläufige Führerschein ist nur in Verbindung mit
einem gültigen, amtlichen Lichtbildausweis gültig.“

§ 13 Abs 6 FSG (Auszug): „Der Führerscheinbesitzer hat zu erklären: 1. dass er den bisherigen Führerschein vorerst behalten möchte; diesfalls ist ein vorläufiger Führerschein nicht auszustellen
[…] oder 2. dass er die Zustellung des Führerscheines an die von ihm angegebene Adresse wünscht; diesfalls ist dem Führerscheinbesitzer ein vorläufiger Führerschein auszustellen […]. Liegt die vom
Führerscheinbesitzer angegebene Adresse nicht in Österreich, so ist der Führerschein der Behörde zuzusenden.“

§ 14 Abs 2 FSG: „Ausgenommen von den Bestimmungen des Abs. 1 sind Lenker von Zugmaschinen, Motorkarren und selbstfahrenden Arbeitsmaschinen auf Fahrten im Umkreis von nicht mehr als 10 km vom
dauernden Standort des Fahrzeuges.“

§ 14 Abs 4 Satz 2 FSG: „Ein Führerschein ist ungültig, wenn die behördlichen Eintragungen, Unterschriften oder Stempel unkenntlich geworden sind, das Lichtbild fehlt oder den Besitzer nicht mehr
einwandfrei erkennen läßt, oder Beschädigungen oder Merkmale seine Vollständigkeit, Einheit oder Echtheit in Frage stellen.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Befunde

**Befund:** Legt ein Lehrling zum Berufskraftfahrer die Prüfung für die Klasse C vor 18 ab, berechtigt der vorläufige Führerschein nicht zum Lenken dieser Klasse, weil die Lenkberechtigung noch nicht
erteilt ist (`fsg_vorlaeufig_lehrling`).

**Befund:** Der vorläufige Führerschein berechtigt nur zum Fahren in Österreich. Wer in den vier Wochen ins Ausland fahren will, kann sich nicht auf ihn stützen.

## Nicht modelliert

* @nicht-modelliert 10012723/p13/abs1/satz1: Wann die Lenkberechtigung als erteilt gilt, rechnet `FSG/Pruefung` (`giltAlsErteilt`).
* @nicht-modelliert 10012723/p13/abs1/satz4: Die zwei Wochen für den Feststellungsantrag rechnet `FSG/Pruefung` (`feststellungsantragRechtzeitig`).
* @nicht-modelliert 10012723/p13/abs1/satz5: Antrag und Feststellungsbescheid sind gebührenfrei, ohne weitere Bedingung.
* @nicht-modelliert 10012723/p13/abs4/satz1: Herstellung nach Bezahlung der Gebühren auf dem Kostenblatt.
* @nicht-modelliert 10012723/p13/abs4/satz2: Bevorzugte Produktion gegen Mehrkosten.
* @nicht-modelliert 10012723/p13/abs4/satz3: Inhalt des Führerscheins.
* @nicht-modelliert 10012723/p13/abs4/satz7: Verweis auf die Fälle des § 15.
* @nicht-modelliert 10012723/p13/abs5/satz1: Eintragungen im vorläufigen Führerschein.
* @nicht-modelliert 10012723/p13/abs7/satz1: Berufskraftfahrer-Lehrlinge vor 18 rechnet `FSG/Pruefung` (`giltAlsErteilt`).
* @nicht-modelliert 10012723/p13/abs8/satz1: Verordnungsermächtigung.
* @nicht-modelliert 10012723/p13/abs8/z1: Verordnungsermächtigung.
* @nicht-modelliert 10012723/p13/abs8/z2: Verordnungsermächtigung.
* @nicht-modelliert 10012723/p13/abs8/z3: Verordnungsermächtigung.
* @nicht-modelliert 10012723/p13/abs8/z4: Verordnungsermächtigung.
* @nicht-modelliert 10012723/p13/abs8/z5: Verordnungsermächtigung.
* @nicht-modelliert 10012723/p14/abs4/satz3: Anmerkung zu aufgehobenen Absätzen.
* @nicht-modelliert 10012723/p14/abs7/satz2: Rückstellung der abgelieferten Führerscheine durch die Behörde.
* @nicht-modelliert 10012723/p14/abs8/satz1: Die 0,5-Promille-Grenze rechnet `StVO/Alkohol`.
* @nicht-modelliert 10012723/p14/abs8/satz2: Geringere Grenzwerte bleiben unberührt, ebenfalls `StVO/Alkohol`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 13, 14 FSG (vorläufiger Führerschein, Register, Zustellung, Mitführen, Ablieferung) | `fsg_vorlaeufig_nur_inland`, `fsg_zustellung_faelle`, `fsg_mitfuehren_faelle`, `fsg_ewr_reihenfolge_egal`

set_option autoImplicit false

namespace AustrianLawLean.FSG.Fuehrerschein13

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.FSG.Klassen (Klasse)

/-- § 13 Abs 1 Satz 2: Für welche Klasse ist der vorläufige Führerschein auszustellen? Für die bestandene und für bereits besessene Klassen.

* @key 10012723/p13/abs1/satz2 -/
def vorlaeufigFuerKlasse (bestanden besitztSchon : Bool) : Bool := bestanden || besitztSchon

/-- Wer händigt den vorläufigen Führerschein aus? -/
inductive Aushaendigend where
  | fahrpruefer
  | behoerde
  deriving DecidableEq, Repr

/-- § 13 Abs 1 Satz 2 und 3: der Fahrprüfer; bei Klasse B mit Automatikfahrzeug, das der Behörde vorher nicht mitgeteilt wurde, die Behörde.

* @key 10012723/p13/abs1/satz3 -/
def aushaendigendeStelle (klasseB automatik vorherMitgeteilt : Bool) : Aushaendigend :=
  if klasseB && automatik && !vorherMitgeteilt then .behoerde else .fahrpruefer

/-- § 13 Abs 2: Berechtigt der vorläufige Führerschein am Tag `heute` zum Lenken der Klasse `k`? Höchstens vier Wochen (nicht verlängerbar), bis zur Zustellung, mit amtlichem Lichtbildausweis, nur in
    Österreich und nur für eine Klasse, deren Lenkberechtigung besteht: eine schon besessene oder eine, die nach `Pruefung.giltAlsErteilt` mit der bestandenen Prüfung erteilt ist (`alterJahre`:
    Alter bei der praktischen Prüfung).

* @key 10012723/p13/abs2/satz1
* @key 10012723/p13/abs2/satz2
* @key 10012723/p13/abs2/satz3 -/
def vorlaeufigBerechtigt (aushaendigung heute : Datum) (zugestellt lichtbildausweis inOesterreich : Bool) (k : Klasse) (bestanden besitztSchon : Bool) (alterJahre : Nat)
    (berufskraftfahrerLehrling andereAusnahme : Bool) : Bool :=
  Pruefung.vorlaeufigGilt aushaendigung heute zugestellt lichtbildausweis && inOesterreich &&
    (besitztSchon || Pruefung.giltAlsErteilt k bestanden alterJahre berufskraftfahrerLehrling andereAusnahme)

/-- § 13 Abs 3: Sind die Prüfungsergebnisse rechtzeitig im Register eingetragen? Spätestens am nächsten Arbeitstag, gezählt wie beim Erfassen des Antrags (`FSG/Antrag5`).

* @key 10012723/p13/abs3 -/
def ergebnisEingetragenRechtzeitig (feiertag : Datum → Bool) (pruefungstag eintrag : Datum) : Wertung :=
  Antrag5.erfasstRechtzeitig feiertag pruefungstag eintrag

/-- Wohin kommt der neue Führerschein? -/
inductive Zustellung where
  /-- An die angegebene Adresse. -/
  | adresse
  /-- An die Behörde, Ausfolgung gegen Ablieferung des bisherigen. -/
  | behoerdeGegenAbgabe
  /-- An die Behörde, die für die Übergabe im Ausland sorgt. -/
  | behoerdeSorgtFuerUebergabe
  deriving DecidableEq, Repr

/-- § 13 Abs 4 Satz 4 bis 6: bei Ausdehnung oder Erteilung nach § 23 Abs 3 an die Behörde, außer der alte Führerschein wurde schon abgeliefert, sonst an die Adresse.

* @key 10012723/p13/abs4/satz4
* @key 10012723/p13/abs4/satz5
* @key 10012723/p13/abs4/satz6 -/
def neuZustellung (ausdehnungOderUmschreibung alterSchonAbgeliefert : Bool) : Zustellung :=
  if ausdehnungOderUmschreibung && !alterSchonAbgeliefert then .behoerdeGegenAbgabe else .adresse

/-- § 13 Abs 6: Bei geänderten Eintragungen: Wohin kommt der neue Führerschein, und gibt es einen vorläufigen? Wer den alten behalten will, holt den neuen bei der Behörde ab; sonst geht er an die
    Adresse, bei einer Adresse im Ausland an die Behörde.

* @key 10012723/p13/abs6/satz1
* @key 10012723/p13/abs6/satz2
* @key 10012723/p13/abs6/z1
* @key 10012723/p13/abs6/z2
* @key 10012723/p13/abs6/s1/satz1
* @key 10012723/p13/abs6/s1/satz2 -/
def aenderungZustellung (altenBehalten adresseInOesterreich : Bool) : Zustellung × Bool :=
  if altenBehalten then (.behoerdeGegenAbgabe, false)
  else if adresseInOesterreich then (.adresse, true)
  else (.behoerdeSorgtFuerUebergabe, true)

/-- § 13 Abs 5 Satz 2: Ist der Führerschein zur Neuausstellung abzuliefern?

* @key 10012723/p13/abs5/satz2 -/
def zurNeuausstellungAbzuliefern (ausdehnung nachtraeglicheEintragung : Bool) : Bool := ausdehnung || nachtraeglicheEintragung

/-- § 13 Abs 5 Satz 3: Neuer Führerschein für Ergänzungen wie Name oder Wohnsitz? Auf Antrag mit den Dokumenten.

* @key 10012723/p13/abs5/satz3 -/
def herstellungAufAntrag (antrag unterlagenVorgelegt : Bool) : Bool := antrag && unterlagenVorgelegt

/-- § 13 Abs 7 Satz 2: Muss der Führerschein bei der Behörde abgeholt werden? Beim Berufskraftfahrer-Lehrling, der die Prüfung für C vor 18 ablegt.

* @key 10012723/p13/abs7/satz2 -/
def beiBehoerdeAbholen (lehrlingPruefungCVor18 : Bool) : Wertung := if lehrlingPruefungCVor18 then .ja else .offen

/-- Was mitzuführen ist. -/
inductive Dokument where
  | fuehrerschein
  | vorlaeufigerFuehrerschein
  | lichtbildausweis
  | feuerwehrfuehrerschein
  /-- Bestätigung nach § 1 Abs 3 Z 3. -/
  | bestaetigungRettung
  /-- Bestätigung über den rechtzeitigen Verlängerungsantrag (§ 8 Abs 5). -/
  | bestaetigungVerlaengerung
  deriving DecidableEq, Repr

/-- Die Fahrt. -/
structure Fahrt where
  /-- Ist der Führerschein schon angekommen? -/
  fuehrerscheinErhalten : Bool
  /-- Feuerwehrfahrzeug der Klassen C(C1), D(D1), CE(C1E) oder DE(D1E) mit Lenkberechtigung B oder BE. -/
  feuerwehrGross : Bool
  /-- Feuerwehr- oder Rettungsfahrzeug bis 5 500 kg nach § 1 Abs 3 Z 3. -/
  einsatzBis5500 : Bool
  /-- Weiterfahrt nach Ablauf der Befristung (§ 8 Abs 5). -/
  weiterfahrtNachBefristung : Bool

/-- § 14 Abs 1 Z 1, 2, 4, 5 und § 8 Abs 5 Satz 2: die mitzuführenden Dokumente. Heeresführerschein und -mopedausweis stehen für den Führerschein.

* @key 10012723/p14/abs1/satz1
* @key 10012723/p14/abs1/z1
* @key 10012723/p14/abs1/z2
* @key 10012723/p14/abs1/z4
* @key 10012723/p14/abs1/z5 -/
def mitzufuehren (f : Fahrt) : List Dokument :=
  (if f.fuehrerscheinErhalten then [.fuehrerschein] else [.vorlaeufigerFuehrerschein, .lichtbildausweis])
    ++ (if f.feuerwehrGross then [.feuerwehrfuehrerschein] else [])
    ++ (if f.einsatzBis5500 then [.bestaetigungRettung] else [])
    ++ (if f.weiterfahrtNachBefristung then [.bestaetigungVerlaengerung] else [])

/-- § 14 Abs 1 Schlussteil: Sind die Dokumente auszuhändigen? Auf Verlangen der zuständigen Organe.

* @key 10012723/p14/abs1/s1 -/
def auszuhaendigen (verlangt zustaendigesOrgan : Bool) : Bool := verlangt && zustaendigesOrgan

/-- § 14 Abs 1a: Verletzt, wer beim Lenken eine Auflage der Lenkberechtigung nicht erfüllt.

* @key 10012723/p14/abs1a -/
def auflageBeimLenkenVerletzt (lenkt auflage erfuellt : Bool) : Bool := Gesundheit8.auflageVerletzt lenkt auflage erfuellt

/-- § 14 Abs 2: Ausnahme von der Mitführpflicht für Zugmaschinen, Motorkarren und selbstfahrende Arbeitsmaschinen bis 10 km vom Standort.

* @key 10012723/p14/abs2 -/
def ausgenommenVomMitfuehren (zugmaschineKarrenArbeitsmaschine : Bool) (entfernungMeter : Nat) : Bool :=
  zugmaschineKarrenArbeitsmaschine && entfernungMeter ≤ 10000

/-- § 14 Abs 3 Satz 3: Gilt die Abnahme im Ausland als Abhandenkommen? Wegen einer bestimmten Tatsache nicht; sonst sagt der Satz nichts.

* @key 10012723/p14/abs3/satz3 -/
def giltAlsAbhandengekommen (imAuslandAbgenommen wegenBestimmterTatsache : Bool) : Wertung :=
  if imAuslandAbgenommen && wegenBestimmterTatsache then .nein else .offen

/-- § 14 Abs 4 Satz 1 und 2: Ist der Führerschein ungültig und daher abzuliefern?

* @key 10012723/p14/abs4/satz1
* @key 10012723/p14/abs4/satz2 -/
def fuehrerscheinUngueltig (eintragungenUnkenntlich lichtbildFehltOderUnkenntlich echtheitFraglich : Bool) : Bool :=
  eintragungenUnkenntlich || lichtbildFehltOderUnkenntlich || echtheitFraglich

/-- § 14 Abs 7 Satz 1: Von mehreren EWR-Führerscheinen (nach Ausstellungstag) sind alle bis auf den zuletzt ausgestellten abzuliefern.

* @key 10012723/p14/abs7/satz1 -/
def abzuliefernEwr (ausgestellt : List Datum) : List Datum :=
  ausgestellt.filter (fun d => ausgestellt.any (fun e => Datum.lt d e))

/-- Der vorläufige Führerschein: am 28. Tag noch, am 29. nicht; im Ausland, ohne Ausweis, nach der Zustellung oder für eine andere Klasse nie. -/
theorem fsg_vorlaeufig_nur_inland :
    vorlaeufigBerechtigt ⟨2026, 3, 2⟩ ⟨2026, 3, 30⟩ false true true .B true false 18 false false = true ∧
    vorlaeufigBerechtigt ⟨2026, 3, 2⟩ ⟨2026, 3, 31⟩ false true true .B true false 18 false false = false ∧
    vorlaeufigBerechtigt ⟨2026, 3, 2⟩ ⟨2026, 3, 3⟩ false true false .B true false 18 false false = false ∧
    vorlaeufigBerechtigt ⟨2026, 3, 2⟩ ⟨2026, 3, 3⟩ false false true .B true false 18 false false = false ∧
    vorlaeufigBerechtigt ⟨2026, 3, 2⟩ ⟨2026, 3, 3⟩ true true true .B true false 18 false false = false ∧
    vorlaeufigBerechtigt ⟨2026, 3, 2⟩ ⟨2026, 3, 3⟩ false true true .B false false 18 false false = false := by
  decide +kernel

/-- Lehrling mit 17 und Klasse C: nein, mit 18 ja; die schon besessene Klasse B bleibt berechtigt; eine andere Ausnahme nach Abs 1 sperrt. -/
theorem fsg_vorlaeufig_lehrling :
    vorlaeufigBerechtigt ⟨2026, 3, 2⟩ ⟨2026, 3, 3⟩ false true true .C true false 17 true false = false ∧
    vorlaeufigBerechtigt ⟨2026, 3, 2⟩ ⟨2026, 3, 3⟩ false true true .C true false 18 true false = true ∧
    vorlaeufigBerechtigt ⟨2026, 3, 2⟩ ⟨2026, 3, 3⟩ false true true .B false true 17 true false = true ∧
    vorlaeufigBerechtigt ⟨2026, 3, 2⟩ ⟨2026, 3, 3⟩ false true true .AM true false 16 false true = false := by
  decide +kernel

/-- Aushändigung, Zustellung und Ablieferung. -/
theorem fsg_zustellung_faelle :
    aushaendigendeStelle true true false = .behoerde ∧ aushaendigendeStelle true true true = .fahrpruefer ∧
    aushaendigendeStelle true false false = .fahrpruefer ∧ aushaendigendeStelle false true false = .fahrpruefer ∧
    neuZustellung true false = .behoerdeGegenAbgabe ∧ neuZustellung true true = .adresse ∧ neuZustellung false false = .adresse ∧
    aenderungZustellung true true = (.behoerdeGegenAbgabe, false) ∧ aenderungZustellung false true = (.adresse, true) ∧
    aenderungZustellung false false = (.behoerdeSorgtFuerUebergabe, true) ∧ aenderungZustellung true false = (.behoerdeGegenAbgabe, false) ∧
    vorlaeufigFuerKlasse false true = true ∧ vorlaeufigFuerKlasse false false = false ∧ zurNeuausstellungAbzuliefern false true = true ∧
    zurNeuausstellungAbzuliefern false false = false ∧ herstellungAufAntrag true false = false ∧ beiBehoerdeAbholen true = .ja ∧
    beiBehoerdeAbholen false = .offen := by
  decide

/-- Mitführen: ohne Führerschein vorläufiger und Ausweis, bei Einsatzfahrzeugen die Zusatzpapiere, die Ausnahme genau bis 10 km. -/
theorem fsg_mitfuehren_faelle :
    mitzufuehren ⟨true, false, false, false⟩ = [.fuehrerschein] ∧
    mitzufuehren ⟨false, false, false, false⟩ = [.vorlaeufigerFuehrerschein, .lichtbildausweis] ∧
    mitzufuehren ⟨true, true, true, true⟩ = [.fuehrerschein, .feuerwehrfuehrerschein, .bestaetigungRettung, .bestaetigungVerlaengerung] ∧
    ausgenommenVomMitfuehren true 10000 = true ∧ ausgenommenVomMitfuehren true 10001 = false ∧ ausgenommenVomMitfuehren false 100 = false ∧
    auszuhaendigen true true = true ∧ auszuhaendigen false true = false ∧ auszuhaendigen true false = false ∧
    auflageBeimLenkenVerletzt true true false = true ∧ auflageBeimLenkenVerletzt true true true = false ∧
    giltAlsAbhandengekommen true true = .nein ∧ giltAlsAbhandengekommen true false = .offen ∧ fuehrerscheinUngueltig false true false = true ∧
    fuehrerscheinUngueltig false false false = false := by
  decide

/-- Bei mehreren EWR-Führerscheinen bleibt der jüngste, gleich in welcher Reihenfolge sie aufgezählt sind. -/
theorem fsg_ewr_reihenfolge_egal :
    abzuliefernEwr [⟨2020, 1, 1⟩, ⟨2024, 1, 1⟩] = [⟨2020, 1, 1⟩] ∧ abzuliefernEwr [⟨2024, 1, 1⟩, ⟨2020, 1, 1⟩] = [⟨2020, 1, 1⟩] ∧
    abzuliefernEwr [⟨2024, 1, 1⟩] = [] ∧ abzuliefernEwr [] = [] := by
  decide

/-- Die Prüfungsergebnisse: eingebracht am Donnerstag, Freitag genügt, Montag nicht. -/
theorem fsg_ergebnis_eintrag :
    ergebnisEingetragenRechtzeitig (fun _ => false) ⟨2026, 3, 5⟩ ⟨2026, 3, 6⟩ = .ja ∧
    ergebnisEingetragenRechtzeitig (fun _ => false) ⟨2026, 3, 5⟩ ⟨2026, 3, 9⟩ = .nein := by
  decide

/-- Herstellung auf Antrag nur mit Antrag und Unterlagen. -/
theorem fsg_herstellung_auf_antrag :
    herstellungAufAntrag true true = true ∧ herstellungAufAntrag false true = false ∧ herstellungAufAntrag true false = false := by
  decide

end AustrianLawLean.FSG.Fuehrerschein13

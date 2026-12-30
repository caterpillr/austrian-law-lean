import AustrianLawLean.Tierzucht.Halter

/-!
# Oö. Tierzuchtgesetz 2019: wer künstlich besamen darf

Gesetzesnummer `20001053`. Fassung: RIS, geltende Fassung am 29. Dezember 2026: § 9 (`LOO40020626`), § 12 (`LOO40020629`), § 21 (`LOO40020638`). Alle seit dem 24. Dezember 2019.

§ 12 Abs 3 Oö. Tierzuchtgesetz 2019: „Die Verlässlichkeit einer Person ist jedenfalls dann nicht gegeben, wenn diese in den vorangegangenen fünf Jahren wegen Tierquälerei oder Übertretung von sonstigen tierschutz- oder veterinärrechtlichen Bestimmungen rechtskräftig von einem ordentlichen Gericht verurteilt worden ist.“

Lesarten in `Tierzucht.Halter`: fünfter Jahrestag offen; wer beim Inkrafttreten rechtmäßig tätig war, ohne feststehende
Verlässlichkeit offen; „drei Monate“ und „fünf Jahre“ nach Kalendermonaten ohne Verschiebung. `keinHindernis` heißt nur:
Die geprüften Bedingungen stehen nicht entgegen (sie sind notwendig).

## Geltungsbeginn

Seit 24. Dezember 2019 (Stand des RIS). Davor offen. § 21 Abs 3: Wer beim Inkrafttreten rechtmäßig tätig war, darf weiterhin
tätig sein.

## Nicht modelliert

* Ob das Tier überhaupt unter das Gesetz fällt (Rinder, Schweine, Schafe, Ziegen, Equiden).
* Ob eine nach dem Tilgungsgesetz getilgte Verurteilung innerhalb der fünf Jahre noch zählt.
* Die Anforderungen an den Samen selbst (§ 8, Parameter `entspricht`), § 9 Abs 3 Z 1 bis 4 und Abs 4, die Verwendung von
  Embryonen.
* § 12 Abs 6 bis 8 (Bescheinigung oder Bescheid als Folge, Mitteilungen), § 13 (Anerkennung nach dem Oö.
  Berufsqualifikationen-Anerkennungsgesetz).

## Rechtsprechung

Eine Suche im RIS nach dem Titel des Gesetzes fand keinen Rechtssatz (VwGH, LVwG, VfGH; 29. Dezember 2026).
Auch die Normsuche nach dem Gesetz unter der angenommenen Abkürzung ‚TZG Oö 2019‘ blieb ohne Treffer (VwGH, LVwG, VfGH, OGH;
30. Dezember 2026); sie unterscheidet keine Paragraphen. Entscheidungen unter anderer Bezeichnung können fehlen.

Eine Wortsuche nach ‚Besamungstechniker‘ (30. Dezember 2026) fand nur VwGH 92/07/0014 und VfGH B 41/91, beide älter als dieses
Gesetz, sowie Entscheidungen zu anderen Materien; nur die Trefferliste ist gelesen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 9, 12, 21 Oö. Tierzuchtgesetz 2019 (Besamerinnen, Verlässlichkeit, Anzeige, Samen, Aufbewahrung) | `eigenbestand_fremd`

namespace AustrianLawLean.OoeTZG.Besamung

open AustrianLawLean.Grundlagen AustrianLawLean.Tierzucht
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- § 12 Abs 3 Oö. Tierzuchtgesetz 2019: Zum Ausschlussgrund zählt Tierzuchtrecht nicht, nur das Urteil eines ordentlichen Gerichts.
    @key p12/abs3 -/
def fassung : Halter.Fassung := ⟨false, true⟩

/-- Die Geltung der Fassung. -/
def inkraft : Datum := ⟨2019, 12, 24⟩

/-- § 12 Abs 1 und 3 Oö. Tierzuchtgesetz 2019: Fehlt die Verlässlichkeit? Die Verurteilung der letzten fünf Jahre schließt sie „jedenfalls“ aus; ohne
    sie entscheidet die Bewertung im Einzelfall.
    @key p12/abs3 -/
def verlaesslich (v : Option Halter.Verurteilung) (bewertung : Wertung) (tag : Datum) : Wertung :=
  Halter.verlaesslich fassung v bewertung tag

/-- § 9 Abs 2, § 12 Abs 1, 2, 4, 6 und § 21 Abs 3 Oö. Tierzuchtgesetz 2019: Wer darf künstlich besamen, und steht bei Besamungstechnikerinnen und Eigenbestandsbesamerinnen
    Eignung, Verlässlichkeit, Anzeige, Untersagung oder das Übergangsrecht entgegen?
    @key p9/abs2 @key p12/abs1 @key p12/abs2 @key p12/abs4 -/
def besamen (tag : Datum) (p : Halter.Person) : Halter.Taetigkeit := Halter.besamen fassung inkraft tag p

/-- § 9 Abs 1 und 5 Oö. Tierzuchtgesetz 2019: Darf der Samen verwendet werden? `selberBetrieb`: Das besamte Tier wird im selben Betrieb
    gehalten wie das Spendertier. `veterinaer`: Sind die veterinärrechtlichen Bestimmungen eingehalten?
    Bei der Ausnahme sind die veterinärrechtlichen Bestimmungen einzuhalten (Abs 5 Satz 2). Siehe `Halter.samenVerwendbar`.
    @key p9/abs5 @key p9/abs1 -/
def samenVerwendbar (entspricht veterinaer : Wertung) (selberBetrieb : Bool) : Halter.Taetigkeit :=
  Halter.samenVerwendbar entspricht veterinaer selberBetrieb

/-- § 9 Abs 3 Oö. Tierzuchtgesetz 2019 (Schlussteil): Sind die Daten zur Besamung am Tag `tag` noch aufzubewahren? Fünf Jahre ab Verwendung des Samens.
    @key p9/abs3 -/
def datenAufbewahren (verwendet tag : Datum) : Bool := Halter.aufzubewahren verwendet tag

/-- § 12 Abs 5 Oö. Tierzuchtgesetz 2019: Ist die vorgelegte Strafregisterbescheinigung (oder der Ersatznachweis) bei der Vorlage höchstens drei
    Monate alt?
    @key p12/abs5 -/
def nachweisGueltig (ausgestellt vorgelegt : Datum) : Bool := Halter.nachweisFrisch ausgestellt vorgelegt

/-- Muster: eine ausgebildete, verlässliche Person, die die Tätigkeit angezeigt hat. -/
def muster : Halter.Techniker := ⟨true, .offen, none, .ja, true, false, false⟩

example : besamen ⟨2026, 6, 1⟩ (.besamungstechniker muster) = .keinHindernis ∧
    besamen ⟨2026, 6, 1⟩ (.besamungstechniker { muster with angezeigt := false }) = .hindernis ∧
    besamen ⟨2026, 6, 1⟩ (.besamungstechniker { muster with nachgewiesen := false }) = .offen ∧
    besamen ⟨2026, 6, 1⟩ (.eigenbestand false muster) = .hindernis ∧
    besamen ⟨2026, 6, 1⟩ (.tierarzt true) = .keinHindernis ∧
    besamen ⟨2018, 6, 1⟩ (.tierarzt true) = .offen := by
  decide +kernel

example : verlaesslich (some ⟨.tierquaelerei, .ordentlichesGericht, ⟨2023, 6, 1⟩⟩) .ja ⟨2026, 6, 1⟩ = .nein ∧
    verlaesslich (some ⟨.tierquaelerei, .behoerde, ⟨2023, 6, 1⟩⟩) .ja ⟨2026, 6, 1⟩ = .ja ∧
    verlaesslich (some ⟨.tierquaelerei, .ordentlichesGericht, ⟨2021, 5, 31⟩⟩) .ja ⟨2026, 6, 1⟩ = .ja ∧
    samenVerwendbar .ja .ja false = .keinHindernis ∧ samenVerwendbar .ja .nein false = .hindernis ∧
    samenVerwendbar .ja .offen false = .offen ∧ samenVerwendbar .nein .ja true = .keinHindernis ∧
    samenVerwendbar .nein .nein true = .hindernis ∧ samenVerwendbar .nein .offen true = .offen ∧
    samenVerwendbar .nein .ja false = .hindernis ∧ samenVerwendbar .offen .ja false = .offen ∧
    datenAufbewahren ⟨2026, 3, 10⟩ ⟨2031, 3, 10⟩ = true ∧ datenAufbewahren ⟨2026, 3, 10⟩ ⟨2031, 3, 11⟩ = false ∧
    nachweisGueltig ⟨2026, 1, 15⟩ ⟨2026, 4, 15⟩ = true ∧ nachweisGueltig ⟨2026, 1, 15⟩ ⟨2026, 4, 16⟩ = false := by
  decide +kernel

/-! Stellen ohne eigenes Modell:

@nicht-modelliert p9/abs4: Zuchtbescheinigungen auf Verlangen; Form und Empfänger ohne Entscheidung für die Frage, wer besamen darf.
@nicht-modelliert p12/abs6: Bescheinigung oder Untersagungsbescheid ist die Folge der Prüfung; ein Bescheid geht als Eingabe `untersagt` ein.
@nicht-modelliert p12/abs7: Mitteilungen zwischen Behörden ohne Rechtsfolge für die Person.
@nicht-modelliert p12/abs8: Mitteilungen zwischen Behörden ohne Rechtsfolge für die Person.
-/

end AustrianLawLean.OoeTZG.Besamung

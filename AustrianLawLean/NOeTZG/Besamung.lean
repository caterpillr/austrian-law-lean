import AustrianLawLean.Tierzucht.Halter

/-!
# NÖ Tierzuchtgesetz 2020: wer künstlich besamen darf

Gesetzesnummer `20001291`. Fassung: RIS, geltende Fassung am 29. Dezember 2026: § 9 (`LNO40049485`), § 12 (`LNO40049488`), § 23 (`LNO40050805`). §§ 9 und 12 seit dem 18. August 2020, § 23 seit dem 25. September 2020.

§ 12 Abs 3 NÖ TZG 2020: „Die Verlässlichkeit einer Person ist jedenfalls dann nicht gegeben, wenn diese in den vorangegangenen fünf Jahren wegen Tierquälerei oder Übertretung von sonstigen tierschutz- oder veterinärrechtlichen Bestimmungen rechtskräftig von einem ordentlichen Gericht verurteilt worden ist.“

Lesarten in `Tierzucht.Halter`: fünfter Jahrestag offen; wer beim Inkrafttreten rechtmäßig tätig war, ohne feststehende
Verlässlichkeit offen; „drei Monate“ und „fünf Jahre“ nach Kalendermonaten ohne Verschiebung. `keinHindernis` heißt nur:
Die geprüften Bedingungen stehen nicht entgegen (sie sind notwendig).

## Geltungsbeginn

Seit 18. August 2020. Davor offen (NÖ Tierzuchtgesetz 2008 nicht gelesen). § 23 Abs 3: Wer beim Inkrafttreten rechtmäßig tätig
war, darf weiterhin tätig sein.

## Nicht modelliert

* Ob das Tier überhaupt unter das Gesetz fällt (Rinder, Schweine, Schafe, Ziegen, Equiden).
* Ob eine nach dem Tilgungsgesetz getilgte Verurteilung innerhalb der fünf Jahre noch zählt.
* Die Anforderungen an den Samen selbst (§ 8, Parameter `entspricht`), § 9 Abs 3 und 4 (Inhalt des Besamungsscheins,
  Tierzuchtbescheinigung), die Verwendung von Embryonen (§§ 10, 11).
* § 12 Abs 5 bis 7 (Form der Nachweise, Einsicht in das Strafregister), Abs 8 (Bescheinigung oder Bescheid als Folge),
  Abs 13 und 14 (Mitteilungen), §§ 13 und 14 (Anerkennung ausländischer Ausbildungen, partieller Zugang).

## Rechtsprechung

Eine Suche im RIS nach dem Titel des Gesetzes fand keinen Rechtssatz (VwGH, LVwG, VfGH; 29. Dezember 2026).
Auch die Normsuche nach dem Gesetz unter der angenommenen Abkürzung ‚TZG NÖ 2020‘ blieb ohne Treffer (VwGH, LVwG, VfGH, OGH;
30. Dezember 2026); sie unterscheidet keine Paragraphen. Entscheidungen unter anderer Bezeichnung können fehlen.

Eine Wortsuche nach ‚Besamungstechniker‘ (30. Dezember 2026) fand nur VwGH 92/07/0014 und VfGH B 41/91, beide älter als dieses
Gesetz, sowie Entscheidungen zu anderen Materien; nur die Trefferliste ist gelesen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 9, 12, 23 NÖ TZG 2020 (Besamerinnen, Verlässlichkeit, Anzeige, Samen, Aufbewahrung, vorübergehende Tätigkeit) | `eigenbestand_fremd`

namespace AustrianLawLean.NOeTZG.Besamung

open AustrianLawLean.Grundlagen AustrianLawLean.Tierzucht
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- § 12 Abs 3 NÖ TZG 2020: Zum Ausschlussgrund zählt Tierzuchtrecht nicht, nur das Urteil eines ordentlichen Gerichts.
    @key p12/abs3 -/
def fassung : Halter.Fassung := ⟨false, true⟩

/-- Die Geltung der Fassung. -/
def inkraft : Datum := ⟨2020, 8, 18⟩

/-- § 12 Abs 1 und 3 NÖ TZG 2020: Fehlt die Verlässlichkeit? Die Verurteilung der letzten fünf Jahre schließt sie „jedenfalls“ aus; ohne
    sie entscheidet die Bewertung im Einzelfall.
    @key p12/abs3 -/
def verlaesslich (v : Option Halter.Verurteilung) (bewertung : Wertung) (tag : Datum) : Wertung :=
  Halter.verlaesslich fassung v bewertung tag

/-- § 9 Abs 2, § 12 Abs 1, 2, 4, 8 und § 23 Abs 3 NÖ TZG 2020: Wer darf künstlich besamen, und steht bei Besamungstechnikerinnen und Eigenbestandsbesamerinnen
    Eignung, Verlässlichkeit, Anzeige, Untersagung oder das Übergangsrecht entgegen?
    @key p9/abs2 @key p12/abs1 @key p12/abs2 @key p12/abs4 -/
def besamen (tag : Datum) (p : Halter.Person) : Halter.Taetigkeit := Halter.besamen fassung inkraft tag p

/-- § 9 Abs 1 und 5 NÖ TZG 2020: Darf der Samen verwendet werden? `selberBetrieb`: Das besamte Tier wird im selben Betrieb
    gehalten wie das Spendertier. `veterinaer`: Sind die veterinärrechtlichen Bestimmungen eingehalten?
    Bei der Ausnahme sind die veterinärrechtlichen Bestimmungen einzuhalten (Abs 5 Satz 2). Siehe `Halter.samenVerwendbar`.
    @key p9/abs5 @key p9/abs1 -/
def samenVerwendbar (entspricht veterinaer : Wertung) (selberBetrieb : Bool) : Halter.Taetigkeit :=
  Halter.samenVerwendbar entspricht veterinaer selberBetrieb

/-- § 9 Abs 3 NÖ TZG 2020 (Schlussteil): Sind die Daten zur Besamung am Tag `tag` noch aufzubewahren? Fünf Jahre ab Verwendung des Samens.
    @key p9/abs3 -/
def datenAufbewahren (verwendet tag : Datum) : Bool := Halter.aufzubewahren verwendet tag

/-- § 12 Abs 5 NÖ TZG 2020: Ist die vorgelegte Strafregisterbescheinigung (oder der Ersatznachweis) bei der Vorlage höchstens drei
    Monate alt?
    @key p12/abs5 -/
def nachweisGueltig (ausgestellt vorgelegt : Datum) : Bool := Halter.nachweisFrisch ausgestellt vorgelegt

/-- § 12 Abs 9 bis 12 NÖ TZG 2020: Darf eine in einem anderen Mitgliedstaat, Vertragsstaat oder gleichgestellten Drittstaat (nicht in einem
    anderen Bundesland) niedergelassene Besamungstechnikerin vorübergehend und gelegentlich tätig sein? Siehe `Halter.voruebergehend`.
    @key p12/abs9 @key p12/abs10 @key p12/abs11 @key p12/abs12 -/
def voruebergehend (niedergelassen reglementiert : Bool) (monate : Nat) (meldung : Option Datum) (andereMeldung : Bool)
    (geeignet verlaesslichW : Wertung) (tag : Datum) : Halter.Taetigkeit :=
  if Datum.lt tag inkraft then .offen
  else Halter.voruebergehend niedergelassen reglementiert monate meldung andereMeldung geeignet verlaesslichW tag

example : voruebergehend true true 0 (some ⟨2024, 6, 1⟩) false .ja .ja ⟨2026, 6, 1⟩ = .keinHindernis ∧
    voruebergehend true true 0 (some ⟨2024, 6, 1⟩) false .ja .ja ⟨2026, 6, 2⟩ = .hindernis ∧
    voruebergehend true false 11 (some ⟨2026, 1, 1⟩) false .ja .ja ⟨2026, 6, 1⟩ = .hindernis ∧
    voruebergehend true false 12 (some ⟨2026, 1, 1⟩) false .ja .ja ⟨2026, 6, 1⟩ = .keinHindernis ∧
    voruebergehend true true 0 none true .ja .ja ⟨2026, 6, 1⟩ = .keinHindernis ∧
    voruebergehend false true 120 none true .ja .ja ⟨2026, 6, 1⟩ = .hindernis ∧
    voruebergehend true true 0 none true .ja .nein ⟨2026, 6, 1⟩ = .hindernis ∧
    voruebergehend true true 0 none true .offen .ja ⟨2026, 6, 1⟩ = .offen := by
  decide +kernel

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
@nicht-modelliert p12/abs6: Entfall der Urkunden bei Einsicht in Register; betrifft das Verfahren der Behörde.
@nicht-modelliert p12/abs7: Sinngemäße Geltung für gleichgestellte Staatsangehörige; die Gleichstellung richtet sich nach Unionsrecht und Staatsverträgen.
@nicht-modelliert p12/abs8: Bescheinigung oder Untersagungsbescheid ist die Folge der Prüfung; ein Bescheid geht als Eingabe `untersagt` ein.
@nicht-modelliert p12/abs13: Mitteilungen zwischen Behörden ohne Rechtsfolge für die Person.
@nicht-modelliert p12/abs14: Mitteilungen zwischen Behörden ohne Rechtsfolge für die Person.
-/

end AustrianLawLean.NOeTZG.Besamung

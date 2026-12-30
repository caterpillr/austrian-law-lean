import AustrianLawLean.Tierzucht.Halter

/-!
# Kärntner Tierzuchtgesetz 2020: wer künstlich besamen darf

Gesetzesnummer `20000373`. Fassung: RIS, geltende Fassung am 29. Dezember 2026: § 9 (`LKT40014841`), § 12 (`LKT40019679`), § 21 (`LKT40014853`). § 12 seit dem 5. Juli 2024 (davor `LKT40014844`), §§ 9 und 21 seit dem 29. Juli 2020.

§ 12 Abs 3 K-TZG 2020: „Die Verlässlichkeit einer Person ist jedenfalls dann nicht gegeben, wenn diese in den vorangegangenen fünf Jahren wegen Tierquälerei oder Übertretung von tierschutz-, tierzucht- oder veterinärrechtlichen Bestimmungen rechtskräftig von einem ordentlichen Gericht verurteilt worden ist.“

Lesarten in `Tierzucht.Halter`: fünfter Jahrestag offen; wer beim Inkrafttreten rechtmäßig tätig war, ohne feststehende
Verlässlichkeit offen; „drei Monate“ und „fünf Jahre“ nach Kalendermonaten ohne Verschiebung. `keinHindernis` heißt nur:
Die geprüften Bedingungen stehen nicht entgegen (sie sind notwendig).

## Geltungsbeginn

Seit 29. Juli 2020 (§ 21 Abs 1); § 12 in der geltenden Fassung seit 5. Juli 2024. Davor gibt `besamen` offen. § 21 Abs 7: Wer
beim Inkrafttreten 2020 rechtmäßig tätig war, darf weiterhin tätig sein.

## Nicht modelliert

* Ob das Tier überhaupt unter das Gesetz fällt (Rinder, Schweine, Schafe, Ziegen, Equiden).
* Ob eine nach dem Tilgungsgesetz getilgte Verurteilung innerhalb der fünf Jahre noch zählt.
* Die Anforderungen an den Samen selbst (§ 8, Parameter `entspricht`), § 9 Abs 3 und 4, die Verwendung von Embryonen.
* § 12 Abs 6 bis 8 (Bescheinigung oder Bescheid als Folge, Gleichgestellte, Mitteilungen), § 13 (Anerkennung nach dem
  Kärntner Berufsqualifikationen-Anerkennungsgesetz).

## Rechtsprechung

Eine Suche im RIS nach dem Titel des Gesetzes fand keinen Rechtssatz (VwGH, LVwG, VfGH; 29. Dezember 2026).
Auch die Normsuche nach dem Gesetz unter der angenommenen Abkürzung ‚TZG Ktn 2020‘ blieb ohne Treffer (VwGH, LVwG, VfGH, OGH;
30. Dezember 2026); sie unterscheidet keine Paragraphen. Entscheidungen unter anderer Bezeichnung können fehlen.

Eine Wortsuche nach ‚Besamungstechniker‘ (30. Dezember 2026) fand nur VwGH 92/07/0014 und VfGH B 41/91, beide älter als dieses
Gesetz, sowie Entscheidungen zu anderen Materien; nur die Trefferliste ist gelesen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 9, 12, 21 K-TZG 2020 (Besamer, Verlässlichkeit, Anzeige, Samen, Aufbewahrung) | `eigenbestand_fremd`

namespace AustrianLawLean.KTZG.Besamung

open AustrianLawLean.Grundlagen AustrianLawLean.Tierzucht
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- § 12 Abs 3 K-TZG 2020: Zum Ausschlussgrund zählt auch das Tierzuchtrecht, nur das Urteil eines ordentlichen Gerichts.
    @key p12@LKT40019679/abs3 -/
def fassung : Halter.Fassung := ⟨true, true⟩

/-- Die Geltung der Fassung. -/
def inkraft : Datum := ⟨2024, 7, 5⟩

/-- § 12 Abs 1 und 3 K-TZG 2020: Fehlt die Verlässlichkeit? Die Verurteilung der letzten fünf Jahre schließt sie „jedenfalls“ aus; ohne
    sie entscheidet die Bewertung im Einzelfall.
    @key p12@LKT40019679/abs3 -/
def verlaesslich (v : Option Halter.Verurteilung) (bewertung : Wertung) (tag : Datum) : Wertung :=
  Halter.verlaesslich fassung v bewertung tag

/-- § 9 Abs 2, § 12 Abs 1, 2, 4, 6 und § 21 Abs 7 K-TZG 2020: Wer darf künstlich besamen, und steht bei Besamungstechnikerinnen und Eigenbestandsbesamerinnen
    Eignung, Verlässlichkeit, Anzeige, Untersagung oder das Übergangsrecht entgegen? Nicht geprüft: Wer im Rahmen der
    Dienstleistungsfreiheit tätig wird, hat nach § 12 Abs 7 das K-BQAG zu beachten (nicht gelesen); das `hindernis` ohne
    Anzeige ist für solche Personen nicht belegt.
    @key p9@LKT40014841/abs2 @key p12@LKT40019679/abs1 @key p12@LKT40019679/abs2 @key p12@LKT40019679/abs4 -/
def besamen (tag : Datum) (p : Halter.Person) : Halter.Taetigkeit := Halter.besamen fassung inkraft tag p

/-- § 9 Abs 1 und 5 K-TZG 2020: Darf der Samen verwendet werden? `selberBetrieb`: Das besamte Tier wird im selben Betrieb
    gehalten wie das Spendertier. `veterinaer`: Sind die veterinärrechtlichen Bestimmungen eingehalten?
    In Kärnten verlangt die Ausnahme ausdrücklich, dass der Samen unter Einhaltung der veterinärrechtlichen
    Bestimmungen gewonnen wurde. Siehe `Halter.samenVerwendbar`.
    @key p9@LKT40014841/abs5 @key p9@LKT40014841/abs1 -/
def samenVerwendbar (entspricht veterinaer : Wertung) (selberBetrieb : Bool) : Halter.Taetigkeit :=
  Halter.samenVerwendbar entspricht veterinaer selberBetrieb

/-- § 9 Abs 3 K-TZG 2020 (Schlussteil): Sind die Daten zur Besamung am Tag `tag` noch aufzubewahren? Fünf Jahre ab Verwendung des Samens.
    @key p9@LKT40014841/abs3 -/
def datenAufbewahren (verwendet tag : Datum) : Bool := Halter.aufzubewahren verwendet tag

/-- § 12 Abs 5 K-TZG 2020: Ist die vorgelegte Strafregisterbescheinigung (oder der Ersatznachweis) bei der Vorlage höchstens drei
    Monate alt?
    @key p12@LKT40019679/abs5 -/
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

@nicht-modelliert p9@LKT40014841/abs4: Zuchtbescheinigungen auf Verlangen; Form und Empfänger ohne Entscheidung für die Frage, wer besamen darf.
@nicht-modelliert p12@LKT40019679/abs6: Bescheinigung oder Untersagungsbescheid ist die Folge der Prüfung; ein Bescheid geht als Eingabe `untersagt` ein.
@nicht-modelliert p12@LKT40019679/abs7: Sinngemäße Geltung für gleichgestellte Staatsangehörige; die Gleichstellung richtet sich nach Unionsrecht und Staatsverträgen. Kärnten verweist für die Dienstleistungsfreiheit auf ein eigenes Gesetz.
@nicht-modelliert p12@LKT40019679/abs8: Mitteilungen zwischen Behörden ohne Rechtsfolge für die Person.
-/

end AustrianLawLean.KTZG.Besamung

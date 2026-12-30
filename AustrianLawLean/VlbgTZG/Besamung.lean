import AustrianLawLean.Tierzucht.Halter

/-!
# Tierzuchtgesetz (Vorarlberg): wer künstlich besamen darf

Gesetzesnummer `20001506`. Fassung: RIS, geltende Fassung am 29. Dezember 2026: § 12 (`LVB40038681`), § 13 (`LVB40038682`), § 15 (`LVB40038684`), § 27 (`LVB40038696`). Alle seit dem 4. September 2019.

§ 13 Abs 3: „Die Verlässlichkeit einer Person ist jedenfalls dann nicht gegeben, wenn diese in den vorangegangenen fünf Jahren wegen Tierquälerei oder Übertretung von tierschutz-, tierzucht- oder veterinärrechtlichen Bestimmungen rechtskräftig von einem Gericht verurteilt worden ist.“

Lesarten in `Tierzucht.Halter`: fünfter Jahrestag offen; wer beim Inkrafttreten rechtmäßig tätig war, ohne feststehende
Verlässlichkeit offen; „drei Monate“ und „fünf Jahre“ nach Kalendermonaten ohne Verschiebung. `keinHindernis` heißt nur:
Die geprüften Bedingungen stehen nicht entgegen (sie sind notwendig).
Der Text sagt „von einem Gericht“, nicht „ordentlichen Gericht“: Ob ein Straferkenntnis, das ein Verwaltungsgericht bestätigt,
eine solche Verurteilung ist, bleibt offen.

## Geltungsbeginn

Seit 4. September 2019 (Stand des RIS). Davor offen. § 27 Abs 5: Wer beim Inkrafttreten rechtmäßig tätig war, darf weiterhin
tätig sein.

## Nicht modelliert

* Ob das Tier überhaupt unter das Gesetz fällt (Rinder, Schweine, Schafe, Ziegen, Equiden).
* Ob eine nach dem Tilgungsgesetz getilgte Verurteilung innerhalb der fünf Jahre noch zählt.
* Die Anforderungen an den Samen selbst (§ 11, Parameter `entspricht`), § 12 Abs 4 und 6.
* § 13 Abs 5 bis 7 und 13 (Form der Nachweise, Bescheinigung oder Bescheid, Mitteilungen), Abs 12 (Europäischer
  Berufsausweis bei der Meldung), § 14 (Anerkennung, partieller Berufszugang).

## Rechtsprechung

Eine Suche im RIS nach dem Titel des Gesetzes fand keinen Rechtssatz (VwGH, LVwG, VfGH; 29. Dezember 2026).
Auch die Normsuche nach dem Gesetz unter der angenommenen Abkürzung ‚TZG Vlbg‘ blieb ohne Treffer (VwGH, LVwG, VfGH, OGH;
30. Dezember 2026); sie unterscheidet keine Paragraphen. Entscheidungen unter anderer Bezeichnung können fehlen.

Eine Wortsuche nach ‚Besamungstechniker‘ (30. Dezember 2026) fand nur VwGH 92/07/0014 und VfGH B 41/91, beide älter als dieses
Gesetz, sowie Entscheidungen zu anderen Materien; nur die Trefferliste ist gelesen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 12, 13, 27 Tierzuchtgesetz (Vorarlberg) (Besamende Personen, Verlässlichkeit, Anzeige, Samen, Aufbewahrung, vorübergehende Tätigkeit) | `eigenbestand_fremd`

namespace AustrianLawLean.VlbgTZG.Besamung

open AustrianLawLean.Grundlagen AustrianLawLean.Tierzucht
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- § 13 Abs 3 Tierzuchtgesetz (Vorarlberg): Zum Ausschlussgrund zählt auch das Tierzuchtrecht; jedes Gericht.
    @key p13/abs3 -/
def fassung : Halter.Fassung := ⟨true, false⟩

/-- Die Geltung der Fassung. -/
def inkraft : Datum := ⟨2019, 9, 4⟩

/-- § 13 Abs 1 und 3 Tierzuchtgesetz (Vorarlberg): Fehlt die Verlässlichkeit? Die Verurteilung der letzten fünf Jahre schließt sie „jedenfalls“ aus; ohne
    sie entscheidet die Bewertung im Einzelfall.
    @key p13/abs3 -/
def verlaesslich (v : Option Halter.Verurteilung) (bewertung : Wertung) (tag : Datum) : Wertung :=
  Halter.verlaesslich fassung v bewertung tag

/-- § 12 Abs 2, § 13 Abs 1, 2, 4, 7 und § 27 Abs 5 Tierzuchtgesetz (Vorarlberg): Wer darf künstlich besamen, und steht bei Besamungstechnikerinnen und Eigenbestandsbesamerinnen
    Eignung, Verlässlichkeit, Anzeige, Untersagung oder das Übergangsrecht entgegen? Fachlich geeignet ist nach § 13 Abs 2
    nur, wer die Ausbildung laut Verordnung, den Europäischen Berufsausweis oder eine anerkannte Ausbildung hat
    (`nachgewiesen`; auch die Anerkennung zum partiellen Zugang nach § 14 Abs 5). Bloße Gleichwertigkeit ohne Anerkennung
    genügt nicht, `gleichwertig` bleibt deshalb außer Betracht.
    @key p12/abs2 @key p13/abs1 @key p13/abs2 @key p13/abs4 -/
def besamen (tag : Datum) : Halter.Person → Halter.Taetigkeit
  | .tierarzt b => Halter.besamen fassung inkraft tag (.tierarzt b)
  | .besamungstechniker p => Halter.besamen fassung inkraft tag (.besamungstechniker { p with gleichwertig := .nein })
  | .eigenbestand eigen p => Halter.besamen fassung inkraft tag (.eigenbestand eigen { p with gleichwertig := .nein })

/-- § 12 Abs 1 und 7 Tierzuchtgesetz (Vorarlberg): Darf der Samen verwendet werden? `selberBetrieb`: Das besamte Tier wird im selben Betrieb
    gehalten wie das Spendertier. `veterinaer`: Sind die veterinärrechtlichen Bestimmungen eingehalten?
    Bei der Ausnahme sind die veterinärrechtlichen Bestimmungen einzuhalten (Abs 7 Satz 2). `verboten`: Die
    Landesregierung hat die Verwendung des Samens dieses Spendertieres wegen eines Erbfehlers mit Verordnung verboten
    (§ 15 Abs 5 und 6); das geht auch der Verwendung im eigenen Betrieb vor (Lesart). Siehe `Halter.samenVerwendbar`.
    @key p12/abs7 @key p12/abs1 @key p15/abs5 @key p15/abs6 -/
def samenVerwendbar (verboten : Bool) (entspricht veterinaer : Wertung) (selberBetrieb : Bool) : Halter.Taetigkeit :=
  if verboten then .hindernis else Halter.samenVerwendbar entspricht veterinaer selberBetrieb

/-- § 12 Abs 5 Tierzuchtgesetz (Vorarlberg): Sind die Daten zur Besamung am Tag `tag` noch aufzubewahren? Fünf Jahre ab Verwendung des Samens.
    @key p12/abs5 -/
def datenAufbewahren (verwendet tag : Datum) : Bool := Halter.aufzubewahren verwendet tag

/-- § 13 Abs 5 Tierzuchtgesetz (Vorarlberg): Ist die vorgelegte Strafregisterbescheinigung (oder der Ersatznachweis) bei der Vorlage höchstens drei
    Monate alt?
    @key p13/abs5 -/
def nachweisGueltig (ausgestellt vorgelegt : Datum) : Bool := Halter.nachweisFrisch ausgestellt vorgelegt

/-- § 13 Abs 8 bis 11 Tierzuchtgesetz (Vorarlberg): Darf eine in einem anderen Land niedergelassene Besamungstechnikerin vorübergehend und gelegentlich tätig
    sein? Siehe `Halter.voruebergehend`.
    @key p13/abs8 @key p13/abs9 @key p13/abs10 @key p13/abs11 -/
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
    besamen ⟨2026, 6, 1⟩ (.besamungstechniker { muster with nachgewiesen := false }) = .hindernis ∧
    besamen ⟨2026, 6, 1⟩ (.besamungstechniker { muster with nachgewiesen := false, gleichwertig := .ja }) = .hindernis ∧
    besamen ⟨2026, 6, 1⟩ (.eigenbestand false muster) = .hindernis ∧
    besamen ⟨2026, 6, 1⟩ (.tierarzt true) = .keinHindernis ∧
    besamen ⟨2018, 6, 1⟩ (.tierarzt true) = .offen := by
  decide +kernel

example : verlaesslich (some ⟨.tierquaelerei, .ordentlichesGericht, ⟨2023, 6, 1⟩⟩) .ja ⟨2026, 6, 1⟩ = .nein ∧
    verlaesslich (some ⟨.tierquaelerei, .behoerde, ⟨2023, 6, 1⟩⟩) .ja ⟨2026, 6, 1⟩ = .ja ∧
    verlaesslich (some ⟨.tierquaelerei, .ordentlichesGericht, ⟨2021, 5, 31⟩⟩) .ja ⟨2026, 6, 1⟩ = .ja ∧
    samenVerwendbar false .ja .ja false = .keinHindernis ∧ samenVerwendbar false .ja .nein false = .hindernis ∧
    samenVerwendbar false .ja .offen false = .offen ∧ samenVerwendbar false .nein .ja true = .keinHindernis ∧
    samenVerwendbar false .nein .nein true = .hindernis ∧ samenVerwendbar false .nein .offen true = .offen ∧
    samenVerwendbar false .nein .ja false = .hindernis ∧ samenVerwendbar false .offen .ja false = .offen ∧
    samenVerwendbar true .ja .ja true = .hindernis ∧
    datenAufbewahren ⟨2026, 3, 10⟩ ⟨2031, 3, 10⟩ = true ∧ datenAufbewahren ⟨2026, 3, 10⟩ ⟨2031, 3, 11⟩ = false ∧
    nachweisGueltig ⟨2026, 1, 15⟩ ⟨2026, 4, 15⟩ = true ∧ nachweisGueltig ⟨2026, 1, 15⟩ ⟨2026, 4, 16⟩ = false := by
  decide +kernel

/-! Stellen ohne eigenes Modell:

@nicht-modelliert p12/abs3: Besamungsschein und Aufzeichnungen: Formpflicht ohne eigene Entscheidung im Modell.
@nicht-modelliert p12/abs4: Mindestangaben der Aufzeichnungen (Katalog).
@nicht-modelliert p12/abs6: Zuchtbescheinigungen auf Verlangen; Form und Empfänger ohne Entscheidung für die Frage, wer besamen darf.
@nicht-modelliert p15/abs1: Meldepflicht über züchterische Vorkommnisse ohne Frist in Tagen.
@nicht-modelliert p15/abs2: Bescheid gegen die gewinnende Besamungsstation mit Ermessen; er betrifft die Abgabe.
@nicht-modelliert p15/abs3: Aufhebung des Bescheides durch die Behörde.
@nicht-modelliert p15/abs4: Gutachten und Mitteilungen der Behörde.
@nicht-modelliert p13/abs6: Sinngemäße Geltung für gleichgestellte Staatsangehörige; die Gleichstellung richtet sich nach Unionsrecht und Staatsverträgen.
@nicht-modelliert p13/abs7: Bescheinigung oder Untersagungsbescheid ist die Folge der Prüfung; ein Bescheid geht als Eingabe `untersagt` ein.
@nicht-modelliert p13/abs12: Meldung mit Europäischem Berufsausweis: Sonderweg nach dem Landes-Dienstleistungs- und Berufsqualifikationsgesetz, nicht gelesen.
@nicht-modelliert p13/abs13: Mitteilungen zwischen Behörden ohne Rechtsfolge für die Person.
-/

end AustrianLawLean.VlbgTZG.Besamung

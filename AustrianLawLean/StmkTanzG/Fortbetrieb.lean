import AustrianLawLean.StmkTanzG.Betrieb

/-!
# Steiermärkisches Tanzschulgesetz 2014: Endigung, Fortbetriebsanzeige, Ortswechsel, Bezeichnung, Titel und Straftatbestände

Fassung: RIS, Landesrecht Steiermark, Gesetzesnummer 20001173, Fassung vom 28. Dezember 2026 (LGBl. Nr. 65/2014, zuletzt geändert durch
LGBl. Nr. 68/2025). Ergänzt `StmkTanzG.Betrieb`.

Zitate (Dokumentnummern `LST…`):
* **§ 3 Abs 3** (`LST40016824`, Auszug): „Sonstige ausländische Rechtsträger, die weder ihren Sitz noch eine Niederlassung in Österreich haben,
  dürfen, soweit Staatsverträge oder EU-Vorschriften nichts anders vorsehen, Tanzunterricht nicht erteilen.“
* **§ 8** (`LST40016829`): „Die Verwendung der Bezeichnung „Tanzschule“ im geschäftlichen Verkehr ist Tanzschulinhaberinnen/Tanzschulinhabern
  vorbehalten.“
* **§ 15 Abs 3** (`LST40016836`): „Das Fortbetriebsrecht ist der Bezirksverwaltungsbehörde ohne unnötigen Aufschub anzuzeigen.“
* **§ 15 Abs 4** (`LST40016836`, Auszug): „Erfüllt die/der Fortbetriebsberechtigte oder deren/dessen gesetzliche Vertreterin/gesetzlicher Vertreter
  nicht die Voraussetzungen des § 4“.
* **§ 17 Abs 1** (`LST40016838`, Auszug): „durch Zurücklegung; 2. durch Entziehung; 3. durch den Tod der Inhaberin/des Inhabers; 4. durch den
  Untergang der juristischen Person oder der Personengesellschaft.“
* **§ 24 Abs 1 Z 5** (`LST40016845`, Auszug): „entgegen der Verpflichtung des § 12 keine Fortbildungslehrgänge absolviert“.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Wie in `StmkTanzG.Betrieb`: vor dem 24. Juni 2014 antworten die Funktionen mit `none`.

## Rechtsprechung

Abgefragt am 28. Dezember 2026: `ris.py judikatur --suchworte Tanzschule` (Justiz: 5 Treffer; LVwG: 13 Treffer, die 10 gezeigten zu anderen
Gesetzen) und `--suchworte Tanzlehrer --gericht Vwgh` (1 Treffer: VwGH 2013/02/0175 zum NÖ Veranstaltungsgesetz 2007). Zu den modellierten Stellen wurde keine Entscheidung gefunden.

## Befunde

* **Tod beendet, aber das Fortbetriebsrecht lebt (`stmk_endigung_tod`):** § 17 Abs 1 Z 3 nennt den Tod als Endigungsgrund; daneben entsteht nach § 15
  Abs 2 Z 1 das Fortbetriebsrecht der Verlassenschaft.
* **Auffangtatbestand (`stmk_auffang`):** Ein Verstoß, den die Z 1 bis 7 nicht nennen (etwa die unterlassene Ruhendmeldung nach § 16), fällt unter die Z 8.

**Annahmen und Lesarten:**
* *Offene Lesart (§ 15 Abs 4):* Ob es genügt, wenn die gesetzliche Vertretung die Voraussetzungen erfüllt, die berechtigte Person selbst aber nicht,
  lässt das „oder“ offen.
* *Lesart (§ 24 Abs 1 Z 8):* Die Z 8 erfasst jeden Verstoß gegen ein Gebot oder Verbot des Gesetzes, den die Z 1 bis 7 nicht schon nennen.
* *Lesart (§ 8):* Wer nicht Inhaber ist, darf die Bezeichnung im geschäftlichen Verkehr nicht verwenden; außerhalb davon sagt § 8 nichts (`offen`).
  Ob Fortbetriebsberechtigte (§ 15) als „Tanzschulinhaber“ zählen und ob § 8 für die nach § 1 ausgenommenen Tänze gilt, entscheidet die
  Eingabe `inhaber` bzw. ist nicht geprüft.

## Nicht modelliert

§ 3 Abs 3 Satz 1 (Aufenthaltsrecht nach anderen Vorschriften, nur als Eingabe), § 9 Abs 4 und 6 (Anzeige und Untersagung der Geschäftsführung, ohne
eigene Frist), § 11 (Ausbildung durch Verordnung), § 13 Abs 2 (Aussehen des Abzeichens), § 17 Abs 3 (Verständigung), § 25 bis § 28 (Umsetzung,
Inkrafttreten).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 3, 6, 8, 13, 15, 17, 24 Steiermärkisches Tanzschulgesetz 2014 | `stmk_endigung_tod`, `stmk_bezeichnung_faelle`

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StmkTanzG.Betrieb

namespace AustrianLawLean.StmkTanzG.Fortbetrieb

/-! ## Ausländische Rechtsträger (§ 3 Abs 3 Satz 2) -/

/-- § 3 Abs 3 Satz 2: Ein ausländischer Rechtsträger, der weder Sitz noch Niederlassung in Österreich hat, darf nicht unterrichten, außer Staatsverträge
oder EU-Vorschriften sehen anderes vor. `ja`: diese Schranke steht nicht entgegen. -/
def auslandsSchrankeFrei (stichtag : Datum) (sitzOderNiederlassungInOesterreich : Bool) (vertragOderEuRecht : Wertung) : Option Wertung :=
  inFassung stichtag (Wertung.oder (Wertung.ofBool sitzOderNiederlassungInOesterreich) vertragOderEuRecht)

/-- Ohne Sitz und ohne Staatsvertrag oder EU-Recht nein. -/
theorem stmk_ausland_faelle :
    auslandsSchrankeFrei ⟨2027, 1, 1⟩ true .nein = some .ja ∧ auslandsSchrankeFrei ⟨2027, 1, 1⟩ false .nein = some .nein ∧
    auslandsSchrankeFrei ⟨2027, 1, 1⟩ false .ja = some .ja ∧ auslandsSchrankeFrei ⟨2027, 1, 1⟩ false .offen = some .offen := by decide

/-! ## Bezeichnung und Titel (§§ 8, 13) -/

/-- § 8: Darf die Bezeichnung „Tanzschule“ verwendet werden? Im geschäftlichen Verkehr nur von Inhabern; außerhalb sagt § 8 nichts. -/
def bezeichnungZulaessig (stichtag : Datum) (inhaber geschaeftlich : Bool) : Option Wertung :=
  inFassung stichtag (if inhaber then .ja else if geschaeftlich then .nein else .offen)

/-- § 13 Abs 1 und 2 sowie § 19 Abs 5: Titel und Abzeichen „Tanzlehrerin/Tanzlehrer“ nach bestandener Prüfung oder anerkannter Ausbildung. -/
def titelBerechtigt (stichtag : Datum) (pruefungBestanden ausbildungAnerkannt : Bool) : Option Bool :=
  inFassung stichtag (pruefungBestanden || ausbildungAnerkannt)

/-- Nichtinhaber im Geschäftsverkehr nein; ohne Prüfung und Anerkennung kein Titel. -/
theorem stmk_bezeichnung_faelle :
    bezeichnungZulaessig ⟨2027, 1, 1⟩ true true = some .ja ∧ bezeichnungZulaessig ⟨2027, 1, 1⟩ false true = some .nein ∧
    bezeichnungZulaessig ⟨2027, 1, 1⟩ false false = some .offen ∧
    titelBerechtigt ⟨2027, 1, 1⟩ true false = some true ∧ titelBerechtigt ⟨2027, 1, 1⟩ false true = some true ∧
    titelBerechtigt ⟨2027, 1, 1⟩ false false = some false := by decide

/-! ## Wechsel des Unterrichtsortes (§ 6 Abs 4, § 3 Abs 2) -/

/-- § 6 Abs 4 mit § 3 Abs 2: Ist die Anzeige des Ortswechsels vollständig? Sie braucht die Anzeige und den Nachweis der Eignung: das Gutachten einer
Ziviltechnikerin oder die unzweifelhafte Ableitbarkeit aus anderen Genehmigungen (Wertung). -/
def wechselVollstaendig (stichtag : Datum) (angezeigt gutachten : Bool) (ausGenehmigungAbleitbar : Wertung) : Option Wertung :=
  inFassung stichtag (Wertung.und (Wertung.ofBool angezeigt) (Wertung.oder (Wertung.ofBool gutachten) ausGenehmigungAbleitbar))

/-- Ohne Anzeige nie; ohne Gutachten entscheidet die Ableitbarkeit. -/
theorem stmk_wechsel_faelle :
    wechselVollstaendig ⟨2027, 1, 1⟩ true true .nein = some .ja ∧ wechselVollstaendig ⟨2027, 1, 1⟩ false true .ja = some .nein ∧
    wechselVollstaendig ⟨2027, 1, 1⟩ true false .ja = some .ja ∧ wechselVollstaendig ⟨2027, 1, 1⟩ true false .nein = some .nein ∧
    wechselVollstaendig ⟨2027, 1, 1⟩ true false .offen = some .offen := by decide

/-! ## Fortbetrieb: Anzeige und Geschäftsführung (§ 15 Abs 3 und 4) -/

/-- § 15 Abs 3: Wurde das Fortbetriebsrecht „ohne unnötigen Aufschub“ angezeigt? Eine Wertung; ohne Anzeige nein. -/
def fortbetriebAnzeige (stichtag : Datum) (angezeigt : Bool) (ohneUnnoetigenAufschub : Wertung) : Option Wertung :=
  inFassung stichtag (Wertung.und (Wertung.ofBool angezeigt) ohneUnnoetigenAufschub)

/-- § 15 Abs 4: Muss unverzüglich eine Geschäftsführerin angezeigt werden? Erfüllt die berechtigte Person § 4: nein. Erfüllt weder sie noch ihre
gesetzliche Vertretung § 4: ja. Erfüllt nur die Vertretung: offene Lesart. -/
def fortbetriebGfNoetig (stichtag : Datum) (berechtigteErfuelltPar4 vertretungErfuelltPar4 : Bool) : Option Wertung :=
  inFassung stichtag <|
    if berechtigteErfuelltPar4 then .nein else if vertretungErfuelltPar4 then .offen else .ja

/-- Die drei Fälle des § 15 Abs 4 und die Anzeige. -/
theorem stmk_fortbetrieb_faelle :
    fortbetriebGfNoetig ⟨2027, 1, 1⟩ true false = some .nein ∧ fortbetriebGfNoetig ⟨2027, 1, 1⟩ false false = some .ja ∧
    fortbetriebGfNoetig ⟨2027, 1, 1⟩ false true = some .offen ∧
    fortbetriebAnzeige ⟨2027, 1, 1⟩ true .ja = some .ja ∧ fortbetriebAnzeige ⟨2027, 1, 1⟩ false .ja = some .nein ∧
    fortbetriebAnzeige ⟨2027, 1, 1⟩ true .offen = some .offen := by decide

/-! ## Endigung der Berechtigung (§ 17 Abs 1) -/

/-- § 17 Abs 1: Endigungsgründe. -/
inductive Endgrund where
  | zuruecklegung | entziehung | tod | untergang
  deriving DecidableEq, Repr

/-- § 17 Abs 1 und § 15 Abs 2 Z 1: Jeder Grund beendet die Berechtigung der bisherigen Inhaberin. Beim Tod entsteht außerdem das Fortbetriebsrecht der
Verlassenschaft. -/
def fortbetriebNachEnde (stichtag : Datum) (g : Endgrund) : Option Bool :=
  inFassung stichtag (g == .tod && (entstehtMit .verlassenschaft).contains .ableben)

/-- Nur der Tod eröffnet den Fortbetrieb. -/
theorem stmk_endigung_tod :
    fortbetriebNachEnde ⟨2027, 1, 1⟩ .tod = some true ∧ fortbetriebNachEnde ⟨2027, 1, 1⟩ .zuruecklegung = some false ∧
    fortbetriebNachEnde ⟨2027, 1, 1⟩ .entziehung = some false ∧ fortbetriebNachEnde ⟨2027, 1, 1⟩ .untergang = some false := by decide

/-! ## Straftatbestände (§ 24 Abs 1) -/

/-- Verhalten, an das § 24 Abs 1 anknüpft. -/
inductive Verhalten where
  /-- Unterricht ohne die Voraussetzungen oder ohne Anzeige nach § 2. -/
  | unterrichtOhneVoraussetzungen
  /-- Unterricht in Räumen, die § 6 nicht entsprechen, oder Ortswechsel ohne Anzeige. -/
  | raeume
  /-- Unberechtigte Verwendung der Bezeichnung „Tanzschule“. -/
  | bezeichnung
  /-- Geschäftsführung nicht bestellt, nicht angezeigt oder ungeeignet. -/
  | geschaeftsfuehrung
  /-- Fortbildungslehrgänge nicht besucht. -/
  | fortbildung
  /-- Titel oder Abzeichen ohne Berechtigung. -/
  | titel
  /-- Rechtsübergang oder Fortbetriebsrecht nicht angezeigt. -/
  | uebergangNichtAngezeigt
  /-- Sonstiger Verstoß gegen ein Gebot oder Verbot des Gesetzes. -/
  | sonstigerVerstoss
  deriving DecidableEq, Repr

/-- § 24 Abs 1: Die Ziffer, unter die das Verhalten fällt. -/
def ziffer : Verhalten → Nat
  | .unterrichtOhneVoraussetzungen => 1
  | .raeume => 2
  | .bezeichnung => 3
  | .geschaeftsfuehrung => 4
  | .fortbildung => 5
  | .titel => 6
  | .uebergangNichtAngezeigt => 7
  | .sonstigerVerstoss => 8

/-- Ausgewiesen (entfaltet nur `ziffer`): Der Auffangtatbestand trägt die Z 8; die Ziffern sind verschieden, und § 24 Abs 2 nennt für alle denselben Höchstbetrag
(`StmkTanzG.Betrieb.strafeHoechstensCent`, 2 200 Euro). -/
theorem stmk_auffang :
    ziffer .sonstigerVerstoss = 8 ∧ ziffer .unterrichtOhneVoraussetzungen = 1 ∧ ziffer .raeume = 2 ∧ ziffer .bezeichnung = 3 ∧
    ziffer .geschaeftsfuehrung = 4 ∧ ziffer .fortbildung = 5 ∧ ziffer .titel = 6 ∧ ziffer .uebergangNichtAngezeigt = 7 ∧
    strafeHoechstensCent ⟨2027, 1, 1⟩ = some 220000 := by decide

end AustrianLawLean.StmkTanzG.Fortbetrieb

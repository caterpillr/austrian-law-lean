import AustrianLawLean.VbgFwG.Dienstpflicht
import AustrianLawLean.Grundlagen.Datum

/-!
# Vorarlberg, Feuerpolizeiordnung: Hilfeleistung im Brandfall, Heranziehung zur Ortsfeuerwehr, Kommandant

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Gesetz über das Feuerpolizeiwesen im Lande Vorarlberg (Feuerpolizeiordnung, LGBl. Nr. 16/1949;
Gesetzesnummer 20000264), Gesamtfassung abgerufen am 25. Dezember 2026. Dokumente: § 14 `LVB40003604`, § 16
`LVB40003605`, § 30 `LVB40003642`, § 36 `LVB40003646`, § 37 `LVB40003647`, § 41 `LVB40003621`, § 59 `LVB40042751`.

## Geltungsbeginn

§§ 30, 36 und 37 in der Fassung LGBl. Nr. 44/2013, in Kraft seit 1. Jänner 2014 (§ 59 Abs 2); §§ 14, 16 und 41 ohne
spätere Änderung. Die Funktionen mit Stichtag geben vor dem 1. Jänner 2014 `none`.

Verglichen am 25. Dezember 2026 mit den Fassungen vom 31. Dezember 2013 (§§ 30, 36, 37): Damals bestand die Feuerwehr
nur aus Männern, die Heranziehung reichte nur bis 50 Jahre, und wählbar waren nur Männer. Die Funktionen ohne Stichtag
bilden unverändert gebliebene Regeln ab.

**§ 14 Abs 1 Feuerpolizeiordnung (Auszug):** „… verpflichtet, ihre Arbeitskraft für die Rettungs- und Löscharbeiten
unentgeltlich zur Verfügung zu stellen, soweit ihr eigener Besitz dadurch nicht gefährdet wird.“
**§ 36 Abs 2 Feuerpolizeiordnung (Auszug):** „Wenn die vorgeschriebene Mindeststärke der Ortsfeuerwehr auf diesem Wege
nicht erreicht werden kann, hat der Bürgermeister die notwendige Ergänzungsmannschaft mit schriftlichem Bescheid zum
Feuerwehrdienst heranzuziehen.“
**§ 37 Abs 1 Feuerpolizeiordnung:** „Der Kommandant der Ortsfeuerwehr wird von deren Angehörigen aus ihren Reihen auf
drei Jahre gewählt.“

## Lesarten

* **„Vom vollendeten 18. bis zum vollendeten 60. Lebensjahr“ (§ 36 Abs 3):** mit 60 ist das 60. Lebensjahr vollendet, die
  Heranziehung endet; `alter` ist das Alter in vollendeten Jahren.
* **Reihenfolge der Heranziehung:** „die jüngeren vor den älteren und zunächst je einer aus jedem Haushalt der
  Hausbesitzer“ sind Vorrangregeln für die Auswahl, keine Befreiung; das Modell prüft nur, wer herangezogen werden darf.

## Nicht modelliert

* § 37 Abs 2 (Wählbarkeit zum Kommandanten).
* § 41 Abs 1 bis 3 (Bestellung von Kommandant und Unterführern der Betriebsfeuerwehr, ihre Voraussetzungen, Einreihung
  und Ausscheidung).
* Wen die Feuerwehr aus dem Kreis des § 30 Abs 1 tatsächlich aufnimmt (Auslese).
* §§ 17, 23 bis 29 (§ 24 Abs 1: `VbgFwG.Funktionen`), 31, 33 bis 35 (außer der Nachbarhilfe in `VbgFwG.Pflichten`), 38 Abs 1 und 2, 39, 40, 42 bis 47a.
* Die Reihenfolge der Heranziehung (jüngere vor älteren, je einer je Haushalt), die Mindeststärke (Bescheid der
  Bezirksverwaltungsbehörde), ob jemand „nicht mehr gerecht wird“ und was triftige Gründe sind (Wertungen).

## Rechtsprechung

Abfragen im RIS am 25. Dezember 2026 in den Entscheidungstexten (Suchworte ‚Feuerpolizeiordnung Vorarlberg
Feuerwehr‘: VwGH 4, LVwG 4, ordentliche Gerichte 1, VfGH 0 Treffer). Die Treffer betreffen Bau- und andere Fragen (etwa
§§ 6, 7, 9 und 17); keine legt die hier modellierten Regeln aus. Das Modell folgt dem Wortlaut.

## Befunde

* **Befreiung (`hilfspflicht_befreiung`):** Heeres-, Sicherheits-, Gesundheits- und Seelsorgedienst sowie gefährdeter
  Besitz schließen die Hilfspflicht aus.
-/

-- Modultabelle: §§ 14, 16, 36, 37 Feuerpolizeiordnung Vorarlberg (Hilfspflicht im Brandfall, Ergänzungsmannschaft, Kommandant) | `hilfspflicht_befreiung`

namespace AustrianLawLean.VbgFwG.Mitglieder

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.VbgFwG.Dienstpflicht

/-- § 59 Abs 2: Geltungsbeginn der Fassung LGBl. Nr. 44/2013. -/
def giltAb : Datum := ⟨2014, 1, 1⟩

/-- § 16 Abs 1: Befreiung von der Dienstpflicht nach den §§ 14 und 15. -/
structure Befreiung where
  /-- lit a: wegen körperlicher oder geistiger Gebrechen nicht fähig. -/
  nichtFaehig : Wertung := .offen
  /-- lit b: im Heeres-, öffentlichen Sicherheits-, Gesundheits- oder Seelsorgedienst tätig. -/
  dienstTaetig : Bool
  deriving DecidableEq, Repr

def befreit (b : Befreiung) : Wertung := Wertung.oder b.nichtFaehig (Wertung.ofBool b.dienstTaetig)

/-- § 14 Abs 1: Pflicht, im Brandfall die Arbeitskraft unentgeltlich zur Verfügung zu stellen: wer sich in der Gemeinde
(auch vorübergehend) aufhält, über Aufforderung, soweit der eigene Besitz nicht gefährdet wird und keine Befreiung nach
§ 16 Abs 1 vorliegt. Ein Alter nennt § 14 nicht. `nein` heißt nur: keine Pflicht nach § 14 Abs 1 (der nur den Brandfall
regelt). -/
def hilfspflicht (brandfall inGemeinde aufgefordert besitzGefaehrdet : Bool) (b : Befreiung) : Wertung :=
  Wertung.und (Wertung.ofBool (brandfall && inGemeinde && aufgefordert && !besitzGefaehrdet)) (Wertung.nicht (befreit b))

/-- § 16 Abs 2 (nur für Fahrzeuge und Zugtiere): Fahrzeuge und Zugtiere des Bundes oder Landes nur mit Zustimmung; die im Gesundheits- und
Rettungsdienst oder von (Tier-)Ärzten genutzten, Zuchthengste, trächtige und säugende Stuten gar nicht. -/
def sacheAnforderbar (bundOderLand zustimmung gesundheitsdienstOderTier : Bool) : Bool :=
  !gesundheitsdienstOderTier && (!bundOderLand || zustimmung)

structure Person where
  maennlich : Bool
  staendigWohnhaft : Bool
  alter : Nat
  befreiung : Befreiung
  betriebsfeuerwehr : Bool
  staendigAusserhalbBeschaeftigt : Bool
  deriving DecidableEq, Repr

/-- § 36 Abs 2 bis 5: Darf der Bürgermeister die Person mit schriftlichem Bescheid zum Feuerwehrdienst heranziehen? Nur
wenn die Mindeststärke freiwillig nicht erreicht wird; Männer, ständig wohnhaft, Alter 18 bis 60, nicht befreit
(Abs 4), nicht in einer Betriebsfeuerwehr und nicht ständig außerhalb der Gemeinde beschäftigt (Abs 5). Vor dem
1. Jänner 2014 `none`. -/
def heranziehbar (p : Person) (mindeststaerkeNichtErreicht : Bool) (stichtag : Datum) : Option Wertung :=
  if Datum.lt stichtag giltAb then none else
  some (Wertung.und (Wertung.ofBool (mindeststaerkeNichtErreicht && !p.betriebsfeuerwehr &&
    !p.staendigAusserhalbBeschaeftigt))
    (Wertung.und (Wertung.ofBool (p.maennlich && p.staendigWohnhaft && decide (18 ≤ p.alter) && decide (p.alter < 60)))
      (Wertung.nicht (befreit p.befreiung))))

/-- § 30 Abs 1: Gehört die Person als freiwillig Gemeldete zum Kreis, aus dem die Feuerwehr ausgelesen wird (`ja` nur mit
Meldung)? Die Feuerwehr ist eine „Auslese“ aus den Dienstpflichtigen, männlichen Jugendlichen von 16 bis 18 und Frauen
von 16 bis 60 (beim Alter 60 offen), die ständig wohnhaft sind und sich beim Bürgermeister gemeldet haben. `ja` heißt
nur Zugehörigkeit zu diesem Kreis, nicht Aufnahme. Männer ab 18 fallen unter § 15 Abs 1; dafür antwortet die Funktion
nicht (`none`), ebenso vor dem 1. Jänner 2014 (damals bestand die Feuerwehr nur aus Männern). -/
def kreisZugehoerig (maennlich staendigWohnhaft gemeldet : Bool) (alter : Nat) (stichtag : Datum) : Option Wertung :=
  if Datum.lt stichtag giltAb || (maennlich && decide (18 ≤ alter)) then none else
  some (Wertung.und (Wertung.ofBool (staendigWohnhaft && gemeldet))
    (if maennlich then Wertung.ofBool (decide (16 ≤ alter) && decide (alter < 18))
     else if alter < 16 then .nein else if alter < 60 then .ja else if alter = 60 then .offen else .nein))

/-- § 37 Abs 1: rechnerisches Ende der dreijährigen Funktionsdauer des Kommandanten. -/
def funktionBis (wahl : Datum) : Datum := Datum.plusJahre wahl 3

/-- § 37 Abs 3: die Wahl ist erst mit der Bestätigung durch den Bezirksfeuerwehrinspektor **und** den Bürgermeister
gültig. -/
def wahlGueltig (gewaehlt bestaetigtInspektor bestaetigtBuergermeister : Bool) : Bool :=
  gewaehlt && bestaetigtInspektor && bestaetigtBuergermeister

/-- § 37 Abs 4: Enthebung durch den Bürgermeister im Einvernehmen mit dem Inspektor, auf begründetes Ersuchen oder wenn
der Kommandant der Aufgabe nicht mehr gerecht wird (Pflicht). -/
def enthebungPflicht (ersuchenAusTriftigenGruenden nichtMehrGerecht : Wertung) (einvernehmen : Bool) : Wertung :=
  Wertung.und (Wertung.ofBool einvernehmen) (Wertung.oder ersuchenAusTriftigenGruenden nichtMehrGerecht)

/-- § 41 Abs 4: Angehörige der Ortsfeuerwehr sind nicht in die Betriebsfeuerwehr einzureihen. -/
def betriebsfeuerwehrMoeglich (ortsfeuerwehrMitglied : Bool) : Bool := !ortsfeuerwehrMitglied

/-! ## Sätze -/

private def fit : Befreiung := ⟨.nein, false⟩

/-- **Befreiung:** Heeres-, Sicherheits-, Gesundheits- und Seelsorgedienst schließen die Hilfspflicht aus, gefährdeter
Besitz ebenso. -/
theorem hilfspflicht_befreiung :
    hilfspflicht true true true false fit = .ja ∧ hilfspflicht true true true false ⟨.nein, true⟩ = .nein ∧
    hilfspflicht true true true true fit = .nein ∧ hilfspflicht true true false false fit = .nein ∧
    hilfspflicht true false true false fit = .nein ∧ hilfspflicht false true true false fit = .nein ∧
    hilfspflicht true true true false ⟨.offen, false⟩ = .offen := by decide

example : sacheAnforderbar false false false = true ∧ sacheAnforderbar true false false = false ∧
    sacheAnforderbar true true false = true ∧ sacheAnforderbar false false true = false := by decide

/-- Ausgewiesen: ohne Unterschreiten der Mindeststärke niemand. -/
theorem ergaenzung_nur_bei_luecke (p : Person) (t : Datum) (h : Datum.lt t giltAb = false) :
    heranziehbar p false t = some .nein := by
  unfold heranziehbar
  rw [h]
  simp only [Bool.false_eq_true, ite_false, Option.some.injEq, Bool.false_and, Wertung.ofBool]
  cases (p.maennlich && p.staendigWohnhaft && decide (18 ≤ p.alter) && decide (p.alter < 60)) <;>
    cases befreit p.befreiung <;> rfl

private def mann : Person := ⟨true, true, 30, fit, false, false⟩

theorem heranziehen_grenzen :
    heranziehbar mann true ⟨2027, 1, 1⟩ = some .ja ∧
    heranziehbar { mann with alter := 17 } true ⟨2027, 1, 1⟩ = some .nein ∧
    heranziehbar { mann with alter := 59 } true ⟨2027, 1, 1⟩ = some .ja ∧
    heranziehbar { mann with alter := 60 } true ⟨2027, 1, 1⟩ = some .nein ∧
    heranziehbar { mann with maennlich := false } true ⟨2027, 1, 1⟩ = some .nein ∧
    heranziehbar { mann with betriebsfeuerwehr := true } true ⟨2027, 1, 1⟩ = some .nein ∧
    heranziehbar { mann with staendigAusserhalbBeschaeftigt := true } true ⟨2027, 1, 1⟩ = some .nein ∧
    heranziehbar { mann with befreiung := ⟨.nein, true⟩ } true ⟨2027, 1, 1⟩ = some .nein ∧
    heranziehbar mann true ⟨2013, 12, 31⟩ = none := by decide

theorem freiwillig_grenzen :
    kreisZugehoerig false true true 16 ⟨2027, 1, 1⟩ = some .ja ∧
    kreisZugehoerig false true true 15 ⟨2027, 1, 1⟩ = some .nein ∧
    kreisZugehoerig false true true 60 ⟨2027, 1, 1⟩ = some .offen ∧
    kreisZugehoerig false true true 61 ⟨2027, 1, 1⟩ = some .nein ∧
    kreisZugehoerig true true true 16 ⟨2027, 1, 1⟩ = some .ja ∧
    kreisZugehoerig true true true 17 ⟨2027, 1, 1⟩ = some .ja ∧
    kreisZugehoerig true true true 18 ⟨2027, 1, 1⟩ = none ∧
    kreisZugehoerig false true false 30 ⟨2027, 1, 1⟩ = some .nein ∧
    kreisZugehoerig false true true 30 ⟨2013, 12, 31⟩ = none ∧
    kreisZugehoerig false true true 30 ⟨2014, 1, 1⟩ = some .ja ∧
    kreisZugehoerig false true true 59 ⟨2027, 1, 1⟩ = some .ja ∧
    kreisZugehoerig true true true 15 ⟨2027, 1, 1⟩ = some .nein := by decide

example : funktionBis ⟨2027, 3, 1⟩ = ⟨2030, 3, 1⟩ ∧ wahlGueltig true true true = true ∧
    wahlGueltig true true false = false ∧ wahlGueltig true false true = false ∧
    enthebungPflicht .ja .nein true = .ja ∧ enthebungPflicht .ja .nein false = .nein ∧
    enthebungPflicht .nein .offen true = .offen ∧ betriebsfeuerwehrMoeglich true = false := by decide

end AustrianLawLean.VbgFwG.Mitglieder

import AustrianLawLean.ASchG.ArbeitsmittelPruefung

/-!
# Grenzwerte in der Luft am Arbeitsplatz und Messungen (§§ 45, 46 ASchG)

Fassung: RIS, ArbeitnehmerInnenschutzgesetz (Gesetzesnummer `10008910`), geltende Fassung am 28. Dezember 2026. § 45 (`NOR12108942`), § 46 (`NOR40170533`).

Dazu aus der Grenzwerteverordnung 2025 (BGBl. II Nr. 253/2001): § 28 (`NOR40135104`), § 29 (`NOR40135105`), § 30 (`NOR40079295`).

* **MAK-Wert:** Bis zu diesem Wert schadet der Stoff im Allgemeinen nicht. Er darf nicht überschritten werden.
* **TRK-Wert:** gilt für Stoffe, bei denen es keinen gesundheitlich begründeten Wert gibt. Er muss immer so weit wie möglich unterschritten werden.
* **Kein Grenzwert:** Dann muss die Belastung so gering wie möglich sein.
* **Messen:** nötig, wenn ein Stoff mit Grenzwert vorkommt oder nicht sicher auszuschließen ist. Es geht auch ohne Messung, wenn Vergleichsdaten zeigen, dass der Wert unterschritten wird. Zeigen sie nicht, wie hoch die Belastung ist, muss trotzdem jedes Jahr kontrolliert werden.
* **Wieder messen:** Liegt das Ergebnis zwischen dem halben und dem ganzen Grenzwert, mindestens einmal im Kalenderjahr und längstens nach 15 Monaten.
* **Laufend überwachen:** Kann der Grenzwert plötzlich überschritten werden und trägt niemand Atemschutz, ist die Luft zu überwachen. Dasselbe gilt immer beim Einsteigen in Behälter und bei Arbeiten an Anlagen mit gesundheitsgefährdenden Stoffen. Die wiederkehrenden Kontrollmessungen entfallen dann (§§ 29 und 30 der Grenzwerteverordnung).
* **Seit wann:** § 45 gilt in dieser Fassung seit 1. Jänner 1995, § 46 seit 30. Juni 2006. Frühere Zeiten sind nicht geprüft.

## Rechtsprechung

Gesucht am 28. Dezember 2026 (nur Rechtssätze): VwGH, OGH und VfGH zu `ASchG §45` und `§46`. Keine Treffer.

## Zweifel

* **Welcher Wert:** Die Grenzwerte stehen in Anhang I der Grenzwerteverordnung und sind hier Eingabe. Für kurze Spitzen gibt es eigene Kurzzeitwerte. Sie sind nicht modelliert.
* **TRK-Wert nicht erreichbar:** § 45 verlangt, dass der Wert unterschritten wird, sagt aber nicht, was gilt, wenn das trotz aller Maßnahmen nicht gelingt. Nach § 28 Abs 3 der Verordnung braucht es dann keine weiteren Messungen. Ob weitergearbeitet werden darf, ist `offen`.
* **Holzstaub und Asbest:** Für beide hat die Verordnung eigene Regeln. Sie sind hier nicht geprüft.
* **Schwangere und Stillende:** Für sie kann auch ein eingehaltener MAK-Wert zu hoch sein (§ 2 Abs 2 der Grenzwerteverordnung).
* **Abstände verlängern:** Nach zwei guten Kontrollmessungen hintereinander darf der Abstand verdoppelt werden, nach einer weiteren kann die Kontrolle entfallen (§ 29 Abs 2). Ob das auch für die jährliche Kontrolle nach Abs 4 gilt, sagt die Verordnung nicht. Das Modell nennt dort nur den jährlichen Abstand.

## Nicht modelliert

* @nicht-modelliert 10008910/p45/abs1: Begriff des MAK-Werts.
* @nicht-modelliert 10008910/p45/abs2: Begriff des TRK-Werts.
* @nicht-modelliert 10008910/p45/abs3/satz2: den MAK-Wert möglichst weit unterschreiten (nur anzustreben).
* @nicht-modelliert 10008910/p45/abs5: Maßnahmen für Zwischenfälle vorher festlegen.
* @nicht-modelliert 10008910/p46/abs3: Fachkunde und Einrichtung für Messungen.
* @nicht-modelliert 10008910/p46/abs4: Anforderungen an das Messverfahren.
* @nicht-modelliert 10008910/p46/abs5: Messverfahren bei Explosions- und Brandgefahr.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 45, 46 ASchG, §§ 28 bis 30 Grenzwerteverordnung: MAK-Wert, TRK-Wert, wann und wie oft gemessen wird | `mak_wert_nicht_ueberschreiten`, `trk_wert_moeglichst_weit_darunter`, `kontrollmessung_jaehrlich`

namespace AustrianLawLean.ASchG.Grenzwerte

open Grundlagen (Datum)
open Grundlagen.Wertung (Wertung)

/-- Grenzwert für einen gesundheitsgefährdenden Stoff, in einer beliebigen festen Einheit. -/
inductive Grenzwert where
  /-- Maximale Arbeitsplatz-Konzentration. -/
  | mak (wert : Nat)
  /-- Technische Richtkonzentration. -/
  | trk (wert : Nat)
  | keiner
  deriving DecidableEq, Repr

/-- § 45 Abs 3 Satz 1, Abs 4 und Abs 7: Ist die gemessene Belastung zulässig? `weiterSenkbar`: Sie ließe sich noch verringern.
    * @key 10008910/p45/abs3/satz1
    * @key 10008910/p45/abs4
    * @key 10008910/p45/abs7 -/
def belastungOk (g : Grenzwert) (gemessen : Nat) (weiterSenkbar : Wertung) : Wertung :=
  match g with
  | .mak wert => Wertung.ofBool (gemessen ≤ wert)
  | .trk wert => Wertung.und (if gemessen < wert then .ja else .offen) weiterSenkbar.nicht
  | .keiner => weiterSenkbar.nicht

/-- § 45 Abs 6: Darf jemand nach einem Zwischenfall arbeiten, solange der Grenzwert überschritten ist? `notwendigeArbeit`: Reparatur oder andere notwendige Arbeit.
    * @key 10008910/p45/abs6 -/
def arbeitBeiUeberschreitung (notwendigeArbeit dauerKurz schutzausruestung : Bool) : Bool := notwendigeArbeit && dauerKurz && schutzausruestung

/-- § 46 Abs 1 mit § 28 Abs 1 und 5 der Grenzwerteverordnung: Muss gemessen werden? `ausgeschlossen`: Der Stoff mit Grenzwert kommt sicher nicht vor. `durchVergleichNachgewiesen`: Vergleichsdaten zeigen repräsentativ, dass der Wert unterschritten wird.
    * @key 10008910/p46/abs1 -/
def messungNoetig (ausgeschlossen : Bool) (durchVergleichNachgewiesen : Wertung) : Wertung :=
  if ausgeschlossen then .nein else durchVergleichNachgewiesen.nicht

/-- § 46 Abs 2: Muss bei explosions- oder brandgefährlichen Stoffen gemessen werden?
    * @key 10008910/p46/abs2 -/
def messungBeiBrandgefahr (inVerwendung : Bool) (gefaehrlicheKonzentrationAusgeschlossen : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool inVerwendung) gefaehrlicheKonzentrationAusgeschlossen.nicht

/-- Was nach einer Messung zu tun ist. -/
inductive Folge where
  /-- Ursache suchen, Abhilfe schaffen und neu messen. -/
  | abhilfeUndNeuMessen
  /-- Ursache suchen und Abhilfe schaffen. -/
  | abhilfe
  /-- Mindestens einmal im Kalenderjahr, längstens nach 15 Monaten wieder messen. -/
  | jaehrlich
  /-- In angemessenen Abständen wieder messen, die im Sicherheitsdokument festzulegen sind. -/
  | angemessen
  /-- Laufend überwachen, etwa mit Messgerät oder Überwachung der Absaugung, und rechtzeitig warnen. Kontrollmessungen sind nicht nötig. -/
  | ueberwachen
  deriving DecidableEq, Repr

/-- § 30 Abs 1 und 3 der Grenzwerteverordnung: Ist die Luft laufend zu überwachen? `ploetzlichUeberschreitbar`: Plötzliche Überschreitungen sind nicht sicher ausgeschlossen. `inAnlagen`: Jemand steigt in Betriebseinrichtungen ein oder arbeitet daran, in denen gesundheitsgefährdende Stoffe sind, waren oder sich ansammeln können oder der Sauerstoff knapp werden kann. -/
def ueberwachungNoetig (ploetzlichUeberschreitbar : Wertung) (atemschutz inAnlagen : Bool) : Wertung :=
  if inAnlagen then .ja else if atemschutz then .nein else ploetzlichUeberschreitbar

/-- § 46 Abs 6 und 7 mit § 29 Abs 3 und Abs 4 Z 1 der Grenzwerteverordnung: Was folgt aus der ersten Messung eines Tagesmittelwerts? `ueberwacht`: Es ist ein Fall des § 30 der Verordnung (`ueberwachungNoetig`).
    * @key 10008910/p46/abs6
    * @key 10008910/p46/abs7 -/
def nachMessung (ueberwacht : Bool) (gemessen grenzwert : Nat) : Folge :=
  if grenzwert < gemessen then .abhilfeUndNeuMessen else if ueberwacht then .ueberwachen else if grenzwert ≤ 2 * gemessen then .jaehrlich else .angemessen

/-- § 29 Abs 3 und Abs 4 Z 2 der Grenzwerteverordnung: Welche Kontrolle ist nötig, wenn Vergleichsdaten statt einer Messung zeigen, dass der Grenzwert unterschritten wird? `hoeheBekannt`: Auch die konkrete Höhe der Belastung ist nachgewiesen. -/
def nachBewertung (ueberwacht hoeheBekannt : Bool) : Folge := if ueberwacht then .ueberwachen else if hoeheBekannt then .angemessen else .jaehrlich

/-- § 46 Abs 8: Was folgt aus einer Messung bei Explosions- oder Brandgefahr? `none`: nichts weiter.
    * @key 10008910/p46/abs8 -/
def nachMessungBrandgefahr (gefaehrlicheKonzentration : Bool) : Option Folge := if gefaehrlicheKonzentration then some .abhilfe else none

/-- § 29 Abs 4 der Grenzwerteverordnung: letzter Tag für die nächste jährliche Kontrollmessung. Die Regel ist dieselbe wie bei der Prüfung von Arbeitsmitteln. -/
def kontrollmessungBis (letzte : Datum) : Datum := ArbeitsmittelPruefung.naechstePruefungBis letzte

/-- **MAK-Wert:** Genau am Grenzwert ist es noch erlaubt, darüber nicht. -/
theorem mak_wert_nicht_ueberschreiten : belastungOk (.mak 20) 20 .ja = .ja ∧ belastungOk (.mak 20) 21 .nein = .nein := by decide

/-- **TRK-Wert:** Er genügt nicht. Lässt sich die Belastung weiter senken, muss das geschehen. Wird der Wert erreicht und geht es nicht besser, ist die Rechtslage offen. -/
theorem trk_wert_moeglichst_weit_darunter :
    belastungOk (.trk 20) 19 .nein = .ja ∧ belastungOk (.trk 20) 19 .ja = .nein ∧ belastungOk (.trk 20) 20 .nein = .offen ∧ belastungOk (.trk 20) 21 .ja = .nein ∧ belastungOk (.trk 20) 5 .offen = .offen := by decide

/-- **Kein Grenzwert:** Dann muss die Belastung so gering wie möglich sein. -/
theorem ohne_grenzwert_so_gering_wie_moeglich : belastungOk .keiner 5 .ja = .nein ∧ belastungOk .keiner 5 .nein = .ja := by decide

/-- **Nach einem Zwischenfall:** Nur wer reparieren muss, darf hinein, kurz und mit Schutzausrüstung. -/
theorem zwischenfall_nur_notwendige_arbeit :
    arbeitBeiUeberschreitung true true true = true ∧ arbeitBeiUeberschreitung false true true = false ∧ arbeitBeiUeberschreitung true false true = false ∧ arbeitBeiUeberschreitung true true false = false := by decide

/-- **Wann messen:** wenn ein Stoff mit Grenzwert nicht sicher auszuschließen ist, außer Vergleichsdaten genügen. -/
theorem messen_ausser_vergleichsdaten_genuegen :
    messungNoetig false .nein = .ja ∧ messungNoetig false .ja = .nein ∧ messungNoetig true .nein = .nein ∧
    messungBeiBrandgefahr true .nein = .ja ∧ messungBeiBrandgefahr true .ja = .nein ∧ messungBeiBrandgefahr false .nein = .nein := by decide

/-- **Nach der Messung:** Über dem Grenzwert sofort handeln und neu messen. Ab dem halben Grenzwert jährlich kontrollieren. -/
theorem kontrollmessung_jaehrlich :
    nachMessung false 21 20 = .abhilfeUndNeuMessen ∧ nachMessung false 20 20 = .jaehrlich ∧ nachMessung false 10 20 = .jaehrlich ∧ nachMessung false 9 20 = .angemessen ∧
    kontrollmessungBis ⟨2026, 3, 10⟩ = ⟨2027, 6, 10⟩ ∧ kontrollmessungBis ⟨2026, 11, 5⟩ = ⟨2027, 12, 31⟩ := by decide +kernel

/-- **Überwachen statt nachmessen:** Wo die Luft laufend zu überwachen ist, entfallen die Kontrollmessungen. Nach einer Überschreitung ist trotzdem sofort zu handeln. -/
theorem ueberwachen_statt_kontrollmessung :
    ueberwachungNoetig .ja false false = .ja ∧ ueberwachungNoetig .ja true false = .nein ∧ ueberwachungNoetig .nein true true = .ja ∧ ueberwachungNoetig .offen false false = .offen ∧
    nachMessung true 15 20 = .ueberwachen ∧ nachMessung true 21 20 = .abhilfeUndNeuMessen ∧ nachBewertung true false = .ueberwachen := by decide

/-- **Ohne Messung:** Ist nur sicher, dass der Grenzwert unterschritten wird, aber nicht wie weit, ist jedes Jahr zu kontrollieren. -/
theorem ohne_messung_jaehrlich_kontrollieren : nachBewertung false false = .jaehrlich ∧ nachBewertung false true = .angemessen := by decide

/-- **Brandgefahr:** Ist die Konzentration gefährlich, ist sofort Abhilfe nötig. -/
theorem brandgefahr_sofort_abhilfe : nachMessungBrandgefahr true = some .abhilfe ∧ nachMessungBrandgefahr false = none := by decide

end AustrianLawLean.ASchG.Grenzwerte

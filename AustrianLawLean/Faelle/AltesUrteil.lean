import AustrianLawLean.TilgG.Tilgungsfrist
import AustrianLawLean.TilgG.Auskunft
import AustrianLawLean.TilgG.Anschluss

/-!
# Fall 6.11: Das alte Urteil: Wann ist Anton wieder unbescholten?

## Sachverhalt

Anton Gruber wurde im Jänner 2018 wegen Betrugs zu vier Monaten Freiheitsstrafe verurteilt, bedingt
nachgesehen (rechtskräftig Jänner 2018). Im Mai 2021 verurteilte ihn ein Gericht wegen Sachbeschädigung zu
einer Geldstrafe von 60 Tagessätzen (Ersatzfreiheitsstrafe 30 Tage), die er im Juni 2021 bezahlte. Im
Dezember 2026 will er ein Handelsgewerbe anmelden. Er fragt: Ist er im Dezember 2026 schon gerichtlich
unbescholten? Hätte ihn das Urteil von 2018 allein schon 2023 befreit? Stand 2024, als er sich bei einem
Arbeitgeber bewarb, etwas in der Strafregisterbescheinigung, und musste er das Urteil angeben? Und was wäre
gewesen, wenn die Geldstrafe 62 Tagessätze mit 31 Tagen Ersatzfreiheitsstrafe gewesen wären?

Zeitrechnung des Modells: Monat 0 ist der Jänner 2018, der Dezember 2026 der Monat 107.

## Was der Fall zeigt

* **Das erste Urteil allein:** Vier Monate (120 Tage) bedingt, das ist eine höchstens einjährige
  Freiheitsstrafe, also fünf Jahre (§ 3 Abs 1 Z 2 TilgG), Beginn mit der Nachsicht im Monat 0: getilgt im
  Monat 60 (Jänner 2023). Wegen der zweiten Verurteilung im Monat 40, bevor die erste getilgt ist, tilgen
  aber beide nur gemeinsam (§ 4 Abs 1) (`anton_einzeln_und_gemeinsam`).
* **Ein Tag Ersatzfreiheitsstrafe macht zwei Jahre Unterschied:** Die Geldstrafe mit 30 Tagen
  Ersatzfreiheitsstrafe übersteigt einen Monat nicht (§ 4 Abs 3): sie verlängert die Frist des ersten Urteils
  nicht. Die Tilgung ist gemeinsam im Monat 101 (Juni 2026, fünf Jahre nach dem Beginn der zweiten Frist im
  Monat 41); im Dezember 2026 ist Anton unbescholten (`anton_unbescholten`). Mit 31 Tagen Ersatzfreiheitsstrafe
  ist die zweite Verurteilung nicht mehr geringfügig: Die gemeinsame Frist ist die Frist für die Summe der
  Strafen (fünf Jahre), mindestens aber die späteste Einzelfrist (fünf Jahre) plus zwei Jahre für zwei
  Verurteilungen, gerechnet ab dem gemeinsamen Beginn im Monat 41: getilgt im Monat 125 (Juni 2028)
  (`variante_31_tage`).
* **Gewerbe (§ 13 GewO):** 120 Tage Freiheitsstrafe sind mehr als drei Monate; solange das Urteil ungetilgt
  ist, ist Anton von der Gewerbeausübung ausgeschlossen (2024 ja, Dezember 2026 im Hauptfall nein, in der
  Variante ja) (`anton_gewerbe`). Der Satz gilt, weil die Tilgung alle nachteiligen Folgen erlöschen lässt
  (§ 1 Abs 2 TilgG, `Anschluss.getilgt_schliesst_nicht_aus`).
* **Strafregisterbescheinigung und Angabepflicht:** 2024 sind beide Verurteilungen ungetilgt, aber beschränkt
  auskunftspflichtig: die erste, weil mehr als drei, aber nicht mehr als sechs Monate drei Jahre nach der
  bedingten Nachsicht (Monat 36), die zweite sofort (höchstens drei Monate Ersatzfreiheitsstrafe), und es sind
  höchstens vier Verurteilungen mit zusammen nicht mehr als neun Monaten (§ 6 Abs 2, 3 und 6). Die allgemeine
  Bescheinigung für den Arbeitgeber ist leer, und Anton musste die Verurteilungen dort nicht angeben (§ 6 Abs 5);
  die Waffenbehörde (§ 6 Abs 1 Z 3) hätte sie gesehen (`anton_auskunft`). Nach der Tilgung gilt § 1 Abs 5:
  grundsätzlich nirgends mehr (Ausnahmen etwa §§ 9b, 10a StRegG, nicht modelliert).
* **Wissen ist nicht Tatbestand:** Die Beschränkung der Auskunft beendet den Gewerbeausschluss nicht; die
  Gewerbebehörde ist im Modell nicht unter den Empfängern des § 6 Abs 1 (Z 4 nennt nur bestimmte Gewerbe) und
  Anton ist ihr gegenüber nach § 6 Abs 5 nicht zur Angabe verpflichtet. Ob und wie die Behörde den
  Ausschluss in der Praxis feststellt, ist nicht modelliert (siehe „Nicht modelliert“).

## Verwendete Normen

RIS, Fassung vom 5. Dezember 2026, CC BY 4.0. Der Wortlaut steht in den importierten Modulen:
Tilgungsgesetz 1972 §§ 1 (`NOR40270719`), 2 (`NOR12029049`), 3 (`NOR40270720`), 4 (`NOR40270721`), 4a
(`NOR40270718`), 5 (`NOR40105172`), 6 (`NOR40272233`); Strafregistergesetz 1968 § 9 (`NOR40217827`), § 10
(`NOR40270701`); GewO § 13 Abs 1 (siehe `GewO/Gewerbe.lean`).

## Nicht modelliert

* Ob die Gewerbebehörde auf anderem Weg vom Ausschluss erfährt (etwa durch eine Mitwirkungspflicht im
  Verfahren nach der GewO); Fachleute prüfen, wie sich § 13 Abs 1 GewO und § 6 TilgG in der Praxis
  zueinander verhalten.
* Tagesgenaue Fristen (das Modell rechnet in ganzen Monaten, siehe `TilgG/Tilgungsfrist.lean`), die
  Frage, ob der Vollzug der Geldstrafe im Juni 2021 genau im Monat 41 „vollzogen“ ist, und die
  Rechtskraft der bedingten Nachsicht im Jänner 2018.
* Die Staatsbürgerschaft, der Passversagungsgrund und andere Folgen (hier nur Gewerbe).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Faelle.AltesUrteil

open TilgG Tilgungsfrist Auskunft

/-- Das Urteil von 2018: vier Monate (120 Tage) Freiheitsstrafe, bedingt nachgesehen (Monat 0). -/
def anton1 : Verurteilung := { rechtskraft := 0, freiheitTage := 120, bedingtAb := some 0 }

/-- Das Urteil von 2021: 60 Tagessätze, 30 Tage Ersatzfreiheitsstrafe, bezahlt im Monat 41. -/
def anton2 : Verurteilung :=
  { rechtskraft := 40, tagessaetze := 60, ersatzTage := 30, vollzug := .beendetIm 41 }

/-- Variante: 62 Tagessätze, 31 Tage Ersatzfreiheitsstrafe. -/
def anton2' : Verurteilung :=
  { rechtskraft := 40, tagessaetze := 62, ersatzTage := 31, vollzug := .beendetIm 41 }

/-- Teil 1: Das Urteil von 2018 allein wäre im Monat 60 (Jänner 2023) getilgt; die zweite
    Verurteilung wird vorher rechtskräftig und gehört in dieselbe Gruppe. Die Geldstrafe mit 30 Tagen
    Ersatzfreiheitsstrafe ist geringfügig (§ 4 Abs 3), die Gruppe wird im Monat 101 gemeinsam getilgt. -/
theorem anton_einzeln_und_gemeinsam :
    tilgungsende [anton1] anton1 = .am 60 ∧ vorherUngetilgt anton1 anton2 = true ∧
    geringfuegig anton2 = true ∧ geringfuegig anton1 = false ∧
    tilgungsende [anton1, anton2] anton1 = .am 101 ∧
    tilgungsende [anton1, anton2] anton2 = .am 101 ∧
    getilgt 71 [anton1, anton2] anton1 = false := by
  decide

/-- Teil 2: Im Dezember 2026 (Monat 107) ist Anton gerichtlich unbescholten; im Monat 100 noch nicht,
    im Monat 101 (Juni 2026) schon. -/
theorem anton_unbescholten :
    gerichtlichUnbescholten 100 [anton1, anton2] = false ∧
    gerichtlichUnbescholten 101 [anton1, anton2] = true ∧
    gerichtlichUnbescholten 107 [anton1, anton2] = true := by
  decide

/-- Teil 3: Mit 31 Tagen Ersatzfreiheitsstrafe ist die zweite Verurteilung nicht geringfügig; beide
    Verurteilungen werden erst im Monat 125 (Juni 2028) getilgt, Anton ist im Dezember 2026 nicht
    unbescholten. -/
theorem variante_31_tage :
    geringfuegig anton2' = false ∧
    tilgungsende [anton1, anton2'] anton1 = .am 125 ∧
    gerichtlichUnbescholten 107 [anton1, anton2'] = false ∧
    gerichtlichUnbescholten 125 [anton1, anton2'] = true := by
  decide

/-- Teil 4: Gewerbeausschluss nach § 13 Abs 1 GewO: 2024 (Monat 72) ja, Dezember 2026 im Hauptfall nein
    (alles getilgt), in der Variante ja; die zweite Verurteilung schließt nie aus. -/
theorem anton_gewerbe :
    GewO.Gewerbe.schliesstAus (Anschluss.zuGewerbe 72 [anton1, anton2] anton1 false) = true ∧
    GewO.Gewerbe.schliesstAus (Anschluss.zuGewerbe 107 [anton1, anton2] anton1 false) = false ∧
    GewO.Gewerbe.schliesstAus (Anschluss.zuGewerbe 107 [anton1, anton2'] anton1 false) = true ∧
    GewO.Gewerbe.schliesstAus (Anschluss.zuGewerbe 72 [anton1, anton2] anton2 false) = false := by
  decide

/-- Teil 5: Auskunft und Bescheinigung. 2024 (Monat 72) sind beide Verurteilungen beschränkt; die
    allgemeine Bescheinigung ist leer, die Waffenbehörde sieht sie, eine sonstige Stelle nicht; die
    Angabepflicht fehlt gegenüber einem privaten Arbeitgeber. Im Dezember 2026 sind sie im Hauptfall
    getilgt, in der Variante weiterhin beschränkt. Bei der Bescheinigung für die Kinder- und
    Jugendfürsorge (mit Kennzeichnung) erscheint die ungetilgte Verurteilung auch beschränkt, die
    getilgte nie. -/
theorem anton_auskunft :
    bescheinigung 72 .normal true false [⟨anton1, false⟩, ⟨anton2, false⟩] = .keineVerurteilung ∧
    inAuskunft 72 [anton1, anton2] anton1 .waffenZ3 = true ∧
    inAuskunft 72 [anton1, anton2] anton1 .sonstige = false ∧
    Empfaenger.mussAngeben .sonstige = some false ∧
    inAuskunft 107 [anton1, anton2] anton1 .waffenZ3 = false ∧
    inAuskunft 107 [anton1, anton2'] anton1 .waffenZ3 = true ∧
    inAuskunft 107 [anton1, anton2'] anton1 .sonstige = false ∧
    bescheinigung 107 .kinderJugend true false [⟨anton1, true⟩, ⟨anton2', false⟩] = .eintraege 1 ∧
    bescheinigung 107 .kinderJugend true false [⟨anton1, true⟩, ⟨anton2, false⟩] = .keineVerurteilung ∧
    bescheinigung 107 .normal true true [⟨anton1, false⟩] = .abgelehnt := by
  decide

end AustrianLawLean.Faelle.AltesUrteil

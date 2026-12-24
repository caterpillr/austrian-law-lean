import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Studentenheim: sofortige Auflösung, Gastvertrag und 24-Monats-Vertrag (§ 12 Abs 5 und 6, § 5b Abs 1 Satz 1, § 5a Abs 2 Satz 1 StudHG)

Fassung: RIS, geltende Fassung am 13. Dezember 2026, CC BY 4.0. Studentenheimgesetz (StudHG, BGBl. Nr. 291/1986, Gesetzesnummer
10009618, zuletzt geändert durch BGBl. I Nr. 15/2019): § 12 (`NOR40212083`, ab 1. 9. 2019), § 5b (`NOR40212094`, ab 1. 9. 2019),
§ 5a (`NOR40212076`, ab 1. 9. 2019). Ergänzt `StudHG/Vertrag.lean`, das die Kündigung nach § 12 Abs 1 und 2 modelliert.

## Geltungsbeginn

§ 12 (Abs 5 und 6), § 5a und § 5b in der Fassung BGBl. I Nr. 15/2019 gelten nach § 21 Abs 4 StudHG ab 1. 9. 2019. Die Funktionen mit dem Zusatz „Am“ (Stichtag) geben vor dem 1. 9. 2019 `offen` zurück, nie die heutige Regel. § 21 Abs 4 nennt außerdem: § 16 und § 19 treten mit Ablauf des 31. August 2019 außer Kraft (nicht Gegenstand dieses
Moduls). Eine Übergangsregel für bestehende Verträge nennt § 21 Abs 4 im gelesenen Wortlaut nicht; der Stichtag ist deshalb der Tag
der Handlung (Kündigung, Vertragsabschluss), eine Lesart. Ältere Fassungen (vor 2019) sind nicht geprüft; die Versionsliste des RIS
ist nicht ausgewertet.

Lesarten (nicht vom Gesetz selbst entschieden):
* **Auflösung nach Abs 5 ist eine eigene Befugnis neben der Kündigung nach Abs 1:** Die Auflösung wirkt sofort und kennt die Frist
  des Abs 3 nicht. Das Modell prüft nur die Voraussetzungen des Abs 5 und 6, nicht den Vertragsinhalt danach.
* **§ 5a Abs 2 Satz 1, andere Studierende:** Der Text lässt die 24-Monats-Form nur für Studienanfänger zu, sonst gilt Abs 1 (12
  Monate). Das Modell liest daraus: Kein 24-Monats-Vertrag mit anderen Studierenden. Das ist ein Umkehrschluss aus „abweichend
  von Abs. 1“ und als Lesart zu führen (`zweijahresvertragZulaessig`).

Rechtsprechung (Stand der Suche, 24. 12. 2026, über das RIS): zu § 12 Abs 5 und 6, zu § 5b und zu § 5a Abs 2 StudHG wurde
keine Entscheidung gefunden (Justiz: „Studentenheimgesetz“, „StudHG“, „Studentenheim Auflösung Heimvertretung“, „Gastvertrag
Studentenheim“, „Studentenheim 24 Monate“; VwGH „Studentenheimgesetz“: 12 Treffer, davon einer gelesen (Familienbeihilfe), die übrigen nicht abgerufen). Die
Entscheidung 4 Ob 191/21y (RS0133964) betrifft § 1117 ABGB und § 12 Abs 3, nicht Abs 5 und 6 (siehe `StudHG/Vertrag.lean`). Ältere
Fassung: vor BGBl. I Nr. 15/2019 hieß der Gastvertrag § 5a (6 Ob 75/12s); die Funktionen mit „Am“ geben davor `offen`.
Materialien (ErläutRV zu BGBl. I Nr. 15/2019) nicht gelesen: nur die Fundstelle im RIS (RV 353, AB 445) ist bekannt.

Nicht modelliert: die Anhörung selbst und ihr Ergebnis (Abs 5: „nach Anhörung“ ist eine Tatsache, `angehoert`); die Verständigung
nach Abs 6 Satz 2 (eine Pflicht ohne eigene Rechtsfolge im Wortlaut, daher kein Ausschlussgrund); die Frage, wann die Heimvertretung
„nicht zusammentreten kann“ (Tatsache `heimvertretungVerhindert`); die Verweisung des § 12 Abs 2 Satz 2 auf den Sprecher der
Heimvertretungen und die Ombudsstelle (sie gelten als Anhörung, das Modell kennt nur ja oder nein); § 5a Abs 2 Satz 2 (Information
des Studierenden; Ordnungsvorschrift ohne Rechtsfolge im Wortlaut, daher kein Eingabefeld); Studienanfänger (Tatsache
`anfaenger`, Begriff nach § 4 nicht hier geprüft); Entgelt und Kaution.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 5a Abs 2, 5b Abs 1, 12 Abs 5 und 6 StudHG | `aufloesung_ohne_anhoerung_ohne_ausnahme`, `aufloesung_monoton`, `gastvertrag_ausgelastet`, `zweijahresvertrag_ohne_verlangen`, `aufloesungAm_grenze`

namespace AustrianLawLean.StudHG.Ausnahmen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Datum

/-! ## Sofortige Auflösung (§ 12 Abs 5 und 6) -/

/-- Die beiden Auflösungsgründe des § 12 Abs 5: die strafbare Handlung zum Nachteil (Alternative 1) und die unmittelbar drohende
    Gefahr für das Heim oder für Personen (Alternative 2). -/
inductive Aufloesungsgrund where
  | strafbareHandlung
  | unmittelbareGefahr
  deriving DecidableEq, Repr

/-- Die Tatsachen und Wertungen einer Auflösung nach § 12 Abs 5 und 6. Alle Felder sind Pflichtfelder, kein Feld hat eine
    Voreinstellung. -/
structure Aufloesungslage where
  /-- Welcher Grund des Abs 5 geltend gemacht wird. -/
  grund : Aufloesungsgrund
  /-- Liegt der Grund vor? Die Alternative 1 (strafbare Handlung) ist eine Wertung, weil die Tat nachzuweisen ist; die
      Alternative 2 („unmittelbar drohend“) ebenfalls eine Wertung. -/
  grundLiegtVor : Wertung
  /-- Hat der Betreiber die Heimvertretung vor der Auflösung angehört (Abs 5: „nach Anhörung“)? -/
  angehoert : Bool
  /-- Kann die Heimvertretung in dieser Zeit nicht zusammentreten (Abs 6 Satz 1, Tatsache)? -/
  heimvertretungVerhindert : Bool
  /-- Liegt Gefahr in Verzug vor (Abs 6 Satz 1: eine Wertung)? -/
  gefahrInVerzug : Wertung

/-- **Auflösung nach § 12 Abs 5 und 6 (Voraussetzungen):** Die Auflösung ist zulässig, wenn der Grund vorliegt und entweder die
    Heimvertretung angehört wurde (Abs 5) oder sie in dieser Zeit nicht zusammentreten kann und Gefahr in Verzug vorliegt (Abs 6
    Satz 1). Die Verständigung nach Abs 6 Satz 2 fehlt im Modell (Ordnungsvorschrift, siehe Dateikopf).
    `ja`, `nein` oder `offen`; ein feststehender Mangel (keine Anhörung und keine Ausnahme) schlägt eine offene Wertung. -/
def aufloesungZulaessig (l : Aufloesungslage) : Wertung :=
  Wertung.und l.grundLiegtVor
    (Wertung.oder (Wertung.ofBool l.angehoert)
      (Wertung.und (Wertung.ofBool l.heimvertretungVerhindert) l.gefahrInVerzug))

/-- **Satz (§ 12 Abs 5, Anhörung ist Voraussetzung):** Ohne Anhörung und ohne die Ausnahme des Abs 6 (Heimvertretung kann
    nicht zusammentreten) ist die Auflösung nicht zulässig, auch wenn der Grund vorliegt oder offen ist. -/
theorem aufloesung_ohne_anhoerung_ohne_ausnahme (g : Aufloesungsgrund) (w v : Wertung) (verhindert : Bool)
    (hv : verhindert = false) :
    aufloesungZulaessig ⟨g, w, false, verhindert, v⟩ = .nein := by
  cases w <;> cases v <;> simp [aufloesungZulaessig, Wertung.und, Wertung.oder, Wertung.ofBool, hv]

/-- **Satz (§ 12 Abs 6 Satz 1, Ausnahme):** Fehlt die Anhörung, weil die Heimvertretung nicht zusammentreten kann, ist die Auflösung
    bei feststehendem Grund und feststehender Gefahr in Verzug zulässig, ohne Anhörung. -/
theorem aufloesung_ausnahme_ja :
    aufloesungZulaessig ⟨.unmittelbareGefahr, .ja, false, true, .ja⟩ = .ja := by
  decide

/-- **Satz (§ 12 Abs 6 Satz 1, Ausnahme ohne Gefahr in Verzug):** Ohne Gefahr in Verzug hilft die Ausnahme nicht: Die fehlende
    Anhörung macht die Auflösung unzulässig. -/
theorem aufloesung_ohne_gefahr_verzug :
    aufloesungZulaessig ⟨.strafbareHandlung, .ja, false, true, .nein⟩ = .nein := by
  decide

/-- Monotonie: Wird eine offene Wertung (Grund oder Gefahr in Verzug) entschieden, ändert das ein schon entschiedenes Ergebnis nicht. -/
theorem aufloesung_monoton (g : Aufloesungsgrund) (w w' v v' : Wertung) (a m : Bool)
    (hw : Wertung.Verfeinert w w') (hv : Wertung.Verfeinert v v') :
    Wertung.Verfeinert (aufloesungZulaessig ⟨g, w, a, m, v⟩) (aufloesungZulaessig ⟨g, w', a, m, v'⟩) := by
  unfold aufloesungZulaessig
  exact Wertung.und_mono hw (Wertung.oder_mono (Wertung.verfeinert_refl _) (Wertung.und_mono (Wertung.verfeinert_refl _) hv))

/-! ## Gastvertrag (§ 5b Abs 1 Satz 1) -/

/-- **Satz (§ 5b Abs 1 Satz 1):** Ein kurzfristiger Gastvertrag ist nur zulässig, wenn das Studentenheim nicht ausgelastet ist, und
    nur mit Personen, die keine Studierenden nach § 4 Abs 1 sind. Die Befugnis „können … abgeschlossen werden“ setzt das
    Wenn-Dann voraus; ohne Auslastung gibt es sie nicht (Lesart: die Bedingung steht vor der Befugnis). Die beiden Tatsachen sind
    Pflichtfelder. -/
def gastvertragZulaessig (ausgelastet studierender : Bool) : Bool :=
  !ausgelastet && !studierender

/-- **Satz (§ 5b Abs 1 Satz 1, Auslastung):** Ist das Studentenheim ausgelastet, ist der Gastvertrag unzulässig, auch für
    Personen, die keine Studierenden sind. -/
theorem gastvertrag_ausgelastet (s : Bool) : gastvertragZulaessig true s = false := by
  simp [gastvertragZulaessig]

/-- **Satz (§ 5b Abs 1 Satz 1, Studierende):** Ein Studierender nach § 4 Abs 1 kann keinen Gastvertrag bekommen, auch wenn das
    Heim nicht ausgelastet ist. -/
theorem gastvertrag_studierender (a : Bool) : gastvertragZulaessig a true = false := by
  simp [gastvertragZulaessig]

/-- Beispiele für beide Ausgänge: nicht ausgelastet, kein Studierender: zulässig; ausgelastet: unzulässig; Studierender: unzulässig. -/
theorem gastvertrag_beispiele :
    gastvertragZulaessig false false = true ∧ gastvertragZulaessig true false = false ∧
    gastvertragZulaessig false true = false := by
  decide

/-! ## 24-Monats-Vertrag für Studienanfänger (§ 5a Abs 2 Satz 1) -/

/-- **Satz (§ 5a Abs 2 Satz 1):** Der 24-Monats-Vertrag ist nur mit Studienanfängern und nur auf ausdrückliches Verlangen zulässig.
    Für einen Studienanfänger gilt: mit Verlangen `ja`, ohne Verlangen `nein` (dann Abs 1, 12 Monate). Für andere Studierende
    sagt der Text nichts Ausdrückliches: `offen` statt `nein`, denn ein „unzulässig“ wäre ein Umkehrschluss aus „abweichend
    von Abs. 1“ (Lesart, siehe Dateikopf). `anfaenger`: Studienanfänger nach § 4 (Tatsache, nicht hier geprüft). -/
def zweijahresvertragZulaessig (anfaenger verlangt : Bool) : Wertung :=
  if anfaenger then Wertung.ofBool verlangt else Wertung.offen

/-- **Satz (§ 5a Abs 2 Satz 1, Verlangen):** Studienanfänger ohne ausdrückliches Verlangen: die 24-Monats-Form ist nicht
    zulässig (Abs 1 gilt). -/
theorem zweijahresvertrag_ohne_verlangen : zweijahresvertragZulaessig true false = .nein := by
  decide

/-- **Satz (§ 5a Abs 2 Satz 1, andere Studierende):** Für einen Studierenden, der kein Studienanfänger ist, entscheidet der Text
    die Frage nicht ausdrücklich: das Ergebnis ist `offen` (siehe Dateikopf, Lesart). -/
theorem zweijahresvertrag_nur_anfaenger (v : Bool) : zweijahresvertragZulaessig false v = .offen := by
  simp [zweijahresvertragZulaessig]

/-- Beispiele: Studienanfänger mit Verlangen: `ja`; ohne Verlangen: `nein`; anderer Studierender: `offen`. -/
theorem zweijahresvertrag_beispiele :
    zweijahresvertragZulaessig true true = .ja ∧ zweijahresvertragZulaessig true false = .nein ∧
    zweijahresvertragZulaessig false true = .offen := by
  decide

/-! ## Stichtag: Geltung der modellierten Fassung -/

/-- Beginn der modellierten Fassung (BGBl. I Nr. 15/2019, ab 1. 9. 2019). -/
def fassungAb : Datum := ⟨2019, 9, 1⟩

/-- Gilt die modellierte Fassung am Stichtag? -/
def inFassung (stichtag : Datum) : Bool := Datum.le fassungAb stichtag

/-- Die Auflösung nach § 12 Abs 5 und 6 am Stichtag: vor dem Beginn der Fassung `offen`, sonst wie `aufloesungZulaessig`. -/
def aufloesungZulaessigAm (stichtag : Datum) (l : Aufloesungslage) : Wertung :=
  if inFassung stichtag then aufloesungZulaessig l else Wertung.offen

/-- Der Gastvertrag nach § 5b Abs 1 Satz 1 am Stichtag: vor dem Beginn der Fassung `offen`, sonst `ja` bzw. `nein`. -/
def gastvertragAm (stichtag : Datum) (ausgelastet studierender : Bool) : Wertung :=
  if inFassung stichtag then Wertung.ofBool (gastvertragZulaessig ausgelastet studierender) else Wertung.offen

/-- Der 24-Monats-Vertrag nach § 5a Abs 2 Satz 1 am Stichtag: vor dem Beginn der Fassung `offen`, sonst wie `zweijahresvertragZulaessig`. -/
def zweijahresvertragAm (stichtag : Datum) (anfaenger verlangt : Bool) : Wertung :=
  if inFassung stichtag then zweijahresvertragZulaessig anfaenger verlangt else Wertung.offen

/-- **Satz (Stichtag, Grenzfall):** Am letzten Tag vor dem Beginn der Fassung (31. 8. 2019) ist die Auflösung offen, auch wenn
    die Voraussetzungen der Fassung erfüllt wären; am ersten Tag (1. 9. 2019) gilt die Regel. -/
theorem aufloesungAm_grenze :
    aufloesungZulaessigAm ⟨2019, 8, 31⟩ ⟨.strafbareHandlung, .ja, false, true, .ja⟩ = .offen ∧
    aufloesungZulaessigAm ⟨2019, 9, 1⟩ ⟨.strafbareHandlung, .ja, false, true, .ja⟩ = .ja := by
  decide

/-- **Satz (Stichtag, Grenzfall):** Vor dem 1. 9. 2019 ist weder Gastvertrag noch 24-Monats-Vertrag nach dieser Fassung
    entschieden (`offen`); am 1. 9. 2019 gelten sie. -/
theorem gastvertrag_zweijahr_grenze :
    gastvertragAm ⟨2019, 8, 31⟩ false false = .offen ∧ gastvertragAm ⟨2019, 9, 1⟩ false false = .ja ∧
    zweijahresvertragAm ⟨2019, 8, 31⟩ true true = .offen ∧ zweijahresvertragAm ⟨2019, 9, 1⟩ true true = .ja := by
  decide

end AustrianLawLean.StudHG.Ausnahmen

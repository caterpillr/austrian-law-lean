import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.StudHG.Heimbetrieb

/-!
# Studentenheim: sofortige Auflösung, Gastvertrag und 24-Monats-Vertrag (§ 12 Abs 5 und 6, § 5b Abs 1 Satz 1, § 5a Abs 2 Satz 1 StudHG)

Fassung: RIS, geltende Fassung am 13. Dezember 2026, CC BY 4.0. Studentenheimgesetz (StudHG, BGBl. Nr. 291/1986, Gesetzesnummer
10009618, zuletzt geändert durch BGBl. I Nr. 15/2019): § 12 (`NOR40212083`, ab 1. 9. 2019), § 5b (`NOR40212094`, ab 1. 9. 2019),
§ 5a (`NOR40212076`, ab 1. 9. 2019); dazu § 8 Abs 2 (`NOR40212079`, ab 1. 9. 2019; Wortlaut aus der Gesamtfassung, gelesen am 24. 12. 2026). Ergänzt `StudHG/Vertrag.lean`, das die Kündigung nach § 12 Abs 1 und 2 modelliert.

## Geltungsbeginn

§ 12 (Abs 5 und 6), § 5a und § 5b in der Fassung BGBl. I Nr. 15/2019 gelten nach § 21 Abs 4 StudHG ab 1. 9. 2019. Die Funktionen
mit dem Zusatz „Am“ (Stichtag) geben vor dem 1. 9. 2019 `offen` zurück, nie die heutige Regel. § 21 Abs 4 nennt außerdem: § 16 und
§ 19 treten mit Ablauf des 31. August 2019 außer Kraft (nicht Gegenstand dieses Moduls). Eine Übergangsregel für bestehende Verträge
nennt § 21 Abs 4 im gelesenen Wortlaut nicht; der Stichtag ist deshalb ein Parameter der Funktion. Welcher Tag gemeint ist (Tag der
Handlung oder Vertragsabschluss), ist eine Lesart und liegt beim Aufrufer. Ältere Fassungen (vor 2019) sind nicht geprüft.

Zitate:
* **§ 12 Abs 5 StudHG:** „Macht sich der Heimbewohner einer strafbaren Handlung zum Nachteil von Heimbewohnern, des
  Studentenheimbetreibers oder von dessen Leuten schuldig oder verursacht er eine unmittelbar drohende Gefahr für das Heim, andere im
  Heim wohnende Personen oder die Leute des Studentenheimbetreibers, so kann der Studentenheimbetreiber nach Anhörung der
  Heimvertretung den Benützungsvertrag mit sofortiger Wirkung auflösen.“
* **§ 12 Abs 6 StudHG:** „In Zeiten, in denen die Heimvertretung nicht zusammentreten kann, darf der Studentenheimbetreiber bei Gefahr
  in Verzug die Kündigung oder eine Vertragsauflösung nach Abs. 5 ohne Anhörung der Heimvertretung aussprechen. Er hat jedoch den
  Vorsitzenden der Heimvertretung hievon schriftlich zu verständigen.“
* **§ 5b Abs 1 Satz 1 StudHG:** „Wenn ein Studentenheim nicht ausgelastet ist, können kurzfristige Gastverträge mit Personen
  abgeschlossen werden, die keine Studierenden gemäß § 4 Abs. 1 sind.“
* **§ 5a Abs 2 Satz 1 StudHG:** „Abweichend von Abs. 1 ist der Benützungsvertrag mit Studienanfängern auf 24 Monate abzuschließen,
  wenn dies vom Studierenden ausdrücklich verlangt wird.“
* **§ 8 Abs 2 Satz 1 und 2 StudHG:** „Ist in einem Studentenheim spätestens zwei Monate nach Beginn des Studentenheimjahres keine
  Heimvertretung eingerichtet, kann der Studentenheimbetreiber sämtliche Maßnahmen, bei denen die Mitwirkung der Heimvertretung
  vorgesehen ist, ohne diese vornehmen. Bei Gefahr in Verzug sowie im Fall des § 7 Abs. 2 ist der Studentenheimbetreiber auch vor
  Ablauf des ersten Monats berechtigt, die erforderlichen Maßnahmen zu setzen.“

Lesarten (nicht vom Gesetz selbst entschieden):
* **Die Auflösung nach Abs 5 ist eine Befugnis neben der Kündigung nach Abs 1.** Sie wirkt sofort und kennt die Frist des Abs 3
  nicht. Das Modell prüft nur die Voraussetzungen des Abs 5 und 6, nicht den Vertragsinhalt danach.
* **Die Anhörung ist eine Eingabe mit drei Ausgängen.** `ja`: angehört. `nein`: nicht angehört. `offen`: ob eine Ersatzanhörung nach
  § 12 Abs 2 Satz 2 (Sprecher der Heimvertretungen, Ombudsstelle „auf Verlangen des Heimbewohners“) für Abs 5 gilt, ist nicht
  geklärt. Der Text bezieht Abs 2 Satz 2 ausdrücklich nur auf die Kündigung aus den Gründen der Z 2, 3 und 6.
* **Ohne eingerichtete Heimvertretung (§ 8 Abs 2):** Die Anhörung nach § 12 Abs 5 wird als „Mitwirkung der Heimvertretung“
  gelesen, die dann entfällt. Bei Gefahr in Verzug oder Untersagung nach § 7 Abs 2 gilt die Befugnis nach Satz 2 „auch vor
  Ablauf des ersten Monats“ und damit erst recht danach: Dass sie einen Monat lang ruht, trägt der Text nicht. § 8 Abs 2 Satz 3 wahrt das Anhörungsrecht
  der Ombudsstelle nach § 12 Abs 2, also bei der Kündigung; für die Auflösung nach Abs 5 rechnet das Modell es nicht.
* **§ 5a Abs 2 Satz 1, andere Studierende:** Der Text lässt die 24-Monats-Form nur für Studienanfänger zu; sonst gilt Abs 1 („ist
  auf die Dauer von 12 Monaten abzuschließen“). Das Modell gibt für andere Studierende `nein`. Das ist eine Lesart, weil Abs 1 die
  Regel ist und Abs 2 die einzige Abweichung nennt.
* **§ 5b Abs 1 Satz 1:** „Wenn … nicht ausgelastet … können …“ knüpft die Befugnis an die Auslastung. Dass Studierende keinen
  Gastvertrag bekommen, folgt aus dem Personenkreis „die keine Studierenden … sind“. Der Begriff „kurzfristig“ ist nicht geprüft.

Rechtsprechung (Stand der Suche, 24. 12. 2026, über das RIS): zu § 12 Abs 5 und 6, zu § 5b und zu § 5a Abs 2 StudHG wurde keine
Entscheidung gefunden (Justiz, Suchworte: ‚Studentenheimgesetz‘, ‚StudHG‘, ‚Studentenheim Auflösung Heimvertretung‘,
‚Gastvertrag Studentenheim‘, ‚Studentenheim 24 Monate‘; VwGH ‚Studentenheimgesetz‘: 12 Treffer, davon einer gelesen
(Familienbeihilfe), die übrigen nicht abgerufen). Die Entscheidung 4 Ob 191/21y (RS0133964) betrifft § 1117 ABGB und § 12 Abs 3,
nicht Abs 5 und 6 (siehe `StudHG/Vertrag.lean`). Ältere Fassung: vor BGBl. I Nr. 15/2019 hieß der Gastvertrag § 5a (6 Ob 75/12s).
Materialien (ErläutRV zu BGBl. I Nr. 15/2019) nicht gelesen: nur die Fundstelle im RIS (RV 353, AB 445) ist bekannt.

Nicht modelliert: die Anhörung selbst und ihr Ergebnis (Eingabe `angehoert`); die Verständigung nach Abs 6 Satz 2 (eine Pflicht ohne
eigene Rechtsfolge im Wortlaut, daher kein Eingabefeld); die Frage, wann die Heimvertretung „nicht zusammentreten kann“ (Tatsache
`heimvertretungVerhindert`); die Wirkung der Auflösung auf die Kündigungsfrist; die Kündigung nach § 12 Abs 1 ohne Anhörung nach
Abs 6 (in `Vertrag.lean`, `betreiberkuendigung`); § 5a Abs 2 Satz 2 (Information des
Studierenden; Ordnungsvorschrift ohne Rechtsfolge); der Begriff „kurzfristig“ und die Höchstdauer aus § 5b Abs 1 Satz 2 (siehe
`Vertrag.lean`); Studienanfänger nach § 4 (Tatsache `anfaenger`, nicht hier geprüft); kirchliche Heime (§ 20 mit Maßgabe); Entgelt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 5a Abs 2, 5b Abs 1, 12 Abs 5 und 6 StudHG | `aufloesung_ohne_anhoerung_ohne_ausnahme`, `mitwirkung_grenze`, `sofortaufloesung_monoton`, `aufloesungAm_grenze`

namespace AustrianLawLean.StudHG.Ausnahmen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Datum

/-! ## Sofortige Auflösung (§ 12 Abs 5 und 6) -/

/-- Die Tatsachen und Wertungen einer Auflösung nach § 12 Abs 5 und 6. Alle Felder sind Pflichtfelder, kein Feld hat eine
    Voreinstellung. Die beiden Gründe des Abs 5 (strafbare Handlung zum Nachteil; unmittelbar drohende Gefahr) sind zu einer
    Wertung zusammengefasst: `grundLiegtVor` ist ‚der geltend gemachte Grund liegt vor‘. -/
structure Aufloesungslage where
  /-- Liegt einer der beiden Gründe des Abs 5 vor (Wertung, weil Tat und Gefahr zu prüfen sind)? -/
  grundLiegtVor : Wertung
  /-- Ist die Heimvertretung angehört worden (`ja`), nicht (`nein`), oder ist unklar, ob eine Ersatzanhörung nach Abs 2 Satz 2
      genügt (`offen`)? -/
  angehoert : Wertung
  /-- Kann die Heimvertretung in dieser Zeit nicht zusammentreten (Abs 6 Satz 1, Tatsache)? -/
  heimvertretungVerhindert : Bool
  /-- Liegt Gefahr in Verzug vor (Abs 6 Satz 1, Wertung)? -/
  gefahrInVerzug : Wertung
  /-- Ist die Mitwirkung der Heimvertretung nach § 8 Abs 2 entbehrlich (siehe `mitwirkungEntbehrlich`)? -/
  entbehrlich : Wertung

/-- **Auflösung nach § 12 Abs 5 und 6 (Voraussetzungen):** Die Auflösung ist zulässig, wenn der Grund vorliegt und entweder die
    Heimvertretung angehört wurde (Abs 5) oder sie in dieser Zeit nicht zusammentreten kann und Gefahr in Verzug vorliegt (Abs 6
    Satz 1), oder wenn ihre Mitwirkung nach § 8 Abs 2 entbehrlich ist. Die Verständigung nach Abs 6 Satz 2 fehlt im Modell (Ordnungsvorschrift, siehe Dateikopf).
    `ja`, `nein` oder `offen`; ein feststehender Mangel (keine Anhörung und keine Ausnahme) schlägt eine offene Wertung. -/
def aufloesungZulaessig (l : Aufloesungslage) : Wertung :=
  Wertung.und l.grundLiegtVor
    (Wertung.oder l.angehoert
      (Wertung.oder (Wertung.und (Wertung.ofBool l.heimvertretungVerhindert) l.gefahrInVerzug) l.entbehrlich))

/-- **§ 8 Abs 2 Satz 1 und 2:** Darf der Betreiber ohne Mitwirkung der Heimvertretung handeln? Mit eingerichteter
    Heimvertretung `nein`. Ohne sie ab zwei Monaten nach Beginn des Studentenheimjahres `ja`; davor nur bei Gefahr in Verzug
    oder Untersagung nach § 7 Abs 2 („auch vor Ablauf des ersten Monats“, also ab Beginn und erst recht danach). -/
def mitwirkungEntbehrlich (jahresbeginn heute : Datum) (eingerichtet gefahr untersagt : Bool) : Wertung :=
  if eingerichtet then .nein
  else if Heimbetrieb.ohneHeimvertretungHandeln jahresbeginn heute eingerichtet then .ja
  else if gefahr || untersagt then .ja
  else .nein

/-- Ohne Heimvertretung ändert sich bei Gefahr oder Untersagung am Tag nichts: die Befugnis besteht an jedem Tag. -/
theorem mitwirkung_bei_anlass (jahresbeginn heute : Datum) (gefahr untersagt : Bool) (h : (gefahr || untersagt) = true) :
    mitwirkungEntbehrlich jahresbeginn heute false gefahr untersagt = .ja := by
  unfold mitwirkungEntbehrlich
  simp [h]

/-- **Beide Seiten** bei Studentenheimjahr ab 1. 9. 2026: ohne besonderen Grund am 31. 10. `nein`, am 1. 11. `ja`; bei
    Untersagung am 30. 9. und am 1. 10. `ja`; mit eingerichteter Heimvertretung `nein`. -/
theorem mitwirkung_grenze :
    mitwirkungEntbehrlich ⟨2026, 9, 1⟩ ⟨2026, 10, 31⟩ false false false = .nein ∧
    mitwirkungEntbehrlich ⟨2026, 9, 1⟩ ⟨2026, 11, 1⟩ false false false = .ja ∧
    mitwirkungEntbehrlich ⟨2026, 9, 1⟩ ⟨2026, 9, 30⟩ false false true = .ja ∧
    mitwirkungEntbehrlich ⟨2026, 9, 1⟩ ⟨2026, 10, 1⟩ false true false = .ja ∧
    mitwirkungEntbehrlich ⟨2026, 9, 1⟩ ⟨2026, 11, 1⟩ true true true = .nein := by
  decide

/-- **Satz (§ 12 Abs 5, Anhörung ist Voraussetzung):** Ist die Heimvertretung nicht angehört, greift die Ausnahme des Abs 6
    nicht und ist ihre Mitwirkung nicht nach § 8 Abs 2 entbehrlich, ist die Auflösung nicht zulässig, auch wenn der Grund vorliegt oder offen ist. -/
theorem aufloesung_ohne_anhoerung_ohne_ausnahme (w v : Wertung) (verhindert : Bool) (hv : verhindert = false) :
    aufloesungZulaessig ⟨w, .nein, verhindert, v, .nein⟩ = .nein := by
  cases w <;> cases v <;> simp [aufloesungZulaessig, Wertung.und, Wertung.oder, Wertung.ofBool, hv]

/-- **Beispiel (§ 12 Abs 6 Satz 1, Ausnahme):** Der Grund steht fest, die Heimvertretung ist nicht angehört, kann aber nicht
    zusammentreten, und Gefahr in Verzug steht fest: Ergebnis `ja`. -/
theorem aufloesung_ausnahme_ja :
    aufloesungZulaessig ⟨.ja, .nein, true, .ja, .nein⟩ = .ja := by
  decide

/-- **Beispiel (§ 12 Abs 6 Satz 1, Ausnahme ohne Gefahr in Verzug):** Dieselben Tatsachen, aber ohne Gefahr in Verzug: `nein`. -/
theorem aufloesung_ohne_gefahr_verzug :
    aufloesungZulaessig ⟨.ja, .nein, true, .nein, .nein⟩ = .nein := by
  decide

/-- **Beispiel (offene Anhörung):** Ob die Ersatzanhörung genügt, ist offen: Auch bei festem Grund bleibt die Auflösung offen. -/
theorem aufloesung_offen_beispiel :
    aufloesungZulaessig ⟨.ja, .offen, false, .ja, .nein⟩ = .offen := by
  decide

/-- **Beispiel (§ 8 Abs 2):** Ohne Anhörung und ohne Ausnahme nach Abs 6 ist die Auflösung zulässig, wenn die Mitwirkung
    entbehrlich ist. -/
theorem aufloesung_ohne_heimvertretung : aufloesungZulaessig ⟨.ja, .nein, false, .nein, .ja⟩ = .ja := by
  decide

/-- Monotonie: Wird eine offene Wertung (Grund, Anhörung oder Gefahr in Verzug) entschieden, ändert das ein schon entschiedenes
    Ergebnis nicht. -/
theorem sofortaufloesung_monoton (w w' a a' v v' u u' : Wertung) (m : Bool)
    (hw : Wertung.Verfeinert w w') (ha : Wertung.Verfeinert a a') (hv : Wertung.Verfeinert v v')
    (hu : Wertung.Verfeinert u u') :
    Wertung.Verfeinert (aufloesungZulaessig ⟨w, a, m, v, u⟩) (aufloesungZulaessig ⟨w', a', m, v', u'⟩) := by
  unfold aufloesungZulaessig
  exact Wertung.und_mono hw (Wertung.oder_mono ha (Wertung.oder_mono (Wertung.und_mono (Wertung.verfeinert_refl _) hv) hu))

/-! ## Gastvertrag (§ 5b Abs 1 Satz 1) -/

/-- **§ 5b Abs 1 Satz 1 (Lesart):** Ein kurzfristiger Gastvertrag ist nur zulässig, wenn das Studentenheim nicht ausgelastet
    ist („Wenn … nicht ausgelastet ist, können … abgeschlossen werden“), und nur mit Personen, die keine Studierenden nach § 4
    Abs 1 sind. Die Befugnis ist an beide Bedingungen gebunden (Lesart). Die beiden Tatsachen sind Pflichtfelder. -/
def gastvertragZulaessig (ausgelastet studierender : Bool) : Bool :=
  !ausgelastet && !studierender

/-- **Satz (§ 5b Abs 1 Satz 1, Auslastung; ausgewiesen, entfaltet die Definition):** Ist das Studentenheim ausgelastet, ist der Gastvertrag unzulässig, auch für
    Personen, die keine Studierenden sind. -/
theorem gastvertrag_ausgelastet (s : Bool) : gastvertragZulaessig true s = false := by
  simp [gastvertragZulaessig]

/-- **Satz (§ 5b Abs 1 Satz 1, Studierende; ausgewiesen, entfaltet die Definition):** Ein Studierender nach § 4 Abs 1 kann keinen Gastvertrag bekommen, auch wenn das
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
    gilt Abs 1 (Lesart: Abs 2 ist die einzige Abweichung, sie nennt nur Studienanfänger), daher `nein`.
    `anfaenger`: Studienanfänger nach § 4 (Tatsache, nicht hier geprüft). -/
def zweijahresvertragZulaessig (anfaenger verlangt : Bool) : Wertung :=
  if anfaenger then Wertung.ofBool verlangt else Wertung.nein

/-- **Satz (§ 5a Abs 2 Satz 1, Verlangen; ausgewiesen, entfaltet die Definition):** Studienanfänger ohne ausdrückliches Verlangen: die 24-Monats-Form ist nicht
    zulässig (Abs 1 gilt). -/
theorem zweijahresvertrag_ohne_verlangen : zweijahresvertragZulaessig true false = .nein := by
  decide

/-- **Satz (§ 5a Abs 2 Satz 1, andere Studierende, Lesart; ausgewiesen):** Für einen Studierenden, der kein Studienanfänger ist, ist die
    24-Monats-Form nicht zulässig (Abs 1 gilt; Lesart, siehe Dateikopf). -/
theorem zweijahresvertrag_nur_anfaenger (v : Bool) : zweijahresvertragZulaessig false v = .nein := by
  simp [zweijahresvertragZulaessig]

/-- Beispiele: Studienanfänger mit Verlangen: `ja`; ohne Verlangen: `nein`; anderer Studierender: `nein`. -/
theorem zweijahresvertrag_beispiele :
    zweijahresvertragZulaessig true true = .ja ∧ zweijahresvertragZulaessig true false = .nein ∧
    zweijahresvertragZulaessig false true = .nein := by
  decide

/-! ## Stichtag: Geltung der modellierten Fassung -/

/-- Beginn der modellierten Fassung (§ 21 Abs 4 StudHG, BGBl. I Nr. 15/2019, ab 1. 9. 2019). -/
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
    aufloesungZulaessigAm ⟨2019, 8, 31⟩ ⟨.ja, .ja, false, .ja, .nein⟩ = .offen ∧
    aufloesungZulaessigAm ⟨2019, 9, 1⟩ ⟨.ja, .ja, false, .ja, .nein⟩ = .ja := by
  decide

/-- **Beispiel (Stichtag, nach der Fassung):** Am 1. 9. 2019 ist ein Gastvertrag an Studierende ausgeschlossen (`nein`), für
    einen Nicht-Studierenden bei freien Plätzen `ja`; am 31. 8. 2019 ist der jeweils gezeigte Fall `offen`. -/
theorem gastvertrag_zweijahr_grenze :
    gastvertragAm ⟨2019, 8, 31⟩ false false = .offen ∧ gastvertragAm ⟨2019, 9, 1⟩ false false = .ja ∧
    gastvertragAm ⟨2019, 9, 1⟩ false true = .nein ∧
    zweijahresvertragAm ⟨2019, 8, 31⟩ true true = .offen ∧ zweijahresvertragAm ⟨2019, 9, 1⟩ true true = .ja ∧
    zweijahresvertragAm ⟨2019, 9, 1⟩ true false = .nein := by
  decide

end AustrianLawLean.StudHG.Ausnahmen

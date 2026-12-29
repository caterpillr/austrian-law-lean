import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Berechtigung zur Ausübung als medizinischer Masseur (§ 8 Abs 1 und 5 Medizinischer Masseur- und Heilmasseurgesetz)

Fassung: RIS, geltende Fassung am 29. Dezember 2026. Medizinischer Masseur- und Heilmasseurgesetz (MMHmG),
Gesetzesnummer `20002351`. Dokumentnummern: § 8 `NOR40204907` (in Kraft seit 1. 7. 2018), § 19 `NOR40078492`; Übergangsrecht
§ 80 `NOR40037490`, § 85 `NOR40168338`; § 39 Medizinische
Assistenzberufe-Gesetz (MABG, Gesetzesnummer `20007997`) `NOR40142512`; § 15 (Entziehung) `NOR40204908`.

Zitate (am 29. Dezember 2026 gegen den RIS-Text gelesen):
* **§ 8 Abs 1 (Eingang):** „Zur Ausübung des Berufs des medizinischen Masseurs sind Personen berechtigt, die“
  mit den Z 1 bis 4: „handlungsfähig in allen Belangen im Hinblick auf die Berufsausübung sind“,
  „die für die Erfüllung der Berufspflichten erforderliche gesundheitliche Eignung und Vertrauenswürdigkeit besitzen“,
  „über die für die Berufsausübung erforderlichen Sprachkenntnisse verfügen“ und „einen Qualifikationsnachweis (§§ 9, 10 und 11) erbringen“.
* **§ 15 Abs 1:** „hat die Berechtigung zur Berufsausübung zu entziehen, wenn eine oder mehrere Voraussetzungen gemäß § 8
  Abs. 1 bereits anfänglich nicht gegeben waren oder weggefallen sind“.
* **§ 8 Abs 5 Z 1:** „wer wegen einer oder mehrerer mit Vorsatz begangener strafbarer Handlungen zu einer Freiheitsstrafe
  verurteilt wurde, solange die Verurteilung nicht getilgt ist“.
* **§ 8 Abs 5 Z 2:** „wenn nach der Eigenart der strafbaren Handlung und nach der Persönlichkeit des Verurteilten die
  Begehung der gleichen oder ähnlichen strafbaren Handlung bei Ausübung des Berufs des medizinischen Masseurs zu befürchten ist.“
* **§ 39 Abs 1 MABG:** „sofern und soweit sie über die erforderlichen Kenntnisse und Fertigkeiten verfügen“.
* **§ 8 Abs 3 und 4:** ‚aufgehoben durch BGBl. I Nr. 90/2006‘ (Anmerkung des RIS; der Text fehlt in der geltenden Fassung).

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Keine Rechtsauskunft. Siehe README.

## Geltungsbeginn

§ 8 gilt in der Fassung seit 1. 7. 2018 (`NOR40204907`). Die Fassung vom 24. 6. 2006 bis 30. 6. 2018 (`NOR40078489`, am
2017-06-01 gelesen) sprach von „eigenberechtigt“ und verlangte „gesundheitliche Eignung und Vertrauenswürdigkeit“ in einer Z 2;
Abs 3 und 4 waren schon seit 2006 aufgehoben. Das Modell wertet deshalb nur die Fassung seit 1. 7. 2018 aus; `berechtigtW`
gibt für einen früheren Stichtag `offen` zurück.

## Rechtsprechung

Abgefragt am 29. Dezember 2026: `ris.py judikatur "MMHmG §8"` bei Vwgh (Rechtssätze): 0 Treffer. Suchworte ‚Vertrauenswürdigkeit UND
Masseur‘ in den Entscheidungstexten bei Vwgh (3 Treffer) und Lvwg (1 Treffer): keine Entscheidung zu § 8 Abs 5 MMHmG.

## Lesarten

* **Voraussetzungen, nicht Berechtigung:** Das Modell liefert „ja“ nur, wenn alle genannten Voraussetzungen vorliegen.
* **Z 1 und Z 2 gelten zusammen:** § 8 Abs 5 verbindet sie mit „und“, und Z 2 spricht von „der strafbaren Handlung“ und „des
  Verurteilten“, also von der Verurteilung der Z 1. Eine Verurteilung ohne Befürchtung reicht nach Abs 5 nicht.
* **Andere Gründe:** Ob § 8 Abs 5 abschließend ist, sagt der Wortlaut nicht (er hat kein „jedenfalls“). Das Modell führt
  andere Gründe als eigene Wertung `sonstUnvertrauenswuerdig`, die der Aufrufer ausdrücklich setzt (*Lesart* offen).
* **Weitere Berechtigte (§ 8 Abs 2, § 80 Abs 1, § 85 Abs 1):** Sie sind nach dem Wortlaut berechtigt, ohne dass Abs 1 wiederholt
  wird. `berechtigtW` sagt für sie nur dann „ja“, wenn die persönlichen Voraussetzungen des § 8 Abs 1 Z 1 bis 3 vorliegen; fehlt
  eine, ist offen, weil § 15 Abs 1 dann die Entziehung verlangt, ein Bescheid aber noch fehlen kann (*Lesart*). Eine
  ausgesprochene und nicht aufgehobene Entziehung (§ 15) gibt „nein“ auf jedem Weg. Ein Ruhen kennt das Gesetz nicht. Die
  Einschränkung bei Erblindung (§ 16) begrenzt nur den Umfang und ist nicht modelliert.
* **Berechtigt ist nicht überall tätig:** Nach § 14 darf der Beruf nur im Rahmen eines Dienstverhältnisses zu den dort genannten
  Stellen ausgeübt werden. `berechtigtW` sagt darüber nichts.
* **Weitere Übergangsfälle:** Auch §§ 82 und 82a eröffnen den Beruf aus früheren Berechtigungen (Blinde, laufende Ausbildungen);
  sie sind im Weg `uebergang` nicht geprüft.
* **Fachdienst (§ 39 MABG):** Wer beim Inkrafttreten des MABG im medizinisch-technischen Fachdienst berechtigt war (oder die
  Ausbildung bis 31. 12. 2012 begonnen und später abgeschlossen hat), ist nur berechtigt, „sofern und soweit“ die Kenntnisse
  vorliegen. Das ist die Eingabe des Weges `fachdienstNach39`. Wer schon 2003 berechtigt war, fällt unter § 85 (Weg
  `uebergang`), der keinen solchen Vorbehalt macht.

## Befunde

* **Verurteilung allein schließt nicht aus (`verurteilung_allein_genuegt_nicht`):** Ohne Befürchtung einer Wiederholung und ohne
  andere Gründe macht eine nicht getilgte Verurteilung nach § 8 Abs 5 nicht vertrauensunwürdig.
* **Befürchtung ohne Verurteilung zählt hier nicht (`befuerchtung_ohne_verurteilung_unerheblich`).**
* **Ein fehlendes Tatsachenmerkmal (Handlungsfähigkeit, Eignung, Sprache, Nachweis) entscheidet allein (`fehlend_schlaegt_offen_mmhm`).**

## Nicht modelliert

* @nicht-modelliert 20002351/p80/abs2: Spezialqualifikation Hydro- und Balneotherapie (eigene Berechtigung).
* @nicht-modelliert 20002351/p85/abs2: Spezialqualifikation Hydro- und Balneotherapie.
* @nicht-modelliert 20002351/p85/abs3: Spezialqualifikation Elektrotherapie.
* @nicht-modelliert 20002351/p85/abs4: Zusatzbezeichnung Basismobilisation.
* @nicht-modelliert 20007997/p39/abs2: Spezialqualifikation Hydro- und Balneotherapie.
* @nicht-modelliert 20007997/p39/abs3: Spezialqualifikation Elektrotherapie.
* @nicht-modelliert 20002351/p9: Qualifikationsnachweis nach Inland, EWR und Nostrifikation (§§ 9 bis 13): Eingabe.
* @nicht-modelliert 20002351/p15: Verfahren, Behörde und Wiedererteilung der Entziehung; ob eine Entziehung vorliegt, ist Eingabe.
* @nicht-modelliert 20002351/p16: Einschränkung der Berufsberechtigung bei Erblindung.
* Berufsbild, Berufspflichten und Fortbildung (§§ 2 bis 7), Heilmasseur (§§ 29 ff.), Spezialqualifikationen, Strafen (§ 78).
* **Verweis im Gesetz:** § 19 Abs 1 Z 2 verweist auf „§ 8 Abs. 3“, der 2006 aufgehoben wurde, ebenso § 51 Abs 1 Z 2; beide sind nicht modelliert.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 8 Abs 1, 2 und 5, §§ 80 und 85 Medizinischer Masseur- und Heilmasseurgesetz | `verurteilung_allein_genuegt_nicht`, `befuerchtung_ohne_verurteilung_unerheblich`, `fehlend_schlaegt_offen_mmhm`

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen

namespace AustrianLawLean.MMHmG.Berechtigung

/-- Die Tatsachen und Wertungen des § 8 Abs 1 und 5. Alle Felder sind Pflichtfelder, ohne Voreinstellung. -/
structure Person where
  /-- § 8 Abs 1 Z 1: handlungsfähig in allen Belangen im Hinblick auf die Berufsausübung. -/
  handlungsfaehig : Bool
  /-- § 8 Abs 1 Z 2: gesundheitliche Eignung (Eingabe). -/
  gesundheitlichGeeignet : Bool
  /-- § 8 Abs 1 Z 3: die für die Berufsausübung erforderlichen Sprachkenntnisse. -/
  sprachkenntnisse : Bool
  /-- § 8 Abs 1 Z 4: ein Qualifikationsnachweis nach §§ 9 bis 11. -/
  qualifikationsnachweis : Bool
  /-- § 8 Abs 5 Z 1: wegen Vorsatztat zu Freiheitsstrafe verurteilt, Verurteilung nicht getilgt. -/
  verurteiltNichtGetilgt : Bool
  /-- § 8 Abs 5 Z 2: Wiederholung bei Ausübung des Berufs zu befürchten (Prognose). -/
  wiederholungBefuerchtet : Wertung
  /-- Andere Gründe fehlender Vertrauenswürdigkeit (Lesart, siehe Kopf). -/
  sonstUnvertrauenswuerdig : Wertung
  /-- § 15: Die Berufsberechtigung ist entzogen und nicht wieder erteilt. -/
  entzogen : Bool

/-- @key 20002351/p8/abs5

§ 8 Abs 5 Z 1 **und** Z 2, daneben die Lesart über andere Gründe. -/
def nichtVertrauenswuerdigW (p : Person) : Wertung :=
  oder (und (ofBool p.verurteiltNichtGetilgt) p.wiederholungBefuerchtet) p.sonstUnvertrauenswuerdig

/-- § 8 Abs 1 Z 2: das Gegenteil. -/
def vertrauenswuerdigW (p : Person) : Wertung := nicht (nichtVertrauenswuerdigW p)

/-- @key 20002351/p8/abs1

§ 8 Abs 1 Z 1 bis 4 mit Abs 5. -/
def voraussetzungenW (p : Person) : Wertung :=
  und (ofBool p.handlungsfaehig)
    (und (ofBool p.gesundheitlichGeeignet)
      (und (ofBool p.sprachkenntnisse)
        (und (ofBool p.qualifikationsnachweis) (vertrauenswuerdigW p))))

/-- § 8 Abs 1 Z 1 bis 3 (ohne Qualifikationsnachweis), für die Wege, die Abs 1 nicht wiederholen. -/
def persoenlicheVoraussetzungenW (p : Person) : Wertung :=
  und (ofBool p.handlungsfaehig)
    (und (ofBool p.gesundheitlichGeeignet) (und (ofBool p.sprachkenntnisse) (vertrauenswuerdigW p)))

/-- Auf welchem Weg jemand den Beruf ausüben will. -/
inductive Weg where
  /-- § 8 Abs 1. -/
  | qualifikation
  /-- § 8 Abs 2: Angehörige des physiotherapeutischen Dienstes und Heilmasseure. -/
  | physiotherapieOderHeilmasseur
  /-- § 80 Abs 1 (Heilbademeister und Heilmasseur nach dem MTF-SHD-G) und § 85 Abs 1 (diplomierte medizinisch-technische
  Fachkraft), jeweils mit Berechtigung beim Inkrafttreten des Gesetzes (durch die Wahl des Weges vorausgesetzt, keine Eingabe). -/
  | uebergang
  /-- § 39 Abs 1 und 4 MABG: medizinisch-technischer Fachdienst; die Eingabe sagt, ob die erforderlichen Kenntnisse und
  Fertigkeiten vorliegen. **Vorausgesetzt** durch die Wahl des Weges (keine Eingabe): Berechtigung beim Inkrafttreten des MABG,
  oder Ausbildung bis 31. 12. 2012 begonnen **und erfolgreich absolviert** (§ 39 Abs 4 MABG). -/
  | fachdienstNach39 (kenntnisse : Wertung)
  deriving DecidableEq, Repr

/-- Inkrafttreten der gelesenen Fassung des § 8 (`NOR40204907`). -/
def fassungAb : Datum := ⟨2018, 7, 1⟩

/-- @key 20002351/p8/abs2
@key 20002351/p80/abs1
@key 20002351/p85/abs1
@key 20007997/p39/abs1
@key 20007997/p39/abs4

Berechtigung zu einem Stichtag. Vor dem 1. 7. 2018 `offen` (ältere Fassung); nach einer Entziehung `nein`. Auf den Wegen, die
§ 8 Abs 1 nicht wiederholen, ist ein `ja` nur bei erfüllten persönlichen Voraussetzungen möglich, sonst `offen`. -/
def berechtigtW (stichtag : Datum) (w : Weg) (p : Person) : Wertung :=
  if Datum.le fassungAb stichtag then
    if p.entzogen then nein
    else match w with
      | .qualifikation => voraussetzungenW p
      | .physiotherapieOderHeilmasseur => if persoenlicheVoraussetzungenW p = ja then ja else offen
      | .uebergang => if persoenlicheVoraussetzungenW p = ja then ja else offen
      | .fachdienstNach39 k => k
  else offen

/-- Vor dem Inkrafttreten der gelesenen Fassung gibt das Modell kein „ja“ und kein „nein“ aus. -/
theorem vor_fassung_offen_mmhm (d : Datum) (w : Weg) (p : Person) (h : Datum.lt d fassungAb = true) :
    berechtigtW d w p = offen := by
  simp [berechtigtW, Datum.le_eq_false_of_lt fassungAb d h]

/-- Muster: alle Tatsachen erfüllt, keine Verurteilung, keine anderen Gründe. -/
def musterErfuellt : Person :=
  { handlungsfaehig := true, gesundheitlichGeeignet := true, sprachkenntnisse := true,
    qualifikationsnachweis := true, verurteiltNichtGetilgt := false, wiederholungBefuerchtet := nein,
    sonstUnvertrauenswuerdig := nein, entzogen := false }

/-- Verurteilt und Wiederholung zu befürchten. -/
def musterVerurteiltMitGefahr : Person :=
  { musterErfuellt with verurteiltNichtGetilgt := true, wiederholungBefuerchtet := ja }

example : voraussetzungenW musterErfuellt = ja := by decide
example : voraussetzungenW musterVerurteiltMitGefahr = nein := by decide
example : voraussetzungenW { musterVerurteiltMitGefahr with wiederholungBefuerchtet := offen } = offen := by decide
example : berechtigtW ⟨2018, 6, 30⟩ .qualifikation musterErfuellt = offen ∧
    berechtigtW ⟨2018, 7, 1⟩ .qualifikation musterErfuellt = ja := by decide
example : berechtigtW ⟨2026, 12, 29⟩ .physiotherapieOderHeilmasseur { musterErfuellt with qualifikationsnachweis := false } = ja ∧
    berechtigtW ⟨2026, 12, 29⟩ .uebergang { musterErfuellt with qualifikationsnachweis := false } = ja ∧
    berechtigtW ⟨2026, 12, 29⟩ .qualifikation { musterErfuellt with qualifikationsnachweis := false } = nein := by decide

/-- Eine Entziehung nimmt die Berechtigung auf jedem Weg; ohne Entziehung, aber ohne Handlungsfähigkeit ist sie auf dem Weg
    des § 8 Abs 2 offen. -/
example : berechtigtW ⟨2026, 12, 29⟩ .uebergang { musterErfuellt with entzogen := true } = nein ∧
    berechtigtW ⟨2026, 12, 29⟩ .physiotherapieOderHeilmasseur { musterErfuellt with entzogen := true } = nein ∧
    berechtigtW ⟨2026, 12, 29⟩ .physiotherapieOderHeilmasseur { musterErfuellt with handlungsfaehig := false } = offen := by decide

example : berechtigtW ⟨2026, 12, 29⟩ (.fachdienstNach39 ja) musterErfuellt = ja ∧
    berechtigtW ⟨2026, 12, 29⟩ (.fachdienstNach39 nein) musterErfuellt = nein ∧
    berechtigtW ⟨2026, 12, 29⟩ (.fachdienstNach39 offen) musterErfuellt = offen := by decide

/-- Ausgewiesen (folgt aus der Definition). Eine Verurteilung ohne Befürchtung und ohne andere Gründe macht nicht vertrauensunwürdig. -/
theorem verurteilung_allein_genuegt_nicht (p : Person) (h1 : p.wiederholungBefuerchtet = nein)
    (h2 : p.sonstUnvertrauenswuerdig = nein) : vertrauenswuerdigW p = ja := by
  cases hv : p.verurteiltNichtGetilgt <;>
    simp [vertrauenswuerdigW, nichtVertrauenswuerdigW, nicht, und, oder, ofBool, hv, h1, h2]

example : vertrauenswuerdigW { musterErfuellt with verurteiltNichtGetilgt := true } = ja :=
  verurteilung_allein_genuegt_nicht _ rfl rfl

/-- Ausgewiesen (folgt aus der Definition). Ohne Verurteilung entscheidet allein die Lesart über andere Gründe, gleich wie die Prognose ausfällt. -/
theorem befuerchtung_ohne_verurteilung_unerheblich (p : Person) (h : p.verurteiltNichtGetilgt = false) :
    vertrauenswuerdigW p = nicht p.sonstUnvertrauenswuerdig := by
  cases hw : p.wiederholungBefuerchtet <;> cases hs : p.sonstUnvertrauenswuerdig <;>
    simp [vertrauenswuerdigW, nichtVertrauenswuerdigW, nicht, und, oder, ofBool, h, hw, hs]

example : vertrauenswuerdigW { musterErfuellt with wiederholungBefuerchtet := ja } = ja :=
  befuerchtung_ohne_verurteilung_unerheblich _ rfl

/-- Ausgewiesen (folgt aus der Definition). Fehlt eines der vier Tatsachenmerkmale, ist das Ergebnis „nein“, auch bei offenen Wertungen. -/
theorem fehlend_schlaegt_offen_mmhm (p : Person) (h : p.handlungsfaehig = false ∨ p.gesundheitlichGeeignet = false ∨
    p.sprachkenntnisse = false ∨ p.qualifikationsnachweis = false) : voraussetzungenW p = nein := by
  cases hf : p.handlungsfaehig <;> cases hg : p.gesundheitlichGeeignet <;>
    cases hs : p.sprachkenntnisse <;> cases hq : p.qualifikationsnachweis <;>
    cases hv : vertrauenswuerdigW p <;>
    simp [voraussetzungenW, und, ofBool, hf, hg, hs, hq, hv] <;> simp [hf, hg, hs, hq] at h

example : voraussetzungenW { musterVerurteiltMitGefahr with sprachkenntnisse := false, wiederholungBefuerchtet := offen } = nein :=
  fehlend_schlaegt_offen_mmhm _ (Or.inr (Or.inr (Or.inl rfl)))

/-- Fehlt eine persönliche Voraussetzung, gibt es auf den Wegen ohne eigene Qualifikationsprüfung kein `ja`, sondern `offen`. -/
theorem persoenliche_voraussetzungen_noetig :
    berechtigtW fassungAb .uebergang musterErfuellt = ja ∧
    berechtigtW fassungAb .uebergang { musterErfuellt with handlungsfaehig := false } = offen ∧
    berechtigtW fassungAb .uebergang { musterErfuellt with gesundheitlichGeeignet := false } = offen ∧
    berechtigtW fassungAb .uebergang { musterErfuellt with sprachkenntnisse := false } = offen ∧
    berechtigtW fassungAb .physiotherapieOderHeilmasseur { musterErfuellt with sprachkenntnisse := false } = offen := by decide

end AustrianLawLean.MMHmG.Berechtigung

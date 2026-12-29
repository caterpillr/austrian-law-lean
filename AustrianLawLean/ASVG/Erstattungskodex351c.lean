import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Erstattungskodex: rote, gelbe und grüne Box, Preise, Streichung, Gericht (§§ 351c bis 351j ASVG)

Fassung: RIS, geltende Fassung am 29. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`): § 351c (`NOR40275028`), § 351d
(`NOR40211126`), § 351e (`NOR40211127`), § 351f (`NOR40211128`), § 351g (`NOR40211129`), § 351h (`NOR40211130`), § 351i
(`NOR40211131`), § 351j (`NOR40218981`). Vorfassungen von § 351c wurden nur auf ihren Aufbau angesehen (Stichtage 1. Juli 2018 und 1. Juli 2024); das Modell rechnet die geltende Fassung.

Zitate:
* **§ 351c Abs 1 Satz 2 ASVG** (Auszug): „Mit Einlangen des Antrages, mit dem zumindest die Zulassungsnummer und ein Preis
  bekannt gegeben wird und dem eine Bestätigung der Lieferfähigkeit und eine Bestätigung über die Dauer der Patentlaufzeit
  angeschlossen ist, wird die Arzneispezialität zeitlich befristet in den roten Bereich aufgenommen.“
* **§ 351c Abs 8 ASVG** (Auszug): „Eine Arzneispezialität kann in den gelben Bereich aufgenommen werden, wenn die
  Heilmittel-Evaluierungs-Kommission (§ 351g) eine wesentliche therapeutische Innovation festgestellt hat.“
* **§ 351c Abs 9 Z 1 ASVG:** „Eine Arzneispezialität wird dann in den grünen Bereich aufgenommen, wenn die
  Heilmittel-Evaluierungs-Kommission in ihrer Empfehlung eine gleiche oder ähnliche therapeutische Wirkung im Vergleich zu
  bereits im grünen Bereich vorhandenen Arzneispezialitäten festgestellt hat, und ein ausreichend großer Preisunterschied zu
  diesen Produkten vereinbart werden kann.“
* **§ 351c Abs 9a Z 1 Satz 1 ASVG:** „Der Preis der Arzneispezialität, sofern für diese in den vorangegangenen zwölf Monaten
  ein Umsatz über 750 000 € auf der Basis des Fabriksabgabepreises (maschinelle Heilmittelabrechnung) erzielt wurde, darf den
  EU-Durchschnittspreis nicht überschreiten.“
* **§ 351c Abs 10 Z 1 lit a ASVG:** „mit dem vertriebsberechtigten Unternehmen des Originalprodukts eine Preisreduktion von
  30%, so verbleibt die Arzneispezialität weiter im Erstattungskodex.“
* **§ 351h Abs 5 Satz 2 ASVG** (Auszug): „Der Dachverband hat im Falle einer Entscheidung des Bundesverwaltungsgerichts nach
  § 28 Abs. 4 VwGVG innerhalb von 120 Tagen nach Zustellung der Aufhebungsentscheidung neu zu entscheiden, widrigenfalls der
  Antrag als angenommen gilt“

## Rechtsprechung

RIS abgefragt am 29. Dezember 2026: Justiz (‚ASVG §351c‘: 2 Treffer; §§ 351d bis 351j: 0), VfGH (‚ASVG §351c‘: 23 Treffer, 20 als
Kurzangabe gesehen; Preiskommission 2 und Preisband 0 mit Volltext), VwGH (‚ASVG §351c‘: 42 Treffer, mit dem Suchwort ‚gelben
Bereich und Innovation‘ Volltext gelesen).
* **VwGH Ra 2016/08/0090** (`ECLI:AT:VWGH:2016:RA2016080090.L03`): Die wesentliche therapeutische Innovation des Abs 8 ist
  dasselbe wie der wesentliche zusätzliche therapeutische Nutzen. Nach `ECLI:AT:VWGH:2016:RA2016080090.L02` wird dabei mit
  Arzneien des grünen Bereichs verglichen. Eingabe `innovation`.
* **VwGH Ro 2016/08/0012** (`ECLI:AT:VWGH:2016:RO2016080012.J06`): Aufnahme oder Nichtaufnahme ist eine Ermessensentscheidung.
  Die gelbe Box ist darum höchstens `offen`, nie `ja`.
* **OGH RS0133208** (`ECLI:AT:OGH0002:2020:RS0133208`): »Die Bestimmung ist für den gelben Bereich des Erstattungskodex nicht
  analog anzuwenden.« (zur Rückzahlung nach Abs 7 Z 2). `rueckzahlungRot` gilt nur für die rote Box.
* **OGH RS0133207** (`ECLI:AT:OGH0002:2020:RS0133207`): Der im Kodex festgesetzte Preis bindet auch den Versicherungsträger.
* **VfGH G329/2023** (`ECLI:AT:VFGH:2024:G329.2023`): Zurückweisung eines Parteiantrags gegen die Regel der Preiskommission
  (keine Verordnung). **VfGH G83/08** (`ECLI:AT:VFGH:2009:G83.2008`): keine Verfassungswidrigkeit des § 351c Abs 6 und 7 Z 2.

## Befunde

* **Vor dem Preisband liegt die Rezeptgebühr** (`asvg_preisband_nie_unter_rezeptgebuehr`): Bei der Preissenkung ab 2023 muss nur
  bis zur Rezeptgebühr gesenkt werden.
* **Die Schwelle für Medikamente außerhalb des Kodex ist strikt** (`asvg_umsatzschwelle_ueber_750000`): Erst ein Umsatz über
  750 000 Euro in zwölf Monaten deckelt den Preis mit dem EU-Durchschnitt.

## Annahmen

* Preise in Cent (ohne Rundung); Verhältnisse werden ganzzahlig verglichen (30 Prozent Reduktion: höchstens 70 Prozent).
* Die Preisreduktionen von Abs 10 sind Schwellen, die ‚jedenfalls‘ genügen; ein kleinerer Preisunterschied ist `offen`, nicht
  ausgeschlossen. Für das Originalprodukt nennt Z 1 lit a nur die 30 Prozent.
* Die Stichtage nennt der Text für 2017, 2019 und 2021 (30 Prozent Band) und 2023, 2025, 2027, 2029 (20 Prozent). Für andere
  Jahre ist kein Verfahren angeordnet (`none`).
* Die Ausnahme des Abs 16 Satz 2 nennt die Rezeptgebühr zum 1. Februar 2023; für die Jahre ab 2025 ist offen, ob sie oder die
  Gebühr des Jahres gilt.

## Nicht modelliert

* @nicht-modelliert 10008147/p351c/abs1/satz4: Monatliche Kundmachung der Änderungen.
* @nicht-modelliert 10008147/p351c/abs2: Liste nicht erstattungsfähiger Kategorien, Verordnungsinhalt; die Wirkung rechnet `preisNichtGelistet`.
* @nicht-modelliert 10008147/p351c/abs3: Antragsunterlagen und Verfahrensordnung.
* @nicht-modelliert 10008147/p351c/abs4: Packungsgrößen bei Aufnahme.
* @nicht-modelliert 10008147/p351c/abs5: Verfahren von Amts wegen mit den Prüfmaßstäben der Abs 1 bis 4, 7 bis 9.
* @nicht-modelliert 10008147/p351c/abs6/satz1: Ermittlung des EU-Durchschnittspreises aus den Preisen der Mitgliedstaaten, Verfahren der Preiskommission.
* @nicht-modelliert 10008147/p351c/abs6/satz5-6: Mitteilung und Veröffentlichung.
* @nicht-modelliert 10008147/p351c/abs7/satz1: Überschrift zum roten Bereich.
* @nicht-modelliert 10008147/p351c/abs9a/satz1: Überschrift zu den nicht angeführten Arzneispezialitäten.
* @nicht-modelliert 10008147/p351c/abs18/satz2: Anmerkung des RIS zur Novelle.
* @nicht-modelliert 10008147/p351d/abs1/satz4: Anmerkung des RIS zu einem aufgehobenen Absatz.
* @nicht-modelliert 10008147/p351c/abs9a/z1/satz3-4: Mitteilung an die Preiskommission und Preisfeststellung binnen acht Wochen.
* @nicht-modelliert 10008147/p351c/abs10/z4: Abweichende Regeln bei ausgewählten Indikationsgruppen, Ermessen.
* @nicht-modelliert 10008147/p351c/abs10/z5: Ausschreibung eines Wirkstoffs ohne Nachfolgeprodukt, Ermessen.
* @nicht-modelliert 10008147/p351c/abs11/satz2-4: Stichtage und Veröffentlichung des Preisbands 2017, abgelaufen.
* @nicht-modelliert 10008147/p351c/abs12: Anwendung auf aus dem Heilmittelverzeichnis überführte Mittel.
* @nicht-modelliert 10008147/p351c/abs13-14: Wiederholung des Verfahrens 2019 und 2021, als Jahre in `preisbandProzent`.
* @nicht-modelliert 10008147/p351c/abs15/satz4: Begriff der Schlüsselstärke aus der Abrechnung, als Eingabe `schluesselMin`.
* @nicht-modelliert 10008147/p351d/abs1/satz3: Gleiche Prüfmaßstäbe.
* @nicht-modelliert 10008147/p351d/abs3: Neuer Antrag nur bei wesentlichen neuen Erkenntnissen.
* @nicht-modelliert 10008147/p351f/abs1/satz1: Regelmäßige Überprüfung.
* @nicht-modelliert 10008147/p351f/abs1/satz5: Gutachtenkosten trägt das Unternehmen.
* @nicht-modelliert 10008147/p351f/abs2/satz1: Mitteilung der Aufhebung der Zulassung.
* @nicht-modelliert 10008147/p351g/abs1: Verfahrensordnung und Genehmigung.
* @nicht-modelliert 10008147/p351g/abs1a: Elektronisches Verfahren vor dem Dachverband.
* @nicht-modelliert 10008147/p351g/abs1b/satz1: Fristenneulauf bei Wiederaufnahme.
* @nicht-modelliert 10008147/p351g/abs1b/satz3: Entscheidung über die Wiederaufnahme binnen vier Wochen.
* @nicht-modelliert 10008147/p351g/abs1c: Hemmung bei Wiedereinsetzung.
* @nicht-modelliert 10008147/p351g/abs2: Aufgaben der Heilmittel-Evaluierungs-Kommission, Empfehlungen.
* @nicht-modelliert 10008147/p351g/abs3: Zusammensetzung der Kommission.
* @nicht-modelliert 10008147/p351g/abs4: Pauschalierte Kostenersätze, Höhe in der Verordnung.
* @nicht-modelliert 10008147/p351h/abs2: Beschwerden gegen Änderungen der Verschreibbarkeit und Preiserhöhungen, wie Abs 1.
* @nicht-modelliert 10008147/p351h/abs3/satz2-4: Beschwerdevorentscheidung, Vorlage und Stellungnahme.
* @nicht-modelliert 10008147/p351h/abs3/satz7: § 13 Abs 2 VwGVG nicht anzuwenden.
* @nicht-modelliert 10008147/p351h/abs4: Neuerungsverbot im Beschwerdeverfahren.
* @nicht-modelliert 10008147/p351h/abs5/satz1: Änderung bei Rechtswidrigkeit, Maßstab des Gerichts.
* @nicht-modelliert 10008147/p351h/abs5/satz3: Hemmung der 120 Tage bei Gutachten.
* @nicht-modelliert 10008147/p351i: Laienrichter beim Bundesverwaltungsgericht, Gerichtsorganisation und Ausschlüsse.
* @nicht-modelliert 10008147/p351j/abs2: Anpassung des Betrags durch Verordnung; ob eine besteht, wurde nicht abgefragt.
* @nicht-modelliert 10008147/p351c/abs11/satz5: Wird nicht rechtzeitig gesenkt, ist zu streichen; die Senkung selbst ist die einzige
  Voraussetzung, es gibt nichts zu rechnen.

Mutationsprüfung (`tools/mutiere.py`): alle 235 gültigen Mutanten getötet.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 351c bis 351j ASVG, VwGH Ra 2016/08/0090, OGH RS0133208 | `asvg_preisband_nie_unter_rezeptgebuehr`, `asvg_umsatzschwelle_ueber_750000`

namespace AustrianLawLean.ASVG.Erstattungskodex351c

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Die drei Bereiche -/

/-- Bereich des Erstattungskodex. -/
inductive Box where
  | rot
  | gelb
  | gruen
  deriving DecidableEq, Repr

/-- Was ein Antrag auf Aufnahme enthält. -/
structure Antrag where
  zulassungsnummer : Bool
  preis : Bool
  lieferfaehigkeit : Bool
  patentlaufzeit : Bool
  deriving DecidableEq, Repr

/-- § 351c Abs 1 Satz 1 und 2: Ein vollständiger Antrag bringt das Mittel befristet in die rote Box; sonst nicht (`none`).
    @key p351c/abs1/satz1
    @key p351c/abs1/satz2 -/
def aufnahmeRot (a : Antrag) : Option Box :=
  if a.zulassungsnummer && a.preis && a.lieferfaehigkeit && a.patentlaufzeit then some .rot else none

example : aufnahmeRot ⟨true, true, true, true⟩ = some .rot ∧ aufnahmeRot ⟨false, true, true, true⟩ = none ∧
    aufnahmeRot ⟨true, false, true, true⟩ = none ∧ aufnahmeRot ⟨true, true, false, true⟩ = none ∧
    aufnahmeRot ⟨true, true, true, false⟩ = none := by decide

/-- § 351d Abs 1 Satz 1, § 351c Abs 1 Satz 3: Entscheidungsfrist des Dachverbands in Tagen.
    @key p351d/abs1/satz1 -/
def entscheidungsfristTage (auchPreis : Bool) : Nat := if auchPreis then 180 else 90

/-- § 351d Abs 1 Satz 2: Die Frist ist gehemmt, solange Unterlagen fehlen. Ist der Dachverband zum Tag `tage` (seit Antrag)
    säumig, sofern die Unterlagen `gehemmtTage` Tage fehlten?
    @key p351d/abs1/satz2
    @key p351h/abs1/z1/litb -/
def dachverbandSaeumig (auchPreis : Bool) (tage gehemmtTage : Nat) : Bool :=
  decide (entscheidungsfristTage auchPreis + gehemmtTage < tage)

example : dachverbandSaeumig false 90 0 = false ∧ dachverbandSaeumig false 91 0 = true ∧ dachverbandSaeumig true 180 0 = false ∧
    dachverbandSaeumig true 181 0 = true ∧ dachverbandSaeumig false 100 10 = false ∧ dachverbandSaeumig false 101 10 = true := by
  decide

/-- § 351c Abs 1 Satz 3: Stellt der Dachverband fristgerecht fest, dass das Mittel weder in den gelben noch grünen Bereich kommt,
    wird es aus der roten Box gestrichen. `none`: ohne diese Feststellung sagt der Satz nichts.
    @key p351c/abs1/satz3 -/
def streichungAusRot (festgestelltNichtAufzunehmen : Bool) : Option Bool :=
  if festgestelltNichtAufzunehmen then some true else none

example : streichungAusRot true = some true ∧ streichungAusRot false = none := by decide

/-- § 351c Abs 8: In die gelbe Box kann ein Mittel nur bei festgestellter wesentlicher therapeutischer Innovation; die
    Aufnahme selbst steht im Ermessen (VwGH Ro 2016/08/0012), darum nie `ja`.
    @key p351c/abs8 -/
def aufnahmeGelbMoeglich (innovation : Wertung) : Wertung :=
  match innovation with
  | .nein => nein
  | _ => offen

example : aufnahmeGelbMoeglich nein = nein ∧ aufnahmeGelbMoeglich ja = offen ∧ aufnahmeGelbMoeglich offen = offen := by decide

/-- Eingaben für die grüne Box. -/
structure Gruen where
  /-- Gleiche oder ähnliche therapeutische Wirkung wie Mittel der grünen Box (Wertung der Kommission). -/
  gleicheWirkung : Wertung
  /-- Ein ausreichend großer Preisunterschied kann vereinbart werden. -/
  preisunterschied : Wertung
  /-- Es wird ein höherer Preis als für die Vergleichspräparate angestrebt. -/
  hoehererPreis : Bool
  /-- Die Kommission stellt einen therapeutischen Mehrwert fest. -/
  mehrwert : Wertung
  deriving DecidableEq, Repr

/-- § 351c Abs 9: Aufnahme nach Z 1 bei gleicher Wirkung und ausreichendem Preisunterschied; bei angestrebtem höherem Preis
    braucht es nach Z 2 einen festgestellten Mehrwert.
    @key p351c/abs9/satz1
    @key p351c/abs9/z1
    @key p351c/abs9/z2 -/
def aufnahmeGruen (g : Gruen) : Wertung :=
  if g.hoehererPreis then und g.mehrwert offen
  else und g.gleicheWirkung g.preisunterschied

example : aufnahmeGruen ⟨ja, ja, false, nein⟩ = ja ∧ aufnahmeGruen ⟨nein, ja, false, nein⟩ = nein ∧
    aufnahmeGruen ⟨ja, nein, false, nein⟩ = nein ∧ aufnahmeGruen ⟨offen, ja, false, nein⟩ = offen ∧
    aufnahmeGruen ⟨ja, ja, true, nein⟩ = nein ∧ aufnahmeGruen ⟨nein, nein, true, ja⟩ = offen := by decide

/-! ## Preise in der roten Box und außerhalb des Kodex (§ 351c Abs 6, 7, 9a) -/

/-- § 351c Abs 6 Satz 2 bis 4: Monate nach Antrag, zu denen ein EU-Durchschnittspreis festzustellen ist (die vierte
    Feststellung ist nur erlaubt).
    @key p351c/abs6/satz2
    @key p351c/abs6/satz3
    @key p351c/abs6/satz4 -/
def preisfeststellungNachMonaten : Nat → Option Nat
  | 1 => some 6
  | 2 => some (6 + 18)
  | 3 => some (6 + 18 + 24)
  | 4 => some (6 + 18 + 24 + 18)
  | _ => none

example : preisfeststellungNachMonaten 1 = some 6 ∧ preisfeststellungNachMonaten 2 = some 24 ∧
    preisfeststellungNachMonaten 3 = some 48 ∧ preisfeststellungNachMonaten 4 = some 66 ∧
    preisfeststellungNachMonaten 5 = none := by decide

/-- § 351c Abs 7 Z 1: Der Preis in der roten Box darf den EU-Durchschnittspreis nicht übersteigen; ohne Feststellung gilt
    vorläufig der gemeldete Preis (`none`: keine Grenze festgestellt).
    @key p351c/abs7/z1
    @key p351c/abs7/z2/satz1 -/
def preisRotZulaessig (preisCent : Nat) (euDurchschnitt : Option Nat) : Option Bool :=
  euDurchschnitt.map (fun eu => decide (preisCent ≤ eu))

example : preisRotZulaessig 1000 (some 1000) = some true ∧ preisRotZulaessig 1001 (some 1000) = some false ∧
    preisRotZulaessig 1001 none = none := by decide

/-- § 351c Abs 7 Z 2 Satz 2: Rückzahlung der Differenz je Packung mal Packungen, wenn der vorläufige über dem EU-Preis liegt;
    nur für die rote Box (RS0133208).
    @key p351c/abs7/z2/satz2 -/
def rueckzahlungRot (vorlaeufig eu packungen : Nat) : Nat := (vorlaeufig - eu) * packungen

example : rueckzahlungRot 1200 1000 10 = 2000 ∧ rueckzahlungRot 1000 1000 10 = 0 ∧ rueckzahlungRot 900 1000 10 = 0 := by decide

/-- § 351c Abs 9a Z 1 bis 3: Gilt die EU-Preisgrenze für ein Mittel, das nicht im Kodex steht? Nur bei einem Umsatz über
    750 000 Euro (in Cent) in zwölf Monaten und wenn es nicht auf der Liste nach Abs 2 steht.
    @key p351c/abs9a/z1/satz1
    @key p351c/abs9a/z1/satz2
    @key p351c/abs9a/z3 -/
def preisNichtGelistetGedeckelt (umsatzCent : Nat) (aufListeAbs2 : Bool) : Bool :=
  decide (75000000 < umsatzCent) && !aufListeAbs2

example : preisNichtGelistetGedeckelt 75000001 false = true ∧ preisNichtGelistetGedeckelt 75000000 false = false ∧
    preisNichtGelistetGedeckelt 90000000 true = false := by decide

/-- Befund: Die Umsatzschwelle ist strikt, 750 000 Euro genau genügen nicht. -/
theorem asvg_umsatzschwelle_ueber_750000 (liste : Bool) :
    preisNichtGelistetGedeckelt 75000000 liste = false ∧ preisNichtGelistetGedeckelt 75000001 false = true := by
  cases liste <;> decide

/-- § 351c Abs 9a Z 2 Satz 2: Rückzahlung je Packung in Zehntel-Promille genau (1/1000 Cent): Differenz plus Abschlag von 6,5 %
    vom EU-Preis. `none`: der vorläufige Preis liegt nicht darüber.
    @key p351c/abs9a/z2/satz1
    @key p351c/abs9a/z2/satz2 -/
def rueckzahlungNichtGelistet (vorlaeufig eu : Nat) : Option Nat :=
  if eu < vorlaeufig then some (1000 * (vorlaeufig - eu) + 65 * eu) else none

example : rueckzahlungNichtGelistet 1200 1000 = some 265000 ∧ rueckzahlungNichtGelistet 1000 1000 = none ∧
    rueckzahlungNichtGelistet 1001 1000 = some 66000 := by decide

/-! ## Nachfolgeprodukte (§ 351c Abs 10) -/

/-- Generikum oder Biosimilar. -/
inductive Nachfolger where
  | generikum
  | biosimilar
  deriving DecidableEq, Repr

/-- § 351c Abs 10 Z 1 lit a und Z 2 lit a: Das Originalpräparat bleibt im Kodex, wenn der Preis um 30 % gesenkt wird; mit
    weniger ist es `offen`.
    @key p351c/abs10/satz1
    @key p351c/abs10/z1/satz1
    @key p351c/abs10/z2/satz1
    @key p351c/abs10/z1/lita
    @key p351c/abs10/z2/lita -/
def originalBleibt (alterPreis neuerPreis : Nat) : Wertung :=
  if 10 * neuerPreis ≤ 7 * alterPreis then ja else offen

example : originalBleibt 1000 700 = ja ∧ originalBleibt 1000 701 = offen := by decide

/-- § 351c Abs 10 Z 1 lit b Satz 1 und Z 2 lit b Satz 1: Das erste Nachfolgeprodukt kommt in den Kodex, wenn sein Preis
    28,6 % (Generikum) oder 11,4 % (Biosimilar) unter dem abgesenkten Originalpreis liegt.
    @key p351c/abs10/z1/litb
    @key p351c/abs10/z2/litb -/
def ersterNachfolgerAufgenommen (art : Nachfolger) (abgesenktesOriginal preis : Nat) : Wertung :=
  let promille := match art with
    | .generikum => 714
    | .biosimilar => 886
  if 1000 * preis ≤ promille * abgesenktesOriginal then ja else offen

example : ersterNachfolgerAufgenommen .generikum 1000 714 = ja ∧ ersterNachfolgerAufgenommen .generikum 1000 715 = offen ∧
    ersterNachfolgerAufgenommen .biosimilar 1000 886 = ja ∧ ersterNachfolgerAufgenommen .biosimilar 1000 887 = offen ∧
    ersterNachfolgerAufgenommen .generikum 100000 71401 = offen := by decide

/-- § 351c Abs 10 lit b Satz 2 und 3: Der Preisunterschied ist jedenfalls genügend groß, wenn das zweite Generikum 18 % (dritte:
    15 %) unter dem vorherigen liegt; beim Biosimilar 15 % (10 %). `rang` 2 oder 3 (sonst `none`).
    @key p351c/abs10/z1/litb
    @key p351c/abs10/z2/litb -/
def weitererNachfolgerGenuegt (art : Nachfolger) (rang vorgaenger preis : Nat) : Option Wertung :=
  let faktor := match art, rang with
    | .generikum, 2 => some 82
    | .generikum, 3 => some 85
    | .biosimilar, 2 => some 85
    | .biosimilar, 3 => some 90
    | _, _ => none
  faktor.map (fun f => if 100 * preis ≤ f * vorgaenger then ja else offen)

example : weitererNachfolgerGenuegt .generikum 2 1000 820 = some ja ∧ weitererNachfolgerGenuegt .generikum 2 1000 821 = some offen ∧
    weitererNachfolgerGenuegt .generikum 3 1000 850 = some ja ∧ weitererNachfolgerGenuegt .generikum 3 1000 851 = some offen ∧
    weitererNachfolgerGenuegt .biosimilar 2 1000 850 = some ja ∧ weitererNachfolgerGenuegt .biosimilar 2 1000 851 = some offen ∧
    weitererNachfolgerGenuegt .biosimilar 3 1000 900 = some ja ∧ weitererNachfolgerGenuegt .biosimilar 3 1000 901 = some offen ∧
    weitererNachfolgerGenuegt .generikum 4 1000 1 = none := by decide

/-- § 351c Abs 10 Z 3: Bei der dritten Preisreduktion ist eine neuerliche Senkung auf den Preis des dritten Nachfolgers zu
    vereinbaren; ohne Einigung ist das Mittel zu streichen.
    @key p351c/abs10/z3/satz1
    @key p351c/abs10/z3/satz2 -/
def nachDritterReduktionStreichen (einigung : Bool) (preis preisDrittesNachfolgeprodukt : Nat) : Bool :=
  !einigung || decide (preisDrittesNachfolgeprodukt < preis)

example : nachDritterReduktionStreichen false 100 200 = true ∧ nachDritterReduktionStreichen true 100 100 = false ∧
    nachDritterReduktionStreichen true 101 100 = true := by decide

/-! ## Preisband (§ 351c Abs 11 bis 18) -/

/-- § 351c Abs 11, 13 bis 15, 17, 18: Wie weit der Höchstpreis über dem günstigsten liegen darf, in Prozent, je Verfahrensjahr.
    `none`: kein Verfahren für dieses Jahr angeordnet.
    @key p351c/abs11/satz1
    @key p351c/abs13
    @key p351c/abs14
    @key p351c/abs15/satz1
    @key p351c/abs17
    @key p351c/abs18/satz1 -/
def preisbandProzent (jahr : Nat) : Option Nat :=
  if jahr == 2017 || jahr == 2019 || jahr == 2021 then some 30
  else if jahr == 2023 || jahr == 2025 || jahr == 2027 || jahr == 2029 then some 20
  else none

example : preisbandProzent 2017 = some 30 ∧ preisbandProzent 2019 = some 30 ∧ preisbandProzent 2021 = some 30 ∧
    preisbandProzent 2023 = some 20 ∧ preisbandProzent 2025 = some 20 ∧ preisbandProzent 2027 = some 20 ∧
    preisbandProzent 2029 = some 20 ∧ preisbandProzent 2026 = none ∧ preisbandProzent 2028 = none ∧
    preisbandProzent 2031 = none := by decide

/-- § 351c Abs 15 Satz 2 und 3: Bezugspreis ist der günstigste in der Schlüsselstärke; ist der günstigste in der betroffenen
    Stärke niedriger, gilt dieser.
    @key p351c/abs15/satz2
    @key p351c/abs15/satz3 -/
def bezugspreis (schluesselMin staerkeMin : Nat) : Nat := min schluesselMin staerkeMin

example : bezugspreis 1000 900 = 900 ∧ bezugspreis 800 900 = 800 := by decide

/-- § 351c Abs 16 Satz 1 und 2, Abs 17, 18: Auf welchen Preis (in Cent) ist zu senken? `preis` liegt schon im Band: keine
    Senkung. Sonst bis zum Höchstpreis (Bezug plus Band), aber nie unter die Rezeptgebühr zum 1. Februar. `none`: kein
    Verfahren für das Jahr.
    @key p351c/abs16/satz1 -/
def zielpreis (jahr preis bezug rezeptgebuehr : Nat) : Option Nat :=
  (preisbandProzent jahr).map (fun p =>
    let hoechst := (bezug * (100 + p)) / 100
    min preis (max hoechst rezeptgebuehr))

example : zielpreis 2025 2000 1000 755 = some 1200 ∧ zielpreis 2025 1100 1000 755 = some 1100 ∧
    zielpreis 2025 900 500 755 = some 755 ∧ zielpreis 2021 2000 1000 650 = some 1300 ∧ zielpreis 2026 2000 1000 755 = none := by
  decide

/-- § 351c Abs 16 Satz 2: Befreit von der Senkungspflicht ab 2023 ist, wessen Preis die Gebühr am 1. Februar 2023
    (`gebuehr2023`) nicht überschreitet; ab 2025 ist offen, ob die Gebühr des Jahres oder die von 2023 maßgeblich ist.
    @key p351c/abs16/satz2 -/
def vonSenkungAusgenommen (preis gebuehr2023 gebuehrJahr : Nat) : Wertung :=
  if preis ≤ gebuehr2023 && preis ≤ gebuehrJahr then ja
  else if gebuehr2023 < preis && gebuehrJahr < preis then nein
  else offen

example : vonSenkungAusgenommen 600 685 755 = ja ∧ vonSenkungAusgenommen 800 685 755 = nein ∧
    vonSenkungAusgenommen 700 685 755 = offen ∧ vonSenkungAusgenommen 685 685 755 = ja ∧
    vonSenkungAusgenommen 755 800 755 = ja ∧ vonSenkungAusgenommen 685 685 600 = offen ∧
    vonSenkungAusgenommen 755 600 755 = offen := by decide

/-- Befund: Die Senkung geht nie unter die Rezeptgebühr, wenn der Preis über ihr liegt. -/
theorem asvg_preisband_nie_unter_rezeptgebuehr (jahr preis bezug g z : Nat) (h : zielpreis jahr preis bezug g = some z)
    (hp : g ≤ preis) : g ≤ z := by
  unfold zielpreis at h
  cases hb : preisbandProzent jahr with
  | none => simp [hb] at h
  | some p =>
    simp only [hb, Option.map_some, Option.some.injEq] at h
    subst h
    exact Nat.le_min.mpr ⟨hp, Nat.le_max_right _ _⟩

/-- § 351c Abs 11 Satz 6: Das Preisband berechtigt nicht zur Preiserhöhung.
    @key p351c/abs11/satz6 -/
def preisbandErlaubtErhoehung (nurMitPreisband : Bool) : Option Bool := if nurMitPreisband then some false else none

example : preisbandErlaubtErhoehung true = some false ∧
    preisbandErlaubtErhoehung false = none := by decide

/-! ## Änderungen und Streichung (§§ 351e, 351f, 351g) -/

/-- § 351e: Frist des Dachverbands in Tagen: 180 bei Änderung der Verschreibbarkeit, 90 bei Preiserhöhung, die bei sehr vielen
    Anträgen einmal um 60 Tage verlängerbar ist, wenn das vor Ablauf mitgeteilt wird.
    @key p351e/abs1/satz1
    @key p351e/abs1/satz2
    @key p351e/abs2/satz1
    @key p351e/abs2/satz2
    @key p351e/abs2/satz3 -/
def aenderungsfristTage (preiserhoehung verlaengertRechtzeitigMitgeteilt : Bool) : Nat :=
  if preiserhoehung then (if verlaengertRechtzeitigMitgeteilt then 150 else 90) else 180

example : aenderungsfristTage false false = 180 ∧ aenderungsfristTage true false = 90 ∧ aenderungsfristTage true true = 150 := by
  decide

/-- § 351f Abs 1 Satz 2 und Abs 2 Satz 2: Pflicht zu streichen (oder umzustellen), wenn die Aufnahmevoraussetzungen nicht mehr
    oder nur für bestimmte Verwendungen erfüllt sind; bei aufgehobener Zulassung ist unverzüglich zu streichen.
    @key p351f/abs1/satz2
    @key p351f/abs2/satz2 -/
def streichungsPflicht (zulassungAufgehoben voraussetzungenEntfallen : Bool) : Bool :=
  zulassungAufgehoben || voraussetzungenEntfallen

example : streichungsPflicht false false = false ∧ streichungsPflicht true false = true ∧ streichungsPflicht false true = true := by
  decide

/-- § 351f Abs 1 Satz 3 und 4: Fristen für das Unternehmen: 30 Tage zur Stellungnahme vor Streichung oder Umstellung, 60 Tage für
    Unterlagen auf Verlangen.
    @key p351f/abs1/satz3
    @key p351f/abs1/satz4 -/
def stellungnahmeRechtzeitig (tageSeitAufforderung : Nat) (unterlagen : Bool) : Bool :=
  decide (tageSeitAufforderung ≤ if unterlagen then 60 else 30)

example : stellungnahmeRechtzeitig 30 false = true ∧ stellungnahmeRechtzeitig 31 false = false ∧
    stellungnahmeRechtzeitig 60 true = true ∧ stellungnahmeRechtzeitig 61 true = false := by decide

/-- § 351g Abs 1b Satz 2: Die Wiederaufnahme nach § 69 AVG ist nach einem Jahr ab Erlassung nicht mehr möglich.
    @key p351g/abs1b/satz2 -/
def wiederaufnahmeAusgeschlossen (erlassen antrag : Datum) : Bool := !(antrag.le (Datum.plusJahre erlassen 1))

example : wiederaufnahmeAusgeschlossen ⟨2026, 3, 2⟩ ⟨2027, 3, 2⟩ = false ∧
    wiederaufnahmeAusgeschlossen ⟨2026, 3, 2⟩ ⟨2027, 3, 3⟩ = true := by decide +kernel

/-- § 351g Abs 5: Werbung für die Verbraucher ist für Arzneien im Kodex verboten, ausgenommen rezeptfreie, die gegen den Willen
    des Unternehmens aufgenommen wurden. `none`: nicht im Kodex.
    @key p351g/abs5 -/
def verbraucherwerbungVerboten (imKodex rezeptfrei gegenWillenAufgenommen : Bool) : Option Bool :=
  if !imKodex then none else some (!(rezeptfrei && gegenWillenAufgenommen))

example : verbraucherwerbungVerboten true true false = some true ∧ verbraucherwerbungVerboten true true true = some false ∧
    verbraucherwerbungVerboten true false true = some true ∧ verbraucherwerbungVerboten false true false = none := by decide

/-! ## Bundesverwaltungsgericht (§§ 351h, 351j) -/

/-- Art der bekämpften Entscheidung. -/
inductive Bekaempft where
  | abweisung
  | streichung
  | streichungGruenNachNachfolger
  | streichungNichtErstattungsfaehig
  deriving DecidableEq, Repr

/-- Aufschiebende Wirkung einer Beschwerde (§ 351h Abs 3 Satz 5 und 6): `none` unbegrenzt, `some 0` keine, `some 90` neunzig Tage. -/
def aufschubTage : Bekaempft → Option Nat
  | .abweisung => none
  | .streichung => none
  | .streichungGruenNachNachfolger => some 90
  | .streichungNichtErstattungsfaehig => some 0

/-- § 351h Abs 1, 3: Die Beschwerdegegenstände mit aufschiebender Wirkung; Frist vier Wochen ab Zustellung.
    @key p351h/abs1/satz1
    @key p351h/abs1/z1
    @key p351h/abs1/z1/lita
    @key p351h/abs1/z2
    @key p351h/abs3/satz1
    @key p351h/abs3/satz5
    @key p351h/abs3/satz6 -/
def beschwerdeRechtzeitig (zustellung beschwerde : Datum) : Bool := beschwerde.le (Datum.plusTage zustellung 28)

example : aufschubTage .abweisung = none ∧ aufschubTage .streichung = none ∧
    aufschubTage .streichungGruenNachNachfolger = some 90 ∧ aufschubTage .streichungNichtErstattungsfaehig = some 0 ∧
    beschwerdeRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 30⟩ = true ∧ beschwerdeRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 31⟩ = false := by
  decide +kernel

/-- Folge, wenn der Dachverband nach einer Aufhebung nicht rechtzeitig neu entscheidet. -/
inductive Aufhebungsfolge where
  | antragAngenommen
  | frist351cNeu
  deriving DecidableEq, Repr

/-- § 351h Abs 5 Satz 2 und 4: Nach Aufhebung hat der Dachverband 120 Tage, sonst gilt der Antrag als angenommen; wurde wegen
    mangelnder Erstattungsfähigkeit abgewiesen, läuft stattdessen die Frist des § 351c Abs 1 neu. `none`: innerhalb der 120 Tage.
    @key p351h/abs5/satz2
    @key p351h/abs5/satz4 -/
def nachAufhebung (nichtErstattungsfaehig : Bool) (tageSeitZustellung : Nat) : Option Aufhebungsfolge :=
  if nichtErstattungsfaehig then some .frist351cNeu
  else if decide (120 < tageSeitZustellung) then some .antragAngenommen else none

example : nachAufhebung false 121 = some .antragAngenommen ∧ nachAufhebung false 120 = none ∧
    nachAufhebung true 1 = some .frist351cNeu := by decide

/-- Ausgang des Beschwerdeverfahrens. -/
inductive Ausgang where
  | unternehmenUnterliegt
  | dachverbandUnterliegt
  | teilweise
  | saeumnis
  | saeumnisZurueckgewiesen
  deriving DecidableEq, Repr

/-- § 351j Abs 1: Pauschalierter Kostenersatz von 2 620 Euro: der Unterlegene zahlt, bei teilweisem Unterliegen je die Hälfte;
    bei Säumnis des Dachverbands er selbst, außer die Beschwerde wird mangels Säumigkeit zurückgewiesen. Ergebnis
    (Anteil des Unternehmens, Anteil des Dachverbands) in Cent.
    @key p351j/abs1/satz1
    @key p351j/abs1/satz2
    @key p351j/abs1/satz3
    @key p351j/abs1/satz4 -/
def kostenersatz : Ausgang → Nat × Nat
  | .unternehmenUnterliegt => (262000, 0)
  | .dachverbandUnterliegt => (0, 262000)
  | .teilweise => (131000, 131000)
  | .saeumnis => (0, 262000)
  | .saeumnisZurueckgewiesen => (262000, 0)

example : kostenersatz .unternehmenUnterliegt = (262000, 0) ∧ kostenersatz .dachverbandUnterliegt = (0, 262000) ∧
    kostenersatz .teilweise = (131000, 131000) ∧ kostenersatz .saeumnis = (0, 262000) ∧
    kostenersatz .saeumnisZurueckgewiesen = (262000, 0) := by decide

end AustrianLawLean.ASVG.Erstattungskodex351c

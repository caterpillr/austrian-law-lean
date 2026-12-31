import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Bgld. Grundverkehrsgesetz 2007: Anteile, Pfandrechte, Großbetrieb, Angehörige, Lebensgefährten (§§ 2, 4, 5)

Fassung: RIS, Gesetzesnummer 20000615, abgefragt am 26. Dezember 2026. Dokumentnummern: § 2 (`LBG40015595`, ab
1. Jänner 2014), § 4 (`LBG40007697`, ab 6. April 2007), § 5 (`LBG40016162`, ab 19. Juni 2014).

Zitate (wörtlich, RIS):
* **§ 4 Abs 1 Z 5:** „der Erwerb von Gesellschaftsanteilen an Gesellschaften mit beschränkter Haftung, eingetragenen
  Erwerbsgesellschaften oder Personengesellschaften des Handelsrechts, wenn im Eigentum der Gesellschaft land- oder
  forstwirtschaftliche Grundstücke stehen oder die Gesellschaft einen Anspruch auf Übertragung des Eigentums an solchen
  Grundstücken hat“; Z 6 gleich für Vermögensanteile an Stiftungen, Privatstiftungen oder Fonds.
* **§ 4 Abs 1 Z 7:** „die Einräumung von Pfandrechten - ausgenommen für Banken oder Versicherungen - zu Gunsten von
  Nutzungsberechtigten, ausgenommen das Pfandrecht ist unmittelbar Bestandteil eines genehmigungsbedürftigen
  Rechtsgeschäfts.“
* **§ 4 Abs 3 Z 3:** „das Grundstück in seiner Gesamtheit oder Teile dieses Grundstücks eines land- und
  forstwirtschaftlichen Großbetriebs oder einer Eigenjagd zur Bildung oder Vergrößerung eines land- und
  forstwirtschaftlichen Großbetriebs oder einer Eigenjagd erworben wird und das öffentliche Interesse gemäß § 1 Abs. 1
  Z 1 das Interesse an der Verwendung im Rahmen eines Großbetriebs oder einer Eigenjagd überwiegt, sofern eine
  Rechtserwerberin oder ein Rechtserwerber bereit oder imstande ist oder mehrere rechtserwerbende Personen bereit und
  imstande sind, den ortsüblichen Verkehrswert (Kaufpreis, Pachtzins) zu bezahlen“
* **§ 2 Abs 8:** „Ein land- und forstwirtschaftlicher Großbetrieb liegt vor, wenn dessen Einheitswert zum 1. Jänner eines
  Jahres 150 000 Euro überstiegen hat.“
* **§ 2 Abs 9:** „Lebensgefährten sind Personen, die durch mindestens 3 Jahre hindurch in einer in wirtschaftlicher
  Hinsicht gleich einer Ehe oder eingetragenen Partnerschaften eingerichteten Hausgemeinschaft leben.“
* **§ 5 Abs 1 Z 1:** „beim Rechtserwerb zwischen Ehegatten, eingetragenen Partnern, Lebensgefährten und Verwandten und
  Verschwägerten in gerader Linie, zwischen Geschwistern, zwischen Geschwistern und deren Ehegatten oder deren
  eingetragenen Partnern, zwischen Ehegatten oder eingetragenen Partnern von Geschwistern, durch Wahl-, Stief- und
  Pflegekinder oder -eltern, weiters zwischen Onkeln und Tanten einerseits sowie Neffen und Nichten und deren Ehegatten
  oder deren eingetragenen Partnern andererseits, wenn eine Rechtserwerberin oder ein Rechtserwerber unmittelbar
  gesetzliche Erbin oder unmittelbar gesetzlicher Erbe ist“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 26. Dezember 2026 (`ris.py judikatur`, Justiz, VwGH und LVwG, Suchworte ‚Burgenländisches
Grundverkehrsgesetz UND Großbetrieb‘): 0 Treffer. Die Wertungen bleiben Eingaben.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* Ob der Nachsatz des § 5 Abs 1 Z 1 (‚wenn eine Rechtserwerberin … unmittelbar gesetzliche Erbin … ist‘) alle genannten
  Verhältnisse einschränkt oder nur die Onkel-, Tanten-, Neffen- und Nichtengruppe nach ‚weiters‘, sagt der Satzbau nicht
  eindeutig. Die bestehende Eingabe `gesetzlicheErbin` in `BglGVG.Genehmigung` liest ihn allgemein. Hier antwortet das
  Modell für die erste Gruppe ohne feststehende Erbenstellung `offen`.
* § 4 Abs 3 Z 3 verlangt von einer einzelnen Person, sie sei ‚bereit oder imstande‘, von mehreren, sie seien ‚bereit und
  imstande‘. Ob für die einzelne wirklich eines von beiden genügt, ist offen; `zahlenderInteressent` sagt dann `offen`
  (`einzelne_bereit_nicht_imstande`).

## Geltungsbeginn

`none` vor der jeweiligen Fassung: § 4 vor dem 6. April 2007, §§ 2 und 5 vor dem 1. Jänner 2014 bzw. 19. Juni 2014. Nach
§ 33 gilt für vor dem Inkrafttreten abgeschlossene Rechtsgeschäfte und anhängige Verfahren das Grundverkehrsgesetz 1995.

## Befunde

* **Ein Anteil genügt (`ein_anteil_genuegt`):** Anders als in Oberösterreich (§ 4 Abs 8 Oö. GVG verlangt die
  Anteilsmehrheit) nennen § 4 Abs 1 Z 5 und 6 keine Mindestbeteiligung: Bei einer GmbH, eingetragenen Erwerbs- oder
  Personengesellschaft, Stiftung oder einem Fonds mit solchem Grund bedarf jeder Anteilserwerb der Genehmigung, soweit
  keine Ausnahme des § 5 greift. Die Aktiengesellschaft ist nicht genannt.
* **Banken dürfen ein Pfandrecht bekommen (`bank_pfand_frei`):** Das Pfandrecht zugunsten einer nutzungsberechtigten Bank
  oder Versicherung ist genehmigungsfrei.
* **Die 150 000 Euro sind streng (`grossbetrieb`):** Erst ein Einheitswert über 150 000 Euro macht den Betrieb zum
  Großbetrieb.

## Nicht modelliert

* Ob die Voraussetzungen des § 4 Abs 2 für die Genehmigung vorliegen (`BglGVG.Genehmigung`).
* Wann ein Erwerb der Bildung oder Vergrößerung dient und ob das öffentliche Interesse überwiegt (Wertungen).
* § 2 Abs 1, 3, 4 und 7 (Begriffe; Abs 2, 5 und 6: `BglGVG.Ausnahmen`) und die §§ 3, 11 und 12 (ausländische Staatsangehörige).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 2, 4, 5 Bgld. GVG 2007 | `ein_anteil_genuegt`, `angehoerigenAusnahme`

namespace AustrianLawLean.BglGVG.Erwerber

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Beginn der Fassung des § 4. -/
def paragraph4Ab : Datum := ⟨2007, 4, 6⟩

/-- Beginn der Fassung des § 2 (Abs 8, 9). -/
def paragraph2Ab : Datum := ⟨2014, 1, 1⟩

/-- Beginn der Fassung des § 5. -/
def paragraph5Ab : Datum := ⟨2014, 6, 19⟩

/-! ## § 4 Abs 1 Z 5 bis 7 -/

/-- Träger des Grundes nach § 4 Abs 1 Z 5 und 6. -/
inductive Traeger where
  /-- Gesellschaft mit beschränkter Haftung. -/
  | gmbh
  /-- Eingetragene Erwerbsgesellschaft oder Personengesellschaft des Handelsrechts. -/
  | personengesellschaft
  /-- Stiftung, Privatstiftung oder Fonds (Z 6). -/
  | stiftungOderFonds
  /-- Aktiengesellschaft und alle anderen, die Z 5 und 6 nicht nennen. -/
  | sonstige
  deriving DecidableEq, Repr

/-- § 4 Abs 1 Z 5 und 6: Genehmigungspflicht des Anteilserwerbs, vorbehaltlich einer Ausnahme nach § 5 Abs 1
    (`ausnahme`). `grundOderAnspruch`: der Träger hat land- oder forstwirtschaftliche Grundstücke oder einen Anspruch
    darauf. `some false` heißt nur: nicht nach Z 5 oder 6. -/
def anteilGenehmigungspflichtig (stichtag : Datum) (form : Traeger) (grundOderAnspruch ausnahme : Bool) : Option Bool :=
  if Datum.lt stichtag paragraph4Ab then none
  else some (form != .sonstige && grundOderAnspruch && !ausnahme)

/-- Bei den genannten Trägern genügt ein Anteil: Es kommt nicht auf die Höhe der Beteiligung an. -/
theorem ein_anteil_genuegt (stichtag : Datum) (form : Traeger) (ht : Datum.lt stichtag paragraph4Ab = false)
    (hf : form ≠ .sonstige) : anteilGenehmigungspflichtig stichtag form true false = some true := by
  unfold anteilGenehmigungspflichtig
  cases form <;> simp [ht] at hf ⊢

example : anteilGenehmigungspflichtig ⟨2026, 1, 1⟩ .gmbh true false = some true :=
  ein_anteil_genuegt _ _ (by decide) (by decide)
example : anteilGenehmigungspflichtig ⟨2026, 1, 1⟩ .sonstige true false = some false := by decide
example : anteilGenehmigungspflichtig ⟨2026, 1, 1⟩ .gmbh false false = some false := by decide
example : anteilGenehmigungspflichtig ⟨2026, 1, 1⟩ .stiftungOderFonds true true = some false := by decide
example : anteilGenehmigungspflichtig ⟨2007, 4, 5⟩ .gmbh true false = none := by decide

/-- § 4 Abs 1 Z 7: Bedarf die Einräumung eines Pfandrechts zugunsten eines Nutzungsberechtigten der Genehmigung?
    `bankOderVersicherung`: für eine Bank oder Versicherung. `bestandteil`: das Pfandrecht ist unmittelbar Bestandteil
    eines genehmigungsbedürftigen Rechtsgeschäfts. `ausnahme`: eine Ausnahme nach § 5 Abs 1 (§ 4 Abs 1 Einleitung). -/
def pfandGenehmigungspflichtig (stichtag : Datum) (nutzungsberechtigt bankOderVersicherung bestandteil ausnahme : Bool) :
    Option Bool :=
  if Datum.lt stichtag paragraph4Ab then none
  else some (nutzungsberechtigt && !bankOderVersicherung && !bestandteil && !ausnahme)

/-- Ein Pfandrecht für eine Bank oder Versicherung braucht keine eigene Genehmigung. -/
theorem bank_pfand_frei (stichtag : Datum) (n b a : Bool) (ht : Datum.lt stichtag paragraph4Ab = false) :
    pfandGenehmigungspflichtig stichtag n true b a = some false := by
  unfold pfandGenehmigungspflichtig
  simp [ht]

example : pfandGenehmigungspflichtig ⟨2026, 1, 1⟩ true false false false = some true := by decide
example : pfandGenehmigungspflichtig ⟨2026, 1, 1⟩ true true false false = some false :=
  bank_pfand_frei _ _ _ _ (by decide)
example : pfandGenehmigungspflichtig ⟨2026, 1, 1⟩ true false true false = some false := by decide
example : pfandGenehmigungspflichtig ⟨2026, 1, 1⟩ true false false true = some false := by decide
example : pfandGenehmigungspflichtig ⟨2026, 1, 1⟩ false false false false = some false := by decide
example : pfandGenehmigungspflichtig ⟨2007, 4, 5⟩ true false false false = none := by decide

/-! ## § 2 Abs 8 und § 4 Abs 3 Z 3: Großbetrieb und Eigenjagd -/

/-- § 2 Abs 8: Einheitswert zum 1. Jänner in Cent über 150 000 Euro. -/
def grossbetrieb (stichtag : Datum) (einheitswertCent : Nat) : Option Bool :=
  if Datum.lt stichtag paragraph2Ab then none
  else some (decide (15000000 < einheitswertCent))

example : grossbetrieb ⟨2026, 1, 1⟩ 15000000 = some false := by decide
example : grossbetrieb ⟨2026, 1, 1⟩ 15000001 = some true := by decide
example : grossbetrieb ⟨2013, 12, 31⟩ 15000001 = none := by decide

/-- § 4 Abs 3 Z 3, Nachsatz: Gibt es jemanden zum ortsüblichen Verkehrswert? Für eine einzelne Person sagt der Text
    ‚bereit oder imstande‘, für mehrere ‚bereit und imstande‘. Ist eine einzelne Person nur eines von beiden, geben die
    wörtliche und die an die Mehrzahl angeglichene Lesart Verschiedenes: `.offen`. -/
def zahlenderInteressent (mehrere : Bool) (bereit imstande : Wertung) : Wertung :=
  if mehrere then Wertung.und bereit imstande
  else if Wertung.und bereit imstande = Wertung.oder bereit imstande then Wertung.und bereit imstande
  else .offen

/-- Ist eine einzelne Person bereit, aber nicht imstande, entscheidet das Modell nicht; bei mehreren ist es ein Nein. -/
theorem einzelne_bereit_nicht_imstande :
    zahlenderInteressent false .ja .nein = .offen ∧ zahlenderInteressent true .ja .nein = .nein := by decide

/-- § 4 Abs 3 Z 3: jedenfalls zu untersagen, wenn alle drei Voraussetzungen feststehen: Erwerb zur Bildung oder
    Vergrößerung, überwiegendes öffentliches Interesse, ein Interessent nach `zahlenderInteressent`.
    Ob der Betrieb nach § 2 Abs 8 ein Großbetrieb ist, steckt in `zurBildungOderVergroesserung`. Die Genehmigung wegen
    Unabwendbarkeit nach § 6 Abs 1 (`BglGVG.Verfahren.genehmigungWegenUnabwendbarkeit`) geht vor. `ausnahme`: Der Erwerb ist nach § 5 ausgenommen (etwa unter Miteigentümern, Z 8). -/
def untersagungZ3 (stichtag : Datum) (zurBildungOderVergroesserung interesseUeberwiegt : Wertung) (mehrere : Bool)
    (bereit imstande : Wertung) (ausnahme : Bool) : Option Wertung :=
  if Datum.lt stichtag paragraph4Ab then none
  else if ausnahme then some .nein
  else some (Wertung.und zurBildungOderVergroesserung
    (Wertung.und interesseUeberwiegt (zahlenderInteressent mehrere bereit imstande)))

/-- Ist niemand bereit oder imstande, den ortsüblichen Verkehrswert zu zahlen, gibt es keine Untersagung nach Z 3. -/
theorem ohne_interessent_keine_untersagung (stichtag : Datum) (b i : Wertung) (m a : Bool)
    (ht : Datum.lt stichtag paragraph4Ab = false) : untersagungZ3 stichtag b i m .nein .nein a = some .nein := by
  unfold untersagungZ3
  cases a <;> cases b <;> cases i <;> cases m <;> simp only [ht, Bool.false_eq_true, ite_false, ite_true] <;> rfl

example : untersagungZ3 ⟨2026, 1, 1⟩ .ja .ja false .ja .ja false = some .ja := by decide
example : untersagungZ3 ⟨2026, 1, 1⟩ .ja .ja true .nein .nein false = some .nein :=
  ohne_interessent_keine_untersagung _ _ _ _ _ (by decide)
example : untersagungZ3 ⟨2026, 1, 1⟩ .ja .ja false .ja .nein false = some .offen := by decide
example : untersagungZ3 ⟨2026, 1, 1⟩ .ja .offen true .ja .ja false = some .offen := by decide
example : untersagungZ3 ⟨2026, 1, 1⟩ .ja .ja false .ja .ja true = some .nein := by decide
example : untersagungZ3 ⟨2007, 4, 5⟩ .ja .ja false .ja .ja false = none := by decide

/-! ## § 2 Abs 9: Lebensgefährten -/

/-- § 2 Abs 9: Lebensgefährten nach mindestens drei Jahren Hausgemeinschaft. `gleichEhe` sagt, ob sie wirtschaftlich wie
    eine Ehe oder eine eingetragene Partnerschaft eingerichtet ist. Vor dem dritten Jahrestag des Beginns `.nein`, am Tag davor `.offen` (Zählweise). -/
def lebensgefaehrten (stichtag beginn : Datum) (gleichEhe : Wertung) : Option Wertung :=
  if Datum.lt stichtag paragraph2Ab then none
  else
    let jahrestag := Datum.plusJahre beginn 3
    some (if Datum.le jahrestag stichtag then gleichEhe
          else if Datum.le jahrestag (Datum.plusTage stichtag 1) then Wertung.und gleichEhe .offen
          else .nein)

example : lebensgefaehrten ⟨2026, 1, 1⟩ ⟨2023, 1, 1⟩ .ja = some .ja := by decide +kernel
example : lebensgefaehrten ⟨2025, 12, 31⟩ ⟨2023, 1, 1⟩ .ja = some .offen := by decide +kernel
example : lebensgefaehrten ⟨2025, 12, 30⟩ ⟨2023, 1, 1⟩ .ja = some .nein := by decide +kernel
example : lebensgefaehrten ⟨2026, 1, 1⟩ ⟨2020, 1, 1⟩ .nein = some .nein := by decide +kernel
example : lebensgefaehrten ⟨2013, 12, 31⟩ ⟨2000, 1, 1⟩ .ja = none := by decide +kernel

/-! ## § 5 Abs 1 Z 1: Angehörige -/

/-- Verhältnis zwischen den Parteien nach § 5 Abs 1 Z 1. -/
inductive Verwandtschaft where
  /-- Ehegatten, eingetragene Partner, Lebensgefährten, Verwandte und Verschwägerte in gerader Linie, Geschwister und
      deren Ehegatten oder Partner, Wahl-, Stief- und Pflegekinder oder -eltern (vor ‚weiters‘ genannt). -/
  | ersteGruppe
  /-- Onkel und Tanten mit Neffen und Nichten und deren Ehegatten oder Partnern. -/
  | onkelNeffe
  /-- Alles andere, etwa Cousins oder Fremde. -/
  | sonstige
  deriving DecidableEq, Repr

/-- § 5 Abs 1 Z 1: Ist der Erwerb als Angehörigengeschäft genehmigungsfrei? `erbe`: eine Rechtserwerberin oder ein
    Rechtserwerber ist unmittelbar gesetzliche Erbin oder gesetzlicher Erbe. Für die erste Gruppe ohne diese Stellung
    sind zwei Lesarten möglich, daher `.offen`. `none` vor dem 19. Juni 2014. -/
def angehoerigenAusnahme (stichtag : Datum) (v : Verwandtschaft) (erbe : Bool) : Option Wertung :=
  if Datum.lt stichtag paragraph5Ab then none
  else some (match v with
    | .ersteGruppe => if erbe then .ja else .offen
    | .onkelNeffe => if erbe then .ja else .nein
    | .sonstige => .nein)

/-- Unmittelbare gesetzliche Erben aus dem genannten Kreis sind in jeder Lesart genehmigungsfrei. -/
theorem erbe_ist_frei (stichtag : Datum) (v : Verwandtschaft) (ht : Datum.lt stichtag paragraph5Ab = false) (h : v ≠ .sonstige) :
    angehoerigenAusnahme stichtag v true = some .ja := by
  unfold angehoerigenAusnahme
  cases v <;> simp [ht] at h ⊢

example : angehoerigenAusnahme ⟨2026, 1, 1⟩ .ersteGruppe true = some .ja := erbe_ist_frei _ _ (by decide) (by decide)
example : angehoerigenAusnahme ⟨2026, 1, 1⟩ .ersteGruppe false = some .offen := by decide
example : angehoerigenAusnahme ⟨2026, 1, 1⟩ .onkelNeffe false = some .nein := by decide
example : angehoerigenAusnahme ⟨2026, 1, 1⟩ .sonstige true = some .nein := by decide
example : angehoerigenAusnahme ⟨2014, 6, 18⟩ .onkelNeffe true = none := by decide

end AustrianLawLean.BglGVG.Erwerber

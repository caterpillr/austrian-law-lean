import AustrianLawLean.Einforstung.Gemeinsam
import AustrianLawLean.Grundlagen.Fristende

/-!
# Salzburg, S.ERG 2027: Bestand, Teilung, Übertragung und Entlastung (§§ 1 bis 6, 46 und 47)

Salzburger Einforstungsrechtegesetz 2027 (S.ERG 2027, LGBl Nr 144/2026), Gesetzesnummer `20001627`, Wortlaut aus dem RIS
(CC BY 4.0), Fassung vom 2. Jänner 2027, in Kraft ab 1. Jänner 2027 (§ 66 Abs 1: Monatserster nach der Kundmachung).

Fassung: Gesetzesnummer `20001627`, § 1 (`LSB40032197`), § 2 (`LSB40032198`), § 3 (`LSB40032199`), § 4 (`LSB40032200`),
§ 5 (`LSB40032201`), § 6 (`LSB40032202`), § 46 (`LSB40032241`), § 47 (`LSB40032242`).

Wortlaut (Auszug, wörtlich aus dem RIS):

* § 1 Abs 5: „Auf die Einforstungsrechte in den Bayerischen Saalforsten findet dieses Gesetz nur insoweit Anwendung, als die
  Salinenkonvention … nicht anderes bestimmt.“
* § 2 Abs 3: „Einforstungsrechte können nicht ersessen werden. Die Verjährung derartiger Rechte durch Nichtausübung findet nicht statt.“
* § 2 Abs 4: „Einforstungsrechte erlöschen durch gänzliche oder teilweise Vereinigung der berechtigten und der verpflichteten
  Liegenschaft in einer Hand nicht.“
* § 3 Abs 1 Satz 6: „Eine Genehmigung ist nicht erforderlich für die Abschreibung von Grundstücken oder Trennstücken, wenn keine
  Einforstungsrechte mitübertragen werden und deren Flächenausmaß weder 10.000 m² noch ein Fünftel der Gesamtfläche der berechtigten
  Liegenschaft übersteigt sowie dieser flächenmäßige Schwellenwert insgesamt durch Flächenabschreibungen während der letzten 5 Jahre
  vor der Antragstellung bei der betreffenden Liegenschaft nicht erreicht worden ist.“
* § 3 Abs 3 Satz 2: „Ein solcher Antrag ist innerhalb von 10 Jahren ab Eintragung der Teilung im Grundbuch zu stellen.“
* § 5 Abs 1 Satz 2: „Die Genehmigung ist zu versagen, wenn die Übertragung aus anderen als wirtschaftlichen Gründen angestrebt wird,
  eine unverhältnismäßige Erschwernis in der Wirtschaftsführung der oder des Verpflichteten nach sich zieht oder zu einer
  unwirtschaftlichen Rechtszersplitterung führt.“

## Rechtsprechung

Zum S.ERG 2027 (Gesetz vom 16. Dezember 2026) ist keine Rechtsprechung abgefragt. Entscheidungen zum Salzburger
Einforstungsrechtegesetz 1986 sind nicht übertragen.

## Annahmen

* Vor dem 1. Jänner 2027 antwortet keine Funktion (`none`): bis dahin gilt das Salzburger Einforstungsrechtegesetz (10000517),
  siehe `SbgSERG.Aenderungen`.
* § 3 Abs 1 Satz 6 und Abs 2: Der „flächenmäßige Schwellenwert“ wird als der kleinere der beiden Werte 10.000 m² und ein Fünftel
  gelesen; die Flächen der letzten fünf Jahre sind eine Summe ohne den laufenden Antrag (Lesart). Gegenlesart: der laufende Antrag
  zählt mit. Sie wird nicht gerechnet, sondern das Ergebnis ist offen, wenn beide Lesarten auseinandergehen.
* § 3 Abs 2 Satz 1: „10.000 m² oder ein Fünftel … nicht übersteigt“ wird wie das „weder … noch“ des Abs 1 gelesen: keine der beiden
  Grenzen ist überschritten. Übersteigt das Trennstück genau eine der beiden, ist das Ergebnis offen.

## Spannungen

**Wortlaut von § 3 Abs 1 und Abs 2.** Abs 1 sagt „weder … noch“, Abs 2 „10.000 m² oder ein Fünftel“; ob Abs 2 dieselbe Grenze meint,
sagt der Text nicht. Ist genau eine Grenze überschritten und gehen Rechte mit, ist auch offen, an welcher Grenze die früheren
Abschreibungen zu messen sind.

**Alte Teilungen.** § 66 regelt nur, was für Verfahren gilt. Ob der Anspruch des § 3 Abs 3 und seine Zehnjahresfrist für Teilungen gelten,
die vor dem 1. Jänner 2027 eingetragen wurden, sagt der Text nicht; das bisherige § 3 Abs 1 kannte weder Flächengrenze noch Frist.

## Befunde

* Nichtausübung lässt ein Einforstungsrecht nicht verjähren (`verjaehrungDurchNichtausuebung`, § 2 Abs 3).
* Die Vereinigung beider Liegenschaften in einer Hand beendet das Recht nicht (`vereinigungBeendet`, § 2 Abs 4).
* Kleine rechtefreie Trennstücke (höchstens 10.000 m² und höchstens ein Fünftel) brauchen keine Genehmigung, solange die
  Abschreibungen der letzten fünf Jahre die Schwelle nicht erreicht haben (`teilungsweg`).

## Nicht modelliert

@nicht-modelliert p1@LSB40032197/abs1: Ziele des Gesetzes; Zweck ohne eigene Rechtsfolge, in § 2 Abs 5 Z 1 als Eingabe.
@nicht-modelliert p1@LSB40032197/abs2: Begriff der Einforstungsrechte (Z 1 bis 3) als Verweis auf das Patent von 1853; der Gegenstand ist Eingabe.
@nicht-modelliert p1@LSB40032197/abs3: Ergänzungsregulierung, Regulierung oder Ablösung möglich, auch nach früheren Verfahren; kein Tatbestand mit Zahl.
@nicht-modelliert p1@LSB40032197/abs4: Begriff der Regulierungsurkunde.
@nicht-modelliert p1@LSB40032197/abs5: Vorbehalt der Salinenkonvention für die Bayerischen Saalforste; der Inhalt der Konvention ist nicht gelesen.
@nicht-modelliert p2@LSB40032198/abs1: Begründung, Änderung und Aufhebung nur nach diesem Gesetz; kein eigener Tatbestand.
@nicht-modelliert p2@LSB40032198/abs2: Bestand unabhängig vom Grundbuch.
@nicht-modelliert p3@LSB40032199/abs1/satz3: Grundbuchsperre ohne Genehmigung; Folge der Genehmigungspflicht.
@nicht-modelliert p3@LSB40032199/abs1/satz5: Parteistellung.
@nicht-modelliert p3@LSB40032199/abs2/satz2: Sechs Monate für die Bestätigung der Behörde; Entscheidungsfrist der Behörde.
@nicht-modelliert p3@LSB40032199/abs2/satz3: Grundbuchdurchführung mit der Bestätigung.
@nicht-modelliert p3@LSB40032199/abs2/satz4: Nachweisliche Kenntnisgabe an die Verpflichtete oder den Verpflichteten; keine Frist, keine Folge.
@nicht-modelliert p3@LSB40032199/abs2/satz5: Voraussetzungen der Bestätigung (Rechte bestehen, keine Zersplitterung); Behördenprüfung.
@nicht-modelliert p3@LSB40032199/abs2/satz6: Genehmigungsverfahren von Amts wegen nach Ablauf, wenn keine Bestätigung möglich ist.
@nicht-modelliert p3@LSB40032199/abs3/satz3: Parteistellung.
@nicht-modelliert p3@LSB40032199/abs4: Teilung der verpflichteten Liegenschaft: Änderung der Ausübung (Genehmigung mit Übereinkommen oder Vorschlag) oder Erklärung ohne Änderung; Verfahren und Grundbuch, keine Zahl.
@nicht-modelliert p4@LSB40032200/abs1: Gebührenvereinigung durch Übereinkommen bei wirtschaftlicher Einheit; „können“, Vereinbarung.
@nicht-modelliert p4@LSB40032200/abs2: Wiederherstellung bei Auflösung und Entscheidung der Behörde ohne Übereinkommen; Verfahren.
@nicht-modelliert p6@LSB40032202/s1: Bedingungen, Befristung oder Auflagen zur Sicherung der Deckung; Ermessen über Nebenbestimmungen.

Mutationstest (31. 12. 2026): 121 Mutanten, 113 gültig, alle getötet. Die Sätze `verjaehrung_nie`, `vereinigung_unerheblich`,
`uebertragung_willen_unerheblich` und `rang_unerheblich` haben keinen brechenden Mutanten: sie halten fest, dass ein Umstand im
Ergebnis nicht vorkommt, und ein Mutant der Rechnung ändert beide Seiten gleich.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1 bis 6, 46 und 47 S.ERG 2027 (Salzburg): Bestand, Teilung, Übertragung, Entlastung | `verjaehrung_nie`, `teilung_klein_ohne_genehmigung`

namespace AustrianLawLean.SbgSERG.Bestand

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Einforstung (ab)

/-- Beginn des S.ERG 2027 (§ 66 Abs 1: Monatserster nach der Kundmachung). -/
def beginn : Datum := ⟨2027, 1, 1⟩

/-- § 2 Abs 3 Satz 2: Durch Nichtausübung verjähren Einforstungsrechte nicht; das Ergebnis hängt nicht von den Jahren ohne Ausübung ab
(`verjaehrung_nie`). `none` vor dem 1. Jänner 2027. @key p2@LSB40032198/abs3/satz2 -/
def verjaehrungDurchNichtausuebung (stichtag : Datum) (_jahreOhneAusuebung : Nat) : Option Wertung :=
  ab beginn stichtag .nein

/-- Die Dauer der Nichtausübung ist unerheblich (§ 2 Abs 3 Satz 2). -/
theorem verjaehrung_nie (s : Datum) (a b : Nat) :
    verjaehrungDurchNichtausuebung s a = verjaehrungDurchNichtausuebung s b := rfl

example : verjaehrungDurchNichtausuebung ⟨2027, 1, 1⟩ 80 = some .nein := by decide
example : verjaehrungDurchNichtausuebung ⟨2026, 12, 31⟩ 80 = none := by decide

/-- § 2 Abs 3 Satz 1: Einforstungsrechte können nicht ersessen werden. @key p2@LSB40032198/abs3/satz1 -/
def ersitzungMoeglich (stichtag : Datum) : Option Wertung := ab beginn stichtag .nein

example : ersitzungMoeglich ⟨2030, 1, 1⟩ = some .nein := by decide
example : ersitzungMoeglich ⟨2026, 1, 1⟩ = none := by decide

/-- § 2 Abs 4: Vereinigung der Liegenschaften in einer Hand (ganz oder teilweise) beendet das Recht nicht.
@key p2@LSB40032198/abs4 -/
def vereinigungBeendet (stichtag : Datum) (_inEinerHand : Bool) : Option Wertung := ab beginn stichtag .nein

/-- Ob die Liegenschaften in einer Hand sind, ist für diese Frage unerheblich. -/
theorem vereinigung_unerheblich (s : Datum) : vereinigungBeendet s true = vereinigungBeendet s false := rfl

example : vereinigungBeendet ⟨2027, 1, 1⟩ true = some .nein := by decide

/-- § 2 Abs 5: Die Neubegründung durch Übereinkommen braucht die Genehmigung; sie „kann nur erfolgen, wenn“ (Z 1 kein Widerspruch zu den
Zielen, Z 2 keine Versagungsgründe nach § 60 Abs 2, Z 3 die Regelungen des 2. Abschnitts enthalten). Fehlt eine Voraussetzung, `nein`;
sonst `offen`, weil die drei Punkte notwendig sind und nie ein `ja` tragen. @key p2@LSB40032198/abs5 -/
def neubegruendungGenehmigung (stichtag : Datum) (widerspruchZiele versagungsgrund regelungenEnthalten : Wertung) : Option Wertung :=
  ab beginn stichtag
    (if widerspruchZiele = .ja ∨ versagungsgrund = .ja ∨ regelungenEnthalten = .nein then .nein else .offen)

example : neubegruendungGenehmigung ⟨2027, 6, 1⟩ .ja .nein .ja = some .nein := by decide
example : neubegruendungGenehmigung ⟨2027, 6, 1⟩ .nein .ja .ja = some .nein := by decide
example : neubegruendungGenehmigung ⟨2027, 6, 1⟩ .nein .nein .nein = some .nein := by decide
example : neubegruendungGenehmigung ⟨2027, 6, 1⟩ .nein .nein .ja = some .offen := by decide

/-- Versagungsgründe des § 5 Abs 1 und 3: kein Bedarf nach dem urkundlichen Verwendungszweck (andere als wirtschaftliche Gründe, Abs 3),
unverhältnismäßige Erschwernis für den Verpflichteten, unwirtschaftliche Rechtszersplitterung. -/
structure Versagungsgruende where
  keinBedarf : Wertung
  erschwernis : Wertung
  zersplitterung : Wertung
  deriving DecidableEq, Repr

/-- Liegt ein Versagungsgrund vor? `ja`, sobald einer feststeht; `nein`, wenn alle fehlen; sonst `offen`.
@key p5@LSB40032201/abs1/satz2 @key p5@LSB40032201/abs3 -/
def grundVorliegt (g : Versagungsgruende) : Wertung :=
  if g.keinBedarf = .ja ∨ g.erschwernis = .ja ∨ g.zersplitterung = .ja then .ja
  else if g.keinBedarf = .nein ∧ g.erschwernis = .nein ∧ g.zersplitterung = .nein then .nein
  else .offen

example : grundVorliegt ⟨.ja, .nein, .nein⟩ = .ja := by decide
example : grundVorliegt ⟨.nein, .ja, .offen⟩ = .ja := by decide
example : grundVorliegt ⟨.offen, .nein, .ja⟩ = .ja := by decide
example : grundVorliegt ⟨.nein, .nein, .nein⟩ = .nein := by decide
example : grundVorliegt ⟨.offen, .nein, .nein⟩ = .offen := by decide

/-- § 5 Abs 1: Übertragung auf Antrag der berechtigten Seite auf eine andere Liegenschaft: ein Versagungsgrund führt zu `nein`
(„ist zu versagen“); ohne Grund ist es `offen`, weil die Behörde genehmigen „kann“. Der Wille des Verpflichteten ist unerheblich
(„auch gegen den Willen“). @key p5@LSB40032201/abs1/satz1 -/
def uebertragungBerechtigte (stichtag : Datum) (g : Versagungsgruende) (_verpflichteterDagegen : Bool) : Option Wertung :=
  ab beginn stichtag (if grundVorliegt g = .ja then .nein else .offen)

/-- Der Widerspruch des Verpflichteten ändert das Ergebnis nicht. -/
theorem uebertragung_willen_unerheblich (s : Datum) (g : Versagungsgruende) :
    uebertragungBerechtigte s g true = uebertragungBerechtigte s g false := rfl

example : uebertragungBerechtigte ⟨2027, 2, 1⟩ ⟨.ja, .nein, .nein⟩ true = some .nein := by decide
example : uebertragungBerechtigte ⟨2027, 2, 1⟩ ⟨.nein, .nein, .nein⟩ true = some .offen := by decide

/-- § 5 Abs 2: Übertragung auf Antrag des Verpflichteten auf eine andere Liegenschaft: nur wenn diese mindestens gleiche Gewähr bietet und
weder unverhältnismäßige Erschwernis noch unverhältnismäßige Zersplitterung entsteht. Fehlt eine Bedingung, `nein`; sonst `offen` („kann“).
@key p5@LSB40032201/abs2 -/
def uebertragungVerpflichtete (stichtag : Datum) (gleicheGewaehr erschwernis zersplitterung : Wertung) : Option Wertung :=
  ab beginn stichtag
    (if gleicheGewaehr = .nein ∨ erschwernis = .ja ∨ zersplitterung = .ja then .nein else .offen)

example : uebertragungVerpflichtete ⟨2027, 2, 1⟩ .nein .nein .nein = some .nein := by decide
example : uebertragungVerpflichtete ⟨2027, 2, 1⟩ .ja .ja .nein = some .nein := by decide
example : uebertragungVerpflichtete ⟨2027, 2, 1⟩ .ja .nein .ja = some .nein := by decide
example : uebertragungVerpflichtete ⟨2027, 2, 1⟩ .ja .nein .nein = some .offen := by decide

/-- Der Weg, den die Teilung einer berechtigten Liegenschaft braucht. -/
inductive Teilungsweg where
  /-- Keine Genehmigung nötig (§ 3 Abs 1 Satz 6). -/
  | keineGenehmigung
  /-- Mitteilung an die Agrarbehörde (§ 3 Abs 2). -/
  | mitteilung
  /-- Genehmigung der Verfügung (§ 3 Abs 1 Satz 2). -/
  | genehmigung
  /-- Die Lesarten gehen auseinander. -/
  | offen
  deriving DecidableEq, Repr

/-- § 3 Abs 1 und 2: Fläche des Trennstücks, Gesamtfläche und Summe der Abschreibungen der letzten fünf Jahre in m²; `rechte`: ob
Einforstungsrechte mitübertragen werden. `none` vor 2027 oder wenn das Trennstück größer als die Liegenschaft ist. „Ein Fünftel“ wird
ganzzahlig gerechnet (`5 * flaeche ≤ gesamt`).
@key p3@LSB40032199/abs1/satz1 @key p3@LSB40032199/abs1/satz2 @key p3@LSB40032199/abs1/satz6 @key p3@LSB40032199/abs2/satz1 -/
def teilungsweg (stichtag : Datum) (rechte : Bool) (flaeche gesamt vorher : Nat) : Option Teilungsweg :=
  if flaeche ≤ gesamt then
    ab beginn stichtag
      (let klein : Bool := decide (flaeche ≤ 10000 ∧ 5 * flaeche ≤ gesamt)
       let gross : Bool := decide (10000 < flaeche ∧ gesamt < 5 * flaeche)
       let erreicht : Bool := decide (10000 ≤ vorher ∨ gesamt ≤ 5 * vorher)
       let mitAktuell : Bool := decide (10000 ≤ vorher + flaeche ∨ gesamt ≤ 5 * (vorher + flaeche))
       if klein then
         if erreicht then .genehmigung
         else if mitAktuell then .offen
         else if rechte then .mitteilung else .keineGenehmigung
       else if gross then .genehmigung
       else if rechte then
         if decide (10000 ≤ vorher ∧ gesamt ≤ 5 * vorher) then .genehmigung else .offen
       else .genehmigung)
  else none

example : teilungsweg ⟨2027, 3, 1⟩ false 5000 100000 0 = some .keineGenehmigung := by decide
example : teilungsweg ⟨2027, 3, 1⟩ true 5000 100000 0 = some .mitteilung := by decide
example : teilungsweg ⟨2027, 3, 1⟩ false 10001 100000 0 = some .genehmigung := by decide
example : teilungsweg ⟨2027, 3, 1⟩ false 20001 100000 0 = some .genehmigung := by decide
example : teilungsweg ⟨2027, 3, 1⟩ true 25000 100000 0 = some .genehmigung := by decide
/-- Genau 10.000 m² und genau ein Fünftel sind noch klein. -/
example : teilungsweg ⟨2027, 3, 1⟩ false 10000 100000 0 = some .offen := by decide
example : teilungsweg ⟨2027, 3, 1⟩ false 9999 100000 0 = some .keineGenehmigung := by decide
example : teilungsweg ⟨2027, 3, 1⟩ false 1000 5000 0 = some .offen := by decide
example : teilungsweg ⟨2027, 3, 1⟩ false 999 5000 0 = some .keineGenehmigung := by decide
/-- Die früheren Abschreibungen erreichen die Schwelle: Genehmigung. -/
example : teilungsweg ⟨2027, 3, 1⟩ false 1000 100000 10000 = some .genehmigung := by decide
example : teilungsweg ⟨2027, 3, 1⟩ true 1000 100000 10000 = some .genehmigung := by decide
/-- Ein Fünftel ist überschritten, 10.000 m² nicht (6.000 von 25.000): bei Rechten offen, ohne Rechte Genehmigung. -/
example : teilungsweg ⟨2027, 3, 1⟩ true 6000 25000 0 = some .offen := by decide
example : teilungsweg ⟨2027, 3, 1⟩ false 6000 25000 0 = some .genehmigung := by decide
example : teilungsweg ⟨2027, 3, 1⟩ false 200 100 0 = none := by decide
example : teilungsweg ⟨2026, 12, 31⟩ false 5000 100000 0 = none := by decide
/-- Grenzen der beiden Schwellen (10.000 m², ein Fünftel, frühere Abschreibungen). -/
example : teilungsweg ⟨2027, 3, 1⟩ true 10001 20000 0 = some .genehmigung := by decide
example : teilungsweg ⟨2027, 3, 1⟩ true 10000 20000 0 = some .offen := by decide
example : teilungsweg ⟨2027, 3, 1⟩ true 20000 100000 0 = some .offen := by decide
example : teilungsweg ⟨2027, 3, 1⟩ false 100 100000 9999 = some .offen := by decide
example : teilungsweg ⟨2027, 3, 1⟩ false 100 5500 1000 = some .offen := by decide
example : teilungsweg ⟨2027, 3, 1⟩ false 100 5000 1000 = some .genehmigung := by decide
example : teilungsweg ⟨2027, 3, 1⟩ true 6000 25000 10000 = some .genehmigung := by decide
/-- Genau eine Grenze überschritten, mit Rechten: nur wenn die früheren Abschreibungen beide Schwellen erreichen, steht die Genehmigung
fest; sonst bleibt offen, welche Schwelle § 3 Abs 2 meint. -/
example : teilungsweg ⟨2027, 3, 1⟩ true 6000 25000 5000 = some .offen := by decide
example : teilungsweg ⟨2027, 3, 1⟩ true 20000 100000 10000 = some .offen := by decide
example : teilungsweg ⟨2027, 3, 1⟩ true 6000 100000 20000 = some .genehmigung := by decide
/-- Grenzwerte der beiden Schwellen für die früheren Abschreibungen. -/
example : teilungsweg ⟨2027, 3, 1⟩ true 6000 25000 10000 = some .genehmigung := by decide
example : teilungsweg ⟨2027, 3, 1⟩ true 6000 25000 9999 = some .offen := by decide
example : teilungsweg ⟨2027, 3, 1⟩ true 15000 100000 20000 = some .genehmigung := by decide
example : teilungsweg ⟨2027, 3, 1⟩ true 15000 100000 19999 = some .offen := by decide

/-- Ohne mitübertragene Rechte, klein und ohne frühere Abschreibungen (auch mit dem laufenden Stück unter der Schwelle): keine Genehmigung. -/
theorem teilung_klein_ohne_genehmigung (s : Datum) (f g : Nat) (hs : Datum.le beginn s = true)
    (h1 : f < 10000) (h2 : 5 * f < g) : teilungsweg s false f g 0 = some .keineGenehmigung := by
  have hfg : f ≤ g := by omega
  have hk : f ≤ 10000 ∧ 5 * f ≤ g := by omega
  have hg : g ≠ 0 := by omega
  have ha : ¬ (10000 ≤ f ∨ g ≤ 5 * f) := by omega
  simp [teilungsweg, ab, hfg, hs, hk, hg, ha]

/-- § 3 Abs 1 Satz 4 und Abs 3 Satz 4: Die Genehmigung ist zu erteilen, wenn keiner der sinngemäß anzuwendenden Versagungsgründe des § 5
Abs 1 vorliegt. `ja` nur, wenn alle Gründe fehlen; `nein`, wenn einer feststeht. @key p3@LSB40032199/abs1/satz4 @key p3@LSB40032199/abs3/satz4 -/
def teilungsgenehmigung (stichtag : Datum) (g : Versagungsgruende) : Option Wertung :=
  ab beginn stichtag
    (match grundVorliegt g with
     | .nein => .ja
     | .ja => .nein
     | .offen => .offen)

example : teilungsgenehmigung ⟨2027, 2, 1⟩ ⟨.nein, .nein, .nein⟩ = some .ja := by decide
example : teilungsgenehmigung ⟨2027, 2, 1⟩ ⟨.nein, .nein, .ja⟩ = some .nein := by decide
example : teilungsgenehmigung ⟨2027, 2, 1⟩ ⟨.offen, .nein, .nein⟩ = some .offen := by decide

/-- § 3 Abs 3 Satz 1 und 2: Anspruch auf Übertragung eines verhältnismäßigen Teils der nicht verbücherten Rechte auf Trennstücke, die
größer als 10.000 m² sind, gegen Ersatz des gemeinen Wertes, Antrag binnen zehn Jahren ab Eintragung der Teilung. `eintragung` und
`antrag` sind Tage, `nichtVerbuechert` sagt, ob das Recht nicht verbüchert ist. Für eine vor dem 1. Jänner 2027 eingetragene Teilung
ist das Ergebnis `offen`: § 66 sagt nicht, ob der neue Anspruch und seine Frist für sie gelten. `nein` (nur dieser Anspruch; andere Wege
sind nicht geprüft) bei verbüchertem Recht, höchstens 10.000 m² oder verspätetem Antrag; sonst `ja` für den Anspruch auf die Übertragung
(ob Gründe des § 5 die Genehmigung versagen, steht in `teilungsgenehmigung`). Ob ein Fristende an einem freien Tag vorrückt, ist offen.
@key p3@LSB40032199/abs3/satz1 @key p3@LSB40032199/abs3/satz2 -/
def trennstueckAnspruch (stichtag eintragung antrag : Datum) (flaeche : Nat) (nichtVerbuechert : Wertung) : Option Wertung :=
  ab beginn stichtag
    (if Datum.lt eintragung beginn then .offen
     else if flaeche ≤ 10000 ∨ nichtVerbuechert = .nein then .nein
     else match AustrianLawLean.Grundlagen.Fristende.rechtzeitigAvgOderArt5 (Datum.plusJahre eintragung 10) antrag with
       | .nein => .nein
       | .ja => nichtVerbuechert
       | .offen => .offen)

example : trennstueckAnspruch ⟨2030, 1, 1⟩ ⟨2027, 5, 3⟩ ⟨2037, 5, 4⟩ 20000 .ja = some .ja := by decide +kernel
example : trennstueckAnspruch ⟨2030, 1, 1⟩ ⟨2027, 5, 3⟩ ⟨2037, 5, 5⟩ 20000 .ja = some .nein := by decide +kernel
example : trennstueckAnspruch ⟨2030, 1, 1⟩ ⟨2027, 5, 3⟩ ⟨2028, 1, 1⟩ 10000 .ja = some .nein := by decide +kernel
example : trennstueckAnspruch ⟨2030, 1, 1⟩ ⟨2027, 5, 3⟩ ⟨2028, 1, 1⟩ 10001 .ja = some .ja := by decide +kernel
example : trennstueckAnspruch ⟨2030, 1, 1⟩ ⟨2027, 5, 3⟩ ⟨2028, 1, 1⟩ 20000 .nein = some .nein := by decide +kernel
example : trennstueckAnspruch ⟨2030, 1, 1⟩ ⟨2027, 5, 3⟩ ⟨2028, 1, 1⟩ 20000 .offen = some .offen := by decide +kernel
/-- Fristende am 24. Dezember 2038 (Freitag): ob es vorrückt, ist offen. -/
example : trennstueckAnspruch ⟨2030, 1, 1⟩ ⟨2028, 12, 24⟩ ⟨2038, 12, 27⟩ 20000 .ja = some .offen := by decide +kernel
/-- Teilung 2010: offen, auch bei kleinen Trennstücken. Teilung am 1. Jänner 2027: neues Recht. -/
example : trennstueckAnspruch ⟨2027, 6, 1⟩ ⟨2010, 5, 3⟩ ⟨2027, 6, 1⟩ 20000 .ja = some .offen := by decide +kernel
example : trennstueckAnspruch ⟨2027, 6, 1⟩ ⟨2026, 12, 31⟩ ⟨2027, 6, 1⟩ 500 .ja = some .offen := by decide +kernel
example : trennstueckAnspruch ⟨2027, 6, 1⟩ ⟨2027, 1, 1⟩ ⟨2027, 6, 1⟩ 500 .ja = some .nein := by decide +kernel

/-- § 6: Entlastung von Grundflächen: nur wenn sie höchstens 10.000 m² sind, die Rechte aus den übrigen Grundstücken nachhaltig
gedeckt bleiben und die Rechtsausübung nicht erschwert wird. Fehlt eine Voraussetzung, `nein`; sonst `offen` („können … entlastet werden“).
@key p6@LSB40032202/t1/satz1 @key p6@LSB40032202/z1 @key p6@LSB40032202/z2 @key p6@LSB40032202/z3 -/
def entlastung (stichtag : Datum) (flaeche : Nat) (gedeckt erschwert : Wertung) : Option Wertung :=
  ab beginn stichtag (if 10000 < flaeche ∨ gedeckt = .nein ∨ erschwert = .ja then .nein else .offen)

example : entlastung ⟨2027, 2, 1⟩ 10000 .ja .nein = some .offen := by decide
example : entlastung ⟨2027, 2, 1⟩ 10001 .ja .nein = some .nein := by decide
example : entlastung ⟨2027, 2, 1⟩ 500 .nein .nein = some .nein := by decide
example : entlastung ⟨2027, 2, 1⟩ 500 .ja .ja = some .nein := by decide

/-- § 46: Löst die verpflichtete Partei Weiderechte einzelner Mitglieder einer Berechtigtengruppe durch Ankauf berechtigter Liegenschaften
oder durch behördlich genehmigte Übereinkommen ein, tritt sie in deren Rechte und Pflichten ein. Ohne diese Wege sagt der Text nichts
(`offen`). @key p46@LSB40032241/t1 -/
def verpflichteteTrittEin (stichtag : Datum) (ankauf genehmigtesUebereinkommen : Bool) : Option Wertung :=
  ab beginn stichtag (if ankauf || genehmigtesUebereinkommen then .ja else .offen)

example : verpflichteteTrittEin ⟨2027, 2, 1⟩ true false = some .ja := by decide
example : verpflichteteTrittEin ⟨2027, 2, 1⟩ false true = some .ja := by decide
example : verpflichteteTrittEin ⟨2027, 2, 1⟩ false false = some .offen := by decide

/-- § 47: Der Ersteher muss die Belastung ohne Rücksicht auf den bücherlichen Rang und ohne Anrechnung auf das Meistbot übernehmen.
`belastet` sagt, ob die Liegenschaft mit Einforstungsrechten belastet ist. @key p47@LSB40032242/t1 -/
def ersteherUebernimmt (stichtag : Datum) (belastet : Bool) (_besserRang : Bool) : Option Wertung :=
  ab beginn stichtag (if belastet then .ja else .nein)

/-- Der bücherliche Rang ist unerheblich. -/
theorem rang_unerheblich (s : Datum) (b : Bool) : ersteherUebernimmt s b true = ersteherUebernimmt s b false := rfl

example : ersteherUebernimmt ⟨2027, 2, 1⟩ true false = some .ja := by decide
example : ersteherUebernimmt ⟨2027, 2, 1⟩ false false = some .nein := by decide

end AustrianLawLean.SbgSERG.Bestand

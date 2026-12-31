import AustrianLawLean.SbgSERG.Nutzung

/-!
# Salzburg, S.ERG 2027: Ablösung in Grund und in Geld, Bewertung, Gewerbeholz (§§ 26 bis 38)

Salzburger Einforstungsrechtegesetz 2027 (S.ERG 2027, LGBl Nr 144/2026), Gesetzesnummer `20001627`, Wortlaut aus dem RIS
(CC BY 4.0), Fassung vom 2. Jänner 2027, in Kraft ab 1. Jänner 2027. Einen § 36 führt das RIS nicht.

Fassung: Gesetzesnummer `20001627`, § 26 (`LSB40032222`), § 27 (`LSB40032223`), § 28 (`LSB40032224`), § 29 (`LSB40032225`),
§ 30 (`LSB40032226`), § 31 (`LSB40032227`), § 32 (`LSB40032228`), § 33 (`LSB40032229`), § 34 (`LSB40032230`),
§ 35 (`LSB40032231`), § 37 (`LSB40032232`), § 38 (`LSB40032233`).

Wortlaut (Auszug, wörtlich aus dem RIS):

* § 26 Abs 2: „Die Ablösung ist unzulässig, wenn 1. hierdurch allgemeine Interessen der Landeskultur oder volkswirtschaftliche Interessen
  verletzt werden, 2. der ordentliche Wirtschaftsbetrieb der oder des Berechtigten oder der Hauptwirtschaftsbetrieb der oder des
  Verpflichteten gefährdet wird, 3. durch die Ablösung die Arrondierung der verpflichteten Liegenschaft zerstört oder deren
  Bewirtschaftbarkeit erschwert wird oder 4. durch die Ablösung nur für einen Teil der Berechtigten die Einforstungsrechte der übrigen
  Berechtigten beeinträchtigt werden.“
* § 30 Abs 3: „Die Zustimmung der oder des Berechtigten zur Ablösung ist erforderlich, wenn die in Geld abzugeltende Differenz den
  halben Wert der abzulösenden Einforstungsrechte übersteigt.“
* § 34 Abs 1: „ist die Ablösung solcher Rechte in Geld nur dann zulässig, wenn und insoweit“, danach Z 1 (Unfähigkeit des Grundes, mit
  Ausnahme für unverschuldete Ursachen), Z 2 (dauernde Entbehrlichkeit) und Z 3 (Übereinkommen).
* § 35 Abs 2 Satz 1: „Als Wert gilt der Jahreswert der gebührenden Nutzungen unter Zugrundelegung der im Verkehr zwischen Ortsansässigen
  üblichen Preise und Ansätze abzüglich des zur Ausübung erforderlichen Aufwandes, kapitalisiert nach einem Zinsfuß, welcher den jeweils
  herrschenden allgemeinen wirtschaftlichen Verhältnissen entspricht.“

## Rechtsprechung

Zum S.ERG 2027 ist keine Rechtsprechung abgefragt.

## Annahmen

* § 34 Abs 1: Die drei Ziffern sind Alternativen (Lesart). Der Text setzt kein „oder“; Z 3 nennt selbst die „in den Z 1 und 2 genannten
  Voraussetzungen“, was für Alternativen spricht. Vorliegen eines Grundes macht die Ablösung nicht zulässig (Verfahren, Genehmigung und
  § 26 Abs 2 bleiben); es gibt nie ein Ja.
* § 30 Abs 3: Die Differenz zählt ohne Vorzeichen; Werte sind Eingaben in Cent.

## Spannungen

**Schreibfehler im Blatt.** § 29 Abs 1 Satz 4 lautet „Nicht auf geteilte Weiderechte sind nach den Grundsätzen des § 21 Abs 3 zu
ermitteln.“ So gelesen wäre es das Gegenteil des Gemeinten; die Verweisung auf § 21 Abs 3 (Aufteilung nicht aufgeteilter Weiderechte)
spricht für „aufgeteilte“. Der Wortlaut bleibt stehen, die Lesart ist hier offengelegt.

**Wortlaut.** § 30 Abs 3 kennt nur die Zustimmung der Berechtigten; die im bisherigen Gesetz (§ 28 Abs 3 Satz 2 und Abs 4)
vorgesehene Zustimmung des Verpflichteten und zur Einlösung fehlt. § 26 Abs 2 nennt die übereinstimmende Ablehnung beider Seiten
(bisher § 24 Abs 1) nicht mehr.

## Befunde

* Vier Gründe machen die Ablösung unzulässig; liegt keiner vor, ist das noch keine Zulässigkeit (`abloesungUnzulaessig`).
* Die Ablösung in Geld ist nie allein aus den Gründen zulässig (`geld_nie_ja`).

## Nicht modelliert

@nicht-modelliert p26@LSB40032222/abs1/satz1: Aufzählung der Formen („kann … erfolgen“): Ob eine Form im Einzelfall zulässig ist, folgt aus § 26 Abs 2 und § 34; eine eigene Funktion gäbe für die Geldablösung ein `ja`, das § 34 widerspricht.
@nicht-modelliert p26@LSB40032222/abs1/satz2: Ablösungskapital im Übereinkommensweg ganz oder teilweise in Holz.
@nicht-modelliert p26@LSB40032222/abs3: Teilweise Ablösung möglich, wenn keine Gründe entgegenstehen; „können“.
@nicht-modelliert p26@LSB40032222/abs4: Ablösung in Grund ist anzustreben; Ziel.
@nicht-modelliert p27@LSB40032223/abs1/satz1: Auswahl eines nach Ertragsfähigkeit deckenden Grundstücks aus dem belasteten Besitz; Wertung.
@nicht-modelliert p27@LSB40032223/abs1/satz2: Bedachtnahme auf die Arrondierung.
@nicht-modelliert p28@LSB40032224/t1/satz1: Ablösung durch Wald nur bei gesicherter nachhaltiger Bewirtschaftung, wo die Walderhaltung oberstes Gebot ist; Wertung.
@nicht-modelliert p29@LSB40032225/abs1/satz1: Vorrang reiner Weidefläche.
@nicht-modelliert p29@LSB40032225/abs1/satz2: Waldboden zur Umwandlung nach Anhörung der Forstbehörde.
@nicht-modelliert p29@LSB40032225/abs1/satz3: Kulturzustand zur Zeit der Ablösung ohne Einfluss auf den Rechtsumfang.
@nicht-modelliert p29@LSB40032225/abs1/satz4: „Nicht auf geteilte Weiderechte“ (so der Text, gemeint ist wohl „aufgeteilte“; siehe Spannungen) nach § 21 Abs 3 (`Nutzung.weiderechtAnteil`).
@nicht-modelliert p29@LSB40032225/abs2: Urkundliches Rind als Grundlage des Futterbedarfs; Sachverständigenfrage.
@nicht-modelliert p29@LSB40032225/abs3/satz1: Umrechnung auf das Normalrind (Kuheinheit mit 500 kg Lebendgewicht); Sachverständigenfrage.
@nicht-modelliert p29@LSB40032225/abs4: Nur der bei pfleglicher Bewirtschaftung erreichbare Ertrag; Wertung.
@nicht-modelliert p29@LSB40032225/abs5: Verweis auf die technischen Vorschriften der Agrarbehörde.
@nicht-modelliert p30@LSB40032226/abs1/satz1: Feststellung der Werte; Eingaben.
@nicht-modelliert p30@LSB40032226/abs2/satz1: Bewertungskriterien; Wertung.
@nicht-modelliert p30@LSB40032226/abs2/satz2: Bewertung der Rechte nach § 35 (`abloesungswert`).
@nicht-modelliert p32@LSB40032228/abs1: Bezeichnung und Ersichtlichmachung im Gutsbestandsblatt; Grundbuch.
@nicht-modelliert p32@LSB40032228/abs2/satz1: Löschung der Bezeichnung nur mit Genehmigung; Formvorschrift.
@nicht-modelliert p33@LSB40032229/t1: Abtretung mehrfach belasteter Grundstücke in die Eigentumsverhältnisse der jeweils berechtigten Liegenschaft.
@nicht-modelliert p34@LSB40032230/abs1/z2: Begriff der dauernden Entbehrlichkeit (Wiederaufleben einer zeitgemäßen Bewirtschaftung ausgeschlossen); Prognose, ihr Ergebnis ist die Eingabe `z2` von `geldAbloesung`.
@nicht-modelliert p34@LSB40032230/abs2: Holz statt Geld im Übereinkommensweg.
@nicht-modelliert p35@LSB40032231/abs2/satz2: Wertbestimmende Kriterien neben der Ertragsfähigkeit; Wertung.
@nicht-modelliert p35@LSB40032231/abs2/satz3: Nicht aufgeteilte Weiderechte nach § 21 Abs 3 (`Nutzung.weiderechtAnteil`).
@nicht-modelliert p38@LSB40032233/abs1: Begriff des Gewerbeholzes.
@nicht-modelliert p38@LSB40032233/abs2: Freies Ermessen über Ablösung, Mittel und Ausmaß.
@nicht-modelliert p38@LSB40032233/abs3: Verringerung oder Ruhen bei Nichtausübung des Gewerbes; Ermessen auf Verlangen.

Mutationstest (31. 12. 2026): 88 Mutanten, 72 gültig, alle getötet. `differenzAb` hat keinen gültigen Mutanten (reicht nur an
`differenz` mit Stichtag weiter).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 26 bis 38 S.ERG 2027 (Salzburg): Ablösung in Grund und in Geld, Bewertung, Gewerbeholz | `geld_nie_ja`, `unzulaessig_gdw`

namespace AustrianLawLean.SbgSERG.Abloesung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Einforstung (ab Zustimmung)
open AustrianLawLean.SbgSERG.Bestand (beginn)

/-- Die vier Ausschlussgründe des § 26 Abs 2. -/
structure Ausschlussgruende where
  landeskultur : Wertung
  wirtschaftsbetrieb : Wertung
  arrondierung : Wertung
  uebrigeBeeintraechtigt : Wertung
  deriving DecidableEq, Repr

/-- § 26 Abs 2: Die Ablösung ist unzulässig (`ja`), sobald ein Grund feststeht; liegt keiner vor, `nein` (dieser Absatz steht nicht
entgegen); sonst `offen`. @key p26@LSB40032222/abs2 -/
def abloesungUnzulaessig (stichtag : Datum) (g : Ausschlussgruende) : Option Wertung :=
  ab beginn stichtag
    (if g.landeskultur = .ja ∨ g.wirtschaftsbetrieb = .ja ∨ g.arrondierung = .ja ∨ g.uebrigeBeeintraechtigt = .ja then .ja
     else if g.landeskultur = .nein ∧ g.wirtschaftsbetrieb = .nein ∧ g.arrondierung = .nein ∧ g.uebrigeBeeintraechtigt = .nein then .nein
     else .offen)

example : abloesungUnzulaessig ⟨2027, 1, 1⟩ ⟨.ja, .nein, .nein, .nein⟩ = some .ja := by decide
example : abloesungUnzulaessig ⟨2027, 1, 1⟩ ⟨.nein, .ja, .nein, .nein⟩ = some .ja := by decide
example : abloesungUnzulaessig ⟨2027, 1, 1⟩ ⟨.nein, .nein, .ja, .nein⟩ = some .ja := by decide
example : abloesungUnzulaessig ⟨2027, 1, 1⟩ ⟨.nein, .offen, .nein, .ja⟩ = some .ja := by decide
example : abloesungUnzulaessig ⟨2027, 1, 1⟩ ⟨.nein, .nein, .nein, .nein⟩ = some .nein := by decide
example : abloesungUnzulaessig ⟨2027, 1, 1⟩ ⟨.offen, .nein, .nein, .nein⟩ = some .offen := by decide
example : abloesungUnzulaessig ⟨2026, 12, 31⟩ ⟨.ja, .nein, .nein, .nein⟩ = none := by decide

/-- Der Absatz ist genau dann ein Hindernis, wenn ein Grund feststeht. -/
theorem unzulaessig_gdw (s : Datum) (g : Ausschlussgruende) (hs : Datum.le beginn s = true) :
    abloesungUnzulaessig s g = some .ja ↔
      g.landeskultur = .ja ∨ g.wirtschaftsbetrieb = .ja ∨ g.arrondierung = .ja ∨ g.uebrigeBeeintraechtigt = .ja := by
  unfold abloesungUnzulaessig ab
  simp only [hs, ↓reduceIte, Option.some.injEq]
  constructor
  · intro h
    split at h
    · assumption
    · split at h <;> cases h
  · intro h
    simp only [h, ↓reduceIte]

/-- Was bei der Ablösung zu regeln ist (§ 26 Abs 5). -/
inductive Nebenposten where
  | vorausbezugOderGuthaben
  | gegenleistung
  deriving DecidableEq, Repr

/-- § 26 Abs 5: Vorausbezüge und Guthaben werden bei der Ablösung in Geld ausgeglichen, soweit kein Übereinkommen Holz vorsieht (Satz 1);
Gegenleistungen der berechtigten Partei sind immer in Geld abzulösen (Satz 2, § 37). Ergebnis: in Geld?
@key p26@LSB40032222/abs5/satz1 @key p26@LSB40032222/abs5/satz2 -/
def ausgleichInGeld (stichtag : Datum) (posten : Nebenposten) (uebereinkommenHolz : Bool) : Option Bool :=
  ab beginn stichtag
    (match posten with
     | .vorausbezugOderGuthaben => !uebereinkommenHolz
     | .gegenleistung => true)

example : ausgleichInGeld ⟨2027, 1, 1⟩ .vorausbezugOderGuthaben false = some true := by decide
example : ausgleichInGeld ⟨2027, 1, 1⟩ .vorausbezugOderGuthaben true = some false := by decide
example : ausgleichInGeld ⟨2027, 1, 1⟩ .gegenleistung true = some true := by decide
example : ausgleichInGeld ⟨2026, 12, 31⟩ .gegenleistung true = none := by decide

/-- § 27 Abs 2: Aus dem nicht belasteten Besitz darf gegen den Willen des Verpflichteten nur ausgewählt werden, wenn kein geeignetes
belastetes Grundstück vorhanden ist. `nein` bei vorhandenem Grundstück und Widerspruch; sonst `offen`. @key p27@LSB40032223/abs2 -/
def unbelastetesGrundstueck (stichtag : Datum) (geeignetesBelastetes : Wertung) (verpflichteterStimmtZu : Bool) : Option Wertung :=
  ab beginn stichtag (if geeignetesBelastetes = .ja ∧ verpflichteterStimmtZu = false then .nein else .offen)

example : unbelastetesGrundstueck ⟨2027, 1, 1⟩ .ja false = some .nein := by decide
example : unbelastetesGrundstueck ⟨2027, 1, 1⟩ .ja true = some .offen := by decide
example : unbelastetesGrundstueck ⟨2027, 1, 1⟩ .nein false = some .offen := by decide

/-- § 28 Satz 2: Soweit Streubezugsrechte nicht durch für andere Zwecke abgetretene Waldgrundstücke gedeckt werden können, braucht ihre
Ablösung durch Abtretung von Wald die Zustimmung des Verpflichteten. @key p28@LSB40032224/t1/satz2 -/
def streuZustimmung (stichtag : Datum) (durchAndereGedeckt : Bool) : Option Zustimmung :=
  ab beginn stichtag (if durchAndereGedeckt then .nichtGeregelt else .erforderlich)

example : streuZustimmung ⟨2027, 1, 1⟩ false = some .erforderlich := by decide
example : streuZustimmung ⟨2027, 1, 1⟩ true = some .nichtGeregelt := by decide

/-- § 29 Abs 3 Satz 2: Täglicher Futterbedarf je Normalrind: die Weidegrasmenge, die als Trockenfutter 15 kg Mittelheu ergäbe. Ergebnis in
kg Mittelheu-Äquivalent für `normalrinder` und `tage`. @key p29@LSB40032225/abs3/satz2 -/
def futterbedarfHeuKg (stichtag : Datum) (normalrinder tage : Nat) : Option Nat := ab beginn stichtag (normalrinder * tage * 15)

example : futterbedarfHeuKg ⟨2027, 1, 1⟩ 2 100 = some 3000 := by decide

/-- § 30 Abs 1: Der Unterschied zwischen dem Wert der abzutretenden Grundflächen und dem der abzulösenden Rechte ist in Geld abzugelten
(Betrag ohne Vorzeichen, Cent). @key p30@LSB40032226/abs1/satz2 -/
def differenz (grundwert rechtewert : Nat) : Nat := (grundwert - rechtewert) + (rechtewert - grundwert)

/-- Die abzugeltende Differenz ab dem Beginn. -/
def differenzAb (stichtag : Datum) (grundwert rechtewert : Nat) : Option Nat := ab beginn stichtag (differenz grundwert rechtewert)

example : differenzAb ⟨2027, 1, 1⟩ 100 160 = some 60 := by decide
example : differenzAb ⟨2027, 1, 1⟩ 160 100 = some 60 := by decide

/-- § 30 Abs 1 Satz 3: Auch bei gemeinschaftlicher Ablösung leisten die Eigentümer der bisher berechtigten Liegenschaften die Geldabgeltung
direkt an den Verpflichteten. Anwendbar, wenn die Grundflächen mehr wert sind als die Rechte; sonst sagt dieser Satz nichts.
@key p30@LSB40032226/abs1/satz3 -/
def zahlerBerechtigte (stichtag : Datum) (grundwert rechtewert : Nat) : Option Wertung :=
  ab beginn stichtag (if rechtewert < grundwert then .ja else .offen)

example : zahlerBerechtigte ⟨2027, 1, 1⟩ 200 100 = some .ja := by decide
example : zahlerBerechtigte ⟨2027, 1, 1⟩ 100 200 = some .offen := by decide
example : zahlerBerechtigte ⟨2027, 1, 1⟩ 100 100 = some .offen := by decide

/-- § 30 Abs 3: Zustimmung der Berechtigten zur Ablösung: erforderlich, wenn die in Geld abzugeltende Differenz den halben Wert der
abzulösenden Rechte übersteigt. Gemeinsam mit der Steiermark (`Einforstung.zustimmungBerechtigter`). @key p30@LSB40032226/abs3 -/
def zustimmungBerechtigte (stichtag : Datum) (grundwert rechtewert : Nat) : Option Zustimmung :=
  ab beginn stichtag (AustrianLawLean.Einforstung.zustimmungBerechtigter (differenz grundwert rechtewert) rechtewert)

example : zustimmungBerechtigte ⟨2027, 1, 1⟩ 150 100 = some .nichtGeregelt := by decide
example : zustimmungBerechtigte ⟨2027, 1, 1⟩ 151 100 = some .erforderlich := by decide
example : zustimmungBerechtigte ⟨2027, 1, 1⟩ 49 100 = some .erforderlich := by decide
example : zustimmungBerechtigte ⟨2027, 1, 1⟩ 50 100 = some .nichtGeregelt := by decide
example : zustimmungBerechtigte ⟨2026, 12, 31⟩ 151 100 = none := by decide

/-- § 30 Abs 4: Ist auf dem der verpflichteten Seite verbleibenden Teil der Fläche, aus der das Ablösungsgrundstück genommen wird, keine
ordentliche Bewirtschaftung mehr möglich, kann sie die Einlösung zum Verkehrswert verlangen. `ja` in diesem Fall; sonst `offen` (der Text
sagt nicht „nur dann“). @key p30@LSB40032226/abs4 -/
def einloesungVerlangen (stichtag : Datum) (bewirtschaftbar : Wertung) : Option Wertung :=
  ab beginn stichtag (if bewirtschaftbar = .nein then .ja else .offen)

example : einloesungVerlangen ⟨2027, 1, 1⟩ .nein = some .ja := by decide
example : einloesungVerlangen ⟨2027, 1, 1⟩ .ja = some .offen := by decide
example : einloesungVerlangen ⟨2027, 1, 1⟩ .offen = some .offen := by decide
example : einloesungVerlangen ⟨2026, 12, 31⟩ .nein = none := by decide

/-- Eine Last auf dem Ablösungsgrundstück (§ 31). -/
inductive Last where
  | hypothek
  | sonstigeDinglich
  /-- Grunddienstbarkeit, die dem herrschenden Grundstück entbehrlich geworden ist. -/
  | entbehrlicheDienstbarkeit
  deriving DecidableEq, Repr

/-- Was mit der Last geschieht. -/
inductive Schicksal where
  | erlischt
  | bleibt
  | aufzuhebenOhneEntschaedigung
  deriving DecidableEq, Repr

/-- § 31: Hypotheken erlöschen am Ablösungsgrundstück, andere dingliche Lasten bleiben (bei Teilung auf das Trennstück zu übertragen);
entbehrlich gewordene Grunddienstbarkeiten sind ohne Entschädigung aufzuheben.
@key p31@LSB40032227/abs1 @key p31@LSB40032227/abs2 -/
def lastSchicksal (stichtag : Datum) (l : Last) : Option Schicksal :=
  ab beginn stichtag
    (match l with
     | .hypothek => .erlischt
     | .sonstigeDinglich => .bleibt
     | .entbehrlicheDienstbarkeit => .aufzuhebenOhneEntschaedigung)

example : lastSchicksal ⟨2027, 1, 1⟩ .hypothek = some .erlischt := by decide
example : lastSchicksal ⟨2027, 1, 1⟩ .sonstigeDinglich = some .bleibt := by decide
example : lastSchicksal ⟨2027, 1, 1⟩ .entbehrlicheDienstbarkeit = some .aufzuhebenOhneEntschaedigung := by decide
example : lastSchicksal ⟨2026, 12, 31⟩ .hypothek = none := by decide

/-- § 32 Abs 2 Satz 2 und 3: Solange die Bezeichnung nicht gelöscht ist, darf das Ablösungsgrundstück ohne Genehmigung nur zusammen mit
der ehemals berechtigten Liegenschaft veräußert werden; die Genehmigung nur bei Entbehrlichkeit oder gesichertem Ersatz.
@key p32@LSB40032228/abs2/satz2 @key p32@LSB40032228/abs2/satz3 -/
def veraeusserungOhneZusammen (stichtag : Datum) (bezeichnungGeloescht genehmigt : Bool) : Option Wertung :=
  ab beginn stichtag (if bezeichnungGeloescht then .offen else if genehmigt then .offen else .nein)

/-- Die Genehmigung der Veräußerung: `nein`, wenn weder entbehrlich noch Ersatz gesichert; sonst `offen` (Behörde). -/
def veraeusserungsgenehmigung (stichtag : Datum) (entbehrlich ersatzGesichert : Wertung) : Option Wertung :=
  ab beginn stichtag (if entbehrlich = .nein ∧ ersatzGesichert = .nein then .nein else .offen)

example : veraeusserungOhneZusammen ⟨2027, 1, 1⟩ false false = some .nein := by decide
example : veraeusserungOhneZusammen ⟨2027, 1, 1⟩ false true = some .offen := by decide
example : veraeusserungOhneZusammen ⟨2027, 1, 1⟩ true false = some .offen := by decide
example : veraeusserungsgenehmigung ⟨2027, 1, 1⟩ .nein .nein = some .nein := by decide
example : veraeusserungsgenehmigung ⟨2027, 1, 1⟩ .ja .nein = some .offen := by decide

/-- § 34 Abs 1 Z 1: Unfähigkeit des belasteten Grundes, die Bezüge zu decken, und ein unzulässiges oder wesentlich erschwerendes
Ersatzgrundstück; beruht die Unfähigkeit ausschließlich auf unverschuldeten Ursachen (etwa Elementarereignissen), kann die Ablösung nicht
begehrt werden. @key p34@LSB40032230/abs1/z1 -/
def grundEins (ausserstande ersatzUnzulaessig erschwernis nurUnverschuldet : Wertung) : Wertung :=
  if ausserstande = .nein ∨ (ersatzUnzulaessig = .nein ∧ erschwernis = .nein) ∨ nurUnverschuldet = .ja then .nein
  else if ausserstande = .ja ∧ (ersatzUnzulaessig = .ja ∨ erschwernis = .ja) ∧ nurUnverschuldet = .nein then .ja
  else .offen

example : grundEins .ja .ja .nein .nein = .ja := by decide
example : grundEins .ja .nein .ja .nein = .ja := by decide
example : grundEins .ja .ja .nein .ja = .nein := by decide
example : grundEins .nein .ja .ja .nein = .nein := by decide
example : grundEins .ja .nein .nein .nein = .nein := by decide
example : grundEins .ja .ja .nein .offen = .offen := by decide

/-- § 34 Abs 1: Ablösung in Geld nur, wenn nicht schon § 26 Abs 2 entgegensteht und wenn Z 1, Z 2 oder Z 3 (Übereinkommen) erfüllt ist.
`nein`, wenn § 26 Abs 2 entgegensteht oder alle drei Gründe fehlen; sonst `offen` (nie `ja`). „Insoweit“ (Teilablösung) wird nicht
gerechnet. @key p34@LSB40032230/abs1/satz1 @key p34@LSB40032230/abs1/z3 -/
def geldAbloesung (stichtag : Datum) (unzulaessig : Wertung) (z1 z2 z3 : Wertung) : Option Wertung :=
  ab beginn stichtag
    (if unzulaessig = .ja then .nein else AustrianLawLean.Einforstung.zulaessigkeitInGeld z1 z2 z3)

/-- Aus den Gründen folgt nie die Zulässigkeit. -/
theorem geld_nie_ja (s : Datum) (u a b c : Wertung) : geldAbloesung s u a b c ≠ some .ja := by
  unfold geldAbloesung ab
  split
  · intro h
    have h' := Option.some.inj h
    split at h'
    · cases h'
    · exact AustrianLawLean.Einforstung.zulaessigkeit_nie_ja a b c h'
  · intro h
    cases h

example : geldAbloesung ⟨2027, 1, 1⟩ .nein .nein .nein .nein = some .nein := by decide
example : geldAbloesung ⟨2027, 1, 1⟩ .nein .ja .nein .nein = some .offen := by decide
example : geldAbloesung ⟨2027, 1, 1⟩ .nein .nein .nein .ja = some .offen := by decide
example : geldAbloesung ⟨2027, 1, 1⟩ .ja .ja .ja .ja = some .nein := by decide
example : geldAbloesung ⟨2027, 1, 1⟩ .offen .nein .nein .nein = some .nein := by decide
example : geldAbloesung ⟨2026, 12, 31⟩ .nein .nein .nein .nein = none := by decide

/-- § 35 Abs 1: Der Ablösungsgegenwert wird zuerst durch Übereinkommen festgelegt, sonst nach dem Wert des Rechtes (Abs 2: Jahreswert
abzüglich Aufwand, kapitalisiert). `none`, wenn ein Übereinkommen vorliegt, der Aufwand den Jahreswert übersteigt oder die Division
nicht aufgeht. @key p35@LSB40032231/abs1/satz1 @key p35@LSB40032231/abs1/satz2 @key p35@LSB40032231/abs2/satz1 -/
def abloesungswert (stichtag : Datum) (uebereinkommen : Bool) (jahreswert aufwand zinsZehntel : Nat) : Option Nat :=
  if uebereinkommen = false ∧ aufwand ≤ jahreswert then
    match ab beginn stichtag (jahreswert - aufwand) with
    | some v => AustrianLawLean.Einforstung.kapital v zinsZehntel
    | none => none
  else none

example : abloesungswert ⟨2027, 1, 1⟩ false 1000 200 40 = some 20000 := by decide
example : abloesungswert ⟨2027, 1, 1⟩ false 200 200 40 = some 0 := by decide
example : abloesungswert ⟨2027, 1, 1⟩ false 100 200 40 = none := by decide
example : abloesungswert ⟨2027, 1, 1⟩ true 1000 200 40 = none := by decide
example : abloesungswert ⟨2027, 1, 1⟩ false 1 0 30 = none := by decide

/-- § 37: Gegenleistungen sind bei Ablösung immer in Geld abzulösen, Jahresbetrag (unter Berücksichtigung des § 13) kapitalisiert.
@key p37@LSB40032232/t1 -/
def gegenleistungAbloesung (stichtag : Datum) (kreuzer zinsZehntel : Nat) : Option Nat :=
  AustrianLawLean.SbgSERG.Nutzung.gegenleistungKapital stichtag kreuzer zinsZehntel

example : gegenleistungAbloesung ⟨2027, 1, 1⟩ 5 40 = some 2000 := by decide

/-- § 38 Abs 4: Ist das Gewerbeholz urkundlich nicht ziffernmäßig festgesetzt, gilt die Menge über dem Haus- und Gutsbedarf einer
landwirtschaftlichen Liegenschaft gleicher Größe und Lage zur Zeit der Urkunde. Beträge in Festmetern; `none`, wenn ziffernmäßig
festgesetzt. @key p38@LSB40032233/abs4/satz1 @key p38@LSB40032233/abs4/satz2 -/
def gewerbeholz (stichtag : Datum) (ziffernmaessig : Bool) (bezug hausbedarf : Nat) : Option Nat :=
  if ziffernmaessig then none else ab beginn stichtag (bezug - hausbedarf)

example : gewerbeholz ⟨2027, 1, 1⟩ false 100 40 = some 60 := by decide
example : gewerbeholz ⟨2027, 1, 1⟩ false 30 40 = some 0 := by decide
example : gewerbeholz ⟨2027, 1, 1⟩ true 100 40 = none := by decide

end AustrianLawLean.SbgSERG.Abloesung

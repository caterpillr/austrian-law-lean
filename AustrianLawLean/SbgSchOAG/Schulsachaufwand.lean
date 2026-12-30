import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Salzburger Schulorganisations-Ausführungsgesetz 1995: Schulsachaufwand bei sprengelfremdem Besuch und Wohnsitzwechsel (§ 40a, § 40b)

Keine Rechtsauskunft. Siehe README.

Fassung: § 40a (`LSB40019726`) und § 40b (`LSB40019727`), Gesetzesnummer `10000901`, beide in Kraft seit 1. September 2017, ohne
frühere Fassung im RIS-Index. Wortlaut aus dem RIS, Stand 2026-12-30. Die Funktionen mit einem Stichtag geben vor dem 1. September
2017 `none`.

Modelliert: § 40a Abs 1 und 2 (Anspruch auf Schulsachaufwand bei einem nach § 35a aufgenommenen Kind), § 40b Abs 1 (Beitrag der neuen
Wohnsitzgemeinde nach einem Wohnsitzwechsel nach der Aufnahme).

Nicht modelliert: § 40b Abs 2 (aliquote Beiträge bei einem Wechsel während eines laufenden Schuljahres). Der Text nennt keinen Maßstab
(Tage, Monate, Schulwochen, Ferien). § 36 bis § 40 (Höhe und Verteilung der Beiträge), § 41 bis § 43 (Gastschulbeiträge, Verrechnung,
Vereinbarungen). Eine nach § 43 genehmigte Vereinbarung der Gemeinden kann von §§ 37 bis 42 abweichen; die Funktionen nehmen an,
dass es keine gibt. Die Höhe des Beitrags ist nicht Gegenstand dieser Datei.

## Lesarten (nicht im Wortlaut entschieden)

* **„Grundsätzlich keinen Anspruch“ (§ 40a Abs 1).** `nein` heißt: die Ausnahmen des Abs 2 treffen nicht zu, also gibt § 40a keinen
  Anspruch. Ob ein anderer Anspruch besteht, sagt die Funktion nicht.
* **Der Fall ist nur für Kinder nach § 35a geregelt.** Für andere Kinder schweigt § 40a; das Ergebnis ist `none`, nicht `nein`.
* **Die Ausnahmen verlangen den Besuch außerhalb des Sprengels.** Abs 2 Z 1 und Z 2 nennen „eine außerhalb des eigenen Schulsprengels
  liegende allgemeine Schule“ und „deshalb“; das sind Eingaben (`besuchtAusserhalb`), die mit dem Tatbestand verbunden werden.
* **Wohnsitzwechsel nur nach der Aufnahme.** § 40b Abs 1 erfasst den Wechsel „nach der Aufnahme“. Ein Wechsel davor schweigt; das
  Ergebnis ist `none`.
* **„Wohnsitz“ als Hauptwohnsitz (Analogie).** Der VwGH (18. 4. 2012, 2009/10/0079, Volltext gelesen) versteht den Begriff „Wohnsitz“ im
  Salzburger Gesetz als Hauptwohnsitz, für die Fassung 2007 von § 35 und § 41. Dass § 40b denselben Begriff so meint, ist eine Analogie und
  als solche gekennzeichnet.
* **`some false` bei § 40b.** Ein Kind, für das § 40b gilt, ohne Wechsel: der Beitrag nach Abs 1 wird nicht ausgelöst. Das liest das
  Modell aus dem Wort „wenn“ als Bedingung (Umkehrschluss, Lesart).
* **Wechsel in eine andere Gemeinde.** § 40b Abs 1 nennt die ‚neue Wohnsitzgemeinde‘. Die Eingabe `wechsel` meint deshalb einen Wechsel
  des Wohnsitzes in eine andere Gemeinde; ein Umzug innerhalb derselben Gemeinde ist nicht gemeint.

## Geltungsbeginn

Fassung ab 1. September 2017. Vor diesem Tag `none`.

## Befunde

* **Der Ausschluss nach § 40a Abs 2 Z 2 ist die Ausschließung nach § 49 Abs 1 SchUG, keine Wahl der Eltern.** Die Funktion trägt ihn als
  Tatsache (ausgewiesen, das steht schon im Text).
* **Ohne Ausnahme gibt § 40a keinen Anspruch gegenüber der Wohnsitzgemeinde, vorbehaltlich § 40b.** Wechselt ein nach § 35a aufgenommenes
  Kind nach der Aufnahme den Wohnsitz, hat nach § 40b Abs 1 die neue Wohnsitzgemeinde Beiträge zu leisten. Die übrigen Ansprüche der
  Schulerhalter sind nicht geprüft.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt): § 40a Abs 1 sagt, für die nach § 35a aufgenommenen Schüler bestehe
grundsätzlich kein Anspruch auf Schulsachaufwand; § 40b Abs 1 verpflichtet bei einem Wohnsitzwechsel auch für solche Kinder die neue
Wohnsitzgemeinde. Wie beide zueinander stehen, sagt der Text nicht. Das Modell beantwortet sie getrennt: `anspruch40a` nur für § 40a,
`beitragNeueGemeinde` nur für § 40b.

## Rechtsprechung

Suche im RIS am 30. Dezember 2026 (Normsuche nach dem Gesetz): keine Entscheidung zu § 40a oder § 40b gefunden. VwGH 18. April 2012,
2009/10/0079, versteht »Wohnsitz« im Salzburger Gesetz als Hauptwohnsitz (zu § 35 und § 41 der damaligen Fassung; siehe Lesarten). Das
Modell trägt keinen Rechtssatz zu § 40a oder § 40b.

-/

-- Modultabelle: §§ 40a, 40b Salzburger Schulorganisations-Ausführungsgesetz 1995 (Schulsachaufwand, Wohnsitzwechsel) | `anspruch_ohne_a35a_nicht_geregelt`, `beitrag_vor_aufnahme_nicht_geregelt`

namespace AustrianLawLean.SbgSchOAG.Schulsachaufwand

open AustrianLawLean.Grundlagen

/-- Beginn der Fassung von § 40a und § 40b (1. September 2017). -/
def fassungBeginn : Datum := ⟨2017, 9, 1⟩

/-- Gilt die modellierte Fassung am Stichtag? -/
def inFassung (stichtag : Datum) : Bool := Datum.le fassungBeginn stichtag

/-- § 40a Abs 1 und 2: Anspruch auf Schulsachaufwand gegenüber der Wohnsitzgemeinde für ein nach § 35a aufgenommenes Kind.
`nachA35a` ist die Eingabe, dass das Kind nach § 35a aufgenommen wurde; sonst regelt § 40a nichts (`none`). Ausnahme Z 1: ein
festgestellter sonderpädagogischer Förderbedarf (`foerderbedarf`), der Besuch einer allgemeinen Schule außerhalb des Sprengels
(`besuchtAusserhalb`) und die Wertung „nicht in gleicher Weise“ am eigenen Sprengel (`foerderungNichtGleich`). Ausnahme Z 2: ein Ausschluss
nach § 49 Abs 1 SchUG (`ausschlussSchulUG`) und der Besuch außerhalb des Sprengels. Ergebnis `ja`, wenn eine Ausnahme feststeht;
`nein`, wenn keine vorliegt; sonst `offen`.
    @key 10000901/p40a/abs1 @key 10000901/p40a/abs2/satz1 @key 10000901/p40a/abs2/z1 @key 10000901/p40a/abs2/z2 -/
def anspruch40a (nachA35a foerderbedarf besuchtAusserhalb ausschlussSchulUG : Bool)
    (foerderungNichtGleich : Wertung.Wertung) : Option Wertung.Wertung :=
  if !nachA35a then none
  else
    let z1 := Wertung.Wertung.und (Wertung.Wertung.ofBool (foerderbedarf && besuchtAusserhalb)) foerderungNichtGleich
    let z2 := Wertung.Wertung.ofBool (ausschlussSchulUG && besuchtAusserhalb)
    some (Wertung.Wertung.oder z1 z2)

/-- § 40b Abs 1: die neue Wohnsitzgemeinde leistet Beiträge, wenn ein dem Sprengel angehöriges oder nach § 35a aufgenommenes Kind
nach der Aufnahme den Wohnsitz wechselt. Für andere Kinder oder einen Wechsel vor der Aufnahme schweigt der Text (`none`).
Sonst `some wechsel`.
    @key 10000901/p40b/abs1 -/
def beitragNeueGemeinde (angehoerigOderA35a nachAufnahme wechsel : Bool) : Option Bool :=
  if !(angehoerigOderA35a && nachAufnahme) then none
  else some wechsel

/-- Der Anspruch nach § 40a am Stichtag: vor dem 1. September 2017 `none`. -/
def anspruch40aAm (stichtag : Datum) (nachA35a foerderbedarf besuchtAusserhalb ausschlussSchulUG : Bool)
    (foerderungNichtGleich : Wertung.Wertung) : Option (Option Wertung.Wertung) :=
  if inFassung stichtag then some (anspruch40a nachA35a foerderbedarf besuchtAusserhalb ausschlussSchulUG foerderungNichtGleich)
  else none

/-! ## Sätze -/

/-- Ein nach § 35a aufgenommenes Kind, das nach § 49 SchUG ausgeschlossen war und eine allgemeine Schule außerhalb des
Sprengels besucht, hat nach § 40a Abs 2 Z 2 einen Anspruch. -/
theorem anspruch_beispiel_ausschluss :
    anspruch40a true false true true .nein = some .ja := by
  decide

/-- Ohne Ausnahme und mit Aufnahme nach § 35a: kein Anspruch aus § 40a (`nein`). -/
theorem anspruch_beispiel_ohne_ausnahme :
    anspruch40a true false true false .nein = some .nein := by
  decide

/-- Ausschluss ohne Besuch außerhalb des Sprengels: die Ausnahme trifft nicht zu (`nein`). -/
theorem anspruch_ausschluss_ohne_besuch_ausserhalb :
    anspruch40a true false false true .nein = some .nein := by
  decide

/-- Für ein Kind ohne Aufnahme nach § 35a regelt § 40a nichts (`none`), egal welche Ausnahme vorliegt. -/
theorem anspruch_ohne_a35a_nicht_geregelt (w : Wertung.Wertung) (b c d : Bool) :
    anspruch40a false b c d w = none := by
  simp [anspruch40a]

/-- Ein Wechsel nach der Aufnahme löst die Beitragspflicht der neuen Wohnsitzgemeinde aus, bei Kindern dem Sprengel
angehörig oder nach § 35a aufgenommen. -/
theorem beitrag_beispiel_nach_aufnahme :
    beitragNeueGemeinde true true true = some true := by
  decide

/-- Ein Wechsel vor der Aufnahme schweigt der Text: `none`, nicht `false`. -/
theorem beitrag_vor_aufnahme_nicht_geregelt (a w : Bool) :
    beitragNeueGemeinde a false w = none := by
  simp [beitragNeueGemeinde]

/-! Stellen ohne eigenes Modell:

@nicht-modelliert 10000901/p40a/abs3: Verweis auf §§ 36 bis 40 für die Höhe und das Verfahren, hier nicht gerechnet.
@nicht-modelliert 10000901/p40b/abs2: Verweis auf §§ 36 bis 40 mit anteiliger Berechnung, hier nicht gerechnet.
-/

end AustrianLawLean.SbgSchOAG.Schulsachaufwand

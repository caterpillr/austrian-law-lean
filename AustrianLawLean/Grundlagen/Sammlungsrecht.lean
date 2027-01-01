import AustrianLawLean.Grundlagen.Bundesland
import AustrianLawLean.Grundlagen.DatumZurueck
import AustrianLawLean.Grundlagen.Fristende

/-!
# Gemeinsame Bausteine der Sammlungsgesetze der Länder: Erteilungsausgang, Stichtag, Monatsfrist vor Beginn, Aufruf im Netz

Keine Rechtsauskunft. Siehe README.

Dieses Modul enthält keine Gesetzeszitate; die Fundstellen stehen im Kopf der sechs Module `StmkSG`, `SbgSG`, `TirSG`, `KtnSG`,
`WrSG` und `VbgSG` (jeweils `Sammlung`). Es legt fest, was die sechs Module gleich machen:

* **Erteilung:** `zuErteilen` nur, wo der Text ‚ist zu erteilen‘ anordnet (Tirol, Kärnten). Wo er nur eine notwendige Bedingung
  oder ein ‚kann‘ nennt (Steiermark, Wien, Vorarlberg) oder Ermessen (Salzburg), heißt der Ausgang `voraussetzungenErfuellt`.
* **Stichtag:** Vor dem Geltungsbeginn der verwendeten Fassungen gibt es keine Antwort (`none`). Rückwärts gerechnete Fristen
  antworten außerdem erst, wenn die Sammlung ab dem Jahr 2001 beginnt und die Handlung ab dem Jahr 2000 liegt: `Datum.toTag`
  zählt Tage erst ab dem 1. 1. 2000 (`abGeltungFrist`).
* **Monatsfrist vor Beginn:** ‚spätestens n Monate vor‘, zurückberechnet. Lesart: derselbe Tag des Monats, fehlt er, der letzte Tag
  des Monats (§ 32 Abs 2 AVG, rückwärts gelesen). Das Ansuchen geht an eine Behörde: Fällt der Tag auf einen Samstag, Sonntag,
  Feiertag, Karfreitag oder 24. Dezember, ist zwischen ihm und dem letzten nicht freien Tag davor offen
  (`Fristfunktion.rueckwaertsBehoerde`, § 33 Abs 2 AVG spiegelbildlich als Lesart, Issue #1312). Ist der Beginn ein Monatsletzter, ist auch offen, ob bis zum Monatsletzten des Zielmonats
  gezählt werden darf (Gegenlesart ‚Monatsletzter zu Monatsletzter‘).
* **Aufruf im Netz:** Kärnten und Wien sagen es im Text. In Oberösterreich folgt es aus dem Begriff: nur Haus- und Straßensammlungen mit
  persönlicher Aufforderung sind Sammlungen (`OoeSammlG.Sammlung`, § 1 Abs 1). Die anderen sagen es nicht.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: gemeinsame Bausteine der Sammlungsgesetze der Länder (Erteilungsausgang, Stichtag, Monatsfrist vor Beginn) | `monatsfristRueckwaerts_beispiele`

namespace AustrianLawLean.Grundlagen.Sammlungsrecht

open AustrianLawLean.Grundlagen (Datum Bundesland)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.Grundlagen.WertungSchnittstelle
open AustrianLawLean.Grundlagen.DatumZurueck (monateZurueck)

/-- Keine Antwort für einen Tag vor dem Geltungsbeginn `beginn`. -/
def abGeltung {α : Type} (beginn tag : Datum) (x : α) : Option α :=
  if Datum.lt tag beginn then none else some x

/-- Wie `abGeltung` für eine vom Beginn `beginn` zurückgerechnete Frist mit der Handlung am Tag `handlung`: keine Antwort, solange
    der Beginn, das Fristende oder die Handlung vor dem 1. 1. 2000 liegt (dafür sind die freien Tage nicht belegt). -/
def abGeltungFrist {α : Type} (geltung beginn handlung : Datum) (x : α) : Option α :=
  if beginn.jahr < 2001 || handlung.jahr < 2000 then none else abGeltung geltung handlung x

/-- Ausgang der Frage nach der Erteilung einer Sammlungsbewilligung. -/
inductive Erteilungsausgang where
  /-- Die Bewilligung ist zu erteilen. -/
  | zuErteilen
  /-- Die Voraussetzungen sind erfüllt; der Text verpflichtet nicht zur Erteilung. -/
  | voraussetzungenErfuellt
  /-- Die Bewilligung darf nicht erteilt werden. -/
  | zuVersagen
  /-- Eine Wertung oder eine Frage des Textes ist offen. -/
  | offen
  deriving DecidableEq, Repr

instance : Verfeinerbar Erteilungsausgang := Verfeinerbar.flach Erteilungsausgang.offen

/-- Das Ergebnis der Voraussetzungen `w` als Erteilungsausgang; `beiErfuellt` ist `zuErteilen` oder `voraussetzungenErfuellt`. -/
def Erteilungsausgang.aus (beiErfuellt : Erteilungsausgang) (w : Wertung) : Erteilungsausgang :=
  match w with
  | .ja => beiErfuellt
  | .nein => .zuVersagen
  | .offen => .offen

/-- Entscheidet man eine offene Wertung, verfeinert sich der Ausgang. -/
theorem erteilungsausgang_monoton (a : Erteilungsausgang) : Monoton (Erteilungsausgang.aus a) := by
  intro v w h
  cases v <;> cases w <;> cases a <;>
    simp_all [Verfeinerbar.Verfeinert, Erteilungsausgang.aus, Wertung.Verfeinert]

/-- ‚spätestens `n` Monate vor `beginn`‘, zurückberechnet (Lesarten im Kopf). -/
def monatsfristRueckwaerts (beginn : Datum) (n : Nat) : Ende :=
  let z := monateZurueck beginn n
  let spaet : Datum :=
    if beginn.tag = Datum.tageImMonat beginn.jahr beginn.monat then ⟨z.jahr, z.monat, Datum.tageImMonat z.jahr z.monat⟩ else z
  Ende.aus (Fristfunktion.rueckwaertsBehoerde.ende (argKalender .offen) z.toTag).frueh spaet.toTag

/-- Grenzfälle: ein Werktag; ein rechnerischer Sonntag (bis zum Freitag sicher); ein Beginn am Monatsletzten (bis zum
    Monatsletzten des Zielmonats offen); am 24. Dezember und am Karfreitag als rechnerischem Tag offen. -/
theorem monatsfristRueckwaerts_beispiele :
    monatsfristRueckwaerts ⟨2027, 6, 15⟩ 2 = .am (Datum.toTag ⟨2027, 4, 15⟩) ∧
    monatsfristRueckwaerts ⟨2027, 4, 29⟩ 2 = .offen (Datum.toTag ⟨2027, 2, 26⟩) (Datum.toTag ⟨2027, 2, 28⟩) ∧
    monatsfristRueckwaerts ⟨2027, 2, 28⟩ 2 = .offen (Datum.toTag ⟨2026, 12, 28⟩) (Datum.toTag ⟨2026, 12, 31⟩) ∧
    monatsfristRueckwaerts ⟨2027, 2, 24⟩ 2 = .offen (Datum.toTag ⟨2026, 12, 23⟩) (Datum.toTag ⟨2026, 12, 24⟩) ∧
    monatsfristRueckwaerts ⟨2027, 5, 26⟩ 2 = .offen (Datum.toTag ⟨2027, 3, 25⟩) (Datum.toTag ⟨2027, 3, 26⟩) := by
  decide

/-- Ist ein Spendenaufruf im Internet (mit Kontonummer) von der Bewilligung ausgenommen? Kärnten und Wien: ja nach dem Text.
    Oberösterreich: ja, weil ein solcher Aufruf keine Sammlung nach § 1 Abs 1 Oö. Sammlungsgesetz ist (persönliche Aufforderung im Umhergehen
    von Haus zu Haus oder an allgemein zugänglichen Orten von Person zu Person).
    Steiermark, Salzburg, Tirol und Vorarlberg nennen Versand, Presse oder Rundfunk, aber kein Internet: offen. `none` für Länder
    ohne Modul. -/
def netzaufrufBewilligungsfrei : Bundesland → Option Wertung
  | .kaernten => some .ja
  | .wien => some .ja
  | .steiermark => some .offen
  | .salzburg => some .offen
  | .tirol => some .offen
  | .vorarlberg => some .offen
  | .burgenland => none
  | .niederoesterreich => none
  | .oberoesterreich => some .ja

/-- Grenzfälle: am Tag des Geltungsbeginns gibt es eine Antwort, am Vortag nicht; eine verneinte Voraussetzung versagt. -/
theorem sammlungsrecht_stichtag_und_ausgang :
    abGeltung ⟨2014, 1, 1⟩ ⟨2014, 1, 1⟩ true = some true ∧ abGeltung ⟨2014, 1, 1⟩ ⟨2013, 12, 31⟩ true = none ∧
    abGeltungFrist ⟨1977, 10, 1⟩ ⟨2001, 1, 1⟩ ⟨2000, 1, 1⟩ true = some true ∧
    abGeltungFrist ⟨1977, 10, 1⟩ ⟨2000, 12, 31⟩ ⟨2000, 1, 1⟩ true = none ∧
    abGeltungFrist ⟨1977, 10, 1⟩ ⟨2001, 1, 1⟩ ⟨1999, 12, 31⟩ true = none ∧
    abGeltungFrist ⟨2014, 1, 1⟩ ⟨2014, 6, 1⟩ ⟨2013, 12, 31⟩ true = none ∧
    Erteilungsausgang.aus .zuErteilen .ja = .zuErteilen ∧ Erteilungsausgang.aus .zuErteilen .nein = .zuVersagen ∧
    Erteilungsausgang.aus .voraussetzungenErfuellt .offen = .offen := by
  decide

/-- Kärnten und Wien regeln den Aufruf im Netz im Wortlaut, in Oberösterreich fällt er nicht unter den Begriff; in vier Ländern ist er offen. -/
theorem sammlung_netzaufruf_je_land :
    netzaufrufBewilligungsfrei .kaernten = some .ja ∧ netzaufrufBewilligungsfrei .wien = some .ja ∧
    netzaufrufBewilligungsfrei .steiermark = some .offen ∧ netzaufrufBewilligungsfrei .salzburg = some .offen ∧
    netzaufrufBewilligungsfrei .tirol = some .offen ∧ netzaufrufBewilligungsfrei .vorarlberg = some .offen ∧
    netzaufrufBewilligungsfrei .oberoesterreich = some .ja ∧
    netzaufrufBewilligungsfrei .burgenland = none ∧ netzaufrufBewilligungsfrei .niederoesterreich = none := by
  decide

end AustrianLawLean.Grundlagen.Sammlungsrecht

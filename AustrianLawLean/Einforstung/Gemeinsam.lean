import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Einforstungsrechte: Zustimmung, Zulässigkeit und Kapital (Steiermark und Salzburg)

Baustein für `StmkEinfG/Ablosung.lean` (Steiermärkisches Einforstungs-Landesgesetz 1983, Gesetzesnummer 20000917) und die Module unter
`SbgSERG` (Salzburger Einforstungsrechtegesetz 2027, LGBl Nr 144/2026, ab 1. Jänner 2027; es ersetzt das Salzburger
Einforstungsrechtegesetz, Gesetzesnummer 10000517, auch für noch nicht abgeschlossene Verfahren, § 66). Drei Regeln stehen in diesen
Gesetzen fast gleich:

* **Zustimmung zur Ablösung** (S.ERG 2027 § 30 Abs 3; Stmk § 30 Abs 4; bisher Sbg § 28 Abs 3): Der Berechtigte muss zustimmen, wenn die in Geld zu
  entschädigende Differenz den halben Wert des Nutzungsrechtes übersteigt; der Verpflichtete (Steiermark und bisher Salzburg, nicht mehr
  nach S.ERG 2027), wenn der Wert der abzutretenden Grundflächen das Zweifache des Wertes der abzulösenden Nutzungsrechte übersteigt. Die Beträge sind in Cent, der Vergleich ist
  ohne Rundung (`2 * differenz > wert`).
* **Zulässigkeit der Ablösung in Geld** (S.ERG 2027 § 34 Abs 1; Stmk § 34; bisher Sbg § 32 Abs 1): „nur dann zulässig, wenn und insoweit“ drei Gründe
  vorliegen. Das sind notwendige Bedingungen: Ihr Vorliegen macht die Ablösung nicht zulässig (Genehmigung, Zustimmung und
  Verfahren bleiben), also gibt es hier nie ein „ja“.
  **Lesart:** Die drei Punkte sind Alternativen (einer genügt). Der bisherige Salzburger Text setzt vor Punkt 3 ein „oder“; der
  Steiermark-Text und § 34 S.ERG 2027 haben kein „oder“. Die Lesart wird übernommen und ist damit nicht aus dem Wortlaut allein
  belegt.
* **Kapitalisierung eines Jahresbetrags** (S.ERG 2027 § 13 Satz 3 und § 35 Abs 2, Stmk § 37): Der Jahresbetrag wird mit einem Zinsfuß
  kapitalisiert. Der Zinsfuß steht nicht im Gesetz und ist deshalb eine Eingabe. Geht die Division nicht auf, nennt der Text keine
  Rundung: das Ergebnis ist `none`.

Nicht gemeinsam sind der Umrechnungsfaktor Kreuzer/Cent (Salzburg ab 2027 16 Cent, bisher 9 Cent, Steiermark 2 Cent) und die Brennholzschlüssel; sie stehen
in den Gesetzesmodulen.

## Geltungsbeginn

Der Baustein selbst hat kein Datum. Die Gesetzesmodule legen den Geltungsbeginn ihrer Fassung fest (`modellBeginn…`) und geben
ihn in der Form `if Datum.le beginn stichtag` ab (`ab` ist das Muster dafür): vor diesem Tag antwortet das Modul nicht (`none`), statt mit der heutigen Regel zu rechnen. Die Gesetzesmodule führen diese Prüfung selbst aus.

Dieser Baustein trägt keine Stellenschlüssel: Sie stehen in den Ländermodulen, die ihn verwenden.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Einforstung

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Ein Ergebnis nur für Stichtage ab dem Geltungsbeginn der Fassung (`beginn`); davor `none` (Fassung nicht geprüft). -/
def ab {α : Type} (beginn stichtag : AustrianLawLean.Grundlagen.Datum) (wert : α) : Option α :=
  if AustrianLawLean.Grundlagen.Datum.le beginn stichtag then some wert else none

/-- Ergebnis der Frage, ob ein Satz eine Zustimmung anordnet. `erforderlich` nur, wenn der Satz sie ausdrücklich verlangt;
`nichtGeregelt` heißt: dieser Satz ordnet sie für den Fall nicht an. Das ist kein „nein“: andere Vorschriften können sie verlangen. -/
inductive Zustimmung where
  | erforderlich
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- Zustimmung des Berechtigten zur Ablösung (S.ERG 2027 § 30 Abs 3; Stmk § 30 Abs 4 erster Satz): erforderlich, wenn die in
Geld zu entschädigende Differenz den halben Wert des Nutzungsrechtes übersteigt. Beträge in Cent; `wert < 2 * differenz` ist
‚mehr als der halbe Wert‘ ohne Rundung. -/
def zustimmungBerechtigter (differenz wert : Nat) : Zustimmung :=
  if wert < 2 * differenz then .erforderlich else .nichtGeregelt

/-- Zustimmung des Verpflichteten: erforderlich, wenn der Wert der abzutretenden Grundflächen das Zweifache des Wertes der
abzulösenden Nutzungsrechte übersteigt (bisher Sbg § 28 Abs 3 zweiter Satz; Stmk § 30 Abs 4 zweiter Satz, dort als „nur mit Zustimmung“).
Beträge in Cent. -/
def zustimmungVerpflichteter (abgetreten wert : Nat) : Zustimmung :=
  if 2 * wert < abgetreten then .erforderlich else .nichtGeregelt

/-- Die Grenze ist „übersteigt“: genau der halbe Wert löst keine Zustimmung aus, ein Cent mehr schon. -/
example : zustimmungBerechtigter 50 100 = .nichtGeregelt := by decide
example : zustimmungBerechtigter 51 100 = .erforderlich := by decide

/-- Das Zweifache ist ebenfalls „übersteigt“: genau das Doppelte genügt nicht, ein Cent mehr schon. -/
example : zustimmungVerpflichteter 200 100 = .nichtGeregelt := by decide
example : zustimmungVerpflichteter 201 100 = .erforderlich := by decide

/-- Wächst die Differenz, bleibt die Zustimmung des Berechtigten erforderlich, sobald sie einmal erforderlich war. -/
theorem zustimmungBerechtigter_monoton {d₁ d₂ w : Nat} (h : d₁ ≤ d₂)
    (hz : zustimmungBerechtigter d₁ w = .erforderlich) :
    zustimmungBerechtigter d₂ w = .erforderlich := by
  unfold zustimmungBerechtigter at *
  split at hz
  · split
    · rfl
    · omega
  · cases hz

/-- Ablösung in Geld „nur dann zulässig, wenn und insoweit“ (S.ERG 2027 § 34 Abs 1; Stmk § 34). Die Eingaben sind die Gründe
der Punkte 1, 2 und 3 (`a`, `b`, `c`). Die Ausnahme des Punkts 1 (die Unfähigkeit des Grundes beruht ausschließlich auf vom
Verpflichteten nicht verschuldeten Ursachen, zum Beispiel Elementarereignissen, dann „kann die Ablösung nicht begehrt werden“)
ist in `a` einzutragen: wer sie erfüllt, gibt `a` als `nein` ein.
Notwendige Bedingung: Nur wenn alle drei Gründe `nein` sind, steht fest, dass die Ablösung nicht zulässig ist. Sonst bleibt es
`offen`; ein Grund, der vorliegt, macht die Ablösung nicht schon zulässig. -/
def zulaessigkeitInGeld : Wertung → Wertung → Wertung → Wertung
  | .nein, .nein, .nein => .nein
  | _, _, _ => .offen

/-- Nie `ja`: die Zulässigkeit folgt aus den Gründen nicht. -/
theorem zulaessigkeit_nie_ja (a b c : Wertung) : zulaessigkeitInGeld a b c ≠ .ja := by
  cases a <;> cases b <;> cases c <;> decide

/-- Ein vorliegender Grund allein ergibt nicht „nein“ und nicht „ja“, sondern „offen“. -/
example : zulaessigkeitInGeld .ja .nein .nein = .offen := rfl

/-- Alle drei Gründe fehlen: die Ablösung in Geld ist nicht zulässig. -/
example : zulaessigkeitInGeld .nein .nein .nein = .nein := rfl

/-- Kapital eines Jahresbetrags (in Cent) bei einem Zinsfuß in Zehntelprozent: `jahresbetrag * 1000 / zinsZehntel`.
Der Zinsfuß ist eine Eingabe („den jeweils herrschenden allgemeinen wirtschaftlichen Verhältnissen entspricht“, Sbg § 33 Abs 2,
S.ERG 2027 § 35 Abs 2, Stmk § 35 Abs 2). Geht die Division nicht auf, nennt der Text keine Rundung: `none`. Ein Zinsfuß von null ist `none`. -/
def kapital (jahresbetragCent zinsZehntel : Nat) : Option Nat :=
  if zinsZehntel = 0 then none
  else if (jahresbetragCent * 1000) % zinsZehntel = 0 then some (jahresbetragCent * 1000 / zinsZehntel)
  else none

/-- Bei vier Prozent (40 Zehntel) ist das Kapital das 25-fache des Jahresbetrags. -/
theorem kapital_vier_prozent (j : Nat) : kapital j 40 = some (j * 25) := by
  have h1 : (j * 1000) % 40 = 0 := by omega
  have h2 : j * 1000 / 40 = j * 25 := by omega
  unfold kapital
  simp [h1, h2]

/-- Bei fünf Prozent (50 Zehntel) ergeben 90 Cent im Jahr 1 800 Cent Kapital; ein Cent bei drei Prozent geht nicht auf (`none`). -/
example : kapital 90 50 = some 1800 := by decide
example : kapital 1 30 = none := by decide

end AustrianLawLean.Einforstung

import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# NÖ Wald- und Weideservituten-Landesgesetz 1980: Ablösung (§§ 19, 22 und 26)

Fassung: RIS, geltende Fassung am 2. Jänner 2027, CC BY 4.0. Wald- und Weideservituten-Landesgesetz 1980 – NÖ WWSG,
Gesetzesnummer `20000590`: § 19 (`LNO40004359`), § 22 (`LNO40004362`), § 26 (`LNO40004366`), alle seit 1. Jänner 2015
(im RIS keine frühere Fassung dieser Paragraphen).

## Geltungsbeginn

Alle Funktionen geben vor dem 1. Jänner 2015 `offen`. Für Ablösungen, die vor diesem Tag rechtskräftig festgesetzt wurden, gilt nach
§ 53 NÖ WWSG, dass die Entscheidungen der Agrarbehörden aus der früheren Rechtslage in Kraft bleiben und dem weiteren Verfahren
zugrunde zu legen sind; sie werden hier nicht gerechnet.

Zitate:
* **§ 19 Abs 2 NÖ WWSG:** „Aus dem nichtbelasteten Besitz des Verpflichteten darf gegen seinen Willen ein Ablösungsgrundstück nur
  ausgewählt werden, wenn ein den Voraussetzungen des Abs. 1 entsprechendes Grundstück nicht vorhanden ist.“
* **§ 19 Abs 3 Satz 3 NÖ WWSG:** „Das Ablösungsgrundstück ist so auszuwählen, daß die allenfalls erforderliche
  Geldausgleichung ein Viertel des Wertes des abgelösten Nutzungsrechtes nicht übersteigt, es sei denn, daß die Berechtigten einer
  höheren Geldausgleichung zustimmen.“
* **§ 22 Abs 4 Satz 1 und 2 NÖ WWSG:** „Die Zustimmung des Berechtigten zur Ablösung ist erforderlich, wenn die in Geld zu
  entschädigende Differenz den halben Wert des Nutzungsrechtes übersteigt. Übersteigt der Wert der abzutretenden Grundflächen das
  Zweifache des Wertes der abzulösenden Nutzungsrechte, so ist eine Ablösung nur mit Zustimmung des Verpflichteten möglich.“
* **§ 26 Abs 1 NÖ WWSG (Eingang):** „Die Ablösung der Nutzungsrechte in Geld ist nur dann zulässig, wenn und insoweit 1. das
  belastete Grundstück dauernd außerstande ist, die Bezüge zu decken, und die Heranziehung eines bisher nicht belasteten
  Ersatzgrundstückes … unzulässig ist …; oder 2. die Rechte für das berechtigte Gut dauernd entbehrlich sind; oder 3. die Rechte
  durch Eintritt eines dauernden Ersatzes für das berechtigte Gut nicht mehr notwendig sind.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Suche nach dem Gesetzestitel „Wald- und Weideservituten-Landesgesetz“ in Vwgh, Lvwg und Vfgh: kein Rechtssatz gefunden (Stand
1. Jänner 2027). Nach einzelnen Paragraphen nicht abgefragt: das ist offen.

## Annahmen

* Alle Werte (Nutzungsrecht, abzutretende Grundflächen, Differenz, Geldausgleichung) sind Eingaben in Cent, aus derselben
  Bewertung nach § 27 (Tarifpreise, Stockpreis, Zinsfuß). Die Bewertung selbst ist nicht gerechnet.
* „Nur mit Zustimmung“ und „erforderlich“ sind notwendige Bedingungen: ist die Bedingung erfüllt, ist die Zustimmung nötig; ist
  sie nicht erfüllt, sagt der Text nichts, und das Ergebnis ist `offen`.

## Lesarten

1. Das Viertel in § 19 Abs 3 ist eine Pflicht bei der Auswahl des Ablösungsgrundstückes, kein Verbot der Ablösung. Das Modell sagt
   nur, ob die Auswahl die Grenze einhält (`ja`) oder ohne Zustimmung der Berechtigten nicht (`nein`).
2. Die drei Nummern des § 26 Abs 1 sind notwendige Bedingungen („nur dann zulässig, wenn“): kein Ergebnis ist `ja`; mit einer
   erfüllten Nummer bleibt es `offen`, weil der Text sonst nicht sagt, dass die Ablösung zulässig ist.
3. Im Fall des § 26 Abs 1 Z 1 schließt ein Ausfall des Grundstücks durch ein nicht vom Verpflichteten verschuldetes Ereignis die
   Ablösung aus („kann nicht begehrt werden“, Satz 2). Dieses Modell übernimmt das als Eingabe in Z 1.

## Nicht modelliert

* § 19 Abs 1 (Auswahl nach nachhaltiger Ertragsfähigkeit) und Abs 3 Satz 1 und 2 (Abrundung, unvermeidbarer Unterschied in Geld):
  Werte aus Gutachten, keine Regel zum Rechnen.
* § 21 Abs 2 (Weidefutterbedarf je Kuheinheit, 13 kg Mittelheu als Voreinstellung): Umrechnung auf Weideboden braucht Erträge, die
  der Text nicht angibt.
* § 22 Abs 2, Abs 3 (Einlösung der Restfläche) und Abs 4 Satz 3 (Geldentschädigung an den Verpflichteten).
* § 27 (Ermittlung des Wertes: Tarifpreise, Stockpreis, Zinsfuß).
* § 30 (Gewerbeholz): Abs 1 und 3 ordnen die Ablösung nach Abwägung oder auf Verlangen an, nicht nach den Nummern des § 26 Abs 1;
  § 26 ist dort nicht als Voraussetzung gerechnet (Abwägung ist eine Wertung der Behörde).
* § 40a Abs 6 und § 40b Abs 5 (Umweltverträglichkeitsprüfung vor dem Bescheid über eine Schaffung von Reinweide nach § 21, bei
  Rodungen über 20 ha): eine Voraussetzung des Bescheides, die der Text an dieser Stelle nennt. Sie ist hier nicht geprüft; die
  Ergebnisse dieses Moduls sagen nichts darüber, ob eine UVP nötig ist.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 19, 22, 26 NÖ WWSG (Ablösung durch Grund, Zustimmung, Geldablösung) | `auswahl_viertel`, `zustimmung_halber_wert`, `geldablosung_nie_ja`

namespace AustrianLawLean.NOeWWSG.Ablosung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Vor dem Geltungsbeginn (1. Jänner 2015) ist nichts gesagt. -/
def vorGeltung (stichtag : Datum) : Bool :=
  Datum.lt stichtag ⟨2015, 1, 1⟩

/-- § 19 Abs 3 Satz 3: Das Ablösungsgrundstück ist so auszuwählen, dass der Geldausgleich ein Viertel des Wertes des abgelösten
    Nutzungsrechts nicht übersteigt. Werte in Cent. Einhalten: `4 * ausgleich ≤ wertAbgeloest` (ganzzahlig, ohne Rundung). Sonst
    entscheidet die Zustimmung der Berechtigten (`hoehereZustimmung`): `ja` erlaubt die höhere Ausgleichung, `nein` verbietet sie,
    `offen` bleibt offen. @key p19/abs3 -/
def auswahlViertel (stichtag : Datum) (hoehereZustimmung : Wertung) (wertAbgeloest ausgleich : Nat) : Wertung :=
  if vorGeltung stichtag then .offen
  else if 4 * ausgleich ≤ wertAbgeloest then .ja else hoehereZustimmung

/-- § 22 Abs 4 Satz 1: Die Zustimmung des Berechtigten ist erforderlich, wenn die Differenz den halben Wert übersteigt
    (`wertNutzung < 2 * differenz`). Sonst schweigt der Text: `offen`. Werte in Cent. @key p22/abs4
    @nicht-modelliert p22/abs1: Feststellung des Werts der abzutretenden Grundflächen und Ausgleich der Differenz in Geld; die Werte sind Eingaben (§ 27).
    @nicht-modelliert p22/abs2: Bewertung der abzutretenden Grundflächen nach Nutzungsmöglichkeiten und Ertragsfähigkeit, Eingabe aus § 27.
    @nicht-modelliert p22/abs3: Einlösung der Restfläche, wenn keine ordentliche Wirtschaft mehr möglich ist; Wertung der Behörde. -/
def zustimmungHalberWert (stichtag : Datum) (wertNutzung differenz : Nat) : Wertung :=
  if vorGeltung stichtag then .offen
  else if wertNutzung < 2 * differenz then .ja else .offen

/-- § 22 Abs 4 Satz 2: Übersteigt der Wert der abzutretenden Grundflächen das Zweifache des Wertes der Nutzungsrechte
    (`2 * wertNutzung < wertAbzutreten`), ist die Ablösung nur mit Zustimmung des Verpflichteten möglich: `ja`. Sonst `offen`.
    @key p22/abs4 -/
def zustimmungZweifach (stichtag : Datum) (wertAbzutreten wertNutzung : Nat) : Wertung :=
  if vorGeltung stichtag then .offen
  else if 2 * wertNutzung < wertAbzutreten then .ja else .offen

/-- § 19 Abs 2: Gegen den Willen des Verpflichteten darf aus seinem nichtbelasteten Besitz nur ausgewählt werden, wenn ein
    passendes Grundstück im belasteten Besitz nicht vorhanden ist. Ist es vorhanden (`ja`), ist die Auswahl `nein`; ist es nicht
    vorhanden, ist die Bedingung erfüllt, aber nicht schon die Auswahl erlaubt: `offen`. @key p19/abs2
    @nicht-modelliert p19/abs1: Auswahl nach nachhaltiger Ertragsfähigkeit und Deckung der Nutzungsrechte, Wertung aus Gutachten.
    @nicht-modelliert p19/abs3/satz1: Abrundung der Güter; Wertung. -/
def gegenWillenAusNichtbelastetem (stichtag : Datum) (passendesVorhanden : Wertung) : Wertung :=
  if vorGeltung stichtag then .offen
  else match passendesVorhanden with
    | .ja => .nein
    | .nein => .offen
    | .offen => .offen

/-- § 26 Abs 1: Die Geldablösung ist nur zulässig, wenn eine der drei Nummern zutrifft. Keine Nummer: `nein`. Eine oder mehrere:
    `offen` (die Bedingung ist erfüllt, die Zulässigkeit aber nicht gesagt). Nie `ja`. @key p26/abs1
    @nicht-modelliert p26/abs2: Holz statt Geld im Vereinbarungsweg, eine Vereinbarung der Parteien, keine Regel zum Rechnen. -/
def geldablosung (stichtag : Datum) (nr1 nr2 nr3 : Wertung) : Wertung :=
  if vorGeltung stichtag then .offen
  else match Wertung.oder (Wertung.oder nr1 nr2) nr3 with
    | .nein => .nein
    | _ => .offen

/-- Beispiel: Ausgleich genau ein Viertel (100 von 400) ist eingehalten; 101 ist es nicht ohne Zustimmung. -/
theorem auswahl_viertel :
    auswahlViertel ⟨2027, 1, 2⟩ .nein 400 100 = .ja ∧ auswahlViertel ⟨2027, 1, 2⟩ .nein 400 101 = .nein := by
  decide

/-- Beispiel: Zustimmung bei der Differenz genau der Hälfte (500 von 1000) noch `offen`, bei 501 `ja`. -/
theorem zustimmung_halber_wert :
    zustimmungHalberWert ⟨2027, 1, 2⟩ 1000 500 = .offen ∧ zustimmungHalberWert ⟨2027, 1, 2⟩ 1000 501 = .ja ∧
    zustimmungHalberWert ⟨2014, 12, 31⟩ 1000 501 = .offen := by
  decide

/-- Geldablösung ist nie allein durch eine Nummer `ja`: die Zulässigkeit ist nur notwendig. -/
theorem geldablosung_nie_ja (d : Datum) (a b c : Wertung) : geldablosung d a b c ≠ .ja := by
  unfold geldablosung vorGeltung
  repeat' split
  all_goals simp

/-- Beispiel: Keine der drei Nummern trifft zu, also ist die Geldablösung `nein`. -/
example : geldablosung ⟨2027, 1, 2⟩ .nein .nein .nein = .nein := by decide

/-- Beispiel: Eine Nummer trifft zu, die Ablösung bleibt `offen`. -/
example : geldablosung ⟨2027, 1, 2⟩ .nein .ja .nein = .offen := by decide

/-- Beispiel: Zweifach genau (1 000 gegen 2 000) ist `offen`, darüber (1 000 gegen 2 001) `ja`. -/
theorem zustimmung_zweifach :
    zustimmungZweifach ⟨2027, 1, 2⟩ 2000 1000 = .offen ∧ zustimmungZweifach ⟨2027, 1, 2⟩ 2001 1000 = .ja := by
  decide

end AustrianLawLean.NOeWWSG.Ablosung

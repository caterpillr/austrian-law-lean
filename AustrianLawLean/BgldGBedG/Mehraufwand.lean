import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Gemeindebedienstetengesetz 1971 (Burgenland): Mehraufwand der Dienstklasse VII und Genehmigung (§§ 22 Abs 2 und 27 Abs 2)

Keine Rechtsauskunft. Siehe README.

Gesetzesnummer `10000095` (Landesrecht Burgenland). Fassung (RIS, Abruf 31. Dezember 2026):
* § 22 Abs 2 in der Fassung vom 1. Jänner bis 31. Oktober 2015: lit b verlangt eine für die Vorrückung berücksichtigte
  Dienstzeit von mindestens 28 Jahren.
* § 22 Abs 2 ab 1. November 2015 (Fassung vom 1. November 2015, unverändert in der Fassung ab 24. Mai 2025): lit b verlangt mindestens sieben
  Jahre in der Dienstklasse VI; Abs 2a verkürzt diesen Zeitraum um die Summe der Verlängerungen der Verweildauer.
* § 27 Abs 2 (`LBG40008426`, seit 1. Jänner 2007; der Wortlaut ist in den Fassungen 1972 bis 2006 im Kern gleich).

## Geltungsbeginn

Für Beförderungen vor 1. Jänner 2015 antwortet das Modell `none`: § 46a Abs 4 erhält für Beförderungen in die Dienstklasse VII vor diesem Tag
das alte Recht, das nicht gelesen ist. Ab 1. Jänner 2015 gilt lit b in der Fassung 2015 bis zum 31. Oktober 2015 (28 Jahre), ab 1. November 2015
die Dienstklasse-VI-Regel.

Personenkreis: Der I. Teil des Gesetzes (mit §§ 22 und 27) gilt nicht für die Beamtinnen und Beamten der Freistädte Eisenstadt und Rust
(§ 1 Abs 2). Das Modell setzt das als Annahme voraus. Neue Beamtenverhältnisse kann eine Gemeinde seit 2015 nicht mehr begründen
(§ 1 Abs 3 Bgld. GemBG 2014); §§ 22 und 27 betreffen die bestehenden.

## Lesarten

* **Maßgeblicher Tag:** Die Fassung richtet sich nach dem Tag der Beförderung (Wirksamkeit), nicht nach dem Tag der Entscheidung. Der Text
  sagt „Beförderung“ ohne Tag; die Lesart ist, dass die Beförderung in dem Zeitpunkt wirksam wird, zu dem die Voraussetzungen erfüllt sein müssen.
* **Verlängerungen nach Abs 2a:** Die Summe der Verlängerungen (Monate) ist eine Eingabe. Der Text legt sie gegenüber vergleichbaren
  Landesbeamtinnen und Landesbeamten mit überdurchschnittlicher Leistungsfeststellung fest; das Modell rechnet sie nicht.
* **Monate:** Dienstzeiten werden in ganzen Monaten eingegeben. Ob ein angefangener Monat zählt, entscheidet die Eingabe.
* **Versagung (§ 27 Abs 2):** „darf nur versagt werden, wenn“ nennt drei Gründe. Ob die Aufsichtsbehörde bei einem Grund versagen muss, sagt
  der Text nicht („darf“): das Modell sagt nur, ob eine Versagung zulässig wäre.

## Rechtsprechung

Abgefragt am 31. Dezember 2026 im RIS (Verwaltungsgerichtshof und Landesverwaltungsgericht, je Norm `GdBedG Bgld 1971 § 22` bzw. `§ 27`;
Wortsuche zu Mehraufwand und Genehmigung, Justiz): kein Treffer. Keine Entscheidung zu § 22 Abs 2 oder § 27 Abs 2 gefunden.

## Befunde

* **Die Regel der Dienstzeit ist 2015 gewechselt** (`bgld_beispiel_2015`): Wer am 1. Juni 2015 mit 28 Jahren Dienstzeit befördert wurde, erfüllt lit b;
  wer am 1. Juni 2015 zwar sieben Jahre in der Dienstklasse VI hatte, aber nicht 28 Jahre Dienstzeit, erfüllt sie nicht. Ab 1. November 2015
  zählt nur die Zeit in der Dienstklasse VI.
* **Die Bewilligung bleibt offen, wo sie offen ist** (`bgld_bewilligt_offen`): lit c ist eine Wertung, die die Landesregierung trifft. Erfüllt
  die Dienstzeit lit b, ist die Antwort die Bewilligung; ohne Dienstzeit ist sie `nein`, ganz gleich wie die Bewilligung ausfällt.
* **Eine Versagung nach § 27 Abs 2 braucht einen der drei Gründe** (`bgld_versagen_ohne_grund`): Sind alle drei verneint, ist die Versagung
  unzulässig; ist einer bejaht, bleibt die Antwort `offen` (notwendige Bedingung, keine hinreichende).

## Nicht modelliert

* § 22 Abs 1 (Pensionsaufwand des Landes): Rechtsfolge ohne Zahl im Modell; die Fassung 2025 ändert nur Abs 1.
* § 22 Abs 3 und 4 (Beitrag der Gemeinde, dreifacher Pensionsbeitrag; Überweisung binnen eines Monats): Zahlungsregeln ohne Frist im Modell,
  die Monatsfrist nach Fälligkeit ist nicht gerechnet.
* § 22 Abs 2 lit a: entfallen mit LGBl. Nr. 43/2014.
* § 27 Abs 1: welche Beschlüsse genehmigungspflichtig sind (§ 25 Abs 2 Z 2, 4, 5, 7, 8 und 9); das Modell prüft die Versagung nur für einen
  Beschluss, der darunter fällt.
-/
-- Modultabelle: §§ 22 Abs 2, 27 Abs 2 GBedG Bgld (Mehraufwand Dienstklasse VII, Versagung der Genehmigung) | `bgld_beispiel_2015`, `bgld_bewilligt_offen`, `bgld_versagen_ohne_grund`

namespace AustrianLawLean.BgldGBedG.Mehraufwand

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Lit b des § 22 Abs 2 in der Fassung vom 1. Jänner bis 31. Oktober 2015 (nicht im Stand geführt): eine für die Vorrückung berücksichtigte
Dienstzeit von mindestens 28 Jahren, also 336 Monate. Ohne Schlüssel, weil die Fassung nicht im Stand steht. -/
def litBAlt (vorrueckungsDienstzeitMonate : Nat) : Bool :=
  decide (336 ≤ vorrueckungsDienstzeitMonate)

/-- Lit b des § 22 Abs 2 ab 1. November 2015: mindestens sieben Jahre, also 84 Monate, in der Dienstklasse VI; nach
Abs 2a verkürzt um die Summe der Verlängerungen der Verweildauer (Monate, eine Eingabe). Eine Verkürzung unter null gibt es nicht.
@key 10000095/p22@LBG40028124/abs2
@key 10000095/p22@LBG40028124/abs2a -/
def litBNeu (dkVIMonate verlaengerungMonate : Nat) : Bool :=
  decide (84 - verlaengerungMonate ≤ dkVIMonate)

/-- Erfüllt die Beförderung lit b des § 22 Abs 2? Nach dem Tag der Beförderung wird die Fassung gewählt. `none` vor 1. Jänner 2015 (altes
Recht nach § 46a Abs 4, nicht gelesen; keine Schlüssel-Zuordnung zu dieser Vorschrift).
@key 10000095/p22@LBG40028124/abs2
-/
def litB (stichtag : Datum) (vorrueckungsMonate dkVIMonate verlaengerungMonate : Nat) : Option Bool :=
  if Datum.lt stichtag ⟨2015, 1, 1⟩ then none
  else if Datum.lt stichtag ⟨2015, 11, 1⟩ then some (litBAlt vorrueckungsMonate)
  else some (litBNeu dkVIMonate verlaengerungMonate)

/-- Der Mehraufwand der Beförderung in die Dienstklasse VII wird nach § 22 Abs 1 übernommen, wenn lit b erfüllt ist und die Landesregierung
nach lit c bewilligt (`bewilligt` ist eine Wertung). Ohne lit b ist die Antwort `nein`, weil lit b eine notwendige Voraussetzung ist.
`none` vor 2015.
@key 10000095/p22@LBG40028124/abs2
@nicht-modelliert 10000095/p22@LBG40028124/abs1: Rechtsfolge des Pensionsaufwands, ohne Zahl im Modell (Kopf).
@nicht-modelliert 10000095/p22@LBG40028124/abs3: Beitrag der Gemeinde; Zahlungsregel, keine Frist gerechnet.
@nicht-modelliert 10000095/p22@LBG40028124/abs4: Überweisung binnen eines Monats; keine Frist gerechnet. -/
def mehraufwand (stichtag : Datum) (vorrueckungsMonate dkVIMonate verlaengerungMonate : Nat) (bewilligt : Wertung) :
    Option Wertung :=
  (litB stichtag vorrueckungsMonate dkVIMonate verlaengerungMonate).map
    (fun b => if b then bewilligt else .nein)

/-- Die Versagung der Genehmigung nach § 27 Abs 2 ist zulässig, wenn die Maßnahme a) gesetzliche Vorschriften verletzen würde, b) einen
Aufwand erforderte, durch den die Aufgaben der Gemeinde gefährdet würden, oder c) im Sinne des § 22 höhere Landesleistungen zur Folge hätte
als für vergleichbare Landesbeamte. Die drei Gründe sind Eingaben. Keiner zutreffend: `nein`. Einer oder mehrere zutreffend: `offen`, nie `ja`, weil „darf nur … wenn“ eine
notwendige Bedingung nennt, keine hinreichende; ob versagt wird, entscheidet die Behörde nach „darf“.
@key 10000095/p27@LBG40008426/abs2
@nicht-modelliert 10000095/p27@LBG40008426/abs1: Welche Beschlüsse genehmigungspflichtig sind (§ 25 Abs 2); das Modell prüft nur die Versagung. -/
def versagenZulaessig (a b c : Wertung) : Wertung :=
  match Wertung.oder a (Wertung.oder b c) with
  | .nein => .nein
  | _ => .offen

/-- Beispiel 2015: Beförderung am 1. Juni 2015 mit 335 Monaten Vorrückungsdienstzeit (knapp unter 28 Jahren) erfüllt lit b nicht; mit 336
Monaten schon. Am 1. Dezember 2015 zählen 84 Monate in der Dienstklasse VI (ohne Verlängerung).
@key 10000095/p22@LBG40028124/abs2 -/
theorem bgld_beispiel_2015 :
    litB ⟨2015, 6, 1⟩ 335 0 0 = some false ∧ litB ⟨2015, 6, 1⟩ 336 0 0 = some true ∧
      litB ⟨2015, 12, 1⟩ 0 84 0 = some true := by
  decide

/-- Erfüllt die Beförderung lit b nicht, ist die Antwort `nein`, gleich wie die Bewilligung ausfällt. Erfüllt sie lit b, entscheidet die
Bewilligung: `offen` bleibt `offen`.
@key 10000095/p22@LBG40028124/abs2 -/
theorem bgld_bewilligt_offen :
    mehraufwand ⟨2016, 3, 1⟩ 0 83 0 .ja = some .nein ∧
      mehraufwand ⟨2016, 3, 1⟩ 0 84 0 .offen = some .offen ∧
      mehraufwand ⟨2016, 3, 1⟩ 0 84 0 .ja = some .ja := by
  decide

/-- Ohne einen der drei Gründe ist die Versagung nicht zulässig (`nein`); mit einem Grund ist sie nur `offen`, nie `ja`.
@key 10000095/p27@LBG40008426/abs2
@nicht-modelliert 10000095/p27@LBG40008426/abs1: Welche Beschlüsse genehmigungspflichtig sind (§ 25 Abs 2); das Modell prüft nur die Versagung. -/
theorem bgld_versagen_ohne_grund :
    versagenZulaessig .nein .nein .nein = .nein ∧ versagenZulaessig .nein .ja .nein = .offen := by
  decide

/-- Die Verkürzung nach Abs 2a bleibt bei null: Verlängerungen von 84 Monaten oder mehr machen jede Dienstzeit in der Dienstklasse VI
ausreichend, auch keine. Die Verkürzung um mehr als die Frist gibt es nicht.
@key 10000095/p22@LBG40028124/abs2a -/
theorem bgld_verkuerzung_null (v : Nat) : litBNeu 0 (84 + v) = true := by
  unfold litBNeu
  exact decide_eq_true (by omega)

end AustrianLawLean.BgldGBedG.Mehraufwand

import AustrianLawLean.GeoDIG.Gemeinsam

/-!
# Vorarlberg: Entgelte für Geodatendienste (Grenzkosten) und Deckel bei der Nutzung

Keine Rechtsauskunft. Siehe README.

Gesetz: Landes-Geodateninfrastrukturgesetz Vorarlberg, Gesetzesnummer 20000089, Fassung in Kraft am 1. Jänner 2027 (RIS-Abruf am
31. Dezember 2026; § 10 in der Fassung LGBl. Nr. 48/2015 und 58/2021, § 11 in der Fassung LGBl. Nr. 37/2018).

* § 10 Abs 1: Suchdienste sind unentgeltlich.
* § 10 Abs 2: für Darstellungsdienste ein Entgelt, „wenn das Entgelt die Wartung … sichert“; sonst geringere Entgelte oder Unentgeltlichkeit anderer Vorschriften.
* § 10 Abs 3: für Download- und Abrufdienste ein Entgelt, das auf die Grenzkosten des Dokuments (Anonymisierung, Reproduktion, Bereitstellung,
  Verbreitung) beschränkt ist.
* § 11 Abs 3: Entgelt für die Nutzung durch öffentliche Stellen höchstens das notwendige Ausmaß zuzüglich einer angemessenen Rendite.

Anders als Oberösterreich und Tirol (Gesamteinnahmen zuzüglich Gewinnspanne, `GeoDIG.Gemeinsam`) begrenzt Vorarlberg das Entgelt je Dokument
auf die Grenzkosten. Beträge in Cent, ohne Rundung.

## Geltungsbeginn

§ 10 steht in dieser Fassung seit 14. September 2021 (frühere Fassung vom 18. August 2015 bis 13. September 2021 nicht gelesen),
§ 11 Abs 3 seit 18. Juli 2018. § 18 Abs 2 (Zeitraum der Interoperabilität, zwei und sieben Jahre) steht in `GeoDIG.Gemeinsam`.
`entgeltErlaubtAm` gibt vor dem 14. September 2021 `offen`.

## Rechtsprechung

Keine Entscheidung gefunden (RIS-Suche, 31. Dezember 2026).

## Befunde

* Die Bezugsgröße ist verschieden: Oberösterreich und Tirol deckeln die Einnahmen insgesamt (Kosten zuzüglich Spanne), Vorarlberg beim
  Download das einzelne Entgelt (Grenzkosten). Lesart des Modells: Die Grenzkosten gelten je Dokument; das Gesetz sagt ‚dieses Entgelt‘.
* Die Grenzkosten sind nicht die vollen Kosten: Das Modell nimmt sie als Eingabe, das Gesetz nennt ihre Berechnung nicht.

## Nicht modelliert

* Das Gesetz nennt keine Gewinnspanne für Download-Entgelte; ein Zuschlag ist nach § 10 Abs 3 nicht vorgesehen.
* Berechnungsgrundlagen: Das Vorarlberg-Gesetz verlangt keine Nennung auf Anfrage; nicht modelliert.
* Elektronische Abwicklung (§ 10 Abs 4) und Nutzungsvoraussetzungen: ein `ja` setzt sie voraus, das Modell prüft sie nicht.
* Selbstfinanzierung und andere Vorschriften bei der Nutzungsgrenze (§ 11 Abs 3): nicht modelliert.
* Die Festlegung im Voraus und die Veröffentlichung (§ 10 Abs 5): keine Betragsregel.

@nicht-modelliert 20000089/p10@LVB40041852/abs2/satz2: Beispiel für den Zweck des Entgelts
@nicht-modelliert 20000089/p10@LVB40041852/abs2/satz3: Ausschluss kommerzieller Weiterverwendung; Folge: die Bereitstellung kann beschränkt sein
@nicht-modelliert 20000089/p10@LVB40041852/abs4: Abwicklung im elektronischen Geschäftsverkehr und Lizenzen
@nicht-modelliert 20000089/p10@LVB40041852/abs5: Entgelte und Bedingungen im Voraus festlegen und veröffentlichen
@nicht-modelliert 20000089/p11@LVB40035884/abs3/satz1: Befugnis, Lizenzen zu erteilen oder Entgelte zu verlangen
@nicht-modelliert 20000089/p11@LVB40035884/abs3/satz2: Vereinbarkeit mit der leichteren Nutzbarkeit
@nicht-modelliert 20000089/p11@LVB40035884/abs3/satz4: Verweis auf § 10 Abs 5: Festlegung im Voraus
@nicht-modelliert 20000089/p11@LVB40035884/abs3/satz5: Vermerk der Fassung im Text
-/

namespace AustrianLawLean.VlbgGeoDIG

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.GeoDIG

/-- Entgelt für einen Dienst nach § 10 Vorarlberg (Cent). `wartung`: das Entgelt sichert die Wartung (Abs 2). `sonst`: eine andere Vorschrift
sieht Unentgeltlichkeit oder ein geringeres Entgelt vor. `entgelt`, `grenzkosten`: Entgelt und Grenzkosten je Dokument (Abs 3).
    @key 20000089/p10@LVB40041852/abs1 @key 20000089/p10@LVB40041852/abs2/satz1 @key 20000089/p10@LVB40041852/abs2/satz4 @key 20000089/p10@LVB40041852/abs3 -/
def entgeltErlaubt (d : Dienst) (wartung sonst : Wertung) (entgelt grenzkosten : Nat) : Wertung :=
  match d with
  | .suche => nein
  | .darstellung => darstellungErlaubt wartung sonst
  | .download =>
    if grenzkostenEingehalten entgelt grenzkosten then sonstRegelung sonst else nein
  | .transformation => offen

/-- Entgelt für die Nutzung durch öffentliche Stellen (§ 11 Abs 3 Vorarlberg, Cent): höchstens notwendiges Ausmaß zuzüglich Rendite.
    @key 20000089/p11@LVB40035884/abs3/satz3 -/
def nutzungEingehalten (entgelt notwendig rendite : Nat) : Bool :=
  deckelEingehalten entgelt notwendig rendite

/-- Das Entgelt am Stichtag `stichtag` (vor dem 14. September 2021 `offen`). -/
def entgeltErlaubtAm (stichtag : Datum) (d : Dienst) (wartung sonst : Wertung) (entgelt grenzkosten : Nat) : Wertung :=
  amStichtag stichtag ⟨2021, 9, 14⟩ (entgeltErlaubt d wartung sonst entgelt grenzkosten)

/-- Suchdienste sind nie entgeltpflichtig (§ 10 Abs 1). -/
theorem vlbgEntgelt_suche_nie (wartung sonst : Wertung) (entgelt grenzkosten : Nat) :
    entgeltErlaubt .suche wartung sonst entgelt grenzkosten = nein := rfl

/-- Übersteigt das Entgelt die Grenzkosten, ist ein Download-Entgelt nie „ja“. -/
theorem vlbgEntgelt_download_grenzkosten_nein (wartung sonst : Wertung) (entgelt grenzkosten : Nat)
    (h : grenzkostenEingehalten entgelt grenzkosten = false) :
    entgeltErlaubt .download wartung sonst entgelt grenzkosten = nein := by
  simp [entgeltErlaubt, h]

/-- Beispiel: Ein Download-Entgelt von 10 Euro bei Grenzkosten von 10 Euro ist zulässig, von 11 Euro nicht. -/
example : entgeltErlaubt .download nein nein 1000 1000 = ja := by decide
example : entgeltErlaubt .download nein nein 1100 1000 = nein := by decide

/-- Beispiel: Derselbe Betrag wie im Oberösterreich-Beispiel (1 100 Euro, Gesamtkosten 1 000 Euro, Spanne 100 Euro) ist in Oberösterreich zulässig,
in Vorarlberg als Entgelt je Dokument bei Grenzkosten von 1 000 Euro nicht. -/
example : ooeTirolEntgelt .download nein nein 110000 100000 10000 = ja := by decide
example : entgeltErlaubt .download nein nein 110000 100000 = nein := by decide

/-- Beispiel: Darstellungsdienst mit Wartungszweck und ohne andere Vorschrift ist zulässig. -/
example : entgeltErlaubt .darstellung ja nein 0 0 = ja := by decide

/-- Beispiel: Nutzung durch eine Landesbehörde: 1 100 Euro bei notwendigem Ausmaß 1 000 Euro und Rendite 100 Euro zulässig. -/
example : nutzungEingehalten 110000 100000 10000 = true := by decide
example : nutzungEingehalten 110100 100000 10000 = false := by decide

/-! Grenze der Fassung: am Vortag `offen`, am ersten Tag das Ergebnis der Regel. -/
example : entgeltErlaubtAm ⟨2021, 9, 13⟩ .suche nein nein 0 0 = offen := by decide +kernel
example : entgeltErlaubtAm ⟨2021, 9, 14⟩ .suche nein nein 0 0 = nein := by decide +kernel

end AustrianLawLean.VlbgGeoDIG

import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.WGG.Entgelt
import AustrianLawLean.WGG.Wertsicherung

/-!
# Vergleichsentgelt und Wiedervermietungsentgelt (§ 13 Abs 4 bis 6 WGG)

Fassung: RIS, geltende Fassung vom 22. Dezember 2026, CC BY 4.0, WGG (Gesetzesnummer `10011509`): § 13 (`NOR40268883`).

Zitate:
* **§ 13 WGG:**
  * § 13 Abs 4 WGG: „Bei Überlassung nach begünstigter Rückzahlung gemäß dem Rückzahlungsbegünstigungsgesetz 1987, BGBl. Nr. 340, von zur Errichtung der Baulichkeit gewährten Darlehen aus öffentlichen Mitteln können bei der Berechnung des Entgelts und der neben dem Entgelt zu leistenden Beträge (§ 17) abweichend von den Absätzen 1 und 2, Größe, Art, Beschaffenheit, Lage, Ausstattungs- und Erhaltungszustand der Wohnung oder sonstigen Räumlichkeiten sowie der Baulichkeit oder mehrerer Baulichkeiten, die vergleichbare Merkmale aufweisen, zugrunde gelegt werden.“
  * § 13 Abs 5 WGG: „Bei der Überlassung von Geschäftsräumen und sonstigen Räumlichkeiten sowie anderen Teilen der Liegenschaft können bei der Berechnung des Entgelts und der neben dem Entgelt zu leistenden Beträge (§ 17) die Grundsätze des Abs. 4 auch angewendet werden, wenn keine begünstigte Rückzahlung erfolgt ist.“
  * § 13 Abs 6 Satz 1 WGG: „Bei Überlassung von Wohnungen der Ausstattungskategorie A oder B gemäß § 15a Abs. 1 Z 1 und 2 des Mietrechtsgesetzes in der Fassung BGBl. Nr. 800/1993 kann abweichend von Abs. 1 und 2 für die Entgeltsbestandteile gemäß § 14 Abs. 1 Z 1 bis 3 in Summe ein jeweils höherer Betrag im Entgelt vereinbart werden, der je Quadratmeter der Nutzfläche und Monat jedoch nicht höher sein darf als 1,75 Euro.“
  * § 13 Abs 6 Satz 9 WGG: „Die angemessene Verzinsung von Eigenmitteln der Bauvereinigung, die zur Finanzierung von Grundstückskosten verwendet wurden, kann zusätzlich verrechnet werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 22. Dezember 2026: ‚WGG §13‘ (RIS Justiz, 30 Treffer, erste 10 gelesen). VwGH und VfGH nicht abgefragt.

* OGH **RS0133811** (`ECLI:AT:OGH0002:2021:RS0133811`, 5Ob133/21a): »Die in § 20 Abs 1 Z 1 lit b WGG angeordnete Anwendbarkeit des § 46 Abs 2 MRG „nach Maßgabe des § 13 Abs 6 WGG“ ist so auszulegen, dass die in § 46 Abs 2 MRG normierte „Deckelung“ im Anwendungsbereich des § 13 Abs 6 WGG nicht gilt.« (`deckelNach46Abs2`).
* OGH **RS0132366** (`ECLI:AT:OGH0002:2018:RS0132366`, 5Ob72/18a): »Im Zusammenhang mit der Entgeltbestimmung des § 13 Abs 5 WGG und der Verwendungsregel des § 14 Abs 8 WGG ist das Überlassen von Wohnraum im Rahmen eines Heims der Überlassung einer Wohnung gleichzustellen und nicht dem Begriff der „sonstigen Räumlichkeit“ zu unterstellen.« (`Objektart.heimWohnraum`).
* OGH **RS0128983** (`ECLI:AT:OGH0002:2013:RS0128983`, 5Ob196/12b): »Die GBV kann mit dem Nutzungsberechtigten entweder das Entgelt nach § 14 Abs 1 WGG (kostendeckendes Entgelt) oder jenes nach § 13 Abs 6 WGG (richtwertorientiertes Entgelt; Wiedervermietungsentgelt) vereinbaren.« Die dort behandelte Klausel, die zwischen beiden pendelt, ist hier nicht gerechnet.

Nicht übernommen: **RS0112452** betrifft die Grundstufe des Erhaltungsbeitrags zu einer früheren Gliederung des § 14d Abs 2.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* Abs 4 sagt ‚können … zugrunde gelegt werden‘; ohne begünstigte Rückzahlung sagt der Absatz für Wohnungen nichts.
* Die ‚Befristung‘ des Abs 4a und die Unwirksamkeit des Abs 4b sind in `WGG.Entgelt` gerechnet.

## Befunde

* **Geschäftsräume ohne Rückzahlung (`vergleichsentgelt_faelle`):** Für Geschäftsräume und sonstige Räume gelten die Grundsätze des Abs 4 auch ohne begünstigte Rückzahlung (Abs 5); ein Heimplatz zählt als Wohnung (RS0132366).
* **Deckel und Grundstückszinsen (`wiedervermietung_grenzen`):** Die Zinsen der Grundstückseigenmittel kommen zum Deckelbetrag dazu (Satz 9).
* **Veröffentlichter Betrag (`deckel_nur_im_jahr`):** Die Veröffentlichung nennt 2,12 Euro für 1. April 2026 bis 31. März 2027; außerhalb dieses Zeitraums gibt das Modell keinen Betrag an. Für 1. April 2027 ist die Änderung noch nicht bekannt.

**Annahmen:** Die Beträge sind Cent je Quadratmeter Nutzfläche und Monat. Die Veröffentlichung des Revisionsverbands (Stand 1. April 2026) nennt in einer Zeile ‚§13 Abs. 6 WGG, § 14 Abs. 7a WGG, § 39 Abs. 18 WGG‘ den Betrag 2,12 Euro (keine Rechtsnorm, siehe `WGG.Entgelt`); das Modell verwendet ihn für Abs 6. Abs 6 gilt in der geltenden Fassung seit 1. Juli 2016 (Art. 4 Abs 1q, siehe `WGG.AnwendungSchlussbestimmung`); frühere Fassungen sind nicht gerechnet.

## Mutationstest

`tools/mutiere.py -j 1`, 22. Dezember 2026, nur die nach dem Review geänderten Definitionen (`vergleichsentgeltZulaessig`): 6 gültig, 6 getötet, 0 überlebt.

## Nicht modelliert

* § 13 Abs 5 ist nach § 39 Abs 9 auf Einstell- und Abstellplätze in Altbauten (Baulichkeiten nach § 39 Abs 8) nicht anzuwenden
  (`vergleichsentgeltZulaessig` mit `stellplatzAltbau`).
* Die Vergleichsmerkmale selbst (Größe, Art, Beschaffenheit, Lage, Ausstattung) und die Begründung der Ausstattungskategorien nach dem MRG.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 13 Abs 4 bis 6 WGG (Vergleichs- und Wiedervermietungsentgelt), OGH RS0133811, RS0132366, RS0128983 | `vergleichsentgelt_faelle`, `wiedervermietung_grenzen`, `deckel_nur_im_jahr`

namespace AustrianLawLean.WGG.Wiedervermietung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Was überlassen wird. Nach RS0132366 ist Wohnraum in einem Heim einer Wohnung gleichzustellen. -/
inductive Objektart where
  | wohnung
  | heimWohnraum
  | geschaeftsraum
  | sonstigeRaeumlichkeitOderLiegenschaftsteil
  deriving DecidableEq, Repr

/-- § 13 Abs 4 und 5: Dürfen bei der Berechnung Größe, Art, Beschaffenheit, Lage, Ausstattung und Erhaltungszustand zugrunde gelegt
    werden? Bei begünstigter Rückzahlung für alle Gegenstände (Abs 4), sonst für Geschäfts- und sonstige Räume (Abs 5); für
    Wohnungen ohne begünstigte Rückzahlung sagen beide Absätze nichts. Auf Verträge über Einstell- und Abstellplätze in
    Baulichkeiten nach § 39 Abs 8 (`stellplatzAltbau`) ist § 13 Abs 5 nicht anzuwenden (§ 39 Abs 9 Satz 1); Abs 4 bleibt. Der
    RIS-Text hat dort einen Punkt nach ‚§ 13 Abs. 5‘ vor ‚Anwendung‘, gelesen wird ‚mit Ausnahme des § 13 Abs. 5 Anwendung‘.

    @key p13/abs4 p13/abs5 p39/abs9/satz1 p39/abs9/satz2 -/
def vergleichsentgeltZulaessig (begruenstigteRueckzahlung stellplatzAltbau : Bool) (art : Objektart) : Wertung :=
  if begruenstigteRueckzahlung then .ja
  else if stellplatzAltbau then .nein
  else match art with
    | .geschaeftsraum | .sonstigeRaeumlichkeitOderLiegenschaftsteil => .ja
    | .wohnung | .heimWohnraum => .offen

/-- § 13 Abs 6 Satz 1: Ausstattungskategorie (nach § 15a Abs 1 MRG in der Fassung BGBl. Nr. 800/1993). -/
inductive Kategorie where
  | a
  | b
  | andere
  deriving DecidableEq, Repr

/-- § 13 Abs 6 Satz 1 und 9: Darf für die Z 1 bis 3 in Summe ein höherer Betrag (`vereinbartCent`) vereinbart werden? Nur für
    Kategorie A oder B; höchstens `deckelCent` je Quadratmeter und Monat, zuzüglich der Zinsen der Eigenmittel für
    Grundstückskosten (`grundzinsCent`, Satz 9). Ohne Kategorie A oder B sagt der Satz nichts; ohne bekannten Deckelbetrag
    (`none`) rechnet das Modell nicht.

    @key p13/abs6/satz1 p13/abs6/satz9 -/
def wiedervermietungZulaessig (kategorie : Kategorie) (vereinbartCent flaecheM2 grundzinsCent : Nat) (deckelCent : Option Nat) : Wertung :=
  match kategorie, deckelCent with
  | .andere, _ => .offen
  | _, none => .offen
  | _, some d => Wertung.ofBool (decide (vereinbartCent ≤ d * flaecheM2 + grundzinsCent))

/-- Der Betrag nach dem Gesetzestext (1,75 Euro) als Ausgangswert der Wertsicherung. -/
def ausgangsbetragCent : Nat := 175

/-- Der in der Veröffentlichung des Revisionsverbands für den Zeitraum ab 1. April 2026 bis 31. März 2027 genannte Betrag, am Tag
    `tag`; sonst `none` (keine Rechtsnorm, siehe Dateikopf). -/
def deckelAm (tag : Datum) : Option Nat :=
  if WGG.Wertsicherung.wirksamAm 2026 tag && !WGG.Wertsicherung.wirksamAm 2027 tag then some WGG.Entgelt.deckelAuslaufCent2026 else none

/-- RS0133811: Gilt die Deckelung des § 46 Abs 2 MRG im Anwendungsbereich des § 13 Abs 6? Nein; außerhalb davon sagt der Rechtssatz
    nichts. -/
def deckelNach46Abs2 (imAnwendungsbereich13Abs6 : Bool) : Wertung := if imAnwendungsbereich13Abs6 then .nein else .offen

theorem vergleichsentgelt_faelle :
    vergleichsentgeltZulaessig true false .wohnung = .ja ∧ vergleichsentgeltZulaessig false false .wohnung = .offen ∧
    vergleichsentgeltZulaessig false false .heimWohnraum = .offen ∧ vergleichsentgeltZulaessig false false .geschaeftsraum = .ja ∧
    vergleichsentgeltZulaessig false false .sonstigeRaeumlichkeitOderLiegenschaftsteil = .ja ∧
    vergleichsentgeltZulaessig false true .sonstigeRaeumlichkeitOderLiegenschaftsteil = .nein ∧
    vergleichsentgeltZulaessig true true .sonstigeRaeumlichkeitOderLiegenschaftsteil = .ja ∧ deckelNach46Abs2 true = .nein ∧
    deckelNach46Abs2 false = .offen := by decide

theorem wiedervermietung_grenzen :
    wiedervermietungZulaessig .a 21200 100 0 (some 212) = .ja ∧ wiedervermietungZulaessig .b 21201 100 0 (some 212) = .nein ∧
    wiedervermietungZulaessig .a 21201 100 1 (some 212) = .ja ∧ wiedervermietungZulaessig .andere 1 100 0 (some 212) = .offen ∧
    wiedervermietungZulaessig .a 1 100 0 none = .offen := by decide

theorem deckel_nur_im_jahr :
    deckelAm ⟨2026, 3, 31⟩ = none ∧ deckelAm ⟨2026, 4, 1⟩ = some 212 ∧ deckelAm ⟨2027, 3, 31⟩ = some 212 ∧
    deckelAm ⟨2027, 4, 1⟩ = none := by decide

/-- Die Wertsicherung rechnet vom Ausgangsbetrag des Gesetzestextes: bei 10 vH über 2015 werden aus 1,75 Euro 1,92 Euro. -/
example : WGG.Wertsicherung.neuerBetrag 2018 ⟨175, ausgangsbetragCent, 10000, 11000, 10500, 0⟩ = some 192 := by decide

end AustrianLawLean.WGG.Wiedervermietung

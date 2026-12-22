import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.WGG.Entgelt

/-!
# Gewinnverteilung und gesetzliche Rücklage (§ 10 WGG)

Fassung: RIS, geltende Fassung vom 22. Dezember 2026, CC BY 4.0, WGG (Gesetzesnummer `10011509`): § 10 (`NOR40177533`).

Zitate:
* **§ 10 WGG:**
  * § 10 Abs 1 Satz 1: „Vom Jahresüberschuss nach Berücksichtigung der Gewinnrücklagenveränderung gemäß Abs. 6 darf insgesamt nur ein Betrag ausgeschüttet werden, der, bezogen auf die Summe der eingezahlten Genossenschaftsanteile (Stammkapital, Grundkapital), den im betroffenen Geschäftsjahr zulässigen Zinssatz gemäß § 14 Abs. 1 Z 3 nicht übersteigt (verteilbarer Gewinn).“
  * § 10 Abs 1 Satz 2: „Überdies dürfen die Mitglieder (Genossenschafter, Gesellschafter) vermögensrechtliche Vorteile nur in dem Umfang erhalten, als diese als angemessene Gegenleistung für eine besondere von ihnen erbrachte geldwerte Leistung anzusehen sind.“
  * § 10 Abs 2: „Mitglieder (Genossenschafter, Gesellschafter) einer Bauvereinigung dürfen im Falle ihres Ausscheidens nicht mehr als die eingezahlten Einlagen und ihren Anteil am verteilbaren Gewinn erhalten.“
  * § 10 Abs 3: „Im Fall der Auflösung der Bauvereinigung dürfen deren Mitglieder (Genossenschafter, Gesellschafter) nicht mehr als die von ihnen eingezahlten Einlagen und ihren Anteil am verteilbaren Gewinn erhalten.“
  * § 10 Abs 4: „Als eingezahlt im Sinne der Abs. 1 bis 3 gelten nicht die aus einer Kapitalberichtigung stammenden Beträge.“
  * § 10 Abs 5: „Mitglieder (Genossenschafter, Gesellschafter) können bei Erstellung ihrer Jahresabschlüsse höchstens das anteilige, im Jahresabschluss der Bauvereinigung ausgewiesene Eigenkapital der Bauvereinigung (Grund- bzw. Stammkapital zuzüglich Rücklagen und Bilanzgewinn sowie abzüglich Bilanzverlust) als beizulegenden Wert gemäß § 189a Z 3 UGB der Bauvereinigung heranziehen.“
  * § 10 Abs 6 Satz 1: „Der positive Saldo aus Mehrtilgungen von Fremdfinanzierungen für Bau- und Baunebenkosten gemäß § 13 Abs. 2 und Mindertilgungen von solchen Fremdfinanzierungen ist – soweit im Jahresüberschuss gedeckt – einer gesetzlichen Rücklage (zweckgebundene Rücklage für Kostendeckung) in den Gewinnrücklagen zuzuführen oder diese gesetzliche Rücklage in Höhe eines negativen Saldos aufzulösen.“
  * § 10 Abs 6 Satz 2: „Diese gesetzliche Rücklage darf nicht zu einer Kapitalberichtigung herangezogen werden.“
  * § 10 Abs 6 Satz 3: „Stand und Entwicklung dieser gesetzlichen Rücklage sind im Sinne des § 222 Abs. 2 UGB im Anhang darzustellen und zu erläutern.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Der Zinssatz nach § 14 Abs 1 Z 3 ist in `Entgelt.eigenzinsHoechstBp` gerechnet.

## Rechtsprechung

Abgefragt am 22. Dezember 2026 (RIS Justiz, „WGG §10“, 4 Treffer). VwGH und VfGH nicht abgefragt.

Gerechnet:
* Zu § 10 Abs 2, OGH **RS0083255** (`ECLI:AT:OGH0002:1987:RS0083255`, 15Os131/87; 1987-10-06): »betrifft nur Fälle, in denen die Zahlungen aus dem Vermögen einer gemeinnützigen Bauvereinigung an ein ausscheidendes Mitglied in Betracht kommen« (`hoechstbetragAusscheiden`).

Nicht übernommen:
* OGH **RS0083869**, **RS0083295**, **RS0083289**: Betriebskosten nach WGG 1940 und Wirkung auf Verträge.

## Spannungen

### Höchstbetrag beim Ausscheiden nur für Zahlungen aus dem Vermögen
**Art:** Einschränkung

**Wortlaut:** § 10 Abs 2 „Mitglieder (Genossenschafter, Gesellschafter) einer Bauvereinigung dürfen im Falle ihres Ausscheidens nicht mehr als die eingezahlten Einlagen und ihren Anteil am verteilbaren Gewinn erhalten.“ (`NOR40177533`)

**Rechtsprechung:** OGH 15Os131/87, RS0083255: »Auf die Veräußerung von Aktien oder von Geschäftsanteilen einer GmbH oder Genossenschaft an Dritte hingegen ist dieses Verbot nicht anwendbar.«

**Modell:** folgt dem Rechtssatz (`ausscheiden10_beispiele`): bei Veräußerung an Dritte sagt § 10 Abs 2 nichts (`none`). Der Rechtssatz (1987) sagt nur, dass § 10 Abs 2 nicht gilt; ein Höchstbetrag folgt daraus nicht und wird damit auch nicht ausgeschlossen. Nach der geltenden Fassung bedarf der Erwerb von Anteilen an einer Bauvereinigung in der Rechtsform einer GmbH oder AG der Zustimmung der Landesregierung (§ 10a Abs 1 lit a), die nach § 10a Abs 2 lit a zu untersagen ist, wenn der Kaufpreis die eingezahlten Einlagen übersteigt; keiner Zustimmung bedarf der Erwerb zum Nennwert, der Voraussetzung für die Nutzung einer Wohnung oder eines Geschäftsraumes ist (§ 10a Abs 3). § 10a modelliert `ZustimmungSitzverlegung`.

## Befunde

* **Ausschüttung (`ausschuettung_grenzen`, `verteilbar_nie_ueber_fuenf_vH`):** höchstens der Zinssatz des § 14 Abs 1 Z 3 auf die eingezahlten Anteile (ohne Kapitalberichtigung, Abs 4), nie über 5 vH.
* **Gesetzliche Rücklage (`ruecklagenbewegung_beispiele`, `zufuehrung_nie_ueber`):** Zuführung nur, soweit der Jahresüberschuss reicht.

**Annahmen:** Beträge in Cent, Überschuss als ganze Zahl (auch negativ); der Höchstbetrag der Ausschüttung wird abgerundet (ganze Cent). Eine Rücklage wird nicht negativ. Der Zinssatz folgt der Sekundärmarktrendite des vorangegangenen Kalenderjahres (Eingabe).

## Mutationstest

`tools/mutiere.py`, `-j 2`, 22. Dezember 2026: 39 Mutanten, 36 gültig, 36 getötet, 0 überlebt, 3 ungültig.

## Nicht modelliert

* @nicht-modelliert p10/abs6/satz3: Darstellungs- und Erläuterungspflicht im Anhang ohne Voraussetzung, Zahl oder Ausnahme.
* Die Berechnung von Mehr- und Mindertilgungen (§ 13 Abs 2) und die Bestimmung des Wertes einer besonderen Leistung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 10 WGG, OGH RS0083255 | `ausschuettung_grenzen`, `verteilbar_nie_ueber_fuenf_vH`, `ruecklagenbewegung_beispiele`, `ausscheiden10_beispiele`

namespace AustrianLawLean.WGG.Gewinnverteilung

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.WGG.Entgelt (eigenzinsHoechstBp)

/-! ## § 10 Abs 4 und 6: Eingezahltes und gesetzliche Rücklage -/

/-- § 10 Abs 4: Als eingezahlt im Sinn der Abs 1 bis 3 gelten nicht die aus einer Kapitalberichtigung stammenden Beträge.

    @key p10/abs4 -/
def eingezahlt10 (eingezahltGesamtCent ausKapitalberichtigungCent : Nat) : Nat := eingezahltGesamtCent - ausKapitalberichtigungCent

/-- Berichtigungsbeträge zählen nicht mit. -/
theorem eingezahlt10_beispiele : eingezahlt10 1000 400 = 600 ∧ eingezahlt10 1000 0 = 1000 ∧ eingezahlt10 400 1000 = 0 := by decide

/-- § 10 Abs 6 Satz 1: Ergebnis der Rücklagenveränderung und des Überschusses danach (in Cent; negative Werte sind Fehlbeträge). -/
structure Ruecklagenbewegung where
  zufuehrung : Nat
  aufloesung : Nat
  ueberschussDanach : Int
  deriving DecidableEq, Repr

/-- § 10 Abs 6 Satz 1: Der positive Saldo aus Mehr- und Mindertilgungen ist der gesetzlichen Rücklage zuzuführen, „soweit im Jahresüberschuss gedeckt“
    (Teilbetrag); ein negativer Saldo löst sie in seiner Höhe auf (höchstens bis zu ihrem Stand; Annahme: sie wird nicht negativ). Saldo =
    Mehrtilgungen minus Mindertilgungen.

    @key p10/abs6/satz1 -/
def ruecklagenbewegung (jahresueberschuss saldo : Int) (stand : Nat) : Ruecklagenbewegung :=
  if 0 ≤ saldo then
    let z := min saldo.toNat jahresueberschuss.toNat
    { zufuehrung := z, aufloesung := 0, ueberschussDanach := jahresueberschuss - z }
  else
    let a := min (-saldo).toNat stand
    { zufuehrung := 0, aufloesung := a, ueberschussDanach := jahresueberschuss + a }

/-- Gedeckt, teilweise gedeckt, ohne Überschuss, Auflösung bis zum Stand. -/
theorem ruecklagenbewegung_beispiele :
    ruecklagenbewegung 1000 300 0 = ⟨300, 0, 700⟩ ∧ ruecklagenbewegung 200 300 0 = ⟨200, 0, 0⟩ ∧
    ruecklagenbewegung (-50) 300 0 = ⟨0, 0, -50⟩ ∧ ruecklagenbewegung 1000 0 0 = ⟨0, 0, 1000⟩ ∧
    ruecklagenbewegung 1000 (-300) 500 = ⟨0, 300, 1300⟩ ∧ ruecklagenbewegung 1000 (-300) 100 = ⟨0, 100, 1100⟩ := by decide

/-- Die Zuführung übersteigt nie den Saldo und nie den Überschuss. -/
theorem zufuehrung_nie_ueber (j s : Int) (st : Nat) (h : 0 ≤ s) :
    (ruecklagenbewegung j s st).zufuehrung ≤ s.toNat ∧ (ruecklagenbewegung j s st).zufuehrung ≤ j.toNat := by
  unfold ruecklagenbewegung
  simp only [h, ↓reduceIte]
  exact ⟨Nat.min_le_left _ _, Nat.min_le_right _ _⟩

/-- § 10 Abs 6 Satz 2: Die gesetzliche Rücklage darf nicht zu einer Kapitalberichtigung herangezogen werden; für andere Quellen sagt der Satz nichts.

    @key p10/abs6/satz2 -/
def zuKapitalberichtigungVerwendbar (ausGesetzlicherRuecklage : Bool) : Wertung := if ausGesetzlicherRuecklage then .nein else .offen

/-- Nur die gesetzliche Rücklage ist ausgeschlossen. -/
theorem kapitalberichtigung_beispiele :
    zuKapitalberichtigungVerwendbar true = .nein ∧ zuKapitalberichtigungVerwendbar false = .offen := by decide

/-! ## § 10 Abs 1: verteilbarer Gewinn und Vorteile -/

/-- § 10 Abs 1 Satz 1 mit Abs 4 und § 14 Abs 1 Z 3: Höchstausschüttung: der auf die eingezahlten Anteile (ohne Beträge aus Kapitalberichtigung)
    bezogene Zinssatz des Geschäftsjahres (`Entgelt.eigenzinsHoechstBp` der Sekundärmarktrendite, Hundertstel Prozent), abgerundet, und nicht mehr
    als der Überschuss nach der Rücklagenveränderung. Das ist der „verteilbare Gewinn“.

    @key p10/abs1/satz1 -/
def verteilbarerGewinn (eingezahltCent ausKapitalberichtigungCent rendite : Nat) (ueberschussDanach : Int) : Nat :=
  min (eingezahlt10 eingezahltCent ausKapitalberichtigungCent * eigenzinsHoechstBp rendite / 10000) ueberschussDanach.toNat

/-- 3,5 vH (niedrige Rendite) und 5 vH (hohe Rendite); der Überschuss begrenzt; Berichtigungsbeträge zählen nicht. -/
theorem verteilbarerGewinn_beispiele :
    verteilbarerGewinn 1000000 0 0 100000 = 35000 ∧ verteilbarerGewinn 1000000 0 700 100000 = 50000 ∧
    verteilbarerGewinn 1000000 0 450 100000 = 35000 ∧ verteilbarerGewinn 1000000 0 451 100000 = 35100 ∧
    verteilbarerGewinn 1000000 0 0 100 = 100 ∧ verteilbarerGewinn 1000000 0 0 (-100) = 0 ∧
    verteilbarerGewinn 1000000 400000 0 100000 = 21000 := by decide

/-- § 10 Abs 1 Satz 1: Eine höhere Ausschüttung aus dem Überschuss ist ausgeschlossen; innerhalb der Grenze folgt daraus allein nichts.

    @key p10/abs1/satz1 -/
def ausschuettungZulaessig1 (betragCent eingezahltCent ausKapitalberichtigungCent rendite : Nat) (ueberschussDanach : Int) : Wertung :=
  if verteilbarerGewinn eingezahltCent ausKapitalberichtigungCent rendite ueberschussDanach < betragCent then .nein else .offen

/-- Die Grenze beidseitig. -/
theorem ausschuettung_grenzen :
    ausschuettungZulaessig1 35000 1000000 0 0 100000 = .offen ∧ ausschuettungZulaessig1 35001 1000000 0 0 100000 = .nein ∧
    ausschuettungZulaessig1 1 1000000 0 0 0 = .nein ∧ ausschuettungZulaessig1 21000 1000000 400000 0 100000 = .offen ∧
    ausschuettungZulaessig1 21001 1000000 400000 0 100000 = .nein := by decide

/-- Die Ausschüttung aus dem Überschuss übersteigt nie fünf vom Hundert der eingezahlten Anteile ohne Kapitalberichtigung. -/
theorem verteilbar_nie_ueber_fuenf_vH (e k r : Nat) (u : Int) : verteilbarerGewinn e k r u ≤ eingezahlt10 e k * 500 / 10000 := by
  unfold verteilbarerGewinn
  refine Nat.le_trans (Nat.min_le_left _ _) ?_
  exact Nat.div_le_div_right (Nat.mul_le_mul_left _ (WGG.Entgelt.eigenzins_zwischen r).2)

/-- § 10 Abs 1 Satz 2: Vermögensrechtliche Vorteile nur in dem Umfang, in dem sie angemessene Gegenleistung für eine besondere geldwerte Leistung sind.
    `angemessen`: Wert dieser Gegenleistung (`none`: nicht festgestellt); Ergebnis: der zulässige Teil.

    @key p10/abs1/satz2 -/
def zulaessigerVorteil (vorteilCent : Nat) (angemessen : Option Nat) : Option Nat := angemessen.map (fun a => min vorteilCent a)

/-- Teilweise zulässig; ohne Gegenleistung nichts. -/
theorem vorteil10_beispiele :
    zulaessigerVorteil 100 (some 60) = some 60 ∧ zulaessigerVorteil 100 (some 100) = some 100 ∧ zulaessigerVorteil 100 (some 150) = some 100 ∧
    zulaessigerVorteil 100 (some 0) = some 0 ∧ zulaessigerVorteil 100 none = none := by decide

/-! ## § 10 Abs 2, 3 und 5 -/

/-- Woher die Zahlung an ein Mitglied kommt (RS0083255). -/
inductive Zahlungsweg where
  | ausDemVermoegenDerBauvereinigung
  /-- Veräußerung von Aktien oder Geschäftsanteilen an Dritte. -/
  | veraeusserungAnDritte
  deriving DecidableEq, Repr

/-- § 10 Abs 2 mit RS0083255: Höchstbetrag beim Ausscheiden: eingezahlte Einlagen (Abs 4) und Anteil am verteilbaren Gewinn. Der Rechtssatz beschränkt
    das auf Zahlungen aus dem Vermögen; bei Veräußerung an Dritte sagt § 10 Abs 2 nichts (`none`). Für solche Veräußerungen kann § 10a Abs 1 lit a mit
    Abs 2 lit a gelten (Zustimmung der Landesregierung bei GmbH- und AG-Anteilen, Untersagung bei Kaufpreis über den eingezahlten Einlagen; Ausnahme
    Abs 3); § 10a modelliert
    `ZustimmungSitzverlegung`.

    @key p10/abs2 -/
def hoechstbetragAusscheiden (w : Zahlungsweg) (einlagenCent ausKapitalberichtigungCent gewinnanteilCent : Nat) : Option Nat :=
  match w with
  | .ausDemVermoegenDerBauvereinigung => some (eingezahlt10 einlagenCent ausKapitalberichtigungCent + gewinnanteilCent)
  | .veraeusserungAnDritte => none

/-- Die zwei Wege. -/
theorem ausscheiden10_beispiele :
    hoechstbetragAusscheiden .ausDemVermoegenDerBauvereinigung 1000 200 50 = some 850 ∧
    hoechstbetragAusscheiden .veraeusserungAnDritte 1000 200 50 = none := by decide

/-- § 10 Abs 3: Bei Auflösung höchstens die eingezahlten Einlagen (Abs 4) und der Anteil am verteilbaren Gewinn.

    @key p10/abs3 -/
def hoechstbetragAufloesung (einlagenCent ausKapitalberichtigungCent gewinnanteilCent : Nat) : Nat :=
  eingezahlt10 einlagenCent ausKapitalberichtigungCent + gewinnanteilCent

/-- Der Höchstbetrag rechnet die Einlagen ohne die Berichtigungsbeträge (ausgewiesen: entfaltet die Definition). -/
theorem aufloesung_ohne_berichtigung (e k g : Nat) : hoechstbetragAufloesung e k g = (e - k) + g := rfl

/-- Zahlenbeispiele. -/
theorem aufloesung10_beispiele : hoechstbetragAufloesung 1000 200 50 = 850 ∧ hoechstbetragAufloesung 1000 0 0 = 1000 := by decide

/-- § 10 Abs 5: Die Bilanzbestandteile der Bauvereinigung (Cent). -/
structure Eigenkapital5 where
  nennkapital : Int
  ruecklagen : Int
  bilanzgewinn : Int
  bilanzverlust : Int

/-- § 10 Abs 5: ausgewiesenes Eigenkapital. -/
def eigenkapitalBetrag (e : Eigenkapital5) : Int := e.nennkapital + e.ruecklagen + e.bilanzgewinn - e.bilanzverlust

/-- § 10 Abs 5: Darf das Mitglied bei seinem Jahresabschluss diesen beizulegenden Wert ansetzen? Höchstens sein Anteil (`zaehler/nenner`) am
    Eigenkapital; `nenner` 0 ist unmöglich (`offen`). Darunter ist nach dem Absatz zulässig.

    @key p10/abs5 -/
def beizulegenderWertZulaessig (wert : Int) (zaehler nenner : Nat) (e : Eigenkapital5) : Wertung :=
  if nenner = 0 then .offen
  else Wertung.ofBool (decide (wert * nenner ≤ eigenkapitalBetrag e * zaehler))

/-- Ein Viertel Anteil, Grenze beidseitig; der Verlust wird abgezogen. -/
theorem beizulegend_grenzen :
    beizulegenderWertZulaessig 250 1 4 ⟨800, 100, 200, 100⟩ = .ja ∧ beizulegenderWertZulaessig 251 1 4 ⟨800, 100, 200, 100⟩ = .nein ∧
    beizulegenderWertZulaessig 1 1 0 ⟨800, 100, 200, 100⟩ = .offen ∧ beizulegenderWertZulaessig 0 1 1 ⟨0, 0, 0, 10⟩ = .nein ∧
    beizulegenderWertZulaessig 500 2 4 ⟨800, 100, 200, 100⟩ = .ja ∧ beizulegenderWertZulaessig 501 2 4 ⟨800, 100, 200, 100⟩ = .nein := by decide

end AustrianLawLean.WGG.Gewinnverteilung

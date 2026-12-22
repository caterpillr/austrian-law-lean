import AustrianLawLean.Grundlagen.Wertung

/-!
# Überlassungen nach einem Sanierungserwerb (§ 20a WGG)

Fassung: RIS, geltende Fassung vom 22. Dezember 2026, CC BY 4.0, WGG (Gesetzesnummer `10011509`): § 20a (`NOR12159405`).

Zitate:
* **§ 20a WGG:**
  * § 20a Satz 1: „Die Überlassung des Gebrauches einer Wohnung oder eines Geschäftsraumes aus dem Titel eines Miet- oder sonstigen Nutzungsvertrages in einer Baulichkeit, die von einer Bauvereinigung zum Zwecke der Sanierung größeren Umfanges (§ 2 Z 1 zweiter Satz und § 13 Abs. 8) im Eigentum (Baurecht) erworben wurde, unterliegt im Umfang des § 20 den Bestimmungen dieses Bundesgesetzes, wenn“
  * § 20a Z 1: „an der Wohnung oder am Geschäftsraum im Zeitpunkt des Erwerbes kein aufrechtes Miet- oder sonstiges Nutzungsverhältnis bestanden hat oder“
  * § 20a Z 2: „ein an der Wohnung oder dem Geschäftsraum vor dem Erwerb begründetes Miet- oder sonstiges Nutzungsverhältnis nach dem Erwerb aufgelöst worden ist oder“
  * § 20a Z 3: „der Mieter oder sonstige Nutzungsberechtigte der Umwandlung seines Miet- oder sonstigen Nutzungsverhältnisses in ein solches nach den Bestimmungen dieses Bundesgesetzes – nach schriftlicher, verständlicher Information über die daraus entstehenden Rechtsfolgen – schriftlich zugestimmt hat.“

## Rechtsprechung

Abgefragt am 22. Dezember 2026 (RIS Justiz): „WGG §20a“ (2 Treffer, beide gelesen). VwGH und VfGH nicht abgefragt.

Nicht übernommen:
* OGH **RS0111649**: betrifft die Verdrängung des MRG durch § 20 Abs 1 Z 1, nicht die Voraussetzungen des § 20a.
* OGH **RS0105000**: betrifft § 20 Abs 1 und Z 3 bei nicht selbst errichteten Baulichkeiten in der Fassung des 2. WÄG, nicht die Fälle des § 20a.

## Spannungen

**Wortlautfragen:**
* ‚im Umfang des § 20‘: welche Bestimmungen dann gelten, regelt § 20 und ist hier nicht gerechnet.
* Z 2 verlangt ein vor dem Erwerb begründetes und danach aufgelöstes Verhältnis; ob eine Auflösung am Erwerbstag zählt, sagt der Text nicht.

## Befunde

* **Drei Wege (`faelle20a_tragen_allein`):** jeder der drei Fälle trägt allein.
* **Zustimmung nur informiert (`zustimmungZ3_merkmale`):** die Information muss schriftlich, verständlich und vor der Zustimmung erfolgen.

**Annahmen:** Der Zweck der Sanierung und die Art des Erwerbs sind Tatsachen. Dass die Information vor der Zustimmung liegt, folgt aus dem Wort ‚nach‘.

## Mutationstest

`tools/mutiere.py`, `-j 2`, 22. Dezember 2026: 23 Mutanten, 23 gültig, 19 getötet, 4 überlebt, 0 ungültig. Überlebt sind Änderungen am Beispielwert `ohneFall20a` in Feldern, die dort schon durch ein anderes Feld verneint sind.

## Nicht modelliert

* Welche Bestimmungen im Einzelnen gelten (§ 20); siehe `WGG.Mietrecht`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 20a WGG | `faelle20a_tragen_allein`, `zustimmungZ3_merkmale`, `merkmale20a`

namespace AustrianLawLean.WGG.Sanierungserwerb

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## § 20a: erfasste Überlassungen nach einem Sanierungserwerb -/

/-- § 20a Satz 1: die Merkmale, die alle Fälle teilen: Der Erwerb im Eigentum (Baurecht) geschah zum Zwecke der Sanierung größeren Umfanges
    (§ 2 Z 1 zweiter Satz und § 13 Abs 8), und der Gebrauch wird aus dem Titel eines Miet- oder sonstigen Nutzungsvertrages überlassen. -/
structure Sanierungserwerb20a where
  zurSanierungGroesserenUmfangs : Bool
  alsEigentumOderBaurechtErworben : Bool
  ueberlassungAusNutzungsvertrag : Bool
  deriving Repr

/-- § 20a Z 3: die Zustimmung zur Umwandlung. -/
structure Umwandlung20a where
  informiertSchriftlich : Bool
  verstaendlich : Wertung
  ueberRechtsfolgen : Bool
  vorZustimmung : Bool
  zustimmungSchriftlich : Bool
  deriving Repr

/-- § 20a Z 1 und Z 2: die Lage des Gegenstandes. -/
structure Wohnungslage20a where
  keinAufrechtesVerhaeltnisBeiErwerb : Bool
  vorErwerbBegruendet : Bool
  nachErwerbAufgeloest : Bool
  umwandlung : Umwandlung20a
  deriving Repr

/-- § 20a Z 3: Zustimmung nach schriftlicher, verständlicher Information über die Rechtsfolgen, schriftlich; die Verständlichkeit ist Wertung.

    @key p20a/z3 -/
def zustimmungNachZ3 (u : Umwandlung20a) : Wertung :=
  Wertung.und (Wertung.ofBool (u.informiertSchriftlich && u.ueberRechtsfolgen && u.vorZustimmung && u.zustimmungSchriftlich)) u.verstaendlich

/-- § 20a Z 1 bis 3, durch ‚oder‘ verbunden: Z 1 kein aufrechtes Verhältnis beim Erwerb, Z 2 ein vorher begründetes nach dem Erwerb
    aufgelöstes, Z 3 die Zustimmung.

    @key p20a/z1 p20a/z2 -/
def fallNach20a (l : Wohnungslage20a) : Wertung :=
  Wertung.oder (Wertung.ofBool (l.keinAufrechtesVerhaeltnisBeiErwerb || (l.vorErwerbBegruendet && l.nachErwerbAufgeloest)))
    (zustimmungNachZ3 l.umwandlung)

/-- § 20a Satz 1: Unterliegt die Überlassung im Umfang des § 20 dem WGG? ja, wenn Erwerbszweck, Erwerbsart und Titel vorliegen und einer der
    Fälle. Sonst sagt der Satz nichts (offen): er nennt eine hinreichende Bedingung, und ob § 20 aus anderem Grund gilt, sagt er nicht.

    @key p20a/t1/satz1 -/
def unterliegtNach20a (e : Sanierungserwerb20a) (l : Wohnungslage20a) : Wertung :=
  if e.zurSanierungGroesserenUmfangs && e.alsEigentumOderBaurechtErworben && e.ueberlassungAusNutzungsvertrag
      && fallNach20a l == .ja then .ja else .offen

/-! ## Sätze -/

/-- Beispiel: alles erfüllt außer den Fällen. -/
def muster20a : Sanierungserwerb20a := ⟨true, true, true⟩

/-- Beispiel: Zustimmung nach Z 3 mit allen Merkmalen. -/
def musterUmwandlung20a : Umwandlung20a := ⟨true, .ja, true, true, true⟩

/-- Beispiel: keine Voraussetzung eines Falls. -/
def ohneFall20a : Wohnungslage20a := ⟨false, false, false, ⟨false, .ja, true, true, true⟩⟩

/-- Jedes Merkmal der Zustimmung ist nötig; die Verständlichkeit kann offen bleiben. -/
theorem zustimmungZ3_merkmale :
    zustimmungNachZ3 musterUmwandlung20a = .ja ∧
    zustimmungNachZ3 { musterUmwandlung20a with informiertSchriftlich := false } = .nein ∧
    zustimmungNachZ3 { musterUmwandlung20a with verstaendlich := .nein } = .nein ∧
    zustimmungNachZ3 { musterUmwandlung20a with verstaendlich := .offen } = .offen ∧
    zustimmungNachZ3 { musterUmwandlung20a with ueberRechtsfolgen := false } = .nein ∧
    zustimmungNachZ3 { musterUmwandlung20a with vorZustimmung := false } = .nein ∧
    zustimmungNachZ3 { musterUmwandlung20a with zustimmungSchriftlich := false } = .nein := by decide

/-- Jeder Fall trägt allein; ohne Fall bleibt es offen. -/
theorem faelle20a_tragen_allein :
    unterliegtNach20a muster20a { ohneFall20a with keinAufrechtesVerhaeltnisBeiErwerb := true } = .ja ∧
    unterliegtNach20a muster20a { ohneFall20a with vorErwerbBegruendet := true, nachErwerbAufgeloest := true } = .ja ∧
    unterliegtNach20a muster20a { ohneFall20a with vorErwerbBegruendet := true } = .offen ∧
    unterliegtNach20a muster20a { ohneFall20a with nachErwerbAufgeloest := true } = .offen ∧
    unterliegtNach20a muster20a { ohneFall20a with umwandlung := musterUmwandlung20a } = .ja ∧
    unterliegtNach20a muster20a ohneFall20a = .offen := by decide

/-- Jedes gemeinsame Merkmal ist nötig. -/
theorem merkmale20a :
    let l := { ohneFall20a with keinAufrechtesVerhaeltnisBeiErwerb := true }
    unterliegtNach20a { muster20a with zurSanierungGroesserenUmfangs := false } l = .offen ∧
    unterliegtNach20a { muster20a with alsEigentumOderBaurechtErworben := false } l = .offen ∧
    unterliegtNach20a { muster20a with ueberlassungAusNutzungsvertrag := false } l = .offen := by decide

end AustrianLawLean.WGG.Sanierungserwerb

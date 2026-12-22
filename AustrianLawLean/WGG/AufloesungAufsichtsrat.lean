import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.WGG.Gewinnverteilung

/-!
# Auflösung, Verschmelzung und Aufsichtsrat (§§ 11, 12 WGG)

Fassung: RIS, geltende Fassung vom 22. Dezember 2026, CC BY 4.0, WGG (Gesetzesnummer `10011509`): § 11 (`NOR40208437`), § 12 (`NOR12148578`).

Zitate:
* **§ 11 WGG:**
  * § 11 Abs 1: „Bei Auflösung einer Bauvereinigung ist das nach Rückzahlung der Anteile an die Mitglieder (Gesellschafter, Genossenschafter) verbleibende Restvermögen für Zwecke des gemeinnützigen Wohnungswesens zu verwenden.“
  * § 11 Abs 2 Satz 1: „Die Bestimmungen über die Verwendung des Restvermögens trifft die Landesregierung nach Anhörung der Organe der zu liquidierenden Bauvereinigung, des zuständigen Revisionsverbandes und der nach dem Sitz der zu liquidierenden Bauvereinigung zuständigen Finanzbehörde unter Bedachtnahme auf die Bestimmungen des Genossenschaftsvertrages (Gesellschaftsvertrag, Satzung).“
  * § 11 Abs 2 Satz 2: „Der Rechtsträger, dem das Restvermögen zufällt, hat Rechte und Verpflichtungen, insbesondere jene, die sich aus den §§ 14 und 17 ergeben, zu übernehmen.“
  * § 11 Abs 3: „Verschmelzungsverträge einer Bauvereinigung mit anderen Unternehmungen sind rechtsunwirksam, wenn die aufnehmende oder neugebildete Unternehmung nicht gemeinnützig auf Grund dieses Bundesgesetzes ist.“
  * § 11 Abs 4: „Auf gemeinnützige Bauvereinigungen sind das Spaltungsgesetz – SpaltG, BGBl. Nr. 304/1996, sowie das Genossenschaftsspaltungsgesetz – GenSpaltG, BGBl. I Nr. 69/2018, nicht anzuwenden.“
* **§ 12 WGG:**
  * § 12: „Gemeinnützige Bauvereinigungen müssen, sofern nicht schon in anderen Rechtsvorschriften die Einrichtung eines Aufsichtsrates vorgesehen ist, einen aus mindestens drei Mitgliedern bestehenden Aufsichtsrat haben.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Die Höchstrückzahlung an Mitglieder bei Auflösung (§ 10 Abs 3) rechnet `Gewinnverteilung.hoechstbetragAufloesung`.

## Rechtsprechung

Abgefragt am 22. Dezember 2026 (RIS Justiz): „WGG §11“ (4 Treffer), „WGG §12“ (3 Treffer). VwGH und VfGH nicht abgefragt.

Nicht übernommen:
* OGH **RS0083869**, **RS0083295**, **RS0083289**: Betriebskosten nach dem WGG 1940 und Wirkung auf Verträge, kein Inhalt zu §§ 11 und 12.
* OGH **RS0083255**: zum Ausscheiden nach § 10 Abs 2, gerechnet in `Gewinnverteilung.hoechstbetragAusscheiden`.

## Spannungen

**Wortlautfragen:**
* § 11 Abs 2 Satz 2 nennt die §§ 14 und 17 nur „insbesondere“; welche weiteren Rechte und Pflichten übergehen, sagt der Satz nicht (`restvermoegen_uebernahme_beispiele`).
* § 11 Abs 1 spricht vom Restvermögen nach Rückzahlung der Anteile; § 10 Abs 3 deckelt die Rückzahlung einschließlich des Anteils am verteilbaren Gewinn (`restvermoegen_mindestens`).

## Befunde

* **Restvermögen (`restvermoegen_mindestens`):** Hält die Bauvereinigung die Grenze des § 10 Abs 3 ein, bleibt mindestens das Vermögen abzüglich dieses Betrags für gemeinnützige Zwecke.
* **Aufsichtsrat (`aufsichtsrat_erfuellt_gdw`):** Ohne andere Vorschrift genau dann erfüllt, wenn er mindestens drei Mitglieder hat.

**Annahmen:** Beträge in Cent. Ob andere Vorschriften einen Aufsichtsrat vorsehen und ob eine Unternehmung auf Grund des WGG gemeinnützig ist, ist Eingabe. Die Verschmelzung mit anderen Unternehmungen braucht daneben § 10a (`ZustimmungSitzverlegung`, im selben Paket; die beiden Module rechnen getrennt).

## Mutationstest

`tools/mutiere.py`, `-j 2`, 22. Dezember 2026: 28 Mutanten, 28 gültig, 28 getötet, 0 überlebt. `restvermoegen_mindestens` ohne brechenden Mutanten des Werkzeugs; ein Mutant von Hand (Subtraktion vertauscht) bricht den Satz.

## Nicht modelliert

* Die Landesregierung bestimmt die Verwendung nach ihrem Ermessen; das Ergebnis der Bestimmung ist nicht modelliert.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 11, 12 WGG | `restvermoegen_mindestens`, `verschmelzung_spaltung_beispiele`, `aufsichtsrat_erfuellt_gdw`

namespace AustrianLawLean.WGG.AufloesungAufsichtsrat

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.WGG.Gewinnverteilung (hoechstbetragAufloesung eingezahlt10)

/-! ## § 11 Abs 1: Restvermögen -/

/-- § 11 Abs 1: Restvermögen in Cent: Vermögen nach Rückzahlung der Anteile an die Mitglieder.

    @key p11/abs1 -/
def restvermoegen (vermoegenCent rueckzahlungCent : Nat) : Nat := vermoegenCent - rueckzahlungCent

/-- § 10 Abs 3 (`Gewinnverteilung.hoechstbetragAufloesung`): Zahlt die Bauvereinigung nicht mehr zurück als dort erlaubt, bleibt
    mindestens das Vermögen abzüglich dieses Höchstbetrags für die Zwecke des Abs 1. -/
theorem restvermoegen_mindestens (v r e k g : Nat) (h : r ≤ hoechstbetragAufloesung e k g) :
    v - hoechstbetragAufloesung e k g ≤ restvermoegen v r := by
  unfold restvermoegen
  omega

/-- § 11 Abs 1: Verwendung des Restvermögens. -/
inductive Zweck where
  | gemeinnuetzigesWohnungswesen
  | sonstiger
  deriving DecidableEq, Repr

/-- § 11 Abs 1 („für Zwecke des gemeinnützigen Wohnungswesens zu verwenden“): Darf das Restvermögen für diesen Zweck verwendet werden?

    @key p11/abs1 -/
def verwendungZulaessig : Zweck → Wertung
  | .gemeinnuetzigesWohnungswesen => .ja
  | .sonstiger => .nein

/-- Zahlenbeispiel: 1.000 Cent Vermögen, 850 Cent Höchstrückzahlung. -/
theorem restvermoegen_beispiele :
    restvermoegen 1000 (hoechstbetragAufloesung 1000 200 50) = 150 ∧ restvermoegen 1000 1000 = 0 ∧
    verwendungZulaessig .gemeinnuetzigesWohnungswesen = .ja ∧ verwendungZulaessig .sonstiger = .nein := by decide

/-! ## § 11 Abs 2: Bestimmung durch die Landesregierung und Übernahme -/

/-- § 11 Abs 2 Satz 1: was der Bestimmung vorausgehen muss. -/
inductive Voraussetzung where
  | anhoerungOrgane
  | anhoerungRevisionsverband
  | anhoerungFinanzbehoerde
  | bedachtnahmeAufVertrag
  deriving DecidableEq, Repr

/-- § 11 Abs 2 Satz 1: der Stand der Anhörungen. -/
structure Anhoerungen where
  organe : Bool
  revisionsverband : Bool
  finanzbehoerde : Bool
  bedachtnahmeAufVertrag : Bool

/-- § 11 Abs 2 Satz 1: Welche Voraussetzungen der Bestimmung der Landesregierung fehlen?

    @key p11/abs2/satz1 -/
def fehlt (a : Anhoerungen) : List Voraussetzung :=
  (if a.organe then [] else [.anhoerungOrgane]) ++ (if a.revisionsverband then [] else [.anhoerungRevisionsverband]) ++
  (if a.finanzbehoerde then [] else [.anhoerungFinanzbehoerde]) ++
  (if a.bedachtnahmeAufVertrag then [] else [.bedachtnahmeAufVertrag])

/-- Jede Voraussetzung einzeln. -/
theorem anhoerungen_fehlt_beispiele :
    fehlt ⟨true, true, true, true⟩ = [] ∧ fehlt ⟨false, true, true, true⟩ = [.anhoerungOrgane] ∧
    fehlt ⟨true, false, true, true⟩ = [.anhoerungRevisionsverband] ∧ fehlt ⟨true, true, false, true⟩ = [.anhoerungFinanzbehoerde] ∧
    fehlt ⟨true, true, true, false⟩ = [.bedachtnahmeAufVertrag] := by decide

/-- § 11 Abs 2 Satz 2: woraus sich eine Pflicht ergibt. -/
inductive Pflichtquelle where
  | paragraph14
  | paragraph17
  | andere
  deriving DecidableEq, Repr

/-- § 11 Abs 2 Satz 2: Der Empfänger des Restvermögens hat „Rechte und Verpflichtungen, insbesondere jene, die sich aus den §§ 14 und 17
    ergeben, zu übernehmen“; welche anderen, sagt der Satz nicht.

    @key p11/abs2/satz2 -/
def zuUebernehmen : Pflichtquelle → Wertung
  | .paragraph14 | .paragraph17 => .ja
  | .andere => .offen

/-- §§ 14 und 17 sind genannt. -/
theorem restvermoegen_uebernahme_beispiele :
    zuUebernehmen .paragraph14 = .ja ∧ zuUebernehmen .paragraph17 = .ja ∧ zuUebernehmen .andere = .offen := by decide

/-! ## § 11 Abs 3 und 4: Verschmelzung und Spaltung -/

/-- § 11 Abs 3: Sind Verschmelzungsverträge unwirksam, weil die aufnehmende oder neugebildete Unternehmung nicht auf Grund des WGG
    gemeinnützig ist? Ist sie es, ergibt sich daraus nichts.

    @key p11/abs3 -/
def verschmelzungUnwirksam (ergebnisGemeinnuetzig : Bool) : Wertung := if ergebnisGemeinnuetzig then .offen else .ja

/-- § 11 Abs 4: die Spaltungsgesetze. -/
inductive Spaltungsrecht where
  | spaltungsgesetz
  | genossenschaftsspaltungsgesetz
  | anderes
  deriving DecidableEq, Repr

/-- § 11 Abs 4: SpaltG und GenSpaltG sind auf gemeinnützige Bauvereinigungen nicht anzuwenden.

    @key p11/abs4 -/
def spaltungsrechtAnwendbar (gemeinnuetzig : Bool) (g : Spaltungsrecht) : Wertung :=
  if gemeinnuetzig && g != .anderes then .nein else .offen

/-- Verschmelzung und Spaltung. -/
theorem verschmelzung_spaltung_beispiele :
    verschmelzungUnwirksam false = .ja ∧ verschmelzungUnwirksam true = .offen ∧
    spaltungsrechtAnwendbar true .spaltungsgesetz = .nein ∧ spaltungsrechtAnwendbar true .genossenschaftsspaltungsgesetz = .nein ∧
    spaltungsrechtAnwendbar true .anderes = .offen ∧ spaltungsrechtAnwendbar false .spaltungsgesetz = .offen := by decide

/-! ## § 12: Aufsichtsrat -/

/-- § 12: Ergebnis. -/
inductive Aufsichtsratergebnis where
  | erfuellt
  | verletzt
  /-- Schon nach anderen Rechtsvorschriften vorgesehen: § 12 verlangt dann nichts. -/
  | nachAnderenVorschriften
  deriving DecidableEq, Repr

/-- § 12: mindestens drei Mitglieder, „sofern nicht schon in anderen Rechtsvorschriften die Einrichtung eines Aufsichtsrates vorgesehen ist“.
    mitglieder: Zahl der Aufsichtsratsmitglieder (0: keiner).

    @key p12/t1 -/
def aufsichtsrat (anderswoVorgesehen : Bool) (mitglieder : Nat) : Aufsichtsratergebnis :=
  if anderswoVorgesehen then .nachAnderenVorschriften
  else if 3 ≤ mitglieder then .erfuellt else .verletzt

/-- Grenze beidseitig. -/
theorem aufsichtsrat_grenzen :
    aufsichtsrat false 2 = .verletzt ∧ aufsichtsrat false 3 = .erfuellt ∧ aufsichtsrat false 0 = .verletzt ∧
    aufsichtsrat true 0 = .nachAnderenVorschriften := by decide

/-- § 12: Ohne andere Vorschrift ist die Pflicht genau dann erfüllt, wenn es mindestens drei Mitglieder sind. -/
theorem aufsichtsrat_erfuellt_gdw (n : Nat) : aufsichtsrat false n = .erfuellt ↔ 3 ≤ n := by
  unfold aufsichtsrat
  by_cases h : 3 ≤ n <;> simp [h]

end AustrianLawLean.WGG.AufloesungAufsichtsrat

import AustrianLawLean.ArbVG.Betriebsrat

/-!
# Zu bildende Organe und Beschlüsse der Betriebsversammlung (§§ 40, 49, 123 ArbVG)

Fassung: RIS, geltende Fassung am 26. Dezember 2026. Arbeitsverfassungsgesetz (ArbVG), Gesetzesnummer `10008329`: § 40 (`NOR40091855`),
§ 49 (`NOR40229114`), § 123 (`NOR40123103`).

Ergänzt `ArbVG.Betriebsrat` (Schwelle, Organisation).

Zitate:
* **§ 40 Abs 4 Satz 1 ArbVG:** „Wenn ein Unternehmen mehrere Betriebe umfaßt, die eine wirtschaftliche Einheit bilden und vom Unternehmen zentral verwaltet werden, so sind folgende Organe zu bilden:“
* **§ 49 Abs 3 Satz 1 ArbVG** (Auszug): „[…] so ist eine halbe Stunde zuzuwarten; nach Ablauf dieser Zeit ist die Betriebsversammlung ohne Rücksicht auf die Zahl der anwesenden stimmberechtigten Arbeitnehmer beschlußfähig.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Suche »ArbVG §49 Abs3« (Normsuche, Gericht Justiz): 0 Treffer. Zu § 49 siehe auch den Rechtssatz im Kopf von `Belegschaft37` (Teilversammlungen).

## Befunde

* **Organe (`arbvg_organe_beispiele`):** Getrennte Betriebsräte bringen Gruppenversammlungen und Betriebsausschuss mit sich; bei gemeinsamem Betriebsrat gibt es sie nicht.
* **Beschlussfähigkeit (`arbvg_beschluss_beispiele`):** Nach einer halben Stunde genügt jede Anwesenheit, außer beim gemeinsamen Betriebsrat, bei Umlage, Enthebung und Fortsetzung der Funktion.

**Annahmen:** „Mindestens die Hälfte“ und „mindestens ein Drittel“ zählen die Stimmberechtigten. Die Zweidrittelmehrheit beim gemeinsamen Betriebsrat misst
sich an den aktiv Wahlberechtigten der jeweiligen Gruppe.

## Nicht modelliert

* Die Teilversammlungen und das Verfahren der Abstimmung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 40, 49, 123 ArbVG | `arbvg_organe_beispiele`, `arbvg_beschluss_beispiele`

namespace AustrianLawLean.ArbVG.OrganBildung40

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.ArbVG.Betriebsrat (BrOrganisation)

/-- Organe der Arbeitnehmerschaft nach § 40 Abs 2 bis 4. -/
inductive Organ where
  | betriebshauptversammlung
  | gruppenversammlungen
  | betriebsversammlung
  | wahlvorstaende
  | betriebsraeteJeGruppe
  | betriebsrat
  | betriebsausschuss
  | rechnungspruefer
  | wahlvorstandZentral
  | zentralbetriebsrat
  | betriebsraeteversammlung
  deriving DecidableEq, Repr

/-- **§ 40 Abs 2 und 3:** Welche Organe sind im Betrieb zu bilden? Bei offener Organisation steht es nicht fest.
@key p40/abs2/satz1
@key p40/abs2/z1
@key p40/abs2/z2
@key p40/abs2/z3
@key p40/abs2/z4
@key p40/abs2/z5
@key p40/abs2/z6
@key p40/abs3/satz1
@key p40/abs3/z1
@key p40/abs3/z2
@key p40/abs3/z3
@key p40/abs3/z4 -/
def betriebsOrgane : BrOrganisation → Option (List Organ)
  | .keineOrgane => some []
  | .getrennteBetriebsraete => some [.betriebshauptversammlung, .gruppenversammlungen, .wahlvorstaende, .betriebsraeteJeGruppe, .betriebsausschuss, .rechnungspruefer]
  | .gemeinsamerBetriebsrat => some [.betriebsversammlung, .wahlvorstaende, .betriebsrat, .rechnungspruefer]
  | .offen => none

/-- **§ 40 Abs 4:** Sind Unternehmensorgane zu bilden? Bei mehreren Betrieben, die eine wirtschaftliche Einheit bilden und zentral verwaltet werden.
@key p40/abs4/satz1
@key p40/abs4/z1
@key p40/abs4/z2
@key p40/abs4/z3
@key p40/abs4/z4
@nicht-modelliert p40/abs4a: Kann-Bestimmung mit Verweis auf § 88a; die Konzernvertretung ist in `ArbVG.Konzernvertretung88a` gerechnet.
@nicht-modelliert p40/abs4b: Verweis auf den V. Teil; die Pflicht wird nach dessen Regeln in `ArbVG.EuropaGeltung171` gerechnet.
@nicht-modelliert p40/abs4c/satz1: Verweis auf den VI. Teil; dessen Regeln sind in `ArbVG.SeGeltung208` gerechnet.
@nicht-modelliert p40/abs4c/satz2: Verweis auf den VI. Teil; dessen Regeln sind in `ArbVG.SeGeltung208` gerechnet.
@nicht-modelliert p40/abs4c/satz3: Verweis auf den VI. Teil; dessen Regeln sind in `ArbVG.SeGeltung208` gerechnet.
@nicht-modelliert p40/abs4d/satz1: Verweis auf den VII. Teil; dessen Regeln sind in `ArbVG.EuropaeischeGenossenschaft254` gerechnet.
@nicht-modelliert p40/abs4d/satz2: Verweis auf den VII. Teil; dessen Regeln sind in `ArbVG.EuropaeischeGenossenschaft254` gerechnet.
@nicht-modelliert p40/abs4d/satz3: Verweis auf den VII. Teil; dessen Regeln sind in `ArbVG.EuropaeischeGenossenschaft254` gerechnet.
@nicht-modelliert p40/abs4e/satz1: Verweis auf den VIII. Teil; dessen Regeln sind in `ArbVG.MitbestimmungUmgruendung258` gerechnet.
@nicht-modelliert p40/abs4e/satz2: Verweis auf den VIII. Teil; dessen Regeln sind in `ArbVG.MitbestimmungUmgruendung258` gerechnet.
@nicht-modelliert p40/abs4e/satz3: Verweis auf den VIII. Teil; dessen Regeln sind in `ArbVG.MitbestimmungUmgruendung258` gerechnet. -/
def unternehmensOrgane (mehrereBetriebe wirtschaftlicheEinheit zentralVerwaltet : Wertung) : Wertung :=
  und mehrereBetriebe (und wirtschaftlicheEinheit zentralVerwaltet)

/-- Die Unternehmensorgane nach § 40 Abs 4 Z 1 bis 4. -/
def organeDesUnternehmens : List Organ := [.wahlvorstandZentral, .zentralbetriebsrat, .betriebsraeteversammlung, .rechnungspruefer]

/-- Organe der Jugendlichen im Betrieb (§ 123 Abs 1). -/
inductive JugendBetriebsOrgan where
  | jugendversammlung
  | wahlvorstand
  | jugendvertrauensrat
  deriving DecidableEq, Repr

/-- **§ 123 Abs 1 Z 1 bis 3:** Welche Jugendorgane sind im Betrieb zu bilden? Die Schwelle rechnet `Betriebsrat.jugendvertretungZuBilden`.
@key p123/abs1/z1
@key p123/abs1/z2
@key p123/abs1/z3 -/
def jugendBetriebsOrgane (zuBilden : Wertung) : Option (List JugendBetriebsOrgan) :=
  match zuBilden with
  | ja => some [.jugendversammlung, .wahlvorstand, .jugendvertrauensrat]
  | nein => some []
  | offen => none

/-- Organe der Jugendlichen auf Unternehmensebene (§ 123 Abs 2). -/
inductive JugendOrgan where
  | wahlvorstandZentral
  | zentraljugendvertrauensrat
  | jugendvertrauensraeteversammlung
  deriving DecidableEq, Repr

/-- **§ 123 Abs 2:** Welche Jugendorgane sind auf Unternehmensebene zu bilden?
@key p123/abs2/satz1
@key p123/abs2/z1
@key p123/abs2/z2
@key p123/abs2/z3
@nicht-modelliert p123/abs4: Kann-Bestimmung mit Verweis auf § 131f; die Konzernjugendvertretung ist in `ArbVG.JugendOrgane131a` gerechnet. -/
def jugendUnternehmensOrgane (unternehmenseinheit : Wertung) : Option (List JugendOrgan) :=
  match unternehmenseinheit with
  | ja => some [.wahlvorstandZentral, .zentraljugendvertrauensrat, .jugendvertrauensraeteversammlung]
  | nein => some []
  | offen => none

/-- Gegenstand eines Beschlusses der Betriebs(Gruppen)versammlung. -/
inductive Gegenstand where
  /-- Gemeinsamer Betriebsrat (§ 40 Abs 3). -/
  | gemeinsamerBetriebsrat
  /-- Umlage und Auflösung des Betriebsratsfonds (§ 42 Abs 1 Z 3). -/
  | umlage
  /-- Enthebung des Betriebsrats (§ 42 Abs 1 Z 4). -/
  | enthebungBetriebsrat
  /-- Enthebung eines Mitglieds (§ 42 Abs 2). -/
  | enthebungMitglied
  /-- Enthebung des Wahlvorstands (§ 42 Abs 1 Z 5). -/
  | enthebungWahlvorstand
  /-- Enthebung der Rechnungsprüfer (§ 42 Abs 1 Z 7). -/
  | enthebungRechnungspruefer
  /-- Fortsetzung der Funktion nach Wiederaufnahme (§ 42 Abs 1 Z 8). -/
  | fortsetzung
  /-- Wahl des Wahlvorstands in einer von einer Berufsvereinigung oder Interessenvertretung einberufenen Versammlung (§ 45 Abs 2 Z 2). -/
  | wahlvorstandWahlVerbandseinberufung
  | sonstiger
  deriving DecidableEq, Repr

/-- **§ 49 Abs 1:** Ist die Person in dieser Betriebs(Gruppen-, Betriebshaupt)versammlung stimmberechtigt? Arbeitnehmer des Betriebs oder der Gruppe
(`zugehoerig`), mindestens 16 und am Versammlungstag im Betrieb beschäftigt; die Staatsbürgerschaft ist ohne Bedeutung.
@key p49/abs1 -/
def stimmberechtigtInVersammlung (zugehoerig : Wertung) (alter : Nat) (amVersammlungstagBeschaeftigt : Bool) : Wertung :=
  und (ofBool (decide (16 ≤ alter) && amVersammlungstagBeschaeftigt)) zugehoerig

/-- **§ 49 Abs 2 Satz 1 und Abs 3:** Ist die Versammlung beschlussfähig? Ab der Hälfte der Stimmberechtigten; sonst nach einer halben Stunde Zuwarten,
außer bei gemeinsamem Betriebsrat, Umlage, Enthebung des Betriebsrats und Fortsetzung der Funktion. Die Verbandswahl des Wahlvorstands und dessen Enthebung
brauchen ein Drittel. Ohne Stimmberechtigte oder mit mehr Anwesenden als Stimmberechtigten ist die Eingabe unmöglich (`offen`).
@key p49/abs2/satz1
@key p49/abs3/satz1
@key p49/abs3/satz2
@key p49/abs3/satz3
@key p49/abs3/satz4 -/
def beschlussfaehig (g : Gegenstand) (anwesend stimmberechtigt : Nat) (halbeStundeGewartet : Bool) : Wertung :=
  let haelfte := decide (stimmberechtigt ≤ 2 * anwesend)
  let drittel := decide (stimmberechtigt ≤ 3 * anwesend)
  if stimmberechtigt = 0 ∨ stimmberechtigt < anwesend then offen
  else ofBool (match g with
    | .gemeinsamerBetriebsrat => haelfte
    | .umlage => haelfte
    | .enthebungBetriebsrat => haelfte
    | .fortsetzung => haelfte
    | .wahlvorstandWahlVerbandseinberufung => drittel && (haelfte || halbeStundeGewartet)
    | .enthebungWahlvorstand => drittel && (haelfte || halbeStundeGewartet)
    | .enthebungMitglied => haelfte || halbeStundeGewartet
    | .enthebungRechnungspruefer => haelfte || halbeStundeGewartet
    | .sonstiger => haelfte || halbeStundeGewartet)

/-- **§ 49 Abs 2 Satz 2 bis 4:** Ist der Beschluss angenommen? Einfache Mehrheit der abgegebenen Stimmen; Enthebung von Betriebsrat oder Mitglied: zwei
Drittel der abgegebenen; gemeinsamer Betriebsrat: zwei Drittel der aktiv Wahlberechtigten der Gruppe. Mehr Ja-Stimmen als abgegeben (bzw. als
Wahlberechtigte) oder keine Wahlberechtigten: unmögliche Eingabe (`offen`).
@key p49/abs2/satz2
@key p49/abs2/satz3
@key p49/abs2/satz4 -/
def angenommen (g : Gegenstand) (dafuer abgegeben wahlberechtigtDerGruppe : Nat) : Wertung :=
  match g with
  | .gemeinsamerBetriebsrat =>
      if wahlberechtigtDerGruppe = 0 ∨ wahlberechtigtDerGruppe < dafuer then offen
      else ofBool (decide (2 * wahlberechtigtDerGruppe ≤ 3 * dafuer))
  | _ =>
      if abgegeben < dafuer then offen
      else match g with
        | .enthebungBetriebsrat => ofBool (decide (2 * abgegeben ≤ 3 * dafuer) && decide (0 < abgegeben))
        | .enthebungMitglied => ofBool (decide (2 * abgegeben ≤ 3 * dafuer) && decide (0 < abgegeben))
        | _ => ofBool (decide (abgegeben < 2 * dafuer))

/-- **§ 49 Abs 2 Satz 5:** Ist geheim abzustimmen? Bei gemeinsamem Betriebsrat und bei Enthebungen.
@key p49/abs2/satz5 -/
def geheim : Gegenstand → Bool
  | .gemeinsamerBetriebsrat => true
  | .enthebungBetriebsrat => true
  | .enthebungMitglied => true
  | .enthebungWahlvorstand => true
  | .enthebungRechnungspruefer => true
  | _ => false

/-! ## Beispiele -/

theorem arbvg_organe_beispiele :
    betriebsOrgane .keineOrgane = some [] ∧ betriebsOrgane .offen = none ∧
    betriebsOrgane .getrennteBetriebsraete =
      some [.betriebshauptversammlung, .gruppenversammlungen, .wahlvorstaende, .betriebsraeteJeGruppe, .betriebsausschuss, .rechnungspruefer] ∧
    betriebsOrgane .gemeinsamerBetriebsrat = some [.betriebsversammlung, .wahlvorstaende, .betriebsrat, .rechnungspruefer] ∧
    unternehmensOrgane ja ja ja = ja ∧ unternehmensOrgane nein ja ja = nein ∧ unternehmensOrgane ja nein ja = nein ∧
    unternehmensOrgane ja ja nein = nein ∧ unternehmensOrgane ja offen ja = offen ∧ organeDesUnternehmens = [.wahlvorstandZentral, .zentralbetriebsrat, .betriebsraeteversammlung, .rechnungspruefer] ∧
    jugendBetriebsOrgane ja = some [.jugendversammlung, .wahlvorstand, .jugendvertrauensrat] ∧ jugendBetriebsOrgane nein = some [] ∧
    jugendBetriebsOrgane offen = none ∧
    jugendUnternehmensOrgane ja = some [.wahlvorstandZentral, .zentraljugendvertrauensrat, .jugendvertrauensraeteversammlung] ∧
    jugendUnternehmensOrgane nein = some [] ∧ jugendUnternehmensOrgane offen = none := by
  decide

theorem arbvg_beschluss_beispiele :
    beschlussfaehig .sonstiger 50 100 false = ja ∧ beschlussfaehig .sonstiger 49 100 false = nein ∧
    beschlussfaehig .sonstiger 3 100 true = ja ∧ beschlussfaehig .umlage 49 100 true = nein ∧
    beschlussfaehig .gemeinsamerBetriebsrat 49 100 true = nein ∧ beschlussfaehig .enthebungBetriebsrat 49 100 true = nein ∧
    beschlussfaehig .fortsetzung 49 100 true = nein ∧ beschlussfaehig .enthebungWahlvorstand 34 100 true = ja ∧
    beschlussfaehig .enthebungWahlvorstand 33 100 true = nein ∧ beschlussfaehig .wahlvorstandWahlVerbandseinberufung 33 100 true = nein ∧
    beschlussfaehig .wahlvorstandWahlVerbandseinberufung 34 100 false = nein ∧ beschlussfaehig .enthebungMitglied 10 100 true = ja ∧
    angenommen .sonstiger 6 10 0 = ja ∧ angenommen .sonstiger 5 10 0 = nein ∧ angenommen .enthebungBetriebsrat 20 30 0 = ja ∧
    angenommen .enthebungBetriebsrat 19 30 0 = nein ∧ angenommen .enthebungMitglied 0 0 0 = nein ∧
    angenommen .gemeinsamerBetriebsrat 20 20 31 = nein ∧ angenommen .gemeinsamerBetriebsrat 20 100 30 = ja ∧
    geheim .enthebungBetriebsrat = true ∧
    beschlussfaehig .sonstiger 100 100 false = ja ∧ angenommen .gemeinsamerBetriebsrat 30 30 30 = ja ∧
    beschlussfaehig .sonstiger 0 0 true = offen ∧ beschlussfaehig .sonstiger 101 100 false = offen ∧
    angenommen .gemeinsamerBetriebsrat 0 0 0 = offen ∧ angenommen .gemeinsamerBetriebsrat 31 31 30 = offen ∧
    angenommen .sonstiger 11 10 0 = offen ∧
    stimmberechtigtInVersammlung ja 16 true = ja ∧ stimmberechtigtInVersammlung ja 15 true = nein ∧
    stimmberechtigtInVersammlung ja 40 false = nein ∧ stimmberechtigtInVersammlung nein 40 true = nein ∧
    stimmberechtigtInVersammlung offen 40 true = offen ∧ geheim .enthebungWahlvorstand = true ∧ geheim .enthebungRechnungspruefer = true ∧
    beschlussfaehig .enthebungWahlvorstand 33 99 true = ja ∧ beschlussfaehig .wahlvorstandWahlVerbandseinberufung 50 100 false = ja ∧
    beschlussfaehig .wahlvorstandWahlVerbandseinberufung 34 100 true = ja ∧ beschlussfaehig .enthebungRechnungspruefer 3 100 true = ja ∧
    beschlussfaehig .enthebungRechnungspruefer 3 100 false = nein ∧
    angenommen .enthebungBetriebsrat 0 0 0 = nein ∧ angenommen .enthebungBetriebsrat 1 1 0 = ja ∧
    angenommen .enthebungMitglied 20 30 0 = ja ∧ angenommen .enthebungMitglied 19 30 0 = nein ∧ angenommen .enthebungMitglied 1 1 0 = ja ∧
    geheim .gemeinsamerBetriebsrat = true ∧ geheim .enthebungMitglied = true ∧ geheim .sonstiger = false ∧ geheim .umlage = false := by
  decide

end AustrianLawLean.ArbVG.OrganBildung40

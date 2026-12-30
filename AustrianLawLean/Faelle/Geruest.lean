import AustrianLawLean.VbVG.Verantwortlichkeit
import AustrianLawLean.VbVG.Geldbusse
import AustrianLawLean.VbVG.Ruecktritt
import AustrianLawLean.StGB.Delikte

/-!
# Fall 5.7: Das Gerüst der Huber Bau GmbH

## Sachverhalt

Die Huber Bau GmbH (Jahresertrag 3,6 Millionen Euro, auf Gewinn gerichtet) saniert eine Fassade. Um
Geld zu sparen, hat der Geschäftsführer die vorgeschriebene Sicherheitsunterweisung und die
Gerüstkontrollen seit Monaten nicht mehr veranlasst. Der Polier Paul (Arbeitsverhältnis) lässt ein
Gerüst unbefestigt; ein Arbeiter stürzt ab und ist 40 Tage lang gesundheitsgeschädigt. Pauls Fehler
war grob fahrlässig, schuldhaft muss er nicht gehandelt haben. Die Staatsanwaltschaft ermittelt
auch gegen die GmbH.

Ist die GmbH für die fahrlässige schwere Körperverletzung (§ 88 Abs 4 StGB, bis zu zwei Jahre)
verantwortlich? Wie viele Tagessätze und wie viel Geld kann es höchstens sein? Kann die Buße bedingt
nachgesehen werden? Wie wäre es, wenn der Prokurist die Firma betrügt, wenn die GmbH den Schaden
gutmacht, wenn Huber einzeln unternähme?

## Was der Fall zeigt

* **Mitarbeitertat plus Organisationsmangel:** Die GmbH ist verantwortlich, denn die Tat erspart Aufwand
  (zu ihren Gunsten, RS0131245), der Polier hat rechtswidrig und sorgfaltswidrig gehandelt und die
  Unterlassungen des Geschäftsführers haben das ermöglicht. Pauls Schuld braucht es nicht
  (`geruest_verantwortlich`, § 3 Abs 3 VbVG). Ohne den Organisationsmangel wäre die GmbH nicht
  verantwortlich (`geruest_ohne_organisationsmangel`).
* **70 Tagessätze, bis rund 933 000 Euro:** Bis zu zwei Jahren Freiheitsstrafe ergeben höchstens 70
  Tagessätze; der Tagessatz liegt zwischen 6 666 und 13 333 Euro (ein Drittel um den 360. Teil von
  3,6 Millionen Euro). Der Höchstbetrag ist 70 Tagessätze zu 13 333 Euro (`geruest_busse`, § 4b VbVG, allgemeines Modell: Die fahrlässige Körperverletzung steht nicht in § 4 Abs 3).
* **Mitarbeitertat mindert (`geruest_bemessung`):** Weil die GmbH nur für die Tat des Mitarbeiters
  verantwortlich ist, spricht § 5 Abs 3 Z 2 für weniger Tagessätze. Ein großer Vorteil (gespartes
  Geld) wirkt dagegen; dann wägt das Gericht ab.
* **Gerade noch die gänzlich bedingte Nachsicht:** 70 Tagessätze sind die Grenze des § 6 Abs 1; bei
  positiver Prognose ist die Buße ganz bedingt nachzusehen (`geruest_nachsicht`).
* **Prokurist als Täter:** Ein Betrug mit 8 000 Euro Schaden (bis drei Jahre, 85 Tagessätze) liegt
  über der Grenze, es bleibt die Teilnachsicht nach § 7. Bei der Tat eines Entscheidungsträgers
  braucht die GmbH keinen Organisationsmangel (`variante_prokurist`).
* **Diversion:** Gutmacht die GmbH den Schaden und bietet sie 40 Tagessätze an, hat die
  Staatsanwaltschaft zurückzutreten; schwere Schuld spielt beim Verband keine Rolle. Einen Rücktritt
  gäbe es nicht bei einem Betrug über 5 Jahre Höchststrafe (`variante_diversion`).
* **Einzelunternehmer:** Wäre Huber natürliche Person, gäbe es kein VbVG (`variante_einzelunternehmer`).

## Verwendete Normen

RIS, geltende Fassung am 4. Dezember 2026 (§§ 4 und 4b VbVG in der Fassung vom 30. Dezember 2026; für eine Tat vor dem 24. Dezember 2026 ändert das nichts, § 4b ist der frühere § 4 Abs 3 und 4), CC BY 4.0. Der Wortlaut steht in den importierten Modulen:
VbVG § 1 (`NOR40095468`), § 2 (`NOR40071333`), § 3 (`NOR40071334`), § 4 (`NOR40283200`), § 4b (`NOR40283203`), § 5
(`NOR40071336`), § 6 (`NOR40071337`), § 7 (`NOR40071338`), § 19 (`NOR40095482`); StGB §§ 88 (`NOR40177257`),
146, 147 (`NOR12029690`, `NOR40239799`).

## Nicht modelliert

* Ob § 88 StGB im Einzelnen erfüllt ist (Sorgfaltsmaßstab, Kausalität), Verfahren gegen die
  natürlichen Personen (§ 3 Abs 4 VbVG) und das Verhältnis zu Verwaltungsstrafen und zum
  ArbeitnehmerInnenschutzgesetz.
* Die Abwägung nach § 5 VbVG im Einzelnen, die Weisungen und Maßnahmen nach § 8 VbVG, Schadenersatz
  und Haftung der GmbH-Organe (GmbHG).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Fall 5.7: Das Gerüst der Huber Bau GmbH (VbVG §§ 1 bis 7, 19; StGB §§ 88, 146, 147) | `geruest_verantwortlich`, `geruest_busse`, `geruest_nachsicht`, `variante_diversion`

namespace AustrianLawLean.Faelle.Geruest

open VbVG StGB.Delikte

/-- Pauls Tat: Mitarbeiter, rechtswidrig und grob fahrlässig (nicht notwendig schuldhaft); angenommen (Wertungen, seit AP 209c
    ausdrücklich): Paul hat rechtswidrig und sorgfaltswidrig gehandelt, die Voreinstellung wäre `offen`;
    zu Gunsten der GmbH (Aufwand erspart); die Unterlassungen des Geschäftsführers haben die Tat
    ermöglicht. -/
def paulsTat : Verantwortlichkeit.Tat :=
  { taeter := .arbeitsverhaeltnis, zuGunsten := true, rechtswidrig := .ja, schuldhaft := .nein,
    mitarbeiterSorgfaltswidrig := .ja, organisationsmangel := true }

/-- Die Körperverletzung: grob fahrlässig, 40 Tage Gesundheitsschädigung (§ 88 Abs 4 StGB). -/
def verletzung : Koerperverletzung :=
  { schuld := .grobeFahrlaessigkeit, gesundheitsschaedigungTage := 40, anSichSchwer := false,
    geschuetzteBerufsgruppe := false, beamterZeugeSachverstaendiger := false,
    qualifikation84Abs5 := false, opferAngehoeriger := false, taeterGesundheitsberuf := false,
    groessereZahlMenschen := false }

/-- Jahresertrag der GmbH in Cent: 3,6 Millionen Euro. -/
def jahresertrag : Nat := 360000000

/-- Teil 1: Die GmbH ist verantwortlich (Entscheidungsträger haben die Tat ermöglicht; Pauls Schuld
    ist nicht nötig). Ohne Organisationsmangel wäre sie es nicht, und ohne jeden Bezug zur GmbH
    ebenfalls nicht. -/
theorem geruest_verantwortlich :
    Verantwortlichkeit.ergebnis paulsTat = .verantwortlichDurchMitarbeiter := by
  decide

theorem geruest_ohne_organisationsmangel :
    Verantwortlichkeit.ergebnis { paulsTat with organisationsmangel := false }
      = .organisationsmangelFehlt ∧
    Verantwortlichkeit.ergebnis { paulsTat with zuGunsten := false } = .keinBezugZumVerband := by
  decide

/-- Teil 2: Die Strafdrohung ist bis zu zwei Jahre; höchstens 70 Tagessätze; der Tagessatz liegt
    zwischen 666 666 und 1 333 333 Cent; der Höchstbetrag ist 70 mal 1 333 333 Cent (rund 933 000
    Euro). Ein Tagessatz mit 10 000 Euro ist zulässig, einer mit 20 000 Euro nicht. -/
theorem geruest_busse :
    strafrahmenKv verletzung = .freiheitsstrafeMonate 0 24 ∧
    Geldbusse.hoechstzahl (strafrahmenKv verletzung) = some 70 ∧
    Geldbusse.tagessatzSpanne jahresertrag false = (666666, 1333333) ∧
    Geldbusse.hoechstbusse (strafrahmenKv verletzung) jahresertrag false = some (70 * 1333333) ∧
    Geldbusse.tagessatzZulaessig 1000000 jahresertrag false = true ∧
    Geldbusse.tagessatzZulaessig 2000000 jahresertrag false = false ∧
    Geldbusse.anzahlZulaessig 70 (strafrahmenKv verletzung) = true ∧
    Geldbusse.anzahlZulaessig 71 (strafrahmenKv verletzung) = false := by
  decide

/-- Teil 3: § 5. Weil die GmbH nur für die Tat des Mitarbeiters verantwortlich ist, ist die Anzahl
    geringer zu bemessen. Der Aufwand, den sich die GmbH erspart hat, ist ein Erschwerungsgrund; dann
    ist abzuwägen. Hätte stattdessen ein Entscheidungsträger gehandelt, fehlt der Grund Z 2. -/
theorem geruest_bemessung :
    Geldbusse.tendenz .verantwortlichDurchMitarbeiter {} = .geringer ∧
    Geldbusse.tendenz .verantwortlichDurchMitarbeiter { hoherVorteil := true } = .abzuwaegen ∧
    Geldbusse.tendenz .verantwortlichDurchEntscheidungstraeger {} = .keineGruende := by
  decide

/-- Teil 4: 70 Tagessätze und positive Prognose: ganz bedingt nachzusehen (Probezeit 1 bis 3 Jahre).
    Bei 71 oder mehr Tagessätzen nur teilweise (ein Drittel bis fünf Sechstel). -/
theorem geruest_nachsicht :
    Geldbusse.nachsicht 70 ⟨true, true⟩ false = .ganz ∧
    Geldbusse.nachsicht 71 ⟨true, true⟩ true = .teilweise ∧
    Geldbusse.probezeitZulaessig 24 = true ∧
    Geldbusse.teilZulaessig 24 70 = true ∧ Geldbusse.teilZulaessig 70 70 = false := by
  decide

/-- Variante: Der Prokurist betrügt die Firma (hier: zu Gunsten der GmbH) um 8 000 Euro Schaden.
    Strafdrohung bis zu drei Jahre, also 85 Tagessätze; Entscheidungsträger, daher kein
    Organisationsmangel nötig; über 70 Tagessätzen keine gänzliche Nachsicht. Angenommen (Wertung, seit AP 177 ausdrücklich): Der
    Prokurist hat rechtswidrig und schuldhaft gehandelt; ohne diese Entscheidungen wäre das Ergebnis `anknuepfungstatOffen`. -/
theorem variante_prokurist :
    Verantwortlichkeit.ergebnis { taeter := .vertretungsbefugt, zuGunsten := true, rechtswidrig := .ja, schuldhaft := .ja }
      = .verantwortlichDurchEntscheidungstraeger ∧
    strafrahmenBetrug 800000 false = .freiheitsstrafeMonate 0 36 ∧
    Geldbusse.hoechstzahl (strafrahmenBetrug 800000 false) = some 85 ∧
    Geldbusse.nachsicht 85 ⟨true, true⟩ true = .teilweise ∧
    Geldbusse.nachsicht 85 ⟨true, true⟩ false = .keine := by
  decide

/-- Variante: Die GmbH macht den Schaden gut und weist es sofort nach; sie bietet 40 Tagessätze an.
    Rücktritt von der Verfolgung (auch bei schwerer Schuld des Täters, die beim Verband nicht
    zählt). Bei einem schweren Betrug (1 bis 10 Jahre) ist kein Rücktritt möglich. -/
theorem variante_diversion :
    Ruecktritt.ergebnis { drohung := strafrahmenKv verletzung, schadenGutgemacht := true,
                          unverzueglichNachgewiesen := true, massnahme := .geldbetrag 40 }
      = .ruecktrittGeboten ∧
    Ruecktritt.ergebnis { drohung := strafrahmenBetrug 40000000 false, schadenGutgemacht := true,
                          unverzueglichNachgewiesen := true } = .unzulaessig := by
  decide

/-- Variante: Wäre Huber Einzelunternehmer, gäbe es keinen Verband. -/
theorem variante_einzelunternehmer :
    Verantwortlichkeit.ergebnis { paulsTat with gebilde := .einzelunternehmer } = .keinVerband := by
  decide

end AustrianLawLean.Faelle.Geruest

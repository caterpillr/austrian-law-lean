import AustrianLawLean.AVG.Fristen

/-!
# Anwendungsbereich, Verkehrsarten und Ausnahmen im Eisenbahn-Beförderungs- und Fahrgastrechtegesetz (§§ 1, 2, 3, 6, 10, 33 Abs 6 EisbBFG)

Fassung: RIS, geltende Fassung am 10. Dezember 2026 (samt künftiger Fassung von § 2 ab 8. Juni 2030).
EisbBFG § 1 (`NOR40263466`), § 2 (`NOR40263467`, ab 8. Juni 2030 `NOR40263468`), § 3 (`NOR40148433`),
§ 6 (`NOR40263472`), § 10 (`NOR40263507`), § 33 (`NOR40263516`).

Zitate:
* **§ 1 EisbBFG:** „Die Bestimmungen der Verordnung (EU) 2021/782 über die Rechte und Pflichten der
  Fahrgäste im Eisenbahnverkehr, ABl. Nr. L 172 vom 17.05.2021 S. 1, sind auf Beförderungen von
  Fahrgästen durch Eisenbahnverkehrsunternehmen auf Hauptbahnen und vernetzten Nebenbahnen
  anzuwenden.“
* **§ 2 Abs 1 EisbBFG:** „Vom Anwendungsbereich der Verordnung (EU) 2021/782 ist eine Beförderung im
  Stadtverkehr ausgenommen. Dies gilt jedoch nicht für folgende Bestimmungen der Verordnung (EU)
  2021/782: 1. Art. 5 (nichtdiskriminierende Vertragsbedingungen und Tarife), 2. Art. 11
  (Verfügbarkeit von Fahrkarten und Buchungen), 3. Art. 13 (Haftung für Fahrgäste und Gepäck), 4.
  Art. 14 (Versicherung und Haftungsdeckung), 5. Art. 21 bis 23 (Anspruch auf Beförderung,
  Information von Personen mit Behinderungen und Personen mit eingeschränkter Mobilität sowie
  Hilfeleistung an Bahnhöfen und im Zug, 6. Art. 27 (persönliche Sicherheit der Fahrgäste) und 7.
  Art. 28 (Beschwerden)“
* **§ 2 Abs 2 EisbBFG:** „Von der Anwendung auf eine Beförderung im Vorortverkehr ist Art. 12
  (Durchgangsfahrkarten) und von der Anwendung auf eine Beförderung im Vorort- und Regionalverkehr
  sind Art. 18 Abs. 5, Art. 19 Abs. 1 bis 4 und Abs. 7 bis 9, Art. 20 Abs. 4 sowie Art. 29 Abs. 1
  und 2 der Verordnung (EU) 2021/782 ausgenommen. Für Beförderungen im Vorort- und Regionalverkehr
  ist weiters die Anwendung des Art. 17 (Haftung für Verspätungen, verpasste Anschlüsse und
  Zugausfälle) in Verbindung mit Anhang I Titel IV Kapitel II der Verordnung (EU) 2021/782 insofern
  ausgenommen, als ein Fahrgast verpflichtet ist, vorrangig zumutbare alternative öffentliche
  Verkehrsmittel zu benützen, und die Höhe einer Entschädigung mit 65 Euro für eine erforderliche
  Taxibenützung und mit 100 Euro für eine erforderliche Übernachtung begrenzt ist. Für Personen mit
  Behinderung und Personen mit eingeschränkter Mobilität sind auch jene Kosten zu ersetzen, die
  notwendig waren und die Höchstbeträge der Entschädigung übersteigen.“
* **§ 2 Abs 3 EisbBFG** (Fassung `NOR40263467` bis 7. Juni 2030): „Die Anwendung des Art. 10 der
  Verordnung (EU) 2021/782 ist für ein Eisenbahninfrastrukturunternehmen solange ausgenommen, als es
  für ein solches technisch nicht durchführbar ist, Echtzeitdaten gemäß Art. 10 Abs. 1 der Verordnung
  (EU) 2021/782 an Eisenbahnunternehmen, Fahrkartenverkäufer, Reiseveranstalter oder
  Bahnhofsbetreiber weiterzugeben.“
* **§ 2 Abs 5 EisbBFG:** „Der im Abs. 1 verwendete Begriff des Stadtverkehrs umfasst jenen Verkehr,
  dessen Hauptzweck es ist den Verkehrsbedarf eines Stadtgebietes abzudecken. Der Begriff des
  Vorortverkehrs umfasst jenen Verkehr, dessen Hauptzweck es ist den Verkehrsbedarf zwischen einem
  Stadtgebiet und dem Umland abzudecken. Der Begriff Regionalverkehr bezeichnet jenen Verkehr, dessen
  Hauptzweck es ist, die Verkehrsbedürfnisse einer — gegebenenfalls auch grenzüberschreitenden —
  Region abzudecken.“
* **§ 3 EisbBFG:** „Die Bestimmungen dieses Hauptstückes sind auf Beförderungen von Fahrgästen mit
  Jahreskarten oder anderen Zeitfahrkarten auf Hauptbahnen und vernetzten Nebenbahnen anzuwenden.
  Beförderungen im Stadtverkehr sind ausgenommen.“
* **§ 6 EisbBFG:** „Die Bestimmungen dieses Abschnittes sind auf Beförderungen von Fahrgästen auf
  Hauptbahnen und vernetzten Nebenbahnen anzuwenden, soweit nicht die Bestimmungen der Verordnung
  (EU) 2021/782 anzuwenden sind. Beförderungen im Stadtverkehrs fallen, mit Ausnahme des § 9, nicht
  unter den Anwendungsbereich dieses Abschnittes.“
* **§ 10 EisbBFG:** „Die Bestimmungen dieses Abschnittes sind auf Beförderungen von Fahrgästen auf
  Hauptbahnen und Nebenbahnen anzuwenden, soweit nicht die Bestimmungen der Verordnung (EU)
  2021/782 anzuwenden sind.“
* **§ 33 Abs 6 EisbBFG:** „§ 2 Abs. 3 in der Fassung des Bundesgesetzes BGBl. I Nr. 114/2024 tritt mit
  Ablauf des 7. Juni 2030 außer Kraft.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "EisbBFG"` und `--suchworte "EisbBFG"` sowie `--suchworte "Fahrgastrechte"`
beim VwGH (jeweils 0 Treffer) und Justiz (jeweils 0 Treffer). Das Modell gibt den Gesetzeswortlaut
wieder.

## Befunde

* **Erstattung greift auch im Stadtverkehr, Zeitkarten-Entschädigung nicht (`stadtverkehr_ausnahmen`):**
  Im Stadtverkehr entfallen zwar wesentliche Teile der VO (EU) 2021/782 sowie die
  Zeitfahrkarten-Entschädigungen des 2. Hauptstücks (§ 3), die Erstattungsregeln des § 9 EisbBFG
  bleiben jedoch über § 6 Satz 2 anwendbar.
* **Vorortverkehr ohne Art 12, Regionalverkehr mit Art 12 (`durchgangsfahrkarte_vorort_vs_regional`):**
  Durchgangsfahrkarten nach Art 12 VO (EU) 2021/782 sind nach § 2 Abs 2 Satz 1 nur im Vorortverkehr
  ausgenommen, im Regional- und Fernverkehr dagegen anwendbar.
* **Taxi- (65 Euro) und Hoteldeckel (100 Euro) gelten nicht für PRM (`vorort_regional_kostendeckel`,
  `prm_ohne_kostendeckel`, `taxi_deckel_grenze`, `hotel_deckel_grenze`):** Im Vorort- und
  Regionalverkehr kappt § 2 Abs 2 Satz 2 notwendige Taxi- bzw. Übernachtungskosten bei 6 500 bzw.
  10 000 Cent; für Personen mit Behinderung oder eingeschränkter Mobilität (PRM) sind nach Satz 3
  auch darüber hinausgehende notwendige Kosten zu ersetzen.
* **Befristete Echtzeitdaten-Ausnahme bis 7. Juni 2030 (`echtzeit_ausnahme_ablauf_grenze`):** Bis
  einschließlich 7. Juni 2030 darf ein Eisenbahninfrastrukturunternehmen bei technischer
  Undurchführbarkeit von Art 10 Abs 1 VO (EU) 2021/782 abweichen; ab 8. Juni 2030 tritt § 2 Abs 3
  außer Kraft (§ 33 Abs 6 EisbBFG, künftige Fassung `NOR40263468`).

**Annahmen:** (1) Beträge in ganzen Cent (`Nat`), Stichtage über `AVG.Fristen.tagNr`. (2) Ob
alternative öffentliche Verkehrsmittel zumutbar sind, ob Taxi oder Hotel „erforderlich“ bzw. für PRM
„notwendig“ waren und ob Echtzeitdaten technisch undurchführbar sind, sind Parameter.

## Nicht modelliert

* Nicht vernetzte Nebenbahnen außerhalb des 2. Abschnitts des 3. Hauptstücks (§ 10 EisbBFG) und
  Schienenersatzverkehr im Einzelnen.
* Die materiellen Tatbestände der Verordnung (EU) 2021/782 selbst sowie die Überprüfung durch die
  Schienen-Control GmbH nach § 2 Abs 3 Satz 2 und 3 EisbBFG.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.EisbBFG.Geltung

open AustrianLawLean.AVG.Fristen

/-- Art der Schienenstrecke (§§ 1, 3, 6, 10 EisbBFG). -/
inductive Streckenart where
  | hauptbahn
  | vernetzteNebenbahn
  | nichtVernetzteNebenbahn
  deriving DecidableEq, Repr

/-- Verkehrsart im Eisenbahnpersonenverkehr (§ 2 Abs 1, 2 und 5 EisbBFG). -/
inductive Verkehrsart where
  /-- Stadtverkehr (§ 2 Abs 5 Satz 1): Verkehrsbedarf eines Stadtgebietes. -/
  | stadtverkehr
  /-- Vorortverkehr (§ 2 Abs 5 Satz 2): Stadtgebiet und Umland. -/
  | vorortverkehr
  /-- Regionalverkehr (§ 2 Abs 5 Satz 3): Verkehrsbedürfnisse einer Region. -/
  | regionalverkehr
  /-- Sonstiger Personenverkehr (Fernverkehr). -/
  | fernverkehr
  deriving DecidableEq, Repr

/-- Prüft, ob eine Hauptbahn oder vernetzte Nebenbahn vorliegt (§§ 1, 3, 6 EisbBFG). -/
def istHauptOderVernetzt : Streckenart → Bool
  | .hauptbahn => true
  | .vernetzteNebenbahn => true
  | .nichtVernetzteNebenbahn => false

/-- Ausgewählte Bestimmungen der VO (EU) 2021/782 zur Prüfung gegen § 2 Abs 1 und 2 EisbBFG. -/
inductive EuBestimmung where
  /-- Art. 5, 11, 13, 14, 21–23, 27, 28 (auch im Stadtverkehr anwendbar, § 2 Abs 1). -/
  | stadtverkehrKern
  /-- Art. 12 Durchgangsfahrkarten (§ 2 Abs 2 Satz 1: im Stadt- und Vorortverkehr ausgenommen). -/
  | art12Durchgangsfahrkarte
  /-- Art. 18 Abs 5, 19 Abs 1–4/7–9, 20 Abs 4, 29 Abs 1–2 (§ 2 Abs 2 Satz 1: im Stadt-, Vorort- und
      Regionalverkehr ausgenommen). -/
  | vorortRegionalAusgenommen
  /-- Art. 17 Verspätungshaftung mit § 2 Abs 2 Satz 2–3-Deckelung im Vorort- und Regionalverkehr. -/
  | art17Haftung
  /-- Sonstige Bestimmungen der VO (EU) 2021/782 auf Haupt- und vernetzten Nebenbahnen (außerhalb
      Stadtverkehr voll anwendbar). -/
  | sonstigeVo
  deriving DecidableEq, Repr

/-- §§ 1, 2 Abs 1–2 EisbBFG: Gilt die EU-Bestimmung auf der jeweiligen Strecke und Verkehrsart? -/
def euBestimmungGilt (st : Streckenart) (va : Verkehrsart) (b : EuBestimmung) : Bool :=
  if !istHauptOderVernetzt st then false
  else match va with
    | .stadtverkehr => b == .stadtverkehrKern
    | .vorortverkehr => b != .art12Durchgangsfahrkarte && b != .vorortRegionalAusgenommen
    | .regionalverkehr => b != .vorortRegionalAusgenommen
    | .fernverkehr => true

/-- § 3 Abs 1 und § 6 EisbBFG: Gilt das 2. Hauptstück (Zeitfahrkarten, §§ 4–5) und der 1. Abschnitt des
    3. Hauptstücks bzw. speziell § 9 (Erstattung)? -/
def zeitfahrkartenGelten (st : Streckenart) (va : Verkehrsart) : Bool :=
  istHauptOderVernetzt st && va != .stadtverkehr

/-- § 6 Satz 2 EisbBFG: Die Erstattung nach § 9 gilt auch im Stadtverkehr auf Haupt- und vernetzten
    Nebenbahnen. -/
def erstattungGilt (st : Streckenart) : Bool :=
  istHauptOderVernetzt st

/-- § 10 EisbBFG: Der 2. Abschnitt (u. a. §§ 11–15, 19–20) gilt auch auf nicht vernetzten Nebenbahnen
    (soweit nicht die VO 2021/782 anzuwenden ist). -/
def abschnitt2Gilt (_st : Streckenart) : Bool :=
  true

/-- Art der Zusatzkosten nach § 2 Abs 2 Satz 2 EisbBFG. -/
inductive Zusatzkostenart where
  | taxi
  | uebernachtung
  deriving DecidableEq, Repr

/-- § 2 Abs 2 Satz 2–3 EisbBFG: Höchstbetrag der Entschädigung bei erforderlicher Taxibenützung
    (6 500 Cent) oder Übernachtung (10 000 Cent) im Vorort- und Regionalverkehr; für Personen mit
    Behinderung oder eingeschränkter Mobilität (`prm = true`) und im Fernverkehr ungedeckelt (`none` =
    kein gesetzlicher Höchstbetrag nach § 2 Abs 2 Satz 2). -/
def kostenDeckelCent (va : Verkehrsart) (prm : Bool) (art : Zusatzkostenart) : Option Nat :=
  if prm then none
  else match va with
    | .vorortverkehr | .regionalverkehr =>
      match art with
      | .taxi => some 6500
      | .uebernachtung => some 10000
    | _ => none

/-- § 2 Abs 2 Satz 2–3 EisbBFG: Erstattungsbetrag in Cent bei vorrangiger Nutzung zumutbarer
    alternativer öffentlicher Verkehrsmittel (`alternativenGenutzt = true`). -/
def erstattbareZusatzkostenCent (va : Verkehrsart) (prm alternativenGenutzt : Bool)
    (art : Zusatzkostenart) (aufwandCent : Nat) : Nat :=
  match va with
  | .vorortverkehr | .regionalverkehr =>
    if !alternativenGenutzt && !prm then 0
    else match kostenDeckelCent va prm art with
      | none => aufwandCent
      | some cap => Nat.min aufwandCent cap
  | _ => aufwandCent

/-- § 2 Abs 3 iVm § 33 Abs 6 EisbBFG: Gilt die Ausnahme für Echtzeitdaten (Art 10 VO 2021/782) bei
    technischer Undurchführbarkeit noch am Stichtag? Bis Ablauf des 7. Juni 2030 ja (`NOR40263467`),
    ab 8. Juni 2030 nicht mehr (`NOR40263468`). -/
def echtzeitAusnahmeGilt (stichtag : Tag) (technischUndurchfuehrbar : Bool) : Bool :=
  technischUndurchfuehrbar && decide (stichtag ≤ tagNr 2030 6 7)

/-- Befund (§§ 2 Abs 1, 3, 6 Satz 2): Im Stadtverkehr entfallen Zeitfahrkarten-Entschädigungen (§ 3)
    und Art 12/17 der VO, die Erstattung nach § 9 EisbBFG gilt jedoch weiter. -/
theorem stadtverkehr_ausnahmen (st : Streckenart) (h : istHauptOderVernetzt st = true) :
    zeitfahrkartenGelten st .stadtverkehr = false ∧
    euBestimmungGilt st .stadtverkehr .art12Durchgangsfahrkarte = false ∧
    euBestimmungGilt st .stadtverkehr .stadtverkehrKern = true ∧
    erstattungGilt st = true := by
  simp [zeitfahrkartenGelten, euBestimmungGilt, erstattungGilt, h]

/-- Befund (§ 2 Abs 2 Satz 1): Durchgangsfahrkarten (Art 12) gelten im Regionalverkehr, im
    Vorortverkehr dagegen nicht. -/
theorem durchgangsfahrkarte_vorort_vs_regional :
    euBestimmungGilt .hauptbahn .vorortverkehr .art12Durchgangsfahrkarte = false ∧
    euBestimmungGilt .hauptbahn .regionalverkehr .art12Durchgangsfahrkarte = true := by
  decide

/-- Befund (§ 2 Abs 2 Satz 2): Im Vorort- und Regionalverkehr sind Taxi- und Übernachtungskosten nie
    höher als 65 bzw. 100 Euro (ohne PRM). -/
theorem vorort_regional_kostendeckel (va : Verkehrsart) (alt : Bool) (aufwand : Nat)
    (hva : va = .vorortverkehr ∨ va = .regionalverkehr) :
    erstattbareZusatzkostenCent va false alt .taxi aufwand ≤ 6500 ∧
    erstattbareZusatzkostenCent va false alt .uebernachtung aufwand ≤ 10000 := by
  rcases hva with rfl | rfl <;>
    simp [erstattbareZusatzkostenCent, kostenDeckelCent] <;>
    cases alt <;>
    simp [Nat.min_le_right]

/-- § 2 Abs 2 Satz 2: Beidseitige Grenzabsicherung für den 65-Euro-Taxideckel (6 500 vs 6 501 Cent). -/
theorem taxi_deckel_grenze :
    erstattbareZusatzkostenCent .regionalverkehr false true .taxi 6500 = 6500 ∧
    erstattbareZusatzkostenCent .regionalverkehr false true .taxi 6501 = 6500 := by
  decide

/-- § 2 Abs 2 Satz 2: Beidseitige Grenzabsicherung für den 100-Euro-Hoteldeckel (10 000 vs 10 001 Cent). -/
theorem hotel_deckel_grenze :
    erstattbareZusatzkostenCent .vorortverkehr false true .uebernachtung 10000 = 10000 ∧
    erstattbareZusatzkostenCent .vorortverkehr false true .uebernachtung 10001 = 10000 := by
  decide

/-- Befund (§ 2 Abs 2 Satz 3): Personen mit Behinderung oder eingeschränkter Mobilität erhalten auch
    notwendige Kosten über 65 bzw. 100 Euro voll ersetzt. -/
theorem prm_ohne_kostendeckel (va : Verkehrsart) (art : Zusatzkostenart) (aufwand : Nat) :
    erstattbareZusatzkostenCent va true true art aufwand = aufwand := by
  cases va <;> cases art <;> simp [erstattbareZusatzkostenCent, kostenDeckelCent]

/-- Befund (§ 2 Abs 3 iVm § 33 Abs 6 EisbBFG): Beidseitige Stichtagsgrenze 7. Juni vs. 8. Juni 2030
    für die technische Echtzeitdaten-Ausnahme. -/
theorem echtzeit_ausnahme_ablauf_grenze :
    echtzeitAusnahmeGilt (tagNr 2030 6 7) true = true ∧
    echtzeitAusnahmeGilt (tagNr 2030 6 8) true = false := by
  decide

/-- Nicht-Leerheit: Alle Strecken-, Verkehrsarten und Deckelfälle sind erreichbar. -/
example :
    euBestimmungGilt .nichtVernetzteNebenbahn .fernverkehr .sonstigeVo = false ∧
    euBestimmungGilt .hauptbahn .fernverkehr .vorortRegionalAusgenommen = true ∧
    abschnitt2Gilt .nichtVernetzteNebenbahn = true ∧
    erstattbareZusatzkostenCent .regionalverkehr true false .taxi 12000 = 12000 ∧
    erstattbareZusatzkostenCent .fernverkehr false false .taxi 12000 = 12000 := by
  decide

end AustrianLawLean.EisbBFG.Geltung

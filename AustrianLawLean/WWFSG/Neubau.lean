import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Förderungsvoraussetzungen des Wiener Neubaus (§§ 5, 6, 7, 9, 26, 29, 31, 77 WWFSG)

Fassung: RIS, Landesrecht Wien, geltende Fassung am 26. Dezember 2026, CC BY 4.0. Wiener Wohnbauförderungs- und
Wohnhaussanierungsgesetz (WWFSG; Gesetzesnummer 20000049) § 5 (`LWI40017739`, ab 1. Jänner 2026), § 6 (`LWI40013183`), § 7
(`LWI40016678`), § 9 (`LWI40016679`), § 15 (`LWI40001186`), § 25b (`LWI40001199`), § 26 (`LWI40016681`), § 29 (`LWI40017129`), § 31 (`LWI40001206`), § 77 (`LWI40001254`).

Zitate:
* **§ 5 Z 1 WWFSG (Auszug):** „Bei Übertragung des Eigentums einer Fläche in Gebieten für geförderten Wohnbau“, „die Höhe von
  188,- Euro pro Quadratmeter der oberirdischen Bruttogrundfläche (BGF) bei raumbildenden Bauteilen nicht überschritten wird“,
  „ein laufender Bauzins darf die Höhe von 0,68 Euro pro Quadratmeter BGF im Monat nicht überschreiten“.
* **§ 6 Abs 4 WWFSG (Auszug):** „ausgenommen die Förderung der Errichtung von Kleingartenwohnhäusern, Eigenheimen auf
  Pachtgründen und Heimen, wenn die Förderung lediglich in der Gewährung von Annuitäten- oder Zinsenzuschüssen besteht - auf der
  Liegenschaft ein Veräußerungsverbot zu Gunsten des Landes einzuverleiben“.
* **§ 6 Abs 5 WWFSG (Auszug):** „ein Pfandrecht in Höhe von 150 vH des zugesicherten Baukostenzuschusses bzw.
  nichtrückzahlbaren Beitrages einzuverleiben“.
* **§ 7 Abs 2 WWFSG:** „Förderungsmaßnahmen gemäß Abs. 1 Z 5 dürfen weder allein noch ausschließlich in Verbindung mit Z 4
  gewährt werden.“
* **§ 9 Abs 5 WWFSG (Auszug):** „Vom Erhalt von Förderungsmitteln sind ausgeschlossen: 1. der Bund und die Länder sowie
  ausländische Staaten, 2. gemeinnützige Verwaltungsvereinigungen“, „3. Bauvereinigungen, denen die Anerkennung der
  Gemeinnützigkeit entzogen worden ist.“
* **§ 15 Abs 1 WWFSG (Auszug):** „wenn dafür keine Förderung gemäß § 7 Abs. 1 Z 1, 2 oder 4 in Anspruch genommen wird.“
* **§ 15 Abs 2 WWFSG (Auszug):** „§§ 5, 6 Abs. 2 und 29 Abs. 1 dritter Satz gelten nicht.“, „§ 31 gilt nicht.“
* **§ 5 Z 1 Satz 3 WWFSG (Auszug):** „Die Beträge dürfen ab dem Zeitpunkt des Grunderwerbs gemäß § 63 Abs. 1 letzter Satz verzinst werden“.
* **§ 25b Abs 2 WWFSG (Auszug):** „darf nur an Förderungswerber erfolgen, die eine Förderung gemäß § 7 Abs. 1 Z 1, 2 oder 3 in
  Anspruch nehmen.“
* **§ 26 Abs 3 WWFSG (Auszug):** „Die rechtskräftige Baubewilligung darf bei sonstigem Ausschluss von der Förderungsgewährung
  im Zeitpunkt der Antragstellung maximal 3 Jahre zurückliegen.“
* **§ 29 Abs 4 WWFSG (Auszug):** „der Stadt Wien ein Vorschlagsrecht für so viele der geförderten Wohnungen einzuräumen hat, als
  bis zu 50 vH der geförderten Nutzfläche entspricht. Diese Bestimmung findet auf Mietwohnungen, die nachweislich für eine
  Baugruppe oder durch eine Baugruppe im Sinne des § 2 Z 16 selbst errichtet werden, keine Anwendung.“
* **§ 31 Abs 1 WWFSG:** „Mit der Bauführung darf zwar vor schriftlicher Zusicherung der Förderung, jedoch nicht vor der
  Bewertung der Bauvorhaben hinsichtlich ihrer planerischen und ökologischen Qualität (§ 28) begonnen werden.“
* **§ 77 Abs 4 Z 4 WWFSG (Auszug):** „in einem Pauschalbetrag unter Berücksichtigung der Mietzinsbildungsvorschriften §§ 62 bis
  66 in Höhe von 25 bis 50 vH der auf die Wohnhausanlage bzw. auf das Heim entfallenden Förderungsleistung festzusetzen“,
  „im Ausmaß von nicht mehr als 56,59 Euro je Quadratmeter Nutzfläche begehrt wird“, „ist kein Pauschalbetrag zu leisten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

§ 5 Z 1 in der Fassung mit den ‚Gebieten für geförderten Wohnbau‘ gilt ab 1. Jänner 2026. Die frühere Fassung
(ab 21. März 2019) nennt dieselben Beträge ohne die Einschränkung auf diese Gebiete; davor steht kein Betrag im
Gesetz (`none`). § 29 Abs 4 Satz 2 (Baugruppe) gilt ab 1. Jänner 2025 (`LWI40017129`). § 7 Abs 2, § 9 Abs 5, § 26 Abs 3 Satz 2,
§ 29 Abs 4 Satz 1, § 31 und § 77 lauten in den gelesenen Fassungen seit 2015 gleich; die Funktionen dazu sagen nichts über
frühere Tage (`none`). § 6 Abs 4 und 5 lauten in den Fassungen 2015 und 2019 gleich. Die
Funktionen zu § 6 Abs 4 und 5, § 7 Abs 2 und zum Rahmen des § 77 Abs 4 Z 4 (`veraeusserungsverbot`, `zustimmungNoetig`,
`pfandrecht`, `zusammenstellungZulaessig`, `pauschaleRahmen`) haben keinen Tag und geben die gelesenen Fassungen wieder.

**Übergangsrecht:** LGBl. für Wien Nr. 42/2024 Art. II Abs 2 lautet: ‚Für alle zum Zeitpunkt des Inkrafttretens bereits
zugesicherten Förderungen gelten die bisherigen gesetzlichen Bestimmungen.‘ (Inkrafttreten 1. Jänner 2025.) Der Tag `zusicherung` ist deshalb der Tag der
Förderungszusicherung, ohne Zusicherung der Tag der Beurteilung. LGBl. für Wien Nr. 69/2018 Art. VII Abs 1
lässt das alte Recht für die am 21. März 2019 anhängigen Verfahren und für bereits zugesicherte Förderungen gelten (§ 5); bei
einem damals anhängigen Verfahren ist als `zusicherung` ein Tag vor dem 21. März 2019 anzugeben. LGBl. Nr. 44/2025 Art. II
(1. Jänner 2026): Abs 3 wendet das neue Recht auf anhängige, noch nicht genehmigte Ansuchen an, Abs 4 das bisherige auf bereits
Zugesichertes. Die Übergangsbestimmungen der Novellen 7/2024 (nur Wohnbeihilfe) und 9/2024 (Zugesichertes,
Ergänzungsförderungen) ändern hier kein Ergebnis. (LGBl. gelesen am 26. Dezember 2026.)

## Rechtsprechung

Abgefragt (RIS, 26. Dezember 2026): Norm `Wohnbauförderungs- und WohnhaussanierungsG Wr 1989` §§ 5, 6, 9, 77 bei Justiz und
VwGH, ohne Treffer.

## Befunde

* **Außerhalb der Gebiete für geförderten Wohnbau nennt § 5 Z 1 seit 2026 keinen Betrag:** Die Angemessenheit der Grundkosten
  bleibt Grundsatz, die 188 € sind dort kein Maßstab (`grundkostenAngemessen` gibt `none`).
* **Die Grenze 56,59 € beim Pauschalbetrag ist wertgesichert** (jeweils zum 1. April nach dem Verbraucherpreisindex 2000); das Modell
  nimmt den am Tag der Veräußerung geltenden Betrag als Eingabe.
* **Vorschlagsrecht:** ‚bis zu 50 vH‘ ist eine Obergrenze, kein fester Anteil.

**Lesarten und Annahmen:** (1) Beträge in Cent, Flächen in Hundertstel Quadratmeter. (2) *Lesart:* Die drei Jahre des § 26 Abs 3
sind eine Ausschlussfrist mit Antrag; ob sich ihr Ende nach § 903 ABGB oder § 33 AVG verschiebt, bleibt offen. (3) *Lesart:* Ob
‚Heime‘ in § 6 Abs 4 auch die Förderung eines Wohnheims mit anderen Förderungsarten neben Zuschüssen meint, ist nach ‚lediglich‘
so gelesen: Die Ausnahme greift nur, wenn die Förderung nur aus Zuschüssen besteht, für alle drei genannten Bauten.

## Nicht modelliert

* § 25a Abs 1 (Beteiligung des Landes nur an bestimmten Unternehmen, Z 7), § 15 Abs 2 Z 2, Z 3 Satz 2 (Förderung begonnener
  Bauvorhaben nur, wenn die Bedingung des § 29 Abs 4 erfüllbar ist) und Abs 3.
* § 5 Z 2 und 3 (Wirtschaftlichkeit, Angemessenheit der Gesamtbaukosten: Wertungen), § 6 Abs 1 bis 3 (Finanzierung,
  Darlehensbedingungen der Verordnung), Abs 6 und 7 (Bankgarantie, Veräußerungsverbot im Widmungsanteil).
* § 9 Abs 1 bis 4 (Förderungswerber je Objektart und Gleichstellung), § 29 Abs 1 bis 3, 4a, 5, 6 (Zusicherung), § 31 Abs 2 und 3,
  § 77 Abs 1 bis 3 und Abs 4 Z 1 bis 3 (Eigentumsübertragung an Mieter).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 5, 6, 7, 9, 15, 25b, 26, 29, 31, 77 WWFSG (Förderungsvoraussetzungen Neubau) | `baubewilligung_drei_jahre`, `pauschale_bandbreite`, `vorschlagsrecht_haelfte`

namespace AustrianLawLean.WWFSG.Neubau

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)

def inkraft2015 : Datum := ⟨2015, 1, 1⟩
def inkraft2019 : Datum := ⟨2019, 3, 21⟩
def inkraft2025 : Datum := ⟨2025, 1, 1⟩
def inkraft2026 : Datum := ⟨2026, 1, 1⟩

/-! ## Grundkosten (§ 5 Z 1) -/

/-- Die Obergrenze je Quadratmeter oberirdischer Bruttogrundfläche in Cent. -/
def grundkostenJeQm : Nat := 18800

/-- Der Höchstbauzins je Quadratmeter BGF und Monat in Cent. -/
def bauzinsJeQm : Nat := 68

/-- § 5 Z 1 Sätze 1 und 2, § 15 Abs 2 Z 1: Halten die Grundkosten die Obergrenze? Sie gilt bei Übertragung des Eigentums und bei
    einmaliger Bauzinsvorauszahlung (`erwerbOderVorauszahlung`). `ausgenommen` ist ein Gebäude nach § 2 Z 3, 4, 4a,
    `beitragsgefoerdert` eine Errichtung von Wohnungen mit nichtrückzahlbarem Beitrag (§ 15 Abs 2 gilt ‚bei Wohnungen‘: § 5 gilt
    nicht; für Heime `false`). Satz 3 erlaubt Zinsen ab dem
    Grunderwerb: `zinsenJeQm` in Cent, `none` unbekannt; dann ist ein Preis über 188 € offen. `none`: die Grenze gilt nicht.
    Preis in Cent, BGF in Hundertstel Quadratmeter. -/
def grundkostenAngemessen (zusicherung : Datum) (erwerbOderVorauszahlung gebietGefoerdert mehrgeschossig ausgenommen
    beitragsgefoerdert : Bool) (preis bgf : Nat) (zinsenJeQm : Option Nat) : Option Wertung :=
  if Datum.lt zusicherung inkraft2019 || !erwerbOderVorauszahlung || !mehrgeschossig || ausgenommen || beitragsgefoerdert
      || (Datum.le inkraft2026 zusicherung && !gebietGefoerdert) then none
  else some (
    if preis * 100 ≤ grundkostenJeQm * bgf then .ja
    else match zinsenJeQm with
      | none => .offen
      | some z => Wertung.ofBool (decide (preis * 100 ≤ (grundkostenJeQm + z) * bgf)))

/-- § 5 Z 1 Satz 2, § 15 Abs 2 Z 1: Hält der laufende Bauzins (Cent je Monat) die Grenze von 0,68 € je m² BGF? Darüber ist es
    offen, soweit Zinsen nach Satz 3 erlaubt sein können oder (ab 2026) die Fläche nicht in einem Gebiet für geförderten Wohnbau
    liegt: Ob die Einschränkung des Satzes 1 auch den Bauzins trifft, ist eine Lesartfrage. -/
def bauzinsAngemessen (zusicherung : Datum) (gebietGefoerdert mehrgeschossig ausgenommen beitragsgefoerdert zinsenAusgeschlossen : Bool)
    (monatszins bgf : Nat) : Option Wertung :=
  if Datum.lt zusicherung inkraft2019 || !mehrgeschossig || ausgenommen || beitragsgefoerdert then none
  else some (
    if monatszins * 100 ≤ bauzinsJeQm * bgf then .ja
    else if zinsenAusgeschlossen && !(Datum.le inkraft2026 zusicherung && !gebietGefoerdert) then .nein
    else .offen)

example : grundkostenAngemessen ⟨2026, 6, 1⟩ true true true false false 18800000 100000 (some 0) = some .ja ∧
    grundkostenAngemessen ⟨2026, 6, 1⟩ true true true false false 18800001 100000 (some 0) = some .nein ∧
    grundkostenAngemessen ⟨2026, 6, 1⟩ true true true false false 18800001 100000 none = some .offen ∧
    grundkostenAngemessen ⟨2026, 6, 1⟩ true true true false false 19000000 100000 (some 200) = some .ja ∧
    grundkostenAngemessen ⟨2026, 6, 1⟩ true false true false false 30000000 100000 (some 0) = none ∧
    grundkostenAngemessen ⟨2025, 6, 1⟩ true false true false false 30000000 100000 (some 0) = some .nein ∧
    grundkostenAngemessen ⟨2025, 6, 1⟩ false true true false false 30000000 100000 (some 0) = none ∧
    grundkostenAngemessen ⟨2025, 6, 1⟩ true true false false false 1 100000 none = none ∧
    grundkostenAngemessen ⟨2025, 6, 1⟩ true true true true false 1 100000 none = none ∧
    grundkostenAngemessen ⟨2025, 6, 1⟩ true true true false true 1 100000 none = none ∧
    grundkostenAngemessen ⟨2019, 3, 20⟩ true true true false false 1 100000 none = none ∧
    grundkostenAngemessen ⟨2019, 3, 21⟩ true true true false false 1 100000 none = some .ja := by decide

example : bauzinsAngemessen ⟨2026, 6, 1⟩ true true false false true 68000 100000 = some .ja ∧
    bauzinsAngemessen ⟨2026, 6, 1⟩ true true false false true 68001 100000 = some .nein ∧
    bauzinsAngemessen ⟨2026, 6, 1⟩ true true false false false 68001 100000 = some .offen ∧
    bauzinsAngemessen ⟨2026, 6, 1⟩ false true false false true 68001 100000 = some .offen ∧
    bauzinsAngemessen ⟨2025, 6, 1⟩ false true false false true 68001 100000 = some .nein ∧
    bauzinsAngemessen ⟨2026, 6, 1⟩ true true false true true 68000 100000 = none := by decide

/-! ## Sicherung des Landes (§ 6 Abs 4 und 5) -/

/-- Was gefördert errichtet wird, soweit § 6 Abs 4 unterscheidet. -/
inductive Bauart where
  | kleingartenwohnhaus
  | eigenheimPachtgrund
  | heim
  | sonstiges
  deriving DecidableEq, Repr

/-- § 6 Abs 4: Ist nach Zusicherung einer Förderung nach § 7 Abs 1 Z 1 bis 4 ein Veräußerungsverbot einzuverleiben?
    Nicht bei den drei genannten Bauten, wenn die Förderung nur in Annuitäten- oder Zinsenzuschüssen besteht. -/
def veraeusserungsverbot (art : Bauart) (nurZuschuesseZinsen : Bool) : Bool := art == .sonstiges || !nurZuschuesseZinsen

example : veraeusserungsverbot .sonstiges true = true ∧ veraeusserungsverbot .heim true = false ∧
    veraeusserungsverbot .kleingartenwohnhaus true = false ∧ veraeusserungsverbot .eigenheimPachtgrund true = false ∧
    veraeusserungsverbot .heim false = true := by decide

/-- § 6 Abs 4 letzter Satz: Übertragungen, für die die Zustimmung des Landes nicht nötig ist. -/
inductive Uebertragung where
  /-- Anteil am Mindestanteil einer Eigentümerpartnerschaft an den Partner. -/
  | anPartnerDerEigentuemerpartnerschaft
  /-- Aufteilung nach Scheidung, Aufhebung, Nichtigerklärung an den früheren Ehegatten. -/
  | aufteilungEhe
  /-- Aufteilung nach Auflösung oder Nichtigerklärung der eingetragenen Partnerschaft. -/
  | aufteilungPartnerschaft
  | andere
  deriving DecidableEq, Repr

/-- § 6 Abs 4: Braucht die Veräußerung trotz Verbots die Zustimmung des Landes? -/
def zustimmungNoetig (u : Uebertragung) : Bool := u == .andere

example : zustimmungNoetig .aufteilungEhe = false ∧ zustimmungNoetig .aufteilungPartnerschaft = false ∧
    zustimmungNoetig .anPartnerDerEigentuemerpartnerschaft = false ∧ zustimmungNoetig .andere = true := by decide

/-- § 6 Abs 5: Höhe des Pfandrechts auf Förderungsdauer, 150 vH von Baukostenzuschuss und nichtrückzahlbarem Beitrag, in Cent
    (abgerundet). -/
def pfandrecht (zuschussUndBeitrag : Nat) : Nat := zuschussUndBeitrag * 150 / 100

theorem pfandrecht_monoton (a b : Nat) (h : a ≤ b) : pfandrecht a ≤ pfandrecht b := by
  unfold pfandrecht
  omega

example : pfandrecht 1000000 = 1500000 ∧ pfandrecht 3 = 4 := by decide
example : pfandrecht 100 ≤ pfandrecht 200 := pfandrecht_monoton 100 200 (by omega)

/-! ## Arten der Förderung und Ausschluss (§ 7 Abs 2, § 9 Abs 5) -/

/-- Die Förderungsarten des § 7 Abs 1 (Z 6 entfallen). -/
inductive Art where
  | z1 | z2 | z3 | z4 | z5 | z7 | z8
  deriving DecidableEq, Repr

/-- § 7 Abs 2, § 15 Abs 1, § 25b Abs 2: Steht der Zusammenstellung eine dieser Sperren entgegen? Z 5 weder allein noch nur mit
    Z 4; der nichtrückzahlbare Beitrag (Z 3) nicht neben Z 1, 2 oder 4; die Übertragung von Ansprüchen auf Zuteilung von
    Bausparkassendarlehen (Z 8, § 25b Abs 2) nur an Werber, die Z 1, 2 oder 3 in Anspruch nehmen (die Zahlungen an die Bausparkassen
    selbst regelt Abs 1 und sind hier nicht beschränkt). `true` heißt nur: keine dieser drei Sperren. -/
def zusammenstellungZulaessig (arten : List Art) : Bool :=
  (!arten.contains .z5 || arten.any (fun a => a != .z5 && a != .z4)) &&
  (!arten.contains .z3 || !arten.any (fun a => a == .z1 || a == .z2 || a == .z4)) &&
  (!arten.contains .z8 || arten.any (fun a => a == .z1 || a == .z2 || a == .z3))

theorem ersatzdarlehen_nie_allein (arten : List Art) (h : arten.contains .z5 = true)
    (h4 : ∀ a ∈ arten, a = .z5 ∨ a = .z4) : zusammenstellungZulaessig arten = false := by
  have : arten.any (fun a => a != .z5 && a != .z4) = false := by
    simp only [List.any_eq_false]
    intro a ha
    cases h4 a ha with
    | inl e => simp [e]
    | inr e => simp [e]
  have h' : Art.z5 ∈ arten := by simpa using h
  simp [zusammenstellungZulaessig, this, h']

example : zusammenstellungZulaessig [.z5] = false ∧ zusammenstellungZulaessig [.z5, .z4] = false ∧
    zusammenstellungZulaessig [.z5, .z1] = true ∧ zusammenstellungZulaessig [.z4] = true ∧
    zusammenstellungZulaessig [] = true := by decide
example : zusammenstellungZulaessig [.z3] = true ∧ zusammenstellungZulaessig [.z1, .z3] = false ∧
    zusammenstellungZulaessig [.z3, .z2] = false ∧ zusammenstellungZulaessig [.z3, .z4] = false ∧
    zusammenstellungZulaessig [.z3, .z5] = true ∧ zusammenstellungZulaessig [.z8] = false ∧
    zusammenstellungZulaessig [.z8, .z1] = true ∧ zusammenstellungZulaessig [.z8, .z2] = true ∧
    zusammenstellungZulaessig [.z8, .z3] = true ∧ zusammenstellungZulaessig [.z8, .z4] = false := by decide
example : zusammenstellungZulaessig [.z4, .z5, .z5] = false := ersatzdarlehen_nie_allein _ (by decide) (by decide)

/-- Wer um Förderung ansucht, soweit § 9 Abs 5 ausschließt. -/
inductive Werber where
  | bundOderLand
  | auslaendischerStaat
  | gemeinnuetzigeVerwaltungsvereinigung
  | bauvereinigungOhneAnerkennung
  | andere
  deriving DecidableEq, Repr

/-- § 9 Abs 5: Ist der Werber vom Erhalt von Förderungsmitteln ausgeschlossen? `none` für Tage vor 2015. -/
def ausgeschlossen (tag : Datum) (w : Werber) : Option Bool :=
  if Datum.lt tag inkraft2015 then none else some (w != .andere)

example : ausgeschlossen ⟨2026, 1, 1⟩ .bundOderLand = some true ∧ ausgeschlossen ⟨2026, 1, 1⟩ .auslaendischerStaat = some true ∧
    ausgeschlossen ⟨2026, 1, 1⟩ .gemeinnuetzigeVerwaltungsvereinigung = some true ∧
    ausgeschlossen ⟨2026, 1, 1⟩ .bauvereinigungOhneAnerkennung = some true ∧
    ausgeschlossen ⟨2026, 1, 1⟩ .andere = some false ∧ ausgeschlossen ⟨2014, 12, 31⟩ .andere = none := by decide

/-! ## Alter der Baubewilligung (§ 26 Abs 3 Satz 2) -/

/-- § 26 Abs 3 Satz 2: War die rechtskräftige Baubewilligung beim Antrag höchstens drei Jahre alt? Am letzten Tag ja; fällt er
    auf ein freies Ende, bleibt offen, ob es sich verschiebt. `none` vor 2015. -/
def baubewilligungFrisch (bewilligt antrag : Datum) : Option Wertung :=
  if Datum.lt antrag inkraft2015 then none
  else some (rechtzeitigMitOderOhneVerschiebung (Datum.plusJahre bewilligt 3) antrag)

/-- Beide Seiten: Bewilligung am 2. März 2023 (Donnerstag), letzter Tag 2. März 2026 (Montag). -/
theorem baubewilligung_drei_jahre :
    baubewilligungFrisch ⟨2023, 3, 2⟩ ⟨2026, 3, 2⟩ = some .ja ∧
    baubewilligungFrisch ⟨2023, 3, 2⟩ ⟨2026, 3, 3⟩ = some .nein := by decide +kernel

/-- Letzter Tag Sonntag, 1. März 2026: am Montag offen (Verschiebung nicht entschieden), am Dienstag zu spät. -/
example : baubewilligungFrisch ⟨2023, 3, 1⟩ ⟨2026, 3, 2⟩ = some .offen ∧
    baubewilligungFrisch ⟨2023, 3, 1⟩ ⟨2026, 3, 3⟩ = some .nein ∧
    baubewilligungFrisch ⟨2011, 1, 1⟩ ⟨2014, 1, 1⟩ = none := by decide +kernel

/-! ## Vorschlagsrecht und Baubeginn (§ 29 Abs 4, § 31 Abs 1) -/

/-- § 29 Abs 4: Höchste geförderte Nutzfläche, für die das Vorschlagsrecht der Stadt Wien einzuräumen ist (50 vH, abgerundet);
    keine bei Mietwohnungen für oder durch eine Baugruppe (ab 2025). Flächen in Hundertstel Quadratmeter. `none` vor 2015. -/
def vorschlagsrechtHoechstflaeche (zusicherung : Datum) (gefoerderteFlaeche : Nat) (baugruppenMiete : Bool) : Option Nat :=
  if Datum.lt zusicherung inkraft2015 then none
  else some (if baugruppenMiete && Datum.le inkraft2025 zusicherung then 0 else gefoerderteFlaeche / 2)

theorem vorschlagsrecht_haelfte (tag : Datum) (f : Nat) (b : Bool) (n : Nat)
    (h : vorschlagsrechtHoechstflaeche tag f b = some n) : 2 * n ≤ f := by
  unfold vorschlagsrechtHoechstflaeche at h
  split at h
  · simp at h
  · simp only [Option.some.injEq] at h
    split at h <;> omega

example : vorschlagsrechtHoechstflaeche ⟨2026, 1, 1⟩ 100001 false = some 50000 ∧
    vorschlagsrechtHoechstflaeche ⟨2026, 1, 1⟩ 100000 true = some 0 ∧
    vorschlagsrechtHoechstflaeche ⟨2024, 1, 1⟩ 100000 true = some 50000 ∧
    vorschlagsrechtHoechstflaeche ⟨2014, 1, 1⟩ 100000 false = none := by decide
example : 2 * 50000 ≤ 100000 := vorschlagsrecht_haelfte ⟨2026, 1, 1⟩ 100000 false 50000 (by decide)

/-- § 31 Abs 1, § 15 Abs 2 Z 3: Darf mit der Bauführung begonnen werden? Die Zusicherung braucht es noch nicht, die Bewertung
    (§ 28) schon. Bei Errichtung von Wohnungen (nicht Heimen) mit nichtrückzahlbarem Beitrag gilt § 31 nicht (`none`). `none` auch vor 2015. -/
def baubeginnErlaubt (tag : Datum) (beitragsgefoerdert bewertet : Bool) : Option Bool :=
  if Datum.lt tag inkraft2015 || beitragsgefoerdert then none else some bewertet

example : baubeginnErlaubt ⟨2026, 1, 1⟩ false true = some true ∧ baubeginnErlaubt ⟨2026, 1, 1⟩ false false = some false ∧
    baubeginnErlaubt ⟨2026, 1, 1⟩ true false = none ∧ baubeginnErlaubt ⟨2014, 1, 1⟩ false true = none := by decide

/-! ## Pauschalbetrag bei Veräußerung (§ 77 Abs 4 Z 4) -/

/-- § 77 Abs 4 Z 4 Satz 1: Bandbreite des Pauschalbetrags, 25 bis 50 vH der auf Anlage oder Heim entfallenden
    Förderungsleistung, in Cent. Die untere Grenze ist auf-, die obere abgerundet, damit beide eingehalten sind (die Rundung
    regelt das Gesetz nicht). -/
def pauschaleRahmen (foerderung : Nat) : Nat × Nat := ((foerderung * 25 + 99) / 100, foerderung * 50 / 100)

theorem pauschale_bandbreite (f : Nat) (h : 2 ≤ f) : (pauschaleRahmen f).1 ≤ (pauschaleRahmen f).2 ∧
    f ≤ 4 * (pauschaleRahmen f).1 ∧ 2 * (pauschaleRahmen f).2 ≤ f := by
  simp only [pauschaleRahmen]
  omega

example : (pauschaleRahmen 1000001).1 ≤ (pauschaleRahmen 1000001).2 := (pauschale_bandbreite 1000001 (by omega)).1

/-- Ergebnis des § 77 Abs 4 Z 4 Satz 2 bis 4. -/
inductive Pauschale where
  /-- Es ist kein Pauschalbetrag zu leisten (Reorganisationsbedarf). -/
  | entfaellt
  /-- Es kann darauf verzichtet werden (nur niedriger Finanzierungsbeitrag). -/
  | verzichtMoeglich
  /-- Im Rahmen festzusetzen. -/
  | imRahmen
  deriving DecidableEq, Repr

/-- § 77 Abs 4 Z 4 Sätze 2 und 4: `nurBeitrag` heißt, für die Mietwohnungen wird lediglich ein Finanzierungsbeitrag begehrt;
    `grenzeCent` ist die zum Stichtag geltende, wertgesicherte Grenze je Quadratmeter (Ausgangsbetrag 5659 Cent). -/
def pauschale (tag : Datum) (reorganisationsbedarfNachgewiesen nurBeitrag : Bool) (beitragJeQm grenzeCent : Nat) :
    Option Pauschale :=
  if Datum.lt tag inkraft2015 then none
  else some (if reorganisationsbedarfNachgewiesen then .entfaellt
    else if nurBeitrag && decide (beitragJeQm ≤ grenzeCent) then .verzichtMoeglich
    else .imRahmen)

example : pauschaleRahmen 1000000 = (250000, 500000) ∧
    pauschale ⟨2026, 1, 1⟩ true false 0 5659 = some .entfaellt ∧
    pauschale ⟨2026, 1, 1⟩ false true 5659 5659 = some .verzichtMoeglich ∧
    pauschale ⟨2026, 1, 1⟩ false true 5660 5659 = some .imRahmen ∧
    pauschale ⟨2026, 1, 1⟩ false false 0 5659 = some .imRahmen ∧ pauschale ⟨2014, 1, 1⟩ true true 0 5659 = none := by decide

end AustrianLawLean.WWFSG.Neubau

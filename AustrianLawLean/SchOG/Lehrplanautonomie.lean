import AustrianLawLean.Grundlagen.Wertung

/-!
# Schulautonome Lehrplanbestimmungen: Rahmen, Zuständigkeit, Aufsicht (§ 6 Abs 1b und 3 SchOG)

Fassung: RIS, geltende Fassung am 31. Dezember 2026 (CC BY 4.0). Schulorganisationsgesetz (SchOG, Gesetzesnummer `10009265`): § 6
(`NOR40244961`).

Zitate:
* **§ 6 Abs 1b SchOG:** „Die Lehrplanverordnungen haben die einzelnen Schulen zu ermächtigen, in einem vorzugebenden Rahmen
  Lehrplanbestimmungen nach den örtlichen Erfordernissen sowie im Rahmen von Schulkooperationen auf Grund dieses Bundesgesetzes zu erlassen
  (schulautonome Lehrplanbestimmungen), soweit dies unter Bedachtnahme auf die Bildungsaufgabe der einzelnen Schularten (Schulformen,
  Fachrichtungen), auf die mit deren erfolgreichen Abschluss verbundenen Berechtigungen sowie auf die Erhaltung der
  Übertrittsmöglichkeiten im Rahmen derselben Schulart (Schulform, Fachrichtung) und der Übertrittsmöglichkeiten im Sinne des § 3 Abs. 1
  vertretbar ist.“
* **§ 6 Abs 3 Satz 1 SchOG:** „Die Erlassung schulautonomer Lehrplanbestimmungen obliegt dem Schulforum bzw. dem
  Schulgemeinschaftsausschuss.“
* **§ 6 Abs 3 Satz 5 SchOG:** „Die zuständige Schulbehörde hat die schulautonomen Lehrplanbestimmungen im erforderlichen Ausmaß aufzuheben,
  wenn sie nicht der Ermächtigung (Abs. 1b) entsprechen oder über die einzelne Schule hinausgehende Interessen der Schüler und
  Erziehungsberechtigten nicht in ausreichendem Maße berücksichtigt worden sind.“
* **§ 6 Abs 3 Satz 6 SchOG:** „Schulautonome Lehrplanbestimmungen, die gegenüber dem verordneten Lehrplan zusätzliche personelle oder
  ausstattungsmäßige Ressourcen erfordern, bedürfen der Genehmigung der zuständigen Schulbehörde.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 31. 12. 2026: VwGH, VfGH und Justiz zu `SchOG §6`; VwGH mit zwei Rechtssätzen (Unterrichtsgegenstand „Italienisch“;
Gleichwertigkeit von Lehrplänen für die Ingenieur-Bezeichnung), VfGH und Justiz null Treffer. Keiner betrifft die Schulautonomie.

## Spannungen

Keine bekannt.

## Befunde

* Eine schulautonome Bestimmung im Rahmen der Ermächtigung, die alle betroffenen Interessen ausreichend berücksichtigt, braucht nur dann
  eine Genehmigung, wenn sie zusätzliche Ressourcen erfordert (`ohne_zusatzressourcen_zulaessig`, `ressourcen_brauchen_genehmigung`).

## Annahmen

* Ob die Bestimmung im Rahmen der Ermächtigung bleibt und ob die Interessen ausreichend berücksichtigt sind, sind Wertungen (`Wertung`).

## Nicht modelliert

Mutation: Die vertauschten Argumente von `Wertung.und` in `beurteile` sind gleichwertig (die Verknüpfung ist symmetrisch).

* Die Inhaltsvorgaben an den Verordnungsgeber (Abs 1, 2, 4, 4a, 5) und die Übergangslehrpläne (Abs 1a); der Rahmen steht in den
  Lehrplanverordnungen (Anlagen), die nicht nachgebaut sind.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 6 Abs 1b, 3 SchOG | `ohne_zusatzressourcen_zulaessig`, `ressourcen_brauchen_genehmigung`, `ausserhalb_aufzuheben`

namespace AustrianLawLean.SchOG.Lehrplanautonomie

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Wer erlässt schulautonome Lehrplanbestimmungen (§ 6 Abs 3 Satz 1)? Das Schulforum, wo es statt des Schulgemeinschaftsausschusses
    besteht, sonst dieser. `hatSga`: An der Schule besteht ein Schulgemeinschaftsausschuss.
    @key 10009265/p6/abs3/satz1 -/
inductive Gremium where
  | schulforum | schulgemeinschaftsausschuss
  deriving DecidableEq, Repr

/-- Das zuständige Gremium. -/
def gremium (hatSga : Bool) : Gremium := if hatSga then .schulgemeinschaftsausschuss else .schulforum

/-- Ergebnis für eine beschlossene schulautonome Bestimmung. -/
inductive Ergebnis where
  /-- Die Schulbehörde hat sie im erforderlichen Ausmaß aufzuheben. -/
  | aufzuheben
  /-- Sie braucht noch die Genehmigung der Schulbehörde. -/
  | brauchtGenehmigung
  /-- Weder aufzuheben noch genehmigungsbedürftig (oder genehmigt). -/
  | zulaessig
  /-- Nicht entschieden, weil eine Wertung offen ist. -/
  | offen
  deriving DecidableEq, Repr

/-- § 6 Abs 1b und Abs 3 Satz 5 und 6: `imRahmen` (entspricht der Ermächtigung), `interessenBeruecksichtigt` (über die Schule
    hinausgehende Interessen der Schüler und Erziehungsberechtigten ausreichend berücksichtigt), `zusatzressourcen`, `genehmigt`.
    Die Lehrplanverordnung hat die Ermächtigung nur zu geben, soweit sie mit Bildungsaufgabe, Berechtigungen und Übertritt vertretbar ist;
    das ist in `imRahmen` enthalten.
    @key 10009265/p6/abs1b
    @key 10009265/p6/abs3/satz5
    @key 10009265/p6/abs3/satz6 -/
def beurteile (imRahmen interessenBeruecksichtigt : Wertung) (zusatzressourcen genehmigt : Bool) : Ergebnis :=
  match Wertung.und imRahmen interessenBeruecksichtigt with
  | .nein => .aufzuheben
  | .offen => .offen
  | .ja => if zusatzressourcen && !genehmigt then .brauchtGenehmigung else .zulaessig

/-- § 6 Abs 3 Satz 2 und 3: Kundmachung durch Anschlag auf einen Monat, dann Hinterlegung bei der Schulleitung; Einsicht für Schüler,
    Erziehungsberechtigte und an Berufsschulen auch Lehrberechtigte.
    @key 10009265/p6/abs3/satz2
    @key 10009265/p6/abs3/satz3 -/
inductive Person where
  | schueler | erziehungsberechtigte | lehrberechtigte | sonstige
  deriving DecidableEq, Repr

/-- Wer darf auf Verlangen Einsicht nehmen? -/
def einsicht (berufsschule : Bool) : Person → Bool
  | .schueler => true
  | .erziehungsberechtigte => true
  | .lehrberechtigte => berufsschule
  | .sonstige => false

/-- @nicht-modelliert 10009265/p6/abs1, 10009265/p6/abs1a, 10009265/p6/abs2: Verordnungsermächtigung des Ministeriums, Anhörung der
    Bildungsdirektionen, Übergangslehrpläne und Inhalt der Lehrpläne.
    @nicht-modelliert 10009265/p6/abs3/satz4, 10009265/p6/abs3/satz7: Vorlage an die Behörde und Vorsorge des Verordnungsgebers für den
    Fall, dass nichts beschlossen oder etwas aufgehoben wird.
    @nicht-modelliert 10009265/p6/abs4, 10009265/p6/abs4a, 10009265/p6/abs5: Unterrichtsgegenstände, Betreuungspläne und
    Religionsunterricht: Vorgaben an den Verordnungsgeber. -/
theorem ohne_zusatzressourcen_zulaessig : beurteile ja ja false false = .zulaessig ∧ beurteile ja ja true true = .zulaessig := by
  decide

/-- Zusätzliche Ressourcen brauchen die Genehmigung. -/
theorem ressourcen_brauchen_genehmigung : beurteile ja ja true false = .brauchtGenehmigung := by decide

/-- Außerhalb der Ermächtigung oder bei nicht berücksichtigten Interessen ist aufzuheben, auch wenn genehmigt; offen bleibt offen. -/
theorem ausserhalb_aufzuheben :
    beurteile nein ja false true = .aufzuheben ∧ beurteile ja nein false false = .aufzuheben ∧
    beurteile offen nein false false = .aufzuheben ∧ beurteile offen ja false false = .offen ∧
    beurteile ja offen true false = .offen := by decide

/-- Gremium und Einsicht. -/
theorem gremium_und_einsicht :
    gremium true = .schulgemeinschaftsausschuss ∧ gremium false = .schulforum ∧ einsicht false .lehrberechtigte = false ∧
    einsicht true .lehrberechtigte = true ∧ einsicht false .schueler = true ∧ einsicht false .erziehungsberechtigte = true ∧
    einsicht true .sonstige = false := by decide

end AustrianLawLean.SchOG.Lehrplanautonomie

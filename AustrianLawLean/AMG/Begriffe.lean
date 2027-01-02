import AustrianLawLean.AMG.Begriff

/-!
# Inverkehrbringen, Händler, Nebenwirkung (§§ 2 bis 2b AMG)

Fassung: RIS, Arzneimittelgesetz (AMG, Gesetzesnummer `10010441`), geltende Fassung am 1. Jänner 2027, CC BY 4.0. § 2 (`NOR40256789`), § 2a (`NOR40241748`), § 2b (`NOR40256790`).

* **Inverkehrbringen:** „„Inverkehrbringen“ ist das Vorrätighalten, das Feilhalten oder die Abgabe von Arzneimitteln oder Wirkstoffen.“ Gesicherte Ware, die dem Gesetz nicht entspricht und nicht zu Verbrauchern kommt, ist nicht in Verkehr (§ 2 Abs 11).
* **Schwerwiegend:** Eine Nebenwirkung ist schwerwiegend, wenn sie tödlich oder lebensbedrohend ist, eine Behandlung im Spital nötig macht oder verlängert, zu bleibender oder schwerer Behinderung führt oder angeboren ist (§ 2b Abs 2).
* **Missbrauch:** die beabsichtigte, ständige oder sporadische übermäßige Verwendung mit körperlichen oder psychischen Schäden als Folge (§ 2b Abs 3).
* Die meisten übrigen Begriffe haben allein keine Rechtsfolge. Sie stehen unter „Nicht modelliert“.

## Rechtsprechung

Abgefragt über `AMG §2` (OGH) und `AMG 1983 §2` (VwGH) am 1. Jänner 2027, alle Rechtssätze gelesen; zu §§ 2a und 2b nicht abgefragt.

* **Anwenden ist keine Abgabe:** Abgabe ist die Einräumung der körperlichen Verfügungsgewalt; die Verabreichung durch den behandelnden Arzt ist keine (VwGH Ro 2024/11/0015, 26. Februar 2026, ECLI:AT:VWGH:2026:RO2024110015.J04; ebenso OGH 4 Ob 139/08g, RS0124010). Im Modell ist sie `Handlung.andere`.
* **Zum Verkauf bereitgehalten** wird ein Arzneimittel, wenn ein Kaufvertrag durch Übergabe ohne besondere weitere Maßnahme erfüllt werden kann; wer es erst importieren muss, hält es nicht bereit (OGH RS0107778, zuletzt 3 Ob 113/03v).

## Nicht modelliert

* @nicht-modelliert p2/abs15: Begriff ‚Verbraucher‘: Erwerb für den Eigengebrauch, auch durch juristische Personen; ob so erworben wird, ist selbst die Tatsachenfrage.
* @nicht-modelliert p2/abs1: Begriff ‚Anwender‘, Aufzählung von Berufen ohne eigene Rechtsfolge.
* @nicht-modelliert p2/abs3: Begriff des Vollgroßhändlers über die Versorgungsfähigkeit, Wertung zu § 57.
* @nicht-modelliert p2/abs3a: Begriff ‚Arzneimittelvermittler‘, ohne eigene Rechtsfolge.
* @nicht-modelliert p2/abs3b: Begriff ‚Bulkware‘, Herstellungsstufe.
* @nicht-modelliert p2/abs4: Begriff ‚Charge‘.
* @nicht-modelliert p2/abs5: Begriff ‚Chargenbezeichnung‘.
* @nicht-modelliert p2/abs5a: Begriff des Compassionate Use Programms durch Verweis auf Unionsrecht; die Genehmigung rechnet `AMG.Zulassungspflicht`.
* @nicht-modelliert p2/abs6a: Begriff ‚Endprodukt‘.
* @nicht-modelliert p2/abs7: Begriff der gegenseitigen Anerkennung und des dezentralisierten Verfahrens durch Verweis auf Unionsrecht.
* @nicht-modelliert p2/abs7a: Begriff ‚Fernabsatz‘; die Abgabe im Fernabsatz rechnet `AMG.Abgabe`.
* @nicht-modelliert p2/abs7b: Beispiele für Fernkommunikationsmittel.
* @nicht-modelliert p2/abs7c: Begriff der Abgabe durch Fernabsatz; siehe `AMG.Abgabe`.
* @nicht-modelliert p2/abs8: Begriff ‚Haltbarkeit‘.
* @nicht-modelliert p2/abs9: Begriff ‚Handelspackung‘.
* @nicht-modelliert p2/abs10: Begriff ‚Herstellen‘, Aufzählung der Tätigkeiten ohne eigene Rechtsfolge; der zweite Satz ist nur der Vermerk über die Aufhebung des Abs 10a.
* @nicht-modelliert p2/abs11a: Begriff ‚magistrale Zubereitung‘; ohne eigene Rechtsfolge in diesem Abschnitt.
* @nicht-modelliert p2/abs11b: Begriff ‚offizinale Zubereitung‘, ohne eigene Rechtsfolge in diesem Abschnitt.
* @nicht-modelliert p2/abs11c: Begriff ‚Neuverblisterung‘; neuverblisterte Arzneimittel rechnet `AMG.Zulassungspflicht`.
* @nicht-modelliert p2/abs12: Begriff ‚nichtklinische Prüfung‘.
* @nicht-modelliert p2/abs13: Begriff ‚Pharmareferent‘ für § 72.
* @nicht-modelliert p2/abs13b: Begriff der sachkundigen Person durch Verweis auf Unionsrecht.
* @nicht-modelliert p2/abs14: Begriff der Unbedenklichkeit, reine Abwägung; sie geht als Wertung in `AMG.Anforderungen` ein.
* @nicht-modelliert p2/abs15a: Begriff der Vermittlung von Arzneimitteln.
* @nicht-modelliert p2/abs16: Begriff ‚Verfalldatum‘; in `AMG.Anforderungen` ist es ein Datum.
* @nicht-modelliert p2/abs17: Begriff der Wirksamkeit.
* @nicht-modelliert p2/abs18: Begriff der Wirkung.
* @nicht-modelliert p2/abs19: Begriff des zentralen Verfahrens durch Verweis auf Unionsrecht.
* @nicht-modelliert p2/abs20: Begriff ‚Zwischenprodukt‘.
* @nicht-modelliert p2a/t1: Einleitung der Begriffe zur klinischen Prüfung; sie gelten ergänzend zur Verordnung (EU) Nr. 536/2014 (Paket 2).
* @nicht-modelliert p2a/z1: Begriff ‚EU-Portal‘.
* @nicht-modelliert p2a/z2: Begriff der lokalen Ethikkommission.
* @nicht-modelliert p2a/z3: Verweis auf § 1034 ABGB.
* @nicht-modelliert p2a/z4: Begriff ‚Prüfstelle‘.
* @nicht-modelliert p2a/z5: Begriff ‚Audit‘ mit seiner Unabhängigkeit; Pflicht und Folgen stehen bei der klinischen Prüfung (Paket 2).
* @nicht-modelliert p2a/z6: Begriff ‚Monitoring‘.
* @nicht-modelliert p2b/abs4: Begriff des Risikomanagement-Systems.
* @nicht-modelliert p2b/abs5: Begriff des Risikomanagement-Plans.
* @nicht-modelliert p2b/abs6: Begriff des Pharmakovigilanz-Systems.
* @nicht-modelliert p2b/abs7: Begriff der Stammdokumentation.
* @nicht-modelliert p2b/abs8: Begriff des Verantwortlichen.
* @nicht-modelliert p2b/abs9: Begriff des regelmäßigen Berichts durch Verweis auf Unionsrecht.
* @nicht-modelliert p2b/abs10: Begriff der Studie nach Zulassung.
* @nicht-modelliert p2b/abs11: Begriff des Ausschusses PRAC.
* @nicht-modelliert p2b/abs12: Begriff der Eudravigilanz-Datenbank.
* @nicht-modelliert p2b/abs13: Begriff des Datenarchivs.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 2, 2b AMG: Inverkehrbringen, Großhändler, Depositeur, Verbraucher, Nebenwirkung, Missbrauch | `amg_gesicherte_ware_nicht_in_verkehr`, `amg_schwerwiegend_beispiele`

namespace AustrianLawLean.AMG.Begriffe

open Grundlagen.Wertung Grundlagen.Wertung.Wertung

/-! ## § 2 Abs 11: Inverkehrbringen -/

/-- Was mit dem Arzneimittel geschieht. -/
inductive Handlung where
  | vorraetighalten
  | feilhalten
  | abgabe
  /-- Etwas anderes, etwa nur herstellen oder am Patienten anwenden. -/
  | andere
  deriving DecidableEq, Repr

/-- § 2 Abs 11: Ist das Inverkehrbringen? `gesetzmaessig`: das Arzneimittel entspricht dem Gesetz; `gesichert`: geeignete Maßnahmen sichern, dass es nicht zu Verbrauchern oder Anwendern gelangt.
    * @key p2/abs11/satz1
    * @key p2/abs11/satz2 -/
def inverkehrbringen (h : Handlung) (gesetzmaessig gesichert : Wertung) : Wertung :=
  match h with
  | .andere => .nein
  | _ => (und gesetzmaessig.nicht gesichert).nicht

/-- **Gesicherte Ware:** Was dem Gesetz nicht entspricht und gesichert ist, ist nicht in Verkehr. -/
theorem amg_gesicherte_ware_nicht_in_verkehr (h : Handlung) : inverkehrbringen h .nein .ja = .nein := by cases h <;> rfl

/-- Alle drei Handlungen zählen, andere nicht; bei offener Sicherung bleibt es offen. -/
theorem amg_inverkehrbringen_beispiele :
    inverkehrbringen .vorraetighalten .ja .nein = .ja ∧ inverkehrbringen .feilhalten .ja .ja = .ja ∧ inverkehrbringen .abgabe .nein .nein = .ja ∧
    inverkehrbringen .andere .ja .nein = .nein ∧ inverkehrbringen .vorraetighalten .nein .offen = .offen ∧ inverkehrbringen .abgabe .offen .ja = .offen := by
  decide

/-! ## § 2 Abs 2, 6, 13a: Händler -/

/-- § 2 Abs 2: Arzneimittel-Großhändler: entweder Gewerbetreibender mit Berechtigung zum Großhandel und Bewilligung nach § 63 Abs 1, oder ein dazu berechtigter Unternehmer aus dem übrigen EWR.
    * @key p2/abs2 -/
def grosshaendler (gewerbeGrosshandel bewilligungParagraph63 ewrUnternehmerMitBerechtigung : Bool) : Bool :=
  (gewerbeGrosshandel && bewilligungParagraph63) || ewrUnternehmerMitBerechtigung

/-- § 2 Abs 6: Depositeur: Großhändler mit Bewilligung oder öffentliche Apotheke, der ein im Ausland hergestelltes Arzneimittel im eigenen Namen in Verkehr bringt.
    * @key p2/abs6 -/
def depositeur (grosshandelMitBewilligung oeffentlicheApotheke imAuslandHergestellt imEigenenNamen : Bool) : Bool :=
  (grosshandelMitBewilligung || oeffentlicheApotheke) && imAuslandHergestellt && imEigenenNamen

/-- § 2 Abs 13a: pharmazeutischer Unternehmer: im EWR ansässig und berechtigt, unter eigenem Namen in Verkehr zu bringen, herzustellen oder Großhandel zu treiben.
    * @key p2/abs13a -/
def pharmazeutischerUnternehmer (imEwrAnsaessig berechtigt : Bool) : Bool := imEwrAnsaessig && berechtigt

/-- Händler. -/
theorem amg_haendler_beispiele :
    grosshaendler true true false = true ∧ grosshaendler true false false = false ∧ grosshaendler false true false = false ∧ grosshaendler false false true = true ∧
    depositeur true false true true = true ∧ depositeur false true true true = true ∧ depositeur false false true true = false ∧ depositeur true false false true = false ∧
    depositeur true false true false = false ∧ pharmazeutischerUnternehmer true true = true ∧ pharmazeutischerUnternehmer false true = false ∧
    pharmazeutischerUnternehmer true false = false := by
  decide

/-! ## § 2a Z 7: akademische klinische Prüfung -/

/-- Wer die Aufgaben des Sponsors übernimmt. -/
inductive Sponsortraeger where
  | pruefer
  | pruefstelle
  | universitaet
  | oeffentlicheKrankenanstalt
  /-- Jemand anderer, etwa ein Unternehmen. -/
  | andere
  deriving DecidableEq, Repr

/-- § 2a Z 7: akademische klinische Prüfung.
    * @key p2a/z7 -/
def akademischePruefung : Sponsortraeger → Bool
  | .andere => false
  | _ => true

/-- Vier Träger sind akademisch, andere nicht. -/
theorem amg_akademisch_beispiele :
    akademischePruefung .pruefer = true ∧ akademischePruefung .pruefstelle = true ∧ akademischePruefung .universitaet = true ∧
    akademischePruefung .oeffentlicheKrankenanstalt = true ∧ akademischePruefung .andere = false := by
  decide

/-! ## § 2b Abs 1 bis 3: Nebenwirkung und Missbrauch -/

/-- § 2b Abs 1: Nebenwirkung ist eine schädliche und unbeabsichtigte Reaktion auf das Arzneimittel.
    * @key p2b/abs1 -/
def nebenwirkung (reaktionAufArzneimittel schaedlich unbeabsichtigt : Wertung) : Wertung :=
  und reaktionAufArzneimittel (und schaedlich unbeabsichtigt)

/-- § 2b Abs 2: Schwerwiegend, wenn eine der Folgen vorliegt.
    * @key p2b/abs2 -/
def schwerwiegend (istNebenwirkung toedlichOderLebensbedrohend stationaerNoetigOderVerlaengert bleibendeBehinderung angeboren : Wertung) : Wertung :=
  und istNebenwirkung (oder toedlichOderLebensbedrohend (oder stationaerNoetigOderVerlaengert (oder bleibendeBehinderung angeboren)))

/-- § 2b Abs 3: Missbrauch: beabsichtigte, ständige oder sporadische übermäßige Verwendung mit Schäden als Folge.
    * @key p2b/abs3 -/
def missbrauch (beabsichtigt uebermaessig schadenAlsFolge : Wertung) : Wertung := und beabsichtigt (und uebermaessig schadenAlsFolge)

/-- Nebenwirkung, schwerwiegende Nebenwirkung, Missbrauch. -/
theorem amg_schwerwiegend_beispiele :
    nebenwirkung .ja .ja .ja = .ja ∧ nebenwirkung .ja .ja .nein = .nein ∧ nebenwirkung .ja .nein .ja = .nein ∧ nebenwirkung .nein .ja .ja = .nein ∧
    schwerwiegend .ja .ja .nein .nein .nein = .ja ∧ schwerwiegend .ja .nein .ja .nein .nein = .ja ∧ schwerwiegend .ja .nein .nein .ja .nein = .ja ∧
    schwerwiegend .ja .nein .nein .nein .ja = .ja ∧ schwerwiegend .ja .nein .nein .nein .nein = .nein ∧ schwerwiegend .nein .ja .ja .ja .ja = .nein ∧
    missbrauch .ja .ja .ja = .ja ∧ missbrauch .nein .ja .ja = .nein ∧ missbrauch .ja .nein .ja = .nein ∧ missbrauch .ja .ja .nein = .nein := by
  decide

end AustrianLawLean.AMG.Begriffe

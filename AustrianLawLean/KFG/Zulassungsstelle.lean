import AustrianLawLean.AVG.Fristen

/-!
# Zulassungsbehörde, dauernder Standort und Zulassungsstellen der Versicherer (§§ 40, 40a, 40b KFG)

Fassung: RIS, geltende Fassung am 6. Dezember 2026. KFG 1967 § 40 (`NOR40279586`, ab 30. Juli 2026),
§ 40a (`NOR40277022`), § 40b (`NOR40277023`). Die Abfrage mit Datum 1. Juli 2027 liefert dieselben
Dokumentnummern.

Die Änderung von § 40 Abs 1 und 4 durch BGBl. I Nr. 79/2026 (§ 135 Abs 51 Z 1,
`NOR40279606`) betrifft nach dem Vergleich mit der Fassung vom 1. März 2026 (`NOR40251936`) nur die
Bezeichnung von Dienststellen und ändert die Zuständigkeitsregeln dieses Moduls nicht.

Zitate:
* **§ 40 Abs 1 Satz 1 und 2 KFG:** „Über einen Antrag auf Zulassung eines Kraftfahrzeuges oder
  Anhängers zum Verkehr hat, abgesehen von den im Abs. 2 bis 5 angeführten Fällen, die Behörde zu
  entscheiden, in deren örtlichem Wirkungsbereich das Fahrzeug seinen dauernden Standort hat. Als
  dauernder Standort eines Fahrzeuges gilt der Hauptwohnsitz des Antragstellers, bei Fahrzeugen von
  Unternehmungen der Ort, von dem aus der Antragsteller über das Fahrzeug hauptsächlich verfügt und
  bei Fahrzeugen von Einzelunternehmern je nach Beantragung entweder der Hauptwohnsitz oder der Sitz
  des Unternehmens;“
* **§ 40 Abs 1 lit d KFG:** „d) im Falle einer Miete des Fahrzeuges aus einem anderen EU-Mitgliedstaat
  der Hauptwohnsitz des Mieters als dauernder Standort des Fahrzeuges.“
* **§ 40a Abs 3 Satz 1 KFG:** „Als Zulassungsstelle kommt nur eine Einrichtung von in Österreich zum
  Betrieb der Kraftfahrzeug-Haftpflichtversicherung berechtigten Versicherern, die hierzu durch
  Bescheid des Landeshauptmannes ermächtigt worden sind, in Betracht, die im Sprengel oder am Sitz der
  Behörde einen Standort aufweist.“
* **§ 40a Abs 4 Satz 1 und letzter Satz KFG:** „Auf Antrag hat der Landeshauptmann in Österreich zum
  Betrieb der Kraftfahrzeug-Haftpflichtversicherung berechtigte Versicherer mit Bescheid zu
  ermächtigen, Zulassungsstellen einzurichten, wenn 1. auf Grund der namhaft zu machenden
  verantwortlichen natürlichen Person zu erwarten ist, daß diese die für die Ausübung der Berechtigung
  erforderliche Zuverlässigkeit besitzen, und 2. die durch Verordnung des Bundesministers für
  Innovation, Mobilität und Infrastruktur und des Landeshauptmannes festgelegten besonderen
  Voraussetzungen erfüllt werden.“ und „Für die Ermächtigung ist eine Bundes-Verwaltungsabgabe in der
  Höhe von 726 Euro zu entrichten.“
* **§ 40a Abs 5 Z 1 KFG:** „Mit der Ermächtigung werden folgende Aufgaben übertragen: 1. die Zulassung
  (§ 37) und damit verbunden die Zuweisung von Kennzeichen, ausgenommen die im § 48 Abs. 1 Z 1 bis 3
  und § 54 Abs. 3 und Abs. 3a lit. a und b angeführten Fahrzeuge (Sachbereichskennzeichen),“.
* **§ 40b Abs 1 Satz 1 und 2 KFG:** „Nach der Einrichtung von Zulassungsstellen dürfen Anträge gemäß
  § 40a Abs. 5 nur bei den zuständigen Zulassungsstellen eingebracht werden. Im Rahmen der
  übertragenen Aufgaben (§ 40a Abs. 5) treten die Zulassungsstellen an die Stelle der Behörde und
  haben die ihnen übertragenen Aufgaben wahrzunehmen, wobei die Bestimmungen des IV. Abschnittes
  anzuwenden sind.“
* **§ 40b Abs 2 KFG:** „Auf Antrag sind die Zulassung sowie die anderen übertragenen Aufgaben
  unverzüglich, längstens jedoch innerhalb einer Woche ab dessen Einlangen vorzunehmen. Mit Ausfolgung
  des Zulassungsscheines und der Kennzeichentafeln gelten die Fahrzeuge als zugelassen. Bei
  Zuwiderhandlung kann die Behörde angerufen werden.“
* **§ 40b Abs 3 KFG:** „Wenn dem Antrag nicht vollinhaltlich stattgegeben werden kann, hat sich die
  Zulassungsstelle jeder weiteren Tätigkeit zu enthalten und den Antrag samt Beilagen mit
  ausreichender Begründung unverzüglich der Behörde vorzulegen.“
* **§ 40b Abs 4 KFG:** „Wird die Behörde in den Fällen des Abs. 2 oder Abs. 3 befaßt, so hat die
  Behörde den Antrag zu prüfen. Ergibt die Prüfung, daß dem Antrag stattzugeben ist, so hat die
  Behörde festzustellen, daß die Zulassungsstelle zuständig ist. Ergibt die Prüfung, daß dem Antrag
  nicht stattgegeben werden kann, so hat die Behörde über den Antrag abzusprechen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "KFG 1967 §40b" --gericht Vwgh --text` (3 Treffer, alle gelesen),
`"KFG 1967 §40a"` (12 Treffer, die zehn neuesten gelesen) und `"KFG 1967 §40"` (43 Treffer, nicht
gelesen, soweit sie nicht Standort oder Tatort betreffen). Wortlaut:
* VwGH 2006/02/0227 (25. Mai 2007, `ECLI:AT:VWGH:2007:2006020227.X01`): Nach § 40b Abs 1 zweiter Satz trete die Zulassungsstelle „an die Stelle der Behörde“, »dh, sie ist insoweit als ‚beliehener
  Unternehmer‘ anzusehen«. Das bestätigt den Wortlaut; die Folge, dass der Vorwurf einer Unterlassung
  der Anzeige nach § 42 Abs 1 gegenüber der „Behörde“ auch bei einer Zulassungsstelle nicht
  rechtswidrig ist, wird nicht modelliert.
* VwGH Ro 2015/04/0023 (8. August 2018, `ECLI:AT:VWGH:2018:RO2015040023.J03`): »In § 40a Abs. 5 KFG.
  1967 findet sich zwar die mit der Zulassung von Kraftfahrzeugen verbundene Zuweisung von Kennzeichen
  (Z 1) sowie die Ausgabe von Kennzeichentafeln (Z 19 und 20). Die Beschaffung der Kennzeichentafeln
  wird in dieser taxativen Auflistung der übertragenen Aufgaben hingegen nicht genannt.«
* Zu Dauer, Mietfahrzeug und Standort bei der Miete aus einem anderen Mitgliedstaat steht in den
  gelesenen Rechtssätzen nichts; eine Entscheidung zu § 40 Abs 1 lit d wurde nicht gefunden.

## Befunde

* **Standort bei der Miete aus einem anderen EU-Staat (`miete_eu_standort`):** Wird das Fahrzeug aus
  einem anderen Mitgliedstaat gemietet, ist der Hauptwohnsitz des Mieters der dauernde Standort, was
  immer sonst gilt; sonst entscheidet der Antragsteller (Hauptwohnsitz, Ort der hauptsächlichen
  Verfügung, bei Einzelunternehmern deren Wahl).
* **Zugelassen mit Schein und Tafeln (`zugelassen_erst_mit_beidem`):** Das Fahrzeug gilt erst mit
  Ausfolgung des Zulassungsscheines und der Kennzeichentafeln als zugelassen, nämlich ab dem späteren
  der beiden Tage.
* **Eine Woche (`frist_beispiele`, `behoerde_anrufbar_beispiele`):** Die Zulassungsstelle hat längstens
  binnen einer Woche ab Einlangen zu handeln. Wird nichts ausgefolgt, kann die Behörde erst nach dem
  Fristende angerufen werden (Einlangen am 1. Dezember 2026: Fristende 8. Dezember).
* **Nur ganz erledigte Anträge bleiben bei der Zulassungsstelle (`vorlage_beispiele`):** Ein Antrag, dem
  nicht vollinhaltlich stattgegeben werden kann, geht an die Behörde; die Behörde stellt entweder die
  Zuständigkeit der Zulassungsstelle fest oder spricht ab.
* **Ermächtigung (`ermaechtigung_beispiele`):** Der Landeshauptmann hat bei Zuverlässigkeit und
  erfüllten Voraussetzungen zu ermächtigen (kein Ermessen); die Verwaltungsabgabe beträgt 726 Euro.

**Annahmen:** (1) Die Woche zählt das Modell als sieben Tage ab dem Tag des Einlangens (Anwendung der
Fristenregel nach § 32 Abs 2 AVG; eine Entscheidung dazu wurde nicht gefunden). (2) Ob ein Antrag
„vollinhaltlich“ stattzugeben ist, ist ein Parameter, ebenso, ob „unverzüglich“ erfüllt ist.
(3) Die Verordnungen nach § 40a Abs 2 und 4 (Anforderungen, Öffnungszeiten) sind nicht gelesen.

## Nicht modelliert

* Die Sonderzuständigkeiten (Abs 1 lit a bis c: Wien, Tulln, Landeshauptstadt; Abs 2: vorübergehende
  Zulassung; Abs 3 und 4: eingeschränkte Zulassung durch den Landeshauptmann; Abs 5 und 5a:
  Heeresfahrzeuge und Bundespolizei), Abfragen im Zentralen Melderegister und Unternehmensregister
  (Abs 2a, 2b), die Verständigung der Interessenvertretung (Abs 6), Aufgabenliste des § 40a Abs 5 außer
  Z 1, Widerruf der Ermächtigung (§ 40a Abs 7), Datenübermittlung und Geheimhaltung (§ 40b Abs 6).
* Der Kostenersatz (§ 40b Abs 7, siehe `KFG/Zulassungskosten`).
* Die Kennzeichentafeln und Wunschkennzeichen selbst (siehe `KFG/Kennzeichen`), die Voraussetzungen der
  Zulassung (siehe `KFG/Zulassung`).

* @nicht-modelliert 10011384/p40/abs1/lita: Fahrzeuge der obersten Organe des Bundes: Wien.
* @nicht-modelliert 10011384/p40/abs1/litb: Fahrzeuge des Landes Niederösterreich: Tulln.
* @nicht-modelliert 10011384/p40/abs1/litc: Fahrzeuge der Landesregierungen: Landeshauptstadt.
* @nicht-modelliert 10011384/p40/abs2: Vorübergehende Zulassung: Behörde am Aufenthalt.
* @nicht-modelliert 10011384/p40/abs2a: Abfrage im Melderegister.
* @nicht-modelliert 10011384/p40/abs2b: Abgleich mit dem Unternehmensregister.
* @nicht-modelliert 10011384/p40/abs3: Eingeschränkte Zulassung durch den Landeshauptmann.
* @nicht-modelliert 10011384/p40/abs4: Eingeschränkte Zulassung in mehreren Ländern, Verlässlichkeit.
* @nicht-modelliert 10011384/p40/abs5: Heeresfahrzeuge.
* @nicht-modelliert 10011384/p40/abs5a: Fahrzeuge der Bundespolizei.
* @nicht-modelliert 10011384/p40/abs6: Verständigung der Interessenvertretung, Ort der Nachweise.
* @nicht-modelliert 10011384/p40b/abs1/satz1: Anträge nur bei der zuständigen Zulassungsstelle.
* @nicht-modelliert 10011384/p40b/abs1/satz2: Die Zulassungsstelle tritt an die Stelle der Behörde.
* @nicht-modelliert 10011384/p40b/abs1/satz3: Rest dieses Satzes.
* @nicht-modelliert 10011384/p40b/abs4/satz1: Prüfung durch die Behörde.
* @nicht-modelliert 10011384/p40b/abs5: Bestellung der Tafeln und Plaketten.
* @nicht-modelliert 10011384/p40b/abs6: Pflichten der Zulassungsstelle.
* @nicht-modelliert 10011384/p40b/abs8: Anpassung an den Verbraucherpreisindex. Gerechnet sind die kundgemachten Beträge.
* @nicht-modelliert 10011384/p40b/abs9: Schreiben bei Rückrufen.
* @nicht-modelliert 10011384/p40b/abs10/satz1: Auskünfte für die Statistik.
* @nicht-modelliert 10011384/p40a/abs1: Verordnung des Landeshauptmanns über die Behörden mit Zulassungsstellen.
* @nicht-modelliert 10011384/p40a/abs2: Verordnung über Leistung, Räume, Personal und Daten der Zulassungsstellen.
* @nicht-modelliert 10011384/p40a/abs3: Zulassungsstelle nur bei einem ermächtigten Versicherer im Sprengel.
* @nicht-modelliert 10011384/p40a/abs4/s1/satz1: Wechsel der verantwortlichen Person.
* @nicht-modelliert 10011384/p40a/abs4/s1/satz2: Bedingungen der Ermächtigung.
* @nicht-modelliert 10011384/p40a/abs4/s1/satz3: Beginn der Tätigkeit.
* @nicht-modelliert 10011384/p40a/abs5/satz1: Einleitung der Liste der Aufgaben.
* @nicht-modelliert 10011384/p40a/abs5/z2: weitere übertragene Aufgabe.
* @nicht-modelliert 10011384/p40a/abs5/z3: weitere übertragene Aufgabe.
* @nicht-modelliert 10011384/p40a/abs5/z4: weitere übertragene Aufgabe.
* @nicht-modelliert 10011384/p40a/abs5/z5: weitere übertragene Aufgabe.
* @nicht-modelliert 10011384/p40a/abs5/z6: weitere übertragene Aufgabe.
* @nicht-modelliert 10011384/p40a/abs5/z7: weitere übertragene Aufgabe.
* @nicht-modelliert 10011384/p40a/abs5/z8: weitere übertragene Aufgabe.
* @nicht-modelliert 10011384/p40a/abs5/z9: weitere übertragene Aufgabe.
* @nicht-modelliert 10011384/p40a/abs5/z10: weitere übertragene Aufgabe.
* @nicht-modelliert 10011384/p40a/abs5/z11: weitere übertragene Aufgabe.
* @nicht-modelliert 10011384/p40a/abs5/z12: weitere übertragene Aufgabe.
* @nicht-modelliert 10011384/p40a/abs5/z13: weitere übertragene Aufgabe.
* @nicht-modelliert 10011384/p40a/abs5/z14: weitere übertragene Aufgabe.
* @nicht-modelliert 10011384/p40a/abs5/z15: weitere übertragene Aufgabe.
* @nicht-modelliert 10011384/p40a/abs5/z16: weitere übertragene Aufgabe.
* @nicht-modelliert 10011384/p40a/abs5/z17: weitere übertragene Aufgabe.
* @nicht-modelliert 10011384/p40a/abs5/z18: weitere übertragene Aufgabe.
* @nicht-modelliert 10011384/p40a/abs5/z19: weitere übertragene Aufgabe.
* @nicht-modelliert 10011384/p40a/abs5/z20: weitere übertragene Aufgabe.
* @nicht-modelliert 10011384/p40a/abs5/z21: weitere übertragene Aufgabe.
* @nicht-modelliert 10011384/p40a/abs5/z22: weitere übertragene Aufgabe.
* @nicht-modelliert 10011384/p40a/abs5/z23: weitere übertragene Aufgabe.
* @nicht-modelliert 10011384/p40a/abs5/z24: weitere übertragene Aufgabe.
* @nicht-modelliert 10011384/p40a/abs5/z25: weitere übertragene Aufgabe.
* @nicht-modelliert 10011384/p40a/abs5/z26: weitere übertragene Aufgabe.
* @nicht-modelliert 10011384/p40a/abs6: Aufsicht der Behörde.
* @nicht-modelliert 10011384/p40a/abs6a: Folgen mangelhafter Arbeit.
* @nicht-modelliert 10011384/p40a/abs7: Widerruf der Ermächtigung.
* @nicht-modelliert 10011384/p40a/abs8: Zurücklegung und Verlegung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 40, 40a, 40b KFG, VwGH 2005/06/0387 | `miete_eu_standort`, `zugelassen_erst_mit_beidem`, `ermaechtigung_braucht_beides`

namespace AustrianLawLean.KFG.Zulassungsstelle

open AustrianLawLean.AVG.Fristen

/-! ## Dauernder Standort (§ 40 Abs 1) -/

/-- Wer den Antrag stellt. -/
inductive Antragsteller where
  /-- Natürliche Person (Hauptwohnsitz). -/
  | privatperson
  /-- Unternehmung. -/
  | unternehmung
  /-- Einzelunternehmer, der den Hauptwohnsitz wählt. -/
  | einzelunternehmerWohnsitz
  /-- Einzelunternehmer, der den Sitz des Unternehmens wählt. -/
  | einzelunternehmerSitz
  deriving DecidableEq, Repr

/-- Was als dauernder Standort gilt. -/
inductive Standort where
  /-- Hauptwohnsitz des Antragstellers. -/
  | hauptwohnsitzAntragsteller
  /-- Ort, von dem aus der Antragsteller hauptsächlich über das Fahrzeug verfügt. -/
  | ortDerVerfuegung
  /-- Sitz des Unternehmens. -/
  | sitzUnternehmen
  /-- Hauptwohnsitz des Mieters (Miete aus einem anderen EU-Mitgliedstaat). -/
  | hauptwohnsitzMieter
  deriving DecidableEq, Repr

/-- § 40 Abs 1 Satz 2 und lit d KFG: Dauernder Standort. Bei der Miete aus einem anderen EU-Mitgliedstaat
    der Hauptwohnsitz des Mieters, sonst nach dem Antragsteller.
    * @key 10011384/p40/abs1/satz1
    * @key 10011384/p40/abs1/satz2
    * @key 10011384/p40/abs1/litd -/
def dauernderStandort (a : Antragsteller) (mieteAusAnderemEuStaat : Bool) : Standort :=
  if mieteAusAnderemEuStaat then .hauptwohnsitzMieter
  else match a with
    | .privatperson => .hauptwohnsitzAntragsteller
    | .unternehmung => .ortDerVerfuegung
    | .einzelunternehmerWohnsitz => .hauptwohnsitzAntragsteller
    | .einzelunternehmerSitz => .sitzUnternehmen

/-- Befund: Bei der Miete aus einem anderen EU-Staat ist der Standort immer der Hauptwohnsitz des Mieters;
    sonst gelten alle drei Regeln des Satzes 2. -/
theorem miete_eu_standort (a : Antragsteller) :
    dauernderStandort a true = .hauptwohnsitzMieter ∧
    dauernderStandort .privatperson false = .hauptwohnsitzAntragsteller ∧
    dauernderStandort .unternehmung false = .ortDerVerfuegung ∧
    dauernderStandort .einzelunternehmerWohnsitz false = .hauptwohnsitzAntragsteller ∧
    dauernderStandort .einzelunternehmerSitz false = .sitzUnternehmen := by
  refine ⟨?_, rfl, rfl, rfl, rfl⟩
  simp [dauernderStandort]

/-! ## Das Verfahren bei der Zulassungsstelle (§ 40b) -/

/-- § 40b Abs 2 KFG: Letzter Tag, an dem die Zulassungsstelle längstens zu handeln hat: eine Woche ab
    Einlangen des Antrags (sieben Tage).
    * @key 10011384/p40b/abs2/satz1 -/
def fristEnde (eingelangt : Datum) : Tag := eingelangt.toTag + 7

/-- § 40b Abs 2 Satz 2 KFG: Das Fahrzeug gilt ab dem Tag als zugelassen, an dem Zulassungsschein und
    Kennzeichentafeln ausgefolgt sind, also ab dem späteren der beiden Tage. `none`: noch nicht
    zugelassen.
    * @key 10011384/p40b/abs2/satz2 -/
def zugelassenAb (scheinAusgefolgt tafelnAusgefolgt : Option Tag) : Option Tag :=
  match scheinAusgefolgt, tafelnAusgefolgt with
  | some s, some t => some (max s t)
  | _, _ => none

/-- Befund: Zugelassen ist das Fahrzeug nie vor dem Schein und nie vor den Tafeln; fehlt einer der beiden,
    ist es nicht zugelassen. -/
theorem zugelassen_erst_mit_beidem (s t : Tag) :
    zugelassenAb (some s) (some t) = some (max s t) ∧ s ≤ max s t ∧ t ≤ max s t ∧
    zugelassenAb none (some t) = none ∧ zugelassenAb (some s) none = none := by
  exact ⟨rfl, Nat.le_max_left s t, Nat.le_max_right s t, rfl, rfl⟩

/-- § 40b Abs 2 Satz 3 KFG: Kann die Behörde angerufen werden, weil nichts erledigt ist? Erst nach dem
    Ende der Wochenfrist (`ausgefolgt`: Schein und Tafeln sind noch nicht beide ausgefolgt).
    * @key 10011384/p40b/abs2/satz3 -/
def behoerdeAnrufbar (eingelangt : Datum) (heute : Tag) (nochNichtAusgefolgt : Bool) : Bool :=
  nochNichtAusgefolgt && decide (fristEnde eingelangt < heute)

/-- Beispiele: Eingelangt am 1. Dezember 2026: Fristende am 8. Dezember; die Behörde ist ab 9. Dezember
    anrufbar, nicht am 8. und nicht, wenn alles ausgefolgt wurde. -/
theorem frist_beispiele :
    fristEnde ⟨2026, 12, 1⟩ = tagNr 2026 12 8 ∧
    behoerdeAnrufbar ⟨2026, 12, 1⟩ (tagNr 2026 12 9) true = true := by
  decide

/-- Beispiele: alle Ausgänge von `behoerdeAnrufbar`. -/
theorem behoerde_anrufbar_beispiele :
    behoerdeAnrufbar ⟨2026, 12, 1⟩ (tagNr 2026 12 8) true = false ∧
    behoerdeAnrufbar ⟨2026, 12, 1⟩ (tagNr 2026 12 9) false = false := by
  decide

/-- Was die Zulassungsstelle mit dem Antrag tut. -/
inductive Handlung where
  /-- Sie nimmt die Zulassung und die übertragenen Aufgaben vor (Abs 2). -/
  | erledigt
  /-- Sie enthält sich jeder weiteren Tätigkeit und legt dem Antrag samt Beilagen der Behörde vor
      (Abs 3). -/
  | vorlageAnBehoerde
  deriving DecidableEq, Repr

/-- § 40b Abs 2 und 3 KFG: Die Zulassungsstelle erledigt nur, was sie vollinhaltlich stattgeben kann; sonst
    legt sie vor.
    * @key 10011384/p40b/abs3 -/
def zulassungsstelleHandelt (vollinhaltlichStattzugeben : Bool) : Handlung :=
  if vollinhaltlichStattzugeben then .erledigt else .vorlageAnBehoerde

/-- Was die befasste Behörde tut (Abs 4). -/
inductive BehoerdeTut where
  /-- Sie stellt fest, dass die Zulassungsstelle zuständig ist (der Antrag war stattzugeben). -/
  | stelltZustaendigkeitFest
  /-- Sie spricht über den Antrag ab (er konnte nicht stattgegeben werden). -/
  | sprichtAb
  deriving DecidableEq, Repr

/-- § 40b Abs 4 KFG: Die Behörde prüft den Antrag.
    * @key 10011384/p40b/abs4/satz2
    * @key 10011384/p40b/abs4/satz3 -/
def behoerdePrueft (stattzugeben : Bool) : BehoerdeTut :=
  if stattzugeben then .stelltZustaendigkeitFest else .sprichtAb

/-- Beispiele: Alle Ausgänge beider Funktionen. -/
theorem vorlage_beispiele :
    zulassungsstelleHandelt true = .erledigt ∧ zulassungsstelleHandelt false = .vorlageAnBehoerde ∧
    behoerdePrueft true = .stelltZustaendigkeitFest ∧ behoerdePrueft false = .sprichtAb := by
  decide

/-! ## Ermächtigung der Versicherer (§ 40a Abs 4) -/

/-- § 40a Abs 4 KFG: Muss der Landeshauptmann den Versicherer ermächtigen? Ja, wenn die verantwortliche
    Person zuverlässig ist und die Voraussetzungen der Verordnung erfüllt sind (Z 1 und 2). Der Wortlaut
    sagt „hat zu ermächtigen“, es gibt also kein Ermessen; ob die Voraussetzungen erfüllt sind, ist
    ein Parameter.
    * @key 10011384/p40a/abs4/satz1
    * @key 10011384/p40a/abs4/z1
    * @key 10011384/p40a/abs4/z2 -/
def ermaechtigungGeboten (zuverlaessig voraussetzungenErfuellt : Bool) : Bool :=
  zuverlaessig && voraussetzungenErfuellt

/-- § 40a Abs 4 letzter Satz KFG: Bundes-Verwaltungsabgabe für die Ermächtigung in Cent (726 Euro).
    * @key 10011384/p40a/abs4/s1/satz4 -/
def verwaltungsabgabeCent : Nat := 72600

/-- § 40a Abs 5 Z 1 KFG: Überträgt die Ermächtigung die Zuweisung des Kennzeichens für dieses Fahrzeug?
    Nicht für Sachbereichskennzeichen (die Fahrzeuge des § 48 Abs 1 Z 1 bis 3 und § 54 Abs 3 und 3a).
    * @key 10011384/p40a/abs5/z1 -/
def kennzeichenzuweisungUebertragen (sachbereichskennzeichen : Bool) : Bool := !sachbereichskennzeichen

/-- Beispiele: alle Ausgänge. -/
theorem ermaechtigung_beispiele :
    ermaechtigungGeboten true true = true ∧ ermaechtigungGeboten true false = false ∧
    ermaechtigungGeboten false true = false ∧ verwaltungsabgabeCent = 72600 ∧
    kennzeichenzuweisungUebertragen false = true ∧ kennzeichenzuweisungUebertragen true = false := by
  decide

/-- Befund: Ohne Zuverlässigkeit oder ohne die besonderen Voraussetzungen ist die Ermächtigung nie
    geboten. -/
theorem ermaechtigung_braucht_beides (z v : Bool) (h : ermaechtigungGeboten z v = true) :
    z = true ∧ v = true := by
  simpa [ermaechtigungGeboten] using h

end AustrianLawLean.KFG.Zulassungsstelle

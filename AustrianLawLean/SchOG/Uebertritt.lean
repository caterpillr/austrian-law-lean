import AustrianLawLean.SchOG.Zugang
import AustrianLawLean.Grundlagen.Wertung

/-!
# Übertritt in die AHS und in die berufsbildende mittlere Schule: Aufnahmsprüfung je Fach (§ 40 Abs 2, 3, § 55 Abs 1a SchOG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026 (CC BY 4.0). Schulorganisationsgesetz (SchOG, Gesetzesnummer
10009265): § 40 (`NOR40247631`; ab 1. September 2027 `NOR40275493`, Abs 2 und 3 unverändert, siehe `SchOG.Fassung2027`), § 55
(`NOR40212173`), § 58 (`NOR12126518`, nur Abs 3a, siehe Annahme 3a).

Zitate:
* **§ 40 Abs 2 SchOG:** „Eine Schülerin oder ein Schüler der Mittelschule, die oder der 1. die 1. Klasse erfolgreich
  abgeschlossen hat und in den Pflichtgegenständen Deutsch, Mathematik und Lebende Fremdsprache nicht schlechter als
  mit „Gut“ beurteilt wird oder 2. die 2. oder 3. Klasse erfolgreich abgeschlossen hat und in allen
  leistungsdifferenzierten Pflichtgegenständen gemäß dem höheren Leistungsniveau oder gemäß dem niedrigeren
  Leistungsniveau nicht schlechter als mit „Gut“ beurteilt wird, ist berechtigt, zu Beginn des folgenden Schuljahres
  in die nächsthöhere Klasse einer allgemeinbildenden höheren Schule überzutreten. Aus jenen Pflichtgegenständen, in
  denen die Voraussetzungen nicht erfüllt werden, ist eine Aufnahmsprüfung abzulegen.“
* **§ 40 Abs 3 SchOG:** „Eine Schülerin oder ein Schüler, die oder der 1. die 4. Klasse der Mittelschule erfolgreich
  abgeschlossen hat und in allen leistungsdifferenzierten Pflichtgegenständen gemäß dem höheren Leistungsniveau oder
  gemäß dem niedrigeren Leistungsniveau nicht schlechter als mit „Gut“ beurteilt wird oder 2. die Polytechnische
  Schule auf der 9. Schulstufe erfolgreich abgeschlossen hat und in allen leistungsdifferenzierten Pflichtgegenständen
  gemäß dem höheren Leistungsniveau oder gemäß dem niedrigeren Leistungsniveau nicht schlechter als mit „Gut“ und in
  den übrigen Pflichtgegenständen nicht schlechter als mit „Befriedigend“ beurteilt wird, ist berechtigt, in die 5.
  Klasse einer allgemeinbildenden höheren Schule überzutreten. Aufnahmsbewerberinnen und Aufnahmsbewerber, die diese
  Voraussetzungen nicht erfüllen, haben aus jenen Pflichtgegenständen, in denen die Voraussetzungen nicht erfüllt
  werden, eine Aufnahmsprüfung abzulegen. Eine Aufnahmsprüfung ist jedenfalls in der Fremdsprache abzulegen, die die
  Schülerin oder der Schüler bisher nicht besucht hat, wenn diese in der angestrebten Klasse der allgemeinbildenden
  höheren Schule weiterführend unterrichtet wird.“
* **§ 55 Abs 1a SchOG:** „Zusätzlich zum erfolgreichen Abschluss der 8. Schulstufe setzt die Aufnahme in eine
  mindestens dreijährige berufsbildende mittlere Schule von Schülerinnen und Schülern der Mittelschule eine
  Beurteilung gemäß dem Leistungsniveau „Standard AHS“ oder eine Beurteilung gemäß dem Leistungsniveau „Standard“
  nicht schlechter als mit „Befriedigend“ voraus. Aufnahmsbewerberinnen und Aufnahmsbewerber der Mittelschule haben
  aus jenen leistungsdifferenzierten Pflichtgegenständen, in denen die vorstehenden Voraussetzungen nicht erfüllt
  werden, eine Aufnahmsprüfung abzulegen. Ebenso haben Aufnahmsbewerberinnen und Aufnahmsbewerber der 8. Stufe der
  Volksschule eine Aufnahmsprüfung abzulegen. Eine Aufnahmsprüfung entfällt nach erfolgreichem Abschluss der 1. Klasse
  einer berufsbildenden mittleren Schule oder der Polytechnischen Schule auf der 9. Schulstufe.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 9. 12. 2026: VwGH und VfGH zu `SchOG §40 Abs2`, `SchOG §40 Abs3` und `SchOG §55` (jeweils null Treffer);
die beiden VwGH-Rechtssätze zu § 40 Abs 1 (2011/10/0173) stehen bei `SchOG.Zugang`. Zu Abs 2, 3 und § 55 Abs 1a ist keine
Rechtsprechung gefunden worden.

Materialien (keine Rechtsprechung): ErläutRV 373 BlgNR XXVI. GP (BGBl. I Nr. 101/2018), Zu Z 31 und Zu Z 34, siehe Annahme 1.

## Befunde

* **Je Fach, nicht pauschal (`pruefung_nur_in_defizitfaechern`):** Wer in nur einem leistungsdifferenzierten Fach „Gut“
  verfehlt, legt nur dort die Aufnahmsprüfung ab; die übrigen Fächer bleiben unberührt. Die Berechtigung zum Übertritt
  gibt es genau dann, wenn kein Fach mit Defizit und kein offenes Fach übrig bleibt (`berechtigt_gdw_kein_defizit`).
* **„Standard AHS“ mit „Befriedigend“ oder „Genügend“ ist offen (`standardAHS_grenzen`, Issue #189):** Jedes Fach hat jetzt sein Leistungsniveau (`Fach.niveau`). Ob in § 40 Abs 2 Z 2 und Abs 3 beim
  höheren Niveau („Standard AHS“) jede positive Note genügt (so die veröffentlichte Praxis des Ministeriums) oder auch dort „Gut“ verlangt ist (so Wortlaut und Materialien nach der Lesart des Modells bis 10. 12. 2026),
  ist eine Wertung des Aufrufers (`standardAHSGenuegtJedePositive`, Voreinstellung `offen`). Bei `offen` und einem Fach „Standard AHS“ mit „Befriedigend“ oder „Genügend“ lautet der Ausgang `Folge.offen`, nicht still
  `aufnahmsprueung`. **Verhaltensänderung gegenüber dem Stand vom 10. 12. 2026:** nur dieser Fall (vorher `aufnahmsprueung`, jetzt `offen`; bei `ja` `berechtigt`, bei `nein` wie vorher). Fächer im Niveau „Standard“,
  Fächer mit „Gut“ oder besser und „Nicht genügend“ ändern sich nie (`wertung_aendert_nur_standardAHS`).
* **Aus der Polytechnischen Schule ist es strenger als aus der Mittelschule (`poly_strenger_als_mittelschule`):** Wer aus der
  Polytechnischen Schule ohne Prüfung übertreten darf, dürfte es mit denselben Noten auch aus der 4. Klasse der Mittelschule,
  denn für die übrigen Pflichtgegenstände verlangt das Gesetz dort zusätzlich mindestens „Befriedigend“.
* **Noch nicht besuchte Fremdsprache zählt immer (`nicht_besuchte_fremdsprache`):** Das Fach, das die Schülerin bisher nicht
  besucht hat und das in der AHS weiterführend unterrichtet wird, ist auch bei lauter „Sehr gut“ prüfungspflichtig.
* **Berufsbildende mittlere Schule:** Mit „Standard AHS“ ist jede Note genug, mit „Standard“ erst „Befriedigend“ oder
  besser (`bms_niveau_grenze`); aus der 8. Stufe der Volksschule gibt es immer eine Aufnahmsprüfung, nach der 1. Klasse einer
  BMS oder der Polytechnischen Schule nie (`bms_herkunft`).

**Annahmen:** (1) *Leistungsniveau (Issue #189):* Der Wortlaut der Abs 2 Z 2 und 3 setzt „nicht schlechter als mit „Gut““ „gemäß dem höheren Leistungsniveau oder gemäß dem niedrigeren Leistungsniveau“. Das Modell nimmt
das Niveau je Fach in die Eingabe (`Fach.niveau`; `standardAHS` heißt in Abs 2 und 3 das „höhere“, `standard` das „niedrigere“ Leistungsniveau; in der 1. Klasse, Abs 2 Z 1, gibt es kein Niveau, `none`). Für „Standard“ und für
Noten bis „Gut“ ist alles eindeutig. **Wertung:** Ob beim höheren Niveau „Standard AHS“ auch „Befriedigend“ oder „Genügend“ genügt, entscheidet das Modell nicht (`standardAHSGenuegtJedePositive`, Voreinstellung `offen`, Ausgang
`Folge.offen`); „Nicht genügend“ genügt in keiner Lesart (der Wortlaut verlangt zugleich den erfolgreichen Abschluss, die Praxis einen positiven). *Nein* ist die Lesart des Wortlauts und der Materialien (ErläutRV 373 BlgNR XXVI. GP, Zu Z 31 (§ 40 Abs. 2 und 3), Seite 4:
„… in allen leistungsdifferenzierten Pflichtgegenständen gemäß dem Leistungsniveau „Standard AHS“ oder gemäß dem Leistungsniveau „Standard“ nicht schlechter als mit „Gut“ beurteilt wurden“ (Abs 2) und „… gemäß dem höheren Leistungsniveau oder gemäß dem niedrigeren Leistungsniveau nicht schlechter als mit „Gut“ beurteilt wurden“ (Abs 3));
sie war bis 10. 12. 2026 die einzige Annahme des Modells. *Ja* ist die Lesart der veröffentlichten Verwaltungspraxis (Informationsblatt des Bildungsministeriums „AHS/ORG Aufnahmsprüfung, Oktober 2023“, siehe Annahme 1a). Anders als in § 55 Abs 1a, wo „Standard AHS“
jede Note genügt (`bms_niveau_grenze`), nennt § 40 die Schwelle „Gut“ im selben Prädikat für beide Niveaus. Materialien binden Gerichte nicht und das Informationsblatt ist kein bindendes Recht; eine Entscheidung von VwGH oder VfGH zu § 40 Abs 2 oder 3 gibt es nicht (null Treffer).
*§ 68 SchOG* (berufsbildende höhere Schule) kommt im Modell nicht vor (Suche in `AustrianLawLean/` ohne Treffer); eine Abstimmung der Lesart gibt es dort daher nicht.

(1a) *Genügt beim höheren Leistungsniveau „Standard AHS“ jede positive Note oder auch dort nur „Gut“? (§ 40 Abs 2 Z 2 und Abs 3 SchOG, Issue #189)*

**Wortlaut:** § 40 Abs 3 Z 1 (`NOR40247631`): „… in allen leistungsdifferenzierten Pflichtgegenständen gemäß dem höheren Leistungsniveau oder gemäß dem niedrigeren Leistungsniveau nicht schlechter als mit „Gut“ beurteilt wird“; § 40 Abs 2 Z 2 ebenso. Es steht **ein** Prädikat („beurteilt wird“) mit zwei Niveau-Angaben davor; „nicht schlechter als mit „Gut““ bezieht sich grammatisch auf beide, zwingend ist das nicht. Zum Vergleich § 55 Abs 1a (`NOR40212173`): „eine Beurteilung gemäß dem Leistungsniveau „Standard AHS“ oder eine Beurteilung gemäß dem Leistungsniveau „Standard“ nicht schlechter als mit „Befriedigend““: dort bindet die Schwelle nur das zweite Glied.

**Materialien:** ErläutRV 373 BlgNR XXVI. GP, Zu Z 31: Die Erläuterungen geben § 40 Abs 2 und 3 mit der Schwelle „Gut“ für beide Niveaus wieder (Zitate in Annahme 1); sie sind selbst mehrdeutig. Für § 55 Abs 1a formulieren sie mit abgesetztem ersten Glied („gemäß dem Leistungsniveau „Standard AHS“ beurteilt wurden oder gemäß dem Leistungsniveau „Standard“ eine Beurteilung nicht schlechter als „Befriedigend“ aufweisen“; aus dem Prüfbericht vom 11. 12. 2026 übernommen, im Review vom 11. 12. 2026 gegen die Erläuterungen (PDF) gelesen).

**Verwaltungspraxis (kein bindendes Recht):** Informationsblatt des Bildungsministeriums „AHS/ORG Aufnahmsprüfung, Oktober 2023“ (`https://rundschreiben.bmbwf.gv.at/download/informationsblatt_ahs_bdw.pdf`, am 11. 12. 2026 gelesen; als gesetzliche Grundlage nennt es „§ 40 Abs. 3 Schulorganisationsgesetz“, die Übersicht betrifft Deutsch, Mathematik und Erste Lebende Fremdsprache): Mittelschule, „Standard AHS“: Aufnahmsprüfung „nein“; „Standard (D,E,M) „Sehr gut“ oder „Gut““: „nein“; „Standard (D,E,M) schlechter als „Gut““: „ja“. Polytechnische Schule: „Höheres Leistungsniveau (D,E,M) und in den übrigen Pflichtgegenständen nicht schlechter als „Befriedigend““: „nein“; „Niedriges Leistungsniveau (D,E,M) nicht schlechter als „Gut“ und in den übrigen Pflichtgegenständen nicht schlechter als „Befriedigend““: „nein“. Das Blatt nennt beim Niveau „Standard AHS“ keine Notenschwelle; verlangt wird nach seinem Kopf grundsätzlich der „positive Abschluss der 8. Schulstufe“.

**Rechtsprechung:** keine (VwGH und VfGH zu `SchOG §40 Abs2` und `SchOG §40 Abs3`: null Treffer, abgefragt am 9. 12. 2026).

**Modell:** `uebertritt` rechnet beide Lesarten über die Wertung `standardAHSGenuegtJedePositive` (Voreinstellung `offen`): `nein` Schwelle „Gut“ für beide Niveaus (Wortlaut und Materialien), `ja` jede positive Note bei „Standard AHS“ (Praxis des Ministeriums), `offen` der eigene Ausgang `Folge.offen` bei „Standard AHS“ mit „Befriedigend“ oder „Genügend“. Der Unterschied am Beispiel (`standardAHS_grenzen`): ein Fach „Standard AHS“ mit „Befriedigend“ ergibt bei `nein` `aufnahmsprueung`, bei `ja` `berechtigt`, bei `offen` `Folge.offen`. Für die Polytechnische Schule gilt dasselbe für das höhere Niveau in den leistungsdifferenzierten Pflichtgegenständen; die Praxis nennt dort das „höhere“ und das „niedrige“ Leistungsniveau. Das Modell nimmt an, dass beim Ausgang `ja` die Notenschwelle „positiv“ gilt, also jede Note bis „Genügend“ und nicht „Nicht genügend“ (Annahme des Modells: Das Informationsblatt nennt keine Notenschwelle, es verlangt nur den „positiven Abschluss der 8. Schulstufe“). Rechtsprechung dazu gibt es keine; das Informationsblatt ist Verwaltungspraxis, keine Rechtsprechung.

(2) Die
relevanten Fächer liefert der Aufrufer: Bei der 1. Klasse (Abs 2 Z 1) Deutsch, Mathematik und Lebende Fremdsprache, sonst alle
leistungsdifferenzierten Pflichtgegenstände (6. bis 8. Schulstufe: Deutsch, Mathematik, Lebende Fremdsprache). (3) Ein
„Standard AHS“-Beurteilung genügt nach dem Wortlaut unabhängig von der Note (§ 55 Abs 1a); dass der erfolgreiche Abschluss
der 8. Schulstufe zugleich verlangt wird, schließt „Nicht genügend“ im Regelfall aus (Ausnahmen nach dem
Schulunterrichtsgesetz sind nicht modelliert). (3a) § 55 Abs 1a gilt für die „mindestens dreijährige“ BMS; für eine ein- oder zweijährige BMS gibt `bmsUebertritt` nur
`berechtigt` aus, weil Abs 1a nichts verlangt. Andere Aufnahmebedingungen in den Bestimmungen über die einzelnen BMS (etwa die Eignungsprüfung an
kunstgewerblichen Fachschulen nach § 58 Abs 3a: „An den kunstgewerblichen Fachschulen ist durch eine Eignungsprüfung festzustellen, ob der
Aufnahmsbewerber den Anforderungen der zu vermittelnden Berufsausbildung in künstlerischer Hinsicht entspricht“) sind nicht modelliert. (4) Eine Aufnahmsprüfung aus der 8. Stufe der Volksschule hat keine
Fächerliste (`aufnahmsprueungAllgemein`).

## Nicht modelliert

* Die Aufnahmsprüfung selbst, Wiederholung und Zeitpunkt (Schulunterrichtsgesetz), die Ausnahme für Schüler mit
  sonderpädagogischem Förderbedarf (§ 40 Abs 2 und 3 enthalten sie nicht in dieser Form, nur Abs 2 letzter Satz), die
  Sonderformen (§ 40 Abs 6), Schüler der Sonderschule, ausländische Zeugnisse, die Aufnahme in mindestens dreijährige
  BMS bei Aufstieg aus einer anderen Schulart (z. B. AHS-Unterstufe), die Eignungsprüfung der kunstgewerblichen Fachschulen (§ 58 Abs 3a).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.SchOG.Uebertritt

open AustrianLawLean.SchUG.Aufsteigen (Note)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Folge der Aufnahmsvoraussetzungen beim Übertritt. „Fehlt“ heißt nicht „Prüfung“: Wer das Schuljahr nicht erfolgreich
    abgeschlossen hat, tritt nicht über (und legt keine Aufnahmsprüfung als Ersatz ab). -/
inductive Folge where
  /-- Berechtigt zum Übertritt ohne Aufnahmsprüfung. -/
  | berechtigt
  /-- Aufnahmsprüfung aus den genannten Fächern. -/
  | aufnahmsprueung (faecher : List String)
  /-- Aufnahmsprüfung ohne Fächerliste (ganze Prüfung). -/
  | aufnahmsprueungAllgemein
  /-- Voraussetzung nicht erfüllt, Übertritt in dieser Form nicht vorgesehen. -/
  | voraussetzungFehlt
  /-- Nicht entschieden (nur von `uebertritt` bei offener Wertung `standardAHSGenuegtJedePositive`): Aufnahmsprüfung jedenfalls aus `jedenfalls`; aus den Fächern in `jeNachLesart`
      („Standard AHS“ mit „Befriedigend“ oder „Genügend“) nur, wenn dort nicht jede positive Note genügt. Weder „berechtigt“ noch „Aufnahmsprüfung in allen Fächern“ steht fest;
      bei nichtleerem `jedenfalls` steht die Aufnahmsprüfung als solche fest, offen ist nur ihr Umfang. -/
  | offen (jedenfalls : List String) (jeNachLesart : List String)
  deriving DecidableEq, Repr

/-- Herkunftsschule beim Übertritt in die AHS: Klasse der Mittelschule (1 bis 4) oder Polytechnische Schule (9. Schulstufe). -/
inductive Herkunft where
  | mittelschule (klasse : Nat)
  | polytechnischeSchule
  deriving DecidableEq, Repr

/-- Leistungsniveau der Mittelschule in den leistungsdifferenzierten Pflichtgegenständen (§ 21b Abs 2). In § 40 Abs 2 Z 2 und Abs 3 heißt `standardAHS` das „höhere“ und `standard` das „niedrigere“ Leistungsniveau
    (Lesart nach den Materialien und der Verwaltungspraxis, siehe Annahme 1a). -/
inductive Niveau where
  | standard
  | standardAHS
  deriving DecidableEq, Repr

/-- Ein Pflichtgegenstand des Zeugnisses mit Leistungsniveau und Note. -/
structure Fach where
  /-- Name des Pflichtgegenstands. -/
  name : String
  /-- Das Leistungsniveau; `none` bei Pflichtgegenständen ohne Leistungsdifferenzierung (1. Klasse, § 40 Abs 2 Z 1: dort gilt für jede Note die Schwelle „Gut“). -/
  niveau : Option Niveau
  /-- Die Note. -/
  note : Note
  deriving DecidableEq, Repr

/-- Zeugnis des Bewerbers (alle Felder ohne Voreinstellung). -/
structure Zeugnis where
  /-- Die Klasse bzw. Schulstufe ist erfolgreich abgeschlossen. -/
  erfolgreichAbgeschlossen : Bool
  /-- Die maßgeblichen Pflichtgegenstände mit Leistungsniveau und Note: bei der 1. Klasse Deutsch, Mathematik und Lebende Fremdsprache (ohne Niveau), sonst alle
      leistungsdifferenzierten Pflichtgegenstände („nicht schlechter als Gut“). -/
  relevanteFaecher : List Fach
  /-- Die übrigen Pflichtgegenstände mit Note (nur bei der Polytechnischen Schule maßgeblich: Beurteilung nicht schlechter als
      „Befriedigend“). -/
  uebrigeFaecher : List (String × Note)
  /-- Pflichtgegenstände, die in der AHS weiterführend unterrichtet, aber bisher nicht besucht wurden (§ 40 Abs 2
      Satz 3, Abs 3 Satz 4). -/
  nichtBesuchtWeiterfuehrend : List String

/-- Ein Zeugnis über einen erfolgreich abgeschlossenen Jahrgang mit genau einem maßgeblichen Fach (für Beispiele). -/
def Zeugnis.mitFach (f : Fach) : Zeugnis :=
  { erfolgreichAbgeschlossen := true, relevanteFaecher := [f], uebrigeFaecher := [], nichtBesuchtWeiterfuehrend := [] }

/-- Kurzform für ein Fach im niedrigeren Leistungsniveau „Standard“ (für Beispiele). -/
def Fach.standardFach (name : String) (note : Note) : Fach := ⟨name, some .standard, note⟩

/-- Kurzform für ein Fach im höheren Leistungsniveau „Standard AHS“ (für Beispiele). -/
def Fach.ahsFach (name : String) (note : Note) : Fach := ⟨name, some .standardAHS, note⟩

/-- Die Fächer, deren Note schlechter ist als die Schwelle (Zahlenwert über `schwelle`). -/
def faecherUeber (schwelle : Nat) (fs : List (String × Note)) : List String :=
  (fs.filter (fun p => schwelle < p.2.wert)).map (·.1)

/-- Aus einer Fächerliste die Folge: leer = berechtigt, sonst Aufnahmsprüfung aus diesen Fächern. -/
def ausDefiziten (l : List String) : Folge :=
  if l.isEmpty then .berechtigt else .aufnahmsprueung l

/-- Wie ein Fach die Schwelle „nicht schlechter als Gut“ erfüllt: genügt, Defizit oder offen (Lesart). -/
inductive Stand where
  | genuegt
  | defizit
  | offen
  deriving DecidableEq, Repr

/-- Der Stand eines Fachs nach § 40 Abs 2 Z 2 und Abs 3: „Gut“ oder besser genügt immer. Schlechtere Noten genügen nicht, außer bei „Standard AHS“ mit „Befriedigend“ oder „Genügend“ (positive Note):
    dort entscheidet die Wertung `w` (`ja`: genügt, `nein`: Defizit, `offen`: offen). „Nicht genügend“ ist nie ausreichend. -/
def Fach.stand (w : Wertung) (f : Fach) : Stand :=
  if f.note.wert ≤ 2 then .genuegt
  else if f.niveau = some .standardAHS ∧ f.note.wert ≤ 4 then
    (match w with
     | .ja => .genuegt
     | .nein => .defizit
     | .offen => .offen)
  else .defizit

/-- Die Namen der Fächer mit dem Stand `st` bei der Wertung `w`. -/
def faecherMit (st : Stand) (w : Wertung) (fs : List Fach) : List String :=
  (fs.filter (fun f => decide (f.stand w = st))).map (·.name)

/-- Aus den sicheren Prüfungsfächern und den offenen Fächern die Folge: gibt es offene Fächer, ist es `Folge.offen`, sonst wie `ausDefiziten`. -/
def ausStand (sicher offen : List String) : Folge :=
  if offen.isEmpty then ausDefiziten sicher else .offen sicher offen

/-- § 40 Abs 2 und 3: Übertritt von der Mittelschule (1. bis 4. Klasse) oder der Polytechnischen Schule in die AHS.
    Voraussetzung ist der erfolgreiche Abschluss; die Aufnahmsprüfung ist aus jenen Fächern abzulegen, in denen „Gut“ (bzw.
    bei den übrigen Fächern der Polytechnischen Schule „Befriedigend“) verfehlt wird, und aus den noch nicht besuchten
    weiterführenden Fächern. **Wertung `standardAHSGenuegtJedePositive` (Voreinstellung `offen`, Issue #189):** Genügt beim höheren Niveau „Standard AHS“ jede positive Note (`ja`, Praxis des Ministeriums)
    oder ist auch dort „Gut“ verlangt (`nein`, Wortlaut und Materialien)? Bei `offen` ist das Ergebnis `Folge.offen`, sobald ein Fach „Standard AHS“ mit „Befriedigend“ oder „Genügend“ vorliegt. -/
def uebertritt (h : Herkunft) (z : Zeugnis) (standardAHSGenuegtJedePositive : Wertung := .offen) : Folge :=
  match h with
  | .mittelschule k =>
      if k < 1 || 4 < k || !z.erfolgreichAbgeschlossen then .voraussetzungFehlt
      else ausStand (faecherMit .defizit standardAHSGenuegtJedePositive z.relevanteFaecher ++ z.nichtBesuchtWeiterfuehrend)
        (faecherMit .offen standardAHSGenuegtJedePositive z.relevanteFaecher)
  | .polytechnischeSchule =>
      if !z.erfolgreichAbgeschlossen then .voraussetzungFehlt
      else ausStand (faecherMit .defizit standardAHSGenuegtJedePositive z.relevanteFaecher ++ faecherUeber 3 z.uebrigeFaecher ++
        z.nichtBesuchtWeiterfuehrend) (faecherMit .offen standardAHSGenuegtJedePositive z.relevanteFaecher)

/-- Befund: Die Berechtigung zum Übertritt gibt es genau dann, wenn der Abschluss vorliegt und kein Fach mit Defizit, kein offenes Fach (und
    kein noch nicht besuchtes weiterführendes Fach) übrig bleibt (Mittelschule, 1. bis 4. Klasse). *Ausgewiesen:* entfaltet
    die Definition. -/
theorem berechtigt_gdw_kein_defizit (k : Nat) (z : Zeugnis) (w : Wertung) (hk : 1 ≤ k ∧ k ≤ 4) :
    uebertritt (.mittelschule k) z w = .berechtigt ↔
      (z.erfolgreichAbgeschlossen = true ∧
        faecherMit .defizit w z.relevanteFaecher ++ z.nichtBesuchtWeiterfuehrend = [] ∧
        faecherMit .offen w z.relevanteFaecher = []) := by
  obtain ⟨h1, h2⟩ := hk
  have e1 : (k < 1 || 4 < k) = false := by simp; omega
  unfold uebertritt ausStand ausDefiziten
  simp only [e1, Bool.false_or]
  cases hz : z.erfolgreichAbgeschlossen <;> simp
  split <;> simp_all

/-- Befund: Mit „Gut“ in allen leistungsdifferenzierten Fächern und besuchter Fremdsprache gibt es keine Prüfung;
    verfehlt ein Fach „Gut“ (hier Mathematik mit „Befriedigend“ im Niveau „Standard“), ist nur aus diesem Fach zu prüfen (bei jeder Wertung). -/
theorem pruefung_nur_in_defizitfaechern (w : Wertung) :
    uebertritt (.mittelschule 4)
        { erfolgreichAbgeschlossen := true, relevanteFaecher := [.standardFach "Deutsch" .gut, .standardFach "Mathematik" .gut,
            .standardFach "Englisch" .sehrGut], uebrigeFaecher := [], nichtBesuchtWeiterfuehrend := [] } w = .berechtigt ∧
    uebertritt (.mittelschule 4)
        { erfolgreichAbgeschlossen := true, relevanteFaecher := [.standardFach "Deutsch" .gut, .standardFach "Mathematik" .befriedigend,
            .standardFach "Englisch" .sehrGut], uebrigeFaecher := [], nichtBesuchtWeiterfuehrend := [] } w =
      .aufnahmsprueung ["Mathematik"] := by
  cases w <;> decide

/-- Befund (beidseitig): „Gut“ ist noch genug, „Befriedigend“ nicht mehr (Mittelschule, 2. Klasse, ein Fach im Niveau „Standard“, bei jeder Wertung). -/
theorem gut_grenze (w : Wertung) :
    uebertritt (.mittelschule 2)
        { erfolgreichAbgeschlossen := true, relevanteFaecher := [.standardFach "Deutsch" .gut], uebrigeFaecher := [],
          nichtBesuchtWeiterfuehrend := [] } w = .berechtigt ∧
    uebertritt (.mittelschule 2)
        { erfolgreichAbgeschlossen := true, relevanteFaecher := [.standardFach "Deutsch" .befriedigend], uebrigeFaecher := [],
          nichtBesuchtWeiterfuehrend := [] } w = .aufnahmsprueung ["Deutsch"] := by
  cases w <;> decide

/-- **Issue #189, beide Grenzen bei „Standard AHS“:** Ein Fach im höheren Niveau „Standard AHS“ ist mit „Gut“ in jeder Lesart genug und mit „Nicht genügend“ in keiner. Mit „Befriedigend“ oder „Genügend“ hängt es an der
    Wertung: `ja` berechtigt (Praxis), `nein` Aufnahmsprüfung (Wortlaut und Materialien), `offen` (Voreinstellung) der eigene Ausgang `Folge.offen`. Im Niveau „Standard“ ist „Gut“ genug und „Befriedigend“ nicht, bei jeder Wertung. -/
theorem standardAHS_grenzen :
    -- Standard AHS: Gut, Befriedigend, Genügend, Nicht genügend
    uebertritt (.mittelschule 4) (Zeugnis.mitFach (.ahsFach "Mathematik" .gut)) .ja = .berechtigt ∧
    uebertritt (.mittelschule 4) (Zeugnis.mitFach (.ahsFach "Mathematik" .gut)) .nein = .berechtigt ∧
    uebertritt (.mittelschule 4) (Zeugnis.mitFach (.ahsFach "Mathematik" .gut)) .offen = .berechtigt ∧
    uebertritt (.mittelschule 4) (Zeugnis.mitFach (.ahsFach "Mathematik" .befriedigend)) .ja = .berechtigt ∧
    uebertritt (.mittelschule 4) (Zeugnis.mitFach (.ahsFach "Mathematik" .befriedigend)) .nein = .aufnahmsprueung ["Mathematik"] ∧
    uebertritt (.mittelschule 4) (Zeugnis.mitFach (.ahsFach "Mathematik" .befriedigend)) .offen = .offen [] ["Mathematik"] ∧
    uebertritt (.mittelschule 4) (Zeugnis.mitFach (.ahsFach "Mathematik" .befriedigend)) = .offen [] ["Mathematik"] ∧
    uebertritt (.mittelschule 4) (Zeugnis.mitFach (.ahsFach "Mathematik" .genuegend)) .ja = .berechtigt ∧
    uebertritt (.mittelschule 4) (Zeugnis.mitFach (.ahsFach "Mathematik" .genuegend)) .nein = .aufnahmsprueung ["Mathematik"] ∧
    uebertritt (.mittelschule 4) (Zeugnis.mitFach (.ahsFach "Mathematik" .genuegend)) .offen = .offen [] ["Mathematik"] ∧
    uebertritt (.mittelschule 4) (Zeugnis.mitFach (.ahsFach "Mathematik" .nichtGenuegend)) .ja = .aufnahmsprueung ["Mathematik"] ∧
    uebertritt (.mittelschule 4) (Zeugnis.mitFach (.ahsFach "Mathematik" .nichtGenuegend)) .nein = .aufnahmsprueung ["Mathematik"] ∧
    uebertritt (.mittelschule 4) (Zeugnis.mitFach (.ahsFach "Mathematik" .nichtGenuegend)) .offen = .aufnahmsprueung ["Mathematik"] ∧
    -- Standard: Gut, Befriedigend
    uebertritt (.mittelschule 4) (Zeugnis.mitFach (.standardFach "Mathematik" .gut)) .offen = .berechtigt ∧
    uebertritt (.mittelschule 4) (Zeugnis.mitFach (.standardFach "Mathematik" .befriedigend)) .ja = .aufnahmsprueung ["Mathematik"] ∧
    uebertritt (.mittelschule 4) (Zeugnis.mitFach (.standardFach "Mathematik" .befriedigend)) .offen = .aufnahmsprueung ["Mathematik"] := by
  decide

/-- **Die Wertung ändert nur „Standard AHS“ mit „Befriedigend“ oder „Genügend“:** Hat kein Fach des Zeugnisses das Niveau „Standard AHS“ mit der Note „Befriedigend“ oder „Genügend“, ist das Ergebnis von
    `uebertritt` bei jeder Wertung dasselbe (also nie `Folge.offen` aus dieser Frage). Das ist die ganze Verhaltensänderung gegenüber dem Stand vom 10. 12. 2026. -/
theorem wertung_aendert_nur_standardAHS (h : Herkunft) (z : Zeugnis) (w w' : Wertung)
    (hf : ∀ f ∈ z.relevanteFaecher, ¬ (f.niveau = some .standardAHS ∧ 3 ≤ f.note.wert ∧ f.note.wert ≤ 4)) :
    uebertritt h z w = uebertritt h z w' := by
  have hs : ∀ f ∈ z.relevanteFaecher, f.stand w = f.stand w' := by
    intro f hmem
    have := hf f hmem
    unfold Fach.stand
    by_cases h1 : f.note.wert ≤ 2
    · simp [h1]
    · by_cases h2 : f.niveau = some .standardAHS ∧ f.note.wert ≤ 4
      · exact absurd ⟨h2.1, by omega, h2.2⟩ this
      · simp [h1, h2]
  have hc : ∀ st, faecherMit st w z.relevanteFaecher = faecherMit st w' z.relevanteFaecher := by
    intro st
    unfold faecherMit
    congr 1
    apply List.filter_congr
    intro f hmem
    simp [hs f hmem]
  unfold uebertritt
  cases h <;> simp only [hc]

/-- Befund (Abs 3 Z 2, beidseitig): In den übrigen Pflichtgegenständen der Polytechnischen Schule ist „Befriedigend“
    noch genug, „Genügend“ nicht mehr. -/
theorem poly_uebrige_grenze (w : Wertung) :
    uebertritt .polytechnischeSchule
        { erfolgreichAbgeschlossen := true, relevanteFaecher := [.standardFach "Deutsch" .gut],
          uebrigeFaecher := [("Geschichte", .befriedigend)], nichtBesuchtWeiterfuehrend := [] } w = .berechtigt ∧
    uebertritt .polytechnischeSchule
        { erfolgreichAbgeschlossen := true, relevanteFaecher := [.standardFach "Deutsch" .gut],
          uebrigeFaecher := [("Geschichte", .genuegend)], nichtBesuchtWeiterfuehrend := [] } w =
      .aufnahmsprueung ["Geschichte"] := by
  cases w <;> decide

/-- Befund: Die noch nicht besuchte, in der AHS weiterführend unterrichtete Fremdsprache ist auch bei lauter „Sehr gut“ zu
    prüfen (§ 40 Abs 3 Satz 4). -/
theorem nicht_besuchte_fremdsprache (w : Wertung) :
    uebertritt (.mittelschule 4)
        { erfolgreichAbgeschlossen := true, relevanteFaecher := [.standardFach "Deutsch" .sehrGut], uebrigeFaecher := [],
          nichtBesuchtWeiterfuehrend := ["Latein"] } w = .aufnahmsprueung ["Latein"] := by
  cases w <;> decide

/-- Befund: Ohne erfolgreichen Abschluss (oder mit einer Klasse außerhalb von 1 bis 4) gibt es keine Berechtigung und
    keine Aufnahmsprüfung als Ersatz. -/
theorem ohne_abschluss (w : Wertung) :
    uebertritt (.mittelschule 3)
        { erfolgreichAbgeschlossen := false, relevanteFaecher := [], uebrigeFaecher := [],
          nichtBesuchtWeiterfuehrend := [] } w = .voraussetzungFehlt ∧
    uebertritt (.mittelschule 5)
        { erfolgreichAbgeschlossen := true, relevanteFaecher := [], uebrigeFaecher := [],
          nichtBesuchtWeiterfuehrend := [] } w = .voraussetzungFehlt := by
  cases w <;> decide

/-- Befund: Wer aus der Polytechnischen Schule ohne Prüfung übertreten darf, darf es mit denselben Noten auch aus der 4. Klasse
    der Mittelschule; die Polytechnische Schule stellt zusätzliche Anforderungen an die übrigen Fächer. -/
theorem poly_strenger_als_mittelschule (z : Zeugnis) (w : Wertung)
    (h : uebertritt .polytechnischeSchule z w = .berechtigt) : uebertritt (.mittelschule 4) z w = .berechtigt := by
  unfold uebertritt ausStand ausDefiziten at h ⊢
  cases hz : z.erfolgreichAbgeschlossen <;> simp [hz] at h ⊢
  split at h <;> simp_all

/-! ## § 55 Abs 1a: berufsbildende mittlere Schule -/

/-- Beurteilung eines leistungsdifferenzierten Pflichtgegenstandes. -/
structure Beurteilung where
  fach : String
  niveau : Niveau
  note : Note

/-- § 55 Abs 1a Satz 1: Die Voraussetzung ist erfüllt mit einer Beurteilung gemäß „Standard AHS“ oder gemäß „Standard“ nicht
    schlechter als „Befriedigend“. -/
def bmsNiveauErfuellt (b : Beurteilung) : Bool := b.niveau == .standardAHS || b.note.wert ≤ 3

/-- Herkunft des Bewerbers für eine mindestens dreijährige berufsbildende mittlere Schule. -/
inductive Herkunft55 where
  | mittelschule
  | volksschule8
  | bmsErsteKlasseOderPolytechnischeSchule
  deriving DecidableEq, Repr

/-- § 55 Abs 1 und 1a: Aufnahme in eine berufsbildende mittlere Schule mit `dauer` Schulstufen. Abs 1a gilt für mindestens
    dreijährige. Aus der Mittelschule: Aufnahmsprüfung aus den Fächern, in denen die Voraussetzung nicht erfüllt ist; aus der
    8. Stufe der Volksschule: Aufnahmsprüfung; nach der 1. Klasse einer BMS oder der Polytechnischen Schule: keine. -/
def bmsUebertritt (dauer : Nat) (h : Herkunft55) (erfolgreich8 : Bool) (bs : List Beurteilung) : Folge :=
  if !erfolgreich8 then .voraussetzungFehlt
  else if dauer < 3 then .berechtigt
  else
    match h with
    | .bmsErsteKlasseOderPolytechnischeSchule => .berechtigt
    | .volksschule8 => .aufnahmsprueungAllgemein
    | .mittelschule => ausDefiziten ((bs.filter (fun b => !bmsNiveauErfuellt b)).map (·.fach))

/-- Befund (beidseitig): Mit „Standard AHS“ genügt jede Note, mit „Standard“ erst „Befriedigend“; „Genügend“ im Niveau „Standard“
    führt zur Prüfung in diesem Fach. -/
theorem bms_niveau_grenze :
    bmsUebertritt 5 .mittelschule true [⟨"Deutsch", .standardAHS, .genuegend⟩, ⟨"Mathematik", .standard, .befriedigend⟩] =
      .berechtigt ∧
    bmsUebertritt 5 .mittelschule true [⟨"Deutsch", .standardAHS, .genuegend⟩, ⟨"Mathematik", .standard, .genuegend⟩] =
      .aufnahmsprueung ["Mathematik"] := by decide

/-- Befund: Herkunft und Dauer: Aus der 8. Stufe der Volksschule immer Aufnahmsprüfung (bei mindestens dreijähriger BMS), nach
    der 1. Klasse einer BMS oder der Polytechnischen Schule nie; eine ein- oder zweijährige BMS verlangt nach § 55 Abs 1a nur den Abschluss
    (andere Aufnahmebedingungen, etwa § 58 Abs 3a, sind nicht modelliert, Annahme 3a). -/
theorem bms_herkunft :
    bmsUebertritt 3 .volksschule8 true [] = .aufnahmsprueungAllgemein ∧
    bmsUebertritt 3 .bmsErsteKlasseOderPolytechnischeSchule true [] = .berechtigt ∧
    bmsUebertritt 2 .volksschule8 true [] = .berechtigt ∧
    bmsUebertritt 3 .mittelschule false [] = .voraussetzungFehlt := by decide

/-- Beidseitig an der Dauer: Dreijährig ist der erste Fall mit Abs 1a, zweijährig der letzte ohne. -/
theorem bms_dauer_grenze :
    bmsUebertritt 2 .volksschule8 true [] = .berechtigt ∧ bmsUebertritt 3 .volksschule8 true [] = .aufnahmsprueungAllgemein := by
  decide

end AustrianLawLean.SchOG.Uebertritt

import AustrianLawLean.Krankenanstalten.Kostenbeitrag
import AustrianLawLean.Krankenanstalten.Anstaltsart
import AustrianLawLean.Grundlagen.Fristende

/-!
# NÖ Krankenanstaltengesetz: Kostenbeitrag und Einbringung (§§ 45a, 45b, 47, 48 NÖ KAG)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 31. Dezember 2026 (Gesetzesnummer 20001038): § 45a (`LNO40034085`), § 45b (`LNO40011547`),
§ 47 (`LNO40074779`), § 48 (`LNO40034091`). Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Ergänzend gelesen, nicht modelliert: § 79 Abs 1 lit c NÖ KAG (private Krankenanstalten), § 27a KAKuG.

* **§ 45a Abs 1 und 1a:** „Von sozialversicherten Patienten der allgemeinen Gebührenklasse, für deren Anstaltspflege als
  Sachleistung entweder LKF-Gebührenersätze durch den NÖ Gesundheits- und Sozialfonds oder Gebührenersätze zur Gänze durch einen
  Träger der Sozialversicherung getragen werden, ist durch den Rechtsträger der Krankenanstalt ein Kostenbeitrag in der Höhe von
  € 3,63 ab dem 1. Juli 1988 pro Kalendertag einzuheben. Diese Regelung gilt nur für Patienten, die keinen Selbstbehalt zu tragen
  haben, sie gilt ferner nicht für ambulante Fälle.“ „Der Kostenbeitrag gemäß Abs. 1 wird für ab dem Jahr 2005 mit € 7,82 pro
  Kalendertag festgelegt.“
* **§ 45a Abs 4:** „Der Kostenbeitrag gemäß Abs. 1 sowie der Beitrag gemäß Abs. 2 dürfen von jedem Patienten für höchstens
  28 Kalendertage pro Kalenderjahr eingehoben werden. Der Kostenbeitrag gemäß Abs. 1 sowie der Beitrag gemäß Abs. 2 müssen auch für den
  Aufnahme- und den Entlassungstag geleistet werden, für den Transferierungstag jedoch nur einmal an die übernehmende Krankenanstalt.“
* **§ 45a Abs 6:** ausgenommen sind Patienten, „die von der Rezeptgebühr nach den sozialversicherungsrechtlichen Bestimmungen
  befreit worden sind“, Begleitpersonen, Organspender und Patienten bei Mutterschaft oder Niederkunft.
* **§ 45a Abs 3:** nicht für Personen, „die das 18. Lebensjahr noch nicht vollendet haben“.
* **§ 45a Abs 7:** Der Betrag ändert sich jährlich mit dem Verbraucherpreisindex 2000.
* **§ 45a Abs 5, § 47 Abs 1 und 4:** Die §§ 47 und 48 gelten sinngemäß: Rechnung mit Zahlungsfrist von zwei Wochen; wer die
  Zahlung dem Grunde oder der Höhe nach bestreitet, kann binnen zwei Wochen nach Zustellung eine Entscheidung der
  Bezirksverwaltungsbehörde beantragen, dagegen Beschwerde an das Landesverwaltungsgericht.

**Betrag:** Die 3,63 und 7,82 Euro sind Ausgangsbeträge. Eine Kundmachung mit dem Betrag 2026 oder 2027 wurde im
Landesgesetzblatt nicht gefunden (RIS-Suche am 31. Dezember 2026 nach ‚Kostenbeitrag‘, seit 2000); das Gesetz verlangt keine.
Der Betrag ist daher Eingabe (`satzCent`, etwa aus der Rechnung); das Modell rechnet keinen Wert hoch. Ob er außerhalb des
Landesgesetzblatts veröffentlicht wird, ist nicht geprüft.

**Private Spitäler:** § 79 Abs 1 lit c: § 45a findet für private Krankenanstalten nur Anwendung, wenn sie gemeinnützig sind.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Grundsatzgesetz:** § 27a Abs 1 KAKuG nimmt auch Personen aus, für die schon ein Kostenbeitrag nach anderem Bundesrecht
  bezahlt wird, und besonders sozial schutzbedürftige. § 45a Abs 6 nennt beide Gruppen nicht. **Modell:** `offen`, wenn nur einer
  dieser Gründe in Betracht kommt.
* **Entschädigungsbeitrag in der Sonderklasse:** § 45b Abs 1 nennt die Sonderklasse, knüpft aber an Tage, „für den ein
  Kostenbeitrag eingehoben wird“; einen Kostenbeitrag nach § 45a Abs 1 zahlt die Sonderklasse nicht. § 27a Abs 5 KAKuG verlangt den
  Beitrag auch von ihr. Ergebnis: `offen`.

## Geltungsbeginn

Gerechnet ist die am 31. Dezember 2026 geltende Fassung (§ 45a seit 25. Mai 2018).

## Rechtsprechung

Nicht abgefragt.

## Befunde

* **Zwei Wochen ab Zustellung (`noe_antrag_frist`):** Nach Ablauf kann die Bezirksverwaltungsbehörde die Vollstreckbarkeit eines
  Rückstandsausweises bestätigen, weil die Pflicht nicht bestritten wurde.

## Mutation

`tools/mutiere.py` (31. Dezember 2026): 76 gültige Mutanten, 75 getötet. Der Überlebende kehrt in `betrag` die Minderjährigkeit
im Jahresteil um, den nur `zaehltage` liest; `zaehltage` wertet sie nicht aus (gleichwertig).

## Nicht modelliert

* § 47 Abs 2 (anonyme Geburt), § 47 Abs 3 (Verlängerung und Teilzahlung, Ermessen), Vorauszahlung.
* Der Kostenbeitrag nach § 447f Abs 7 ASVG (nur als Eingabe `bundesrecht`).
* §§ 54 und 54a: Kostenbeteiligung nach Sozialversicherungsrecht.
* Die Fristenunterbrechung 2020 (COVID-19-Verfahrensrecht): `antragBis` gilt für heutige Rechnungen, nicht für damals offene Fristen.
* Übrige Bestimmungen des Gesetzes: ohne Wirkung auf den Kostenbeitrag.
-/

-- Modultabelle: §§ 45a, 45b, 47, 48 NÖ KAG (Kostenbeitrag, Entschädigungsbeitrag, Antrag) | `noe_antrag_frist`, `noe_ohne_kundmachung`

namespace AustrianLawLean.NOeKAG.Kostenbeitrag

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.Krankenanstalten.Kostenbeitrag
open AustrianLawLean.Krankenanstalten

/-- § 45a Abs 4 Satz 1: höchstens 28 Kalendertage je Kalenderjahr.
@key 20001038/p45a/abs4/satz1 -/
def hoechstdauer : Nat := 28

/-- Die Voraussetzungen nach § 45a Abs 1. -/
structure Pflicht where
  art : Anstaltsart
  sozialversichert : Bool
  allgemeineKlasse : Bool
  /-- LKF-Gebührenersätze durch den NÖ Gesundheits- und Sozialfonds. -/
  lkfFonds : Bool
  /-- Gebührenersätze zur Gänze durch einen Sozialversicherungsträger. -/
  ersaetzeSVTraeger : Bool
  selbstbehalt : Bool
  ambulant : Bool

/-- @key 20001038/p45a/abs1/satz1
@key 20001038/p45a/abs1/satz2 -/
def Pflicht.pflichtig (p : Pflicht) : Bool :=
  p.sozialversichert && p.allgemeineKlasse && (p.lkfFonds || p.ersaetzeSVTraeger) && !p.selbstbehalt && !p.ambulant

/-- Ausnahmen nach § 45a Abs 6 und nach dem Grundsatzgesetz. -/
structure Ausnahmen where
  rezeptgebuehrBefreit : Bool
  /-- Begleitperson (§ 40 Abs 2 und 3). -/
  begleitperson : Bool
  organspender : Bool
  /-- Mutterschaft, Niederkunft oder Krankheit im Zusammenhang mit der Mutterschaft. -/
  mutterschaft : Bool
  /-- Nur § 27a KAKuG: schon ein Kostenbeitrag nach anderem Bundesrecht. -/
  bundesrecht : Bool
  /-- Nur § 27a KAKuG: besondere soziale Schutzbedürftigkeit (Wertung). -/
  schutzbeduerftig : Wertung

/-- Die Gründe des § 45a Abs 6 befreien. Die nur im Grundsatzgesetz genannten machen das Ergebnis offen.
@key 20001038/p45a/abs6/satz1
@key 20001038/p45a/abs6/lita
@key 20001038/p45a/abs6/litb
@key 20001038/p45a/abs6/litc
@key 20001038/p45a/abs6/litd -/
def Ausnahmen.befreit (a : Ausnahmen) : Wertung :=
  Wertung.oder
    (Wertung.ofBool (a.rezeptgebuehrBefreit || a.begleitperson || a.organspender || a.mutterschaft))
    (if a.bundesrecht || a.schutzbeduerftig != .nein then .offen else .nein)

/-- Ob überhaupt ein Kostenbeitrag nach § 45a Abs 1 geschuldet wird, ohne Betrag. § 45a Abs 3: nicht für unter 18-Jährige.
Private Spitäler ohne Gemeinnützigkeit: § 79 Abs 1 lit c, nein.
@key 20001038/p45a/abs3 -/
def schuldet (p : Pflicht) (a : Ausnahmen) (minderjaehrig : Bool) : Wertung :=
  if p.art == .privat || !p.pflichtig || minderjaehrig then .nein else a.befreit.nicht

/-- § 45a Abs 4 Satz 2: Aufnahme- und Entlassungstag zählen beide; `none`, wenn die Entlassung vor der Aufnahme liegt.
@key 20001038/p45a/abs4/satz2 -/
def verpflegstage (auf ab : Nat) : Option Nat := if ab < auf then none else some (kalendertage auf ab)

/-- Der Beitrag für die Tage eines Kalenderjahres. `satz` ist der Betrag je Tag in Cent, soweit er bekannt ist.
@key 20001038/p45a/abs7/satz1
@nicht-modelliert 20001038/p45a/abs1a: Ausgangsbetrag von 7,82 Euro, der jährlich verändert wird.
@nicht-modelliert 20001038/p45a/abs7/satz2: Fundstelle des Bezugspunkts der Anpassung.
@nicht-modelliert 20001038/p45a/abs7/satz3: Übergang 2005 und 2006.
@nicht-modelliert 20001038/p45a/abs8: Datenübermittlung. -/
def betrag (satz : Option Nat) (p : Pflicht) (a : Ausnahmen) (minderjaehrig : Bool) (tage vorher : Nat) : Beitrag :=
  let z := zaehltage hoechstdauer ⟨tage, vorher, p.pflichtig, minderjaehrig, a.befreit⟩
  if schuldet p a minderjaehrig == .nein || z == 0 then .cent 0
  else match satz with
    | none => .keinBetragErfasst
    | some s => if schuldet p a minderjaehrig == .offen then .offen else .cent (s * z)

/-- § 45a Abs 2: der weitere Beitrag von 1,45 Euro je Kalendertag, mit den Ausnahmen des Abs 6 und Abs 3.
Bei Selbstbehalt oder ambulanter Behandlung sagt Abs 2 nichts Eigenes: Die Einschränkung in Abs 1 Satz 2 spricht von „dieser
Regelung“, das Ergebnis ist dort `offen`.
@key 20001038/p45a/abs2 -/
def fondsbeitrag (p : Pflicht) (a : Ausnahmen) (minderjaehrig : Bool) (tage vorher : Nat) : Beitrag :=
  let q := { p with selbstbehalt := false, ambulant := false }
  let b := betrag (some 145) q a minderjaehrig tage vorher
  if (p.selbstbehalt || p.ambulant) && b != .cent 0 then .offen else b

/-- § 45b Abs 1: 0,73 Euro von Fondskrankenanstalten für jeden Verpflegstag, für den ein Kostenbeitrag eingehoben wird
(`tageMitKostenbeitrag`). Für die Sonderklasse ist offen, weil sie keinen Kostenbeitrag zahlt.
@key 20001038/p45b/abs1
@nicht-modelliert 20001038/p45b/abs2: Überweisung an den Fonds.
@nicht-modelliert 20001038/p45b/abs3: Vorauszahlung und Einbringung, sinngemäß wie §§ 47 und 48. -/
def entschaedigungsbeitrag (fondskrankenanstalt sozialversichertAllgemein sonderklasse minderjaehrig : Bool)
    (tageMitKostenbeitrag tageSonderklasse : Nat) : Beitrag :=
  if !fondskrankenanstalt || minderjaehrig then .cent 0
  else if sonderklasse then (if tageSonderklasse == 0 then .cent 0 else .offen)
  else if sozialversichertAllgemein then .cent (73 * tageMitKostenbeitrag)
  else .cent 0

/-- § 45a Abs 5 mit § 47 Abs 4: letzter Tag, um binnen zwei Wochen nach Zustellung der Rechnung die Entscheidung der
Bezirksverwaltungsbehörde zu beantragen. Gerechnet nach § 33 Abs 2 AVG (Annahme: Verfahrensfrist).
@key 20001038/p45a/abs5
@key 20001038/p47/abs4/satz2 -/
def antragBis (zustellung : Datum) : Datum := fristendeAvg33 (zustellung.plusTage 14)

/-- Ob der Antrag am Tag `tag` noch rechtzeitig ist.
@key 20001038/p47/abs4/satz1
@nicht-modelliert 20001038/p47/abs4/satz3: Hinweispflicht der Rechnung; ihre Folge für die Frist ist nicht geregelt.
@nicht-modelliert 20001038/p47/abs4/satz4: ärztliche Honorare, nicht Kostenbeitrag.
@nicht-modelliert 20001038/p47/abs4/satz5: Parteistellung und Rechtsmittel im Verfahren. -/
def antragRechtzeitig (zustellung tag : Datum) : Bool := decide (tag.toTag ≤ (antragBis zustellung).toTag)

/-- § 47 Abs 1 (sinngemäß): die Zahlungsfrist von zwei Wochen ab Zustellung der Rechnung; ob der 24. Dezember und ein
Karfreitag die Zahlung verschieben, ist offen.
@key 20001038/p47/abs1/satz1
@nicht-modelliert 20001038/p47/abs1/satz2: Zwischenrechnung.
@nicht-modelliert 20001038/p47/abs1/satz3: Zustellung an Angehörige.
@nicht-modelliert 20001038/p47/abs1/satz4: Verweigerung durch Angehörige.
@nicht-modelliert 20001038/p47/abs1/satz5: Aufklärung.
@nicht-modelliert 20001038/p47/abs2: anonyme Geburt.
@nicht-modelliert 20001038/p47/abs3/satz1: Verlängerung und Teilzahlung sind Ermessen.
@nicht-modelliert 20001038/p47/abs3/satz2: Form der neuen Aufforderung.
@nicht-modelliert 20001038/p48/abs1: Vollstreckung im Verwaltungswege, Vorgang der Anstalt.
@nicht-modelliert 20001038/p48/abs2/satz1: Rückstandsausweis, Vorgang der Anstalt.
@nicht-modelliert 20001038/p48/abs2/satz2: Bestätigung durch die Behörde.
@nicht-modelliert 20001038/p48/abs2/satz3: Antrag der Anstalt.
@nicht-modelliert 20001038/p48/abs3/satz1: Fälligkeit mit der Vorschreibung, siehe `KAKuG.Gebuehren`.
@nicht-modelliert 20001038/p48/abs3/satz2: Verzugszinsen nach sechs Wochen, siehe `KAKuG.Gebuehren`.
@nicht-modelliert 20001038/p48/abs4/satz1: ärztliche Honorare.
@nicht-modelliert 20001038/p48/abs4/satz2: ärztliche Honorare.
@nicht-modelliert 20001038/p48/abs5: bürgerliches Recht gegen Dritte.
@nicht-modelliert 20001038/p48/abs6: kein anderes Entgelt.
@nicht-modelliert 20001038/p48/abs7/satz1: Vorauszahlung für die Sonderklasse.
@nicht-modelliert 20001038/p48/abs7/satz2: Aufnahme in die Sonderklasse.
@nicht-modelliert 20001038/p48/abs8: Datenverarbeitung. -/
def zahlungsfrist (zustellung : Datum) : Ende := endeAvgOderArt5 (zustellung.plusTage 14)

/-- Musterfälle nur für die Beispiele. -/
def musterPflicht : Pflicht := ⟨.oeffentlich, true, true, true, false, false, false⟩
def keineAusnahme : Ausnahmen := ⟨false, false, false, false, false, .nein⟩

/-- Ohne bekannten Betrag nennt das Modell keine Summe, sagt aber, wer nichts schuldet. -/
theorem noe_ohne_kundmachung :
    betrag none musterPflicht keineAusnahme false 3 0 = .keinBetragErfasst ∧
    betrag none musterPflicht keineAusnahme true 3 0 = .cent 0 ∧
    betrag none musterPflicht { keineAusnahme with rezeptgebuehrBefreit := true } false 3 0 = .cent 0 := by decide

/-- Der Antrag auf Entscheidung: zwei Wochen, am freien Tag der nächste Werktag. -/
theorem noe_antrag_frist :
    antragRechtzeitig ⟨2027, 1, 11⟩ ⟨2027, 1, 25⟩ = true ∧ antragRechtzeitig ⟨2027, 1, 11⟩ ⟨2027, 1, 26⟩ = false ∧
    antragBis ⟨2027, 1, 9⟩ = ⟨2027, 1, 25⟩ := by decide +kernel

example : betrag (some 1000) musterPflicht keineAusnahme false 40 0 = .cent 28000 := by decide
example : betrag (some 1000) musterPflicht keineAusnahme false 1 27 = .cent 1000 := by decide
example : betrag (some 1000) musterPflicht keineAusnahme false 1 28 = .cent 0 := by decide
example : betrag none musterPflicht keineAusnahme false 1 28 = .cent 0 := by decide
example : betrag (some 1000) { musterPflicht with sozialversichert := false } keineAusnahme false 3 0 = .cent 0 := by decide
example : betrag (some 1000) { musterPflicht with allgemeineKlasse := false } keineAusnahme false 3 0 = .cent 0 := by decide
example : betrag (some 1000) { musterPflicht with lkfFonds := false } keineAusnahme false 3 0 = .cent 0 := by decide
example : betrag (some 1000) { musterPflicht with lkfFonds := false, ersaetzeSVTraeger := true } keineAusnahme false 3 0
    = .cent 3000 := by decide
example : betrag (some 1000) { musterPflicht with selbstbehalt := true } keineAusnahme false 3 0 = .cent 0 := by decide
example : betrag (some 1000) { musterPflicht with ambulant := true } keineAusnahme false 3 0 = .cent 0 := by decide
example : betrag (some 1000) musterPflicht { keineAusnahme with begleitperson := true } false 3 0 = .cent 0 := by decide
example : betrag (some 1000) musterPflicht { keineAusnahme with organspender := true } false 3 0 = .cent 0 := by decide
example : betrag (some 1000) musterPflicht { keineAusnahme with mutterschaft := true } false 3 0 = .cent 0 := by decide
example : betrag (some 1000) musterPflicht { keineAusnahme with bundesrecht := true } false 3 0 = .offen := by decide
example : betrag (some 1000) musterPflicht { keineAusnahme with schutzbeduerftig := .ja } false 3 0 = .offen := by decide
example : betrag (some 1000) musterPflicht { keineAusnahme with schutzbeduerftig := .offen } false 3 0 = .offen := by decide
example : betrag (some 1000) musterPflicht { keineAusnahme with mutterschaft := true, bundesrecht := true } false 3 0
    = .cent 0 := by decide
example : betrag (some 1000) { musterPflicht with art := .privatGemeinnuetzig } keineAusnahme false 3 0 = .cent 3000 := by
  decide
example : betrag (some 1000) { musterPflicht with art := .privat } keineAusnahme false 3 0 = .cent 0 := by decide
example : schuldet musterPflicht keineAusnahme false = .ja := by decide
example : schuldet musterPflicht { keineAusnahme with bundesrecht := true } false = .offen := by decide
example : verpflegstage 10 11 = some 2 := by decide
example : verpflegstage 10 10 = some 1 := by decide
example : verpflegstage 10 9 = none := by decide
example : fondsbeitrag musterPflicht keineAusnahme false 40 0 = .cent 4060 := by decide
example : fondsbeitrag { musterPflicht with selbstbehalt := true } keineAusnahme false 3 0 = .offen := by decide
example : fondsbeitrag { musterPflicht with ambulant := true } keineAusnahme false 3 0 = .offen := by decide
example : fondsbeitrag { musterPflicht with selbstbehalt := true } keineAusnahme true 3 0 = .cent 0 := by decide
example : fondsbeitrag { musterPflicht with art := .privat } keineAusnahme false 3 0 = .cent 0 := by decide
example : entschaedigungsbeitrag true true false false 3 0 = .cent 219 := by decide
example : entschaedigungsbeitrag false true false false 3 0 = .cent 0 := by decide
example : entschaedigungsbeitrag true true false true 3 0 = .cent 0 := by decide
example : entschaedigungsbeitrag true false true false 0 3 = .offen := by decide
example : entschaedigungsbeitrag true false true false 0 0 = .cent 0 := by decide
example : entschaedigungsbeitrag true false false false 3 0 = .cent 0 := by decide
example : zahlungsfrist ⟨2027, 1, 11⟩ = .am (Datum.toTag ⟨2027, 1, 25⟩) := by decide +kernel
example : zahlungsfrist ⟨2026, 12, 10⟩ = .offen (Datum.toTag ⟨2026, 12, 24⟩) (Datum.toTag ⟨2026, 12, 28⟩) := by
  decide +kernel

end AustrianLawLean.NOeKAG.Kostenbeitrag

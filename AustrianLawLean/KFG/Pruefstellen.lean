import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Prüfstellen: Wer das Pickerl machen darf und wer für Fehler haftet (§§ 57, 57a, 57b KFG)

Fassung: RIS, Kraftfahrgesetz 1967 (Gesetzesnummer `10011384`), geltende Fassung am 27. Dezember 2026. § 57 (`NOR40190163`), § 57a (`NOR40279590`), § 57b (`NOR40069746`).

* **Pickerl:** Werkstätten, Vereine, Ziviltechniker und Ingenieurbüros haben ein Recht auf die Ermächtigung, wenn sie die Voraussetzungen erfüllen.
* **Besondere Überprüfung:** Hier kann der Landeshauptmann ermächtigen. Er tut es nur, wenn die Landesprüfstelle nicht nachkommt.
* **Entzug:** Fällt eine Voraussetzung weg, ist die Ermächtigung zu widerrufen, ganz oder für einzelne Fahrzeugarten.
* **Schaden durch eine falsche Begutachtung:** Es gilt das Amtshaftungsgesetz. Der Geschädigte wendet sich an den Rechtsträger, nicht an die Werkstatt (§ 9 Abs 5 AHG).
* **Seit wann:** § 57 gilt in dieser Fassung seit 20. Mai 2018, § 57a seit 30. Juli 2026, § 57b seit 28. Oktober 2005. Für frühere Zeiten ist das Modell nicht geprüft, außer es steht etwas dabei.

## Rechtsprechung

Gesucht am 27. Dezember 2026 (Norm `KFG 1967 §57a Abs2` und `KFG 1967 §57` beim VwGH, § 57a und § 57b beim OGH, nur Rechtssätze): 66 Treffer zu § 57a Abs 2 (die 20 neuesten gelesen), 13 zu § 57, OGH 11 und 0.

* **VwGH Ra 2021/11/0100, 7. 9. 2023** (`ECLI:AT:VWGH:2023:RA2021110100.L04`): Lässt die Unternehmensleitung zu, dass Beschäftigte ihre eigenen Autos oder die naher Angehöriger begutachten, ist das ein Mangel, »der grundsätzlich geeignet ist, die Vertrauenswürdigkeit des Ermächtigten zu erschüttern«.
* **VwGH Ra 2022/11/0025, 23. 2. 2023** (`ECLI:AT:VWGH:2023:RA2022110025.L01`): Auch Fehlverhalten außerhalb der Begutachtungen zählt für die Vertrauenswürdigkeit. Beim Erteilen und beim Widerrufen gilt »derselbe Maßstab«.
* **OGH 1 Ob 34/80 und viele andere, zuletzt 8 Ob 8/15g, 28. 4. 2015** (RIS-Justiz `RS0049956`): Die Begutachtung »geschieht in Vollziehung der Gesetze«. Die handelnden Personen sind Organe nach § 1 Abs 2 AHG.
* **OGH 1 Ob 3/90, 4. 4. 1990** (RIS-Justiz `RS0049816`): »Rechtswidrig ist es, wenn nicht alle schweren Mängel vom Beliehenem im Begutachtungsformblatt angegeben werden.«

## Zweifel

* **Vertrauenswürdigkeit** ist eine Beurteilung des Einzelfalls und hier eine Eingabe.
* **Eigene Autos:** Der VwGH sagt, dass die Duldung die Vertrauenswürdigkeit erschüttern kann, nicht, dass jede einzelne Begutachtung ungültig ist. Ohne eigenes Auto kann die Objektivität aus anderen Gründen gefährdet sein; das Modell sagt `offen`.
* **Umfang des Widerrufs:** Das Gesetz sagt „ganz oder nur hinsichtlich einzelner Arten“, ordnet die Fälle aber nicht zu. Dass bei fehlender Vertrauenswürdigkeit die ganze Ermächtigung wegfällt, ist eine Lesart.

## Nicht modelliert

* @nicht-modelliert 10011384/p57/abs2: Wer das Gutachten der besonderen Überprüfung abgibt.
* @nicht-modelliert 10011384/p57/abs3: Einrichtungen für Sachverständige des Landes.
* @nicht-modelliert 10011384/p57/abs4/satz4: Gleichwertige Ausbildung.
* @nicht-modelliert 10011384/p57/abs4/satz6: Ausschluss einzelner Personen.
* @nicht-modelliert 10011384/p57/abs4a: Aufsicht des Landeshauptmanns, wie beim Pickerl.
* @nicht-modelliert 10011384/p57a/abs2/satz3: Kennzeichnung der Prüfstellen.
* @nicht-modelliert 10011384/p57a/abs2/satz6: Ausschluss einzelner Personen.
* @nicht-modelliert 10011384/p57a/abs2/satz7: Verordnung über Personal und Einrichtungen.
* @nicht-modelliert 10011384/p57a/abs2a/satz1: Regelmäßige Überprüfung der Prüfstellen.
* @nicht-modelliert 10011384/p57a/abs2a/satz2: Der Landeshauptmann achtet auf die Objektivität. Eine Fallgruppe des VwGH dazu: `objektivitaetGefaehrdet`.
* @nicht-modelliert 10011384/p57a/abs2a/satz3: Anordnungen des Landeshauptmanns.
* @nicht-modelliert 10011384/p57a/abs2a/satz4: Sie sind unverzüglich zu befolgen.
* @nicht-modelliert 10011384/p57a/abs2b/satz1: Verzeichnis der Prüfer und Bildungspass.
* @nicht-modelliert 10011384/p57a/abs2b/satz2: Weisungen des Ministers.
* @nicht-modelliert 10011384/p57a/abs2b/satz3: Datenbank der Prüfer.
* @nicht-modelliert 10011384/p57a/abs2b/satz4: Daten der Prüfer.
* @nicht-modelliert 10011384/p57a/abs2b/z1: Name.
* @nicht-modelliert 10011384/p57a/abs2b/z2: Akademische Grade.
* @nicht-modelliert 10011384/p57a/abs2b/z3: Geburtsdatum.
* @nicht-modelliert 10011384/p57a/abs2b/z4: Geschlecht.
* @nicht-modelliert 10011384/p57a/abs2b/z5: Hauptwohnsitz.
* @nicht-modelliert 10011384/p57a/abs2b/z6: Beruf.
* @nicht-modelliert 10011384/p57a/abs2b/z7: Qualifikation.
* @nicht-modelliert 10011384/p57a/abs2b/z8: Schulungen.
* @nicht-modelliert 10011384/p57a/abs2b/s1/satz1: Meldung der Schulungen.
* @nicht-modelliert 10011384/p57a/abs2b/s1/satz2: Eintragung der Schulungen.
* @nicht-modelliert 10011384/p57a/abs2b/s1/satz3: Einsicht des Landeshauptmanns.
* @nicht-modelliert 10011384/p57a/abs2b/s1/satz4: Chip auf dem Bildungspass.
* @nicht-modelliert 10011384/p57a/abs2b/s1/satz5: Verordnung über den Bildungspass.
* @nicht-modelliert 10011384/p57a/abs7/satz3: Welche Gewerbeberechtigung die Verordnung verlangen soll.
* @nicht-modelliert 10011384/p57a/abs7a: Verantwortung des Geschäftsführers und Anzeige beim Minister.
* @nicht-modelliert 10011384/p57a/abs7c: Entgelt des Herstellers.
* Was beim Pickerl geprüft wird: `KFG.Pickerlpruefung`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 57 Abs 4, 57a Abs 2, 2a, 2b, 7, 7b und 7d, 57b KFG: Ermächtigung und Widerruf der Prüfstellen, Hersteller der Plaketten, Haftung für falsche Gutachten | `pickerl_ermaechtigung_ist_recht`, `widerruf_auch_teilweise`, `falsches_gutachten_amtshaftung`

namespace AustrianLawLean.KFG.Pruefstellen

open AustrianLawLean.Grundlagen (Datum)
open Grundlagen.Wertung (Wertung)

/-! ### Ermächtigung (§ 57 Abs 4, § 57a Abs 2) -/

/-- Wer die Ermächtigung beantragt. -/
inductive Antragsteller where
  /-- Einschlägig tätiger Ziviltechniker. -/
  | ziviltechniker
  | ingenieurbuero
  | verein
  /-- Berechtigt, Kraftfahrzeuge oder Anhänger zu reparieren. -/
  | werkstatt
  /-- Etwa ein Autohändler ohne Berechtigung zur Reparatur. -/
  | andere
  deriving DecidableEq, Repr

/-- Zustand des Betriebs. -/
structure Betrieb where
  wer : Antragsteller
  geeignetesPersonal : Bool
  einrichtungen : Bool
  vertrauenswuerdig : Bool
  deriving DecidableEq, Repr

/-- Alle gemeinsamen Voraussetzungen der beiden Ermächtigungen. -/
def voraussetzungen (b : Betrieb) : Bool := b.wer != .andere && b.geeignetesPersonal && b.einrichtungen && b.vertrauenswuerdig

/-- § 57a Abs 2 Satz 1 und 2: Bekommt der Betrieb die Ermächtigung für das Pickerl? Der Landeshauptmann „hat“ zu ermächtigen.
    * @key 10011384/p57a/abs2/satz1
    * @key 10011384/p57a/abs2/satz2 -/
def pickerlErmaechtigung (b : Betrieb) : Bool := voraussetzungen b

/-- § 57 Abs 4 Satz 1 und 2: Ermächtigung für die besondere Überprüfung. `ueberlastet`: Es ist zu erwarten, dass die Landesprüfstelle die Prüfungen nicht ausreichend schafft. Auch dann „kann“ der Landeshauptmann nur.
    * @key 10011384/p57/abs4/satz1
    * @key 10011384/p57/abs4/satz2 -/
def ueberpruefungErmaechtigung (b : Betrieb) (ueberlastet : Bool) : Wertung := if voraussetzungen b && ueberlastet then .offen else .nein

/-- Umfang eines Widerrufs. -/
inductive Widerruf where
  | keiner
  | einzelneFahrzeugarten
  | ganz
  deriving DecidableEq, Repr

/-- § 57 Abs 4 Satz 5, § 57a Abs 2 Satz 5: Was ist zu widerrufen? `nurFuerEinzelneArten`: Die Voraussetzung fehlt nur bei einzelnen Fahrzeugarten, etwa ein Prüfstand für Lkw.
    * @key 10011384/p57/abs4/satz5
    * @key 10011384/p57a/abs2/satz5 -/
def widerruf (b : Betrieb) (nurFuerEinzelneArten : Bool) : Widerruf :=
  if voraussetzungen b then .keiner else if nurFuerEinzelneArten && b.vertrauenswuerdig then .einzelneFahrzeugarten else .ganz

/-- § 57 Abs 4 Satz 3, § 57a Abs 2 Satz 4: Muss der Betrieb eine Änderung unverzüglich dem Landeshauptmann anzeigen? `gewerbe`: Änderung bei der Gewerbeberechtigung oder ein anderer für die Ermächtigung wichtiger Umstand; das gilt nur beim Pickerl.
    * @key 10011384/p57/abs4/satz3
    * @key 10011384/p57a/abs2/satz4 -/
def anzeigen (fuerPickerl personalOderEinrichtung gewerbe : Bool) : Bool := personalOderEinrichtung || (fuerPickerl && gewerbe)

/-- VwGH Ra 2021/11/0100 zur Vertrauenswürdigkeit: Kann eine Begutachtung die Ermächtigung gefährden, weil der Prüfer nicht objektiv ist? -/
def objektivitaetGefaehrdet (eigenesAutoOderAngehoeriger unternehmensleitungDuldet : Bool) : Wertung :=
  if eigenesAutoOderAngehoeriger && unternehmensleitungDuldet then .ja else .offen

/-- § 57a Abs 2b letzter Satz: Bis wann müssen die Daten eines Prüfers gelöscht sein, der nicht mehr tätig sein darf?
    * @key 10011384/p57a/abs2b/s1/satz6 -/
def prueferdatenLoeschen (nichtMehrTaetigAb : Datum) : Datum := nichtMehrTaetigAb.plusJahre 5

/-! ### Hersteller der Plaketten (§ 57a Abs 7, 7b, 7d) -/

/-- § 57a Abs 7 Satz 1 und 2: Bekommt der Hersteller die Bewilligung?
    * @key 10011384/p57a/abs7/satz1
    * @key 10011384/p57a/abs7/satz2 -/
def herstellerBewilligung (gewerbeberechtigung kenntnisse zuverlaessig : Bool) : Bool := gewerbeberechtigung && kenntnisse && zuverlaessig

/-- § 57a Abs 7b: Ist sie zu entziehen? `keinGeschaeftsfuehrer`: trotz Aufforderung keiner bestellt. `meldungenVerletzt`: Anzahl der verletzten Meldepflichten nach Abs 7a.
    * @key 10011384/p57a/abs7b -/
def herstellerEntzug (gewerbeErloschen unzuverlaessig keinGeschaeftsfuehrer : Bool) (meldungenVerletzt : Nat) : Bool :=
  gewerbeErloschen || unzuverlaessig || keinGeschaeftsfuehrer || decide (2 ≤ meldungenVerletzt)

/-- Wer Plaketten bestellt oder geliefert bekommt. -/
inductive Besteller where
  | behoerde
  | zulassungsstelle
  | werkstatt
  | privat
  deriving DecidableEq, Repr

/-- § 57a Abs 7d Satz 1: Wer darf Plaketten beim Hersteller bestellen? Werkstätten bekommen sie von der Behörde oder der Zulassungsstelle.
    * @key 10011384/p57a/abs7d/satz1 -/
def darfBestellen : Besteller → Bool
  | .behoerde | .zulassungsstelle => true
  | .werkstatt | .privat => false

/-- § 57a Abs 7d Satz 2: Darf etwas am Fahrzeug sein, das leicht mit einem Pickerl zu verwechseln ist? Nein. Zu anderen Aufklebern sagt der Satz nichts (`offen`).
    * @key 10011384/p57a/abs7d/satz2 -/
def nachgemachtesErlaubt (leichtZuVerwechseln : Bool) : Wertung := if leichtZuVerwechseln then .nein else .offen

/-! ### Haftung (§ 57b) -/

/-- Wer für einen Schaden durch ein falsches Gutachten einsteht. -/
inductive Haftung where
  | keine
  /-- Der Rechtsträger nach dem Amtshaftungsgesetz. Die Prüfstelle haftet dem Geschädigten nicht direkt. -/
  | rechtstraeger
  deriving DecidableEq, Repr

/-- § 57b, § 1 AHG: Haftung für den Schaden aus einem rechtswidrigen und schuldhaften Verhalten der Prüfstelle.
    * @key 10011384/p57b/t1 -/
def haftung (rechtswidrig schuldhaft schaden : Bool) : Haftung := if rechtswidrig && schuldhaft && schaden then .rechtstraeger else .keine

/-- § 57b: Kann sich der Rechtsträger das Geld von der Prüfstelle zurückholen? Dass sie eine GmbH oder ein Verein ist, steht dem nicht entgegen. Nötig ist Vorsatz oder grobe Fahrlässigkeit (§ 3 Abs 1 AHG). -/
def rueckersatzMoeglich (vorsatz grobeFahrlaessigkeit : Bool) : Bool := vorsatz || grobeFahrlaessigkeit

/-! ### Sätze -/

/-- Eine Werkstatt, die alles erfüllt. -/
def werkstatt : Betrieb := ⟨.werkstatt, true, true, true⟩

/-- **Recht auf die Ermächtigung:** Beim Pickerl ist sie zu erteilen, sobald alles erfüllt ist. Bei der besonderen Überprüfung bleibt es auch dann beim Ermessen. -/
theorem pickerl_ermaechtigung_ist_recht (b : Betrieb) (h : voraussetzungen b = true) :
    pickerlErmaechtigung b = true ∧ ueberpruefungErmaechtigung b true = .offen ∧ ueberpruefungErmaechtigung b false = .nein := by
  simp [pickerlErmaechtigung, ueberpruefungErmaechtigung, h]

/-- **Jede Voraussetzung zählt.** Ein Händler ohne Werkstatt bekommt keine Ermächtigung. -/
theorem pickerl_ermaechtigung_voraussetzungen :
    pickerlErmaechtigung werkstatt = true ∧ pickerlErmaechtigung { werkstatt with wer := .andere } = false ∧ pickerlErmaechtigung { werkstatt with geeignetesPersonal := false } = false ∧
    pickerlErmaechtigung { werkstatt with einrichtungen := false } = false ∧ pickerlErmaechtigung { werkstatt with vertrauenswuerdig := false } = false ∧ pickerlErmaechtigung { werkstatt with wer := .verein } = true := by decide

/-- **Widerruf:** Fehlt nur der Prüfstand für eine Fahrzeugart, geht es um diese Art. Fehlt die Vertrauenswürdigkeit, ist nach der Lesart des Modells die ganze Ermächtigung weg. -/
theorem widerruf_auch_teilweise :
    widerruf { werkstatt with einrichtungen := false } true = .einzelneFahrzeugarten ∧ widerruf { werkstatt with einrichtungen := false } false = .ganz ∧
    widerruf { werkstatt with vertrauenswuerdig := false } true = .ganz ∧ widerruf werkstatt true = .keiner := by decide

/-- **Widerruf und Erteilung passen zusammen:** Genau wer die Ermächtigung bekäme, behält sie zur Gänze. -/
theorem widerruf_spiegelt_erteilung (b : Betrieb) (n : Bool) : (widerruf b n = .keiner) ↔ pickerlErmaechtigung b = true := by
  unfold widerruf pickerlErmaechtigung; split
  · simp_all
  · split <;> simp_all

/-- **Anzeigen:** Wechselt der Prüfer oder ein Gerät, ist das zu melden. Änderungen beim Gewerbe nennt nur die Regel zum Pickerl. -/
theorem pruefstelle_anzeigen : anzeigen true true false = true ∧ anzeigen true false true = true ∧ anzeigen false true false = true ∧ anzeigen false false true = false ∧ anzeigen true false false = false := by decide

/-- **Eigenes Auto:** Duldet der Chef, dass Mitarbeiter ihre eigenen Autos prüfen, ist die Ermächtigung in Gefahr. In den anderen Fällen kommt es auf die Umstände an. -/
theorem eigenes_auto_pruefen : objektivitaetGefaehrdet true true = .ja ∧ objektivitaetGefaehrdet true false = .offen ∧ objektivitaetGefaehrdet false true = .offen := by decide

/-- **Plaketten:** Hersteller brauchen drei Voraussetzungen. Eine einzelne vergessene Meldung kostet die Bewilligung noch nicht, eine wiederholte schon. -/
theorem plakettenhersteller :
    herstellerBewilligung true true true = true ∧ herstellerBewilligung false true true = false ∧ herstellerBewilligung true false true = false ∧ herstellerBewilligung true true false = false ∧
    herstellerEntzug false false false 1 = false ∧ herstellerEntzug false false false 2 = true ∧ herstellerEntzug true false false 0 = true ∧ herstellerEntzug false true false 0 = true ∧ herstellerEntzug false false true 0 = true ∧
    darfBestellen .behoerde = true ∧ darfBestellen .zulassungsstelle = true ∧ darfBestellen .werkstatt = false ∧ darfBestellen .privat = false ∧ nachgemachtesErlaubt true = .nein ∧ nachgemachtesErlaubt false = .offen := by decide

/-- **Falsches Gutachten:** Den Schaden ersetzt der Rechtsträger, wenn die Prüfstelle rechtswidrig und schuldhaft gehandelt hat. Bei Vorsatz oder grober Fahrlässigkeit kann er sich das Geld von der Prüfstelle zurückholen. -/
theorem falsches_gutachten_amtshaftung :
    haftung true true true = .rechtstraeger ∧ haftung true false true = .keine ∧ haftung false true true = .keine ∧ haftung true true false = .keine ∧ rueckersatzMoeglich true false = true ∧ rueckersatzMoeglich false true = true ∧ rueckersatzMoeglich false false = false := by decide

/-- **Daten der Prüfer:** fünf Jahre nach dem Ende der Tätigkeit gelöscht. -/
theorem prueferdaten_fuenf_jahre : prueferdatenLoeschen ⟨2027, 3, 1⟩ = ⟨2032, 3, 1⟩ := by decide +kernel

end AustrianLawLean.KFG.Pruefstellen

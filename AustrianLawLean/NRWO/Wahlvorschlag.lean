import AustrianLawLean.AVG.Fristen
import AustrianLawLean.Grundlagen.Bundesland
import AustrianLawLean.Grundlagen.Datum

/-!
# Nationalratswahl: Wählbarkeit und Landeswahlvorschlag (§§ 41 bis 43 und 46 bis 50 NRWO 1992)

Fassung: RIS, geltende Fassungen am 25. Dezember 2026 (Gesetzesnummer 10001199): § 41 (`NOR40254279`), § 42
(`NOR40250836`), § 43 (`NOR40250837`), § 46 (`NOR40202836`), § 47 (`NOR40148869`), § 48 (`NOR40152575`), § 50
(`NOR40148872`). Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

§ 42 Abs 2 NRWO 1992: „(2) Der Landeswahlvorschlag muss von wenigstens drei Mitgliedern des Nationalrates
unterschrieben oder von Personen, die am Stichtag in einer Gemeinde des Landeswahlkreises in der Wählerevidenz
eingetragen und wahlberechtigt (§ 21 Abs. 1) waren, unterstützt sein, und zwar in den Landeswahlkreisen Burgenland und
Vorarlberg von je 100, in den Landeswahlkreisen Kärnten, Salzburg und Tirol von je 200, in den Landeswahlkreisen
Oberösterreich und Steiermark von je 400 und in den Landeswahlkreisen Niederösterreich und Wien von je 500 Personen.“

§ 43 Abs 4 NRWO 1992: „Die wahlwerbenden Parteien haben an den Bund einen Beitrag für die Kosten der Herstellung der
amtlichen Stimmzettel für die Regionalwahlkreise des Landeswahlkreises in der Höhe von 435 Euro zu leisten.“

§ 46 Abs 1 NRWO 1992: „Die Landeswahlbehörde hat, wenn ein Wahlberechtigter mehrere Landeswahlvorschläge unterstützt
hat, dessen Unterstützung für den als ersten eingelangten Wahlvorschlag als gültig anzuerkennen.“

§ 47 NRWO 1992: „Wenn ein Bewerber verzichtet, stirbt, die Wählbarkeit verliert, wegen Mangels der Wählbarkeit oder
der schriftlichen Erklärung (§ 43 Abs. 2) gestrichen wird, so kann die Partei ihre jeweilige Landesparteiliste oder
Regionalparteiliste durch Nennung eines anderen Bewerbers ergänzen oder die fehlende Erklärung nachbringen.“

## Geltungsbeginn

§§ 42 und 43 gelten in der heutigen Fassung ab 1. Jänner 2024 (§ 129 Abs 14), die §§ 46 bis 50 im Wortlaut seit 2013
bzw. 2018; die Funktionen mit Wahltag geben vor dem 1. Jänner 2024 `none`. § 41 Abs 1 und 2 in der Fassung
BGBl. I Nr. 41/2016 ist nach § 129 Abs 9 nur auf nach dem 31. Dezember 2016 begangene Taten anzuwenden; für frühere
Taten gibt `ausschlussWaehlbarkeit` `none` (die frühere Fassung ist nicht modelliert).

## Fristen

Nach § 123 Abs 1 verschieben Sonn- und Feiertage kein Fristende. Die 17-Uhr-Fristen lassen die Minute 17:00 offen
(Issue #766 zum Bundespräsidentenwahlgesetz).

## Rechtsprechung

* **VfGH 26. 2. 2025, WI6/2024** (`ECLI:AT:VFGH:2025:WI6.2024`): Wahlvorschläge ohne die je Landeswahlkreis
  erforderlichen Unterstützungserklärungen wurden »zu Recht zurückgewiesen und nicht veröffentlicht«; gegen
  Unterstützungserklärungen und Kostenbeitrag bestehen nach ständiger Rechtsprechung keine verfassungsrechtlichen
  Bedenken.
* **VfGH 6. 3. 2018, WI4/2017** (`ECLI:AT:VFGH:2018:WI4.2017`): Parteibezeichnungen sind als unteilbares Ganzes zu
  beurteilen (§ 43 Abs 1; Verwechslungsfähigkeit ist nicht modelliert).
* Abfragen im VfGH zu „NRWO §41“ (0 Rechtssätze), §§ 42, 43, 46, 48, 49 (7, 3, 2, 2, 2), 25. 12. 2026. Die Treffer
  zu §§ 48 und 49 betreffen frühere Wahlordnungen oder die Reihung der Liste.

## Befunde

* **Die Zahl der Unterstützer hängt am Land, nicht an der Zahl der Mandate:** Niederösterreich und Wien brauchen das
  Fünffache von Burgenland und Vorarlberg (`unterstuetzung_stufen`). Drei Abgeordnete ersetzen die Unterstützungen
  überall (`drei_abgeordnete_genuegen`).
* **Wer wegen einer Doppelkandidatur gestrichen wird (§ 48), darf nach dem Wortlaut des § 47 nicht durch einen
  Ergänzungsvorschlag ersetzt werden** (`ergaenzung_nicht_nach_doppelkandidatur`): § 47 zählt die Anlässe auf, die
  Streichung nach § 48 nennt er nicht. Ob das eine Lücke ist oder Absicht, ist offen; das Modell folgt dem Wortlaut.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* § 43 Abs 1 Z 2: „höchstens zwölf oder doppelt so vielen Bewerbern“. Ob die größere oder die kleinere Zahl gilt,
  sagt der Text nicht; `regionalliste` gibt zwischen beiden `none`.

## Nicht modelliert

* Die Form der Unterstützungserklärung nach Anlage 4 und die Pflichten der Gemeinde (§ 42 Abs 3 und 4) außer den
  Voraussetzungen der Bestätigung; die Unterschrift des zustellungsbevollmächtigten Vertreters und der Inhalt der
  Listen (§ 43 Abs 1 Z 1 und 3, Abs 2 und 3); § 45.
* § 44 (unterscheidende Parteibezeichnung), § 49 (Veröffentlichung und Reihung der Parteien), § 106
  (Bundeswahlvorschlag).
* § 41 Abs 2 Satz 2 (Widerruf der bedingten Nachsicht) und die Strafregisterauskunft.
* @nicht-modelliert 10001199/p42/abs4: Pflicht der Gemeinde, die Bestätigung unverzüglich und gebührenfrei auszustellen und Vermerke zu löschen; Verfahren der Gemeinde.
* @nicht-modelliert 10001199/p43/abs2: Schriftliche Zustimmung jedes Bewerbers; ihr Fehlen ist Eingabe von `bewerberStreichen`.
* @nicht-modelliert 10001199/p43/abs3: Übermittlung von Abschriften zwischen den Wahlbehörden.
* @nicht-modelliert 10001199/p48/abs2: Doppelkandidatur in zwei Landeswahlkreisen: Einvernehmen der Behörden, sonst Entscheidung der Bundeswahlbehörde; keine Regel, nach der sie zu entscheiden ist.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 41 bis 43, 46 bis 50 NRWO 1992: Wählbarkeit und Landeswahlvorschlag | `unterstuetzung_stufen`, `frist_grenzen`, `ausschluss_grenzen`

namespace AustrianLawLean.NRWO.Wahlvorschlag

open AustrianLawLean.Grundlagen (Bundesland Datum)

/-- Geltung der heutigen Fassungen der §§ 42 und 43: 1. Jänner 2024, als Tageszahl. -/
def geltungsbeginn : Nat := AVG.Fristen.tagNr 2024 1 1

/-! ## Wählbarkeit (§ 41) -/

/-- Eine rechtskräftige Verurteilung eines inländischen Gerichts. -/
structure Verurteilung where
  /-- Vorsätzliche, von Amts wegen zu verfolgende Tat. -/
  vorsatzOffizialdelikt : Bool
  /-- Dauer der Freiheitsstrafe in Monaten. -/
  monate : Nat
  /-- Zur Gänze bedingt nachgesehen. -/
  bedingt : Bool
  /-- Nur ein Teil bedingt nachgesehen (teilbedingt). -/
  teilbedingt : Bool
  /-- Auch oder ausschließlich wegen §§ 304 bis 307b StGB. -/
  korruption : Bool
  /-- § 41 Abs 2 Satz 1: Rechtsfolgen ausgeschlossen, erloschen oder nachgesehen (etwa nach § 5 Z 10 JGG). -/
  rechtsfolgenAusgeschlossen : Bool
  /-- Tag der Tat. -/
  tat : Datum
  /-- § 41 Abs 1 letzter Satz: Beginn der sechs Monate: Vollstreckung der Strafe, bei Vorhaft oder gänzlich
      bedingter Nachsicht die Rechtskraft. `none`, solange sie nicht begonnen hat. -/
  fristbeginn : Option Datum
  deriving DecidableEq, Repr

/-- § 41 Abs 1 Z 1 bis 3: ob die Strafe die Schwelle erreicht. `none` bei teilbedingter Strafe, die Z 1 und 2
    nicht eindeutig erfassen. -/
def schwelleErreicht (v : Verurteilung) : Option Bool :=
  if v.korruption && 6 < v.monate then some true
  else if v.teilbedingt then none
  else if v.bedingt then some (decide (12 < v.monate))
  else some (decide (6 < v.monate))

/-- Erster Tag, ab dem die heutige Fassung des § 41 gilt: Taten nach dem 31. Dezember 2016. -/
def neuesRecht : Datum := ⟨2017, 1, 1⟩

/-- § 41 Abs 1 und 2: ob der Verurteilte am Tag `am` von der Wählbarkeit ausgeschlossen ist. `none`: Tat vor 2017,
    teilbedingte Strafe ohne Korruptionsdelikt, oder `am` ist der Tag sechs Monate nach Fristbeginn (ob er noch
    erfasst ist, sagt der Text nicht).
    @key 10001199/p41/abs1
    @key 10001199/p41/abs2 -/
def ausschlussWaehlbarkeit (v : Verurteilung) (am : Datum) : Option Bool :=
  if Datum.lt v.tat neuesRecht then none
  else if !v.vorsatzOffizialdelikt || v.rechtsfolgenAusgeschlossen then some false
  else match schwelleErreicht v with
    | none => none
    | some false => some false
    | some true => match v.fristbeginn with
      | none => some true
      | some b =>
        let ende := Datum.plusMonate b 6
        if Datum.lt am ende then some true else if am = ende then none else some false

/-- § 41 Abs 1 Satz 1: Staatsbürgerschaft am Stichtag, 18 Jahre am Tag der Wahl, kein Ausschluss. -/
def waehlbar (staatsbuergerAmStichtag : Bool) (alterAmWahltag : Nat) (ausgeschlossen : Option Bool) : Option Bool :=
  if !staatsbuergerAmStichtag || alterAmWahltag < 18 then some false
  else ausgeschlossen.map (!·)

/-! ## Unterstützung und Einbringung (§§ 42, 46) -/

/-- § 42 Abs 2: erforderliche Unterstützungen je Landeswahlkreis.
    @key 10001199/p42/abs2/satz1 -/
def erforderlich : Bundesland → Nat
  | .burgenland | .vorarlberg => 100
  | .kaernten | .salzburg | .tirol => 200
  | .oberoesterreich | .steiermark => 400
  | .niederoesterreich | .wien => 500

/-- § 42 Abs 2 und § 46 Abs 1: drei Mitglieder des Nationalrates oder die Unterstützungen. -/
def genuegendUnterstuetzt (land : Bundesland) (abgeordnete unterstuetzungen : Nat) : Bool :=
  decide (3 ≤ abgeordnete) || decide (erforderlich land ≤ unterstuetzungen)

/-- Was für die Bestätigung der Gemeinde nach § 42 Abs 3 vorliegen muss. -/
structure Erklaerung where
  persoenlichErschienen : Bool
  lichtbildausweis : Bool
  /-- Vornamen, Familienname, Geburtsdatum, Wohnort und Partei angegeben. -/
  angabenVollstaendig : Bool
  vorDerBehoerdeUnterschrieben : Bool
  /-- Am Stichtag in der Wählerevidenz eingetragen und wahlberechtigt. -/
  wahlberechtigt : Bool
  deriving DecidableEq, Repr

/-- § 42 Abs 3: Die Gemeinde bestätigt nur, wenn alles vorliegt.
    @key 10001199/p42/abs3 -/
def bestaetigt (e : Erklaerung) : Bool :=
  e.persoenlichErschienen && e.lichtbildausweis && e.angabenVollstaendig && e.vorDerBehoerdeUnterschrieben &&
    e.wahlberechtigt

/-- § 46 Abs 1: Von den Wahlvorschlägen, die dieselbe Person unterstützt hat, zählt nur der zuerst eingelangte.
    `eingelangt`: Eingangszeitpunkte (Minuten) der unterstützten Vorschläge; Ergebnis: Index, für den die
    Unterstützung gilt. Gleiche Eingangszeit: der erste in der Liste (nicht geregelt).
    @key 10001199/p46/abs1/satz3-4 -/
def unterstuetzungZaehltFuer (eingelangt : List Nat) : Option Nat :=
  match eingelangt.min? with
  | none => none
  | some m => some (eingelangt.idxOf m)

/-- § 46 Abs 2: Eine Zurückziehung nach dem Einlangen des Vorschlags wirkt nur bei glaubhaft gemachtem Irrtum,
    arglistiger Täuschung oder Drohung, spätestens am 55. Tag vor dem Wahltag.
    @key 10001199/p46/abs2 -/
def zurueckziehungWirkt (wahltag tag : Nat) (irrtumOderZwang : Bool) : Option Bool :=
  if wahltag < geltungsbeginn then none
  else some (irrtumOderZwang && decide (tag + 55 ≤ wahltag))

/-- „Bis 17 Uhr“ am Tag `frist` (Minuten seit Mitternacht): davor ja, danach nein, 17:00 offen. -/
def bis17 (frist tag minute : Nat) : Option Bool :=
  if tag < frist then some true
  else if frist < tag then some false
  else if minute < 1020 then some true
  else if 1020 < minute then some false
  else none

/-- § 42 Abs 1: Vorlage spätestens am 58. Tag vor dem Wahltag bis 17 Uhr; Verbesserungen ebenso.
    @key 10001199/p42/abs1/satz1
    @key 10001199/p42/abs1/satz3 -/
def einbringungRechtzeitig (wahltag tag minute : Nat) : Option Bool :=
  if wahltag < geltungsbeginn then none else bis17 (wahltag - 58) tag minute

/-- § 43 Abs 4: Der Beitrag von 435 Euro, in Cent. -/
def kostenbeitragCent : Nat := 43500

/-- § 43 Abs 4 Satz 2 und 3: Der Beitrag ist gleichzeitig mit dem Vorschlag bar zu erlegen; sonst gilt er als nicht
    eingebracht.
    @key 10001199/p43/abs4 -/
def beitragErlegt (betragCent : Nat) (bar gleichzeitig : Bool) : Bool :=
  decide (kostenbeitragCent ≤ betragCent) && bar && gleichzeitig

/-- § 43 Abs 1 Z 1: Die Kurzbezeichnung hat höchstens fünf Buchstaben.
    @key 10001199/p43/abs1/z1 -/
def kurzbezeichnungZulaessig (buchstaben : Nat) : Bool := decide (buchstaben ≤ 5)

/-- § 43 Abs 1 Z 2: Die Landesparteiliste hat höchstens doppelt so viele Bewerber wie im Landeswahlkreis Mandate. -/
def landeslisteZulaessig (bewerber mandate : Nat) : Bool := decide (bewerber ≤ 2 * mandate)

/-- § 43 Abs 1 Z 2: Regionalparteiliste „höchstens zwölf oder doppelt so vielen“: innerhalb beider Grenzen ja,
    über beiden nein, dazwischen offen.
    @key 10001199/p43/abs1/z2 -/
def regionalliste (bewerber mandate : Nat) : Option Bool :=
  if bewerber ≤ min 12 (2 * mandate) then some true
  else if max 12 (2 * mandate) < bewerber then some false
  else none

/-- Ergebnis der Prüfung nach § 46 Abs 3. -/
inductive Pruefung where
  /-- Spätestens am 52. Tag vor dem Wahltag zurückzuweisen. -/
  | zurueckweisen
  /-- Zugelassen; mangelhafte Regionalparteilisten gelten als nicht eingebracht. -/
  | zulassenOhneRegionallisten
  | zulassen
  deriving DecidableEq, Repr

/-- § 46 Abs 3: fehlende Unterstützung oder Mängel außerhalb der Regionallisten führen zur Zurückweisung.
    @key 10001199/p46/abs3/satz1-2 -/
def pruefe (unterstuetzt sonstigeVoraussetzungen beitrag regionallistenInOrdnung : Bool) : Pruefung :=
  if !unterstuetzt || !sonstigeVoraussetzungen || !beitrag then .zurueckweisen
  else if regionallistenInOrdnung then .zulassen else .zulassenOhneRegionallisten

/-- § 46 Abs 3 Satz 3: Bewerber, die nicht wählbar sind oder deren Zustimmung fehlt, werden gestrichen.
    @key 10001199/p46/abs3/satz3 -/
def bewerberStreichen (waehlbar zustimmungVorliegt : Bool) : Bool := !waehlbar || !zustimmungVorliegt

/-! ## Ergänzung, Doppelkandidatur, Zurückziehung (§§ 47, 48, 50) -/

/-- Warum ein Bewerber wegfällt. -/
inductive Anlass where
  | verzicht | tod | waehlbarkeitVerloren | nichtWaehlbar | erklaerungFehlt
  /-- Streichung wegen Kandidatur auf mehreren Vorschlägen (§ 48); § 47 nennt sie nicht. -/
  | doppelkandidatur
  deriving DecidableEq, Repr

/-- § 47: ob ein Ergänzungsvorschlag (oder das Nachbringen der Erklärung) möglich ist, rechtzeitig bis zum 55. Tag
    vor dem Wahltag, 17 Uhr. `none` in der Minute 17:00 und vor 2024.
    @key 10001199/p47 -/
def ergaenzung (wahltag : Nat) (anlass : Anlass) (tag minute : Nat) : Option Bool :=
  if wahltag < geltungsbeginn then none
  else if anlass = .doppelkandidatur then some false
  else bis17 (wahltag - 55) tag minute

/-- § 48 Abs 1 Satz 1: Frist für die Erklärung: acht Tage ab der Aufforderung, spätestens am 55. Tag vor dem
    Wahltag.
    @key 10001199/p48/abs1/satz1 -/
def erklaerungsfrist (wahltag aufgefordert : Nat) : Nat := min (aufgefordert + 8) (wahltag - 55)

/-- § 48 Abs 1 Satz 2 und 3: Auf welchem Vorschlag der Wahlwerber bleibt. `gewaehlt`: seine rechtzeitige Wahl
    (Index), sonst `none`; `eingelangt`: Eingangszeiten der Vorschläge mit seinem Namen.
    @key 10001199/p48/abs1/satz2-3 -/
def verbleibt (gewaehlt : Option Nat) (eingelangt : List Nat) : Option Nat :=
  match gewaehlt with
  | some i => some i
  | none => unterstuetzungZaehltFuer eingelangt

/-- § 50 Abs 1: Zurückziehung des Vorschlags: schriftlich bis zum 55. Tag, 17 Uhr, gezeichnet von den drei
    Abgeordneten oder der Hälfte der Unterstützer. `abgeordnete`: Zahl der unterschreibenden Abgeordneten, die den
    Vorschlag unterschrieben hatten; `unterzeichner` von `unterstuetzer`.
    @key 10001199/p50/abs1 -/
def zurueckziehung (wahltag tag minute abgeordnete unterzeichner unterstuetzer : Nat) : Option Bool :=
  if wahltag < geltungsbeginn then none
  else if 3 ≤ abgeordnete || (0 < unterstuetzer && unterstuetzer ≤ 2 * unterzeichner) then
    bis17 (wahltag - 55) tag minute
  else some false

/-- § 50 Abs 2 und 3: Verzichten alle Bewerber der Landesparteiliste (bis zum 55. Tag), gilt der Vorschlag als
    zurückgezogen; verzichten nur alle einer Regionalliste, nur diese.
    @key 10001199/p50/abs2
    @key 10001199/p50/abs3 -/
def zurueckgezogenDurchVerzicht (alleLandesliste alleRegionalliste : Bool) : Bool × Bool :=
  (alleLandesliste, alleLandesliste || alleRegionalliste)

/-! ## Sätze -/

theorem unterstuetzung_stufen :
    erforderlich .burgenland = 100 ∧ erforderlich .tirol = 200 ∧ erforderlich .steiermark = 400 ∧
    erforderlich .wien = 500 ∧ erforderlich .wien = 5 * erforderlich .vorarlberg := by decide

theorem drei_abgeordnete_genuegen (land : Bundesland) (n u : Nat) (h : 3 ≤ n) :
    genuegendUnterstuetzt land n u = true := by
  unfold genuegendUnterstuetzt
  simp [h]

example : genuegendUnterstuetzt .wien 3 0 = true := drei_abgeordnete_genuegen _ _ _ (by decide)

theorem unterstuetzung_grenze :
    genuegendUnterstuetzt .wien 2 500 = true ∧ genuegendUnterstuetzt .wien 2 499 = false ∧
    genuegendUnterstuetzt .burgenland 0 100 = true ∧ genuegendUnterstuetzt .burgenland 0 99 = false := by decide

theorem bestaetigung_faelle :
    bestaetigt ⟨true, true, true, true, true⟩ = true ∧ bestaetigt ⟨false, true, true, true, true⟩ = false ∧
    bestaetigt ⟨true, false, true, true, true⟩ = false ∧ bestaetigt ⟨true, true, false, true, true⟩ = false ∧
    bestaetigt ⟨true, true, true, false, true⟩ = false ∧ bestaetigt ⟨true, true, true, true, false⟩ = false := by
  decide

theorem unterstuetzung_erster :
    unterstuetzungZaehltFuer [30, 10, 20] = some 1 ∧ unterstuetzungZaehltFuer [] = none ∧
    verbleibt none [30, 10] = some 1 ∧ verbleibt (some 0) [30, 10] = some 0 := by decide

/-- Ein Wahltag nach 2024 für die Beispiele: 29. September 2024. -/
def beispielWahltag : Nat := AVG.Fristen.tagNr 2024 9 29

/-- § 42 Abs 1, § 47 und § 50 an den Fristgrenzen: 58. Tag bzw. 55. Tag, 17 Uhr. -/
theorem frist_grenzen :
    einbringungRechtzeitig beispielWahltag (beispielWahltag - 58) 1019 = some true ∧
    einbringungRechtzeitig beispielWahltag (beispielWahltag - 58) 1020 = none ∧
    einbringungRechtzeitig beispielWahltag (beispielWahltag - 57) 0 = some false ∧
    ergaenzung beispielWahltag .tod (beispielWahltag - 55) 1019 = some true ∧
    ergaenzung beispielWahltag .tod (beispielWahltag - 54) 0 = some false ∧
    zurueckziehungWirkt beispielWahltag (beispielWahltag - 55) true = some true ∧
    zurueckziehungWirkt beispielWahltag (beispielWahltag - 54) true = some false ∧
    zurueckziehungWirkt beispielWahltag (beispielWahltag - 55) false = some false ∧
    zurueckziehung beispielWahltag (beispielWahltag - 55) 0 3 0 0 = some true ∧
    zurueckziehung beispielWahltag (beispielWahltag - 55) 0 2 250 500 = some true ∧
    zurueckziehung beispielWahltag (beispielWahltag - 55) 0 2 249 500 = some false ∧
    einbringungRechtzeitig (geltungsbeginn - 1) 0 0 = none := by decide

/-- § 47 zählt die Anlässe auf; die Streichung wegen Doppelkandidatur ist nicht darunter. -/
theorem ergaenzung_nicht_nach_doppelkandidatur (w t m : Nat) (h : geltungsbeginn ≤ w) :
    ergaenzung w .doppelkandidatur t m = some false := by
  unfold ergaenzung
  simp [show ¬ w < geltungsbeginn by omega]

example : ergaenzung beispielWahltag .doppelkandidatur 0 0 = some false :=
  ergaenzung_nicht_nach_doppelkandidatur _ _ _ (by decide)

theorem erklaerungsfrist_faelle :
    erklaerungsfrist 1000 900 = 908 ∧ erklaerungsfrist 1000 940 = 945 := by decide

theorem beitrag_faelle :
    beitragErlegt 43500 true true = true ∧ beitragErlegt 43499 true true = false ∧
    beitragErlegt 43500 false true = false ∧ beitragErlegt 43500 true false = false := by decide

theorem listen_faelle :
    kurzbezeichnungZulaessig 5 = true ∧ kurzbezeichnungZulaessig 6 = false ∧
    landeslisteZulaessig 72 36 = true ∧ landeslisteZulaessig 73 36 = false ∧
    regionalliste 8 4 = some true ∧ regionalliste 10 4 = none ∧ regionalliste 13 4 = some false ∧
    regionalliste 12 4 = none ∧ regionalliste 14 8 = none ∧ regionalliste 17 8 = some false := by decide

theorem pruefung_faelle :
    pruefe false true true true = .zurueckweisen ∧ pruefe true false true true = .zurueckweisen ∧
    pruefe true true false true = .zurueckweisen ∧ pruefe true true true false = .zulassenOhneRegionallisten ∧
    pruefe true true true true = .zulassen ∧ bewerberStreichen true true = false ∧
    bewerberStreichen false true = true ∧ bewerberStreichen true false = true ∧
    zurueckgezogenDurchVerzicht false true = (false, true) ∧ zurueckgezogenDurchVerzicht true false = (true, true) := by
  decide

/-- Eine Verurteilung zu sieben Monaten unbedingt wegen einer Tat 2020, Strafe vollstreckt am 1. März 2024. -/
def beispielUrteil : Verurteilung :=
  { vorsatzOffizialdelikt := true, monate := 7, bedingt := false, teilbedingt := false, korruption := false,
    rechtsfolgenAusgeschlossen := false, tat := ⟨2020, 1, 1⟩, fristbeginn := some ⟨2024, 3, 1⟩ }

/-- § 41: sechs Monate nach der Vollstreckung endet der Ausschluss; der Tag selbst bleibt offen. Sechs Monate
    Freiheitsstrafe genügen nicht, ebenso zwölf bedingte; sieben Monate teilbedingt ohne Korruption sind offen. -/
theorem ausschluss_grenzen :
    ausschlussWaehlbarkeit beispielUrteil ⟨2024, 8, 31⟩ = some true ∧
    ausschlussWaehlbarkeit beispielUrteil ⟨2024, 9, 1⟩ = none ∧
    ausschlussWaehlbarkeit beispielUrteil ⟨2024, 9, 2⟩ = some false ∧
    ausschlussWaehlbarkeit { beispielUrteil with monate := 6 } ⟨2024, 4, 1⟩ = some false ∧
    ausschlussWaehlbarkeit { beispielUrteil with monate := 12, bedingt := true } ⟨2024, 4, 1⟩ = some false ∧
    ausschlussWaehlbarkeit { beispielUrteil with monate := 13, bedingt := true } ⟨2024, 4, 1⟩ = some true ∧
    ausschlussWaehlbarkeit { beispielUrteil with teilbedingt := true } ⟨2024, 4, 1⟩ = none ∧
    ausschlussWaehlbarkeit { beispielUrteil with bedingt := true, korruption := true } ⟨2024, 4, 1⟩ = some true ∧
    ausschlussWaehlbarkeit { beispielUrteil with rechtsfolgenAusgeschlossen := true } ⟨2024, 4, 1⟩ = some false ∧
    ausschlussWaehlbarkeit { beispielUrteil with vorsatzOffizialdelikt := false } ⟨2024, 4, 1⟩ = some false ∧
    ausschlussWaehlbarkeit { beispielUrteil with tat := ⟨2016, 12, 31⟩ } ⟨2024, 4, 1⟩ = none ∧
    ausschlussWaehlbarkeit { beispielUrteil with fristbeginn := none } ⟨2030, 1, 1⟩ = some true := by decide

theorem waehlbar_faelle :
    waehlbar true 18 (some false) = some true ∧ waehlbar true 17 (some false) = some false ∧
    waehlbar false 40 (some false) = some false ∧ waehlbar true 40 (some true) = some false ∧
    waehlbar true 40 none = none ∧ waehlbar true 17 none = some false := by decide

end AustrianLawLean.NRWO.Wahlvorschlag

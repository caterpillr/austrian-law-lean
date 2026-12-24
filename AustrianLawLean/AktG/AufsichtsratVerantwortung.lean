import AustrianLawLean.AktG.EinberufungFristen
import AustrianLawLean.AktG.Grundzuege
import AustrianLawLean.GmbHG.Aufsichtsrat30k

/-!
# Aktiengesellschaft: Vertretung, Vergütung und Haftung des Aufsichtsrats (§§ 97 bis 99 AktG)

Der **Aufsichtsrat** vertritt die Gesellschaft gegenüber den eigenen Vorstandsmitgliedern (sonst vertritt der Vorstand), seine Mitglieder können eine Vergütung
bekommen und haften wie Vorstände für mangelnde Sorgfalt. Die Grundregel zur Haftung (§ 84) steht in `AktG/Grundzuege`, dessen Funktionen hier verwendet werden.

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, AktG (Gesetzesnummer `10002070`): § 97 (`NOR40109234`), § 98 (`NOR40109235`), § 98a (`NOR40216768`), § 99 (`NOR40109236`). §§ 97 bis 99 antworten ab dem 1. August 2009, § 98a ab dem 10. Juni 2019, davor `none`.

Zitate:
* **§ 97 AktG:**
  * § 97 Abs 1: „Der Aufsichtsrat ist befugt, die Gesellschaft bei der Vornahme von Rechtsgeschäften mit den Vorstandsmitgliedern zu vertreten und gegen diese die von der Hauptversammlung beschlossenen Rechtsstreitigkeiten zu führen.“
  * § 97 Abs 2: „Der Aufsichtsrat kann, wenn die Verantwortlichkeit eines seiner Mitglieder in Frage kommt, ohne und selbst gegen den Beschluß der Hauptversammlung gegen die Vorstandsmitglieder klagen.“
* **§ 98 AktG:**
  * § 98 Abs 1 Satz 1: „Den Aufsichtsratsmitgliedern kann für ihre Tätigkeit eine mit ihren Aufgaben und mit der Lage der Gesellschaft in Einklang stehende Vergütung gewährt werden.“
  * § 98 Abs 1 Satz 2: „Ist die Vergütung in der Satzung festgesetzt, so kann eine Satzungsänderung, durch die die Vergütung herabgesetzt wird, von der Hauptversammlung mit einfacher Stimmenmehrheit beschlossen werden.“
  * § 98 Abs 2 Satz 1: „Den Mitgliedern des ersten Aufsichtsrats kann nur die Hauptversammlung eine Vergütung für ihre Tätigkeit bewilligen.“
  * § 98 Abs 2 Satz 2: „Der Beschluß kann erst in der Hauptversammlung gefaßt werden, die über die Entlastung des ersten Aufsichtsrats beschließt.“
  * § 98 Abs 3: „Sollen mit eigenen Aktien oder mit Aktien von dritten nicht unter § 66 fallenden Personen zu bedienende Optionen Aufsichtsratsmitgliedern der Gesellschaft oder eines verbundenen Unternehmens eingeräumt werden, so hat der Vorstand der Hauptversammlung einen Bericht gemäß § 159 Abs. 2 Z 3 zu erstatten und offenzulegen.“
* **§ 98a AktG:**
  * § 98a: „In einer börsenotierten Gesellschaft sind die Vergütungspolitik und der Vergütungsbericht auch hinsichtlich der Vergütung der Mitglieder des Aufsichtsrats zu erstellen; dabei sind die §§ 78a bis 78e sinngemäß anzuwenden.“
* **§ 99 AktG:**
  * § 99: „Für die Sorgfaltspflicht und Verantwortlichkeit der Aufsichtsratsmitglieder gilt § 84 über die Sorgfaltspflicht und Verantwortlichkeit der Vorstandsmitglieder sinngemäß.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen (24. Dezember 2026), `--gericht Justiz`, nur Rechtssätze: ‚AktG §97‘ sieben Treffer, ‚AktG §98‘ keine, ‚AktG §98a‘ keine, ‚AktG §99‘ zwölf; Themensuche
‚§ 97 AktG UND Aufsichtsrat‘ ohne Rechtssatz, sieben Entscheidungstexte.

* **OGH RS0049403** (2Ob356/74, `ECLI:AT:OGH0002:1975:RS0049403`), zu § 97: »Die Vertretung der Aktiengesellschaft gegenüber Dritten obliegt nur in den im AktG erschöpfend aufgezählten Fällen dem Aufsichtsrat.«
  Entspricht `befugnis97` (`anderer`: nicht nach § 97).
* **OGH RS0049346** (4Ob17/57), zu § 97: »Es genügt, wenn ein Aufsichtsratsmitglied mit Vollmacht der übrigen handelt, um eine Vertretung der Aktiengesellschaft im Sinne des § 97 AktG herzustellen.«
  Vertretung durch den Aufsichtsrat im Einzelnen ist nicht gerechnet.
* **OGH RS0049309** (5Ob306/76, fortgeführt 6Ob142/23k), zu §§ 95 und 99: »Ein Aufsichtsratsmitglied haftet für den Mangel jener Sorgfalt, die man von einem ordentlichen Aufsichtsratmitglied nach der besonderen Lage des Einzelfalles verlangen kann.«
  Deshalb ist der Sorgfaltsbeweis eine Eingabe von `ersatz99`.
* **OGH RS0116173** (1Ob144/01k), zu §§ 95 und 99: »Sorgfaltsanforderungen dürfen nicht überspannt werden«. Nicht gerechnet.
* Die übrigen Treffer zu § 99 (Entscheidung 5Ob306/76 und Folgen zu Sorgfalt, Verjährung und Konkurs) und zu § 97 (Kollektivvertrag, Vorstandsabfertigung, deutsche Entscheidungen) betreffen nicht den gerechneten Gehalt.

## Spannungen

### `befugnis97`: Besondere Vertreter

§ 97 nennt keine besonderen Vertreter; die Bestellung solcher für Ersatzansprüche (§ 134, Paket 5) bleibt hier außer Betracht.

### `ersatz99`: Sinngemäße Geltung des § 84

§ 99 verweist auf § 84. Gerechnet ist der Grundfall (Obliegenheitsverletzung und Sorgfaltsbeweis); die Sonderfälle des § 84 Abs 3 und die Verjährung sind nicht übernommen.

## Befunde

* **Vertreter der Gesellschaft gegen den Vorstand ist der Aufsichtsrat (`vertretung_beispiele97`):** bei Verträgen mit Vorstandsmitgliedern und beschlossenen Prozessen; bei Verdacht gegen eines seiner Mitglieder auch gegen den Willen der Versammlung.
* **Ähnlich wie bei der GmbH (`vertretung_wie_gmbh97`).**
* **Die Vergütung muss zu Aufgaben und Lage passen (`verguetung_beispiele98`);** dem ersten Aufsichtsrat bewilligt sie nur die Hauptversammlung, die über seine Entlastung beschließt.
* **Wer Sorgfalt nicht beweist, ersetzt den Schaden (`haftung_beispiele99`).**

**Annahmen:** (1) Verantwortlichkeit und Angemessenheit sind Wertungen als Eingaben. (2) Bei `ersatz99` sind Schaden und Ursächlichkeit festgestellt.

## Nicht modelliert

* Die Vergütungspolitik und der Vergütungsbericht selbst (§§ 78a bis 78e, Paket 3), die Sonderfälle des § 84 Abs 3 und die Verjährung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 97–99 AktG, OGH RS0049403, RS0049309 | `vertretung_beispiele97`, `vertretung_wie_gmbh97`, `verguetung_beispiele98`, `haftung_beispiele99`

namespace AustrianLawLean.AktG.AufsichtsratVerantwortung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn)
open AustrianLawLean.AktG.EinberufungFristen (seitTag fassungHV2009)

/-- Beginn der gelesenen Fassung des § 98a. -/
def fassung98a : Datum := ⟨2019, 6, 10⟩

/-! ## Vertretung gegenüber dem Vorstand (§ 97) -/

/-- Wofür die Gesellschaft gegenüber den Vorstandsmitgliedern vertreten werden soll. -/
inductive Akt97 where
  | rechtsgeschaeftMitVorstand
  | rechtsstreitGegenVorstand
  | anderer
  deriving DecidableEq, Repr

/-- Was die Hauptversammlung zur Klage beschlossen hat. -/
inductive Beschluss97 where
  | klageBeschlossen
  | klageAbgelehnt
  | keiner
  deriving DecidableEq, Repr

/-- **§ 97:** Ist der Aufsichtsrat befugt, die Gesellschaft zu vertreten? Bei Rechtsgeschäften mit Vorstandsmitgliedern ja (Abs 1); im Rechtsstreit gegen sie,
    wenn die Hauptversammlung ihn beschlossen hat (Abs 1), sonst, wenn die Verantwortlichkeit eines seiner Mitglieder in Frage kommt (Abs 2).
    * @key p97/abs1
    * @key p97/abs2 -/
def befugnis97 (tag : Datum) (a : Akt97) (b : Beschluss97) (verantwortlichkeitEinesMitglieds : Wertung) : Option Ausgang :=
  seitTag fassungHV2009 tag (match a with
    | .rechtsgeschaeftMitVorstand => .besteht
    | .anderer => .nichtGeregelt
    | .rechtsstreitGegenVorstand =>
      match b with
      | .klageBeschlossen => .besteht
      | _ => folgeWenn verantwortlichkeitEinesMitglieds)

/-! ## Vergütung (§§ 98, 98a) -/

/-- **§ 98 Abs 1 Satz 1:** Darf eine Vergütung gewährt werden? Nur eine, die mit den Aufgaben und der Lage der Gesellschaft in Einklang steht.
    * @key p98/abs1/satz1 -/
def verguetungZulaessig98 (tag : Datum) (stehtImEinklang : Wertung) : Option Ausgang :=
  seitTag fassungHV2009 tag (match stehtImEinklang with
    | .ja => .besteht
    | .nein => .ausgeschlossen
    | .offen => .offen)

/-- **§ 98 Abs 1 Satz 2:** Kann die Hauptversammlung die in der Satzung festgesetzte Vergütung mit diesem Abstimmungsergebnis herabsetzen (einfache
    Stimmenmehrheit, `Grundzuege.einfacheMehrheit`)? Für eine nicht in der Satzung festgesetzte Vergütung sagt der Satz nichts.
    * @key p98/abs1/satz2 -/
def herabsetzung98 (tag : Datum) (inSatzungFestgesetzt : Bool) (ja nein : Nat) : Option Ausgang :=
  seitTag fassungHV2009 tag (
    if !inSatzungFestgesetzt then .nichtGeregelt
    else if AustrianLawLean.AktG.Grundzuege.einfacheMehrheit ja nein then .besteht else .ausgeschlossen)

/-- **§ 98 Abs 2:** Kann dem ersten Aufsichtsrat eine Vergütung bewilligt werden? Nur durch die Hauptversammlung und erst in jener, die über seine Entlastung
    beschließt.
    * @key p98/abs2/satz1
    * @key p98/abs2/satz2 -/
def bewilligungErsterAufsichtsrat98 (tag : Datum) (durchHauptversammlung inDerEntlastungsHauptversammlung : Bool) : Option Ausgang :=
  seitTag fassungHV2009 tag (if durchHauptversammlung && inDerEntlastungsHauptversammlung then .besteht else .ausgeschlossen)

/-- **§ 98 Abs 3:** Muss der Vorstand einen Bericht gemäß § 159 Abs 2 Z 3 erstatten und offenlegen? Bei Optionen an Aufsichtsratsmitglieder der Gesellschaft
    oder eines verbundenen Unternehmens, die mit eigenen oder mit Aktien von Dritten (nicht unter § 66) bedient werden.
    * @key p98/abs3 -/
def optionenBericht98 (tag : Datum) (optionenAnAufsichtsratsmitglieder mitEigenenOderDrittaktienBedient : Bool) : Option Ausgang :=
  seitTag fassungHV2009 tag (if optionenAnAufsichtsratsmitglieder && mitEigenenOderDrittaktienBedient then .besteht else .nichtGeregelt)

/-- **§ 98a:** Sind Vergütungspolitik und Vergütungsbericht auch für den Aufsichtsrat zu erstellen (§§ 78a bis 78e sinngemäß)? Bei Börsenotierung.
    * @key p98a/t1 -/
def verguetungspolitikAufsichtsrat98a (tag : Datum) (boersenotiert : Bool) : Option Ausgang :=
  seitTag fassung98a tag (if boersenotiert then .besteht else .nichtGeregelt)

/-! ## Sorgfalt und Haftung (§ 99) -/

/-- **§ 99 mit § 84 Abs 2:** Wie viel vom Schaden (Cent) hat ein Aufsichtsratsmitglied zu ersetzen, das seine Obliegenheiten verletzt hat? Den ganzen, wenn es
    die Sorgfalt nicht beweist (dieselbe Prüfung wie beim Vorstand, `Grundzuege.vorstandHaftet`), sonst nichts. Kausalität und Höhe des Schadens sind Eingaben.
    * @key p99/t1 -/
def ersatz99 (tag : Datum) (obliegenheitVerletzt sorgfaltBewiesen : Bool) (schaden : Nat) : Option Nat :=
  seitTag fassungHV2009 tag (if AustrianLawLean.AktG.Grundzuege.vorstandHaftet obliegenheitVerletzt sorgfaltBewiesen then schaden else 0)

/-! ## Sätze -/

/-- **Vertretung:** Rechtsgeschäfte immer; Rechtsstreit nach Beschluss immer, ohne Beschluss und gegen ihn nur bei Frage nach der Verantwortlichkeit. -/
theorem vertretung_beispiele97 :
    befugnis97 fassungHV2009 .rechtsgeschaeftMitVorstand .keiner .nein = some .besteht ∧
    befugnis97 fassungHV2009 .anderer .klageBeschlossen .ja = some .nichtGeregelt ∧
    befugnis97 fassungHV2009 .rechtsstreitGegenVorstand .klageBeschlossen .nein = some .besteht ∧
    befugnis97 fassungHV2009 .rechtsstreitGegenVorstand .klageAbgelehnt .ja = some .besteht ∧
    befugnis97 fassungHV2009 .rechtsstreitGegenVorstand .keiner .nein = some .nichtGeregelt ∧
    befugnis97 fassungHV2009 .rechtsstreitGegenVorstand .klageAbgelehnt .offen = some .offen ∧
    befugnis97 ⟨2009, 7, 31⟩ .rechtsgeschaeftMitVorstand .keiner .nein = none := by decide

/-- **Gleich wie bei der GmbH:** Ohne besondere Vertreter gibt § 30l Abs 1 und 3 GmbHG (`befugnis30l`) dieselbe Antwort wie § 97 AktG; der Unterschied
    ist der Organtitel (Geschäftsführer statt Vorstand). -/
theorem vertretung_wie_gmbh97 (v : Wertung) :
    befugnis97 fassungHV2009 .rechtsstreitGegenVorstand .klageBeschlossen v
      = some (AustrianLawLean.GmbHG.Aufsichtsrat30k.befugnis30l .rechtsstreitGegenGeschaeftsfuehrer .klageBeschlossen false v) ∧
    befugnis97 fassungHV2009 .rechtsstreitGegenVorstand .klageAbgelehnt v
      = some (AustrianLawLean.GmbHG.Aufsichtsrat30k.befugnis30l .rechtsstreitGegenGeschaeftsfuehrer .klageAbgelehnt false v) ∧
    befugnis97 fassungHV2009 .rechtsgeschaeftMitVorstand .keiner v
      = some (AustrianLawLean.GmbHG.Aufsichtsrat30k.befugnis30l .rechtsgeschaeftMitGeschaeftsfuehrer .keiner false v) := by
  cases v <;> decide

/-- **Vergütung:** angemessen ja, unangemessen nein; Herabsetzung mit Mehrheit, Gleichstand genügt nicht; der erste Aufsichtsrat nur in der Entlastungsversammlung. -/
theorem verguetung_beispiele98 :
    verguetungZulaessig98 fassungHV2009 .ja = some .besteht ∧ verguetungZulaessig98 fassungHV2009 .nein = some .ausgeschlossen ∧
    verguetungZulaessig98 fassungHV2009 .offen = some .offen ∧ verguetungZulaessig98 ⟨2009, 7, 31⟩ .ja = none ∧
    herabsetzung98 fassungHV2009 true 51 49 = some .besteht ∧ herabsetzung98 fassungHV2009 true 50 50 = some .ausgeschlossen ∧
    herabsetzung98 fassungHV2009 false 100 0 = some .nichtGeregelt ∧ herabsetzung98 ⟨2009, 7, 31⟩ true 1 0 = none ∧
    bewilligungErsterAufsichtsrat98 fassungHV2009 true true = some .besteht ∧
    bewilligungErsterAufsichtsrat98 fassungHV2009 true false = some .ausgeschlossen ∧
    bewilligungErsterAufsichtsrat98 fassungHV2009 false true = some .ausgeschlossen ∧
    bewilligungErsterAufsichtsrat98 ⟨2009, 7, 31⟩ true true = none := by decide

/-- **Optionen und Vergütungspolitik.** -/
theorem optionen_beispiele98 :
    optionenBericht98 fassungHV2009 true true = some .besteht ∧ optionenBericht98 fassungHV2009 true false = some .nichtGeregelt ∧
    optionenBericht98 fassungHV2009 false true = some .nichtGeregelt ∧ optionenBericht98 ⟨2009, 7, 31⟩ true true = none ∧
    verguetungspolitikAufsichtsrat98a fassung98a true = some .besteht ∧
    verguetungspolitikAufsichtsrat98a fassung98a false = some .nichtGeregelt ∧
    verguetungspolitikAufsichtsrat98a ⟨2019, 6, 9⟩ true = none := by decide

/-- **Haftung:** ohne Verletzung oder mit Sorgfaltsbeweis nichts, sonst der ganze Schaden. -/
theorem haftung_beispiele99 :
    ersatz99 fassungHV2009 true false 5000000 = some 5000000 ∧ ersatz99 fassungHV2009 true true 5000000 = some 0 ∧
    ersatz99 fassungHV2009 false false 5000000 = some 0 ∧ ersatz99 ⟨2009, 7, 31⟩ true false 1 = none := by decide

/-- **Der Ersatz übersteigt den Schaden nie.** -/
theorem ersatz_hoechstens_schaden99 (t : Datum) (a b : Bool) (s x : Nat) (h : ersatz99 t a b s = some x) : x ≤ s := by
  simp only [ersatz99, seitTag] at h
  split at h
  · exact absurd h (by simp)
  · injection h with h'; split at h' <;> omega

/-- **Erster Tag der Fassung** des § 98a. -/
theorem grenze98a : verguetungspolitikAufsichtsrat98a ⟨2019, 6, 10⟩ true = some .besteht := by decide

end AustrianLawLean.AktG.AufsichtsratVerantwortung

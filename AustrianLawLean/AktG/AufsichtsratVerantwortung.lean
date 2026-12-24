import AustrianLawLean.AktG.EinberufungFristen
import AustrianLawLean.AktG.Grundzuege
import AustrianLawLean.GmbHG.Aufsichtsrat30k

/-!
# Aktiengesellschaft: Vertretung, Vergütung und Haftung des Aufsichtsrats (§§ 97 bis 99 AktG)

Der **Aufsichtsrat** vertritt die Gesellschaft gegenüber den eigenen Vorstandsmitgliedern (sonst vertritt der Vorstand), seine Mitglieder können eine Vergütung
bekommen und haften wie Vorstände für mangelnde Sorgfalt. Die Grundregel zur Haftung (§ 84) steht in `AktG/Grundzuege`, dessen Funktionen hier verwendet werden.

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, AktG (Gesetzesnummer `10002070`): § 97 (`NOR40109234`), § 98 (`NOR40109235`), § 98a (`NOR40216768`), § 99 (`NOR40109236`). §§ 97 bis 99 antworten ab dem 1. August 2009, davor `none`. § 98a (seit 10. Juni 2019, `NOR40216768`) rechnet das Modul nicht.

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

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* `befugnis97`: § 97 nennt keine besonderen Vertreter; die Bestellung solcher für Ersatzansprüche (§ 134, Paket 5) bleibt hier außer Betracht.
* `ersatz99`: § 99 verweist auf § 84 ‚sinngemäß‘. Gerechnet sind der Grundfall, der Ausschluss durch Hauptversammlungsbeschluss und der Gläubigeranspruch; die Verjährung
  nach § 84 Abs 6 und der Verzicht nach Abs 4 sind nicht übernommen. `Grundzuege.vorstandHaftet` rechnet nur § 84 Abs 2 und führt den Ausschluss nach Abs 4 als
  nicht modelliert; der Modul `Grundzuege` bleibt unverändert.

## Befunde

* **Vertreter der Gesellschaft gegen den Vorstand ist der Aufsichtsrat (`vertretung_beispiele97`):** bei Verträgen mit Vorstandsmitgliedern und beschlossenen Prozessen; bei Verdacht gegen eines seiner Mitglieder auch gegen den Willen der Versammlung.
* **Ähnlich wie bei der GmbH (`vertretung_wie_gmbh97`).**
* **Die Vergütung muss zu Aufgaben und Lage passen (`verguetung_beispiele98`);** dem ersten Aufsichtsrat kann sie erst ab der Hauptversammlung bewilligt werden, die über seine Entlastung beschließt.
* **Wer Sorgfalt nicht beweist, ersetzt den Schaden, außer die Hauptversammlung hat die Handlung gesetzmäßig beschlossen (`haftung_beispiele99`).** Gläubiger bekommen nur den Ausfall (`glaeubiger_beispiele99`).

**Annahmen:** (1) Verantwortlichkeit, Angemessenheit, Sorgfalt und die Gesetzmäßigkeit eines Beschlusses sind Wertungen als Eingaben. (2) Bei `ersatz99` sind Schaden und Ursächlichkeit festgestellt.

## Nicht modelliert

* Die Fälle des § 84 Abs 3 im Einzelnen (Eingabe `fallDesAbs3`), die Ausübung des Gläubigerrechts in der Insolvenz und die Verjährung.
* @nicht-modelliert p98a/t1: Verweist für die Vergütungspolitik und den Vergütungsbericht des Aufsichtsrats auf §§ 78a bis 78e sinngemäß (Paket 3); hier ohne eigene Rechnung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 97–99 AktG, OGH RS0049403, RS0049309 | `vertretung_beispiele97`, `vertretung_wie_gmbh97`, `verguetung_beispiele98`, `haftung_beispiele99`, `glaeubiger_beispiele99`

namespace AustrianLawLean.AktG.AufsichtsratVerantwortung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn)
open AustrianLawLean.AktG.EinberufungFristen (seitTag fassungHV2009)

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

/-! ## Vergütung (§ 98) -/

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

/-- Wann die Vergütung des ersten Aufsichtsrats bewilligt wird, gemessen an der Versammlung, die über seine Entlastung beschließt. -/
inductive Zeitlage98 where
  | vorDerEntlastungsHauptversammlung
  | inDerEntlastungsHauptversammlung
  | inSpaetererHauptversammlung
  deriving DecidableEq, Repr

/-- **§ 98 Abs 2:** Kann dem ersten Aufsichtsrat eine Vergütung bewilligt werden? Nur durch die Hauptversammlung und frühestens in jener, die über seine
    Entlastung beschließt (‚erst‘): vorher nicht, in dieser und in jeder späteren Versammlung ja.
    * @key p98/abs2/satz1
    * @key p98/abs2/satz2 -/
def bewilligungErsterAufsichtsrat98 (tag : Datum) (durchHauptversammlung : Bool) (zeit : Zeitlage98) : Option Ausgang :=
  seitTag fassungHV2009 tag (
    if durchHauptversammlung && zeit != .vorDerEntlastungsHauptversammlung then .besteht else .ausgeschlossen)

/-- **§ 98 Abs 3:** Muss der Vorstand einen Bericht gemäß § 159 Abs 2 Z 3 erstatten und offenlegen? Bei Optionen an Aufsichtsratsmitglieder der Gesellschaft
    oder eines verbundenen Unternehmens, die mit eigenen oder mit Aktien von Dritten (nicht unter § 66) bedient werden.
    * @key p98/abs3 -/
def optionenBericht98 (tag : Datum) (optionenAnAufsichtsratsmitglieder mitEigenenOderDrittaktienBedient : Bool) : Option Ausgang :=
  seitTag fassungHV2009 tag (if optionenAnAufsichtsratsmitglieder && mitEigenenOderDrittaktienBedient then .besteht else .nichtGeregelt)

/-! ## Sorgfalt und Haftung (§ 99) -/

/-- Ergebnis einer Ersatzberechnung: ein Betrag in Cent oder offen. -/
inductive Ersatz99 where
  | betrag (cent : Nat)
  | offen
  deriving DecidableEq, Repr

/-- **§ 99 mit § 84 Abs 2 und Abs 4 Satz 1 und 2:** Wie viel vom Schaden (Cent) hat ein Aufsichtsratsmitglied der Gesellschaft zu ersetzen? Nichts, wenn es keine
    Obliegenheit verletzt hat, wenn es die Sorgfalt beweist oder wenn die Handlung auf einem gesetzmäßigen Beschluss der Hauptversammlung beruht; sonst den ganzen.
    Ob Sorgfalt und Gesetzmäßigkeit vorliegen, ist eine Wertung. Die Billigung durch den Aufsichtsrat schließt nach Satz 2 nicht aus und ist darum keine Eingabe.
    Kausalität und Höhe des Schadens sind Eingaben.
    * @key p99/t1 -/
def ersatz99 (tag : Datum) (obliegenheitVerletzt : Bool) (sorgfaltBewiesen beruhtAufGesetzmaessigemBeschluss : Wertung) (schaden : Nat) : Option Ersatz99 :=
  seitTag fassungHV2009 tag (
    if !obliegenheitVerletzt then .betrag 0
    else match Wertung.oder sorgfaltBewiesen beruhtAufGesetzmaessigemBeschluss with
      | .ja => .betrag 0
      | .nein => .betrag schaden
      | .offen => .offen)

/-- **§ 99 mit § 84 Abs 5:** Wie viel (Cent) kann ein Gläubiger der Gesellschaft selbst vom Aufsichtsratsmitglied verlangen? Nur soweit er von der Gesellschaft
    keine Befriedigung erlangen kann (höchstens Forderung und Schaden); außerhalb der Fälle des § 84 Abs 3 nur bei grober Verletzung der Sorgfalt; der Gegenbeweis
    nach § 84 Abs 2 gilt sinngemäß. Ein Verzicht, Vergleich, Hauptversammlungsbeschluss oder eine Billigung wirken gegenüber Gläubigern nicht und sind darum keine
    Eingabe.
    * @key p99/t1 -/
def glaeubigerAnspruch99 (tag : Datum) (obliegenheitVerletzt : Bool) (sorgfaltBewiesen : Wertung) (fallDesAbs3 : Bool) (groebliche : Wertung)
    (schaden forderung vonGesellschaftErlangbar : Nat) : Option Ersatz99 :=
  seitTag fassungHV2009 tag (
    if !obliegenheitVerletzt || sorgfaltBewiesen == .ja then .betrag 0
    else match Wertung.und (match sorgfaltBewiesen with | .nein => .ja | _ => .offen) (if fallDesAbs3 then .ja else groebliche) with
      | .ja => .betrag (min schaden (forderung - vonGesellschaftErlangbar))
      | .nein => .betrag 0
      | .offen => .offen)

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

/-- **Vergütung:** angemessen ja, unangemessen nein; Herabsetzung mit Mehrheit, Gleichstand genügt nicht; der erste Aufsichtsrat nur durch die Hauptversammlung, ab der
    Entlastungsversammlung. -/
theorem verguetung_beispiele98 :
    verguetungZulaessig98 fassungHV2009 .ja = some .besteht ∧ verguetungZulaessig98 fassungHV2009 .nein = some .ausgeschlossen ∧
    verguetungZulaessig98 fassungHV2009 .offen = some .offen ∧ verguetungZulaessig98 ⟨2009, 7, 31⟩ .ja = none ∧
    herabsetzung98 fassungHV2009 true 51 49 = some .besteht ∧ herabsetzung98 fassungHV2009 true 50 50 = some .ausgeschlossen ∧
    herabsetzung98 fassungHV2009 false 100 0 = some .nichtGeregelt ∧ herabsetzung98 ⟨2009, 7, 31⟩ true 1 0 = none ∧
    bewilligungErsterAufsichtsrat98 fassungHV2009 true .inDerEntlastungsHauptversammlung = some .besteht ∧
    bewilligungErsterAufsichtsrat98 fassungHV2009 true .inSpaetererHauptversammlung = some .besteht ∧
    bewilligungErsterAufsichtsrat98 fassungHV2009 true .vorDerEntlastungsHauptversammlung = some .ausgeschlossen ∧
    bewilligungErsterAufsichtsrat98 fassungHV2009 false .inDerEntlastungsHauptversammlung = some .ausgeschlossen ∧
    bewilligungErsterAufsichtsrat98 ⟨2009, 7, 31⟩ true .inDerEntlastungsHauptversammlung = none := by decide

/-- **Optionen.** -/
theorem optionen_beispiele98 :
    optionenBericht98 fassungHV2009 true true = some .besteht ∧ optionenBericht98 fassungHV2009 true false = some .nichtGeregelt ∧
    optionenBericht98 fassungHV2009 false true = some .nichtGeregelt ∧ optionenBericht98 ⟨2009, 7, 31⟩ true true = none := by decide

/-- **Haftung gegenüber der Gesellschaft:** ohne Verletzung, mit Sorgfaltsbeweis oder auf gesetzmäßigen Beschluss nichts, sonst der ganze Schaden; offene
    Wertungen lassen den Betrag offen. -/
theorem haftung_beispiele99 :
    ersatz99 fassungHV2009 true .nein .nein 5000000 = some (.betrag 5000000) ∧ ersatz99 fassungHV2009 true .ja .nein 5000000 = some (.betrag 0) ∧
    ersatz99 fassungHV2009 true .nein .ja 5000000 = some (.betrag 0) ∧ ersatz99 fassungHV2009 true .offen .ja 5000000 = some (.betrag 0) ∧
    ersatz99 fassungHV2009 true .offen .nein 5000000 = some .offen ∧ ersatz99 fassungHV2009 true .nein .offen 5000000 = some .offen ∧
    ersatz99 fassungHV2009 false .nein .nein 5000000 = some (.betrag 0) ∧ ersatz99 ⟨2009, 7, 31⟩ true .nein .nein 1 = none := by decide

/-- **Gläubiger:** nur der Ausfall, außerhalb des § 84 Abs 3 nur bei grober Verletzung; beim Sorgfaltsbeweis nichts. -/
theorem glaeubiger_beispiele99 :
    glaeubigerAnspruch99 fassungHV2009 true .nein false .ja 5000000 8000000 3000000 = some (.betrag 5000000) ∧
    glaeubigerAnspruch99 fassungHV2009 true .nein true .nein 9000000 8000000 3000000 = some (.betrag 5000000) ∧
    glaeubigerAnspruch99 fassungHV2009 true .nein false .nein 5000000 8000000 3000000 = some (.betrag 0) ∧
    glaeubigerAnspruch99 fassungHV2009 true .nein false .offen 5000000 8000000 3000000 = some .offen ∧
    glaeubigerAnspruch99 fassungHV2009 true .offen true .nein 5000000 8000000 3000000 = some .offen ∧
    glaeubigerAnspruch99 fassungHV2009 true .ja true .ja 5000000 8000000 3000000 = some (.betrag 0) ∧
    glaeubigerAnspruch99 fassungHV2009 false .nein true .ja 5000000 8000000 3000000 = some (.betrag 0) ∧
    glaeubigerAnspruch99 ⟨2009, 7, 31⟩ true .nein true .ja 1 1 0 = none := by decide

/-- **Der Ersatz übersteigt den Schaden nie.** -/
theorem ersatz_hoechstens_schaden99 (t : Datum) (a : Bool) (b c : Wertung) (s x : Nat) (h : ersatz99 t a b c s = some (.betrag x)) : x ≤ s := by
  simp only [ersatz99, seitTag] at h
  split at h
  · exact absurd h (by simp)
  · injection h with h'; split at h'
    · injection h' with h''; omega
    · split at h'
      · injection h' with h''; omega
      · injection h' with h''; omega
      · exact absurd h' (by simp)

end AustrianLawLean.AktG.AufsichtsratVerantwortung

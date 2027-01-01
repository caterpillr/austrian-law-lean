import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.TirLDHG.Gleichbehandlung

/-!
# Tiroler Lehrer-Diensthoheitsgesetz 2014: Landesarbeitsinspektor, Sicherheitsvertrauenspersonen, Erst-Helfer

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Lehrer-Diensthoheitsgesetz 2014, Tiroler (Gesetzesnummer 20000562), geltende Fassung am 30. Dezember 2026 (Text aus dem
Zwischenspeicher des Projekts). § 29 `LTI40036454` (seit 1. 1. 2015), § 30 `LTI40041352`, § 31 `LTI40041353`, § 32 `LTI40041354`
(alle seit 1. 1. 2019).

## Geltungsbeginn

* **§ 29:** seit 1. Jänner 2015 ohne spätere Fassung im RIS.
* **§ 30:** Die Fassung 2015 bis 2018 (`LTI40036455`, gelesen) nennt als bestellende Stelle die Landesregierung statt der Bildungsdirektion;
  sonst ist der Wortlaut gleich. `bestellendeStelle` unterscheidet das.
* **§§ 31, 32:** Die Fassungen 2015 bis 2018 (`LTI40036456`, `LTI40036457`, gelesen) nennen ebenso die Landesregierung; sonst sind sie gleich.
  `bestellendeStelle` gilt deshalb auch für §§ 31 und 32.

## Zitate

* **§ 29 Abs 3:** „Der Landesarbeitsinspektor wird von der Landesregierung auf die Dauer von fünf Jahren bestellt.“ „… dürfen nur Bedienstete
  des Amtes der Landesregierung bestellt werden, die über besondere Kenntnisse auf dem Gebiet des Arbeitnehmer- bzw. des Bedienstetenschutzes
  verfügen und über die innerhalb der letzten drei Jahre keine Disziplinarstrafe verhängt worden ist. Die Bestellung bedarf der Zustimmung der
  betreffenden Person.“
* **§ 30 Abs 1:** „Für jede allgemein bildende Pflichtschule und für jede Berufsschule ist ein Lehrer als Sicherheitsvertrauensperson zu
  bestellen.“
* **§ 30 Abs 3 lit e:** „im Fall der Verhinderung über einen Zeitraum von mehr als acht Wochen.“
* **§ 30 Abs 4:** „Die Abberufung nach Abs. 3 lit. a darf nur auf begründetes Verlangen des zuständigen Organes der Personalvertretung
  erfolgen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Die Lesarten

* **Lesart gemeinsame Vertrauensperson:** ‚kann für mehrere allgemein bildende Pflichtschulen sowie für mehrere Berufsschulen jeweils eine
  gemeinsame Sicherheitsvertrauensperson bestellt werden‘ wird so gelesen, dass Pflichtschulen und Berufsschulen nicht gemischt werden
  (‚jeweils‘). Die Ausnahme setzt die Zweckmäßigkeit und die ungefährdete Aufgabenerfüllung voraus; beide sind Wertungen.
* **Lesart Vorschlag bei gemeinsamer Vertrauensperson:** Den Vorschlag erstattet der Leiter der Schule mit den meisten Lehrern. Haben zwei
  Schulen gleich viele, sagt das Gesetz nichts.
* **Lesart Verhinderung:** ‚Mehr als acht Wochen‘ heißt mehr als 56 Tage. Der Tag des Beginns zählt mit, sodass eine Verhinderung vom
  1. bis zum 56. Tag genau acht Wochen dauert.
* **Lesart Arbeitsinspektor:** § 29 Abs 6 verweist für das Ruhen und Enden ‚sinngemäß‘ auf § 28 Abs 1 und 2 lit a bis d; dazu kommt das
  Ausscheiden aus dem Dienststand des Amtes der Landesregierung.

## Befunde

* **Die Funktion endet nach acht Wochen Verhinderung ohne weiteren Akt** (`sicherheitsperson_endet_verhinderung`), die Abberufung dagegen
  braucht ein begründetes Verlangen der Personalvertretung.
* **Die Versetzung beendet die Funktion nicht, wenn die neue Schule zum gemeinsamen Bereich gehört.**

## Rechtsprechung

Suche im RIS am 31. 12. 2026 (VwGH, LVwG, VfGH): Die Normsuche ‚LDHG Tir 2014‘ hat keinen Treffer. In den Entscheidungstexten nennt eine
Entscheidung des LVwG Tirol (LVwG-2017/37/2119-10) das Gesetz, zu § 2. Zum Vorgänger ‚LDHG Tir 1998‘ führt die Normsuche des VwGH zwei
Rechtssätze zu dessen §§ 2 und 10. Unter diesen Suchen keine Rechtsprechung zu §§ 29 bis 32 des geltenden Gesetzes, soweit die Funktionen hier rechnen.

## Nicht modelliert

* **§ 29 Abs 1 Satz 2, Abs 2, 4, 5, 7:** Aufgaben und Befugnisse nach Bundesdienstrecht, Leitung, Stellvertreter, Kanzlei.
* **§ 31, § 32:** Nur die Bestellung durch die Bildungsdirektion auf Vorschlag des Schulleiters (`bestelltMitVorschlag`); welche
  Vertrauenspersonen und Erst-Helfer nötig sind, bestimmt das Bundesdienstrecht.
-/

-- Modultabelle: §§ 29 bis 32 Lehrer-Diensthoheitsgesetz 2014 (Tirol): Landesarbeitsinspektor, Sicherheitsvertrauensperson, Erst-Helfer | `gemeinsamePerson_verlangt_beides`

namespace AustrianLawLean.TirLDHG

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- § 29 Abs 3: Eignung zur Bestellung als Landesarbeitsinspektor (auch Stellvertreter, Abs 4). `ja` nur, wenn die Person Bedienstete des
    Amtes ist, die besonderen Kenntnisse hat, keine Disziplinarstrafe in den letzten drei Jahren hat und zustimmt; die Voraussetzungen sind
    notwendig, deshalb bleibt es auch dann `offen` (die Landesregierung bestellt).
    @key 20000562/p29@LTI40036454/abs3 -/
def inspektorBestellbar (bediensteterDesAmtes besondereKenntnisse zugestimmt : Bool) (strafe : Option Datum) (am : Datum) : Wertung :=
  if !(bediensteterDesAmtes && besondereKenntnisse && zugestimmt) then .nein
  else
    match strafe with
    | none => .offen
    | some s => AustrianLawLean.LehrerDiensthoheit.Sperren.strafSperreWertung geltungsbeginnGesetz s am

/-- Ausgewiesen: Ohne Zustimmung oder mit einer Strafe von vor zwei Jahren `nein`; vier Jahre nach der Strafe `offen`. -/
example : inspektorBestellbar true true false none ⟨2026, 1, 1⟩ = .nein ∧
    inspektorBestellbar true true true (some ⟨2024, 1, 1⟩) ⟨2026, 1, 1⟩ = .nein ∧
    inspektorBestellbar true true true (some ⟨2022, 1, 1⟩) ⟨2026, 1, 1⟩ = .offen ∧
    inspektorBestellbar true true true none ⟨2026, 1, 1⟩ = .offen := by decide

/-- § 29 Abs 3 Satz 1: fünf Jahre Bestellungsdauer; erster Tag danach. Er bleibt bis zur Neubestellung im Amt (Abs 5), das rechnet die
    Funktion nicht.
    @key 20000562/p29@LTI40036454/abs3/satz1 -/
def inspektorPeriodeAblauf (beginn : Datum) : Datum := Datum.plusMonate beginn 60

/-- Ausgewiesen: Bestellt ab 1. Juli 2026: erster Tag danach 1. Juli 2031. -/
example : inspektorPeriodeAblauf ⟨2026, 7, 1⟩ = ⟨2031, 7, 1⟩ := by decide

/-- § 29 Abs 6 Satz 1 und 2: Endet die Funktion des Landesarbeitsinspektors? § 28 Abs 2 lit a bis d sinngemäß und zusätzlich das Ausscheiden
    aus dem Dienststand des Amtes der Landesregierung; lit e (Kontaktpersonen) gilt nicht. Das Ruhen (§ 28 Abs 1 sinngemäß) rechnet `ruhtGbk`.
    @key 20000562/p29@LTI40036454/abs6/satz1-2 -/
def endetInspektor (t : EndeGbk) (ausDemDienststandDesAmtes : Bool) : Bool :=
  endetGbk .stellvertretung t || ausDemDienststandDesAmtes

/-- Ausgewiesen: Der Wechsel aus dem Amt beendet die Funktion, das Ausscheiden aus dem Personalstand einer Dienststelle allein nicht. -/
example : endetInspektor ⟨false, false, false, false, false⟩ true = true ∧ endetInspektor ⟨false, false, false, false, true⟩ false = false :=
  ⟨rfl, rfl⟩

/-- § 30 Abs 1 Satz 2: Darf eine gemeinsame Sicherheitsvertrauensperson für die Schulen bestellt werden? `arten` sind die Schularten der
    Schulen. Nur Pflichtschulen oder nur Berufsschulen, beides als Wertungen: zweckmäßig (Art, Größe, örtliche Lage) und Aufgabenerfüllung
    nicht gefährdet. `nein`, wenn weniger als zwei Schulen, gemischte Arten, oder eine Voraussetzung fehlt. Nur landwirtschaftliche Schulen erfasst § 30 nicht (§ 31
    verweist auf das Bundesdienstrecht): `offen`.
    @key 20000562/p30@LTI40041352/abs1/satz2 -/
def gemeinsamePerson (arten : List Schulart) (zweckmaessig nichtGefaehrdet : Wertung) : Wertung :=
  let pflicht := arten.all (fun a => a == .volksschule || a == .sonstigePflichtschule)
  let beruf := arten.all (fun a => a == .berufsschule)
  if !arten.isEmpty && arten.all (fun a => a == .landwirtschaftlich) then .offen
  else if arten.length < 2 || !(pflicht || beruf) then .nein
  else zweckmaessig.und nichtGefaehrdet

/-- Ausgewiesen: Zwei Volksschulen mit beidem festgestellt `ja`; Volksschule und Berufsschule nie; eine Schule nie. -/
example : gemeinsamePerson [.volksschule, .sonstigePflichtschule] .ja .ja = .ja ∧ gemeinsamePerson [.volksschule, .berufsschule] .ja .ja = .nein ∧
    gemeinsamePerson [.berufsschule] .ja .ja = .nein ∧ gemeinsamePerson [.berufsschule, .berufsschule] .ja .offen = .offen ∧
    gemeinsamePerson [.landwirtschaftlich, .landwirtschaftlich] .ja .ja = .offen := by decide

/-- Zweckmäßigkeit allein genügt nicht: Ist eine der beiden Wertungen `nein`, ist die gemeinsame Bestellung nie `ja`. -/
theorem gemeinsamePerson_verlangt_beides (arten : List Schulart) (z g : Wertung) (h : gemeinsamePerson arten z g = .ja) : z = .ja ∧ g = .ja := by
  unfold gemeinsamePerson at h
  simp only at h
  split at h
  · cases h
  split at h
  · cases h
  · cases z <;> cases g <;> first | exact ⟨rfl, rfl⟩ | exact absurd h (by decide)

/-- Ausgewiesen: Der Satz am Beispiel zweier Berufsschulen. -/
example : (Wertung.ja = .ja ∧ Wertung.ja = .ja) :=
  gemeinsamePerson_verlangt_beides [.berufsschule, .berufsschule] .ja .ja (by decide)

/-- § 30 Abs 2 Satz 3: Welche Schule erstattet den Vorschlag bei gemeinsamer Person? Die mit den meisten Lehrern (`lehrer` je Schule);
    `none`, wenn keine Schule eindeutig die meisten hat oder die Liste leer ist. Ergebnis ist die Position in der Liste.
    @key 20000562/p30@LTI40041352/abs2/satz3 -/
def vorschlagendeSchule (lehrer : List Nat) : Option Nat :=
  let m := lehrer.foldl max 0
  if (lehrer.filter (fun n => n == m)).length == 1 then lehrer.findIdx? (fun n => n == m) else none

/-- Ausgewiesen: Die Schule mit 30 Lehrern; bei Gleichstand keine. -/
example : vorschlagendeSchule [12, 30, 8] = some 1 ∧ vorschlagendeSchule [30, 30] = none ∧ vorschlagendeSchule [] = none := by decide

/-- § 30 Abs 2 Satz 1 und § 31, § 32: Wer bestellt? Die Bildungsdirektion, für § 30 bis 2018 die Landesregierung. -/
inductive Stelle where
  | landesregierung
  | bildungsdirektion
  deriving DecidableEq, Repr

/-- § 30 Abs 2 Satz 1: bestellende Stelle für die Sicherheitsvertrauensperson am Tag `am`; vor dem 1. Jänner 2015 `none`.
    @key 20000562/p30@LTI40041352/abs2/satz1 @key 20000562/p30@LTI40041352/abs4/satz2 -/
def bestellendeStelle (am : Datum) : Option Stelle :=
  if Datum.lt am geltungsbeginnGesetz then none
  else if Datum.lt am ⟨2019, 1, 1⟩ then some .landesregierung
  else some .bildungsdirektion

/-- Ausgewiesen: Der Wechsel am 1. Jänner 2019. -/
example : bestellendeStelle ⟨2018, 12, 31⟩ = some .landesregierung ∧ bestellendeStelle ⟨2019, 1, 1⟩ = some .bildungsdirektion := by decide

/-- § 30 Abs 2 Satz 2 und 4, § 31 Satz 2, § 32 Satz 2: Die Bestellung braucht den Vorschlag des Schulleiters; bei § 30 ist die
    Personalvertretung vorher zu hören. Fehlt etwas, `nein`, sonst `offen`.
    @key 20000562/p30@LTI40041352/abs2/satz2 @key 20000562/p30@LTI40041352/abs2/satz4 @key 20000562/p31@LTI40041353/t1 @key 20000562/p32@LTI40041354/t1 -/
def bestelltMitVorschlag (vorschlagSchulleiter : Bool) (personalvertretungGehoert : Option Bool) : Wertung :=
  if !vorschlagSchulleiter || personalvertretungGehoert == some false then .nein else .offen

/-- Ausgewiesen: Ohne Vorschlag oder ohne Anhörung `nein`; bei Erst-Helfern gibt es keine Anhörung (`none`). -/
example : bestelltMitVorschlag false none = .nein ∧ bestelltMitVorschlag true (some false) = .nein ∧ bestelltMitVorschlag true none = .offen := by
  decide

/-- Gründe nach § 30 Abs 3. -/
structure EndeSvp where
  /-- Lit a: Abberufung; ob sie auf begründetes Verlangen der Personalvertretung erfolgte, steht in `aufVerlangen` (Abs 4). -/
  abberufen : Bool
  /-- Abs 4 Satz 3: begründetes Verlangen des zuständigen Organes. -/
  aufVerlangen : Bool
  /-- Lit b: Ausscheiden aus dem Dienststand oder Ende des Dienstverhältnisses. -/
  ausgeschieden : Bool
  /-- Lit c: Verzicht. -/
  verzicht : Bool
  /-- Lit d: Versetzung an eine andere Schule. -/
  versetzt : Bool
  /-- Lit d zweiter Halbsatz: Die neue Schule gehört zu denen, für die die Person gemeinsam bestellt ist. -/
  neueSchuleImBereich : Bool
  /-- Lit e: Tage der Verhinderung am Stück. -/
  tageVerhindert : Nat

/-- § 30 Abs 3: Endet die Funktion der Sicherheitsvertrauensperson? Die Abberufung wirkt nur auf begründetes Verlangen der Personalvertretung.
    @key 20000562/p30@LTI40041352/abs3 @key 20000562/p30@LTI40041352/abs4/satz3 -/
def endetSvp (t : EndeSvp) : Bool :=
  (t.abberufen && t.aufVerlangen) || t.ausgeschieden || t.verzicht || (t.versetzt && !t.neueSchuleImBereich) || decide (56 < t.tageVerhindert)

/-- Ausgewiesen (entfaltet die Definition): Eine Verhinderung von mehr als acht Wochen nach § 30 beendet die Funktion, gleich was sonst gilt. -/
theorem sicherheitsperson_endet_verhinderung (t : EndeSvp) (h : 56 < t.tageVerhindert) : endetSvp t = true := by
  unfold endetSvp
  simp [h]

/-- Ausgewiesen: 57 Tage Verhinderung. -/
example : endetSvp ⟨false, false, false, false, false, false, 57⟩ = true := sicherheitsperson_endet_verhinderung _ (by decide)

/-- Ausgewiesen: 56 Tage nicht; eine Abberufung ohne Verlangen nicht; Versetzung in den gemeinsamen Bereich nicht, an eine andere Schule schon. -/
example : endetSvp ⟨false, false, false, false, false, false, 56⟩ = false ∧ endetSvp ⟨true, false, false, false, false, false, 0⟩ = false ∧
    endetSvp ⟨true, true, false, false, false, false, 0⟩ = true ∧ endetSvp ⟨false, false, false, false, true, true, 0⟩ = false ∧
    endetSvp ⟨false, false, false, false, true, false, 0⟩ = true := by decide

/-! Stellen ohne eigenes Modell:

@nicht-modelliert 20000562/p29@LTI40036454/abs1-2: Einrichtung, Aufgaben nach Bundesdienstrecht und Leitung des Landesarbeitsinspektorats.
@nicht-modelliert 20000562/p29@LTI40036454/abs4: Stellvertreter in gleicher Weise; die Eignung steht in `inspektorBestellbar`.
@nicht-modelliert 20000562/p29@LTI40036454/abs5: Verbleib im Amt und Wiederbestellung.
@nicht-modelliert 20000562/p29@LTI40036454/abs6/satz3: Pflicht zur Neubestellung nach Abs 3 oder 4.
@nicht-modelliert 20000562/p29@LTI40036454/abs7: Kanzleigeschäfte.
@nicht-modelliert 20000562/p30@LTI40041352/abs1/satz1: Pflicht zur Bestellung je Schule; die Ausnahme steht in `gemeinsamePerson`.
@nicht-modelliert 20000562/p30@LTI40041352/abs4/satz1: Pflicht zur Nachbestellung in den Fällen des Abs 3.
-/

end AustrianLawLean.TirLDHG

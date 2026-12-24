import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Tiroler Straßengesetz: Ablagerungen, Bäume und Arbeiten neben der Straße (§§ 50, 51)

Fassung: RIS, Landesrecht Tirol, Stichtag 24. Dezember 2026 (CC BY 4.0), Gesetzesnummer 20000250. Geltende Dokumente: § 50 `LTI40019103`,
§ 51 `LTI40019104` (gültig ab 1. 4. 1989, LGBl. Nr. 13/1989).
Zitate (RIS, Landesrecht Tirol, Gesetzesnummer 20000250):
* **§ 50 Abs 1:** „Auf Grundstücken an Straßen dürfen innerhalb von 5 m von der Bezugslinie nach § 49 Abs. 3 Gegenstände und Material nur so gelagert werden, daß hiedurch das Schutzinteresse der Straße nach § 2 Abs. 9 lit. a nicht beeinträchtigt wird.“
* **§ 50 Abs 3:** „Die Behörde hat auf Antrag des Straßenverwalters dem Eigentümer eines Grundstückes, auf dem sich innerhalb von 5 m von der Bezugslinie nach § 49 Abs. 3 Bäume, Sträucher und sonstige Pflanzen befinden, aufzutragen, diese zurückzuschneiden oder zu beseitigen, soweit das Schutzinteresse der Straße nach § 2 Abs. 9 lit. a dies erfordert.“
* **§ 51 Abs 1:** „Die beabsichtigte Durchführung von Arbeiten neben einer Straße, die die Schutzinteressen der Straße nach § 2 Abs. 9 lit. a oder b beeinträchtigen können, wie die Fällung und Bringung von Bäumen, Sprengarbeiten, Grabungs- und Bohrarbeiten und dergleichen, und die keiner straßenpolizeilichen Bewilligung bedürfen, ist dem Straßenverwalter mindestens zwei Wochen vorher schriftlich anzuzeigen.“
* **§ 51 Abs 2 lit b:** „die Durchführung der beabsichtigten Arbeiten zu untersagen, wenn sie mit den Schutzinteressen der Straße nach § 2 Abs. 9 lit. a und b nicht vereinbar sind.“

Keine Rechtsauskunft. Siehe README.

## Rechtsprechung

VwGH-Rechtssätze, RIS-Normsuche vom 24. 12. 2026 (`LStG Tir`): § 50 47 Treffer (1966 bis 1990; die sechs jüngsten Dateien gesehen), § 51 5 Treffer. Soweit zugeordnet, ergingen sie zum Tiroler Straßengesetz 1951
(Trasse, Bebauungsplan, Enteignung), dessen §§ 50 und 51 einen anderen Inhalt hatten. Zu den modellierten §§ 50 und 51 ist kein Rechtssatz gefunden. OGH, VfGH und Entscheidungstexte nicht abgefragt.

## Geltungsbeginn

§§ 50 und 51 gelten seit der Stammfassung am 1. 4. 1989; das RIS führt keine frühere Fassung. Der Begriff der Schutzinteressen (§ 2 Abs 9)
hat eine jüngere Fassung; die Wertung ist ohnehin Eingabe. Für einen Beginn vor dem 1. 4. 1989 sagen die Funktionen mit Stichtag `none`.
Die Fristrechnung (`anzeigeRechtzeitig`) zählt Tage ab dem Jahr 2000.

## Befunde

* **Die Anzeige muss zwei Wochen vor Arbeitsbeginn da sein (`anzeige_zu_spaet`); fällt der letzte Tag auf einen Sonntag oder Feiertag, ist der Werktag davor die strengere Lesart, dazwischen antwortet das Modell `offen`.**
* **Fehlt bei möglicher Beeinträchtigung die erforderliche Bewilligung oder die ordnungsgemäße Anzeige, ist die Fortsetzung auf Antrag zu untersagen (`ohne_bewilligung_und_anzeige`).**

## Nicht modelliert

* § 50 Abs 2 Satz 2 (Gefahr im Verzug), § 51 Abs 2 lit a (Auflagen), Abs 3 Satz 2 (Einstellung durch Zwangsgewalt).
* § 52 bis § 57 (Wasserableitungen, Anliegerpflichten, Schutzanlagen, Beiträge, Maut) und § 58 (Vorarbeiten auf fremden Grundstücken).
-/

-- Modultabelle: §§ 50, 51 Tiroler Straßengesetz (Ablagerungen und Bäume bis 5 m, Anzeige von Arbeiten zwei Wochen vorher, Untersagung) | `anzeige_zu_spaet`, `ohne_bewilligung_und_anzeige`, `ausserhalb_fuenf_meter`

namespace AustrianLawLean.TirStrG.Anrainer

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Regel Ende vorangehenderWerktag)

/-- Ab diesem Tag gilt die modellierte Fassung (1. 4. 1989, siehe `## Geltungsbeginn`). -/
def giltAb : Datum := ⟨1989, 4, 1⟩

/-- **§ 50 Abs 1 und 2 Satz 1**: Ein Auftrag zur Änderung oder Beseitigung einer Ablagerung innerhalb von 500 cm der Bezugslinie ist
    möglich, soweit das Schutzinteresse (§ 2 Abs 9 lit a) ihn erfordert, auf Antrag des Straßenverwalters. „innerhalb von 5 m“ schließt
    500 cm ein (**Lesart**). `ja`: die Behörde hat ihn aufzutragen.
    @key 20000250/p50/abs1
    @key 20000250/p50/abs2 -/
def ablagerungAuftrag (antrag : Bool) (abstandCm : Nat) (erfordertSchutz : Wertung) : Wertung :=
  if antrag && decide (abstandCm ≤ 500) then erfordertSchutz else .nein

/-- **§ 50 Abs 3**: Dasselbe für Bäume, Sträucher und sonstige Pflanzen (zurückschneiden oder beseitigen).
    @key 20000250/p50/abs3 -/
def pflanzenAuftrag (antrag : Bool) (abstandCm : Nat) (erfordertSchutz : Wertung) : Wertung :=
  if antrag && decide (abstandCm ≤ 500) then erfordertSchutz else .nein

/-- **§ 51 Abs 1**: Muss die Arbeit angezeigt werden? Nur, wenn sie die Schutzinteressen beeinträchtigen kann (`kannBeeintraechtigen`)
    und keiner straßenpolizeilichen Bewilligung bedarf.
    @key 20000250/p51/abs1 -/
def anzeigePflichtig (bedarfStvoBewilligung : Bool) (kannBeeintraechtigen : Wertung) : Wertung :=
  if bedarfStvoBewilligung then .nein else kannBeeintraechtigen

/-- **§ 51 Abs 1, Frist**: Rechtzeitig ist die schriftliche Anzeige, die mindestens 14 Tage vor dem Beginn (`beginn`) beim
    Straßenverwalter ist. Der späteste rechnerische Tag ist `beginn - 14`; ist er ein Sonntag oder Feiertag (der Samstag zählt nicht dazu), ist offen, ob die Anzeige schon am
    vorangehenden Werktag vorliegen muss (Rückwärtsfrist, § 903 Satz 3 ABGB spiegelbildlich, **Lesart**). `nein` bei mündlicher
    Anzeige. `none` für einen Beginn vor dem Geltungsbeginn der Fassung und für Tage vor 2000 (die Tageszählung beginnt dort).
    @key 20000250/p51/abs1 -/
def anzeigeRechtzeitig (k : Fristkalender) (schriftlich : Bool) (anzeige beginn : Datum) : Option Wertung :=
  if beginn.lt giltAb || beginn.jahr < 2000 || anzeige.jahr < 2000 then none
  else some <|
    if !schriftlich then .nein
    else (Ende.aus (vorangehenderWerktag k (beginn.toTag - 14)) (beginn.toTag - 14)).rechtzeitig anzeige.toTag

/-- **§ 51 Abs 2 lit b**: Zu untersagen sind angezeigte Arbeiten, die mit den Schutzinteressen nicht vereinbar sind, auf Antrag des
    Straßenverwalters.
    @key 20000250/p51/abs2 -/
def untersagung (antrag : Bool) (vereinbar : Wertung) : Wertung := if antrag then vereinbar.nicht else .nein

/-- **§ 51 Abs 3 Satz 1**: Die Fortsetzung ist zu untersagen, wenn die Arbeiten die Schutzinteressen beeinträchtigen können und ohne
    rechtskräftige Bewilligung laufen oder, falls sie keine brauchen, nicht nach Abs 1 angezeigt wurden; auf Antrag des Straßenverwalters. `ordnungsgemaessAngezeigt` heißt:
    schriftlich und rechtzeitig nach Abs 1 (`anzeigeRechtzeitig`); eine mündliche oder verspätete Anzeige ist keine.
    @key 20000250/p51/abs3 -/
def fortsetzungUntersagen (antrag bedarfStvoBewilligung bewilligungVorhanden ordnungsgemaessAngezeigt : Bool) (kannBeeintraechtigen : Wertung) : Wertung :=
  if !antrag || (if bedarfStvoBewilligung then bewilligungVorhanden else ordnungsgemaessAngezeigt) then .nein else kannBeeintraechtigen

/-- **Außerhalb der fünf Meter kein Auftrag nach § 50**, so sehr die Schutzinteressen es verlangen mögen. -/
theorem ausserhalb_fuenf_meter (a : Bool) (c : Nat) (h : 500 < c) (w : Wertung) :
    ablagerungAuftrag a c w = .nein ∧ pflanzenAuftrag a c w = .nein := by
  cases a <;> simp [ablagerungAuftrag, pflanzenAuftrag] <;> omega

/-- **Eine Anzeige nach dem rechnerischen letzten Tag ist verspätet.** -/
theorem anzeige_zu_spaet (k : Fristkalender) (a b : Datum) (h : b.lt giltAb = false) (ha : 2000 ≤ a.jahr) (hb : 2000 ≤ b.jahr) (hs : b.toTag - 14 < a.toTag)
    (hv : vorangehenderWerktag k (b.toTag - 14) ≤ b.toTag - 14) : anzeigeRechtzeitig k true a b = some .nein := by
  have h1 : ¬ a.toTag ≤ vorangehenderWerktag k (b.toTag - 14) := Nat.not_le.mpr (Nat.lt_of_le_of_lt hv hs)
  have h2 : ¬ a.toTag ≤ b.toTag - 14 := Nat.not_le.mpr hs
  have ha' : ¬ a.jahr < 2000 := Nat.not_lt.mpr ha
  have hb' : ¬ b.jahr < 2000 := Nat.not_lt.mpr hb
  unfold anzeigeRechtzeitig Ende.aus
  by_cases he : vorangehenderWerktag k (b.toTag - 14) = b.toTag - 14
  · simp [h, ha', hb', he, h2, Ende.rechtzeitig, Wertung.ofBool]
  · simp [h, ha', hb', he, h1, hs, Ende.rechtzeitig]

/-- **Ohne Bewilligung bzw. ordnungsgemäße Anzeige entscheidet die mögliche Beeinträchtigung**; mit der erforderlichen Bewilligung bzw.
    Anzeige wird nicht untersagt. -/
theorem ohne_bewilligung_und_anzeige (b : Bool) (w : Wertung) :
    fortsetzungUntersagen true b false false w = w ∧ fortsetzungUntersagen true true true false w = .nein ∧
      fortsetzungUntersagen true false false true w = .nein := by
  cases b <;> exact ⟨rfl, rfl, rfl⟩

/-- `ablagerungAuftrag` mit Stichtag: `none` vor dem Geltungsbeginn der Fassung (`giltAb`). -/
def ablagerungAuftragAm (tag : Datum) (antrag : Bool) (abstandCm : Nat) (erfordertSchutz : Wertung) : Option Wertung :=
  if tag.lt giltAb then none else some (ablagerungAuftrag antrag abstandCm erfordertSchutz)

/-- `pflanzenAuftrag` mit Stichtag: `none` vor dem Geltungsbeginn der Fassung (`giltAb`). -/
def pflanzenAuftragAm (tag : Datum) (antrag : Bool) (abstandCm : Nat) (erfordertSchutz : Wertung) : Option Wertung :=
  if tag.lt giltAb then none else some (pflanzenAuftrag antrag abstandCm erfordertSchutz)

/-- `fortsetzungUntersagen` mit Stichtag: `none` vor dem Geltungsbeginn der Fassung (`giltAb`). -/
def fortsetzungUntersagenAm (tag : Datum) (antrag bedarfStvoBewilligung bewilligungVorhanden ordnungsgemaessAngezeigt : Bool) (kannBeeintraechtigen : Wertung) : Option Wertung :=
  if tag.lt giltAb then none else some (fortsetzungUntersagen antrag bedarfStvoBewilligung bewilligungVorhanden ordnungsgemaessAngezeigt kannBeeintraechtigen)

/-- Kalender ohne Feiertage für die Beispiele. -/
def beispielKalender : Fristkalender := {}

example : ablagerungAuftrag true 500 .ja = .ja ∧ ablagerungAuftrag true 501 .ja = .nein ∧ ablagerungAuftrag false 100 .ja = .nein ∧
    pflanzenAuftrag true 500 .offen = .offen ∧ pflanzenAuftrag true 501 .ja = .nein := by decide
example : ablagerungAuftrag true 600 .ja = .nein := (ausserhalb_fuenf_meter true 600 (by decide) .ja).1
example : anzeigePflichtig true .ja = .nein ∧ anzeigePflichtig false .ja = .ja ∧ anzeigePflichtig false .offen = .offen := by decide
example : anzeigeRechtzeitig beispielKalender true ⟨2025, 6, 2⟩ ⟨2025, 6, 16⟩ = some .ja ∧
    anzeigeRechtzeitig beispielKalender true ⟨2025, 6, 3⟩ ⟨2025, 6, 16⟩ = some .nein ∧
    anzeigeRechtzeitig beispielKalender false ⟨2025, 6, 1⟩ ⟨2025, 6, 16⟩ = some .nein ∧
    anzeigeRechtzeitig beispielKalender true ⟨2025, 5, 31⟩ ⟨2025, 6, 15⟩ = some .ja ∧
    anzeigeRechtzeitig beispielKalender true ⟨2025, 6, 1⟩ ⟨2025, 6, 15⟩ = some .offen ∧
    anzeigeRechtzeitig beispielKalender true ⟨1989, 1, 1⟩ ⟨1989, 3, 31⟩ = none := by decide +kernel
example : anzeigeRechtzeitig beispielKalender true ⟨2025, 6, 3⟩ ⟨2025, 6, 16⟩ = some .nein :=
  anzeige_zu_spaet beispielKalender ⟨2025, 6, 3⟩ ⟨2025, 6, 16⟩ (by decide) (by decide) (by decide) (by decide +kernel) (by decide +kernel)
example : untersagung true .nein = .ja ∧ untersagung true .ja = .nein ∧ untersagung false .nein = .nein := by decide
example : fortsetzungUntersagen true false false false .ja = .ja ∧ fortsetzungUntersagen true true false true .ja = .ja ∧
    fortsetzungUntersagen false false false false .ja = .nein ∧ fortsetzungUntersagen true false false true .ja = .nein ∧
    ablagerungAuftragAm ⟨1989, 3, 31⟩ true 100 .ja = none ∧ pflanzenAuftragAm ⟨1989, 4, 1⟩ true 100 .ja = some .ja ∧
    fortsetzungUntersagenAm ⟨2025, 1, 1⟩ true false false false .ja = some .ja := by decide

end AustrianLawLean.TirStrG.Anrainer

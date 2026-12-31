import AustrianLawLean.BgldStrG.Verlauf

/-!
# Burgenländisches Straßengesetz 2005: Lärmkarten und Aktionspläne (§§ 37a bis 37d)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Burgenland, Gesetzesnummer 20000352, Abruf 30. 12. 2026: § 37a `LBG40007626`, § 37c `LBG40007628`, § 37d
`LBG40007629` (alle seit 10. 2. 2007, LGBl. Nr. 11/2007), § 37b `LBG40028079` (seit 23. 5. 2025). Frühere Fassungen des § 37b:
`LBG40007627` (10. 2. 2007 bis 21. 12. 2018) und `LBG40020484` (bis 22. 5. 2025); Termine und Fünfjahresfrist sind gleich, geändert wurden
die genannten Richtlinien (Abs 2 und 4).

Zitate (RIS):
* **§ 37a Abs 1:** „Die Landesregierung hat spätestens einen Monat ab Inkrafttreten dieses Gesetzes festzustellen, welche Straßen ein jährliches Verkehrsaufkommen von über sechs Millionen Kraftfahrzeugen aufweisen.“ und „Die Meldung ist bis 31. Mai 2010, und danach alle fünf Jahre, zu aktualisieren.“
* **§ 37a Abs 2 Satz 1:** „Die Landesregierung hat bis spätestens 30. November 2008 festzustellen, welche Straßen ein jährliches Verkehrsaufkommen von über drei Millionen Kraftfahrzeuge aufweisen.“
* **§ 37a Abs 3:** „Die gemäß Abs. 1 und 2 festgestellten Hauptverkehrsstraßen und die aktualisierten Feststellungen sind spätestens einen Monat nach den genannten Terminen der Kommission der Europäischen Gemeinschaften im Wege der Bundesdienststellen mitzuteilen.“
* **§ 37b Abs 1 lit a und b:** „bis spätestens 31. Mai 2007: eine Karte zur Gesamtbewertung der Belastung, die auf den Lärm von Hauptverkehrsstraßen gemäß § 37a Abs. 1 zurückzuführen ist;“ und „bis spätestens 31. Mai 2012: eine Karte zur Gesamtbewertung der Belastung, die auf den Lärm von Hauptverkehrsstraßen gemäß § 37a Abs. 2 zurückzuführen ist.“
* **§ 37b Abs 5:** „Die strategischen Lärmkarten sind der Europäischen Kommission im Wege der Bundesdienststellen zu übermitteln, und mindestens alle fünf Jahre nach dem Zeitpunkt ihrer Ausarbeitung zu überprüfen und bei Bedarf zu überarbeiten.“
* **§ 37c Abs 1 lit a und b:** „bis spätestens 31. Mai 2008: für Hauptverkehrsstraßen gemäß § 37a Abs. 1;“ und „bis spätestens 31. Mai 2013: für Hauptverkehrsstraßen gemäß § 37a Abs. 2.“
* **§ 37c Abs 4:** „Falls Maßnahmen Teil der Aktionspläne werden sollen, die nicht in die Zuständigkeit des Landes fallen, dürfen diese nur mit Zustimmung der betroffenen Stelle aufgenommen werden.“
* **§ 37c Abs 6:** „Die Aktionspläne sind der Europäischen Kommission im Wege der Bundesdienststellen zu übermitteln und mindestens alle fünf Jahre nach dem Zeitpunkt ihrer Ausarbeitung zu überprüfen und bei Bedarf zu überarbeiten.“
* **§ 37d Abs 1 Satz 1:** „Die Landesregierung hat den Entwurf des Aktionsplanes und einen allgemein verständlichen Erläuterungsbericht, die zugehörige strategische Lärmkarte sowie eine verständliche Zusammenfassung der wichtigsten Punkte des Aktionsplanes während der Amtsstunden beim Amt der Landesregierung und den Bezirkshauptmannschaften mindestens sechs Wochen zur öffentlichen Einsicht aufzulegen und der Burgenländischen Landesumweltanwaltschaft zur Stellungnahme zu übermitteln.“
* **§ 37d Abs 2 Satz 1:** „Während der Auflagefrist kann jeder schriftlich zum Entwurf des Aktionsplanes Stellung nehmen.“

## Rechtsprechung

RIS-Normsuche vom 30. 12. 2026 in den Rechtssätzen von VwGH, VfGH und LVwG (`LStG Bgld 2005 §37a` und `§37d`): kein Treffer.

## Geltungsbeginn

Der VI. Abschnitt gilt seit 10. 2. 2007. Die Funktionen mit `Option`-Ergebnis geben für frühere Tage `none`; die Terminfunktionen rechnen die Termine des Gesetzes. Eine Besonderheit: Der erste Termin des § 37a Abs 1
kann nach dem Wortlaut schon 2005 liegen (siehe Spannungen).

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* **„ab Inkrafttreten dieses Gesetzes“ (§ 37a Abs 1):** Das Gesetz trat am 1. 10. 2005 in Kraft (§ 43 Abs 1), der Abschnitt erst mit
  LGBl. Nr. 11/2007 am 10. 2. 2007. Wörtlich endete der Monat am 1. 11. 2005, vor dem Auftrag selbst; liest man die Novelle, endet er
  am 10. 3. 2007. Zwischen beiden Tagen ist die Antwort offen (`feststellungSechs`).
* **Fristen an arbeitsfreien Tagen:** Ob eine „bis spätestens“-Frist an einem Samstag, Sonntag oder Feiertag rückt, sagt das Gesetz
  nicht.
* **Frühjahr 2020:** Die Fünfjahresfristen sind Pflichten der Behörde ohne anhängiges Verfahren; das COVID-19-VwBG ist darauf nicht
  angewendet. Die Auflage nach § 37d folgt der Regel des § 6 (`Verlauf`).

## Befunde

* **Zum Lärmaktionsplan darf sich jeder äußern, zum Straßenverlauf nicht (`interesse_nur_beim_verlauf`):** § 37d Abs 2 verlangt kein
  Interesse, § 6 Abs 3 verlangt ein glaubhaft gemachtes berechtigtes Interesse.

## Nicht modelliert

* @nicht-modelliert 20000352/p37a/abs2/satz2: „alle fünf Jahre zu aktualisieren“ ohne Anfangstag.
* @nicht-modelliert 20000352/p37b/abs2: Inhalt der Karten (Richtlinien, Lärmindizes).
* @nicht-modelliert 20000352/p37b/abs3: Mitwirkung der Gemeinden auf Verlangen.
* @nicht-modelliert 20000352/p37b/abs4: Verordnungsermächtigung.
* @nicht-modelliert 20000352/p37c/abs2: Anhang V und Vorrang bei Überschreitung (ohne Maß).
* @nicht-modelliert 20000352/p37c/abs3: Mitteilung der Gemeinden auf Verlangen.
* @nicht-modelliert 20000352/p37c/abs5: Verordnungsermächtigung.
* @nicht-modelliert 20000352/p37d/abs3: Würdigung der Stellungnahmen (ohne Maß).
* @nicht-modelliert 20000352/p37d/abs4: Veröffentlichung des beschlossenen Plans.
* § 37e (Umweltprüfung des Aktionsplans samt Umweltbericht in der Auflage und Veröffentlichung der Erklärung): Voraussetzungen und
  Verfahren stehen in §§ 16 bis 22 Bgld. RPG 2019, das nicht gelesen ist. Ob eine Auflage nach § 37d den Umweltbericht enthalten
  muss, prüft `planAuflageEntspricht` nur über die Eingabe `unterlagenVollstaendig`.
-/

-- Modultabelle: §§ 37a bis 37d Burgenländisches Straßengesetz 2005 (Lärmkarten, Aktionspläne, Auflage, Stellungnahmen) | `interesse_nur_beim_verlauf`, `plan_folgt_karte`

namespace AustrianLawLean.BgldStrG.Umgebungslaerm

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.Grundlagen.GrundverkehrFrist
open AustrianLawLean.VbgStrG.Umgebungslaerm (bisSpaetestens)

/-- Beginn des VI. Abschnitts (LGBl. Nr. 11/2007). -/
def abschnittSeit : Datum := ⟨2007, 2, 10⟩

/-- Die zwei Gruppen der Hauptverkehrsstraßen. -/
inductive Gruppe where
  /-- § 37a Abs 1. -/
  | ueberSechs
  /-- § 37a Abs 2. -/
  | ueberDrei
  deriving DecidableEq, Repr

/-- **§ 37a Abs 1 und 2**: Liegt eine Straße mit diesem jährlichen Verkehrsaufkommen über der Schwelle? „Über“ heißt mehr als. `none` vor dem
    10. 2. 2007 und für Bundesstraßen, die das Gesetz nicht erfasst (§ 1 Abs 1; dort gilt anderes Recht).
    @key 20000352/p37a/abs1/satz1
    @key 20000352/p37a/abs2/satz1
    @nicht-modelliert 20000352/p37a/abs1/satz2: Bekanntgabe durch die Gemeinden. -/
def ueberSchwelle (stichtag : Datum) (bundesstrasse : Bool) (g : Gruppe) (verkehr : Nat) : Option Bool :=
  if stichtag.lt abschnittSeit || bundesstrasse then none else some (match g with
    | .ueberSechs => decide (6000000 < verkehr)
    | .ueberDrei => decide (3000000 < verkehr))

/-- **§ 37a Abs 1 Satz 1**: Ist die erste Feststellung der Straßen über sechs Millionen am `tag` rechtzeitig? Bis zum 1. 11. 2005 nach
    beiden Lesarten ja, bis zum 10. 3. 2007 offen, danach (nach dem letzten freien Tag) nein.
    @key 20000352/p37a/abs1/satz1 -/
def feststellungSechs (k : Fristkalender) (tag : Datum) : Wertung :=
  if tag.le ⟨2005, 11, 1⟩ then .ja
  else if bisSpaetestens k ⟨2007, 3, 10⟩ tag == .nein then .nein else .offen

/-- **§ 37a Abs 2 Satz 1**: Feststellung der Straßen über drei Millionen bis 30. 11. 2008.
    @key 20000352/p37a/abs2/satz1 -/
def feststellungDrei (k : Fristkalender) (tag : Datum) : Wertung := bisSpaetestens k ⟨2008, 11, 30⟩ tag

/-- **§ 37a Abs 1 Satz 3**: Termin der `n`-ten Aktualisierung der Meldung über sechs Millionen (`0` ist 2010).
    @key 20000352/p37a/abs1/satz3 -/
def aktualisierungBis (n : Nat) : Datum := ⟨2010 + 5 * n, 5, 31⟩

/-- **§ 37a Abs 3**: Letzter Tag der Mitteilung nach einem Termin: ein Monat später (**Lesart**: gleicher Monatstag, sonst Monatsletzter).
    Für den ersten Termin des Abs 1 gibt es wegen der offenen Lesart keinen. Ob der Tag rückt, wenn er frei
    ist, sagt das Gesetz nicht; die Funktion nennt den rechnerischen Tag.
    @key 20000352/p37a/abs3 -/
def mitteilungBis (termin : Datum) : Datum := termin.plusMonate 1

/-- **§ 37b Abs 1**: Termin der ersten Lärmkarte.
    @key 20000352/p37b/abs1 -/
def karteTermin : Gruppe → Datum
  | .ueberSechs => ⟨2007, 5, 31⟩
  | .ueberDrei => ⟨2012, 5, 31⟩

/-- **§ 37c Abs 1**: Termin des ersten Aktionsplans.
    @key 20000352/p37c/abs1 -/
def planTermin : Gruppe → Datum
  | .ueberSechs => ⟨2008, 5, 31⟩
  | .ueberDrei => ⟨2013, 5, 31⟩

/-- **§ 37c Abs 1**: Der Aktionsplan ist genau ein Jahr nach der Lärmkarte fällig. -/
theorem plan_folgt_karte (g : Gruppe) : planTermin g = (karteTermin g).plusJahre 1 := by cases g <;> decide

/-- **§ 37b Abs 1**: Liegt die erste Karte rechtzeitig vor („bis spätestens“; eine schon früher vorhandene Karte ist rechtzeitig)? -/
def karteRechtzeitig (k : Fristkalender) (g : Gruppe) (tag : Datum) : Wertung := bisSpaetestens k (karteTermin g) tag

/-- **§ 37c Abs 1**: Liegt der erste Aktionsplan rechtzeitig vor? -/
def planRechtzeitig (k : Fristkalender) (g : Gruppe) (tag : Datum) : Wertung := bisSpaetestens k (planTermin g) tag

/-- **§ 37b Abs 5, § 37c Abs 6**: Ist die `n`-te Überprüfung am `tag` rechtzeitig? Spätestens `5 · n` Jahre nach der Ausarbeitung
    (**Lesart**: Die Schritte zählen ab der Ausarbeitung). `none` für `n = 0` oder wenn sie vor dem 10. 2. 2007 fällig war.
    @key 20000352/p37b/abs5
    @key 20000352/p37c/abs6 -/
def ueberpruefungRechtzeitig (k : Fristkalender) (ausgearbeitet : Datum) (n : Nat) (tag : Datum) : Option Wertung :=
  let faellig := ausgearbeitet.plusJahre (5 * n)
  if n == 0 || faellig.lt abschnittSeit then none else some (bisSpaetestens k faellig tag)

/-- **§ 37c Abs 4**: Steht der Aufnahme einer Maßnahme Abs 4 nicht entgegen?
    @key 20000352/p37c/abs4 -/
def massnahmeNichtEntgegen (stichtag : Datum) (landZustaendig zustimmung : Bool) : Option Bool :=
  if stichtag.lt abschnittSeit then none else some (landZustaendig || zustimmung)

/-- Die Schritte der Auflage nach § 37d Abs 1. -/
structure PlanAuflage where
  /-- Alle vier Unterlagen: Entwurf, Erläuterungsbericht, Lärmkarte, Zusammenfassung. -/
  unterlagenVollstaendig : Bool
  /-- Beim Amt der Landesregierung und den Bezirkshauptmannschaften. -/
  amtUndBezirkshauptmannschaften : Bool
  /-- Während der Amtsstunden einsehbar. -/
  waehrendAmtsstunden : Bool
  anUmweltanwaltschaft : Bool
  imAmtsblatt : Bool

/-- **§ 37d Abs 1**: Entspricht die Auflage des Entwurfs? Mindestens sechs Wochen.
    @key 20000352/p37d/abs1 -/
def planAuflageEntspricht (a : PlanAuflage) (beginn ende : Datum) : Option Wertung :=
  if beginn.lt abschnittSeit then none else some (Wertung.und
    (Wertung.ofBool (a.unterlagenVollstaendig && a.amtUndBezirkshauptmannschaften && a.waehrendAmtsstunden && a.anUmweltanwaltschaft && a.imAmtsblatt))
    (Verlauf.sechsWochen beginn ende))

/-- **§ 37d Abs 2**: Besteht am `tag` das Recht, zum Entwurf Stellung zu nehmen? Jede Person, schriftlich, während der Auflage.
    `nein` heißt nur, dass Abs 2 das Recht nicht gibt. `ende` ist das Ende
    einer ordnungsgemäßen Auflage (die Dauer prüft `planAuflageEntspricht`). Freie Tage am Ende und
    Frühjahr 2020 wie bei § 6.
    @key 20000352/p37d/abs2/satz1
    @nicht-modelliert 20000352/p37d/abs2/satz2: Hinweis in der Kundmachung (Form). -/
def stellungnahmerecht (k : Fristkalender) (schriftlich : Bool) (beginn ende tag : Datum) : Option Wertung :=
  if beginn.lt abschnittSeit then none else some (Wertung.und (Wertung.ofBool (schriftlich && beginn.le tag))
    (offenBis (bisSpaetestens k ende tag) (beruehrt2020 beginn ende) (Verlauf.spaetestes2020 beginn ende) tag))

/-- **Interesse braucht es nur beim Straßenverlauf**: Während der Auflage darf sich jede Person schriftlich zum Aktionsplan äußern; zum
    Straßenverlauf (bei der richtigen Gemeinde) nur, soweit sie ein Interesse glaubhaft macht. -/
theorem interesse_nur_beim_verlauf (k : Fristkalender) (i : Wertung) (beginn ende tag : Datum) (hk : beginn.lt abschnittSeit = false)
    (hv : beginn.lt Verlauf.inKraft = false) (hb : beginn.le tag = true) (he : bisSpaetestens k ende tag = .ja) :
    stellungnahmerecht k true beginn ende tag = some .ja ∧ Verlauf.aeusserungsrecht k ⟨i, true, true⟩ beginn ende tag = some i := by
  refine ⟨?_, Verlauf.aeusserung_in_der_frist k i beginn ende tag hv hb he⟩
  simp [stellungnahmerecht, offenBis, hk, hb, he, Wertung.und, Wertung.ofBool]

/-! ## Beispiele -/

def tag2025 : Datum := ⟨2025, 3, 3⟩

example : ueberSchwelle tag2025 false .ueberSechs 6000000 = some false ∧ ueberSchwelle tag2025 false .ueberSechs 6000001 = some true ∧
    ueberSchwelle tag2025 false .ueberDrei 3000000 = some false ∧ ueberSchwelle tag2025 false .ueberDrei 3000001 = some true ∧
    ueberSchwelle tag2025 true .ueberSechs 7000000 = none ∧ ueberSchwelle ⟨2007, 2, 9⟩ false .ueberDrei 4000000 = none := by decide

example : feststellungSechs (argKalender .offen) ⟨2005, 11, 1⟩ = .ja ∧ feststellungSechs (argKalender .offen) ⟨2005, 11, 2⟩ = .offen ∧
    feststellungSechs (argKalender .offen) ⟨2007, 3, 10⟩ = .offen ∧ feststellungSechs (argKalender .offen) ⟨2007, 4, 1⟩ = .nein := by
  decide +kernel
-- Der 30. November 2008 ist ein Sonntag.
example : feststellungDrei (argKalender .offen) ⟨2008, 11, 30⟩ = .ja ∧ feststellungDrei (argKalender .offen) ⟨2008, 12, 1⟩ = .offen ∧
    feststellungDrei (argKalender .offen) ⟨2008, 12, 2⟩ = .nein := by decide +kernel

example : aktualisierungBis 0 = ⟨2010, 5, 31⟩ ∧ aktualisierungBis 3 = ⟨2025, 5, 31⟩ ∧
    mitteilungBis (aktualisierungBis 0) = ⟨2010, 6, 30⟩ ∧ mitteilungBis ⟨2008, 11, 30⟩ = ⟨2008, 12, 30⟩ := by decide

example : planTermin .ueberSechs = (karteTermin .ueberSechs).plusJahre 1 := plan_folgt_karte _
example : karteRechtzeitig (argKalender .offen) .ueberSechs ⟨2007, 5, 31⟩ = .ja ∧
    karteRechtzeitig (argKalender .offen) .ueberSechs ⟨2007, 6, 1⟩ = .nein ∧
    karteRechtzeitig (argKalender .offen) .ueberDrei ⟨2012, 6, 1⟩ = .nein := by decide +kernel
-- Der 31. Mai 2008 ist ein Samstag.
example : planRechtzeitig (argKalender .offen) .ueberSechs ⟨2008, 5, 31⟩ = .ja ∧
    planRechtzeitig (argKalender .offen) .ueberSechs ⟨2008, 6, 2⟩ = .offen ∧
    planRechtzeitig (argKalender .offen) .ueberSechs ⟨2008, 6, 3⟩ = .nein ∧
    planRechtzeitig (argKalender .offen) .ueberDrei ⟨2013, 5, 31⟩ = .ja := by decide +kernel

example : ueberpruefungRechtzeitig (argKalender .offen) ⟨2023, 5, 3⟩ 1 ⟨2028, 5, 3⟩ = some .ja ∧
    ueberpruefungRechtzeitig (argKalender .offen) ⟨2023, 5, 3⟩ 1 ⟨2028, 5, 4⟩ = some .nein ∧
    ueberpruefungRechtzeitig (argKalender .offen) ⟨2023, 5, 3⟩ 2 ⟨2029, 1, 1⟩ = some .ja ∧
    ueberpruefungRechtzeitig (argKalender .offen) ⟨2023, 5, 3⟩ 0 ⟨2024, 1, 1⟩ = none ∧
    ueberpruefungRechtzeitig (argKalender .offen) ⟨2001, 5, 3⟩ 1 ⟨2006, 1, 1⟩ = none := by decide +kernel

example : massnahmeNichtEntgegen tag2025 false false = some false ∧ massnahmeNichtEntgegen tag2025 false true = some true ∧
    massnahmeNichtEntgegen tag2025 true false = some true ∧ massnahmeNichtEntgegen ⟨2007, 1, 1⟩ true true = none := by decide

/-- Eine vollständige Auflage des Entwurfs. -/
def musterPlanAuflage : PlanAuflage := ⟨true, true, true, true, true⟩

example : planAuflageEntspricht musterPlanAuflage tag2025 ⟨2025, 4, 14⟩ = some .ja ∧
    planAuflageEntspricht musterPlanAuflage tag2025 ⟨2025, 4, 13⟩ = some .offen ∧
    planAuflageEntspricht musterPlanAuflage tag2025 ⟨2025, 4, 12⟩ = some .nein ∧
    planAuflageEntspricht { musterPlanAuflage with unterlagenVollstaendig := false } tag2025 ⟨2025, 4, 14⟩ = some .nein ∧
    planAuflageEntspricht { musterPlanAuflage with amtUndBezirkshauptmannschaften := false } tag2025 ⟨2025, 4, 14⟩ = some .nein ∧
    planAuflageEntspricht { musterPlanAuflage with waehrendAmtsstunden := false } tag2025 ⟨2025, 4, 14⟩ = some .nein ∧
    planAuflageEntspricht { musterPlanAuflage with anUmweltanwaltschaft := false } tag2025 ⟨2025, 4, 14⟩ = some .nein ∧
    planAuflageEntspricht { musterPlanAuflage with imAmtsblatt := false } tag2025 ⟨2025, 4, 14⟩ = some .nein ∧
    planAuflageEntspricht musterPlanAuflage ⟨2007, 1, 1⟩ ⟨2007, 3, 1⟩ = none := by decide +kernel

example : stellungnahmerecht (argKalender .offen) true tag2025 ⟨2025, 4, 14⟩ ⟨2025, 4, 14⟩ = some .ja ∧
    stellungnahmerecht (argKalender .offen) true tag2025 ⟨2025, 4, 14⟩ ⟨2025, 4, 15⟩ = some .nein ∧
    stellungnahmerecht (argKalender .offen) false tag2025 ⟨2025, 4, 14⟩ ⟨2025, 4, 1⟩ = some .nein ∧
    stellungnahmerecht (argKalender .offen) true ⟨2007, 1, 1⟩ ⟨2007, 3, 1⟩ ⟨2007, 2, 1⟩ = none ∧
    stellungnahmerecht (argKalender .offen) true ⟨2020, 3, 2⟩ ⟨2020, 4, 13⟩ ⟨2020, 4, 14⟩ = some .offen := by decide +kernel

example : stellungnahmerecht (argKalender .offen) true tag2025 ⟨2025, 4, 14⟩ ⟨2025, 4, 1⟩ = some .ja ∧
    Verlauf.aeusserungsrecht (argKalender .offen) ⟨.nein, true, true⟩ tag2025 ⟨2025, 4, 14⟩ ⟨2025, 4, 1⟩ = some .nein :=
  interesse_nur_beim_verlauf (argKalender .offen) .nein _ _ _ (by decide) (by decide) (by decide) (by decide +kernel)

end AustrianLawLean.BgldStrG.Umgebungslaerm

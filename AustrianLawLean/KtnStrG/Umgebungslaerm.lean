import AustrianLawLean.VbgStrG.Umgebungslaerm

/-!
# Kärntner Straßengesetz 2017: Umgebungslärm, Lärmkarten und Aktionspläne (§§ 65 bis 69)

Fassung: RIS, Landesrecht Kärnten, Stichtag 28. Dezember 2026 (CC BY 4.0), Gesetzesnummer `20000303`. § 65 `LKT40011398`, § 66
`LKT40011399`, § 67 `LKT40011400`, § 68 `LKT40011401` (ab 10. 3. 2017), § 69 `LKT40015079` (ab 5. 11. 2020). Frühere Fassung:
§ 69 `LKT40011402` (10. 3. 2017 bis 4. 11. 2020).
Zitate (RIS):
* **§ 66 lit a Satz 1:** „„Umgebungslärm“: zu unzumutbaren Belastungen beitragende oder gesundheitsschädliche Geräusche im Freien, die von menschlichen Aktivitäten verursacht werden und vom Straßenverkehr, vom Eisenbahnverkehr, vom Flugverkehr oder von Geländen für industrielle Tätigkeiten ausgehen.“
* **§ 66 lit a Satz 2:** „Lärm, der von den davon betroffenen Personen selbst verursacht wird, sowie Lärm innerhalb von Wohnungen, Nachbarschaftslärm, Lärm am Arbeitsplatz oder in Verkehrsmitteln, sind kein Umgebungslärm im Sinne dieses Abschnittes;“
* **§ 66 lit f:** „„Ballungsraum“: ein tatsächlich zusammenhängendes, sich gegebenenfalls auch über mehrere Gemeinden erstreckendes, bestimmtes Gebiet mit städtischem Charakter und einer durchschnittlichen Bevölkerungsdichte von 1000 oder mehr Einwohnern pro Quadratkilometer des Gemeindegebietes oder Gemeindegebietsteiles und einer insgesamt jedenfalls 100.000 Einwohner übersteigenden Einwohnerzahl.“
* **§ 66 lit g:** „„Hauptverkehrsstraßen“: öffentliche Straßen im Sinne des § 3 Abs. 1 mit einem Verkehrsaufkommen von über drei Millionen Kraftfahrzeugen pro Jahr;“
* **§ 68 Abs 1:** „Bis spätestens 31. Mai 2007 sind von der Landesregierung und den betroffenen Gemeinden strategische Lärmkarten (§ 66 lit. h) für jeweils sämtliche von ihnen gemäß § 63 Abs. 1 verwalteten Hauptverkehrsstraßen mit einem Verkehrsaufkommen von über sechs Millionen Kraftfahrzeugen pro Jahr auszuarbeiten.“
* **§ 68 Abs 2 Einleitung:** „Bis spätestens 31. Mai 2012 und danach alle fünf Jahre sind von der Landesregierung sowie von den betroffenen Gemeinden für jeweils sämtliche von ihnen gemäß § 63 Abs. 1 verwalteten Haupt-verkehrsstraßen“
* **§ 69 Abs 1:** „Bis spätestens 31. Mai 2008 sind von der Landesregierung und den betroffenen Gemeinden jeweils ein Aktionsplan (§ 66 lit. l) für Gebiete an sämtlichen von ihnen gemäß § 63 Abs. 1 verwalteten Hauptverkehrsstraßen mit einem Verkehrsaufkommen von über sechs Millionen Kraftfahrzeugen pro Jahr auszuarbeiten.“
* **§ 69 Abs 2:** „Bis spätestens 31. Mai 2013 sind von der Landesregierung und den betroffenen Gemeinden jeweils ein Aktionsplan (§ 66 lit. l) für Gebiete an sämtlichen von ihnen gemäß § 63 Abs. 1 verwalteten Hauptverkehrsstraßen auszuarbeiten.“
* **§ 69 Abs 4 (geltende Fassung):** „Sie sind gemäß Art. 8 Abs. 5 der Richtlinie 2002/49/EG zu überprüfen und zu überarbeiten.“
* **§ 69 Abs 4 (Fassung bis 4. 11. 2020):** „Sie sind anhand aktueller Erfordernisse, die sich aus dem Lärmschutz, der Lärmminderung oder der Lärmverhütung ergeben, mindestens aber alle fünf Jahre nach dem Zeitpunkt ihrer Erstellung zu überprüfen und erforderlichenfalls zu überarbeiten.“
* **§ 69 Abs 5:** „In den Aktionsplänen sind geeignete Maßnahmen zur Lärmminderung vorzusehen, wenn sich aufgrund der Schwellenwerte, insbesondere unter Heranziehung der Belästigungswirkung und der Dosis-Wirkung-Relation, ergibt, dass der Umgebungslärm in bestimmten erhobenen Situationen schädliche Auswirkungen auf die menschliche Gesundheit haben kann, eine unzumutbare Belästigung darstellen kann oder die Einhaltung geltender Grenzwerte nicht gewährleistet erscheint.“
* **§ 69 Abs 6:** „Durch Abs. 1 bis 5 werden keine subjektiv-öffentlichen Rechte begründet.“
* **Art 8 Abs 5 der Richtlinie 2002/49/EG** (CELLAR `32002L0049`, deutsche Fassung abgerufen 28. 12. 2026, Inhalt): Aktionspläne sind bei einer
  bedeutsamen Entwicklung der Lärmsituation und mindestens alle fünf Jahre nach ihrer Genehmigung zu überprüfen und nötigenfalls zu
  überarbeiten.

Keine Rechtsauskunft. Siehe README.

## Rechtsprechung

RIS-Normsuche vom 28. 12. 2026 in den Rechtssätzen (OGH: `K-StrG § 69`, `§ 70`; VwGH: `K-StrG § 66`, `§ 69`; VfGH und VwGH:
`Krnt StraßenG 2017 § 69`): 0 Treffer. Entscheidungstexte nicht durchsucht.

## Geltungsbeginn

§§ 65 bis 68 gelten seit 10. 3. 2017, § 69 Abs 4 in der geltenden Fassung seit 5. 11. 2020. `ueberpruefungRechtzeitig` rechnet unabhängig von der Fassung ab dem angegebenen Tag.
Das Vorgängergesetz ist nicht gelesen; Termine vor 2017 rechnet das Modell mit dem Text von 2017.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* **Fristen an arbeitsfreien Tagen:** wie bei den Terminen Vorarlbergs offen (`VbgStrG.Umgebungslaerm.bisSpaetestens`).
* **§ 68 Abs 2 („danach alle fünf Jahre“):** Das Modell liest die Folgetermine als 31. 5. 2017, 2022, 2027 und so weiter (**Lesart**: die
  Frist läuft vom Termin, nicht vom Tag der letzten Karte).
* **§ 69 Abs 4 seit 2020:** Der Text verweist auf Art 8 Abs 5 der Richtlinie (ab der Genehmigung), die frühere Fassung zählte ab der
  Erstellung. Das Modell rechnet ab dem angegebenen Tag und nennt, welcher gemeint ist.
* **Überprüfungen, die 2023 fällig waren:** Art 8 Abs 5 Unterabs 2 der Richtlinie, angefügt durch Art 2 der Verordnung (EU)
  2019/1010 (CELLAR `32019R1010`), verschiebt sie auf spätestens 18. Juli 2024. Ob das auch Pläne erfasst, die noch nach der
  Fassung bis 4. 11. 2020 gezählt wurden, sagt § 69 nicht: Zwischen dem fünften Jahrestag und dem 18. Juli 2024 ist die Antwort offen.

## Befunde

* **Kärnten hat frühere Planfristen als Vorarlberg** (für Hauptverkehrsstraßen): Der erste Aktionsplan war in Kärnten am 31. 5. 2008 bzw. 31. 5. 2013 fällig, in
  Vorarlberg erst am 18. 6. 2008 bzw. 30. 6. 2013 (`kaernten_frueher`).

## Nicht modelliert

* @nicht-modelliert p65/abs1-4: Ziel und Anwendungsbereich (Beschreibung).
* @nicht-modelliert p66: die Begriffe lit b bis e, h bis k und m bis n (Lärmindizes, Dosis-Wirkung, Bewertung, ruhige Gebiete).
* Die Festlegung und kartographische Beschreibung der Ballungsräume durch Verordnung (§ 66 lit f, § 71 Abs 1 lit e).
* @nicht-modelliert p67/abs1: Tageseinteilung und Bewertungsmethoden nach Verordnung.
* @nicht-modelliert p67/abs3: Ausweisung und Übermittlung durch die Gemeinden.
* @nicht-modelliert p67/abs4: Zusammenführung durch die Landesregierung.
* @nicht-modelliert p68/abs3-5: Zusammenarbeit, Übermittlung und Inhalt der Karten.
* @nicht-modelliert p69/abs3: sinngemäße Anwendung des § 68 Abs 3 und 4.
* @nicht-modelliert p69/abs6: Ausschluss subjektiv-öffentlicher Rechte, ohne eigene Voraussetzung.
* § 70 (Anhörung nach dem Kärntner Umweltplanungsgesetz, Datenübermittlung), § 71 (Verordnungen).
-/

-- Modultabelle: §§ 66 bis 69 Kärntner Straßengesetz 2017 (Umgebungslärm, Ballungsraum, Hauptverkehrsstraßen, Lärmkarten, Aktionspläne) | `kaernten_frueher`, `umgebungslaerm`

namespace AustrianLawLean.KtnStrG.Umgebungslaerm

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.VbgStrG.Umgebungslaerm (bisSpaetestens)

/-- Fassungsbeginn der §§ 65 bis 68 (K-StrG 2017). -/
def ab2017 : Datum := ⟨2017, 3, 10⟩

/-- Wert nur ab dem 10. 3. 2017, sonst `none`. -/
def seit {α : Type} (stichtag : Datum) (x : α) : Option α := if stichtag.lt ab2017 then none else some x

/-! ## Begriffe (§ 66) -/

/-- Woher ein Geräusch kommt. -/
inductive Quelle where
  | strasse
  | eisenbahn
  | flug
  | industrie
  | sonstige
  deriving DecidableEq, Repr

/-- Fälle, die § 66 lit a Satz 2 ausnimmt. -/
inductive Ausnahme where
  | keine
  | selbstVerursacht
  | innerhalbWohnung
  | nachbarschaft
  | arbeitsplatz
  | verkehrsmittel
  deriving DecidableEq, Repr

/-- Ein Geräusch. -/
structure Geraeusch where
  quelle : Quelle
  imFreien : Bool
  menschlicheAktivitaet : Bool
  /-- ‚zu unzumutbaren Belastungen beitragend oder gesundheitsschädlich‘. -/
  belastend : Wertung
  ausnahme : Ausnahme

/-- **§ 66 lit a**: Ist es Umgebungslärm? Belastend, im Freien, von menschlichen Aktivitäten, aus einer der vier Quellen und nicht
    ausgenommen.
    @key 20000303/p66 -/
def umgebungslaerm (stichtag : Datum) (g : Geraeusch) : Option Wertung :=
  seit stichtag (if g.imFreien && g.menschlicheAktivitaet && g.quelle != .sonstige && g.ausnahme == .keine then g.belastend else .nein)

/-- Nachbarschaftslärm ist nie Umgebungslärm, so belastend er ist (ausgewiesen: § 66 lit a Satz 2). -/
theorem nachbarschaft_nie (tag : Datum) (ht : tag.lt ab2017 = false) (g : Geraeusch) :
    umgebungslaerm tag { g with ausnahme := .nachbarschaft } = some .nein := by
  unfold umgebungslaerm seit
  rw [ht]
  cases h : g.imFreien && g.menschlicheAktivitaet && g.quelle != .sonstige <;> simp

/-- **§ 66 lit f Satz 1**: Erfüllt das Gebiet den Begriff Ballungsraum? Tatsächlich zusammenhängend und von städtischem Charakter (je
    eine Wertung), mindestens 1 000 Einwohner je km² und mehr als 100 000 Einwohner. Die Festlegung durch Verordnung ist nicht geprüft.
    @key 20000303/p66 -/
def ballungsraum (stichtag : Datum) (zusammenhaengend staedtisch : Wertung) (einwohnerJeKm2 einwohner : Nat) : Option Wertung :=
  seit stichtag (Wertung.und (Wertung.und zusammenhaengend staedtisch)
    (Wertung.ofBool (decide (1000 ≤ einwohnerJeKm2) && decide (100000 < einwohner))))

/-- **§ 66 lit g**: Hauptverkehrsstraße? Öffentliche Straße im Sinne des § 3 Abs 1 mit mehr als drei Millionen Kraftfahrzeugen im Jahr.
    @key 20000303/p66 -/
def hauptverkehrsstrasse (stichtag : Datum) (oeffentlicheStrasse3 : Bool) (verkehr : Nat) : Option Bool :=
  seit stichtag (oeffentlicheStrasse3 && decide (3000000 < verkehr))

/-! ## Termine (§§ 67 bis 69) -/

/-- Welche Hauptverkehrsstraßen eine Pflicht trifft. -/
inductive Gruppe where
  /-- Mehr als sechs Millionen Kraftfahrzeuge im Jahr. -/
  | ueberSechs
  /-- Alle übrigen Hauptverkehrsstraßen (mehr als drei Millionen). -/
  | alle
  deriving DecidableEq, Repr

/-- **§ 67 Abs 2 lit b**: Termin, bis zu dem festzustellen war, welche Straßen über drei Millionen Fahrzeuge haben.
    @key 20000303/p67/abs2
    @nicht-modelliert 20000303/p67/abs2/s1: Die Feststellung ist längstens alle fünf Jahre zu überprüfen; ohne sicheren Anfangstag nicht gerechnet. -/
def feststellungTermin : Datum := ⟨2008, 9, 30⟩

/-- **§ 68 Abs 1 und 2**: Termin der Lärmkarten: erstmals 31. 5. 2007 (über sechs Millionen), für alle Hauptverkehrsstraßen 31. 5. 2012 und
    danach alle fünf Jahre; `n` zählt die Termine ab 2012.
    @key 20000303/p68/abs1
    @key 20000303/p68/abs2 -/
def karteTermin : Gruppe → Nat → Datum
  | .ueberSechs, 0 => ⟨2007, 5, 31⟩
  | .ueberSechs, n + 1 => ⟨2012 + 5 * n, 5, 31⟩
  | .alle, n => ⟨2012 + 5 * n, 5, 31⟩

/-- Ab 2012 fallen die Termine auf den 31. Mai jedes fünften Jahres (ausgewiesen, folgt aus der Definition). -/
theorem karten_nach_2012 (n : Nat) : (karteTermin .alle n).jahr = 2012 + 5 * n ∧ (karteTermin .alle n).monat = 5 ∧
    (karteTermin .alle n).tag = 31 := ⟨rfl, rfl, rfl⟩

/-- **§ 69 Abs 1 und 2**: Termin des ersten Aktionsplans.
    @key 20000303/p69/abs1
    @key 20000303/p69/abs2 -/
def planTermin : Gruppe → Datum
  | .ueberSechs => ⟨2008, 5, 31⟩
  | .alle => ⟨2013, 5, 31⟩

/-- **§ 69 Abs 1 und 2**: Liegt der erste Aktionsplan rechtzeitig vor? -/
def planRechtzeitig (k : Fristkalender) (g : Gruppe) (tag : Datum) : Wertung := bisSpaetestens k (planTermin g) tag

/-- **Der erste Plan für Hauptverkehrsstraßen war in Kärnten früher fällig als in Vorarlberg** (verglichen sind die Endtermine). -/
theorem kaernten_frueher :
    (planTermin .ueberSechs).lt (AustrianLawLean.VbgStrG.Umgebungslaerm.planTermin .ueberSechs) = true ∧
      (planTermin .alle).lt (AustrianLawLean.VbgStrG.Umgebungslaerm.planTermin .ueberDrei) = true := by decide

/-! ## Überprüfung (§ 69 Abs 4) und Maßnahmen (Abs 5 und 6) -/

/-- **§ 69 Abs 4**: Ist die `n`-te Überprüfung am `tag` noch rechtzeitig? Spätestens `5 · n` Jahre nach `anker`, dem Tag der Erstellung
    (bis 4. 11. 2020) oder der Genehmigung (seither, Art 8 Abs 5 der Richtlinie). Die Fassung richtet sich nach dem `anker` (**Lesart**:
    Für ältere Pläne gilt die alte Zählweise; ob die neue sie erfasst, sagt der Text nicht; die Schritte zählen ab dem `anker`). Art 8
    Abs 5 zählt ab der Genehmigung des bestehenden Plans: eine spätere als die erste Überprüfung ab einem alten Tag stimmt nur,
    wenn seither nicht neu genehmigt wurde; nach einer neuen Genehmigung zählt deren Tag. `none`
    für `n = 0` oder wenn die Überprüfung vor dem 10. 3. 2017 fällig war. Eine bedeutsame Entwicklung kann eine frühere Überprüfung
    verlangen (nicht Teil dieser Funktion).
    Fällt der Tag in das Jahr 2023, gilt der Aufschub bis 18. 7. 2024 (dazwischen offen).
    @key 20000303/p69/abs4 -/
def ueberpruefungRechtzeitig (k : Fristkalender) (anker : Datum) (n : Nat) (tag : Datum) : Option Wertung :=
  let faellig := anker.plusJahre (5 * n)
  if n == 0 || faellig.lt ab2017 then none
  else if faellig.jahr == 2023 then
    some (if Datum.le tag faellig then .ja else if Datum.le tag ⟨2024, 7, 18⟩ then .offen else .nein)
  else some (bisSpaetestens k faellig tag)

/-- **§ 69 Abs 5**: Sind Maßnahmen zur Lärmminderung vorzusehen? Wenn sich aufgrund der Schwellenwerte ergibt, dass schädliche
    Auswirkungen auf die Gesundheit möglich sind, eine
    unzumutbare Belästigung möglich ist oder die Einhaltung geltender Grenzwerte nicht gewährleistet erscheint.
    @key 20000303/p69/abs5 -/
def massnahmenVorzusehen (stichtag : Datum) (gesundheit belaestigung grenzwertUnsicher : Wertung) : Option Wertung :=
  seit stichtag (Wertung.oder gesundheit (Wertung.oder belaestigung grenzwertUnsicher))

/-! ## Beispiele -/

/-- Lärm von der Straße im Freien. -/
def musterLaerm : Geraeusch := ⟨.strasse, true, true, .ja, .keine⟩

def tag2023 : Datum := ⟨2023, 5, 1⟩

example : umgebungslaerm tag2023 musterLaerm = some .ja := by decide
example : umgebungslaerm tag2023 { musterLaerm with quelle := .sonstige } = some .nein := by decide
example : umgebungslaerm tag2023 { musterLaerm with imFreien := false } = some .nein := by decide
example : umgebungslaerm tag2023 { musterLaerm with menschlicheAktivitaet := false } = some .nein := by decide
example : umgebungslaerm tag2023 { musterLaerm with belastend := .offen } = some .offen := by decide
example : umgebungslaerm tag2023 { musterLaerm with ausnahme := .arbeitsplatz } = some .nein := by decide
example : umgebungslaerm tag2023 { musterLaerm with ausnahme := .nachbarschaft } = some .nein := nachbarschaft_nie _ (by decide) _
example : umgebungslaerm ⟨2017, 3, 9⟩ musterLaerm = none := by decide

example : ballungsraum tag2023 .ja .ja 1000 100001 = some .ja ∧ ballungsraum tag2023 .ja .ja 999 100001 = some .nein ∧
    ballungsraum tag2023 .ja .ja 1000 100000 = some .nein ∧ ballungsraum tag2023 .ja .offen 1000 100001 = some .offen ∧
    ballungsraum tag2023 .nein .ja 1000 100001 = some .nein := by decide
example : hauptverkehrsstrasse tag2023 true 3000001 = some true ∧ hauptverkehrsstrasse tag2023 true 3000000 = some false ∧
    hauptverkehrsstrasse tag2023 false 5000000 = some false ∧ hauptverkehrsstrasse ⟨2016, 1, 1⟩ true 5000000 = none := by decide

example : feststellungTermin = ⟨2008, 9, 30⟩ := rfl
example : karteTermin .ueberSechs 0 = ⟨2007, 5, 31⟩ ∧ karteTermin .alle 3 = ⟨2027, 5, 31⟩ ∧ karteTermin .ueberSechs 1 = ⟨2012, 5, 31⟩ := by
  decide
example : (karteTermin .alle 3).jahr = 2027 := (karten_nach_2012 3).1
example : planRechtzeitig (argKalender .offen) .ueberSechs ⟨2008, 6, 10⟩ = .nein ∧
    AustrianLawLean.VbgStrG.Umgebungslaerm.planRechtzeitig (argKalender .offen) .ueberSechs ⟨2008, 6, 10⟩ = .ja := by decide
-- Der 31. Mai 2008 ist ein Samstag: bis Montag offen.
example : planRechtzeitig (argKalender .offen) .ueberSechs ⟨2008, 6, 2⟩ = .offen ∧
    planRechtzeitig (argKalender .offen) .ueberSechs ⟨2008, 6, 3⟩ = .nein := by decide

example : ueberpruefungRechtzeitig (argKalender .offen) ⟨2018, 6, 1⟩ 1 ⟨2023, 6, 1⟩ = some .ja ∧
    ueberpruefungRechtzeitig (argKalender .offen) ⟨2018, 6, 1⟩ 1 ⟨2023, 6, 5⟩ = some .offen ∧
    ueberpruefungRechtzeitig (argKalender .offen) ⟨2018, 6, 1⟩ 1 ⟨2024, 7, 18⟩ = some .offen ∧
    ueberpruefungRechtzeitig (argKalender .offen) ⟨2018, 6, 1⟩ 1 ⟨2024, 7, 19⟩ = some .nein ∧
    ueberpruefungRechtzeitig (argKalender .offen) ⟨2019, 6, 1⟩ 1 ⟨2024, 6, 4⟩ = some .nein ∧
    ueberpruefungRechtzeitig (argKalender .offen) ⟨2013, 6, 1⟩ 2 ⟨2023, 6, 1⟩ = some .ja ∧
    ueberpruefungRechtzeitig (argKalender .offen) ⟨2011, 6, 1⟩ 1 ⟨2016, 6, 1⟩ = none := by decide

example : massnahmenVorzusehen tag2023 .nein .nein .ja = some .ja ∧ massnahmenVorzusehen tag2023 .nein .nein .nein = some .nein ∧
    massnahmenVorzusehen tag2023 .nein .offen .nein = some .offen := by decide

end AustrianLawLean.KtnStrG.Umgebungslaerm

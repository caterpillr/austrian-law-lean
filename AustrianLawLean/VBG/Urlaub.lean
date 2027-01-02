import AustrianLawLean.BDG.Urlaub
import AustrianLawLean.BDG.UrlaubVerbrauch
import AustrianLawLean.BDG.Karenzurlaub

/-!
# Vertragsbedienstete des Bundes: Erholungsurlaub, Urlaubsersatzleistung, Heimaturlaub und Sonderurlaub (§§ 27 bis 29a VBG)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Vertragsbedienstetengesetz 1948 (VBG, Gesetzesnummer `10008115`):
§ 27 (`NOR12108367`), § 27a (`NOR40145411`), § 27b (`NOR40206092`), § 27c (`NOR40265663`), § 27e (`NOR40221640`), § 27f (`NOR12098101`),
§ 27g (`NOR40103746`), § 27h (`NOR40220538`), § 28 (`NOR12113042`), § 28b (`NOR40246076`), § 29 (`NOR40249700`), § 29a (`NOR40031213`), § 82b (`NOR40125785`).

Fassung: RIS, CC BY 4.0. Vertragsbedienstetengesetz 1948, ergänzend gelesen, historisch (Wortlaut, auf den § 82b verweist):
§ 27a (`NOR40089027`), § 27a (`NOR40103745`).
Personenkreis: Vertragsbedienstete des Bundes (nicht Beamte, nicht Landes- und Gemeindebedienstete).

Die Regeln stimmen weitgehend mit den §§ 64 bis 74 BDG überein; die Funktionen werden aus `BDG.Urlaub`, `BDG.UrlaubVerbrauch` und `BDG.Karenzurlaub`
übernommen und sind Satz für Satz am VBG-Text gelesen. Eigene Regel ist die Ersatzleistung (§ 28b).

Zitate:
* **§ 27a Abs 1 Satz 2 VBG:** „Das Urlaubsausmaß erhöht sich ab dem Kalenderjahr, in dem der 43. Geburtstag vor dem 1. Juli liegt, auf 240 Stunden.“
* **§ 27h Abs 3 VBG:** „Der Verfall tritt nicht ein, wenn die oder der Vorgesetzte nicht entsprechend dem § 5b Abs. 1a rechtzeitig, unmissverständlich und nachweislich auf die Inanspruchnahme des Erholungsurlaubes durch die jeweilige Vertragsbedienstete oder den jeweiligen Vertragsbediensteten hingewirkt hat.“
* **§ 28b Abs 5 Satz 3 VBG:** „Für bereits verfallenen Erholungsurlaub gebührt keine Ersatzleistung.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 2. Jänner 2027 (Gericht Justiz, Rechtssätze): `ris.py judikatur "VBG §27a"` 0 Treffer, `"VBG §27h"` 1 Treffer, `"VBG §28b"` 1 Treffer.
Die übrigen Paragraphen nicht abgefragt; VwGH und VfGH nicht abgefragt.
* **OGH RS0130179 (9 ObA 45/15f):** »Gesetzestext und -zweck des § 27h Satz 2 VBG 1948 legen ein Verständnis dahin nahe, dass die Verfallsfrist um ein Jahr verlängert sein soll, wenn dem Vertragsbediensteten aufgrund einer krankheitsbedingten Dienstunfähigkeit ein Urlaubskonsum bis zum Ablauf der regulären Verfallsfrist von Satz 1 leg cit objektiv nicht möglich ist. Ob diese Möglichkeit für den Vertragsbediensteten bestand, lässt sich aber nicht im Rückblick auf den Zeitraum vor, sondern erst ab der Erkrankung beurteilen.« Die Eingabe `verhindert` in `verfallen` ist nach diesem Maßstab zu beurteilen.
* **OGH RS0130445 (8 ObA 78/15a):** »Bei Umqualifizierung eines freien Dienstverhältnisses in ein Dienstverhältnis nach dem VBG hat der Vertragsbedienstete, der tatsächlich keinen Erholungsurlaub konsumiert hat, nach Beendigung des Dienstverhältnisses einen prinzipiellen Anspruch auf Urlaubsersatzleistung.«

## Annahmen

Urlaub in Stunden, Geld in Cent. Die Bemessungsbasis der Ersatzleistung in Sechstelcent, damit die Sonderzahlungen (ein Sechstel) ohne Rundung eingehen.
Die Bezüge für den Zeitraum des gesamten Erholungsurlaubs sind Eingaben (das Gesetz nennt keine Umrechnung der Monatswerte auf die Urlaubsdauer).
**Lesart:** Bei unberechtigtem Austritt (Abs 2a) tritt das Vierfache der Wochendienstzeit auch im Nenner des Verhältnisses an die Stelle des Urlaubsausmaßes.

## Nicht modelliert

@nicht-modelliert 10008115/p82b/abs1: § 27a Abs 7 (Fassung 2007, Zusammenrechnung vorangegangener Verhältnisse zum Bund) galt für danach begründete Dienstverhältnisse; er wirkte im Eintrittsjahr, heute gilt § 27a Abs 3
@nicht-modelliert 10008115/p82b/abs2/satz1: Wahrung von 240 Stunden, erworben bis 31. Dezember 2010 nach Dienstalter 25 Jahre; wer dieses Dienstalter damals hatte, ist 2027 über 43 und hat 240 Stunden schon nach dem heutigen § 27a Abs 1
@nicht-modelliert 10008115/p82b/abs2/satz2: Für das damalige Dienstalter bleibt die alte Vorrückung maßgebend; folgt Satz 1
@nicht-modelliert 10008115/p82b/abs3/satz1: Wahrung von 240 Stunden, die 2011 bis 2013 erworben worden wären; aus demselben Grund ohne eigene Wirkung
@nicht-modelliert 10008115/p82b/abs3/satz2: Für das damalige Dienstalter bleibt die alte Vorrückung maßgebend; folgt Satz 1
* § 28b Abs 8 (Neubemessung vor der Kundmachung BGBl. I Nr. 64/2016 bemessener Ersatzleistungen).
* Die Reisegebührenvorschriften (§ 28 Abs 2), das Unionsrecht zum Urlaub.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 27 bis 29a VBG (Urlaub, Verfall, Ersatzleistung, Heimaturlaub, Sonderurlaub), OGH RS0130179, RS0130445 | `vbg_verfallener_urlaub_ohne_ersatz`, `vbg_ohne_hinweis_kein_verfall`

namespace AustrianLawLean.VBG.Urlaub

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.BDG.UrlaubVerbrauch (Gewaehrung Krankheit)

/-! ## Anspruch und Ausmaß (§§ 27, 27a) -/

/-- § 27 und § 27a Abs 1 VBG: Urlaubsausmaß in Stunden für das Kalenderjahr (200, ab dem Jahr des 43. Geburtstags vor dem 1. Juli 240).
    @key p27/t1 @key p27a/abs1/satz1 @key p27a/abs1/satz2 @key p27a/abs1/satz3 -/
def grundausmass (geburt : Datum) (jahr : Nat) : Nat := BDG.Urlaub.grundausmass geburt jahr

example : grundausmass ⟨1984, 6, 30⟩ 2027 = 240 ∧ grundausmass ⟨1984, 7, 1⟩ 2027 = 200 ∧ grundausmass ⟨1984, 7, 1⟩ 2028 = 240 := by decide

/-- § 27a Abs 2 VBG: Ausmaß im Eintrittsjahr: ein Zwölftel je begonnenem Monat, aufgerundet; nach sechs Monaten im selben Jahr der volle Urlaub.
    @key p27a/abs2/satz1 @key p27a/abs2/satz2 @key p27a/abs2/satz3 -/
def eintrittsjahr (voll : Nat) (beginn ende : Datum) : Nat := BDG.Urlaub.eintrittsjahrAusmass voll beginn ende

example : eintrittsjahr 200 ⟨2027, 10, 1⟩ ⟨2027, 12, 31⟩ = 50 ∧ eintrittsjahr 200 ⟨2027, 1, 1⟩ ⟨2027, 12, 31⟩ = 200 := by decide +kernel

/-- § 27a Abs 3 VBG: Ging ein Dienst-, Ausbildungs- oder Lehrverhältnis zum Bund unmittelbar voran, zählt dessen Beginn; der dort verbrauchte Urlaub wird
    abgezogen.
    @key p27a/abs3/satz1 @key p27a/abs3/satz2 -/
def eintrittsjahrNachVordienst (voll : Nat) (vorbeginn ende : Datum) (verbraucht : Nat) : Nat :=
  BDG.Urlaub.eintrittsjahrAusmassNachAusbildung voll vorbeginn ende verbraucht

example : eintrittsjahrNachVordienst 200 ⟨2027, 1, 1⟩ ⟨2027, 12, 31⟩ 80 = 120 := by decide +kernel

/-- § 27a Abs 4 VBG: Erhöhung bei verlängertem Dienstplan (§ 48 Abs 6 BDG); ohne ganzzahliges Ergebnis `none`, weil das Gesetz nichts zur Rundung sagt.
    @key p27a/abs4 -/
def verlaengerterDienstplan (voll wochenstunden : Nat) : Option Nat := BDG.Urlaub.ausmassVerlaengerterDienstplan voll wochenstunden

example : verlaengerterDienstplan 200 48 = some 240 ∧ verlaengerterDienstplan 201 41 = none ∧
    verlaengerterDienstplan 200 44 = some 220 ∧ verlaengerterDienstplan 200 30 = some 200 := by decide

/-- § 27a Abs 5 VBG: Verbrauch tageweise; ein Rest aus Abs 2 oder § 27c darf stundenweise verbraucht werden. Angerechnet werden die Stunden laut
    Dienstplan.
    @key p27a/abs5/satz1 @key p27a/abs5/satz2 @key p27a/abs5/satz3 -/
def stundenweise (rest tagesstunden : Nat) (restAusAliquot : Bool) : Bool := BDG.Urlaub.stundenweiserVerbrauch rest tagesstunden restAusAliquot

def verbraucht (dienstplanStundenJeTag : List Nat) : Nat := dienstplanStundenJeTag.sum

example : stundenweise 5 8 true = true ∧ stundenweise 8 8 true = false ∧ verbraucht [8, 0, 4] = 12 := by decide

/-! ## Behinderung (§ 27b) -/

/-- § 27b VBG: Erhöhung um 16 Stunden bei einer Voraussetzung am 1. Juli (Rente, Bescheid nach dem Behinderteneinstellungsgesetz, Gleichstellung), 32 ab 40 %,
    40 ab 50 % Minderung der Erwerbsfähigkeit; blinde Bedienstete jedenfalls 40.
    @key p27b/abs1/satz1 @key p27b/abs1/z1 @key p27b/abs1/z2 @key p27b/abs1/z3 @key p27b/abs1/z4 @key p27b/abs2 @key p27b/abs3 -/
def zusatzurlaub (voraussetzungAmErstenJuli blind : Bool) (minderung : Nat) : Nat :=
  BDG.UrlaubVerbrauch.zusatzurlaub voraussetzungAmErstenJuli blind minderung

example : zusatzurlaub true false 0 = 16 ∧ zusatzurlaub true false 40 = 32 ∧ zusatzurlaub true false 50 = 40 ∧ zusatzurlaub false false 60 = 0 ∧
    zusatzurlaub false true 0 = 40 := by decide

/-! ## Änderung des Ausmaßes (§ 27c) -/

/-- § 27c Abs 1 VBG: Anpassung bei Teilbeschäftigung oder Dienstfreistellung nach § 29g, § 29i (mit § 17 Abs 1 BDG) oder § 29j Abs 3, Bruchteile aufgerundet.
    @key p27c/abs1/satz1 @key p27c/abs1/z1 @key p27c/abs1/z2 @key p27c/abs4 -/
def ausmassBeiAenderung (voll prozent : Nat) (nichtVollbeschaeftigt dienstfreistellung : Bool) : Nat :=
  BDG.Urlaub.ausmassNachAbs1 voll prozent nichtVollbeschaeftigt false dienstfreistellung

example : ausmassBeiAenderung 200 50 true false = 100 ∧ ausmassBeiAenderung 200 75 false true = 150 ∧ ausmassBeiAenderung 200 50 false false = 200 ∧
    ausmassBeiAenderung 200 33 true false = 66 := by decide

/-- § 27c Abs 2 Satz 1 VBG: Bei jeder Änderung Neuberechnung nach dem Jahresdurchschnitt (je Abschnitt Tage und Prozent).
    @key p27c/abs2/satz1 -/
def ausmassDurchschnitt (voll : Nat) (abschnitte : List (Nat × Nat)) : Nat := BDG.Urlaub.ausmassDurchschnitt voll abschnitte

example : ausmassDurchschnitt 200 [(181, 100), (184, 50)] = 150 := by decide +kernel

/-- Zeiten, die nach § 27c Abs 3 das Kalenderjahr verkürzen, und andere. -/
inductive Kuerzungszeit where
  | karenzurlaub
  | ausserdienststellung29h
  | mandat29i
  | dienstfreistellung20a
  | dienstfreistellung29jAbs1oder2
  | familienhospiz29k
  | rehabilitation29p
  | karenzMSchGoderVKG
  /-- Wie eine Karenz nach dem VKG behandelt (§ 29o Abs 6). -/
  | fruehkarenz
  | ungerechtfertigteAbwesenheit
  | erholungsurlaubOderKrankheit
  deriving DecidableEq, Repr

/-- § 27c Abs 3 Z 1 bis 3 VBG: Verkürzt die Zeit das Urlaubsausmaß?
    @key p27c/abs3/satz1 @key p27c/abs3/z1 @key p27c/abs3/z2 @key p27c/abs3/z3 @key p29o/abs6 -/
def verkuerzt : Kuerzungszeit → Bool
  | .erholungsurlaubOderKrankheit => false
  | _ => true

example : verkuerzt .karenzurlaub = true ∧ verkuerzt .ausserdienststellung29h = true ∧ verkuerzt .mandat29i = true ∧
    verkuerzt .dienstfreistellung20a = true ∧ verkuerzt .dienstfreistellung29jAbs1oder2 = true ∧ verkuerzt .familienhospiz29k = true ∧
    verkuerzt .rehabilitation29p = true ∧ verkuerzt .karenzMSchGoderVKG = true ∧ verkuerzt .fruehkarenz = true ∧
    verkuerzt .ungerechtfertigteAbwesenheit = true ∧ verkuerzt .erholungsurlaubOderKrankheit = false := by decide

/-- § 27c Abs 3 Schlussteil und Abs 4 VBG: Ausmaß im um die Tage dieser Zeiten verkürzten Jahr, soweit noch nicht verbraucht, aufgerundet.
    @key p27c/abs3/s1/satz1 -/
def aliquot (ausmass jahrestage : Nat) (zeiten : List (Kuerzungszeit × Nat)) : Nat :=
  BDG.Urlaub.aliquotiert ausmass jahrestage ((zeiten.filter fun z => verkuerzt z.1).map (·.2)).sum

example : aliquot 200 365 [(.karenzurlaub, 31), (.erholungsurlaubOderKrankheit, 100), (.familienhospiz29k, 42)] = 160 ∧ aliquot 200 365 [] = 200 := by
  decide

/-! ## Verbrauch (§§ 27e, 27f, 28) -/

/-- § 27e Abs 1 Satz 2 VBG: Anspruch, die Hälfte ungeteilt zu verbrauchen, soweit keine zwingenden dienstlichen Gründe entgegenstehen.
    @key p27e/abs1/satz2 -/
def haelfteUngeteilt (zwingendeGruende : Wertung) : Gewaehrung := BDG.UrlaubVerbrauch.anspruchHaelfteUngeteilt zwingendeGruende

/-- § 27e Abs 2 VBG: In den ersten sechs Monaten höchstens ein Zwölftel je begonnenem Monat.
    @key p27e/abs2 -/
def sechsMonatsGrenze (jahresausmass stunden : Nat) (beginn tag : Datum) : Bool :=
  BDG.UrlaubVerbrauch.sechsMonatsGrenzeEingehalten jahresausmass stunden beginn tag

/-- § 27e Abs 3 VBG: persönlicher Feiertag: ein Tag je Kalenderjahr, Bekanntgabe spätestens drei Monate vorher.
    @key p27e/abs3/satz1 @key p27e/abs3/satz2 -/
def persoenlicherFeiertag (bereitsFestgelegt : Bool) (bekanntgabe tag : Datum) : Bool :=
  BDG.UrlaubVerbrauch.persoenlicherFeiertagMoeglich bereitsFestgelegt bekanntgabe tag

/-- § 27e Abs 4 VBG: Heranziehung am persönlichen Feiertag nur in den Dienstbereichen des § 48f Abs 2 Z 3 bis 7 und Abs 4 Z 2 BDG oder bei besonderem
    öffentlichem Interesse, und nur, wenn zwingend geboten; das Recht bleibt verbraucht.
    @key p27e/abs4/satz1 @key p27e/abs4/satz2 @key p27e/abs4/satz3 -/
def heranziehung (dienstbereich48f : Bool) (oeffentlichesInteresse zwingendGeboten : Wertung) : Wertung :=
  BDG.UrlaubVerbrauch.heranziehungZulaessig dienstbereich48f oeffentlichesInteresse zwingendGeboten

/-- § 27f VBG: Vorgriff auf den Urlaub des nächsten Jahres auf Antrag bei besonders berücksichtigungswürdigen Umständen („kann“).
    @key p27f/t1 -/
def vorgriff (antrag : Bool) (umstaende : Wertung) : Gewaehrung := BDG.UrlaubVerbrauch.vorgriff antrag umstaende

/-- § 28 Abs 2 VBG: Mehrauslagen nach abändernder Anordnung oder Rückberufung, auch für nahe Angehörige im Haushalt, wenn ihnen ein Urlaub ohne die oder den
    Bediensteten nicht zumutbar ist (`angehoerigeZumutbarOhne`).
    @key p28/abs2/satz1 @key p28/abs2/satz2 -/
def mehrauslagen (aenderungOderRueckruf : Bool) (eigene angehoerige nachRGV : Nat) (angehoerigeZumutbarOhne : Wertung) : Option Nat :=
  BDG.UrlaubVerbrauch.mehrauslagenErsatz aenderungOderRueckruf eigene angehoerige nachRGV angehoerigeZumutbarOhne

example : haelfteUngeteilt .nein = .anspruch ∧ haelfteUngeteilt .ja = .ausgeschlossen ∧
    sechsMonatsGrenze 240 41 ⟨2027, 1, 15⟩ ⟨2027, 2, 15⟩ = false ∧ sechsMonatsGrenze 240 40 ⟨2027, 1, 15⟩ ⟨2027, 2, 15⟩ = true ∧
    persoenlicherFeiertag false ⟨2027, 1, 1⟩ ⟨2027, 4, 1⟩ = true ∧ persoenlicherFeiertag false ⟨2027, 1, 2⟩ ⟨2027, 4, 1⟩ = false ∧
    heranziehung true .nein .ja = .ja ∧ heranziehung false .nein .ja = .nein ∧ vorgriff true .ja = .moeglich ∧ vorgriff false .ja = .ausgeschlossen ∧
    mehrauslagen true 900 200 100 .ja = some 800 ∧ mehrauslagen true 900 200 100 .nein = some 1000 := by decide +kernel

/-! ## Erkrankung im Urlaub (§ 27g) -/

/-- § 27g Abs 1 bis 5 VBG: nicht auf den Urlaub anzurechnende Stunden bei Erkrankung oder Unfall von mehr als drei Tagen, ohne Vorsatz oder grobe
    Fahrlässigkeit, mit unverzüglicher Meldung und Zeugnis; bei Auslandserkrankung mit Bestätigung; nicht bei einer widersprechenden Erwerbstätigkeit als
    Ursache.
    @key p27g/abs1 @key p27g/abs2/satz1 @key p27g/abs2/satz2 @key p27g/abs2/satz3 @key p27g/abs2/satz4 @key p27g/abs2/satz5 @key p27g/abs2/satz6 @key p27g/abs4 @key p27g/abs5 -/
def nichtAngerechnet (k : Krankheit) : Option Nat := BDG.UrlaubVerbrauch.nichtAngerechnet k

/-- § 27g Abs 3 VBG: Für bei einer Dienststelle im Ausland Verwendete, die dort wohnen, zählt deren Staat als Inland.
    @key p27g/abs3 -/
def giltAlsAusland (ausserhalbOesterreichs dortDienstUndWohnsitz : Bool) : Bool :=
  BDG.UrlaubVerbrauch.giltAlsAusland ausserhalbOesterreichs dortDienstUndWohnsitz

/-- § 27g Abs 6 VBG: Abs 1 bis 3 auch bei notwendiger Pflege eines Angehörigen (§ 29f Abs 1 Z 1 und Abs 4) während des Urlaubs, mit Nachweis des Pflegebedarfs.
    @key p27g/abs6 -/
def nichtAngerechnetPflege (k : Krankheit) : Option Nat := BDG.UrlaubVerbrauch.nichtAngerechnetPflege k

example : nichtAngerechnet BDG.UrlaubVerbrauch.musterKrankheit = some 32 ∧
    nichtAngerechnet { BDG.UrlaubVerbrauch.musterKrankheit with dauerTage := 3 } = some 0 ∧
    giltAlsAusland true true = false ∧ giltAlsAusland true false = true ∧
    nichtAngerechnetPflege { BDG.UrlaubVerbrauch.musterKrankheit with vorsatzOderGrob := .ja } = none := by decide

/-! ## Verfall (§ 27h) -/

/-- § 27h Abs 1 bis 3 VBG: Ist der nicht verbrauchte Urlaub am Tag `tag` verfallen? Ende mit dem 31. Dezember des Folgejahres, bei Hinderung durch dienstliche
    Gründe, Krankheit, Unfall oder Beschäftigungsverbot ein Jahr später, um die Karenzzeit nach MSchG oder VKG hinausgeschoben; ohne rechtzeitigen,
    unmissverständlichen und nachweislichen Hinweis nach § 5b Abs 1a kein Verfall.
    @key p27h/abs1/satz1 @key p27h/abs1/satz2 @key p27h/abs2 @key p27h/abs3 -/
def verfallen (urlaubsjahr : Nat) (verhindert hingewirkt : Wertung) (karenzTage : Nat) (tag : Datum) : Wertung :=
  BDG.UrlaubVerbrauch.verfallen urlaubsjahr verhindert hingewirkt karenzTage tag

example : verfallen 2027 .nein .ja 0 ⟨2028, 12, 31⟩ = .nein ∧ verfallen 2027 .nein .ja 0 ⟨2029, 1, 1⟩ = .ja ∧
    verfallen 2027 .ja .ja 0 ⟨2029, 12, 31⟩ = .nein ∧ verfallen 2027 .nein .nein 0 ⟨2035, 1, 1⟩ = .nein ∧
    verfallen 2027 .nein .ja 60 ⟨2029, 3, 2⟩ = .ja := by decide +kernel

/-- Befund: Ohne Hinweis der oder des Vorgesetzten verfällt der Urlaub nicht. -/
theorem vbg_ohne_hinweis_kein_verfall (j k : Nat) (t : Datum) (v : Wertung) : verfallen j v .nein k t = .nein := by
  have h : ∀ x : Wertung, x.und .nein = .nein := fun x => by cases x <;> rfl
  exact h _

/-! ## Ersatzleistung bei Ende des Dienstverhältnisses (§ 28b) -/

/-- § 28b Abs 2 Z 1 bis 4 VBG: Bemessungsbasis in Sechstelcent: Monatsentgelt samt Zulagen nach § 8a Abs 1, ein Sechstel davon als aliquote Sonderzahlungen,
    Kinderzuschuss und pauschalierte Nebengebühren, die auch im Urlaub gebührt hätten (je für den Zeitraum des gesamten Urlaubs).
    @key p28b/abs2/satz1 @key p28b/abs2/satz2 @key p28b/abs2/z1 @key p28b/abs2/z2 @key p28b/abs2/z3 @key p28b/abs2/z4/satz1 -/
def basisSechstel (entgeltUndZulagen kinderzuschuss nebengebuehren : Nat) : Nat :=
  7 * entgeltUndZulagen + 6 * (kinderzuschuss + nebengebuehren)

example : basisSechstel 600 50 20 = 4620 := by decide

/-- Das Ende eines Dienstverhältnisses mit offenem Urlaub des laufenden Jahres. -/
structure Urlaubsende where
  /-- Urlaubsausmaß des Kalenderjahres in Stunden. -/
  vollStunden : Nat
  /-- Tage der Dienstzeit im Kalenderjahr. -/
  dienstTage : Nat
  /-- Tage des Kalenderjahres. -/
  jahrTage : Nat
  /-- Verbrauchte Urlaubsstunden dieses Jahres. -/
  verbrauchtStunden : Nat
  /-- Bemessungsbasis in Sechstelcent (`basisSechstel`). -/
  basisSechstel : Nat
  /-- Übernahme in ein öffentlich-rechtliches Dienstverhältnis zum Bund. -/
  uebernahme : Bool
  /-- Unberechtigter vorzeitiger Austritt. -/
  unberechtigterAustritt : Bool
  /-- Wochendienstzeit nach dem durchschnittlichen Beschäftigungsausmaß des Jahres. -/
  wochenstunden : Nat

/-- Das dem Verhältnis zugrunde liegende Urlaubsausmaß: das volle, beim unberechtigten Austritt das Vierfache der Wochendienstzeit (Abs 2a).
    @key p28b/abs2a -/
def grundStunden (u : Urlaubsende) : Nat := if u.unberechtigterAustritt then 4 * u.wochenstunden else u.vollStunden

/-- § 28b Abs 1 bis 3 VBG: Ersatzleistung für das laufende Jahr als Bruch (Cent: Zähler, Nenner): Basis mal dem Verhältnis des aliquoten, um den
    verbrauchten Urlaub verminderten Ausmaßes zum vollen. Bei Übernahme in ein öffentlich-rechtliches Dienstverhältnis zum Bund nichts; ohne Ausmaß
    keine Antwort.
    @key p28b/abs1/satz1 @key p28b/abs1/satz2 @key p28b/abs2/z4/satz2 @key p28b/abs3 -/
def ersatzleistung (u : Urlaubsende) : Option (Nat × Nat) :=
  if u.uebernahme then some (0, 1)
  else if grundStunden u = 0 || u.jahrTage = 0 then none
  else some (u.basisSechstel * (grundStunden u * u.dienstTage - u.verbrauchtStunden * u.jahrTage), 6 * (grundStunden u * u.jahrTage))

def musterEnde : Urlaubsende :=
  { vollStunden := 200, dienstTage := 73, jahrTage := 365, verbrauchtStunden := 10, basisSechstel := 4200, uebernahme := false,
    unberechtigterAustritt := false, wochenstunden := 40 }

example : ersatzleistung musterEnde = some (4200 * 10950, 438000) ∧
    ersatzleistung { musterEnde with uebernahme := true } = some (0, 1) ∧
    ersatzleistung { musterEnde with vollStunden := 0 } = none ∧ ersatzleistung { musterEnde with jahrTage := 0 } = none ∧
    ersatzleistung { musterEnde with unberechtigterAustritt := true } = some (4200 * 8030, 350400) ∧
    ersatzleistung { musterEnde with verbrauchtStunden := 100 } = some (0, 438000) := by decide

/-- § 28b Abs 4 VBG: Über das aliquote Ausmaß hinaus Verbrauchtes ist nur bei unberechtigtem Austritt oder verschuldeter Entlassung zurückzuzahlen.
    @key p28b/abs4/satz1 @key p28b/abs4/z1 @key p28b/abs4/z2 -/
def rueckzahlungspflicht (unberechtigterAustritt verschuldeteEntlassung : Bool) : Bool := unberechtigterAustritt || verschuldeteEntlassung

example : rueckzahlungspflicht true false = true ∧ rueckzahlungspflicht false true = true ∧ rueckzahlungspflicht false false = false := by decide

/-- § 28b Abs 5 VBG: Ersatzleistung für Resturlaub aus früheren Jahren: die Bezüge, die bei Verbrauch im Entstehungsjahr zugekommen wären (Eingabe, nach der
    Stellung am Jahresende); für verfallenen Urlaub nichts.
    @key p28b/abs5/satz1 @key p28b/abs5/satz2 @key p28b/abs5/satz3 -/
def ersatzVorjahr (istVerfallen : Wertung) (bezuege : Nat) : Option Nat :=
  match istVerfallen with
  | .ja => some 0
  | .nein => some bezuege
  | .offen => none

example : ersatzVorjahr .ja 500 = some 0 ∧ ersatzVorjahr .nein 500 = some 500 ∧ ersatzVorjahr .offen 500 = none := by decide

/-- Befund: Für verfallenen Urlaub gibt es keine Ersatzleistung. -/
theorem vbg_verfallener_urlaub_ohne_ersatz (b : Nat) : ersatzVorjahr .ja b = some 0 := rfl

/-- Die Beendigungsarten des § 28b Abs 6. -/
inductive Beendigungsart where
  | entlassungOhneVerschulden
  | begruendeterAustritt
  | kuendigungDienstgeber
  | einvernehmlich
  | andere
  deriving DecidableEq, Repr

/-- § 28b Abs 6 VBG: Welches Beschäftigungsausmaß gilt für die Berechnung? Endet das Dienstverhältnis während einer Teilzeit nach MSchG, VKG oder § 50e BDG auf
    eine der vier Arten, das im Entstehungsjahr überwiegend maßgebende, sonst das am Ende.
    @key p28b/abs6/satz1 @key p28b/abs6/z1 @key p28b/abs6/z2 @key p28b/abs6/z3 @key p28b/abs6/z4 @key p28b/abs6/s1 -/
def massgebendesAusmass (teilzeit : Bool) (art : Beendigungsart) (amEnde ueberwiegend : Nat) : Nat :=
  if teilzeit && art != .andere then ueberwiegend else amEnde

example : massgebendesAusmass true .entlassungOhneVerschulden 50 100 = 100 ∧ massgebendesAusmass true .begruendeterAustritt 50 100 = 100 ∧
    massgebendesAusmass true .kuendigungDienstgeber 50 100 = 100 ∧ massgebendesAusmass true .einvernehmlich 50 100 = 100 ∧
    massgebendesAusmass true .andere 50 100 = 50 ∧ massgebendesAusmass false .einvernehmlich 50 100 = 50 := by decide

/-! ## Heimaturlaub (§ 29) -/

/-- § 29 Abs 1 und 8 VBG: Wer an einer Dienststelle des Bundes außerhalb Europas oder als Vertretung Österreichs bei einer zwischenstaatlichen Einrichtung außerhalb
    Europas verwendet wird, außer bei Entsendung nach dem KSE-BVG.
    @key p29/abs1 @key p29/abs8 -/
def heimaturlaubPersonenkreis (ausserhalbEuropas dienststelleOderVertreter kseEntsendung : Bool) : Bool :=
  BDG.UrlaubVerbrauch.unterfaellt73 ausserhalbEuropas dienststelleOderVertreter kseEntsendung

/-- § 29 Abs 2 und 4 VBG: Heimaturlaub (240, an fünf Orten 320 Stunden) anstelle des Erholungsurlaubs nach der ununterbrochenen Verwendung (12, 18 oder 24 Monate
    nach dem Dienstort); ein Karenzurlaub unterbricht.
    @key p29/abs2/satz1 @key p29/abs2/z1 @key p29/abs2/z2 @key p29/abs2/z3 @key p29/abs2/s1 @key p29/abs4 -/
def heimaturlaub (unter29 : Bool) (ort : String) (monateUnunterbrochen : Nat) : Nat :=
  BDG.UrlaubVerbrauch.heimaturlaubAnspruch unter29 ort monateUnunterbrochen

/-- § 29 Abs 3 VBG: Bei Versetzung an einen anderen außereuropäischen Ort wird die Restzeit im Verhältnis der Solldauern angerechnet (Bruch).
    @key p29/abs3 -/
def angerechneteRestzeit (restMonate : Nat) (altOrt neuOrt : String) : Nat × Nat := BDG.UrlaubVerbrauch.angerechneteMonate restMonate altOrt neuOrt

/-- § 29 Abs 5 VBG: Versetzung nach Europa vor Ablauf: aliquoter Heimaturlaub nach mindestens acht Monaten (Orte der Z 1) oder einem Jahr (Bruch).
    @key p29/abs5 -/
def aliquoterHeimaturlaub (ort : String) (monate : Nat) : Nat × Nat := BDG.UrlaubVerbrauch.aliquoterHeimaturlaub ort monate

/-- § 29 Abs 6 VBG: Verbrauchter Erholungsurlaub desselben Jahres wird abgezogen.
    @key p29/abs6 -/
def heimaturlaubNachAbzug (ausmass verbrauchtStunden : Nat) : Nat := BDG.UrlaubVerbrauch.heimaturlaubNachAbzug ausmass verbrauchtStunden

example : heimaturlaubPersonenkreis true true false = true ∧ heimaturlaubPersonenkreis true true true = false ∧
    heimaturlaub true "Bangkok" 12 = 240 ∧ heimaturlaub true "Bangkok" 11 = 0 ∧ heimaturlaub true "Riyadh" 12 = 320 ∧
    angerechneteRestzeit 6 "Bangkok" "Tokio" = (108, 12) ∧ aliquoterHeimaturlaub "Bangkok" 8 = (1920, 12) ∧
    heimaturlaubNachAbzug 240 40 = 200 := by decide

/-! ## Sonderurlaub (§ 29a) -/

/-- § 29a VBG: Sonderurlaub auf Ansuchen („kann“) aus wichtigen persönlichen oder familiären Gründen, ohne zwingende dienstliche Erfordernisse, in angemessener
    Dauer, im Jahr höchstens die auf zwölf Wochen entfallende Dienstzeit; volle Bezüge.
    @key p29a/abs1 @key p29a/abs2 @key p29a/abs3 @key p29a/abs4 -/
def sonderurlaub (ansuchen : Bool) (anlass zwingendeErfordernisse angemessen : Wertung) (bisherStunden neuStunden wochenStunden : Nat) :
    BDG.Karenzurlaub.Sonderurlaub :=
  BDG.Karenzurlaub.sonderurlaub ansuchen anlass zwingendeErfordernisse angemessen bisherStunden neuStunden wochenStunden

example : sonderurlaub true .ja .nein .ja 400 80 40 = ⟨.moeglich, 100⟩ ∧ (sonderurlaub true .ja .nein .ja 401 80 40).ausgang = .ausgeschlossen ∧
    (sonderurlaub true .offen .nein .ja 0 8 40).ausgang = .offen ∧ (sonderurlaub false .ja .nein .ja 0 8 40).ausgang = .ausgeschlossen := by decide

/-! ## Nicht gerechnet

@nicht-modelliert p27c/abs2/satz2: Ansprüche aus früheren Jahren bleiben unberührt; die Neuberechnung betrifft nur das laufende Jahr
@nicht-modelliert p27c/abs3/s1/satz2: Die Kürzung läuft ab Verfügung (Z 1) oder Antritt (Z 2); der Aufrufer zählt die Abzugstage entsprechend
@nicht-modelliert p27e/abs1/satz1: Abwägung der dienstlichen Interessen mit den persönlichen Verhältnissen bei der Vereinbarung, ohne Rechtsfolge im Einzelfall
@nicht-modelliert p27e/abs1/satz3: Anmerkung des RIS (Abs 1a außer Kraft), kein Normsatz
@nicht-modelliert p28/abs1/satz1: Vorbehalt einer abändernden Anordnung aus besonderen dienstlichen Rücksichten; die Rechtsfolge steht in Abs 2
@nicht-modelliert p28/abs1/satz2: Ordnungsvorschrift: Antritt oder Fortsetzung, sobald der Dienst es zulässt
@nicht-modelliert p28b/abs7: Bei Tod steht die Ersatzleistung (Abs 1, 2, 2a, 5, 6) den Erben zu; wer sie bekommt, ändert den Betrag nicht
@nicht-modelliert p28b/abs8: Neubemessung vor dem Gesetz BGBl. I Nr. 64/2016 bemessener Ersatzleistungen auf Antrag (Übergang)
@nicht-modelliert p29/abs7: Verweis auf § 27a Abs 4 und 5, §§ 27b, 27c, 27e Abs 1 und 27f bis 28; die Funktionen gelten auch für den Heimaturlaub
-/

end AustrianLawLean.VBG.Urlaub

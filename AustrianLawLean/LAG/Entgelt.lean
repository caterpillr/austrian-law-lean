import AustrianLawLean.ABGB.DienstvertragEntgelt
import AustrianLawLean.EO.Kontenschutz292i
import AustrianLawLean.Grundlagen.Fristende

/-!
# Landarbeitsgesetz 2021: Entgelt, Vorschuss, Abrechnung, Sonderzahlungen, Deputate, Land (§§ 14 bis 19, 22 LAG)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, Landarbeitsgesetz 2021 (LAG, Gesetzesnummer `20011524`), CC BY 4.0. § 14 (`NOR40232633`), § 15 (`NOR40232634`),
§ 16 (`NOR40232635`), § 17 (`NOR40232636`), § 18 (`NOR40232637`), § 19 (`NOR40232638`), § 22 (`NOR40232641`). Seit 1. Juli 2021 (§ 430 Abs 1). Das LAG hat für diese
Bestimmungen keine Übergangsregel; Ansprüche aus den früheren Landarbeitsordnungen bleiben nach § 428 Abs 1 aufrecht.

Zitate:
* **§ 14 Abs 3:** „Auf jeden Fall wird das bereits verdiente Entgelt mit der Beendigung des Arbeitsverhältnisses fällig. Lohnrückbehaltungen sind unzulässig. Eine Aufrechnung gegenüber einer Lohnforderung kann nur im Umfang des § 293 Abs. 3 der Exekutionsordnung, RGBl. Nr. 79/1896, erfolgen.“
* **§ 14 Abs 4:** „Bei jeder Art der Entlohnung ist Arbeitnehmerinnen und Arbeitnehmern auf Verlangen ein der geleisteten Arbeit und den Auslagen entsprechender Vorschuss vor Fälligkeit der Entlohnung zu gewähren.“
* **§ 18 Abs 2:** „Beginnt oder endet das Arbeitsverhältnis während des Kalenderjahres, so gebühren die Sonderzahlungen (Abs. 1) entsprechend der im Kalenderjahr zurückgelegten Dienstzeit anteilsmäßig. Die Arbeitnehmerinnen und Arbeitnehmer verlieren jedoch diese Ansprüche, wenn sie ohne wichtigen Grund vorzeitig austreten.“

## Rechtsprechung

Nicht tragend: Das Modell rechnet nur den Wortlaut. OGH-Rechtssätze im RIS (Justiz) je Paragraph unter „LAG §…“ am 2027-01-01 abgefragt, VwGH und VfGH nicht. Für §§ 14 bis 19 und 22 kein Treffer.

## Spannungen

* **Art:** Ergänzung. **Wortlaut:** § 14 Abs 3 beschränkt die Aufrechnung „gegenüber einer Lohnforderung“ auf den Umfang des § 293 Abs 3 EO; dieser Absatz regelt aber nur den der Exekution entzogenen Teil. **Modell:**
  für den unpfändbaren Teil `EO.Kontenschutz292i.aufrechnung293`, für den pfändbaren Teil `nichtGeregelt` (Lesart, ob dort anderes gilt, bleibt offen).
* **Art:** Ergänzung. **Wortlaut:** § 18 Abs 2 nennt nur den Austritt ohne wichtigen Grund als Verlustfall; die verschuldete Entlassung nennt er nicht. **Modell:** anteiliger Anspruch nach Satz 1.

## Vergleich mit anderen Gesetzen

§ 14 Abs 3 Satz 1 gleicht § 1154 Abs 3 ABGB (`ABGB.DienstvertragEntgelt.faelligkeitstag1154`). § 14 Abs 4 weicht von § 1154a ABGB ab (dort nur Stück- oder Einzelentlohnte). § 14 Abs 7 ähnelt § 16 AngG. § 15
gleicht § 2g AVRAG (nur „Grundlohn“ statt „Grundgehalt oder -lohn“), § 16 gleicht § 3 Abs 2 LSD-BG. § 17 weicht von § 1154 Abs 2 ABGB ab (nach Tagen bemessener Barlohn wöchentlich).

## Nicht modelliert

* `@nicht-modelliert 20011524/p14/abs1/satz1: Vereinbarung über Höhe und Art, Eingabe`
* `@nicht-modelliert 20011524/p14/abs1/satz2: angemessenes Entgelt nach Ortsgebrauch, Wertung ohne Rechengröße`
* `@nicht-modelliert 20011524/p14/abs2/satz2: Beispiele für Naturalbezüge`
* `@nicht-modelliert 20011524/p14/abs3/satz2: Lohnrückbehalt unzulässig, ohne Eingabe`
* `@nicht-modelliert 20011524/p15/t1/satz2: Bemessung der Entgeltbestandteile aus dem Ist-Grundlohn, soweit der Kollektivvertrag nichts anderes vorsieht (Inhalt des Kollektivvertrags)`
* `@nicht-modelliert 20011524/p18/abs1: Anspruch auf Urlaubszuschuss und Weihnachtsgeld ohne Höhe; Anteil in Abs 2`
* `@nicht-modelliert 20011524/p19/abs1/satz1: Beschaffenheit der Deputate, Verpflichtung ohne Rechengröße`
* `@nicht-modelliert 20011524/p19/abs1/satz2: Deputate in der Regel monatlich im Vorhinein, vorbehaltlich Vereinbarung und Art`
* `@nicht-modelliert 20011524/p19/abs1/satz3: Ablöse in Geld nur einvernehmlich, Eingabe`
* `@nicht-modelliert 20011524/p19/abs2: Rücksichtnahme auf Familienangehörige, Wertung ohne Rechtsfolge in Zahlen`
* `@nicht-modelliert 20011524/p22/abs1: Art und Ausmaß nach Vereinbarung oder Ortsgebrauch`
* `@nicht-modelliert 20011524/p22/abs3/satz2: Vergütung in Geld statt Ernteertrag kann vereinbart werden`

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 14 bis 19, 22 LAG (Fälligkeit, Vorschuss, Abrechnung, Sonderzahlungen, Deputate, Land) | `lag_vorschuss_jede_entlohnung`, `lag_sonderzahlung_beendigung`, `lag_barlohn_faelligkeit`, `lag_ernteanteil_grenzen`

namespace AustrianLawLean.LAG.Entgelt

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open EO.Kontenschutz292i (Gegenforderung293 aufrechnung293)

/-- § 14 Abs 2 Satz 1: Zum Entgelt gehören Barlohn und Naturalbezüge (in Cent, Naturalien zum Bewertungssatz).
    @key 20011524/p14/abs2/satz1 -/
def gesamtentgeltCent (barCent naturalCent : Nat) : Nat := barCent + naturalCent

/-- § 14 Abs 3 Satz 1: Bereits verdientes Entgelt wird spätestens mit der Beendigung fällig (Lesart wie § 1154 Abs 3 ABGB): der frühere der Tage `regulaer` und `beendigung`.
    @key 20011524/p14/abs3/satz1 -/
def faelligkeitstag (regulaer : Nat) (beendigung : Option Nat) : Nat := ABGB.DienstvertragEntgelt.faelligkeitstag1154 regulaer beendigung

/-- § 14 Abs 3 Satz 3: Aufrechnung gegen eine Lohnforderung: gegen den unpfändbaren Teil nur nach § 293 Abs 3 EO; für den pfändbaren Teil sagt das Modell nichts (Spannungen).
    @key 20011524/p14/abs3/satz3 -/
def aufrechnung (unpfaendbarerTeil sondervorschrift : Bool) (g : Gegenforderung293) : ZPO.Prozessfaehigkeit.Ausgang :=
  if unpfaendbarerTeil then aufrechnung293 sondervorschrift g else .nichtGeregelt

/-- § 14 Abs 4: Vorschuss in Höhe von geleisteter Arbeit und Auslagen bei **jeder** Art der Entlohnung, auf Verlangen und vor Fälligkeit. `none`: nicht verlangt oder schon fällig (dann geht es um das Entgelt selbst).
    @key 20011524/p14/abs4 -/
def vorschussCent (verlangt faellig : Bool) (wertArbeitCent auslagenCent : Nat) : Option Nat :=
  if !verlangt || faellig then none else some (wertArbeitCent + auslagenCent)

/-- § 14 Abs 5: Ist die Abrechnung ordnungsgemäß? Bei Fälligkeit, schriftlich (auch elektronisch bereitgestellt), übersichtlich, nachvollziehbar und vollständig für Entgelt und Aufwandsentschädigungen.
    @key 20011524/p14/abs5 -/
def abrechnungOrdnungsgemaess (beiFaelligkeit schriftlichOderElektronisch uebersichtlich nachvollziehbar vollstaendig : Bool) : Bool :=
  beiFaelligkeit && schriftlichOderElektronisch && uebersichtlich && nachvollziehbar && vollstaendig

/-- § 14 Abs 6: Darf ein Kollektivvertrag von der Abrechnungspflicht abweichen? Nur für Betriebe mit weniger als fünf Arbeitnehmerinnen und Arbeitnehmern.
    @key 20011524/p14/abs6 -/
def kvDarfVonAbrechnungAbweichen (beschaeftigte : Nat) : Bool := decide (beschaeftigte < 5)

/-- § 14 Abs 7: Anteil einer periodischen Remuneration bei Beginn oder Ende während des Jahres: im Verhältnis zurückgelegter Arbeitszeit zur Arbeitsperiode (gleiche Einheit). `none`: Periode 0 oder mehr zurückgelegt als die Periode.
    @key 20011524/p14/abs7 -/
def anteilsBetragCent (betragCent periode zurueckgelegt : Nat) : Option Nat :=
  if periode = 0 || periode < zurueckgelegt then none else some (betragCent * zurueckgelegt / periode)

/-- § 15 Satz 1: Nennt Vertrag oder Dienstschein eine Gesamtsumme ohne betragsmäßigen Grundlohn, besteht zwingend Anspruch auf den Ist-Grundlohn (ortsüblich mit Überzahlungen). `none`: § 15 greift nicht.
    @key 20011524/p15/t1/satz1 -/
def istGrundlohnAnspruch (gesamtsummeMitBestandteilen grundlohnBeziffert : Bool) (istGrundlohnCent : Nat) : Option Nat :=
  if gesamtsummeMitBestandteilen && !grundlohnBeziffert then some istGrundlohnCent else none

/-- § 16: Arbeitgeberin bzw. Arbeitgeber ohne Sitz in Österreich und nicht Mitglied einer kollektivvertragsfähigen Körperschaft, gewöhnlicher Arbeitsort in Österreich: Anspruch mindestens auf das am Arbeitsort übliche Entgelt.
    @key 20011524/p16 -/
def auslandsArbeitgeberMindestens (ohneSitz nichtMitglied arbeitsortOesterreich : Bool) (vereinbartCent vergleichCent : Nat) : Option Nat :=
  if ohneSitz && nichtMitglied && arbeitsortOesterreich then some (max vereinbartCent vergleichCent) else none

/-- Auszahlungsrhythmus (§ 17 Abs 1). -/
inductive Rhythmus where
  | vereinbart
  | woechentlichImNachhinein
  | monatlichImNachhinein
  deriving DecidableEq, Repr

/-- § 17 Abs 1: Ohne Vereinbarung wird ein nach Tagen bemessener Barlohn wöchentlich, alles andere monatlich im Nachhinein bezahlt.
    @key 20011524/p17/abs1 -/
def barlohnRhythmus (vereinbart nachTagenBemessen : Bool) : Rhythmus :=
  if vereinbart then .vereinbart else if nachTagenBemessen then .woechentlichImNachhinein else .monatlichImNachhinein

/-- § 17 Abs 2: Akkord- und Leistungsentgelte sind ohne Vereinbarung nach Fertigstellung fällig und spätestens binnen zwei Wochen zu zahlen. Fällt der letzte Tag auf ein Wochenende oder einen Feiertag, sind beide Lesarten offen.
    @key 20011524/p17/abs2/satz1 -/
def akkordRechtzeitig (fertig gezahlt : Datum) : Wertung := Fristende.rechtzeitigMitOderOhneVerschiebung (fertig.plusTage 14) gezahlt

/-- § 17 Abs 2 Satz 2: Der Vorschuss nach § 14 Abs 4 bleibt auch bei Akkord möglich.
    @key 20011524/p17/abs2/satz2 -/
def akkordVorschussCent (verlangt faellig : Bool) (wertArbeitCent auslagenCent : Nat) : Option Nat := vorschussCent verlangt faellig wertArbeitCent auslagenCent

/-- Wie das Arbeitsverhältnis endet (oder beginnt). -/
inductive Ende where
  /-- Laufendes Verhältnis, neu begonnen, oder jedes Ende außer dem grundlosen Austritt (Kündigung, Entlassung auch mit Verschulden, begründeter Austritt, Zeitablauf, Einvernehmen). -/
  | anderes
  /-- Vorzeitiger Austritt ohne wichtigen Grund. -/
  | austrittOhneGrund
  deriving DecidableEq, Repr

/-- § 18 Abs 2: Anteil der Sonderzahlungen bei Beginn oder Ende im Kalenderjahr: nach zurückgelegter Dienstzeit; beim grundlosen Austritt keine. `jahresbetragCent` folgt aus Kollektivvertrag oder Vertrag; `none`: unmögliche Tageszahlen.
    @key 20011524/p18/abs2 -/
def sonderzahlungCent (e : Ende) (jahresbetragCent tageImJahr dienstTage : Nat) : Option Nat :=
  if e = .austrittOhneGrund then some 0 else anteilsBetragCent jahresbetragCent tageImJahr dienstTage

/-- § 18 Abs 3: Darf der Kollektivvertrag eine Pauschale vorsehen? Nur für Beschäftigung von höchstens drei Monaten im Kalenderjahr zu Erntearbeiten.
    @key 20011524/p18/abs3 -/
def kvPauschaleMoeglich (zuErntearbeiten : Bool) (monateImKalenderjahr : Nat) : Bool := zuErntearbeiten && decide (monateImKalenderjahr ≤ 3)

/-- § 19 Abs 3 Satz 1: Bei Lösung vor Ablauf der vereinbarten Dauer Deputate im Verhältnis der zurückgelegten Dienstzeit.
    @key 20011524/p19/abs3/satz1 -/
def deputatAnteil (mengeDerGanzenDauer dauer zurueckgelegt : Nat) : Option Nat := anteilsBetragCent mengeDerGanzenDauer dauer zurueckgelegt

/-- Wie Deputate geleistet werden (§ 19 Abs 3 Satz 2). -/
inductive Leistung where
  | inNatur
  | geldwert
  deriving DecidableEq, Repr

/-- § 19 Abs 3 Satz 2: Ist die Leistung in Natur nicht möglich, ist der Geldwert zu vergüten.
    @key 20011524/p19/abs3/satz2 -/
def deputatForm (inNaturMoeglich : Bool) : Leistung := if inNaturMoeglich then .inNatur else .geldwert

/-- § 19 Abs 4: Deputate bei Teilzeit im Verhältnis der regelmäßig geleisteten Arbeitszeit zur Normalarbeitszeit (§ 30 Abs 1 Z 1 bis 3). `none`: Arbeitszeit über der Normalarbeitszeit oder Normalarbeitszeit 0.
    @key 20011524/p19/abs4 -/
def deputatTeilzeit (mengeVoll arbeitsMinuten normalMinuten : Nat) : Option Nat := anteilsBetragCent mengeVoll normalMinuten arbeitsMinuten

/-- § 22 Abs 2: Deputatgrundstück und Ende vor der Ernte: der Anteil im Verhältnis der Dienstzeit zur Nutzungsdauer; der volle Ertrag, wenn allein die Arbeitnehmerin bzw. der Arbeitnehmer bestellt hat.
    @key 20011524/p22/abs2 -/
def ernteanteil (ertragCent dienstzeit nutzungsdauer : Nat) (alleinBestellt : Bool) : Option Nat :=
  if alleinBestellt then some ertragCent else anteilsBetragCent ertragCent nutzungsdauer dienstzeit

/-- § 22 Abs 3 Satz 1: Der Anteil wird bei früherer Auflösung zwei Wochen nach Einbringung der Ernte fällig.
    @key 20011524/p22/abs3/satz1 -/
def ernteanteilFaellig (einbringung : Datum) : Datum := einbringung.plusTage 14

/-! ## Sätze -/

/-- Befund (§ 14 Abs 4 gegen § 1154a ABGB): Auch wer nicht nach Stück oder Einzelleistung entlohnt wird, kann nach dem LAG einen Vorschuss verlangen, nach dem ABGB-Modell nicht. -/
theorem lag_vorschuss_jede_entlohnung :
    vorschussCent true false 10000 500 = some 10500 ∧ ABGB.DienstvertragEntgelt.vorschuss1154a false false 10000 500 = none ∧
    vorschussCent false false 10000 500 = none ∧ vorschussCent true true 10000 500 = none ∧
    akkordVorschussCent true false 10000 500 = some 10500 ∧ akkordVorschussCent false false 10000 500 = none ∧
    akkordVorschussCent true true 10000 500 = none := by decide

/-- Befund (§ 18 Abs 2): Nach 182 von 365 Tagen 1 495,89 Euro von 3 000 Euro; beim grundlosen Austritt null; bei jeder anderen Beendigung, auch verschuldeter Entlassung, der Anteil. -/
theorem lag_sonderzahlung_beendigung :
    sonderzahlungCent .anderes 300000 365 182 = some 149589 ∧ sonderzahlungCent .austrittOhneGrund 300000 365 182 = some 0 ∧
    sonderzahlungCent .anderes 300000 365 365 = some 300000 ∧ sonderzahlungCent .anderes 300000 365 366 = none ∧
    sonderzahlungCent .anderes 300000 0 0 = none ∧
    kvPauschaleMoeglich true 3 = true ∧ kvPauschaleMoeglich true 4 = false ∧ kvPauschaleMoeglich false 2 = false := by decide

/-- Befund (§ 17): Tageslohn wöchentlich, sonstiges monatlich; Akkordlohn binnen zwei Wochen (Fertigstellung 1. März 2027, letzter Tag 15. März). -/
theorem lag_barlohn_faelligkeit :
    barlohnRhythmus false true = .woechentlichImNachhinein ∧ barlohnRhythmus false false = .monatlichImNachhinein ∧ barlohnRhythmus true true = .vereinbart ∧
    akkordRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ = .ja ∧ akkordRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 16⟩ = .nein ∧
    akkordRechtzeitig ⟨2027, 1, 2⟩ ⟨2027, 1, 18⟩ = .offen := by decide +kernel

/-- Befund (§ 22 Abs 2, Abs 3): Anteil nach Dienstzeit, bei eigener Bestellung voll; Fälligkeit zwei Wochen nach der Ernte. -/
theorem lag_ernteanteil_grenzen :
    ernteanteil 100000 3 6 false = some 50000 ∧ ernteanteil 100000 3 6 true = some 100000 ∧ ernteanteil 100000 7 6 false = none ∧
    ernteanteilFaellig ⟨2027, 9, 1⟩ = ⟨2027, 9, 15⟩ := by decide +kernel

/-- Befund: Weitere Ausgänge der §§ 14, 15, 16, 19. -/
theorem lag_entgelt_beispiele :
    gesamtentgeltCent 150000 20000 = 170000 ∧ faelligkeitstag 30 (some 15) = 15 ∧ faelligkeitstag 10 (some 15) = 10 ∧ faelligkeitstag 30 none = 30 ∧
    aufrechnung false false .vorschuss = .nichtGeregelt ∧ aufrechnung true false .andere = .ausgeschlossen ∧
    aufrechnung true false .vorschuss = .nichtGeregelt ∧ aufrechnung true true .andere = .nichtGeregelt ∧
    abrechnungOrdnungsgemaess true true true true true = true ∧ abrechnungOrdnungsgemaess false true true true true = false ∧
    abrechnungOrdnungsgemaess true false true true true = false ∧ abrechnungOrdnungsgemaess true true false true true = false ∧
    abrechnungOrdnungsgemaess true true true false true = false ∧ abrechnungOrdnungsgemaess true true true true false = false ∧
    kvDarfVonAbrechnungAbweichen 4 = true ∧ kvDarfVonAbrechnungAbweichen 5 = false ∧
    anteilsBetragCent 1000 12 6 = some 500 ∧ anteilsBetragCent 1000 12 12 = some 1000 ∧ anteilsBetragCent 1000 12 13 = none ∧
    istGrundlohnAnspruch true false 250000 = some 250000 ∧ istGrundlohnAnspruch true true 250000 = none ∧ istGrundlohnAnspruch false false 250000 = none ∧
    auslandsArbeitgeberMindestens true true true 100 200 = some 200 ∧ auslandsArbeitgeberMindestens true true true 300 200 = some 300 ∧
    auslandsArbeitgeberMindestens false true true 100 200 = none ∧ auslandsArbeitgeberMindestens true false true 100 200 = none ∧
    auslandsArbeitgeberMindestens true true false 100 200 = none ∧
    deputatAnteil 120 12 3 = some 30 ∧ deputatForm true = .inNatur ∧ deputatForm false = .geldwert ∧
    deputatTeilzeit 100 1200 2400 = some 50 ∧ deputatTeilzeit 100 2401 2400 = none ∧ deputatTeilzeit 100 0 0 = none := by decide

end AustrianLawLean.LAG.Entgelt

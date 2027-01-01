import AustrianLawLean.LAG.SceGeltung
import AustrianLawLean.ArbVG.SeBeschluesse221
import AustrianLawLean.ArbVG.SeVereinbarung228

/-!
# Landarbeitsgesetz 2021: Europäische Genossenschaft, Verhandlungen und Vereinbarungen (§§ 382 bis 393 LAG)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, Landarbeitsgesetz 2021 (LAG, Gesetzesnummer `20011524`), CC BY 4.0. § 382 (`NOR40233001`), § 383 (`NOR40233002`), § 384 (`NOR40233003`), § 385 (`NOR40233004`), § 386 (`NOR40233005`), § 387 (`NOR40233006`), § 388 (`NOR40233007`), § 389 (`NOR40233008`), § 390 (`NOR40233009`), § 391 (`NOR40233010`), § 392 (`NOR40233011`), § 393 (`NOR40233012`).

Zeitliche Geltung: seit 1. Juli 2021 (§ 430 Abs 1).

Zitate:
* **§ 388 Abs 1:** „Die Verhandlungen zum Abschluss einer Vereinbarung gemäß den §§ 392 oder 393 sind binnen sechs Monaten ab der Konstituierung des besonderen Verhandlungsgremiums abzuschließen.“
* **§ 385 Abs 2 Z 4:** „der Betrieb, dem das Mitglied angehört, aus der an der Gründung der Europäischen Genossenschaft beteiligten juristischen Person oder aus der betroffenen Tochtergesellschaft ausscheidet;“

## Rechtsprechung

Wie bei den §§ 370 bis 381: keine Treffer in der RIS-Justiz, abgerufen am 2027-01-01. VwGH und VfGH nicht abgefragt.

## Vergleich mit dem ArbVG

§§ 383 bis 393 folgen den §§ 221 bis 231 ArbVG mit § 257 Abs 3; dort wird gerechnet. Abweichend: § 385 Abs 2 Z 4 nennt nur das Ausscheiden des Betriebs (§ 223 Abs 2 Z 4 ArbVG auch das des Unternehmens); für das Unternehmen ist das Ergebnis `offen`.

## Nicht modelliert

* `@nicht-modelliert 20011524/p382/abs1: Recht auf eine vorbereitende Sitzung, ohne Bedingung`
* `@nicht-modelliert 20011524/p382/abs2/satz1: Recht auf Sachverständige eigener Wahl, ohne Bedingung`
* `@nicht-modelliert 20011524/p382/abs2/satz2: Beiziehung auf Wunsch des Gremiums`
* `@nicht-modelliert 20011524/p386/abs1: Sacherfordernisse in ‚angemessenem‘ Ausmaß, ohne eigenes Tatbestandsmerkmal`
* `@nicht-modelliert 20011524/p387/abs1: Aufgabe des Gremiums; der Inhalt der Vereinbarung steht in §§ 392 und 393`
* `@nicht-modelliert 20011524/p387/abs2: Unterrichtungspflicht ‚unmittelbar‘ nach der Konstituierung; die Strafe dafür ist in LAG.Behoerden gerechnet`
* `@nicht-modelliert 20011524/p389/abs3/satz2: Begriffsersetzung für die neuen Verhandlungen`
* `@nicht-modelliert 20011524/p390/abs3/satz2: Begriffsersetzung für die neuen Verhandlungen`

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 382 bis 393 LAG (Europäische Genossenschaft: Beschlüsse, Dauer, Abbruch, Strukturänderung, Vereinbarungen) | `lag_sce_schwellen`, `lag_sce_verhandlungsende`, `lag_sce_missbrauch`

namespace AustrianLawLean.LAG.SceVerhandlung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.AVG.Fristen (Kalender kalender2026)
open AustrianLawLean.ArbVG.EuropaeischeGenossenschaft254 (Sce arbvgMbSceForm)
open AustrianLawLean.ArbVG.MitbestimmungKraftGesetzes244 (arbvgMbForm227)
open AustrianLawLean.ArbVG.SeBeschluesse221 (Abstimmung Beschlussergebnis GremiumEnde MitgliedEnde Entsendungsart Kosten seEinfacheMehrheit seAbschlussbeschluss
  seIstMinderung seGremiumEndet seGremiumTaetigAb seKlageRechtzeitig seGremiumMitgliedAb seAbberufungPflicht seNachbesetzung seKostenTragen seVerhandlungsende
  seVereinbarungRechtzeitig seAbbruchbeschluss seWiedereinberufung seDrittesHauptstueckAusgeschlossen)
open AustrianLawLean.ArbVG.SeVereinbarung228 (Aenderung Anlass Verfahren Inhalt VerfahrensInhalt seWesentlich seStrukturEinberufung seNeuFuerVerhandlung seNeuVerfahren
  seNachScheitern228 seMissbrauchVermutet seMissbrauch seInhalte230 seFehltNach230 seVereinbarungVollstaendig230 seUmwandlungGewahrt seFehltNach231 seVerfahrenGewahrt)
open AustrianLawLean.ArbVG.SeSitze215 (Staatenzahlen)
open AustrianLawLean.LAG.SceGeltung (lag_sceAb)

/-! ## Beschlüsse (§ 383) -/

/-- § 383 Abs 1: Einfache Mehrheit der Stimmen, die auch die Mehrheit der Beschäftigten vertritt.
    @key 20011524/p383/abs1 -/
def lag_sceEinfacheMehrheit (a : Abstimmung) : Wertung := seEinfacheMehrheit a

/-- § 383 Abs 2 und 3: Beschluss über eine Vereinbarung; mindert sie die Mitbestimmung, sind ab der Schwelle (25 % bei Verschmelzung, sonst 50 %) zwei Drittel nötig; bei Umwandlung ausgeschlossen.
    @key 20011524/p383/abs2/satz1, 20011524/p383/abs2/satz2, 20011524/p383/abs2/z1, 20011524/p383/abs2/z2, 20011524/p383/abs3 -/
def lag_sceAbschlussbeschluss (s : Sce) (mindert : Bool) (mitbestimmt gesamt : Nat) (a : Abstimmung) : Beschlussergebnis :=
  seAbschlussbeschluss (arbvgMbForm227 (arbvgMbSceForm s)) mindert mitbestimmt gesamt a

/-- § 383 Abs 4: Liegt jedenfalls eine Minderung vor (kleinerer Anteil als der höchste bisherige)?
    @key 20011524/p383/abs4 -/
def lag_sceIstMinderung (neu neuSitze hoechst hoechstSitze : Nat) : Wertung := seIstMinderung neu neuSitze hoechst hoechstSitze

/-! ## Dauer und Mitgliedschaft (§§ 384 bis 386) -/

/-- § 384 Abs 2: Endet die Tätigkeitsdauer des Gremiums?
    @key 20011524/p384/abs2/satz1, 20011524/p384/abs2/z1, 20011524/p384/abs2/z2, 20011524/p384/abs2/z3, 20011524/p384/abs2/z4, 20011524/p384/abs2/z5 -/
def lag_sceGremiumEndet (e : GremiumEnde) : Wertung := seGremiumEndet e

/-- § 384 Abs 1: Ist das Gremium am `tag` tätig? Ab der Konstituierung.
    @key 20011524/p384/abs1 -/
def lag_sceGremiumTaetigAb (konstituiert tag : Datum) : Bool := seGremiumTaetigAb konstituiert tag

/-- § 384 Abs 2 Z 2, § 385 Abs 2 Z 5 und § 399: Klage beim Gericht ‚spätestens einen Monat nach Konstituierung‘. Konstituierung vor dem 1. Juli 2021 oder Klage vor der Konstituierung: `offen`.
    `uebergabe`: Tagesnummer der Postaufgabe oder Einbringung. -/
def lag_sceKlageRechtzeitig (k : Kalender) (konstituiert : Datum) (uebergabe : Nat) : Wertung :=
  if Datum.lt konstituiert lag_sceAb || decide (uebergabe < konstituiert.toTag) then offen else seKlageRechtzeitig k konstituiert uebergabe

/-- § 385 Abs 1: Beginnt die Mitgliedschaft? Mit Bekanntgabe des Entsendungsbeschlusses.
    @key 20011524/p385/abs1 -/
def lag_sceGremiumMitgliedAb (bekanntgabe tag : Datum) : Bool := seGremiumMitgliedAb bekanntgabe tag

/-- § 385 Abs 2 Z 3: Muss abberufen werden? Wenn die Mitgliedschaft im Betriebsrat oder die Tätigkeit bei der Berufsvereinigung endet.
    @key 20011524/p385/abs2/z3 -/
def lag_sceAbberufungPflicht (art : Entsendungsart) (betriebsratEndet berufsvereinigungEndet : Bool) : Bool :=
  seAbberufungPflicht art betriebsratEndet berufsvereinigungEndet

/-- § 385 Abs 3: Ist nachzubesetzen? Bei den Gründen Z 2 bis 5.
    @key 20011524/p385/abs2/satz1, 20011524/p385/abs2/z1, 20011524/p385/abs2/z2, 20011524/p385/abs2/z5, 20011524/p385/abs3 -/
def lag_sceNachbesetzung (e : MitgliedEnde) : Bool := seNachbesetzung e

/-- § 385 Abs 2 Z 4: Endet die Mitgliedschaft, weil etwas ausscheidet? Nur der Betrieb ist genannt; für ein ausscheidendes Unternehmen `offen`.
    @key 20011524/p385/abs2/z4 -/
def lag_sceAusscheidenBeendet (betriebScheidetAus unternehmenScheidetAus : Bool) : Wertung :=
  if betriebScheidetAus then ja else if unternehmenScheidetAus then offen else nein

/-- § 386 Abs 2: Tragen die beteiligten juristischen Personen die Kosten? Sitzungen, Dolmetsch, jedenfalls ein Sachverständiger, Reisekosten, soweit erforderlich.
    @key 20011524/p386/abs2 -/
def lag_sceKosten (k : Kosten) (erforderlich : Wertung) : Wertung := seKostenTragen k erforderlich

/-! ## Verhandlungsdauer und Abbruch (§§ 388, 389) -/

/-- § 388: Ende der Verhandlungen: sechs Monate ab der Konstituierung, einvernehmlich bis zu einem Jahr ab der Konstituierung. `none`: vor dem 1. Juli 2021.
    @key 20011524/p388/abs1, 20011524/p388/abs2 -/
def lag_sceVerhandlungsende (konstituiert : Datum) (verlaengertBis : Option Datum) : Option Datum :=
  if Datum.lt konstituiert lag_sceAb then none else seVerhandlungsende konstituiert verlaengertBis

/-- § 388: Ist der Abschluss am Tag `abschluss` rechtzeitig? -/
def lag_sceVereinbarungRechtzeitig (k : Kalender) (konstituiert : Datum) (verlaengertBis : Option Datum) (abschluss : Datum) : Wertung :=
  if Datum.lt konstituiert lag_sceAb then offen else seVereinbarungRechtzeitig k konstituiert verlaengertBis abschluss

/-- § 389 Abs 1 und 2: Beschluss, nicht zu verhandeln oder abzubrechen (zwei Drittel); bei Umwandlung mit Mitbestimmung ausgeschlossen.
    @key 20011524/p389/abs1, 20011524/p389/abs2 -/
def lag_sceAbbruchbeschluss (s : Sce) (mitbestimmungBesteht : Bool) (a : Abstimmung) : Beschlussergebnis :=
  seAbbruchbeschluss (arbvgMbForm227 (arbvgMbSceForm s)) mitbestimmungBesteht a

/-- § 389 Abs 3 Satz 1: Wiedereinberufung auf Antrag von 10 % frühestens zwei Jahre nach dem Beschluss, außer eine kürzere Frist ist festgesetzt. Vor dem 1. Juli 2021 `offen`.
    @key 20011524/p389/abs3/satz1 -/
def lag_sceWiedereinberufung (antragende arbeitnehmer : Nat) (beschluss einberufung : Datum) (kuerzereFrist : Option Datum) : Wertung :=
  if Datum.lt beschluss lag_sceAb then offen else seWiedereinberufung antragende arbeitnehmer beschluss einberufung kuerzereFrist

/-- § 389 Abs 4: Entfallen die Bestimmungen des Unterabschnitts 24c (SCE-Betriebsrat kraft Gesetzes)?
    @key 20011524/p389/abs4 -/
def lag_sceUnterabschnittCEntfaellt (abbruchbeschluss wiederaufnahmeGescheitert : Bool) : Bool :=
  seDrittesHauptstueckAusgeschlossen abbruchbeschluss wiederaufnahmeGescheitert

/-! ## Strukturänderung und Missbrauch (§§ 390, 391) -/

/-- § 390 Abs 1 und 2: Wesentliche Änderung der Struktur? Die genannten Beispiele bei erheblichem Einfluss auf die Gesamtstruktur, sonst `offen`.
    @key 20011524/p390/abs2 -/
def lag_sceWesentlich (a : Aenderung) (erheblicherEinfluss : Wertung) : Wertung := seWesentlich a erheblicherEinfluss

/-- § 390 Abs 1: Einberufung auf Aufforderung des Organs oder Antrag von 10 % oder des SCE-Betriebsrats bei wesentlicher, die Beteiligung betreffender Änderung.
    @key 20011524/p390/abs1/satz1, 20011524/p390/abs1/z1, 20011524/p390/abs1/z2, 20011524/p390/abs1/z3, 20011524/p390/abs1/s1 -/
def lag_sceStrukturEinberufung (anlass : Anlass) (wesentlich betrifftBeteiligung : Wertung) : Wertung :=
  seStrukturEinberufung anlass wesentlich betrifftBeteiligung

/-- § 390 Abs 3 Satz 1: Neu zusammensetzen, wenn sich die Sitze ändern (bei Verschmelzung auch zusätzliche Sitze).
    @key 20011524/p390/abs3/satz1 -/
def lag_sceNeuFuerVerhandlung (s : Sce) (sceBetriebsrat : Bool) (bisher neu : Staatenzahlen) : Wertung :=
  seNeuFuerVerhandlung (arbvgMbForm227 (arbvgMbSceForm s)) sceBetriebsrat bisher neu

/-- § 390 Abs 4: Geht eine Neuverhandlungsregel der Vereinbarung vor? Nur, soweit sie den Abs 1 bis 3 entspricht.
    @key 20011524/p390/abs4 -/
def lag_sceNeuVerfahren (hatRegel : Bool) (entspricht : Wertung) : Verfahren := seNeuVerfahren hatRegel entspricht

/-- § 390 Abs 5: Scheitern die Verhandlungen, richtet sich der Umfang der Beteiligung nach der Struktur zu diesem Zeitpunkt. `none`: Vereinbarung zustande.
    @key 20011524/p390/abs5 -/
def lag_sceNachScheitern {α : Type} (vereinbarungZustande : Bool) (strukturAm : Datum → α) (scheitern : Datum) : Option α :=
  seNachScheitern228 vereinbarungZustande strukturAm scheitern

/-- § 391 Abs 2: Vermutet wird Missbrauch bei Strukturänderungen innerhalb eines Jahres nach der Eintragung. Vor dem 1. Juli 2021 `offen`.
    @key 20011524/p391/abs2 -/
def lag_sceMissbrauchVermutet (eintragung aenderung : Datum) (istStrukturaenderung : Wertung) : Wertung :=
  if Datum.lt aenderung lag_sceAb then offen else seMissbrauchVermutet eintragung aenderung istStrukturaenderung

/-- § 391 Abs 1: Liegt Missbrauch vor? Vermutet und nicht widerlegt, oder eine Änderung, die geeignet ist, Rechte zu entziehen.
    @key 20011524/p391/abs1/satz1, 20011524/p391/abs1/satz2, 20011524/p391/abs1/satz3 -/
def lag_sceMissbrauch (vermutet gegenbeweis geeignet : Wertung) : Wertung := seMissbrauch vermutet gegenbeweis geeignet

/-! ## Vereinbarungen (§§ 392, 393) -/

/-- § 392 Abs 1 und 2: Pflichtinhalte, mit Mitbestimmung drei weitere.
    @key 20011524/p392/abs1/satz1, 20011524/p392/abs1/z1, 20011524/p392/abs1/z2, 20011524/p392/abs1/z3, 20011524/p392/abs1/z4, 20011524/p392/abs1/z5, 20011524/p392/abs1/z6, 20011524/p392/abs1/s1
    @key 20011524/p392/abs2/satz1, 20011524/p392/abs2/z1, 20011524/p392/abs2/z2, 20011524/p392/abs2/z3, 20011524/p392/abs2/s1 -/
def lag_sceInhalte (mitbestimmungEingefuehrt : Bool) : List Inhalt := seInhalte230 mitbestimmungEingefuehrt

/-- § 392: Welche Pflichtinhalte fehlen? -/
def lag_sceFehlendeInhalte (mitbestimmungEingefuehrt : Bool) (vorhanden : List Inhalt) : List Inhalt := seFehltNach230 mitbestimmungEingefuehrt vorhanden

/-- § 387 Abs 1 mit § 392: Schriftlich und alle Pflichtinhalte enthalten? -/
def lag_sceVereinbarungVollstaendig (schriftlich mitbestimmungEingefuehrt : Bool) (vorhanden : List Inhalt) : Bool :=
  seVereinbarungVollstaendig230 schriftlich mitbestimmungEingefuehrt vorhanden

/-- § 392 Abs 3: Bei Umwandlung sind Unterrichtung, Anhörung und Mitbestimmung mindestens im bisherigen Ausmaß zu gewährleisten.
    @key 20011524/p392/abs3 -/
def lag_sceUmwandlungGewahrt (unterrichtung anhoerung mitbestimmung : Wertung) : Wertung := seUmwandlungGewahrt unterrichtung anhoerung mitbestimmung

/-- § 393 Abs 1 und 2: Welche Pflichtinhalte der Verfahrensvereinbarung fehlen?
    @key 20011524/p393/abs1/satz1, 20011524/p393/abs1/z1, 20011524/p393/abs1/z2, 20011524/p393/abs1/z3, 20011524/p393/abs1/z4, 20011524/p393/abs1/z5, 20011524/p393/abs1/z6, 20011524/p393/abs1/s1, 20011524/p393/abs2 -/
def lag_sceFehlendeVerfahrensInhalte (vorhanden : List VerfahrensInhalt) : List VerfahrensInhalt := seFehltNach231 vorhanden

/-- § 393 Abs 3: § 392 Abs 3 gilt auch für Verfahrensvereinbarungen bei Umwandlung.
    @key 20011524/p393/abs3 -/
def lag_sceVerfahrenGewahrt (umwandlung : Bool) (unterrichtung anhoerung mitbestimmung : Wertung) : Wertung :=
  seVerfahrenGewahrt umwandlung unterrichtung anhoerung mitbestimmung

/-! ## Sätze -/

/-- Verschmelzung: ab 25 % Mitbestimmung braucht eine Minderung zwei Drittel; bei Neugründung erst ab der Hälfte. -/
theorem lag_sce_schwellen :
    lag_sceAbschlussbeschluss (.verschmelzung 2 2 true) true 150 600 ⟨9, 5, 4, 600, 400, 200, 2⟩ = .abgelehnt ∧
    lag_sceAbschlussbeschluss (.neugruendung 2 2 0) true 150 600 ⟨9, 5, 4, 600, 400, 200, 2⟩ = .angenommen ∧
    lag_sceAbschlussbeschluss (.neugruendung 2 2 0) true 300 600 ⟨9, 5, 4, 600, 400, 200, 2⟩ = .abgelehnt := by decide +kernel

/-- Sechs Monate ab Konstituierung am 1. März 2027: Ende 1. September; verlängert höchstens bis 1. März 2028. -/
theorem lag_sce_verhandlungsende :
    lag_sceVerhandlungsende ⟨2027, 3, 1⟩ none = some ⟨2027, 9, 1⟩ ∧
    lag_sceVerhandlungsende ⟨2027, 3, 1⟩ (some ⟨2029, 1, 1⟩) = some ⟨2028, 3, 1⟩ ∧
    lag_sceVerhandlungsende ⟨2021, 6, 30⟩ none = none ∧
    lag_sceVerhandlungsende ⟨2021, 7, 1⟩ none = some ⟨2022, 1, 1⟩ := by decide +kernel

/-- Abschluss am letzten Tag rechtzeitig, am Tag danach nicht. -/
theorem lag_sce_abschluss_rand :
    lag_sceVereinbarungRechtzeitig kalender2026 ⟨2026, 3, 2⟩ none ⟨2026, 9, 2⟩ = ja ∧
    lag_sceVereinbarungRechtzeitig kalender2026 ⟨2026, 3, 2⟩ none ⟨2026, 9, 3⟩ = nein ∧
    lag_sceVereinbarungRechtzeitig kalender2026 ⟨2021, 6, 30⟩ none ⟨2021, 9, 1⟩ = offen := by decide +kernel

/-- Bei Umwandlung mit Mitbestimmung kein Abbruch; vor dem 1. Juli 2021 alles offen. -/
theorem lag_sce_abbruch :
    lag_sceAbbruchbeschluss (.umwandlung true ⟨2020, 1, 1⟩) true ⟨9, 9, 0, 600, 600, 0, 2⟩ = .ausgeschlossen ∧
    lag_sceUnterabschnittCEntfaellt true false = true ∧
    lag_sceWiedereinberufung 60 600 ⟨2027, 3, 1⟩ ⟨2029, 3, 2⟩ none = ja ∧
    lag_sceWiedereinberufung 59 600 ⟨2027, 3, 1⟩ ⟨2029, 3, 2⟩ none = nein ∧
    lag_sceWiedereinberufung 60 600 ⟨2027, 3, 1⟩ ⟨2029, 2, 28⟩ none = nein ∧
    lag_sceWiedereinberufung 60 600 ⟨2021, 6, 30⟩ ⟨2029, 3, 2⟩ none = offen := by decide +kernel

/-- Ein ausscheidender Betrieb beendet die Mitgliedschaft, beim Unternehmen ist das offen. -/
theorem lag_sce_ausscheiden :
    lag_sceAusscheidenBeendet true false = ja ∧ lag_sceAusscheidenBeendet false true = offen ∧ lag_sceAusscheidenBeendet false false = nein := by decide

/-- Missbrauchsvermutung im ersten Jahr nach der Eintragung. -/
theorem lag_sce_missbrauch :
    lag_sceMissbrauchVermutet ⟨2027, 3, 1⟩ ⟨2027, 9, 1⟩ ja = ja ∧
    lag_sceMissbrauchVermutet ⟨2027, 3, 1⟩ ⟨2029, 9, 1⟩ ja = nein ∧
    lag_sceMissbrauchVermutet ⟨2021, 3, 1⟩ ⟨2021, 6, 30⟩ ja = offen ∧
    lag_sceMissbrauch ja nein nein = ja := by decide +kernel

/-- Übernommene Regeln der §§ 383 bis 389 an unterscheidenden Eingaben. -/
theorem lag_sce_gremium_faelle :
    lag_sceIstMinderung 3 10 1 3 = ja ∧ lag_sceIstMinderung 1 3 1 3 = offen ∧ lag_sceIstMinderung 4 10 1 3 = offen ∧
    lag_sceGremiumTaetigAb ⟨2026, 4, 10⟩ ⟨2026, 4, 9⟩ = false ∧ lag_sceGremiumTaetigAb ⟨2026, 4, 10⟩ ⟨2026, 4, 10⟩ = true ∧
    lag_sceKlageRechtzeitig kalender2026 ⟨2026, 4, 10⟩ (AustrianLawLean.AVG.Fristen.tagNr 2026 5 11) = ja ∧
    lag_sceKlageRechtzeitig kalender2026 ⟨2026, 4, 10⟩ (AustrianLawLean.AVG.Fristen.tagNr 2026 5 12) = nein ∧
    lag_sceKlageRechtzeitig kalender2026 ⟨2021, 6, 30⟩ (AustrianLawLean.AVG.Fristen.tagNr 2021 7 1) = offen ∧
    lag_sceKlageRechtzeitig kalender2026 ⟨2026, 4, 10⟩ (AustrianLawLean.AVG.Fristen.tagNr 2026 4 9) = offen ∧
    lag_sceKlageRechtzeitig kalender2026 ⟨2026, 4, 10⟩ (AustrianLawLean.AVG.Fristen.tagNr 2026 4 10) = ja ∧
    lag_sceGremiumMitgliedAb ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ = true ∧ lag_sceGremiumMitgliedAb ⟨2026, 3, 1⟩ ⟨2026, 2, 28⟩ = false ∧
    lag_sceAbberufungPflicht .betriebsratsmitglied true false = true ∧ lag_sceAbberufungPflicht .betriebsratsmitglied false true = false ∧
    lag_sceAbberufungPflicht .berufsvereinigung false true = true ∧ lag_sceAbberufungPflicht .berufsvereinigung true false = false ∧
    lag_sceVereinbarungRechtzeitig kalender2026 ⟨2026, 2, 15⟩ none ⟨2026, 8, 15⟩ = ja ∧
    lag_sceVereinbarungRechtzeitig kalender2026 ⟨2026, 2, 15⟩ none ⟨2026, 2, 14⟩ = offen ∧
    lag_sceVereinbarungRechtzeitig kalender2026 ⟨2021, 6, 30⟩ none ⟨2021, 9, 1⟩ = offen ∧
    lag_sceWiedereinberufung 100 1000 ⟨2026, 3, 1⟩ ⟨2028, 3, 2⟩ none = ja ∧ lag_sceWiedereinberufung 99 1000 ⟨2026, 3, 1⟩ ⟨2028, 3, 2⟩ none = nein ∧
    lag_sceWiedereinberufung 100 1000 ⟨2021, 6, 30⟩ ⟨2024, 3, 2⟩ none = offen ∧
    lag_sceUnterabschnittCEntfaellt true false = true ∧ lag_sceUnterabschnittCEntfaellt false true = true ∧ lag_sceUnterabschnittCEntfaellt false false = false := by
  decide +kernel

/-- Übernommene Regeln der §§ 389 bis 393 an unterscheidenden Eingaben. -/
theorem lag_sce_struktur_faelle :
    lag_sceStrukturEinberufung (.arbeitnehmer 100 1000) ja ja = ja ∧ lag_sceStrukturEinberufung (.arbeitnehmer 99 1000) ja ja = nein ∧
    lag_sceStrukturEinberufung .organDerSe ja nein = nein ∧ lag_sceStrukturEinberufung .organDerSe nein ja = nein ∧
    lag_sceNeuFuerVerhandlung (.neugruendung 2 2 0) false [("AT", 500), ("DE", 500)] [("AT", 600), ("DE", 400)] = ja ∧
    lag_sceNeuFuerVerhandlung (.verschmelzung 2 2 true) false [("AT", 500), ("DE", 500)] [("AT", 500), ("DE", 500)] = offen ∧
    lag_sceNeuFuerVerhandlung (.verschmelzung 2 2 true) true [("AT", 500), ("DE", 500)] [("AT", 500), ("DE", 500)] = nein ∧
    lag_sceNeuVerfahren false ja = .nachGesetz ∧ lag_sceNeuVerfahren true ja = .nachVereinbarung ∧ lag_sceNeuVerfahren true nein = .nachGesetz ∧
    lag_sceNachScheitern false (fun d => d) ⟨2026, 12, 31⟩ = some ⟨2026, 12, 31⟩ ∧ lag_sceNachScheitern true (fun d => d) ⟨2026, 12, 31⟩ = none ∧
    lag_sceMissbrauchVermutet ⟨2026, 3, 1⟩ ⟨2027, 3, 1⟩ ja = ja ∧ lag_sceMissbrauchVermutet ⟨2026, 3, 1⟩ ⟨2027, 3, 2⟩ ja = nein ∧
    lag_sceMissbrauchVermutet ⟨2021, 3, 1⟩ ⟨2021, 6, 30⟩ ja = offen ∧
    lag_sceMissbrauch ja nein offen = ja ∧ lag_sceMissbrauch ja ja offen = offen ∧ lag_sceMissbrauch nein nein ja = ja ∧ lag_sceMissbrauch nein nein nein = offen := by
  decide +kernel

/-- Inhalte der Vereinbarungen und Wahrung bei Umwandlung. -/
theorem lag_sce_vereinbarung_faelle :
    lag_sceInhalte true ≠ lag_sceInhalte false ∧ lag_sceFehlendeInhalte false (lag_sceInhalte false) = [] ∧
    lag_sceFehlendeInhalte true (lag_sceInhalte false) ≠ [] ∧
    lag_sceVereinbarungVollstaendig true false (lag_sceInhalte false) = true ∧ lag_sceVereinbarungVollstaendig false false (lag_sceInhalte false) = false ∧
    lag_sceVereinbarungVollstaendig true true (lag_sceInhalte false) = false ∧
    lag_sceUmwandlungGewahrt ja ja nein = nein ∧ lag_sceUmwandlungGewahrt nein ja ja = nein ∧ lag_sceUmwandlungGewahrt ja ja ja = ja ∧
    lag_sceFehlendeVerfahrensInhalte [] ≠ [] ∧
    lag_sceVerfahrenGewahrt true ja nein ja = nein ∧ lag_sceVerfahrenGewahrt false nein nein nein = ja ∧ lag_sceVerfahrenGewahrt true ja ja ja = ja := by
  decide +kernel

/-- Am 1. Juli 2021 selbst antworten die Fristfunktionen schon. -/
theorem lag_sce_erster_tag :
    lag_sceKlageRechtzeitig kalender2026 ⟨2021, 7, 1⟩ (AustrianLawLean.AVG.Fristen.tagNr 2021 7 2) ≠ offen ∧
    lag_sceVereinbarungRechtzeitig kalender2026 ⟨2021, 7, 1⟩ none ⟨2021, 7, 2⟩ = ja ∧
    lag_sceWiedereinberufung 100 1000 ⟨2021, 7, 1⟩ ⟨2023, 7, 2⟩ none = ja ∧
    lag_sceMissbrauchVermutet ⟨2021, 7, 1⟩ ⟨2021, 7, 1⟩ ja = ja := by decide +kernel

end AustrianLawLean.LAG.SceVerhandlung

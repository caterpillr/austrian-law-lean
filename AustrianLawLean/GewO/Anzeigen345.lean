import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.GewO.Aussage
import AustrianLawLean.GewO.Ausnahmen3
import AustrianLawLean.GewO.Anmeldung339
import AustrianLawLean.GewO.Betriebsstaetten46
import AustrianLawLean.GewO.Genehmigungspflicht74

/-!
# Gewerbeordnung: Wie man Änderungen anzeigt, und was die Behörde dann tut (§ 345 GewO 1994)

Viele Schritte muss man der Behörde nur ‚anzeigen‘, nicht beantragen: etwa eine neue Betriebsstätte oder den Umzug. Die Behörde trägt dann ins Gewerberegister (‚GISA‘) ein oder untersagt mit Bescheid. Eine
Besonderheit: Eine kleine Änderung an einer genehmigten Betriebsanlage (§ 81 Abs 3) darf erst betrieben werden, wenn der Bescheid da ist.

Fassung: RIS, geltende Fassung am 25. Dezember 2026, CC BY 4.0, Gewerbeordnung 1994 (Gesetzesnummer `10007517`): § 345 (`NOR40263419`) seit 1. Jänner 2026 (§ 382 Abs 115; geändert wurde nur die Überschrift).
Das Modul gibt vor dem Beginn keine Antwort.

Zitate:
* **§ 345 GewO 1994:**
  * § 345 Abs 1: „Die Bestimmungen der Abs. 2 bis 5 gelten für die nach diesem Bundesgesetz zu erstattenden Anzeigen, die bewirken, dass die Behörde Daten in das GISA neu einzutragen oder eingetragene Daten zu ändern hat.“
  * § 345 Abs 2 Satz 1: „Die Anzeigen sind zu erstatten“
  * § 345 Abs 2 Z 1: „gemäß § 46 Abs. 2 Z 1 und § 47 Abs. 3 bei der für die weitere Betriebsstätte zuständigen Bezirksverwaltungsbehörde und“
  * § 345 Abs 2 Z 2: „gemäß § 46 Abs. 2 Z 2 und 3 bei der für den neuen Standort zuständigen Bezirksverwaltungsbehörde.“
  * § 345 Abs 2 Schlussteil: „Sonstige Anzeigen sind bei der Bezirksverwaltungsbehörde des Standortes zu erstatten.“
  * § 345 Abs 3 Satz 1: „Für die Art der Einbringung der Anzeigen gilt § 339 Abs. 4.“
  * § 345 Abs 3 Satz 2: „Den Anzeigen sind die zum Nachweis der gesetzlichen Voraussetzungen für die Maßnahme oder Tätigkeit, die Gegenstand der Anzeige ist, erforderlichen Belege anzuschließen.“
  * § 345 Abs 3 Satz 3: „Betrifft die Anzeige die Tätigkeit einer natürlichen Person, so sind jedenfalls die Belege gemäß § 339 Abs. 3 Z 1 anzuschließen.“
  * § 345 Abs 3 Satz 4: „Betrifft eine solche Anzeige die Tätigkeit als Geschäftsführer oder Filialgeschäftsführer, so sind überdies die Belege gemäß § 339 Abs. 3 Z 2 anzuschließen.“
  * § 345 Abs 3 Satz 5: „Für die Anzeige gemäß § 46 Abs. 2 Z 1 erster Fall und für die Anzeigen gemäß § 46 Abs. 2 Z 2 und 3 gelten die Vorschriften des § 339 Abs. 2 sinngemäß.“
  * § 345 Abs 3 Satz 6: „Der Erstatter einer Anzeige ist bei Vorliegen der Voraussetzungen gemäß § 339 Abs. 4 Z 1 oder 2 von der Vorlage der Belege entbunden.“
  * § 345 Abs 4: „Wenn die jeweils geforderten Voraussetzungen gegeben sind und in diesem Bundesgesetz nicht anderes bestimmt wird, hat die Behörde die sich aus der Anzeige ergebende Eintragung in das GISA vorzunehmen und den Erstatter der Anzeige von der Eintragung zu verständigen.“
  * § 345 Abs 5: „Wenn die jeweils geforderten gesetzlichen Voraussetzungen nicht gegeben sind, hat die Behörde, bei der die Anzeige erstattet worden ist – unbeschadet eines Verfahrens nach §§ 366 ff. – dies mit Bescheid festzustellen und die Maßnahme oder die Tätigkeit, die Gegenstand der Anzeige ist, zu untersagen.“
  * § 345 Abs 6 Satz 1: „Die Behörde hat Anzeigen gemäß § 81 Abs. 3 binnen zwei Monaten nach Erstattung der Anzeige mit Bescheid zur Kenntnis zu nehmen, wenn die geforderten Voraussetzungen gegeben sind.“
  * § 345 Abs 6 Satz 2: „Der Bescheid bildet einen Bestandteil des Genehmigungsbescheides.“
  * § 345 Abs 6 Satz 3: „Sind die gesetzlichen Voraussetzungen nicht erfüllt, hat die Behörde innerhalb von zwei Monaten nach Erstattung der Anzeige einen Bescheid im Sinne des Abs. 5 zu erlassen.“
  * § 345 Abs 6 Satz 4: „Für die den Anzeigen gemäß § 81 Abs. 3 anzuschließenden Belege gilt § 353.“
  * § 345 Abs 6 Satz 5: „Mit dem Betrieb der geänderten Betriebsanlage darf erst nach Erlassung des Bescheides im Sinne des ersten Satzes begonnen werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

* **Über die Anzeige nach § 81 Abs 3 ist immer mit Bescheid abzusprechen.** VwGH Ra 2021/04/0225 (ECLI:AT:VWGH:2024:RA2021040225.L02): positiv (‚Zur-Kenntnis-Nehmen‘) oder durch Untersagung.
* **Entschieden wird nur über das Angezeigte.** VwGH Ra 2025/04/0183 (ECLI:AT:VWGH:2026:RA2025040183.L04): Gegenstand ist nur die angezeigte Änderung.
* **Auch das Verwaltungsgericht entscheidet in der Sache.** VwGH Ra 2017/04/0082 (ECLI:AT:VWGH:2017:RA2017040082.L03).
* **Nachbarn haben nur eine beschränkte Parteistellung** im Verfahren nach § 81 Abs 3, nämlich ob die Voraussetzungen für dieses Verfahren vorliegen: VwGH Ra 2023/04/0277 (ECLI:AT:VWGH:2024:RA2023040277.L01).

## Spannungen

Keine belegte.

## Befunde

Keine.

## Annahmen

* Fristbeginn der zwei Monate ist das Einlangen der Anzeige. Fällt das Ende auf einen arbeitsfreien Tag, bleibt die Rechtzeitigkeit offen.
* Am Tag der Erlassung selbst bleibt offen, ob der Betrieb schon „nach Erlassung“ beginnt.
* § 81 Abs 3 verlangt die Anzeige vor der Änderung (`Genehmigungspflicht74.anzeigeZ7Rechtzeitig`); § 345 Abs 6 regelt danach Entscheidung und Betrieb, beides passt zusammen.
* Die Belege nach Abs 6 Satz 4 richten sich nach § 353 (Modul `Anlagenantrag353`).

## Nicht modelliert

@nicht-modelliert 10007517/p345/abs3/satz1: Verweist für die Art der Einbringung auf § 339 Abs 4 (Modul `Anmeldung339`), kein eigener Tatbestand.
@nicht-modelliert 10007517/p345/abs6/satz2: Rechtliche Einordnung des Bescheides als Teil des Genehmigungsbescheides, nichts zu berechnen.
@nicht-modelliert 10007517/p345/abs6/satz4: Verweist für die Belege auf § 353 (Modul `Anlagenantrag353`), kein eigener Tatbestand.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 345 GewO 1994 | `anzeigeStelle`, `erledigungAnzeige`, `betriebDerAenderungErlaubt`

namespace AustrianLawLean.GewO.Anzeigen345

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)
open AustrianLawLean.GewO (Aussage)
open AustrianLawLean.GewO.Ausnahmen3 (seit)
open AustrianLawLean.GewO.Betriebsstaetten46 (Vorgang)

/-- Beginn der gelesenen Fassung des § 345. -/
def fassung345 : Datum := ⟨2026, 1, 1⟩

/-- Gelten die Abs 2 bis 5 für diese Anzeige? Sie muss nach diesem Gesetz zu erstatten sein und eine Eintragung oder Änderung im GISA bewirken.
    @key 10007517/p345/abs1 -/
def anwendbar (tag : Datum) (nachDiesemGesetzZuErstatten bewirktGisaEintragung : Bool) : Option (Aussage Bool) :=
  seit fassung345 tag <| if nachDiesemGesetzZuErstatten && bewirktGisaEintragung then .gilt true else .nichtGeregelt

/-! ## Wo einzubringen -/

/-- Welche Anzeige erstattet wird. -/
inductive Anzeige where
  /-- Nach § 46 Abs 2 (Betriebsstätten). -/
  | p46 (v : Vorgang)
  /-- Nach § 47 Abs 3 (Filialgeschäftsführer). -/
  | p47abs3
  | sonstige
  deriving DecidableEq, Repr

/-- Die zuständige Bezirksverwaltungsbehörde. -/
inductive Stelle where
  | fuerDieWeitereBetriebsstaette | fuerDenNeuenStandort | desStandortes
  deriving DecidableEq, Repr

/-- @key 10007517/p345/abs2/satz1
    @key 10007517/p345/abs2/z1
    @key 10007517/p345/abs2/z2
    @key 10007517/p345/abs2/s1 -/
def anzeigeStelle (tag : Datum) (a : Anzeige) : Option Stelle :=
  seit fassung345 tag <|
    match a with
    | .p46 .beginnWeitere | .p46 .einstellungWeitere | .p47abs3 => .fuerDieWeitereBetriebsstaette
    | .p46 .verlegungStandort | .p46 .verlegungWeitere => .fuerDenNeuenStandort
    | .sonstige => .desStandortes

/-! ## Was anzuschließen ist -/

/-- Die Belege einer Anzeige. -/
inductive Beleg where
  /-- Die Belege, die die Voraussetzungen der angezeigten Maßnahme oder Tätigkeit nachweisen. -/
  | nachweiseDerVoraussetzungen
  | identitaetsurkunden
  | befaehigungsbelege
  | anzeigeDerGeschaeftsfuehrerbestellung
  deriving DecidableEq, Repr

/-- Die Belege aus `Anmeldung339` in die Liste der Anzeige übersetzt. -/
def ausAnmeldung : Anmeldung339.Beleg → Beleg
  | .identitaetsurkunden => .identitaetsurkunden
  | .befaehigungsbelege => .befaehigungsbelege
  | .anzeigeDerGeschaeftsfuehrerbestellung => .anzeigeDerGeschaeftsfuehrerbestellung

/-- Welche Belege anzuschließen sind: die Nachweise immer; bei einer natürlichen Person die Identitätsurkunden, bei einem (Filial-)Geschäftsführer auch die Befähigungsbelege, wenn ein Befähigungsnachweis
    vorgeschrieben ist.
    @key 10007517/p345/abs3/satz2
    @key 10007517/p345/abs3/satz3
    @key 10007517/p345/abs3/satz4 -/
def belege (tag : Datum) (betrifftNatuerlichePerson alsGeschaeftsfuehrer befaehigungVorgeschrieben fallDesParagraf16Abs1Satz2 : Bool) : Option (List Beleg) :=
  seit fassung345 tag <|
    let gemaessP339 : List Beleg :=
      match Anmeldung339.belege tag befaehigungVorgeschrieben fallDesParagraf16Abs1Satz2 with
      | some l => l.map ausAnmeldung
      | none => []
    Beleg.nachweiseDerVoraussetzungen ::
      (if betrifftNatuerlichePerson then
        if alsGeschaeftsfuehrer then gemaessP339 else [.identitaetsurkunden]
      else [])

/-- Sind die Angaben zum Standort nach § 339 Abs 2 sinngemäß zu machen? Bei Beginn in einer weiteren Betriebsstätte und bei Verlegungen.
    @key 10007517/p345/abs3/satz5 -/
def standortangabenNachP339 (tag : Datum) (a : Anzeige) : Option (Aussage Bool) :=
  seit fassung345 tag <|
    match a with
    | .p46 .beginnWeitere | .p46 .verlegungStandort | .p46 .verlegungWeitere => .gilt true
    | _ => .nichtGeregelt

/-- Ist der Erstatter von der Vorlage der Belege entbunden? Wie bei der Anmeldung.
    @key 10007517/p345/abs3/satz6 -/
def belegEntbehrlich (tag : Datum) (d : Anmeldung339.Datenweg) : Option Bool :=
  (seit fassung345 tag ()).bind fun _ => Anmeldung339.belegEntbehrlich tag d

/-! ## Die Erledigung -/

/-- Was die Behörde mit der Anzeige tun muss. -/
inductive Erledigung where
  | eintragenUndVerstaendigen
  /-- Mit Bescheid feststellen und die Maßnahme oder Tätigkeit untersagen. -/
  | bescheidUndUntersagung
  /-- Das Gesetz bestimmt für diesen Fall etwas anderes. -/
  | andereRegel
  | offen
  deriving DecidableEq, Repr

/-- Eintragung oder Untersagung; § 81 Abs 3 ist gesondert geregelt (`aenderung81`).
    @key 10007517/p345/abs4
    @key 10007517/p345/abs5 -/
def erledigungAnzeige (tag : Datum) (vor : Wertung) (andereBestimmung : Bool) : Option Erledigung :=
  seit fassung345 tag <|
    match vor with
    | .nein => .bescheidUndUntersagung
    | .offen => .offen
    | .ja => if andereBestimmung then .andereRegel else .eintragenUndVerstaendigen

/-! ## § 345 Abs 6: Änderungsanzeige nach § 81 Abs 3 -/

/-- Die Entscheidung über die Änderungsanzeige. -/
inductive Entscheidung81 where
  | bescheidMitKenntnisnahme | bescheidMitUntersagung | offen
  deriving DecidableEq, Repr

/-- @key 10007517/p345/abs6/satz1
    @key 10007517/p345/abs6/satz3 -/
def aenderung81 (tag : Datum) (vor : Wertung) : Option Entscheidung81 :=
  seit fassung345 tag <|
    match vor with
    | .ja => .bescheidMitKenntnisnahme
    | .nein => .bescheidMitUntersagung
    | .offen => .offen

/-- Rechnerisches Ende der zwei Monate ab Erstattung der Anzeige. -/
def zweiMonateEnde (erstattet : Datum) : Datum := erstattet.plusMonate 2

/-- Ergeht der Bescheid binnen zwei Monaten?
    @key 10007517/p345/abs6/satz1 -/
def bescheidRechtzeitig (tag erstattet erlassen : Datum) : Option Wertung :=
  seit fassung345 tag (rechtzeitigMitOderOhneVerschiebung (zweiMonateEnde erstattet) erlassen)

/-- Darf die geänderte Anlage am Tag betrieben werden? Erst nach Erlassung des Bescheides mit Kenntnisnahme.
    @key 10007517/p345/abs6/satz5 -/
def betriebDerAenderungErlaubt (tag : Datum) (bescheidMitKenntnisnahmeAm : Option Datum) : Option Wertung :=
  seit fassung345 tag <|
    match bescheidMitKenntnisnahmeAm with
    | none => .nein
    | some b => if Datum.lt b tag then .ja else if b == tag then .offen else .nein

/-! ## Beispiele und Sätze -/

private def heute : Datum := ⟨2026, 12, 25⟩

/-- **Satz (Fassungsbeginn):** Vorher keine Antwort. -/
theorem vor_beginn :
    anwendbar ⟨2025, 12, 31⟩ true true = none ∧ anzeigeStelle ⟨2025, 12, 31⟩ .sonstige = none ∧
    betriebDerAenderungErlaubt ⟨2025, 12, 31⟩ none = none := by decide

/-- **Satz (Anwendbarkeit und Stelle):** Die weitere Betriebsstätte, der neue Standort und der Standort. -/
theorem stellen_faelle :
    anwendbar heute true true = some (.gilt true) ∧ anwendbar heute true false = some .nichtGeregelt ∧
    anzeigeStelle heute (.p46 .beginnWeitere) = some .fuerDieWeitereBetriebsstaette ∧
    anzeigeStelle heute (.p46 .einstellungWeitere) = some .fuerDieWeitereBetriebsstaette ∧
    anzeigeStelle heute .p47abs3 = some .fuerDieWeitereBetriebsstaette ∧
    anzeigeStelle heute (.p46 .verlegungStandort) = some .fuerDenNeuenStandort ∧
    anzeigeStelle heute (.p46 .verlegungWeitere) = some .fuerDenNeuenStandort ∧
    anzeigeStelle heute .sonstige = some .desStandortes ∧
    standortangabenNachP339 heute (.p46 .verlegungWeitere) = some (.gilt true) ∧
    standortangabenNachP339 heute (.p46 .einstellungWeitere) = some .nichtGeregelt := by decide

/-- **Satz (Belege):** Nachweise immer, Identität bei natürlichen Personen, Befähigung bei Geschäftsführern. -/
theorem belege_faelle :
    belege heute false false false false = some [.nachweiseDerVoraussetzungen] ∧
    belege heute true false true false = some [.nachweiseDerVoraussetzungen, .identitaetsurkunden] ∧
    belege heute true true true false = some [.nachweiseDerVoraussetzungen, .identitaetsurkunden, .befaehigungsbelege] ∧
    belege heute true true false false = some [.nachweiseDerVoraussetzungen, .identitaetsurkunden] ∧
    belegEntbehrlich heute ⟨true, false, false⟩ = some true := by decide

/-- **Satz (Erledigung):** Eintragen, untersagen, andere Regel, offen; bei § 81 Abs 3 immer Bescheid. -/
theorem erledigung_faelle :
    erledigungAnzeige heute .ja false = some .eintragenUndVerstaendigen ∧ erledigungAnzeige heute .ja true = some .andereRegel ∧
    erledigungAnzeige heute .nein false = some .bescheidUndUntersagung ∧ erledigungAnzeige heute .offen false = some .offen ∧
    aenderung81 heute .ja = some .bescheidMitKenntnisnahme ∧ aenderung81 heute .nein = some .bescheidMitUntersagung ∧
    aenderung81 heute .offen = some .offen := by decide

set_option maxRecDepth 20000 in
/-- **Satz (Frist und Betrieb):** Anzeige am 2. März, Ende der zwei Monate am 2. Mai (Samstag); betrieben wird erst nach dem Bescheid. -/
theorem frist_und_betrieb :
    zweiMonateEnde ⟨2026, 3, 2⟩ = ⟨2026, 5, 2⟩ ∧
    bescheidRechtzeitig heute ⟨2026, 3, 2⟩ ⟨2026, 5, 2⟩ = some .ja ∧ bescheidRechtzeitig heute ⟨2026, 3, 2⟩ ⟨2026, 5, 4⟩ = some .offen ∧
    bescheidRechtzeitig heute ⟨2026, 3, 2⟩ ⟨2026, 5, 5⟩ = some .nein ∧
    betriebDerAenderungErlaubt heute none = some .nein ∧ betriebDerAenderungErlaubt heute (some ⟨2026, 12, 24⟩) = some .ja ∧
    betriebDerAenderungErlaubt heute (some heute) = some .offen ∧ betriebDerAenderungErlaubt heute (some ⟨2026, 12, 28⟩) = some .nein := by decide

/-- **Satz (Belege):** Die Belege der Anmeldung behalten ihren Namen. -/
theorem belege_aus_anmeldung :
    ausAnmeldung .identitaetsurkunden = .identitaetsurkunden ∧ ausAnmeldung .befaehigungsbelege = .befaehigungsbelege ∧
    ausAnmeldung .anzeigeDerGeschaeftsfuehrerbestellung = .anzeigeDerGeschaeftsfuehrerbestellung := by decide

/-- **Satz (Beginn jeder Fassung):** Jede Funktion antwortet ab dem ersten Tag ihrer Fassung und am Tag davor nicht. -/
theorem beginn_je_funktion :
    (∀ (nachDiesemGesetzZuErstatten bewirktGisaEintragung : Bool), (anwendbar ⟨2026, 1, 1⟩ nachDiesemGesetzZuErstatten bewirktGisaEintragung).isSome = true ∧ anwendbar ⟨2025, 12, 31⟩ nachDiesemGesetzZuErstatten bewirktGisaEintragung = none) ∧
    (∀ (a : Anzeige), (anzeigeStelle ⟨2026, 1, 1⟩ a).isSome = true ∧ anzeigeStelle ⟨2025, 12, 31⟩ a = none) ∧
    (∀ (betrifftNatuerlichePerson alsGeschaeftsfuehrer befaehigungVorgeschrieben fallDesParagraf16Abs1Satz2 : Bool), (belege ⟨2026, 1, 1⟩ betrifftNatuerlichePerson alsGeschaeftsfuehrer befaehigungVorgeschrieben fallDesParagraf16Abs1Satz2).isSome = true ∧ belege ⟨2025, 12, 31⟩ betrifftNatuerlichePerson alsGeschaeftsfuehrer befaehigungVorgeschrieben fallDesParagraf16Abs1Satz2 = none) ∧
    (∀ (a : Anzeige), (standortangabenNachP339 ⟨2026, 1, 1⟩ a).isSome = true ∧ standortangabenNachP339 ⟨2025, 12, 31⟩ a = none) ∧
    (∀ (vor : Wertung) (andereBestimmung : Bool), (erledigungAnzeige ⟨2026, 1, 1⟩ vor andereBestimmung).isSome = true ∧ erledigungAnzeige ⟨2025, 12, 31⟩ vor andereBestimmung = none) ∧
    (∀ (vor : Wertung), (aenderung81 ⟨2026, 1, 1⟩ vor).isSome = true ∧ aenderung81 ⟨2025, 12, 31⟩ vor = none) ∧
    (∀ (erstattet erlassen : Datum), (bescheidRechtzeitig ⟨2026, 1, 1⟩ erstattet erlassen).isSome = true ∧ bescheidRechtzeitig ⟨2025, 12, 31⟩ erstattet erlassen = none) ∧
    (∀ (bescheidMitKenntnisnahmeAm : Option Datum), (betriebDerAenderungErlaubt ⟨2026, 1, 1⟩ bescheidMitKenntnisnahmeAm).isSome = true ∧ betriebDerAenderungErlaubt ⟨2025, 12, 31⟩ bescheidMitKenntnisnahmeAm = none) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> intros <;> exact ⟨rfl, rfl⟩

end AustrianLawLean.GewO.Anzeigen345

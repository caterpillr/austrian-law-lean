import AustrianLawLean.ASchG.Praeventivdienste
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Landarbeitsgesetz 2021: Sicherheitsfachkräfte, Arbeitsmedizin, Begehungen und Präventionszeit (§§ 242 bis 255 LAG)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, Landarbeitsgesetz 2021 (LAG, Gesetzesnummer `20011524`), CC BY 4.0. § 242 (`NOR40232861`), § 243 (`NOR40232862`), § 244 (`NOR40232863`), § 245 (`NOR40245765`), § 246 (`NOR40245766`), § 247 (`NOR40232866`), § 248 (`NOR40232867`), § 249 (`NOR40232868`), § 250 (`NOR40232869`), § 250a (`NOR40245770`), § 251 (`NOR40232870`), § 252 (`NOR40232871`), § 253 (`NOR40232872`), § 254 (`NOR40232873`), § 255 (`NOR40232874`).

Zeitliche Geltung: §§ 242 bis 255 seit 1. Juli 2021; § 245 Abs 2a, § 246 Abs 5a und § 250a in dieser Fassung seit 1. Juli 2022 (§ 430 Abs 5, BGBl. I Nr. 115/2022), vorher ist der arbeitsmedizinische Fachdienst hier offen. Bestellungen von Sicherheitsfachkräften vor dem 1. Juli 2021 bleiben aufrecht (§ 428 Abs 8).

Zitate:
* **§ 245 Abs 3 Satz 2:** „… wenn wie z. B. in Saison- oder Kampagnebetrieben die vorhersehbare durchschnittliche Arbeitnehmerzahl pro Jahr nicht mehr als 50 Arbeitnehmerinnen und Arbeitnehmer beträgt und an nicht mehr als 60 Tagen im Jahr mehr als 75 Arbeitnehmerinnen und Arbeitnehmer in der Arbeitsstätte beschäftigt werden.“
* **§ 254 Abs 2 Z 1:** „für Arbeitnehmerinnen und Arbeitnehmer an Büroarbeitsplätzen sowie an Arbeitsplätzen mit Büroarbeitsplätzen vergleichbaren Gefährdungen und Belastungen (geringe körperliche Belastung): 1,2 Stunden pro Arbeitnehmerin bzw. Arbeitnehmer,“

## Rechtsprechung

Nicht tragend: Das Modell rechnet nur den Wortlaut. RIS (Justiz), Rechtssätze zu „LAG §N“ für §§ 185 bis 255, abgerufen am 2027-01-01: keine Treffer. VwGH, VfGH, „LArbO“-Normzitate und Materialien nicht durchgesehen.

## Spannungen

Keine eigene.

## Vergleich mit anderen Gesetzen

§§ 242 bis 255 folgen §§ 73 bis 84 ASchG. Gleich: Wege der Bestellung (`ASchG.Praeventivdienste.wegZulaessig`), 1,2 und 1,5 Stunden (`stundenNachAbs2`), 40 und 35 % (`anteileErfuellt`), 5 % (`neuberechnungNoetig`), zwei Stunden je Teil, Abstände der Begehungen. **Abweichend:** Saisonbetriebe 60 statt 30 Tage; kein 53-Personen-Zuschlag für Lehrlinge; kein Nachtarbeitszuschlag; kein Arbeitsschutzausschuss in §§ 185 bis 255; Selbstwahrnehmung zählt je Arbeitsstätte statt insgesamt.

## Nicht modelliert

* `@nicht-modelliert 20011524/p242/abs1/satz2: Einleitung: Wege nach den Z 1 bis 3`
* `@nicht-modelliert 20011524/p242/abs2: Nachweis der Fachkenntnisse, ein Zeugnis einer anerkannten Ausbildung`
* `@nicht-modelliert 20011524/p242/abs3-5: Weisungsfreiheit, Hilfspersonal und Verantwortung`
* `@nicht-modelliert 20011524/p243: Aufgaben, Information und Beiziehung`
* `@nicht-modelliert 20011524/p244/z1-5: einrechenbare Tätigkeiten ohne Höchstmaß`
* `@nicht-modelliert 20011524/p244/z7-8: einrechenbare Tätigkeiten ohne Höchstmaß`
* `@nicht-modelliert 20011524/p245/abs1: Betreuung durch Begehungen, Folge aus Abs 2`
* `@nicht-modelliert 20011524/p245/abs2/satz1: Einleitung der Aufzählung`
* `@nicht-modelliert 20011524/p245/abs2/s1: Gegenstand der Begehungen und weitere nach Erfordernis`
* `@nicht-modelliert 20011524/p245/abs2a/satz2-3: Fachdienst für weitere Begehungen, Verweis auf § 250a`
* `@nicht-modelliert 20011524/p245/abs3/satz3: Betreuung vor der Saison`
* `@nicht-modelliert 20011524/p245/abs4-5: Zurechnung auswärtig Beschäftigter und Anwesenheit`
* `@nicht-modelliert 20011524/p245/abs7: Information und Beratung`
* `@nicht-modelliert 20011524/p246/abs2-4: Zugang zu den Zentren, Datenübermittlung und Verantwortung`
* `@nicht-modelliert 20011524/p246/abs5/satz1-2: Dringlichkeit und Ablehnung bei fehlenden Unterlagen`
* `@nicht-modelliert 20011524/p246/abs5a/satz2-3: Fachdienst für weitere Begehungen`
* `@nicht-modelliert 20011524/p246/abs6-11: Auskunftsrechte, Verweise, Ergebnisse, Daten`
* `@nicht-modelliert 20011524/p247/abs2/satz2: Ärztegesetz bleibt unberührt`
* `@nicht-modelliert 20011524/p247/abs3-4: Hilfspersonal und Verantwortung`
* `@nicht-modelliert 20011524/p248: Aufgaben, Information und Gesundheitsüberwachung auf Wunsch`
* `@nicht-modelliert 20011524/p249/z1-5: einrechenbare Tätigkeiten ohne Höchstmaß`
* `@nicht-modelliert 20011524/p249/z7: Schutzimpfungen, ohne Höchstmaß`
* `@nicht-modelliert 20011524/p249/z9-10: Dokumentation und Koordination`
* `@nicht-modelliert 20011524/p250: Sonstige Fachleute`
* `@nicht-modelliert 20011524/p250a/abs2: Liste der Gesundheitsberufe, Eingabe `gesundheitsberuf``
* `@nicht-modelliert 20011524/p250a/abs3/satz2: Höchstausmaß der Z 6 und 8 darf nicht überschritten werden, von den Höchstgrenzen dort erfasst`
* `@nicht-modelliert 20011524/p250a/abs4-8: Leitung, Zusammenarbeit, Lehrgänge 2017 bis 2021 und Anerkennung ausländischer Ausbildungen (Eingabe `andererWeg`)`
* `@nicht-modelliert 20011524/p251: Zusammenarbeit und gemeinsame Besichtigungen`
* `@nicht-modelliert 20011524/p252: Meldung von Mängeln`
* `@nicht-modelliert 20011524/p253: Abberufung und Beanstandung`
* `@nicht-modelliert 20011524/p254/abs1: Mindestbeschäftigung, Folge aus Abs 2`
* `@nicht-modelliert 20011524/p254/abs3/satz1-2: Maßgebliche Arbeitsstätte, Einrechnung auswärtiger Stellen`
* `@nicht-modelliert 20011524/p254/abs3/satz4: Durchschnitt bei saisonaler Beschäftigung, Eingabe sind die Hundertstel`
* `@nicht-modelliert 20011524/p254/abs5/satz1: Aufteilung unter Berücksichtigung der Verhältnisse`
* `@nicht-modelliert 20011524/p254/abs6: Aufteilung auf mehrere Personen`
* `@nicht-modelliert 20011524/p255: Aufzeichnungen und jährlicher Bericht`

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 242 bis 255 LAG (Sicherheitsfachkräfte, Arbeitsmedizin, Begehungen, Präventionszeit) | `lag_saison_sechzig_tage`, `lag_praeventionszeit_ohne_nacht`, `lag_begehungsabstand`

namespace AustrianLawLean.LAG.Praeventivdienste

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- § 2 Abs 4 Satz 2: Gelten §§ 242 bis 255 für die familieneigene Arbeitskraft? Nur, wenn der Betrieb auch sonstige Arbeitnehmer beschäftigt; für alle anderen ja.
    @key 20011524/p242/abs1/satz1 -/
def praeventivdienstNoetig (familieneigen sonstigeArbeitnehmer : Bool) : Bool := !familieneigen || sonstigeArbeitnehmer

/-- § 242 Abs 1 und § 247 Abs 1: Welche Wege stehen offen? Betriebseigene Fachkräfte immer, externe oder ein Zentrum nur ohne eigenes fachkundiges Personal (wie § 73 Abs 1 ASchG).
    @key 20011524/p242/abs1/z1
    @key 20011524/p242/abs1/z2
    @key 20011524/p242/abs1/z3
    @key 20011524/p247/abs1/satz1
    @key 20011524/p247/abs1/satz2
    @key 20011524/p247/abs1/z1
    @key 20011524/p247/abs1/z2
    @key 20011524/p247/abs1/z3 -/
def wegZulaessig (fachkundigesPersonal : Bool) (w : ASchG.Praeventivdienste.Weg) : Bool := ASchG.Praeventivdienste.wegZulaessig fachkundigesPersonal w

/-- § 247 Abs 2: Wer darf Arbeitsmediziner sein? Berechtigung zur selbstständigen Berufsausübung und anerkannte arbeitsmedizinische Ausbildung.
    @key 20011524/p247/abs2/satz1 -/
def arbeitsmedizinerBestellbar (selbststaendigeAusuebung ausbildung : Bool) : Bool := selbststaendigeAusuebung && ausbildung

/-- § 244 Z 6 und § 249 Z 8: Weiterbildung zählt höchstens bis 15 % der jährlichen Präventionszeit (Minuten, abgerundet).
    @key 20011524/p244/t1/satz1
    @key 20011524/p244/z6
    @key 20011524/p249/z8 -/
def weiterbildungEinrechenbar (praeventionszeitMinuten aufgewendet : Nat) : Nat := min aufgewendet (praeventionszeitMinuten * 15 / 100)

/-- § 249 Z 6: Untersuchungen zählen höchstens bis 20 % der Präventionszeit der Arbeitsmediziner.
    @key 20011524/p249/t1/satz1
    @key 20011524/p249/z6 -/
def untersuchungEinrechenbar (praeventionszeitMinuten aufgewendet : Nat) : Nat := min aufgewendet (praeventionszeitMinuten * 20 / 100)

/-- § 250a Abs 3 Satz 1: Zeit des arbeitsmedizinischen Fachdienstes zählt höchstens bis 30 % der Präventionszeit der Arbeitsmediziner; vor dem 1. Juli 2022 offen.
    @key 20011524/p250a/abs3/satz1 -/
def fachdienstEinrechenbar (tag : Datum) (praeventionszeitMinuten aufgewendet : Nat) : Option Nat :=
  if Datum.lt tag ⟨2022, 7, 1⟩ then none else some (min aufgewendet (praeventionszeitMinuten * 30 / 100))

/-- § 250a Abs 1: Darf jemand als arbeitsmedizinischer Fachdienst beschäftigt werden? Ausbildung und mindestens zwei Jahre Erfahrung in einem Gesundheitsberuf, dazu mindestens 208 Stunden Ausbildung an einer Akademie für Arbeitsmedizin. `andererWeg`: Lehrgang der Jahre 2017 bis 2021 (Abs 6) oder anerkannte ausländische Ausbildung (Abs 7 und 8); dann offen statt nein. Vor dem 1. Juli 2022 offen.
    @key 20011524/p250a/abs1/satz1
    @key 20011524/p250a/abs1/z1
    @key 20011524/p250a/abs1/z2 -/
def fachdienstBeschaeftigbar (tag : Datum) (gesundheitsberuf : Bool) (erfahrungJahre ausbildungStunden : Nat) (andererWeg : Bool) : Wertung :=
  if Datum.lt tag ⟨2022, 7, 1⟩ then .offen
  else if gesundheitsberuf && 2 ≤ erfahrungJahre && 208 ≤ ausbildungStunden then .ja
  else if andererWeg then .offen else .nein

/-- Die Arbeitsstätte für die Betreuung durch Begehungen (§ 245 Abs 2 und 3). -/
structure Staette where
  /-- Regelmäßig Beschäftigte (Abs 3 Satz 1). -/
  regelmaessig : Nat
  /-- Bei wechselnder Zahl: vorhersehbarer Jahresdurchschnitt und Tage im Jahr mit mehr als 75. -/
  wechselnd : Option (Nat × Nat)
  nurBuero : Bool
  deriving DecidableEq, Repr

/-- § 245 Abs 3 Satz 1 und 2: Gelten die Regeln für Arbeitsstätten bis 50? Regelmäßig höchstens 50, oder bei wechselnder Zahl im Durchschnitt höchstens 50 und an höchstens 60 Tagen mehr als 75 (ASchG: 30 Tage).
    @key 20011524/p245/abs3/satz1
    @key 20011524/p245/abs3/satz2 -/
def bisZu50 (s : Staette) : Bool :=
  decide (s.regelmaessig ≤ 50) ||
  (match s.wechselnd with
    | some (durchschnitt, tageUeber75) => decide (durchschnitt ≤ 50 ∧ tageUeber75 ≤ 60)
    | none => false)

/-- § 245 Abs 2: Höchster Abstand der Begehungen in Kalenderjahren: 1 bis 10 Beschäftigte zwei (nur Büro: drei), sonst bis 50 ein Jahr. `none`: keine Arbeitsstätte bis 50 (dann Präventionszeit).
    @key 20011524/p245/abs2/z1
    @key 20011524/p245/abs2/z2
    @key 20011524/p245/abs2/z3 -/
def begehungsintervall (s : Staette) : Option Nat :=
  if s.regelmaessig = 0 then none
  else if s.regelmaessig ≤ 10 then (if s.nurBuero then some 3 else some 2)
  else if bisZu50 s then some 1 else none

/-- § 245 Abs 2a Satz 1 und § 246 Abs 5a Satz 1: Darf die erste Begehung einer reinen Büro-Arbeitsstätte jemand anderer als ein Arbeitsmediziner durchführen? Nein (seit 1. Juli 2022); für andere Begehungen gilt Abs 2.
    @key 20011524/p245/abs2a/satz1
    @key 20011524/p246/abs5a/satz1 -/
def erstbegehungBueroOk (tag : Datum) (nurBuero erstmalig durchArbeitsmediziner : Bool) : Wertung :=
  if Datum.lt tag ⟨2022, 7, 1⟩ || !nurBuero || !erstmalig then .offen else .ofBool durchArbeitsmediziner

/-- § 245 Abs 6: Darf der Arbeitgeber Aufgaben der Sicherheitsfachkraft selbst wahrnehmen? Bis 50 Beschäftigte in der Arbeitsstätte mit Fachkenntnissen, bis 25 mit ausreichenden Kenntnissen, soweit Art der Tätigkeiten und Gefahren es zulassen. § 78b ASchG zählt stattdessen die Beschäftigten insgesamt.
    @key 20011524/p245/abs6/satz1
    @key 20011524/p245/abs6/z1
    @key 20011524/p245/abs6/z2 -/
def selbstWahrnehmen (arbeitnehmerInDerStaette : Nat) (fachkenntnisse grundkenntnisse : Bool) (nachGefahrenMoeglich : Wertung) : Wertung :=
  .und (.ofBool ((arbeitnehmerInDerStaette ≤ 50 && fachkenntnisse) || (arbeitnehmerInDerStaette ≤ 25 && grundkenntnisse))) nachGefahrenMoeglich

/-- § 246 Abs 1: Kann ein Präventionszentrum die Betreuung übernehmen? Arbeitsstätte bis 50, insgesamt höchstens 250 Beschäftigte und kein eigenes fachkundiges Personal.
    @key 20011524/p246/abs1 -/
def praeventionszentrumMoeglich (s : Staette) (beschaeftigteInsgesamt : Nat) (fachkundigesPersonal : Bool) : Bool :=
  bisZu50 s && decide (beschaeftigteInsgesamt ≤ 250) && !fachkundigesPersonal

/-- § 246 Abs 5 Satz 3: Letzter Tag, an dem das Zentrum die Inspektion von einer Ablehnung verständigt haben muss: binnen zwei Wochen. Fällt der Tag auf ein Wochenende, ist eine Verlängerung nicht gerechnet.
    @key 20011524/p246/abs5/satz3 -/
def ablehnungMeldenBis (ablehnung : Datum) : Datum := ablehnung.plusTage 14

-- Gleichwertiger Mutant: Die Zahl der Nachtarbeiter (hier 0) geht in `stundenNachAbs2` nicht ein.
/-- § 254 Abs 2: Präventionszeit in Stunden: 1,2 je Büro- und 1,5 je sonstigem Arbeitsplatz (Beschäftigte in Hundertsteln, Teilzeit anteilig), kaufmännisch gerundet. Anders als § 82a Abs 3 ASchG erhöht Nachtarbeit nichts. Maßgeblich erst in Arbeitsstätten über 50; bis 50 gelten die Begehungen (§ 254 Abs 1 mit § 245, `bisZu50`).
    @key 20011524/p254/abs2/satz1
    @key 20011524/p254/abs2/z1
    @key 20011524/p254/abs2/z2
    @key 20011524/p254/abs3/satz3
    @key 20011524/p254/abs2/s1/satz1 -/
def praeventionszeitStunden (bueroHundertstel sonstigeHundertstel : Nat) : Nat :=
  ASchG.Praeventivdienste.stundenNachAbs2 ⟨bueroHundertstel, sonstigeHundertstel, 0⟩

/-- § 254 Abs 2 letzter Satz: Neu berechnet wird im laufenden Jahr erst bei mehr als 5 % Änderung der Arbeitnehmerzahl.
    @key 20011524/p254/abs2/s1/satz2 -/
def neuberechnungNoetig (alt neu : Nat) : Bool := ASchG.Praeventivdienste.neuberechnungNoetig alt neu

/-- § 254 Abs 4: Mindestanteile (in Zehntelstunden): Sicherheitsfachkräfte 40 %, Arbeitsmediziner 35 %, mit sonstigen Fachleuten zusammen die ganze Zeit.
    @key 20011524/p254/abs4/satz1
    @key 20011524/p254/abs4/satz2 -/
def anteileErfuellt (zeit sfk am sonstige : Nat) : Bool := ASchG.Praeventivdienste.anteileErfuellt zeit sfk am sonstige

/-- § 254 Abs 5 Satz 2: Jeder Teil der Aufteilung auf das Jahr hat mindestens zwei Stunden (in Zehntelstunden).
    @key 20011524/p254/abs5/satz2 -/
def aufteilungOk (teile : List Nat) : Bool := ASchG.Praeventivdienste.aufteilungOk teile

/-! ## Sätze -/

/-- Befund (§ 245 Abs 3 gegen § 77a Abs 5 ASchG): Im Saisonbetrieb sind 45 Spitzentage in der Landwirtschaft unschädlich, im ASchG nicht. -/
theorem lag_saison_sechzig_tage :
    bisZu50 ⟨90, some (40, 45), false⟩ = true ∧ bisZu50 ⟨90, some (40, 60), false⟩ = true ∧ bisZu50 ⟨90, some (40, 61), false⟩ = false ∧
    bisZu50 ⟨90, some (50, 0), false⟩ = true ∧ bisZu50 ⟨90, some (51, 0), false⟩ = false ∧ bisZu50 ⟨50, none, false⟩ = true ∧ bisZu50 ⟨51, none, false⟩ = false ∧
    ASchG.Praeventivdienste.bisZu50 { regelmaessig := 90, wechselnd := some (40, 45) } = false := by decide

/-- Befund (§ 245 Abs 2): Abstände in Kalenderjahren. -/
theorem lag_begehungsabstand :
    begehungsintervall ⟨0, none, false⟩ = none ∧ begehungsintervall ⟨10, none, false⟩ = some 2 ∧
    begehungsintervall ⟨10, none, true⟩ = some 3 ∧ begehungsintervall ⟨11, none, true⟩ = some 1 ∧
    begehungsintervall ⟨50, none, false⟩ = some 1 ∧ begehungsintervall ⟨51, none, false⟩ = none := by decide

/-- Befund (§ 254 gegen § 82a Abs 3 ASchG): 60 Vollzeitkräfte an sonstigen Arbeitsplätzen: 90 Stunden; Nachtarbeit ändert nur im ASchG etwas (dort in Zehntelstunden: 910 bei zwei Personen mit genug Nächten). -/
theorem lag_praeventionszeit_ohne_nacht :
    praeventionszeitStunden 0 6000 = 90 ∧ praeventionszeitStunden 6000 0 = 72 ∧
    ASchG.Praeventivdienste.praeventionszeit ⟨0, 6000, 2⟩ = 910 ∧ neuberechnungNoetig 100 106 = true ∧ neuberechnungNoetig 100 105 = false ∧ neuberechnungNoetig 1000 1051 = true ∧ neuberechnungNoetig 1051 1000 = false ∧
    anteileErfuellt 150 60 53 37 = true ∧ anteileErfuellt 150 59 53 38 = false ∧ aufteilungOk [20, 30] = true ∧ aufteilungOk [19] = false := by decide

/-- Befund: Selbst wahrnehmen, Präventionszentrum, Einrechnung, Fachdienst. -/
theorem lag_praevention_beispiele :
    selbstWahrnehmen 50 true false .ja = .ja ∧ selbstWahrnehmen 51 true true .ja = .nein ∧ selbstWahrnehmen 25 false true .ja = .ja ∧
    selbstWahrnehmen 26 false true .ja = .nein ∧ selbstWahrnehmen 25 false true .offen = .offen ∧
    praeventionszentrumMoeglich ⟨50, none, false⟩ 250 false = true ∧ praeventionszentrumMoeglich ⟨50, none, false⟩ 251 false = false ∧
    praeventionszentrumMoeglich ⟨50, none, false⟩ 250 true = false ∧ praeventionszentrumMoeglich ⟨51, none, false⟩ 100 false = false ∧
    praeventivdienstNoetig true false = false ∧ praeventivdienstNoetig true true = true ∧ praeventivdienstNoetig false false = true ∧
    weiterbildungEinrechenbar 1000 200 = 150 ∧ weiterbildungEinrechenbar 1000 100 = 100 ∧ untersuchungEinrechenbar 1000 500 = 200 ∧
    arbeitsmedizinerBestellbar true true = true ∧ arbeitsmedizinerBestellbar true false = false ∧ arbeitsmedizinerBestellbar false true = false ∧
    wegZulaessig true .extern = false ∧ wegZulaessig false .extern = true := by decide

/-- Befund: Fachdienst und Ablehnung mit Datum. -/
theorem lag_fachdienst_ab_2022 :
    fachdienstEinrechenbar ⟨2022, 6, 30⟩ 1000 500 = none ∧ fachdienstEinrechenbar ⟨2022, 7, 1⟩ 1000 500 = some 300 ∧
    fachdienstBeschaeftigbar ⟨2022, 6, 30⟩ true 5 300 false = .offen ∧ fachdienstBeschaeftigbar ⟨2022, 7, 1⟩ true 2 208 false = .ja ∧
    fachdienstBeschaeftigbar ⟨2027, 1, 1⟩ true 1 208 false = .nein ∧ fachdienstBeschaeftigbar ⟨2027, 1, 1⟩ true 2 207 false = .nein ∧
    fachdienstBeschaeftigbar ⟨2027, 1, 1⟩ false 9 999 false = .nein ∧
    fachdienstBeschaeftigbar ⟨2027, 1, 1⟩ true 2 0 true = .offen ∧ ablehnungMeldenBis ⟨2027, 3, 1⟩ = ⟨2027, 3, 15⟩ ∧
    erstbegehungBueroOk ⟨2022, 6, 30⟩ true true true = .offen ∧ erstbegehungBueroOk ⟨2022, 7, 1⟩ true true true = .ja ∧
    erstbegehungBueroOk ⟨2027, 1, 1⟩ true true false = .nein ∧ erstbegehungBueroOk ⟨2027, 1, 1⟩ false true false = .offen ∧
    erstbegehungBueroOk ⟨2027, 1, 1⟩ true false false = .offen := by decide +kernel

end AustrianLawLean.LAG.Praeventivdienste

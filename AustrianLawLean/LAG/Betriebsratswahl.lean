import AustrianLawLean.ArbVG.Wahlrecht
import AustrianLawLean.ArbVG.Wahlverfahren51
import AustrianLawLean.ArbVG.Wahlvorbereitung55
import AustrianLawLean.ArbVG.Wahlanfechtung59
import AustrianLawLean.LAG.Betriebsuebergang

/-!
# Landarbeitsgesetz 2021: Betriebsratswahl, Anfechtung und Nichtigkeit (§§ 292 bis 302 LAG)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, Landarbeitsgesetz 2021 (LAG, Gesetzesnummer `20011524`), CC BY 4.0. § 292 (`NOR40232911`), § 293 (`NOR40232912`), § 294 (`NOR40232913`), § 295 (`NOR40232914`), § 296 (`NOR40232915`), § 297 (`NOR40232916`), § 298 (`NOR40232917`), § 299 (`NOR40232918`), § 300 (`NOR40232919`), § 301 (`NOR40232920`), § 302 (`NOR40232921`).

Zeitliche Geltung: seit 1. Juli 2021 (§ 430 Abs 1). Älteres Recht ist nicht modelliert; bestehende Betriebsräte bleiben bis zum Ende ihrer Tätigkeitsdauer (§ 428 Abs 13).

Zitate:
* **§ 297 Abs 4 Satz 1:** „Die Wahlvorschläge sind schriftlich einzubringen und von mindestens doppelt so vielen wahlberechtigten Arbeitnehmerinnen und Arbeitnehmern zu unterfertigen, als Betriebsratsmitglieder zu wählen sind.“
* **§ 297 Abs 6 Satz 2:** „In diesem Fall kann jede Arbeitnehmerin und jeder Arbeitnehmer des Betriebes die zuständige freiwillige Berufsvereinigung oder gesetzliche Interessenvertretung der Arbeitnehmerinnen und Arbeitnehmer die Betriebs- bzw. Gruppenversammlung einberufen.“

## Rechtsprechung

Die Klagerechte des § 301 rechnet das Modell wie `ArbVG.Wahlanfechtung59`, dessen Lesart auf RS0107223 (Betriebsinhaber nur bei veränderter Struktur der Betriebsverfassung) und RS0133766 (entlassene Arbeitnehmer nicht) beruht; beide ergingen zum gleichlautenden § 59 ArbVG. Rechtssätze zu „LAG §N“ (RIS Justiz, abgerufen am 2027-01-01): keine Treffer für §§ 292 bis 302; VwGH und VfGH nicht abgefragt.

Zum Vorläufer: 4 Ob 5/67 (31. Jänner 1967, Salzburger Landarbeitsordnung) behandelt eine Wahl ohne Wahlvorstand, Wählerliste, schriftlichen Wahlvorschlag und gewahrtes Wahlgeheimnis als absolut nichtig; ein Betriebsrat bestand nicht. Das stützt § 302 (Nichtigkeit neben der befristeten Anfechtung). Nach 4 Ob 51/85 ändert die Aufnahme in die Wählerliste eines anderen Betriebs nichts an der Zugehörigkeit zum eigenen.

## Spannungen

* **Art:** Wortlaut. **Wortlaut:** § 297 Abs 6 Satz 2 reiht „jede Arbeitnehmerin und jeder Arbeitnehmer des Betriebes die zuständige freiwillige Berufsvereinigung“ ohne Beistrich aneinander. **Modell:** Gelesen wie § 55 Abs 5 ArbVG als Aufzählung: jede Arbeitnehmerin, die Berufsvereinigung und die Interessenvertretung können einberufen.

## Vergleich mit dem ArbVG

Gleich (Wortlaut, übernommen): Zahl der Mitglieder (§ 50), Wahlgrundsätze und d’Hondt (§ 51), aktives Wahlrecht (§ 52), Saisonbetriebe und Externe (§ 53), Wahlvorstand (§ 54 Abs 1, 2, 3 und 5), Aufgaben des Wahlvorstands (§ 55 Abs 2 und 3), Enthebung (§ 55 Abs 5), Briefwahl (§ 56 Abs 3), vereinfachtes Verfahren (§ 58), Anfechtungsberechtigte und Nichtigkeit (§§ 59, 60).
Abweichend: Heimarbeiter nennt das LAG weder als Arbeitnehmer (§ 36 Abs 1 ArbVG) noch beim Ausschluss von der Wählbarkeit; ausgeschlossen sind die nach § 2 Abs 3 ausgenommenen Familienangehörigen (§ 295 Abs 3); Wahlvorschläge brauchen immer das Doppelte der zu wählenden Mitglieder, das sind ab 101 Arbeitnehmern mehr Unterschriften als nach dem ArbVG (10 statt 9 bei 101, 12 statt 10 bei 201), und Unterschriften der Wahlwerber zählen bis zur Zahl der zu wählenden Mitglieder statt bis zur Hälfte (§ 297 Abs 4); kein Rücknahmeverbot; kein einheitlicher Stimmzettel und keine Verzichtsregel (§ 298; § 56 Abs 2 und 4 ArbVG); der Wahlvorstand wird ohne Handerheben-Regel gewählt; keine Mitteilung an das Arbeitsinspektorat (§ 299); Anfechtung beim Arbeits- und Sozialgericht ohne Stimmzettel-Grund (§ 301); Monatsfrist nach dem Europäischen Fristenübereinkommen.

## Annahmen

Der Tag, an dem die Anfechtung als eingebracht gilt (bei Aufgabe zur Post der Aufgabetag, § 89 GOG), ist Eingabe.

## Nicht modelliert

* `@nicht-modelliert 20011524/p292/abs3: Sollvorschrift über die Vertretung im Verhältnis`
* `@nicht-modelliert 20011524/p297/abs1/satz2: sinngemäße Anwendung der §§ 362 und 363, gehört zu Paket 6`
* `@nicht-modelliert 20011524/p297/abs5: Sollvorschrift`
* `@nicht-modelliert 20011524/p298/abs1: Zuständigkeit des Wahlvorstands`
* `@nicht-modelliert 20011524/p298/abs2/satz2: Form der Stimmabgabe ohne weitere Bedingung`
* `@nicht-modelliert 20011524/p302/t1/satz2: Bindungswirkung der Entscheidung`

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 292 bis 302 LAG (Betriebsratswahl, Wahlvorschläge, Anfechtung) | `lag_wahlvorschlag_immer_das_doppelte`, `lag_anfechtung_monatsfrist`

namespace AustrianLawLean.LAG.Betriebsratswahl

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ArbVG
open AustrianLawLean.ArbVG.Wahlrecht (Waehler Kandidat)

/-- § 292 Abs 1 und 2: Zahl der Mitglieder nach der Zahl am Tag der Versammlung zur Wahl des Wahlvorstands; spätere Änderungen zählen nicht.
    @key 20011524/p292/abs1
    @key 20011524/p292/abs2 -/
def lag_mitgliederzahl (amStichtag : Nat) : Nat := Betriebsrat.mitgliederzahl amStichtag

/-- § 293 Abs 1: Persönliche Stimmabgabe oder Briefwahl in den Fällen des § 298 Abs 3.
    @key 20011524/p293/abs1 -/
def lag_stimmabgabeZulaessig (brieflich briefwahlBerechtigt : Bool) : Bool := Wahlverfahren51.arbvgStimmabgabe brieflich briefwahlBerechtigt

/-- § 293 Abs 2: Verhältniswahl nach d'Hondt, Los bei gleichem Anspruch.
    @key 20011524/p293/abs2 -/
def lag_verteilung (stimmen kandidaten : List Nat) (k : Nat) : Wahlverfahren51.Verteilung := Wahlverfahren51.arbvgVerteilung stimmen kandidaten k

/-- § 293 Abs 3: Nur ein Wahlvorschlag: mehr als die Hälfte der abgegebenen Stimmen.
    @key 20011524/p293/abs3 -/
def lag_einVorschlagGewaehlt (ja abgegeben : Nat) : Bool := Wahlverfahren51.arbvgEinVorschlagGewaehlt ja abgegeben

/-- § 294 Abs 1: Wahlberechtigt ab 16 am Stichtag, beschäftigt am Stichtag und am Wahltag.
    @key 20011524/p294/abs1 -/
def lag_aktivWahlberechtigt (w : Waehler) : Wertung := Wahlrecht.aktivWahlberechtigt w

/-- § 294 Abs 2: Bei getrennten Wahlen muss man zur Gruppe gehören.
    @key 20011524/p294/abs2 -/
def lag_gruppeGenuegt (getrennteWahl gleicheGruppe : Bool) : Bool := Wahlvorbereitung55.gruppeGenuegt getrennteWahl gleicheGruppe

/-- § 295 Abs 1 bis 5: Ist die Person wählbar? `ausgenommenNachP2Abs3`: Familienangehöriger, den § 2 Abs 3 ausnimmt. Bei Heimarbeitern ist ein sonst bejahtes Ergebnis `offen`, weil das LAG sie nicht nennt.
    @key 20011524/p295/abs1
    @key 20011524/p295/abs1/z1-2
    @key 20011524/p295/abs2
    @key 20011524/p295/abs3
    @key 20011524/p295/abs3/z1-2
    @key 20011524/p295/abs5 -/
def lag_wahlbar (k : Kandidat) (ausgenommenNachP2Abs3 : Bool) : Wertung :=
  if ausgenommenNachP2Abs3 then .nein
  else (Wahlrecht.wahlbar { k with heimarbeiter := false }).und (if k.heimarbeiter then .offen else .ja)

/-- § 295 Abs 4: Funktionäre der Berufsvereinigung: ab vier Mandaten, drei Viertel müssen aus dem Betrieb sein, nur ein Betriebsrat.
    @key 20011524/p295/abs4/satz1
    @key 20011524/p295/abs4/satz2
    @key 20011524/p295/abs4/satz3 -/
def lag_externeZulaessig (mandate externe : Nat) (schonInAnderemBetriebsrat : Bool) : Bool :=
  Wahlvorbereitung55.externeZulaessig mandate externe schonInAnderemBetriebsrat

/-- § 295 Abs 6: Ist es ein Saisonbetrieb?
    @key 20011524/p295/abs6 -/
def lag_saisonbetrieb (nurZuBestimmtenJahreszeiten regelmaessigErheblichVerstaerkt : Wertung) : Wertung :=
  Wahlvorbereitung55.saisonbetrieb nurZuBestimmtenJahreszeiten regelmaessigErheblichVerstaerkt

/-- § 296 Abs 1: Wird der Wahlvorstand so rechtzeitig bestellt, dass sich der neue Betriebsrat unmittelbar nach Ablauf der alten Dauer konstituieren kann?
    @key 20011524/p296/abs1 -/
def lag_bestellungRechtzeitig (bestellt : Datum) (tageBisKonstituierung : Nat) (ablauf : Datum) : Bool :=
  Wahlverfahren51.arbvgBestellungRechtzeitig bestellt tageBisKonstituierung ablauf

/-- § 296 Abs 2: Ist unverzüglich ein Wahlvorstand zu bestellen?
    @key 20011524/p296/abs2 -/
def lag_neuerWahlvorstandUnverzueglich (nichtigFestgestellt vorzeitigBeendet : Wertung) : Wertung :=
  Wahlverfahren51.arbvgNeuerWahlvorstandUnverzueglich nichtigFestgestellt vorzeitigBeendet

/-- § 296 Abs 3: Ist der Wahlvorstand richtig zusammengesetzt? `vereinfacht`: § 300 Z 2.
    @key 20011524/p296/abs3
    @key 20011524/p300/z2 -/
def lag_wahlvorstandZulaessig (vereinfacht : Bool) (arbeitnehmer externe dauernd : Nat) : Bool :=
  Wahlverfahren51.arbvgWahlvorstandZulaessig vereinfacht arbeitnehmer externe dauernd

/-- § 296 Abs 4: Welcher Vorschlag für den Wahlvorstand ist gewählt?
    @key 20011524/p296/abs4 -/
def lag_wahlvorstandGewaehlt (stimmen : List Nat) : Wahlverfahren51.Vorschlagswahl := Wahlverfahren51.arbvgWahlvorstandGewaehlt stimmen

/-- § 296 Abs 5: Bestellt die Versammlung im neuen Betrieb den Wahlvorstand binnen vier Wochen nach der Aufnahme?
    @key 20011524/p296/abs5 -/
def lag_bestellungImNeuenBetriebRechtzeitig (aufnahme bestellt : Datum) : Wertung :=
  Betriebsuebergang.abBis aufnahme (aufnahme.plusTage 28) bestellt

/-- § 297 Abs 1 Satz 1: Wird die Wahl innerhalb von vier Wochen nach der Bestellung durchgeführt?
    @key 20011524/p297/abs1/satz1 -/
def lag_wahlInFrist (bestellt wahltag : Datum) : Wertung := Betriebsuebergang.abBis bestellt (bestellt.plusTage 28) wahltag

/-- § 297 Abs 2: Welche Aufgaben des Wahlvorstands sind noch offen?
    @key 20011524/p297/abs2 -/
def lag_offeneAufgaben (erledigt : List Wahlvorbereitung55.Wahlaufgabe) : List Wahlvorbereitung55.Wahlaufgabe :=
  Wahlvorbereitung55.offeneAufgaben erledigt

/-- § 297 Abs 3: Ist die Pflicht des Betriebsinhabers zu den Verzeichnissen verletzt?
    @key 20011524/p297/abs3 -/
def lag_verzeichnisseVerletzt (rechtzeitigUebergeben : Wertung) : Wertung := Wahlvorbereitung55.verzeichnisseVerletzt rechtzeitigUebergeben

/-- § 297 Abs 4 Satz 1: Nötige Unterschriften: doppelt so viele wie Mitglieder, ohne Zuschlag; `none` unter fünf Arbeitnehmern.
    @key 20011524/p297/abs4/satz1 -/
def lag_unterschriftenNoetig (arbeitnehmer : Nat) : Option Nat :=
  if arbeitnehmer < 5 then none else some (2 * Betriebsrat.mitgliederzahl arbeitnehmer)

/-- § 297 Abs 4 Satz 1 und 2: Ist der Wahlvorschlag unterstützt? Unterschriften der Wahlwerber zählen nur bis zur Zahl der zu wählenden Mitglieder.
    @key 20011524/p297/abs4/satz2 -/
def lag_wahlvorschlagGueltig (arbeitnehmer unterstuetzer wahlwerberUnterschriften : Nat) : Option Bool :=
  (lag_unterschriftenNoetig arbeitnehmer).map fun n =>
    decide (n ≤ unterstuetzer + min wahlwerberUnterschriften (Betriebsrat.mitgliederzahl arbeitnehmer))

/-- § 297 Abs 4 Satz 3: Sind zugelassene Wahlvorschläge noch aufzulegen?
    @key 20011524/p297/abs4/satz3 -/
def lag_auflegenOffen (zugelassen aufgelegt : Bool) : Bool := Wahlvorbereitung55.auflegenOffen zugelassen aufgelegt

/-- § 297 Abs 6 Satz 1: Ist der Wahlvorstand zu entheben? Nach acht Wochen ohne ausreichende Erfüllung.
    @key 20011524/p297/abs6/satz1 -/
def lag_wahlvorstandZuEntheben (bestellt heute : Datum) (ausreichendErfuellt : Wertung) : Wertung :=
  (Elternkarenz.bisZum (bestellt.plusTage 56) heute).nicht.und ausreichendErfuellt.nicht

/-- § 297 Abs 6 Satz 2: Darf diese Stelle nach der Enthebung die Versammlung einberufen?
    @key 20011524/p297/abs6/satz2 -/
def lag_darfNachEnthebungEinberufen (e : Wahlvorbereitung55.Einberufer) : Bool := Wahlvorbereitung55.darfNachEnthebungEinberufen e

/-- § 297 Abs 6 Satz 3: Steht die Bestellung eines neuen Wahlvorstands noch aus?
    @key 20011524/p297/abs6/satz3 -/
def lag_neuerWahlvorstandOffen (nachEnthebungEinberufen bestellt : Bool) : Bool :=
  Wahlvorbereitung55.neuerWahlvorstandOffen nachEnthebungEinberufen bestellt

/-- § 298 Abs 2 und 3: Eine Stimme, persönlich; Briefwahl nur mit Recht.
    @key 20011524/p298/abs2/satz1
    @key 20011524/p298/abs2/satz3 -/
def lag_stimmeZulaessig (stimmen : Nat) (brieflich briefwahlBerechtigt vertreten : Bool) : Bool :=
  Wahlverfahren51.arbvgStimmeZulaessig stimmen brieflich briefwahlBerechtigt vertreten

/-- § 298 Abs 3: Recht auf Briefwahl; vor dem 1. Juli 2021 macht die Funktion keine Aussage (`none`).
    @key 20011524/p298/abs3/satz1
    @key 20011524/p298/abs3/satz2 -/
def lag_briefwahlRecht (g : Wahlverfahren51.Grund) (wahltag : Datum) : Option Wertung :=
  if Datum.lt wahltag ⟨2021, 7, 1⟩ then none else Wahlverfahren51.arbvgBriefwahlRecht g wahltag

/-- § 299: Ist das Ergebnis überall bekannt gemacht: Kundmachung, Inhaber, Berufsvereinigungen, Interessenvertretung?
    @key 20011524/p299 -/
def lag_mitteilungVollstaendig (s : List Wahlverfahren51.Stelle) : Bool :=
  [Wahlverfahren51.Stelle.kundmachungImBetrieb, .betriebsinhaber, .berufsvereinigungen, .interessenvertretung].all s.contains

/-- § 300: Vereinfachtes Verfahren bei bis zu zwei Mitgliedern.
    @key 20011524/p300/t1/satz1
    @key 20011524/p300/z1 -/
def lag_vereinfacht (arbeitnehmer : Nat) : Bool := Wahlverfahren51.arbvgVereinfacht arbeitnehmer

/-- § 300 Z 3: Gesonderte Wahlgänge, wenn keine Vorschläge eingebracht wurden.
    @key 20011524/p300/z3 -/
def lag_wahlgaenge (vorschlaegeEingebracht : Bool) (mitglieder ersatz : Nat) : Option Nat :=
  Wahlverfahren51.arbvgWahlgaenge vorschlaegeEingebracht mitglieder ersatz

/-- § 300 Z 4: Erster Wahlgang: Mehrheit oder Stichwahl.
    @key 20011524/p300/z4 -/
def lag_ersterWahlgang (stimmen : List Nat) (abgegeben : Nat) : Wahlverfahren51.Wahlgang := Wahlverfahren51.arbvgErsterWahlgang stimmen abgegeben

/-- § 300 Z 4: Zweiter Wahlgang. -/
def lag_zweiterWahlgang (erster zweiter : Nat) : Wahlverfahren51.Wahlgang := Wahlverfahren51.arbvgZweiterWahlgang erster zweiter

/-- § 301 Abs 1 und 2: Wer darf anfechten?
    @key 20011524/p301/abs1
    @key 20011524/p301/abs2 -/
def lag_anfechtungsBerechtigt (w : Wahlanfechtung59.Weg) (a : Wahlanfechtung59.Anfechter) (strukturenVeraendert : Wertung) : Wertung :=
  Wahlanfechtung59.arbvgBerechtigt w a strukturenVeraendert

/-- § 301 Abs 1: Grund: wesentliche Verletzung, die das Ergebnis beeinflussen konnte. -/
def lag_anfechtungsGrund (wesentlichVerletzt beeinflussbar : Wertung) : Wertung := wesentlichVerletzt.und beeinflussbar

/-- § 301: Ist die Anfechtung rechtzeitig? Ein Monat ab der Mitteilung; vor der Mitteilung macht die Funktion keine Aussage. -/
def lag_anfechtungRechtzeitig (mitteilung eingebracht : Datum) : Wertung :=
  Betriebsuebergang.abBis mitteilung (mitteilung.plusMonate 1) eingebracht

/-- § 302: Nichtigkeitsfeststellung jederzeit bei rechtlichem Interesse.
    @key 20011524/p302/t1/satz1 -/
def lag_nichtigkeitsantrag (rechtlichesInteresse : Wertung) (tag : Datum) : Wertung :=
  Wahlanfechtung59.arbvgNichtigkeitsklage rechtlichesInteresse tag

/-! ## Sätze -/

/-- Abweichung: Bei 101 Arbeitnehmern braucht ein Wahlvorschlag in der Land- und Forstwirtschaft 10 Unterschriften, nach dem ArbVG mit Wahlordnung 9; bis 100 sind es gleich viele. -/
theorem lag_wahlvorschlag_immer_das_doppelte :
    lag_unterschriftenNoetig 101 = some 10 ∧ Wahlrecht.unterschriftenNoetig 101 = some 9 ∧
    lag_unterschriftenNoetig 100 = some 8 ∧ Wahlrecht.unterschriftenNoetig 100 = some 8 ∧
    lag_unterschriftenNoetig 201 = some 12 ∧ Wahlrecht.unterschriftenNoetig 201 = some 10 ∧ lag_unterschriftenNoetig 4 = none ∧
    lag_wahlvorschlagGueltig 20 3 3 = some true ∧ lag_wahlvorschlagGueltig 20 2 9 = some false ∧
    lag_wahlvorschlagGueltig 20 6 0 = some true ∧ lag_wahlvorschlagGueltig 20 5 0 = some false ∧
    Wahlrecht.wahlvorschlagGueltig 20 2 4 = some false ∧ lag_wahlvorschlagGueltig 20 3 9 = some true := by decide

/-- Heimarbeiter: im ArbVG nicht wählbar, im LAG offen. Ausgenommene Familienangehörige sind nicht wählbar. -/
theorem lag_waehlbarkeit :
    let k : Kandidat := { alterAmTagDerAusschreibung := 18, beschaeftigtSeit := ⟨2026, 1, 1⟩, ausschreibung := ⟨2026, 7, 1⟩, arbeitnehmer := .ja, funktionaerNachAbs4 := .nein, angehoerigerDesBetriebsinhabers := false, angehoerigerEinesOrganmitglieds := false, heimarbeiter := false, neuerrichtetOderSaisonbetrieb := .nein }
    lag_wahlbar k false = .ja ∧ lag_wahlbar { k with heimarbeiter := true } false = .offen ∧
    Wahlrecht.wahlbar { k with heimarbeiter := true } = .nein ∧
    lag_wahlbar { k with heimarbeiter := true, alterAmTagDerAusschreibung := 17 } false = .nein ∧ lag_wahlbar k true = .nein ∧
    lag_wahlbar { k with alterAmTagDerAusschreibung := 17 } false = .nein ∧ lag_wahlbar { k with beschaeftigtSeit := ⟨2026, 1, 2⟩ } false = .nein ∧
    lag_wahlbar { k with beschaeftigtSeit := ⟨2026, 1, 2⟩, neuerrichtetOderSaisonbetrieb := .ja } false = .ja ∧
    lag_externeZulaessig 4 1 false = true ∧ lag_externeZulaessig 3 1 false = false ∧ lag_externeZulaessig 4 1 true = false ∧
    lag_saisonbetrieb .nein .ja = .ja := by decide

/-- Wahlberechtigung, Wahlgrundsätze, Zahl der Mitglieder und Wahlvorstand. -/
theorem lag_wahlgrundsaetze :
    lag_mitgliederzahl 4 = 0 ∧ lag_mitgliederzahl 20 = 3 ∧ lag_stimmabgabeZulaessig true false = false ∧
    lag_stimmabgabeZulaessig true true = true ∧ lag_einVorschlagGewaehlt 5 9 = true ∧ lag_einVorschlagGewaehlt 5 10 = false ∧
    lag_aktivWahlberechtigt { alterAmStichtag := 16, beschaeftigtAmStichtag := true, beschaeftigtAmWahltag := true, arbeitnehmer := .ja } = .ja ∧
    lag_aktivWahlberechtigt { alterAmStichtag := 15, beschaeftigtAmStichtag := true, beschaeftigtAmWahltag := true, arbeitnehmer := .ja } = .nein ∧
    lag_gruppeGenuegt true false = false ∧ lag_gruppeGenuegt false false = true ∧
    lag_neuerWahlvorstandUnverzueglich .nein .ja = .ja ∧ lag_neuerWahlvorstandUnverzueglich .nein .nein = .nein ∧
    lag_wahlvorstandZulaessig false 2 1 20 = true ∧ lag_wahlvorstandZulaessig false 2 1 19 = false ∧
    lag_wahlvorstandZulaessig true 1 0 7 = true ∧ lag_wahlvorstandGewaehlt [2, 5] = .gewaehlt 1 ∧
    lag_wahlvorstandGewaehlt [3] = .gewaehlt 0 := by decide

/-- Vorbereitung und Durchführung der Wahl. -/
theorem lag_wahlablauf :
    lag_bestellungRechtzeitig ⟨2027, 1, 1⟩ 40 ⟨2027, 2, 28⟩ = true ∧ lag_bestellungRechtzeitig ⟨2027, 1, 1⟩ 90 ⟨2027, 2, 28⟩ = false ∧
    lag_offeneAufgaben [] ≠ [] ∧ lag_verzeichnisseVerletzt .ja = .nein ∧ lag_auflegenOffen true false = true ∧
    lag_darfNachEnthebungEinberufen .arbeitnehmerDesBetriebs = true ∧ lag_darfNachEnthebungEinberufen .betriebsinhaber = false ∧
    lag_neuerWahlvorstandOffen true false = true ∧ lag_stimmeZulaessig 1 false false false = true ∧
    lag_stimmeZulaessig 2 false false false = false ∧ lag_stimmeZulaessig 1 false false true = false ∧
    lag_briefwahlRecht .krankheit ⟨2027, 1, 4⟩ = some .ja ∧ lag_briefwahlRecht .keiner ⟨2027, 1, 4⟩ = some .nein ∧
    lag_briefwahlRecht .krankheit ⟨2021, 7, 1⟩ = some .ja ∧ lag_briefwahlRecht .krankheit ⟨2021, 6, 30⟩ = none ∧
    lag_mitteilungVollstaendig [.kundmachungImBetrieb, .betriebsinhaber, .berufsvereinigungen, .interessenvertretung] = true ∧
    lag_mitteilungVollstaendig [.kundmachungImBetrieb, .betriebsinhaber, .berufsvereinigungen] = false ∧
    Wahlverfahren51.arbvgMitteilungVollstaendig [.kundmachungImBetrieb, .betriebsinhaber, .berufsvereinigungen, .interessenvertretung] = false ∧
    lag_vereinfacht 19 = true ∧ lag_vereinfacht 20 = false ∧ lag_wahlgaenge false 2 2 = some 4 ∧ lag_wahlgaenge true 2 2 = none ∧
    lag_ersterWahlgang [6, 2] 10 = .gewaehlt 0 ∧ lag_zweiterWahlgang 2 3 = .gewaehlt 1 ∧
    lag_verteilung [10, 5] [3, 3] 3 = Wahlverfahren51.arbvgVerteilung [10, 5] [3, 3] 3 := by decide +kernel

/-- Fristen des Wahlvorstands: am letzten Tag ja, am Tag danach nein, vor dem Beginn offen. -/
theorem lag_wahlfristen :
    lag_bestellungImNeuenBetriebRechtzeitig ⟨2027, 6, 1⟩ ⟨2027, 6, 29⟩ = .ja ∧
    lag_bestellungImNeuenBetriebRechtzeitig ⟨2027, 6, 1⟩ ⟨2027, 6, 30⟩ = .nein ∧
    lag_bestellungImNeuenBetriebRechtzeitig ⟨2027, 6, 1⟩ ⟨2027, 5, 31⟩ = .offen ∧
    lag_wahlInFrist ⟨2027, 6, 1⟩ ⟨2027, 6, 29⟩ = .ja ∧ lag_wahlInFrist ⟨2027, 6, 1⟩ ⟨2027, 6, 30⟩ = .nein ∧
    lag_wahlInFrist ⟨2027, 6, 1⟩ ⟨2027, 5, 31⟩ = .offen ∧
    lag_wahlvorstandZuEntheben ⟨2027, 6, 1⟩ ⟨2027, 7, 27⟩ .nein = .nein ∧
    lag_wahlvorstandZuEntheben ⟨2027, 6, 1⟩ ⟨2027, 7, 28⟩ .nein = .ja ∧
    lag_wahlvorstandZuEntheben ⟨2027, 6, 1⟩ ⟨2027, 7, 28⟩ .ja = .nein := by decide +kernel

/-- Anfechtung: binnen eines Monats ab der Mitteilung; Nichtigkeit jederzeit. -/
theorem lag_anfechtung_monatsfrist :
    lag_anfechtungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ = .ja ∧ lag_anfechtungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 4, 2⟩ = .nein ∧
    lag_anfechtungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 2, 28⟩ = .offen ∧ lag_anfechtungRechtzeitig ⟨2027, 8, 31⟩ ⟨2027, 10, 1⟩ = .nein ∧ lag_anfechtungRechtzeitig ⟨2027, 8, 31⟩ ⟨2027, 9, 30⟩ = .ja ∧
    lag_anfechtungsBerechtigt .fehler .betriebsinhaber .ja = .nein ∧ lag_anfechtungsBerechtigt .nichtDurchzufuehren .betriebsinhaber .ja = .ja ∧
    lag_anfechtungsBerechtigt .fehler .wahlberechtigter .nein = .ja ∧ lag_anfechtungsGrund .ja .nein = .nein ∧
    lag_anfechtungsGrund .ja .ja = .ja ∧ lag_nichtigkeitsantrag .ja ⟨2030, 1, 1⟩ = .ja ∧ lag_nichtigkeitsantrag .nein ⟨2027, 1, 1⟩ = .nein := by decide +kernel

/-- Fünf Arbeitnehmer genügen; Briefwahl mit Recht; die Kundmachung gehört dazu. -/
theorem lag_grenzen_wahl :
    lag_unterschriftenNoetig 5 = some 2 ∧
    lag_stimmeZulaessig 1 true true false = true ∧
    lag_stimmeZulaessig 1 true false false = false ∧
    lag_mitteilungVollstaendig [.betriebsinhaber, .berufsvereinigungen, .interessenvertretung] = false := by decide +kernel

end AustrianLawLean.LAG.Betriebsratswahl

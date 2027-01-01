import AustrianLawLean.ArbVG.Zentralorgane76
import AustrianLawLean.LAG.Betriebsuebergang

/-!
# Landarbeitsgesetz 2021: Betriebsausschuss und Betriebsräteversammlung (§§ 321 bis 324 LAG)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, Landarbeitsgesetz 2021 (LAG, Gesetzesnummer `20011524`), CC BY 4.0. § 321 (`NOR40232940`), § 322 (`NOR40232941`), § 323 (`NOR40232942`), § 324 (`NOR40232943`).

Zeitliche Geltung: seit 1. Juli 2021 (§ 430 Abs 1). Älteres Recht ist nicht modelliert.

Zitate:
* **§ 321 Abs 1:** „In Betrieben, in denen getrennte Betriebsräte für die Gruppen der Arbeiterinnen und Arbeiter sowie der Angestellten bestehen, bildet die Gesamtheit der Mitglieder beider Betriebsräte zur Wahrnehmung gemeinsamer Angelegenheiten den Betriebsausschuss.“
* **§ 323 Abs 4 Satz 1:** „Für eine Beschlussfassung über die Enthebung des Zentralbetriebsrates ist die Anwesenheit von drei Vierteln aller Betriebsratsmitglieder des Unternehmens und eine Mehrheit von zwei Dritteln der abgegebenen Stimmen erforderlich.“

## Rechtsprechung

RIS Justiz, „LAG §N“, abgerufen am 2027-01-01: keine Treffer für §§ 321 bis 324. VwGH und VfGH nicht abgefragt.

## Vergleich mit dem ArbVG

Gleich (Wortlaut, übernommen aus `ArbVG.Zentralorgane76`): § 321 mit § 76, § 322 Abs 2 und 3 mit § 77 Abs 2 und 3, § 323 mit § 78, § 324 mit § 79.
§ 322 Abs 1 verweist auf §§ 312 bis 317, die in `LAG.Betriebsratsfuehrung` gerechnet sind; dort sind die Abweichungen beschrieben.

## Nicht modelliert

* `@nicht-modelliert 20011524/p321/abs3/satz4: Verweis auf § 300 Z 4 (Wahlgänge), gerechnet in `LAG.Betriebsratswahl``
* `@nicht-modelliert 20011524/p322/abs1: sinngemäße Geschäftsführung nach §§ 312 bis 317, gerechnet in `LAG.Betriebsratsfuehrung``
* `@nicht-modelliert 20011524/p323/abs5/satz3: Verweis auf §§ 289 Abs 2 und 290, gerechnet in `LAG.Versammlung``
* `@nicht-modelliert 20011524/p324/t1/satz1: Einleitungssatz des Aufgabenkatalogs`
* `@nicht-modelliert 20011524/p324/z1: Behandlung von Berichten, ohne Rechtsfolge`
* `@nicht-modelliert 20011524/p324/z2: Aufgabe; die Umlage ist in `LAG.Zentralbetriebsrat` gerechnet`
* `@nicht-modelliert 20011524/p324/z3: Aufgabe; Wahl in § 333 gerechnet`
* `@nicht-modelliert 20011524/p324/z4: Aufgabe; die Beschlussfassung steht in `lag_zbrEnthebung``
* `@nicht-modelliert 20011524/p324/z5: Aufgabe; Fortsetzung in § 327 Abs 4 gerechnet`

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 321 bis 324 LAG (Betriebsausschuss, Betriebsräteversammlung) | `lag_ausschuss_grenzen`, `lag_versammlung_grenzen`

namespace AustrianLawLean.LAG.Betriebsausschuss

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ArbVG.Zentralorgane76 (Einberufung Abstimmung BrvEinberufer BrvAnlass Stimmen)

/-- § 321 Abs 1: Gibt es einen Betriebsausschuss?
    @key 20011524/p321/abs1 -/
def lag_ausschussBesteht (brArbeiter brAngestellte : Bool) : Bool := ArbVG.Zentralorgane76.arbvgAusschussBesteht brArbeiter brAngestellte

/-- § 321 Abs 2 Satz 1 und 2: Darf so einberufen werden? Einzeln erst, wenn zwei Wochen keine Einigung zustande kam.
    @key 20011524/p321/abs2/satz1
    @key 20011524/p321/abs2/satz2 -/
def lag_ausschussEinberufungZulaessig (e : Einberufung) (zweiWochenOhneEinigung : Bool) : Bool :=
  ArbVG.Zentralorgane76.arbvgAusschussEinberufungZulaessig e zweiWochenOhneEinigung

/-- § 321 Abs 2 Satz 3: Sind zur Wahl genug Mitglieder beider Betriebsräte da?
    @key 20011524/p321/abs2/satz3 -/
def lag_ausschussAnwesenheit (anwesendA mitgliederA anwesendB mitgliederB : Nat) : Bool :=
  ArbVG.Zentralorgane76.arbvgAusschussAnwesenheit anwesendA mitgliederA anwesendB mitgliederB

/-- § 321 Abs 3 Satz 1 und Abs 4: Wer führt bis zur Wahl den Vorsitz? `none` bei gleicher Gruppenstärke.
    @key 20011524/p321/abs3/satz1 -/
def lag_vorlaeufigerVorsitz (arbeiter angestellte : Nat) : Option String := ArbVG.Zentralorgane76.arbvgVorlaeufigerVorsitz arbeiter angestellte

/-- § 321 Abs 3 Satz 2 und 3: Aus der Mitte beider Betriebsräte, Mehrheit der abgegebenen Stimmen; die Stellvertretung aus dem anderen Betriebsrat.
    @key 20011524/p321/abs3/satz2
    @key 20011524/p321/abs3/satz3 -/
def lag_stellvertretungZulaessig (vorsitzGruppe stellvertreterGruppe : String) : Bool :=
  ArbVG.Zentralorgane76.arbvgStellvertretungZulaessig vorsitzGruppe stellvertreterGruppe

/-- § 321 Abs 3 Satz 2: Gewählt mit Mehrheit der abgegebenen Stimmen? -/
def lag_ausschussGewaehlt (ja abgegeben : Nat) : Bool := decide (abgegeben < 2 * ja ∧ ja ≤ abgegeben)

/-- § 321 Abs 4: Je ein Mitglied je Gruppe: ohne Einigung das der größeren Gruppe, bei gleicher Stärke das Los.
    @key 20011524/p321/abs4/satz1
    @key 20011524/p321/abs4/satz2 -/
def lag_jeEinMitglied (jeEinMitglied : Bool) (einigung : Option String) (arbeiter angestellte : Nat) : Option String :=
  ArbVG.Zentralorgane76.arbvgJeEinMitglied jeEinMitglied einigung arbeiter angestellte

/-- § 321 Abs 5: Neu zu wählen, sobald sich einer der beiden Betriebsräte neu konstituiert hat?
    @key 20011524/p321/abs5 -/
def lag_ausschussNeuwahl (arbeiterNeu angestellteNeu : Bool) : Bool := ArbVG.Zentralorgane76.arbvgAusschussNeuwahl arbeiterNeu angestellteNeu

/-- § 322 Abs 2: Muss der Vorsitz den Betriebsausschuss binnen zwei Wochen einberufen? Mehr als ein Drittel aller Mitglieder oder ein Betriebsrat.
    @key 20011524/p322/abs2 -/
def lag_ausschussVerlangt (verlangende mitglieder : Nat) (einBetriebsrat : Bool) : Bool :=
  ArbVG.Zentralorgane76.arbvgAusschussVerlangt verlangende mitglieder einBetriebsrat

/-- § 322 Abs 2: Ist die Einberufung in den zwei Wochen? -/
def lag_ausschussSitzungRechtzeitig (verlangt einberufen : Datum) : Wertung := Betriebsuebergang.abBis verlangt (verlangt.plusTage 14) einberufen

/-- § 322 Abs 3: Ergebnis einer Abstimmung; ist eine ganze Gruppe überstimmt, braucht es die zweite mit zwei Dritteln.
    @key 20011524/p322/abs3/satz1 -/
def lag_ausschussAbstimmung (mitglieder anwesend ja nein enthaltungen : Nat) (vorsitzJa : Option Bool)
    (gruppeUeberstimmt zweite : Bool) : Option Abstimmung :=
  ArbVG.Zentralorgane76.arbvgAusschussAbstimmung mitglieder anwesend ja nein enthaltungen vorsitzJa gruppeUeberstimmt zweite

/-- § 322 Abs 3 Satz 2: Bei nur einem Mitglied je Gruppe müssen beide zustimmen.
    @key 20011524/p322/abs3/satz2 -/
def lag_beideStimmen (jaA jaB : Bool) : Bool := ArbVG.Zentralorgane76.arbvgBeideStimmen jaA jaB

/-- § 323 Abs 1 Satz 2 und Abs 2 Satz 1: Wer darf einberufen?
    @key 20011524/p323/abs1/satz1
    @key 20011524/p323/abs1/satz2
    @key 20011524/p323/abs2/satz1 -/
def lag_darfEinberufenBrv (wer : BrvEinberufer) (anlass : BrvAnlass) : Bool := ArbVG.Zentralorgane76.arbvgDarfEinberufenBrv wer anlass

/-- § 323 Abs 1 Satz 2: Wurde die Versammlung im Kalenderjahr mindestens einmal einberufen? -/
def lag_brvJaehrlichErfuellt (versammlungenImJahr : Nat) : Bool := ArbVG.Zentralorgane76.arbvgBrvJaehrlichErfuellt versammlungenImJahr

/-- § 323 Abs 1 Satz 3 und Abs 2 Satz 2: Wer führt den Vorsitz?
    @key 20011524/p323/abs1/satz3
    @key 20011524/p323/abs2/satz2 -/
def lag_brvVorsitz (wer : BrvEinberufer) (zbrVorsitzVerhindert : Bool) : Option String :=
  ArbVG.Zentralorgane76.arbvgBrvVorsitz wer zbrVorsitzVerhindert

/-- § 323 Abs 3 Satz 1, Abs 4 Satz 1 und Abs 5: Beschlussfähig? Nicht bei der Enthebung nach halber Stunde.
    @key 20011524/p323/abs3/satz1
    @key 20011524/p323/abs5/satz1
    @key 20011524/p323/abs5/satz2 -/
def lag_brvBeschlussfaehig (anwesend mitglieder : Nat) (halbeStundeGewartet enthebung : Bool) : Bool :=
  ArbVG.Zentralorgane76.arbvgBrvBeschlussfaehig anwesend mitglieder halbeStundeGewartet enthebung

/-- § 323 Abs 3 Satz 2: Einfache Mehrheit?
    @key 20011524/p323/abs3/satz2 -/
def lag_einfacheMehrheit (ja nein : Nat) : Bool := ArbVG.Zentralorgane76.arbvgEinfacheMehrheit ja nein

/-- § 323 Abs 4: Wird der Zentralbetriebsrat enthoben? Drei Viertel anwesend, zwei Drittel der gewichteten Stimmen, geheim mit Stimmzettel.
    @key 20011524/p323/abs4/satz1
    @key 20011524/p323/abs4/satz2
    @key 20011524/p323/abs4/satz3 -/
def lag_zbrEnthebung (anwesend mitglieder : Nat) (l : List Stimmen) (geheimMitStimmzettel : Bool) : Bool :=
  ArbVG.Zentralorgane76.arbvgEnthebung anwesend mitglieder l geheimMitStimmzettel

/-! ## Sätze -/

/-- Grenzfälle: Wahl mit allen Stimmen, Vorsitz bei einem Mitglied je Gruppe, Verhinderung und der vierzehnte Tag (Verlangen am Dienstag, 8. Juni 2027).
    Vertauschte Argumente bei reinen Und- oder Oder-Verknüpfungen und bei der Ungleichheit der Gruppen ändern das Ergebnis nicht. -/
theorem lag_ausschuss_raender :
    lag_ausschussGewaehlt 3 3 = true ∧ lag_jeEinMitglied true none 20 10 = some "Arbeiter" ∧
    lag_brvVorsitz .zentralbetriebsrat true = some "Stellvertretung des Zentralbetriebsrats" ∧
    lag_ausschussSitzungRechtzeitig ⟨2027, 6, 8⟩ ⟨2027, 6, 22⟩ = .ja ∧ lag_ausschussSitzungRechtzeitig ⟨2027, 6, 8⟩ ⟨2027, 6, 23⟩ = .nein := by
  decide +kernel


/-- Betriebsausschuss: nur bei zwei Betriebsräten; Wahl mit der Hälfte jedes Betriebsrates; ein Drittel reicht nicht, mehr als ein Drittel schon. -/
theorem lag_ausschuss_grenzen :
    lag_ausschussBesteht true true = true ∧ lag_ausschussBesteht true false = false ∧
    lag_ausschussEinberufungZulaessig .einzeln false = false ∧ lag_ausschussEinberufungZulaessig .einzeln true = true ∧
    lag_ausschussEinberufungZulaessig .gemeinsam false = true ∧
    lag_ausschussAnwesenheit 2 4 2 3 = true ∧ lag_ausschussAnwesenheit 2 4 1 3 = false ∧
    lag_vorlaeufigerVorsitz 20 10 = some "Arbeiter" ∧ lag_vorlaeufigerVorsitz 10 10 = none ∧
    lag_stellvertretungZulaessig "Arbeiter" "Angestellte" = true ∧ lag_stellvertretungZulaessig "Arbeiter" "Arbeiter" = false ∧
    lag_ausschussGewaehlt 3 5 = true ∧ lag_ausschussGewaehlt 2 4 = false ∧ lag_ausschussGewaehlt 6 5 = false ∧
    lag_jeEinMitglied true none 3 3 = some "Los" ∧ lag_jeEinMitglied false none 3 3 = none ∧
    lag_ausschussNeuwahl false true = true ∧ lag_ausschussNeuwahl false false = false ∧
    lag_ausschussVerlangt 3 9 false = false ∧ lag_ausschussVerlangt 4 9 false = true ∧ lag_ausschussVerlangt 0 9 true = true ∧
    lag_beideStimmen true false = false ∧ lag_beideStimmen true true = true := by decide

/-- Zweite Abstimmung, wenn eine Gruppe überstimmt ist; Frist von zwei Wochen ab Verlangen. -/
theorem lag_ausschuss_abstimmung_und_frist :
    lag_ausschussAbstimmung 6 6 4 2 0 none true false = some .zweiteAbstimmung ∧
    lag_ausschussAbstimmung 6 6 4 2 0 none false false = some .angenommen ∧
    lag_ausschussAbstimmung 6 6 4 2 0 none true true = some .angenommen ∧
    lag_ausschussAbstimmung 6 6 3 3 0 (some false) true true = some .abgelehnt ∧
    lag_ausschussSitzungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ = .ja ∧
    lag_ausschussSitzungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 16⟩ = .nein ∧
    lag_ausschussSitzungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 2, 28⟩ = .offen := by decide +kernel

/-- Versammlung der Betriebsräte: Einberufung, Vorsitz, Beschlussfähigkeit und Enthebung. -/
theorem lag_versammlung_grenzen :
    lag_darfEinberufenBrv .betriebsrat .regulaer = false ∧ lag_darfEinberufenBrv .betriebsrat .enthebung = true ∧
    lag_darfEinberufenBrv .zentralbetriebsrat .regulaer = true ∧ lag_brvJaehrlichErfuellt 0 = false ∧
    lag_brvJaehrlichErfuellt 1 = true ∧ lag_brvVorsitz .betriebsrat false = some "Vorsitz des einberufenden Betriebsrats" ∧
    lag_brvBeschlussfaehig 4 10 false false = false ∧ lag_brvBeschlussfaehig 4 10 true false = true ∧
    lag_brvBeschlussfaehig 5 10 false false = true ∧ lag_brvBeschlussfaehig 7 10 true true = false ∧
    lag_brvBeschlussfaehig 8 10 false true = true ∧ lag_einfacheMehrheit 3 3 = false ∧ lag_einfacheMehrheit 4 3 = true ∧
    lag_zbrEnthebung 8 10 [⟨10, 1, 2, 1⟩] true = true ∧ lag_zbrEnthebung 8 10 [⟨10, 1, 2, 1⟩] false = false ∧
    lag_zbrEnthebung 7 10 [⟨10, 1, 2, 1⟩] true = false ∧ lag_zbrEnthebung 8 10 [⟨10, 1, 1, 1⟩] true = false := by decide

end AustrianLawLean.LAG.Betriebsausschuss

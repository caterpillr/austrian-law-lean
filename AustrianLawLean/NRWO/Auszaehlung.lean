import AustrianLawLean.NRWO.Beschluesse

/-!
# Nationalratswahl: Auszählung am Wahltag und am Tag danach (§§ 84 bis 90 NRWO 1992)

Fassung: RIS, geltende Fassungen am 28. Dezember 2026 (Gesetzesnummer `10001199`): § 84 (`NOR40250859`), § 85
(`NOR40250860`), § 86 (`NOR40250861`), § 87 (`NOR40250862`), § 88 (`NOR40250863`), § 89 (`NOR40250864`), § 90
(`NOR40250865`). Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

§ 84 Abs 1: „Wenn die für die Wahlhandlung festgesetzte Zeit abgelaufen ist und alle bis dahin im Wahllokal oder in dem
von der Wahlbehörde bestimmten Warteraum erschienenen Wähler gestimmt haben, erklärt die Wahlbehörde die Stimmabgabe für
geschlossen.“

§ 86 Abs 5: „dafür Sorge zu tragen, dass die Stimmenergebnisse der Gemeinde, gegliedert nach den Ergebnissen der
Wahlsprengel, auf ortsübliche Weise, jedenfalls im Internet, veröffentlicht werden.“

§ 90 Abs 1: „Am Tag nach der Wahl, 9.00 Uhr, prüft die Bezirkswahlbehörde“.

§§ 84 bis 90 gelten in den Fassungen des Wahlrechtsänderungsgesetzes 2023 seit 1. Jänner 2024, soweit dort geändert
(§ 129 Abs 14). Die Funktionen geben die geltende Fassung wieder.

## Rechtsprechung

* **VfGH WI6/2016** (ECLI:AT:VFGH:2016:WI6.2016, VfSlg 20071, 1. 7. 2016; zum BPräsWG; dort wurde die engere Wahl
  zur Gänze aufgehoben): »Keine Bedenken gegen die Beiziehung von der Wahlbehörde zugewiesenen Hilfskräften (unter der Anleitung und Aufsicht des Wahlleiters) für jene Tätigkeiten, die dem Ermittlungsverfahren vorgelagert sind und auf die Ermittlung des Wahlergebnisses unmittelbar keine Auswirkungen haben«.
  Im Entscheidungstext: Bei den Ermittlungshandlungen selbst dürfen beigezogene Hilfsorgane nur unter den Augen des
  Kollegiums arbeiten.

Die Rechtssätze im VfGH zu ‚NRWO §84‘ (1 Treffer, WI-2/96 zur Anfechtung 1995) sind nicht ausgewertet, 28. 12. 2026;
zu §§ 85 bis 90 nicht abgefragt.

## Annahmen

Die Nichtigkeitsgründe sind die des § 60 Abs 3 in der Nummerierung dort (`NRWO.Wahlkarte` rechnet sie); hier geht es
nur darum, welche Stelle welche Nummern prüft. Uhrzeiten sind Minuten seit Mitternacht.

## Nicht modelliert

* @nicht-modelliert 10001199/p84/abs3/satz3: Öffnen der Wahlkarten.
* @nicht-modelliert 10001199/p84/abs3/satz5: Einlegen der Kuverts in die Urne.
* @nicht-modelliert 10001199/p84/abs3/satz6: Beifügen zum Wahlakt.
* @nicht-modelliert 10001199/p84/abs3/satz7: Festhalten der Gründe in der Niederschrift.
* @nicht-modelliert 10001199/p84/abs4/satz2: Verschluss und Siegelmarke.
* @nicht-modelliert 10001199/p84/abs4/satz3: Aufschrift der Anzahl.
* @nicht-modelliert 10001199/p84/abs6/satz2: Angabe, wenn keine Wahlkartenwähler aus anderen Regionalwahlkreisen.
* @nicht-modelliert 10001199/p84/abs7: Vorzugsstimmenprotokoll (die Zählregeln in `NRWO.Vorzugsstimmen`).
* @nicht-modelliert 10001199/p85/abs1: Beurkundungspflicht.
* @nicht-modelliert 10001199/p85/abs2: Mindestinhalt der Niederschrift (Liste).
* @nicht-modelliert 10001199/p85/abs3: Beilagen der Niederschrift (Liste).
* @nicht-modelliert 10001199/p85/abs6: Ende der Wahlhandlung.
* @nicht-modelliert 10001199/p85/abs7: Niederschrift samt Beilagen als Wahlakt.
* @nicht-modelliert 10001199/p86/abs1: Zusammenrechnung und Sofortmeldung.
* @nicht-modelliert 10001199/p86/abs2: Übermittlung, Prüfung und Niederschrift der Gemeindewahlbehörde.
* @nicht-modelliert 10001199/p86/abs3: Beilagen und Wahlakt.
* @nicht-modelliert 10001199/p87/abs2: Bekanntgabe der Verlängerung an die übergeordneten Behörden.
* @nicht-modelliert 10001199/p89/abs1/satz1: Übermittlung der Wahlakten an die Bezirkswahlbehörde.
* @nicht-modelliert 10001199/p89/abs2/satz2: Zählen und Weiterleiten der Wahlkarten.
* @nicht-modelliert 10001199/p89/abs3: Ordnen, Erfassen und Weiterleiten.
* @nicht-modelliert 10001199/p90/abs1/satz4: Öffnen der Wahlkarten.
* @nicht-modelliert 10001199/p90/abs1/satz6: Beifügen unter Verschluss.
* @nicht-modelliert 10001199/p90/abs1/satz7: Gründe in der Niederschrift.
* @nicht-modelliert 10001199/p90/abs2/satz2: Getrennter Ausweis.
* @nicht-modelliert 10001199/p90/abs2/satz3: Vorzugsstimmenprotokolle.
* @nicht-modelliert 10001199/p90/abs3: Prüfen und Zusammenrechnen der örtlichen Ergebnisse.
* @nicht-modelliert 10001199/p90/abs4: Vorzugsstimmen im Stimmbezirk.
* @nicht-modelliert 10001199/p90/abs5: Wahlakt der Bezirkswahlbehörde.
* @nicht-modelliert 10001199/p90/abs6: Statutarstädte: Zuständigkeit der Bezirkswahlbehörde statt der Gemeinde.
* @nicht-modelliert 10001199/p87/abs1: Verlängern oder Verschieben bei Hindernissen (Ermessen der Behörde).
* @nicht-modelliert 10001199/p89/abs1/satz2: Beilagen können nachgereicht werden (Übermittlungsweg).
* @nicht-modelliert 10001199/p90/abs1/satz8: Einlegen in ein Behältnis und Mischen.
* @nicht-modelliert 10001199/p90/abs8/satz2: Sorge für die Vernichtung, sobald das Ergebnis unanfechtbar ist.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 84 bis 90 NRWO 1992, VfGH WI6/2016 | `auszaehlung_tag_danach_grenzen`, `nrwo_wahlkarten_pruefung`, `hilfskraefte_faelle`

namespace AustrianLawLean.NRWO.Auszaehlung

open AustrianLawLean.Grundlagen.Wertung

/-! ## Schluss der Stimmabgabe (§ 84) -/

/-- § 84 Abs 1 Satz 1: Schluss, wenn die Zeit abgelaufen ist und alle bis dahin Erschienenen gestimmt haben.
    @key 10001199/p84/abs1/satz1 -/
def stimmabgabeSchliessen (zeitAbgelaufen alleErschienenenGestimmt : Bool) : Bool :=
  zeitAbgelaufen && alleErschienenenGestimmt

/-- Wer nach dem Schluss im Wahllokal bleiben darf. -/
inductive Anwesende where
  | mitglied | hilfskraft | vertrauensperson | wahlzeuge | akkreditierte | waehler | andere
  deriving DecidableEq, Repr

/-- § 84 Abs 1 Satz 2: Nur Mitglieder, Hilfskräfte, Vertrauenspersonen, Wahlzeugen und Akkreditierte dürfen bleiben.
    @key 10001199/p84/abs1/satz2 -/
def darfBleiben : Anwesende → Bool
  | .mitglied | .hilfskraft | .vertrauensperson | .wahlzeuge | .akkreditierte => true
  | .waehler | .andere => false

/-- § 84 Abs 2: Stimmzettel-Abgleich: ausgegebene und Rest ergeben die übernommenen.
    @key 10001199/p84/abs2 -/
def abgleichStimmt (ausgegeben rest uebernommen : Nat) : Bool := ausgegeben + rest == uebernommen

/-- Wer prüft: die örtliche Behörde am Wahltag (§ 84 Abs 3), die Bezirkswahlbehörde am Tag danach (§ 90 Abs 1). -/
inductive Pruefstelle where
  | oertlich | bezirk
  deriving DecidableEq, Repr

/-- § 84 Abs 3 Satz 1, 2 und 4 und § 90 Abs 1 Satz 2, 3 und 5: Welche Nichtigkeitsgründe (Ziffern des § 60 Abs 3) die
    Stelle prüft; ein Grund in ihren Ziffern schließt die Wahlkarte von der Ermittlung aus.
    @key 10001199/p84/abs3/satz1
    @key 10001199/p84/abs3/satz2
    @key 10001199/p84/abs3/satz4
    @key 10001199/p90/abs1/satz2
    @key 10001199/p90/abs1/satz3
    @key 10001199/p90/abs1/satz5 -/
def geprueft (s : Pruefstelle) (ziffer : Nat) : Bool :=
  match s with
  | .oertlich => (decide (1 ≤ ziffer) && decide (ziffer ≤ 4)) || (decide (6 ≤ ziffer) && decide (ziffer ≤ 9))
  | .bezirk => decide (1 ≤ ziffer) && decide (ziffer ≤ 9)

/-- Die örtliche Behörde prüft Z 5 (Rechtzeitigkeit) nicht, die Bezirkswahlbehörde schon; sonst dieselben Ziffern. -/
theorem nrwo_wahlkarten_pruefung :
    geprueft .oertlich 5 = false ∧ geprueft .bezirk 5 = true ∧ geprueft .oertlich 4 = true ∧
    geprueft .oertlich 6 = true ∧ geprueft .oertlich 10 = false ∧ geprueft .bezirk 0 = false ∧
    (∀ z, geprueft .oertlich z = true → geprueft .bezirk z = true) := by
  refine ⟨by decide, by decide, by decide, by decide, by decide, by decide, fun z h => ?_⟩
  simp only [geprueft, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq] at *
  omega

/-- § 84 Abs 4 Satz 1 und 4 und lit a bis c: Ob die abgegebenen blauen Kuverts samt den beige-farbenen der
    Wahlkartenwähler mit den im Abstimmungsverzeichnis Eingetragenen übereinstimmen; sonst ist der mutmaßliche Grund
    festzustellen.
    @key 10001199/p84/abs4/satz1
    @key 10001199/p84/abs4/satz4
    @key 10001199/p84/abs4/lita
    @key 10001199/p84/abs4/litb
    @key 10001199/p84/abs4/litc -/
def grundAnzugeben (kuverts beige eingetragen : Nat) : Bool := kuverts + beige != eingetragen

/-- Die Summen nach § 84 Abs 5: gesamt, ungültig, gültig. -/
structure Summen where
  gesamt : Nat
  ungueltig : Nat
  gueltig : Nat
  deriving DecidableEq, Repr

/-- § 84 Abs 5 lit a bis d, § 90 Abs 1 Z 1 bis 4: Gültige Stimmen sind die Parteisummen, die Gesamtsumme zählt
    ungültige mit.
    @key 10001199/p84/abs5/satz1
    @key 10001199/p84/abs5/lita
    @key 10001199/p84/abs5/litb
    @key 10001199/p84/abs5/litc
    @key 10001199/p84/abs5/litd
    @key 10001199/p90/abs1/z1
    @key 10001199/p90/abs1/z2
    @key 10001199/p90/abs1/z3
    @key 10001199/p90/abs1/z4
    @key 10001199/p90/abs1/satz9
    @key 10001199/p96/abs4/satz1
    @key 10001199/p96/abs4/z1
    @key 10001199/p96/abs4/z2
    @key 10001199/p96/abs4/z3
    @key 10001199/p96/abs4/z4 -/
def summen (ungueltig : Nat) (parteien : List Nat) : Summen :=
  ⟨ungueltig + parteien.sum, ungueltig, parteien.sum⟩

theorem summen_stimmen (u : Nat) (p : List Nat) : (summen u p).gesamt = (summen u p).ungueltig + (summen u p).gueltig := rfl

/-- Wohin die Sofortmeldung geht. -/
inductive Meldeziel where
  | gemeindewahlbehoerde | bezirkswahlbehoerde
  deriving DecidableEq, Repr

/-- § 84 Abs 6 Satz 1: Sofortmeldung: in Gemeinden mit Sprengeln an die Gemeindewahlbehörde, sonst an die
    Bezirkswahlbehörde.
    @key 10001199/p84/abs6/satz1 -/
def sofortmeldungAn (inSprengelEingeteilt : Bool) : Meldeziel :=
  if inSprengelEingeteilt then .gemeindewahlbehoerde else .bezirkswahlbehoerde

/-- § 85 Abs 4: Unterschrift aller Mitglieder, sonst ist der Grund anzugeben.
    @key 10001199/p85/abs4/satz1
    @key 10001199/p85/abs4/satz2
    @key 10001199/p86/abs4
    @key 10001199/p99/abs4
    @key 10001199/p103/abs4 -/
def unterschriftenErfordernisErfuellt (alleUnterschrieben grundAngegeben : Bool) : Bool := alleUnterschrieben || grundAngegeben

/-- § 85 Abs 5: Auf Wunsch bekommen Wahlbeobachter eine unterfertigte Zusammenstellung der örtlichen Behörde.
    @key 10001199/p85/abs5
    @key 10001199/p90/abs7 -/
def zusammenstellungAufWunsch (wahlbeobachterAnwesend wunsch : Bool) : Bool := wahlbeobachterAnwesend && wunsch

/-- § 85 Abs 8: In einem Lokal nur für Wahlkartenwähler entfallen die Tätigkeiten zu blauen Kuverts.
    @key 10001199/p85/abs8 -/
def blaueKuvertsZuPruefen (nurFuerWahlkartenwaehler : Bool) : Bool := !nurFuerWahlkartenwaehler

/-- § 85 Abs 9: Am Wahltag entgegengenommene Briefwahlkarten sind unverzüglich an die Gemeindewahlbehörde zu
    übermitteln, wenn nicht sichergestellt ist, dass sie noch am Wahltag mit der Niederschrift weitergehen.
    @key 10001199/p85/abs9 -/
def sofortUebermitteln (heuteMitNiederschriftSichergestellt : Bool) : Bool := !heuteMitNiederschriftSichergestellt

/-- § 86 Abs 5: In Gemeinden mit Wahlsprengeln (Gemeindewahlbehörde) und in Statutarstädten außer Wien
    (Bezirkswahlbehörde) ist am Wahltag nach Bildung der Niederschriften, jedoch nicht vor 17.00 Uhr, für die
    Veröffentlichung der Gemeindeergebnisse nach Sprengeln zu sorgen. `some true`: die Pflicht ist fällig; `some false`:
    noch nicht. Für andere Gemeinden und andere Tage sagt der Absatz nichts (`none`). `minute` seit Mitternacht.
    @key 10001199/p86/abs5 -/
def veroeffentlichungFaellig (mitSprengelnOderStatutarstadtAusserWien niederschriftenGebildet : Bool)
    (wahltag tag minute : Nat) : Option Bool :=
  if tag != wahltag || !mitSprengelnOderStatutarstadtAusserWien then none
  else some (niederschriftenGebildet && decide (17 * 60 ≤ minute))

theorem veroeffentlichung_grenze (w : Nat) :
    veroeffentlichungFaellig true true w w (17 * 60 - 1) = some false ∧
    veroeffentlichungFaellig true true w w (17 * 60) = some true ∧
    veroeffentlichungFaellig true false w w (18 * 60) = some false ∧
    veroeffentlichungFaellig false true w w (18 * 60) = none ∧
    veroeffentlichungFaellig true true w (w + 1) (18 * 60) = none := by
  simp [veroeffentlichungFaellig]

/-! ## Verschiebung und Ausfall (§ 87) -/

/-- § 87 Abs 3: Hatte die Stimmabgabe begonnen, sind Akten und Urne bis zur Fortsetzung unter Verschluss zu legen.
    @key 10001199/p87/abs3 -/
def unterVerschluss (stimmabgabeBegonnen : Bool) : Option Bool := if stimmabgabeBegonnen then some true else none

/-- § 87 Abs 4: Fällt die Datenverarbeitung aus, ist bei Unaufschiebbarkeit nach Möglichkeit anders, insbesondere auf
    Papier, vorzugehen.
    @key 10001199/p87/abs4 -/
def ersatzweg (ausfall : Bool) (unaufschiebbar : Wertung) : Wertung := if ausfall then unaufschiebbar else .nein

/-! ## Zusammenrechnen und Weiterleiten (§§ 88, 89) -/

/-- § 88: Die Bezirkswahlbehörde rechnet die Ergebnisse der örtlichen Behörden zusammen.
    @key 10001199/p88 -/
def zusammenrechnen (ergebnisse : List Summen) : Summen :=
  ⟨(ergebnisse.map (·.gesamt)).sum, (ergebnisse.map (·.ungueltig)).sum, (ergebnisse.map (·.gueltig)).sum⟩

/-- § 89 Abs 2 Satz 1: Kann die Gemeindewahlbehörde nicht mehr am Wahltag übermitteln, gehen die beige-farbenen Kuverts
    gleich nach der Zählung gesondert an die Bezirkswahlbehörde.
    @key 10001199/p89/abs2/satz1 -/
def beigeSofortWeiter (wahlaktNochAmWahltagUebermittelbar : Bool) : Option Bool :=
  if wahlaktNochAmWahltagUebermittelbar then none else some true

/-! ## Briefwahl am Tag nach der Wahl (§ 90) -/

/-- § 90 Abs 1 Satz 1: Ab dem Tag nach der Wahl, 9.00 Uhr, prüft die Bezirkswahlbehörde die Briefwahlkarten, die bei ihr
    geblieben sind oder danach einlangten. Die nach § 40 Abs 6 (samt den nach § 60 Abs 4 weitergeleiteten) bei der
    Gemeinde vorsortierten Wahlkarten prüft dagegen die örtliche Wahlbehörde schon am Wahltag nach Wahlschluss
    (§ 84 Abs 3, `geprueft .oertlich`). Vorher darf die Bezirkswahlbehörde nicht beginnen (VfGH WI6/2016 zum gleich gebauten § 14a BPräsWG).
    @key 10001199/p90/abs1/satz1 -/
def briefwahlAuszaehlbar (wahltag tag minute : Nat) : Bool :=
  decide (wahltag + 1 < tag) || (tag == wahltag + 1 && decide (9 * 60 ≤ minute))

theorem auszaehlung_tag_danach_grenzen (w : Nat) :
    briefwahlAuszaehlbar w w (23 * 60) = false ∧ briefwahlAuszaehlbar w (w + 1) (9 * 60 - 1) = false ∧
    briefwahlAuszaehlbar w (w + 1) (9 * 60) = true ∧ briefwahlAuszaehlbar w (w + 2) 0 = true := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [briefwahlAuszaehlbar] <;> omega

/-- § 90 Abs 2 Satz 1: Die Briefwahlergebnisse werden mit denen nach § 88 zusammengerechnet und gemeldet.
    @key 10001199/p90/abs2/satz1 -/
def mitBriefwahl (urne briefwahl : Summen) : Summen := zusammenrechnen [urne, briefwahl]

/-- § 90 Abs 8: Am 15. Tag nach dem Wahltag wird die Zahl der verspäteten Wahlkarten festgestellt; die ungeöffneten
    werden vernichtet, sobald das Ergebnis unanfechtbar ist.
    @key 10001199/p90/abs8/satz1 -/
def verspaeteteZaehlenAm (wahltag : Nat) : Nat := wahltag + 15

/-! ## Hilfskräfte (VfGH WI6/2016) -/

/-- Wobei Hilfskräfte mitarbeiten. -/
inductive Hilfstaetigkeit where
  /-- Vorbereitung ohne unmittelbare Auswirkung auf das Ergebnis (etwa Vorsortieren). -/
  | vorbereitung
  /-- Ermittlungshandlungen (Prüfen, Öffnen, Zählen). -/
  | ermittlung
  deriving DecidableEq, Repr

/-- Darf eine Hilfskraft mitarbeiten? Vorbereitende Tätigkeiten unter Anleitung und Aufsicht des Wahlleiters ja,
    Ermittlungshandlungen nur unter den Augen des Kollegiums. -/
def hilfskraftZulaessig (t : Hilfstaetigkeit) (unterAufsichtWahlleiter unterAugenDesKollegiums : Bool) : Bool :=
  match t with
  | .vorbereitung => unterAufsichtWahlleiter || unterAugenDesKollegiums
  | .ermittlung => unterAugenDesKollegiums

theorem hilfskraefte_faelle :
    hilfskraftZulaessig .ermittlung true false = false ∧ hilfskraftZulaessig .ermittlung true true = true ∧
    hilfskraftZulaessig .vorbereitung true false = true ∧ hilfskraftZulaessig .vorbereitung false false = false := by
  decide

theorem nrwo_ablauf_faelle :
    stimmabgabeSchliessen true false = false ∧ darfBleiben .wahlzeuge = true ∧ darfBleiben .waehler = false ∧
    abgleichStimmt 800 200 1000 = true ∧ abgleichStimmt 801 200 1000 = false ∧ grundAnzugeben 90 10 100 = false ∧
    grundAnzugeben 90 9 100 = true ∧ sofortmeldungAn true = .gemeindewahlbehoerde ∧
    unterschriftenErfordernisErfuellt false false = false ∧ blaueKuvertsZuPruefen true = false ∧
    sofortUebermitteln false = true ∧ ersatzweg true .ja = .ja ∧ ersatzweg false .ja = .nein ∧
    verspaeteteZaehlenAm 100 = 115 ∧ unterVerschluss true = some true ∧
    beigeSofortWeiter false = some true ∧ beigeSofortWeiter true = none ∧
    mitBriefwahl (summen 1 [2]) (summen 0 [3]) = ⟨6, 1, 5⟩ ∧ zusammenstellungAufWunsch true false = false := by
  decide

theorem nrwo_auszaehlung_randfaelle :
    stimmabgabeSchliessen false true = false ∧ stimmabgabeSchliessen true true = true ∧
    geprueft .oertlich 1 = true ∧ geprueft .oertlich 4 = true ∧ geprueft .oertlich 5 = false ∧
    geprueft .oertlich 6 = true ∧ geprueft .oertlich 9 = true ∧ geprueft .oertlich 10 = false ∧
    geprueft .oertlich 0 = false ∧ geprueft .bezirk 10 = false ∧
    unterschriftenErfordernisErfuellt false true = true ∧ unterschriftenErfordernisErfuellt true false = true ∧
    zusammenstellungAufWunsch true true = true ∧ zusammenstellungAufWunsch false true = false ∧
    unterVerschluss true = some true ∧ unterVerschluss false = none := by decide

end AustrianLawLean.NRWO.Auszaehlung

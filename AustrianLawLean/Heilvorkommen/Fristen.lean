import AustrianLawLean.Grundlagen.GrundverkehrFrist

/-!
# Heilvorkommen- und Kurortegesetze: gemeinsame Fristen und Schwellen

Gemeinsamer Baustein der Module zu den Heilvorkommen- und Kurortegesetzen von Kärnten, Niederösterreich,
Oberösterreich, Salzburg und Tirol. Die Fristen und Schwellen selbst stehen dort mit Wortlaut und Dokumentnummer.

Annahmen (Lesarten):
(1) Fällt das Ende einer Anzeige-, Melde-, Bestellungs- oder Behördenfrist auf einen Samstag, Sonntag oder Feiertag, lässt
das Modell offen, ob es auf den nächsten Werktag rückt (§ 33 Abs 2 AVG): Die fünf Gesetze sagen dazu nichts.
(2) Frühjahr 2020: Berührt die Frist die Zeit vom 22. März bis 30. April 2020, ist bis zum spätesten Ende nach
§§ 1 und 2 des Verwaltungsrechtlichen COVID-19-Begleitgesetzes (Nichteinrechnung, sechs Wochen bei
Entscheidungsfristen, Neubeginn am 1. Mai 2020) offen, ob sie abgelaufen ist. Welche dieser Regeln für die einzelne Frist
gilt, entscheidet das Modell nicht.
(3) Monate werden kalendarisch gerechnet (Klemmregel des Grundlagenmoduls).

(4) Das Modul hat keine eigene Fassung: Den Stichtag der jeweiligen Bestimmung prüfen die Module der Länder. Die
Schwellen ohne Frist (Analysen, Arzt, Apotheke, Säuerlinge) geben den am 29. Dezember 2026 geltenden Text wieder.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Heilvorkommen.Fristen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.GrundverkehrFrist

/-- Frist vom Ereignis bis zum rechnerischen Ende (Annahmen 1 und 2): Ist eine Handlung am Tag `tag` rechtzeitig?
`neuesEnde` ist das ab dem 1. Mai 2020 neu gerechnete Ende. `none` für einen Tag vor dem Ereignis. -/
def frist (ereignis ende neuesEnde tag : Datum) : Option Wertung :=
  if Datum.le ereignis tag then some (leistungsfristAnhaengig ereignis ende neuesEnde tag) else none

/-- Frist von `n` Monaten ab dem Ereignis. -/
def monatsfrist (ereignis : Datum) (n : Nat) (tag : Datum) : Option Wertung :=
  frist ereignis (Datum.plusMonate ereignis n) (Datum.plusMonate covidNeubeginn n) tag

/-- Frist von `n` Wochen ab dem Ereignis. -/
def wochenfrist (ereignis : Datum) (n : Nat) (tag : Datum) : Option Wertung :=
  frist ereignis (Datum.plusTage ereignis (7 * n)) (Datum.plusTage covidNeubeginn (7 * n)) tag

/-- Stand einer Genehmigungsfiktion: Die Behörde muss binnen der Frist untersagen, versagen oder entscheiden, sonst gilt
das Angezeigte oder Beantragte nach dem Wortlaut als anerkannt, genehmigt, bewilligt oder bedenkenfrei. -/
inductive Stand where
  /-- Die Behörde hat rechtzeitig erledigt. -/
  | erledigt
  /-- Die Frist läuft noch. -/
  | nochOffen
  /-- Ob die Frist abgelaufen ist (oder ob die Erledigung rechtzeitig war, oder ob die Unterlagen für den Fristbeginn
  genügen), ist offen. -/
  | fraglich
  /-- Die Frist ist ohne rechtzeitige Erledigung abgelaufen. -/
  | fiktion
  deriving DecidableEq, Repr

/-- Fiktion mit dem rechnerischen Ende `ende`. `erledigtAm` ist der Tag der Erledigung der Behörde (falls es eine gibt),
`pruefTag` der Tag der Beurteilung. `none` bei unmöglichen Eingaben (Beurteilung vor dem Einlangen, Erledigung vor dem
Einlangen oder nach dem Tag der Beurteilung). -/
def fiktionsStand (einlangen ende neuesEnde : Datum) (erledigtAm : Option Datum) (pruefTag : Datum) : Option Stand :=
  if !Datum.le einlangen pruefTag then none else
  match erledigtAm with
  | some u =>
    if !(Datum.le einlangen u && Datum.le u pruefTag) then none else
    match leistungsfristAnhaengig einlangen ende neuesEnde u with
    | .ja => some .erledigt
    | .offen => some .fraglich
    | .nein => some .fiktion
  | none =>
    match leistungsfristAnhaengig einlangen ende neuesEnde pruefTag with
    | .ja => some .nochOffen
    | .offen => some .fraglich
    | .nein => some .fiktion

/-- Fiktion nach `n` Monaten ab dem Einlangen. -/
def monatsFiktion (einlangen : Datum) (n : Nat) (erledigtAm : Option Datum) (pruefTag : Datum) : Option Stand :=
  fiktionsStand einlangen (Datum.plusMonate einlangen n) (Datum.plusMonate covidNeubeginn n) erledigtAm pruefTag

/-- Fiktion nach `n` Wochen ab dem Einlangen. -/
def wochenFiktion (einlangen : Datum) (n : Nat) (erledigtAm : Option Datum) (pruefTag : Datum) : Option Stand :=
  fiktionsStand einlangen (Datum.plusTage einlangen (7 * n)) (Datum.plusTage covidNeubeginn (7 * n)) erledigtAm pruefTag

/-- Eine Fiktion zählt nur, wenn feststeht, dass die Anzeige oder der Antrag samt den verlangten Beilagen vollständig ist
(`vollstaendig` = `ja`; wo das Gesetz keine Beilage nennt: die Anzeige selbst). Keines der fünf Gesetze sagt, ob eine
unvollständige Eingabe die Frist auslöst; bei `nein` oder `offen` ist deshalb `fraglich`. Eine rechtzeitige Erledigung
und die noch laufende Frist bleiben unberührt. -/
def nurVollstaendig (vollstaendig : Wertung) : Stand → Stand
  | .fiktion => match vollstaendig with
    | .ja => .fiktion
    | _ => .fraglich
  | s => s

/-- Ohne feststehende Vollständigkeit gibt es nie eine Fiktion. -/
theorem nurVollstaendig_nie_fiktion (u : Wertung) (s : Stand) (h : u ≠ .ja) : nurVollstaendig u s ≠ .fiktion := by
  cases s <;> cases u <;> simp_all [nurVollstaendig]

/-- Unmögliche Eingaben geben nie einen Stand: eine Erledigung nach dem Tag der Beurteilung liefert `none`. -/
theorem fiktion_erledigung_nach_prueftag (einlangen ende neu u p : Datum) (h : Datum.le u p = false) :
    fiktionsStand einlangen ende neu (some u) p = none := by
  simp [fiktionsStand, h]

/-- Dieselbe Bestimmung an einem Beispiel. -/
example : fiktionsStand ⟨2026, 1, 12⟩ ⟨2026, 4, 12⟩ ⟨2020, 8, 1⟩ (some ⟨2026, 5, 4⟩) ⟨2026, 5, 1⟩ = none :=
  fiktion_erledigung_nach_prueftag _ _ _ _ _ (by decide)

/-- Drei Monate ab Dienstag, 31. März 2026: am 30. Juni (Dienstag) läuft die Frist noch, am 1. Juli ist sie abgelaufen. -/
theorem monatsFiktion_grenze :
    monatsFiktion ⟨2026, 3, 31⟩ 3 none ⟨2026, 6, 30⟩ = some .nochOffen ∧
    monatsFiktion ⟨2026, 3, 31⟩ 3 none ⟨2026, 7, 1⟩ = some .fiktion := by decide +kernel

/-- Ende am Samstag, 11. Juli 2026: eine Erledigung am Montag ist vielleicht rechtzeitig, am Dienstag nicht mehr. -/
theorem monatsFiktion_wochenende :
    monatsFiktion ⟨2026, 1, 11⟩ 6 (some ⟨2026, 7, 13⟩) ⟨2026, 9, 1⟩ = some .fraglich ∧
    monatsFiktion ⟨2026, 1, 11⟩ 6 (some ⟨2026, 7, 14⟩) ⟨2026, 9, 1⟩ = some .fiktion := by decide +kernel

/-- Drei Monate ab 15. Januar 2020: am 1. Juli 2020 ist wegen des Frühjahrs 2020 offen, ob die Frist abgelaufen ist;
2021 ist sie es. -/
theorem monatsFiktion_2020 :
    monatsFiktion ⟨2020, 1, 15⟩ 3 none ⟨2020, 5, 28⟩ = some .fraglich ∧
    monatsFiktion ⟨2020, 1, 15⟩ 3 none ⟨2020, 7, 1⟩ = some .fraglich ∧
    monatsFiktion ⟨2020, 1, 15⟩ 3 none ⟨2021, 1, 4⟩ = some .fiktion := by decide +kernel

/-- Acht Wochen ab 5. Jänner 2026: der 2. März (Montag) ist rechtzeitig, der 3. März nicht. -/
example : wochenfrist ⟨2026, 1, 5⟩ 8 ⟨2026, 3, 2⟩ = some .ja ∧
    wochenfrist ⟨2026, 1, 5⟩ 8 ⟨2026, 3, 3⟩ = some .nein ∧
    wochenfrist ⟨2026, 1, 5⟩ 8 ⟨2026, 1, 4⟩ = none := by decide +kernel

/-- Sechs Monate ab 28. Jänner 2026 (Ende Dienstag, 28. Juli): einen Tag später ist es zu spät. -/
example : monatsfrist ⟨2026, 1, 28⟩ 6 ⟨2026, 7, 28⟩ = some .ja ∧
    monatsfrist ⟨2026, 1, 28⟩ 6 ⟨2026, 7, 29⟩ = some .nein := by decide +kernel

/-! ## Alter von Nachweisen -/

/-- „Nicht älter als“ `monate` Monate: Ist der Nachweis (Datum `nachweis`) am Bezugstag `bezug` noch aktuell? Der Tag
`monate` Monate nach der Datierung zählt noch (Lesart; Klemmregel). `none`, wenn der Nachweis nach dem Bezugstag datiert
ist. Gemeinsamer Baustein aller fünf Länder, immer in der Reihenfolge Nachweis, Bezugstag. -/
def nichtAelterAlsMonate (monate : Nat) (nachweis bezug : Datum) : Option Bool :=
  if Datum.le nachweis bezug then some (Datum.le bezug (Datum.plusMonate nachweis monate)) else none

/-- Grenze bei zwölf Monaten, und ein nach dem Bezugstag datierter Nachweis hat keine Antwort. -/
theorem nichtAelter_grenze :
    nichtAelterAlsMonate 12 ⟨2026, 3, 1⟩ ⟨2027, 3, 1⟩ = some true ∧
    nichtAelterAlsMonate 12 ⟨2026, 3, 1⟩ ⟨2027, 3, 2⟩ = some false ∧
    nichtAelterAlsMonate 12 ⟨2027, 3, 1⟩ ⟨2026, 3, 1⟩ = none := by decide

/-! ## Fristen vor einem Ereignis -/

/-- Der Tag `n` Monate vor `d`; fehlt er im Zielmonat, der letzte Tag dieses Monats. -/
def monateZurueck (d : Datum) (n : Nat) : Datum :=
  let m := d.jahr * 12 + (d.monat - 1) - n
  ⟨m / 12, m % 12 + 1, min d.tag (Datum.tageImMonat (m / 12) (m % 12 + 1))⟩

/-- Mindestens `n` Monate vorher: Ist die Anzeige am Tag `anzeige` für einen Beginn am Tag `beginn` rechtzeitig?
`ja`, wenn sie nach beiden Zählweisen (vorwärts von der Anzeige, rückwärts vom Beginn) früh genug ist; `offen`, wenn nur
eine Zählweise sie trägt oder sie erst bis zum nächsten Werktag nach dem rückwärts gerechneten Tag einlangt
(**Lesart**, der Text sagt nichts zum freien Tag). Das Frühjahr 2020 ist hier nicht gerechnet. -/
def vorlauf (anzeige beginn : Datum) (n : Nat) : Wertung :=
  let vorwaerts := Datum.le (Datum.plusMonate anzeige n) beginn
  let rueckwaerts := Datum.le anzeige (monateZurueck beginn n)
  if vorwaerts && rueckwaerts then .ja
  else if vorwaerts || rueckwaerts || Datum.le anzeige (spaetestesEnde (monateZurueck beginn n)) then .offen
  else .nein

/-- Zwei Monate vor dem 30. September 2026: der 30. Juli genügt, der 31. Juli (Monatsende, Zählweise offen) ist `offen`,
der 3. August zu spät. -/
theorem vorlauf_monatsende : vorlauf ⟨2026, 7, 30⟩ ⟨2026, 9, 30⟩ 2 = .ja ∧
    vorlauf ⟨2026, 7, 31⟩ ⟨2026, 9, 30⟩ 2 = .offen ∧
    vorlauf ⟨2026, 8, 3⟩ ⟨2026, 9, 30⟩ 2 = .nein := by decide +kernel

/-! ## Arzt und Apotheke im Kurort -/

/-- „Bei einer Jahresfrequenz von weniger als 500 Kurgästen“ genügt ein Arzt während der Saison (NÖ und Oö. HKG § 8, Sbg.
HKG § 13, Tir. HKG § 11): Ab 500 muss er dauernd anwesend sein. Kärnten zieht die Grenze bei 1000 und anders. -/
def arztGanzjaehrig (gaeste : Nat) : Bool := decide (500 ≤ gaeste)

/-- Grenze: 500 Kurgäste verlangen die dauernde Anwesenheit, 499 nicht. -/
theorem arztGanzjaehrig_grenze : arztGanzjaehrig 500 = true ∧ arztGanzjaehrig 499 = false := by decide

/-- Apotheke als Voraussetzung des Kurorts (Oö. HKG § 8, Sbg. HKG § 13; Tirol hat eine eigene Regel ohne Gästezahl): eine Apotheke oder ausreichend
ausgestattete Hausapotheke im Kurort, oder bei weniger als 1000 Kurgästen eine solche in höchstens 5 km Umkreis. -/
def apothekeGenuegt (gaeste : Nat) (imKurort : Bool) (entfernungMeter : Nat) : Bool :=
  imKurort || (decide (gaeste < 1000) && decide (entfernungMeter ≤ 5000))

/-- Grenzen: 999 Gäste und 5000 m genügen, 1000 Gäste oder 5001 m ohne Apotheke im Ort nicht. -/
theorem apotheke_grenze : apothekeGenuegt 999 false 5000 = true ∧ apothekeGenuegt 1000 false 5000 = false ∧
    apothekeGenuegt 999 false 5001 = false ∧ apothekeGenuegt 1000 true 0 = true := by decide

/-! ## Analysen der Heilvorkommen -/

/-- Art der wiederkehrenden Analyse. -/
inductive Analyse where
  | voll
  | kontrolle
  deriving DecidableEq, Repr

/-- Mindestens alle zwanzig Jahre eine Vollanalyse und mindestens alle fünf Jahre eine Kontrollanalyse (K-HKG § 10
Abs 1, NÖ und Oö. HKG § 15 Abs 1, Sbg. HKG § 9 Abs 1, Tir. HKG § 8 Abs 1): spätester Tag der nächsten Analyse nach dem
Kalender, gerechnet ab der letzten (**Lesart**; ein Ende am freien Tag ist nicht gerechnet). Kärnten braucht für
Akratopegen keine Vollanalyse (`KHKG.Heilvorkommen.vollanalyseSpaetestens`). -/
def analyseSpaetestens (letzte : Datum) : Analyse → Datum
  | .voll => Datum.plusJahre letzte 20
  | .kontrolle => Datum.plusJahre letzte 5

/-- Ausgewiesen: Die Kontrollanalyse ist nach fünf, die Vollanalyse nach zwanzig Jahren fällig. -/
theorem analyse_beispiel : analyseSpaetestens ⟨2026, 3, 2⟩ .kontrolle = ⟨2031, 3, 2⟩ ∧
    analyseSpaetestens ⟨2026, 3, 2⟩ .voll = ⟨2046, 3, 2⟩ := by decide +kernel

/-- Große Heilwasseranalyse nach NÖ und Oö. HKG § 15 Abs 3 und Sbg. HKG § 9 Abs 2: Nächtigungen des Heilbades „erreicht
oder überschreitet“ 100.000, oder bei Versand „500.000 Liter oder mehr“. -/
def grosseAnalyseAbErreichen (naechtigungenHeilbad literVersand : Nat) : Bool :=
  decide (100000 ≤ naechtigungenHeilbad) || decide (500000 ≤ literVersand)

/-- Große Heilwasseranalyse nach K-HKG § 10 Abs 2: die Zahl „überschreitet“ 100.000, oder es werden „mehr als 500.000
Liter“ abgefüllt. -/
def grosseAnalyseAbUeberschreiten (naechtigungenKurort literSonst : Nat) : Bool :=
  decide (100000 < naechtigungenKurort) || decide (500000 < literSonst)

/-- Genau an der Schwelle gehen die Gesetze auseinander: In NÖ, Oö. und Salzburg ist die Große Analyse bei genau 100.000
Nächtigungen nötig, in Kärnten noch nicht. -/
theorem grosseAnalyse_an_der_schwelle :
    grosseAnalyseAbErreichen 100000 0 = true ∧ grosseAnalyseAbUeberschreiten 100000 0 = false ∧
    grosseAnalyseAbErreichen 0 500000 = true ∧ grosseAnalyseAbUeberschreiten 0 500000 = false := by decide

/-- Was Kärnten verlangt, verlangen die anderen auch, unter der Annahme gleicher Bezugsgrößen (die beiden Funktionen
erhalten dieselben Zahlen; die Länder benennen sie verschieden: Kurort bzw. Heilbad, sonstige Abgabe bzw. Versand). -/
theorem grosseAnalyse_ueberschreiten_erreichen (n l : Nat) (h : grosseAnalyseAbUeberschreiten n l = true) :
    grosseAnalyseAbErreichen n l = true := by
  simp only [grosseAnalyseAbUeberschreiten, grosseAnalyseAbErreichen, Bool.or_eq_true, decide_eq_true_eq] at h ⊢
  omega

/-- Beispiel: 100.001 Nächtigungen. -/
example : grosseAnalyseAbErreichen 100001 0 = true :=
  grosseAnalyse_ueberschreiten_erreichen _ _ (by decide)

/-- Säuerlinge für Badekuren: Es genügt eine Menge von 700 mg/kg freiem Kohlendioxyd (K-HKG § 8 Abs 2 Z 3, Sbg. HKG § 6
Abs 4 lit c, NÖ HKG § 6 Abs 2 lit c, Tir. HKG § 6 Abs 5 lit c). -/
def saeuerlingBadekurGenuegt (mgProKg : Nat) : Bool := decide (700 ≤ mgProKg)

/-- Grenze: 700 mg/kg genügen, 699 nicht. -/
theorem saeuerling_grenze : saeuerlingBadekurGenuegt 700 = true ∧ saeuerlingBadekurGenuegt 699 = false := by decide

end AustrianLawLean.Heilvorkommen.Fristen

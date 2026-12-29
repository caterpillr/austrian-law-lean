import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Musterschutz: Erneuerungsgebühr, Zahlungsfrist und Gesamtlaufzeit (§ 6 MusterSchG 1990)

Das Musterschutzgesetz 1990, BGBl. Nr. 497/1990 (Gesetzesnummer 10002963; im RIS „MuSchG“, nicht zu verwechseln mit dem
Mutterschutzgesetz „MSchG“, dessen Verzeichnis schon besteht). Das Vorgängergesetz „MustG 1970“ ist hier nicht gemeint.
Deshalb liegt dieses Modul unter `MusterSchG/`.

Fassung: RIS, § 6 in der Fassung ab 27. August 2003 (`NOR40044449`, BGBl. I Nr. 81/2003); seither nicht geändert.
Die Fassung vom 1. Jänner 1991 bis 26. August 2003 (`NOR12035452`) ist hier nicht gerechnet. Sie lautet: „Der Musterschutz beginnt mit dem Tag der Veröffentlichung (§ 17) des Musters und endet fünf Jahre nach dem Ende des Monats, in dem das Muster angemeldet worden ist. Er kann durch rechtzeitige Zahlung einer Erneuerungsgebühr (§ 41) zweimal um je fünf Jahre verlängert werden. Die neue Schutzdauer ist vom Ende der vorangegangenen Schutzdauer an zu berechnen.“ Nach § 44c Abs 1 gelten für Anmeldungen vor dem Inkrafttreten der Novelle BGBl. I Nr. 81/2003 die §§ 1, 2, 3, 12 Abs 1,
§§ 24, 25, 29 und 44 Abs 3 in der alten Fassung weiter; § 6 wird dort nicht genannt. Welche Fassung für Anmeldungen vor dem
27. August 2003 gilt, ist deshalb offen; die Funktionen nennen dafür `Erneuerung.vorFassung` (Ergebnis `offen`), nie ein Fristende.

Zitat:
* **§ 6 MusterSchG 1990:** „Der Musterschutz beginnt mit dem Tag der Registrierung des Musters. Die Schutzdauer beträgt
  fünf Jahre beginnend mit dem Tag der Anmeldung. Der Rechtsinhaber kann die Schutzfrist durch rechtzeitige Zahlung einer
  Erneuerungsgebühr viermal um je fünf Jahre bis zu einer Gesamtlaufzeit von 25 Jahren ab dem Tag der Anmeldung verlängern
  lassen. Für die Zahlung der Erneuerungsgebühr gilt als Ende der Schutzdauer jeweils der letzte Tag des Monats, der durch
  seine Benennung dem Monat entspricht, in den der Anmeldetag fällt.“

Lesarten (nicht im Wortlaut entschieden):
* **Zahlungszeitraum.** § 6 nennt nur das Ende, das für die Zahlung gilt, keinen frühesten Zahlungstag und keine Nachfrist;
  eine Nachfrist kann in einem anderen Gesetz stehen (nicht gelesen). Das Modell sagt deshalb `ja` nur im letzten Jahr bis zu
  diesem Ende (Vorsicht: das Jahr ist eine Annahme des Modells, keine Regel des § 6) und sonst `offen`, nie `nein`.
* **Nummer der Erneuerung.** Für die Erneuerung Nr. `k` (1 bis 4) ist das maßgebliche Ende das der `k`-ten Fünfjahresperiode,
  also `5 · k` Jahre nach dem Anmeldetag. Zählt man den Anmeldetag mit, endet die Periode einen Tag früher; der Satz über den
  letzten Tag des Monats macht daraus für die Zahlung eine Monatsfrist, und darauf stützt sich das Modell.
* **„viermal“ als Obergrenze.** Eine fünfte Erneuerung ist nach dem Wortlaut nicht möglich; die Gesamtlaufzeit von 25 Jahren
  folgt daraus (`gesamtlaufzeit_hoechstens_25`).
* **Verschiebung.** Fällt das Monatsende auf einen Samstag, Sonntag oder Feiertag, sagt § 6 nichts. Welcher Rahmen gilt
  (§ 903 ABGB, § 33 Abs 2 AVG, Art 5 EuFrÜb oder keiner), ist ein Parameter (`Fristfunktion`), kein Teil dieses Moduls.
* **Ohne Erneuerung** endet der Schutz nach dem Wortlaut mit der Schutzdauer von fünf Jahren; das Ende dieses Schutzes
  wird hier nicht gerechnet, nur die Zahlungsfrist für die Erneuerung.

Rechtsprechung: Abfragen am 29. Dezember 2026 (Rechtssätze und Entscheidungstexte): `judikatur "MusterSchG 1990 § 6" --gericht Justiz`,
`"MustG 1970 § 6" --gericht Vwgh`, `"MusterSchG § 6" --gericht Vwgh`, `"MustG 1970 § 6" --entscheidungstexte --gericht Vwgh`: je 0 Treffer.
Die Treffer zum Musterschutzgesetz im Index betreffen andere Bestimmungen; zu § 6 gibt es kein Ergebnis, die Frage ist nicht durch
Rechtsprechung beantwortet.

## Geltungsbeginn

Stichtag ist der Anmeldetag. Für Anmeldungen ab dem 27. August 2003 gilt die Fassung `NOR40044449` (`fassungVon`); für frühere
Anmeldungen gibt `erneuerung` `vorFassung`, nicht eine Frist (siehe Kopf zur Fassung von 1991). Das Datum 27. August 2003 steht im RIS-Kopf
von § 6 (`NOR40044449`). Die Inkrafttretensbestimmung der Novelle BGBl. I Nr. 81/2003 ist § 46 MuSchG; dort wird § 6 genannt (‚§§ 5a, 6, die Überschrift des § 11 …‘),
in Abs 6. Nach § 46 Abs 4 sind auf Muster, die vor dem 1. Jänner 1991 hinterlegt wurden, die alten Vorschriften weiter anzuwenden. § 44c Abs 1 (`NOR40059618`) nennt § 6 nicht; ob die Verlängerungsregel für
ältere Muster anders zu lesen ist, bleibt offen.

## Befunde

* Das maßgebliche Ende für die Zahlung der Erneuerung Nr. `k` liegt im Monat des Anmeldetags (`erneuerungsMonatsEnde_monat`, bei
  gültigem Anmeldedatum); nach der Rechnung des Moduls `5 · k` Jahre nach der Anmeldung.
* Für Anmeldungen ab dem 27. August 2003 gibt es keine fünfte Erneuerung (`fuenfte_nie_rechtzeitig`).
* Nach dem maßgeblichen Ende sagt das Modell `offen` (Nachfrist nicht gelesen).

## Nicht modelliert

* **§ 6 Satz 1 (Schutzbeginn mit der Registrierung):** keine Zahl, sondern ein Verwaltungsakt; nicht gerechnet.
* **Ende des Schutzes ohne Erneuerung:** Lesart, ob der Anmeldetag mitzählt (siehe oben); nicht gerechnet.
* **Anmeldungen vor dem 27. August 2003:** nach der Fassung von 1991 (`NOR12035452`, zweimal verlängerbar, Schutz ab
  Veröffentlichung) ist nicht gerechnet; das Ergebnis ist `vorFassung` (offen).
* **Nachfrist für die Zahlung und Wiedereinsetzung in den vorigen Stand:** § 6 sagt dazu nichts; das Verfahrensrecht ist nicht gelesen.
  Ob nach dem maßgeblichen Ende noch gezahlt werden kann, ist deshalb nicht entschieden; das Modell sagt dort `offen`.
* **§ 44d Abs 4 (Weitergeltung des alten § 41 für Muster, deren Schutzdauer vor dem Inkrafttreten der Novelle BGBl. I Nr. 149/2004
  endet, und für später endende mit vorher gezahlter Gebühr):** nicht gerechnet.
* **Verlängerung über die Verordnungsgebühr:** die Höhe der Gebühr steht nicht in § 6 und ist kein Teil dieses Moduls.
Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 6 MuSchG 1990 (Erneuerungsfrist, Gesamtlaufzeit) | `erneuerungsMonatsEnde_monat`, `fuenfte_nie_rechtzeitig`

namespace AustrianLawLean.MusterSchG.Schutzdauer

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (Fristfunktion Ende Fristkalender argKalender)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Anwendungsbereich: Anmeldetag ab dem 27. August 2003 (Fassung `NOR40044449`). -/
def fassungVon : Datum := ⟨2003, 8, 27⟩

/-- Eine Erneuerung Nr. `k` gibt es nur für `k` von 1 bis 4 (§ 6 Satz 3: „viermal“, Gesamtlaufzeit 25 Jahre). -/
def erneuerungZulaessig (k : Nat) : Bool := 1 ≤ k && k ≤ 4

/-- Der letzte Tag des Monats des Datums (§ 6 letzter Satz: „der letzte Tag des Monats, der durch seine Benennung dem Monat entspricht“). -/
def letzterTagMonat (d : Datum) : Datum := ⟨d.jahr, d.monat, Datum.tageImMonat d.jahr d.monat⟩

/-- Die Zahlungsfrist für die Erneuerung Nr. `k`: der letzte Tag des Monats des Anmeldetags, `5 · k` Jahre später
    (§ 6 Satz 3 und letzter Satz). Die Verschiebung eines Wochenend- oder Feiertagsendes ist nicht hier. -/
def erneuerungsMonatsEnde (anmeldung : Datum) (k : Nat) : Datum :=
  letzterTagMonat (anmeldung.plusJahre (5 * k))

/-- Das Fristende der Zahlung nach der Regel `f` im Kalender `kal` (Parameter: Verschiebung nach § 903 ABGB, § 33 AVG oder Art 5 EuFrÜb). -/
def erneuerungsfrist (f : Fristfunktion) (kal : Fristkalender) (anmeldung : Datum) (k : Nat) : Ende :=
  f.ende kal (erneuerungsMonatsEnde anmeldung k).toTag

/-- Das Ergebnis für die Erneuerung Nr. `k`: eine Frist, eine Ablehnung (keine solche Erneuerung) oder „nicht gerechnet“
    (Anmeldung vor der Fassung ab 2003). Stichtag ist der Anmeldetag, `fassungVon`. -/
inductive Erneuerung where
  /-- Die Zahlung ist bis zu diesem Ende rechtzeitig (Frist, Ende zwischen zwei Tagen, wenn die Verschiebung offen ist). -/
  | frist (e : Ende)
  /-- Diese Erneuerung gibt es nicht (`k` außerhalb von 1 bis 4). -/
  | nichtZulaessig
  /-- Die Anmeldung liegt vor dem 27. August 2003; die Fassung von 1991 ist nicht gerechnet, welche Fassung gilt, ist offen (Kopf). -/
  | vorFassung
  deriving DecidableEq, Repr

/-- Die Erneuerung Nr. `k` nach der Regel `f` für die Anmeldung `anmeldung`. Stichtag ist der Anmeldetag (`fassungVon`). -/
def erneuerung (f : Fristfunktion) (kal : Fristkalender) (anmeldung : Datum) (k : Nat) : Erneuerung :=
  if fassungVon.le anmeldung then
    if erneuerungZulaessig k then .frist (erneuerungsfrist f kal anmeldung k) else .nichtZulaessig
  else .vorFassung

/-- Rechtzeitig bezahlt am Tag `zahlung`? `ja` im letzten Jahr bis zum maßgeblichen Ende; davor und danach `offen` (§ 6 nennt
    weder einen frühesten Zahlungstag noch eine Nachfrist, siehe Kopf). `nein` bei einer unzulässigen Erneuerung (§ 6: „viermal“),
    `offen` vor der Fassung (nicht gerechnet). -/
def Erneuerung.rechtzeitig (e : Erneuerung) (zahlung : Datum) : Wertung :=
  match e with
  | .frist ende =>
    if (zahlung.plusJahre 1).toTag < ende.frueh then .offen
    else if ende.rechtzeitig zahlung.toTag = .ja then .ja else .offen
  | .nichtZulaessig => .nein
  | .vorFassung => .offen

/-! ## Die Monatsregel -/

/-- Der Monat der Zahlungsfrist ist der Monat des Anmeldetags (§ 6 letzter Satz: „dem Monat entspricht, in den der Anmeldetag fällt“). -/
theorem erneuerungsMonatsEnde_monat (a : Datum) (k : Nat) (h1 : 1 ≤ a.monat) (h2 : a.monat ≤ 12) :
    (erneuerungsMonatsEnde a k).monat = a.monat := by
  unfold erneuerungsMonatsEnde letzterTagMonat Datum.plusJahre Datum.plusMonate
  dsimp only
  omega

/-- Beispiel: Anmeldung am 15. März 2020, erste Erneuerung: die Zahlung ist bis zum 31. März 2025 rechtzeitig. -/
example : erneuerungsMonatsEnde ⟨2020, 3, 15⟩ 1 = ⟨2025, 3, 31⟩ := by decide

/-- Schaltjahr: 29. Februar 2020 → Zahlungsfrist 28. Februar 2025 (Monatsende ist 28), im Jahr 2040 aber 29. Februar. -/
example : erneuerungsMonatsEnde ⟨2020, 2, 29⟩ 1 = ⟨2025, 2, 28⟩ := by decide
example : erneuerungsMonatsEnde ⟨2020, 2, 29⟩ 4 = ⟨2040, 2, 29⟩ := by decide

/-! ## Gesamtlaufzeit und fünfte Erneuerung -/

/-- Ausgewiesen (reine Rechnung, kein Befund): die Grenze „höchstens 25 Jahre“ (§ 6 Satz 3) ergibt sich aus `5 · (k + 1)` für die letzte zulässige Erneuerung `k ≤ 4`. -/
theorem gesamtlaufzeit_hoechstens_25 (k : Nat) (hk : erneuerungZulaessig k = true) : 5 * (k + 1) ≤ 25 := by
  unfold erneuerungZulaessig at hk
  simp only [Bool.and_eq_true, decide_eq_true_eq] at hk
  omega

/-- Ab der Fassung 2003 gibt es keine fünfte Erneuerung: keine Zahlung ist dafür rechtzeitig. -/
theorem fuenfte_nie_rechtzeitig (f : Fristfunktion) (kal : Fristkalender) (a z : Datum)
    (ha : fassungVon.le a = true) :
    (erneuerung f kal a 5).rechtzeitig z = .nein := by
  unfold erneuerung
  simp [ha, erneuerungZulaessig, Erneuerung.rechtzeitig]

/-- Vor der Fassung ab 2003 wird nichts gerechnet. Grenze: der 26. August 2003 ist `vorFassung`, der 27. August gerechnet. -/
example : erneuerung (.handlung .keine) argKalender ⟨2003, 8, 26⟩ 1 = .vorFassung := by decide
example : erneuerung (.handlung .keine) argKalender ⟨2003, 8, 27⟩ 1 = .frist (.am (Datum.toTag ⟨2008, 8, 31⟩)) := by decide

/-! ## Grenzfälle: Monatsende und Verschiebung -/

/-- Am letzten Tag des Monats `ja`, am ersten Tag danach `offen`; mehr als ein Jahr davor ebenfalls `offen` (ohne Verschiebung). -/
example : (erneuerung (.handlung .keine) argKalender ⟨2020, 3, 15⟩ 1).rechtzeitig ⟨2025, 3, 31⟩ = .ja := by decide
example : (erneuerung (.handlung .keine) argKalender ⟨2020, 3, 15⟩ 1).rechtzeitig ⟨2025, 4, 1⟩ = .offen := by decide
example : (erneuerung (.handlung .keine) argKalender ⟨2020, 3, 15⟩ 1).rechtzeitig ⟨2024, 3, 31⟩ = .ja := by decide
example : (erneuerung (.handlung .keine) argKalender ⟨2020, 3, 15⟩ 1).rechtzeitig ⟨2024, 3, 30⟩ = .offen := by decide

/-- Die Verschiebung ist ein Parameter: 31. Mai 2025 ist ein Samstag. Ohne Verschiebung endet die Frist am 31. Mai, nach § 33 Abs 2 AVG am
    Montag, dem 2. Juni 2025. Beide Regeln sind Lesarten (siehe Kopf). -/
example : erneuerungsfrist (.handlung .keine) argKalender ⟨2020, 5, 10⟩ 1 = .am (Datum.toTag ⟨2025, 5, 31⟩) := by decide
example : erneuerungsfrist (.handlung .avg33) argKalender ⟨2020, 5, 10⟩ 1 = .am (Datum.toTag ⟨2025, 6, 2⟩) := by decide

end AustrianLawLean.MusterSchG.Schutzdauer

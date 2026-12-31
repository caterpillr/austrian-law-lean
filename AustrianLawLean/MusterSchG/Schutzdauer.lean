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

Dazu das Patentamtsgebührengesetz (Gesetzesnummer 20003819): § 21 Abs 2 in der Fassung `NOR40125537` (ab 1. Jänner 2011). Der Wortlaut
von Abs 2 steht gleich in der Fassung ab 1. Juli 2005 (`NOR40059728`); geändert wurde 2011 nur Abs 1 (§ 40 Abs 10). Das Gesetz selbst
trat nach § 40 Abs 1 am 1. Juli 2005 in Kraft; für eine Zahlung davor ist das Ergebnis `offen`. Nach § 44d Abs 4 MuSchG (`NOR40152763`)
gilt für Muster, deren Schutzdauer vor diesem Tag endet oder für die davor schon ordnungsgemäß gezahlt wurde, der alte § 41; er ist
nicht gelesen. Für Anmeldungen ab dem 27. August 2003 endet die erste Schutzdauer erst ab 2008.

Zitate:
* **§ 21 Abs 2 Patentamtsgebührengesetz:** „Die Erneuerungsgebühr kann frühestens ein Jahr vor dem Ende der Schutzdauer und spätestens sechs
  Monate nach deren Ende gezahlt werden. Bei jeder Zahlung nach dem Ende der Schutzdauer ist ein Zuschlag von 20 vH zur
  Erneuerungsgebühr zu zahlen.“
* **§ 6 MusterSchG 1990:** „Der Musterschutz beginnt mit dem Tag der Registrierung des Musters. Die Schutzdauer beträgt
  fünf Jahre beginnend mit dem Tag der Anmeldung. Der Rechtsinhaber kann die Schutzfrist durch rechtzeitige Zahlung einer
  Erneuerungsgebühr viermal um je fünf Jahre bis zu einer Gesamtlaufzeit von 25 Jahren ab dem Tag der Anmeldung verlängern
  lassen. Für die Zahlung der Erneuerungsgebühr gilt als Ende der Schutzdauer jeweils der letzte Tag des Monats, der durch
  seine Benennung dem Monat entspricht, in den der Anmeldetag fällt.“

Lesarten (nicht im Wortlaut entschieden):
* **Die sechs Monate laufen ab dem Monatsende.** § 21 Abs 2 spricht vom „Ende der Schutzdauer“; nach § 6 letzter Satz gilt „Für die Zahlung
  der Erneuerungsgebühr“ als dieses Ende der letzte Tag des Anmeldemonats. Frist und Zuschlag rechnen deshalb von diesem Tag, und
  ebenso der früheste Zahlungstag ein Jahr davor (gezählt nach § 902 Abs 2 ABGB, bei fehlendem Tag der Monatsletzte).
* **Frühjahr 2020.** Ob eine Unterbrechung, Hemmung oder Verlängerung von Fristen damals auch diese Zahlungsfrist erfasste, ist
  nicht gelesen. Endet der Monat oder die Nachfrist zwischen dem 16. März und dem 31. Oktober 2020, sagt das Modell nach diesem
  Tag nicht „zu spät“ und nicht sicher „mit Zuschlag“.
* **Nummer der Erneuerung.** Für die Erneuerung Nr. `k` (1 bis 4) ist das maßgebliche Ende das der `k`-ten Fünfjahresperiode,
  also `5 · k` Jahre nach dem Anmeldetag. Zählt man den Anmeldetag mit, endet die Periode einen Tag früher; der Satz über den
  letzten Tag des Monats macht daraus für die Zahlung eine Monatsfrist, und darauf stützt sich das Modell.
* **„viermal“ als Obergrenze.** Eine fünfte Erneuerung ist nach dem Wortlaut nicht möglich; die Gesamtlaufzeit von 25 Jahren
  folgt daraus (`gesamtlaufzeit_hoechstens_25`).
* **Verschiebung.** Fällt das Monatsende oder das Ende der sechs Monate auf einen Samstag, Sonntag oder Feiertag, sagen § 6 und § 21
  Abs 2 nichts. Welcher Rahmen gilt (§ 903 ABGB, § 33 Abs 2 AVG, Art 5 EuFrÜb oder keiner), ist ein Parameter (`Fristfunktion`). Wird
  nach dem Monatsende, aber bis zum verschobenen Tag gezahlt, ist offen, ob der Zuschlag anfällt.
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
* Die Gebühr kann noch sechs Monate nach dem Monatsende gezahlt werden, dann mit 20 % Zuschlag (`nachfrist_mit_zuschlag`).

## Nicht modelliert

* **§ 6 Satz 1 (Schutzbeginn mit der Registrierung):** keine Zahl, sondern ein Verwaltungsakt; nicht gerechnet.
* **Ende des Schutzes ohne Erneuerung:** Lesart, ob der Anmeldetag mitzählt (siehe oben); nicht gerechnet.
* **Anmeldungen vor dem 27. August 2003:** nach der Fassung von 1991 (`NOR12035452`, zweimal verlängerbar, Schutz ab
  Veröffentlichung) ist nicht gerechnet; das Ergebnis ist `vorFassung` (offen).
* **Wiedereinsetzung in den vorigen Stand** nach Versäumung der sechs Monate: das Verfahrensrecht ist nicht gelesen.
* **§ 44d Abs 4 (Weitergeltung des alten § 41 für Muster, deren Schutzdauer vor dem Inkrafttreten der Novelle BGBl. I Nr. 149/2004
  endet, und für später endende mit vorher gezahlter Gebühr):** nicht gerechnet.
* **Verlängerung über die Verordnungsgebühr:** die Höhe der Gebühr steht nicht in § 6 und ist kein Teil dieses Moduls.
Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 6 MuSchG 1990, § 21 Abs 2 PAG (Erneuerungsfrist, Nachfrist, Gesamtlaufzeit) | `erneuerungsMonatsEnde_monat`, `nachfrist_mit_zuschlag`, `fuenfte_nie_rechtzeitig`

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

/-- Ein Fristende nach der Regel `f` im Kalender `kal` für die Zahlung bis zum Tag `ende` (Verschiebung nach § 903 ABGB, § 33 AVG oder
    Art 5 EuFrÜb ist ein Parameter). -/
def erneuerungsfrist (f : Fristfunktion) (kal : Fristkalender) (ende : Datum) : Ende :=
  f.ende kal ende.toTag

/-- § 21 Abs 2 Satz 1 PAG: „spätestens sechs Monate nach deren Ende“, gerechnet vom Monatsende des § 6 letzter Satz. -/
def nachfristEnde (monatsEnde : Datum) : Datum := monatsEnde.plusMonate 6

/-- § 21 Abs 2 Satz 1 PAG: „frühestens ein Jahr vor dem Ende der Schutzdauer“ (§ 902 Abs 2 ABGB: fehlt der Tag, der Monatsletzte). -/
def fruehesteZahlung (monatsEnde : Datum) : Datum :=
  ⟨monatsEnde.jahr - 1, monatsEnde.monat, min monatsEnde.tag (Datum.tageImMonat (monatsEnde.jahr - 1) monatsEnde.monat)⟩

/-- Beginn des Patentamtsgebührengesetzes (§ 40 Abs 1). -/
def pagVon : Datum := ⟨2005, 7, 1⟩

/-- Frühjahr 2020 samt einer möglichen Verlängerung bis Ende Oktober: nicht gelesen (Kopf). -/
def fruehjahr2020 (d : Datum) : Bool := Datum.le ⟨2020, 3, 16⟩ d && Datum.le d ⟨2020, 10, 31⟩

/-- Das Ergebnis für die Erneuerung Nr. `k`: die Fristen, eine Ablehnung (keine solche Erneuerung) oder „nicht gerechnet“
    (Anmeldung vor der Fassung ab 2003). Stichtag ist der Anmeldetag, `fassungVon`. -/
inductive Erneuerung where
  /-- Monatsende nach § 6, sein möglicherweise verschobenes Ende und das Ende der sechs Monate (verschoben nach derselben Regel). -/
  | frist (monatsEnde : Datum) (ohneZuschlag nachfrist : Ende)
  /-- Diese Erneuerung gibt es nicht (`k` außerhalb von 1 bis 4). -/
  | nichtZulaessig
  /-- Die Anmeldung liegt vor dem 27. August 2003; die Fassung von 1991 ist nicht gerechnet, welche Fassung gilt, ist offen (Kopf). -/
  | vorFassung
  deriving DecidableEq, Repr

/-- Die Erneuerung Nr. `k` nach der Regel `f` für die Anmeldung `anmeldung`. Stichtag ist der Anmeldetag (`fassungVon`). -/
def erneuerung (f : Fristfunktion) (kal : Fristkalender) (anmeldung : Datum) (k : Nat) : Erneuerung :=
  if fassungVon.le anmeldung then
    if erneuerungZulaessig k then
      let m := erneuerungsMonatsEnde anmeldung k
      .frist m (erneuerungsfrist f kal m) (erneuerungsfrist f kal (nachfristEnde m))
    else .nichtZulaessig
  else .vorFassung

/-- Was eine Zahlung an einem Tag bewirkt. -/
inductive Zahlung where
  /-- Mehr als ein Jahr vor dem Monatsende: noch nicht möglich. -/
  | zuFrueh
  /-- Rechtzeitig, ohne Zuschlag. -/
  | rechtzeitig
  /-- Rechtzeitig nur mit 20 % Zuschlag. -/
  | mitZuschlag
  /-- Rechtzeitig; ob der Zuschlag anfällt, ist offen (verschobenes Monatsende, Frühjahr 2020). -/
  | zuschlagOffen
  /-- Nach den sechs Monaten. -/
  | zuSpaet
  /-- Diese Erneuerung gibt es nicht. -/
  | nichtZulaessig
  /-- Nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- Die Zahlung am Tag `zahlung` nach § 21 Abs 2 PAG. -/
def Erneuerung.zahlung (e : Erneuerung) (zahlung : Datum) : Zahlung :=
  match e with
  | .frist m ohne nach =>
    if zahlung.lt pagVon then .offen
    else if zahlung.lt (fruehesteZahlung m) then .zuFrueh
    else if zahlung.le m then .rechtzeitig
    else if nach.rechtzeitig zahlung.toTag = .ja then
      if ohne.rechtzeitig zahlung.toTag = .nein && !fruehjahr2020 m then .mitZuschlag else .zuschlagOffen
    else if nach.rechtzeitig zahlung.toTag = .offen || fruehjahr2020 (nachfristEnde m) then .offen
    else .zuSpaet
  | .nichtZulaessig => .nichtZulaessig
  | .vorFassung => .offen

/-- Kann am Tag `zahlung` wirksam gezahlt werden (mit oder ohne Zuschlag)? -/
def Erneuerung.rechtzeitig (e : Erneuerung) (zahlung : Datum) : Wertung :=
  match e.zahlung zahlung with
  | .rechtzeitig | .mitZuschlag | .zuschlagOffen => .ja
  | .zuFrueh | .zuSpaet | .nichtZulaessig => .nein
  | .offen => .offen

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
  simp [ha, erneuerungZulaessig, Erneuerung.rechtzeitig, Erneuerung.zahlung]

/-- Vor der Fassung ab 2003 wird nichts gerechnet. Grenze: der 26. August 2003 ist `vorFassung`, der 27. August gerechnet. -/
example : erneuerung (.handlung .keine) argKalender ⟨2003, 8, 26⟩ 1 = .vorFassung := by decide
example : erneuerung (.handlung .keine) argKalender ⟨2003, 8, 27⟩ 1 =
    .frist ⟨2008, 8, 31⟩ (.am (Datum.toTag ⟨2008, 8, 31⟩)) (.am (Datum.toTag ⟨2009, 2, 28⟩)) := by decide

/-! ## Zahlungszeitraum (§ 21 Abs 2 PAG) -/

/-- Anmeldung am 15. März 2020: ab 31. März 2024 bis 31. März 2025 ohne Zuschlag, dann bis 30. September 2025 mit Zuschlag. -/
theorem nachfrist_mit_zuschlag :
    let e := erneuerung (.handlung .keine) argKalender ⟨2020, 3, 15⟩ 1
    e.zahlung ⟨2024, 3, 30⟩ = .zuFrueh ∧ e.zahlung ⟨2024, 3, 31⟩ = .rechtzeitig ∧ e.zahlung ⟨2025, 3, 31⟩ = .rechtzeitig ∧
    e.zahlung ⟨2025, 4, 1⟩ = .mitZuschlag ∧ e.zahlung ⟨2025, 9, 30⟩ = .mitZuschlag ∧ e.zahlung ⟨2025, 10, 1⟩ = .zuSpaet := by
  decide

/-- Fehlt ein Jahr davor der 29. Februar, ist der 28. Februar der früheste Tag. -/
example : fruehesteZahlung ⟨2040, 2, 29⟩ = ⟨2039, 2, 28⟩ ∧ fruehesteZahlung ⟨2025, 2, 28⟩ = ⟨2024, 2, 28⟩ := by decide

/-- Die Verschiebung ist ein Parameter: 31. Mai 2025 ist ein Samstag. Nach § 33 Abs 2 AVG ist am Montag, dem 2. Juni, offen, ob
    der Zuschlag anfällt; ohne Verschiebung fällt er an. -/
example : (erneuerung (.handlung .avg33) argKalender ⟨2020, 5, 10⟩ 1).zahlung ⟨2025, 6, 2⟩ = .zuschlagOffen ∧
    (erneuerung (.handlung .keine) argKalender ⟨2020, 5, 10⟩ 1).zahlung ⟨2025, 6, 2⟩ = .mitZuschlag ∧
    (erneuerung (.handlung .avg33) argKalender ⟨2020, 5, 10⟩ 1).zahlung ⟨2025, 6, 3⟩ = .mitZuschlag := by decide

/-- Frühjahr 2020: kein sicheres „zu spät“ und kein sicherer Zuschlag (Anmeldung im Oktober 2014 und im März 2015). -/
example : (erneuerung (.handlung .keine) argKalender ⟨2014, 10, 5⟩ 1).zahlung ⟨2020, 6, 1⟩ = .offen ∧
    (erneuerung (.handlung .keine) argKalender ⟨2015, 3, 5⟩ 1).zahlung ⟨2020, 4, 15⟩ = .zuschlagOffen := by decide

/-- Ränder: Patentamtsgebührengesetz ab 1. Juli 2005 und der Zeitraum 16. März bis 31. Oktober 2020. -/
example : (Erneuerung.frist ⟨2006, 1, 31⟩ (.am (Datum.toTag ⟨2006, 1, 31⟩)) (.am (Datum.toTag ⟨2006, 7, 31⟩))).zahlung ⟨2005, 6, 30⟩ = .offen ∧
    (Erneuerung.frist ⟨2006, 1, 31⟩ (.am (Datum.toTag ⟨2006, 1, 31⟩)) (.am (Datum.toTag ⟨2006, 7, 31⟩))).zahlung ⟨2005, 7, 1⟩ = .rechtzeitig := by decide

example : fruehjahr2020 ⟨2020, 3, 15⟩ = false ∧ fruehjahr2020 ⟨2020, 3, 16⟩ = true ∧ fruehjahr2020 ⟨2020, 10, 31⟩ = true ∧
    fruehjahr2020 ⟨2020, 11, 1⟩ = false ∧ fruehjahr2020 ⟨2019, 3, 16⟩ = false ∧ fruehjahr2020 ⟨2021, 3, 16⟩ = false := by decide

/-- Ist das Ende der sechs Monate selbst offen, ist auch die Zahlung offen; `rechtzeitig` folgt der Zahlung. -/
example : (Erneuerung.frist ⟨2025, 1, 31⟩ (.am (Datum.toTag ⟨2025, 1, 31⟩)) (.offen (Datum.toTag ⟨2025, 7, 31⟩) (Datum.toTag ⟨2025, 8, 1⟩))).zahlung
      ⟨2025, 8, 1⟩ = .offen ∧
    (Erneuerung.frist ⟨2025, 1, 31⟩ (.am (Datum.toTag ⟨2025, 1, 31⟩)) (.offen (Datum.toTag ⟨2025, 7, 31⟩) (Datum.toTag ⟨2025, 8, 1⟩))).rechtzeitig
      ⟨2025, 8, 1⟩ = .offen ∧
    (erneuerung (.handlung .keine) argKalender ⟨2015, 3, 5⟩ 1).rechtzeitig ⟨2020, 4, 15⟩ = .ja := by decide

end AustrianLawLean.MusterSchG.Schutzdauer

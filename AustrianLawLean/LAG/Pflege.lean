import AustrianLawLean.AVRAG.Pflegekarenz14c
import AustrianLawLean.AVRAG.Sterbebegleitung15a
import AustrianLawLean.LAG.Elternkarenz
import AustrianLawLean.Grundlagen.Ablaufhemmung

/-!
# Landarbeitsgesetz 2021: Pflegekarenz und Pflegeteilzeit, Sterbebegleitung, Begleitung bei Rehabilitation (§§ 62 bis 68 LAG)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, Landarbeitsgesetz 2021 (LAG, Gesetzesnummer `20011524`), CC BY 4.0. § 62 (`NOR40255866`), § 63 (`NOR40255867`), § 64 (`NOR40260845`), § 65 (`NOR40232684`), § 66 (`NOR40255869`), § 66a (`NOR40260846`), § 67 (`NOR40254034`), § 67a (`NOR40255872`), § 68 (`NOR40232687`).

Zitate:
* **§ 62 Abs 5 Satz 1 LAG:** „hat die Arbeitnehmerin bzw. der Arbeitnehmer einen Anspruch auf Pflegekarenz von bis zu zwei Wochen, wenn sie bzw. er zum Zeitpunkt des Antritts der Pflegekarenz in einem Betrieb (§ 276) mit mehr als fünf Arbeitnehmerinnen und Arbeitnehmern beschäftigt ist.“
* **§ 65 Abs 2 LAG:** „Als nahe Angehörige gelten die Ehegattin bzw. der Ehegatte, die eingetragene Partnerin bzw. der eingetragene Partner, Personen, die mit der Arbeitnehmerin bzw. dem Arbeitnehmer in gerader Linie verwandt sind, Wahl- und Pflegekinder, Wahl- und Pflegeeltern, die Person, mit der die Arbeitnehmerin bzw. der Arbeitnehmer in Lebensgemeinschaft lebt, Geschwister, Schwiegereltern, Schwiegerkinder sowie leibliche Kinder der Ehegattin bzw. des Ehegatten, der Lebensgefährtin bzw. des Lebensgefährten oder der eingetragenen Partnerin bzw. des eingetragenen Partners.“
* **§ 67 Abs 1 Satz 1 LAG:** „kann ab Bekanntgabe einer in § 65, § 66 oder § 66a vorgesehenen Maßnahme und bis zum Ablauf von vier Wochen nach deren Ende rechtswirksam weder gekündigt noch entlassen werden.“
* **§ 430 Abs 7 und 11 LAG:** §§ 66a und 67 seit 1. November 2023; §§ 64 Abs 1 und 66a Abs 1 und 3 in der Fassung BGBl. I Nr. 11/2024 seit dem Tag nach der Kundmachung (28. März 2024).

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt wurde „LAG §62“ bis „LAG §68“ (Justiz, erste 10 Treffer). Ein Treffer zu § 68 (Zählung eines Vorgängergesetzes, Urlaubsübertragung) ist nicht eingeflossen.

## Vergleich mit dem AVRAG

§§ 62, 63 entsprechen §§ 14c, 14d AVRAG (Pflegegeldstufe, Dauer, Wiederholung, Rückkehr, Rechtsanspruch); dort gerechnet und hier verwendet. Den Angehörigenkreis zählt § 65 Abs 2 selbst auf (`lag_naheAngehoerige`); § 14a Abs 1 AVRAG verweist dafür auf § 16 UrlG und ergänzt die Liste. Der Kreis ist fast derselbe. §§ 65, 66 entsprechen §§ 14a, 14b AVRAG (Höchstdauer), § 67 dem § 15a AVRAG; der Schutz nach § 67 gilt nicht für die Pflegekarenz.

## Annahmen und Lesarten

1. **Ältere Fälle:** § 64 Abs 1 für Kündigungen ab dem 28. 3. 2024 (neue Gründe) bzw. Begründungspflicht ab 1. 11. 2023; § 66 (bei Kindern), § 67, § 67a ab dem 1. 11. 2023 (§ 430 Abs 7, ohne Rückwirkung); § 66a ab dem 28. 3. 2024. Davor `offen` bzw. keine Antwort.
2. **„sinngemäß“:** § 63 Abs 6 mit §§ 58 Abs 4, 6 und 62 Abs 4; § 62 Abs 6 mit § 58 Abs 3, 4 und 6.
3. Monate, Wochen und Stufen sind Eingaben.

## Nicht modelliert

* `@nicht-modelliert p63/abs2/satz4: Vereinbarungen mit Änderungen im Ausmaß der Pflegeteilzeit sind unzulässig`
* `@nicht-modelliert p62/abs2/satz1: Inhalt der Vereinbarung (Beginn und Dauer)`
* `@nicht-modelliert p62/abs2/satz2: Interessenabwägung`
* `@nicht-modelliert p62/abs2/satz3: Beiziehung des Betriebsrats auf Verlangen`
* `@nicht-modelliert p62/abs5/satz2: Arbeitnehmerzahl wie § 44 Abs 3, als Eingabe`
* `@nicht-modelliert p62/abs5/satz3: Mitteilung des Beginns, Meldepflicht ohne Rechtsfolge hier`
* `@nicht-modelliert p62/abs5/satz7: sinngemäße Anwendung der Abs 1 bis 4`
* `@nicht-modelliert p62/abs6: sinngemäße Anwendung des § 58 Abs 3, 4 und 6, `LAG.Herabsetzung``
* `@nicht-modelliert p63/abs2/satz1: Inhalt der Vereinbarung`
* `@nicht-modelliert p63/abs2/satz2: Beiziehung des Betriebsrats auf Verlangen`
* `@nicht-modelliert p63/abs4: Sonderzahlungen wie § 46 Abs 7, `LAG.Elternteilzeit.lag_sonderzahlungen``
* `@nicht-modelliert p63/abs5/satz2: Arbeitnehmerzahl wie § 44 Abs 3, als Eingabe`
* `@nicht-modelliert p63/abs5/satz3: Mitteilung des Beginns`
* `@nicht-modelliert p63/abs5/satz7: sinngemäße Anwendung der Abs 1 bis 4`
* `@nicht-modelliert p63/abs6: sinngemäße Anwendung der §§ 58 Abs 4, 6 und 62 Abs 4`
* `@nicht-modelliert p64/abs1/satz2: sinngemäße Anwendung des § 354 Abs 8 (Paket 6)`
* `@nicht-modelliert p64/abs1/satz6: fehlende Begründung berührt die Beendigung nicht`
* `@nicht-modelliert p65/abs3/satz1: Grund und Verwandtschaft glaubhaft machen, Nachweispflicht`
* `@nicht-modelliert p65/abs3/satz2: schriftliche Bescheinigung auf Verlangen`
* `@nicht-modelliert p65/abs5/satz1: Entscheidung des Gerichts unter Berücksichtigung beider Interessen, Ermessen`
* `@nicht-modelliert p65/abs5/satz2: Prozessrecht (Kostenersatz, Rechtsmittel)`
* `@nicht-modelliert p65/abs5/satz4: Verweis auf das Recht der einstweiligen Verfügungen`
* `@nicht-modelliert p65/abs8/satz2: günstigere Regelungen bleiben unberührt, Eingabe in `lag_sonderzahlungenFreistellung``
* `@nicht-modelliert p66/t1/satz1: Anwendung des § 65 auf schwersterkrankte Kinder, mit Satz 2 gerechnet`
* `@nicht-modelliert p66a/abs2/satz2: Höchstdauer bei gleichzeitiger Inanspruchnahme, in `lag_rehaWochen``
* `@nicht-modelliert p67/abs2: Entscheidung des Gerichts über die Kündigung, Ermessen`

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 62 bis 68 LAG (Pflegekarenz und -teilzeit, Sterbebegleitung, Rehabilitation, Kündigungsschutz, Verfall) | `lag_pflege_anspruch`, `lag_angehoerige`, `lag_schutz_hospiz`

namespace AustrianLawLean.LAG.Pflege

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Ende)
open AustrianLawLean.AVRAG.Pflegekarenz14c (stufeReicht dauerZulaessig teilzeitStundenZulaessig erneutVereinbar wechselZulaessig rueckkehrFruehestensNachTagen)
open AustrianLawLean.AVRAG.Familienhospiz14a (Kreis)
open AustrianLawLean.LAG.Elternkarenz (lag_begruendungFristgerecht)

/-! ### § 65 Abs 2: Wer ist naher Angehöriger? -/

inductive Angehoeriger where
  | ehegatte | eingetragenerPartner | geradeLinie | wahlOderPflegekind | wahlOderPflegeeltern | lebensgefaehrte
  | geschwister | schwiegereltern | schwiegerkind | kindDesPartners | andere
  deriving DecidableEq, Repr

/-- § 65 Abs 2 LAG: Gehört die Person zum Kreis der nahen Angehörigen? Die Aufzählung ist abschließend („Als nahe Angehörige gelten“).
    @key p65/abs2 -/
def lag_naheAngehoerige : Angehoeriger → Bool
  | .andere => false
  | _ => true

/-- Der Angehörigenkreis für die Funktionen des AVRAG: nahe Angehörige nach § 65 Abs 2 zählen. -/
def kreis (a : Angehoeriger) : Kreis := if lag_naheAngehoerige a then .urlg16 else .andere

theorem lag_angehoerige :
    lag_naheAngehoerige .schwiegerkind = true ∧ lag_naheAngehoerige .geschwister = true ∧ lag_naheAngehoerige .andere = false := by decide

/-! ### §§ 62, 63: Pflegekarenz und Pflegeteilzeit -/

/-- § 62 Abs 1 Satz 1 und 4: Kann eine Pflegekarenz vereinbart werden? Drei Monate Arbeitsverhältnis, naher Angehöriger mit Pflegegeld ab Stufe 3 (demenziell oder minderjährig ab 1), Dauer ein bis drei Monate, schriftlich.
    @key p62/abs1/satz1, p62/abs1/satz4 -/
def lag_pflegekarenzVereinbar (monateDienst stufe : Nat) (demenzOderMinderjaehrig schriftlich : Bool) (a : Angehoeriger) (dauer : Nat) : Bool :=
  decide (3 ≤ monateDienst) && stufeReicht stufe demenzOderMinderjaehrig && schriftlich && lag_naheAngehoerige a && dauerZulaessig dauer

/-- § 62 Abs 4 (über § 63 Abs 6 auch bei der Teilzeit): Im befristeten Verhältnis eines Saisonbetriebs (§ 295 Abs 6) zwei Monate ununterbrochen und drei Monate Beschäftigung beim selben Betrieb vor der Karenz (Zeiten der letzten vier Jahre).
    @key p62/abs4/satz1, p62/abs4/satz2 -/
def lag_saisonVoraussetzung (befristetMonate beschaeftigungLetzteVierJahre : Nat) : Bool :=
  decide (2 ≤ befristetMonate ∧ 3 ≤ beschaeftigungLetzteVierJahre)

/-- § 62 Abs 5 Satz 1, § 63 Abs 5 Satz 1: Rechtsanspruch auf bis zu zwei Wochen bei mehr als fünf Beschäftigten (wie § 14c Abs 4a AVRAG).
    @key p62/abs5/satz1, p63/abs5/satz1 -/
def lag_rechtsanspruchPflege (beschaeftigte monateDienst stufe : Nat) (demenzOderMinderjaehrig : Bool) (a : Angehoeriger) : Wertung :=
  AustrianLawLean.AVRAG.Pflegekarenz14c.rechtsanspruch beschaeftigte monateDienst stufe demenzOderMinderjaehrig (kreis a)

/-- § 62 Abs 5 Satz 5 und 6, § 63 Abs 5 Satz 5 und 6: Wochen des Rechtsanspruchs (2, ohne Vereinbarung weitere 2), und Anrechnung auf die vereinbarbare Dauer.
    @key p62/abs5/satz5, p62/abs5/satz6, p63/abs5/satz5, p63/abs5/satz6 -/
def lag_rechtsanspruchWochen (vereinbart : Bool) (restVereinbar : Nat) : Nat × Nat :=
  let w := AustrianLawLean.AVRAG.Pflegekarenz14c.rechtsanspruchWochen vereinbart
  (w, AustrianLawLean.AVRAG.Pflegekarenz14c.angerechnet w restVereinbar)

/-- § 62 Abs 5 Satz 4, § 63 Abs 5 Satz 4: Pflegebedürftigkeit bescheinigen und Verwandtschaft glaubhaft machen binnen einer Woche ab Verlangen.
    @key p62/abs5/satz4, p63/abs5/satz4 -/
def lag_nachweisRechtzeitig (verlangen am : Datum) : Wertung :=
  if Datum.lt am verlangen then .ja else AustrianLawLean.LAG.Elternkarenz.bisZum (verlangen.plusTage 7) am

/-- § 62 Abs 2 Satz 4, § 63 Abs 2 Satz 3: Ablehnung oder Aufschiebung ist sachlich und schriftlich zu begründen (seit 1. 11. 2023; davor `none`).
    @key p62/abs2/satz4, p63/abs2/satz3 -/
def lag_ablehnungBegruenden (ereignis : Datum) (abgelehntOderAufgeschoben : Bool) : Option Bool :=
  if Datum.lt ereignis ⟨2023, 11, 1⟩ then none else some abgelehntOderAufgeschoben

/-- § 63 Abs 1 Satz 1, 2, 5: Pflegeteilzeit: Voraussetzungen des § 62 (`karenzVoraussetzungen`), ein bis drei Monate, mindestens zehn Stunden.
    @key p63/abs1/satz1, p63/abs1/satz2 -/
def lag_pflegeteilzeit (karenzVoraussetzungen schriftlich : Bool) (monate wochenstunden : Nat) : Bool :=
  karenzVoraussetzungen && schriftlich && dauerZulaessig monate && teilzeitStundenZulaessig wochenstunden

/-- § 62 Abs 1 Satz 2, 3, § 63 Abs 1 Satz 3, 4: Je Angehörigem einmal, einmalig neu bei Erhöhung um mindestens eine Stufe.
    @key p62/abs1/satz2, p62/abs1/satz3, p63/abs1/satz3, p63/abs1/satz4 -/
def lag_erneutVereinbar (bisher : Nat) (stufeErhoeht : Bool) : Bool := erneutVereinbar bisher stufeErhoeht

/-- § 62 Abs 1 Satz 5, § 63 Abs 1 Satz 5: Wer Karenz angetreten hat, kann für dieselbe Person keine Teilzeit vereinbaren und umgekehrt.
    @key p62/abs1/satz5, p63/abs1/satz5 -/
def lag_wechselZulaessig (andereAngetreten dieselbePerson : Bool) : Bool := wechselZulaessig andereAngetreten dieselbePerson

/-- § 62 Abs 3, § 63 Abs 3: Vorzeitige Rückkehr nach Heimaufnahme, dauerhafter Übernahme oder Tod, frühestens zwei Wochen nach der Meldung. `none`: keiner dieser Gründe.
    @key p62/abs3/satz1, p62/abs3/z1, p62/abs3/z2, p62/abs3/z3, p62/abs3/s1/satz1, p62/abs3/s1/satz2, p63/abs3/satz1, p63/abs3/z1, p63/abs3/z2, p63/abs3/z3, p63/abs3/s1/satz1, p63/abs3/s1/satz2 -/
def lag_rueckkehrPflege (meldung : Datum) (heim dauerhaftUebernommen tod : Bool) : Option Datum :=
  (rueckkehrFruehestensNachTagen heim dauerhaftUebernommen tod).map fun n => meldung.plusTage n

/-- Befund (§ 62): drei Monate, Stufe 3 (bei Demenz 1), mehr als fünf Beschäftigte. -/
theorem lag_pflege_anspruch :
    lag_pflegekarenzVereinbar 3 3 false true .geradeLinie 1 = true ∧ lag_pflegekarenzVereinbar 2 3 false true .geradeLinie 1 = false ∧
    lag_pflegekarenzVereinbar 3 2 false true .geradeLinie 1 = false ∧ lag_pflegekarenzVereinbar 3 1 true true .geradeLinie 3 = true ∧
    lag_pflegekarenzVereinbar 3 3 false false .geradeLinie 1 = false ∧ lag_pflegekarenzVereinbar 3 3 false true .andere 1 = false ∧
    lag_pflegekarenzVereinbar 3 3 false true .geradeLinie 4 = false ∧
    lag_saisonVoraussetzung 2 3 = true ∧ lag_saisonVoraussetzung 1 3 = false ∧ lag_saisonVoraussetzung 2 2 = false ∧
    lag_rechtsanspruchPflege 6 3 3 false .geschwister = .ja ∧ lag_rechtsanspruchPflege 5 3 3 false .geschwister = .nein ∧
    lag_rechtsanspruchPflege 6 2 3 false .geschwister = .offen ∧ lag_rechtsanspruchPflege 6 3 3 false .andere = .nein ∧
    lag_rechtsanspruchWochen true 12 = (2, 10) ∧ lag_rechtsanspruchWochen false 12 = (4, 8) := by decide

theorem lag_pflege_raender :
    lag_pflegeteilzeit true true 3 10 = true ∧ lag_pflegeteilzeit true true 3 9 = false ∧ lag_pflegeteilzeit true true 4 10 = false ∧
    lag_pflegeteilzeit false true 2 10 = false ∧ lag_pflegeteilzeit true false 2 10 = false ∧
    lag_erneutVereinbar 0 false = true ∧ lag_erneutVereinbar 1 false = false ∧ lag_erneutVereinbar 1 true = true ∧ lag_erneutVereinbar 2 true = false ∧
    lag_wechselZulaessig true true = false ∧ lag_wechselZulaessig true false = true ∧
    lag_rueckkehrPflege ⟨2027, 3, 1⟩ true false false = some ⟨2027, 3, 15⟩ ∧ lag_rueckkehrPflege ⟨2027, 3, 1⟩ false false false = none ∧
    lag_nachweisRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 8⟩ = .ja ∧ lag_nachweisRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 9⟩ = .nein ∧
    lag_nachweisRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 2, 28⟩ = .ja ∧
    lag_ablehnungBegruenden ⟨2023, 11, 1⟩ true = some true ∧ lag_ablehnungBegruenden ⟨2023, 10, 31⟩ true = none := by decide +kernel

/-! ### § 64: Anfechtung und Ersatzanspruch -/

/-- Anlass der Kündigung nach § 64 Abs 1 Satz 1. -/
inductive Grund where
  /-- Verlangen eines Dienstscheins (§ 6). -/
  | dienstschein
  /-- Zulässige Mehrfachbeschäftigung (§ 5 Abs 2 und 3). -/
  | mehrfachbeschaeftigung
  /-- Ablehnung einer Vereinbarung nach § 12 Abs 3 und 4. -/
  | ablehnung12
  /-- Maßnahme nach §§ 57, 58, 60. -/
  | massnahme57bis60
  /-- Herabsetzung nach § 61 Abs 1 Z 1 (50. Lebensjahr). -/
  | alter61
  /-- § 61 Abs 1 Z 2 (Betreuung). -/
  | betreuung61
  /-- §§ 62 und 63. -/
  | pflege
  | anderer
  deriving DecidableEq, Repr

/-- § 64 Abs 1 Satz 1: Kann die Kündigung angefochten werden? Bei den neuen Gründen (Dienstschein, Mehrfachbeschäftigung, § 12) erst für Kündigungen ab 28. 3. 2024.
    @key p64/abs1/satz1 -/
def lag_anfechtbar (kuendigung : Datum) : Grund → Wertung
  | .anderer => .nein
  | .dienstschein | .mehrfachbeschaeftigung | .ablehnung12 => if Datum.lt kuendigung ⟨2024, 3, 28⟩ then .offen else .ja
  | _ => .ja

/-- § 64 Abs 1 Satz 3: Schriftliche Begründung auf Verlangen nur bei §§ 5 Abs 2 und 3, 6, 12 Abs 3 und 4, 61 Abs 1 Z 2, 62, 63; vor dem 1. 11. 2023 `offen`. Bei den anderen Maßnahmen und Gründen nennt Satz 3 keine Pflicht.
    @key p64/abs1/satz3 -/
def lag_begruendungspflichtKuendigung (kuendigung : Datum) : Grund → Wertung
  | .massnahme57bis60 | .alter61 | .anderer => .nein
  | g => if Datum.lt kuendigung ⟨2023, 11, 1⟩ then .offen
    else if (g == .dienstschein || g == .mehrfachbeschaeftigung || g == .ablehnung12) && Datum.lt kuendigung ⟨2024, 3, 28⟩ then .offen
    else .ja

/-- § 64 Abs 1 Satz 4 und 5: fünf Kalendertage zum Verlangen und fünf zum Ausstellen.
    @key p64/abs1/satz4, p64/abs1/satz5 -/
def lag_begruendungFrist (ereignis handlung : Datum) : Wertung := lag_begruendungFristgerecht ereignis handlung

/-- § 64 Abs 2: Wer die Kündigung gegen sich gelten lässt, hat den Ersatzanspruch nach § 110 Abs 1 und 2, berechnet vom ungeschmälerten Entgelt.
    @key p64/abs2/satz1, p64/abs2/satz2 -/
def lag_ersatzBeiGeltenlassen (ungeschmaelert : Nat) (gegenSichGelten anfechtbarerGrund : Bool) : Option Nat :=
  if gegenSichGelten && anfechtbarerGrund then some ungeschmaelert else none

theorem lag_anfechtung_beispiele :
    lag_anfechtbar ⟨2024, 3, 28⟩ .dienstschein = .ja ∧ lag_anfechtbar ⟨2024, 3, 27⟩ .dienstschein = .offen ∧
    lag_anfechtbar ⟨2022, 1, 1⟩ .pflege = .ja ∧ lag_anfechtbar ⟨2027, 1, 1⟩ .anderer = .nein ∧
    lag_begruendungspflichtKuendigung ⟨2027, 1, 1⟩ .pflege = .ja ∧ lag_begruendungspflichtKuendigung ⟨2027, 1, 1⟩ .massnahme57bis60 = .nein ∧
    lag_begruendungspflichtKuendigung ⟨2027, 1, 1⟩ .alter61 = .nein ∧ lag_begruendungspflichtKuendigung ⟨2023, 10, 31⟩ .pflege = .offen ∧
    lag_begruendungspflichtKuendigung ⟨2023, 11, 1⟩ .dienstschein = .offen ∧ lag_begruendungspflichtKuendigung ⟨2024, 3, 28⟩ .dienstschein = .ja ∧
    lag_begruendungFrist ⟨2027, 6, 2⟩ ⟨2027, 6, 7⟩ = .ja ∧ lag_ersatzBeiGeltenlassen 3000 true true = some 3000 ∧
    lag_ersatzBeiGeltenlassen 3000 false true = none ∧ lag_ersatzBeiGeltenlassen 3000 true false = none := by decide +kernel

/-! ### §§ 65, 66: Sterbebegleitung und schwersterkrankte Kinder -/

/-- § 65 Abs 1 Satz 1 und 2, § 66 Satz 2: zuerst drei, insgesamt sechs Monate; bei schwersterkrankten Kindern fünf und neun. `kind`: Begleitung eines Kindes nach § 66.
    @key p65/abs1/satz1, p65/abs1/satz2, p66/t1/satz2 -/
def lag_hospizDauerZulaessig (kind verlaengerung : Bool) (monate gesamt : Nat) (beginn : Datum) : Option Bool :=
  if kind && Datum.lt beginn ⟨2023, 11, 1⟩ then none
  else
    let (erst, max) := AustrianLawLean.AVRAG.Familienhospiz14a.hoechstdauer kind
    some (if verlaengerung then decide (gesamt ≤ max) else decide (monate ≤ erst))

/-- § 66 Satz 3: Nach voller Ausschöpfung höchstens zweimal erneut je bis neun Monate, bei weiterer medizinisch notwendiger Therapie.
    @key p66/t1/satz3 -/
def lag_hospizErneut (ausgeschoepft : Bool) (bisherErneut : Nat) (weitereTherapie : Wertung) (beginn : Datum) : Wertung :=
  if Datum.lt beginn ⟨2023, 11, 1⟩ then .offen
  else AustrianLawLean.AVRAG.Familienhospiz14a.erneutMoeglich ausgeschoepft bisherErneut weitereTherapie

/-- § 65 Abs 4: Frühester Beginn in Arbeitstagen nach Zugang (5, Verlängerung 10); klagt der Betrieb rechtzeitig, darf die Maßnahme bis zur Entscheidung trotzdem beginnen, außer das Gericht untersagt sie mit einstweiliger Verfügung (Abs 5 Satz 3, `lag_hospizVorlaeufig`). Erster Teil: Darf die Person jetzt beginnen?
    @key p65/abs4/satz1, p65/abs4/satz2 -/
def lag_hospizBeginn (verlaengerung : Bool) (arbeitstageSeitZugang : Nat) (klageBetrieb einstweiligUntersagt : Bool) : Bool × Nat :=
  let n := AustrianLawLean.AVRAG.Familienhospiz14a.arbeitstage verlaengerung
  (decide (n ≤ arbeitstageSeitZugang) && (!klageBetrieb || AustrianLawLean.AVRAG.Familienhospiz14a.vorlaeufigZulaessig einstweiligUntersagt), n)

/-- § 65 Abs 5 Satz 3: Bis zur Entscheidung darf die Maßnahme genommen werden, außer das Gericht untersagt sie mit einstweiliger Verfügung.
    @key p65/abs5/satz3 -/
def lag_hospizVorlaeufig (einstweiligUntersagt : Bool) : Bool := AustrianLawLean.AVRAG.Familienhospiz14a.vorlaeufigZulaessig einstweiligUntersagt

/-- § 65 Abs 6: Nach Wegfall der Sterbebegleitung: Rückkehr zwei Wochen danach auf Verlangen der Person; der Betrieb kann sie verlangen, außer berechtigte Interessen stehen entgegen.
    @key p65/abs6/satz1, p65/abs6/satz2 -/
def lag_hospizRueckkehr (wegfall : Datum) (verlangtDurchBetrieb : Bool) (interessenEntgegen : Wertung) : Datum × Wertung :=
  (wegfall.plusTage 14, if verlangtDurchBetrieb then Wertung.nicht interessenEntgegen else .ja)

/-- § 65 Abs 7: Urlaub im Arbeitsjahr mit Freistellung: um deren Dauer verkürztes Jahr, Werktage aufgerundet.
    @key p65/abs7/satz1, p65/abs7/satz2 -/
def lag_urlaubFreistellung (ausmass tage jahresTage verbraucht : Nat) : Option Nat :=
  AustrianLawLean.LAG.Elternkarenz.lag_urlaubWerktage ausmass tage jahresTage verbraucht

/-- § 65 Abs 8 Satz 1 und 2: Sonderzahlungen als Bruch: Teil des Kalenderjahres ohne Freistellung, höher, wenn eine günstigere Regelung mehr gibt.
    @key p65/abs8/satz1 -/
def lag_sonderzahlungenFreistellung (voll tage jahresTage guenstiger : Nat) : Option (Nat × Nat) :=
  AustrianLawLean.MSchG.AdoptionKarenzRechte15c.sonstigeBezuege voll tage jahresTage guenstiger

/-- § 65 Abs 9: Endet das Verhältnis während der Maßnahme, zählt für die Abfertigung die frühere Arbeitszeit, bei Freistellung für die Ersatzleistung das Entgelt des letzten Monats davor.
    @key p65/abs9/satz1, p65/abs9/satz2 -/
def lag_hospizBasis (fruehereArbeitszeitEntgelt aktuell monatVorAntritt : Nat) (abfertigung freistellung : Bool) : Nat :=
  if abfertigung then fruehereArbeitszeitEntgelt else if freistellung then monatVorAntritt else aktuell

theorem lag_hospiz_beispiele :
    lag_hospizDauerZulaessig true false 3 0 ⟨2023, 10, 31⟩ = none ∧ lag_hospizDauerZulaessig true false 3 0 ⟨2023, 11, 1⟩ = some true ∧
    lag_hospizDauerZulaessig false false 3 0 ⟨2020, 1, 1⟩ = some true ∧ lag_hospizErneut true 1 .ja ⟨2023, 10, 31⟩ = .offen ∧
    lag_hospizDauerZulaessig false false 3 0 ⟨2027, 1, 1⟩ = some true ∧ lag_hospizDauerZulaessig false false 4 0 ⟨2027, 1, 1⟩ = some false ∧
    lag_hospizDauerZulaessig false true 0 6 ⟨2027, 1, 1⟩ = some true ∧ lag_hospizDauerZulaessig false true 0 7 ⟨2027, 1, 1⟩ = some false ∧
    lag_hospizDauerZulaessig true false 5 0 ⟨2027, 1, 1⟩ = some true ∧ lag_hospizDauerZulaessig true false 6 0 ⟨2027, 1, 1⟩ = some false ∧
    lag_hospizDauerZulaessig true true 0 9 ⟨2027, 1, 1⟩ = some true ∧ lag_hospizDauerZulaessig true true 0 10 ⟨2027, 1, 1⟩ = some false ∧
    lag_hospizErneut true 1 .ja ⟨2027, 1, 1⟩ = .ja ∧ lag_hospizErneut true 2 .ja ⟨2027, 1, 1⟩ = .nein ∧ lag_hospizErneut false 0 .ja ⟨2027, 1, 1⟩ = .nein ∧
    lag_hospizBeginn false 5 false false = (true, 5) ∧ lag_hospizBeginn false 4 false false = (false, 5) ∧
    lag_hospizBeginn true 10 false false = (true, 10) ∧ lag_hospizBeginn true 10 true false = (true, 10) ∧
    lag_hospizBeginn true 10 true true = (false, 10) ∧ lag_hospizBeginn true 9 true false = (false, 10) ∧
    lag_hospizVorlaeufig false = true ∧ lag_hospizVorlaeufig true = false ∧
    lag_hospizRueckkehr ⟨2027, 3, 1⟩ false .offen = (⟨2027, 3, 15⟩, .ja) ∧ lag_hospizRueckkehr ⟨2027, 3, 1⟩ true .ja = (⟨2027, 3, 15⟩, .nein) ∧
    lag_urlaubFreistellung 30 182 365 0 = some 16 ∧ lag_sonderzahlungenFreistellung 365000 182 365 0 = some (365000 * 183, 365) ∧
    lag_hospizBasis 3000 1500 2900 true true = 3000 ∧ lag_hospizBasis 3000 1500 2900 false true = 2900 ∧
    lag_hospizBasis 3000 1500 2900 false false = 1500 := by decide +kernel

/-! ### § 66a: Begleitung eines Kindes bei stationärer Rehabilitation -/

/-- § 66a Abs 1: Anspruch auf Freistellung für höchstens vier Wochen im Kalenderjahr, Kind unter 14 mit bewilligtem stationärem Aufenthalt. `none`: vor dem 28. 3. 2024 (ältere Fassung).
    @key p66a/abs1 -/
def lag_rehaAnspruch (tag : Datum) (alter : Nat) (bewilligt : Bool) (schonWochen wochen : Nat) : Option Bool :=
  if Datum.lt tag ⟨2024, 3, 28⟩ then none
  else some (AustrianLawLean.AVRAG.Familienhospiz14a.rehaAnspruch alter bewilligt && decide (schonWochen + wochen ≤ 4))

/-- § 66a Abs 2 Satz 1 bis 3: Gleichzeitig nur, wenn therapeutisch notwendig (dann zusammen höchstens vier Wochen); geteilt mindestens eine Woche je Teil. Jede Person höchstens vier Wochen (Abs 1); kommen zwei nacheinander zusammen auf mehr als vier, ist das `offen`: Die gemeinsame Grenze nennt Satz 2 nur für die gleichzeitige Freistellung.
    @key p66a/abs2/satz1, p66a/abs2/satz3 -/
def lag_rehaWochen (beideZugleich : Bool) (notwendig : Wertung) (wochen gesamt : Nat) : Wertung :=
  Wertung.und (AustrianLawLean.AVRAG.Familienhospiz14a.gleichzeitigZulaessig beideZugleich notwendig)
    (if wochen < 1 ∨ 4 < wochen then .nein else if gesamt ≤ 4 then .ja else if beideZugleich then .nein else .offen)

/-- § 66a Abs 2 Satz 4: Für denselben Anlass keine Freistellung nach § 28.
    @key p66a/abs2/satz4 -/
def lag_pflegefreistellungZulaessig (selberAnlass : Bool) : Wertung := if selberAnlass then .nein else .offen

/-- § 66a Abs 3: Bewilligung spätestens eine Woche nach Zugang vorlegen, mit Beginn und Dauer.
    @key p66a/abs3 -/
def lag_rehaVorlage (zugang am : Datum) : Wertung :=
  if Datum.lt am zugang then .ja else AustrianLawLean.LAG.Elternkarenz.bisZum (zugang.plusTage 7) am

theorem lag_reha_beispiele :
    lag_rehaAnspruch ⟨2027, 1, 1⟩ 13 true 0 4 = some true ∧ lag_rehaAnspruch ⟨2027, 1, 1⟩ 14 true 0 4 = some false ∧
    lag_rehaAnspruch ⟨2027, 1, 1⟩ 13 false 0 1 = some false ∧ lag_rehaAnspruch ⟨2027, 1, 1⟩ 13 true 1 4 = some false ∧
    lag_rehaAnspruch ⟨2024, 3, 27⟩ 13 true 0 1 = none ∧ lag_rehaAnspruch ⟨2024, 3, 28⟩ 13 true 0 1 = some true ∧
    lag_rehaWochen true .ja 2 4 = .ja ∧ lag_rehaWochen true .nein 2 4 = .nein ∧ lag_rehaWochen false .nein 1 4 = .ja ∧
    lag_rehaWochen false .ja 0 4 = .nein ∧ lag_rehaWochen false .ja 1 5 = .offen ∧ lag_rehaWochen true .ja 1 5 = .nein ∧
    lag_rehaWochen false .ja 4 4 = .ja ∧ lag_rehaWochen false .ja 5 5 = .nein ∧ lag_rehaWochen false .ja 4 8 = .offen ∧ lag_pflegefreistellungZulaessig true = .nein ∧
    lag_pflegefreistellungZulaessig false = .offen ∧ lag_rehaVorlage ⟨2027, 3, 1⟩ ⟨2027, 3, 8⟩ = .ja ∧
    lag_rehaVorlage ⟨2027, 3, 1⟩ ⟨2027, 3, 9⟩ = .nein ∧ lag_rehaVorlage ⟨2027, 3, 1⟩ ⟨2027, 2, 27⟩ = .ja := by decide +kernel

/-! ### §§ 67, 67a, 68: Schutz, Verfall, Rehabilitationsgeld -/

/-- § 67 Abs 1: Ab Bekanntgabe bis vier Wochen nach Ende der Maßnahme keine rechtswirksame Kündigung oder Entlassung ohne vorherige Zustimmung des Gerichts. `ende`: letzter Tag, `none`: noch offen. Vor dem 1. 11. 2023 `offen`.
    @key p67/abs1/satz1, p67/abs1/satz2 -/
def lag_hospizSchutz (bekanntgabe : Datum) (ende : Option Datum) (tag : Datum) (zugestimmt : Wertung) : Wertung :=
  if Datum.lt tag ⟨2023, 11, 1⟩ then .offen
  else AustrianLawLean.AVRAG.Sterbebegleitung15a.unwirksam15a (AustrianLawLean.AVRAG.Sterbebegleitung15a.schutz15a bekanntgabe ende tag) zugestimmt

/-- Befund (§ 67): Schutz ab Bekanntgabe bis vier Wochen nach dem Ende, außer das Gericht hat vorher zugestimmt. -/
theorem lag_schutz_hospiz :
    lag_hospizSchutz ⟨2027, 1, 10⟩ (some ⟨2027, 3, 31⟩) ⟨2027, 4, 28⟩ .nein = .ja ∧
    lag_hospizSchutz ⟨2027, 1, 10⟩ (some ⟨2027, 3, 31⟩) ⟨2027, 4, 29⟩ .nein = .nein ∧
    lag_hospizSchutz ⟨2027, 1, 10⟩ none ⟨2027, 1, 9⟩ .nein = .nein ∧ lag_hospizSchutz ⟨2027, 1, 10⟩ none ⟨2027, 5, 1⟩ .nein = .ja ∧
    lag_hospizSchutz ⟨2027, 1, 10⟩ none ⟨2027, 5, 1⟩ .ja = .nein ∧ lag_hospizSchutz ⟨2023, 1, 1⟩ none ⟨2023, 10, 31⟩ .nein = .offen := by
  decide +kernel

/-- § 67a: Laufende Verfalls- und Verjährungsfristen für schon erworbene Ansprüche sind während einer Freistellung nach §§ 62, 65, 66 gehemmt bis zwei Wochen nach ihrem Ende. `none`: Beginn vor dem 1. 11. 2023.
    @key p67a/t1 -/
def lag_verfallEndePflege (ablauf beginn ende : Datum) (erworben : Bool) : Option Ende :=
  if Datum.lt beginn ⟨2023, 11, 1⟩ then none else some (AustrianLawLean.Grundlagen.Ablaufhemmung.ende ablauf erworben beginn ende)

/-- § 68 Abs 1: Ruhen die Hauptpflichten? Bei Invalidität nach § 367 Abs 4 ASVG für die Dauer des Rehabilitations- oder Umschulungsgeldes, außer die Person wird für arbeitsfähig erklärt.
    @key p68/abs1 -/
def lag_hauptpflichtenRuhen (invaliditaetFestgestellt bezugGeld arbeitsfaehigErklaert : Bool) : Bool :=
  invaliditaetFestgestellt && bezugGeld && !arbeitsfaehigErklaert

/-- § 68 Abs 2: Während des Bezugs gilt § 43 Abs 1 (ohne den vorletzten Satz, die Anrechnung für Dienstzeiten) und Abs 2 sinngemäß: Sonderzahlungen aliquot, Urlaub verkürzt.
    @key p68/abs2 -/
def lag_rehaGeldUrlaub (bezugsTage jahresTage ausmass verbraucht : Nat) (arbeitsfaehigErklaert : Bool) : Option Nat :=
  if arbeitsfaehigErklaert then none else AustrianLawLean.LAG.Elternkarenz.lag_urlaubWerktage ausmass bezugsTage jahresTage verbraucht

theorem lag_verfall_rehageld :
    lag_verfallEndePflege ⟨2026, 6, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 8, 31⟩ true = some (.am (Datum.toTag ⟨2026, 9, 14⟩)) ∧
    lag_verfallEndePflege ⟨2026, 6, 1⟩ ⟨2023, 10, 31⟩ ⟨2026, 8, 31⟩ true = none ∧
    lag_verfallEndePflege ⟨2026, 6, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 8, 31⟩ false = some (.am (Datum.toTag ⟨2026, 6, 1⟩)) ∧
    lag_hauptpflichtenRuhen true true false = true ∧ lag_hauptpflichtenRuhen false true false = false ∧
    lag_hauptpflichtenRuhen true false false = false ∧ lag_hauptpflichtenRuhen true true true = false ∧
    lag_rehaGeldUrlaub 182 365 30 0 false = some 16 ∧ lag_rehaGeldUrlaub 182 365 30 0 true = none := by decide +kernel

/-- Stichtage und Ränder: 1. November 2023 und 28. März 2024, Nachweis am Tag des Verlangens, Karfreitag bleibt offen. -/
theorem lag_pflege_stichtage :
    lag_rechtsanspruchPflege 6 12 1 true .geradeLinie = .ja ∧ lag_rechtsanspruchPflege 6 12 1 false .geradeLinie = .nein ∧
    lag_nachweisRechtzeitig ⟨2027, 6, 1⟩ ⟨2027, 6, 1⟩ = .ja ∧ lag_nachweisRechtzeitig ⟨2027, 6, 1⟩ ⟨2027, 6, 8⟩ = .ja ∧
    lag_nachweisRechtzeitig ⟨2027, 6, 1⟩ ⟨2027, 6, 9⟩ = .nein ∧
    lag_wechselZulaessig true false = true ∧ lag_wechselZulaessig false true = true ∧ lag_wechselZulaessig true true = false ∧
    lag_begruendungspflichtKuendigung ⟨2023, 11, 1⟩ .betreuung61 = .ja ∧
    lag_begruendungspflichtKuendigung ⟨2023, 10, 31⟩ .betreuung61 = .offen ∧
    lag_begruendungspflichtKuendigung ⟨2024, 3, 27⟩ .dienstschein = .offen ∧
    lag_begruendungspflichtKuendigung ⟨2024, 3, 27⟩ .mehrfachbeschaeftigung = .offen ∧
    lag_begruendungspflichtKuendigung ⟨2024, 3, 27⟩ .ablehnung12 = .offen ∧
    lag_begruendungspflichtKuendigung ⟨2024, 3, 28⟩ .dienstschein = .ja ∧
    lag_begruendungspflichtKuendigung ⟨2024, 3, 28⟩ .mehrfachbeschaeftigung = .ja ∧
    lag_begruendungspflichtKuendigung ⟨2024, 3, 28⟩ .ablehnung12 = .ja ∧
    lag_begruendungspflichtKuendigung ⟨2024, 3, 27⟩ .betreuung61 = .ja ∧
    lag_hospizErneut true 1 .ja ⟨2023, 11, 1⟩ = .ja ∧ lag_hospizErneut true 1 .ja ⟨2023, 10, 31⟩ = .offen ∧
    lag_rehaVorlage ⟨2027, 6, 1⟩ ⟨2027, 6, 1⟩ = .ja ∧ lag_rehaVorlage ⟨2027, 6, 1⟩ ⟨2027, 6, 8⟩ = .ja ∧
    lag_rehaVorlage ⟨2027, 6, 1⟩ ⟨2027, 6, 9⟩ = .nein ∧
    lag_hospizSchutz ⟨2023, 10, 1⟩ none ⟨2023, 11, 1⟩ .nein ≠ .offen ∧ lag_hospizSchutz ⟨2023, 10, 1⟩ none ⟨2023, 10, 31⟩ .nein = .offen ∧
    (lag_verfallEndePflege ⟨2027, 12, 31⟩ ⟨2023, 11, 1⟩ ⟨2023, 12, 1⟩ true).isSome = true ∧
    lag_verfallEndePflege ⟨2027, 12, 31⟩ ⟨2023, 10, 31⟩ ⟨2023, 12, 1⟩ true = none := by
  decide +kernel

end AustrianLawLean.LAG.Pflege

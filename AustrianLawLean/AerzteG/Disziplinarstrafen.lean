import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Ärztegesetz 1998: einstweilige Maßnahme und Disziplinarstrafen (§§ 138, 139)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Ärztegesetz 1998 (ÄrzteG 1998, Gesetzesnummer `10011138`):
§ 138 (`NOR40190751`), § 139 (`NOR40022958`).

Wann der Disziplinarrat die Berufsausübung vorläufig untersagt (§ 138), welche Strafen es gibt, wie hoch sie sein dürfen,
wann sie bedingt nachgesehen werden und was nach der Streichung gilt (§ 139).

Zitate:
* **§ 139 Abs 2 Satz 1 und 2** (Auszug): „… darf im Falle eines Disziplinarvergehens gemäß § 136 Abs. 2 höchstens auf die Zeit
  von drei Jahren verhängt werden. In den übrigen Fällen darf die Strafe gemäß Abs. 1 Z 3 höchstens für die Dauer eines
  Jahres, das erste Mal höchstens für die Dauer von drei Monaten verhängt werden.“
* **§ 139 Abs 5 Satz 1:** „Nach Verhängung der Disziplinarstrafe gemäß Abs. 1 Z 4 kann eine erneute Eintragung in die
  Ärzteliste erst erfolgen, wenn der ärztliche Beruf insgesamt drei Jahre nicht ausgeübt worden ist.“

## Rechtsprechung

Abgefragt am 2. Jänner 2027 unter ‚ÄrzteG 1998 §138, §139‘ und ‚ÄrzteG §138, §139‘; VwGH § 138 2 Treffer, § 139 16, VfGH § 138
keiner, § 139 1; Justiz keiner. Rechtssätze gelesen.
* **VwGH Ro 2014/09/0056** (2014-12-10): Bedingte Nachsicht nach § 139 Abs 3 braucht beide Annahmen (Spezial- und
  Generalprävention) und ist von der Strafhöhe zu trennen (`bedingtZulaessig`); Beurteilungen des Ehrenrats binden nicht.
* **VwGH Ra 2023/09/0148** (2023-12-12): dieselbe Trennung; ähnlich die Wiener Dienstordnung.
* **VwGH Ra 2015/09/0138** (2016-02-24): Die Veröffentlichung nach Abs 10 ist eine Nebenstrafe neben der Hauptstrafe
  (`veroeffentlichungZulaessig`, `hoechstensEineStrafe`).
* **VwGH Ra 2025/09/0061** (2026-05-28): Die Verletzung der Fortbildungspflicht ist nicht unbedeutend.
* **VwGH Ra 2021/09/0242** (2022-05-04), **Ro 2020/09/0009** (2020-10-12): Bestimmtheit des Spruchs und Grundlage der
  Entscheidung; Verfahrensfragen.
* Ohne Bezug zur Rechnung: VwGH Ro 2020/09/0007 (Vorarlberger Dienstrecht), Ra 2022/09/0139 (Rechtsschutzinteresse nach
  Außerkrafttreten); VfGH B811/11 (Werbung).

## Spannungen

### Das erste Mal

**Art:** Wortlaut. **Wortlaut:** § 139 Abs 2 Satz 2 begrenzt die befristete Untersagung „das erste Mal“ auf drei Monate, ohne zu
sagen, ob das die erste Untersagung überhaupt oder die erste befristete Untersagung für ein Vergehen außerhalb des § 136 Abs 2
ist.
**Modell:** `hoechstdauerMonate` fragt nach einer früheren befristeten Untersagung jeder Art und ist bei einer früheren nur
wegen § 136 Abs 2 offen.

### Verweis auf einen aufgehobenen Absatz

**Art:** Wortlaut. **Wortlaut:** § 139 Abs 5 Satz 2 verweist für die Verweigerung der neuen Eintragung auf „§ 27 Abs. 8“; § 27
Abs 7 und 8 sind durch BGBl. I Nr. 9/2016 aufgehoben.
**Modell:** `wiedereintragung` stützt die Verweigerung auf § 139 Abs 5 Satz 2 selbst. Die Vertrauenswürdigkeit ist außerdem ein
allgemeines Erfordernis (§ 4 Abs 2 Z 2); fehlt es, wird das mit Bescheid festgestellt (§ 27 Abs 10).

## Annahmen

* Angerechnet wird nach § 138 Abs 5 die Zeit der einstweiligen Maßnahme. Ob auch eine vorläufige Untersagung nach § 62 zählt, sagt
  der Satz („vorläufig untersagt war“) nicht ausdrücklich; die Tage sind Eingabe.
* Die drei Jahre des § 139 Abs 5 sind „insgesamt“ zu zählen, also auch mit Unterbrechungen; ihre Dauer ist Eingabe.
* Die Bewährungsfrist und ihre Verlängerung werden in Monaten gerechnet.
* Die Zeit ohne Berufsausübung zählt nicht zur Probezeit; ihre Dauer ist Eingabe.

## Nicht modelliert

* `@nicht-modelliert 10011138/p138/abs4: Zustellung des Beschlusses an Beschuldigten, Disziplinaranwalt und Kammern`
* `@nicht-modelliert 10011138/p139/abs7/satz1: Strafbemessung nach Verschulden, Nachteilen und Vermögen; Ermessen`
* `@nicht-modelliert 10011138/p139/abs7/satz2: sinngemäße Anwendung der §§ 32 bis 34 StGB`
* `@nicht-modelliert 10011138/p139/abs6/satz2: sinngemäße Anwendung der §§ 31 und 40 StGB (Zusatzstrafe)`
* `@nicht-modelliert 10011138/p139/abs9/satz2: sinngemäße Anwendung der §§ 49, 55 und 56 StGB`

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 138, 139 ÄrzteG (einstweilige Maßnahme, Strafarten, Höchstmaße, bedingte Nachsicht, Wiedereintragung) | `aerzteg_hoechstdauer_der_untersagung`, `aerzteg_verweis_nicht_bedingt`, `aerzteg_wiedereintragung_fruehestens_nach_drei_jahren`

set_option autoImplicit false

namespace AustrianLawLean.AerzteG.Disziplinarstrafen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Einstweilige Maßnahme (§ 138) -/

/-- @key 10011138/p138/abs1
    § 138 Abs 1: Die Berufsausübung darf bis zum rechtskräftigen Abschluss untersagt werden, wenn das wegen zu besorgender
    schwerer Nachteile (besonders für Patienten oder das Ansehen) erforderlich ist und nicht schon nach § 62 vorläufig
    untersagt wurde. -/
def massnahmeZulaessig (erforderlich : Wertung) (nach62Untersagt : Bool) : Wertung :=
  if nach62Untersagt then .nein else erforderlich

/-- @key 10011138/p138/abs2/satz1, 10011138/p138/abs2/satz2
    § 138 Abs 2: Vor dem Beschluss muss Gelegenheit zur Stellungnahme gewesen sein; bei Gefahr im Verzug nicht, dann
    unverzüglich nachher. -/
def gehoerGewahrt (vorherGehoert gefahrImVerzug nachherUnverzueglich : Bool) : Bool :=
  vorherGehoert || (gefahrImVerzug && nachherUnverzueglich)

/-- @key 10011138/p138/abs3/satz1
    § 138 Abs 3 Satz 1: Aufzuheben ist die Maßnahme, wenn die Voraussetzungen nicht oder nicht mehr vorliegen oder sich die
    Umstände wesentlich geändert haben. -/
def aufzuheben (voraussetzungenFehlen umstaendeWesentlichGeaendert : Wertung) : Wertung :=
  voraussetzungenFehlen.oder umstaendeWesentlichGeaendert

/-- @key 10011138/p138/abs3/satz2, 10011138/p138/abs7, 10011138/p138/abs6
    § 138 Abs 3 Satz 2, Abs 6 und 7: Mit der rechtskräftigen Beendigung tritt die Maßnahme außer Kraft, außer im Fall des § 188:
    dann wirkt sie, bis das Erkenntnis vollzogen werden darf. Eine Beschwerde gegen die Maßnahme ändert daran nichts. -/
def massnahmeWirkt (_beschwerdeErhoben rechtskraeftigBeendet fall188 vollzugErlaubt aufzuhebenSchon : Bool) : Bool :=
  !aufzuhebenSchon && (!rechtskraeftigBeendet || (fall188 && !vollzugErlaubt))

/-- Eine Beschwerde gegen die einstweilige Maßnahme schiebt sie nicht auf. -/
theorem aerzteg_massnahme_trotz_beschwerde (r f v a : Bool) : massnahmeWirkt true r f v a = massnahmeWirkt false r f v a := rfl

/-- @key 10011138/p138/abs5/satz1, 10011138/p138/abs5/satz2
    § 138 Abs 5: Die Zeit der vorläufigen Untersagung wird auf die Untersagungsstrafe angerechnet; bei anderen Strafen wird
    sie nur berücksichtigt. Verbleibende Tage der Untersagung. -/
def verbleibendeUntersagungsTage (strafeTage vorlaeufigTage : Nat) : Nat := strafeTage - vorlaeufigTage

/-! ## Strafarten und Höchstmaß (§ 139 Abs 1 und 2) -/

/-- @key 10011138/p139/abs1/satz1, 10011138/p139/abs1/z1, 10011138/p139/abs1/z2, 10011138/p139/abs1/z3, 10011138/p139/abs1/z4
    § 139 Abs 1: die vier Disziplinarstrafen. -/
inductive Strafe where
  /-- Schriftlicher Verweis. -/
  | verweis
  /-- Geldstrafe in Cent. -/
  | geldstrafe (cent : Nat)
  /-- Befristete Untersagung der Berufsausübung in Monaten. -/
  | untersagung (monate : Nat)
  /-- Streichung aus der Ärzteliste. -/
  | streichung
  deriving DecidableEq, Repr

/-- @key 10011138/p139/abs2/satz1, 10011138/p139/abs2/satz2
    § 139 Abs 2: Höchstdauer der befristeten Untersagung in Monaten: drei Jahre bei § 136 Abs 2, sonst ein Jahr, das erste Mal
    drei Monate. `fruehereUntersagung`: `ja` bei früherer Untersagung wegen eines Vergehens außerhalb des § 136 Abs 2,
    `nein` ohne frühere, `offen` bei früherer nur wegen § 136 Abs 2 oder unbekannt. -/
def hoechstdauerMonate (vergehenAbs2 : Bool) (fruehereUntersagung : Wertung) : Option Nat :=
  if vergehenAbs2 then some 36
  else match fruehereUntersagung with
    | .ja => some 12
    | .nein => some 3
    | .offen => none

/-- Ist die Strafe nach Art und Höhe zulässig? -/
def strafeZulaessig (s : Strafe) (vergehenAbs2 : Bool) (fruehereUntersagung : Wertung) : Wertung :=
  match s with
  | .verweis | .streichung => .ja
  | .geldstrafe c => Wertung.ofBool (0 < c && c ≤ 3634000)
  | .untersagung m =>
    match hoechstdauerMonate vergehenAbs2 fruehereUntersagung with
    | some h => Wertung.ofBool (0 < m && m ≤ h)
    | none => if m = 0 then .nein else if m ≤ 3 then .ja else if 12 < m then .nein else .offen

/-- Wo die befristete Untersagung wirkt. -/
inductive Taetigkeit where
  /-- Ärztliche Tätigkeit im Inland außerhalb eines Dienstverhältnisses mit eigenem Disziplinarrecht. -/
  | inlandSonst
  /-- Dienstpflichten bei einer Gebietskörperschaft oder Körperschaft mit eigenem Disziplinarrecht. -/
  | dienstpflicht
  /-- Ärztliche Tätigkeit im Ausland. -/
  | ausland
  deriving DecidableEq, Repr

/-- @key 10011138/p139/abs2/satz3
    § 139 Abs 2 Satz 3: Die Untersagung gilt für die Berufsausübung im Inland ausgenommen Dienstpflichten. -/
def untersagungErfasst : Taetigkeit → Bool
  | .inlandSonst => true
  | .dienstpflicht | .ausland => false

/-! ## Bedingte Nachsicht (§ 139 Abs 3, 8, 9) -/

/-- @key 10011138/p139/abs3
    § 139 Abs 3: Geldstrafe, Untersagung und Streichung können bedingt mit ein bis drei Jahren Bewährung verhängt werden, wenn
    die Androhung genügt und der Vollzug nicht wegen anderer Ärzte nötig ist; der Verweis nicht. -/
def bedingtZulaessig (s : Strafe) (bewaehrungMonate : Nat) (androhungGenuegt vollzugWegenAndererNoetig : Wertung) : Wertung :=
  match s with
  | .verweis => .nein
  | _ => (Wertung.ofBool (12 ≤ bewaehrungMonate && bewaehrungMonate ≤ 36)).und
      (androhungGenuegt.und vollzugWegenAndererNoetig.nicht)

/-- Was bei einem Rückfall in der Probezeit zu geschehen hat. -/
inductive Rueckfall where
  /-- Widerruf oder Verlängerung der Probezeit bis höchstens fünf Jahre. -/
  | widerrufOderVerlaengern
  /-- Nur der Widerruf bleibt, weil eine Verlängerung ausgeschlossen ist. -/
  | widerruf
  /-- Keine Folge nach § 139 Abs 8. -/
  | keine
  deriving DecidableEq, Repr

/-- @key 10011138/p139/abs8/satz1
    § 139 Abs 8 Satz 1: Wird der Arzt nach bedingter Nachsicht wegen eines neuerlichen, innerhalb der Probezeit begangenen
    Vergehens schuldig erkannt (`neuesVergehenInProbezeit`), ist die Nachsicht zu widerrufen oder,
    wenn das genügt, die Probezeit bis auf höchstens fünf Jahre zu verlängern. -/
def rueckfallFolge (neuesVergehenInProbezeit : Bool) (bisherigeMonate : Nat) : Rueckfall :=
  if !neuesVergehenInProbezeit then .keine
  else if bisherigeMonate < 60 then .widerrufOderVerlaengern else .widerruf

/-- @key 10011138/p139/abs8/satz1
    Darf die Probezeit auf diese Länge verlängert werden? -/
def verlaengerungZulaessig (bisherigeMonate neueMonate : Nat) : Bool := bisherigeMonate < neueMonate && neueMonate ≤ 60

/-- @key 10011138/p139/abs8/satz2
    § 139 Abs 8 Satz 2: Die Entscheidung darüber nach Anhörung, im neuen Erkenntnis oder in gesondertem Beschluss. -/
def entscheidungUeberNachsichtZulaessig (angehoert imNeuenErkenntnisOderBeschluss : Bool) : Bool :=
  angehoert && imNeuenErkenntnisOderBeschluss

/-- @key 10011138/p139/abs9/satz1, 10011138/p139/abs9/satz3
    § 139 Abs 9: Ohne Widerruf ist die Strafe mit Ablauf der Probezeit endgültig nachgesehen; Zeiten ohne Berufsausübung
    zählen nicht mit. `monateVergangen` seit Beginn der Probezeit. -/
def endgueltigNachgesehen (monateVergangen monateOhneBeruf probezeitMonate : Nat) (widerrufen : Bool) : Bool :=
  !widerrufen && probezeitMonate + monateOhneBeruf ≤ monateVergangen

/-! ## Streichung, Wiedereintragung, mehrere Vergehen, Veröffentlichung (§ 139 Abs 4, 5, 6, 10) -/

/-- @key 10011138/p139/abs4
    § 139 Abs 4: Wer den Beruf trotz befristeter Untersagung ausübt, ist „insbesondere“ zu streichen, sofern nicht nach den
    Umständen eine geringere Strafe genügt. -/
def streichungGeboten (trotzUntersagung : Bool) (geringereGenuegt : Wertung) : Wertung :=
  if !trotzUntersagung then .offen else geringereGenuegt.nicht

/-- Ob eine neue Eintragung nach der Streichung möglich ist. -/
inductive Eintragung where
  /-- Noch nicht. -/
  | nochNicht
  /-- Nach Ablauf der drei Jahre möglich; sie kann wegen mangelnder Vertrauenswürdigkeit verweigert werden. -/
  | moeglichAberVerweigerbar
  /-- § 139 Abs 5 steht nicht mehr entgegen; die allgemeinen Erfordernisse der Eintragung (§§ 4, 27) bleiben. -/
  | moeglich
  deriving DecidableEq, Repr

/-- @key 10011138/p139/abs5/satz1, 10011138/p139/abs5/satz2
    § 139 Abs 5: Erneute Eintragung erst, wenn der Beruf insgesamt drei Jahre nicht ausgeübt worden ist; wegen mangelnder
    Vertrauenswürdigkeit kann sie auch dann verweigert werden. -/
def wiedereintragung (monateOhneAusuebung : Nat) (vertrauenswuerdig : Wertung) : Eintragung :=
  if monateOhneAusuebung < 36 then .nochNicht
  else if vertrauenswuerdig = .ja then .moeglich else .moeglichAberVerweigerbar

/-- @key 10011138/p139/abs6/satz1
    § 139 Abs 6 Satz 1: Bei mehreren Vergehen wird, außer bei Veröffentlichung nach Abs 10, nur eine Strafe verhängt. -/
def hoechstensEineStrafe (anzahlStrafen : Nat) : Bool := anzahlStrafen ≤ 1

/-- @key 10011138/p139/abs10
    § 139 Abs 10: Liegt es im Interesse des Ansehens und der Berufspflichten, kann im Erkenntnis auf Veröffentlichung in den
    Mitteilungen der Kammer erkannt werden, in der Ärztezeitung nur zusätzlich. -/
def veroeffentlichungZulaessig (imInteresse : Wertung) (inMitteilungen inAerztezeitung : Bool) : Wertung :=
  if inAerztezeitung && !inMitteilungen then .nein else imInteresse

/-! ## Sätze und Beispiele -/

/-- Die Höchstdauer der Untersagung: drei Monate beim ersten Mal, ein Jahr danach, drei Jahre bei § 136 Abs 2. -/
theorem aerzteg_hoechstdauer_der_untersagung :
    strafeZulaessig (.untersagung 3) false .nein = .ja ∧ strafeZulaessig (.untersagung 4) false .nein = .nein ∧
    strafeZulaessig (.untersagung 12) false .ja = .ja ∧ strafeZulaessig (.untersagung 13) false .ja = .nein ∧
    strafeZulaessig (.untersagung 36) true .nein = .ja ∧ strafeZulaessig (.untersagung 37) true .nein = .nein := by decide

/-- Der Verweis kann nicht bedingt verhängt werden, die anderen Strafen schon. -/
theorem aerzteg_verweis_nicht_bedingt :
    bedingtZulaessig .verweis 12 .ja .nein = .nein ∧ bedingtZulaessig (.geldstrafe 100) 12 .ja .nein = .ja ∧
    bedingtZulaessig .streichung 36 .ja .nein = .ja ∧ bedingtZulaessig .streichung 37 .ja .nein = .nein ∧
    bedingtZulaessig (.untersagung 1) 11 .ja .nein = .nein := by decide

/-- Vor drei Jahren ohne Berufsausübung gibt es keine neue Eintragung, danach kann sie noch verweigert werden. -/
theorem aerzteg_wiedereintragung_fruehestens_nach_drei_jahren :
    wiedereintragung 35 .ja = .nochNicht ∧ wiedereintragung 36 .ja = .moeglich ∧
    wiedereintragung 36 .offen = .moeglichAberVerweigerbar ∧ wiedereintragung 36 .nein = .moeglichAberVerweigerbar := by decide

example : massnahmeZulaessig .ja false = .ja ∧ massnahmeZulaessig .ja true = .nein ∧ massnahmeZulaessig .offen false = .offen ∧
    massnahmeZulaessig .nein false = .nein := by decide
example : gehoerGewahrt true false false = true ∧ gehoerGewahrt false true true = true ∧ gehoerGewahrt false true false = false ∧
    gehoerGewahrt false false true = false := by decide
example : aufzuheben .ja .nein = .ja ∧ aufzuheben .nein .ja = .ja ∧ aufzuheben .nein .nein = .nein := by decide
example : massnahmeWirkt false false false false false = true ∧ massnahmeWirkt true true false false false = false ∧
    massnahmeWirkt false true true false false = true ∧ massnahmeWirkt false true true true false = false ∧
    massnahmeWirkt false false false false true = false := by decide
example : verbleibendeUntersagungsTage 90 30 = 60 ∧ verbleibendeUntersagungsTage 30 90 = 0 := by decide
example : strafeZulaessig (.geldstrafe 3634000) false .nein = .ja ∧ strafeZulaessig (.geldstrafe 3634001) true .ja = .nein ∧
    strafeZulaessig (.geldstrafe 0) false .nein = .nein ∧ strafeZulaessig (.geldstrafe 1) false .nein = .ja ∧
    strafeZulaessig .verweis false .offen = .ja ∧ strafeZulaessig .streichung false .offen = .ja := by decide
example : strafeZulaessig (.untersagung 0) false .ja = .nein ∧ strafeZulaessig (.untersagung 0) false .offen = .nein ∧
    strafeZulaessig (.untersagung 3) false .offen = .ja ∧ strafeZulaessig (.untersagung 6) false .offen = .offen ∧
    strafeZulaessig (.untersagung 13) false .offen = .nein := by decide
example : hoechstdauerMonate true .offen = some 36 ∧ hoechstdauerMonate false .offen = none := by decide
example : untersagungErfasst .inlandSonst = true ∧ untersagungErfasst .dienstpflicht = false ∧
    untersagungErfasst .ausland = false := by decide
example : bedingtZulaessig .streichung 12 .offen .nein = .offen ∧ bedingtZulaessig .streichung 12 .ja .ja = .nein := by decide
example : rueckfallFolge false 12 = .keine ∧ rueckfallFolge true 59 = .widerrufOderVerlaengern ∧
    rueckfallFolge true 60 = .widerruf ∧ verlaengerungZulaessig 12 60 = true ∧ verlaengerungZulaessig 12 61 = false ∧
    verlaengerungZulaessig 12 12 = false := by decide
example : entscheidungUeberNachsichtZulaessig true true = true ∧ entscheidungUeberNachsichtZulaessig false true = false := by
  decide
example : endgueltigNachgesehen 12 0 12 false = true ∧ endgueltigNachgesehen 11 0 12 false = false ∧
    endgueltigNachgesehen 13 2 12 false = false ∧ endgueltigNachgesehen 14 2 12 false = true ∧
    endgueltigNachgesehen 40 0 12 true = false := by decide
example : streichungGeboten true .nein = .ja ∧ streichungGeboten true .ja = .nein ∧ streichungGeboten true .offen = .offen ∧
    streichungGeboten false .nein = .offen := by decide
example : hoechstensEineStrafe 1 = true ∧ hoechstensEineStrafe 2 = false := by decide
example : veroeffentlichungZulaessig .ja true false = .ja ∧ veroeffentlichungZulaessig .ja true true = .ja ∧
    veroeffentlichungZulaessig .ja false true = .nein ∧ veroeffentlichungZulaessig .nein true false = .nein := by decide

example : strafeZulaessig (.untersagung 1) true .nein = .ja ∧ strafeZulaessig (.untersagung 4) false .offen = .offen ∧
    strafeZulaessig (.untersagung 12) false .offen = .offen ∧ strafeZulaessig (.untersagung 13) false .offen = .nein := by decide

end AustrianLawLean.AerzteG.Disziplinarstrafen

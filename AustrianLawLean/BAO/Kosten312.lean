import AustrianLawLean.BAO.Beweise166

/-!
# Kosten im Abgabenverfahren (§§ 312 bis 315 BAO)

Fassung: RIS, geltende Fassung am 26. Dezember 2026, CC BY 4.0, BAO (Gesetzesnummer `10003940`): § 312
(`NOR40145141`), § 313 (`NOR40145142`), § 313a (`NOR12057380`), § 314 (`NOR40034352`), § 315 (`NOR12056855`).

Zitate:
* **§ 312 BAO:** „Sofern sich aus diesem Bundesgesetz oder aus sonstigen gesetzlichen Vorschriften nicht anderes ergibt,
  sind die Kosten für die Tätigkeit der Abgabenbehörden und der Verwaltungsgerichte von Amts wegen zu tragen.“
* **§ 313 BAO:** „Die Parteien haben die ihnen im Abgabenverfahren und im Beschwerdeverfahren erwachsenden Kosten selbst
  zu bestreiten.“
* **§ 313a BAO:** „Ist eine Partei gehörlos oder hörbehindert, so ist erforderlichenfalls ein Dolmetscher beizustellen.“
  „§ 181 gilt sinngemäß; die Gebühr für die Mühewaltung richtet sich nach § 54 Gebührenanspruchsgesetz 1975.“
* **§ 314 BAO:** „Im Verbrauchsteuer- und Monopolverfahren besteht Kostenpflicht“ Z 1 „für alle Amtshandlungen, die auf
  Antrag zu einer vom Antragsteller gewünschten bestimmten Zeit vorgenommen werden;“ Z 2 „für besondere
  Überwachungsmaßnahmen im Sinn des § 155;“ Z 3 „für die zweite und jede weitere Alkoholfeststellung innerhalb eines
  Kalendermonats in derselben Verschlussbrennerei, wenn sie im Interesse des Inhabers der Brennerei vorgenommen wird;“
  Z 4 „für die Vergällung von Alkohol;“ Z 5 „für Sachverständigengutachten und für chemische oder technische
  Untersuchungen von Waren anläßlich der Prüfung von Anträgen auf Gewährung von Begünstigungen.“
* **§ 315 Abs 1 BAO:** „Soweit nach § 314 Kostenpflicht besteht oder in Verbrauchsteuervorschriften oder
  Monopolvorschriften die Auferlegung von Kosten vorgesehen ist, hat die Partei (§ 78) die der Abgabenbehörde
  erwachsenen Barauslagen zu ersetzen und für Amtshandlungen außerhalb des Amtes Kommissionsgebühren zu entrichten.“
  „Die Kommissionsgebühren sind in dem Ausmaß zu entrichten, in dem sie auf Grund der §§ 101 oder 102 des
  Zollrechts-Durchführungsgesetzes für Amtshandlungen außerhalb des Amtsplatzes zu leisten wären.“
* **§ 315 Abs 2 BAO:** „Für eine chemische oder technische Untersuchung (§ 314 Z 5), die von der Abgabenbehörde
  vorgenommen wurde, hat die Partei außer den im Abs. 1 angeführten Kosten eine Untersuchungsgebühr zu entrichten.“ „Zur
  Berechnung der Untersuchungsgebühr sind die nach § 101 Abs. 2 zweiter Satz des Zollrechts-Durchführungsgesetzes
  bestimmten Personalkostensätze heranzuziehen.“ „Teile einer Arbeitsstunde, die eine halbe Stunde übersteigen, gelten
  als volle Arbeitsstunde.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen (26. Dezember 2026, VwGH, Rechtssätze): „BAO §313“ (4 Treffer, die ersten drei gelesen), „BAO §315“ (2 Treffer,
beide gelesen; sie betreffen die alte Kontrollgebühr zur Weinsteuer und tragen nichts bei). §§ 312, 313a und 314: nicht
abgefragt.

* **ECLI:AT:VWGH:2018:RO2017160001.J02.1** (kein Kostenersatz, auch nicht bei Erfolg): »§ 313 BAO normiert unmissverständlich, dass im Beschwerdeverfahren erwachsende Kosten von den Parteien selbst zu bestreiten sind und schließt damit einen Kostenersatz einer "obsiegenden" Partei auch im Säumnisbeschwerdeverfahren aus.«
* **ECLI:AT:VWGH:2018:RO2017160001.J05** (Verfassungsrecht): Der VfGH teilte die Bedenken nicht (E 2578/2015-5 vom 22. September 2016), der VwGH auch nicht.

## Befunde

* **Kein Kostenersatz, auch wenn die Partei gewinnt (`kein_ersatz_bei_erfolg`):** Eigene Kosten trägt jede Partei
  selbst; § 313 knüpft nicht an den Ausgang an (VwGH Ro 2017/16/0001).
* **Unter einer halben Stunde sagt § 315 nichts (`halbe_stunde_offen`):** Genau 30 Minuten Rest gelten nach dem
  Wortlaut nicht als volle Stunde (‚übersteigen‘); wie der Rest dann zählt, bleibt offen.

**Annahmen:** ‚erforderlichenfalls‘ ist eine Wertung. Die Kommissionsgebühr und der Personalkostensatz sind Beträge des
Aufrufers; sie ergeben sich aus dem Zollrechts-Durchführungsgesetz und sind nicht modelliert.

## Nicht modelliert

Die Höhe der Kommissionsgebühren und Personalkostensätze, der Tarif des § 54 Gebührenanspruchsgesetz, Kostenpflichten
nach den Verbrauchsteuer- und Monopolgesetzen (Eingabe), die aufgehobene Z 6 des § 314 und § 315 Abs 3.

Keine Rechtsauskunft. Siehe README.
-/

-- @nicht-modelliert p314/z5/satz2: Anmerkung zur Aufhebung der Z 6
-- @nicht-modelliert p315/abs2/satz4: Anmerkung zur Aufhebung des Abs 3

-- Modultabelle: §§ 312 bis 315 BAO, VwGH Ro 2017/16/0001 | `kein_ersatz_bei_erfolg`, `kosten315_nur_bei_kostenpflicht`, `halbe_stunde_offen`

namespace AustrianLawLean.BAO.Kosten312

open AustrianLawLean.AVG.Fristen (Tag Datum Kalender kalender2026 tagNr)
open AustrianLawLean.BAO.Fristen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Wer Kosten trägt. -/
inductive Traeger where
  /-- Die Behörde oder das Verwaltungsgericht von Amts wegen. -/
  | amtswegig
  /-- Die Partei selbst. -/
  | partei
  deriving DecidableEq, Repr

/-- § 312: Kosten der Tätigkeit der Behörden und Gerichte; `none`, wenn sich aus einer Vorschrift anderes ergibt.
    @key p312/t1 -/
def kostenDerTaetigkeit (andereVorschrift : Bool) : Option Traeger :=
  if andereVorschrift then none else some .amtswegig

/-- § 313: Die eigenen Kosten im Abgaben- und Beschwerdeverfahren trägt die Partei; ein Ausgang des Verfahrens
    spielt dabei keine Rolle.
    @key p313/t1 -/
def kostenDerPartei : Traeger := .partei

/-- § 313a Satz 1: Ist einem gehörlosen oder hörbehinderten Beteiligten ein Dolmetscher beizustellen? Ist die Partei
    nicht gehörlos oder hörbehindert, sagt die Norm nichts.
    @key p313a/t1/satz1 -/
def dolmetscher (gehoerlosOderHoerbehindert : Bool) (erforderlich : Wertung) : Option Wertung :=
  if gehoerlosOderHoerbehindert then some erforderlich else none

/-- § 313a Satz 2: § 181 gilt sinngemäß, also die Zwei-Wochen-Frist für den Gebührenanspruch wie beim
    Sachverständigen (`BAO.Beweise166.gebuehrRechtzeitig`); die Gebühr für die Mühewaltung richtet sich nach § 54 GebAG
    (nicht modelliert).
    @key p313a/t1/satz2 -/
def dolmetschergebuehrRechtzeitig (k : Kalender) (gutachten : Option Datum) (entlassung : Datum)
    (e : Einbringung) : Rechtzeitig :=
  Beweise166.gebuehrRechtzeitig k gutachten entlassung e

/-! ## Verbrauchsteuer- und Monopolverfahren (§§ 314, 315) -/

/-- Die Amtshandlungen des § 314. -/
inductive Handlung where
  /-- Z 1: auf Antrag zu einer vom Antragsteller gewünschten bestimmten Zeit. -/
  | zurGewuenschtenZeit
  /-- Z 2: besondere Überwachungsmaßnahme nach § 155. -/
  | besondereUeberwachung
  /-- Z 3: Alkoholfeststellung; `nummer` ist die wievielte im Kalendermonat in derselben Verschlussbrennerei,
      `imInteresseDesInhabers`. -/
  | alkoholfeststellung (nummer : Nat) (imInteresseDesInhabers : Bool)
  /-- Z 4: Vergällung von Alkohol. -/
  | vergaellung
  /-- Z 5: Sachverständigengutachten oder chemische oder technische Untersuchung bei Prüfung eines
      Begünstigungsantrags. -/
  | untersuchungOderGutachten
  /-- Etwas anderes. -/
  | andere
  deriving DecidableEq, Repr

/-- § 314: Kostenpflicht im Verbrauchsteuer- und Monopolverfahren. Außerhalb dieser Verfahren und für andere
    Handlungen sagt § 314 nichts.
    @key p314/t1/satz1
    @key p314/z1
    @key p314/z2
    @key p314/z3
    @key p314/z4
    @key p314/z5/satz1 -/
def kostenpflichtig314 (verbrauchsteuerOderMonopol : Bool) (h : Handlung) : Option Bool :=
  if !verbrauchsteuerOderMonopol then none
  else match h with
    | .zurGewuenschtenZeit => some true
    | .besondereUeberwachung => some true
    | .alkoholfeststellung n imInteresse => if 2 ≤ n && imInteresse then some true else none
    | .vergaellung => some true
    | .untersuchungOderGutachten => some true
    | .andere => none

/-- § 315 Abs 2 Satz 3: Arbeitsstunden aus Minuten. Ein Rest über 30 Minuten zählt als volle Stunde; ein Rest bis
    30 Minuten ist nicht geregelt (`none`), ohne Rest die vollen Stunden.
    @key p315/abs2/satz3 -/
def arbeitsstunden (minuten : Nat) : Option Nat :=
  if minuten % 60 = 0 then some (minuten / 60)
  else if 30 < minuten % 60 then some (minuten / 60 + 1)
  else none

/-- Der Fall nach § 315. -/
structure Kostenfall where
  /-- Kostenpflicht nach § 314. -/
  nach314 : Bool
  /-- Kostenauferlegung in Verbrauchsteuer- oder Monopolvorschriften vorgesehen. -/
  nachMaterienrecht : Bool
  /-- Barauslagen der Behörde in Cent. -/
  barauslagen : Nat
  /-- Amtshandlung außerhalb des Amtes. -/
  ausserhalbAmt : Bool
  /-- Kommissionsgebühr in Cent (Ausmaß nach §§ 101, 102 ZollR-DG). -/
  kommissionsgebuehr : Nat
  /-- Chemische oder technische Untersuchung (§ 314 Z 5) durch die Abgabenbehörde. -/
  untersuchungDurchBehoerde : Bool
  /-- Minuten der Arbeit an der Untersuchung. -/
  minuten : Nat
  /-- Personalkostensatz je Arbeitsstunde in Cent. -/
  stundensatz : Nat

/-- § 315 Abs 1: Barauslagen und, außerhalb des Amtes, Kommissionsgebühren.
    @key p315/abs1/satz1
    @key p315/abs1/satz2 -/
def ersatz315Abs1 (f : Kostenfall) : Nat :=
  if f.nach314 || f.nachMaterienrecht then
    f.barauslagen + (if f.ausserhalbAmt then f.kommissionsgebuehr else 0)
  else 0

/-- § 315 Abs 2 Satz 1 und 2: die Untersuchungsgebühr. Sie setzt eine Untersuchung nach § 314 Z 5 voraus; eine
    Kostenauferlegung nur in Materienvorschriften trägt sie nicht. `some 0`, wenn keine geschuldet ist; `none`, wenn die
    Stundenzahl nicht geregelt ist.
    @key p315/abs2/satz1
    @key p315/abs2/satz2 -/
def untersuchungsgebuehr (f : Kostenfall) : Option Nat :=
  if f.untersuchungDurchBehoerde && f.nach314 then
    (arbeitsstunden f.minuten).map (· * f.stundensatz)
  else some 0

/-! ## Sätze -/

/-- § 313: Die Partei trägt ihre Kosten selbst; die Norm kennt keinen Fall, in dem sie sie ersetzt bekommt. -/
theorem kein_ersatz_bei_erfolg : kostenDerPartei = .partei := by decide

/-- § 315: Ohne Kostenpflicht nach § 314 oder Materienrecht schuldet die Partei weder Barauslagen noch Gebühren. -/
theorem kosten315_nur_bei_kostenpflicht (f : Kostenfall) (h1 : f.nach314 = false) (h2 : f.nachMaterienrecht = false) :
    ersatz315Abs1 f = 0 ∧ untersuchungsgebuehr f = some 0 := by
  simp [ersatz315Abs1, untersuchungsgebuehr, h1, h2]

/-- § 315 Abs 2 Satz 3: Genau 30 Minuten Rest sind nicht geregelt, 31 Minuten geben eine volle Stunde. -/
theorem halbe_stunde_offen :
    arbeitsstunden 90 = none ∧ arbeitsstunden 91 = some 2 ∧ arbeitsstunden 89 = none ∧
    arbeitsstunden 120 = some 2 ∧ arbeitsstunden 30 = none ∧ arbeitsstunden 31 = some 1 ∧
    arbeitsstunden 0 = some 0 := by
  decide

/-- Beispiele: Barauslagen 50 Euro, Kommissionsgebühr 20 Euro nur außerhalb des Amtes; Untersuchung 91 Minuten zu
    40 Euro je Stunde; §§ 312 und 314 in allen Ausgängen; Dolmetscher und seine Frist (Gutachten am 2. März 2026,
    Geltendmachung am 16. März rechtzeitig, am 17. März verspätet). -/
theorem bao312_beispiele :
    let f : Kostenfall := ⟨true, false, 5000, true, 2000, true, 91, 4000⟩
    ersatz315Abs1 f = 7000 ∧ ersatz315Abs1 { f with ausserhalbAmt := false } = 5000 ∧
    ersatz315Abs1 { f with nach314 := false, nachMaterienrecht := true } = 7000 ∧
    untersuchungsgebuehr f = some 8000 ∧ untersuchungsgebuehr { f with untersuchungDurchBehoerde := false } = some 0 ∧
    untersuchungsgebuehr { f with minuten := 90 } = none ∧
    kostenDerTaetigkeit false = some .amtswegig ∧ kostenDerTaetigkeit true = none ∧
    kostenpflichtig314 true (.alkoholfeststellung 1 true) = none ∧
    kostenpflichtig314 true (.alkoholfeststellung 2 true) = some true ∧
    kostenpflichtig314 true (.alkoholfeststellung 2 false) = none ∧
    kostenpflichtig314 true .zurGewuenschtenZeit = some true ∧
    kostenpflichtig314 true .besondereUeberwachung = some true ∧ kostenpflichtig314 true .vergaellung = some true ∧
    kostenpflichtig314 true .untersuchungOderGutachten = some true ∧ kostenpflichtig314 true .andere = none ∧
    kostenpflichtig314 false .vergaellung = none ∧
    untersuchungsgebuehr { f with nach314 := false, nachMaterienrecht := true } = some 0 ∧
    dolmetscher true .ja = some .ja ∧ dolmetscher true .offen = some .offen ∧ dolmetscher false .ja = none ∧
    dolmetschergebuehrRechtzeitig kalender2026 (some ⟨2026, 3, 2⟩) ⟨2026, 3, 9⟩
      ⟨tagNr 2026 3 16, some (tagNr 2026 3 17)⟩ = .rechtzeitig ∧
    dolmetschergebuehrRechtzeitig kalender2026 (some ⟨2026, 3, 2⟩) ⟨2026, 3, 9⟩
      ⟨tagNr 2026 3 17, some (tagNr 2026 3 18)⟩ = .verspaetet := by
  decide

/-- Volle Stunden und Rest bei großen Zahlen. -/
theorem arbeitsstunden_gross :
    arbeitsstunden 3600 = some 60 ∧
    arbeitsstunden 3691 = some 62 := by
  decide

end AustrianLawLean.BAO.Kosten312

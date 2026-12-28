import AustrianLawLean.NRWO.Mandatsverteilung
import AustrianLawLean.NRWO.Wahlbehoerden

/-!
# Nationalratswahl: Beisitzer und Vertrauenspersonen (§§ 14 bis 16, 19 und 127b NRWO 1992)

Fassung: RIS, geltende Fassungen am 28. Dezember 2026 (Gesetzesnummer `10001199`): § 14 (`NOR12013911`), § 15
(`NOR40250816`), § 16 (`NOR40250817`), § 19 (`NOR40250819`), § 127b (`NOR40177097`). Quelle aller Zitate:
Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

§ 14 Abs 1: „Spätestens am zehnten Tag nach dem Stichtag haben die Vertrauensleute der Parteien, die sich an der
Wahlbewerbung (§ 42) beteiligen wollen, ihre Vorschläge über die gemäß § 15 Abs. 3 zu bestellenden, nicht dem
richterlichen Beruf entstammenden Beisitzer und Ersatzbeisitzer der neu zu bildenden Wahlbehörden bei den im Abs. 3
bezeichneten Wahlleitern dieser Wahlbehörden einzubringen.“

§ 15 Abs 3: „Die nicht dem richterlichen Beruf entstammenden Beisitzer und Ersatzbeisitzer werden auf Grund der
Vorschläge der Parteien unter Anwendung des d’Hondtschen Höchstzahlenverfahrens nach ihrer bei der letzten Wahl des
Nationalrates im Bereich der Wahlbehörde, bei Sprengelwahlbehörden im Bereich der Gemeinde festgestellten Stärke
berufen.“

§ 15 Abs 4: „Hat eine Partei (§ 14 Abs. 1) jedoch gemäß Abs. 3 keinen Anspruch auf Berufung eines Beisitzers, so ist
sie, falls sie im zuletzt gewählten Nationalrat durch mindestens drei Mitglieder vertreten ist, berechtigt, in jede
Wahlbehörde höchstens zwei Vertreter als ihre Vertrauenspersonen zu entsenden.“

§ 19 Abs 1: „Übt ein Beisitzer oder Ersatzbeisitzer sein Mandat in der Wahlbehörde aus irgendeinem Grund, ausgenommen
die vorübergehende Verhinderung, nicht aus, so hat die Partei, die den Vorschlag auf seine Entsendung erstattet hat,
einen neuen Vorschlag für die Besetzung des freigewordenen Mandates zu erstatten.“

## Fristen

§ 123 Abs 1 NRWO: Sonn- und Feiertage hemmen nicht; die Fristen laufen als Kalendertage (`EuWO.Wahlvorschlag.imFristende`
bildet dieselbe Zählung ab).

## Rechtsprechung

* **VfGH B744/02** (ECLI:AT:VFGH:2004:B744.2002, 8. 6. 2004; zu § 15 Abs 4 NRWO 1992): Die Regelung der Teilnahme
  betrifft »nicht die Rechtsstellung der Vertrauenspersonen als Organwalter, sondern allein deren (staatliche) Funktion zum Gegenstand«.
  Die Zurückweisung eines Feststellungsantrags über Antragsrechte von Vertrauenspersonen verletzte das Recht auf den
  gesetzlichen Richter nicht.

Abfrage im VfGH zu ‚NRWO §15‘ (4 Treffer, davon WIII1/2019 zum Volksbegehrengesetz, WI-14/86 zur NRWO 1971 und WI-2/96
zur Anfechtung 1995 ohne Aussage zur Berufung im Rechtssatz) und ‚NRWO §19‘ (1 Treffer, WI-10/90 zur Anfechtungsbefugnis),
28. 12. 2026.

## Lesarten

Bei § 15 Abs 3 Satz 3 und 4 sind die Sitze die nicht dem richterlichen Beruf entstammenden (17 weniger 2); die
kleinen im Nationalrat vertretenen Parteien nominieren alle, wenn sie dürfen. Die Stimmenstärke ist ein Parameter. Nominiert eine kleine Partei in
der Bundeswahlbehörde nicht, bleibt ihr Sitz in der ‚verbleibenden Anzahl‘ für die übrigen. Ein Gleichstand am letzten
Sitz gibt `none`, bis das Los gezogen ist.

## Nicht modelliert

* @nicht-modelliert 10001199/p15/abs1: Die Beisitzer der Bundeswahlbehörde beruft die Bundesregierung (in `berufendeStelle`
  genannt, ohne Bedingung).
* @nicht-modelliert 10001199/p15/abs2/satz2: Frist, die die Wahlbehörde selbst bestimmt; das Gesetz nennt keine Zahl.
* @nicht-modelliert 10001199/p15/abs5: Kundmachung der Namen.
* @nicht-modelliert 10001199/p15/abs4/satz3: Einladung zu den Sitzungen.
* @nicht-modelliert 10001199/p15/abs4/satz5: Sinngemäße Anwendung anderer Bestimmungen (Verweis; die Entschädigung nach
  § 20 rechnet `NRWO.Beschluesse`).
* @nicht-modelliert 10001199/p16/abs2/satz1: Gelöbnis mit denselben Worten oder Zeichen wie in § 13 Abs 2.
* @nicht-modelliert 10001199/p16/abs2/satz2: Auch später Berufene geloben; die Pflicht hat keine weitere Voraussetzung als
  die Berufung.
* @nicht-modelliert 10001199/p19/abs4: Entspricht die Zusammensetzung nicht mehr der Stärke, sind die Änderungen
  durchzuführen; die Bedingung ist zugleich die Rechtsfolge, gerechnet wird nach § 15 Abs 3 (`verteilung`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 14 bis 16, 19 und 127b NRWO 1992, VfGH B744/02 | `vorschlagsfrist_grenze`, `vertrauenspersonen_faelle`, `verlust_faelle`

namespace AustrianLawLean.NRWO.Beisitzer

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.EuWO.Wahlvorschlag (imFristende imFristende_eq)
open AustrianLawLean.NRWO.Wahlbehoerden (Behoerde beisitzer bundRichter)

/-! ## Vorschläge (§ 14) -/

/-- § 14 Abs 1: Darf die Partei noch Vorschläge einbringen? Nur, wenn sie sich an der Wahlbewerbung beteiligen will,
    und bis zum zehnten Tag nach dem Stichtag. Für Parteien, die nicht kandidieren wollen, gibt der Satz kein
    Vorschlagsrecht (`none`).
    @key 10001199/p14/abs1/satz1 -/
def vorschlagRechtzeitig (willKandidieren : Bool) (stichtag tag : Nat) : Option Bool :=
  if willKandidieren then some (imFristende stichtag 10 tag) else none

theorem vorschlagsfrist_grenze (s : Nat) :
    vorschlagRechtzeitig true s (s + 10) = some true ∧ vorschlagRechtzeitig true s (s + 11) = some false ∧
    vorschlagRechtzeitig false s s = none := by
  simp [vorschlagRechtzeitig, imFristende_eq]

/-- § 14 Abs 1 Satz 2: Die Zahl der vorzuschlagenden Beisitzer folgt der Zusammensetzung der Behörde am Stichtag
    (unbeschadet § 15 Abs 2); `anspruch` ist die der Partei dort zukommende Zahl.
    @nicht-modelliert 10001199/p14/abs1/satz2: Die Zahl kommt aus der Zusammensetzung am Stichtag, Eingabe `anspruch`. -/
def zuVorschlagen (anspruch : Nat) : Nat × Nat := (anspruch, anspruch)

theorem vorschlaege_mit_ersatz (a : Nat) : (zuVorschlagen a).1 = (zuVorschlagen a).2 := rfl

/-- § 14 Abs 2: Nur Personen, die § 6 Abs 3 entsprechen (Wahlrecht zum Nationalrat).
    @key 10001199/p14/abs2 -/
def vorschlagbar (wahlrecht : Bool) : Option Bool := Wahlbehoerden.mitgliedZulaessig .beisitzer wahlrecht

/-- Wer die Vorschläge bekommt. -/
inductive Wahlleiter where
  | bundesminister | landeshauptmann | landeswahlleiter | bezirkswahlleiter
  deriving DecidableEq, Repr

/-- § 14 Abs 3: Adressat je Behörde.
    @key 10001199/p14/abs3 -/
def adressat : Behoerde → Wahlleiter
  | .bund => .bundesminister
  | .land => .landeshauptmann
  | .bezirk => .landeswahlleiter
  | .gemeinde => .bezirkswahlleiter
  | .sprengel => .bezirkswahlleiter

theorem adressat_faelle :
    adressat .bund = .bundesminister ∧ adressat .land = .landeshauptmann ∧ adressat .bezirk = .landeswahlleiter ∧
    adressat .gemeinde = adressat .sprengel := by decide

/-- § 14 Abs 4: Verspätete Eingaben zählen nur, wenn die Behörde durch Änderungen in Sprengeln, Gemeindegebieten oder
    Bezirken erst nachträglich unabweislich geworden ist.
    @key 10001199/p14/abs4 -/
def beruecksichtigt (rechtzeitig nachtraeglichUnabweislich : Bool) : Bool := rechtzeitig || nachtraeglichUnabweislich

/-- § 14 Abs 5 Satz 1 und 2: Verlangt der Wahlleiter die Erklärung, sich an der Wahlwerbung beteiligen zu wollen, und
    wird sie nicht abgegeben, gelten die Vorschläge als nicht eingebracht.
    @key 10001199/p14/abs5/satz1
    @key 10001199/p14/abs5/satz2 -/
def gelten (verlangt abgegeben : Bool) : Bool := !verlangt || abgegeben

theorem gelten_faelle : gelten true false = false ∧ gelten true true = true ∧ gelten false false = true := by decide

/-- Was der Wahlleiter mit dem Antrag macht (§ 14 Abs 5 Satz 3 und 4). -/
inductive Behandlung where
  /-- Sofort in weitere Behandlung nehmen. -/
  | sofort
  /-- Ausreichend unterschrieben (mindestens 100 Wahlberechtigte). -/
  | unterschriftenGenuegen
  /-- Unterschriften sind noch beizubringen. -/
  | unterschriftenFehlen
  /-- Die Frage, ob die Vertrauensleute bekannt und beurteilbar sind, ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- § 14 Abs 5 Satz 3 und 4: Sind die Vertrauensleute bekannt und kann der Wahlleiter beurteilen, ob die
    Einreichenden die Partei vertreten (`bekannt`), oder kommt der Antrag von einer im Nationalrat vertretenen Partei,
    sofort; sonst braucht es wenigstens 100 Unterschriften Wahlberechtigter innerhalb der Frist des Abs 1.
    @key 10001199/p14/abs5/satz3
    @key 10001199/p14/abs5/satz4 -/
def behandlung (imNationalrat : Bool) (bekannt : Wertung) (unterschriften : Nat) : Behandlung :=
  if imNationalrat then .sofort
  else match bekannt with
    | .ja => .sofort
    | .nein => if 100 ≤ unterschriften then .unterschriftenGenuegen else .unterschriftenFehlen
    | .offen => if 100 ≤ unterschriften then .unterschriftenGenuegen else .offen

theorem unterschriften_grenze :
    behandlung false .nein 99 = .unterschriftenFehlen ∧ behandlung false .nein 100 = .unterschriftenGenuegen ∧
    behandlung false .offen 99 = .offen ∧ behandlung true .nein 0 = .sofort ∧ behandlung false .ja 0 = .sofort := by
  decide

/-- § 14 Abs 6: Vor der Berufung können die Antragsteller ändern oder zurückziehen; nachher sagt der Satz nichts.
    @key 10001199/p14/abs6/satz1
    @nicht-modelliert 10001199/p14/abs6/satz2: Die Abs 2, 3 und 5 gelten sinngemäß (Verweis). -/
def aenderbar (berufen : Bool) : Option Bool := if berufen then none else some true

/-! ## Berufung (§ 15) -/

/-- Wer beruft. -/
inductive Berufende where
  | bundesregierung | bundeswahlleiter | landeswahlleiter | bezirkswahlleiter
  deriving DecidableEq, Repr

/-- § 15 Abs 1 und 2 Satz 1: Die Beisitzer der Bundeswahlbehörde beruft die Bundesregierung, die übrigen der jeweilige
    Wahlleiter.
    @key 10001199/p15/abs2/satz1 -/
def berufendeStelle : Behoerde → Berufende
  | .bund => .bundesregierung
  | .land => .bundeswahlleiter
  | .bezirk => .landeswahlleiter
  | .gemeinde => .bezirkswahlleiter
  | .sprengel => .bezirkswahlleiter

theorem berufung_faelle :
    berufendeStelle .bund = .bundesregierung ∧ berufendeStelle .land = .bundeswahlleiter ∧
    berufendeStelle .bezirk = .landeswahlleiter ∧ berufendeStelle .gemeinde = .bezirkswahlleiter := by decide

/-- § 15 Abs 6: Gleicher Anspruch heißt gleicher nächster Quotient; dann entscheidet das Los, das der Wahlleiter nach
    Ladung der Vertrauensleute zieht. `s` Stimmen, `m` schon erhaltene Sitze.
    @key 10001199/p15/abs6 -/
def losNoetig (s1 m1 s2 m2 : Nat) : Bool := s1 * (m2 + 1) == s2 * (m1 + 1)

theorem los_faelle : losNoetig 300 2 200 1 = true ∧ losNoetig 300 2 201 1 = false := by decide

/-- § 15 Abs 6 am letzten Sitz: Gibt es nach d’Hondt eine Partei `i` mit Sitz und eine Partei `j`, deren nächster
    Quotient gleich dem letzten zugeteilten von `i` ist, und betrifft der Gleichstand das Ergebnis (`betrifft i j`)? -/
def losUmSitz (n sitze : Nat) (stimmen : Nat → Nat) (betrifft : Nat → Nat → Bool) : Bool :=
  let m := NRWO.Mandatsverteilung.dhondt n sitze stimmen
  (List.range n).any fun i => (List.range n).any fun j =>
    i != j && decide (0 < m i) && decide (0 < stimmen i) && losNoetig (stimmen i) (m i - 1) (stimmen j) (m j) &&
      betrifft i j

/-- Der Gleichstand am letzten Sitz: nur zwischen Parteien mit Stimmen, und nur, wenn er das Ergebnis betrifft. -/
theorem los_um_sitz_faelle :
    losUmSitz 2 1 (fun _ => 100) (fun i _ => i == 0) = true ∧ losUmSitz 2 1 (fun _ => 100) (fun i _ => i == 1) = false ∧
    losUmSitz 2 1 (fun _ => 1) (fun _ _ => true) = true ∧ losUmSitz 2 1 (fun _ => 0) (fun _ _ => true) = false ∧
    losUmSitz 2 1 (fun i => if i == 0 then 100 else 50) (fun _ _ => true) = false := by decide +kernel

/-- § 15 Abs 3 Satz 1 und 2: Verteilung der Beisitzer nach d’Hondt auf die Stimmenstärke der letzten
    Nationalratswahl im Bereich; wer die Berufung nicht (rechtzeitig) beantragt hat, bekommt keine, und die Stellen
    werden nicht weiter verteilt. Entscheidet über einen Sitz das Los (Abs 6), steht das Ergebnis noch nicht fest
    (`none`).
    @key 10001199/p15/abs3/satz1
    @key 10001199/p15/abs3/satz2 -/
def verteilung (n sitze : Nat) (stimmen : Nat → Nat) (beantragt : Nat → Bool) : Option (List Nat) :=
  if losUmSitz n sitze stimmen (fun i j => beantragt i || beantragt j) then none
  else some ((List.range n).map fun i => if beantragt i then NRWO.Mandatsverteilung.dhondt n sitze stimmen i else 0)

/-- Die Zahl der auf die Parteien zu verteilenden Sitze der Bundeswahlbehörde: 17 weniger die 2 Richter. -/
def bundesSitze : Nat := beisitzer .bund - bundRichter

/-- § 15 Abs 3 Satz 3 und 4: In der Bundeswahlbehörde kann jede im Nationalrat vertretene wahlwerbende Partei ohne
    d’Hondt-Anspruch einen Beisitzer nominieren; der Rest wird nach d’Hondt auf die übrigen verteilt (deren Stimmen
    allein). Auch hier gilt Satz 2: Wer nicht beantragt oder nominiert, bekommt nichts, und `beantragt` ist Eingabe.
    Entscheidet das Los (Abs 6), steht das Ergebnis noch nicht fest (`none`).
    @key 10001199/p15/abs3/satz3
    @key 10001199/p15/abs3/satz4 -/
def bundesverteilung (n : Nat) (stimmen : Nat → Nat) (imNationalrat beantragt : Nat → Bool) : Option (List Nat) :=
  let erste := NRWO.Mandatsverteilung.dhondt n bundesSitze stimmen
  let klein := fun i => imNationalrat i && erste i == 0
  let nominiert := fun i => klein i && beantragt i
  let k := ((List.range n).filter nominiert).length
  let rest := fun i => if klein i then 0 else stimmen i
  if losUmSitz n bundesSitze stimmen (fun _ j => erste j == 0 && imNationalrat j) ||
      losUmSitz n (bundesSitze - k) rest (fun i j => beantragt i || beantragt j) then none
  else some ((List.range n).map fun i =>
    if klein i then (if beantragt i then 1 else 0)
    else if beantragt i then NRWO.Mandatsverteilung.dhondt n (bundesSitze - k) rest i else 0)

/-- Beispiel: drei Parteien mit 2000, 1700 und 100 Stimmen (die dritte im Nationalrat). Ohne die Sonderregel hätte die
    dritte keinen der 15 Sitze; mit ihr bekommt sie einen, die übrigen 14 gehen nach d’Hondt 8 und 6. -/
def beispielStimmen : Nat → Nat
  | 0 => 2000 | 1 => 1700 | 2 => 100 | _ => 0

theorem bundesverteilung_beispiel :
    bundesverteilung 3 beispielStimmen (fun _ => true) (fun _ => true) = some [8, 6, 1] ∧
    bundesverteilung 3 beispielStimmen (fun _ => true) (fun i => i != 2) = some [8, 7, 0] ∧
    verteilung 3 bundesSitze beispielStimmen (fun _ => true) = some [8, 7, 0] ∧
    verteilung 3 9 beispielStimmen (fun i => i != 1) = some [5, 0, 0] ∧
    verteilung 2 3 (fun _ => 100) (fun _ => true) = none := by decide +kernel

/-- Gleichstände: Er zählt, wenn er eine Partei betrifft, die beantragt hat, oder ob eine kleine Partei doch einen
    d’Hondt-Sitz hätte. -/
theorem los_beisitzer_faelle :
    verteilung 2 1 (fun _ => 100) (fun i => i == 1) = none ∧
    bundesverteilung 2 (fun i => if i == 0 then 5 else 0) (fun _ => true) (fun _ => true) = some [14, 1] ∧
    bundesverteilung 16 (fun _ => 100) (fun _ => true) (fun i => i == 15) = none ∧
    bundesverteilung 2 (fun _ => 100) (fun _ => true) (fun _ => false) = some [0, 0] ∧
    bundesverteilung 2 (fun _ => 100) (fun _ => true) (fun i => i == 0) = none ∧
    bundesverteilung 3 (fun i => if i == 0 then 200 else if i == 1 then 100 else 1) (fun _ => true) (fun _ => true) = none ∧
    bundesverteilung 3 beispielStimmen (fun _ => true) (fun i => i != 1) = some [8, 0, 1] := by decide +kernel

/-- § 15 Abs 4 Satz 1 und 2: Höchstzahl der Vertrauenspersonen, die eine Partei in eine Wahlbehörde entsenden darf,
    wenn sie keinen Anspruch auf einen Beisitzer hat: zwei, wenn sie im Nationalrat mit mindestens drei Mitgliedern
    vertreten ist; in Landes- und Bundeswahlbehörde auch eine im Nationalrat nicht vertretene. Hat sie einen
    Beisitzer-Anspruch, beteiligt sie sich nicht an der Wahlwerbung (§ 14 Abs 1) oder liegt keiner der Fälle vor,
    gibt der Absatz kein Recht (`none`).
    @key 10001199/p15/abs4/satz1
    @key 10001199/p15/abs4/satz2
    @key 10001199/p6/abs5 -/
def vertrauenspersonenHoechstens (beteiligtSich beisitzerAnspruch : Bool) (abgeordnete : Nat) (b : Behoerde) :
    Option Nat :=
  if !beteiligtSich || beisitzerAnspruch then none
  else if 3 ≤ abgeordnete then some 2
  else if abgeordnete = 0 ∧ (b = .land ∨ b = .bund) then some 2
  else none

theorem vertrauenspersonen_faelle :
    vertrauenspersonenHoechstens true false 3 .gemeinde = some 2 ∧
    vertrauenspersonenHoechstens true false 2 .bund = none ∧ vertrauenspersonenHoechstens true false 0 .land = some 2 ∧
    vertrauenspersonenHoechstens true false 0 .bezirk = none ∧ vertrauenspersonenHoechstens true true 5 .bund = none ∧
    vertrauenspersonenHoechstens false false 0 .land = none := by decide

/-- § 15 Abs 4 Satz 4: Vertrauenspersonen nehmen an den Verhandlungen ohne Stimmrecht teil.
    @key 10001199/p15/abs4/satz4 -/
def stimmrecht (vertrauensperson : Bool) : Option Bool := if vertrauensperson then some false else none

/-! ## Konstituierung (§ 16) -/

/-- § 16 Abs 1 und 3: Die konstituierende Sitzung ist spätestens am 21. Tag nach dem Stichtag abzuhalten;
    Sprengelwahlbehörden und nachträglich notwendige Behörden können auch später einberufen werden (`none`: für sie
    keine Frist).
    @key 10001199/p16/abs1
    @key 10001199/p16/abs3/satz1
    @key 10001199/p16/abs3/satz2 -/
def konstituierungRechtzeitig (b : Behoerde) (nachtraeglich : Bool) (stichtag tag : Nat) : Option Bool :=
  if b = .sprengel ∨ nachtraeglich then none else some (imFristende stichtag 21 tag)

theorem konstituierung_grenzen (s : Nat) :
    konstituierungRechtzeitig .bund false s (s + 21) = some true ∧
    konstituierungRechtzeitig .bund false s (s + 22) = some false ∧
    konstituierungRechtzeitig .sprengel false s (s + 22) = none ∧
    konstituierungRechtzeitig .land true s (s + 22) = none := by
  simp [konstituierungRechtzeitig, imFristende_eq]

/-! ## Änderungen in der Zusammensetzung (§ 19, § 127b) -/

/-- § 19 Abs 1: Neuer Vorschlag der Partei, wenn ein Beisitzer sein Mandat nicht ausübt, außer bei vorübergehender
    Verhinderung.
    @key 10001199/p19/abs1 -/
def neuerVorschlagNoetig (uebtNichtAus voruebergehendVerhindert : Bool) : Bool :=
  uebtNichtAus && !voruebergehendVerhindert

/-- § 19 Abs 2: Zurückziehen und ersetzen lassen dürfen, wer die Organe bestellt, und die vorschlagende Partei,
    jederzeit.
    @key 10001199/p19/abs2 -/
def darfZurueckziehen (bestellendesOrgan vorschlagendePartei : Bool) : Bool := bestellendesOrgan || vorschlagendePartei

/-- § 19 Abs 3 Satz 1: Verlust der Mandate, wenn die Partei im Landeswahlkreis keinen Landeswahlvorschlag eingebracht
    hat oder er nicht veröffentlicht wurde (Landeswahlbehörde und nachgeordnete); in der Bundeswahlbehörde erst, wenn
    das in allen Landeswahlkreisen so ist. `hier…` betrifft den Landeswahlkreis der Behörde, `irgendwo…` das ganze Land.
    @key 10001199/p19/abs3/satz1 -/
def mandatVerloren (b : Behoerde) (hierEingebracht hierVeroeffentlicht irgendwoEingebracht irgendwoVeroeffentlicht : Bool) :
    Bool :=
  if b = .bund then !irgendwoEingebracht || !irgendwoVeroeffentlicht
  else !hierEingebracht || !hierVeroeffentlicht

theorem verlust_faelle :
    mandatVerloren .land false false true true = true ∧ mandatVerloren .bund false false true true = false ∧
    mandatVerloren .bund true true true false = true ∧ mandatVerloren .gemeinde true true false false = false ∧
    mandatVerloren .bezirk true false true true = true := by decide

/-- § 19 Abs 3 Satz 2 und 3: Neu aufzuteilen ist nach § 15 Abs 3, wenn Mandate verloren gehen oder eine im Nationalrat
    vertretene Partei keine nominiert hat.
    @key 10001199/p19/abs3/satz2
    @key 10001199/p19/abs3/satz3 -/
def neuAufteilen (mandateVerloren nationalratsparteiOhneNominierung : Bool) : Bool :=
  mandateVerloren || nationalratsparteiOhneNominierung

/-- § 19 Abs 5 Satz 1: Bei Änderungen nach Abs 4 beginnt der Fristenlauf mit dem 30. Tag nach dem Wahltag.
    @key 10001199/p19/abs5/satz1 -/
def fristbeginnNachWahl (wahltag : Nat) : Nat := wahltag + 30

/-- § 19 Abs 5 Satz 2: Bei Änderungen nach Abs 4 können im Fristenlauf auch Parteien die Berufung beantragen, die ihr
    Vorschlagsrecht innerhalb der Frist des § 14 Abs 1 nicht oder nicht vollständig genutzt haben. Der Fristenlauf
    beginnt mit dem 30. Tag nach dem Wahltag (Satz 1) und dauert wie die Frist des § 14 Abs 1 zehn Tage. Für Parteien,
    die ihr Recht voll genutzt haben, gibt Satz 2 nichts (`none`).
    @key 10001199/p19/abs5/satz2 -/
def nachreichenNachWahl (nichtOderNichtVollGenutzt : Bool) (wahltag tag : Nat) : Option Bool :=
  if nichtOderNichtVollGenutzt then
    some (decide (fristbeginnNachWahl wahltag ≤ tag) && imFristende (fristbeginnNachWahl wahltag) 10 tag)
  else none

theorem nachreichen_nach_wahl_grenzen (w : Nat) :
    nachreichenNachWahl true w (w + 29) = some false ∧ nachreichenNachWahl true w (w + 30) = some true ∧
    nachreichenNachWahl true w (w + 40) = some true ∧ nachreichenNachWahl true w (w + 41) = some false ∧
    nachreichenNachWahl false w (w + 30) = none := by
  have h : ¬ w + 30 ≤ w + 29 := by omega
  simp [nachreichenNachWahl, fristbeginnNachWahl, imFristende_eq, h]

/-- § 19 Abs 5 Satz 3: Vor Bundespräsidenten- und Europawahlen, Volksabstimmungen und -befragungen besteht ein solches
    Vorschlagsrecht vom Stichtag bis zum zehnten Tag danach.
    @key 10001199/p19/abs5/satz3 -/
def nachreichenVorAndererWahl (stichtag tag : Nat) : Bool := stichtag ≤ tag && imFristende stichtag 10 tag

theorem nachreichen_grenzen (s : Nat) (h : 0 < s) :
    nachreichenVorAndererWahl s (s - 1) = false ∧ nachreichenVorAndererWahl s s = true ∧
    nachreichenVorAndererWahl s (s + 10) = true ∧ nachreichenVorAndererWahl s (s + 11) = false ∧
    fristbeginnNachWahl s = s + 30 := by
  have h1 : ¬ s ≤ s - 1 := by omega
  simp [nachreichenVorAndererWahl, fristbeginnNachWahl, imFristende_eq, h1]

/-- § 19 Abs 6 Satz 1: Die Wahlbehörden bleiben bis zur Konstituierung der nächsten im Amt, außer die nachträgliche
    Bildung einer Behörde ist unabweislich geworden.
    @key 10001199/p19/abs6/satz1 -/
def bleibtImAmt (naechsteKonstituiert nachtraeglichUnabweislich : Bool) : Bool :=
  !naechsteKonstituiert && !nachtraeglichUnabweislich

/-- § 19 Abs 6 Satz 2 bis 4: Fristen nach einer Gebietsänderung am Tag `t`: Vorschläge bis zum zehnten, Berufung bis
    zum zwanzigsten, konstituierende Sitzung bis zum dreißigsten Tag. § 127b verweist für Änderungen aus § 14 Abs 3
    auf dasselbe.
    @key 10001199/p19/abs6/satz2
    @key 10001199/p19/abs6/satz3
    @key 10001199/p19/abs6/satz4
    @key 10001199/p127b -/
def gebietsfristen (t : Nat) : Nat × Nat × Nat := (t + 10, t + 20, t + 30)

theorem gebietsfristen_reihenfolge (t : Nat) :
    (gebietsfristen t).1 < (gebietsfristen t).2.1 ∧ (gebietsfristen t).2.1 < (gebietsfristen t).2.2 ∧
    (gebietsfristen t).2.2 = t + 30 := by simp [gebietsfristen]

theorem nrwo_aenderung_faelle :
    neuerVorschlagNoetig true false = true ∧ neuerVorschlagNoetig true true = false ∧
    darfZurueckziehen false true = true ∧ darfZurueckziehen false false = false ∧
    neuAufteilen false true = true ∧
    bleibtImAmt false false = true ∧ bleibtImAmt false true = false ∧
    beruecksichtigt false true = true ∧ beruecksichtigt false false = false ∧ aenderbar false = some true ∧
    vorschlagbar true = none ∧ vorschlagbar false = some false ∧ stimmrecht true = some false := by decide

theorem nrwo_beisitzer_randfaelle :
    behandlung false .offen 100 = .unterschriftenGenuegen ∧ aenderbar false = some true ∧ aenderbar true = none ∧
    stimmrecht true = some false ∧ stimmrecht false = none ∧
    neuAufteilen false false = false ∧ neuAufteilen true false = true ∧
    gebietsfristen 0 = (10, 20, 30) := by decide

end AustrianLawLean.NRWO.Beisitzer

import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.MaterielleFrist

/-!
# Was die Vorsorgekasse kostet (§ 26 BMSVG)

Fassung: RIS, geltende Fassung vom 27. Dezember 2026, CC BY 4.0, BMSVG (Gesetzesnummer `20002088`): § 26 (`NOR40210212`).

Zitate:
* **§ 26 BMSVG:**
  * § 26 Abs 1 Satz 1: „Die BV-Kassen sind berechtigt, von den hereingenommenen Abfertigungsbeiträgen Verwaltungskosten abzuziehen.“
  * § 26 Abs 1 Satz 2: „Diese Verwaltungskosten müssen prozentmäßig für sämtliche Beitragszahler einer BV-Kasse gleich sein und in einer Bandbreite zwischen 1 vH und 3,5 vH der Abfertigungsbeiträge festgesetzt werden.“
  * § 26 Abs 2: „Wird eine Altabfertigungsanwartschaft auf eine BV-Kasse übertragen (§ 47 oder gleichartige österreichische Rechtsvorschriften), so ist die BV-Kasse berechtigt, einen einmaligen Kostenbeitrag in Höhe von höchstens 1,5 vH des Übertragungswertes einzubehalten, wobei der Prozentsatz von der BV-Kasse einheitlich festgesetzt werden muss und der Kostenbeitrag den Betrag von 500 Euro je Altabfertigungsanwartschaft nicht übersteigen darf.“
  * § 26 Abs 3 Satz 1: „Für die Veranlagung des Abfertigungsvermögens sind BV-Kassen berechtigt,“
  * § 26 Abs 3 Z 1: „Barauslagen, wie Depotgebühren, Bankspesen usw., weiter zu verrechnen, sofern diese im Beitrittsvertrag (§ 11 Abs. 2 Z 8 oder vergleichbare österreichische Rechtsvorschriften) genannt sind, sowie“
  * § 26 Abs 3 Z 2 Satz 1: „von den Veranlagungserträgen eine Vergütung für die Vermögensverwaltung einzubehalten, die 1 vH pro Geschäftsjahr und ab 1. Jänner 2005 0,8 vH pro Geschäftsjahr des veranlagten Abfertigungsvermögens nicht übersteigen darf.“
  * § 26 Abs 3 Z 2 Satz 2: „Soweit die Veranlagungserträge eines Geschäftsjahres für die Vergütung nicht ausreichen, ist im Jahresabschluss der BV-Kasse eine entsprechende Forderung ertragswirksam zu erfassen.“
  * § 26 Abs 3 Z 2 Satz 3: „Im Rechenschaftsbericht der Veranlagungsgemeinschaft ist in Höhe dieser Forderung unter den sonstigen Aktiva ein … Unterschiedsbetrag gemäß § 26 Abs. 3 Z 2 BMSVG … und eine Verbindlichkeit auszuweisen und im Formblatt C zu erläutern; eine Belastung des Abfertigungsvermögens ist nicht zulässig.“
  * § 26 Abs 4 Satz 1: „Die Übertragung der Abfertigungsanwartschaft von einer BV-Kasse auf eine andere BV-Kasse sowie die Auszahlung der Abfertigungsanwartschaft hat durch die übertragende und übernehmende oder auszahlende BV-Kasse verwaltungskostenfrei zu erfolgen.“
  * § 26 Abs 4 Satz 2: „Im Zuge der Überweisung oder Auszahlung anfallende Barauslagen wie Bankspesen, Kosten einer Postanweisung oder Ähnliches dürfen jedoch verrechnet und einbehalten werden.“
  * § 26 Abs 5 Satz 1: „Der jeweils zuständige Träger der Krankenversicherung kann für die Einhebung und Weiterleitung der Beiträge eine Vergütung von höchstens 0,3 vH der eingehobenen Beiträge von der jeweiligen BV-Kasse einheben.“
  * § 26 Abs 5 Satz 2: „Die BV-Kasse kann diese Vergütung als Barauslagen gemäß Abs. 3 Z 1 verrechnen.“
  * § 26 Abs 6 Satz 1: „Die Sozialversicherungsträger sowie der Dachverband sind berechtigt, Investitionskosten sowie die laufenden Kosten für anfallende Investitionen für die Erstellung und Adaptierung der Software für die Verwaltung der Daten für die einzelnen BV-Kassen den BV-Kassen in Rechnung zu stellen, sofern vor der Erstellung oder Adaptierung im Einvernehmen mit den BV-Kassen die Notwendigkeit gemäß BMSVG, die Zweckmäßigkeit sowie die Kosten festgestellt und festgelegt wurden.“
  * § 26 Abs 6 Satz 2: „Die BV-Kassen sind verpflichtet, diese festgestellten Kosten im Verhältnis ihrer Marktanteile ab Rechnungslegung binnen einem Monat zu ersetzen.“
  * § 26 Abs 6 Satz 3: „Die einzelnen BV-Kassen können für diese Investitionskosten im Innenverhältnis im Wege der von ihnen gebildeten Plattform oder sonstiger gemeinsamer Einrichtungen die Modalitäten der Aufteilung nach den jeweiligen Marktanteilen festlegen, getrennt für Berechtigte nach dem 1. und 4.“
  * § 26 Abs 6 Satz 4: „Teil sowie nach den Berechtigtengruppen gemäß § 62 Abs. 1 Z 1 bis 6 gesondert festlegen.“
  * § 26 Abs 6 Satz 5: „Die Sozialversicherungsträger haben die notwendigen Daten der Plattform der Betrieblichen Vorsorgekassen zur Verfügung zu stellen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Übergangsregeln und Ausblick

* § 26 Abs 3 Z 2: 1 vH pro Geschäftsjahr, „ab 1. Jänner 2005“ 0,8 vH (Text der Z 2 selbst).
* Die Fassung ab 1. Jänner 2028 (`NOR40280901`, BGBl. I Nr. 88/2026, § 73 Abs 43) ändert Abs 1 und
  Abs 3 Z 2: Verwaltungskosten höchstens 2,5 vH (ohne Untergrenze), Vermögensverwaltung höchstens
  0,6 vH. Die Funktionen mit Datum rechnen bis 31. Dezember 2027 mit dem alten, ab 1. Jänner 2028 mit
  dem neuen Recht. Eine Übergangsregel für Beiträge aus 2027, die erst 2028 einlangen, gibt es nicht;
  das Modell nimmt den Tag des Abzugs.
* Zur Zeit vor 2003 sagt das Modell nichts.

## Rechtsprechung

Abgefragt am 27. Dezember 2026. OGH (Justiz), Rechtssätze: `BMSVG §26` 0 Treffer, Suchworte
`Vorsorgekasse Verwaltungskosten` 0 Treffer; VwGH: dieselben Suchworte 0 Treffer. VfGH: nicht abgefragt.

* OGH **RS0120791** (`ECLI:AT:OGH0002:2006:RS0120791`, 7Ob54/06a; 2006-04-26): zum Vorgängergesetz
  (BMVG): Investitions- und Projektkosten der Sozialversicherung waren nach dem Muster der
  Kostenaufteilung des § 27 Abs 4 und 5 BMVG zu ersetzen. Der Rechtssatz ist vor § 26 Abs 6 der
  heutigen Fassung ergangen und wird nicht gerechnet.

## Befunde

* **Höchstens 500 Euro beim Übertragen alter Ansprüche (`bmsvg_alt_hoechstens`).**
* **Auszahlen kostet keine Verwaltungskosten, aber Bankspesen (`bmsvg_spesen_duerfen`).**
* **Ab 2028 gelten niedrigere Höchstsätze (`bmsvg_kosten_ab_2028`).**
* **Software-Kosten ersetzen die Kassen binnen einem Monat (`bmsvg_kostenersatz_binnen_monat`).**

**Annahmen:** Beträge in Cent, Sätze in Basispunkten (100 = 1 vH). Höchstbeträge werden auf den Cent
abgerundet, der Mindestbetrag der Spanne aufgerundet. Das Geschäftsjahr ist das Kalenderjahr
(§ 40 Abs 1). Ob die Verwaltungskosten die Garantie des § 24 mindern, sagt § 26 nicht; § 24 Abs 1
rechnet mit den zugeflossenen Beiträgen (siehe `BMSVG.AuszahlungFaellig15`).

## Nicht modelliert

* @nicht-modelliert p26/abs6/satz3: Aufteilung der Investitionskosten im Innenverhältnis der Kassen
  („können … festlegen“), Verfahren ohne Schwelle.
* @nicht-modelliert p26/abs6/satz4: Fortsetzung des Satzes 3 (Berechtigtengruppen), keine eigene Regel.
* @nicht-modelliert p26/abs6/satz5: Datenlieferung der Sozialversicherungsträger an die Plattform.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 26 BMSVG | `bmsvg_alt_hoechstens`, `bmsvg_spesen_duerfen`, `bmsvg_kosten_ab_2028`, `bmsvg_kostenersatz_binnen_monat`

namespace AustrianLawLean.BMSVG.Kassenkosten26

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender argKalender)
open AustrianLawLean.Grundlagen.MaterielleFrist (inFrist)

/-- Beginn der Neufassung (§ 73 Abs 43). -/
def neufassungAb : Datum := ⟨2028, 1, 1⟩

/-- Beginn des Gesetzes (Vorgänger BMVG): davor keine Antwort. -/
def geltungAb : Datum := ⟨2003, 1, 1⟩

/-- § 26 Abs 1: die Spanne (Mindestsatz, Höchstsatz) in Basispunkten am Tag des Abzugs: 100 bis 350,
    ab 2028 0 bis 250. `none` vor 2003.
    @key p26/abs1/satz1
    @key p26/abs1/satz2 -/
def spanneBp (abzug : Datum) : Option (Nat × Nat) :=
  if abzug.lt geltungAb then none
  else if abzug.lt neufassungAb then some (100, 350) else some (0, 250)

/-- § 26 Abs 1 Satz 2: Darf die Kasse diesen Satz festsetzen? -/
def satzZulaessig (abzug : Datum) (bp : Nat) : Wertung :=
  match spanneBp abzug with
  | none => .offen
  | some (u, o) => Wertung.ofBool (decide (u ≤ bp ∧ bp ≤ o))

/-- § 26 Abs 1 Satz 2: „für sämtliche Beitragszahler einer BV-Kasse gleich“: alle Sätze gleich.
    @key p26/abs1/satz2 -/
def satzEinheitlich : List Nat → Bool
  | [] => true
  | a :: rest => rest.all (· == a)

/-- § 26 Abs 1: Spanne der Abzüge in Cent von einem Beitrag: Mindestbetrag aufgerundet, Höchstbetrag
    abgerundet.
    @key p26/abs1/satz2 -/
def abzugSpanneCent (abzug : Datum) (beitragCent : Nat) : Option (Nat × Nat) :=
  (spanneBp abzug).map fun (u, o) => ((beitragCent * u + 9999) / 10000, beitragCent * o / 10000)

/-- § 26 Abs 2: Höchstbetrag des einmaligen Kostenbeitrags beim Übertragen einer
    Altabfertigungsanwartschaft: 1,5 vH des Übertragungswertes, höchstens 500 Euro.
    @key p26/abs2 -/
def altKostenHoechstensCent (uebertragungswertCent : Nat) : Nat :=
  min (uebertragungswertCent * 150 / 10000) 50000

/-- § 26 Abs 3 Z 1: Barauslagen wie Depotgebühren darf die Kasse weiterverrechnen, sofern sie im
    Beitrittsvertrag genannt sind.
    @key p26/abs3/satz1
    @key p26/abs3/z1 -/
def barauslagenVerrechenbar (imBeitrittsvertragGenannt : Bool) : Wertung :=
  Wertung.ofBool imBeitrittsvertragGenannt

/-- § 26 Abs 3 Z 2 Satz 1: Höchstsatz der Vergütung für die Vermögensverwaltung je Geschäftsjahr in
    Basispunkten: 100 (2003, 2004), 80 (ab 2005), 60 (ab 2028). `none` vor 2003.
    @key p26/abs3/z2/satz1 -/
def vermoegenSatzBp (geschaeftsjahr : Nat) : Option Nat :=
  if geschaeftsjahr < 2003 then none
  else if geschaeftsjahr < 2005 then some 100
  else if geschaeftsjahr < 2028 then some 80
  else some 60

/-- § 26 Abs 3 Z 2 Satz 1: Höchstbetrag der Vergütung vom veranlagten Vermögen (abgerundet). -/
def vermoegenHoechstensCent (geschaeftsjahr vermoegenCent : Nat) : Option Nat :=
  (vermoegenSatzBp geschaeftsjahr).map fun bp => vermoegenCent * bp / 10000

/-- § 26 Abs 3 Z 2 Satz 1: Die Vergütung kommt nur aus den Veranlagungserträgen.
    @key p26/abs3/z2/satz1 -/
def ausErtraegenCent (verguetungCent : Nat) (ertraegeCent : Int) : Nat :=
  min verguetungCent ertraegeCent.toNat

/-- § 26 Abs 3 Z 2 Satz 2 und 3: Was die Erträge nicht decken, erfasst die Kasse als Forderung; das
    Abfertigungsvermögen wird nicht belastet.
    @key p26/abs3/z2/satz2
    @key p26/abs3/z2/satz3 -/
def forderungCent (verguetungCent : Nat) (ertraegeCent : Int) : Nat :=
  verguetungCent - ertraegeCent.toNat

/-- § 26 Abs 4 Satz 1: Übertragung und Auszahlung sind „verwaltungskostenfrei“.
    @key p26/abs4/satz1 -/
def verwaltungskostenBeimAuszahlenZulaessig (verwaltungskostenCent : Nat) : Wertung :=
  Wertung.ofBool (verwaltungskostenCent == 0)

/-- § 26 Abs 4 Satz 2: Bankspesen, Postanweisung u. Ä. dürfen verrechnet und einbehalten werden.
    @key p26/abs4/satz2 -/
def ueberwiesenCent (anwartschaftCent barauslagenCent : Nat) : Nat := anwartschaftCent - barauslagenCent

/-- § 26 Abs 5 Satz 1: Vergütung des Krankenversicherungsträgers höchstens 0,3 vH der eingehobenen
    Beiträge (abgerundet); Satz 2: als Barauslage nach Abs 3 Z 1 verrechenbar, also nur, wenn im
    Beitrittsvertrag genannt.
    @key p26/abs5/satz1
    @key p26/abs5/satz2 -/
def traegerVerguetungHoechstensCent (eingehobenCent : Nat) : Nat := eingehobenCent * 30 / 10000

/-- § 26 Abs 6 Satz 1: Software- und Investitionskosten dürfen verrechnet werden, sofern vorher im
    Einvernehmen mit den Kassen Notwendigkeit, Zweckmäßigkeit und Kosten festgestellt wurden.
    @key p26/abs6/satz1 -/
def investitionskostenVerrechenbar (vorherImEinvernehmenFestgestellt : Bool) : Wertung :=
  Wertung.ofBool vorherImEinvernehmenFestgestellt

/-- § 26 Abs 6 Satz 2: Ersatz im Verhältnis der Marktanteile (in Basispunkten), abgerundet.
    @key p26/abs6/satz2 -/
def kostenanteilCent (kostenCent marktanteilBp : Nat) : Nat := kostenCent * marktanteilBp / 10000

/-- § 26 Abs 6 Satz 2: Die Kassen ersetzen „ab Rechnungslegung binnen einem Monat“. Das Fristende
    rückt an freien Tagen (`inFrist`).
    @key p26/abs6/satz2 -/
def kostenersatzRechtzeitig (k : Fristkalender) (rechnungslegung bezahlt : Datum) : Wertung :=
  inFrist k (rechnungslegung.plusMonate 1) bezahlt

/-! ## Sätze und Beispiele -/

/-- Kein Übertragungswert führt zu mehr als 500 Euro; darunter sind es 1,5 vH. -/
theorem bmsvg_alt_hoechstens (w : Nat) : altKostenHoechstensCent w ≤ 50000 := by
  unfold altKostenHoechstensCent; omega

/-- Von der Auszahlung dürfen Bankspesen abgehen, Verwaltungskosten nicht. -/
theorem bmsvg_spesen_duerfen :
    ueberwiesenCent 100000 200 = 99800 ∧ verwaltungskostenBeimAuszahlenZulaessig 0 = .ja ∧
    verwaltungskostenBeimAuszahlenZulaessig 1 = .nein := by decide

/-- Die Höchstsätze sinken mit 2028. -/
theorem bmsvg_kosten_ab_2028 :
    spanneBp ⟨2027, 12, 31⟩ = some (100, 350) ∧ spanneBp ⟨2028, 1, 1⟩ = some (0, 250) ∧
    vermoegenSatzBp 2027 = some 80 ∧ vermoegenSatzBp 2028 = some 60 := by decide

example :
    spanneBp ⟨2002, 12, 31⟩ = none ∧ spanneBp ⟨2003, 1, 1⟩ = some (100, 350) ∧
    satzZulaessig ⟨2026, 1, 1⟩ 99 = .nein ∧ satzZulaessig ⟨2026, 1, 1⟩ 100 = .ja ∧
    satzZulaessig ⟨2026, 1, 1⟩ 350 = .ja ∧ satzZulaessig ⟨2026, 1, 1⟩ 351 = .nein ∧
    satzZulaessig ⟨2028, 1, 1⟩ 0 = .ja ∧ satzZulaessig ⟨2028, 1, 1⟩ 251 = .nein ∧
    satzZulaessig ⟨2002, 1, 1⟩ 200 = .offen ∧ satzEinheitlich [] = true ∧
    satzEinheitlich [150, 150] = true ∧ satzEinheitlich [150, 151] = false ∧
    abzugSpanneCent ⟨2026, 6, 1⟩ 4590 = some (46, 160) ∧ abzugSpanneCent ⟨2028, 6, 1⟩ 4590 = some (0, 114) ∧
    abzugSpanneCent ⟨2001, 6, 1⟩ 4590 = none := by decide

example :
    altKostenHoechstensCent 1000000 = 15000 ∧ altKostenHoechstensCent 3333300 = 49999 ∧
    altKostenHoechstensCent 3333400 = 50000 ∧ altKostenHoechstensCent 99 = 1 ∧
    altKostenHoechstensCent 66 = 0 ∧ barauslagenVerrechenbar true = .ja ∧ barauslagenVerrechenbar false = .nein ∧
    vermoegenSatzBp 2002 = none ∧ vermoegenSatzBp 2003 = some 100 ∧ vermoegenSatzBp 2004 = some 100 ∧
    vermoegenSatzBp 2005 = some 80 ∧ vermoegenHoechstensCent 2026 100001 = some 800 ∧
    vermoegenHoechstensCent 2002 100000 = none ∧ ausErtraegenCent 800 500 = 500 ∧
    ausErtraegenCent 800 900 = 800 ∧ ausErtraegenCent 800 (-100) = 0 ∧ forderungCent 800 500 = 300 ∧
    forderungCent 800 900 = 0 ∧ forderungCent 800 (-100) = 800 := by decide

example :
    traegerVerguetungHoechstensCent 100000 = 300 ∧ traegerVerguetungHoechstensCent 333 = 0 ∧
    investitionskostenVerrechenbar true = .ja ∧ investitionskostenVerrechenbar false = .nein ∧
    kostenanteilCent 100000 2500 = 25000 ∧ kostenanteilCent 100 33 = 0 := by decide

/-- Ein Monat ab Rechnungslegung; fällt das Ende auf einen freien Tag, zählt der nächste Werktag. -/
theorem bmsvg_kostenersatz_binnen_monat :
    kostenersatzRechtzeitig argKalender ⟨2026, 3, 2⟩ ⟨2026, 4, 2⟩ = .ja ∧
    kostenersatzRechtzeitig argKalender ⟨2026, 3, 2⟩ ⟨2026, 4, 3⟩ = .nein ∧
    kostenersatzRechtzeitig argKalender ⟨2026, 4, 1⟩ ⟨2026, 5, 4⟩ = .ja ∧
    kostenersatzRechtzeitig argKalender ⟨2026, 4, 1⟩ ⟨2026, 5, 5⟩ = .nein := by decide +kernel

/-- Rundung an großen Beträgen. -/
example :
    abzugSpanneCent ⟨2026, 1, 1⟩ 100000000 = some (1000000, 3500000) ∧
    vermoegenHoechstensCent 2026 1000000000 = some 8000000 ∧
    traegerVerguetungHoechstensCent 100000000 = 300000 := by decide

end AustrianLawLean.BMSVG.Kassenkosten26

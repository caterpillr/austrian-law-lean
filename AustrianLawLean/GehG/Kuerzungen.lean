import AustrianLawLean.GehG.Bezuege
import AustrianLawLean.VBG.Entlohnung
import AustrianLawLean.Grundlagen.Wertung

/-!
# GehG 1956 §§ 12c bis 12g, 12j, 13c: Entfall, Kürzung und Teilbezug

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Gehaltsgesetz 1956 (GehG 1956, Gesetzesnummer `10008163`) § 12c (`NOR40265632`), § 12d (`NOR40031034`), § 12e (`NOR40274313`), § 12f (`NOR40133915`), § 12g (`NOR40133916`), § 12j (`NOR40212223`), § 13c (`NOR40212220`).

Zitate:
* **§ 12c GehG** (`p12c/abs1/z2`): „wenn der Beamte eigenmächtig länger als drei Tage dem Dienst fernbleibt, ohne einen ausreichenden Entschuldigungsgrund nachzuweisen, für die Gesamtdauer der ungerechtfertigten Abwesenheit vom Dienst;“
* **§ 12c GehG** (`p12c/abs2/satz1`): „In den Fällen des Abs. 1 ist für jeden Kalendertag vom ersten Tag der ungerechtfertigten Abwesenheit bzw. des Karenzurlaubes bis zum Tag des Wiederantrittes des Dienstes der verhältnismäßige Teil des Monatsbezuges abzuziehen.“
* **§ 12d GehG** (`p12d/abs1/satz1`): „Eine dem Beamten unter anteiliger Kürzung der Bezüge gewährte Dienstfreistellung gemäß § 17 Abs. 1 BDG 1979 bewirkt eine Kürzung der Dienstbezüge, die dem prozentuellen Ausmaß der Dienststunden entspricht, die im betreffenden Kalenderjahr durch die Dienstfreistellung entfallen sollen, mindestens jedoch im Ausmaß von 25% dieser Dienstbezüge.“
* **§ 12e GehG** (`p12e/abs2/s1/satz1`): „aus gesundheitlichen Gründen, die in der Person der Lehrperson liegen, herabgesetzt ist, gebührt im Ausmaß von 75%.“
* **§ 12g GehG** (`p12g/abs1/satz1`): „Für die Dauer der Rahmenzeit nach § 78e BDG 1979 gebührt dem Beamten der Monatsbezug in dem Ausmaß, das“
* **§ 12j GehG** (`p12j/t1`): „Einer Beamtin oder einem Beamten, der oder dem eine Herabsetzung der regelmäßigen Wochendienstzeit nach § 50f BDG 1979 (Wiedereingliederungsteilzeit) gewährt wurde, gebührt der Monatsbezug in jenem Ausmaß, das der Beamtin oder dem Beamten bei Anwendung des § 13c gebühren würde, mindestens jedoch im tatsächlichen Beschäftigungsausmaß.“
* **§ 13c GehG** (`p13c/abs1`): „Ist der Beamte durch Unfall (ausgenommen Dienstunfall) oder durch Krankheit an der Dienstleistung verhindert, gebührt dem Beamten ab einer Dauer der Dienstverhinderung von 182 Kalendertagen der Monatsbezug in der Höhe von 80% des Ausmaßes, das dem Beamten ohne diese Dienstverhinderung gebührt hätte.“
* **§ 13c GehG** (`p13c/abs3`): „Die Kürzung gemäß Abs. 1 vermindert sich um 80% der Bemessungsbasis gemäß Abs. 4, höchstens jedoch um das Gesamtausmaß der Kürzung gemäß Abs. 1.“
* **§ 13c GehG** (`p13c/abs5/satz1`): „Die Verringerung des Monatsbezuges wird mit dem Tag des Beginns der jeweiligen Dienstverhinderung, frühestens aber mit dem auf den Ablauf der im Abs. 1 angeführten Frist von 182 Kalendertagen folgenden Tag, bis einschließlich zu dem Tag wirksam, der dem Tag des Wiederantritts des Dienstes unmittelbar vorangeht.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Die Teilbeschäftigung nach § 12e Abs 1 rechnet `GehG.Bezuege.teilbezug`, die Vertretungsabgeltung `VBG.Entlohnung.vertretungsabgeltung` (§ 21 Abs 2 VBG verweist auf § 12f).

## Rechtsprechung

Abgefragt: `ris.py judikatur "GehG §13c" --gericht Vwgh --text` (46 Treffer, die ersten zehn gelesen).
* **VwGH Ra 2022/12/0024 (ECLI:AT:VWGH:2023:RA2022120024.L01):** »Die Dienstfreistellung steht einer Bezugskürzung gemäß § 13c Abs. 1 und 2 GehG 1956 entgegen.« Eingabe `dienstfreigestellt`.
* **VwGH Ra 2023/12/0034 (ECLI:AT:VWGH:2024:RA2023120034.L01):** »Die Bemessung der Bezüge nach § 13c Abs. 1 GehG 1956 hat zeitraumbezogen zu erfolgen«.
* **VwGH Ra 2021/12/0063 (ECLI:AT:VWGH:2023:RA2021120063.L01):** Ob eine Verhinderung vorliegt, ist am zugewiesenen Arbeitsplatz zu beurteilen (Eingabe `verhindert`).
* §§ 12c bis 12g, 12j: nicht abgefragt.

## Spannungen

**Wortlaut:** § 12c Abs 2 und § 13c Abs 5 sagen ‚verhältnismäßiger Teil‘, ohne den Teiler zu nennen (Kalendertage des Monats oder 30); das Modell führt den Teiler als Eingabe.

## Befunde

* Die Kürzung bei Krankheit wirkt ab dem 183. Kalendertag (`gehg_kuerzung_ab_tag_183`).
* Entfallen Zulagen während der Krankheit, geht die Kürzung um 80 Prozent davon zurück (`gehg_krankenbezug`).

## Annahmen

Beträge in ganzen Cent, kaufmännisch gerundet (§ 7 Abs 3). Personenkreis: Beamtinnen und Beamte des Bundes (Dienststand).

## Nicht modelliert

* Die Mindestsätze der Ergänzungszulagenverordnung zum PG 1965 (Eingabe).
* Die ASVG-Richtsätze bei § 12c Abs 6 (Eingabe).
* § 15 Abs 5 (Ruhen pauschalierter Nebengebühren) bei der Vertretungsabgeltung: Eingabe `ruht`.
@nicht-modelliert p12f/abs3/satz4: Auszahlung mit dem Monatsbezug ohne Rechenfolge
@nicht-modelliert p12g/abs6/satz2: Anmerkung zum aufgehobenen Abs 7, kein Normtext
@nicht-modelliert p13c/abs6/satz2: Anwendung der PG-Bestimmungen auf die Ergänzungszulage

Mutation: 189 von 190 gültigen Mutanten getötet. Der Überlebende (`<` zu `≤` in `minderungAuslastung`) ist gleichwertig, weil bei Gleichheit 0 herauskommt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 12c bis 12g, 12j, 13c GehG 1956, VwGH Ra 2022/12/0024 | `gehg_entfall_gruende`, `gehg_entfall_monat`, `gehg_angehoerigenleistung_deckel`, `gehg_mandat_kuerzung`, `gehg_teilbeschaeftigung`, `gehg_vertretung_ruht`, `gehg_sabbatical`, `gehg_kuerzung_ab_tag_183`, `gehg_krankenbezug`

namespace AustrianLawLean.GehG.Kuerzungen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Datum
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.GehG.Bezuege

/-! ## Entfall der Bezüge (§ 12c) -/

/-- Grund eines Entfalls nach § 12c Abs 1. -/
inductive Entfallgrund where
  /-- Z 1: Karenzurlaub oder Karenz. -/
  | karenz
  /-- Z 2: eigenmächtiges Fernbleiben ohne ausreichenden Entschuldigungsgrund; Dauer in Tagen. -/
  | fernbleiben (tage : Nat)
  /-- Z 3: Vollzug einer Freiheitsstrafe wegen Vorsatztat oder der zugleich angeordneten freiheitsentziehenden Maßnahme; `hausarrest`. -/
  | freiheitsstrafe (hausarrest : Bool)
  /-- Z 4: Tätigkeitsverbot nach § 220b StGB. -/
  | taetigkeitsverbot
  /-- Keiner der Gründe. -/
  | keiner
  deriving DecidableEq, Repr

/-- § 12c Abs 1 GehG: Entfallen die Bezüge? Fernbleiben erst bei mehr als drei Tagen (dann für die gesamte Abwesenheit); Hausarrest lässt den Entfall der
    Z 3 nicht eintreten. Nur bei Beamtinnen und Beamten des Dienststandes.
    @key p12c/abs1/satz1 @key p12c/abs1/z1 @key p12c/abs1/z2 @key p12c/abs1/z3/satz1 @key p12c/abs1/z3/satz2 @key p12c/abs1/z4 -/
def entfaellt (beamter : Bool) (g : Entfallgrund) : Option Bool :=
  if !beamter then none
  else some (match g with
    | .karenz => true
    | .fernbleiben t => decide (3 < t)
    | .freiheitsstrafe h => !h
    | .taetigkeitsverbot => true
    | .keiner => false)

/-- Befund (alle Gründe): Drei Tage Fernbleiben lassen die Bezüge nicht entfallen, vier schon; der elektronisch überwachte Hausarrest nicht. -/
theorem gehg_entfall_gruende :
    entfaellt true .karenz = some true ∧ entfaellt true (.fernbleiben 3) = some false ∧ entfaellt true (.fernbleiben 4) = some true ∧
    entfaellt true (.freiheitsstrafe false) = some true ∧ entfaellt true (.freiheitsstrafe true) = some false ∧
    entfaellt true .taetigkeitsverbot = some true ∧ entfaellt true .keiner = some false ∧ entfaellt false .karenz = none := by decide

/-- § 12c Abs 2 Satz 1 und 2 GehG: Der Monatsbezug in Cent bei `entfallTage` Kalendertagen Entfall im Monat: für jeden Tag der verhältnismäßige Teil; ein
    ganzer Kalendermonat entfällt. `teiler` ist die Zahl der Tage, nach der der verhältnismäßige Teil bemessen wird (der Text nennt sie nicht; Kalendertage
    des Monats oder 30 sind Lesarten). Kaufmännisch gerundet.
    @key p12c/abs2/satz1 @key p12c/abs2/satz2 -/
def bezugBeiEntfall (monatsbezug entfallTage monatsTage teiler : Nat) : Option Nat :=
  if monatsTage ≤ entfallTage then some 0
  else if teiler = 0 then none
  else some (monatsbezug - min monatsbezug (rundeKaufm (monatsbezug * entfallTage) teiler))

/-- Befund: Ein ganzer Kalendermonat entfällt ganz, auch bei 28 Tagen und Teiler 30. Beispiel: 10 Tage von 30 bei 3 000 Euro ergeben 2 000 Euro, nach
    Teiler 31 (Kalendertage) 2 032,26 Euro. -/
theorem gehg_entfall_monat :
    bezugBeiEntfall 300000 28 28 30 = some 0 ∧ bezugBeiEntfall 300000 10 30 30 = some 200000 ∧ bezugBeiEntfall 300000 10 31 31 = some 203226 ∧
    bezugBeiEntfall 300000 10 30 0 = none ∧ bezugBeiEntfall 300000 30 31 30 = some 0 := by decide

/-- § 12c Abs 2 Satz 3: Bereits ausbezahlte, nicht gebührende Bezüge sind hereinzubringen.
    @key p12c/abs2/satz3 -/
def hereinzubringen (ausbezahlt gebuehrt : Nat) : Nat := ausbezahlt - gebuehrt

/-- § 12c Abs 3 GehG: Ist im Fall des Karenzurlaubs die Beamtin oder der Beamte am Dienstantritt nach dessen Ende unverschuldet verhindert, tritt an die
    Stelle des Wiederantritts der auf das Ende folgende Arbeitstag.
    @key p12c/abs3 -/
def wiederantrittstag (unverschuldetVerhindert : Bool) (tatsaechlich : Datum) (folgenderArbeitstag : Datum) : Datum :=
  if unverschuldetVerhindert then folgenderArbeitstag else tatsaechlich

example : hereinzubringen 300000 200000 = 100000 ∧ hereinzubringen 200000 300000 = 0 ∧
    wiederantrittstag true ⟨2027, 6, 10⟩ ⟨2027, 6, 1⟩ = ⟨2027, 6, 1⟩ ∧
    wiederantrittstag false ⟨2027, 6, 10⟩ ⟨2027, 6, 1⟩ = ⟨2027, 6, 10⟩ := by decide

/-- Die Außerdienststellungen und Dienstfreistellungen des § 12c Abs 4. -/
inductive Freistellungsgrund where
  | bdg17Abs3Oder4 | bdg19 | bdg78b | bdg78dAbs1Z3 | bdg78f
  /-- Ein anderer Grund. -/
  | anderer
  deriving DecidableEq, Repr

/-- § 12c Abs 4 GehG: Die Dienstbezüge (auch Mehrleistungsgeld) entfallen für die Dauer; für andere Gründe sagt Abs 4 nichts. Abs 2 gilt sinngemäß
    (`bezugBeiEntfall`).
    @key p12c/abs4 -/
def entfaelltNachAbs4 : Freistellungsgrund → Wertung
  | .anderer => .offen
  | _ => .ja

/-- § 12c Abs 5 Satz 1 und 2 GehG: Universitätsprofessorinnen und -professoren oder -dozentinnen und -dozenten, die dem Europäischen Parlament oder der
    Kommission angehören, können für Forschung, Lehre und Prüfungen Dienstbezüge erwerben, höchstens 25 % der Bezüge ohne Außerdienststellung.
    @key p12c/abs5/satz1 @key p12c/abs5/satz2 -/
def bezuegeAusLehre (universitaetsAngehoeriger mandatEuOrgan : Bool) (leistungswert ohneAusserdienststellung : Nat) : Option Nat :=
  if universitaetsAngehoeriger && mandatEuOrgan then some (min leistungswert (ohneAusserdienststellung * 25 / 100)) else none

example : entfaelltNachAbs4 .bdg17Abs3Oder4 = .ja ∧ entfaelltNachAbs4 .bdg19 = .ja ∧ entfaelltNachAbs4 .bdg78b = .ja ∧
    entfaelltNachAbs4 .bdg78dAbs1Z3 = .ja ∧ entfaelltNachAbs4 .bdg78f = .ja ∧ entfaelltNachAbs4 .anderer = .offen ∧
    bezuegeAusLehre true true 200000 600000 = some 150000 ∧ bezuegeAusLehre true true 90000 600000 = some 90000 ∧
    bezuegeAusLehre true false 90000 600000 = none ∧ bezuegeAusLehre false true 90000 600000 = none := by decide

/-- § 12c Abs 6 Satz 1 bis 3 GehG: Während des Entfalls wegen Freiheitsstrafe (Abs 1 Z 3) bekommen Angehörige, die im Todesfall Anspruch auf
    Hinterbliebenenversorgung hätten, Geldleistungen in Höhe der ASVG-Richtsätze (§ 293 Abs 1 lit b und c, Eingabe), zusammen höchstens die Bezüge; die
    eigene Strafhaft einer angehörigen Person lässt ihre Leistung ruhen. Paare aus Richtsatz in Cent und eigener Strafhaft. Gesamtbetrag in Cent.
    @key p12c/abs6/satz1 @key p12c/abs6/satz2 @key p12c/abs6/satz3 -/
def angehoerigenleistung (entfallWegenFreiheitsstrafe : Bool) (bezuege : Nat) (angehoerige : List (Nat × Bool)) : Nat :=
  if !entfallWegenFreiheitsstrafe then 0
  else min bezuege (((angehoerige.filter fun p => !p.2).map (·.1)).sum)

/-- Befund: Die Summe übersteigt die Bezüge nie; die Leistung einer selbst in Strafhaft befindlichen angehörigen Person ruht. -/
theorem gehg_angehoerigenleistung_deckel (e : Bool) (b : Nat) (a : List (Nat × Bool)) : angehoerigenleistung e b a ≤ b := by
  unfold angehoerigenleistung
  cases e <;> simp [Nat.min_le_left]

example : angehoerigenleistung true 300000 [(130000, false), (50000, false)] = 180000 ∧
    angehoerigenleistung true 300000 [(130000, false), (50000, true)] = 130000 ∧ angehoerigenleistung true 100000 [(130000, false)] = 100000 ∧
    angehoerigenleistung false 300000 [(130000, false)] = 0 := by decide

/-! ## Dienstfreistellung und Mandat (§ 12d) -/

/-- § 12d Abs 1 Satz 1 und Abs 2, 3 GehG: Kürzung der Dienstbezüge in Prozent bei Dienstfreistellung nach § 17 Abs 1 BDG: der Anteil der entfallenden
    Dienststunden, mindestens 25 %; Über- und Unterschreitung im Durchrechnungszeitraum erhöhen oder mindern, nie unter 25 %.
    @key p12d/abs1/satz1 @key p12d/abs2/satz1 @key p12d/abs3/satz1 -/
def kuerzungProzent (entfallProzent : Nat) : Nat := max 25 entfallProzent

/-- § 12d Abs 2 Satz 2 und Abs 3 Satz 2 GehG: Nachzahlung (bei Unterschreitung) oder Ersatz (bei Überschreitung) in Cent aus dem festgelegten und dem
    tatsächlichen Anteil an den Dienstbezügen `bezuege` des Durchrechnungszeitraums. Übergenüsse sind auch bei gutem Glauben zu ersetzen.
    @key p12d/abs2/satz2 @key p12d/abs3/satz2 -/
def abrechnung (festgelegt tatsaechlich bezuege : Nat) : Int :=
  (Int.ofNat (rundeKaufm (bezuege * kuerzungProzent festgelegt) 100)) - (Int.ofNat (rundeKaufm (bezuege * kuerzungProzent tatsaechlich) 100))

/-- Befund: 10 % Entfall kürzen um 25 %, 40 % um 40 %; tatsächlich weniger führt zur Nachzahlung (positiv), mehr zur Forderung (negativ). -/
theorem gehg_mandat_kuerzung :
    kuerzungProzent 10 = 25 ∧ kuerzungProzent 25 = 25 ∧ kuerzungProzent 40 = 40 ∧ abrechnung 40 30 100000 = 10000 ∧
    abrechnung 30 40 100000 = -10000 ∧ abrechnung 30 10 100000 = 5000 := by decide

/-- § 12d Abs 1 Satz 2 bis 4 GehG: Abgeordnete zum Nationalrat, Bundesrat oder Landtag, die weder dienstfrei noch außer Dienst gestellt sind, erhalten
    um 25 % gekürzte Dienstbezüge; Reisegebühren sind von der Kürzung ausgenommen. `none`: der Fall ist nicht geregelt.
    @key p12d/abs1/satz2 @key p12d/abs1/satz4 -/
def kuerzungAbgeordnete (mandat dienstfreiOderAusserDienst : Bool) (dienstbezuege reisegebuehren : Nat) : Option Nat :=
  if mandat && !dienstfreiOderAusserDienst then some (dienstbezuege - rundeKaufm (dienstbezuege * 25) 100 + reisegebuehren) else none

/-- § 12d Abs 4 Satz 1 und 2 GehG: Dienstbezüge sind alle Geldleistungen außer denen für zeit- oder mengenmäßige Mehrleistungen; diese gebühren nur, wenn
    die volle Wochendienstleistung (oder nach Abs 5 die durchschnittliche Auslastung) überschritten wird.
    @key p12d/abs4/satz1 @key p12d/abs4/satz2 -/
def mehrleistungGebuehrt (geleisteteStunden vollOderAuslastung : Nat) : Bool := decide (vollOderAuslastung < geleisteteStunden)

/-- § 12d Abs 5 Satz 1 und 2 GehG: Ohne gesetzliche Wochenarbeitszeit ist die durchschnittliche Auslastung maßgebend; verhindert das Mandat die volle
    Erfüllung, mindern sich die Bezüge im Ausmaß der Unterschreitung (Prozent).
    @key p12d/abs5/satz1 @key p12d/abs5/satz2 -/
def minderungAuslastung (mandatVerhindert : Bool) (auslastung tatsaechlich : Nat) : Nat :=
  if mandatVerhindert && tatsaechlich < auslastung then (auslastung - tatsaechlich) * 100 / auslastung else 0

example : kuerzungAbgeordnete true false 400000 5000 = some 305000 ∧ kuerzungAbgeordnete true true 400000 5000 = none ∧
    kuerzungAbgeordnete false false 400000 5000 = none ∧ mehrleistungGebuehrt 41 40 = true ∧ mehrleistungGebuehrt 40 40 = false ∧
    minderungAuslastung true 40 30 = 25 ∧ minderungAuslastung false 40 30 = 0 ∧ minderungAuslastung true 40 45 = 0 ∧ minderungAuslastung true 100 0 = 100 := by decide

/-! ## Teilbeschäftigung (§ 12e) -/

/-- § 12e Abs 1 Satz 1, Z 1 bis 3 und Satz 2 GehG: Ist ein Grund für die aliquote Kürzung gegeben, der Monatsbezug nach dem Anteil (`teilbezug`). Bei
    ungleichen Wochen eines Kalendervierteljahres ist der Monatsdurchschnitt des Vierteljahres maßgebend (`wochenstunden`, Minuten je Woche).
    @key p12e/abs1/satz1 @key p12e/abs1/z1 @key p12e/abs1/z2 @key p12e/abs1/z3 @key p12e/abs1/s1/satz2 -/
def bezugTeilbeschaeftigt (herabsetzung50 freistellung78 teilzeitMschgVkg : Bool) (monatsbezug : Nat) (wochenMinuten : List Nat) (vollMinuten : Nat) :
    Option Nat :=
  if !(herabsetzung50 || freistellung78 || teilzeitMschgVkg) || wochenMinuten.isEmpty || vollMinuten = 0 then none
  else some (teilbezug monatsbezug wochenMinuten.sum (vollMinuten * wochenMinuten.length))

/-- § 12e Abs 2 GehG: Lehrpersonen mit aus gesundheitlichen Gründen in ihrer Person herabgesetzter Lehrverpflichtung (BLVG, LDG, LLDG): 75 %, bei einem
    Ausmaß über 75 % der Anteil.
    @key p12e/abs2/satz1 @key p12e/abs2/z1 @key p12e/abs2/z2 @key p12e/abs2/z3 @key p12e/abs2/s1/satz1 @key p12e/abs2/s1/satz2 -/
def bezugLehrpersonGesundheit (herabsetzungAusGesundheit : Bool) (anteilProzent monatsbezug : Nat) : Option Nat :=
  if !herabsetzungAusGesundheit then none else some (rundeKaufm (monatsbezug * max 75 anteilProzent) 100)

/-- § 12e Abs 4 GehG: Bleibt die Zulage von der Kürzung unberührt? (Dienstzulagen mit § 58 Abs 7, § 59a Abs 5 oder 5a, § 59b, § 59c, § 60 Abs 6 bis 8, die
    Erzieherzulage und die Lehrzulage nach § 52 Abs 1 bei erfüllten Voraussetzungen.)
    @key p12e/abs4 -/
def zulageUnberuehrt (dienstzulagenGruppe erzieherzulage lehrzulage52 : Bool) : Bool := dienstzulagenGruppe || erzieherzulage || lehrzulage52

/-- § 12e Abs 3 GehG: Die Verminderung wirkt abweichend von § 6 für den Zeitraum der Maßnahme: von ihrem ersten bis zum letzten Tag (ebenso
    § 12d Abs 1 Satz 3 für die Kürzung bei Dienstfreistellung).
    @key p12e/abs3 @key p12d/abs1/satz3 -/
def verminderungWirkt (von_ bis tag : Datum) : Bool := le von_ tag && le tag bis

/-- Befund: Die Kürzung folgt dem Anteil; bei ungleichen Wochen dem Durchschnitt; ohne Grund nach Abs 1 antwortet die Funktion nicht. -/
theorem gehg_teilbeschaeftigung :
    bezugTeilbeschaeftigt true false false 400000 [1200] 2400 = some 200000 ∧ bezugTeilbeschaeftigt false true false 400000 [1200, 2400, 2400] 2400 = some 333333 ∧
    bezugTeilbeschaeftigt false false true 400000 [1800] 2400 = some 300000 ∧ bezugTeilbeschaeftigt false false false 400000 [1200] 2400 = none ∧
    bezugTeilbeschaeftigt true false false 400000 [] 2400 = none ∧ bezugTeilbeschaeftigt true false false 400000 [1200] 0 = none ∧
    bezugLehrpersonGesundheit true 50 400000 = some 300000 ∧ bezugLehrpersonGesundheit true 75 400000 = some 300000 ∧
    bezugLehrpersonGesundheit true 90 400000 = some 360000 ∧ bezugLehrpersonGesundheit false 90 400000 = none := by decide

example : zulageUnberuehrt true false false = true ∧ zulageUnberuehrt false true false = true ∧ zulageUnberuehrt false false true = true ∧
    zulageUnberuehrt false false false = false ∧ verminderungWirkt ⟨2027, 3, 1⟩ ⟨2027, 3, 31⟩ ⟨2027, 3, 1⟩ = true ∧
    verminderungWirkt ⟨2027, 3, 1⟩ ⟨2027, 3, 31⟩ ⟨2027, 3, 31⟩ = true ∧ verminderungWirkt ⟨2027, 3, 1⟩ ⟨2027, 3, 31⟩ ⟨2027, 4, 1⟩ = false ∧
    verminderungWirkt ⟨2027, 3, 1⟩ ⟨2027, 3, 31⟩ ⟨2027, 2, 28⟩ = false := by decide

/-! ## Vertretungsabgeltung (§ 12f) -/

/-- § 12f Abs 1 bis 3 GehG: Die Vertretungsabgeltung je Stellvertreterin und Stellvertreter in Cent; dieselbe Rechnung wie für Vertragsbedienstete
    (`VBG.Entlohnung.vertretungsabgeltung`, § 21 Abs 2 VBG verweist auf § 12f). Nur Beamtinnen und Beamte mit Vorgesetztenfunktion als vertretene Person.
    Mit dem Monatsbezug auszuzahlen (Satz 4).
    @key p12f/abs1/satz1 @key p12f/abs1/satz2 @key p12f/abs2/satz1 @key p12f/abs2/satz2 @key p12f/abs3/satz1 @key p12f/abs3/satz2
    @key p12f/abs3/satz3 -/
def vertretungsabgeltungBeamte (v : VBG.Entlohnung.Vertretung) : Nat := VBG.Entlohnung.vertretungsabgeltung v

/-- Befund: Solange die Abgeltung ruht (Monatsbezug entfällt oder lange Abwesenheit), gebührt nichts. -/
theorem gehg_vertretung_ruht (v : VBG.Entlohnung.Vertretung) (h : v.ruht = true) : vertretungsabgeltungBeamte v = 0 := by
  simp [vertretungsabgeltungBeamte, VBG.Entlohnung.vertretungsabgeltung, h]

/-! ## Sabbatical (§ 12g) -/

/-- § 12g Abs 1 GehG: Monatsbezug während der Rahmenzeit nach § 78e BDG: der besoldungsrechtlichen Stellung und dem Anteil der Dienstleistungszeit an der
    gesamten Rahmenzeit entsprechend (Monate).
    @key p12g/abs1/satz1 @key p12g/abs1/z1 @key p12g/abs1/z2 @key p12g/abs1/s1 -/
def sabbaticalBezug (monatsbezug dienstMonate rahmenMonate : Nat) : Option Nat :=
  if rahmenMonate = 0 || rahmenMonate < dienstMonate then none else some (rundeKaufm (monatsbezug * dienstMonate) rahmenMonate)

example : sabbaticalBezug 300000 1 1 = some 300000 := by decide

/-- § 12g Abs 3 Satz 1 GehG: Bei geändertem Beschäftigungsausmaß höchstens der Bezug, der der tatsächlichen Wochendienstzeit entspricht.
    @key p12g/abs3/satz1 -/
def sabbaticalBezugGedeckelt (aufgeteilt entsprechendTatsaechlich : Nat) : Nat := min aufgeteilt entsprechendTatsaechlich

/-- § 12g Abs 2 GehG: Nebengebühren, Vergütungen, Funktions- und Verwendungsabgeltungen während der Dienstleistungszeit wie ohne Sabbatical, während der
    Freistellung nicht (ausgenommen Kinderzuschuss und Jubiläumszuwendung).
    @key p12g/abs2/satz1 @key p12g/abs2/satz2 -/
def nebenansprueche (freistellungsphase : Bool) (ohneSabbatical kinderzuschussUndJubilaeum : Nat) : Nat :=
  if freistellungsphase then kinderzuschussUndJubilaeum else ohneSabbatical + kinderzuschussUndJubilaeum

/-- § 12g Abs 3 Satz 2 und 3, Abs 4 Satz 1, 3 GehG: Bei vorzeitiger Beendigung werden die Bezüge nach der erbrachten Dienstleistung neu berechnet; eine
    Forderung des Bundes kann nicht mit gutem Glauben abgewehrt werden. Forderung in Cent (0, wenn nichts überzahlt ist).
    @key p12g/abs3/satz2 @key p12g/abs3/satz3 @key p12g/abs4/satz1 @key p12g/abs4/satz3 -/
def forderungBeiAbbruch (bezogen neuBerechnet : Nat) : Nat := bezogen - neuBerechnet

/-- § 12g Abs 4 Satz 2, 4 bis 6 GehG: Hereinbringung durch Abzug; ist das nicht möglich, Bescheid und Vollstreckung nach dem VVG; ohne Bezüge wegen
    Karenz auf Antrag Stundung.
    @key p12g/abs4/satz2 @key p12g/abs4/satz4 @key p12g/abs4/satz5 @key p12g/abs4/satz6 -/
def forderungsweg (abzugMoeglich karenzOhneBezuege antragAufStundung : Bool) : String :=
  if karenzOhneBezuege && antragAufStundung then "gestundet bis zum Wiederantritt"
  else if abzugMoeglich then "Abzug" else "Bescheid, Vollstreckung nach dem VVG"

/-- § 12g Abs 5 Z 2, 3 und Abs 6 GehG: Dienst- und Ergänzungszulagen nach Abschnitt V, Erzieherzulage und Dienstzulage nach § 52 Abs 1 werden bei
    Lehrpersonen nicht aliquotiert und während der Freistellung nicht gezahlt. Z 1: An die Stelle der Wochendienstzeit tritt die Lehrverpflichtung.
    @key p12g/abs5/satz1 @key p12g/abs5/z1 @key p12g/abs5/z2 @key p12g/abs5/z3 @key p12g/abs6/satz1 -/
def sabbaticalZulageLehrperson (freistellungsphase : Bool) (zulage : Nat) : Nat := if freistellungsphase then 0 else zulage

/-- Befund: Dreiviertel Dienstleistung in einer Rahmenzeit von vier Jahren ergibt drei Viertel des Bezugs. -/
theorem gehg_sabbatical :
    sabbaticalBezug 400000 36 48 = some 300000 ∧ sabbaticalBezug 400000 48 48 = some 400000 ∧ sabbaticalBezug 400000 49 48 = none ∧
    sabbaticalBezug 400000 1 0 = none ∧ sabbaticalBezugGedeckelt 300000 250000 = 250000 ∧ sabbaticalBezugGedeckelt 300000 350000 = 300000 ∧
    nebenansprueche true 5000 1560 = 1560 ∧ nebenansprueche false 5000 1560 = 6560 ∧ forderungBeiAbbruch 900 700 = 200 ∧
    forderungBeiAbbruch 700 900 = 0 ∧ sabbaticalZulageLehrperson false 7000 = 7000 ∧ sabbaticalZulageLehrperson true 7000 = 0 := by decide

example : forderungsweg true false false = "Abzug" ∧ forderungsweg false false false = "Bescheid, Vollstreckung nach dem VVG" ∧
    forderungsweg true true true = "gestundet bis zum Wiederantritt" ∧ forderungsweg false true false = "Bescheid, Vollstreckung nach dem VVG" := by decide

/-! ## Krankheit und Unfall (§ 13c) und Wiedereingliederungsteilzeit (§ 12j) -/

/-- § 13c Abs 4 Satz 1 und 2 GehG: Bemessungsbasis: entfallende Zulagen, Vergütungen, Abgeltungen und Nebengebühren (ohne Sonderzahlung und ohne §§ 12f
    Abs 2, 19, 20b, 20c); bei nicht pauschalierten Nebengebühren ein Zwölftel der letzten zwölf Monate vor Beginn des ersten Krankenstandes.
    @key p13c/abs4/satz1 @key p13c/abs4/satz2 -/
def bemessungsbasis (pauschaliertOderZulagen nichtPauschaliertZwoelfMonate : Nat) : Nat :=
  pauschaliertOderZulagen + rundeKaufm nichtPauschaliertZwoelfMonate 12

/-- § 13c Abs 2 GehG: Eine neue Verhinderung innerhalb von sechs Monaten nach dem Wiederantritt durch Krankheit (gleich welche) oder infolge desselben Unfalls
    gilt als Fortsetzung. Abs 2a: Der Antritt bei Wiedereingliederungsteilzeit ist kein Wiederantritt.
    @key p13c/abs2 -/
def fortsetzung (krankheit desselbenUnfalls : Bool) (wiederantritt neuerBeginn : Datum) : Bool :=
  (krankheit || desselbenUnfalls) && le neuerBeginn (plusMonate wiederantritt 6)

/-- § 13c Abs 2a GehG: Zeiten einer Wiedereingliederungsteilzeit zählen zu den 182 Tagen, außer bei Wiedereingliederungsteilzeit nach einem Dienstunfall.
    @key p13c/abs2a -/
def tageZuZaehlen (verhinderungsTage teilzeitTage : Nat) (teilzeitNachDienstunfall : Bool) : Nat :=
  verhinderungsTage + if teilzeitNachDienstunfall then 0 else teilzeitTage

/-- Angaben zum Monatsbezug während einer Dienstverhinderung. -/
structure Verhinderung where
  /-- Beamtin oder Beamter des Dienststandes. -/
  beamter : Bool
  /-- Durch Krankheit oder Unfall an der Dienstleistung verhindert (rechtliche Beurteilung am zugewiesenen Arbeitsplatz). -/
  verhindert : Wertung
  /-- Dienstunfall (Abs 1 nimmt ihn aus). -/
  dienstunfall : Bool
  /-- Eine Dienstfreistellung liegt vor (nach dem VwGH steht sie der Kürzung entgegen). -/
  dienstfreigestellt : Bool
  /-- Beschäftigungsverbot nach dem MSchG (Abs 8). -/
  beschaeftigungsverbot : Bool
  /-- Abs 9: Bezüge als beurlaubt Geltender waren am Tag des Bescheids schon gekürzt (gilt wie mehr als 182 Tage verhindert). -/
  beurlaubtBereitsGekuerzt : Bool
  /-- Kalendertag der Verhinderung, mit den nach Abs 2 zusammengezählten. -/
  tagDerVerhinderung : Nat

/-- § 13c Abs 1, Abs 5 Satz 1, Abs 8 Satz 1 und Abs 9 GehG: Wirkt am Tag die Kürzung? Ab dem Tag nach dem Ablauf von 182 Kalendertagen, nicht bei
    Dienstunfall, Beschäftigungsverbot oder Dienstfreistellung. `none`: nicht zu beantworten (nicht Beamtin, Verhinderung offen).
    @key p13c/abs1 @key p13c/abs5/satz1 @key p13c/abs8/satz1 @key p13c/abs9 -/
def gekuerzt (v : Verhinderung) : Option Bool :=
  if !v.beamter then none
  else if v.beschaeftigungsverbot || v.dienstfreigestellt then some false
  else if v.beurlaubtBereitsGekuerzt then some true
  else if v.dienstunfall then some false
  else match v.verhindert with
    | .ja => some (decide (182 < v.tagDerVerhinderung))
    | .nein => some false
    | .offen => none

/-- Muster: Krankheit, Tag 183. -/
def musterVerhinderung : Verhinderung :=
  { beamter := true, verhindert := .ja, dienstunfall := false, dienstfreigestellt := false, beschaeftigungsverbot := false,
    beurlaubtBereitsGekuerzt := false, tagDerVerhinderung := 183 }

/-- Befund: Die Kürzung wirkt ab dem 183. Tag, nicht am 182.; Dienstunfall, Mutterschutz und Dienstfreistellung schließen sie aus. -/
theorem gehg_kuerzung_ab_tag_183 :
    gekuerzt musterVerhinderung = some true ∧ gekuerzt { musterVerhinderung with tagDerVerhinderung := 182 } = some false ∧
    gekuerzt { musterVerhinderung with dienstunfall := true } = some false ∧ gekuerzt { musterVerhinderung with beschaeftigungsverbot := true } = some false ∧
    gekuerzt { musterVerhinderung with dienstfreigestellt := true } = some false ∧ gekuerzt { musterVerhinderung with verhindert := .nein } = some false ∧
    gekuerzt { musterVerhinderung with verhindert := .offen } = none ∧ gekuerzt { musterVerhinderung with beamter := false } = none ∧
    gekuerzt { musterVerhinderung with beurlaubtBereitsGekuerzt := true, tagDerVerhinderung := 5 } = some true := by decide

/-- § 13c Abs 1 und 3 GehG: Monatsbezug in Cent bei voller Kürzung für den Monat: 80 % des Monatsbezuges ohne Verhinderung, vermindert um die Kürzung, die
    nach Abs 3 um 80 % der Bemessungsbasis zurückgeht (höchstens um die ganze Kürzung).
    @key p13c/abs3 -/
def gekuerzterMonatsbezug (ohneVerhinderung basis : Nat) : Nat :=
  let kuerzung := ohneVerhinderung - rundeKaufm (ohneVerhinderung * 80) 100
  ohneVerhinderung - (kuerzung - min kuerzung (rundeKaufm (basis * 80) 100))

/-- § 13c Abs 5 Satz 2 GehG: Monatsbezug, wenn im Monat nur `tageGekuerzt` von `teiler` Tagen gekürzt sind: verhältnismäßiger Teil der Kürzung. `teiler`
    (Tage des Monats) ist Eingabe, der Text sagt nur verhältnismäßig.
    @key p13c/abs5/satz2 -/
def monatsbezugAnteilig (ohneVerhinderung basis tageGekuerzt teiler : Nat) : Option Nat :=
  if teiler = 0 || teiler < tageGekuerzt then none
  else some (ohneVerhinderung - rundeKaufm ((ohneVerhinderung - gekuerzterMonatsbezug ohneVerhinderung basis) * tageGekuerzt) teiler)

/-- Befund: Ohne entfallende Nebenbezüge sind es 80 %; entfallen Zulagen, geht die Kürzung um 80 % davon zurück, nie über den ungekürzten Bezug hinaus. -/
theorem gehg_krankenbezug :
    gekuerzterMonatsbezug 400000 0 = 320000 ∧ gekuerzterMonatsbezug 400000 50000 = 360000 ∧ gekuerzterMonatsbezug 400000 100000 = 400000 ∧
    gekuerzterMonatsbezug 400000 500000 = 400000 ∧ monatsbezugAnteilig 400000 0 15 30 = some 360000 ∧ monatsbezugAnteilig 400000 0 30 30 = some 320000 ∧
    monatsbezugAnteilig 400000 0 31 30 = none ∧ monatsbezugAnteilig 400000 0 0 0 = none ∧ bemessungsbasis 10000 12000 = 11000 := by decide

/-- § 13c Abs 6 Satz 1 bis 3 GehG: Sinkt der Monatsbezug unter den Mindestsatz der Ergänzungszulagenverordnung zum PG 1965, gebührt der Unterschied,
    höchstens bis zur Höhe der Kürzung (`mindestsatz` ist Eingabe, `none`: nicht bekannt).
    @key p13c/abs6/satz1 @key p13c/abs6/satz3 -/
def ergaenzungMindestsatz (ohneVerhinderung gekuerzt : Nat) (mindestsatz : Option Nat) : Option Nat :=
  mindestsatz.map fun m => min (m - gekuerzt) (ohneVerhinderung - gekuerzt)

/-- § 13c Abs 7 GehG: Übergenüsse aus Abs 1 bis 6 sind in jedem Fall zu ersetzen.
    @key p13c/abs7 -/
def uebergenussImmerErsetzen (ausAbs1bis6 : Bool) : Wertung := if ausAbs1bis6 then .ja else .offen

/-- § 13c Abs 8 Satz 2 GehG: Ein Beschäftigungsverbot beendet die Fristenläufe der Abs 1 bis 6: die Zählung beginnt neu.
    @key p13c/abs8/satz2 -/
def tageNachBeschaeftigungsverbot (tageVorher tageNachher : Nat) (verbotDazwischen : Bool) : Nat :=
  if verbotDazwischen then tageNachher else tageVorher + tageNachher

example : fortsetzung true false ⟨2027, 1, 15⟩ ⟨2027, 7, 15⟩ = true ∧ fortsetzung true false ⟨2027, 1, 15⟩ ⟨2027, 7, 16⟩ = false ∧
    fortsetzung false true ⟨2027, 1, 15⟩ ⟨2027, 2, 1⟩ = true ∧ fortsetzung false false ⟨2027, 1, 15⟩ ⟨2027, 2, 1⟩ = false ∧
    tageZuZaehlen 100 50 false = 150 ∧ tageZuZaehlen 100 50 true = 100 ∧ ergaenzungMindestsatz 200000 120000 (some 150000) = some 30000 ∧
    ergaenzungMindestsatz 200000 180000 (some 250000) = some 20000 ∧ ergaenzungMindestsatz 200000 180000 (some 100000) = some 0 ∧
    ergaenzungMindestsatz 200000 180000 none = none ∧ uebergenussImmerErsetzen true = .ja ∧ uebergenussImmerErsetzen false = .offen ∧
    tageNachBeschaeftigungsverbot 100 20 true = 20 ∧ tageNachBeschaeftigungsverbot 100 20 false = 120 := by decide +kernel

/-- § 12j GehG: Bei Wiedereingliederungsteilzeit (§ 50f BDG) gebührt der Monatsbezug in dem Ausmaß, das § 13c gebührte (`nach13c`), mindestens jedoch im
    tatsächlichen Beschäftigungsausmaß (`teilbezug`).
    @key p12j/t1 -/
def bezugWiedereingliederung (gewaehrt : Bool) (nach13c monatsbezug teilMinuten vollMinuten : Nat) : Option Nat :=
  if !gewaehrt || vollMinuten = 0 then none else some (max nach13c (teilbezug monatsbezug teilMinuten vollMinuten))

example : bezugWiedereingliederung true 320000 400000 1200 2400 = some 320000 ∧ bezugWiedereingliederung true 320000 400000 2100 2400 = some 350000 ∧
    bezugWiedereingliederung false 320000 400000 1200 2400 = none ∧ bezugWiedereingliederung true 320000 400000 1200 0 = none := by decide

end AustrianLawLean.GehG.Kuerzungen

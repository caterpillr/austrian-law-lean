import AustrianLawLean.Grundlagen.WertungSchnittstelle
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.AVG.Fristen

/-!
# Familienbeihilfe bekommen: Antrag, Bescheid, Konto, Strafe (§§ 1, 7, 10a bis 15, 27 bis 29 FLAG 1967)

Fassung: RIS, Familienlastenausgleichsgesetz 1967 (Gesetzesnummer `10008220`), geltende Fassung am 27. Dezember 2026. § 1 (`NOR12095360`), § 7 (`NOR12095367`), § 10a (`NOR40217806`), § 11 (`NOR40217807`), § 12 (`NOR40217808`), § 12a (`NOR40035448`), § 13 (`NOR40217809`), § 14 (`NOR40246367`), § 15 (`NOR40231915`), § 27 (`NOR12095392`), § 28 (`NOR12095393`), § 29 (`NOR40093957`).

* **Nach der Geburt** kann das Finanzamt die Familienbeihilfe ohne Antrag auszahlen, wenn es alle Daten hat.
* **Lehnt das Finanzamt ab,** auch nur zum Teil, muss es einen Bescheid schreiben.
* **Auf das Konto des Kindes:** Ab 18 kann das Kind das beantragen. Der anspruchsberechtigte Elternteil muss zustimmen und kann das für die Zukunft widerrufen.
* **Steuerfrei:** Von der Familienbeihilfe geht keine Einkommensteuer weg, und sie ist nicht pfändbar.
* **Zu Unrecht bezogen?** Wer das vorsätzlich oder grob fahrlässig tut, riskiert neben der Rückzahlung bis zu 360 Euro Strafe.

Die Meldepflicht und die Rückzahlung rechnet `FLAG.Rueckforderung`, die Beträge `FLAG.Familienbeihilfe`.

## Rechtsprechung

Gesucht in der Judikatur des VwGH (Norm `FamLAG 1967 §7`, `§10a` bis `§15`, `§27` bis `§29`) und des VfGH (`FamilienlastenausgleichsG`, dieselben Paragraphen). Gelesen sind die ersten Treffer, nicht alle.

* **VwGH Ra 2025/16/0088** (`ECLI:AT:VWGH:2025:RA2025160088.L01`): Zahlt das Finanzamt antragsgemäß, ergeht »lediglich eine Mitteilung (§ 12 FLAG 1967), die nicht rechtskraftfähig ist«. Eine »spätere Aberkennung« ist daher möglich.
* **VwGH Ra 2024/16/0025** (`ECLI:AT:VWGH:2024:RA2024160025.L05`): Die Stattgabe eines Antrags »erfolgt durch deren Gewährung (Auszahlung)«.
* **VwGH Ra 2022/16/0035** (Dokumentnummer `JWR_2022160035_20240905L02`): Ein abweisender Bescheid wirkt »bis zur Änderung der Sach- oder Rechtslage«. Ein neuer Antrag für dieselbe Zeit ist sonst zurückzuweisen.
* **VwGH Ra 2023/16/0018** (`ECLI:AT:VWGH:2026:RA2023160018.L01`): Das Gesetz geht davon aus, »dass ein Kind nur einem Haushalt angehören kann«. Nur wenn das Kind dem gemeinsamen Haushalt beider Eltern angehört, regelt § 2a den Vorrang.
* **VwGH 97/13/0185** (Dokumentnummer `JWR_1997130185_19971210X02`): Für die Rückforderung zählt nur die »objektive Unrechtmäßigkeit des Bezuges«. Auf ein Verschulden kommt es höchstens bei der Strafe nach § 29 an.
* **VwGH 2000/11/0214** (Dokumentnummer `JWR_2000110214_20010920X01`): Unpfändbar ist die Forderung. Vom Guthaben auf dem Konto ist nur der Teil geschützt, »der der Zeit von der Pfändung bis zum nächsten Zahlungstermin der Familienbeihilfe entspricht«. Es ging um Sozialhilfe-Ersatz; der Satz zur Pfändung war dafür nicht tragend.

## Befunde

* **Der Elternteil hat das letzte Wort** (`flag_konto_des_kindes`): Ohne seine Zustimmung überweist das Finanzamt nicht auf das Konto des volljährigen Kindes, auch wenn das Kind anderswo wohnt. Steht dem Kind die Beihilfe selbst zu, braucht es niemanden.
* **Widerruf wirkt nur nach vorn** (`flag_widerruf_nur_zukunft`): Für schon ausgezahlte Monate geht er nicht.

## Auslegung

* **Volljährig** ist man mit 18 (§ 21 Abs 2 ABGB).
* **Teilweise Ablehnung:** „nicht oder nicht vollinhaltlich“ heißt, dass schon ein Monat oder ein Cent weniger als beantragt einen Bescheid verlangt.
* **Unpfändbar** ist nach § 27 Abs 2 und § 290 Abs 1 Z 9 EO der Anspruch gegen das Finanzamt. Was gilt, wenn das Geld schon auf dem Konto liegt, regelt § 292i EO: Das Exekutionsgericht hebt die Pfändung des Guthabens nur auf Antrag auf, siehe `EO.Kontenschutz292i`.
* **Verjährung der Strafe:** Die drei Jahre enden mit Ablauf des Tages, der dem Ende der Tat entspricht (§ 32 Abs 2 AVG), an einem Wochenende oder freien Tag erst am nächsten Werktag (§ 33 Abs 2 AVG). So rechnet auch `VStG.Verjaehrung` die Jahresfrist des § 31 VStG.

## Nicht modelliert

* Die Hemmung der Verjährung im Frühjahr 2020 und wann eine Handlung der Behörde als Verfolgung zählt; siehe `VStG.Verjaehrung`.
* Welche Daten zwischen den Behörden fließen (§ 46a).
* Die Beschwerde gegen den Bescheid; siehe `BAO.Beschwerde`.
* @nicht-modelliert 10008220/p1/t1: Ziel des Gesetzes
* @nicht-modelliert 10008220/p10a/abs2: Datenverkehr zwischen Behörden
* @nicht-modelliert 10008220/p11/abs3: Kosten der Auszahlung trägt der Bund
* @nicht-modelliert 10008220/p14/abs4: Höhe des überwiesenen Betrags, wie § 8
* @nicht-modelliert 10008220/p15/abs2: Mittel aus dem COVID-19-Krisenbewältigungsfonds

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 7, 10a bis 15, 27 bis 29 FLAG 1967: Auszahlung, Bescheid, Konto des Kindes, Strafe | `flag_nur_eine_person`, `flag_ohne_antrag`, `flag_bescheid`, `flag_konto_des_kindes`, `flag_widerruf_nur_zukunft`, `flag_steuerfrei`, `flag_strafe`, `flag_strafrahmen`, `flag_auszahlungsweg`, `flag_strafe_verjaehrt`, `flag_covid_verlaengerung`

namespace AustrianLawLean.FLAG.Auszahlung

open Grundlagen (Datum)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung
open Grundlagen.WertungSchnittstelle

/-! ### Eine Person je Kind, Antrag und Bescheid (§§ 7, 10a, 12, 13) -/

/-- § 7: Wie viele Personen bekommen die Beihilfe für dasselbe Kind, wenn so viele die Voraussetzungen erfüllen?
    * @key 10008220/p7/t1 -/
def empfaenger (berechtigte : Nat) : Nat := min berechtigte 1

/-- § 10a Abs 1: Darf das Finanzamt nach der Geburt ohne Antrag auszahlen? Es „kann“, es muss nicht.
    * @key 10008220/p10a/abs1 -/
def ohneAntragMoeglich (anlaesslichGeburt voraussetzungenLiegenVor personenstandsdatenDa : Bool) : Bool := anlaesslichGeburt && voraussetzungenLiegenVor && personenstandsdatenDa

/-- Was das Finanzamt schicken muss. -/
inductive Schreiben where
  /-- Mitteilung, dass der Anspruch entsteht oder wegfällt (§ 12). -/
  | mitteilung
  /-- Bescheid, gegen den man sich beschweren kann (§ 13). -/
  | bescheid
  deriving DecidableEq, Repr

/-- § 13: Antwort auf einen Antrag. Beträge in Cent für den ganzen beantragten Zeitraum.
    * @key 10008220/p12/abs1/satz1
    * @key 10008220/p13/t1/satz1
    * @key 10008220/p13/t1/satz2 -/
def antwortAufAntrag (beantragt zuerkannt : Nat) : Schreiben := if zuerkannt < beantragt then .bescheid else .mitteilung

/-- § 12: Muss das Finanzamt informieren? Ja, wenn der Anspruch entsteht oder wegfällt, wenn es die Auszahlung einstellt und auf begründetes Ersuchen.
    * @key 10008220/p12/abs1/satz1
    * @key 10008220/p12/abs1/satz2
    * @key 10008220/p12/abs2 -/
def informieren (entstandenOderWeggefallen eingestellt begruendetesErsuchen : Bool) : Bool := entstandenOderWeggefallen || eingestellt || begruendetesErsuchen

/-! ### Auf welches Konto? (§§ 11, 14) -/

/-- Wie das Finanzamt auszahlt. -/
inductive Auszahlungsweg where
  | girokonto (inland : Bool)
  /-- `gruende`: Es gibt berücksichtigungswürdige Umstände. -/
  | baranweisung (gruende : Wertung)
  deriving DecidableEq, Repr

/-- § 11 Abs 1 und 2: Ist dieser Weg für die monatliche Zahlung vorgesehen? Das Konto darf auch im Ausland sein.
    * @key 10008220/p11/abs1
    * @key 10008220/p11/abs2/satz1
    * @key 10008220/p11/abs2/satz2 -/
def Auszahlungsweg.vorgesehen : Auszahlungsweg → Wertung
  | .girokonto _ => ja
  | .baranweisung gruende => gruende

/-- Wer die Überweisung auf das Konto des Kindes beantragt. -/
inductive Antragsteller where
  /-- Das Kind selbst (Abs 1). `zustimmung`: Die anspruchsberechtigte Person stimmt zu und hat nicht widerrufen. -/
  | kind (alter : Nat) (zustimmung : Bool)
  /-- Die anspruchsberechtigte Person (Abs 3); das Kind darf dann auch jünger sein. -/
  | anspruchsberechtigter
  deriving DecidableEq, Repr

/-- § 14 Abs 1 bis 3: Wird für diesen Monat auf das Konto des Kindes überwiesen? Nur für Zeiträume, für die noch nichts ausgezahlt ist.
    * @key 10008220/p14/abs1/satz1
    * @key 10008220/p14/abs1/satz2
    * @key 10008220/p14/abs2/satz1
    * @key 10008220/p14/abs3/satz1
    * @key 10008220/p14/abs3/satz2 -/
def aufKontoDesKindes (a : Antragsteller) (schonAusgezahlt : Bool) : Bool :=
  !schonAusgezahlt && match a with
    | .kind alter zustimmung => decide (18 ≤ alter) && zustimmung
    | .anspruchsberechtigter => true

/-- § 14 Abs 2 Satz 2, Abs 3 Satz 3: Wirkt ein Widerruf für diesen Monat?
    * @key 10008220/p14/abs2/satz2
    * @key 10008220/p14/abs3/satz3 -/
def widerrufWirkt (schonAusgezahlt : Bool) : Bool := !schonAusgezahlt

/-! ### Steuer, Pfändung, Gebühren (§§ 12a, 27, 28) -/

/-- Was von der Familienbeihilfe weggehen könnte. -/
inductive Zugriff where
  | einkommensteuer
  /-- Sonstige Abgaben und öffentlich-rechtliche Beiträge. -/
  | andereAbgaben
  | pfaendung
  /-- Stempel- und Gerichtsgebühren im Verfahren über die Beihilfe. -/
  | verfahrensgebuehren
  /-- Anrechnung als eigenes Einkommen des Kindes (§ 12a). -/
  | alsEinkommenDesKindes
  deriving DecidableEq, Repr

/-- §§ 12a, 27, 28: Alles davon ist ausgeschlossen.
    * @key 10008220/p12a/t1
    * @key 10008220/p27/abs1
    * @key 10008220/p27/abs2
    * @key 10008220/p28/t1 -/
def Zugriff.zulaessig : Zugriff → Bool
  | .einkommensteuer | .andereAbgaben | .pfaendung | .verfahrensgebuehren | .alsEinkommenDesKindes => false

/-! ### Strafe (§ 29) -/

/-- Wie vorwerfbar es war. -/
inductive Verschulden where
  | keines | leichtFahrlaessig | grobFahrlaessig | vorsatz
  deriving DecidableEq, Repr

/-- § 29 Abs 1: Ist es eine Verwaltungsübertretung? `zuUnrecht`: Beihilfe wurde ohne Anspruch bezogen, auch weil eine Meldung nach § 25 fehlte. `strengerStrafbar`: Eine andere Vorschrift droht eine strengere Strafe an, etwa bei Betrug.
    * @key 10008220/p29/abs1/lita
    * @key 10008220/p29/abs1/litb
    * @key 10008220/p29/abs1/s1/satz1 -/
def strafbar (zuUnrecht : Bool) (v : Verschulden) (strengerStrafbar : Wertung) : Wertung :=
  und (ofBool (zuUnrecht && (v == .grobFahrlaessig || v == .vorsatz))) (nicht strengerStrafbar)

/-- Eine Strafe: Geld in Euro, Arrest in Tagen oder beides. -/
inductive Strafe where
  | geld (euro : Nat)
  | arrest (tage : Nat)
  | beides (euro tage : Nat)
  deriving DecidableEq, Repr

/-- Höchste Geldstrafe in Euro. -/
def hoechststrafeEuro : Nat := 360

/-- § 29 Abs 1: Liegt diese Strafe im Rahmen? Höchstens 360 Euro oder zwei Wochen Arrest; beides zusammen nur bei besonders erschwerenden Umständen.
    * @key 10008220/p29/abs1/satz1
    * @key 10008220/p29/abs1/s1/satz2 -/
def Strafe.imRahmen (besondersErschwerend : Wertung) : Strafe → Wertung
  | .geld euro => ofBool (decide (euro ≤ hoechststrafeEuro))
  | .arrest tage => ofBool (decide (tage ≤ 14))
  | .beides euro tage => und (ofBool (decide (euro ≤ hoechststrafeEuro) && decide (tage ≤ 14))) besondersErschwerend

/-- § 29 Abs 2: Ist die Verfolgung verjährt, wenn die Behörde erst an diesem Tag damit beginnt? `tatEnde`: Tag, an dem das strafbare Verhalten aufhörte (§ 31 VStG). Am letzten Tag der drei Jahre ist die Verfolgung noch rechtzeitig.
    * @key 10008220/p29/abs2 -/
def verfolgungVerjaehrt (k : AVG.Fristen.Kalender) (tatEnde ersteVerfolgung : Datum) : Bool :=
  decide (AVG.Fristen.fristEndeMonate k tatEnde 36 < ersteVerfolgung.toTag)

/-! ### COVID-Regel (§ 15) -/

/-- § 15 Abs 1: Galt der Anspruch in diesem Monat weiter? `letzterMonat`: letzter Monat mit Anspruch, Jahr und Monat. Er muss ab März 2020 liegen. Die Regel wirkt nur für die Monate danach, bis März 2021; damit liegt er spätestens im Februar 2021.
    * @key 10008220/p15/abs1 -/
def covidVerlaengert (letzterMonat : Nat × Nat) (anderePersonBerechtigt : Bool) (jahr monat : Nat) : Bool :=
  let nr (j m : Nat) : Nat := 12 * j + m
  let letzter := nr letzterMonat.1 letzterMonat.2
  !anderePersonBerechtigt && decide (nr 2020 3 ≤ letzter) && decide (letzter < nr jahr monat) && decide (nr jahr monat ≤ nr 2021 3)

/-! ### Sätze -/

/-- Auch wenn zwei Personen die Voraussetzungen erfüllen, bekommt nur eine die Beihilfe. -/
theorem flag_nur_eine_person : empfaenger 0 = 0 ∧ empfaenger 1 = 1 ∧ empfaenger 2 = 1 := by decide

/-- Ohne Antrag geht es nur nach einer Geburt und nur, wenn alle Daten da sind. -/
theorem flag_ohne_antrag :
    ohneAntragMoeglich true true true = true ∧ ohneAntragMoeglich false true true = false ∧ ohneAntragMoeglich true false true = false ∧ ohneAntragMoeglich true true false = false := by
  decide

/-- Schon ein Cent weniger als beantragt verlangt einen Bescheid. Das Finanzamt muss mitteilen, dass ein Anspruch entsteht oder wegfällt. -/
theorem flag_bescheid :
    antwortAufAntrag 20040 20040 = .mitteilung ∧ antwortAufAntrag 20040 20039 = .bescheid ∧ antwortAufAntrag 20040 0 = .bescheid ∧ informieren true false false = true ∧ informieren false true false = true ∧ informieren false false true = true ∧ informieren false false false = false := by
  decide

/-- Befund: Das volljährige Kind braucht die Zustimmung. Der Elternteil kann es auch von sich aus beantragen, sogar für ein jüngeres Kind. -/
theorem flag_konto_des_kindes :
    aufKontoDesKindes (.kind 18 true) false = true ∧ aufKontoDesKindes (.kind 18 false) false = false ∧ aufKontoDesKindes (.kind 17 true) false = false ∧ aufKontoDesKindes .anspruchsberechtigter false = true ∧ aufKontoDesKindes .anspruchsberechtigter true = false := by
  decide

/-- Befund: Für schon ausgezahlte Monate wirken weder Antrag noch Widerruf. -/
theorem flag_widerruf_nur_zukunft (a : Antragsteller) : widerrufWirkt true = false ∧ widerrufWirkt false = true ∧ aufKontoDesKindes a true = false := by
  cases a <;> simp [widerrufWirkt, aufKontoDesKindes]

/-- Keine Steuer, keine Pfändung, keine Gebühren. -/
theorem flag_steuerfrei (z : Zugriff) : z.zulaessig = false := by cases z <;> rfl

/-- Strafbar ist nur grobe Fahrlässigkeit oder Vorsatz, und nur, wenn zu viel bezogen wurde. Droht anderswo eine strengere Strafe, gilt diese. -/
theorem flag_strafe :
    strafbar true .grobFahrlaessig nein = ja ∧ strafbar true .vorsatz nein = ja ∧ strafbar true .leichtFahrlaessig nein = nein ∧ strafbar true .keines nein = nein ∧ strafbar false .vorsatz nein = nein ∧ strafbar true .vorsatz ja = nein ∧ strafbar true .vorsatz offen = offen := by
  decide

/-- Höchstens 360 Euro oder zwei Wochen Arrest. Beides zusammen gibt es nur bei besonders erschwerenden Umständen. -/
theorem flag_strafrahmen :
    Strafe.imRahmen nein (.geld 360) = ja ∧ Strafe.imRahmen ja (.geld 361) = nein ∧ Strafe.imRahmen nein (.arrest 14) = ja ∧ Strafe.imRahmen ja (.arrest 15) = nein ∧
    Strafe.imRahmen nein (.beides 360 14) = nein ∧ Strafe.imRahmen ja (.beides 360 14) = ja ∧ Strafe.imRahmen ja (.beides 361 14) = nein ∧ Strafe.imRahmen ja (.beides 360 15) = nein ∧ Strafe.imRahmen offen (.beides 100 1) = offen := by
  decide

/-- Die Beihilfe kommt auf ein Konto im In- oder Ausland, bar nur aus berücksichtigungswürdigen Gründen. -/
theorem flag_auszahlungsweg :
    [Auszahlungsweg.girokonto true, .girokonto false, .baranweisung nein, .baranweisung offen, .baranweisung ja].map (·.vorgesehen) = [ja, ja, nein, offen, ja] := by
  decide

/-- Nach drei Jahren ist die Verfolgung verjährt. Am letzten Tag geht sie noch. Fällt er auf einen Samstag, zählt der Montag. -/
theorem flag_strafe_verjaehrt :
    verfolgungVerjaehrt AVG.Fristen.kalender2026 ⟨2024, 3, 5⟩ ⟨2027, 3, 5⟩ = false ∧ verfolgungVerjaehrt AVG.Fristen.kalender2026 ⟨2024, 3, 5⟩ ⟨2027, 3, 6⟩ = true ∧
    verfolgungVerjaehrt AVG.Fristen.kalender2026 ⟨2024, 3, 6⟩ ⟨2027, 3, 8⟩ = false ∧ verfolgungVerjaehrt AVG.Fristen.kalender2026 ⟨2024, 3, 6⟩ ⟨2027, 3, 9⟩ = true := by
  decide +kernel

/-- Die COVID-Regel verlängerte den Anspruch ab dem Monat nach seinem Ende, bis einschließlich März 2021. Für frühere Monate brachte sie nichts. -/
theorem flag_covid_verlaengerung :
    covidVerlaengert (2020, 3) false 2020 4 = true ∧ covidVerlaengert (2020, 3) false 2020 3 = false ∧ covidVerlaengert (2020, 2) false 2020 3 = false ∧ covidVerlaengert (2021, 2) false 2021 3 = true ∧ covidVerlaengert (2021, 2) false 2020 3 = false ∧
    covidVerlaengert (2020, 12) false 2021 1 = true ∧ covidVerlaengert (2020, 9) false 2021 3 = true ∧ covidVerlaengert (2020, 9) false 2021 4 = false ∧ covidVerlaengert (2021, 3) false 2021 4 = false ∧ covidVerlaengert (2020, 9) true 2020 10 = false := by
  decide

end AustrianLawLean.FLAG.Auszahlung

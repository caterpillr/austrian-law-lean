import AustrianLawLean.BAO.Fristen
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Rückzahlung, Rückforderung und Kleinbeträge (§§ 239 bis 242a BAO)

Fassung: RIS 26.12.2026, BAO (Gesetzesnummer `10003940`) § 239 (`NOR40246315`), § 239a (`NOR40104683`), § 240 (`NOR40246319`), § 240a (`NOR40246320`),
§ 241 (`NOR40246321`), § 241a (`NOR40246322`), § 242 (`NOR40218805`), § 242a (`NOR40178364`). CC BY 4.0.

**§ 240 Abs 3:** „Auf Antrag des Abgabepflichtigen (Abs. 1) hat die Rückzahlung des zu Unrecht einbehaltenen Betrages insoweit zu erfolgen,
als nicht a) eine Rückzahlung oder ein Ausgleich gemäß Abs. 1 erfolgt ist, b) ein Ausgleich im Wege der Veranlagung erfolgt ist, c) ein
Ausgleich im Wege der Veranlagung zu erfolgen hat oder im Fall eines Antrages auf Veranlagung zu erfolgen hätte. Der Antrag kann bis zum
Ablauf des fünften Kalenderjahres, das auf das Jahr der Einbehaltung folgt, gestellt werden.“

**§ 239 Abs 2 ab 1. Jänner 2028** (BGBl. I Nr. 129/2026 Art 13 Z 19; § 323 Abs 94): *Die Rückzahlung hat durch Überweisung auf ein
Zahlungskonto (§ 4 Z 12 ZaDiG 2018) bei einem in- oder ausländischen Kreditinstitut zu erfolgen. Dies gilt nicht für Rückzahlungen an
einen Verbraucher im Sinne des § 2 Z 1 des Verbraucherzahlungskontogesetzes – VZKG, BGBl. I Nr. 35/2016, wenn dieser über kein in- oder
ausländisches Zahlungskonto verfügt, und 1. ihm kein Recht auf Zugang zu einem Zahlungskonto mit grundlegenden Funktionen gemäß Art. 16
der Richtlinie 2014/92/EU […] zusteht oder 2. die in Z 1 genannte Richtlinie auf ihn nicht anzuwenden ist. Das Vorliegen dieser
Tatbestände ist der Abgabenbehörde im Rahmen des Rückzahlungsantrags mitzuteilen.* Die Stelle ist in RIS noch nicht konsolidiert; der
Wortlaut stammt aus dem Bundesgesetzblatt (`rueckzahlungsweg`).

## Was das Modul rechnet

Rückzahlung von Guthaben (`mindestRueckzahlbar`), Verbot bei ungerechtfertigter Bereicherung (`bereicherungssperre`), Rückzahlung einbehaltener
Abzugsteuer (`rueckzahlungAbzug`) samt Fristen (`antragsfristAbzugsteuer`, `antragsfristZwangsweise`), Vorausmeldung beschränkt
Steuerpflichtiger (`vorausmeldungZulaessig`), Rückforderung (`rueckforderung`) und die Kleinbetragsgrenzen (`zuVollstrecken`,
`rueckzahlen`). Die Antragsfristen sind volle Kalenderjahre und enden mit dem 31. Dezember; liegt dieser auf einem freien Tag,
gilt § 108 Abs 3 BAO.

## Rechtsprechung

VwGH, abgefragt am 26. Dezember 2026 (Rechtssätze mit Text) zu `BAO §239`, `§240` und `§241`:

* ECLI:AT:VWGH:2023:RA2023030040.L05: Der Abfuhrpflichtige darf zu Unrecht Einbehaltenes nur bis zum Ablauf des Kalenderjahres
  ausgleichen oder zurückzahlen (`abfuhrpflichtigerDarf`).
* ECLI:AT:VWGH:2024:RA2024130068.L02: § 241a erspart nicht, über einen Antrag auf Rückerstattung mit Bescheid zu entscheiden.
* ECLI:AT:VWGH:2025:RA2021130129.L02: Ein mit unrichtiger Selbstbemessung begründeter Rückerstattungsantrag ist als Antrag auf
  bescheidmäßige Festsetzung zu werten; die Bemessungsverjährung ist zu beachten.

## Befunde

* **Gerechnet** (`bao_rueckzahlung_abzug_nicht_bei_veranlagung`) — Was in der Veranlagung auszugleichen ist, wird nicht nach § 240
  zurückgezahlt.
* **Gerechnet** (`bao_kleinbetrag_grenze`) — Die Grenzen gelten „unter“ dem Betrag: genau 20 Euro und genau 5 Euro sind nicht mehr
  ausgeschlossen. Über der Grenze sagt die Kleinbetragsregel nicht, dass vollstreckt oder zurückgezahlt wird (`offen`).

## Nicht modelliert

* § 240a Abs 1 Satz 4: Verordnungsermächtigung für die Vorausmeldung.
* § 240 Abs 4 Satz 3 (Bescheid nach § 48 Abs 2 oder 4) ist als eigene Frist gerechnet, die Zulässigkeit eines Rückzahlungsanspruchs
  aus einem Abkommen nicht.

@nicht-modelliert 10003940/p240/abs1/satz2: Aufhebungsvermerk.
@nicht-modelliert 10003940/p240/abs4/satz5: Aufhebungsvermerk.
@nicht-modelliert 10003940/p240a/abs1/satz4: Verordnungsermächtigung des Bundesministers für Finanzen.
@nicht-modelliert 10003940/p240/abs3/s1/satz2: Zuständigkeit der Abgabenbehörde.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 239 bis 242a BAO, Rückzahlung | `bao_rueckzahlung_abzug_nicht_bei_veranlagung`, `bao_kleinbetrag_grenze`, `bao_rueckzahlung_wertzeichen_nur_ohne_schuld`, `bao_haftungsbetrag_nur_bei_ersatz`

namespace AustrianLawLean.BAO.Rueckzahlung239

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.AVG.Fristen (Kalender kalender2026 tagNr)

/-! ## Rückzahlung von Guthaben (§ 239) -/

/-- § 239 Abs 1 und 2: Ein Guthaben kann auf Antrag oder von Amts wegen zurückgezahlt werden; die Behörde kann den Betrag auf den Teil
    beschränken, der die Schuldigkeiten übersteigt, die binnen drei Monaten ab Antragstellung zu entrichten sein werden. Das Ergebnis ist
    der höchste Betrag, den sie jedenfalls nicht zurückhalten darf.
    @key 10003940/p239/abs1/satz1, 10003940/p239/abs2 -/
def mindestRueckzahlbar (guthabenCent kuenftigFaelligCent : Nat) : Nat := guthabenCent - kuenftigFaelligCent

/-- § 239 Abs 1 Satz 2: Bei nicht rechtsfähigen Abgabepflichtigen nur an die nach bürgerlichem Recht Verfügungsberechtigten.
    @key 10003940/p239/abs1/satz2 -/
def empfaengerZulaessig (abgabepflichtigerRechtsfaehig empfaengerIstPflichtiger verfuegungsberechtigt : Bool) : Bool :=
  if abgabepflichtigerRechtsfaehig then empfaengerIstPflichtiger else verfuegungsberechtigt

/-! ## Ungerechtfertigte Bereicherung (§ 239a) -/

/-- § 239a: Die Abgabe soll wirtschaftlich ein anderer tragen, ein anderer hat sie getragen, und die Verfügung würde zu einer
    ungerechtfertigten Bereicherung führen (Wertung). Dann unterbleiben Gutschrift (Z 1), Rückzahlung, Umbuchung oder Überrechnung (Z 2)
    und die Verwendung zur Tilgung (Z 3).
    @key 10003940/p239a/t1/satz1, 10003940/p239a/z1, 10003940/p239a/z2, 10003940/p239a/z3, 10003940/p239a/s1 -/
def bereicherungssperre (sollAndererTragen andererHatGetragen : Bool) (bereicherung : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool (sollAndererTragen && andererHatGetragen)) bereicherung

/-! ## Einbehaltene Abzugsteuer (§ 240) -/

/-- Die Angaben zu einem zu Unrecht einbehaltenen Betrag. -/
structure Einbehaltung where
  /-- Kalenderjahr der Einbehaltung. -/
  jahr : Nat
  unrechtCent : Nat
  /-- Bereits zurückgezahlt oder ausgeglichen durch den Abfuhrpflichtigen (lit a), in Cent. -/
  durchAbfuhrpflichtigenCent : Nat
  /-- Im Wege der Veranlagung ausgeglichen (lit b), in Cent. -/
  veranlagtCent : Nat
  /-- In der Veranlagung auszugleichen, auch auf Antrag (lit c), in Cent. -/
  zuVeranlagenCent : Nat
  deriving Repr

/-- § 240 Abs 1: Der Abfuhrpflichtige darf während desselben Kalenderjahres selbst ausgleichen oder zurückzahlen.
    @key 10003940/p240/abs1/satz1 -/
def abfuhrpflichtigerDarf (e : Einbehaltung) (tag : Datum) : Bool := decide (tag.jahr = e.jahr)

/-- § 240 Abs 3: Zurückzuzahlen ist insoweit, als nicht schon ausgeglichen oder in der Veranlagung auszugleichen.
    @key 10003940/p240/abs3/satz1, 10003940/p240/abs3/lita, 10003940/p240/abs3/litb, 10003940/p240/abs3/litc -/
def rueckzahlungAbzug (antrag : Bool) (e : Einbehaltung) : Nat :=
  if !antrag then 0
  else e.unrechtCent - (e.durchAbfuhrpflichtigenCent + e.veranlagtCent + e.zuVeranlagenCent)

/-- Was in der Veranlagung auszugleichen ist, wird nicht zurückgezahlt. -/
theorem bao_rueckzahlung_abzug_nicht_bei_veranlagung (a : Bool) (e : Einbehaltung) (h : e.unrechtCent ≤ e.zuVeranlagenCent) :
    rueckzahlungAbzug a e = 0 := by
  unfold rueckzahlungAbzug
  split <;> omega

/-- Letzter Tag des Antrags nach § 240 Abs 3 und 4: Ablauf des fünften Kalenderjahres nach dem Jahr der Einbehaltung (§ 108 Abs 3 BAO).
    @key 10003940/p240/abs3/s1/satz1, 10003940/p240/abs4/satz2 -/
def antragsfristAbzugsteuer (k : Kalender) (einbehaltungsjahr : Nat) : Nat :=
  BAO.Fristen.fristEnde k (.tage 0) ⟨einbehaltungsjahr + 5, 12, 31⟩

/-- § 240 Abs 4: Rückzahlung aufgrund eines Doppelbesteuerungsabkommens, soweit kein Ausgleich in der Veranlagung erfolgt ist oder zu
    erfolgen hat.
    @key 10003940/p240/abs4/satz1 -/
def rueckzahlungDba (antrag : Bool) (einbehaltenCent ausgeglichenOderAuszugleichenCent : Nat) : Nat :=
  if !antrag then 0 else einbehaltenCent - ausgeglichenOderAuszugleichenCent

/-- § 240 Abs 4 Satz 3: Beruht der Anspruch auf einem Bescheid nach § 48 Abs 2 oder 4, ist der Antrag auch nach der Verjährung bis zum
    Ablauf eines Jahres nach Bekanntgabe des Bescheides zulässig.
    @key 10003940/p240/abs4/satz3 -/
def antragNachBescheid48Ende (k : Kalender) (bekanntgabe : Datum) : Nat := BAO.Fristen.fristEnde k (.jahre 1) bekanntgabe

/-- § 240 Abs 4 Satz 4: Im Haftungsweg nachgeforderte Beträge nur, soweit sie dem Abzugsverpflichteten ersetzt wurden.
    @key 10003940/p240/abs4/satz4 -/
def haftungsbetragRueckzahlbar (nachgefordertCent ersetztCent : Nat) : Nat := min nachgefordertCent ersetztCent

/-- Vom Haftungsbetrag wird höchstens zurückgezahlt, was der Abgabepflichtige ersetzt hat. -/
theorem bao_haftungsbetrag_nur_bei_ersatz (n e : Nat) : haftungsbetragRueckzahlbar n e ≤ e := Nat.min_le_right _ _

/-! ## Vorausmeldung (§ 240a) -/

/-- § 240a Abs 1 und 3: Beschränkt Steuerpflichtige und ausländische Einrichtungen im Sinn des § 5 Z 4 PKG, die sich auf § 6 Abs 1
    KStG 1988 stützen (`beschraenktOderPkg`), geben die Vorausmeldung elektronisch ab, erst nach Ablauf des Jahres der Einbehaltung.
    Für andere sieht § 240a keine Vorausmeldung vor.
    @key 10003940/p240a/abs1/satz1, 10003940/p240a/abs1/satz2, 10003940/p240a/abs1/satz3, 10003940/p240a/abs3 -/
def vorausmeldungZulaessig (beschraenktOderPkg : Bool) (einbehaltungsjahr : Nat) (abgabetag : Datum) (elektronisch : Bool) : Bool :=
  beschraenktOderPkg && elektronisch && decide (einbehaltungsjahr < abgabetag.jahr)

/-- § 240a Abs 2: Der Antrag kann nur mit dem Ausdruck der Vorausmeldung samt Übermittlungsbestätigung, Unterschrift und
    Ansässigkeitsbescheinigung gestellt werden.
    @key 10003940/p240a/abs2 -/
def antragFormGerecht (uebermittlungsbestaetigung unterfertigt ansaessigkeit : Bool) : Bool :=
  uebermittlungsbestaetigung && unterfertigt && ansaessigkeit

/-! ## Zwangsweise Einbringung, Wertzeichen, Rückforderung (§§ 241, 241a) -/

/-- § 241 Abs 1: Zu Unrecht zwangsweise eingebrachte Abgaben sind auf Antrag zurückzuzahlen.
    @key 10003940/p241/abs1 -/
def rueckzahlungZwangsweise (antrag zwangsweise : Bool) (zuUnrechtCent : Nat) : Nat :=
  if antrag && zwangsweise then zuUnrechtCent else 0

/-- § 241 Abs 2: Bei Wertzeichen ist der Betrag auf Antrag zurückzuzahlen, soweit keine Abgabenschuld besteht.
    @key 10003940/p241/abs2 -/
def rueckzahlungWertzeichen (antrag : Bool) (verwendetCent schuldCent : Nat) : Nat :=
  if !antrag then 0 else verwendetCent - schuldCent

/-- Besteht eine Abgabenschuld in voller Höhe, wird nichts zurückgezahlt. -/
theorem bao_rueckzahlung_wertzeichen_nur_ohne_schuld (a : Bool) (v s : Nat) (h : v ≤ s) : rueckzahlungWertzeichen a v s = 0 := by
  unfold rueckzahlungWertzeichen
  split <;> omega

/-- § 241 Abs 3: Antrag bis zum Ablauf des dritten Kalenderjahres nach dem Jahr der zu Unrecht erfolgten Entrichtung.
    @key 10003940/p241/abs3 -/
def antragsfristZwangsweise (k : Kalender) (entrichtungsjahr : Nat) : Nat :=
  BAO.Fristen.fristEnde k (.tage 0) ⟨entrichtungsjahr + 3, 12, 31⟩

/-- § 241a: Wer Rückzahlungen oder Erstattungen ohne Rechtsgrund erlangt hat, hat die Beträge zurückzuzahlen.
    @key 10003940/p241a/t1 -/
def rueckforderung (erlangtCent rechtsgrundCent : Nat) : Nat := erlangtCent - rechtsgrundCent

/-! ## Kleinbeträge (§§ 242, 242a) -/

/-- Wessen Abgabe. -/
inductive Ebene where
  | bund | land | gemeinde
  deriving DecidableEq, Repr

/-- § 242 Abs 1 und § 242a Abs 1: Abgabenbeträge unter 20 Euro (Gemeindeabgaben: unter 5 Euro) sind nicht zu vollstrecken (`nein`);
    die Regel gilt nicht für Abgaben in Wertzeichen und ihre Nebenansprüche. Sonst sagt sie nichts (`offen`).
    @key 10003940/p242/abs1/satz1, 10003940/p242/abs1/satz2, 10003940/p242a/abs1 -/
def zuVollstrecken (e : Ebene) (wertzeichen : Bool) (betragCent : Nat) : Wertung :=
  if !wertzeichen && decide (betragCent < if e = .gemeinde then 500 else 2000) then .nein else .offen

/-- § 242 Abs 2 (Bund): Guthaben unter 5 Euro sind nicht von Amts wegen zurückzuzahlen (`nein`, auf Antrag `offen`). § 242a Abs 2: Bei
    Landes- und Gemeindeabgaben sind Guthaben unter 5 Euro nicht zurückzuzahlen (auch nicht auf Antrag), ebenso nach § 240 Abs 3 und
    § 241. Ab 5 Euro sagt die Kleinbetragsregel nichts (`offen`).
    @key 10003940/p242/abs2, 10003940/p242a/abs2/satz1, 10003940/p242a/abs2/satz2 -/
def rueckzahlen (e : Ebene) (aufAntrag : Bool) (guthabenCent : Nat) : Wertung :=
  if 500 ≤ guthabenCent then .offen
  else match e with
    | .bund => if aufAntrag then .offen else .nein
    | _ => .nein

/-- Die Grenzen beidseitig: 19,99 und 20,00 Euro; Gemeinde 4,99 und 5,00; Guthaben 4,99 und 5,00 Euro. -/
theorem bao_kleinbetrag_grenze :
    zuVollstrecken .bund false 1999 = .nein ∧ zuVollstrecken .bund false 2000 = .offen ∧
    zuVollstrecken .land false 1999 = .nein ∧ zuVollstrecken .gemeinde false 499 = .nein ∧
    zuVollstrecken .gemeinde false 500 = .offen ∧ zuVollstrecken .bund true 1 = .offen ∧
    rueckzahlen .bund false 499 = .nein ∧ rueckzahlen .bund false 500 = .offen ∧ rueckzahlen .bund true 499 = .offen ∧
    rueckzahlen .land true 499 = .nein ∧ rueckzahlen .gemeinde true 500 = .offen := by
  decide

/-! ## Beispiele -/

/-- § 240: 1 000 Euro zu Unrecht, je 200 durch den Abfuhrpflichtigen, in der Veranlagung und noch auszugleichen: 400 Euro. -/
example :
    let e : Einbehaltung := ⟨2026, 100000, 20000, 20000, 20000⟩
    rueckzahlungAbzug true e = 40000 ∧ rueckzahlungAbzug false e = 0 ∧
    rueckzahlungAbzug true { e with zuVeranlagenCent := 100000 } = 0 ∧
    abfuhrpflichtigerDarf e ⟨2026, 12, 31⟩ = true ∧ abfuhrpflichtigerDarf e ⟨2027, 1, 1⟩ = false ∧
    rueckzahlungDba true 100000 40000 = 60000 ∧ rueckzahlungDba false 100000 0 = 0 ∧
    haftungsbetragRueckzahlbar 100 40 = 40 ∧ haftungsbetragRueckzahlbar 30 40 = 30 ∧
    mindestRueckzahlbar 100000 40000 = 60000 ∧ mindestRueckzahlbar 100 40000 = 0 ∧
    empfaengerZulaessig true true false = true ∧ empfaengerZulaessig false true false = false ∧
    empfaengerZulaessig false false true = true := by
  decide

/-- Fristen: Einbehaltung 2021, letzter Tag 31. Dezember 2026 (Donnerstag); Entrichtung 2023, letzter Tag 31. Dezember 2026. Der
    31. Dezember 2022 war ein Samstag und der 1. Jänner 2023 ein Sonntag: Montag, 2. Jänner. -/
example : antragsfristAbzugsteuer kalender2026 2021 = tagNr 2026 12 31 ∧
    antragsfristZwangsweise kalender2026 2023 = tagNr 2026 12 31 ∧
    antragsfristZwangsweise kalender2026 2019 = tagNr 2023 1 2 := by
  decide +kernel

/-- Bereicherung: nur wenn ein anderer tragen sollte und getragen hat; die Wertung bleibt offen. -/
example : bereicherungssperre true true .ja = .ja ∧ bereicherungssperre true true .offen = .offen ∧
    bereicherungssperre true false .ja = .nein ∧ bereicherungssperre false true .ja = .nein := by
  decide

/-- Vorausmeldung erst nach Ablauf des Jahres, elektronisch; Antrag mit Bestätigung, Unterschrift und Ansässigkeit. -/
example : vorausmeldungZulaessig true 2026 ⟨2026, 12, 31⟩ true = false ∧ vorausmeldungZulaessig true 2026 ⟨2027, 1, 1⟩ true = true ∧
    vorausmeldungZulaessig true 2026 ⟨2027, 1, 1⟩ false = false ∧ vorausmeldungZulaessig false 2026 ⟨2027, 1, 1⟩ true = false ∧ antragFormGerecht true true true = true ∧
    antragFormGerecht false true true = false ∧ antragFormGerecht true false true = false ∧
    antragFormGerecht true true false = false := by
  decide

/-- §§ 241 und 241a. -/
example : rueckzahlungZwangsweise true true 500 = 500 ∧ rueckzahlungZwangsweise false true 500 = 0 ∧
    rueckzahlungZwangsweise true false 500 = 0 ∧ rueckzahlungWertzeichen true 500 200 = 300 ∧
    rueckzahlungWertzeichen false 500 0 = 0 ∧ rueckforderung 500 200 = 300 ∧ rueckforderung 100 200 = 0 := by
  decide

/-- Ein Jahr ab Bekanntgabe am 10. März 2026. -/
example : antragNachBescheid48Ende kalender2026 ⟨2026, 3, 10⟩ = tagNr 2027 3 10 := by
  decide +kernel

/-! ## Weg der Rückzahlung ab 2028 (§ 239 Abs 2 neu) -/

/-- Wie zurückgezahlt werden muss. -/
inductive Rueckzahlungsweg where
  /-- Nur durch Überweisung auf ein Zahlungskonto. -/
  | ueberweisung
  /-- Die Ausnahme greift: Die Überweisungspflicht gilt nicht; welcher Weg dann gilt, sagt der Absatz nicht. -/
  | ohneUeberweisungspflicht
  /-- § 239 Abs 2 gilt noch nicht. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 239 Abs 2 (ab 1. Jänner 2028, § 323 Abs 94): Rückzahlung durch Überweisung auf ein Zahlungskonto, außer an einen
    Verbraucher ohne Zahlungskonto, dem kein Recht auf ein Basiskonto zusteht oder auf den die Zahlungskonten-Richtlinie
    nicht anzuwenden ist. Er muss das im Antrag mitteilen. -/
def rueckzahlungsweg (tag : Datum) (verbraucher hatZahlungskonto rechtAufBasiskonto richtlinieAnwendbar : Bool) :
    Rueckzahlungsweg :=
  if Datum.lt tag ⟨2028, 1, 1⟩ then .nichtGeregelt
  else if verbraucher && !hatZahlungskonto && (!rechtAufBasiskonto || !richtlinieAnwendbar) then .ohneUeberweisungspflicht
  else .ueberweisung

theorem rueckzahlungsweg_beispiele :
    rueckzahlungsweg ⟨2027, 12, 31⟩ true true true true = .nichtGeregelt ∧
    rueckzahlungsweg ⟨2028, 1, 1⟩ true true true true = .ueberweisung ∧
    rueckzahlungsweg ⟨2028, 1, 1⟩ true false true true = .ueberweisung ∧
    rueckzahlungsweg ⟨2028, 1, 1⟩ true false false true = .ohneUeberweisungspflicht ∧
    rueckzahlungsweg ⟨2028, 1, 1⟩ true false true false = .ohneUeberweisungspflicht ∧
    rueckzahlungsweg ⟨2028, 1, 1⟩ false false false false = .ueberweisung := by decide

end AustrianLawLean.BAO.Rueckzahlung239

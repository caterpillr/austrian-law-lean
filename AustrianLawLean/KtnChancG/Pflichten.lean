import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.KtnChancG.Ersatz

/-!
# K-ChG: Entscheidung, Neubemessung, Einstellung, Anzeige, Rückerstattung und Strafen (§§ 25, 26, 27, 29, 29a, 50)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Abruf vom 29. Dezember 2026 (Gesetzesnummer 20000218). § 25 (`LKT40019864`, seit 29. 11. 2024), § 26
(`LKT40009227`, seit 1. 1. 2014), § 27 (`LKT40018045`, seit 1. 5. 2023), § 29 (`LKT40019865`) und § 29a (`LKT40019866`), beide seit
29. 11. 2024, § 50 (`LKT40009229`, seit 1. 1. 2014).

## Geltungsbeginn

Für die Entscheidungsfrist und den anteiligen ersten Monat gilt die Fassung des § 25 seit 29. 11. 2024, für Anzeige und
Rückerstattung die Fassung des § 29 seit 29. 11. 2024, für die Einstellung die des § 27 seit 1. 5. 2023, für Strafen § 50 seit
1. 1. 2014. Für frühere Tage ist das Ergebnis `none`. Die 30 Jahre (§ 29 Abs 5) und die drei Jahre (§ 29a Abs 4) stehen erst seit
29. 11. 2024 im Gesetz. Nach Anlage 1 (LGBl 107/2020, 23/2021) gelten für Rückerstattung und Kostenersatz zu früher gewährten
Leistungen die alten Bestimmungen: Beide Fristen geben für Leistungen vor dem 1. 4. 2021 `none`. Lesart: Für spätere Leistungen
gelten sie ab dem 29. 11. 2024, auch wenn die Leistung davor bezogen wurde. `rueckerstattungGeschuldet` und
`neubemessungBescheid`, `rueckwirkungZulaessig` prüfen kein Datum und geben den geltenden Wortlaut.

## Lesarten

* Die vier Wochen (§ 29 Abs 1) laufen ab Kenntnis der Änderung; das Gesetz nennt keinen Beginn. Welche Regel ein Ende auf einem
  freien Tag verschiebt (§ 33 Abs 2 AVG oder Art 5 EuFrÜb), ist offen gelassen (`rechtzeitigAvgOderArt5`).
* „länger als zwei Wochen dauernde Abwesenheiten“: mehr als 14 Tage.
* Die vier Monate (§ 25 Abs 1) und die 30 Jahre (§ 29 Abs 5) sind Höchstfristen; ein Ende auf einem freien Tag ist `offen`.
* Der Kalendermonat zählt mit 30 Tagen (§ 25 Abs 4); ein Antrag am 31. eines Monats ist `none`.

## Befunde

* **Die Anzeige hat vier Wochen** (§ 29 Abs 1), und auch eine verspätete ist eine Übertretung (§ 50 Abs 1 lit b): Geldstrafe bis
  800 Euro; Organen die Einsicht oder Auskunft zu verweigern kostet bis 8 000 Euro (Abs 3). Der Versuch ist strafbar (Abs 2).
* **Der Verweis auf die Auskunftspflicht geht ins Leere.** § 50 Abs 1 lit b nennt die „Auskunftspflicht gemäß § 22 Abs. 1“. § 22 Abs 1
  verpflichtet aber die Behörde, zu informieren, zu beraten und anzuleiten (`LKT40007156`, ebenso die Fassung von 2010). Pflichten des Menschen mit Behinderung stehen in § 22 Abs 2 (Mitwirkung), Auskunftspflichten Dritter in Abs 4.
  Vermutlich ist ein anderer Absatz gemeint; das Modell entscheidet es nicht (`uebertretung … .auskunft .ja .nein = some .offen`).
* **Die Rückerstattung trifft nur den, der wegen der Verletzung zu Unrecht bezogen hat.** Nach LVwG Kärnten KLVwG-1761/7/2019 endet
  die Ursächlichkeit, sobald die Behörde die Änderung auf anderem Weg kennt (`rueckerstattungGeschuldet`).
* **Nach 30 Jahren ist Schluss** (§ 29 Abs 5), beim Kostenbeitrag schon drei Jahre nach Ablauf des Leistungsjahres (§ 29a Abs 4).

## Rechtsprechung

Abfrage nach dem Gesetzestitel (VwGH, LVwG, VfGH, Justiz) am 29. 12. 2026; zu §§ 29, 27 gelesen:
* **LVwG Kärnten 28. 10. 2019, KLVwG-1761/7/2019** (ECLI:AT:LVWGKA:2019:KLVwG.1761.7.2019): Anzeigepflicht auch beim Bezug einer
  Pension; Rückerstattung nur für die Zeit, bis die Behörde auf anderem Weg Kenntnis hatte.
* **LVwG Kärnten 1. 9. 2024, KLVwG-1320/2/2024** (ECLI:AT:LVWGKA:2024:KLVwG.1320.2.2024): rückwirkende Einstellung nach § 27
  aufgehoben; die Mitwirkungspflicht nach § 22 ist hier nicht modelliert.

## Nicht modelliert

* § 25 Abs 2 und 3 (Bescheid oder schriftliche Erledigung), § 28 (Beschwerde), § 30 ff. Ob Ziel erreicht oder Inanspruchnahme unmöglich ist (§ 27 Abs 2 lit a, b),
  ist eine Eingabe.
* Die Ausnahme des § 29 Abs 3 (Teilbeträge, Stundung, Nachsicht) ist eine Wertung der Behörde; § 29a Abs 1 bis 3 (Stundung,
  Nachsicht, Zivilrechtsweg).
* Die Verjährung der Verfolgung (§ 31 VStG), die Strafbemessung und die Subsidiarität nach § 22 VStG außer als Eingabe.
* @nicht-modelliert 20000218/p25/abs2: Bescheid, Auflagen, Befristungen
* @nicht-modelliert 20000218/p25/abs3: schriftliche Erledigung
* @nicht-modelliert 20000218/p26/abs1: Neubemessung bei Änderung der Umstände; keine Rechenregel
* @nicht-modelliert 20000218/p29@LKT40019865/abs3: Teilbeträge, Stundung, Nachsicht: Ermessen
* @nicht-modelliert 20000218/p29@LKT40019865/abs4: Hinweispflicht der Behörde
* @nicht-modelliert 20000218/p29a/abs1: Stundung und Nachsicht: Ermessen
* @nicht-modelliert 20000218/p29a/abs2: Bescheid
* @nicht-modelliert 20000218/p29a/abs3: Zivilrechtsweg nach Mahnung
-/

-- Modultabelle: §§ 25, 26, 27, 29, 29a, 50 K-ChG: Anzeige, Einstellung, Rückerstattung, Strafen | `gerichtlich_strafbar_keine_uebertretung`, `ohne_verletzung_keine_rueckerstattung`

namespace AustrianLawLean.KtnChancG.Pflichten

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- Beginn der gelesenen Fassung der §§ 25, 29, 29a. -/
def fassung29 : Datum := ⟨2024, 11, 29⟩

/-- Beginn der gelesenen Fassung des § 27 (§ 27 Abs 2 lit d, auf Antrag, gibt es erst seit dann). -/
def fassung27 : Datum := ⟨2023, 5, 1⟩

/-- Beginn der gelesenen Fassung des § 50. -/
def fassung50 : Datum := ⟨2014, 1, 1⟩

/-- Muss eine Änderung angezeigt werden? Jede Änderung maßgeblicher Umstände (Vermögen, Einkommen, Wohnverhältnisse,
    Personenstand), Aufenthalte in Kranken- oder Kuranstalten und sonstige Abwesenheiten über zwei Wochen. -/
inductive Aenderung where
  /-- Vermögens-, Einkommens-, Wohnverhältnisse, Personenstand oder anderes Maßgebliches. -/
  | massgeblicherUmstand
  /-- Aufenthalt in Kranken- oder Kuranstalt. -/
  | anstaltsaufenthalt
  /-- Sonstige Abwesenheit in Tagen. -/
  | abwesenheit (tage : Nat)

/-- **§ 29 Abs 1:** Anzeigepflichtig? „länger als zwei Wochen“ heißt mehr als 14 Tage; der Zusatz gilt für sonstige
    Abwesenheiten, nicht für Anstaltsaufenthalte (Lesart des Satzbaus „sowie Aufenthalte … oder sonstige, länger als zwei Wochen
    dauernde Abwesenheiten“).
    @key 20000218/p29@LKT40019865/abs1 -/
def anzeigepflichtig : Aenderung → Bool
  | .massgeblicherUmstand => true
  | .anstaltsaufenthalt => true
  | .abwesenheit t => decide (14 < t)

/-- Rechtzeitig angezeigt? Vier Wochen (28 Tage) ab Kenntnis. `none`, wenn Stichtag oder Kenntnis vor der gelesenen Fassung liegen
    (damit auch keine Frist aus dem Frühjahr 2020). -/
def anzeigeRechtzeitig (stichtag kenntnis anzeige : Datum) : Option Wertung :=
  if Datum.lt stichtag fassung29 || Datum.lt kenntnis fassung29 then none
  else some (Fristende.rechtzeitigAvgOderArt5 (Datum.plusTage kenntnis 28) anzeige)

/-- Die Gründe einer Rückerstattung nach § 29 Abs 2. -/
structure Bezugsumstaende where
  /-- Die Anzeigepflicht nach Abs 1 verletzt. -/
  anzeigeVerletzt : Bool
  /-- Bewusst unwahre Angaben. -/
  unwahr : Wertung
  /-- Bewusste Verschweigung wesentlicher Tatsachen. -/
  verschwiegen : Wertung
  /-- Zu Unrecht in Anspruch genommen. -/
  zuUnrecht : Bool
  /-- Ab diesem Tag wusste die Behörde von der Änderung auf anderem Weg (`none`: nie). -/
  behoerdeKenntAb : Option Datum

/-- **§ 29 Abs 2** (mit LVwG Kärnten KLVwG-1761/7/2019): Ist für die im Monat `monat` (Jahr und Monat zählen) bezogene Leistung
    Rückerstattung oder angemessener Ersatz nach § 29 geschuldet? `nein` sagt nur etwas über diesen Anspruch; ein Kostenersatz
    nach § 19 Abs 1 (lit c, d: nachträglich bekanntes Vermögen oder Einkommen) hängt davon nicht ab, siehe `KtnChancG.Ersatz`. Wegen der Anzeigeverletzung nur bis einschließlich des Monats, in dem die Behörde auf
    anderem Weg Kenntnis erlangt hat (so das Erkenntnis: Kenntnis am 13. 4., Rückerstattung bis April); bewusst falsche Angaben und
    Verschweigen sind davon nicht berührt (Lesart: das Erkenntnis betraf nur die Anzeigepflicht).
    @key 20000218/p29@LKT40019865/abs2 -/
def rueckerstattungGeschuldet (monat : Datum) (u : Bezugsumstaende) : Wertung :=
  if !u.zuUnrecht then .nein
  else
    let ueberAnzeige : Wertung :=
      if !u.anzeigeVerletzt then .nein
      else match u.behoerdeKenntAb with
        | none => .ja
        | some k => Wertung.ofBool (Datum.le ⟨monat.jahr, monat.monat, 1⟩ ⟨k.jahr, k.monat, 1⟩)
    ueberAnzeige.oder (u.unwahr.oder u.verschwiegen)

/-- **§ 29 Abs 5:** Letzter Tag, bis zu dem die Rückerstattung gefordert werden darf: 30 Jahre seit Ablauf des Monats, in dem die
    Leistung zu Unrecht in Anspruch genommen wurde.
    @key 20000218/p29@LKT40019865/abs5 -/
def rueckforderungsEnde (monat : Datum) : Datum :=
  ⟨monat.jahr + 30, monat.monat, Datum.tageImMonat (monat.jahr + 30) monat.monat⟩

/-- Darf am Tag `tag` noch gefordert werden? `none` bei einer Leistung vor dem 1. 4. 2021 und wenn `tag` vor dem 29. 11. 2024 liegt: die 30 Jahre stehen erst seit dann im Gesetz. -/
def rueckforderungZulaessig (monat tag : Datum) : Option Wertung :=
  if Datum.lt tag fassung29 || Datum.lt monat ⟨2021, 4, 1⟩ then none
  else some (Fristende.rechtzeitigMitOderOhneVerschiebung (rueckforderungsEnde monat) tag)

/-- **§ 29a Abs 4:** Der Kostenbeitrag darf bis drei Jahre seit Ablauf des Jahres der Leistung eingefordert werden. `none`, wenn `tag` vor dem
    29. 11. 2024: die Grenze steht erst seit dann im Gesetz.
    @key 20000218/p29a/abs4 -/
def kostenbeitragEinforderbar (leistungsjahr : Nat) (tag : Datum) : Option Wertung :=
  if Datum.lt tag fassung29 || decide (leistungsjahr < 2022) then none
  else some (Fristende.rechtzeitigMitOderOhneVerschiebung ⟨leistungsjahr + 3, 12, 31⟩ tag)

/-- **§ 25 Abs 1:** Letzter Tag, an dem über den Antrag zu entscheiden ist: vier Monate nach Einlangen.
    @key 20000218/p25/abs1 -/
def entscheidungBis (stichtag eingang entscheidung : Datum) : Option Wertung :=
  if Datum.lt stichtag fassung29 then none
  else some (Fristende.rechtzeitigMitOderOhneVerschiebung (Datum.plusMonate eingang 4) entscheidung)

/-- **§ 25 Abs 4:** Anteiliger Betrag nach § 8 im Antragsmonat, ab dem Antragstag, Monat zu 30 Tagen. `none` bei Tag 31, Tag 0 und
    wenn keine ganzen Cent herauskommen (das Gesetz rundet nicht).
    @key 20000218/p25/abs4 -/
def anteiligerErstmonat (stichtag : Datum) (monatsbetrag antragsTag : Nat) : Option Nat :=
  if Datum.lt stichtag fassung29 then none
  else if antragsTag = 0 || decide (30 < antragsTag) then none
  else if (monatsbetrag * (31 - antragsTag)) % 30 = 0 then some (monatsbetrag * (31 - antragsTag) / 30) else none

/-- **§ 26 Abs 2:** Muss bei einer Neubemessung einer Dauerleistung ein Bescheid ergehen, die aus einer Änderung dieses Gesetzes,
    von Verordnungen oder gesetzlicher Leistungsanpassungen folgt? Mindert oder beendet sie die Leistung, gilt die Grundregel des
    § 25 Abs 2 (`ja` bei Rechtsanspruch); sonst nur auf Verlangen binnen zwei Monaten ab der Mitteilung. Ohne Rechtsanspruch gibt
    es keinen Bescheid, sondern eine schriftliche Erledigung (§ 25 Abs 3).
    @key 20000218/p26/abs2 -/
def neubemessungBescheid (rechtsanspruch minderungOderEinstellung verlangtBinnenZweiMonaten : Bool) : Bool :=
  rechtsanspruch && (minderungOderEinstellung || verlangtBinnenZweiMonaten)

/-- **§ 26 Abs 3:** Rückwirkende Zuerkennung höchstens sechs Monate vor Antragstellung und nur, wenn im Interesse und zur
    Vermeidung sozialer Härten erforderlich. `tag` ist der Beginn der Rückwirkung; die sechs Monate werden wie in § 19 Abs 6
    zurückgerechnet (am Monatsletzten mit offenem Rand). Die sechs Monate stehen im Einschub „insbesondere in Form der
    Kostenübernahme“: Für ältere Zeiten ist das Ergebnis `offen`, wenn die Zuerkennung erforderlich ist (Lesart).
    @key 20000218/p26/abs3 -/
def rueckwirkungZulaessig (antrag tag : Datum) (erforderlich : Wertung) : Wertung :=
  if Datum.le antrag tag then .ja
  else match Ersatz.innerhalbMonate antrag tag 6 with
    | .nein => Wertung.und erforderlich .offen
    | w => w.und erforderlich

/-- Ergebnis der Einstellung nach § 27. -/
inductive Einstellung where
  | muss
  | kann
  | keine
  | offen
  deriving DecidableEq, Repr

/-- Die Umstände nach § 27. -/
structure Einstellungsgruende where
  /-- Abs 1: Voraussetzungen liegen nicht mehr vor. -/
  voraussetzungenWeg : Wertung
  /-- Gehört die Leistung zum 2. Abschnitt? Nur dann gilt Abs 2. -/
  abschnitt2 : Bool
  /-- Abs 2: Ziel erreicht oder nicht erreichbar, nicht mehr in Anspruch nehmbar. -/
  zielOderUnmoeglich : Wertung
  /-- Abs 2 lit c: länger als sechs Monate nicht in Anspruch genommen (auch um Tage). -/
  laengerAlsSechsMonateUngenutzt : Bool
  /-- Abs 2 lit d: auf Antrag. -/
  antrag : Bool
  /-- Abs 3: Leistung zur beruflichen Eingliederung (§ 11 Abs 2, 3) und dadurch Anspruch auf Alterspension erworben oder das
      65. Lebensjahr vollendet. -/
  eingliederungBeendet : Bool
  /-- Abs 4 lit a: ohne triftigen Grund verweigert. -/
  verweigert : Wertung
  /-- Abs 4 lit b: Erfolg vorsätzlich oder grob fahrlässig vereitelt. -/
  vereitelt : Wertung

/-- **§ 27:** `muss` (Abs 1, 2; nach Abs 3 gilt die Leistung als eingestellt), `kann` (Abs 4), sonst `keine`; offene Wertungen bleiben `offen`, außer ein Muss-Grund steht fest.
    
    `none`, wenn der Stichtag vor dem 1. 5. 2023 liegt.
    @key 20000218/p27/abs1
    @key 20000218/p27/abs2
    @key 20000218/p27/abs3
    @key 20000218/p27/abs4 -/
def einstellung (stichtag : Datum) (g : Einstellungsgruende) : Option Einstellung :=
  if Datum.lt stichtag fassung27 then none else some <|
  let abs2 := g.zielOderUnmoeglich.oder (Wertung.ofBool (g.laengerAlsSechsMonateUngenutzt || g.antrag))
  let muss := (g.voraussetzungenWeg.oder (Wertung.ofBool g.eingliederungBeendet)).oder ((Wertung.ofBool g.abschnitt2).und abs2)
  match muss with
  | .ja => .muss
  | .offen => .offen
  | .nein => match g.verweigert.oder g.vereitelt with
    | .ja => .kann
    | .offen => .offen
    | .nein => .keine

/-- Die Verwaltungsübertretungen nach § 50 Abs 1. -/
inductive Tat where
  /-- lit a: Organen entgegen § 45 Abs 4 Einsicht nicht ermöglicht oder Auskünfte nicht erteilt. -/
  | einsichtVerweigert
  /-- lit b, erster Fall: Anzeigepflicht (§ 29 Abs 1) nicht oder nicht rechtzeitig erfüllt. -/
  | anzeige
  /-- lit b, zweiter Fall: „Auskunftspflicht gemäß § 22 Abs. 1“ nicht oder nicht rechtzeitig erfüllt (siehe Befund). -/
  | auskunft
  /-- lit c: vorsätzlich durch unwahre Angaben oder Verschweigen Leistungen in Anspruch genommen. -/
  | erschlichen (vorsatz : Wertung)
  deriving Repr

/-- Strafrahmen: Geldstrafe in Cent und Ersatzfreiheitsstrafe in Wochen, jeweils Höchstmaß. -/
structure Rahmen where
  geldMax : Nat
  ersatzWochenMax : Nat
  deriving DecidableEq, Repr

/-- **§ 50 Abs 3:** 8 000 Euro und sechs Wochen für lit a, 800 Euro und eine Woche für lit b und c.
    @key 20000218/p50/abs3 -/
def rahmen : Tat → Rahmen
  | .einsichtVerweigert => ⟨800000, 6⟩
  | .anzeige | .auskunft | .erschlichen _ => ⟨80000, 1⟩

/-- **§ 50 Abs 1:** Ist die vollendete Tat eine Verwaltungsübertretung? Der Versuch ist strafbar (Abs 2), setzt aber Vorsatz
    voraus (§ 8 Abs 1 VStG) und ist hier nicht gerechnet. Bildet sie
    den Tatbestand einer gerichtlich strafbaren Handlung, ist sie nach § 22 VStG nur dort strafbar, denn § 50 bestimmt nichts
    anderes (`gerichtlich`). Ohne Verschulden (mindestens Fahrlässigkeit, § 5 VStG, `verschulden`) keine Strafbarkeit. Für die Auskunftspflicht „gemäß § 22 Abs. 1“ ist das Ergebnis `offen`, weil § 22 Abs 1 keine solche
    Pflicht des Menschen mit Behinderung enthält. `none` vor dem 1. 1. 2014.
    @key 20000218/p50/abs1
    @key 20000218/p50/abs2 -/
def uebertretung (tatzeit : Datum) (t : Tat) (verschulden gerichtlich : Wertung) : Option Wertung :=
  if Datum.lt tatzeit fassung50 then none
  else some <| gerichtlich.nicht.und <| verschulden.und <| match t with
    | .erschlichen v => v
    | .auskunft => .offen
    | _ => .ja

/-! ## Sätze -/

/-- Bildet die Tat eine gerichtlich strafbare Handlung, ist sie keine Verwaltungsübertretung. -/
theorem gerichtlich_strafbar_keine_uebertretung (d : Datum) (t : Tat) (v : Wertung) (h : Datum.lt d fassung50 = false) :
    uebertretung d t v .ja = some .nein := by
  simp [uebertretung, h, Wertung.nicht, Wertung.und]

/-- Ohne Anzeigeverletzung, falsche Angaben und Verschweigen gibt es keine Rückerstattung, auch wenn zu Unrecht bezogen wurde. -/
theorem ohne_verletzung_keine_rueckerstattung (m : Datum) (k : Option Datum) :
    rueckerstattungGeschuldet m ⟨false, .nein, .nein, true, k⟩ = .nein := by
  cases k <;> rfl

/-- Nach dem Monat, in dem die Behörde Kenntnis erlangt hat, gibt es keine Rückerstattung mehr wegen der Anzeigeverletzung. -/
theorem kenntnis_der_behoerde_beendet (m k : Datum) (h : Datum.le ⟨m.jahr, m.monat, 1⟩ ⟨k.jahr, k.monat, 1⟩ = false) :
    rueckerstattungGeschuldet m ⟨true, .nein, .nein, true, some k⟩ = .nein := by
  simp [rueckerstattungGeschuldet, h, Wertung.ofBool, Wertung.oder]

/-- Der höchste Strafrahmen ist der für die verweigerte Einsicht. -/
theorem einsicht_hoechster_rahmen (t : Tat) : (rahmen t).geldMax ≤ (rahmen .einsichtVerweigert).geldMax := by
  cases t <;> simp [rahmen]

/-! ## Beispiele -/

example : einstellung ⟨2027, 1, 1⟩ ⟨.nein, false, .nein, false, false, true, .nein, .nein⟩ = some .muss := by decide
example : einstellung ⟨2023, 4, 30⟩ ⟨.nein, true, .nein, false, true, false, .nein, .nein⟩ = none := by decide
example : kostenbeitragEinforderbar 2018 ⟨2024, 11, 28⟩ = none := by decide
example : rueckforderungZulaessig ⟨2018, 4, 1⟩ ⟨2024, 11, 28⟩ = none := by decide

example : anzeigepflichtig (.abwesenheit 14) = false := by decide
example : anzeigepflichtig (.abwesenheit 15) = true := by decide
example : anzeigepflichtig .anstaltsaufenthalt = true := by decide
/-- Kenntnis am 1. 3. 2027: 28 Tage später ist Montag, der 29. 3. 2027 (Ostermontag): Dienstag noch rechtzeitig. -/
example : anzeigeRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ ⟨2027, 3, 30⟩ = some .ja := by decide +kernel
example : anzeigeRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ ⟨2027, 3, 31⟩ = some .nein := by decide +kernel
example : anzeigeRechtzeitig ⟨2024, 11, 28⟩ ⟨2024, 11, 1⟩ ⟨2024, 11, 2⟩ = none := by decide

example : rueckerstattungGeschuldet ⟨2018, 4, 30⟩ ⟨true, .nein, .nein, true, some ⟨2018, 4, 13⟩⟩ = .ja := by decide
example : rueckerstattungGeschuldet ⟨2018, 3, 1⟩ ⟨true, .nein, .nein, true, some ⟨2018, 4, 13⟩⟩ = .ja := by decide
example : rueckerstattungGeschuldet ⟨2018, 5, 1⟩ ⟨true, .nein, .nein, true, some ⟨2018, 4, 13⟩⟩ = .nein := by decide
example : rueckerstattungGeschuldet ⟨2018, 5, 1⟩ ⟨true, .ja, .nein, true, some ⟨2018, 4, 13⟩⟩ = .ja := by decide
example : rueckerstattungGeschuldet ⟨2018, 5, 1⟩ ⟨false, .nein, .offen, true, none⟩ = .offen := by decide
example : rueckerstattungGeschuldet ⟨2018, 5, 1⟩ ⟨true, .ja, .ja, false, none⟩ = .nein := by decide

example : rueckforderungsEnde ⟨2027, 2, 10⟩ = ⟨2057, 2, 28⟩ := by decide
/-- Leistung im März 2027: 31. 3. 2057 ist ein Samstag, bis Montag offen. -/
example : rueckforderungZulaessig ⟨2027, 3, 5⟩ ⟨2057, 3, 31⟩ = some .ja := by decide +kernel
example : rueckforderungZulaessig ⟨2027, 3, 5⟩ ⟨2057, 4, 2⟩ = some .offen := by decide +kernel
example : rueckforderungZulaessig ⟨2027, 3, 5⟩ ⟨2057, 4, 3⟩ = some .nein := by decide +kernel
example : kostenbeitragEinforderbar 2027 ⟨2030, 12, 31⟩ = some .ja := by decide +kernel
example : kostenbeitragEinforderbar 2027 ⟨2031, 1, 1⟩ = some .nein := by decide +kernel

/-- Antrag am 15. 3. 2027: vier Monate später ist der 15. 7. 2027 (Donnerstag). -/
example : entscheidungBis ⟨2027, 3, 15⟩ ⟨2027, 3, 15⟩ ⟨2027, 7, 15⟩ = some .ja := by decide +kernel
example : entscheidungBis ⟨2027, 3, 15⟩ ⟨2027, 3, 15⟩ ⟨2027, 7, 16⟩ = some .nein := by decide +kernel

/-- 900 Euro im Monat, Antrag am 16.: 15 von 30 Tagen, 450 Euro. -/
example : anteiligerErstmonat ⟨2027, 1, 1⟩ 90000 16 = some 45000 := by decide
example : anteiligerErstmonat ⟨2027, 1, 1⟩ 90000 1 = some 90000 := by decide
example : anteiligerErstmonat ⟨2027, 1, 1⟩ 90000 30 = some 3000 := by decide
example : anteiligerErstmonat ⟨2027, 1, 1⟩ 90000 31 = none := by decide
example : anteiligerErstmonat ⟨2027, 1, 1⟩ 10001 2 = none := by decide

example : neubemessungBescheid true false false = false := by decide
example : neubemessungBescheid true false true = true := by decide
example : neubemessungBescheid false true true = false := by decide
example : rueckwirkungZulaessig ⟨2027, 7, 1⟩ ⟨2027, 1, 1⟩ .ja = .ja := by decide
example : rueckwirkungZulaessig ⟨2027, 7, 1⟩ ⟨2026, 12, 31⟩ .ja = .offen := by decide
example : rueckwirkungZulaessig ⟨2027, 7, 1⟩ ⟨2027, 5, 1⟩ .offen = .offen := by decide
/-- Antrag am 28. 2. 2027 (Monatsletzter): Rückwirkung ab 29. 8. 2026 liegt im offenen Rand. -/
example : rueckwirkungZulaessig ⟨2027, 2, 28⟩ ⟨2026, 8, 29⟩ .ja = .offen := by decide

example : einstellung ⟨2027, 1, 1⟩ ⟨.nein, true, .nein, true, false, false, .nein, .nein⟩ = some .muss := by decide
example : einstellung ⟨2027, 1, 1⟩ ⟨.nein, true, .nein, false, false, false, .nein, .nein⟩ = some .keine := by decide
example : einstellung ⟨2027, 1, 1⟩ ⟨.nein, true, .nein, false, false, false, .ja, .nein⟩ = some .kann := by decide
example : einstellung ⟨2027, 1, 1⟩ ⟨.offen, true, .nein, false, false, false, .ja, .nein⟩ = some .offen := by decide
example : einstellung ⟨2027, 1, 1⟩ ⟨.offen, true, .nein, false, true, false, .nein, .nein⟩ = some .muss := by decide

example : einstellung ⟨2027, 1, 1⟩ ⟨.nein, false, .ja, true, true, false, .nein, .nein⟩ = some .keine := by decide

example : rahmen (.erschlichen .ja) = ⟨80000, 1⟩ := by decide
example : uebertretung ⟨2027, 1, 1⟩ .anzeige .ja .nein = some .ja := by decide
example : uebertretung ⟨2027, 1, 1⟩ .auskunft .ja .nein = some .offen := by decide
example : uebertretung ⟨2027, 1, 1⟩ .auskunft .ja .ja = some .nein := by decide
example : uebertretung ⟨2027, 1, 1⟩ (.erschlichen .nein) .ja .nein = some .nein := by decide
example : uebertretung ⟨2027, 1, 1⟩ (.erschlichen .ja) .ja .offen = some .offen := by decide
example : uebertretung ⟨2027, 1, 1⟩ .anzeige .nein .nein = some .nein := by decide
example : uebertretung ⟨2013, 12, 31⟩ .einsichtVerweigert .ja .nein = none := by decide

end AustrianLawLean.KtnChancG.Pflichten

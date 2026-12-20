import AustrianLawLean.EStG.AbsetzungAbnutzung
import AustrianLawLean.EStG.Arbeitgeberleistungen
import AustrianLawLean.Grundlagen.Datum

/-! # Abschreibung, Kilometergeld und Fahrzeugkosten

Keine Rechtsauskunft. Siehe README.

Fassung: RIS 20.12.2026, KmGV § 2 (NOR40265939).

§ 2 Abs 2 Strich 1 (Auszug): „Datum,“

Weitere Rechtsgrundlagen und Abgrenzungen (Auswahl, keine Vollabdeckung):
* EStG 1988 § 7 (NOR40225593)
* EStG 1988 § 8 (NOR40225594)
* EStG 1988 § 13 (NOR40241821)
* EStG 1988 § 20 (NOR40248368)
* EStG 1988 § 26 (NOR40280877)
* EStG 1988 § 124b (NOR40280839)
* PKW-Angemessenheitsverordnung § 1 (NOR40058879)
* PKW-Angemessenheitsverordnung § 2 (NOR40058880)
* PKW-Angemessenheitsverordnung § 3 (NOR40058881)
* PKW-Angemessenheitsverordnung § 4 (NOR40058882)
* KmGV § 1 (NOR40265938)
* KmGV § 3 (NOR40265940)
* KmGV § 4 (NOR40265941)
* KmGV § 5 (NOR40265942)
* RGV § 10 (NOR40269627)
* Sachbezugswerteverordnung § 4 (NOR40280684)
* Sachbezugswerteverordnung § 8 (NOR40280685)

## Rechtsprechung

VwGH 98/14/0165 (ECLI:AT:VWGH:2004:1998140165.X03) zur Luxustangente bei Gebrauchtfahrzeugen und 2006/15/0169 (ECLI:AT:VWGH:2008:2006150169.X01) zum Anschaffungszeitpunkt sind nur Kontext. Der höhere Gebrauchtpreis bleibt offen.

## Stellen außerhalb der Kernregel

@nicht-modelliert 20012716/p2/abs1: Die Nachweisform und Verlässlichkeit werden extern festgestellt.
@nicht-modelliert 20012716/p2/abs2/satz1: Die Nachweisform und Verlässlichkeit werden extern festgestellt.

## Befunde

* **Modellgrenze** (`fahrzeug`) — Die Quote für Leasing und Miete bestimmt keinen Aktivposten nach EStG § 8 Abs. 6 Z 2. Die Mindestdauer für Neufahrzeuge ist eine eigene Prüfung.
* **Annahme** (`jahresCent`) — KmGV §§ 3–5. Gemischte Fahrzeuge über der gemeinsamen Grenze bleiben ohne Auswahl offen. Arbeitgeberersatz wird gesondert in dienstreiseInland behandelt.
* **Annahme** (`betrag`) — EStG § 7. Die steuerlich zulässige Kostenbasis ist vorzugeben. Die Funktion verbindet den Pkw-Grenzbetrag und den Vorsteuerabzug nicht automatisch mit der AfA.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Wortlautfrage** (`gebrauchtCent`) — PKW-AngemessenheitsVO §§ 1–2. Gilt bei Kauf innerhalb von 60 Monaten zusätzlich die absolute Grenze? Bei 39.000 Euro rabattiertem Neupreis und 42.000 Euro Kaufpreis ergibt die reine Verhältnisrechnung 42.000 Euro, mit zusätzlicher Deckelung 40.000 Euro. Für diese Konstellation gibt die Berechnung keinen eindeutigen Betrag zurück.

## Nicht modelliert

* Leasing-Aktivposten, Vorsteuergrenzen für Elektrofahrzeuge, Methodenwechsel und abweichende Wirtschaftsjahre.
-/
-- Modultabelle: Abschreibung, Kilometergeld und Fahrzeugkosten | `firmenwert`, `rest`, `neuPkw`

/- EStG § 8 Abs. 3 und Abs. 6 Z 1 Satz 1, RIS 10004570, 20.12.2026.
   Nur im Rechtsstand 2026, ohne Altfälle (§ 114 Abs. 3, § 124a Z 2).
   Jahresbetrag vor § 7 Abs. 2, Centdivision wie linearJahrCent abgerundet.
   Nur entgeltlich erworbener Firmenwert, keine Altbestände. Die Fahrzeugprüfung
   betrifft neue Pkw/Kombi im Anlagevermögen, keine Leasing-, Ausscheidens- oder Gebrauchtfälle.
   Fahrzeugklassifikation vorab geklärt, Verordnungsermächtigung nicht modelliert. -/
namespace AustrianLawLean.EStG.Sonderdauer
open AbsetzungAbnutzung

inductive Betrieb where
  | landForst | gewerbe | sonstiger

def firmenwert (art : Betrieb) (kostenCent : Nat) : Option Nat :=
  match art with
  | .sonstiger => none
  | _ => some (linearJahrCent kostenCent 15)

theorem rest (ak : Nat) :
    15 * linearJahrCent ak 15 + ak % 15 = ak := linear_summe ak 15 (by decide)

inductive Grenze where
  | ungueltig | ausgenommen | unterschritten | eingehalten
  deriving DecidableEq

/-- Nur die Achtjahresuntergrenze, keine Aussage über die angemessene Dauer.
    Anteil in Basispunkten, nur gewerbliche Personenbeförderung. -/
def neuPkw (monate : Nat) (fahrschule : Bool) (anteil : Nat) : Grenze :=
  if anteil > 10000 || monate = 0 then .ungueltig
  else if fahrschule || decide (8000 ≤ anteil) then .ausgenommen
  else if monate < 96 then .unterschritten else .eingehalten

theorem pkwDauerUntergrenze (m : Nat) (a : Nat) (hm : 0 < m) (h : a < 8000) :
    neuPkw m false a = .unterschritten ↔ m < 96 := by
  simp [neuPkw, Nat.not_le.mpr h, Nat.ne_of_gt hm, show ¬ a > 10000 by omega]

example : firmenwert .gewerbe 15000000 = some 1000000 ∧ firmenwert .sonstiger 100 = none ∧
    neuPkw 96 false 10001 = .ungueltig ∧ neuPkw 0 false 0 = .ungueltig ∧
    neuPkw 95 false 7999 = .unterschritten ∧ neuPkw 96 false 7999 = .eingehalten ∧
    neuPkw 84 false 8000 = .ausgenommen ∧ neuPkw 60 true 0 = .ausgenommen := by decide
end AustrianLawLean.EStG.Sonderdauer

/- RIS 10004570 §§ 7, 13, 124b Z 342, 356 und 387. Fassung 20.12.2026
   sowie § 13 vom 31.12.2022. Alle Beträge in Cent wie im Grundmodul.
   Nur Kalenderwirtschaftsjahre, Inbetriebnahme im Anschaffungsjahr,
   durchgehende Nutzung ab Inbetriebnahme, danach volle Jahre, kein Methodenwechsel. -/
namespace AustrianLawLean.EStG.AnlagenErgaenzung
open AbsetzungAbnutzung AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

structure Anlage where
  gut : Wirtschaftsgut
  anschaffung : Datum
  inbetriebnahme : Datum
  kosten : Nat -- bereits steuerlich zulässige Bemessungsgrundlage
  prozent : Nat
  elektrizitaet : Bool
  ugbVoraussetzungen : Wertung

def satz (a : Anlage) (jahr : Nat) : Nat :=
  if a.elektrizitaet && a.anschaffung.jahr < 2026 && 2027 ≤ jahr && jahr ≤ 2029
  then min a.prozent 10 else a.prozent

private def lauf (a : Anlage) : Nat → Nat × Nat
  | 0 =>
    let voll := degressivJahrCent a.kosten (satz a a.anschaffung.jahr)
    let afa := if a.inbetriebnahme.monat ≤ 6 then voll else voll / 2
    (a.kosten - afa, afa)
  | n+1 =>
    let rest := (lauf a n).1
    let afa := degressivJahrCent rest (satz a (a.anschaffung.jahr+n+1))
    (rest - afa, afa)

/-- Kein Betrag bei offener, unzulässiger oder nicht erfasster Methode.
    Bei fehlender Entkopplung muss die UGB-Prüfung positiv abgeschlossen sein.

    Annahme — EStG § 7. Die steuerlich zulässige Kostenbasis ist vorzugeben. Die Funktion verbindet
    den Pkw-Grenzbetrag und den Vorsteuerabzug nicht automatisch mit der AfA. -/
def betrag (a : Anlage) (jahr : Nat) : Option Nat :=
  let d := a.anschaffung
  if d.gueltig && a.inbetriebnahme.gueltig && d.le a.inbetriebnahme &&
      d.jahr == a.inbetriebnahme.jahr && Datum.lt ⟨2020,6,30⟩ d && d.jahr ≤ jahr &&
      degressiverSatzZulaessig a.prozent && degressivMoeglich a.gut == .ja &&
      (d.jahr < 2023 || (a.elektrizitaet && d.jahr < 2026) || a.ugbVoraussetzungen == .ja)
  then some (lauf a (jahr - d.jahr)).2 else none

private def neu : Anlage := ⟨musterNeuesGut, ⟨2025,7,1⟩,⟨2025,7,1⟩,10000000,30,false,.ja⟩

private def juni := {neu with anschaffung := ⟨2025,6,30⟩}
example : betrag {juni with inbetriebnahme := ⟨2025,6,30⟩} 2025 = some 3000000 ∧
    betrag juni 2025 = some 1500000 ∧
    betrag {neu with inbetriebnahme := ⟨2025,6,30⟩} 2025 = none ∧
    betrag neu 2025 = some 1500000 ∧ betrag neu 2026 = some 2550000 ∧
    betrag { neu with prozent := 31 } 2025 = none ∧
    betrag { neu with prozent := 250 } 2025 = none ∧
    betrag { neu with ugbVoraussetzungen := .offen } 2025 = none ∧
    betrag { neu with anschaffung := ⟨2020,6,30⟩ } 2020 = none ∧
    betrag { neu with elektrizitaet := true } 2027 = some 595000 ∧
    satz { neu with elektrizitaet := true } 2029 = 10 ∧
    satz { neu with elektrizitaet := true } 2030 = 30 := by decide

/-- Nur § 4 Abs. 3, voller Kaufpreis in einer Zahlung. Eigenschaften und
    Wahlrecht gelten einheitlich für alle eingegebenen Teile. Die Grenze
    richtet sich nach dem Anschaffungswirtschaftsjahr, nicht dem Zahlungsjahr. -/
def sofort (teile : List Nat) (einheit : Wertung)
    (abnutzbareAnlage zurEntgeltlichenUeberlassungBestimmt gewaehlt : Bool)
    (anschaffungsjahr zahlung jahr : Nat) : Option Nat := do
  if teile.isEmpty || anschaffungsjahr < 2020 || zahlung < anschaffungsjahr then none else
    let gueter ← kostenDesGuts teile einheit
    let grenze := if anschaffungsjahr < 2023 then 80000 else 100000
    if abnutzbareAnlage && gewaehlt && !zurEntgeltlichenUeberlassungBestimmt && zahlung == jahr
    then some ((gueter.filter (· ≤ grenze)).sum) else some 0

example : sofort [90000] .ja true false true 2022 2023 2023 = some 0 ∧
    sofort [90000] .ja true false true 2023 2024 2024 = some 90000 ∧
    sofort [60000,60000] .ja true false true 2023 2024 2024 = some 0 ∧
    sofort [60000,60000] .nein true false true 2023 2024 2024 = some 120000 ∧
    sofort [] .ja true false true 2023 2024 2024 = none := by decide
end AustrianLawLean.EStG.AnlagenErgaenzung

/- § 20 Abs. 1 Z 2 lit. b EStG 1988, § 12 Abs. 1 Z 2 KStG 1988,
   PKW-Angemessenheitsverordnung §§ 1, 4, RIS 20003797, 20.12.2026.
   Für angemessen nur neuer Pkw/Kombi im Anwendungsbereich der Verordnung, weder gebraucht
   noch geleast oder gemietet (§§ 2 und 3, auch keine Kurzzeitmiete).
   Die Einstufung für § 8 EStG und dessen Ausnahmen gelten nicht automatisch.
   Nur der Anschaffungsfall im selben Kalender- und Veranlagungsjahr.
   Keine Entscheidung zu Folgejahren, Vorsteuer, AfA oder Rundung. -/
namespace AustrianLawLean.EStG.PkwAngemessenheit

structure Kauf where
  fahrzeugCent : Nat
  unselbstaendigCent : Nat
  selbstaendigCent : Nat
  deriving DecidableEq, Repr

/-- Brutto einschließlich Umsatzsteuer und NoVA, selbständig bewertbare
    Sonderausstattung bleibt separat. -/
def basis (k : Kauf) := k.fahrzeugCent + k.unselbstaendigCent

inductive Ergebnis where
  | zeitraumOffen | basisNull
  /-- Anerkannter Anteil für anschaffungskostenabhängige Nutzungsaufwendungen
      als Zähler/Nenner, kein Kürzungsanteil. -/
  | anteil (anerkanntCent gesamtCent : Nat)
  deriving DecidableEq, Repr

def angemessen (anschaffungsjahr veranlagungsjahr : Nat) (k : Kauf) : Ergebnis :=
  if veranlagungsjahr < 2004 || anschaffungsjahr != veranlagungsjahr then .zeitraumOffen
  else if basis k = 0 then .basisNull
  else .anteil (min (basis k) (if anschaffungsjahr = 2004 then 3400000 else 4000000)) (basis k)

theorem selbstaendig_unabhaengig (k : Kauf) (a v s : Nat) :
    angemessen a v { k with selbstaendigCent := s } = angemessen a v k := rfl

example : angemessen 2003 2004 ⟨4000000,0,0⟩ = .zeitraumOffen ∧
    angemessen 2004 2005 ⟨4000000,0,0⟩ = .zeitraumOffen ∧
    angemessen 2004 2004 ⟨3400001,0,0⟩ = .anteil 3400000 3400001 ∧
    angemessen 2005 2005 ⟨3400001,0,0⟩ = .anteil 3400001 3400001 ∧
    angemessen 2026 2026 ⟨0,0,500⟩ = .basisNull ∧
    angemessen 2026 2026 ⟨3999999,1,100000⟩ = .anteil 4000000 4000000 ∧
    angemessen 2026 2026 ⟨3999999,2,0⟩ = .anteil 4000000 4000001 := by decide
end AustrianLawLean.EStG.PkwAngemessenheit

namespace AustrianLawLean.Kilometer

/- KmGV §§ 1–5 (20012716), RGV § 10 (10008156), 2026.
   Ganze km je Jahreskategorie über alle Fahrzeuge, keine Mitfahrer, keine Pendelfahrten.
   Pro Wirtschaftsjahr bei Betrieb, sonst Kalenderjahr. § 3 schließt weitere
   AfA für dieselben pauschal abgegoltenen Fahrten aus. -/
inductive Fahrzeug where | pkw | motorradOderMoped | rad deriving DecidableEq
inductive Fall where | privatImBetrieb | betriebsvermoegen | beruflich deriving DecidableEq

/-- § 2 Abs 2 Strich 1.
    @key 20012716/p2/abs2/strich1, 20012716/p2/abs2/strich2, 20012716/p2/abs2/strich3, 20012716/p2/abs2/strich4, 20012716/p2/abs2/strich5 -/
def nachweis (datum stand tagesKm vonBis zweck verlaesslich : Bool) :=
  datum && stand && tagesKm && vonBis && zweck && verlaesslich

private def cent (f : Fahrzeug) (art : Fall) (km : Nat) (belegt : Bool) : Option Nat :=
  if !belegt || art == .betriebsvermoegen then none
  else some (min km (if f == .rad then 3000 else 30000) * (if f == .pkw then 50 else 25))

/-- Pro Jahr einmal aufrufen. Bei gemischten Kfz oberhalb der gemeinsamen
    Grenze bleibt die Auswahl der Kilometer offen. Nur eigene Aufwendungen,
    kein steuerfreier Ersatz und kein kostenloses Firmenfahrzeug.

    Annahme — KmGV §§ 3–5. Gemischte Fahrzeuge über der gemeinsamen Grenze bleiben ohne Auswahl
    offen. Arbeitgeberersatz wird gesondert in dienstreiseInland behandelt. -/
def jahresCent (art : Fall) (pkw motor rad : Nat) (belegt gratisFahrzeug : Bool)
    (steuerfreierErsatzCent : Nat) : Option Nat := do
  if gratisFahrzeug || steuerfreierErsatzCent > 0 ||
     (pkw > 0 && motor > 0 && pkw + motor > 30000) then none else
    let a ← cent .pkw art pkw belegt
    let b ← cent .motorradOderMoped art motor belegt
    let c ← cent .rad art rad belegt
    return a+b+c

example : jahresCent .beruflich 40000 0 0 true false 0 = some 1500000 ∧
  jahresCent .beruflich 20000 20000 0 true false 0 = none ∧
  jahresCent .beruflich 1000 0 0 true true 0 = none ∧
  jahresCent .beruflich 1000 0 0 true false 50000 = none := by decide

theorem keinBetriebsfahrzeug (f : Fahrzeug) (km : Nat) (b : Bool) :
    cent f .betriebsvermoegen km b = none := by simp [cent]
example : cent .pkw .privatImBetrieb 30001 true = some 1500000 ∧
  cent .rad .beruflich 3001 true = some 75000 ∧
  cent .motorradOderMoped .beruflich 1 true = some 25 ∧
  cent .rad .beruflich 1 false = none := by decide
end AustrianLawLean.Kilometer

namespace AustrianLawLean.Sachbezug

/- SachbezugswerteVO 20001641 § 4 Abs. 1–2, § 8 Abs. 13. Fassung 1.1.2026
   und 20.12.2026. Einzelner Neuwagen ab Erstzulassung 2021, ganzjährig.
   Nur WLTP/WMTC nach § 8 Abs. 8 Z 1. Altfassung nach Z 2 ausgeschlossen.
   Kein fehlender Messwert als Ersatz für die Einordnung nach § 8.
   Privatnutzung möglich. Keine Kostenbeiträge, kein Mini-Sachbezug.
   AK inkl. USt und NoVA in Cent, ohne Angemessenheitskürzung nach PKW-AngemessenheitsVO. -/
structure BruchCent where
  achtzigtausendstel : Nat
  deriving DecidableEq, Repr

def monat (lohnEndjahr erstjahr akCent : Nat) (co2 : Nat) (privatKmJahr : Option Nat) : Option BruchCent :=
  if akCent = 0 || lohnEndjahr < 2026 || erstjahr < 2021 || erstjahr > lohnEndjahr then none else
    let grenze := 141 - 3 * (min erstjahr 2025 - 2020)
    let satz := match co2 with
      | 0 => if lohnEndjahr = 2026 then 0 else if lohnEndjahr = 2027 then 150 else 250
      | g => if g ≤ grenze then 600 else 800
    some ⟨min akCent 4800000 * satz * (if privatKmJahr.any (· ≤ 6000) then 1 else 2)⟩

example : monat 2026 2025 5000000 0 none = some ⟨0⟩ ∧
  monat 2027 2025 5000000 0 none = some ⟨18000*80000⟩ ∧
  monat 2028 2025 5000000 0 none = some ⟨30000*80000⟩ ∧
  monat 2026 2025 5000000 126 (some 6000) = some ⟨36000*80000⟩ ∧
  monat 2026 2025 5000000 127 (some 6001) = some ⟨96000*80000⟩ := by decide
end AustrianLawLean.Sachbezug

namespace AustrianLawLean.EStG.AnlagenUndFahrzeuge
open AustrianLawLean AustrianLawLean.Grundlagen
/- EStG § 8 Abs. 6 Z 1 Satz 2. Vorbenutzung in vollen Monaten,
   unabhängig vom Zeitpunkt der Erstzulassung nach PKW-AngemessenheitsVO. -/
def gebraucht (vorher rest : Nat) (schule : Bool) (anteil : Nat) : EStG.Sonderdauer.Grenze :=
  if vorher = 0 ∨ rest = 0 then .ungueltig
  else EStG.Sonderdauer.neuPkw (vorher+rest) schule anteil

example : gebraucht 36 59 false 0 = .unterschritten ∧
  gebraucht 36 60 false 0 = .eingehalten ∧ gebraucht 36 1 false 8000 = .ausgenommen := by decide

/- § 13 EStG. Bilanzierung ab 2023 im Kalenderwirtschaftsjahr, Anschaffung
   und Betriebsbereitschaft im selben Jahr. Kein Zahlungszeitpunkt als Input.
   Wiederverwendung des reinen Grenz- und Einheitstests aus der Anlagenprüfung. -/
def bilanzGWG (teile : List Nat) (einheit : Wertung.Wertung) (abnutzbar ueberlassung wahl : Bool)
    (anschaffung jahr : Nat) : Option Nat :=
  if anschaffung < 2023 then none else
    EStG.AnlagenErgaenzung.sofort teile einheit abnutzbar ueberlassung wahl anschaffung anschaffung jahr

example : bilanzGWG [100000] .ja true false true 2026 2026 = some 100000 ∧
  bilanzGWG [100001] .ja true false true 2026 2026 = some 0 ∧
  bilanzGWG [100000] .ja true false true 2026 2027 = some 0 := by decide

/- PKW-AngemessenheitsVO §§ 2–3. Nur 2026, Erstzulassung und
   erste Vermietung ab 2005. 60-Monats-Grenze datumsscharf vorab prüfen.
   Bruttowerte ohne selbständige Ausstattung. -/
inductive Fahrzeugfall where
  | gebraucht (bis60Monate : Bool) (neupreisNachRabatt kaufpreis : Nat)
  | leasing (basisErstvermietung : Nat)
  | miete (tage basisErstvermietung : Nat)
/-- Bruch der anzuerkennenden Kosten, kein Geldbetrag. -/
inductive Anerkennungsquote where
  | fehler | auslegungOffen | kurzzeit | anteil (zaehler nenner : Nat)
  deriving DecidableEq, Repr

def begrenzt (basis : Nat) : Anerkennungsquote :=
  if basis = 0 then .fehler else .anteil (min 4000000 basis) basis

/-- Modellgrenze — Die Quote für Leasing und Miete bestimmt keinen Aktivposten nach EStG § 8 Abs. 6
    Z 2. Die Mindestdauer für Neufahrzeuge ist eine eigene Prüfung. -/
def fahrzeug : Fahrzeugfall → Anerkennungsquote
  | .gebraucht jung neu kauf => if kauf = 0 ∨ (jung ∧ neu = 0) then .fehler else if jung && kauf > max neu 4000000 then .auslegungOffen else begrenzt (if jung then neu else kauf)
  | .leasing basis => begrenzt basis
  | .miete tage basis => if tage = 0 then .fehler else if tage ≤ 21 then .kurzzeit else begrenzt basis

/-- Exakter Betrag in Cent als Zähler und Nenner vor Rundung.

    Wortlautfrage — PKW-AngemessenheitsVO §§ 1–2. Gilt bei Kauf innerhalb von 60 Monaten zusätzlich
    die absolute Grenze? Bei 39.000 Euro rabattiertem Neupreis und 42.000 Euro Kaufpreis ergibt
    die reine Verhältnisrechnung 42.000 Euro, mit zusätzlicher Deckelung 40.000 Euro. Der Fall bleibt offen. -/
def gebrauchtCent (jung : Bool) (neu kauf : Nat) : Option (Nat × Nat) :=
  match fahrzeug (.gebraucht jung neu kauf) with
  | .anteil z n => some (kauf*z,n)
  | _ => none

/-- VwGH 98/14/0165, ECLI:AT:VWGH:2004:1998140165.X03.
    Im jungen Gebrauchtfall bleibt bei nachgewiesenem Neupreis über der Grenze
    und positivem Kaufpreis bis zum Neupreis die Quote kleiner als eins.
    Keine Aussage zum offenen Fall eines höheren Kaufpreises. -/
theorem luxustangenteBeiGebrauchtkauf (neu kauf : Nat)
    (h : 4000000 < neu) (hk : 0 < kauf) (hle : kauf ≤ neu) :
    fahrzeug (.gebraucht true neu kauf) = .anteil 4000000 neu ∧ 4000000 < neu := by
  simp [fahrzeug, begrenzt, Nat.ne_of_gt hk, Nat.ne_of_gt (show 0 < neu by omega),
    Nat.max_eq_left (Nat.le_of_lt h), Nat.min_eq_left (Nat.le_of_lt h), Nat.not_lt_of_ge hle, h]

example : fahrzeug (.gebraucht true 0 4200000) = .fehler ∧
  fahrzeug (.gebraucht true 3900000 4200000) = .auslegungOffen ∧
  gebrauchtCent true 6000000 3000000 = some (2000000*6000000,6000000) ∧
  gebrauchtCent true 3900000 4200000 = none ∧
  fahrzeug (.gebraucht true 6000000 3000000) = .anteil 4000000 6000000 ∧
  fahrzeug (.gebraucht false 6000000 3000000) = .anteil 3000000 3000000 ∧
  fahrzeug (.miete 21 6000000) = .kurzzeit ∧
  fahrzeug (.miete 22 6000000) = .anteil 4000000 6000000 := by decide

/- KmGV § 3. Nur AfA für dieselben pauschal abgegoltenen Fahrten.
   Andere Aufwandsposten getrennt prüfen. Ergebnis nur Kilometergeld. -/
def mitAfA (kmGeld : Option Nat) (afaFuerDieselbenFahrten : Nat) : Option Nat :=
  match kmGeld with
  | none => none
  | some betrag => if betrag = 0 ∨ afaFuerDieselbenFahrten = 0 then some betrag else none

example : mitAfA (some 0) 1 = some 0 ∧
  mitAfA (AustrianLawLean.Kilometer.jahresCent .beruflich 100 0 0 true false 0) 1 = none ∧
  AustrianLawLean.Sachbezug.monat 2026 2026 6000000 130 none = some ⟨96000*80000⟩ ∧
  EStG.PkwAngemessenheit.angemessen 2026 2026 ⟨6000000,0,0⟩ = .anteil 4000000 6000000 := by decide
open AustrianLawLean AustrianLawLean.Grundlagen
/- § 26 Z 4 lit. b–c EStG. Bestätigte Inlandsdienstreise nach
   24-Stunden-Methode. Nächte ohne höheren Kostennachweis, keine Mahlzeiten.
   Nur bestätigte tatsächliche Nächte, maximal eine je angebrochenem
   24-Stunden-Block als Plausibilitätsgrenze dieses Modells.
   Jeweils nur der maximal begünstigte Teil des Arbeitgeberersatzes in Cent. -/
open EStG.Arbeitgeberleistungen in
def dienstreiseInland (minuten tagegeld naechte nachtgeld : Nat)
    (unterkunftGestellt : Bool) : Option (Nat × Nat) :=
  if minuten = 0 ∨ naechte > (minuten+1439)/1440 then none else
    some (min tagegeld (tagesgeldInlandCent minuten),
      if unterkunftGestellt then 0 else min nachtgeld (naechte * naechtigungInlandGrenzeCent 0))

example : dienstreiseInland 180 3000 0 1700 false = some (0,0) ∧
  dienstreiseInland 181 3000 0 0 false = some (1000,0) ∧
  dienstreiseInland 1440 4000 1 2000 false = some (3000,1700) ∧
  dienstreiseInland 1440 4000 1 2000 true = some (3000,0) ∧
  dienstreiseInland 0 0 1 1700 false = none ∧
  dienstreiseInland 180 3000 5 8500 false = none := by decide
end AustrianLawLean.EStG.AnlagenUndFahrzeuge

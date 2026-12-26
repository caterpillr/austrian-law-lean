import AustrianLawLean.BAO.Befangenheit76
import AustrianLawLean.BAO.Fristen
import AustrianLawLean.Grundlagen.Wertung

/-!
# Verfahren vor dem Verwaltungsgericht: Ablehnung, Ermittlungen, Senat (§§ 268 bis 273, 276, 277 BAO)

Fassung: RIS, geltende Fassung am 26. Dezember 2026, CC BY 4.0, Bundesabgabenordnung (Gesetzesnummer `10003940`): § 268 (`NOR40145103`), § 269
(`NOR40246324`) – seit 20. Juli 2022 –, § 270 (`NOR40246325`), § 271 (`NOR40215998`) – seit 1. September 2019 –,
§ 271a (`NOR40216001`) – seit 1. September 2019 –, § 272 (`NOR40189979`) – seit 1. Jänner 2017; ab 1. Jänner 2027
ändern sich in Abs 4 die Verweise auf § 86 Abs 1 –, § 273 (`NOR40145107`), § 276 (`NOR40246326`) – seit
1. Juli 2022 –, § 277 (`NOR40145110`). Zum Übergang: § 270 ist nach § 323 erstmals auf Beschwerdevorlagen bzw.
Beschwerdeeingänge nach dem 31. August 2022 anzuwenden; frühere Fassungen sind nicht gelesen.

Zitate:
* **§ 268 Abs 1 und 2 BAO:** „Den Parteien steht das Recht zu, den Einzelrichter oder ein Mitglied des Senates
  mit der Begründung abzulehnen, dass einer der im § 76 Abs. 1 aufgezählten Befangenheitsgründe vorliegt.“
  „wenn anzunehmen ist, dass die Bekanntgabe der zu erörternden Tatsachen an diese Person die
  Wettbewerbsfähigkeit der Partei (§ 78) gefährden könnte.“
* **§ 269 Abs 1 BAO:** „Im Beschwerdeverfahren haben die Verwaltungsgerichte die Obliegenheiten und
  Befugnisse, die den Abgabenbehörden auferlegt und eingeräumt sind.“ Ausgenommen sind „§ 245 Abs. 3
  (Verlängerung der Beschwerdefrist),“ „§§ 262 und 263 (Erlassung einer Beschwerdevorentscheidung),“
  „§§ 278 Abs. 3 und 279 Abs. 3“.
* **§ 270 Abs 1 BAO:** „Auf neue Tatsachen, Beweise und Anträge, die der Abgabenbehörde im Laufe des
  Beschwerdeverfahrens zur Kenntnis gelangen, ist von der Abgabenbehörde Bedacht zu nehmen, auch wenn dadurch
  das Beschwerdebegehren geändert oder ergänzt wird.“
* **§ 271 Abs 1 und 3 BAO:** „so kann die Entscheidung über diese unter Mitteilung der hiefür maßgebenden
  Gründe ausgesetzt werden, sofern nicht überwiegende Interessen der Partei (§ 78) entgegenstehen.“
  „Von der Abgabenbehörde erlassene Aussetzungsbescheide gemäß Abs. 1 verlieren ihre Wirksamkeit, sobald die
  Partei (§ 78) die Fortsetzung des Beschwerdeverfahrens beantragt.“
* **§ 271a Abs 1 BAO:** „ist auf Antrag des Abgabepflichtigen das Bescheidbeschwerdeverfahren, in dem über
  diese Rechtsfrage zu entscheiden ist, auszusetzen.“
* **§ 272 Abs 3 BAO:** „Ein Verlangen nach Abs. 2 Z 2 ist zulässig, wenn der Entscheidung grundsätzliche
  Bedeutung zukommt“ … „Das Verlangen ist zu begründen; es kann bis zur Bekanntgabe (§ 97) der Entscheidung
  über die Beschwerde gestellt werden.“
* **§ 277 Abs 2 BAO:** „Der Senat fasst seine Beschlüsse mit einfacher Mehrheit. Bei Stimmengleichheit gibt
  die Stimme des Senatsvorsitzenden den Ausschlag. Bilden sich wegen eines Betrages, über den ein Beschluss zu
  fassen ist, mehr als zwei Meinungen, so werden die Stimmen für den höchsten Betrag jenen für den
  nächstniedrigeren Betrag hinzugezählt, bis sich eine Mehrheit ergibt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage am 26. Dezember 2026 beim VwGH, Rechtssätze, Norm ohne Absatzangabe: §268 1 Treffer, §269 87,
§270 71, §271 14, §272 6, §273 140, §276 314, §277 7. Nicht alle Treffer sind gelesen.
* **VwGH Ra 2025/13/0107** (`ECLI:AT:VWGH:2026:RA2025130107.L04`, 11. September 2026): laut den Normangaben
  des RIS auch zu § 272 Abs 4; der Text ist nicht gelesen, die Regel stützt sich allein auf den Gesetzestext.

## Spannungen

Keine belegte Spannung. **Wortlautfragen:**
* § 277 Abs 2 Satz 3 nennt die ‚Mehrheit‘ ohne zu sagen, ob eine Gleichheit dabei genügt; das Modell
  verlangt mehr als die Hälfte und zählt sonst weiter (Lesart).

## Befunde

* **Die Frist des § 245 Abs 3 und die Bindung gelten für das Gericht nicht (`bao_gericht_ausnahmen`).**
* **Im Senatsverfahren erledigt der Berichterstatter zunächst nur die aufgezählten Schritte
  (`bao268_berichterstatter_beispiele`); in der Sache entscheidet er nicht.**
* **Der Vorsitzende stimmt zuletzt ab (`bao268_abstimmung_beispiele`).**
* **Bei mehr als zwei Beträgen wird von oben zusammengezählt (`bao_betrag_beispiele`).**

**Annahmen:** Ob ein Befangenheitsgrund, eine Wettbewerbsgefährdung, eine gleiche Rechtsfrage oder
überwiegende Interessen vorliegen, sind Eingaben (Befangenheit nach § 76 Abs 1 wie in
`BAO.Befangenheit76.befangen`).

## Nicht modelliert

@nicht-modelliert 10003940/p269/abs2a: Verordnungsermächtigung, keine eigene Regel.
@nicht-modelliert 10003940/p269/abs2: Ermittlungen durch eine vom Gericht bestimmte Behörde, Ermessen ohne eigene Regel.
@nicht-modelliert 10003940/p273/abs3: Mitteilung eines Befangenheitsgrundes, Grund wie in § 76 Abs 1.
@nicht-modelliert 10003940/p270/abs2: Förderungspflicht ohne Rechtsfolge im Gesetz.
@nicht-modelliert 10003940/p277/abs3/satz1: Niederschrift über Beratung und Abstimmung, ohne eigene Rechtsfolge.
@nicht-modelliert 10003940/p277/abs3/satz2: Trennung von der Verhandlungsniederschrift, Formvorschrift.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 268 bis 273, 276, 277 BAO | `bao_gericht_ausnahmen`, `bao268_neue_tatsachen_bis_schluss`, `bao_aussetzung_beispiele`, `bao_senat_beispiele`, `bao268_berichterstatter_beispiele`, `bao268_abstimmung_beispiele`, `bao_betrag_beispiele`

namespace AustrianLawLean.BAO.Gerichtsverfahren268

open AustrianLawLean.AVG.Fristen
open AustrianLawLean.BAO.Fristen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Ablehnung (§ 268) -/

/-- § 268 Abs 1 bis 3 BAO: Ist der Ablehnungsantrag begründet? Befangenheit nach § 76 Abs 1 (Abs 1) oder
    eine Wettbewerbsgefährdung (Abs 2); die Gründe sind glaubhaft zu machen (Abs 3). Dass der Antrag beim
    Verwaltungsgericht einzubringen ist, ist eine Ordnungsvorschrift ohne geregelte Folge (`offen`).
    * @key 10003940/p268/abs1
    * @key 10003940/p268/abs2
    * @key 10003940/p268/abs3/satz1
    * @key 10003940/p268/abs3/satz2 -/
def ablehnung (beimGericht glaubhaft : Bool) (befangen gefaehrdung : Wertung) : Wertung :=
  if !glaubhaft then .nein
  else match befangen, gefaehrdung with
    | .nein, .nein => .nein
    | .ja, _ => if beimGericht then .ja else .offen
    | _, .ja => if beimGericht then .ja else .offen
    | _, _ => .offen

/-- § 268: einer der beiden Gründe genügt; ohne Glaubhaftmachung keine Ablehnung.
    * @key 10003940/p268/abs2
    * @key 10003940/p268/abs3/satz2 -/
theorem bao_richterablehnung_beispiele :
    ablehnung true true .ja .nein = .ja ∧ ablehnung true true .nein .ja = .ja ∧
    ablehnung true true .nein .nein = .nein ∧ ablehnung true true .offen .nein = .offen ∧
    ablehnung true false .ja .ja = .nein ∧ ablehnung false true .ja .ja = .offen ∧
    ablehnung false true .nein .nein = .nein ∧ ablehnung false true .nein .ja = .offen := by decide

/-! ## Ermittlungen (§ 269) -/

/-- Vorschriften, die § 269 Abs 1 vom Übergang auf das Gericht ausnimmt, und die übrigen. -/
inductive Vorschrift where
  /-- § 245 Abs 3 (Verlängerung der Beschwerdefrist). -/
  | fristverlaengerung245
  /-- §§ 262 und 263 (Beschwerdevorentscheidung). -/
  | bve
  /-- §§ 278 Abs 3 und 279 Abs 3 (Bindung an die Rechtsanschauung). -/
  | bindung
  | sonstige
  deriving DecidableEq, Repr

/-- § 269 Abs 1 BAO: Hat das Verwaltungsgericht die Obliegenheit oder Befugnis der Abgabenbehörde?
    * @key 10003940/p269/abs1/satz1
    * @key 10003940/p269/abs1/satz2
    * @key 10003940/p269/abs1/lita
    * @key 10003940/p269/abs1/litb
    * @key 10003940/p269/abs1/litc -/
def gerichtHat (v : Vorschrift) : Bool := v == .sonstige

/-- § 269 Abs 1: genau die drei Ausnahmen.
    * @key 10003940/p269/abs1/satz2 -/
theorem bao_gericht_ausnahmen : gerichtHat .fristverlaengerung245 = false ∧ gerichtHat .bve = false ∧
    gerichtHat .bindung = false ∧ gerichtHat .sonstige = true := by decide

/-- § 269 Abs 3 BAO: Einzelrichter oder Berichterstatter „kann“ zur Erörterung laden (Ermessen); findet sie
    statt, ist eine Niederschrift anzufertigen.
    * @key 10003940/p269/abs3/satz1
    * @key 10003940/p269/abs3/satz2 -/
def niederschriftPflicht (ladungDurchRichterOderBerichterstatter eroertert : Bool) : Bool :=
  ladungDurchRichterOderBerichterstatter && eroertert

/-- § 269 Abs 3: Beispiele.
    * @key 10003940/p269/abs3/satz2 -/
theorem bao_eroerterung_beispiele :
    niederschriftPflicht true true = true ∧ niederschriftPflicht true false = false ∧
    niederschriftPflicht false true = false := by decide

/-! ## Kein Neuerungsverbot (§ 270) -/

/-- Wem die neuen Umstände zur Kenntnis gelangen. -/
inductive Stelle where
  | behoerde
  | gericht
  deriving DecidableEq, Repr

/-- § 270 Abs 1 BAO: Ist auf neue Tatsachen, Beweise oder Anträge Bedacht zu nehmen? `verhandlungGeschlossen`:
    eine mündliche Verhandlung fand statt und ist geschlossen (§ 277 Abs 4); `eingangNach` ist der Tag der
    Vorlage bzw. des Eingangs der Beschwerde. Bis 31. August 2022 ist die Vorfassung nicht gelesen (`offen`).
    * @key 10003940/p270/abs1/satz1
    * @key 10003940/p270/abs1/satz2 -/
def neuesBeachtlich (stelle : Stelle) (verhandlungGeschlossen : Bool) (eingang : Tag) : Wertung :=
  if eingang ≤ tagNr 2022 8 31 then .offen
  else match stelle with
    | .behoerde => .ja
    | .gericht => if verhandlungGeschlossen then .nein else .ja

/-- § 270 Abs 1: Vor dem Gericht nur bis zum Schluss der Verhandlung, vor der Behörde immer; Stichtag
    31. August 2022.
    * @key 10003940/p270/abs1/satz2 -/
theorem bao268_neue_tatsachen_bis_schluss :
    neuesBeachtlich .gericht false (tagNr 2026 3 2) = .ja ∧
    neuesBeachtlich .gericht true (tagNr 2026 3 2) = .nein ∧
    neuesBeachtlich .behoerde true (tagNr 2026 3 2) = .ja ∧
    neuesBeachtlich .behoerde false (tagNr 2022 9 1) = .ja ∧
    neuesBeachtlich .behoerde false (tagNr 2022 8 31) = .offen := by decide

/-! ## Aussetzung (§§ 271, 271a) -/

/-- Ergebnis eines Aussetzungsfalls. -/
inductive Aussetzung where
  /-- Die Aussetzung steht im Ermessen („kann“). -/
  | ermessen
  | verpflichtend
  | ausgeschlossen
  | nichtGeregelt
  | offen
  deriving DecidableEq, Repr

/-- § 271 Abs 1 BAO: `gleicheFrageAnhaengig`: Beschwerde zu gleicher oder ähnlicher Rechtsfrage oder anderes
    wesentlich bedeutendes Verfahren; `ueberwiegendeInteressen` der Partei.
    * @key 10003940/p271/abs1/satz1 -/
def aussetzung271 (gleicheFrageAnhaengig : Wertung) (ueberwiegendeInteressen : Wertung) : Aussetzung :=
  if gleicheFrageAnhaengig = .nein || ueberwiegendeInteressen = .ja then .ausgeschlossen
  else if gleicheFrageAnhaengig = .ja && ueberwiegendeInteressen = .nein then .ermessen
  else .offen

/-- Form der Aussetzung. -/
inductive Aussetzungsform where
  | bescheidDerBehoerde
  | beschlussDesGerichts
  deriving DecidableEq, Repr

/-- § 271 Abs 1 BAO: Bescheid der Behörde vor, Beschluss des Gerichts nach Vorlage.
    * @key 10003940/p271/abs1/satz2 -/
def aussetzungsForm (vorgelegt : Bool) : Aussetzungsform :=
  if vorgelegt then .beschlussDesGerichts else .bescheidDerBehoerde

/-- § 271 Abs 2 und 3 BAO: Wird das ausgesetzte Verfahren fortgesetzt? Von Amts wegen nach rechtskräftiger
    Beendigung des Anlassverfahrens; ein Aussetzungsbescheid der Behörde verliert die Wirkung mit dem
    Fortsetzungsantrag. Für den Antrag gegen einen Beschluss des Gerichts ist nichts geregelt (`offen`).
    * @key 10003940/p271/abs2
    * @key 10003940/p271/abs3 -/
def fortsetzung (anlassRechtskraeftig antragPartei bescheidDerBehoerde : Bool) : Wertung :=
  if anlassRechtskraeftig || (antragPartei && bescheidDerBehoerde) then .ja
  else if antragPartei then .offen
  else .nein

/-- § 271a BAO: Aussetzung wegen einer Streitbeilegungsbeschwerde nach § 8 EU-BStbG: verpflichtend auf
    Antrag des Abgabepflichtigen.
    * @key 10003940/p271a/abs1/satz1
    * @key 10003940/p271a/abs1/satz2 -/
def aussetzung271a (streitbeschwerdeZurFrage : Wertung) (antrag : Bool) : Aussetzung :=
  if streitbeschwerdeZurFrage = .nein then .nichtGeregelt
  else if !antrag then .nichtGeregelt
  else if streitbeschwerdeZurFrage = .ja then .verpflichtend
  else .offen

/-- § 271a Abs 2 BAO: Fortsetzung von Amts wegen mit Rechtskraft des Bescheides nach § 48 Abs 2 oder 3.
    * @key 10003940/p271a/abs2 -/
def fortsetzung271a (ausgesetzt bescheid48Rechtskraeftig : Bool) : Bool := ausgesetzt && bescheid48Rechtskraeftig

/-- §§ 271 und 271a: Beispiele.
    * @key 10003940/p271/abs1/satz1
    * @key 10003940/p271/abs3
    * @key 10003940/p271a/abs1/satz1 -/
theorem bao_aussetzung_beispiele :
    aussetzung271 .ja .nein = .ermessen ∧ aussetzung271 .ja .ja = .ausgeschlossen ∧
    aussetzung271 .nein .offen = .ausgeschlossen ∧ aussetzung271 .offen .nein = .offen ∧
    aussetzung271a .ja true = .verpflichtend ∧ aussetzung271a .ja false = .nichtGeregelt ∧
    aussetzung271a .offen true = .offen ∧ aussetzung271a .nein true = .nichtGeregelt ∧
    fortsetzung false true true = .ja ∧ fortsetzung false true false = .offen ∧
    fortsetzung true false false = .ja ∧ fortsetzung false false true = .nein ∧ fortsetzung271a true false = false ∧
    fortsetzung271a true true = true ∧ fortsetzung271a false true = false ∧
    aussetzungsForm true = .beschlussDesGerichts ∧ aussetzungsForm false = .bescheidDerBehoerde := by decide

/-! ## Senat oder Einzelrichter (§§ 272, 273) -/

/-- Wann die Partei den Senat beantragt hat (§ 272 Abs 2 Z 1). -/
inductive Antragsort where
  | beschwerde
  | vorlageantrag
  | beitrittserklaerung
  /-- Binnen eines Monats nach Bekanntgabe eines Bescheides nach § 253 (lit d). -/
  | nachErsatzbescheid (bekanntgabe : Datum) (antrag : Tag)
  /-- Anderswo, etwa in einem späteren Schriftsatz. -/
  | spaeter

/-- Wer entscheidet. -/
inductive Organ where
  | senat
  /-- Kein Fall des § 272 Abs 2: der Einzelrichter (Lesart: Gegenstück zum Senat; die Zuständigkeit im
      Übrigen regelt das Organisationsrecht). -/
  | einzelrichter
  | offen
  deriving DecidableEq, Repr

/-- § 272 Abs 3 BAO: Ist das Verlangen des Einzelrichters zulässig? Grundsätzliche Bedeutung oder zweckmäßige
    Verbindung mit Senatssachen.
    * @key 10003940/p272/abs3/satz1
    * @key 10003940/p272/abs3/satz2 -/
def verlangenZulaessig (grundsaetzlich verbindungZweckmaessig : Wertung) : Wertung :=
  match grundsaetzlich, verbindungZweckmaessig with
  | .ja, _ => .ja
  | _, .ja => .ja
  | .nein, .nein => .nein
  | _, _ => .offen

/-- § 272 Abs 2 und 3 BAO: `senateVorgesehen` (Abs 1: Bundes- oder Landesgesetz). Der Antrag am Ersatzbescheid
    muss binnen eines Monats ab dessen Bekanntgabe gestellt werden; das Verlangen muss begründet sein und bis zur
    Bekanntgabe der Entscheidung gestellt sein.
    * @key 10003940/p272/abs1
    * @key 10003940/p272/abs2/satz1
    * @key 10003940/p272/abs2/z1/satz1
    * @key 10003940/p272/abs2/z1/lita
    * @key 10003940/p272/abs2/z1/litb
    * @key 10003940/p272/abs2/z1/litc
    * @key 10003940/p272/abs2/z1/litd
    * @key 10003940/p272/abs2/z2
    * @key 10003940/p272/abs3/satz3 -/
def organ (k : Kalender) (senateVorgesehen : Bool) (antrag : Option Antragsort)
    (verlangt begruendet vorBekanntgabe : Bool) (zulaessig : Wertung) : Organ :=
  if !senateVorgesehen then .einzelrichter
  else
    let beantragt := match antrag with
      | some .beschwerde => true
      | some .vorlageantrag => true
      | some .beitrittserklaerung => true
      | some (.nachErsatzbescheid b t) => decide (t ≤ fristEnde k (.monate 1) b)
      | some .spaeter => false
      | none => false
    if beantragt then .senat
    else if !(verlangt && begruendet && vorBekanntgabe) then .einzelrichter
    else match zulaessig with
      | .ja => .senat
      | .nein => .einzelrichter
      | .offen => .offen

/-- § 272: Beispiele. Ersatzbescheid bekanntgegeben am 3. Februar 2027: Antrag bis 3. März.
    * @key 10003940/p272/abs2/z1/litd -/
theorem bao_senat_beispiele :
    organ kalender2026 true (some .beschwerde) false false false .offen = .senat ∧
    organ kalender2026 true (some (.nachErsatzbescheid ⟨2027, 2, 3⟩ (tagNr 2027 3 3))) false false false .offen
      = .senat ∧
    organ kalender2026 true (some (.nachErsatzbescheid ⟨2027, 2, 3⟩ (tagNr 2027 3 4))) false false false .offen
      = .einzelrichter ∧
    organ kalender2026 true (some .spaeter) false false false .offen = .einzelrichter ∧
    organ kalender2026 false (some .beschwerde) true true true .ja = .einzelrichter ∧
    organ kalender2026 true none true true true .ja = .senat ∧
    organ kalender2026 true none true true true .offen = .offen ∧
    organ kalender2026 true none true false true .ja = .einzelrichter ∧
    organ kalender2026 true none true true false .ja = .einzelrichter ∧
    organ kalender2026 true (some .vorlageantrag) false false false .offen = .senat ∧
    organ kalender2026 true (some .beitrittserklaerung) false false false .offen = .senat ∧
    organ kalender2026 true none true true true .nein = .einzelrichter ∧
    verlangenZulaessig .nein .ja = .ja ∧ verlangenZulaessig .nein .nein = .nein ∧
    verlangenZulaessig .ja .nein = .ja ∧ verlangenZulaessig .offen .nein = .offen := by decide

/-- Die Erledigungen, um die es in § 272 Abs 4 geht. -/
inductive Erledigung272 where
  /-- Die Rechte nach § 269 (Satz 1). -/
  | rechte269
  | maengelbehebung
  | auftrag86a
  | zurueckweisung
  | zuruecknahmeerklaerung
  | gegenstandslos
  | aussetzung271
  | beschluss300
  | aufhebung278
  | erkenntnis
  | sonstige
  deriving DecidableEq, Repr

/-- § 272 Abs 4 BAO: Übt im Senatsverfahren der Berichterstatter die Erledigung zunächst aus? Satz 1: die
    Rechte nach § 269; Satz 2 zählt Mängelbehebung, Aufträge nach § 86a, Zurückweisungen, Zurücknahme- und
    Gegenstandsloserklärungen, die Aussetzung nach § 271 und die Beschlüsse nach § 300 Abs 1 lit b auf.
    Aufhebung nach § 278 und Erkenntnis gehören nicht dazu; für andere Erledigungen bleibt es offen.
    * @key 10003940/p272/abs4/satz1
    * @key 10003940/p272/abs4/satz2 -/
def zunaechstBerichterstatter (senatsverfahren : Bool) : Erledigung272 → Wertung
  | .aufhebung278 | .erkenntnis => .nein
  | .sonstige => if senatsverfahren then .offen else .nein
  | _ => if senatsverfahren then .ja else .nein

/-- § 272 Abs 5 BAO: Berichtigungen und Klaglosstellungen obliegen dem, der entschieden hat.
    * @key 10003940/p272/abs5 -/
def berichtigt (senatHatEntschieden : Bool) : Organ := if senatHatEntschieden then .senat else .einzelrichter

/-- § 272 Abs 4 und 5.
    * @key 10003940/p272/abs5 -/
theorem bao268_berichterstatter_beispiele :
    zunaechstBerichterstatter true .rechte269 = .ja ∧ zunaechstBerichterstatter true .gegenstandslos = .ja ∧
    zunaechstBerichterstatter true .aussetzung271 = .ja ∧ zunaechstBerichterstatter true .erkenntnis = .nein ∧
    zunaechstBerichterstatter true .aufhebung278 = .nein ∧ zunaechstBerichterstatter true .sonstige = .offen ∧
    zunaechstBerichterstatter false .gegenstandslos = .nein ∧ zunaechstBerichterstatter false .sonstige = .nein ∧
    berichtigt true = .senat ∧
    berichtigt false = .einzelrichter := by decide

/-- § 273 BAO: Schriftführer „kann“ beigezogen werden; alle Mitglieder müssen an Verhandlung, Beratung und
    Abstimmung teilnehmen; ein befangenes Mitglied hat das dem Vorsitzenden mitzuteilen.
    * @key 10003940/p273/abs1
    * @key 10003940/p273/abs2
    * @key 10003940/p273/abs3 -/
def senatsBesetzungInOrdnung (mitgliederGesamt teilgenommen : Nat) (_schriftfuehrer : Bool) : Bool :=
  teilgenommen == mitgliederGesamt

/-- § 273: Der Schriftführer ändert nichts, ein fehlendes Mitglied schadet.
    * @key 10003940/p273/abs1
    * @key 10003940/p273/abs2 -/
theorem bao_besetzung_beispiele :
    senatsBesetzungInOrdnung 4 4 true = senatsBesetzungInOrdnung 4 4 false ∧
    senatsBesetzungInOrdnung 4 4 false = true ∧ senatsBesetzungInOrdnung 4 3 true = false := by decide

/-! ## Beratung und Abstimmung (§§ 276, 277) -/

/-- § 276 Abs 1 bis 3 BAO: Beratung nicht öffentlich; nach einer Verhandlung im Anschluss; einstimmig kann
    die Berechnung der Abgabe auf die Ausfertigung verschoben werden; technische Mittel; Umlauf nur, wenn kein
    Mitglied widerspricht.
    * @key 10003940/p276/abs1/satz1
    * @key 10003940/p276/abs1/satz2
    * @key 10003940/p276/abs1/satz3 -/
def beratungInOrdnung (oeffentlich verhandlungFandStatt imAnschluss : Bool) : Bool :=
  !oeffentlich && (!verhandlungFandStatt || imAnschluss)

/-- § 276 Abs 2: Berechnung erst bei Ausfertigung nur mit einstimmigem Beschluss. `none`: unmögliche Angaben
    (keine Stimme oder mehr Stimmen dafür als abgegeben).
    * @key 10003940/p276/abs2 -/
def berechnungSpaeter (dafuer stimmen : Nat) : Option Bool :=
  if stimmen = 0 || stimmen < dafuer then none else some (dafuer == stimmen)

/-- § 276 Abs 3: Umlaufweg nur, wenn kein anderes Mitglied widerspricht; technische Mittel kann der
    Vorsitzende veranlassen.
    * @key 10003940/p276/abs3/satz1
    * @key 10003940/p276/abs3/satz2 -/
def umlaufZulaessig (widersprechende : Nat) : Bool := widersprechende == 0

/-- § 276: Beispiele.
    * @key 10003940/p276/abs1/satz2
    * @key 10003940/p276/abs2
    * @key 10003940/p276/abs3/satz2 -/
theorem bao268_beratung_beispiele :
    beratungInOrdnung false true true = true ∧ beratungInOrdnung false true false = false ∧
    beratungInOrdnung true false false = false ∧ beratungInOrdnung false false false = true ∧
    berechnungSpaeter 4 4 = some true ∧ berechnungSpaeter 3 4 = some false ∧
    berechnungSpaeter 0 0 = none ∧ berechnungSpaeter 5 4 = none ∧ umlaufZulaessig 0 = true ∧
    umlaufZulaessig 1 = false := by decide

/-- Rolle im Senat. -/
structure Mitglied where
  name : Nat
  berichterstatter : Bool
  vorsitzender : Bool

/-- § 277 Abs 1 BAO: Rang in der Abstimmung: Berichterstatter zuerst, Vorsitzender zuletzt (auch als
    Berichterstatter), dazwischen alphabetisch (`name` ist die Stelle im Alphabet, kleiner als 1000).
    * @key 10003940/p277/abs1/satz2
    * @key 10003940/p277/abs1/satz3
    * @key 10003940/p277/abs1/satz4 -/
def rang (m : Mitglied) : Nat :=
  if m.vorsitzender then 2000 else if m.berichterstatter then 0 else 1 + m.name

/-- § 277 Abs 1: Reihenfolge an einem Beispiel: Berichterstatter, dann alphabetisch, Vorsitzender zuletzt,
    auch wenn er selbst Berichterstatter ist.
    * @key 10003940/p277/abs1/satz1
    * @key 10003940/p277/abs1/satz3 -/
theorem bao268_abstimmung_beispiele :
    let b : Mitglied := ⟨26, true, false⟩
    let a : Mitglied := ⟨1, false, false⟩
    let c : Mitglied := ⟨3, false, false⟩
    let v : Mitglied := ⟨2, false, true⟩
    let bv : Mitglied := ⟨2, true, true⟩
    let erste : Mitglied := ⟨0, false, false⟩
    rang b < rang erste ∧ rang b < rang a ∧ rang a < rang c ∧ rang c < rang v ∧ rang a < rang bv ∧
    rang c < rang bv := by decide

/-- § 277 Abs 1 Satz 5 und 6 BAO: Niemand darf die Stimme verweigern, auch nicht wer vorher unterlag.
    * @key 10003940/p277/abs1/satz5
    * @key 10003940/p277/abs1/satz6 -/
def darfVerweigern (_vorherUnterlegen : Bool) : Bool := false

/-- § 277 Abs 1 Satz 6.
    * @key 10003940/p277/abs1/satz6 -/
theorem bao268_keine_verweigerung : darfVerweigern true = darfVerweigern false ∧ darfVerweigern true = false := by
  exact ⟨rfl, rfl⟩

/-- § 277 Abs 2 Satz 1 und 2 BAO: Beschluss mit einfacher Mehrheit; bei Gleichheit entscheidet der
    Vorsitzende. `none`: keine Stimme abgegeben, was nach § 277 Abs 1 nicht vorkommt.
    * @key 10003940/p277/abs2/satz1
    * @key 10003940/p277/abs2/satz2 -/
def beschlossen (ja nein : Nat) (vorsitzenderJa : Bool) : Option Bool :=
  if ja = 0 && nein = 0 then none
  else some (decide (nein < ja) || (ja == nein && vorsitzenderJa))

/-- § 277 Abs 2 Satz 3 BAO: die Meinungen als Liste (Betrag, Stimmen), absteigend nach dem Betrag
    geordnet; die Regel gilt nur bei mehr als zwei Meinungen (sonst `none`: Abs 2 Satz 1 und 2); die Stimmen
    werden von oben dem nächstniedrigeren Betrag zugezählt, bis mehr als die Hälfte erreicht ist (Lesart zur
    Gleichheit, siehe Kopf). `none` auch bei nicht absteigender Liste.
    * @key 10003940/p277/abs2/satz3 -/
def mehrheitsbetrag (meinungen : List (Nat × Nat)) : Option Nat :=
  if meinungen.length ≤ 2 || !absteigend (meinungen.map Prod.fst) then none
  else gehe (meinungen.map Prod.snd).sum 0 meinungen
where
  absteigend : List Nat → Bool
    | a :: b :: rest => decide (b < a) && absteigend (b :: rest)
    | _ => true
  gehe (gesamt : Nat) : Nat → List (Nat × Nat) → Option Nat
    | _, [] => none
    | bisher, (b, s) :: rest => if gesamt < 2 * (bisher + s) then some b else gehe gesamt (bisher + s) rest

/-- § 277 Abs 2: Beispiele: 1000 (1 Stimme), 800 (1), 500 (2): erst bei 500 mehr als die Hälfte; mit 800 (2)
    genügt 800; Gleichheit entscheidet die Stimme des Vorsitzenden.
    * @key 10003940/p277/abs2/satz2
    * @key 10003940/p277/abs2/satz3 -/
theorem bao_betrag_beispiele :
    mehrheitsbetrag [(1000, 1), (800, 1), (500, 2)] = some 500 ∧
    mehrheitsbetrag [(1000, 1), (800, 2), (500, 1)] = some 800 ∧
    mehrheitsbetrag [(1000, 3), (800, 1), (500, 1)] = some 1000 ∧
    mehrheitsbetrag [] = none ∧ mehrheitsbetrag [(1000, 2), (800, 2)] = none ∧
    mehrheitsbetrag [(500, 1), (1000, 1), (800, 1)] = none ∧
    mehrheitsbetrag [(1000, 1), (1000, 1), (800, 1)] = none ∧ beschlossen 2 2 true = some true ∧
    beschlossen 2 2 false = some false ∧ beschlossen 3 1 false = some true ∧ beschlossen 1 3 true = some false ∧
    beschlossen 0 0 true = none ∧ beschlossen 0 3 false = some false ∧ beschlossen 3 0 false = some true := by decide

/-- § 277 Abs 4 BAO: Wird nicht vertagt, schließt die Verhandlung mit der Verkündung der Entscheidung oder
    des Vorbehalts der schriftlichen Ausfertigung; die Entscheidung muss immer auch zugestellt werden.
    * @key 10003940/p277/abs4/satz1
    * @key 10003940/p277/abs4/satz2 -/
def verhandlungGeschlossen (vertagt entscheidungVerkuendet vorbehaltVerkuendet : Bool) : Bool :=
  !vertagt && (entscheidungVerkuendet || vorbehaltVerkuendet)

/-- § 277 Abs 4.
    * @key 10003940/p277/abs4/satz1 -/
theorem bao_schluss_beispiele :
    verhandlungGeschlossen false true false = true ∧ verhandlungGeschlossen false false true = true ∧
    verhandlungGeschlossen true true false = false ∧ verhandlungGeschlossen false false false = false := by
  decide

end AustrianLawLean.BAO.Gerichtsverfahren268

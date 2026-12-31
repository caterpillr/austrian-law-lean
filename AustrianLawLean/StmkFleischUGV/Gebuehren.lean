import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Steiermärkische Fleischuntersuchungsgebühren-Verordnung 2024 (StFlUGV 2024): Pauschalgebühr, Zeitgebühr, Zuschläge und Aufwandersatz (§§ 2 bis 4)

Fassung: RIS, Landesrecht Steiermark, Gesetzesnummer `20001779`, abgefragt am 30. Dezember 2026 (Stichtag 31. Dezember 2026).
Fassung: § 2 (`LST40035520`), § 3 (`LST40035521`), § 4 (`LST40035522`), je ab 1. Jänner 2026, Gesetzesnummer 20001779.
Verordnung in der Fassung der Verordnung LGBl. Nr. 120/2025, die § 2 Abs 2, § 3 Abs 2 und 3 sowie § 4 Abs 1 bis 3 mit 1. Jänner 2026
in Kraft setzt (§ 6a Abs 3). Die Verordnung
gilt ab 1. Jänner 2024 (§ 6); die Beträge der Jahre 2024 und 2025 sind hier nicht modelliert (sie geben `nichtImModell`).

**Beträge 2027:** *Verordnung LGBl. Stmk. Nr. 117/2026* (kundgemacht am 23. Dezember 2026, noch nicht konsolidiert) ersetzt mit
1. Jänner 2027 (§ 6a Abs 4) die Zahlen in § 2 Abs 2 (38,80 und 14,70 Euro), § 3 Abs 2 und 3 (25,60 Euro), § 4 Abs 1 Z 4 lit a und b
(2,20 Euro), § 4 Abs 2 (7,80 Euro) und § 4 Abs 3 (15,70 Euro). Die übrigen Regeln bleiben. Gerechnet sind 2026 und 2027 (`saetze`).

**Nur Landestarif.** Nach § 2 Abs 3 des Steiermärkischen Fleischuntersuchungsgebührengesetzes 2007 ändern sich die Beträge mit
Beginn eines Kalenderjahres nach dem Verbraucherpreisindex (`StmkFleischUGG.Gesetz.angepasst`). Für 2028 ist nichts geprüft: ab dem
1. Jänner 2028 geben die Funktionen mit Stichtag `nichtImModell`. Setzt die Bundesministerin oder der Bundesminister die Gebühr eines Betriebs nach
§ 64 Abs 4 LMSVG fest, gilt diese Verordnung dafür nicht (§ 2 Abs 1 des Gesetzes): Ergebnis `bundesverordnung`.

Keine Rechtsauskunft. Siehe README.

## Zitate (wörtlich aus dem RIS)

* **§ 2 Abs 2 StFlUGV 2024:** „Die Pauschalgebühr beträgt für die erste Einheit 37,60 Euro und für die zweite bis sechste Einheit (Folgepauschalen) jeweils 14,20 Euro.“
* **§ 2 Abs 4 StFlUGV 2024:** „Die Pauschalgebühr für die erste Einheit ist nur zur Hälfte zu entrichten, wenn höchstens die Hälfte der Tiere dieser Einheit untersucht wird.“
* **§ 2 Abs 5 StFlUGV 2024:** „Die Pauschalgebühr ist zur Hälfte zu entrichten, wenn nur die Schlachttieruntersuchung, nicht jedoch die Fleischuntersuchung, durchgeführt wird.“
* **§ 3 Abs 2 Satz 2 StFlUGV 2024:** „Die ersten fünf Minuten der letzten angefangenen Viertelstunde lösen keine Gebührenpflicht aus.“
* **§ 3 Abs 4 StFlUGV 2024:** „Bei der Berechnung der Zeitgebühr gemäß Abs. 1 Z 1 bis 3 ist der Untersuchungszeit eine Rüstzeit von 10 Minuten zuzurechnen.“
* **§ 4 Abs 3 Satz 1 StFlUGV 2024:** „Für jedes Untersuchungsorgan ist pro Schlacht- und Kontrollvorgang sowie in den Fällen des § 2 Abs. 6 ein pauschalierter Aufwandersatz in Höhe von 15,20 Euro zu entrichten.“

## Rechtsprechung

Keine Entscheidung zu dieser Verordnung gefunden: Titelabfrage im RIS-Index vom 30. Dezember 2026 (VwGH, LVwG, VfGH), ohne Norm-Abfrage.

## Geltungsbeginn

Die Beträge dieser Fassung gelten seit dem 1. Jänner 2026, die der Verordnung LGBl. Nr. 117/2026 ab dem 1. Jänner 2027; gerechnet
sind die Jahre 2026 und 2027 (`saetze`, `betragsFassungGilt`). Für davor und danach geben die Funktionen mit Stichtag `nichtImModell`:
2025 galten andere Beträge (36,40 Euro erste Einheit, `LST40033521`), für 2028 steht die Valorisierung aus. § 2 Abs 1 Z 10 und Abs 8 sowie § 4 Abs 4 gelten seit dem 18. September 2025 (§ 6a Abs 2).

## Befunde

* **Mehr als sechs Einheiten sind keine Pauschale (`pauschaleErgebnis`):** Ab der siebten Einheit in einem Schlachtvorgang gilt die Zeitgebühr
  (§ 3 Abs 1 Z 1), nicht eine siebte Folgepauschale. Die Sechs ist eine Grenze, kein fester Wert.
* **Die Halbierung nach § 2 Abs 4 trifft nur die erste Einheit, die nach § 2 Abs 5 die ganze Pauschale.** Beide zusammen sind
  nicht geregelt (`offen`).
* **Die Viertelstunden decken die Zeit bis auf höchstens fünf Minuten und überschreiten sie um höchstens neun (`viertelstunden_deckt`,
  `viertelstunden_ueberschuss`).** Eine angefangene Viertelstunde zählt nur mit mehr als fünf Minuten Rest.
* **Die Rüstzeit von zehn Minuten geht vor der Rundung in die Zeit ein (`zeitgebuehr`), aber nur bei § 3 Abs 1 Z 1 bis 3.** Bei
  Probenahmen, Wartezeiten und der mobilen Schlachtung (Z 4 bis 6) zählt sie nicht (`zeitgebuehrOhneRuestzeit`).
* **Hygienekontrollen zählen anders (`hygienekontrolle`).** § 3 Abs 3 verlangt 24,80 Euro „je angefangene Viertelstunde“ und
  wiederholt die Fünf-Minuten-Regel des Abs 2 nicht; wo beide Lesarten verschieden rechnen, ist das Ergebnis `offen`.
* **Mehr als sechs Einheiten nur mit Schlachttieruntersuchung sind `offen`:** § 3 Abs 1 Z 1 nennt die Schlachttier- und
  Fleischuntersuchung.

**Annahmen (Lesarten):** (1) Die Eingabe `einheiten` zählt die Einheiten nach § 2 Abs 1; ihre Zusammensetzung aus Tierarten
prüft das Modell nicht. (2) Die Viertelstunden-Regel (Abs 2 Satz 2) liest sich so, dass ein Rest von höchstens fünf Minuten keine
Gebühr auslöst und ein längerer Rest die ganze Viertelstunde zählt. Die Untersuchungszeit wird je Vorgang gerundet. (3) Ein Samstag, der zugleich Feiertag ist, zählt als Sonn-
und Feiertag (100 %), nicht als Samstag (50 %). (4) Der Samstag nach 19:30 Uhr zählt als Werktag-Nacht (100 %), weil § 3 Abs 5
Z 1 nur den Samstag bis 19:30 Uhr nennt. (5) Die Zuschläge der Pauschale (§ 2 Abs 7) und der Zeitgebühr (§ 3 Abs 5) gelten nur,
wenn die Untersuchung auf Verlangen erfolgt (`aufVerlangen`).

## Nicht modelliert

§ 2 Abs 1 (die Zusammensetzung der Einheiten aus Tierarten), § 2 Abs 3 (was die Pauschale abgilt), § 3 Abs 3 Satz 3 (tatsächlicher
Zeitaufwand bei Verstößen), § 4 Abs 4 (Endbeurteilung: „die Gebühr gemäß § 2 Abs. 2“ nennt zwei Beträge, welcher gemeint ist, bleibt
offen) und die Versand- und Untersuchungskosten nach § 4 Abs 2. § 5 (Aufzeichnungen) ist keine Gebührenregel.

-/

-- Modultabelle: §§ 2 bis 4 Steiermärkische Fleischuntersuchungsgebühren-Verordnung 2024 | `pauschale_bundestarif`, `viertelstunden_deckt`, `halbeErste_spart_erste`

namespace AustrianLawLean.StmkFleischUGV.Gebuehren

open AustrianLawLean.Grundlagen (Datum)

/-- Die valorisierten Sätze eines Jahres in Cent (§ 2 Abs 2, § 3 Abs 2 und 3, § 4 Abs 1 Z 4, Abs 2 und 3). -/
structure Saetze where
  /-- § 2 Abs 2: erste Einheit. -/
  erste : Nat
  /-- § 2 Abs 2: jede Folgeeinheit bis zur sechsten. -/
  folge : Nat
  /-- § 3 Abs 2 und 3: je Organ und Viertelstunde. -/
  viertel : Nat
  /-- § 4 Abs 1 Z 4 lit a und b: je 1000 Hühner oder je 100 Puten. -/
  gefluegel : Nat
  /-- § 4 Abs 2: je beprobtem Tier. -/
  probe : Nat
  /-- § 4 Abs 3: Aufwandersatz je Organ und Vorgang. -/
  aufwand : Nat

/-- Die Sätze 2026 (§ 6a Abs 3). -/
def saetze2026 : Saetze := ⟨3760, 1420, 2480, 210, 760, 1520⟩

/-- Die Sätze 2027 (LGBl. Nr. 117/2026, § 6a Abs 4). -/
def saetze2027 : Saetze := ⟨3880, 1470, 2560, 220, 780, 1570⟩

/-- Die Sätze am Stichtag; vor 2026 und ab 2028 keine. -/
def saetze (stichtag : Datum) : Option Saetze :=
  if Datum.lt stichtag ⟨2026, 1, 1⟩ then none
  else if Datum.lt stichtag ⟨2027, 1, 1⟩ then some saetze2026
  else if Datum.lt stichtag ⟨2028, 1, 1⟩ then some saetze2027
  else none

/-- Die Beträge sind für die Jahre 2026 und 2027 gerechnet. -/
def betragsFassungGilt (stichtag : Datum) : Bool := (saetze stichtag).isSome

/-- Ergebnis einer Gebührenberechnung. -/
inductive Ergebnis where
  /-- Betrag in Cent. -/
  | betrag (cent : Nat)
  /-- Mehr als sechs Einheiten in einem Schlachtvorgang (§ 3 Abs 1 Z 1): keine Pauschale. -/
  | zeitgebuehr
  /-- Vom Text nicht geregelte Kombination oder Menge. -/
  | offen
  /-- Die Bundesministerin oder der Bundesminister setzt die Gebühr fest (§ 64 Abs 4 LMSVG). -/
  | bundesverordnung
  /-- Das Datum liegt vor 2026 oder ab 2028: die Beträge sind nicht im Modell. -/
  | nichtImModell
  deriving DecidableEq, Repr

/-- Ein Betrag dieser Verordnung nur, wenn sie zeitlich und sachlich gilt. `bundesTarif`: die Gebühr des Betriebs ist nach § 64 Abs 4
LMSVG vom Bund festgesetzt (§ 2 Abs 1 des Gesetzes). -/
def nachVerordnung (stichtag : Datum) (bundesTarif : Bool) (e : Saetze → Ergebnis) : Ergebnis :=
  if bundesTarif then .bundesverordnung
  else match saetze stichtag with
    | some s => e s
    | none => .nichtImModell

/-- Die Tatsachen einer Pauschalberechnung. -/
structure Pruefung where
  /-- Anzahl der Einheiten nach § 2 Abs 1 in einem Schlachtvorgang. -/
  einheiten : Nat
  /-- § 2 Abs 4: höchstens die Hälfte der Tiere der ersten Einheit untersucht. -/
  hoechstensHaelfte : Bool
  /-- § 2 Abs 5: nur die Schlachttieruntersuchung, nicht die Fleischuntersuchung. -/
  nurSchlachttier : Bool
  /-- Die Gebühr des Betriebs ist nach § 64 Abs 4 LMSVG vom Bund festgesetzt. -/
  bundesTarif : Bool

/-- Pauschale ohne Halbierung: § 2 Abs 2, der Satz der ersten Einheit und der Folgesatz für jede weitere bis zur sechsten. -/
def grundbetrag (s : Saetze) (n : Nat) : Nat :=
  if n = 0 then 0 else s.erste + s.folge * (n - 1)

/-- Pauschale mit der Halbierung nur der ersten Einheit (§ 2 Abs 4). -/
def halbeErste (s : Saetze) (n : Nat) : Nat :=
  if n = 0 then 0 else s.erste / 2 + s.folge * (n - 1)

/-- Die Pauschalgebühr nach § 2 Abs 2, 4 und 5; ab der siebten Einheit die Zeitgebühr (§ 3 Abs 1 Z 1). -/
def pauschaleErgebnis (stichtag : Datum) (p : Pruefung) : Ergebnis :=
  nachVerordnung stichtag p.bundesTarif fun s =>
    if p.einheiten = 0 then .offen
    else if 6 < p.einheiten then (if p.nurSchlachttier then .offen else .zeitgebuehr)
    else if p.hoechstensHaelfte && p.nurSchlachttier then .offen
    else if p.nurSchlachttier then .betrag (grundbetrag s p.einheiten / 2)
    else if p.hoechstensHaelfte then .betrag (halbeErste s p.einheiten)
    else .betrag (grundbetrag s p.einheiten)

/-- Pauschale bei vergeblichem Erscheinen des Aufsichtsorgans (§ 2 Abs 6): die für die erste Einheit. -/
def vergeblichesErscheinen (stichtag : Datum) (bundesTarif : Bool) : Ergebnis :=
  nachVerordnung stichtag bundesTarif (fun s => .betrag s.erste)

/-- Gemeinsame Untersuchung nach mobiler Schlachtung (§ 2 Abs 8): die Hälfte der Folgepauschale. -/
def mobileGemeinsam (stichtag : Datum) (bundesTarif : Bool) : Ergebnis :=
  nachVerordnung stichtag bundesTarif (fun s => .betrag (s.folge / 2))

/-- Anzahl der Viertelstunden nach § 3 Abs 2: eine angefangene Viertelstunde zählt nur, wenn ihr Rest über fünf Minuten liegt.
Lesart, siehe Befunde. -/
def viertelstunden (minuten : Nat) : Nat :=
  minuten / 15 + (if 5 < minuten % 15 then 1 else 0)

/-- Zeitgebühr nach § 3 Abs 1 Z 1 und 2, je Organ der Viertelstundensatz je angefangene Viertelstunde, mit der Rüstzeit von zehn Minuten
(§ 3 Abs 4). -/
def zeitgebuehr (stichtag : Datum) (bundesTarif : Bool) (organe untersuchungMinuten : Nat) : Ergebnis :=
  nachVerordnung stichtag bundesTarif (fun s => .betrag (organe * (s.viertel * viertelstunden (untersuchungMinuten + 10))))

/-- Hygienekontrolle nach § 3 Abs 1 Z 3, Abs 3 und 4: mit Rüstzeit; `offen`, wenn die Zählung mit und ohne Fünf-Minuten-Regel
verschieden ausgeht. -/
def hygienekontrolle (stichtag : Datum) (bundesTarif : Bool) (organe minuten : Nat) : Ergebnis :=
  nachVerordnung stichtag bundesTarif fun s =>
    if viertelstunden (minuten + 10) = (minuten + 10 + 14) / 15 then
      .betrag (organe * (s.viertel * viertelstunden (minuten + 10)))
    else .offen

/-- Zeitgebühr nach § 3 Abs 1 Z 4 bis 6 (Probenahmen, Wartezeiten des Betriebes, mobile Schlachtung): ohne Rüstzeit. -/
def zeitgebuehrOhneRuestzeit (stichtag : Datum) (bundesTarif : Bool) (organe minuten : Nat) : Ergebnis :=
  nachVerordnung stichtag bundesTarif (fun s => .betrag (organe * (s.viertel * viertelstunden minuten)))

/-- Zuschlag auf Verlangen in Prozent (§ 2 Abs 7 und § 3 Abs 5) nach dem Zeitfenster der Untersuchung. -/
inductive Zeitfenster where
  /-- Werktag von 5:30 bis 19:30 Uhr (kein Zuschlag). -/
  | werktagTag
  /-- Samstag von 5:30 bis 19:30 Uhr (50 %). -/
  | samstagTag
  /-- Werktag von 19:30 bis 5:30 Uhr, auch Samstagnacht (100 %). -/
  | werktagNacht
  /-- Sonn- und Feiertag (100 %). -/
  | sonnOderFeiertag

/-- Zuschlag in Prozent: nur bei Untersuchung auf Verlangen, je nach Zeitfenster. -/
def zuschlagAufVerlangen (aufVerlangen : Bool) (fenster : Zeitfenster) : Nat :=
  if aufVerlangen = false then 0
  else match fenster with
    | .werktagTag => 0
    | .samstagTag => 50
    | .werktagNacht => 100
    | .sonnOderFeiertag => 100

/-- Ein Betrag mit einem Zuschlag in Prozent. -/
def mitZuschlag (prozent cent : Nat) : Nat := cent * (100 + prozent) / 100

/-- Aufwandersatz nach § 4 Abs 3: der Aufwandsatz je Untersuchungsorgan und Schlacht- oder Kontrollvorgang, bei § 2 Abs 5 die Hälfte. -/
def aufwandersatz (stichtag : Datum) (bundesTarif : Bool) (organe : Nat) (nurSchlachttier : Bool) : Ergebnis :=
  nachVerordnung stichtag bundesTarif (fun s => .betrag (organe * if nurSchlachttier then s.aufwand / 2 else s.aufwand))

/-- Tierarten des Zuschlags für Rückstandskontrollen (§ 4 Abs 1). -/
inductive Tier where
  /-- Rinder und Einhufer (Z 1). -/
  | rindOderEinhufer
  /-- Schweine (Z 2). -/
  | schwein
  /-- Schafe, Ziegen, Farm- und Klauenwild aus freier Wildbahn (Z 3). -/
  | schafZiegeWild
  /-- Hühner und Wildgeflügel (Z 4 lit a). -/
  | huhn
  /-- Puten (Z 4 lit b). -/
  | pute
  /-- Kaninchen und Hasenartige (Z 5). -/
  | kaninchen

/-- Satz in Cent je Mengeneinheit und die Größe der Mengeneinheit (§ 4 Abs 1). -/
def rueckstandSatz (s : Saetze) : Tier → Nat × Nat
  | .rindOderEinhufer => (100, 1)
  | .schwein => (30, 1)
  | .schafZiegeWild => (40, 1)
  | .huhn => (s.gefluegel, 1000)
  | .pute => (s.gefluegel, 100)
  | .kaninchen => (110, 100)

/-- Zuschlag für Rückstandskontrollen (§ 4 Abs 1). Sätze „je 100“ oder „je 1000 Stück“ gelten für volle Mengen; für angefangene regelt
der Text weder Anteil noch Rundung: `offen`. -/
def rueckstandZuschlag (stichtag : Datum) (bundesTarif : Bool) (art : Tier) (stueck : Nat) : Ergebnis :=
  nachVerordnung stichtag bundesTarif fun s =>
    let (cent, je) := rueckstandSatz s art
    if stueck % je = 0 then .betrag (cent * stueck / je) else .offen

/-- Fälle, in denen der Probenahme-Zuschlag zu tragen ist (§ 4 Abs 2 Z 1 bis 3). -/
structure Probe where
  /-- Z 1: Verdacht bestätigt und Schlachtkörper genussuntauglich. -/
  bestaetigtUndUntauglich : Bool
  /-- Z 2: weiterführende Untersuchung zur Abklärung von Rückständen (§ 11 Abs 2 FlUVO). -/
  abklaerung : Bool
  /-- Z 3: mikrobiologische Fleischuntersuchung außerhalb des Schlachthofes (§ 10 Abs 1 Z 1 FlUVO). -/
  mikrobiologischAusserhalb : Bool

/-- Zuschlag für Probenahmen (§ 4 Abs 2): der Probensatz je beprobtem Tier, ohne Versand- und Untersuchungskosten. -/
def probenZuschlag (stichtag : Datum) (bundesTarif : Bool) (p : Probe) (tiere : Nat) : Ergebnis :=
  nachVerordnung stichtag bundesTarif fun s =>
    .betrag (if p.bestaetigtUndUntauglich || p.abklaerung || p.mikrobiologischAusserhalb then s.probe * tiere else 0)

/-! ### Beispiele und Sätze -/

/-- Eine Einheit: die volle Grundgebühr von 37,60 Euro. -/
example : pauschaleErgebnis ⟨2026, 3, 1⟩ ⟨1, false, false, false⟩ = .betrag 3760 := by decide

/-- Sechs Einheiten: 37,60 plus fünfmal 14,20 Euro, also 108,60 Euro. -/
example : pauschaleErgebnis ⟨2026, 3, 1⟩ ⟨6, false, false, false⟩ = .betrag 10860 := by decide

/-- Sieben Einheiten sind keine Pauschale mehr; nur mit Schlachttieruntersuchung ist es `offen`. -/
example : pauschaleErgebnis ⟨2026, 3, 1⟩ ⟨7, false, false, false⟩ = .zeitgebuehr
    ∧ pauschaleErgebnis ⟨2026, 3, 1⟩ ⟨7, false, true, false⟩ = .offen := by decide

/-- Gerechnet ist vom 1. Jänner 2026 bis 31. Dezember 2027, mit dem Jahreswechsel der Sätze. -/
example : pauschaleErgebnis ⟨2025, 12, 31⟩ ⟨1, false, false, false⟩ = .nichtImModell
    ∧ pauschaleErgebnis ⟨2026, 1, 1⟩ ⟨1, false, false, false⟩ = .betrag 3760
    ∧ pauschaleErgebnis ⟨2026, 12, 31⟩ ⟨1, false, false, false⟩ = .betrag 3760
    ∧ pauschaleErgebnis ⟨2027, 1, 1⟩ ⟨1, false, false, false⟩ = .betrag 3880
    ∧ pauschaleErgebnis ⟨2027, 12, 31⟩ ⟨2, false, false, false⟩ = .betrag 5350
    ∧ pauschaleErgebnis ⟨2028, 1, 1⟩ ⟨1, false, false, false⟩ = .nichtImModell
    ∧ betragsFassungGilt ⟨2027, 6, 1⟩ = true ∧ betragsFassungGilt ⟨2028, 1, 1⟩ = false := by decide

/-- Die übrigen Sätze 2027: Halbierung, mobile Schlachtung, Zeitgebühr, Hygienekontrolle, Aufwandersatz, Geflügel und Proben. -/
example : pauschaleErgebnis ⟨2027, 3, 1⟩ ⟨1, true, false, false⟩ = .betrag 1940
    ∧ vergeblichesErscheinen ⟨2027, 3, 1⟩ false = .betrag 3880
    ∧ mobileGemeinsam ⟨2027, 3, 1⟩ false = .betrag 735
    ∧ zeitgebuehr ⟨2027, 3, 1⟩ false 2 40 = .betrag 15360
    ∧ zeitgebuehrOhneRuestzeit ⟨2027, 3, 1⟩ false 1 35 = .betrag 5120
    ∧ hygienekontrolle ⟨2027, 3, 1⟩ false 1 20 = .betrag 5120
    ∧ aufwandersatz ⟨2027, 3, 1⟩ false 2 false = .betrag 3140
    ∧ aufwandersatz ⟨2027, 3, 1⟩ false 2 true = .betrag 1570
    ∧ rueckstandZuschlag ⟨2027, 3, 1⟩ false .huhn 1000 = .betrag 220
    ∧ rueckstandZuschlag ⟨2027, 3, 1⟩ false .pute 100 = .betrag 220
    ∧ rueckstandZuschlag ⟨2027, 3, 1⟩ false .rindOderEinhufer 1 = .betrag 100
    ∧ probenZuschlag ⟨2027, 3, 1⟩ false ⟨true, false, false⟩ 2 = .betrag 1560 := by decide

/-- Beim Bundestarif liefert keine Pauschale einen Landesbetrag, für jeden Tag und jede Eingabe. -/
theorem pauschale_bundestarif (d : Datum) (n : Nat) (a b : Bool) :
    pauschaleErgebnis d ⟨n, a, b, true⟩ = .bundesverordnung := by
  rfl

example : pauschaleErgebnis ⟨2026, 3, 1⟩ ⟨1, false, false, true⟩ = .bundesverordnung :=
  pauschale_bundestarif _ _ _ _

/-- Beide Halbierungen zusammen sind nicht geregelt. -/
example : pauschaleErgebnis ⟨2026, 3, 1⟩ ⟨2, true, true, false⟩ = .offen := by decide

/-- Nur die Schlachttieruntersuchung: die Hälfte der ganzen Pauschale. -/
example : pauschaleErgebnis ⟨2026, 3, 1⟩ ⟨2, false, true, false⟩ = .betrag 2590 := by decide

/-- Vergebliches Erscheinen 37,60 Euro; gemeinsame Untersuchung nach mobiler Schlachtung 7,10 Euro. -/
example : vergeblichesErscheinen ⟨2026, 3, 1⟩ false = .betrag 3760 ∧ mobileGemeinsam ⟨2026, 3, 1⟩ false = .betrag 710 := by
  decide

/-- 40 Minuten: mit Rüstzeit drei Viertelstunden (74,40 Euro), ohne Rüstzeit ebenfalls drei (Rest zehn Minuten); bei 35 Minuten
mit Rüstzeit drei, ohne zwei. -/
example : zeitgebuehr ⟨2026, 3, 1⟩ false 1 40 = .betrag 7440 ∧ zeitgebuehrOhneRuestzeit ⟨2026, 3, 1⟩ false 1 40 = .betrag 7440
    ∧ zeitgebuehr ⟨2026, 3, 1⟩ false 1 35 = .betrag 7440 ∧ zeitgebuehrOhneRuestzeit ⟨2026, 3, 1⟩ false 1 35 = .betrag 4960 := by
  decide

/-- Zuschläge auf Verlangen: ohne Verlangen und am Werktag tagsüber keiner, nachts an Werktagen und an Sonn- und Feiertagen 100. -/
example : zuschlagAufVerlangen false .werktagNacht = 0 ∧ zuschlagAufVerlangen true .werktagTag = 0
    ∧ zuschlagAufVerlangen true .werktagNacht = 100 ∧ zuschlagAufVerlangen true .sonnOderFeiertag = 100 := by decide

/-- Ohne Einheit keine Pauschale in der Rechnung mit halbierter erster Einheit. -/
example : halbeErste saetze2026 0 = 0 := by decide

/-- Zeitgebühr an den Rundungsgrenzen (Rüstzeit zehn Minuten): 25 Minuten sind 35 (zwei Viertelstunden), 26 sind 36 (drei). -/
example : zeitgebuehr ⟨2026, 3, 1⟩ false 1 25 = .betrag 4960 ∧ zeitgebuehr ⟨2026, 3, 1⟩ false 1 26 = .betrag 7440 := by decide

/-- Hygienekontrolle an den Rundungsgrenzen: 35 Minuten sind mit Rüstzeit 45 (drei Viertelstunden), 36 bis 40 sind je nach Lesart
drei oder vier, 41 sind 51 (vier); 5 Minuten sind 15 (eine). -/
example : hygienekontrolle ⟨2026, 3, 1⟩ false 1 35 = .betrag 7440 ∧ hygienekontrolle ⟨2026, 3, 1⟩ false 1 36 = .offen
    ∧ hygienekontrolle ⟨2026, 3, 1⟩ false 1 40 = .offen ∧ hygienekontrolle ⟨2026, 3, 1⟩ false 1 41 = .betrag 9920
    ∧ hygienekontrolle ⟨2026, 3, 1⟩ false 1 5 = .betrag 2480 ∧ hygienekontrolle ⟨2026, 3, 1⟩ false 1 6 = .offen
    ∧ hygienekontrolle ⟨2026, 3, 1⟩ false 1 21 = .offen ∧ hygienekontrolle ⟨2026, 3, 1⟩ false 1 20 = .betrag 4960 := by decide

/-- Die Pauschale mit einem Samstagszuschlag von 50 Prozent: 37,60 Euro werden 56,40 Euro. -/
example : mitZuschlag (zuschlagAufVerlangen true .samstagTag) 3760 = 5640 := by decide

/-- Mehr Einheiten kosten nie weniger (die Grenze von sechs steht in `pauschaleErgebnis`). -/
theorem grundbetrag_monoton (s : Saetze) (n : Nat) : grundbetrag s n ≤ grundbetrag s (n + 1) := by
  unfold grundbetrag
  split
  · omega
  · have h : s.folge * (n - 1) ≤ s.folge * (n + 1 - 1) := Nat.mul_le_mul_left _ (by omega)
    split <;> omega

example : grundbetrag saetze2026 5 ≤ grundbetrag saetze2026 6 := grundbetrag_monoton _ 5

/-- Die Halbierung nur der ersten Einheit spart die Differenz zwischen dem Satz der ersten Einheit und seiner Hälfte, unabhängig
von der Zahl der Einheiten (2026: 18,80 Euro, 2027: 19,40 Euro). -/
theorem halbeErste_spart_erste (s : Saetze) (n : Nat) (h : 1 ≤ n) :
    grundbetrag s n - halbeErste s n = s.erste - s.erste / 2 := by
  unfold grundbetrag halbeErste
  have h0 : n ≠ 0 := by omega
  simp [h0]
  omega

example : grundbetrag saetze2026 3 - halbeErste saetze2026 3 = 1880
    ∧ grundbetrag saetze2027 3 - halbeErste saetze2027 3 = 1940 :=
  ⟨halbeErste_spart_erste _ 3 (by decide), halbeErste_spart_erste _ 3 (by decide)⟩

/-- Die Viertelstunden decken die Zeit bis auf höchstens fünf Minuten. -/
theorem viertelstunden_deckt (m : Nat) : m ≤ 15 * viertelstunden m + 5 := by
  unfold viertelstunden
  split <;> omega

example : 20 ≤ 15 * viertelstunden 20 + 5 := viertelstunden_deckt 20

/-- Die gezählte Zeit überschreitet die Untersuchungszeit um höchstens neun Minuten. -/
theorem viertelstunden_ueberschuss (m : Nat) : 15 * viertelstunden m ≤ m + 9 := by
  unfold viertelstunden
  split <;> omega

example : 15 * viertelstunden 6 = 6 + 9 := by decide

/-- Längere Untersuchungen kosten nie weniger Viertelstunden. -/
theorem viertelstunden_monoton (m : Nat) :
    viertelstunden m ≤ viertelstunden (m + 1) := by
  unfold viertelstunden
  split <;> split <;> omega

example : viertelstunden 5 = 0 ∧ viertelstunden 6 = 1 ∧ viertelstunden 20 = 1 ∧ viertelstunden 21 = 2 := by decide

/-- Aufwandersatz für zwei Organe 30,40 Euro, nur mit Schlachttieruntersuchung 15,20 Euro. -/
example : aufwandersatz ⟨2026, 3, 1⟩ false 2 false = .betrag 3040 ∧ aufwandersatz ⟨2026, 3, 1⟩ false 2 true = .betrag 1520 := by
  decide

/-- Zehn Rinder 10,00 Euro, 1000 Hühner 2,10 Euro, 100 Puten 2,10 Euro, 100 Kaninchen 1,10 Euro, ein Schaf 0,40 Euro, ein Schwein
0,30 Euro; 150 Kaninchen und ein einzelnes Huhn sind `offen`. -/
example : rueckstandZuschlag ⟨2026, 3, 1⟩ false .rindOderEinhufer 10 = .betrag 1000
    ∧ rueckstandZuschlag ⟨2026, 3, 1⟩ false .huhn 1000 = .betrag 210
    ∧ rueckstandZuschlag ⟨2026, 3, 1⟩ false .pute 100 = .betrag 210
    ∧ rueckstandZuschlag ⟨2026, 3, 1⟩ false .kaninchen 100 = .betrag 110
    ∧ rueckstandZuschlag ⟨2026, 3, 1⟩ false .schafZiegeWild 1 = .betrag 40
    ∧ rueckstandZuschlag ⟨2026, 3, 1⟩ false .schwein 1 = .betrag 30
    ∧ rueckstandZuschlag ⟨2026, 3, 1⟩ false .kaninchen 150 = .offen
    ∧ rueckstandZuschlag ⟨2026, 3, 1⟩ false .huhn 1 = .offen := by decide

/-- Der Probenahme-Zuschlag fällt nur in einem der drei Fälle an. -/
example : probenZuschlag ⟨2026, 3, 1⟩ false ⟨false, false, false⟩ 2 = .betrag 0
    ∧ probenZuschlag ⟨2026, 3, 1⟩ false ⟨true, false, false⟩ 2 = .betrag 1520
    ∧ probenZuschlag ⟨2026, 3, 1⟩ false ⟨false, true, false⟩ 1 = .betrag 760
    ∧ probenZuschlag ⟨2026, 3, 1⟩ false ⟨false, false, true⟩ 1 = .betrag 760 := by decide

/-- Hygienekontrolle: 20 Minuten sind mit Rüstzeit 30 (zwei Viertelstunden), 22 Minuten sind 32 und damit je nach Lesart zwei oder drei. -/
example : hygienekontrolle ⟨2026, 3, 1⟩ false 1 20 = .betrag 4960 ∧ hygienekontrolle ⟨2026, 3, 1⟩ false 1 22 = .offen := by decide

/-- Ohne Einheit gibt es kein Ergebnis. -/
example : pauschaleErgebnis ⟨2026, 3, 1⟩ ⟨0, false, false, false⟩ = .offen := by decide

end AustrianLawLean.StmkFleischUGV.Gebuehren

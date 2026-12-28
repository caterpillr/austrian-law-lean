import AustrianLawLean.VStG.Strafverfahren

/-!
# Strafen des KFG (§ 134 Abs 1 bis 5 KFG)

Fassung: RIS, geltende Fassung am 28. Dezember 2026. KFG 1967 § 134 (`NOR40279612`). Zu § 50 VStG
siehe `VStG/Strafverfahren`. Die übrigen Absätze des § 134 stehen in `KFG/Strafrahmen`.

Zitate:
* **§ 134 Abs 1 KFG** (Auszug): „Wer 1. diesem Bundesgesetz oder 2. den auf Grund dieses Bundesgesetzes
  erlassenen Verordnungen, Bescheiden oder sonstigen Anordnungen […] zuwiderhandelt, begeht eine
  Verwaltungsübertretung und ist mit einer Geldstrafe bis zu 10 000 Euro, im Falle ihrer
  Uneinbringlichkeit mit Freiheitsstrafe bis zu sechs Wochen zu bestrafen. […] Wurde der Täter wegen der
  gleichen Zuwiderhandlung bereits einmal bestraft, so kann an Stelle der Geldstrafe eine
  Freiheitsstrafe bis zu sechs Wochen verhängt werden. Wurde der Täter wegen der gleichen
  Zuwiderhandlung bereits zweimal bestraft, so können die Geldstrafe und die Freiheitsstrafe auch
  nebeneinander verhängt werden. Die Verhängung einer Freiheitsstrafe ist in diesen Fällen aber nur
  zulässig, wenn es ihrer bedarf, um den Täter von weiteren Verwaltungsübertretungen der gleichen Art
  abzuhalten. Auch der Versuch einer solchen Zuwiderhandlung ist strafbar.“
* **§ 134 Abs 2 KFG:** „Eine Zuwiderhandlung gegen die im Abs. 1 angeführten Vorschriften gilt nicht
  als Verwaltungsübertretung, wenn 1. bei einem Verkehrsunfall durch die Tat nur Sachschaden entstanden
  ist und a) die nächste Polizeiinspektion ohne Aufschub von Personen, deren Verhalten am Unfallort mit
  dem Verkehrsunfall in ursächlichem Zusammenhang steht, vom Verkehrsunfall verständigt wurde oder b)
  die in lit. a genannten Personen und jene, in deren Vermögen der Schaden eingetreten ist, einander
  ihre Identität nachgewiesen haben, oder 2. die Tat den Tatbestand einer in die Zuständigkeit der
  Gerichte fallenden strafbaren Handlung bildet.“
* **§ 134 Abs 3c KFG:** „Wer als Lenker eines Kraftfahrzeuges die in § 102 Abs. 3 fünfter Satz
  angeführte Verpflichtung nicht erfüllt, begeht, wenn dies bei einer Anhaltung gemäß § 97 Abs. 5 StVO
  1960 festgestellt wird oder aus Beweismaterial aus bildgebender Verkehrsüberwachung gemäß §§ 98a, 98b,
  98c, 98d oder 98e StVO 1960 einwandfrei erkennbar ist, eine Verwaltungsübertretung, welche im Falle
  einer Anhaltung mit einer Organstrafverfügung gemäß § 50 VStG mit einer Geldstrafe von 100 Euro zu
  ahnden ist. Wenn die Zahlung des Strafbetrages verweigert wird, oder wenn die Übertretung anhand von
  Beweismaterial aus bildgebender Verkehrsüberwachung festgestellt wird, ist von der Behörde eine
  Geldstrafe bis zu 140 Euro, im Falle der Uneinbringlichkeit eine Freiheitsstrafe bis zu 24 Stunden,
  zu verhängen. […]“ (Die in Bezug genommene Verpflichtung, § 102 Abs 3 fünfter Satz: „Während des Fahrens
  ist dem Lenker das Telefonieren ohne Benützung einer Freisprecheinrichtung sowie jegliche andere
  Verwendung des Mobiltelefons, ausgenommen als Navigationssystem, sofern es im Wageninneren
  befestigt ist, verboten.“, `NOR40279609`.)
* **§ 134 Abs 3d KFG:** „Wer als Lenker eines Kraftfahrzeuges oder als mit einem Kraftfahrzeug
  beförderte Person 1. die im § 106 Abs. 2 angeführte Verpflichtung, oder 2. die im § 106 Abs. 7
  angeführte Verpflichtung nicht erfüllt, begeht, wenn dies bei einer Anhaltung gemäß § 97 Abs. 5 StVO
  1960 festgestellt wird, oder aus Beweismaterial aus bildgebender Verkehrsüberwachung gemäß §§ 98a,
  98b, 98c, 98d oder 98e StVO 1960 einwandfrei erkennbar ist, eine Verwaltungsübertretung, welche im
  Falle einer Anhaltung mit einer Organstrafverfügung gemäß § 50 VStG mit einer Geldstrafe von 50 Euro
  zu ahnden ist. Wenn die Zahlung des Strafbetrages verweigert wird, oder wenn die Übertretung anhand
  von Beweismaterial aus bildgebender Verkehrsüberwachung festgestellt wird, ist von der Behörde eine
  Geldstrafe bis zu 100 Euro, im Falle der Uneinbringlichkeit eine Freiheitsstrafe bis zu 24 Stunden,
  zu verhängen.“ (§ 106 Abs 2 Satz 1: Pflicht zum „bestimmungsgemäßen Gebrauch des
  Sicherheitsgurtes“; § 106 Abs 7: Pflicht zum „bestimmungsgemäßen Gebrauch eines Sturzhelmes“,
  `NOR40251915`.)
* **§ 134 Abs 4 Satz 1 und 3 KFG:** „Beim Verdacht einer Übertretung der Vorschriften dieses
  Bundesgesetzes oder der auf Grund dieses Bundesgesetzes erlassenen Verordnungen kann im Sinne des §
  37a VStG als vorläufige Sicherheit ein Betrag bis 6 500 Euro festgesetzt werden. […] Bei Verdacht
  einer Übertretung durch den Zulassungsbesitzer gilt dabei der Lenker als Vertreter des
  Zulassungsbesitzers, falls nicht dieser selbst oder ein von ihm bestellter Vertreter bei den
  Amtshandlungen anwesend ist, sofern der Lenker Dienstnehmer des Zulassungsbesitzers ist, oder mit
  diesem in einem sonstigen Arbeitsverhältnis steht oder die Fahrt im Auftrag des Zulassungsbesitzers
  oder in dessen Interesse durchführt.“
* **§ 134 Abs 5 KFG:** „Wurde mit einem Kraftfahrzeug oder Anhänger eine unter § 50 Abs. 1 VStG
  fallende Übertretung dieses Bundesgesetzes, der Straßenverkehrsordnung 1960, des Eisenbahngesetzes
  1957 oder von auf Grund dieser Bundesgesetze erlassenen Verordnungen von einem dem anzeigenden Organ
  unbekannten Lenker begangen und ist die Übergabe eines Beleges gemäß § 50 Abs. 2 VStG an den Täter
  oder die Hinterlassung am Tatort nicht möglich, so kann der Beleg auch dem Zulassungsbesitzer
  zugestellt werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "KFG 1967 §134 Abs1" --gericht Vwgh --text` (151 Treffer, die zehn
neuesten Rechtssätze gelesen), `"KFG 1967 §134 Abs5"` (0 Treffer), am 28. Dezember 2026 auch `"KFG 1967 §134 Abs2"` (8 Treffer, drei Entscheidungen gelesen). Aus den Rechtssätzen (Wortlaut):
* VwGH Ra 2025/02/0124 (3. November 2025, `ECLI:AT:VWGH:2025:RA2025020124.L05`): Die Wertigkeit des geschützten Rechtsgutes »findet ihren Ausdruck auch in der Höhe des gesetzlichen Strafrahmens, der für
  entsprechende Zuwiderhandlungen gemäß § 134 Abs. 1 Z 1 KFG 1967 immerhin Geldstrafen bis zu € 10.000« (im Original `10.000,--`)
  »vorsieht«. Das bestätigt den Wortlaut (Strafrahmen) und gibt ihm nichts hinzu.
* VwGH Ra 2026/11/0032 (22. Juni 2026, `.L02`): Die Nichterteilung einer fristgerechten Lenkerauskunft
  »erfüllt […] den Verwaltungsstraftatbestand gemäß § 103 Abs. 2 iVm. § 134 Abs. 1 Z 1 KFG 1967 in
  objektiver Hinsicht« (siehe `KFG/Lenkerauskunft`).
* VwGH Ra 2016/02/0016 (22. Februar 2016, `ECLI:AT:VWGH:2016:RA2016020016.L01`): Der Lenker gilt »nicht ohne
  weiteres als Vertreter des Zulassungsbesitzers«, sondern »nur dann, wenn ein Verdacht einer Übertretung
  durch den Zulassungsbesitzer besteht«. Sonst kann sich der Zulassungsbesitzer gegen die
  Sicherheit nicht beschweren, wenn ihn die Maßnahme auch nicht anders betrifft.
* VwGH 98/03/0356 (21. April 1999, `ECLI:AT:VWGH:1999:1998030356.X05`), zu Abs 2 Z 1: Die Ausnahme »setzt voraus, dass durch die Tat, also durch die
  (straffrei bleibende) Verwaltungsübertretung, ein Sachschaden entstanden ist«. Bei Fehlern mit dem Schaublatt ist das nicht so.
* VwGH 90/02/0051 (19. Dezember 1990, `ECLI:AT:VWGH:1990:1990020051.X03`), zu Abs 2 Z 1: Wer durch die Übertretung keinen Unfall verursacht hat, kann
  sich nicht darauf berufen, dann erst recht straffrei zu sein.
* VwGH 98/10/0040 (11. Mai 1998, `ECLI:AT:VWGH:1998:1998100040.X01`), zu Abs 2 Z 2: Es genügt, wenn das Verhalten ein wesentlicher Teil einer gerichtlich strafbaren
  Handlung sein könnte. Die Tatbestände müssen nicht gleich sein.
* Zu Abs 3c, 3d und 5 wurde keine Rechtsprechung des VwGH gefunden (Abs 5: Abfrage ohne Treffer; zu
  Abs 3c und 3d nur die Treffer zu `§134 Abs1`).

## Befunde

* **Die Strafe steigt mit den Vorstrafen, aber nur mit Bedarf (`schaerfste_nie_milder`,
  `rueckfall_beispiele`):** Geldstrafe bis 10 000 Euro; wer wegen der gleichen Zuwiderhandlung schon
  einmal bestraft wurde, kann eine Freiheitsstrafe an Stelle der Geldstrafe bekommen, bei zwei
  Vorstrafen auch beides nebeneinander, aber nur, wenn es einer Freiheitsstrafe bedarf (der Satz
  zeigt: mehr Vorstrafen machen die schärfste zulässige Strafe nie milder; ohne Bedarf bleibt es bei der
  Geldstrafe).
* **Sachschaden und Meldung: keine Verwaltungsübertretung (`unfall_beispiele`):** Ist durch die Tat
  selbst nur Sachschaden entstanden, gilt sie nicht als Verwaltungsübertretung, wenn die Polizei verständigt oder die
  Identität nachgewiesen wurde. Bei Personenschaden hilft die Meldung nicht. Ist die Tat gerichtlich
  strafbar (Z 2), gilt sie ebenfalls nicht als Verwaltungsübertretung. Ohne Meldung bleibt sie eine.
* **Das Organmandat für das Telefonieren (100 Euro) liegt über der allgemeinen Grenze des VStG
  (`organmandat_ueber_vstg_grenze`):** § 50 Abs 1 VStG lässt Organstrafverfügungen nur bis 90 Euro zu,
  soweit die Verwaltungsvorschriften nicht anderes bestimmen; Abs 3c nennt 100 Euro, Abs 3d 50 Euro. Die
  Behörde kann bis 140 Euro (bzw. 100 Euro) verhängen; das Organmandat liegt nie über dem
  Behördenhöchstbetrag (`organ_unter_behoerde`). Wem das Telefonieren aus bildgebender Verkehrsüberwachung vorgeworfen
  wird, dem kann kein Organmandat vorgeschrieben werden (`strafe_bildgebend`).
* **Vorläufige Sicherheit und Vertreter (`sicherheit_beispiele`, `lenker_vertreter_beispiele`):** Bis
  6 500 Euro; der Lenker gilt als Vertreter des Zulassungsbesitzers nur, wenn der Verdacht den
  Zulassungsbesitzer trifft (VwGH Ra 2016/02/0016), dieser oder sein Vertreter nicht anwesend ist und der Lenker Dienstnehmer oder sonst in einem Arbeitsverhältnis ist oder im
  Auftrag oder Interesse des Zulassungsbesitzers fährt.
* **Beleg an den Zulassungsbesitzer (`beleg_beispiele`):** Nur wenn die Organstrafverfügung nach § 50
  Abs 1 VStG zulässig wäre, der Lenker dem Organ unbekannt ist und weder Übergabe noch Hinterlassung am
  Tatort möglich sind.

**Annahmen:** (1) ‚zur gleichen Zuwiderhandlung‘: die Zahl der bisherigen Bestrafungen wegen der gleichen
Zuwiderhandlung ist ein Parameter; ob das „Bedarf“ ist, auch. (2) Mit ‚schärfste zulässige Strafe‘ ist
nicht gesagt, dass sie verhängt wird (Strafbemessung nach § 19 VStG, siehe `VStG/Strafverfahren`).
(3) Die Ersatzfreiheitsstrafe (sechs Wochen, bei Abs 3c und 3d 24 Stunden) ist nur genannt, nicht
berechnet.

## Nicht modelliert

* @nicht-modelliert 10011384/p134/abs1/z1: Verstoß gegen das KFG selbst; die Strafe ist bei allen Ziffern gleich.
* @nicht-modelliert 10011384/p134/abs1/z2: Verstoß gegen Verordnungen und Bescheide dazu.
* @nicht-modelliert 10011384/p134/abs1/z3: Lenkzeiten, Pausen und Ruhezeiten nach der VO (EG) 561/2006.
* @nicht-modelliert 10011384/p134/abs1/z4: Fahrtschreiber nach der VO (EU) 165/2014.
* @nicht-modelliert 10011384/p134/abs1/z5: Lenkzeiten nach dem AETR.
* @nicht-modelliert 10011384/p134/abs1/z6: Lenkzeiten nach dem Abkommen mit dem Vereinigten Königreich.
* @nicht-modelliert 10011384/p134/abs1/s1/satz2: Taten auf dem Weg von einer Grenzstelle im Ausland zur Grenze.
* @nicht-modelliert 10011384/p134/abs1/s1/satz6: Auch der Versuch ist strafbar.
* @nicht-modelliert 10011384/p134/abs3c/satz3: Handy am Steuer in der Probezeit: Die Führerscheinbehörde wird verständigt.
* @nicht-modelliert 10011384/p134/abs4/satz2: Dieselbe Grenze gilt für die Beschlagnahme nach § 37a VStG.
* Die Strafbemessung im Rahmen, Verjährung (siehe `VStG/Verjaehrung`), Kumulation (§ 22 VStG), die
  Ausnahme vom Strafrahmen bei der Anonymverfügung (§ 49a VStG) im Einzelnen.
* Die Erreichbarkeit der Bestrafung selbst (Tatbestände stehen in anderen Modulen, etwa
  `KFG/Lenkerauskunft`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 134 Abs 1 bis 5 KFG (Rahmen 10 000 Euro, Rückfall, Handy-Organmandat), VStG § 50 | `schaerfste_nie_milder`, `organmandat_ueber_vstg_grenze`, `unfall_beispiele`, `strafe_bildgebend`

namespace AustrianLawLean.KFG.Strafen

open AustrianLawLean.VStG.Strafverfahren

/-! ## Strafrahmen und Rückfall (Abs 1) -/

/-- § 134 Abs 1 Satz 1 KFG: Höchste Geldstrafe in Euro. -/
def hoechststrafeEuro : Nat := 10000

/-- § 134 Abs 1 Satz 1 KFG: Ersatzfreiheitsstrafe bei Uneinbringlichkeit, höchstens in Wochen.
    * @key 10011384/p134/abs1/s1/satz1 -/
def ersatzfreiheitsstrafeWochen : Nat := 6

/-- § 134 Abs 1 KFG: Liegt die Geldstrafe unter der Höchststrafe? Mindestens 7 Euro sind es nach § 13 VStG, siehe `KFG.Strafrahmen.strafeImRahmen`.
    * @key 10011384/p134/abs1/satz1
    * @key 10011384/p134/abs1/s1/satz1 -/
def geldstrafeImRahmen (euro : Nat) : Bool := decide (euro ≤ hoechststrafeEuro)

/-- Die schärfste zulässige Strafe. -/
inductive Strafmittel where
  /-- Nur Geldstrafe (mit Ersatzfreiheitsstrafe bei Uneinbringlichkeit). -/
  | nurGeldstrafe
  /-- Freiheitsstrafe kann an Stelle der Geldstrafe verhängt werden (einmal bestraft). -/
  | geldOderFreiheitsstrafe
  /-- Geld- und Freiheitsstrafe können nebeneinander verhängt werden (zweimal bestraft). -/
  | geldUndFreiheitsstrafe
  deriving DecidableEq, Repr

/-- Rang, zum Vergleichen. -/
def Strafmittel.rang : Strafmittel → Nat
  | .nurGeldstrafe => 0
  | .geldOderFreiheitsstrafe => 1
  | .geldUndFreiheitsstrafe => 2

/-- § 134 Abs 1 Satz 3 bis 5 KFG: Die schärfste zulässige Strafe, wenn der Täter wegen der gleichen
    Zuwiderhandlung schon `vorstrafen` Mal bestraft wurde. Freiheitsstrafe nur, wenn es ihrer bedarf
    (`bedarf`, Parameter).
    * @key 10011384/p134/abs1/s1/satz3
    * @key 10011384/p134/abs1/s1/satz4
    * @key 10011384/p134/abs1/s1/satz5 -/
def schaerfsteZulaessige (vorstrafen : Nat) (bedarf : Bool) : Strafmittel :=
  if bedarf && 2 ≤ vorstrafen then .geldUndFreiheitsstrafe
  else if bedarf && 1 ≤ vorstrafen then .geldOderFreiheitsstrafe
  else .nurGeldstrafe

/-- Beispiele: alle Ausgänge. -/
theorem rueckfall_beispiele :
    schaerfsteZulaessige 0 true = .nurGeldstrafe ∧
    schaerfsteZulaessige 1 true = .geldOderFreiheitsstrafe ∧
    schaerfsteZulaessige 2 true = .geldUndFreiheitsstrafe ∧
    schaerfsteZulaessige 5 false = .nurGeldstrafe ∧
    geldstrafeImRahmen 10000 = true ∧ geldstrafeImRahmen 10001 = false ∧ ersatzfreiheitsstrafeWochen = 6 := by
  decide

/-- Befund: Mehr Vorstrafen machen die schärfste zulässige Strafe nie milder. -/
theorem schaerfste_nie_milder (n m : Nat) (b : Bool) (h : n ≤ m) :
    (schaerfsteZulaessige n b).rang ≤ (schaerfsteZulaessige m b).rang := by
  cases b
  · simp [schaerfsteZulaessige, Strafmittel.rang]
  · by_cases h1 : 2 ≤ n <;> by_cases h2 : 1 ≤ n <;> by_cases h3 : 2 ≤ m <;> by_cases h4 : 1 ≤ m <;>
      simp [schaerfsteZulaessige, Strafmittel.rang, h1, h2, h3, h4] <;> omega

/-! ## Unfall mit Sachschaden (Abs 2) -/

/-- § 134 Abs 2 KFG: Gilt die Zuwiderhandlung nicht als Verwaltungsübertretung? Wenn durch die Tat bei einem
    Unfall nur Sachschaden entstanden ist (`nurSachschadenDurchTat`; die Übertretung muss den Schaden verursacht haben) und die Polizeiinspektion ohne Aufschub verständigt wurde oder die Beteiligten
    ihre Identität nachgewiesen haben (Z 1), oder wenn die Tat gerichtlich strafbar ist (Z 2).
    * @key 10011384/p134/abs2/satz1
    * @key 10011384/p134/abs2/z1/satz1
    * @key 10011384/p134/abs2/z1/lita
    * @key 10011384/p134/abs2/z1/litb
    * @key 10011384/p134/abs2/z2 -/
def keineVerwaltungsuebertretung (nurSachschadenDurchTat polizeiVerstaendigt identitaetNachgewiesen
    gerichtlichStrafbar : Bool) : Bool :=
  (nurSachschadenDurchTat && (polizeiVerstaendigt || identitaetNachgewiesen)) || gerichtlichStrafbar

/-- Beispiele: Sachschaden mit Meldung: keine Verwaltungsübertretung; ohne Meldung: doch; bei
    Personenschaden: doch (auch mit Meldung), außer gerichtlich strafbar. -/
theorem unfall_beispiele :
    keineVerwaltungsuebertretung true true false false = true ∧
    keineVerwaltungsuebertretung true false true false = true ∧
    keineVerwaltungsuebertretung true false false false = false ∧
    keineVerwaltungsuebertretung false true true false = false ∧
    keineVerwaltungsuebertretung false true true true = true := by
  decide

/-! ## Organstrafverfügung und Strafe für Handy, Gurt und Helm (Abs 3c und 3d) -/

/-- Die beiden Tatbestände. -/
inductive Delikt where
  /-- Abs 3c: Verpflichtung nach § 102 Abs 3 fünfter Satz (Telefonieren ohne Freisprecheinrichtung,
      sonstige Verwendung des Mobiltelefons). -/
  | mobiltelefon
  /-- Abs 3d: Verpflichtung nach § 106 Abs 2 (Sicherheitsgurt) oder Abs 7 (Sturzhelm). -/
  | gurtOderHelm
  deriving DecidableEq, Repr

/-- Wie die Übertretung festgestellt wurde. -/
inductive Feststellung where
  /-- Bei einer Anhaltung (§ 97 Abs 5 StVO). -/
  | anhaltung
  /-- Aus Beweismaterial aus bildgebender Verkehrsüberwachung (§§ 98a bis 98e StVO). -/
  | bildgebend
  deriving DecidableEq, Repr

/-- Die Sanktion. -/
inductive Strafe where
  /-- Organstrafverfügung mit dem Betrag in Euro (§ 50 VStG). -/
  | organstrafverfuegung (euro : Nat)
  /-- Von der Behörde zu verhängende Geldstrafe bis zum Betrag in Euro. -/
  | geldstrafeBis (euro : Nat)
  deriving DecidableEq, Repr

/-- Abs 3c und 3d: Betrag der Organstrafverfügung. -/
def organBetrag : Delikt → Nat
  | .mobiltelefon => 100
  | .gurtOderHelm => 50

/-- Abs 3c und 3d: Höchstbetrag der von der Behörde zu verhängenden Geldstrafe. -/
def behoerdeHoechst : Delikt → Nat
  | .mobiltelefon => 140
  | .gurtOderHelm => 100

/-- § 134 Abs 3c und 3d KFG: Bei einer Anhaltung mit Organstrafverfügung; wird die Zahlung verweigert
    oder bei Feststellung aus bildgebender Überwachung von der Behörde bis zum Höchstbetrag.
    * @key 10011384/p134/abs3c/satz1
    * @key 10011384/p134/abs3c/satz2
    * @key 10011384/p134/abs3d/satz1
    * @key 10011384/p134/abs3d/z1
    * @key 10011384/p134/abs3d/z2
    * @key 10011384/p134/abs3d/s1/satz1
    * @key 10011384/p134/abs3d/s1/satz2 -/
def strafe (d : Delikt) (f : Feststellung) (zahlungVerweigert : Bool) : Strafe :=
  match f with
  | .anhaltung => if zahlungVerweigert then .geldstrafeBis (behoerdeHoechst d)
                  else .organstrafverfuegung (organBetrag d)
  | .bildgebend => .geldstrafeBis (behoerdeHoechst d)

/-- Beispiele: alle drei Ausgänge. -/
theorem strafe_beispiele :
    strafe .mobiltelefon .anhaltung false = .organstrafverfuegung 100 ∧
    strafe .mobiltelefon .anhaltung true = .geldstrafeBis 140 ∧
    strafe .gurtOderHelm .anhaltung false = .organstrafverfuegung 50 ∧
    strafe .gurtOderHelm .bildgebend false = .geldstrafeBis 100 := by
  decide

/-- Befund: Bei bildgebender Überwachung gibt es nie eine Organstrafverfügung. -/
theorem strafe_bildgebend (d : Delikt) (z : Bool) :
    strafe d .bildgebend z = .geldstrafeBis (behoerdeHoechst d) := rfl

/-- Befund: Der Betrag der Organstrafverfügung liegt nie über dem Höchstbetrag der Behörde. -/
theorem organ_unter_behoerde (d : Delikt) : organBetrag d ≤ behoerdeHoechst d := by
  cases d <;> decide

/-- Befund: Die Organstrafverfügung für das Telefonieren (100 Euro) ginge nach der allgemeinen Regel
    des § 50 Abs 1 VStG (bis 90 Euro) nicht; sie beruht auf § 134 Abs 3c KFG, der „anderes bestimmt“.
    Die 50 Euro für Gurt und Helm liegen darunter. -/
theorem organmandat_ueber_vstg_grenze :
    organstrafverfuegungMoeglich .dienstlicheWahrnehmung true true (organBetrag .mobiltelefon)
      = false ∧
    organstrafverfuegungMoeglich .dienstlicheWahrnehmung true true (organBetrag .gurtOderHelm)
      = true := by
  decide

/-! ## Vorläufige Sicherheit (Abs 4) -/

/-- § 134 Abs 4 Satz 1 KFG: Höchstbetrag der vorläufigen Sicherheit in Euro, in der Fassung ab 1. Oktober 2026
    (6 500 Euro; bis 30. September 2026 waren es 2 180 Euro, siehe `KFG.Strafrahmen.sicherheitHoechstEuroAm` und
    `sicherheit_novelle`). Dort stehen auch die übrigen Absätze des § 134. -/
def sicherheitHoechstEuro : Nat := 6500

/-- § 134 Abs 4 Satz 1 KFG: Ist dieser Betrag als Sicherheit erlaubt? Geprüft wird nur die Höhe. Ob überhaupt eine Sicherheit verlangt werden darf, richtet sich nach § 37a VStG, siehe `VStG.Sicherheit37`: Der Täter muss auf frischer Tat betreten werden, und die Verfolgung muss sonst erheblich erschwert sein oder ein Grund für eine Festnahme vorliegen.
    * @key 10011384/p134/abs4/satz1 -/
def sicherheitZulaessig (euro : Nat) : Bool := decide (euro ≤ sicherheitHoechstEuro)

/-- § 134 Abs 4 Satz 3 KFG: Gilt der Lenker als Vertreter des Zulassungsbesitzers? Nur, wenn der
    Verdacht den Zulassungsbesitzer trifft (`verdachtGegenBesitzer`), weder
    der Zulassungsbesitzer noch sein bestellter Vertreter anwesend ist und der Lenker Dienstnehmer,
    in einem sonstigen Arbeitsverhältnis oder im Auftrag oder Interesse des Zulassungsbesitzers
    unterwegs ist.
    * @key 10011384/p134/abs4/satz3 -/
def lenkerAlsVertreter (verdachtGegenBesitzer zulassungsbesitzerOderVertreterAnwesend dienstnehmer sonstigesArbeitsverhaeltnis
    imAuftragOderInteresse : Bool) : Bool :=
  verdachtGegenBesitzer && !zulassungsbesitzerOderVertreterAnwesend &&
    (dienstnehmer || sonstigesArbeitsverhaeltnis || imAuftragOderInteresse)

/-- Beispiele: alle Ausgänge. -/
theorem sicherheit_beispiele :
    sicherheitZulaessig 6500 = true ∧ sicherheitZulaessig 6501 = false := by
  decide

/-- Beispiele: Der Fahrer des Firmenwagens vertritt den abwesenden Zulassungsbesitzer; nicht, wenn der
    Zulassungsbesitzer selbst dabei ist, nicht, wenn der Lenker keinerlei Verbindung hat, und nicht, wenn
    nur der Lenker selbst verdächtig ist. -/
theorem lenker_vertreter_beispiele :
    lenkerAlsVertreter true false true false false = true ∧
    lenkerAlsVertreter true false false true false = true ∧
    lenkerAlsVertreter true false false false true = true ∧
    lenkerAlsVertreter true true true false false = false ∧
    lenkerAlsVertreter true false false false false = false ∧
    lenkerAlsVertreter false false true false false = false := by
  decide

/-! ## Beleg an den Zulassungsbesitzer (Abs 5) -/

/-- § 134 Abs 5 KFG: Darf der Beleg (Organstrafverfügung) dem Zulassungsbesitzer zugestellt werden?
    Voraussetzungen: eine unter § 50 Abs 1 VStG fallende Übertretung, ein dem anzeigenden Organ
    unbekannter Lenker, und weder Übergabe an den Täter noch Hinterlassung am Tatort möglich.
    * @key 10011384/p134/abs5 -/
def belegAnZulassungsbesitzer (unterOrganstrafverfuegung lenkerUnbekannt uebergabeMoeglich : Bool) :
    Bool :=
  unterOrganstrafverfuegung && lenkerUnbekannt && !uebergabeMoeglich

/-- Beispiele: alle Ausgänge. -/
theorem beleg_beispiele :
    belegAnZulassungsbesitzer true true false = true ∧
    belegAnZulassungsbesitzer true true true = false ∧
    belegAnZulassungsbesitzer true false false = false ∧
    belegAnZulassungsbesitzer false true false = false := by
  decide

end AustrianLawLean.KFG.Strafen

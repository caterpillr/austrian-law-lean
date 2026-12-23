import AustrianLawLean.GrEStG.Steuer
import AustrianLawLean.GrEStG.Uebergang
import AustrianLawLean.Grundlagen.Wertung

/-!
# Grunderwerbsteuer bei Gesellschaften: Gesellschafterwechsel und Anteilsvereinigung (GrEStG § 1 Abs 3 bis 5, § 4 Abs 3 und 4, § 7 Abs 1 Z 2 lit c, § 9 Z 3)

Fassung: RIS, geltende Fassung am 4. Dezember 2026, Grunderwerbsteuergesetz 1987 (Gesetzesnummer
10004531). § 1 (`NOR40269926`, ab 1. Juli 2025), § 4 (`NOR40273537`), § 7 (`NOR40273540`), § 9
(`NOR40273543`), § 18 (`NOR40273550`, Inkrafttreten). Zum Vergleich die Fassung bis 30. Juni 2025:
§ 1 (`NOR40205216`), und § 9 vom 1. Juli bis 31. Dezember 2025 (`NOR40269932`, am 23. Dezember 2026 gelesen).

Zitate:
* **§ 1 Abs 3 Satz 1 und Z 1 GrEStG:** „Der Grunderwerbsteuer unterliegen auch folgende Vorgänge,
  wenn zum Vermögen einer Personen- oder Kapitalgesellschaft ein inländisches Grundstück gehört: 1.
  Eine Änderung des Gesellschafterbestandes dergestalt, dass innerhalb von sieben Jahren mindestens
  75% der Anteile am Gesellschaftsvermögen oder der Gesellschaft unmittelbar auf neue Gesellschafter
  übergehen.“
* **§ 1 Abs 3 Z 2 lit a und b GrEStG** (gekürzt): „Soweit eine Besteuerung nach Z 1 nicht in
  Betracht kommt, unterliegt der Grunderwerbsteuer außerdem, a) ein Rechtsgeschäft, das den Anspruch
  auf Übertragung aa) eines oder mehrerer Anteile am Gesellschaftsvermögen oder der Gesellschaft
  begründet, wenn durch die Übertragung unmittelbar oder mittelbar mindestens 75% aller Anteile am
  Gesellschaftsvermögen oder der Gesellschaft in der Hand eines Erwerbers oder, sofern dies nicht
  gegeben ist, in der Hand einer Erwerbergruppe vereinigt werden würden, […] b) wenn kein
  schuldrechtliches Geschäft im Sinne der lit. a vorausgegangen ist aa) die Vereinigung unmittelbar
  oder mittelbar von mindestens 75% aller Anteile am Gesellschaftsvermögen oder der Gesellschaft in
  der Hand eines Erwerbers oder, sofern dies nicht gegeben ist, in der Hand einer Erwerbergruppe,“
* **§ 1 Abs 3 Z 2 Satz 2 GrEStG:** „Für die Bestimmung der mittelbaren Beteiligung gemäß lit. a und
  b sind die prozentuellen Beteiligungen auf jeder Ebene miteinander zu multiplizieren.“
* **§ 1 Abs 3 Z 3 Satz 1 GrEStG:** „Für die Besteuerung gemäß Z 1 sind Übergänge von Anteilen an
  Kapitalgesellschaften außer Acht zu lassen, soweit diese an einer Wertpapierbörse gehandelt
  werden.“
* **§ 1 Abs 3 Z 4 Satz 1 GrEStG:** „Eine Erwerbergruppe gemäß Z 2 liegt vor, wenn Erwerber zu
  wirtschaftlichen Zwecken unter einheitlicher Leitung zusammengefasst sind oder auf Grund von
  Beteiligungen oder sonst unmittelbar oder mittelbar unter dem beherrschenden Einfluss einer Person
  stehen.“
* **§ 1 Abs 3 Z 6 und 7 GrEStG:** „Bei der Ermittlung der Beteiligungsschwelle sind eigene Anteile
  der Gesellschaft außer Acht zu lassen.“ und „Treuhändig gehaltene Gesellschaftsanteile sind dem
  Treugeber zuzurechnen.“
* **§ 1 Abs 3 Z 8 Satz 2 GrEStG:** „Ein inländisches Grundstück gehört zum Vermögen einer
  Personen- oder Kapitalgesellschaft, wenn sie das Grundstück durch einen Rechtsvorgang gemäß Abs. 1
  oder 2 erworben oder das Grundstück selbst hergestellt hat.“
* **§ 1 Abs 5 Satz 1 und 2 GrEStG:** „Ein in Abs. 3 bezeichneter Rechtsvorgang unterliegt der Steuer
  auch dann, wenn ein in Abs. 3 bezeichneter Rechtsvorgang vorausgegangen ist. Sofern die
  Rechtsvorgänge nach Abs. 3 durch denselben Erwerber oder dieselbe Erwerbergruppe verwirklicht
  werden, wird die Steuer nur insoweit erhoben, als die Bemessungsgrundlage für den späteren
  Rechtsvorgang den Betrag übersteigt, von dem beim vorausgegangenen Rechtsvorgang die Steuer
  berechnet worden ist.“
* **§ 4 Abs 3 Z 2 GrEStG:** „Abweichend von Abs. 1 und 2 ist bei den nachstehend angeführten
  Erwerbsvorgängen betreffend alle anderen Grundstücke die Steuer vom Wert des Grundstückes (§ 6) zu
  berechnen: […] 2. bei Erwerbsvorgängen auf Grund einer Umgründung im Sinne des
  Umgründungssteuergesetzes und bei Vorgängen gemäß § 1 Abs. 3.“
* **§ 4 Abs 4 GrEStG:** „Abweichend von Abs. 2 und 3 ist bei Erwerbsvorgängen auf Grund einer
  Umgründung im Sinne des Umgründungssteuergesetzes und bei Vorgängen gemäß § 1 Abs. 3 jeweils im
  Zusammenhang mit einer Immobiliengesellschaft die Steuer für alle vom Erwerbsvorgang umfassten
  Grundstücke vom gemeinen Wert (§ 10 BewG 1955 in der jeweils geltenden Fassung) des Grundstückes
  zu berechnen. Dies gilt nicht, wenn alle an der grundstücksbesitzenden Gesellschaft vor und nach
  dem Umgründungsvorgang oder Vorgang gemäß § 1 Abs. 3 unmittelbar beteiligten Gesellschafter dem
  Personenkreis des § 26a Abs. 1 Z 1 des Gerichtsgebührengesetzes angehören. Eine
  Immobiliengesellschaft liegt vor, wenn der Schwerpunkt der Gesellschaft in der Veräußerung,
  Vermietung oder Verwaltung von Grundstücken liegt. Dies ist insbesondere anhand folgender
  Kriterien zu prüfen: 1. Das Vermögen der Gesellschaft besteht überwiegend aus Grundstücken, die
  nicht für eigene betriebliche Zwecke genutzt werden. Keine betrieblichen Zwecke liegen bei der
  Veräußerung, Vermietung und Verwaltung von Grundstücken vor; oder 2. Die Einkünfte der
  Gesellschaft werden überwiegend durch die Veräußerung, Vermietung oder die Verwaltung von
  Grundstücken erzielt. Gehören zum Vermögen der Gesellschaft gemischt genutzte Grundstücke, sind
  diese bei der Feststellung des Schwerpunktes der Gesellschaft, abhängig von der Nutzung anteilig zu
  berücksichtigen.“
* **§ 7 Abs 1 Z 2 lit c GrEStG:** „Die Steuer beträgt bei Erwerben von Grundstücken gemäß § 6 Abs. 1
  Z 2 auf Grund einer Umgründung im Sinne des Umgründungssteuergesetzes oder eines Vorganges gemäß
  § 1 Abs. 3 – wenn das Grundstück zum Vermögen einer Immobiliengesellschaft (§ 4 Abs. 4) gehört und
  die Steuer vom gemeinen Wert zu berechnen ist 3,5%, – in allen übrigen Fällen 0,5%.“
* **§ 9 Z 3 GrEStG:** „bei einem Erwerbsvorgang aufgrund eines Vorganges a) der sowohl die
  Voraussetzungen des § 1 Abs. 3 Z 1 als auch Z 2 erfüllt oder ausschließlich die Voraussetzungen
  des § 1 Abs. 3 Z 2 erfüllt, derjenige in dessen Hand die Anteile vereinigt werden, oder b) der
  ausschließlich die Voraussetzungen des § 1 Abs. 3 Z 1 erfüllt, die Gesellschaft,“
* **Fassung bis 30. Juni 2025, § 1 Abs 2a Satz 1 und Abs 3 Z 1 GrEStG:** „Gehört zum Vermögen einer
  Personengesellschaft ein inländisches Grundstück, unterliegt der Steuer eine Änderung des
  Gesellschafterbestandes dergestalt, dass innerhalb von fünf Jahren mindestens 95% der Anteile am
  Gesellschaftsvermögen auf neue Gesellschafter übergehen.“ und „[…] 1. ein Rechtsgeschäft, das den
  Anspruch auf Übertragung eines oder mehrerer Anteile am Gesellschaftsvermögen oder der Gesellschaft
  begründet, wenn durch die Übertragung mindestens 95% aller Anteile am Gesellschaftsvermögen oder der
  Gesellschaft in der Hand des Erwerbers allein oder in der Hand einer Unternehmensgruppe gemäß § 9
  des Körperschaftsteuergesetzes 1988 vereinigt werden würden;“
* **§ 18 Abs 2w GrEStG** (Inkrafttreten, gekürzt): „§ 1 Abs. 2a, in der Fassung BGBl. I Nr. 110/2023,
  tritt mit Ablauf des 30. Juni 2025 außer Kraft und ist nicht mehr auf Erwerbsvorgänge anzuwenden,
  für die die Steuerschuld nach Ablauf des 30. Juni 2025 entstehen würde.“ und „Änderungen des
  Gesellschafterbestandes einer grundstücksbesitzenden Kapitalgesellschaft, die vor dem 1. Juli 2025
  erfolgten, sind bei Vorgängen im Sinne des § 1 Abs. 3 Z 1 nicht zu berücksichtigen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage: `ris.py judikatur "GrEStG §1 Abs3" --gericht Vwgh` (88 Treffer, die ersten zehn gesehen). Die
Rechtssätze betreffen größtenteils die Fassung bis 30. Juni 2025.
* **VwGH 13. 12. 2022, Ra 2021/16/0082** (ECLI:AT:VWGH:2022:RA2021160082.L01, Stammrechtssatz): »§ 1 Abs. 3 GrEStG 1987 kann als Sondertatbestand der Verschaffung der wirtschaftlichen oder rechtlichen Verfügungsmacht über ein Grundstück verstanden werden.« Der Tatbestand »wird also nicht durch einen
  Grundstückserwerb verwirklicht, sondern durch eine Vereinigung von Gesellschaftsanteilen in einer
  Hand.« Das trägt die Modellierung: Besteuert wird der Anteilsübergang, die Gesellschaft bleibt
  Eigentümerin.
* **Ra 2021/16/0082, ECLI:AT:VWGH:2022:RA2021160082.L02:** Der Begriff der „Gesellschaft“ in § 1 Abs 3
  ist im weitesten Sinne zu verstehen; er erfasst auch Personengesellschaften (zur Fassung bis
  30. Juni 2025; seit 1. Juli 2025 nennt der Gesetzestext ausdrücklich die „Personen- oder
  Kapitalgesellschaft“).
* **VwGH 24. 10. 2024, Ro 2022/16/0023** (ECLI:AT:VWGH:2024:RO2022160023.J01): Bei der Anteilsvereinigung nach § 1 Abs 3 hat die Berechnung „immer“ vom Grundstückswert zu erfolgen, der damit »den Charakter
  einer Ersatzbemessungsgrundlage bekommt« (Fassung bis 30. Juni 2025; seither gilt zusätzlich der
  gemeine Wert nach § 4 Abs 4).

## Befunde

* **Die Schwelle ist seit 1. Juli 2025 75 Prozent statt 95 (`schwelle_gesenkt`):** Wer 80 Prozent der
  Anteile an einer GmbH mit Zinshaus erwirbt, löst Grunderwerbsteuer aus (`achtzig_prozent_loest_aus`);
  nach der alten Fassung (95 Prozent) wäre es steuerfrei gewesen. Mit 74,9 Prozent ist § 1 Abs 3 Z 2
  nicht erfüllt (`schwelle_grenze`).
* **Zusammenzählen über sieben Jahre (`stueckweise_innerhalb_sieben_jahre`):** 40 Prozent und 40
  Prozent der Anteile, die binnen 84 Monaten auf neue Gesellschafter übergehen, lösen § 1 Abs 3 Z 1
  aus; liegt der zweite Übergang außerhalb, nicht. Börsengehandelte Anteile zählen nicht mit.
* **Eigene Anteile zählen nicht (`z1_eigene_anteile`, `eigene_anteile_erleichtern`):** Z 6 gilt für
  Z 1 und Z 2: Hält die Gesellschaft 10 Prozent eigene Anteile, genügen in beiden Fällen 67,5 Prozent
  (`z1` hat dafür den Parameter `eigene`).
* **Mittelbare Beteiligung (`kette_multipliziert`):** 90 Prozent an einer Gesellschaft, die ihrerseits
  90 Prozent hält, sind 81 Prozent mittelbar und genügen; 80 Prozent mal 90 Prozent (72 Prozent)
  genügen nicht. Gerechnet wird exakt, ohne Rundung.
* **Familie zahlt weniger (`familienausnahme_nie_teurer`):** Gehören alle Gesellschafter vor und nach
  dem Vorgang dem begünstigten Personenkreis an, wird bei einer Immobiliengesellschaft vom
  Grundstückswert mit 0,5 Prozent besteuert statt vom gemeinen Wert mit 3,5 Prozent. Der Satz gilt
  unter der Annahme, dass der gemeine Wert den Grundstückswert nicht unterschreitet.
* **Wer schuldet (`schuldner_z1_nur_gesellschaft`, `schuldner_z2_erwerber`, `schuldner_vor_2026`):** Erfüllt der Vorgang nur
  Z 1, schuldet die Gesellschaft, nur Z 2 derjenige, in dessen Hand die Anteile vereinigt werden. Erfüllt er beide, entscheidet
  der Tag der Entstehung: ab 1. Jänner 2026 die vereinigende Person (§ 9 Z 3 lit a neu), vom 1. Juli bis 31. Dezember 2025 die
  Gesellschaft (§ 1 Abs 3 Z 2: „Soweit eine Besteuerung nach Z 1 nicht in Betracht kommt“).
  Vor dem 1. Juli 2025 nennt das Modul keinen Schuldner.
* **Vorrang (`z1_geht_vor`):** Wo Z 1 greift, wird nach Z 1 besteuert, Z 2 nur, soweit Z 1 nicht in
  Betracht kommt.

**Annahmen:** (1) Anteile in Promille aller Anteile (75 Prozent = 750), Beträge in Cent, die Steuer
wird einmal am Ende nach § 204 Abs 1 BAO gerundet (`Steuer.runden`). `steuer` rechnet die Fassung ab 1. Juli 2025 nach dem Tag der Steuerschuld;
davor kein Ergebnis (die frühere Rechnung hat `GrEStG/Tarif`). `bemessung` und `satzPromille` sind die Größen dieser Fassung. (2) Zeitpunkte sind ganze Monate; „innerhalb von sieben Jahren“ heißt im Modell „höchstens
84 Monate nach dem Beginn des Fensters“; die tagesgenaue Rechnung ist nicht modelliert. (3) Der
Aufrufer zählt jeden Anteil nur einmal (geht derselbe Anteil mehrfach über, ist das nicht erkennbar).
(4) Ob eine Erwerbergruppe vorliegt (einheitliche Leitung, beherrschender Einfluss), ob alle
Gesellschafter zum begünstigten Personenkreis gehören und ob eine Immobiliengesellschaft vorliegt,
sind Eingaben bzw. (für die Immobiliengesellschaft) die zwei Kriterien des Gesetzes; sie sind dort
mit „insbesondere“ nicht abschließend: ist keines erfüllt, entscheidet die Wertung `sonstigerSchwerpunkt` (Standard offen). (5) Das Grundstück gehört zum Gesellschaftsvermögen (Z 8) und
der Gesellschafterbestand vor dem 1. Juli 2025 ist nach § 18 Abs 2w unbeachtlich: beides ist Eingabe.

## Mutationstest

`tools/mutiere.py`, `-j 1`, 23. Dezember 2026, die bei der Review-Behebung geänderten Definitionen (`schuldner`): 16 gültige Mutanten, alle getötet.

## Nicht modelliert

* Rechtsvorgänge nach Umgründungssteuergesetz (§ 4 Abs 3 Z 2, Abs 4 und § 7 Abs 1 Z 2 lit c nennen
  sie, hier nur § 1 Abs 3), das Außerachtlassen von Umgründungen innerhalb einer Erwerbergruppe
  (Z 5), Genossenschaften (Z 9) und die gesonderte Beurteilung jedes Grundstücks (Z 8 Satz 1).
* Die Berechnung der beiden Anteile selbst: was keine betrieblichen Zwecke sind (§ 4 Abs 4 Z 1 Satz 2) und die anteilige Berücksichtigung
  gemischt genutzter Grundstücke (Schlussteil); die Anteile sind Eingaben, die das schon berücksichtigen.
* Die Wertermittlung: Grundstückswert (§ 6 Abs 4) und gemeiner Wert (§ 10 BewG 1955) sind Eingaben.
  Land- und forstwirtschaftliche Grundstücke, die Freigrenze des § 3 Abs 1 Z 1 lit a, Befreiungen
  des § 3, Selbstberechnung, Fälligkeit und Anzeigepflichten.
* Der Übergangsbestand: der Fünfjahreszeitraum der alten Personengesellschafts-Regel (§ 18 Abs 2w)
  und die Zurechnung von 2015 begründeten Treuhandanteilen.
* Die Mindestbemessung und die Gegenleistung bei einem Kauf von Anteilen (nach § 4 Abs 3 Z 2 und
  Abs 4 ist der Wert des Grundstückes bzw. der gemeine Wert maßgebend, nicht der Anteilspreis); das
  Stiftungseingangssteueräquivalent des § 7 Abs 2 bei Widmung von Anteilen an eine Privatstiftung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 1 Abs 3 bis 5, § 4 Abs 3 und 4, § 7 Abs 1 Z 2 lit c, § 9 Z 3 GrEStG (Share Deal, 75 Prozent seit 1. 7. 2025), VwGH Ra 2021/16/0082, Ro 2022/16/0023 | `schwelle_gesenkt`, `achtzig_prozent_loest_aus`, `stueckweise_innerhalb_sieben_jahre`, `kette_multipliziert`, `familienausnahme_nie_teurer`

/-! @nicht-modelliert 10004531/p4/abs4/z1/satz2: Was keine betrieblichen Zwecke sind, rechnet das Modell nicht nach; der Anteil ist Eingabe.
    @nicht-modelliert 10004531/p4/abs4/s1: Anteilige Berücksichtigung gemischt genutzter Grundstücke; der Anteil ist Eingabe. -/

namespace AustrianLawLean.GrEStG.Anteile

open AustrianLawLean.Grundlagen.Wertung

/-! ## Schwellen und Fristen -/

/-- § 1 Abs 3 Z 1 und 2 in der Fassung ab 1. Juli 2025: die Schwelle, in Promille (75 Prozent). -/
def schwelle : Nat := 750

/-- Fassung bis 30. Juni 2025: die Schwelle der Anteilsvereinigung (§ 1 Abs 3 Z 1 bis 4 alt) und des
    Gesellschafterwechsels (§ 1 Abs 2a alt), in Promille (95 Prozent). -/
def schwelleVor2025 : Nat := 950

/-- § 1 Abs 3 Z 1: sieben Jahre, in Monaten. -/
def zeitraumMonate : Nat := 84

/-! ## Z 1: Änderung des Gesellschafterbestandes -/

/-- Ein Übergang von Anteilen auf neue Gesellschafter (§ 1 Abs 3 Z 1). -/
structure Uebergang where
  /-- Monat des Übergangs (ganze Monate seit einem beliebigen Bezugspunkt). -/
  monat : Nat
  /-- Anteile am Gesellschaftsvermögen oder an der Gesellschaft in Promille, die auf neue
      Gesellschafter übergehen. -/
  promille : Nat
  /-- § 1 Abs 3 Z 3: Anteile an einer Kapitalgesellschaft, die an einer Wertpapierbörse gehandelt
      werden, sind außer Acht zu lassen. Standardwert `false`: der Übergang zählt. -/
  boerse : Bool := false
  deriving DecidableEq, Repr

/-- Summe der zählenden Übergänge im Fenster von `zeitraumMonate` Monaten ab `start` (beide Enden
    eingeschlossen; Z 1: „innerhalb von sieben Jahren“, Z 3: Börsenanteile ausgenommen). -/
def summeImFenster (us : List Uebergang) (start : Nat) : Nat :=
  (us.filter (fun u => !u.boerse && start ≤ u.monat && u.monat ≤ start + zeitraumMonate)).foldl
    (fun a u => a + u.promille) 0

/-- § 1 Abs 3 Z 6 (gilt für Z 1 und Z 2): Erreicht der Anteil `anteil` (Promille aller Anteile) die
    Schwelle von 75 Prozent, wenn eigene Anteile der Gesellschaft (`eigene`, Promille) außer Acht
    gelassen werden? Kreuzmultiplikation: `anteil / (1000 - eigene) ≥ 75 %`. -/
def erreicht (eigene anteil : Nat) : Bool := decide (750 * (1000 - eigene) ≤ anteil * 1000)

/-- § 1 Abs 3 Z 1 und Z 6: Gehört ein inländisches Grundstück zum Vermögen der Gesellschaft, löst ein
    Gesellschafterwechsel aus, wenn in irgendeinem Fenster von sieben Jahren (das mit einem zählenden
    Übergang beginnt) mindestens 75 Prozent der Anteile auf neue Gesellschafter übergehen; eigene
    Anteile der Gesellschaft (`eigene`, Promille) bleiben bei der Schwelle außer Acht. Bei
    `eigene ≥ 1000` gibt es keine maßgeblichen Anteile, die Antwort ist `false`. -/
def z1 (grundstueck : Bool) (eigene : Nat) (us : List Uebergang) : Bool :=
  grundstueck && decide (eigene < 1000) &&
    us.any (fun u => !u.boerse && erreicht eigene (summeImFenster us u.monat))

/-! ## Z 2: Anteilsvereinigung -/

/-- Summe einer Liste von Anteilen. -/
def summeAnteile (l : List Nat) : Nat := l.foldl (· + ·) 0

/-- § 1 Abs 3 Z 2 lit a und b: Die Anteile werden „in der Hand eines Erwerbers oder, sofern dies nicht
    gegeben ist, in der Hand einer Erwerbergruppe“ vereinigt. `erwerber` sind die Anteile
    (Promille), die nach dem Vorgang bei den einzelnen Erwerbern liegen, `gruppe` ist die Eingabe,
    ob diese Erwerber eine Erwerbergruppe nach Z 4 bilden. Bei `eigene ≥ 1000` gibt es keine
    maßgeblichen Anteile, die Antwort ist `false`. -/
def vereinigt (eigene : Nat) (erwerber : List Nat) (gruppe : Bool) : Bool :=
  decide (eigene < 1000) &&
    (erwerber.any (erreicht eigene) || (gruppe && erreicht eigene (summeAnteile erwerber)))

/-- § 1 Abs 3 Z 2: Gehört ein inländisches Grundstück zum Vermögen der Gesellschaft und werden
    mindestens 75 Prozent der Anteile in einer Hand (oder bei einer Erwerbergruppe) vereinigt. -/
def z2 (grundstueck : Bool) (eigene : Nat) (erwerber : List Nat) (gruppe : Bool) : Bool :=
  grundstueck && vereinigt eigene erwerber gruppe

/-- § 1 Abs 3 Z 2 Satz 2: Mittelbare Beteiligung. Die Beteiligungen auf den einzelnen Ebenen
    (Promille) werden multipliziert; das Ergebnis erreicht 75 Prozent genau dann, wenn
    `Produkt / 1000 ^ Ebenen ≥ 750 / 1000`. Exakt gerechnet, ohne Zwischenrundung. -/
def kette (ebenen : List Nat) : Bool :=
  decide (750 * 1000 ^ ebenen.length ≤ 1000 * ebenen.foldl (· * ·) 1)

/-- § 1 Abs 3 Z 7: Treuhändig gehaltene Anteile sind dem Treugeber zuzurechnen. Dem Halter werden
    zugerechnet: seine direkt gehaltenen Anteile ohne die, die er für andere treuhändig hält, und
    die Anteile, die für ihn als Treugeber ein Treuhänder hält (alle in Promille). -/
def zurechnung (direkt davonTreuhaendigFuerAndere beiTreuhaender : Nat) : Nat :=
  (direkt - davonTreuhaendigFuerAndere) + beiTreuhaender

/-! ## Tatbestand und Steuerschuldner -/

/-- Welcher Tatbestand des § 1 Abs 3 besteuert wird. `keiner` heißt nur: weder Z 1 noch Z 2 sind
    erfüllt; andere Tatbestände (etwa ein Kauf des Grundstücks selbst, § 1 Abs 1) bleiben offen. -/
inductive Tatbestand where
  /-- § 1 Abs 3 Z 1: Gesellschafterwechsel. -/
  | gesellschafterwechsel
  /-- § 1 Abs 3 Z 2: Anteilsvereinigung. -/
  | anteilsvereinigung
  /-- Weder Z 1 noch Z 2. -/
  | keiner
  deriving DecidableEq, Repr

/-- § 1 Abs 3 Z 2 Satz 1: Z 2 gilt nur, „soweit eine Besteuerung nach Z 1 nicht in Betracht kommt“. -/
def tatbestand (z1erfuellt z2erfuellt : Bool) : Tatbestand :=
  if z1erfuellt then .gesellschafterwechsel else if z2erfuellt then .anteilsvereinigung else .keiner

/-- Der Steuerschuldner nach § 9 Z 3. -/
inductive Schuldner where
  /-- § 9 Z 3 lit b: nur Z 1 erfüllt. -/
  | gesellschaft
  /-- § 9 Z 3 lit a: Z 2 (allein oder zusammen mit Z 1) erfüllt: derjenige, in dessen Hand die
      Anteile vereinigt werden. -/
  | erwerberDerVereinigung
  /-- Kein Vorgang nach § 1 Abs 3: § 9 Z 3 greift nicht. -/
  | keinVorgang
  deriving DecidableEq, Repr

/-- § 9 Z 3 nach dem Tag der Entstehung der Steuerschuld; `none`: vor dem 1. Juli 2025 (die damalige Fassung mit § 1 Abs 2a und 95 Prozent ist nicht
    gerechnet). Die Neufassung ab 1. Jänner 2026 (§ 18 Abs 2x Satz 2) knüpft als materielle Regel an die Entstehung an (`Uebergang.neu .schuldner2026`). -/
def schuldner (z1erfuellt z2erfuellt : Bool) (entstanden : AustrianLawLean.Grundlagen.Datum) : Option Schuldner :=
  if AustrianLawLean.Grundlagen.Datum.lt entstanden (Uebergang.stichtag .budgetbegleitgesetz2025) then none
  else some (
    if z1erfuellt && z2erfuellt then
      if Uebergang.neu .schuldner2026 ⟨none, some entstanden, none, none, none⟩ = some true then .erwerberDerVereinigung else .gesellschaft
    else if z2erfuellt then .erwerberDerVereinigung
    else if z1erfuellt then .gesellschaft
    else .keinVorgang)

/-! ## Bemessung und Steuersatz -/

/-- Die zwei Kriterien der Immobiliengesellschaft (§ 4 Abs 4 Satz 4). Beide Anteile gelten für
    nicht betrieblich genutzte Grundstücke (Veräußerung, Vermietung und Verwaltung sind keine
    betrieblichen Zwecke); gemischt genutzte Grundstücke sind bereits anteilig eingerechnet. -/
structure Gesellschaft where
  /-- Anteil des Vermögens, der aus nicht betrieblich genutzten Grundstücken besteht (Promille). -/
  vermoegenGrundstuecke : Nat
  /-- Anteil der Einkünfte aus Veräußerung, Vermietung oder Verwaltung von Grundstücken (Promille). -/
  einkuenfteGrundstuecke : Nat
  /-- § 4 Abs 4 Satz 3: liegt der Schwerpunkt aus anderen Umständen bei Veräußerung, Vermietung oder Verwaltung von Grundstücken? Nur
      entscheidend, wenn keines der beiden Kriterien erfüllt ist. -/
  sonstigerSchwerpunkt : Wertung := .offen
  deriving DecidableEq, Repr

/-- § 4 Abs 4 Satz 3 und 4: liegt eine Immobiliengesellschaft vor? Ja, wenn eines der beiden Kriterien erfüllt ist („überwiegend“, also mehr
    als die Hälfte); sonst entscheidet der übrige Schwerpunkt, denn die Kriterien gelten nur „insbesondere“.
    @key 10004531/p4/abs4/satz3, 10004531/p4/abs4/satz4, 10004531/p4/abs4/z1/satz1, 10004531/p4/abs4/z2 -/
def immobiliengesellschaft (g : Gesellschaft) : Wertung :=
  if decide (500 < g.vermoegenGrundstuecke) || decide (500 < g.einkuenfteGrundstuecke) then .ja else g.sonstigerSchwerpunkt

/-- Ein Vorgang nach § 1 Abs 3 mit den für die Steuer nötigen Werten (Cent). -/
structure Vorgang where
  /-- Grundstückswert nach § 6 Abs 1 Z 2 (aller vom Vorgang umfassten Grundstücke). -/
  grundstueckswert : Nat
  /-- Gemeiner Wert nach § 10 BewG 1955 (für § 4 Abs 4). -/
  gemeinerWert : Nat
  /-- Die Gesellschaft. -/
  gesellschaft : Gesellschaft
  /-- § 4 Abs 4 Satz 2: Alle vor und nach dem Vorgang unmittelbar beteiligten Gesellschafter gehören
      dem Personenkreis des § 26a Abs 1 Z 1 GGG an. -/
  alleAngehoerige : Bool
  deriving DecidableEq, Repr

/-- § 4 Abs 4 Satz 1 und 2: Wird vom gemeinen Wert besteuert? Bei einer Immobiliengesellschaft, außer
    wenn alle Gesellschafter dem begünstigten Personenkreis angehören. -/
def vomGemeinenWert (v : Vorgang) : Wertung :=
  if v.alleAngehoerige then .nein else immobiliengesellschaft v.gesellschaft

/-- § 4 Abs 3 Z 2 und Abs 4: Bemessungsgrundlage, der Grundstückswert oder der gemeine Wert; `none`: offen.
    @key 10004531/p4/abs3/z2, 10004531/p4/abs4/satz1 -/
def bemessung (v : Vorgang) : Option Nat :=
  match vomGemeinenWert v with
  | .ja => some v.gemeinerWert
  | .nein => some v.grundstueckswert
  | .offen => none

/-- § 7 Abs 1 Z 2 lit c: Steuersatz in Promille, 35 (3,5 Prozent) bei einer Immobiliengesellschaft,
    deren Steuer vom gemeinen Wert zu berechnen ist, sonst 5 (0,5 Prozent); `none`: offen.
    @key 10004531/p7/abs1/z2/litc/satz1 -/
def satzPromille (v : Vorgang) : Option Nat :=
  match vomGemeinenWert v with
  | .ja => some 35
  | .nein => some 5
  | .offen => none

/-- Die Grunderwerbsteuer (Cent) für einen Vorgang nach § 1 Abs 3 (der Tatbestand wird vorausgesetzt), Fassung ab 1. Juli 2025: Bemessungsgrundlage
    mal Satz, einmal gerundet. `steuerschuld`: Tag ihrer Entstehung. `none`: davor, oder die Immobiliengesellschaft ist offen. -/
def steuer (v : Vorgang) (steuerschuld : AustrianLawLean.Grundlagen.Datum) : Option Nat :=
  if AustrianLawLean.Grundlagen.Datum.lt steuerschuld (Uebergang.stichtag .budgetbegleitgesetz2025) then none
  else (bemessung v).bind fun b => (satzPromille v).map fun s => AustrianLawLean.GrEStG.Steuer.runden (b * s)

/-- § 1 Abs 5 Satz 2: Verwirklicht derselbe Erwerber (dieselbe Erwerbergruppe) nacheinander mehrere
    Vorgänge, wird nur der Teil der Bemessungsgrundlage des späteren Vorgangs besteuert, der die
    Bemessungsgrundlage des früheren übersteigt (Cent). -/
def nachtrag (frueher spaeter : Nat) : Nat := spaeter - frueher

/-! ## Sätze -/

/-- Befund (Fassungsvergleich, nur die Schwelle): Wer nach der Fassung bis 30. Juni 2025 mindestens
    95 Prozent erreicht, erreicht auch die geltende Schwelle von 75 Prozent, nicht umgekehrt; 80
    Prozent genügen erst seit 1. Juli 2025. Nicht bewiesen ist, dass jeder frühere Vorgang auch heute
    einer wäre (andere Gruppenbegriffe, Fristen von fünf statt sieben Jahren). -/
theorem schwelle_gesenkt :
    (∀ a : Nat, schwelleVor2025 ≤ a → schwelle ≤ a) ∧
    erreicht 0 800 = true ∧ decide (schwelleVor2025 ≤ 800) = false := by
  refine ⟨?_, by decide, by decide⟩
  intro a h
  simp only [schwelleVor2025, schwelle] at *
  omega

/-- Grenze: Genau 75 Prozent genügen („mindestens“), 74,9 Prozent nicht. -/
theorem schwelle_grenze : erreicht 0 750 = true ∧ erreicht 0 749 = false := by decide

/-- Befund (Beispiel zur Frage): Wer 80 Prozent der Anteile an einer GmbH erwirbt, zu deren Vermögen
    ein Zinshaus gehört, erfüllt Z 2; auch 100 Prozent; mit 70 Prozent ist es nicht erfüllt. Gehört
    das Grundstück nicht zum Gesellschaftsvermögen, ist es nicht erfüllt. -/
theorem achtzig_prozent_loest_aus :
    z2 true 0 [800] false = true ∧ z2 true 0 [1000] false = true ∧
    z2 true 0 [700] false = false ∧ z2 false 0 [800] false = false := by
  decide

/-- Befund (Erwerbergruppe, Z 4): Zwei Erwerber mit je 50 Prozent erreichen die Schwelle nur als
    Erwerbergruppe; bilden sie keine, ist Z 2 nicht erfüllt. Eine Gruppe macht die Vereinigung nie
    schwerer. -/
theorem erwerbergruppe :
    vereinigt 0 [500, 500] true = true ∧ vereinigt 0 [500, 500] false = false ∧
    (∀ (eigene : Nat) (e : List Nat), vereinigt eigene e false = true →
      vereinigt eigene e true = true) := by
  refine ⟨by decide, by decide, ?_⟩
  intro eigene e h
  simp only [vereinigt, Bool.and_eq_true, Bool.or_eq_true] at h ⊢
  rcases h with ⟨h1, h2 | h2⟩
  · exact ⟨h1, Or.inl h2⟩
  · simp at h2

/-- Befund (Z 6): Eigene Anteile der Gesellschaft erleichtern das Erreichen der Schwelle. Hält die
    Gesellschaft 10 Prozent eigene Anteile, genügen 67,5 Prozent der Gesamtzahl (75 Prozent von 90);
    ohne eigene Anteile nicht. -/
theorem eigene_anteile_erleichtern :
    (∀ e e' a : Nat, e ≤ e' → erreicht e a = true → erreicht e' a = true) ∧
    erreicht 100 675 = true ∧ erreicht 0 675 = false := by
  refine ⟨?_, by decide, by decide⟩
  intro e e' a h1 h2
  simp only [erreicht, decide_eq_true_eq] at h2 ⊢
  omega

/-- Befund (Z 1, über sieben Jahre): 40 und 40 Prozent der Anteile gehen binnen 84 Monaten auf neue
    Gesellschafter über: Z 1 ist erfüllt. Liegt der zweite Übergang 85 Monate nach dem ersten, nicht.
    Börsengehandelte Anteile zählen nicht mit, ein einzelner Übergang von 70 Prozent genügt nicht. -/
theorem stueckweise_innerhalb_sieben_jahre :
    z1 true 0 [⟨0, 400, false⟩, ⟨60, 400, false⟩] = true ∧
    z1 true 0 [⟨0, 400, false⟩, ⟨84, 400, false⟩] = true ∧
    z1 true 0 [⟨0, 400, false⟩, ⟨85, 400, false⟩] = false ∧
    z1 true 0 [⟨0, 400, true⟩, ⟨60, 400, false⟩] = false ∧
    z1 true 0 [⟨0, 700, false⟩] = false ∧
    z1 false 0 [⟨0, 1000, false⟩] = false := by
  decide

/-- Befund (Z 6 gilt auch für Z 1): Hält die Gesellschaft 10 Prozent eigene Anteile, genügen 35 und
    32,5 Prozent (zusammen 67,5 Prozent, 75 Prozent von 90) für Z 1; ohne eigene Anteile nicht. Das
    stimmt mit `erreicht` für Z 2 überein. Bei 100 Prozent eigenen Anteilen gibt es keinen Vorgang. -/
theorem z1_eigene_anteile :
    z1 true 100 [⟨0, 350, false⟩, ⟨12, 325, false⟩] = true ∧
    z1 true 0 [⟨0, 350, false⟩, ⟨12, 325, false⟩] = false ∧
    erreicht 100 675 = true ∧
    z1 true 1000 [⟨0, 1000, false⟩] = false ∧
    (∀ (e e' : Nat) (us : List Uebergang), e ≤ e' → e' < 1000 → z1 true e us = true →
      z1 true e' us = true) := by
  refine ⟨by decide, by decide, by decide, by decide, ?_⟩
  intro e e' us h1 h2 h
  simp only [z1, Bool.and_eq_true, decide_eq_true_eq, List.any_eq_true] at h ⊢
  obtain ⟨⟨hg, _⟩, u, hu, hh⟩ := h
  refine ⟨⟨hg, h2⟩, u, hu, ?_⟩
  revert hh
  simp only [erreicht, decide_eq_true_eq]
  intro hh
  exact ⟨hh.1, by omega⟩

/-- Befund (mittelbare Beteiligung, Z 2 Satz 2): 90 mal 90 Prozent sind 81 Prozent und genügen,
    80 mal 90 Prozent sind 72 Prozent und genügen nicht; bei einer Ebene gilt die Schwelle selbst. -/
theorem kette_multipliziert :
    kette [900, 900] = true ∧ kette [800, 900] = false ∧
    kette [750] = true ∧ kette [749] = false ∧
    kette [866, 866] = false ∧ kette [867, 867] = true := by
  decide

/-- Befund (Treuhand, Z 7): Wer 80 Prozent für einen Treugeber hält, dem werden sie nicht
    zugerechnet; der Treugeber mit 80 Prozent bei einem Treuhänder erreicht die Schwelle. -/
theorem treuhand_zurechnung :
    zurechnung 800 800 0 = 0 ∧ zurechnung 0 0 800 = 800 ∧
    erreicht 0 (zurechnung 0 0 800) = true ∧ erreicht 0 (zurechnung 800 800 0) = false := by
  decide

/-- Vorrang: Ist Z 1 erfüllt, wird nach Z 1 besteuert, auch wenn Z 2 erfüllt ist; nach Z 2 nur, wenn
    Z 1 nicht in Betracht kommt. -/
theorem z1_geht_vor (b : Bool) :
    tatbestand true b = .gesellschafterwechsel ∧
    tatbestand false true = .anteilsvereinigung ∧ tatbestand false false = .keiner := by
  cases b <;> decide

/-- Befund (§ 9 Z 3 lit b): Erfüllt der Vorgang nur Z 1, schuldet die Gesellschaft. -/
theorem schuldner_z1_nur_gesellschaft :
    schuldner true false ⟨2026, 1, 1⟩ = some .gesellschaft ∧ schuldner true false ⟨2025, 7, 1⟩ = some .gesellschaft := by decide

/-- Befund (§ 9 Z 3 lit a): Ab 2026 schuldet bei Z 2 (allein oder mit Z 1) der Erwerber, in dessen Hand die Anteile vereinigt werden; ist nichts
    erfüllt, gibt es keinen Schuldner nach § 9 Z 3. -/
theorem schuldner_z2_erwerber :
    schuldner false true ⟨2026, 1, 1⟩ = some .erwerberDerVereinigung ∧
    schuldner true true ⟨2026, 1, 1⟩ = some .erwerberDerVereinigung ∧ schuldner false false ⟨2026, 1, 1⟩ = some .keinVorgang := by
  decide

/-- Befund (Grenztage 30. Juni / 1. Juli und 31. Dezember 2025 / 1. Jänner 2026): Erfüllt der Vorgang Z 1 und Z 2, schuldete bis Ende 2025 die
    Gesellschaft; nur Z 2 schon damals die vereinigende Person; davor kein Ergebnis. -/
theorem schuldner_vor_2026 :
    schuldner true true ⟨2025, 12, 31⟩ = some .gesellschaft ∧ schuldner true true ⟨2025, 7, 1⟩ = some .gesellschaft ∧
    schuldner false true ⟨2025, 12, 31⟩ = some .erwerberDerVereinigung ∧ schuldner true true ⟨2025, 6, 30⟩ = none := by
  decide

/-- Befund (§ 4 Abs 4 Satz 2 mit § 7 Abs 1 Z 2 lit c): Gehören alle Gesellschafter vor und nach dem
    Vorgang dem begünstigten Personenkreis an, ist die Steuer bei einer Immobiliengesellschaft nie
    höher als ohne diese Ausnahme, sofern der gemeine Wert den Grundstückswert nicht unterschreitet.
    Ohne diese Annahme wäre das nicht gesichert, denn der gemeine Wert kann kleiner sein. -/
theorem familienausnahme_nie_teurer (v : Vorgang) (d : AustrianLawLean.Grundlagen.Datum) (h : v.grundstueckswert ≤ v.gemeinerWert)
    (x y : Nat) (hx : steuer { v with alleAngehoerige := true } d = some x) (hy : steuer { v with alleAngehoerige := false } d = some y) :
    x ≤ y := by
  unfold steuer at hx hy
  split at hx
  · simp at hx
  rename_i hd
  rw [ite_eq_right hd] at hy
  cases hg : immobiliengesellschaft v.gesellschaft <;>
    simp [bemessung, satzPromille, vomGemeinenWert, hg, AustrianLawLean.GrEStG.Steuer.runden,
      AustrianLawLean.EStG.Abzugsteuer.rundeKaufm] at hx hy <;> omega

/-- Familie und Immobiliengesellschaft: Mit der Ausnahme steuert genau 0,5 Prozent des
    Grundstückswerts, ohne sie 3,5 Prozent des gemeinen Werts. -/
theorem familienausnahme_saetze (v : Vorgang) (hi : immobiliengesellschaft v.gesellschaft = .ja) :
    steuer { v with alleAngehoerige := true } ⟨2026, 3, 1⟩ = some (AustrianLawLean.GrEStG.Steuer.runden (v.grundstueckswert * 5)) ∧
    steuer { v with alleAngehoerige := false } ⟨2026, 3, 1⟩ = some (AustrianLawLean.GrEStG.Steuer.runden (v.gemeinerWert * 35)) := by
  have hd : AustrianLawLean.Grundlagen.Datum.lt ⟨2026, 3, 1⟩ (Uebergang.stichtag .budgetbegleitgesetz2025) = false := by decide
  simp [steuer, hd, bemessung, satzPromille, vomGemeinenWert, hi]

/-- Befund (§ 1 Abs 5 Satz 2): Der spätere Vorgang derselben Erwerber wird nur insoweit besteuert,
    als seine Bemessungsgrundlage die frühere übersteigt; nie mehr als der spätere Betrag. -/
theorem nachtrag_hoechstens_spaeter (a b : Nat) : nachtrag a b ≤ b ∧ (b ≤ a → nachtrag a b = 0) := by
  simp only [nachtrag]
  omega

/-- Nicht-Leerheit der Steuer: Ein Zinshaus mit Grundstückswert 800 000 Euro und gemeinem Wert
    1 000 000 Euro in einer Gesellschaft, die nur vermietet. Fremde Erwerber: 3,5 Prozent vom gemeinen
    Wert, 35 000 Euro. Alle Gesellschafter im begünstigten Personenkreis: 0,5 Prozent vom
    Grundstückswert, 4 000 Euro. Ist die Gesellschaft keine Immobiliengesellschaft (Vermögen
    überwiegend betrieblich genutzt), 0,5 Prozent vom Grundstückswert auch bei Fremden. -/
theorem beispiel_zinshaus :
    let g : Gesellschaft := ⟨1000, 1000, .offen⟩
    let v : Vorgang := ⟨80000000, 100000000, g, false⟩
    let t : AustrianLawLean.Grundlagen.Datum := ⟨2026, 3, 1⟩
    immobiliengesellschaft g = .ja ∧
    steuer v t = some 3500000 ∧ steuer { v with alleAngehoerige := true } t = some 400000 ∧
    steuer { v with gesellschaft := ⟨200, 300, .nein⟩ } t = some 400000 ∧
    immobiliengesellschaft ⟨200, 300, .nein⟩ = .nein ∧ immobiliengesellschaft ⟨200, 300, .ja⟩ = .ja ∧
    immobiliengesellschaft ⟨501, 0, .nein⟩ = .ja ∧ immobiliengesellschaft ⟨500, 501, .nein⟩ = .ja ∧
    immobiliengesellschaft ⟨500, 500, .nein⟩ = .nein ∧
    steuer { v with gesellschaft := ⟨200, 300, .offen⟩ } t = none ∧
    steuer { v with gesellschaft := ⟨200, 300, .offen⟩, alleAngehoerige := true } t = some 400000 ∧
    steuer v ⟨2025, 6, 30⟩ = none ∧ steuer v ⟨2025, 7, 1⟩ = some 3500000 := by
  decide

end AustrianLawLean.GrEStG.Anteile

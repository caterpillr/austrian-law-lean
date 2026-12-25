import AustrianLawLean.ABGB.Geschaeftsfaehigkeit
import AustrianLawLean.Grundlagen.Uhrzeit

/-!
# Arbeit von Kindern und Jugendlichen (§§ 2, 3, 4, 5, 5a, 17 KJBG 1987)

Fassung: RIS, geltende Fassung am 3. Dezember 2026. § 2: NOR40044558, § 3: NOR12113234,
§ 4: NOR12103092, § 5: NOR12103093, § 5a: NOR40122532. § 17: NOR40044560 (geltende Fassung am 25. Dezember 2026).

§ 2 Abs 1 und 1a KJBG 1987: „(1) Kinder im Sinne dieses Bundesgesetzes sind Minderjährige
1. bis zur Vollendung des 15. Lebensjahres oder
2. bis zur späteren Beendigung der Schulpflicht.
(1a) Für Minderjährige (Abs. 1 Z 1), die die Schulpflicht vollendet haben und 1. in einem
Lehrverhältnis oder 2. im Rahmen eines Ferialpraktikums […] oder 3. im Rahmen eines Pflichtpraktikums
[…] oder 4. im Rahmen eines Ausbildungsverhältnisses […] beschäftigt werden, gelten die Bestimmungen der
Abschnitte 3 bis 5 für Jugendliche.“

§ 3 KJBG 1987: „Jugendliche im Sinne dieses Bundesgesetzes sind Personen bis zur Vollendung des
18. Lebensjahres, die nicht als Kinder im Sinne des § 2 Abs. 1 gelten.“

§ 4 KJBG 1987: „(1) Als Kinderarbeit im Sinne dieses Bundesgesetzes gilt die Beschäftigung von Kindern
mit Arbeiten jeder Art. (2) Als Kinderarbeit gilt nicht die Beschäftigung von Kindern, die
ausschließlich zu Zwecken des Unterrichts oder der Erziehung erfolgt, und die Beschäftigung eigener
Kinder mit leichten Leistungen von geringer Dauer im Haushalt.“

§ 5 KJBG 1987: „Kinder dürfen, soweit in diesem Bundesgesetz nicht anderes bestimmt ist, zu Arbeiten
irgendwelcher Art nicht herangezogen werden.“

§ 5a Abs 1, 3 Z 3, 4 und 5 KJBG 1987 (Auszug): „(1) Kinder, die das 13. Lebensjahr vollendet haben,
dürfen außerhalb der für den Schulbesuch vorgesehenen Stunden beschäftigt werden [in Familienbetrieben,
im Privathaushalt oder mit Botengängen/Handreichungen/Sammeln außerhalb gewerblicher Betriebe und ohne
Dienstverhältnis], sofern es sich hiebei um leichte und vereinzelte Arbeiten handelt […].
(3) […] 3. sowohl an Schultagen wie an schulfreien Tagen nicht mehr als zwei Stunden in Anspruch
genommen sind, wobei die Gesamtzahl der dem Schulunterricht und den leichten Arbeiten gewidmeten
Stunden keinesfalls mehr als sieben betragen darf […].
(4) Die Beschäftigung von Kindern mit vereinzelten leichten Arbeiten im Sinne des Abs. 1 ist verboten
1. an Sonntagen und gesetzlichen Feiertagen, 2. in der Zeit zwischen 20 Uhr und acht Uhr […].
(5) Die Beschäftigung eines Kindes mit Arbeiten nach Abs. 1 ist nur mit Zustimmung des gesetzlichen
Vertreters des Kindes zulässig […].“

§ 17 Abs 1 und 2 KJBG 1987: „(1) Jugendliche dürfen in der Nachtzeit von 20 bis sechs Uhr nicht beschäftigt werden. (2) Im
Gastgewerbe dürfen Jugendliche über 16 Jahre bis 23 Uhr beschäftigt werden.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Befunde

* **Nachtruhe (`nachtruhe_gdw`):** Unter 18 darf in der Regel von 20 bis 6 Uhr nicht gearbeitet werden, im Gastgewerbe ab 16 erst
  ab 23 Uhr.

* **Die Altersgrenze 15 allein genügt nicht:** Wer 15 ist, aber die allgemeine Schulpflicht noch nicht
  beendet hat, gilt nach § 2 Abs 1 Z 2 trotzdem als **Kind** (`fuenfzehn_mit_schulpflicht_ist_kind`).
* **Und umgekehrt unter 15:** Wer noch nicht 15 ist, aber die Schulpflicht schon vollendet hat und in
  einem Lehr- oder Praktikumsverhältnis steht, wird nach § 2 Abs 1a arbeitsrechtlich wie ein
  **Jugendlicher** behandelt (`unter_15_mit_lehre_wie_jugendlicher`).
* Zwischen Zivilrecht (§ 171 ABGB: selbständiger Dienstvertrag ab 14) und Arbeitsrecht (KJBG: Kind bis
  15 oder Ende der Schulpflicht) klafft eine Lücke: Ein 14-Jähriger in der Schulpflicht wäre nach § 171
  ABGB zivilrechtlich fähig zum Dienstvertrag, aber § 5 KJBG verbietet die Beschäftigung!
* Die Ausnahme des § 5a (leichte, vereinzelte Arbeiten) gilt erst ab **13 Jahren**
  (`unter_13_keine_ausnahme_5a`), höchstens 2 Stunden am Tag (zusammen mit Schule höchstens 7 Stunden),
  nicht an Sonn- und Feiertagen und nicht zwischen 20 und 8 Uhr (`nachtarbeit_5a_verboten`).
* Die Statusgruppen Kind, Jugendlicher und Volljähriger sind lückenlos und schließen einander aus
  (`status_ab_18_volljaehrig`).

## Nicht modelliert

* Kulturelle und sportliche Veranstaltungen (§ 6 KJBG, behördliche Bewilligung).
* Gesundheitliche Gefährdung, Unfallgefahren, Gewichtsgrenze (ein Fünftel des Körpergewichts in § 5a
  Abs 2) und die einstündige arbeitsfreie Pause nach dem Unterricht (§ 5a Abs 3 Z 3 Halbsatz 2):
  Wertungen bzw. Detailbedingungen, im Parameter `leichteVereinzelteArbeitOhneGefaehrdung` gebündelt.
* Die Schutzbestimmungen der Abschnitte 3 bis 5 für Jugendliche (Arbeitszeit, Urlaub); von der Nachtruhe nur § 17 Abs 1 und 2.
  Die weiteren Ausnahmen des § 17 (mehrschichtige Betriebe, Aufführungen, Bäckerlehrlinge, Pflegeausbildung, Untersuchung nach Abs 7)
  fehlen.
* Die Fiktion der Zustimmung des gesetzlichen Vertreters (§ 5a Abs 5 Satz 2).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 2, 3, 4, 5, 5a, 17 KJBG 1987 | `nachtruhe_gdw`, `fuenfzehn_mit_schulpflicht_ist_kind`, `unter_15_mit_lehre_wie_jugendlicher`, `unter_13_keine_ausnahme_5a`, `nachtarbeit_5a_verboten`

namespace AustrianLawLean.KJBG.Altersgrenzen

open ABGB.Geschaeftsfaehigkeit Grundlagen

/-- Einordnung einer Person nach §§ 2 und 3 KJBG 1987. -/
inductive Status
  /-- § 2 Abs 1: minderjährig, unter 15 oder noch in der Schulpflicht. -/
  | kind
  /-- § 3: minderjährig, mindestens 15 und Schulpflicht beendet. -/
  | jugendlicher
  /-- Volljährig (§ 21 Abs 2 ABGB): vom KJBG nicht mehr erfasst. -/
  | volljaehrig
  deriving DecidableEq, Repr

/-- Status nach §§ 2 Abs 1 und 3 KJBG. -/
def status (alter : Nat) (schulpflichtBeendet : Bool) : Status :=
  if !minderjaehrig alter then .volljaehrig
  else if alter < 15 || !schulpflichtBeendet then .kind
  else .jugendlicher

/-- Gilt für diese Person das Jugendbeschäftigungsrecht (Abschnitte 3–5 KJBG) statt des
    Kinderarbeitsverbots — entweder weil sie Jugendlicher ist (§ 3) oder über § 2 Abs 1a (Schulpflicht
    beendet und Lehr- oder Praktikumsverhältnis)? -/
def giltAlsJugendlicher (alter : Nat) (schulpflichtBeendet lehrOderPraktikum : Bool) : Bool :=
  match status alter schulpflichtBeendet with
  | .jugendlicher => true
  | .kind => schulpflichtBeendet && lehrOderPraktikum
  | .volljaehrig => false

/-- Angaben zu einer Beschäftigung eines Kindes nach §§ 4, 5, 5a KJBG. -/
structure Beschaeftigung where
  alter : Nat
  /-- § 4 Abs 2: ausschließlich zu Unterrichts- oder Erziehungszwecken oder eigenes Kind mit leichten
      Leistungen von geringer Dauer im Haushalt (gilt gar nicht als Kinderarbeit). -/
  keineKinderarbeitNach4Abs2 : Bool
  /-- § 5a Abs 1–3: zulässiger Bereich, leichte vereinzelte Arbeit außerhalb der Schulzeit, keine
      Gefährdung, nicht gewerblich / kein Dienstverhältnis bei Z 3. -/
  leichteVereinzelteArbeitOhneGefaehrdung : Bool
  /-- Arbeitsstunden an diesem Tag (§ 5a Abs 3 Z 3: höchstens 2). -/
  arbeitsstunden : Nat
  /-- Schulstunden an diesem Tag (§ 5a Abs 3 Z 3: Schule + Arbeit höchstens 7). -/
  schulstunden : Nat
  /-- § 5a Abs 4 Z 1: Sonntag oder gesetzlicher Feiertag. -/
  sonnOderFeiertag : Bool
  /-- Uhrzeit der Beschäftigung (einschließlich Wegzeit, § 5a Abs 4 Z 2: nicht zwischen 20 und 8 Uhr). -/
  uhrzeit : Uhrzeit
  /-- § 5a Abs 5: Zustimmung des gesetzlichen Vertreters. -/
  zustimmungVertreter : Bool
  deriving DecidableEq, Repr

/-- Das Nachtarbeitsverbot des § 5a Abs 4 Z 2: zwischen 20:00 und 8:00 Uhr. -/
def inVerbotenerNachtzeit (u : Uhrzeit) : Bool :=
  Uhrzeit.zwischen (Uhrzeit.um 20 0) (Uhrzeit.um 8 0) u

/-- Ist die Beschäftigung eines Kindes nach §§ 4, 5, 5a KJBG zulässig? -/
def Beschaeftigung.zulaessig (b : Beschaeftigung) : Bool :=
  b.keineKinderarbeitNach4Abs2 ||
    (13 ≤ b.alter &&
      b.leichteVereinzelteArbeitOhneGefaehrdung &&
      b.arbeitsstunden ≤ 2 &&
      b.schulstunden + b.arbeitsstunden ≤ 7 &&
      !b.sonnOderFeiertag &&
      !inVerbotenerNachtzeit b.uhrzeit &&
      b.zustimmungVertreter)

/-- § 2 Abs 1 Z 2: Wer 15 ist, aber die Schulpflicht noch nicht beendet hat, ist noch Kind. -/
theorem fuenfzehn_mit_schulpflicht_ist_kind : status 15 false = .kind := by
  decide

/-- § 2 Abs 1a: Ein 14-Jähriger mit vollendeter Schulpflicht in einer Lehre wird wie ein Jugendlicher
    behandelt, obwohl er nach § 2 Abs 1 Z 1 noch Kind ist. -/
theorem unter_15_mit_lehre_wie_jugendlicher :
    status 14 true = .kind ∧ giltAlsJugendlicher 14 true true = true := by
  decide

/-- Ab 18 gilt niemand mehr als Kind oder Jugendlicher im Sinn des KJBG. -/
theorem status_ab_18_volljaehrig (alter : Nat) (s : Bool) (h : 18 ≤ alter) :
    status alter s = .volljaehrig := by
  have hm : minderjaehrig alter = false := by simp [minderjaehrig]; omega
  simp [status, hm]

/-- Unter 13 greift § 5a nicht: Jede echte Kinderarbeit (außerhalb § 4 Abs 2) ist verboten. -/
theorem unter_13_keine_ausnahme_5a (b : Beschaeftigung) (h13 : b.alter < 13)
    (h4 : b.keineKinderarbeitNach4Abs2 = false) : b.zulaessig = false := by
  have : ¬ 13 ≤ b.alter := by omega
  simp [Beschaeftigung.zulaessig, h4, this]

/-- Zwischen 20:00 und 8:00 Uhr ist Kinderarbeit nach § 5a immer verboten (§ 5a Abs 4 Z 2). -/
theorem nachtarbeit_5a_verboten (b : Beschaeftigung) (h4 : b.keineKinderarbeitNach4Abs2 = false)
    (hn : inVerbotenerNachtzeit b.uhrzeit = true) : b.zulaessig = false := by
  simp [Beschaeftigung.zulaessig, h4, hn]

/-- Nicht-Leerheit: Ein 13-Jähriger darf nachmittags (15:00 Uhr) 1 Stunde bei 5 Schulstunden mit
    Zustimmung der Eltern eine leichte vereinzelte Arbeit verrichten; um 20:30 Uhr ist es verboten. -/
theorem beispiele_5a :
    Beschaeftigung.zulaessig ⟨13, false, true, 1, 5, false, Uhrzeit.um 15 0, true⟩ = true ∧
    Beschaeftigung.zulaessig ⟨13, false, true, 1, 5, false, Uhrzeit.um 20 30, true⟩ = false := by
  decide

/-- § 17 Abs 1 und 2: Ist die Beschäftigung eines Jugendlichen um diese Uhrzeit verboten (Nachtruhe)? Lesart: ab Beginn der
genannten Stunde bis ausschließlich 6 Uhr; „über 16 Jahre“ als vollendetes 16. Lebensjahr. `false` ab 18 heißt nur: § 17 greift nicht. -/
def nachtruheVerletzt (alter : Nat) (gastgewerbe : Bool) (u : Uhrzeit) : Bool :=
  decide (alter < 18) &&
    (decide ((if gastgewerbe && decide (16 ≤ alter) then 23 else 20) * 60 ≤ u.minute) || decide (u.minute < 6 * 60))

/-- Die Nachtruhe genau: unter 18, und nach Beginn (20 Uhr, im Gastgewerbe ab 16 erst 23 Uhr) oder vor 6 Uhr. -/
theorem nachtruhe_gdw (n : Nat) (g : Bool) (u : Uhrzeit) :
    nachtruheVerletzt n g u = true ↔
      n < 18 ∧ ((if g = true ∧ 16 ≤ n then 23 * 60 else 20 * 60) ≤ u.minute ∨ u.minute < 360) := by
  cases g <;> by_cases h : 16 ≤ n <;> simp [nachtruheVerletzt, h]

end AustrianLawLean.KJBG.Altersgrenzen

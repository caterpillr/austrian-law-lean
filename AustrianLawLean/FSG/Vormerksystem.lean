import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Vormerksystem (§§ 30a, 30b FSG; § 7 Abs 3 Z 14 und 15 FSG)

Fassung: RIS, geltende Fassung am 22. Dezember 2026. FSG (Gesetzesnummer `10012723`): § 30a (`NOR40277414`),
§ 30b (`NOR40277351`), § 7 (`NOR40236370`), § 4 (`NOR40277333`), § 41 (`NOR40277419`), § 43 (`NOR40277420`).

Fassung: ABGB (Gesetzesnummer `10001622`): § 902 (`NOR12018626`).

Fassung: AVG (Gesetzesnummer `10005768`): § 32 (`NOR12063019`).

Zitate:
* **§ 30a Abs 1 Satz 1 FSG:** „Hat ein Kraftfahrzeuglenker eines der in Abs. 2 angeführten Delikte
  begangen, so ist unabhängig von einer verhängten Verwaltungsstrafe, einer etwaigen Entziehung der
  Lenkberechtigung oder sonstiger angeordneter Maßnahmen eine Vormerkung im Führerscheinregister
  einzutragen.“
* **§ 30a Abs 2 FSG** (Auszug der Liste, wörtlich): „1. Übertretungen des § 14 Abs. 8; 2.
  Übertretungen des § 20 Abs. 4; […] 4. Übertretungen des § 9 Abs. 2 oder § 38 Abs. 4 dritter Satz
  StVO, wenn Fußgänger, die Schutzwege vorschriftsmäßig benützen, gefährdet werden; 5. Übertretungen
  des § 18 Abs. 1 StVO, sofern die Übertretung mit technischen Messgeräten festgestellt wurde und der
  zeitliche Sicherheitsabstand 0,2 Sekunden oder mehr aber weniger als 0,4 Sekunden betragen hat;
  6. Übertretungen des § 19 Abs. 7 i.V.m. Abs. 4 StVO, wenn der Vorrangverletzung die Nichtbeachtung
  eines Vorschriftszeichens gem. § 52 lit. c Z 24 StVO zu Grunde liegt und dadurch die Lenker anderer
  Fahrzeuge zu unvermitteltem Bremsen oder zum Ablenken ihrer Fahrzeuge genötigt werden; 7.
  Übertretungen des § 38 Abs. 5 StVO, wenn dadurch Lenker von Fahrzeugen, für die gem. § 38 Abs. 4
  StVO auf Grund grünen Lichts „freie Fahrt“ gilt, zu unvermitteltem Bremsen oder zum Ablenken ihrer
  Fahrzeuge genötigt werden; […]“ (weiter Z 8 bis 13: Pannenstreifen und Rettungsgasse, Tunnel,
  Gefahrgut, Eisenbahnkreuzungen, technischer Zustand und Ladung, Kindersicherung).
* **§ 30a Abs 3 FSG:** „Werden zwei oder mehrere der in Abs. 2 angeführten Delikte in Tateinheit
  begangen, so zählt die Eintragung in das Führerscheinregister als eine Vormerkung.“
* **§ 30a Abs 4 Satz 1 und 2 FSG:** „Die in den § 7 Abs. 3 Z 14 oder 15, § 25 Abs. 3 zweiter Satz
  oder § 30b genannten Rechtsfolgen treten nur dann ein, wenn die die jeweiligen Rechtsfolgen
  auslösenden Delikte innerhalb von zwei Jahren begangen wurden. Wurde innerhalb dieses zweijährigen
  Zeitraumes ein zweites Vormerkdelikt begangen, so verlängert sich der Zeitraum auf drei Jahre.“
* **§ 30b Abs 1 FSG:** „Unbeschadet einer etwaigen Entziehung der Lenkberechtigung ist eine
  besondere Maßnahme gemäß Abs. 3 anzuordnen: 1. wenn zwei oder mehrere der im § 30a Abs. 2 genannten
  Delikte in Tateinheit (§ 30a Abs. 3) begangen werden oder 2. anlässlich einer zweiten zu
  berücksichtigenden Vormerkung (§ 30a Abs. 4) wegen eines der in § 30a Abs. 2 genannten Delikte,
  sofern wegen des ersten Deliktes nicht bereits eine Maßnahme gemäß Z 1 angeordnet wurde.“
* **§ 30b Abs 2 FSG:** „Von der Anordnung einer besonderen Maßnahme ist jedoch Abstand zu nehmen,
  wenn 1. die Voraussetzungen des § 7 Abs. 3 Z 14 oder 15 vorliegen oder 2. eine Nachschulung gemäß
  § 4 Abs. 3 angeordnet wird oder 3. eine begleitende Maßnahme gemäß § 24 Abs. 3 angeordnet wird.“
* **§ 7 Abs 3 Z 14 und 15 FSG:** bestimmte Tatsache, wenn jemand „14. wegen eines Deliktes gemäß
  § 30a Abs. 2 rechtskräftig bestraft wird und bereits zwei oder mehrere zu berücksichtigende
  Eintragungen (§ 30a Abs. 4) vorgemerkt sind oder 15. wegen eines Deliktes gemäß § 30a Abs. 2
  rechtskräftig bestraft wird, obwohl gegenüber ihm zuvor bereits einmal aufgrund eines zu
  berücksichtigenden Deliktes eine besondere Maßnahme gemäß § 30b Abs. 1 angeordnet worden ist oder
  gemäß § 30b Abs. 2 von der Anordnung einer besonderen Maßnahme Abstand genommen wurde.“
* **§ 41 Abs 10 Satz 1 FSG:** „Die Verlängerung des Zeitraumes auf drei Jahre bei Begehung eines zweiten
  Vormerkdeliktes gilt erst für Delikte, die ab dem 1. März 2011 begangen wurden.“ Satz 2: „Vormerkdelikte,
  die mit 1. März 2011 nach der bis dahin geltenden Rechtslage nicht mehr zu berücksichtigen sind (§ 30a
  Abs. 4), sind auch weiterhin nicht mehr zu berücksichtigen, selbst wenn die Begehung dieser Delikte mit
  1. März 2011 nicht länger als drei Jahre zurückliegt.“
* **§ 43 Abs 14 Satz 2 FSG:** „Bestrafungen aufgrund von Delikten, die vor dem 1. Juli 2005 begangen
  wurden, aber nach dem 1. Juli 2005 rechtskräftig werden, sind im Rahmen des Vormerksystems nicht zu
  berücksichtigen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Lesarten (der Text sagt dazu nichts Ausdrückliches)

* **Jahrestag.** Ob ein Delikt, das auf den zweiten (dritten) Jahrestag des ersten fällt, noch „innerhalb von zwei Jahren“
  (drei Jahren) begangen wurde, sagt § 30a Abs 4 nicht. Für ‚ja‘ spricht die allgemeine Zählung von Jahresfristen:
  § 902 Abs 2 ABGB („Das Ende einer nach Wochen, Monaten oder Jahren bestimmten Frist fällt auf denjenigen Tag der
  letzten Woche oder des letzten Monats, welcher nach seiner Benennung oder Zahl dem Tage des Ereignisses entspricht, mit
  dem der Lauf der Frist beginnt“) und § 32 Abs 2 AVG (nach Jahren bestimmte Fristen „enden mit dem Ablauf desjenigen
  Tages der letzten Woche oder des letzten Monats, der durch seine Benennung oder Zahl dem Tag entspricht, an dem die
  Frist begonnen hat“). Dagegen: § 30a Abs 4 beschreibt den Zeitraum, in dem Delikte begangen wurden, keine Frist, binnen
  der jemand etwas tun muss. Eine Entscheidung dazu fand sich nicht, also bleibt der Jahrestag `offen` (`binnenW`:
  `Lesart.bisJahrestag` bejaht, `Lesart.vorJahrestag` verneint).
* **Beginn des Zeitraums** ist das frühere von zwei Delikten (`paare`); § 30a Abs 4 sagt das nicht ausdrücklich. Eine
  Lesart, die ab dem zweiten Delikt neu zählt, ist nicht modelliert.
* **Übergang 2011 (§ 41 Abs 10).** Welche der Delikte „ab dem 1. März 2011 begangen“ sein müssen, sagt Satz 1 nicht.
  Liegt das erste Delikt ab dem 1. März 2011, gilt die Verlängerung; liegt auch das dritte davor, gilt sie nicht (bis
  dahin galten nur zwei Jahre); war das erste Delikt am 1. März 2011 schon älter als zwei Jahre, zählt es nach Satz 2
  nicht mehr; sonst ist sie `offen` (`verlaengerung`).
* **Delikte vor dem 1. Juli 2005** zählen nicht (`erfasst`). § 43 Abs 14 Satz 2 sagt das für Delikte, deren Bestrafung nach
  dem 1. Juli 2005 rechtskräftig wird; dass auch früher rechtskräftig gewordene nicht zählen, ist Anwendung (das
  Vormerksystem trat erst an diesem Tag in Kraft, § 43 Abs 14 Satz 1).
* **Kalender.** Der Jahrestag wird mit `Datum.plusJahre` gebildet (der 29. Februar wird im Nicht-Schaltjahr zum
  28. Februar; dass die Klemmregel des § 902 Abs 2 ABGB hier gilt, ist eine Lesart). Ein Jahrestag an einem freien Tag
  wird nicht verschoben: Es ist kein Fristende, sondern der Zeitraum, in dem Delikte liegen (Lesart).

## Rechtsprechung

Abfrage im RIS (Webseite, Stichtag 18. Dezember 2026): VwGH, Norm „FSG § 30a“, Rechtssätze und Entscheidungstexte,
18 Treffer. Gelesen sind die Normzeilen und die Rechtssätze von Ro 2017/11/0010, Ro 2015/11/0012, 2009/11/0087,
2012/11/0014 und 2013/11/0101; kein gelesener Rechtssatz äußert sich zur Rechnung von „innerhalb von zwei Jahren“
(Jahrestag, Beginn, Tatzeitpunkt). Nicht gelesen sind die Entscheidungstexte und die Beschlüsse Ra 2018/02/0001,
Ra 2015/11/0069 und Ra 2015/11/0055. Das Modell setzt deshalb nur den Wortlaut um. Für die Entziehung, die aus § 7 Abs 3
Z 14 oder 15 folgt, gilt die allgemeine Regel des § 25 FSG (hier nicht gerechnet, die Dauer
steht in `FSG/EntziehungEnde27`).

* **VwGH Ra 2015/11/0069** (15. Oktober 2015, `ECLI:AT:VWGH:2015:RA2015110069.L01`): Für die zwei Jahre ist
  nicht auf den Abstand zur Entscheidung abzustellen, »sondern auf die zwischen den Delikten liegende Zeit«.
  So rechnet das Modell.

## Befunde

* **Drei Delikte, drei Jahre (`fenster_verlaengert_sich`):** Delikte am 15. Jänner 2027 und 15. Dezember 2028 und ein
  drittes am 15. Dezember 2029 ergeben eine bestimmte Tatsache nach § 7 Abs 3 Z 14 (das zweite Delikt innerhalb von zwei
  Jahren verlängert den Zeitraum auf drei Jahre). Liegt das zweite erst am 20. Februar 2029, gibt es mit dem dritten „nur“
  eine besondere Maßnahme.
* **Am Jahrestag offen (`binnenW_offen_gdw`).**
* **Nachschulung verdrängt die besondere Maßnahme (`nachschulung_verdraengt_massnahme`):** Wird wegen desselben Vorfalls
  eine Nachschulung nach § 4 Abs 3 FSG angeordnet, wird von der besonderen Maßnahme Abstand genommen (§ 30b Abs 2 Z 2).
  Das zählt aber für Z 15.
* **Mehr Vormerkungen nie milder (`fruehere_vormerkung_nie_milder`):** Eine zusätzliche frühere Vormerkung macht weder
  die untere noch die obere Grenze der Folge milder.

**Annahmen:** Die Liste der früheren Vormerkungen enthält nur solche, die noch zu berücksichtigen sind (nach einer
Entziehung nach Z 14 oder 15 sind die zugrunde liegenden Vormerkungen nach § 30a Abs 4 Satz 3 nicht mehr zu
berücksichtigen); ob schon eine Maßnahme angeordnet oder davon Abstand genommen wurde, ist eine Eingabe. „Begangen“ ist
der Kalendertag des Delikts (§ 30a Abs 1: die Eintragung „gilt ab dem Zeitpunkt der Deliktsetzung“).

## Nicht modelliert

* Welche Delikte vorzumerken sind, Rechtskraft, Eintragung, Löschung und § 30a Abs 4 Satz 3 und 4 stehen in
  `FSG/Vormerkdelikte30a`.
* Die Fenster für § 25 Abs 3 Satz 2 FSG.
* @nicht-modelliert 10012723/p30a/abs3: Dass mehrere Delikte in Tateinheit als eine Vormerkung zählen, ist Sache
  des Aufrufers, der das Register führt; das Modell rechnet nur die Maßnahme nach § 30b Abs 1 Z 1.
* Welche besondere Maßnahme angeordnet wird (§ 30b Abs 3, § 13f FSG-DV) steht in `FSG/BesondereMassnahmen13a`,
  die Entziehung bei Nichtbefolgung (§ 30b Abs 5) in `FSG/Massnahmen24`.
* Die Verlängerung der Entziehungsdauer nach § 25 Abs 3 Satz 2 FSG.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 30a, 30b FSG, § 7 Abs 3 Z 14 und 15 FSG, § 41 Abs 10 und § 43 Abs 14 FSG (Zeiträume in Kalendertagen) | `binnenW_offen_gdw`, `fenster_verlaengert_sich`, `nachschulung_verdraengt_massnahme`, `fruehere_vormerkung_nie_milder`

namespace AustrianLawLean.FSG.Vormerksystem

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Der Zeitraum in Kalendertagen (§ 30a Abs 4 Satz 1 und 2) -/

/-- Lesarten des Jahrestags in § 30a Abs 4 („innerhalb von zwei Jahren“, Satz 2: „drei Jahre“). -/
inductive Lesart where
  /-- Der Jahrestag zählt noch zum Zeitraum. -/
  | bisJahrestag
  /-- Der Zeitraum endet mit dem Vortag des Jahrestags. -/
  | vorJahrestag
  deriving DecidableEq, Repr

/-- § 30a Abs 4 Satz 1: Das Delikt `b` liegt nicht vor `a` und innerhalb von `n` Jahren nach `a`, in der gewählten Lesart des Jahrestags. -/
def binnen (l : Lesart) (n : Nat) (a b : Datum) : Bool :=
  Datum.le a b &&
    match l with
    | .bisJahrestag => Datum.le b (Datum.plusJahre a n)
    | .vorJahrestag => Datum.lt b (Datum.plusJahre a n)

/-- Beide Lesarten zusammen: `ja`, wenn beide bejahen, `nein`, wenn beide verneinen, sonst `offen`. -/
def binnenW (n : Nat) (a b : Datum) : Wertung :=
  if binnen .vorJahrestag n a b then ja
  else if binnen .bisJahrestag n a b then offen
  else nein

/-- Hilfssatz: Aus `lt` folgt `le`. -/
theorem lt_le (a b : Datum) (h : Datum.lt a b = true) : Datum.le a b = true := by
  simp only [Datum.lt, Datum.le, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at h ⊢
  omega

/-- **Genau am Jahrestag ist das Fenster offen:** `binnenW` ist genau dann `offen`, wenn das zweite Delikt nicht vor dem ersten
    liegt und genau auf dessen Jahrestag fällt (mit der Klemmregel für den 29. Februar, einer Lesart: `klemmung_unterschied`). -/
theorem binnenW_offen_gdw (n : Nat) (a b : Datum) :
    binnenW n a b = offen ↔ Datum.le a b = true ∧ b = Datum.plusJahre a n := by
  unfold binnenW binnen
  constructor
  · intro h
    by_cases h1 : (Datum.le a b && Datum.lt b (Datum.plusJahre a n)) = true
    · simp [h1] at h
    · by_cases h2 : (Datum.le a b && Datum.le b (Datum.plusJahre a n)) = true
      · simp only [Bool.and_eq_true] at h1 h2
        refine ⟨h2.1, ?_⟩
        have hl : Datum.lt b (Datum.plusJahre a n) = false := by
          cases hh : Datum.lt b (Datum.plusJahre a n)
          · rfl
          · exact absurd ⟨h2.1, hh⟩ h1
        have hle := h2.2
        generalize Datum.plusJahre a n = p at hl hle ⊢
        obtain ⟨bj, bm, bt⟩ := b
        obtain ⟨pj, pm, pt⟩ := p
        simp only [Datum.lt, Datum.le] at hl hle
        simp only [Datum.mk.injEq]
        revert hl hle
        simp only [Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq, Bool.or_eq_false_iff,
          Bool.and_eq_false_iff, decide_eq_false_iff_not, beq_eq_false_iff_ne, ne_eq]
        omega
      · simp [h1, h2] at h
  · rintro ⟨h1, rfl⟩
    have hl : Datum.lt (Datum.plusJahre a n) (Datum.plusJahre a n) = false := by
      simp [Datum.lt]
    have hle : Datum.le (Datum.plusJahre a n) (Datum.plusJahre a n) = true := by
      simp [Datum.le]
    simp [h1, hl, hle]

/-- Nach dem Jahrestag liegt das Delikt in keiner Lesart mehr im Zeitraum. -/
theorem binnenW_nein_nach (n : Nat) (a b : Datum) (h : Datum.lt (Datum.plusJahre a n) b = true) : binnenW n a b = nein := by
  have h1 := Datum.le_eq_false_of_lt b (Datum.plusJahre a n) h
  have h2 : Datum.lt b (Datum.plusJahre a n) = false := Datum.lt_eq_false_of_le _ _ (lt_le _ _ h)
  simp [binnenW, binnen, h1, h2]

/-- **29. Februar, Klemmregel** (eine Lesart, `plusJahre`): Der zweite Jahrestag des 29. 2. 2028 ist der 28. 2. 2030 (offen), der
    1. 3. 2030 ist `nein`. -/
theorem klemmung_unterschied :
    binnenW 2 ⟨2028, 2, 29⟩ ⟨2030, 2, 28⟩ = offen ∧ binnenW 2 ⟨2028, 2, 29⟩ ⟨2030, 3, 1⟩ = nein ∧
    binnenW 3 ⟨2028, 2, 29⟩ ⟨2031, 2, 28⟩ = offen := by decide

/-- Der Jahrestag ist offen, der Tag davor `ja`, der Tag danach `nein`; ein Delikt vor dem ersten ist nie im Zeitraum. -/
example :
    binnenW 2 ⟨2027, 1, 15⟩ ⟨2029, 1, 14⟩ = ja ∧ binnenW 2 ⟨2027, 1, 15⟩ ⟨2029, 1, 15⟩ = offen ∧
    binnenW 2 ⟨2027, 1, 15⟩ ⟨2029, 1, 16⟩ = nein ∧ binnenW 2 ⟨2027, 1, 15⟩ ⟨2027, 1, 14⟩ = nein := by
  decide

/-! ## Geltung (§ 41 Abs 10, § 43 Abs 14) -/

/-- § 43 Abs 14: ab diesem Tag begangene Delikte zählen. -/
def erfasstAb : Datum := ⟨2005, 7, 1⟩

/-- § 41 Abs 10: Die Verlängerung auf drei Jahre gilt erst für Delikte ab diesem Tag. -/
def dreiJahreAb : Datum := ⟨2011, 3, 1⟩

/-- § 43 Abs 14: Das Delikt ist nicht vor dem 1. Juli 2005 begangen (Anwendung, siehe Kopf).
@key 10012723/p43/abs14/satz2 -/
def erfasst (d : Datum) : Bool := Datum.le erfasstAb d

/-- § 41 Abs 10: Gilt für das erste Delikt `a` und das dritte `c` die Verlängerung auf drei Jahre? `ja` ab dem 1. März 2011 begangen;
    `nein`, wenn auch `c` davor liegt, oder wenn die zwei Jahre ab `a` am 1. März 2011 schon vorbei waren (Satz 2); sonst `offen`.
@key 10012723/p41/abs10/satz1
@key 10012723/p41/abs10/satz2 -/
def verlaengerung (a c : Datum) : Wertung :=
  if Datum.le dreiJahreAb a then ja
  else if Datum.lt c dreiJahreAb then nein
  else if Datum.lt (Datum.plusJahre a 2) dreiJahreAb then nein
  else offen

/-! ## Register und Folge -/

/-- Folge eines neuen Vormerkdelikts. -/
inductive Folge where
  /-- Das Delikt liegt vor dem 1. Juli 2005: kein Vormerkdelikt (§ 43 Abs 14). -/
  | nichtErfasst
  /-- Nur die Eintragung der Vormerkung (§ 30a Abs 1). -/
  | nurVormerkung
  /-- Von der besonderen Maßnahme wird nach § 30b Abs 2 Z 2 oder 3 Abstand genommen (Nachschulung
      nach § 4 Abs 3 oder begleitende Maßnahme nach § 24 Abs 3 wird angeordnet). -/
  | abstandVonMassnahme
  /-- Besondere Maßnahme nach § 30b Abs 1 (Nachschulung, Perfektionsfahrt, Fahrsicherheitstraining
      u. a. nach Abs 3; Auswahl durch die Behörde). -/
  | besondereMassnahme
  /-- Bestimmte Tatsache nach § 7 Abs 3 Z 15: Verkehrsunzuverlässigkeit, Entziehung (§ 25 FSG). -/
  | bestimmteTatsacheZ15
  /-- Bestimmte Tatsache nach § 7 Abs 3 Z 14: Verkehrsunzuverlässigkeit, Entziehung (§ 25 FSG). -/
  | bestimmteTatsacheZ14
  /-- Die Lesarten (Jahrestag, Übergang 2011) ergeben verschiedene Folgen. -/
  | offen
  deriving DecidableEq, Repr

/-- `Folge` ist ein flacher Ergebnistyp mit dem Offen-Ausgang `Folge.offen`. -/
instance : Grundlagen.WertungSchnittstelle.Verfeinerbar Folge :=
  Grundlagen.WertungSchnittstelle.Verfeinerbar.flach Folge.offen

/-- Rang einer bestimmten Folge, zum Vergleichen. Abstand und Maßnahme zählen gleich. (`offen` hat keinen eigenen Rang; die Sätze
    vergleichen `unten` und `oben`, die nie offen sind.) -/
def Folge.rang : Folge → Nat
  | .nichtErfasst => 0
  | .nurVormerkung => 0
  | .abstandVonMassnahme => 1
  | .besondereMassnahme => 1
  | .bestimmteTatsacheZ15 => 2
  | .bestimmteTatsacheZ14 => 3
  | .offen => 0

/-- Das neue Vormerkdelikt. -/
structure NeuesDelikt where
  /-- Tag der Begehung. -/
  datum : Datum
  /-- § 30a Abs 3, § 30b Abs 1 Z 1: zwei oder mehrere Vormerkdelikte in Tateinheit. -/
  mehrereInTateinheit : Bool := false
  /-- § 30b Abs 2 Z 2: Nachschulung nach § 4 Abs 3 FSG wird angeordnet. -/
  nachschulungAngeordnet : Bool := false
  /-- § 30b Abs 2 Z 3: begleitende Maßnahme nach § 24 Abs 3 FSG wird angeordnet. -/
  begleitendeMassnahme : Bool := false
  deriving DecidableEq, Repr

/-- Das Führerscheinregister des Lenkers. -/
structure Register where
  /-- Tage der früheren, noch zu berücksichtigenden Vormerkdelikte. -/
  fruehere : List Datum := []
  /-- § 7 Abs 3 Z 15: Wegen eines zu berücksichtigenden Delikts wurde bereits eine besondere
      Maßnahme angeordnet oder davon Abstand genommen. -/
  massnahmeBereits : Bool := false
  deriving DecidableEq, Repr

/-- Alle Paare aus zwei verschiedenen Listeneinträgen, jeweils (früher, später). -/
def paare : List Datum → List (Datum × Datum)
  | [] => []
  | x :: xs => xs.map (fun y => if Datum.le x y then (x, y) else (y, x)) ++ paare xs

/-- ‚Mindestens eines‘ über eine Liste von Wertungen (Kleene). -/
def irgendeine (l : List Wertung) : Wertung := l.foldr oder nein

/-- § 7 Abs 3 Z 14 mit § 30a Abs 4 für zwei frühere Delikte `a`, `b` und das neue `c`: `b` binnen zwei Jahren nach `a` und `c` nicht vor `b`; `c` binnen zwei
    Jahren nach `a`, oder die Verlängerung gilt (§ 41 Abs 10) und `c` liegt binnen drei Jahren. `a` muss erfasst sein.
@key 10012723/p30a/abs4/satz1
@key 10012723/p30a/abs4/satz2 -/
def z14W (a b c : Datum) : Wertung :=
  und (ofBool (erfasst a && Datum.le b c))
    (und (binnenW 2 a b) (oder (binnenW 2 a c) (und (verlaengerung a c) (binnenW 3 a c))))

/-- § 7 Abs 3 Z 14: Gibt es zwei frühere Vormerkdelikte, mit denen `z14W` zutrifft? -/
def dritteW (r : Register) (t : Datum) : Wertung :=
  irgendeine ((paare r.fruehere).map fun p => z14W p.1 p.2 t)

/-- § 30b Abs 1 Z 2 mit § 30a Abs 4: ein früheres Vormerkdelikt binnen zwei Jahren vor dem neuen. -/
def zweiteW (r : Register) (t : Datum) : Wertung :=
  irgendeine (r.fruehere.map fun p => und (ofBool (erfasst p)) (binnenW 2 p t))

/-- Folge aus den einzelnen Bedingungen, in der Reihenfolge des Gesetzes: Z 14 und Z 15 gehen der
    besonderen Maßnahme vor (§ 30b Abs 2 Z 1); Nachschulung oder begleitende Maßnahme führen zum
    Abstand (§ 30b Abs 2 Z 2 und 3). -/
def folgeAus (z14 z15 tateinheit zweite abstand : Bool) : Folge :=
  if z14 then .bestimmteTatsacheZ14
  else if z15 then .bestimmteTatsacheZ15
  else if tateinheit || zweite then
    if abstand then .abstandVonMassnahme else .besondereMassnahme
  else .nurVormerkung

/-- `folgeAus` mit offenen Wertungen: die strengste und die weiteste Entscheidung; gehen sie gleich aus, steht die Folge fest, sonst
    ist sie offen. -/
def folgeW (z14 : Wertung) (z15 tateinheit : Bool) (zweite : Wertung) (abstand : Bool) : Folge :=
  let u := folgeAus (decide (z14 = ja)) z15 tateinheit (decide (zweite = ja)) abstand
  let o := folgeAus (decide (z14 ≠ nein)) z15 tateinheit (decide (zweite ≠ nein)) abstand
  if u = o then u else .offen

/-- Untere Grenze der Folge (jede offene Frage verneint). -/
def unten (r : Register) (d : NeuesDelikt) : Folge :=
  folgeAus (decide (dritteW r d.datum = ja)) r.massnahmeBereits d.mehrereInTateinheit
    (decide (zweiteW r d.datum = ja)) (d.nachschulungAngeordnet || d.begleitendeMassnahme)

/-- Obere Grenze der Folge (jede offene Frage bejaht). -/
def oben (r : Register) (d : NeuesDelikt) : Folge :=
  folgeAus (decide (dritteW r d.datum ≠ nein)) r.massnahmeBereits d.mehrereInTateinheit
    (decide (zweiteW r d.datum ≠ nein)) (d.nachschulungAngeordnet || d.begleitendeMassnahme)

/-- Folge eines neuen Vormerkdelikts nach §§ 30a, 30b, 41 Abs 10, 43 Abs 14 und § 7 Abs 3 Z 14 und 15 FSG.
@key 10012723/p30b/abs1/satz1
@key 10012723/p30b/abs1/z1
@key 10012723/p30b/abs1/z2
@key 10012723/p30b/abs2/satz1
@key 10012723/p30b/abs2/z1
@key 10012723/p30b/abs2/z2
@key 10012723/p30b/abs2/z3 -/
def folge (r : Register) (d : NeuesDelikt) : Folge :=
  if erfasst d.datum then
    folgeW (dritteW r d.datum) r.massnahmeBereits d.mehrereInTateinheit (zweiteW r d.datum)
      (d.nachschulungAngeordnet || d.begleitendeMassnahme)
  else .nichtErfasst

/-- Steht eine bestimmte Tatsache nach § 7 Abs 3 Z 14 oder 15 fest? Die Antwort auf die Verkehrsunzuverlässigkeit kann feststehen,
    auch wenn `folge` offen ist (offen, ob Z 14 oder Z 15). -/
def bestimmteTatsacheW (r : Register) (d : NeuesDelikt) : Wertung :=
  und (ofBool (erfasst d.datum)) (oder (dritteW r d.datum) (ofBool r.massnahmeBereits))

/-- Beispiele: das erste Delikt ist nur eine Vormerkung; zwei in Tateinheit führen sofort zu einer besonderen Maßnahme; das zweite
    binnen zwei Jahren ebenso, am Jahrestag ist es offen; das dritte binnen zwei Jahren ist eine bestimmte Tatsache nach § 7 Abs 3 Z 14. -/
example :
    folge {} { datum := ⟨2027, 1, 15⟩ } = .nurVormerkung ∧
    folge {} { datum := ⟨2027, 1, 15⟩, mehrereInTateinheit := true } = .besondereMassnahme ∧
    folge { fruehere := [⟨2027, 1, 15⟩] } { datum := ⟨2028, 9, 15⟩ } = .besondereMassnahme ∧
    folge { fruehere := [⟨2027, 1, 15⟩] } { datum := ⟨2029, 1, 15⟩ } = .offen ∧
    folge { fruehere := [⟨2027, 1, 15⟩] } { datum := ⟨2029, 7, 15⟩ } = .nurVormerkung ∧
    folge { fruehere := [⟨2027, 1, 15⟩, ⟨2027, 11, 15⟩] } { datum := ⟨2028, 9, 15⟩ } = .bestimmteTatsacheZ14 ∧
    folge { fruehere := [⟨2027, 1, 15⟩], massnahmeBereits := true } { datum := ⟨2028, 9, 15⟩ } = .bestimmteTatsacheZ15 := by
  decide

/-- **Übergang (§ 41 Abs 10, § 43 Abs 14), beide Grenztage:** Ein erstes Delikt am 1. März 2011 verlängert, am 28. Februar 2011 ist
    das offen; liegen alle drei Delikte davor oder war das erste am 1. März 2011 älter als zwei Jahre, gibt es keine Verlängerung.
    Delikte am 30. Juni 2005 zählen nicht, ab dem 1. Juli 2005 schon. -/
theorem uebergang_grenztage :
    z14W ⟨2011, 3, 1⟩ ⟨2012, 6, 1⟩ ⟨2013, 6, 1⟩ = ja ∧ z14W ⟨2011, 2, 28⟩ ⟨2012, 6, 1⟩ ⟨2013, 6, 1⟩ = offen ∧
    z14W ⟨2008, 1, 1⟩ ⟨2009, 6, 1⟩ ⟨2010, 6, 1⟩ = nein ∧ z14W ⟨2009, 1, 1⟩ ⟨2010, 1, 1⟩ ⟨2011, 6, 1⟩ = nein ∧
    z14W ⟨2005, 6, 30⟩ ⟨2005, 7, 1⟩ ⟨2005, 8, 1⟩ = nein ∧ z14W ⟨2005, 7, 1⟩ ⟨2005, 8, 1⟩ ⟨2005, 9, 1⟩ = ja ∧
    folge {} { datum := ⟨2005, 6, 30⟩ } = .nichtErfasst ∧ folge {} { datum := ⟨2005, 7, 1⟩ } = .nurVormerkung := by
  decide

/-- **§ 41 Abs 10, Grenztage der Verlängerung:** Liegt auch das dritte Delikt vor dem 1. März 2011, gibt es keine; am 1. März 2011
    selbst ist sie bei einem früheren ersten Delikt offen. Ebenso offen, wenn die zwei Jahre ab dem ersten Delikt am 1. März 2011
    enden oder später; enden sie vorher, gibt es keine. -/
theorem verlaengerung_grenztage :
    verlaengerung ⟨2010, 1, 1⟩ ⟨2010, 6, 1⟩ = nein ∧ verlaengerung ⟨2010, 1, 1⟩ ⟨2011, 2, 28⟩ = nein ∧
    verlaengerung ⟨2010, 1, 1⟩ ⟨2011, 3, 1⟩ = offen ∧ verlaengerung ⟨2009, 3, 1⟩ ⟨2011, 3, 1⟩ = offen ∧
    verlaengerung ⟨2009, 2, 28⟩ ⟨2011, 3, 1⟩ = nein ∧ verlaengerung ⟨2009, 6, 1⟩ ⟨2011, 6, 1⟩ = offen := by
  decide

/-- Die Ränge ordnen die Folgen: nichts und Vormerkung unter der Maßnahme (oder dem Abstand davon), diese unter Z 15, Z 15 unter
    Z 14. `offen` und `nichtErfasst` zählen wie die bloße Vormerkung. -/
theorem rang_ordnung :
    [Folge.nichtErfasst, .nurVormerkung, .offen, .abstandVonMassnahme, .besondereMassnahme, .bestimmteTatsacheZ15,
      .bestimmteTatsacheZ14].map Folge.rang = [0, 0, 0, 1, 1, 2, 3] := by
  decide

/-- **§ 30b Abs 2 Z 2 und 3:** Die Nachschulung allein genügt für den Abstand, die begleitende Maßnahme allein ebenso, in der
    unteren und der oberen Grenze. -/
theorem abstand_je_fuer_sich :
    let r : Register := { fruehere := [⟨2027, 1, 15⟩] }
    let n : NeuesDelikt := { datum := ⟨2028, 1, 15⟩, nachschulungAngeordnet := true }
    let b : NeuesDelikt := { datum := ⟨2028, 1, 15⟩, begleitendeMassnahme := true }
    unten r n = .abstandVonMassnahme ∧ oben r n = .abstandVonMassnahme ∧
    unten r b = .abstandVonMassnahme ∧ oben r b = .abstandVonMassnahme := by
  decide

/-- **Bestimmte Tatsache (§ 7 Abs 3 Z 14 oder 15):** Sie steht fest beim dritten Delikt und, auch beim bloßen zweiten, wenn schon
    eine Maßnahme angeordnet war; beim zweiten ohne sie nicht; am Jahrestag ist sie offen; vor dem 1. Juli 2005 nie. -/
theorem bestimmteTatsache_faelle :
    let d : NeuesDelikt := { datum := ⟨2028, 9, 15⟩ }
    bestimmteTatsacheW { fruehere := [⟨2027, 1, 15⟩, ⟨2027, 11, 15⟩] } d = ja ∧
    bestimmteTatsacheW { fruehere := [⟨2027, 1, 15⟩], massnahmeBereits := true } d = ja ∧
    bestimmteTatsacheW { fruehere := [⟨2027, 1, 15⟩] } d = nein ∧
    bestimmteTatsacheW { fruehere := [⟨2027, 1, 15⟩, ⟨2027, 11, 15⟩] } { datum := ⟨2030, 1, 15⟩ } = offen ∧
    bestimmteTatsacheW { massnahmeBereits := true } { datum := ⟨2005, 6, 30⟩ } = nein := by
  decide

/-- Befund: Das zweite Delikt innerhalb von zwei Jahren verlängert das Fenster auf drei Jahre. -/
theorem fenster_verlaengert_sich :
    folge { fruehere := [⟨2027, 1, 15⟩, ⟨2028, 12, 15⟩] } { datum := ⟨2029, 12, 15⟩ } = .bestimmteTatsacheZ14 ∧
    folge { fruehere := [⟨2027, 1, 15⟩, ⟨2029, 2, 20⟩] } { datum := ⟨2029, 12, 15⟩ } = .besondereMassnahme ∧
    folge { fruehere := [⟨2027, 1, 15⟩, ⟨2028, 12, 15⟩], massnahmeBereits := true } { datum := ⟨2030, 2, 20⟩ }
      = .bestimmteTatsacheZ15 ∧
    folge { fruehere := [⟨2027, 1, 15⟩, ⟨2028, 12, 15⟩] } { datum := ⟨2031, 1, 15⟩ } = .nurVormerkung := by
  decide

/-- Befund (§ 30b Abs 2 Z 2): Wird wegen des neuen Delikts eine Nachschulung nach § 4 Abs 3 FSG
    angeordnet (Probeführerschein), so wird von der besonderen Maßnahme Abstand genommen; beim
    nächsten Vormerkdelikt zählt das für § 7 Abs 3 Z 15. -/
theorem nachschulung_verdraengt_massnahme (r : Register) (d : NeuesDelikt) (he : erfasst d.datum = true)
    (h14 : dritteW r d.datum = nein) (h15 : r.massnahmeBereits = false) (hz : zweiteW r d.datum = ja)
    (hn : d.nachschulungAngeordnet = true) :
    folge r d = .abstandVonMassnahme := by
  cases ht : d.mehrereInTateinheit <;> simp [folge, folgeW, folgeAus, he, h14, h15, hz, hn, ht]

set_option synthInstance.maxSize 1024 in
/-- Hilfssatz: Werden Bedingungen nur zusätzlich erfüllt, sinkt der Rang nie (er steigt oder bleibt gleich). -/
theorem folgeAus_monoton : ∀ a b c d a' d' e : Bool,
    (a = true → a' = true) → (d = true → d' = true) →
    (folgeAus a b c d e).rang ≤ (folgeAus a' b c d' e).rang := by
  decide

/-- Hilfssatz: Mehr Glieder machen `irgendeine` nie kleiner. -/
theorem irgendeine_mehr (l l' : List Wertung) :
    (irgendeine l = ja → irgendeine (l' ++ l) = ja) ∧ (irgendeine l ≠ nein → irgendeine (l' ++ l) ≠ nein) := by
  induction l' with
  | nil => simp
  | cons x xs ih =>
    have h : irgendeine (x :: xs ++ l) = oder x (irgendeine (xs ++ l)) := rfl
    rw [h]
    refine ⟨fun hj => ?_, fun hn => ?_⟩
    · rw [ih.1 hj]; cases x <;> rfl
    · have := ih.2 hn
      revert this
      cases x <;> cases irgendeine (xs ++ l) <;> simp [oder]

/-- Befund: Eine zusätzliche frühere Vormerkung macht weder die untere noch die obere Grenze der Folge milder. -/
theorem fruehere_vormerkung_nie_milder (r : Register) (p : Datum) (d : NeuesDelikt) :
    (unten r d).rang ≤ (unten { r with fruehere := p :: r.fruehere } d).rang ∧
    (oben r d).rang ≤ (oben { r with fruehere := p :: r.fruehere } d).rang := by
  have h14 : dritteW { r with fruehere := p :: r.fruehere } d.datum
      = irgendeine (((r.fruehere.map fun y => if Datum.le p y then (p, y) else (y, p)).map fun q => z14W q.1 q.2 d.datum) ++
          (paare r.fruehere).map fun q => z14W q.1 q.2 d.datum) := by
    simp only [dritteW, paare, List.map_append]
  have h2 : zweiteW { r with fruehere := p :: r.fruehere } d.datum
      = irgendeine ([und (ofBool (erfasst p)) (binnenW 2 p d.datum)] ++
          r.fruehere.map fun q => und (ofBool (erfasst q)) (binnenW 2 q d.datum)) := rfl
  have m1 := irgendeine_mehr ((paare r.fruehere).map fun q => z14W q.1 q.2 d.datum)
    ((r.fruehere.map fun y => if Datum.le p y then (p, y) else (y, p)).map fun q => z14W q.1 q.2 d.datum)
  have m2 := irgendeine_mehr (r.fruehere.map fun q => und (ofBool (erfasst q)) (binnenW 2 q d.datum))
    [und (ofBool (erfasst p)) (binnenW 2 p d.datum)]
  rw [← h14, ← dritteW] at m1
  rw [← h2, ← zweiteW] at m2
  constructor
  · apply folgeAus_monoton
    · simp only [decide_eq_true_eq]; exact m1.1
    · simp only [decide_eq_true_eq]; exact m2.1
  · apply folgeAus_monoton
    · simp only [decide_eq_true_eq]; exact m1.2
    · simp only [decide_eq_true_eq]; exact m2.2

/-- **Monotonie:** Entscheidet man die offene Frage nach Z 14, verfeinert sich die Folge. -/
theorem folgeW_monoton_z14 (z15 tateinheit : Bool) (zweite : Wertung) (abstand : Bool) :
    Grundlagen.WertungSchnittstelle.Monoton (fun w : Wertung => folgeW w z15 tateinheit zweite abstand) := by
  intro a a' h
  have h : a = offen ∨ a = a' := h
  show folgeW a z15 tateinheit zweite abstand = Folge.offen ∨
    folgeW a z15 tateinheit zweite abstand = folgeW a' z15 tateinheit zweite abstand
  rcases h with rfl | rfl
  · cases z15 <;> cases tateinheit <;> cases zweite <;> cases abstand <;> cases a' <;> decide
  · exact Or.inr rfl

/-- **Monotonie:** Dasselbe für die offene Frage nach der zweiten Vormerkung. -/
theorem folgeW_monoton_zweite (z14 : Wertung) (z15 tateinheit abstand : Bool) :
    Grundlagen.WertungSchnittstelle.Monoton (fun w : Wertung => folgeW z14 z15 tateinheit w abstand) := by
  intro a a' h
  have h : a = offen ∨ a = a' := h
  show folgeW z14 z15 tateinheit a abstand = Folge.offen ∨
    folgeW z14 z15 tateinheit a abstand = folgeW z14 z15 tateinheit a' abstand
  rcases h with rfl | rfl
  · cases z15 <;> cases tateinheit <;> cases z14 <;> cases abstand <;> cases a' <;> decide
  · exact Or.inr rfl

end AustrianLawLean.FSG.Vormerksystem

import AustrianLawLean.RATG.Tariftabelle

/-!
# Strafsachen: TP 4

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, RATG (Gesetzesnummer `10002143`): Anl. 1 (`NOR40263879`).

Zitate (Anlage 1, TP 4):
* I: „Im strafgerichtlichen Verfahren über eine Privatanklage sowie über Anträge nach dem Mediengesetz:“
* I Z 3: „für Beweisanträge und für alle anderen Eingaben, soweit sie nicht unter Z 4 dieser Tarifpost oder unter Tarifpost 1 fallen“
* I Z 3: „die für Anklagen (Anträge nach Z 2) festgesetzte Entlohnung, soweit es sich aber um kurze und einfache oder um Folgeanträge nach § 20 Mediengesetz handelt, die Hälfte;“
* I Z 4 lit a: „ein Zehntel der für Anklagen (Anträge nach Z 2) festgesetzten Entlohnung;“
* I Z 4 lit c: „das Eineinhalbfache der für Anklagen (Anträge nach Z 2) festgesetzten Entlohnung;“
* I Z 4 lit d: „die in Tarifpost 2 festgesetzte Entlohnung, jedoch nie mehr als die für Anklagen (Anträge nach Z 2) festgesetzte Entlohnung; der Wert des Gegenstandes ist nach § 11 zu berechnen;“
* I Z 6: „für die erste halbe Stunde das Eineinhalbfache der für Anklagen (Anträge nach Z 2) festgesetzten Entlohnung, für jede weitere, wenn auch nur begonnene halbe Stunde die Hälfte dieser Entlohnung;“
* II lit a: „die Hälfte der im Abschnitt I Z 1 lit. a und Z 3 bis 6 festgesetzten Entlohnung;“
* II: „für Kostenbeschwerden gilt Abschnitt 1 Z 4 lit. d sinngemäß.“
* Anm 1: „ein Betrag von 6 Euro (Anm. 3) und nach Abschnitt I Z 1 lit. b und Z 2 sowie Abschnitt II lit. b dieser Tarifpost ein Betrag von 11,90 Euro; (Anm. 4)“
* Anm 3: „so gebührt im Kostenersatzverfahren nur eine Entlohnung nach Abschnitt I Z 1 lit. a dieser Tarifpost.“

## Rechtsprechung

Abgefragt am 24. Dezember 2026 (RIS Justiz) zur Norm ‚RATG TP4‘ (3 Treffer), mit Text; dazu Entscheidungstexte zu ‚TP 4‘ und Privatanklage (14 Treffer, drei aus 2026 gelesen). VwGH und VfGH: nicht abgefragt.

* **RS0072241** (`ECLI:AT:OGH0002:1989:RS0072241`, 14Os100/89; 15Os149/90 (15Os150/90); 11Os117/91 (11Os118/91); 15Os65/93; 1993-08-19): »Die Verteidigungskosten des auf Grund einer Subsidiaranklage Verfolgten sind gemäß § 395 Abs 3 StPO nicht nach TP 4 RATG, sondern mangels einer Regelung im RATG nach freiem Ermessen zu bestimmen; dabei können die autonomen Honorarrichtlinien des Österreichischen Rechtsanwaltskammertages als Grundlage herangezogen werden, ohne daß sie allerdings rechtsverbindlich wären. OLG Innsbruck vom 21.02.1973, Bs 46/73; Veröff: EvBl 1973/194 S 409« Keine Regel im RATG für die Verteidigung gegen die Subsidiaranklage: freies Ermessen; das Modell liefert für die Verteidigung in Offizialsachen nichts.
* **RI0000077** (`ECLI:AT:OLG0819:1998:RI0000077`, 6Bs412/98; 1998-10-13): »Vertritt der Rechtsanwalt dieselbe Person als Verteidiger und als Privatbeteiligter, so gebührt ihm - sofern die Leistungen nicht trennbar sind - die Hälfte des Honorars nach TP 4 RATG, weil er nicht besser gestellt werden kann gegenüber dem, der in derselben Strafsache zwei Personen zwei Personen (eine als Verteidiger und eine als PB-Vertreter) vertritt und der gemäß § 15 RATG ein um 10 % erhöhtes Honorar auch nur zur Hälfte zugesprochen erhält.« Verteidiger und Privatbeteiligtenvertreter derselben Person: nicht modelliert.

OLG Linz 7Bs100/26v (10. Juni 2026) und OLG Wien 17Bs128/26m (7. Mai 2026) rechnen die Kostenbeschwerde des Privatbeteiligten nach TP 2 und nicht nur zur Hälfte; OLG Linz setzt für Anschluss und halbstündige Hauptverhandlung 76,90 und 153,80 Euro an, wie das Modell. Bei den beiden Kostenbeschwerden liegt der Betrag (130,20 und 35,10 Euro) unter der Hälfte des Anklagesatzes; über den Höchstbetrag entscheiden sie nicht. Bei OLG Innsbruck 12Bs35/26f (22. Juni 2026, Privatanklage nach § 111 StGB als Medieninhaltsdelikt) ist der Betrag von 307,60 Euro im Kostenantrag verzeichnet; entschieden wurde nur über Ersatz für eine Replik und zwei Eingaben, das ist keine Bestätigung des Gerichts.

## Spannungen

Keine eigene Spannung geführt; die Wertungsfragen stehen unter ‚Annahmen‘.

## Befunde

* **Befund:** Die Verteidigung in Offizialsachen ist in TP 4 nicht genannt; dafür gibt das Modul keinen Betrag, sondern ‚nicht geregelt‘ (`ratgStrafsachen_offizial`).
* **Befund:** Der Halbstundensatz der zweiten Instanz lässt zwei Lesarten zu: Hälfte des Anklagesatzes oder Hälfte des Eineinhalbfachen (`ratgStrafsachen_verhandlung`).

## Annahmen

* Bei der Kostenbeschwerde des Privatbeteiligten gilt Abschnitt I Z 4 lit d ‚sinngemäß‘: Ob der Höchstbetrag dann der volle Anklagesatz ist oder die Hälfte (wie sonst beim Privatbeteiligten), sagt der Text nicht; die Spanne reicht von der Hälfte bis zum ganzen Satz.
* Ob eine Eingabe unter TP 1 fällt, ist eine Eingabe (TP 4 I Z 3).
* ‚Die für Anklagen festgesetzte Entlohnung‘ ist die des Vergehens, um das es geht (bezirksgerichtlich oder nicht); bei selbständigen Anträgen nach dem Mediengesetz die nach Z 2.
* Ob eine Eingabe kurz und einfach ist, ist eine `Wertung`.
* Die Verurteilung nur wegen eines bezirksgerichtlichen Vergehens (Anm 3) betrifft nur den Kostenersatz.

## Nicht modelliert

* Zuschläge nach §§ 15, 16 und 19a, Einheitssatz (§ 23), Umsatzsteuer; die Kosten nach den §§ 381 ff. StPO (`StPO` für das Verfahren).
* Die Verteidigung in Offizialsachen und im Verfahren nach dem Verbandsverantwortlichkeitsgesetz: TP 4 nennt sie nicht; ob und wie dafür nach dem RATG abgerechnet wird, ist nicht gelesen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Anlage 1 TP 4 RATG (Strafsachen) | `ratgStrafsachen_anklage`, `ratgStrafsachen_verhandlung`, `ratgStrafsachen_anmerkung3`

namespace AustrianLawLean.RATG.Strafsachen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.RATG.Tariftabelle

/-- Der Gegenstand, nach dem sich der Satz für Anklagen richtet. -/
inductive Strafart where
  /-- Vergehen, die in die Zuständigkeit der Bezirksgerichte fallen. -/
  | bezirksgerichtlichesVergehen
  /-- Sonstige Vergehen; beim Privatbeteiligten auch Verbrechen. -/
  | sonstigesVergehenOderVerbrechen
  /-- Selbständige Anträge nach dem Mediengesetz (Z 2). -/
  | mediengesetzAntrag
  deriving DecidableEq, Repr

inductive Vertretung where
  /-- Privatanklage oder Antrag nach dem Mediengesetz, auf Kläger- oder Beschuldigtenseite. -/
  | privatanklageOderMediengesetz
  | privatbeteiligte
  | verteidigungInOffizialsache
  deriving DecidableEq, Repr

inductive Leistung where
  | anklage
  | eingabe (kurzUndEinfach : Wertung) (folgeantrag20 unterTarifpost1 : Bool)
  | rechtsmittelanmeldung
  | beschwerdeEinspruchWiedereinsetzungWiederaufnahme
  | berufungsausfuehrungOderNichtigkeit
  | kostenbeschwerde (streitwert : Nat)
  | hauptverhandlungOderBeweisaufnahme (minuten : Nat)
  | verhandlungZweiterInstanz (minuten : Nat)
  deriving DecidableEq, Repr

/-- Der Satz für Anklagen (Grundzahl des Textes).
@key 10002143/anl1/z1/lita
@key 10002143/anl1/z1/litb
@key 10002143/anl1/z2/satz1 -/
def anklageGrund : Strafart → Nat
  | .bezirksgerichtlichesVergehen => 12310
  | .sonstigesVergehenOderVerbrechen => 20520
  | .mediengesetzAntrag => 20520

/-- Die Zahl der weiteren begonnenen halben Stunden nach der ersten. -/
def weitereHalbstunden (minuten : Nat) : Nat := (minuten - 30 + 29) / 30

/-- Die Entlohnung des Abschnitts I, ohne Halbierung, aus dem Anklagesatz `a` (in Cent). Die Kostenbeschwerde braucht TP 2.
@key 10002143/anl1/z3/satz1
@key 10002143/anl1/z4/lita
@key 10002143/anl1/z4/litb
@key 10002143/anl1/z4/litc
@key 10002143/anl1/z4/litd
@key 10002143/anl1/z4/s1
@key 10002143/anl1/z6
@key 10002143/anl1/z5/satz1 -/
def abschnittI (tag : Datum) (a : Nat) : Leistung → Option Spanne
  | .anklage => some (genau a)
  | .eingabe kurz folge _ =>
    if folge then some ((genau a).anteil 1 2)
    else
      match kurz with
      | .ja => some ((genau a).anteil 1 2)
      | .nein => some (genau a)
      | .offen => some (((genau a).anteil 1 2).huelle (genau a))
  | .rechtsmittelanmeldung => some ((genau a).anteil 1 10)
  | .beschwerdeEinspruchWiedereinsetzungWiederaufnahme => some (genau a)
  | .berufungsausfuehrungOderNichtigkeit => some ((genau a).anteil 3 2)
  | .kostenbeschwerde streit => (ansatz tag .tp2 streit false).map (Spanne.deckel a)
  | .hauptverhandlungOderBeweisaufnahme m =>
    some ((genau a).plus (((genau a).anteil 1 2).mal (weitereHalbstunden m)))
  | .verhandlungZweiterInstanz m =>
    let halbe := ((genau a).anteil 1 2).huelle ((genau a).anteil 3 4)
    some (((genau a).anteil 3 2).plus (halbe.mal (weitereHalbstunden m)))

/-- TP 4: die Entlohnung je Leistung. Privatbeteiligte: die Hälfte. Die Kostenbeschwerde nach Z 4 lit d sinngemäß nach TP 2 (OLG Linz
    7Bs100/26v, OLG Wien 17Bs128/26m); ihr Höchstbetrag liegt zwischen der Hälfte und dem ganzen Anklagesatz. Eine Eingabe, die unter
    TP 1 fällt, wird nicht nach TP 4 entlohnt. Verteidigung in Offizialsachen und Privatbeteiligte nach dem Mediengesetz: nicht
    geregelt.
@key 10002143/anl1/lita
@key 10002143/anl1/litb -/
def entgelt (tag : Datum) (v : Vertretung) (art : Strafart) (l : Leistung) : Entlohnung :=
  match fassungAm tag with
  | none => .vorDerFassung
  | some f =>
    let a := betrag f (anklageGrund art)
    match v, art with
    | .verteidigungInOffizialsache, _ => .nichtGeregelt
    | .privatbeteiligte, .mediengesetzAntrag => .nichtGeregelt
    | _, _ =>
      match l with
      | .eingabe _ _ true => .andereTarifpost
      | _ =>
        match abschnittI tag a l with
        | none => .vorDerFassung
        | some s =>
          match v with
          | .privatbeteiligte =>
            match l with
            | .kostenbeschwerde _ => .betrag ((s.deckel ((genau a).anteil 1 2).unten).huelle s)
            | _ => .betrag (s.anteil 1 2)
          | _ => .betrag s

/-- TP 4 Anm 3: Wer wegen eines Verbrechens oder eines nicht bezirksgerichtlichen Vergehens angeklagt war und nur eines
    bezirksgerichtlichen Vergehens schuldig erkannt wird, erhält im Kostenersatzverfahren nur den Satz lit a.
@key 10002143/anl1/z3/lita -/
def satzImKostenersatz (angeklagt : Strafart) (nurBezirksgerichtlichSchuldig : Bool) : Strafart :=
  if angeklagt = .sonstigesVergehenOderVerbrechen ∧ nurBezirksgerichtlichSchuldig then .bezirksgerichtlichesVergehen
  else angeklagt

/-- Anm 1: Zuwarten über 30 Minuten, je begonnene weitere halbe Stunde 6 Euro (lit a) oder 11,90 Euro (lit b und Mediengesetz) in den
    Zahlen des Textes; die Beratung des Gerichtshofs zählt mit.
@key 10002143/anl1/z1/satz1 -/
def wartezeit (tag : Datum) (art : Strafart) (minuten : Nat) : Option Nat :=
  (fassungAm tag).map fun f =>
    betrag f (if art = .bezirksgerichtlichesVergehen then 600 else 1190) * weitereHalbstunden minuten

/-- Anm 2: erschienen und von der Abberaumung nicht rechtzeitig verständigt oder mangels Zustellausweises nicht abgehalten. -/
def abberaumt (tag : Datum) (art : Strafart) (erschienen nichtRechtzeitigVerstaendigt ohneZustellausweis : Bool) :
    Option Nat :=
  if !(erschienen && (nichtRechtzeitigVerstaendigt || ohneZustellausweis)) then some 0
  else (fassungAm tag).map fun f => betrag f (if art = .bezirksgerichtlichesVergehen then 1190 else 2330)

/-! ## Sätze -/

/-- Die Anklagesätze 2026: 184,60 und 307,60 Euro; der Privatbeteiligte die Hälfte, die Rechtsmittelanmeldung ein Zehntel. -/
theorem ratgStrafsachen_anklage :
    entgelt ⟨2026, 3, 10⟩ .privatanklageOderMediengesetz .bezirksgerichtlichesVergehen .anklage = .betrag (genau 18460) ∧
      entgelt ⟨2026, 3, 10⟩ .privatanklageOderMediengesetz .sonstigesVergehenOderVerbrechen .anklage = .betrag (genau 30760) ∧
      entgelt ⟨2026, 3, 10⟩ .privatbeteiligte .bezirksgerichtlichesVergehen .anklage = .betrag (genau 9230) ∧
      entgelt ⟨2026, 3, 10⟩ .privatanklageOderMediengesetz .sonstigesVergehenOderVerbrechen .rechtsmittelanmeldung =
        .betrag (genau 3080) ∧
      entgelt ⟨2026, 3, 10⟩ .privatanklageOderMediengesetz .sonstigesVergehenOderVerbrechen (.eingabe .offen false false) =
        .betrag ⟨15380, 30760⟩ := by decide +kernel

/-- Hauptverhandlung: 30 Minuten einfach, 31 Minuten mit einer halben mehr; in zweiter Instanz zwei Lesarten. -/
theorem ratgStrafsachen_verhandlung :
    entgelt ⟨2026, 3, 10⟩ .privatanklageOderMediengesetz .sonstigesVergehenOderVerbrechen
        (.hauptverhandlungOderBeweisaufnahme 30) = .betrag (genau 30760) ∧
      entgelt ⟨2026, 3, 10⟩ .privatanklageOderMediengesetz .sonstigesVergehenOderVerbrechen
        (.hauptverhandlungOderBeweisaufnahme 31) = .betrag (genau 46140) ∧
      entgelt ⟨2026, 3, 10⟩ .privatanklageOderMediengesetz .sonstigesVergehenOderVerbrechen
        (.verhandlungZweiterInstanz 60) = .betrag ⟨61520, 69210⟩ := by decide +kernel

/-- Verurteilung nur wegen eines bezirksgerichtlichen Vergehens. -/
theorem ratgStrafsachen_anmerkung3 :
    satzImKostenersatz .sonstigesVergehenOderVerbrechen true = .bezirksgerichtlichesVergehen ∧
      satzImKostenersatz .sonstigesVergehenOderVerbrechen false = .sonstigesVergehenOderVerbrechen ∧
      satzImKostenersatz .mediengesetzAntrag true = .mediengesetzAntrag := by decide

theorem ratgStrafsachen_offizial :
    entgelt ⟨2026, 3, 10⟩ .verteidigungInOffizialsache .sonstigesVergehenOderVerbrechen .anklage = .nichtGeregelt ∧
      entgelt ⟨2026, 3, 10⟩ .privatbeteiligte .mediengesetzAntrag .anklage = .nichtGeregelt ∧
      entgelt ⟨2004, 1, 1⟩ .verteidigungInOffizialsache .sonstigesVergehenOderVerbrechen .anklage = .vorDerFassung ∧
      entgelt ⟨2026, 3, 10⟩ .privatanklageOderMediengesetz .sonstigesVergehenOderVerbrechen (.eingabe .nein false true) =
        .andereTarifpost ∧
      entgelt ⟨2026, 3, 10⟩ .privatbeteiligte .bezirksgerichtlichesVergehen (.eingabe .nein true true) = .andereTarifpost := by
  decide +kernel

/-- Die Kostenbeschwerde des Privatbeteiligten an einer großen Grundlage: zwischen der Hälfte und dem ganzen Anklagesatz. -/
theorem ratgStrafsachen_kostenbeschwerde :
    entgelt ⟨2026, 3, 10⟩ .privatbeteiligte .sonstigesVergehenOderVerbrechen (.kostenbeschwerde 100000000) = .betrag ⟨15380, 30760⟩ ∧
      entgelt ⟨2026, 3, 10⟩ .privatbeteiligte .bezirksgerichtlichesVergehen (.kostenbeschwerde 100000000) = .betrag ⟨9230, 18460⟩ ∧
      entgelt ⟨2026, 3, 10⟩ .privatbeteiligte .sonstigesVergehenOderVerbrechen (.kostenbeschwerde 598606) = .betrag (genau 13020) ∧
      entgelt ⟨2026, 3, 10⟩ .privatanklageOderMediengesetz .sonstigesVergehenOderVerbrechen (.kostenbeschwerde 100000000) =
        .betrag (genau 30760) := by
  decide +kernel

/-- Gegenprobe OLG Linz 7Bs100/26v (10. Juni 2026): kurze Eingabe des Privatbeteiligten 76,90, halbe Stunde Hauptverhandlung
    153,80, Kostenbeschwerde bei 100,23 Euro 35,10. -/
theorem ratgStrafsachen_gegenprobe :
    entgelt ⟨2026, 3, 3⟩ .privatbeteiligte .sonstigesVergehenOderVerbrechen (.eingabe .ja false false) = .betrag (genau 7690) ∧
      entgelt ⟨2026, 3, 3⟩ .privatbeteiligte .sonstigesVergehenOderVerbrechen (.hauptverhandlungOderBeweisaufnahme 30) =
        .betrag (genau 15380) ∧
      entgelt ⟨2026, 3, 16⟩ .privatbeteiligte .sonstigesVergehenOderVerbrechen (.kostenbeschwerde 10023) = .betrag (genau 3510) := by
  decide +kernel

/-- Wartezeit und Abberaumung an den Grenzen. -/
theorem ratgStrafsachen_warten :
    wartezeit ⟨2026, 3, 10⟩ .bezirksgerichtlichesVergehen 30 = some 0 ∧
      wartezeit ⟨2026, 3, 10⟩ .bezirksgerichtlichesVergehen 31 = some 920 ∧
      wartezeit ⟨2026, 3, 10⟩ .sonstigesVergehenOderVerbrechen 61 = some 3580 ∧
      abberaumt ⟨2026, 3, 10⟩ .bezirksgerichtlichesVergehen true true false = some 1790 ∧
      abberaumt ⟨2026, 3, 10⟩ .sonstigesVergehenOderVerbrechen true false true = some 3510 ∧
      abberaumt ⟨2026, 3, 10⟩ .sonstigesVergehenOderVerbrechen false true true = some 0 := by decide +kernel

/-- Jede Leistung nach Abschnitt I für beide Vergehensarten (Stand 2026). -/
theorem ratgStrafsachen_alle :
    ([Strafart.bezirksgerichtlichesVergehen, .sonstigesVergehenOderVerbrechen, .mediengesetzAntrag].map fun a =>
      ([Leistung.anklage, .eingabe .ja false false, .eingabe .nein false false, .eingabe .nein true false, .rechtsmittelanmeldung,
        .beschwerdeEinspruchWiedereinsetzungWiederaufnahme, .berufungsausfuehrungOderNichtigkeit, .kostenbeschwerde 500000,
        .kostenbeschwerde 100000000, .hauptverhandlungOderBeweisaufnahme 90, .verhandlungZweiterInstanz 31] : List Leistung).map fun l =>
        entgelt ⟨2026, 3, 10⟩ .privatanklageOderMediengesetz a l) =
      [[.betrag (genau 18460), .betrag (genau 9230), .betrag (genau 18460), .betrag (genau 9230), .betrag (genau 1850), .betrag (genau 18460),
          .betrag (genau 27690), .betrag (genau 10460), .betrag (genau 18460), .betrag (genau 36920), .betrag ⟨36920, 41540⟩],
        [.betrag (genau 30760), .betrag (genau 15380), .betrag (genau 30760), .betrag (genau 15380), .betrag (genau 3080), .betrag (genau 30760),
          .betrag (genau 46140), .betrag (genau 10460), .betrag (genau 30760), .betrag (genau 61520), .betrag ⟨61520, 69210⟩],
        [.betrag (genau 30760), .betrag (genau 15380), .betrag (genau 30760), .betrag (genau 15380), .betrag (genau 3080), .betrag (genau 30760),
          .betrag (genau 46140), .betrag (genau 10460), .betrag (genau 30760), .betrag (genau 61520), .betrag ⟨61520, 69210⟩]] := by
  decide +kernel

/-- Privatbeteiligte: die Hälfte, die Kostenbeschwerde bei kleinem Streitwert voll; Wartezeit und Abberaumung je Art. -/
theorem ratgStrafsachen_privatbeteiligte :
    entgelt ⟨2026, 3, 10⟩ .privatbeteiligte .sonstigesVergehenOderVerbrechen (.eingabe .ja false false) = .betrag (genau 7690) ∧
      entgelt ⟨2026, 3, 10⟩ .privatbeteiligte .sonstigesVergehenOderVerbrechen (.hauptverhandlungOderBeweisaufnahme 30) =
        .betrag (genau 15380) ∧
      entgelt ⟨2026, 3, 10⟩ .privatbeteiligte .sonstigesVergehenOderVerbrechen (.kostenbeschwerde 10023) = .betrag (genau 3510) ∧
      entgelt ⟨2004, 1, 1⟩ .privatbeteiligte .sonstigesVergehenOderVerbrechen .anklage = .vorDerFassung ∧
      wartezeit ⟨2026, 3, 10⟩ .mediengesetzAntrag 31 = some 1790 ∧ wartezeit ⟨2026, 3, 10⟩ .sonstigesVergehenOderVerbrechen 91 = some 5370 ∧
      abberaumt ⟨2026, 3, 10⟩ .mediengesetzAntrag true true true = some 3510 ∧
      abberaumt ⟨2026, 3, 10⟩ .bezirksgerichtlichesVergehen true false true = some 1790 ∧
      abberaumt ⟨2026, 3, 10⟩ .bezirksgerichtlichesVergehen true false false = some 0 ∧
      abberaumt ⟨2004, 1, 1⟩ .bezirksgerichtlichesVergehen true true true = none := by decide +kernel

/-- Die Grundzahlen des Gesetzestextes (Leistung 2006): Anklagesätze, Wartezeit und Abberaumung. -/
theorem ratgStrafsachen_textzahlen :
    [Strafart.bezirksgerichtlichesVergehen, .sonstigesVergehenOderVerbrechen, .mediengesetzAntrag].map anklageGrund =
        [12310, 20520, 20520] ∧
      wartezeit ⟨2006, 1, 1⟩ .bezirksgerichtlichesVergehen 31 = some 600 ∧
      wartezeit ⟨2006, 1, 1⟩ .sonstigesVergehenOderVerbrechen 31 = some 1190 ∧
      abberaumt ⟨2006, 1, 1⟩ .bezirksgerichtlichesVergehen true true true = some 1190 ∧
      abberaumt ⟨2006, 1, 1⟩ .sonstigesVergehenOderVerbrechen true true true = some 2330 ∧
      entgelt ⟨2006, 1, 1⟩ .privatanklageOderMediengesetz .bezirksgerichtlichesVergehen (.kostenbeschwerde 100000000) =
        .betrag (genau 12310) := by decide +kernel

end AustrianLawLean.RATG.Strafsachen

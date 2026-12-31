import AustrianLawLean.Grundlagen.Datum

/-!
# Kärntner Fleischuntersuchungsgebührenverordnung: Gebühren, Zuschläge und Aufwandersätze 2026 (§§ 1 bis 6)

Fassung: RIS, Landesrecht Kärnten, Gesetzesnummer `20000275`, abgefragt am 30. Dezember 2026 (Stichtag 31. Dezember 2026).
Fassung: § 1 (`LKT40020837`), § 3 (`LKT40020838`), § 4 (`LKT40020839`), § 5 (`LKT40020840`), § 6 (`LKT40020841`), je ab 1. Jänner 2026,
§ 2 (`LKT40010444`), ab 19. Jänner 2016.

Keine Rechtsauskunft. Siehe README.

## Zitate (wörtlich aus dem RIS)

* **§ 2 Abs 1 Kärntner Fleischuntersuchungsgebührenverordnung:** „Wenn die Schlachttier- und Fleischuntersuchung oder die Trichinenuntersuchung über ausdrückliches Verlangen des Verfügungsberechtigten oder Betriebsinhabers zu folgenden Zeiten durchgeführt werden muss, so erhöhen sich die Gebühren an Samstagen um 50 vH und an Sonntag und Feiertagen sowie an Werktagen zwischen 19:00 und 6:00 um 100 vH.“
* **§ 3 Abs 2:** „Diese Gebühren sind nicht zu entrichten, wenn die Überprüfung die ursprüngliche Beurteilung des Aufsichtsorgans nicht bestätigt. In diesem Falle sind diese Gebühren von der Ausgleichskasse zu tragen.“
* **§ 6 Abs 4:** „Für Tätigkeiten in Betrieben gemäß § 64 Abs. 4 LMSVG ist kein Kilometergeld zu vergüten.“

## Rechtsprechung

Keine Entscheidung zu dieser Verordnung gefunden: Abfragen im RIS vom 31. Dezember 2026 mit den Stichwörtern Fleischuntersuchungsgebühr,
Fleischuntersuchungsgebühren und Fleischuntersuchungsgebührengesetz (VwGH, nur Rechtssätze).

## Geltungsbeginn

Die Beträge des § 1 und der §§ 3 bis 6 gelten in dieser Fassung seit dem 1. Jänner 2026; gerechnet sind sie für das Jahr 2026
(`betraegeGelten`). Die Verordnung wurde in den Vorjahren jeweils zum 1. Jänner geändert. Für davor und ab dem 1. Jänner 2027 geben
die Funktionen mit Stichtag `nichtImModell`. Eine Verordnung mit Beträgen ab 1. Jänner 2027 wurde im RIS (Landesgesetzblatt authentisch,
Abfrage vom 31. Dezember 2026) nicht gefunden.

## Befunde

* **Jede Zeile der Tabellen ist die Summe aus Grundgebühr und Ausgleichskassenzuschlag (`gebuehr_ist_summe`).**
* **Die Kontrolluntersuchung im Betrieb kostet je Tag höchstens 150,78 Euro (`kontrolle_hoechstens`).** Schon die vierte angefangene
  Viertelstunde erreicht diesen Betrag, weil vier mal 37,70 Euro 150,80 Euro wären.
* **Samstagnacht ist offen (`zuschlag`).** Nach § 2 Abs 1 passen dort 50 Prozent für den Samstag und 100 Prozent für den Werktag
  zwischen 19:00 und 6:00 Uhr.
* **Große Schlachtstätten zahlen je Tier weniger (`jeTier`):** ab 10 Rindern, 20 Kälbern, Schafen, Ziegen, Stück Zuchtwild oder
  Wildhuftieren, 25 Schweinen je Stunde im Durchschnitt. Ausnahme: Reh-, Gams-, Muffel- und Damwild zahlen dort mehr
  (6,70 statt 4,74 Euro), weil § 1 Abs 2 alle Wildhuftiere in eine Zeile nimmt.

**Annahmen (Lesarten):** (1) Die Stundenleistung wird je Tierart geprüft; Eingabe ist die Leistung bei der jeweiligen Art. (2) Für
Einhufer (in der Schwelle nicht genannt) und Ferkel (bei Schweinen oder Schafen zu zählen) ist zwischen den Schwellen `offen`.
(3) Die Basisgebühr nach § 1 Abs 1 lit a fällt auch in großen Schlachtstätten an; § 1 Abs 2 ersetzt nur die Sätze je Tier. (4) Eine
halbierte Gebühr, die keinen ganzen Centbetrag ergibt, ist `offen` (keine Rundungsregel). (5) Die Hausschlachtung (§ 4 Abs 5) nennt nur
§ 1 Abs 1: in großen Schlachtstätten (§ 1 Abs 2) ist die Halbierung `offen`. (6) Für mehr als eine Probe derselben Art nennt § 4
Abs 6 und 7 keine Bezugseinheit: `offen`.

## Nicht modelliert

Die Trichinenuntersuchung in der Summe je Schlachtung (§ 1 Abs 1 lit c, Abs 2 lit b: die Bezugseinheit ist nicht genannt; die
Sätze stehen in `Posten`), Laborkosten und Kilometer nach § 2 Abs 3 und 4, § 4 Abs 3 und 4 (nochmalige Untersuchung, zwei
Tierärzte), § 4 Abs 1 und 2, § 6 Abs 2 und 3 (kürzester Weg, einmal je Tag), die zusätzliche Gebühr für den Zeitaufwand nach § 2 Abs 3 und § 7 (Inkrafttreten).

-/

-- Modultabelle: §§ 1 bis 6 Kärntner Fleischuntersuchungsgebührenverordnung | `gebuehr_ist_summe`, `kontrolle_hoechstens`, `ueberpruefung_unbestaetigt`

namespace AustrianLawLean.KrntFleischUG.Tarif

open AustrianLawLean.Grundlagen (Datum)

/-- Die Beträge sind für das Jahr 2026 gerechnet. -/
def betraegeGelten (stichtag : Datum) : Bool :=
  Datum.le ⟨2026, 1, 1⟩ stichtag && Datum.lt stichtag ⟨2027, 1, 1⟩

/-- Ergebnis einer Berechnung. -/
inductive Ergebnis where
  /-- Betrag in Cent. -/
  | betrag (cent : Nat)
  /-- Vom Text nicht geregelt. -/
  | offen
  /-- Der Bund setzt die Gebühr des Betriebs fest (§ 1 Abs 2 K-FlUGG, § 64 Abs 4 LMSVG): diese Verordnung rechnet sie nicht. -/
  | bundesverordnung
  /-- Das Datum liegt nicht im Jahr 2026. -/
  | nichtImModell
  deriving DecidableEq, Repr

/-- Ein Betrag dieser Verordnung nur, wenn sie zeitlich und sachlich gilt. -/
def nachVerordnung (stichtag : Datum) (bundesTarif : Bool) (e : Ergebnis) : Ergebnis :=
  if bundesTarif then .bundesverordnung
  else if betraegeGelten stichtag then e
  else .nichtImModell

/-- Die Zeilen der Gebührentabellen des § 1. -/
inductive Posten where
  | basis
  | einhuferRind
  | kalbZuchtwild
  | schwein
  | schafZiegeFerkel
  | gefluegelViertel
  | trichinenProbe
  | trichinenVerdauung
  | wildKlein
  | wildGross
  | kleinwildFischViertel
  | grossEinhuferRind
  | grossKalbSchweinWild
  | grossSchafZiegeFerkel
  | grossTrichinenProbe
  | grossTrichinenVerdauung
  | kontrollViertel
  | kontrollTag
  deriving DecidableEq, Repr

/-- Grundgebühr in Cent (Spalte GrG). -/
def grundgebuehr : Posten → Nat
  | .basis => 978
  | .einhuferRind => 897
  | .kalbZuchtwild => 587
  | .schwein => 587
  | .schafZiegeFerkel => 292
  | .gefluegelViertel => 2303
  | .trichinenProbe => 209
  | .trichinenVerdauung => 84
  | .wildKlein => 292
  | .wildGross => 590
  | .kleinwildFischViertel => 2303
  | .grossEinhuferRind => 670
  | .grossKalbSchweinWild => 433
  | .grossSchafZiegeFerkel => 224
  | .grossTrichinenProbe => 209
  | .grossTrichinenVerdauung => 84
  | .kontrollViertel => 1885
  | .kontrollTag => 7539

/-- Ausgleichskassenzuschlag in Cent (Spalte FUAKZ). -/
def zuschlagKasse : Posten → Nat
  | .basis => 419
  | .einhuferRind => 629
  | .kalbZuchtwild => 377
  | .schwein => 350
  | .schafZiegeFerkel => 196
  | .gefluegelViertel => 946
  | .trichinenProbe => 111
  | .trichinenVerdauung => 111
  | .wildKlein => 182
  | .wildGross => 350
  | .kleinwildFischViertel => 946
  | .grossEinhuferRind => 377
  | .grossKalbSchweinWild => 237
  | .grossSchafZiegeFerkel => 125
  | .grossTrichinenProbe => 111
  | .grossTrichinenVerdauung => 84
  | .kontrollViertel => 1885
  | .kontrollTag => 7539

/-- Die Gebühr in Cent (Spalte Gebühr der Tabellen). -/
def gebuehr : Posten → Nat
  | .basis => 1397
  | .einhuferRind => 1526
  | .kalbZuchtwild => 964
  | .schwein => 937
  | .schafZiegeFerkel => 488
  | .gefluegelViertel => 3249
  | .trichinenProbe => 320
  | .trichinenVerdauung => 195
  | .wildKlein => 474
  | .wildGross => 940
  | .kleinwildFischViertel => 3249
  | .grossEinhuferRind => 1047
  | .grossKalbSchweinWild => 670
  | .grossSchafZiegeFerkel => 349
  | .grossTrichinenProbe => 320
  | .grossTrichinenVerdauung => 168
  | .kontrollViertel => 3770
  | .kontrollTag => 15078

/-- In jeder Zeile der Verordnung ist die Gebühr die Summe aus Grundgebühr und Zuschlag. -/
theorem gebuehr_ist_summe (p : Posten) : grundgebuehr p + zuschlagKasse p = gebuehr p := by
  cases p <;> rfl

example : grundgebuehr .basis + zuschlagKasse .basis = 1397 := gebuehr_ist_summe .basis

/-- Tiere mit einem Satz je Tier (§ 1 Abs 1 lit b Z 1 bis 4, lit d Z 1 und 2). -/
inductive Tier where
  | rind
  | einhufer
  /-- Kalb bis 220 kg Lebendmasse; ein schwereres zählt als `rind`. -/
  | kalb
  | zuchtwild
  | schwein
  | schafZiege
  /-- Ferkel bis 30 kg Lebendmasse; ein schwereres zählt als `schwein`. -/
  | ferkel
  /-- Reh-, Gams-, Muffel- und Damwild. -/
  | rehGamsMuffelDam
  | schwarzRotwild
  deriving DecidableEq, Repr

/-- Der Posten des Tiers in kleinen Schlachtstätten. -/
def postenKlein : Tier → Posten
  | .rind => .einhuferRind
  | .einhufer => .einhuferRind
  | .kalb => .kalbZuchtwild
  | .zuchtwild => .kalbZuchtwild
  | .schwein => .schwein
  | .schafZiege => .schafZiegeFerkel
  | .ferkel => .schafZiegeFerkel
  | .rehGamsMuffelDam => .wildKlein
  | .schwarzRotwild => .wildGross

/-- Der Posten des Tiers in großen Schlachtstätten (§ 1 Abs 2 lit a). -/
def postenGross : Tier → Posten
  | .rind => .grossEinhuferRind
  | .einhufer => .grossEinhuferRind
  | .schafZiege => .grossSchafZiegeFerkel
  | .ferkel => .grossSchafZiegeFerkel
  | _ => .grossKalbSchweinWild

/-- Ist die Schwelle der durchschnittlichen Stundenleistung erreicht (§ 1 Abs 2)? `none`, wenn der Text sie für das Tier nicht klar
nennt. -/
def schwelleErreicht (tier : Tier) (jeStunde : Nat) : Option Bool :=
  match tier with
  | .rind => some (decide (10 ≤ jeStunde))
  | .kalb | .schafZiege | .zuchtwild | .rehGamsMuffelDam | .schwarzRotwild => some (decide (20 ≤ jeStunde))
  | .schwein => some (decide (25 ≤ jeStunde))
  | .einhufer => if jeStunde < 10 then some false else none
  | .ferkel => if jeStunde < 20 then some false else if 25 ≤ jeStunde then some true else none

/-- Gebühr je Tier ohne Basisgebühr und Trichinenuntersuchung. -/
def jeTier (stichtag : Datum) (bundesTarif : Bool) (tier : Tier) (jeStunde : Nat) : Ergebnis :=
  nachVerordnung stichtag bundesTarif <|
    match schwelleErreicht tier jeStunde with
    | some false => .betrag (gebuehr (postenKlein tier))
    | some true => .betrag (gebuehr (postenGross tier))
    | none => .offen

/-- Die Tatsachen einer Schlachtung. -/
structure Schlachtung where
  tier : Tier
  anzahl : Nat
  /-- Durchschnittliche Stundenleistung der Schlachtstätte bei dieser Tierart. -/
  jeStunde : Nat
  /-- § 1 Abs 4: Schlachttier- und Fleischuntersuchung durch dasselbe Organ. -/
  gleichesOrgan : Bool
  /-- § 4 Abs 5: Hausschlachtung, nur Fleischuntersuchung, Bedingungen erfüllt. -/
  hausschlachtungNurFleisch : Bool

/-- Basisgebühr je Schlachtung plus Gebühr je Tier (§ 1 Abs 1 lit a und b, Abs 2), ohne Trichinenuntersuchung. Bei verschiedenen
Organen (§ 1 Abs 4) ist die Aufteilung nicht klar: `offen`. Bei Wildhuftieren (§ 1 Abs 1 lit d, Fleischuntersuchung, keine
Schlachtung) sagt der Text nicht, ob die Basisgebühr anfällt: `offen`. Die Hausschlachtung (§ 4 Abs 5) halbiert. -/
def schlachtungGebuehr (stichtag : Datum) (bundesTarif : Bool) (s : Schlachtung) : Ergebnis :=
  match jeTier stichtag bundesTarif s.tier s.jeStunde with
  | .betrag t =>
      if s.anzahl = 0 || !s.gleichesOrgan || s.tier = .rehGamsMuffelDam || s.tier = .schwarzRotwild then .offen
      else
        let summe := gebuehr .basis + s.anzahl * t
        if !s.hausschlachtungNurFleisch then .betrag summe
        else if schwelleErreicht s.tier s.jeStunde = some true then .offen
        else if summe % 2 = 0 then .betrag (summe / 2) else .offen
  | e => e

/-- Zeitfenster des § 2 Abs 1. -/
inductive Zeitfenster where
  | werktagTag
  | samstagTag
  | samstagNacht
  | werktagNacht
  /-- Ein Samstag, der zugleich Feiertag ist. -/
  | samstagFeiertag
  | sonnOderFeiertag
  deriving DecidableEq, Repr

/-- Erhöhung in Prozent (§ 2 Abs 1), nur auf ausdrückliches Verlangen. Werktagnacht ist hier 19:00 bis 6:00 Uhr an den Tagen außer
Samstag. `none`: Samstagnacht und ein Feiertag am Samstag, dort passen beide Sätze. -/
def zuschlag (aufVerlangen : Bool) (fenster : Zeitfenster) : Option Nat :=
  if aufVerlangen = false then some 0
  else match fenster with
    | .werktagTag => some 0
    | .samstagTag => some 50
    | .samstagNacht => none
    | .werktagNacht => some 100
    | .samstagFeiertag => none
    | .sonnOderFeiertag => some 100

/-- Angefangene Viertelstunden. -/
def angefangeneViertel (minuten : Nat) : Nat := (minuten + 14) / 15

/-- Kontrolluntersuchung nach § 54 LMSVG im Betrieb (§ 1 Abs 3), für die Minuten eines Tages: 37,70 Euro je angefangener
Viertelstunde, höchstens 150,78 Euro je Tag. -/
def kontrolle (stichtag : Datum) (bundesTarif : Bool) (minutenAmTag : Nat) : Ergebnis :=
  nachVerordnung stichtag bundesTarif
    (.betrag (min (angefangeneViertel minutenAmTag * gebuehr .kontrollViertel) (gebuehr .kontrollTag)))

/-- Gebühr, wenn das Tier oder die Schlachtung mehr als eine halbe Stunde nach der angegebenen Zeit bereit ist (§ 2 Abs 2): in der
Höhe von § 1 Abs 3 Z 1 für den Zeitaufwand (Eingabe in Minuten). Über dem Tagesbetrag der Z 2 ist `offen`, ob er auch hier gilt. -/
def verspaetung (stichtag : Datum) (bundesTarif : Bool) (verspaetungMinuten zeitaufwandMinuten : Nat) : Ergebnis :=
  nachVerordnung stichtag bundesTarif <|
    if verspaetungMinuten ≤ 30 then .betrag 0
    else
      let b := angefangeneViertel zeitaufwandMinuten * gebuehr .kontrollViertel
      if b ≤ gebuehr .kontrollTag then .betrag b else .offen

/-- Gebühr für die Überprüfung des Befundes (§ 3; § 6 Abs 3 K-FlUGG): nur wenn die Erstbeurteilung bestätigt wird, 23,03 Euro je
angefangener Viertelstunde für Überprüfung und Gutachten, dazu Labor- und Kilometerkosten in Cent. -/
def ueberpruefungsGebuehr (stichtag : Datum) (bestaetigt : Bool) (pruefMinuten gutachtenMinuten laborCent kilometerCent : Nat) :
    Ergebnis :=
  nachVerordnung stichtag false <|
    if bestaetigt = false then .betrag 0
    else .betrag ((angefangeneViertel pruefMinuten + angefangeneViertel gutachtenMinuten) * 2303 + laborCent + kilometerCent)

/-- Wegentschädigung des Aufsichtsorgans (§ 6): je Kilometer das amtliche Kilometergeld (Eingabe in Cent) und 23 Cent Zuschlag für
den zeitlichen Mehraufwand; in Betrieben nach § 64 Abs 4 LMSVG entfällt nur das Kilometergeld (Abs 4). -/
def wegentschaedigung (stichtag : Datum) (betrieb64 : Bool) (kilometer amtlichCent : Nat) : Ergebnis :=
  nachVerordnung stichtag false <|
    .betrag (kilometer * ((if betrieb64 then 0 else amtlichCent) + 23))

/-- Aufwandersätze für Proben (§ 4 Abs 6 und 7) und Versandkosten (§ 5, höchstens einmal je Tag). -/
def probenAufwand (stichtag : Datum) (bakteriologisch tse : Nat) (selbstVersendet : Bool) : Ergebnis :=
  nachVerordnung stichtag false <|
    if 1 < bakteriologisch || 1 < tse then .offen
    else .betrag (bakteriologisch * 1370 + tse * 684 + if selbstVersendet then 767 else 0)

/-! ### Beispiele und Sätze -/

/-- Ein Rind in einer kleinen Schlachtstätte: 13,97 und 15,26 Euro. -/
example : schlachtungGebuehr ⟨2026, 3, 1⟩ false ⟨.rind, 1, 1, true, false⟩ = .betrag 2923 := by decide

/-- Ab zehn Rindern je Stunde 10,47 Euro je Tier, darunter 15,26 Euro. -/
example : jeTier ⟨2026, 3, 1⟩ false .rind 10 = .betrag 1047 ∧ jeTier ⟨2026, 3, 1⟩ false .rind 9 = .betrag 1526 := by decide

/-- Schweine ab 25 je Stunde, Kälber ab 20 je Stunde. -/
example : jeTier ⟨2026, 3, 1⟩ false .schwein 24 = .betrag 937 ∧ jeTier ⟨2026, 3, 1⟩ false .schwein 25 = .betrag 670
    ∧ jeTier ⟨2026, 3, 1⟩ false .kalb 19 = .betrag 964 ∧ jeTier ⟨2026, 3, 1⟩ false .kalb 20 = .betrag 670 := by decide

/-- Ferkel zwischen den Schwellen und Einhufer ab zehn sind `offen`. -/
example : jeTier ⟨2026, 3, 1⟩ false .ferkel 22 = .offen ∧ jeTier ⟨2026, 3, 1⟩ false .einhufer 10 = .offen := by decide

/-- 2025, 2027 und beim Bundestarif liefert die Funktion keinen Betrag. -/
example : jeTier ⟨2025, 12, 31⟩ false .rind 1 = .nichtImModell ∧ jeTier ⟨2027, 1, 1⟩ false .rind 1 = .nichtImModell
    ∧ jeTier ⟨2026, 3, 1⟩ true .rind 1 = .bundesverordnung := by decide

/-- Hausschlachtung: 9,37 und 13,97 Euro sind 23,34 Euro, die Hälfte 11,67 Euro; beim Rind (29,23 Euro) ist die Hälfte offen. -/
example : schlachtungGebuehr ⟨2026, 3, 1⟩ false ⟨.schwein, 1, 1, true, true⟩ = .betrag 1167
    ∧ schlachtungGebuehr ⟨2026, 3, 1⟩ false ⟨.rind, 1, 1, true, true⟩ = .offen
    ∧ schlachtungGebuehr ⟨2026, 3, 1⟩ false ⟨.rind, 1, 1, false, false⟩ = .offen
    ∧ schlachtungGebuehr ⟨2026, 3, 1⟩ false ⟨.schwein, 1, 25, true, true⟩ = .offen := by decide

/-- Reh in der großen Schlachtstätte 6,70 statt 4,74 Euro. -/
example : schlachtungGebuehr ⟨2026, 3, 1⟩ false ⟨.rehGamsMuffelDam, 1, 1, true, false⟩ = .offen := by decide

example : jeTier ⟨2026, 3, 1⟩ false .rehGamsMuffelDam 19 = .betrag 474
    ∧ jeTier ⟨2026, 3, 1⟩ false .rehGamsMuffelDam 20 = .betrag 670 := by decide

/-- Der Zuschlag je Zeitfenster; ohne ausdrückliches Verlangen keiner. -/
example : zuschlag true .samstagTag = some 50 ∧ zuschlag true .werktagNacht = some 100 ∧ zuschlag true .sonnOderFeiertag = some 100
    ∧ zuschlag true .samstagNacht = none ∧ zuschlag true .samstagFeiertag = none ∧ zuschlag false .sonnOderFeiertag = some 0 := by decide

/-- Die Kontrolle kostet an einem Tag nie mehr als 150,78 Euro. -/
theorem kontrolle_hoechstens (d : Datum) (b : Bool) (m c : Nat) (h : kontrolle d b m = .betrag c) : c ≤ 15078 := by
  unfold kontrolle nachVerordnung at h
  split at h
  · cases h
  · split at h
    · injection h with h
      subst h
      exact Nat.min_le_right _ _
    · cases h

example : (11310 : Nat) ≤ 15078 := kontrolle_hoechstens ⟨2026, 3, 1⟩ false 45 11310 (by decide)

/-- 45 Minuten 113,10 Euro, ab der 46. Minute der Tagesbetrag. -/
example : kontrolle ⟨2026, 3, 1⟩ false 45 = .betrag 11310 ∧ kontrolle ⟨2026, 3, 1⟩ false 46 = .betrag 15078 := by decide

/-- Eine halbe Stunde Verspätung kostet nichts, 31 Minuten mit 20 Minuten Zeitaufwand zwei Viertelstunden. -/
example : verspaetung ⟨2026, 3, 1⟩ false 30 20 = .betrag 0 ∧ verspaetung ⟨2026, 3, 1⟩ false 31 20 = .betrag 7540
    ∧ verspaetung ⟨2026, 3, 1⟩ false 90 60 = .offen := by decide

/-- Am 1. März 2026: Wird die Erstbeurteilung nicht bestätigt, zahlt der Verfügungsberechtigte nichts, gleich wie lange geprüft wurde. -/
theorem ueberpruefung_unbestaetigt (p g l k : Nat) :
    ueberpruefungsGebuehr ⟨2026, 3, 1⟩ false p g l k = .betrag 0 := by
  simp [ueberpruefungsGebuehr, nachVerordnung, betraegeGelten, Datum.le, Datum.lt]

example : ueberpruefungsGebuehr ⟨2026, 3, 1⟩ false 60 60 5000 100 = .betrag 0 := ueberpruefung_unbestaetigt _ _ _ _

/-- Bestätigt: je eine Viertelstunde Prüfung und Gutachten sind 46,06 Euro. -/
example : ueberpruefungsGebuehr ⟨2026, 3, 1⟩ true 15 15 0 0 = .betrag 4606 := by decide

/-- Zehn Kilometer bei 50 Cent amtlichem Kilometergeld: 7,30 Euro; im Betrieb nach § 64 Abs 4 LMSVG nur die 2,30 Euro Zuschlag. -/
example : wegentschaedigung ⟨2026, 3, 1⟩ false 10 50 = .betrag 730 ∧ wegentschaedigung ⟨2026, 3, 1⟩ true 10 50 = .betrag 230 := by
  decide

/-- Eine bakteriologische und eine TSE-Probe mit eigenem Versand: 13,70, 6,84 und 7,67 Euro. -/
example : probenAufwand ⟨2026, 3, 1⟩ 1 1 true = .betrag 2821 ∧ probenAufwand ⟨2026, 3, 1⟩ 2 0 false = .offen := by decide

end AustrianLawLean.KrntFleischUG.Tarif

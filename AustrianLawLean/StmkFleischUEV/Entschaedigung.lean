import AustrianLawLean.Grundlagen.Datum

/-!
# Steiermärkische Fleischuntersuchungsentschädigungs-Verordnung 2024 (StFlUEV 2024): Entschädigung der Aufsichtsorgane (§§ 1 bis 3)

Fassung: RIS, Landesrecht Steiermark, Gesetzesnummer `20001780`, Stand 2. Jänner 2027 (Nachtabruf vom 1. Jänner 2027).
Fassung: § 1 (`LST40031672`), § 2 (`LST40035516`), § 3 (`LST40031674`), § 3a (`LST40035517`), § 4 (`LST40031675`), Anl. 1 (`LST40035518`), Anl. 2 (`LST40035519`).

§ 2 Abs 1
gilt in der Fassung LGBl Nr 119/2025 ab 1. Jänner 2026 (§ 3a Abs 2), die Anlagen 1 und 2 ebenso. Grundlage: § 7a des
Steiermärkischen Fleischuntersuchungsgebührengesetzes 2007 (LGBl Nr 5/2008, zuletzt LGBl Nr 66/2022); dieses Gesetz ist als
`StmkFleischUGG` in der Bibliothek. Die Verordnung regelt nur die Entschädigung der beauftragten amtlichen Tierärztinnen und
Tierärzte (Aufsichtsorgane, § 24 Abs 4 LMSVG), nicht die Gebühr der Betriebe; die Gebühr steht in der
`StmkFleischUGV` (StFlUGV 2024).

**Beträge in Cent.** Die Verordnung nennt Zeitentschädigungen je Stunde, minutengenau. Eine Zahl, die bei der Verrechnung
keine ganzen Cent ergibt, ist `offen`: der Text sagt nicht, wie gerundet wird.

**Lesarten (Annahmen):**
1. Samstage zählen nicht zu den „Werktagen“ des § 2 Abs 1 (dort stehen sie in Abs 2 gesondert). Ein Samstag wird deshalb nur
   mit Zuschlag vergütet, wenn der Unternehmer es ausdrücklich verlangt (Abs 2); ohne Verlangen gibt es keinen Satz (`offen`).
2. Ein Samstag, der zugleich Feiertag ist, zählt als Sonn- und Feiertag (100 %).
3. Die Zeitfenster sind Werktage (ohne Samstag) zwischen 5:30 und 19:30 Uhr (Kleinbetriebe und mobile Schlachtungen) bzw. 5:30 bis
   22:00 Uhr (Großbetriebe). Ein Werktag außerhalb wird nur mit Verlangen mit 100 % vergütet; ohne Verlangen fehlt der Satz (`offen`).
4. Die Zuschläge des Abs 2 gelten für die ganze Entschädigung der Untersuchung (Pauschale oder Zeitentschädigung).
5. Die Eingabe `einheiten` zählt die Untersuchungseinheiten nach § 2 Abs 1 Z 1 lit b und c in einem Schlachtvorgang.

Keine Rechtsauskunft. Siehe README.

## Zitate (wörtlich aus dem RIS)

* **§ 2 Abs 1 Z 1 lit b StFlUEV 2024:** „eine Pauschale für die erste Untersuchungseinheit nach der Steiermärkischen Fleischuntersuchungsgebühren-Verordnung 2024 in Höhe von 45,90 Euro, welche die Schlachttier- und Fleischuntersuchung, die Rüstzeit, Zeit für die Dokumentation und Trichinenprobenentnahme sowie den Versand der Trichinenproben enthält. Die Pauschale verkürzt sich um die Hälfte, falls entweder nur die Lebenduntersuchung oder nur die Fleischuntersuchung durchgeführt wird;“
* **§ 2 Abs 1 Z 1 lit c StFlUEV 2024:** „ab der zweiten bis zur sechsten Untersuchungseinheit eine Folgepauschale in Höhe von 12,00 Euro je weiterer Untersuchungseinheit;“
* **§ 2 Abs 1 Z 1 lit d StFlUEV 2024:** „für die Schlachttier- und Fleischuntersuchung von mehr als sechs Untersuchungseinheiten in einem Schlachtvorgang eine Entschädigung für den Zeitaufwand in Höhe von 98,60 Euro je Stunde (Verrechnung erfolgt minutengenau nach den tatsächlich angefallenen Minuten);“
* **§ 2 Abs 1 Z 2 lit a StFlUEV 2024:** „für den Zeitaufwand für die Schlachttier- und Fleischuntersuchung und alle nach Zeitgebühr zu verrechnenden Tätigkeiten in Höhe von 91,90 Euro je Stunde (Verrechnung erfolgt minutengenau nach den tatsächlich angefallenen Minuten);“
* **§ 2 Abs 2 Z 1 StFlUEV 2024:** „Für Untersuchungen an Samstagen zwischen 5:30 Uhr und 19:30 Uhr um 50 % und für Untersuchungen, die an Werktagen zwischen 19:30 Uhr und 5:30 Uhr sowie an Sonn- und Feiertagen durchgeführt werden, um 100 %;“

## Rechtsprechung

Keine Entscheidung gefunden: Titelabfrage im RIS-Index (VwGH, LVwG, VfGH) für „Steiermärkische Fleischuntersuchungsentschädigungs-Verordnung“,
ohne Norm-Abfrage.

## Geltungsbeginn

Die Beträge von § 2 Abs 1 gelten seit 1. Jänner 2026 (LGBl Nr 119/2025). Für 2025 und 2024 galten andere Beträge (LST40033516, LST40031673),
die hier nicht modelliert sind: die Funktionen geben `nichtImModell`. Für 2027 sind die Änderungen der Verordnung LGBl Nr 118/2026
(kundgemacht am 23. Dezember 2026) nicht gelesen: die Funktionen geben `offen`.

## Befunde

* **Ohne Verlangen gibt es für einen Samstag keinen Satz (`ohne_verlangen_offen`).** Der Text sagt nur, welcher Zuschlag gilt,
  wenn verlangt wird; für Sonn- und Feiertage und für Werktage außerhalb der Zeit gilt dasselbe wie hier (`offen`). Dies ist ein Befund, keine Rechtsfolge: Ob der Aufsichtsdienst dann überhaupt kommt, regelt er nicht.
* **Ein Werktag im Zeitfenster bekommt keinen Zuschlag (`stmk_werktag_innen_kein_zuschlag`).** Die Zeitfenster sind verschieden für
  Kleinbetriebe (19:30) und Großbetriebe (22:00); das zeigt `zeitfenster_unterscheiden`.

## Nicht modelliert

§ 2 Abs 1 Z 1 lit a und Z 3 lit a (Aufwandersatz nach Anlage 1, als PDF dokumentiert; nur die Anlage kennt die Beträge); Z 1 lit e (Probenentnahme:
ein Sechstel des Stundensatzes und 9,20 Euro je Probe; die Zeit je Probe ist im Text nicht als Maß gesetzt, deshalb offen); Z 1 lit f und Z 2 lit c (Rückstandsprobe 18,10 Euro)
und Z 1 lit h (Hygienekontrolle 155,00 Euro) sind pauschal und nur als Zahl in der Verordnung, nicht als eigene Funktion; Z 2 lit b und § 2 Abs 1
Z 3 lit c (Trichinen nach der Verdauungsmethode und gemeinsame Fleischuntersuchung nach einer mobilen Schlachtung) nicht modelliert;
die jährliche Anpassung der Beträge nach § 7a Abs 3 des Gesetzes (Verbraucherpreisindex, Kundmachung im Landesgesetzblatt); § 2 Abs 1 Z 1 lit g als eigene Funktion; § 3 (Inkrafttreten), § 3a (Novellen) und § 4 (Außerkrafttreten der Verordnung 2023) enthalten keine Rechtsfolge, die Beträge berechnen.

-/

-- Modultabelle: § 2 Abs 1 und 2 Steiermärkische Fleischuntersuchungsentschädigungs-Verordnung 2024 | `pauschaleGesamt`, `zeitentschaedigung`, `zuschlagProzent`

namespace AustrianLawLean.StmkFleischUEV.Entschaedigung

open AustrianLawLean.Grundlagen (Datum)

/-- Ergebnis einer Entschädigung in Cent. -/
inductive Ergebnis where
  /-- Betrag in Cent. -/
  | betrag (cent : Nat)
  /-- Mehr als sechs Einheiten: die Zeitentschädigung nach Z 1 lit d gilt, nicht die Pauschale. -/
  | zeitgebuehr
  /-- Der Text regelt diesen Fall nicht oder verlangt eine Rundung, die er nicht nennt. -/
  | offen
  /-- Das Datum liegt vor 2026: die Beträge dieser Fassung gelten nicht, die früheren sind nicht modelliert. -/
  | nichtImModell
  deriving DecidableEq, Repr

/-- Betriebsart nach § 2 Abs 1 (Z 1 Kleinbetriebe, Z 2 Großbetriebe, Z 3 mobile Schlachtungen).

@nicht-modelliert p1: Anwendungsbereich, nennt nur die Aufsichtsorgane nach § 24 Abs 4 LMSVG, keine Rechtsfolge für die Beträge

@nicht-modelliert p3: Inkrafttreten 1. Jänner 2024, von den Fassungen überholt; keine Rechenregel

@nicht-modelliert p3a/abs1: Inkrafttreten der Fassung LGBl Nr 149/2024, die Beträge 2025 sind nicht modelliert

@nicht-modelliert p4: Außerkrafttreten der Verordnung LGBl Nr 78/2023, keine Rechtsfolge für die Beträge

@nicht-modelliert anl1: Aufwandersatz nach Anlage 1 (Kleinbetrieb, Z 1 lit a; mobile Schlachtung, Z 3 lit a), als PDF dokumentiert, nur dort stehen die Beträge

@nicht-modelliert anl2: Trichinenuntersuchung nach der Verdauungsmethode nach Anlage 2, als PDF dokumentiert
-/
inductive Betriebsart where
  /-- Kleinbetrieb (Z 1). -/
  | kleinbetrieb
  /-- Großbetrieb (Z 2). -/
  | grossbetrieb
  /-- Mobile Schlachtung (Z 3). -/
  | mobil
  deriving DecidableEq, Repr

/-- Tagesart für den Zuschlag (§ 2 Abs 2). Samstag und Feiertag: Lesart 2. -/
inductive Tagesart where
  /-- Werktag, nicht Samstag. -/
  | werktag
  /-- Samstag (kein Feiertag). -/
  | samstag
  /-- Sonntag oder Feiertag. -/
  | sonnUndFeiertag
  deriving DecidableEq, Repr

/-- Ende des Zeitfensters am Werktag in Minuten seit Mitternacht: 19:30 Uhr für Klein- und mobile Betriebe, 22:00 Uhr für Großbetriebe. -/
def fensterEnde : Betriebsart → Nat
  | .kleinbetrieb => 1170
  | .grossbetrieb => 1320
  | .mobil => 1170

/-- Der Zuschlag in Prozent nach § 2 Abs 2 (Lesart 1 und 3). `verlangt`: der Unternehmer verlangt die Untersuchung ausdrücklich.
Werktag zwischen 5:30 Uhr und dem Fensterende: 0 % (Abs 1). Ohne Verlangen außerhalb: kein Satz (`none`).
Mit Verlangen: Samstag im Fenster 50 %; Werktag außerhalb und Sonn- und Feiertag 100 %; Samstag außerhalb kein Satz.

@key p2/abs2
-/
def zuschlagProzent (b : Betriebsart) (tag : Tagesart) (minuten : Nat) (verlangt : Bool) : Option Nat :=
  if tag = .werktag ∧ 330 ≤ minuten ∧ minuten < fensterEnde b then some 0
  else if verlangt = false then none
  else match tag with
    | .werktag => some 100
    | .sonnUndFeiertag => some 100
    | .samstag => if 330 ≤ minuten ∧ minuten < fensterEnde b then some 50 else none

/-- Werktags im Fenster gibt es keinen Zuschlag. -/
theorem stmk_werktag_innen_kein_zuschlag (b : Betriebsart) (m : Nat) (v : Bool)
    (h1 : 330 ≤ m) (h2 : m < fensterEnde b) :
    zuschlagProzent b .werktag m v = some 0 := by
  simp [zuschlagProzent, h1, h2]

/-- Ohne Verlangen hat ein Samstag keinen Satz, gleich zu welcher Zeit (Lesart 1). Für Sonn- und Feiertage und Werktage außerhalb der Zeit
gilt dasselbe nach Lesart 3 (ohne Verlangen kein Satz). -/
theorem ohne_verlangen_offen (b : Betriebsart) (m : Nat) :
    zuschlagProzent b .samstag m false = none := by
  simp [zuschlagProzent]

/-- Die Zeitfenster unterscheiden sich: um 20:00 Uhr werktags ist es im Großbetrieb noch ohne Zuschlag, im Kleinbetrieb mit 100 %
(nur bei Verlangen). -/
theorem zeitfenster_unterscheiden :
    zuschlagProzent .grossbetrieb .werktag 1200 true = some 0 ∧
    zuschlagProzent .kleinbetrieb .werktag 1200 true = some 100 := by
  decide

/-- Beispiel: Ein Samstag um 9 Uhr mit Verlangen im Kleinbetrieb: 50 %. Ein Samstag um 22:30 Uhr: kein Satz. -/
example : zuschlagProzent .kleinbetrieb .samstag 540 true = some 50 ∧
    zuschlagProzent .kleinbetrieb .samstag 1350 true = none := by
  decide

/-- Ein Zuschlag in Cent, nur wo der Betrag ohne Rest einen Prozentsatz trägt; sonst `offen`. -/
def mitZuschlag (p : Option Nat) (betrag : Nat) : Ergebnis :=
  match p with
  | none => .offen
  | some q => if (betrag * q) % 100 = 0 then .betrag (betrag + betrag * q / 100) else .offen

/-- Die Pauschale der ersten Einheit: 45,90 Euro, halb bei nur Lebend- oder nur Fleischuntersuchung (Z 1 lit b).

@key p2/abs1
-/
def erstePauschale (nurTeil : Bool) : Nat := if nurTeil then 2295 else 4590

/-- Die Pauschale für `einheiten` Untersuchungseinheiten eines Schlachtvorgangs in Cent, ohne Zuschläge:
erste Einheit plus 12,00 Euro je weitere Einheit bis zur sechsten (Z 1 lit b und c). -/
def pauschaleRoh (nurTeil : Bool) (einheiten : Nat) : Nat :=
  erstePauschale nurTeil + 1200 * (einheiten - 1)

/-- Beispiel: Zwei Einheiten, ganze Pauschale: 45,90 + 12,00 = 57,90 Euro; bei nur Fleischuntersuchung halb die erste Einheit. -/
example : pauschaleRoh false 2 = 5790 ∧ pauschaleRoh true 2 = 3495 := by
  decide

/-- Zwei Einheiten halbieren nur die erste Einheit, die Folgepauschale bleibt voll (Befund). -/
theorem pauschale_zwei_einheiten (nurTeil : Bool) :
    pauschaleRoh nurTeil 2 = erstePauschale nurTeil + 1200 := by
  simp [pauschaleRoh]

/-- Die Pauschale (Z 1 lit b und c) für einen Kleinbetrieb: bis sechs Einheiten, danach Zeitgebühr. Für Großbetriebe (Z 2) und
mobile Schlachtungen (Z 3) gibt es keine Pauschale in diesem Modell (`offen`; Z 2 nennt nur die Zeit, Z 3 eine halbe Pauschale
für die Fleischuntersuchung, nicht modelliert).

@key p2/abs1

@key p3a/abs2
-/
def pauschaleGesamt (stichtag : Datum) (b : Betriebsart) (tag : Tagesart) (minuten : Nat) (verlangt : Bool)
    (nurTeil : Bool) (einheiten : Nat) : Ergebnis :=
  if Datum.lt stichtag ⟨2026, 1, 1⟩ then .nichtImModell
  else if Datum.lt stichtag ⟨2027, 1, 1⟩ then
    if b ≠ .kleinbetrieb then .offen
    else if 6 < einheiten then .zeitgebuehr
    else if einheiten = 0 then .offen
    else mitZuschlag (zuschlagProzent b tag minuten verlangt) (pauschaleRoh nurTeil einheiten)
  else .offen

/-- Zeitentschädigung in Cent für `minuten` Minuten zu `satz` Cent je Stunde, nur bei ganzen Cent (Befund).

@key p2/abs1
-/
def zeitentschaedigung (satz minuten : Nat) : Ergebnis :=
  if (satz * minuten) % 60 = 0 then .betrag (satz * minuten / 60) else .offen

/-- Ein Zeitaufwand von 50 Minuten zu 98,60 Euro je Stunde ist `offen`, 30 Minuten ergeben 49,30 Euro. -/
example : zeitentschaedigung 9860 50 = .offen ∧ zeitentschaedigung 9860 30 = .betrag 4930 := by
  decide

/-- Eine Zeit ganzer Cent ist exakt; bei anderer Minutenzahl steht `offen` (Befund). -/
theorem zeit_exakt_oder_offen (satz minuten v : Nat)
    (h : zeitentschaedigung satz minuten = .betrag v) :
    (satz * minuten) % 60 = 0 ∧ v = satz * minuten / 60 := by
  unfold zeitentschaedigung at h
  split at h
  · rename_i hm
    cases h
    exact ⟨hm, rfl⟩
  · cases h

/-- Die Zeitentschädigung (Z 1 lit d für Kleinbetriebe und mobile Lebenduntersuchungen zu 98,60 Euro, Z 2 lit a für Großbetriebe zu 91,90 Euro)
mit Zuschlag, bei Zeiten nach dem Stichtag 2026.

@key p2/abs1
-/
def zeitSatz : Betriebsart → Nat
  | .kleinbetrieb => 9860
  | .grossbetrieb => 9190
  | .mobil => 9860

/-- Zeitentschädigung mit Zuschlag. Bei `.mobil` nur für die Lebenduntersuchung (Z 3 lit b); die Fleischuntersuchung wird dort mit
der halben Pauschale vergütet. Z 1 lit g nennt denselben Satz von 98,60 Euro. -/
def zeitGesamt (stichtag : Datum) (b : Betriebsart) (tag : Tagesart) (minuten : Nat) (verlangt : Bool)
    (dauer : Nat) : Ergebnis :=
  if Datum.lt stichtag ⟨2026, 1, 1⟩ then .nichtImModell
  else if Datum.lt stichtag ⟨2027, 1, 1⟩ then
    match zeitentschaedigung (zeitSatz b) dauer with
    | .betrag v => mitZuschlag (zuschlagProzent b tag minuten verlangt) v
    | _ => .offen
  else .offen

/-- Beispiel: 30 Minuten im Großbetrieb an einem Werktag um 9 Uhr: 45,95 Euro. Dieselbe Zeit an einem Samstag um 22:30 Uhr mit Verlangen: kein Satz. -/
example : zeitGesamt ⟨2026, 3, 2⟩ .grossbetrieb .werktag 540 false 30 = .betrag 4595 ∧
    zeitGesamt ⟨2026, 3, 7⟩ .grossbetrieb .samstag 1350 true 30 = .offen := by
  decide

/-- Vor 2026 sind die Beträge nicht im Modell, 2027 gilt die Änderung LGBl Nr 118/2026, die nicht gelesen ist. -/
example : pauschaleGesamt ⟨2025, 12, 31⟩ .kleinbetrieb .werktag 600 false false 1 = .nichtImModell ∧
    pauschaleGesamt ⟨2027, 1, 4⟩ .kleinbetrieb .werktag 600 false false 1 = .offen := by
  decide

/-- Sieben Einheiten im Kleinbetrieb sind keine Pauschale: die Zeitentschädigung gilt (Befund). Lesart: „mehr als sechs
Untersuchungseinheiten in einem Schlachtvorgang“ meint den ganzen Vorgang, nicht nur Einheit 7 aufwärts. -/
theorem sieben_einheiten_zeitgebuehr (tag : Tagesart) (m : Nat) (v : Bool) (n : Bool) :
    pauschaleGesamt ⟨2026, 3, 2⟩ .kleinbetrieb tag m v n 7 = .zeitgebuehr := by
  have h1 : Datum.lt ⟨2026, 3, 2⟩ ⟨2026, 1, 1⟩ = false := by decide
  have h2 : Datum.lt ⟨2026, 3, 2⟩ ⟨2027, 1, 1⟩ = true := by decide
  simp [pauschaleGesamt, h1, h2]

/-- Beispiel: Pauschale für drei Einheiten im Kleinbetrieb, Werktag um 10 Uhr: 45,90 + 2 · 12,00 = 69,90 Euro. -/
example : pauschaleGesamt ⟨2026, 3, 2⟩ .kleinbetrieb .werktag 600 false false 3 = .betrag 6990 := by
  decide

/-- Beispiel: Samstag um 9 Uhr mit Verlangen: 45,90 Euro plus 50 % = 68,85 Euro. Ohne Verlangen: `offen`. -/
example : pauschaleGesamt ⟨2026, 3, 7⟩ .kleinbetrieb .samstag 540 true false 1 = .betrag 6885 ∧
    pauschaleGesamt ⟨2026, 3, 7⟩ .kleinbetrieb .samstag 540 false false 1 = .offen := by
  decide

example : zuschlagProzent .kleinbetrieb .werktag 600 false = some 0 :=
  stmk_werktag_innen_kein_zuschlag .kleinbetrieb 600 false (by decide) (by decide)
example : zuschlagProzent .kleinbetrieb .samstag 600 false = none := ohne_verlangen_offen .kleinbetrieb 600
example : pauschaleRoh false 2 = erstePauschale false + 1200 := pauschale_zwei_einheiten false
example : (6000 * 30) % 60 = 0 ∧ 3000 = 6000 * 30 / 60 := zeit_exakt_oder_offen 6000 30 3000 (by decide)
example : pauschaleGesamt ⟨2026, 3, 2⟩ .kleinbetrieb .werktag 600 false false 7 = .zeitgebuehr :=
  sieben_einheiten_zeitgebuehr .werktag 600 false false

end AustrianLawLean.StmkFleischUEV.Entschaedigung

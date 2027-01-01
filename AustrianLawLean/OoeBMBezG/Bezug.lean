import AustrianLawLean.Grundlagen.Wertung

/-!
# Oö. Bürgermeisterbezügegesetz 1992: Amtsbezug (§ 2 Abs 2, § 4 Abs 1), Funktionsdauer (§ 13 Abs 3), laufende Entschädigung (§§ 13, 14), einmalige Entschädigung (§ 12)

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Landesrecht Oberösterreich, Gesetzesnummer 10000344, Gesamttext in Kraft am 1. Jänner 2027
(Zwischenspeicher `.ris-cache/GF_LrOO_10000344_2027-01-01.html`).
Fassung (Dokumentnummern, RIS-Index): § 2 `LOO12008719` und § 4 `LOO12008721` (seit 1. Juli 1998), § 6 `LOO12008723` (seit
1. Juli 1998), § 12 `LOO12008729`, § 13 `LOO12008730`, § 14 `LOO12008731` (alle seit 1. Juli 1998).

Wörtlich (§ 2 Abs 2): „Der Amtsbezug beträgt in Gemeinden mit höchstens 500 Einwohnern 15%“ (dann die Stufen bis „mit mehr als
20.000 Einwohnern 130%“ des Gehaltes eines Gemeindebeamten der Allgemeinen Verwaltung, Dienstklasse VII, Gehaltsstufe 7).

Wörtlich (§ 14 Abs 2): „Die laufende Entschädigung beträgt nach einer Funktionsdauer (§ 13 Abs. 2 und 3) von zehn Jahren 50% der
Bemessungsgrundlage. Sie erhöht sich für jedes weitere Jahr der Funktionsdauer um 2% der Bemessungsgrundlage. Die laufende
Entschädigung darf 80% der Bemessungsgrundlage nicht übersteigen.“

Wörtlich (§ 13 Abs 3): „Bruchteile eines Jahres, wenn sie mindestens sechs Monate betragen, als ein volles Jahr zu rechnen;
andernfalls sind sie unberücksichtigt zu lassen.“

## Annahmen

* **Bezugsgehalt:** Der Amtsbezug ist ein Anteil am Gehalt des Gemeindebeamten der Dienstklasse VII, Gehaltsstufe 7 (§ 2 Abs 2,
  Gemeindebedienstetengesetz 1982). Das Gehalt ist eine Eingabe in Cent, einschließlich allfälliger Teuerungszulagen. Der Text
  nennt keinen Betrag.
* **Einwohnerzahl (§ 2 Abs 3):** Eingabe, die der Zahl der Personen mit Wohnsitz am Stichtag der letzten Gemeinderatswahl
  entspricht. Die Zahl gilt für die ganze Funktionsperiode.
* **Gehalt des Amtsleiters (§ 4 Abs 1):** Eingabe in Cent, einschließlich Leistungs- und Verwaltungsdienstzulagen und
  Teuerungszulagen (Gehaltsstufe 4 der höchsten Dienstklasse).
* **Funktionsdauer:** Eingabe in ganzen Monaten (§ 13 Abs 2 und 3). Die Rechnung rundet nach dem Wortlaut: ein Bruchteil von
  mindestens sechs Monaten zählt als volles Jahr, sonst gar nicht.
* **Rundung:** Das Gesetz regelt keine Rundung. Geht ein Betrag nicht ohne Rest in Cent auf, ist das Ergebnis `rundungOffen`.
* **‚Antrag‘ und ‚kein anderer Beruf‘ (§ 4 Abs 1):** Eingaben als Wertung, ohne Voreinstellung.
* **Einmalige Entschädigung (§ 12 Abs 3):** Die Funktionsdauer wird nach § 13 Abs 3 ermittelt (Satz „Für die Ermittlung der
  Funktionsdauer gilt § 13 Abs. 3 sinngemäß“).

## Geltungsbereich

Nach § 1 gilt das Gesetz nur für Bürgermeister, für die § 13 des Oö. Gemeinde-Bezügegesetzes 1998 gilt, für Bürgermeister, die
eine Erklärung nach § 14 dieses Gemeinde-Bezügegesetzes abgegeben haben, und für Personen, die am 1. Juli 1998 eine laufende
Entschädigung oder einen Versorgungsbezug nach diesem Gesetz beziehen. Die Funktionen prüfen diese Zugehörigkeit nicht; wer
nicht unter § 1 fällt, für den liefern sie keine Aussage über dieses Gesetz.

## Geltungsbeginn

Die Fassungen der §§ 2, 4, 12, 13 und 14 gelten nach dem RIS-Index seit 1. Juli 1998. Die Sätze der §§ 2 und 4 sind in dieser
Fassung gerechnet; für Stichtage davor ist nichts modelliert. Die Bemessung nach § 4 Abs 3 ist nicht modelliert
(siehe unten), deshalb rechnet dieses Modul die laufende Entschädigung nur mit der Bemessungsgrundlage, die der Aufrufer
einsetzt. Für die laufende Entschädigung nach Ausscheiden vor dem 1. Jänner 1989 gilt nach Art 2 Abs 3 des Übergangsrechts
der WV LGBl. Nr. 89/1992 früheres Recht, vor 1973 die festen Beträge des § 34 Abs 2: `laufendeCent` gibt dort `none`.

## Befunde

* Der Amtsbezug liegt für jede Einwohnerzahl zwischen 15 und 130 v.H. (`amtsbezugProzent_grenzen`). Dass er mit der
  Einwohnerzahl nicht sinkt, ist nicht bewiesen; geprüft sind beide Seiten jeder Stufengrenze (Beispiel unten).
* Die Funktionsdauer zählt in ganzen Jahren: Für die laufende Entschädigung reicht sie schon ab 114 Monaten (9 Jahre und
  6 Monate) (`funktionsdauer_ab_114_monaten`); der Anspruch verlangt zusätzlich den Antrag.
* Die laufende Entschädigung ist nie über 80 v.H. (`laufende_hoechstens_80`); sie erreicht 80 v.H. genau ab 25 Jahren (`laufende_80_ab_25`).

## Rechtsprechung

* Keine Rechtssätze zu §§ 2, 4, 12, 13 und 14 gefunden: Suche nach dem Titel Oö. Bürgermeisterbezügegesetz in Vwgh, Lvwg und
  Vfgh ergab keinen Treffer.

## Nicht modelliert

* § 4 Abs 3 (Bemessungsgrundlage aus dem Antragsamtsbezug: 72 Monate oder 36 Monate mit Abzug von zwei v.H. für jeden fehlenden
  Monat): Die Bezugszeit „auf diese Funktionsdauer fehlenden Monat“ ist nicht eindeutig; deshalb keine Rechnung (die Lesart
  bleibt offen).
* § 2 Abs 1 (entfallen) und § 2 Abs 3 Satz 2 (Änderung der Stufe mit der Angelobung): nicht gerechnet. § 3, § 5, § 7 bis § 11 (entfallen bzw. Übergangsrecht ohne eigene Rechnung).
* § 4 Abs 2 Satz 2 und 3: Für Bürgermeister mit Antragsbezug gilt § 7 mit zwölf statt drei Monaten, und für die laufende
  Entschädigung sind § 8 und § 9 Abs 1 des Pensionsgesetzes 1965 sinngemäß anzuwenden. `funktionsdauerReicht` und
  `laufendeProzent` prüfen das nicht.
* § 12 Abs 4 (Anweisung an die Verlassenschaft bei Tod) und § 12 Abs 5 (kein Verzicht auf die einmalige Entschädigung): nicht gerechnet, weil sie keine Höhe bestimmen.
* § 34 (Übergangsrecht für ein Ausscheiden vor 1973 mit festen Eurobeträgen und Stichtagen 1975): nicht gerechnet.
* § 13 Abs 1 Satz 2 und § 13 Abs 2 (Anrechnung früherer einmaliger Entschädigungen bei der Funktionsdauer): Eingabe der
  bereinigten Monate durch den Aufrufer.
* § 14 Abs 1 (Bemessungsgrundlage: Amtsbezug der Einwohnerzahl der letzten Gemeinde) und § 16 (neuerliche Wahl): Eingabe.
* § 15 (Anfall mit 65 Jahren, Unfähigkeit) und § 17 (Hinterbliebene): in `OoeBMBezG/Pension.lean`, nur teilweise.
-/

-- Modultabelle: § 2 Abs 2, § 4 Abs 1, § 12 Abs 3, § 13 Abs 1 und 3, § 14 Abs 2 OÖ BürgermeisterbezügeG 1992 | `amtsbezugProzent_grenzen`, `funktionsdauer_ab_114_monaten`, `laufende_hoechstens_80`

/-! ## Stellen ohne eigene Rechnung

@nicht-modelliert 10000344/p2/abs1: entfallene Bestimmung
@nicht-modelliert 10000344/p2/abs3: die Einwohnerzahl zum Stichtag ist anzugeben; der Wechsel der Stufe wird nicht berechnet
@nicht-modelliert 10000344/p4/abs1/satz2: welche Tätigkeiten neben dem Amt erlaubt bleiben, ist beim Merkmal „kein anderer Beruf“ anzugeben
@nicht-modelliert 10000344/p4/abs2: die Abweichungen für Antragsbezieher (zwölf Monate, Pensionsgesetz 1965) werden nicht berechnet
@nicht-modelliert 10000344/p4/abs3: ob der höhere Antragsbezug als Bemessungsgrundlage zählt, wird nicht berechnet; die Grundlage ist anzugeben
@nicht-modelliert 10000344/p12/abs2: eine Wiederwahl ohne Unterbrechung ist bei der Funktionsdauer anzugeben
@nicht-modelliert 10000344/p12/abs4: an die Verlassenschaft wird angewiesen; die Höhe ändert sich nicht
@nicht-modelliert 10000344/p12/abs5: auf die Entschädigung kann nicht verzichtet werden; keine Rechnung
@nicht-modelliert 10000344/p13/abs2: frühere Amtszeiten und schon abgegoltene Zeiten sind bei den Monaten anzugeben
@nicht-modelliert 10000344/p14/abs1: die Bemessungsgrundlage ist anzugeben
-/

namespace AustrianLawLean.OoeBMBezG.Bezug

open Grundlagen.Wertung

/-- Ergebnis einer Geldrechnung. `cent n`: der Betrag in Cent. `rundungOffen`: der Betrag geht nicht ohne Rest in Cent auf,
    und das Gesetz regelt keine Rundung. `nichtAnwendbar`: der Tatbestand der Norm liegt nicht vor. `offen`: eine
    Voraussetzung ist offen. -/
inductive Geld where
  | cent (betrag : Nat)
  | rundungOffen
  | nichtAnwendbar
  | offen
  deriving DecidableEq, Repr

/-- Anteil `hundertstelProzent / 10000` eines Betrags in Cent, nur wenn er ohne Rest aufgeht. Beispiel: 50 v.H. sind 5000. -/
def anteil (betrag hundertstelProzent : Nat) : Geld :=
  if (betrag * hundertstelProzent) % 10000 = 0 then .cent (betrag * hundertstelProzent / 10000) else .rundungOffen

/-- § 2 Abs 2: Amtsbezug in ganzen v.H. des Gehaltes eines Gemeindebeamten der Dienstklasse VII, Gehaltsstufe 7, nach der
    Einwohnerzahl (§ 2 Abs 3). Die Stufen sind inklusiv: bis 500, 501 bis 1.000, 1.001 bis 2.000, 2.001 bis 3.000, 3.001 bis
    4.000, 4.001 bis 5.000, 5.001 bis 7.000, 7.001 bis 9.000, 9.001 bis 11.000, 11.001 bis 13.000, 13.001 bis 15.000,
    15.001 bis 20.000 und über 20.000 Einwohner.
    @key 10000344/p2/abs2 -/
def amtsbezugProzent (einwohner : Nat) : Nat :=
  if einwohner ≤ 500 then 15
  else if einwohner ≤ 1000 then 25
  else if einwohner ≤ 2000 then 35
  else if einwohner ≤ 3000 then 45
  else if einwohner ≤ 4000 then 50
  else if einwohner ≤ 5000 then 55
  else if einwohner ≤ 7000 then 60
  else if einwohner ≤ 9000 then 70
  else if einwohner ≤ 11000 then 80
  else if einwohner ≤ 13000 then 100
  else if einwohner ≤ 15000 then 110
  else if einwohner ≤ 20000 then 120
  else 130

/-- Jede Gemeinde, gleich welcher Größe, liegt beim Amtsbezug zwischen 15 und 130 v.H. des Gehaltes (§ 2 Abs 2). -/
theorem amtsbezugProzent_grenzen (e : Nat) : 15 ≤ amtsbezugProzent e ∧ amtsbezugProzent e ≤ 130 := by
  unfold amtsbezugProzent
  repeat' split
  all_goals omega

example : [500, 501, 1000, 1001, 2000, 2001, 3000, 3001, 4000, 4001, 5000, 5001, 7000, 7001, 9000, 9001, 11000, 11001,
    13000, 13001, 15000, 15001, 20000, 20001].map amtsbezugProzent =
    [15, 25, 25, 35, 35, 45, 45, 50, 50, 55, 55, 60, 60, 70, 70, 80, 80, 100, 100, 110, 110, 120, 120, 130] := by
  decide

/-- Die Stufe von 35 auf 45 v.H. liegt zwischen 2.000 und 2.001 Einwohnern (§ 2 Abs 2). -/
theorem ooeBmbezg_amtsbezug_stufe_2001 : amtsbezugProzent 2000 = 35 ∧ amtsbezugProzent 2001 = 45 := by decide

/-- Amtsbezug in Cent bei dem Gehalt `gehaltCent` (Dienstklasse VII, Gehaltsstufe 7) und der Einwohnerzahl (§ 2 Abs 2). -/
def amtsbezugCent (gehaltCent einwohner : Nat) : Geld :=
  anteil gehaltCent (amtsbezugProzent einwohner * 100)

/-- Amtsbezug für einen Stichtag: die Fassung des § 2 gilt seit 1. Juli 1998 (RIS-Index). Davor gibt es kein Ergebnis (`none`),
    weil die früheren Fassungen hier nicht modelliert sind. `stichtagJahr` und `stichtagMonat` (1 bis 12) sind der Stichtag. -/
def amtsbezugCentStichtag (stichtagJahr stichtagMonat gehaltCent einwohner : Nat) : Option Geld :=
  if stichtagJahr < 1998 || (stichtagJahr = 1998 && stichtagMonat < 7) then none else some (amtsbezugCent gehaltCent einwohner)

example : amtsbezugCentStichtag 1997 12 100000 1000 = none ∧ amtsbezugCentStichtag 1998 6 100000 1000 = none ∧
    amtsbezugCentStichtag 1998 7 100000 1000 = some (.cent 25000) := by
  decide

/-- § 4 Abs 1: Bürgermeister einer Gemeinde mit mehr als 6.000 Einwohnern, ohne anderen Beruf mit Erwerbsabsicht, bekommen auf
    Antrag 125 v.H. des Gehaltes des Amtsleiters (höchste Dienstklasse, Gehaltsstufe 4). Ist die Gemeinde nicht größer als
    6.000, gilt die Vorschrift nicht (`nichtAnwendbar`). Die Wertungen sind `antrag` und `keinAnderer`; Funktionen in einer
    Partei, einer gesetzlichen Interessenvertretung oder Berufsvereinigung und die Verwaltung eigenen Vermögens gelten nicht als
    Beruf (§ 4 Abs 1 Satz 2).
    **Lesart:** `gehaltAmtsleiterCent` enthält die Zulagen, die 125 v.H. gelten also auch für sie. Der Wortlaut („125% des …
    Gehalts zuzüglich der entsprechenden … Zulagen“) lässt auch zu, die Zulagen unvervielfacht zuzuschlagen; der Satz
    `lesart_zulagen` zeigt den Unterschied an einem Beispiel.
    @key 10000344/p4/abs1/satz1 -/
def antragsBezugCent (einwohner gehaltAmtsleiterCent : Nat) (antrag keinAnderer : Wertung) : Geld :=
  if einwohner ≤ 6000 then .nichtAnwendbar
  else match Wertung.und antrag keinAnderer with
    | .ja => anteil gehaltAmtsleiterCent 12500
    | .nein => .nichtAnwendbar
    | .offen => .offen

/-- Die zwei Lesarten des § 4 Abs 1 gehen bei Gehalt 1.000 Euro und Zulagen 100 Euro auseinander. -/
theorem lesart_zulagen : antragsBezugCent 6001 (100000 + 10000) .ja .ja ≠ .cent (100000 * 12500 / 10000 + 10000) := by
  decide

/-- Die Sonderregel gilt nur für Gemeinden über 6.000 Einwohner: bei 6.000 gibt es keinen Antragsbezug. -/
example : antragsBezugCent 6000 100000 .ja .ja = .nichtAnwendbar ∧ antragsBezugCent 6001 100000 .ja .ja = .cent 125000 ∧
    antragsBezugCent 6001 100000 .nein .ja = .nichtAnwendbar ∧ antragsBezugCent 6001 100000 .ja .offen = .offen := by
  decide

/-- Funktionsdauer in ganzen Jahren nach § 13 Abs 3: Monate geteilt durch zwölf, plus ein Jahr, wenn der Bruchteil (Rest) mindestens
    sechs Monate beträgt. `monate` ist die Funktionsdauer in Monaten.
    @key 10000344/p13/abs3 -/
def vollerJahreFunktion (monate : Nat) : Nat :=
  monate / 12 + (if 6 ≤ monate % 12 then 1 else 0)

/-- § 13 Abs 1: Die laufende Entschädigung setzt eine Funktionsdauer von wenigstens zehn Jahren voraus. `ja`: die Funktionsdauer
    reicht dafür (die Voraussetzung ist erfüllt), `nein`: sie reicht nicht. Der Anspruch bleibt ein Antrag (§ 13 Abs 1).
    @key 10000344/p13/abs1 -/
def funktionsdauerReicht (monate : Nat) : Wertung :=
  if 10 ≤ vollerJahreFunktion monate then .ja else .nein

example : vollerJahreFunktion 113 = 9 ∧ vollerJahreFunktion 114 = 10 ∧ vollerJahreFunktion 119 = 10 ∧
    vollerJahreFunktion 120 = 10 := by
  decide

/-- Die Funktionsdauer von zehn Jahren reicht ab 114 Monaten (9 Jahre und 6 Monate), nicht erst ab 120 Monaten. -/
theorem funktionsdauer_ab_114_monaten (m : Nat) : funktionsdauerReicht m = .ja ↔ 114 ≤ m := by
  unfold funktionsdauerReicht vollerJahreFunktion
  by_cases h : 6 ≤ m % 12
  · simp only [h, ite_true]
    split <;> simp_all <;> omega
  · simp only [h, ite_false]
    split <;> simp_all <;> omega

example : funktionsdauerReicht 113 = .nein ∧ funktionsdauerReicht 114 = .ja := by
  decide

/-- § 14 Abs 2: laufende Entschädigung in v.H. der Bemessungsgrundlage. Nach zehn Jahren 50, je weiterem Jahr 2 mehr, höchstens
    80. Unter zehn Jahren gibt es keine laufende Entschädigung (`none`, § 13 Abs 1).
    @key 10000344/p14/abs2 -/
def laufendeProzent (jahre : Nat) : Option Nat :=
  if jahre < 10 then none else some (min 80 (50 + 2 * (jahre - 10)))

/-- Die laufende Entschädigung ist nie über 80 v.H. der Bemessungsgrundlage. -/
theorem laufende_hoechstens_80 (j p : Nat) (h : laufendeProzent j = some p) : p ≤ 80 := by
  unfold laufendeProzent at h
  split at h
  · cases h
  · cases h
    omega

/-- Die Höchstgrenze von 80 v.H. ist genau ab 25 vollen Jahren erreicht. -/
theorem laufende_80_ab_25 (j : Nat) : laufendeProzent j = some 80 ↔ 25 ≤ j := by
  unfold laufendeProzent
  split
  · constructor
    · intro h; cases h
    · intro h; omega
  · simp only [Option.some.injEq]
    omega

example : laufendeProzent 30 = some 80 := (laufende_80_ab_25 30).2 (by decide)

example : laufendeProzent 9 = none ∧ laufendeProzent 10 = some 50 ∧ laufendeProzent 11 = some 52 ∧
    laufendeProzent 24 = some 78 ∧ laufendeProzent 25 = some 80 ∧ laufendeProzent 40 = some 80 := by
  decide

/-- Laufende Entschädigung in Cent: der Prozentsatz des § 14 Abs 2 auf die Bemessungsgrundlage; geht sie nicht ohne Rest
    auf, `rundungOffen`; unter zehn Jahren `nichtAnwendbar`. Die Bemessungsgrundlage ist eine Eingabe (§ 14 Abs 1;
    § 4 Abs 3 nicht modelliert). Bei Ausscheiden vor 1989 `none` (früheres Recht, siehe Kopf). -/
def laufendeCent (ausscheidenJahr bemessungCent jahre : Nat) : Option Geld :=
  if ausscheidenJahr < 1989 then none
  else some (match laufendeProzent jahre with
    | some p => anteil bemessungCent (p * 100)
    | none => .nichtAnwendbar)

example : laufendeCent 2027 1000000 9 = some .nichtAnwendbar ∧ laufendeCent 2027 1000000 10 = some (.cent 500000) ∧
    laufendeCent 2027 1000001 10 = some .rundungOffen ∧ laufendeCent 1988 1000000 10 = none ∧
    laufendeCent 1989 1000000 10 = some (.cent 500000) := by
  decide

/-- § 12 Abs 1 und 3: einmalige Entschädigung nach dem Ausscheiden, wenn die Funktion mindestens sechs Jahre ununterbrochen
    ausgeübt wurde und sich keine laufende Entschädigung ergibt (`keinLaufenderAnspruch`, Wertung). Sechs Jahre bis zu acht
    Jahren: das Vierfache des Amtsbezuges im Monat des Ausscheidens; acht Jahre und mehr: das Sechsfache. `jahre` ist die
    ununterbrochene Funktionsdauer nach § 13 Abs 3 (`vollerJahreFunktion`). **Lesart:** Die Rundung des § 13 Abs 3 (ab
    sechs Monaten ein Jahr) gilt auch für die Mindestdauer von sechs und acht Jahren; der Verweis darauf steht in § 12 Abs 3. `amtsbezugCent` ist der maßgebende Amtsbezug:
    Ein Amtsbezug nach § 4 Abs 1 zählt nach § 4 Abs 3 nur, wenn er bei Ausscheiden und insgesamt mindestens 72 Monate
    bezogen wurde, auf Antrag schon ab 36 Monaten, darunter auf Antrag um 2 v.H. je fehlendem Monat vermindert; sonst der
    Amtsbezug nach § 2 Abs 2. Das fasst § 4 Abs 3 zusammen; die Auswahl, besonders die Zählung der fehlenden Monate, trifft der Aufrufer.
    @key 10000344/p12/abs1
    @key 10000344/p12/abs3 -/
def einmaligeEntschaedigung (jahre amtsbezugCent : Nat) (keinLaufenderAnspruch : Wertung) : Geld :=
  if jahre < 6 then .nichtAnwendbar
  else match keinLaufenderAnspruch with
    | .ja => if 8 ≤ jahre then .cent (6 * amtsbezugCent) else .cent (4 * amtsbezugCent)
    | .nein => .nichtAnwendbar
    | .offen => .offen

example : einmaligeEntschaedigung 5 100 .ja = .nichtAnwendbar ∧ einmaligeEntschaedigung 6 100 .ja = .cent 400 ∧
    einmaligeEntschaedigung 7 100 .ja = .cent 400 ∧ einmaligeEntschaedigung 8 100 .ja = .cent 600 ∧
    einmaligeEntschaedigung 8 100 .nein = .nichtAnwendbar ∧ einmaligeEntschaedigung 8 100 .offen = .offen := by
  decide

/-- Die einmalige Entschädigung ist nie kleiner als das Vierfache des Amtsbezuges, wenn sie zusteht. -/
theorem einmalig_mindestens_vierfach (j b : Nat) (h : 6 ≤ j) :
    einmaligeEntschaedigung j b .ja = .cent (4 * b) ∨ einmaligeEntschaedigung j b .ja = .cent (6 * b) := by
  unfold einmaligeEntschaedigung
  have h6 : ¬ j < 6 := by omega
  simp only [h6, ite_false]
  split <;> simp

end AustrianLawLean.OoeBMBezG.Bezug

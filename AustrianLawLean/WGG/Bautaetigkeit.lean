import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.WGG.AnerkennungAufbau

/-!
# Unterbrechung der Bautätigkeit, Reservekapital und Reorganisationsrecht (§ 7 Abs 5 bis 7 WGG)

Fassung: RIS, geltende Fassung vom 22. Dezember 2026, CC BY 4.0, WGG (Gesetzesnummer `10011509`): § 7 (`NOR40216868`).

Zitate:
* **§ 7 WGG:**
  * § 7 Abs 5 Satz 1: „Hat eine Bauvereinigung Wohnungen im eigenen Namen tatsächlich errichtet und muß sie diese Tätigkeit später wegen Fehlens der wirtschaftlichen Voraussetzungen (Wohnungsbedarf oder Finanzierungsmöglichkeit) zeitweise einstellen, so hat sie bei der Landesregierung einen Antrag auf Bewilligung der Unterbrechung der Bautätigkeit einzubringen.“
  * § 7 Abs 5 Satz 2: „Die Landesregierung kann nach Anhörung der nach dem Sitz der Bauvereinigung zuständigen Finanzbehörde einen Zeitraum von höchstens drei Jahren festlegen, innerhalb dessen die Bautätigkeit unterbrochen werden darf.“
  * § 7 Abs 5 Satz 3: „Über Antrag der Bauvereinigung kann die Unterbrechung der Bautätigkeit bei Vorliegen der Voraussetzungen auch auf weitere drei Jahre bewilligt werden.“
  * § 7 Abs 6 Satz 1: „Verfügt eine Bauvereinigung über Eigenkapital, das nicht zur Deckung langfristiger Vermögensbestände oder der vorausschauenden Sicherung des laufenden Geschäftsbetriebes und sich daraus ergebender Finanzierungserfordernisse unter Berücksichtigung einer Liquiditätsreserve von 20 vH verwendet wurde, so hat sie dieses Eigenkapital (Reservekapital) innerhalb der folgenden zwei Geschäftsjahre für Geschäfte im Sinne der Abs. 1 bis 4b zu widmen.“
  * § 7 Abs 6 Satz 2: „In diesen Zeitraum werden Geschäftsjahre, für die im Sinne des Abs. 5 von der Landesregierung festgelegt wurde, daß die Bautätigkeit unterbrochen werden darf, nicht eingerechnet.“
  * § 7 Abs 6a Satz 1: „Der Bundesminister für Finanzen hat im Einvernehmen mit dem Bundesminister für Wirtschaft und Arbeit bei einer Änderung der wirtschaftlichen Voraussetzungen im Sinne des Abs. 5 (Wohnungsbedarf oder Finanzierungsmöglichkeiten) durch Verordnung Richtlinien zu erlassen, die eine Erhöhung der zulässigen Liquiditätsreserve und des Verwendungszeitraumes gemäß Abs. 6 auf höchstens 110 vH bzw. fünf Jahre vorsehen.“
  * § 7 Abs 6a Satz 2: „Vor Erlassung einer Verordnung ist auch jeder Revisionsverband im Sinne des § 5 Abs. 1 anzuhören.“
  * § 7 Abs 7: „Auf gemeinnützige Bauvereinigungen sind die §§ 22 Abs. 1 Z 1, 23 und 24 Unternehmensreorganisationsgesetz, BGBl. I Nr. 114/1997, nicht anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt mit § 7 am 22. Dezember 2026 (RIS Justiz, 27 Treffer, erste 10 gelesen); keiner betrifft die Abs 5 bis 7. VwGH und VfGH nicht abgefragt.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 7 Abs 5 Satz 2: Die Folge einer fehlenden Anhörung der Finanzbehörde nennt der Text nicht.
* § 7 Abs 6: Auf welche Größe sich die Liquiditätsreserve von 20 vH bezieht, sagt der Text nicht; die Bezugsgröße ist Eingabe.
* § 7 Abs 6a: Ob eine Verordnung nur einen der beiden Werte erhöhen darf, ist offen; das Modell gibt dort ‚offen‘.
* § 7 Abs 5 Satz 3: Ob nach der Verlängerung nochmals verlängert werden darf, sagt der Text nicht ausdrücklich.

## Befunde

* **Höchstdauer (`festlegung_und_verlaengerung_zusammen_hoechstens_72_monate`):** eine Festlegung und eine Verlängerung zusammen höchstens 72 Monate. Über weitere Verlängerungen sagt das nichts.
* **Widmungsfrist (`widmungsfrist_beispiele`):** Geschäftsjahre mit festgelegter Unterbrechung zählen nicht.
* **Reservekapital (`reservekapital_antiton`):** eine höhere Reserve gibt nie mehr Reservekapital.

**Annahmen:** Beträge in Cent, Ergebnis des Reservekapitals in Hundertstel Cent (ohne Rundung). ‚Mit Ablauf‘ von Monaten wird nicht datiert; die Bautätigkeit ist kein Fristenlauf.

## Mutationstest

`tools/mutiere.py`, `-j 2`, 22. Dezember 2026: 96 Mutanten, 92 gültig, 92 getötet, 0 überlebt, 4 ungültig.

## Nicht modelliert

* Die Festlegung der Unterbrechung durch Bescheid und das Verfahren.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 7 Abs 5 bis 7 WGG | `festlegung_und_verlaengerung_zusammen_hoechstens_72_monate`, `widmungsfrist_beispiele`, `reservekapital_antiton`, `erhoehung6a_grenzen`

namespace AustrianLawLean.WGG.Bautaetigkeit

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.WGG.AnerkennungAufbau (alleVerbaendeAngehoert)

/-! ## § 7 Abs 5: Unterbrechung der Bautätigkeit -/

/-- Warum die Errichtung zeitweise eingestellt wird. -/
inductive Einstellungsgrund where
  | wohnungsbedarfFehlt
  | finanzierungsmoeglichkeitFehlt
  | sonstiger
  deriving DecidableEq, Repr

/-- § 7 Abs 5 Satz 1: Hat die Bauvereinigung Wohnungen im eigenen Namen tatsächlich errichtet und muss sie das zeitweise wegen fehlender wirtschaftlicher
    Voraussetzungen einstellen, so hat sie die Bewilligung zu beantragen. Sonst sagt der Satz nichts.

    @key p7/abs5/satz1 -/
def antragspflicht5 (imEigenenNamenErrichtet zeitweiseEinstellung : Bool) (grund : Einstellungsgrund) : Wertung :=
  if imEigenenNamenErrichtet && zeitweiseEinstellung && grund != .sonstiger then .ja else .offen

/-- Jedes der drei Erfordernisse einzeln fehlend. -/
theorem antragspflicht5_beispiele :
    antragspflicht5 true true .wohnungsbedarfFehlt = .ja ∧ antragspflicht5 true true .finanzierungsmoeglichkeitFehlt = .ja ∧
    antragspflicht5 false true .wohnungsbedarfFehlt = .offen ∧ antragspflicht5 true false .wohnungsbedarfFehlt = .offen ∧
    antragspflicht5 true true .sonstiger = .offen := by decide

/-- § 7 Abs 5 Satz 2: Die Landesregierung kann nach Anhörung der Finanzbehörde höchstens drei Jahre festlegen (in Monaten), auf den Antrag nach Satz 1
    bei Vorliegen seiner Voraussetzungen. Länger ist ausgeschlossen; ohne Antrag, Voraussetzungen oder Anhörung sagt der Text die Folge nicht.

    @key p7/abs5/satz2 -/
def festlegbar5 (antrag : Bool) (voraussetzungenLiegenVor : Wertung) (monate : Nat) (finanzbehoerdeAngehoert : Bool) : Wertung :=
  if 36 < monate then .nein else if antrag && voraussetzungenLiegenVor = .ja && finanzbehoerdeAngehoert then .ja else .offen

/-- Grenze bei 36 Monaten; Antrag, Voraussetzungen und Anhörung je einzeln. -/
theorem festlegbar5_grenzen :
    festlegbar5 true .ja 36 true = .ja ∧ festlegbar5 true .ja 37 true = .nein ∧ festlegbar5 false .nein 37 false = .nein ∧
    festlegbar5 false .ja 12 true = .offen ∧ festlegbar5 true .offen 12 true = .offen ∧ festlegbar5 true .nein 12 true = .offen ∧
    festlegbar5 true .ja 12 false = .offen := by decide

/-- § 7 Abs 5 Satz 3: Auf Antrag kann bei Vorliegen der Voraussetzungen auf „weitere drei Jahre“ bewilligt werden. Länger ist ausgeschlossen.

    @key p7/abs5/satz3 -/
def verlaengerbar5 (antrag : Bool) (voraussetzungenLiegenVor : Wertung) (weitereMonate : Nat) : Wertung :=
  if 36 < weitereMonate then .nein else if antrag && voraussetzungenLiegenVor = .ja then .ja else .offen

/-- Ohne Antrag und Voraussetzungen offen; die Höchstdauer beidseitig. -/
theorem verlaengerbar5_grenzen :
    verlaengerbar5 true .ja 36 = .ja ∧ verlaengerbar5 true .ja 37 = .nein ∧ verlaengerbar5 false .ja 36 = .offen ∧
    verlaengerbar5 true .offen 36 = .offen := by decide

/-- Werden Festlegung und eine Verlängerung bejaht, sind es zusammen höchstens 72 Monate. -/
theorem festlegung_und_verlaengerung_zusammen_hoechstens_72_monate (a b : Nat) (ha ga : Bool) (v w : Wertung) (h : Bool)
    (h1 : festlegbar5 ha v a h = .ja) (h2 : verlaengerbar5 ga w b = .ja) : a + b ≤ 72 := by
  unfold festlegbar5 at h1
  unfold verlaengerbar5 at h2
  split at h1
  · cases h1
  · split at h2
    · cases h2
    · omega

/-! ## § 7 Abs 6 und 6a: Reservekapital -/

/-- § 7 Abs 6 Satz 1: Reservekapital (in Hundertstel Cent): Eigenkapital, das nicht für langfristige Vermögensbestände und die Sicherung des laufenden
    Betriebes samt Finanzierungserfordernissen samt Liquiditätsreserve gebraucht wird. Auf welche Größe sich die Reserve (in vom Hundert) bezieht, sagt der
    Text nicht; die Bezugsgröße ist Eingabe. Nie negativ.

    @key p7/abs6/satz1 -/
def reservekapital6 (eigenkapital langfristig betriebssicherung reserveBasis reserveVH : Nat) : Nat :=
  100 * eigenkapital - (100 * langfristig + 100 * betriebssicherung + reserveVH * reserveBasis)

/-- Die Reserve von 20 vH; knapp darüber und darunter. -/
theorem reservekapital_beispiele :
    reservekapital6 10000 4000 3000 5000 20 = 200000 ∧ reservekapital6 8000 4000 3000 5000 20 = 0 ∧
    reservekapital6 8001 4000 3000 5000 20 = 100 ∧ reservekapital6 1000 4000 3000 5000 20 = 0 ∧
    reservekapital6 10000 4000 3000 5000 30 = 150000 := by decide

/-- Eine höhere Reserve gibt nie mehr Reservekapital. -/
theorem reservekapital_antiton (e l b r v w : Nat) (h : v ≤ w) : reservekapital6 e l b r w ≤ reservekapital6 e l b r v := by
  have : v * r ≤ w * r := Nat.mul_le_mul_right r h
  unfold reservekapital6
  omega

/-- § 7 Abs 6 Satz 1 und 2: Die Widmungsfrist von `jahre` Geschäftsjahren, gezählt in den folgenden Geschäftsjahren; ein Eintrag der Liste ist `true`,
    wenn für das Jahr die Unterbrechung der Bautätigkeit nach Abs 5 festgelegt ist. Ergebnis: die Nummer (ab 1) des letzten Jahres der Frist; `none`, wenn
    die Liste nicht reicht.

    @key p7/abs6/satz2 -/
def widmungsfrist6 (jahre : Nat) (unterbrochen : List Bool) : Option Nat :=
  go jahre 0 unterbrochen
where
  go : Nat → Nat → List Bool → Option Nat
    | 0, k, _ => some k
    | _ + 1, _, [] => none
    | n + 1, k, true :: rest => go (n + 1) (k + 1) rest
    | n + 1, k, false :: rest => go n (k + 1) rest

/-- Unterbrochene Jahre rechnen nicht mit. -/
theorem widmungsfrist_beispiele :
    widmungsfrist6 2 [false, false, false] = some 2 ∧ widmungsfrist6 2 [true, false, true, false] = some 4 ∧
    widmungsfrist6 2 [true, true, true] = none ∧ widmungsfrist6 2 [false] = none ∧ widmungsfrist6 5 [true, false, false, false, false, false] = some 6 ∧
    widmungsfrist6 0 [] = some 0 := by decide

/-- § 7 Abs 6a Satz 1: Die Verordnungspflicht entsteht bei einer Änderung der wirtschaftlichen Voraussetzungen (Wohnungsbedarf oder
    Finanzierungsmöglichkeiten). Sonst sagt der Satz nichts.

    @key p7/abs6a/satz1 -/
def verordnungspflicht6a (aenderung : Wertung) : Wertung := if aenderung = .ja then .ja else .offen

/-- § 7 Abs 6a Satz 1: Ist eine verordnete Liquiditätsreserve (vH) mit Verwendungszeitraum (Jahre) eine zulässige Erhöhung? Höchstens 110 vH bzw. fünf
    Jahre; die Verordnung erhöht Liquiditätsreserve „und“ Verwendungszeitraum gegenüber Abs 6 (20 vH, zwei Jahre). Ob nur einer der Werte erhöht werden
    darf, sagt der Text nicht: dann offen.

    @key p7/abs6a/satz1 -/
def erhoehungZulaessig6a (reserveVH jahre : Nat) : Wertung :=
  if 110 < reserveVH || 5 < jahre then .nein
  else if 20 < reserveVH ∧ 2 < jahre then .ja
  else .offen

/-- Beide Höchstwerte beidseitig; ohne oder mit nur einer Erhöhung offen. -/
theorem erhoehung6a_grenzen :
    erhoehungZulaessig6a 110 5 = .ja ∧ erhoehungZulaessig6a 111 5 = .nein ∧ erhoehungZulaessig6a 110 6 = .nein ∧
    erhoehungZulaessig6a 21 3 = .ja ∧ erhoehungZulaessig6a 21 2 = .offen ∧ erhoehungZulaessig6a 20 3 = .offen ∧
    erhoehungZulaessig6a 110 2 = .offen ∧ erhoehungZulaessig6a 20 2 = .offen ∧
    erhoehungZulaessig6a 19 3 = .offen ∧ erhoehungZulaessig6a 21 1 = .offen ∧ verordnungspflicht6a .ja = .ja ∧
    verordnungspflicht6a .nein = .offen := by decide

/-- § 7 Abs 6a Satz 2: Vor Erlassung der Verordnung ist jeder Revisionsverband anzuhören.

    @key p7/abs6a/satz2 -/
def anhoerung6a (verbaende angehoert : List Nat) : Bool := alleVerbaendeAngehoert verbaende angehoert

/-- Wie in § 5 Abs 2 Satz 3. -/
theorem anhoerung6a_beispiele : anhoerung6a [7] [7] = true ∧ anhoerung6a [7] [] = false := by decide

/-! ## § 7 Abs 7: Unternehmensreorganisationsgesetz -/

/-- § 7 Abs 7: Sind die §§ 22 Abs 1 Z 1, 23 und 24 URG auf eine gemeinnützige Bauvereinigung anzuwenden? Nein für diese Paragraphen (Eingabe:
    Paragraphennummer); sonst sagt der Absatz nichts.

    @key p7/abs7 -/
def urgAnwendbar7 (gemeinnuetzig : Bool) (paragraph : Nat) (z1 : Bool) : Wertung :=
  if gemeinnuetzig && (paragraph == 23 || paragraph == 24 || (paragraph == 22 && z1)) then .nein else .offen

/-- § 22 nur in Abs 1 Z 1. -/
theorem urg_beispiele :
    urgAnwendbar7 true 23 false = .nein ∧ urgAnwendbar7 true 24 false = .nein ∧ urgAnwendbar7 true 22 true = .nein ∧
    urgAnwendbar7 true 22 false = .offen ∧ urgAnwendbar7 true 1 true = .offen ∧ urgAnwendbar7 false 23 false = .offen := by decide

end AustrianLawLean.WGG.Bautaetigkeit

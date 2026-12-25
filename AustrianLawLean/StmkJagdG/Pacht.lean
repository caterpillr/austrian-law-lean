import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Steiermärkisches Jagdgesetz 1986: Pachtfähigkeit, Teilverpachtung und freihändige Vergabe (§§ 7, 15, 23, 24)

Fassung: RIS, Landesrecht Steiermark, geltende Fassung am 25. Dezember 2026, Gesetzesnummer 20000850. Dokumentnummern: § 7
(`LST40036277`, seit 7. 7. 2026), § 9 (`LST40018179`), § 82e (`LST40018078`), § 82g (`LST40033389`), § 15 (`LST40018184`, seit 6. 2. 2015), § 23 (`LST40032038`, seit
6. 2. 2024), § 24 (`LST40018189`, seit 6. 2. 2015, im RIS **befristet bis 31. 12. 2027**).

Zitate (wörtlich, gekürzt mit „[…]“):
* **§ 7 Abs 2 (Satz 1):** „Die Verpachtung von Teilen eines Eigenjagdgebietes ist zu bewilligen, wenn die verpachteten und die allenfalls
  verbleibenden Eigenjagdgebietsflächen jeweils mindestens 115 ha umfassen.“
* **§ 15 Abs 1:** „Zur Pachtung einer Eigen- oder Gemeindejagd dürfen nur Personen, die im Besitze einer gültigen Jagdkarte sind,
  zugelassen werden. Mitglieder einer Jagdgesellschaft dürfen nur physische Personen sein, die im Besitz einer gültigen Jagdkarte sind.“
* **§ 15 Abs 2:** „Für die Zulassung zur Pachtung ist der Nachweis des Besitzes einer Jagdkarte durch 5 Jahre erforderlich. Bei Pachtung
  einer Jagd durch eine Jagdgesellschaft muß mindestens die Hälfte der Mitglieder der Jagdgesellschaft diesen Nachweis erbringen.“
* **§ 82e Abs 1:** „§ 9 zweiter Satz findet auf Jagdpachtperioden Anwendung, die nach dem 31. März 2028 beginnen.“
* **§ 23 Abs 1 (Satz 4):** „Die Bestellung erfolgt jeweils längstens für die Dauer einer Jagdpachtperiode.“
* **§ 24 Abs 2 (Satz 1):** „Der Beschluß des Gemeinderates, der den Namen des Pächters sowie die Höhe des Pachtschillings zu enthalten
  hat, bedarf der Zustimmung von mindestens zwei Dritteln der in beschlußfähiger Anzahl anwesenden Gemeinderatsmitglieder und ist im
  vorletzten Jagdjahr der laufenden Jagdpachtperiode zu fassen.“
* **§ 24 Abs 4 (Satz 1):** „Werden von mehr als der Hälfte der Grundeigentümerinnen/Grundeigentümer, die jeweils Eigentümerinnen/Eigentümer
  von mindestens 1 ha land- und forstwirtschaftlich genutzter Grundflächen in dem zu vergebenden (Katastral-)Gemeindejagdgebiet sind,
  innerhalb der in Abs. 2 genannten Frist Einwendungen eingebracht, so tritt der Gemeinderatsbeschluss außer Kraft, wenn diese
  Grundeigentümerinnen/Grundeigentümer gleichzeitig Eigentümerinnen/Eigentümer von mehr als der Hälfte der im zu vergebenden
  (Katastral-)Gemeindejagdgebiet gelegenen land- und forstwirtschaftlich genutzten Grundflächen, die mindestens 1 ha betragen, sind.“
* **§ 24 Abs 7 (Satz 1):** „Wurde dem Gemeinderatsbeschluß die Genehmigung versagt, so kann die Gemeinde innerhalb von 3 Monaten einen
  neuerlichen Beschluß herbeiführen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Nach § 82e gilt die zehnjährige Jagdpachtperiode des § 9 Satz 2 erst für Perioden, die nach dem 31. März 2028 beginnen; die danach
erstmals festgesetzten laufenden Perioden enden mit 31. März 2028. Die Funktionen nehmen deshalb das Ende der Periode als Eingabe.
Nach § 82g Z 1 bleiben bei Inkrafttreten der Novelle LGBl. Nr. 21/2024 bestehende genehmigte Pachtverträge für die restliche
Vertragsdauer in Geltung. § 7 gilt in dieser Fassung seit 7. Juli 2026, § 24 seit 6. Februar 2015 und im RIS bis 31. Dezember 2027; der ab 2028 geltende
Wortlaut ist nicht gelesen. `teilverpachtungZuBewilligen` gibt vor dem 7. Juli 2026 `none`, `beschlussZulaessig` vor dem 6. Februar 2015 und nach dem
31. Dezember 2027 `none`. `vorschlagImFenster`, `einwendungRechtzeitig`, `beschlussAusserKraft` und
`neuerlicherBeschlussRechtzeitig` geben außerhalb der Geltungszeit der gelesenen Fassung des § 24 ebenso `none`;
`doppelmehrheit` rechnet ohne Stichtag.

## Rechtsprechung

Abgefragt am 25. 12. 2026 (VwGH, Rechtssätze): „JagdG Stmk 1986 §15“ (7 Treffer), „§24“ (67, zehn gezeigt), „§7“ (1).
* **VwGH 2007/03/0036** (23. 9. 2009, ECLI:AT:VWGH:2009:2007030036.X02): Unterstützungserklärungen für einen Pächtervorschlag
  »können bis zur Beschlussfassung des Gemeinderates zurückgezogen werden«. Das betrifft die Unterschriften zum Vorschlag nach Abs 3,
  nicht die Einwendungen nach Abs 4, die erst nach dem Beschluss möglich sind.
* **VwGH 99/03/0321** (11. 7. 2001, ECLI:AT:VWGH:2001:1999030321.X02): Die Einschränkung der Prüfung nach § 24 Abs 6 Satz 2 (nur § 15)
  gilt für Beschlüsse nach Abs 3 und Abs 5; § 24 Abs 6 ist nicht modelliert.

## Befunde

* **Das Einspruchsrecht braucht beide Mehrheiten (`einspruch_beide_mehrheiten`):** mehr als die Hälfte der Eigentümer mit mindestens
  1 ha **und** mehr als die Hälfte ihrer Flächen.
* **Die Hälfte genügt nie (`haelfte_genuegt_nicht`).**
* **Der Pachtbeschluss gehört ins vorletzte Jagdjahr (`beschlussjahr_beispiel`).**

## Nicht modelliert

* § 15 Abs 8 (Änderungen einer Jagdgesellschaft während der Pachtzeit): Die Auswechslung von Mitgliedern braucht Zustimmung des
  Gemeinderates und Genehmigung der Bezirksverwaltungsbehörde, „widrigenfalls das Pachtverhältnis erlischt“.
* § 15 Abs 3, 4 und 7 (Ausschluss durch die Behörde, Gesellschaftsvertrag), § 15 Abs 6 (Gemeinden und juristische Personen mit
  Jagdverwalter), § 23 Abs 1 Sätze 1 bis 3 und Abs 2 (Bestellung von Amts wegen, Aufwandersatz), § 24 Abs 1 (Interesse der
  Grundeigentümer als Voraussetzung: Sache des Aufrufers), Abs 3 Sätze 2 ff (Verfahren des Pächtervorschlags, Frist siehe
  `vorschlagImFenster`), Abs 5 und 6 (Gegenvorschlag, Genehmigung).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 7, 15, 23, 24 Steiermärkisches Jagdgesetz: Teilverpachtung ab 115 ha je Teil, Jagdkarte fünf Jahre, freihändige Verpachtung mit Zweidrittelmehrheit, Einwendungen der Grundeigentümer binnen acht Wochen | `einspruch_beide_mehrheiten`, `haelfte_genuegt_nicht`, `beschlussjahr_beispiel`

namespace AustrianLawLean.StmkJagdG.Pacht

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Fristende

/-- § 7 Abs 2 in der geltenden Fassung (LGBl. Nr. 61/2026). -/
def inKraftSieben : Datum := ⟨2026, 7, 7⟩

/-- § 24 in der heutigen Fassung: seit 6. Februar 2015. -/
def fassungVierundzwanzigAb : Datum := ⟨2015, 2, 6⟩

/-- § 24 in der heutigen Fassung: im RIS bis 31. Dezember 2027. -/
def fassungVierundzwanzigBis : Datum := ⟨2027, 12, 31⟩

/-- Liegt der Tag in der Zeit der gelesenen Fassung des § 24? -/
def giltVierundzwanzig (am : Datum) : Bool :=
  !Datum.lt am fassungVierundzwanzigAb && !Datum.lt fassungVierundzwanzigBis am

/-- § 7 Abs 1 und 2: Die Teilverpachtung ist zu bewilligen, wenn der verpachtete und der verbleibende Teil (falls einer bleibt, `none`
    für keinen) je mindestens 115 ha Eigenjagdgebietsfläche umfassen (Quadratmeter; Vorpachtflächen gehören nach § 8 Abs 2 nicht dazu),
    für eine Dauer nach Abs 2 gepachtet wird (`dauerNachAbs2`: ab Beginn eines Jagdjahres, für ganze Jagdjahre und höchstens für die
    Dauer der Pachtperiode; alle drei zusammen prüft der Aufrufer) und die pachtende Person ihre Pächterfähigkeit nachweist. `none` vor
    der Fassung. -/
def teilverpachtungZuBewilligen (am : Datum) (verpachtet : Nat) (verbleibend : Option Nat) (dauerNachAbs2 paechterFaehig : Bool) :
    Option Bool :=
  if Datum.lt am inKraftSieben then none
  else some (dauerNachAbs2 && paechterFaehig && decide (1150000 ≤ verpachtet) &&
    match verbleibend with
    | none => true
    | some r => decide (1150000 ≤ r))

/-- § 15 Abs 1 und 2: eine einzelne Person: gültige Jagdkarte und Jagdkarte durch 5 Jahre (in vollen Jahren; der Ausschluss nach Abs 3
    und 4 ist gesondert). -/
def personZulassbar (gueltigeKarte : Bool) (kartenjahre : Nat) (ausgeschlossen : Bool) : Bool :=
  gueltigeKarte && decide (5 ≤ kartenjahre) && !ausgeschlossen

/-- § 15 Abs 1 und 2: eine Jagdgesellschaft: alle Mitglieder natürliche Personen mit gültiger Karte, mindestens die Hälfte mit fünf
    Jahren. `fuenfJahre` ist die Zahl der Mitglieder mit dem Nachweis; `none`, wenn sie größer als die Zahl der Mitglieder ist. -/
def gesellschaftZulassbar (mitglieder fuenfJahre : Nat) (alleNatuerlichMitKarte : Bool) : Option Bool :=
  if decide (mitglieder < fuenfJahre) then none
  else some (decide (0 < mitglieder) && alleNatuerlichMitKarte && decide (mitglieder ≤ 2 * fuenfJahre))

/-- § 9 Satz 2 mit § 82e Abs 1: die Länge der Jagdpachtperiode in Jagdjahren. Zehn Jahre nur für Perioden, die nach dem 31. März 2028
    beginnen; für frühere Perioden sagt das Modell nichts (`none`). -/
def jagdpachtperiodeJahre (beginn : Datum) : Option Nat :=
  if Datum.lt ⟨2028, 3, 31⟩ beginn then some 10 else none

/-- § 23 Abs 1 Satz 4: Bestellung eines Jagdverwalters längstens für die Dauer einer Jagdpachtperiode, deren Länge in Jagdjahren der
    Aufrufer angibt. -/
def verwalterbestellungZulaessig (periode jagdjahre : Nat) : Bool := decide (0 < jagdjahre) && decide (jagdjahre ≤ periode)

/-- § 9 mit § 24 Abs 2: Endet die Jagdpachtperiode am 31. März `periodenende`, reicht das vorletzte Jagdjahr vom 1. April
    `periodenende - 2` bis zum 31. März `periodenende - 1`. -/
def vorletztesJagdjahr (periodenende : Nat) : Datum × Datum :=
  (⟨periodenende - 2, 4, 1⟩, ⟨periodenende - 1, 3, 31⟩)

/-- Nach welchem Absatz des § 24 der Gemeinderat beschließt. -/
inductive Beschlussart where
  /-- Abs 2: von sich aus, mit Einwendungsrecht. -/
  | absatzZwei
  /-- Abs 3: entsprechend dem Pächtervorschlag, ohne Einspruchsverfahren. -/
  | pachtvorschlag
  /-- Abs 5 oder 7: entsprechend einem Gegenvorschlag oder neuerlich nach versagter Genehmigung. -/
  | folgebeschluss
  deriving DecidableEq, Repr

/-- § 24 Abs 2 Satz 1: Ist der Gemeinderatsbeschluss über die freihändige Verpachtung in Zeitpunkt und Mehrheit zulässig
    (`dafuer` von `anwesend` Mitgliedern in beschlussfähiger Zahl)? Der Tag muss im vorletzten Jagdjahr liegen; mindestens zwei
    Drittel der Anwesenden stimmen zu. `none` außerhalb der Geltungszeit und für Beschlüsse nach Abs 3, 5 und 7, für die der Text
    Zeitpunkt und Mehrheit nicht eigens sagt. -/
def beschlussZulaessig (art : Beschlussart) (periodenende : Nat) (am : Datum) (dafuer anwesend : Nat) : Option Bool :=
  if !giltVierundzwanzig am || art != .absatzZwei then none
  else some (Datum.le (vorletztesJagdjahr periodenende).1 am && Datum.le am (vorletztesJagdjahr periodenende).2 &&
    decide (0 < anwesend) && decide (dafuer ≤ anwesend) && decide (2 * anwesend ≤ 3 * dafuer))

/-- § 24 Abs 3 Satz 1: Pächtervorschlag innerhalb der 3 Monate vor Beginn des vorletzten Jagdjahres, also vom 1. Jänner bis 31. März
    des Jahres `periodenende - 2` (Lesart zur Zählung der Monate). `none`, wenn der Tag außerhalb der gelesenen Fassung des § 24 liegt. -/
def vorschlagImFenster (periodenende : Nat) (tag : Datum) : Option Bool :=
  if !giltVierundzwanzig tag then none
  else some (Datum.le ⟨periodenende - 2, 1, 1⟩ tag && Datum.le tag ⟨periodenende - 2, 3, 31⟩)

/-- § 24 Abs 4: die Grundeigentümer mit mindestens 1 ha im Jagdgebiet und deren Flächen (Quadratmeter). -/
structure Einwendungen where
  eigentuemerGesamt : Nat
  eigentuemerDagegen : Nat
  flaecheGesamt : Nat
  flaecheDagegen : Nat
  deriving DecidableEq, Repr

/-- § 24 Abs 4 Satz 1 und Abs 3: Kommen die Mehrheit der Eigentümer und die Mehrheit ihrer Flächen zusammen? („mehr als der Hälfte“).
    Dieselbe Doppelmehrheit braucht der Pächtervorschlag nach Abs 3. `none`, wenn mehr Eigentümer oder Fläche dagegen sind, als
    es insgesamt gibt. -/
def doppelmehrheit (e : Einwendungen) : Option Bool :=
  if decide (e.eigentuemerGesamt < e.eigentuemerDagegen) || decide (e.flaecheGesamt < e.flaecheDagegen) then none
  else some (decide (e.eigentuemerGesamt < 2 * e.eigentuemerDagegen) && decide (e.flaecheGesamt < 2 * e.flaecheDagegen))

/-- § 24 Abs 2 und 4: rechtzeitig sind Einwendungen binnen 8 Wochen ab dem Tag der Kundmachung. Ob sich ein Ende am freien Tag
    verschiebt, hängt an der Verfahrensart: offen zwischen § 33 Abs 2 AVG und Art 5 EuFrÜb (Lesart). `none` außerhalb der
    Geltungszeit der Fassung und bei Einwendungen vor der Kundmachung. -/
def einwendungRechtzeitig (kundmachung tag : Datum) : Option Wertung :=
  if !giltVierundzwanzig kundmachung || !giltVierundzwanzig tag || Datum.lt tag kundmachung then none
  else some (rechtzeitigAvgOderArt5 (kundmachung.plusTage 56) tag)

/-- § 24 Abs 3 letzter Satz und Abs 4: Der Beschluss tritt außer Kraft, wenn rechtzeitige Einwendungen beider Mehrheiten vorliegen;
    über den dem Pächtervorschlag entsprechenden Beschluss gibt es kein Einspruchsverfahren. Ob gegen einen Beschluss nach Abs 5 oder 7
    nochmals Einwendungen möglich sind, sagt der Text nicht: dort höchstens offen. `none` außerhalb der Geltungszeit am Tag `am`
    und bei unmöglichen Zahlen. -/
def beschlussAusserKraft (am : Datum) (art : Beschlussart) (e : Einwendungen) (rechtzeitig : Wertung) : Option Wertung :=
  if !giltVierundzwanzig am then none
  else (doppelmehrheit e).map fun d =>
    match art with
    | .absatzZwei => und (ofBool d) rechtzeitig
    | .pachtvorschlag => nein
    | .folgebeschluss => und (ofBool d) (und rechtzeitig offen)

/-- § 24 Abs 7 Satz 1: Der neuerliche Beschluss innerhalb von 3 Monaten nach der Versagung (Monatsfrist: derselbe Tag drei Monate
    später, § 32 Abs 2 AVG; ob sich ein Ende am freien Tag verschiebt, ist offen; Lesart). `none` außerhalb der Geltungszeit der
    Fassung und bei einem Beschluss vor der Versagung. -/
def neuerlicherBeschlussRechtzeitig (versagung tag : Datum) : Option Wertung :=
  if !giltVierundzwanzig versagung || !giltVierundzwanzig tag || Datum.lt tag versagung then none
  else some (rechtzeitigMitOderOhneVerschiebung (versagung.plusMonate 3) tag)

/-! ## Sätze -/

/-- § 7 Abs 2: Der verbleibende Teil zählt so wie der verpachtete; 115 ha genügen, ein Quadratmeter weniger nicht. -/
theorem teilverpachtung_grenzen :
    teilverpachtungZuBewilligen ⟨2026, 12, 25⟩ 1150000 (some 1150000) true true = some true ∧
    teilverpachtungZuBewilligen ⟨2026, 12, 25⟩ 1150000 (some 1149999) true true = some false ∧
    teilverpachtungZuBewilligen ⟨2026, 12, 25⟩ 1149999 none true true = some false ∧
    teilverpachtungZuBewilligen ⟨2026, 12, 25⟩ 1150000 none false true = some false ∧
    teilverpachtungZuBewilligen ⟨2026, 12, 25⟩ 1150000 none true false = some false ∧
    teilverpachtungZuBewilligen ⟨2026, 7, 6⟩ 1150000 none true true = none ∧
    teilverpachtungZuBewilligen ⟨2026, 7, 7⟩ 1150000 none true true = some true := by decide

/-- § 15 Abs 2: Vier Jahre Karte genügen nicht, fünf schon. -/
theorem kartenjahre_grenze : personZulassbar true 4 false = false ∧ personZulassbar true 5 false = true := by decide

/-- § 15 Abs 2: Bei vier Mitgliedern genügen zwei mit fünf Jahren, bei fünf Mitgliedern drei, nicht zwei. -/
theorem gesellschaft_haelfte :
    gesellschaftZulassbar 4 2 true = some true ∧ gesellschaftZulassbar 5 2 true = some false ∧
    gesellschaftZulassbar 5 3 true = some true ∧ gesellschaftZulassbar 4 2 false = some false ∧
    gesellschaftZulassbar 4 5 true = none := by decide

/-- § 82e: Die Periode, die am 1. April 2028 beginnt, dauert zehn Jahre; für eine früher begonnene sagt das Modell nichts. -/
theorem periode_uebergang :
    jagdpachtperiodeJahre ⟨2028, 4, 1⟩ = some 10 ∧ jagdpachtperiodeJahre ⟨2019, 4, 1⟩ = none ∧
    verwalterbestellungZulaessig 10 10 = true ∧ verwalterbestellungZulaessig 10 11 = false := by decide

/-- § 24 Abs 2 an der bis 31. März 2028 laufenden Periode: Das vorletzte Jagdjahr ist 2026/2027; am 31. März 2026 noch nicht, ab
    1. April 2026 schon; zwei Drittel von neun Anwesenden sind sechs; nach 2027 (Fassungsende) keine Antwort. -/
theorem beschlussjahr_beispiel :
    beschlussZulaessig .absatzZwei 2028 ⟨2026, 3, 31⟩ 6 9 = some false ∧
    beschlussZulaessig .absatzZwei 2028 ⟨2026, 4, 1⟩ 6 9 = some true ∧
    beschlussZulaessig .absatzZwei 2028 ⟨2027, 3, 31⟩ 6 9 = some true ∧
    beschlussZulaessig .absatzZwei 2028 ⟨2027, 4, 1⟩ 6 9 = some false ∧
    beschlussZulaessig .absatzZwei 2028 ⟨2026, 4, 1⟩ 5 9 = some false ∧
    beschlussZulaessig .absatzZwei 2028 ⟨2028, 1, 1⟩ 9 9 = none ∧
    beschlussZulaessig .pachtvorschlag 2028 ⟨2026, 2, 15⟩ 6 9 = none := by decide

/-- § 24 Abs 2: Für jede Zahl der Anwesenden sind zwei Drittel erforderlich. -/
theorem zwei_drittel (d a : Nat) (h : 0 < a) (hd : d ≤ a) :
    beschlussZulaessig .absatzZwei 2028 ⟨2026, 6, 1⟩ d a = some (decide (2 * a ≤ 3 * d)) := by
  have h1 : giltVierundzwanzig ⟨2026, 6, 1⟩ = true := by decide
  have h2 : Datum.le (vorletztesJagdjahr 2028).1 ⟨2026, 6, 1⟩ = true := by decide
  have h3 : Datum.le ⟨2026, 6, 1⟩ (vorletztesJagdjahr 2028).2 = true := by decide
  simp [beschlussZulaessig, h1, h2, h3, h, hd]

example : vorschlagImFenster 2028 ⟨2026, 1, 1⟩ = some true ∧ vorschlagImFenster 2028 ⟨2026, 3, 31⟩ = some true ∧
    vorschlagImFenster 2028 ⟨2025, 12, 31⟩ = some false ∧ vorschlagImFenster 2028 ⟨2026, 4, 1⟩ = some false ∧
    vorschlagImFenster 2038 ⟨2036, 2, 1⟩ = none := by decide

/-- § 24 Abs 4: Nur die Köpfe oder nur die Fläche genügen nicht. -/
theorem einspruch_beide_mehrheiten :
    doppelmehrheit ⟨10, 6, 1000000, 600000⟩ = some true ∧ doppelmehrheit ⟨10, 6, 1000000, 400000⟩ = some false ∧
    doppelmehrheit ⟨10, 4, 1000000, 900000⟩ = some false ∧ doppelmehrheit ⟨10, 11, 1000000, 400000⟩ = none ∧
    doppelmehrheit ⟨10, 6, 1000000, 1000001⟩ = none := by decide

/-- § 24 Abs 4: Genau die Hälfte der Eigentümer oder der Fläche genügt nie. -/
theorem haelfte_genuegt_nicht (n f d a : Nat) :
    doppelmehrheit ⟨2 * n, n, a, f⟩ ≠ some true ∧ doppelmehrheit ⟨a, d, 2 * f, f⟩ ≠ some true := by
  constructor <;> (unfold doppelmehrheit; split <;> simp)

/-- § 24 Abs 4: Kundmachung am 1. Juni 2027, acht Wochen sind der 27. Juli 2027 (Dienstag). -/
theorem einwendungen_frist :
    einwendungRechtzeitig ⟨2027, 6, 1⟩ ⟨2027, 7, 27⟩ = some ja ∧ einwendungRechtzeitig ⟨2027, 6, 1⟩ ⟨2027, 7, 28⟩ = some nein ∧
    einwendungRechtzeitig ⟨2027, 6, 1⟩ ⟨2027, 5, 31⟩ = none ∧ einwendungRechtzeitig ⟨2027, 12, 1⟩ ⟨2028, 1, 1⟩ = none := by
  decide +kernel

/-- § 24 Abs 4: Ohne Doppelmehrheit bleibt der Beschluss in Kraft, auch bei rechtzeitigen Einwendungen. -/
theorem ohne_mehrheit_bleibt (am : Datum) (art : Beschlussart) (e : Einwendungen) (w : Wertung)
    (hg : giltVierundzwanzig am = true) (h : doppelmehrheit e = some false) :
    beschlussAusserKraft am art e w = some nein := by
  cases art <;> simp [beschlussAusserKraft, hg, h, ofBool, und]

example : beschlussAusserKraft ⟨2027, 6, 1⟩ .absatzZwei ⟨10, 6, 1000000, 600000⟩ ja = some ja ∧
    beschlussAusserKraft ⟨2027, 6, 1⟩ .pachtvorschlag ⟨10, 6, 1000000, 600000⟩ ja = some nein ∧
    beschlussAusserKraft ⟨2028, 1, 1⟩ .absatzZwei ⟨10, 6, 1000000, 600000⟩ ja = none ∧
    beschlussAusserKraft ⟨2027, 6, 1⟩ .absatzZwei ⟨10, 11, 1000000, 600000⟩ ja = none := by decide

/-- § 24 Abs 7: Versagung am 30. November 2026; der 28. Februar 2027 ist ein Sonntag, für Montag, den 1. März, bleibt es offen. -/
theorem neuerlicher_beschluss :
    neuerlicherBeschlussRechtzeitig ⟨2026, 11, 30⟩ ⟨2027, 2, 28⟩ = some ja ∧
    neuerlicherBeschlussRechtzeitig ⟨2026, 11, 30⟩ ⟨2027, 3, 1⟩ = some offen ∧
    neuerlicherBeschlussRechtzeitig ⟨2026, 11, 30⟩ ⟨2027, 3, 2⟩ = some nein ∧
    neuerlicherBeschlussRechtzeitig ⟨2026, 11, 30⟩ ⟨2026, 11, 29⟩ = none ∧
    neuerlicherBeschlussRechtzeitig ⟨2027, 11, 30⟩ ⟨2028, 1, 15⟩ = none := by decide +kernel

-- Erster und letzter Tag der Fassung, gleiche Daten; alle Mitglieder und alle Eigentümer; Folgebeschluss.
example : einwendungRechtzeitig ⟨2015, 2, 6⟩ ⟨2015, 2, 6⟩ = some ja ∧
    neuerlicherBeschlussRechtzeitig ⟨2027, 12, 31⟩ ⟨2027, 12, 31⟩ = some ja ∧
    gesellschaftZulassbar 4 4 true = some true ∧ gesellschaftZulassbar 1 1 true = some true ∧
    gesellschaftZulassbar 0 0 true = some false ∧ doppelmehrheit ⟨10, 10, 1000, 1000⟩ = some true ∧
    beschlussAusserKraft ⟨2027, 6, 1⟩ .folgebeschluss ⟨10, 6, 1000000, 600000⟩ ja = some offen ∧
    beschlussAusserKraft ⟨2027, 6, 1⟩ .folgebeschluss ⟨10, 6, 1000000, 600000⟩ nein = some nein := by decide +kernel

end AustrianLawLean.StmkJagdG.Pacht

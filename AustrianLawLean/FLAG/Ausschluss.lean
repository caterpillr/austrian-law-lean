import AustrianLawLean.FLAG.Kalender
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Haushalt, Grundversorgung, Einkommensausnahmen und erhebliche Behinderung (§§ 2, 5, 8 FLAG 1967)

Fassung: RIS, geltende Fassung am 25. Dezember 2026. FLAG 1967 § 2 (`NOR40280887`), § 5 (`NOR40269644`), § 8 (`NOR40269646`),
Gesetzesnummer 10008220.

Zitate:
* **§ 2 Abs 5 Satz 1 und 2:** „Zum Haushalt einer Person gehört ein Kind dann, wenn es bei einheitlicher Wirtschaftsführung eine
  Wohnung mit dieser Person teilt. Die Haushaltszugehörigkeit gilt nicht als aufgehoben, wenn a) sich das Kind nur vorübergehend
  außerhalb der gemeinsamen Wohnung aufhält, b) das Kind für Zwecke der Berufsausübung notwendigerweise am Ort oder in der Nähe des
  Ortes der Berufsausübung eine Zweitunterkunft bewohnt, c) sich das Kind wegen eines Leidens oder Gebrechens nicht nur vorübergehend
  in Anstaltspflege befindet, wenn die Person zu den Kosten des Unterhalts mindestens in Höhe der Familienbeihilfe für ein Kind
  beiträgt; handelt es sich um ein erheblich behindertes Kind, erhöht sich dieser Betrag um den Erhöhungsbetrag für ein erheblich
  behindertes Kind (§ 8 Abs. 4).“
* **§ 2 Abs 6:** „Bezieht ein Kind Einkünfte, die durch Gesetz als einkommensteuerfrei erklärt sind, ist bei Beurteilung der Frage,
  ob ein Kind auf Kosten einer Person unterhalten wird, von dem um jene Einkünfte geminderten Betrag der Kosten des Unterhalts
  auszugehen; in diesen Fällen trägt eine Person die Kosten des Unterhalts jedoch nur dann überwiegend, wenn sie hiezu monatlich
  mindestens in einem Ausmaß beiträgt, das betragsmäßig der Familienbeihilfe für ein Kind (§ 8 Abs. 2) oder, wenn es sich um ein
  erheblich behindertes Kind handelt, der Familienbeihilfe für ein erheblich behindertes Kind (§ 8 Abs. 2 und 4) entspricht.“
* **§ 2 Abs 10:** „Keinen Anspruch auf Familienbeihilfe haben Personen, die Leistungen aus der Grundversorgung erhalten. Kein
  Anspruch auf Familienbeihilfe besteht für Kinder, die Leistungen aus der Grundversorgung erhalten. Ausgenommen vom Ausschluss des
  Anspruchs auf Familienbeihilfe sind Personen, deren Kind gemäß § 8 Abs. 5 erheblich behindert ist.“
* **§ 5 Abs 1 Satz 4:** „Bei der Ermittlung des zu versteuernden Einkommens (§ 33 Abs. 1 EStG 1988) des Kindes bleiben außer
  Betracht: a) das zu versteuernde Einkommen, das vor oder nach Zeiträumen erzielt wird, für die Anspruch auf Familienbeihilfe
  besteht, b) Entschädigungen aus einem anerkannten Lehrverhältnis, c) Waisenpensionen und Waisenversorgungsgenüsse, d)
  Ausgleichszulagen und Ergänzungszulagen, die aufgrund sozialversicherungs- oder pensionsrechtlicher Vorschriften gewährt werden. e)
  Pauschalentschädigungen gemäß § 36 Abs. 1 des Heeresgebührengesetzes 2001, die für den außerordentlichen Zivildienst gemäß § 34b
  in Verbindung mit § 21 Abs. 1 des Zivildienstgesetzes 1986 oder den Einsatzpräsenzdienst gemäß § 19 Abs. 1 Z 5 des Wehrgesetzes
  2001 gewährt werden.“
* **§ 8 Abs 5 Satz 1 bis 3:** „Als erheblich behindert gilt ein Kind, bei dem eine nicht nur vorübergehende Funktionsbeeinträchtigung
  im körperlichen, geistigen oder psychischen Bereich oder in der Sinneswahrnehmung besteht. Als nicht nur vorübergehend gilt ein
  Zeitraum von voraussichtlich mehr als sechs Monaten. Der Grad der Behinderung muß mindestens 50 vH betragen, soweit es sich nicht
  um ein Kind handelt, das voraussichtlich dauernd außerstande ist, sich selbst den Unterhalt zu verschaffen.“
* **§ 8 Abs 6a Satz 1:** „Für eine Person, bei der eine dauernde Erwerbsunfähigkeit nach § 2 Abs. 1 lit. c festgestellt wurde,
  besteht kein Anspruch auf die erhöhte Familienbeihilfe, wenn sie in einem Kalenderjahr ein Einkommen bezieht, das die in § 5
  Abs. 1 festgelegte Grenze übersteigt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Die Beträge des § 8 und die Grenze von 17 212 € gelten ab dem 1. Jänner 2026 (§ 55 Abs 69 Z 2); die Funktionen dazu geben davor
`none`. Die übrigen Regeln geben vor dem 1. Juni 2022 `none`. § 2 Abs 10 steht in der Fassung ab dem 17. Oktober 2026 (`NOR40280887`; davor `NOR40240736`, ohne diesen Absatz); davor
schließt er nicht aus. § 5 Abs 1 Satz 4 lit e (Pauschalentschädigungen) ist nach § 55 Abs 43 nur auf das Kalenderjahr 2020
anzuwenden und wird deshalb nicht abgezogen.

## Rechtsprechung

Abgefragt am 25. 12. 2026: `ris.py judikatur "FamLAG 1967 §2 Abs5" --gericht Vwgh` (34 Treffer, 10 gezeigt), `… §5 Abs1` (58, 10
gezeigt).
* **VwGH Ra 2023/16/0018, 12. 6. 2026** (`ECLI:AT:VWGH:2026:RA2023160018.L04`): Nach dem Stammrechtssatz (2008/15/0214) kommt es
  ausschließlich auf die einheitliche Wirtschaftsführung in einer Wohngemeinschaft an.
* **VwGH Ra 2020/16/0124, 31. 1. 2023** (`ECLI:AT:VWGH:2023:RA2020160124.L01`): lit b des Abs 5 (Zweitunterkunft für die
  Berufsausübung) erfasst die Berufsausbildung nicht. Eine Unterkunft am Studienort fällt deshalb nicht unter lit b; ob sie ein
  vorübergehender Aufenthalt (lit a) ist, entscheidet der Aufrufer.

## Lesarten

* Grundversorgung: Nach § 10 Abs 2 erlischt ein bestehender Anspruch erst mit Ablauf des Monats, in dem der Ausschließungsgrund
  hinzukommt. Ob ein in diesem Monat neu entstehender Anspruch schon ausgeschlossen ist, bleibt `offen`.
* § 8 Abs 6a spricht von »einem Einkommen« über der Grenze des § 5 Abs 1; das Modell nimmt den Betrag als Eingabe und entscheidet
  nicht, wie er zu ermitteln ist.
* „gilt nicht als aufgehoben“ (§ 2 Abs 5) setzt eine vorher bestehende Haushaltszugehörigkeit voraus.
* Anstaltspflege: Den Beitrag verlangt nur lit c („nicht nur vorübergehend“). Eine nur vorübergehende Anstaltspflege ist ein
  vorübergehender Aufenthalt außerhalb der Wohnung (lit a): kein Beitrag, aber die einheitliche Wirtschaftsführung und die vorherige
  Zugehörigkeit. Steht nicht fest, ob sie vorübergehend ist, und gehen lit a und lit c verschieden aus, ist das Ergebnis `offen`.
* Schlussteil („Ein Kind gilt bei beiden Elternteilen als haushaltszugehörig“): `bei_beiden_eltern_zugehoerig` sagt nur etwas zu diesem
  Satz; `nein` heißt nicht, dass das Kind zu keinem Elternteil gehört.
* „Familienbeihilfe für ein Kind“ in Abs 5 lit c und Abs 6 ist der Betrag nach § 8 Abs 2 für das Alter dieses Kindes, ohne
  Geschwisterzuschlag und ohne den Zuschlag im August (§ 8 Abs 8).
* Abs 10 Satz 3 nimmt „Personen“ aus, deren Kind erheblich behindert ist: Der Ausschluss der Person (Satz 1) greift dann nicht. Ob er
  auch den Ausschluss für das Kind (Satz 2) aufhebt, sagt der Text nicht; erhält das Kind Leistungen aus der Grundversorgung, ist das
  Ergebnis `offen`.
* „mehr als sechs Monaten“: Die Dauer ist in vollen Monaten anzugeben, ein angefangener siebenter zählt als sieben.

## Befunde

* **Allgemeiner Ausschluss erst ab Oktober 2026 (`abs10_schliesst_erst_ab_oktober_2026_aus`):** Für frühere Monate schließt § 2 Abs 10
  nicht aus. Das heißt nicht, dass Grundversorgung davor nie schadete: Für subsidiär Schutzberechtigte verlangte schon § 3 Abs 4
  (bis 16. Oktober 2026), dass sie keine Leistungen daraus erhalten, und § 3 Abs 6 in der rückwirkend ab 1. Juli 2026 geltenden
  Fassung (ebenfalls bis 16. Oktober 2026) verlangte das auch von Vertriebenen (`NOR40280892`).
* **Ausgenommenes Einkommen kürzt nie (`ausgenommene_einkuenfte_kuerzen_nie`):** Einkommen außerhalb der Anspruchszeiträume,
  Lehrlingsentschädigung, Waisenpension, Ausgleichs- und Ergänzungszulage zählen nicht zur Grenze.

## Unionsrecht

§ 2 Abs 10 steht hier nur nach seinem Wortlaut. Ob Unionsrecht dem Ausschluss für einzelne Gruppen entgegensteht (etwa für Personen mit
internationalem Schutz oder aus der Ukraine Vertriebene), ist nicht geprüft; ein `ja` von `grundversorgungSchliesstAus` sagt dazu nichts.

## Nicht modelliert

* § 3 (Anspruch von Personen ohne österreichische Staatsbürgerschaft), auch die früheren Voraussetzungen in § 3 Abs 4 und 6, keine
  Grundversorgung zu erhalten.
* § 6 (Vollwaisen): § 6 Abs 2 regelt die Ansprüche volljähriger Vollwaisen mit eigenen Buchstaben.
* Die Feststellung des Grades der Behinderung (Einschätzungsverordnung, Bescheinigung, § 8 Abs 6), die Neufeststellung alle fünf Jahre.
* § 2 Abs 3, 3a, 4, 7, 8 (Kindbegriff, Krisenpflege, Kosten, Ausgedinge, Mittelpunkt der Lebensinteressen), die Aufteilung bei
  gemeinsamem Haushalt (§ 2a) und die Ausschlüsse nach § 5 Abs 2 bis 4.
* Die Ermittlung des zu versteuernden Einkommens nach § 33 Abs 1 EStG 1988 selbst.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 2 Abs 5, 6, 10, 5 Abs 1, 8 Abs 5, 6a FLAG 1967: Haushalt, Grundversorgung, Einkommensausnahmen, erhebliche Behinderung | `abs10_schliesst_erst_ab_oktober_2026_aus`, `ausgenommene_einkuenfte_kuerzen_nie`, `anstaltspflege_grenze`, `voruebergehende_anstaltspflege_ohne_beitrag`

namespace AustrianLawLean.FLAG.Ausschluss

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.FLAG.Familienbeihilfe
  AustrianLawLean.FLAG.Kalender

/-- Beginn der Beträge 2026 (§ 55 Abs 69 Z 2). -/
def abBetraege : Datum := ⟨2026, 1, 1⟩

/-- Beginn der in diesem Paket modellierten Fassung (1. Juni 2022). -/
def abFassung : Datum := ⟨2022, 6, 1⟩

/-! ## Haushalt (§ 2 Abs 5 und 6) -/

/-- Die Familienbeihilfe für ein Kind nach § 8 Abs 2 (und, wenn erheblich behindert, Abs 4) in Cent. -/
def beihilfeFuerEinKindCent (k : Kind) : Nat := grundbetragCent k.alter + (if k.erheblichBehindert then behinderungszuschlagCent else 0)

/-- Wo sich das Kind aufhält. -/
inductive Aufenthalt where
  | gemeinsameWohnung
  /-- § 2 Abs 5 lit a. -/
  | voruebergehendAuswaerts (voruebergehend : Wertung)
  /-- § 2 Abs 5 lit b: nur für die Berufsausübung, nicht für die Berufsausbildung. -/
  | zweitunterkunftBerufsausuebung (notwendig : Wertung)
  /-- Anstaltspflege wegen eines Leidens oder Gebrechens: nicht nur vorübergehend nach lit c (mit Beitrag in Cent im Monat), sonst
  ein vorübergehender Aufenthalt nach lit a (ohne Beitrag). -/
  | anstaltspflege (vorherImHaushalt leidenNichtNurVoruebergehend : Wertung) (beitragCent : Nat)
  | sonst

/-- § 2 Abs 5 FLAG: Gehört das Kind zum Haushalt der Person? `gemeinsameWirtschaft` ist die einheitliche Wirtschaftsführung; ohne
    sie gehört auch ein Kind in derselben Wohnung nicht dazu. -/
def haushaltszugehoerig (stichtag : Datum) (k : Kind) (gemeinsameWirtschaft : Wertung) (a : Aufenthalt) : Option Wertung :=
  if stichtag.lt abFassung then none
  else match a with
    | .gemeinsameWohnung => some gemeinsameWirtschaft
    | .voruebergehendAuswaerts w => some (gemeinsameWirtschaft.und w)
    | .zweitunterkunftBerufsausuebung w => some (gemeinsameWirtschaft.und w)
    | .anstaltspflege v g b =>
      let litA := gemeinsameWirtschaft.und v
      let litC := v.und (Wertung.ofBool (decide (beihilfeFuerEinKindCent k ≤ b)))
      match g with
      | .nein => some litA
      | .ja => if stichtag.lt abBetraege then none else some litC
      | .offen =>
        if stichtag.lt abBetraege then none
        else some (if litA = litC then litA else .offen)
    | .sonst => some .nein

/-- § 2 Abs 5 letzter Satz FLAG (Schlussteil): Gilt das Kind bei beiden Elternteilen als haushaltszugehörig? `gemeinsamerHaushalt`:
    Die Eltern führen einen gemeinsamen Haushalt; `gehoertDazu`: das Kind gehört ihm an. `nein` heißt nur ‚nicht aus diesem Satz‘.
    `none` vor dem 1. Juni 2022. -/
def bei_beiden_eltern_zugehoerig (stichtag : Datum) (gemeinsamerHaushalt gehoertDazu : Wertung) : Option Wertung :=
  if stichtag.lt abFassung then none else some (gemeinsamerHaushalt.und gehoertDazu)

/-- § 2 Abs 6 FLAG: Trägt die Person bei steuerfreien Einkünften des Kindes die Unterhaltskosten überwiegend? Zwei Voraussetzungen:
    Sie trägt mehr als die Hälfte der um die Einkünfte geminderten Kosten (Lesart von „überwiegend“, Eingabe `ueberwiegtMinderbetrag`)
    und trägt monatlich mindestens die Familienbeihilfe für ein Kind bei (`beitragCent`, in Cent). -/
def traegtUeberwiegend (stichtag : Datum) (k : Kind) (ueberwiegtMinderbetrag : Wertung) (beitragCent : Nat) : Option Wertung :=
  if stichtag.lt abBetraege then none
  else some (ueberwiegtMinderbetrag.und (Wertung.ofBool (decide (beihilfeFuerEinKindCent k ≤ beitragCent))))

/-! ## Grundversorgung (§ 2 Abs 10) -/

/-- Angaben zur Grundversorgung: seit wann die Person bzw. das Kind Leistungen bezieht (`none`: nicht). -/
structure Grundversorgung where
  personSeit : Option Datum
  kindSeit : Option Datum
  kindErheblichBehindert : Bool
  weiteresKindErheblichBehindert : Bool
  /-- Bestand der Anspruch schon vor dem Monat, in dem der Ausschluss hinzukommt? -/
  anspruchVorher : Bool

/-- Der Monat, in dem der Ausschluss hinzukommt: der erste Bezugsmonat, frühestens Oktober 2026 (§ 2 Abs 10 gilt ab 17. Oktober 2026). -/
def hinzuMonat (seit : Datum) : Nat := max (monatVon seit) (monatVon ⟨2026, 10, 17⟩)

/-- Schließt ein seit `seit` laufender Bezug im Kalendermonat des `stichtag` aus? § 10 Abs 2: im Monat des Hinzukommens nicht, wenn der
    Anspruch schon bestand, sonst `offen`; in den Monaten danach ja. -/
def bezugSchliesstAus (stichtag : Datum) (anspruchVorher : Bool) : Option Datum → Wertung
  | none => .nein
  | some seit =>
    if monatVon stichtag < hinzuMonat seit then .nein
    else if monatVon stichtag = hinzuMonat seit then (if anspruchVorher then .nein else .offen)
    else .ja

/-- § 2 Abs 10 FLAG mit § 10 Abs 2, nur nach dem Wortlaut (ohne § 3 und Unionsrecht): Schließt die Grundversorgung die Familienbeihilfe
    im Kalendermonat des `stichtag` aus? Ist das Kind erheblich behindert, ist der Ausschluss der Person ausgenommen (Satz 3); ob dann
    der Ausschluss für das Kind (Satz 2) greift, ist `offen`. Bei einem weiteren erheblich behinderten Kind der Person ist die
    Reichweite von Satz 3 `offen`. -/
def grundversorgungSchliesstAus (stichtag : Datum) (f : Grundversorgung) : Wertung :=
  if f.kindErheblichBehindert then
    (if bezugSchliesstAus stichtag f.anspruchVorher f.kindSeit = .nein then .nein else .offen)
  else
    let w := (bezugSchliesstAus stichtag f.anspruchVorher f.personSeit).oder
      (bezugSchliesstAus stichtag f.anspruchVorher f.kindSeit)
    if f.weiteresKindErheblichBehindert then w.und .offen else w

/-! ## Einkommen (§ 5 Abs 1) -/

/-- Zu versteuerndes Einkommen eines Kalenderjahres in Euro, aufgeteilt nach den Ausnahmen des § 5 Abs 1 Satz 4. -/
structure Jahreseinkommen where
  zuVersteuern : Nat
  /-- lit a: davon vor oder nach Anspruchszeiträumen erzielt. -/
  ausserhalbDesAnspruchs : Nat
  /-- lit b. -/
  lehrentschaedigung : Nat
  /-- lit c. -/
  waisenpension : Nat
  /-- lit d. -/
  ausgleichszulage : Nat

/-- § 5 Abs 1 Satz 4 lit a bis d FLAG: das für die Grenze maßgebliche Einkommen des Kalenderjahres `jahr` (`none` vor 2026, wie die
    Grenze, und wenn die disjunkt anzugebenden Teilbeträge das Einkommen übersteigen). Lit e gilt nur für 2020 (§ 55 Abs 43). -/
def massgeblich (jahr : Nat) (e : Jahreseinkommen) : Option Nat :=
  let ausgenommen := e.ausserhalbDesAnspruchs + e.lehrentschaedigung + e.waisenpension + e.ausgleichszulage
  if jahr < 2026 ∨ e.zuVersteuern < ausgenommen then none else some (e.zuVersteuern - ausgenommen)

/-! ## Erhebliche Behinderung (§ 8 Abs 5 und 6a) -/

/-- § 8 Abs 5 FLAG: erheblich behindert: Beeinträchtigung voraussichtlich mehr als sechs Monate und Grad mindestens 50 vH oder
    voraussichtlich dauernd außerstande, sich selbst den Unterhalt zu verschaffen. -/
def erheblichBehindert (stichtag : Datum) (beeintraechtigung : Wertung) (monate grad : Nat)
    (dauerndAusserstande : Wertung) : Option Wertung :=
  if stichtag.lt abFassung then none
  else some (beeintraechtigung.und ((Wertung.ofBool (decide (6 < monate))).und
    ((Wertung.ofBool (decide (50 ≤ grad))).oder dauerndAusserstande)))

/-- § 8 Abs 6a Satz 1 FLAG: Hat eine nach lit c dauernd erwerbsunfähige Person im Kalenderjahr `jahr` Anspruch auf die erhöhte
    Familienbeihilfe, soweit es auf das Einkommen ankommt? `false`, wenn das Einkommen 17 212 € übersteigt. -/
def erhoehungBleibt (jahr einkommenEuro : Nat) : Option Bool :=
  if jahr < 2026 then none else some (decide (einkommenEuro ≤ 17212))

/-! ## Sätze -/

/-- **Befund:** Für einen Kalendermonat vor Oktober 2026 schließt § 2 Abs 10 niemanden aus, auch nicht bei Bezug von
    Grundversorgung. -/
theorem abs10_schliesst_erst_ab_oktober_2026_aus (s : Datum) (f : Grundversorgung) (h : monatVon s < monatVon ⟨2026, 10, 17⟩) :
    grundversorgungSchliesstAus s f = .nein := by
  have key : ∀ o, bezugSchliesstAus s f.anspruchVorher o = .nein := by
    intro o
    cases o with
    | none => rfl
    | some seit =>
      have hm : monatVon s < hinzuMonat seit := by
        unfold hinzuMonat
        omega
      simp [bezugSchliesstAus, hm]
  unfold grundversorgungSchliesstAus
  split
  · simp [key]
  · simp only [key]
    split <;> rfl

/-- **Befund:** Besteht das Einkommen nur aus den ausgenommenen Teilen, bleibt das maßgebliche Einkommen null; die Familienbeihilfe
    wird dann in keiner Höhe gekürzt. -/
theorem ausgenommene_einkuenfte_kuerzen_nie (a b c d jahresbeihilfe : Nat) (nach19 : Bool) :
    massgeblich 2026 ⟨a + b + c + d, a, b, c, d⟩ = some 0 ∧
      jahresbeihilfeNachKuerzungCent jahresbeihilfe 0 nach19 = jahresbeihilfe := by
  refine ⟨by simp [massgeblich], ?_⟩
  simp [jahresbeihilfeNachKuerzungCent, kuerzungEuro]

/-- **Befund (Anstaltspflege):** Ab 2026 bleibt ein Kind, das schon zum Haushalt gehörte und wegen eines Leidens nicht nur
    vorübergehend in Anstaltspflege ist, genau dann zugehörig, wenn der Beitrag mindestens die Familienbeihilfe für dieses Kind
    erreicht. -/
theorem anstaltspflege_grenze (s : Datum) (k : Kind) (w : Wertung) (b : Nat) (hf : s.lt abFassung = false)
    (h : s.lt abBetraege = false) :
    haushaltszugehoerig s k w (.anstaltspflege .ja .ja b) = some .ja ↔ beihilfeFuerEinKindCent k ≤ b := by
  simp only [haushaltszugehoerig, hf, h, Bool.false_eq_true, ite_false, Option.some.injEq]
  by_cases hb : beihilfeFuerEinKindCent k ≤ b <;> simp [hb, Wertung.ofBool, Wertung.und]

/-- **Befund (lit a):** Bei nur vorübergehender Anstaltspflege kommt es auf den Beitrag nicht an. -/
theorem voruebergehende_anstaltspflege_ohne_beitrag (s : Datum) (k : Kind) (w v : Wertung) (b c : Nat) (hf : s.lt abFassung = false) :
    haushaltszugehoerig s k w (.anstaltspflege v .nein b) = haushaltszugehoerig s k w (.anstaltspflege v .nein c) := by
  simp [haushaltszugehoerig, hf]

/-- Grenzbeispiele je Buchstabe: lit a (vorübergehend, auch ohne Beitrag, bei Anstalt und sonst), lit b (notwendige
    Zweitunterkunft), lit c (Beitrag 171,80 € gegen 171,79 €), offene Dauer und der Schlussteil. -/
example :
    haushaltszugehoerig ⟨2026, 3, 1⟩ ⟨14, false⟩ .ja (.voruebergehendAuswaerts .ja) = some .ja ∧
    haushaltszugehoerig ⟨2026, 3, 1⟩ ⟨14, false⟩ .ja (.voruebergehendAuswaerts .nein) = some .nein ∧
    haushaltszugehoerig ⟨2025, 3, 1⟩ ⟨14, false⟩ .ja (.anstaltspflege .ja .nein 0) = some .ja ∧
    haushaltszugehoerig ⟨2026, 3, 1⟩ ⟨14, false⟩ .nein (.anstaltspflege .ja .nein 0) = some .nein ∧
    haushaltszugehoerig ⟨2026, 3, 1⟩ ⟨14, false⟩ .ja (.anstaltspflege .nein .nein 0) = some .nein ∧
    haushaltszugehoerig ⟨2026, 3, 1⟩ ⟨14, false⟩ .ja (.zweitunterkunftBerufsausuebung .ja) = some .ja ∧
    haushaltszugehoerig ⟨2026, 3, 1⟩ ⟨14, false⟩ .ja (.zweitunterkunftBerufsausuebung .nein) = some .nein ∧
    haushaltszugehoerig ⟨2026, 3, 1⟩ ⟨14, false⟩ .nein (.anstaltspflege .ja .ja 17180) = some .ja ∧
    haushaltszugehoerig ⟨2026, 3, 1⟩ ⟨14, false⟩ .ja (.anstaltspflege .ja .offen 17180) = some .ja ∧
    haushaltszugehoerig ⟨2026, 3, 1⟩ ⟨14, false⟩ .ja (.anstaltspflege .ja .offen 17179) = some .offen ∧
    haushaltszugehoerig ⟨2025, 3, 1⟩ ⟨14, false⟩ .ja (.anstaltspflege .ja .offen 0) = none ∧
    bei_beiden_eltern_zugehoerig ⟨2026, 3, 1⟩ .ja .ja = some .ja ∧
    bei_beiden_eltern_zugehoerig ⟨2026, 3, 1⟩ .nein .ja = some .nein ∧
    bei_beiden_eltern_zugehoerig ⟨2026, 3, 1⟩ .ja .offen = some .offen ∧
    bei_beiden_eltern_zugehoerig ⟨2022, 5, 31⟩ .ja .ja = none ∧ bei_beiden_eltern_zugehoerig ⟨2022, 6, 1⟩ .ja .ja = some .ja ∧
    haushaltszugehoerig ⟨2026, 3, 1⟩ ⟨14, false⟩ .ja .sonst = some .nein ∧
    grundversorgungSchliesstAus ⟨2026, 11, 1⟩ ⟨some ⟨2025, 1, 1⟩, some ⟨2025, 1, 1⟩, true, false, true⟩ = .offen ∧
    grundversorgungSchliesstAus ⟨2026, 10, 31⟩ ⟨none, some ⟨2025, 1, 1⟩, true, false, true⟩ = .nein ∧
    grundversorgungSchliesstAus ⟨2026, 10, 31⟩ ⟨none, some ⟨2026, 10, 20⟩, true, false, false⟩ = .offen := by
  decide

/-- Beispiele an den Grenzen: 14 Jahre, 171,80 €; behindert 361,00 €; Grundversorgung frühestens ab Oktober 2026; 6 Monate Dauer reichen
    nicht, 7 schon; Grad 49 nur bei Erwerbsunfähigkeit; Einkommen 17 212 € lässt die Erhöhung, 17 213 € nicht. -/
example :
    haushaltszugehoerig ⟨2026, 1, 1⟩ ⟨14, false⟩ .ja (.anstaltspflege .ja .ja 17180) = some .ja ∧
    haushaltszugehoerig ⟨2026, 1, 1⟩ ⟨14, false⟩ .ja (.anstaltspflege .ja .ja 17179) = some .nein ∧
    haushaltszugehoerig ⟨2026, 1, 1⟩ ⟨14, true⟩ .ja (.anstaltspflege .ja .ja 36099) = some .nein ∧
    haushaltszugehoerig ⟨2026, 1, 1⟩ ⟨14, true⟩ .ja (.anstaltspflege .ja .ja 36100) = some .ja ∧
    haushaltszugehoerig ⟨2025, 12, 31⟩ ⟨14, false⟩ .ja (.anstaltspflege .ja .ja 17180) = none ∧
    haushaltszugehoerig ⟨2026, 1, 1⟩ ⟨14, false⟩ .nein .gemeinsameWohnung = some .nein ∧
    haushaltszugehoerig ⟨2026, 1, 1⟩ ⟨14, false⟩ .ja (.voruebergehendAuswaerts .offen) = some .offen ∧
    traegtUeberwiegend ⟨2026, 1, 1⟩ ⟨14, false⟩ .ja 17180 = some .ja ∧
    traegtUeberwiegend ⟨2026, 1, 1⟩ ⟨14, false⟩ .ja 17179 = some .nein ∧
    haushaltszugehoerig ⟨2026, 1, 1⟩ ⟨14, false⟩ .ja (.anstaltspflege .nein .ja 17180) = some .nein ∧
    grundversorgungSchliesstAus ⟨2026, 10, 31⟩ ⟨some ⟨2025, 1, 1⟩, none, false, false, true⟩ = .nein ∧
    grundversorgungSchliesstAus ⟨2026, 11, 1⟩ ⟨some ⟨2025, 1, 1⟩, none, false, false, true⟩ = .ja ∧
    grundversorgungSchliesstAus ⟨2026, 10, 31⟩ ⟨none, some ⟨2026, 10, 20⟩, false, false, false⟩ = .offen ∧
    grundversorgungSchliesstAus ⟨2026, 9, 30⟩ ⟨some ⟨2025, 1, 1⟩, none, false, false, false⟩ = .nein ∧
    grundversorgungSchliesstAus ⟨2027, 3, 1⟩ ⟨some ⟨2027, 3, 5⟩, none, false, false, true⟩ = .nein ∧
    grundversorgungSchliesstAus ⟨2027, 4, 1⟩ ⟨some ⟨2027, 3, 5⟩, none, false, false, true⟩ = .ja ∧
    grundversorgungSchliesstAus ⟨2026, 11, 1⟩ ⟨some ⟨2025, 1, 1⟩, none, true, false, true⟩ = .nein ∧
    grundversorgungSchliesstAus ⟨2026, 11, 1⟩ ⟨some ⟨2025, 1, 1⟩, none, false, true, true⟩ = .offen ∧
    erheblichBehindert ⟨2026, 1, 1⟩ .ja 6 60 .nein = some .nein ∧ erheblichBehindert ⟨2026, 1, 1⟩ .ja 7 50 .nein = some .ja ∧
    erheblichBehindert ⟨2026, 1, 1⟩ .ja 7 49 .nein = some .nein ∧ erheblichBehindert ⟨2026, 1, 1⟩ .ja 7 49 .ja = some .ja ∧
    erheblichBehindert ⟨2026, 1, 1⟩ .ja 7 49 .offen = some .offen ∧
    massgeblich 2026 ⟨20000, 1000, 1000, 500, 288⟩ = some 17212 ∧ massgeblich 2026 ⟨100, 200, 0, 0, 0⟩ = none ∧ massgeblich 2025 ⟨1, 0, 0, 0, 0⟩ = none ∧
    haushaltszugehoerig ⟨2022, 5, 31⟩ ⟨14, false⟩ .ja .gemeinsameWohnung = none ∧
    erheblichBehindert ⟨2022, 5, 31⟩ .ja 7 50 .nein = none ∧
    erhoehungBleibt 2026 17212 = some true ∧ erhoehungBleibt 2026 17213 = some false ∧ erhoehungBleibt 2025 1 = none := by
  decide

end AustrianLawLean.FLAG.Ausschluss

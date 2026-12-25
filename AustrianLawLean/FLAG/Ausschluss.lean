import AustrianLawLean.FLAG.Familienbeihilfe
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
schließt er nicht aus.

## Rechtsprechung

Abgefragt am 25. 12. 2026: `ris.py judikatur "FamLAG 1967 §2 Abs5" --gericht Vwgh` (34 Treffer, 10 gezeigt), `… §5 Abs1` (58, 10
gezeigt).
* **VwGH Ra 2023/16/0018, 12. 6. 2026** (`ECLI:AT:VWGH:2026:RA2023160018.L04`): Nach dem Stammrechtssatz (2008/15/0214) kommt es
  ausschließlich auf die einheitliche Wirtschaftsführung in einer Wohngemeinschaft an.
* **VwGH Ra 2020/16/0124, 31. 1. 2023** (`ECLI:AT:VWGH:2023:RA2020160124.L01`): lit b des Abs 5 (Zweitunterkunft für die
  Berufsausübung) erfasst die Berufsausbildung nicht. Eine Unterkunft am Studienort fällt deshalb nicht unter lit b; ob sie ein
  vorübergehender Aufenthalt (lit a) ist, entscheidet der Aufrufer.

## Lesarten

* „Familienbeihilfe für ein Kind“ in Abs 5 lit c und Abs 6 ist der Betrag nach § 8 Abs 2 für das Alter dieses Kindes, ohne
  Geschwisterzuschlag.
* Abs 10 Satz 3 nimmt „Personen“ aus; das Modell liest die Ausnahme für beide Ausschlüsse (Person und Kind).
* „mehr als sechs Monaten“: Die Dauer ist in vollen Monaten anzugeben, ein angefangener siebenter zählt als sieben.

## Befunde

* **Grundversorgung seit 17. Oktober 2026 (`grundversorgung_erst_ab_oktober_2026`):** Vorher schloss sie nach § 2 Abs 10 nicht aus.
* **Ausgenommenes Einkommen kürzt nie (`ausgenommene_einkuenfte_kuerzen_nie`):** Lehrlingsentschädigung, Waisenpension, Ausgleichs-
  und Ergänzungszulage und die genannten Pauschalentschädigungen zählen nicht zur Grenze.

## Nicht modelliert

* Die Feststellung des Grades der Behinderung (Einschätzungsverordnung, Bescheinigung, § 8 Abs 6), die Neufeststellung alle fünf Jahre.
* § 2 Abs 3, 3a, 4, 7, 8 (Kindbegriff, Krisenpflege, Kosten, Ausgedinge, Mittelpunkt der Lebensinteressen), die Aufteilung bei
  gemeinsamem Haushalt (§ 2a) und die Ausschlüsse nach § 5 Abs 2 bis 4.
* Die Ermittlung des zu versteuernden Einkommens nach § 33 Abs 1 EStG 1988 selbst.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 2 Abs 5, 6, 10, 5 Abs 1, 8 Abs 5, 6a FLAG 1967: Haushalt, Grundversorgung, Einkommensausnahmen, erhebliche Behinderung | `grundversorgung_erst_ab_oktober_2026`, `ausgenommene_einkuenfte_kuerzen_nie`, `anstaltspflege_grenze`

namespace AustrianLawLean.FLAG.Ausschluss

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.FLAG.Familienbeihilfe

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
  /-- § 2 Abs 5 lit c: nicht nur vorübergehende Anstaltspflege, Beitrag in Cent im Monat. -/
  | anstaltspflege (beitragCent : Nat)
  | sonst

/-- § 2 Abs 5 FLAG: Gehört das Kind zum Haushalt der Person? `gemeinsameWirtschaft` ist die einheitliche Wirtschaftsführung; ohne
    sie gehört auch ein Kind in derselben Wohnung nicht dazu. -/
def haushaltszugehoerig (stichtag : Datum) (k : Kind) (gemeinsameWirtschaft : Wertung) (a : Aufenthalt) : Option Wertung :=
  if stichtag.lt abFassung then none
  else match a with
    | .gemeinsameWohnung => some gemeinsameWirtschaft
    | .voruebergehendAuswaerts w => some (gemeinsameWirtschaft.und w)
    | .zweitunterkunftBerufsausuebung w => some (gemeinsameWirtschaft.und w)
    | .anstaltspflege b =>
      if stichtag.lt abBetraege then none else some (Wertung.ofBool (decide (beihilfeFuerEinKindCent k ≤ b)))
    | .sonst => some .nein

/-- § 2 Abs 6 FLAG: Trägt die Person bei steuerfreien Einkünften des Kindes die Unterhaltskosten überwiegend? `kosten`, `steuerfrei`
    und `beitrag` in Cent im Monat: mehr als die Hälfte der um die Einkünfte geminderten Kosten (Lesart von „überwiegend“, hier
    Eingabe `ueberwiegtMinderbetrag`) und mindestens die Familienbeihilfe für ein Kind. -/
def traegtUeberwiegend (stichtag : Datum) (k : Kind) (ueberwiegtMinderbetrag : Wertung) (beitragCent : Nat) : Option Wertung :=
  if stichtag.lt abBetraege then none
  else some (ueberwiegtMinderbetrag.und (Wertung.ofBool (decide (beihilfeFuerEinKindCent k ≤ beitragCent))))

/-! ## Grundversorgung (§ 2 Abs 10) -/

/-- § 2 Abs 10 FLAG: Schließt die Grundversorgung die Familienbeihilfe aus? Bis 16. Oktober 2026 nicht (der Absatz fehlte). Kein
    Ausschluss, wenn das Kind erheblich behindert ist. -/
def grundversorgungSchliesstAus (stichtag : Datum) (personBezieht kindBezieht kindErheblichBehindert : Bool) : Bool :=
  !stichtag.lt ⟨2026, 10, 17⟩ && !kindErheblichBehindert && (personBezieht || kindBezieht)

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
  /-- lit e. -/
  pauschalentschaedigung : Nat

/-- § 5 Abs 1 Satz 4 FLAG: das für die Grenze maßgebliche Einkommen des Kalenderjahres `jahr` (`none` vor 2026, wie die Grenze). Die
    Teilbeträge sind disjunkt anzugeben. -/
def massgeblich (jahr : Nat) (e : Jahreseinkommen) : Option Nat :=
  if jahr < 2026 then none else some (e.zuVersteuern - (e.ausserhalbDesAnspruchs + e.lehrentschaedigung + e.waisenpension + e.ausgleichszulage + e.pauschalentschaedigung))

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

/-- **Befund:** Vor dem 17. Oktober 2026 schließt § 2 Abs 10 niemanden aus, auch nicht bei Bezug von Grundversorgung. -/
theorem grundversorgung_erst_ab_oktober_2026 (s : Datum) (p k b : Bool) (h : s.lt ⟨2026, 10, 17⟩ = true) :
    grundversorgungSchliesstAus s p k b = false := by
  simp [grundversorgungSchliesstAus, h]

/-- **Befund:** Besteht das Einkommen nur aus den ausgenommenen Teilen, bleibt das maßgebliche Einkommen null; die Familienbeihilfe
    wird dann in keiner Höhe gekürzt. -/
theorem ausgenommene_einkuenfte_kuerzen_nie (a b c d e jahresbeihilfe : Nat) (nach19 : Bool) :
    massgeblich 2026 ⟨a + b + c + d + e, a, b, c, d, e⟩ = some 0 ∧
      jahresbeihilfeNachKuerzungCent jahresbeihilfe 0 nach19 = jahresbeihilfe := by
  refine ⟨by simp [massgeblich], ?_⟩
  simp [jahresbeihilfeNachKuerzungCent, kuerzungEuro]

/-- **Befund (Anstaltspflege):** Ab 2026 gehört ein Kind in Anstaltspflege genau dann zum Haushalt, wenn der Beitrag mindestens die
    Familienbeihilfe für dieses Kind erreicht (auch unabhängig davon, ob sonst gemeinsam gewirtschaftet wird). -/
theorem anstaltspflege_grenze (s : Datum) (k : Kind) (w : Wertung) (b : Nat) (hf : s.lt abFassung = false)
    (h : s.lt abBetraege = false) :
    haushaltszugehoerig s k w (.anstaltspflege b) = some .ja ↔ beihilfeFuerEinKindCent k ≤ b := by
  simp only [haushaltszugehoerig, hf, h, Bool.false_eq_true, ite_false, Option.some.injEq]
  by_cases hb : beihilfeFuerEinKindCent k ≤ b <;> simp [hb, Wertung.ofBool]

/-- Beispiele an den Grenzen: 14 Jahre, 171,80 €; behindert 361,00 €; Grundversorgung ab 17. Oktober 2026; 6 Monate Dauer reichen
    nicht, 7 schon; Grad 49 nur bei Erwerbsunfähigkeit; Einkommen 17 212 € lässt die Erhöhung, 17 213 € nicht. -/
example :
    haushaltszugehoerig ⟨2026, 1, 1⟩ ⟨14, false⟩ .ja (.anstaltspflege 17180) = some .ja ∧
    haushaltszugehoerig ⟨2026, 1, 1⟩ ⟨14, false⟩ .ja (.anstaltspflege 17179) = some .nein ∧
    haushaltszugehoerig ⟨2026, 1, 1⟩ ⟨14, true⟩ .ja (.anstaltspflege 36099) = some .nein ∧
    haushaltszugehoerig ⟨2026, 1, 1⟩ ⟨14, true⟩ .ja (.anstaltspflege 36100) = some .ja ∧
    haushaltszugehoerig ⟨2025, 12, 31⟩ ⟨14, false⟩ .ja (.anstaltspflege 17180) = none ∧
    haushaltszugehoerig ⟨2026, 1, 1⟩ ⟨14, false⟩ .nein .gemeinsameWohnung = some .nein ∧
    haushaltszugehoerig ⟨2026, 1, 1⟩ ⟨14, false⟩ .ja (.voruebergehendAuswaerts .offen) = some .offen ∧
    traegtUeberwiegend ⟨2026, 1, 1⟩ ⟨14, false⟩ .ja 17180 = some .ja ∧
    traegtUeberwiegend ⟨2026, 1, 1⟩ ⟨14, false⟩ .ja 17179 = some .nein ∧
    grundversorgungSchliesstAus ⟨2026, 10, 16⟩ true false false = false ∧
    grundversorgungSchliesstAus ⟨2026, 10, 17⟩ true false false = true ∧
    grundversorgungSchliesstAus ⟨2026, 10, 17⟩ false true false = true ∧
    grundversorgungSchliesstAus ⟨2026, 10, 17⟩ true true true = false ∧
    erheblichBehindert ⟨2026, 1, 1⟩ .ja 6 60 .nein = some .nein ∧ erheblichBehindert ⟨2026, 1, 1⟩ .ja 7 50 .nein = some .ja ∧
    erheblichBehindert ⟨2026, 1, 1⟩ .ja 7 49 .nein = some .nein ∧ erheblichBehindert ⟨2026, 1, 1⟩ .ja 7 49 .ja = some .ja ∧
    erheblichBehindert ⟨2026, 1, 1⟩ .ja 7 49 .offen = some .offen ∧
    massgeblich 2026 ⟨20000, 1000, 1000, 500, 200, 88⟩ = some 17212 ∧ massgeblich 2025 ⟨1, 0, 0, 0, 0, 0⟩ = none ∧
    haushaltszugehoerig ⟨2022, 5, 31⟩ ⟨14, false⟩ .ja .gemeinsameWohnung = none ∧
    erheblichBehindert ⟨2022, 5, 31⟩ .ja 7 50 .nein = none ∧
    erhoehungBleibt 2026 17212 = some true ∧ erhoehungBleibt 2026 17213 = some false ∧ erhoehungBleibt 2025 1 = none := by
  decide

end AustrianLawLean.FLAG.Ausschluss

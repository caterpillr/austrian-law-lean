import AustrianLawLean.ASVG.Versehrtenrente
import AustrianLawLean.ASVG.Rentenaenderung183
import AustrianLawLean.ASVG.Rentenanfall204
import AustrianLawLean.ASVG.Gesamtrente210
import AustrianLawLean.ASVG.Bemessung181a
import AustrianLawLean.ASVG.HinterbliebeneUnfall214

/-!
# BSVG: Bemessungsgrundlage, Betriebsrente, Neufeststellung, Wegfall und Abfindung (§§ 148f bis 148j, 149d bis 149f, 149i bis 149l)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Gesetzesnummer `10008431`.
Fassung: § 148f (`NOR40088292`), § 148g (`NOR40006206`), § 148h (`NOR40006207`), § 148i (`NOR40088298`),
§ 148j (`NOR40241538`), § 149d (`NOR40105293`), § 149e (`NOR40006231`), § 149f (`NOR40015902`), § 149i (`NOR40006235`),
§ 149j (`NOR40006236`), § 149k (`NOR40066249`), § 149l (`NOR40211478`).
Für Versicherungsfälle vor 1999 rechnet das Modell nicht. BGBl. I Nr. 146/2026 ändert keinen dieser Paragraphen.
Beträge 2026 (RIS-Anmerkungen zu § 148f) und 2027 (BGBl. II Nr. 386/2026, Art 1 Z 35 bis 37): 27 763,04 Euro (Abs 1),
17 637,61 und 8 818,14 Euro (Abs 3).

Personenkreis: in der bäuerlichen Unfallversicherung nach § 3 Abs 1 BSVG Versicherte; kein Geburtsjahrgang.

**Vergleich mit dem ASVG:** § 148h stimmt mit § 183 ASVG, § 149e mit § 205, § 149f mit § 205a, § 149i sinngemäß mit § 208
überein (gerechnet darüber). Anders als im ASVG: Mindestdauer der Minderung ein Jahr statt drei Monaten, Anfall ein Jahr
nach dem Versicherungsfall, kein Anspruch bei Eigenpension (§ 149d), eigene feste Bemessungsgrundlage (§ 148f), Wegfall bei
Betriebsaufgabe und Pension (§ 148i), Abfindung zur Hälfte des Rentenwerts (§ 148j). Eine Gesamtvergütung wie § 209
Abs 2 ASVG und eine Erhöhung der Teilrente bei Arbeitslosigkeit (§ 205 Abs 3) gibt es nicht.

Zitate:
* **§ 149d Abs 1 Z 1 BSVG:** „die Erwerbsfähigkeit der/des Versehrten durch die Folgen eines Arbeitsunfalls oder einer
  Berufskrankheit über ein Jahr nach dem Eintritt des Versicherungsfalles hinaus um mindestens 20% vermindert ist und“
* **§ 149d Abs 3 BSVG:** „Die Betriebsrente fällt ein Jahr nach dem Tag an, der dem Eintritt des Versicherungsfalles folgt.“
* **§ 149e Abs 2 Z 1 BSVG:** „völlig erwerbsunfähig ist, 66 2/3% der Bemessungsgrundlage (Vollrente);“
* **§ 148j Abs 1 Satz 1 BSVG:** „Betriebsrenten können mit Zustimmung des/der Versehrten durch Gewährung eines der Hälfte des
  Wertes der Rente entsprechenden Kapitals ganz oder teilweise abgefunden werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 1. Jänner 2027 (Justiz, Rechtssätze): `BSVG §148f` 1, `§148h` 1, `§148i` 4, `§148j` 3, `§149d` 3, `§149e` 1,
`§149l` 2, `§149i` und `§149k` je 0 Treffer. VwGH, VfGH, BVwG nicht abgefragt.

* **OGH RS0088972** (`ECLI:AT:OGH0002:1987:RS0088972`): »Der Grad der Minderung der Erwerbsfähigkeit ist abstrakt zu prüfen.« (Eingabe `grad`.)
* **OGH RS0120310** (`ECLI:AT:OGH0002:2005:RS0120310`): »Die Minderung der Erwerbsfähigkeit im Bereich der bäuerlichen Unfallversicherung ist weiterhin abstrakt in Bezug auf alle dem Versehrten auf dem allgemeinen Arbeitsmarkt noch zumutbaren Tätigkeiten zu beurteilen.« (Eingabe `grad`.)
* **OGH RS0084194** (`ECLI:AT:OGH0002:1988:RS0084194`, ASVG § 183 und BSVG § 148h): »Entscheidend ist, ob sich der tatsächliche Zustand des Versicherten seit der die Grundlage der Gewährung bildenden Untersuchung wesentlich geändert hat.«
* **OGH RS0128949** (`ECLI:AT:OGH0002:2013:RS0128949`): Die geminderte Bemessungsgrundlage des § 148f Abs 3 Z 2 ist verfassungsrechtlich unbedenklich.
* **OGH RS0124576** (`ECLI:AT:OGH0002:2009:RS0124576`): Seit BGBl. I Nr. 60/2006 zählt der Eigenpensionsbezug zum Zeitpunkt des Rentenanfalls, nicht des Versicherungsfalls.
* **OGH RS0126535** (`ECLI:AT:OGH0002:2010:RS0126535`): Die Schwerversehrtheit fällt weg, wenn die Betriebsrente nach § 148j Abs 2 abgefunden ist: `schwerversehrt` erhält als Grade nur Renten mit bestehendem Anspruch.
* **OGH RS0128663** (`ECLI:AT:OGH0002:2012:RS0128663`): Unfälle nach ASVG sind bei § 149l Abs 3 lit a nur Stütztatbestand.
* **OGH RS0118068** (`ECLI:AT:OGH0002:2003:RS0118068`): Für das Versehrtengeld zählt jeder Versicherungsfall allein (`BSVG/UvGeld.lean`).
* OGH RS0119413, RS0119824, RS0120498 (Anfechtungen beim Verfassungsgerichtshof, ältere Fassungen) und RS0122833, RS0123143 (frühere Fassung des § 148i): nicht angewandt; die Entscheidungen des Verfassungsgerichtshofs sind nicht gelesen.
* OGH RS0124744: zählt abgefundene Betriebsrente bei der Ausgleichszulage (alte Fassung, siehe `BSVG/PvAusgleichszulage.lean`).

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz**
* § 149e Abs 2 Z 2 spricht vom „Grad der Minderung der Erwerbstätigkeit“; Abs 1 und § 149d Abs 1 Z 1 sprechen von der
  Erwerbsfähigkeit. Gerechnet ist die Erwerbsfähigkeit.
* § 149d Abs 1 Z 2: Ob „im Falle eines Pensionsanspruchs“ nach ASVG oder GSVG die Rente bis zum Regelpensionsalter ausschließt
  oder nur danach, folgt aus dem Satz: gerechnet ist, dass sie bis dahin möglich ist.
* § 148f Abs 2 verlangt den Vergleich „abweichend von Abs. 1“; für die Fälle des Abs 3 (geminderte Beträge) nimmt das Modell
  ihn nicht an.
* § 149l Abs 1 Satz 3 nennt die „jüngst“ einbezogene Grundlage, wenn alle maßgeblichen Fälle eine andere als die nach § 148f
  Abs 1 haben.

## Befunde

* **Betriebsrente ab einem Jahr (`bsvg_uv_anfall`):** Sie fällt ein Jahr nach dem Tag nach dem Versicherungsfall an.
* **Vollrente 2027 (`bsvg_uv_vollrente`):** Bei der festen Bemessungsgrundlage von 27 763,04 Euro beträgt die Vollrente
  18 508,69 Euro im Jahr.
* **Wegfall bei Pension (`bsvg_uv_wegfall`):** Eine Dauerrente fällt spätestens mit der Alterspension weg, außer sie wird
  nach § 148i Abs 4 weiter gewährt.

## Annahmen und Lesarten

* Alle Beträge in Cent, abgerundet. Die Aufwertung ab 2028 ist nicht gerechnet.
* § 149d Abs 1 Z 1: „über ein Jahr hinaus“ verlangt Minderung noch nach dem Jahrestag.
* § 148i Abs 1: Bei Betriebsaufgabe und Pension zählt der frühere Tag.
* § 148i Abs 4: „den eineinhalbfachen Richtsatz“ ist der der eigenen Lage (allein oder mit Ehegatten, § 141 Abs 1 lit a); er ist Eingabe.

## Mutation

Geprüft am 1. Jänner 2027 mit tools/mutiere.py. Äquivalent sind die Vertauschungen in `jahresrente` (Produkt), `anspruch`, `zeitschrankeFrei` und `vorlaeufigPflicht` (symmetrische Verknüpfungen) sowie ≤ statt < in `frueheste`, `auszahlungAb` und `wegfallWeitergewaehrt` (bei Gleichheit dasselbe Datum).

## Nicht modelliert

* @nicht-modelliert p148f/abs3/s1/satz2: RIS-Anmerkung mit den aufgewerteten Beträgen; die Werte 2026 sind in `betraege148f`.
* @nicht-modelliert p148f/abs3/z3/s1: Fortsetzung der RIS-Anmerkung mit den Beträgen 2007 bis 2026.
* @nicht-modelliert p148j/abs3/satz1: Die versicherungsmathematische Berechnung steht in einer Verordnung, die nicht gefunden ist; das Kapital ist Eingabe.
* @nicht-modelliert p148j/abs3/satz2: Verordnungsermächtigung.
* @nicht-modelliert p149f/abs2: Verweis auf die Regeln der Betriebsrente; Wegfall und Ruhen werden für die Zusatzrente nicht getrennt gerechnet.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 148f bis 149l BSVG, OGH RS0088972 | `bsvg_uv_anfall`, `bsvg_uv_vollrente`, `bsvg_uv_wegfall`

namespace AustrianLawLean.BSVG.UvRente

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## § 148f: Bemessungsgrundlage -/

/-- § 148f Abs 1 und 3: feste Jahresbeträge in Cent: (Abs 1, Abs 3 höher, Abs 3 niedriger). -/
def betraege148f : Nat → Option (Nat × Nat × Nat)
  | 2026 => some (2685014, 1705765, 852818)
  | 2027 => some (2776304, 1763761, 881814)
  | _ => none

/-- Wofür die Grundlage gebraucht wird. -/
inductive Zweck where
  | schwerversehrtenRente | versehrtengeldEinmal | witwenrente | sonstige
  deriving DecidableEq, Repr

/-- § 148f Abs 3: die Ausnahmefälle. -/
inductive Lage where
  | keine
  /-- Z 1: Jagd- oder Fischereipacht; `ueberwiegendDavon`: der Lebensunterhalt wird überwiegend daraus bestritten. -/
  | jagdFischerei (ueberwiegendDavon : Bool)
  /-- Z 2: beim Rentenanfall schon Pension (geminderte Arbeitsfähigkeit ASVG, Erwerbsunfähigkeit GSVG) oder Ruhegenuss wegen
  Dienstunfähigkeit. -/
  | andereErwerbsunfaehigkeitspension
  /-- Z 3: beim Rentenanfall schon Erwerbsunfähigkeitspension nach dem BSVG; `neuesVerhaeltnis`: der Versicherungsfall tritt in
  einem erst danach begründeten Versicherungsverhältnis ein. -/
  | eigeneErwerbsunfaehigkeitspension (neuesVerhaeltnis : Bool)
  deriving DecidableEq, Repr

/-- § 148f Abs 3: Greift ein Ausnahmefall? -/
def ausnahme : Lage → Bool
  | .keine => false
  | .jagdFischerei u => !u
  | .andereErwerbsunfaehigkeitspension => true
  | .eigeneErwerbsunfaehigkeitspension n => n

/-- § 148f Abs 1 bis 3: Bemessungsgrundlage in Cent je Jahr. Ohne Ausnahme: der feste Betrag oder die Grundlage nach § 179
Abs 1 ASVG, je nachdem was höher ist (`asvg179`, `none`: nicht ermittelt, dann offen). Mit Ausnahme: der höhere Abs-3-Betrag
für Schwerversehrtenrente, Versehrtengeld nach § 149g Abs 3 und Witwen(Witwer)rente, sonst der niedrigere.
    @key p148f/abs1/satz1
    @key p148f/abs1/satz2
    @key p148f/abs2/satz1
    @key p148f/abs2/satz2
    @key p148f/abs3/satz1
    @key p148f/abs3/z1
    @key p148f/abs3/z2
    @key p148f/abs3/z3/satz1
    @key p148f/abs3/s1/satz1 -/
def bemessungsgrundlage (jahr : Nat) (l : Lage) (z : Zweck) (asvg179 : Option Nat) : Option Nat :=
  (betraege148f jahr).bind (fun b =>
    if ausnahme l then some (match z with | .sonstige => b.2.2 | _ => b.2.1)
    else asvg179.map (fun g => max b.1 g))

/-! ## § 148g, § 149e, § 149f: Höhe -/

/-- § 148g: Renten der §§ 149e, 149f, 149o und 149r monatlich in Höhe eines Vierzehntels (Cent, untere und obere Rundung).
    @key p148g/t1 -/
def monatlich (stichtag : Datum) (jahresCent : Nat) : Option (Nat × Nat) := ASVG.Bemessung181a.monatsrente stichtag jahresCent

/-- § 149e Abs 1 und 2: Jahresrente in Cent: Vollrente 66 2/3 % der Grundlage, Teilrente nach dem Grad der Minderung.
    @key p149e/abs1
    @key p149e/abs2/satz1
    @key p149e/abs2/z1
    @key p149e/abs2/z2 -/
def jahresrente (bgl grad : Nat) : Nat := ASVG.Versehrtenrente.jahresrente bgl grad

/-- § 149e Abs 3: Schwerversehrte: Renten, deren Hundertsätze zusammen 50 erreichen.
    @key p149e/abs3 -/
def schwerversehrt (grade : List Nat) : Bool := ASVG.Versehrtenrente.schwerversehrt grade

/-- § 149f Abs 1: Zusatzrente: 20 % der Betriebsrente unter 70 %, 50 % ab 70 % Minderung.
    @key p149f/abs1/satz1
    @key p149f/abs1/z1
    @key p149f/abs1/z2
    @key p149f/abs1/s1 -/
def zusatzrente (grade : List Nat) (rente : Nat) : Nat := ASVG.Versehrtenrente.zusatzrente grade rente

/-! ## § 149d: Anspruch und Anfall -/

/-- § 149d Abs 1 Z 2: Pension oder Ruhegenuss beim Rentenanfall. -/
inductive Pensionslage where
  | keine
  | alterspension
  /-- Ruhegenuss, nicht wegen Dienstunfähigkeit. -/
  | ruhegenuss
  /-- Pension wegen geminderter Arbeitsfähigkeit (ASVG), Erwerbsunfähigkeit (GSVG) oder Ruhegenuss wegen Dienstunfähigkeit. -/
  | andereMinderung (regelpensionsalterErreicht : Bool)
  /-- Erwerbsunfähigkeitspension nach dem BSVG: durch den Arbeitsunfall oder die Krankheit herbeigeführt (`kausal`), Anfall
  binnen Jahresfrist nach dem Versicherungsfall. -/
  | eigeneEwuPension (kausal binnenJahresfrist : Wertung) (regelpensionsalterErreicht : Bool)
  deriving DecidableEq, Repr

/-- § 149d Abs 1 Z 2: Steht die Pensionslage nicht entgegen? -/
def pensionslageOffen : Pensionslage → Wertung
  | .keine => ja
  | .alterspension => nein
  | .ruhegenuss => nein
  | .andereMinderung r => ofBool (!r)
  | .eigeneEwuPension k b r => und k (und b (ofBool (!r)))

/-- § 149d Abs 1 Schlussteil Satz 1: Entfällt die Voraussetzung der Z 2? `jagdOhneUeberwiegen`: Unfall aus Jagd- oder
Fischereipacht ohne überwiegenden Lebensunterhalt; `neuesVerhaeltnisVorRPA`: Versicherungsverhältnis erstmals nach Anfall
einer BSVG-Erwerbsunfähigkeitspension, vor dem Regelpensionsalter begründet.
    @key p149d/abs1/s1/satz1 -/
def z2Entfaellt (jagdOhneUeberwiegen neuesVerhaeltnisVorRPA : Bool) : Bool := jagdOhneUeberwiegen || neuesVerhaeltnisVorRPA

/-- § 149d Abs 2: Mindestgrad: 20 %, bei einer Berufskrankheit nach § 148e Abs 2 50 %. -/
def mindestgrad (einzelfallBK : Bool) : Nat := ASVG.Versehrtenrente.mindestgrad einzelfallBK

/-- § 149d Abs 1 und 2: Anspruch auf Betriebsrente: Die Minderung besteht noch nach dem Jahrestag des Versicherungsfalls
(`letzterTag`), erreicht den Mindestgrad, und die Pensionslage steht nicht entgegen (oder Z 2 entfällt). Vor 1999 offen.
    @key p149d/abs1/satz1
    @key p149d/abs1/z1
    @key p149d/abs1/z2
    @key p149d/abs1/s1/satz2
    @key p149d/abs2 -/
def anspruch (einzelfallBK : Bool) (grad : Nat) (versFall letzterTag : Datum) (p : Pensionslage)
    (jagdOhneUeberwiegen neuesVerhaeltnisVorRPA : Bool) : Wertung :=
  if Datum.lt versFall ⟨1999, 1, 1⟩ then offen
  else und (ofBool (decide (mindestgrad einzelfallBK ≤ grad) && Datum.lt (Datum.plusJahre versFall 1) letzterTag))
    (if z2Entfaellt jagdOhneUeberwiegen neuesVerhaeltnisVorRPA then ja else pensionslageOffen p)

/-- § 149d Abs 3: Anfall ein Jahr nach dem Tag, der dem Eintritt des Versicherungsfalles folgt.
    @key p149d/abs3 -/
def anfall (versFall : Datum) : Datum := Datum.plusJahre versFall.folgetag 1

/-! ## § 148h: Neufeststellung -/

/-- § 148h Abs 1: Wesentliche Änderung (mindestens 10 Prozentpunkte, Anspruch oder Schwerversehrtheit, länger als drei Monate);
dann ist neu festzustellen.
    @key p148h/abs1/satz1
    @key p148h/abs1/satz2 -/
def wesentlich (stichtag : Datum) (a : ASVG.Rentenaenderung183.Aenderung) : Wertung :=
  ASVG.Rentenaenderung183.wesentlich stichtag a

/-- § 148h Abs 2: Steht die Jahresschranke am `tag` nicht entgegen?
    @key p148h/abs2/satz1
    @key p148h/abs2/satz2 -/
def zeitschrankeFrei (versFall letzte tag : Datum) (dauerrente : Option Datum) (heilbehandlung behoben : Bool) : Wertung :=
  ASVG.Rentenaenderung183.zeitschrankeFrei versFall letzte tag dauerrente heilbehandlung behoben

/-! ## § 148i: Wegfall -/

/-- Stand der Rente. -/
inductive Rentenstand where
  | dauerrente
  /-- Vorläufige Rente: ist nach der Entwicklung eine Dauerrente zu erwarten? -/
  | vorlaeufig (dauerrenteErwartet : Wertung)
  deriving DecidableEq, Repr

/-- Was mit der Rente geschieht. -/
inductive Folge where
  | laeuft
  | faelltWeg (am : Datum)
  /-- § 148i Abs 3: Abfindung durch Einmalzahlung (Ausmaß und voraussichtliche Bezugsdauer). -/
  | einmalzahlung (am : Datum)
  | weitergewaehrt
  | offen
  deriving DecidableEq, Repr

/-- Der frühere der gegebenen Tage. -/
def frueheste : List (Option Datum) → Option Datum
  | [] => none
  | none :: r => frueheste r
  | some d :: r => match frueheste r with
    | none => some d
    | some e => some (if Datum.lt e d then e else d)

/-- § 148i Abs 1 bis 3 und 5: Wann fällt die Betriebsrente weg? `aufgabe`: Tag der Betriebsaufgabe; `ewuPension`: Anfall einer
BSVG-Erwerbsunfähigkeitspension; `alterspension`: Anfall einer Alterspension oder eines Ruhegenusses; `nachRPA`: bei Bezug einer
Minderungspension der Monatserste nach dem Regelpensionsalter (Abs 5). `weiter`: Ergebnis von Abs 4 (weiter gewähren). Abs 4
weicht nur für Betriebsaufgabe und Erwerbsunfähigkeitspension ab; nehmen Alterspension oder Regelpensionsalter die Rente schon
an diesem Tag, hilft er nicht.
    @key p148i/abs1/satz1
    @key p148i/abs2
    @key p148i/abs3
    @key p148i/abs5/satz1
    @key p148i/abs5/satz2 -/
def folge (s : Rentenstand) (aufgabe ewuPension alterspension nachRPA : Option Datum) (weiter : Wertung) : Folge :=
  let alter := frueheste [alterspension, nachRPA]
  match frueheste [aufgabe, ewuPension, alter] with
  | none => .laeuft
  | some t => match if alter = some t then nein else weiter with
    | .ja => .weitergewaehrt
    | .offen => .offen
    | .nein => match s with
      | .dauerrente => .faelltWeg t
      | .vorlaeufig .ja => .faelltWeg t
      | .vorlaeufig .nein => .einmalzahlung t
      | .vorlaeufig .offen => .offen

/-- § 148i Abs 1 Satz 2 und 3: Bei befristeter BSVG-Erwerbsunfähigkeitspension lebt die Rente am Monatsersten nach deren
Wegfall wieder auf.
    @key p148i/abs1/satz2
    @key p148i/abs1/satz3 -/
def wiederaufleben (pensionEndet : Datum) : Datum := ASVG.HinterbliebeneUnfall214.naechsterErster pensionEndet

/-- § 148i Abs 1 Satz 3: In den ersten drei Monaten im ursprünglichen Ausmaß; danach nicht geregelt. -/
def wiederauflebenBetrag (monat urspruenglich : Nat) : Option Nat := if monat ≤ 3 then some urspruenglich else none

/-- § 148i Abs 1 Satz 4: Ausgezahlt wird frühestens, wenn die Antragsfrist ungenutzt verstrichen ist oder kein Anspruch auf
Weitergewährung besteht (`klarAb`).
    @key p148i/abs1/satz4 -/
def auszahlungAb (aufleben klarAb : Datum) : Datum := if Datum.lt aufleben klarAb then klarAb else aufleben

/-- § 148i Abs 4 Satz 2: Einkommen ohne Unterhaltsansprüche und ohne die weiter gebührende Betriebsrente (nach § 140).
    @key p148i/abs4/satz2 -/
def einkommen (gesamt unterhalt betriebsrente : Nat) : Nat := gesamt - unterhalt - betriebsrente

/-- § 148i Abs 4 Satz 1: Weiter gewähren, wenn Betriebsaufgabe oder BSVG-Erwerbsunfähigkeitspension durch den Unfall verursacht
sind und das Einkommen im Folgemonat den eineinhalbfachen Richtsatz nicht übersteigt (Cent).
    @key p148i/abs4/satz1 -/
def weitergewaehren (kausal : Wertung) (einkommenCent richtsatz : Nat) : Wertung :=
  und kausal (ofBool (decide (2 * einkommenCent ≤ 3 * richtsatz)))

/-- § 148i Abs 4 Satz 3: Die weiter gewährte Rente fällt auf Antrag mit Ende des Antragsmonats weg, wenn das Einkommen im Monat
davor den eineinhalbfachen Richtsatz übersteigt, spätestens mit dem Monatsersten nach dem Regelpensionsalter.
    @key p148i/abs4/satz3 -/
def wegfallWeitergewaehrt (antragsmonatsende : Option Datum) (einkommenVorher richtsatz : Nat) (rpaErster : Datum) : Datum :=
  match antragsmonatsende with
  | some e => if 3 * richtsatz < 2 * einkommenVorher && Datum.lt e rpaErster then e else rpaErster
  | none => rpaErster

/-! ## § 148j: Abfindung und Abfertigung -/

/-- § 148j Abs 1 Satz 1: Abfindung nur mit Zustimmung, dann kann sie gewährt werden.
    @key p148j/abs1/satz1 -/
def abfindung (zustimmung : Bool) : ASVG.Rentenaenderung183.Ergebnis := if zustimmung then .kann else .ausgeschlossen

/-- § 148j Abs 1 Satz 1: Das Kapital entspricht dem halben Wert der Rente (Cent, untere und obere Rundung). -/
def kapital (wertDerRente : Nat) : Nat × Nat := (wertDerRente / 2, (wertDerRente + 1) / 2)

/-- § 148j Abs 1 Satz 2: Nach der (ganzen) Abfindung wird die halbe Rente bis zum Wegfall weitergewährt; bei teilweiser
Abfindung nennt der Satz das Ausmaß nicht.
    @key p148j/abs1/satz2 -/
def restrente (ganz : Bool) (rente : Nat) : Option Nat := if ganz then some (rente / 2) else none

/-- § 148j Abs 1 Satz 3: Für die Schwerversehrtheit zählen die Hundertsätze zum Zeitpunkt der Abfindung.
    @key p148j/abs1/satz3 -/
def schwerversehrtNachAbfindung (gradeBeiAbfindung : List Nat) : Bool := schwerversehrt gradeBeiAbfindung

/-- § 148j Abs 1 Satz 4: Über 25 % der Vollrente ist der Sozialhilfeträger vorher anzuhören.
    @key p148j/abs1/satz4 -/
def sozialhilfeAnhoeren (renteProzentDerVollrente : Nat) : Bool := decide (25 < renteProzentDerVollrente)

/-- § 148j Abs 2 Satz 1: Statt einer nach § 148i weggefallenen Rente gebührt eine Abfertigung, außer nach einer Abfindung mit
weitergewährter Rente.
    @key p148j/abs2/satz1 -/
def abfertigungGebuehrt (weggefallenNach148i nachAbfindungWeitergewaehrt : Bool) : Bool :=
  weggefallenNach148i && !nachAbfindungWeitergewaehrt

/-- § 148j Abs 2 Satz 2: Wird eine befristete Pension unbefristet, wird am Monatsersten danach abgefertigt; dem Kapital liegt das
Rentenausmaß beim ersten Wegfall zugrunde, bei späterer Gesamtrente das bei deren Bildung.
    @key p148j/abs2/satz2 -/
def abfertigungsStichtag (unbefristetZuerkannt : Datum) (gradErsterWegfall : Nat) (gradGesamtrente : Option Nat) : Datum × Nat :=
  (ASVG.HinterbliebeneUnfall214.naechsterErster unbefristetZuerkannt, gradGesamtrente.getD gradErsterWegfall)

/-- § 148j Abs 3 Satz 3: Über den Stichtag hinaus Bezahltes wird auf das Kapital angerechnet.
    @key p148j/abs3/satz3 -/
def abfertigungsKapital (kapitalCent ueberzahlt : Nat) : Nat := kapitalCent - ueberzahlt

/-- § 148j Abs 4: Trotz Abfindung Anspruch bei wesentlicher Verschlimmerung, gekürzt um den Anteil der abgefundenen Minderung.
    @key p148j/abs4/satz1
    @key p148j/abs4/satz2 -/
def renteNachAbfindung (bgl neu abgefunden : Nat) (verschlimmerung : Wertung) : ASVG.Rentenaenderung183.NachAbfindung :=
  ASVG.Rentenaenderung183.renteNachAbfindung bgl neu abgefunden verschlimmerung

/-- Ansprüche des § 148j Abs 5 und die Rente. -/
inductive Anspruchsart where
  | heilbehandlung | beruflicheReha | hilfsmittel | hinterbliebene | betriebsrente
  deriving DecidableEq, Repr

/-- § 148j Abs 5: Abfindung und Abfertigung berühren diese Ansprüche nicht.
    @key p148j/abs5 -/
def unberuehrt : Anspruchsart → Bool
  | .betriebsrente => false
  | _ => true

/-! ## § 149i bis § 149k -/

/-- § 149i Satz 1 und 2: Bei Anstaltspflege wegen der Folgen ruht die Rente, soweit sie nicht schon vorher gebührte.
    @key p149i/t1/satz1
    @key p149i/t1/satz2 -/
def ruht (tag : Datum) (anstaltspflegeWegenFolgen : Bool) (rente vorher : Nat) : Option Nat :=
  ASVG.Rentenanfall204.ruht tag anstaltspflegeWegenFolgen rente vorher

/-- § 149i Satz 3: Zu Unrecht während des Ruhens Bezogenes wird der Rente angerechnet.
    @key p149i/t1/satz3 -/
def nachRuhenAnrechnung (rente zuUnrecht : Nat) : Nat := rente - zuUnrecht

/-- § 149j: Aufwendungen für Ersatzarbeitskräfte (§ 148y Abs 2 Z 2) werden der Betriebsrente angerechnet.
    @key p149j/t1 -/
def nachRehaAnrechnung (rente aufwand : Nat) : Nat := rente - aufwand

/-- § 149k Satz 1: Vorläufige Rente, wenn die Höhe der Dauerrente in den ersten zwei Jahren noch nicht absehbar ist.
    @key p149k/t1/satz1 -/
def vorlaeufigPflicht (versFall tag : Datum) (anspruchDemGrunde nichtAbsehbar : Wertung) : Wertung :=
  ASVG.Rentenanfall204.vorlaeufigPflicht versFall tag anspruchDemGrunde nichtAbsehbar

/-- § 149k Satz 2: Spätestens nach zwei Jahren als Dauerrente (ohne Änderung der Verhältnisse); am Jahrestag offen.
    @key p149k/t1/satz2 -/
def dauerrenteFaellig (versFall tag : Datum) : Wertung := ASVG.Rentenaenderung183.nachJahrestag versFall 2 tag

/-! ## § 149l: Gesamtrente -/

/-- § 149l Abs 1 Satz 1: Gesamtrente bei mindestens zwei Versicherungsfällen und 20 % (BK nach § 148e Abs 2: 50 %) Gesamtminderung.
    @key p149l/abs1/satz1 -/
def gesamtrente (anzahl gesamt : Nat) (einzelfallBK : Bool) : Wertung :=
  ofBool (decide (2 ≤ anzahl) && decide (mindestgrad einzelfallBK ≤ gesamt))

/-- § 149l Abs 1 Satz 1: spätestens vom Beginn des dritten Jahres nach dem letzten Versicherungsfall (Jahrestag oder Folgetag). -/
def gesamtrenteSpaetestens (letzterFall : Datum) : Nat × Nat := ASVG.Gesamtrente210.beginnDrittesJahr letzterFall

/-- § 149l Abs 1 Satz 2: Bei verspäteter Feststellung gelten die bis zur Wirksamkeit bezahlten Renten als zu Recht erbracht; ohne
Verspätung sagt der Satz nichts.
    @key p149l/abs1/satz2 -/
def zuRechtErbracht (verspaetet : Bool) : Wertung := if verspaetet then ja else offen

/-- § 149l Abs 1 Satz 3: Grundlage nach § 148f Abs 1 (`abs1`), außer alle Fälle haben eine andere; dann die des jüngsten.
`faelle`: je Fall die andere Grundlage (`none`: die nach Abs 1), der Reihe nach.
    @key p149l/abs1/satz3 -/
def gesamtGrundlage (abs1 : Nat) (faelle : List (Option Nat)) : Nat :=
  if faelle.all (·.isSome) then (faelle.getLast?.bind id).getD abs1 else abs1

/-- § 149l Abs 1 Satz 4: Ist die einbezogene Betriebsrente höher, gebührt die Gesamtrente in deren Höhe.
    @key p149l/abs1/satz4 -/
def mindestensBisherige (gesamt bisherige : Nat) : Nat := max gesamt bisherige

/-- § 149l Abs 1 Satz 5: Abgefundene Renten kürzen die Gesamtrente.
    @key p149l/abs1/satz5 -/
def gekuerzteGesamtrente (bgl gesamt abgefunden : Nat) : Nat := ASVG.Gesamtrente210.gekuerzteGesamtrente bgl gesamt abgefunden

/-- § 149l Abs 2: Gesamtrente auch neben einer Versehrtenrente, für die die SVS nach § 28 Z 2 lit a ASVG zuständig ist (Satz 4
gilt entsprechend).
    @key p149l/abs2 -/
def neben (versehrtenrenteSvsZustaendig : Bool) (anzahl gesamt : Nat) (einzelfallBK : Bool) : Wertung :=
  if versehrtenrenteSvsZustaendig then gesamtrente (anzahl + 1) gesamt einzelfallBK else offen

/-- § 149l Abs 3 lit a bis g: die anderen Schädigungen. -/
inductive Schaedigung where
  | asvg | bkuvg | versorgungsgesetze | verbrechensopfer | strafvollzug | impfschaden | landesUnfallfuersorge
  deriving DecidableEq, Repr

/-- § 149l Abs 3: Reicht es nur mit anderen anerkannten Schädigungen, wird auf Antrag gesondert entschädigt.
    @key p149l/abs3/satz1
    @key p149l/abs3/lita
    @key p149l/abs3/litb
    @key p149l/abs3/litc
    @key p149l/abs3/litd
    @key p149l/abs3/lite
    @key p149l/abs3/litf
    @key p149l/abs3/litg
    @key p149l/abs3/s1 -/
def gestuetzt (andere : List Schaedigung) (ohne mit_ : Nat) (einzelfallBK antrag : Bool) : Wertung :=
  ofBool (!andere.isEmpty && decide (ohne < mindestgrad einzelfallBK) && decide (mindestgrad einzelfallBK ≤ mit_) && antrag)

/-- Wie der letzte Versicherungsfall nach Abs 4 zu entschädigen ist. -/
inductive Zwischen where
  | gesondert | rueckwirkend | keineAusAbs4
  deriving DecidableEq, Repr

/-- § 149l Abs 4: Bis zur Gesamtrente gesondert; ohne eigene rentenbegründende Minderung rückwirkend, wenn er die
Gesamtminderung um mindestens 5 % erhöht. Gilt auch bei nur einem Fall nach vorangegangener anerkannter Schädigung.
    @key p149l/abs4/satz1
    @key p149l/abs4/satz2
    @key p149l/abs4/satz3 -/
def zwischenEntschaedigung (anzahl : Nat) (vorangegangeneSchaedigung : Bool) (mdeLetzterAllein ohne mit_ : Nat)
    (einzelfallBK : Bool) : Zwischen :=
  if !(decide (2 ≤ anzahl) || (decide (anzahl = 1) && vorangegangeneSchaedigung)) then .keineAusAbs4
  else if mindestgrad einzelfallBK ≤ mdeLetzterAllein then .gesondert
  else if decide (mindestgrad einzelfallBK ≤ mit_) && decide (ohne + 5 ≤ mit_) then .rueckwirkend
  else .keineAusAbs4

/-! ## Sätze -/

theorem bsvg_uv_grundlage :
    betraege148f 2026 = some (2685014, 1705765, 852818) ∧
    bemessungsgrundlage 2027 .keine .sonstige (some 1000000) = some 2776304 ∧
    bemessungsgrundlage 2027 .keine .sonstige (some 3000000) = some 3000000 ∧
    bemessungsgrundlage 2027 .keine .sonstige none = none ∧
    bemessungsgrundlage 2026 .keine .witwenrente (some 0) = some 2685014 ∧
    bemessungsgrundlage 2027 .andereErwerbsunfaehigkeitspension .sonstige (some 3000000) = some 881814 ∧
    bemessungsgrundlage 2027 .andereErwerbsunfaehigkeitspension .witwenrente none = some 1763761 ∧
    bemessungsgrundlage 2027 .andereErwerbsunfaehigkeitspension .schwerversehrtenRente none = some 1763761 ∧
    bemessungsgrundlage 2027 .andereErwerbsunfaehigkeitspension .versehrtengeldEinmal none = some 1763761 ∧
    bemessungsgrundlage 2026 .andereErwerbsunfaehigkeitspension .sonstige none = some 852818 ∧
    bemessungsgrundlage 2028 .keine .sonstige (some 1) = none := by decide

theorem bsvg_uv_ausnahme :
    ausnahme (.jagdFischerei false) = true ∧ ausnahme (.jagdFischerei true) = false ∧
    ausnahme (.eigeneErwerbsunfaehigkeitspension true) = true ∧ ausnahme (.eigeneErwerbsunfaehigkeitspension false) = false := by
  decide

theorem bsvg_uv_vollrente :
    jahresrente 2776304 100 = 1850869 ∧ jahresrente 2776304 50 = 925434 ∧ jahresrente 3000000 20 = 400000 ∧
    monatlich ⟨2027, 1, 1⟩ 1850869 = some (132204, 132205) := by decide

theorem bsvg_uv_schwer :
    schwerversehrt [50] = true ∧ schwerversehrt [49] = false ∧ schwerversehrt [30, 20] = true ∧
    zusatzrente [50] 1000000 = 200000 ∧ zusatzrente [69] 1000000 = 200000 ∧ zusatzrente [70] 1000000 = 500000 ∧
    zusatzrente [49] 1000000 = 0 := by decide

/-- § 149d Abs 3: Anfall ein Jahr nach dem Folgetag. -/
theorem bsvg_uv_anfall :
    anfall ⟨2026, 3, 4⟩ = ⟨2027, 3, 5⟩ ∧ anfall ⟨2026, 12, 31⟩ = ⟨2028, 1, 1⟩ ∧ anfall ⟨2026, 2, 28⟩ = ⟨2027, 3, 1⟩ := by
  decide

theorem bsvg_uv_anspruch :
    anspruch false 20 ⟨2026, 3, 4⟩ ⟨2027, 3, 5⟩ .keine false false = ja ∧
    anspruch false 19 ⟨2026, 3, 4⟩ ⟨2027, 3, 5⟩ .keine false false = nein ∧
    anspruch false 20 ⟨2026, 3, 4⟩ ⟨2027, 3, 4⟩ .keine false false = nein ∧
    anspruch true 49 ⟨2026, 3, 4⟩ ⟨2028, 1, 1⟩ .keine false false = nein ∧
    anspruch true 50 ⟨2026, 3, 4⟩ ⟨2028, 1, 1⟩ .keine false false = ja ∧
    anspruch false 30 ⟨2026, 3, 4⟩ ⟨2028, 1, 1⟩ .alterspension false false = nein ∧
    anspruch false 30 ⟨2026, 3, 4⟩ ⟨2028, 1, 1⟩ .alterspension true false = ja ∧
    anspruch false 30 ⟨2026, 3, 4⟩ ⟨2028, 1, 1⟩ .ruhegenuss false true = ja ∧
    anspruch false 30 ⟨1999, 1, 1⟩ ⟨2001, 1, 1⟩ .keine false false = ja ∧
    anspruch false 30 ⟨1998, 12, 31⟩ ⟨2001, 1, 1⟩ .keine false false = offen := by decide

theorem bsvg_uv_pensionslage :
    pensionslageOffen .ruhegenuss = nein ∧ pensionslageOffen (.andereMinderung false) = ja ∧
    pensionslageOffen (.andereMinderung true) = nein ∧ pensionslageOffen (.eigeneEwuPension ja ja false) = ja ∧
    pensionslageOffen (.eigeneEwuPension nein ja false) = nein ∧ pensionslageOffen (.eigeneEwuPension ja nein false) = nein ∧
    pensionslageOffen (.eigeneEwuPension ja ja true) = nein ∧ pensionslageOffen (.eigeneEwuPension offen ja false) = offen ∧
    z2Entfaellt false false = false ∧ z2Entfaellt true false = true ∧ z2Entfaellt false true = true := by decide

theorem bsvg_uv_neu :
    wesentlich ⟨2027, 6, 1⟩ (ASVG.Rentenaenderung183.muster 30 40 ⟨2027, 12, 31⟩) = ja ∧
    wesentlich ⟨2027, 6, 1⟩ (ASVG.Rentenaenderung183.muster 30 39 ⟨2027, 12, 31⟩) = nein ∧
    zeitschrankeFrei ⟨2020, 3, 1⟩ ⟨2027, 3, 1⟩ ⟨2028, 2, 29⟩ none false false = nein ∧
    zeitschrankeFrei ⟨2020, 3, 1⟩ ⟨2027, 3, 1⟩ ⟨2028, 2, 29⟩ none true false = ja := by decide

/-- § 148i Abs 1: Pension oder Aufgabe nehmen die Rente, außer Abs 4. -/
theorem bsvg_uv_wegfall :
    folge .dauerrente none none (some ⟨2027, 7, 1⟩) none nein = .faelltWeg ⟨2027, 7, 1⟩ ∧
    folge .dauerrente (some ⟨2027, 3, 31⟩) none (some ⟨2027, 7, 1⟩) none nein = .faelltWeg ⟨2027, 3, 31⟩ ∧
    folge .dauerrente (some ⟨2028, 1, 1⟩) none none (some ⟨2027, 7, 1⟩) nein = .faelltWeg ⟨2027, 7, 1⟩ ∧
    folge .dauerrente none (some ⟨2027, 7, 1⟩) none none ja = .weitergewaehrt ∧
    folge .dauerrente (some ⟨2027, 6, 30⟩) none (some ⟨2027, 7, 1⟩) none ja = .weitergewaehrt ∧
    folge .dauerrente none (some ⟨2027, 7, 1⟩) none none offen = .offen ∧
    folge .dauerrente none none none none nein = .laeuft ∧
    folge (.vorlaeufig ja) (some ⟨2027, 3, 31⟩) none none none nein = .faelltWeg ⟨2027, 3, 31⟩ ∧
    folge (.vorlaeufig nein) (some ⟨2027, 3, 31⟩) none none none nein = .einmalzahlung ⟨2027, 3, 31⟩ ∧
    folge (.vorlaeufig offen) (some ⟨2027, 3, 31⟩) none none none nein = .offen := by decide

/-- § 148i Abs 4 hilft nicht gegen den Wegfall durch Alterspension oder Regelpensionsalter. -/
theorem bsvg_uv_wegfall_alter :
    folge .dauerrente none none (some ⟨2027, 7, 1⟩) none ja = .faelltWeg ⟨2027, 7, 1⟩ ∧
    folge .dauerrente none (some ⟨2028, 1, 1⟩) none (some ⟨2027, 7, 1⟩) ja = .faelltWeg ⟨2027, 7, 1⟩ := by decide

theorem bsvg_uv_wiederaufleben :
    wiederaufleben ⟨2027, 6, 30⟩ = ⟨2027, 7, 1⟩ ∧ auszahlungAb ⟨2027, 7, 1⟩ ⟨2027, 10, 1⟩ = ⟨2027, 10, 1⟩ ∧
    auszahlungAb ⟨2027, 7, 1⟩ ⟨2027, 5, 1⟩ = ⟨2027, 7, 1⟩ ∧ wiederauflebenBetrag 3 40000 = some 40000 ∧
    wiederauflebenBetrag 4 40000 = none := by decide

theorem bsvg_uv_weiter :
    einkommen 300000 50000 40000 = 210000 ∧ weitergewaehren ja 150000 100000 = ja ∧
    weitergewaehren ja 150001 100000 = nein ∧ weitergewaehren nein 100000 100000 = nein ∧
    weitergewaehren offen 100000 100000 = offen ∧
    wegfallWeitergewaehrt (some ⟨2027, 5, 31⟩) 150001 100000 ⟨2030, 1, 1⟩ = ⟨2027, 5, 31⟩ ∧
    wegfallWeitergewaehrt (some ⟨2027, 5, 31⟩) 150000 100000 ⟨2030, 1, 1⟩ = ⟨2030, 1, 1⟩ ∧
    wegfallWeitergewaehrt (some ⟨2031, 5, 31⟩) 150001 100000 ⟨2030, 1, 1⟩ = ⟨2030, 1, 1⟩ ∧
    wegfallWeitergewaehrt none 150001 100000 ⟨2030, 1, 1⟩ = ⟨2030, 1, 1⟩ := by decide

theorem bsvg_uv_abfindung :
    kapital 100000 = (50000, 50000) ∧ abfindung true = .kann ∧ abfindung false = .ausgeschlossen ∧ kapital 100001 = (50000, 50001) ∧
    restrente true 40000 = some 20000 ∧ restrente false 40000 = none ∧ sozialhilfeAnhoeren 26 = true ∧
    sozialhilfeAnhoeren 25 = false ∧ schwerversehrtNachAbfindung [30, 20] = true ∧
    abfertigungGebuehrt true false = true ∧ abfertigungGebuehrt true true = false ∧ abfertigungGebuehrt false false = false ∧
    abfertigungsStichtag ⟨2027, 5, 12⟩ 30 none = (⟨2027, 6, 1⟩, 30) ∧
    abfertigungsStichtag ⟨2027, 5, 12⟩ 30 (some 40) = (⟨2027, 6, 1⟩, 40) ∧
    abfertigungsKapital 500000 20000 = 480000 ∧ renteNachAbfindung 3000000 40 20 ja = .rente 400000 ∧
    renteNachAbfindung 3000000 40 20 offen = .offen := by decide

theorem bsvg_uv_unberuehrt :
    unberuehrt .heilbehandlung = true ∧ unberuehrt .hinterbliebene = true ∧ unberuehrt .betriebsrente = false := by decide

theorem bsvg_uv_ruhen_rente :
    ruht ⟨2027, 1, 1⟩ true 50000 20000 = some 30000 ∧ ruht ⟨2027, 1, 1⟩ false 50000 20000 = none ∧
    nachRuhenAnrechnung 50000 20000 = 30000 ∧ nachRehaAnrechnung 50000 60000 = 0 ∧ nachRehaAnrechnung 60000 20000 = 40000 ∧
    vorlaeufigPflicht ⟨2027, 1, 1⟩ ⟨2028, 1, 1⟩ ja ja = ja ∧ vorlaeufigPflicht ⟨2027, 1, 1⟩ ⟨2030, 1, 1⟩ ja ja = nein ∧
    dauerrenteFaellig ⟨2027, 1, 1⟩ ⟨2028, 12, 31⟩ = nein ∧ dauerrenteFaellig ⟨2027, 1, 1⟩ ⟨2029, 1, 2⟩ = ja := by decide

theorem bsvg_uv_gesamtrente :
    gesamtrente 2 20 false = ja ∧ gesamtrente 2 19 false = nein ∧ gesamtrente 1 40 false = nein ∧
    gesamtrente 2 49 true = nein ∧ gesamtrente 2 50 true = ja ∧
    gesamtrenteSpaetestens ⟨2026, 3, 4⟩ = (Datum.toTag ⟨2028, 3, 4⟩, Datum.toTag ⟨2028, 3, 5⟩) ∧
    zuRechtErbracht true = ja ∧ zuRechtErbracht false = offen ∧
    gesamtGrundlage 100 [some 200, some 300] = 300 ∧ gesamtGrundlage 100 [some 200, none] = 100 ∧
    gesamtGrundlage 100 [] = 100 ∧ mindestensBisherige 5000 6000 = 6000 ∧ mindestensBisherige 7000 6000 = 7000 ∧
    gekuerzteGesamtrente 3000000 50 20 = 600000 ∧ neben true 1 30 false = ja ∧ neben false 1 30 false = offen ∧
    neben true 0 30 false = nein := by decide

theorem bsvg_uv_gestuetzt :
    gestuetzt [.asvg] 10 20 false true = ja ∧ gestuetzt [] 10 20 false true = nein ∧
    gestuetzt [.asvg] 20 30 false true = nein ∧ gestuetzt [.asvg] 10 19 false true = nein ∧
    gestuetzt [.asvg] 10 20 false false = nein ∧ gestuetzt [.asvg] 40 49 true true = nein ∧
    gestuetzt [.asvg] 40 50 true true = ja ∧
    zwischenEntschaedigung 2 false 20 20 40 false = .gesondert ∧
    zwischenEntschaedigung 2 false 10 10 20 false = .rueckwirkend ∧ zwischenEntschaedigung 2 false 10 20 25 false = .rueckwirkend ∧
    zwischenEntschaedigung 2 false 10 20 24 false = .keineAusAbs4 ∧ zwischenEntschaedigung 2 false 10 10 19 false = .keineAusAbs4 ∧
    zwischenEntschaedigung 1 false 30 0 30 false = .keineAusAbs4 ∧ zwischenEntschaedigung 1 true 30 0 30 false = .gesondert := by
  decide

end AustrianLawLean.BSVG.UvRente

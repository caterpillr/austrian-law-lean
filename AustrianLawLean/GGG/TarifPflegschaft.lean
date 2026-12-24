import AustrianLawLean.GGG.TarifBetraege

/-!
# Tarifposten 7 und 8: Pflegschafts-, Unterhalts- und Verlassenschaftssachen (GGG § 32)

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, GGG (Gesetzesnummer `10002667`): Art. 1 § 32 (`NOR40280379`).

Zitate:
* **TP 7 Z I lit a GGG:** „5 Promille vom Wert des durch Entscheidung oder Vergleich rechtskräftig bzw. rechtswirksam Zuerkannten“.
* **TP 7 Anm 1 GGG:** „Bemessungsgrundlage für den für die Vergangenheit zuerkannten Unterhaltsanspruch ist der zugesprochene
  Betrag. Für die Zuerkennung künftigen Unterhalts ist das Einfache der Jahresleistung als Bemessungsgrundlage anzunehmen; wird der
  Anspruch aber auf eine kürzere Zeit als ein Jahr zuerkannt, so dient der Gesamtbetrag der zugesprochenen Leistungen als
  Bemessungsgrundlage.“
* **TP 7 Anm 3 GGG:** „Minderjährige trifft in allen Instanzen keine Gebührenpflicht.“
* **TP 7 Anm 8 GGG:** „Verfahren über die Bestätigung der Pflegschaftsrechnung sind auf Antrag der Partei gebührenfrei, wenn aus
  der Pflegschaftsrechnung als einziges Vermögen Sparguthaben bis zu 22 400 Euro … ersichtlich sind und die ausgewiesenen jährlichen
  Einkünfte § 276 Abs. 1 ABGB) 14 834 Euro … nicht übersteigen.“
* **TP 8 GGG:** „5 vT des reinen Verlassenschaftsvermögens, mindestens jedoch 77 Euro“; Anm 2a „auf 6 vT des reinen
  Verlassenschaftsvermögens, mindestens jedoch 116 Euro“.

## Rechtsprechung

Abfrage beim RIS am 24. Dezember 2026: `GGG TP7` beim VwGH 8 Treffer (alle im Volltext), `GGG TP8` 1 Treffer.

* VwGH 11. September 2018, Ra 2017/16/0075, und 10. Oktober 2022, Ra 2020/16/0150: Einkünfte nach Anm 8 zu TP 7 sind nach §§ 229,
  276 ABGB zu ermitteln; Steuern und Abgaben gehen ab, zweckgewidmete Bezüge wie Pflegegeld zählen nicht, der Eigenbezug an
  Familienbeihilfe zählt, Unterhaltskosten gehen nicht ab. Der Aufrufer muss die Einkünfte so ermitteln; das Modell tut es nicht.
* VwGH 24. Mai 2012, 2012/16/0067: Die beiden Entscheidungen nach TP 7 lit c sind zwei Verfahren mit je eigener Gebühr, auch
  unter derselben Aktenzahl.
* VwGH 11. Februar 1988, 86/16/0186: »TP 7 GGG gilt nicht für Unterhaltsansprüche von Ehegatten.« `unterhaltsgebuehr` ist nur
  für die Unterhaltsansprüche zu verwenden, die TP 7 erfasst (vor allem Kinder).
* VwGH 29. April 2013, 2011/16/0004: TP 8 gilt nur für die Verlassenschaftsabhandlung; die Übergabe eines erblosen Nachlasses
  an den Staat ist ein sonstiger Antrag nach TP 12.

## Befunde

**Befund:** Minderjährige zahlen in diesen Verfahren keine Gebühr (`ggg32_tp7_minderjaehrige_frei`); wer als zahlungspflichtiger
Elternteil minderjährig ist, zahlt ebenfalls nicht.

## Nicht modelliert

* TP 7 Anm 9 (Verwendung der Einnahmen).
* Der Wert des Verlassenschaftsvermögens (§ 24, TP 8 Anm 1): Eingabe.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ Art. 1 32 GGG, Tarifposten 7 und 8 | `ggg32_tp7_minderjaehrige_frei`

namespace AustrianLawLean.GGG.TarifPflegschaft

open AustrianLawLean.Grundlagen AustrianLawLean.GGG.TarifBetraege

/-- TP 7 Anm 1: Rückstand plus eine Jahresleistung, bei kürzerer Dauer deren Gesamtbetrag (`befristet`).
    @key 10002667/art1p32/t1/satz3 -/
def bemessungUnterhalt (rueckstand jahresleistung : Nat) (befristet : Option Nat) : Nat := rueckstand + befristet.getD jahresleistung

/-- TP 7 Anm 2: Wird ein bereits zuerkannter Betrag erhöht, zählt der Unterschied. -/
def bemessungErhoehung (neu bisher : Nat) : Nat := neu - bisher

/-- TP 7 Z I lit a: 5 Promille (§ 6: Bemessungsgrundlage und Gebühr auf volle Euro aufgerundet).
    @key 10002667/art1p32/lita/satz1 -/
def unterhaltsgebuehr (bemessung : Nat) (tag : Datum) : Option Nat :=
  if Datum.lt tag beginn then none else some (anteil bemessung 5 1000)

/-- Die Verfahren mit festem Betrag nach TP 7. -/
inductive Tp7 where
  /-- I b: teilweise erfolglose Herabsetzung. -/
  | herabsetzung
  /-- I c Z 1: Genehmigung von Rechtshandlungen volljähriger Schutzberechtigter. -/
  | genehmigung
  /-- I d: Einwendungen nach §§ 35 Abs 2, 36 Abs 2 EO. -/
  | einwendungen
  /-- II a, b. -/
  | rekursUnterhalt
  /-- II d: Entscheidung über die Pflegschaftsrechnung. -/
  | rekursPflegschaftsrechnung
  /-- II c. -/
  | rekursGenehmigung
  /-- II e. -/
  | rekursEinwendungen
  /-- III a, b. -/
  | revisionsrekursUnterhalt
  /-- III d: Entscheidung über die Pflegschaftsrechnung. -/
  | revisionsrekursPflegschaftsrechnung
  /-- III c. -/
  | revisionsrekursGenehmigung
  /-- III e. -/
  | revisionsrekursEinwendungen
  deriving DecidableEq, Repr

/-- Die festen Beträge von TP 7.
    @key 10002667/art1p32/litb/satz1, art1p32/litc/satz1 -/
def fest (v : Tp7) (tag : Datum) : Option Nat :=
  (match v with
    | .herabsetzung => (⟨1500, 1800, 1900⟩ : Betrag)
    | .genehmigung => ⟨14300, 17600, 18600⟩
    | .einwendungen => ⟨11400, 14000, 14800⟩
    | .rekursUnterhalt | .rekursPflegschaftsrechnung => ⟨3100, 3800, 4000⟩
    | .rekursGenehmigung => ⟨28700, 35300, 37300⟩
    | .rekursEinwendungen => ⟨15400, 18900, 20000⟩
    | .revisionsrekursUnterhalt | .revisionsrekursPflegschaftsrechnung => ⟨4600, 5700, 6000⟩
    | .revisionsrekursGenehmigung => ⟨43000, 52900, 55900⟩
    | .revisionsrekursEinwendungen => ⟨22800, 28100, 29700⟩).am tag

/-- TP 7 Z I lit c Z 2: ein Viertel der Entschädigung (ohne USt, Anm 7), mindestens 92 Euro (Text). -/
def pflegschaftsrechnung (entschaedigungNetto : Nat) (tag : Datum) : Option Nat :=
  ((⟨9200, 11300, 11900⟩ : Betrag).am tag).map (max (anteil entschaedigungNetto 1 4))

/-- TP 7 Anm 8: Die Bestätigung ist auf Antrag frei bei Sparguthaben als einzigem Vermögen bis 22 400 Euro (Fußnoten 27 560,
    29 133) und jährlichen Einkünften bis 14 834 Euro (18 251, 19 293). -/
def pflegschaftsrechnungFrei (beantragt nurSparguthaben : Bool) (sparguthaben einkuenfte : Nat) (tag : Datum) : Option Bool :=
  match (⟨2240000, 2756000, 2913300⟩ : Betrag).am tag, (⟨1483400, 1825100, 1929300⟩ : Betrag).am tag with
  | some v, some e => some (beantragt && nurSparguthaben && decide (sparguthaben ≤ v) && decide (einkuenfte ≤ e))
  | _, _ => none

/-- Wer zahlt nach TP 7 Anm 3. -/
inductive Schuldner where
  /-- lit a: wem die Unterhaltsleistung oder der Kostenersatz auferlegt wurde. -/
  | unterhaltspflichtiger
  | antragsteller
  | personInDerenInteresse
  | rechtsmittelwerber
  | niemand
  deriving DecidableEq, Repr

/-- Die Gebührenart für die Zahlungspflicht. -/
inductive Zahlfall where
  /-- Z I lit a oder d: Entscheidungs- oder Vergleichsgebühr. -/
  | entscheidung
  /-- Z I lit b: `erfolglos`: Antrag auch nur zum Teil erfolglos. -/
  | herabsetzung (erfolglos : Bool)
  /-- Z I lit c. -/
  | genehmigungsentscheidung
  /-- Z II, III lit c bis e. -/
  | rechtsmittelCbisE
  /-- Z II, III lit a oder b; `erfolglos`: auch nur zum Teil. -/
  | rechtsmittelUnterhalt (erfolglos : Bool)
  deriving DecidableEq, Repr

/-- TP 7 Anm 3: Zahlungspflicht. `zahlungspflichtigerMinderjaehrig`: Die Person, die nach lit a bis e sonst zahlen müsste, ist
    minderjährig (nicht das Kind, für das Unterhalt begehrt wird); Minderjährige zahlen nie.
    @key 10002667/art1p32/s2 -/
def zahlungspflichtig (z : Zahlfall) (zahlungspflichtigerMinderjaehrig : Bool) : Schuldner :=
  if zahlungspflichtigerMinderjaehrig then .niemand
  else match z with
    | .entscheidung => .unterhaltspflichtiger
    | .herabsetzung true => .antragsteller
    | .herabsetzung false => .niemand
    | .genehmigungsentscheidung => .personInDerenInteresse
    | .rechtsmittelCbisE => .rechtsmittelwerber
    | .rechtsmittelUnterhalt true => .rechtsmittelwerber
    | .rechtsmittelUnterhalt false => .niemand

/-- TP 7 Anm 4: Ein Antrag nach I d, II e oder III e für mehrere Unterhaltsberechtigte kostet nur einmal; Anm 6: keine
    Rückzahlung bei späterer Herabsetzung. Für andere Verfahren und ohne Berechtigte keine Antwort. -/
def einwendungenGebuehr (v : Tp7) (berechtigte : Nat) (tag : Datum) : Option Nat :=
  match v with
  | .einwendungen | .rekursEinwendungen | .revisionsrekursEinwendungen => if berechtigte = 0 then none else fest v tag
  | _ => none

/-- TP 8 Anm 2: Nachträglich hervorgekommenes Vermögen wird zum früher maßgeblichen Vermögen hinzugerechnet. -/
def bemessungNachlass (frueher nachtraeglich : Nat) : Nat := frueher + nachtraeglich

/-- TP 8 Anm 3 und 4: Neben der Pauschalgebühr nach TP 8 fallen, auch bei Rechtsmitteln, keine weiteren Gerichtsgebühren an, außer
    jenen nach TP 9 (`nachTp9`). Anm 5: Die Pauschalgebühr gilt auch für das Ausfolgungsverfahren nach § 150 AußStrG. -/
def nebenTp8 (nachTp9 : Bool) (gebuehr : Nat) : Nat := if nachTp9 then gebuehr else 0

/-- TP 8: 5 vT, mindestens 77 Euro; bei Entscheidung über widersprechende Erbantrittserklärungen (Anm 2a) 6 vT, mindestens
    116 Euro. Unterbleibt die Abhandlung oder wird an Zahlungs statt überlassen (Anm 6), nichts.
    @key 10002667/art1p32/t1/satz4, art1p32/t1/satz6 -/
def tp8 (vermoegen : Nat) (erbrechtsentscheidung abhandlungUnterbleibtOderUeberlassung : Bool) (tag : Datum) : Option Nat :=
  if Datum.lt tag beginn then none
  else if abhandlungUnterbleibtOderUeberlassung then some 0
  else if erbrechtsentscheidung then ((⟨11600, 14300, 15100⟩ : Betrag).am tag).map (max (anteil vermoegen 6 1000))
  else ((⟨7700, 9500, 10000⟩ : Betrag).am tag).map (max (anteil vermoegen 5 1000))

theorem ggg32_tp7_minderjaehrige_frei (z : Zahlfall) : zahlungspflichtig z true = .niemand := rfl

example : fest .herabsetzung ⟨2023, 8, 1⟩ = some 1500 := by decide
example : fest .herabsetzung ⟨2025, 4, 1⟩ = some 1800 := by decide
example : fest .herabsetzung ⟨2026, 8, 1⟩ = some 1900 := by decide
example : fest .genehmigung ⟨2023, 8, 1⟩ = some 14300 := by decide
example : fest .genehmigung ⟨2025, 4, 1⟩ = some 17600 := by decide
example : fest .genehmigung ⟨2026, 8, 1⟩ = some 18600 := by decide
example : fest .einwendungen ⟨2023, 8, 1⟩ = some 11400 := by decide
example : fest .einwendungen ⟨2025, 4, 1⟩ = some 14000 := by decide
example : fest .einwendungen ⟨2026, 8, 1⟩ = some 14800 := by decide
example : fest .rekursUnterhalt ⟨2023, 8, 1⟩ = some 3100 := by decide
example : fest .rekursUnterhalt ⟨2025, 4, 1⟩ = some 3800 := by decide
example : fest .rekursUnterhalt ⟨2026, 8, 1⟩ = some 4000 := by decide
example : fest .rekursGenehmigung ⟨2023, 8, 1⟩ = some 28700 := by decide
example : fest .rekursGenehmigung ⟨2025, 4, 1⟩ = some 35300 := by decide
example : fest .rekursGenehmigung ⟨2026, 8, 1⟩ = some 37300 := by decide
example : fest .rekursEinwendungen ⟨2023, 8, 1⟩ = some 15400 := by decide
example : fest .rekursEinwendungen ⟨2025, 4, 1⟩ = some 18900 := by decide
example : fest .rekursEinwendungen ⟨2026, 8, 1⟩ = some 20000 := by decide
example : fest .revisionsrekursUnterhalt ⟨2023, 8, 1⟩ = some 4600 := by decide
example : fest .revisionsrekursUnterhalt ⟨2025, 4, 1⟩ = some 5700 := by decide
example : fest .revisionsrekursUnterhalt ⟨2026, 8, 1⟩ = some 6000 := by decide
example : fest .revisionsrekursGenehmigung ⟨2023, 8, 1⟩ = some 43000 := by decide
example : fest .revisionsrekursGenehmigung ⟨2025, 4, 1⟩ = some 52900 := by decide
example : fest .revisionsrekursGenehmigung ⟨2026, 8, 1⟩ = some 55900 := by decide
example : fest .revisionsrekursEinwendungen ⟨2023, 8, 1⟩ = some 22800 := by decide
example : fest .revisionsrekursEinwendungen ⟨2025, 4, 1⟩ = some 28100 := by decide
example : fest .revisionsrekursEinwendungen ⟨2026, 8, 1⟩ = some 29700 := by decide
example : unterhaltsgebuehr 600000 ⟨2026, 12, 24⟩ = some 3000 := by decide
example : unterhaltsgebuehr 600100 ⟨2026, 12, 24⟩ = some 3100 := by decide
example : unterhaltsgebuehr 1 ⟨2023, 7, 31⟩ = none := by decide
example : pflegschaftsrechnung 100000 ⟨2026, 12, 24⟩ = some 25000 := by decide
example : pflegschaftsrechnung 0 ⟨2026, 12, 24⟩ = some 11900 := by decide
example : pflegschaftsrechnung 0 ⟨2024, 1, 1⟩ = some 9200 := by decide
example : pflegschaftsrechnung 0 ⟨2025, 4, 1⟩ = some 11300 := by decide
example : pflegschaftsrechnungFrei true true 2240000 1483400 ⟨2023, 8, 1⟩ = some true := by decide
example : pflegschaftsrechnungFrei true true 2240001 1483400 ⟨2023, 8, 1⟩ = some false := by decide
example : pflegschaftsrechnungFrei true true 2240000 1483401 ⟨2023, 8, 1⟩ = some false := by decide
example : pflegschaftsrechnungFrei true true 2756000 1825100 ⟨2025, 4, 1⟩ = some true := by decide
example : pflegschaftsrechnungFrei true true 2756001 1825100 ⟨2025, 4, 1⟩ = some false := by decide
example : pflegschaftsrechnungFrei true true 2756000 1825101 ⟨2025, 4, 1⟩ = some false := by decide
example : pflegschaftsrechnungFrei true true 2913300 1929300 ⟨2026, 12, 24⟩ = some true := by decide
example : pflegschaftsrechnungFrei true true 2913301 1929300 ⟨2026, 12, 24⟩ = some false := by decide
example : pflegschaftsrechnungFrei true true 2913300 1929301 ⟨2026, 12, 24⟩ = some false := by decide
example : pflegschaftsrechnungFrei false true 0 0 ⟨2026, 12, 24⟩ = some false := by decide
example : pflegschaftsrechnungFrei true false 0 0 ⟨2026, 12, 24⟩ = some false := by decide
example : pflegschaftsrechnungFrei true true 0 0 ⟨2023, 7, 31⟩ = none := by decide
example : zahlungspflichtig .entscheidung false = .unterhaltspflichtiger := by decide
example : zahlungspflichtig (.herabsetzung true) false = .antragsteller := by decide
example : zahlungspflichtig (.herabsetzung false) false = .niemand := by decide
example : zahlungspflichtig .genehmigungsentscheidung false = .personInDerenInteresse := by decide
example : zahlungspflichtig .rechtsmittelCbisE false = .rechtsmittelwerber := by decide
example : zahlungspflichtig (.rechtsmittelUnterhalt true) false = .rechtsmittelwerber := by decide
example : zahlungspflichtig (.rechtsmittelUnterhalt false) false = .niemand := by decide
example : bemessungUnterhalt 100 600 none = 700 := by decide
example : bemessungUnterhalt 100 600 (some 300) = 400 := by decide
example : bemessungErhoehung 500 300 = 200 := by decide
example : einwendungenGebuehr .einwendungen 3 ⟨2026, 12, 24⟩ = some 14800 := by decide
example : einwendungenGebuehr .rekursEinwendungen 2 ⟨2026, 12, 24⟩ = some 20000 := by decide
example : einwendungenGebuehr .einwendungen 0 ⟨2026, 12, 24⟩ = none := by decide
example : einwendungenGebuehr .herabsetzung 2 ⟨2026, 12, 24⟩ = none := by decide
example : fest .rekursPflegschaftsrechnung ⟨2026, 12, 24⟩ = some 4000 := by decide
example : fest .revisionsrekursPflegschaftsrechnung ⟨2026, 12, 24⟩ = some 6000 := by decide
example : bemessungNachlass 10000000 5000000 = 15000000 := by decide
example : tp8 (bemessungNachlass 10000000 5000000) false false ⟨2026, 12, 24⟩ = some 75000 := by decide
example : nebenTp8 true 6100 = 6100 := by decide
example : nebenTp8 false 6100 = 0 := by decide
example : tp8 10000000 false false ⟨2026, 12, 24⟩ = some 50000 := by decide
example : tp8 100000 false false ⟨2026, 12, 24⟩ = some 10000 := by decide
example : tp8 10000000 true false ⟨2026, 12, 24⟩ = some 60000 := by decide
example : tp8 100000 true false ⟨2026, 12, 24⟩ = some 15100 := by decide
example : tp8 100000 false false ⟨2024, 1, 1⟩ = some 7700 := by decide
example : tp8 100000 false false ⟨2025, 4, 1⟩ = some 9500 := by decide
example : tp8 100000 true false ⟨2024, 1, 1⟩ = some 11600 := by decide
example : tp8 100000 true false ⟨2025, 4, 1⟩ = some 14300 := by decide
example : tp8 10000000 false true ⟨2026, 12, 24⟩ = some 0 := by decide
example : tp8 0 false false ⟨2023, 7, 31⟩ = none := by decide

/-- Gegenprobe BVwG L521 2288142-1 (31. Mai 2024): 990 984 Euro Vermögen, 4 955 Euro (77 Euro waren entrichtet, 4 878 Euro
    nachgefordert). Der Beschluss vom 20. April 2023 liegt vor dem Beginn der modellierten Fassung; das Beispiel prüft nur den
    Rechenweg und rechnet daher mit dem 1. August 2023. -/
example : tp8 99098400 false false ⟨2023, 8, 1⟩ = some 495500 := by decide

/-! ### Grenzfälle -/

example : unterhaltsgebuehr 10000 ⟨2023, 8, 1⟩ = some 100 := by decide
example : tp8 0 true false ⟨2023, 8, 1⟩ = some 11600 := by decide
example : tp8 0 true false ⟨2025, 4, 1⟩ = some 14300 := by decide
example : tp8 0 true false ⟨2026, 8, 1⟩ = some 15100 := by decide
example : tp8 100000000 true false ⟨2026, 12, 24⟩ = some 600000 := by decide

end AustrianLawLean.GGG.TarifPflegschaft

import AustrianLawLean.ZPO.Verfahrensgang

/-!
# Verfahrenshilfe im Zivilprozess (§§ 63, 64, 66, 71 ZPO)

Fassung: RIS, geltende Fassung am 4. Dezember 2026, Zivilprozessordnung (Gesetzesnummer 10001699).
§ 63 (`NOR40132674`), § 64 (`NOR40243638`), § 66 (`NOR12020199`), § 71 (`NOR40243641`).

Zitate:
* **§ 63 Abs 1 ZPO:** „Verfahrenshilfe ist einer Partei so weit zur Gänze oder zum Teil zu bewilligen als
  sie außerstande ist, die Kosten der Führung des Verfahrens ohne Beeinträchtigung des notwendigen
  Unterhalts zu bestreiten, und die beabsichtigte Rechtsverfolgung oder Rechtsverteidigung nicht als
  offenbar mutwillig oder aussichtslos erscheint. Als notwendiger Unterhalt ist derjenige Unterhalt
  anzusehen, den die Partei für sich und ihre Familie, für deren Unterhalt sie zu sorgen hat, zu einer
  einfachen Lebensführung benötigt. Als mutwillig ist die Rechtsverfolgung besonders anzusehen, wenn eine
  nicht die Verfahrenshilfe beanspruchende Partei bei verständiger Würdigung aller Umstände des Falles,
  besonders auch der für die Eintreibung ihres Anspruchs bestehenden Aussichten, von der Führung des
  Verfahrens absehen oder nur einen Teil des Anspruchs geltend machen würde.“
* **§ 63 Abs 2 ZPO:** „Einer juristischen Person oder einem sonstigen parteifähigen Gebilde ist die
  Verfahrenshilfe zu bewilligen, wenn die zur Führung des Verfahrens erforderlichen Mittel weder von ihr
  (ihm) noch von den an der Führung des Verfahrens wirtschaftlich Beteiligten aufgebracht werden können
  und die beabsichtigte Rechtsverfolgung oder Rechtsverteidigung nicht als offenbar mutwillig oder
  aussichtslos erscheint; […]“
* **§ 64 Abs 1 ZPO** (Auszug): „Die Verfahrenshilfe kann für einen bestimmten Rechtsstreit und ein nach
  Abschluß des Rechtsstreits eingeleitetes Vollstreckungsverfahren die folgenden Begünstigungen
  umfassen: 1. die einstweilige Befreiung von der Entrichtung a) der Gerichtsgebühren und anderen
  bundesgesetzlich geregelten staatlichen Gebühren; […] 2. die Befreiung von der Sicherheitsleistung für
  die Prozeßkosten; 3. sofern die Vertretung durch einen Rechtsanwalt gesetzlich geboten ist oder es nach
  der Lage des Falles erforderlich erscheint, die vorläufig unentgeltliche Beigebung eines Rechtsanwalts,
  die sich auch auf eine vorprozessuale Rechtsberatung im Hinblick auf eine außergerichtliche
  Streitbeilegung erstreckt; […] 4. sofern in einer Rechtssache, in der die Vertretung durch einen
  Rechtsanwalt gesetzlich nicht geboten ist und der Partei auch ein Rechtsanwalt nicht beigegeben wird, die
  Klage bei einem Gericht außerhalb des Bezirksgerichtssprengels angebracht werden soll, in dem die Partei
  ihren Aufenthalt hat, das Recht, die Klage gemeinsam mit dem Antrag auf Bewilligung der Verfahrenshilfe
  beim Bezirksgericht ihres Aufenthalts zu Protokoll zu erklären […]“
* **§ 64 Abs 2 ZPO:** „Bei Bewilligung der Verfahrenshilfe ist auszusprechen, welche der im Abs. 1
  aufgezählten Begünstigungen und welche zur Gänze oder zum Teil gewährt werden. Die Begünstigung nach
  Abs. 1 Z 3 darf nur in vollem Ausmaß gewährt werden.“
* **§ 64 Abs 4 ZPO:** „Den in Abs. 1 Z 1 lit. f genannten Vertretern ist auf Antrag ein angemessener
  Vorschuss auf die vorläufig zu leistenden notwendigen Barauslagen zu gewähren, wenn diese insgesamt den
  Betrag von 100 Euro voraussichtlich übersteigen.“
* **§ 66 Abs 1 Satz 2 ZPO:** „Zugleich sind ein nicht mehr als vier Wochen altes Bekenntnis der Partei
  (ihres gesetzlichen Vertreters) über die Vermögens-, Einkommens- und Familienverhältnisse der Partei
  (Vermögensbekenntnis) und, soweit zumutbar, entsprechende Belege beizubringen; […]“
* **§ 71 Abs 1 und 2 ZPO** (Auszug): „(1) Die die Verfahrenshilfe genießende Partei ist mit Beschluß zur
  gänzlichen oder teilweisen Nachzahlung der Beträge zu verpflichten, von deren Berichtigung sie
  einstweilen befreit gewesen ist oder die ihr zur Bestreitung ihrer Reisekosten einstweilen aus
  Amtsgeldern ersetzt worden sind, und die noch nicht berichtigt sind, wie ebenso zur tarifmäßigen
  Entlohnung des ihr beigegebenen Rechtsanwalts, soweit und sobald sie ohne Beeinträchtigung des
  notwendigen Unterhalts dazu imstande ist. Nach Ablauf von drei Jahren nach Abschluß des Verfahrens kann
  die Verpflichtung zur Nachzahlung nicht mehr auferlegt werden. (2) In dem Beschluß über die Nachzahlung
  ist der Partei zunächst der Ersatz der im § 64 Abs. 1 Z 1 Buchstaben b bis f und Z 5 genannten Beträge
  aufzuerlegen, dann die Leistung der Entlohnung des Rechtsanwalts unter gleichzeitiger Bestimmung ihrer
  Höhe und endlich die Entrichtung der im § 64 Abs. 1 Z 1 Buchstabe a genannten Beträge; […]“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage `ris.py judikatur "ZPO §63" --gericht Justiz` (71 Treffer, die ersten zehn gesichtet):
* **OGH RS0117144:** „Offenbar aussichtslos ist eine Prozessführung, die schon ohne nähere Prüfung der
  Angriffsmittel oder Verteidigungsmittel als erfolglos erkannt werden kann, wie insbesondere bei
  Unschlüssigkeit des Begehrens oder bei unbehebbarem Beweisnotstand. Eine nicht ganz entfernte
  Möglichkeit des Erfolges genügt.“ Der Rechtssatz nennt § 63 ZPO und die Rechtsschutzversicherung
  (ARB); die Übertragung auf die Verfahrenshilfe ist hier eine **Analogie**. Das Modell lässt
  „offenbar aussichtslos“ ein Parameter.
* **OGH RS0052781:** „Gemäß § 528 Abs 2 Z 4 ZPO ist der Rekurs gegen Entscheidungen über die
  Verfahrenshilfe jedenfalls unzulässig. Hiezu gehören insbesondere Beschlüsse über die Bewilligung
  und den Umfang der Verfahrenshilfe […]“ (nicht modelliert).

## Befunde

* **Außerstande ist, wer nach Abzug des notwendigen Unterhalts weniger hat als das Verfahren kostet
  (`bewilligung_zur_gaenze_iff`, `befreit_hoechstens_kosten`):** Der befreite Betrag übersteigt nie die
  Kosten; ist nach dem notwendigen Unterhalt nichts übrig, werden alle Kosten übernommen. Wer nach
  Abzug des Unterhalts mindestens die Kosten hat, bekommt keine Verfahrenshilfe (`reiche_partei_keine_vh`).
* **Mehr Mittel, weniger Befreiung (`mehr_mittel_weniger_befreiung`):** Bei gleichen Kosten und gleichem
  Unterhalt wird der befreite Betrag mit steigenden Mitteln nie größer.
* **Aussichtslosigkeit sticht (`aussichtslos_nie_bewilligt`):** Offenbar aussichtslose oder mutwillige
  Verfahren erhalten nie Verfahrenshilfe, egal wie arm die Partei ist.
* **Anwalt nur ganz oder gar nicht (`anwalt_nie_teilweise`), Klage zu Protokoll nur ohne Anwalt
  (`protokoll_schliesst_anwalt_aus`):** Beides folgt aus § 64 Abs 1 Z 3, 4 und Abs 2.
* **Nachzahlung in fester Reihenfolge (`nachzahlung_reihenfolge`):** Zuerst Barauslagen, dann der
  Anwalt, zuletzt die Gerichtsgebühren; eine spätere Gruppe bekommt nur dann etwas, wenn die
  früheren voll beglichen sind.

**Annahmen:** Die Mittel der Partei sind eine einzige Zahl (Cent); den „notwendigen Unterhalt“
(einfache Lebensführung samt Familie) setzt der Aufrufer ein. Den Betrag nennt das Gesetz nicht und
das Modell erfindet ihn nicht.

## Nicht modelliert

* Einkommen und Vermögen im Einzelnen, Belastungen, Unterhaltspflichten (§ 66), das Verfahren über den
  Antrag (§§ 66 bis 70), Entziehung (§ 68 ZPO), Rechtsmittel (RS0052781), die Wirkung ab Antrag (§ 64
  Abs 3), Z 1 lit b bis f und Z 5 im Einzelnen, Verfahrenshilfe im Außerstreitverfahren und im
  Strafverfahren (siehe `StPO/Rechte.lean`).
* Der Stichtag der Dreijahresfrist (§ 71 Abs 1 Satz 2) und die Bestimmung der Höhe der Entlohnung.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.ZPO.Verfahrenshilfe

open AustrianLawLean.ZPO.Verfahrensgang

/-- Wer beantragt: natürliche Person (§ 63 Abs 1) oder juristische Person (§ 63 Abs 2). Beträge in Cent. -/
inductive Partei where
  /-- Natürliche Person mit Mitteln und notwendigem Unterhalt (einfache Lebensführung samt Familie,
      Parameter, § 63 Abs 1 Satz 2). -/
  | natuerlich (mittel notwendigerUnterhalt : Nat)
  /-- Juristische Person: Mittel der Person und der wirtschaftlich Beteiligten (§ 63 Abs 2). -/
  | juristisch (mittel mittelBeteiligte : Nat)
  deriving DecidableEq, Repr

/-- Warum Verfahrenshilfe versagt wird. -/
inductive Versagung where
  /-- Die Partei kann die Kosten tragen (§ 63 Abs 1, Abs 2). -/
  | nichtBeduerftig
  /-- Die Rechtsverfolgung erscheint offenbar mutwillig oder aussichtslos (§ 63 Abs 1, Abs 2). -/
  | mutwilligOderAussichtslos
  deriving DecidableEq, Repr

/-- Entscheidung über den Antrag. -/
inductive Bewilligung where
  /-- Zur Gänze bewilligt. -/
  | zurGaenze
  /-- Zum Teil bewilligt: der befreite Betrag in Cent. -/
  | teilweise (befreit : Nat)
  /-- Versagt. -/
  | versagt (grund : Versagung)
  deriving DecidableEq, Repr

/-- Der Teil der Kosten, den die Partei aus eigenen Mitteln tragen kann, ohne den notwendigen
    Unterhalt zu beeinträchtigen (§ 63 Abs 1 Satz 1; juristische Personen § 63 Abs 2: alle Mittel). -/
def tragbar : Partei → Nat
  | .natuerlich mittel unterhalt => mittel - unterhalt
  | .juristisch mittel beteiligte => mittel + beteiligte

/-- § 63 Abs 1 und 2: Entscheidung. `offenbarMutwilligOderAussichtslos` ist die Beurteilung des
    Gerichts (unbestimmter Begriff, Parameter), `kosten` die Kosten der Verfahrensführung in Cent.
    Bei teilweiser Bewilligung (so weit außerstande) entspricht der befreite Betrag den Kosten abzüglich
    des tragbaren Teils. Für juristische Personen kennt Abs 2 nur Bewilligung oder Versagung: reichen
    die Mittel nicht, ist zu bewilligen; das Modell gibt dann ebenfalls den Teil an, der über den Mitteln
    liegt (Annahme). -/
def bewilligung (p : Partei) (kosten : Nat) (offenbarMutwilligOderAussichtslos : Bool) : Bewilligung :=
  if offenbarMutwilligOderAussichtslos then .versagt .mutwilligOderAussichtslos
  else if kosten ≤ tragbar p then .versagt .nichtBeduerftig
  else if tragbar p = 0 then .zurGaenze
  else .teilweise (kosten - tragbar p)

/-- Befreiter Betrag in Cent (zur Gänze = alle Kosten). -/
def befreit (kosten : Nat) : Bewilligung → Nat
  | .zurGaenze => kosten
  | .teilweise b => b
  | .versagt _ => 0

/-- Die Begünstigungen des § 64 Abs 1. -/
inductive Beguenstigung where
  /-- Z 1: einstweilige Befreiung von Gebühren und Auslagen (lit a bis f). -/
  | gebuehrenbefreiung
  /-- Z 2: Befreiung von der Sicherheitsleistung für die Prozesskosten. -/
  | sicherheitsleistung
  /-- Z 3: Beigebung eines Rechtsanwalts. -/
  | rechtsanwalt
  /-- Z 4: Klage zu Protokoll beim Bezirksgericht des Aufenthalts. -/
  | klageZuProtokoll
  /-- Z 5: Ersatz der Reisekosten der Partei. -/
  | reisekosten
  deriving DecidableEq, Repr

/-- Umfang einer Gewährung. -/
inductive Umfang where
  | gaenzlich
  | teilweise
  deriving DecidableEq, Repr

/-- § 64 Abs 2 Satz 2: Die Begünstigung nach Z 3 (Rechtsanwalt) darf nur in vollem Ausmaß gewährt
    werden. -/
def umfangZulaessig : Beguenstigung → Umfang → Bool
  | .rechtsanwalt, .teilweise => false
  | _, _ => true

/-- § 64 Abs 1 Z 3: Ein Rechtsanwalt kann beigegeben werden, wenn die Vertretung gesetzlich geboten
    ist (§ 27 ZPO) oder nach der Lage des Falles erforderlich erscheint (Parameter). -/
def anwaltBeigebbar (geboten erforderlichNachLage : Bool) : Bool := geboten || erforderlichNachLage

/-- § 64 Abs 1 Z 4: Klage zu Protokoll beim Bezirksgericht des Aufenthalts: Die Vertretung durch einen
    Rechtsanwalt ist gesetzlich nicht geboten, es wird kein Rechtsanwalt beigegeben, und die Klage soll
    bei einem Gericht außerhalb des Aufenthaltssprengels angebracht werden. -/
def klageZuProtokollMoeglich (geboten anwaltBeigegeben anderesGerichtssprengel : Bool) : Bool :=
  !geboten && !anwaltBeigegeben && anderesGerichtssprengel

/-- § 64 Abs 4: Ein Vorschuss auf die Barauslagen des Vertreters ist zu gewähren, wenn sie voraussichtlich
    100 Euro (10 000 Cent) übersteigen. -/
def vorschussBarauslagen (voraussichtlich : Nat) : Bool := decide (10000 < voraussichtlich)

/-- § 66 Abs 1 Satz 2: Das Vermögensbekenntnis darf nicht mehr als vier Wochen (28 Tage) alt sein. -/
def bekenntnisAktuell (alterTage : Nat) : Bool := decide (alterTage ≤ 28)

/-- § 71 Abs 2: Die Posten einer Nachzahlung in der Reihenfolge des Beschlusses. -/
inductive Posten where
  /-- Zuerst: Barauslagen und Reisekosten (§ 64 Abs 1 Z 1 lit b bis f und Z 5). -/
  | barauslagen
  /-- Dann: Entlohnung des beigegebenen Rechtsanwalts. -/
  | anwalt
  /-- Endlich: Gerichtsgebühren (§ 64 Abs 1 Z 1 lit a). -/
  | gebuehren
  deriving DecidableEq, Repr

/-- § 71 Abs 1 und 2: Aufteilung des Betrags, den die Partei ohne Beeinträchtigung des notwendigen
    Unterhalts leisten kann (`verfuegbar`), auf die Posten in der Reihenfolge des Gesetzes. Gibt die
    nachgezahlten Beträge für Barauslagen, Anwalt und Gebühren. -/
def nachzahlung (verfuegbar barauslagen anwalt gebuehren : Nat) : Nat × Nat × Nat :=
  let b := min verfuegbar barauslagen
  let a := min (verfuegbar - b) anwalt
  let g := min (verfuegbar - b - a) gebuehren
  (b, a, g)

/-- § 71 Abs 1 Satz 2: Nach Ablauf von drei Jahren nach Abschluss des Verfahrens kann die Nachzahlung
    nicht mehr auferlegt werden (`dreiJahreAbgelaufen`: Parameter, Fristberechnung nicht modelliert). -/
def nachzahlungAuferlegbar (dreiJahreAbgelaufen leistungsfaehig : Bool) : Bool :=
  !dreiJahreAbgelaufen && leistungsfaehig

/-! ## Sätze -/

theorem aussichtslos_nie_bewilligt (p : Partei) (k : Nat) :
    bewilligung p k true = .versagt .mutwilligOderAussichtslos := by
  simp [bewilligung]

theorem reiche_partei_keine_vh (p : Partei) (k : Nat) (h : k ≤ tragbar p) :
    bewilligung p k false = .versagt .nichtBeduerftig := by
  simp [bewilligung, h]

theorem bewilligung_zur_gaenze_iff (p : Partei) (k : Nat) :
    bewilligung p k false = .zurGaenze ↔ (tragbar p < k ∧ tragbar p = 0) := by
  unfold bewilligung
  by_cases h1 : k ≤ tragbar p <;> by_cases h2 : tragbar p = 0 <;> simp [h1, h2] <;> omega

/-- Der befreite Betrag in einer Formel: nichts bei Aussichtslosigkeit, sonst die Kosten abzüglich des
    tragbaren Teils. -/
theorem befreit_formel (p : Partei) (k : Nat) (m : Bool) :
    befreit k (bewilligung p k m) = if m = true then 0 else k - tragbar p := by
  unfold bewilligung
  repeat' split
  all_goals simp_all [befreit]
  all_goals omega

theorem befreit_hoechstens_kosten (p : Partei) (k : Nat) (m : Bool) :
    befreit k (bewilligung p k m) ≤ k := by
  rw [befreit_formel]
  split <;> omega

/-- Bei gleichen Kosten und gleichem Unterhalt: mehr Mittel, nie mehr Befreiung. -/
theorem mehr_mittel_weniger_befreiung (m m' u k : Nat) (h : m ≤ m') :
    befreit k (bewilligung (.natuerlich m' u) k false) ≤
      befreit k (bewilligung (.natuerlich m u) k false) := by
  rw [befreit_formel, befreit_formel]
  simp only [tragbar]
  simp
  omega

theorem anwalt_nie_teilweise : umfangZulaessig .rechtsanwalt .teilweise = false := rfl

theorem protokoll_schliesst_anwalt_aus (geboten a : Bool) :
    klageZuProtokollMoeglich geboten true a = false := by
  simp [klageZuProtokollMoeglich]

/-- Besteht absolute Anwaltspflicht (§ 27 ZPO), kann ein Rechtsanwalt beigegeben werden, und die Klage
    zu Protokoll ist ausgeschlossen. -/
theorem anwaltspflicht_gibt_anwalt (e : Ebene) (h : Handlung)
    (hp : absoluteAnwaltspflicht e h = true) (erf a : Bool) :
    anwaltBeigebbar (absoluteAnwaltspflicht e h) erf = true ∧
    klageZuProtokollMoeglich (absoluteAnwaltspflicht e h) a true = false := by
  simp [anwaltBeigebbar, klageZuProtokollMoeglich, hp]

theorem nachzahlung_reihenfolge (v b a g : Nat) :
    (nachzahlung v b a g).1 ≤ b ∧ (nachzahlung v b a g).2.1 ≤ a ∧ (nachzahlung v b a g).2.2 ≤ g ∧
    (nachzahlung v b a g).1 + (nachzahlung v b a g).2.1 + (nachzahlung v b a g).2.2 ≤ v ∧
    ((nachzahlung v b a g).2.2 > 0 →
      (nachzahlung v b a g).1 = b ∧ (nachzahlung v b a g).2.1 = a) := by
  simp only [nachzahlung]
  omega

/-! ## Beispiele (jeder Ausgang) -/

/-- Mittel 1 000 Euro, notwendiger Unterhalt 900 Euro (Annahme), Kosten 1 500 Euro: Teilbewilligung. -/
example : bewilligung (.natuerlich 100000 90000) 150000 false = .teilweise 140000 := by decide
/-- Keine Mittel über dem Unterhalt: zur Gänze. -/
example : bewilligung (.natuerlich 80000 90000) 150000 false = .zurGaenze := by decide
/-- Reich genug: versagt. -/
example : bewilligung (.natuerlich 500000 90000) 150000 false = .versagt .nichtBeduerftig := by decide
/-- Aussichtslos: versagt. -/
example : bewilligung (.natuerlich 0 0) 150000 true = .versagt .mutwilligOderAussichtslos := by decide
/-- Juristische Person: Mittel samt Beteiligten. -/
example : bewilligung (.juristisch 0 0) 150000 false = .zurGaenze := by decide
example : bewilligung (.juristisch 100000 100000) 150000 false = .versagt .nichtBeduerftig := by decide

example : umfangZulaessig .gebuehrenbefreiung .teilweise = true := by decide
example : umfangZulaessig .rechtsanwalt .gaenzlich = true := by decide
example : umfangZulaessig .rechtsanwalt .teilweise = false := by decide

example : anwaltBeigebbar true false = true := by decide
example : anwaltBeigebbar false false = false := by decide
example : klageZuProtokollMoeglich false false true = true := by decide
example : klageZuProtokollMoeglich true false true = false := by decide

example : vorschussBarauslagen 10000 = false := by decide
example : vorschussBarauslagen 10001 = true := by decide
example : bekenntnisAktuell 28 = true := by decide
example : bekenntnisAktuell 29 = false := by decide

/-- 300 Euro verfügbar: 100 Euro Barauslagen, 150 Euro Anwalt, 200 Euro Gebühren: Gebühren nur 50 Euro. -/
example : nachzahlung 30000 10000 15000 20000 = (10000, 15000, 5000) := by decide
example : nachzahlung 5000 10000 15000 20000 = (5000, 0, 0) := by decide

example : nachzahlungAuferlegbar false true = true := by decide
example : nachzahlungAuferlegbar true true = false := by decide
example : nachzahlungAuferlegbar false false = false := by decide

end AustrianLawLean.ZPO.Verfahrenshilfe

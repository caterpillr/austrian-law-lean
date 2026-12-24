import AustrianLawLean.IO.AussonderungSondermasse
import AustrianLawLean.IO.Masseforderungen
import AustrianLawLean.ZPO.FristenFestsetzung

/-!
# Massegläubiger bezahlen und Masseunzulänglichkeit (§§ 124, 124a IO)

Fassung: RIS, Insolvenzordnung (Gesetzesnummer `10001736`), geltende Fassung am 24. Dezember 2026, CC BY 4.0. § 124 (`NOR40236965`), § 124a (`NOR40117956`).

Benachbarte Bestimmungen, hier nur als Eingabe oder Rechengröße: Rangordnung der Masseforderungen (§ 47 Abs 2) in `IO.Masseforderungen` (`rangordnung`), Aufhebung mangels Vermögens (§ 123a) in `IO.Verfahrensaufhebung`.

* **§ 124 Abs 1:** Massegläubiger werden „ohne Rücksicht auf den Stand des Verfahrens“ bezahlt, „sobald ihre Ansprüche feststehen und fällig sind“.
* **§ 124 Abs 3:** Zahlt der Verwalter nicht oder zu spät, können sie „sich an das Insolvenzgericht um Abhilfe wenden“ oder klagen.
* **§ 124a Abs 1:** Reicht die Masse nicht für alle Masseforderungen, zeigt der Verwalter das dem Gericht an und zahlt vorerst nicht. Was „zur Verwaltung und zur Verwertung geboten“ ist, darf er weiter tun; neue Masseforderungen daraus „sind unverzüglich zu befriedigen“.
* **§ 124a Abs 2:** Das Gericht macht es öffentlich bekannt. Ab dann kann nur noch für diese neuen Forderungen ein richterliches Pfandrecht erworben werden.
* **§ 124a Abs 3 und 4:** Nach der Verwertung wird nach § 47 Abs 2 verteilt und das Verfahren aufgehoben. Reicht das Geld doch wieder, zahlt der Verwalter ab der neuen Bekanntmachung normal weiter.

## Rechtsprechung

Abfrage am 24. Dezember 2026 nach Norm (Justiz), IO/KO: § 124 1/39, § 124a 2/12; VwGH und VfGH zur IO: je 0. Je Norm sind höchstens die 20 jüngsten Rechtssätze gelesen. Das Gesetz hieß bis 30. Juni 2010 Konkursordnung (KO); Rechtssätze zur KO sind so gekennzeichnet. Im Volltext gelesen: 3 Ob 92/12v, 17 Ob 7/24i, 8 Ob 27/11w, 3 Ob 38/04s, 8 Ob 51/25w, 8 Ob 112/25s, OLG Innsbruck 1 R 161/26z.

* **OGH 3 Ob 92/12v, RS0128152** (zuletzt 2025, 17 Ob 7/24i): Neue Masseforderungen sind bei Fälligkeit auch dann zu zahlen, »wenn die Masse nicht ausreicht, die Neumasseforderungen zur Gänze zu befriedigen«. Wessen Forderung zuerst fällig ist, der wird zuerst bezahlt.
* **OGH 8 Ob 27/11w, RS0126750** (2011): War der Vertrag schon vor der Bekanntmachung erfüllt und beendet, ist die Forderung eine alte, auch wenn die Leistung der Verwertung nützt.
* **OGH RS0120293** (zuletzt 2011): Nützt der Verwalter eine fremde Sache danach weiter, weil es geboten ist, muss er dafür laufend zahlen. Für die Zeit davor bleibt es eine alte Forderung (8 Ob 27/11w).
* **OGH 3 Ob 26/06d, RS0120692** (zur KO, 2006): Verliert der Verwalter nach der Anzeige einen Anfechtungsprozess, sind die Kosten des Gegners aus dieser Zeit neue Masseforderungen.
* **OGH 3 Ob 38/04s, RS0118929, RS0118930, RS0118931** (zur KO, zuletzt 2005): Die Bekanntmachung bewirkt eine Exekutionssperre. Das Gericht prüft die Anzeige vorerst nicht. Wer trotzdem Exekution führt, hat im Antrag »zu behaupten und zu beweisen«, dass seine Forderung eine neue ist.
* **OGH 8 Ob 116/10g, RS0126657** (2011): Eine Klage ist auch wegen alter Masseforderungen möglich.
* **OGH RS0120427, RS0065171** (zuletzt 2011 und 2003): Die Entscheidung über ein Abhilfebegehren ist unanfechtbar und nur eine Weisung an den Verwalter, kein Exekutionstitel.
* **OGH 8 Ob 51/25w** (2025): Bei Masseunzulänglichkeit ist »weder ein formelles Verteilungsverfahren noch ein Beschluss des Insolvenzgerichts über den Verteilungsentwurf vorgesehen«. Wendet das Gericht aber die Regeln der §§ 128 bis 139 an, laufen auch deren Rechtsmittelfristen.

**Materialien** (Auslegungshilfe): ErläutRV 988 BlgNR XXI. GP zu § 124a: Es kommt auf den Wert der Masse an, nicht darauf, wie schnell sie verwertet werden kann. Mitzuzählen sind alle Masseforderungen, auch die noch nicht fälligen.

## Befunde

* **Auch künftig fällige Masseforderungen zählen mit** (`io_masse_reicht_nicht`).
* **Wer nach der Anzeige liefert, wird vor den alten Massegläubigern bezahlt** (`io_neue_masseforderung`).
* **Bei den neuen gilt die Reihenfolge der Fälligkeit, nicht die Quote** (`io_neumasse_reihenfolge`); wer spät fällig ist, trägt das Risiko.
* **Abhilfe und Klage schließen einander nicht aus** (`io_masseglaeubiger_rechte`); einen Exekutionstitel bringt nur die Klage.

## Auslegung

* **„Ab diesem Zeitpunkt“** (§ 124a Abs 2 und 4): Am Tag der Bekanntmachung selbst kommt es auf die Uhrzeit an; das Modell gibt für ihn `offen` zurück.
* **Alt oder neu** wird nach der Leistungszeit getrennt, nicht nach dem Vertragsabschluss.

## Zeitlicher Bereich

* § 124a gibt es seit 1. Juli 2002. Für Verfahren ab 1. Juli 2010 gilt die IO (§ 273 Abs 1, `NOR40118062`). Die Funktionen kennen diese Stichtage nicht.

## Nicht modelliert

* Haftung des Verwalters für neue Schulden, die er nicht bezahlen kann (3 Ob 92/12v erwähnt sie; `IO.Verwalterpflichten`), Informationspflichten.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 124, 124a IO (Bezahlung der Massegläubiger, Abhilfe und Klage, Masseunzulänglichkeit, neue Masseforderungen, Exekutionssperre, Rückkehr zur Zulänglichkeit), OGH 3 Ob 92/12v, 17 Ob 7/24i, 8 Ob 27/11w, 3 Ob 38/04s, 8 Ob 51/25w | `io_masseglaeubiger_rechte`, `io_masse_reicht_nicht`, `io_neue_masseforderung`, `io_neumasse_reihenfolge`, `io_altmasse_verteilung`, `io_masse_exekutionssperre`

namespace AustrianLawLean.IO.Masseunzulaenglichkeit

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.IO.AussonderungSondermasse (derReihe)
open AustrianLawLean.IO.Masseforderungen (Posten rangordnung)
open AustrianLawLean.ZPO.FristenFestsetzung (befugnis)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## Solange die Masse reicht (§ 124) -/

/-- Was ein unbezahlter Massegläubiger tun kann. -/
inductive Schritt where
  /-- Das Insolvenzgericht um Abhilfe bitten. -/
  | abhilfe
  /-- Den Verwalter klagen. -/
  | klage
  /-- Die Entscheidung über das Abhilfebegehren bekämpfen. -/
  | rekursGegenAbhilfe
  /-- Aus der Entscheidung über das Abhilfebegehren Exekution führen. -/
  | exekutionAusAbhilfe
  deriving DecidableEq, Repr

/-- § 124 Abs 1: Muss der Verwalter jetzt zahlen?
    * @key p124/abs1
    * @nicht-modelliert p124/abs2: Der Verwalter sorgt dafür, dass das Geld da ist. -/
def zahlen (feststeht faellig : Bool) : Ausgang := if feststeht && faellig then .besteht else .nichtGeregelt

/-- § 124 Abs 3 mit RS0120427, RS0065171, RS0126657: Steht der Schritt offen? `verweigertOderVerzoegert`: Der Verwalter zahlt nicht oder zu spät.
    * @key p124/abs3 -/
def schritt (verweigertOderVerzoegert : Bool) : Schritt → Ausgang
  | .abhilfe | .klage => if verweigertOderVerzoegert then .besteht else .nichtGeregelt
  | .rekursGegenAbhilfe | .exekutionAusAbhilfe => .ausgeschlossen

/-- Die Miete nach der Eröffnung bleibt offen: Abhilfe und Klage stehen offen. -/
theorem io_masseglaeubiger_rechte :
    zahlen true true = .besteht ∧ zahlen true false = .nichtGeregelt ∧ zahlen false true = .nichtGeregelt ∧ schritt true .abhilfe = .besteht ∧ schritt true .klage = .besteht ∧ schritt false .klage = .nichtGeregelt ∧ schritt true .rekursGegenAbhilfe = .ausgeschlossen ∧ schritt true .exekutionAusAbhilfe = .ausgeschlossen := by
  decide

/-! ## Die Masse reicht nicht (§ 124a Abs 1) -/

/-- § 124a Abs 1 Satz 1: Muss der Verwalter Masseunzulänglichkeit anzeigen? `faellig` und `spaeterFaellig`: Masseforderungen in Cent.
    * @key p124a/abs1/satz1 -/
def unzulaenglich (masse : Nat) (faellig spaeterFaellig : List Nat) : Bool := decide (masse < faellig.sum + spaeterFaellig.sum)

/-- 10.000 Euro Masse, 6.000 Euro fällig, 5.000 Euro nächsten Monat: Es reicht nicht. -/
theorem io_masse_reicht_nicht : unzulaenglich 1000000 [600000] [500000] = true ∧ unzulaenglich 1000000 [600000] [400000] = false ∧ unzulaenglich 1000000 [600000] [] = false := by
  decide

/-- Woher eine Masseforderung stammt, gesehen vom Zeitpunkt der Anzeige. -/
inductive Herkunft where
  /-- Die Leistung liegt davor. -/
  | davor
  /-- Sie liegt danach. `geboten`: Die Handlung des Verwalters war zur Verwaltung und Verwertung geboten. -/
  | danach (geboten : Wertung)
  deriving DecidableEq, Repr

/-- § 124a Abs 1 Satz 1 bis 3: Muss der Verwalter die fällige Forderung trotz der Anzeige sofort zahlen? `ausgeschlossen`: Er muss innehalten.
    * @key p124a/abs1/satz1
    * @key p124a/abs1/satz2
    * @key p124a/abs1/satz3 -/
def sofortZahlen : Herkunft → Ausgang
  | .davor => .ausgeschlossen
  | .danach geboten => befugnis geboten

/-- Miete vor der Anzeige: warten. Miete danach für ein Lager, das für den Verkauf gebraucht wird: sofort. -/
theorem io_neue_masseforderung : sofortZahlen .davor = .ausgeschlossen ∧ sofortZahlen (.danach .ja) = .besteht ∧ sofortZahlen (.danach .nein) = .ausgeschlossen ∧ sofortZahlen (.danach .offen) = .offen := by
  decide

/-- RS0128152: Was die neuen Massegläubiger bekommen, in der Reihenfolge der Fälligkeit, und was übrig bleibt, in Cent. -/
def neueBezahlen (masse : Nat) (nachFaelligkeit : List Nat) : List Nat × Nat := derReihe masse nachFaelligkeit

/-- 10.000 Euro für 7.000 und 6.000 Euro: Der Erste bekommt alles, der Zweite den Rest. -/
theorem io_neumasse_reihenfolge : neueBezahlen 1000000 [700000, 600000] = ([700000, 300000], 0) ∧ neueBezahlen 1000000 [600000, 700000] = ([600000, 400000], 0) ∧ neueBezahlen 1000000 [300000, 200000] = ([300000, 200000], 500000) := by
  decide

/-- § 124a Abs 3 Satz 1: Was die alten Massegläubiger am Ende bekommen: aus dem Rest nach den neuen, in der Rangordnung des § 47 Abs 2.
    * @key p124a/abs3/satz1
    * @nicht-modelliert p124a/abs3/satz2: Aufhebung nach § 123a in `IO.Verfahrensaufhebung`. -/
def alteBezahlen (masse : Nat) (neue : List Nat) (alte : List (Posten × Nat)) : List Nat := rangordnung (neueBezahlen masse neue).2 alte

/-- 10.000 Euro, davon 4.000 Euro für neue. Die übrigen 6.000 Euro: zuerst die Barauslagen des Verwalters, dann die Verfahrenskosten, dann der Rest anteilig. -/
theorem io_altmasse_verteilung :
    alteBezahlen 1000000 [400000] [(.barauslagenVerwalter, 100000), (.verfahrenskosten, 200000), (.uebrige, 400000), (.uebrige, 200000)] = [100000, 200000, 200000, 100000] ∧ alteBezahlen 1000000 [1200000] [(.barauslagenVerwalter, 100000)] = [0] := by
  decide

/-! ## Exekution nach der Bekanntmachung (§ 124a Abs 2 und 4) -/

/-- § 124a Abs 2 und 4: Kann ein Massegläubiger am Tag `tag` ein richterliches Pfandrecht an der Masse erwerben? `bekannt`: Bekanntmachung der Masseunzulänglichkeit. `wiederZulaenglich`: Bekanntmachung, dass die Masse wieder reicht. `neueForderungBewiesen`: Er beweist, dass seine Forderung unter Abs 1 Satz 3 fällt.
    * @nicht-modelliert p124a/abs2/satz1: Das Gericht macht es bekannt.
    * @key p124a/abs2/satz2
    * @nicht-modelliert p124a/abs4/satz1: Anzeige durch den Verwalter.
    * @key p124a/abs4/satz2 -/
def pfandrechtMoeglich (bekannt wiederZulaenglich : Option Datum) (tag : Datum) (neueForderungBewiesen : Wertung) : Ausgang :=
  let ab := fun (d : Option Datum) => match d with
    | none => Wertung.nein
    | some b => if Datum.lt b tag then .ja else if b = tag then .offen else .nein
  befugnis ((ab bekannt).nicht.oder ((ab wiederZulaenglich).oder neueForderungBewiesen))

/-- Bekannt gemacht am 1. Juni 2027, wieder zulänglich ab 1. September. -/
theorem io_masse_exekutionssperre :
    let p := pfandrechtMoeglich (some ⟨2027, 6, 1⟩)
    p none ⟨2027, 5, 31⟩ .nein = .besteht ∧ p none ⟨2027, 6, 1⟩ .nein = .offen ∧ p none ⟨2027, 6, 2⟩ .nein = .ausgeschlossen ∧ p none ⟨2027, 6, 2⟩ .ja = .besteht ∧ p none ⟨2027, 6, 2⟩ .offen = .offen ∧ p (some ⟨2027, 9, 1⟩) ⟨2027, 9, 1⟩ .nein = .offen ∧ p (some ⟨2027, 9, 1⟩) ⟨2027, 9, 2⟩ .nein = .besteht ∧ pfandrechtMoeglich none none ⟨2027, 6, 2⟩ .nein = .besteht := by
  decide

end AustrianLawLean.IO.Masseunzulaenglichkeit

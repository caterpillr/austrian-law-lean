import AustrianLawLean.VersVG.Gefahrerhoehung

/-!
# Die Prämie: zahlen, abziehen, anpassen, zurückbekommen (§§ 35 bis 37 und 40 bis 42 VersVG)

Fassung: RIS, Versicherungsvertragsgesetz (Gesetzesnummer `10001979`), abgefragt am 26. Dezember 2026, CC BY 4.0. § 35 (`NOR40138459`), § 35a (`NOR12026452`), § 35b (`NOR12026453`), § 36 (`NOR40144619`), § 37 (`NOR40138460`), § 40 (`NOR12037676`), § 41 (`NOR12037677`), § 41a (`NOR12026460`), § 41b (`NOR40200726`), § 42 (`NOR12026461`). Frühere Fassungen: § 35 (`NOR12026451`), § 36 (`NOR12026454`), § 37 (`NOR12026455`), § 40 (`NOR12026458`), § 41 (`NOR12026459`), § 41b (`NOR12037678`, `NOR40144620`).

* **Wann zahlen:** die erste Prämie sofort nach dem Abschluss, aber nur gegen die Polizze.
* **Wann ist bezahlt:** Es genügt, die Überweisung rechtzeitig zu beauftragen, wenn das Geld dann ankommt. Bei Unternehmen muss es rechtzeitig da sein; den Schutz verlieren sie aber nicht, wenn sie rechtzeitig überwiesen haben.
* **Vertrag endet früher:** Der Versicherer bekommt die Prämie nur für die Zeit bis dahin, außer eine Sonderregel sagt anderes.
* **Gebühren:** nur für Mehraufwand, den der Kunde verursacht hat. Eine Gebühr für Erlagscheine ist verboten.
* **Risiko falsch eingeschätzt, ohne dass jemand schuld ist:** Der Versicherer kann mehr verlangen. Fällt ein Grund für einen Zuschlag weg, kann der Kunde weniger verlangen.

Was passiert, wenn man nicht zahlt, steht in `VersVG.Praemienverzug`.

## Rechtsprechung

Abfrage am 26. Dezember 2026 nach Norm zu §§ 35 bis 37 und 40 bis 42 (Justiz), dazu Suche in den Entscheidungstexten. Zu §§ 35a, 37, 41, 41a und 42 fand sich nichts Tragendes.

* **OGH RS0080225** (`ECLI:AT:OGH0002:1926:RS0080225`) (zum Gesetz von 1917): Die erste Prämie wird nicht vor der Übergabe der Polizze fällig.
* **OGH RS0031609** (`ECLI:AT:OGH0002:1961:RS0031609`): Übergeben ist die Polizze auch, wenn sie im Postfach des Kunden liegt.
* **OGH RS0079930** (`ECLI:AT:OGH0002:1969:RS0079930`): Zur Prämie gehören auch Versicherungssteuer und Gebühren.
* **OGH RS0080381** (`ECLI:AT:OGH0002:1965:RS0080381`): Rechtzeitig ist die Zahlung nach dem »Zeitpunkt des Überweisungsauftrages«, der bei der Bank eingelangt sein muss. **OGH RS0080588** (`ECLI:AT:OGH0002:1989:RS0080588`): Bei Bareinzahlung zählt der Tag der Einzahlung, wenn das Geld später gutgeschrieben wird.
* **OGH RS0078893** (`ECLI:AT:OGH0002:1995:RS0078893`): Der Versicherer darf offene Prämien auch von der Zahlung an einen Dritten abziehen, wenn beides »auf demselben Vertrag« beruht. **OGH RS0080240** (`ECLI:AT:OGH0002:1987:RS0080240`): Gegen einen Pfandgläubiger gilt das nicht.
* **OGH RS0129528** (`ECLI:AT:OGH0002:2014:RS0129528`): Gebühren für bestimmte Zahlungsarten sind in Verträgen ab 1. November 2009 unwirksam, auch bei Versicherungen.
* **OGH RS0122043** (`ECLI:AT:OGH0002:2007:RS0122043`): Eine Klausel, nach der die Überweisung »auf Gefahr und Kosten des Versicherungsnehmers erfolgt«, war in der Lebensversicherung unzulässig.

**Materialien:** 1553 BlgNR XVIII. GP zu §§ 40 und 41b; 2005 BlgNR XXIV. GP zu §§ 36 und 41b.

## Befunde

* **Auch wer getäuscht hat, zahlt nur bis zum Ende des Vertrags** (`versvg_praemie_anteil`): Der Versicherer bekommt nicht die ganze Jahresprämie.
* **Zwei Uhren für Unternehmen** (`versvg_praemie_zahltag`): Dieselbe Überweisung kann für Kündigung und Zinsen zu spät sein und den Schutz trotzdem erhalten.
* **Lücke bei leichter Fahrlässigkeit** (`versvg_praemie_anpassung`): Hat der Kunde etwas leicht fahrlässig verschwiegen, wonach nicht genau gefragt wurde, kann der Versicherer nicht zurücktreten (§ 16 Abs 3). Ob er dann wenigstens mehr Prämie verlangen kann, sagt § 41 nicht, denn dort fehlt dem Kunden jedes Verschulden.

## Spannungen

### Keine Vertragsstrafe, wenn der Kunde ein gesetzliches Kündigungsrecht nützt
**Art:** Materialien

**Wortlaut:** § 40 Satz 2 VersVG: „Die Möglichkeit für den Versicherer, sich für diesen Fall die Zahlung einer angemessenen Konventionalstrafe (Geschäftsgebühr) auszubedingen (§ 1336 ABGB), bleibt unberührt.“ (`NOR12037676`). Eine Einschränkung nach dem Grund des Vertragsendes steht nicht da.

**Materialien:** 1553 BlgNR XVIII. GP zu § 40: Gemeint sind Gründe aus der Sphäre des Kunden, nicht seine gesetzlichen Kündigungsrechte, etwa nach § 8 Abs 3 oder § 70 Abs 2.

**Modell:** `vertragsstrafe` folgt den Materialien.

### Gebühr für den Erlagschein in Verträgen vor November 2009
**Art:** Materialien

**Wortlaut:** § 41b VersVG in der Fassung von 1995 erlaubte nur Gebühren „der Abgeltung von Mehraufwendungen […], die durch das Verhalten des Versicherungsnehmers veranlaßt worden sind“ (`NOR12037678`). Ob die Zahlung mit Erlagschein ein solches Verhalten ist, stand nicht da.

**Materialien:** 1553 BlgNR XVIII. GP zu § 41b hielten eine Erlagscheingebühr für erlaubt.

**Modell:** In älteren Verträgen bis Ende 2012 `offen`, weil der OGH nur über Verträge ab 1. November 2009 entschieden hat. Seit 1. Jänner 2013 behält § 41b selbst das Verbot des Zahlungsdienstegesetzes vor; das Modell wendet es ab dann auf alle Verträge an (`gebuehr`, Folgerung).

## Auslegung

* **§ 40, „bis dahin verstrichene Vertragslaufzeit“:** Das Modell teilt nach Tagen und rundet auf Cent ab. Die Regel gilt nach den Materialien für jedes vorzeitige Ende, auch nach Rücktritt oder Anfechtung. Sonderbestimmungen gehen vor, etwa § 68 beim Wegfall des versicherten Interesses; dann gibt es hier kein Ergebnis.
* **§ 36, vor Februar 2013:** Das Gesetz schwieg. Nach der Rechtsprechung zählte schon damals der Auftrag an die Bank, ohne Unterschied zwischen Verbrauchern und Unternehmen.
* **§ 35a, andere Zahler:** Ob der Versicherer das Geld von sonst jemandem nehmen muss, richtet sich nach dem ABGB; das Modell antwortet `offen`.
* **§ 41 Abs 3:** Der Monat endet an einem Samstag, Sonntag oder Feiertag erst am nächsten Werktag (§ 903 ABGB).
* **§ 42** nennt §§ 37 bis 41a. Für den Vergleich mit dem Gesetz nimmt das Modell denselben Maßstab wie bei § 34a (Folgerung).

## Zeitlicher Bereich

* § 36: Regeln für Verträge ab 1. Februar 2013 (§ 191c Abs 14), davor die Rechtsprechung.
* § 37: Seit Juli 2012 genügt geschriebene Form, davor schriftlich (§ 191c Abs 11).
* § 40: Verträge ab 1995. Für ältere Verträge gibt es kein Ergebnis; dort bekam der Versicherer oft die Prämie bis zum Ende der Periode (§ 191b Abs 2 Z 1).
* § 41b: Verträge ab 1995. Keine Gebühr für Zahlungsarten in Verträgen ab 1. November 2009, in älteren ab 2013.

## Nicht modelliert

* @nicht-modelliert p35a/abs2/satz1: Pfandrecht auch für verauslagte Prämien.
* @nicht-modelliert p36/abs1/satz1: Erfüllungsort ist der Wohnsitz des Kunden, das Risiko der Überweisung trägt er. § 36 Abs 2 Satz 1 verweist bei Unternehmen auf die Niederlassung.
* Die Verrechnung eines Rabatts für lange Laufzeit bei vorzeitigem Ende (7 Ob 211/12y zu § 68, § 8 Abs 3).
* Wie hoch eine angemessene Prämie oder Vertragsstrafe ist.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 35 bis 37, 40 bis 42 VersVG (Fälligkeit, Zahltag, Abzug, anteilige Prämie, Anpassung, Gebühren), OGH RS0080381, RS0129528, RS0078893 | `versvg_praemie_faellig`, `versvg_praemie_zahltag`, `versvg_praemie_abzug`, `versvg_praemie_anteil`, `versvg_praemie_anpassung`, `versvg_praemie_herabsetzung`, `versvg_praemie_gebuehr`, `versvg_praemie_klausel`

namespace AustrianLawLean.VersVG.Praemie

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender argKalender)
open AustrianLawLean.Grundlagen.MaterielleFrist (inFrist)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.VersVG.Gefahrerhoehung (Vergleich klauselHaelt)

/-! ## Zahlen -/

/-- Was es mit der Polizze auf sich hat. -/
inductive Polizze where
  /-- Beim Kunden angekommen. -/
  | uebermittelt
  /-- Noch nicht angekommen. -/
  | fehlt
  /-- Es soll nach dem Vertrag keine geben. -/
  | ausgeschlossen
  deriving DecidableEq, Repr

/-- **§ 35:** Muss die erste Prämie schon bezahlt werden? Sofort nach dem Abschluss, aber nur gegen die Polizze.

* @key p35/t1/satz1
* @key p35/t1/satz2 -/
def erstePraemieFaellig (abgeschlossen : Bool) (p : Polizze) : Bool := abgeschlossen && p ≠ .fehlt

/-- **§ 37:** Muss der Kunde die Prämie selbst überweisen? Hat der Versicherer sie immer abgeholt oder eingezogen, erst wenn er das in der nötigen Form verlangt.

* @key p37/t1/satz1 -/
def mussSelbstUeberweisen (bisherAbgeholt verlangt : Bool) : Bool := !bisherAbgeholt || verlangt

/-- Wozu man wissen will, ob rechtzeitig bezahlt wurde. -/
inductive Zweck where
  /-- Ob der Schutz verloren ist (§ 38 Abs 2, § 39 Abs 2). -/
  | schutz
  /-- Alles andere: Rücktritt, Kündigung, Zinsen. -/
  | uebriges
  deriving DecidableEq, Repr

/-- **§ 36:** Welcher Tag gilt als Tag der Zahlung? `beauftragt`: Tag, an dem der Kunde die Zahlung veranlasst hat; `eingelangt`: Tag, an dem sie ankam. Kam sie nie an, gibt es keinen Zahltag.

* @key p36/abs1/satz2
* @key p36/abs2/satz1
* @key p36/abs2/satz2 -/
def zahltag (vertrag : Datum) (unternehmen : Bool) (z : Zweck) (beauftragt : Datum) (eingelangt : Option Datum) : Option Datum :=
  eingelangt.map fun e => if unternehmen && z = .uebriges && Datum.le ⟨2013, 2, 1⟩ vertrag then e else beauftragt

/-- Wer die Prämie zahlen will. -/
inductive Zahler where
  /-- Der Versicherte bei einer Versicherung für fremde Rechnung. -/
  | versicherter
  /-- Ein Begünstigter, der schon ein Recht auf die Leistung hat. -/
  | beguenstigterMitRecht
  /-- Ein Pfandgläubiger. -/
  | pfandglaeubiger
  /-- Jemand anderer. -/
  | andere
  deriving DecidableEq, Repr

/-- **§ 35a Abs 1:** Muss der Versicherer eine fällige Zahlung von dieser Person annehmen?

* @key p35a/abs1/satz1 -/
def mussAnnehmen : Zahler → Wertung
  | .andere => .offen
  | _ => .ja

/-! ## Abziehen -/

/-- Wer die Leistung des Versicherers bekommt. -/
inductive Empfaenger where
  /-- Der Kunde. -/
  | kunde
  /-- Ein Dritter mit eigenem Anspruch aus dem Vertrag. -/
  | berechtigterDritter
  /-- Ein Pfandgläubiger. -/
  | pfandglaeubiger
  deriving DecidableEq, Repr

/-- **§ 35b mit OGH RS0080240:** Was der Versicherer auszahlt, wenn noch Prämien offen sind. Er darf nur fällige Forderungen aus demselben Vertrag abziehen. Ob gegen den Kunden selbst nach dem ABGB mehr aufgerechnet werden darf, sagt die Funktion nicht.

* @key p35b/t1/satz1 -/
def auszahlung (leistung forderung : Nat) (faellig selberVertrag : Bool) (e : Empfaenger) : Nat :=
  if faellig && selberVertrag && e ≠ .pfandglaeubiger then leistung - forderung else leistung

/-! ## Ende vor der Zeit -/

/-- **§ 40 Satz 1:** Prämie, die dem Versicherer bei einem vorzeitigen Ende bleibt: für die abgelaufenen Tage der Periode. Beträge in Cent, abgerundet. `sonderregel`: Eine Sonderbestimmung sagt anderes, etwa § 68 Abs 1 bis 3. Dann und bei Verträgen vor 1995: kein Ergebnis.

* @key p40/t1/satz1 -/
def verdiente (vertrag : Datum) (sonderregel : Bool) (praemie vergangeneTage periodentage : Nat) : Option Nat :=
  if sonderregel || Datum.lt vertrag ⟨1995, 1, 1⟩ then none else some (praemie * min vergangeneTage periodentage / periodentage)

/-- Warum der Vertrag vorzeitig endet. -/
inductive Endgrund where
  /-- Ein Grund beim Kunden, etwa Verzug oder falsche Angaben. -/
  | beimKunden
  /-- Der Kunde nützt ein gesetzliches Kündigungsrecht. -/
  | gesetzlicheKuendigung
  /-- Ein Grund beim Versicherer. -/
  | beimVersicherer
  deriving DecidableEq, Repr

/-- **§ 40 Satz 2 mit den Materialien:** Darf der Versicherer eine angemessene Vertragsstrafe verlangen, die im Vertrag steht?

* @key p40/t1/satz2 -/
def vertragsstrafe (vereinbart angemessen : Bool) (g : Endgrund) : Bool := vereinbart && angemessen && g = .beimKunden

/-! ## Prämie anpassen -/

/-- Warum der Versicherer von einem Risiko bei Abschluss nichts wusste. -/
inductive Luecke where
  /-- Der Kunde kannte es, hat es aber ohne jedes Verschulden nicht oder falsch angegeben. -/
  | schuldlos
  /-- Der Kunde kannte es selbst nicht. -/
  | unbekannt
  /-- Leicht fahrlässig nicht angegeben, und der Versicherer hatte nicht genau gefragt. Zurücktreten kann er dann nicht. -/
  | leichtFahrlaessigOhneGenaueFrage
  /-- Schuldhaft, sodass der Versicherer zurücktreten kann. -/
  | ruecktrittMoeglich
  deriving DecidableEq, Repr

/-- Was der Versicherer verlangen kann. -/
inductive Anpassung where
  /-- Eine angemessen höhere Prämie ab Beginn der laufenden Periode. -/
  | hoeherePraemie
  /-- Kündigung mit einem Monat Frist, weil er dieses Risiko auch gegen mehr Prämie nicht versichert. -/
  | kuendigung
  /-- Nichts nach § 41. -/
  | nichts
  /-- Nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- **§ 41:** Was kann der Versicherer verlangen, wenn er am Tag `geltend` damit kommt? `kenntnis`: Tag, an dem er davon erfuhr. `versicherbar`: Er versichert solche Risiken gegen eine höhere Prämie.

* @key p41/abs1/satz1
* @key p41/abs1/satz2
* @key p41/abs2/satz1
* @key p41/abs3/satz1
* @key p41/abs3/satz2 -/
def anpassung (l : Luecke) (versicherbar : Bool) (kenntnis geltend : Datum) (k : Fristkalender := argKalender) : Anpassung :=
  match l, inFrist k (kenntnis.plusMonate 1) geltend with
  | .ruecktrittMoeglich, _ => .nichts
  | _, .nein => .nichts
  | .leichtFahrlaessigOhneGenaueFrage, _ => .offen
  | _, .offen => .offen
  | _, .ja => if versicherbar then .hoeherePraemie else .kuendigung

/-- **§ 41a:** Kann der Kunde für künftige Perioden weniger Prämie verlangen? `zuschlag`: Er zahlt wegen eines bestimmten Umstands mehr. `weggefallen`: Der Umstand ist weg oder bedeutungslos geworden. `irrtum`: Er hatte ihn irrtümlich angegeben.

* @key p41a/abs1/satz1
* @key p41a/abs2/satz1 -/
def herabsetzung (zuschlag weggefallen irrtum : Bool) : Bool := zuschlag && (weggefallen || irrtum)

/-! ## Gebühren -/

/-- Wofür der Versicherer neben der Prämie Geld verlangt. -/
inductive Gebuehr where
  /-- Mehraufwand durch das Verhalten des Kunden, etwa eine Mahnung. -/
  | mehraufwand
  /-- Für eine bestimmte Zahlungsart, etwa den Erlagschein. -/
  | zahlungsart
  /-- Für den gewöhnlichen Aufwand, etwa das Einheben der Prämie. -/
  | allgemein
  deriving DecidableEq, Repr

/-- **§ 41b mit OGH RS0129528:** Darf der Versicherer die Gebühr am Tag `tag` verlangen, höchstens in Höhe des Mehraufwands? Verträge vor 1995: kein Ergebnis.

* @key p41b/t1/satz1 -/
def gebuehr (vertrag tag : Datum) (g : Gebuehr) : Option Wertung :=
  if Datum.lt vertrag ⟨1995, 1, 1⟩ then none
  else some (match g with
    | .mehraufwand => .ja
    | .allgemein => .nein
    | .zahlungsart => if Datum.lt vertrag ⟨2009, 11, 1⟩ && Datum.lt tag ⟨2013, 1, 1⟩ then .offen else .nein)

/-- **§ 42 mit OGH RS0080424:** Kann sich der Versicherer auf eine Klausel berufen, die von §§ 37 bis 41a abweicht? `frei`: Die Beschränkungen gelten für diesen Vertrag nicht (`Gefahrerhoehung.klauselHaelt`).

* @key p42/t1/satz1 -/
def abweichungHaelt (v : Vergleich) (frei : Bool) : Bool := klauselHaelt v frei

/-! ## Sätze -/

/-- **Ohne Polizze keine Zahlung,** außer es soll keine geben. Wer bisher abholen ließ, muss erst nach Aufforderung selbst überweisen. -/
theorem versvg_praemie_faellig :
    erstePraemieFaellig true .uebermittelt = true ∧ erstePraemieFaellig true .fehlt = false ∧ erstePraemieFaellig true .ausgeschlossen = true ∧
    erstePraemieFaellig false .uebermittelt = false ∧ mussSelbstUeberweisen true false = false ∧ mussSelbstUeberweisen true true = true ∧
    mussSelbstUeberweisen false false = true ∧ mussAnnehmen .pfandglaeubiger = .ja ∧ mussAnnehmen .versicherter = .ja ∧
    mussAnnehmen .beguenstigterMitRecht = .ja ∧ mussAnnehmen .andere = .offen := by decide

/-- **Der Auftrag an die Bank zählt.** Bei Unternehmen zählt er nur für den Schutz, für Kündigung und Zinsen der Eingang. Kommt das Geld nie an, ist nicht bezahlt. -/
theorem versvg_praemie_zahltag :
    let z := fun v u x => zahltag v u x ⟨2026, 10, 1⟩ (some ⟨2026, 10, 5⟩)
    z ⟨2020, 1, 1⟩ false .uebriges = some ⟨2026, 10, 1⟩ ∧ z ⟨2020, 1, 1⟩ true .uebriges = some ⟨2026, 10, 5⟩ ∧
    z ⟨2020, 1, 1⟩ true .schutz = some ⟨2026, 10, 1⟩ ∧ z ⟨2013, 1, 31⟩ true .uebriges = some ⟨2026, 10, 1⟩ ∧
    z ⟨2013, 2, 1⟩ true .uebriges = some ⟨2026, 10, 5⟩ ∧ zahltag ⟨2020, 1, 1⟩ false .schutz ⟨2026, 10, 1⟩ none = none := by decide

/-- **Offene Prämien darf der Versicherer abziehen,** auch wenn er an einen Dritten zahlt, aber nicht gegenüber einem Pfandgläubiger und nicht aus einem anderen Vertrag. -/
theorem versvg_praemie_abzug :
    auszahlung 500000 30000 true true .kunde = 470000 ∧ auszahlung 500000 30000 true true .berechtigterDritter = 470000 ∧
    auszahlung 500000 30000 true true .pfandglaeubiger = 500000 ∧ auszahlung 500000 30000 true false .berechtigterDritter = 500000 ∧
    auszahlung 500000 30000 false true .kunde = 500000 := by decide

/-- **Endet der Vertrag nach 73 von 365 Tagen,** bleiben dem Versicherer von 500 Euro nur 100 Euro. Gilt eine Sonderregel, etwa weil die versicherte Sache weg ist, gibt es hier kein Ergebnis. Eine Vertragsstrafe kommt nur dazu, wenn der Grund beim Kunden liegt. -/
theorem versvg_praemie_anteil :
    verdiente ⟨2024, 1, 1⟩ false 50000 73 365 = some 10000 ∧ verdiente ⟨2024, 1, 1⟩ false 50000 400 365 = some 50000 ∧
    verdiente ⟨2024, 1, 1⟩ true 50000 73 365 = none ∧ verdiente ⟨1995, 1, 1⟩ false 50000 73 365 = some 10000 ∧ verdiente ⟨1994, 12, 31⟩ false 50000 73 365 = none ∧
    vertragsstrafe true true .beimKunden = true ∧ vertragsstrafe true true .gesetzlicheKuendigung = false ∧
    vertragsstrafe true true .beimVersicherer = false ∧ vertragsstrafe true false .beimKunden = false ∧
    vertragsstrafe false true .beimKunden = false := by decide

/-- **Niemand ist schuld:** Der Versicherer kann mehr Prämie verlangen oder, wenn er das Risiko gar nicht versichert, kündigen, aber nur einen Monat lang (15. November 2026 ist ein Sonntag). -/
theorem versvg_praemie_anpassung :
    let a := fun l v g => anpassung l v ⟨2026, 10, 15⟩ g
    a .schuldlos true ⟨2026, 11, 16⟩ = .hoeherePraemie ∧ a .schuldlos true ⟨2026, 11, 17⟩ = .nichts ∧
    a .unbekannt false ⟨2026, 11, 2⟩ = .kuendigung ∧ a .leichtFahrlaessigOhneGenaueFrage true ⟨2026, 11, 2⟩ = .offen ∧
    a .leichtFahrlaessigOhneGenaueFrage true ⟨2026, 11, 17⟩ = .nichts ∧ a .ruecktrittMoeglich true ⟨2026, 11, 2⟩ = .nichts ∧
    anpassung .unbekannt true ⟨2027, 2, 26⟩ ⟨2027, 3, 30⟩ = .offen := by
  decide +kernel

/-- **Fällt der Grund für den Zuschlag weg oder war er ein Irrtum,** kann der Kunde für die Zukunft weniger verlangen. -/
theorem versvg_praemie_herabsetzung :
    herabsetzung true true false = true ∧ herabsetzung true false true = true ∧ herabsetzung true false false = false ∧
    herabsetzung false true false = false := by decide

/-- **Gebühren:** eine Mahnung ja, das Einheben der Prämie nein, der Erlagschein in Verträgen ab November 2009 nein, in älteren seit 2013. -/
theorem versvg_praemie_gebuehr :
    gebuehr ⟨2020, 1, 1⟩ ⟨2026, 1, 1⟩ .mehraufwand = some .ja ∧ gebuehr ⟨2020, 1, 1⟩ ⟨2026, 1, 1⟩ .allgemein = some .nein ∧
    gebuehr ⟨2020, 1, 1⟩ ⟨2026, 1, 1⟩ .zahlungsart = some .nein ∧ gebuehr ⟨2009, 11, 1⟩ ⟨2009, 11, 1⟩ .zahlungsart = some .nein ∧
    gebuehr ⟨2009, 10, 31⟩ ⟨2009, 10, 31⟩ .zahlungsart = some .offen ∧ gebuehr ⟨2009, 10, 31⟩ ⟨2012, 12, 31⟩ .zahlungsart = some .offen ∧
    gebuehr ⟨2009, 10, 31⟩ ⟨2013, 1, 1⟩ .zahlungsart = some .nein ∧ gebuehr ⟨1995, 1, 1⟩ ⟨2026, 1, 1⟩ .mehraufwand = some .ja ∧
    gebuehr ⟨1994, 12, 31⟩ ⟨2026, 1, 1⟩ .mehraufwand = none := by decide

/-- **Klauseln, die den Kunden schlechter stellen, halten nicht,** außer wo das Gesetz die Freiheit lässt, etwa beim Transport von Gütern oder in Rahmenverträgen über viele Risiken. -/
theorem versvg_praemie_klausel :
    abweichungHaelt .schlechter false = false ∧ abweichungHaelt .mindestensGleich false = true ∧ abweichungHaelt .schlechter true = true := by
  decide

end AustrianLawLean.VersVG.Praemie

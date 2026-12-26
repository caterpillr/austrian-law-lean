import AustrianLawLean.VersVG.Kranken

/-!
# Private Krankenversicherung: höhere Prämien und Gruppenverträge (§§ 178f bis 178h, 178m VersVG)

Fassung: RIS, Versicherungsvertragsgesetz (Gesetzesnummer `10001979`), abgefragt am 26. Dezember 2026, CC BY 4.0. § 178f (`NOR12037716`), § 178g (`NOR40144621`, 2002 bis 2012 `NOR40022167`, September bis Dezember 2001 `NOR40018144`, bis August 2001 `NOR12037717`), § 178h (`NOR12037718`), § 178m (`NOR12037723`).

* **Höhere Prämie:** Der Versicherer darf sie nur aus Gründen erhöhen, die im Gesetz stehen und im Vertrag vereinbart sind, etwa ein Index oder mehr Behandlungen bei allen Versicherten dieses Tarifs. Ein höheres Alter oder eine schlechtere Gesundheit des Kunden sind keine Gründe.
* **Nie rückwirkend:** Die Erhöhung wirkt frühestens am Ersten des Monats, nachdem der Brief abgeschickt wurde.
* **Statt mehr zu zahlen** kann der Kunde verlangen, dass die Prämie bleibt und dafür die Leistung angemessen sinkt.
* **Kontrolle:** Der Versicherer muss jede Änderung bestimmten Stellen melden, etwa der Arbeiterkammer. Sie können binnen drei Monaten klagen.
* **Gruppenvertrag:** Wer aus der Gruppe ausscheidet, etwa in der Pension, kann binnen eines Monats einzeln weitermachen: ohne neue Gesundheitsprüfung und mit der Prämie nach dem Alter beim Eintritt in die Gruppe. Der Versicherer muss darauf hinweisen.

## Rechtsprechung

Abfrage wie in `VersVG.Leben`.

* **OGH RS0116376** (`ECLI:AT:OGH0002:2002:RS0116376`), **RS0130651** (`ECLI:AT:OGH0002:2015:RS0130651`): § 178f Abs 2 regelt abschließend, was für Verbraucher zulässig ist. Eine Klausel, die die Gründe des Gesetzes wiedergibt, ist bestimmt genug.
* **OGH RS0134294** (`ECLI:AT:OGH0002:2023:RS0134294`): Höhere Prämie und weniger Leistung stehen »gleichwertig gegenüber«.
* **OGH 7 Ob 210/22s** (`ECLI:AT:OGH0002:2023:0070OB00210.22S.0221.000`), **RS0134295** (`ECLI:AT:OGH0002:2023:RS0134295`): Die Änderung darf nur so groß sein, wie es der höhere Bedarf erfordert.
* **OGH RS0130652** (`ECLI:AT:OGH0002:2015:RS0130652`): Wer die gleiche Prämie und weniger Leistung wählt, dem darf der Vertrag nicht jede spätere Anpassung der Leistungen nehmen.
* **OGH RS0143677** (`ECLI:AT:OGH0002:2025:RS0143677`): Die Unterlagen zur Berechnung muss der Versicherer den Stellen nur auf Verlangen zeigen, nicht schon mit der Mitteilung.
* **OGH RS0134382** (`ECLI:AT:OGH0002:2023:RS0134382`): § 178m schützt davor, im Alter einen neuen, teuren Vertrag abschließen zu müssen.

## Befunde

* **Ohne Hinweis keine Frist** (`versvg_kranken_gruppe`): Hat der Versicherer nicht auf das Recht hingewiesen, kann man auch Jahre nach dem Ausscheiden noch einsteigen. Dass er hingewiesen hat, muss er beweisen.
* **Ein Tag kann einen Monat ausmachen** (`versvg_kranken_wirkung`): Ein Brief vom 30. September wirkt ab 1. Oktober, einer vom 1. Oktober erst ab 1. November.
* **In der Gruppe schützt niemand die Prämie** (`versvg_kranken_kontrolle`): Die Kontrolle durch die Stellen gibt es bei Gruppenverträgen nicht, und die Prämie darf auch steigen, weil die Gruppe älter wird.
* **Mit 20 ist Schluss** (`versvg_kranken_faktoren`): Vereinbart werden darf nur der Sprung von einem billigeren Tarif für Junge auf den normalen, und der höchstens mit 20 Jahren.

## Auslegung

* **Zu hohe Erhöhung:** § 178g Abs 1 nennt sie unwirksam, „insoweit“ sie dem Gesetz widerspricht. Das Modell lässt deshalb den erforderlichen Teil gelten. Das ist eine Auslegung; 7 Ob 210/22s spricht dafür.
* **Hemmung der Klagefrist:** Verlangt eine Stelle Einsicht, zählen die Tage bis zur Einsicht nicht. Das Modell hängt sie hinten an.
* **Monatsfrist in der Gruppe:** Sie ist gehemmt, solange der Hinweis fehlt. Kommt er erst nach dem Ausscheiden, läuft ab da der ganze Monat. Das Gesetz verlangt, dass man die Erklärung in der Frist „abgibt“. Ob Absenden genügt, ist damit nicht klar: Ist sie rechtzeitig abgeschickt, kommt aber zu spät an, ist es `offen`.
* **Fristende an einem freien Tag:** nächster Werktag. Für die Klagefrist nimmt das Modell dasselbe an.

## Zeitlicher Bereich

Seit 1. September 1994, auch für ältere Verträge, die eine Erhöhung an die Zustimmung der Aufsicht gebunden hatten (§ 191b Abs 4). Der Seniorenrat gehört seit 1. September 2001 zu den Stellen, die Arbeitsgemeinschaft für Rehabilitation seit 1. Jänner 2013. § 178m gilt voll für alle, die ab 1995 in die Gruppe kamen. Wer früher kam, bekommt weniger angerechnet oder zahlt mehr (§ 191b Abs 5 Z 2).

## Nicht modelliert

* Wie hoch der Bedarf ist: Eingabe. Dasselbe gilt für die Prämie aus dem Tarif.
* @nicht-modelliert p178h/abs1/satz2: Kopien auf Kosten der Stelle.
* @nicht-modelliert p178m/abs6: Hinweise schon beim Eintritt in die Gruppe.
* Klagen des einzelnen Kunden gegen eine Erhöhung.
* Welches Gericht zuständig ist, wenn schon eine andere Stelle klagt (§ 31a Abs 2 JN).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 178f bis 178h, 178m VersVG (private Krankenversicherung: Prämienerhöhung, Wahl der gleichen Prämie, Kontrolle durch Kammern, Fortsetzung nach der Gruppenversicherung), OGH RS0116376, RS0134295, RS0130652, RS0143677 | `versvg_kranken_faktoren`, `versvg_kranken_umfang`, `versvg_kranken_wirkung`, `versvg_kranken_kontrolle`, `versvg_kranken_klagefrist`, `versvg_kranken_gericht`, `versvg_kranken_gruppe`, `versvg_kranken_gruppe_alter`

namespace AustrianLawLean.VersVG.KrankenAnpassung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender argKalender)
open AustrianLawLean.Grundlagen.MaterielleFrist (inFrist)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.VersVG.Praemienverzug (spaeter)

/-! ## Gründe -/

/-- Warum die Prämie steigen oder die Leistung sinken soll. -/
inductive Grund where
  /-- Ein Index, den der Vertrag nennt. -/
  | index
  /-- Höhere Lebenserwartung. -/
  | lebenserwartung
  /-- Mehr oder teurere Behandlungen bei allen, die in diesem Tarif versichert sind. -/
  | inanspruchnahme
  /-- Die gesetzliche Krankenversicherung ersetzt im Verhältnis weniger. -/
  | sozialversicherung
  /-- Neue Entgelte der Krankenhäuser und anderer Einrichtungen. -/
  | entgelte
  /-- Änderung im Gesundheitswesen oder seiner Gesetze. -/
  | gesundheitswesen
  /-- Der Kunde ist älter geworden. -/
  | alter
  /-- Es geht ihm gesundheitlich schlechter. -/
  | gesundheit
  /-- Der Versicherer hat von Anfang an zu wenig für das Alter zurückgelegt. -/
  | rueckstellung
  /-- Die Gruppe ist im Schnitt älter, lebt länger oder braucht mehr Behandlungen. -/
  | gruppe
  deriving DecidableEq, Repr

/-- **§ 178f Abs 1, 2, § 178m Abs 5:** Darf der Vertrag diesen Grund für eine einseitige Änderung vorsehen?

* @key p178f/abs1/satz1
* @key p178f/abs2/satz1
* @key p178f/abs2/z1-6
* @key p178f/abs2/s1/satz1
* @key p178m/abs5/satz2 -/
def grundErlaubt (gruppenvertrag : Bool) : Grund → Bool
  | .index | .lebenserwartung | .inanspruchnahme | .sozialversicherung | .entgelte | .gesundheitswesen => true
  | .alter | .gesundheit | .rueckstellung => false
  | .gruppe => gruppenvertrag

/-- **§ 178f Abs 2 Schlussteil Satz 2:** Darf der Vertrag eine billigere Prämie für Junge ab diesem Alter auf die normale anheben?

* @key p178f/abs2/s1/satz2 -/
def jugendtarifEndet (alter : Nat) : Bool := decide (alter ≤ 20)

/-! ## Umfang und Beginn -/

/-- **§ 178g Abs 1 („insoweit“) mit OGH 7 Ob 210/22s, Auslegung:** Um wie viel darf die Prämie höchstens steigen? `erforderlich`: was der höhere Bedarf verlangt. Gilt nicht für eine Erhöhung nach einem Index, dort zählt der Index. -/
def erhoehung (erklaert erforderlich : Nat) : Nat := min erklaert erforderlich

/-- **§ 178f Abs 3:** Muss der Versicherer anbieten, den Vertrag mit höchstens gleicher Prämie und angemessen geänderter Leistung fortzusetzen? `verlangt`: Der Kunde will das.

* @key p178f/abs3/satz1 -/
def mussAnbieten (praemieErhoeht verlangt : Bool) : Bool := praemieErhoeht && verlangt

/-- Der Monatserste nach diesem Tag. -/
def naechsterErster (d : Datum) : Datum := if d.monat = 12 then ⟨d.jahr + 1, 1, 1⟩ else ⟨d.jahr, d.monat + 1, 1⟩

/-- **§ 178f Abs 4:** Ab wann wirkt die Änderung? `genannt`: Tag, den der Versicherer nennt.

* @key p178f/abs4/satz1 -/
def wirktAb (abgesandt genannt : Datum) : Datum := spaeter (naechsterErster abgesandt) genannt

/-! ## Kontrolle -/

/-- Wer von Änderungen erfahren muss und klagen kann. -/
inductive Stelle where
  /-- Kammern, Gewerkschaftsbund, Finanzprokuratur und Verein für Konsumenteninformation. -/
  | seitBeginn
  /-- Österreichischer Seniorenrat. -/
  | seniorenrat
  /-- Österreichische Arbeitsgemeinschaft für Rehabilitation. -/
  | rehabilitation
  /-- Der einzelne Kunde. -/
  | kunde
  deriving DecidableEq, Repr

/-- **§ 178g Abs 1 Satz 1, 2, § 178h Abs 1, § 178m Abs 5:** Muss der Versicherer dieser Stelle die Änderung mitteilen, und kann sie Einsicht in die Berechnung und Unterlassung verlangen? Vor September 1994: kein Ergebnis.

* @key p178g/abs1/satz1
* @key p178g/abs1/satz2
* @key p178h/abs1/satz1
* @key p178m/abs5/satz1 -/
def kontrolliert (tag : Datum) (gruppenvertrag : Bool) (s : Stelle) : Option Bool :=
  if Datum.lt tag ⟨1994, 9, 1⟩ then none
  else some (!gruppenvertrag && match s with
    | .seitBeginn => true
    | .seniorenrat => Datum.le ⟨2001, 9, 1⟩ tag
    | .rehabilitation => Datum.le ⟨2013, 1, 1⟩ tag
    | .kunde => false)

/-- Verlangt eine Stelle Einsicht in die Berechnung. -/
inductive Einsicht where
  /-- Nicht verlangt. -/
  | nicht
  /-- Verlangt, aber noch nicht gewährt. -/
  | ausstaendig (verlangt : Datum)
  /-- Verlangt und gewährt. -/
  | gewaehrt (verlangt am : Datum)
  deriving DecidableEq, Repr

/-- **§ 178g Abs 1 Satz 3, § 178h Abs 2:** Klagt die Stelle rechtzeitig? `verstaendigt`: Tag, an dem sie die Mitteilung bekam; `verlaengert`: Tag, bis zu dem beide die Frist verlängert haben. Ein Verlangen nach dem Ablauf hilft nicht mehr. Mitteilungen vor 2000: kein Ergebnis, weil das Modell die Tage davor nicht zählt.

* @key p178g/abs1/satz3
* @key p178h/abs2/satz1 -/
def klageRechtzeitig (verstaendigt klage : Datum) (e : Einsicht) (verlaengert : Option Datum) (k : Fristkalender := argKalender) : Option Wertung :=
  let ende := verstaendigt.plusMonate 3
  let mit := match e with
    | .nicht => inFrist k ende klage
    | .ausstaendig v => (inFrist k ende klage).oder (inFrist k ende v)
    | .gewaehrt v g => (inFrist k ende klage).oder ((inFrist k ende v).und (inFrist k (ende.plusTage (g.toTag - v.toTag)) klage))
  if Datum.lt verstaendigt ⟨2000, 1, 1⟩ then none else some (mit.oder (verlaengert.elim .nein fun b => Wertung.ofBool (Datum.le klage b)))

/-- Welches Gericht zuständig ist. -/
inductive Gericht where
  /-- Handelsgericht Wien. -/
  | handelsgerichtWien
  /-- Nach Wahl jedes Landesgericht für Handelssachen, in dessen Sprengel ein betroffener Kunde wohnt. -/
  | wahlgericht
  deriving DecidableEq, Repr

/-- **§ 178g Abs 2:** Wo ist zu klagen? `ausland`: Der Versicherer hat seinen Sitz im Ausland; `kundeInWien`: Ein betroffener Kunde wohnt im Sprengel des Handelsgerichts Wien.

* @key p178g/abs2/satz1
* @key p178g/abs2/satz2 -/
def gericht (ausland kundeInWien : Bool) : Gericht := if ausland && !kundeInWien then .wahlgericht else .handelsgerichtWien

/-- **§ 178g Abs 3:** Streitwert in Cent, höchstens 75.000 Euro. Vor 2002 (eine Million Schilling): kein Ergebnis.

* @key p178g/abs3/satz1 -/
def streitwert (klage : Datum) (wert : Nat) : Option Nat := if Datum.lt klage ⟨2002, 1, 1⟩ then none else some (min wert 7500000)

/-! ## Gruppenverträge -/

/-- Jemand scheidet aus der Gruppe aus, oder der Gruppenvertrag endet. -/
structure Ausscheiden where
  /-- Tag des Ausscheidens oder des Endes. -/
  tag : Datum
  /-- Tag, an dem der Versicherer nachweislich auf das Recht zur Fortsetzung hingewiesen hat. `none`: gar nicht. -/
  hinweis : Option Datum
  /-- Beim Eintritt in die Gruppe hätte der Versicherer ihn auch einzeln genommen. -/
  versicherbar : Bool
  /-- Der Versicherer hat ihn wegen einer Vertragsverletzung außerordentlich gekündigt. -/
  vertragsverletzung : Bool
  /-- Tag, an dem er seine Erklärung abgeschickt hat. -/
  abgesandt : Datum
  /-- Tag, an dem sie beim Versicherer ankam. -/
  zugegangen : Datum
  deriving DecidableEq, Repr

/-- **§ 178m Abs 1, 2, 4:** Kann er einzeln weitermachen, ohne Wartezeit und Gesundheitsprüfung?

* @key p178m/abs1/satz1
* @key p178m/abs1/satz2
* @key p178m/abs2/satz1
* @key p178m/abs2/satz2
* @key p178m/abs4/satz1 -/
def weiterEinzeln (a : Ausscheiden) (k : Fristkalender := argKalender) : Wertung :=
  if !a.versicherbar || a.vertragsverletzung then .nein
  else a.hinweis.elim .ja fun h =>
    let ende := (spaeter a.tag h).plusMonate 1
    (inFrist k ende a.zugegangen).oder ((inFrist k ende a.abgesandt).und .offen)

/-- **§ 178m Abs 3, § 191b Abs 5:** Welches Alter zählt für die neue Prämie? `damals`: Alter beim Eintritt in die Gruppe. Eintritt vor 1995 ohne Zahlung der höheren Prämie (`voll`): kein Ergebnis, dann zählt nur ein Teil der Zeit.

* @key p178m/abs3/satz1 -/
def alterFuerPraemie (eintritt : Datum) (damals : Nat) (voll : Bool) : Option Nat := if Datum.lt eintritt ⟨1995, 1, 1⟩ && !voll then none else some damals

/-! ## Sätze -/

/-- **Erlaubte Gründe** stehen im Gesetz. Alter und Krankheit des Kunden gehören nicht dazu. In Gruppen darf auch eine ältere Gruppe die Prämie heben. -/
theorem versvg_kranken_faktoren :
    ([Grund.index, .lebenserwartung, .inanspruchnahme, .sozialversicherung, .entgelte, .gesundheitswesen].all (grundErlaubt false)) = true ∧
    grundErlaubt false .alter = false ∧ grundErlaubt false .gesundheit = false ∧ grundErlaubt false .rueckstellung = false ∧ grundErlaubt true .alter = false ∧
    grundErlaubt false .gruppe = false ∧ grundErlaubt true .gruppe = true ∧ jugendtarifEndet 20 = true ∧ jugendtarifEndet 21 = false := by decide

/-- **Nicht mehr als nötig:** Erklärt der Versicherer 25 Euro mehr, erfordert der Bedarf aber nur 18, gelten 18. Wer die alte Prämie behalten will, muss ein Angebot mit weniger Leistung bekommen. -/
theorem versvg_kranken_umfang :
    erhoehung 2500 1800 = 1800 ∧ erhoehung 1500 1800 = 1500 ∧ mussAnbieten true true = true ∧ mussAnbieten true false = false ∧ mussAnbieten false true = false := by decide

/-- **Nie rückwirkend:** Brief vom 6. Oktober 2026, Erhöhung ab 1. November. Ein späterer Tag, den der Versicherer nennt, gilt. -/
theorem versvg_kranken_wirkung :
    wirktAb ⟨2026, 10, 6⟩ ⟨2026, 9, 1⟩ = ⟨2026, 11, 1⟩ ∧ wirktAb ⟨2026, 9, 30⟩ ⟨2026, 9, 1⟩ = ⟨2026, 10, 1⟩ ∧ wirktAb ⟨2026, 10, 1⟩ ⟨2026, 10, 1⟩ = ⟨2026, 11, 1⟩ ∧
    wirktAb ⟨2026, 12, 9⟩ ⟨2026, 12, 9⟩ = ⟨2027, 1, 1⟩ ∧ wirktAb ⟨2026, 10, 6⟩ ⟨2027, 1, 1⟩ = ⟨2027, 1, 1⟩ := by decide

/-- **Wer kontrolliert:** die Kammern und einige andere, nicht der einzelne Kunde auf diesem Weg. Bei Gruppenverträgen niemand. -/
theorem versvg_kranken_kontrolle :
    let t : Datum := ⟨2026, 10, 6⟩
    kontrolliert t false .seitBeginn = some true ∧ kontrolliert t true .seitBeginn = some false ∧ kontrolliert t false .kunde = some false ∧
    kontrolliert ⟨2001, 9, 1⟩ false .seniorenrat = some true ∧ kontrolliert ⟨2001, 8, 31⟩ false .seniorenrat = some false ∧
    kontrolliert ⟨2013, 1, 1⟩ false .rehabilitation = some true ∧ kontrolliert ⟨2012, 12, 31⟩ false .rehabilitation = some false ∧
    kontrolliert ⟨1994, 9, 1⟩ false .seitBeginn = some true ∧ kontrolliert ⟨1994, 8, 31⟩ false .seitBeginn = none := by decide

/-- **Klage binnen drei Monaten:** Mitteilung am 6. Oktober 2026, Klage bis 7. Jänner 2027, weil der 6. ein Feiertag ist. Dauert die Einsicht 20 Tage, verlängert sich die Frist so lange. -/
theorem versvg_kranken_klagefrist :
    let v : Datum := ⟨2026, 10, 6⟩
    klageRechtzeitig v ⟨2027, 1, 7⟩ .nicht none = some .ja ∧ klageRechtzeitig v ⟨2027, 1, 8⟩ .nicht none = some .nein ∧ klageRechtzeitig v ⟨2027, 1, 20⟩ .nicht (some ⟨2027, 1, 20⟩) = some .ja ∧
    klageRechtzeitig v ⟨2027, 1, 21⟩ .nicht (some ⟨2027, 1, 20⟩) = some .nein ∧ klageRechtzeitig v ⟨2027, 3, 2⟩ (.ausstaendig ⟨2026, 11, 3⟩) none = some .ja ∧ klageRechtzeitig v ⟨2027, 3, 2⟩ (.ausstaendig ⟨2027, 1, 12⟩) none = some .nein ∧
    klageRechtzeitig v ⟨2027, 1, 26⟩ (.gewaehrt ⟨2026, 11, 3⟩ ⟨2026, 11, 23⟩) none = some .ja ∧ klageRechtzeitig v ⟨2027, 1, 27⟩ (.gewaehrt ⟨2026, 11, 3⟩ ⟨2026, 11, 23⟩) none = some .nein ∧
    klageRechtzeitig v ⟨2027, 1, 14⟩ (.gewaehrt ⟨2027, 1, 12⟩ ⟨2027, 1, 26⟩) none = some .nein ∧
    klageRechtzeitig ⟨2000, 1, 1⟩ ⟨2000, 3, 7⟩ .nicht none = some .ja ∧ klageRechtzeitig ⟨1999, 12, 31⟩ ⟨2000, 3, 7⟩ .nicht none = none := by decide +kernel

/-- **Gericht und Streitwert:** Handelsgericht Wien, Streitwert höchstens 75.000 Euro. Bei einem Versicherer im Ausland ohne Kunden in Wien kann auch anderswo geklagt werden. -/
theorem versvg_kranken_gericht :
    gericht false false = .handelsgerichtWien ∧ gericht true true = .handelsgerichtWien ∧ gericht true false = .wahlgericht ∧
    streitwert ⟨2026, 11, 3⟩ 9000000 = some 7500000 ∧ streitwert ⟨2026, 11, 3⟩ 500000 = some 500000 ∧ streitwert ⟨2002, 1, 1⟩ 500000 = some 500000 ∧ streitwert ⟨2001, 12, 31⟩ 500000 = none := by decide

/-- **Pension am 1. September 2026, Hinweis am 6. Oktober:** Fortsetzung bis 6. November. An diesem Tag abgeschickt, aber später angekommen: offen. Ohne Hinweis auch viel später. Nicht nach einer Kündigung wegen einer Vertragsverletzung. -/
theorem versvg_kranken_gruppe :
    let a : Ausscheiden := ⟨⟨2026, 9, 1⟩, some ⟨2026, 10, 6⟩, true, false, ⟨2026, 11, 6⟩, ⟨2026, 11, 6⟩⟩
    weiterEinzeln a = .ja ∧ weiterEinzeln { a with zugegangen := ⟨2026, 11, 7⟩ } = .offen ∧ weiterEinzeln { a with abgesandt := ⟨2026, 11, 7⟩, zugegangen := ⟨2026, 11, 7⟩ } = .nein ∧ weiterEinzeln { a with hinweis := some ⟨2026, 8, 4⟩ } = .nein ∧
    weiterEinzeln { a with hinweis := some ⟨2026, 8, 4⟩, abgesandt := ⟨2026, 10, 1⟩, zugegangen := ⟨2026, 10, 1⟩ } = .ja ∧ weiterEinzeln { a with hinweis := none, abgesandt := ⟨2029, 5, 8⟩, zugegangen := ⟨2029, 5, 8⟩ } = .ja ∧
    weiterEinzeln { a with versicherbar := false } = .nein ∧ weiterEinzeln { a with vertragsverletzung := true } = .nein := by decide +kernel

/-- **Mit 30 in die Gruppe, mit 65 heraus:** Die neue Prämie richtet sich nach dem Alter 30. Wer vor 1995 eintrat, muss dafür mehr zahlen. -/
theorem versvg_kranken_gruppe_alter :
    alterFuerPraemie ⟨1995, 1, 1⟩ 30 false = some 30 ∧ alterFuerPraemie ⟨1994, 12, 31⟩ 30 false = none ∧ alterFuerPraemie ⟨1994, 12, 31⟩ 30 true = some 30 := by decide

end AustrianLawLean.VersVG.KrankenAnpassung

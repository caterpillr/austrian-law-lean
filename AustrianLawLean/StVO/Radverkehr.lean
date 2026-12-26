import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Radfahren, E-Scooter und Moped: Verhalten (§§ 65, 66, 68, 68a, 69 StVO)

Fassung: RIS, Straßenverkehrsordnung 1960 (Gesetzesnummer `10011336`), geltende Fassung am 26. Dezember 2026. § 66 (`NOR40276976`) in Kraft ab 24. April 2026; § 65 (`NOR40276988`), § 68 (`NOR40276989`) und § 68a (`NOR40276991`) in Kraft ab 1. Mai 2026;
§ 69 (`NOR40245687`) in Kraft ab 1. Oktober 2022.

* **Radweg:** Mit dem gewöhnlichen Rad ist die Radfahranlage zu benützen, wenn man dort in die gewünschte Richtung fahren darf. Mit Anhänger, Lastenrad oder beim Rennradtraining darf man, muss aber nicht. Zeigt ein Zeichen das an, ist der Radweg freigestellt.
* **Gehsteig:** Der Länge nach darf man weder mit dem Rad noch mit dem E-Scooter darauf fahren.
* **Nebeneinander fahren** dürfen zwei Radfahrer etwa am Radweg, in der Fahrradstraße, Wohnstraße und Begegnungszone, bei höchstens 30 km/h oft auch auf der Fahrbahn. Neben einem Kind unter 12 darf man fahren, wenn man mindestens 16 ist.
* **Radfahrerüberfahrt ohne Ampel:** Wenn Kraftfahrzeuge in der Nähe fahren, höchstens mit 10 km/h heranfahren und nicht überraschend unmittelbar vor ein Fahrzeug fahren.
* **Telefonieren** nur mit Freisprecheinrichtung, nicht freihändig fahren, sich nicht ziehen lassen.
* **E-Scooter:** Es gelten die Regeln für Radfahrer. Zu zweit fahren, ein Anhänger und Taschen am Lenker sind verboten. Man muss unter 0,5 Promille haben.
* **Moped:** nur auf der Fahrbahn, nie nebeneinander.

## Rechtsprechung

Gesucht in der Judikatur (Justiz, Vwgh, Vfgh) nach „StVO §65“, „StVO §66“, „StVO §68“, „StVO §69“ und nach ihren Absätzen; gelesen wurden je Gericht die meistzitierten und die neuesten Rechtssätze. Zu § 68a, der seit 1. Mai 2026 gilt, gab es keinen. Zum fehlenden Helm wurde auch in den Entscheidungstexten gesucht („E-Bike“, „Helm“, „Mitverschulden“).

* **OGH RS0075444** (`ECLI:AT:OGH0002:1959:RS0075444`): Die Pflicht zur Benützung des Radwegs setzt voraus, dass er in einem Zustand ist, »der eine gefahrlose Benützung gewährleistet«. Laut Beisatz zu 2 Ob 34/93 kommt es auch auf die Art des Rades an; nach 2 Ob 121/14d genügt es nicht, dass Entgegenkommende stärker blenden.
* **OGH RS0131243** (`ECLI:AT:OGH0002:2017:RS0131243`): Den Radfahrstreifen für den Radverkehr gegen die Einbahn muss nicht benützen, wer in Fahrtrichtung der Einbahn fährt.
* **OGH RS0131416** (`ECLI:AT:OGH0002:2017:RS0131416`): Die 10 km/h gelten sinngemäß auch, wenn man auf einer Radfahranlage zu einer Kreuzung kommt, die man nach deren Ende überqueren muss. Laut Beisatz zu 2 Ob 224/19h gilt das nicht, wenn man auf der Fahrbahn kommt.
* **OGH 2 Ob 15/25g** (`ECLI:AT:OGH0002:2025:0020OB00015.25G.0325.000`): »Jedenfalls ab dem Jahr 2023 ist das Nichttragen eines Fahrradhelms beim E-Bike-Fahren als Sorglosigkeit in eigenen Angelegenheiten« zu werten. Gekürzt wird nur das Schmerzengeld, und nur für vermeidbare
  Verletzungen. Die Entscheidung fasst auch 2 Ob 99/14v (sportliches Radfahren: Mitverschulden) und 2 Ob 8/20w (gewöhnliches Radfahren: keines) zusammen.
* **OGH RS0027587** (`ECLI:AT:OGH0002:1972:RS0027587`): § 68 schützt auch die Radfahrer selbst.
* **OGH 8 Ob 76/74** (Dokumentnummer `JJR_19740514_OGH0002_0080OB00076_7400000_001`): Wer am Schutzweg auf das Rad steigt, ist ab da Radfahrer und nicht mehr Fußgänger.
* **OGH 8 Ob 61/87** (Dokumentnummern `JJR_19880412_OGH0002_0080OB00061_8700000_001` und `JJR_19880412_OGH0002_0080OB00061_8700000_002`), zu einer älteren Fassung: Die Regeln über das Mitführen von Personen sind ein Schutzgesetz. Der Lenker muss entkräften, dass der Unfall von der verbotenen Mitnahme kommt.
* **VwGH 2012/02/0159** (Dokumentnummer `JWR_2012020159_20141010X03`): Für Mitfahrer über acht Jahren verweist § 65 Abs 3 auf die Fahrradverordnung, die nähere Anforderungen an das Rad stellt.
* **VwGH Ra 2022/02/0163** (`ECLI:AT:VWGH:2024:RA2022020163.L03`): Zwei Personen können gemeinsam Lenker eines E-Scooters sein, wenn sie beim Lenken aktiv zusammenwirken; nur die Hände am Lenker zu haben genügt nicht.
* **VwGH Ra 2022/02/0043** (`ECLI:AT:VWGH:2022:RA2022020043.L06`), zu § 88b, dem Vorgänger des § 68a: Auf dem E-Scooter gelten auch die Alkohol- und Drogenregeln für Radfahrer.

## Befunde

* **Am achten Geburtstag fehlt die Regel** (`stvo_rad_mitnahme`): Einen Kindersitz braucht, wer noch nicht acht ist; ein besonders gebautes Rad, wer mehr als acht Jahre alt ist. Für den Geburtstag selbst sagt das Gesetz nichts.
* **Lastenrad bis 100 cm darf, breiter nicht** (`radfahranlage_beispiele`): Mit einem Lastenrad von 101 cm Breite ist der Radweg verboten, mit 100 cm erlaubt.
* **Ein Rad mit 1,71 m Nabenabstand** muss nicht auf den Radweg. Ob es darf, sagt das Gesetz nicht.
* **Langsam nur, wenn Kraftfahrzeuge fahren** (`ueberfahrt_beispiele`): Sind keine in unmittelbarer Nähe, gelten die 10 km/h an der Radfahrerüberfahrt nicht.
* **Sonnenschirm und Rucksack** (`gegenstaende_beispiele`, `roller_verbote_beispiele`): Am Rad kommt es darauf an, ob der Gegenstand behindert oder gefährdet. Am E-Scooter ist jede Tasche am Lenkgriff verboten.
* **Kind ohne Helm: Der Schutz vor Kürzung ist weg** (`helm_mitverschulden`): Bis 30. April 2026 schloss § 68 Abs 6 aus, dass ein fehlender Helm des Kindes als Mitverschulden zählt. Seit 1. Mai 2026 fehlt dieser Satz; nach den Materialien (ErläutRV 411 BlgNR 28. GP) ist
  das beabsichtigt, die Kürzung beurteilen die Gerichte.
* **E-Bike ohne Helm** (`helm_mitverschulden`): Erwachsene müssen keinen tragen. Bei einem Unfall bekommen sie dennoch weniger Schmerzengeld, wenn der Helm Verletzungen vermieden hätte. Beim gewöhnlichen Radfahren hat der OGH das für einen Unfall von 2017 abgelehnt; für heute ist es offen.
* **Strengerer Alkoholwert am E-Scooter** (`roller_alkohol_beispiele`): Schon genau 0,5 Promille sind zu viel.

## Auslegung

* **Sonstige Radfahranlagen auf Vorrangstraßen, Schienenstraßen und gegen die Einbahn:** Ob die Ausnahme des § 68 Abs 2 Satz 3 auch für sie gilt oder nur für die Fahrbahn, lässt der Satzbau offen. Ergebnis `offen`.
* **„Es sei denn“ in § 68 Abs 3a** bezieht das Modell auf beide Pflichten, die Geschwindigkeit und das überraschende Befahren.
* **„unmittelbar vor … und … überraschend“** versteht das Modell wie bei Fußgängern am Schutzweg: Beides muss zusammenkommen.
* **Mitverschulden ohne Helm:** Beim Kind seit 1. Mai 2026 und vor dem 1. April 2019 (Fassung nicht geprüft) `offen`. Für das gewöhnliche Radfahren Erwachsener ist das Nein des OGH nur für 2017 übernommen, sonst `offen`; er stellt auf das allgemeine Bewusstsein ab, das sich
  ändern kann. E-Biker mit 12 und 13, die seit 1. Mai 2026 einen Helm tragen müssen, und ältere Jugendliche rechnet das Modell hier nicht.
* **Helm bei Zwölf- und Dreizehnjährigen am E-Bike:** Sie müssen ihn tragen. Ob auch die Begleitperson dafür sorgen muss, ist `offen`: Abs 6 letzter Satz spricht vom „Kind“, Satz 1 von Personen unter 14, Satz 2 von Kindern unter 12.
* **0,5 Promille oder 0,25 mg/l:** Das Modell sieht darin zwei Messarten. Widersprechen sie einander, ist das Ergebnis `offen`.
* **Drei nebeneinander:** § 68 Abs 2 erlaubt das Fahren „neben einem anderen Radfahrer“. Das Modell lässt daher nur zwei zu, außer beim Training mit Rennrädern.

## Zeitlicher Bereich

* § 68a gilt seit 1. Mai 2026; vorher stand das Rollerfahren in § 88b. Die Helmpflichten unter 14 und unter 16 gelten ebenfalls erst seither. Künftige Fassungen enthält das RIS nicht.

## Nicht modelliert

* Mindestalter, Radfahrausweis und Helmpflicht nach dem Alter: `StVO.Alter`. Richtung und Tempo auf Radfahranlagen: `BesondereAnlagen`. Fahrradstraße: `Verkehrszonen`. Einbiegen und Vorrang: `Fahrordnung`, `Vorrang`.
* @nicht-modelliert p65/abs1: siehe `StVO.Alter`; Mindestalter.
* @nicht-modelliert p65/abs2: siehe `StVO.Alter`; Radfahrausweis; Bedingungen, Widerruf und Gebühr betreffen das Verfahren.
* @nicht-modelliert p65/abs3/satz1: siehe `StVO.Alter`; Alter des Lenkers, hier als Eingang mitgerechnet.
* @nicht-modelliert p66/abs2: Fahrradverordnung (Ausrüstung, Kinder im Anhänger, Ladegewicht).
* @nicht-modelliert p68/abs6/satz1-3: siehe `StVO.Alter`; Helmpflicht.
* @nicht-modelliert p68a/abs1/satz1: Verweis auf die Regeln für Radfahrer; die Funktionen dieses Moduls gelten für Rollerfahrer ebenso.
* @nicht-modelliert p68a/abs1/satz2: Verweis auf § 68 Abs 1; `mussRadfahranlage` mit einem gewöhnlichen Rad als Eingang.
* @nicht-modelliert p68a/abs1/satz3: siehe `StVO.BesondereAnlagen`; Fahrtrichtung nach § 8a.
* @nicht-modelliert p68a/abs1/satz6: Verweis auf die Pflichten gegenüber Radfahrern.
* @nicht-modelliert p68a/abs4: siehe `StVO.Alter`; Alter.
* @nicht-modelliert p68a/abs6: Verordnungsermächtigung.
* @nicht-modelliert p68a/abs7/satz1-2: siehe `StVO.Alter`; Helmpflicht.
* @nicht-modelliert p69/abs2/satz1: Verweis auf § 68 Abs 3 bis 5; `Verhalten.verboten`, `ueberfahrtRichtig`, `abstellenRichtig` und `gegenstandVerboten` gelten sinngemäß.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 65, 66, 68, 68a, 69 StVO | `radfahranlage_beispiele`, `stvo_rad_verhalten`, `nebeneinander_beispiele`, `stvo_rad_verband`, `ueberfahrt_beispiele`, `abstellen_beispiele`, `gegenstaende_beispiele`, `stvo_rad_mitnahme`, `helm_begleitung_beispiele`, `helm_mitverschulden`, `roller_verbote_beispiele`, `roller_alkohol_beispiele`, `rollerausruestung_beispiele`, `moped_beispiele`

namespace AustrianLawLean.StVO.Radverkehr

open Grundlagen (Datum)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung
open Grundlagen.WertungSchnittstelle

/-! ## Radfahranlage und Gehsteig (§ 68 Abs 1 und 1a) -/

/-- Womit man fährt. -/
inductive Rad where
  /-- Einspuriges Fahrrad ohne Anhänger, mit dem Abstand der Radnaben. -/
  | einspurig (nabenabstandCm : Nat)
  /-- Trainingsfahrt mit einem Rennfahrrad. -/
  | rennradTraining
  /-- Fahrrad mit Anhänger. -/
  | mitAnhaenger (anhaengerBreiteCm : Nat)
  /-- Mehrspuriges Fahrrad, etwa ein breites Lastenrad. -/
  | mehrspurig (breiteCm : Nat)
  deriving DecidableEq, Repr

/-- § 68 Abs 1 Satz 1, Abs 1a: Muss man die Radfahranlage benützen? `richtungErlaubt`: Man darf sie nach § 8a in die beabsichtigte Richtung befahren. `gefahrlos`: Sie ist so beschaffen, dass man sie gefahrlos benützen kann (OGH RS0075444). `freigestellt`:
    Die Behörde hat die Benützung nur erlaubt (Zeichen nach § 53 Abs 1 Z 27 bis 29).
    * @key p68/abs1/satz1
    * @key p68/abs1a -/
def mussRadfahranlage (r : Rad) (richtungErlaubt gefahrlos : Wertung) (freigestellt : Bool) : Wertung :=
  match r with
  | .einspurig n => und (ofBool (decide (n ≤ 170) && !freigestellt)) (und richtungErlaubt gefahrlos)
  | .rennradTraining | .mitAnhaenger _ | .mehrspurig _ => nein

/-- § 68 Abs 1 Satz 1 und 2: Darf man sie benützen? Anhänger und mehrspurige Räder bis 100 cm Breite; breitere gehören auf die Fahrbahn. Für einspurige Räder mit größerem Nabenabstand sagt das Gesetz nichts.
    * @key p68/abs1/satz2 -/
def darfRadfahranlage (r : Rad) (richtungErlaubt : Wertung) : Wertung :=
  und richtungErlaubt (match r with
    | .einspurig n => if n ≤ 170 then ja else offen
    | .rennradTraining => ja
    | .mitAnhaenger b | .mehrspurig b => ofBool (decide (b ≤ 100)))

/-- Befund: Mit dem Stadtrad muss man auf den Radweg, mit Anhänger oder beim Training darf man nur. Über 100 cm Breite ist er verboten. -/
theorem radfahranlage_beispiele :
    mussRadfahranlage (.einspurig 110) ja ja false = ja ∧ mussRadfahranlage (.einspurig 170) ja ja false = ja ∧ mussRadfahranlage (.einspurig 171) ja ja false = nein ∧
    mussRadfahranlage (.einspurig 110) ja ja true = nein ∧ mussRadfahranlage (.einspurig 110) nein ja false = nein ∧ mussRadfahranlage (.einspurig 110) ja nein false = nein ∧
    mussRadfahranlage .rennradTraining ja ja false = nein ∧ mussRadfahranlage (.mitAnhaenger 80) ja ja false = nein ∧ mussRadfahranlage (.mehrspurig 80) ja ja false = nein ∧
    darfRadfahranlage (.einspurig 170) ja = ja ∧ darfRadfahranlage (.einspurig 171) ja = offen ∧ darfRadfahranlage .rennradTraining ja = ja ∧
    darfRadfahranlage (.mitAnhaenger 100) ja = ja ∧ darfRadfahranlage (.mitAnhaenger 101) ja = nein ∧ darfRadfahranlage (.mehrspurig 100) ja = ja ∧ darfRadfahranlage (.mehrspurig 101) ja = nein ∧
    darfRadfahranlage (.mehrspurig 80) nein = nein := by
  decide

/-! ## Verbotenes Verhalten (§ 68 Abs 1 und 3) -/

/-- Was jemand beim Radfahren tut. -/
inductive Verhalten where
  /-- Der Länge nach auf einem Gehsteig oder Gehweg fahren. -/
  | gehsteigDerLaengeNach
  /-- Auf einem Geh- und Radweg Fußgänger gefährden. -/
  | fussgaengerGefaehrden
  | freihaendig
  /-- Während der Fahrt die Füße von den Pedalen nehmen. -/
  | fuesseWeg
  /-- Sich an ein anderes Fahrzeug anhängen, um sich ziehen zu lassen. -/
  | ziehenLassen
  /-- Das Rad anders gebrauchen, als es dem Verkehr entspricht, etwa Wettfahren; ob das zutrifft. -/
  | nichtVerkehrsgemaess (trifftZu : Wertung)
  /-- Ein anderes Fahrzeug oder Kleinfahrzeug mitführen. -/
  | anderesFahrzeugMitfuehren
  | telefonieren (freisprecheinrichtung : Bool)
  deriving DecidableEq, Repr

/-- § 68 Abs 1 Satz 3 und 4, Abs 3: Ist das verboten? Für Rollerfahrer (§ 68a Abs 1) gilt dasselbe, für Mopeds Abs 3 sinngemäß. `nein` heißt nur, dass diese Sätze es nicht verbieten.
    * @key p68/abs1/satz3
    * @key p68/abs1/satz4
    * @key p68/abs3/satz1
    * @key p68/abs3/lita
    * @key p68/abs3/litb
    * @key p68/abs3/litc
    * @key p68/abs3/litd
    * @key p68/abs3/lite
    * @key p68a/abs1/satz4 -/
def Verhalten.verboten : Verhalten → Wertung
  | .gehsteigDerLaengeNach | .fussgaengerGefaehrden | .freihaendig | .fuesseWeg | .ziehenLassen | .anderesFahrzeugMitfuehren => ja
  | .nichtVerkehrsgemaess w => w
  | .telefonieren frei => ofBool (!frei)

/-- Befund: Telefonieren ist nur mit Freisprecheinrichtung erlaubt, freihändig fahren nie. -/
theorem stvo_rad_verhalten :
    Verhalten.verboten .gehsteigDerLaengeNach = ja ∧ Verhalten.verboten .fussgaengerGefaehrden = ja ∧ Verhalten.verboten .freihaendig = ja ∧ Verhalten.verboten .fuesseWeg = ja ∧
    Verhalten.verboten .ziehenLassen = ja ∧ Verhalten.verboten .anderesFahrzeugMitfuehren = ja ∧ Verhalten.verboten (.nichtVerkehrsgemaess ja) = ja ∧ Verhalten.verboten (.nichtVerkehrsgemaess offen) = offen ∧
    Verhalten.verboten (.telefonieren false) = ja ∧ Verhalten.verboten (.telefonieren true) = nein := by
  decide

/-! ## Nebeneinander fahren (§ 68 Abs 2) -/

/-- Wo gefahren wird. -/
inductive Ort where
  | radweg
  | fahrradstrasse
  | wohnstrasse
  | begegnungszone
  /-- `radErlaubt`: Die Fußgängerzone darf mit Fahrrädern befahren werden. -/
  | fussgaengerzone (radErlaubt : Bool)
  /-- Andere Radfahranlage, etwa ein Radfahrstreifen oder ein Geh- und Radweg. -/
  | sonstigeRadfahranlage
  /-- Fahrbahn, auf der Radfahren erlaubt ist, mit der erlaubten Höchstgeschwindigkeit. -/
  | fahrbahn (hoechstKmh : Nat)
  deriving DecidableEq, Repr

/-- Umstände beim Nebeneinanderfahren. -/
structure Lage where
  ort : Ort
  schienenstrasse : Bool
  vorrangstrasse : Bool
  /-- Gegen die Fahrtrichtung einer Einbahnstraße. -/
  gegenEinbahn : Bool
  /-- Mit einem einspurigen Fahrrad. -/
  einspurig : Bool
  /-- Niemand wird gefährdet, das Verkehrsaufkommen lässt es zu, und niemand wird am Überholen gehindert. -/
  stoertNiemanden : Wertung
  deriving DecidableEq, Repr

/-- § 68 Abs 2 Satz 1 bis 3: Darf man dort neben einem anderen Radfahrer fahren? Bei sonstigen Radfahranlagen auf Schienen- und Vorrangstraßen oder gegen die Einbahn ist es `offen` (siehe Auslegung).
    * @key p68/abs2/satz1
    * @key p68/abs2/satz2
    * @key p68/abs2/satz3 -/
def Lage.nebeneinander (l : Lage) : Wertung :=
  let ausgenommen := l.schienenstrasse || l.vorrangstrasse || l.gegenEinbahn
  match l.ort with
  | .radweg | .fahrradstrasse | .wohnstrasse | .begegnungszone => ja
  | .fussgaengerzone radErlaubt => ofBool radErlaubt
  | .sonstigeRadfahranlage => und (und (ofBool l.einspurig) l.stoertNiemanden) (if ausgenommen then offen else ja)
  | .fahrbahn kmh => und (ofBool (l.einspurig && decide (kmh ≤ 30) && !ausgenommen)) l.stoertNiemanden

/-- § 68 Abs 2 Satz 4: Darf die Begleitperson neben dem Kind fahren? Kind unter 12, Begleitung mindestens 16, nicht auf einer Schienenstraße.
    * @key p68/abs2/satz4 -/
def nebenKind (kindAlter begleitungAlter : Nat) (schienenstrasse : Bool) : Bool := decide (kindAlter < 12) && decide (16 ≤ begleitungAlter) && !schienenstrasse

/-- § 68 Abs 2 Satz 1 bis 5: Fährt die Gruppe zulässig nebeneinander? Beim Training mit Rennrädern überall und auch zu mehrt, sonst zu zweit. Immer nur am äußerst rechten Fahrstreifen und ohne Linienbusse zu behindern.
    * @key p68/abs2/satz5 -/
def nebeneinanderRichtig (l : Lage) (training : Bool) (anzahl : Nat) (mitKind : Bool) (aeusserstRechts : Bool) (behindertLinienbus : Wertung) : Wertung :=
  und (oder (ofBool training) (und (ofBool (decide (anzahl ≤ 2))) (oder (ofBool mitKind) l.nebeneinander))) (und (ofBool aeusserstRechts) (nicht behindertLinienbus))

/-- Beispiel: Tempo-30-Straße, gewöhnliches Rad, niemand wird gestört. -/
def tempo30 : Lage := ⟨.fahrbahn 30, false, false, false, true, ja⟩

/-- Befund: In der Tempo-30-Straße dürfen zwei nebeneinander fahren, bei 31 km/h, auf der Vorrangstraße oder zu dritt nicht. Neben dem elfjährigen Kind darf man auch auf der Vorrangstraße fahren. -/
theorem nebeneinander_beispiele :
    tempo30.nebeneinander = ja ∧ { tempo30 with ort := .fahrbahn 31 }.nebeneinander = nein ∧ { tempo30 with vorrangstrasse := true }.nebeneinander = nein ∧
    { tempo30 with schienenstrasse := true }.nebeneinander = nein ∧ { tempo30 with gegenEinbahn := true }.nebeneinander = nein ∧ { tempo30 with einspurig := false }.nebeneinander = nein ∧
    { tempo30 with stoertNiemanden := nein }.nebeneinander = nein ∧ { tempo30 with stoertNiemanden := offen }.nebeneinander = offen ∧
    { tempo30 with ort := .radweg, stoertNiemanden := nein }.nebeneinander = ja ∧ { tempo30 with ort := .fahrradstrasse, vorrangstrasse := true }.nebeneinander = ja ∧
    { tempo30 with ort := .wohnstrasse, einspurig := false }.nebeneinander = ja ∧ { tempo30 with ort := .begegnungszone, schienenstrasse := true }.nebeneinander = ja ∧
    { tempo30 with ort := .fussgaengerzone true }.nebeneinander = ja ∧ { tempo30 with ort := .fussgaengerzone false }.nebeneinander = nein ∧
    { tempo30 with ort := .sonstigeRadfahranlage }.nebeneinander = ja ∧ { tempo30 with ort := .sonstigeRadfahranlage, vorrangstrasse := true }.nebeneinander = offen ∧
    { tempo30 with ort := .sonstigeRadfahranlage, schienenstrasse := true }.nebeneinander = offen ∧ { tempo30 with ort := .sonstigeRadfahranlage, gegenEinbahn := true }.nebeneinander = offen ∧
    { tempo30 with ort := .sonstigeRadfahranlage, einspurig := false }.nebeneinander = nein ∧ { tempo30 with ort := .sonstigeRadfahranlage, stoertNiemanden := nein }.nebeneinander = nein ∧
    nebenKind 11 16 false = true ∧ nebenKind 12 16 false = false ∧ nebenKind 11 15 false = false ∧ nebenKind 11 16 true = false ∧
    nebeneinanderRichtig tempo30 false 2 false true nein = ja ∧ nebeneinanderRichtig tempo30 false 3 false true nein = nein ∧ nebeneinanderRichtig tempo30 true 3 false true nein = ja ∧
    nebeneinanderRichtig { tempo30 with vorrangstrasse := true } false 2 true true nein = ja ∧ nebeneinanderRichtig { tempo30 with vorrangstrasse := true } false 2 false true nein = nein ∧
    nebeneinanderRichtig tempo30 false 2 false false nein = nein ∧ nebeneinanderRichtig tempo30 false 2 false true ja = nein ∧ nebeneinanderRichtig tempo30 false 3 true true nein = nein := by
  decide

/-- § 68 Abs 2 Satz 6: Müssen andere Fahrzeuge die Gruppe im Verband über die Kreuzung lassen?
    * @key p68/abs2/satz6 -/
def verbandQuerenLassen (personen : Nat) : Bool := decide (10 ≤ personen)

/-- Was die Gruppe beim Queren im Verband beachten muss. -/
structure Verband where
  /-- Beim Einfahren die Vorrangregeln für Radfahrer beachtet. -/
  vorrangBeachtet : Bool
  /-- Der Vorderste zeigt im Kreuzungsbereich das Ende der Gruppe mit Handzeichen an. -/
  handzeichen : Bool
  /-- Dafür abzusteigen war erforderlich. -/
  absteigenErforderlich : Wertung
  abgestiegen : Bool
  /-- Der Erste und der Letzte tragen eine reflektierende Warnweste. -/
  warnwestenErsterUndLetzter : Bool
  deriving DecidableEq, Repr

/-- § 68 Abs 2 Satz 7 und 8: Hat die Gruppe ihre Pflichten erfüllt?
    * @key p68/abs2/satz7
    * @key p68/abs2/satz8 -/
def Verband.richtig (v : Verband) : Wertung :=
  und (ofBool (v.vorrangBeachtet && v.handzeichen && v.warnwestenErsterUndLetzter)) (oder (nicht v.absteigenErforderlich) (ofBool v.abgestiegen))

/-- Befund: Ab zehn Personen darf die Gruppe geschlossen queren, wenn Vorrang, Handzeichen und Warnwesten stimmen. -/
theorem stvo_rad_verband :
    verbandQuerenLassen 10 = true ∧ verbandQuerenLassen 9 = false ∧
    Verband.richtig ⟨true, true, nein, false, true⟩ = ja ∧ Verband.richtig ⟨false, true, nein, false, true⟩ = nein ∧ Verband.richtig ⟨true, false, nein, false, true⟩ = nein ∧
    Verband.richtig ⟨true, true, nein, false, false⟩ = nein ∧ Verband.richtig ⟨true, true, ja, false, true⟩ = nein ∧ Verband.richtig ⟨true, true, ja, true, true⟩ = ja ∧
    Verband.richtig ⟨true, true, offen, false, true⟩ = offen := by
  decide

/-! ## Radfahrerüberfahrt (§ 68 Abs 3a) -/

/-- Worauf man zufährt. -/
inductive Annaeherung where
  /-- Radfahrerüberfahrt ohne Ampel und ohne Verkehrsposten. -/
  | ueberfahrt
  /-- Auf einer Radfahranlage zu einer Kreuzung oder Fahrbahn, die man nach deren Ende überqueren muss (OGH RS0131416). -/
  | endeDerRadfahranlage
  /-- Radfahrerüberfahrt mit Ampel oder Verkehrsposten. -/
  | geregelteUeberfahrt
  /-- Auf der Fahrbahn zu einer Kreuzung. -/
  | aufDerFahrbahn
  deriving DecidableEq, Repr

/-- § 68 Abs 3a: Ist die Annäherung richtig? Höchstens 10 km/h und nicht unmittelbar vor einem Fahrzeug überraschend einfahren, außer in unmittelbarer Nähe fahren keine Kraftfahrzeuge. `none`: Die Regel gilt hier nicht; es bleibt bei den allgemeinen
    Tempo- und Vorrangregeln.
    * @key p68/abs3a -/
def ueberfahrtRichtig (a : Annaeherung) (kmh : Nat) (unmittelbarVorFahrzeug ueberraschend kfzInDerNaehe : Wertung) : Option Wertung :=
  match a with
  | .ueberfahrt | .endeDerRadfahranlage => some (oder (nicht kfzInDerNaehe) (und (ofBool (decide (kmh ≤ 10))) (nicht (und unmittelbarVorFahrzeug ueberraschend))))
  | .geregelteUeberfahrt | .aufDerFahrbahn => none

/-- Befund: Mit Autos in der Nähe sind 11 km/h zu schnell. Fahren dort keine, gilt das Limit nicht. -/
theorem ueberfahrt_beispiele :
    ueberfahrtRichtig .ueberfahrt 10 nein nein ja = some ja ∧ ueberfahrtRichtig .ueberfahrt 11 nein nein ja = some nein ∧ ueberfahrtRichtig .ueberfahrt 25 nein nein nein = some ja ∧
    ueberfahrtRichtig .ueberfahrt 10 ja ja ja = some nein ∧ ueberfahrtRichtig .ueberfahrt 10 ja nein ja = some ja ∧ ueberfahrtRichtig .ueberfahrt 11 nein nein offen = some offen ∧
    ueberfahrtRichtig .endeDerRadfahranlage 11 nein nein ja = some nein ∧ ueberfahrtRichtig .geregelteUeberfahrt 25 nein nein ja = none ∧ ueberfahrtRichtig .aufDerFahrbahn 25 nein nein ja = none := by
  decide

/-! ## Abstellen und Gegenstände (§ 68 Abs 4 und 5) -/

/-- Wo das Rad abgestellt ist. -/
inductive Abstellort where
  | gehsteig (breiteCm : Nat) (haltestelle fahrradstaender : Bool)
  /-- Anderswo auf der Straße. Ob man dort überhaupt parken darf, regeln §§ 23, 24. -/
  | anderswo
  deriving DecidableEq, Repr

/-- § 68 Abs 4: Ist das Rad richtig abgestellt? Es darf nicht umfallen und den Verkehr nicht behindern. Auf dem Gehsteig nur, wenn er breiter als 2,5 m ist, im Haltestellenbereich nur bei Fahrradständern, und platzsparend, ohne Fußgänger zu behindern oder
    Sachen zu beschädigen.
    * @key p68/abs4/satz1
    * @key p68/abs4/satz2
    * @key p68/abs4/satz3 -/
def abstellenRichtig (o : Abstellort) (standsicherUndBehindertNicht platzsparendUndSchonend : Wertung) : Wertung :=
  und standsicherUndBehindertNicht (match o with
    | .gehsteig b haltestelle staender => und (ofBool (decide (250 < b) && (!haltestelle || staender))) platzsparendUndSchonend
    | .anderswo => ja)

/-- Befund: Auf einem Gehsteig von genau 2,5 m darf das Rad nicht stehen. -/
theorem abstellen_beispiele :
    abstellenRichtig (.gehsteig 251 false false) ja ja = ja ∧ abstellenRichtig (.gehsteig 250 false false) ja ja = nein ∧ abstellenRichtig (.gehsteig 400 true false) ja ja = nein ∧
    abstellenRichtig (.gehsteig 400 true true) ja ja = ja ∧ abstellenRichtig (.gehsteig 400 false false) ja nein = nein ∧ abstellenRichtig (.gehsteig 400 false false) nein ja = nein ∧
    abstellenRichtig .anderswo ja nein = ja ∧ abstellenRichtig .anderswo nein ja = nein := by
  decide

/-- § 68 Abs 5: Ist es verboten, den Gegenstand am Rad mitzuführen? Er hindert am Anzeigen, beeinträchtigt Sicht oder Bewegungsfreiheit oder kann jemanden gefährden oder etwas beschädigen.
    * @key p68/abs5 -/
def gegenstandVerboten (hindertAnzeigen sichtOderBewegung gefaehrlich : Wertung) : Wertung := oder hindertAnzeigen (oder sichtOderBewegung gefaehrlich)

/-- Befund: Ein Gegenstand ist nicht für sich verboten; einer der drei Gründe genügt. -/
theorem gegenstaende_beispiele :
    gegenstandVerboten nein nein nein = nein ∧ gegenstandVerboten ja nein nein = ja ∧ gegenstandVerboten nein ja nein = ja ∧ gegenstandVerboten nein nein ja = ja ∧ gegenstandVerboten nein offen nein = offen := by
  decide

/-! ## Mitfahrer, Größe des Rades, Helm der Kinder (§ 65 Abs 3, § 66 Abs 1, § 68 Abs 6, § 68a Abs 7) -/

/-- § 65 Abs 3: Darf der Lenker die Person auf dem Rad mitnehmen? Er muss 16 sein. Wer noch nicht acht ist, braucht einen passenden Kindersitz; für Ältere braucht es ein Rad, das für mehrere Personen gebaut ist (nähere Anforderungen in der Fahrradverordnung).
    `achterGeburtstag`: Der Mitfahrer wird heute acht; dafür fehlt eine Regel, und das Ergebnis ist `offen`, wenn nicht beides vorliegt.
    * @key p65/abs3/satz2
    * @key p65/abs3/satz3 -/
def mitnahmeErlaubt (lenkerAlter mitfahrerAlter : Nat) (achterGeburtstag kindersitz radFuerMehrere : Bool) : Wertung :=
  und (ofBool (decide (16 ≤ lenkerAlter)))
    (if mitfahrerAlter < 8 then ofBool kindersitz
     else if mitfahrerAlter = 8 && achterGeburtstag then (if kindersitz && radFuerMehrere then ja else offen)
     else ofBool radFuerMehrere)

/-- Befund: Mit sieben braucht das Kind einen Kindersitz, mit neun ein Rad für mehrere Personen. Am achten Geburtstag selbst fehlt eine Regel. Wer 15 ist, darf niemanden mitnehmen. -/
theorem stvo_rad_mitnahme :
    mitnahmeErlaubt 16 7 false true false = ja ∧ mitnahmeErlaubt 16 7 false false true = nein ∧ mitnahmeErlaubt 16 8 true true false = offen ∧ mitnahmeErlaubt 16 8 true false true = offen ∧
    mitnahmeErlaubt 16 8 true true true = ja ∧ mitnahmeErlaubt 16 8 false true false = nein ∧ mitnahmeErlaubt 16 8 false false true = ja ∧ mitnahmeErlaubt 16 9 false true false = nein ∧
    mitnahmeErlaubt 16 9 true false true = ja ∧ mitnahmeErlaubt 15 7 false true true = nein ∧ mitnahmeErlaubt 16 7 true false false = nein := by
  decide

/-- § 66 Abs 1: Sind Rad, Anhänger und Kindersitz in Ordnung? Das Rad passt in der Größe, und alles ist in dem Zustand, den die Produktsicherheitsbestimmungen verlangen.
    * @key p66/abs1/satz1
    * @key p66/abs1/satz2 -/
def radInOrdnung (groessePasst zustandEntspricht : Wertung) : Wertung := und groessePasst zustandEntspricht

/-- Wobei jemand auf ein Kind achtet. -/
inductive Begleitung where
  /-- Beim Radfahren beaufsichtigen; `eBike`: Das Kind fährt ein Elektrofahrrad. -/
  | radfahren (eBike : Bool)
  /-- Auf dem Fahrrad oder im Fahrradanhänger mitnehmen. -/
  | mitnehmen
  /-- Beim Fahren mit dem E-Scooter beaufsichtigen. -/
  | rollerfahren
  deriving DecidableEq, Repr

/-- § 68 Abs 6 Satz 4, § 68a Abs 7 Satz 3: Muss die Begleitperson dafür sorgen, dass das Kind den Helm trägt? Unter 12 ja. Am E-Bike mit 12 oder 13 ist es `offen` (siehe Auslegung). `unmoeglich`: Das Kind kann wegen seiner körperlichen Beschaffenheit
    keinen Helm tragen.
    * @key p68/abs6/satz4
    * @key p68a/abs7/satz3 -/
def fuerHelmSorgen (b : Begleitung) (kindAlter : Nat) (unmoeglich : Bool) : Wertung :=
  if unmoeglich then nein else if kindAlter < 12 then ja else if b == .radfahren true && kindAlter < 14 then offen else nein

/-- Befund: Die Pflicht der Begleitperson endet am E-Scooter mit 12, obwohl das Kind dort bis 16 einen Helm tragen muss. -/
theorem helm_begleitung_beispiele :
    fuerHelmSorgen (.radfahren false) 11 false = ja ∧ fuerHelmSorgen (.radfahren false) 12 false = nein ∧ fuerHelmSorgen (.radfahren true) 12 false = offen ∧ fuerHelmSorgen (.radfahren true) 13 false = offen ∧
    fuerHelmSorgen (.radfahren true) 14 false = nein ∧ fuerHelmSorgen .mitnehmen 11 false = ja ∧ fuerHelmSorgen .mitnehmen 12 false = nein ∧ fuerHelmSorgen .rollerfahren 11 false = ja ∧
    fuerHelmSorgen .rollerfahren 12 false = nein ∧ fuerHelmSorgen .rollerfahren 11 true = nein ∧
    radInOrdnung ja ja = ja ∧ radInOrdnung nein ja = nein ∧ radInOrdnung ja nein = nein := by
  decide

/-- Wer ohne Helm am Kopf verletzt wurde. -/
inductive OhneHelm where
  /-- Kind unter 12, für das die Helmpflicht gilt. -/
  | kind
  | erwachsenerEBike
  /-- Sportlich ambitioniert, etwa mit dem Rennrad im Training. -/
  | erwachsenerSportlich
  | erwachsenerGewoehnlich
  deriving DecidableEq, Repr

/-- § 68 Abs 6, § 1304 ABGB: Trägt der Verletzte ein Mitverschulden, weil er keinen Helm trug? Beim Kind schloss § 68 Abs 6 das bis 30. April 2026 aus (geprüft ab 1. April 2019); seither entscheiden die Gerichte. Erwachsene müssen keinen Helm tragen; der OGH
    bejaht ein Mitverschulden trotzdem am E-Bike (jedenfalls ab 2023) und beim sportlichen Fahren (Unfall 2008). Beim gewöhnlichen Fahren verneinte er es für einen Unfall von 2017. Es kommt auf das allgemeine Bewusstsein zur Unfallzeit an; andere Zeiten bleiben daher `offen`. -/
def helmMitverschulden (o : OhneHelm) (unfalltag : Datum) : Wertung :=
  match o with
  | .kind => if (⟨2019, 4, 1⟩ : Datum).le unfalltag && unfalltag.le ⟨2026, 4, 30⟩ then nein else offen
  | .erwachsenerEBike => if (⟨2023, 1, 1⟩ : Datum).le unfalltag then ja else offen
  | .erwachsenerSportlich => if (⟨2008, 1, 1⟩ : Datum).le unfalltag then ja else offen
  | .erwachsenerGewoehnlich => if unfalltag.jahr = 2017 then nein else offen

/-- OGH 2 Ob 15/25g: Wie viel Schmerzengeld bleibt? `gesamt` ist das Schmerzengeld nach Abzug eines allfälligen Mitverschuldens am Unfall selbst; erst danach folgt dieser Schritt. Gekürzt wird nur der Teil für Folgen, die der Helm vermieden hätte (`vermeidbar`), um den Anteil des Mitverschuldens in Prozent. Alle Beträge in Cent; Bruchteile eines Cents bleiben beim Verletzten.
    Anderer Schadenersatz wird wegen des Helms nicht gekürzt. -/
def schmerzengeldOhneHelm (gesamt vermeidbar anteilProzent : Nat) : Nat := gesamt - min gesamt vermeidbar * min 100 anteilProzent / 100

/-- Befund: Am E-Bike kostet der fehlende Helm Schmerzengeld, obwohl Erwachsene keinen tragen müssen. Im Fall des OGH blieben von 15 000 Euro 14 400. Beim Kind schloss das Gesetz die Kürzung bis 30. April 2026 aus, am Tag darauf nicht mehr. -/
theorem helm_mitverschulden :
    helmMitverschulden .kind ⟨2026, 4, 30⟩ = nein ∧ helmMitverschulden .kind ⟨2026, 5, 1⟩ = offen ∧ helmMitverschulden .kind ⟨2019, 4, 1⟩ = nein ∧ helmMitverschulden .kind ⟨2019, 3, 31⟩ = offen ∧
    helmMitverschulden .erwachsenerEBike ⟨2023, 1, 1⟩ = ja ∧ helmMitverschulden .erwachsenerEBike ⟨2022, 12, 31⟩ = offen ∧ helmMitverschulden .erwachsenerSportlich ⟨2008, 1, 1⟩ = ja ∧ helmMitverschulden .erwachsenerSportlich ⟨2007, 12, 31⟩ = offen ∧
    helmMitverschulden .erwachsenerGewoehnlich ⟨2017, 1, 1⟩ = nein ∧ helmMitverschulden .erwachsenerGewoehnlich ⟨2017, 12, 31⟩ = nein ∧ helmMitverschulden .erwachsenerGewoehnlich ⟨2016, 12, 31⟩ = offen ∧ helmMitverschulden .erwachsenerGewoehnlich ⟨2018, 1, 1⟩ = offen ∧
    schmerzengeldOhneHelm 1500000 300000 20 = 1440000 ∧ schmerzengeldOhneHelm 1500000 0 20 = 1500000 ∧ schmerzengeldOhneHelm 1000 2000 50 = 500 ∧ schmerzengeldOhneHelm 1000 1000 200 = 0 ∧ schmerzengeldOhneHelm 1000 500 200 = 500 ∧ schmerzengeldOhneHelm 1000 3 50 = 999 := by
  decide

/-! ## E-Scooter (§ 68a) -/

/-- Was jemand am E-Scooter tut. Was für Radfahrer verboten ist, steht in `Verhalten`. -/
inductive Rollerverhalten where
  | zweitePerson
  /-- `imBehaeltnis`: in einem Behältnis für den Helm oder kleine Gegenstände. -/
  | gueter (imBehaeltnis : Bool)
  | anhaenger
  /-- Tasche oder Rucksack auf einem Lenkgriff. -/
  | tascheAmLenkgriff
  /-- Andere gefährden oder behindern; ob das zutrifft. -/
  | andereStoeren (trifftZu : Wertung)
  deriving DecidableEq, Repr

/-- § 68a Abs 1 Satz 5, Abs 2: Ist das am E-Scooter verboten?
    * @key p68a/abs1/satz5
    * @key p68a/abs2/satz1
    * @key p68a/abs2/satz2
    * @key p68a/abs2/satz3
    * @key p68a/abs2/satz4 -/
def Rollerverhalten.verboten : Rollerverhalten → Wertung
  | .zweitePerson | .anhaenger | .tascheAmLenkgriff => ja
  | .gueter imBehaeltnis => ofBool (!imBehaeltnis)
  | .andereStoeren w => w

/-- Befund: Auch das Kind darf am E-Scooter nicht mitfahren. Der Einkauf darf nur in ein Behältnis für kleine Gegenstände. -/
theorem roller_verbote_beispiele :
    Rollerverhalten.zweitePerson.verboten = ja ∧ Rollerverhalten.anhaenger.verboten = ja ∧ Rollerverhalten.tascheAmLenkgriff.verboten = ja ∧ (Rollerverhalten.gueter false).verboten = ja ∧
    (Rollerverhalten.gueter true).verboten = nein ∧ (Rollerverhalten.andereStoeren ja).verboten = ja ∧ (Rollerverhalten.andereStoeren nein).verboten = nein := by
  decide

/-- § 68a Abs 3: Darf man den E-Scooter mit diesem Alkoholwert lenken? Blut in Tausendstel Promille (unter 500), Atemluft in Tausendstel mg/l (unter 250); `none`: nicht gemessen. Widersprechen die Werte einander, ist es `offen`. Unabhängig davon verbietet § 5 das
    Lenken bei Beeinträchtigung (`StVO.Alkohol`).
    * @key p68a/abs3 -/
def rollerAlkoholErlaubt (blut atem : Option Nat) : Wertung :=
  match blut, atem with
  | none, none => offen
  | some b, none => ofBool (decide (b < 500))
  | none, some a => ofBool (decide (a < 250))
  | some b, some a => if b < 500 ∧ a < 250 then ja else if 500 ≤ b ∧ 250 ≤ a then nein else offen

/-- Befund: Mit 0,499 Promille darf man noch fahren, mit genau 0,5 nicht mehr. -/
theorem roller_alkohol_beispiele :
    rollerAlkoholErlaubt (some 499) none = ja ∧ rollerAlkoholErlaubt (some 500) none = nein ∧ rollerAlkoholErlaubt none (some 249) = ja ∧ rollerAlkoholErlaubt none (some 250) = nein ∧
    rollerAlkoholErlaubt none none = offen ∧ rollerAlkoholErlaubt (some 499) (some 249) = ja ∧ rollerAlkoholErlaubt (some 500) (some 250) = nein ∧ rollerAlkoholErlaubt (some 500) (some 249) = offen ∧
    rollerAlkoholErlaubt (some 499) (some 250) = offen := by
  decide

/-- Ausrüstung eines E-Scooters. -/
structure Rollerausruestung where
  bremse : Bool
  /-- Glocke oder andere Vorrichtung für akustische Warnzeichen. -/
  glocke : Bool
  rueckstrahlerVorneWeiss : Bool
  rueckstrahlerHintenRot : Bool
  rueckstrahlerSeiteGelb : Bool
  /-- Gelbe Blinker an den Enden der Lenkgriffe, nach vorne und hinten, mit der Zahl der Impulse in der Minute. -/
  blinkerImpulse : Option Nat
  /-- Heller weißer Scheinwerfer und rotes Rücklicht. -/
  licht : Bool
  deriving DecidableEq, Repr

/-- § 68a Abs 5: Ist der E-Scooter richtig ausgerüstet? Der Blinker blinkt 60- bis 120-mal in der Minute; Licht braucht es bei Dunkelheit und schlechter Sicht.
    * @key p68a/abs5/satz1
    * @key p68a/abs5/z1
    * @key p68a/abs5/z2
    * @key p68a/abs5/z3
    * @key p68a/abs5/z4
    * @key p68a/abs5/z5
    * @key p68a/abs5/z6
    * @key p68a/abs5/z7 -/
def Rollerausruestung.vollstaendig (a : Rollerausruestung) (dunkelOderSchlechteSicht : Wertung) : Wertung :=
  und (ofBool (a.bremse && a.glocke && a.rueckstrahlerVorneWeiss && a.rueckstrahlerHintenRot && a.rueckstrahlerSeiteGelb &&
      (match a.blinkerImpulse with | some n => decide (60 ≤ n) && decide (n ≤ 120) | none => false)))
    (oder (ofBool a.licht) (nicht dunkelOderSchlechteSicht))

/-- Vollständig ausgerüsteter E-Scooter ohne Licht. -/
def rollerOhneLicht : Rollerausruestung := ⟨true, true, true, true, true, some 90, false⟩

/-- Befund: Ohne Blinker ist der E-Scooter nicht richtig ausgerüstet, auch am Tag. Das Licht braucht er nur bei Dunkelheit und schlechter Sicht. -/
theorem rollerausruestung_beispiele :
    rollerOhneLicht.vollstaendig nein = ja ∧ rollerOhneLicht.vollstaendig ja = nein ∧ { rollerOhneLicht with licht := true }.vollstaendig ja = ja ∧
    { rollerOhneLicht with blinkerImpulse := none }.vollstaendig nein = nein ∧ { rollerOhneLicht with blinkerImpulse := some 60 }.vollstaendig nein = ja ∧ { rollerOhneLicht with blinkerImpulse := some 59 }.vollstaendig nein = nein ∧
    { rollerOhneLicht with blinkerImpulse := some 120 }.vollstaendig nein = ja ∧ { rollerOhneLicht with blinkerImpulse := some 121 }.vollstaendig nein = nein ∧ { rollerOhneLicht with bremse := false }.vollstaendig nein = nein ∧
    { rollerOhneLicht with glocke := false }.vollstaendig nein = nein ∧ { rollerOhneLicht with rueckstrahlerVorneWeiss := false }.vollstaendig nein = nein ∧
    { rollerOhneLicht with rueckstrahlerHintenRot := false }.vollstaendig nein = nein ∧ { rollerOhneLicht with rueckstrahlerSeiteGelb := false }.vollstaendig nein = nein := by
  decide

/-! ## Moped (§ 69) -/

/-- Was der Mopedlenker tut. Dazu gelten § 68 Abs 3 bis 5 sinngemäß. -/
inductive Mopedverhalten where
  | aufDerFahrbahn
  /-- Auf einem anderen Teil der Straße fahren, etwa auf dem Radweg. -/
  | andersWoFahren
  /-- Neben einem anderen Moped oder Fahrrad fahren. -/
  | nebeneinanderFahren
  /-- Das Moped neben einem anderen Moped oder Fahrrad schieben. -/
  | nebeneinanderSchieben
  deriving DecidableEq, Repr

/-- § 69: Ist das verboten? Die Pflicht zur Fahrbahn versteht das Modell als Verbot, mit dem Moped anderswo zu fahren.
    * @key p69/abs1
    * @key p69/abs2/satz2
    * @key p69/abs2/lita
    * @key p69/abs2/litb -/
def Mopedverhalten.verboten (m : Mopedverhalten) : Bool := m != .aufDerFahrbahn

/-- Befund: Mopeds dürfen nicht einmal nebeneinander geschoben werden. -/
theorem moped_beispiele :
    Mopedverhalten.aufDerFahrbahn.verboten = false ∧ Mopedverhalten.andersWoFahren.verboten = true ∧ Mopedverhalten.nebeneinanderFahren.verboten = true ∧ Mopedverhalten.nebeneinanderSchieben.verboten = true := by
  decide

end AustrianLawLean.StVO.Radverkehr

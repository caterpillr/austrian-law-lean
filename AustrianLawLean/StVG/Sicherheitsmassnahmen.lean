import AustrianLawLean.StVG.Geltung
import AustrianLawLean.StVG.PflichtenGefangener
import AustrianLawLean.StVG.Vollzugsgericht

/-!
# Besondere Sicherheitsmaßnahmen (§ 103 StVG)

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, StVG (Gesetzesnummer `10002135`): § 103 (`NOR40281223`, seit 1. November 2026). Früherer gelesener Stand `NOR40269738` (1. September 2025 bis 31. Oktober 2026). Vor dem 1. September 2025 gibt das Modell keine Antwort.

Zitate:
* **§ 103 StVG:**
  * § 103 Abs 1: „Gegen Strafgefangene, bei denen Fluchtgefahr, die Gefahr von Gewalttätigkeiten gegen Personen oder Sachen oder die Gefahr eines Selbstmordes oder der Selbstbeschädigung besteht oder von denen sonst eine beträchtliche Gefahr für die Sicherheit oder Ordnung ausgeht, sind die erforderlichen besonderen Sicherheitsmaßnahmen anzuordnen.“
  * § 103 Abs 2 Satz 1: „Als besondere Sicherheitsmaßnahmen, die eine zusätzliche Beschränkung der Lebensführung des Strafgefangenen mit sich bringen, kommen nur in Betracht:“
  * § 103 Abs 2 Z 1: „die häufigere Durchsuchung des Strafgefangenen, seiner Sachen und seines Haftraumes;“
  * § 103 Abs 2 Z 1a: „die Unterbringung eines Strafgefangenen, der entweder während der täglichen Arbeit oder während einer täglichen Freizeit von mindestens zwei Stunden in Gemeinschaft angehalten wird, für die verbleibende Zeit in einem Einzelhaftraum;“
  * § 103 Abs 2 Z 2: „die nächtliche Beleuchtung des Haftraumes;“
  * § 103 Abs 2 Z 3: „die Entziehung von Einrichtungs- oder Gebrauchsgegenständen oder Bekleidungsstücken, deren Mißbrauch zu befürchten ist;“
  * § 103 Abs 2 Z 4: „die Unterbringung in einer besonders gesicherten Zelle, aus der alle Gegenstände entfernt sind, mit denen der Strafgefangene Schaden anrichten kann;“
  * § 103 Abs 2 Z 5: „die Anlegung von Fesseln oder die mechanische Fixierung.“
  * § 103 Abs 3 Satz 1: „Strafgefangene, hinsichtlich derer Maßnahmen nach Abs. 2 Z 4 oder 5 angeordnet werden, sind für die Dauer der Maßnahmen grundsätzlich vom Recht auf Besuchsempfang und auf Sprach- und Videotelefonie ausgeschlossen.“
  * § 103 Abs 3 Satz 2: „Es obliegt aber dem Anstaltsleiter, im Einzelfall derartigen Verkehr mit der Außenwelt zu gewähren, soweit dadurch ein günstiger Einfluss auf den Strafgefangenen zu erwarten ist.“
  * § 103 Abs 3 Satz 3: „Strafgefangene sind unbeschadet der besonderen Überwachung durch Vollzugsbedienstete alsbald, längstens binnen 24 Stunden, von einem Arzt aufzusuchen, der insbesondere zu prüfen hat, ob eine Überstellung nach § 71 angezeigt ist.“
  * § 103 Abs 3 Satz 4: „In der Folge sind solche Strafgefangene vom Anstaltsarzt täglich aufzusuchen; versieht der Anstaltsarzt nicht täglich in der Anstalt Dienst, so sind sie an Tagen, an denen der Arzt nicht anwesend ist, von einem im Sanitätsdienst erfahrenen Strafvollzugsbediensteten aufzusuchen.“
  * § 103 Abs 3 Satz 5: „Soweit das tunlich erscheint, ist ein Psychiater, ein Psychotherapeut oder ein Psychologe beizuziehen.“
  * § 103 Abs 3 Satz 6: „Im Falle der mechanischen Fixierung (Abs. 2 Z 5 zweiter Fall) ist der Strafgefangene ständig durch einen Bediensteten persönlich zu betreuen und zu überwachen.“
  * § 103 Abs 3a Satz 1: „In der besonders gesicherten Zelle dürfen nur Strafgefangene untergebracht werden, deren Gefährlichkeit für sich selbst, andere Personen oder Sachen die Unterbringung in einem anderen Haftraum nicht gestattet.“
  * § 103 Abs 3a Satz 2: „Die besonders gesicherte Zelle muß ausreichende Luftzufuhr und genügendes Tageslicht aufweisen.“
  * § 103 Abs 3a Satz 3: „Soweit keine Bedenken bestehen, sind einem in der besonders gesicherten Zelle Untergebrachten jedenfalls eine Matratze und zur Einnahme der Mahlzeiten ein Löffel zur Verfügung zu stellen.“
  * § 103 Abs 4 Satz 1: „Fesseln dürfen einem Strafgefangenen außer bei Ausführungen und Überstellungen nur angelegt werden, wenn er Gewalttätigkeiten gegen Personen oder Sachen, Selbstverletzung, Selbstmord oder Flucht angedroht, vorbereitet oder versucht hat, die ernste Gefahr einer Wiederholung oder Ausführung besteht und andere Sicherheitsmaßnahmen den Umständen nach nicht möglich sind oder nicht ausreichen.“
  * § 103 Abs 4 Satz 2: „Die Fesseln sind an den Händen, wenn aber sonst der Zweck der Fesselung nicht erreicht werden kann, auch an den Füßen anzulegen.“
  * § 103 Abs 5: „Besondere Sicherheitsmaßnahmen sind aufrechtzuerhalten, soweit und solange dies das Ausmaß und der Fortbestand der Gefahr, die zu ihrer Anordnung geführt hat, unbedingt erfordern.“
  * § 103 Abs 6 Satz 1: „Die Anordnung besonderer Sicherheitsmaßnahmen steht dem aufsichtführenden Strafvollzugsbediensteten zu.“
  * § 103 Abs 6 Satz 2: „Dieser hat jede solche Anordnung unverzüglich dem Anstaltsleiter zu melden.“
  * § 103 Abs 6 Satz 3: „Der Anstaltsleiter hat unverzüglich über die Aufrechterhaltung der besonderen Sicherheitsmaßnahme zu entscheiden.“
  * § 103 Abs 6 Satz 4: „Die Aufrechterhaltung einer Maßnahme nach Abs. 2 Z 4 über eine Woche oder einer Maßnahme nach Abs. 2 Z 5 über 48 Stunden hinaus kann nur das Vollzugsgericht anordnen, das hierüber auf Antrag des Anstaltsleiters zu entscheiden hat (§ 16 Abs. 2 Z 4 und 5).“
  * § 103 Abs 6 Satz 5: „Ordnet das Vollzugsgericht die Aufrechterhaltung der Maßnahme an, so hat es zugleich deren zulässige Höchstdauer zu bestimmen; fallen die Gründe, die zur Anordnung einer solchen Maßnahme geführt haben, vor Ablauf dieses Zeitraumes weg, so hat der Anstaltsleiter die Maßnahme unverzüglich aufzuheben (Abs. 5).“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 23. Dezember 2026: RIS Justiz unter der Norm § 103 StVG, 0 Treffer; VwGH zu § 103, 17 Treffer (alle Rechtssätze gelesen); VfGH 1 Treffer, ohne Bezug zur Fesselung.

* § 103 Abs 4, VwGH **99/20/0105** (`ECLI:AT:VWGH:2001:1999200105.X01`, 31. Mai 2001; nur der Rechtssatz gelesen): Die Fesselung bei Ausführungen und Überstellungen ist nicht an die besonderen Voraussetzungen des § 103 Abs 4 gebunden, aber an die allgemeinen des § 103 Abs 1 und muss ‚unbedingt‘ erforderlich sein (Abs 5); die Administrativbeschwerde dagegen ist eingehend zu prüfen. Darum gibt `fesselungZulaessig` für Ausführungen ‚nichtGeregelt‘ durch Abs 4 aus.
* § 103 Abs 5, VwGH **2009/06/0207** (nur der Rechtssatz gelesen): Besondere Sicherheitsmaßnahmen müssen ‚unbedingt‘ erforderlich sein.
* § 103, VwGH **2006/06/0045** (nur der Rechtssatz gelesen): Die Gefahr ist eine Prognoseentscheidung.
* Weitere gelesene Rechtssätze (2008/06/0206, 2001/20/0462, 2007/06/0157, 2007/06/0069, 85/01/0016, 85/01/0029, 84/12/0017) betreffen Begründung, Gemeinschaft und die Kumulierung von Einzelhaft; sie sind nicht gerechnet.

## Spannungen

**Formulierungsfragen ohne erkennbare Folge:**
* § 103 Abs 6 Satz 4 nennt ‚über eine Woche‘ und ‚über 48 Stunden‘ ohne Beginn der Frist; das Modell rechnet ab der Anordnung.
* § 103 Abs 3 Satz 3 verlangt den Arztbesuch ‚längstens binnen 24 Stunden‘ ohne Beginn; das Modell rechnet ab der Anordnung.

## Befunde

* **Fesseln in der Anstalt brauchen mehr als eine Gefahr (`stvgFesselung`):** Außer bei Ausführungen und Überstellungen nur, wenn Gewalt, Selbstverletzung, Selbstmord oder Flucht angedroht, vorbereitet oder versucht wurde, die ernste Gefahr der Wiederholung oder Ausführung besteht und andere Maßnahmen nicht möglich sind oder nicht ausreichen.
* **Ab wann nur das Gericht (`stvgVerlaengerung`):** Genau eine Woche in der gesicherten Zelle und genau 48 Stunden Fesselung liegen noch beim Anstaltsleiter; eine Minute darüber beim Vollzugsgericht.
* **Verkehr mit der Außenwelt (`stvgAusschlussBesuchTelefonie`):** In der gesicherten Zelle und bei Fesselung ist der Gefangene grundsätzlich von Besuch und Telefon ausgeschlossen; seit 1. November 2026 auch von der Videotelefonie.

**Annahmen:** ‚Gefahr‘ und ‚unbedingt erforderlich‘ sind Wertungen. Die Fristen laufen ab der Anordnung (Lesart); Fristenden auf freien Tagen werden nicht verschoben (Stunden- und Wochenfrist im Vollzugsablauf, Lesart).

## Nicht modelliert

* @nicht-modelliert p103/abs2/satz1: Der Katalog ist abschließend; er steckt im Typ `Massnahme` mit dem Wert für andere Beschränkungen.
* @nicht-modelliert p103/abs3/satz5: Beiziehung von Psychiater, Psychotherapeut oder Psychologe, soweit tunlich.
* @nicht-modelliert p103/abs6/satz2: unverzügliche Meldung an den Anstaltsleiter.
* @nicht-modelliert p103/abs6/satz3: unverzügliche Entscheidung des Anstaltsleiters über die Aufrechterhaltung.
* @nicht-modelliert p103/abs6/satz5: Der Gerichtsbeschluss bestimmt die Höchstdauer; die Aufhebung bei Wegfall der Gründe folgt `aufrechtZuErhalten`.
* Beschwerderechte gegen die Maßnahme (§§ 120 bis 121a) stehen im Beschwerde-Modul.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 103 StVG (Sicherheitsmaßnahmen, Fesselung, gesicherte Zelle, Zuständigkeit) | `stvgFesselung`, `stvgVerlaengerung`, `stvgAusschlussBesuchTelefonie`, `stvgSicherheitsmassnahmenStichtage`, `stvgSicherheitsmassnahmenGrenzfaelle`

namespace AustrianLawLean.StVG.Sicherheitsmassnahmen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StVG.PflichtenGefangener (Folge)
open AustrianLawLean.StVG.Geltung (fassungAb novelle2026)

/-- Ältester gelesener Stand des § 103. -/
def standP103 : Datum := ⟨2025, 9, 1⟩

/-- Die Maßnahmen des § 103 Abs 2 und jede andere zusätzliche Beschränkung. -/
inductive Massnahme where
  | haeufigereDurchsuchung
  | einzelhaftraumFuerDieUebrigeZeit
  | naechtlicheBeleuchtung
  | entzugVonGegenstaenden
  | gesicherteZelle
  | fesseln
  | mechanischeFixierung
  | andereBeschraenkung
  deriving DecidableEq, Repr

/-- Gehört die Maßnahme zu Z 4 oder Z 5? -/
def istZ4OderZ5 : Massnahme → Bool
  | .gesicherteZelle | .fesseln | .mechanischeFixierung => true
  | _ => false

/-- § 103 Abs 1: Bei Fluchtgefahr, Gefahr von Gewalt, Selbstmord oder Selbstbeschädigung oder sonst beträchtlicher Gefahr sind die erforderlichen Maßnahmen anzuordnen.
@key p103/abs1 -/
def massnahmenAnzuordnen (tag : Datum) (fluchtgefahr gefahrVonGewalt gefahrSelbstmordOderSelbstbeschaedigung sonstBetraechtlicheGefahr : Wertung) : Option Folge :=
  (fassungAb standP103 novelle2026 tag).map fun _ =>
    Folge.wenn (Wertung.oder fluchtgefahr (Wertung.oder gefahrVonGewalt (Wertung.oder gefahrSelbstmordOderSelbstbeschaedigung sonstBetraechtlicheGefahr)))

/-- § 103 Abs 2 Z 1 bis 5: Nur die aufgezählten Maßnahmen kommen als zusätzliche Beschränkung in Betracht.
@key p103/abs2/z1
@key p103/abs2/z2
@key p103/abs2/z5 -/
def massnahmeInBetracht (tag : Datum) (m : Massnahme) : Option Folge :=
  (fassungAb standP103 novelle2026 tag).map fun _ => Folge.nurWenn (Wertung.ofBool (m != .andereBeschraenkung))

/-- § 103 Abs 2 Z 1a: Einzelhaftraum für die übrige Zeit nur, wenn der Gefangene während der Arbeit oder mindestens zwei Stunden Freizeit in Gemeinschaft ist.
@key p103/abs2/z1a -/
def einzelhaftraumZulaessig (tag : Datum) (arbeitInGemeinschaft : Bool) (freizeitInGemeinschaftMinuten : Nat) : Option Folge :=
  (fassungAb standP103 novelle2026 tag).map fun _ =>
    Folge.nurWenn (Wertung.ofBool (arbeitInGemeinschaft || decide (120 ≤ freizeitInGemeinschaftMinuten)))

/-- § 103 Abs 2 Z 3: Entziehung von Gegenständen nur, wenn ihr Missbrauch zu befürchten ist.
@key p103/abs2/z3 -/
def entzugZulaessig (tag : Datum) (missbrauchZuBefuerchten : Wertung) : Option Folge :=
  (fassungAb standP103 novelle2026 tag).map fun _ => Folge.nurWenn missbrauchZuBefuerchten

/-- § 103 Abs 2 Z 4 und Abs 3a Satz 1: In der besonders gesicherten Zelle nur, wenn die Gefährlichkeit die Unterbringung in einem anderen Haftraum nicht gestattet.
@key p103/abs2/z4
@key p103/abs3a/satz1 -/
def gesicherteZelleZulaessig (tag : Datum) (andererHaftraumWegenGefaehrlichkeitNichtMoeglich : Wertung) : Option Folge :=
  (fassungAb standP103 novelle2026 tag).map fun _ => Folge.nurWenn andererHaftraumWegenGefaehrlichkeitNichtMoeglich

/-- § 103 Abs 3a Satz 2: Die Zelle muss ausreichende Luftzufuhr und genügendes Tageslicht haben.
@key p103/abs3a/satz2 -/
def zelleGeeignet (tag : Datum) (luftzufuhr tageslicht : Wertung) : Option Folge :=
  (fassungAb standP103 novelle2026 tag).map fun _ => Folge.nurWenn (Wertung.und luftzufuhr tageslicht)

/-- § 103 Abs 3a Satz 3: Ohne Bedenken sind jedenfalls Matratze und Löffel zur Verfügung zu stellen.
@key p103/abs3a/satz3 -/
def matratzeUndLoeffel (tag : Datum) (bedenken : Wertung) : Option Folge :=
  (fassungAb standP103 novelle2026 tag).map fun _ => Folge.wenn (Wertung.nicht bedenken)

/-! ## Abs 3: Verkehr mit der Außenwelt und Arzt -/

/-- § 103 Abs 3 Satz 1: Bei Maßnahmen nach Z 4 oder 5 ist der Gefangene grundsätzlich vom Besuch und vom Telefon (seit 1. November 2026: Sprach- und Videotelefonie) ausgeschlossen.
`video` betrifft nur den Wortlaut zur Videotelefonie: Vor dem 1. November 2026 war er nicht erfasst.
@key p103/abs3/satz1 -/
def vomVerkehrAusgeschlossen (tag : Datum) (m : Massnahme) (video : Bool) : Option Folge :=
  (fassungAb standP103 novelle2026 tag).map fun f =>
    if !istZ4OderZ5 m then .nichtGeregelt
    else match f with
      | .neu => .besteht
      | .alt => if video then .nichtGeregelt else .besteht

/-- § 103 Abs 3 Satz 2: Der Anstaltsleiter darf im Einzelfall Verkehr gewähren, soweit ein günstiger Einfluss zu erwarten ist.
@key p103/abs3/satz2 -/
def verkehrGewaehrbar (tag : Datum) (anstaltsleiter : Bool) (guenstigerEinflussZuErwarten : Wertung) : Option Folge :=
  (fassungAb standP103 novelle2026 tag).map fun _ =>
    Folge.nurWenn (Wertung.und (Wertung.ofBool anstaltsleiter) guenstigerEinflussZuErwarten)

/-- § 103 Abs 3 Satz 3: Der Arzt kommt längstens binnen 24 Stunden (Minuten ab Anordnung).
@key p103/abs3/satz3 -/
def arztbesuchFristgerecht (tag : Datum) (m : Massnahme) (minutenBisZumBesuch : Nat) : Option Folge :=
  (fassungAb standP103 novelle2026 tag).map fun _ =>
    if istZ4OderZ5 m then Folge.wenn (Wertung.ofBool (decide (minutenBisZumBesuch ≤ 1440))) else .nichtGeregelt

/-- Wer in der Folge täglich nachsieht. -/
inductive Tagesbesuch where
  | anstaltsarzt
  | sanitaetserfahrenerBediensteter
  deriving DecidableEq, Repr

/-- § 103 Abs 3 Satz 4: Täglich der Anstaltsarzt; an Tagen ohne ihn ein im Sanitätsdienst erfahrener Bediensteter.
@key p103/abs3/satz4 -/
def taeglicherBesuch (tag : Datum) (anstaltsarztImDienst : Bool) : Option Tagesbesuch :=
  (fassungAb standP103 novelle2026 tag).map fun _ => if anstaltsarztImDienst then .anstaltsarzt else .sanitaetserfahrenerBediensteter

/-- § 103 Abs 3 Satz 6: Bei mechanischer Fixierung ständige persönliche Betreuung und Überwachung durch einen Bediensteten.
@key p103/abs3/satz6 -/
def staendigeBetreuung (tag : Datum) (m : Massnahme) : Option Folge :=
  (fassungAb standP103 novelle2026 tag).map fun _ => if m = .mechanischeFixierung then .besteht else .nichtGeregelt

/-! ## Abs 4: Fesseln -/

/-- Wo gefesselt werden soll. -/
inductive Fesselort where
  | ausfuehrungOderUeberstellung
  | sonst
  deriving DecidableEq, Repr

/-- § 103 Abs 4 Satz 1: In der Anstalt Fesseln nur bei angedrohter, vorbereiteter oder versuchter Gewalt, Selbstverletzung, Selbstmord oder Flucht, ernster Gefahr der Wiederholung oder Ausführung und wenn andere Maßnahmen nicht möglich sind oder nicht ausreichen.
Bei Ausführungen und Überstellungen regelt Abs 4 nichts (Abs 1 und 5 gelten weiter).
@key p103/abs4/satz1 -/
def fesselungZulaessig (tag : Datum) (ort : Fesselort) (angedrohtVorbereitetOderVersucht ernsteGefahr andereNichtMoeglich andereNichtAusreichend : Wertung) : Option Folge :=
  (fassungAb standP103 novelle2026 tag).map fun _ =>
    match ort with
    | .ausfuehrungOderUeberstellung => .nichtGeregelt
    | .sonst => Folge.nurWenn (Wertung.und angedrohtVorbereitetOderVersucht (Wertung.und ernsteGefahr (Wertung.oder andereNichtMoeglich andereNichtAusreichend)))

/-- § 103 Abs 4 Satz 2: Fesseln an den Händen; an den Füßen nur, wenn sonst der Zweck nicht erreicht werden kann.
@key p103/abs4/satz2 -/
def fussfesselZulaessig (tag : Datum) (zweckMitHandfesselErreichbar : Wertung) : Option Folge :=
  (fassungAb standP103 novelle2026 tag).map fun _ => Folge.nurWenn (Wertung.nicht zweckMitHandfesselErreichbar)

/-- § 103 Abs 5: Aufrechtzuerhalten, soweit und solange Ausmaß und Fortbestand der Gefahr das unbedingt erfordern.
@key p103/abs5 -/
def aufrechtZuErhalten (tag : Datum) (gefahrErfordertEsUnbedingt : Wertung) : Option Folge :=
  (fassungAb standP103 novelle2026 tag).map fun _ => Folge.wenn gefahrErfordertEsUnbedingt

/-! ## Abs 6: Anordnung und Gericht -/

/-- § 103 Abs 6 Satz 1: Die Anordnung steht dem aufsichtführenden Strafvollzugsbediensteten zu. Ob auch andere (etwa der Anstaltsleiter selbst) anordnen dürfen, sagt der Satz nicht.
@key p103/abs6/satz1 -/
def anordnungDurch (tag : Datum) (aufsichtfuehrenderBediensteter : Bool) : Option Folge :=
  (fassungAb standP103 novelle2026 tag).map fun _ => if aufsichtfuehrenderBediensteter then .besteht else .nichtGeregelt

/-- Wer über die Aufrechterhaltung nach der genannten Dauer anordnen darf. -/
inductive Zustaendig where
  | anstaltsleiter
  | vollzugsgericht
  deriving DecidableEq, Repr

/-- § 103 Abs 6 Satz 3 und 4: Die Aufrechterhaltung entscheidet der Anstaltsleiter; über eine Woche (Z 4) oder über 48 Stunden (Z 5) hinaus nur das Vollzugsgericht (§ 16 Abs 2 Z 4 und 5).
Die Dauer ist in Minuten ab Anordnung; die Grenzwerte selbst rechnet das Vollzugsgericht-Modul, ein angebrochener Tag oder eine angebrochene Stunde zählt als voll.
@key p103/abs6/satz4 -/
def zustaendigFuerDauer (tag : Datum) (m : Massnahme) (minutenSeitAnordnung : Nat) : Option Zustaendig :=
  (fassungAb standP103 novelle2026 tag).map fun _ =>
    match m with
    | .gesicherteZelle =>
      if AustrianLawLean.StVG.Vollzugsgericht.gerichtBeiSicherheitsmassnahmeZ4 ((minutenSeitAnordnung + 1439) / 1440) then .vollzugsgericht else .anstaltsleiter
    | .fesseln | .mechanischeFixierung =>
      if AustrianLawLean.StVG.Vollzugsgericht.gerichtBeiSicherheitsmassnahmeZ5 ((minutenSeitAnordnung + 59) / 60) then .vollzugsgericht else .anstaltsleiter
    | _ => .anstaltsleiter

/-! ## Sätze -/

/-- § 103 Abs 4: Ein fehlendes Merkmal schließt die Fesselung in der Anstalt aus; unmöglich oder unzureichend genügt als Alternative. -/
theorem stvgFesselung :
    fesselungZulaessig ⟨2026, 12, 23⟩ .sonst .ja .ja .ja .nein = some .nichtAusgeschlossen
      ∧ fesselungZulaessig ⟨2026, 12, 23⟩ .sonst .ja .ja .nein .ja = some .nichtAusgeschlossen
      ∧ fesselungZulaessig ⟨2026, 12, 23⟩ .sonst .ja .ja .nein .nein = some .ausgeschlossen
      ∧ fesselungZulaessig ⟨2026, 12, 23⟩ .sonst .nein .ja .ja .ja = some .ausgeschlossen
      ∧ fesselungZulaessig ⟨2026, 12, 23⟩ .sonst .ja .nein .ja .ja = some .ausgeschlossen
      ∧ fesselungZulaessig ⟨2026, 12, 23⟩ .ausfuehrungOderUeberstellung .nein .nein .nein .nein = some .nichtGeregelt
      ∧ fussfesselZulaessig ⟨2026, 12, 23⟩ .ja = some .ausgeschlossen ∧ fesselungZulaessig ⟨2025, 8, 31⟩ .sonst .ja .ja .ja .ja = none := by
  decide

/-- § 103 Abs 6: Beide Seiten der Grenzminute. -/
theorem stvgVerlaengerung :
    zustaendigFuerDauer ⟨2026, 12, 23⟩ .gesicherteZelle 10080 = some .anstaltsleiter
      ∧ zustaendigFuerDauer ⟨2026, 12, 23⟩ .gesicherteZelle 10081 = some .vollzugsgericht
      ∧ zustaendigFuerDauer ⟨2026, 12, 23⟩ .fesseln 2880 = some .anstaltsleiter
      ∧ zustaendigFuerDauer ⟨2026, 12, 23⟩ .fesseln 2881 = some .vollzugsgericht
      ∧ zustaendigFuerDauer ⟨2026, 12, 23⟩ .mechanischeFixierung 2881 = some .vollzugsgericht
      ∧ zustaendigFuerDauer ⟨2026, 12, 23⟩ .naechtlicheBeleuchtung 100000 = some .anstaltsleiter
      ∧ arztbesuchFristgerecht ⟨2026, 12, 23⟩ .gesicherteZelle 1440 = some .besteht
      ∧ arztbesuchFristgerecht ⟨2026, 12, 23⟩ .gesicherteZelle 1441 = some .ausgeschlossen
      ∧ arztbesuchFristgerecht ⟨2026, 12, 23⟩ .haeufigereDurchsuchung 1 = some .nichtGeregelt := by
  decide

/-- § 103 Abs 3: Ausschluss von Besuch und Telefonie; die Videotelefonie erst seit 1. November 2026. -/
theorem stvgAusschlussBesuchTelefonie :
    vomVerkehrAusgeschlossen ⟨2026, 11, 1⟩ .gesicherteZelle true = some .besteht
      ∧ vomVerkehrAusgeschlossen ⟨2026, 10, 31⟩ .gesicherteZelle true = some .nichtGeregelt
      ∧ vomVerkehrAusgeschlossen ⟨2026, 10, 31⟩ .fesseln false = some .besteht
      ∧ vomVerkehrAusgeschlossen ⟨2026, 11, 1⟩ .naechtlicheBeleuchtung false = some .nichtGeregelt
      ∧ verkehrGewaehrbar ⟨2026, 12, 23⟩ true .ja = some .nichtAusgeschlossen ∧ verkehrGewaehrbar ⟨2026, 12, 23⟩ false .ja = some .ausgeschlossen := by
  decide

/-- § 103 Abs 1, 2, 3a, 3 Satz 4 und 6, 4 bis 6. -/
theorem stvgSicherheitsmassnahmeVoraussetzungen :
    massnahmenAnzuordnen ⟨2026, 12, 23⟩ .nein .nein .nein .nein = some .ausgeschlossen
      ∧ massnahmenAnzuordnen ⟨2026, 12, 23⟩ .nein .nein .nein .ja = some .besteht
      ∧ massnahmeInBetracht ⟨2026, 12, 23⟩ .andereBeschraenkung = some .ausgeschlossen
      ∧ massnahmeInBetracht ⟨2026, 12, 23⟩ .fesseln = some .nichtAusgeschlossen
      ∧ einzelhaftraumZulaessig ⟨2026, 12, 23⟩ false 119 = some .ausgeschlossen
      ∧ einzelhaftraumZulaessig ⟨2026, 12, 23⟩ false 120 = some .nichtAusgeschlossen
      ∧ entzugZulaessig ⟨2026, 12, 23⟩ .nein = some .ausgeschlossen
      ∧ gesicherteZelleZulaessig ⟨2026, 12, 23⟩ .nein = some .ausgeschlossen
      ∧ zelleGeeignet ⟨2026, 12, 23⟩ .ja .nein = some .ausgeschlossen
      ∧ matratzeUndLoeffel ⟨2026, 12, 23⟩ .ja = some .ausgeschlossen
      ∧ taeglicherBesuch ⟨2026, 12, 23⟩ false = some .sanitaetserfahrenerBediensteter
      ∧ staendigeBetreuung ⟨2026, 12, 23⟩ .fesseln = some .nichtGeregelt
      ∧ staendigeBetreuung ⟨2026, 12, 23⟩ .mechanischeFixierung = some .besteht
      ∧ aufrechtZuErhalten ⟨2026, 12, 23⟩ .nein = some .ausgeschlossen
      ∧ anordnungDurch ⟨2026, 12, 23⟩ false = some .nichtGeregelt
      ∧ anordnungDurch ⟨2026, 12, 23⟩ true = some .besteht := by
  decide

/-- Stichtage: Am Tag vor dem ältesten gelesenen Stand gibt keine Funktion eine Antwort, am ersten Tag dieses Standes schon. -/
theorem stvgSicherheitsmassnahmenStichtage :
    (massnahmenAnzuordnen ⟨2025, 8, 31⟩ .ja .ja .ja .ja).isNone = true ∧ (massnahmenAnzuordnen ⟨2025, 9, 1⟩ .ja .ja .ja .ja).isSome = true
      ∧ (massnahmeInBetracht ⟨2025, 8, 31⟩ .haeufigereDurchsuchung).isNone = true ∧ (massnahmeInBetracht ⟨2025, 9, 1⟩ .haeufigereDurchsuchung).isSome = true
      ∧ (einzelhaftraumZulaessig ⟨2025, 8, 31⟩ true 0).isNone = true ∧ (einzelhaftraumZulaessig ⟨2025, 9, 1⟩ true 0).isSome = true
      ∧ (entzugZulaessig ⟨2025, 8, 31⟩ .ja).isNone = true ∧ (entzugZulaessig ⟨2025, 9, 1⟩ .ja).isSome = true
      ∧ (gesicherteZelleZulaessig ⟨2025, 8, 31⟩ .ja).isNone = true ∧ (gesicherteZelleZulaessig ⟨2025, 9, 1⟩ .ja).isSome = true
      ∧ (zelleGeeignet ⟨2025, 8, 31⟩ .ja .ja).isNone = true ∧ (zelleGeeignet ⟨2025, 9, 1⟩ .ja .ja).isSome = true
      ∧ (matratzeUndLoeffel ⟨2025, 8, 31⟩ .ja).isNone = true ∧ (matratzeUndLoeffel ⟨2025, 9, 1⟩ .ja).isSome = true
      ∧ (vomVerkehrAusgeschlossen ⟨2025, 8, 31⟩ .haeufigereDurchsuchung true).isNone = true ∧ (vomVerkehrAusgeschlossen ⟨2025, 9, 1⟩ .haeufigereDurchsuchung true).isSome = true
      ∧ (verkehrGewaehrbar ⟨2025, 8, 31⟩ true .ja).isNone = true ∧ (verkehrGewaehrbar ⟨2025, 9, 1⟩ true .ja).isSome = true
      ∧ (arztbesuchFristgerecht ⟨2025, 8, 31⟩ .haeufigereDurchsuchung 0).isNone = true ∧ (arztbesuchFristgerecht ⟨2025, 9, 1⟩ .haeufigereDurchsuchung 0).isSome = true
      ∧ (taeglicherBesuch ⟨2025, 8, 31⟩ true).isNone = true ∧ (taeglicherBesuch ⟨2025, 9, 1⟩ true).isSome = true
      ∧ (staendigeBetreuung ⟨2025, 8, 31⟩ .haeufigereDurchsuchung).isNone = true ∧ (staendigeBetreuung ⟨2025, 9, 1⟩ .haeufigereDurchsuchung).isSome = true
      ∧ (fesselungZulaessig ⟨2025, 8, 31⟩ .ausfuehrungOderUeberstellung .ja .ja .ja .ja).isNone = true ∧ (fesselungZulaessig ⟨2025, 9, 1⟩ .ausfuehrungOderUeberstellung .ja .ja .ja .ja).isSome = true
      ∧ (fussfesselZulaessig ⟨2025, 8, 31⟩ .ja).isNone = true ∧ (fussfesselZulaessig ⟨2025, 9, 1⟩ .ja).isSome = true
      ∧ (aufrechtZuErhalten ⟨2025, 8, 31⟩ .ja).isNone = true ∧ (aufrechtZuErhalten ⟨2025, 9, 1⟩ .ja).isSome = true
      ∧ (anordnungDurch ⟨2025, 8, 31⟩ true).isNone = true ∧ (anordnungDurch ⟨2025, 9, 1⟩ true).isSome = true
      ∧ (zustaendigFuerDauer ⟨2025, 8, 31⟩ .haeufigereDurchsuchung 0).isNone = true ∧ (zustaendigFuerDauer ⟨2025, 9, 1⟩ .haeufigereDurchsuchung 0).isSome = true := by
  decide +kernel

/-- Wer täglich besucht. -/
theorem stvgSicherheitsmassnahmenGrenzfaelle :
    taeglicherBesuch ⟨2027, 1, 1⟩ true = some .anstaltsarzt
      ∧ taeglicherBesuch ⟨2027, 1, 1⟩ false = some .sanitaetserfahrenerBediensteter := by
  decide +kernel

end AustrianLawLean.StVG.Sicherheitsmassnahmen

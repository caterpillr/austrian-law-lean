import AustrianLawLean.BDG.UrlaubVerbrauch
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.MSchG.Mutterschutz

/-!
# Bundesbeamte: Sonderurlaub, Karenzurlaub, Pflegekarenz und Frühkarenz (§§ 74 bis 75d BDG 1979)

Fassung: Gesetzesnummer `10008470`. § 74 (`NOR40030926`), § 75 (`NOR40211979`), § 75a (`NOR40145318`), § 75b (`NOR40250347`), § 75c (`NOR40159595`), § 75d (`NOR40230003`).
Die Fassungen zum 1. Jänner 2029 lauten gleich; eine Novelle vom Dezember 2026 zu diesen Paragrafen ist
nicht kundgemacht.
RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Beamten-Dienstrechtsgesetz 1979 (BDG 1979).
Personenkreis: Beamtinnen und Beamte des Bundes (nicht Vertragsbedienstete, Landes- und Gemeindebeamte, Richterinnen und Richter). § 1a wendet
§ 75 Abs 4 Z 1 lit c sinngemäß auf eingetragene Partnerinnen und Partner an.

Ergänzend gelesen ist § 1a (Fassung vom 1. Jänner 2027, `NOR40154470`).

Zitate:
* **§ 74 Abs 4 BDG:** „Die Gesamtdauer der für ein Kalenderjahr gewährten Sonderurlaube darf das Ausmaß der auf zwölf Wochen entfallenden
  regelmäßigen Dienstzeit des Beamten nicht übersteigen.“
* **§ 75 Abs 3 Satz 1 BDG:** „Ein Karenzurlaub endet spätestens mit Ablauf des Kalendermonates, in dem er gemeinsam mit früheren Karenzurlauben
  oder Freistellungen nach § 160 Abs. 2 eine Gesamtdauer von zehn Jahren erreicht.“
* **§ 75c Abs 1a BDG:** „Ein Karenzurlaub gemäß Abs. 1 Z 3 hat mindestens einen Monat und höchstens drei Monate zu dauern …“
* **§ 75d Abs 2 BDG:** „… bis zur Vollendung des dritten Lebensmonats des Kindes (der Kinder) ein Frühkarenzurlaub im Ausmaß von bis zu 31 Tagen
  zu gewähren …“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "BDG 1979 §75d" --gericht Vwgh --text` (2 Treffer, beide gelesen): zur Vorrückungshemmung durch den Frühkarenzurlaub
nach früherer Rechtslage (VwGH 2013/12/0119), heute § 75d Abs 6 (Behandlung wie VKG-Karenz); hier nicht angewandt.
Zu §§ 74 bis 75c nicht abgefragt.

## Annahmen und Lesarten

* § 75 Abs 3: Dauer in ganzen Monaten; die zehn Jahre sind 120 Monate ab Beginn, abzüglich früherer Zeiten; der Karenzurlaub endet mit Ablauf des
  Monats, in dem der letzte Tag der 120 Monate liegt.
* § 75b Abs 1: „Mehr als sechs Monate“ wird in Monaten gerechnet, frühere Zeiten der letzten zwölf Monate zählen mit.
* § 75c Abs 1 Z 1 und Abs 2 Z 3: „Bis zur Vollendung des 40. Lebensjahres“ ist der Vortag des 40. Geburtstags (Gegenlesart: der Geburtstag).
* § 75d Abs 1 und 2: Wer mit der Mutter lebt, fällt unter Abs 1 (Fenster bis zum Ende ihres Beschäftigungsverbotes). Abs 2 („Einem Beamten, der
  mit seinem Partner …“) ist nach der männlichen Form, von der Abs 1 abweicht, auf Männerpaare bezogen.
* § 75d Abs 2: „Bis zur Vollendung des dritten Lebensmonats“ ist der Vortag des Tages drei Monate nach der Geburt.
* § 75c Abs 4: Die Meldefrist von zwei Wochen ist eine Handlungsfrist gegenüber der Behörde und rückt nach § 33 Abs 2 AVG (§ 1 DVG).
  § 75c Abs 3 und § 75d Abs 4 sind Rückwärtsfristen und rücken nicht.

## Nicht modelliert

* Ob zwingende dienstliche Gründe, wichtige persönliche Gründe oder eine Härte vorliegen, ist eine Wertung.
* Besoldungsrecht (Vorrückung, Bezüge) über die ausdrücklichen Regeln hinaus (GehG).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 74 bis 75d BDG (Sonderurlaub, Karenzurlaub, Pflegekarenz, Frühkarenz) | `bdg_sonderurlaub_hoechstens_zwoelf_wochen`, `bdg_karenzurlaub_endet_nach_zehn_jahren`, `bdg_fruehkarenz_partner_bis_drei_monate`, `bdg_alter_karenzurlaub_braucht_antrag`

namespace AustrianLawLean.BDG.Karenzurlaub

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.BDG.UrlaubVerbrauch (Gewaehrung)

/-! ## Sonderurlaub (§ 74) -/

/-- Ergebnis eines Ansuchens um Sonderurlaub; `bezuegeProzent` sind die während des Urlaubs zustehenden Bezüge. -/
structure Sonderurlaub where
  ausgang : Gewaehrung
  bezuegeProzent : Nat
  deriving DecidableEq, Repr

/-- § 74: Sonderurlaub auf Ansuchen aus wichtigen persönlichen oder familiären Gründen oder besonderem Anlass; nur ohne entgegenstehende
    zwingende dienstliche Erfordernisse, in angemessener Dauer, im Kalenderjahr höchstens die auf zwölf Wochen entfallende regelmäßige
    Dienstzeit; volle Bezüge.
    @key p74/abs1 @key p74/abs2 @key p74/abs3 @key p74/abs4 -/
def sonderurlaub (ansuchen : Bool) (anlass zwingendeErfordernisse angemessen : Wertung) (bisherStunden neuStunden wochenStunden : Nat) :
    Sonderurlaub :=
  if !ansuchen || decide (12 * wochenStunden < bisherStunden + neuStunden) then ⟨.ausgeschlossen, 100⟩
  else match (anlass.und zwingendeErfordernisse.nicht).und angemessen with
    | .ja => ⟨.moeglich, 100⟩
    | .nein => ⟨.ausgeschlossen, 100⟩
    | .offen => ⟨.offen, 100⟩

/-- Befund: Mehr als die Dienstzeit von zwölf Wochen gibt es im Jahr nicht. -/
theorem bdg_sonderurlaub_hoechstens_zwoelf_wochen :
    (sonderurlaub true .ja .nein .ja 400 80 40).ausgang = .moeglich ∧ (sonderurlaub true .ja .nein .ja 401 80 40).ausgang = .ausgeschlossen := by
  decide

example : sonderurlaub true .ja .nein .ja 0 8 40 = ⟨.moeglich, 100⟩ ∧ (sonderurlaub false .ja .nein .ja 0 8 40).ausgang = .ausgeschlossen ∧
    (sonderurlaub true .nein .nein .ja 0 8 40).ausgang = .ausgeschlossen ∧ (sonderurlaub true .ja .ja .ja 0 8 40).ausgang = .ausgeschlossen ∧
    (sonderurlaub true .ja .nein .nein 0 8 40).ausgang = .ausgeschlossen ∧ (sonderurlaub true .offen .nein .ja 0 8 40).ausgang = .offen ∧
    (sonderurlaub true .ja .offen .ja 0 8 40).ausgang = .offen := by decide

/-! ## Karenzurlaub (§ 75) -/

/-- § 75 Abs 1: Karenzurlaub (unter Entfall der Bezüge) auf Antrag, sofern keine zwingenden dienstlichen Gründe entgegenstehen („kann“).
    @key p75/abs1 -/
def karenzurlaubAntrag (antrag : Bool) (zwingendeGruende : Wertung) : Gewaehrung :=
  if !antrag then .ausgeschlossen
  else match zwingendeGruende with
    | .nein => .moeglich
    | .ja => .ausgeschlossen
    | .offen => .offen

example : karenzurlaubAntrag true .nein = .moeglich ∧ karenzurlaubAntrag true .ja = .ausgeschlossen ∧
    karenzurlaubAntrag true .offen = .offen ∧ karenzurlaubAntrag false .nein = .ausgeschlossen := by decide

/-- Die Funktionen des § 75 Abs 2. -/
inductive Funktion where
  /-- Z 1: befristete Bestellung zum Mitglied eines Organs einer zwischenstaatlichen Einrichtung. -/
  | zwischenstaatlich
  /-- Z 2: Bildungsdirektorin oder Bildungsdirektor (Vertragsverhältnis). -/
  | bildungsdirektion
  /-- Z 2b: Leitung des Bereichs Pädagogischer Dienst. -/
  | paedagogischerDienst
  /-- Z 3: Generalsekretärin oder Generalsekretär nach § 7 Abs 11 BMG. -/
  | generalsekretariat
  /-- Z 4: Rektorat oder hauptamtliches Vizerektorat einer Universität. -/
  | universitaet
  /-- Z 5: Rektorat oder Vizerektorat einer Pädagogischen Hochschule. -/
  | paedagogischeHochschule
  /-- Z 6: Generaldirektion des Militärstabs der Europäischen Union. -/
  | militaerstab
  deriving DecidableEq, Repr

/-- § 75 Abs 2: Beurlaubung gegen Entfall der Bezüge für die Dauer der Funktion. `vorschlagOderEinvernehmen`: nur bei Z 1 (über Vorschlag der oder
    im Einvernehmen mit der Republik); `ernennungserfordernisErfuellt`: Z 1.12 oder 1.12a der Anlage 1, schädlich nur bei Z 2 und 2b.
    @key p75/abs2/satz1 @key p75/abs2/z1 @key p75/abs2/z2 @key p75/abs2/z2b @key p75/abs2/z3 @key p75/abs2/z4 @key p75/abs2/z5 @key p75/abs2/z6 @key p75/abs2/s1 -/
def beurlaubtKraftGesetzes (f : Funktion) (vorschlagOderEinvernehmen ernennungserfordernisErfuellt : Bool) : Bool :=
  match f with
  | .zwischenstaatlich => vorschlagOderEinvernehmen
  | .bildungsdirektion | .paedagogischerDienst => !ernennungserfordernisErfuellt
  | _ => true

example : beurlaubtKraftGesetzes .zwischenstaatlich true false = true ∧ beurlaubtKraftGesetzes .zwischenstaatlich false false = false ∧
    beurlaubtKraftGesetzes .bildungsdirektion false false = true ∧ beurlaubtKraftGesetzes .bildungsdirektion true true = false ∧
    beurlaubtKraftGesetzes .paedagogischerDienst false true = false ∧ beurlaubtKraftGesetzes .paedagogischerDienst false false = true ∧
    beurlaubtKraftGesetzes .militaerstab false true = true ∧ beurlaubtKraftGesetzes .generalsekretariat false true = true ∧
    beurlaubtKraftGesetzes .universitaet false true = true ∧ beurlaubtKraftGesetzes .paedagogischeHochschule false true = true := by decide

/-- Warum ein Karenzurlaub von der Zehnjahresgrenze ausgenommen ist (§ 75 Abs 4). -/
inductive Ausnahme where
  /-- Keine Ausnahme. -/
  | keine
  /-- Betreuung eines eigenen, Wahl- oder Pflegekindes, längstens bis zur Schulpflicht. -/
  | eigenesOderWahlKind
  /-- Betreuung eines sonstigen Kindes im Haushalt, für dessen Unterhalt überwiegend der Beamte und (oder) Ehegatte oder eingetragene Partner
      aufkommen (`ueberwiegenderUnterhalt`), längstens bis zur Schulpflicht. -/
  | sonstigesKind (ueberwiegenderUnterhalt : Bool)
  /-- Rechtsanspruch. -/
  | rechtsanspruch
  /-- Kraft Gesetzes eingetreten. -/
  | kraftGesetzes
  deriving DecidableEq, Repr

/-- § 75 Abs 4 Z 1 bis 3: Gilt die Zehnjahresgrenze nicht? `bisSchulpflicht`: der Karenzurlaub ist längstens bis zum Beginn der Schulpflicht
    gewährt (Z 1).
    @key p75/abs4/satz1 @key p75/abs4/z1/satz1 @key p75/abs4/z1/lita @key p75/abs4/z1/litb @key p75/abs4/z1/litc @key p75/abs4/z1/s1 @key p75/abs4/z2 @key p75/abs4/z3 -/
def grenzeAusgenommen (a : Ausnahme) (bisSchulpflicht : Bool) : Bool :=
  match a with
  | .keine => false
  | .eigenesOderWahlKind => bisSchulpflicht
  | .sonstigesKind u => u && bisSchulpflicht
  | .rechtsanspruch | .kraftGesetzes => true

example : grenzeAusgenommen .keine true = false ∧ grenzeAusgenommen .eigenesOderWahlKind true = true ∧
    grenzeAusgenommen .eigenesOderWahlKind false = false ∧ grenzeAusgenommen (.sonstigesKind true) true = true ∧
    grenzeAusgenommen (.sonstigesKind false) true = false ∧ grenzeAusgenommen (.sonstigesKind true) false = false ∧
    grenzeAusgenommen .rechtsanspruch false = true ∧ grenzeAusgenommen .kraftGesetzes false = true := by decide

/-- § 75 Abs 3: Spätestes Ende eines Karenzurlaubs (letzter Tag); `fruehereMonate` zählen frühere Karenzurlaube und Freistellungen nach
    § 160 Abs 2, ohne Karenzen nach MSchG oder VKG. `none`: keine Grenze wegen § 75 Abs 4.
    @key p75/abs3/satz1 @key p75/abs3/satz2 -/
def karenzurlaubHoechstEnde (beginn : Datum) (fruehereMonate : Nat) (a : Ausnahme) (bisSchulpflicht : Bool) : Option Datum :=
  if grenzeAusgenommen a bisSchulpflicht then none
  else
    let letzter := Datum.vortag (Datum.plusMonate beginn (120 - fruehereMonate))
    some ⟨letzter.jahr, letzter.monat, Datum.tageImMonat letzter.jahr letzter.monat⟩

/-- Befund: Ohne frühere Zeiten endet ein am 15. März 2027 angetretener Karenzurlaub spätestens am 31. März 2037. -/
theorem bdg_karenzurlaub_endet_nach_zehn_jahren :
    karenzurlaubHoechstEnde ⟨2027, 3, 15⟩ 0 .keine false = some ⟨2037, 3, 31⟩ ∧
    karenzurlaubHoechstEnde ⟨2027, 3, 1⟩ 0 .keine false = some ⟨2037, 2, 28⟩ ∧
    karenzurlaubHoechstEnde ⟨2027, 3, 15⟩ 60 .keine false = some ⟨2032, 3, 31⟩ ∧
    karenzurlaubHoechstEnde ⟨2027, 3, 15⟩ 0 .rechtsanspruch false = none := by decide +kernel

/-! ## Berücksichtigung der Zeit (§ 75a) -/

/-- Art des Karenzurlaubs für die Vorrückung (§ 75a Abs 2). -/
inductive Zweck where
  /-- Z 1: kraft Gesetzes, für die Dauer des Anlasses. -/
  | kraftGesetzes
  /-- Z 2 lit a: Ausbildung für die dienstliche Verwendung. -/
  | ausbildung
  /-- Z 2 lit b: Entwicklungshilfe, EU-Partnerschaftsprojekte, Dienstverhältnis zu einer anderen Gebietskörperschaft. -/
  | entwicklungOderGebietskoerperschaft
  /-- Z 2 lit c: Einrichtung der EU oder andere zwischenstaatliche Einrichtung. -/
  | europaeischeEinrichtung
  /-- Sonstiger Zweck. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- Höchstausmaß in Monaten (ohne kraft Gesetzes, dort zählt die Dauer des Anlasses). -/
def hoechstMonate : Zweck → Nat
  | .ausbildung => 36
  | .entwicklungOderGebietskoerperschaft => 60
  | .europaeischeEinrichtung => 120
  | _ => 0

/-- § 75a Abs 4: Frühere berücksichtigte Monate, die angerechnet werden: nur solche, die weder kraft Gesetzes eingetreten sind noch auf einem
    Rechtsanspruch beruhten (Paare aus Monaten und diesem Merkmal).
    @key p75a/abs4/satz1 @key p75a/abs4/satz2 -/
def angerechneteMonate (frueher : List (Nat × Bool)) : Nat := ((frueher.filter fun p => !p.2).map (·.1)).sum

/-- § 75a Abs 1 und 2: Monate, die für die Vorrückung zählen. Abs 1 („soweit bundesgesetzlich nicht anderes bestimmt“): sonst nicht.
    @key p75a/abs1 @key p75a/abs2/satz1 @key p75a/abs2/z1 @key p75a/abs2/z2/satz1 @key p75a/abs2/z2/lita @key p75a/abs2/z2/litb/satz1 @key p75a/abs2/z2/litb/litaa @key p75a/abs2/z2/litb/litbb @key p75a/abs2/z2/litb/litcc @key p75a/abs2/z2/litb/s1 @key p75a/abs2/z2/litc -/
def vorrueckungMonate (z : Zweck) (dauer anlassMonate : Nat) (frueher : List (Nat × Bool)) : Nat :=
  match z with
  | .kraftGesetzes => min dauer anlassMonate
  | .sonstiger => 0
  | z => min dauer (hoechstMonate z - angerechneteMonate frueher)

example : vorrueckungMonate .kraftGesetzes 30 24 [(200, false)] = 24 ∧ vorrueckungMonate .kraftGesetzes 12 24 [] = 12 ∧
    vorrueckungMonate .ausbildung 48 0 [] = 36 ∧ vorrueckungMonate .ausbildung 48 0 [(12, false), (10, true)] = 24 ∧
    vorrueckungMonate .entwicklungOderGebietskoerperschaft 72 0 [] = 60 ∧ vorrueckungMonate .europaeischeEinrichtung 150 0 [] = 120 ∧
    vorrueckungMonate .europaeischeEinrichtung 50 0 [(100, false)] = 20 ∧ vorrueckungMonate .sonstiger 24 0 [] = 0 := by decide

/-- § 75a Abs 3: Für die ruhegenussfähige Bundesdienstzeit dieselben Monate, nur auf Antrag.
    @key p75a/abs3 -/
def ruhegenussMonate (antrag : Bool) (z : Zweck) (dauer anlassMonate : Nat) (frueher : List (Nat × Bool)) : Nat :=
  if antrag then vorrueckungMonate z dauer anlassMonate frueher else 0

example : ruhegenussMonate true .ausbildung 48 0 [] = 36 ∧ ruhegenussMonate false .ausbildung 48 0 [] = 0 := by decide

/-- § 241a Abs 4 Satz 1: Für vor dem 1. Jänner 2013 gewährte Karenzurlaube gilt § 75a in der Fassung vom 31. Dezember 2012
    (`NOR40103585`) weiter: Fälle des Abs 2 Z 2 zählen nur auf Antrag (spätestens ein Jahr nach Antritt,
    sonst unwirksam; `antragRechtzeitig` ist Eingabe), für alle zeitabhängigen Rechte. Ab 2013 gewährte: `vorrueckungMonate`.
    Gehaltsfolgen nach § 22 GehG sind nicht modelliert. @key 10008470/p241a/abs4/satz1 -/
def vorrueckungMonateNachGewaehrung (gewaehrt : Datum) (antragRechtzeitig : Bool) (z : Zweck) (dauer anlassMonate : Nat)
    (frueher : List (Nat × Bool)) : Nat :=
  if gewaehrt.lt ⟨2013, 1, 1⟩ && !antragRechtzeitig && z != .kraftGesetzes then 0
  else vorrueckungMonate z dauer anlassMonate frueher

/-- Beidseitig am Grenztag. -/
theorem bdg_alter_karenzurlaub_braucht_antrag :
    vorrueckungMonateNachGewaehrung ⟨2012, 12, 31⟩ false .ausbildung 48 0 [] = 0 ∧
    vorrueckungMonateNachGewaehrung ⟨2012, 12, 31⟩ true .ausbildung 48 0 [] = 36 ∧
    vorrueckungMonateNachGewaehrung ⟨2013, 1, 1⟩ false .ausbildung 48 0 [] = 36 ∧
    vorrueckungMonateNachGewaehrung ⟨2012, 1, 1⟩ false .kraftGesetzes 30 24 [] = 24 := by decide +kernel

/-! ## Arbeitsplatz nach Karenz (§ 75b) -/

/-- § 75b Abs 1: Antritt eines Karenzurlaubs oder einer Karenz führt zur Abberufung vom Arbeitsplatz, wenn mit den Zeiten der letzten zwölf
    Monate mehr als sechs Monate zusammenkommen und bundesgesetzlich nichts anderes bestimmt ist.
    @key p75b/abs1/satz1 @key p75b/abs1/satz2 -/
def abberufung (monateNeu monateLetzteZwoelf : Nat) (andersBestimmt : Bool) : Bool :=
  !andersBestimmt && decide (6 < monateNeu + monateLetzteZwoelf)

example : abberufung 7 0 false = true ∧ abberufung 6 0 false = false ∧ abberufung 4 3 false = true ∧ abberufung 7 0 true = false := by decide

/-- Der Arbeitsplatz nach dem Wiederantritt (§ 75b Abs 2). -/
inductive Rueckkehr where
  /-- Z 1: der frühere Arbeitsplatz. -/
  | frueherer
  /-- Z 2: gleichwertiger Arbeitsplatz der Dienststelle. -/
  | gleichwertigDienststelle
  /-- Z 3: gleichwertiger Arbeitsplatz einer anderen Dienststelle. -/
  | gleichwertigAndere
  /-- Z 4 lit a: nicht gleichwertiger Arbeitsplatz der Dienststelle. -/
  | nichtGleichwertigDienststelle
  /-- Z 4 lit b: nicht gleichwertiger Arbeitsplatz einer anderen Dienststelle. -/
  | nichtGleichwertigAndere
  deriving DecidableEq, Repr

/-- § 75b Abs 2: Rangfolge nach Karenz nach MSchG oder VKG. Die Eingaben sagen, welche Arbeitsplätze zur Verfügung stehen.
    @key p75b/abs2/satz2 @key p75b/abs2/z1 @key p75b/abs2/z2 @key p75b/abs2/z3 @key p75b/abs2/z4/satz1 @key p75b/abs2/z4/lita @key p75b/abs2/z4/litb @key p75b/abs2/s1 -/
def rueckkehr (fruehererExistiert gleichwertigDienststelle gleichwertigAndere nichtGleichwertigDienststelle : Bool) : Rueckkehr :=
  if fruehererExistiert then .frueherer
  else if gleichwertigDienststelle then .gleichwertigDienststelle
  else if gleichwertigAndere then .gleichwertigAndere
  else if nichtGleichwertigDienststelle then .nichtGleichwertigDienststelle
  else .nichtGleichwertigAndere

example : rueckkehr true true true true = .frueherer ∧ rueckkehr false true true true = .gleichwertigDienststelle ∧
    rueckkehr false false true true = .gleichwertigAndere ∧ rueckkehr false false false true = .nichtGleichwertigDienststelle ∧
    rueckkehr false false false false = .nichtGleichwertigAndere := by decide

/-- § 75b Abs 2 Satz 1: Der Arbeitsplatz darf nach Antritt einer Karenz nach MSchG oder VKG nicht auf Dauer nachbesetzt werden.
    @key p75b/abs2/satz1 -/
def dauerNachbesetzungZulaessig (karenzMSchGVKGAngetreten : Bool) : Bool := !karenzMSchGVKGAngetreten

/-- § 75b Abs 4 und 5: Ist der Beamte wie einer zu behandeln, der die Versetzung oder Verwendungsänderung nicht selbst zu vertreten hat? Bei
    Z 4 nach Karenz (Abs 4), oder wenn nach einem nach § 75a Abs 2 berücksichtigten Karenzurlaub kein zumindest gleichwertiger Arbeitsplatz
    zugewiesen werden kann (Abs 5).
    @key p75b/abs4 @key p75b/abs5 -/
def ohneEigenesVertreten (r : Rueckkehr) (nachKarenzMSchGVKG nachBeruecksichtigtemKarenzurlaub keinGleichwertiger : Bool) : Bool :=
  (nachKarenzMSchGVKG && (r == .nichtGleichwertigDienststelle || r == .nichtGleichwertigAndere))
    || (nachBeruecksichtigtemKarenzurlaub && keinGleichwertiger)

example : dauerNachbesetzungZulaessig true = false ∧ dauerNachbesetzungZulaessig false = true ∧
    ohneEigenesVertreten .nichtGleichwertigAndere true false false = true ∧
    ohneEigenesVertreten .nichtGleichwertigDienststelle true false false = true ∧ ohneEigenesVertreten .frueherer true false false = false ∧
    ohneEigenesVertreten .nichtGleichwertigAndere false false false = false ∧ ohneEigenesVertreten .frueherer false true true = true ∧
    ohneEigenesVertreten .frueherer false true false = false ∧ ohneEigenesVertreten .frueherer false false true = false := by decide

/-! ## Pflegekarenz (§ 75c) -/

/-- Lebensabschnitt des behinderten Kindes (§ 75c Abs 2). -/
inductive Kindesalter where
  /-- Vor Beginn der Schulpflicht. -/
  | vorSchulpflicht (staendigePflege : Bool)
  /-- Während der Schulpflicht. -/
  | schulpflichtig (vomSchulbesuchBefreit staendigePflege : Bool)
  /-- Nach Vollendung der Schulpflicht und vor Vollendung des 40. Lebensjahres. -/
  | nachSchulpflicht (bettlaegerig staendigePflege : Bool)
  deriving DecidableEq, Repr

/-- § 75c Abs 2: gänzliche Beanspruchung der Arbeitskraft.
    @key p75c/abs2/satz1 @key p75c/abs2/z1 @key p75c/abs2/z2 @key p75c/abs2/z3 -/
def gaenzlicheBeanspruchung : Kindesalter → Bool
  | .vorSchulpflicht p => p
  | .schulpflichtig b p => b || p
  | .nachSchulpflicht b p => b || p

example : gaenzlicheBeanspruchung (.vorSchulpflicht true) = true ∧ gaenzlicheBeanspruchung (.vorSchulpflicht false) = false ∧
    gaenzlicheBeanspruchung (.schulpflichtig true false) = true ∧ gaenzlicheBeanspruchung (.schulpflichtig false false) = false ∧
    gaenzlicheBeanspruchung (.nachSchulpflicht true false) = true ∧ gaenzlicheBeanspruchung (.nachSchulpflicht false true) = true ∧
    gaenzlicheBeanspruchung (.nachSchulpflicht false false) = false := by decide

/-- Fall des § 75c Abs 1. -/
inductive Pflegefall where
  /-- Z 1: behindertes Kind im gemeinsamen Haushalt mit erhöhter Familienbeihilfe; `haushaltNurWegenHeilbehandlungUnterbrochen` schadet nicht. -/
  | behindertesKind (alter : Kindesalter) (erhoehteFamilienbeihilfe gemeinsamerHaushalt nurHeilbehandlungAusserhaus : Bool)
      (unter40 : Bool)
  /-- Z 2: Person nach § 78d Abs 1 mit Pflegegeld ab Stufe 3, gänzliche Beanspruchung, häusliche Umgebung. -/
  | angehoerigerStufe3 (stufe : Nat) (gaenzlich haeuslich : Bool)
  /-- Z 3: demenziell erkrankte oder minderjährige Person nach § 78d Abs 1 mit Pflegegeld ab Stufe 1. -/
  | demenzOderMinderjaehrig (stufe : Nat) (demenzOderMinderjaehrig : Bool)
  deriving DecidableEq, Repr

/-- § 75c Abs 1: Sind die Voraussetzungen erfüllt? Bei Z 2 und 3 muss die Person eine in § 78d Abs 1 genannte sein (`person78d`).
    @key p75c/abs1/satz1 @key p75c/abs1/z1 @key p75c/abs1/z2 @key p75c/abs1/z3 @key p75c/abs1/s1 -/
def pflegekarenzVoraussetzungen (person78d : Bool) : Pflegefall → Bool
  | .behindertesKind a fb hh hb u40 => gaenzlicheBeanspruchung a && fb && (hh || hb) && u40
  | .angehoerigerStufe3 s g h => person78d && decide (3 ≤ s) && g && h
  | .demenzOderMinderjaehrig s d => person78d && decide (1 ≤ s) && d

private def kind : Pflegefall := .behindertesKind (.vorSchulpflicht true) true true false true

example : pflegekarenzVoraussetzungen false kind = true ∧
    pflegekarenzVoraussetzungen true (.behindertesKind (.vorSchulpflicht false) true true false true) = false ∧
    pflegekarenzVoraussetzungen true (.behindertesKind (.vorSchulpflicht true) false true false true) = false ∧
    pflegekarenzVoraussetzungen true (.behindertesKind (.vorSchulpflicht true) true false false true) = false ∧
    pflegekarenzVoraussetzungen true (.behindertesKind (.vorSchulpflicht true) true false true true) = true ∧
    pflegekarenzVoraussetzungen true (.behindertesKind (.vorSchulpflicht true) true true false false) = false ∧
    pflegekarenzVoraussetzungen true (.angehoerigerStufe3 3 true true) = true ∧
    pflegekarenzVoraussetzungen true (.angehoerigerStufe3 2 true true) = false ∧
    pflegekarenzVoraussetzungen true (.angehoerigerStufe3 3 false true) = false ∧
    pflegekarenzVoraussetzungen true (.angehoerigerStufe3 3 true false) = false ∧
    pflegekarenzVoraussetzungen false (.angehoerigerStufe3 5 true true) = false ∧
    pflegekarenzVoraussetzungen true (.demenzOderMinderjaehrig 1 true) = true ∧
    pflegekarenzVoraussetzungen true (.demenzOderMinderjaehrig 0 true) = false ∧
    pflegekarenzVoraussetzungen true (.demenzOderMinderjaehrig 1 false) = false ∧
    pflegekarenzVoraussetzungen false (.demenzOderMinderjaehrig 1 true) = false := by decide

/-- § 75c Abs 1 und 1a: Ansuchen. Bei Z 3 ein bis drei Monate, je Angehörigen grundsätzlich einmal, ein weiteres Mal nur nach einer Erhöhung
    um mindestens eine Pflegegeldstufe. Bei Erfüllung Anspruch.
    @key p75c/abs1a/satz1 @key p75c/abs1a/satz2 -/
def pflegekarenzGewaehrung (ansuchen person78d : Bool) (fall : Pflegefall) (monate bisherige : Nat) (stufeErhoeht : Bool) : Gewaehrung :=
  if !ansuchen || !pflegekarenzVoraussetzungen person78d fall then .ausgeschlossen
  else match fall with
    | .demenzOderMinderjaehrig .. =>
        if decide (1 ≤ monate) && decide (monate ≤ 3) && (decide (bisherige = 0) || (decide (bisherige = 1) && stufeErhoeht)) then .anspruch
        else .ausgeschlossen
    | _ => .anspruch

private def dem : Pflegefall := .demenzOderMinderjaehrig 2 true

example : pflegekarenzGewaehrung true true dem 1 0 false = .anspruch ∧ pflegekarenzGewaehrung true true dem 3 0 false = .anspruch ∧
    pflegekarenzGewaehrung true true dem 4 0 false = .ausgeschlossen ∧ pflegekarenzGewaehrung true true dem 0 0 false = .ausgeschlossen ∧
    pflegekarenzGewaehrung true true dem 2 1 false = .ausgeschlossen ∧ pflegekarenzGewaehrung true true dem 2 1 true = .anspruch ∧
    pflegekarenzGewaehrung true true dem 2 2 true = .ausgeschlossen ∧ pflegekarenzGewaehrung false true dem 2 0 false = .ausgeschlossen ∧
    pflegekarenzGewaehrung true true kind 60 3 false = .anspruch := by decide

/-- § 75c Abs 3: Antrag bei mehr als drei Monaten Dauer (Z 1 oder 2) spätestens zwei Monate vor dem gewollten Beginn.
    @key p75c/abs3 -/
def antragRechtzeitig75c (z1oder2 : Bool) (monate : Nat) (antrag beginn : Datum) : Bool :=
  !(z1oder2 && decide (3 < monate)) || Datum.le (Datum.plusMonate antrag 2) beginn

example : antragRechtzeitig75c true 4 ⟨2027, 1, 1⟩ ⟨2027, 3, 1⟩ = true ∧ antragRechtzeitig75c true 4 ⟨2027, 1, 2⟩ ⟨2027, 3, 1⟩ = false ∧
    antragRechtzeitig75c true 3 ⟨2027, 2, 28⟩ ⟨2027, 3, 1⟩ = true ∧ antragRechtzeitig75c false 12 ⟨2027, 2, 28⟩ ⟨2027, 3, 1⟩ = true := by
  decide +kernel

/-- § 75c Abs 4: Ende der Meldefrist für den Wegfall einer Voraussetzung (zwei Wochen, § 33 Abs 2 AVG).
    @key p75c/abs4 -/
def wegfallMeldefrist (wegfall : Datum) : Datum := Fristende.fristendeAvg33 (Datum.plusTage wegfall 14)

example : wegfallMeldefrist ⟨2027, 3, 1⟩ = ⟨2027, 3, 15⟩ ∧ wegfallMeldefrist ⟨2027, 2, 27⟩ = ⟨2027, 3, 15⟩ := by decide +kernel

/-- § 75c Abs 5 und 6: Die Zeit gilt als ruhegenussfähig bis zum Ende des Monats, in dem eine Voraussetzung wegfiel; für sonstige Rechte zählt
    sie nicht, soweit die Besoldungsvorschriften nicht anderes bestimmen.
    @key p75c/abs5 @key p75c/abs6 -/
def ruhegenussfaehigBis (wegfall : Datum) : Datum := ⟨wegfall.jahr, wegfall.monat, Datum.tageImMonat wegfall.jahr wegfall.monat⟩

example : ruhegenussfaehigBis ⟨2027, 2, 3⟩ = ⟨2027, 2, 28⟩ ∧ ruhegenussfaehigBis ⟨2028, 2, 29⟩ = ⟨2028, 2, 29⟩ := by decide +kernel

/-- § 75c Abs 7: Vorzeitige Beendigung auf Antrag („kann“) nur, wenn der Grund weggefallen ist, die volle Dauer eine Härte wäre und keine
    wichtigen dienstlichen Interessen entgegenstehen.
    @key p75c/abs7/satz1 @key p75c/abs7/z1 @key p75c/abs7/z2 @key p75c/abs7/z3 -/
def vorzeitigBeenden (antrag grundWeggefallen : Bool) (haerte interessenEntgegen : Wertung) : Gewaehrung :=
  if !antrag || !grundWeggefallen then .ausgeschlossen
  else match haerte.und interessenEntgegen.nicht with
    | .ja => .moeglich
    | .nein => .ausgeschlossen
    | .offen => .offen

example : vorzeitigBeenden true true .ja .nein = .moeglich ∧ vorzeitigBeenden true true .nein .nein = .ausgeschlossen ∧
    vorzeitigBeenden true true .ja .ja = .ausgeschlossen ∧ vorzeitigBeenden true true .offen .nein = .offen ∧
    vorzeitigBeenden true false .ja .nein = .ausgeschlossen ∧ vorzeitigBeenden false true .ja .nein = .ausgeschlossen := by decide

/-! ## Frühkarenzurlaub (§ 75d) -/

/-- Höchstausmaß in Tagen.
    @key p75d/abs1/satz1 -/
def hoechstTage : Nat := 31

/-- § 75d Abs 1 Satz 2: Gilt für die Mutter keine der Schutzvorschriften, gelten die Fristen des § 5 Abs 1 und 2 MSchG sinngemäß
    (Wochen nach der Entbindung aus `MSchG.Mutterschutz.schutzfristNachWochen`).
    @key p75d/abs1/satz2 -/
def endeOhneSchutzvorschrift (geburt : Datum) (besonders : Bool) (verkuerzungWochen : Nat) : Datum :=
  Datum.plusTage geburt (7 * MSchG.Mutterschutz.schutzfristNachWochen besonders verkuerzungWochen)

example : endeOhneSchutzvorschrift ⟨2027, 3, 1⟩ false 0 = ⟨2027, 4, 26⟩ ∧ endeOhneSchutzvorschrift ⟨2027, 3, 1⟩ true 0 = ⟨2027, 5, 24⟩ := by
  decide +kernel

/-- § 75d Abs 1: Mutter und Partnerschaft. `beziehung`: Ehe, eingetragene Partnerschaft oder Lebensgemeinschaft mit der Mutter; `haushalt`:
    gemeinsam mit Mutter und Kind; Zeitraum von der Geburt bis längstens zum Ende des Beschäftigungsverbotes der Mutter.
    @key p75d/abs1/satz1 -/
def fruehkarenzGeburtMutter (ansuchen beziehung haushalt : Bool) (geburt verbotEnde von_ bis : Datum) (tage : Nat) : Gewaehrung :=
  if ansuchen && beziehung && haushalt && Datum.le geburt von_ && Datum.le bis verbotEnde && decide (tage ≤ hoechstTage) then .anspruch
  else .ausgeschlossen

/-- § 75d Abs 2: Beamter, der mit seinem Partner (nicht mit der Mutter; dann gilt Abs 1) in Ehe, eingetragener Partnerschaft oder
    Lebensgemeinschaft lebt (`beziehung`), eigenes Kind oder Kind des Partners; `haushalt`: gemeinsam mit Partner und Kind; bis zur Vollendung
    des dritten Lebensmonats.
    @key p75d/abs2 -/
def fruehkarenzGeburtPartner (ansuchen beziehung haushalt : Bool) (geburt von_ bis : Datum) (tage : Nat) : Gewaehrung :=
  if ansuchen && beziehung && haushalt && Datum.le geburt von_ && Datum.le bis (Datum.vortag (Datum.plusMonate geburt 3))
      && decide (tage ≤ hoechstTage) then .anspruch
  else .ausgeschlossen

/-- Befund: Für den Beamten, der mit seinem Partner lebt (Abs 2), endet das Fenster mit Ablauf des dritten Lebensmonats; mehr als 31 Tage gibt es nicht. -/
theorem bdg_fruehkarenz_partner_bis_drei_monate :
    fruehkarenzGeburtPartner true true true ⟨2027, 1, 10⟩ ⟨2027, 3, 10⟩ ⟨2027, 4, 9⟩ 31 = .anspruch ∧
    fruehkarenzGeburtPartner true true true ⟨2027, 1, 10⟩ ⟨2027, 3, 11⟩ ⟨2027, 4, 10⟩ 31 = .ausgeschlossen ∧
    fruehkarenzGeburtPartner true true true ⟨2027, 1, 10⟩ ⟨2027, 2, 1⟩ ⟨2027, 3, 4⟩ 32 = .ausgeschlossen := by decide +kernel

example : fruehkarenzGeburtPartner false true true ⟨2027, 1, 10⟩ ⟨2027, 2, 1⟩ ⟨2027, 2, 2⟩ 2 = .ausgeschlossen ∧
    fruehkarenzGeburtPartner true false true ⟨2027, 1, 10⟩ ⟨2027, 2, 1⟩ ⟨2027, 2, 2⟩ 2 = .ausgeschlossen ∧
    fruehkarenzGeburtPartner true true false ⟨2027, 1, 10⟩ ⟨2027, 2, 1⟩ ⟨2027, 2, 2⟩ 2 = .ausgeschlossen ∧
    fruehkarenzGeburtPartner true true true ⟨2027, 1, 10⟩ ⟨2027, 1, 9⟩ ⟨2027, 2, 2⟩ 25 = .ausgeschlossen ∧
    fruehkarenzGeburtMutter true true true ⟨2027, 1, 10⟩ ⟨2027, 3, 7⟩ ⟨2027, 1, 10⟩ ⟨2027, 2, 9⟩ 31 = .anspruch ∧
    fruehkarenzGeburtMutter true true true ⟨2027, 1, 10⟩ ⟨2027, 3, 7⟩ ⟨2027, 2, 9⟩ ⟨2027, 3, 8⟩ 28 = .ausgeschlossen ∧
    fruehkarenzGeburtMutter true true true ⟨2027, 1, 10⟩ ⟨2027, 3, 7⟩ ⟨2027, 1, 9⟩ ⟨2027, 2, 9⟩ 31 = .ausgeschlossen ∧
    fruehkarenzGeburtMutter true true true ⟨2027, 1, 10⟩ ⟨2027, 3, 7⟩ ⟨2027, 1, 10⟩ ⟨2027, 2, 10⟩ 32 = .ausgeschlossen ∧
    fruehkarenzGeburtMutter false true true ⟨2027, 1, 10⟩ ⟨2027, 3, 7⟩ ⟨2027, 1, 10⟩ ⟨2027, 2, 1⟩ 5 = .ausgeschlossen ∧
    fruehkarenzGeburtMutter true false true ⟨2027, 1, 10⟩ ⟨2027, 3, 7⟩ ⟨2027, 1, 10⟩ ⟨2027, 2, 1⟩ 5 = .ausgeschlossen ∧
    fruehkarenzGeburtMutter true true false ⟨2027, 1, 10⟩ ⟨2027, 3, 7⟩ ⟨2027, 1, 10⟩ ⟨2027, 2, 1⟩ 5 = .ausgeschlossen := by decide +kernel

/-- § 75d Abs 3: Adoption oder Übernahme in unentgeltliche Pflege (mit Adoptionsabsicht) eines Kindes, das das zweite Lebensjahr noch nicht
    vollendet hat (Geburtstag plus zwei Jahre nach dem Übernahmetag), im gemeinsamen Haushalt; Beginn am Tag der Annahme oder Übernahme.
    @key p75d/abs3/satz1 @key p75d/abs3/satz2 -/
def fruehkarenzAdoption (ansuchen haushalt : Bool) (geburt uebernahme beginn : Datum) (tage : Nat) : Gewaehrung :=
  if ansuchen && haushalt && Datum.lt uebernahme (Datum.plusJahre geburt 2) && decide (beginn = uebernahme) && decide (tage ≤ hoechstTage)
  then .anspruch else .ausgeschlossen

example : fruehkarenzAdoption true true ⟨2025, 5, 1⟩ ⟨2027, 4, 30⟩ ⟨2027, 4, 30⟩ 31 = .anspruch ∧
    fruehkarenzAdoption true true ⟨2025, 5, 1⟩ ⟨2027, 5, 1⟩ ⟨2027, 5, 1⟩ 31 = .ausgeschlossen ∧
    fruehkarenzAdoption true true ⟨2025, 5, 1⟩ ⟨2027, 4, 1⟩ ⟨2027, 4, 2⟩ 31 = .ausgeschlossen ∧
    fruehkarenzAdoption true true ⟨2025, 5, 1⟩ ⟨2027, 4, 1⟩ ⟨2027, 4, 1⟩ 32 = .ausgeschlossen ∧
    fruehkarenzAdoption false true ⟨2025, 5, 1⟩ ⟨2027, 4, 1⟩ ⟨2027, 4, 1⟩ 5 = .ausgeschlossen ∧
    fruehkarenzAdoption true false ⟨2025, 5, 1⟩ ⟨2027, 4, 1⟩ ⟨2027, 4, 1⟩ 5 = .ausgeschlossen := by decide +kernel

/-- § 75d Abs 4: Meldung spätestens eine Woche vor dem Antritt, bei Adoption spätestens am Tag der Annahme oder Übernahme.
    @key p75d/abs4 -/
def meldungRechtzeitig75d (adoption : Bool) (meldung antritt : Datum) : Bool :=
  Datum.le (if adoption then meldung else Datum.plusTage meldung 7) antritt

example : meldungRechtzeitig75d false ⟨2027, 3, 1⟩ ⟨2027, 3, 8⟩ = true ∧ meldungRechtzeitig75d false ⟨2027, 3, 2⟩ ⟨2027, 3, 8⟩ = false ∧
    meldungRechtzeitig75d true ⟨2027, 3, 8⟩ ⟨2027, 3, 8⟩ = true ∧ meldungRechtzeitig75d true ⟨2027, 3, 9⟩ ⟨2027, 3, 8⟩ = false := by
  decide +kernel

/-- § 75d Abs 5 und 7: Der Frühkarenzurlaub endet vorzeitig mit Aufhebung des gemeinsamen Haushalts; je Person und Kind nur einmal.
    @key p75d/abs5 @key p75d/abs7 -/
def fruehkarenzWeiter (haushaltAufrecht bereitsInAnspruch : Bool) : Bool := haushaltAufrecht && !bereitsInAnspruch

example : fruehkarenzWeiter true false = true ∧ fruehkarenzWeiter false false = false ∧ fruehkarenzWeiter true true = false := by decide

example : sonderurlaub false .ja .nein .ja 0 8 40 = ⟨.ausgeschlossen, 100⟩ ∧ sonderurlaub true .nein .nein .ja 0 8 40 = ⟨.ausgeschlossen, 100⟩ ∧
    sonderurlaub true .offen .nein .ja 0 8 40 = ⟨.offen, 100⟩ ∧ hoechstMonate .sonstiger = 0 ∧ hoechstMonate .kraftGesetzes = 0 := by decide

example : karenzurlaubHoechstEnde ⟨2027, 3, 15⟩ 0 .eigenesOderWahlKind true = none ∧
    karenzurlaubHoechstEnde ⟨2027, 3, 15⟩ 0 .eigenesOderWahlKind false = some ⟨2037, 3, 31⟩ := by decide +kernel

example : fruehkarenzGeburtMutter true true true ⟨2027, 1, 10⟩ ⟨2027, 3, 7⟩ ⟨2027, 2, 5⟩ ⟨2027, 3, 7⟩ 31 = .anspruch ∧
    fruehkarenzGeburtPartner true true true ⟨2027, 1, 10⟩ ⟨2027, 1, 10⟩ ⟨2027, 1, 20⟩ 11 = .anspruch := by decide +kernel

-- Mutation (tools/mutiere.py): Änderungen an den Prüffällen `kind` und `dem` sind Testdaten und keine Rechtsaussage.

/-! ## Nicht gerechnet

@nicht-modelliert p75b/abs3: Bei Zuweisung an eine andere Dienststelle ist auf örtliche Wünsche „nach Möglichkeit“ Bedacht zu nehmen, ohne Rechtsfolge
@nicht-modelliert p75d/abs6: Gleichbehandlung mit der VKG-Karenz in dienst-, besoldungs- und pensionsrechtlicher Hinsicht; die Folgen stehen in VKG, GehG und PG 1965
-/

end AustrianLawLean.BDG.Karenzurlaub

import AustrianLawLean.SchUG.Rueckwaertsfrist
import AustrianLawLean.ABGB.KindEinwilligung
import AustrianLawLean.Grundlagen.Lebensalter

/-!
# Schulalltag: Sammlungen, Aufsicht, Schülerkarte, Schularzt (§§ 44a, 46, 51, 57b, 66 bis 66b SchUG)

Fassung: RIS, Schulunterrichtsgesetz (Gesetzesnummer `10009600`), geltende Fassung am 27. Dezember 2026. § 44a (`NOR40196956`), § 46 (`NOR40196958`), § 51 (`NOR40230629`), § 57b (`NOR40264632`), § 66 (`NOR40196964`), § 66a (`NOR40203777`), § 66b (`NOR40212113`). Zu den Aufgaben der Lehrer und der Schulleitung stehen die §§ 52 bis 56 nur in der Liste am Ende.

* **Sammlungen:** nur mit Bewilligung, höchstens zwei von der Schule und zwei von der Behörde je Klasse und Schuljahr.
* **Aufsicht:** ab 15 Minuten vor dem Unterricht, in den Pausen und beim Verlassen der Schule, nicht in der Mittagspause. Wie genau, hängt von Alter und Reife ab.
* **Schülerkarte:** Die digitale Karte ist gratis. Für Kinder unter 14 beantragen sie die Eltern. Für den Antrag braucht man die ID Austria, und es gibt die Karte erst, wenn die Technik so weit ist (§ 82 Abs 26 Z 1).
* **Schularzt:** Einmal im Schuljahr ist die Untersuchung Pflicht. Impfungen gibt es nur mit Zustimmung.
* **Medikamente durch Lehrer:** Übertragene ärztliche Tätigkeiten übernehmen Lehrer nur freiwillig.

## Rechtsprechung

Gesucht am 27. Dezember 2026 (Normen `SchUG §…` und `SchUG 1986 §…` beim VwGH, `SchulunterrichtsG §…` beim VfGH, `SchUG §…` beim BVwG; nur Rechtssätze, beim BVwG Entscheidungen). § 46: beim VwGH 5 Treffer zur Fassung 1974. § 51: 17 und 15, beim BVwG 4. § 66: beim BVwG einer. Zu den §§ 44a, 57b, 66a und 66b keiner. Beim OGH am selben Tag zu § 51: ein Rechtssatz (Norm `SchUG §51`), in den Entscheidungstexten 11 Treffer (`"§ 51 Abs 3 SchUG"`) und 16 (`Aufsichtspflicht SchUG Schüler`). Ganz oder in den tragenden Teilen gelesen sind vier aus den Jahren 2021 bis 2026, vier weitere nur an den Stellen zur Aufsicht.

* **VwGH 2013/09/0040, 19. 3. 2014** (`ECLI:AT:VWGH:2014:2013090040.X06`): Wie genau zu beaufsichtigen ist, richtet sich »nach dem Alter und der geistigen Reife der Schüler«. Stimmen die Eltern zu, dass ihr Kind allein geht, befreit das den Lehrer nicht. Es ist nur ein Hinweis darauf, dass das Kind reif genug ist.
* **OGH 1 Ob 23/24z, 5. 3. 2024** (`ECLI:AT:OGH0002:2024:0010OB00023.24Z.0305.000`): Im Betreuungsteil einer Ganztagsschule gilt die Aufsichtspflicht »sowohl für die Lernzeit als auch für die Freizeit«. Verletzt sich dort ein Kind, ist das wie ein Arbeitsunfall versichert, und der Bund haftet daneben nur bei Vorsatz.
* **OGH 1 Ob 126/26z, 4. 11. 2026** (`ECLI:AT:OGH0002:2026:0010OB00126.26Z.1104.000`): Zur Aufsicht gehören »eine Erkundigungspflicht, eine Informations- und Warnpflicht, eine Kontrollpflicht und auch eine Eingreifpflicht«. Lehrer handeln dabei hoheitlich für den Bund.
* **OGH 1 Ob 54/24h, 27. 5. 2024** (`ECLI:AT:OGH0002:2024:0010OB00054.24H.0527.000`): Beim Schulskikurs schuldet die Schule »nur deren Ausbildung und Beaufsichtigung«, nicht die Unterkunft. Aussuchen muss sie eine geeignete.

## Zweifel

* **Sammlung der Schülervertreter (§ 46 Abs 1 Satz 4):** „Dies gilt nicht“ nimmt Sammlungen aus besonderen Anlässen aus, etwa nach einem Todesfall. Unklar ist, ob nur die Grenzen des Satzes davor entfallen oder auch die Bewilligung selbst. Ob es eine braucht, ist `offen`.
* **Impfung (§ 66a Abs 1):** Ist nicht klar, ob das Kind selbst entscheiden kann, hilft § 173 ABGB: Ab 14 wird es vermutet (`ABGB.KindEinwilligung`). Unter 14 sind die Antworten von Kind und Eltern nur eindeutig, wenn sie übereinstimmen.

## Nicht modelliert

* @nicht-modelliert 10009600/p44a/abs2: Aufsichtspersonen handeln für den Bund.
* @nicht-modelliert 10009600/p46/abs2/satz3: Welche Behörde bei mehreren Schulen zuständig ist.
* @nicht-modelliert 10009600/p46/abs2/satz5: Gottesdienste und religiöse Übungen im Religionsunterricht brauchen keine Bewilligung.
* @nicht-modelliert 10009600/p46/abs3: Werbung in der Schule nur, wenn sie die Aufgaben der Schule nicht beeinträchtigt.
* @nicht-modelliert 10009600/p51/abs1: Aufgaben des Lehrers.
* @nicht-modelliert 10009600/p51/abs2: Weitere Funktionen des Lehrers.
* @nicht-modelliert 10009600/p51/abs3/satz2: Worauf bei der Aufsicht zu achten ist.
* @nicht-modelliert 10009600/p52: Lehrer, die Lehrmittel verwalten.
* @nicht-modelliert 10009600/p53: Leitung der Werkstätten und des Bauhofs.
* @nicht-modelliert 10009600/p54: Klassenvorstand.
* @nicht-modelliert 10009600/p54a: Fachkoordinatoren.
* @nicht-modelliert 10009600/p55: Abteilungsvorstand und Fachvorstand.
* @nicht-modelliert 10009600/p55a: Erzieher an ganztägigen Schulen.
* @nicht-modelliert 10009600/p55b: Freizeitpädagogen.
* @nicht-modelliert 10009600/p55c: Lernbegleiter.
* @nicht-modelliert 10009600/p55d: Bereichsleiter.
* @nicht-modelliert 10009600/p55e: Studierende in der Schulpraxis.
* @nicht-modelliert 10009600/p56: Aufgaben der Schulleitung.
* @nicht-modelliert 10009600/p57b/abs1/satz2: Zweck der Karte.
* @nicht-modelliert 10009600/p57b/abs1/satz3: Inhalt der Karte.
* @nicht-modelliert 10009600/p57b/abs2: Karte im Scheckkartenformat und ihre Verknüpfungen.
* @nicht-modelliert 10009600/p57b/abs3/satz1: Die digitale Karte gilt höchstens ein Schuljahr.
* @nicht-modelliert 10009600/p57b/abs3/satz4: Technische Form der digitalen Karte.
* @nicht-modelliert 10009600/p57b/abs3/satz5: Inhalt der digitalen Karte.
* @nicht-modelliert 10009600/p57b/abs4/satz2: Anzeige der letzten Aktualisierung.
* @nicht-modelliert 10009600/p57b/abs5: Eintragung der Daten in die Personenbindung.
* @nicht-modelliert 10009600/p65: Zusammenarbeit berufsbildender Schulen mit der Wirtschaft.
* @nicht-modelliert 10009600/p65a: Kooperationen mit anderen Schulen und Einrichtungen.
* @nicht-modelliert 10009600/p66/abs1: Aufgaben der Schulärzte.
* @nicht-modelliert 10009600/p66/abs2/satz2: Information über Beeinträchtigungen.
* @nicht-modelliert 10009600/p66/abs3: Schulärzte in Konferenzen und Gremien.
* @nicht-modelliert 10009600/p66a/abs1/satz1: Weitere Aufgaben der Schulärzte, durch Verordnung.
* @nicht-modelliert 10009600/p66a/abs1/satz2: Einleitung der Aufzählung.
* @nicht-modelliert 10009600/p66a/abs1/z2: Bekämpfung von Infektionskrankheiten.
* @nicht-modelliert 10009600/p66a/abs1/z4: Gesundheitsprojekte.
* @nicht-modelliert 10009600/p66a/abs1/s1/satz2: Einzelheiten, durch Verordnung.
* @nicht-modelliert 10009600/p66a/abs1/s1/satz3: Vereinbarungen mit den Schulerhaltern.
* @nicht-modelliert 10009600/p66a/abs2: Information über gebotene Maßnahmen.
* @nicht-modelliert 10009600/p66a/abs3: Der Bund handelt hier wie ein Privater.
* @nicht-modelliert 10009600/p66b/abs1/satz1: Übertragene Tätigkeiten gelten als Dienst.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 44a, 46, 51 Abs 3, 57b und 66 bis 66b SchUG: Sammlungen, Aufsicht, Schülerkarte, Schularzt | `sammlung_hoechstens_zwei`, `aufsicht_zeiten`, `digicard_ab_vierzehn`, `impfung_nur_mit_zustimmung`, `lehrer_medizinisch`

namespace AustrianLawLean.SchUG.Schulalltag

open AustrianLawLean.Grundlagen (Datum)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung

/-! ### Sammlungen und schulfremde Veranstaltungen (§ 46) -/

/-- Wer sammelt. -/
inductive Sammlungsart where
  /-- Nur unter Schülern dieser Schule. -/
  | nurDieseSchule
  /-- Auch an anderen Schulen. -/
  | mehrereSchulen
  /-- Von den Schülervertretern aus besonderem Anlass beschlossen, etwa nach einem Todesfall oder für eine Hilfsaktion. -/
  | schuelervertreterAnlass
  deriving DecidableEq, Repr

/-- Wer über die Bewilligung entscheidet. -/
inductive Stelle where
  /-- Klassen- oder Schulforum, an anderen Schulen der Schulgemeinschaftsausschuss. -/
  | schulpartner
  | schulbehoerde
  deriving DecidableEq, Repr

/-- § 46 Abs 1 Satz 1 und 4: Braucht die Sammlung eine Bewilligung?
    * @key 10009600/p46/abs1/satz1
    * @key 10009600/p46/abs1/satz4 -/
def bewilligungNoetig (a : Sammlungsart) : Wertung := if a = .schuelervertreterAnlass then .offen else .ja

/-- § 46 Abs 1 Satz 2: Wer entscheidet über die Bewilligung?
    * @key 10009600/p46/abs1/satz2 -/
def zustaendig (a : Sammlungsart) : Stelle := if a = .mehrereSchulen then .schulbehoerde else .schulpartner

/-- § 46 Abs 1 Satz 3 und 4: Darf die Sammlung in dieser Klasse bewilligt werden? `bisher`: wie viele Sammlungen dieselbe Seite (Schule oder Behörde) in diesem Schuljahr in der Klasse schon bewilligt hat. Für Sammlungen der Schülervertreter aus besonderem Anlass liest das Modell Satz 4 so: Zahl, Zweck und Zusammenhang mit der Schule sind gleich, bei Druck ist es `offen`. Ob sie überhaupt eine Bewilligung brauchen, sagt `bewilligungNoetig`.
    * @key 10009600/p46/abs1/satz3
    * @key 10009600/p46/abs1/satz4 -/
def sammlungErlaubt (a : Sammlungsart) (bisher : Nat) (ohneDruck : Bool) (erzieherischWertvoll mitSchuleImZusammenhang : Wertung) : Wertung :=
  if a = .schuelervertreterAnlass then (if ohneDruck then .ja else .offen)
  else und (ofBool (decide (bisher < 2) && ohneDruck)) (und erzieherischWertvoll mitSchuleImZusammenhang)

/-- § 46 Abs 2 Satz 1, 2 und 4: Darf die Teilnahme an einer schulfremden Veranstaltung in der Schule organisiert werden? `bewilligt`: durch Forum, Schulgemeinschaftsausschuss oder Schulbehörde. `elternSchriftlich`: schriftliche Zustimmung der Eltern jedes teilnehmenden Kindes.
    * @key 10009600/p46/abs2/satz1
    * @key 10009600/p46/abs2/satz2
    * @key 10009600/p46/abs2/satz4 -/
def fremdeVeranstaltung (bewilligt freiwillig elternSchriftlich : Bool) (gefahrlos nurSoErreichbar : Wertung) : Wertung :=
  und (ofBool (bewilligt && freiwillig && elternSchriftlich)) (und gefahrlos nurSoErreichbar)

/-! ### Aufsicht (§§ 44a und 51 Abs 3) -/

/-- Wann oder wobei die Schüler zu beaufsichtigen sein könnten. -/
inductive Zeit where
  /-- So viele Minuten vor Beginn des Unterrichts, in der Schule. -/
  | vorUnterricht (minuten : Nat)
  /-- Pause zwischen zwei Stunden. -/
  | pause
  /-- Zeit zwischen Vormittags- und Nachmittagsunterricht. -/
  | mittagspause
  /-- Verlassen der Schule gleich nach dem Unterricht. -/
  | verlassen
  /-- Schulveranstaltung oder schulbezogene Veranstaltung, auch außer Haus. -/
  | veranstaltung
  /-- Betreuungsteil einer ganztägigen Schule. -/
  | betreuungsteil
  /-- Veranstaltung der Schülermitverwaltung (§ 58 Abs 4). -/
  | schuelermitverwaltung
  deriving DecidableEq, Repr

/-- § 51 Abs 3 und § 58 Abs 4: Müssen Lehrer die Schüler zu dieser Zeit beaufsichtigen? `nachAlterNoetig`: Alter und geistige Reife der Schüler erfordern es.
    * @key 10009600/p51/abs3/satz1
    * @key 10009600/p51/abs3/satz3
    * @key 10009600/p58/abs4/satz1 -/
def aufsicht (z : Zeit) (nachAlterNoetig : Wertung) : Wertung :=
  match z with
  | .vorUnterricht minuten => if minuten ≤ 15 then nachAlterNoetig else .nein
  | .pause | .verlassen | .veranstaltung | .betreuungsteil => nachAlterNoetig
  | .mittagspause | .schuelermitverwaltung => .nein

/-- § 44a Abs 1: Darf eine geeignete Person, die nicht Lehrer ist, die Schüler beaufsichtigen, etwa ein Elternteil?
    * @key 10009600/p44a/abs1 -/
def aufsichtDurchAndere (geeignet fuerSicherheitNoetig zweckmaessig sicherheitGewaehrleistet : Wertung) : Wertung :=
  und geeignet (oder fuerSicherheitNoetig (und zweckmaessig sicherheitGewaehrleistet))

/-! ### Schülerkarte (§ 57b) -/

/-- Die Karte, die nachweist, dass jemand Schüler ist. -/
inductive Karte where
  /-- Gedruckte Karte, auch im Scheckkartenformat. -/
  | gedruckt
  /-- Digitale Karte („edu.digicard“). -/
  | digital
  deriving DecidableEq, Repr

/-- § 57b Abs 1 Satz 1 und Abs 3 Satz 6: Darf die Schule für die Karte Geld verlangen? Für die gedruckte die Kosten der Herstellung, für die digitale nichts.
    * @key 10009600/p57b/abs1/satz1
    * @key 10009600/p57b/abs3/satz6 -/
def kostetGeld (k : Karte) : Bool := k == .gedruckt

/-- § 57b Abs 3 Satz 2: Kann der Schüler die digitale Karte am Tag `tag` selbst beantragen? Ab dem 14. Geburtstag, davor tun es die Eltern.
    * @key 10009600/p57b/abs3/satz2 -/
def digicardSelbst (geburt tag : Datum) : Bool := decide (14 ≤ Datum.lebensalter geburt tag)

/-- § 57b Abs 3 Satz 3 und § 82 Abs 26 Z 1: Kann der Antrag gestellt werden? Nur mit dem elektronischen Identitätsnachweis (ID Austria) und nur, wenn es die digitale Karte technisch schon gibt.
    * @key 10009600/p57b/abs3/satz3 -/
def digicardMoeglich (idAustria technischVerfuegbar : Bool) : Bool := idAustria && technischVerfuegbar

/-- § 57b Abs 4 Satz 1: Bis wann dürfen die Daten höchstens beim elektronischen Identitätsnachweis gespeichert bleiben? 14 Monate.
    * @key 10009600/p57b/abs4/satz1 -/
def speicherungBis (gespeichert : Datum) : Datum := gespeichert.plusMonate 14

/-! ### Gesundheit (§§ 66 bis 66b) -/

/-- Was der Schularzt tut. -/
inductive Massnahme where
  /-- Die jährliche Untersuchung. `schonHeuer`: Sie war in diesem Schuljahr schon. -/
  | jahresuntersuchung (schonHeuer : Bool)
  /-- Schutzimpfung. -/
  | impfung
  /-- Stichprobe für Gesundheitsdaten, etwa Gewicht und Größe. -/
  | stichprobe
  deriving DecidableEq, Repr

/-- § 66 Abs 2 Satz 1: Muss der Schüler das mitmachen? Eine Aufnahmsuntersuchung zählt nicht mit.
    * @key 10009600/p66/abs2/satz1 -/
def pflicht : Massnahme → Bool
  | .jahresuntersuchung schonHeuer => !schonHeuer
  | .impfung | .stichprobe => false

/-- § 66a Abs 1 Schlussteil: Liegt die nötige Zustimmung vor? Entscheidungsfähige Schüler stimmen selbst zu, für andere die Eltern. Ist die Fähigkeit offen, genügt es, wenn beide dasselbe sagen.
    * @key 10009600/p66a/abs1/z1
    * @key 10009600/p66a/abs1/z3
    * @key 10009600/p66a/abs1/s1/satz1
    * @key 10009600/p66b/abs1/satz3 -/
def zugestimmt (entscheidungsfaehig : Wertung) (schueler eltern : Bool) : Wertung :=
  match entscheidungsfaehig with
  | .ja => ofBool schueler
  | .nein => ofBool eltern
  | .offen => if schueler == eltern then ofBool schueler else .offen

/-- Dasselbe nach dem Alter: Ab 14 wird vermutet, dass der Schüler entscheiden kann (§ 173 ABGB). `faehigkeit`: was im Einzelfall feststeht. -/
def zugestimmtMitAlter (alter : Nat) (faehigkeit : Wertung) (schueler eltern : Bool) : Wertung :=
  zugestimmt (ABGB.KindEinwilligung.entscheidungsfaehigkeit alter faehigkeit) schueler eltern

/-- Was ein Lehrer an einem Schüler tut. -/
inductive Handgriff where
  /-- Etwas, das jeder Laie darf. -/
  | laie
  /-- Hilfe in einem Notfall. -/
  | notfall
  /-- Eine Tätigkeit, die ein Arzt dem Lehrer übertragen hat (§ 50a ÄrzteG 1998). -/
  | uebertragen
  /-- Eine andere medizinische Tätigkeit. -/
  | andere
  deriving DecidableEq, Repr

/-- § 66b: Darf der Lehrer das? `voraussetzungen`: Alle Voraussetzungen des § 50a ÄrzteG 1998 sind erfüllt. `freiwillig`: Er macht es von sich aus. `zustimmung`: von Schüler oder Eltern (`zugestimmt`).
    * @key 10009600/p66b/abs1/satz2
    * @key 10009600/p66b/abs1/satz3
    * @key 10009600/p66b/abs2 -/
def lehrerDarf (h : Handgriff) (voraussetzungen freiwillig : Bool) (zustimmung : Wertung) : Wertung :=
  match h with
  | .laie | .notfall => .ja
  | .uebertragen => und (ofBool (voraussetzungen && freiwillig)) zustimmung
  | .andere => .nein

/-! ### Sätze -/

/-- **Zwei Sammlungen je Klasse und Schuljahr:** Die dritte ist nicht mehr erlaubt, außer die Schülervertreter sammeln aus besonderem Anlass. Druck macht jede andere Sammlung unzulässig, bei den Schülervertretern ist es dann offen. -/
theorem sammlung_hoechstens_zwei :
    [0, 1, 2].map (fun n => sammlungErlaubt .nurDieseSchule n true .ja .ja) = [.ja, .ja, .nein] ∧ sammlungErlaubt .mehrereSchulen 2 true .ja .ja = .nein ∧
    sammlungErlaubt .nurDieseSchule 0 false .ja .ja = .nein ∧ sammlungErlaubt .nurDieseSchule 0 true .ja .nein = .nein ∧ sammlungErlaubt .nurDieseSchule 0 true .nein .ja = .nein ∧
    sammlungErlaubt .schuelervertreterAnlass 2 true .nein .nein = .ja ∧ sammlungErlaubt .schuelervertreterAnlass 0 false .ja .ja = .offen := by decide

/-- **Wer bewilligt:** für die eigene Schule die Schulpartner, für mehrere Schulen die Behörde. -/
theorem sammlung_zustaendig :
    zustaendig .nurDieseSchule = .schulpartner ∧ zustaendig .mehrereSchulen = .schulbehoerde ∧ bewilligungNoetig .nurDieseSchule = .ja ∧ bewilligungNoetig .mehrereSchulen = .ja ∧
    bewilligungNoetig .schuelervertreterAnlass = .offen := by decide

/-- **Schulfremde Veranstaltung:** Es braucht alles zusammen: Bewilligung, freiwillige Teilnahme, schriftliche Zustimmung, keine Gefahr und keinen anderen Weg. -/
theorem fremde_veranstaltung_beispiele :
    fremdeVeranstaltung true true true .ja .ja = .ja ∧ fremdeVeranstaltung false true true .ja .ja = .nein ∧ fremdeVeranstaltung true false true .ja .ja = .nein ∧
    fremdeVeranstaltung true true false .ja .ja = .nein ∧ fremdeVeranstaltung true true true .nein .ja = .nein ∧ fremdeVeranstaltung true true true .ja .nein = .nein := by decide

/-- **Wann die Schule aufpassen muss:** ab 15 Minuten vor dem Unterricht, in den Pausen und beim Verlassen, nicht zu Mittag. Bei reifen Schülern kann die Pflicht entfallen. -/
theorem aufsicht_zeiten :
    aufsicht (.vorUnterricht 15) .ja = .ja ∧ aufsicht (.vorUnterricht 16) .ja = .nein ∧ aufsicht .pause .ja = .ja ∧ aufsicht .verlassen .ja = .ja ∧
    aufsicht .veranstaltung .ja = .ja ∧ aufsicht .betreuungsteil .ja = .ja ∧ aufsicht .mittagspause .ja = .nein ∧ aufsicht .schuelermitverwaltung .ja = .nein ∧
    aufsicht .pause .nein = .nein ∧ aufsicht (.vorUnterricht 10) .offen = .offen := by decide

/-- **Eltern als Aufsicht:** möglich, wenn sie geeignet sind und es der Sicherheit dient oder zweckmäßig und sicher ist. -/
theorem aufsicht_durch_andere_beispiele :
    aufsichtDurchAndere .ja .ja .nein .nein = .ja ∧ aufsichtDurchAndere .ja .nein .ja .ja = .ja ∧ aufsichtDurchAndere .ja .nein .ja .nein = .nein ∧
    aufsichtDurchAndere .ja .nein .nein .ja = .nein ∧ aufsichtDurchAndere .nein .ja .ja .ja = .nein := by decide

/-- **Digitale Schülerkarte:** Wer am 10. März 2013 geboren ist, beantragt sie ab 10. März 2027 selbst. Sie ist gratis. Ohne ID Austria oder vor dem technischen Start geht es nicht. -/
theorem digicard_ab_vierzehn :
    digicardSelbst ⟨2013, 3, 10⟩ ⟨2027, 3, 9⟩ = false ∧ digicardSelbst ⟨2013, 3, 10⟩ ⟨2027, 3, 10⟩ = true ∧ kostetGeld .digital = false ∧ kostetGeld .gedruckt = true ∧
    digicardMoeglich true true = true ∧ digicardMoeglich false true = false ∧ digicardMoeglich true false = false ∧ speicherungBis ⟨2026, 9, 15⟩ = ⟨2027, 11, 15⟩ := by decide +kernel

/-- **Schularzt:** Zur Untersuchung muss man einmal im Schuljahr, zu Impfung und Stichprobe nie. -/
theorem schularzt_pflicht : [Massnahme.jahresuntersuchung false, .jahresuntersuchung true, .impfung, .stichprobe].map pflicht = [true, false, false, false] := by decide

/-- **Impfung in der Schule:** Mit 15 zählt die Antwort des Schülers, auch gegen die Eltern, außer er kann nachweislich nicht selbst entscheiden. Mit 12 ist es offen, wenn Kind und Eltern verschieden antworten. -/
theorem impfung_nur_mit_zustimmung :
    zugestimmtMitAlter 15 .offen true false = .ja ∧ zugestimmtMitAlter 15 .offen false true = .nein ∧ zugestimmtMitAlter 15 .nein true false = .nein ∧
    zugestimmtMitAlter 12 .offen true false = .offen ∧ zugestimmtMitAlter 12 .offen true true = .ja ∧ zugestimmtMitAlter 12 .offen false false = .nein ∧
    zugestimmtMitAlter 12 .nein false true = .ja := by decide

/-- **Lehrer und Medizin:** Im Notfall darf ein Lehrer helfen. Übertragene Tätigkeiten macht er nur freiwillig und mit Zustimmung, alles andere darf er nicht. -/
theorem lehrer_medizinisch :
    lehrerDarf .notfall false false .nein = .ja ∧ lehrerDarf .laie false false .nein = .ja ∧ lehrerDarf .uebertragen true true .ja = .ja ∧
    lehrerDarf .uebertragen true false .ja = .nein ∧ lehrerDarf .uebertragen false true .ja = .nein ∧ lehrerDarf .uebertragen true true .nein = .nein ∧
    lehrerDarf .andere true true .ja = .nein := by decide

end AustrianLawLean.SchUG.Schulalltag

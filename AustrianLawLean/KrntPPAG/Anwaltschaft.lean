import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Kärntner Patienten- und Pflegeanwaltschaftsgesetz: Zuständigkeit, Ausnahmen der Pflegeanwaltschaft, Amtsende mit 65 (§ 1, § 4 Abs 2, § 5 Abs 4 lit c, § 6 Abs 1 Z 2)

Keine Rechtsauskunft. Siehe README.

Gesetzesnummer 10000127 (Kärnten). Wortlaut: RIS, Fassung in Kraft am 1. Jänner 2027 (Abruf 31. Dezember 2026, Stand im Nachtabruf).

**Fassungen.** § 1 (`LKT40020478`) und § 4 (`LKT40020479`) gelten in dieser Fassung seit 1. September 2025; die frühere
Fassung (bis 31. August 2025) ist nicht gelesen. Vor dem 1. September 2025 antworten die Funktionen
deshalb `offen`. § 5 (`LKT40009843`) gilt seit 1. Mai 2014; die Fassung 2009 bis 2014 ist nicht verglichen, der
Stichtag 1. Mai 2014 ist die Grenze der Antwort. § 6 Abs 1 Z 2 (`LKT40017364`) gilt seit 1. Jänner 2023; hier wirkt der Stichtag des
Gesetzes nicht, die Beschwerdefunktion nimmt den Stichtag von § 4 (1. September 2025), weil sie dessen Ausnahmen verwendet.

**Zählweise.** Die Bestellung der Pflegeanwaltschaft endet nach § 5 Abs 4 lit c „mit Ablauf jenes Jahres“, in dem die Person das
65. Lebensjahr vollendet. Am 31. Dezember dieses Jahres ist sie noch im Amt, am 1. Jänner danach nicht mehr. Gerechnet wird nach
Kalenderjahren, nicht nach Geburtstagen. Das Ende durch Ablauf der Dauer, Abberufung, Verzicht oder Tod ist nicht Gegenstand der
Funktion.

**Annahmen der Aufrufe.** Die Tatsachen (Pflegebedürftigkeit, Unterbringung in einer Krankenanstalt, Behinderung, Jugendwohlfahrt,
Geburtsdatum, Art der Stelle) sind Eingaben und müssen angegeben werden. Die Wertungen mit `offen` bleiben offen, bis sie entschieden sind.

## Rechtsprechung

Suche nach dem Titel „Kärntner Patienten- und Pflegeanwaltschaftsgesetz“ im RIS (Vwgh, Lvwg, Vfgh) ergab keinen Rechtssatz (Stand 31. Dezember 2026).

## Geltungsbeginn

Die Funktionen mit Datum nehmen den Tag des Vorgangs (`d`) und antworten vor dem Stichtag `offen`: 1. September 2025 für § 1 und § 4,
1. Mai 2014 für § 5.

## Befunde

* **Die Pflegeanwaltschaft ist nicht für alle pflegebedürftigen Personen da** (`pflegeanwaltZustaendig`): Wer in einer Krankenanstalt
  nach § 1 Abs 1 oder 2 KAO 1999 gepflegt wird, fällt sicher heraus, ebenso Menschen mit Behinderung nach dem Chancengleichheitsgesetz
  und die Pflege nach dem Jugendwohlfahrtsgesetz. Die Patientenanwaltschaft nimmt dagegen die Beschwerden über dieselben Krankenanstalten
  entgegen (`patientenZustaendig`).
* **Eine sichere Ausnahme entscheidet** (`pflegeanwalt_ausnahme_schliesst_aus`): Steht die Ausnahme der Krankenanstalt fest, ist die Antwort `nein`,
  gleich wie die übrigen Tatsachen stehen. Der Satz ist nur für diese Ausnahme bewiesen; Behinderung und Jugendwohlfahrt folgen derselben Verknüpfung.
* **Das Alter wirkt am Jahresende** (`altersende_erst_nach_jahr`): Ein Pflegeanwalt, der im Jahr 2026 65 wird, ist am 31. Dezember 2026
  noch im Amt.
* **Eine Stelle, die § 1 Abs 1 nicht nennt, ist `offen`** (`andere`): Der Text sagt dazu nichts, also keine Antwort „nein“.

## Nicht modelliert

* § 1 Abs 3 bis 7, § 2, § 2a, § 2b Abs 2 bis 8, § 3, § 4 Abs 3 bis 7: Weisungsfreiheit, Geheimhaltung, Aufgaben der Patientenanwaltschaft,
  Betretungs- und Einsichtsrechte, Sprechstunden, anonyme Inanspruchnahme (Organisation oder Befugnis ohne Rechenregel).
* § 2 Abs 1 bis 3: Bestellung der Patientenanwaltschaft (Ausschreibung, Objektivierung); kein Fristenrecht.
* § 2a: Abberufung der Patientenanwaltschaft (Wertung aus der fachlichen Eignung).
* § 2b Abs 1 Z 3: Mitwirkung bei Härtefällen nach dem Kärntner Gesundheitsfondsgesetz (eigenes Gesetz).
* § 5 Abs 1 bis 3 und 5: Dauer, Wiederbestellung, Ausschreibung, Qualifikation, Abberufung; keine Rechenregel. Die Dauer von fünf Jahren
  beginnt nicht mit einem Tag, den das Gesetz nennt.
* § 6 Abs 1 Z 1, 3 bis 6: Beratung, Vermittlung, Begutachtung, Stellungnahmen (keine Frist).
* § 7: Tätigkeitsbericht „bei Bedarf, mindestens jedoch alle zwei Jahre“, ohne festen Tag.
* § 8: Kostenfreiheit und Abgabenfreiheit (Feststellung ohne Rechenregel).
* § 9: Verweisungen auf Bundesgesetze in der angegebenen Fassung (keine Rechenregel).

-/

-- Modultabelle: §§ 1, 4 Abs 2, 5 Abs 4 lit c, 6 Abs 1 Z 2 Kärntner Patienten- und Pflegeanwaltschaftsgesetz (Zuständigkeit, Ausnahmen, Amtsende mit 65, Beschwerden) | `pflegeanwalt_ausnahme_schliesst_aus`, `altersende_erst_nach_jahr`

namespace AustrianLawLean.KrntPPAG.Anwaltschaft

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Stichtag der Fassung von § 1 und § 4 (`LKT40020478`, `LKT40020479`): in Kraft seit 1. September 2025. Davor `offen`. -/
def fassungStichtagPatient : Datum := ⟨2025, 9, 1⟩

/-- Stichtag der Fassung von § 5 (`LKT40009843`): seit 1. Mai 2014. Davor `offen`. -/
def fassungStichtagPflegeanwalt : Datum := ⟨2014, 5, 1⟩

/-- Stellen, bei denen § 1 Abs 1 eine Patientenanwaltschaft nennt. `arzt` und `zahnarzt` meinen nur die Mitglieder der
Kammer für Kärnten. `andere` heißt: eine Stelle, die § 1 Abs 1 nicht nennt. -/
inductive Stelle where
  /-- Krankenanstalt im Sinne der Kärntner Krankenanstaltenordnung 1999. -/
  | krankenanstalt
  /-- Arzt, der der Ärztekammer für Kärnten angehört. -/
  | arzt
  /-- Zahnarzt, der der Landeszahnärztekammer für Kärnten angehört. -/
  | zahnarzt
  /-- Eine Stelle, die § 1 Abs 1 nicht nennt. -/
  | andere
  deriving DecidableEq, Repr

/-- Einrichtungen und Dienste, über die § 6 Abs 1 Z 2 Beschwerden nennt. -/
inductive Pflegestelle where
  /-- Einrichtung nach § 1 Abs 1 des Kärntner Heimgesetzes. -/
  | heim
  /-- Mobiler Pflege- und Betreuungsdienst nach § 8 des Kärntner Pflege- und Betreuungsgesetzes. -/
  | mobilerDienst
  /-- Betreuungskraft nach dem Hausbetreuungsgesetz oder Personenbetreuung nach der Gewerbeordnung 1994. -/
  | personenbetreuung
  /-- Eine Stelle, die § 6 Abs 1 Z 2 nicht nennt. -/
  | andere
  deriving DecidableEq, Repr

/-- Zuständigkeit der Patientenanwaltschaft nach § 1 Abs 1 (Beschwerden nach § 2b Abs 1 Z 1 bei Krankenanstalten und bei Ärzten
und Zahnärzten der Kammern für Kärnten). `ja` für die genannten Stellen, `offen` für die übrigen (der Text sagt dazu nichts).
Vor dem Stichtag `offen`. Der Tag `d` ist der Tag des Vorgangs. Stelle: § 1 Abs 1. -/
def patientenZustaendig (d : Datum) (s : Stelle) : Wertung :=
  if Datum.lt d fassungStichtagPatient then .offen
  else match s with
    | .krankenanstalt => .ja
    | .arzt => .ja
    | .zahnarzt => .ja
    | .andere => .offen

/-- Zuständigkeit der Pflegeanwaltschaft nach § 4 Abs 1 und 2: Pflegebedürftige Personen sind erfasst, außer die Pflege fällt in
eine der drei Ausnahmen. Die Ausnahmen sind (1) die Pflege von Personen in Einrichtungen nach § 1 Abs 1 und 2 KAO 1999
(`inKrankenanstalt`), (2) Menschen mit Behinderung nach § 2 Abs 1 und 2 des Kärntner Chancengleichheitsgesetzes (`behinderung`),
(3) die Pflege nach dem Kärntner Jugendwohlfahrtsgesetz (`jugendwohlfahrt`). Alle vier Tatsachen sind Eingaben.
`nein`, wenn eine Ausnahme sicher gilt; `offen`, wenn sie unklar ist. Vor dem Stichtag `offen`. Stelle: § 4 Abs 1 und 2. -/
def pflegeanwaltZustaendig (d : Datum) (pflegebeduerftig inKrankenanstalt behinderung jugendwohlfahrt : Wertung) : Wertung :=
  if Datum.lt d fassungStichtagPatient then .offen
  else Wertung.und pflegebeduerftig
    (Wertung.nicht (Wertung.oder inKrankenanstalt (Wertung.oder behinderung jugendwohlfahrt)))

/-- Beschwerden über die Pflege nach § 6 Abs 1 Z 2: „in Angelegenheiten der Pflege“ ist der Oberbegriff, die Aufzählung nennt Beispiele
(„insbesondere“). Daher gilt für jede Pflegestelle derselbe Maßstab wie in § 4 Abs 2. Stelle: § 6 Abs 1 Z 2 und § 4 Abs 2. -/
def pflegeBeschwerdeZustaendig (d : Datum) (s : Pflegestelle) (pflegebeduerftig inKrankenanstalt behinderung jugendwohlfahrt : Wertung) :
    Wertung :=
  match s with
  | .heim => pflegeanwaltZustaendig d pflegebeduerftig inKrankenanstalt behinderung jugendwohlfahrt
  | .mobilerDienst => pflegeanwaltZustaendig d pflegebeduerftig inKrankenanstalt behinderung jugendwohlfahrt
  | .personenbetreuung => pflegeanwaltZustaendig d pflegebeduerftig inKrankenanstalt behinderung jugendwohlfahrt
  | .andere => pflegeanwaltZustaendig d pflegebeduerftig inKrankenanstalt behinderung jugendwohlfahrt

/-- Geburt am 1. Jänner: ob das Lebensjahr am Ende des Vortags oder am Anfang des Geburtstags vollendet ist, ist eine Lesart (Kopf). -/
def vollendungAmVortagStrittig (geburt : Datum) : Bool :=
  geburt.monat = 1 ∧ geburt.tag = 1

/-- Ende der Bestellung der Pflegeanwaltschaft nach § 5 Abs 4 lit c: „mit Ablauf jenes Jahres, in dem der (die) Pflegeanwalt“ das
65. Lebensjahr vollendet. Im Jahr `geburt.jahr + 65` ist die Person noch im Amt (bis 31. Dezember), ab dem Jahr `geburt.jahr + 66`
ist sie nicht mehr im Amt: `ja`. `nein` bedeutet nur „nicht durch das Alter beendet“. Vor dem Stichtag `offen`. Bei Geburt am
1. Jänner ist offen, ob das Lebensjahr am Ende des Vortags oder am Anfang des Geburtstags vollendet ist (Lesart; das Jahr des
Ablaufs wechselt dann), daher `offen` (`Grundlagen/Lebensalter`, Kopf; Vollendung am Vortag und Geburtstag).
Stelle: § 5 Abs 4 lit c. -/
def pflegeanwaltAltersEnde (d geburt : Datum) : Wertung :=
  if Datum.lt d fassungStichtagPflegeanwalt then .offen
  else if vollendungAmVortagStrittig geburt then .offen
  else if geburt.jahr + 66 ≤ d.jahr then .ja else .nein

/-- **Beispiel (Jahresende):** Wer am 10. März 1961 geboren ist, vollendet das 65. Lebensjahr im Jahr 2026. Am 31. Dezember 2026 ist
er noch im Amt (`nein`), am 1. Jänner 2027 nicht mehr (`ja`). -/
theorem beispiel_altersende_jahresende :
    pflegeanwaltAltersEnde ⟨2026, 12, 31⟩ ⟨1961, 3, 10⟩ = .nein ∧
      pflegeanwaltAltersEnde ⟨2027, 1, 1⟩ ⟨1961, 3, 10⟩ = .ja := by
  decide +kernel

/-- Nach dem Stichtag gilt: Liegt der Tag im Jahr, in dem die Person 65 wird, oder davor, ist sie durch das Alter noch nicht beendet.
Der Satz gilt für jeden Tag ab dem Stichtag; der Geburtstag selbst spielt keine Rolle. -/
theorem altersende_erst_nach_jahr (d geburt : Datum)
    (hs : Datum.lt d fassungStichtagPflegeanwalt = false) (hj : d.jahr ≤ geburt.jahr + 65)
    (hgeb : vollendungAmVortagStrittig geburt = false) :
    pflegeanwaltAltersEnde d geburt = .nein := by
  unfold pflegeanwaltAltersEnde
  have hnicht : ¬ (geburt.jahr + 66 ≤ d.jahr) := by omega
  simp [hs, hgeb, hnicht]

/-- **Beispiel (1. Jänner):** Bei Geburt am 1. Jänner 1962 hängt das Ende des 65. Lebensjahres an der Lesart (Ablauf des Vortags oder
Anfang des Geburtstags); die Antwort ist deshalb `offen`. Am 2. Jänner 1962 geboren, endet das Amt mit Ablauf des Jahres 2027 (`nein`
am 31. Dezember 2027, `ja` am 1. Jänner 2028), gleich nach beiden Lesarten. -/
theorem beispiel_altersende_erster_januar :
    pflegeanwaltAltersEnde ⟨2027, 1, 1⟩ ⟨1962, 1, 1⟩ = .offen ∧
      pflegeanwaltAltersEnde ⟨2027, 12, 31⟩ ⟨1962, 1, 2⟩ = .nein ∧
      pflegeanwaltAltersEnde ⟨2028, 1, 1⟩ ⟨1962, 1, 2⟩ = .ja := by
  decide +kernel

/-- **Beispiel (Ausnahme):** Eine pflegebedürftige Person, die in einer Krankenanstalt gepflegt wird, fällt aus der Zuständigkeit
der Pflegeanwaltschaft heraus (`nein`). Ohne diese Ausnahme ist sie zuständig (`ja`). Eine Ausnahme, die unklar ist, lässt die Antwort
`offen`. -/
theorem beispiel_pflege_ausnahme :
    pflegeanwaltZustaendig ⟨2026, 12, 29⟩ .ja .ja .nein .nein = .nein ∧
      pflegeanwaltZustaendig ⟨2026, 12, 29⟩ .ja .nein .nein .nein = .ja ∧
      pflegeanwaltZustaendig ⟨2026, 12, 29⟩ .ja .offen .nein .nein = .offen := by
  decide +kernel

/-- Eine sicher geltende Ausnahme schließt aus, wie auch die Pflegebedürftigkeit und die übrigen Ausnahmen stehen. -/
theorem pflegeanwalt_ausnahme_schliesst_aus (d : Datum) (p a b c : Wertung)
    (hs : Datum.lt d fassungStichtagPatient = false) (ha : a = .ja) :
    pflegeanwaltZustaendig d p a b c = .nein := by
  subst ha
  unfold pflegeanwaltZustaendig
  simp only [hs, Bool.false_eq_true, ite_false]
  cases p <;> cases b <;> cases c <;> rfl

/-- **Beispiel (Stelle):** Eine Krankenanstalt und ein Arzt der Kammer sind nach § 1 Abs 1 zuständig; eine nicht genannte Stelle ist
`offen`. Am 31. August 2025 ist die Antwort noch `offen`, weil die frühere Fassung nicht gelesen ist. -/
theorem beispiel_patient_stelle :
    patientenZustaendig ⟨2026, 12, 29⟩ .krankenanstalt = .ja ∧
      patientenZustaendig ⟨2026, 12, 29⟩ .arzt = .ja ∧
      patientenZustaendig ⟨2026, 12, 29⟩ .andere = .offen ∧
      patientenZustaendig ⟨2025, 8, 31⟩ .krankenanstalt = .offen := by
  decide +kernel

/-- **Beispiel (Beschwerde):** Beschwerden über ein Kärntner Heim sind bei Pflegebedürftigkeit ohne Ausnahme zuständig (`ja`). Eine
eine andere Pflegestelle folgt demselben Maßstab (`ja`). -/
theorem beispiel_pflege_beschwerde :
    pflegeBeschwerdeZustaendig ⟨2026, 12, 29⟩ .heim .ja .nein .nein .nein = .ja ∧
      pflegeBeschwerdeZustaendig ⟨2026, 12, 29⟩ .andere .ja .nein .nein .nein = .ja := by
  decide +kernel

end AustrianLawLean.KrntPPAG.Anwaltschaft

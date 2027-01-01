import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Kärntner Patienten- und Pflegeanwaltschaftsgesetz: Zuständigkeit, Ausnahmen der Pflegeanwaltschaft, Amtsende mit 65, Kosten (§ 1, § 4 Abs 2, § 5 Abs 4 lit c, § 6 Abs 1 Z 2, § 8)

Keine Rechtsauskunft. Siehe README.

Gesetzesnummer 10000127 (Kärnten). Wortlaut: RIS, Fassung in Kraft am 1. Jänner 2027 (Abruf 31. Dezember 2026, Stand im Nachtabruf).

Fassung: Gesetzesnummer `10000127`: § 1 (`LKT40020478`), § 2b (`LKT40009841`), § 4 (`LKT40020479`), § 5 (`LKT40009843`), § 6 (`LKT40017364`),
§ 8 (`LKT40009846`).

**Fassungen.** § 1 und § 4 gelten in dieser Fassung seit 1. September 2025; die frühere
Fassung (bis 31. August 2025) ist nicht gelesen. Vor dem 1. September 2025 antworten die Funktionen
deshalb `offen`. § 5 gilt seit 1. Mai 2014 (ebenso § 8 in der gelesenen Fassung); die Fassung 2009 bis 2014 ist nicht verglichen, der
Stichtag 1. Mai 2014 ist die Grenze der Antwort. § 6 Abs 1 Z 2 gilt seit 1. Jänner 2023; hier wirkt der Stichtag des
Gesetzes nicht, die Beschwerdefunktion nimmt den Stichtag von § 4 (1. September 2025), weil sie dessen Ausnahmen verwendet.

**Zählweise.** Die Bestellung der Pflegeanwaltschaft endet nach § 5 Abs 4 lit c „mit Ablauf jenes Jahres“, in dem die Person das
65. Lebensjahr vollendet. Am 31. Dezember dieses Jahres ist sie noch im Amt, am 1. Jänner danach nicht mehr. Gerechnet wird nach
Kalenderjahren, nicht nach Geburtstagen. Das Ende durch Ablauf der Dauer, Abberufung, Verzicht oder Tod ist nicht Gegenstand der
Funktion.

**Annahmen der Aufrufe.** Die Tatsachen (Pflegebedürftigkeit, Unterbringung in einer Krankenanstalt, Behinderung, Jugendwohlfahrt,
Geburtsdatum, Art der Stelle) sind Eingaben und müssen angegeben werden. Die Wertungen mit `offen` bleiben offen, bis sie entschieden sind.

## Rechtsprechung

Suche nach dem Titel ‚Kärntner Patienten- und Pflegeanwaltschaftsgesetz‘ im RIS (Vwgh, Lvwg, Vfgh) ergab keinen Rechtssatz (Stand 31. Dezember 2026).

## Geltungsbeginn

Die Funktionen mit Datum nehmen den Tag des Vorgangs (`d`) und antworten vor dem Stichtag `offen`: 1. September 2025 für § 1 und § 4,
1. Mai 2014 für § 5 und § 8.

## Befunde

* **Die Anwaltschaften sind kostenlos** (`kostenlos`): § 8 Abs 1 nimmt die Inanspruchnahme beider Anwaltschaften aus den Kosten aus, Abs 2 von den Landesverwaltungsabgaben.
* **Die Pflegeanwaltschaft ist nicht für alle pflegebedürftigen Personen da** (`pflegeanwaltZustaendig`): Wer in einer Krankenanstalt
  nach § 1 Abs 1 oder 2 KAO 1999 gepflegt wird, fällt sicher heraus, ebenso Menschen mit Behinderung nach dem Chancengleichheitsgesetz
  und die Pflege nach dem Jugendwohlfahrtsgesetz. Die Patientenanwaltschaft nimmt dagegen die Beschwerden über dieselben Krankenanstalten
  entgegen (`patientenZustaendig`).
* **Eine sichere Ausnahme entscheidet** (`pflegeanwalt_ausnahme_schliesst_aus`): Steht die Ausnahme der Krankenanstalt fest, ist die Antwort `nein`,
  gleich wie die übrigen Tatsachen stehen. Der Satz ist nur für diese Ausnahme bewiesen; Behinderung und Jugendwohlfahrt folgen derselben Verknüpfung.
* **Das Alter wirkt am Jahresende** (`altersende_erst_nach_jahr`): Ein Pflegeanwalt, der im Jahr 2026 65 wird, ist am 31. Dezember 2026
  durch das Alter noch nicht ausgeschieden. Bei Geburt am 1. Jänner ist das Jahr `geburt.jahr + 65` offen.
* **Eine Stelle, die § 1 Abs 1 nicht nennt, ist `offen`** (`andere`): Der Text sagt dazu nichts, also keine Antwort „nein“.

## Nicht modelliert

* § 5 Abs 4 lit a, b und d: andere Gründe für das Ende der Bestellung.
* § 6 Abs 2 bis 7: Befugnisse und Pflichten der Pflegeanwaltschaft.
* § 2, § 2a, § 3: Bestellung und Abberufung der Patientenanwaltschaft.
* § 7: Tätigkeitsbericht, ohne festen Tag; § 9: Verweisungen auf Bundesgesetze.
* Die übrigen Sätze der §§ 1, 2b, 4, 5, 6 und 8 stehen mit Grund unter den Definitionen.

-/

-- Modultabelle: §§ 1, 4 Abs 2, 5 Abs 4 lit c, 6 Abs 1 Z 2, 8 Kärntner Patienten- und Pflegeanwaltschaftsgesetz (Zuständigkeit, Ausnahmen, Amtsende mit 65, Beschwerden, Kostenfreiheit) | `pflegeanwalt_ausnahme_schliesst_aus`, `altersende_erst_nach_jahr`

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

/-- Zuständigkeit der Patientenanwaltschaft nach § 1 Abs 1 (Beschwerden nach § 2b Abs 1 Z 1 bei Krankenanstalten und bei Ärzten
und Zahnärzten der Kammern für Kärnten). `ja` für die genannten Stellen, `offen` für die übrigen (der Text sagt dazu nichts).
Vor dem Stichtag `offen`. Der Tag `d` ist der Tag des Vorgangs. Stelle: § 1 Abs 1.
    @key 10000127/p1@LKT40020478/abs1
    @key 10000127/p2b@LKT40009841/abs1/z1 -/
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
`nein`, wenn eine Ausnahme sicher gilt; `offen`, wenn sie unklar ist. Vor dem Stichtag `offen`. Stelle: § 4 Abs 1 und 2.
    @key 10000127/p4@LKT40020479/abs1
    @key 10000127/p4@LKT40020479/abs2 -/
def pflegeanwaltZustaendig (d : Datum) (pflegebeduerftig inKrankenanstalt behinderung jugendwohlfahrt : Wertung) : Wertung :=
  if Datum.lt d fassungStichtagPatient then .offen
  else Wertung.und pflegebeduerftig
    (Wertung.nicht (Wertung.oder inKrankenanstalt (Wertung.oder behinderung jugendwohlfahrt)))

/-- Beschwerden über die Pflege nach § 6 Abs 1 Z 2: „in Angelegenheiten der Pflege“ (`pflegeangelegenheit`). Die genannten Stellen
(Heime, mobile Dienste, Personenbetreuung) sind Beispiele („insbesondere“) und daher keine Eingabe; es gilt derselbe Personenkreis
wie in § 4 Abs 2. Stelle: § 6 Abs 1 Z 2 und § 4 Abs 2.
    @key 10000127/p6@LKT40017364/abs1/z2 -/
def pflegeBeschwerdeZustaendig (d : Datum) (pflegeangelegenheit pflegebeduerftig inKrankenanstalt behinderung jugendwohlfahrt : Wertung) :
    Wertung :=
  Wertung.und pflegeangelegenheit (pflegeanwaltZustaendig d pflegebeduerftig inKrankenanstalt behinderung jugendwohlfahrt)

/-- Geburt am 1. Jänner: ob das Lebensjahr am Ende des Vortags oder am Anfang des Geburtstags vollendet ist, ist eine Lesart (Kopf). -/
def vollendungAmVortagStrittig (geburt : Datum) : Bool :=
  geburt.monat = 1 ∧ geburt.tag = 1

/-- Ende der Bestellung der Pflegeanwaltschaft nach § 5 Abs 4 lit c: „mit Ablauf jenes Jahres, in dem der (die) Pflegeanwalt“ das
65. Lebensjahr vollendet. Im Jahr `geburt.jahr + 65` ist die Person noch im Amt (bis 31. Dezember), ab dem Jahr `geburt.jahr + 66`
ist sie nicht mehr im Amt: `ja`. `nein` bedeutet nur ‚nicht durch das Alter beendet‘. Vor dem Stichtag `offen`. Bei Geburt am
1. Jänner ist offen, ob das Lebensjahr am Ende des Vortags oder am Anfang des Geburtstags vollendet ist (Lesart; das Jahr des
Ablaufs wechselt dann), daher `offen` im Jahr `geburt.jahr + 65`, in dem die beiden Lesarten auseinandergehen (`Grundlagen/Lebensalter`, Kopf; Vollendung am Vortag und Geburtstag).
Stelle: § 5 Abs 4 lit c.
    @key 10000127/p5@LKT40009843/abs4/litc -/
def pflegeanwaltAltersEnde (d geburt : Datum) : Wertung :=
  if Datum.lt d fassungStichtagPflegeanwalt then .offen
  else if vollendungAmVortagStrittig geburt && d.jahr == geburt.jahr + 65 then .offen
  else if geburt.jahr + 66 ≤ d.jahr then .ja else .nein

/-- § 8 Abs 1 Satz 1 und Abs 2: Die Inanspruchnahme der Patientenanwaltschaft und der Pflegeanwaltschaft ist kostenlos und von den
Landesverwaltungsabgaben befreit. Vor dem 1. Mai 2014 (Fassung nicht gelesen) `offen`.
    @key 10000127/p8@LKT40009846/abs1/satz1
    @key 10000127/p8@LKT40009846/abs2 -/
def kostenlos (d : Datum) : Wertung :=
  if Datum.lt d fassungStichtagPflegeanwalt then .offen else .ja

/-- **Beispiel (Kosten):** Seit 1. Mai 2014 kostenlos, davor ungelesen (`offen`). -/
theorem beispiel_kostenlos : kostenlos ⟨2014, 5, 1⟩ = .ja ∧ kostenlos ⟨2026, 12, 29⟩ = .ja ∧ kostenlos ⟨2014, 4, 30⟩ = .offen := by
  decide +kernel

/-- **Beispiel (weitere Ausnahmen):** Behinderung nach dem Chancengleichheitsgesetz und Jugendwohlfahrt schließen jede für sich aus; ohne
Pflegebedürftigkeit gibt es keine Zuständigkeit. Am 1. September 2025 gilt die Fassung, am Vortag noch nicht. -/
theorem beispiel_pflege_weitere_ausnahmen :
    pflegeanwaltZustaendig ⟨2025, 9, 1⟩ .ja .nein .ja .nein = .nein ∧
      pflegeanwaltZustaendig ⟨2025, 9, 1⟩ .ja .nein .nein .ja = .nein ∧
      pflegeanwaltZustaendig ⟨2025, 9, 1⟩ .nein .nein .nein .nein = .nein ∧
      pflegeanwaltZustaendig ⟨2025, 9, 1⟩ .ja .nein .nein .nein = .ja ∧
      pflegeanwaltZustaendig ⟨2025, 8, 31⟩ .ja .nein .nein .nein = .offen ∧
      patientenZustaendig ⟨2025, 9, 1⟩ .zahnarzt = .ja ∧
      patientenZustaendig ⟨2025, 8, 31⟩ .zahnarzt = .offen := by
  decide +kernel

/-- **Beispiel (Grenze des § 5):** Die Altersregel gilt ab 1. Mai 2014; am Vortag ist die Antwort `offen`. -/
theorem beispiel_altersende_stichtag :
    pflegeanwaltAltersEnde ⟨2014, 5, 1⟩ ⟨1940, 6, 1⟩ = .ja ∧ pflegeanwaltAltersEnde ⟨2014, 4, 30⟩ ⟨1940, 6, 1⟩ = .offen := by
  decide +kernel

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
      pflegeanwaltAltersEnde ⟨2028, 1, 1⟩ ⟨1962, 1, 1⟩ = .ja ∧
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

/-- **Beispiel (Beschwerde):** Eine Beschwerde in Angelegenheiten der Pflege einer pflegebedürftigen Person ohne Ausnahme ist erfasst
(`ja`); ohne Bezug zur Pflege ist sie es nicht (`nein`). -/
theorem beispiel_pflege_beschwerde :
    pflegeBeschwerdeZustaendig ⟨2026, 12, 29⟩ .ja .ja .nein .nein .nein = .ja ∧
      pflegeBeschwerdeZustaendig ⟨2026, 12, 29⟩ .nein .ja .nein .nein .nein = .nein := by
  decide +kernel

/-! Stellen ohne eigenes Modell:

@nicht-modelliert 10000127/p1@LKT40020478/abs2: Beratung und Information der Patientinnen und Patienten, Grenze die Verschwiegenheit; Pflicht der Stelle ohne eigene Rechnung.
@nicht-modelliert 10000127/p1@LKT40020478/abs3: Weisungsfreiheit; Organisationsregel.
@nicht-modelliert 10000127/p1@LKT40020478/abs4-5: Unterrichtungsrecht der Landesregierung und Fachaufsicht der Bediensteten; Organisation.
@nicht-modelliert 10000127/p1@LKT40020478/abs6: Personal und Räume; Pflicht des Landes.
@nicht-modelliert 10000127/p1@LKT40020478/abs7: Geheimhaltung der Stelle; Pflicht der Bediensteten, für Betroffene ohne eigene Frist.
@nicht-modelliert 10000127/p2b@LKT40009841/abs1/satz1: Einleitung der Aufgabenliste.
@nicht-modelliert 10000127/p2b@LKT40009841/abs1/z2-7: Vermittlung, Härtefälle, Begutachtung, Information, Stellungnahmen und Patientenverfügungen; Aufgaben ohne eigene Rechnung.
@nicht-modelliert 10000127/p2b@LKT40009841/abs2: Auskunfts- und Einsichtspflichten der Landes- und Gemeindeorgane; für Betroffene ohne eigene Folge.
@nicht-modelliert 10000127/p2b@LKT40009841/abs3-5: Einladung zur Stellungnahme und Zusammenarbeit; Verfahren ohne Frist.
@nicht-modelliert 10000127/p2b@LKT40009841/abs6-8: Betreten von Räumen, Sprechstunden und anonyme Inanspruchnahme; Befugnisse ohne Bedingung.
@nicht-modelliert 10000127/p4@LKT40020479/abs3-7: Weisungsfreiheit, Aufsicht, Ausstattung und Geheimhaltung wie bei der Patientenanwaltschaft.
@nicht-modelliert 10000127/p5@LKT40009843/abs1-3: Bestellung auf fünf Jahre, Wiederbestellung, Befähigung und Ausschreibung; die Dauer hat keinen im Gesetz genannten Beginn.
@nicht-modelliert 10000127/p5@LKT40009843/abs4/satz1: Einleitung der Aufzählung der Endigungsgründe.
@nicht-modelliert 10000127/p5@LKT40009843/abs4/lita: Ablauf der Bestellungsdauer; der Beginn ist keine Eingabe des Gesetzes.
@nicht-modelliert 10000127/p5@LKT40009843/abs4/litb: Ende mit der Abberufung; folgt aus Abs 5.
@nicht-modelliert 10000127/p5@LKT40009843/abs4/litd: Verzicht und Tod; Ende ohne Bedingung.
@nicht-modelliert 10000127/p5@LKT40009843/abs5: Abberufung mit Bescheid bei Wegfall der Eignung oder grober Pflichtverletzung; Wertung der Landesregierung.
@nicht-modelliert 10000127/p6@LKT40017364/abs1/satz1: Einleitung der Aufgabenliste.
@nicht-modelliert 10000127/p6@LKT40017364/abs1/z1: Beratung; Aufgabe ohne eigene Rechnung.
@nicht-modelliert 10000127/p6@LKT40017364/abs1/z3-6: Vermittlung, Information, Begutachtung, Stellungnahmen; Aufgaben ohne Frist.
@nicht-modelliert 10000127/p6@LKT40017364/abs2-4: Unterstützungs-, Einsichts- und Einladungspflichten; Verfahren ohne Frist.
@nicht-modelliert 10000127/p6@LKT40017364/abs5-7: Betreten von Heimen, Einsicht nur mit Zustimmung, Sprechstunden und anonyme Inanspruchnahme; Befugnisse der Stelle.
@nicht-modelliert 10000127/p8@LKT40009846/abs1/satz2: Den Aufwand trägt das Land; Kostenverteilung ohne Folge für Betroffene.
-/

end AustrianLawLean.KrntPPAG.Anwaltschaft

import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.StmkKBBG.Gruppen

/-!
# Steiermärkisches Kinderbildungs- und -betreuungsgesetz 2019: Personal (§§ 17, 19, 24 und 26)

Keine Rechtsauskunft. Siehe README.

Wortlaut aus dem RIS, Gesetzesnummer 20001503, abgerufen am 27. 12. 2026, CC BY 4.0. Dokumentnummern: § 17 LST40031007,
§ 19 LST40036578, § 24 LST40031559, § 26 LST40031011.

§ 17 Abs 1: In jeder Gruppe mindestens zwei Personen, „von denen eine dem pädagogischen Fachpersonal und die weitere Person
dem pädagogischen Hilfspersonal angehören muss. Während der Öffnungszeiten, in denen höchstens sieben Kinder anwesend
sind, ausgenommen Kinderkrippen,“ genügt eine Elementarpädagogin oder Erzieherin; „Kinder unter drei Jahren sind dabei
doppelt zu zählen“.

§ 17 Abs 3 lit. a (Kinderkrippen): „für bis zu drei Kinder mindestens eine Elementarpädagogin/ein Elementarpädagoge, ab dem
vierten Kind mindestens eine zusätzliche Person aus dem pädagogischen Hilfspersonal und ab dem zwölften Kind zusätzlich
mindestens eine weitere Person“; Kinder von 0 bis 2 Jahren mit dem Faktor 1,5, angefangene Zahl aufgerundet. lit. b:
im Kindergarten bei einer Kinderzahl über der Höchstzahl „und fehlender Genehmigung einer Überschreitung mindestens eine
weitere Kinderbetreuerin“. lit. d: Kinderhäuser mindestens drei Personen.

§ 19 Abs 1: Leiterin mit „mindestens zweijähriger Verwendung im einschlägigen Fachdienst“; Abs 4 Freistellung: „pro
Halbtagsgruppe zwei Wochenstunden“, „pro Ganztags- und erweiterter Ganztagsgruppe vier Wochenstunden“, „insgesamt bis zum
Höchstausmaß eines Vollzeitbeschäftigungsverhältnisses“. Abs 2: gemeinsame Leitung an verschiedenen Standorten „höchstens
acht Gruppen an maximal zwei Standorten“, mit Bewilligung „höchstens 12 Gruppen an maximal drei Standorten“.

§ 24 Abs 2: Vertretung, wenn „die Dauer der Abwesenheit“ einer Elementarpädagogin oder Kinderbetreuerin „den Zeitraum von
sechs Wochen übersteigt“; in den sechs Wochen in Kindergärten mindestens zwei Personen je Gruppe.

§ 26 Abs 1: Fortbildung „im Ausmaß von mindestens drei Tagen je Betriebsjahr“.

## Geltungsbeginn

§ 17 und § 26 in der modellierten Fassung seit 11. September 2023 (§ 69a Abs 4), § 24 seit 13. Dezember 2023
(Abs 5), § 19 seit 14. September 2026 (Abs 11). Für frühere Stichtage antworten die Funktionen `none`; die früheren
Fassungen sind nicht verglichen. Eine Abweichung nach § 17 Abs 6 mit Bewilligung der Landesregierung ist die Eingabe
`bewilligt`.

## Lesarten

* **„Ab dem vierten Kind“, „ab dem zwölften Kind“** sind die gewichteten Kinder (Faktor 1,5, aufgerundet); ob die Schwelle
  nach dem Gewicht oder nach Köpfen zählt, sagt lit. a mit „Kinder von 0 bis 2 Jahren sind dabei mit dem Faktor 1,5 zu
  bewerten“ für das Gewicht.
* **Krippe mit bis zu drei Kindern.** Abs 1 verlangt in jeder Gruppe zwei Personen und nimmt die Krippe von der Ausnahme für
  höchstens sieben Kinder aus; Abs 3 lit. a verlangt „für bis zu drei Kinder mindestens eine Elementarpädagogin/ein
  Elementarpädagoge“ und die zusätzliche Person erst „ab dem vierten Kind“. Ob dort eine Pädagogin allein genügt, lässt das
  Modell offen (`none`).
* **„Höchstens sieben Kinder“** mit Doppelzählung der unter Dreijährigen.
* **Kinderhäuser** verlangen drei Personen während der ganzen Öffnungszeit (lit. d); die Ein-Personen-Regel des Abs 1
  Satz 2 wendet das Modell dort nicht an.
* **Gemeinsame Leitung.** Die Grenzen des § 19 Abs 2 gelten nur, wenn die Einrichtungen „nicht am selben Standort“ liegen.
* **Freizustellende Stunden.** Die Zahl ist die Summe je Gruppe, begrenzt durch das Vollzeitausmaß (Eingabe).

## Rechtsprechung

Abgefragt am 27. 12. 2026 (Norm ‚Kinderbildungs- und -betreuungsgesetz‘ und ‚StKBBG‘): keine Entscheidung zu §§ 17, 19, 24,
26.

## Befunde

* Zehn Krippenkinder im Alter bis 2 zählen als 15: Der Schlüssel verlangt eine Pädagogin und zwei Hilfskräfte (die
  Höchstzahl von 14 ist damit überschritten, `Gruppen.krippeZulaessig`).

## Nicht modelliert

* Abweichungen in Modellversuchen (§ 62) und die besonderen Regeln für Heilpädagogische Kindergärten und Horte.
* Für die Nachmittagsbetreuung gelten §§ 12, 14, 15, 19 und 20 nicht (§ 55 Abs 1); die Funktionen prüfen die
  Einrichtungsart nicht.
* § 17 Abs 2, 3 lit. c, e und f (Beschäftigungsausmaß, Vorbereitungszeiten, Hort, Alterserweiterte Gruppen über die Grundregel
  hinaus, Heilpädagogische Einrichtungen), Abs 4 (Vertretung an Randzeiten), Abs 5.
* § 24 Abs 2 Satz 2 (in den sechs Wochen mindestens zwei Personen je Gruppe in Kindergärten) und § 55 Abs 2
  (Vertretung in der Nachmittagsbetreuung).
* § 19 Abs 3 und die Fortsetzung von Abs 4 (Kinderbetreuerin statt Freistellung), § 24 Abs 1 und 3.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 17, 19, 24 und 26 StKBBG 2019 (Steiermark): Personal je Gruppe, Krippenschlüssel, Leitung und Freistellung, gemeinsame Leitung, Vertretung ab sechs Wochen, drei Fortbildungstage | `krippe_personal`, `leitung_grenzen`

namespace AustrianLawLean.StmkKBBG.Personal

open AustrianLawLean.Grundlagen
open AustrianLawLean.StmkKBBG.Gruppen (krippenZahl)

/-- Fassung ab 11. September 2023 (§§ 17 und 26). -/
def ab2023 (stichtag : Datum) : Bool := Datum.le ⟨2023, 9, 11⟩ stichtag

/-- § 17 Abs 1 Satz 2: Genügt eine Pädagogin (oder Erzieherin) allein? Nur außerhalb von Krippe und Kinderhaus, wenn
höchstens sieben Kinder anwesend sind (unter drei doppelt). -/
def einePersonGenuegt (stichtag : Datum) (krippeOderKinderhaus : Bool) (aeltere unterDrei : Nat) : Option Bool :=
  if !ab2023 stichtag then none else some (!krippeOderKinderhaus && decide (aeltere + 2 * unterDrei ≤ 7))

/-- Einrichtungsarten des § 17 Abs 3 ohne Krippe (eigene Funktion) und Heilpädagogik. -/
inductive Art where
  | kindergarten
  | hort
  | alterserweitert
  | kinderhaus
  deriving DecidableEq, Repr

/-- § 17 Abs 1 und 3 lit. b bis e: Sind `paedagogen` Fachpersonen und `hilfen` Hilfspersonen in der Gruppe ausreichend?
Kinderhaus: mindestens eine Fachperson und zwei Hilfspersonen. Sonst je eine, oder bei höchstens sieben Kindern eine
Fachperson; im Kindergarten über der Höchstzahl ohne Genehmigung (`ueberOhneGenehmigung`) eine weitere Hilfsperson;
Ist die Regel nicht erfüllt, aber eine Abweichung nach Abs 6 `bewilligt`, ist
das Ergebnis `none`: Wie weit sie reicht, steht im Bescheid. -/
def gruppePersonal (stichtag : Datum) (art : Art) (aeltere unterDrei paedagogen hilfen : Nat)
    (ueberOhneGenehmigung bewilligt : Bool) : Option Bool :=
  if !ab2023 stichtag then none
  else
  let regel :=
    match art with
    | .kinderhaus => decide (1 ≤ paedagogen ∧ 2 ≤ hilfen)
    | .kindergarten =>
      if ueberOhneGenehmigung then decide (1 ≤ paedagogen ∧ 2 ≤ hilfen)
      else decide (1 ≤ paedagogen ∧ 1 ≤ hilfen) || (decide (1 ≤ paedagogen) && decide (aeltere + 2 * unterDrei ≤ 7))
    | _ => decide (1 ≤ paedagogen ∧ 1 ≤ hilfen) || (decide (1 ≤ paedagogen) && decide (aeltere + 2 * unterDrei ≤ 7))
  if regel then some true else if bewilligt then none else some false

/-- § 17 Abs 3 lit. a: Mindestzahl Hilfspersonen in der Krippe zur Pädagogin: nach der gewichteten Kinderzahl keine bis drei,
ab dem vierten Kind eine, ab dem zwölften zwei. -/
def krippenHilfen (aeltere klein : Nat) : Nat :=
  if krippenZahl aeltere klein ≤ 3 then 0 else if krippenZahl aeltere klein ≤ 11 then 1 else 2

/-- § 17 Abs 3 lit. a mit Abs 1: Personal der Krippe ausreichend? Mindestens zwei Personen (Abs 1), eine Pädagogin und die
Hilfskräfte nach lit. a. Nicht erfüllt, aber `bewilligt` (Abs 6): `none`. Ebenso `none`, wenn bei bis zu drei (gewichteten)
Kindern eine Pädagogin allein da ist: lit. a verlangt dort keine Hilfskraft, Abs 1 schon (‚Lesarten‘ im Kopf). -/
def krippePersonalGenug (stichtag : Datum) (aeltere klein paedagogen hilfen : Nat) (bewilligt : Bool) : Option Bool :=
  if !ab2023 stichtag then none
  else if decide (1 ≤ paedagogen ∧ 1 ≤ hilfen ∧ krippenHilfen aeltere klein ≤ hilfen) then some true
  else if bewilligt || decide (1 ≤ paedagogen ∧ krippenHilfen aeltere klein = 0) then none
  else some false

/-- § 19 Abs 1: Bestellung als Leiterin mit mindestens zwei Jahren (24 Monaten) im Fachdienst, außer die Landesregierung
bewilligt eine Unterschreitung. Geprüft werden nur die Monate; dass die Person „aus dem Stand des Gruppen führenden
Personals“ kommt, ist vorausgesetzt. `none` vor dem 14. September 2026. -/
def leiterEignung (stichtag : Datum) (fachdienstMonate : Nat) (unterschreitungBewilligt : Bool) : Option Bool :=
  if Datum.lt stichtag ⟨2026, 9, 14⟩ then none
  else some (decide (24 ≤ fachdienstMonate) || unterschreitungBewilligt)

/-- § 19 Abs 4: Wochenstunden Freistellung der Leitung: zwei je Halbtagsgruppe, vier je Ganztags- oder erweiterter Ganztagsgruppe
(beide in `ganztag`), höchstens ein
Vollzeitbeschäftigungsverhältnis (`vollzeit` Stunden). -/
def freistellungStunden (stichtag : Datum) (halbtag ganztag vollzeit : Nat) : Option Nat :=
  if Datum.lt stichtag ⟨2026, 9, 14⟩ then none else some (min (2 * halbtag + 4 * ganztag) vollzeit)

/-- § 19 Abs 2: gemeinsame Leitung mehrerer Einrichtungen: am selben Standort ohne Gruppengrenze; sonst höchstens acht
Gruppen an zwei Standorten in einem örtlichen Naheverhältnis (`nahe`), mit Bewilligung der Landesregierung zwölf an drei. -/
def gemeinsameLeitung (stichtag : Datum) (gruppen standorte : Nat) (nahe bewilligt : Bool) : Option Bool :=
  if Datum.lt stichtag ⟨2026, 9, 14⟩ then none
  else some (decide (standorte ≤ 1) || (nahe && decide (gruppen ≤ 8 ∧ standorte ≤ 2)) ||
    (bewilligt && decide (gruppen ≤ 12 ∧ standorte ≤ 3)))

/-- § 24 Abs 2: Muss die Erhalterin für eine Vertretung sorgen? Wenn von einer Abwesenheit von mehr als sechs Wochen (42
Tagen) auszugehen ist. -/
def vertretungPflicht (stichtag : Datum) (erwarteteTage : Nat) : Option Bool :=
  if Datum.lt stichtag ⟨2023, 12, 13⟩ then none else some (decide (42 < erwarteteTage))

/-- § 26 Abs 1: Fortbildung mindestens drei Tage je Betriebsjahr (ohne Reinigungs- und Hauspersonal); `kindernotfall`: der
Notfallkurs ist absolviert und regelmäßig aufgefrischt, `kinderschutz`: die Veranstaltung dieses Jahres. -/
def fortbildungErfuellt (stichtag : Datum) (tage : Nat) (kindernotfall kinderschutz : Bool) : Option Bool :=
  if !ab2023 stichtag then none else some (decide (3 ≤ tage) && kindernotfall && kinderschutz)

/-! ## Beispiele und Sätze -/

/-- Krippenschlüssel an den Schwellen: drei Kinder keine Hilfsperson, vier eine, elf eine, zwölf zwei; zehn Kleine sind
gewichtet 15. Eine Pädagogin allein: bei drei Kindern offen, bei vier zu wenig; ganz ohne Pädagogin immer zu wenig. -/
theorem krippe_personal :
    krippenHilfen 3 0 = 0 ∧ krippenHilfen 4 0 = 1 ∧ krippenHilfen 11 0 = 1 ∧ krippenHilfen 12 0 = 2 ∧
    krippenHilfen 0 10 = 2 ∧ krippenHilfen 0 2 = 0 ∧
    krippePersonalGenug ⟨2026, 12, 27⟩ 0 10 1 2 false = some true ∧
    krippePersonalGenug ⟨2026, 12, 27⟩ 0 10 1 1 false = some false ∧
    krippePersonalGenug ⟨2026, 12, 27⟩ 3 0 1 0 false = none ∧
    krippePersonalGenug ⟨2026, 12, 27⟩ 3 0 1 1 false = some true ∧
    krippePersonalGenug ⟨2026, 12, 27⟩ 4 0 1 0 false = some false ∧
    krippePersonalGenug ⟨2026, 12, 27⟩ 3 0 0 2 false = some false ∧
    krippePersonalGenug ⟨2023, 9, 10⟩ 3 0 1 1 false = none ∧
    krippePersonalGenug ⟨2026, 12, 27⟩ 0 10 1 0 true = none := by
  decide

/-- Sieben errechnete Kinder erlauben eine Pädagogin, acht nicht; in Krippe und Kinderhaus nie. Über der Höchstzahl ohne
Genehmigung braucht der Kindergarten eine zweite Hilfsperson. -/
theorem gruppe_personal_grenzen :
    einePersonGenuegt ⟨2026, 12, 27⟩ false 7 0 = some true ∧ einePersonGenuegt ⟨2026, 12, 27⟩ false 6 1 = some false ∧
    einePersonGenuegt ⟨2026, 12, 27⟩ false 5 1 = some true ∧ einePersonGenuegt ⟨2026, 12, 27⟩ true 1 0 = some false ∧
    gruppePersonal ⟨2026, 12, 27⟩ .kindergarten 20 0 1 1 false false = some true ∧
    gruppePersonal ⟨2026, 12, 27⟩ .kindergarten 20 0 2 0 false false = some false ∧
    gruppePersonal ⟨2026, 12, 27⟩ .kindergarten 25 0 1 1 true false = some false ∧
    gruppePersonal ⟨2026, 12, 27⟩ .kindergarten 25 0 1 2 true false = some true ∧
    gruppePersonal ⟨2026, 12, 27⟩ .kinderhaus 7 0 1 1 false false = some false ∧
    gruppePersonal ⟨2026, 12, 27⟩ .hort 7 0 1 0 false false = some true ∧
    gruppePersonal ⟨2023, 9, 10⟩ .hort 1 0 1 1 false false = none := by
  decide

/-- Leitung: zwei Jahre Fachdienst; Freistellung bis Vollzeit; an einem Standort ohne Grenze, sonst acht Gruppen an zwei,
zwölf an drei Standorten. -/
theorem leitung_grenzen :
    leiterEignung ⟨2026, 12, 27⟩ 24 false = some true ∧ leiterEignung ⟨2026, 12, 27⟩ 23 false = some false ∧
    freistellungStunden ⟨2026, 12, 27⟩ 2 3 40 = some 16 ∧ freistellungStunden ⟨2026, 12, 27⟩ 0 11 40 = some 40 ∧
    gemeinsameLeitung ⟨2026, 12, 27⟩ 9 1 false false = some true ∧
    gemeinsameLeitung ⟨2026, 12, 27⟩ 8 2 true false = some true ∧ gemeinsameLeitung ⟨2026, 12, 27⟩ 8 2 false false = some false ∧
    gemeinsameLeitung ⟨2026, 12, 27⟩ 9 2 true false = some false ∧
    gemeinsameLeitung ⟨2026, 12, 27⟩ 12 3 true true = some true ∧ gemeinsameLeitung ⟨2026, 12, 27⟩ 13 3 true true = some false ∧
    gemeinsameLeitung ⟨2026, 9, 13⟩ 1 1 false false = none := by
  decide

/-- Vertretung erst über sechs Wochen; drei Fortbildungstage mit Notfallkurs und Kinderschutz. -/
theorem vertretung_fortbildung :
    vertretungPflicht ⟨2026, 12, 27⟩ 42 = some false ∧ vertretungPflicht ⟨2026, 12, 27⟩ 43 = some true ∧
    fortbildungErfuellt ⟨2026, 12, 27⟩ 3 true true = some true ∧ fortbildungErfuellt ⟨2026, 12, 27⟩ 2 true true = some false ∧
    fortbildungErfuellt ⟨2026, 12, 27⟩ 3 false true = some false := by
  decide

/-- Mehr Kinder verlangen nie weniger Hilfspersonen. -/
theorem krippenHilfen_monoton (a a' k : Nat) (h : a ≤ a') : krippenHilfen a k ≤ krippenHilfen a' k := by
  have e : krippenZahl a k ≤ krippenZahl a' k := by
    unfold krippenZahl; omega
  unfold krippenHilfen
  (repeat' split) <;> omega

example : krippenHilfen 3 0 ≤ krippenHilfen 12 0 := krippenHilfen_monoton 3 12 0 (by decide)

end AustrianLawLean.StmkKBBG.Personal

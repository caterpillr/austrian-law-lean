/-!
# Maklerprovision und Erstauftraggeberprinzip (MaklerG §§ 6, 7, 17a)

Fassung: RIS, geltende Fassung am 4. Dezember 2026, Maklergesetz (Gesetzesnummer 10003415). § 6
(`NOR12038518`), § 7 (`NOR12038519`), § 17a (`NOR40251274`).

Zitate:
* **§ 6 Abs 1 MaklerG:** „Der Auftraggeber ist zur Zahlung einer Provision für den Fall verpflichtet,
  daß das zu vermittelnde Geschäft durch die vertragsgemäße verdienstliche Tätigkeit des Maklers mit
  einem Dritten zustandekommt.“
* **§ 6 Abs 2 MaklerG:** „Die bloße Namhaftmachung des Dritten begründet keinen Provisionsanspruch,
  sofern nicht für den betreffenden Geschäftszweig ein abweichender Gebrauch besteht.“
* **§ 6 Abs 3 MaklerG:** „Der Makler hat auch dann Anspruch auf Provision, wenn auf Grund seiner
  Tätigkeit zwar nicht das vertragsgemäß zu vermittelnde Geschäft, wohl aber ein diesem nach seinem
  Zweck wirtschaftlich gleichwertiges Geschäft zustandekommt.“
* **§ 6 Abs 4 MaklerG:** „Dem Makler steht keine Provision zu, wenn er selbst Vertragspartner des
  Geschäfts wird. Dies gilt auch, wenn das mit dem Dritten geschlossene Geschäft wirtschaftlich einem
  Abschluß durch den Makler selbst gleichkommt. Bei einem sonstigen familiären oder wirtschaftlichen
  Naheverhältnis zwischen dem Makler und dem vermittelten Dritten, das die Wahrung der Interessen des
  Auftraggebers beeinträchtigen könnte, hat der Makler nur dann Anspruch auf Provision, wenn er den
  Auftraggeber unverzüglich auf dieses Naheverhältnis hinweist.“
* **§ 7 MaklerG:** „(1) Der Anspruch auf Provision entsteht mit der Rechtswirksamkeit des vermittelten
  Geschäfts. Der Makler hat keinen Anspruch auf einen Vorschuß. (2) Der Anspruch auf Provision
  entfällt, wenn und soweit feststeht, daß der Vertrag zwischen dem Dritten und dem Auftraggeber aus
  nicht vom Auftraggeber zu vertretenden Gründen nicht ausgeführt wird.“
* **§ 17a Abs 1 und 2 MaklerG:** „(1) Wenn ein Vermieter oder ein von diesem dazu Berechtigter im
  eigenen Namen als erster Auftraggeber einen Immobilienmakler mit der Vermittlung eines
  Wohnungsmietvertrags beauftragt hat, kann der Immobilienmakler nur mit dem Vermieter bzw. dem von
  diesem Berechtigten eine Provision vereinbaren. (2) Mit einem Wohnungssuchenden kann ein
  Immobilienmakler nur dann eine Provision vereinbaren, wenn ihn dieser als erster Auftraggeber mit
  der Vermittlung eines Wohnungsmietvertrags beauftragt hat.“
* **§ 17a Abs 3 MaklerG:** „Auch mit dem Wohnungssuchenden als erstem Auftraggeber kann der
  Immobilienmakler keine Provision vereinbaren, wenn 1. der Vermieter oder der Verwalter am Unternehmen
  des Immobilienmaklers oder an einem mit diesem verbundenen Unternehmen (§ 189a Z 8 UGB) unmittelbar
  oder mittelbar beteiligt ist oder selbst, durch Organwalter oder durch andere maßgebliche Personen
  Einfluss auf dieses Unternehmen ausüben kann, oder wenn der Immobilienmakler am Unternehmen des
  Vermieters oder Verwalters oder an einem mit diesem verbundenen Unternehmen unmittelbar oder
  mittelbar beteiligt ist oder selbst, durch Organwalter oder durch andere maßgebliche Personen
  Einfluss auf dieses Unternehmen ausüben kann, oder 2. der Vermieter oder eine in Z 1 erster Satz
  genannte Person vom Abschluss eines Maklervertrags abgesehen hat, damit der Wohnungssuchende als
  Erstauftraggeber provisionspflichtig wird, oder 3. der Immobilienmakler eine zu vermietende Wohnung
  mit Einverständnis des Vermieters inseriert oder zumindest für einen eingeschränkten
  Interessentenkreis auf andere Weise bewirbt.“
* **§ 17a Abs 6 MaklerG:** „Die Abs. 1 bis 5 und 7 gelten nicht für die Vermittlung von
  Wohnungsmietverträgen, die von Dienstgebern als Mieter geschlossen werden, um Dienstnehmern eine
  Dienst-, Natural- oder Werkswohnung (§ 1 Abs. 2 Z 2 MRG) zur Verfügung zu stellen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Keine eigene; das Modell setzt nur den Wortlaut um.

## Befunde

* **Wer zuerst bestellt, zahlt (`vermieter_zuerst_dann_nie_der_suchende`):** Hat der Vermieter oder ein
  von ihm Berechtigter den Makler als Erster beauftragt, kann der Makler vom Wohnungssuchenden nie eine
  Provision vereinbaren, was immer sonst gilt. Ausgenommen sind Dienst-, Natural- und Werkswohnungen,
  die ein Dienstgeber mietet (§ 17a Abs 4); für sie regelt § 17a nichts, das Modell sagt
  `nichtGeregelt`.
* **Auch als Erstauftraggeber nicht immer (`moeglich_nur_bei_erstauftrag_ohne_verflechtung`):** Mit dem
  Wohnungssuchenden ist eine Provision nur möglich, wenn er den Makler als Erster beauftragt hat
  und keine der drei Ausnahmen des Abs 3 vorliegt (Verflechtung, vermiedener Maklervertrag, Inserat
  oder Bewerbung mit Einverständnis des Vermieters).
* **Kein Geschäft, keine Provision (`ohne_geschaeft_keine_provision`):** Kommt das Geschäft nicht
  zustande, gibt es keine Provision, und sie entsteht erst mit der Rechtswirksamkeit des Geschäfts
  (§ 7 Abs 1).
* **Makler als Vertragspartner (`maklerIstPartner_keine_provision`):** Wird der Makler selbst
  Vertragspartner, gibt es keine Provision (§ 6 Abs 4 Satz 1).

**Annahmen:** „Verdienstliche Tätigkeit“, „abweichender Gebrauch“, „wirtschaftlich gleichwertig“,
„Naheverhältnis“, „unverzüglich“ und „nicht zu vertretende Gründe“ sind unbestimmte Rechtsbegriffe
und Parameter (Bool). Die Höhe der Provision ist nicht geregelt (Vereinbarung; Höchstgrenzen der
Immobilienmaklerverordnung sind nicht modelliert).

## Nicht modelliert

Die Höhe der Provision und ihre Obergrenzen, die Prüfung des Doppelmaklers und der Mehrfachvermittlung
(§ 6 Abs 5), die Verwaltungsstrafen (§ 17a Abs 7), die Dokumentationspflichten (Abs 4), die
Unwirksamkeit von Vereinbarungen im Einzelnen (Abs 5, § 27 MRG), die sonstigen Pflichten des Maklers
(§§ 3, 30 ff, Konsumentenschutz, Rücktrittsrecht nach FAGG), der Alleinvermittlungsauftrag, Verjährung.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.MaklerG.Provision

/-- Gründe, aus denen kein Provisionsanspruch besteht. -/
inductive Grund where
  /-- § 6 Abs 1: Das Geschäft ist nicht (durch die verdienstliche Tätigkeit) zustande gekommen. -/
  | keinGeschaeft
  /-- § 6 Abs 2: Bloße Namhaftmachung genügt nicht (ohne abweichenden Gebrauch). -/
  | nurNamhaftmachung
  /-- § 6 Abs 4 Satz 1 und 2: Der Makler ist selbst Vertragspartner oder dem gleichgestellt. -/
  | maklerIstPartner
  /-- § 6 Abs 4 Satz 3: Naheverhältnis, auf das nicht unverzüglich hingewiesen wurde. -/
  | naheverhaeltnisNichtOffengelegt
  /-- § 7 Abs 1: Das vermittelte Geschäft ist noch nicht rechtswirksam, der Anspruch entsteht noch
      nicht. -/
  | nochNichtEntstanden
  /-- § 7 Abs 2: Der Vertrag wird aus nicht vom Auftraggeber zu vertretenden Gründen nicht
      ausgeführt. -/
  | entfallen
  deriving DecidableEq, Repr

/-- Ergebnis der Prüfung des Provisionsanspruchs. -/
inductive Anspruch where
  | besteht
  | bestehtNicht (grund : Grund)
  deriving DecidableEq, Repr

/-- Die Vermittlung (§§ 6, 7). -/
structure Vermittlung where
  /-- Das zu vermittelnde Geschäft ist durch die vertragsgemäße verdienstliche Tätigkeit des
      Maklers mit einem Dritten zustande gekommen (§ 6 Abs 1). -/
  geschaeftDurchTaetigkeit : Bool
  /-- Es kam zwar nicht das vermittelte, aber ein wirtschaftlich gleichwertiges Geschäft zustande
      (§ 6 Abs 3). -/
  gleichwertigesGeschaeft : Bool := false
  /-- Der Makler hat nur den Dritten namhaft gemacht (§ 6 Abs 2). -/
  nurNamhaftmachung : Bool := false
  /-- Für den Geschäftszweig besteht ein abweichender Gebrauch (§ 6 Abs 2). -/
  abweichenderGebrauch : Bool := false
  /-- Der Makler ist selbst Vertragspartner oder dem wirtschaftlich gleichgestellt (§ 6 Abs 4
      Satz 1 und 2). -/
  maklerIstPartner : Bool := false
  /-- Es besteht ein sonstiges familiäres oder wirtschaftliches Naheverhältnis (§ 6 Abs 4 Satz 3). -/
  naheverhaeltnis : Bool := false
  /-- Der Makler hat unverzüglich darauf hingewiesen (§ 6 Abs 4 Satz 3). -/
  hingewiesen : Bool := false
  /-- Das vermittelte Geschäft ist rechtswirksam (§ 7 Abs 1). -/
  rechtswirksam : Bool := true
  /-- Der Vertrag wird aus nicht vom Auftraggeber zu vertretenden Gründen nicht ausgeführt
      (§ 7 Abs 2). -/
  nichtAusgefuehrtOhneVertretenMuessen : Bool := false
  deriving DecidableEq, Repr

/-- Provisionsanspruch nach §§ 6 und 7 MaklerG, die Gründe in der Reihenfolge des Gesetzes. -/
def anspruch (v : Vermittlung) : Anspruch :=
  if !(v.geschaeftDurchTaetigkeit || v.gleichwertigesGeschaeft) then .bestehtNicht .keinGeschaeft
  else if v.nurNamhaftmachung && !v.abweichenderGebrauch then .bestehtNicht .nurNamhaftmachung
  else if v.maklerIstPartner then .bestehtNicht .maklerIstPartner
  else if v.naheverhaeltnis && !v.hingewiesen then .bestehtNicht .naheverhaeltnisNichtOffengelegt
  else if !v.rechtswirksam then .bestehtNicht .nochNichtEntstanden
  else if v.nichtAusgefuehrtOhneVertretenMuessen then .bestehtNicht .entfallen
  else .besteht

/-- Befund (§ 6 Abs 1 und 3): Kommt weder das vermittelte noch ein gleichwertiges Geschäft zustande,
    gibt es keine Provision. -/
theorem ohne_geschaeft_keine_provision (v : Vermittlung) (h1 : v.geschaeftDurchTaetigkeit = false)
    (h2 : v.gleichwertigesGeschaeft = false) : anspruch v ≠ .besteht := by
  simp [anspruch, h1, h2]

/-- Befund (§ 6 Abs 4 Satz 1): Ist der Makler selbst Vertragspartner, gibt es keine Provision. -/
theorem maklerIstPartner_keine_provision (v : Vermittlung) (h : v.maklerIstPartner = true) :
    anspruch v ≠ .besteht := by
  unfold anspruch
  split <;> simp_all <;> split <;> simp_all <;> split <;> simp_all

/-- Befund (§ 7 Abs 1): Ohne Rechtswirksamkeit des Geschäfts besteht noch kein Anspruch. -/
theorem ohne_rechtswirksamkeit_kein_anspruch (v : Vermittlung) (h : v.rechtswirksam = false) :
    anspruch v ≠ .besteht := by
  unfold anspruch
  split <;> simp_all <;> split <;> simp_all <;> split <;> simp_all <;> split <;> simp_all

/-- Wer den Makler zuerst beauftragt hat (§ 17a Abs 1 und 2). -/
inductive Erstauftraggeber where
  /-- Der Vermieter oder ein von diesem Berechtigter, im eigenen Namen. -/
  | vermieter
  /-- Der Wohnungssuchende. -/
  | wohnungssuchender
  deriving DecidableEq, Repr

/-- Gründe, aus denen eine Provision mit dem Wohnungssuchenden nicht vereinbart werden kann. -/
inductive Ausschluss where
  /-- Abs 1 und 2: Der Vermieter war Erstauftraggeber. -/
  | vermieterWarErster
  /-- Abs 3 Z 1: Beteiligungs- oder Einflussverflechtung zwischen Vermieter oder Verwalter und
      Makler. -/
  | verflechtung
  /-- Abs 3 Z 2: Der Vermieter hat vom Maklervertrag abgesehen, damit der Wohnungssuchende
      Erstauftraggeber wird. -/
  | maklervertragVermieden
  /-- Abs 3 Z 3: Der Makler inseriert oder bewirbt die Wohnung mit Einverständnis des Vermieters. -/
  | inseriertMitEinverstaendnis
  deriving DecidableEq, Repr

/-- Ergebnis für die Frage: Darf der Makler vom Wohnungssuchenden eine Provision vereinbaren? -/
inductive Zulaessigkeit where
  /-- Eine Provisionsvereinbarung ist nach § 17a nicht ausgeschlossen (die Höhe und die übrigen
      Voraussetzungen nach §§ 6 und 7 bleiben zu prüfen). -/
  | moeglich
  /-- Ausgeschlossen aus dem genannten Grund (Vereinbarung unwirksam, Abs 5). -/
  | ausgeschlossen (grund : Ausschluss)
  /-- Abs 1 bis 5 gelten nicht (Dienst-, Natural- oder Werkswohnung): § 17a regelt es nicht. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- Die Wohnungsmiete (§ 17a). -/
structure Wohnungsmiete where
  /-- Erstauftraggeber (Abs 1 und 2). -/
  erster : Erstauftraggeber
  /-- Abs 3 Z 1: Verflechtung. -/
  verflechtung : Bool := false
  /-- Abs 3 Z 2: Maklervertrag vom Vermieter vermieden. -/
  maklervertragVermieden : Bool := false
  /-- Abs 3 Z 3: Inserat oder Bewerbung mit Einverständnis des Vermieters. -/
  inseriertMitEinverstaendnis : Bool := false
  /-- Abs 6: Dienstgeber als Mieter für eine Dienst-, Natural- oder Werkswohnung. -/
  dienstwohnung : Bool := false
  deriving DecidableEq, Repr

/-- § 17a: Kann der Makler vom Wohnungssuchenden eine Provision vereinbaren? -/
def vomWohnungssuchenden (w : Wohnungsmiete) : Zulaessigkeit :=
  if w.dienstwohnung then .nichtGeregelt
  else if w.erster = .vermieter then .ausgeschlossen .vermieterWarErster
  else if w.verflechtung then .ausgeschlossen .verflechtung
  else if w.maklervertragVermieden then .ausgeschlossen .maklervertragVermieden
  else if w.inseriertMitEinverstaendnis then .ausgeschlossen .inseriertMitEinverstaendnis
  else .moeglich

/-- Befund (§ 17a Abs 1): Hat der Vermieter den Makler zuerst beauftragt, kann mit dem
    Wohnungssuchenden nie eine Provision vereinbart werden (außer bei Dienstwohnungen, wo § 17a
    nichts regelt). -/
theorem vermieter_zuerst_dann_nie_der_suchende (w : Wohnungsmiete) (he : w.erster = .vermieter)
    (hd : w.dienstwohnung = false) : vomWohnungssuchenden w = .ausgeschlossen .vermieterWarErster := by
  simp [vomWohnungssuchenden, he, hd]

/-- Befund (§ 17a Abs 2 und 3): Möglich ist die Provision nur, wenn der Wohnungssuchende der
    Erstauftraggeber ist und keine der drei Ausnahmen des Abs 3 vorliegt. -/
theorem moeglich_nur_bei_erstauftrag_ohne_verflechtung (w : Wohnungsmiete)
    (h : vomWohnungssuchenden w = .moeglich) :
    w.erster = .wohnungssuchender ∧ w.verflechtung = false ∧ w.maklervertragVermieden = false ∧
    w.inseriertMitEinverstaendnis = false := by
  rcases w with ⟨er, v, m, i, d⟩
  cases er <;> cases v <;> cases m <;> cases i <;> cases d <;>
    simp_all [vomWohnungssuchenden]

/-- Nicht-Leerheit: Jeder Ausgang von `anspruch` und `vomWohnungssuchenden` wird erreicht. -/
theorem beispiele :
    let v : Vermittlung := { geschaeftDurchTaetigkeit := true }
    anspruch v = .besteht ∧
    anspruch { v with geschaeftDurchTaetigkeit := false } = .bestehtNicht .keinGeschaeft ∧
    anspruch { v with nurNamhaftmachung := true } = .bestehtNicht .nurNamhaftmachung ∧
    anspruch { v with nurNamhaftmachung := true, abweichenderGebrauch := true } = .besteht ∧
    anspruch { v with maklerIstPartner := true } = .bestehtNicht .maklerIstPartner ∧
    anspruch { v with naheverhaeltnis := true } = .bestehtNicht .naheverhaeltnisNichtOffengelegt ∧
    anspruch { v with naheverhaeltnis := true, hingewiesen := true } = .besteht ∧
    anspruch { v with rechtswirksam := false } = .bestehtNicht .nochNichtEntstanden ∧
    anspruch { v with nichtAusgefuehrtOhneVertretenMuessen := true } = .bestehtNicht .entfallen := by
  decide

/-- Nicht-Leerheit zu § 17a: Alle Ausgänge von `vomWohnungssuchenden` werden erreicht. -/
theorem beispiele_wohnungsmiete :
    let w : Wohnungsmiete := { erster := .wohnungssuchender }
    vomWohnungssuchenden w = .moeglich ∧
    vomWohnungssuchenden { w with erster := .vermieter } = .ausgeschlossen .vermieterWarErster ∧
    vomWohnungssuchenden { w with verflechtung := true } = .ausgeschlossen .verflechtung ∧
    vomWohnungssuchenden { w with maklervertragVermieden := true }
      = .ausgeschlossen .maklervertragVermieden ∧
    vomWohnungssuchenden { w with inseriertMitEinverstaendnis := true }
      = .ausgeschlossen .inseriertMitEinverstaendnis ∧
    vomWohnungssuchenden { w with dienstwohnung := true, erster := .vermieter } = .nichtGeregelt := by
  decide

end AustrianLawLean.MaklerG.Provision

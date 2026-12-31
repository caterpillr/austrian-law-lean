import AustrianLawLean.Berufsanerkennung.Voraussetzungen

/-!
# Tirol: Anerkennung beruflicher Qualifikationen nach dem EU-Berufsangelegenheiten-Gesetz

Landesrecht Tirol, Gesetzesnummer 20000613. Modelliert sind die Voraussetzungen der Anerkennung (§ 7), die
Ausgleichsmaßnahmen und die Abweisung nach dem Qualifikationsniveau (§ 8 Abs 2 bis 5, § 9 Abs 3 zweiter Satz, § 11), die
Höchstdauer des Anpassungslehrgangs (§ 9 Abs 1) und der partielle Berufszugang (§ 10 Abs 1 bis 3). Fassung:
§ 7 (`LTI40037770`), § 8 (`LTI40037771`), § 9 (`LTI40037772`), § 10 (`LTI40037773`), § 11 (`LTI40037774`), abgerufen am
29. Dezember 2026. Die Fristen stehen in `TirEUBAG.Fristen`.

§ 7 Abs 2: Wer die Voraussetzungen nach Abs 1 nicht erfüllt, wird anerkannt, wenn er „diese Tätigkeit in den letzten zehn
Jahren vor der Antragstellung“ in einem Staat, der sie ohne bestimmte Befähigung erlaubt, „mindestens ein Jahr lang
vollzeitlich bzw. im Fall einer Teilzeitbeschäftigung entsprechend länger ausgeübt hat“ und eine Ausbildung hat.

## Geltungsbeginn

Die §§ 7 bis 11 gelten nach der RIS-Liste der Fassungen seit 1. Jänner 2016 (§ 35 Abs 1). Für Anträge, die vor diesem Tag
gestellt sind, gibt es nach diesen Funktionen keine Antwort (`none`). § 33 Abs 1 führt Verfahren, die am 1. Jänner 2016
anhängig waren, nach diesem Gesetz weiter; diese Fälle sind nicht gesondert modelliert.

## Lesarten

* **Teilzeit.** „entsprechend länger“: Die Eingaben sind Monate, auf Vollzeit umgerechnet.
* **Dies gilt nicht (§ 7 Abs 3).** Der Satz nach der Voraussetzung, dass die Ausbildung überwiegend in den genannten
  Staaten absolviert sein muss, befreit nur von diesem Erfordernis, nicht vom Nachweis durch Befähigungsnachweise.
* **Niveaus.** `a` bis `e` sind die Qualifikationsniveaus des Art 11 lit a bis e der Richtlinie 2005/36/EG, auf die § 6 und
  § 8 verweisen. Die Richtlinie selbst ist nicht gelesen.
* **Niveaupaare ohne wesentlichen Unterschied (§ 8 Abs 3 und 4).** Liegt zwischen Ausbildung und Beruf eines der in Abs 3 oder
  Abs 4 genannten Niveaupaare, aber kein wesentlicher Unterschied nach Abs 2, sagt der Wortlaut nicht, ob die Behörde
  dennoch eine Maßnahme vorschreiben darf („Abweichend vom Grundsatz der Wahlfreiheit“ setzt die Wahl nach Abs 2 voraus,
  nennt Abs 2 aber nicht). Die Antwort ist `offen`.
* **Partieller Zugang beim Niveaupaar `a`/`e`.** § 8 Abs 5 wird über § 10 Abs 3 („sinngemäß“) auf das Niveau des ganzen
  Berufs angewandt; das Ergebnis `nein` ruht auf dieser Lesart.
* **Unterschiede „zur Gänze ausgeglichen“ (§ 9 Abs 3 zweiter Satz).** Sind sie ausgeglichen, darf keine Maßnahme
  vorgeschrieben werden; die Abweisung nach § 8 Abs 5 bleibt, weil sie an das Niveau anknüpft.

## Rechtsprechung

Gesucht am 30. Dezember 2026 (RIS, Landesverwaltungsgericht Tirol: Norm-Suche zu §§ 7 und 8, Wortsuche
„Berufsangelegenheiten“ und „Berufsanerkennung“; VwGH „Berufsausweis“, VfGH „Berufsanerkennung“): kein Rechtssatz zu diesem
Gesetz gefunden; die meisten Treffer wurden nur nach dem Titel beurteilt. Die Abkürzung der Norm im RIS ist nicht bekannt, die Suche ist deshalb nicht vollständig.

## Nicht modelliert

* § 2: der persönliche Geltungsbereich; §§ 3 bis 5: einheitlicher Ansprechpartner und elektronisches Verfahren.
* § 8 Abs 1: die Form der Entscheidung (Bescheid). § 9 Abs 1 zweiter und dritter Satz (Zusatzausbildung), Abs 2 und 5
  (Prüfungsstoff, Verordnung). Eine Verordnung nach § 9 Abs 5 kann die Wahlfreiheit nach Art 14 Abs 2 der Richtlinie
  ausschließen oder die Höchstdauer der Zusatzausbildung senken; nicht eingerechnet.
* § 8 Abs 2: die Anerkennung wirkt erst mit Erfüllung der Bedingung (aufschiebende Bedingung), § 9 Abs 4 (Frist von vier
  Jahren, in `TirEUBAG.Fristen`).
* § 10 Abs 4 (Berufsbezeichnung und Kennzeichnung des Tätigkeitsumfangs).
* § 6: die Zuordnung der Berufe zu den Niveaus durch Verordnung (die Niveaus sind Eingaben). § 9 Abs 3 erster Satz: die
  Berücksichtigung von Berufspraxis und lebenslangem Lernen beim Umfang der Maßnahme. § 12: die sinngemäße Geltung für
  Ausbildungen aus anderen Ländern.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 7 bis 11 TirEUBAG | `abweisung_niveau`, `auflage_keine_bei_ausgleich`

namespace AustrianLawLean.TirEUBAG

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Berufsanerkennung

/-- Die Ausbildung einer antragstellenden Person (§ 7 Abs 1 und 3). `gleichgestellt` ist die Wertung nach Art 12 der
    Richtlinie 2005/36/EG; `drittstaatMonate` sind die Monate (auf Vollzeit umgerechnet), in denen die Tätigkeit nach einer
    in einem Drittstaat absolvierten und von einem genannten Staat anerkannten Ausbildung dort ausgeübt wurde. -/
structure Ausbildung where
  voraussetzungImStaat : Bool
  reglementiertImStaat : Bool
  gleichgestellt : Wertung := .offen
  nachweisDerBehoerde : Bool
  ueberwiegendInStaaten : Bool
  drittstaatMonate : Nat
  /-- § 7 Abs 3 letzter Satz: Bescheinigung des Staates über diese Ausübung. -/
  drittstaatBescheinigt : Bool

/-- Die Berufspraxis nach § 7 Abs 2: Monate (auf Vollzeit umgerechnet) in den letzten zehn Jahren vor der Antragstellung in
    einem Staat, nach dessen Recht die Tätigkeit ohne bestimmte Befähigung ausgeübt werden darf; `ausbildungNiveau` ist die
    erfolgreich absolvierte Ausbildung (`ausbildungVorhanden`); `bescheinigt` ist der Nachweis der Ausübung. -/
structure Praxis where
  monateInDenLetztenZehnJahren : Nat
  ausbildungVorhanden : Bool
  bescheinigt : Bool

/-- § 7 Abs 3: Befähigungs- oder Ausbildungsnachweise der zuständigen Stelle und überwiegend in den genannten Staaten
    absolviert, außer die Tätigkeit wurde dort mit anerkannter Drittstaatsausbildung mindestens drei Jahre ausgeübt und das
    ist bescheinigt.
    @key 20000613/p7/abs3/satz1 @key 20000613/p7/abs3/satz2 @key 20000613/p7/abs3/satz3 @key 20000613/p7/abs3/satz4 -/
def nachweisErfuellt (a : Ausbildung) : Bool :=
  a.nachweisDerBehoerde && (a.ueberwiegendInStaaten || (decide (36 ≤ a.drittstaatMonate) && a.drittstaatBescheinigt))

/-- § 7 Abs 1 und 3: Anerkennung aufgrund der Ausbildung.
    @key 20000613/p7/abs1/satz1 @key 20000613/p7/abs1/lita @key 20000613/p7/abs1/litb @key 20000613/p7/abs1/litc -/
def anerkennungAbs1 (a : Ausbildung) : Wertung :=
  Wertung.und
    (Wertung.oder (Wertung.ofBool (a.voraussetzungImStaat || a.reglementiertImStaat)) a.gleichgestellt)
    (Wertung.ofBool (nachweisErfuellt a))

/-- § 7 Abs 2 und 3: Anerkennung aufgrund von mindestens einem Jahr Berufsausübung und einer Ausbildung (mindestens Niveau
    des Art 11 lit a; jedes Niveau erfüllt das).
    @key 20000613/p7/abs2/satz1 @key 20000613/p7/abs2/lita @key 20000613/p7/abs2/litb -/
def anerkennungAbs2 (a : Ausbildung) (p : Praxis) : Wertung :=
  Wertung.ofBool (decide (12 ≤ p.monateInDenLetztenZehnJahren) && p.ausbildungVorhanden && p.bescheinigt
    && nachweisErfuellt a)

/-- § 7: die Voraussetzungen der Anerkennung nach Abs 1 oder, wer sie nicht erfüllt, nach Abs 2. Vor dem 1. Jänner 2016
    (`antrag`) `none`. -/
def voraussetzungenErfuellt (antrag : Datum) (a : Ausbildung) (p : Praxis) : Option Wertung :=
  abFassung inkraft antrag (Wertung.oder (anerkennungAbs1 a) (anerkennungAbs2 a p))
  where inkraft : Datum := ⟨2016, 1, 1⟩

/-- Die Qualifikationsniveaus des Art 11 lit a bis e der Richtlinie 2005/36/EG. -/
inductive Niveau where
  | a | b | c | d | e
  deriving DecidableEq, Repr

/-- Was die Behörde nach § 8 und § 11 an Ausgleich vorsieht. -/
inductive Auflage where
  /-- Keine Ausgleichsmaßnahme. -/
  | keine
  /-- Anpassungslehrgang oder Ergänzungsprüfung nach Wahl der antragstellenden Person (§ 8 Abs 2). -/
  | wahl
  /-- Die Behörde darf eine der beiden Maßnahmen vorschreiben (§ 8 Abs 3); sonst besteht die Wahl. -/
  | behoerdeDarfBestimmen
  /-- Die Behörde darf beide Maßnahmen vorschreiben (§ 8 Abs 4); sonst besteht die Wahl. -/
  | behoerdeDarfBeides
  /-- Der Antrag ist abzuweisen (§ 8 Abs 5). -/
  | abweisen
  /-- Nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- Der Unterschied zwischen Ausbildung und Beruf. `faecher`: § 8 Abs 2 lit a (inhaltlich wesentlich andere Fächer);
    `taetigkeiten`: § 8 Abs 2 lit b (nicht erfasste Tätigkeiten mit wesentlich anderen Fächern); `ausgeglichen`: § 9 Abs 3
    zweiter Satz (durch Kenntnisse aus Berufspraxis oder lebenslangem Lernen, die eine einschlägige Stelle als gültig
    anerkannt hat, zur Gänze ausgeglichen); `gemeinsamerRahmen`: § 11
    (die Ausbildung entspricht einem von Österreich eingeführten gemeinsamen Ausbildungsrahmen, oder die gemeinsame
    Ausbildungsprüfung ist abgelegt). -/
structure Unterschied where
  faecher : Wertung := .offen
  taetigkeiten : Wertung := .offen
  ausgeglichen : Wertung := .offen
  gemeinsamerRahmen : Bool

/-- § 8 Abs 2 bis 5, § 9 Abs 3 und § 11: die Folge für eine Ausbildung des Niveaus `ausbildung` und einen Beruf des Niveaus
    `beruf`.
    @key 20000613/p8/abs2/satz1 @key 20000613/p8/abs2/lita @key 20000613/p8/abs2/litb @key 20000613/p8/abs3/satz1 @key 20000613/p8/abs3/lita @key 20000613/p8/abs3/litb @key 20000613/p8/abs4 @key 20000613/p8/abs5 @key 20000613/p9/abs3/satz2 @key 20000613/p11/abs1 @key 20000613/p11/abs2 -/
def auflage (ausbildung beruf : Niveau) (u : Unterschied) : Auflage :=
  if ausbildung = .a ∧ beruf = .e then .abweisen
  else if u.gemeinsamerRahmen = true ∨ u.ausgeglichen = .ja then .keine
  else
    let wesentlich := Wertung.oder u.faecher u.taetigkeiten
    let feststeht := Wertung.und wesentlich u.ausgeglichen.nicht
    if (ausbildung = .a ∧ beruf = .c) ∨ (ausbildung = .b ∧ (beruf = .d ∨ beruf = .e)) then
      if feststeht = .ja then .behoerdeDarfBestimmen else .offen
    else if ausbildung = .a ∧ beruf = .d then
      if feststeht = .ja then .behoerdeDarfBeides else .offen
    else if wesentlich = .nein then .keine
    else if feststeht = .ja then .wahl
    else .offen

/-- § 9 Abs 1: Die Dauer eines Anpassungslehrgangs ist mit höchstens drei Jahren begrenzt. Diese Grenze ist eine notwendige
    Voraussetzung, keine Zulässigkeit der Dauer im Einzelfall.
    @key 20000613/p9/abs1/satz1 -/
def anpassungslehrgangHoechstdauerEingehalten (monate : Nat) : Bool :=
  decide (monate ≤ 36)

/-- § 10 Abs 1 und 2 mit § 10 Abs 3 und § 8 Abs 5: partieller Berufszugang. `voraussetzungen7` ist der sinngemäß
    anzuwendende § 7.
    @key 20000613/p10/abs1/satz1 @key 20000613/p10/abs1/lita @key 20000613/p10/abs1/litb @key 20000613/p10/abs1/litc @key 20000613/p10/abs2 @key 20000613/p10/abs3 -/
def partiellerZugangTir (antrag : Datum) (voraussetzungen7 qualifiziert vollerAusgleichNoetig trennbar zwingenderGrund : Wertung)
    (ausbildung beruf : Niveau) : Option Wertung :=
  abFassung ⟨2016, 1, 1⟩ antrag
    (if ausbildung = .a ∧ beruf = .e then .nein
     else Wertung.und voraussetzungen7 (partiellerZugang qualifiziert vollerAusgleichNoetig trennbar zwingenderGrund))

/-! ## Sätze -/

/-- § 8 Abs 5: Befähigungsnachweis (`a`) für einen Beruf des höchsten Niveaus (`e`) wird abgewiesen, was immer sonst
    vorliegt, auch ein gemeinsamer Ausbildungsrahmen oder ein Ausgleich durch Praxis. -/
theorem abweisung_niveau (u : Unterschied) : auflage .a .e u = .abweisen := by
  simp [auflage]

example : auflage .a .e { faecher := .nein, taetigkeiten := .nein, ausgeglichen := .ja, gemeinsamerRahmen := true }
    = .abweisen := abweisung_niveau _

/-- § 9 Abs 3 zweiter Satz: Sind die Unterschiede zur Gänze ausgeglichen, gibt es keine Maßnahme, außer bei der Abweisung nach
    Abs 5. -/
theorem auflage_keine_bei_ausgleich (x y : Niveau) (u : Unterschied) (h : u.ausgeglichen = .ja)
    (hne : ¬ (x = .a ∧ y = .e)) : auflage x y u = .keine := by
  simp [auflage, hne, h]

example : auflage .b .d { faecher := .ja, taetigkeiten := .ja, ausgeglichen := .ja, gemeinsamerRahmen := false } = .keine :=
  auflage_keine_bei_ausgleich .b .d _ rfl (by decide)

/-- § 11: Ein gemeinsamer Ausbildungsrahmen erspart die Maßnahme, außer bei der Abweisung nach Abs 5. -/
theorem auflage_keine_bei_rahmen (x y : Niveau) (u : Unterschied) (h : u.gemeinsamerRahmen = true)
    (hne : ¬ (x = .a ∧ y = .e)) : auflage x y u = .keine := by
  simp [auflage, hne, h]

example : auflage .c .e { faecher := .ja, ausgeglichen := .nein, gemeinsamerRahmen := true } = .keine :=
  auflage_keine_bei_rahmen .c .e _ rfl (by decide)

/-- Jede Folge kommt vor. -/
example :
    let u : Unterschied := { faecher := .ja, taetigkeiten := .nein, ausgeglichen := .nein, gemeinsamerRahmen := false }
    auflage .c .c u = .wahl ∧ auflage .a .c u = .behoerdeDarfBestimmen ∧ auflage .b .e u = .behoerdeDarfBestimmen ∧
    auflage .b .d u = .behoerdeDarfBestimmen ∧ auflage .a .d u = .behoerdeDarfBeides ∧ auflage .a .e u = .abweisen ∧
    auflage .a .b u = .wahl ∧ auflage .c .d u = .wahl ∧
    auflage .c .c { u with faecher := .nein } = .keine ∧ auflage .c .c { u with faecher := .offen } = .offen ∧
    auflage .a .d { u with faecher := .nein } = .offen ∧ auflage .c .c { u with ausgeglichen := .offen } = .offen ∧
    auflage .c .c { u with taetigkeiten := .ja, faecher := .nein } = .wahl := by
  decide

/-- Beispiel (§ 9 Abs 1): 36 Monate sind zulässig, 37 nicht. -/
example : anpassungslehrgangHoechstdauerEingehalten 36 = true ∧
    anpassungslehrgangHoechstdauerEingehalten 37 = false := by decide

/-- Eine Ausbildung, die in einem Staat Voraussetzung für den Beruf ist, mit Nachweis und überwiegend dort absolviert. -/
def musterAusbildung : Ausbildung where
  voraussetzungImStaat := true
  reglementiertImStaat := false
  gleichgestellt := .nein
  nachweisDerBehoerde := true
  ueberwiegendInStaaten := true
  drittstaatMonate := 0
  drittstaatBescheinigt := false

/-- Ohne Reglementierung und Gleichstellung: nur die Praxis trägt. -/
def musterPraxisfall : Ausbildung :=
  { musterAusbildung with voraussetzungImStaat := false }

def musterPraxis : Praxis where
  monateInDenLetztenZehnJahren := 12
  ausbildungVorhanden := true
  bescheinigt := true

/-- § 7 Abs 2: Zwölf Monate Berufsausübung in den letzten zehn Jahren genügen, elf nicht. -/
example : voraussetzungenErfuellt ⟨2026, 3, 1⟩ musterPraxisfall musterPraxis = some .ja ∧
    voraussetzungenErfuellt ⟨2026, 3, 1⟩ musterPraxisfall { musterPraxis with monateInDenLetztenZehnJahren := 11 }
      = some .nein ∧
    voraussetzungenErfuellt ⟨2026, 3, 1⟩ musterPraxisfall { musterPraxis with bescheinigt := false } = some .nein ∧
    voraussetzungenErfuellt ⟨2026, 3, 1⟩ musterPraxisfall { musterPraxis with ausbildungVorhanden := false }
      = some .nein := by
  decide

/-- § 7 Abs 3: Eine nicht überwiegend in den genannten Staaten absolvierte Ausbildung zählt erst nach 36 Monaten Ausübung
    der anerkannten Drittstaatsausbildung. Vor dem 1. Jänner 2016 gibt es keine Antwort. -/
example : voraussetzungenErfuellt ⟨2026, 3, 1⟩ { musterAusbildung with ueberwiegendInStaaten := false, drittstaatMonate := 36, drittstaatBescheinigt := true }
      { musterPraxis with monateInDenLetztenZehnJahren := 0 } = some .ja ∧
    voraussetzungenErfuellt ⟨2026, 3, 1⟩ { musterAusbildung with ueberwiegendInStaaten := false, drittstaatMonate := 36 }
      { musterPraxis with monateInDenLetztenZehnJahren := 0 } = some .nein ∧
    voraussetzungenErfuellt ⟨2026, 3, 1⟩ { musterAusbildung with ueberwiegendInStaaten := false, drittstaatMonate := 35, drittstaatBescheinigt := true }
      { musterPraxis with monateInDenLetztenZehnJahren := 0 } = some .nein ∧
    voraussetzungenErfuellt ⟨2015, 12, 31⟩ musterAusbildung musterPraxis = none ∧
    voraussetzungenErfuellt ⟨2016, 1, 1⟩ musterAusbildung musterPraxis = some .ja ∧
    voraussetzungenErfuellt ⟨2026, 3, 1⟩ { musterAusbildung with voraussetzungImStaat := false, gleichgestellt := .offen }
      { musterPraxis with monateInDenLetztenZehnJahren := 0 } = some .offen ∧
    voraussetzungenErfuellt ⟨2026, 3, 1⟩ { musterAusbildung with voraussetzungImStaat := false, reglementiertImStaat := true }
      { musterPraxis with monateInDenLetztenZehnJahren := 0 } = some .ja := by
  decide

/-- § 10: Mit allen Merkmalen wird der partielle Zugang anerkannt, mit zwingendem Grund oder dem Niveaupaar `a`/`e` nicht. -/
example : partiellerZugangTir ⟨2026, 3, 1⟩ .ja .ja .ja .ja .nein .c .d = some .ja ∧
    partiellerZugangTir ⟨2026, 3, 1⟩ .ja .ja .ja .ja .ja .c .d = some .nein ∧
    partiellerZugangTir ⟨2026, 3, 1⟩ .nein .ja .ja .ja .nein .c .d = some .nein ∧
    partiellerZugangTir ⟨2026, 3, 1⟩ .ja .ja .ja .ja .nein .a .e = some .nein ∧
    partiellerZugangTir ⟨2015, 6, 1⟩ .ja .ja .ja .ja .nein .c .d = none := by
  decide

/-! Stellen ohne eigenes Modell:

@nicht-modelliert 20000613/p8/abs1: Form der Entscheidung (schriftlicher Bescheid), keine Rechnung.
@nicht-modelliert 20000613/p8/abs6/satz1: Form und Inhalt des Antrags, keine eigene Rechtsfolge im Modell.
@nicht-modelliert 20000613/p8/abs6/satz2: Form und Inhalt des Antrags, keine eigene Rechtsfolge im Modell.
@nicht-modelliert 20000613/p8/abs6/satz3: Form und Inhalt des Antrags, keine eigene Rechtsfolge im Modell.
@nicht-modelliert 20000613/p8/abs6/satz4: Form und Inhalt des Antrags, keine eigene Rechtsfolge im Modell.
@nicht-modelliert 20000613/p8/abs6/satz6: Mängelbehebungsauftrag innerhalb derselben Frist: Verfahrensschritt der Behörde.
@nicht-modelliert 20000613/p9/abs1/satz2: Ausgestaltung des Anpassungslehrgangs ohne eigene Rechnung.
@nicht-modelliert 20000613/p9/abs1/satz3: Ausgestaltung des Anpassungslehrgangs ohne eigene Rechnung.
@nicht-modelliert 20000613/p9/abs2/satz1: Ausgestaltung der Ergänzungsprüfung ohne eigene Rechnung.
@nicht-modelliert 20000613/p9/abs2/satz3: Ausgestaltung der Ergänzungsprüfung ohne eigene Rechnung.
@nicht-modelliert 20000613/p9/abs2/satz4: Ausgestaltung der Ergänzungsprüfung ohne eigene Rechnung.
@nicht-modelliert 20000613/p9/abs3/satz1: Berücksichtigung bei der Festlegung des Umfangs: Wertung der Behörde.
@nicht-modelliert 20000613/p9/abs4/satz2: Erlöschen der Anerkennung durch Bescheid ist eine Pflicht der Behörde, nicht gerechnet.
@nicht-modelliert 20000613/p9/abs4/satz3: Hinweispflicht der Behörde.
@nicht-modelliert 20000613/p9/abs5/satz1: Verordnungsermächtigung der Landesregierung.
@nicht-modelliert 20000613/p9/abs5/satz2: Verordnungsermächtigung der Landesregierung.
@nicht-modelliert 20000613/p9/abs5/satz3: Verordnungsermächtigung der Landesregierung.
@nicht-modelliert 20000613/p9/abs5/satz4: Verordnungsermächtigung der Landesregierung.
@nicht-modelliert 20000613/p10/abs4/satz1: Ergänzende Regelung ohne eigene Rechnung.
@nicht-modelliert 20000613/p10/abs4/satz2: Ergänzende Regelung ohne eigene Rechnung.
-/

end AustrianLawLean.TirEUBAG

import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.IO.Vertragserfuellung
import AustrianLawLean.UrhG.Werknutzungsrechte

/-!
# Urheberrecht: künftige Werke, anderweitige Verwertung bei Pauschale, Insolvenz (§§ 31, 31a, 32 UrhG)

Fassung: RIS, Urheberrechtsgesetz (Gesetzesnummer `10001848`), geltende Fassung am 1. Jänner 2027, CC BY 4.0. § 31 (`NOR12024432`), § 31a (`NOR40241400`), § 32 (`NOR40120142`).

Zitate:
* **§ 31 UrhG:**
  * § 31 Abs 1: „Auch über erst zu schaffende Werke kann im voraus gültig verfügt werden.“
  * § 31 Abs 2 Satz 1: „Hat sich der Urheber verpflichtet, einem anderen Werknutzungsrechte an allen nicht näher oder nur der Gattung nach bestimmten Werken einzuräumen, die er zeit seines Lebens oder binnen einer fünf Jahre übersteigenden Frist schaffen wird, so kann jeder Teil den Vertrag kündigen, sobald seit dessen Abschluß fünf Jahre abgelaufen sind.“
  * § 31 Abs 2 Satz 2: „Auf das Kündigungsrecht kann im voraus nicht verzichtet werden.“
  * § 31 Abs 2 Satz 3: „Die Kündigungsfrist beträgt drei Monate, wenn keine kürzere Frist vereinbart ist.“
  * § 31 Abs 2 Satz 4: „Durch die Kündigung wird das Vertragsverhältnis nur hinsichtlich der Werke beendet, die zur Zeit des Ablaufs der Kündigungsfrist noch nicht vollendet sind.“
  * § 31 Abs 3: „Durch die Vorschrift des Absatzes 2 werden andere Rechte, den Vertrag aufzuheben, nicht berührt.“
* **§ 31a UrhG:**
  * § 31a Abs 1 Satz 1: „Hat der Urheber ein Werknutzungsrecht gegen eine pauschale Vergütung eingeräumt, so ist er berechtigt, das Werk nach Ablauf von fünfzehn Jahren anderweitig zu verwerten.“
  * § 31a Abs 1 Satz 2: „Für die verbleibende Dauer der Einräumung des Werknutzungsrechts wird dieses durch eine Werknutzungsbewilligung ersetzt.“
  * § 31a Abs 1 Satz 3: „Die Frist beginnt mit der Einräumung des Werknutzungsrechts oder, wenn das Werk später abgeliefert wird, mit der Ablieferung zu laufen.“
  * § 31a Abs 1 Satz 4: „§ 37a zweiter Satz ist entsprechend anzuwenden.“
  * § 31a Abs 2: „Frühestens nach Ablauf von fünf Jahren ab Beginn der in Abs. 1 genannten Frist können die Vertragspartner die Ausschließlichkeit auf die gesamte Dauer der Nutzungsrechtseinräumung in schriftlicher Form erstrecken.“
  * § 31a Abs 3 Satz 1: „Abs. 1 und 2 sind nicht anzuwenden, wenn“
  * § 31a Abs 3 Z 1: „der Urheber einen lediglich nachrangigen Beitrag zu einem Werk, einem Produkt oder einer Dienstleistung erbringt; nachrangig ist ein Beitrag insbesondere dann, wenn er den Gesamteindruck eines Werkes oder die Beschaffenheit eines Produktes oder einer Dienstleistung wenig prägt, etwa weil er nicht zum typischen Inhalt eines Werkes, eines Produktes oder einer Dienstleistung gehört,“
  * § 31a Abs 3 Z 2: „das Werk im Rahmen eines Arbeitsverhältnisses geschaffen wurde,“
  * § 31a Abs 3 Z 3: „das Werk mit Zustimmung des Urhebers unabhängig von einer Registrierung für eine Marke oder ein sonstiges Kennzeichen, ein Design oder ein Gemeinschaftsgeschmacksmuster bestimmt ist oder“
  * § 31a Abs 3 Z 4: „das Werk nicht veröffentlicht werden soll.“
* **§ 32 UrhG:**
  * § 32 Abs 1: „Hat der Urheber einem anderen das ausschließliche Recht eingeräumt, ein Werk zu vervielfältigen und zu verbreiten, und wird über das Vermögen des Werknutzungsberechtigten ein Insolvenzverfahren eröffnet, so wird die Anwendung der Vorschriften der Insolvenzordnung über noch nicht erfüllte zweiseitige Verträge dadurch nicht ausgeschlossen, dass der Urheber dem Werknutzungsberechtigten das zu vervielfältigende Werkstück schon vor der Eröffnung des Insolvenzverfahrens übergeben hat.“
  * § 32 Abs 2 Satz 1: „Ist zur Zeit der Eröffnung des Insolvenzverfahrens mit der Vervielfältigung des Werkes noch nicht begonnen worden, so kann der Urheber vom Vertrag zurücktreten.“
  * § 32 Abs 2 Satz 2: „Auf Antrag des Schuldners oder des Insolvenzverwalters hat das Insolvenzgericht eine Frist zu bestimmen, nach deren Ablauf der Urheber den Rücktritt nicht mehr erklären kann.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

`ris.py judikatur`: § 31 (3), § 31a (0), § 32 (2), alle als Rechtssatz gelesen. Volltext: OGH 4 Ob 178/09v (Kündigung eines Künstlervertrags; Optionen dürfen die zwingende Kündigung nicht aushebeln).

* **RS0125546**: Das Kündigungsrecht nach § 31 Abs 2 kann nicht umgangen werden. **RS0125547**: Vollendet ist mit Abschluss der festgehaltenen Darbietung.
* **RS0077682** (4 Ob 93/94): Die schenkweise Einräumung an einem erst zu schaffenden Werk braucht einen Notariatsakt, soweit nicht durch spätere Übergabe geheilt.
* **RS0064453**, **RS0022064**: Tritt der Masseverwalter zurück, unterbleibt die weitere Erfüllung; bei Verlagsverträgen kehrt das Recht an den Urheber zurück.

## Zeitliche Geltung

§ 31a gilt für Verträge, die ab 1. Jänner 2022 geschlossen wurden (§ 116 Abs 16 Satz 1); die erste Frist läuft daher frühestens 2037 ab. § 32 in der Fassung seit 1. August 2010.

## Zweifel

* § 31a Abs 2 nennt nur den frühesten Zeitpunkt der Erstreckung. Ob nach Ablauf der fünfzehn Jahre, wenn das Recht schon zur Bewilligung geworden ist, noch erstreckt werden kann, ist offen.
* § 31a Abs 1 Satz 4 verweist auf § 37a Satz 2 (Quelle angeben). Dieses Paket behandelt das bei § 31a als Nebenpflicht, beim Zweitverwertungsrecht des § 37a dagegen als Voraussetzung.

## Annahmen

* Soweit eine Funktion es nicht als Eingabe führt: Es geht um ein geschütztes Werk (§ 1) oder ein Programm bzw. Datenbankwerk, der Schutz läuft und keine Einwilligung oder freie
  Werknutzung regelt den Fall anders. Vertragliche Abreden, die das Gesetz zulässt, gehen vor, wo eine Eingabe sie nennt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 31, 31a, 32 UrhG, OGH RS0125546 | `urhg_kuendigung_beispiele`, `urhg_fuenfzehn_jahre_beispiele`, `urhg_insolvenz_beispiele`

namespace AustrianLawLean.UrhG.PauschalUndInsolvenz

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder nicht ja nein offen)
open AustrianLawLean.MarkSchG.Ansprueche (Anspruchsfolge folgtWenn ausgeschlossenWenn)

/-! ## Künftige Werke (§ 31) -/

/-- § 31 Abs 2 Satz 1 und 2: Kann ein Teil den Vertrag über künftige Werke kündigen? Wenn sich der Urheber verpflichtet hat, Werknutzungsrechte an allen nicht näher oder nur der Gattung nach
    bestimmten Werken einzuräumen, die er zeit seines Lebens oder binnen mehr als fünf Jahren schaffen wird, und seit dem Abschluss fünf Jahre abgelaufen sind. Ein Verzicht im Voraus ist
    unbeachtlich (RS0125546 auch gegen Umgehungen).
    @key 10001848/p31/abs2/satz1
    @key 10001848/p31/abs2/satz2
    @nicht-modelliert p31/abs1: Verfügungen über künftige Werke sind gültig; das ist eine Gültigkeitsaussage ohne eigenes Merkmal.
    @nicht-modelliert p31/abs3: Andere Rechte, den Vertrag aufzuheben, bleiben bestehen. -/
def kuendbar (alleOderNurGattungBestimmt lebenslangOderUeberFuenfJahre : Wertung) (abschluss heute : Datum) (_verzichtImVoraus : Wertung) : Anspruchsfolge :=
  if (abschluss.plusJahre 5).toTag < heute.toTag then folgtWenn (und alleOderNurGattungBestimmt lebenslangOderUeberFuenfJahre) else .nichtAusDieser

theorem urhg_kuendigung_verzicht_unbeachtlich (a l : Wertung) (x y : Datum) (v w : Wertung) : kuendbar a l x y v = kuendbar a l x y w := rfl

/-- § 31 Abs 2 Satz 3: Die Kündigungsfrist beträgt drei Monate, wenn keine kürzere vereinbart ist; gerechnet in Monaten.
    @key 10001848/p31/abs2/satz3 -/
def kuendigungsfristMonate (vereinbart : Option Nat) : Nat :=
  match vereinbart with
  | some m => if m < 3 then m else 3
  | none => 3

def fristablauf (zugang : Datum) (vereinbart : Option Nat) : Datum := zugang.plusMonate (kuendigungsfristMonate vereinbart)

/-- § 31 Abs 2 Satz 4: Werke, die beim Ablauf der Kündigungsfrist schon vollendet sind, bleiben erfasst; nur für die anderen endet der Vertrag. Was »vollendet« bei Aufführungen bedeutet,
    sagt RS0125547 (Abschluss der festgehaltenen Darbietung).
    @key 10001848/p31/abs2/satz4 -/
def vertragFuerWerkBeendet (ablauf : Datum) (vollendetAm : Option Datum) : Bool :=
  match vollendetAm with
  | some v => decide (ablauf.toTag < v.toTag)
  | none => true

theorem urhg_kuendigung_beispiele :
    kuendbar ja ja ⟨2027, 3, 1⟩ ⟨2032, 3, 2⟩ nein = .besteht ∧ kuendbar ja ja ⟨2027, 3, 1⟩ ⟨2032, 3, 1⟩ nein = .nichtAusDieser ∧
    kuendbar nein ja ⟨2027, 3, 1⟩ ⟨2032, 3, 2⟩ nein = .nichtAusDieser ∧ kuendbar ja nein ⟨2027, 3, 1⟩ ⟨2032, 3, 2⟩ nein = .nichtAusDieser ∧
    kuendbar ja offen ⟨2027, 3, 1⟩ ⟨2032, 3, 2⟩ nein = .offen ∧
    kuendigungsfristMonate none = 3 ∧ kuendigungsfristMonate (some 1) = 1 ∧ kuendigungsfristMonate (some 2) = 2 ∧ kuendigungsfristMonate (some 6) = 3 ∧
    fristablauf ⟨2032, 3, 2⟩ none = ⟨2032, 6, 2⟩ ∧ vertragFuerWerkBeendet ⟨2032, 6, 2⟩ (some ⟨2032, 6, 2⟩) = false ∧
    vertragFuerWerkBeendet ⟨2032, 6, 2⟩ (some ⟨2032, 6, 3⟩) = true ∧ vertragFuerWerkBeendet ⟨2032, 6, 2⟩ none = true := by decide

/-! ## Anderweitige Verwertung nach fünfzehn Jahren (§ 31a) -/

/-- Die Ausnahmen des § 31a Abs 3 sowie § 40 Abs 3 und § 37g. -/
structure Ausschluss where
  nachrangigerBeitrag : Wertung
  imArbeitsverhaeltnisGeschaffen : Wertung
  /-- Mit Zustimmung für Marke, Kennzeichen, Design oder Gemeinschaftsgeschmacksmuster bestimmt. -/
  fuerKennzeichenOderDesign : Wertung
  sollNichtVeroeffentlichtWerden : Wertung
  gewerbsmaessigesFilmwerk : Wertung
  computerprogramm : Wertung
  deriving DecidableEq, Repr

def Ausschluss.eine (a : Ausschluss) : Wertung :=
  oder a.nachrangigerBeitrag (oder a.imArbeitsverhaeltnisGeschaffen (oder a.fuerKennzeichenOderDesign (oder a.sollNichtVeroeffentlichtWerden (oder a.gewerbsmaessigesFilmwerk a.computerprogramm))))

/-- § 31a Abs 1 Satz 3: Die Frist beginnt mit der Einräumung oder, wenn das Werk später abgeliefert wird, mit der Ablieferung.
    @key 10001848/p31a/abs1/satz3 -/
def beginn (einraeumung : Datum) (ablieferung : Option Datum) : Datum :=
  match ablieferung with
  | some a => if einraeumung.toTag < a.toTag then a else einraeumung
  | none => einraeumung

/-- § 31a Abs 2: Ist die Ausschließlichkeit auf die ganze Dauer erstreckt? Nur schriftlich und frühestens nach fünf Jahren ab Fristbeginn vereinbart; nach fünfzehn Jahren vereinbart, `offen`.
    @key 10001848/p31a/abs2 -/
def erstreckt (fristbeginn : Datum) (vereinbarung : Option (Datum × Wertung)) : Wertung :=
  match vereinbarung with
  | some (tag, schriftlich) =>
    let gueltig := und (Wertung.ofBool (decide ((fristbeginn.plusJahre 5).toTag < tag.toTag))) schriftlich
    if (fristbeginn.plusJahre 15).toTag < tag.toTag ∧ gueltig ≠ nein then offen else gueltig
  | none => nein

theorem urhg_erstreckung_grenzen :
    erstreckt ⟨2022, 1, 1⟩ (some (⟨2036, 7, 1⟩, ja)) = ja ∧ erstreckt ⟨2022, 1, 1⟩ (some (⟨2037, 1, 1⟩, ja)) = ja ∧
    erstreckt ⟨2022, 1, 1⟩ (some (⟨2037, 1, 2⟩, ja)) = offen := by decide

/-- § 31a Abs 1 Satz 1, Abs 3: Darf der Urheber das Werk trotz des Werknutzungsrechts anderweitig verwerten? Nur bei pauschaler Vergütung, Verträgen ab 2022 (§ 116 Abs 16), nach Ablauf von
    fünfzehn Jahren, ohne Erstreckung und ohne Ausnahme. Dann ist das Werknutzungsrecht für die restliche Dauer eine Bewilligung (Satz 2).
    @key 10001848/p31a/abs1/satz1
    @key 10001848/p31a/abs1/satz2
    @nicht-modelliert p31a/abs1/satz4: Verweist auf § 37a Satz 2: Die Quelle ist anzugeben; das ist eine Nebenpflicht beim Nutzen, keine Voraussetzung.
    @key 10001848/p31a/abs3/satz1
    @key 10001848/p31a/abs3/z1
    @key 10001848/p31a/abs3/z2
    @key 10001848/p31a/abs3/z3
    @key 10001848/p31a/abs3/z4 -/
def anderweitigVerwertbar (einraeumung : Datum) (ablieferung : Option Datum) (pauschal : Wertung) (a : Ausschluss) (vereinbarung : Option (Datum × Wertung)) (heute : Datum) : Anspruchsfolge :=
  if (Datum.mk 2022 1 1).toTag ≤ einraeumung.toTag then
    let s := beginn einraeumung ablieferung
    folgtWenn (und pauschal (und (nicht a.eine) (und (nicht (erstreckt s vereinbarung)) (Wertung.ofBool (decide ((s.plusJahre 15).toTag < heute.toTag))))))
  else .nichtAusDieser

def ohneAusnahme : Ausschluss := ⟨nein, nein, nein, nein, nein, nein⟩

/-- **Frühestens 2037:** Vertrag am 1. Februar 2022, anderweitig verwertbar ab dem 2. Februar 2037. -/
theorem urhg_fuenfzehn_jahre_beispiele :
    anderweitigVerwertbar ⟨2022, 2, 1⟩ none ja ohneAusnahme none ⟨2037, 2, 2⟩ = .besteht ∧
    anderweitigVerwertbar ⟨2022, 2, 1⟩ none ja ohneAusnahme none ⟨2037, 2, 1⟩ = .nichtAusDieser ∧
    anderweitigVerwertbar ⟨2022, 2, 1⟩ (some ⟨2023, 1, 1⟩) ja ohneAusnahme none ⟨2037, 12, 1⟩ = .nichtAusDieser ∧
    anderweitigVerwertbar ⟨2022, 2, 1⟩ (some ⟨2023, 1, 1⟩) ja ohneAusnahme none ⟨2038, 1, 2⟩ = .besteht ∧
    anderweitigVerwertbar ⟨2021, 12, 31⟩ none ja ohneAusnahme none ⟨2040, 1, 1⟩ = .nichtAusDieser ∧
    anderweitigVerwertbar ⟨2022, 1, 1⟩ none ja ohneAusnahme none ⟨2040, 1, 1⟩ = .besteht ∧
    anderweitigVerwertbar ⟨2022, 2, 1⟩ none nein ohneAusnahme none ⟨2040, 1, 1⟩ = .nichtAusDieser ∧
    anderweitigVerwertbar ⟨2022, 2, 1⟩ none offen ohneAusnahme none ⟨2040, 1, 1⟩ = .offen ∧
    anderweitigVerwertbar ⟨2022, 2, 1⟩ none ja ⟨ja, nein, nein, nein, nein, nein⟩ none ⟨2040, 1, 1⟩ = .nichtAusDieser ∧
    anderweitigVerwertbar ⟨2022, 2, 1⟩ none ja ⟨nein, ja, nein, nein, nein, nein⟩ none ⟨2040, 1, 1⟩ = .nichtAusDieser ∧
    anderweitigVerwertbar ⟨2022, 2, 1⟩ none ja ⟨nein, nein, ja, nein, nein, nein⟩ none ⟨2040, 1, 1⟩ = .nichtAusDieser ∧
    anderweitigVerwertbar ⟨2022, 2, 1⟩ none ja ⟨nein, nein, nein, ja, nein, nein⟩ none ⟨2040, 1, 1⟩ = .nichtAusDieser ∧
    anderweitigVerwertbar ⟨2022, 2, 1⟩ none ja ⟨nein, nein, nein, nein, ja, nein⟩ none ⟨2040, 1, 1⟩ = .nichtAusDieser ∧
    anderweitigVerwertbar ⟨2022, 2, 1⟩ none ja ⟨nein, nein, nein, nein, nein, ja⟩ none ⟨2040, 1, 1⟩ = .nichtAusDieser ∧
    anderweitigVerwertbar ⟨2022, 2, 1⟩ none ja ohneAusnahme (some (⟨2027, 2, 2⟩, ja)) ⟨2040, 1, 1⟩ = .nichtAusDieser ∧
    anderweitigVerwertbar ⟨2022, 2, 1⟩ none ja ohneAusnahme (some (⟨2027, 2, 1⟩, ja)) ⟨2040, 1, 1⟩ = .besteht ∧
    anderweitigVerwertbar ⟨2022, 2, 1⟩ none ja ohneAusnahme (some (⟨2027, 2, 2⟩, nein)) ⟨2040, 1, 1⟩ = .besteht ∧
    anderweitigVerwertbar ⟨2022, 2, 1⟩ none ja ohneAusnahme (some (⟨2038, 1, 1⟩, ja)) ⟨2040, 1, 1⟩ = .offen ∧
    anderweitigVerwertbar ⟨2022, 2, 1⟩ none ja ohneAusnahme (some (⟨2038, 1, 1⟩, nein)) ⟨2040, 1, 1⟩ = .besteht := by decide

/-! ## Insolvenz des Werknutzungsberechtigten (§ 32) -/

/-- § 32 Abs 1: Der Werknutzungsberechtigte ist insolvent, der Urheber hat ihm das ausschließliche Recht zum Vervielfältigen und Verbreiten eingeräumt. Ob § 21 IO gilt, hängt davon ab, ob einer
    schon vollständig erfüllt hat; die frühe Übergabe des zu vervielfältigenden Werkstücks schließt das nicht aus und zählt daher nicht mit. Gilt für die Fassung seit 1. August 2010. `none`: Der
    Absatz sagt dazu nichts.
    @key 10001848/p32/abs1 -/
def verlagsWahlrecht (eroeffnung : Datum) (ausschliesslichVervielfaeltigenUndVerbreiten urheberFertig verlegerFertig _werkstueckUebergeben : Wertung) : Option AustrianLawLean.ZPO.Prozessfaehigkeit.Ausgang :=
  if (Datum.mk 2010 8 1).toTag ≤ eroeffnung.toTag then
    match ausschliesslichVervielfaeltigenUndVerbreiten with
    | .ja => some (AustrianLawLean.IO.Vertragserfuellung.wahlrecht .austausch urheberFertig verlegerFertig)
    | .nein => none
    | .offen => some .offen
  else none

theorem urhg_uebergabe_schliesst_ruecktritt_nicht_aus (t : Datum) (k a b x y : Wertung) : verlagsWahlrecht t k a b x = verlagsWahlrecht t k a b y := rfl

/-- § 32 Abs 2: Kann der Urheber vom Vertrag zurücktreten? Bei ausschließlichem Vervielfältigungs- und Verbreitungsrecht, wenn bei der Eröffnung mit der Vervielfältigung noch nicht begonnen war.
    `gerichtsfrist`: Tag, mit dem die vom Insolvenzgericht auf Antrag des Schuldners oder Verwalters gesetzte Frist endet; danach nicht mehr.
    @key 10001848/p32/abs2/satz1
    @key 10001848/p32/abs2/satz2 -/
def ruecktrittUrheber (eroeffnung : Datum) (ausschliesslichVervielfaeltigenUndVerbreiten begonnen : Wertung) (gerichtsfrist : Option Datum) (erklaert : Datum) : Anspruchsfolge :=
  if (Datum.mk 2010 8 1).toTag ≤ eroeffnung.toTag then
    let inFrist := match gerichtsfrist with
      | some f => Wertung.ofBool (decide (erklaert.toTag ≤ f.toTag))
      | none => ja
    folgtWenn (und ausschliesslichVervielfaeltigenUndVerbreiten (und (nicht begonnen) inFrist))
  else .offen

theorem urhg_insolvenz_beispiele :
    verlagsWahlrecht ⟨2027, 1, 1⟩ ja nein nein ja = some .besteht ∧ verlagsWahlrecht ⟨2010, 7, 31⟩ ja nein nein ja = none ∧ verlagsWahlrecht ⟨2010, 8, 1⟩ ja nein nein ja = some .besteht ∧
    verlagsWahlrecht ⟨2027, 1, 1⟩ nein nein nein ja = none ∧ verlagsWahlrecht ⟨2027, 1, 1⟩ offen nein nein ja = some .offen ∧
    ruecktrittUrheber ⟨2027, 1, 1⟩ ja nein none ⟨2027, 3, 1⟩ = .besteht ∧ ruecktrittUrheber ⟨2027, 1, 1⟩ ja ja none ⟨2027, 3, 1⟩ = .nichtAusDieser ∧
    ruecktrittUrheber ⟨2027, 1, 1⟩ nein nein none ⟨2027, 3, 1⟩ = .nichtAusDieser ∧ ruecktrittUrheber ⟨2027, 1, 1⟩ ja offen none ⟨2027, 3, 1⟩ = .offen ∧
    ruecktrittUrheber ⟨2027, 1, 1⟩ ja nein (some ⟨2027, 3, 1⟩) ⟨2027, 3, 1⟩ = .besteht ∧ ruecktrittUrheber ⟨2027, 1, 1⟩ ja nein (some ⟨2027, 3, 1⟩) ⟨2027, 3, 2⟩ = .nichtAusDieser ∧
    ruecktrittUrheber ⟨2010, 7, 31⟩ ja nein none ⟨2027, 3, 1⟩ = .offen ∧ ruecktrittUrheber ⟨2010, 8, 1⟩ ja nein none ⟨2027, 3, 1⟩ = .besteht := by decide

end AustrianLawLean.UrhG.PauschalUndInsolvenz

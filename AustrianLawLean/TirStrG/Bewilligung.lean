import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.GrundverkehrFrist

/-!
# Tiroler Straßengesetz: Baubewilligung, Erhaltung und gesetzmäßiger Zustand (§§ 44, 46, 48, 74b)

Fassung: RIS, Landesrecht Tirol, Stichtag 30. Dezember 2026 (CC BY 4.0), Gesetzesnummer 20000250. Geltende Dokumente: § 44 (`LTI40039642`),
§ 46 (`LTI40019099`), § 48 (`LTI40019101`) (beide ab 1. 4. 1989), § 74b (`LTI40019129`) (ab 1. 3. 1998).
Zitate (RIS, Landesrecht Tirol, Gesetzesnummer 20000250):
* **§ 44 Abs 2:** „Das Ansuchen ist abzuweisen, wenn das Bauvorhaben den Erfordernissen nach § 37 Abs. 1 nicht entspricht.“
* **§ 44 Abs 6:** „Die Straßenbaubewilligung erlischt, wenn mit der Ausführung des Bauvorhabens nicht binnen fünf Jahren nach dem Eintritt der Rechtskraft der Bewilligung begonnen wurde. Diese Frist ist auf Antrag des Straßenverwalters um höchstens drei Jahre zu verlängern, wenn der Baubeginn ohne sein Verschulden verzögert wurde.“
* **§ 46 Abs 2 Satz 1:** „Brücken aus Stahl, Stahlbeton, Beton oder Mauerwerk, die keine Holzbauteile enthalten und nicht älter als 50 Jahre sind, müssen mindestens alle sechs Jahre, alle anderen Brücken mindestens alle drei Jahre auf ihre Tragfähigkeit und Standsicherheit geprüft werden.“
* **§ 46 Abs 3 Satz 1:** „Der Straßenverwalter kann von der Durchführung des Winterdienstes auf einer Straße oder auf Teilen davon absehen, wenn a) die Straße bzw. der betreffende Straßenteil nicht der Deckung eines dringenden öffentlichen Verkehrsbedürfnisses dient und b) die Durchführung des Winterdienstes einen unverhältnismäßig hohen Aufwand erfordern würde.“
* **§ 48 Abs 1 Satz 2:** „Sucht der Straßenverwalter nicht innerhalb eines Monats nach der Zustellung des Untersagungsbescheides nachträglich um die Straßenbaubewilligung an oder wird diese versagt, so hat die Behörde dem Straßenverwalter die Beseitigung der Straße bzw. der daran vorgenommenen Änderung und die Wiederherstellung des früheren Zustandes aufzutragen.“
* **§ 48 Abs 6 Satz 1:** „Wird durch einen Sondergebrauch das Schutzinteresse der Straße nach § 2 Abs. 9 lit. a wesentlich beeinträchtigt, so hat die Behörde - unabhängig davon, ob der Straßenverwalter diesem Sondergebrauch zugestimmt hat oder nicht - die sofortige Unterlassung dieses Sondergebrauches sowie die entsprechende Änderung oder die Beseitigung der im Rahmen dieses Sondergebrauches allenfalls errichteten Anlagen aufzutragen.“
* **§ 74b Abs 3:** „Die Bewilligung erlischt, wenn mit der Ausführung des Vorhabens nicht binnen drei Jahren nach dem Eintritt der Rechtskraft der Bewilligung begonnen wurde. Diese Frist ist auf Antrag des über die Straße Verfügungsberechtigten um höchstens ein Jahr zu verlängern, wenn der Baubeginn ohne sein Verschulden verzögert wurde.“

Keine Rechtsauskunft. Siehe README.

## Rechtsprechung

VwGH-Rechtssätze, RIS-Normsuche vom 30. 12. 2026 (`LStG Tir §…`): § 44 51 Treffer (zehn gesehen), § 46 11 (zehn, teils zum Gesetz 1951), § 48 15 (zehn), § 74b 1.
* VwGH 25. 4. 2018, Ra 2018/06/0046, ECLI:AT:VWGH:2018:RA2018060046.L02: Bindung der Behörde an Straßenfluchtlinien eines Bebauungsplans (§ 44 Abs 5, nicht modelliert).
* VwGH 28. 2. 2006, 2002/06/0051, ECLI:AT:VWGH:2006:2002060051.X01: Aus §§ 40, 48 Abs 1 und 2, 74a, 74b folgt kein subjektiv-öffentliches Recht des Straßenerhalters auf Aufträge gegen Dritte.
Zu den Fristen der §§ 44 Abs 6, 48 und 74b Abs 3 fand sich in den gesehenen Rechtssätzen nichts.

## Geltungsbeginn und Stichtage

§ 46, § 48 und § 44 Abs 2, 4 und 6 gelten nach den gelesenen Fassungen seit 1. 4. 1989 (§ 44 Abs 6 damals als Abs 5 gezählt). Die Voraussetzung des Seveso-Gefährdungsbereichs
(§ 44 Abs 3) steht in den gelesenen Fassungen ab 1. 6. 2015, nicht in der bis dahin geltenden: Vor dem 1. 6. 2015 wird sie nicht geprüft. § 74b ab 1. 3. 1998.

## Fristen

Alle Funktionen, die ein Fristende mit Kalender rechnen, sagen für Ereignisse vor dem 1. 1. 2000 `none` (Erlöschen: Rechtskraft vor 2000).

Die Monatsfrist des § 48 ist ein Anbringen in einem Verfahren (`GrundverkehrFrist.antragsfrist`: Ende an freiem Tag nach § 33 Abs 2 AVG oder Art 5 EuFrÜb, dazwischen
`offen`, Frühjahr 2020). Die Sechswochenfrist des § 48 Abs 3 läuft der Behörde. Die Fristen der §§ 44 Abs 6 und 74b Abs 3 beenden eine Bewilligung, wenn bis
dahin nicht begonnen wurde: Ob ein Ende an einem freien Tag rückt, ist offen (Lesart); auch die Berührung des Frühjahrs 2020 gibt `offen`.

## Befunde

* **Zum Beispiel: Eine am 10. Juni 2026 rechtskräftige Straßenbaubewilligung ohne Baubeginn ist am 11. Juni 2031 erloschen (`bewilligung_braucht_beginn`); nach den Beispielen kann um höchstens drei Jahre verlängert werden, bei privaten Straßen um eines.**
* **Eine nachträglich rechtzeitig beantragte Bewilligung hindert die Beseitigung, solange sie nicht versagt ist (`rechtzeitig_hindert_beseitigung`).**
* **Ein Sondergebrauch, der die Straße wesentlich beeinträchtigt, ist auch mit Zustimmung des Straßenverwalters zu unterlassen (`zustimmung_hilft_nicht`).**

## Nicht modelliert

* @nicht-modelliert 20000250/p44/abs1: Entscheidung durch schriftlichen Bescheid
* @nicht-modelliert 20000250/p44/abs5: Bindung an den Flächenwidmungs- und Bebauungsplan; `zuErteilen` setzt sie als eingehalten voraus
* @nicht-modelliert 20000250/p44/abs7: andere oder zusätzliche Auflagen bei Gefährdung der Nachbarn
* @nicht-modelliert 20000250/p44/abs8: Anzeige der Fertigstellung ohne Frist
* @nicht-modelliert 20000250/p46/abs1: Zustand ‚angemessen und zumutbar‘, ohne Maßstab
* @nicht-modelliert 20000250/p46/abs2/satz2: Ergebnis der Prüfung in einem Befund festhalten (Dokumentation)
* @nicht-modelliert 20000250/p46/abs2/satz3: Aufbewahrung des Befunds durch den Straßenverwalter
* @nicht-modelliert 20000250/p48/abs6/satz2: Befugnis der Behörde bei Gefahr im Verzug auf Kosten des Eigentümers, ohne Pflicht
* @nicht-modelliert 20000250/p48/abs5: Auftrag bei Verletzung der Erhaltungspflichten
* @nicht-modelliert 20000250/p48/abs4: Anzeigepflichtige Vorhaben ohne Anzeige: Untersagung, dann Frist von einem Monat wie in `beseitigungAufzutragen`; die Varianten der Sätze 1 und 3 sind nicht eigens modelliert (Satz 2 rechnet `beseitigungAufzutragen` mit)
* @nicht-modelliert 20000250/p74b/abs1: Entscheidung durch schriftlichen Bescheid
* @nicht-modelliert 20000250/p74b/abs4: andere oder zusätzliche Auflagen bei Gefährdung der Nachbarn
* § 48 Abs 1 Satz 1 (Untersagung der Ausführung) und Abs 3 Satz 2 bis 4 (Ansuchen binnen eines Monats, Beseitigung).
* § 43 Abs 2 (Änderungswünsche der Eigentümer).
* § 46 Abs 2 Satz 2 und 3 (Befund), § 48 Abs 4 Satz 3 und Abs 6 Satz 2 (Gefahr im Verzug); § 74b Abs 1, 4.
* Die Bewilligung mit Bedingungen und Auflagen (§ 44 Abs 4 Satz 2, § 74b Abs 2) und die Voraussetzungen des § 37 Abs 1 selbst (Wertungen der Eingabe).
-/

-- Modultabelle: §§ 44, 46, 48, 74b Tiroler Straßengesetz (Straßenbaubewilligung und ihr Erlöschen, Brückenprüfung, Winterdienst, Beseitigungsauftrag, private Straßen) | `rechtzeitig_hindert_beseitigung`, `zustimmung_hilft_nicht`

namespace AustrianLawLean.TirStrG.Bewilligung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.GrundverkehrFrist (antragsfrist behoerdenfrist endeMitOderOhne offenBis beruehrt2020 verlaengertAntrag)

/-- Inkrafttreten des Gesetzes. -/
def giltAb : Datum := ⟨1989, 4, 1⟩
/-- Ab diesem Tag wird § 44 Abs 3 (Seveso) geprüft. -/
def giltAbSeveso : Datum := ⟨2015, 6, 1⟩
/-- Fristenden mit Verschiebung am freien Tag rechnet das Modell erst ab 2000 (der Kalender beginnt dort). -/
def ab2000 : Datum := ⟨2000, 1, 1⟩
/-- § 74b in der gelesenen Fassung. -/
def giltAb74b : Datum := ⟨1998, 3, 1⟩

/-! ## § 44 Abs 2 bis 4: Entscheidung über das Ansuchen -/

/-- Das Ansuchen um die Straßenbaubewilligung. -/
structure Ansuchen where
  /-- Entscheidungstag. -/
  tag : Datum
  /-- Ein Grund für die Zurückweisung liegt vor. -/
  zurueckweisungsgrund : Bool
  /-- Entspricht das Vorhaben den Erfordernissen nach § 37 Abs 1? -/
  entspricht37 : Wertung
  /-- Hauptverkehrsstraße, die im Gefährdungsbereich eines Seveso-Betriebes neu gebaut oder geändert wird. -/
  sevesoHauptverkehrsstrasse : Bool
  /-- Überwiegt das öffentliche Interesse am Vorhaben jenes am angemessenen Sicherheitsabstand? -/
  interesseUeberwiegt : Wertung

/-- **§ 44 Abs 2 bis 4**: Ist die Bewilligung (entsprechend dem Ansuchen, allenfalls mit Auflagen) zu erteilen? `ja`: kein Zurückweisungs- und kein Abweisungsgrund.
    `nein`: abzuweisen (Abs 2) bzw. nicht zu erteilen (Abs 3, ‚darf nur erteilt werden, wenn‘). `none`: Zurückweisungsgrund (dann nicht über die Bewilligung zu
    entscheiden) oder vor 1989. Angenommen ist, dass das Ansuchen die durch Flächenwidmungs- oder Bebauungsplan bestimmte Trasse einhält: An sie ist die
    Behörde gebunden (§ 44 Abs 5); eine Abweichung prüft das Modell nicht. Änderungswünsche der Eigentümer, denen nach § 43 Abs 2 zu
    entsprechen ist, sind nicht modelliert: `ja` heißt nur, dass kein Grund gegen die Bewilligung vorliegt.
    @key 20000250/p44/abs2
    @key 20000250/p44/abs3
    @key 20000250/p44/abs4 -/
def zuErteilen (a : Ansuchen) : Option Wertung :=
  if a.tag.lt giltAb then none
  else if a.zurueckweisungsgrund then none
  else some <|
    und a.entspricht37 (if a.sevesoHauptverkehrsstrasse && giltAbSeveso.le a.tag then a.interesseUeberwiegt else ja)

/-- **Ohne die Erfordernisse des § 37 Abs 1 keine Bewilligung.** -/
theorem ohne_37_keine_bewilligung (a : Ansuchen) (h : a.entspricht37 = nein) (w : Wertung) (hz : zuErteilen a = some w) : w = nein := by
  unfold zuErteilen at hz
  split at hz
  · simp at hz
  · split at hz
    · simp at hz
    · simp only [Option.some.injEq, h] at hz; rw [← hz]; simp [und]

/-- Muster eines entscheidungsreifen Ansuchens. -/
def musterAnsuchen : Ansuchen :=
  { tag := ⟨2026, 6, 1⟩, zurueckweisungsgrund := false, entspricht37 := ja, sevesoHauptverkehrsstrasse := false, interesseUeberwiegt := nein }

example : zuErteilen musterAnsuchen = some ja ∧ zuErteilen { musterAnsuchen with entspricht37 := nein } = some nein
    ∧ zuErteilen { musterAnsuchen with entspricht37 := offen } = some offen
    ∧ zuErteilen { musterAnsuchen with zurueckweisungsgrund := true } = none
    ∧ zuErteilen { musterAnsuchen with sevesoHauptverkehrsstrasse := true } = some nein
    ∧ zuErteilen { musterAnsuchen with sevesoHauptverkehrsstrasse := true, interesseUeberwiegt := ja } = some ja
    ∧ zuErteilen { musterAnsuchen with sevesoHauptverkehrsstrasse := true, tag := ⟨2015, 5, 31⟩ } = some ja
    ∧ zuErteilen { musterAnsuchen with sevesoHauptverkehrsstrasse := true, tag := ⟨2015, 6, 1⟩ } = some nein
    ∧ zuErteilen { musterAnsuchen with tag := ⟨1989, 3, 31⟩ } = none := by decide
example : (nein : Wertung) = nein := ohne_37_keine_bewilligung { musterAnsuchen with entspricht37 := nein } rfl nein (by decide)

/-! ## § 44 Abs 6 und § 74b Abs 3: Erlöschen der Bewilligung -/

/-- Ist am Tag `tag` noch Zeit, mit der Ausführung zu beginnen? Ende `monate` nach der Rechtskraft; Ende an freiem Tag offen; Frühjahr 2020 offen bis zum
    verlängerten Ende. -/
def beginnFristOffen (rechtskraft : Datum) (monate : Nat) (tag : Datum) : Wertung :=
  if rechtskraft.lt ab2000 then offen else
  let ende := rechtskraft.plusMonate monate
  offenBis ((endeMitOderOhne ende).rechtzeitig tag.toTag) (beruehrt2020 rechtskraft ende)
    (endeMitOderOhne (verlaengertAntrag rechtskraft ende)) tag

/-- Gemeinsame Regel für beide Bewilligungsarten: Grundfrist `grund` Monate, Verlängerung `verlaengert` Monate, höchstens `hoechst`. `beginn`: Tag des Beginns der
    Ausführung (`none`: noch nicht). -/
def erloschen (grund hoechst : Nat) (rechtskraft : Datum) (verlaengert : Nat) (beginn : Option Datum) (tag : Datum) : Option Wertung :=
  if rechtskraft.lt ab2000 ∨ hoechst < verlaengert ∨ tag.lt rechtskraft then none
  else
    let letzte := match beginn with
      | some b => if b.le tag then b else tag
      | none => tag
    some (nicht (beginnFristOffen rechtskraft (grund + verlaengert) letzte))

/-- **§ 44 Abs 6**: Ist die Straßenbaubewilligung am Tag `tag` erloschen? `verlaengertMonate`: die bewilligte Verlängerung (höchstens 36 Monate, nur bei Verzögerung ohne
    Verschulden des Straßenverwalters; das prüft der Bescheid). `none`: unmögliche Eingabe, Rechtskraft vor 2000 oder Stichtag vor der Rechtskraft.
    @key 20000250/p44/abs6/satz1-2 -/
def strassenbaubewilligungErloschen := erloschen 60 36

/-- **§ 74b Abs 3**: Ist die Bewilligung für eine private Straße erloschen? Drei Jahre, Verlängerung um höchstens ein Jahr.
    @key 20000250/p74b/abs3/satz1-2 -/
def privatstrassenBewilligungErloschen := erloschen 36 12

/-- **§ 44 Abs 6 Satz 2 bzw. § 74b Abs 3 Satz 2**: Ist die Frist zu verlängern? Auf Antrag und wenn der Baubeginn ohne Verschulden verzögert wurde.
    @key 20000250/p44/abs6/satz2 -/
def verlaengerungZuBewilligen (antrag : Bool) (verzoegertOhneVerschulden : Wertung) : Wertung :=
  if !antrag then nein else verzoegertOhneVerschulden

/-- **Wird nicht begonnen, ist die Bewilligung nach dem Ende erloschen** (hier Rechtskraft 10. Juni 2026; der fünfte Jahrestag ist ein Dienstag). -/
theorem bewilligung_braucht_beginn :
    strassenbaubewilligungErloschen ⟨2026, 6, 10⟩ 0 none ⟨2031, 6, 10⟩ = some nein ∧
    strassenbaubewilligungErloschen ⟨2026, 6, 10⟩ 0 none ⟨2031, 6, 11⟩ = some ja := by decide +kernel

/-- Mit Beginn am letzten Tag erlischt nichts; mit 36 Monaten Verlängerung läuft die Frist bis 10. Juni 2034; 37 Monate gibt es nicht. -/
example : strassenbaubewilligungErloschen ⟨2026, 6, 10⟩ 0 (some ⟨2031, 6, 10⟩) ⟨2040, 1, 1⟩ = some nein ∧
    strassenbaubewilligungErloschen ⟨2026, 6, 10⟩ 0 (some ⟨2031, 6, 11⟩) ⟨2040, 1, 1⟩ = some ja ∧
    strassenbaubewilligungErloschen ⟨2026, 6, 10⟩ 0 (some ⟨2035, 1, 1⟩) ⟨2031, 6, 1⟩ = some nein ∧
    strassenbaubewilligungErloschen ⟨2026, 6, 10⟩ 36 none ⟨2034, 6, 9⟩ = some nein ∧
    strassenbaubewilligungErloschen ⟨2026, 6, 10⟩ 36 none ⟨2034, 6, 13⟩ = some ja ∧
    strassenbaubewilligungErloschen ⟨2026, 6, 10⟩ 37 none ⟨2035, 1, 1⟩ = none ∧
    strassenbaubewilligungErloschen ⟨1999, 12, 31⟩ 0 none ⟨2030, 1, 1⟩ = none ∧
    strassenbaubewilligungErloschen ⟨2026, 6, 10⟩ 0 none ⟨2026, 6, 9⟩ = none := by decide +kernel
/-- Jahrestag Samstag 7. Juni 2031 (Rechtskraft 7. Juni 2026): Ob Montag, 9. Juni, noch genügt, ist offen. -/
example : strassenbaubewilligungErloschen ⟨2026, 6, 7⟩ 0 none ⟨2031, 6, 9⟩ = some offen := by decide +kernel
/-- Private Straße: drei Jahre, mit Verlängerung höchstens vier. Der dritte Jahrestag ist Sonntag, der 10. Juni 2029. -/
example : privatstrassenBewilligungErloschen ⟨2026, 6, 10⟩ 0 none ⟨2029, 6, 10⟩ = some nein ∧
    privatstrassenBewilligungErloschen ⟨2026, 6, 10⟩ 0 none ⟨2029, 6, 11⟩ = some offen ∧
    privatstrassenBewilligungErloschen ⟨2026, 6, 10⟩ 0 none ⟨2029, 6, 12⟩ = some ja ∧
    privatstrassenBewilligungErloschen ⟨2026, 6, 10⟩ 12 none ⟨2030, 6, 10⟩ = some nein ∧
    privatstrassenBewilligungErloschen ⟨2026, 6, 10⟩ 13 none ⟨2031, 6, 10⟩ = none ∧
    privatstrassenBewilligungErloschen ⟨1999, 12, 31⟩ 0 none ⟨2030, 1, 1⟩ = none := by decide +kernel
example : verlaengerungZuBewilligen true ja = ja ∧ verlaengerungZuBewilligen false ja = nein ∧ verlaengerungZuBewilligen true offen = offen ∧
    verlaengerungZuBewilligen true nein = nein := by decide

/-! ## § 74b Abs 2: Bewilligung einer privaten Straße -/

/-- Ausgang für das Ansuchen um eine private Straße. -/
inductive Privatbewilligung where
  /-- Alle drei Voraussetzungen stehen fest: zu erteilen. -/
  | zuErteilen
  /-- Eine Voraussetzung fehlt: Abs 2 gibt keinen Anspruch (dass abzuweisen ist, sagt der Text nicht ausdrücklich). -/
  | keinAnspruchAusAbs2
  | offen
  deriving DecidableEq, Repr

/-- **§ 74b Abs 2**: gefahrlose Benützbarkeit, Leichtigkeit und Flüssigkeit des Verkehrs, keine unzumutbaren Beeinträchtigungen der Nachbarn und Grundstücke.
    @key 20000250/p74b/abs2 -/
def privatstrasse (tag : Datum) (ohneGefahr fluessig keineUnzumutbaren : Wertung) : Option Privatbewilligung :=
  if tag.lt giltAb74b then none
  else some <| match und (und ohneGefahr fluessig) keineUnzumutbaren with
    | .ja => .zuErteilen
    | .nein => .keinAnspruchAusAbs2
    | .offen => .offen

example : privatstrasse ⟨2026, 1, 1⟩ ja ja ja = some .zuErteilen ∧ privatstrasse ⟨2026, 1, 1⟩ ja ja nein = some .keinAnspruchAusAbs2
    ∧ privatstrasse ⟨2026, 1, 1⟩ ja Wertung.offen ja = some .offen ∧ privatstrasse ⟨1998, 2, 28⟩ ja ja ja = none := by decide

/-! ## § 46 Abs 2 und 3: Brücken und Winterdienst -/

/-- Baustoff einer Brücke. -/
inductive Baustoff where
  | stahl
  | stahlbeton
  | beton
  | mauerwerk
  | anderer
  deriving DecidableEq, Repr

/-- **§ 46 Abs 2 Satz 1**: Höchster Abstand der Prüfungen in Jahren. Sechs Jahre nur für Stahl, Stahlbeton, Beton oder Mauerwerk ohne Holzbauteile und nicht älter als 50
    Jahre (am 50. Jahrestag der Errichtung: nicht älter, Lesart); sonst drei. `none` vor 1989 oder vor der Errichtung.
    @key 20000250/p46/abs2/satz1 -/
def pruefAbstandJahre (stichtag errichtet : Datum) (b : Baustoff) (holzbauteile : Bool) : Option Nat :=
  if stichtag.lt giltAb ∨ stichtag.lt errichtet then none
  else some <|
    if b != .anderer && !holzbauteile && stichtag.le (errichtet.plusJahre 50) then 6 else 3

/-- **§ 46 Abs 3**: Darf der Straßenverwalter vom Winterdienst absehen? Nur wenn beides: die Straße deckt kein dringendes öffentliches Verkehrsbedürfnis und der Aufwand
    wäre unverhältnismäßig. `ja` ist eine Befugnis (‚kann‘), keine Pflicht; er hat es unverzüglich der Straßenpolizeibehörde mitzuteilen (nicht modelliert).
    @key 20000250/p46/abs3 -/
def winterdienstVerzichtbar (tag : Datum) (dringendesBeduerfnis unverhaeltnismaessigerAufwand : Wertung) : Option Wertung :=
  if tag.lt giltAb then none else some (und (nicht dringendesBeduerfnis) unverhaeltnismaessigerAufwand)

/-- **Holz verkürzt den Abstand auf drei Jahre**, gleich aus welchem Baustoff sonst. -/
theorem holz_dreijaehrig (s e : Datum) (b : Baustoff) (n : Nat) (h : pruefAbstandJahre s e b true = some n) : n = 3 := by
  unfold pruefAbstandJahre at h
  split at h
  · simp at h
  · simp at h; exact h.symm

example : pruefAbstandJahre ⟨2026, 1, 1⟩ ⟨2000, 6, 1⟩ .stahl false = some 6 ∧ pruefAbstandJahre ⟨2026, 1, 1⟩ ⟨2000, 6, 1⟩ .beton true = some 3 ∧
    pruefAbstandJahre ⟨2026, 1, 1⟩ ⟨2000, 6, 1⟩ .anderer false = some 3 ∧ pruefAbstandJahre ⟨2026, 6, 1⟩ ⟨1976, 6, 1⟩ .mauerwerk false = some 6 ∧
    pruefAbstandJahre ⟨2026, 6, 2⟩ ⟨1976, 6, 1⟩ .mauerwerk false = some 3 ∧ pruefAbstandJahre ⟨2026, 1, 1⟩ ⟨2027, 1, 1⟩ .stahl false = none := by decide +kernel
example : winterdienstVerzichtbar ⟨2026, 1, 1⟩ nein ja = some ja ∧ winterdienstVerzichtbar ⟨2026, 1, 1⟩ ja ja = some nein ∧
    winterdienstVerzichtbar ⟨2026, 1, 1⟩ nein nein = some nein ∧ winterdienstVerzichtbar ⟨2026, 1, 1⟩ offen ja = some offen := by decide
example : (3 : Nat) = 3 := holz_dreijaehrig ⟨2026, 1, 1⟩ ⟨2000, 6, 1⟩ .stahl 3 (by decide +kernel)

/-! ## § 48: Herstellung des gesetzmäßigen Zustandes -/

/-- **§ 48 Abs 1 Satz 1**: Ist dem Straßenverwalter die Fortsetzung der Arbeiten zu untersagen? `bewilligungspflichtig` heißt nach § 40 Abs 1,
    `ohneBewilligung`: keine rechtskräftige Straßenbaubewilligung liegt vor, `abweichung`: die Ausführung weicht so ab, dass auch bei
    einer bestehenden Straße eine Bewilligung nötig wäre. `none` vor 2000.
    @key 20000250/p48/abs1/satz1 -/
def fortsetzungUntersagen (tag : Datum) (bewilligungspflichtig ohneBewilligung abweichung : Wertung) : Option Wertung :=
  if tag.lt ab2000 then none else some (und bewilligungspflichtig (oder ohneBewilligung abweichung))

/-- Ohne Bewilligung, mit Abweichung, bewilligungsfrei, keines von beidem und offen. -/
example : fortsetzungUntersagen ⟨2026, 6, 1⟩ ja ja nein = some ja ∧ fortsetzungUntersagen ⟨2026, 6, 1⟩ ja nein ja = some ja ∧
    fortsetzungUntersagen ⟨2026, 6, 1⟩ nein ja ja = some nein ∧ fortsetzungUntersagen ⟨2026, 6, 1⟩ ja nein nein = some nein ∧
    fortsetzungUntersagen ⟨2026, 6, 1⟩ ja offen nein = some offen ∧ fortsetzungUntersagen ⟨1999, 12, 31⟩ ja ja nein = none := by decide

/-- **§ 48 Abs 1 Satz 2, Abs 2 und Abs 4 Satz 2**: Ist am Tag `tag` die Beseitigung aufzutragen? `zustellung`: Zustellung des Untersagungsbescheides (Abs 1, 4) bzw. der
    Androhung (Abs 2); `nachgeholt`: Tag des nachträglichen Ansuchens (Abs 1, 2) bzw. der Anzeige (Abs 4); `versagt`: Bewilligung versagt bzw. Vorhaben untersagt, weil es
    § 37 Abs 1 nicht entspricht. Die Frist ist ein Monat. `nein` heißt: derzeit nicht. `none` bei Zustellung vor 2000 oder einem Tag vor der Zustellung.
    @key 20000250/p48/abs1/satz2
    @key 20000250/p48/abs2
    Nach § 48 Abs 3 Satz 2 gilt dies sinngemäß, wenn ein angezeigtes Vorhaben untersagt wird, weil es eine Bewilligung braucht; nach Satz 3 ist
    bei Untersagung wegen § 37 Abs 1 die Beseitigung ohne Frist aufzutragen (Eingabe `versagt`).
    @key 20000250/p48/abs3/satz2
    @key 20000250/p48/abs3/satz3 -/
def beseitigungAufzutragen (zustellung : Datum) (nachgeholt : Option Datum) (versagt : Bool) (tag : Datum) : Option Wertung :=
  if zustellung.lt ab2000 ∨ tag.lt zustellung then none
  else
    let frist := antragsfrist zustellung (zustellung.plusMonate 1)
    some <|
      if versagt then ja
      else match nachgeholt with
        | some a => if a.le tag then nicht (frist a) else nicht (frist tag)
        | none => nicht (frist tag)

/-- **Ein rechtzeitiges Ansuchen hindert die Beseitigung**, solange nicht versagt ist. -/
theorem rechtzeitig_hindert_beseitigung (z a t : Datum) (h : antragsfrist z (z.plusMonate 1) a = ja) (hz : z.lt ab2000 = false)
    (ht : t.lt z = false) (hat : a.le t = true) : beseitigungAufzutragen z (some a) false t = some nein := by
  simp [beseitigungAufzutragen, hz, ht, hat, h, nicht]

/-- Zustellung Mittwoch 10. Juni 2026: ein Monat endet Freitag 10. Juli. -/
example : beseitigungAufzutragen ⟨2026, 6, 10⟩ none false ⟨2026, 7, 10⟩ = some nein ∧
    beseitigungAufzutragen ⟨2026, 6, 10⟩ none false ⟨2026, 7, 11⟩ = some ja ∧
    beseitigungAufzutragen ⟨2026, 6, 10⟩ (some ⟨2026, 7, 10⟩) false ⟨2027, 1, 1⟩ = some nein ∧
    beseitigungAufzutragen ⟨2026, 6, 10⟩ (some ⟨2026, 7, 11⟩) false ⟨2027, 1, 1⟩ = some ja ∧
    beseitigungAufzutragen ⟨2026, 6, 10⟩ (some ⟨2026, 7, 10⟩) true ⟨2027, 1, 1⟩ = some ja ∧
    beseitigungAufzutragen ⟨2026, 6, 10⟩ (some ⟨2027, 5, 1⟩) false ⟨2026, 7, 11⟩ = some ja ∧
    beseitigungAufzutragen ⟨2026, 6, 10⟩ none false ⟨2026, 6, 9⟩ = none ∧
    beseitigungAufzutragen ⟨1999, 12, 31⟩ none false ⟨2026, 1, 1⟩ = none := by decide +kernel
/-- Zustellung 31. Jänner 2027: ein Monat endet am Sonntag 28. Februar, verschoben auf Montag 1. März. -/
example : beseitigungAufzutragen ⟨2027, 1, 31⟩ none false ⟨2027, 3, 1⟩ = some nein ∧
    beseitigungAufzutragen ⟨2027, 1, 31⟩ none false ⟨2027, 3, 2⟩ = some ja := by decide +kernel
example : beseitigungAufzutragen ⟨2026, 6, 10⟩ (some ⟨2026, 7, 1⟩) false ⟨2026, 8, 1⟩ = some nein :=
  rechtzeitig_hindert_beseitigung _ _ _ (by decide +kernel) (by decide) (by decide) (by decide)

/-- **§ 48 Abs 3 Satz 1**: Ist die Fortsetzung der Arbeiten bis zum Fristablauf zu untersagen, weil vor Ablauf von sechs Wochen ab der Anzeige begonnen wurde?
    `zugestimmtInFrist`: Die Behörde hat der Ausführung vor dem Ablauf schriftlich zugestimmt (§ 40 Abs 5). `tag` ist der Tag der
    Entscheidung: Nach Ablauf der sechs Wochen kann nicht mehr untersagt werden. `none` bei Beginn vor der Anzeige (dann Abs 4), Entscheidung
    vor dem Beginn oder Anzeige vor 2000.
    @key 20000250/p48/abs3/satz1 -/
def vorzeitigerBeginnUntersagen (anzeige beginn : Datum) (zugestimmtInFrist : Bool) (tag : Datum) : Option Wertung :=
  if anzeige.lt ab2000 ∨ beginn.lt anzeige ∨ tag.lt beginn then none
  else some <| if zugestimmtInFrist then nein
    else und (behoerdenfrist anzeige (Datum.plusTage anzeige 42) beginn) (behoerdenfrist anzeige (Datum.plusTage anzeige 42) tag)

/-- Anzeige Montag 1. Juni 2026: sechs Wochen enden Montag 13. Juli. -/
example : vorzeitigerBeginnUntersagen ⟨2026, 6, 1⟩ ⟨2026, 7, 13⟩ false ⟨2026, 7, 13⟩ = some ja ∧
    vorzeitigerBeginnUntersagen ⟨2026, 6, 1⟩ ⟨2026, 6, 2⟩ false ⟨2026, 7, 14⟩ = some nein ∧
    vorzeitigerBeginnUntersagen ⟨2026, 6, 1⟩ ⟨2026, 7, 14⟩ false ⟨2026, 7, 14⟩ = some nein ∧
    vorzeitigerBeginnUntersagen ⟨2026, 6, 1⟩ ⟨2026, 6, 2⟩ true ⟨2026, 6, 2⟩ = some nein ∧
    vorzeitigerBeginnUntersagen ⟨2026, 6, 1⟩ ⟨2026, 5, 31⟩ false ⟨2026, 5, 31⟩ = none := by decide +kernel

/-- **§ 48 Abs 6 Satz 1**: Ist die sofortige Unterlassung eines Sondergebrauchs aufzutragen? Entscheidend ist die wesentliche Beeinträchtigung des Schutzinteresses nach
    § 2 Abs 9 lit a; die Zustimmung des Straßenverwalters ist unerheblich. `none` vor 1989.
    @key 20000250/p48/abs6/satz1 -/
def sondergebrauchUntersagen (tag : Datum) (wesentlichBeeintraechtigt : Wertung) (_zugestimmt : Bool) : Option Wertung :=
  if tag.lt giltAb then none else some wesentlichBeeintraechtigt

/-- Entfaltet nur die Definition (`rfl`). **Die Zustimmung des Straßenverwalters hilft nicht.** -/
theorem zustimmung_hilft_nicht (t : Datum) (w : Wertung) : sondergebrauchUntersagen t w true = sondergebrauchUntersagen t w false := rfl

example : sondergebrauchUntersagen ⟨2026, 1, 1⟩ ja true = some ja ∧ sondergebrauchUntersagen ⟨2026, 1, 1⟩ nein false = some nein ∧
    sondergebrauchUntersagen ⟨2026, 1, 1⟩ offen true = some offen ∧ sondergebrauchUntersagen ⟨1989, 3, 31⟩ ja true = none := by decide
example : sondergebrauchUntersagen ⟨2026, 1, 1⟩ ja true = sondergebrauchUntersagen ⟨2026, 1, 1⟩ ja false := zustimmung_hilft_nicht _ _

end AustrianLawLean.TirStrG.Bewilligung

import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# e-card, ELSY, Notfallsdaten, Kontrollen und Mitwirkung (§§ 31a bis 32h ASVG)

Fassung: RIS, geltende Fassung am 29. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`): § 31a (`NOR40272339`), § 31b
(`NOR40264335`), § 31d (`NOR40272331`), § 32 (`NOR40211033`), § 32a (`NOR40211034`), § 32b (`NOR40259065`), § 32h
(`NOR40174088`).

Künftig, ab 1. Jänner 2027: § 32a (`NOR40279629`) und § 32b (`NOR40279576`); § 32a hat dann einen neuen Abs 4 (BGBl. I
Nr. 62/2026), § 32b eine neue Überschrift und einen neuen Abs 2 (BGBl. I Nr. 64/2026).

Verordnung über Lichtbilder auf e-cards (BGBl. II Nr. 231/2019, Gesetzesnummer 20010735), dieselbe Abfrage: § 2
(`NOR40216940`), § 3 (`NOR40221652`).

Geltung: die am 29. Dezember 2026 geltende Fassung, für §§ 32a und 32b auch die ab 1. Jänner 2027 (Datumsweiche über `tag`;
in Kraft nach § 824 Abs 2 und § 827). § 31a Abs 8 gilt für e-cards, die ab 1. Jänner 2020 ausgegeben oder
ausgetauscht werden. § 31d Abs 3 Z 3 (Zugangsportal) läuft „bis längstens zum 31. Dezember 2026“.
BGBl. I Nr. 145/2026 (in Kraft am 30. Dezember 2026, § 831; im konsolidierten RIS noch ohne Dokumentnummer) fügt dem Satz eine Z 4 an:
*eine mobile Anwendung für das Portal nach § 23 GTelG 2012*. Gerechnet wird daraus nichts. Das Service-Entgelt steht in
§ 31c (`ASVG.Beitraege31c73`), nicht hier.

Ergänzend gelesen: § 795 Abs 3 (`NOR40259079`): „§ 32b Abs. 1 und 2 in der Fassung des Bundesgesetzes BGBl. I Nr. 191/2023 tritt mit 1. Jänner 2024 in Kraft und ist auf Honorarnoten anzuwenden, die für ab dem 1. Juli 2024 erbrachte Leistungen ausgestellt wurden.“

Zitate:
* **§ 31a Abs 8 Satz 1 ASVG** (Auszug): „auf allen ab diesem Zeitpunkt an Personen, die das 14. Lebensjahr vollendet haben, neu
  ausgegebenen oder ausgetauschten e-cards ein Lichtbild dauerhaft anzubringen“
* **§ 31a Abs 6 Satz 2 ASVG** (Auszug): „eine Verwaltungsübertretung und ist von der Bezirksverwaltungsbehörde mit Geldstrafe bis
  zu 18 890 € zu bestrafen.“
* **§ 32a Abs 1 Satz 3 ASVG** (Auszug): „nur bei begründetem Verdacht auf eine nicht rechtskonforme oder gesamt- oder
  einzelvertragskonforme Vorgangsweise“
* **§ 32b Abs 2 Satz 4 ASVG:** „Ausgenommen von der Übermittlung sind nur jene Ärztinnen und Ärzte sowie ärztliche
  Gruppenpraxen, denen dies nicht oder nur mit unverhältnismäßigem Aufwand möglich ist.“ (bis 31. Dezember 2026)
* **§ 2 Abs 3 der Verordnung** (`NOR40216940`): „Von der verpflichtenden Beibringung eines Lichtbildes sind Personen
  ausgenommen, die bis 31. Dezember 2031 im Jahr der Ausgabe einer e-card das 70. Lebensjahr vollenden oder bereits vollendet
  haben.“

## Rechtsprechung

RIS abgefragt am 29. Dezember 2026: Justiz (‚ASVG §31a‘, §31b, §31d, §32a, §32b, §32h: 0 Treffer unter der Norm; §32: 5,
gelesen, ohne Bezug auf diese Fragen), VfGH (‚ASVG §31a‘: 1), VwGH (‚ASVG §31a‘: 1).
* **VfGH G 26/2018** (26. 2. 2018, `ECLI:AT:VFGH:2018:G26.2018`): Individualantrag gegen § 31a Abs 8 aus formalen Gründen
  zurückgewiesen; zum Inhalt nichts.
* **VwGH 2007/08/0113** (27. 4. 2011, `ECLI:AT:VWGH:2011:2007080113.X01`): § 31b Abs 2 regelt die Finanzierung der ELSY-Gesellschaft
  durch alle Versicherungsträger, nicht nur durch die Krankenversicherungsträger.

## Spannungen

* **§ 31a Abs 9 Z 2:** Vor „bei der Landespolizeidirektion“ fehlt ein Beistrich. Das Modell liest: Österreicher bei den
  Dienststellen der Sozialversicherungsträger, andere bei der Landespolizeidirektion.
* **§ 31a Abs 10 Satz 4:** „Die Daten sind spätestens nach sieben Jahren zu löschen.“ Der Text nennt den Beginn nicht; er ist
  Eingabe.

## Befunde

* **Missbrauch der Notfalldaten** (`asvg_notfalldaten_hoechstens_18890`): Wer Notfalldaten auf der e-card für andere Zwecke
  als die medizinische Versorgung des Karteninhabers erhebt, verlangt, annimmt oder verwertet, ist von der Bezirksverwaltungsbehörde mit bis zu 18 890 Euro zu bestrafen, soweit keine
  Gerichtsstraftat oder strengere Verwaltungsstrafe vorliegt.

## Annahmen

* befreit: ob die Verordnung nach § 31a Abs 12 vom Beibringen befreit. Die Verordnung befreit nur vom Beibringen; liegt ein
  Registerfoto vor, kommt es trotzdem auf die Karte (`lichtbildNoetig`). Die Altersausnahme (`altersausnahme`) und die
  gesundheitliche (`gesundheitlichBefreit`) sind gerechnet; das Alter im Ausgabejahr kommt aus dem Geburtsjahr.
* gesundheitlichBefreit: Pflegestufe oder Anstaltspflege gelten für die Dauer des Zustands samt acht Wochen danach (56 Tage).
  Andere schwerwiegende Gründe im Einzelfall sind eine Wertung.
* § 32b ab 2027: Die Fassung richtet sich nach dem Tag, an dem die Honorarnote ausgestellt wird; eine Übergangsregel dazu
  enthält § 827 nicht (**Lesart**).
* Die Reihenfolge der Bestände in § 31a Abs 8 Z 1 bis 4 ist die, in der der Text sie nennt.

## Nicht modelliert

* @nicht-modelliert 10008147/p31a/abs1: Einführungsauftrag, Zweck und Verwendungspflicht der Bestandteile (Technik).
* @nicht-modelliert 10008147/p31a/abs2/satz1-2: Datenschutz- und Gestaltungsvorgaben (Technik).
* @nicht-modelliert 10008147/p31a/abs3/satz1: Einleitungssatz zur Aufzählung der speicherbaren Daten.
* @nicht-modelliert 10008147/p31a/abs3/z1/satz1: Einleitungssatz zu den Angaben zur Person.
* @nicht-modelliert 10008147/p31a/abs3/s1: Absicherung bis 31. Dezember 2010, abgelaufene Umsetzungsfrist.
* @nicht-modelliert 10008147/p31a/abs4/satz2: Anhörung des Datenschutzrats (Verfahren).
* @nicht-modelliert 10008147/p31a/abs4/s1: Vergütung an den Dachverband nach Vertrag.
* @nicht-modelliert 10008147/p31a/abs5/satz2-3: Schulung, Sicherheit und Verordnung zu den Notfallsdaten (Technik).
* @nicht-modelliert 10008147/p31a/abs7: Auskünfte an Krankenanstalten über Versicherungsansprüche (Technik).
* @nicht-modelliert 10008147/p31a/abs8/s1/satz1-3: Datenverarbeitung, Verantwortlichkeit und Urheberrecht am Lichtbild.
* @nicht-modelliert 10008147/p31a/abs9/s1/satz1: Schlussteil ‚beizubringen‘, Teil des ersten Satzes.
* @nicht-modelliert 10008147/p31a/abs9/s1/satz2-3: Verantwortung für die Registrierung und Verweis auf die Passgesetz-Durchführungsverordnung.
* @nicht-modelliert 10008147/p31a/abs9a: Verordnungsermächtigung für weitere Behörden.
* @nicht-modelliert 10008147/p31a/abs10/satz1-3: Behördliche Zuständigkeit und Datenfelder.
* @nicht-modelliert 10008147/p31a/abs10/satz5-7: Zulässigkeit der Verarbeitung, Abfragen und Weiterverwendung für die E-ID.
* @nicht-modelliert 10008147/p31a/abs11: Näheres in der Krankenordnung und Musterkrankenordnung.
* @nicht-modelliert 10008147/p31a/abs12/satz3-6: Abgelaufene Kostenregeln 2019 bis 2023; die Ausnahmen (Satz 1 und 2) rechnet `befreitVomBeibringen`.
* @nicht-modelliert 10008147/p31b/abs1: Ermächtigung zu Gesellschaft und Beteiligungen (Organisation).
* @nicht-modelliert 10008147/p31b/abs2/z1-6: Liste der Angelegenheiten mit qualifizierter Mehrheit; die Mehrheit rechnet `dreiViertelMehrheit`.
* @nicht-modelliert 10008147/p31b/abs2/s1/satz1-8: Schlichtungsverfahren, Aufsichtsrat, Geschäftsführer, Finanzierung der Gesellschaft (Gesellschaftsrecht und Organisation).
* @nicht-modelliert 10008147/p31b/abs2a: Unterscheidung der Kostenarten (Rechnungswesen).
* @nicht-modelliert 10008147/p31b/abs4: ELSY-Verordnung: Inhalt, Zustimmung und Verlautbarung (Technik).
* @nicht-modelliert 10008147/p31d/abs1-2: Beteiligung an ELGA und Betrieb von Registern (Technik und Organisation).
* @nicht-modelliert 10008147/p31d/abs3/satz1: Einleitungssatz zur Aufzählung.
* @nicht-modelliert 10008147/p31d/abs3/z1-2: Widerspruchstelle und Serviceline (Organisation).
* @nicht-modelliert 10008147/p31d/abs3/s1: Weisungen und Kundmachung der Spezifikationen.
* @nicht-modelliert 10008147/p31d/abs4: Erlaubnis zur Verwendung der Versicherungsnummer.
* @nicht-modelliert 10008147/p32/abs1: Rechtsnatur als Körperschaften öffentlichen Rechts und Wappenrecht (Organisation).
* @nicht-modelliert 10008147/p32/abs2: Allgemeiner Gerichtsstand am Sitz; Sozialrechtssachen richten sich nach dem ASGG.
* @nicht-modelliert 10008147/p32a/abs1/satz1-2: Prüfpflicht der Träger und eigene Prüf-e-cards (Organisation).
* @nicht-modelliert 10008147/p32a/abs2: Abrechnung nach dem Gesamtvertrag, Dokumentation und Information (Organisation).
* @nicht-modelliert 10008147/p32a/abs3: Beratung mit den Interessenvertretungen (Organisation).
* @nicht-modelliert 10008147/p32b/abs2/satz2-3: Festsetzung des Datensatzes durch den Dachverband.
* @nicht-modelliert 10008147/p32h/t1: Gemeinsames Controlling der Vertragspartnerregeln (Organisation).

Mutationsprüfung (`tools/mutiere.py`): Erstlauf alle 125 gültigen Mutanten getötet; die nach dem Review geänderten Funktionen
erneut geprüft, alle 120 gültigen getötet.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 31a bis 32b ASVG (e-card, Lichtbild, Notfalldaten, Kontrolle) | `asvg_notfalldaten_hoechstens_18890`, `asvg_kontrolle_nur_bei_verdacht_oder_plan`, `asvg_lichtbild_ab_14`

set_option autoImplicit false

namespace AustrianLawLean.ASVG.Ecard31a

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## § 31a: Chipkarte -/

/-- Art eines Datums, das auf der Chipkarte gespeichert werden soll. -/
inductive Datenart where
  | namenGeburtGeschlecht
  | versicherungsnummer
  | ausstellerDatumKartennummer
  | bundesgesetzlichVorgesehen
  | sonstiges
  deriving DecidableEq, Repr

/-- § 31a Abs 3 Z 1 bis 3: Nur diese Daten dürfen auf die Chipkarte.
    @key p31a/abs3/z1/lita
    @key p31a/abs3/z1/litb
    @key p31a/abs3/z2
    @key p31a/abs3/z3 -/
def speicherbar (d : Datenart) : Bool := d != .sonstiges

example : [Datenart.namenGeburtGeschlecht, .versicherungsnummer, .ausstellerDatumKartennummer, .bundesgesetzlichVorgesehen,
    .sonstiges].map speicherbar = [true, true, true, true, false] := by decide

/-- § 31a Abs 2 Satz 3 und 4: Die Schlüsselfunktion darf auch mit der Bürgerkarte ausgeführt werden; dann ist die Verwendungs- oder
    Vorlagepflicht für diese Funktion erfüllt.
    @key p31a/abs2/satz3
    @key p31a/abs2/satz4 -/
def schluesselpflichtErfuellt (chipkarte buergerkarte : Bool) : Bool := chipkarte || buergerkarte

example : schluesselpflichtErfuellt false true = true ∧ schluesselpflichtErfuellt true false = true ∧
    schluesselpflichtErfuellt false false = false := by decide

/-- Zweck, für den Bestandteile des ELSY verarbeitet werden sollen, außer der Sozialversicherung. -/
inductive Zweck where
  /-- § 31a Abs 4 Satz 3 Z ziffer. -/
  | gesetzlicheZiffer (ziffer : Nat)
  /-- Anderer Zweck mit oder ohne bundesgesetzliche Ermächtigung. -/
  | anderer (bundesgesetzlichErmaechtigt vereinbar : Bool)
  deriving DecidableEq, Repr

/-- § 31a Abs 4a Satz 1: Speichern und Auslesen zu den Zwecken nach Z 3 und 4 nur auf ausdrückliches Verlangen; Satz 2: ein
    Anspruch darf davon nicht abhängig gemacht oder inhaltlich beeinflusst werden. Ist der Vorgang mit diesem Zweck (ziffer)
    zulässig? Für andere Ziffern sagt Abs 4a nichts.
    @key p31a/abs4a/satz1 -/
def abs4aZulaessig (ziffer : Nat) (ausdruecklichesVerlangen anspruchAbhaengigOderBeeinflusst : Bool) : Wertung :=
  if ziffer = 3 ∨ ziffer = 4 then
    if !ausdruecklichesVerlangen || anspruchAbhaengigOderBeeinflusst then nein else ja
  else offen

example : abs4aZulaessig 3 false false = nein ∧ abs4aZulaessig 4 true true = nein ∧ abs4aZulaessig 3 true false = ja ∧
    abs4aZulaessig 4 true false = ja ∧ abs4aZulaessig 5 false true = offen := by decide

/-- § 31a Abs 4 Satz 1 und 3: Für andere als Sozialversicherungszwecke nur mit bundesgesetzlicher Ermächtigung und soweit
    vereinbar; die Z 1 bis 10 sind jedenfalls erlaubt, Z 3 und 4 aber nur auf ausdrückliches Verlangen (Abs 4a).
    @key p31a/abs4/satz1
    @key p31a/abs4/satz3
    @key p31a/abs4/z1
    @key p31a/abs4/z2
    @key p31a/abs4/z3
    @key p31a/abs4/z4
    @key p31a/abs4/z5
    @key p31a/abs4/z6
    @key p31a/abs4/z7
    @key p31a/abs4/z8
    @key p31a/abs4/z9
    @key p31a/abs4/z10 -/
def verarbeitungZulaessig (ausdruecklichesVerlangen : Bool) : Zweck → Wertung
  | .gesetzlicheZiffer z =>
    if z = 3 ∨ z = 4 then abs4aZulaessig z ausdruecklichesVerlangen false
    else if 1 ≤ z ∧ z ≤ 10 then ja else offen
  | .anderer ermaechtigt vereinbar => if ermaechtigt && vereinbar then offen else nein

example : verarbeitungZulaessig false (.gesetzlicheZiffer 1) = ja ∧ verarbeitungZulaessig false (.gesetzlicheZiffer 10) = ja ∧
    verarbeitungZulaessig false (.gesetzlicheZiffer 3) = nein ∧ verarbeitungZulaessig false (.gesetzlicheZiffer 4) = nein ∧
    verarbeitungZulaessig true (.gesetzlicheZiffer 3) = ja ∧ verarbeitungZulaessig true (.gesetzlicheZiffer 4) = ja ∧
    verarbeitungZulaessig false (.gesetzlicheZiffer 0) = offen ∧ verarbeitungZulaessig false (.gesetzlicheZiffer 11) = offen ∧
    verarbeitungZulaessig true (.anderer false true) = nein ∧ verarbeitungZulaessig true (.anderer true false) = nein ∧
    verarbeitungZulaessig true (.anderer true true) = offen := by decide

/-- § 31a Abs 5 Satz 1: Notfallsdaten dürfen nur auf ausdrückliches Verlangen auf die Chipkarte, und nur solche, die im
    medizinischen Notfall entscheidend sind. Ohne eines davon ausgeschlossen.
    @key p31a/abs5/satz1 -/
def notfalldatenSpeicherbar (ausdruecklichesVerlangen : Bool) (imNotfallEntscheidend : Wertung) : Wertung :=
  if !ausdruecklichesVerlangen then nein else imNotfallEntscheidend

example : notfalldatenSpeicherbar false ja = nein ∧ notfalldatenSpeicherbar true ja = ja ∧
    notfalldatenSpeicherbar true offen = offen ∧ notfalldatenSpeicherbar true nein = nein := by decide

/-- Straffolge eines Verstoßes nach § 31a Abs 4a oder 6. -/
inductive Straffolge where
  /-- Kein Verstoß (bei den Notfallsdaten: medizinische Versorgung des Karteninhabers). -/
  | keinVerstoss
  /-- Gerichtliche oder strengere Verwaltungsstrafe: § 31a Abs 6 ist subsidiär. -/
  | subsidiaer
  /-- Verwaltungsübertretung mit Höchststrafe in Cent. -/
  | verwaltungsstrafeBis (hoechstCent : Nat)
  deriving DecidableEq, Repr

/-- § 31a Abs 6: Das Erheben, Verlangen, Annehmen oder Verwerten von Notfallsdaten zu anderen Zwecken als der medizinischen
    Versorgung des Karteninhabers ist verboten und bis 18 890 € strafbar, subsidiär zu Gericht und strengerer Strafe.
    @key p31a/abs6/satz1
    @key p31a/abs6/satz2 -/
def notfalldatenFolge (zurMedizinischenVersorgung gerichtsstrafbar strengereVerwaltungsstrafe : Bool) : Straffolge :=
  if zurMedizinischenVersorgung then .keinVerstoss
  else if gerichtsstrafbar || strengereVerwaltungsstrafe then .subsidiaer
  else .verwaltungsstrafeBis 1889000

example : notfalldatenFolge true true true = .keinVerstoss ∧ notfalldatenFolge false true false = .subsidiaer ∧
    notfalldatenFolge false false true = .subsidiaer ∧ notfalldatenFolge false false false = .verwaltungsstrafeBis 1889000 := by
  decide

/-- **Satz:** Der Missbrauch ohne Gerichtsstraftat und ohne strengere Strafe kostet höchstens 18 890 Euro. -/
theorem asvg_notfalldaten_hoechstens_18890 :
    notfalldatenFolge false false false = .verwaltungsstrafeBis 1889000 ∧
    ∀ m g s c, notfalldatenFolge m g s = .verwaltungsstrafeBis c → c = 1889000 := by
  refine ⟨by decide, ?_⟩
  intro m g s c h
  cases m <;> cases g <;> cases s <;> simp [notfalldatenFolge] at h <;> exact h.symm

/-- § 31a Abs 4a Satz 2: Wer einen Anspruch von der Verarbeitung nach Abs 4 Z 3 oder 4 abhängig macht oder ihn inhaltlich
    beeinflusst, verstößt gegen ein Verbot; „Abs. 6 zweiter Satz ist anzuwenden“: bis 18 890 €, subsidiär zu Gericht und
    strengerer Strafe.
    @key p31a/abs4a/satz2 -/
def abs4aFolge (abhaengigGemacht inhaltlichBeeinflusst gerichtsstrafbar strengereVerwaltungsstrafe : Bool) : Straffolge :=
  if !(abhaengigGemacht || inhaltlichBeeinflusst) then .keinVerstoss
  else if gerichtsstrafbar || strengereVerwaltungsstrafe then .subsidiaer
  else .verwaltungsstrafeBis 1889000

example : abs4aFolge false false false false = .keinVerstoss ∧ abs4aFolge true false false false = .verwaltungsstrafeBis 1889000 ∧
    abs4aFolge false true false false = .verwaltungsstrafeBis 1889000 ∧ abs4aFolge true false true false = .subsidiaer ∧
    abs4aFolge false true false true = .subsidiaer := by decide

/-- § 31a Abs 7a: Wahlärztinnen, Wahlärzte und Wahl-Gruppenpraxen müssen e-card und Infrastruktur verwenden und Identität und
    rechtmäßige Verwendung prüfen. Für andere sagt der Satz nichts.
    @key p31a/abs7a -/
def ecardPflichtWahlordination (wahlordination : Bool) : Wertung := if wahlordination then ja else offen

example : ecardPflichtWahlordination true = ja ∧ ecardPflichtWahlordination false = offen := by decide

/-- § 2 Abs 3 der Verordnung: Vom Beibringen ausgenommen, wer bis 31. Dezember 2031 im Jahr der Ausgabe das 70. Lebensjahr
    vollendet oder vollendet hat. -/
def altersausnahme (ausgabe : Datum) (geburtsjahr : Nat) : Bool :=
  ausgabe.le ⟨2031, 12, 31⟩ && decide (geburtsjahr + 70 ≤ ausgabe.jahr)

example : altersausnahme ⟨2027, 1, 1⟩ 1957 = true ∧ altersausnahme ⟨2027, 12, 31⟩ 1958 = false ∧
    altersausnahme ⟨2031, 12, 31⟩ 1961 = true ∧ altersausnahme ⟨2031, 12, 31⟩ 1962 = false ∧
    altersausnahme ⟨2032, 1, 1⟩ 1950 = false := by decide

/-- Gesundheitliche Lage zur Befreiung nach § 2 Abs 2 der Verordnung. -/
structure Gesundheit where
  /-- Pflegegeldstufe (0: kein Pflegegeld). -/
  pflegestufe : Nat
  /-- Stationäre Anstaltspflege. -/
  anstaltspflege : Bool
  /-- Ende des Zustands (Pflegegeld oder Anstaltspflege); none: er dauert an. -/
  zustandEnde : Option Datum
  /-- Andere besonders schwerwiegende Gründe im Einzelfall. -/
  andereGruende : Wertung

/-- § 2 Abs 2 der Verordnung: Jedenfalls befreit, wer Pflegegeld ab Stufe 4 hat oder in stationärer Anstaltspflege ist, für die
    Dauer des Zustands samt acht Wochen danach; sonst zählt die Wertung der anderen Gründe.
    @key p31a/abs12/satz1 -/
def gesundheitlichBefreit (g : Gesundheit) (tag : Datum) : Wertung :=
  if (decide (4 ≤ g.pflegestufe) || g.anstaltspflege) &&
      g.zustandEnde.all (fun e => tag.le (e.plusTage 56)) then ja
  else g.andereGruende

private def gesund : Gesundheit := ⟨0, false, none, nein⟩

example : gesundheitlichBefreit gesund ⟨2027, 1, 1⟩ = nein ∧ gesundheitlichBefreit { gesund with pflegestufe := 4 } ⟨2027, 1, 1⟩ = ja ∧
    gesundheitlichBefreit { gesund with pflegestufe := 3 } ⟨2027, 1, 1⟩ = nein ∧
    gesundheitlichBefreit { gesund with anstaltspflege := true } ⟨2027, 1, 1⟩ = ja ∧
    gesundheitlichBefreit { gesund with andereGruende := offen } ⟨2027, 1, 1⟩ = offen ∧
    gesundheitlichBefreit ⟨4, false, some ⟨2027, 1, 1⟩, nein⟩ ⟨2027, 2, 26⟩ = ja ∧
    gesundheitlichBefreit ⟨4, false, some ⟨2027, 1, 1⟩, nein⟩ ⟨2027, 2, 27⟩ = nein := by decide +kernel

/-- § 31a Abs 12: Befreiung vom Beibringen wegen Alters (bis 2031) oder Gesundheit.
    @key p31a/abs12/satz2 -/
def befreitVomBeibringen (ausgabe : Datum) (geburtsjahr : Nat) (gesundheit : Wertung) : Wertung :=
  oder (ofBool (altersausnahme ausgabe geburtsjahr)) gesundheit

example : befreitVomBeibringen ⟨2027, 1, 1⟩ 1957 nein = ja ∧ befreitVomBeibringen ⟨2027, 1, 1⟩ 1990 nein = nein ∧
    befreitVomBeibringen ⟨2027, 1, 1⟩ 1990 ja = ja ∧ befreitVomBeibringen ⟨2027, 1, 1⟩ 1990 offen = offen := by decide

/-- Woher das Lichtbild kommt. -/
inductive Quelle where
  | passbehoerden
  | eid
  | fuehrerscheinregister
  | fremdenregister
  deriving DecidableEq, Repr

/-- § 31a Abs 8 Satz 1: Muss auf einer ab 2020 neu ausgegebenen oder ausgetauschten e-card ein Lichtbild sein? Für Personen ab
    14: ja, wenn ein Registerfoto vorliegt; ohne Registerfoto ja, außer die Verordnung befreit vom Beibringen. Für jüngere und
    für ältere Karten regelt der Satz nichts.
    @key p31a/abs8/satz1 -/
def lichtbildNoetig (ausgabe : Datum) (alter : Nat) (quelle : Option Quelle) (befreit : Wertung) : Wertung :=
  if (⟨2020, 1, 1⟩ : Datum).le ausgabe && decide (14 ≤ alter) then
    if quelle.isSome then ja else nicht befreit
  else offen

example : lichtbildNoetig ⟨2020, 1, 1⟩ 14 none nein = ja ∧ lichtbildNoetig ⟨2019, 12, 31⟩ 14 none nein = offen ∧
    lichtbildNoetig ⟨2027, 1, 1⟩ 13 none nein = offen ∧ lichtbildNoetig ⟨2027, 1, 1⟩ 75 none ja = nein ∧
    lichtbildNoetig ⟨2027, 1, 1⟩ 75 (some .eid) ja = ja ∧ lichtbildNoetig ⟨2027, 1, 1⟩ 40 none offen = offen := by decide

/-- **Satz:** Ab 14 verlangt eine neu ausgegebene e-card ein Lichtbild, sofern keine Ausnahme greift. -/
theorem asvg_lichtbild_ab_14 :
    lichtbildNoetig ⟨2027, 1, 1⟩ 14 none nein = ja ∧ lichtbildNoetig ⟨2027, 1, 1⟩ 13 none nein = offen := by decide

/-- § 31a Abs 8 Satz 2: Alle e-cards ohne Lichtbild waren bis 31. Dezember 2023 auszutauschen. Ist die Karte ohne Lichtbild am
    Tag tag noch im Rückstand? Er steht hinter Satz 1, für unter 14-Jährige bleibt es offen; wer befreit ist und kein
    Registerfoto hat, bleibt ohne Foto.
    @key p31a/abs8/satz2 -/
def austauschUeberfaellig (hatLichtbild : Bool) (tag : Datum) (alter : Nat) (quelle : Option Quelle) (befreit : Wertung) :
    Wertung :=
  if hatLichtbild || !(⟨2023, 12, 31⟩ : Datum).lt tag then nein
  else lichtbildNoetig tag alter quelle befreit

example : austauschUeberfaellig false ⟨2023, 12, 31⟩ 40 none nein = nein ∧ austauschUeberfaellig false ⟨2024, 1, 1⟩ 40 none nein = ja ∧
    austauschUeberfaellig true ⟨2027, 1, 1⟩ 40 none nein = nein ∧ austauschUeberfaellig false ⟨2027, 1, 1⟩ 13 none nein = offen ∧
    austauschUeberfaellig false ⟨2027, 1, 1⟩ 75 none ja = nein ∧ austauschUeberfaellig false ⟨2027, 1, 1⟩ 75 (some .eid) ja = ja := by
  decide

/-- § 31a Abs 8 Satz 3 Z 1 bis 4: In dieser Reihenfolge darf der Dachverband vorhandene Lichtbilder verwenden.
    @key p31a/abs8/satz3
    @key p31a/abs8/z1
    @key p31a/abs8/z2
    @key p31a/abs8/z3
    @key p31a/abs8/z4 -/
def lichtbildQuelle (pass eid fuehrerschein fremden : Bool) : Option Quelle :=
  if pass then some .passbehoerden else if eid then some .eid else if fuehrerschein then some .fuehrerscheinregister
  else if fremden then some .fremdenregister else none

example : lichtbildQuelle true true true true = some .passbehoerden ∧ lichtbildQuelle false true true true = some .eid ∧
    lichtbildQuelle false false true true = some .fuehrerscheinregister ∧
    lichtbildQuelle false false false true = some .fremdenregister ∧ lichtbildQuelle false false false false = none := by decide

/-- § 31a Abs 9: Fehlt ein Lichtbild in den Beständen, muss die Person ab 14 selbst eines beibringen, außer die Verordnung befreit
    (`befreitVomBeibringen`).
    @key p31a/abs9/satz1
    @key p31a/abs9/z1 -/
def beibringungspflicht (quelle : Option Quelle) (alter : Nat) (befreit : Wertung) : Wertung :=
  if quelle.isNone && decide (14 ≤ alter) then nicht befreit else offen

example : beibringungspflicht none 14 nein = ja ∧ beibringungspflicht none 13 nein = offen ∧
    beibringungspflicht (some .eid) 30 nein = offen ∧ beibringungspflicht none 30 ja = nein := by decide

/-- Wo außerhalb eines behördlichen Verfahrens das Lichtbild beigebracht wird. -/
inductive Stelle where
  | sozialversicherungstraeger
  | landespolizeidirektion
  deriving DecidableEq, Repr

/-- § 31a Abs 9 Z 2: Österreicher bei den Dienststellen der Träger, andere bei der Landespolizeidirektion (Lesart, der Beistrich
    fehlt).
    @key p31a/abs9/z2 -/
def beibringungsstelle (oesterreichisch : Bool) : Stelle :=
  if oesterreichisch then .sozialversicherungstraeger else .landespolizeidirektion

example : beibringungsstelle true = .sozialversicherungstraeger ∧ beibringungsstelle false = .landespolizeidirektion := by decide

/-- § 31a Abs 10 Satz 4: Spätester Löschtag, gerechnet ab dem Beginn seit, den der Text nicht nennt.
    @key p31a/abs10/satz4 -/
def loeschenSpaetestens (seit : Datum) : Datum := seit.plusJahre 7

example : loeschenSpaetestens ⟨2027, 3, 1⟩ = ⟨2034, 3, 1⟩ ∧ loeschenSpaetestens ⟨2028, 2, 29⟩ = ⟨2035, 2, 28⟩ := by decide +kernel

/-! ## § 31b: Durchführung -/

/-- § 31b Abs 2 Satz 1 und 2: Zustimmung von drei Vierteln der Mitglieder der Trägerkonferenz. Mehr Ja-Stimmen als Mitglieder sind
    unmöglich.
    @key p31b/abs2/satz1
    @key p31b/abs2/satz2 -/
def dreiViertelMehrheit (jaStimmen mitglieder : Nat) : Bool := decide (jaStimmen ≤ mitglieder ∧ 3 * mitglieder ≤ 4 * jaStimmen)

example : dreiViertelMehrheit 9 12 = true ∧ dreiViertelMehrheit 8 12 = false ∧ dreiViertelMehrheit 13 12 = false ∧
    dreiViertelMehrheit 12 12 = true := by decide

/-- Wer die Chipkarte ausstellt. -/
inductive Aussteller where
  | zustaendigerKvTraeger
  | gesundheitskasse
  deriving DecidableEq, Repr

/-- § 31b Abs 3: Ausstellen muss der zuständige Krankenversicherungsträger; gibt es keinen, die Gesundheitskasse.
    @key p31b/abs3/satz1
    @key p31b/abs3/satz2 -/
def ecardAussteller (zustaendigerTraegerVorhanden : Bool) : Aussteller :=
  if zustaendigerTraegerVorhanden then .zustaendigerKvTraeger else .gesundheitskasse

example : ecardAussteller true = .zustaendigerKvTraeger ∧ ecardAussteller false = .gesundheitskasse := by decide

/-! ## § 31d: Zugangsportal -/

/-- § 31d Abs 3 Z 3: Der Dachverband stellt die Funktionen des ELGA-Zugangsportals „bis längstens zum 31. Dezember 2026“ bereit.
    Danach nicht mehr nach dieser Ziffer; bis dahin ist offen, ob er sie noch bereitstellt.
    @key p31d/abs3/z3 -/
def zugangsportalNachZ3 (tag : Datum) : Wertung := if (⟨2026, 12, 31⟩ : Datum).lt tag then nein else offen

example : zugangsportalNachZ3 ⟨2026, 12, 31⟩ = offen ∧ zugangsportalNachZ3 ⟨2027, 1, 1⟩ = nein := by decide

/-! ## § 32a und § 32b: Vertragspartner und Nicht-Vertragspartner -/

/-- § 32a Abs 1 Satz 3: Kontrollen mit Prüf-e-cards nur bei begründetem Verdacht, außerdem stichprobenweise nach Jahresplan.
    @key p32a/abs1/satz3 -/
def kontrolleMitEcardZulaessig (begruendeterVerdacht : Wertung) (imJaehrlichenStichprobenplan : Bool) : Wertung :=
  oder begruendeterVerdacht (ofBool imJaehrlichenStichprobenplan)

example : kontrolleMitEcardZulaessig ja false = ja ∧ kontrolleMitEcardZulaessig nein true = ja ∧
    kontrolleMitEcardZulaessig nein false = nein ∧ kontrolleMitEcardZulaessig offen false = offen := by decide

/-- **Satz:** Ohne begründeten Verdacht und außerhalb des Stichprobenplans ist die Kontrolle mit Prüf-e-card ausgeschlossen. -/
theorem asvg_kontrolle_nur_bei_verdacht_oder_plan (w : Wertung) (plan : Bool) :
    kontrolleMitEcardZulaessig w plan = nein ↔ w = nein ∧ plan = false := by
  cases w <;> cases plan <;> decide

/-- § 32a Abs 4 (ab 1. Jänner 2027): Der Dachverband berichtet jährlich im Internet über aufgedeckte Verstöße und
    Rückforderungen, die Träger liefern die Daten. Vorher sagt § 32a dazu nichts. Die Stelle (§ 32a Abs 4, `NOR40279629`) gibt es
    in der geltenden Fassung noch nicht, daher ohne `@key`. -/
def kontrollberichtPflicht (tag : Datum) : Wertung := if (⟨2027, 1, 1⟩ : Datum).le tag then ja else offen

example : kontrollberichtPflicht ⟨2026, 12, 31⟩ = offen ∧ kontrollberichtPflicht ⟨2027, 1, 1⟩ = ja := by decide

/-- § 32b Abs 1: Wird für eine Leistung Kostenerstattung, -ersatz oder -zuschuss gewährt oder beantragt, muss der Erbringer an der
    Feststellung mitwirken. Sonst regelt der Satz nichts.
    @key p32b/abs1 -/
def mitwirkungspflicht (kostenerstattungBeantragtOderGewaehrt : Bool) : Wertung :=
  if kostenerstattungBeantragtOderGewaehrt then ja else offen

example : mitwirkungspflicht true = ja ∧ mitwirkungspflicht false = offen := by decide

/-- Leistungserbringer nach § 32b Abs 2. -/
inductive Erbringer where
  | aerztinOderArzt
  | aerztlicheGruppenpraxis
  | zahnaerztinOderZahnarzt
  | zahnaerztlicheGruppenpraxis
  | eigeneEinrichtungDerKrankenkasse
  | selbststaendigesAmbulatorium
  | sonstige
  deriving DecidableEq, Repr

/-- Ist der Erbringer am Tag `tag` von § 32b Abs 2 Satz 1 erfasst? Ärztinnen, Ärzte und ärztliche Gruppenpraxen immer, die
    Zahnmedizin, eigene Einrichtungen und Ambulatorien erst ab 1. Jänner 2027. -/
def erfasst (tag : Datum) : Erbringer → Bool
  | .aerztinOderArzt | .aerztlicheGruppenpraxis => true
  | .zahnaerztinOderZahnarzt | .zahnaerztlicheGruppenpraxis | .eigeneEinrichtungDerKrankenkasse
  | .selbststaendigesAmbulatorium => (⟨2027, 1, 1⟩ : Datum).le tag
  | .sonstige => false

/-- § 32b Abs 2 Satz 1 und 4: Die erfassten Erbringer übermitteln nachweislich bezahlte Honorarnoten mit Zustimmung
    elektronisch; ausgenommen, wem das nicht oder nur mit unverhältnismäßigem Aufwand möglich ist. tag ist der Tag der
    Honorarnote, leistung der Tag der Leistung: erfasst sind nur Honorarnoten für ab dem 1. Juli 2024 erbrachte Leistungen (§ 795 Abs 3),
    davor offen.
    @key p32b/abs2/satz1
    @key p32b/abs2/satz4
    @key p795/abs3 -/
def honorarnotenPflicht (tag leistung : Datum) (wer : Erbringer) (erstattungVorgesehen bezahlt zugestimmt : Bool) (unmoeglich : Wertung) :
    Wertung :=
  if (⟨2024, 7, 1⟩ : Datum).le leistung && erfasst tag wer && erstattungVorgesehen && bezahlt && zugestimmt then nicht unmoeglich else offen

example : honorarnotenPflicht ⟨2026, 12, 31⟩ ⟨2026, 3, 2⟩ .aerztinOderArzt true true true nein = ja ∧
    honorarnotenPflicht ⟨2026, 12, 31⟩ ⟨2026, 3, 2⟩ .aerztlicheGruppenpraxis true true true ja = nein ∧
    honorarnotenPflicht ⟨2026, 12, 31⟩ ⟨2026, 3, 2⟩ .zahnaerztinOderZahnarzt true true true nein = offen ∧
    honorarnotenPflicht ⟨2027, 1, 1⟩ ⟨2026, 3, 2⟩ .zahnaerztinOderZahnarzt true true true nein = ja ∧
    honorarnotenPflicht ⟨2027, 1, 1⟩ ⟨2026, 3, 2⟩ .zahnaerztlicheGruppenpraxis true true true nein = ja ∧
    honorarnotenPflicht ⟨2027, 1, 1⟩ ⟨2026, 3, 2⟩ .eigeneEinrichtungDerKrankenkasse true true true nein = ja ∧
    honorarnotenPflicht ⟨2027, 1, 1⟩ ⟨2026, 3, 2⟩ .selbststaendigesAmbulatorium true true true nein = ja ∧
    honorarnotenPflicht ⟨2027, 1, 1⟩ ⟨2026, 3, 2⟩ .sonstige true true true nein = offen ∧
    honorarnotenPflicht ⟨2027, 1, 1⟩ ⟨2026, 3, 2⟩ .aerztinOderArzt true true false nein = offen ∧
    honorarnotenPflicht ⟨2027, 1, 1⟩ ⟨2026, 3, 2⟩ .aerztinOderArzt true false true nein = offen ∧
    honorarnotenPflicht ⟨2027, 1, 1⟩ ⟨2026, 3, 2⟩ .aerztinOderArzt false true true nein = offen ∧
    honorarnotenPflicht ⟨2027, 1, 1⟩ ⟨2026, 3, 2⟩ .aerztinOderArzt true true true offen = offen ∧
    honorarnotenPflicht ⟨2027, 1, 1⟩ ⟨2024, 7, 1⟩ .aerztinOderArzt true true true nein = ja ∧
    honorarnotenPflicht ⟨2027, 1, 1⟩ ⟨2024, 6, 30⟩ .aerztinOderArzt true true true nein = offen := by decide

end AustrianLawLean.ASVG.Ecard31a

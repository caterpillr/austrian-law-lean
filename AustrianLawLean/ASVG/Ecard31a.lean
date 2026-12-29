import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# e-card, ELSY, Notfallsdaten, Kontrollen und Mitwirkung (§§ 31a bis 32h ASVG)

Fassung: RIS, geltende Fassung am 29. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`): § 31a (`NOR40272339`), § 31b
(`NOR40264335`), § 31d (`NOR40272331`), § 32 (`NOR40211033`), § 32a (`NOR40211034`), § 32b (`NOR40259065`), § 32h
(`NOR40174088`).

Geltung: die am 29. Dezember 2026 geltende Fassung. § 31a Abs 8 gilt für e-cards, die ab 1. Jänner 2020 ausgegeben oder
ausgetauscht werden. § 31d Abs 3 Z 3 (Zugangsportal) läuft „bis längstens zum 31. Dezember 2026“. Das Service-Entgelt steht in
§ 31c (`ASVG.Beitraege31c73`), nicht hier.

Zitate:
* **§ 31a Abs 8 Satz 1 ASVG** (Auszug): „auf allen ab diesem Zeitpunkt an Personen, die das 14. Lebensjahr vollendet haben, neu
  ausgegebenen oder ausgetauschten e-cards ein Lichtbild dauerhaft anzubringen“
* **§ 31a Abs 6 Satz 2 ASVG** (Auszug): „eine Verwaltungsübertretung und ist von der Bezirksverwaltungsbehörde mit Geldstrafe bis
  zu 18 890 € zu bestrafen.“
* **§ 32a Abs 1 Satz 3 ASVG** (Auszug): „nur bei begründetem Verdacht auf eine nicht rechtskonforme oder gesamt- oder
  einzelvertragskonforme Vorgangsweise“
* **§ 32b Abs 2 Satz 4 ASVG:** „Ausgenommen von der Übermittlung sind nur jene Ärztinnen und Ärzte sowie ärztliche
  Gruppenpraxen, denen dies nicht oder nur mit unverhältnismäßigem Aufwand möglich ist.“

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

* **Missbrauch der Notfalldaten** (`asvg_notfalldaten_hoechstens_18890`): Wer Notfalldaten auf der e-card für andere als
  medizinische Zwecke verwertet, ist von der Bezirksverwaltungsbehörde mit bis zu 18 890 Euro zu bestrafen, soweit keine
  Gerichtsstraftat oder strengere Verwaltungsstrafe vorliegt.

## Annahmen

* unzumutbar: ob die Verordnung nach § 31a Abs 12 eine Ausnahme vom Lichtbild gibt; die Verordnung ist nicht gelesen.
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
* @nicht-modelliert 10008147/p31a/abs12/satz1-6: Verordnungsermächtigung und abgelaufene Kostenregeln 2019 bis 2023; die Ausnahme ist Eingabe unzumutbar.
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

Mutationsprüfung (`tools/mutiere.py`): alle 125 gültigen Mutanten getötet.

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

/-- § 31a Abs 4 Satz 1 und 3: Für andere als Sozialversicherungszwecke nur mit bundesgesetzlicher Ermächtigung und soweit
    vereinbar; die Z 1 bis 10 sind jedenfalls erlaubt.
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
def verarbeitungZulaessig : Zweck → Wertung
  | .gesetzlicheZiffer z => if 1 ≤ z ∧ z ≤ 10 then ja else offen
  | .anderer ermaechtigt vereinbar => if ermaechtigt && vereinbar then offen else nein

example : verarbeitungZulaessig (.gesetzlicheZiffer 1) = ja ∧ verarbeitungZulaessig (.gesetzlicheZiffer 10) = ja ∧
    verarbeitungZulaessig (.gesetzlicheZiffer 0) = offen ∧ verarbeitungZulaessig (.gesetzlicheZiffer 11) = offen ∧
    verarbeitungZulaessig (.anderer false true) = nein ∧ verarbeitungZulaessig (.anderer true false) = nein ∧
    verarbeitungZulaessig (.anderer true true) = offen := by decide

/-- § 31a Abs 4a: Speichern und Auslesen zu den Zwecken nach Z 3 und 4 nur auf ausdrückliches Verlangen; der Anspruch darf davon
    nicht abhängig gemacht werden. Ist der Vorgang mit diesem Zweck (ziffer) zulässig?
    @key p31a/abs4a/satz1
    @key p31a/abs4a/satz2 -/
def abs4aZulaessig (ziffer : Nat) (ausdruecklichesVerlangen anspruchDavonAbhaengig : Bool) : Wertung :=
  if ziffer = 3 ∨ ziffer = 4 then
    if !ausdruecklichesVerlangen || anspruchDavonAbhaengig then nein else offen
  else offen

example : abs4aZulaessig 3 false false = nein ∧ abs4aZulaessig 4 true true = nein ∧ abs4aZulaessig 3 true false = offen ∧
    abs4aZulaessig 5 false true = offen := by decide

/-- § 31a Abs 5 Satz 1: Notfallsdaten dürfen nur auf ausdrückliches Verlangen auf die Chipkarte, und nur solche, die im
    medizinischen Notfall entscheidend sind. Ohne eines davon ausgeschlossen.
    @key p31a/abs5/satz1 -/
def notfalldatenSpeicherbar (ausdruecklichesVerlangen : Bool) (imNotfallEntscheidend : Wertung) : Wertung :=
  if !ausdruecklichesVerlangen then nein else imNotfallEntscheidend

example : notfalldatenSpeicherbar false ja = nein ∧ notfalldatenSpeicherbar true ja = ja ∧
    notfalldatenSpeicherbar true offen = offen ∧ notfalldatenSpeicherbar true nein = nein := by decide

/-- Folge einer Verwertung der Notfallsdaten. -/
inductive NotfalldatenFolge where
  /-- Medizinische Versorgung des Karteninhabers: kein Verbot. -/
  | medizinisch
  /-- Gerichtliche oder strengere Verwaltungsstrafe: § 31a Abs 6 ist subsidiär. -/
  | subsidiaer
  /-- Verwaltungsübertretung mit Höchststrafe in Cent. -/
  | verwaltungsstrafeBis (hoechstCent : Nat)
  deriving DecidableEq, Repr

/-- § 31a Abs 6: Das Erheben, Verlangen, Annehmen oder Verwerten von Notfallsdaten zu anderen Zwecken als der medizinischen
    Versorgung des Karteninhabers ist verboten und bis 18 890 € strafbar, subsidiär zu Gericht und strengerer Strafe.
    @key p31a/abs6/satz1
    @key p31a/abs6/satz2 -/
def notfalldatenFolge (zurMedizinischenVersorgung gerichtsstrafbar strengereVerwaltungsstrafe : Bool) : NotfalldatenFolge :=
  if zurMedizinischenVersorgung then .medizinisch
  else if gerichtsstrafbar || strengereVerwaltungsstrafe then .subsidiaer
  else .verwaltungsstrafeBis 1889000

example : notfalldatenFolge true true true = .medizinisch ∧ notfalldatenFolge false true false = .subsidiaer ∧
    notfalldatenFolge false false true = .subsidiaer ∧ notfalldatenFolge false false false = .verwaltungsstrafeBis 1889000 := by
  decide

/-- **Satz:** Der Missbrauch ohne Gerichtsstraftat und ohne strengere Strafe kostet höchstens 18 890 Euro. -/
theorem asvg_notfalldaten_hoechstens_18890 :
    notfalldatenFolge false false false = .verwaltungsstrafeBis 1889000 ∧
    ∀ m g s c, notfalldatenFolge m g s = .verwaltungsstrafeBis c → c = 1889000 := by
  refine ⟨by decide, ?_⟩
  intro m g s c h
  cases m <;> cases g <;> cases s <;> simp [notfalldatenFolge] at h <;> exact h.symm

/-- § 31a Abs 7a: Wahlärztinnen, Wahlärzte und Wahl-Gruppenpraxen müssen e-card und Infrastruktur verwenden und Identität und
    rechtmäßige Verwendung prüfen. Für andere sagt der Satz nichts.
    @key p31a/abs7a -/
def ecardPflichtWahlordination (wahlordination : Bool) : Wertung := if wahlordination then ja else offen

example : ecardPflichtWahlordination true = ja ∧ ecardPflichtWahlordination false = offen := by decide

/-- § 31a Abs 8 Satz 1: Muss auf einer ab 2020 neu ausgegebenen oder ausgetauschten e-card ein Lichtbild sein? Für Personen ab
    14 ja, außer die Verordnung befreit (unzumutbar). Für jüngere und für ältere Karten regelt der Satz nichts.
    @key p31a/abs8/satz1
    @key p31a/abs12/satz1 -/
def lichtbildNoetig (ausgabe : Datum) (alter : Nat) (unzumutbar : Wertung) : Wertung :=
  if (⟨2020, 1, 1⟩ : Datum).le ausgabe && decide (14 ≤ alter) then nicht unzumutbar else offen

example : lichtbildNoetig ⟨2020, 1, 1⟩ 14 nein = ja ∧ lichtbildNoetig ⟨2019, 12, 31⟩ 14 nein = offen ∧
    lichtbildNoetig ⟨2027, 1, 1⟩ 13 nein = offen ∧ lichtbildNoetig ⟨2027, 1, 1⟩ 40 ja = nein ∧
    lichtbildNoetig ⟨2027, 1, 1⟩ 40 offen = offen := by decide

/-- **Satz:** Ab 14 verlangt eine neu ausgegebene e-card ein Lichtbild, sofern keine Ausnahme greift. -/
theorem asvg_lichtbild_ab_14 :
    lichtbildNoetig ⟨2027, 1, 1⟩ 14 nein = ja ∧ lichtbildNoetig ⟨2027, 1, 1⟩ 13 nein = offen := by decide

/-- § 31a Abs 8 Satz 2: Alle e-cards ohne Lichtbild waren bis 31. Dezember 2023 auszutauschen. Ist die Karte ohne Lichtbild am
    Tag tag noch im Rückstand?
    @key p31a/abs8/satz2 -/
def austauschUeberfaellig (hatLichtbild : Bool) (tag : Datum) : Bool := !hatLichtbild && (⟨2023, 12, 31⟩ : Datum).lt tag

example : austauschUeberfaellig false ⟨2023, 12, 31⟩ = false ∧ austauschUeberfaellig false ⟨2024, 1, 1⟩ = true ∧
    austauschUeberfaellig true ⟨2027, 1, 1⟩ = false := by decide

/-- Woher das Lichtbild kommt. -/
inductive Quelle where
  | passbehoerden
  | eid
  | fuehrerscheinregister
  | fremdenregister
  deriving DecidableEq, Repr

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

/-- § 31a Abs 9: Fehlt ein Lichtbild in den Beständen, muss die Person ab 14 selbst eines beibringen, außer die Verordnung befreit.
    @key p31a/abs9/satz1
    @key p31a/abs9/z1 -/
def beibringungspflicht (quelle : Option Quelle) (alter : Nat) (unzumutbar : Wertung) : Wertung :=
  if quelle.isNone && decide (14 ≤ alter) then nicht unzumutbar else offen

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

/-- § 32b Abs 1: Wird für eine Leistung Kostenerstattung, -ersatz oder -zuschuss gewährt oder beantragt, muss der Erbringer an der
    Feststellung mitwirken. Sonst regelt der Satz nichts.
    @key p32b/abs1 -/
def mitwirkungspflicht (kostenerstattungBeantragtOderGewaehrt : Bool) : Wertung :=
  if kostenerstattungBeantragtOderGewaehrt then ja else offen

example : mitwirkungspflicht true = ja ∧ mitwirkungspflicht false = offen := by decide

/-- § 32b Abs 2 Satz 1 und 4: Freiberufliche Ärzte und Gruppenpraxen übermitteln nachweislich bezahlte Honorarnoten mit
    Zustimmung elektronisch; ausgenommen, wem das nicht oder nur mit unverhältnismäßigem Aufwand möglich ist.
    @key p32b/abs2/satz1
    @key p32b/abs2/satz4 -/
def honorarnotenPflicht (freiberuflichOderGruppenpraxis erstattungVorgesehen bezahlt zugestimmt : Bool) (unmoeglich : Wertung) :
    Wertung :=
  if freiberuflichOderGruppenpraxis && erstattungVorgesehen && bezahlt && zugestimmt then nicht unmoeglich else offen

example : honorarnotenPflicht true true true true nein = ja ∧ honorarnotenPflicht true true true true ja = nein ∧
    honorarnotenPflicht true true true false nein = offen ∧ honorarnotenPflicht true true false true nein = offen ∧
    honorarnotenPflicht true false true true nein = offen ∧ honorarnotenPflicht false true true true nein = offen ∧
    honorarnotenPflicht true true true true offen = offen := by decide

end AustrianLawLean.ASVG.Ecard31a

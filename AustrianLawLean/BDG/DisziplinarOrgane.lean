import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Bundesbeamte: Disziplinarbehörden, Senate, Mitglieder, Anwaltschaft und Bericht (§§ 96 bis 104i, 128b BDG 1979)

Fassung: Gesetzesnummer `10008470`. RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Beamten-Dienstrechtsgesetz 1979 (BDG 1979):
§ 96 (`NOR40215898`), § 97 (`NOR40215899`), § 98 (`NOR40274172`), § 99 (`NOR40215935`), § 100 (`NOR40274151`), § 101 (`NOR40274173`),
§ 102 (`NOR40274152`), § 103 (`NOR40215904`), § 104 (`NOR40274153`), § 104a (`NOR40262708`), § 104b (`NOR40215937`), § 104c (`NOR40262709`),
§ 104d (`NOR40215939`), § 104e (`NOR40215940`), § 104f (`NOR40262710`), § 104g (`NOR40262711`), § 104h (`NOR40215943`), § 104i (`NOR40215944`),
§ 128b (`NOR40274154`).

Geltung: Text, wie er am 1. Jänner 2027 gilt. Personenkreis: Beamtinnen und Beamte des Bundes; für die Beamtinnen und Beamten der Parlamentsdirektion,
des Rechnungshofes, der Volksanwaltschaft und des Parlamentarischen Datenschutzkomitees gilt statt der Bundesdisziplinarbehörde die
Disziplinarkommission (§§ 104a bis 104i). Vertragsbedienstete, Landes- und Gemeindebeamte und Richterinnen und Richter sind nicht erfasst.

Zitate:
* **§ 97 Z 1 BDG:** „die Dienstbehörde zur vorläufigen Suspendierung und zur Erlassung von Disziplinarverfügungen hinsichtlich der Beamtinnen und
  Beamten ihres Zuständigkeitsbereiches und“
* **§ 99 Abs 3 BDG:** „Die hauptberufliche Mitgliedschaft zur Bundesdisziplinarbehörde ruht vom Zeitpunkt der Einleitung eines Disziplinarverfahrens
  bis zu dessen rechtskräftigem Abschluss, während der Zeit der Außerdienststellung, des Antritts eines Urlaubes oder einer Karenz in der Dauer von
  jeweils mehr als drei Monaten, bei einer Dienstzuteilung zu einer Dienststelle eines anderen Ressorts oder der Leistung des
  Präsenz-, Ausbildungs- oder Zivildienstes.“
* **§ 102 Abs 1 Satz 2 BDG:** „Die Disziplinarstrafe der Entlassung darf im Verfahren vor der Bundesdisziplinarbehörde nur einstimmig verhängt werden.“
* **§ 102 Abs 2 Satz 2 BDG:** „Für Entscheidungen im Umlaufweg ist Stimmeneinhelligkeit sowie das Vorliegen eines begründeten Beschlussantrages der
  oder des Senatsvorsitzenden erforderlich.“
* **§ 100 Abs 1 BDG:** „Die nebenberuflichen Mitglieder sind von der Bundeskanzlerin oder dem Bundeskanzler auf die Dauer von fünf Jahren zu
  bestellen, wobei Weiterbestellungen zulässig sind.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Zu §§ 96 bis 104i und 128b wurde nicht abgefragt: Die Bestimmungen regeln Bestellung, Besetzung und Abstimmung.

**Annahmen und Lesarten:**
* **Ruhen bei Urlaub oder Karenz:** „mehr als drei Monaten“ wird als Dauer in Monaten mit einem Tag Überschreitung gerechnet; Außerdienststellung,
  Dienstzuteilung zu einem anderen Ressort und Präsenz-, Ausbildungs- oder Zivildienst brauchen keine Mindestdauer.
* **Senatsbeschluss:** Die drei Mitglieder stimmen alle mit Ja oder Nein (Enthaltung unzulässig); „nur einstimmig“ heißt drei Ja-Stimmen.

## Nicht modelliert

* Die Bestellungsvorschläge, Ausschreibungen, Namhaftmachungen, Kanzleigeschäfte, Geschäftseinteilungen und ihre Kundmachung im Einzelnen sowie die
  Unterrichtungsrechte der obersten Organe; bei den Stellen je mit Folge.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 96 bis 104i und 128b BDG (Disziplinarbehörden, Senate, Mitglieder, Disziplinaranwaltschaft, Bericht) | `bdg_entlassung_nur_einstimmig`, `bdg_umlauf_ohne_einhelligkeit_unzulaessig`

namespace AustrianLawLean.BDG.DisziplinarOrgane

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-! ## Behörden und Zuständigkeit (§§ 96, 97, 104a bis 104c)

@nicht-modelliert p98/abs1/satz1: Sitz der Behörde (Bundeskanzleramt); ohne Rechtsfolge für Beamte
@nicht-modelliert p98/abs1/satz2: Außenstellen außerhalb Wiens sind zulässig; keine Pflicht
@nicht-modelliert p98/abs2: Zusammensetzung der Behörde aus Leitung und Mitgliedern; die Senatsbesetzung ist bei § 101 gerechnet
@nicht-modelliert p104/abs1: Sach- und Kanzleiaufwand trägt das Bundeskanzleramt; Innenverhältnis
@nicht-modelliert p104/abs2: Beistellung von Schriftführern; Innenverhältnis
@nicht-modelliert p104d/abs1: Sitz der Disziplinarkommission (Parlamentsdirektion); ohne Rechtsfolge für Beamte
@nicht-modelliert p104i/abs1: Sach- und Kanzleiaufwand trägt die Parlamentsdirektion; Innenverhältnis
@nicht-modelliert p104i/abs2: Beistellung von Schriftführern; Innenverhältnis
-/

/-- Welche Gruppe betroffen ist. -/
inductive Gruppe where
  /-- Beamtinnen und Beamte der Ressorts. -/
  | ressort
  /-- Parlamentsdirektion, Rechnungshof, Volksanwaltschaft, Parlamentarisches Datenschutzkomitee (§ 104a Abs 1). -/
  | parlament
  deriving DecidableEq, Repr

/-- Aufgaben im Disziplinarwesen. -/
inductive Aufgabe where
  /-- Vorläufige Suspendierung. -/
  | vorlaeufigeSuspendierung
  /-- Erlassung einer Disziplinarverfügung. -/
  | disziplinarverfuegung
  /-- Erlassung eines Disziplinarerkenntnisses. -/
  | disziplinarerkenntnis
  /-- Entscheidung über eine Suspendierung. -/
  | suspendierungsentscheidung
  deriving DecidableEq, Repr

/-- Disziplinarbehörden (§ 96, § 104b). -/
inductive Behoerde where
  /-- Dienstbehörde. -/
  | dienstbehoerde
  /-- Bundesdisziplinarbehörde. -/
  | bundesdisziplinarbehoerde
  /-- Disziplinarkommission nach Art 30b B-VG. -/
  | disziplinarkommission
  deriving DecidableEq, Repr

/-- §§ 97 und 104c: Wer für welche Aufgabe zuständig ist.
    @key p96/t1/satz1 @key p96/z1 @key p96/z2 @key p97/t1/satz1 @key p97/z1 @key p97/z2 @key p104a/abs1 @key p104b/t1/satz1
    @key p104b/z1 @key p104b/z2 @key p104c/t1/satz1 @key p104c/z1 @key p104c/z2 -/
def zustaendig (g : Gruppe) (a : Aufgabe) : Behoerde :=
  match a with
  | .vorlaeufigeSuspendierung | .disziplinarverfuegung => .dienstbehoerde
  | .disziplinarerkenntnis | .suspendierungsentscheidung =>
      match g with
      | .ressort => .bundesdisziplinarbehoerde
      | .parlament => .disziplinarkommission

/-- § 104a Abs 2: Welche Bestimmungen des Abschnitts auf die Parlamentsgruppe nicht anzuwenden sind: §§ 96 bis 104 und § 128b.
    @key p104a/abs2/satz1 @key p104a/abs2/z1 @key p104a/abs2/z2 -/
def nichtAnzuwendenImParlament (paragraph : Nat) (zusatz : String) : Bool :=
  (decide (96 ≤ paragraph) && decide (paragraph ≤ 103)) || (paragraph == 104 && zusatz == "") || (paragraph == 128 && zusatz == "b")

/-- § 104a Abs 3: In den genannten Bestimmungen tritt die Disziplinarkommission (Z 1) oder ihr Vorsitzender (Z 2) an die Stelle der
    Bundesdisziplinarbehörde oder ihrer Leitung. @key p104a/abs3/satz1 @key p104a/abs3/z1 @key p104a/abs3/z2 -/
def ersetzt (paragraph : Nat) (zusatz : String) (absatz : Nat) (leitung : Bool) : Bool :=
  if leitung then
    (paragraph == 110 && absatz == 1) || (paragraph == 111 && absatz == 2) || (paragraph == 128 && zusatz == "a") ||
      (paragraph == 130 && absatz == 1)
  else
    (paragraph == 92 && absatz == 2) || (paragraph == 94 && absatz == 1) || (paragraph == 112 && (decide (2 ≤ absatz) && decide (absatz ≤ 4) || absatz == 6)) ||
      paragraph == 113 || (paragraph == 117 && absatz == 2) || (paragraph == 123 && (absatz == 2 || absatz == 3)) || (paragraph == 124 && absatz == 1) ||
      (paragraph == 125 && zusatz == "b" && absatz == 3) || (paragraph == 126 && absatz == 1) || (paragraph == 127 && absatz == 2) || paragraph == 132 ||
      (paragraph == 135 && zusatz == "")

example :
    zustaendig .ressort .vorlaeufigeSuspendierung = .dienstbehoerde ∧ zustaendig .parlament .disziplinarverfuegung = .dienstbehoerde ∧
    zustaendig .ressort .disziplinarerkenntnis = .bundesdisziplinarbehoerde ∧
    zustaendig .parlament .suspendierungsentscheidung = .disziplinarkommission ∧
    nichtAnzuwendenImParlament 96 "" = true ∧ nichtAnzuwendenImParlament 95 "" = false ∧ nichtAnzuwendenImParlament 103 "" = true ∧
    nichtAnzuwendenImParlament 104 "" = true ∧ nichtAnzuwendenImParlament 104 "a" = false ∧
    nichtAnzuwendenImParlament 128 "b" = true ∧ nichtAnzuwendenImParlament 128 "a" = false ∧
    ersetzt 112 "" 2 false = true ∧ ersetzt 112 "" 4 false = true ∧ ersetzt 112 "" 5 false = false ∧ ersetzt 112 "" 6 false = true ∧
    ersetzt 112 "" 1 false = false ∧ ersetzt 110 "" 1 true = true ∧ ersetzt 110 "" 2 true = false ∧ ersetzt 130 "" 1 true = true ∧
    ersetzt 123 "" 3 false = true ∧ ersetzt 123 "" 1 false = false ∧ ersetzt 135 "" 0 false = true ∧ ersetzt 135 "a" 0 false = false := by
  decide

/-! ## Mitglieder (§§ 99, 100, 104d, 104e)

@nicht-modelliert p99/abs2/satz1: Bestellung durch den Bundespräsidenten auf Vorschlag der Bundesregierung; Ernennungsweg
@nicht-modelliert p99/abs2/satz3: Ausschreibungsverfahren nach dem AusG; Verfahren vor der Bestellung
@nicht-modelliert p100/abs2/satz3: Bedachtnahme auf die genannten Bestimmungen; ohne bestimmte Rechtsfolge
@nicht-modelliert p100/abs5: Vergütung der nebenberuflichen Mitglieder, vom Bundeskanzler festzusetzen; Höhe nicht im Gesetz
@nicht-modelliert p100/abs9: Ergänzungsbestellung im Bedarfsfall; Organisationspflicht
@nicht-modelliert p104d/abs2/satz1: Zusammensetzung der Kommission; die Senatsbesetzung ist bei § 104f gerechnet
@nicht-modelliert p104d/abs3/satz1: Bestellungsweg; die Dauer von fünf Jahren ist mit `bestellungsdauerJahre` erfasst, die Wirksamkeit ab 1. Jänner nur hier genannt
@nicht-modelliert p104d/abs3/z1: Bestellorgan für den Vorsitz
@nicht-modelliert p104d/abs3/z2: Bestellorgane für die Stellvertretung
@nicht-modelliert p104d/abs3/z3: Bestellorgane der Dienstgeberhälfte
@nicht-modelliert p104d/abs3/z4: Bestellorgane der Dienstnehmerhälfte
@nicht-modelliert p104d/abs3/s1: Schlussteil zur Bestellung
@nicht-modelliert p104e/abs6: Ergänzungsbestellung im Bedarfsfall; Organisationspflicht
-/

/-- § 100 Abs 1 und § 104d Abs 3: Dauer der Bestellung in Jahren. @key p100/abs1 -/
def bestellungsdauerJahre : Nat := 5

/-- § 100 Abs 2 Satz 1 und 2, § 104d Abs 4: Macht der Zentralausschuss nicht innerhalb von vier Wochen nach Aufforderung namhaft (bestellt er
    nicht), geht die Namhaftmachung (Bestellung) auf die Leitung der Zentralstelle über. Die Aufforderung ist der Beginn.
    @key p100/abs2/satz1 @key p100/abs2/satz2 @key p104d/abs4 -/
def ausschussErsetzt (aufforderung heute : Datum) (namhaftGemacht : Bool) : Bool :=
  !namhaftGemacht && !(heute.le (aufforderung.plusTage 28))

/-- Arten von Mitgliedern für die Bestellung. -/
inductive Mitgliedsart where
  /-- Leitung und weitere hauptberufliche Mitglieder der Bundesdisziplinarbehörde (§ 99). -/
  | hauptberuflich
  /-- Nebenberufliche Mitglieder der Bundesdisziplinarbehörde (§ 100). -/
  | nebenberuflich
  /-- Mitglieder der Disziplinarkommission (§ 104e). -/
  | kommission
  deriving DecidableEq, Repr

/-- § 99 Abs 1, § 100 Abs 3, § 104e Abs 1: Bestellbar sind Beamtinnen und Beamte des Dienststandes, bei Mangel für nebenberufliche Mitglieder und
    die Disziplinarkommission auch Bedienstete mit fundierten Kenntnissen. Ein anhängiges Disziplinarverfahren oder eine rechtskräftige
    Disziplinarstrafe schließt hauptberufliche Mitglieder und die Kommission aus; für nebenberufliche Mitglieder sagt § 100 zur Bestellung
    nichts (`offen`), nur zum Ruhen und Enden der Mitgliedschaft (Abs 6 und 7).
    @key p99/abs1/satz1 @key p99/abs1/satz2 @key p100/abs3/satz1 @key p100/abs3/satz2 @key p104e/abs1/satz1 @key p104e/abs1/satz2
    @key p104e/abs1/satz3 -/
def bestellbar (art : Mitgliedsart) (beamterDienststand verfahrenAnhaengigOderStrafe zuWenigeGeeignete kenntnisseDienstrecht : Bool) : Wertung :=
  if !(beamterDienststand || (art != .hauptberuflich && zuWenigeGeeignete && kenntnisseDienstrecht)) then .nein
  else if verfahrenAnhaengigOderStrafe then (if art == .nebenberuflich then .offen else .nein)
  else .ja

/-- § 99 Abs 2 Satz 2, § 103 Abs 3, § 104d Abs 2 Satz 2, § 104h Abs 3: Rechtskunde (und bei hauptberuflichen Mitgliedern besondere Kenntnisse im
    Disziplinarrecht) ist erforderlich. @key p99/abs2/satz2 @key p103/abs3 @key p104d/abs2/satz2 @key p104h/abs3 -/
def qualifiziert (rechtskundig besondereKenntnisse hauptberuflichesMitglied : Bool) : Bool :=
  rechtskundig && (!hauptberuflichesMitglied || besondereKenntnisse)

/-- § 100 Abs 3 Satz 3, § 104e Abs 2, § 103 Abs 1 Satz 2, § 104h Abs 1 Satz 2: Der Bestellung ist Folge zu leisten.
    @key p100/abs3/satz3 @key p104e/abs2 @key p103/abs1/satz2 @key p104h/abs1/satz2 -/
def folgepflicht : Bool := true

/-- § 100 Abs 4 und § 104f Abs 6: Der Einwand der rechtswidrigen Zusammensetzung wegen eines Nichtbeamten (obwohl genug Beamte zur Verfügung
    gestanden wären) ist nur bis zum Beginn der mündlichen Verhandlung möglich. Ohne diesen Mangel sagt die Bestimmung nichts.
    @key p100/abs4 @key p104f/abs6 -/
def einwandNochZulaessig (nichtbeamterTrotzGenugBeamter verhandlungBegonnen : Bool) : Option Bool :=
  if nichtbeamterTrotzGenugBeamter then some (!verhandlungBegonnen) else none

/-- Anlässe des Ruhens der Mitgliedschaft. -/
inductive Ruhensanlass where
  /-- Einleitung eines Disziplinarverfahrens bis zum rechtskräftigen Abschluss. -/
  | disziplinarverfahren
  /-- (Vorläufige) Suspendierung (§§ 100 Abs 6, 104e Abs 3). -/
  | suspendierung
  /-- Außerdienststellung. -/
  | ausserdienststellung
  /-- Urlaub oder Karenz; Dauer in Tagen über der Grenze von drei Monaten zählt. -/
  | urlaubOderKarenz (laengerAlsDreiMonate : Bool)
  /-- Dienstzuteilung zu einer Dienststelle eines anderen Ressorts. -/
  | zuteilungAnderesRessort
  /-- Präsenz-, Ausbildungs- oder Zivildienst. -/
  | praesenzOderZivildienst
  deriving DecidableEq, Repr

/-- § 99 Abs 3, § 100 Abs 6, § 104e Abs 3: Ruht die Mitgliedschaft? § 99 Abs 3 nennt für hauptberufliche Mitglieder die Suspendierung nicht, dort ist
    das Ergebnis offen. @key p99/abs3 @key p100/abs6 @key p104e/abs3 -/
def ruht (hauptberuflich : Bool) (a : Ruhensanlass) : Wertung :=
  match a with
  | .urlaubOderKarenz l => .ofBool l
  | .suspendierung => if hauptberuflich then .offen else .ja
  | _ => .ja

/-- Ereignisse, mit denen die nebenberufliche Mitgliedschaft endet. -/
inductive Endegrund where
  /-- Rechtskräftige Verhängung einer Disziplinarstrafe. -/
  | disziplinarstrafe
  /-- Versetzung ins Ausland. -/
  | versetzungAusland
  /-- Ausscheiden aus dem Dienststand, Dienstverhältnis oder Personalstand. -/
  | ausscheiden
  /-- Ablauf der Bestellungsdauer. -/
  | fristablauf
  deriving DecidableEq, Repr

/-- § 100 Abs 7 und § 104e Abs 4: Ende der (nebenberuflichen) Mitgliedschaft mit jedem dieser Ereignisse. @key p100/abs7 @key p104e/abs4 -/
def mitgliedschaftEndet (_g : Endegrund) : Bool := true

/-- § 99 Abs 4, § 100 Abs 8, § 104e Abs 5: Enthebung. Hauptberufliche Mitglieder: rechtskräftige Disziplinarstrafe oder grobe Verletzung oder dauernde
    Vernachlässigung der Amtspflichten. Nebenberufliche: gesundheitlich dauernd nicht mehr fähig oder dieselbe Pflichtverletzung.
    @key p99/abs4/satz1 @key p99/abs4/z1 @key p99/abs4/z2 @key p100/abs8/satz1 @key p100/abs8/z1 @key p100/abs8/z2 @key p104e/abs5/satz1
    @key p104e/abs5/z1 @key p104e/abs5/z2 -/
def enthebungGeboten (hauptberuflich rechtskraeftigeStrafe gesundheitlichDauerndUnfaehig pflichtenGrobOderDauerndVerletzt : Bool) : Bool :=
  pflichtenGrobOderDauerndVerletzt || (if hauptberuflich then rechtskraeftigeStrafe else gesundheitlichDauerndUnfaehig)

/-! ## Senate und Abstimmung (§§ 101, 102, 104f, 104g)

@nicht-modelliert p101/abs4/satz1: Senatsbildung und Geschäftsverteilung bis Ende November; Frist der Leitung ohne Rechtsfolge bei Versäumung
@nicht-modelliert p101/abs4/satz2: Reihenfolge der Ersatzmitglieder; Teil der Geschäftsverteilung
@nicht-modelliert p101/abs4/satz3: Änderung der Senatszusammensetzung nur bei unbedingtem Bedarf; ohne bestimmte Schwelle
@nicht-modelliert p101/abs5/satz1: Kundmachung der Geschäftseinteilung an der Amtstafel
@nicht-modelliert p101/abs5/satz2: Veröffentlichung im Internet ist zulässig; keine Pflicht
@nicht-modelliert p101/abs6/satz1: Vorsitz in HDG-Sachen nur durch rechtskundige Offiziere; Soldaten stehen unter dem HDG 2014
@nicht-modelliert p101/abs6/satz2: Kenntnisse im militärischen Disziplinarwesen; Verfahren nach dem HDG 2014
@nicht-modelliert p101/abs6/satz3: Rang der weiteren Senatsmitglieder in Verfahren nach dem HDG 2014
@nicht-modelliert p101/abs6/satz4: Änderung der Dienstgrade berührt die Besetzung nicht; Verfahren nach dem HDG 2014
@nicht-modelliert p104f/abs3a: nur zur Zuordnung eines Beschuldigten des Datenschutzkomitees zur Parlamentsdirektion
@nicht-modelliert p104f/abs4/satz1: Senatsbildung bis Ende November; Frist des Vorsitzes ohne Rechtsfolge bei Versäumung
@nicht-modelliert p104f/abs4/satz2: Reihenfolge der Ersatzmitglieder; Teil der Geschäftsverteilung
@nicht-modelliert p104f/abs4/satz3: Änderung der Senatszusammensetzung nur bei unbedingtem Bedarf
@nicht-modelliert p104f/abs5/satz1: Kundmachung an den Amtstafeln
@nicht-modelliert p104f/abs5/satz2: Veröffentlichung im Internet ist zulässig; keine Pflicht
@nicht-modelliert p102/abs1/satz4: Reihenfolge der Stimmabgabe (Vorsitz zuletzt); keine Rechtsfolge für das Ergebnis
@nicht-modelliert p104g/abs1/satz4: Reihenfolge der Stimmabgabe (Vorsitz zuletzt); keine Rechtsfolge für das Ergebnis
@nicht-modelliert p102/abs2/satz4: Aktenvermerk über mündliche Zustimmungen (§ 16 AVG); Dokumentation
@nicht-modelliert p104g/abs2/satz4: Aktenvermerk über mündliche Zustimmungen (§ 16 AVG); Dokumentation
@nicht-modelliert p102/abs3/satz2: Unterrichtungsrecht des Bundeskanzlers
@nicht-modelliert p102/abs3/satz3: Unterrichtungsrecht der obersten Organe
@nicht-modelliert p104g/abs3/satz2: Unterrichtungsrecht der Präsidentschaft des Nationalrates
@nicht-modelliert p104g/abs3/satz3: Unterrichtungsrecht der obersten Organe und des Datenschutzkomitees
-/

/-- § 101 Abs 1 bis 3, § 104f Abs 1 bis 3: Besetzung eines Senats: Vorsitz (rechtskundiges hauptberufliches Mitglied beziehungsweise Vorsitzende der
    Kommission oder Stellvertretung), ein Mitglied von der Dienstgeberseite und eines von der Dienstnehmerseite.
    @key p101/abs1/satz1 @key p101/abs1/satz2 @key p101/abs2 @key p101/abs3 @key p104f/abs1/satz1 @key p104f/abs1/satz2 @key p104f/abs2
    @key p104f/abs3 -/
def senatOrdnungsgemaess (vorsitzGeeignet dienstgeberMitglied dienstnehmerMitglied : Bool) (weitereMitglieder : Nat) : Bool :=
  vorsitzGeeignet && weitereMitglieder == 2 && dienstgeberMitglied && dienstnehmerMitglied

/-- § 101 Abs 1 Satz 3, § 104f Abs 1 Satz 3: Ein Mitglied darf mehreren Senaten angehören. @key p101/abs1/satz3 @key p104f/abs1/satz3 -/
def mehrereSenateZulaessig : Bool := true

/-- § 102 Abs 1 und § 104g Abs 1: Ein Beschluss kommt mit Stimmenmehrheit zustande, die Entlassung nur einstimmig; Enthaltung ist unzulässig (jede
    Stimme ist Ja oder Nein). @key p102/abs1/satz1 @key p102/abs1/satz2 @key p102/abs1/satz3 @key p104g/abs1/satz1 @key p104g/abs1/satz2
    @key p104g/abs1/satz3 -/
def beschlossen (jaStimmen : Nat) (entlassung : Bool) : Bool :=
  if entlassung then jaStimmen == 3 else decide (2 ≤ jaStimmen)

/-- Befund: Die Entlassung verlangt alle drei Stimmen. -/
theorem bdg_entlassung_nur_einstimmig (n : Nat) (h : beschlossen n true = true) : n = 3 := by
  simpa [beschlossen] using h

/-- Gegenstände, über die im Umlaufweg entschieden werden kann. -/
inductive Umlaufgegenstand where
  /-- Anträge nach § 112 Abs 4 (Kürzung). -/
  | kuerzungsantrag
  /-- Kosten nach § 117. -/
  | kosten
  /-- Einleitung nach § 123. -/
  | einleitung
  /-- Ratengesuche nach § 127 Abs 2. -/
  | raten
  /-- Alles andere. -/
  | sonstiges
  deriving DecidableEq, Repr

/-- § 102 Abs 2 und § 104g Abs 2: Umlaufentscheidung: nur zu diesen Gegenständen, mit Einhelligkeit und begründetem Beschlussantrag des Vorsitzes; die
    Zustimmung kann auf jedem technisch möglichen Weg erteilt werden.
    @key p102/abs2/satz1 @key p102/abs2/satz2 @key p102/abs2/satz3 @key p104g/abs2/satz1 @key p104g/abs2/satz2 @key p104g/abs2/satz3 -/
def umlaufZulaessig (g : Umlaufgegenstand) (einhellig begruendeterAntrag : Bool) : Bool :=
  g != .sonstiges && einhellig && begruendeterAntrag

/-- Befund: Ohne Einhelligkeit oder ohne begründeten Antrag gibt es keine Umlaufentscheidung. -/
theorem bdg_umlauf_ohne_einhelligkeit_unzulaessig (g : Umlaufgegenstand) (b : Bool) : umlaufZulaessig g false b = false := by
  simp [umlaufZulaessig]

/-- § 102 Abs 3 Satz 1 und § 104g Abs 3 Satz 1: Die Mitglieder sind selbständig und unabhängig. @key p102/abs3/satz1 @key p104g/abs3/satz1 -/
def weisungsfrei : Bool := true

/-! ## Disziplinaranwaltschaft (§§ 103, 104h)

@nicht-modelliert p103/abs1/satz1: Bestellung durch die Zentralstellen auf fünf Jahre; Organisationspflicht, Dauer wie bei § 100
@nicht-modelliert p103/abs2: § 100 Abs 5 bis 9 sinngemäß; Ruhen, Ende und Enthebung sind dort gerechnet
@nicht-modelliert p103/abs5/satz1: Bedienstete anderer Ressorts bei Mangel; Organisation
@nicht-modelliert p103/abs5/satz2: Einvernehmen mit dem anderen Ressort; Verfahren vor der Bestellung
@nicht-modelliert p104h/abs1/satz1: Bestellung durch die obersten Organe auf fünf Jahre; Organisation
@nicht-modelliert p104h/abs2: § 104e Abs 1 und 3 bis 6 sinngemäß; dort gerechnet
@nicht-modelliert p104h/abs5/satz1: Bedienstete anderer oberster Organe bei Mangel; Organisation
@nicht-modelliert p104h/abs5/satz2: Einvernehmen mit dem jeweiligen Organ; Verfahren vor der Bestellung
-/

/-- Rechtsmittel gegen eine Entscheidung. -/
inductive Rechtsmittel where
  /-- Beschwerde an das Bundesverwaltungsgericht gegen Bescheide der Disziplinarbehörde (Art 132 Abs 4 B-VG). -/
  | beschwerde
  /-- Revision an den Verwaltungsgerichtshof gegen die Entscheidung des BVwG (Art 133 Abs 8 B-VG). -/
  | revision
  deriving DecidableEq, Repr

/-- § 103 Abs 4 und § 104h Abs 4: Die Disziplinaranwaltschaft kann Beschwerde und Revision erheben.
    @key p103/abs4/satz1 @key p103/abs4/z1 @key p103/abs4/z2 @key p103/abs4/s1 @key p104h/abs4/satz1 @key p104h/abs4/z1 @key p104h/abs4/z2
    @key p104h/abs4/s1 -/
def anwaltschaftDarf (_r : Rechtsmittel) : Bool := true

/-! ## Tätigkeitsbericht (§ 128b) -/

/-- § 128b: Letzter Tag für den Jahresbericht über das vorangegangene Jahr: 31. März. Nur Bundesdisziplinarbehörde; Inhalt: anhängig gemachte
    Fälle, Erledigungen, festgestellte Verletzungen, Strafen, Freisprüche und eine Judikaturanalyse.
    @key p128b/t1/satz1 @key p128b/t1/satz2 @key p128b/z1 @key p128b/z2 @key p128b/z3 @key p128b/z4 @key p128b/z5 @key p128b/s1/satz1 -/
def berichtsfristEnde (berichtsjahr : Nat) : Datum := ⟨berichtsjahr + 1, 3, 31⟩

/- @nicht-modelliert p128b/s1/satz2: Personenbezug nur pseudonymisiert und soweit unbedingt erforderlich; Datenschutzmaßstab
   @nicht-modelliert p128b/s1/satz3: Kenntnisnahme durch die Bundesregierung; Weiterleitung ohne Rechtsfolge -/

example :
    ausschussErsetzt ⟨2027, 1, 1⟩ ⟨2027, 1, 29⟩ false = false ∧ ausschussErsetzt ⟨2027, 1, 1⟩ ⟨2027, 1, 30⟩ false = true ∧
    ausschussErsetzt ⟨2027, 1, 1⟩ ⟨2027, 1, 30⟩ true = false ∧ bestellbar .hauptberuflich true false false false = .ja ∧
    bestellbar .hauptberuflich true true false false = .nein ∧ bestellbar .kommission true true false false = .nein ∧
    bestellbar .nebenberuflich true true false false = .offen ∧ bestellbar .nebenberuflich false true false true = .nein ∧
    bestellbar .nebenberuflich false false true true = .ja ∧ bestellbar .kommission false false true true = .ja ∧
    bestellbar .hauptberuflich false false true true = .nein ∧ bestellbar .kommission false false false true = .nein ∧
    bestellbar .kommission false false true false = .nein ∧ qualifiziert true false false = true ∧
    qualifiziert true false true = false ∧ qualifiziert true true true = true ∧ qualifiziert false true false = false ∧
    einwandNochZulaessig true false = some true ∧ einwandNochZulaessig true true = some false ∧ einwandNochZulaessig false false = none ∧
    ruht true .disziplinarverfahren = .ja ∧ ruht true .suspendierung = .offen ∧ ruht false .suspendierung = .ja ∧
    ruht true (.urlaubOderKarenz true) = .ja ∧ ruht false (.urlaubOderKarenz false) = .nein ∧ ruht true .zuteilungAnderesRessort = .ja ∧
    mitgliedschaftEndet .fristablauf = true ∧ enthebungGeboten true true false false = true ∧ enthebungGeboten true false true false = false ∧
    enthebungGeboten false true false false = false ∧ enthebungGeboten false false true false = true ∧
    enthebungGeboten false false false true = true ∧ enthebungGeboten true false false true = true ∧
    senatOrdnungsgemaess true true true 2 = true ∧ senatOrdnungsgemaess false true true 2 = false ∧ senatOrdnungsgemaess true false true 2 = false ∧
    senatOrdnungsgemaess true true false 2 = false ∧ senatOrdnungsgemaess true true true 3 = false ∧ senatOrdnungsgemaess true true true 1 = false ∧
    mehrereSenateZulaessig = true ∧ beschlossen 2 false = true ∧ beschlossen 1 false = false ∧ beschlossen 3 true = true ∧
    beschlossen 2 true = false ∧ umlaufZulaessig .kuerzungsantrag true true = true ∧ umlaufZulaessig .kosten true true = true ∧
    umlaufZulaessig .einleitung true true = true ∧ umlaufZulaessig .raten true true = true ∧ umlaufZulaessig .sonstiges true true = false ∧
    umlaufZulaessig .kosten true false = false ∧ weisungsfrei = true ∧ anwaltschaftDarf .beschwerde = true ∧ anwaltschaftDarf .revision = true ∧
    folgepflicht = true ∧ bestellungsdauerJahre = 5 ∧ berichtsfristEnde 2026 = ⟨2027, 3, 31⟩ := by
  decide +kernel

/-- § 104a Abs 3 Z 1: genannte Stellen. -/
example : ([(92, "", 2), (94, "", 1), (112, "", 2), (112, "", 3), (112, "", 4), (112, "", 6), (113, "", 1), (117, "", 2), (123, "", 2), (123, "", 3), (124, "", 1), (125, "b", 3), (126, "", 1), (127, "", 2), (132, "", 1), (135, "", 1)] : List (Nat × String × Nat)).all
    (fun s => ersetzt s.1 s.2.1 s.2.2 false == true) = true := by
  decide

/-- § 104a Abs 3 Z 1: Nachbarstellen, die nicht genannt sind. -/
example : ([(91, "", 2), (92, "", 1), (92, "", 3), (93, "", 1), (93, "", 2), (94, "", 0), (94, "", 2), (95, "", 1), (111, "", 2), (111, "", 3), (111, "", 4), (111, "", 6), (112, "", 1), (112, "", 5), (112, "", 7), (114, "", 1), (116, "", 2), (117, "", 1), (117, "", 3), (118, "", 2), (122, "", 2), (122, "", 3), (123, "", 1), (123, "", 4), (124, "", 0), (124, "", 2), (124, "", 3), (125, "", 1), (125, "", 3), (125, "b", 2), (125, "b", 4), (126, "", 0), (126, "", 2), (127, "", 1), (127, "", 3), (128, "", 2), (131, "", 1), (133, "", 1), (134, "", 1), (135, "b", 1), (136, "", 1)] : List (Nat × String × Nat)).all
    (fun s => ersetzt s.1 s.2.1 s.2.2 false == false) = true := by
  decide

/-- § 104a Abs 3 Z 2: genannte Stellen. -/
example : ([(110, "", 1), (111, "", 2), (128, "a", 1), (130, "", 1)] : List (Nat × String × Nat)).all
    (fun s => ersetzt s.1 s.2.1 s.2.2 true == true) = true := by
  decide

/-- § 104a Abs 3 Z 2: Nachbarstellen, die nicht genannt sind. -/
example : ([(109, "", 1), (110, "", 0), (110, "", 2), (111, "", 1), (111, "", 3), (112, "", 2), (127, "a", 1), (128, "b", 1), (129, "", 1), (129, "a", 1), (130, "", 0), (130, "", 2), (131, "", 1)] : List (Nat × String × Nat)).all
    (fun s => ersetzt s.1 s.2.1 s.2.2 true == false) = true := by
  decide

/- Mutationsprüfung (`tools/mutiere.py`, 1. Jänner 2027): 223 Mutanten, alle gültig und getötet. -/

end AustrianLawLean.BDG.DisziplinarOrgane

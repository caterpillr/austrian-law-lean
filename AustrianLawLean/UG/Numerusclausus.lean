import AustrianLawLean.UG.Aufnahmeverfahren

/-!
# Medizin, Psychologie, Psychotherapie, Tiermedizin: Zugang und Quoten (§ 71c UG)

Fassung: RIS, geltende Fassung am 31. Dezember 2026, Universitätsgesetz 2002 (Gesetzesnummer `20002128`).
§ 71c (`NOR40261581`). Die Regeln des § 71b Abs 7 und 9 gelten nach Abs 4 und 6 auch hier und stehen in
`UG/Aufnahmeverfahren.lean`.

Zitate:
* **§ 71c Abs 1 Satz 1 UG (Auszug):** „Das Rektorat kann in den Bachelor-, Master-, Diplom- und
  Doktoratsstudien, die von den deutschen Numerus-Clausus-Studien Medizin, Psychologie, Psychotherapie,
  Tiermedizin und Zahnmedizin betroffen sind, den Zugang entweder durch ein Aufnahmeverfahren vor der Zulassung
  oder durch die Auswahl der Studierenden bis längstens zwei Semester nach der Zulassung beschränken …“
* **§ 71c Abs 1 Satz 4 UG:** „Entscheidet der Universitätsrat nicht innerhalb von vier Wochen ab Vorlage, gilt
  die Festlegung als genehmigt.“
* **§ 71c Abs 2 UG (Tabelle):** Human- und Zahnmedizin „bis zu 2.000“, Psychologie „1.300“, Veterinärmedizin
  „bis zu 250“, Psychotherapie „bis zu 500 im Masterstudium“.
* **§ 71c Abs 5 Satz 2 UG (Auszug):** „95 vH der Gesamtstudienplätze für Studienanfängerinnen und -anfänger den
  EU-Bürgerinnen und EU-Bürgern und ihnen im Hinblick auf den Studienzugang gleichgestellten Personen
  vorbehalten.“
* **§ 71c Abs 5 Satz 3 und Z 1 bis 3 UG (Auszug):** „75 vH der Gesamtstudienplätze für Studienanfängerinnen und
  -anfänger stehen“ den „Inhaberinnen und Inhabern in Österreich ausgestellter Reifezeugnisse“, den
  „Angehörigen von Personengruppen im Sinn der Personengruppenverordnung“ und den Absolventinnen und Absolventen
  einer fachlich einschlägigen Studienberechtigungsprüfung mit fünf Jahren Hauptwohnsitz (selbst oder
  Unterhaltspflichtige) „zur Verfügung“.
* **§ 1 Personengruppenverordnung 2018 (Zusammenfassung):** Reifezeugnisse gelten als in Österreich ausgestellt
  unter anderem für Personen, die selbst wenigstens fünf zusammenhängende Jahre unmittelbar vor der erstmaligen
  Antragstellung auf Zulassung zu einem Studium an einer Pädagogischen Hochschule, Universität oder
  Fachhochschule in Österreich ihren Hauptwohnsitz in Österreich hatten oder mindestens eine gesetzliche
  Unterhaltspflichtige oder einen gesetzlichen Unterhaltspflichtigen haben, bei der oder bei dem dies der Fall
  ist (Z 3), für Asylberechtigte und andere nach dem Asylgesetz zum Aufenthalt Berechtigte (Z 6) und für Absolventinnen und Absolventen
  österreichischer Auslandsschulen sowie deutsch- oder ladinischsprachiger Südtiroler Sekundarschulen (diese mit
  Einschränkung).

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Geltung:** Die heutige Fassung gilt seit 1. November 2025 (BGBl. I Nr. 68/2025) und nach § 143 Abs 42 UG
bis 31. Dezember 2027. Außerhalb antworten die Funktionen mit Rechtsfolge offen. Bei der Genehmigung durch den
Universitätsrat ist der Tag der Vorlage maßgebend.

## Rechtsprechung

* VfGH 5. 3. 2015, ECLI:AT:VFGH:2015:B533.2013, zu § 124b Abs 5 UG (Vorgänger der Quote, Human- und
  Zahnmedizin) und zur darauf beruhenden Verordnung der Medizinischen Universität Wien: Der Beschwerdeführer mit
  deutschem Abitur ist nicht in seinem Recht aus Art 21 Abs 2 GRC verletzt. Zur Geltung der Begründung heißt es
  unter 6. ‚zum derzeitigen Zeitpunkt – und nur zu dem‘ habe der Gerichtshof die Fragen zu beurteilen. Der
  Bundesminister habe ‚in ausreichender Weise dargetan […], dass zum derzeitigen Zeitpunkt die Regelung des §124b
  Abs5 UG 2002 dem Schutz der öffentlichen Gesundheit vor einer tatsächlichen Gefährdung dient und dass diese
  Maßnahme der Quotenregelung zur Gewährleistung der Gesundheitsversorgung in Österreich als geeignet,
  erforderlich und angemessen anzusehen ist‘ (6.3; 6.4: keine Verletzung). Sachlage 2015. § 71c Abs 5 und das
  Masterstudium Psychotherapie hat der VfGH damit nicht geprüft.
* VfGH 10. 6. 2024, ECLI:AT:VFGH:2024:G48.2024: Ein Individualantrag gegen § 71c Abs 5 UG wurde als unzulässig
  zurückgewiesen; erst »der Akt der (Nicht-)Zulassung« greife in die Rechtssphäre ein. Der Weg führt über den
  Bescheid des Rektorats, die Beschwerde und dann den VfGH.
* EuGH 13. 4. 2010, C-73/08, Bressol (zum belgischen Recht): Art 18 und 21 AEUV stehen einer Regelung entgegen,
  die die Zahl nicht ansässiger Studierender in medizinischen Studien beschränkt, ‚es sei denn, das vorlegende
  Gericht stellt nach Würdigung aller von den zuständigen Stellen angeführten relevanten Gesichtspunkte fest, dass
  diese Regelung im Hinblick auf das Ziel des Schutzes der öffentlichen Gesundheit gerechtfertigt ist‘.
* VwGH 8. 11. 2021, ECLI:AT:VWGH:2021:RA2021100071.L00, und VwGH 4. 8. 2025,
  ECLI:AT:VWGH:2025:RA2025100041.L00 (beide zur selben Person, beide Male Revision zurückgewiesen): Nach dem Erlöschen der Zulassung durch
  Ausschluss (§ 68 Abs 1 Z 8) verlangt die neuerliche Zulassung zur Humanmedizin alle Zulassungsvoraussetzungen,
  auch den Aufnahmetest nach § 71c. Der Wegfall der Gefährdung (§ 63 Abs 7) genügt nicht; die Zulassung lebt nicht
  wieder auf.
* Gesichtet (Stand 31. Dezember 2026): 13 Treffer des BVwG zu »§ 71c« und »Aufnahmeverfahren«, nur nach Spruch und
  Auszügen. Die Materialien zu § 71c Abs 5 sind nicht ausgewertet.

## Spannungen

### Die österreichische Quote und das Unionsrecht
**Art:** Unionsrecht

**Wortlaut:** § 71c Abs 5 Satz 1 erklärt die Beschränkung mit dem Schutz des Rechts auf Bildung und der
öffentlichen Gesundheit selbst für gegeben.

**Rechtsprechung:** EuGH C-73/08: Eine solche Grenze ist nur zulässig, wenn das Gericht ihre Rechtfertigung
feststellt. VfGH B533/2013 hat das 2015 für die Vorgängerregel in Human- und Zahnmedizin bejaht, ‚zum
derzeitigen Zeitpunkt‘. Ob es für § 71c Abs 5 heute und für die Psychotherapie zutrifft, ist hier nicht geprüft.

**Modell:** Die Quoten werden wie im Gesetz gerechnet.

### Wer die 75 Prozent ohne Unionsbürgerschaft hat
**Art:** Wortlaut

**Wortlaut:** Satz 3 Z 1 und 3 nennen keine Staatsangehörigkeit. Satz 2 behält aber 95 vH der EU und den
Gleichgestellten vor. Die im VfGH-Erkenntnis B533/2013 wiedergegebene Verordnung der Medizinischen Universität
Wien gab die 75 vH nur ‚EU-BürgerInnen mit einem in Österreich ausgestellten Reifezeugnis‘. Z 2 nennt die
Personengruppen eigens; § 1 der Personengruppenverordnung erfasst auch Asylberechtigte. Dagegen spricht, dass
die Verordnung deren Reifezeugnisse gerade als österreichische behandelt (Z 1).

**Rechtsprechung:** zur heutigen Fassung keine gefunden.

**Modell:** Angehörige einer Personengruppe fallen in die 75 vH; österreichisches Reifezeugnis oder
Studienberechtigungsprüfung ohne Unionsbürgerschaft und Gleichstellung ist offen.

**Reine Wortlautfragen:**

* **Psychologie (§ 71c Abs 2):** Die Tabelle nennt 1.300 ohne „bis zu“, der Satz verlangt die Zahl „ansteigend“.
  Das Modell gibt die Zahl ohne Deutung als Mindest- oder Höchstzahl aus.

## Befunde

* **Der deutsche Schulabschluss zählt nicht automatisch wie der österreichische (`deutsche_matura_nicht_im_75`).**
* **75 von 100 Plätzen (`quote_hundert`).** Von den 95 Prozent bleiben 20 Prozent für die übrigen EU-Bürgerinnen
  und EU-Bürger und Gleichgestellten.

## Annahmen

1. Die Quoten werden auf die Gesamtzahl der Plätze der Universität gerechnet; bei Bruchzahlen nennt das
   Gesetz keine Rundung, deshalb gibt das Modell die untere und obere Zahl aus.
2. Ohne Unionsbürgerschaft und Gleichstellung: mit österreichischem Reifezeugnis oder Studienberechtigungsprüfung
   ist die Gruppe offen (siehe Spannungen), mit Zugehörigkeit zu einer Personengruppe gilt die 75-Prozent-Gruppe.
3. Ob Studierende zur Personengruppe gehören, ist Eingabe (§ 1 Personengruppenverordnung).

## Nicht modelliert

* @nicht-modelliert 20002128/p71c/abs3/satz1: Festlegung der Zahlen in der Leistungsvereinbarung.
* @nicht-modelliert 20002128/p71c/abs3/satz2: Verweis auf die Schutzinteressen des Abs 5.
* @nicht-modelliert 20002128/p71c/abs5/satz1: Feststellung des Gesetzgebers zur Rechtfertigung, ohne Tatbestand.
* @nicht-modelliert 20002128/p71c/abs5a/satz2: Pflicht, die Erfüllung der Aufgaben sicherzustellen.
* @nicht-modelliert 20002128/p71c/abs6a/satz2: Wie Abs 5a Satz 2.
* @nicht-modelliert 20002128/p71c/abs7/satz1: Verweis auf die Wiederholungsregeln des Gesetzes (`UG/Pruefungen.lean`).
* @nicht-modelliert 20002128/p71c/abs7/satz3: Termine „grundsätzlich einmal im Semester“, mit Ausnahmen.
* @nicht-modelliert 20002128/p71c/abs7/satz4: Ausschluss des § 58 Abs 8.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 71c UG | `deutsche_matura_nicht_im_75`, `quote_hundert`, `rat_schweigt_genehmigt`

namespace AustrianLawLean.UG.Numerusclausus

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)
open AustrianLawLean.UG.Aufnahmeverfahren

/-- Die Studienrichtungen, um die es geht. -/
inductive Fach where
  | humanmedizin
  | zahnmedizin
  | psychologie
  | psychotherapie
  | veterinaermedizin
  | sonstigMedizinisch
  | andere
  deriving DecidableEq, Repr

/-- § 71c Abs 1 Satz 1 und Abs 6 Satz 1: Darf das Rektorat den Zugang zu diesem Studium beschränken? Ein Muss
    ist das nicht.
    * @key 20002128/p71c/abs1/satz1
    * @key 20002128/p71c/abs6/satz1 -/
def beschraenkbar (tag : Datum) : Fach → Wertung
  | .andere => .offen
  | .sonstigMedizinisch => if gilt .sonstige71c6 tag then .ja else .offen
  | _ => if gilt .numerusclausus71c tag then .ja else .offen

/-- Was die Universität in ihrer Verordnung festgelegt hat. -/
inductive Verordnung where
  | keineBekannt
  | aufnahmeVorZulassung
  /-- Reine Auswahl nach der Zulassung, ohne Elemente eines Aufnahmeverfahrens davor. -/
  | auswahlNachZulassung
  deriving DecidableEq, Repr

/-- § 71c Abs 1 und 6: Ist vor der Zulassung ein Test zu bestehen? Nach dem Gesetz nur, wenn die Verordnung ein
    Aufnahmeverfahren vor der Zulassung festlegt; bei Auswahl nach der Zulassung nicht vorher. `Verordnung` meint
    die geltende, kundgemachte Verordnung (in den Studien des Abs 1 nach Genehmigung durch den Universitätsrat).
    * @key 20002128/p71c/abs1/satz1
    * @key 20002128/p71c/abs6/satz1 -/
def testVorZulassung (tag : Datum) (fach : Fach) : Verordnung → Wertung
  | .keineBekannt => .offen
  | .aufnahmeVorZulassung => beschraenkbar tag fach
  | .auswahlNachZulassung => if beschraenkbar tag fach = .ja then .nein else .offen

/-- VwGH Ra 2021/10/0071 und Ra 2025/10/0041: Genügt nach dem Erlöschen der Zulassung durch Ausschluss (§ 68 Abs 1
    Z 8) der Wegfall der Gefährdung, ohne den Aufnahmetest? `nein`, wenn die geltende Verordnung einen Test vor der
    Zulassung verlangt und er für die neue Zulassung nicht absolviert ist. § 63 Abs 7
    (`UG.Zulassungsvoraussetzungen.keinHindernisAbs7`) sagt nur, ob diese Bestimmung entgegensteht. -/
def neuerlicheZulassungOhneAufnahmetest (tag : Datum) (fach : Fach) (erloschenDurchAusschluss : Bool)
    (verordnung : Verordnung) (testAbsolviert : Bool) : Wertung :=
  if erloschenDurchAusschluss && !testAbsolviert && testVorZulassung tag fach verordnung == .ja then .nein else .offen

/-- Stand der Genehmigung durch den Universitätsrat. -/
inductive Genehmigung where
  | genehmigt
  | abgelehnt
  | schwebt
  | offen
  deriving DecidableEq, Repr

/-- § 71c Abs 1 Sätze 3 und 4: Die Festlegung samt Stellungnahme des Senats ist vorzulegen; entscheidet der
    Universitätsrat nicht binnen vier Wochen ab Vorlage, gilt sie als genehmigt. `entscheidung` ist der Tag der
    Entscheidung mit ihrem Inhalt (`true`: genehmigt); eine Entscheidung vor der Vorlage oder nach `tag` zählt
    nicht. Nach Ablauf der Frist ohne Entscheidung ändert eine spätere Ablehnung nichts. Nur eine vollständige
    Vorlage setzt die Frist in Gang: bei einer unvollständigen wirkt eine Entscheidung, Schweigen ist offen.
    * @key 20002128/p71c/abs1/satz3
    * @key 20002128/p71c/abs1/satz4 -/
def universitaetsratGenehmigung (vollstaendig : Bool) (vorgelegt tag : Datum) (entscheidung : Option (Datum × Bool)) :
    Genehmigung :=
  if !gilt .numerusclausus71c vorgelegt || Datum.lt tag vorgelegt then .offen
  else
    let zaehlt := entscheidung.filter (fun e => Datum.le vorgelegt e.1 && Datum.le e.1 tag)
    let ende := vorgelegt.plusTage 28
    match zaehlt with
    | none =>
      if !vollstaendig then .offen
      else match rechtzeitigMitOderOhneVerschiebung ende tag with
        | .ja => .schwebt
        | .nein => .genehmigt
        | .offen => .offen
    | some (am, inhalt) =>
      if inhalt then .genehmigt
      else if !vollstaendig then .abgelehnt
      else match rechtzeitigMitOderOhneVerschiebung ende am with
        | .ja => .abgelehnt
        | .nein => .genehmigt
        | .offen => .offen

/-- § 71c Abs 2: Studienplätze für Anfängerinnen und Anfänger pro Studienjahr und Studium österreichweit.
    Human- und Zahnmedizin zählen gemeinsam. Die Zahl für die Psychotherapie gilt für das Masterstudium.
    * @key 20002128/p71c/abs2 -/
def studienplaetze71c (tag : Datum) (master : Bool) : Fach → Option Platzzahl
  | .humanmedizin | .zahnmedizin => if gilt .numerusclausus71c tag then some (.hoechstens 2000) else none
  | .psychologie => if gilt .numerusclausus71c tag then some (.anzahl 1300) else none
  | .veterinaermedizin => if gilt .numerusclausus71c tag then some (.hoechstens 250) else none
  | .psychotherapie => if gilt .numerusclausus71c tag && master then some (.hoechstens 500) else none
  | _ => none

/-- § 71c Abs 4 Satz 2: Muss die Universität kostenlose Unterstützungsangebote zur Vorbereitung stellen? Für
    Human- und Zahnmedizin und das Masterstudium Psychotherapie.
    * @key 20002128/p71c/abs4/satz2 -/
def unterstuetzungPflicht (tag : Datum) (master : Bool) : Fach → Wertung
  | .humanmedizin | .zahnmedizin => if gilt .numerusclausus71c tag then .ja else .offen
  | .psychotherapie => if gilt .numerusclausus71c tag && master then .ja else .offen
  | _ => .offen

/-! ## Quoten (§ 71c Abs 5) -/

/-- Gilt die Quote für diese Studienrichtung? Humanmedizin und Masterstudium Psychotherapie. -/
def quotenStudium (fach : Fach) (master : Bool) : Bool := fach == .humanmedizin || (fach == .psychotherapie && master)

/-- In welche Gruppe jemand fällt. -/
inductive Gruppe where
  /-- Die 75 Prozent stehen auch dieser Gruppe zur Verfügung. -/
  | oesterreichKontingent
  /-- EU-Bürgerin, EU-Bürger oder Gleichgestellte ohne österreichischen Abschluss: die übrigen reservierten Plätze. -/
  | euOhne
  /-- Weder reserviert noch gleichgestellt: nur die nicht vorbehaltenen Plätze. -/
  | sonstige
  | offen
  deriving DecidableEq, Repr

/-- Was die Person für die Einordnung mitbringt. -/
structure Person where
  euOderGleichgestellt : Bool
  reifezeugnisInOesterreich : Bool
  personengruppe : Bool
  /-- Fachlich einschlägige Studienberechtigungsprüfung nach § 64a. -/
  studienberechtigung : Bool
  /-- Bei der Studienberechtigungsprüfung: selbst oder eine Unterhaltspflichtige fünf zusammenhängende Jahre
      unmittelbar vor der Ablegung Hauptwohnsitz in Österreich. -/
  fuenfJahreHauptwohnsitz : Bool
  deriving DecidableEq, Repr

/-- § 71c Abs 5 Satz 3 und Z 1 bis 3: Wem stehen die 75 Prozent zur Verfügung, und wer fällt in die anderen
    Gruppen? Wer zu einer Personengruppe gehört (§ 1 Personengruppenverordnung, Eingabe), auch ohne
    Unionsbürgerschaft; österreichisches Reifezeugnis oder Studienberechtigungsprüfung ohne Unionsbürgerschaft und
    Gleichstellung ist offen (Spannung).
    * @key 20002128/p71c/abs5/z1
    * @key 20002128/p71c/abs5/z2
    * @key 20002128/p71c/abs5/z3 -/
def gruppe (tag : Datum) (p : Person) : Gruppe :=
  if !gilt .numerusclausus71c tag then .offen
  else if p.personengruppe then .oesterreichKontingent
  else if p.reifezeugnisInOesterreich || (p.studienberechtigung && p.fuenfJahreHauptwohnsitz) then
    (if p.euOderGleichgestellt then .oesterreichKontingent else .offen)
  else if p.euOderGleichgestellt then .euOhne else .sonstige

/-- Die Plätze nach Quoten, bei Bruchzahlen mit unterer und oberer Zahl. -/
structure Kontingente where
  oesterreichUnten : Nat
  oesterreichOben : Nat
  euUnten : Nat
  euOben : Nat
  deriving DecidableEq, Repr

/-- § 71c Abs 5 Sätze 2 und 3: Wie viele Plätze sind 75 und wie viele 95 Prozent der Gesamtplätze?
    * @key 20002128/p71c/abs5/satz2
    * @key 20002128/p71c/abs5/satz3 -/
def kontingente (tag : Datum) (fach : Fach) (master : Bool) (gesamt : Nat) : Option Kontingente :=
  if !(gilt .numerusclausus71c tag && quotenStudium fach master) then none
  else some ⟨gesamt * 75 / 100, (gesamt * 75 + 99) / 100, gesamt * 95 / 100, (gesamt * 95 + 99) / 100⟩

/-- § 71c Abs 5a Satz 1 und Abs 6a Satz 1: Dürfen so viele Plätze für Aufgaben im öffentlichen Interesse
    vorgesehen werden? Verlangt sind die Festlegung in der Leistungsvereinbarung, die zeitliche Befristung und der
    Zweck. Abs 5a (Humanmedizin, Masterstudium Psychotherapie) nimmt aus den verbleibenden 5 vH: bis zu 5 Prozent.
    Abs 6a (Veterinärmedizin) nennt „5 vH“ ohne „bis zu“: das Modell liest es als Höchstzahl und bejaht nur genau
    5 Prozent; darunter ist offen.
    * @key 20002128/p71c/abs5a/satz1
    * @key 20002128/p71c/abs6a/satz1 -/
def sonderplaetzeZulaessig (tag : Datum) (fach : Fach) (master inLeistungsvereinbarung befristet
    oeffentlichesInteresse : Bool) (gesamt anzahl : Nat) : Wertung :=
  if !gilt .numerusclausus71c tag then .offen
  else
    let merkmale := inLeistungsvereinbarung && befristet && oeffentlichesInteresse
    if quotenStudium fach master then
      if 5 * gesamt < 100 * anzahl then .nein else if merkmale then .ja else .offen
    else if fach == .veterinaermedizin then
      if 5 * gesamt < 100 * anzahl then .nein
      else if merkmale && 100 * anzahl == 5 * gesamt then .ja else .offen
    else .offen

/-- § 71c Abs 7 Satz 2: Dürfen in Auswahlverfahren nach § 71c auch positiv beurteilte Prüfungen wiederholt
    werden? Ja, wenn Prüfungen vorgesehen sind.
    * @key 20002128/p71c/abs7/satz2 -/
def positiveWiederholungImAuswahlverfahren (r : Regelung) (tag : Datum) (auswahlverfahrenMitPruefungen : Bool) :
    Wertung :=
  if gilt r tag && !abs6Gilt r && auswahlverfahrenMitPruefungen then .ja else .offen

/-! ## Sätze und Beispiele -/

/-- Mit deutschem Reifezeugnis und ohne Personengruppe fällt man nicht unter die 75 Prozent. -/
theorem deutsche_matura_nicht_im_75 :
    gruppe ⟨2027, 7, 1⟩ ⟨true, false, false, false, false⟩ = .euOhne ∧
      gruppe ⟨2027, 7, 1⟩ ⟨true, false, true, false, false⟩ = .oesterreichKontingent ∧
      gruppe ⟨2027, 7, 1⟩ ⟨true, true, false, false, false⟩ = .oesterreichKontingent := by decide +kernel

/-- Bei 100 Plätzen: 75 für die erste Gruppe, 95 für EU und Gleichgestellte. -/
theorem quote_hundert :
    kontingente ⟨2027, 7, 1⟩ .humanmedizin false 100 = some ⟨75, 75, 95, 95⟩ := by decide +kernel

/-- Schweigt der Universitätsrat vier Wochen, gilt die Festlegung als genehmigt; eine spätere Ablehnung ändert das
    nicht. -/
theorem rat_schweigt_genehmigt :
    universitaetsratGenehmigung true ⟨2027, 3, 1⟩ ⟨2027, 3, 29⟩ none = .schwebt ∧
      universitaetsratGenehmigung true ⟨2027, 3, 1⟩ ⟨2027, 3, 31⟩ none = .genehmigt ∧
      universitaetsratGenehmigung true ⟨2027, 3, 1⟩ ⟨2027, 6, 30⟩ (some (⟨2027, 6, 1⟩, false)) = .genehmigt := by
  decide +kernel

example : beschraenkbar ⟨2027, 3, 1⟩ .humanmedizin = .ja ∧ beschraenkbar ⟨2027, 3, 1⟩ .psychologie = .ja ∧
    beschraenkbar ⟨2027, 3, 1⟩ .zahnmedizin = .ja ∧ beschraenkbar ⟨2027, 3, 1⟩ .psychotherapie = .ja ∧
    beschraenkbar ⟨2027, 3, 1⟩ .veterinaermedizin = .ja ∧ beschraenkbar ⟨2027, 3, 1⟩ .sonstigMedizinisch = .ja ∧
    beschraenkbar ⟨2027, 3, 1⟩ .andere = .offen ∧ beschraenkbar ⟨2028, 3, 1⟩ .humanmedizin = .offen ∧
    beschraenkbar ⟨2028, 3, 1⟩ .sonstigMedizinisch = .offen := by decide +kernel

example : testVorZulassung ⟨2027, 3, 1⟩ .humanmedizin .aufnahmeVorZulassung = .ja ∧
    testVorZulassung ⟨2027, 3, 1⟩ .humanmedizin .auswahlNachZulassung = .nein ∧
    testVorZulassung ⟨2027, 3, 1⟩ .humanmedizin .keineBekannt = .offen ∧
    testVorZulassung ⟨2027, 3, 1⟩ .andere .auswahlNachZulassung = .offen ∧
    testVorZulassung ⟨2028, 3, 1⟩ .humanmedizin .aufnahmeVorZulassung = .offen := by decide +kernel

example : universitaetsratGenehmigung true ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ (some (⟨2027, 3, 1⟩, true)) = .genehmigt ∧
    universitaetsratGenehmigung true ⟨2027, 3, 1⟩ ⟨2027, 3, 29⟩ (some (⟨2027, 3, 29⟩, false)) = .abgelehnt ∧
    universitaetsratGenehmigung true ⟨2027, 3, 1⟩ ⟨2027, 3, 31⟩ (some (⟨2027, 3, 31⟩, false)) = .genehmigt ∧
    universitaetsratGenehmigung true ⟨2027, 3, 6⟩ ⟨2027, 4, 5⟩ (some (⟨2027, 4, 5⟩, false)) = .offen ∧
    universitaetsratGenehmigung true ⟨2027, 3, 1⟩ ⟨2027, 3, 29⟩ (some (⟨2027, 2, 28⟩, false)) = .schwebt ∧
    universitaetsratGenehmigung true ⟨2027, 3, 1⟩ ⟨2027, 3, 29⟩ (some (⟨2027, 3, 30⟩, false)) = .schwebt ∧
    universitaetsratGenehmigung false ⟨2027, 3, 1⟩ ⟨2027, 5, 1⟩ none = .offen ∧
    universitaetsratGenehmigung false ⟨2027, 3, 1⟩ ⟨2027, 6, 1⟩ (some (⟨2027, 6, 1⟩, false)) = .abgelehnt ∧
    universitaetsratGenehmigung false ⟨2027, 3, 1⟩ ⟨2027, 6, 1⟩ (some (⟨2027, 6, 1⟩, true)) = .genehmigt ∧
    universitaetsratGenehmigung true ⟨2027, 3, 1⟩ ⟨2027, 2, 1⟩ none = .offen ∧
    universitaetsratGenehmigung true ⟨2027, 3, 6⟩ ⟨2027, 4, 5⟩ none = .offen ∧
    universitaetsratGenehmigung true ⟨2028, 3, 1⟩ ⟨2028, 3, 2⟩ none = .offen := by decide +kernel

example : studienplaetze71c ⟨2027, 3, 1⟩ false .humanmedizin = some (.hoechstens 2000) ∧
    studienplaetze71c ⟨2027, 3, 1⟩ false .zahnmedizin = some (.hoechstens 2000) ∧
    studienplaetze71c ⟨2027, 3, 1⟩ false .psychologie = some (.anzahl 1300) ∧
    studienplaetze71c ⟨2027, 3, 1⟩ false .veterinaermedizin = some (.hoechstens 250) ∧
    studienplaetze71c ⟨2027, 3, 1⟩ true .psychotherapie = some (.hoechstens 500) ∧
    studienplaetze71c ⟨2027, 3, 1⟩ false .psychotherapie = none ∧
    studienplaetze71c ⟨2027, 3, 1⟩ true .andere = none ∧ studienplaetze71c ⟨2028, 3, 1⟩ false .psychologie = none := by
  decide +kernel

example : unterstuetzungPflicht ⟨2027, 3, 1⟩ false .humanmedizin = .ja ∧
    unterstuetzungPflicht ⟨2027, 3, 1⟩ false .zahnmedizin = .ja ∧
    unterstuetzungPflicht ⟨2027, 3, 1⟩ true .psychotherapie = .ja ∧
    unterstuetzungPflicht ⟨2027, 3, 1⟩ false .psychotherapie = .offen ∧
    unterstuetzungPflicht ⟨2027, 3, 1⟩ true .psychologie = .offen ∧
    unterstuetzungPflicht ⟨2028, 3, 1⟩ false .humanmedizin = .offen := by decide +kernel

example : quotenStudium .humanmedizin false = true ∧ quotenStudium .psychotherapie true = true ∧
    quotenStudium .psychotherapie false = false ∧ quotenStudium .zahnmedizin true = false := by decide

example : gruppe ⟨2027, 7, 1⟩ ⟨false, false, false, false, false⟩ = .sonstige ∧
    gruppe ⟨2027, 7, 1⟩ ⟨false, true, false, false, false⟩ = .offen ∧
    gruppe ⟨2027, 7, 1⟩ ⟨false, false, false, true, true⟩ = .offen ∧
    gruppe ⟨2027, 7, 1⟩ ⟨false, false, true, false, false⟩ = .oesterreichKontingent ∧
    gruppe ⟨2027, 7, 1⟩ ⟨true, false, false, true, true⟩ = .oesterreichKontingent ∧
    gruppe ⟨2027, 7, 1⟩ ⟨true, false, false, true, false⟩ = .euOhne ∧
    gruppe ⟨2027, 7, 1⟩ ⟨true, false, false, false, true⟩ = .euOhne ∧
    gruppe ⟨2028, 7, 1⟩ ⟨true, true, false, false, false⟩ = .offen := by decide +kernel

example : kontingente ⟨2027, 7, 1⟩ .humanmedizin false 101 = some ⟨75, 76, 95, 96⟩ ∧
    kontingente ⟨2027, 7, 1⟩ .psychotherapie true 100 = some ⟨75, 75, 95, 95⟩ ∧
    kontingente ⟨2027, 7, 1⟩ .psychotherapie false 100 = none ∧
    kontingente ⟨2027, 7, 1⟩ .psychologie true 100 = none ∧
    kontingente ⟨2028, 7, 1⟩ .humanmedizin false 100 = none := by decide +kernel

example : sonderplaetzeZulaessig ⟨2027, 3, 1⟩ .humanmedizin false true true true 100 5 = .ja ∧
    sonderplaetzeZulaessig ⟨2027, 3, 1⟩ .humanmedizin false true true true 100 6 = .nein ∧
    sonderplaetzeZulaessig ⟨2027, 3, 1⟩ .humanmedizin false true true true 100 4 = .ja ∧
    sonderplaetzeZulaessig ⟨2027, 3, 1⟩ .humanmedizin false true true true 199 10 = .nein ∧
    sonderplaetzeZulaessig ⟨2027, 3, 1⟩ .psychotherapie true true true true 100 5 = .ja ∧
    sonderplaetzeZulaessig ⟨2027, 3, 1⟩ .psychotherapie false true true true 100 5 = .offen ∧
    sonderplaetzeZulaessig ⟨2027, 3, 1⟩ .psychologie true true true true 100 5 = .offen ∧
    sonderplaetzeZulaessig ⟨2027, 3, 1⟩ .zahnmedizin false true true true 100 50 = .offen ∧
    sonderplaetzeZulaessig ⟨2027, 3, 1⟩ .humanmedizin false false true true 100 5 = .offen ∧
    sonderplaetzeZulaessig ⟨2027, 3, 1⟩ .humanmedizin false true false true 100 5 = .offen ∧
    sonderplaetzeZulaessig ⟨2027, 3, 1⟩ .humanmedizin false true true false 100 5 = .offen ∧
    sonderplaetzeZulaessig ⟨2028, 3, 1⟩ .humanmedizin false true true true 100 6 = .offen := by decide +kernel

example : sonderplaetzeZulaessig ⟨2027, 3, 1⟩ .veterinaermedizin false true true true 100 5 = .ja ∧
    sonderplaetzeZulaessig ⟨2027, 3, 1⟩ .veterinaermedizin false true true true 100 4 = .offen ∧
    sonderplaetzeZulaessig ⟨2027, 3, 1⟩ .veterinaermedizin false true true true 100 6 = .nein ∧
    sonderplaetzeZulaessig ⟨2027, 3, 1⟩ .veterinaermedizin false false true true 100 5 = .offen := by decide +kernel

example : positiveWiederholungImAuswahlverfahren .numerusclausus71c ⟨2027, 3, 1⟩ true = .ja ∧
    positiveWiederholungImAuswahlverfahren .sonstige71c6 ⟨2027, 3, 1⟩ true = .ja ∧
    positiveWiederholungImAuswahlverfahren .stark71b ⟨2027, 3, 1⟩ true = .offen ∧
    positiveWiederholungImAuswahlverfahren .numerusclausus71c ⟨2027, 3, 1⟩ false = .offen ∧
    positiveWiederholungImAuswahlverfahren .numerusclausus71c ⟨2028, 3, 1⟩ true = .offen := by decide +kernel

example : neuerlicheZulassungOhneAufnahmetest ⟨2027, 3, 1⟩ .humanmedizin true .aufnahmeVorZulassung false = .nein ∧
    neuerlicheZulassungOhneAufnahmetest ⟨2027, 3, 1⟩ .humanmedizin true .aufnahmeVorZulassung true = .offen ∧
    neuerlicheZulassungOhneAufnahmetest ⟨2027, 3, 1⟩ .humanmedizin false .aufnahmeVorZulassung false = .offen ∧
    neuerlicheZulassungOhneAufnahmetest ⟨2027, 3, 1⟩ .humanmedizin true .auswahlNachZulassung false = .offen ∧
    neuerlicheZulassungOhneAufnahmetest ⟨2028, 3, 1⟩ .humanmedizin true .aufnahmeVorZulassung false = .offen := by
  decide +kernel

example : universitaetsratGenehmigung true ⟨2027, 6, 1⟩ ⟨2027, 6, 29⟩ none = .schwebt ∧
    universitaetsratGenehmigung true ⟨2027, 6, 1⟩ ⟨2027, 6, 30⟩ none = .genehmigt ∧
    sonderplaetzeZulaessig ⟨2027, 3, 1⟩ .veterinaermedizin false true true true 199 10 = .nein := by decide +kernel

end AustrianLawLean.UG.Numerusclausus

import AustrianLawLean.StmkGO.Haushalt

/-!
# Steiermärkische Gemeindeordnung 1967: Auflage, vorläufige Haushaltsführung, Vollzug, Darlehen und Haftungen

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Steiermärkische Gemeindeordnung 1967, Gesetzesnummer 20000218, gelesen am 28. Dezember 2026, CC BY 4.0.
Die Bestimmungen (Dokumentnummern `LST…`):

* **§ 76 Abs 1, 3 und 4** (`LST40024906`): „Der vom Bürgermeister erstellte Voranschlagsentwurf ist vor Vorlage an den
  Gemeinderat für zwei Wochen im Gemeindeamt zur öffentlichen Einsicht aufzulegen.“ Der beschlossene Voranschlag ist „zwei
  Wochen hindurch im Gemeindeamt zur öffentlichen Einsicht aufzulegen“. „Eine Ausfertigung des Voranschlags und des
  mittelfristigen Haushaltsplans ist der Aufsichtsbehörde innerhalb eines Monats nach Ablauf der Auflagefrist vorzulegen.“
* **§ 77** (`LST40032536`): Ist der Voranschlag nicht rechtzeitig erstellt und/oder beschlossen, „so ist der Bürgermeister im
  ersten Viertel des Haushaltsjahres ausschließlich berechtigt“, Verpflichtetes und für die Weiterführung notwendiger Aufgaben
  Unaufschiebbares zu leisten („er darf insbesondere Bauten, Beschaffungen und sonstige Investitionsvorhaben, für die im
  Voranschlag des Vorjahres Finanzpositionen oder Verpflichtungsermächtigungen vorgesehen waren, fortsetzen“), die
  Kassenstärker des vorangegangenen Jahres in Anspruch zu nehmen und „soweit gesetzlich nicht anderes bestimmt ist, die Abgaben
  nach den Sätzen des Vorjahres und die sonstigen Erträge der Gemeinde einzuziehen.“ Nach dem ersten Viertel gilt Abs 1 ein
  weiteres Vierteljahr „mit der Maßgabe […], dass der Kassenstärker in der noch nicht in Anspruch genommenen Höhe verwendet
  werden darf.“ „Der Bürgermeister hat darüber der Aufsichtsbehörde binnen 14 Tagen nach Ablauf des ersten Viertels des
  Haushaltsjahres schriftlich unter Angabe der Gründe der nicht erfolgten Beschlussfassung zu berichten.“
* **§ 79** (`LST40024909`): Änderungen der Zweckbestimmung dürfen, „ausgenommen investive Einzelvorhaben, nur insoweit erfolgen,
  als der Gemeinderat die gegenseitige Deckungsfähigkeit von Mittelverwendungen bereits anlässlich der Genehmigung des
  Voranschlages ausdrücklich beschlossen hat.“ Unvorhergesehene Mittelverwendungen „sind nur zulässig, wenn sie unabweisbar
  sind. Die Bedeckung dieser Mittelverwendungen muss jeweils im laufenden Haushaltsjahr gewährleistet sein.“ Bei mehrjährigen
  investiven Einzelvorhaben genügt die Bedeckung im folgenden Haushaltsjahr. Für die Verfügungsmittel „sind die Abs. 2 und 3
  nicht anwendbar.“ Bei Gefahr im Verzug kann der Bürgermeister Mittelverwendungen „schriftlich anordnen“.
* **§ 79a** (`LST40024910`): „Verpflichtungen zur Leistung von Auszahlungen für Investitionen in künftigen Jahren dürfen nur
  eingegangen werden, wenn der Voranschlag oder der mittelfristige Haushaltsplan hiezu ermächtigt.“
* **§ 80** (`LST40024911`): „Die Gemeinde darf Darlehen nur aufnehmen, wenn eine andere Form der Finanzierung nicht möglich ist
  oder wirtschaftlich unzweckmäßig wäre. Dies gilt nicht für Umschuldungen.“ Darlehen dürfen nur aufgenommen werden „für im
  Voranschlag vorgesehene investive Einzelvorhaben“ oder bei Beitragspflicht zum Vorhaben einer anderen Gebietskörperschaft, wenn
  „das Gleichgewicht des Haushaltes (§ 74 Abs. 3, 4 und 6) nicht gefährdet ist.“ Endfällige Darlehen verlangen einen fiktiven
  Rückzahlungsplan und eine gesonderte Zahlungsreserve (Abs 4). Abs 1 bis 5 gelten sinngemäß für kreditähnliche
  Verpflichtungen, wenn sie auch wirtschaftliches Eigentum der Gemeinde begründen (Abs 6).
* **§ 81** (`LST40024949`): Darlehen und Haftungen nur bei besonderem Interesse und wenn „der Schuldner nachweist, dass die
  Leistung des Schuldendienstes gesichert ist. Das Fehlen des besonderen Interesses der Gemeinde berührt bei Beachtung der
  Bestimmungen des § 90 die zivilrechtliche Wirksamkeit des Vertrages nicht.“ Haftungen nur, „wenn die Haftungen befristet sind
  und der Betrag, für den gehaftet wird, ziffernmäßig bestimmt ist.“

## Geltungsbeginn

§§ 76, 79 und 80 in der Fassung LGBl. Nr. 96/2019 gelten seit dem 1. Juli 2019; nach § 106e Abs 4 ist aber für das
Haushaltsjahr 2019 die alte Fassung weiter anzuwenden. Weil die Funktionen nur einen Stichtag kennen, antworten sie zu diesen
Paragraphen erst ab dem 1. Jänner 2020. § 79a antwortet ab dem 1. Juli 2019. § 77 ist in der Fassung ab dem 18. April 2024
(LGBl. Nr. 43/2024) modelliert, die Funktionen mit Haushaltsjahr beginnen 2021 (§ 106e Abs 2 nimmt den Voranschlag 2020 aus). Vorher (`LST40024907`) kannte § 77 Abs 3 ein vom
Gemeinderat beschlossenes Voranschlagsprovisorium für höchstens ein halbes Jahr. § 81 in der Fassung ab dem 3. Dezember 2019.
§ 80 vor dem 1. Juli 2019 (`LST40003485`) ließ Darlehen nur im außerordentlichen Voranschlag zu. Vor dem jeweiligen Beginn
antwortet das Modell mit `none`.

## Rechtsprechung

Abgefragt am 28. Dezember 2026 (RIS-Suche): VwGH ‚Gemeindehaushalt Steiermark‘ (406 Treffer, nur die erste Seite als Liste
gesichtet, Entscheidungen der Gemeindeaufsicht), VwGH ‚Gemeindeordnung Voranschlag Bürgermeister‘ (16), ‚Gemeindehaushalt
Darlehen Haftung‘ (0), VfGH ‚Gemeindeordnung Gemeindehaushalt‘ (8), OGH ‚Gemeindeordnung Haftung Gemeinde‘ (37). Eine
Entscheidung zu §§ 76 bis 81 ist nicht ausgewertet; die Suche ist keine vollständige. Eine Abfrage nach der Norm (Justiz, VwGH, VfGH, LVwG) ergab je Bestimmung 0 Treffer; das sagt wenig, weil das Suchfeld die
Landesnorm in der abgefragten Schreibweise nicht zu erkennen scheint.

## Lesarten

* **„ausschließlich berechtigt“ (§ 77 Abs 1):** Was die Ziffern nicht nennen, darf der Bürgermeister nach § 77 nicht (`nein`).
  Ob Befugnisse aus anderen Bestimmungen bestehen (etwa § 79 Abs 6), rechnet `ermaechtigt` nicht.
* **Frist von 14 Tagen** an freien Tagen wie in `GemeindeOrdnung/Sitzungsfristen.lean`.
* **§ 76 Abs 4 „nach Ablauf der Auflagefrist“:** Abs 1 und Abs 3 sehen je eine Auflage vor; das Modell nimmt das Ende der
  Auflage als Eingabe (Lesart: die des beschlossenen Voranschlags nach Abs 3).
* **Umschuldung (§ 80):** Abs 1 nimmt Umschuldungen aus, Abs 2 nennt sie nicht als Zweck. Ob Abs 2 für sie gilt, ist offen.
* **§ 80 Abs 4** verlangt Plan und Reserve; das Modell prüft beide als Voraussetzung des ordnungsgemäßen Vorgehens, nicht der
  Wirksamkeit.
* **§ 79 Abs 6 letzte Sätze:** Ist die Verwendung im Voranschlag gedeckt, genügt der unverzügliche Bericht an das zuständige
  Kollegialorgan.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* § 80 Abs 1 nimmt Umschuldungen von der Subsidiarität aus, Abs 2 erlaubt Darlehen „nur“ für die Zwecke der Ziffern 1 und 2.
  Das Modell gibt für eine Umschuldung ohne Vorhaben `offen`.

## Befunde

* **Der steirische Bürgermeister darf ohne Voranschlag nur, was § 77 nennt (`anderes_ausgeschlossen`).**
* **Der für das zweite Viertel gerechnete Rest des Kassenstärkers übersteigt nie die Höhe des Vorjahres
  (`rest_nie_mehr_als_vorjahr`).**
* **Fehlt das besondere Interesse, bleibt der Vertrag bei beachtetem § 90 zivilrechtlich wirksam, obwohl die Gemeinde ihn
  nicht schließen darf (`interesse_fehlt_vertrag_bleibt`).**

## Nicht modelliert

* § 76 Abs 1 (Kundmachung, Übermittlung an die Fraktionen, Beratung über Einwendungen) und Abs 2 (gesonderte Tagesordnungspunkte).
* § 78 steht in `StmkGO.Haushalt.nachtragPflichtAbs2` und `nachtragZeitig`; § 80 Abs 3 in `StmkGO.Haushalt.darlehenErmaechtigungGilt`,
  § 82 (Kassenstärker) in `StmkGO.Haushalt.kassenstaerkerGrenzeEingehalten`.
* § 79 Abs 1 (Sparsamkeit, Bindung an den Voranschlag), § 80 Abs 5 (Verordnung), § 81 Abs 2 Satz 2 (beherrschte Unternehmen), § 81a (Derivate, Fremdwährung, Risikoanalyse), § 81b.
* § 90 (Genehmigung der Landesregierung): `StmkGO.Haushalt.genehmigungNoetig`.
-/

-- Modultabelle: §§ 76, 77, 79, 79a, 80 und 81 Stmk. GemO 1967 (Steiermark): vorläufige Haushaltsführung, Vollzug, Darlehen | `anderes_ausgeschlossen`, `interesse_fehlt_vertrag_bleibt`

namespace AustrianLawLean.StmkGO.Haushaltsfuehrung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.GemeindeOrdnung.Sitzungsfristen

/-! ## § 76: Auflage und Vorlage an die Aufsichtsbehörde -/

/-- § 76 Abs 1 und 3: Auflage „für zwei Wochen“, also mindestens 14 Tage. -/
def auflageZuKurz (tage : Nat) (stichtag : Datum) : Option Bool :=
  seit ⟨2020, 1, 1⟩ stichtag (decide (tage < 14))

/-- § 76 Abs 4: Vorlage an die Aufsichtsbehörde „innerhalb eines Monats nach Ablauf der Auflagefrist“; `auflageEnde` ist der
letzte Tag der Auflage. -/
def vorlageAufsichtRechtzeitig (auflageEnde vorgelegt stichtag : Datum) : Option Wertung :=
  seit ⟨2020, 1, 1⟩ stichtag (binnenMonaten auflageEnde vorgelegt 1)

/-- Beispiel. -/
example : auflageZuKurz 13 ⟨2027, 1, 1⟩ = some true ∧ auflageZuKurz 14 ⟨2027, 1, 1⟩ = some false ∧
    auflageZuKurz 14 ⟨2019, 12, 31⟩ = none ∧
    vorlageAufsichtRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 2, 4⟩ ⟨2027, 1, 1⟩ = some .ja ∧
    vorlageAufsichtRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 2, 5⟩ ⟨2027, 1, 1⟩ = some .nein ∧
    vorlageAufsichtRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 2, 4⟩ ⟨2019, 12, 31⟩ = none := by decide +kernel

/-! ## § 77: Vorläufige Haushaltsführung -/

/-- Was der Bürgermeister ohne Voranschlag tun will. -/
inductive Handlung where
  /-- Z 1: die Gemeinde ist rechtlich dazu verpflichtet, oder es ist für die Weiterführung notwendiger Aufgaben unaufschiebbar. -/
  | verpflichtetOderUnaufschiebbar (verpflichtet unaufschiebbar : Wertung)
  /-- Z 1: Fortsetzung eines Investitionsvorhabens; `imVorjahr`: im Voranschlag des Vorjahres Finanzposition oder
  Verpflichtungsermächtigung vorgesehen. -/
  | fortsetzung (imVorjahr : Bool)
  /-- Z 2: Kassenstärker; `vorjahresHoehe`: innerhalb der für das Vorjahr beschlossenen Höhe, im zweiten Viertel zusätzlich
  noch nicht in Anspruch genommen; `fuerZ1`: zur Leistung der Auszahlungen nach Z 1. -/
  | kassenstaerker (vorjahresHoehe fuerZ1 : Bool)
  /-- Z 3: Abgabe nach dem Satz des Vorjahres; `andersBestimmt`: ein Gesetz bestimmt anderes. -/
  | abgabe (satzDesVorjahres : Bool) (andersBestimmt : Wertung)
  /-- Z 3: sonstiger Ertrag. -/
  | sonstigerErtrag (andersBestimmt : Wertung)
  /-- Alles, was die Ziffern nicht nennen. -/
  | anderes

/-- § 77 Abs 1 Z 1 bis 3: deckt die Liste die Handlung? -/
def deckt : Handlung → Wertung
  | .verpflichtetOderUnaufschiebbar v u => Wertung.oder v u
  | .fortsetzung i => if i then .ja else .offen
  | .kassenstaerker h z => Wertung.ofBool (h && z)
  | .abgabe v a => if a = .nein then Wertung.ofBool v else .offen
  | .sonstigerErtrag a => if a = .nein then .ja else .offen
  | .anderes => .nein

/-- § 77 Abs 1 und 2: Ist der Bürgermeister am Tag `tag` zu der Handlung berechtigt? Die Lage: Haushaltsjahr `jahr`, Voranschlag
`beschlossen`. `none`: Voranschlag beschlossen, Jahr vor 2021 (Voranschlag 2020 ausgenommen), Stichtag vor dem 18. April 2024
oder Tag nach dem 30. Juni bzw. in einem anderen Jahr (§ 77 sagt dazu nichts). -/
def ermaechtigt (jahr : Nat) (beschlossen : Bool) (h : Handlung) (tag stichtag : Datum) : Option Wertung :=
  if jahr < 2021 || beschlossen || decide (tag.jahr ≠ jahr) || decide (6 < tag.monat) then none
  else seit ⟨2024, 4, 18⟩ stichtag (deckt h)

/-- Was § 77 nicht nennt, ist ausgeschlossen. -/
theorem anderes_ausgeschlossen (j : Nat) (t s : Datum) (hj : 2021 ≤ j) (ht : t.jahr = j) (hm : t.monat ≤ 6)
    (hs : Datum.le ⟨2024, 4, 18⟩ s = true) : ermaechtigt j false .anderes t s = some .nein := by
  unfold ermaechtigt seit
  have h1 : ¬j < 2021 := by omega
  have h6 : ¬6 < t.monat := by omega
  rw [ite_eq_left hs]
  simp [h1, ht, h6, deckt]

/-- Beispiel: `anderes_ausgeschlossen` am 15. Jänner 2027. -/
example : ermaechtigt 2027 false .anderes ⟨2027, 1, 15⟩ ⟨2027, 1, 1⟩ = some .nein :=
  anderes_ausgeschlossen 2027 _ _ (by omega) rfl (by decide) (by decide)

/-- Beispiel: 2027 ohne Voranschlag. -/
example : ermaechtigt 2027 false (.verpflichtetOderUnaufschiebbar .ja .nein) ⟨2027, 1, 15⟩ ⟨2027, 1, 1⟩ = some .ja ∧
    ermaechtigt 2027 false (.verpflichtetOderUnaufschiebbar .nein .nein) ⟨2027, 1, 15⟩ ⟨2027, 1, 1⟩ = some .nein ∧
    ermaechtigt 2027 false (.fortsetzung true) ⟨2027, 6, 30⟩ ⟨2027, 1, 1⟩ = some .ja ∧
    ermaechtigt 2027 false (.fortsetzung false) ⟨2027, 6, 30⟩ ⟨2027, 1, 1⟩ = some .offen ∧
    ermaechtigt 2027 false (.kassenstaerker false true) ⟨2027, 4, 1⟩ ⟨2027, 1, 1⟩ = some .nein ∧
    ermaechtigt 2027 false (.kassenstaerker true false) ⟨2027, 4, 1⟩ ⟨2027, 1, 1⟩ = some .nein ∧
    ermaechtigt 2027 false (.kassenstaerker true true) ⟨2027, 4, 1⟩ ⟨2027, 1, 1⟩ = some .ja ∧
    ermaechtigt 2027 false (.abgabe true .nein) ⟨2027, 4, 1⟩ ⟨2027, 1, 1⟩ = some .ja ∧
    ermaechtigt 2027 false (.abgabe false .nein) ⟨2027, 4, 1⟩ ⟨2027, 1, 1⟩ = some .nein ∧
    ermaechtigt 2027 false .anderes ⟨2027, 4, 1⟩ ⟨2027, 1, 1⟩ = some .nein ∧
    ermaechtigt 2027 false (.sonstigerErtrag .nein) ⟨2027, 7, 1⟩ ⟨2027, 1, 1⟩ = none ∧
    ermaechtigt 2027 true (.sonstigerErtrag .nein) ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ = none ∧
    ermaechtigt 2020 false (.sonstigerErtrag .nein) ⟨2020, 1, 1⟩ ⟨2027, 1, 1⟩ = none ∧
    ermaechtigt 2027 false (.sonstigerErtrag .nein) ⟨2027, 1, 1⟩ ⟨2024, 4, 17⟩ = none := by decide +kernel

/-- § 77 Abs 1 Z 2 und Abs 2: Wie viel Kassenstärker (in Cent) ist im zweiten Viertel noch verfügbar? Die für das Vorjahr
beschlossene Höhe `vorjahr` abzüglich des im ersten Viertel Beanspruchten. -/
def restKassenstaerker (vorjahr imErstenViertel : Nat) (stichtag : Datum) : Option Nat :=
  seit ⟨2024, 4, 18⟩ stichtag (vorjahr - imErstenViertel)

/-- Der Rest ist nie höher als die Höhe des Vorjahres. -/
theorem rest_nie_mehr_als_vorjahr (v b : Nat) (s : Datum) (r : Nat) (h : restKassenstaerker v b s = some r) : r ≤ v := by
  unfold restKassenstaerker seit at h
  split at h
  · injection h with h
    omega
  · cases h

/-- Beispiel: `rest_nie_mehr_als_vorjahr`. -/
example : (40000 : Nat) ≤ 100000 :=
  rest_nie_mehr_als_vorjahr 100000 60000 ⟨2027, 4, 1⟩ 40000 (by decide)

/-- Beispiel. -/
example : restKassenstaerker 100000 60000 ⟨2027, 4, 1⟩ = some 40000 ∧ restKassenstaerker 100000 100001 ⟨2027, 4, 1⟩ = some 0 ∧
    restKassenstaerker 100000 0 ⟨2024, 4, 17⟩ = none := by decide +kernel

/-- § 77 Abs 2 Satz 2: Bericht an die Aufsichtsbehörde binnen 14 Tagen nach Ablauf des ersten Viertels des Haushaltsjahres,
schriftlich und mit Gründen. -/
def berichtRechtzeitigOhneVoranschlag (jahr : Nat) (bericht stichtag : Datum) (schriftlich gruende : Bool) : Option Wertung :=
  if jahr < 2021 then none
  else seit ⟨2024, 4, 18⟩ stichtag
    (Wertung.und (Wertung.ofBool (schriftlich && gruende)) (binnenTagen ⟨jahr, 3, 31⟩ bericht 14))

/-- Beispiel: 2027 endet die Frist am 14. April. -/
example : berichtRechtzeitigOhneVoranschlag 2027 ⟨2027, 4, 14⟩ ⟨2027, 1, 1⟩ true true = some .ja ∧
    berichtRechtzeitigOhneVoranschlag 2027 ⟨2027, 4, 15⟩ ⟨2027, 1, 1⟩ true true = some .nein ∧
    berichtRechtzeitigOhneVoranschlag 2027 ⟨2027, 4, 14⟩ ⟨2027, 1, 1⟩ false true = some .nein ∧
    berichtRechtzeitigOhneVoranschlag 2027 ⟨2027, 4, 14⟩ ⟨2027, 1, 1⟩ true false = some .nein ∧
    berichtRechtzeitigOhneVoranschlag 2020 ⟨2020, 4, 14⟩ ⟨2027, 1, 1⟩ true true = none := by decide +kernel

/-! ## § 79: Vollzug des Voranschlags -/

/-- § 79 Abs 2: Ist eine Änderung der Zweckbestimmung ohne Nachtragsvoranschlag ausgeschlossen? `investivesEinzelvorhaben`: dann
ordnet der Text nichts an (`offen`); `verfuegungsmittel`: Abs 2 gilt nicht (Abs 5), die Bindung nach Abs 1 ist
nicht geprüft (`offen`); `deckungsfaehigkeitBeschlossen`: bei Genehmigung des Voranschlags. -/
def zweckaenderungAusgeschlossen (investivesEinzelvorhaben deckungsfaehigkeitBeschlossen verfuegungsmittel : Bool) (stichtag : Datum) :
    Option Wertung :=
  seit ⟨2020, 1, 1⟩ stichtag
    (if verfuegungsmittel then .offen
     else if investivesEinzelvorhaben then .offen else Wertung.ofBool (!deckungsfaehigkeitBeschlossen))

/-- Eine über- oder außerplanmäßige Mittelverwendung. -/
structure Mehrausgabe where
  unabweisbar : Wertung
  /-- Bedeckung im laufenden Haushaltsjahr gewährleistet. -/
  bedecktImLaufendenJahr : Wertung
  /-- Bedeckung erst im folgenden Haushaltsjahr gewährleistet. -/
  bedecktImFolgejahr : Wertung
  /-- Mehrjähriges investives Einzelvorhaben, das im folgenden Jahr fortgesetzt wird. -/
  mehrjaehrigFortgesetzt : Bool
  /-- Vom Gemeinderat beschlossen. -/
  gemeinderatsbeschluss : Bool
  /-- Ansatz Verfügungsmittel. -/
  verfuegungsmittel : Bool
  /-- Überschreitet einen Ansatz (überplanmäßig); sonst im Voranschlag nicht vorgesehen (außerplanmäßig). -/
  ueberplanmaessig : Bool
  /-- War die Mittelverwendung unvorhergesehen (Abs 3 Satz 1)? -/
  unvorhergesehen : Wertung
  /-- Verschiebt Mittel über eine beschlossene Deckungsfähigkeit hinaus (Abs 2 Satz 3). -/
  verschiebungUeberDeckungsfaehigkeit : Bool

/-- § 79 Abs 3 und 4: Ergebnis für eine unvorhergesehene Mittelverwendung. -/
def mehrausgabeUnvorhergesehen (m : Mehrausgabe) : Wertung :=
  let bedeckt := if m.mehrjaehrigFortgesetzt && m.ueberplanmaessig then Wertung.oder m.bedecktImLaufendenJahr m.bedecktImFolgejahr
    else m.bedecktImLaufendenJahr
  Wertung.oder (Wertung.nicht (Wertung.und m.unabweisbar bedeckt)) (Wertung.ofBool (!m.gemeinderatsbeschluss))

/-- § 79 Abs 2 Satz 3 und § 78: Ergebnis für eine Mittelverwendung, die nicht unvorhergesehen war. Abs 3 deckt sie nicht.
Verschiebt sie Mittel über eine beschlossene Deckungsfähigkeit hinaus, ist sie eine Änderung des Voranschlages, die nur ein
Nachtragsvoranschlag bringt (§ 78 Abs 1): `ja` (ohne diesen ausgeschlossen). Sonst offen, ebenso beim mehrjährigen
fortgesetzten Vorhaben (ob Abs 4 auch Vorhergesehenes deckt, sagt der Text nicht ausdrücklich). -/
def mehrausgabeVorhergesehen (m : Mehrausgabe) : Wertung :=
  if m.verschiebungUeberDeckungsfaehigkeit && !(m.mehrjaehrigFortgesetzt && m.ueberplanmaessig) then .ja else .offen

/-- § 79 Abs 3 bis 5: Ist die Mittelverwendung ohne Nachtragsvoranschlag ausgeschlossen? Ist offen, ob sie unvorhergesehen
war, antwortet die Funktion nur, wenn beide Fälle gleich ausgehen. Beim mehrjährigen Vorhaben ist nach Abs 4 für überplanmäßige
Verwendungen die Bedeckung auch im Folgejahr zulässig. Die Unabweisbarkeit (Abs 3 Satz 1) gilt auch dann, denn Abs 4 regelt nur
die Bedeckung (Lesart). Für Verfügungsmittel gelten Abs 2 und 3 nicht (Abs 5); die Bindung nach Abs 1 prüft die Funktion nicht, das Ergebnis ist `offen`.
Die Eilanordnung nach Abs 6 ist `eilanordnungAusgeschlossen`. -/
def mehrausgabeAusgeschlossen (m : Mehrausgabe) (stichtag : Datum) : Option Wertung :=
  seit ⟨2020, 1, 1⟩ stichtag
    (if m.verfuegungsmittel then .offen
     else match m.unvorhergesehen with
      | .ja => mehrausgabeUnvorhergesehen m
      | .nein => mehrausgabeVorhergesehen m
      | .offen => if mehrausgabeUnvorhergesehen m = mehrausgabeVorhergesehen m then mehrausgabeUnvorhergesehen m else .offen)

/-- Muster: unvorhergesehen, unabweisbar, im Jahr bedeckt, beschlossen. -/
def musterMehrausgabe : Mehrausgabe := ⟨.ja, .ja, .nein, false, true, false, true, .ja, false⟩

/-- Beispiel. -/
example : zweckaenderungAusgeschlossen false true false ⟨2027, 1, 1⟩ = some .nein ∧
    zweckaenderungAusgeschlossen false false false ⟨2027, 1, 1⟩ = some .ja ∧
    zweckaenderungAusgeschlossen true false false ⟨2027, 1, 1⟩ = some .offen ∧
    zweckaenderungAusgeschlossen false false true ⟨2027, 1, 1⟩ = some .offen ∧
    zweckaenderungAusgeschlossen false true false ⟨2019, 12, 31⟩ = none ∧
    mehrausgabeAusgeschlossen musterMehrausgabe ⟨2027, 1, 1⟩ = some .nein ∧
    mehrausgabeAusgeschlossen { musterMehrausgabe with unabweisbar := .nein } ⟨2027, 1, 1⟩ = some .ja ∧
    mehrausgabeAusgeschlossen { musterMehrausgabe with bedecktImLaufendenJahr := .nein, bedecktImFolgejahr := .ja } ⟨2027, 1, 1⟩ =
      some .ja ∧
    mehrausgabeAusgeschlossen
      { musterMehrausgabe with bedecktImLaufendenJahr := .nein, bedecktImFolgejahr := .ja, mehrjaehrigFortgesetzt := true }
      ⟨2027, 1, 1⟩ = some .nein ∧
    mehrausgabeAusgeschlossen
      (Mehrausgabe.mk .ja .nein .ja true true false false .ja false) ⟨2027, 1, 1⟩ = some .ja ∧
    mehrausgabeAusgeschlossen { musterMehrausgabe with gemeinderatsbeschluss := false } ⟨2027, 1, 1⟩ = some .ja ∧
    mehrausgabeAusgeschlossen { musterMehrausgabe with verfuegungsmittel := true, unabweisbar := .nein } ⟨2027, 1, 1⟩ =
      some .offen ∧
    mehrausgabeAusgeschlossen musterMehrausgabe ⟨2019, 12, 31⟩ = none ∧
    mehrausgabeAusgeschlossen musterMehrausgabe ⟨2020, 1, 1⟩ = some .nein := by decide +kernel

/-- § 79 Abs 2 Satz 3, Abs 3: Eine vorhersehbare Überschreitung mit Verschiebung braucht den Nachtragsvoranschlag, obwohl sie
unabweisbar, bedeckt und beschlossen ist; ohne Verschiebung bleibt sie offen. -/
example : mehrausgabeAusgeschlossen { musterMehrausgabe with unvorhergesehen := .nein, verschiebungUeberDeckungsfaehigkeit := true }
      ⟨2027, 1, 1⟩ = some .ja ∧
    mehrausgabeAusgeschlossen { musterMehrausgabe with unvorhergesehen := .nein } ⟨2027, 1, 1⟩ = some .offen ∧
    mehrausgabeAusgeschlossen
      { musterMehrausgabe with unvorhergesehen := .nein, verschiebungUeberDeckungsfaehigkeit := true,
                               mehrjaehrigFortgesetzt := true } ⟨2027, 1, 1⟩ = some .offen ∧
    mehrausgabeAusgeschlossen { musterMehrausgabe with unvorhergesehen := .offen } ⟨2027, 1, 1⟩ = some .offen ∧
    mehrausgabeAusgeschlossen
      { musterMehrausgabe with unvorhergesehen := .offen, unabweisbar := .nein, verschiebungUeberDeckungsfaehigkeit := true }
      ⟨2027, 1, 1⟩ = some .ja := by decide +kernel

/-- § 79 Abs 6: Was der Bürgermeister nach der schriftlichen Eilanordnung noch tun muss. -/
inductive Nachholung where
  /-- Nachträglich Beschluss des Gemeinderates oder Nachtragsvoranschlag. -/
  | beschlussOderNachtrag
  /-- Im Voranschlag gedeckt: unverzüglicher Bericht an das zuständige Kollegialorgan. -/
  | bericht
  deriving DecidableEq, Repr

/-- § 79 Abs 6 Satz 1: Ist die Eilanordnung ausgeschlossen? `gemaessAbs3`: es handelt sich um eine Mittelverwendung nach Abs 3
(unvorhergesehen, unabweisbar, im laufenden Haushaltsjahr bedeckt). -/
def eilanordnungAusgeschlossen (gemaessAbs3 gefahrImVerzug beschlussNichtRechtzeitig : Wertung) (schriftlich : Bool)
    (stichtag : Datum) : Option Wertung :=
  seit ⟨2020, 1, 1⟩ stichtag
    (Wertung.oder (Wertung.nicht (Wertung.und gemaessAbs3 (Wertung.und gefahrImVerzug beschlussNichtRechtzeitig)))
      (Wertung.ofBool (!schriftlich)))

/-- § 79 Abs 6 Sätze 2 bis 4. -/
def nachholung (imVoranschlagGedeckt : Bool) (stichtag : Datum) : Option Nachholung :=
  seit ⟨2020, 1, 1⟩ stichtag (if imVoranschlagGedeckt then .bericht else .beschlussOderNachtrag)

/-- Beispiel. -/
example : eilanordnungAusgeschlossen .ja .ja .ja true ⟨2027, 1, 1⟩ = some .nein ∧
    eilanordnungAusgeschlossen .nein .ja .ja true ⟨2027, 1, 1⟩ = some .ja ∧
    eilanordnungAusgeschlossen .ja .nein .ja true ⟨2027, 1, 1⟩ = some .ja ∧
    eilanordnungAusgeschlossen .ja .ja .ja false ⟨2027, 1, 1⟩ = some .ja ∧
    eilanordnungAusgeschlossen .ja .ja .offen true ⟨2027, 1, 1⟩ = some .offen ∧
    nachholung true ⟨2027, 1, 1⟩ = some .bericht ∧ nachholung false ⟨2027, 1, 1⟩ = some .beschlussOderNachtrag ∧
    nachholung true ⟨2019, 1, 1⟩ = none := by decide +kernel

/-! ## § 79a: Verpflichtungsermächtigung -/

/-- § 79a Abs 1 und 2: Ist eine Verpflichtung zu Investitionsauszahlungen in künftigen Jahren ausgeschlossen? Eingaben: ermächtigt
der Voranschlag oder der mittelfristige Haushaltsplan; ist das Gleichgewicht des Haushalts nicht gefährdet. Die Begründung in den
Erläuterungen ist ein Gebot ohne genannte Folge und wird nicht geprüft. -/
def verpflichtungAusgeschlossen (ermaechtigtInVoranschlagOderPlan : Bool) (gleichgewichtNichtGefaehrdet : Wertung) (stichtag : Datum) :
    Option Wertung :=
  seit ⟨2019, 7, 1⟩ stichtag
    (Wertung.oder (Wertung.ofBool (!ermaechtigtInVoranschlagOderPlan)) (Wertung.nicht gleichgewichtNichtGefaehrdet))

/-- Beispiel. -/
example : verpflichtungAusgeschlossen true .ja ⟨2027, 1, 1⟩ = some .nein ∧
    verpflichtungAusgeschlossen false .ja ⟨2027, 1, 1⟩ = some .ja ∧
    verpflichtungAusgeschlossen true .nein ⟨2027, 1, 1⟩ = some .ja ∧
    verpflichtungAusgeschlossen true .offen ⟨2027, 1, 1⟩ = some .offen ∧
    verpflichtungAusgeschlossen true .ja ⟨2019, 6, 30⟩ = none := by decide +kernel

/-! ## § 80: Darlehen und kreditähnliche Verpflichtungen -/

/-- Zweck eines Darlehens (Abs 1 Satz 2 und Abs 2). -/
inductive Zweck where
  /-- Z 1: im Voranschlag vorgesehenes investives Einzelvorhaben. -/
  | investivesEinzelvorhaben
  /-- Z 2: verpflichtender Beitrag zum Investitionsvorhaben einer anderen Gebietskörperschaft. -/
  | beitragAndereKoerperschaft (gleichgewichtNichtGefaehrdet : Wertung)
  /-- Umschuldung (Abs 1 Satz 2). -/
  | umschuldung
  /-- Ein anderer Zweck, etwa laufende Ausgaben. -/
  | anderer

/-- § 80 Abs 2: Ist der Zweck gedeckt? Die Umschuldung nennt Abs 2 nicht (`offen`). -/
def zweckGedeckt : Zweck → Wertung
  | .investivesEinzelvorhaben => .ja
  | .beitragAndereKoerperschaft g => g
  | .umschuldung => .offen
  | .anderer => .nein

/-- § 80 Abs 1 und 2 (nach Abs 6 sinngemäß für kreditähnliche Verpflichtungen, die wirtschaftliches Eigentum der Gemeinde
begründen): Ist die Aufnahme ausgeschlossen? `nein` heißt nicht „erlaubt“ (§§ 81a, 81b und 90 bleiben).
`andereFinanzierungMoeglichUndZweckmaessig`: eine andere Finanzierung ist möglich und wirtschaftlich zweckmäßig. -/
def darlehenAusgeschlossen (z : Zweck) (andereFinanzierungMoeglichUndZweckmaessig : Wertung) (stichtag : Datum) : Option Wertung :=
  let subsidiaritaet := match z with
    | .umschuldung => .nein
    | _ => andereFinanzierungMoeglichUndZweckmaessig
  seit ⟨2020, 1, 1⟩ stichtag (Wertung.oder subsidiaritaet (Wertung.nicht (zweckGedeckt z)))

/-- Für laufende Ausgaben (anderer Zweck) ist ein Darlehen ausgeschlossen. -/
theorem anderer_zweck_ausgeschlossen (a : Wertung) (s : Datum) (hs : Datum.le ⟨2020, 1, 1⟩ s = true) :
    darlehenAusgeschlossen .anderer a s = some .ja := by
  unfold darlehenAusgeschlossen seit zweckGedeckt
  rw [ite_eq_left hs]
  cases a <;> rfl

/-- Beispiel: `anderer_zweck_ausgeschlossen`. -/
example : darlehenAusgeschlossen .anderer .offen ⟨2027, 1, 1⟩ = some .ja :=
  anderer_zweck_ausgeschlossen _ _ (by decide)

/-- § 80 Abs 4: Fehlt bei einem endfälligen Darlehen der fiktive Rückzahlungsplan oder die gesonderte Zahlungsreserve? `true`
heißt: Die Pflicht ist nicht erfüllt. -/
def ansparungUnvollstaendig (endfaellig fiktiverPlan gesonderteReserve : Bool) (stichtag : Datum) : Option Bool :=
  seit ⟨2020, 1, 1⟩ stichtag (endfaellig && (!fiktiverPlan || !gesonderteReserve))

/-- Beispiel. -/
example : darlehenAusgeschlossen .investivesEinzelvorhaben .nein ⟨2027, 1, 1⟩ = some .nein ∧
    darlehenAusgeschlossen .investivesEinzelvorhaben .ja ⟨2027, 1, 1⟩ = some .ja ∧
    darlehenAusgeschlossen (.beitragAndereKoerperschaft .nein) .nein ⟨2027, 1, 1⟩ = some .ja ∧
    darlehenAusgeschlossen (.beitragAndereKoerperschaft .offen) .nein ⟨2027, 1, 1⟩ = some .offen ∧
    darlehenAusgeschlossen .umschuldung .ja ⟨2027, 1, 1⟩ = some .offen ∧
    darlehenAusgeschlossen .anderer .nein ⟨2027, 1, 1⟩ = some .ja ∧
    darlehenAusgeschlossen .investivesEinzelvorhaben .nein ⟨2019, 12, 31⟩ = none ∧
    ansparungUnvollstaendig true true true ⟨2027, 1, 1⟩ = some false ∧
    ansparungUnvollstaendig true false true ⟨2027, 1, 1⟩ = some true ∧
    ansparungUnvollstaendig true true false ⟨2027, 1, 1⟩ = some true ∧
    ansparungUnvollstaendig false false false ⟨2027, 1, 1⟩ = some false := by decide +kernel

/-! ## § 81: Darlehen gewähren und Haftungen übernehmen -/

/-- Die in § 81 Abs 1 genannten Geschäfte. -/
inductive Geschaeft where
  | darlehen
  /-- Haftung, insbesondere Bürgschaft und Garantie. -/
  | haftung
  /-- Schuldbeitritt, Schuldübernahme oder Wechselverbindlichkeit. -/
  | schuldOderWechsel
  deriving DecidableEq

/-- Ein Gewähren oder eine Übernahme. -/
structure Haftung where
  art : Geschaeft
  besonderesInteresse : Wertung
  /-- Der Schuldner weist die Leistung des Schuldendienstes nach. -/
  schuldendienstGesichert : Wertung
  befristet : Bool
  betragBestimmt : Bool

/-- § 81 Abs 1 Satz 1 und Abs 2 Satz 1: Darf die Gemeinde das Geschäft nicht schließen? Abs 2 verlangt Befristung und bezifferten
Betrag für die „Übernahme von Haftungen“. Ob das auch Schuldbeitritt, Schuldübernahme und Wechsel trifft, ist offen. `nein`
heißt nicht „erlaubt“ (§§ 81a, 81b und 90 bleiben). -/
def haftungAusgeschlossen (h : Haftung) (stichtag : Datum) : Option Wertung :=
  seit ⟨2019, 12, 3⟩ stichtag
    (Wertung.oder (Wertung.nicht (Wertung.und h.besonderesInteresse h.schuldendienstGesichert))
      (let offeneForm := !h.befristet || !h.betragBestimmt
       match h.art with
       | .darlehen => .nein
       | .haftung => Wertung.ofBool offeneForm
       | .schuldOderWechsel => if offeneForm then .offen else .nein))

/-- § 81 Abs 1 Satz 2: Macht das Fehlen des besonderen Interesses den Vertrag zivilrechtlich unwirksam? `nein`, wenn § 90 beachtet
ist; sonst ordnet der Satz nichts an (`offen`). `none`: Das Fehlen steht nicht fest. -/
def interesseMangelUnwirksam (h : Haftung) (paragraf90Beachtet : Bool) (stichtag : Datum) : Option Wertung :=
  if h.besonderesInteresse = .nein then seit ⟨2019, 12, 3⟩ stichtag (if paragraf90Beachtet then .nein else .offen)
  else none

/-- Fehlt das besondere Interesse, ist das Geschäft ausgeschlossen, aber (bei beachtetem § 90) nicht zivilrechtlich unwirksam. -/
theorem interesse_fehlt_vertrag_bleibt (h : Haftung) (s : Datum) (hi : h.besonderesInteresse = .nein)
    (hs : Datum.le ⟨2019, 12, 3⟩ s = true) :
    haftungAusgeschlossen h s = some .ja ∧ interesseMangelUnwirksam h true s = some .nein := by
  unfold haftungAusgeschlossen interesseMangelUnwirksam seit
  rw [ite_eq_left hs, hi]
  refine ⟨?_, by simp [ite_eq_left hs]⟩
  generalize h.schuldendienstGesichert = x
  generalize (match h.art with | .darlehen => Wertung.nein | .haftung => _ | .schuldOderWechsel => _) = y
  cases x <;> cases y <;> rfl

/-- Muster. -/
def musterHaftung : Haftung := ⟨.haftung, .ja, .ja, true, true⟩

/-- Beispiel: `interesse_fehlt_vertrag_bleibt`. -/
example : haftungAusgeschlossen { musterHaftung with besonderesInteresse := .nein } ⟨2027, 1, 1⟩ = some .ja ∧
    interesseMangelUnwirksam { musterHaftung with besonderesInteresse := .nein } true ⟨2027, 1, 1⟩ = some .nein :=
  interesse_fehlt_vertrag_bleibt _ _ rfl (by decide)

/-- Beispiel. -/
example : haftungAusgeschlossen musterHaftung ⟨2027, 1, 1⟩ = some .nein ∧
    haftungAusgeschlossen { musterHaftung with befristet := false } ⟨2027, 1, 1⟩ = some .ja ∧
    haftungAusgeschlossen { musterHaftung with betragBestimmt := false } ⟨2027, 1, 1⟩ = some .ja ∧
    haftungAusgeschlossen { musterHaftung with art := .darlehen, befristet := false } ⟨2027, 1, 1⟩ = some .nein ∧
    haftungAusgeschlossen { musterHaftung with art := .schuldOderWechsel, befristet := false } ⟨2027, 1, 1⟩ = some .offen ∧
    haftungAusgeschlossen { musterHaftung with art := .schuldOderWechsel } ⟨2027, 1, 1⟩ = some .nein ∧
    haftungAusgeschlossen { musterHaftung with schuldendienstGesichert := .offen } ⟨2027, 1, 1⟩ = some .offen ∧
    haftungAusgeschlossen musterHaftung ⟨2019, 12, 2⟩ = none ∧
    interesseMangelUnwirksam musterHaftung true ⟨2027, 1, 1⟩ = none ∧
    interesseMangelUnwirksam { musterHaftung with besonderesInteresse := .nein } false ⟨2027, 1, 1⟩ = some .offen := by
  decide +kernel

end AustrianLawLean.StmkGO.Haushaltsfuehrung

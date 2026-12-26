import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.ArbVG.Betriebsrat
import AustrianLawLean.ArbVG.Kollektivvertragsfaehigkeit4

/-!
# Rechte der Belegschaft, Grundsätze der Organe, Versammlung und Gruppen (§§ 37 bis 39, 41, 42 ArbVG)

Fassung: RIS, geltende Fassung am 26. Dezember 2026, CC BY 4.0, Arbeitsverfassungsgesetz (ArbVG), Gesetzesnummer `10008329`: § 37 (`NOR12097005`), § 38 (`NOR12097006`), § 39 (`NOR12097007`), § 41 (`NOR12097009`), § 42 (`NOR12097010`).

Zitate (wörtlich aus dem RIS, CC BY 4.0):
* **§ 37 ArbVG:**
  * § 37 Abs 1: „Die Arbeitnehmer dürfen in der Ausübung ihrer betriebsverfassungsrechtlichen Befugnisse nicht beschränkt und aus diesem Grunde nicht benachteiligt werden.“
  * § 37 Abs 2: „Die Arbeitnehmer können Anfragen, Wünsche, Beschwerden, Anzeigen oder Anregungen beim Betriebsrat, bei jedem seiner Mitglieder und beim Betriebsinhaber vorbringen.“
  * § 37 Abs 3: „Die sich aus dem Arbeitsverhältnis ergebenden Informations-, Interventions-, Überwachungs-, Anhörungs- und Beratungsrechte des einzelnen Arbeitnehmers gegenüber dem Betriebsinhaber und die entsprechenden Pflichten des Betriebsinhabers werden durch den II. Teil dieses Bundesgesetzes nicht berührt.“
* **§ 38 ArbVG:**
  * § 38: „Die Organe der Arbeitnehmerschaft des Betriebes haben die Aufgabe, die wirtschaftlichen, sozialen, gesundheitlichen und kulturellen Interessen der Arbeitnehmer im Betrieb wahrzunehmen und zu fördern.“
* **§ 39 ArbVG:**
  * § 39 Abs 1: „Ziel der Bestimmungen über die Betriebsverfassung und deren Anwendung ist die Herbeiführung eines Interessenausgleiches zum Wohl der Arbeitnehmer und des Betriebes.“
  * § 39 Abs 2: „Die Organe der Arbeitnehmerschaft des Betriebes sollen bei Verwirklichung ihrer Interessenvertretungsaufgabe im Einvernehmen mit den zuständigen kollektivvertragsfähigen Körperschaften der Arbeitnehmer vorgehen.“
  * § 39 Abs 3 Satz 1: „Die Organe der Arbeitnehmerschaft haben ihre Tätigkeit tunlichst ohne Störung des Betriebes zu vollziehen.“
  * § 39 Abs 3 Satz 2: „Sie sind nicht befugt, in die Führung und den Gang des Betriebes durch selbständige Anordnungen einzugreifen.“
  * § 39 Abs 4 Satz 1: „Die Organe der Arbeitnehmerschaft können zu ihrer Beratung in allen Angelegenheiten die zuständige freiwillige Berufsvereinigung oder gesetzliche Interessenvertretung der Arbeitnehmer beiziehen.“
  * § 39 Abs 4 Satz 2: „Den Vertretern der zuständigen freiwilligen Berufsvereinigung und der gesetzlichen Interessenvertretung der Arbeitnehmer ist in diesen Fällen, oder soweit dies zur Ausübung der ihnen durch dieses Bundesgesetz eingeräumten Befugnisse sonst erforderlich ist, nach Unterrichtung des Betriebsinhabers oder seines Vertreters Zugang zum Betrieb zu gewähren. Abs. 3 und § 115 Abs. 4 sind sinngemäß anzuwenden.“
  * § 39 Abs 5: „Die den zuständigen freiwilligen Berufsvereinigungen der Arbeitgeber und der Arbeitnehmer eingeräumten Befugnisse kommen nur jenen freiwilligen Berufsvereinigungen zu, denen gemäß § 5 Kollektivvertragsfähigkeit zuerkannt wurde.“
* **§ 41 ArbVG:**
  * § 41 Abs 1: „Die Betriebs(Betriebshaupt)versammlung besteht aus der Gesamtheit der Arbeitnehmer des Betriebes.“
  * § 41 Abs 2: „Die Gruppenversammlung der Arbeiter besteht aus den Arbeitnehmern, die der Gruppe der Arbeiter, die Gruppenversammlung der Angestellten besteht aus den Arbeitnehmern, die der Gruppe der Angestellten angehören.“
  * § 41 Abs 3 Satz 1: „Für die Gruppenzugehörigkeit ist die auf Gesetz beruhende arbeitsvertragliche Stellung der Arbeitnehmer maßgebend.“
  * § 41 Abs 3 Satz 2: „Zur Gruppe der Angestellten gehören ferner Arbeitnehmer, die mit dem Arbeitgeber die Anwendung des Angestelltengesetzes sowie des Angestelltenkollektivvertrages, der auf den Betrieb Anwendung findet, zuzüglich einer Einstufung in die Gehaltsordnung dieses Kollektivvertrages unwiderruflich vereinbart haben.“
  * § 41 Abs 3 Satz 3: „Lehrlinge, die zu Angestelltentätigkeiten ausgebildet werden, zählen zur Gruppe der Angestellten, die übrigen Lehrlinge zur Gruppe der Arbeiter.“
  * § 41 Abs 4: „Betriebsratsmitglieder gelten als Angehörige jener Arbeitnehmergruppe, die sie gewählt hat.“
* **§ 42 ArbVG:**
  * § 42 Abs 1 Satz 1: „Der Betriebs(Gruppen)versammlung obliegt:“
  * § 42 Abs 1 Z 1: „Behandlung von Berichten des Betriebsrates und der Rechnungsprüfer;“
  * § 42 Abs 1 Z 2: „Wahl des Wahlvorstandes für die Betriebsratswahl;“
  * § 42 Abs 1 Z 3: „Beschlußfassung über die Einhebung und die Höhe einer Betriebsratsumlage sowie über die Art und Weise der Auflösung des Betriebsratsfonds;“
  * § 42 Abs 1 Z 4: „Beschlußfassung über die Enthebung des Betriebsrates;“
  * § 42 Abs 1 Z 5: „Beschlußfassung über die Enthebung des Wahlvorstandes für die Betriebsratswahl;“
  * § 42 Abs 1 Z 6: „Wahl der Rechnungsprüfer;“
  * § 42 Abs 1 Z 7: „Beschlußfassung über die Enthebung der Rechnungsprüfer;“
  * § 42 Abs 1 Z 8: „Beschlußfassung über eine Fortsetzung der Funktion des Betriebsrates nach Wiederaufnahme des Betriebes.“
  * § 42 Abs 2: „Der Gruppenversammlung obliegt überdies die Enthebung eines Betriebsratsmitgliedes gemäß § 64 Abs. 1 Z 4 sowie die Beschlußfassung über die Errichtung eines gemeinsamen Betriebsrates gemäß § 40 Abs. 3.“
  * § 42 Abs 3: „Der Betriebshauptversammlung obliegt die Behandlung von Berichten des Betriebsausschusses.“

## Rechtsprechung

Abgefragt am 26. Dezember 2026, Justiz (OGH und andere ordentliche Gerichte), erste 10 Treffer je Paragraph; VwGH und VfGH nicht abgefragt. Entscheidungen des Bundeseinigungsamts nicht abgefragt. § 37: 8 Treffer, § 38: 5, § 39: 8, § 41: 6, § 42: 6.
* **OGH RS0051049** (ECLI:AT:OGH0002:1983:RS0051049): »§ 37 Abs 1 ArbVG enthält ein Beschränkungsverbot und ein Benachteiligungsverbot.« Zwei Verbote in Abs 1.
* **OGH RS0051020** (ECLI:AT:OGH0002:1983:RS0051020): »Für den Tatbestand der Benachteiligung ist objektiv die Zufügung eines Nachteils dem Arbeitnehmer gegenüber und subjektiv auf der Seite des Betriebsinhabers das Motiv erforderlich« Objektiver Nachteil und Motiv.
* **OGH RS0051042** (ECLI:AT:OGH0002:1983:RS0051042): »Für das subjektive Erfordernis eines Verstoßes des Betriebsinhabers gegen das Benachteiligungsverbot des § 37 Abs 1 ArbVG genügt es aber, daß der Betriebsinhaber den Nachteil wegen einer tatsächlichen oder vermeintlichen Ausübung einer betriebsverfassungsrechtlichen Befugnis durch den Arbeitnehmer diesem zufügt.« Auch die vermeintliche Ausübung zählt; im Modell Teil des Motivs.
* **OGH RS0051036** (ECLI:AT:OGH0002:1983:RS0051036): »Die Rechtsfolge einer solchen Benachteiligung ist grundsätzlich die Nichtigkeit der betreffenden Maßnahme des Betriebsinhabers (§ 879 ABGB)« Rechtsfolge Nichtigkeit; nicht eigens gerechnet.
* **OGH RS0051057** (ECLI:AT:OGH0002:1986:RS0051057): »Auch für Rechnungsprüfer gilt das Beschränkungsverbot und Benachteiligungsverbot des § 37 Abs 1 ArbVG;« Verbote gelten auch für Rechnungsprüfer.
* **OGH RS0118344** (ECLI:AT:OGH0002:2003:RS0118344): »Im Rahmen der gesetzlichen Betriebsverfassung besteht ein besonderes Kampfverbot in Gestalt einer gesetzlichen betriebsverfassungsrechtlichen Friedenspflicht. Diese wird aus dem Gebot des § 39 ArbVG abgeleitet, zum Wohl der Arbeitnehmer und des Betriebes einen Interessenausgleich herbeizuführen.« Friedenspflicht; Kampfmittel nicht modelliert.
* **OGH RS0051061** (ECLI:AT:OGH0002:1989:RS0051061): »Materieller Träger der betriebsverfassungsrechtlichen Befugnisse sind nicht die Belegschaftsorgane oder die einzelnen Arbeitnehmer, sondern nach herrschender Auffassung die Belegschaft als Ganzes.« Träger der Befugnisse ist die Belegschaft als Ganzes.
* **OGH RS0135357** (ECLI:AT:OGH0002:2025:RS0135357): »Dem Arbeitsverfassungsrecht ist ein Arbeitnehmertypus fremd, der weder der Gruppe der Arbeiter noch der der Angestellten zuzurechnen wäre.« Keine dritte Gruppe; „gruppe“ hat nur zwei Werte.
* **OGH RS0106297** (ECLI:AT:OGH0002:1996:RS0106297): »Durch diese Regelung soll klargestellt werden, daß Angestellte kraft Vereinbarung nur dann auch als Angestellte im Sinne der Betriebsverfassung gelten, wenn ihnen unabdingbar alle jene Rechte verliehen werden, die den Personen, deren Angestellteneigenschaft auf ihrer Tätigkeit beruht, zustehen. Werden die Angestelltenrechte nur unter Widerrufsvorbehalt gewährt, trete eine Änderung der Gruppenzugehörigkeit nach der Betriebsverfassung nicht ein. Durch diese Einschränkung sollen Manipulationen ausgeschlossen werden und nur auf Dauer angelegte Änderungen in der Rechtsstellung der Arbeitnehmer betriebsverfassungsrechtliche Relevanz erhalten.« Angestellte kraft Vereinbarung nur bei unwiderruflichen Rechten.
* **OGH RS0106296** (ECLI:AT:OGH0002:1996:RS0106296): »Mit einem Angestellten ex contractu kann die Einstufung in die Gehaltsordnung des Angestelltenkollektivvertrages auch schlüssig vereinbart werden.« Die Einstufung kann auch schlüssig vereinbart werden.
* **OGH RS0027884** (ECLI:AT:OGH0002:1979:RS0027884): »Ein nur auf Vertrag beruhender Angestelltenstatus kann durch nachträgliche Vereinbarung wieder geändert und die dem Gesetz entsprechende Qualifikation als Arbeiter wieder hergestellt werden.« Ein vertraglicher Angestelltenstatus kann wieder geändert werden.
* **OGH RS0116938** (ECLI:AT:OGH0002:2002:RS0116938): »Nach §42 Abs1 Z1 ArbVG hat die Betriebsversammlung über den Bericht des Betriebsrates und des Rechnungsprüfers zu befinden. Eine "Entlastung" ist nicht vorgesehen.« Keine Entlastung.
* **OGH RS0119229** (ECLI:AT:OGH0002:2004:RS0119229): »Die in der Betriebsversammlung sich konstituierende Belegschaft kann dem Betriebsrat keine verbindlichen Anordnungen geben. Weisungen einzelner Mitarbeiter an den Betriebsrat sind rechtsunwirksam.« Keine Weisungen an den Betriebsrat; nicht modelliert.
* **OGH RS0107225** (ECLI:AT:OGH0002:1997:RS0107225): »Bei der Beschlußfassung über die Errichtung eines gemeinsamen Betriebsrates müssen bei Abhaltung von Teilversammlungen die Anwesenheitserfordernisse und Mehrheitserfordernisse des § 49 ArbVG nicht in jeder Teilversammlung gesondert gegeben sein. Sie haben vielmehr insgesamt für alle Teilversammlungen vorzuliegen.« Anwesenheit und Mehrheit über alle Teilversammlungen; nicht modelliert.

## Spannungen


## Befunde

* **Behindern und benachteiligen (`arbvg_benachteiligung`):** Wer Arbeitnehmer in ihren Befugnissen beschränkt, verstößt schon damit; ein Nachteil zählt erst, wenn er wegen der Ausübung zugefügt wird.
* **Gruppen (`arbvg_gruppe_vereinbart`, `arbvg_gruppe_lehrling_mitglied`):** Vereinbartes Angestelltenrecht zählt nur unwiderruflich; Betriebsratsmitglieder folgen der wählenden Gruppe.
* **Befugnisse (`arbvg_befugnisse_nur_mit_zuerkennung`):** Von den freiwilligen Vereinigungen haben sie nur jene mit zuerkannter Kollektivvertragsfähigkeit, auch beim Zutritt und bei Klagen.
* **Versammlung (`arbvg_versammlung_aufgaben`):** Jede Versammlung hat ihre eigene Liste; eine Entlastung des Betriebsrats gibt es nicht.

**Annahmen:** Nachteil und Motiv sind Wertungen. Die Gruppe der Person ist Sachverhalt. Die Liste des § 42 ist als „obliegt“ gelesen; über weitere Befugnisse sagt sie nichts.

## Nicht modelliert

* @nicht-modelliert p37/abs3/satz1: Klarstellung, dass Individualrechte aus dem Arbeitsverhältnis unberührt bleiben.
* @nicht-modelliert p37/abs3/satz2: Fortsetzung des Satzes 1 (Zerlegung an „II.“).
* @nicht-modelliert p38/t1: Aufgabennorm ohne Tatbestand und Rechtsfolge.
* @nicht-modelliert p39/abs1: Zielbestimmung.
* @nicht-modelliert p39/abs2: „sollen“ ohne Rechtsfolge.
* @nicht-modelliert p39/abs3/satz1: „tunlichst ohne Störung“ ohne Rechtsfolge.
* @nicht-modelliert p39/abs4/satz1: Befugnis zur Beiziehung ohne Voraussetzung.
* @nicht-modelliert p41/abs1: Begriffsbestimmung der Versammlung (alle Arbeitnehmer des Betriebes).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 37 bis 39, 41, 42 ArbVG, OGH RS0051020, RS0135357, RS0116938 | `arbvg_benachteiligung`, `arbvg_gruppe_vereinbart`, `arbvg_befugnisse_nur_mit_zuerkennung`, `arbvg_versammlung_aufgaben`

namespace AustrianLawLean.ArbVG.Belegschaft37

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.ArbVG.Betriebsrat (BrGruppe)

/-! ## Rechte des Einzelnen (§ 37) -/

/-- **Verstoß gegen § 37 Abs 1:** Arbeitnehmer dürfen in der Ausübung ihrer betriebsverfassungsrechtlichen Befugnisse nicht **beschränkt** und aus diesem Grunde nicht
**benachteiligt** werden (zwei Verbote, RS0051049). Beschränkt wird durch die Handlung selbst; die Benachteiligung braucht objektiv einen Nachteil und subjektiv das
Motiv (RS0051020). Die Maßnahme ist dann grundsätzlich nichtig (RS0051036).
@key p37/abs1 -/
def verstossPara37 (beschraenkung nachteil wegenBefugnisausuebung : Wertung) : Wertung := oder beschraenkung (und nachteil wegenBefugnisausuebung)

/-- Wohin man sich wenden kann. -/
inductive Adressat where
  | betriebsrat
  | betriebsratsMitglied
  | betriebsinhaber
  | sonstige
  deriving DecidableEq, Repr

/-- **Anfragen, Wünsche, Beschwerden (§ 37 Abs 2):** bei den drei genannten Stellen; über andere sagt Abs 2 nichts (`offen`).
@key p37/abs2 -/
def vorbringenMoeglich : Adressat → Wertung
  | .sonstige => offen
  | _ => ja

/-! ## Organe und ihre Grenzen (§ 39) -/

/-- **Keine eigenen Anordnungen (§ 39 Abs 3 Satz 2):** Zu Eingriffen in die Führung und den Gang des Betriebes durch selbständige Anordnungen sind die Organe
nicht befugt. Über andere Handlungen sagt der Satz nichts (`offen`).
@key p39/abs3/satz2 -/
def organDarf (selbststaendigeAnordnung : Bool) : Wertung := if selbststaendigeAnordnung then nein else offen

/-- Wer Zutritt verlangt. -/
inductive Vertretung where
  /-- Zuständige freiwillige Berufsvereinigung mit ihrem Stand nach § 5. -/
  | freiwillig (status : AustrianLawLean.ArbVG.Kollektivvertragsfaehigkeit4.Status)
  /-- Gesetzliche Interessenvertretung der Arbeitnehmer. -/
  | gesetzlich

/-- **Befugnisse der freiwilligen Vereinigungen (§ 39 Abs 5):** nur jenen mit zuerkannter Kollektivvertragsfähigkeit (§ 5,
`ArbVG.Kollektivvertragsfaehigkeit4.status`).
@key p39/abs5 -/
def befugnisseFreiwilliger (status : AustrianLawLean.ArbVG.Kollektivvertragsfaehigkeit4.Status) : Bool :=
  status = .faehig

/-- Stehen die Befugnisse dieser Vertretung zu? Die gesetzliche immer, die freiwillige nach § 39 Abs 5. -/
def vertretungBefugt : Vertretung → Bool
  | .freiwillig s => befugnisseFreiwilliger s
  | .gesetzlich => true

/-- **Zutritt (§ 39 Abs 4 Satz 2 und Abs 5):** Den Vertretern der befugten Berufsvereinigung und der gesetzlichen Vertretung ist nach Unterrichtung des Betriebsinhabers
Zutritt zu gewähren, wenn sie beigezogen wurden oder es zur Ausübung ihrer Befugnisse sonst erforderlich ist. Abs 3 (keine Störung) und § 115 Abs 4 gelten sinngemäß.
@key p39/abs4/satz2 -/
def zutrittZuGewaehren (vertretung : Vertretung) (beigezogen : Bool) (sonstErforderlich : Wertung) (unterrichtet : Bool) : Wertung :=
  und (ofBool (vertretungBefugt vertretung && unterrichtet)) (oder (ofBool beigezogen) sonstErforderlich)

/-! ## Versammlung und Gruppenzugehörigkeit (§§ 41, 42) -/

/-- Umstände der Gruppenzugehörigkeit. -/
structure Einordnung where
  /-- Gesetzliche arbeitsvertragliche Stellung: Angestellter. -/
  gesetzlichAngestellt : Bool
  /-- AngG, Angestellten-Kollektivvertrag des Betriebs und Einstufung in dessen Gehaltsordnung vereinbart. -/
  angestelltenrechtVereinbart : Bool
  /-- Diese Vereinbarung unwiderruflich (RS0106297). -/
  unwiderruflich : Bool
  /-- Lehrling. -/
  lehrling : Bool
  /-- Lehrling, der zu Angestelltentätigkeiten ausgebildet wird. -/
  angestelltenAusbildung : Bool
  /-- Gruppe, die ein Betriebsratsmitglied gewählt hat, falls die Person Betriebsratsmitglied ist. -/
  gewaehltVon : Option BrGruppe

/-- **Gruppe (§ 41 Abs 3 und 4):** Ein Betriebsratsmitglied gehört zur Gruppe, die es gewählt hat; Lehrlinge nach der Art der Ausbildung; sonst die gesetzliche Stellung
oder die unwiderrufliche Vereinbarung. Eine dritte Gruppe gibt es nicht (RS0135357).
@key p41/abs2
@key p41/abs3/satz1
@key p41/abs3/satz2
@key p41/abs3/satz3
@key p41/abs4 -/
def gruppe (e : Einordnung) : BrGruppe :=
  match e.gewaehltVon with
  | some g => g
  | none =>
    if e.lehrling then (if e.angestelltenAusbildung then .angestellter else .arbeiter)
    else if e.gesetzlichAngestellt || (e.angestelltenrechtVereinbart && e.unwiderruflich) then .angestellter
    else .arbeiter

/-- Art der Versammlung. -/
inductive Versammlung where
  | betriebs
  | gruppen
  | betriebshaupt
  deriving DecidableEq, Repr

/-- Aufgaben des § 42. -/
inductive Aufgabe where
  | berichte | wahlvorstandWahl | umlage | enthebungBetriebsrat | enthebungWahlvorstand | rechnungsprueferWahl | rechnungsprueferEnthebung
  | fortsetzungNachWiederaufnahme
  /-- Enthebung eines Betriebsratsmitglieds (§ 64 Abs 1 Z 4). -/
  | enthebungMitglied
  /-- Gemeinsamer Betriebsrat (§ 40 Abs 3). -/
  | gemeinsamerBetriebsrat
  /-- Berichte des Betriebsausschusses. -/
  | berichteBetriebsausschuss
  deriving DecidableEq, Repr

/-- **Obliegenheiten (§ 42):** Betriebs(Gruppen)versammlung Z 1 bis 8, die Gruppenversammlung zusätzlich zwei, die Betriebshauptversammlung die Berichte des
Betriebsausschusses. Eine Entlastung ist nicht vorgesehen (RS0116938).
@key p42/abs1/satz1
@key p42/abs1/z1
@key p42/abs1/z2
@key p42/abs1/z3
@key p42/abs1/z4
@key p42/abs1/z5
@key p42/abs1/z6
@key p42/abs1/z7
@key p42/abs1/z8
@key p42/abs2
@key p42/abs3 -/
def obliegt : Versammlung → Aufgabe → Bool
  | .betriebshaupt, a => a = .berichteBetriebsausschuss
  | .gruppen, a => a ≠ .berichteBetriebsausschuss
  | .betriebs, a => a ≠ .berichteBetriebsausschuss && a ≠ .enthebungMitglied && a ≠ .gemeinsamerBetriebsrat

/-! ## Sätze -/

/-- **Satz (zwei Verbote):** Eine Beschränkung genügt ohne Nachteil und Motiv; ein Nachteil ohne dieses Motiv und ohne Beschränkung nicht; offenes Motiv bleibt offen. -/
theorem arbvg_benachteiligung :
    verstossPara37 ja nein nein = ja ∧ verstossPara37 nein ja ja = ja ∧ verstossPara37 nein nein ja = nein ∧ verstossPara37 nein ja nein = nein ∧
    verstossPara37 nein ja offen = offen := by decide

/-- **Satz (Adressaten):** Betriebsrat, jedes Mitglied und der Betriebsinhaber. -/
theorem arbvg_vorbringen :
    vorbringenMoeglich .betriebsrat = ja ∧ vorbringenMoeglich .betriebsratsMitglied = ja ∧ vorbringenMoeglich .betriebsinhaber = ja ∧
    vorbringenMoeglich .sonstige = offen := by decide

/-- **Satz (Anordnungen und Zutritt):** Keine selbständigen Anordnungen; Zutritt nur nach Unterrichtung und bei Beiziehung oder Erforderlichkeit, für die freiwillige
Vereinigung nur mit zuerkannter Fähigkeit. -/
theorem arbvg_organe_grenzen :
    organDarf true = nein ∧ organDarf false = offen ∧ zutrittZuGewaehren .gesetzlich true nein true = ja ∧ zutrittZuGewaehren .gesetzlich true ja false = nein ∧
    zutrittZuGewaehren .gesetzlich false nein true = nein ∧ zutrittZuGewaehren .gesetzlich false offen true = offen ∧
    zutrittZuGewaehren (.freiwillig .faehig) true nein true = ja ∧ zutrittZuGewaehren (.freiwillig .zuerkennungOffen) true ja true = nein := by decide

/-- **Satz (freiwillige Vereinigungen):** Befugnisse nur mit zuerkannter Fähigkeit. -/
theorem arbvg_befugnisse_nur_mit_zuerkennung :
    befugnisseFreiwilliger .faehig = true ∧ befugnisseFreiwilliger .zuerkennungOffen = false ∧ befugnisseFreiwilliger .nichtFaehig = false ∧
    befugnisseFreiwilliger .offen = false := by decide

/-- **Satz (Vereinbarung nur unwiderruflich):** Ein widerrufliches Angestelltenrecht lässt die Person Arbeiter. -/
theorem arbvg_gruppe_vereinbart :
    gruppe ⟨false, true, true, false, false, none⟩ = .angestellter ∧ gruppe ⟨false, true, false, false, false, none⟩ = .arbeiter ∧
    gruppe ⟨false, false, true, false, false, none⟩ = .arbeiter ∧ gruppe ⟨true, false, false, false, false, none⟩ = .angestellter := by decide

/-- **Satz (Lehrlinge und Mitglieder):** Lehrlinge nach der Ausbildung; Betriebsratsmitglieder nach der wählenden Gruppe, auch gegen die eigene Stellung. -/
theorem arbvg_gruppe_lehrling_mitglied :
    gruppe ⟨false, false, false, true, true, none⟩ = .angestellter ∧ gruppe ⟨true, false, false, true, false, none⟩ = .arbeiter ∧
    gruppe ⟨true, false, false, false, false, some .arbeiter⟩ = .arbeiter ∧ gruppe ⟨false, false, false, false, false, some .angestellter⟩ = .angestellter := by
  decide

/-- **Satz (Zuständigkeiten):** Die Gruppenversammlung darf ein Mitglied entheben, die Betriebsversammlung nicht; die Hauptversammlung nimmt nur Berichte des
Betriebsausschusses. -/
theorem arbvg_versammlung_aufgaben :
    obliegt .gruppen .enthebungMitglied = true ∧ obliegt .betriebs .enthebungMitglied = false ∧ obliegt .betriebs .enthebungBetriebsrat = true ∧
    obliegt .betriebshaupt .berichteBetriebsausschuss = true ∧ obliegt .betriebshaupt .umlage = false ∧ obliegt .betriebs .berichteBetriebsausschuss = false ∧
    obliegt .gruppen .berichteBetriebsausschuss = false ∧ obliegt .betriebs .gemeinsamerBetriebsrat = false := by
  decide

end AustrianLawLean.ArbVG.Belegschaft37

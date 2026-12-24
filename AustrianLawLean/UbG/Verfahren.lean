import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.UbG.Geltung
import AustrianLawLean.UbG.Voraussetzungen

/-!
# Verständigung des Gerichts, Gegenstand und mündliche Verhandlung (§§ 17, 18, 22 bis 25, 31 UbG)

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, UbG (Gesetzesnummer `10002936`): § 17 (`NOR40116639`),
§ 18 (`NOR40245855`), § 22 (`NOR40245858`), § 23 (`NOR40245859`), § 24 (`NOR40245860`), § 25 (`NOR40254147`), § 31 (`NOR40254149`).

Zitate:
* **§ 17 UbG:**
  * § 17 Satz 1: „Wird eine Person ohne Verlangen in eine psychiatrische Abteilung aufgenommen (§§ 10 und 11), so hat der Abteilungsleiter hievon unverzüglich das Gericht zu verständigen.“
  * § 17 Satz 2: „Der Verständigung ist eine maschinschriftliche Ausfertigung des ärztlichen Zeugnisses (§ 10 Abs. 1) anzuschließen.“
  * § 17 Satz 3: „Ein gemäß § 10 Abs. 3 erstelltes zweites ärztliches Zeugnis ist dem Gericht unverzüglich in maschinschriftlicher Ausfertigung zu übermitteln.“
* **§ 18 UbG:**
  * § 18: „Über die Zulässigkeit der Unterbringung des Patienten in den Fällen der §§ 10 und 11 hat das Gericht nach Prüfung der Voraussetzungen der Unterbringung zu entscheiden.“
* **§ 22 UbG:**
  * § 22 Abs 1 Satz 1: „Zur Vorbereitung der mündlichen Verhandlung hat das Gericht einen oder mehrere, auf Verlangen des Patienten oder seines Vertreters aber jedenfalls einen zweiten Sachverständigen (§ 19 Abs. 3) zu bestellen.“
  * § 22 Abs 1 Satz 2: „Der Sachverständige hat den Patienten unverzüglich zu untersuchen, die Krankengeschichte einzusehen und ein schriftliches Gutachten über das Vorliegen der Voraussetzungen der Unterbringung zu erstatten.“
  * § 22 Abs 1 Satz 3: „Das Gutachten ist für den Patienten möglichst verständlich zu begründen.“
  * § 22 Abs 2: „Das Gericht hat die Ladung zur mündlichen Verhandlung sowie den Beschluss auf Bestellung des Sachverständigen dem Patienten, dessen Vertreter, dem Sachverständigen und dem Abteilungsleiter sowie – auf Verlangen des Patienten – dessen Vertrauensperson zuzustellen.“
  * § 22 Abs 3: „Der Sachverständige hat sein Gutachten dem Gericht, dem Patienten, dessen Vertreter und dem Abteilungsleiter sowie – auf Verlangen des Patienten – dessen Vertrauensperson rechtzeitig vor der mündlichen Verhandlung zu übermitteln.“
* **§ 23 UbG:**
  * § 23 Abs 1 Satz 1: „Erforderlichenfalls hat das Gericht weitere Ermittlungen über das Vorliegen der Voraussetzungen der Unterbringung durchzuführen.“
  * § 23 Abs 1 Satz 2: „Es kann auch dem Patienten nahestehende Personen sowie sonstige Personen und Stellen, die dessen medizinische Behandlung oder Betreuung außerhalb der psychiatrischen Abteilung bisher übernommen haben oder zukünftig übernehmen könnten, hören oder deren schriftliche Äußerungen einholen.“
  * § 23 Abs 2: „Auf Ersuchen des Gerichtes haben auch die Sicherheitsbehörden einzelne Ermittlungen über das Vorliegen der Voraussetzungen der Unterbringung durchzuführen.“
* **§ 24 UbG:**
  * § 24 Satz 1: „Der Abteilungsleiter hat vor Beginn der mündlichen Verhandlung dem Gericht die Krankengeschichte zugänglich zu machen und dafür zu sorgen, dass der Patient an der mündlichen Verhandlung teilnehmen kann.“
  * § 24 Satz 2: „Dabei ist auch darauf zu achten, dass andere Patienten die Verhandlung tunlichst nicht wahrnehmen können.“
* **§ 25 UbG:**
  * § 25 Abs 1 Satz 1: „Die mündliche Verhandlung ist nicht öffentlich.“
  * § 25 Abs 1 Satz 2: „Auf Verlangen des Patienten oder seines Vertreters ist die Öffentlichkeit jedenfalls herzustellen.“
  * § 25 Abs 1 Satz 3: „§ 140 Abs. 2 und 3 AußStrG ist anzuwenden.“
  * § 25 Abs 2 Satz 1: „Das Gericht hat auch erschienene Auskunftspersonen zu vernehmen.“
  * § 25 Abs 2 Satz 2: „Dem Patienten, seinem Vertreter sowie dem Abteilungsleiter ist Gelegenheit zu geben, zu den für die Entscheidung wesentlichen Umständen Stellung zu nehmen sowie Fragen an die Auskunftspersonen und an den Sachverständigen zu stellen.“
  * § 25 Abs 3 Satz 1: „Das Gericht kann die mündliche Verhandlung unter Verwendung geeigneter technischer Kommunikationsmittel zur Wort- und Bildübertragung durchführen, auf diese Weise Beweise in der mündlichen Verhandlung oder außerhalb dieser aufnehmen und sonst der Verhandlung beizuziehende Personen teilnehmen lassen, wenn die Gesundheit einer am Verfahren beteiligten Person durch ihre persönliche Teilnahme aufgrund einer allgemein vorherrschenden Krisensituation ernstlich gefährdet wäre und die Gefährdung nicht anders abgewendet werden kann.“
  * § 25 Abs 3 Satz 2: „§ 18 Abs. 2 AußStrG ist nicht anzuwenden.“
* **§ 31 UbG:**
  * § 31 Abs 1: „Vor Ablauf der festgesetzten Fristen ist über die Zulässigkeit der Unterbringung zu entscheiden, wenn der Patient oder sein Vertreter dies beantragt oder das Gericht begründete Bedenken gegen das weitere Vorliegen der Voraussetzungen der Unterbringung hegt.“
  * § 31 Abs 2: „Die §§ 22 bis 29 sind sinngemäß anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026, Justiz (OGH): § 17: 2 Treffer, § 18: 3, § 22: 5, § 23: 2, § 24: 1, § 25: 2, § 31: 0; VwGH: § 18: 10 Treffer
(nicht gelesen), §§ 22 und 25: 0; VfGH zu §§ 18, 22, 25: 0. Die Sätze sind zur alten Fassung.
* **RS0130609** (`ECLI:AT:OGH0002:2015:RS0130609`, 7Ob197/15v; 7Ob114/17s; 2017-09-27): »Das Erfordernis der unverzüglichen Verständigung des Gerichts gemäß § 17 UbG ist eine selbstständige formelle Voraussetzung. Die Einhaltung dieses Gebots kann nicht allein deshalb entfallen, weil im Einzelfall dennoch den Fristanforderungen des § 19 Abs 1 Satz 1 UbG und/oder jenen des Art 6 Abs 1 PersFrG entsprochen werden konnte oder - im Fall einer früheren Entlassung des Kranken - entsprochen hätte werden können. Eine unverzügliche Verständigung des Gerichts iSd § 17 UbG liegt im Regelfall nur dann vor, wenn diese ohne unnötigen Aufschub erfolgt, wobei diesem Erfordernis schon Verzögerungen von wenigen Stunden nicht gerecht werden können.«
* **RS0112039** (`ECLI:AT:OGH0002:1999:RS0112039`, 6Ob96/99g; 1999-05-20): »Bestand für die Patientenanwältin im erstinstanzlichen Verfahren mangels Ladung zur mündlichen Verhandlung kein Anlaß, sofort und noch vor der Beschlußfassung über die Zulässigkeit der Anhaltung die Bestellung eines weiteren Sachverständigen zu verlangen, hat das Rekursgericht, das selbst eine mündliche Verhandlung iSd § 22 UBG zur Prüfung der Voraussetzungen der Unterbringung nach § 3 UBG durchführt, auf Antrag der Patientenanwältin einen weiteren Sachverständigen beizuziehen. Durch die Unterlassung der Bestellung eines zweiten Sachverständigen ist das Rekursverfahren selbst mangelhaft geblieben.«
* **RS0075967** (`ECLI:AT:OGH0002:1991:RS0075967`, 7Ob571/91; 1991-07-25): »Eine nicht rechtzeitige Übermittlung des Gutachtens kann nur dann einen Verfahrensmangel begründen, wenn dadurch eine erschöpfende und gründliche Beurteilung der Außerstreitsache verhindert wird.«
* **RS0075972** (`ECLI:AT:OGH0002:1991:RS0075972`, 7Ob571/91; 1991-07-25): »Da das Gesetz im Unterbringungsverfahren grundsätzlich die Öffentlichkeit normiert hat, wird auch die übliche Beeinträchtigung des Ansehens einer Person, die mit einem solchen Verfahren verbunden ist, in Kauf genommen werden müssen. Die Art und der Grad der Krankheit und die besonderen Umstände des Falles können jedoch geeignet sein, das Ansehen des Betroffenen in den Augen der Mitmenschen in besonderem Ausmaß herabzusetzen oder sein Recht auf Schutz seiner Intimsphäre zu verletzen. Dann fordert das Interesse des Betroffenen den Ausschluß der Öffentlichkeit.« — zur alten Fassung; die geltende Fassung sagt das Gegenteil, siehe Spannungen.

## Spannungen

### Öffentlichkeit ist jetzt die Ausnahme

**Art:** Novelle

`oeffentlichkeit`: Nach § 25 Abs 1 Satz 1 ist die mündliche Verhandlung nicht öffentlich. Der Satz RS0075972 (oben) zur alten Fassung geht
von öffentlichen Verhandlungen aus und ist nicht übertragbar.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Videoverhandlung nur in einer Krisensituation.** § 25 Abs 3 Satz 1 nennt die Krisensituation, die ernstliche Gefährdung der Gesundheit und die
  fehlende andere Abwehr. Ob eine Videoverhandlung sonst nach anderen Vorschriften zulässig wäre, ist nicht geregelt.

## Befunde

* **Nur eine allgemeine Krise trägt die Videoverhandlung** (`ubgVerfahren_video_alle_voraussetzungen`): Fehlt eine der drei Voraussetzungen, ist sie
  nach § 25 Abs 3 nicht gedeckt.
* **Auf Verlangen ein zweiter Sachverständiger** (`ubgVerfahren_zweiter_sachverstaendiger`).

**Annahmen:**

* **§ 17** gilt, wenn das Aufnahmeverfahren nach dem 30. Juni 2010 begonnen hat (§ 42 Abs 3); die Funktion prüft das am Datum. Die Novelle
  2022 hat § 17 nicht geändert.
* **§ 22 Abs 1:** Der zweite Sachverständige ist auf Verlangen zwingend; „einen oder mehrere“ ist sonst Ermessen und wird nicht gerechnet.
* **§ 18, 22, 24, 25 Abs 1 und 2, 31:** neue Fassung nur bei Verfahren, die nach dem 30. Juni 2023 anhängig werden (§ 42 Abs 5 Z 3).
* **§ 25 Abs 3** in der Fassung BGBl. I Nr. 77/2023 gilt für Verhandlungen ab dem 14. Juli 2023; maßgeblich ist allein § 42 Abs 6.
* **Minderjährige:** § 40c Abs 4 ändert die Bestellung des zweiten Sachverständigen (auch auf Verlangen des Abteilungsleiters, tunlichst
  Kinder- und Jugendpsychiatrie); es gibt `.paragraf40ff`, die Zahl rechnet `UbG.Minderjaehrige.mindestzahlSachverstaendigeMj`.
* **‚Allgemein vorherrschende Krisensituation‘**, die ernstliche Gefährdung und die fehlende Abwendbarkeit sind Wertungen.

## Nicht modelliert

* @nicht-modelliert p23/abs1/satz1: Weitere Ermittlungen „erforderlichenfalls“: reine Wertung des Gerichts ohne weitere Voraussetzung.
* @nicht-modelliert p23/abs1/satz2: Befugnis des Gerichts, nahestehende und behandelnde Personen und Stellen zu hören, ohne Voraussetzung.
* @nicht-modelliert p23/abs2: Die Sicherheitsbehörden ermitteln auf Ersuchen des Gerichts; außer dem Ersuchen keine Voraussetzung.
* @nicht-modelliert p25/abs2/satz1: Erschienene Auskunftspersonen sind zu vernehmen; außer dem Erscheinen keine Voraussetzung.
* @nicht-modelliert p25/abs1/satz3: § 140 Abs 2 und 3 AußStrG, berechnet in `AussStrG.PflegschaftsVerfahrensschutz`.
* @nicht-modelliert p31/abs2: sinngemäße Anwendung der §§ 22 bis 29, ohne eigene Voraussetzung.
* Die Fristen der §§ 19 und 20 (`UbG.Kontrolle`) und die alten Fassungen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 17, 18, 22–25, 31 UbG (Gericht, Sachverständige, Verhandlung, Antrag) | `ubgVerfahren_zweiter_sachverstaendiger`, `ubgVerfahren_nicht_oeffentlich`, `ubgVerfahren_video_alle_voraussetzungen`, `ubgVerfahren_video_beginn`, `ubgVerfahren_antrag`, `ubgVerfahren_beispiele`

namespace AustrianLawLean.UbG.Verfahren

open AustrianLawLean.UbG.Geltung (Lage Zeitlich anwenden anwendenVolljaehrig)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.UbG.Voraussetzungen (Sachverhalt pruefe Aufnahmeart)

/-- Die Unterlagen für das Gericht nach § 17. -/
inductive Unterlage where
  /-- Verständigung von der Aufnahme, unverzüglich. -/
  | verstaendigung
  /-- Ausfertigung des ersten ärztlichen Zeugnisses. -/
  | erstesZeugnis
  /-- Ausfertigung des zweiten ärztlichen Zeugnisses. -/
  | zweitesZeugnis
  deriving DecidableEq, Repr

/-- § 17 UbG: nur für die Aufnahme ohne Verlangen (§§ 10 und 11). `beginnAufnahmeverfahren` ist der Tag, an dem das Aufnahmeverfahren begann
    (§ 42 Abs 3).

    @key 10002936/p17/t1/satz1
    @key 10002936/p17/t1/satz2
    @key 10002936/p17/t1/satz3 -/
def gerichtVerstaendigen (art : Aufnahmeart) (beginnAufnahmeverfahren : Datum) (zweitesZeugnisErstellt : Bool) :
    Option (List Unterlage) :=
  if Datum.lt ⟨2010, 6, 30⟩ beginnAufnahmeverfahren = true then
    some (match art with
      | .ohneVerlangen => if zweitesZeugnisErstellt = true then [.verstaendigung, .erstesZeugnis, .zweitesZeugnis]
                          else [.verstaendigung, .erstesZeugnis]
      | .aufVerlangen => [])
  else none

/-- § 18: Worüber das Gericht zu entscheiden hat. -/
inductive Gegenstand where
  /-- Über die Zulässigkeit der Unterbringung, nach Prüfung der Voraussetzungen. -/
  | zulaessigkeitEntscheiden
  /-- Nicht nach § 18. -/
  | nichtNachParagraf18
  deriving DecidableEq, Repr

/-- § 18 UbG: nur in den Fällen der §§ 10 und 11.

    @key 10002936/p18/t1 -/
def gegenstand (l : Lage) (aufnahmeNachParagraf10oder11 : Bool) : Zeitlich Gegenstand :=
  anwenden .verfahren l (if aufnahmeNachParagraf10oder11 = true then .zulaessigkeitEntscheiden else .nichtNachParagraf18)

/-- Die Bestellung von Sachverständigen nach § 22 Abs 1 Satz 1, für Volljährige (Minderjährige: § 40c Abs 4). -/
def mindestzahlSachverstaendige (l : Lage) (volljaehrig verlangtPatient verlangtVertreter : Bool) : Zeitlich Nat :=
  anwendenVolljaehrig .verfahren l volljaehrig (if verlangtPatient = true ∨ verlangtVertreter = true then 2 else 1)

/-- Die Pflichten des Sachverständigen (§ 22 Abs 1 Satz 2 und 3). -/
inductive Sachverstaendigenpflicht where
  /-- Unverzüglich untersuchen. -/
  | untersuchen
  /-- Die Krankengeschichte einsehen. -/
  | krankengeschichteEinsehen
  /-- Schriftliches Gutachten erstatten. -/
  | gutachtenSchriftlich
  /-- Für den Patienten möglichst verständlich begründen. -/
  | verstaendlichBegruenden
  deriving DecidableEq, Repr

/-- § 22 Abs 1 Satz 2 und 3 UbG.

    @key 10002936/p22/abs1/satz1
    @key 10002936/p22/abs1/satz2
    @key 10002936/p22/abs1/satz3 -/
def sachverstaendigenpflichten (l : Lage) (bestellt : Bool) : Zeitlich (List Sachverstaendigenpflicht) :=
  anwenden .verfahren l
    (if bestellt = true then [.untersuchen, .krankengeschichteEinsehen, .gutachtenSchriftlich, .verstaendlichBegruenden] else [])

/-- Wer etwas zugestellt bekommt. -/
inductive Empfaenger where
  /-- Patient. -/
  | patient
  /-- Vertreter. -/
  | vertreter
  /-- Sachverständiger. -/
  | sachverstaendiger
  /-- Abteilungsleiter. -/
  | abteilungsleiter
  /-- Vertrauensperson. -/
  | vertrauensperson
  /-- Gericht. -/
  | gericht
  deriving DecidableEq, Repr

/-- § 22 Abs 2 UbG: Ladung und Bestellungsbeschluss; die Vertrauensperson nur auf Verlangen des Patienten.

    @key 10002936/p22/abs2 -/
def ladungEmpfaenger (l : Lage) (patientVerlangtVertrauensperson : Bool) : Zeitlich (List Empfaenger) :=
  anwenden .verfahren l
    ([.patient, .vertreter, .sachverstaendiger, .abteilungsleiter] ++
      (if patientVerlangtVertrauensperson = true then [.vertrauensperson] else []))

/-- § 22 Abs 3 UbG: das Gutachten, rechtzeitig vor der Verhandlung.

    @key 10002936/p22/abs3 -/
def gutachtenEmpfaenger (l : Lage) (patientVerlangtVertrauensperson : Bool) : Zeitlich (List Empfaenger) :=
  anwenden .verfahren l
    ([.gericht, .patient, .vertreter, .abteilungsleiter] ++
      (if patientVerlangtVertrauensperson = true then [.vertrauensperson] else []))

/-- Die Pflichten des Abteilungsleiters vor der Verhandlung (§ 24). -/
structure VorVerhandlung where
  /-- Dem Gericht die Krankengeschichte zugänglich machen. -/
  krankengeschichteZugaenglich : Bool
  /-- Für die Teilnahme des Patienten sorgen. -/
  teilnahmeSorgen : Bool
  /-- Darauf achten, dass andere Patienten die Verhandlung tunlichst nicht wahrnehmen. -/
  andereSchonen : Bool
  deriving DecidableEq, Repr

/-- § 24 UbG.

    @key 10002936/p24/t1/satz1
    @key 10002936/p24/t1/satz2 -/
def vorVerhandlung (l : Lage) (verhandlungAnberaumt : Bool) : Zeitlich VorVerhandlung :=
  anwenden .verfahren l ⟨verhandlungAnberaumt, verhandlungAnberaumt, verhandlungAnberaumt⟩

/-- Ob die Verhandlung öffentlich ist. -/
inductive Oeffentlichkeit where
  /-- Nicht öffentlich (Regel). -/
  | nichtOeffentlich
  /-- Die Öffentlichkeit ist herzustellen. -/
  | herzustellen
  deriving DecidableEq, Repr

/-- § 25 Abs 1 Satz 1 und 2 UbG.

    @key 10002936/p25/abs1/satz1
    @key 10002936/p25/abs1/satz2 -/
def oeffentlichkeit (l : Lage) (patientVerlangt vertreterVerlangt : Bool) : Zeitlich Oeffentlichkeit :=
  anwenden .verfahren l (if patientVerlangt = true ∨ vertreterVerlangt = true then .herzustellen else .nichtOeffentlich)

/-- Wer in der Verhandlung Stellung nehmen und fragen darf (§ 25 Abs 2 Satz 2). -/
inductive Beteiligter where
  /-- Patient. -/
  | patient
  /-- Vertreter. -/
  | vertreter
  /-- Abteilungsleiter. -/
  | abteilungsleiter
  /-- Andere. -/
  | sonstige
  deriving DecidableEq, Repr

/-- § 25 Abs 2 Satz 2 UbG.

    @key 10002936/p25/abs2/satz2 -/
def stellungnahmeGelegenheit (l : Lage) (wer : Beteiligter) : Zeitlich Bool :=
  anwenden .verfahren l (decide (wer ≠ .sonstige))

/-- Ob die Verhandlung per Video nach § 25 Abs 3 geführt werden kann. -/
inductive Video where
  /-- Gedeckt (Ermessen: „kann“); § 18 Abs 2 AußStrG ist nicht anzuwenden. -/
  | gedeckt
  /-- Nicht nach § 25 Abs 3 gedeckt. -/
  | nichtNachAbs3
  /-- Offen, weil eine Wertung offen ist. -/
  | offen
  deriving DecidableEq, Repr

/-- Die Voraussetzungen des § 25 Abs 3 Satz 1. -/
structure Krise where
  /-- Eine allgemein vorherrschende Krisensituation. -/
  krisensituation : Wertung
  /-- Persönliche Teilnahme würde die Gesundheit einer beteiligten Person ernstlich gefährden. -/
  ernstlichGefaehrdet : Wertung
  /-- Die Gefährdung kann nicht anders abgewendet werden. -/
  nichtAndersAbwendbar : Wertung
  deriving DecidableEq, Repr

/-- § 25 Abs 3 UbG in der Fassung BGBl. I Nr. 77/2023, ab dem 14. Juli 2023 (§ 42 Abs 6). `verhandlung` ist der Tag der Verhandlung; davor
    gibt es keine Antwort (`none`).

    @key 10002936/p25/abs3/satz1
    @key 10002936/p25/abs3/satz2 -/
def videoverhandlung (verhandlung : Datum) (k : Krise) : Option Video :=
  if Datum.lt ⟨2023, 7, 13⟩ verhandlung = true then
    some (match Wertung.und k.krisensituation (Wertung.und k.ernstlichGefaehrdet k.nichtAndersAbwendbar) with
      | .ja => .gedeckt
      | .nein => .nichtNachAbs3
      | .offen => .offen)
  else none

/-- § 31 Abs 1: Ob vor Fristablauf zu entscheiden ist. -/
inductive NeueEntscheidung where
  /-- Vor Ablauf ist zu entscheiden. -/
  | entscheiden
  /-- Kein Anlass nach § 31 Abs 1. -/
  | keinAnlass
  /-- Offen. -/
  | offen
  deriving DecidableEq, Repr

/-- § 31 Abs 1 UbG: Antrag des Patienten oder Vertreters oder begründete Bedenken des Gerichts.

    @key 10002936/p31/abs1 -/
def vorFristablauf (l : Lage) (antragPatient antragVertreter : Bool) (begruendeteBedenken : Wertung) : Zeitlich NeueEntscheidung :=
  anwenden .verfahren l
    (match Wertung.oder (Wertung.ofBool (antragPatient || antragVertreter)) begruendeteBedenken with
      | .ja => .entscheiden
      | .nein => .keinAnlass
      | .offen => .offen)

/-- § 22 Abs 1: Bei Volljährigen auf Verlangen des Patienten oder Vertreters mindestens zwei Sachverständige, sonst mindestens einer. -/
theorem ubgVerfahren_zweiter_sachverstaendiger (p v : Bool) :
    mindestzahlSachverstaendige Geltung.neu true p v = .geprueft (if p = true ∨ v = true then 2 else 1) := rfl

/-- § 25 Abs 1: Ohne Verlangen nicht öffentlich; jedes der beiden Verlangen stellt die Öffentlichkeit her. -/
theorem ubgVerfahren_nicht_oeffentlich :
    oeffentlichkeit Geltung.neu false false = .geprueft .nichtOeffentlich ∧
    oeffentlichkeit Geltung.neu true false = .geprueft .herzustellen ∧
    oeffentlichkeit Geltung.neu false true = .geprueft .herzustellen := by
  decide

/-- § 25 Abs 3: Fehlt eine der drei Voraussetzungen, ist die Videoverhandlung nicht gedeckt. -/
theorem ubgVerfahren_video_alle_voraussetzungen :
    videoverhandlung ⟨2024, 5, 2⟩ ⟨.ja, .ja, .ja⟩ = some .gedeckt ∧
    videoverhandlung ⟨2024, 5, 2⟩ ⟨.nein, .ja, .ja⟩ = some .nichtNachAbs3 ∧
    videoverhandlung ⟨2024, 5, 2⟩ ⟨.ja, .nein, .ja⟩ = some .nichtNachAbs3 ∧
    videoverhandlung ⟨2024, 5, 2⟩ ⟨.ja, .ja, .nein⟩ = some .nichtNachAbs3 ∧
    videoverhandlung ⟨2024, 5, 2⟩ ⟨.ja, .ja, .offen⟩ = some .offen ∧
    videoverhandlung ⟨2024, 5, 2⟩ ⟨.offen, .ja, .ja⟩ = some .offen := by
  decide

/-- § 42 Abs 6: § 25 Abs 3 gilt erst ab dem 14. Juli 2023. -/
theorem ubgVerfahren_video_beginn :
    videoverhandlung ⟨2023, 7, 13⟩ ⟨.ja, .ja, .ja⟩ = none ∧
    videoverhandlung ⟨2023, 7, 14⟩ ⟨.ja, .ja, .ja⟩ = some .gedeckt := by
  decide

/-- § 31 Abs 1: Ein Antrag genügt; ohne Antrag entscheidet das Bedenken. -/
theorem ubgVerfahren_antrag (b : Wertung) :
    vorFristablauf Geltung.neu true false b = .geprueft .entscheiden ∧
    vorFristablauf Geltung.neu false true b = .geprueft .entscheiden ∧
    vorFristablauf Geltung.neu false false b = .geprueft (match b with | .ja => .entscheiden | .nein => .keinAnlass | .offen => .offen) := by
  cases b <;> decide

/-- §§ 17 bis 24: Beispiele. -/
theorem ubgVerfahren_beispiele :
    gerichtVerstaendigen .ohneVerlangen ⟨2024, 1, 2⟩ false = some [.verstaendigung, .erstesZeugnis] ∧
    gerichtVerstaendigen .ohneVerlangen ⟨2024, 1, 2⟩ true = some [.verstaendigung, .erstesZeugnis, .zweitesZeugnis] ∧
    gerichtVerstaendigen .aufVerlangen ⟨2024, 1, 2⟩ true = some [] ∧
    gerichtVerstaendigen .ohneVerlangen ⟨2010, 6, 30⟩ true = none ∧
    gerichtVerstaendigen .ohneVerlangen ⟨2010, 7, 1⟩ false = some [.verstaendigung, .erstesZeugnis] ∧
    ladungEmpfaenger Geltung.neu true = .geprueft [.patient, .vertreter, .sachverstaendiger, .abteilungsleiter, .vertrauensperson] ∧
    gegenstand Geltung.neu true = .geprueft .zulaessigkeitEntscheiden ∧ gegenstand Geltung.neu false = .geprueft .nichtNachParagraf18 ∧
    ladungEmpfaenger Geltung.neu false = .geprueft [.patient, .vertreter, .sachverstaendiger, .abteilungsleiter] ∧
    gutachtenEmpfaenger Geltung.neu true = .geprueft [.gericht, .patient, .vertreter, .abteilungsleiter, .vertrauensperson] ∧
    mindestzahlSachverstaendige Geltung.neu false true true = .paragraf40ff ∧ vorVerhandlung Geltung.neu true = .geprueft ⟨true, true, true⟩ ∧
    stellungnahmeGelegenheit Geltung.neu .sonstige = .geprueft false ∧
    sachverstaendigenpflichten Geltung.neu true = .geprueft [.untersuchen, .krankengeschichteEinsehen, .gutachtenSchriftlich,
      .verstaendlichBegruenden] := by
  decide

end AustrianLawLean.UbG.Verfahren

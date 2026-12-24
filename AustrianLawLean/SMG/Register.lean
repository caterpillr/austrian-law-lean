import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.SMG.Geltung

/-!
# Suchtmittelgesetz: Register und Meldungen (§§ 24 bis 24c SMG)

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, SMG (Gesetzesnummer `10011040`): § 24 (`NOR40203913`), § 24a (`NOR40176826`), § 24b (`NOR40176827`), § 24c (`NOR40229030`).

Zitate:
* **§ 24 SMG:**
  * § 24 Satz 1: „Der Bundesminister oder die Bundesministerin für Gesundheit hat“
  * § 24 Z 1: „zur Überwachung des vorschriftsmäßigen Verkehrs und der Gebarung mit Suchtmitteln und Drogenausgangsstoffen ein Register über die wegen Übertretung von Bestimmungen dieses Bundesgesetzes, die den Verkehr und die Gebarung mit Suchtmitteln und Drogenausgangsstoffen regeln, ergangenen Verwaltungsstraferkenntnisse einschließlich der über beschlagnahmte oder für verfallen erklärte Vorräte an Suchtmitteln oder Drogenausgangsstoffen getroffenen Entscheidungen und Verfügungen, und“
  * § 24 Z 1a: „zur Gewinnung von Erkenntnissen über Suchtgiftmissbrauch und über den Bedarf an gesundheitsbezogenen Maßnahmen ein Register über die Ergebnisse der gesundheitsbehördlichen Begutachtungen,“
  * § 24 Z 2: „zur Verhinderung von Mehrfachbehandlungen mit Substitutionsmitteln ein bundesweites Substitutionsregister zu führen und“
  * § 24 Z 3: „zur Gewinnung von Erkenntnissen für die Prävention jene Todesfälle zu erfassen und zu analysieren, die in einem kausalen Zusammenhang mit dem Konsum von Suchtgift stehen.“
* **§ 24a SMG:**
  * § 24a Abs 1 Satz 1: „Mitteilungen und Berichte der Kriminalpolizei an die Bezirksverwaltungsbehörden als Gesundheitsbehörden (§ 13 Abs. 2b, § 14 Abs. 2) sind elektronisch im Wege des Bundesministeriums für Inneres zu erstatten, das sie unverzüglich an das Suchtmittelregister zu melden hat.“
  * § 24a Abs 1 Satz 2: „Das Bundesministerium für Gesundheit hat die zuständige Bezirksverwaltungsbehörde als Gesundheitsbehörde unverzüglich nach Einlangen der Mitteilung oder des Berichts in Kenntnis zu setzen.“
  * § 24a Abs 2 Satz 1: „Die Meldung gemäß Abs. 1 erster Satz hat in der vom Bundesminister oder von der Bundesministerin für Gesundheit im Einvernehmen mit dem Bundesminister oder der Bundesministerin für Inneres vorgegebenen Form zu erfolgen und zu enthalten“
  * § 24a Abs 2 Z 1: „die zur Identifikation der Person, über die Mitteilung oder Bericht erstattet wird, erforderlichen Daten (Vorname, Familienname, Geschlecht, Geburtsdatum, Geburtsort, Staatsbürgerschaft, Meldeadresse),“
  * § 24a Abs 2 Z 2: „die Straftat, die Gegenstand des Anfangsverdachtes oder des Verdachtes ist,“
  * § 24a Abs 2 Z 3: „der Ort der Begehung der Straftat gemäß Z 2,“
  * § 24a Abs 2 Z 4: „die Rechtsnormen, die Grundlage der Mitteilung oder des Berichts sind,“
  * § 24a Abs 2 Z 5: „die Art und Menge sichergestellter Suchtmittel und die Mitteilung ob Hinweise vorliegen, dass und in welcher Form die betreffende Person Suchtmittel missbraucht hat, und um welche Suchtmittel es sich dabei handelt,“
  * § 24a Abs 2 Z 6: „das Datum der Mitteilung oder des Berichts,“
  * § 24a Abs 2 Z 7: „die Behörde, von der die Mitteilung oder der Bericht stammt.“
  * § 24a Abs 2a Satz 1: „Dem Suchtmittelregister sind von den Bezirksverwaltungsbehörden als Verwaltungsstrafbehörden alle rechtskräftigen Straferkenntnisse nach § 44 Abs. 1 Z 1 und 3, Abs. 2 bis 4 sowie die über beschlagnahmte Vorräte an Suchtmitteln oder Drogenausgangsstoffen getroffenen Verfügungen zu melden.“
  * § 24a Abs 2a Satz 2: „Die Meldung hat in der vom Bundesminister oder von der Bundesministerin für Gesundheit vorgegebenen Form zu erfolgen und zu enthalten“
  * § 24a Abs 2a Z 1: „die zur Identifikation der bestraften Person erforderlichen Daten (Vorname, Familienname, Geschlecht, Geburtsdatum, Geburtsort, Staatsbürgerschaft, Meldeadresse),“
  * § 24a Abs 2a Z 2: „die Straftat, die Gegenstand des Verwaltungsstraferkenntnisses ist,“
  * § 24a Abs 2a Z 3: „die Rechtsnormen, die Grundlage des Verwaltungsstraferkenntnisses sind,“
  * § 24a Abs 2a Z 4: „das Datum des Verwaltungsstraferkenntnisses,“
  * § 24a Abs 2a Z 5: „die Art und Menge beschlagnahmter sowie für verfallen erklärter Suchtmittel oder Drogenausgangsstoffe,“
  * § 24a Abs 2a Z 6: „das Datum des Verwaltungsstraferkenntnisses,“
  * § 24a Abs 2a Z 7: „die Behörde, von der das Verwaltungsstraferkenntnis stammt.“
  * § 24a Abs 3 Satz 1: „Dem Suchtmittelregister sind von der Bezirksverwaltungsbehörde als Gesundheitsbehörde alle Personen zu melden, deren Begutachtung gemäß § 12 oder § 35 Abs. 3 Z 2 ergeben hat, dass sie Suchtgift missbrauchen.“
  * § 24a Abs 3 Satz 2: „Die Meldung hat in der vom Bundesminister oder von der Bundesministerin für Gesundheit vorgegebenen Form zu erfolgen und zu enthalten“
  * § 24a Abs 3 Z 1: „die zur Identifikation der begutachteten Person erforderlichen Daten (Vorname, Familienname, Geschlecht, Geburtsdatum, Geburtsort, Staatsbürgerschaft, Meldeadresse),“
  * § 24a Abs 3 Z 2: „das missbrauchte Suchtgift oder die missbrauchten Suchtgifte und die Einnahmeform,“
  * § 24a Abs 3 Z 3: „gegebenenfalls sonstige missbräuchlich verwendete Substanzen,“
  * § 24a Abs 3 Z 4 Satz 1: „das Ergebnis der Begutachtung, und zwar“
  * § 24a Abs 3 Z 4 lit a: „ob eine oder mehrere der gesundheitsbezogenen Maßnahmen gemäß § 11 Abs. 2 zweckmäßig, der betreffenden Person nach den Umständen möglich und zumutbar und nicht offenbar aussichtslos ist oder sind, und gegebenenfalls um welche Maßnahme oder Maßnahmen es sich handelt,“
  * § 24a Abs 3 Z 4 lit b: „ob auf eine zweckmäßige, der betroffenen Person nach den Umständen mögliche und zumutbare und nicht offenbar aussichtslose Maßnahme hingewirkt wurde, oder“
  * § 24a Abs 3 Z 4 lit c: „aus welchen Gründen auf eine solche Maßnahme nicht hingewirkt wurde,“
  * § 24a Abs 3 Z 4 lit d: „ob die begutachtete Person sich bereits einer gesundheitsbezogenen Maßnahme gemäß § 11 Abs. 2 unterzieht, und gegebenenfalls, um welche Maßnahme es sich handelt,“
  * § 24a Abs 3 Z 5: „die für statistische und wissenschaftliche Analysen und Untersuchungen im Hinblick auf Suchtgiftmissbrauch erforderlichen soziodemographischen Daten (§ 24d) über die höchste abgeschlossene Schulbildung sowie die aktuelle Wohn- und Erwerbssituation der begutachteten Person,“
  * § 24a Abs 3 Z 6: „die Art der Kenntniserlangung der Behörde vom Verdacht des Suchtgiftmissbrauchs,“
  * § 24a Abs 3 Z 7: „das Datum der Meldung,“
  * § 24a Abs 3 Z 8: „die meldende Behörde.“
* **§ 24b SMG:**
  * § 24b Abs 1 Satz 1: „Dem bundesweiten Substitutionsregister sind von der Bezirksverwaltungsbehörde als Gesundheitsbehörde alle Personen zu melden, die sich wegen ihrer Gewöhnung an Suchtgift einer Substitutionsbehandlung unterziehen.“
  * § 24b Abs 1 Satz 2: „Die Meldung hat in der vom Bundesminister oder von der Bundesministerin für Gesundheit vorgegebenen Form zu erfolgen und zu enthalten“
  * § 24b Abs 1 Z 1: „die zur Identifikation des Behandelten erforderlichen Daten (Vorname, Familienname, Geschlecht, Geburtsdatum, Geburtsort, Staatsbürgerschaft, Meldeadresse),“
  * § 24b Abs 1 Z 2: „die zur Identifikation und Kontaktierung des behandelnden Arztes erforderlichen Daten (Vorname, Familienname, Anschrift der Ordination, Krankenanstalt oder sonstigen Einrichtung),“
  * § 24b Abs 1 Z 3: „den Beginn und“
  * § 24b Abs 1 Z 4: „das Ende der Substitutionsbehandlung bei diesem Arzt,“
  * § 24b Abs 1 Z 5: „das Datum der Meldung,“
  * § 24b Abs 1 Z 6: „die meldende Behörde.“
  * § 24b Abs 2 Satz 1: „Unbeschadet des Abs. 1 sind“
  * § 24b Abs 2 Z 1: „das gemäß § 8a Abs. 1 gemeldete Substitutionsmittel, oder“
  * § 24b Abs 2 Z 2: „das Substitutionsmittel bei erstmaliger Verordnung auf Substitutions-Dauerverschreibung einschließlich der auf dieser Verschreibung verordneten Dosis, und“
  * § 24b Abs 2 Z 3: „jede Änderung des Substitutionsmittels einschließlich Dosis bei erstmaliger Verordnung mit Substitutions-Dauerverschreibung“
  * § 24b Abs 2 Schlussteil: „für statistische und wissenschaftliche Analysen und Untersuchungen über die Substitutionsbehandlung (§ 24d) zu melden.“
  * § 24b Abs 3 Satz 1: „Als Beginn der Behandlung im Sinne des Abs. 1 Z 3 gilt das Datum jenes Tages, an dem der Arzt für einen Patienten, erstmals, oder, im Falle einer Behandlungsunterbrechung bei diesem Arzt, erstmals nach der Unterbrechung ein Rezept für ein Substitutionsmittel ausstellt oder ein Substitutionsmittel an den Patienten abgibt oder beim Patienten anwendet.“
  * § 24b Abs 3 Satz 2: „Für den Fall, dass der Patient ohne Abmachung nicht mehr bei dem Arzt erscheint, gilt ein Nichterscheinen von drei Monaten als Behandlungsunterbrechung.“
  * § 24b Abs 3 Satz 3: „Als Ende der Behandlung im Sinne des Abs. 1 Z 4 gilt das Datum jenes Tages, an dem der Arzt für diesen Patienten letztmals, oder, im Falle einer Behandlungsunterbrechung bei diesem Arzt, letztmals vor der Unterbrechung ein Rezept für ein Substitutionsmittel ausgestellt oder ein Substitutionsmittel an den Patienten abgegeben oder beim Patienten angewendet hat.“
  * § 24b Abs 3 Satz 4: „Für den Fall, dass der Patient ohne Abmachung beim Arzt nicht mehr erscheint, gilt ein Nichterscheinen von drei Monaten als Behandlungsunterbrechung.“
  * § 24b Abs 3 Satz 5: „In diesem Fall gilt das Datum des letzten Rezepts vor der Behandlungsunterbrechung als Behandlungsende.“
* **§ 24c SMG:**
  * § 24c Abs 1 Satz 1: „Dem Bundesministerium für Gesundheit sind unverzüglich zu melden oder übermitteln“
  * § 24c Abs 1 Z 1: „vom Bundesministerium für Inneres die ihm bekannt gewordenen Todesfälle, bei denen Hinweise vorliegen, dass der Tod in einem unmittelbaren oder mittelbaren kausalen Zusammenhang mit dem Konsum von Suchtmitteln steht,“
  * § 24c Abs 1 Z 2: „eine Gleichschrift des Ergebnisses der Leichenbeschau oder im Falle einer Obduktion des Befundes und Gutachtens samt den Ergebnissen einer allfälligen chemisch-toxikologischen Untersuchung, wenn der Todesfall in einem unmittelbaren oder mittelbaren kausalen Zusammenhang mit dem Konsum von Suchtmitteln steht,“
  * § 24c Abs 1 lit a: „vom Leiter der Universitätseinheit für gerichtliche Medizin oder dem Sachverständigen aus dem Fachgebiet der Gerichtsmedizin, der kein Angehöriger des wissenschaftlichen Personals einer solchen Einrichtung ist, die oder der eine Leichenbeschau oder Obduktion nach den Bestimmungen der Strafprozessordnung vornimmt,“
  * § 24c Abs 1 lit b: „vom Leiter der Einrichtung, die eine Leichenbeschau oder Obduktion nach den sanitätspolizeilichen Bestimmungen oder eine Obduktion nach den Bestimmungen des Krankenanstaltenrechts vornimmt,“
  * § 24c Abs 1 Z 3: „von der Statistik Österreich eine Gleichschrift des Totenbeschauscheins, wenn sich daraus ein Hinweis ergibt, dass der Todesfall in einem unmittelbaren oder mittelbaren kausalen Zusammenhang mit dem Konsum von Suchtmitteln steht.“
  * § 24c Abs 2 Satz 1: „Die Meldung gemäß Abs. 1 Z 1 hat in der vom Bundesminister oder von der Bundesministerin für Gesundheit im Einvernehmen mit dem Bundesminister oder der Bundesministerin für Inneres vorgegebenen Form zu erfolgen und alle vorliegenden, für den in § 24 Z 3 genannten Zweck in Betracht kommenden Hinweise zu enthalten, insbesondere“
  * § 24c Abs 2 Z 1: „die zur Identifizierung der verstorbenen Person erforderlichen Daten (Vorname, Familienname, Geschlecht, Geburtsdatum, Geburtsort, Staatsbürgerschaft, Meldeadresse),“
  * § 24c Abs 2 Z 2: „den Tag und Ort des Todes,“
  * § 24c Abs 2 Z 3: „den Tag und Ort der Auffindung des Verstorbenen,“
  * § 24c Abs 2 Z 4: „das Ergebnis einer von der Kriminalpolizei vorgenommenen Leichenbeschau (§ 128 Abs. 1 StPO),“
  * § 24c Abs 2 Z 5: „Hinweise auf eine Suchtgiftüberdosierung,“
  * § 24c Abs 2 Z 6: „Hinweise auf sonstige konsumierte Substanzen,“
  * § 24c Abs 2 Z 7: „sonstige Hinweise auf die Todesursache,“
  * § 24c Abs 2 Z 8: „Art und Menge sichergestellter Suchtgifte und anderer Substanzen,“
  * § 24c Abs 2 Z 9: „ob eine Leichenöffnung oder Obduktion angeordnet und gegebenenfalls welche Einrichtung mit der Durchführung beauftragt worden ist (Abs. 1 Z 2),“
  * § 24c Abs 2 Z 10: „Art der Kenntniserlangung der Behörde von dem Todesfall,“
  * § 24c Abs 2 Z 11: „das Datum der Meldung,“
  * § 24c Abs 2 Z 12: „die meldende Behörde.“
  * § 24c Abs 3: „Die Meldungen und Übermittlungen gemäß Abs. 1 und 2 haben auf elektronischem Weg zu erfolgen und können auch online erfolgen.“
  * § 24c Abs 4: „Die Leiterinnen/Leiter und Sachverständigen gemäß Abs. 1 Z 2 und die Statistik Österreich haben dem Bundesministerium für Gesundheit und Frauen auf Anforderung Unterlagen im Sinne des Abs. 1 Z 2 und 3 auch in Fällen zu übermitteln, in denen das Ergebnis der Leichenöffnung oder Obduktion oder der Totenbeschau zwar keinen Hinweis auf einen Zusammenhang zwischen dem Tod und dem Konsum von Suchtmitteln erbracht hat, das Bundesministerium für Gesundheit und Frauen aber der Unterlagen zur Klärung der Sachlage bedarf, weil Hinweise vorliegen, dass der Konsum von Suchtmitteln oder neuen psychoaktiven Substanzen todesursächlich gewesen sein soll.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 23. Dezember 2026, Justiz (Rechtssätze zu §§ 24 bis 24c): 0 Treffer.

## Spannungen

* **Art:** Widerspruch innerhalb einer Bestimmung.
  **Wortlaut:** § 24b Abs 3 Satz 3 nimmt als Behandlungsende den Tag, an dem zuletzt ein Rezept ausgestellt „oder ein Substitutionsmittel an den Patienten abgegeben oder beim Patienten angewendet“ wurde; Satz 5 nimmt beim Nichterscheinen „das Datum des letzten Rezepts vor der Behandlungsunterbrechung“.
  **Rechtsprechung:** keine gefunden.
  **Modell:** Liegt nach dem letzten Rezept eine Abgabe oder Anwendung und beruht die Unterbrechung auf dem Nichterscheinen, gibt `behandlungsEnde` beide Tage als unklar aus.
* **Art:** Unstimmigkeit im Wortlaut.
  **Wortlaut:** § 24a Abs 2a Z 4 und Z 6 nennen beide „das Datum des Verwaltungsstraferkenntnisses“ (Z 6: „Verwaltungsstraferkenntnisses“).
  **Rechtsprechung:** keine gefunden.
  **Modell:** Die Aufzählung führt das Datum einmal; Z 6 ist eine Wiederholung.
* **Art:** Verweis ins Ungefähre.
  **Wortlaut:** § 24c Abs 4 nennt das „Bundesministerium für Gesundheit und Frauen“, § 24c Abs 1 das „Bundesministerium für Gesundheit“.
  **Rechtsprechung:** keine gefunden.
  **Modell:** Das Modell unterscheidet die Ministerien nicht.

## Befunde

* **Von den Straferkenntnissen nach § 44 sind nur Abs 1 Z 1 und 3 sowie Abs 2 bis 4 zu melden, rechtskräftig; Abs 1 Z 2 und Abs 4a nicht (`smgStraferkenntnisse`).**
* **Die Begutachtung wird nur gemeldet, wenn sie Suchtgiftmissbrauch ergeben hat (`smgBegutachtung`).**
* **Die Unterbrechung nach drei Monaten Nichterscheinen ist am Tag selbst offen (`smgUnterbrechungGrenze`):** ‚Ein Nichterscheinen von drei Monaten‘ sagt nicht, ob der Tag, an dem die drei Monate voll sind, schon zählt.
* **Die Gleichschrift an das Ministerium ist auf Anforderung auch ohne Hinweis zu übermitteln, wenn Hinweise auf todesursächlichen Konsum vorliegen (`smgTodesfallAufAnforderung`).**

**Annahmen:** ‚Zusammenhang‘ und ‚Hinweise‘ sind Wertungen. Das Behandlungsende setzt eine vom Aufrufer festgestellte Unterbrechung oder ein Ende voraus. Lesart zu § 24b Abs 3 Satz 2
und 4: Die drei Monate laufen ab dem letzten wahrgenommenen Termin.

## Nicht modelliert

* Die Verarbeitung, Löschung und Auskunft aus den Registern (§§ 24d bis 26a: siehe `Registerdaten`).
* @nicht-modelliert p24a/abs1/satz2: Verständigung der Gesundheitsbehörde ohne weitere Unterscheidung.
* @nicht-modelliert p24c/abs3: Formvorschrift (elektronisch, auch online).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 24 bis 24c SMG (Register, Meldungen, Behandlungsbeginn und -ende) | `smgStraferkenntnisse`, `smgBegutachtung`, `smgUnterbrechungGrenze`, `smgTodesfallAufAnforderung`

namespace AustrianLawLean.SMG.Register

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

def heute : Datum := ⟨2026, 12, 23⟩

/-- Die Register und Erfassungen nach § 24 (vollständig).

    @key p24/t1/satz1
    @key p24/z1
    @key p24/z1a
    @key p24/z2
    @key p24/z3 -/
inductive Register where
  /-- Z 1: Verwaltungsstraferkenntnisse wegen Verkehr und Gebarung. -/
  | straferkenntnisse
  /-- Z 1a: Ergebnisse gesundheitsbehördlicher Begutachtungen. -/
  | begutachtungen
  /-- Z 2: bundesweites Substitutionsregister. -/
  | substitution
  /-- Z 3: suchtgiftbezogene Todesfälle. -/
  | todesfaelle
  deriving DecidableEq, Repr

/-- Zweck des Registers nach § 24. -/
inductive Zweck where
  | ueberwachung
  | erkenntnisseBedarf
  | gegenMehrfachbehandlung
  | praevention
  deriving DecidableEq, Repr

/-- Der Zweck je Register. -/
def zweck (tag : Datum) (r : Register) : Option Zweck :=
  Geltung.ab Geltung.ab2018 tag
    (match r with
     | .straferkenntnisse => .ueberwachung
     | .begutachtungen => .erkenntnisseBedarf
     | .substitution => .gegenMehrfachbehandlung
     | .todesfaelle => .praevention)

/-- Absatz des § 44, auf den sich ein Straferkenntnis stützt. -/
inductive Absatz44 where
  | abs1
  | abs2
  | abs3
  | abs4
  | abs4a
  | andere
  deriving DecidableEq, Repr

/-- § 24a Abs 2a Satz 1, erste Meldepflicht: rechtskräftige Straferkenntnisse nach § 44 Abs 1 Z 1 und 3 sowie Abs 2 bis 4.
    `ziffer` ist nur bei Abs 1 erheblich.

    @key p24a/abs2a/satz1 -/
def straferkenntnisMelden (tag : Datum) (absatz : Absatz44) (ziffer : Nat) (rechtskraeftig : Bool) : Option Bool :=
  Geltung.ab Geltung.ab2016 tag
    (rechtskraeftig && match absatz with
      | .abs1 => ziffer == 1 || ziffer == 3
      | .abs2 | .abs3 | .abs4 => true
      | .abs4a | .andere => false)

/-- § 24a Abs 2a Satz 1, zweite Meldepflicht: die über beschlagnahmte Vorräte an Suchtmitteln oder Drogenausgangsstoffen
    getroffenen Verfügungen. -/
def verfuegungMelden (tag : Datum) (ueberBeschlagnahmtenVorrat : Bool) : Option Bool :=
  Geltung.ab Geltung.ab2016 tag ueberBeschlagnahmtenVorrat

/-- Grundlage einer Begutachtung. -/
inductive Begutachtung where
  | paragraf12
  | paragraf35Abs3Z2
  | andere
  deriving DecidableEq, Repr

/-- § 24a Abs 3 Satz 1: Zu melden ist, wen die Begutachtung als Missbraucher von Suchtgift ergeben hat.

    @key p24a/abs3/satz1 -/
def begutachtungMelden (tag : Datum) (g : Begutachtung) (ergibtMissbrauch : Bool) : Option Bool :=
  Geltung.ab Geltung.ab2016 tag (g != .andere && ergibtMissbrauch)

/-- § 24b Abs 1 Satz 1: Zu melden ist, wer sich wegen Gewöhnung an Suchtgift einer Substitutionsbehandlung unterzieht.

    @key p24b/abs1/satz1 -/
def substitutionMelden (tag : Datum) (inBehandlung wegenGewoehnung : Bool) : Option Bool :=
  Geltung.ab Geltung.ab2016 tag (inBehandlung && wegenGewoehnung)

/-- Stationen des Meldewegs nach § 24a Abs 1. -/
inductive Ressortweg where
  | innenministerium
  | suchtmittelregister
  deriving DecidableEq, Repr

/-- § 24a Abs 1 Satz 1: Berichte der Kriminalpolizei an die Gesundheitsbehörde nach § 13 Abs 2b und § 14 Abs 2 gehen
    elektronisch über das Innenministerium, das sie an das Register meldet.

    @key p24a/abs1/satz1 -/
def kripoBerichtAnRegister (tag : Datum) (paragraf13Abs2bOder14Abs2 : Bool) : Option (List Ressortweg) :=
  Geltung.ab Geltung.ab2016 tag
    (if paragraf13Abs2bOder14Abs2 then [.innenministerium, .suchtmittelregister] else [])

/-- Inhalt der Meldung der Kriminalpolizei (§ 24a Abs 2, vollständig).

    @key p24a/abs2/satz1
    @key p24a/abs2/z1
    @key p24a/abs2/z2
    @key p24a/abs2/z3
    @key p24a/abs2/z4
    @key p24a/abs2/z5
    @key p24a/abs2/z6
    @key p24a/abs2/z7 -/
inductive DatumKripo where
  | identitaet
  | straftat
  | tatort
  | rechtsnormen
  | suchtmittelUndMissbrauchshinweise
  | datum
  | behoerde
  deriving DecidableEq, Repr

/-- Inhalt der Meldung eines Straferkenntnisses (§ 24a Abs 2a, vollständig; Z 4 und Z 6 nennen beide das Datum).

    @key p24a/abs2a/satz2
    @key p24a/abs2a/z1
    @key p24a/abs2a/z2
    @key p24a/abs2a/z3
    @key p24a/abs2a/z4
    @key p24a/abs2a/z5
    @key p24a/abs2a/z6
    @key p24a/abs2a/z7 -/
inductive DatumStraferkenntnis where
  | identitaet
  | straftat
  | rechtsnormen
  | datum
  | suchtmittelArtUndMenge
  | behoerde
  deriving DecidableEq, Repr

/-- Inhalt der Meldung nach einer Begutachtung (§ 24a Abs 3, vollständig).

    @key p24a/abs3/satz2
    @key p24a/abs3/z1
    @key p24a/abs3/z2
    @key p24a/abs3/z3
    @key p24a/abs3/z4/satz1
    @key p24a/abs3/z4/lita
    @key p24a/abs3/z4/litb
    @key p24a/abs3/z4/litc
    @key p24a/abs3/z4/litd
    @key p24a/abs3/z5
    @key p24a/abs3/z6
    @key p24a/abs3/z7
    @key p24a/abs3/z8 -/
inductive DatumBegutachtung where
  | identitaet
  | suchtgiftUndEinnahmeform
  | sonstigeSubstanzen
  | ergebnisMassnahmeZweckmaessig
  | ergebnisHingewirkt
  | ergebnisGruendeNichtHingewirkt
  | ergebnisLaufendeMassnahme
  | soziodemographisch
  | kenntniserlangung
  | datum
  | behoerde
  deriving DecidableEq, Repr

/-- Inhalt der Meldung an das Substitutionsregister (§ 24b Abs 1, vollständig).

    @key p24b/abs1/satz2
    @key p24b/abs1/z1
    @key p24b/abs1/z2
    @key p24b/abs1/z3
    @key p24b/abs1/z4
    @key p24b/abs1/z5
    @key p24b/abs1/z6 -/
inductive DatumSubstitution where
  | behandelter
  | arzt
  | beginn
  | ende
  | datum
  | behoerde
  deriving DecidableEq, Repr

/-- Anlass zur zusätzlichen Meldung des Substitutionsmittels (§ 24b Abs 2). -/
inductive Mittelanlass where
  /-- Z 1: nach § 8a Abs 1 gemeldetes Mittel. -/
  | meldungParagraf8a
  /-- Z 2: erstmalige Verordnung auf Substitutions-Dauerverschreibung. -/
  | ersteDauerverschreibung
  /-- Z 3: Änderung des Mittels. -/
  | aenderung
  deriving DecidableEq, Repr

/-- § 24b Abs 2: Gehört zur Meldung die Dosis?

    @key p24b/abs2/satz1
    @key p24b/abs2/z1
    @key p24b/abs2/z2
    @key p24b/abs2/z3
    @key p24b/abs2/s1 -/
def mitDosis (tag : Datum) (a : Mittelanlass) : Option Bool :=
  Geltung.ab Geltung.ab2016 tag (a != .meldungParagraf8a)

/-- § 24b Abs 3 Satz 2 und 4: Nichterscheinen ohne Abmachung für drei Monate ist eine Unterbrechung. Lesart: Die drei Monate
    laufen ab dem letzten wahrgenommenen Termin (nicht ab dem ersten versäumten). Am Tag, an dem sie voll sind, bleibt das
    Ergebnis offen. Ob eine vereinbarte Pause die Behandlung unterbricht, regeln die Sätze nicht; die Funktion beantwortet
    nur das Nichterscheinen.

    @key p24b/abs3/satz2
    @key p24b/abs3/satz4 -/
def unterbrochenDurchNichterscheinen (tag letzterTermin : Datum) (ohneAbmachung : Bool) : Option Wertung :=
  let frist := Datum.plusMonate letzterTermin 3
  Geltung.ab Geltung.ab2008 tag
    (if !ohneAbmachung || Datum.lt tag frist then .nein else if tag == frist then .offen else .ja)

/-- § 24b Abs 3 Satz 1: Beginn ist der erste Tag mit Rezept, Abgabe oder Anwendung, nach einer Unterbrechung der erste nach
    ihr. `tage`: die Tage mit solchen Handlungen. `unterbrochenBis`: letzter Tag der Unterbrechung; erst Tage nach ihm
    zählen (der Tag selbst ist kein Wiederbeginn).

    @key p24b/abs3/satz1 -/
def behandlungsBeginn (tag : Datum) (tage : List Datum) (unterbrochenBis : Option Datum) : Option (Option Datum) :=
  let nach := tage.filter fun d => match unterbrochenBis with | none => true | some u => Datum.lt u d
  Geltung.ab Geltung.ab2008 tag
    (nach.foldl (fun m d => match m with | none => some d | some b => if Datum.lt d b then some d else some b) none)

/-- Ergebnis zum Behandlungsende. -/
inductive Ende where
  | am (tag : Datum)
  /-- Satz 3 und Satz 5 geben verschiedene Tage. -/
  | unklar (rezept letzteHandlung : Datum)
  deriving DecidableEq, Repr

/-- § 24b Abs 3 Satz 3 und 5: Ende ist der letzte Tag mit Rezept, Abgabe oder Anwendung; beim Nichterscheinen nennt Satz 5
    das letzte Rezept. `letzteAbgabeOderAnwendung` ist die späteste Abgabe oder Anwendung vor der Unterbrechung. Ohne
    jede solche Handlung gibt es kein Ende (`some none`); ohne Rezept läuft Satz 5 leer, es gilt Satz 3.

    @key p24b/abs3/satz3
    @key p24b/abs3/satz5 -/
def behandlungsEnde (tag : Datum) (letztesRezept letzteAbgabeOderAnwendung : Option Datum) (durchNichterscheinen : Bool) :
    Option (Option Ende) :=
  Geltung.ab Geltung.ab2008 tag
    (match letztesRezept, letzteAbgabeOderAnwendung with
     | none, none => none
     | none, some d => some (.am d)
     | some r, none => some (.am r)
     | some r, some d =>
       if Datum.lt r d then (if durchNichterscheinen then some (.unklar r d) else some (.am d))
       else some (.am r))

/-- Wer an das Ministerium meldet oder übermittelt (§ 24c Abs 1). -/
inductive Melder where
  | innenministerium
  /-- Leiter der gerichtsmedizinischen Einheit oder Sachverständiger der Gerichtsmedizin. -/
  | gerichtsmedizin
  /-- Leiter der Einrichtung, die nach Sanitätspolizei- oder Krankenanstaltenrecht beschaut oder obduziert. -/
  | einrichtung
  | statistikAustria
  deriving DecidableEq, Repr

/-- Tatsachen zu einem Todesfall. -/
structure Todesfall where
  /-- Kausaler Zusammenhang mit Konsum von Suchtmitteln (Z 2). -/
  zusammenhang : Wertung
  /-- Hinweis auf einen solchen Zusammenhang (Z 1 und 3). -/
  hinweis : Wertung
  /-- Das Ministerium fordert die Unterlagen an (Abs 4). -/
  angefordert : Bool
  /-- Hinweise, dass Suchtmittel oder neue psychoaktive Substanzen todesursächlich gewesen sein sollen (Abs 4). -/
  konsumTodesursaechlich : Wertung
  deriving DecidableEq, Repr

/-- § 24c Abs 1 und 4: Besteht die Pflicht zur Meldung oder Übermittlung?

    @key p24c/abs1/satz1
    @key p24c/abs1/z1
    @key p24c/abs1/z2
    @key p24c/abs1/lita
    @key p24c/abs1/litb
    @key p24c/abs1/z3
    @key p24c/abs4 -/
def uebermitteln (tag : Datum) (m : Melder) (t : Todesfall) : Option Wertung :=
  let auf : Wertung := if t.angefordert then t.konsumTodesursaechlich else .nein
  Geltung.ab Geltung.ab2021 tag
    (match m with
     | .innenministerium => t.hinweis
     | .gerichtsmedizin | .einrichtung => Wertung.oder t.zusammenhang auf
     | .statistikAustria => Wertung.oder t.hinweis auf)

/-- Angaben der Meldung des Innenministeriums zu einem Todesfall (§ 24c Abs 2, „insbesondere“, nicht abschließend).

    @key p24c/abs2/satz1
    @key p24c/abs2/z1
    @key p24c/abs2/z2
    @key p24c/abs2/z3
    @key p24c/abs2/z4
    @key p24c/abs2/z5
    @key p24c/abs2/z6
    @key p24c/abs2/z7
    @key p24c/abs2/z8
    @key p24c/abs2/z9
    @key p24c/abs2/z10
    @key p24c/abs2/z11
    @key p24c/abs2/z12 -/
inductive DatumTodesfall where
  | identitaet
  | tagOrtTod
  | tagOrtAuffindung
  | leichenbeschauKripo
  | ueberdosierung
  | sonstigeSubstanzen
  | sonstigeTodesursache
  | sichergestellteStoffe
  | obduktionAngeordnet
  | kenntniserlangung
  | datum
  | behoerde
  deriving DecidableEq, Repr

theorem smgRegisterZweck :
    [Register.straferkenntnisse, .begutachtungen, .substitution, .todesfaelle].map (zweck heute)
      = [some .ueberwachung, some .erkenntnisseBedarf, some .gegenMehrfachbehandlung, some .praevention]
      ∧ zweck ⟨2018, 5, 24⟩ .substitution = none := by decide

theorem smgStraferkenntnisse :
    ([(Absatz44.abs1, 1), (.abs1, 2), (.abs1, 3), (.abs2, 1), (.abs3, 1), (.abs4, 1), (.abs4a, 1), (.andere, 1)].map
        fun p => straferkenntnisMelden heute p.1 p.2 true)
        = [some true, some false, some true, some true, some true, some true, some false, some false]
      ∧ straferkenntnisMelden heute .abs2 1 false = some false
      ∧ straferkenntnisMelden ⟨2015, 12, 31⟩ .abs2 1 true = none
      ∧ straferkenntnisMelden ⟨2016, 1, 1⟩ .abs2 1 true = some true := by decide

/-- § 24a Abs 2a Satz 1: auch die Verfügungen über beschlagnahmte Vorräte. -/
theorem smgVerfuegungenMelden :
    verfuegungMelden heute true = some true ∧ verfuegungMelden heute false = some false
      ∧ verfuegungMelden ⟨2015, 12, 31⟩ true = none ∧ verfuegungMelden ⟨2016, 1, 1⟩ true = some true := by decide

theorem smgBegutachtung :
    ([Begutachtung.paragraf12, .paragraf35Abs3Z2, .andere].map fun g =>
        (begutachtungMelden heute g true, begutachtungMelden heute g false))
      = [(some true, some false), (some true, some false), (some false, some false)]
      ∧ substitutionMelden heute true true = some true ∧ substitutionMelden heute true false = some false
      ∧ substitutionMelden heute false true = some false ∧ substitutionMelden ⟨2015, 12, 31⟩ true true = none := by decide

theorem smgKripoWeg :
    kripoBerichtAnRegister heute true = some [.innenministerium, .suchtmittelregister]
      ∧ kripoBerichtAnRegister heute false = some []
      ∧ kripoBerichtAnRegister ⟨2015, 12, 31⟩ true = none
      ∧ kripoBerichtAnRegister ⟨2016, 1, 1⟩ true = some [.innenministerium, .suchtmittelregister] := by decide

theorem smgSubstitutionsmittelDosis :
    [Mittelanlass.meldungParagraf8a, .ersteDauerverschreibung, .aenderung].map (mitDosis heute)
      = [some false, some true, some true] ∧ mitDosis ⟨2015, 12, 31⟩ .aenderung = none := by decide

/-- Letzter Termin am 30. September: die drei Monate sind am 30. Dezember voll. -/
theorem smgUnterbrechungGrenze :
    unterbrochenDurchNichterscheinen ⟨2026, 12, 29⟩ ⟨2026, 9, 30⟩ true = some .nein
      ∧ unterbrochenDurchNichterscheinen ⟨2026, 12, 30⟩ ⟨2026, 9, 30⟩ true = some .offen
      ∧ unterbrochenDurchNichterscheinen ⟨2026, 12, 31⟩ ⟨2026, 9, 30⟩ true = some .ja
      ∧ unterbrochenDurchNichterscheinen ⟨2027, 6, 1⟩ ⟨2026, 9, 30⟩ false = some .nein
      ∧ unterbrochenDurchNichterscheinen ⟨2008, 12, 19⟩ ⟨2008, 1, 1⟩ true = none := by decide

theorem smgBeginn :
    behandlungsBeginn heute [⟨2026, 3, 1⟩, ⟨2026, 2, 1⟩, ⟨2026, 8, 1⟩] none = some (some ⟨2026, 2, 1⟩)
      ∧ behandlungsBeginn heute [⟨2026, 2, 1⟩, ⟨2026, 8, 1⟩, ⟨2026, 7, 1⟩] (some ⟨2026, 6, 1⟩) = some (some ⟨2026, 7, 1⟩)
      ∧ behandlungsBeginn heute [⟨2026, 6, 1⟩] (some ⟨2026, 6, 1⟩) = some none
      ∧ behandlungsBeginn ⟨2008, 12, 19⟩ [] none = none := by decide

theorem smgEnde :
    behandlungsEnde heute (some ⟨2026, 5, 1⟩) none true = some (some (.am ⟨2026, 5, 1⟩))
      ∧ behandlungsEnde heute (some ⟨2026, 5, 1⟩) (some ⟨2026, 4, 1⟩) true = some (some (.am ⟨2026, 5, 1⟩))
      ∧ behandlungsEnde heute (some ⟨2026, 5, 1⟩) (some ⟨2026, 6, 1⟩) true
        = some (some (.unklar ⟨2026, 5, 1⟩ ⟨2026, 6, 1⟩))
      ∧ behandlungsEnde heute (some ⟨2026, 5, 1⟩) (some ⟨2026, 6, 1⟩) false = some (some (.am ⟨2026, 6, 1⟩))
      ∧ behandlungsEnde heute none (some ⟨2026, 6, 1⟩) true = some (some (.am ⟨2026, 6, 1⟩))
      ∧ behandlungsEnde heute none none false = some none
      ∧ behandlungsEnde heute (some ⟨2026, 5, 1⟩) (some ⟨2026, 5, 1⟩) true = some (some (.am ⟨2026, 5, 1⟩))
      ∧ behandlungsEnde ⟨2008, 12, 19⟩ (some ⟨2008, 1, 1⟩) none false = none
      ∧ behandlungsEnde ⟨2008, 12, 20⟩ none none false = some none := by decide

/-- Ein Todesfall ohne Hinweis. -/
def ohne : Todesfall := ⟨.nein, .nein, false, .nein⟩

theorem smgTodesfallMeldung :
    uebermitteln heute .innenministerium { ohne with hinweis := .ja } = some .ja
      ∧ uebermitteln heute .innenministerium { ohne with zusammenhang := .ja } = some .nein
      ∧ uebermitteln heute .gerichtsmedizin { ohne with zusammenhang := .ja } = some .ja
      ∧ uebermitteln heute .einrichtung { ohne with zusammenhang := .offen } = some .offen
      ∧ uebermitteln heute .einrichtung { ohne with hinweis := .ja } = some .nein
      ∧ uebermitteln heute .statistikAustria { ohne with hinweis := .ja } = some .ja
      ∧ uebermitteln ⟨2020, 12, 31⟩ .innenministerium ohne = none := by decide

/-- § 24c Abs 4: auf Anforderung auch ohne Hinweis, wenn der Konsum todesursächlich gewesen sein soll; nicht vom
    Innenministerium. -/
theorem smgTodesfallAufAnforderung :
    ([Melder.innenministerium, .gerichtsmedizin, .einrichtung, .statistikAustria].map fun m =>
        uebermitteln heute m ⟨.nein, .nein, true, .ja⟩) = [some .nein, some .ja, some .ja, some .ja]
      ∧ uebermitteln heute .statistikAustria ⟨.nein, .nein, false, .ja⟩ = some .nein := by decide

end AustrianLawLean.SMG.Register

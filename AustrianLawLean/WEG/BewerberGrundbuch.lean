import AustrianLawLean.GBG.Rangordnung
import AustrianLawLean.GBG.RangordnungWirkung
import AustrianLawLean.WEG.Beschluss
import AustrianLawLean.Grundlagen.Wertung

/-!
# Grundbücherliche Sicherung, Nachfinanzierung und Rangordnung (§§ 40, 41, 42 WEG 2002)

Fassung: RIS, geltende Fassung am 22. Dezember 2026, CC BY 4.0, WEG 2002 (Gesetzesnummer `20001921`): § 40 (`NOR40029925`), § 41 (`NOR40120313`), § 42 (`NOR40029927`).

Zitate:
* **§ 40 WEG 2002:**
  * § 40 Abs 1: „Auf Antrag des Liegenschaftseigentümers ist im Grundbuch anzumerken, dass für die Begründung von Wohnungseigentum die Verpfändung bis zu einem bestimmten Betrag vorbehalten wird (Anmerkung der vorbehaltenen Verpfändung).“
  * § 40 Abs 2 Satz 1: „Auf Antrag des Wohnungseigentumsbewerbers oder des Wohnungseigentumsorganisators ist die Zusage der Einräumung des Wohnungseigentums im Grundbuch anzumerken (Anmerkung der Einräumung von Wohnungseigentum).“
  * § 40 Abs 2 Satz 2: „Ist der Wohnungseigentumsorganisator nicht alleiniger Liegenschaftseigentümer, so ist dazu die Zustimmung des alleinigen Eigentümers beziehungsweise aller (anderen) Miteigentümer der Liegenschaft erforderlich; einer öffentlichen Beglaubigung dieser Zustimmungserklärungen bedarf es nicht.“
  * § 40 Abs 2 Satz 3: „In der Anmerkung sind der Wohnungseigentumsbewerber und die Bezeichnung des wohnungseigentumstauglichen Objekts anzuführen.“
  * § 40 Abs 2 Satz 4: „Die Anmerkung kann auf Grund eines Rechtsgeschäfts unter Lebenden oder von Todes wegen mit Rang wahrender Wirkung an den Erwerber des Rechts auf Einräumung des Wohnungseigentums übertragen werden (Anmerkung der Übertragung des Rechts auf Wohnungseigentumseinräumung); diese Anmerkung erfolgt auf Antrag des bisherigen oder des neuen Wohnungseigentumsbewerbers mit Zustimmung des jeweils anderen.“
  * § 40 Abs 3: „Gleichzeitig mit der erstmaligen Eintragung einer Anmerkung nach Abs. 1 oder 2 sind in der Aufschrift des Gutsbestandsblatts die Worte … Wohnungseigentum in Vorbereitung … einzutragen.“
  * § 40 Abs 4 Satz 1: „Wird an dem in der Anmerkung der Einräumung von Wohnungseigentum angeführten wohnungseigentumstauglichen Objekt Wohnungseigentum begründet, so kann der eingetragene Wohnungseigentumsbewerber die Einverleibung seines Eigentums am Mindestanteil und des Wohnungseigentums im Rang dieser Anmerkung auch dann verlangen, wenn die Liegenschaft nach der Anmerkung einem Dritten übertragen oder belastet wurde.“
  * § 40 Abs 4 Satz 2: „§ 57 Abs. 1 GBG 1955 ist entsprechend anzuwenden.“
  * § 40 Abs 4 Satz 3: „Von der Löschung sind jedoch folgende Eintragungen ausgenommen:“
  * § 40 Abs 4 Z 1: „Veräußerungsverbote gemäß § 49 des Wohnbauförderungsgesetzes 1984 oder nach den landesgesetzlichen Vorschriften für die Wohnbauförderung und Wohnhaussanierung,“
  * § 40 Abs 4 Z 2: „Eintragungen, zu deren Übernahme sich der Wohnungseigentumsbewerber gegenüber dem Liegenschaftseigentümer verpflichtet hat, und“
  * § 40 Abs 4 Z 3: „Pfandrechte im Rang einer Anmerkung der vorbehaltenen Verpfändung, sofern diese der Anmerkung der Einräumung von Wohnungseigentum im Rang vorging, bis zum angemerkten Betrag.“
  * § 40 Abs 5 Satz 1: „Die Anmerkung der vorbehaltenen Verpfändung darf, wenn im Rang danach eine Anmerkung der Einräumung von Wohnungseigentum und nach dieser ein Pfandrecht eingetragen ist, nur mit Zustimmung des Pfandgläubigers gelöscht werden.“
  * § 40 Abs 5 Satz 2: „Die Anmerkung der Einräumung von Wohnungseigentum darf vor den in Abs. 4 genannten Eintragungen nur mit Zustimmung des eingetragenen Wohnungseigentumsbewerbers gelöscht werden.“
* **§ 41 WEG 2002:**
  * § 41 Abs 1 Satz 1: „Ist zwischen Wohnungseigentumsorganisator und Wohnungseigentumsbewerber schriftlich vereinbart, dass der Wohnungseigentumsorganisator dem Wohnungseigentumsbewerber Kostensteigerungen (Bau- einschließlich der Finanzierungskosten, jedoch nicht Grundbeschaffungskosten) in Rechnung stellen darf, so ist dieser verpflichtet, einer zusätzlichen Hypothekardarlehensaufnahme zur Finanzierung der Bauvollendung über den bereits eingetragenen oder vorbehaltenen (§ 40 Abs. 1) Pfandbetrag hinaus zuzustimmen.“
  * § 41 Abs 1 Satz 2: „Die Höhe des zusätzlichen Pfandbetrags hat das Gericht in entsprechender Anwendung des § 273 ZPO festzusetzen.“
  * § 41 Abs 1 Satz 3: „Den beiderseitigen Ansprüchen wird durch diese Entscheidung nicht vorgegriffen.“
  * § 41 Abs 2: „Wenn über das Vermögen des Wohnungseigentumsorganisators ein Insolvenzverfahren eröffnet wurde oder die Voraussetzungen für die Eröffnung eines Konkursverfahrens vorliegen oder ein Insolvenzverfahren nur mangels kostendeckenden Vermögens nicht eröffnet wurde, entscheidet darüber, ob der Aufnahme zusätzlicher Hypothekardarlehen zur Finanzierung der Bauvollendung zugestimmt wird, die nach Köpfen berechnete Mehrheit der Wohnungseigentumsbewerber.“
* **§ 42 WEG 2002:**
  * § 42 Abs 1 Satz 1: „Ist auf einer Liegenschaft zumindest eine Anmerkung der Einräumung von Wohnungseigentum (§ 40 Abs. 2) eingetragen oder das Miteigentum an einem Anteil auf Grund eines Vertrags einverleibt, der Anspruch auf eine derartige Anmerkung gibt, so ist auf Antrag des nach § 12 BTVG bestellten Treuhänders im Grundbuch die unbefristete Rangordnung für die beabsichtigte Einräumung von Wohnungseigentum anzumerken.“
  * § 42 Abs 1 Satz 2: „In dieser Anmerkung ist der Treuhänder anzugeben.“
  * § 42 Abs 1 Satz 3: „Der Antragsteller hat seine Bestellung zum Treuhänder durch eine beglaubigte Bestätigung des Bauträgers oder durch einen Gerichtsbeschluss nachzuweisen.“
  * § 42 Abs 1 Satz 4: „Ist der Bauträger nicht Liegenschaftseigentümer (Bauberechtigter), so ist überdies eine beglaubigte Erklärung des Liegenschaftseigentümers (Bauberechtigten) über seine Zustimmung zur Eintragung dieser Anmerkung vorzulegen; in der Zustimmungserklärung muss der Bauträger angegeben sein.“
  * § 42 Abs 2 Satz 1: „Die Anmerkung hat folgende Rechtswirkungen:“
  * § 42 Abs 2 Z 1: „Soweit für wohnungseigentumstaugliche Objekte noch keine Wohnungseigentumsbewerber vorhanden sind, übt der Treuhänder die Rechte aus, die Wohnungseigentumsbewerbern nach § 41 Abs. 2 und § 44 zustehen würden.“
  * § 42 Abs 2 Z 2: „Wohnungseigentumsbewerber können die Anmerkung der Einräumung von Wohnungseigentum im Rang der Anmerkung der Rangordnung verlangen.“
  * § 42 Abs 3: „Die Anmerkung kann nur auf Antrag des Treuhänders gelöscht werden.“
  * § 42 Abs 4 Satz 1: „Im Fall des § 7 Abs. 6 Z 3 BTVG ist anstelle eines Treuhänders der Bauträger, der zugleich Liegenschaftseigentümer (Bauberechtigter) ist, unter den in Abs. 1 erster Satz genannten Voraussetzungen antragsberechtigt.“
  * § 42 Abs 4 Satz 2: „Der Antrag bedarf der Beglaubigung.“
  * § 42 Abs 4 Satz 3: „Der Bauträger hat die Gewährung der Förderung durch Vorlage der schriftlichen Förderungszusicherung (§ 7 Abs. 6 Z 3 lit. a BTVG) nachzuweisen.“
  * § 42 Abs 4 Satz 4: „In der Anmerkung ist das Vorliegen einer öffentlichen Förderung im Sinne des § 7 Abs. 6 Z 3 BTVG anzugeben.“
  * § 42 Abs 5: „Die Anmerkung nach Abs. 4 hat nur die Rechtswirkung des Abs. 2 Z 2.“
  * § 42 Abs 6: „Die Anmerkung nach Abs. 4 kann nur auf Antrag des Bauträgers mit einer beglaubigten Zustimmungserklärung jener Wohnungseigentumsbewerber gelöscht werden, für die eine Anmerkung der Einräumung von Wohnungseigentum eingetragen ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 22. Dezember 2026, Justiz (RIS), mit Text, erste 10 Treffer: § 40 (25), § 41 (0: unter dieser Norm nichts verzeichnet), § 42 (3). Nicht abgefragt: VwGH und VfGH. Gelesen und gerechnet:

* § 40 Abs 2, OGH **RS0127718** (`ECLI:AT:OGH0002:2012:RS0127718`, 1Ob11/12t; 5Ob92/15p; 6Ob171/19v; 2020-06-25): »Auch die Zusage der Einräumung von Wohnungseigentum zu Gunsten schlichter Miteigentümer ist als tauglicher Gegenstand für eine Anmerkung nach § 40 Abs 2 WEG 2002 zu sehen, weil diese nicht nur den Schutz des Erwerbs des Mindestanteils, sondern auch des darüber hinausgehenden Erwerbs des Wohnungseigentums als beschränktes dingliches Nutzungs‑ und Verfügungsrecht bezweckt.«
* § 40 Abs 2, OGH **RS0118477** (`ECLI:AT:OGH0002:2003:RS0118477`, 5Ob192/03a; 5Ob74/08f; 5Ob233/09i; 2Ob210/13s; 10Ob59/22g; 2023-04-25): »Für eine Anmerkung der Übertragung des Rechts auf Wohnungseigentumseinräumung im Sinn des § 40 Abs 2 vierter Satz WEG 2002 ist keine Aufsandungserklärung erforderlich. Es handelt sich nicht um den grundbücherlichen Erwerb oder die Umänderung eines dinglichen Rechts im Sinn des § 26 Abs 2 GBG.«
* § 40 Abs 2, OGH **RS0109567** (`ECLI:AT:OGH0002:1998:RS0109567`, 5Ob22/98s; 5Ob39/98s; 5Ob38/98v; 5Ob244/00v; 5Ob304/02w; 5Ob154/03p; 5Ob184/03z; 5Ob31/07f; 5Ob92/15p; 5Ob241/18d; 2019-03-20): »Jedenfalls dann, wenn das Objekt noch gar nicht besteht, wird es weder durch bloße Anführung einer topographischen Nummer noch durch bloße Anführung der einzelnen Räume ohne genaue Beschreibung der Lage im Haus objektivierbar bezeichnet, sodaß in diesen Fällen der zu schützende (und erst zu begründende) Miteigentumsanteil unbestimmt bleibt. Durch die Bezugnahme auf einen bestimmten Bauplan kann jedoch eine hinreichende Konkretisierung erfolgen.«
* § 40 Abs 4, OGH **RS0113522** (`ECLI:AT:OGH0002:2000:RS0113522`, 5Ob164/99z; 5Ob224/03g; 5Ob168/06a; 5Ob175/07g; 5Ob181/08s; 5Ob18/09x; 1Ob11/12t; 5Ob6/16t; 5Ob100/16s; 5Ob24/18t; 5Ob116/18x; 5Ob197/19k; 5Ob91/20y; 5Ob123/21f; 8Ob26/21p; 10Ob59/22g; 2023-04-25): »Die Anmerkung der Einräumung von Wohnungseigentum gemäß § 24a Abs 2 WEG bewirkt, dass in der Folge die Einverleibung des Wohnungseigentumsrechts im Rang dieser Anmerkung auch dann verlangt werden kann, wenn die Liegenschaft nach dieser Anmerkung belastet worden ist.« (zu § 24a WEG 1975).
* § 40 Abs 4, OGH **RS0060997** (`ECLI:AT:OGH0002:1966:RS0060997`, 5Ob128/66; 5Ob252/73; 3Ob551/83; 5Ob76/84; 3Ob14/87; 5Ob123/89; 5Ob49/90; 5Ob1/94; 5Ob187/97d; 5Ob125/99i; 5Ob281/04s; 5Ob282/08v; 5Ob18/09x; 3Ob243/09w; 5Ob36/14a; 5Ob45/14z; 5Ob129/17g; 5Ob231/18h; 5Ob123/21f; 2022-02-10): »Die Vorschrift des § 57 GBG ist einschränkend dahin auszulegen, dass nach dieser Gesetzesstelle über Antrag des Erwerbers nur jene Zwischeneintragungen zu löschen sind, welche eine Beeinträchtigung der dinglichen Rechte des Erwerbers bedeuten würden, nicht aber solche, die sich auf ein Recht beziehen, das der Anmerkung im Range vorausgeht, oder die keine neue Belastung der dinglichen Rechte des bisher Berechtigten enthalten (vgl Klang 2.Auflage II S 381, Bartsch, Das Österreichische AllgGBG S 484; EvBl 1951/242; JBl 1957,36).«
* § 40 Abs 4, OGH **RS0061019** (`ECLI:AT:OGH0002:1990:RS0061019`, 5Ob49/90; 5Ob187/97d; 5Ob129/17g; 5Ob231/18h; 5Ob123/21f; 2022-02-10): »Der Erwerber muß sich auch jene Zwischeneintragungen gefallen lassen, die ohne seine Zustimmung hätten erwirkt werden können, wenn er schon im Zeitpunkt der Anmerkung einverleibt gewesen wäre.«
* § 40 Abs 4, OGH **RS0112058** (`ECLI:AT:OGH0002:1999:RS0112058`, 5Ob125/99i; 5Ob120/99d; 5Ob236/00t; 5Ob245/00s; 5Ob78/04p; 5Ob281/04s; 5Ob18/09x; 5Ob45/14z; 5Ob123/21f; 2022-02-10): »Zwischeneintragungen, die der mit dem Rang der Vormerkung oder Rangordnungsanmerkung einverleibte Eigentümer auch dann gegen sich gelten lassen müsste, wäre sein Eigentum schon im Zeitpunkt der Vormerkung oder Anmerkung einverleibt gewesen, sind daher nicht zu löschen.«
* § 42 Abs 1, OGH **RS0117895** (`ECLI:AT:OGH0002:2003:RS0117895`, 5Ob166/03b; 2003-07-08): »Der Fall des Miteigentums ist hier nicht ausdrücklich geregelt, analog § 40 Abs 2 WEG 2002 wird aber auch hier die Zustimmung aller Miteigentümer zu fordern sein.« (Analogie laut Rechtssatz).
* § 42 Abs 2, OGH **RS0131933** (`ECLI:AT:OGH0002:2018:RS0131933`, 5Ob191/17z; 2018-01-18): »Der Treuhänder nach § 12 BTVG wird weder in seinen bücherlichen Rechten noch an seinen sonst rechtlich geschützten Interessen dadurch verletzt, dass ein Wohnungseigentumsbewerber die Anmerkung der Zusage von Wohnungseigentum im Rang dieser Treuhänderrangordnung beantragt, ohne den Treuhänder in diese Antragstellung miteinzubeziehen.«

Nicht übernommen:
* RS0060931 (Grundbuchsbereinigung nach §§ 130, 131 GBG): kein Antragsrecht, Verfahren von Amts wegen.
* RS0060988 (§ 57 GBG, Eintragungen mit vorgehendem Rang): in `zuLoeschen40` mit RS0060997 erfasst.
* RS0118798 (§ 42 nicht, Klage als Weg zur Durchsetzung): bei § 43 gerechnet (`KlageEinverleibung`).

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 40 Abs 4 Satz 3 Z 3: ‚bis zum angemerkten Betrag‘ wird auf die Pfandrechte im Rang der vorbehaltenen Verpfändung zusammen bezogen. Ohne Vorrang der
  Verpfändungsanmerkung ist nichts ausgenommen; ob der Rest zu löschen ist, folgt § 57 Abs 1 GBG (RS0060997, RS0061019).
* § 40 Abs 2 Satz 4: ‚Rang wahrend‘ wird als Fortbestand der Einlaufzahl der ursprünglichen Anmerkung gelesen.
* § 40 Abs 5 Satz 2: ‚vor den in Abs. 4 genannten Eintragungen‘ wird als zeitlich vor der Einverleibung im Rang der Anmerkung gelesen; nach ihr sagt der Satz nichts.
* § 41 Abs 2 sagt ‚die nach Köpfen berechnete Mehrheit der Wohnungseigentumsbewerber‘; gerechnet als mehr als die Hälfte aller Bewerber.
* § 42 Abs 2 Z 1: Wie viele Köpfe oder Stimmen der Treuhänder in § 41 Abs 2 hat, sagt der Text nicht.

## Befunde

* **Anmerkungen (`vorbehalt40_beispiele`, `anmerkung40_beispiele`, `uebertragung40_beispiele`).**
* **Rang und Löschung (`rang40_beispiele`, `vorbehaltBetraege_beispiele`, `nichtAusgenommen40_beispiele`, `zuLoeschen40_beispiele`, `loeschungSchutz_beispiele`).**
* **Nachfinanzierung (`zustimmung41_beispiele`, `mehrheit41_beispiele`).**
* **Rangordnung (`rangordnung42_beispiele`, `treuhaender_beispiele`, `loeschung42_beispiele`).**

**Annahmen:** Ränge als Einlaufzahlen (`GBG.Rangordnung.geht_vor`); Beträge in Cent.

## Mutationstest

`tools/mutiere.py`, `-j 2`, 22. Dezember 2026: 81 Mutanten, 75 gültig, 74 getötet, 1 überlebt (gleichwertig: Operanden von ‚und‘ vertauscht), 6 ungültig. Ohne brechenden Mutanten nur die Sätze über unerhebliche Umstände.

## Nicht modelliert

* @nicht-modelliert p41/abs1/satz3: Klarstellung, dass die Entscheidung die beiderseitigen Ansprüche nicht vorwegnimmt; keine eigene Rechenregel.
* Die Verbücherung selbst (GBG), die Höhe der zusätzlichen Pfandsumme (Gericht, § 273 ZPO) und die Beglaubigungsform.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 40, 41, 42 WEG 2002, OGH RS0127718, RS0118477, RS0109567, RS0113522, RS0060997, RS0061019, RS0112058, RS0117895, RS0131933 | `anmerkung40_beispiele`, `rang40_beispiele`, `zuLoeschen40_beispiele`, `zustimmung41_beispiele`, `mehrheit41_beispiele`, `rangordnung42_beispiele`

namespace AustrianLawLean.WEG.BewerberGrundbuch

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## § 40 Abs 1 bis 3: Anmerkungen -/

/-- § 40 Abs 1: Auf Antrag des Liegenschaftseigentümers ist die vorbehaltene Verpfändung bis zu einem Betrag anzumerken.

    @key p40/abs1 -/
def vorbehaltAnzumerken (antragEigentuemer : Bool) (betrag : Option Nat) : Wertung :=
  if antragEigentuemer && betrag.isSome then .ja else .offen

/-- Antrag und bestimmter Betrag. -/
theorem vorbehalt40_beispiele :
    vorbehaltAnzumerken true (some 100) = .ja ∧ vorbehaltAnzumerken true none = .offen ∧
    vorbehaltAnzumerken false (some 100) = .offen := by decide

/-- Ein Antrag auf Anmerkung der Einräumung. -/
structure Antrag40 where
  /-- Antrag des Bewerbers oder des Organisators. -/
  berechtigterAntrag : Bool
  organisatorAlleinEigentuemer : Bool
  /-- Zustimmung des alleinigen Eigentümers oder aller (anderen) Miteigentümer. -/
  zustimmungAller : Bool
  bewerberAngefuehrt : Bool
  /-- Das Objekt ist objektivierbar bezeichnet, etwa durch Bauplan (RS0109567; Wertung). -/
  objektBestimmt : Wertung
  /-- Die Zustimmungserklärungen sind öffentlich beglaubigt (nicht nötig). -/
  zustimmungBeglaubigt : Bool
  /-- Der Bewerber ist schon schlichter Miteigentümer (RS0127718: hindert nicht). -/
  bewerberSchlichterMiteigentuemer : Bool

/-- § 40 Abs 2 Satz 1 bis 3 mit RS0109567: Ist die Zusage anzumerken? Antrag, gegebenenfalls Zustimmung, Bewerber und Objekt. Ob das Objekt objektivierbar
    bezeichnet ist, ist Wertung; ist sie offen, ist das Ergebnis offen.

    @key p40/abs2/satz1
    @key p40/abs2/satz2
    @key p40/abs2/satz3 -/
def anmerkung40 (a : Antrag40) : Wertung :=
  if a.berechtigterAntrag && (a.organisatorAlleinEigentuemer || a.zustimmungAller) && a.bewerberAngefuehrt then a.objektBestimmt else .nein

/-- Vollständiger Antrag bei fremdem Eigentum. -/
def musterAntrag40 : Antrag40 :=
  { berechtigterAntrag := true, organisatorAlleinEigentuemer := false, zustimmungAller := true, bewerberAngefuehrt := true,
    objektBestimmt := .ja, zustimmungBeglaubigt := false, bewerberSchlichterMiteigentuemer := false }

/-- Jede Voraussetzung; Beglaubigung nicht; alleiniger Organisator braucht keine Zustimmung. -/
theorem anmerkung40_beispiele :
    anmerkung40 musterAntrag40 = .ja ∧ anmerkung40 { musterAntrag40 with berechtigterAntrag := false } = .nein ∧
    anmerkung40 { musterAntrag40 with zustimmungAller := false } = .nein ∧
    anmerkung40 { musterAntrag40 with zustimmungAller := false, organisatorAlleinEigentuemer := true } = .ja ∧
    anmerkung40 { musterAntrag40 with bewerberAngefuehrt := false } = .nein ∧
    anmerkung40 { musterAntrag40 with objektBestimmt := .nein } = .nein ∧
    anmerkung40 { musterAntrag40 with objektBestimmt := .offen } = .offen := by decide

/-- § 40 Abs 2 Satz 2: Eine öffentliche Beglaubigung der Zustimmungen ist nicht nötig. -/
theorem anmerkung40_ohne_beglaubigung (a : Antrag40) :
    anmerkung40 { a with zustimmungBeglaubigt := true } = anmerkung40 { a with zustimmungBeglaubigt := false } := rfl

/-- RS0127718: Auch zu Gunsten schlichter Miteigentümer. -/
theorem anmerkung40_miteigentuemer (a : Antrag40) :
    anmerkung40 { a with bewerberSchlichterMiteigentuemer := true } = anmerkung40 { a with bewerberSchlichterMiteigentuemer := false } := rfl

/-- Zur Übertragung. -/
structure Uebertragung40 where
  rechtsgeschaeftOderTodesfall : Bool
  antragEines : Bool
  zustimmungAnderer : Bool
  /-- Eine Aufsandungserklärung liegt vor (nicht nötig, RS0118477). -/
  aufsandung : Bool

/-- § 40 Abs 2 Satz 4: Die Übertragung des Rechts mit Rang wahrender Wirkung: auf Grund Rechtsgeschäfts unter Lebenden oder von Todes wegen, auf Antrag des
    bisherigen oder neuen Bewerbers mit Zustimmung des jeweils anderen. Eine Aufsandungserklärung ist nicht nötig (RS0118477).

    @key p40/abs2/satz4 -/
def uebertragungAnzumerken (u : Uebertragung40) : Bool := u.rechtsgeschaeftOderTodesfall && u.antragEines && u.zustimmungAnderer

/-- § 40 Abs 2 Satz 4 („mit Rang wahrender Wirkung“): Der Rang der übertragenen Anmerkung bleibt der der ursprünglichen Anmerkung (Einlaufzahl
    `rangAnmerkung`); ohne wirksame Übertragung gibt es für den Erwerber keinen. -/
def rangNachUebertragung (u : Uebertragung40) (rangAnmerkung : Nat) : Option Nat :=
  if uebertragungAnzumerken u then some rangAnmerkung else none

/-- Titel, Antrag und Zustimmung. -/
theorem uebertragung40_beispiele :
    uebertragungAnzumerken ⟨true, true, true, false⟩ = true ∧ uebertragungAnzumerken ⟨false, true, true, false⟩ = false ∧
    uebertragungAnzumerken ⟨true, false, true, false⟩ = false ∧ uebertragungAnzumerken ⟨true, true, false, true⟩ = false ∧
    rangNachUebertragung ⟨true, true, true, false⟩ 7 = some 7 ∧ rangNachUebertragung ⟨true, true, false, false⟩ 7 = none := by decide

/-- RS0118477: Die Aufsandungserklärung ändert nichts. -/
theorem aufsandung_unerheblich (u : Uebertragung40) :
    uebertragungAnzumerken { u with aufsandung := true } = uebertragungAnzumerken { u with aufsandung := false } := rfl

/-- § 40 Abs 3: Mit der erstmaligen Eintragung einer Anmerkung nach Abs 1 oder 2 ist die Aufschrift einzutragen.

    @key p40/abs3 -/
def aufschriftEinzutragen (erstmalig : Bool) : Wertung := if erstmalig then .ja else .offen

/-- Nur beim ersten Mal ausdrücklich. -/
theorem aufschrift_beispiele : aufschriftEinzutragen true = .ja ∧ aufschriftEinzutragen false = .offen := by decide

/-! ## § 40 Abs 4: Rang und Löschung -/

/-- Zur Einverleibung im Rang. -/
structure Ranglage40 where
  angemerkt : Bool
  begruendetAmObjekt : Bool
  /-- Die Liegenschaft wurde nach der Anmerkung übertragen oder belastet. -/
  spaeterUebertragenOderBelastet : Bool

/-- § 40 Abs 4 Satz 1: Kann die Einverleibung im Rang der Anmerkung verlangt werden? Angemerkt und Wohnungseigentum am angeführten Objekt begründet; auch wenn
    die Liegenschaft später übertragen oder belastet wurde (RS0113522).

    @key p40/abs4/satz1 -/
def einverleibungImRang (l : Ranglage40) : Wertung := if l.angemerkt && l.begruendetAmObjekt then .ja else .offen

/-- Die spätere Belastung schadet nicht. -/
theorem rang40_beispiele :
    einverleibungImRang ⟨true, true, true⟩ = .ja ∧ einverleibungImRang ⟨true, true, false⟩ = .ja ∧
    einverleibungImRang ⟨true, false, false⟩ = .offen ∧ einverleibungImRang ⟨false, true, false⟩ = .offen := by decide

/-- Die spätere Übertragung oder Belastung ändert nichts (RS0113522). -/
theorem belastung_unerheblich (a b : Bool) : einverleibungImRang ⟨a, b, true⟩ = einverleibungImRang ⟨a, b, false⟩ := rfl

/-- § 40 Abs 4 Z 3: Die Pfandrechte im Rang der vorgehenden Verpfändungsanmerkung bleiben bis zum angemerkten Betrag (zusammen, der Reihe nach). -/
def vorbehaltBetraege : Nat → List Nat → List Nat
  | _, [] => []
  | grenze, b :: rest => min b grenze :: vorbehaltBetraege (grenze - b) rest

/-- Die Grenze wird der Reihe nach verbraucht. -/
theorem vorbehaltBetraege_beispiele :
    vorbehaltBetraege 100 [60, 60, 10] = [60, 40, 0] ∧ vorbehaltBetraege 100 [30] = [30] ∧ vorbehaltBetraege 0 [30] = [0] := by
  decide

/-- § 40 Abs 4 Z 3: Was von den Pfandrechten im Rang der Verpfändungsanmerkung nicht ausgenommen ist, je Pfandrecht: ging die Verpfändungsanmerkung der
    Einräumungsanmerkung im Rang vor (`vorbehaltVorging`), nur der Teil über dem angemerkten Betrag (der Reihe nach verbraucht, `vorbehaltBetraege`), sonst
    alles. -/
def nichtAusgenommen40 (vorbehaltVorging : Bool) (grenze : Nat) (betraege : List Nat) : List Nat :=
  if vorbehaltVorging then List.zipWith (· - ·) betraege (vorbehaltBetraege grenze betraege) else betraege

/-- Ausgenommen nur bei Vorrang und nur bis zum angemerkten Betrag. -/
theorem nichtAusgenommen40_beispiele :
    nichtAusgenommen40 true 100 [60, 60, 10] = [0, 20, 10] ∧ nichtAusgenommen40 true 100 [30] = [0] ∧
    nichtAusgenommen40 false 100 [60, 60] = [60, 60] := by decide

/-- Eine Eintragung nach § 40 Abs 4. -/
inductive Zwischeneintragung40 where
  /-- Veräußerungsverbot nach Wohnbauförderungsrecht (Z 1). -/
  | verbotWohnbaufoerderung
  /-- Vom Bewerber übernommene Eintragung (Z 2). -/
  | uebernommen
  /-- Pfandrecht im Rang einer Verpfändungsanmerkung (Z 3); `nichtAusgenommen` ist der Betrag daraus (`nichtAusgenommen40`). -/
  | pfandrechtImVorbehalt (nichtAusgenommen : Nat)
  | sonstige
  deriving DecidableEq, Repr

/-- § 40 Abs 4 Satz 2 und 3 mit § 57 Abs 1 GBG und RS0060997, RS0061019, RS0112058: Zu löschen ist eine Eintragung nach der Anmerkung, die nicht ausgenommen ist
    und die Rechte beeinträchtigt. Ein Recht, das der Anmerkung im Rang vorgeht, bleibt; ebenso, was ohne Zustimmung erwirkbar gewesen wäre
    (`ohneZustimmungErwirkbar`, Wertung), und was die Rechte des Erwerbers nicht beeinträchtigt (`beeintraechtigt`, Wertung, RS0060997). Bei einem
    Pfandrecht nach Z 3 ist nur der nicht ausgenommene Betrag zu löschen; `rangEintrag` ist dessen Einlaufzahl, nicht der gewahrte Rang.

    @key p40/abs4/satz2
    @key p40/abs4/satz3
    @key p40/abs4/z1
    @key p40/abs4/z2
    @key p40/abs4/z3 -/
def zuLoeschen40 (rangAnmerkung rangEintrag : Nat) (art : Zwischeneintragung40) (ohneZustimmungErwirkbar beeintraechtigt : Wertung) : Wertung :=
  if !GBG.Rangordnung.geht_vor rangAnmerkung rangEintrag then .nein
  else
    let nach57 := GBG.RangordnungWirkung.zuLoeschen57 true true (GBG.Rangordnung.geht_vor rangAnmerkung rangEintrag) ohneZustimmungErwirkbar beeintraechtigt
    match art with
    | .sonstige => nach57
    | .pfandrechtImVorbehalt rest => if rest = 0 then .nein else nach57
    | _ => .nein

/-- Nur spätere, beeinträchtigende, nicht ausgenommene; beim Pfandrecht nach Z 3 nur, wenn etwas über dem angemerkten Betrag liegt. -/
theorem zuLoeschen40_beispiele :
    zuLoeschen40 10 20 .sonstige .nein .ja = .ja ∧ zuLoeschen40 10 5 .sonstige .nein .ja = .nein ∧ zuLoeschen40 10 10 .sonstige .nein .ja = .nein ∧
    zuLoeschen40 10 20 .sonstige .ja .ja = .nein ∧ zuLoeschen40 10 20 .sonstige .offen .ja = .offen ∧
    zuLoeschen40 10 20 .sonstige .nein .nein = .nein ∧ zuLoeschen40 10 20 .sonstige .nein .offen = .offen ∧
    zuLoeschen40 10 20 .verbotWohnbaufoerderung .nein .ja = .nein ∧ zuLoeschen40 10 20 .uebernommen .nein .ja = .nein ∧
    zuLoeschen40 10 20 (.pfandrechtImVorbehalt 0) .nein .ja = .nein ∧ zuLoeschen40 10 20 (.pfandrechtImVorbehalt 1) .nein .ja = .ja ∧
    zuLoeschen40 10 20 (.pfandrechtImVorbehalt 1) .ja .ja = .nein := by decide

/-! ## § 40 Abs 5: Löschung der Anmerkungen -/

/-- § 40 Abs 5 Satz 1: Folgen auf die Verpfändungsanmerkung die Einräumungsanmerkung und darauf ein Pfandrecht, nur mit Zustimmung des Pfandgläubigers.

    @key p40/abs5/satz1 -/
def vorbehaltLoeschbar (einraeumungDanach pfandDanach pfandglaeubigerStimmtZu : Bool) : Wertung :=
  if einraeumungDanach && pfandDanach && !pfandglaeubigerStimmtZu then .nein else .offen

/-- § 40 Abs 5 Satz 2: Vor den Eintragungen nach Abs 4 nur mit Zustimmung des Bewerbers.

    @key p40/abs5/satz2 -/
def einraeumungLoeschbar (nachDenEintragungenAbs4 bewerberStimmtZu : Bool) : Wertung :=
  if !nachDenEintragungenAbs4 && !bewerberStimmtZu then .nein else .offen

/-- Ohne Zustimmung gesperrt. -/
theorem loeschungSchutz_beispiele :
    vorbehaltLoeschbar true true false = .nein ∧ vorbehaltLoeschbar true true true = .offen ∧
    vorbehaltLoeschbar false true false = .offen ∧ vorbehaltLoeschbar true false false = .offen ∧
    einraeumungLoeschbar false false = .nein ∧ einraeumungLoeschbar false true = .offen ∧
    einraeumungLoeschbar true false = .offen := by decide

/-! ## § 41: Zustimmung zur Nachfinanzierung -/

/-- Art der Kostensteigerung. -/
inductive Kosten41 where
  | bau
  | finanzierung
  | grundbeschaffung
  deriving DecidableEq, Repr

/-- § 41 Abs 1 Satz 1: Bei schriftlicher Preisgleitklausel muss der Bewerber einer weiteren Hypothek für Bau- und Finanzierungskosten zustimmen, nicht für
    Grundbeschaffung.

    @key p41/abs1/satz1 -/
def zustimmungspflicht41 (schriftlichVereinbart : Bool) (k : Kosten41) : Wertung :=
  if schriftlichVereinbart && k != .grundbeschaffung then .ja else .offen

/-- Nur schriftlich und nie für den Grund. -/
theorem zustimmung41_beispiele :
    zustimmungspflicht41 true .bau = .ja ∧ zustimmungspflicht41 true .finanzierung = .ja ∧
    zustimmungspflicht41 true .grundbeschaffung = .offen ∧ zustimmungspflicht41 false .bau = .offen := by decide

/-- § 41 Abs 1 Satz 2: Die Höhe setzt das Gericht in entsprechender Anwendung des § 273 ZPO fest; ohne Festsetzung kein Betrag. Ergebnis ist der neue Gesamtbetrag.

    @key p41/abs1/satz2 -/
def gesamtPfandbetrag41 (festsetzung : Option Nat) (bisherigerBetrag : Nat) : Option Nat := festsetzung.map (bisherigerBetrag + ·)

/-- Der Zusatz kommt zum eingetragenen oder vorbehaltenen Betrag hinzu. -/
theorem gesamtPfandbetrag41_beispiele : gesamtPfandbetrag41 (some 50) 100 = some 150 ∧ gesamtPfandbetrag41 none 100 = none := by decide

/-- Die Vermögenslage des Organisators. -/
inductive Lage41 where
  | insolvenzEroeffnet
  | konkursVoraussetzungen
  | nurMangelsMasseNichtEroeffnet
  | keine
  deriving DecidableEq, Repr

/-- § 41 Abs 2: In diesen Lagen entscheidet die Mehrheit der Bewerber nach Köpfen (mehr als die Hälfte aller, `Beschluss.mehrheitAller`); sonst sagt der Satz
    nichts.

    @key p41/abs2 -/
def mehrheit41 (l : Lage41) (bewerber ja : Nat) : Wertung :=
  if l = .keine then .offen else if Beschluss.mehrheitAller bewerber ja then .ja else .nein

/-- Genau die Hälfte genügt nicht. -/
theorem mehrheit41_beispiele :
    mehrheit41 .insolvenzEroeffnet 4 3 = .ja ∧ mehrheit41 .konkursVoraussetzungen 4 2 = .nein ∧
    mehrheit41 .nurMangelsMasseNichtEroeffnet 3 2 = .ja ∧ mehrheit41 .keine 4 4 = .offen := by decide

/-! ## § 42: Rangordnung für die beabsichtigte Einräumung -/

/-- Wer die Anmerkung der Rangordnung beantragt. -/
inductive Antragsteller42 where
  /-- Treuhänder nach § 12 BTVG (Abs 1). -/
  | treuhaender
  /-- Bauträger als Eigentümer im Fall des § 7 Abs 6 Z 3 BTVG, öffentliche Förderung (Abs 4). -/
  | bautraeger
  deriving DecidableEq, Repr

/-- Die Lage für den Antrag. -/
structure Antrag42 where
  antragsteller : Antragsteller42
  /-- Zumindest eine Anmerkung nach § 40 Abs 2 oder ein Miteigentum mit Anspruch auf eine solche. -/
  anmerkungOderMiteigentum : Bool
  /-- Nachweis der Bestellung: beglaubigte Bestätigung des Bauträgers oder Gerichtsbeschluss. -/
  bestellungNachgewiesen : Bool
  bautraegerIstEigentuemer : Bool
  /-- Beglaubigte Zustimmung des Eigentümers, mit Angabe des Bauträgers (bei Miteigentum aller, RS0117895, Analogie). -/
  zustimmungDerEigentuemer : Bool
  /-- Antrag beglaubigt (Abs 4). -/
  antragBeglaubigt : Bool
  /-- Förderungszusicherung vorgelegt (Abs 4). -/
  foerderungNachgewiesen : Bool

/-- § 42 Abs 1 und 4: Ist die Rangordnung anzumerken? Voraussetzungen je Antragsteller; beim Treuhänder die Zustimmung nur, wenn der Bauträger nicht Eigentümer ist.

    @key p42/abs1/satz1
    @key p42/abs1/satz3
    @key p42/abs1/satz4
    @key p42/abs4/satz1
    @key p42/abs4/satz2
    @key p42/abs4/satz3 -/
def rangordnungAnzumerken (a : Antrag42) : Bool :=
  a.anmerkungOderMiteigentum && match a.antragsteller with
    | .treuhaender => a.bestellungNachgewiesen && (a.bautraegerIstEigentuemer || a.zustimmungDerEigentuemer)
    | .bautraeger => a.bautraegerIstEigentuemer && a.antragBeglaubigt && a.foerderungNachgewiesen

/-- Was die Anmerkung angeben muss. -/
inductive Angabe42 where
  | treuhaender
  | foerderung
  deriving DecidableEq, Repr

/-- § 42 Abs 1 Satz 2 und Abs 4 Satz 4.

    @key p42/abs1/satz2
    @key p42/abs4/satz4 -/
def angabe42 : Antragsteller42 → Angabe42
  | .treuhaender => .treuhaender
  | .bautraeger => .foerderung

/-- Vollständiger Antrag eines Treuhänders. -/
def musterAntrag42 : Antrag42 :=
  { antragsteller := .treuhaender, anmerkungOderMiteigentum := true, bestellungNachgewiesen := true, bautraegerIstEigentuemer := false,
    zustimmungDerEigentuemer := true, antragBeglaubigt := false, foerderungNachgewiesen := false }

/-- Die Voraussetzungen beider Wege und die Angaben. -/
theorem rangordnung42_beispiele :
    rangordnungAnzumerken musterAntrag42 = true ∧ rangordnungAnzumerken { musterAntrag42 with anmerkungOderMiteigentum := false } = false ∧
    rangordnungAnzumerken { musterAntrag42 with bestellungNachgewiesen := false } = false ∧
    rangordnungAnzumerken { musterAntrag42 with zustimmungDerEigentuemer := false } = false ∧
    rangordnungAnzumerken { musterAntrag42 with zustimmungDerEigentuemer := false, bautraegerIstEigentuemer := true } = true ∧
    rangordnungAnzumerken { musterAntrag42 with antragsteller := .bautraeger, bautraegerIstEigentuemer := true, antragBeglaubigt := true, foerderungNachgewiesen := true } = true ∧
    rangordnungAnzumerken { musterAntrag42 with antragsteller := .bautraeger, antragBeglaubigt := true, foerderungNachgewiesen := true } = false ∧
    rangordnungAnzumerken { musterAntrag42 with antragsteller := .bautraeger, bautraegerIstEigentuemer := true, foerderungNachgewiesen := true } = false ∧
    rangordnungAnzumerken { musterAntrag42 with antragsteller := .bautraeger, bautraegerIstEigentuemer := true, antragBeglaubigt := true } = false ∧
    angabe42 .treuhaender = .treuhaender ∧ angabe42 .bautraeger = .foerderung := by decide

/-- § 42 Abs 2 Z 1 und Abs 5: Für wie viele Objekte übt der Treuhänder die Rechte der Bewerber (§ 41 Abs 2 und § 44) aus? „Soweit“ noch keine Bewerber da sind.
    Die Anmerkung nach Abs 4 hat diese Wirkung nicht.

    @key p42/abs2/satz1
    @key p42/abs2/z1
    @key p42/abs5 -/
def objekteMitTreuhaenderRechten (a : Antragsteller42) (objekte mitBewerber : Nat) : Nat :=
  match a with
  | .treuhaender => objekte - mitBewerber
  | .bautraeger => 0

/-- Nur die freien Objekte, nie beim Bauträger. -/
theorem treuhaender_beispiele :
    objekteMitTreuhaenderRechten .treuhaender 5 2 = 3 ∧ objekteMitTreuhaenderRechten .treuhaender 5 5 = 0 ∧
    objekteMitTreuhaenderRechten .bautraeger 5 2 = 0 := by decide

/-- Zum Rang der Zusage. -/
structure Zusagerang42 where
  rangordnung : Option Nat
  eingelangt : Nat
  rangVerlangt : Bool
  /-- Der Treuhänder wurde beteiligt (RS0131933: nicht nötig). -/
  treuhaenderBeteiligt : Bool

/-- § 42 Abs 2 Z 2: Der Bewerber kann die Anmerkung der Einräumung im Rang der Rangordnung verlangen (beide Arten der Anmerkung, Abs 5); sonst der eigene Rang.
    RS0131933: ohne Beteiligung des Treuhänders.

    @key p42/abs2/z2 -/
def rangDerZusage (l : Zusagerang42) : Nat :=
  match l.rangordnung with
  | some r => if l.rangVerlangt then r else l.eingelangt
  | none => l.eingelangt

/-- Der frühere Rang nur auf Verlangen. -/
theorem rangZusage_beispiele :
    rangDerZusage ⟨some 3, 9, true, false⟩ = 3 ∧ rangDerZusage ⟨some 3, 9, true, true⟩ = 3 ∧ rangDerZusage ⟨some 3, 9, false, false⟩ = 9 ∧
    rangDerZusage ⟨none, 9, true, false⟩ = 9 := by decide

/-- Die Beteiligung des Treuhänders ändert den Rang nicht (RS0131933). -/
theorem treuhaender_unerheblich (r : Option Nat) (e : Nat) (v : Bool) : rangDerZusage ⟨r, e, v, true⟩ = rangDerZusage ⟨r, e, v, false⟩ := rfl

/-- § 42 Abs 3 und Abs 6: Löschung nur auf Antrag des Treuhänders; nach Abs 4 nur auf Antrag des Bauträgers mit beglaubigter Zustimmung aller Bewerber mit
    angemerkter Zusage.

    @key p42/abs3
    @key p42/abs6 -/
def rangordnungLoeschbar (a : Antragsteller42) (antragDesBerechtigten : Bool) (bewerberZustimmungenBeglaubigt : List Bool) : Bool :=
  match a with
  | .treuhaender => antragDesBerechtigten
  | .bautraeger => antragDesBerechtigten && bewerberZustimmungenBeglaubigt.all id

/-- Beim Bauträger zusätzlich alle Zustimmungen. -/
theorem loeschung42_beispiele :
    rangordnungLoeschbar .treuhaender true [false] = true ∧ rangordnungLoeschbar .treuhaender false [true] = false ∧
    rangordnungLoeschbar .bautraeger true [true, true] = true ∧ rangordnungLoeschbar .bautraeger true [true, false] = false ∧
    rangordnungLoeschbar .bautraeger false [true] = false := by decide

end AustrianLawLean.WEG.BewerberGrundbuch

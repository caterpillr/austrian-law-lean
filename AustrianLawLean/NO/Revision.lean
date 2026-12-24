import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.NO.Aktenverwahrung
import AustrianLawLean.NO.Wirkungskreis
import AustrianLawLean.ZPO.Prozessfaehigkeit

/-!
# Notare: Aufsicht und Revision (§§ 153, 154 NO)

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, Notariatsordnung (NO, Gesetzesnummer `10001677`): § 153 (`NOR40015832`), § 154 (`NOR40271313`)

Zitate:
* **§ 153 NO:**
  * § 153 Abs 1: „Die oberste Aufsicht über das Notariatswesen steht dem Bundesminister für Justiz, die Überwachung der Amtsführung der Notare den Präsidenten des Gerichtshofes erster und des Gerichtshofes zweiter Instanz zu.“
  * § 153 Abs 2: „Zur Beaufsichtigung der Notare in ihrem ämtlichen Wirken und standesmäßigem Verhalten sind zunächst die Notariatskammern berufen.“
* **§ 154 NO:**
  * § 154 Satz 2: „154. (1) Die Notariatskammer ist verpflichtet, in die Akten, Geschäftsregister, Bücher, Verzeichnisse und Sammlungen (§§ 112 Abs. 4, 115 und 116) der Notare ihres Sprengels zur Überprüfung ihrer Geschäftstätigkeit von Zeit zu Zeit Einsicht zu nehmen (Revision).“
  * § 154 Satz 3: „Dabei ist auch zu überwachen, ob die Notare die Bestimmungen einhalten, die der Verhinderung oder der Bekämpfung der Geldwäscherei (§ 165 StGB) oder der Terrorismusfinanzierung (§ 278d StGB) sowie der Nichtumsetzung und Umgehung gezielter finanzieller Sanktionen im Zusammenhang mit Proliferationsfinanzierung dienen; die auf Unionsebene, innerstaatlicher Ebene und auf Ebene der Notare ermittelten Risiken von Geldwäscherei (§ 165 StGB) und Terrorismusfinanzierung (§ 278d StGB) sowie der Nichtumsetzung und Umgehung gezielter finanzieller Sanktionen im Zusammenhang mit Proliferationsfinanzierung sind dabei besonders zu berücksichtigen, bei der Aufsicht in diesem Bereich ist nach einem risikobasierten Ansatz vorzugehen.“
  * § 154 Satz 4: „Die Häufigkeit und Intensität von Aufsichtsmaßnahmen im Bereich der Verhinderung von Geldwäscherei (§ 165 StGB) und Terrorismusfinanzierung (§ 278d StGB) sowie der Nichtumsetzung und Umgehung gezielter finanzieller Sanktionen im Zusammenhang mit Proliferationsfinanzierung haben sich insbesondere an diesen ermittelten Risiken sowie den Ergebnissen der auf risikobasierter Basis erfolgenden Einsichtnahme in die Risikobewertungen (§ 36a Abs. 3 und 5) der Notare und der Bewertung der von diesen nach § 36a Abs. 2 und 5 getroffenen Maßnahmen (Risikoprofil) durch die Notariatskammer zu orientieren; diese Umstände sind in regelmäßigen Abständen sowie immer dann neu zu bewerten, wenn die Notariatskammer Kenntnis von wesentlichen Änderungen in der Geschäftstätigkeit oder -struktur eines Notars erlangt.“
  * § 154 Satz 5: „Die Notariatskammer hat dabei den den Notaren zustehenden Ermessensspielräumen Rechnung zu tragen.“
  * § 154 Satz 6: „Die Revision ist durch Kollegiumsmitglieder durchzuführen, die Notare sind und von der Notariatskammer für drei Jahre bestellt werden; diese können jedoch zu ihrer Unterstützung eine geeignete fachkundige Person beiziehen, die entweder einer beruflichen Verschwiegenheitspflicht unterliegt oder die von der Notariatskammer hiezu bestellt wurde und sich gegenüber der Notariatskammer ausdrücklich zur Einhaltung der notwendigen Verschwiegenheit über die Revisionstätigkeit verpflichtet hat.“
  * § 154 Abs 1a Satz 1: „Im Rahmen der Aufsicht hat die Notariatskammer bei in der Liste nach § 134 Abs. 2 Z 16 eingetragenen Notaren auch die Erfüllung und Einhaltung der Voraussetzungen nach § 134a Abs. 1 Z 1 bis 6 zu prüfen.“
  * § 154 Abs 1a Satz 2: „Ergibt sich dabei, dass die Voraussetzungen für die Eintragung nicht gegeben sind, so ist der Notar aus der Liste nach § 134 Abs. 2 Z 16 zu streichen.“
  * § 154 Abs 2 Satz 1: „Fällt der Notariatskammer im Rahmen der Revision oder bei anderer Gelegenheit ein Mangel auf, hat sie den Notaren eine angemessene Erinnerung zu erteilen.“
  * § 154 Abs 2 Satz 2: „Ist der Mangel auf eine Standespflichtverletzung zurückzuführen, so ist nach den §§ 155 ff vorzugehen.“
  * § 154 Abs 2 Satz 3: „Stößt die Notariatskammer auf Tatsachen, die mit Geldwäscherei (§ 165 StGB) oder Terrorismusfinanzierung (§ 278d StGB) zusammenhängen, so gilt insoweit auch § 36c Abs. 1; ferner ist das Vorliegen der Voraussetzungen für ein Vorgehen nach § 78 Abs. 1 StPO zu prüfen.“
  * § 154 Abs 2 Satz 4: „Einem Auskunftsersuchen des Bundesministers für Inneres (Bundeskriminalamt, Geldwäschemeldestelle gemäß § 4 Abs. 2 Bundeskriminalamt-Gesetz), das der Klärung eines Verdachts auf Geldwäscherei (§ 165 StGB) oder Terrorismusfinanzierung (§ 278d StGB) dient, ist in sinngemäßer Anwendung des § 37 Abs. 6 zu entsprechen.“
  * § 154 Abs 2 Satz 5: „Die Notariatskammer ist ihrerseits berechtigt, Ersuchen um Auskunft in Belangen der Geldwäscherei, damit im Zusammenhang stehender Vortaten oder der Terrorismusfinanzierung an den Bundesminister für Inneres (Bundeskriminalamt, Geldwäschemeldestelle gemäß § 4 Abs. 2 Bundeskriminalamt-Gesetz) zu stellen.“
  * § 154 Abs 2 Satz 6: „Über die Verwendung der aufgrund eines solchen Ersuchens zur Verfügung gestellten Informationen und über die Ergebnisse der auf der Grundlage der bereitgestellten Informationen getroffenen Maßnahmen hat die Notariatskammer dem Bundesminister für Inneres (Bundeskriminalamt, Geldwäschemeldestelle gemäß § 4 Abs. 2 Bundeskriminalamt-Gesetz) eine Rückmeldung zu geben.“
  * § 154 Abs 3 Satz 1: „Die Notariatskammer ist zum Informationsaustausch und zur Amtshilfe (Art. 22 B-VG) zu Zwecken der Verhinderung von Geldwäscherei und Terrorismusfinanzierung sowie der Nichtumsetzung und Umgehung gezielter finanzieller Sanktionen im Zusammenhang mit Proliferationsfinanzierung gegenüber anderen insofern zuständigen Behörden ermächtigt.“
  * § 154 Abs 3 Satz 2: „Die Notariatskammer darf ihrerseits ein dem Zweck der Verhinderung von Geldwäscherei und Terrorismusfinanzierung sowie der Nichtumsetzung und Umgehung gezielter finanzieller Sanktionen im Zusammenhang mit Proliferationsfinanzierung dienendes Ersuchen einer zuständigen Behörde auf Informationsaustausch oder Amtshilfe nicht aus einem der folgenden Gründe ablehnen:“
  * § 154 Abs 3 Z 1: „das Ersuchen berührt nach Ansicht der Notariatskammer auch steuerliche Belange;“
  * § 154 Abs 3 Z 2: „im Inland ist eine Ermittlung, eine Untersuchung oder ein Verfahren anhängig, es sei denn, die Ermittlung, die Untersuchung oder das Verfahren würde durch den Informationsaustausch oder die Amtshilfe beeinträchtigt;“
  * § 154 Abs 3 Z 3: „Art und Stellung der ersuchenden zuständigen Behörde unterscheiden sich von Art und Stellung der Notariatskammer.“
  * § 154 Abs 3 Schlussteil Satz 1: „Eine Ablehnung unter Verweis auf eine bestehende Verpflichtung zur Geheimhaltung oder Vertraulichkeit ist nur in Fällen zulässig, in denen die gesetzlich vorgesehene Verschwiegenheitspflicht der Notare zur Anwendung kommt.“
  * § 154 Abs 3 Schlussteil Satz 2: „Entsprechendes gilt für Auskunftsersuchen in Bezug auf Informationen, hinsichtlich derer eine gleichartige Verschwiegenheitspflicht von Rechtsanwälten, Verteidigern in Strafsachen, Wirtschaftsprüfern, Steuerberatern oder Bilanzbuchhaltern zum Tragen kommt oder die durch ein Zeugnisverweigerungsrecht geschützt werden.“
  * § 154 Abs 4 Satz 1: „Die Notariatskammer hat zumindest einen sicheren Kommunikationskanal zur Verfügung zu stellen, der gewährleistet, dass die Identität der Personen, die den Verdacht eines Verstoßes gegen die Bestimmungen dieses Bundesgesetzes, die der Verhinderung oder der Bekämpfung der Geldwäscherei (§ 165 StGB) oder der Terrorismusfinanzierung (§ 278d StGB) oder der Nichtumsetzung und Umgehung gezielter finanzieller Sanktionen im Zusammenhang mit Proliferationsfinanzierung dienen, anzeigen oder melden, nur der Notariatskammer bekannt wird; die nach den anzuwendenden verfahrensrechtlichen Bestimmungen dem Beschuldigten sowie sonstigen Verfahrensbeteiligten eingeräumten Rechte bleiben davon unberührt.“
  * § 154 Abs 4 Satz 2: „Der Schutz personenbezogener Daten gemäß den Grundsätzen der DSGVO sowohl für die Person, die die Verstöße meldet, als auch für den Beschuldigten ist nach Maßgabe des § 168 Abs. 1 zu gewährleisten.“
  * § 154 Abs 5: „Die Notariatskammer hat dafür vorzukehren, dass die im Weg eines Kommunikationskanals nach Abs. 4 einlangenden Meldungen oder Anzeigen vertraulich weiterbehandelt werden.“
  * § 154 Abs 6 Satz 1: „Die Österreichische Notariatskammer hat dem Bundesminister für Justiz jährlich bis zum 31. März des Folgejahres eine nach Kammersprengeln geordnete Gesamtübersicht über anhängige und abgeschlossene Verfahren wegen Standespflichtverletzungen zu übermitteln, in denen dem Notar ein Verstoß gegen die Bestimmungen angelastet wird, die der Verhinderung oder Bekämpfung der Geldwäscherei (§ 165 StGB) oder der Terrorismusfinanzierung (§ 278d StGB) oder der Nichtumsetzung und Umgehung gezielter finanzieller Sanktionen im Zusammenhang mit Proliferationsfinanzierung dienen.“
  * § 154 Abs 6 Satz 2: „Bei den bereits abgeschlossenen Verfahren ist auch über deren Ausgang zu berichten.“
  * § 154 Abs 7 Satz 1: „Der Präsident des zuständigen Landesgerichts am Sitz der Notariatskammer ist berechtigt, wenn ein gegründetes Bedenken gegen die Ordnungsgemäßheit der Geschäftsführung eines Notars im Sprengel der Kammer entsteht, die Kammer darauf aufmerksam zu machen und, falls die Bedenken nicht innerhalb von vier Wochen beseitigt sind, selbst oder durch einen abgeordneten Richter unter Beiziehung eines von der Notariatskammer namhaft gemachten Notars die Akten des Notars zu untersuchen und je nach dem Ergebnis der Revision die notwendigen Verfügungen zu treffen.“
  * § 154 Abs 7 Satz 2: „Von dem Ergebnis der Untersuchung ist der Notariatskammer Mitteilung zu machen.“
  * § 154 Abs 7 Satz 3: „§ 36c Abs. 1 gilt sinngemäß.“
  * § 154 Abs 8: „Wird bei der Revision das Fehlen einer notariellen Urkunde entdeckt, so ist der Notar anzuhalten, diese wiederherzustellen (§ 110b).“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Die Geldwäsche-Sorgfaltspflichten der §§ 36a ff sind in den Geldwäsche-Modulen der NO
abgebildet; hier stehen nur die Anschlüsse.

## Rechtsprechung

Abgefragt am 24. Dezember 2026: Justiz, Rechtssätze unter ‚NO §153‘ 0, unter ‚§154‘ 1 Treffer (**RS0070851**, 1974, zur früheren Fassung; hier nicht modelliert). VfGH unter
‚NO §154‘ 1 Treffer: B81/73 (1973, Schreiben der Kammer kein Bescheid), alte Rechtslage. VwGH unter ‚NO §154‘ 0.

Eine Entscheidung zum geltenden § 154 wurde nicht gefunden.

## Spannungen

**Wortlautfragen:**
* § 154 Abs 2 Satz 1 verlangt bei einem Mangel eine Erinnerung; Satz 2 verweist bei einer Standespflichtverletzung auf die §§ 155 ff. Ob die Erinnerung daneben
  ergeht oder ersetzt wird, sagt der Text nicht; das Modell nennt beides (`Revision.mangelFolge154`).
* § 154 Abs 3 Z 2 erlaubt bei anhängigem Verfahren eine Ablehnung nur, wenn die Amtshilfe es beeinträchtigen würde; im Übrigen ist der Grund ausgeschlossen. Ob dann
  abgelehnt werden darf, regelt der Absatz nicht weiter (`Revision.ablehnung154`).

## Befunde

* **Drei Ebenen der Aufsicht:** Bundesminister für Justiz (oberste Aufsicht), die Gerichtshofpräsidenten (Amtsführung), zunächst die Notariatskammern (Wirken und
  Verhalten) (`no_aufsicht_153_beispiele`).
* **Unterstützung bei der Revision:** Die beigezogene Person muss geeignet und fachkundig sein und verschwiegen oder verpflichtet (`no_revision_154_beispiele`).
* **Gerichtliche Revision:** Der Präsident des Landesgerichts darf erst untersuchen, wenn die Kammer die Bedenken nicht binnen vier Wochen nach dem Hinweis beseitigt
  (`no_untersuchung_154_beispiele`).
* **Keine Ablehnung der Amtshilfe** wegen steuerlicher Belange oder anderer Art der Behörde; die Verschwiegenheit der Notare ist ein zulässiger Grund
  (`no_amtshilfe_154_beispiele`).

## Annahmen

* Die Vierwochenfrist des Abs 7 rechnet nach Art 5 EuFrÜb (`Grundlagen/Fristende`), der Tag des Hinweises zählt nicht.
* Der Bericht bis zum 31. März (Abs 6) rechnet ohne Verschiebung als rechtzeitig; fällt er auf einen freien Tag und wird danach übermittelt, ist es offen.
* § 154 wird ab der gelesenen Fassung (1. 9. 2025) beantwortet, § 153 ab dem 1. 8. 1989. Der Wortlaut des § 154 hat sich zuletzt mit 1. 1. 2025 (Abs 1, 3, 4, 6,
  § 189 Abs 18 NO) und 1. 9. 2025 (Abs 3, § 189 Abs 20 NO) geändert.

## Nicht modelliert

* @nicht-modelliert p154/t1/satz2: Pflicht zur Revision „von Zeit zu Zeit“; kein bestimmter Abstand.
* @nicht-modelliert p154/t1/satz3: Inhalt der Überwachung (Geldwäsche, Sanktionen) und risikobasierter Ansatz; keine Rechtsfolge je Fall.
* @nicht-modelliert p154/t1/satz5: Ermessensspielräume der Notare; Abwägungsgebot.
* @nicht-modelliert p154/t1/satz1: Bruchstück „§.“ aus der Satztrennung von „§. 154.“.
* @nicht-modelliert p154/abs2/satz3: Vorgehen nach § 36c Abs 1 und Prüfung nach § 78 Abs 1 StPO bei Geldwäschetatsachen; in den Geldwäsche-Modulen.
* @nicht-modelliert p154/abs2/satz4: Auskunft an die Geldwäschemeldestelle nach § 37 Abs 6 sinngemäß.
* @nicht-modelliert p154/abs2/satz5: Recht der Kammer, die Geldwäschemeldestelle zu befragen; keine Unterscheidung je Fall.
* @nicht-modelliert p154/abs2/satz6: Rückmeldepflicht der Kammer; Verfahrenspflicht ohne eigenen Tatbestand.
* @nicht-modelliert p154/abs4/satz1: Sicherer Meldekanal; Organisationspflicht.
* @nicht-modelliert p154/abs4/satz2: Datenschutz nach den Grundsätzen der DSGVO, Maßgabe des § 168 Abs 1.
* @nicht-modelliert p154/abs5: Vertrauliche Weiterbehandlung; Organisationspflicht.
* @nicht-modelliert p154/abs7/satz3: § 36c Abs 1 sinngemäß für den Gerichtspräsidenten; Geldwäsche-Modulen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 153, 154 NO (Aufsicht, Revision, Amtshilfe, gerichtliche Untersuchung), OGH RS0070851 | `no_aufsicht_153_beispiele`, `no_revision_154_beispiele`, `no_amtshilfe_154_beispiele`, `no_untersuchung_154_beispiele`, `no_bericht_154_beispiele`

namespace AustrianLawLean.NO.Revision

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.NO.Wirkungskreis (abFassung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.Grundlagen.Fristende (Ende Regel argKalender)
open AustrianLawLean.NO.Aktenverwahrung (wiederherstellenPflicht110b)

/-! ## Aufsicht: § 153 -/

/-- Worauf sich die Aufsicht bezieht. -/
inductive Aufsichtsbereich153 where
  /-- Das Notariatswesen. -/
  | notariatswesen
  /-- Die Amtsführung der Notare. -/
  | amtsfuehrung
  /-- Das ämtliche Wirken und standesgemäße Verhalten. -/
  | wirkenUndVerhalten
  deriving DecidableEq, Repr

/-- Wer beaufsichtigt. -/
inductive Aufseher153 where
  /-- Bundesminister für Justiz. -/
  | justizminister
  /-- Präsidenten der Gerichtshöfe erster und zweiter Instanz. -/
  | gerichtshofpraesidenten
  /-- Die Notariatskammern. -/
  | notariatskammern
  deriving DecidableEq, Repr

/-- **§ 153:** Wer beaufsichtigt; die Kammern „zunächst“.
    * @key p153/abs1
    * @key p153/abs2 -/
def aufsicht153 (stichtag : Datum) (b : Aufsichtsbereich153) : Option Aufseher153 :=
  abFassung ⟨1989, 8, 1⟩ stichtag (match b with
    | .notariatswesen => .justizminister
    | .amtsfuehrung => .gerichtshofpraesidenten
    | .wirkenUndVerhalten => .notariatskammern)

/-- Beispiele zur Aufsicht. -/
theorem no_aufsicht_153_beispiele :
    aufsicht153 ⟨2026, 12, 24⟩ .notariatswesen = some .justizminister ∧
    aufsicht153 ⟨2026, 12, 24⟩ .amtsfuehrung = some .gerichtshofpraesidenten ∧
    aufsicht153 ⟨2026, 12, 24⟩ .wirkenUndVerhalten = some .notariatskammern ∧
    aufsicht153 ⟨1989, 7, 31⟩ .amtsfuehrung = none := by decide

/-! ## Die Revision der Notariatskammer: § 154 Abs 1 bis 2 -/

/-- **§ 154 Abs 1 (Satz zur Häufigkeit):** Die Risiken sind in regelmäßigen Abständen und bei wesentlichen Änderungen neu zu bewerten. `risikoAenderung`: die Kammer kennt wesentliche Änderungen der Tätigkeit oder Struktur.
    * @key p154/t1/satz4 -/
def risikoNeuBewerten154 (stichtag : Datum) (regelAbstandErreicht risikoAenderung : Bool) : Option Ausgang :=
  abFassung ⟨2025, 9, 1⟩ stichtag (if regelAbstandErreicht || risikoAenderung then .besteht else .nichtGeregelt)

/-- **§ 154 Abs 1 Satz 6:** Wer die Revision durchführt: ein Kollegiumsmitglied, das Notar ist, für drei Jahre bestellt.
    * @key p154/t1/satz6 -/
def revisorGeeignet154 (bestellung heute : Datum) (notar kollegiumsmitglied : Bool) : Option Bool :=
  abFassung ⟨2025, 9, 1⟩ heute
    (notar && kollegiumsmitglied && Datum.le bestellung heute && Datum.lt heute (bestellung.plusJahre 3))

/-- **§ 154 Abs 1 Satz 6 zweiter Halbsatz:** Eine „geeignete fachkundige Person“ darf unterstützen, wenn sie beruflich verschwiegen ist oder von der Kammer
    bestellt wurde und sich ausdrücklich verpflichtet hat. Eignung und Fachkunde sind Wertungen.
    * @key p154/t1/satz6 -/
def helferZulaessig154 (stichtag : Datum) (geeignet fachkundig : Wertung) (berufsverschwiegenheit kammerBestellt ausdruecklichVerpflichtet : Bool) : Option Wertung :=
  abFassung ⟨2025, 9, 1⟩ stichtag
    (Wertung.und (Wertung.und geeignet fachkundig) (Wertung.ofBool (berufsverschwiegenheit || (kammerBestellt && ausdruecklichVerpflichtet))))

/-- **§ 154 Abs 1a:** Bei Notaren in der Liste nach § 134 Abs 2 Z 16 prüft die Kammer die Voraussetzungen des § 134a; fehlen sie, ist zu streichen.
    `ja`: Der Notar ist aus der Liste zu streichen.
    * @key p154/abs1a/satz1
    * @key p154/abs1a/satz2 -/
def listenpruefung154 (stichtag : Datum) (inListe : Bool) (voraussetzungenGegeben : Wertung) : Option Wertung :=
  abFassung ⟨2025, 9, 1⟩ stichtag (if inListe then Wertung.nicht voraussetzungenGegeben else .nein)

/-- Was auf einen Mangel folgt. -/
inductive Folge154 where
  /-- Angemessene Erinnerung. -/
  | erinnerung
  /-- Vorgehen nach den §§ 155 ff. -/
  | standesverfahren
  deriving DecidableEq, Repr

/-- **§ 154 Abs 2 Satz 1 und 2:** Die Folgen eines bei der Revision oder sonst bemerkten Mangels.
    * @key p154/abs2/satz1
    * @key p154/abs2/satz2 -/
def mangelFolge154 (stichtag : Datum) (mangel standespflichtverletzung : Bool) : Option (List Folge154) :=
  abFassung ⟨2025, 9, 1⟩ stichtag
    (if mangel then .erinnerung :: (if standespflichtverletzung then [.standesverfahren] else []) else [])

/-- **§ 154 Abs 8:** Fehlt bei der Revision eine Urkunde, ist sie wiederherzustellen (§ 110b).
    * @key p154/abs8 -/
def fehlendeUrkunde154 (stichtag : Datum) (fehlt nochAufzubewahren : Bool) : Option Ausgang :=
  if Datum.lt stichtag ⟨2025, 9, 1⟩ then none else wiederherstellenPflicht110b stichtag fehlt nochAufzubewahren

/-- Beispiele zur Revision. -/
theorem no_revision_154_beispiele :
    risikoNeuBewerten154 ⟨2026, 12, 24⟩ false true = some .besteht ∧
    risikoNeuBewerten154 ⟨2026, 12, 24⟩ false false = some .nichtGeregelt ∧
    revisorGeeignet154 ⟨2024, 1, 1⟩ ⟨2026, 12, 24⟩ true true = some true ∧
    revisorGeeignet154 ⟨2023, 12, 24⟩ ⟨2026, 12, 24⟩ true true = some false ∧
    revisorGeeignet154 ⟨2024, 1, 1⟩ ⟨2026, 12, 24⟩ false true = some false ∧
    revisorGeeignet154 ⟨2027, 1, 1⟩ ⟨2026, 12, 24⟩ true true = some false ∧
    revisorGeeignet154 ⟨2026, 12, 24⟩ ⟨2026, 12, 24⟩ true true = some true ∧
    helferZulaessig154 ⟨2026, 12, 24⟩ .ja .ja true false false = some .ja ∧
    helferZulaessig154 ⟨2026, 12, 24⟩ .ja .ja false true false = some .nein ∧
    helferZulaessig154 ⟨2026, 12, 24⟩ .ja .ja false true true = some .ja ∧
    helferZulaessig154 ⟨2026, 12, 24⟩ .nein .ja true false false = some .nein ∧
    helferZulaessig154 ⟨2026, 12, 24⟩ .ja .nein true false false = some .nein ∧
    helferZulaessig154 ⟨2026, 12, 24⟩ .offen .ja true false false = some .offen ∧
    helferZulaessig154 ⟨2026, 12, 24⟩ .ja .offen true false false = some .offen ∧
    listenpruefung154 ⟨2026, 12, 24⟩ true .nein = some .ja ∧
    listenpruefung154 ⟨2026, 12, 24⟩ false .nein = some .nein ∧
    mangelFolge154 ⟨2026, 12, 24⟩ true false = some [.erinnerung] ∧
    mangelFolge154 ⟨2026, 12, 24⟩ true true = some [.erinnerung, .standesverfahren] ∧
    mangelFolge154 ⟨2026, 12, 24⟩ false true = some [] ∧
    fehlendeUrkunde154 ⟨2026, 12, 24⟩ true true = some .besteht ∧
    mangelFolge154 ⟨2025, 8, 31⟩ true true = none := by decide

/-! ## Amtshilfe und Ablehnung: § 154 Abs 3 -/

/-- Womit die Kammer ein Ersuchen ablehnen will. -/
inductive Ablehnungsgrund154 where
  /-- Z 1: es berührt auch steuerliche Belange. -/
  | steuerlich
  /-- Z 2: im Inland ist eine Ermittlung oder ein Verfahren anhängig. -/
  | anhaengigesVerfahren
  /-- Z 3: Art und Stellung der ersuchenden Behörde unterscheiden sich. -/
  | andereArt
  /-- Verschwiegenheit der Notare, oder gleichartige von Rechtsanwälten, Verteidigern, Wirtschaftsprüfern, Steuerberatern, Bilanzbuchhaltern, oder ein
      Zeugnisverweigerungsrecht. -/
  | verschwiegenheit
  /-- Eine sonstige Geheimhaltungspflicht. -/
  | sonstigeGeheimhaltung
  deriving DecidableEq, Repr

/-- **§ 154 Abs 3:** Darf die Kammer mit diesem Grund ablehnen? Die Gründe Z 1 und 3 nicht; Z 2 nur dann nicht, wenn das Verfahren nicht beeinträchtigt wird; die
    Geheimhaltung nur, soweit die Verschwiegenheit der Notare (oder die gleichartige) greift. Die Ermächtigung zur Amtshilfe selbst rechnet `informationsaustausch154`.
    * @key p154/abs3/satz2
    * @key p154/abs3/z1
    * @key p154/abs3/z2
    * @key p154/abs3/z3
    * @key p154/abs3/s1/satz1
    * @key p154/abs3/s1/satz2 -/
def ablehnung154 (stichtag : Datum) (g : Ablehnungsgrund154) (beeintraechtigt : Wertung) : Option Ausgang :=
  abFassung ⟨2025, 9, 1⟩ stichtag (match g with
    | .steuerlich | .andereArt | .sonstigeGeheimhaltung => .ausgeschlossen
    | .anhaengigesVerfahren => (match beeintraechtigt with
        | .ja => .nichtGeregelt
        | .nein => .ausgeschlossen
        | .offen => .offen)
    | .verschwiegenheit => .besteht)

/-- **§ 154 Abs 3 Satz 1:** Ist die Kammer zum Informationsaustausch und zur Amtshilfe ermächtigt? Zu Zwecken der Verhinderung von Geldwäscherei,
    Terrorismusfinanzierung oder Sanktionsumgehung gegenüber anderen insofern zuständigen Behörden; sonst sagt der Satz nichts.
    * @key p154/abs3/satz1 -/
def informationsaustausch154 (stichtag : Datum) (zweckGeldwaescheUsw behoerdeZustaendig : Bool) : Option Ausgang :=
  abFassung ⟨2025, 9, 1⟩ stichtag (if zweckGeldwaescheUsw && behoerdeZustaendig then .besteht else .nichtGeregelt)

/-- Beispiele zur Amtshilfe. -/
theorem no_amtshilfe_154_beispiele :
    ablehnung154 ⟨2026, 12, 24⟩ .steuerlich .nein = some .ausgeschlossen ∧
    ablehnung154 ⟨2026, 12, 24⟩ .andereArt .nein = some .ausgeschlossen ∧
    ablehnung154 ⟨2026, 12, 24⟩ .anhaengigesVerfahren .nein = some .ausgeschlossen ∧
    ablehnung154 ⟨2026, 12, 24⟩ .anhaengigesVerfahren .ja = some .nichtGeregelt ∧
    ablehnung154 ⟨2026, 12, 24⟩ .anhaengigesVerfahren .offen = some .offen ∧
    ablehnung154 ⟨2026, 12, 24⟩ .verschwiegenheit .nein = some .besteht ∧
    ablehnung154 ⟨2026, 12, 24⟩ .sonstigeGeheimhaltung .nein = some .ausgeschlossen ∧
    ablehnung154 ⟨2025, 8, 31⟩ .steuerlich .nein = none ∧
    informationsaustausch154 ⟨2026, 12, 24⟩ true true = some .besteht ∧
    informationsaustausch154 ⟨2026, 12, 24⟩ false true = some .nichtGeregelt ∧
    informationsaustausch154 ⟨2026, 12, 24⟩ true false = some .nichtGeregelt ∧
    informationsaustausch154 ⟨2025, 9, 1⟩ true true = some .besteht ∧
    informationsaustausch154 ⟨2025, 8, 31⟩ true true = none := by decide

/-! ## Jahresbericht und gerichtliche Untersuchung: § 154 Abs 6 und 7 -/

/-- Wie ein Verfahren in der Gesamtübersicht nach § 154 Abs 6 steht. -/
inductive Bericht154 where
  /-- Nicht in die Übersicht aufzunehmen. -/
  | nichtAufgenommen
  /-- Aufzunehmen (anhängig). -/
  | ohneAusgang
  /-- Aufzunehmen samt Ausgang (abgeschlossen). -/
  | mitAusgang
  deriving DecidableEq, Repr

/-- **§ 154 Abs 6:** Berichtspflichtig sind die Verfahren wegen Standespflichtverletzungen, in denen ein Verstoß gegen Geldwäsche-, Terrorismus- oder
    Sanktionsbestimmungen angelastet wird; bei abgeschlossenen auch der Ausgang.
    * @key p154/abs6/satz1
    * @key p154/abs6/satz2 -/
def imBericht154 (stichtag : Datum) (verfahrenStandespflicht geldwaescheVorwurf abgeschlossen : Bool) : Option Bericht154 :=
  abFassung ⟨2025, 9, 1⟩ stichtag
    (if !(verfahrenStandespflicht && geldwaescheVorwurf) then .nichtAufgenommen else if abgeschlossen then .mitAusgang else .ohneAusgang)

/-- **§ 154 Abs 6 Satz 1:** Ist der Bericht zum Jahr `jahr` rechtzeitig übermittelt? Bis zum 31. März des Folgejahres.
    * @key p154/abs6/satz1 -/
def berichtRechtzeitig154 (jahr : Nat) (tag : Datum) : Option Wertung :=
  if jahr < 2025 then none else
    let ende : Datum := ⟨jahr + 1, 3, 31⟩
    some (if Datum.le tag ende then .ja
      else match Regel.zivilrecht.ende (argKalender .offen) ende.toTag with
        | .am t => if tag.toTag ≤ t then .offen else .nein
        | .offen _ s => if tag.toTag ≤ s then .offen else .nein)

/-- Ende der Vierwochenfrist nach dem Hinweis des Gerichtshofpräsidenten. -/
def fristEnde154 (hinweis : Datum) : Ende :=
  Regel.zivilrecht.ende (argKalender .offen) (hinweis.toTag + 28)

/-- **§ 154 Abs 7:** Darf der Präsident des Landesgerichts (oder ein abgeordneter Richter mit einem von der Kammer namhaft gemachten Notar) die Akten
    untersuchen? Bei gegründetem Bedenken, nach dem Hinweis an die Kammer und Ablauf der vier Wochen ohne Beseitigung. `beseitigt`: Sind die Bedenken
    innerhalb der vier Wochen beseitigt (Wertung)?
    * @key p154/abs7/satz1 -/
def untersuchungZulaessig154 (hinweis heute : Datum) (bedenken beseitigt : Wertung) : Option Wertung :=
  abFassung ⟨2025, 9, 1⟩ hinweis
    (let grund := Wertung.und bedenken (Wertung.nicht beseitigt)
     if (fristEnde154 hinweis).spaet < heute.toTag then grund
     else if (fristEnde154 hinweis).frueh < heute.toTag then Wertung.und grund .offen
     else .nein)

/-- **§ 154 Abs 7 Satz 2:** Vom Ergebnis der Untersuchung ist der Notariatskammer Mitteilung zu machen.
    * @key p154/abs7/satz2 -/
def ergebnisMitteilen154 (stichtag : Datum) (untersucht : Bool) : Option Ausgang :=
  abFassung ⟨2025, 9, 1⟩ stichtag (if untersucht then .besteht else .nichtGeregelt)

/-- Beispiele: Bericht bis 31. März (Samstag 31. 3. 2029 offen), Vierwochenfrist an der Grenze. -/
theorem no_bericht_154_beispiele :
    imBericht154 ⟨2026, 12, 24⟩ true true false = some .ohneAusgang ∧
    imBericht154 ⟨2026, 12, 24⟩ true true true = some .mitAusgang ∧
    imBericht154 ⟨2026, 12, 24⟩ true false true = some .nichtAufgenommen ∧
    imBericht154 ⟨2026, 12, 24⟩ false true true = some .nichtAufgenommen ∧
    berichtRechtzeitig154 2026 ⟨2027, 3, 31⟩ = some .ja ∧
    berichtRechtzeitig154 2026 ⟨2027, 4, 1⟩ = some .nein ∧
    berichtRechtzeitig154 2028 ⟨2029, 4, 2⟩ = some .offen ∧
    berichtRechtzeitig154 2024 ⟨2025, 3, 31⟩ = none := by decide

/-- Beispiele zur gerichtlichen Untersuchung: die vier Wochen ab 1. 9. 2026 enden am 29. 9. 2026. -/
theorem no_untersuchung_154_beispiele :
    untersuchungZulaessig154 ⟨2026, 9, 1⟩ ⟨2026, 9, 29⟩ .ja .nein = some .nein ∧
    untersuchungZulaessig154 ⟨2026, 9, 1⟩ ⟨2026, 9, 30⟩ .ja .nein = some .ja ∧
    untersuchungZulaessig154 ⟨2026, 9, 1⟩ ⟨2026, 9, 30⟩ .ja .ja = some .nein ∧
    untersuchungZulaessig154 ⟨2026, 9, 1⟩ ⟨2026, 9, 30⟩ .offen .nein = some .offen ∧
    untersuchungZulaessig154 ⟨2026, 9, 1⟩ ⟨2026, 9, 30⟩ .ja .offen = some .offen ∧
    untersuchungZulaessig154 ⟨2026, 9, 1⟩ ⟨2026, 9, 30⟩ .nein .offen = some .nein ∧
    ergebnisMitteilen154 ⟨2026, 12, 24⟩ true = some .besteht ∧
    ergebnisMitteilen154 ⟨2026, 12, 24⟩ false = some .nichtGeregelt ∧
    ergebnisMitteilen154 ⟨2025, 9, 1⟩ true = some .besteht ∧
    ergebnisMitteilen154 ⟨2025, 8, 31⟩ true = none ∧
    untersuchungZulaessig154 ⟨2025, 8, 1⟩ ⟨2025, 9, 30⟩ .ja .nein = none := by decide

/-! ## Stichtage und Randfälle -/

/-- Jede Funktion am ersten Tag ihrer Fassung und am Tag davor. -/
theorem no_p6_stichtage_revision :
    (aufsicht153 ⟨1989, 8, 1⟩ .notariatswesen).isSome = true ∧
    (aufsicht153 ⟨1989, 7, 31⟩ .notariatswesen).isNone = true ∧
    (risikoNeuBewerten154 ⟨2025, 9, 1⟩ true false).isSome = true ∧
    (risikoNeuBewerten154 ⟨2025, 8, 31⟩ true false).isNone = true ∧
    (revisorGeeignet154 ⟨2025, 1, 1⟩ ⟨2025, 9, 1⟩ true true).isSome = true ∧
    (revisorGeeignet154 ⟨2025, 1, 1⟩ ⟨2025, 8, 31⟩ true true).isNone = true ∧
    (helferZulaessig154 ⟨2025, 9, 1⟩ .ja .ja true false false).isSome = true ∧
    (helferZulaessig154 ⟨2025, 8, 31⟩ .ja .ja true false false).isNone = true ∧
    (listenpruefung154 ⟨2025, 9, 1⟩ true .nein).isSome = true ∧
    (listenpruefung154 ⟨2025, 8, 31⟩ true .nein).isNone = true ∧
    (mangelFolge154 ⟨2025, 9, 1⟩ true true).isSome = true ∧
    (mangelFolge154 ⟨2025, 8, 31⟩ true true).isNone = true ∧
    (fehlendeUrkunde154 ⟨2025, 9, 1⟩ true true).isSome = true ∧
    (fehlendeUrkunde154 ⟨2025, 8, 31⟩ true true).isNone = true ∧
    (ablehnung154 ⟨2025, 9, 1⟩ .steuerlich .nein).isSome = true ∧
    (ablehnung154 ⟨2025, 8, 31⟩ .steuerlich .nein).isNone = true ∧
    (imBericht154 ⟨2025, 9, 1⟩ true true true).isSome = true ∧
    (imBericht154 ⟨2025, 8, 31⟩ true true true).isNone = true ∧
    (untersuchungZulaessig154 ⟨2025, 9, 1⟩ ⟨2026, 1, 1⟩ .ja .nein).isSome = true ∧
    (untersuchungZulaessig154 ⟨2025, 8, 31⟩ ⟨2026, 1, 1⟩ .ja .nein).isNone = true := by decide

/-- Randfälle: Grenzen, Karfreitag bei offener Wertung und die übrigen Zweige. -/
theorem no_p6_raender_revision :
    fehlendeUrkunde154 ⟨2026, 12, 24⟩ true false = some .nichtGeregelt ∧
    berichtRechtzeitig154 2025 ⟨2026, 3, 31⟩ = some .ja ∧
    berichtRechtzeitig154 2028 ⟨2029, 4, 3⟩ = some .offen ∧
    berichtRechtzeitig154 2028 ⟨2029, 4, 4⟩ = some .nein ∧
    berichtRechtzeitig154 2050 ⟨2051, 4, 4⟩ = some .offen ∧
    berichtRechtzeitig154 2050 ⟨2051, 4, 5⟩ = some .nein ∧
    untersuchungZulaessig154 ⟨2027, 2, 26⟩ ⟨2027, 3, 29⟩ .ja .nein = some .offen := by decide

end AustrianLawLean.NO.Revision

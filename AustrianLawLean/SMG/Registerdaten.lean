import AustrianLawLean.SMG.Geltung
import AustrianLawLean.Grundlagen.Wertung

/-!
# Was mit den Daten im Suchtmittel- und im Substitutionsregister geschieht (§§ 24d, 25, 26, 26a SMG)

Fassung: RIS, geltende Fassung am 24. Dezember 2026, CC BY 4.0, SMG (Gesetzesnummer `10011040`): § 24d (`NOR40203914`),
§ 25 (`NOR40203915`), § 26 (`NOR40193988`), § 26a (`NOR40176832`). §§ 24d und 25 in diesem Wortlaut seit dem 25. Mai 2018
(§ 47 Abs 19), § 26 seit dem 1. August 2017 (§ 47 Abs 17), § 26a seit dem 1. Jänner 2016 (§ 47 Abs 15). Frühere Fassungen
sind nicht modelliert.

Zitate:
* **§ 24d SMG:**
  * § 24d Abs 1 Satz 1: „Das Bundesministerium für Gesundheit darf die ihm gemäß den §§ 24a, 24b oder 24c gemeldeten Daten zum Zweck der Gewinnung von Erkenntnissen über den missbräuchlichen Umgang mit Suchtmitteln, die Durchführung gesundheitsbezogener Maßnahmen bei Suchtgiftmissbrauch einschließlich der Substitutionsbehandlung und die mit dem Konsum von Suchtgift im Zusammenhang stehenden Todesfälle für statistische und wissenschaftliche Analysen und Untersuchungen, die keine personenbezogenen Ergebnisse zum Ziel haben, verarbeiten.“
  * § 24d Abs 1 Satz 2: „§ 7 Abs. 5 des Datenschutzgesetzes, BGBl. I Nr. 165/1999, ist anzuwenden.“
  * § 24d Abs 2: „Das Bundesministerium für Gesundheit und Frauen ist berechtigt, bei der Bundesanstalt Statistik Österreich für den Zweck der Berechnung von Mortalitätsraten im Zusammenhang mit Todesfällen, die ihre Ursachen in den gesundheitlichen Langzeitfolgen von risikoreichem Drogenkonsum haben (suchtmittelkonsumbezogene Mortalitätskohortenanalysen), Informationen zum Todeszeitpunkt und zur Todesursache von Verstorbenen anzufordern, hinsichtlich derer sich aus dem gemäß § 25 Abs. 14 in das Statistik-Register übernommenen Eintrag ergibt, dass sie sich vor ihrem Tod einer Substitutionsbehandlung unterzogen haben.“
  * § 24d Abs 3: „Soweit personenbezogene Daten zu wissenschaftlichen oder historischen Forschungszwecken oder statistischen Zwecken verarbeitet werden, kommen dem Betroffenen, vorbehaltlich der Bedingungen und Garantien gemäß Art. 89 Abs. 1, die Rechte gemäß Art. 15, 16, 18 und 21 DSGVO nicht zu.“
* **§ 25 SMG:**
  * § 25 Abs 1 Satz 1: „Die Bundesministerin für Arbeit, Soziales, Gesundheit und Konsumentenschutz hat das Suchtmittelregister und das bundesweite Substitutionsregister jeweils als elektronisches Register einzurichten und zu betreiben und ist Verantwortliche gemäß Art. 4 Z 7 DSGVO dieser Register.“
  * § 25 Abs 1 Satz 2: „Das Bundesministerium für Gesundheit hat im Hinblick auf die im § 24 Z 1 bis 2 genannten Zwecke“
  * § 25 Abs 1 Z 1: „die nach § 24a Abs. 2 und 2a sowie Abs. 3 Z 1 bis 4 und 6 bis 8 gemeldeten Daten in das Suchtmittelregister,“
  * § 25 Abs 1 Z 2: „die nach § 24b Abs. 1 gemeldeten Daten in das bundesweite Substitutionsregister“
  * § 25 Abs 1 Schlussteil Satz 1: „einzutragen und für Zwecke der Auskunfterteilung gemäß § 26 evident zu halten.“
  * § 25 Abs 1 Schlussteil Satz 2: „Soweit Daten ausschließlich für statistische und wissenschaftliche Untersuchungen erforderlich sind (§ 24a Abs. 3 Z 5, § 24b Abs. 2), sind diese unmittelbar nach erfolgter Meldung in das Statistik-Register (Abs. 14) überzuführen und ist jeder direkte oder indirekte Personenbezug aus dem Suchtmittelregister oder dem bundesweiten Substitutionsregister zu löschen.“
  * § 25 Abs 2 Satz 1: „Die Bundesministerin für Arbeit, Soziales, Gesundheit und Konsumentenschutz kann das Suchtmittelregister oder das bundesweite Substitutionsregister jeweils in Form einer gemeinsamen Verantwortung gemäß Art. 4 Z 7 in Verbindung mit Art. 26 Abs. 1 DSGVO einrichten und betreiben und ist auch in diesem Fall Verantwortliche gemäß Art. 4 Z 7 DSGVO.“
  * § 25 Abs 2 Satz 2: „Im Fall einer solchen gemeinsamen Verantwortung sind weitere Verantwortliche jene Behörden, die dem Register Daten online übermitteln oder daraus personenbezogene Daten online abfragen.“
  * § 25 Abs 2 Satz 3: „Das sind“
  * § 25 Abs 2 Z 1 Satz 1: „hinsichtlich des Suchtmittelregisters“
  * § 25 Abs 2 Z 1 lit a: „die Bezirksverwaltungsbehörden als Verwaltungsstrafbehörden bezüglich der Daten gemäß § 24a Abs. 2a, und“
  * § 25 Abs 2 Z 1 lit b: „die Bezirksverwaltungsbehörden als Gesundheitsbehörden bezüglich der Daten gemäß § 24a Abs. 2 und 3,“
  * § 25 Abs 2 Z 2: „hinsichtlich des bundesweiten Substitutionsregisters die Bezirksverwaltungsbehörden als Gesundheitsbehörden bezüglich der Daten gemäß § 24b.“
  * § 25 Abs 2 Schlussteil: „Die Erfüllung von Informations-, Auskunfts-, Berichtigungs- und Löschungspflichten sowie sonstiger Pflichten nach der DSGVO obliegt neben der Bundesministerin für Arbeit, Soziales, Gesundheit und Konsumentenschutz jedem Verantwortlichen hinsichtlich jener Daten, die im Zusammenhang mit den von ihm geführten Verfahren oder den von ihm gesetzten Maßnahmen verarbeitet wurden.“
  * § 25 Abs 3 Satz 1: „Das Bundesministerium für Gesundheit kann die Online-Übermittlung der Daten“
  * § 25 Abs 3 Z 1: „gemäß § 24a Abs. 2a durch die meldepflichtigen Bezirksverwaltungsbehörden als Verwaltungsstrafbehörden,“
  * § 25 Abs 3 Z 2: „gemäß § 24a Abs. 3 oder § 24b durch die meldepflichtigen Bezirksverwaltungsbehörden als Gesundheitsbehörden bestimmen.“
  * § 25 Abs 4: „Das Bundesministerium für Gesundheit kann bestimmen, dass die Übermittlung von Daten aus den in Abs. 1 genannten Registern an die Bezirksverwaltungsbehörden als Gesundheitsbehörden (§ 26 Abs. 2 Z 1, Abs. 4) dadurch erfolgt, dass den Behörden der Online-Zugriff auf die im betreffenden Register gespeicherten Daten gewährt wird (Online-Abfrage).“
  * § 25 Abs 5 Satz 1: „Der Online-Zugriff darf den Bezirksverwaltungsbehörden als Gesundheitsbehörden auf das Suchtmittelregister oder auf das bundesweite Substitutionsregister nur unter der Voraussetzung eingeräumt werden, dass die betreffende Behörde“
  * § 25 Abs 5 Z 1: „sämtliche Anforderungen an die Identifikation, Authentifizierung und Autorisierung (Abs. 6) der Person, die die online Daten übermitteln oder abfragen soll, nachgewiesen hat,“
  * § 25 Abs 5 Z 2: „den Namen und die Rolle der Person, die online Daten übermittelt oder abfragt, und den Zeitpunkt des Online-Vorgangs mitprotokolliert,“
  * § 25 Abs 5 Z 3: „die Online-Übermittlung oder Online-Abfrage erst nach eindeutiger Identifikation jener Person, deren Daten übermittelt oder abgefragt werden, auf Grund eines bereichsspezifischen Personenkennzeichens (§§ 9 und 13 Abs. 2 des E-Government-Gesetzes, BGBl. I Nr. 10/2004) erfolgt.“
  * § 25 Abs 6 Satz 1: „Im Sinne des Abs. 5 Z 1 ist“
  * § 25 Abs 6 Z 1: „Identifikation der Vorgang gemäß § 2 Abs. Z 4 E-GovG,“
  * § 25 Abs 6 Z 2: „Authentifizierung der Vorgang gemäß § 2 Abs. Z 6 E-GovG,“
  * § 25 Abs 6 Z 3: „Autorisierung das von der auf das Suchtmittelregister oder das bundesweite Substitutionsregister zugriffsberechtigten Behörde oder Stelle, die der zugreifenden Person Zugriffsrechte auf bestimmte Datenanwendungen einräumt, für den Zugriff auf das betreffende Register bestätigte Rechteprofil der zugreifenden Person.“
  * § 25 Abs 7 Satz 1: „Der Bundesminister oder die Bundesministerin für Gesundheit hat sicherzustellen, dass“
  * § 25 Abs 7 Z 1: „alle durchgeführten Verarbeitungsvorgänge, wie insbesondere Dateneintragungen, -änderungen, –zugriffe und -abfragen, nachvollziehbar sind,“
  * § 25 Abs 7 Z 2: „ein Zugriff unbefugter Personen auf die Register und die darin erfassten Daten ausgeschlossen ist,“
  * § 25 Abs 7 Z 3: „Zugriffsberechtigungen zu den Registern nur in jenem Umfang gewährt werden, als dies für Zwecke der Übermittlung von Daten oder des Zugriffs auf Daten notwendig ist, und“
  * § 25 Abs 7 Z 4: „Rollen festzulegen die sicherstellen, dass die auf das Register zugreifende Person nur zu den für den Zweck des Datenzugriffs relevanten Teilen des Registers Zugang erlangt.“
  * § 25 Abs 8 Satz 1: „Personen, die auf personenbezogene Daten zugreifen, haben sich von der Übereinstimmung zwischen der Person, über die Daten abgefragt werden sollen, und der Person, auf deren Daten im jeweiligen Register zugegriffen wird, zu überzeugen.“
  * § 25 Abs 10 Satz 1: „Das Bundesministerium für Gesundheit darf auf die direkt personenbezogenen Daten des Suchtmittelregisters und des bundesweiten Substitutionsregisters zugreifen, soweit dies“
  * § 25 Abs 10 Z 1: „zur Erfüllung der Informations-, Auskunfts-, Berichtigungs- und Löschungspflichten sowie sonstiger Pflichten nach der DSGVO erforderlich ist,“
  * § 25 Abs 10 Z 2: „zur Datenübermittlung im Rahmen eines Ersuchens der gemäß § 26 Abs. 2 Z 1 und Abs. 4 berechtigten Bezirksverwaltungsbehörde als Gesundheitsbehörde erforderlich ist,“
  * § 25 Abs 10 Z 3: „im Falle der Meldungen gemäß § 24a Abs. 2a zur Vollziehung der den Verkehr und die Gebarung mit Suchtmitteln und Drogenausgangsstoffen regelnden Vorschriften erforderlich ist.“
  * § 25 Abs 10 Schlussteil: „Die Absätze 5 bis 8 sind anzuwenden.“
  * § 25 Abs 11: „Das Bundesministerium für Gesundheit hat die personenbezogenen Daten längstens nach Ablauf von fünf Jahren ab Einlangen der Daten aus dem Suchtmittelregister zu löschen.“
  * § 25 Abs 12: „Bei der Verarbeitung personenbezogener Daten des 4. Hauptstückes sind die Rechte und Pflichten gemäß Art. 13, 14, 18 und 21 DSGVO ausgeschlossen.“
  * § 25 Abs 13 Satz 1: „Das Bundesministerium für Gesundheit hat“
  * § 25 Abs 13 Z 1: „nach Einlangen einer Meldung, wonach die Behandlung einer Person bei einem Arzt beendet worden ist, oder“
  * § 25 Abs 13 Z 2: „nach Bekanntwerden des Todes der Behandelten,“
  * § 25 Abs 13 Schlussteil Satz 1: „die diesen Behandelten betreffenden Daten aus dem bundesweiten Substitutionsregister zu löschen.“
  * § 25 Abs 13 Schlussteil Satz 2: „Die Löschung hat im Fall der Z 1 längstens nach Ablauf von sechs Monaten ab Einlangen der Meldung über die Beendigung der Behandlung zu erfolgen, sofern nicht innerhalb dieser Frist eine Meldung einlangt, dass die Behandlung durch einen anderen Arzt fortgesetzt wird.“
  * § 25 Abs 13 Schlussteil Satz 3: „Im Fall der Z 2 sind die Daten unverzüglich nach Bekanntwerden des Todes des Behandelten zu löschen.“
  * § 25 Abs 14 Satz 1: „Die Verpflichtung zur Löschung gemäß Abs. 11 und 13 besteht nicht, soweit die Daten für die Auswertung gemäß § 24d erforderlich sind und ausschließlich in pseudonymisierter Form verarbeitet werden.“
  * § 25 Abs 14 Satz 2: „Zu diesem Zweck ist ein eigenes Statistik-Register mit ausschließlich pseudonymisierten Daten zu führen, in das die Daten der Register gemäß §§ 24a und 24b nach der Ersetzung der Identifikationsdaten durch das nicht-rückführbar verschlüsselte bereichsspezifische Personenkennzeichen des Eingetragenen zu übernehmen sind.“
  * § 25 Abs 14 Satz 3: „Nicht der Pseudonymisierung unterliegen das Geschlecht, Geburtsjahr, der Geburtsstaat, die Staatsbürgerschaft und der Bezirk, in dem der Eingetragene gemeldet ist.“
  * § 25 Abs 14 Satz 4: „Das Bundesministerium für Gesundheit hat für alle Auswertungen aus dem Statistik-Register eigens einen Auftragsverarbeiter heranzuziehen, dem unter keinen Umständen Zugriff auf die Register gemäß §§ 24a oder 24b eingeräumt werden darf.“
  * § 25 Abs 14 Satz 5: „Der Auftragsverarbeiter stellt dem Bundesministerium für Gesundheit ausschließlich die anonymisierten Auswertungsergebnisse zur Verfügung.“
* **§ 26 SMG:**
  * § 26 Abs 1: „Das Bundesministerium für Gesundheit darf die nach § 24a an das Suchtmittelregister gemeldeten Daten einschließlich personenbezogener Daten nur an die Bezirksverwaltungsbehörden übermitteln, soweit für diese die Daten im Einzelfall zur Wahrnehmung der ihnen nach diesem Bundesgesetz übertragenen Aufgaben eine wesentliche Voraussetzung bilden.“
  * § 26 Abs 2 Satz 1: „Soweit die Übermittlung von Daten aus dem Suchtmittelregister nach Abs. 1 gestattet ist, darf sie umfassen“
  * § 26 Abs 2 Z 1: „im Falle der Bezirksverwaltungsbehörden als Gesundheitsbehörden die gemäß § 24a Abs. 2 und 3 gemeldeten Daten,“
  * § 26 Abs 2 Z 2 Satz 1: „im Falle der Bezirksverwaltungsbehörden als Verwaltungsstrafbehörden die gemäß § 24a Abs. 2a gemeldeten Daten.“
  * § 26 Abs 3: „Nicht der Übermittlung unterliegen die Daten gemäß § 24a Abs. 3 Z 5 und 6.“
  * § 26 Abs 4 Satz 1: „Das Bundesministerium für Gesundheit darf die gemäß § 24b Abs. 1 an das bundesweite Substitutionsregister gemeldeten Daten einschließlich personenbezogener Daten nur übermitteln an die Bezirksverwaltungsbehörden als Gesundheitsbehörden, soweit für diese die Daten im Einzelfall zur Vollziehung der ihnen im Rahmen dieses Bundesgesetzes oder einer gemäß § 10 erlassenen Verordnung eine wesentliche Voraussetzung bilden.“
  * § 26 Abs 4 Satz 2: „Nicht der Übermittlung unterliegen die für statistische und wissenschaftliche Untersuchungen erforderlichen Daten gemäß § 24b Abs. 2.“
  * § 26 Abs 4 Satz 3: „Die Bezirksverwaltungsbehörde als Gesundheitsbehörde darf, nach Maßgabe der Bestimmungen des Allgemeinen Verwaltungsverfahrensgesetzes 1991 über die örtliche Zuständigkeit, die erhaltenen Daten nur an andere Bezirksverwaltungsbehörden als Gesundheitsbehörden sowie an Ärzte oder Apotheker übermitteln, soweit dies im Einzelfall zur Hintanhaltung der Mehrfachbehandlung eines Suchtkranken erforderlich ist.“
  * § 26 Abs 5: „Eine Übermittlung der aus dem Suchtmittelregister oder aus dem bundesweiten Substitutionsregister erhaltenen Daten durch die im Abs. 1 oder 4 genannten Stellen an Dritte ist unzulässig, soweit sich aus diesem Bundesgesetz nichts anderes ergibt.“
* **§ 26a SMG:**
  * § 26a: „Der Bundesminister oder die Bundesministerin für Gesundheit hat für die Bereitstellung einer nationalen Kontaktstelle im Informationsnetz der Europäischen Beobachtungsstelle für Drogen und Drogensucht sowie für die hinsichtlich der Gesundheit der Bevölkerung erforderliche Information auf dem Gebiet der Suchtprävention einschließlich der Information über die Beratungs- und Betreuungseinrichtungen Sorge zu tragen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026, Justiz: Rechtssätze zu §§ 24d, 25, 26, 26a (je 0 Treffer). VwGH, VfGH und
Bundesverwaltungsgericht nicht abgefragt.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Weitergabe von Suchtmittelregister-Daten an eine andere Bezirksverwaltungsbehörde (§ 26 Abs 5):** Verboten ist die Übermittlung „an Dritte“; ob eine andere Behörde, die selbst Empfängerin nach Abs 1 sein kann, Dritte ist, sagt § 26 nicht. Das Modell gibt `offen` (`smg26Weitergabe`). Die Ausnahme in Abs 4 Satz 3 steht bei den Substitutionsdaten.

## Befunde

* **Löschfristen mit Grenztagen (`smg25LoeschfristGrenze`):** fünf Jahre ab Einlangen im Suchtmittelregister; sechs Monate
  nach Meldung des Behandlungsendes im Substitutionsregister, außer ein anderer Arzt meldet innerhalb der Frist die
  Fortsetzung; bei Tod unverzüglich.
* **Die Löschpflicht entfällt nur für die statistische Auswertung in ausschließlich pseudonymisierter Form
  (`smg25AusnahmeNurPseudonym`).**
* **Übermittlung nur an Bezirksverwaltungsbehörden (`smg26NurBvb`):** Gesundheitsbehörden bekommen die Daten nach § 24a
  Abs 2 und 3, Strafbehörden die nach Abs 2a; nie die Angaben nach § 24a Abs 3 Z 5 und 6. Die Weitergabe an Dritte ist
  unzulässig, außer das SMG sagt etwas anderes: Gegen Mehrfachbehandlung dürfen die Gesundheitsbehörden die Daten aus dem
  Substitutionsregister an andere Gesundheitsbehörden, Ärzte oder Apotheker geben, nicht die aus dem Suchtmittelregister
  (`smg26Weitergabe`).

**Annahmen:** (1) Fristende nach Jahren und Monaten mit `Datum.plusJahre`/`plusMonate` (Monatsende abgeschnitten); § 25
sagt nichts über Wochenenden. (2) ‚Im Einzelfall wesentliche Voraussetzung‘, ‚erforderlich‘ und die Garantien nach Art 89
Abs 1 DSGVO sind Wertungen.

## Nicht modelliert

* Die technischen Vorgaben und Organisationspflichten: Zuständigkeit und Einrichtung der Register, Rollenkonzept,
  Protokollpflichten (soweit nicht Voraussetzung des Online-Zugriffs), Auftragsverarbeiter.
* @nicht-modelliert p24d/abs1/satz2: Verweis auf § 7 Abs 5 DSG
* @nicht-modelliert p25/abs1/satz1: Einrichtungspflicht und Verantwortlichkeit
* @nicht-modelliert p25/abs2/satz1: Ermächtigung zur gemeinsamen Verantwortung (Ermessen)
* @nicht-modelliert p25/abs2/s1: Pflichten aller Verantwortlichen nach der DSGVO
* @nicht-modelliert p25/abs10/s1: Verweis „Die Absätze 5 bis 8 sind anzuwenden“; die Abs 5 bis 8 rechnet `onlineZugriffErlaubt` nur für den Online-Zugriff
* @nicht-modelliert p25/abs3/satz1: Ermessen, die Online-Übermittlung zu bestimmen
* @nicht-modelliert p25/abs3/z1: Teil des Ermessens nach Abs 3
* @nicht-modelliert p25/abs3/z2: Teil des Ermessens nach Abs 3
* @nicht-modelliert p25/abs4: Ermessen, die Online-Abfrage vorzusehen
* @nicht-modelliert p25/abs6/satz1: Begriffsbestimmungen für Abs 5 Z 1
* @nicht-modelliert p25/abs6/z1: Verweis auf das E-GovG
* @nicht-modelliert p25/abs6/z2: Verweis auf das E-GovG
* @nicht-modelliert p25/abs6/z3: Begriffsbestimmung Autorisierung
* @nicht-modelliert p25/abs7/satz1: Organisationspflicht des Ministers
* @nicht-modelliert p25/abs7/z1: Nachvollziehbarkeit (Organisationspflicht)
* @nicht-modelliert p25/abs7/z2: Zugriffsschutz (Organisationspflicht)
* @nicht-modelliert p25/abs7/z3: Berechtigungen nur im nötigen Umfang (Organisationspflicht)
* @nicht-modelliert p25/abs7/z4: Rollenkonzept (Organisationspflicht)
* @nicht-modelliert p25/abs8/satz1: Sorgfaltspflicht der Zugreifenden
* @nicht-modelliert p25/abs8/satz2: Anmerkung im RIS, Abs 9 ist aufgehoben
* @nicht-modelliert p26/abs2/z2/satz2: Anmerkung im RIS, Z 3 und 4 sind aufgehoben
* @nicht-modelliert p26a/t1: Informations- und Kontaktstellenpflicht des Ministers ohne Folge für Personen

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 24d, 25, 26, 26a SMG | `smg25LoeschfristGrenze`, `smg25AusnahmeNurPseudonym`, `smg26NurBvb`, `smg26Weitergabe`

namespace AustrianLawLean.SMG.Registerdaten

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Die Datenarten aus den Meldungen. -/
inductive Daten where
  | paragraf24aAbs2
  | paragraf24aAbs2a
  /-- § 24a Abs 3 mit der Ziffer (1 bis 8). -/
  | paragraf24aAbs3 (ziffer : Nat)
  | paragraf24bAbs1
  | paragraf24bAbs2
  deriving DecidableEq, Repr

/-- Wohin die Daten gehören. -/
inductive Ziel where
  | suchtmittelregister
  | substitutionsregister
  /-- Nur statistisch erforderlich: ins Statistik-Register, Personenbezug in den beiden Registern zu löschen. -/
  | statistikRegister
  | nichtGenannt
  deriving DecidableEq, Repr

/-- § 25 Abs 1: Wohin kommen die gemeldeten Daten?

    * @key p25/abs1/satz2
    * @key p25/abs1/z1
    * @key p25/abs1/z2
    * @key p25/abs1/s1/satz1
    * @key p25/abs1/s1/satz2 -/
def eintragung : Daten → Ziel
  | .paragraf24aAbs2 | .paragraf24aAbs2a => .suchtmittelregister
  | .paragraf24aAbs3 z =>
    if z == 5 then .statistikRegister
    else if (1 ≤ z && z ≤ 4) || (6 ≤ z && z ≤ 8) then .suchtmittelregister else .nichtGenannt
  | .paragraf24bAbs1 => .substitutionsregister
  | .paragraf24bAbs2 => .statistikRegister

/-- Die Behördenrolle der Bezirksverwaltungsbehörde. -/
inductive Rolle where
  | gesundheitsbehoerde
  | verwaltungsstrafbehoerde
  deriving DecidableEq, Repr

/-- Wer außer dem Ministerium Verantwortlicher bei gemeinsamer Verantwortung ist: Behörden, die dem Register Daten
    online übermitteln oder daraus online abfragen (`onlineZugriff`), nach Daten und Rolle.

    * @key p25/abs2/satz2
    * @key p25/abs2/satz3
    * @key p25/abs2/z1/satz1
    * @key p25/abs2/z1/lita
    * @key p25/abs2/z1/litb
    * @key p25/abs2/z2 -/
def mitverantwortlich (r : Rolle) (d : Daten) (onlineZugriff : Bool) : Bool :=
  onlineZugriff && match r, d with
  | .verwaltungsstrafbehoerde, .paragraf24aAbs2a => true
  | .gesundheitsbehoerde, .paragraf24aAbs2 => true
  | .gesundheitsbehoerde, .paragraf24aAbs3 _ => true
  | .gesundheitsbehoerde, .paragraf24bAbs1 => true
  | .gesundheitsbehoerde, .paragraf24bAbs2 => true
  | _, _ => false

/-- § 25 Abs 5: Darf der Online-Zugriff eingeräumt werden? Alle drei Voraussetzungen.

    * @key p25/abs5/satz1
    * @key p25/abs5/z1
    * @key p25/abs5/z2
    * @key p25/abs5/z3 -/
def onlineZugriffErlaubt (identifikationNachgewiesen protokolliert eindeutigIdentifiziertMitBpk : Bool) : Bool :=
  identifikationNachgewiesen && protokolliert && eindeutigIdentifiziertMitBpk

/-- Die Zwecke, zu denen das Ministerium auf direkt personenbezogene Daten zugreifen darf. -/
inductive Zugriffszweck where
  | dsgvoPflichten
  | ersuchenDerGesundheitsbehoerde
  | vollzugDerVerkehrsvorschriften (meldungNachAbs2a : Bool)
  | sonstiger
  deriving DecidableEq, Repr

/-- § 25 Abs 10: nur, soweit es erforderlich ist.

    * @key p25/abs10/satz1
    * @key p25/abs10/z1
    * @key p25/abs10/z2
    * @key p25/abs10/z3 -/
def ministeriumZugriff (z : Zugriffszweck) (erforderlich : Wertung) : Wertung :=
  match z with
  | .dsgvoPflichten | .ersuchenDerGesundheitsbehoerde => erforderlich
  | .vollzugDerVerkehrsvorschriften a => if a then erforderlich else .nein
  | .sonstiger => .nein

/-- § 25 Abs 11: der letzte Tag, an dem im Suchtmittelregister gelöscht sein muss.

    * @key p25/abs11 -/
def loeschenBis (einlangen : Datum) : Datum := Datum.plusJahre einlangen 5

/-- § 25 Abs 14: Entfällt die Löschpflicht, weil die Daten für die Auswertung nach § 24d erforderlich sind und
    ausschließlich pseudonymisiert verarbeitet werden? Gilt für die Fristen nach Abs 11 und 13.

    * @key p25/abs14/satz1 -/
def loeschAusnahme (fuerAuswertungErforderlich : Wertung) (nurPseudonymisiert : Bool) : Wertung :=
  if nurPseudonymisiert then fuerAuswertungErforderlich else .nein

/-- Muss am Tag `heute` gelöscht sein (Suchtmittelregister, Abs 11 mit Abs 14)? -/
def suchtmittelLoeschungFaellig (einlangen heute : Datum) (auswertung : Wertung) (pseudonym : Bool) : Wertung :=
  if Datum.lt (loeschenBis einlangen) heute then (loeschAusnahme auswertung pseudonym).nicht else .nein

/-- Anlass zum Löschen im Substitutionsregister. -/
inductive Loeschanlass where
  /-- Meldung des Behandlungsendes, mit dem Tag des Einlangens. -/
  | behandlungsEnde (einlangen : Datum) (fortsetzungGemeldet : Option Datum)
  /-- Tod, mit dem Tag des Bekanntwerdens. -/
  | tod (bekannt : Datum)
  deriving DecidableEq, Repr

/-- Die Löschpflicht im Substitutionsregister: ob sie besteht (Abs 13 mit der Ausnahme des Abs 14) und bis wann. -/
structure Loeschpflicht where
  besteht : Wertung
  /-- Letzter Tag der Löschung; `none`: keine Löschung. -/
  bisSpaetestens : Option Datum
  deriving DecidableEq, Repr

/-- § 25 Abs 13 ohne die Ausnahme: der letzte Tag für die Löschung; `none`: keine Löschung aus diesem Anlass (ein anderer
    Arzt führt weiter). Beim Tod ist unverzüglich zu löschen (Tag des Bekanntwerdens).

    * @key p25/abs13/satz1
    * @key p25/abs13/z1
    * @key p25/abs13/z2
    * @key p25/abs13/s1/satz1
    * @key p25/abs13/s1/satz2
    * @key p25/abs13/s1/satz3 -/
def substitutionFrist : Loeschanlass → Option Datum
  | .behandlungsEnde e f =>
    let bis := Datum.plusMonate e 6
    match f with
    | some t => if Datum.le t bis then none else some bis
    | none => some bis
  | .tod bekannt => some bekannt

/-- § 25 Abs 13 mit Abs 14: Löschpflicht und Frist im Substitutionsregister.

    * @key p25/abs14/satz1 -/
def substitutionLoeschpflicht (a : Loeschanlass) (auswertung : Wertung) (pseudonym : Bool) : Loeschpflicht :=
  match substitutionFrist a with
  | none => ⟨.nein, none⟩
  | some d =>
    let b := (loeschAusnahme auswertung pseudonym).nicht
    ⟨b, if b == .nein then none else some d⟩

/-- Merkmale, die nicht pseudonymisiert werden. -/
inductive Merkmal where
  | geschlecht | geburtsjahr | geburtsstaat | staatsbuergerschaft | meldebezirk | name | anschrift | geburtsdatum
  deriving DecidableEq, Repr

/-- § 25 Abs 14: Bleibt das Merkmal im Statistik-Register unverschlüsselt?

    * @key p25/abs14/satz2
    * @key p25/abs14/satz3 -/
def bleibtKlar : Merkmal → Bool
  | .geschlecht | .geburtsjahr | .geburtsstaat | .staatsbuergerschaft | .meldebezirk => true
  | _ => false

/-- § 25 Abs 14: Der Auftragsverarbeiter liefert nur anonymisierte Ergebnisse und bekommt keinen Zugriff auf die
    Register nach §§ 24a und 24b.

    * @key p25/abs14/satz4
    * @key p25/abs14/satz5 -/
def auftragsverarbeiterDarf (zugriffAufRegister ergebnisAnonymisiert : Bool) : Bool :=
  !zugriffAufRegister && ergebnisAnonymisiert

/-- § 25 Abs 12 und § 24d Abs 3: Rechte nach der DSGVO, die nicht zustehen. -/
inductive Recht where
  | art13 | art14 | art15 | art16 | art18 | art21
  deriving DecidableEq, Repr

/-- § 25 Abs 12: bei der Verarbeitung nach dem 4. Hauptstück sind Art 13, 14, 18 und 21 ausgeschlossen.

    * @key p25/abs12 -/
def ausgeschlossenAbs12 : Recht → Bool
  | .art13 | .art14 | .art18 | .art21 => true
  | _ => false

/-- § 24d Abs 3: bei Forschung und Statistik (mit den Garantien nach Art 89 Abs 1) Art 15, 16, 18 und 21.

    * @key p24d/abs3 -/
def ausgeschlossen24d (forschungOderStatistik : Bool) (garantienNachArt89 : Wertung) (r : Recht) : Wertung :=
  if forschungOderStatistik && (match r with
     | .art15 | .art16 | .art18 | .art21 => true
     | _ => false)
  then garantienNachArt89 else .nein

/-- § 24d Abs 1: Darf das Ministerium die gemeldeten Daten für Analysen verarbeiten? Zweck und keine
    personenbezogenen Ergebnisse.

    * @key p24d/abs1/satz1 -/
def analyseZulaessig (zweckGenannt personenbezogeneErgebnisseAlsZiel : Bool) : Bool :=
  zweckGenannt && !personenbezogeneErgebnisseAlsZiel

/-- § 24d Abs 2 (mit § 47 Abs 18): Dürfen Todeszeitpunkt und -ursache angefordert werden? Zur Berechnung der
    Mortalität, bei Personen mit Substitutionsbehandlung laut Statistik-Register, die 2002 oder später starben.

    * @key p24d/abs2
    * @key p47/abs18 -/
def todesinformationen (zweckMortalitaet substitutionLautStatistikregister : Bool) (todesjahr : Nat) : Bool :=
  zweckMortalitaet && substitutionLautStatistikregister && decide (2002 ≤ todesjahr)

/-- § 26 Abs 1 bis 3: Darf das Ministerium die Daten aus dem Suchtmittelregister an diese Behörde übermitteln?
    `anBvb` und „im Einzelfall wesentlich“ sind Voraussetzungen.

    * @key p26/abs1
    * @key p26/abs2/satz1
    * @key p26/abs2/z1
    * @key p26/abs2/z2/satz1
    * @key p26/abs3 -/
def uebermittlungSuchtmittel (anBvb : Bool) (r : Rolle) (d : Daten) (wesentlich : Wertung) : Wertung :=
  if !anBvb then .nein
  else if eintragung d != .suchtmittelregister then .nein
  else match r, d with
    | .gesundheitsbehoerde, .paragraf24aAbs2 => wesentlich
    | .gesundheitsbehoerde, .paragraf24aAbs3 z => if z == 6 then .nein else wesentlich
    | .verwaltungsstrafbehoerde, .paragraf24aAbs2a => wesentlich
    | _, _ => .nein

/-- § 26 Abs 4 Satz 1 und 2: Substitutionsdaten nur an Gesundheitsbehörden; nicht die statistischen.

    * @key p26/abs4/satz1
    * @key p26/abs4/satz2 -/
def uebermittlungSubstitution (anBvb : Bool) (r : Rolle) (d : Daten) (wesentlich : Wertung) : Wertung :=
  if anBvb && r == .gesundheitsbehoerde && d == .paragraf24bAbs1 then wesentlich else .nein

/-- Empfänger einer Weitergabe durch die Behörde. -/
inductive Empfaenger where
  | gesundheitsbehoerde
  | arzt
  | apotheker
  | dritter
  deriving DecidableEq, Repr

/-- Aus welchem Register die Behörde die Daten erhalten hat. -/
inductive Herkunft where
  | suchtmittelregister
  | substitutionsregister
  deriving DecidableEq, Repr

/-- § 26 Abs 4 Satz 3 und Abs 5: Weitergabe durch die Gesundheitsbehörde. Satz 3 erlaubt sie nur für die Daten aus dem
    Substitutionsregister, nur an Gesundheitsbehörden, Ärzte oder Apotheker und nur zur Hintanhaltung der
    Mehrfachbehandlung eines Suchtkranken. Sonst gilt das Verbot der Übermittlung an Dritte (Abs 5); bei Daten aus dem
    Suchtmittelregister und einer anderen Gesundheitsbehörde bleibt offen, ob sie Dritte ist. `nein` heißt: nach § 26
    unzulässig (andere Bestimmungen des SMG bleiben).

    * @key p26/abs4/satz3
    * @key p26/abs5 -/
def weitergabe (h : Herkunft) (e : Empfaenger) (gegenMehrfachbehandlung : Wertung) : Wertung :=
  match h, e with
  | _, .dritter => .nein
  | .substitutionsregister, _ => gegenMehrfachbehandlung
  | .suchtmittelregister, .gesundheitsbehoerde => .offen
  | .suchtmittelregister, _ => .nein

/-- Der heutige Wortlaut am Tag `tag` (§§ 24d, 25: seit 25. 5. 2018); davor keine Antwort. -/
def eintragungAm (tag : Datum) (d : Daten) : Option Ziel := Geltung.ab Geltung.ab2018 tag (eintragung d)

/-! ## Sätze -/

/-- Fünf Jahre ab Einlangen; am letzten Tag noch nicht fällig. -/
theorem smg25LoeschfristGrenze :
    loeschenBis ⟨2020, 3, 1⟩ = ⟨2025, 3, 1⟩ ∧
    suchtmittelLoeschungFaellig ⟨2020, 3, 1⟩ ⟨2025, 3, 1⟩ .nein false = .nein ∧
    suchtmittelLoeschungFaellig ⟨2020, 3, 1⟩ ⟨2025, 3, 2⟩ .nein false = .ja ∧
    substitutionFrist (.behandlungsEnde ⟨2026, 1, 15⟩ none) = some ⟨2026, 7, 15⟩ ∧
    substitutionFrist (.behandlungsEnde ⟨2026, 1, 15⟩ (some ⟨2026, 7, 15⟩)) = none ∧
    substitutionFrist (.behandlungsEnde ⟨2026, 1, 15⟩ (some ⟨2026, 7, 16⟩)) = some ⟨2026, 7, 15⟩ ∧
    substitutionFrist (.tod ⟨2026, 3, 3⟩) = some ⟨2026, 3, 3⟩ := by decide

/-- Die Ausnahme verlangt Erforderlichkeit und Pseudonymisierung zugleich, in beiden Registern. -/
theorem smg25AusnahmeNurPseudonym :
    suchtmittelLoeschungFaellig ⟨2020, 1, 1⟩ ⟨2026, 1, 1⟩ .ja true = .nein ∧
    suchtmittelLoeschungFaellig ⟨2020, 1, 1⟩ ⟨2026, 1, 1⟩ .ja false = .ja ∧
    suchtmittelLoeschungFaellig ⟨2020, 1, 1⟩ ⟨2026, 1, 1⟩ .nein true = .ja ∧
    suchtmittelLoeschungFaellig ⟨2020, 1, 1⟩ ⟨2026, 1, 1⟩ .offen true = .offen ∧
    substitutionLoeschpflicht (.tod ⟨2026, 3, 3⟩) .ja true = ⟨.nein, none⟩ ∧
    substitutionLoeschpflicht (.tod ⟨2026, 3, 3⟩) .ja false = ⟨.ja, some ⟨2026, 3, 3⟩⟩ ∧
    substitutionLoeschpflicht (.tod ⟨2026, 3, 3⟩) .offen true = ⟨.offen, some ⟨2026, 3, 3⟩⟩ ∧
    substitutionLoeschpflicht (.behandlungsEnde ⟨2026, 1, 15⟩ (some ⟨2026, 2, 1⟩)) .nein false = ⟨.nein, none⟩ ∧
    [Merkmal.geschlecht, .geburtsjahr, .geburtsstaat, .staatsbuergerschaft, .meldebezirk, .name, .anschrift,
      .geburtsdatum].map bleibtKlar = [true, true, true, true, true, false, false, false] ∧
    auftragsverarbeiterDarf false true = true ∧ auftragsverarbeiterDarf true true = false ∧
    auftragsverarbeiterDarf false false = false := by decide

/-- Eintragung je Datenart und Mitverantwortung. -/
theorem smg25Eintragung :
    [Daten.paragraf24aAbs2, .paragraf24aAbs2a, .paragraf24aAbs3 4, .paragraf24aAbs3 5, .paragraf24aAbs3 6,
      .paragraf24aAbs3 8, .paragraf24aAbs3 9, .paragraf24bAbs1, .paragraf24bAbs2].map eintragung
    = [.suchtmittelregister, .suchtmittelregister, .suchtmittelregister, .statistikRegister, .suchtmittelregister,
       .suchtmittelregister, .nichtGenannt, .substitutionsregister, .statistikRegister] ∧
    eintragung (.paragraf24aAbs3 0) = .nichtGenannt ∧ eintragung (.paragraf24aAbs3 1) = .suchtmittelregister ∧
    mitverantwortlich .gesundheitsbehoerde .paragraf24aAbs2 true = true ∧
    mitverantwortlich .gesundheitsbehoerde .paragraf24aAbs2 false = false ∧
    mitverantwortlich .gesundheitsbehoerde (.paragraf24aAbs3 1) true = true ∧
    mitverantwortlich .gesundheitsbehoerde .paragraf24bAbs1 true = true ∧
    mitverantwortlich .gesundheitsbehoerde .paragraf24bAbs2 true = true ∧
    eintragungAm ⟨2018, 5, 24⟩ .paragraf24bAbs1 = none ∧
    eintragungAm ⟨2018, 5, 25⟩ .paragraf24bAbs1 = some .substitutionsregister ∧
    mitverantwortlich .verwaltungsstrafbehoerde .paragraf24aAbs2a true = true ∧
    mitverantwortlich .verwaltungsstrafbehoerde .paragraf24aAbs2a false = false ∧
    mitverantwortlich .verwaltungsstrafbehoerde .paragraf24bAbs1 true = false ∧
    mitverantwortlich .gesundheitsbehoerde .paragraf24aAbs2a true = false ∧
    onlineZugriffErlaubt true true true = true ∧ onlineZugriffErlaubt false true true = false ∧
    onlineZugriffErlaubt true false true = false ∧ onlineZugriffErlaubt true true false = false := by decide

/-- Rechte und Zwecke. -/
theorem smg25Rechte :
    [Recht.art13, .art14, .art15, .art16, .art18, .art21].map ausgeschlossenAbs12 = [true, true, false, false, true, true] ∧
    [Recht.art13, .art14, .art15, .art16, .art18, .art21].map (ausgeschlossen24d true .ja)
      = [.nein, .nein, .ja, .ja, .ja, .ja] ∧
    ausgeschlossen24d true .nein .art15 = .nein ∧ ausgeschlossen24d false .ja .art15 = .nein ∧
    ausgeschlossen24d true .offen .art15 = .offen ∧ ausgeschlossen24d true .offen .art13 = .nein ∧
    ministeriumZugriff .dsgvoPflichten .ja = .ja ∧ ministeriumZugriff .sonstiger .ja = .nein ∧
    ministeriumZugriff (.vollzugDerVerkehrsvorschriften false) .ja = .nein ∧
    ministeriumZugriff (.vollzugDerVerkehrsvorschriften true) .ja = .ja ∧
    analyseZulaessig true false = true ∧ analyseZulaessig true true = false ∧ analyseZulaessig false false = false ∧
    todesinformationen true true 2002 = true ∧ todesinformationen true true 2001 = false ∧
    todesinformationen false true 2020 = false ∧ todesinformationen true false 2020 = false := by decide

/-- Übermittlung nur an Bezirksverwaltungsbehörden, mit den richtigen Daten. -/
theorem smg26NurBvb :
    uebermittlungSuchtmittel false .gesundheitsbehoerde .paragraf24aAbs2 .ja = .nein ∧
    uebermittlungSuchtmittel true .gesundheitsbehoerde .paragraf24aAbs2 .ja = .ja ∧
    uebermittlungSuchtmittel true .gesundheitsbehoerde .paragraf24aAbs2a .ja = .nein ∧
    uebermittlungSuchtmittel true .verwaltungsstrafbehoerde .paragraf24aAbs2a .ja = .ja ∧
    uebermittlungSuchtmittel true .verwaltungsstrafbehoerde .paragraf24aAbs2 .ja = .nein ∧
    uebermittlungSuchtmittel true .gesundheitsbehoerde (.paragraf24aAbs3 4) .ja = .ja ∧
    uebermittlungSuchtmittel true .gesundheitsbehoerde (.paragraf24aAbs3 5) .ja = .nein ∧
    uebermittlungSuchtmittel true .gesundheitsbehoerde (.paragraf24aAbs3 6) .ja = .nein ∧
    uebermittlungSuchtmittel true .gesundheitsbehoerde .paragraf24bAbs1 .ja = .nein ∧
    uebermittlungSubstitution true .gesundheitsbehoerde .paragraf24bAbs1 .ja = .ja ∧
    uebermittlungSubstitution true .gesundheitsbehoerde .paragraf24bAbs2 .ja = .nein ∧
    uebermittlungSubstitution true .verwaltungsstrafbehoerde .paragraf24bAbs1 .ja = .nein ∧
    uebermittlungSubstitution false .gesundheitsbehoerde .paragraf24bAbs1 .ja = .nein ∧
    uebermittlungSubstitution true .gesundheitsbehoerde .paragraf24bAbs1 .offen = .offen := by decide

/-- Weitergabe nach Herkunft: Substitutionsdaten gegen Mehrfachbehandlung an Behörden, Ärzte und Apotheker;
    Suchtmittelregister-Daten nicht an Ärzte oder Apotheker. -/
theorem smg26Weitergabe :
    weitergabe .substitutionsregister .arzt .ja = .ja ∧ weitergabe .substitutionsregister .apotheker .nein = .nein ∧
    weitergabe .substitutionsregister .gesundheitsbehoerde .offen = .offen ∧
    weitergabe .substitutionsregister .dritter .ja = .nein ∧
    weitergabe .suchtmittelregister .arzt .ja = .nein ∧ weitergabe .suchtmittelregister .apotheker .ja = .nein ∧
    weitergabe .suchtmittelregister .dritter .ja = .nein ∧
    weitergabe .suchtmittelregister .gesundheitsbehoerde .ja = .offen := by decide

/-- § 26 Abs 1 bis 3 am Tag der Übermittlung; vor dem 1. August 2017 keine Antwort. -/
def uebermittlungSuchtmittelAm (tag : Datum) (anBvb : Bool) (r : Rolle) (d : Daten) (wesentlich : Wertung) :
    Option Wertung :=
  Geltung.ab Geltung.ab2017 tag (uebermittlungSuchtmittel anBvb r d wesentlich)

/-- § 26 Abs 4 Satz 1 und 2 am Tag der Übermittlung. -/
def uebermittlungSubstitutionAm (tag : Datum) (anBvb : Bool) (r : Rolle) (d : Daten) (wesentlich : Wertung) :
    Option Wertung :=
  Geltung.ab Geltung.ab2017 tag (uebermittlungSubstitution anBvb r d wesentlich)

/-- § 26 Abs 4 Satz 3 und Abs 5 am Tag der Weitergabe. -/
def weitergabeAm (tag : Datum) (h : Herkunft) (e : Empfaenger) (gegenMehrfachbehandlung : Wertung) : Option Wertung :=
  Geltung.ab Geltung.ab2017 tag (weitergabe h e gegenMehrfachbehandlung)

/-- § 25 Abs 11 und 14 am Tag der Prüfung; vor dem 25. Mai 2018 keine Antwort. -/
def suchtmittelLoeschungAm (einlangen heute : Datum) (auswertung : Wertung) (pseudonym : Bool) : Option Wertung :=
  Geltung.ab Geltung.ab2018 heute (suchtmittelLoeschungFaellig einlangen heute auswertung pseudonym)

/-- § 25 Abs 13 und 14 am Tag der Prüfung `heute`; vor dem 25. Mai 2018 keine Antwort. -/
def substitutionLoeschungAm (heute : Datum) (a : Loeschanlass) (auswertung : Wertung) (pseudonym : Bool) :
    Option Loeschpflicht :=
  Geltung.ab Geltung.ab2018 heute (substitutionLoeschpflicht a auswertung pseudonym)

/-- Die Stichtage der Übermittlung und der Löschung. -/
theorem smg26Stichtage :
    uebermittlungSuchtmittelAm ⟨2017, 7, 31⟩ true .gesundheitsbehoerde .paragraf24aAbs2 .ja = none ∧
    uebermittlungSuchtmittelAm ⟨2017, 8, 1⟩ true .gesundheitsbehoerde .paragraf24aAbs2 .ja = some .ja ∧
    uebermittlungSubstitutionAm ⟨2017, 7, 31⟩ true .gesundheitsbehoerde .paragraf24bAbs1 .ja = none ∧
    uebermittlungSubstitutionAm ⟨2017, 8, 1⟩ true .gesundheitsbehoerde .paragraf24bAbs1 .ja = some .ja ∧
    suchtmittelLoeschungAm ⟨2012, 1, 1⟩ ⟨2018, 5, 25⟩ .ja true = some .nein ∧
    weitergabeAm ⟨2017, 7, 31⟩ .substitutionsregister .arzt .ja = none ∧
    weitergabeAm ⟨2017, 8, 1⟩ .substitutionsregister .arzt .ja = some .ja ∧
    suchtmittelLoeschungAm ⟨2012, 1, 1⟩ ⟨2018, 5, 24⟩ .nein false = none ∧
    suchtmittelLoeschungAm ⟨2012, 1, 1⟩ ⟨2018, 5, 25⟩ .nein false = some .ja ∧
    substitutionLoeschungAm ⟨2018, 5, 24⟩ (.tod ⟨2018, 5, 24⟩) .nein false = none ∧
    substitutionLoeschungAm ⟨2018, 5, 25⟩ (.tod ⟨2018, 5, 25⟩) .nein false
      = some ⟨.ja, some ⟨2018, 5, 25⟩⟩ := by decide

end AustrianLawLean.SMG.Registerdaten

import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Angehörige der Universität, Personalgruppen, Gewissensfreiheit, Diensterfindung (§§ 94 bis 97, 100 bis 102, 104 bis 108a, 115 UG)

Fassung: RIS, geltende Fassung am 31. Dezember 2026, Universitätsgesetz 2002 (Gesetzesnummer `20002128`). § 94 (`NOR40196497`), § 95 (`NOR40232380`), § 96 (`NOR40232381`), § 97 (`NOR40033991`), § 100 (`NOR40110376`), § 101 (`NOR40033995`), § 102 (`NOR40033996`), § 104 (`NOR40033998`), § 105 (`NOR40033999`), § 106 (`NOR40034000`), § 108 (`NOR40232386`), § 108a (`NOR40110387`), § 115 (`NOR40175832`).

Zitate:
* **§ 94 UG:**
  * § 94 Abs 1 Satz 1: „Zu den Angehörigen der Universität zählen:“
  * § 94 Abs 1 Z 1: „die Studierenden (§ 51 Abs. 2 Z 14c);“
  * § 94 Abs 1 Z 2: „die Forschungsstipendiatinnen und Forschungsstipendiaten;“
  * § 94 Abs 1 Z 4: „das wissenschaftliche und das künstlerische Universitätspersonal;“
  * § 94 Abs 1 Z 5: „das allgemeine Universitätspersonal;“
  * § 94 Abs 1 Z 6: „die Privatdozentinnen und Privatdozenten (§ 102);“
  * § 94 Abs 1 Z 7: „die emeritierten Universitätsprofessorinnen und Universitätsprofessoren;“
  * § 94 Abs 1 Z 8: „die Universitätsprofessorinnen und Universitätsprofessoren im Ruhestand.“
  * § 94 Abs 2 Satz 1: „Zum wissenschaftlichen und künstlerischen Universitätspersonal gehören:“
  * § 94 Abs 2 Z 1: „die Universitätsprofessorinnen und Universitätsprofessoren;“
  * § 94 Abs 2 Z 2: „die Universitätsdozentinnen und Universitätsdozenten sowie die wissenschaftlichen und künstlerischen Mitarbeiterinnen und Mitarbeiter im Forschungs-, Kunst- und Lehrbetrieb;“
  * § 94 Abs 2 Z 3: „die Ärztinnen und Ärzte in Facharztausbildung.“
  * § 94 Abs 3 Satz 1: „Zum allgemeinen Universitätspersonal gehören:“
  * § 94 Abs 3 Z 1: „das administrative Personal;“
  * § 94 Abs 3 Z 2: „das technische Personal;“
  * § 94 Abs 3 Z 3: „das Bibliothekspersonal;“
  * § 94 Abs 3 Z 4: „das Krankenpflegepersonal;“
  * § 94 Abs 3 Z 5: „die Ärztinnen und Ärzte zur ausschließlichen Erfüllung von Aufgaben im Rahmen einer öffentlichen Krankenanstalt.“
* **§ 95 UG:**
  * § 95 Satz 1: „Forschungsstipendiatinnen und Forschungsstipendiaten sind Studierende oder Absolventinnen und Absolventen eines Doktoratsstudiums (post docs), die an der Universität im Rahmen eines Stipendiums an einem Forschungsprojekt arbeiten.“
  * § 95 Satz 2: „Durch die Zuerkennung des Stipendiums wird kein Arbeitsverhältnis zur Universität begründet und ein bestehendes Arbeitsverhältnis nicht verändert.“
* **§ 96 UG:**
  * § 96 Abs 1 Satz 1: „Ärztinnen und Ärzte in Ausbildung (§§ 6a, 7 und 8 Ärztegesetz 1998) stehen für die Dauer ihrer Ausbildung in einem zeitlich befristeten Ausbildungsverhältnis zur Universität.“
  * § 96 Abs 1 Satz 2: „Ihre Aufgaben ergeben sich aus den ärzterechtlichen Ausbildungsvorschriften und die Erfüllung der Aufgaben erfolgt in engem Kontakt mit wissenschaftlicher Forschung und Lehre.“
  * § 96 Abs 1 Satz 3: „Die Ärztinnen und Ärzte in Ausbildung sind berechtigt, Aufgaben in Forschung und Lehre wahrzunehmen, soweit die Ausbildung dadurch nicht beeinträchtigt wird.“
  * § 96 Abs 2: „In Ausbildungsverhältnissen gemäß Abs. 1 verbrachte Zeiten sind für die höchstzulässige Anzahl von Befristungen und die höchstzulässige Gesamtdauer gemäß § 109 nicht zu berücksichtigen.“
* **§ 97 UG:**
  * § 97 Abs 1 Satz 1: „Die Universitätsprofessorinnen und Universitätsprofessoren sind für die Forschung oder die Entwicklung und Erschließung der Künste sowie für die Lehre in ihrem Fachgebiet verantwortlich und stehen in einem befristeten oder unbefristeten Arbeitsverhältnis zur Universität.“
  * § 97 Abs 1 Satz 2: „Sie sind Vollzeit- oder Teilzeitbeschäftigte.“
  * § 97 Abs 2: „Zu Universitätsprofessorinnen und Universitätsprofessoren können in- oder ausländische Wissenschafterinnen und Wissenschafter oder Künstlerinnen und Künstler mit einer entsprechend hohen wissenschaftlichen oder künstlerischen und beruflichen Qualifikation für das Fach bestellt werden, das der zu besetzenden Stelle entspricht.“
  * § 97 Abs 3: „Universitätsprofessorinnen und Universitätsprofessoren werden von der Rektorin oder vom Rektor nach Durchführung eines Berufungsverfahrens gemäß § 98 oder § 99 bestellt.“
* **§ 100 UG:**
  * § 100 Abs 1 Satz 1: „Die wissenschaftlichen und künstlerischen Mitarbeiterinnen und Mitarbeiter im Forschungs-, Kunst- und Lehrbetrieb müssen eine für die vorgesehene Verwendung in Betracht kommende angemessene Qualifikation aufweisen.“
  * § 100 Abs 1 Satz 2: „Sie haben in ihrem Fach an der Erfüllung der Aufgaben der Universität in der Forschung oder bei der Entwicklung und Erschließung der Künste und in der Lehre mitzuarbeiten.“
  * § 100 Abs 1 Satz 3: „Sie stehen in einem Arbeitsverhältnis zur Universität und sind Vollzeit- oder Teilzeitbeschäftigte.“
  * § 100 Abs 2: „Die Universität hat die berufliche Weiterbildung der Mitarbeiterinnen und Mitarbeiter gemäß Abs. 1 zu fördern.“
  * § 100 Abs 3: „Das wissenschaftliche und künstlerische Personal im Forschungs-, Kunst- und Lehrbetrieb besteht aus hauptberuflich und aus nebenberuflich tätigen Personen.“
  * § 100 Abs 4 Satz 1: „Nebenberuflich tätige Personen sind Personen, die“
  * § 100 Abs 4 Z 1: „ausschließlich in der Lehre tätig sind und“
  * § 100 Abs 4 Z 2: „nicht mehr als vier Semesterstunden lehren und“
  * § 100 Abs 4 Z 3: „nachweislich einer anderen vollen Sozialversicherungspflicht auf Grund von Einkünften im Ausmaß von mindestens 60 vH der Höchstbeitragsgrundlage gemäß § 108 des Allgemeinen Sozialversicherungsgesetzes – ASVG, BGBl. Nr. 189/1955, unterliegen.“
  * § 100 Abs 5: „Nebenberufliches Lehrpersonal steht in einem freien Dienstverhältnis zur Universität; es kann sich ohne vorherige Zustimmung der Universität von anderen geeigneten Personen vertreten lassen.“
  * § 100 Abs 6: „§ 98 ArbVG (personelles Informationsrecht) gilt auch für die Gruppe der nebenberuflich tätigen Personen, selbst wenn ein freies Dienstverhältnis oder eine selbständige Tätigkeit vorliegt.“
* **§ 101 UG:**
  * § 101 Abs 1 Satz 1: „Die Angehörigen des allgemeinen Universitätspersonals haben die zur Erfüllung ihrer Aufgaben erforderlichen fachlichen Qualifikationen aufzuweisen.“
  * § 101 Abs 1 Satz 2: „Sie stehen in einem Arbeitsverhältnis zur Universität und sind Vollzeit- oder Teilzeitbeschäftigte.“
  * § 101 Abs 2: „Die Universität hat die berufliche Weiterbildung der Mitarbeiterinnen und Mitarbeiter gemäß Abs. 1 zu fördern.“
  * § 101 Abs 3: „Für das Bibliothekspersonal aller Universitäten ist eine einheitliche Ausbildung aus dem Bereich Bibliotheks-, Informations- und Dokumentationswesen vorzusehen.“
* **§ 102 UG:**
  * § 102 Satz 1: „Privatdozentinnen und Privatdozenten sind Personen, denen auf Grund ihrer wissenschaftlichen oder künstlerischen Qualifikation von der Universität die Lehrbefugnis (venia docendi) für ein wissenschaftliches oder künstlerisches Fach verliehen wurde.“
  * § 102 Satz 2: „Sie stehen in dieser Funktion in keinem Arbeitsverhältnis zur Universität.“
* **§ 104 UG:**
  * § 104 Abs 1: „Emeritierte Universitätsprofessorinnen und Universitätsprofessoren sowie Universitätsprofessorinnen und Universitätsprofessoren im Ruhestand stehen in keinem aktiven Arbeitsverhältnis zum Bund oder zur Universität.“
  * § 104 Abs 2: „Sie haben das Recht, ihre Lehrbefugnis (venia docendi) an der Universität, an der sie vor ihrer Emeritierung oder vor ihrem Übertritt oder ihrer Versetzung in den Ruhestand in einem aktiven Arbeitsverhältnis tätig waren, weiter auszuüben und im Rahmen ihrer Lehrbefugnis Lehrveranstaltungen und Prüfungen abzuhalten.“
* **§ 105 UG:**
  * § 105 Satz 1: „Keine Universitätsangehörige und kein Universitätsangehöriger darf gegen ihr oder sein Gewissen zur Mitwirkung bei einzelnen wissenschaftlichen oder künstlerischen Arbeiten verhalten werden.“
  * § 105 Satz 2: „Aus einer Weigerung zur Mitwirkung darf ihr oder ihm kein Nachteil erwachsen.“
  * § 105 Satz 3: „Die oder der betroffene Universitätsangehörige hat jedoch ihre oder seine Vorgesetzte oder ihren oder seinen Vorgesetzten von ihrer oder seiner Weigerung schriftlich zu informieren.“
* **§ 106 UG:**
  * § 106 Abs 1 Satz 1: „Jede oder jeder Universitätsangehörige hat das Recht, eigene wissenschaftliche oder künstlerische Arbeiten selbstständig zu veröffentlichen.“
  * § 106 Abs 1 Satz 2: „Bei der Veröffentlichung der Ergebnisse der Forschung oder der Entwicklung und Erschließung der Künste sind Universitätsangehörige, die einen eigenen wissenschaftlichen oder künstlerischen Beitrag zu dieser Arbeit geleistet haben, als Mitautorinnen oder Mitautoren zu nennen.“
  * § 106 Abs 2: „Auf Diensterfindungen gemäß § 7 Abs. 3 Patentgesetz, BGBl. Nr. 259/1970, die an einer Universität im Rahmen eines öffentlich-rechtlichen oder privatrechtlichen Dienst- oder Ausbildungsverhältnisses zum Bund oder im Rahmen eines Arbeits- oder Ausbildungsverhältnisses zur Universität gemacht werden, ist das Patentgesetz mit der Maßgabe anzuwenden, dass die Universität als Dienstgeber gemäß § 7 Abs. 2 Patentgesetz gilt.“
  * § 106 Abs 3 Satz 1: „Jede Diensterfindung ist dem Rektorat unverzüglich zur Kenntnis zu bringen.“
  * § 106 Abs 3 Satz 2: „Will die Universität die Diensterfindung zur Gänze oder ein Benützungsrecht daran für sich in Anspruch nehmen, hat das Rektorat dies der Erfinderin oder dem Erfinder innerhalb von drei Monaten mitzuteilen.“
  * § 106 Abs 3 Satz 3: „Andernfalls steht dieses Recht der Erfinderin oder dem Erfinder zu.“
* **§ 108 UG:**
  * § 108 Abs 1: „Auf Arbeitsverhältnisse zur Universität ist, soweit gesetzlich nicht anderes bestimmt ist, das Angestelltengesetz, BGBl. Nr. 292/1921, anzuwenden.“
  * § 108 Abs 2 Satz 1: „Die Universitäten bilden gemeinsam den Dachverband der Universitäten, in den das Rektorat jeder Universität eine Vertreterin oder einen Vertreter zu entsenden hat.“
  * § 108 Abs 2 Satz 2: „Der Dachverband beschließt eine Geschäftsordnung und wählt mit Stimmenmehrheit eine Vorsitzende oder einen Vorsitzenden.“
  * § 108 Abs 3 Satz 1: „Der Dachverband ist für die ihm angehörenden Universitäten auf Arbeitgeberseite kollektivvertragsfähig im Sinne des ArbVG.“
  * § 108 Abs 3 Satz 2: „Ein vom Dachverband abgeschlossener Kollektivvertrag gilt für die Arbeitnehmerinnen und Arbeitnehmer der im Dachverband zusammengefassten Universitäten.“
  * § 108 Abs 4 Satz 1: „Der Kollektivvertragsfähigkeit des Dachverbandes kommt im Verhältnis zur Kollektivvertragsfähigkeit anderer Interessenvertretungen oder Berufsvereinigungen der Arbeitgeberinnen und Arbeitgeber Vorrang zu.“
* **§ 108a UG:**
  * § 108a Satz 1: „Arbeitnehmerinnen und Arbeitnehmer, die einer Einrichtung für Gerichtliche Medizin zugeordnet sind, haben im Rahmen ihrer Aufgaben an der Erstellung von Gutachten und Befunden im gerichtlichen Verfahren mitzuwirken.“
  * § 108a Satz 2: „Auftraggeberin für die Gutachten und Befunde ist die jeweils zuständige Ermittlungs- oder Justizbehörde.“
* **§ 115 UG:**
  * § 115 Satz 1: „Durch Kollektivvertrag ist jedenfalls für das wissenschaftliche und künstlerische Universitätspersonal eine Pensionskassenzusage oder die Zusage einer betrieblichen Kollektivversicherung im Sinne des Betriebspensionsgesetzes, BGBl. Nr. 282/1990, vorzusehen.“
  * § 115 Satz 2: „Auch für das allgemeine Universitätspersonal kann eine Pensionskassenzusage oder die Zusage einer betrieblichen Kollektivversicherung im Sinne des Betriebspensionsgesetzes vorgesehen werden.“
  * § 115 Satz 3: „An jeder Universität kann nur jeweils eines der genannten Systeme zur Anwendung kommen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Geltung:** § 96 und § 100 Abs 4 in der Fassung vom 31. Dezember 2026; § 96 rechnet ab 1. Oktober 2021 (§ 143 Abs 61). Ältere Fassungen sind nicht verglichen.

## Rechtsprechung

Abgefragt am 31. Dezember 2026. VwGH mit `UniversitätsG 2002 §94`, `§100`, `§105`, `§106`, `§108`, Justiz mit `UG 2002 §§ 94 bis 108a` und `§115`.

* VwGH 31. 8. 2015, 2013/11/0130 (Text zu Punkt 4.1 gelesen): Das freie Dienstverhältnis nach § 100 Abs 5 ist nicht zwingend; ein echtes ist zulässig.
* VwGH 23. 2. 2009, 2005/10/0217 (Rechtssatz): Zur Überleitung von Universitätsdozentinnen und -dozenten; nicht gerechnet.
* VwGH 27. 6. 2012, 2011/12/0172, und 30. 4. 2019, Ra 2018/12/0017 (Rechtssätze): Zum Dienstrecht (Weisung zu einem Plagiatseingeständnis, dienstlicher Charakter einer Veröffentlichung), nicht zu §§ 94 bis 108a selbst.
* OGH **RS0130468** (`ECLI:AT:OGH0002:2015:RS0130468`, Rechtssatz): »§ 115 UG bewirkt eine Erweiterung der durch § 3 BPG sehr beschränkten Möglichkeiten, eine betriebliche Pensionskasse durch Kollektivvertrag zu errichten.« Die Funktionen folgen dem Gesetzestext.

## Spannungen

Keine belegte Spannung.

## Befunde

* **Nebenberufliche Lehre hat drei Merkmale, die alle vorliegen müssen (`uni_nebenberuflich`).**

## Annahmen

* Höchstbeitragsgrundlage und Einkommen sind Eingaben für denselben Zeitraum.
* Die drei Monate des § 106 Abs 3 laufen ab der Meldung an das Rektorat (Lesart); am Wochenende beide Lesarten. Die Patentvergütung richtet sich nach dem Patentgesetz und ist nicht gerechnet.
* Die Liste der Angehörigen und die Personalgruppen sind Aufzählungen des Gesetzes; alles andere ist `offen`.

## Nicht modelliert

* @nicht-modelliert 20002128/p95/t1/satz1: Begriff des Forschungsstipendiats; die Rechtsfolge steht in Satz 2.
* @nicht-modelliert 20002128/p96/abs1/satz2: Aufgabenbeschreibung nach den ärzterechtlichen Vorschriften.
* @nicht-modelliert 20002128/p97: Aufgaben, Beschäftigungsausmaß und Qualifikation der Professur; Bestellung nach §§ 98, 99 (dort gerechnet).
* @nicht-modelliert 20002128/p100/abs1: Qualifikation und Aufgaben, unbestimmt.
* @nicht-modelliert 20002128/p100/abs2: Fortbildungsförderung ohne Anspruch.
* @nicht-modelliert 20002128/p100/abs3: Einteilung in haupt- und nebenberuflich; die Merkmale stehen in Abs 4.
* @nicht-modelliert 20002128/p100/abs6: Verweis auf das Informationsrecht nach § 98 ArbVG.
* @nicht-modelliert 20002128/p101: Qualifikation, Arbeitsverhältnis, Fortbildung, Bibliotheksausbildung ohne eigene Rechtsfolge.
* @nicht-modelliert 20002128/p102: Begriff der Privatdozentur: Lehrbefugnis ohne Arbeitsverhältnis; die Stelle sagt nur, was nicht entsteht.
* @nicht-modelliert 20002128/p104/abs1: Feststellung ohne aktives Arbeitsverhältnis; keine eigene Rechtsfolge.
* @nicht-modelliert 20002128/p106/abs2: Verweis auf das Patentgesetz mit der Universität als Dienstgeber; Vergütung nicht gerechnet.
* @nicht-modelliert 20002128/p106/abs3/satz1: Meldepflicht ohne Frist („unverzüglich“); der Tag der Meldung ist Eingabe.
* @nicht-modelliert 20002128/p108: Rechtsgrundlagen (Angestelltengesetz, Dachverband, Kollektivvertrag), Organisation.
* @nicht-modelliert 20002128/p108a: Mitwirkung an Gutachten in der Gerichtsmedizin, ohne Rechtsfolge für Private.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 94–97, 100–106, 115 UG: Angehörige, Personalgruppen, Nebenberuf, Gewissensfreiheit, Diensterfindung; OGH RS0130468 | `uni_angehoerige`, `uni_nebenberuflich`, `uni_gewissensfreiheit`, `uni_diensterfindung`, `uni_pensionszusage`

set_option autoImplicit false

namespace AustrianLawLean.UG.Angehoerige

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)

/-- Die Gruppen des § 94 Abs 1. -/
inductive Gruppe where
  | studierende
  | forschungsstipendiat
  | wissenschaftlichesPersonal
  | allgemeinesPersonal
  | privatdozent
  | emeritus
  | imRuhestand
  /-- Jemand anderer, etwa eine Besucherin. -/
  | andere
  deriving DecidableEq, Repr

/-- § 94 Abs 1: Zählt die Person zu den Angehörigen der Universität?
    * @key 20002128/p94/abs1/satz1
    * @key 20002128/p94/abs1/z1
    * @key 20002128/p94/abs1/z2
    * @key 20002128/p94/abs1/z4
    * @key 20002128/p94/abs1/z5
    * @key 20002128/p94/abs1/z6
    * @key 20002128/p94/abs1/z7
    * @key 20002128/p94/abs1/z8 -/
def angehoerig : Gruppe → Wertung
  | .andere => .offen
  | _ => .ja

/-- Tätigkeit beim Personal (§ 94 Abs 2 und 3). -/
inductive Taetigkeit where
  | universitaetsprofessur
  | dozentOderMitarbeiter
  | arztInFacharztausbildung
  | verwaltung
  | technik
  | bibliothek
  | krankenpflege
  | arztNurKrankenanstalt
  | andere
  deriving DecidableEq, Repr

/-- § 94 Abs 2: Gehört die Tätigkeit zum wissenschaftlichen und künstlerischen Personal?
    * @key 20002128/p94/abs2/satz1
    * @key 20002128/p94/abs2/z1
    * @key 20002128/p94/abs2/z2
    * @key 20002128/p94/abs2/z3 -/
def wissenschaftlichesPersonal : Taetigkeit → Wertung
  | .universitaetsprofessur | .dozentOderMitarbeiter | .arztInFacharztausbildung => .ja
  | _ => .offen

/-- § 94 Abs 3: Gehört die Tätigkeit zum allgemeinen Personal?
    * @key 20002128/p94/abs3/satz1
    * @key 20002128/p94/abs3/z1
    * @key 20002128/p94/abs3/z2
    * @key 20002128/p94/abs3/z3
    * @key 20002128/p94/abs3/z4
    * @key 20002128/p94/abs3/z5 -/
def allgemeinesPersonal : Taetigkeit → Wertung
  | .verwaltung | .technik | .bibliothek | .krankenpflege | .arztNurKrankenanstalt => .ja
  | _ => .offen

/-- § 95 Satz 2: Begründet die Zuerkennung eines Stipendiums ein Arbeitsverhältnis zur Universität? `ausStipendium`: Es geht
    um ein Arbeitsverhältnis allein auf Grund des Stipendiums.
    * @key 20002128/p95/t1/satz2 -/
def arbeitsverhaeltnisAusStipendium (ausStipendium : Bool) : Wertung := if ausStipendium then .nein else .offen

/-- § 96 Abs 1 Satz 3: Ärztinnen und Ärzte in Ausbildung sind berechtigt, Aufgaben in Forschung und Lehre wahrzunehmen,
    „soweit die Ausbildung dadurch nicht beeinträchtigt wird“. `inAusbildung`: Die Person ist Ärztin oder Arzt in
    Ausbildung (sonst sagt der Satz nichts, `offen`). Ergebnis: ob diese Berechtigung besteht. Ob die
    Tätigkeit aus anderem Grund erlaubt oder geschuldet ist, sagt ein `nein` nicht.
    * @key 20002128/p96/abs1/satz3 -/
def aerzteForschungsberechtigung (inAusbildung : Bool) (ausbildungBeeintraechtigt : Wertung) : Wertung :=
  if inAusbildung then ausbildungBeeintraechtigt.nicht else .offen

/-- § 100 Abs 4: Ist die Person nebenberuflich tätig? Alle drei Merkmale: nur Lehre, höchstens vier Semesterstunden
    (in Zehnteln), nachweislich andere volle Sozialversicherungspflicht aus Einkünften von mindestens 60 vH der
    Höchstbeitragsgrundlage (§ 108 ASVG). Einkommen und Grundlage in Cent für denselben Zeitraum.
    * @key 20002128/p100/abs4/satz1
    * @key 20002128/p100/abs4/z1
    * @key 20002128/p100/abs4/z2
    * @key 20002128/p100/abs4/z3 -/
def nebenberuflich (nurLehre : Bool) (semesterstundenZehntel : Nat) (vollVersichert : Bool) (einkommenCent hbglCent : Nat) : Wertung :=
  if hbglCent == 0 then .offen
  else ofBool (nurLehre && decide (semesterstundenZehntel ≤ 40) && vollVersichert && decide (6 * hbglCent ≤ 10 * einkommenCent))

/-- § 100 Abs 5: Nebenberufliches Lehrpersonal darf sich ohne vorherige Zustimmung durch geeignete Personen vertreten
    lassen. Das Gesetz sagt, es stehe in einem freien Dienstverhältnis; nach VwGH 2013/11/0130 ist auch ein echtes
    zulässig. Deshalb ist die Vertragsart Eingabe: beim echten Dienstverhältnis `offen`.
    * @key 20002128/p100/abs5 -/
def vertretungZulaessig (nebenberuflich freierDienstvertrag vertretungGeeignet : Wertung) : Wertung :=
  if nebenberuflich == .ja && freierDienstvertrag == .ja && vertretungGeeignet == .ja then .ja else .offen

/-- § 104 Abs 2: Emeritierte und pensionierte Professorinnen und Professoren dürfen ihre Lehrbefugnis an der Universität
    weiter ausüben, an der sie zuletzt aktiv waren.
    * @key 20002128/p104/abs2 -/
def emeritiertDarfLehren (emeritiertOderImRuhestand fruehereUniversitaet : Bool) : Wertung :=
  if emeritiertOderImRuhestand && fruehereUniversitaet then .ja else .offen

/-- § 105: Wer die Mitwirkung an einer bestimmten Arbeit aus Gewissensgründen verweigert, darf nicht dazu verhalten werden
    und hat keinen Nachteil zu erleiden. `gewissen`: Sie verstieße gegen das Gewissen.
    * @key 20002128/p105/t1/satz1
    * @key 20002128/p105/t1/satz2 -/
def weigerungGeschuetzt (gewissen : Wertung) : Wertung := if gewissen == .ja then .ja else .offen

/-- § 105 Satz 3: Die Weigerung ist der oder dem Vorgesetzten schriftlich mitzuteilen.
    * @key 20002128/p105/t1/satz3 -/
def informationErfuellt (anVorgesetzten schriftlich : Bool) : Bool := anVorgesetzten && schriftlich

/-- § 106 Abs 1: Eigene Arbeiten dürfen selbstständig veröffentlicht werden.
    * @key 20002128/p106/abs1/satz1 -/
def selbstVeroeffentlichen (eigeneArbeit angehoerig : Bool) : Wertung := if eigeneArbeit && angehoerig then .ja else .offen

/-- § 106 Abs 1 Satz 2: Wer einen eigenen wissenschaftlichen oder künstlerischen Beitrag geleistet hat, ist als
    Mitautorin oder Mitautor zu nennen.
    * @key 20002128/p106/abs1/satz2 -/
def alsMitautorNennen (angehoerig : Bool) (eigenerBeitrag : Wertung) : Wertung :=
  if angehoerig && eigenerBeitrag == .ja then .ja else .offen

/-- Wem das Recht an einer Diensterfindung zusteht. -/
inductive Erfindungsrecht where
  /-- Die Universität hat die ganze Diensterfindung in Anspruch genommen. -/
  | universitaet
  /-- Die Universität hat nur ein Benützungsrecht; das Recht an der Erfindung bleibt bei der erfindenden Person. -/
  | benuetzungsrechtUniversitaet
  | erfinder
  /-- Die Frist läuft, das Ergebnis steht noch nicht fest. -/
  | offen
  deriving DecidableEq, Repr

/-- Was die Universität in Anspruch nimmt (§ 106 Abs 3 Satz 2). -/
inductive Umfang where
  | ganz
  | benuetzungsrecht
  deriving DecidableEq, Repr

/-- § 106 Abs 3 Satz 2 und 3: Will die Universität die Erfindung oder ein Benützungsrecht, muss das Rektorat das binnen
    drei Monaten ab der Meldung mitteilen, sonst steht das Recht der erfindenden Person zu. `meldung`: Tag der Mitteilung
    an das Rektorat (Lesart: Fristbeginn), `inanspruchnahme`: Tag der Mitteilung der Universität und was sie nimmt, `heute`. Ohne Mitteilung bis zum Fristende
    steht das Recht der erfindenden Person zu.
    * @key 20002128/p106/abs3/satz2
    * @key 20002128/p106/abs3/satz3 -/
def rechtAnDiensterfindung (meldung : Datum) (inanspruchnahme : Option (Datum × Umfang)) (heute : Datum) : Erfindungsrecht :=
  let ende := meldung.plusMonate 3
  match inanspruchnahme with
  | some (i, u) =>
    match rechtzeitigMitOderOhneVerschiebung ende i with
    | .ja => (match u with | .ganz => .universitaet | .benuetzungsrecht => .benuetzungsrechtUniversitaet)
    | .nein => .erfinder
    | .offen => .offen
  | none =>
    if rechtzeitigMitOderOhneVerschiebung ende heute == .nein then .erfinder else .offen

/-- § 115 Satz 1 und 2: Muss der Kollektivvertrag eine Pensionskassen- oder Kollektivversicherungszusage vorsehen? Für das
    wissenschaftliche Personal ja, für das allgemeine kann er.
    * @key 20002128/p115/t1/satz1
    * @key 20002128/p115/t1/satz2 -/
def pensionszusagePflicht (wissenschaftlich : Bool) : Wertung := if wissenschaftlich then .ja else .offen

/-- § 115 Satz 3: Je Universität nur eines der beiden Systeme.
    * @key 20002128/p115/t1/satz3 -/
def systemeZulaessig (pensionskasse kollektivversicherung : Bool) : Bool := !(pensionskasse && kollektivversicherung)

/-- § 143 Abs 61: § 96 in der heutigen Fassung seit 1. Oktober 2021. -/
def aerzteAb : Datum := ⟨2021, 10, 1⟩

/-- § 96 Abs 1 Satz 1: Ärztinnen und Ärzte in Ausbildung stehen für die Dauer der Ausbildung in einem befristeten
    Ausbildungsverhältnis. Gibt an, ob ein Verhältnis am Tag noch laufen darf.
    * @key 20002128/p96/abs1/satz1 -/
def ausbildungsverhaeltnisLaeuft (ausbildungsende tag : Datum) : Wertung :=
  if !aerzteAb.le tag then .offen else if ausbildungsende.lt tag then .nein else .offen

/-- **Angehörige** nach § 94 Abs 1. -/
theorem uni_angehoerige :
    [Gruppe.studierende, .forschungsstipendiat, .wissenschaftlichesPersonal, .allgemeinesPersonal, .privatdozent, .emeritus, .imRuhestand].all
      (fun g => angehoerig g == .ja) = true ∧ angehoerig .andere = .offen := by decide

/-- **Personalgruppen.** -/
theorem uni_personalgruppen :
    wissenschaftlichesPersonal .universitaetsprofessur = .ja ∧ wissenschaftlichesPersonal .arztInFacharztausbildung = .ja ∧
    wissenschaftlichesPersonal .verwaltung = .offen ∧ allgemeinesPersonal .bibliothek = .ja ∧ allgemeinesPersonal .arztNurKrankenanstalt = .ja ∧
    allgemeinesPersonal .universitaetsprofessur = .offen ∧ allgemeinesPersonal .andere = .offen ∧ wissenschaftlichesPersonal .andere = .offen := by decide

/-- **Stipendium, Ausbildung, Nebenberuf.** -/
theorem uni_nebenberuflich :
    arbeitsverhaeltnisAusStipendium true = .nein ∧ arbeitsverhaeltnisAusStipendium false = .offen ∧
    aerzteForschungsberechtigung true .nein = .ja ∧ aerzteForschungsberechtigung true .ja = .nein ∧
    aerzteForschungsberechtigung true .offen = .offen ∧ aerzteForschungsberechtigung false .nein = .offen ∧
    nebenberuflich true 40 true 600 1000 = .ja ∧ nebenberuflich true 41 true 600 1000 = .nein ∧
    nebenberuflich true 40 true 599 1000 = .nein ∧ nebenberuflich true 40 false 600 1000 = .nein ∧
    nebenberuflich false 40 true 600 1000 = .nein ∧ nebenberuflich true 40 true 600 0 = .offen ∧
    vertretungZulaessig .ja .ja .ja = .ja ∧ vertretungZulaessig .nein .ja .ja = .offen ∧ vertretungZulaessig .ja .nein .ja = .offen ∧
    vertretungZulaessig .ja .offen .ja = .offen ∧ vertretungZulaessig .ja .ja .nein = .offen := by decide

/-- **Gewissen und Veröffentlichen.** -/
theorem uni_gewissensfreiheit :
    emeritiertDarfLehren true true = .ja ∧ emeritiertDarfLehren true false = .offen ∧ emeritiertDarfLehren false true = .offen ∧
    weigerungGeschuetzt .ja = .ja ∧ weigerungGeschuetzt .nein = .offen ∧ weigerungGeschuetzt .offen = .offen ∧
    informationErfuellt true true = true ∧ informationErfuellt true false = false ∧ informationErfuellt false true = false ∧
    selbstVeroeffentlichen true true = .ja ∧ selbstVeroeffentlichen false true = .offen ∧ selbstVeroeffentlichen true false = .offen ∧
    alsMitautorNennen true .ja = .ja ∧ alsMitautorNennen true .nein = .offen ∧ alsMitautorNennen false .ja = .offen := by decide

/-- **Diensterfindung:** drei Monate für die Universität. -/
theorem uni_diensterfindung :
    rechtAnDiensterfindung ⟨2027, 3, 1⟩ (some (⟨2027, 6, 1⟩, .ganz)) ⟨2027, 7, 1⟩ = .universitaet ∧
    rechtAnDiensterfindung ⟨2027, 3, 1⟩ (some (⟨2027, 6, 1⟩, .benuetzungsrecht)) ⟨2027, 7, 1⟩ = .benuetzungsrechtUniversitaet ∧
    rechtAnDiensterfindung ⟨2027, 3, 1⟩ (some (⟨2027, 6, 2⟩, .ganz)) ⟨2027, 7, 1⟩ = .erfinder ∧
    rechtAnDiensterfindung ⟨2027, 3, 1⟩ (some (⟨2027, 6, 2⟩, .benuetzungsrecht)) ⟨2027, 7, 1⟩ = .erfinder ∧
    rechtAnDiensterfindung ⟨2027, 3, 1⟩ none ⟨2027, 6, 1⟩ = .offen ∧
    rechtAnDiensterfindung ⟨2027, 3, 1⟩ none ⟨2027, 6, 2⟩ = .erfinder ∧
    rechtAnDiensterfindung ⟨2027, 2, 6⟩ (some (⟨2027, 5, 7⟩, .ganz)) ⟨2027, 6, 1⟩ = .offen := by decide +kernel

/-- **Pensionszusage und Ausbildungsverhältnis.** -/
theorem uni_pensionszusage :
    pensionszusagePflicht true = .ja ∧ pensionszusagePflicht false = .offen ∧
    systemeZulaessig true false = true ∧ systemeZulaessig false true = true ∧ systemeZulaessig true true = false ∧
    ausbildungsverhaeltnisLaeuft ⟨2027, 3, 1⟩ ⟨2027, 3, 2⟩ = .nein ∧ ausbildungsverhaeltnisLaeuft ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ = .offen ∧
    ausbildungsverhaeltnisLaeuft ⟨2021, 9, 1⟩ ⟨2021, 9, 30⟩ = .offen := by decide

/-- **Stichtag** 1. Oktober 2021 für § 96. -/
theorem uni_aerzte_stichtag : ausbildungsverhaeltnisLaeuft ⟨2021, 9, 1⟩ ⟨2021, 10, 1⟩ = .nein := by decide

end AustrianLawLean.UG.Angehoerige

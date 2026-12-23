import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.ZPO.Prozessfaehigkeit
import AustrianLawLean.AussStrG.Geltung

/-!
# Sicherung, Freigabe, Ausfolgung und letztwillige Urkunden (§§ 147 bis 152 AußStrG)

Wann die Verlassenschaft gesichert wird, was zum Begräbnis und an Dritte freigegeben werden kann, die Ausfolgung beweglichen Vermögens und der Umgang mit Testamenten.

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, AußStrG (Gesetzesnummer `20003047`): § 147 (`NOR40173149`), § 148 (`NOR40046776`), § 149 (`NOR40046777`), § 150 (`NOR40173150`), § 151 (`NOR40173151`), § 152 (`NOR40173152`). Gilt ab: § 147 Abs 4 und § 150 für Todesfälle ab 17. August 2015; §§ 151 und 152 für Handlungen ab 1. Jänner 2017; §§ 147 Abs 1 bis 3, 148 und 149 seit 2005.

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, Notariatsordnung (Gesetzesnummer `10001677`): § 111 (`NOR40279845`). Die Vorbehaltsnorm des § 152 Abs 3 AußStrG, siehe Befunde.

Vorfassungen, mit denen verglichen wurde: § 147 (`NOR40046775`), § 150 (`NOR40046778`), § 151 (`NOR40046779`), § 152 (`NOR40046780`).

Zitate:
* **§ 147 AußStrG:**
  * § 147 Abs 1: „Besteht die Gefahr, dass Vermögensbestandteile der Verlassenschaftsabhandlung entzogen werden, oder sind die vermutlichen Erben, nahen Angehörigen oder Mitbewohner zur Verwahrung nicht fähig oder doch nicht bereit, so hat der Gerichtskommissär die Verlassenschaft auf geeignete Weise zu sichern.“
  * § 147 Abs 2 Satz 1: „Als Sicherungsmaßnahme kommt neben dem Versperren insbesondere die Versiegelung der Verlassenschaft oder ihre Verwahrung beim Gerichtskommissär oder einem Verwahrer in Betracht.“
  * § 147 Abs 2 Satz 2: „Die Kosten der Sicherung hat die Verlassenschaft zu tragen.“
  * § 147 Abs 3: „Dritte Personen, insbesondere Angehörige und Mitbewohner des Verstorbenen, haben, auch wenn sie die Verlassenschaft verwahren, jede Verfügung über sie zu unterlassen.“
  * § 147 Abs 4: „Ist im Sinn des Art. 3 Abs. 2 EuErbVO ein ausländisches Gericht zuständig, so sind zur Sicherung von Verlassenschaftsvermögen, das sich in Österreich befindet, die Abs. 1 und 2 sowie § 146 Abs. 1 entsprechend anzuwenden.“
* **§ 148 AußStrG:**
  * § 148 Abs 1: „Der Gerichtskommissär kann - ungeachtet allfälliger Maßnahmen zur Sicherung der Verlassenschaft - die zur Berichtigung der Kosten eines einfachen Begräbnisses erforderlichen Beträge ausfolgen oder freigeben.“
  * § 148 Abs 2: „Ist unbestritten oder durch unbedenkliche Urkunden erwiesen, dass einem Dritten an Gegenständen, die anscheinend zur Verlassenschaft zählen, ein Recht zusteht, so kann er dieses auch während des Verlassenschaftsverfahrens ausüben.“
* **§ 149 AußStrG:**
  * § 149: „Sofern die Rechtsgrundlagen eines Vertrages zwischen einem Kreditinstitut und dem Verstorbenen vorsehen, dass nach dessen Tod hinsichtlich bestimmter Verfügungen, insbesondere Kontoauszahlungen oder Zutritt zu einem Schrankfach, eine Sperre eintritt, kann der Gerichtskommissär die Freigabe (§ 148) erklären; diese Erklärung bedarf keiner Genehmigung des Gerichtes.“
* **§ 150 AußStrG:**
  * § 150: „Im Fall des Art. 10 Abs. 2 EuErbVO hat das Gericht das im Inland gelegene bewegliche Vermögen auf Antrag einer Person, die auf Grund einer Erklärung der Heimatbehörde des Verstorbenen oder der Behörde des Staates, in dem der Verstorbene seinen letzten gewöhnlichen Aufenthalt hatte, zur Übernahme berechtigt ist, mit Beschluss auszufolgen, wenn eine Abhandlung unterbleibt.“
* **§ 151 AußStrG:**
  * § 151: „Wer vom Tod einer Person erfährt, deren Urkunden über letztwillige Anordnungen (Testamente, sonstige letztwillige Verfügungen) und deren Widerruf, Vermächtnis-, Erb- und Pflichtteilsverträge, Erb- und Pflichtteilsverzichtsverträge und deren Aufhebung sowie Aufzeichnungen über eine mündliche Erklärung des letzten Willens sich bei ihm befinden, ist verpflichtet, diese Urkunden unverzüglich dem Gerichtskommissär zu übermitteln, selbst wenn das Geschäft seiner Ansicht nach unwirksam, gegenstandslos oder widerrufen sein sollte.“
* **§ 152 AußStrG:**
  * § 152 Abs 1: „Der Gerichtskommissär hat Urkunden über letztwillige Anordnungen (Testamente, sonstige letztwillige Verfügungen) und deren Widerruf, Vermächtnis-, Erb- und Pflichtteilsverträge, Erb- und Pflichtteilsverzichtsverträge und deren Aufhebung oder sonstige Erklärungen auf den Todesfall zu übernehmen und in einem Übernahmeprotokoll alle für die Beurteilung der Echtheit und Gültigkeit allenfalls bedeutenden Umstände, wie etwa, ob das Schriftstück verschlossen war und ob ihm äußere Mängel anhafteten, anzuführen.“
  * § 152 Abs 2 Satz 1: „Eine beglaubigte Abschrift der Urkunde ist zum Verlassenschaftsakt zu nehmen.“
  * § 152 Abs 2 Satz 2: „Der Tag der Aufnahme in den Akt ist auf der Abschrift zu vermerken.“
  * § 152 Abs 2 Satz 3: „Den Parteien und jenen, die nach der Aktenlage auf Grund des Gesetzes zur Erbfolge berufen wären, sind unbeglaubigte Abschriften zuzustellen.“
  * § 152 Abs 3: „Die Urschrift ist bei Gericht zu verwahren, soweit sich aus § 111 Abs. 2 NO nichts anderes ergibt.“
  * § 152 Abs 4: „Wird das Vorliegen einer mündlichen Erklärung des letzten Willens behauptet, so hat der Gerichtskommissär die Zeugen über den Inhalt der Erklärung und über die Umstände, von denen ihre Gültigkeit abhängt, zu befragen und dies im Übernahmeprotokoll anzuführen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 23. Dezember 2026, Justiz (Rechtssätze, alle Treffer): § 147 (5), § 148 (2), § 149 (9), § 150 (3), § 151 (0), § 152 (6). VwGH und VfGH nicht abgefragt.

* § 147, OGH **RS0130664** (`ECLI:AT:OGH0002:2016:RS0130664`, 2Nc27/15s; 2016-03-17): »Seit Inkrafttreten der Verordnung (EU) Nr 650/2012 (EuErbVO) ist die Übermittlung einer Todesfallmitteilung, aus der sich ein Wohnort des Verstorbenen in einem anderen Mitgliedstaat ergibt, kein Anlass für ein Tätigwerden der österreichischen Gerichte. Solche Mitteilungen sind von jedem Gericht, bei dem sie ‑ allenfalls auch nach einer unzutreffenden Weiterleitung durch ein anderes Gericht ‑ einlangen, abzulegen, ohne dass ein Verfahren einzuleiten wäre. Eine Zuständigkeit für Sicherungsmaßnahmen iSv § 147 Abs 4 AußStrG besteht nach Art 19 EuErbVO nur bei einem darauf gerichteten Antrag.« Einordnung: als Voraussetzung in `sicherungBeiAuslaendischerZustaendigkeit` (Antrag).
* § 147, OGH **RS0133146** (`ECLI:AT:OGH0002:2020:RS0133146`, 2Ob53/19m; 2020-04-30): »Sicherungsmaßnahmen nach § 147 Abs 2 AußStrG (hier: Versiegelung) können auch der Durchführung einer bewilligten Nachlassabsonderung dienen. Sie bewirken den Schutz des Absonderungsgläubigers. Diesem kommt daher Antrags‑ und Rechtsmittelbefugnis zu.« Einordnung: Antrags- und Rechtsmittelbefugnis des Absonderungsgläubigers; nicht modelliert.
* § 147, OGH **RS0133147** (`ECLI:AT:OGH0002:2020:RS0133147`, 2Ob53/19m; 2020-04-30): »Beschlüsse, mit denen im Zusammenhang mit einer Nachlassabsonderung die Versiegelung als Sicherungsmaßnahme nach § 147 Abs 2 AußStrG angeordnet oder wieder aufgehoben wird, haben nicht bloß verfahrensleitenden Charakter.« Einordnung: Anfechtbarkeit des Versiegelungsbeschlusses; nicht modelliert.
* § 148, OGH **RS0129694** (`ECLI:AT:OGH0002:2014:RS0129694`, 8Ob55/14t; 2014-08-25): »Die Freigabe von Verlassenschaftsaktiven nach § 148 Abs 1 AußStrG ist nicht der Regelfall, sondern als ultima ratio in jenen Fällen vorgesehen, in denen niemand bereit ist, die Kosten der Bestattung aus eigenen Mitteln zu tragen oder vorzustrecken. Ein subjektiver Rechtsanspruch jener Personen, die das Begräbnis in Auftrag gegeben haben, auf Freigabe der Kosten durch den Gerichtskommissär besteht nicht.« Einordnung: in `freigabeInBetracht`.
* § 150, OGH **RS0133877** (`ECLI:AT:OGH0002:2021:RS0133877`, 2Ob150/21d; 2Ob39/26p; 2026-03-26): »Das Ausfolgungsverfahren nach § 150 AußStrG ist unionsrechtlich unbedenklich. Es ist nicht durchzuführen, wenn ein Erbansprecher unter Bescheinigung seiner Erbenstellung die Einleitung der Abhandlung – die gegebenenfalls nach Maßgabe von § 181a AußStrG zu erfolgen hat – beantragt. Die Ausfolgung an einen Treuhänder oder Verwalter des Nachlasses setzt die ausdrückliche Erklärung der ausländischen Behörde voraus, dass dieser zur Übernahme des Nachlasses berechtigt ist.« Einordnung: in `ausfolgung150` (Antrag auf Abhandlung schließt aus); der Treuhänder nicht.
* § 150, OGH **RS0131054** (`ECLI:AT:OGH0002:2016:RS0131054`, 2Ob162/15k (2Ob170/16p); 2016-10-27): »Der auf die Anerkennung eines ausländischen Aktes über das Erbrecht beschränkte Zweck des Ausfolgungsverfahrens schließt es aus, im Rahmen dieses Verfahrens auch nur vorfrageweise über die Zugehörigkeit bestimmter Sachen oder Rechte zur Verlassenschaft zu entscheiden. Vielmehr ist der Ausfolgungsbeschluss bei einem aktenkundigen Streit über diese Frage so zu fassen, dass er ihn nicht präjudiziert.« Einordnung: Grenzen des Ausfolgungsverfahrens; nicht modelliert.
* § 150, OGH **RS0130042** (`ECLI:AT:OGH0002:2015:RS0130042`, 3Ob240/14m; 2015-03-18): »Ein Abhandlungsverfahren über in Österreich gelegenes unbewegliches Vermögen und ein Ausfolgungsverfahren über bewegliches Vermögen sind nebeneinander und jeweils selbständig zu führen.« Einordnung: Abhandlung und Ausfolgung nebeneinander; nicht modelliert.
* § 152, OGH **RS0128313** (`ECLI:AT:OGH0002:2012:RS0128313`, 10Ob16/12v; 2Ob168/20z; 2Ob80/24i; 2024-05-28): »Gemäß § 152 Abs 3 AußStrG iVm § 168 Abs 1 Geo sind Urschriften von letztwilligen Verfügungen bei Gericht „zu verwahren“, was bedeutet, dass diese wichtigen Urkunden gemäß § 173 Z 7 Geo ausdrücklich „dauernd aufzubewahren“, also nicht wieder auszufolgen sind. Es könnte also auch verfahrensbeteiligten Personen nur eine Abschrift oder Kopie, nicht aber die Originalurkunde eines Testaments vom Abhandlungsgericht ausgefolgt werden, weshalb ein darauf gerichteter Antrag abzuweisen ist.« Einordnung: Urschrift wird nicht ausgefolgt; im Text zu `urschriftVerwahren`.
* § 152, OGH **RS0134510** (`ECLI:AT:OGH0002:2023:RS0134510`, 1Ob102/23s; 2023-09-20): »Die Verpflichtung zur Übermittlung der unbeglaubigten Abschrift einer aktenkundigen letztwilligen Anordnung an die gesetzlichen Erben (§ 152 Abs 2 AußStrG) und die Verpflichtung, die nach der Aktenlage als Erben in Betracht kommenden Personen zur Abgabe einer Erbantrittserklärung aufzufordern (§ 157 AußStrG), dienen der Wahrung des rechtlichen Gehörs möglicher Erben im Verlassenschaftsverfahren und damit der Verhinderung einer materiell falschen Einantwortung. Schäden aufgrund einer solchen Einantwortung stehen daher im Rechtswidrigkeitszusammenhang mit der Verletzung dieser Pflichten.« Einordnung: Zweck der Zustellung; nicht modelliert.
* § 152, OGH **RS0126541** (`ECLI:AT:OGH0002:2010:RS0126541`, 1Ob159/10d; 2015-12-16): »Die 3‑jährige Verjährungsfrist zur Geltendmachung des gesetzlichen Pflichtteilanspruchs beginnt seit dem Inkrafttreten des Außerstreitgesetzes 2005 mit der Errichtung des Übernahmeprotokolls (§ 152 AußStrG 2005).« Einordnung: Verjährung des Pflichtteils ab Übernahmeprotokoll; nicht modelliert.

Nicht übernommen: RS0008136 und RS0008137 (frühere Fassung des § 147, Versteigerung), RS0102921 (Hinweis auf eine Neufassung), die neun Treffer zu § 149 (alle zum Pflichtteilsausweis und zur Einantwortung nach § 149 AußStrG 1854), RS0007686, RS0034302 und RS0034460 (Verständigung und Verjährung).

## Spannungen

* § 151 nennt „Aufzeichnungen über eine mündliche Erklärung des letzten Willens“, § 152 Abs 1 statt dessen „sonstige Erklärungen auf den Todesfall“. Die Listen werden nicht angeglichen.

## Befunde

* § 151 macht die Meinung über die Wirksamkeit für die Pflicht unerheblich; sie ist daher keine Eingabe.
* § 152 Abs 3 verweist auf § 111 Abs 2 NO. Dort stand bis 31. Dezember 2005 (`NOR40046866`), dass die Urschriften nach der Entsiegelung dem Notar zurückzustellen sind; vom 1. Jänner 2006 (BGBl I 164/2005) bis 31. Juli 2026 (`NOR40072210`, `NOR40072211`) stand dort eine Ausnahme von der Pflicht zur Übermittlung nach Abs 1, nichts zur Verwahrung; seit 1. August 2026 ist der Absatz aufgehoben (BGBl I 62/2026, `NOR40279845`). § 111 Abs 1 NO verpflichtet den Notar weiter zur Übermittlung, Abs 3 bestimmt, dass nur verwahrte Urkunden dem Notar nicht zurückzustellen sind. Die Funktion rechnet für die heutige Rechtslage.

## Annahmen

* § 205 AußStrG (`AussStrG.Geltung.anwendbar205`) prüfen die Funktionen dieses Moduls nicht; die Datumsgrenzen setzen voraus, dass er erfüllt ist.
* Ob jemand die Kosten eines einfachen Begräbnisses trägt, ob Urkunden unbedenklich sind und ob eine Gefahr der Entziehung besteht, sind Wertungen.
* Die Berechtigung zur Ausfolgung nach der ausländischen Erklärung ist Eingabe.

## Nicht modelliert

* @nicht-modelliert 20003047/p147/abs2/satz1: beispielhafte Aufzählung der Sicherungsmaßnahmen („insbesondere“), ohne Rechtsfolge.
* @nicht-modelliert 20003047/p147/abs2/satz2: Die Verlassenschaft trägt die Kosten jeder Sicherung; keine Voraussetzung, die zu prüfen wäre.
* **§ 149** nur die Freigabe des Gerichtskommissärs; der Vertrag mit dem Kreditinstitut ist Eingabe.
* **§ 584 ABGB** (Nottestament) steht in `ABGB.TestamentForm`, hier nur die Befragung der Zeugen.
* Die frühere Fassung des § 150 (vor dem 17. August 2015): ohne Ergebnis.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 147 bis 152 AußStrG, OGH RS0130664, RS0129694, RS0133877 (Sicherung, Freigabe, Testamente) | `ausstr_sicherung_je_anlass`, `ausstr_ausfolgung`

namespace AustrianLawLean.AussStrG.Nachlasssicherung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## Sicherung (§ 147) -/

/-- **§ 147 Abs 1:** Hat der Gerichtskommissär die Verlassenschaft zu sichern? Zwei Anlässe, jeder genügt: die Gefahr, dass Vermögensbestandteile der Abhandlung entzogen werden, oder dass die
    vermutlichen Erben, nahen Angehörigen oder Mitbewohner zur Verwahrung nicht fähig oder nicht bereit sind. Fehlen beide, ordnet Abs 1 nichts an.
    * @key 20003047/p147/abs1 -/
def sicherung147 (gefahrDerEntziehung niemandFaehigUndBereit : Wertung) : Ausgang :=
  match Wertung.oder gefahrDerEntziehung niemandFaehigUndBereit with
  | .ja => .besteht
  | .nein => .nichtGeregelt
  | .offen => .offen

/-- **§ 147 Abs 3:** Verbot von Verfügungen: Dritte, insbesondere Angehörige und Mitbewohner, haben jede Verfügung über die Verlassenschaft zu unterlassen, auch wenn sie sie verwahren.
    Für die Erben selbst sagt Abs 3 nichts.
    * @key 20003047/p147/abs3 -/
def verfuegungZuUnterlassen (dritterTeil : Bool) : Ausgang :=
  if dritterTeil then .besteht else .nichtGeregelt

/-- **§ 147 Abs 4:** Ist nach Art. 3 Abs. 2 EuErbVO ein ausländisches Gericht zuständig, sind Abs 1 und 2 und § 146 Abs 1 auf Vermögen in Österreich entsprechend anzuwenden. Nach
    OGH RS0130664 besteht die Zuständigkeit dafür nur auf einen Antrag (Art. 19 EuErbVO). Todesfälle ab dem 17. August 2015 (§ 207k Abs 3).
    * @key 20003047/p147/abs4 -/
def sicherungBeiAuslaendischerZustaendigkeit (todestag : Datum) (auslaendischesGerichtZustaendig vermoegenInOesterreich antrag : Bool)
    (gefahrDerEntziehung niemandFaehigUndBereit : Wertung) : Option Ausgang :=
  Geltung.nurGeltend 147 4 todestag
    (if !auslaendischesGerichtZustaendig || !vermoegenInOesterreich then .nichtGeregelt
     else if !antrag then .ausgeschlossen
     else sicherung147 gefahrDerEntziehung niemandFaehigUndBereit)

/-! ## Freigabe (§§ 148, 149) -/

/-- **§ 148 Abs 1:** Höchstbetrag der Freigabe für das einfache Begräbnis: nur die erforderlichen Kosten eines **einfachen** Begräbnisses (Cent).
    Der Gerichtskommissär „kann“, ein Anspruch besteht nicht.
    * @key 20003047/p148/abs1 -/
def freigabeHoechstens (kostenEinfachesBegraebnisCent verlangtCent : Nat) : Nat := min verlangtCent kostenEinfachesBegraebnisCent

/-- **§ 148 Abs 1 nach OGH RS0129694:** Kommt die Freigabe in Betracht? Sie ist das letzte Mittel: nur wenn niemand bereit ist, die Kosten der Bestattung aus eigenen Mitteln zu tragen oder
    vorzustrecken. Trägt jemand, ist sie nach der Rechtsprechung nicht vorgesehen; sonst bleibt sie beim „kann“ offen. Ein Recht auf Freigabe entsteht nie.
    * @key 20003047/p148/abs1 -/
def freigabeInBetracht (jemandTraegtOderStrecktVor : Wertung) : Wertung :=
  match jemandTraegtOderStrecktVor with
  | .ja => .nein
  | .nein => .ja
  | .offen => .offen

/-- **§ 148 Abs 2:** Darf ein Dritter sein Recht an einem anscheinend zur Verlassenschaft gehörenden Gegenstand während des Verfahrens ausüben? Wenn das Recht unbestritten oder durch unbedenkliche Urkunden
    erwiesen ist. Sonst sagt Abs 2 nichts.
    * @key 20003047/p148/abs2 -/
def rechtDrittenAusuebbar (unbestritten : Bool) (durchUnbedenklicheUrkunden : Wertung) : Ausgang :=
  if unbestritten then .besteht
  else match durchUnbedenklicheUrkunden with
    | .ja => .besteht
    | .nein => .nichtGeregelt
    | .offen => .offen

/-- **§ 149:** Darf der Gerichtskommissär die Kontosperre freigeben? Wenn der Vertrag mit dem Kreditinstitut eine Sperre nach dem Tod vorsieht und ein Fall des § 148 vorliegt (Begräbniskosten oder
    Recht eines Dritten); diese Erklärung braucht keine Genehmigung des Gerichtes. Außerhalb dieser Fälle ermächtigt § 149 nicht und schließt andere Grundlagen nicht aus (`nichtGeregelt`).
    * @key 20003047/p149/t1 -/
def sperreFreigeben (vertraglicheSperre fallDes148 : Bool) : Ausgang :=
  if vertraglicheSperre && fallDes148 then .besteht else .nichtGeregelt

/-- **§ 149:** Braucht die Freigabe des Gerichtskommissärs eine Genehmigung des Gerichtes? Nein.
    * @key 20003047/p149/t1 -/
def genehmigungDesGerichtsNoetig (freigabe : Ausgang) : Ausgang :=
  if freigabe = .besteht then .ausgeschlossen else .nichtGeregelt

/-! ## Ausfolgung (§ 150) -/

/-- **§ 150:** Hat das Gericht das inländische bewegliche Vermögen mit Beschluss auszufolgen? Voraussetzungen: Fall des Art. 10 Abs. 2 EuErbVO, Antrag, die Person ist auf Grund der Erklärung der Heimatbehörde
    oder der Behörde des letzten gewöhnlichen Aufenthalts zur Übernahme berechtigt, und die Abhandlung unterbleibt. Nach OGH RS0133877 nicht, wenn ein Erbansprecher unter Bescheinigung seiner Erbenstellung die
    Einleitung der Abhandlung beantragt. Todesfälle ab dem 17. August 2015.
    * @key 20003047/p150/t1 -/
def ausfolgung150 (todestag : Datum) (fallArt10Abs2 antrag berechtigungErklaert abhandlungUnterbleibt erbansprecherBeantragtAbhandlung : Bool) : Option Ausgang :=
  Geltung.nurGeltend 150 1 todestag
    (if fallArt10Abs2 && antrag && berechtigungErklaert && abhandlungUnterbleibt && !erbansprecherBeantragtAbhandlung then .besteht else .ausgeschlossen)

/-! ## Letztwillige Urkunden (§§ 151, 152) -/

/-- Die Urkunden des § 151. -/
inductive Urkunde where
  /-- Urkunde über eine letztwillige Anordnung (Testament, sonstige letztwillige Verfügung). -/
  | letztwilligeAnordnung
  /-- Widerruf einer solchen. -/
  | widerruf
  /-- Vermächtnis-, Erb- oder Pflichtteilsvertrag. -/
  | vertrag
  /-- Erb- oder Pflichtteilsverzichtsvertrag oder dessen Aufhebung. -/
  | verzichtsvertrag
  /-- Aufzeichnung über eine mündliche Erklärung des letzten Willens. -/
  | aufzeichnungMuendlich
  /-- Eine andere Urkunde. -/
  | andere
  deriving DecidableEq, Repr

/-- **§ 151:** Muss man die Urkunde unverzüglich dem Gerichtskommissär übermitteln? Wer vom Tod erfährt und die Urkunde bei sich hat, ja. Auf die eigene Meinung, das Geschäft sei unwirksam, gegenstandslos oder
    widerrufen, kommt es nicht an; sie ist daher keine Eingabe.
    * @key 20003047/p151/t1 -/
def uebermittlungspflicht (u : Urkunde) (kenntnisVomTod beiSich : Bool) : Ausgang :=
  if u != .andere && kenntnisVomTod && beiSich then .besteht else .nichtGeregelt

/-- Umstände des Übernahmeprotokolls. -/
structure Protokollumstaende where
  /-- War das Schriftstück verschlossen? -/
  verschlossenVermerkt : Bool
  /-- Haften ihm äußere Mängel an? -/
  maengelVermerkt : Bool
  deriving DecidableEq, Repr

/-- **§ 152 Abs 1:** Sind die beispielhaft genannten Umstände im Protokoll („wie etwa“, nicht abschließend)? Verlangt ist, alle für Echtheit und Gültigkeit bedeutenden Umstände anzuführen (`sonstigeBedeutendeVermerkt`).
    * @key 20003047/p152/abs1 -/
def protokollVollstaendig (p : Protokollumstaende) (sonstigeBedeutendeVermerkt : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool (p.verschlossenVermerkt && p.maengelVermerkt)) sonstigeBedeutendeVermerkt

/-- Wer eine Abschrift bekommt. -/
inductive Empfaenger where
  /-- Eine Partei des Verfahrens. -/
  | partei
  /-- Jemand, der nach der Aktenlage auf Grund des Gesetzes zur Erbfolge berufen wäre. -/
  | gesetzlicherErbeNachAktenlage
  /-- Jemand anderer. -/
  | andere
  deriving DecidableEq, Repr

/-- **§ 152 Abs 2 Satz 3:** Sind ihm unbeglaubigte Abschriften zuzustellen? Parteien und den nach der Aktenlage gesetzlich Berufenen ja; für andere sagt der Satz nichts.
    * @key 20003047/p152/abs2/satz3 -/
def abschriftZuzustellen : Empfaenger → Ausgang
  | .partei => .besteht
  | .gesetzlicherErbeNachAktenlage => .besteht
  | .andere => .nichtGeregelt

/-- **§ 152 Abs 2 Satz 1 und 2:** Ist die Urkunde ordnungsgemäß zum Akt genommen? Eine beglaubigte Abschrift kommt zum Verlassenschaftsakt, mit dem Tag der Aufnahme darauf.
    * @key 20003047/p152/abs2/satz1
    * @key 20003047/p152/abs2/satz2 -/
def abschriftZumAkt (beglaubigteAbschrift tagVermerkt : Bool) : Bool := beglaubigteAbschrift && tagVermerkt

/-- **§ 152 Abs 3:** Ist die Urschrift bei Gericht zu verwahren? Ja. Der Vorbehalt „soweit sich aus § 111 Abs. 2 NO nichts anderes ergibt“ hat heute keinen Fall (Abs 2 ist seit 1. August 2026
    aufgehoben, siehe Kopf) und ist deshalb keine Eingabe. Nach OGH RS0128313 wird die Urschrift nicht ausgefolgt.
    * @key 20003047/p152/abs3 -/
def urschriftVerwahren : Ausgang := .besteht

/-- **§ 152 Abs 4:** Ist die Behauptung einer mündlichen Erklärung des letzten Willens erledigt? Die Zeugen sind über den Inhalt und über die Umstände, von denen die Gültigkeit abhängt, zu befragen, und
    dies ist im Übernahmeprotokoll anzuführen. Ohne Behauptung sagt Abs 4 nichts (`none`). Ob die Erklärung gilt, entscheidet § 584 ABGB (Nottestament, `ABGB.TestamentForm`), nicht diese Pflicht.
    * @key 20003047/p152/abs4 -/
def muendlicheErklaerungErledigt (behauptet zumInhaltBefragt zuGueltigkeitsumstaendenBefragt imProtokollAngefuehrt : Bool) : Option Bool :=
  if behauptet then some (zumInhaltBefragt && zuGueltigkeitsumstaendenBefragt && imProtokollAngefuehrt) else none

/-! ## Sätze -/

/-- **§ 147 Abs 1:** jeder Anlass genügt. -/
theorem ausstr_sicherung_je_anlass :
    sicherung147 .ja .nein = .besteht ∧ sicherung147 .nein .ja = .besteht ∧ sicherung147 .nein .nein = .nichtGeregelt ∧
    sicherung147 .offen .nein = .offen ∧ sicherung147 .offen .ja = .besteht := by decide

/-- **§ 147 Abs 3:** Dritte dürfen nicht verfügen; für andere sagt Abs 3 nichts. -/
theorem ausstr_dritte_verfuegen_nie :
    verfuegungZuUnterlassen true = .besteht ∧ verfuegungZuUnterlassen false = .nichtGeregelt := by decide

/-- **§ 147 Abs 4:** ohne Antrag keine Zuständigkeit (RS0130664); Stichtag beidseitig. -/
theorem ausstr_sicherung_auslandsgericht :
    sicherungBeiAuslaendischerZustaendigkeit ⟨2015, 8, 17⟩ true true true .ja .nein = some .besteht ∧
    sicherungBeiAuslaendischerZustaendigkeit ⟨2015, 8, 17⟩ true true false .ja .ja = some .ausgeschlossen ∧
    sicherungBeiAuslaendischerZustaendigkeit ⟨2015, 8, 17⟩ true false true .ja .ja = some .nichtGeregelt ∧
    sicherungBeiAuslaendischerZustaendigkeit ⟨2015, 8, 17⟩ false true true .ja .ja = some .nichtGeregelt ∧
    sicherungBeiAuslaendischerZustaendigkeit ⟨2015, 8, 17⟩ true true true .nein .nein = some .nichtGeregelt ∧
    sicherungBeiAuslaendischerZustaendigkeit ⟨2015, 8, 16⟩ true true true .ja .ja = none := by decide

/-- **§ 148 Abs 1:** höchstens die Kosten des einfachen Begräbnisses, und nur als letztes Mittel (RS0129694). -/
theorem ausstr_freigabe_begraebnis :
    freigabeHoechstens 500000 800000 = 500000 ∧ freigabeHoechstens 500000 300000 = 300000 ∧ freigabeInBetracht .ja = .nein ∧
    freigabeInBetracht .nein = .ja ∧ freigabeInBetracht .offen = .offen := by decide

/-- **§ 148 Abs 2:** unbestritten oder durch Urkunden erwiesen. -/
theorem ausstr_recht_dritter :
    rechtDrittenAusuebbar true .nein = .besteht ∧ rechtDrittenAusuebbar false .ja = .besteht ∧ rechtDrittenAusuebbar false .nein = .nichtGeregelt ∧
    rechtDrittenAusuebbar false .offen = .offen := by decide

/-- **§ 149:** Freigabe im Fall des § 148, dann ohne Genehmigung des Gerichtes; sonst sagt § 149 nichts. -/
theorem ausstr_kontosperre :
    sperreFreigeben true true = .besteht ∧ sperreFreigeben true false = .nichtGeregelt ∧ sperreFreigeben false true = .nichtGeregelt ∧
    genehmigungDesGerichtsNoetig (sperreFreigeben true true) = .ausgeschlossen ∧ genehmigungDesGerichtsNoetig (sperreFreigeben true false) = .nichtGeregelt := by decide

/-- **§ 150:** alle Voraussetzungen; ein Abhandlungsantrag des Erbansprechers schließt die Ausfolgung aus (RS0133877); Stichtag beidseitig. -/
theorem ausstr_ausfolgung :
    ausfolgung150 ⟨2015, 8, 17⟩ true true true true false = some .besteht ∧ ausfolgung150 ⟨2015, 8, 17⟩ false true true true false = some .ausgeschlossen ∧
    ausfolgung150 ⟨2015, 8, 17⟩ true false true true false = some .ausgeschlossen ∧ ausfolgung150 ⟨2015, 8, 17⟩ true true false true false = some .ausgeschlossen ∧
    ausfolgung150 ⟨2015, 8, 17⟩ true true true false false = some .ausgeschlossen ∧ ausfolgung150 ⟨2015, 8, 17⟩ true true true true true = some .ausgeschlossen ∧
    ausfolgung150 ⟨2015, 8, 16⟩ true true true true false = none := by decide

/-- **§ 151:** Pflicht für alle genannten Urkunden; ohne Kenntnis oder ohne Besitz sagt § 151 nichts. -/
theorem ausstr_uebermittlungspflicht :
    uebermittlungspflicht .letztwilligeAnordnung true true = .besteht ∧ uebermittlungspflicht .aufzeichnungMuendlich true true = .besteht ∧
    uebermittlungspflicht .widerruf true true = .besteht ∧ uebermittlungspflicht .verzichtsvertrag true true = .besteht ∧
    uebermittlungspflicht .vertrag false true = .nichtGeregelt ∧ uebermittlungspflicht .vertrag true false = .nichtGeregelt ∧
    uebermittlungspflicht .andere true true = .nichtGeregelt := by decide

/-- **§ 152:** Protokoll, Abschriften, Verwahrung und Zeugenbefragung. -/
theorem ausstr_uebernahme :
    protokollVollstaendig ⟨true, true⟩ .ja = .ja ∧ protokollVollstaendig ⟨false, true⟩ .ja = .nein ∧ protokollVollstaendig ⟨true, false⟩ .offen = .nein ∧
    protokollVollstaendig ⟨true, true⟩ .offen = .offen ∧ abschriftZuzustellen .partei = .besteht ∧ abschriftZuzustellen .gesetzlicherErbeNachAktenlage = .besteht ∧
    abschriftZuzustellen .andere = .nichtGeregelt ∧ abschriftZumAkt true true = true ∧ abschriftZumAkt true false = false ∧ abschriftZumAkt false true = false ∧
    urschriftVerwahren = .besteht ∧ muendlicheErklaerungErledigt true true true true = some true ∧
    muendlicheErklaerungErledigt true false true true = some false ∧ muendlicheErklaerungErledigt true true false true = some false ∧
    muendlicheErklaerungErledigt true true true false = some false ∧ muendlicheErklaerungErledigt false true true true = none := by decide

end AustrianLawLean.AussStrG.Nachlasssicherung

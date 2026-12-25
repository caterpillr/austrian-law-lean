import AustrianLawLean.AktG.ErwerbFinanzierung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.UGB.Rechnungslegung
import AustrianLawLean.AktG.FormKonzern

/-!
# Aktiengesellschaft: Bezüge des Vorstands, Vergütungspolitik und Vergütungsbericht (§§ 78, 78a bis 78e AktG)

Das Modul prüft, ob die Vorstandsbezüge den Grundsätzen entsprechen (§ 78) und was bei börsennotierten Gesellschaften dazukommt: die Vergütungspolitik
(die Grundsätze, nach denen der Vorstand bezahlt wird) samt Abstimmung der Hauptversammlung und der Vergütungsbericht (wer im letzten Jahr was
bekommen hat) samt Veröffentlichung. Lange Inhaltslisten werden als Prüfung ‚welche Angaben fehlen‘ gerechnet. Jede Funktion antwortet nur ab dem
Beginn der gelesenen Fassung (sonst `none`).

Fassung: RIS, geltende Fassung am 24. Dezember 2026, AktG (Gesetzesnummer `10002070`): § 78 (`NOR40137565`), § 78a (`NOR40216762`), § 78b (`NOR40216763`), § 78c (`NOR40216764`), § 78d (`NOR40216765`), § 78e (`NOR40216766`), § 262 (`NOR40279674`).

Zitate:
* **§ 78 AktG:**
  * § 78 Abs 1 Satz 1: „Der Aufsichtsrat hat dafür zu sorgen, dass die Gesamtbezüge der Vorstandsmitglieder (Gehälter, Gewinnbeteiligungen, Aufwandsentschädigungen, Versicherungsentgelte, Provisionen, anreizorientierte Vergütungszusagen und Nebenleistungen jeder Art) in einem angemessenen Verhältnis zu den Aufgaben und Leistungen des einzelnen Vorstandsmitglieds, zur Lage der Gesellschaft und zu der üblichen Vergütung stehen und langfristige Verhaltensanreize zur nachhaltigen Unternehmensentwicklung setzen.“
  * § 78 Abs 1 Satz 2: „Dies gilt sinngemäß für Ruhegehälter, Hinterbliebenenbezüge und Leistungen verwandter Art.“
  * § 78 Abs 2: „Wird über das Vermögen der Gesellschaft das Insolvenzverfahren eröffnet und der Anstellungsvertrag eines Vorstandsmitglieds gemäß § 25 IO aufgelöst, so kann dieses Ersatz für den ihm durch die Aufhebung des Dienstverhältnisses entstehenden Schaden nur für zwei Jahre seit dem Ablauf des Dienstverhältnisses verlangen.“
* **§ 78a AktG:**
  * § 78a Abs 1: „In einer börsenotierten Gesellschaft hat der Aufsichtsrat Grundsätze für die Vergütung der Mitglieder des Vorstands aufzustellen (Vergütungspolitik).“
  * § 78a Abs 2 Satz 1: „Die Vergütungspolitik hat die Geschäftsstrategie und die langfristige Entwicklung der Gesellschaft zu fördern und zu erläutern, wie sie das tut.“
  * § 78a Abs 2 Satz 2: „Sie muss klar und verständlich sein und die verschiedenen festen und variablen Vergütungsbestandteile, die Mitgliedern des Vorstands gewährt werden können, einschließlich sämtlicher Boni und anderer Vorteile in jeglicher Form, unter Angabe ihres jeweiligen relativen Anteils, beschreiben.“
  * § 78a Abs 3: „In der Vergütungspolitik ist zu erläutern, wie die Vergütungs- und Beschäftigungsbedingungen der Arbeitnehmer der Gesellschaft bei der Festlegung der Vergütungspolitik berücksichtigt worden sind.“
  * § 78a Abs 4 Satz 1: „Gewährt die Gesellschaft variable Vergütungsbestandteile, so sind in der Vergütungspolitik die dafür maßgeblichen Kriterien klar und umfassend festzulegen.“
  * § 78a Abs 4 Satz 2: „Dabei sind die finanziellen und die nichtfinanziellen Leistungskriterien anzugeben, einschließlich etwaiger Kriterien im Zusammenhang mit der sozialen Verantwortung der Gesellschaft.“
  * § 78a Abs 4 Satz 3: „Die Vergütungspolitik hat weiters zu erläutern, inwiefern diese Kriterien die Ziele gemäß Abs. 2 fördern und mit welchen Methoden die Erfüllung der Kriterien festgestellt werden soll.“
  * § 78a Abs 4 Satz 4: „Sie hat Informationen zu etwaigen Wartefristen sowie zur Möglichkeit der Gesellschaft zu enthalten, variable Vergütungsbestandteile zurückzufordern.“
  * § 78a Abs 5: „Gewährt die Gesellschaft eine aktienbezogene Vergütung, so hat die Vergütungspolitik Warte- und Behaltefristen zu präzisieren und zu erläutern, inwiefern die aktienbezogene Vergütung die Ziele gemäß Abs. 2 fördert.“
  * § 78a Abs 6: „In der Vergütungspolitik sind die Laufzeit der Verträge der Mitglieder des Vorstands, die maßgeblichen Kündigungsfristen, die Hauptmerkmale von Zusatzpensionssystemen und Vorruhestandsprogrammen sowie die Bedingungen für die Beendigung und die dabei zu leistenden Zahlungen anzugeben.“
  * § 78a Abs 7 Satz 1: „In der Vergütungspolitik ist das Verfahren zu erläutern, wie diese Politik festgelegt, überprüft und umgesetzt wird, weiters wie sie Interessenkonflikte vermeidet oder mit ihnen umgeht.“
  * § 78a Abs 7 Satz 2: „Gegebenenfalls ist die Rolle des Vergütungsausschusses oder anderer betroffener Ausschüsse zu beschreiben.“
  * § 78a Abs 8 Satz 1: „Unter außergewöhnlichen Umständen kann die Gesellschaft vorübergehend von ihrer Vergütungspolitik abweichen, sofern diese die Vorgehensweise für eine solche Abweichung beschreibt und diejenigen Teile festlegt, von denen abgewichen werden darf.“
  * § 78a Abs 8 Satz 2: „Als außergewöhnliche Umstände gelten nur Situationen, in denen die Abweichung von der Vergütungspolitik für die langfristige Entwicklung der Gesellschaft oder die Sicherstellung ihrer Rentabilität notwendig ist.“
  * § 78a Abs 9: „In jeder überprüften Vergütungspolitik sind sämtliche wesentlichen Änderungen zu beschreiben und zu erläutern; dabei ist darauf einzugehen, wie die Abstimmungen und Ansichten der Aktionäre zur Vergütungspolitik und den Vergütungsberichten seit der letzten Abstimmung über die Vergütungspolitik in der Hauptversammlung berücksichtigt wurden.“
* **§ 78b AktG:**
  * § 78b Abs 1 Satz 1: „Die Vergütungspolitik ist der Hauptversammlung mindestens in jedem vierten Geschäftsjahr sowie bei jeder wesentlichen Änderung zur Abstimmung vorzulegen.“
  * § 78b Abs 1 Satz 2: „Die Abstimmung hat empfehlenden Charakter.“
  * § 78b Abs 1 Satz 3: „Der Beschluss ist nicht anfechtbar.“
  * § 78b Abs 2 Satz 1: „Die Gesellschaft darf die Mitglieder des Vorstands nur entsprechend einer Vergütungspolitik entlohnen, die der Hauptversammlung zur Abstimmung vorgelegt wurde.“
  * § 78b Abs 2 Satz 2: „Lehnt die Hauptversammlung die vorgeschlagene Vergütungspolitik ab, so hat die Gesellschaft in der darauffolgenden Hauptversammlung eine überprüfte Vergütungspolitik vorzulegen.“
  * § 78b Abs 3: „Die Vergütungspolitik ist nach der Abstimmung in der Hauptversammlung zusammen mit dem Datum und dem Ergebnis der Abstimmung spätestens am zweiten Werktag nach der Hauptversammlung auf der im Firmenbuch eingetragenen Internetseite der Gesellschaft zu veröffentlichen und hat dort mindestens für die Dauer ihrer Gültigkeit kostenfrei zugänglich zu bleiben.“
* **§ 78c AktG:**
  * § 78c Abs 1 Satz 1: „In einer börsenotierten Gesellschaft haben der Vorstand und der Aufsichtsrat einen klaren und verständlichen Vergütungsbericht zu erstellen.“
  * § 78c Abs 1 Satz 2: „Dieser hat einen umfassenden Überblick über die im Lauf des letzten Geschäftsjahrs den aktuellen und ehemaligen Mitgliedern des Vorstands im Rahmen der Vergütungspolitik (§ 78a) gewährten oder geschuldeten Vergütung einschließlich sämtlicher Vorteile in jeglicher Form zu bieten.“
  * § 78c Abs 2 Satz 1: „Der Vergütungsbericht hat gegebenenfalls die folgenden Informationen über die Vergütung der einzelnen Mitglieder des Vorstands zu enthalten:“
  * § 78c Abs 2 Z 1: „Die Gesamtvergütung, aufgeschlüsselt nach Bestandteilen, den relativen Anteil von festen und variablen Vergütungsbestandteilen sowie eine Erläuterung, wie die Gesamtvergütung der Vergütungspolitik entspricht, einschließlich von Angaben dazu, wie die Gesamtvergütung die langfristige Leistung der Gesellschaft fördert und wie die Leistungskriterien angewendet wurden;“
  * § 78c Abs 2 Z 2: „die jährliche Veränderung der Gesamtvergütung, des wirtschaftlichen Erfolgs der Gesellschaft und der durchschnittlichen Entlohnung der sonstigen Beschäftigten der Gesellschaft auf Vollzeitäquivalenzbasis, zumindest für die letzten fünf Geschäftsjahre und in einer Weise, die einen Vergleich ermöglicht;“
  * § 78c Abs 2 Z 3: „jegliche Vergütung von verbundenen Unternehmen (§ 189a Z 8 UGB);“
  * § 78c Abs 2 Z 4: „die Anzahl der gewährten oder angebotenen Aktien und Aktienoptionen und die wichtigsten Bedingungen für die Ausübung der Rechte, einschließlich des Ausübungspreises, des Ausübungsdatums und etwaiger Änderungen dieser Bedingungen;“
  * § 78c Abs 2 Z 5: „Informationen dazu, ob und wie von der Möglichkeit Gebrauch gemacht wurde, variable Vergütungsbestandteile zurückzufordern;“
  * § 78c Abs 2 Z 6: „Informationen zu etwaigen Abweichungen von dem Verfahren zur Umsetzung der Vergütungspolitik nach § 78a Abs. 2 bis 7 und zu etwaigen Abweichungen, die gemäß § 78a Abs. 8 praktiziert wurden, einschließlich einer Erläuterung der Art der außergewöhnlichen Umstände, und die Angabe der konkreten Teile, von denen abgewichen wurde.“
  * § 78c Abs 3: „In den Vergütungsbericht dürfen keine besonderen Kategorien von personenbezogenen Daten einzelner Mitglieder des Vorstands im Sinn des Art. 9 Abs. 1 der Verordnung (EU) 2016/679 zum Schutz natürlicher Personen bei der Verarbeitung personenbezogener Daten, zum freien Datenverkehr und zur Aufhebung der Richtlinie 95/46/EG (Datenschutz-Grundverordnung), ABl. Nr. L 119 vom 27.4.2016 S. 1, oder personenbezogene Daten aufgenommen werden, die sich auf die Familiensituation einzelner Mitglieder des Vorstands beziehen.“
  * § 78c Abs 4 Satz 1: „Die Gesellschaft hat die personenbezogenen Daten von Mitgliedern des Vorstands, die in den Vergütungsbericht aufgenommen wurden, zu dem Zweck, die Transparenz in Bezug auf die Vergütung zu erhöhen, zu verarbeiten.“
  * § 78c Abs 4 Satz 2: „Unbeschadet längerer, in einem sektorspezifischen Rechtsakt der Europäischen Union festgelegter Fristen darf die Gesellschaft die personenbezogenen Daten von Mitgliedern des Vorstands, die in den Vergütungsbericht aufgenommen wurden, nach zehn Jahren ab der Veröffentlichung des Vergütungsberichts nicht mehr öffentlich zugänglich machen.“
* **§ 78d AktG:**
  * § 78d Abs 1 Satz 1: „Der Vergütungsbericht für das letzte Geschäftsjahr ist der Hauptversammlung zur Abstimmung vorzulegen.“
  * § 78d Abs 1 Satz 2: „Die Abstimmung hat empfehlenden Charakter.“
  * § 78d Abs 1 Satz 3: „Der Beschluss ist nicht anfechtbar.“
  * § 78d Abs 1 Satz 4: „Die Gesellschaft hat im darauffolgenden Vergütungsbericht darzulegen, wie dem Abstimmungsergebnis in der letzten Hauptversammlung Rechnung getragen wurde.“
  * § 78d Abs 2 Satz 1: „In kleinen und mittleren Unternehmen im Sinne des § 221 Abs. 1 und 2 UGB kann der Vergütungsbericht des letzten Geschäftsjahrs auch nur als eigener Tagesordnungspunkt zur Erörterung in der Hauptversammlung vorgelegt werden.“
  * § 78d Abs 2 Satz 2: „Die Gesellschaft hat im darauffolgenden Vergütungsbericht darzulegen, wie der Erörterung in der letzten Hauptversammlung Rechnung getragen wurde.“
* **§ 78e AktG:**
  * § 78e Abs 1 Satz 1: „Der Vorstand hat den Vergütungsbericht nach der Hauptversammlung auf der im Firmenbuch eingetragenen Internetseite der Gesellschaft kostenfrei zehn Jahre lang öffentlich zugänglich zu machen.“
  * § 78e Abs 1 Satz 2: „Der Vorstand kann entscheiden, dass der Bericht noch länger zugänglich bleibt, sofern er nicht mehr die personenbezogenen Daten von Mitgliedern des Vorstands und des Aufsichtsrats enthält.“
  * § 78e Abs 2: „Der Abschlussprüfer hat zu überprüfen, ob der Vorstand die geforderten Informationen zur Verfügung gestellt hat.“
  * § 78e Abs 3: „Der Vergütungsbericht ist nicht zum Firmenbuch einzureichen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen (24. Dezember 2026), `--gericht Justiz`, Rechtssätze je ‚AktG §N‘: § 78 sechs Treffer, §§ 78a bis 78f keine. Suche nach Rechtssätzen zu
‚Vorstand, Bezüge, angemessen‘ null Treffer.

* **OGH RS0123687** (7Ob58/08t, `ECLI:AT:OGH0002:2008:RS0123687`), zu §§ 78 Abs 1, 97 Abs 1 AktG: »§ 78 Abs 1 AktG gilt auch für an Vorstandsmitglieder gezahlte Abfertigungen im Stadium der Beendigung des Anstellungsvertrags.«
  Weiter: »Die Frage der Höhe der Abfindung eines scheidenden Vorstandsmitglieds im Rahmen von Auflösungsvereinbarungen hängt entscheidend davon ab, ob dem betreffenden Vorstandsmitglied eine Pflichtverletzung nachgewiesen werden kann oder ob die Auflösung aus anderen Gründen, die nicht auch zu einer Auflösung des Vorstandsvertrags aus wichtigem Grund führen können, erfolgt.«
  Im Modell: Abfertigungen fallen unter `angemessen78`; die Höhe hängt von der Wertung ab, ob eine Pflichtverletzung nachweisbar ist (nicht gerechnet).
* **OGH RS0049422** (9ObA513/88, `ECLI:AT:OGH0002:1989:RS0049422`), zu § 78 AktG, betrifft die Streichung eines älteren Absatzes 2 (Kürzung von Bezügen) und die Vertragstreue; im Modell nicht gerechnet (keine Norm zur Herabsetzung in der heutigen Fassung).
* Die übrigen Treffer zu § 78 betreffen andere Fragen (auch zu früheren Fassungen) und sind nicht gerechnet.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 221 Abs 3 UGB lässt Unternehmen von öffentlichem Interesse, zu denen börsennotierte zählen, als große gelten. § 78d Abs 2 verweist aber nur auf § 221 Abs 1 und 2 UGB, und bei Berücksichtigung des Abs 3 hätte er für die AG mit Vergütungsbericht keinen Anwendungsbereich. `kmu78d` rechnet deshalb nur nach den Abs 1 und 2.
* Bezahlt werden darf nach einer Vergütungspolitik, die zur Abstimmung ‚vorgelegt wurde‘, nicht nur nach einer angenommenen. Auch eine abgelehnte Politik trägt deshalb, bis die überprüfte vorgelegt ist (`zahlungZulaessig78b`, § 78b Abs 2 Satz 2).
* § 78 Abs 1 Satz 2 lässt die Grundsätze für Ruhegehälter ‚sinngemäß‘ gelten: ob dann auch langfristige Verhaltensanreize zu setzen sind, bleibt offen (`angemessen78`, `angemessen78_versorgung_lesarten`).

## Befunde

* **Angemessenheit (`angemessen78_beispiele`):** Der Aufsichtsrat muss auf ein angemessenes Verhältnis zu Aufgaben, Lage der Gesellschaft und üblicher Vergütung achten und langfristige Anreize setzen. Ob das erfüllt ist, ist eine Wertung.
* **Deckel bei Insolvenz (`insolvenz78_beispiele`):** Löst die insolvente Gesellschaft den Vertrag, gibt es Schadenersatz höchstens für zwei Jahre. Wer 10 000 Euro im Monat verdient und noch drei Jahre Vertrag hat, kommt auf 240 000 Euro, nicht auf 360 000.
* **Erlaubte Abweichung (`abweichung78b_erlaubt`):** Entspricht die Zahlung der Politik nicht, ist sie trotzdem nicht verboten, wenn die Politik eine vorübergehende Abweichung unter außergewöhnlichen Umständen vorsieht und sie vorliegt.
* **Nur börsennotierte (`nicht_boersennotiert_78a_bis_e`):** Die Regeln zu Vergütungspolitik und Vergütungsbericht gelten nur für börsennotierte Gesellschaften; für andere sagen sie nichts.
* **Spätestens jedes vierte Jahr (`politik78b_beispiele`):** Die Vergütungspolitik muss die Hauptversammlung mindestens jedes vierte Geschäftsjahr und bei wesentlichen Änderungen abstimmen. Nach einer Abstimmung 2021 ist 2025 das letzte Jahr.
* **Nur eine Empfehlung (`abstimmung78b_empfehlend`):** Die Abstimmung bindet nicht und kann nicht angefochten werden. Lehnt die Versammlung ab, muss die Gesellschaft beim nächsten Mal eine überarbeitete Politik vorlegen.
* **Veröffentlichung (`frist78b_beispiele`):** Bis zum zweiten Werktag nach der Hauptversammlung; Samstag, Sonntag und Feiertage zählen nicht.
* **Zehn Jahre öffentlich, dann ohne Namen (`bericht78e_beispiele`):** Der Vergütungsbericht bleibt zehn Jahre frei abrufbar; länger nur ohne die personenbezogenen Daten.
* **Kleine und mittlere (`vorlage78d_beispiele`):** Sie dürfen den Bericht statt zur Abstimmung als eigenen Tagesordnungspunkt zur Diskussion stellen.

**Annahmen:** (1) Beträge in Cent. (2) ‚Mindestens in jedem vierten Geschäftsjahr‘: nach einer Abstimmung im Geschäftsjahr j ist spätestens im Jahr j+4 abzustimmen. (3) Die Erstanwendung (§ 262 Abs 41 AktRÄG 2019) wird an den Beginn des Geschäftsjahrs der Hauptversammlung geknüpft: Politik ab Geschäftsjahren, die nach dem 10. Juni 2019 beginnen, Bericht ein Jahr später (Geschäftsjahre zu zwölf Monaten).
(4) Werktag (`AktG.FormKonzern.werktag13`): § 13 Abs 6 sagt nur, dass der Samstag kein Werktag ist; dass auch Sonn- und Feiertage keine sind, ist eine Annahme.
(5) Die §§ 78a bis 78e gelten für börsennotierte Gesellschaften (§ 78a Abs 1, § 78c Abs 1); bei anderen ist das Ergebnis `nichtGeregelt` bzw. `none` (‚nicht geregelt‘).

## Nicht modelliert

* Die Verarbeitung personenbezogener Daten nach der Datenschutz-Grundverordnung, die Höhe einer Abfertigung im Einzelfall, die frühere Fassung des § 78 für Vereinbarungen bis 31. August 2012.
* Ab 10. Jänner 2030 entfällt § 78e Abs 3 (§ 262 Abs 49).
* @nicht-modelliert p262/abs1-2: Übrige Inkrafttretens- und Übergangsregeln des § 262, die nicht zu diesem Paket (§§ 66a–95) gehören oder dort nicht gerechnet werden.
* @nicht-modelliert p262/abs5-13: Übrige Inkrafttretens- und Übergangsregeln des § 262, die nicht zu diesem Paket (§§ 66a–95) gehören oder dort nicht gerechnet werden.
* @nicht-modelliert p262/abs14: Stichtage zu § 92 Abs 4a und § 95 Abs 5 Z 13 (Verträge nach dem 31. Mai 2008); nur als Stichtage verwendet.
* @nicht-modelliert p262/abs15: Inkrafttreten des Aktienrechts-Änderungsgesetzes 2009, unter anderem für §§ 67, 87, 95 Abs 5; nur als Fassungsbeginn verwendet.
* @nicht-modelliert p262/abs16-22: Übrige Inkrafttretens- und Übergangsregeln, die dieses Paket nicht rechnet.
* @nicht-modelliert p262/abs23: Inkrafttreten des Gesellschaftsrechts-Änderungsgesetzes 2011 (1. August 2011), unter anderem §§ 67, 68, 69, 87 Abs 6; nur als Fassungsbeginn verwendet.
* @nicht-modelliert p262/abs24-29: Übergang zu den Inhaberaktien (Abs 29 siehe `AktG.ErwerbFinanzierung`; Abs 28 und 33 rechnet `AktG.Inhaberaktien`).
* @nicht-modelliert p262/abs31: Aus diesen Regeln gehen nur die Anwendungstage als Stichtage in die Funktionen dieses Pakets ein; die Sätze selbst sind nicht als eigene Funktionen gerechnet.
* @nicht-modelliert p262/abs32-33: Übrige Inkrafttretens- und Übergangsregeln des § 262, die nicht zu diesem Paket (§§ 66a–95) gehören oder dort nicht gerechnet werden.
* @nicht-modelliert p262/abs34: Stichtag des § 79: erstmals für Geschäftsjahre, die nach dem 31. Dezember 2015 beginnen; `AktG.VorstandPflichten` rechnet das als Eingabe.
* @nicht-modelliert p262/abs35-37: Übrige Inkrafttretens- und Übergangsregeln, die dieses Paket nicht rechnet.
* @nicht-modelliert p262/abs38: Stichtage zu § 86 Abs 7 bis 9 (§ 86 steht in `AktG.Grundzuege`).
* @nicht-modelliert p262/abs39: Inkrafttreten unter anderem des § 95 Abs 5 am 3. Jänner 2018; nur als Fassungsbeginn verwendet.
* @nicht-modelliert p262/abs40: Übrige Inkrafttretens- und Übergangsregeln, die dieses Paket nicht rechnet.
* @nicht-modelliert p262/abs41: Aus diesen Regeln gehen nur die Anwendungstage als Stichtage in die Funktionen dieses Pakets ein; die Sätze selbst sind nicht als eigene Funktionen gerechnet.
* @nicht-modelliert p262/abs42-48: Übrige Inkrafttretens- und Übergangsregeln des § 262, die nicht zu diesem Paket (§§ 66a–95) gehören oder dort nicht gerechnet werden.
* @nicht-modelliert p262/abs49: Aus diesen Regeln gehen nur die Anwendungstage als Stichtage in die Funktionen dieses Pakets ein; die Sätze selbst sind nicht als eigene Funktionen gerechnet.
* @nicht-modelliert p78c/abs4/satz1: Zweckbindung der Verarbeitung; ohne eigene Rechtsfolge im Modell.
* @nicht-modelliert p78e/abs2: Prüfpflicht des Abschlussprüfers, ob die Informationen bereitgestellt wurden; ohne Rechtsfolge im Modell.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 78, 78a, 78b, 78c, 78d, 78e AktG, OGH RS0123687 | `abstimmung78b_empfehlend`, `politik78b_beispiele`, `insolvenz78_beispiele`, `bericht78e_beispiele`

namespace AustrianLawLean.AktG.VorstandBezuege

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn)
open AustrianLawLean.AktG.ErwerbFinanzierung (giltAb)
open AustrianLawLean.Grundlagen.Fristende (argKalender verschiebeP)
open AustrianLawLean.AktG.FormKonzern (werktag13)
open AustrianLawLean.AVG.Fristen (Tag)

/-- Beginn der gelesenen Fassung des § 78 (2. Stabilitätsgesetz 2012). -/
def beginn78 : Datum := ⟨2012, 7, 1⟩

/-- Beginn der §§ 78a bis 78e (AktRÄG 2019). -/
def beginn78a : Datum := ⟨2019, 6, 10⟩

/-- Die §§ 78a bis 78e regeln nur die börsennotierte Gesellschaft; für andere gibt es keine Antwort (nicht geregelt). -/
def nurBoersennotiert {α : Type} (boersennotiert : Bool) (x : Option α) : Option α := if boersennotiert then x else none

/-! ## Grundsätze für die Bezüge (§ 78) -/

/-- Welche Leistung geprüft wird. -/
inductive Leistung78 where
  /-- Gesamtbezüge (Gehalt, Gewinnbeteiligung, Zusagen und Nebenleistungen jeder Art, auch Abfertigungen nach RS0123687). -/
  | gesamtbezuege
  /-- Ruhegehalt, Hinterbliebenenbezug oder verwandte Leistung (Satz 2). -/
  | versorgung
  deriving DecidableEq, Repr

/-- Die vier Maßstäbe der Angemessenheit. -/
structure Massstab78 where
  /-- Verhältnis zu Aufgaben und Leistungen. -/
  zuAufgabenUndLeistungen : Wertung
  /-- Verhältnis zur Lage der Gesellschaft. -/
  zurLage : Wertung
  /-- Verhältnis zur üblichen Vergütung. -/
  zurUeblichenVerguetung : Wertung
  /-- Langfristige Verhaltensanreize zur nachhaltigen Entwicklung. -/
  langfristigeAnreize : Wertung
  deriving DecidableEq, Repr

/-- **§ 78 Abs 1:** Der Aufsichtsrat hat für ein angemessenes Verhältnis zu sorgen; für Versorgungsleistungen gilt dies sinngemäß. Ob dabei auch die
    langfristigen Anreize zu setzen sind, sagt das Wort ‚sinngemäß‘ nicht: Gehen die zwei Lesarten auseinander, `offen`. Gilt für Vereinbarungen nach dem 31. August 2012 (§ 262 Abs 31); ältere
    Vereinbarungen: `none`.
    * @key p78/abs1/satz1
    * @key p78/abs1/satz2
    * @key p262/abs31/satz2 -/
def angemessen78 (tag vereinbartAm : Datum) (art : Leistung78) (m : Massstab78) : Option Wertung :=
  if !Datum.lt ⟨2012, 8, 31⟩ vereinbartAm then none
  else giltAb beginn78 tag
    (let grund := Wertung.und m.zuAufgabenUndLeistungen (Wertung.und m.zurLage m.zurUeblichenVerguetung)
     match art with
     | .gesamtbezuege => Wertung.und grund m.langfristigeAnreize
     | .versorgung =>
       let mitAnreizen := Wertung.und grund m.langfristigeAnreize
       if mitAnreizen = grund then grund else .offen)

/-- Die Grenze des Schadenersatzes. -/
inductive Grenze78 where
  /-- § 78 Abs 2 greift nicht. -/
  | nichtAnwendbar
  /-- Höchstens dieser Betrag in Cent. -/
  | hoechstens (betrag : Nat)
  deriving DecidableEq, Repr

/-- **§ 78 Abs 2:** Eröffnetes Insolvenzverfahren und Auflösung des Vertrags nach § 25 IO: Ersatz des Schadens nur für zwei Jahre seit Ablauf des
    Dienstverhältnisses, hier als Monatsschaden mal höchstens 24 Monate.
    * @key p78/abs2 -/
def ersatzGrenze78 (tag : Datum) (insolvenzEroeffnet nach25IOaufgeloest : Bool) (monatsschaden restmonate : Nat) : Option Grenze78 :=
  giltAb beginn78 tag
    (if insolvenzEroeffnet && nach25IOaufgeloest then .hoechstens (monatsschaden * min restmonate 24) else .nichtAnwendbar)

/-! ## Vergütungspolitik: Inhalt (§ 78a) -/

/-- Die Angaben, die die Vergütungspolitik enthalten muss. -/
inductive Angabe78a where
  /-- Überhaupt eine Vergütungspolitik (Abs 1). -/
  | politik
  /-- Förderung der Geschäftsstrategie und langfristigen Entwicklung samt Erläuterung (Abs 2 Satz 1). -/
  | strategie
  /-- Klar und verständlich, feste und variable Bestandteile mit relativem Anteil (Abs 2 Satz 2). -/
  | bestandteile
  /-- Berücksichtigung der Vergütungs- und Beschäftigungsbedingungen der Arbeitnehmer (Abs 3). -/
  | arbeitnehmerbedingungen
  /-- Kriterien für variable Bestandteile, finanziell und nichtfinanziell (Abs 4 Satz 1 und 2). -/
  | kriterien
  /-- Wie die Kriterien die Ziele fördern und wie die Erfüllung festgestellt wird (Abs 4 Satz 3). -/
  | kriterienMethode
  /-- Wartefristen und Rückforderung variabler Bestandteile (Abs 4 Satz 4). -/
  | wartefristenRueckforderung
  /-- Aktienbezogene Vergütung: Warte- und Behaltefristen und Förderung der Ziele (Abs 5). -/
  | aktienFristen
  /-- Vertragslaufzeit, Kündigungsfristen, Zusatzpension, Vorruhestand, Beendigung und Zahlungen (Abs 6). -/
  | vertragsbedingungen
  /-- Verfahren der Festlegung, Überprüfung, Umsetzung und Umgang mit Interessenkonflikten (Abs 7 Satz 1). -/
  | verfahren
  /-- Rolle des Vergütungsausschusses oder anderer Ausschüsse (Abs 7 Satz 2). -/
  | ausschuss
  /-- Bei Überprüfung: wesentliche Änderungen und Umgang mit Abstimmungen und Ansichten der Aktionäre (Abs 9). -/
  | aenderungen
  deriving DecidableEq, Repr

/-- Die Verhältnisse, von denen abhängt, welche Angaben verlangt sind. -/
structure Lage78a where
  /-- Börsennotierte Gesellschaft. -/
  boersennotiert : Bool
  /-- Es werden variable Bestandteile gewährt. -/
  variabel : Bool
  /-- Es gibt aktienbezogene Vergütung. -/
  aktienbezogen : Bool
  /-- Ein Vergütungsausschuss oder anderer Ausschuss ist beteiligt. -/
  ausschussBeteiligt : Bool
  /-- Eine überprüfte (also nicht erste) Politik. -/
  ueberprueft : Bool
  deriving DecidableEq, Repr

/-- Die verlangten Angaben nach der Lage; nicht börsennotiert: keine. -/
def verlangt78a (l : Lage78a) : List Angabe78a :=
  if !l.boersennotiert then []
  else [.politik, .strategie, .bestandteile, .arbeitnehmerbedingungen]
    ++ (if l.variabel then [.kriterien, .kriterienMethode, .wartefristenRueckforderung] else [])
    ++ (if l.aktienbezogen then [.aktienFristen] else [])
    ++ [.vertragsbedingungen, .verfahren]
    ++ (if l.ausschussBeteiligt then [.ausschuss] else [])
    ++ (if l.ueberprueft then [.aenderungen] else [])

/-- **§ 78a Abs 1 bis 7 und 9:** Welche verlangten Angaben fehlen?
    * @key p78a/abs1
    * @key p78a/abs2/satz1
    * @key p78a/abs2/satz2
    * @key p78a/abs3
    * @key p78a/abs4/satz1
    * @key p78a/abs4/satz2
    * @key p78a/abs4/satz3
    * @key p78a/abs4/satz4
    * @key p78a/abs5
    * @key p78a/abs6
    * @key p78a/abs7/satz1
    * @key p78a/abs7/satz2
    * @key p78a/abs9 -/
def fehlendeAngaben78a (tag : Datum) (l : Lage78a) (vorhanden : List Angabe78a) : Option (List Angabe78a) :=
  giltAb beginn78a tag ((verlangt78a l).filter (fun a => !vorhanden.contains a))

/-- **§ 78a Abs 8:** Vorübergehend abweichen darf die Gesellschaft, wenn die Politik Vorgehen und abweichbare Teile festlegt, der abweichende Teil
    darunter ist und außergewöhnliche Umstände vorliegen, nämlich die Abweichung für die langfristige Entwicklung oder die Rentabilität notwendig ist
    (Wertung). Nur börsennotiert, sonst `nichtGeregelt`.
    * @key p78a/abs8/satz1
    * @key p78a/abs8/satz2 -/
def abweichungZulaessig78a (tag : Datum) (boersennotiert : Bool) (vorgehenBeschrieben teilFestgelegt voruebergehend : Bool) (notwendigFuerEntwicklungOderRentabilitaet : Wertung) : Option Ausgang :=
  giltAb beginn78a tag
    (if !boersennotiert then .nichtGeregelt
     else if !(vorgehenBeschrieben && teilFestgelegt && voruebergehend) then .ausgeschlossen
     else match notwendigFuerEntwicklungOderRentabilitaet with
      | .ja => .besteht
      | .nein => .ausgeschlossen
      | .offen => .offen)

/-! ## Abstimmung und Veröffentlichung der Politik (§ 78b) -/

/-- **§ 78b Abs 1 Satz 1:** Ist im Geschäftsjahr `jahr` (begonnen am `gjBeginn`) abzustimmen? Bei wesentlicher Änderung sofort, sonst spätestens im
    vierten Geschäftsjahr nach der letzten Abstimmung; ohne frühere Abstimmung mit der ersten Anwendung. Vor dem ersten Geschäftsjahr, das nach dem
    10. Juni 2019 beginnt, und bei nicht börsennotierten Gesellschaften `none`.
    * @key p78b/abs1/satz1
    * @key p262/abs41/satz3 -/
def abstimmungFaellig78b (boersennotiert : Bool) (gjBeginn : Datum) (letzteAbstimmungJahr : Option Nat) (wesentlicheAenderung : Wertung) : Option Wertung :=
  if !boersennotiert || !Datum.lt beginn78a gjBeginn then none
  else some
    (match letzteAbstimmungJahr with
     | none => .ja
     | some j => Wertung.oder (Wertung.ofBool (decide (j + 4 ≤ gjBeginn.jahr))) wesentlicheAenderung)

/-- Die Wirkung einer Abstimmung. -/
structure Wirkung78b where
  /-- Bindet der Beschluss? -/
  bindend : Bool
  /-- Kann er angefochten werden? -/
  anfechtbar : Bool
  /-- Muss in der nächsten Hauptversammlung eine überprüfte Politik vorgelegt werden? -/
  ueberprueftVorzulegen : Bool
  deriving DecidableEq, Repr

/-- **§ 78b Abs 1 Satz 2 und 3 und Abs 2 Satz 2:** Empfehlend, nicht anfechtbar; bei Ablehnung ist in der folgenden Hauptversammlung eine überprüfte
    Politik vorzulegen.
    * @key p78b/abs1/satz2
    * @key p78b/abs1/satz3
    * @key p78b/abs2/satz2 -/
def wirkung78b (tag : Datum) (boersennotiert angenommen : Bool) : Option Wirkung78b :=
  nurBoersennotiert boersennotiert (giltAb beginn78a tag ⟨false, false, !angenommen⟩)

/-- **§ 78b Abs 2 Satz 1 mit § 78a Abs 8:** Entlohnt werden darf nur nach einer Politik, die der Hauptversammlung zur Abstimmung vorgelegt wurde, und
    entsprechend ihr (auch nach einer abgelehnten, siehe Wortlautfragen). Abweichen darf die Gesellschaft nur nach `abweichungZulaessig78a`: Ist die
    Abweichung zulässig, steht § 78b Abs 2 nicht entgegen (`nichtGeregelt`). Nicht börsennotiert: `nichtGeregelt`.
    * @key p78b/abs2/satz1 -/
def zahlungZulaessig78b (tag : Datum) (boersennotiert vorgelegt entsprichtPolitik vorgehenBeschrieben teilFestgelegt voruebergehend : Bool)
    (notwendigFuerEntwicklungOderRentabilitaet : Wertung) : Option Ausgang :=
  (abweichungZulaessig78a tag boersennotiert vorgehenBeschrieben teilFestgelegt voruebergehend notwendigFuerEntwicklungOderRentabilitaet).map
    (fun abweichung =>
      if !boersennotiert then .nichtGeregelt
      else if !vorgelegt then .ausgeschlossen
      else if entsprichtPolitik then .nichtGeregelt
      else match abweichung with
        | .besteht => .nichtGeregelt
        | .offen => .offen
        | _ => .ausgeschlossen)

/-- **§ 78b Abs 3:** Spätester Tag der Veröffentlichung: der zweite Werktag nach der Hauptversammlung (`AktG.FormKonzern.werktag13`; Tage vor
    2000 sind nicht zählbar: `none`). Nur börsennotiert.
    * @key p78b/abs3 -/
def veroeffentlichungsfrist78b (boersennotiert : Bool) (hauptversammlung : Datum) : Option Datum :=
  let keinWerktag : Tag → Bool := fun t => werktag13 argKalender (Datum.ofTag t) != some true
  let naechster : Tag → Tag := fun t => verschiebeP keinWerktag 10 (t + 1)
  nurBoersennotiert boersennotiert
    (giltAb beginn78a hauptversammlung (Datum.ofTag (naechster (naechster hauptversammlung.toTag))))

/-- Was bei der Veröffentlichung fehlen kann. -/
inductive Mangel78b where
  /-- Nach der Frist. -/
  | verspaetet
  /-- Ohne Datum oder Ergebnis der Abstimmung. -/
  | ohneDatumOderErgebnis
  /-- Nicht auf der im Firmenbuch eingetragenen Internetseite. -/
  | falscheStelle
  /-- Nicht kostenfrei. -/
  | nichtKostenfrei
  /-- Vor Ende der Gültigkeit entfernt. -/
  | vorEndeEntfernt
  deriving DecidableEq, Repr

/-- Eine Veröffentlichung der Politik. -/
structure Veroeffentlichung78b where
  boersennotiert : Bool
  hauptversammlung : Datum
  veroeffentlichtAm : Datum
  mitDatumUndErgebnis : Bool
  eingetrageneSeite : Bool
  kostenfrei : Bool
  bleibtBisEndeDerGueltigkeit : Bool
  deriving DecidableEq, Repr

/-- **§ 78b Abs 3:** Mängel der Veröffentlichung.
    * @key p78b/abs3 -/
def maengelVeroeffentlichung78b (v : Veroeffentlichung78b) : Option (List Mangel78b) :=
  (veroeffentlichungsfrist78b v.boersennotiert v.hauptversammlung).map (fun frist =>
    (if Datum.lt frist v.veroeffentlichtAm then [.verspaetet] else [])
    ++ (if v.mitDatumUndErgebnis then [] else [.ohneDatumOderErgebnis])
    ++ (if v.eingetrageneSeite then [] else [.falscheStelle])
    ++ (if v.kostenfrei then [] else [.nichtKostenfrei])
    ++ (if v.bleibtBisEndeDerGueltigkeit then [] else [.vorEndeEntfernt]))

/-! ## Vergütungsbericht (§§ 78c, 78d) -/

/-- Die Angaben des Vergütungsberichts. -/
inductive Angabe78c where
  /-- Bericht selbst, klar und verständlich (Abs 1 Satz 1). -/
  | bericht
  /-- Überblick über die Vergütung der aktuellen und ehemaligen Mitglieder samt aller Vorteile (Abs 1 Satz 2). -/
  | ueberblick
  /-- Gesamtvergütung nach Bestandteilen und Anteilen, Erläuterung (Abs 2 Z 1). -/
  | gesamtverguetung
  /-- Jährliche Veränderung der Vergütung, des Erfolgs und der Löhne über fünf Jahre (Abs 2 Z 2). -/
  | fuenfjahresvergleich
  /-- Vergütung von verbundenen Unternehmen (Abs 2 Z 3). -/
  | verbundeneUnternehmen
  /-- Aktien und Optionen samt Ausübungsbedingungen (Abs 2 Z 4). -/
  | aktienOptionen
  /-- Rückforderung variabler Bestandteile (Abs 2 Z 5). -/
  | rueckforderung
  /-- Abweichungen vom Verfahren und von der Politik (Abs 2 Z 6). -/
  | abweichungen
  deriving DecidableEq, Repr

/-- Verlangt werden der Bericht, der Überblick (Abs 1 Satz 2) und die Angaben Z 1 und Z 2 immer; Z 3 bis Z 6 gegebenenfalls. -/
def verlangt78c (ausVerbundenen aktien rueckforderungMoeglich abweichungGab : Bool) : List Angabe78c :=
  [.bericht, .ueberblick, .gesamtverguetung, .fuenfjahresvergleich]
  ++ (if ausVerbundenen then [.verbundeneUnternehmen] else [])
  ++ (if aktien then [.aktienOptionen] else [])
  ++ (if rueckforderungMoeglich then [.rueckforderung] else [])
  ++ (if abweichungGab then [.abweichungen] else [])

/-- **§ 78c Abs 1 und 2:** Fehlende Angaben im Vergütungsbericht einer börsennotierten Gesellschaft.
    * @key p78c/abs1/satz1
    * @key p78c/abs1/satz2
    * @key p78c/abs2/satz1
    * @key p78c/abs2/z1
    * @key p78c/abs2/z2
    * @key p78c/abs2/z3
    * @key p78c/abs2/z4
    * @key p78c/abs2/z5
    * @key p78c/abs2/z6 -/
def fehlendeAngaben78c (tag : Datum) (boersennotiert : Bool) (ausVerbundenen aktien rueckforderungMoeglich abweichungGab : Bool)
    (vorhanden : List Angabe78c) : Option (List Angabe78c) :=
  giltAb beginn78a tag
    (if !boersennotiert then []
     else (verlangt78c ausVerbundenen aktien rueckforderungMoeglich abweichungGab).filter (fun a => !vorhanden.contains a))

/-- Art der Daten über ein Vorstandsmitglied. -/
inductive Datenart78c where
  /-- Besondere Kategorien (Art 9 Abs 1 DSGVO). -/
  | besondereKategorie
  /-- Familiensituation. -/
  | familiensituation
  /-- Sonstige personenbezogene Daten zur Vergütung. -/
  | sonstige
  deriving DecidableEq, Repr

/-- **§ 78c Abs 3:** Besondere Kategorien und Daten zur Familiensituation dürfen nicht in den Bericht.
    * @key p78c/abs3 -/
def datenErlaubt78c (tag : Datum) (boersennotiert : Bool) (art : Datenart78c) : Option Bool :=
  nurBoersennotiert boersennotiert (giltAb beginn78a tag (art == .sonstige))

/-- **§ 78c Abs 4 Satz 2:** Nach zehn Jahren ab Veröffentlichung dürfen die personenbezogenen Daten nicht mehr öffentlich zugänglich sein, außer ein
    sektorspezifischer Rechtsakt der EU verlangt länger (`laengereFristBis`).
    * @key p78c/abs4/satz2 -/
def datenNochOeffentlich78c (tag veroeffentlichtAm : Datum) (boersennotiert : Bool) (laengereFristBis : Option Datum) : Option Bool :=
  let ende := veroeffentlichtAm.plusJahre 10
  nurBoersennotiert boersennotiert (giltAb beginn78a tag
    (match laengereFristBis with
     | some b => !Datum.lt (if Datum.lt ende b then b else ende) tag
     | none => !Datum.lt ende tag))

/-- **§ 78d Abs 1 Satz 1 und Abs 2 Satz 1:** Ist die Art der Vorlage zulässig? Abstimmung immer; nur Erörterung als eigener Tagesordnungspunkt nur
    bei kleinen und mittleren Unternehmen. Erstanwendung in Geschäftsjahren nach dem 10. Juni 2020. Nicht börsennotiert: `nichtGeregelt`.
    * @key p78d/abs1/satz1
    * @key p78d/abs2/satz1
    * @key p262/abs41/satz4 -/
def vorlage78d (gjBeginn : Datum) (boersennotiert kmu : Bool) (nurEroerterung eigenerTagesordnungspunkt : Bool) : Option Ausgang :=
  if !Datum.lt ⟨2020, 6, 10⟩ gjBeginn then none
  else some
    (if !boersennotiert then .nichtGeregelt
     else if !nurEroerterung then .besteht
     else if kmu && eigenerTagesordnungspunkt then .besteht else .ausgeschlossen)

/-- Ist die Gesellschaft klein oder mittel nach § 221 Abs 1 und 2 UGB? Ohne Abs 3 (öffentliches Interesse), siehe Spannungen. -/
def kmu78d (m : AustrianLawLean.UGB.Rechnungslegung.Merkmale) : Bool :=
  AustrianLawLean.UGB.Rechnungslegung.klasse { m with oeffentlichesInteresse := false } != .gross

/-- Die Wirkung der Befassung der Hauptversammlung mit dem Bericht. -/
structure Wirkung78d where
  /-- Bindet? -/
  bindend : Bool
  /-- Anfechtbar? -/
  anfechtbar : Bool
  /-- Muss der nächste Bericht darlegen, wie Ergebnis oder Erörterung berücksichtigt wurden? -/
  imNaechstenBerichtDarzulegen : Bool
  deriving DecidableEq, Repr

/-- **§ 78d Abs 1 Satz 2 bis 4 und Abs 2 Satz 2:** Nicht bindend, nicht anfechtbar; der nächste Bericht legt die Berücksichtigung dar, ob abgestimmt
    oder nur erörtert wurde.
    * @key p78d/abs1/satz2
    * @key p78d/abs1/satz3
    * @key p78d/abs1/satz4
    * @key p78d/abs2/satz2 -/
def wirkung78d (tag : Datum) (boersennotiert : Bool) : Option Wirkung78d :=
  nurBoersennotiert boersennotiert (giltAb beginn78a tag ⟨false, false, true⟩)

/-! ## Veröffentlichung des Berichts (§ 78e) -/

/-- Darf oder muss der Bericht am `tag` abrufbar sein? -/
inductive Zugang78e where
  /-- Er muss abrufbar sein. -/
  | pflicht
  /-- Er darf länger abrufbar sein (Entscheidung des Vorstands, ohne personenbezogene Daten). -/
  | erlaubt
  /-- Keine Grundlage für die Veröffentlichung. -/
  | nicht
  deriving DecidableEq, Repr

/-- **§ 78e Abs 1:** Zehn Jahre lang kostenfrei öffentlich; danach nur, wenn der Vorstand es entscheidet und keine personenbezogenen Daten von
    Vorstand und Aufsichtsrat mehr enthalten sind.
    * @key p78e/abs1/satz1
    * @key p78e/abs1/satz2 -/
def zugang78e (tag veroeffentlichtAm : Datum) (boersennotiert vorstandVerlaengert ohnePersonenbezogeneDaten : Bool) : Option Zugang78e :=
  nurBoersennotiert boersennotiert (giltAb beginn78a tag
    (if !Datum.lt (veroeffentlichtAm.plusJahre 10) tag then .pflicht
     else if vorstandVerlaengert && ohnePersonenbezogeneDaten then .erlaubt
     else .nicht))

/-- **§ 78e Abs 3:** Der Bericht ist nicht zum Firmenbuch einzureichen (bis zum 9. Jänner 2030; danach `none`, § 262 Abs 49).
    * @key p78e/abs3 -/
def zumFirmenbuchEinzureichen78e (tag : Datum) (boersennotiert : Bool) : Option Bool :=
  if Datum.lt ⟨2030, 1, 9⟩ tag then none else nurBoersennotiert boersennotiert (giltAb beginn78a tag false)

/-! ## Sätze und Beispiele -/

private def heute : Datum := ⟨2026, 12, 24⟩

/-- Die Abstimmung bindet nie und ist nicht anfechtbar; nur die Ablehnung verlangt eine überprüfte Politik. -/
theorem abstimmung78b_empfehlend (tag : Datum) (bn ang : Bool) (w : Wirkung78b) (h : wirkung78b tag bn ang = some w) :
    w.bindend = false ∧ w.anfechtbar = false ∧ w.ueberprueftVorzulegen = !ang := by
  unfold wirkung78b nurBoersennotiert giltAb at h
  split at h
  · split at h
    · cases h
    · cases h; exact ⟨rfl, rfl, rfl⟩
  · cases h

/-- Angemessenheit: ein Nein genügt, offen bleibt offen, ältere Vereinbarungen ohne Antwort. -/
theorem angemessen78_beispiele :
    angemessen78 heute ⟨2020, 1, 1⟩ .gesamtbezuege ⟨.ja, .ja, .ja, .ja⟩ = some .ja ∧
    angemessen78 heute ⟨2020, 1, 1⟩ .gesamtbezuege ⟨.ja, .nein, .ja, .ja⟩ = some .nein ∧
    angemessen78 heute ⟨2020, 1, 1⟩ .gesamtbezuege ⟨.ja, .ja, .ja, .nein⟩ = some .nein ∧
    angemessen78 heute ⟨2020, 1, 1⟩ .versorgung ⟨.ja, .ja, .ja, .nein⟩ = some .offen ∧
    angemessen78 heute ⟨2020, 1, 1⟩ .gesamtbezuege ⟨.ja, .ja, .offen, .ja⟩ = some .offen ∧
    angemessen78 heute ⟨2012, 8, 31⟩ .gesamtbezuege ⟨.ja, .ja, .ja, .ja⟩ = none ∧
    angemessen78 heute ⟨2012, 9, 1⟩ .gesamtbezuege ⟨.ja, .ja, .ja, .ja⟩ = some .ja ∧
    angemessen78 ⟨2012, 6, 30⟩ ⟨2012, 9, 1⟩ .gesamtbezuege ⟨.ja, .ja, .ja, .ja⟩ = none := by decide

/-- 10 000 Euro monatlich, 36 Restmonate: höchstens 240 000 Euro; kürzere Restlaufzeit bleibt; ohne Insolvenz kein Deckel. -/
theorem insolvenz78_beispiele :
    ersatzGrenze78 heute true true 1000000 36 = some (.hoechstens 24000000) ∧
    ersatzGrenze78 heute true true 1000000 12 = some (.hoechstens 12000000) ∧
    ersatzGrenze78 heute true true 1000000 24 = some (.hoechstens 24000000) ∧
    ersatzGrenze78 heute false true 1000000 36 = some .nichtAnwendbar ∧
    ersatzGrenze78 heute true false 1000000 36 = some .nichtAnwendbar := by decide

/-- Fehlende Angaben und Abweichung von der Politik. -/
theorem inhalt78a_beispiele :
    fehlendeAngaben78a heute ⟨true, false, false, false, false⟩ [] =
      some [.politik, .strategie, .bestandteile, .arbeitnehmerbedingungen, .vertragsbedingungen, .verfahren] ∧
    fehlendeAngaben78a heute ⟨false, true, true, true, true⟩ [] = some [] ∧
    fehlendeAngaben78a heute ⟨true, true, false, false, false⟩ [.politik, .strategie, .bestandteile, .arbeitnehmerbedingungen, .vertragsbedingungen, .verfahren] =
      some [.kriterien, .kriterienMethode, .wartefristenRueckforderung] ∧
    fehlendeAngaben78a heute ⟨true, false, true, true, true⟩ [.politik, .strategie, .bestandteile, .arbeitnehmerbedingungen, .vertragsbedingungen, .verfahren] =
      some [.aktienFristen, .ausschuss, .aenderungen] ∧
    abweichungZulaessig78a heute true true true true .ja = some .besteht ∧
    abweichungZulaessig78a heute true false true true .ja = some .ausgeschlossen ∧
    abweichungZulaessig78a heute true true false true .ja = some .ausgeschlossen ∧
    abweichungZulaessig78a heute true true true false .ja = some .ausgeschlossen ∧
    abweichungZulaessig78a heute true true true true .nein = some .ausgeschlossen ∧
    abweichungZulaessig78a heute true true true true .offen = some .offen := by decide

/-- Alle vier Jahre: 2021 zuletzt, 2024 noch nicht, 2025 fällig; wesentliche Änderung sofort. -/
theorem politik78b_beispiele :
    abstimmungFaellig78b true ⟨2024, 1, 1⟩ (some 2021) .nein = some .nein ∧
    abstimmungFaellig78b true ⟨2025, 1, 1⟩ (some 2021) .nein = some .ja ∧
    abstimmungFaellig78b true ⟨2026, 1, 1⟩ (some 2021) .nein = some .ja ∧
    abstimmungFaellig78b true ⟨2023, 1, 1⟩ (some 2021) .ja = some .ja ∧
    abstimmungFaellig78b true ⟨2023, 1, 1⟩ (some 2021) .offen = some .offen ∧
    abstimmungFaellig78b true ⟨2020, 1, 1⟩ none .nein = some .ja ∧
    abstimmungFaellig78b true ⟨2019, 1, 1⟩ none .nein = none ∧
    zahlungZulaessig78b heute true true true false false false .nein = some .nichtGeregelt ∧
    zahlungZulaessig78b heute true false true true true true .ja = some .ausgeschlossen ∧
    zahlungZulaessig78b heute true true false false false false .nein = some .ausgeschlossen := by decide

set_option maxRecDepth 40000 in
/-- Zweiter Werktag: Hauptversammlung an einem Freitag (Samstag, Sonntag zählen nicht), vor Weihnachten, an einem Mittwoch. -/
theorem frist78b_beispiele :
    veroeffentlichungsfrist78b true ⟨2026, 5, 22⟩ = some ⟨2026, 5, 27⟩ ∧
    veroeffentlichungsfrist78b true ⟨2026, 12, 23⟩ = some ⟨2026, 12, 28⟩ ∧
    veroeffentlichungsfrist78b true ⟨2026, 6, 10⟩ = some ⟨2026, 6, 12⟩ ∧
    maengelVeroeffentlichung78b ⟨true, ⟨2026, 6, 10⟩, ⟨2026, 6, 12⟩, true, true, true, true⟩ = some [] ∧
    maengelVeroeffentlichung78b ⟨true, ⟨2026, 6, 10⟩, ⟨2026, 6, 15⟩, false, false, false, false⟩ =
      some [.verspaetet, .ohneDatumOderErgebnis, .falscheStelle, .nichtKostenfrei, .vorEndeEntfernt] := by decide

/-- Vergütungsbericht: fehlende Angaben, Datenverbot und Zehnjahresgrenze. -/
theorem bericht78c_beispiele :
    fehlendeAngaben78c heute true false false false false [] = some [.bericht, .ueberblick, .gesamtverguetung, .fuenfjahresvergleich] ∧
    fehlendeAngaben78c heute true true true true true [.bericht, .ueberblick, .gesamtverguetung, .fuenfjahresvergleich] =
      some [.verbundeneUnternehmen, .aktienOptionen, .rueckforderung, .abweichungen] ∧
    fehlendeAngaben78c heute false true true true true [] = some [] ∧
    datenErlaubt78c heute true .besondereKategorie = some false ∧
    datenErlaubt78c heute true .familiensituation = some false ∧
    datenErlaubt78c heute true .sonstige = some true ∧
    datenNochOeffentlich78c ⟨2030, 6, 15⟩ ⟨2020, 6, 15⟩ true none = some true ∧
    datenNochOeffentlich78c ⟨2030, 6, 16⟩ ⟨2020, 6, 15⟩ true none = some false ∧
    datenNochOeffentlich78c ⟨2030, 6, 16⟩ ⟨2020, 6, 15⟩ true (some ⟨2035, 1, 1⟩) = some true := by decide

/-- Zehn Jahre Pflicht, danach nur ohne personenbezogene Daten; Firmenbuch nie bis 9. Jänner 2030. -/
theorem bericht78e_beispiele :
    zugang78e ⟨2030, 6, 15⟩ ⟨2020, 6, 15⟩ true false false = some .pflicht ∧
    zugang78e ⟨2030, 6, 16⟩ ⟨2020, 6, 15⟩ true false false = some .nicht ∧
    zugang78e ⟨2030, 6, 16⟩ ⟨2020, 6, 15⟩ true true true = some .erlaubt ∧
    zugang78e ⟨2030, 6, 16⟩ ⟨2020, 6, 15⟩ true true false = some .nicht ∧
    zumFirmenbuchEinzureichen78e heute true = some false ∧
    zumFirmenbuchEinzureichen78e ⟨2030, 1, 10⟩ true = none := by decide

/-- Kleine und mittlere dürfen erörtern, große nicht; die Wirkung bleibt unverbindlich. -/
theorem vorlage78d_beispiele :
    vorlage78d ⟨2026, 1, 1⟩ true true true true = some .besteht ∧
    vorlage78d ⟨2026, 1, 1⟩ true false true true = some .ausgeschlossen ∧
    vorlage78d ⟨2026, 1, 1⟩ true true true false = some .ausgeschlossen ∧
    vorlage78d ⟨2026, 1, 1⟩ true false false false = some .besteht ∧
    vorlage78d ⟨2020, 1, 1⟩ true true true true = none ∧
    wirkung78d heute true = some ⟨false, false, true⟩ ∧
    kmu78d { bilanzsumme := 0, umsatz := 0, arbeitnehmer := 10, oeffentlichesInteresse := true } = true ∧
    kmu78d { bilanzsumme := 100000000000, umsatz := 100000000000, arbeitnehmer := 1000 } = false := by decide

/-! ## Grenztage und Grenzfälle -/

/-- Beginn der §§ 78, 78a bis 78e und Ende des § 78e Abs 3. -/
theorem grenztage78 :
    (angemessen78 ⟨2012, 6, 30⟩ ⟨2013, 1, 1⟩ .gesamtbezuege ⟨.ja, .ja, .ja, .ja⟩).isNone ∧
    (angemessen78 ⟨2012, 7, 1⟩ ⟨2013, 1, 1⟩ .gesamtbezuege ⟨.ja, .ja, .ja, .ja⟩).isSome ∧
    (ersatzGrenze78 ⟨2012, 6, 30⟩ true true 1000 36).isNone ∧
    (ersatzGrenze78 ⟨2012, 7, 1⟩ true true 1000 36).isSome ∧
    (wirkung78b ⟨2019, 6, 9⟩ true true).isNone ∧
    (wirkung78b ⟨2019, 6, 10⟩ true true).isSome ∧
    (abstimmungFaellig78b true ⟨2019, 6, 10⟩ none .nein).isNone ∧
    (abstimmungFaellig78b true ⟨2019, 6, 11⟩ none .nein).isSome ∧
    (vorlage78d ⟨2020, 6, 10⟩ true true true true).isNone ∧
    (vorlage78d ⟨2020, 6, 11⟩ true true true true).isSome ∧
    (zumFirmenbuchEinzureichen78e ⟨2030, 1, 9⟩ true).isSome ∧
    (zumFirmenbuchEinzureichen78e ⟨2030, 1, 10⟩ true).isNone := by decide

/-- Zehn Jahre ab Veröffentlichung: am letzten Tag noch zugänglich, auch bei einer gleich langen Frist des Unionsrechts. -/
theorem daten78c_letzter_tag :
    datenNochOeffentlich78c ⟨2030, 3, 1⟩ ⟨2020, 3, 1⟩ true none = some true ∧
    datenNochOeffentlich78c ⟨2030, 3, 2⟩ ⟨2020, 3, 1⟩ true none = some false ∧
    datenNochOeffentlich78c ⟨2030, 3, 1⟩ ⟨2020, 3, 1⟩ true (some ⟨2030, 3, 1⟩) = some true ∧
    datenNochOeffentlich78c ⟨2035, 1, 1⟩ ⟨2020, 3, 1⟩ true (some ⟨2035, 1, 1⟩) = some true := by decide

/-- Nicht börsennotierte Gesellschaft: keine Vergütungspolitik, keine Aussage (weder Verbot noch Pflicht). -/
theorem nicht_boersennotiert_78a_bis_e :
    zahlungZulaessig78b heute false false false false false false .nein = some .nichtGeregelt ∧
    abweichungZulaessig78a heute false true true true .ja = some .nichtGeregelt ∧
    vorlage78d ⟨2026, 1, 1⟩ false false true false = some .nichtGeregelt ∧
    abstimmungFaellig78b false ⟨2026, 1, 1⟩ none .nein = none ∧
    wirkung78b heute false false = none ∧
    veroeffentlichungsfrist78b false ⟨2026, 6, 10⟩ = none ∧
    datenErlaubt78c heute false .familiensituation = none ∧
    datenNochOeffentlich78c ⟨2030, 3, 1⟩ ⟨2020, 3, 1⟩ false none = none ∧
    wirkung78d heute false = none ∧
    zugang78e heute heute false false false = none ∧
    zumFirmenbuchEinzureichen78e heute false = none := by decide

/-- Erlaubte Abweichung (§ 78a Abs 8): Die abweichende Zahlung ist dann nicht ausgeschlossen; ohne die Voraussetzungen schon. -/
theorem abweichung78b_erlaubt :
    zahlungZulaessig78b heute true true false true true true .ja = some .nichtGeregelt ∧
    zahlungZulaessig78b heute true true false true true true .offen = some .offen ∧
    zahlungZulaessig78b heute true true false true true true .nein = some .ausgeschlossen ∧
    zahlungZulaessig78b heute true true false false true true .ja = some .ausgeschlossen ∧
    zahlungZulaessig78b heute true true false true false true .ja = some .ausgeschlossen ∧
    zahlungZulaessig78b heute true true false true true false .ja = some .ausgeschlossen ∧
    zahlungZulaessig78b heute true false false true true true .ja = some .ausgeschlossen := by decide

/-- Der Vergütungsbericht verlangt den Überblick auch ohne ehemalige Mitglieder. -/
theorem bericht78c_ohne_ehemalige :
    fehlendeAngaben78c heute true false false false false [.bericht, .gesamtverguetung, .fuenfjahresvergleich] = some [.ueberblick] := by decide

/-- Versorgungsleistungen: Die zwei Lesarten von ‚sinngemäß‘ gehen nur auseinander, wenn die langfristigen Anreize nicht feststehen. -/
theorem angemessen78_versorgung_lesarten :
    angemessen78 heute ⟨2020, 1, 1⟩ .versorgung ⟨.ja, .ja, .ja, .ja⟩ = some .ja ∧
    angemessen78 heute ⟨2020, 1, 1⟩ .versorgung ⟨.ja, .nein, .ja, .nein⟩ = some .nein ∧
    angemessen78 heute ⟨2020, 1, 1⟩ .versorgung ⟨.ja, .ja, .ja, .offen⟩ = some .offen ∧
    angemessen78 heute ⟨2020, 1, 1⟩ .versorgung ⟨.ja, .ja, .ja, .nein⟩ = some .offen := by decide

end AustrianLawLean.AktG.VorstandBezuege

import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.AVG.Fristen
import AustrianLawLean.WRG.Erloeschen28
import AustrianLawLean.WRG.Zustaendigkeit98
import AustrianLawLean.WRG.Zwangsrechte60

/-!
# Widerstreit, Inhalt der Bewilligung und Baufristen (§§ 109, 111, 111a, 112, 113 WRG)

Fassung: RIS, geltende Fassung vom 26. Dezember 2026, CC BY 4.0, WRG (Gesetzesnummer `10010290`): § 109 (`NOR40191818`), § 111 (`NOR40044153`), § 111a (`NOR40023264`), § 112 (`NOR40151476`), § 113 (`NOR12141227`).

Zitate:
* **§ 109 WRG:**
  * § 109 Abs 1 Satz 1: „Liegen widerstreitende (§ 17), auf entsprechende Entwürfe (§ 103) gestützte Ansuchen um Bewilligung einer Wasserbenutzung vor, dann ist auch auf Antrag eines Bewerbers vorerst darüber zu entscheiden, welchem Vorhaben der Vorzug gebührt.“
  * § 109 Abs 1 Satz 2: „Sind für die Bewilligung der widerstreitenden Vorhaben sachlich verschiedene Behörden zuständig, so obliegt die Entscheidung über die Frage des Vorzuges der Behörde (§§ 98, 99 und 100).“
  * § 109 Abs 2 Satz 1: „Ansuchen, die einer bereits in Behandlung gezogenen Bewerbung widerstreiten (Abs. 1), sind nur dann zu berücksichtigen, wenn sie bis zum Tag der Anberaumung der mündlichen Verhandlung – wenn jedoch das Verfahren gemäß Abs. 1 zunächst auf die Frage des Vorzuges beschränkt war, bis zum Tag der Anberaumung der mündlichen Verhandlung hierüber – bei der Verwaltungsbehörde geltend gemacht werden.“
  * § 109 Abs 2 Satz 2: „Sofern keine mündliche Verhandlung stattfindet, wird auf den Zeitpunkt der Erlassung des Bescheides abgestellt.“
  * § 109 Abs 3 Satz 1: „Als Ansuchen im Sinne der Abs. 1 und 2 gilt auch ein Vorhaben, für welches die Umweltverträglichkeitsprüfung eingeleitet wurde (§ 5 Abs. 3 UVP-G 2000).“
  * § 109 Abs 3 Satz 2: „Sofern in einem solchen Genehmigungsantrag Unterlagen für die Genehmigung nach den wasserrechtlichen Vorschriften fehlen, hat die Behörde – sofern dies nicht gemäß § 5 Abs. 2 UVP-G 2000 erfolgt – dem Projektwerber gemäß § 13 Abs. 3 AVG unverzüglich die Ergänzung des Genehmigungsantrages um die für die Beurteilung des Widerstreits erforderlichen Unterlagen aufzutragen.“
  * § 109 Abs 4: „Entscheidungen gemäß Abs. 1 treten außer Kraft, wenn das Vorhaben, dem der Vorzug gebührt, nicht bewilligt wurde oder ein Erlöschenstatbestand gemäß § 27 Abs. 1 lit. f vorliegt.“
* **§ 111 WRG:**
  * § 111 Abs 1 Satz 1: „Nach Beendigung aller erforderlichen Erhebungen und Verhandlungen hat die Wasserrechtsbehörde, wenn der Antrag nicht als unzulässig abzuweisen ist, über Umfang und Art des Vorhabens und die von ihm zu erfüllenden Auflagen zu erkennen.“
  * § 111 Abs 1 Satz 2: „Der Ausspruch über die Notwendigkeit, den Gegenstand und Umfang von Zwangsrechten (§ 60) hat, wenn dies ohne Verzögerung der Entscheidung über das Vorhaben möglich ist, in demselben Bescheid, sonst mit gesondertem Bescheid zu erfolgen.“
  * § 111 Abs 1 Satz 3: „Alle nach den Bestimmungen dieses Absatzes ergehenden Bescheide sind bei sonstiger Nichtigkeit schriftlich zu erlassen.“
  * § 111 Abs 2 Satz 1: „Das eingeräumte Maß der Wasserbenutzung muß im Bescheide durch eine genaue Beschreibung der zur Wasserführung dienenden Vorrichtungen (Stauwerk, Überfall, Schleusen, Fluder, Kanal, Rohrleitung, Ausgleichsbecken und andere) sowie aller sonst maßgebenden Teile der Anlage, insbesondere der hydromotorischen Einrichtung und Angabe der Gebrauchszeiten, festgesetzt werden.“
  * § 111 Abs 2 Satz 2: „Das Maß der zur Benutzung kommenden Wassermenge ist, soweit tunlich, auch ziffermäßig durch Festsetzung des zulässigen Höchstausmaßes zu begrenzen.“
  * § 111 Abs 2 Satz 3: „Bei Wasserkraftanlagen sind die Rohfallhöhe, die Stationsfallhöhe und die einzubauende Leistung sowie womöglich auch das Jahresarbeitsvermögen anzugeben.“
  * § 111 Abs 3 Satz 1: „Alle im Zuge eines wasserrechtlichen Verfahrens getroffenen Übereinkommen sind auf Antrag der Beteiligten mit Bescheid zu beurkunden.“
  * § 111 Abs 3 Satz 2: „Bilden den Gegenstand des Übereinkommens Rechtsverhältnisse, zu deren Regelung im Entscheidungswege die Wasserrechtsbehörde in Ermangelung eines Übereinkommens zuständig gewesen wäre, findet bei Streitigkeiten über die Auslegung und Rechtswirkungen eines solchen Übereinkommens § 117 sinngemäß Anwendung.“
  * § 111 Abs 4 Satz 1: „Hat sich im Verfahren ergeben, daß die bewilligte Anlage fremden Grund in einem für den Betroffenen unerheblichen Ausmaß in Anspruch nimmt, und ist weder vom Grundeigentümer eine Einwendung erhoben noch von diesem oder vom Bewilligungswerber ein Antrag auf ausdrückliche Einräumung einer Dienstbarkeit nach § 63 lit. b gestellt noch eine ausdrückliche Vereinbarung über die Einräumung einer solchen getroffen worden, so ist mit der Erteilung der wasserrechtlichen Bewilligung die erforderliche Dienstbarkeit im Sinne des § 63 lit. b als eingeräumt anzusehen.“
  * § 111 Abs 4 Satz 2: „Allfällige Entschädigungsansprüche aus diesem Grunde können in Ermangelung einer Übereinkunft binnen Jahresfrist nach Fertigstellung der Anlage geltend gemacht werden (§ 117).“
  * § 111 Abs 5: „Durch Verordnung des Bundesministers für Land- und Forstwirtschaft, Umwelt und Wasserwirtschaft können nähere Bestimmungen über den Inhalt und die Form von Bewilligungsbescheiden getroffen werden.“
* **§ 111a WRG:**
  * § 111a Abs 1 Satz 1: „Bei Vorhaben, die zufolge ihrer Größenordnung nicht von vornherein in allen Einzelheiten überschaubar sind, ist das Verfahren auf Antrag vorerst auf die Beurteilung der grundsätzlichen Zulässigkeit des Vorhabens zu beschränken.“
  * § 111a Abs 1 Satz 2: „Ein derartiger Antrag muß jene Unterlagen enthalten, die zu einer Beurteilung der grundsätzlichen Zulässigkeit des Vorhabens nötig sind.“
  * § 111a Abs 1 Satz 3: „Die Behörde hat durch Bescheid darüber zu erkennen, ob und gegebenenfalls bei Einhaltung welcher Auflagen das Vorhaben grundsätzlich genehmigt wird.“
  * § 111a Abs 1 Satz 4: „In der Grundsatzgenehmigung sind Art und Maß der Wasserbenutzung festzulegen.“
  * § 111a Abs 1 Satz 5: „Darüber hinaus ist abzusprechen, welche Fragen der Detailgenehmigung vorbehalten bleiben und ob zur Verwirklichung des Vorhabens die Einräumung von Zwangsrechten (§ 60) zulässig ist.“
  * § 111a Abs 1 Satz 6: „Über Einwendungen, die sich gegen die grundsätzliche Zulässigkeit des Vorhabens richten, ist im Grundsatzverfahren zu entscheiden.“
  * § 111a Abs 1 Satz 7: „Über sonstige Einwendungen hat die Behörde im Grundsatzverfahren zu entscheiden, soweit dies im Interesse der Zweckmäßigkeit, Raschheit und Kostenersparnis gelegen ist; andernfalls sind diese Einwendungen in das Detailverfahren zu verweisen.“
  * § 111a Abs 2 Satz 1: „Auf der Grundlage der Grundsatzgenehmigung hat die Behörde über die Detailprojekte nach Vorlage der hiefür erforderlichen weiteren Unterlagen und Durchführung einer allfälligen Verhandlung im Detailverfahren zu erkennen.“
  * § 111a Abs 2 Satz 2: „Dem jeweiligen Detailverfahren sind jene Parteien (§ 102) beizuziehen, die durch den in diesem Verfahren in Rede stehenden Teil des Vorhabens berührt werden.“
  * § 111a Abs 2 Satz 3: „Nach Maßgabe der Grundsatzgenehmigung ist auch im Detailverfahren soweit wie möglich auf einen Ausgleich der widerstreitenden Parteiinteressen hinzuwirken.“
  * § 111a Abs 2 Satz 4: „Über die Begründung und den Umfang von Zwangsrechten (§ 60) sowie über die dafür zu leistenden Entschädigungen hat die Behörde im Detailverfahren abzusprechen.“
  * § 111a Abs 3: „Projektsmodifikationen, die die Grundsatzgenehmigung berühren, können in der Detailgenehmigung vorgenommen werden, wenn sie öffentlichen Interessen und fremden Rechten nicht abträglich sind.“
* **§ 112 WRG:**
  * § 112 Abs 1 Satz 1: „Zugleich mit der Bewilligung sind angemessene Fristen für die Bauvollendung der bewilligten Anlage kalendermäßig zu bestimmen; erforderlichenfalls können auch Teilfristen für wesentliche Anlagenteile festgesetzt und Fristen für den Baubeginn bestimmt werden.“
  * § 112 Abs 1 Satz 2: „Fristverlängerungen, die durch das Beschwerdeverfahren vor den Verwaltungsgerichten notwendig werden, sind von Amts wegen vorzunehmen.“
  * § 112 Abs 1 Satz 3: „Die Nichteinhaltung solcher Fristen hat bei Wasserbenutzungsanlagen das Erlöschen des Wasserbenutzungsrechtes (§ 27 Abs. 1 lit. f) zur Folge, sofern nicht die Wasserrechtsbehörde gemäß § 121 Abs. 1, letzter Satz, hievon absieht.“
  * § 112 Abs 2 Satz 1: „Die Wasserrechtsbehörde kann aus triftigen Gründen diese Fristen verlängern, wenn vor ihrem Ablauf darum angesucht wird; die vorherige Anhörung der Parteien ist nicht erforderlich.“
  * § 112 Abs 2 Satz 2: „Wird das Ansuchen rechtzeitig gestellt, dann ist der Ablauf der Frist bis zur Entscheidung der Verwaltungsbehörde über den Verlängerungsantrag gehemmt.“
  * § 112 Abs 2 Satz 3: „Wird gegen die Abweisung des Verlängerungsantrages das Verwaltungsgericht, der Verwaltungsgerichtshof oder der Verfassungsgerichtshof angerufen, wird der Ablauf der Frist bis zur Entscheidung dieser Gerichte verlängert.“
  * § 112 Abs 2 Satz 4: „Wird ein Vorhaben während der Ausführung geändert, sind im hierüber ergehenden Bewilligungsbescheid die Baufristen soweit erforderlich neu zu bestimmen.“
  * § 112 Abs 3 Satz 1: „Die Festsetzung oder Verlängerung von Bauvollendungsfristen darf 15 Jahre ab Rechtskraft der Bewilligung des Vorhabens nicht übersteigen.“
  * § 112 Abs 3 Satz 2: „Bei Vorhaben nach § 111a beginnt diese Frist erst mit Rechtskraft der letzten erforderlichen Detailgenehmigung.“
  * § 112 Abs 4 Satz 1: „Bei Erteilung einer Grundsatzbewilligung (§ 111a Abs. 1) sind auch Fristen für die Vorlage verhandlungsreifer Detailentwürfe festzusetzen, die gleichfalls aus triftigen Gründen verlängert werden können.“
  * § 112 Abs 4 Satz 2: „Durch den fruchtlosen Ablauf dieser Fristen tritt die Grundsatzbewilligung außer Kraft.“
  * § 112 Abs 5: „Wurde die Bestimmung der in den Abs. 1 und 3 bezeichneten Fristen unterlassen, so kann der Bescheid jederzeit entsprechend ergänzt werden.“
  * § 112 Abs 6 Satz 1: „Den Baubeginn und die Bauvollendung der ganzen Anlage oder wesentlicher Anlageteile (Abs. 1) hat der Unternehmer der Wasserrechtsbehörde anzuzeigen.“
  * § 112 Abs 6 Satz 2: „Erst nach der Anzeige über die Bauvollendung ist er berechtigt, mit dem Betriebe zu beginnen.“
  * § 112 Abs 6 Satz 3: „Die wasserrechtliche Bewilligung kann aber erforderlichenfalls auch an die Bedingung geknüpft werden, daß mit dem Betrieb erst nach Durchführung der behördlichen Überprüfung (§ 121) begonnen werden darf.“
* **§ 113 WRG:**
  * § 113 Satz 1: „Werden von Parteien privatrechtliche Einwendungen gegen das Vorhaben vorgebracht, hat die Behörde auf eine Einigung hinzuwirken; die etwa herbeigeführte Einigung ist mit Bescheid zu beurkunden.“
  * § 113 Satz 2: „Im übrigen ist die Partei mit solchen Vorbringen auf den Zivilrechtsweg zu verweisen.“
Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 26. Dezember 2026 im RIS (Justiz und VwGH, Normsuche); gelesen:
* VwGH Ra 2021/07/0002 (`ECLI:AT:VWGH:2023:RA2021070002.L05`): Widerstreit gibt es nur zwischen Wasserbenutzungen.
* VwGH Ra 2021/07/0097 (`ECLI:AT:VWGH:2022:RA2021070097.L02`): neue Projekte nur bis zur Anberaumung der Verhandlung.
* VwGH Ro 2025/07/0006 (`ECLI:AT:VWGH:2026:RO2025070006.J07`): Der Eingriff in die private Wassernutzung nach § 5 Abs 2 ist kein Eingriff in fremden Grund; § 111 Abs 4 gilt dafür nicht, es braucht Zustimmung oder Zwangsrecht.
* VwGH Ro 2025/07/0006 (`ECLI:AT:VWGH:2026:RO2025070006.J23`): § 111 Abs 4 ist keine zwangsweise Begründung, sondern stillschweigende Zustimmung durch das Unterlassen rechtzeitiger Einwendungen.
* VwGH Ro 2025/07/0006 (`ECLI:AT:VWGH:2026:RO2025070006.J24`): Die Rechtsfolge tritt mit der Bewilligung ein, ein Ausspruch ist nicht nötig; vollstreckbar ist er nur bei eindeutiger Bestimmung.
* VwGH Ro 2025/07/0006 (`ECLI:AT:VWGH:2026:RO2025070006.J26`): Der Rechtsverlust bindet, anders als die Präklusion nach § 42 AVG, auch in späteren Verfahren.
* VwGH Ra 2025/07/0057 (`ECLI:AT:VWGH:2025:RA2025070057.L01`): Fristen nach § 112 betreffen nur Behörde und Konsensträger, nicht Dritte.
* VwGH Ra 2022/07/0043 (`ECLI:AT:VWGH:2023:RA2022070043.L06`): Die Verlängerung liegt im Ermessen; triftige Gründe sind nötig, aber nicht hinreichend.
* VwGH Ro 2016/07/0013 (`ECLI:AT:VWGH:2017:RO2016070013.J01`): § 112 Abs 2 betrifft nur Baubeginn und Bauvollendung.
* OGH RS0045814, RS0053061, RS0045920: Übereinkommen und Gerichtsweg (§ 111 Abs 3, § 117 Abs 7).

## Spannungen

### vorzugsbehoerde
**Art:** Wortlautfrage in § 109 Abs 1 Satz 2
§ 109 Abs 1 Satz 2 weist die Vorzugsfrage »der Behörde (§§ 98, 99 und 100)« zu, ohne zu sagen, welcher. Nach § 101 Abs 2 ist bei sachlich verschiedenen Behörden die übergeordnete zuständig (auch bei Widerstreit); so rechnet das Modell.

**Wortlautfragen ohne eigenen Rechtssatz:**
* § 112 Abs 1: Die Nichteinhaltung hat das Erlöschen nur bei Wasserbenutzungsanlagen zur Folge; das passt zu `WRG.Erloeschen28` (Baufrist versäumt), der diesen Vorbehalt nicht eigens führt.

## Annahmen

* Ob Gründe triftig sind, ein Interesse unerheblich oder eine Vereinbarung getroffen ist, gibt der Aufrufer als Wertung an.
* Die Jahresfrist des § 111 Abs 4 rechnet `WRG.Zwangsrechte60.fristgerecht` (Wochenende, Feiertage, Postlauf, Frühjahr 2020); der Antrag am Tag nach einem freien Ende ist rechtzeitig, weil beide Lesarten (§ 33 Abs 2 AVG, Art 5 EuFrÜb) gleich ausgehen.
* Die Verlängerung nach § 112 Abs 2 ist ‚vor Ablauf‘ anzusuchen: Ob sich ein Ablauf an einem freien Tag verschiebt, ist nicht entschieden (dazwischen `offen`); der Postlauf allein ergibt `offen`, ebenso ein Ablauf vom 22. März bis 30. April 2020.
* Vorhaben nach § 111a: Ohne Rechtskraft der letzten Detailgenehmigung hat die 15-Jahres-Frist nicht begonnen.

## Befunde

* **Befund in Alltagssprache (`wrg_dienstbarkeit_nur_alle`):** Die Dienstbarkeit für eine Leitung oder Anlage über fremden Grund gilt nur dann von selbst als eingeräumt, wenn alle Voraussetzungen vorliegen: unerheblich, keine Einwendung, kein Antrag, keine Vereinbarung.
* **Befund in Alltagssprache (`wrg_112_verlaengerung_vor_ablauf`):** Eine Baufrist kann nur verlängert werden, wenn vor ihrem Ablauf darum angesucht wird; ein Anspruch darauf besteht auch dann nicht.
* **Befund in Alltagssprache (`wrg_112_erloeschen_mit_absehen`):** Wer die Baufrist bei einer Wasserbenutzungsanlage versäumt, verliert das Wasserrecht, außer die Behörde sieht bei der Überprüfung davon ab.

## Nicht modelliert

Die Ergänzung der Unterlagen im UVP-Verfahren, der Inhalt des Bescheids im Einzelnen, Verordnungen und die reinen Anzeigepflichten.

@nicht-modelliert 10010290/p109/abs3/satz2: Ergänzungsauftrag der Behörde im UVP-Verfahren, Verfahrensanordnung
@nicht-modelliert 10010290/p111/abs1/satz1: Entscheidung über Umfang, Art und Auflagen, ohne eigene Bedingung
@nicht-modelliert 10010290/p111/abs2/satz1: Inhalt des Bescheids (Maß der Wasserbenutzung), Katalog
@nicht-modelliert 10010290/p111/abs2/satz2: Inhalt des Bescheids
@nicht-modelliert 10010290/p111/abs2/satz3: Inhalt des Bescheids bei Kraftanlagen
@nicht-modelliert 10010290/p111/abs3/satz2: Verweis auf § 117 (Gericht); siehe AnzeigeEntschaedigung114
@nicht-modelliert 10010290/p112/abs1/satz2: Verlängerung von Amts wegen, reine Anordnung
@nicht-modelliert 10010290/p111/abs3/satz1: Beurkundung auf Antrag, reine Rechtsfolge
@nicht-modelliert 10010290/p111/abs5: Verordnungsermächtigung
@nicht-modelliert 10010290/p111a/abs1/satz2: Unterlagen des Antrags
@nicht-modelliert 10010290/p111a/abs1/satz3: Inhalt des Grundsatzbescheids
@nicht-modelliert 10010290/p111a/abs1/satz4: Inhalt des Grundsatzbescheids
@nicht-modelliert 10010290/p111a/abs1/satz5: Inhalt des Grundsatzbescheids
@nicht-modelliert 10010290/p111a/abs2/satz1: Ablauf des Detailverfahrens
@nicht-modelliert 10010290/p111a/abs2/satz3: Ausgleich der Parteiinteressen, Programmsatz
@nicht-modelliert 10010290/p111a/abs2/satz4: Zuweisung von Zwangsrechten und Entschädigung ins Detailverfahren
@nicht-modelliert 10010290/p112/abs4/satz1: Frist für Detailentwürfe, Anordnung im Bescheid
@nicht-modelliert 10010290/p112/abs5: jederzeitige Ergänzung, reines Verfahrensrecht
@nicht-modelliert 10010290/p112/abs6/satz1: Anzeigepflicht ohne eigene Rechtsfolge

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 109 bis 113 WRG: Widerstreit, Dienstbarkeit, Baufristen | `wrg_dienstbarkeit_nur_alle`, `wrg_112_verlaengerung_vor_ablauf`, `wrg_112_erloeschen_mit_absehen`

set_option autoImplicit false

namespace AustrianLawLean.WRG.Bewilligung109

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)
open AustrianLawLean.WRG.Zustaendigkeit98 (Behoerde zustaendigBeiMehreren)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder nicht ofBool)

/-- **§ 109 Abs 1 Satz 1:** Vorab über den Vorzug ist zu entscheiden, wenn widerstreitende, auf Entwürfe gestützte Ansuchen vorliegen; auf Antrag eines
    Bewerbers jedenfalls vorerst. Die Frage, ob ohne Antrag, lässt das Modell beim Antrag stehen.
    @key p109/abs1/satz1 -/
def vorzugVorab (widerstreitend aufEntwuerfenGestuetzt antragEinesBewerbers : Wertung) : Wertung :=
  match antragEinesBewerbers with
  | .ja => und widerstreitend aufEntwuerfenGestuetzt
  | _ => .offen

/-- **§ 109 Abs 1 Satz 2 mit § 101 Abs 2:** die Behörde für die Vorzugsfrage bei sachlich verschiedenen Behörden: die übergeordnete.
    @key p109/abs1/satz2 -/
def vorzugsbehoerde (a b : Behoerde) : Option Behoerde := zustaendigBeiMehreren .nein a [b]

/-- Wonach sich die Rechtzeitigkeit einer widerstreitenden Bewerbung richtet (§ 109 Abs 2). -/
inductive Stichtag109 where
  /-- Tag der Anberaumung der mündlichen Verhandlung (bei Beschränkung auf den Vorzug: der Verhandlung darüber). -/
  | anberaumung (tag : Datum)
  /-- Keine Verhandlung: Erlassung des Bescheides. -/
  | keineVerhandlung (erlassung : Datum)

/-- **§ 109 Abs 2:** Eine widerstreitende Bewerbung zählt nur, wenn sie bis zum Stichtag (einschließlich) geltend gemacht wurde.
    @key p109/abs2/satz1
    @key p109/abs2/satz2 -/
def widerstreitRechtzeitig (eingang : Datum) : Stichtag109 → Bool
  | .anberaumung t => Datum.le eingang t
  | .keineVerhandlung e => Datum.le eingang e

/-- **§ 109 Abs 3 Satz 1:** Als Ansuchen gilt auch ein Vorhaben, für das die Umweltverträglichkeitsprüfung eingeleitet wurde.
    @key p109/abs3/satz1 -/
def giltAlsAnsuchen (wasserrechtlichesAnsuchen uvpEingeleitet : Wertung) : Wertung := oder wasserrechtlichesAnsuchen uvpEingeleitet

/-- **§ 109 Abs 4:** Die Vorzugsentscheidung tritt außer Kraft, wenn das bevorzugte Vorhaben nicht bewilligt wurde oder ein Erlöschenstatbestand nach
    § 27 Abs 1 lit f vorliegt.
    @key p109/abs4 -/
def vorzugAusserKraft (nichtBewilligt erloschenNach27f : Wertung) : Wertung := oder nichtBewilligt erloschenNach27f

/-- **Satz (Widerstreit):** Der Tag der Anberaumung zählt noch, der Tag danach nicht. -/
theorem wrg_widerstreit_stichtag :
    widerstreitRechtzeitig ⟨2026, 3, 5⟩ (.anberaumung ⟨2026, 3, 5⟩) = true ∧ widerstreitRechtzeitig ⟨2026, 3, 6⟩ (.anberaumung ⟨2026, 3, 5⟩) = false ∧
    widerstreitRechtzeitig ⟨2026, 3, 6⟩ (.keineVerhandlung ⟨2026, 4, 1⟩) = true ∧
    vorzugsbehoerde .bvb .landeshauptmann = some .landeshauptmann ∧ vorzugVorab .ja .ja .ja = .ja ∧ vorzugVorab .ja .ja .nein = .offen ∧
    giltAlsAnsuchen .nein .ja = .ja ∧ vorzugAusserKraft .ja .nein = .ja ∧ vorzugAusserKraft .nein .nein = .nein := by decide

/-- In welchem Bescheid über Zwangsrechte entschieden wird. -/
inductive Zwangsrechtsbescheid where
  | imBewilligungsbescheid
  | gesondert
  | offen
  deriving DecidableEq, Repr

/-- **§ 111 Abs 1 Satz 2:** Im selben Bescheid, wenn ohne Verzögerung möglich, sonst gesondert.
    @key p111/abs1/satz2 -/
def zwangsrechtsbescheid (ohneVerzoegerungMoeglich : Wertung) : Zwangsrechtsbescheid :=
  match ohneVerzoegerungMoeglich with
  | .ja => .imBewilligungsbescheid
  | .nein => .gesondert
  | .offen => .offen

/-- **§ 111 Abs 1 Satz 3:** Bescheide nach diesem Absatz sind bei sonstiger Nichtigkeit schriftlich zu erlassen.
    @key p111/abs1/satz3 -/
def nichtig (schriftlich : Wertung) : Wertung := nicht schriftlich

/-- Voraussetzungen der Dienstbarkeitsfiktion (§ 111 Abs 4). -/
structure Fiktion where
  fremderGrund : Wertung
  unerheblich : Wertung
  einwendungEigentuemer : Wertung
  antragEigentuemer : Wertung
  antragWerber : Wertung
  ausdruecklicheVereinbarung : Wertung

/-- **§ 111 Abs 4 Satz 1:** Mit der Bewilligung gilt die Dienstbarkeit (§ 63 lit b) als eingeräumt, wenn die Anlage fremden Grund unerheblich beansprucht
    und keine Einwendung, kein Antrag und keine ausdrückliche Vereinbarung vorliegt.
    @key p111/abs4/satz1 -/
def dienstbarkeitFingiert (f : Fiktion) : Wertung :=
  und f.fremderGrund (und f.unerheblich (und (nicht f.einwendungEigentuemer) (und (nicht f.antragEigentuemer)
    (und (nicht f.antragWerber) (nicht f.ausdruecklicheVereinbarung)))))

/-- **Satz (Dienstbarkeit nur bei allen Voraussetzungen):** -/
theorem wrg_dienstbarkeit_nur_alle :
    dienstbarkeitFingiert ⟨.ja, .ja, .nein, .nein, .nein, .nein⟩ = .ja ∧
    dienstbarkeitFingiert ⟨.ja, .nein, .nein, .nein, .nein, .nein⟩ = .nein ∧
    dienstbarkeitFingiert ⟨.ja, .ja, .ja, .nein, .nein, .nein⟩ = .nein ∧
    dienstbarkeitFingiert ⟨.ja, .ja, .nein, .ja, .nein, .nein⟩ = .nein ∧
    dienstbarkeitFingiert ⟨.ja, .ja, .nein, .nein, .ja, .nein⟩ = .nein ∧
    dienstbarkeitFingiert ⟨.ja, .ja, .nein, .nein, .nein, .ja⟩ = .nein ∧
    nichtig .nein = .ja ∧
    zwangsrechtsbescheid .nein = .gesondert := by decide

/-- **§ 111 Abs 4 Satz 2:** Entschädigung mangels Übereinkunft binnen Jahresfrist nach Fertigstellung. `eingelangt`: Tag des Einlangens, `zurPost`: Tag
    der Aufgabe zur Post. Rechnung mit `WRG.Zwangsrechte60.fristgerecht` (freie Tage, Postlauf, Frühjahr 2020, Beginn vor 2000).
    @key p111/abs4/satz2 -/
def entschaedigungRechtzeitig (fertigstellung eingelangt : Datum) (zurPost : Option Datum) : Wertung :=
  AustrianLawLean.WRG.Zwangsrechte60.fristgerecht fertigstellung (fertigstellung.plusJahre 1) eingelangt zurPost

/-- **Satz (Jahresfrist):** Fertigstellung am 7. März 2025: am 9. März 2026 (Montag nach Samstag) rechtzeitig, am 10. März nicht, außer der Antrag
    wurde noch rechtzeitig zur Post gegeben (dann offen). -/
theorem wrg_111_jahresfrist :
    entschaedigungRechtzeitig ⟨2025, 3, 7⟩ ⟨2026, 3, 7⟩ none = .ja ∧ entschaedigungRechtzeitig ⟨2025, 3, 7⟩ ⟨2026, 3, 9⟩ none = .ja ∧
    entschaedigungRechtzeitig ⟨2025, 3, 7⟩ ⟨2026, 3, 10⟩ none = .nein ∧ entschaedigungRechtzeitig ⟨2025, 3, 7⟩ ⟨2026, 3, 11⟩ (some ⟨2026, 3, 9⟩) = .offen ∧
    entschaedigungRechtzeitig ⟨1999, 3, 7⟩ ⟨2026, 3, 10⟩ none = .offen ∧ entschaedigungRechtzeitig ⟨2025, 3, 7⟩ ⟨2025, 3, 6⟩ none = .offen ∧
    entschaedigungRechtzeitig ⟨2019, 4, 10⟩ ⟨2020, 5, 15⟩ none = .offen ∧ entschaedigungRechtzeitig ⟨2019, 2, 10⟩ ⟨2020, 5, 15⟩ none = .nein := by
  decide +kernel

/-- **§ 111a Abs 1 Satz 1:** Auf Antrag ist das Verfahren auf die grundsätzliche Zulässigkeit zu beschränken, wenn das Vorhaben wegen seiner Größe nicht
    von vornherein in allen Einzelheiten überschaubar ist.
    @key p111a/abs1/satz1 -/
def grundsatzverfahren (antrag nichtUeberschaubar : Wertung) : Wertung := und antrag nichtUeberschaubar

/-- Wo über eine Einwendung entschieden wird. -/
inductive Einwendungsweg where
  | grundsatzverfahren
  | detailverfahren
  | offen
  deriving DecidableEq, Repr

/-- **§ 111a Abs 1 Satz 6 und 7:** Einwendungen gegen die grundsätzliche Zulässigkeit im Grundsatzverfahren; sonstige dort, soweit zweckmäßig, rasch und
    kostensparend, sonst im Detailverfahren.
    @key p111a/abs1/satz6
    @key p111a/abs1/satz7 -/
def einwendungsweg (grundsaetzlich zweckmaessig : Wertung) : Einwendungsweg :=
  match grundsaetzlich, zweckmaessig with
  | .ja, _ => .grundsatzverfahren
  | .nein, .ja => .grundsatzverfahren
  | .nein, .nein => .detailverfahren
  | _, _ => .offen

/-- **§ 111a Abs 2 Satz 2:** Zum Detailverfahren sind die Parteien beizuziehen, die der dort behandelte Teil berührt.
    @key p111a/abs2/satz2 -/
def parteiImDetailverfahren (parteiNach102 vomTeilBeruehrt : Wertung) : Wertung := und parteiNach102 vomTeilBeruehrt

/-- **§ 111a Abs 3:** Änderungen, die die Grundsatzgenehmigung berühren, in der Detailgenehmigung möglich, wenn sie öffentlichen Interessen und fremden
    Rechten nicht abträglich sind.
    @key p111a/abs3 -/
def modifikationImDetail (abtraeglichOeffentlich abtraeglichFremd : Wertung) : Wertung := und (nicht abtraeglichOeffentlich) (nicht abtraeglichFremd)

/-- **Satz (Grundsatzverfahren):** -/
theorem wrg_111a_grundsatz :
    grundsatzverfahren .ja .ja = .ja ∧ grundsatzverfahren .nein .ja = .nein ∧ einwendungsweg .ja .nein = .grundsatzverfahren ∧
    einwendungsweg .nein .nein = .detailverfahren ∧ einwendungsweg .offen .ja = .offen ∧ parteiImDetailverfahren .ja .nein = .nein ∧
    modifikationImDetail .nein .nein = .ja ∧ modifikationImDetail .nein .ja = .nein := by decide

/-- Ausgang eines Verlängerungsansuchens. -/
inductive Verlaengerung where
  /-- Rechtzeitig und mit triftigen Gründen: Die Behörde kann verlängern (Ermessen, kein Anspruch). -/
  | kannVerlaengert
  /-- Ohne triftige Gründe. -/
  | nichtNachAbs2
  /-- Nach Ablauf angesucht. -/
  | zuSpaet
  | offen
  deriving DecidableEq, Repr

/-- **§ 112 Abs 2 Satz 1:** Wurde ‚vor ihrem Ablauf‘ um Verlängerung angesucht? Bis zum Ablauftag einschließlich ja. Danach: Ob ein freier letzter Tag
    auf den nächsten Werktag rückt, ist nicht entschieden, dazwischen `offen`; hilft nur der Postlauf oder liegt der Ablauf im Frühjahr 2020, `offen`.
    Ablauf oder Ansuchen vor 2000 (dafür rechnet der Kalender nicht) und Postaufgabe nach dem Einlangen: `offen`. -/
def ansuchenVorAblauf (ansuchen ablauf : Datum) (zurPost : Option Datum) : Wertung :=
  if Datum.lt ablauf ⟨2000, 1, 1⟩ || Datum.lt ansuchen ⟨2000, 1, 1⟩ || (zurPost.map (fun d => Datum.lt ansuchen d)).getD false then .offen
  else match rechtzeitigMitOderOhneVerschiebung ablauf ansuchen with
    | .ja => .ja
    | .offen => .offen
    | .nein =>
      if (zurPost.map (fun d => decide (rechtzeitigMitOderOhneVerschiebung ablauf d ≠ .nein))).getD false
          || (Datum.le ⟨2020, 3, 22⟩ ablauf && Datum.le ablauf ⟨2020, 4, 30⟩) then .offen
      else .nein

/-- **§ 112 Abs 2 Satz 1:** Verlängerung aus triftigen Gründen, wenn vor Ablauf angesucht wird.
    @key p112/abs2/satz1 -/
def verlaengerung (ansuchen ablauf : Datum) (zurPost : Option Datum) (triftigeGruende : Wertung) : Verlaengerung :=
  match ansuchenVorAblauf ansuchen ablauf zurPost, triftigeGruende with
  | .nein, _ => .zuSpaet
  | _, .nein => .nichtNachAbs2
  | .ja, .ja => .kannVerlaengert
  | .ja, .offen => .offen
  | .offen, _ => .offen

/-- **§ 112 Abs 2 Satz 2 und 3:** Bei rechtzeitigem Ansuchen ist der Ablauf gehemmt bis zur Entscheidung der Behörde, bei Anrufung der Gerichte gegen die
    Abweisung verlängert bis zu deren Entscheidung.
    @key p112/abs2/satz2
    @key p112/abs2/satz3 -/
def ablaufOffen (ansuchen ablauf : Datum) (zurPost : Option Datum) (behoerdeEntschieden gerichtAngerufen gerichtEntschieden : Wertung) : Wertung :=
  und (ansuchenVorAblauf ansuchen ablauf zurPost) (oder (nicht behoerdeEntschieden) (und gerichtAngerufen (nicht gerichtEntschieden)))

/-- **§ 112 Abs 2 Satz 4:** Bei Änderung während der Ausführung sind die Baufristen im neuen Bescheid soweit erforderlich neu zu bestimmen.
    @key p112/abs2/satz4 -/
def baufristenNeu (waehrendAusfuehrungGeaendert erforderlich : Wertung) : Wertung := und waehrendAusfuehrungGeaendert erforderlich

/-- **§ 112 Abs 3:** Bauvollendungsfristen höchstens 15 Jahre ab Rechtskraft; bei Vorhaben nach § 111a (`nachParagraph111a`) ab Rechtskraft der letzten
    Detailgenehmigung, vorher hat die Frist nicht begonnen (`none`). `none` auch bei unmöglichen Angaben (Detailgenehmigung ohne § 111a oder vor der
    Rechtskraft der Bewilligung, Frist vor dem Beginn) und bei Rechtskraft vor 2014 (vor der gelesenen Fassung).
    @key p112/abs3/satz1
    @key p112/abs3/satz2 -/
def bauvollendungsfristInHoechstfrist (rechtskraftBewilligung : Datum) (nachParagraph111a : Bool) (letzteDetailgenehmigung : Option Datum)
    (frist : Datum) : Option Bool :=
  let beginn : Option Datum :=
    if nachParagraph111a then letzteDetailgenehmigung.filter (fun d => !Datum.lt d rechtskraftBewilligung)
    else if letzteDetailgenehmigung.isSome then none else some rechtskraftBewilligung
  match beginn with
  | none => none
  | some b => if Datum.lt frist b || Datum.lt rechtskraftBewilligung ⟨2014, 1, 1⟩ then none else some (Datum.le frist (b.plusJahre 15))

/-- **§ 112 Abs 1 Satz 1 und 3:** Fristen sind kalendermäßig zu bestimmen; ihre Nichteinhaltung bei Wasserbenutzungsanlagen führt zum Erlöschen, außer die
    Behörde sieht nach § 121 Abs 1 letzter Satz davon ab.
    @key p112/abs1/satz1
    @key p112/abs1/satz3 -/
def erloschenBeiFristversaeumnis (wasserbenutzungsanlage fristNichtEingehalten behoerdeSiehtAb : Wertung) : Wertung :=
  und wasserbenutzungsanlage (und fristNichtEingehalten (nicht behoerdeSiehtAb))

/-- **§ 112 Abs 4 Satz 2:** Laufen die Fristen für Detailentwürfe fruchtlos ab, tritt die Grundsatzbewilligung außer Kraft.
    @key p112/abs4/satz2 -/
def grundsatzAusserKraft (fristAbgelaufen detailVorgelegt : Wertung) : Wertung := und fristAbgelaufen (nicht detailVorgelegt)

/-- **§ 112 Abs 6 Satz 2 und 3:** Ist der Betrieb nach diesen Sätzen noch gesperrt? Vor der Anzeige der Bauvollendung, bei Bedingung auch vor der Überprüfung
    (§ 121). `nein` heißt nur: nicht nach diesen Sätzen gesperrt.
    @key p112/abs6/satz2
    @key p112/abs6/satz3 -/
def betriebGesperrt (bauvollendungAngezeigt bedingungUeberpruefung ueberprueft : Wertung) : Wertung :=
  oder (nicht bauvollendungAngezeigt) (und bedingungUeberpruefung (nicht ueberprueft))

/-- **Satz (Verlängerung nur vor Ablauf):** -/
theorem wrg_112_verlaengerung_vor_ablauf :
    verlaengerung ⟨2026, 3, 5⟩ ⟨2026, 3, 5⟩ none .ja = .kannVerlaengert ∧ verlaengerung ⟨2026, 3, 6⟩ ⟨2026, 3, 5⟩ none .ja = .zuSpaet ∧
    verlaengerung ⟨2026, 3, 1⟩ ⟨2026, 3, 5⟩ none .nein = .nichtNachAbs2 ∧ verlaengerung ⟨2026, 3, 1⟩ ⟨2026, 3, 5⟩ none .offen = .offen ∧
    ablaufOffen ⟨2026, 3, 1⟩ ⟨2026, 3, 5⟩ none .nein .nein .nein = .ja ∧ ablaufOffen ⟨2026, 3, 1⟩ ⟨2026, 3, 5⟩ none .ja .ja .nein = .ja ∧
    ablaufOffen ⟨2026, 3, 1⟩ ⟨2026, 3, 5⟩ none .ja .nein .nein = .nein ∧ ablaufOffen ⟨2026, 3, 6⟩ ⟨2026, 3, 5⟩ none .nein .nein .nein = .nein ∧
    baufristenNeu .ja .nein = .nein := by decide +kernel

/-- **Satz (Ablauf am freien Tag):** Endet die Frist am Samstag, dem 7. März 2026, ist ein Ansuchen am Montag `offen`, am Dienstag zu spät, außer die Post
    wurde rechtzeitig genutzt; ein Ablauf im Frühjahr 2020 bleibt `offen`. -/
theorem wrg_112_freier_ablauf :
    verlaengerung ⟨2026, 3, 9⟩ ⟨2026, 3, 7⟩ none .ja = .offen ∧ verlaengerung ⟨2026, 3, 9⟩ ⟨2026, 3, 7⟩ none .nein = .nichtNachAbs2 ∧
    verlaengerung ⟨2026, 3, 10⟩ ⟨2026, 3, 7⟩ none .ja = .zuSpaet ∧ verlaengerung ⟨2026, 3, 10⟩ ⟨2026, 3, 7⟩ (some ⟨2026, 3, 9⟩) .ja = .offen ∧
    verlaengerung ⟨2026, 3, 10⟩ ⟨2026, 3, 7⟩ (some ⟨2026, 3, 10⟩) .ja = .zuSpaet ∧
    verlaengerung ⟨2026, 3, 1⟩ ⟨2026, 3, 7⟩ (some ⟨2026, 3, 2⟩) .ja = .offen ∧
    verlaengerung ⟨2020, 4, 20⟩ ⟨2020, 4, 1⟩ none .ja = .offen ∧ verlaengerung ⟨2020, 5, 20⟩ ⟨2020, 5, 1⟩ none .ja = .zuSpaet ∧
    verlaengerung ⟨2000, 3, 1⟩ ⟨1999, 3, 5⟩ none .ja = .offen ∧
    ablaufOffen ⟨2026, 3, 9⟩ ⟨2026, 3, 7⟩ none .nein .nein .nein = .offen ∧
    ansuchenVorAblauf ⟨2000, 1, 1⟩ ⟨2000, 1, 1⟩ none = .ja ∧ ansuchenVorAblauf ⟨1999, 12, 31⟩ ⟨2000, 1, 1⟩ none = .offen ∧
    ansuchenVorAblauf ⟨1999, 12, 30⟩ ⟨1999, 12, 31⟩ none = .offen ∧ ansuchenVorAblauf ⟨2000, 1, 1⟩ ⟨1999, 12, 31⟩ none = .offen ∧
    ansuchenVorAblauf ⟨2020, 5, 20⟩ ⟨2020, 3, 22⟩ none = .offen ∧ ansuchenVorAblauf ⟨2020, 5, 20⟩ ⟨2020, 4, 30⟩ none = .offen := by decide +kernel

/-- **Satz (15 Jahre):** Rechtskraft am 5. März 2015: 5. März 2030 ja, 6. März nein; bei § 111a zählt die letzte Detailgenehmigung, ohne sie beginnt
    nichts. -/
theorem wrg_112_hoechstfrist :
    bauvollendungsfristInHoechstfrist ⟨2015, 3, 5⟩ false none ⟨2030, 3, 5⟩ = some true ∧
    bauvollendungsfristInHoechstfrist ⟨2015, 3, 5⟩ false none ⟨2030, 3, 6⟩ = some false ∧
    bauvollendungsfristInHoechstfrist ⟨2015, 3, 5⟩ true (some ⟨2018, 3, 5⟩) ⟨2033, 3, 5⟩ = some true ∧
    bauvollendungsfristInHoechstfrist ⟨2015, 3, 5⟩ true none ⟨2030, 3, 5⟩ = none ∧
    bauvollendungsfristInHoechstfrist ⟨2015, 3, 5⟩ false (some ⟨2018, 3, 5⟩) ⟨2033, 3, 5⟩ = none ∧
    bauvollendungsfristInHoechstfrist ⟨2015, 3, 5⟩ true (some ⟨2015, 3, 4⟩) ⟨2030, 3, 5⟩ = none ∧
    bauvollendungsfristInHoechstfrist ⟨2015, 3, 5⟩ true (some ⟨2015, 3, 5⟩) ⟨2030, 3, 5⟩ = some true ∧
    bauvollendungsfristInHoechstfrist ⟨2011, 3, 5⟩ false none ⟨2014, 3, 6⟩ = none ∧
    bauvollendungsfristInHoechstfrist ⟨2015, 3, 5⟩ false none ⟨2014, 3, 5⟩ = none := by decide +kernel

/-- **Satz (§ 112 und § 27):** Die versäumte Baufrist führt nach § 27 Abs 1 lit f zum Erlöschen. § 112 Abs 1 Satz 3 nimmt davon den Fall aus, dass die
    Behörde nach § 121 Abs 1 letzter Satz absieht; `WRG.Erloeschen28.erlischt` kennt diese Ausnahme nicht. -/
theorem wrg_112_erloeschen_mit_absehen :
    AustrianLawLean.WRG.Erloeschen28.erlischt (.baufristVersaeumt true true) = true ∧
    erloschenBeiFristversaeumnis .ja .ja .nein = .ja ∧ erloschenBeiFristversaeumnis .ja .ja .ja = .nein ∧
    erloschenBeiFristversaeumnis .nein .ja .nein = .nein ∧ grundsatzAusserKraft .ja .nein = .ja ∧ grundsatzAusserKraft .ja .ja = .nein ∧
    betriebGesperrt .ja .ja .nein = .ja ∧ betriebGesperrt .ja .nein .nein = .nein ∧ betriebGesperrt .nein .nein .ja = .ja := by decide

/-- Umgang mit privatrechtlichen Einwendungen (§ 113). -/
inductive Privateinwendung where
  | einigungBeurkunden
  | zivilrechtsweg
  | offen
  deriving DecidableEq, Repr

/-- **§ 113:** Die Behörde wirkt auf Einigung hin und beurkundet sie mit Bescheid; sonst ist die Partei auf den Zivilrechtsweg zu verweisen.
    @key p113/t1/satz1
    @key p113/t1/satz2 -/
def privateinwendung (einigungErzielt : Wertung) : Privateinwendung :=
  match einigungErzielt with
  | .ja => .einigungBeurkunden
  | .nein => .zivilrechtsweg
  | .offen => .offen

/-- **Satz (privatrechtliche Einwendungen):** -/
theorem wrg_113 : privateinwendung .ja = .einigungBeurkunden ∧ privateinwendung .nein = .zivilrechtsweg := by decide

/-- **Satz (Ränder):** Der Entscheidungstag ohne Verhandlung zählt noch; der Ablauftag zählt als vor Ablauf; 2014 beginnt die Höchstfristrechnung. -/
theorem wrg_109_bis_112_raender :
    widerstreitRechtzeitig ⟨2026, 4, 1⟩ (.keineVerhandlung ⟨2026, 4, 1⟩) = true ∧ vorzugVorab .ja .nein .ja = .nein ∧
    zwangsrechtsbescheid .ja = .imBewilligungsbescheid ∧ einwendungsweg .nein .ja = .grundsatzverfahren ∧
    ablaufOffen ⟨2026, 3, 5⟩ ⟨2026, 3, 5⟩ none .nein .nein .nein = .ja ∧
    entschaedigungRechtzeitig ⟨2000, 3, 7⟩ ⟨2000, 3, 7⟩ none = .ja ∧
    bauvollendungsfristInHoechstfrist ⟨2014, 1, 1⟩ false none ⟨2014, 1, 1⟩ = some true ∧
    bauvollendungsfristInHoechstfrist ⟨2013, 12, 31⟩ false none ⟨2020, 1, 1⟩ = none := by decide +kernel

end AustrianLawLean.WRG.Bewilligung109

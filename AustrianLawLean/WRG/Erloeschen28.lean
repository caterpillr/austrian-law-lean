import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.WRG.Bewilligung

/-!
# Wasserrechtsgesetz 1959: Erlöschen, Wiederherstellung, letztmalige Vorkehrungen, Industrieanlagen (§§ 27, 28, 29, 29a WRG)

Fassung: RIS, geltende Fassung vom 26. Dezember 2026, CC BY 4.0, WRG (Gesetzesnummer `10010290`): § 27 (`NOR12141094`), § 28 (`NOR12141164`), § 29 (`NOR40080235`), § 29a (`NOR40151502`). § 29 gilt in dieser Fassung seit 27. Juli 2006, § 29a seit 19. Juni 2013. § 27 Abs 1 lit g und Abs 2 sind in `WRG.Bewilligung` gerechnet.

Zitate:
* **§ 27 WRG:**
  * § 27 Abs 1 Satz 1: „Wasserbenutzungsrechte erlöschen:“
  * § 27 Abs 1 lit a: „durch den der Wasserrechtsbehörde zur Kenntnis gebrachten Verzicht des Berechtigten;“
  * § 27 Abs 1 lit b: „durch Nichteinwendung des Rechtes in einem wasserrechtlichen Verfahren, insoweit eine mit diesem Rechte offensichtlich in Widerspruch stehende Anlage bewilligt und ausgeführt wird, jedoch unbeschadet eines allfälligen Schadenersatzanspruches nach § 26 Abs. 3;“
  * § 27 Abs 1 lit c: „durch Ablauf der Zeit bei befristeten und durch den Tod des Berechtigten bei höchstpersönlichen Rechten sowie durch dauernde Einschränkung oder Untersagung nach § 21a;“
  * § 27 Abs 1 lit d: „durch Zurücknahme nach Abs. 3 oder Entziehung nach Abs. 4;“
  * § 27 Abs 1 lit e: „durch Enteignung (§ 64 Abs. 4);“
  * § 27 Abs 1 lit f: „durch Unterlassung der Inangriffnahme des Baues oder der Fertigstellung der bewilligten Anlagen binnen der im Bewilligungsbescheide hiezu bestimmten oder nachträglich verlängerten Frist;“
  * § 27 Abs 1 lit g: „durch den Wegfall oder die Zerstörung der zur Wasserbenutzung nötigen Vorrichtungen, wenn die Unterbrechung der Wasserbenutzung über drei Jahre gedauert hat, wobei der Wegfall oder die Zerstörung wesentlicher Teile der Anlage dem gänzlichen Wegfall oder der gänzlichen Zerstörung gleichzuhalten ist;“
  * § 27 Abs 1 lit h: „durch Wegfall oder eigenmächtige Veränderung des Zweckes der Anlage, wenn das Wasserbenutzungsrecht im Sinne der Bestimmungen des § 21 Abs. 4 an einen bestimmten Zweck gebunden wurde.“
  * § 27 Abs 2: „Die Wasserrechtsbehörde kann die im Abs. 1 lit. g bestimmte Frist bei Vorliegen außerordentlicher oder wirtschaftlicher Schwierigkeiten bis zu fünf Jahren verlängern.“
  * § 27 Abs 3: „War nach erfolgter Herstellung und Inbetriebsetzung einer genehmigten Anlage der ordnungsgemäße Betrieb während dreier aufeinanderfolgender Jahre eingestellt, ohne daß die Voraussetzungen des Erlöschens nach Abs. 1 lit. g vorliegen, so kann dem Berechtigten, falls nicht die Betriebseinstellung erweislich durch die Betriebsverhältnisse oder außerordentliche vom Willen des Berechtigten unabhängige Umstände bedingt war, von Amts wegen oder auf Antrag anderer Interessenten von der zur Genehmigung der Anlage berufenen Behörde eine angemessene, mindestens mit einem Jahre zu bemessende Frist zur Wiederaufnahme des ordnungsmäßigen Betriebes mit der Ankündigung bestimmt werden, daß nach fruchtlosem Ablaufe der Frist das Wasserbenutzungsrecht als erloschen erklärt würde.“
  * § 27 Abs 4: „Die Behörde hat eine Bewilligung zu entziehen, wenn ungeachtet wiederholter Mahnung unter Hinweis auf die Rechtsfolgen die anläßlich der Bewilligung, der Änderung der Bewilligung (§ 21a) oder Überprüfung angeordneten Maßnahmen nicht durchgeführt oder Auflagen nicht eingehalten werden.“
  * § 27 Abs 5 Satz 1: „Das Erlöschen eines Wasserbenutzungsrechtes durch Ablauf der Zeit hat auch das Erlöschen eines nach § 19 oder § 68 entstandenen Mitbenutzungsrechtes zur Folge.“
  * § 27 Abs 5 Satz 2: „In allen anderen Fällen des Erlöschens eines Wasserbenutzungsrechtes bleibt das Mitbenutzungsrecht für die restliche Dauer der ursprünglichen Bewilligung erhalten, wenn der Mitbenutzungsberechtigte die Verpflichtung zur ordnungsgemäßen Instandhaltung der ursprünglichen Anlage übernimmt.“
  * § 27 Abs 6 Satz 1: „Das Erlöschen kann sich auch bloß auf einen Teil der Wasserbenutzung beziehen.“
  * § 27 Abs 6 Satz 2: „In diesem Fall hat die Wasserrechtsbehörde auszusprechen, inwieweit das Wasserbenutzungsrecht aufrecht bleibt.“
* **§ 28 WRG:**
  * § 28 Abs 1 Satz 1: „Die Absicht der Wiederherstellung einer zerstörten Wasserbenutzungsanlage hat der Wasserberechtigte unter Vorlage der Pläne innerhalb der in § 27 Abs. 1 lit. g bezeichneten Frist der Wasserrechtsbehörde anzuzeigen; hiedurch wird der Ablauf dieser Frist gehemmt.“
  * § 28 Abs 1 Satz 2: „Die Wasserrechtsbehörde hat bescheidmäßig festzustellen, ob das Vorhaben dem früheren Zustand entspricht oder ob etwa beabsichtigte Änderungen durch die Art und Maß der Wasserbenutzung nicht oder nicht wesentlich berührt werden, vom Standpunkt öffentlicher Interessen und fremder Rechte zulässig sind.“
  * § 28 Abs 2 Satz 1: „Stehen der Wiederherstellung der Anlage öffentliche Interessen entgegen, sind im Bescheid (Abs. 1) die Abänderungen vorzuschreiben, deren Durchführung dem Wasserberechtigten billigerweise zugemutet werden kann.“
  * § 28 Abs 2 Satz 2: „Darüber hinausgehende Abänderungen dürfen nur vorgeschrieben werden, wenn die Leistung einer angemessenen Entschädigung (§ 117) an den Wasserberechtigten sichergestellt ist.“
  * § 28 Abs 2 Satz 3: „Soweit erforderlich, kann auch eine entsprechende Verlängerung der Bewilligungsdauer zugestanden werden.“
  * § 28 Abs 3: „Im Feststellungsbescheid ist eine Frist für die Vollendung der Wiederherstellungsarbeiten zu bestimmen, bei deren Einhaltung die Wiederherstellung der Anlage keiner neuerlichen Bewilligung bedarf.“
* **§ 29 WRG:**
  * § 29 Abs 1: „Den Fall des Erlöschens eines Wasserbenutzungsrechtes hat die zur Bewilligung zuständige Wasserrechtsbehörde festzustellen und hiebei auszusprechen, ob und inwieweit der bisher Berechtigte aus öffentlichen Rücksichten, im Interesse anderer Wasserberechtigter oder in dem der Anrainer binnen einer von der Behörde festzusetzenden angemessenen Frist seine Anlagen zu beseitigen, den früheren Wasserlauf wiederherzustellen oder in welcher anderen Art er die durch die Auflassung notwendig werdenden Vorkehrungen zu treffen hat.“
  * § 29 Abs 2: „In dem im § 27 Abs. 1 lit. g bezeichneten Fall ist die Wasserrechtsbehörde schon vor Eintritt des Erlöschens befugt, erforderlichenfalls die zur Hintanhaltung einer Verletzung öffentlicher Interessen oder fremder Rechte notwendigen Vorkehrungen auf Kosten des Wasserberechtigten vorzuschreiben.“
  * § 29 Abs 3 Satz 1: „Ist die weitere Erhaltung einer Anlage nach Erlöschen des Wasserbenutzungsrechtes im öffentlichen Interesse, insbesondere zum Schutze, zur Abwehr oder zur Pflege der Gewässer erforderlich, so können die öffentlichen Körperschaften (Bund, Länder, Gemeinden, Gemeindeverbände und Wasserverbände), wenn dagegen die Erhaltung nur im Interesse von Beteiligten wünschenswert erscheint, diese Beteiligten von dem bisher Berechtigten die Überlassung der vorhandenen Wasserbauten, soweit dies notwendig ist, ohne Entgelt verlangen.“
  * § 29 Abs 3 Satz 2: „Dabei hat jene Körperschaft den Vorzug, die mit den bisher Wasserberechtigten einen Vertrag, betreffend die Übernahme dieser Anlagen abgeschlossen hat.“
  * § 29 Abs 3 Satz 3: „Die weitere Erhaltung und die Leistung der erst künftig fällig werdenden Entschädigungen für etwa aufrecht bleibende Zwangsrechte (§ 70 Abs. 1) obliegt denjenigen, denen die Anlage überlassen wurde.“
  * § 29 Abs 4: „Hat der bisher Berechtigte den im Sinne des Abs. 1 ergangenen behördlichen Anordnungen entsprochen, worüber auf Grund eines Überprüfungsverfahrens (§ 121) mit Bescheid zu erkennen ist, so ist er zur weiteren Erhaltung des auf diese Weise herbeigeführten Zustandes auch dann nicht mehr verpflichtet, wenn eine Überlassung der Anlage nach Abs. 3 nicht stattfindet.“
  * § 29 Abs 5: „Im Falle des Erlöschens eines Wasserbenutzungsrechtes hat die Behörde auch ausdrücklich auszusprechen, daß die durch das Erlöschen des Wasserbenutzungsrechtes entbehrlich gewordenen, nicht im Grundbuch eingetragenen Dienstbarkeiten (§ 70 Abs. 1 erster Satz) erloschen sind.“
  * § 29 Abs 6 Satz 1: „Bei Anlagen, die keine besondere Bedeutung haben, das sind ua. solche, die weder öffentliche Interessen in größerem Umfang berühren noch fremden Rechten nachteilig sind, kann die Behörde im Erlöschensbescheid vorschreiben, dass die Bekanntgabe, dass den behördlichen Anordnungen gem. Abs. 1 entsprochen wurde, entweder nach Abs. 7 oder nach Abs. 8 zu erfolgen hat.“
  * § 29 Abs 6 Satz 2: „In diesen Fällen entfällt die Überprüfung durch die Behörde gem. Abs. 4.“
  * § 29 Abs 7 Satz 1: „Die Bekanntgabe, dass den behördlichen Anordnungen gem. Abs. 1 entsprochen wurde, ist der zuständigen Behörde vom bisher Berechtigten schriftlich anzuzeigen.“
  * § 29 Abs 7 Satz 2: „Mit der Ausführungsanzeige übernimmt der bisher Berechtigte der Behörde gegenüber die Verantwortung für die bescheidmäßige und fachtechnische Ausführung der behördlichen Anordnungen.“
  * § 29 Abs 8: „Der Ausführungsanzeige nach Abs. 7 ist eine von einem gewerberechtlich oder nach dem Ziviltechnikergesetz 1993 Befugten des einschlägigen Fachbereiches, der an den Ausführungarbeiten der behördlichen Anordnung nicht beteiligt gewesen sein darf, ausgestellte Bestätigung über die bescheidmäßige und fachtechnische Ausführung der behördlichen Anordnungen anzuschließen.“
* **§ 29a WRG:**
  * § 29a Abs 1: „Betreiber von Anlagen, in denen eine oder mehrere der in Anhang I der Richtlinie 2010/75/EU über Industrieemissionen (integrierte Vermeidung und Verminderung der Umweltverschmutzung), ABl. Nr. L 334 vom 17. Dezember 2010 S 17, in der Fassung der Berichtigung ABl. Nr. L 158 vom 19 Juni 2012 S 25, angeführten Tätigkeiten durchgeführt werden, haben – unbeschadet § 29 – bei endgültiger Einstellung ihrer Tätigkeiten den Stand der Grundwasserverschmutzung durch relevante gefährliche Stoffe, die durch die Anlage verwendet, erzeugt oder freigesetzt wurden, ein letztes Mal zu bewerten (§ 134a).“
  * § 29a Abs 2 Satz 1: „Im Fall der endgültigen Einstellung der Tätigkeit einer Anlage, die Anhang I der Richtlinie 2010/75/EU unterliegt, hat der Betreiber dieser Anlage erforderlichenfalls die jeweiligen Maßnahmen gemäß Z 1 und 2 oder 3 zu setzen:“
  * § 29a Abs 2 Z 1: „Bei Vorliegen eines Berichts über den Ausgangszustand gemäß § 134a Abs. 1 und wenn durch die Anlage erhebliche Grundwasserverschmutzungen mit relevanten gefährlichen Stoffen im Vergleich zu dem im Bericht über den Ausgangszustand angegebenen Zustand verursacht wurden, hat der Anlagenbetreiber – unter Berücksichtigung der technischen Durchführbarkeit – alle erforderlichen Maßnahmen zur Beseitigung dieser Verschmutzung zu setzen, um das Anlagengelände in den im Bericht über den Ausgangszustand (§ 134a Abs. 1) festgestellten Zustand zurückzuführen.“
  * § 29a Abs 2 Z 2: „Bei Vorliegen eines Berichts über den Ausgangszustand gemäß § 134a Abs. 1 und sofern infolge genehmigter Tätigkeiten vom Betreiber bereits vor dem 7. Jänner 2013 verursachte Grundwasserverschmutzungen auf dem Anlagengelände eine ernsthafte Gefährdung der menschlichen Gesundheit oder der Umwelt zur Folge haben, hat der Anlagenbetreiber die erforderlichen Maßnahmen zur Beseitigung, Verhütung, Eindämmung oder Verringerung relevanter gefährlicher Stoffe zu ergreifen, damit das Anlagengelände unter Berücksichtigung seiner derzeitigen oder genehmigten künftigem Nutzung keine solche Gefährdung mehr darstellt.“
  * § 29a Abs 2 Z 3: „Liegt ein Bericht über den Ausgangszustand gemäß § 134a Abs. 1 nicht vor, weil die Genehmigung noch nicht aktualisiert worden ist oder keine Verpflichtung des Betreibers zur Erstellung eines Berichtes über den Ausgangszustand besteht, hat der Betreiber dennoch für das Anlagengelände die erforderlichen Maßnahmen zur Beseitigung, Verhütung, Eindämmung oder Verringerung relevanter gefährlicher Stoffe zu treffen, damit das Anlagengelände unter Berücksichtigung seiner derzeitigen oder genehmigten künftigem Nutzung infolge genehmigter gleichartiger Tätigkeiten, keine ernsthafte Gefährdung der menschlichen Gesundheit oder der Umwelt mehr darstellen.“
  * § 29a Abs 3 Satz 1: „Alle auf Grundlage der letztmaligen Bewertung notwendigen Maßnahmen gemäß Abs. 2 sind der zuständigen Behörde unverzüglich nach endgültiger Einstellung der Tätigkeit unter Vorlage entsprechender Unterlagen anzuzeigen.“
  * § 29a Abs 3 Satz 2: „Diese hat dem Anlagenbetreiber die Durchführung der gemäß Abs. 2 jeweils erforderlichen Maßnahmen unter Setzung einer angemessenen Frist mit Bescheid aufzutragen.“
  * § 29a Abs 3 Satz 3: „§ 29 Abs. 4 gilt sinngemäß.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 26. 12. 2026: Justiz, `WRG §27` (7 Treffer), `WRG §28` (1), `WRG §29` (5), `WRG §29a` (0), alle gelesen. VwGH: `WRG 1959 §27` und `§29`, je die ersten zehn Treffer geholt; `WRG 1959 §29a`: 0 Treffer. Die Richtlinie 2010/75/EU ist nicht gelesen; die Zitate nennen sie nur im Wortlaut des § 29a.

* **§ 27 Abs 1 lit g und § 28, OGH RS0134573** (`ECLI:AT:OGH0002:2023:RS0134573`): »Der Ablauf der dreijährigen Frist des § 27 Abs 1 lit g WRG führt – vorbehaltlich der Hemmung der Frist nach § 28 WRG – ex lege zum Erlöschen des Wasserbenutzungsrechts.« Das Erlöschen tritt ex lege ein, vorbehaltlich der Hemmung nach § 28 (`anzeigeHemmt`).
* **§ 27 Abs 1 lit g, OGH RS0125308** (`ECLI:AT:OGH0002:2009:RS0125308`): »Der Erlöschungstatbestand des § 27 Abs 1 lit g WRG ist verwirklicht, wenn ein wesentlicher Teil der Anlage, ohne den diese nicht betrieben werden kann, über einen mehr als dreijährigen Zeitraum seine Funktion nicht erfüllen kann.« Zum Ausfall eines wesentlichen Teils (`WRG.Bewilligung.erloschenDurchUnterbrechung`).
* **§ 27 Abs 1 lit c, OGH RS0118523** (`ECLI:AT:OGH0002:2003:RS0118523`): »Im Falle der persönlichen Berechtigung der wasserberechtigten Person erlischt das Wasserbenutzungsrecht aber gemäß § 27 Abs 1 lit c WRG bei dessen Tod. In solchen Fällen tritt der Rechtsnachfolger nicht in das Wasserbenutzungsrecht ein.« Tod beim höchstpersönlichen Recht (`Ereignis.todBeiHoechstpersoenlich`).
* **§ 29 Abs 1, OGH RS0081178** (`ECLI:AT:OGH0002:1995:RS0081178`): »Der gemäß § 29 WRG mittels Bescheids auszusprechenden "Feststellung" des Erlöschens des Wasserbenutzungsrechts wegen Ablaufs der Konsensfrist kommt somit nur deklarative Bedeutung zu.« Die Feststellung des Erlöschens wegen Ablaufs der Frist wirkt nur deklarativ.
* **§ 29, OGH RS0024524** (`ECLI:AT:OGH0002:2005:RS0024524`): betrifft die Rückforderung geleisteter Beträge, wenn Wasserbenutzungsrechte erlöschen; nicht modelliert.
* **§ 27 Abs 1 lit c, VwGH Ro 2025/07/0002** (22. 4. 2026, `ECLI:AT:VWGH:2026:RO2025070002.J13`): »§ 27 Abs. 1 lit. c WRG 1959 ordnet das Erlöschen höchstpersönlicher Rechte durch den Tod des Berechtigten an. Daraus wird geschlossen, dass ein persönliches Wasserbenutzungsrecht ex lege infolge des Ablebens der natürlichen Person, der ein solches Recht verliehen wurde, endet« Zum höchstpersönlichen Recht (`Ereignis.todBeiHoechstpersoenlich`).
* **§ 27 Abs 1 lit c, VwGH Ro 2025/07/0002** (22. 4. 2026, `ECLI:AT:VWGH:2026:RO2025070002.J19`): »Hinsichtlich persönlicher Wasserbenutzungsrechte ist nicht zu sehen, dass durch § 22 Abs. 1 erster Halbsatz und § 27 Abs. 1 lit. c WRG 1959 - über den Wortlaut der Bestimmungen hinaus - auch ein Rechtsübergang bei gesellschaftsrechtlichen Universalsukzessionen ausgeschlossen wird.« Persönlich heißt nicht höchstpersönlich; ob ein Recht höchstpersönlich ist, bleibt Eingabe.
* **§ 27 Abs 1 lit c, VwGH Ro 2025/07/0002** (22. 4. 2026, `ECLI:AT:VWGH:2026:RO2025070002.J24`): »Ein persönliches Wasserbenutzungsrecht bei juristischen Personen erlischt mit deren Untergang« Das Erlöschen beim Untergang einer juristischen Person ist nicht modelliert.
* **§ 29 Abs 3, VwGH Ro 2018/07/0044** (23. 5. 2019, `ECLI:AT:VWGH:2019:RO2018070044.J02`): »Das Recht, im Erlöschungsverfahren nach § 29 Abs. 3 WRG 1959 das Begehren auf unentgeltliche Überlassung der vorhandenen Wasserbauten zu stellen kommt Personen nicht zu, die bloß faktische Vorteile aus der Anlage gezogen haben« Wer Beteiligter ist, bleibt Eingabe.

## Annahmen

* Die Fristhemmung durch die Anzeige nach § 28 Abs 1 läuft mit der Frist des § 27 Abs 1 lit g; ob die Anzeige „innerhalb“ der Frist einlangt, entscheidet `Grundlagen.Fristende.rechtzeitigMitOderOhneVerschiebung`: Ob eine Verschiebung nach § 33 AVG gilt, ist nicht geprüft, am verschobenen Tag `offen`.
* lit b: „offensichtlich in Widerspruch stehende Anlage bewilligt und ausgeführt“; beides ist Eingabe.

## Befunde

* **Befund in Alltagssprache (`erloeschensgruende`):** Ist eine Anlage weg oder zerstört und ruht die Nutzung mehr als drei Jahre, erlischt das Recht von selbst; bloß Nichtnutzen genügt dafür nicht.
* **Befund in Alltagssprache (`wrg_vorkehrungen_beispiele`):** Fällt die behördliche Überprüfung weg, sagt das Gesetz nicht, wann die Erhaltungspflicht endet.
* **Acht Gründe (`erloeschensgruende`):** Jeder der acht Buchstaben hat eigene Voraussetzungen; lit b verlangt Nichteinwendung, Bewilligung und Ausführung.
* **Entziehung nur nach wiederholter Mahnung (`entziehung_nur_nach_wiederholter_mahnung`):** Eine einzelne Mahnung genügt nicht, der Hinweis auf die Rechtsfolgen ist nötig.
* **Mitbenutzung (`mitbenutzung_nach_ablauf_weg`):** Erlischt das Recht durch Zeitablauf, erlischt auch das Mitbenutzungsrecht; in den anderen Fällen bleibt es, wenn der Mitbenutzer die Instandhaltung übernimmt.

## Nicht modelliert

* Die Berechnung der Fristen nach § 27 Abs 1 lit f und § 29 Abs 1, die Höhe der Entschädigungen, die Verordnungen und Befugnisse der bestätigenden Person im Einzelnen.
* @nicht-modelliert p27/abs1/satz1: Einleitungssatz der Aufzählung
* @nicht-modelliert p27/abs6/satz1: Möglichkeit des teilweisen Erlöschens ohne eigene Voraussetzung
* @nicht-modelliert p27/abs6/satz2: Ausspruchspflicht der Behörde bei teilweisem Erlöschen ohne eigene Voraussetzung
* @nicht-modelliert p28/abs2/satz3: Ermessen bei der Verlängerung der Bewilligungsdauer
* @nicht-modelliert p29/abs7/satz2: Folge der Anzeige (Verantwortung für die Ausführung) ohne eigene Voraussetzung
* @nicht-modelliert p29a/abs3/satz3: Verweis auf § 29 Abs 4
* @nicht-modelliert p28/abs1/satz2: Inhalt des Feststellungsbescheids, Wertung der Behörde

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 27 bis 29a WRG: acht Erlöschensgründe, Zurücknahme und Entziehung, Mitbenutzung, Wiederherstellung, letztmalige Vorkehrungen, IPPC-Anlagen; OGH RS0134573 | `erloeschensgruende`, `entziehung_nur_nach_wiederholter_mahnung`, `mitbenutzung_nach_ablauf_weg`

namespace AustrianLawLean.WRG.Erloeschen28

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Die acht Buchstaben des § 27 Abs 1 mit ihren Voraussetzungen. -/
inductive Ereignis where
  /-- lit a: Verzicht; `zurKenntnisGebracht`: der Behörde zur Kenntnis gebracht. -/
  | verzicht (zurKenntnisGebracht : Bool)
  /-- lit b: Nichteinwendung im Verfahren. -/
  | nichtEinwendung (nichtEingewendet anlageOffensichtlichWidersprechend bewilligt ausgefuehrt : Bool)
  /-- lit c: Ablauf der Zeit bei befristeten Rechten. -/
  | zeitablauf (befristetAbgelaufen : Bool)
  /-- lit c: Tod bei höchstpersönlichen Rechten. -/
  | todBeiHoechstpersoenlich (tod hoechstpersoenlich : Bool)
  /-- lit c: dauernde Einschränkung oder Untersagung nach § 21a. -/
  | dauerndNach21a (dauernd : Bool)
  /-- lit d: Zurücknahme nach Abs 3 oder Entziehung nach Abs 4 ist ausgesprochen. -/
  | zurueckgenommenOderEntzogen (ausgesprochen : Bool)
  /-- lit e: Enteignung nach § 64 Abs 4. -/
  | enteignung (enteignet : Bool)
  /-- lit f: Bau nicht begonnen oder Anlage nicht fertiggestellt binnen der (verlängerten) Frist. -/
  | baufristVersaeumt (nichtBegonnenOderNichtFertig fristAbgelaufen : Bool)
  /-- lit g: Wegfall oder Zerstörung der zur Wasserbenutzung nötigen Vorrichtungen (auch nur wesentlicher Teile), mit Unterbrechung über die Frist (`beginn`: Tag des Wegfalls, `stichtag`,
      `fristMonate`). Bloßes Nichtbenützen ist kein Fall der lit g. -/
  | unterbrechung (wegfallOderZerstoerung : Bool) (beginn stichtag : Datum) (fristMonate : Nat)
  /-- lit h: Zweck weggefallen oder eigenmächtig geändert; `anZweckGebunden`: Recht im Sinn des § 21 Abs 4 an den Zweck gebunden. -/
  | zweckWeg (wegOderGeaendert anZweckGebunden : Bool)
  deriving DecidableEq, Repr

/-- § 27 Abs 1 WRG: Erlischt das Recht durch das Ereignis?
    @key p27/abs1/lita
    @key p27/abs1/litb
    @key p27/abs1/litc
    @key p27/abs1/litd
    @key p27/abs1/lite
    @key p27/abs1/litf
    @key p27/abs1/lith -/
def erlischt : Ereignis → Bool
  | .verzicht z => z
  | .nichtEinwendung a b c d => a && b && c && d
  | .zeitablauf a => a
  | .todBeiHoechstpersoenlich t h => t && h
  | .dauerndNach21a d => d
  | .zurueckgenommenOderEntzogen a => a
  | .enteignung e => e
  | .baufristVersaeumt n f => n && f
  | .unterbrechung w b s m => w && Bewilligung.erloschenDurchUnterbrechung b s m
  | .zweckWeg w g => w && g

/-- § 27 Abs 3 WRG: Darf die Behörde eine Frist zur Wiederaufnahme mit Androhung setzen? Anlage hergestellt und in Betrieb gesetzt, drei aufeinanderfolgende Jahre eingestellt, nicht schon nach lit g erloschen,
    die Einstellung nicht erweislich durch die Betriebsverhältnisse oder außerordentliche Umstände bedingt, Frist mindestens ein Jahr.
    @key p27/abs3 -/
def wiederaufnahmefristSetzbar (hergestelltUndInBetrieb : Bool) (eingestelltJahre : Nat) (schonNachLitGErloschen : Bool) (entschuldigt : Wertung) (fristMonate : Nat) : Wertung :=
  if hergestelltUndInBetrieb && decide (3 ≤ eingestelltJahre) && !schonNachLitGErloschen && Bewilligung.wiederaufnahmefristZulaessig fristMonate then entschuldigt.nicht else .nein

/-- § 27 Abs 4 WRG: Hat die Behörde die Bewilligung zu entziehen? Wiederholt (mindestens zweimal) gemahnt, mit Hinweis auf die Rechtsfolgen, und die Maßnahmen nicht durchgeführt oder Auflagen nicht eingehalten.
    @key p27/abs4 -/
def istZuEntziehen (mahnungen : Nat) (hinweisAufRechtsfolgen massnahmenOderAuflagenNichtEingehalten : Bool) : Bool :=
  decide (2 ≤ mahnungen) && hinweisAufRechtsfolgen && massnahmenOderAuflagenNichtEingehalten

/-- Was mit dem Mitbenutzungsrecht nach § 19 oder § 68 geschieht. -/
inductive Mitbenutzung where
  | erlischt
  | bleibtFuerRestdauer
  /-- Die Voraussetzung des Satzes 2 (Übernahme der Instandhaltung) fehlt; der Satz sagt nicht, was dann gilt. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 27 Abs 5 WRG.
    @key p27/abs5/satz1
    @key p27/abs5/satz2 -/
def mitbenutzungNachErloeschen (durchZeitablauf instandhaltungUebernommen : Bool) : Mitbenutzung :=
  if durchZeitablauf then .erlischt else if instandhaltungUebernommen then .bleibtFuerRestdauer else .nichtGeregelt

/-- § 28 Abs 1 Satz 1 WRG: Hemmt die Anzeige der Wiederherstellung die Frist? Nur mit Plänen und innerhalb der Frist des § 27 Abs 1 lit g.
    @key p28/abs1/satz1 -/
def anzeigeHemmt (mitPlaenen : Bool) (fristende eingang : Datum) : Wertung :=
  if mitPlaenen then Fristende.rechtzeitigMitOderOhneVerschiebung fristende eingang else .nein

/-- Die Antwort zu Abänderungen im Feststellungsbescheid nach § 28 Abs 2. -/
inductive Abaenderung where
  | vorzuschreiben
  /-- Nur, wenn die Entschädigung sichergestellt ist, und das ist sie. -/
  | zulaessigMitSicherstellung
  | unzulaessig
  | nichtNoetig
  /-- Die Wertungen reichen nicht. -/
  | offen
  deriving DecidableEq, Repr

/-- § 28 Abs 2 Satz 1 und 2 WRG: Stehen öffentliche Interessen entgegen, sind die billigerweise zumutbaren Abänderungen vorzuschreiben; darüber hinausgehende nur mit sichergestellter Entschädigung.
    @key p28/abs2/satz1
    @key p28/abs2/satz2 -/
def abaenderung (interessenStehenEntgegen zumutbar : Wertung) (entschaedigungSichergestellt : Bool) : Abaenderung :=
  match interessenStehenEntgegen with
  | .nein => .nichtNoetig
  | .offen => .offen
  | .ja =>
      match zumutbar with
      | .ja => .vorzuschreiben
      | .nein => if entschaedigungSichergestellt then .zulaessigMitSicherstellung else .unzulaessig
      | .offen => .offen

/-- § 28 Abs 3 WRG: Braucht die Wiederherstellung eine neue Bewilligung? Nicht, wenn die im Feststellungsbescheid bestimmte Vollendungsfrist eingehalten wird.
    @key p28/abs3 -/
def neueBewilligungNoetig (feststellungsbescheid fristEingehalten : Bool) : Wertung :=
  if feststellungsbescheid && fristEingehalten then .nein else .offen

/-- § 29 Abs 1 WRG: Womit die Behörde bei Erlöschen Vorkehrungen anordnen darf (Auswahl der Vorkehrung und Frist sind Ermessen).
    @key p29/abs1 -/
def vorkehrungenAussprechen (oeffentlicheRuecksichten andereWasserberechtigte anrainer : Bool) : Bool := oeffentlicheRuecksichten || andereWasserberechtigte || anrainer

/-- § 29 Abs 2 WRG: Schon vor dem Erlöschen nach lit g dürfen Vorkehrungen vorgeschrieben werden, soweit erforderlich.
    @key p29/abs2 -/
def vorbeugendeVorkehrungen (fallLitG erforderlichGegenVerletzung : Bool) : Bool := fallLitG && erforderlichGegenVerletzung

/-- Wer die Überlassung der Wasserbauten ohne Entgelt verlangen kann. -/
inductive Ueberlassung where
  /-- Die öffentlichen Körperschaften. -/
  | koerperschaften
  /-- Die Beteiligten. -/
  | beteiligte
  | keine
  deriving DecidableEq, Repr

/-- § 29 Abs 3 Satz 1 WRG: Ist die Erhaltung im öffentlichen Interesse, die öffentlichen Körperschaften; ist sie nur im Interesse von Beteiligten wünschenswert, diese.
    @key p29/abs3/satz1 -/
def ueberlassungVerlangbar (imOeffentlichenInteresseErforderlich nurInteresseDerBeteiligtenWuenschenswert : Bool) : Ueberlassung :=
  if imOeffentlichenInteresseErforderlich then .koerperschaften else if nurInteresseDerBeteiligtenWuenschenswert then .beteiligte else .keine

/-- § 29 Abs 3 Satz 2 WRG: Unter mehreren Körperschaften hat jene den Vorzug, die mit dem bisher Berechtigten einen Vertrag über die Übernahme abgeschlossen hat. Haben auch andere einen solchen Vertrag,
    sagt der Satz nicht, wer den Vorzug hat (`offen`). `nein`: kein Vorzug aus Satz 2.
    @key p29/abs3/satz2 -/
def hatVorzug (vertrag : Bool) (andereHaben : Bool) : Wertung :=
  if !vertrag then .nein else if andereHaben then .offen else .ja

/-- Wer eine nach dem Erlöschen verbliebene Anlage weiter erhalten muss. -/
inductive Erhalter where
  | uebernehmer
  | bisherBerechtigter
  /-- Niemand mehr nach § 29 Abs 4. -/
  | niemand
  /-- Die Überprüfung entfällt und die Ausführungsanzeige ist erstattet: Ob die Pflicht damit endet, sagt das Gesetz nicht. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 29 Abs 3 Satz 3, Abs 4 und Abs 6 Satz 2 WRG: Nach Überlassung die Übernehmer. Sonst der bisher Berechtigte, solange nicht durch Bescheid festgestellt ist, dass er den Anordnungen entsprochen hat.
    Entfällt die Überprüfung nach Abs 6 und ist die Ausführungsanzeige erstattet (`angezeigtStattUeberpruefung`), ergeht kein solcher Bescheid; das Gesetz sagt nicht, ob die Pflicht endet.
    @key p29/abs3/satz3
    @key p29/abs4
    @key p29/abs6/satz2 -/
def erhaltungspflicht (ueberlassen anordnungenBescheidmaessigBestaetigt angezeigtStattUeberpruefung : Bool) : Erhalter :=
  if ueberlassen then .uebernehmer
  else if anordnungenBescheidmaessigBestaetigt then .niemand
  else if angezeigtStattUeberpruefung then .nichtGeregelt
  else .bisherBerechtigter

/-- Wer die erst künftig fällig werdenden Entschädigungen zahlt (§ 29 Abs 3 Satz 3). -/
inductive Zahler where
  | uebernehmer
  /-- Satz 3 legt sie nicht auf die Übernehmer: nicht überlassen, kein Zwangsrecht aufrecht oder nicht erst künftig fällig. -/
  | nichtNachSatz3
  deriving DecidableEq, Repr

/-- § 29 Abs 3 Satz 3 WRG: Die künftig fällig werdenden Entschädigungen für aufrecht bleibende Zwangsrechte (§ 70 Abs 1) obliegen denjenigen, denen die Anlage überlassen wurde.
    @key p29/abs3/satz3 -/
def kuenftigeEntschaedigungen (ueberlassen zwangsrechtBleibtAufrecht erstKuenftigFaellig : Bool) : Zahler :=
  if ueberlassen && zwangsrechtBleibtAufrecht && erstKuenftigFaellig then .uebernehmer else .nichtNachSatz3

/-- § 29 Abs 5 WRG: Entbehrlich gewordene, nicht im Grundbuch eingetragene Dienstbarkeiten sind als erloschen auszusprechen.
    @key p29/abs5 -/
def dienstbarkeitErloschenAuszusprechen (entbehrlich imGrundbuch : Bool) : Bool := entbehrlich && !imGrundbuch

/-- § 29 Abs 6 Satz 1 WRG: Darf die Behörde im Erlöschensbescheid die Bekanntgabe nach Abs 7 oder Abs 8 statt der Überprüfung vorschreiben? Ja bei Anlagen ohne besondere Bedeutung; wer weder öffentliche
    Interessen in größerem Umfang berührt noch fremden Rechten nachteilig ist, gehört ausdrücklich dazu. Das Gesetz nennt das nur als Beispiel („ua.“): Sonst bleibt es `offen`.
    @key p29/abs6/satz1 -/
def bekanntgabeStattUeberpruefung (oeffentlicheInteressenInGroesseremUmfang fremdenRechtenNachteilig : Wertung) : Wertung :=
  match oeffentlicheInteressenInGroesseremUmfang, fremdenRechtenNachteilig with
  | .nein, .nein => .ja
  | _, _ => .offen

/-- Eine Ausführungsanzeige nach Abs 7, wahlweise mit Bestätigung nach Abs 8. -/
structure Ausfuehrungsanzeige where
  schriftlich : Bool
  mitBestaetigung : Bool
  bestaetigenderBefugt : Bool
  bestaetigenderAmBauUnbeteiligt : Bool
  deriving DecidableEq, Repr

/-- § 29 Abs 7 und 8 WRG: Ist die Anzeige vollständig? Schriftlich; wird nach Abs 8 bekannt gegeben, mit Bestätigung einer befugten, an den Arbeiten nicht beteiligten Person.
    @key p29/abs7/satz1
    @key p29/abs8 -/
def anzeigeVollstaendig (nachAbs8 : Bool) (a : Ausfuehrungsanzeige) : Bool :=
  a.schriftlich && (!nachAbs8 || (a.mitBestaetigung && a.bestaetigenderBefugt && a.bestaetigenderAmBauUnbeteiligt))

/-- Die Maßnahmen nach § 29a Abs 2 (Ziffern). -/
inductive Massnahme where
  /-- Z 1: Verschmutzung beseitigen und den Ausgangszustand wiederherstellen (unter Berücksichtigung der technischen Durchführbarkeit). -/
  | zurueckfuehren
  /-- Z 2: ernsthafte Gefährdung durch vor dem 7. Jänner 2013 genehmigt verursachte Verschmutzung beseitigen. -/
  | altlastGefaehrdung
  /-- Z 3: ohne Bericht: Gefährdung beseitigen. -/
  | gefaehrdungOhneBericht
  deriving DecidableEq, Repr

/-- § 29a Abs 1 WRG: Muss der Betreiber den Stand der Grundwasserverschmutzung ein letztes Mal bewerten? Bei endgültiger Einstellung der Tätigkeiten einer Anlage mit Tätigkeiten nach Anhang I.
    Die Bewertung richtet sich nach § 134a; die übrigen Pflichten nach § 29 bleiben.
    @key p29a/abs1 -/
def letzteBewertungNoetig (anhangITaetigkeit endgueltigEingestellt : Bool) : Bool := anhangITaetigkeit && endgueltigEingestellt

/-- § 29a Abs 2 WRG: Welche Maßnahmen bei endgültiger Einstellung. `bericht`: Bericht über den Ausgangszustand liegt vor. `erheblicheVerschmutzungGegenueberBericht` (Z 1), `ernsteGefaehrdungVorStichtag`: ernsthafte Gefährdung infolge
    vor dem 7. Jänner 2013 genehmigt verursachter Grundwasserverschmutzung (Z 2), `ernsteGefaehrdungGenehmigt`: ernsthafte Gefährdung infolge genehmigter gleichartiger Tätigkeiten (Z 3).
    @key p29a/abs2/satz1
    @key p29a/abs2/z1
    @key p29a/abs2/z2
    @key p29a/abs2/z3 -/
def stilllegungsMassnahmen (anhangIAnlage endgueltigEingestellt bericht erheblicheVerschmutzungGegenueberBericht ernsteGefaehrdungVorStichtag ernsteGefaehrdungGenehmigt : Bool) : List Massnahme :=
  if !(anhangIAnlage && endgueltigEingestellt) then []
  else if bericht then
    (if erheblicheVerschmutzungGegenueberBericht then [.zurueckfuehren] else []) ++ (if ernsteGefaehrdungVorStichtag then [.altlastGefaehrdung] else [])
  else if ernsteGefaehrdungGenehmigt then [.gefaehrdungOhneBericht] else []

/-- § 29a Abs 3 Satz 1 und 2 WRG: Sind Maßnahmen unverzüglich anzuzeigen und von der Behörde mit Frist aufzutragen? Sobald es nach Abs 2 welche gibt.
    @key p29a/abs3/satz1
    @key p29a/abs3/satz2 -/
def anzeigeNoetig (massnahmen : List Massnahme) : Bool := !massnahmen.isEmpty

/-- Die acht Buchstaben: jeder mit und ohne Voraussetzung. -/
theorem erloeschensgruende :
    erlischt (.verzicht true) = true ∧ erlischt (.verzicht false) = false ∧ erlischt (.nichtEinwendung true true true true) = true ∧
    erlischt (.nichtEinwendung true true true false) = false ∧ erlischt (.nichtEinwendung true false true true) = false ∧ erlischt (.zeitablauf true) = true ∧
    erlischt (.todBeiHoechstpersoenlich true false) = false ∧ erlischt (.todBeiHoechstpersoenlich true true) = true ∧ erlischt (.dauerndNach21a false) = false ∧
    erlischt (.zurueckgenommenOderEntzogen true) = true ∧ erlischt (.enteignung true) = true ∧ erlischt (.baufristVersaeumt true false) = false ∧
    erlischt (.baufristVersaeumt true true) = true ∧ erlischt (.unterbrechung true ⟨2020, 1, 1⟩ ⟨2023, 1, 1⟩ 36) = false ∧
    erlischt (.unterbrechung true ⟨2020, 1, 1⟩ ⟨2023, 1, 2⟩ 36) = true ∧ erlischt (.unterbrechung false ⟨2020, 1, 1⟩ ⟨2030, 1, 2⟩ 36) = false ∧ erlischt (.zweckWeg true false) = false ∧ erlischt (.zweckWeg true true) = true := by
  decide

/-- Die Wiederaufnahmefrist: nur bei allen Voraussetzungen; drei Jahre und zwölf Monate sind die Grenzen. -/
theorem wrg_wiederaufnahme_beispiele :
    wiederaufnahmefristSetzbar true 3 false .nein 12 = .ja ∧ wiederaufnahmefristSetzbar true 2 false .nein 12 = .nein ∧
    wiederaufnahmefristSetzbar true 3 false .ja 12 = .nein ∧ wiederaufnahmefristSetzbar true 3 false .nein 11 = .nein ∧
    wiederaufnahmefristSetzbar true 3 true .nein 12 = .nein ∧ wiederaufnahmefristSetzbar false 3 false .nein 12 = .nein ∧
    wiederaufnahmefristSetzbar true 3 false .offen 12 = .offen := by
  decide

/-- Entzogen wird erst nach wiederholter Mahnung mit Hinweis. -/
theorem entziehung_nur_nach_wiederholter_mahnung :
    istZuEntziehen 2 true true = true ∧ istZuEntziehen 1 true true = false ∧ istZuEntziehen 2 false true = false ∧ istZuEntziehen 3 true false = false := by
  decide

/-- Zeitablauf nimmt die Mitbenutzung mit; sonst bleibt sie nur mit Instandhaltung. -/
theorem mitbenutzung_nach_ablauf_weg :
    mitbenutzungNachErloeschen true true = .erlischt ∧ mitbenutzungNachErloeschen false true = .bleibtFuerRestdauer ∧
    mitbenutzungNachErloeschen false false = .nichtGeregelt := by
  decide

/-- Die Anzeige hemmt nur mit Plänen und rechtzeitig. -/
theorem wiederherstellung_beispiele :
    anzeigeHemmt true ⟨2025, 1, 10⟩ ⟨2025, 1, 10⟩ = .ja ∧ anzeigeHemmt true ⟨2025, 1, 10⟩ ⟨2025, 1, 14⟩ = .nein ∧
    anzeigeHemmt false ⟨2025, 1, 10⟩ ⟨2025, 1, 10⟩ = .nein ∧ anzeigeHemmt true ⟨2025, 1, 11⟩ ⟨2025, 1, 13⟩ = .offen ∧
    abaenderung .ja .ja false = .vorzuschreiben ∧ abaenderung .ja .nein true = .zulaessigMitSicherstellung ∧ abaenderung .ja .nein false = .unzulaessig ∧
    abaenderung .nein .ja true = .nichtNoetig ∧ abaenderung .offen .ja true = .offen ∧ abaenderung .ja .offen true = .offen ∧
    neueBewilligungNoetig true true = .nein ∧ neueBewilligungNoetig true false = .offen ∧ neueBewilligungNoetig false true = .offen := by
  decide +kernel

/-- Vorkehrungen, Überlassung, Vorzug und Erhaltung. -/
theorem wrg_vorkehrungen_beispiele :
    vorkehrungenAussprechen false false true = true ∧ vorkehrungenAussprechen false false false = false ∧ vorbeugendeVorkehrungen true true = true ∧
    vorbeugendeVorkehrungen false true = false ∧ ueberlassungVerlangbar true true = .koerperschaften ∧ ueberlassungVerlangbar false true = .beteiligte ∧
    ueberlassungVerlangbar false false = .keine ∧ hatVorzug true false = .ja ∧ hatVorzug true true = .offen ∧ hatVorzug false false = .nein ∧ hatVorzug false true = .nein ∧
    erhaltungspflicht true false false = .uebernehmer ∧ erhaltungspflicht false true false = .niemand ∧ erhaltungspflicht false false false = .bisherBerechtigter ∧
    erhaltungspflicht false false true = .nichtGeregelt ∧ erhaltungspflicht false true true = .niemand ∧ erhaltungspflicht true false true = .uebernehmer ∧
    kuenftigeEntschaedigungen true true true = .uebernehmer ∧ kuenftigeEntschaedigungen false true true = .nichtNachSatz3 ∧ kuenftigeEntschaedigungen true false true = .nichtNachSatz3 ∧
    kuenftigeEntschaedigungen true true false = .nichtNachSatz3 ∧
    dienstbarkeitErloschenAuszusprechen true false = true ∧ dienstbarkeitErloschenAuszusprechen true true = false ∧ dienstbarkeitErloschenAuszusprechen false false = false := by
  decide

/-- Kleine Anlagen: Bekanntgabe jedenfalls, wenn beides fehlt, sonst offen; die Anzeige nach Abs 8 braucht die Bestätigung. -/
theorem kleine_anlagen_beispiele :
    bekanntgabeStattUeberpruefung .nein .nein = .ja ∧ bekanntgabeStattUeberpruefung .ja .nein = .offen ∧ bekanntgabeStattUeberpruefung .nein .ja = .offen ∧
    bekanntgabeStattUeberpruefung .offen .nein = .offen ∧
    anzeigeVollstaendig false ⟨true, false, false, false⟩ = true ∧ anzeigeVollstaendig true ⟨true, true, true, false⟩ = false ∧
    anzeigeVollstaendig true ⟨true, true, true, true⟩ = true ∧ anzeigeVollstaendig false ⟨false, true, true, true⟩ = false := by
  decide

/-- Stilllegung: mit Bericht Z 1 und Z 2, ohne Bericht Z 3; keine Pflichten ohne Einstellung oder Anlage; Anzeige und Auftrag, sobald es Maßnahmen gibt. -/
theorem wrg_stilllegung_beispiele :
    stilllegungsMassnahmen true true true true true false = [.zurueckfuehren, .altlastGefaehrdung] ∧
    stilllegungsMassnahmen true true true false false true = [] ∧ stilllegungsMassnahmen true true false true true true = [.gefaehrdungOhneBericht] ∧
    stilllegungsMassnahmen true false true true true true = [] ∧ stilllegungsMassnahmen false true true true true true = [] ∧
    anzeigeNoetig [.zurueckfuehren] = true ∧ anzeigeNoetig [] = false ∧
    letzteBewertungNoetig true true = true ∧ letzteBewertungNoetig true false = false ∧ letzteBewertungNoetig false true = false := by
  decide

/-- § 29 Abs 1: Jeder der drei Gründe genügt für sich. -/
theorem vorkehrungen_jeder_grund :
    vorkehrungenAussprechen true false false = true ∧ vorkehrungenAussprechen false true false = true ∧
    vorkehrungenAussprechen false false true = true := by
  decide

end AustrianLawLean.WRG.Erloeschen28

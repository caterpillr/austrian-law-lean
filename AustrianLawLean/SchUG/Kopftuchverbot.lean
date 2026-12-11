import AustrianLawLean.Grundlagen.Bundesland
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.SchZG.Schuljahr

/-!
# Kopftuchverbot für Schülerinnen bis zur Vollendung des 14. Lebensjahrs (§ 43a, § 80b, § 82 Abs 29 SchUG)

Das Modul rechnet den **Wortlaut** des neuen § 43a SchUG (Fassung BGBl. I Nr. 117/2025) und der Strafbestimmung des § 80b SchUG: ab wann das Verbot gilt, für wen,
wo, bis zu welchem Alter, welche Schritte folgen und was die Erziehungsberechtigten trifft. **Ob die Regelung verfassungsmäßig ist, sagt das Modell nie**: Es gibt dafür keinen
Parameter, und die Rechtsprechung des VfGH zu einer früheren Regelung mit gleicher Nummer (G4/2020) wird nicht auf die neue übertragen. Das Modul hält keine Meinung zum Kopftuch
oder zu einer Religion; es rechnet nur, was der Gesetzestext an Voraussetzungen nennt.

Fassung: RIS, geltende Fassung am 11. Dezember 2026, CC BY 4.0. Schulunterrichtsgesetz (SchUG, Gesetzesnummer 10009600): § 1 (`NOR40136221`), § 43a (`NOR40273735`, Inkrafttretensdatum
1. 9. 2026, „zuletzt geändert durch BGBl. I Nr. 117/2025“, ausgegeben am 30. 12. 2025), § 44 Abs 1 (`NOR40273727`), § 80b (`NOR40273736`, ebenso), § 82 (`NOR40282004`, Abs 29 Z 1 in der
Fassung der Novelle BGBl. I Nr. 76/2026, ausgegeben am 29. 7. 2026; die aktuelle Fassung des Paragraphen gilt seit 3. 12. 2026 durch BGBl. I Nr. 105/2026, dort geändert ist Abs 31).
Privatschulgesetz (Gesetzesnummer 10009266): § 2b (`NOR40273750`), § 24 (`NOR40273748`). Schulzeitgesetz 1985 § 2 Abs 1 (`NOR40244978`). Eine kundgemachte künftige Fassung von § 43a und § 80b gibt es nicht
(Abfrage der Fassung vom 31. 12. 2030: dieselbe Fassung).

Zitate (Absätze nach der Zählung des Gesetzes; wörtlich, auch die Schreibweise „Erziehungsberechtigen“ in Abs 1 steht so im RIS-Text):
* **§ 43a Abs 1 SchUG:** „Um die bestmögliche Entwicklung und Entfaltung aller Schülerinnen und Schüler im Sinne des Kindeswohls sicherzustellen und insbesondere die Selbstbestimmung, Gleichberechtigung und Sichtbarkeit von Mädchen zu fördern, ist es Schülerinnen bis zur Vollendung des 14. Lebensjahrs untersagt, ein Kopftuch, welches das Haupt nach islamischen Traditionen verhüllt, zu tragen. Das Verbot gilt in der Schule, nicht jedoch im dislozierten Unterricht oder bei Schulveranstaltungen und schulbezogenen Veranstaltungen außerhalb der Schule. Die Erziehungsberechtigen sind verpflichtet, für die Befolgung des Verbots zu sorgen.“
* **§ 43a Abs 2 SchUG:** „Bei einem erstmaligen Verstoß gegen das Verbot gemäß Abs. 1 hat die Schulleitung unverzüglich mit der betroffenen Schülerin sowie deren Erziehungsberechtigten ein Gespräch zu führen, um die Hintergründe des Verstoßes zu klären. Die Schulleitung kann sich dabei von einer Lehrperson vertreten lassen und unter Berücksichtigung der Umstände des Einzelfalls weitere Lehrpersonen oder andere geeignete Personen beiziehen. Im Rahmen des Gesprächs ist auch ein Informationsschreiben für die Erziehungsberechtigten über das Verbot gemäß Abs. 1 und die Konsequenzen bei weiteren Verstößen nachweislich zu übergeben.“
* **§ 43a Abs 3 SchUG:** „Kommt es nach dem Gespräch gemäß Abs. 2 zu einem erneuten Verstoß gegen das Verbot gemäß Abs. 1, hat die Schulleitung die zuständige Schulbehörde zu verständigen. Diese hat die Schülerin sowie deren Erziehungsberechtigte unverzüglich und nachweislich zu einem verpflichtenden Gespräch zu laden. In der Ladung ist auf die Konsequenzen bei ungerechtfertigter Nichtteilnahme am Gespräch und bei weiteren Verstößen gegen das Verbot gemäß Abs. 1 hinzuweisen. Die zuständige Schulbehörde hat dem Gespräch die Schulleitung oder eine von dieser bestimmten Vertretung beizuziehen, weitere Personen können beigezogen werden. Mit der Schülerin und den Erziehungsberechtigten sind die Gründe für den erneuten Verstoß gegen das Verbot gemäß Abs. 1 zu erheben. Weiters sind die Erziehungsberechtigten nachweislich über ihre Verpflichtung zur Mitwirkung an Bildung und Erziehung und über die Pflicht, für die Befolgung des Verbotes gemäß Abs. 1 zu sorgen, aufzuklären. Das Stattfinden des Gesprächs ist zu dokumentieren.“
* **§ 43a Abs 4 SchUG:** „Wird nach dem gemäß Abs. 3 anberaumten Gespräch weiterhin gegen das Verbot gemäß Abs. 1 verstoßen, auch an einer anderen Schule, so hat die Schulleitung dies der zuständigen Schulbehörde mitzuteilen. Ein weiteres Gespräch gemäß Abs. 3 ist nicht mehr erforderlich. In diesem Fall hat die zuständige Schulbehörde auch den zuständigen Kinder- und Jugendhilfeträger gemäß § 37 des Bundes-Kinder- und Jugendhilfegesetzes 2013, BGBl. I Nr. 69/2013, zu verständigen.“
* **§ 80b Abs 1 SchUG:** „Verwaltungsübertretungen nach diesem Bundesgesetz sind durch die zuständige Schulbehörde bei der Bezirksverwaltungsbehörde zur Anzeige zu bringen und von dieser mit einer Geldstrafe von 150 € bis zu 800 €, im Fall der Uneinbringlichkeit mit Ersatzfreiheitsstrafe bis zu zwei Wochen, zu bestrafen.“
* **§ 80b Abs 2 SchUG (Z 3 und 4; Z 1 und 2 betreffen § 44 und sind nicht modelliert):** „Eine Verwaltungsübertretung nach diesem Bundesgesetz begeht, wer als Erziehungsberechtigter […] 3. die Pflicht zur Teilnahme an einem Gespräch mit der Schulbehörde gemäß § 43a Abs. 3 zweiter Satz nicht erfüllt oder 4. die Pflicht, für die Befolgung des Verbots gemäß § 43a Abs. 1 zu sorgen, nicht erfüllt, indem die Schülerin nach dem gemäß § 43a Abs. 3 zweiter Satz anberaumten Gespräch a) erneut an einem Schultag oder b) erneut nach dem Verstoß gemäß lit. a an jeweils mehr als fünf aufeinander- oder nicht aufeinanderfolgenden Schultagen bis zur Vollendung des 14. Lebensjahres das Verbot nicht befolgt.“
* **§ 82 Abs 29 Z 1 SchUG (Fassung seit der Novelle BGBl. I Nr. 76/2026):** „Die Bestimmungen dieses Bundesgesetzes in der Fassung des Bundesgesetzes BGBl. I Nr. 117/2025 treten wie folgt in bzw. außer Kraft: 1. § 43a samt Überschrift, der ab Beginn des Schuljahres 2026/27 anzuwenden ist, § 44 Abs. 5 bis 9, § 47 Abs. 2, § 48 samt Überschrift, § 49 samt Überschrift, § 58 Abs. 2, § 61 Abs. 2 Z 1 und 2, § 73 Abs. 3a sowie § 80b samt Überschrift treten mit 1. September 2026 in Kraft;“
* **BGBl. I Nr. 76/2026, Art 3:** „In § 82 Abs. 29 Z 1 wird vor der Wendung „§ 44 Abs. 5 bis 9“ die Wendung „der ab Beginn des Schuljahres 2026/27 anzuwenden ist,“ eingefügt.“
* **§ 1 Abs 1 SchUG (Geltungsbereich):** „Dieses Bundesgesetz gilt für die öffentlichen und die mit dem Öffentlichkeitsrecht ausgestatteten Schulen der im Schulorganisationsgesetz, BGBl. Nr. 242/1962, geregelten Schularten mit Ausnahme deren in Semester gegliederte Sonderformen.“
* **§ 2b PrivSchG:** „§ 43a des Schulunterrichtsgesetzes, BGBl. Nr. 472/1986, ist auf Privatschulen anzuwenden.“
* **§ 24 Abs 2 PrivSchG** wiederholt für Privatschulen dieselben Tatbestände und denselben Strafrahmen: „Wer als Erziehungsberechtigter 1. die Pflicht zur Teilnahme an einem Gespräch mit der Schulbehörde gemäß § 43a Abs. 3 zweiter Satz des Schulunterrichtsgesetzes nicht erfüllt oder 2. die Pflicht, für die Befolgung des Verbots gemäß § 43a Abs. 1 des Schulunterrichtsgesetzes zu sorgen, nicht erfüllt, […] begeht eine Verwaltungsübertretung, die durch die zuständige Schulbehörde bei der Bezirksverwaltungsbehörde zur Anzeige zu bringen und von dieser mit einer Geldstrafe von 150 € bis zu 800 €, im Fall der Uneinbringlichkeit mit Ersatzfreiheitsstrafe bis zu zwei Wochen, zu bestrafen ist.“
* **§ 44 Abs 1 SchUG (nur die Begriffsbestimmung):** „[…] bei Unterricht außerhalb einer für schulische Zwecke gewidmeten Liegenschaft (dislozierter Unterricht), bei Schulveranstaltungen (§ 13) und bei schulbezogenen Veranstaltungen (§ 13a) […]“
* **§ 2 Abs 1 SchZG:** „Das Schuljahr beginnt in den Bundesländern Burgenland, Niederösterreich und Wien am ersten Montag, in den Bundesländern Kärnten, Oberösterreich, Salzburg, Steiermark, Tirol und Vorarlberg am zweiten Montag im September und dauert bis zum Beginn des nächsten Schuljahres.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

* **VfGH G76/2026 ua** (25. 6. 2026, `ECLI:AT:VFGH:2026:G76.2026`, Rechtssatz `JFR_20260625_26G00076_01`, Volltext `JFT_20260625_26G00076_00`): Der VfGH **wies Individualanträge** auf Aufhebung von § 43a, § 80b Abs 2 Z 3 und Z 4 und einer Wortfolge in § 82 Abs 29 Z 1 SchUG sowie von Bestimmungen des Privatschulgesetzes **als unzulässig zurück**. Der Leitsatz spricht von der „Zurückweisung von Individualanträgen auf Aufhebung von Bestimmungen des SchulunterrichtsG und PrivatschulG betreffend das Kopftuchverbot für Mädchen unter 14 Jahren mangels Vorliegens der aktuellen Betroffenheit; keine Vorwirkungen für die antragstellenden Parteien durch die noch nicht in Kraft getretenen Verbotsregelungen“. Aus dem Rechtssatz: „Die Verbotsregelungen sind im vorliegenden Fall noch nicht in Kraft getreten.“ Der VfGH gab das Inkrafttreten nach dem damaligen Wortlaut wieder: „§82 Abs29 Z1 SchUG bestimmt, dass §§43a und 80b SchUG mit 1. September 2026 in Kraft treten“ (Volltext, Rn 36); der Zusatz „der ab Beginn des Schuljahres 2026/27 anzuwenden ist,“ kam erst mit BGBl. I Nr. 76/2026 (die RIS-Fassung vom 25. 6. 2026 hat ihn nicht, die vom 30. 7. 2026 hat ihn). **Eine Aussage zur Verfassungsmäßigkeit** von § 43a SchUG trifft die Entscheidung **nicht**; sie wies die Anträge nur wegen fehlender aktueller Betroffenheit zurück (Zulässigkeit: `BVG/Individualantrag.lean`, Praxisfall 29).
* **VfGH G4/2020** (11. 12. 2020, `ECLI:AT:VFGH:2020:G4.2020`) betrifft **§ 43a SchUG in der Fassung BGBl. I Nr. 54/2019**, eine andere Regelung (Verbot weltanschaulich oder religiös geprägter Bekleidung mit Verhüllung des Hauptes bis zum Ende des Schuljahres, in dem das 10. Lebensjahr vollendet wird; Geldstrafe bis 440 €). Der VfGH hob sie auf. Das Modell überträgt das nicht auf die neue Fassung (Spannung unten; Maßstab: `BVG/SchuleNeutralitaet.lean`, Praxisfall 28).
* **Keine weitere Entscheidung zur neuen Fassung gefunden** (RIS, 11. 12. 2026): Die Norm-Abfrage „SchulunterrichtsG §43a“ ergab beim VfGH zwei Treffer (G4/2020 und G76/2026 ua), beim VwGH, BVwG und LVwG je null; „SchUG §43a“ bei Justiz null; „SchulunterrichtsG §80b“ beim VfGH einen Treffer (G76/2026 ua). Das heißt nur „nicht gefunden“ (die Suche geht nach der im RIS verschlagworteten Norm).

## Befunde

* **In Kraft und anzuwenden sind zwei Stichtage** (`inKraftAm`, `anzuwendenAm`, `schulbeginn_2026`): § 43a und § 80b sind seit 1. 9. 2026 in Kraft (§ 82 Abs 29 Z 1), § 43a ist nach dem Zusatz „der ab Beginn des Schuljahres 2026/27 anzuwenden ist“ erst ab dem Schuljahresbeginn anzuwenden; das Schuljahr beginnt im Osten am ersten Montag im September (7. 9. 2026, Wien, Niederösterreich, Burgenland), sonst am zweiten (14. 9. 2026). Dazwischen (1. bis 6. 9. im Osten, 1. bis 13. 9. im Westen) ist die Regelung in Kraft, aber nach dem Wortlaut noch nicht anzuwenden (Ausgang `nichtErfasst .nochNichtAnzuwenden`). Dass der Zusatz „der ab Beginn des Schuljahres 2026/27 anzuwenden ist“ sich auf § 43a bezieht („der“), ist die Lesart des Modells nach dem Satzbau. Für § 80b nennt der Wortlaut keinen späteren Anwendungsbeginn; strafbar wird ohnehin erst, wer nach einem Gespräch weiter nicht für die Befolgung sorgt. Auch für **Privatschulen** gilt im Modell derselbe Schulbeginn: § 2b PrivSchG verweist auf § 43a als Ganzes, § 29 Abs 15 PrivSchG setzt § 2b und § 24 mit 1. 9. 2026 in Kraft und enthält keinen eigenen Zusatz zum Anwendungsbeginn (**Lesart**, keine Rechtsprechung).
* **Alter: eine Lesart am Geburtstag** (`unterAltersgrenze`, `alter_nur_am_geburtstag_offen`): „bis zur Vollendung des 14. Lebensjahrs“. Nach der Konvention des Repositories (Lebensjahr mit dem Beginn des Geburtstags vollendet, `Datum.vollendetAmAnfang`; so rechnet VwGH 95/08/0240 das Alter als Dauerzustand, siehe `Grundlagen/Lebensalter.lean`; § 903 Satz 1 ABGB regelt den Erwerb eines Rechts an einem bestimmten Tag und ist hier nur die Anknüpfung des Repositories für das Mindestalter) endet das Verbot am 14. Geburtstag; nach der Lesart, der Rechtsverlust trete erst mit dem Ende des Geburtstags ein (VwGH 84/03/0354 zu § 4 Abs 1 VStG, siehe ebenda, Abschnitt „Spannungen“), erst mit dessen Ablauf. Beide Lesarten haben Rechtsprechung zum Lebensalter, **keine zu § 43a**. Die Höchstgrenze „bis zur Vollendung“ ist ein Schluss des Modells aus beiden Lesarten, kein Satz der Rechtsprechung. Das Modell lässt deshalb nur den Tag des 14. Geburtstags **offen**; den Tag davor gilt das Verbot, den Tag danach nicht mehr.
* **Nur Erziehungsberechtigte sind nach § 80b strafbar** (`z3Erfuellt`, `z4aErfuellt`, `z4bErfuellt`): „wer als Erziehungsberechtigter“. Der Wortlaut des § 80b nennt die Schülerin nicht als Täterin. Welche anderen Folgen das SchUG für die Schülerin vorsieht (etwa Erziehungsmittel des § 47), ist nicht modelliert. Voraussetzung ist in beiden Ziffern ein nach § 43a Abs 3 zweiter Satz **anberaumtes** Gespräch (Wortlaut „anberaumten“, nicht „geführten“).
* **Strafrahmen** (`imStrafrahmen`): Geldstrafe von 150 € bis 800 €, Ersatzfreiheitsstrafe bis zu zwei Wochen (14 Tage); 149,99 € liegt unter, 800,01 € über dem Rahmen (`strafrahmen_grenzen`).
* **Schwelle in lit b** (`z4bErfuellt`): „mehr als fünf“ Schultage; fünf genügen nicht, sechs schon (`z4_grenzen`). Wie „jeweils“ gemeint ist (wiederholt je mehr als fünf Schultage, mehrere Übertretungen), sagt der Wortlaut nicht; das Modell rechnet **eine** Schwelle (**Lesart**), keine Rechtsprechung dazu gefunden.
* **Verfassungsmäßigkeit bleibt offen** (`beurteile`, `verfassung_immer_offen`): Die Beurteilung trägt neben dem Wortlaut-Ergebnis ein Feld `verfassung`, das nie etwas anderes als `offen` ist (kein Parameter, kein Weg zu `ja` oder `nein`). `untersagt` heißt nur: Der Wortlaut verbietet es; das sagt nichts darüber, ob die Norm verfassungsgemäß ist.
* **Ein `nichtErfasst` heißt nicht „erlaubt“** (`nichtErfasst_ist_nicht_erlaubt`): Außerhalb von § 43a (Ort, Alter, Zeit, andere Kleidung) können Hausordnung oder andere Rechtsvorschriften etwas anderes regeln; das ist nicht modelliert.

## Spannungen

### Der VfGH hob 2020 einen früheren § 43a SchUG auf; seit 2026 gilt unter derselben Nummer eine andere Regelung
**Art:** Novelle

**Wortlaut:** § 43a Abs 1 SchUG idF BGBl. I Nr. 117/2025 (`NOR40273735`): „[…] ist es Schülerinnen bis zur Vollendung des 14. Lebensjahrs untersagt, ein Kopftuch, welches das Haupt nach islamischen Traditionen verhüllt, zu tragen.“

**Rechtsprechung:** VfGH G4/2020, 11. 12. 2020 (zu § 43a SchUG idF BGBl. I Nr. 54/2019, Abs 1: „bis zum Ende des Schuljahres, in welchem sie das 10. Lebensjahr vollenden, das Tragen weltanschaulich oder religiös geprägter Bekleidung, mit der eine Verhüllung des Hauptes verbunden ist, untersagt“): „§43a SchUG, BGBl 472/1986 (WV), idF BGBl I 54/2019 ist wegen Verstoßes gegen Art7 B-VG und Art2 StGG in Verbindung mit Art9 Abs1 EMRK und Art14 Abs2 StGG als verfassungswidrig aufzuheben.“ Zur neuen Fassung liegt keine Sachentscheidung vor (VfGH G76/2026 ua, 25. 6. 2026: Zurückweisung mangels aktueller Betroffenheit).

**Modell:** Das Modell folgt dem geltenden Wortlaut (`pruefe`). Die Entscheidung G4/2020 betrifft eine frühere Fassung mit anderem Alter (10 statt 14), anderem Wortlaut und anderem Ziel und bindet das Modell nicht für die neue; ob ihre Gründe auf die neue Regelung passen, ist eine Frage, die der VfGH noch nicht beantwortet hat (`verfassung_immer_offen`; der Maßstab von G4/2020 steht nur wörtlich in `BVG/SchuleNeutralitaet.lean`).

## Nicht modelliert

* Die übrigen Bestimmungen derselben Novelle (BGBl. I Nr. 117/2025): § 44 Abs 5 bis 9 (Mitwirkungspflichten, Perspektivengespräch), § 47 Abs 2, §§ 48 und 49 (Verständigungspflichten, Ausschluss), § 58 Abs 2, § 61 Abs 2, § 73 Abs 3a, § 80b Abs 2 Z 1 und 2; ebenso § 82j (außer Kraft seit Ablauf des 31. 8. 2026) und die Änderungen von Pflichtschulerhaltungs-Grundsatzgesetz und Schulpflichtgesetz 1985.
* Was ein „Kopftuch, welches das Haupt nach islamischen Traditionen verhüllt“ ist (Wertung, Voreinstellung `offen`), was anderes Tragen betrifft (Schal, Mütze, Verband), und ob das Verbot im Religionsunterricht, im Betreuungsteil ganztägiger Schulformen und an Schulen außerhalb von § 1 SchUG und § 2b PrivSchG gilt (Ausgang `offen .schule`).
* Das Verwaltungsstrafverfahren (VStG: Verschulden, Verjährung, Rechtfertigung bei Nichtteilnahme am Gespräch; das Modell setzt dafür die Wertung `ungerechtfertigt`, und liest eine gerechtfertigte Nichtteilnahme als Ausschluss von Z 3, ein Schluss aus § 43a Abs 3 Satz 3), die Zuständigkeit der Schulbehörde im Einzelnen, die Verständigung des Kinder- und Jugendhilfeträgers nach § 37 B-KJHG und der Schuljahresbeginn an Berufsschulen und Schulen mit eigener Regelung (SchZG §§ 5 ff.).
* Das Rundschreiben des Bildungsministeriums („Vorabinformationen für die Erziehungsberechtigten“, im Volltext von G76/2026 genannt; ein Erlass, nicht gelesen) und die Materialien (ErläutRV 298 BlgNR XXVIII. GP, nicht gelesen).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.SchUG.Kopftuchverbot

open AustrianLawLean.Grundlagen (Datum Bundesland)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Inkrafttreten und Anwendung (§ 82 Abs 29 Z 1 SchUG, § 2 Abs 1 SchZG) -/

/-- § 82 Abs 29 Z 1 SchUG: § 43a und § 80b treten mit 1. September 2026 in Kraft. -/
def inkrafttreten : Datum := ⟨2026, 9, 1⟩

/-- Tag im September (1 bis 7) des ersten Montags im September des Jahres `j`, aus der Kalenderrechnung (`Datum.wochentag`: 0 ist Montag). Eingabe für `SchZG.Schuljahr.schulbeginnTag`. -/
def ersterMontagImSeptember (j : Nat) : Nat := 1 + (7 - Datum.wochentag ⟨j, 9, 1⟩) % 7

/-- § 2 Abs 1 SchZG: Beginn des Schuljahres, das im September des Jahres `j` beginnt (Osten: erster Montag, sonst zweiter Montag im September). -/
def schulbeginn (bl : Bundesland) (j : Nat) : Datum :=
  ⟨j, 9, SchZG.Schuljahr.schulbeginnTag bl (ersterMontagImSeptember j)⟩

/-- § 82 Abs 29 Z 1: Ist § 43a am Tag `tag` in Kraft (ab 1. 9. 2026)? -/
def inKraftAm (tag : Datum) : Bool := Datum.le inkrafttreten tag

/-- § 82 Abs 29 Z 1 SchUG idF BGBl. I Nr. 76/2026: § 43a ist, so der Zusatz, „ab Beginn des Schuljahres 2026/27 anzuwenden“. Ist § 43a am Tag `tag` im Bundesland `bl`
    anzuwenden (ab dem Schulbeginn 2026 nach § 2 Abs 1 SchZG)? -/
def anzuwendenAm (bl : Bundesland) (tag : Datum) : Bool := Datum.le (schulbeginn bl 2026) tag

/-- Der Schulbeginn 2026/27: im Osten Montag, 7. September 2026, sonst Montag, 14. September 2026 (und beide Tage sind Montage; `Datum.wochentag` 0). -/
theorem schulbeginn_2026 :
    schulbeginn .wien 2026 = ⟨2026, 9, 7⟩ ∧ schulbeginn .niederoesterreich 2026 = ⟨2026, 9, 7⟩ ∧ schulbeginn .burgenland 2026 = ⟨2026, 9, 7⟩ ∧
    schulbeginn .tirol 2026 = ⟨2026, 9, 14⟩ ∧ schulbeginn .steiermark 2026 = ⟨2026, 9, 14⟩ ∧
    (∀ bl : Bundesland, Datum.wochentag (schulbeginn bl 2026) = 0) := by
  refine ⟨by decide, by decide, by decide, by decide, by decide, ?_⟩
  intro bl
  cases bl <;> decide

/-- Grenzen beidseitig: Am 31. 8. 2026 noch nicht, am 1. 9. 2026 in Kraft. Anzuwenden: im Osten am 6. 9. 2026 noch nicht, am 7. 9. 2026 ja; im Westen am 13. 9. 2026 noch nicht, am 14. 9. 2026 ja. -/
theorem stichtage_grenzen :
    inKraftAm ⟨2026, 8, 31⟩ = false ∧ inKraftAm ⟨2026, 9, 1⟩ = true ∧
    anzuwendenAm .wien ⟨2026, 9, 6⟩ = false ∧ anzuwendenAm .wien ⟨2026, 9, 7⟩ = true ∧
    anzuwendenAm .tirol ⟨2026, 9, 13⟩ = false ∧ anzuwendenAm .tirol ⟨2026, 9, 14⟩ = true := by
  decide

/-- Wer § 43a anzuwenden hat, für den ist die Regelung auch in Kraft (der Schulbeginn liegt nicht vor dem 1. 9. 2026): Satz über jedes Land und jeden Tag. -/
theorem anzuwenden_impliziert_in_kraft (bl : Bundesland) (tag : Datum) (h : anzuwendenAm bl tag = true) : inKraftAm tag = true := by
  have hj : (schulbeginn bl 2026).jahr = 2026 := by cases bl <;> rfl
  have hm : (schulbeginn bl 2026).monat = 9 := by cases bl <;> rfl
  have ht : 1 ≤ (schulbeginn bl 2026).tag := by cases bl <;> decide
  unfold anzuwendenAm at h
  unfold inKraftAm
  have ij : inkrafttreten.jahr = 2026 := rfl
  have im : inkrafttreten.monat = 9 := rfl
  have it : inkrafttreten.tag = 1 := rfl
  simp only [Datum.le, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at h ⊢
  omega

/-! ## Alter: „bis zur Vollendung des 14. Lebensjahrs“ (§ 43a Abs 1) -/

/-- Lesart A: Das Verbot endet am 14. Geburtstag (das 14. Lebensjahr ist mit Beginn dieses Tages vollendet; Konvention des Repositories, `Datum.vollendetAmAnfang`, entspricht der Rechnung
    von VwGH 95/08/0240 zum Alter als Dauerzustand; `Grundlagen/Lebensalter.lean`). `true`: das Verbot gilt noch. -/
def verbotNachLesartBeginn (geb tag : Datum) : Bool := !Datum.vollendetAmAnfang geb tag 14

/-- Lesart B: Das Verbot endet erst mit dem Ablauf des 14. Geburtstags (Rechtsverlust erst mit Ende dieses Tages, VwGH 84/03/0354, `Datum.vollendetNachAblauf`). `true`: das Verbot gilt noch. -/
def verbotNachLesartEnde (geb tag : Datum) : Bool := !Datum.vollendetNachAblauf geb tag 14

/-- Gilt das Verbot nach dem Alter noch? `ja`: nach beiden Lesarten; `nein`: nach keiner; `offen`: die Lesarten gehen auseinander (nur am 14. Geburtstag,
    `alter_nur_am_geburtstag_offen`). Dass das Verbot erst mit dem Ablauf des 14. Geburtstags endet, ist keine feststehende Tatsache, sondern eine Lesart (keine Rechtsprechung zu § 43a). -/
def unterAltersgrenze (geb tag : Datum) : Wertung :=
  if verbotNachLesartBeginn geb tag then .ja
  else if verbotNachLesartEnde geb tag then .offen
  else .nein

/-- Grenzen beidseitig (Geburtstag am 15. November 2014): am 14. November 2028 (Tag vor dem 14. Geburtstag) `ja`, am 15. November 2028 (Geburtstag) `offen`, am 16. November 2028 `nein`. -/
theorem alter_grenzen :
    unterAltersgrenze ⟨2014, 11, 15⟩ ⟨2028, 11, 14⟩ = .ja ∧ unterAltersgrenze ⟨2014, 11, 15⟩ ⟨2028, 11, 15⟩ = .offen ∧
    unterAltersgrenze ⟨2014, 11, 15⟩ ⟨2028, 11, 16⟩ = .nein := by
  decide

/-- Die Rechenregel: Nach Lesart A gilt das Verbot genau an den Tagen vor dem 14. Geburtstag (`Datum.lt tag (Datum.geburtstag geb 14)`). -/
theorem lesart_beginn_iff (geb tag : Datum) :
    verbotNachLesartBeginn geb tag = true ↔ Datum.lt tag (Datum.geburtstag geb 14) = true := by
  simp only [verbotNachLesartBeginn, Datum.vollendetAmAnfang, Datum.le, Datum.lt, Bool.not_eq_true', Bool.or_eq_false_iff, Bool.and_eq_false_iff,
    Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, decide_eq_false_iff_not, beq_iff_eq, beq_eq_false_iff_ne, ne_eq]
  omega

/-- Nach Lesart B gilt das Verbot an den Tagen bis einschließlich zum 14. Geburtstag (`Datum.le tag (Datum.geburtstag geb 14)`). -/
theorem lesart_ende_iff (geb tag : Datum) :
    verbotNachLesartEnde geb tag = true ↔ Datum.le tag (Datum.geburtstag geb 14) = true := by
  simp only [verbotNachLesartEnde, Datum.vollendetNachAblauf, Datum.le, Datum.lt, Bool.not_eq_true', Bool.or_eq_false_iff, Bool.and_eq_false_iff,
    Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, decide_eq_false_iff_not, beq_iff_eq, beq_eq_false_iff_ne, ne_eq]
  omega

/-- Die Lesarten gehen nur am 14. Geburtstag auseinander: Ist das Ergebnis `offen`, ist der Tag der Geburtstag selbst (nicht davor, nicht danach). -/
theorem alter_nur_am_geburtstag_offen (geb tag : Datum) (h : unterAltersgrenze geb tag = .offen) :
    Datum.le tag (Datum.geburtstag geb 14) = true ∧ Datum.le (Datum.geburtstag geb 14) tag = true := by
  unfold unterAltersgrenze at h
  split at h
  · simp at h
  · split at h
    · rename_i h1 h2
      have h1' : verbotNachLesartBeginn geb tag = false := by simpa using h1
      have h2' := (lesart_ende_iff geb tag).mp h2
      refine ⟨h2', ?_⟩
      have h3 : Datum.lt tag (Datum.geburtstag geb 14) = false := by
        cases hl : Datum.lt tag (Datum.geburtstag geb 14)
        · rfl
        · exact absurd ((lesart_beginn_iff geb tag).mpr hl) (by simp [h1'])
      simp only [Datum.lt, Datum.le, Bool.or_eq_false_iff, Bool.and_eq_false_iff, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq,
        decide_eq_false_iff_not, beq_iff_eq, beq_eq_false_iff_ne, ne_eq] at h3 ⊢
      omega
    · simp at h

/-! ## Der Tatbestand des Abs 1 -/

/-- Welche Schule: nach § 1 Abs 1 SchUG die öffentlichen und die mit dem Öffentlichkeitsrecht ausgestatteten Schulen; nach § 2b PrivSchG die Privatschulen;
    sonst nicht ausdrücklich geregelt (das Modell entscheidet nicht). -/
inductive Schule where
  /-- Öffentliche Schule oder Schule mit Öffentlichkeitsrecht (§ 1 Abs 1 SchUG). -/
  | oeffentlichOderMitOeffentlichkeitsrecht
  /-- Privatschule (§ 2b PrivSchG: § 43a „ist auf Privatschulen anzuwenden“). § 2b und § 24 PrivSchG treten nach § 29 Abs 15 PrivSchG mit 1. 9. 2026 in Kraft, ohne einen eigenen Zusatz
      zum Anwendungsbeginn; das Modell wendet auch hier den Schulbeginn des Zusatzes in § 82 Abs 29 Z 1 SchUG an (**Lesart**, weil § 2b auf § 43a als Ganzes verweist; nicht entschieden). -/
  | privatschule
  /-- Andere Einrichtung (weder von § 1 Abs 1 SchUG noch ausdrücklich von § 2b PrivSchG genannt): nicht entschieden. -/
  | sonstige
  deriving DecidableEq, Repr

/-- Wo das Tragen stattfindet: Das Verbot „gilt in der Schule, nicht jedoch im dislozierten Unterricht oder bei Schulveranstaltungen und schulbezogenen Veranstaltungen außerhalb der Schule“. -/
inductive Ort where
  | inDerSchule
  /-- Unterricht außerhalb einer für schulische Zwecke gewidmeten Liegenschaft (§ 44 Abs 1). -/
  | dislozierterUnterricht
  /-- Schulveranstaltung (§ 13) oder schulbezogene Veranstaltung (§ 13a) außerhalb der Schule. -/
  | veranstaltungAusserhalb
  deriving DecidableEq, Repr

/-- Der Sachverhalt einer Prüfung nach § 43a Abs 1 Satz 1 und 2. Alle Felder außer `kopftuch` sind Tatsachen des Falls (der Aufrufer entnimmt sie dem Sachverhalt);
    `kopftuch` ist eine Wertung („ein Kopftuch, welches das Haupt nach islamischen Traditionen verhüllt“), Voreinstellung `offen`. -/
structure Sachverhalt where
  /-- Land der Schule (für den Schulbeginn nach § 2 Abs 1 SchZG). -/
  bundesland : Bundesland
  /-- Art der Schule. -/
  schule : Schule
  /-- Ist die Person eine Schülerin dieser Schule (Tatsache; Wortlaut: „Schülerinnen“)? -/
  schuelerin : Bool
  /-- Geburtsdatum. -/
  geburtsdatum : Datum
  /-- Der Tag, an dem das Tragen stattfindet (oder an dem geprüft wird). -/
  tag : Datum
  /-- Ort des Tragens. -/
  ort : Ort
  /-- Ist es „ein Kopftuch, welches das Haupt nach islamischen Traditionen verhüllt“ (Auslegung des Wortlauts, Wertung)? -/
  kopftuch : Wertung := .offen

/-- Warum § 43a Abs 1 den Fall nicht erfasst. -/
inductive Grund where
  /-- Am Tag war § 43a noch nicht in Kraft (vor dem 1. 9. 2026). -/
  | nochNichtInKraft
  /-- In Kraft, aber nach § 82 Abs 29 Z 1 noch nicht anzuwenden (vor dem Schulbeginn des Schuljahres 2026/27). -/
  | nochNichtAnzuwenden
  /-- Keine Schülerin (Wortlaut: „Schülerinnen“). -/
  | keineSchuelerin
  /-- Dislozierter Unterricht oder Veranstaltung außerhalb der Schule (Satz 2). -/
  | ortNichtErfasst
  /-- Das 14. Lebensjahr ist nach beiden Lesarten vollendet. -/
  | altersgrenzeErreicht
  /-- Es ist kein „Kopftuch, welches das Haupt nach islamischen Traditionen verhüllt“. -/
  | keinKopftuchDerArt
  deriving DecidableEq, Repr

/-- Woran ein offenes Ergebnis hängt. -/
inductive Stufe where
  | schule
  | alter
  | kopftuch
  deriving DecidableEq, Repr

/-- Ergebnis der Prüfung nach dem **Wortlaut** von § 43a Abs 1. `untersagt` heißt nur: Der Wortlaut untersagt das Tragen. Es sagt **nichts** über die Verfassungsmäßigkeit.
    `nichtErfasst` heißt nur: § 43a Abs 1 erfasst den Fall nicht; es heißt **nicht** „erlaubt“ (andere Vorschriften sind nicht geprüft). `offen` heißt: Das Modell entscheidet
    nicht, die Stufe nennt, woran es hängt; es darf nie wie „untersagt“ oder „erlaubt“ gelesen werden. -/
inductive Ergebnis where
  | untersagt
  | nichtErfasst (grund : Grund)
  | offen (stufe : Stufe)
  deriving DecidableEq, Repr

/-- § 43a Abs 1 und § 82 Abs 29 Z 1: Prüfung nach dem Wortlaut. **Reihenfolge:** Ein feststehender Grund, dass § 43a nicht greift (Zeit, Schülerin, Ort, Alter, Kleidung), schlägt jedes offene
    Merkmal; erst danach kommt `offen` (Schule, Alter am Geburtstag, Kleidung), zuletzt `untersagt`. -/
def pruefe (s : Sachverhalt) : Ergebnis :=
  if inKraftAm s.tag = false then .nichtErfasst .nochNichtInKraft
  else if anzuwendenAm s.bundesland s.tag = false then .nichtErfasst .nochNichtAnzuwenden
  else if s.schuelerin = false then .nichtErfasst .keineSchuelerin
  else if s.ort ≠ .inDerSchule then .nichtErfasst .ortNichtErfasst
  else if unterAltersgrenze s.geburtsdatum s.tag = .nein then .nichtErfasst .altersgrenzeErreicht
  else if s.kopftuch = .nein then .nichtErfasst .keinKopftuchDerArt
  else if s.schule = .sonstige then .offen .schule
  else if unterAltersgrenze s.geburtsdatum s.tag = .offen then .offen .alter
  else if s.kopftuch = .offen then .offen .kopftuch
  else .untersagt

/-- Ein Beispiel: Schülerin in Wien, geboren am 15. 11. 2014, am Montag, 14. 12. 2026 in der öffentlichen Schule, mit einem Kopftuch im Sinn des Gesetzes (Annahme des Beispiels). -/
def beispiel : Sachverhalt :=
  { bundesland := .wien, schule := .oeffentlichOderMitOeffentlichkeitsrecht, schuelerin := true, geburtsdatum := ⟨2014, 11, 15⟩,
    tag := ⟨2026, 12, 14⟩, ort := .inDerSchule, kopftuch := .ja }

/-- Nicht-Leerheit: Das Beispiel ist `untersagt`; jeder Grund des Typs `Grund` und jede Stufe von `Stufe` kommt vor. -/
theorem alle_ausgaenge :
    pruefe beispiel = .untersagt ∧
    pruefe { beispiel with tag := ⟨2026, 8, 31⟩ } = .nichtErfasst .nochNichtInKraft ∧
    pruefe { beispiel with tag := ⟨2026, 9, 4⟩ } = .nichtErfasst .nochNichtAnzuwenden ∧
    pruefe { beispiel with schuelerin := false } = .nichtErfasst .keineSchuelerin ∧
    pruefe { beispiel with ort := .dislozierterUnterricht } = .nichtErfasst .ortNichtErfasst ∧
    pruefe { beispiel with tag := ⟨2028, 11, 16⟩ } = .nichtErfasst .altersgrenzeErreicht ∧
    pruefe { beispiel with kopftuch := .nein } = .nichtErfasst .keinKopftuchDerArt ∧
    pruefe { beispiel with schule := .sonstige } = .offen .schule ∧
    pruefe { beispiel with tag := ⟨2028, 11, 15⟩ } = .offen .alter ∧
    pruefe { beispiel with kopftuch := .offen } = .offen .kopftuch := by
  decide

/-- Voraussetzungen von `untersagt`: Wer `untersagt` hat, ist in Kraft und anzuwenden, ist Schülerin, am Ort „in der Schule“, nach beiden Lesarten unter der Altersgrenze,
    die Kleidung ist ein Kopftuch im Sinn des Gesetzes und die Schule ist nicht `sonstige`. -/
theorem untersagt_voraussetzungen (s : Sachverhalt) (h : pruefe s = .untersagt) :
    inKraftAm s.tag = true ∧ anzuwendenAm s.bundesland s.tag = true ∧ s.schuelerin = true ∧ s.ort = .inDerSchule ∧
    unterAltersgrenze s.geburtsdatum s.tag = .ja ∧ s.kopftuch = .ja ∧ s.schule ≠ .sonstige := by
  unfold pruefe at h
  split at h
  · simp at h
  · split at h
    · simp at h
    · split at h
      · simp at h
      · split at h
        · simp at h
        · split at h
          · simp at h
          · split at h
            · simp at h
            · split at h
              · simp at h
              · split at h
                · simp at h
                · split at h
                  · simp at h
                  · rename_i h1 h2 h3 h4 h5 h6 h7 h8 h9
                    refine ⟨by simpa using h1, by simpa using h2, by simpa using h3, by simpa using h4, ?_, ?_, h7⟩
                    · cases hu : unterAltersgrenze s.geburtsdatum s.tag <;> simp_all
                    · cases hk : s.kopftuch <;> simp_all

/-- Ein feststehender Grund schlägt `offen`: Ist die Person keine Schülerin, ist das Ergebnis nie `offen`, gleich wie die Wertungen ausfallen. -/
theorem feststehender_grund_schlaegt_offen (s : Sachverhalt) (h : s.schuelerin = false) (st : Stufe) : pruefe s ≠ .offen st := by
  unfold pruefe
  intro h'
  split at h'
  · simp at h'
  · split at h'
    · simp at h'
    · simp_all

/-- `nichtErfasst` ist nicht `untersagt`, und es gibt keinen Weg von `offen` zu `untersagt`: Die drei Konstruktoren sind verschieden. Ausgewiesen (Konstruktoren). -/
theorem nichtErfasst_ist_nicht_erlaubt (g : Grund) (st : Stufe) :
    Ergebnis.nichtErfasst g ≠ Ergebnis.untersagt ∧ Ergebnis.offen st ≠ Ergebnis.untersagt ∧ Ergebnis.offen st ≠ Ergebnis.nichtErfasst g := by
  refine ⟨by simp, by simp, by simp⟩

/-! ## Verfassungsmäßigkeit: offen -/

/-- Die Beurteilung einer Regelung: das Ergebnis nach dem Wortlaut und die Verfassungsmäßigkeit. -/
structure Beurteilung where
  /-- Ergebnis nach dem Wortlaut des § 43a Abs 1. -/
  wortlaut : Ergebnis
  /-- Verfassungsmäßigkeit von § 43a: Das Modell entscheidet sie nicht. -/
  verfassung : Wertung

/-- Die Beurteilung nach dem Wortlaut; die Verfassungsmäßigkeit ist stets `offen`. Es gibt keinen Parameter, der sie anders setzen könnte. -/
def beurteile (s : Sachverhalt) : Beurteilung := { wortlaut := pruefe s, verfassung := .offen }

/-- Die Verfassungsmäßigkeit ist für jeden Sachverhalt `offen`, auch wenn der Wortlaut `untersagt`. Ausgewiesen (folgt aus der Definition von `beurteile`);
    gemeint ist die Aussage: Das Modell sagt weder „verfassungsmäßig“ noch „verfassungswidrig“. -/
theorem verfassung_immer_offen (s : Sachverhalt) : (beurteile s).verfassung = .offen := rfl

/-- Das Beispiel: Wortlaut `untersagt`, Verfassungsmäßigkeit `offen`. -/
theorem beispiel_untersagt_verfassung_offen : (beurteile beispiel).wortlaut = .untersagt ∧ (beurteile beispiel).verfassung = .offen := by
  decide

/-! ## Die Folgen eines Verstoßes (Abs 2 bis 4) -/

/-- Die Stufen eines Verstoßes gegen das Verbot nach Abs 2 bis 4. -/
inductive Verstoss where
  /-- Erstmaliger Verstoß (Abs 2). -/
  | erstmalig
  /-- Erneuter Verstoß nach dem Gespräch mit der Schulleitung (Abs 3). -/
  | erneutNachGespraechSchulleitung
  /-- Weiterer Verstoß nach dem anberaumten Gespräch mit der Schulbehörde, auch an einer anderen Schule (Abs 4). -/
  | weiterNachGespraechSchulbehoerde
  deriving DecidableEq, Repr

/-- Was folgt. -/
inductive Folge where
  /-- Abs 2: unverzüglich ein Gespräch der Schulleitung mit der Schülerin und den Erziehungsberechtigten, Informationsschreiben nachweislich übergeben. -/
  | gespraechSchulleitung
  /-- Abs 3: Schulleitung verständigt die Schulbehörde; diese lädt unverzüglich und nachweislich zu einem verpflichtenden Gespräch. -/
  | verstaendigungSchulbehoerdeUndLadung
  /-- Abs 4: Schulleitung teilt es der Schulbehörde mit; diese verständigt auch den Kinder- und Jugendhilfeträger; ein weiteres Gespräch ist nicht mehr erforderlich. -/
  | mitteilungSchulbehoerdeUndJugendhilfe
  deriving DecidableEq, Repr

/-- Abs 2 bis 4: Die Folge je Stufe des Verstoßes. Ausgewiesen (Zuordnung nach dem Wortlaut). -/
def folge : Verstoss → Folge
  | .erstmalig => .gespraechSchulleitung
  | .erneutNachGespraechSchulleitung => .verstaendigungSchulbehoerdeUndLadung
  | .weiterNachGespraechSchulbehoerde => .mitteilungSchulbehoerdeUndJugendhilfe

/-- Jede Stufe hat ihre eigene Folge (die Zuordnung ist injektiv): Der Schritt „Gespräch mit der Schulbehörde“ fehlt in Abs 4 („Ein weiteres Gespräch gemäß Abs. 3 ist nicht mehr erforderlich“). -/
theorem folge_injektiv (a b : Verstoss) (h : folge a = folge b) : a = b := by
  cases a <;> cases b <;> simp_all [folge]

/-! ## Strafbestimmung (§ 80b Abs 1 und 2 Z 3 und 4) -/

/-- Der Verlauf nach einem Verstoß, soweit § 80b Abs 2 Z 3 und 4 darauf abstellen. Die Zahlen und die Frage der Verfahrensdurchführung nimmt der Aufrufer aus dem Fall.
    Die Tatsachen-Felder haben die Voreinstellung „nicht eingetreten“ (`false`, 0): Ein Aufrufer, der eine Tatsache nicht kennt, muss sie setzen; ein `nein` aus `uebertretung` heißt dann nur
    „nicht festgestellt“, nicht „straflos“. -/
structure Verlauf where
  /-- Ist ein Gespräch mit der Schulbehörde nach § 43a Abs 3 zweiter Satz anberaumt (Ladung ergangen)? Wortlaut: „anberaumten“. -/
  gespraechAnberaumt : Bool
  /-- Haben die Erziehungsberechtigten das Gespräch nicht wahrgenommen (Tatsache)? -/
  nichtTeilgenommen : Bool := false
  /-- War die Nichtteilnahme „ungerechtfertigt“ (§ 43a Abs 3 Satz 3: „ungerechtfertigter Nichtteilnahme“)? Der Wortlaut des § 80b Abs 2 Z 3 sagt nur „nicht erfüllt“; ob eine gerechtfertigte
      Nichtteilnahme die Übertretung ausschließt, ist eine Wertung (Voreinstellung `offen`). -/
  ungerechtfertigt : Wertung := .offen
  /-- Z 4 lit a: Hat die Schülerin nach dem anberaumten Gespräch erneut an einem Schultag das Verbot nicht befolgt? -/
  erneutAnEinemSchultag : Bool := false
  /-- Z 4 lit b: An wie vielen Schultagen hat die Schülerin das Verbot nach dem Verstoß gemäß lit a weiter nicht befolgt? -/
  weitereSchultageNachLitA : Nat := 0

/-- Z 3: Pflicht zur Teilnahme am Gespräch nicht erfüllt. `ja` bei anberaumtem Gespräch, Nichtteilnahme und ungerechtfertigter Nichtteilnahme; `nein` ohne Anberaumung, bei Teilnahme
    **oder bei gerechtfertigter Nichtteilnahme** (`ungerechtfertigt = .nein`); sonst `offen` (Rechtfertigung nicht entschieden). Dass eine gerechtfertigte Nichtteilnahme die Übertretung
    ausschließt, steht nicht in § 80b Abs 2 Z 3 („nicht erfüllt“), sondern ist ein **Schluss** des Modells aus § 43a Abs 3 Satz 3 („ungerechtfertigter Nichtteilnahme“); keine Rechtsprechung dazu.
    Das `ja` heißt nur: der Tatbestand der Ziffer ist erfüllt (nicht: es wurde bestraft). -/
def z3Erfuellt (v : Verlauf) : Wertung :=
  if v.gespraechAnberaumt = false || v.nichtTeilgenommen = false then .nein
  else v.ungerechtfertigt

/-- Z 4 lit a: Nach dem anberaumten Gespräch erneut an einem Schultag das Verbot nicht befolgt. -/
def z4aErfuellt (v : Verlauf) : Bool := v.gespraechAnberaumt && v.erneutAnEinemSchultag

/-- Z 4 lit b: Nach dem Verstoß gemäß lit a an „mehr als fünf“ Schultagen das Verbot nicht befolgt. Eine Schwelle (**Lesart** von „jeweils“); die Grenze liegt zwischen fünf und sechs Tagen. -/
def z4bErfuellt (v : Verlauf) : Bool := z4aErfuellt v && decide (5 < v.weitereSchultageNachLitA)

/-- Erfüllt der Verlauf einen Tatbestand des § 80b Abs 2 Z 3 oder 4 (Z 4 lit a oder b)? `ja`, wenn einer feststeht; sonst `offen`, wenn nur Z 3 an der Rechtfertigung hängt; sonst `nein`.
    Ein `nein` heißt nur: Keiner dieser Tatbestände ist erfüllt (nicht: „straflos“; das Verwaltungsstrafverfahren ist nicht modelliert). Das Alter („bis zur Vollendung des 14. Lebensjahres“)
    prüft der Aufrufer am Tag des Verstoßes mit `pruefe`. -/
def uebertretung (v : Verlauf) : Wertung :=
  if z4aErfuellt v || z4bErfuellt v then .ja
  else if z3Erfuellt v = .ja then .ja
  else if z3Erfuellt v = .offen then .offen
  else .nein

/-- Grenzen beidseitig an der Schwelle der lit b: Nach fünf weiteren Schultagen ist lit b nicht erfüllt, nach sechs ja (lit a ist in beiden Fällen erfüllt). -/
theorem z4_grenzen :
    z4bErfuellt { gespraechAnberaumt := true, erneutAnEinemSchultag := true, weitereSchultageNachLitA := 5 } = false ∧
    z4bErfuellt { gespraechAnberaumt := true, erneutAnEinemSchultag := true, weitereSchultageNachLitA := 6 } = true ∧
    z4aErfuellt { gespraechAnberaumt := true, erneutAnEinemSchultag := true, weitereSchultageNachLitA := 5 } = true ∧
    z4aErfuellt { gespraechAnberaumt := true, erneutAnEinemSchultag := false } = false ∧
    z4aErfuellt { gespraechAnberaumt := false, erneutAnEinemSchultag := true } = false := by
  decide

/-- Beide Ziffern setzen ein anberaumtes Gespräch voraus: Ohne Anberaumung ist weder Z 3 noch Z 4 erfüllt (`nein`), gleich was sonst geschah. -/
theorem ohne_gespraech_keine_uebertretung (v : Verlauf) (h : v.gespraechAnberaumt = false) : uebertretung v = .nein := by
  unfold uebertretung z3Erfuellt z4bErfuellt z4aErfuellt
  simp [h]

/-- Beispiele für alle Ausgänge: Z 4 lit a (`ja`), Z 4 lit b (`ja`), Z 3 mit ungerechtfertigter Nichtteilnahme (`ja`), Z 3 mit offener Rechtfertigung (`offen`), Z 3 mit gerechtfertigter Nichtteilnahme (`nein`),
    ohne Anberaumung (`nein`). -/
theorem uebertretung_beispiele :
    uebertretung { gespraechAnberaumt := true, erneutAnEinemSchultag := true } = .ja ∧
    uebertretung { gespraechAnberaumt := true, erneutAnEinemSchultag := true, weitereSchultageNachLitA := 6 } = .ja ∧
    uebertretung { gespraechAnberaumt := true, nichtTeilgenommen := true, ungerechtfertigt := .ja } = .ja ∧
    uebertretung { gespraechAnberaumt := true, nichtTeilgenommen := true } = .offen ∧
    uebertretung { gespraechAnberaumt := true, nichtTeilgenommen := true, ungerechtfertigt := .nein } = .nein ∧
    uebertretung { gespraechAnberaumt := false, nichtTeilgenommen := true, ungerechtfertigt := .ja } = .nein ∧
    uebertretung { gespraechAnberaumt := true } = .nein := by
  decide

/-- Ein feststehender Tatbestand schlägt die offene Rechtfertigung: Ist lit a erfüllt, ist das Ergebnis `ja`, auch wenn die Rechtfertigung der Nichtteilnahme offen ist. -/
theorem z4_schlaegt_offene_rechtfertigung :
    uebertretung { gespraechAnberaumt := true, nichtTeilgenommen := true, ungerechtfertigt := .offen, erneutAnEinemSchultag := true } = .ja := by
  decide

/-- § 80b Abs 1: Die Geldstrafe liegt zwischen 150 € und 800 € (in Cent). -/
def geldstrafeMinCent : Nat := 15000

/-- § 80b Abs 1: Obergrenze der Geldstrafe: 800 € (in Cent). -/
def geldstrafeMaxCent : Nat := 80000

/-- § 80b Abs 1: „Ersatzfreiheitsstrafe bis zu zwei Wochen“, gerechnet als 14 Tage. -/
def ersatzfreiheitsstrafeMaxTage : Nat := 14

/-- Liegt der Betrag (Cent) im Strafrahmen „von 150 € bis zu 800 €“? -/
def imStrafrahmen (cent : Nat) : Bool := decide (geldstrafeMinCent ≤ cent ∧ cent ≤ geldstrafeMaxCent)

/-- Grenzen beidseitig: 149,99 € unter dem Rahmen, 150 € und 800 € im Rahmen, 800,01 € darüber; die Ersatzfreiheitsstrafe: 14 Tage („zwei Wochen“) im Rahmen, 15 Tage nicht. -/
theorem strafrahmen_grenzen :
    imStrafrahmen 14999 = false ∧ imStrafrahmen 15000 = true ∧ imStrafrahmen 80000 = true ∧ imStrafrahmen 80001 = false ∧
    decide (14 ≤ ersatzfreiheitsstrafeMaxTage) = true ∧ decide (15 ≤ ersatzfreiheitsstrafeMaxTage) = false := by
  decide

end AustrianLawLean.SchUG.Kopftuchverbot

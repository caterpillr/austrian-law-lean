import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.ZPO.Prozessfaehigkeit
import AustrianLawLean.AussStrG.Geltung
import AustrianLawLean.AussStrG.PflegschaftsAufsicht

/-!
# Rechnungslegung, Bestätigung, Entschädigung und Ende der Vermögensverwaltung (§§ 134 bis 138 AußStrG)

Wann der gesetzliche Vertreter dem Gericht Rechnung legen muss, wer davon befreit ist, was die Rechnung enthält, wie sie bestätigt wird und was am Ende zu übergeben ist. **Ab wann:** in der heutigen Fassung
seit 1. Juli 2018 (§ 207m Abs 1), § 135 Abs 1 und Abs 2 Satz 1 sowie § 137 Abs 2 Satz 1 seit 1. August 2018 (§ 207o). § 135 Abs 2 Satz 2 und § 137 Abs 2 Satz 2 bis 4 lauten schon seit 1. Juli 2018 gleich und werden ab dann gerechnet (`Geltung.stand` entscheidet je Absatz und gibt für den Juli 2018 ‚fruehereFassung‘); § 137 Abs 2 Satz 5, § 134, § 136 Abs 2 und 3 und § 137 Abs 1 sind seit 1. Jänner 2005 unverändert. Für § 135 ist auch die Fassung vom 1. bis 31. Juli 2018 (`NOR40192635`) gerechnet; für frühere Tage ‚none‘.
§ 134 gilt für Rechnungszeiträume, die nach dem 31. Dezember 2004 beginnen (§ 204 Abs 7, `AussStrG.Geltung.anwendbar134`). Die Höhe der Entschädigung des Erwachsenenvertreters steht in `ABGB.ErwachsenenvertreterEntschaedigung` (§ 276 ABGB),
die der mit der Obsorge betrauten Person in `ABGB.ObsorgeEntschaedigung` (§ 229 ABGB); hier wird sie nicht neu gerechnet. Ob die Verwaltung überhaupt überwacht wird, steht in `AussStrG.PflegschaftsAufsicht`; die Rechnungspflicht eines nicht befreiten Vertreters setzt sie voraus (§ 134 Satz 1 „Im Rahmen der Überwachung“).

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, AußStrG (Gesetzesnummer `20003047`): § 134 (`NOR40046762`), § 135 (`NOR40204944`), § 136 (`NOR40192636`), § 137 (`NOR40204945`), § 138 (`NOR40192638`). Vorfassungen: § 135 (`NOR40192635`, 1. bis 31. Juli 2018), § 137 (`NOR40192637`, 1. bis 31. Juli 2018; `NOR40046765`, 2005 bis 30. Juni 2018).

Zitate:
* **§ 134 AußStrG:**
  * § 134 Satz 1: „Im Rahmen der Überwachung der Verwaltung des Vermögens hat der gesetzliche Vertreter gegenüber dem Gericht zum Ablauf des ersten vollen Jahres der Überwachung (Antrittsrechnung), danach in angemessenen Zeitabständen von höchstens drei Jahren (laufende Rechnung) sowie nach Beendigung der Vermögensverwaltung (Schlussrechnung) Rechnung zu legen.“
  * § 134 Satz 2: „Dazu hat das Gericht dem gesetzlichen Vertreter die erforderlichen Aufträge zu erteilen; bei der laufenden Rechnung und der Schlussrechnung hat dies jeweils mit der Entscheidung über die letzte Rechnung zu geschehen.“
* **§ 135 AußStrG:**
  * § 135 Abs 1: „Eltern, Großeltern und Pflegeeltern sowie ein Kinder- und Jugendhilfeträger sind im Rahmen der Obsorge gegenüber dem Gericht zur Rechnungslegung nur verpflichtet, soweit das Gericht dies aus besonderen Gründen verfügt.“
  * § 135 Abs 2 Satz 1: „Nächste Angehörige im Sinn des § 268 Abs. 2 ABGB sowie ein Erwachsenenschutzverein (§ 1 ErwSchVG) sind im Rahmen der Erwachsenenvertretung gegenüber dem Gericht zur laufenden Rechnungslegung nur verpflichtet, soweit das Gericht dies aus besonderen Gründen verfügt.“
  * § 135 Abs 2 Satz 2: „Die Verpflichtung anderer gesetzlicher Vertreter zur laufenden Rechnung kann das Gericht einschränken, soweit dadurch kein Nachteil für die vertretene Person zu besorgen ist.“
  * § 135 Abs 3: „Selbst wenn der gesetzliche Vertreter dem Gericht gegenüber von der Rechnungslegung befreit ist, bleibt er verpflichtet, Belege über die Verwaltung nennenswerten Vermögens zu sammeln, sie bis zur Beendigung der Vermögensverwaltung aufzubewahren und dem Gericht den Erwerb unbeweglicher Sachen oder eine Überschreitung des Wertes von 15 000 Euro mitzuteilen.“
  * § 135 Abs 4: „Zur Abwehr einer Gefährdung des Wohles der vertretenen Person hat das Gericht einem gesetzlichen Vertreter einen besonderen Auftrag zur Rechnungslegung zu erteilen.“
* **§ 136 AußStrG:**
  * § 136 Abs 1 Satz 1: „In der Rechnung ist zuerst das Vermögen der vertretenen Person, wie es am Anfang des Rechnungszeitraums vorhanden war, auszuweisen.“
  * § 136 Abs 1 Satz 2: „Sodann sind die Veränderungen des Stammvermögens, die Einkünfte und Ausgaben und schließlich der Stand des Vermögens am Ende des Rechnungszeitraums anzugeben.“
  * § 136 Abs 1 Satz 3: „Die Rechnung ist leicht nachvollziehbar zu gestalten.“
  * § 136 Abs 2 Satz 1: „Soweit nach anderen Vorschriften ein Jahresabschluss aufzustellen oder eine Abgabenerklärung abzugeben ist, hat der gesetzliche Vertreter in der Rechnung darauf hinzuweisen und diese Unterlagen, soweit bereits verfügbar, der Rechnung anzuschließen.“
  * § 136 Abs 2 Satz 2: „Andere Belege, zu deren Sammlung und Aufbewahrung der gesetzliche Vertreter verpflichtet ist (§ 135 Abs. 4), sind nur auf Verlangen des Gerichtes vorzulegen.“
  * § 136 Abs 3: „Ist der gesetzliche Vertreter nur zur Antritts- und zur Schlussrechnung verpflichtet, so darf sich die Rechnung auf die Darstellung des Vermögensstandes am Anfang beziehungsweise am Ende des Rechnungszeitraums beschränken.“
* **§ 137 AußStrG:**
  * § 137 Abs 1 Satz 1: „Ergeben sich keine Bedenken gegen die Richtigkeit und Vollständigkeit der Rechnung, so hat sie das Gericht zu bestätigen.“
  * § 137 Abs 1 Satz 2: „Sonst ist der gesetzliche Vertreter aufzufordern, die Rechnung entsprechend zu ergänzen oder zu berichtigen; misslingt dies, so ist die Bestätigung zu versagen.“
  * § 137 Abs 1 Satz 3: „Soweit das Vermögen oder die Einkünfte nicht gesetzmäßig angelegt oder gesichert erscheinen, hat das Gericht die erforderlichen Maßnahmen nach § 133 Abs. 4 zu treffen.“
  * § 137 Abs 2 Satz 1: „Zugleich mit der Entscheidung oder – bei Befreiung von der Rechnungslegung – unabhängig davon hat das Gericht über Anträge des gesetzlichen Vertreters auf Gewährung von Entschädigung, Entgelt und Aufwandersatz zu entscheiden und die Ansprüche der Höhe nach zu bestimmen.“
  * § 137 Abs 2 Satz 2: „Auf Antrag hat das Gericht die zur Befriedigung dieser Ansprüche aus den Einkünften oder dem Vermögen der vertretenen Person notwendigen Verfügungen zu treffen, wobei der gesetzliche Vertreter nur soweit zur Entnahme der Beträge zu ermächtigen oder die vertretene Person zur Leistung der Beträge zu verpflichten ist, als die vertretene Person die Zahlung ohne Beeinträchtigung ihres notwendigen Unterhalts (§ 63 Abs. 1 ZPO) bestreiten kann.“
  * § 137 Abs 2 Satz 3: „Ist der gesetzliche Vertreter nicht mit der Verwaltung des Vermögens und des Einkommens betraut, so hat das Gericht die vertretene Person unter Setzung einer angemessenen Frist dazu aufzufordern, ein Vermögensbekenntnis (§ 66 Abs. 1 ZPO) beizubringen und erforderlichenfalls nach § 66 Abs. 2 zweiter und dritter Satz ZPO vorzugehen.“
  * § 137 Abs 2 Satz 4: „Kommt die vertretene Person der Aufforderung nicht nach, so hat das Gericht auf Antrag oder von Amts wegen die Höhe des Betrages nach freier Überzeugung festzusetzen.“
  * § 137 Abs 2 Satz 5: „Beantragt der gesetzliche Vertreter Vorschüsse auf Entgelt, Entschädigung oder Aufwandersatz, so hat sie ihm das Gericht zu gewähren, soweit er bescheinigt, dass dies die ordnungsgemäße Vermögensverwaltung fördert.“
  * § 137 Abs 3: „Die Entscheidung über die Rechnung beschränkt nicht das Recht der vertretenen Person, Ansprüche, die sich aus der Vermögensverwaltung ergeben, auf dem streitigen Rechtsweg geltend zu machen.“
* **§ 138 AußStrG:**
  * § 138 Abs 1 Satz 1: „Für den Inhalt der Schlussrechnung sowie für die Entscheidung darüber gelten die §§ 136 und 137 sinngemäß.“
  * § 138 Abs 1 Satz 2: „Das Gericht hat der vertretenen Person, soweit dies erforderlich ist, den Inhalt der Schlussrechnung verständlich zu machen.“
  * § 138 Abs 2: „Mit der Beendigung der Vermögensverwaltung hat das Gericht erforderlichenfalls dem gesetzlichen Vertreter mit vollstreckbarem Beschluss die Übergabe des Vermögens an die vertretene Person oder an einen anderen gesetzlichen Vertreter aufzutragen.“
  * § 138 Abs 3 Satz 1: „Nach dem Ende der Minderjährigkeit oder Erwachsenenvertretung ist die zuvor vertretene Person aufzufordern, Vermögen, das sich in gerichtlicher Verwahrung befindet, zu übernehmen.“
  * § 138 Abs 3 Satz 2: „Dabei ist sie auf die Vorschriften über die Einziehung gerichtlicher Verwahrnisse hinzuweisen.“
  * § 138 Abs 3 Satz 3: „Maßnahmen nach § 133 Abs. 4 sind aufzuheben, sofern die zuvor vertretene Person nicht deren befristete Aufrechterhaltung zur Abwehr sonst drohender Gefahren verlangt.“
  * § 138 Abs 3 Satz 4: „Das Gericht hat dafür zu sorgen, dass eine Anmerkung der Minderjährigkeit, die Bestellung eines Erwachsenenvertreters oder die Anordnung eines Genehmigungsvorbehalts in den öffentlichen Büchern und Registern gelöscht wird.“
* § 135 Abs 1 AußStrG in der Fassung vom 1. bis 31. Juli 2018 (`NOR40192635`): „Eltern, Großeltern und Pflegeeltern sowie ein Kinder- und Jugendhilfeträger sind im Rahmen der Obsorge gegenüber dem Gericht zur laufenden Rechnungslegung nur verpflichtet, soweit das Gericht dies aus besonderen Gründen verfügt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 23. Dezember 2026, Justiz, mit Text, alle Treffer geholt: § 134: 0, § 135: 1, § 136: 7, § 137: 14, § 138: 11. VwGH nicht abgefragt; VfGH abgefragt (Rechtssätze je Norm, 23. Dezember 2026): zu §§ 134 bis 136 und 138 keine Treffer. Zu § 137 Abs 2: G873/2023 (4. 3. 2024, `ECLI:AT:VFGH:2024:G873.2023`), Antrag abgewiesen; G275/2021 (6. 12. 2021, `ECLI:AT:VFGH:2021:G275.2021`), Antrag zu § 137 Abs 2 zurückgewiesen; G374/2021 (1. 3. 2022), Verfahren eingestellt. Keine Aufhebung.
* § 135, OGH **RS0124287** (`ECLI:AT:OGH0002:2008:RS0124287`, 3Ob152/08m; 2008-11-19): »Der zu Geldunterhalt verpflichtete Elternteil hat grundsätzlich gegenüber dem erziehenden Elternteil keinen Anspruch auf Rechnungslegung für die geleisteten Unterhaltsbeträge.« Einordnung: gelesen (Verhältnis der Eltern, nicht Rechnung an das Gericht): der geldunterhaltspflichtige Elternteil hat grundsätzlich keinen Anspruch gegen den erziehenden auf Rechnungslegung über die Unterhaltsbeträge.
* § 136, OGH **RS0127361** (`ECLI:AT:OGH0002:2011:RS0127361`, 7Ob184/11a; 2011-11-09): »Hält das Pflegschaftsgericht nach pflichtgemäßem Ermessen eine nähere Überprüfung einer laufenden Abrechnung mit Hilfe von (allen) Belegen für nötig und fordert es deren Vorlage, so ist ein entsprechender Auftrag durch das Gesetz gedeckt.« Einordnung: gelesen: hält das Gericht eine nähere Prüfung für nötig, darf es zur laufenden Abrechnung die Vorlage auch aller Belege auftragen.
* § 136, OGH **RS0153226** (`ECLI:AT:OGH0002:2026:RS0153226`, 4Ob51/26t; 2026-10-08): »Die Bewertung einer Liegenschaft im Rahmen der Bestätigung der Pflegschaftsrechnung dient ausschließlich als Basis für die vermögensabhängige Entschädigung des gerichtlichen Erwachsenenvertreters. Ein darüber hinausgehendes rechtliches Interesse an einer bestimmten Bewertung unstrittig vorhandener Vermögenswerte in der Pflegschaftsrechnung besteht nicht.« Einordnung: gelesen: die Bewertung einer Liegenschaft in der Pflegschaftsrechnung dient nur als Basis der vermögensabhängigen Entschädigung; an einer bestimmten Bewertung besteht darüber hinaus kein rechtliches Interesse.
* § 137, OGH **RS0128450** (`ECLI:AT:OGH0002:2012:RS0128450`, 2Ob166/12v; 2012-09-20): »Der Bestätigung der Pflegschaftsrechnung kommt nur eine eingeschränkte rechtliche Wirkung zu, insbesondere fehlt ihr gemäß § 137 Abs 3 AußStrG die Bindungswirkung für etwaige nachfolgende Zivilverfahren.« Einordnung: gelesen: die Bestätigung der Rechnung wirkt nur eingeschränkt und bindet nachfolgende Zivilverfahren nicht (§ 137 Abs 3, `streitwegBeschraenkt`).
* § 137, OGH **RS0128267** (`ECLI:AT:OGH0002:2012:RS0128267`, 1Ob108/12g (1Ob109/12d); 2012-08-01): »In einem Verfahren im Zusammenhang mit der Genehmigung der Pflegschaftsrechnung und der zugleich zu treffenden Entscheidung über die Gewährung von Entgelt, Entschädigung für persönliche Bemühungen und Aufwandersatz des gesetzlichen Vertreters (§ 137 AußStrG) findet gemäß § 139 Abs 2 AußStrG kein Kostenersatz statt.« Einordnung: gelesen: im Verfahren über Rechnung, Entschädigung, Entgelt und Aufwandersatz findet nach § 139 Abs 2 kein Kostenersatz statt (`PflegschaftsVerfahrensschutz.kostenersatz139`).
* § 137, OGH **RS0122359** (`ECLI:AT:OGH0002:2007:RS0122359`, 4Ob122/07f; 5Ob105/09s; 2009-11-10): »Eine rechtskräftige Bestätigung der Rechnung über die Vermögensverwaltung im Außerstreitverfahren schließt die Geltendmachung von Ansprüchen aus dieser Vermögensverwaltung durch den Pflegebefohlenen oder seinen Erben im streitigen Rechtsweg nicht aus.« Einordnung: entspricht § 137 Abs 3 (`ausstr_streitweg137`).
* § 136: gelesen und nicht übernommen (Wortlaut der älteren Fassung, anderer Gegenstand oder bloße Wiederholung): RS0008123, RS0007706, RS0008121, RS0007850, RS0008125.
* § 137: gelesen und nicht übernommen (Wortlaut der älteren Fassung, anderer Gegenstand oder bloße Wiederholung): RWZ0000251, RFE0000143, RS0007597, RS0007573, RS0007545, RS0007547, RS0008128, RS0004961, RS0008126, RS0008127.
* § 138: gelesen und nicht übernommen (Wortlaut der älteren Fassung, anderer Gegenstand oder bloße Wiederholung): RS0007573, RS0007571, RS0008132, RS0007521, RS0007578, RS0007559, RS0007556, RS0007547, RS0008126, RS0008130, RS0008129.

## Spannungen

**Wortlautfragen.**
* § 136 Abs 2 Satz 2 verweist für die aufzubewahrenden Belege auf ‚§ 135 Abs. 4‘; die Sammelpflicht steht in § 135 Abs 3 (Abs 4 ist der besondere Auftrag). Siehe Befunde.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* **§ 134 Satz 1: ‚erstes volles Jahr der Überwachung‘ kann zwölf Monate oder ein volles Kalenderjahr meinen.** **Wortlaut:** § 134 „hat der gesetzliche Vertreter gegenüber dem Gericht zum Ablauf des ersten vollen Jahres der Überwachung (Antrittsrechnung), danach in angemessenen Zeitabständen von höchstens drei Jahren (laufende Rechnung)“
  **Rechtsprechung:** Zu dieser Frage wurde kein Rechtssatz gefunden (§ 134: 0 Treffer, RIS Justiz, 23. Dezember 2026).
  **Modell:** `antrittsrechnungBis` rechnet beide Lesarten (`Lesart134`); `antrittsrechnungLesartenWeichenAb` zeigt, dass sie sich unterscheiden.

## Befunde

* **§ 136 Abs 2 Satz 2 verweist auf § 135 Abs 4, die Belegsammlung steht in § 135 Abs 3.**
* **Eltern, Großeltern, Pflegeeltern und Kinder- und Jugendhilfeträger sind seit 1. August 2018 ganz befreit, nächste Angehörige und Verein nur von der laufenden Rechnung (`ausstr_befreiung135`).**
* **Auch wer befreit ist, muss Belege über nennenswertes Vermögen sammeln und Liegenschaftserwerb oder das Überschreiten von 15 000 Euro mitteilen (`ausstr_belege135`).**
* **Die Bestätigung der Rechnung hindert die vertretene Person nicht, Ansprüche im streitigen Verfahren zu erheben (`ausstr_streitweg137`).**

## Annahmen

* ‚Zum Ablauf des ersten vollen Jahres‘: zwei Lesarten (siehe oben). ‚Angemessen‘, ‚besondere Gründe‘, ‚Nachteil‘, ‚Gefährdung‘ und ‚Bedenken‘ sind Wertungen; Beträge in Cent.

## Nicht modelliert

* Die Höhe der Entschädigung, des Entgelts und des Aufwandersatzes (ABGB).
* Das Vermögensbekenntnis nach § 66 ZPO im Einzelnen und die Höhe, die das Gericht nach freier Überzeugung festsetzt.
* § 138 Abs 1 Satz 1, sinngemäße Geltung des § 137 für die Entscheidung über die Schlussrechnung: die Funktionen zu § 137 sind auf sie anzuwenden.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 134 bis 138 AußStrG, OGH RS0124287, RS0128450 (Rechnungslegung, Befreiungen, Bestätigung, Ende der Verwaltung) | `ausstr_befreiung135`, `ausstr_belege135`, `ausstr_streitweg137`

namespace AustrianLawLean.AussStrG.Pflegschaftsrechnung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.AussStrG.Geltung (nurAb nurGeltend fassungAb116a anwendbar134)

/-- Die Art der Rechnung. -/
inductive Rechnungsart where
  | antrittsrechnung
  | laufendeRechnung
  | schlussrechnung
  deriving DecidableEq, Repr

/-- Die Lesarten für das ‚erste volle Jahr‘ (§ 134). -/
inductive Lesart134 where
  /-- Zwölf Monate ab Beginn der Überwachung. -/
  | zwoelfMonate
  /-- Das erste volle Kalenderjahr. -/
  | kalenderjahr
  deriving DecidableEq, Repr

/-- **§ 134 Satz 1:** Der Tag, zu dem die Antrittsrechnung zu legen ist, ab Beginn der Überwachung `beginn`; ‚none‘, wenn die Überwachung nicht nach dem 31. Dezember 2004 beginnt.
    * @key 20003047/p134/t1/satz1 -/
def antrittsrechnungBis (l : Lesart134) (beginn : Datum) : Option Datum :=
  if !anwendbar134 beginn then none
  else match l with
    | .zwoelfMonate => some (beginn.plusJahre 1)
    | .kalenderjahr => if beginn.monat = 1 && beginn.tag = 1 then some ⟨beginn.jahr, 12, 31⟩ else some ⟨beginn.jahr + 1, 12, 31⟩

/-- **§ 134 Satz 1:** Ist der Abstand zwischen zwei laufenden Rechnungen zulässig? Höchstens drei Jahre (und angemessen). -/
def abstandLaufendeZulaessig (vorige naechste : Datum) (angemessen : Wertung) : Ausgang :=
  if (vorige.plusJahre 3).lt naechste then .ausgeschlossen
  else match angemessen with | .ja => .besteht | .nein => .ausgeschlossen | .offen => .offen

/-- **§ 134 Satz 2:** Wann ist der Auftrag zu geben? Bei der laufenden und der Schlussrechnung mit der Entscheidung über die letzte Rechnung.
    * @key 20003047/p134/t1/satz2 -/
def auftragMitLetzterEntscheidung (tag : Datum) : Rechnungsart → Option Ausgang
  | .antrittsrechnung => nurGeltend 134 1 tag .nichtGeregelt
  | _ => nurGeltend 134 1 tag .besteht

/-- Wer als gesetzlicher Vertreter rechnet. -/
inductive Vertreter135 where
  /-- Eltern, Großeltern oder Pflegeeltern in der Obsorge. -/
  | elternteil
  /-- Kinder- und Jugendhilfeträger in der Obsorge. -/
  | jugendhilfetraeger
  /-- Nächster Angehöriger in der Erwachsenenvertretung. -/
  | naechsterAngehoeriger
  /-- Erwachsenenschutzverein in der Erwachsenenvertretung. -/
  | verein
  | anderer
  deriving DecidableEq, Repr

/-- **§ 134 und § 135 Abs 1 und 2:** Muss diese Rechnung gelegt werden? `ueberwacht`: Ergebnis von `PflegschaftsAufsicht.ueberwachungPflicht` (§ 134 Satz 1 „Im Rahmen der Überwachung“). `gerichtVerfuegt`: das Gericht hat es aus
    besonderen Gründen verfügt. Eltern, Großeltern, Pflegeeltern und Träger sind seit 1. August 2018 von jeder Rechnung befreit (in der Fassung davor nur von der laufenden); Angehörige und Verein von der laufenden.
    * @key 20003047/p135/abs1
    * @key 20003047/p135/abs2/satz1 -/
def rechnungPflicht135 (tag : Datum) (v : Vertreter135) (r : Rechnungsart) (gerichtVerfuegt : Bool) (ueberwacht : Ausgang) : Option Ausgang :=
  nurAb fassungAb116a tag
    (let befreit : Bool := match v with
       | .elternteil | .jugendhilfetraeger => r == .laufendeRechnung || !tag.lt (AustrianLawLean.AussStrG.Geltung.fassungAb 135 1)
       | .naechsterAngehoeriger | .verein => r == .laufendeRechnung
       | .anderer => false
     if befreit then (if gerichtVerfuegt then .besteht else .ausgeschlossen) else ueberwacht)

/-- **§ 135 Abs 2 Satz 2:** Darf das Gericht die laufende Rechnung eines anderen Vertreters einschränken? Nur, soweit kein Nachteil zu besorgen ist. Der Satz gilt gleichlautend seit 1. Juli 2018 (damals § 135 Abs 2).
    * @key 20003047/p135/abs2/satz2 -/
def einschraenkungLaufende (tag : Datum) (v : Vertreter135) (nachteilZuBesorgen : Wertung) : Option Ausgang :=
  nurAb fassungAb116a tag
    (match v with
     | .anderer => (match nachteilZuBesorgen with | .nein => .besteht | .ja => .ausgeschlossen | .offen => .offen)
     | _ => .nichtGeregelt)

/-- Die Pflichten eines befreiten Vertreters (§ 135 Abs 3). -/
structure Sammelpflicht where
  belegeSammeln : Wertung
  mitteilen : Bool
  deriving DecidableEq, Repr

/-- **§ 135 Abs 3:** Welche Pflichten bleiben trotz Befreiung? Belege über die Verwaltung nennenswerten Vermögens sind zu sammeln und aufzubewahren; der Erwerb unbeweglicher Sachen oder eine Überschreitung des Wertes von 15 000 Euro (kein
    ‚wesentlich‘) ist mitzuteilen.
    * @key 20003047/p135/abs3 -/
def sammelpflicht135 (tag : Datum) (nennenswert : Wertung) (unbeweglicheSacheErworben : Bool) (wertCent : Nat) : Option Sammelpflicht :=
  nurGeltend 135 3 tag ⟨nennenswert, unbeweglicheSacheErworben || 1500000 < wertCent⟩

/-- **§ 135 Abs 4:** Ist ein besonderer Auftrag zur Rechnungslegung zu erteilen? Zur Abwehr einer Gefährdung des Wohles ja.
    * @key 20003047/p135/abs4 -/
def besondererAuftrag135 (tag : Datum) (gefaehrdung : Wertung) : Option Ausgang :=
  nurGeltend 135 4 tag (match gefaehrdung with | .ja => .besteht | .nein => .nichtGeregelt | .offen => .offen)

/-- Der Inhalt der Rechnung. -/
structure Rechnung136 where
  anfangsvermoegen : Bool
  veraenderungen : Bool
  einkuenfteUndAusgaben : Bool
  endvermoegen : Bool
  leichtNachvollziehbar : Wertung

/-- **§ 136 Abs 1 und 3:** Ist die Rechnung ordnungsgemäß? Vollständig mit allen vier Teilen und nachvollziehbar; wer nur Antritts- und Schlussrechnung legen muss, darf sich auf Anfangs- und Endstand beschränken.
    * @key 20003047/p136/abs1/satz1
    * @key 20003047/p136/abs1/satz2
    * @key 20003047/p136/abs1/satz3
    * @key 20003047/p136/abs3
    * @key 20003047/p138/abs1/satz1 -/
def rechnungOrdnungsgemaess (tag : Datum) (nurAntrittUndSchluss : Bool) (art : Rechnungsart) (r : Rechnung136) : Option Wertung :=
  nurGeltend 136 1 tag
    (let inhalt : Bool :=
       if nurAntrittUndSchluss then (match art with
         | .antrittsrechnung => r.anfangsvermoegen
         | .schlussrechnung => r.endvermoegen
         | .laufendeRechnung => r.anfangsvermoegen && r.veraenderungen && r.einkuenfteUndAusgaben && r.endvermoegen)
       else r.anfangsvermoegen && r.veraenderungen && r.einkuenfteUndAusgaben && r.endvermoegen
     Wertung.und (Wertung.ofBool inhalt) r.leichtNachvollziehbar)

/-- **§ 136 Abs 2 Satz 1:** Ist in der Rechnung auf Jahresabschluss oder Abgabenerklärung hinzuweisen? Wenn nach anderen Vorschriften ein Jahresabschluss aufzustellen oder eine Abgabenerklärung abzugeben ist.
    * @key 20003047/p136/abs2/satz1 -/
def abschlussHinweis (tag : Datum) (jahresabschlussAufzustellen abgabenerklaerungAbzugeben : Bool) : Option Ausgang :=
  nurGeltend 136 2 tag (if jahresabschlussAufzustellen || abgabenerklaerungAbzugeben then .besteht else .nichtGeregelt)

/-- **§ 136 Abs 2 Satz 1:** Ist der Jahresabschluss oder die Abgabenerklärung anzuschließen? Wenn er aufzustellen ist und schon vorliegt (ein Hinweis ist immer nötig).
    * @key 20003047/p136/abs2/satz1 -/
def abschlussAnschliessen (tag : Datum) (aufzustellen verfuegbar : Bool) : Option Ausgang :=
  nurGeltend 136 2 tag (if aufzustellen && verfuegbar then .besteht else .nichtGeregelt)

/-- **§ 136 Abs 2 Satz 2:** Sind andere Belege vorzulegen? Nur auf Verlangen des Gerichts (sonst ausgeschlossen als Pflicht).
    * @key 20003047/p136/abs2/satz2 -/
def belegeVorlegen (tag : Datum) (gerichtVerlangt : Bool) : Option Ausgang :=
  nurGeltend 136 2 tag (if gerichtVerlangt then .besteht else .ausgeschlossen)

/-- Die Entscheidung über die Rechnung (§ 137 Abs 1). -/
inductive Rechnungsentscheidung where
  | bestaetigen
  | ergaenzenOderBerichtigen
  | versagen
  | offen
  deriving DecidableEq, Repr

/-- **§ 137 Abs 1 Satz 1 und 2:** Was folgt? Ohne Bedenken Bestätigung; sonst Aufforderung, misslingt sie, Versagung.
    * @key 20003047/p137/abs1/satz1
    * @key 20003047/p137/abs1/satz2 -/
def rechnungsentscheidung (tag : Datum) (bedenken : Wertung) (aufforderungMisslungen : Bool) : Option Rechnungsentscheidung :=
  nurGeltend 137 1 tag
    (match bedenken with
     | .nein => .bestaetigen
     | .offen => .offen
     | .ja => if aufforderungMisslungen then .versagen else .ergaenzenOderBerichtigen)

/-- **§ 137 Abs 1 Satz 3:** Sind Maßnahmen nach § 133 Abs 4 zu treffen? Soweit Vermögen oder Einkünfte nicht gesetzmäßig angelegt oder gesichert erscheinen.
    * @key 20003047/p137/abs1/satz3 -/
def massnahmenNachRechnung (tag : Datum) (nichtGesetzmaessigAngelegt : Wertung) : Option Ausgang :=
  nurGeltend 137 1 tag (match nichtGesetzmaessigAngelegt with | .ja => .besteht | .nein => .nichtGeregelt | .offen => .offen)

/-- **§ 137 Abs 2 Satz 1:** Ist über Entschädigung, Entgelt und Aufwandersatz zu entscheiden? Bei einem Antrag ja, mit der Entscheidung über die Rechnung, bei Befreiung unabhängig davon.
    * @key 20003047/p137/abs2/satz1 -/
def ueberAnspruecheEntscheiden (tag : Datum) (antrag : Bool) : Option Ausgang :=
  nurGeltend 137 2 tag (if antrag then .besteht else .nichtGeregelt)

/-- **§ 137 Abs 2 Satz 2:** Wie viel darf entnommen werden? Höchstens, was die vertretene Person ohne Beeinträchtigung ihres notwendigen Unterhalts zahlen kann (`tragbar`, ‚none‘ unbekannt).
    * @key 20003047/p137/abs2/satz2 -/
def entnahme137 (tag : Datum) (anspruch : Nat) (tragbar : Option Nat) : Option Nat :=
  (nurAb fassungAb116a tag ()).bind fun _ => tragbar.map (min anspruch)

/-- **§ 137 Abs 2 Satz 3:** Ist die vertretene Person zum Vermögensbekenntnis aufzufordern? Wenn der Vertreter Vermögen und Einkommen nicht verwaltet.
    * @key 20003047/p137/abs2/satz3 -/
def vermoegensbekenntnis137 (tag : Datum) (vertreterVerwaltet : Bool) : Option Ausgang :=
  nurAb fassungAb116a tag (if vertreterVerwaltet then .nichtGeregelt else .besteht)

/-- **§ 137 Abs 2 Satz 4:** Ist die Höhe nach freier Überzeugung festzusetzen? Wenn die vertretene Person der Aufforderung zum Vermögensbekenntnis nicht nachkommt (auf Antrag oder von Amts wegen).
    * @key 20003047/p137/abs2/satz4 -/
def festsetzungFreieUeberzeugung137 (tag : Datum) (aufgefordert nachgekommen : Bool) : Option Ausgang :=
  nurAb fassungAb116a tag (if aufgefordert && !nachgekommen then .besteht else .nichtGeregelt)

/-- **§ 137 Abs 2 Satz 5:** Wie viel Vorschuss ist zu gewähren? Soweit der Vertreter bescheinigt, dass er die ordnungsgemäße Vermögensverwaltung fördert (`bescheinigt` als Teilbetrag).
    * @key 20003047/p137/abs2/satz5 -/
def vorschuss137 (tag : Datum) (beantragt bescheinigt : Nat) : Option Nat := nurAb AustrianLawLean.AussStrG.Geltung.inkrafttreten tag (min beantragt bescheinigt)

/-- **§ 137 Abs 3:** Ist der streitige Rechtsweg durch die Entscheidung über die Rechnung beschränkt? Nein.
    * @key 20003047/p137/abs3 -/
def streitwegBeschraenkt (tag : Datum) (_bestaetigt : Bool) : Option Ausgang := nurGeltend 137 3 tag .ausgeschlossen

/-- **§ 138 Abs 1 Satz 2:** Muss die Schlussrechnung der vertretenen Person verständlich gemacht werden? Soweit erforderlich (Satz 1, Inhalt: `rechnungOrdnungsgemaess`).
    * @key 20003047/p138/abs1/satz2 -/
def schlussrechnungErlaeutern (tag : Datum) (erforderlich : Wertung) : Option Ausgang :=
  nurGeltend 138 1 tag (match erforderlich with | .ja => .besteht | .nein => .nichtGeregelt | .offen => .offen)

/-- **§ 138 Abs 2:** Ist die Übergabe des Vermögens mit vollstreckbarem Beschluss aufzutragen? Erforderlichenfalls.
    * @key 20003047/p138/abs2 -/
def uebergabeAuftrag (tag : Datum) (verwaltungBeendet : Bool) (erforderlich : Wertung) : Option Ausgang :=
  nurGeltend 138 2 tag
    (if !verwaltungBeendet then .nichtGeregelt else match erforderlich with | .ja => .besteht | .nein => .nichtGeregelt | .offen => .offen)

/-- **§ 138 Abs 3 Satz 1:** Ist die zuvor vertretene Person aufzufordern, das Vermögen zu übernehmen? Nach dem Ende der Minderjährigkeit oder Erwachsenenvertretung, wenn es sich in gerichtlicher Verwahrung befindet.
    * @key 20003047/p138/abs3/satz1 -/
def uebernahmeAuffordern138 (tag : Datum) (vertretungBeendet inGerichtlicherVerwahrung : Bool) : Option Ausgang :=
  nurGeltend 138 3 tag (if vertretungBeendet && inGerichtlicherVerwahrung then .besteht else .nichtGeregelt)

/-- **§ 138 Abs 3 Satz 2:** Ist bei der Aufforderung auf die Vorschriften über die Einziehung gerichtlicher Verwahrnisse hinzuweisen? Ja („Dabei“).
    * @key 20003047/p138/abs3/satz2 -/
def hinweisEinziehung138 (tag : Datum) (zurUebernahmeAufgefordert : Bool) : Option Ausgang :=
  nurGeltend 138 3 tag (if zurUebernahmeAufgefordert then .besteht else .nichtGeregelt)

/-- **§ 138 Abs 3 Satz 3:** Sind die Maßnahmen nach § 133 Abs 4 nach dem Ende aufzuheben? Ja, „sofern“ die Person nicht deren befristete Aufrechterhaltung zur Abwehr sonst drohender Gefahren verlangt.
    * @key 20003047/p138/abs3/satz3 -/
def massnahmenAufheben (tag : Datum) (vertretungBeendet verlangtAufrechterhaltung : Bool) (gefahrDroht : Wertung) : Option Ausgang :=
  nurGeltend 138 3 tag
    (if !vertretungBeendet then .nichtGeregelt
     else if !verlangtAufrechterhaltung then .besteht else match gefahrDroht with | .ja => .ausgeschlossen | .nein => .besteht | .offen => .offen)

/-- **§ 138 Abs 3 Satz 4:** Hat das Gericht für die Löschung zu sorgen? Nach dem Ende, wenn eine Anmerkung der Minderjährigkeit, der Bestellung eines Erwachsenenvertreters oder eines Genehmigungsvorbehalts in Büchern oder Registern steht.
    * @key 20003047/p138/abs3/satz4 -/
def anmerkungLoeschen138 (tag : Datum) (vertretungBeendet anmerkungEingetragen : Bool) : Option Ausgang :=
  nurGeltend 138 3 tag (if vertretungBeendet && anmerkungEingetragen then .besteht else .nichtGeregelt)

theorem ausstr_antrittsrechnung134 :
    antrittsrechnungBis .zwoelfMonate ⟨2026, 3, 1⟩ = some ⟨2027, 3, 1⟩ ∧ antrittsrechnungBis .kalenderjahr ⟨2026, 3, 1⟩ = some ⟨2027, 12, 31⟩ ∧
    antrittsrechnungBis .kalenderjahr ⟨2026, 1, 1⟩ = some ⟨2026, 12, 31⟩ ∧
    antrittsrechnungBis .kalenderjahr ⟨2026, 1, 2⟩ = some ⟨2027, 12, 31⟩ ∧ antrittsrechnungBis .zwoelfMonate ⟨2004, 12, 31⟩ = none ∧
    abstandLaufendeZulaessig ⟨2026, 12, 31⟩ ⟨2029, 12, 31⟩ .ja = .besteht ∧ abstandLaufendeZulaessig ⟨2026, 12, 31⟩ ⟨2030, 1, 1⟩ .ja = .ausgeschlossen ∧
    abstandLaufendeZulaessig ⟨2026, 12, 31⟩ ⟨2029, 12, 31⟩ .nein = .ausgeschlossen ∧
    abstandLaufendeZulaessig ⟨2026, 12, 31⟩ ⟨2029, 12, 31⟩ .offen = .offen ∧
    auftragMitLetzterEntscheidung ⟨2026, 3, 1⟩ .laufendeRechnung = some .besteht ∧ auftragMitLetzterEntscheidung ⟨2026, 3, 1⟩ .schlussrechnung = some .besteht ∧
    auftragMitLetzterEntscheidung ⟨2026, 3, 1⟩ .antrittsrechnung = some .nichtGeregelt := by decide

theorem antrittsrechnungLesartenWeichenAb :
    antrittsrechnungBis .zwoelfMonate ⟨2026, 3, 1⟩ ≠ antrittsrechnungBis .kalenderjahr ⟨2026, 3, 1⟩ := by decide

/-- Befreiung: Eltern im Juli 2018 nur laufende, seit August 2018 alle; Angehörige in beiden Fassungen nur die laufende. -/
theorem ausstr_befreiung135 :
    rechnungPflicht135 ⟨2026, 3, 1⟩ .elternteil .antrittsrechnung false .besteht = some .ausgeschlossen ∧
    rechnungPflicht135 ⟨2026, 3, 1⟩ .elternteil .schlussrechnung false .besteht = some .ausgeschlossen ∧
    rechnungPflicht135 ⟨2026, 3, 1⟩ .elternteil .schlussrechnung true .besteht = some .besteht ∧
    rechnungPflicht135 ⟨2018, 7, 31⟩ .elternteil .schlussrechnung false .besteht = some .besteht ∧
    rechnungPflicht135 ⟨2018, 7, 31⟩ .elternteil .laufendeRechnung false .besteht = some .ausgeschlossen ∧
    rechnungPflicht135 ⟨2018, 8, 1⟩ .jugendhilfetraeger .antrittsrechnung false .besteht = some .ausgeschlossen ∧
    rechnungPflicht135 ⟨2026, 3, 1⟩ .naechsterAngehoeriger .antrittsrechnung false .besteht = some .besteht ∧
    rechnungPflicht135 ⟨2026, 3, 1⟩ .naechsterAngehoeriger .schlussrechnung false .besteht = some .besteht ∧
    rechnungPflicht135 ⟨2026, 3, 1⟩ .naechsterAngehoeriger .laufendeRechnung false .besteht = some .ausgeschlossen ∧
    rechnungPflicht135 ⟨2026, 3, 1⟩ .verein .laufendeRechnung false .besteht = some .ausgeschlossen ∧
    rechnungPflicht135 ⟨2026, 3, 1⟩ .verein .antrittsrechnung false .besteht = some .besteht ∧
    rechnungPflicht135 ⟨2026, 3, 1⟩ .verein .antrittsrechnung false .ausgeschlossen = some .ausgeschlossen ∧
    rechnungPflicht135 ⟨2026, 3, 1⟩ .anderer .laufendeRechnung false .besteht = some .besteht ∧
    rechnungPflicht135 ⟨2018, 6, 30⟩ .elternteil .laufendeRechnung false .besteht = none ∧
    rechnungPflicht135 ⟨2026, 3, 1⟩ .anderer .laufendeRechnung false .ausgeschlossen = some .ausgeschlossen ∧
    rechnungPflicht135 ⟨2026, 3, 1⟩ .anderer .antrittsrechnung false .offen = some .offen ∧
    rechnungPflicht135 ⟨2026, 3, 1⟩ .anderer .schlussrechnung false .nichtGeregelt = some .nichtGeregelt ∧
    rechnungPflicht135 ⟨2026, 3, 1⟩ .verein .laufendeRechnung true .ausgeschlossen = some .besteht ∧
    rechnungPflicht135 ⟨2026, 3, 1⟩ .naechsterAngehoeriger .antrittsrechnung false
      ((AustrianLawLean.AussStrG.PflegschaftsAufsicht.ueberwachungPflicht ⟨2026, 3, 1⟩ .naheAngehoerige ⟨.ja, false, some 1000000, some 0, .nein⟩ .nein).getD .offen) = some .ausgeschlossen ∧
    einschraenkungLaufende ⟨2026, 3, 1⟩ .anderer .nein = some .besteht ∧ einschraenkungLaufende ⟨2026, 3, 1⟩ .anderer .ja = some .ausgeschlossen ∧
    einschraenkungLaufende ⟨2026, 3, 1⟩ .anderer .offen = some .offen ∧
    einschraenkungLaufende ⟨2026, 3, 1⟩ .elternteil .nein = some .nichtGeregelt := by decide

theorem ausstr_belege135 :
    sammelpflicht135 ⟨2026, 3, 1⟩ .ja false 1500000 = some ⟨.ja, false⟩ ∧ sammelpflicht135 ⟨2026, 3, 1⟩ .ja false 1500001 = some ⟨.ja, true⟩ ∧
    sammelpflicht135 ⟨2026, 3, 1⟩ .ja true 0 = some ⟨.ja, true⟩ ∧ sammelpflicht135 ⟨2026, 3, 1⟩ .nein false 0 = some ⟨.nein, false⟩ ∧
    sammelpflicht135 ⟨2026, 3, 1⟩ .nein true 0 = some ⟨.nein, true⟩ ∧
    sammelpflicht135 ⟨2026, 3, 1⟩ .nein false 1500000 = some ⟨.nein, false⟩ ∧ sammelpflicht135 ⟨2026, 3, 1⟩ .nein false 1500001 = some ⟨.nein, true⟩ ∧ sammelpflicht135 ⟨2026, 3, 1⟩ .offen false 0 = some ⟨.offen, false⟩ ∧ sammelpflicht135 ⟨2026, 3, 1⟩ .offen true 0 = some ⟨.offen, true⟩ ∧
    besondererAuftrag135 ⟨2026, 3, 1⟩ .ja = some .besteht ∧ besondererAuftrag135 ⟨2026, 3, 1⟩ .nein = some .nichtGeregelt := by decide

theorem ausstr_rechnung136 :
    let voll : Rechnung136 := ⟨true, true, true, true, .ja⟩
    rechnungOrdnungsgemaess ⟨2026, 3, 1⟩ false .laufendeRechnung voll = some .ja ∧
    rechnungOrdnungsgemaess ⟨2026, 3, 1⟩ false .schlussrechnung { voll with veraenderungen := false } = some .nein ∧
    rechnungOrdnungsgemaess ⟨2026, 3, 1⟩ false .schlussrechnung { voll with einkuenfteUndAusgaben := false } = some .nein ∧
    rechnungOrdnungsgemaess ⟨2026, 3, 1⟩ false .antrittsrechnung { voll with endvermoegen := false } = some .nein ∧
    rechnungOrdnungsgemaess ⟨2026, 3, 1⟩ false .antrittsrechnung { voll with anfangsvermoegen := false } = some .nein ∧
    rechnungOrdnungsgemaess ⟨2026, 3, 1⟩ true .antrittsrechnung ⟨true, false, false, false, .ja⟩ = some .ja ∧
    rechnungOrdnungsgemaess ⟨2026, 3, 1⟩ true .schlussrechnung ⟨false, false, false, true, .ja⟩ = some .ja ∧
    rechnungOrdnungsgemaess ⟨2026, 3, 1⟩ true .schlussrechnung ⟨true, false, false, false, .ja⟩ = some .nein ∧
    rechnungOrdnungsgemaess ⟨2026, 3, 1⟩ true .laufendeRechnung ⟨true, false, false, true, .ja⟩ = some .nein ∧
    rechnungOrdnungsgemaess ⟨2026, 3, 1⟩ true .laufendeRechnung ⟨false, false, true, true, .ja⟩ = some .nein ∧
    rechnungOrdnungsgemaess ⟨2026, 3, 1⟩ false .laufendeRechnung { voll with leichtNachvollziehbar := .offen } = some .offen ∧
    abschlussAnschliessen ⟨2026, 3, 1⟩ true true = some .besteht ∧ abschlussAnschliessen ⟨2026, 3, 1⟩ true false = some .nichtGeregelt ∧
    abschlussHinweis ⟨2026, 3, 1⟩ true false = some .besteht ∧ abschlussHinweis ⟨2026, 3, 1⟩ false true = some .besteht ∧
    abschlussHinweis ⟨2026, 3, 1⟩ false false = some .nichtGeregelt ∧
    belegeVorlegen ⟨2026, 3, 1⟩ true = some .besteht ∧ belegeVorlegen ⟨2026, 3, 1⟩ false = some .ausgeschlossen := by decide

theorem ausstr_entscheidung137 :
    rechnungsentscheidung ⟨2026, 3, 1⟩ .nein false = some .bestaetigen ∧ rechnungsentscheidung ⟨2026, 3, 1⟩ .ja false = some .ergaenzenOderBerichtigen ∧
    rechnungsentscheidung ⟨2026, 3, 1⟩ .ja true = some .versagen ∧ rechnungsentscheidung ⟨2026, 3, 1⟩ .offen true = some .offen ∧
    massnahmenNachRechnung ⟨2026, 3, 1⟩ .ja = some .besteht ∧ massnahmenNachRechnung ⟨2026, 3, 1⟩ .nein = some .nichtGeregelt ∧
    ueberAnspruecheEntscheiden ⟨2026, 3, 1⟩ true = some .besteht ∧ ueberAnspruecheEntscheiden ⟨2026, 3, 1⟩ false = some .nichtGeregelt ∧
    entnahme137 ⟨2026, 3, 1⟩ 500 (some 200) = some 200 ∧ entnahme137 ⟨2026, 3, 1⟩ 500 (some 800) = some 500 ∧ entnahme137 ⟨2026, 3, 1⟩ 500 none = none ∧
    vorschuss137 ⟨2026, 3, 1⟩ 500 100 = some 100 ∧ vorschuss137 ⟨2026, 3, 1⟩ 500 900 = some 500 ∧
    vermoegensbekenntnis137 ⟨2026, 3, 1⟩ false = some .besteht ∧ vermoegensbekenntnis137 ⟨2026, 3, 1⟩ true = some .nichtGeregelt ∧
    festsetzungFreieUeberzeugung137 ⟨2026, 3, 1⟩ true false = some .besteht ∧ festsetzungFreieUeberzeugung137 ⟨2026, 3, 1⟩ true true = some .nichtGeregelt ∧
    festsetzungFreieUeberzeugung137 ⟨2026, 3, 1⟩ false false = some .nichtGeregelt ∧
    vorschuss137 ⟨2004, 12, 31⟩ 500 100 = none ∧ vorschuss137 ⟨2005, 1, 1⟩ 500 100 = some 100 := by decide

theorem ausstr_streitweg137 : streitwegBeschraenkt ⟨2026, 3, 1⟩ true = streitwegBeschraenkt ⟨2026, 3, 1⟩ false := rfl

theorem ausstr_schluss138 :
    schlussrechnungErlaeutern ⟨2026, 3, 1⟩ .ja = some .besteht ∧ schlussrechnungErlaeutern ⟨2026, 3, 1⟩ .nein = some .nichtGeregelt ∧
    uebergabeAuftrag ⟨2026, 3, 1⟩ true .ja = some .besteht ∧ uebergabeAuftrag ⟨2026, 3, 1⟩ false .ja = some .nichtGeregelt ∧
    uebergabeAuftrag ⟨2026, 3, 1⟩ true .nein = some .nichtGeregelt ∧ uebergabeAuftrag ⟨2026, 3, 1⟩ true .offen = some .offen ∧
    massnahmenAufheben ⟨2026, 3, 1⟩ true false .ja = some .besteht ∧ massnahmenAufheben ⟨2026, 3, 1⟩ true true .ja = some .ausgeschlossen ∧
    massnahmenAufheben ⟨2026, 3, 1⟩ true true .nein = some .besteht ∧ massnahmenAufheben ⟨2026, 3, 1⟩ true true .offen = some .offen ∧
    massnahmenAufheben ⟨2026, 3, 1⟩ false false .ja = some .nichtGeregelt ∧
    uebernahmeAuffordern138 ⟨2026, 3, 1⟩ true true = some .besteht ∧ uebernahmeAuffordern138 ⟨2026, 3, 1⟩ false true = some .nichtGeregelt ∧
    uebernahmeAuffordern138 ⟨2026, 3, 1⟩ true false = some .nichtGeregelt ∧
    hinweisEinziehung138 ⟨2026, 3, 1⟩ true = some .besteht ∧ hinweisEinziehung138 ⟨2026, 3, 1⟩ false = some .nichtGeregelt ∧
    anmerkungLoeschen138 ⟨2026, 3, 1⟩ true true = some .besteht ∧ anmerkungLoeschen138 ⟨2026, 3, 1⟩ false true = some .nichtGeregelt ∧
    anmerkungLoeschen138 ⟨2026, 3, 1⟩ true false = some .nichtGeregelt ∧
    streitwegBeschraenkt ⟨2026, 3, 1⟩ true = some .ausgeschlossen := by decide

/-- Am Tag vor dem Beginn gibt keine Funktion ein Ergebnis (30. Juni 2018 bzw. 31. Dezember 2004; § 137 Abs 2 Satz 1 erst ab 1. August 2018). -/
theorem ausstr_beginn134_138 :
    let d : Datum := ⟨2018, 6, 30⟩
    let e : Datum := ⟨2018, 7, 31⟩
    auftragMitLetzterEntscheidung ⟨2004, 12, 31⟩ .laufendeRechnung = none ∧ einschraenkungLaufende d .anderer .nein = none ∧
    sammelpflicht135 d .ja true 0 = none ∧ besondererAuftrag135 d .ja = none ∧ rechnungOrdnungsgemaess d false .laufendeRechnung ⟨true, true, true, true, .ja⟩ = none ∧
    abschlussAnschliessen ⟨2004, 12, 31⟩ true true = none ∧ belegeVorlegen ⟨2004, 12, 31⟩ true = none ∧ rechnungsentscheidung ⟨2004, 12, 31⟩ .nein false = none ∧
    massnahmenNachRechnung ⟨2004, 12, 31⟩ .ja = none ∧
    ueberAnspruecheEntscheiden e true = none ∧ entnahme137 d 500 (some 1) = none ∧ vermoegensbekenntnis137 d false = none ∧ vorschuss137 ⟨2004, 12, 31⟩ 500 100 = none ∧ streitwegBeschraenkt d true = none ∧
    schlussrechnungErlaeutern d .ja = none ∧ uebergabeAuftrag d true .ja = none ∧ massnahmenAufheben d true false .ja = none ∧
    rechnungPflicht135 d .anderer .laufendeRechnung false .besteht = none ∧ abschlussHinweis ⟨2004, 12, 31⟩ true true = none ∧ festsetzungFreieUeberzeugung137 d true false = none ∧
    uebernahmeAuffordern138 d true true = none ∧ hinweisEinziehung138 d true = none ∧ anmerkungLoeschen138 d true true = none := by decide

/-- Am ersten Geltungstag gibt jede Funktion ein Ergebnis (1. Juli bzw. 1. August 2018 oder, wo unverändert, 1. Jänner 2005, je Satz). -/
theorem ausstr_erstertag134_138 :
    (auftragMitLetzterEntscheidung ⟨2005, 1, 1⟩ .laufendeRechnung).isSome = true ∧ (auftragMitLetzterEntscheidung ⟨2005, 1, 1⟩ .antrittsrechnung).isSome = true ∧ (einschraenkungLaufende ⟨2018, 7, 1⟩ .anderer .nein).isSome = true ∧ (sammelpflicht135 ⟨2018, 7, 1⟩ .ja true 0).isSome = true ∧
    (besondererAuftrag135 ⟨2018, 7, 1⟩ .ja).isSome = true ∧ (rechnungOrdnungsgemaess ⟨2018, 7, 1⟩ false .laufendeRechnung ⟨true, true, true, true, .ja⟩).isSome = true ∧ (abschlussAnschliessen ⟨2005, 1, 1⟩ true true).isSome = true ∧
    (belegeVorlegen ⟨2005, 1, 1⟩ true).isSome = true ∧ (rechnungsentscheidung ⟨2005, 1, 1⟩ .nein false).isSome = true ∧ (massnahmenNachRechnung ⟨2005, 1, 1⟩ .ja).isSome = true ∧
    (ueberAnspruecheEntscheiden ⟨2018, 8, 1⟩ true).isSome = true ∧ (entnahme137 ⟨2018, 7, 1⟩ 500 (some 1)).isSome = true ∧ (vermoegensbekenntnis137 ⟨2018, 7, 1⟩ false).isSome = true ∧ (vorschuss137 ⟨2005, 1, 1⟩ 500 100).isSome = true ∧
    (streitwegBeschraenkt ⟨2018, 7, 1⟩ true).isSome = true ∧ (schlussrechnungErlaeutern ⟨2018, 7, 1⟩ .ja).isSome = true ∧ (uebergabeAuftrag ⟨2018, 7, 1⟩ true .ja).isSome = true ∧
    (massnahmenAufheben ⟨2018, 7, 1⟩ true false .ja).isSome = true ∧
    (rechnungPflicht135 ⟨2018, 7, 1⟩ .anderer .laufendeRechnung false .besteht).isSome = true ∧ (abschlussHinweis ⟨2005, 1, 1⟩ true true).isSome = true ∧
    (festsetzungFreieUeberzeugung137 ⟨2018, 7, 1⟩ true false).isSome = true ∧ (uebernahmeAuffordern138 ⟨2018, 7, 1⟩ true true).isSome = true ∧
    (hinweisEinziehung138 ⟨2018, 7, 1⟩ true).isSome = true ∧ (anmerkungLoeschen138 ⟨2018, 7, 1⟩ true true).isSome = true := by decide

end AustrianLawLean.AussStrG.Pflegschaftsrechnung

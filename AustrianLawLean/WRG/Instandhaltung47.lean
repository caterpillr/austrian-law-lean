import AustrianLawLean.WRG.Abwasser33b
import AustrianLawLean.WRG.Schutzbauten42

/-!
# Instandhaltung, Ablagerungen, Hilfe bei Wassergefahr, Anpassung und Rahmenpläne (§§ 47 bis 53 WRG)

Fassung: RIS, geltende Fassung vom 26. Dezember 2026, CC BY 4.0, WRG (Gesetzesnummer `10010290`): § 47 (`NOR12141180`), § 48 (`NOR12143772`), § 49 (`NOR12143773`), § 50 (`NOR12141182`), § 51 (`NOR12141183`), § 52 (`NOR40044118`), § 53 (`NOR40151489`). Die §§ 48 und 49 gelten in dieser Fassung laut RIS seit 1. Jänner 2000, § 52 seit 22. Dezember 2003, § 53 seit 19. Juni 2013, die übrigen seit 1. Oktober 1997.

Zitate:
* **§ 47 WRG:**
  * § 47 Abs 1 Satz 1: „Im Interesse der Instandhaltung der Gewässer sowie zur Hintanhaltung von Überschwemmungen kann den Eigentümern der Ufergrundstücke durch Bescheid der Wasserrechtsbehörde aufgetragen werden:“
  * § 47 Abs 1 lit a: „die Abstockung und Freihaltung der Uferböschungen und der im Bereiche der regelmäßig wiederkehrenden Hochwässer gelegenen Grundstücke von einzelnen Bäumen, Baumgruppen und Gestrüpp und die entsprechende Bewirtschaftung der vorhandenen Bewachsung;“
  * § 47 Abs 1 lit b: „die entsprechende Bepflanzung der Ufer und Bewirtschaftung der Bewachsung;“
  * § 47 Abs 1 lit c: „die Beseitigung kleiner Uferbrüche und Einrisse und die Räumung kleiner Gerinne von Stöcken, Bäumen, Schutt und anderen den Abfluß hindernden oder die Ablagerung von Sand und Schotter fördernden Gegenständen, soweit dies keine besonderen Fachkenntnisse erfordert und nicht mit beträchtlichen Kosten verbunden ist.“
  * § 47 Abs 2: „Wird eine Verfügung nach Abs. 1 von einem Beteiligten verlangt, so kann dieser auf Antrag des Ufereigentümers zu einem seinem Interesse an der betreffenden Maßnahme entsprechenden Kostenbeiträge (§ 117) verhalten werden.“
* **§ 48 WRG:**
  * § 48 Abs 1 Satz 1: „Bei Gewässern, die häufig ihre Ufer überfluten, dürfen an den Ufern und innerhalb der Grenzen des Hochwasserabflusses (Überschwemmungsgebietes, § 38 Abs. 3) keine Ablagerungen vorgenommen werden, die Wasserverheerungen erheblich vergrößern oder die Beschaffenheit des Wassers wesentlich beeinträchtigen können.“
  * § 48 Abs 1 Satz 2: „Dasselbe gilt für die Ablagerung von Abfällen in aufgelassenen Brunnen oder in Sand- und Schottergruben.“
  * § 48 Abs 2 Satz 1: „Überdies kann der Landeshauptmann, soweit dies zur Instand- und Reinhaltung von Gewässern sowie zur Vermeidung von Wasserschäden für bestimmte Gewässerstrecken oder Grundwasserbereiche – ausgenommen zum Schutz von Wasserversorgungsanlagen nach § 34 – notwendig ist, durch Verordnung untersagen oder regeln:“
  * § 48 Abs 2 lit a: „die Ausübung der Viehweide auf den Uferböschungen und Dämmen sowie im Bereich der Uferpflanzungen,“
  * § 48 Abs 2 lit b: „jede die Lockerung und den Abbruch des Erdreiches fördernde Art der Bodenbenutzung,“
  * § 48 Abs 2 lit c: „die Ablagerung von Abfälle und anderen die Beschaffenheit der Gewässer beeinträchtigenden Stoffen an den Ufern und in Überschwemmungsgebieten,“
  * § 48 Abs 2 lit d: „die Verwendung näher zu bezeichnender Stoffe zur Düngung oder Schädlingsbekämpfung.“
  * § 48 Abs 3: „Weitergehende Anordnungen der gemäß § 140 Abs. 1 Z 5 aufrechterhaltenen Gesetze bleiben unberührt.“
* **§ 49 WRG:**
  * § 49 Abs 1 Satz 1: „Müssen zur augenblicklichen Verhütung der Gefahr von Ufer- oder Dammbrüchen oder von Überschwemmungen schleunige Maßnahmen ergriffen werden, so sind auf Anordnung der Bezirksverwaltungsbehörde oder, bei Gefahr im Verzuge, des Bürgermeisters der bedrohten Gemeinde alle im Gemeindegebiete anwesenden tauglichen Personen zur unentgeltlichen Leistung von Diensten verpflichtet.“
  * § 49 Abs 1 Satz 2: „In solchen Fällen müssen auch vorhandene Baustoffe und Geräte, die zur Bekämpfung der Gefahr erforderlich sind, gegen Entgelt (§ 117) abgegeben werden.“
  * § 49 Abs 1 Satz 3: „Von den genannten Stellen können auch die benachbarten Gemeinden zur Leistung der erforderlichen Hilfe herangezogen werden.“
  * § 49 Abs 2 Satz 1: „Die Gemeinde, der die Hilfe geleistet wurde, hat den Nachbargemeinden auf deren Verlangen die durch die Hilfeleistung erwachsenen baren Auslagen zu ersetzen.“
  * § 49 Abs 2 Satz 2: „Der Anspruch hierauf ist bei sonstigem Verluste binnen drei Monaten nach Beendigung der Hilfeleistung bei der Bezirksverwaltungsbehörde geltend zu machen.“
* **§ 50 WRG:**
  * § 50 Abs 1 Satz 1: „Sofern keine rechtsgültigen Verpflichtungen anderer bestehen, haben die Wasserberechtigten ihre Wasserbenutzungsanlagen einschließlich der dazugehörigen Kanäle, künstlichen Gerinne, Wasseransammlungen sowie sonstigen Vorrichtungen in dem der Bewilligung entsprechenden Zustand und, wenn dieser nicht erweislich ist, derart zu erhalten und zu bedienen, daß keine Verletzung öffentlicher Interessen oder fremder Rechte stattfindet.“
  * § 50 Abs 1 Satz 2: „Ebenso obliegt den Wasserberechtigten die Instandhaltung der Gewässerstrecken im unmittelbaren Anlagenbereich.“
  * § 50 Abs 2 Satz 1: „Nachteilige Wirkungen ihrer Anlagen (Abs. 1) auf andere Gewässerstrecken haben die Wasserberechtigten durch entsprechende Maßnahmen zu beheben.“
  * § 50 Abs 2 Satz 2: „Bestehen bereits Schutz- oder Regulierungsbauten, so haben die Wasserberechtigten die Mehrkosten ihrer Instandhaltung zu tragen.“
  * § 50 Abs 3 Satz 1: „Wenn nach Abs. 1 oder 2 mehrere Berechtigte verpflichtet sind, ist die Aufteilung der aufzuwendenden Kosten mangels gütlicher Übereinkunft durch Bescheid der Wasserrechtsbehörde zu regeln.“
  * § 50 Abs 3 Satz 2: „Der Regelung hat als Grundlage das Verhältnis der bewilligten Wassernutzungen zu dienen, wobei jedoch auf frühere Regelungen öffentlich-rechtlicher oder privatrechtlicher Art sowie auf die wirtschaftlichen Verhältnisse der Beteiligten Rücksicht zu nehmen ist.“
  * § 50 Abs 3 Satz 3: „Ändern sich die Voraussetzungen, unter denen die Aufteilung der Kosten vorgenommen wurde, wesentlich, so hat die Wasserrechtsbehörde auf Antrag eine neue Entscheidung zu treffen.“
  * § 50 Abs 4: „Kann der Berechtigte nicht ermittelt werden, so obliegen die Verpflichtungen nach Abs. 1 und 2 den Personen, denen die Anlage zum Vorteile gereicht, und zwar mangels anderweitiger Einigung nach dem Verhältnis des tatsächlichen Nutzens.“
  * § 50 Abs 5: „Für uneinbringliche Leistungen nach den Abs. 1 bis 4 haften anteilsmäßig die übrigen Verpflichteten.“
  * § 50 Abs 6 Satz 1: „Auf Wasseranlagen, die nicht der Wasserbenutzung dienen, finden die vorstehenden Bestimmungen dem Sinne nach Anwendung.“
  * § 50 Abs 6 Satz 2: „Der Eigentümer einer solchen Wasseranlage hat diese mangels ausdrücklicher Verpflichtung nur insoweit zu erhalten, als es zur Verhütung von Schäden notwendig ist, die durch den Verfall der Anlage entstehen können.“
  * § 50 Abs 6 Satz 3: „Wird durch die Erhaltung der Anlage fremdes Eigentum gegen Wassergefahren geschützt, findet § 42 Abs. 2 sinngemäß Anwendung.“
  * § 50 Abs 7: „Eine Verletzung öffentlicher Interessen im Sinne des Abs. 1 ist auch die offensichtliche Vernachlässigung von Anlagen, deren Errichtung oder Erhaltung aus öffentlichen Mitteln unterstützt wurde.“
  * § 50 Abs 8: „Sofern durch die Räumung oder Spülung von Kanälen, Stauräumen, Ausgleichsbecken und durch ähnliche Maßnahmen die Beschaffenheit von Gewässern beeinträchtigt wird, ist hiefür die wasserrechtliche Bewilligung nach § 32 einzuholen.“
* **§ 51 WRG:**
  * § 51: „Wasserberechtigte, die außer dem Fall einer Mitbenutzung (§ 19) aus dem Bestand oder Betrieb einer fremden Wasserbenutzungsanlage einen unmittelbaren und erheblichen Nutzen ziehen, können auf Antrag des Eigentümers dieser Anlage durch Bescheid des Landeshauptmannes verhalten werden, einen angemessenen Beitrag zu den Kosten der Erhaltung einschließlich der Aufsicht und Wartung zu leisten.“
* **§ 52 WRG:**
  * § 52 Abs 1: „Läßt sich eine fühlbare Verbesserung wasserwirtschaftlicher Verhältnisse dadurch erzielen, daß Wasserbenutzungen oder der Betrieb von Wasserbenutzungsanlagen aufeinander abgestimmt werden, so kann die Wasserrechtsbehörde auf Antrag eines Wasserberechtigten oder Bewilligungswerbers eine die berührten Rechte nicht wesentlich beeinträchtigende, den Berechtigten zumutbare Änderung der Benutzung oder des Betriebes gegen angemessene Entschädigung (§ 117) verfügen.“
  * § 52 Abs 2 Satz 1: „Unter den gleichen Voraussetzungen und Einschränkungen können auch geringfügige Abänderungen fremder Wasserbenutzungsanlagen vorgeschrieben werden.“
  * § 52 Abs 2 Satz 2: „Die Behörde hat vor Einleitung eines Verfahrens gemäß § 21a den zur Wasserbenutzung Berechtigten auf die Möglichkeit eines Antrages gemäß Abs. 1 hinzuweisen.“
  * § 52 Abs 3: „Wasserberechtigte, deren Wasserbedarf für Verbrauchszwecke fremde Trink- oder Nutzwasserversorgungen erschwert, können, soweit es ihnen billigerweise zuzumuten ist, zu Einsparungen ihres Wasserbezuges durch Rücknahme von Brauchwässern in den Wasserkreislauf des Betriebes, durch sonstige Rückgewinnung u. dgl. verhalten werden.“
* **§ 53 WRG:**
  * § 53 Abs 1 Satz 1: „Wer an der Verwirklichung wasserwirtschaftlicher Zielsetzungen, insbesondere der in §§ 30a, c und d festgelegten Ziele interessiert ist, kann dem Bundesminister für Land- und Forstwirtschaft, Umwelt und Wasserwirtschaft unter Berücksichtigung der im Nationalen Gewässerbewirtschaftungsplan für einen Oberflächenwasser- oder Grundwasserkörper festgelegten konkreten Vorgaben einen Entwurf hierfür mit dem Antrag auf Prüfung vorlegen.“
  * § 53 Abs 1 Satz 2: „Ein solcher Entwurf muß fachkundig ausgearbeitet sein und zumindest die erforderlichen hydrologischen und sonstigen Unterlagen unter dem Gesichtspunkt eines ausgeglichenen Wasserhaushaltes, der Versorgung mit Trink-, Nutz- und Bewässerungswasser, der Abwasserbeseitigung, des Hochwasserschutzes, der Wasserkraftnutzung und der Fischerei sowie die Erläuterung der Vorteile des wasserwirtschaftlichen Rahmenplanes enthalten.“
  * § 53 Abs 2: „Soweit sich die Darstellung der anzustrebenden wasserwirtschaftlichen Ordnung gemäß Abs. 1 im Zuge eines wasserrechtlichen Verfahrens als notwendig erweist, kann die Vorlage des Entwurfes für einen wasserwirtschaftlichen Rahmenplan dem Bewilligungswerber durch Bescheid aufgetragen werden.“
  * § 53 Abs 3 Satz 1: „Ist die in einem wasserwirtschaftlichen Rahmenplan dargestellte Ordnung im öffentlichen Interesse gelegen, kann der Bundesminister für Land- und Forstwirtschaft, Umwelt und Wasserwirtschaft diesen Rahmenplan unter Zusammenfassung seiner Grundzüge im Rahmen der Maßnahmenprogrammerstellung für den Nationalen Gewässerbewirtschaftungsplan oder in einer gesonderten Verordnung anerkennen.“
  * § 53 Abs 3 Satz 2: „Ein solcher Rahmenplan ist beim wasserwirtschaftlichen Planungsorgan des betroffenen Landes zur allgemeinen Einsicht bereitzuhalten.“
  * § 53 Abs 3 Satz 3: „Die Verwirklichung des anerkannten Rahmenplanes ist bei allen wasserwirtschaftlichen Maßnahmen als öffentliches Interesse (§ 105) anzustreben.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: VwGH Norm „WRG 1959 §47“ (15, erste zehn), „§48“ und „§49“ (je 0 Treffer), „§50“ (139, erste zehn), „§51“ (0 Treffer), „§52“ (1), „§53“ (13, erste zehn), nur Rechtssätze; OGH/Justiz Norm „WRG §47“, „§50“, „§51“ (gesehen), „§48“, „§49“, „§52“, „§53“ (0 Treffer) und Suchworte § 49 WRG, Hochwasser, Hilfeleistung gemeinsam über die Entscheidungstexte (0 Treffer). VfGH und LVwG nicht abgefragt. Abgerufen am 26. Dezember 2026 (RIS OGD).
* **VwGH Ro 2017/07/0025 (14. 12. 2017), § 47 Abs 1 (AT:VWGH:2017:RO2017070025.J02):** »Die Aufzählung des Abs. 1 des § 47 WRG 1959 ist als taxativ anzusehen.« Deckt, dass das Modell nur die drei Aufträge kennt.
* **VwGH Ro 2017/07/0025 (14. 12. 2017), § 47 (AT:VWGH:2017:RO2017070025.J05):** »Das WRG 1959 enthält keine umfassende, lückenlos alle denkbaren Instandhaltungsnotwendigkeiten erfassende Instandhaltungsverpflichtung, sondern nur partikuläre.« Deckt, dass § 50 beim natürlichen Gewässer nichts sagt (`nichtNach50`).
* **VwGH 2000/07/0053 (28. 6. 2001), § 47 (AT:VWGH:2001:2000070053.X02):** »Künstliche Gerinne und Wassergräben können nicht als Gewässer im Sinne des § 47 Abs. 1 WRG angesehen werden; ihre Instandhaltung wird in § 50 WRG geregelt.« Künstliche Gerinne fallen unter § 50, nicht § 47; Sache der Eingabe `Gegenstand`.
* **VwGH Ra 2023/07/0137 (20. 12. 2024), § 50 Abs 1 (AT:VWGH:2024:RA2023070137.L02):** »Die Instandhaltungspflicht des Wassernutzungsberechtigten nach § 50 Abs. 1 WRG 1959 umfasst auch die Uferschutzbauten.« Deckt, dass die Pflicht der Wasserberechtigten die Uferschutzbauten umfassen kann.
* **VwGH Ra 2021/07/0027 (30. 6. 2022), § 50 Abs 1 (AT:VWGH:2022:RA2021070027.L03):** »Auf § 50 Abs. 1 WRG 1959 gegründete Aufträge zu Instandhaltungs- und Instandsetzungsarbeiten an Kanälen oder künstlichen Gerinnen setzen voraus, dass für eine solche Anlage eine wasserrechtliche Bewilligung vorliegt und die Anlage in Übereinstimmung mit diesem wasserrechtlichen Konsens errichtet wurde;« Die Anlage muss bewilligt und konsensgemäß sein; im Modell ist die Bewilligung vorausgesetzt.
* **VwGH Ra 2021/07/0027 (30. 6. 2022), § 50 Abs 1 (AT:VWGH:2022:RA2021070027.L06):** »Die Erhaltungspflicht der Wasserberechtigten einer ein künstliches Gerinne umfassenden Anlage umfasst Uferschutzbauten nicht, die von Eigentümern anrainender Liegenschaften hergestellt wurden.« Eigentümer anrainender Liegenschaften: eigene Pflicht; Sache der Eingabe.
* **OGH, RS0123642 (ECLI:AT:OGH0002:2008:RS0123642, zuletzt 29. 11. 2017):** »Damit sind jedenfalls Verpflichtungen aufgrund öffentlich-rechtlicher Rechtsakte gemeint.« Deckt `andereVerpflichtung` in `pflichtiger` (§ 50 Abs 6).
* **OGH, RS0122923 (ECLI:AT:OGH0002:2007:RS0122923, zuletzt 29. 11. 2007):** »Eine Verpflichtung zur Leistung eines Beitrags zu den Erhaltungskosten besteht (nur) dann, wenn dem Wasserberechtigten aus den Erhaltungs-, Aufsichts- oder Wartungsmaßnahmen objektiv - allenfalls auch erst auf lange Sicht - ein Vorteil entsteht.« Deckt `unmittelbarerErheblicherNutzen` in `erhaltungsbeitragNichtAusgeschlossen`; das Gesetz verlangt darüber hinaus Unmittelbarkeit und Erheblichkeit.
* **OGH, RS0046073 (ECLI:AT:OGH0002:1975:RS0046073, zuletzt 23. 6. 1995):** »1.) Wird die gütliche Übereinkunft im Zuge eines Wasserrechtsverfahrens getroffen, ist sie im Bescheid über die Bewilligung des Wasserrechts zu beurkunden; über die Auslegung und die Rechtswirkungen eines solchen Übereinkommens hat im Streitfall die Wasserrechtsbehörde zu entscheiden; die Anrufung der Gerichte ist dann ausgeschlossen. […]« Zur gütlichen Übereinkunft; nicht modelliert.
* **VwGH 92/07/0184 (27. 6. 1995), § 52 Abs 1 (AT:VWGH:1995:1992070184.X01):** »§ 52 Abs 1 WRG setzt zur stattgebenden Erledigung eines auf ihn gestützten Anpassungsauftrages voraus, daß eine Änderung der Benutzung oder des Betriebes einer fremden Wasserbenutzungsanlage dem Berechtigten zumutbar ist, dessen berührte Rechte nicht wesentlich beeinträchtigt werden, und daß die mit einer solchen Änderung bewirkte Abstimmung von Wasserbenutzungen oder dem Betrieb von Wasserbenutzungsanlagen aufeinander eine fühlbare Verbesserung wasserwirtschaftlicher Verhältnisse erzielt.« Deckt die Voraussetzungen in `abstimmungVerfuegbar`.
* **VwGH 97/07/0019 (20. 9. 2001), § 53 (AT:VWGH:2001:1997070019.X08):** »Auf Erlassung der Vorlage eines Entwurfes für einen wasserwirtschaftlichen Rahmenplan hat niemand einen Rechtsanspruch (E 22. Dezember 1972, 637/72, VwSlg 8339 A/1972).« Passt dazu, dass niemand die Vorlage eines Rahmenplans verlangen kann; § 53 Abs 2 bleibt „nicht ausgeschlossen“.

## Annahmen

* Die Dreimonatsfrist des § 49 Abs 2 läuft ab der Beendigung der Hilfeleistung und endet am gleichen Tag des dritten folgenden Monats. Ob sie eine verfahrensrechtliche Frist (§ 33 Abs 2 AVG, Postlauf zählt nicht) oder eine materiellrechtliche (§ 903 ABGB, Art 5 EuFrÜb) ist, ist nicht entschieden: Gehen die Antworten auseinander, ist sie `offen`, ebenso wenn das Schreiben vor Fristende aufgegeben, aber erst danach eingelangt ist. Beginnt die Hilfeleistung vor dem 1. Jänner 2000 oder berührt die Frist das Frühjahr 2020, rechnet das Modell nicht.
* § 50 Abs 1 gilt nur für Anlagen; ein natürliches Gewässer außerhalb des Anlagenbereichs ist dort nicht erfasst. Daraus folgt nicht, dass den Ufereigentümer keine Pflicht trifft: § 47 lässt Aufträge an ihn zu.
* Beträge in ganzen Cent, Aufteilungen abgerundet.

## Befunde

* **Befund in Alltagssprache (`wrg_instandhaltung_natuerlich`):** Ein natürliches Gerinne muss der Ufereigentümer nicht allein deshalb räumen; die Behörde kann ihm aber bei kleinen, billigen Arbeiten ohne Fachkenntnis einen Auftrag erteilen.
* **Befund in Alltagssprache (`wrg_hilfe49_grenzen`):** Nachbargemeinden verlieren den Ersatz ihrer Barauslagen, wenn sie ihn nicht binnen drei Monaten nach dem Ende der Hilfe bei der Bezirksverwaltungsbehörde geltend machen.

## Nicht modelliert

* @nicht-modelliert p48/abs2/satz1: Verordnungsermächtigung des Landeshauptmannes
* @nicht-modelliert p48/abs2/lita: Inhalt möglicher Verordnung (Viehweide)
* @nicht-modelliert p48/abs2/litb: Inhalt möglicher Verordnung (Bodenbenutzung)
* @nicht-modelliert p48/abs2/litc: Inhalt möglicher Verordnung (Ablagerungen)
* @nicht-modelliert p48/abs2/litd: Inhalt möglicher Verordnung (Düngung, Schädlingsbekämpfung)
* @nicht-modelliert p48/abs3: Weitergehende Anordnungen aufrechterhaltener Gesetze bleiben unberührt
* @nicht-modelliert p53/abs1/satz1: Befugnis jedes an wasserwirtschaftlichen Zielen Interessierten, einen Entwurf vorzulegen; Bedingung ist allein das Interesse, eine Funktion wäre eine Identität
* @nicht-modelliert p53/abs3/satz1: Ermessen zur Anerkennung, allein an das öffentliche Interesse gebunden; eine Funktion wäre eine Identität
* @nicht-modelliert p53/abs3/satz2: Bereithalten des anerkannten Plans zur Einsicht
* @nicht-modelliert p53/abs3/satz3: Ziel, die Verwirklichung des Plans anzustreben; öffentliches Interesse ohne eigene Voraussetzung

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 47 bis 53 WRG: Instandhaltung der Gewässer und Anlagen, Ablagerungsverbot, Hilfeleistung bei Wassergefahr, Anpassung an die Wasserwirtschaft, Rahmenpläne | `wrg_instandhaltung_natuerlich`, `wrg_hilfe49_grenzen`, `wrg_aufteilung50_grenzen`

namespace AustrianLawLean.WRG.Instandhaltung47

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigAvgOderArt5)
open AustrianLawLean.WRG.Abwasser33b (fristHandlungCovidOffen fruehjahr2020Beruehrt)
open AustrianLawLean.WRG.Schutzbauten42 (mussSchuetzenOderDulden)

/-! ## § 47 und § 48 -/

/-- Die möglichen Aufträge an Ufereigentümer. -/
inductive Auftrag where
  /-- lit a: Abstockung und Freihaltung von Uferböschungen und Grundstücken im Bereich regelmäßiger Hochwässer. -/
  | abstockung
  /-- lit b: Bepflanzung der Ufer und Bewirtschaftung der Bewachsung. -/
  | bepflanzung
  /-- lit c: Beseitigung kleiner Uferbrüche, Räumung kleiner Gerinne; nur ohne besondere Fachkenntnisse und ohne beträchtliche Kosten. -/
  | kleineRaeumung (besondereFachkenntnisse betraechtlicheKosten : Wertung)
  deriving DecidableEq, Repr

/-- § 47 Abs 1: Die Behörde kann dem Ufereigentümer im Interesse der Instandhaltung oder gegen Überschwemmungen diese Aufträge erteilen. `ja` heißt: nicht ausgeschlossen.
    @key p47/abs1/satz1
    @key p47/abs1/lita
    @key p47/abs1/litb
    @key p47/abs1/litc -/
def auftragNichtAusgeschlossen (imInteresse : Wertung) (a : Auftrag) : Wertung :=
  imInteresse.und (match a with
    | .abstockung => .ja
    | .bepflanzung => .ja
    | .kleineRaeumung f k => f.nicht.und k.nicht)

/-- § 47 Abs 2: Wer die Verfügung verlangt, kann auf Antrag des Ufereigentümers zu einem Kostenbeitrag nach seinem Interesse verhalten werden.
    @key p47/abs2 -/
def beitragDesVerlangendenNichtAusgeschlossen (verfuegungVerlangt antragDesUfereigentuemers : Bool) : Bool := verfuegungVerlangt && antragDesUfereigentuemers

/-- § 48 Abs 1 Satz 1: Bei häufig überflutenden Gewässern ist an den Ufern und im Hochwasserabflussgebiet das Ablagern verboten, wenn es Verheerungen erheblich vergrößern oder die Wasserbeschaffenheit wesentlich beeinträchtigen kann.
    @key p48/abs1/satz1 -/
def ablagerungVerboten (haeufigeUeberflutung : Wertung) (amUferOderImHochwasserabfluss : Bool) (vergroessertVerheerungen beeintraechtigtBeschaffenheit : Wertung) : Wertung :=
  haeufigeUeberflutung.und ((Wertung.ofBool amUferOderImHochwasserabfluss).und (vergroessertVerheerungen.oder beeintraechtigtBeschaffenheit))

/-- § 48 Abs 1 Satz 2: ‚Dasselbe gilt‘ für Abfälle in aufgelassenen Brunnen und Sand- oder Schottergruben. Ob das auch dann gilt, wenn keine Wirkung nach Satz 1 droht, sagt der Text nicht; dann offen.
    @key p48/abs1/satz2 -/
def abfallInBrunnenOderGrubeVerboten (wirkungNachSatz1 : Wertung) : Wertung := if wirkungNachSatz1 = .ja then .ja else .offen

/-! ## § 49: Hilfeleistung bei Wassergefahr -/

/-- Wer die Dienste anordnet. -/
inductive Anordnung where
  | bezirksverwaltungsbehoerde
  /-- Bürgermeister der bedrohten Gemeinde, nur bei Gefahr im Verzug. -/
  | buergermeister (gefahrImVerzug : Wertung)
  | keine
  deriving DecidableEq, Repr

/-- § 49 Abs 1 Satz 1: Alle im Gemeindegebiet anwesenden tauglichen Personen sind auf Anordnung zu unentgeltlichen Diensten verpflichtet, wenn zur augenblicklichen Verhütung der Gefahr schleunige Maßnahmen nötig sind.
    @key p49/abs1/satz1 -/
def dienstpflicht (augenblicklicheGefahr : Wertung) (anordnung : Anordnung) (anwesend : Bool) (tauglich : Wertung) : Wertung :=
  augenblicklicheGefahr.und ((match anordnung with
    | .bezirksverwaltungsbehoerde => Wertung.ja
    | .buergermeister g => g
    | .keine => Wertung.nein).und ((Wertung.ofBool anwesend).und tauglich))

/-- § 49 Abs 1 Satz 2: Vorhandene Baustoffe und Geräte, die zur Bekämpfung erforderlich sind, müssen gegen Entgelt (§ 117) abgegeben werden.
    @key p49/abs1/satz2 -/
def abgabepflicht (vorhanden : Bool) (erforderlich : Wertung) (augenblicklicheGefahr : Wertung) : Wertung :=
  augenblicklicheGefahr.und ((Wertung.ofBool vorhanden).und erforderlich)

/-- § 49 Abs 1 Satz 3: Die genannten Stellen können auch Nachbargemeinden heranziehen, die erforderliche Hilfe zu leisten.
    @key p49/abs1/satz3 -/
def nachbargemeindenHeranziehbar (anordnendeStelle erforderlich : Wertung) : Wertung := anordnendeStelle.und erforderlich

/-- § 49 Abs 2 Satz 1 mit Satz 2: Was die Gemeinde an baren Auslagen (Cent) ersetzt: auf Verlangen, bei gewahrtem Anspruch alles, bei verlorenem nichts; `none`: offen, ob der Anspruch gewahrt ist.
    @key p49/abs2/satz1 -/
def barauslagenErsatz (verlangt : Bool) (auslagenCent : Nat) (gewahrt : Wertung) : Option Nat :=
  if !verlangt then some 0
  else match gewahrt with
    | .ja => some auslagenCent
    | .nein => some 0
    | .offen => none

/-- § 49 Abs 2 Satz 2: Der Anspruch ist bei sonstigem Verlust binnen drei Monaten nach Beendigung der Hilfe bei der Bezirksverwaltungsbehörde geltend zu machen.
    `aufgabe`: Tag der Postaufgabe (`none`: unbekannt), `eingang`: Tag des Einlangens.
    @key p49/abs2/satz2 -/
def anspruchGewahrt (ende : Datum) (aufgabe : Option Datum) (eingang : Datum) : Wertung :=
  if Datum.lt ende ⟨2000, 1, 1⟩ then .offen
  else
    let letzter := ende.plusMonate 3
    match fristHandlungCovidOffen ende letzter eingang with
    | .nein => match aufgabe with
      | some a => if fristHandlungCovidOffen ende letzter a = .nein then .nein else .offen
      | none => .offen
    | w => w

/-! ## § 50: Instandhaltung -/

/-- Worum es bei der Instandhaltung geht. -/
inductive Gegenstand where
  /-- Wasserbenutzungsanlage samt Kanälen, Gerinnen, Wasseransammlungen und Vorrichtungen (Abs 1 Satz 1). -/
  | benutzungsanlage
  /-- Gewässerstrecke im unmittelbaren Anlagenbereich (Abs 1 Satz 2). -/
  | streckeImAnlagenbereich
  /-- Sonstige Wasseranlage, die nicht der Benutzung dient (Abs 6). -/
  | sonstigeWasseranlage
  /-- Natürliches Gewässer außerhalb des Anlagenbereichs. -/
  | natuerlichesGewaesser
  deriving DecidableEq, Repr

/-- Wer instand zu halten hat. -/
inductive Pflichtiger where
  /-- Aufgrund rechtsgültiger Verpflichtung anderer. -/
  | verpflichteteAndere
  | wasserberechtigte
  /-- Abs 4: die Nutznießer, wenn der Berechtigte nicht ermittelt werden kann. -/
  | nutzniesser
  /-- Abs 6: der Eigentümer der sonstigen Anlage, nur soweit zur Verhütung von Verfallsschäden nötig. -/
  | eigentuemerDerAnlage
  /-- § 50 regelt den Fall nicht. -/
  | nichtNach50
  | offen
  deriving DecidableEq, Repr

/-- § 50 Abs 1, 4 und 6: Wer die Anlage oder Strecke instand zu halten hat.
    @key p50/abs1/satz1
    @key p50/abs1/satz2
    @key p50/abs4
    @key p50/abs6/satz1
    @key p50/abs6/satz2 -/
def pflichtiger (g : Gegenstand) (andereVerpflichtung : Wertung) (berechtigterErmittelbar : Bool) : Pflichtiger :=
  match g with
  | .natuerlichesGewaesser => .nichtNach50
  | _ => match andereVerpflichtung with
    | .ja => .verpflichteteAndere
    | .offen => .offen
    | .nein => match g with
      | .sonstigeWasseranlage => .eigentuemerDerAnlage
      | _ => if berechtigterErmittelbar then .wasserberechtigte else .nutzniesser

/-- § 50 Abs 6 Satz 2: Der Eigentümer der sonstigen Anlage hat sie mangels ausdrücklicher Verpflichtung nur so weit zu erhalten, als es zur Verhütung von Verfallsschäden nötig ist.
    @key p50/abs6/satz2 -/
def erhaltungDurchEigentuemerNoetig (ausdruecklicheVerpflichtung : Bool) (schadenDurchVerfallMoeglich : Wertung) : Wertung :=
  if ausdruecklicheVerpflichtung then .ja else schadenDurchVerfallMoeglich

/-- § 50 Abs 6 Satz 3: Schützt die Erhaltung fremdes Eigentum vor Wassergefahren, gilt § 42 Abs 2 sinngemäß (Pflicht bei Unterlassen, fremder Gefahr und ohne verpflichtete Dritte).
    `none`: Die Anlage schützt kein fremdes Eigentum, der Satz ist nicht anwendbar.
    @key p50/abs6/satz3 -/
def schutzpflichtUeberVerweis (schuetztFremdesEigentum unterlassen gefahrFuerFremdes dritteVerpflichtet : Wertung) : Option Wertung :=
  match schuetztFremdesEigentum, mussSchuetzenOderDulden unterlassen gefahrFuerFremdes dritteVerpflichtet with
  | .nein, _ => none
  | .ja, w => some w
  | .offen, .nein => some .nein
  | .offen, _ => some .offen

/-- § 50 Abs 2 Satz 1: Nachteilige Wirkungen der Anlage auf andere Gewässerstrecken haben die Wasserberechtigten zu beheben.
    @key p50/abs2/satz1 -/
def behebungGeschuldet (wirktAufAndereStrecke nachteilig : Wertung) : Wertung := wirktAufAndereStrecke.und nachteilig

/-- § 50 Abs 2 Satz 2: Bei bestehenden Schutzbauten sind die Mehrkosten ihrer Instandhaltung zu tragen (Cent).
    @key p50/abs2/satz2 -/
def mehrkostenDerSchutzbauten (kostenMitAnlageCent kostenOhneAnlageCent : Nat) : Nat := kostenMitAnlageCent - kostenOhneAnlageCent

/-- § 50 Abs 3 Satz 1 und 2: Anteil an den Kosten nach dem Verhältnis der bewilligten Wassernutzungen (abgerundet), wenn nicht einvernehmlich geregelt. Frühere Regelungen und die wirtschaftlichen Verhältnisse sind zu berücksichtigen: Weicht die Behörde deshalb ab, rechnet das Modell nicht.
    @key p50/abs3/satz1
    @key p50/abs3/satz2 -/
def kostenanteil (kostenCent eigeneNutzung summeNutzungen : Nat) (einvernehmlichCent : Option Nat) (besondereRuecksicht : Wertung) : Option Nat :=
  match einvernehmlichCent with
  | some c => some c
  | none =>
      if summeNutzungen = 0 || summeNutzungen < eigeneNutzung || besondereRuecksicht != .nein then none
      else some (kostenCent * eigeneNutzung / summeNutzungen)

/-- § 50 Abs 3 Satz 3: Neue Entscheidung nur bei wesentlicher Änderung der Voraussetzungen und auf Antrag.
    @key p50/abs3/satz3 -/
def neueAufteilungZuTreffen (antrag : Bool) (wesentlicheAenderung : Wertung) : Wertung := (Wertung.ofBool antrag).und wesentlicheAenderung

/-- § 50 Abs 5: Den Ausfall eines Pflichtigen tragen die übrigen anteilsmäßig (Cent, abgerundet).
    @key p50/abs5 -/
def ausfallsanteil (ausfallCent eigenerAnteil summeDerUebrigen : Nat) : Option Nat :=
  if summeDerUebrigen = 0 || summeDerUebrigen < eigenerAnteil then none else some (ausfallCent * eigenerAnteil / summeDerUebrigen)

/-- § 50 Abs 7: Auch die offensichtliche Vernachlässigung öffentlich geförderter Anlagen ist eine Verletzung öffentlicher Interessen.
    @key p50/abs7 -/
def vernachlaessigungIstVerletzung (offensichtlich : Wertung) (oeffentlichGefoerdert : Bool) : Wertung :=
  match offensichtlich.und (Wertung.ofBool oeffentlichGefoerdert) with
  | .ja => .ja
  | _ => .offen

/-- § 50 Abs 8: Beeinträchtigt die Räumung oder Spülung die Beschaffenheit, ist die Bewilligung nach § 32 einzuholen.
    @key p50/abs8 -/
def raeumungBewilligungNoetig (beschaffenheitBeeintraechtigt : Wertung) : Wertung :=
  if beschaffenheitBeeintraechtigt = .ja then .ja else .offen

/-! ## §§ 51 bis 53 -/

/-- § 51: Wer außerhalb einer Mitbenutzung (§ 19) aus fremder Anlage unmittelbaren und erheblichen Nutzen zieht, kann auf Antrag des Anlageneigentümers durch den Landeshauptmann zum Erhaltungsbeitrag verhalten werden.
    @key p51/t1 -/
def erhaltungsbeitragNichtAusgeschlossen (wasserberechtigt antragDesEigentuemers mitbenutzung : Bool) (unmittelbarerErheblicherNutzen : Wertung) : Wertung :=
  (Wertung.ofBool (wasserberechtigt && antragDesEigentuemers && !mitbenutzung)).und unmittelbarerErheblicherNutzen

/-- § 52 Abs 1: Auf Antrag eines Wasserberechtigten oder Bewilligungswerbers kann gegen angemessene Entschädigung eine nicht wesentlich beeinträchtigende, zumutbare Änderung verfügt werden, wenn die Abstimmung eine fühlbare Verbesserung bringt.
    @key p52/abs1 -/
def abstimmungVerfuegbar (antrag : Bool) (fuehlbareVerbesserung nichtWesentlichBeeintraechtigend zumutbar : Wertung) : Wertung :=
  (Wertung.ofBool antrag).und (fuehlbareVerbesserung.und (nichtWesentlichBeeintraechtigend.und zumutbar))

/-- § 52 Abs 2 Satz 1: Unter den gleichen Voraussetzungen auch geringfügige Änderungen fremder Anlagen.
    @key p52/abs2/satz1 -/
def fremdeAnlageAenderbar (voraussetzungenAbs1 geringfuegig : Wertung) : Wertung := voraussetzungenAbs1.und geringfuegig

/-- § 52 Abs 2 Satz 2: Vor Einleitung eines Verfahrens nach § 21a ist der Wasserberechtigte auf die Möglichkeit eines Antrags nach Abs 1 hinzuweisen (eine Pflicht, kein Ausschlussgrund für § 21a).
    @key p52/abs2/satz2 -/
def hinweisPflicht (einleitung21aBeabsichtigt wasserberechtigt : Bool) : Bool := einleitung21aBeabsichtigt && wasserberechtigt

/-- § 52 Abs 3: Wer mit seinem Verbrauch fremde Trink- oder Nutzwasserversorgungen erschwert, kann, soweit billigerweise zumutbar, zu Einsparungen verhalten werden.
    @key p52/abs3 -/
def einsparungNichtAusgeschlossen (erschwertFremdeVersorgung zumutbar : Wertung) : Wertung := erschwertFremdeVersorgung.und zumutbar

/-- Der Inhalt eines Entwurfs für einen wasserwirtschaftlichen Rahmenplan (§ 53 Abs 1 Satz 2). -/
structure Rahmenplanentwurf where
  fachkundig : Wertung
  unterlagen : Bool
  wasserhaushalt : Bool
  wasserversorgung : Bool
  abwasser : Bool
  hochwasserschutz : Bool
  wasserkraft : Bool
  fischerei : Bool
  vorteileErlaeutert : Bool
  deriving DecidableEq, Repr

/-- § 53 Abs 1 Satz 2: Fachkundig ausgearbeitet und mit den Unterlagen zu Wasserhaushalt, Wasserversorgung, Abwasser, Hochwasserschutz, Wasserkraft und Fischerei sowie den Vorteilen.
    @key p53/abs1/satz2 -/
def entwurfVollstaendig (e : Rahmenplanentwurf) : Wertung :=
  e.fachkundig.und (Wertung.ofBool (e.unterlagen && e.wasserhaushalt && e.wasserversorgung && e.abwasser && e.hochwasserschutz && e.wasserkraft && e.fischerei && e.vorteileErlaeutert))

/-- § 53 Abs 2: Erweist sich im Verfahren eine Darstellung als notwendig, kann die Vorlage dem Bewilligungswerber durch Bescheid aufgetragen werden.
    @key p53/abs2 -/
def vorlageAufgetragenNichtAusgeschlossen (imVerfahrenNotwendig : Wertung) (bewilligungswerber : Bool) : Wertung :=
  imVerfahrenNotwendig.und (Wertung.ofBool bewilligungswerber)

/-! ## Sätze -/

/-- Das natürliche Gewässer fällt nicht unter § 50; der Auftrag nach § 47 lit c nur ohne Fachkenntnis und hohe Kosten. -/
theorem wrg_instandhaltung_natuerlich :
    pflichtiger .natuerlichesGewaesser .nein true = .nichtNach50 ∧
    auftragNichtAusgeschlossen .ja (.kleineRaeumung .nein .nein) = .ja ∧ auftragNichtAusgeschlossen .ja (.kleineRaeumung .ja .nein) = .nein ∧
    auftragNichtAusgeschlossen .ja (.kleineRaeumung .nein .ja) = .nein ∧ auftragNichtAusgeschlossen .nein .abstockung = .nein ∧
    auftragNichtAusgeschlossen .ja .bepflanzung = .ja := by decide

/-- Wer instand hält. -/
theorem wrg_pflichtiger50_faelle :
    pflichtiger .benutzungsanlage .nein true = .wasserberechtigte ∧ pflichtiger .benutzungsanlage .nein false = .nutzniesser ∧
    pflichtiger .benutzungsanlage .ja true = .verpflichteteAndere ∧ pflichtiger .benutzungsanlage .offen true = .offen ∧
    pflichtiger .streckeImAnlagenbereich .nein true = .wasserberechtigte ∧ pflichtiger .sonstigeWasseranlage .nein true = .eigentuemerDerAnlage ∧
    erhaltungDurchEigentuemerNoetig false .nein = .nein ∧ erhaltungDurchEigentuemerNoetig false .ja = .ja ∧ erhaltungDurchEigentuemerNoetig true .nein = .ja ∧
    schutzpflichtUeberVerweis .ja .ja .ja .nein = some .ja ∧ schutzpflichtUeberVerweis .nein .ja .ja .nein = none ∧
    schutzpflichtUeberVerweis .ja .nein .ja .nein = some .nein ∧ schutzpflichtUeberVerweis .offen .ja .ja .nein = some .offen ∧
    schutzpflichtUeberVerweis .offen .nein .ja .nein = some .nein ∧ behebungGeschuldet .ja .ja = .ja ∧ behebungGeschuldet .ja .nein = .nein ∧ behebungGeschuldet .nein .ja = .nein ∧
    vernachlaessigungIstVerletzung .ja true = .ja ∧ vernachlaessigungIstVerletzung .ja false = .offen ∧
    vernachlaessigungIstVerletzung .nein true = .offen ∧ raeumungBewilligungNoetig .ja = .ja ∧ raeumungBewilligungNoetig .nein = .offen := by decide

/-- Aufteilung nach Wassernutzungen; Ausfall; Mehrkosten. -/
theorem wrg_aufteilung50_grenzen :
    kostenanteil 90000 1 3 none .nein = some 30000 ∧ kostenanteil 90000 3 3 none .nein = some 90000 ∧ kostenanteil 90000 4 3 none .nein = none ∧
    kostenanteil 90000 1 0 none .nein = none ∧ kostenanteil 90000 1 3 none .offen = none ∧ kostenanteil 90000 1 3 (some 100) .ja = some 100 ∧
    ausfallsanteil 30000 1 2 = some 15000 ∧ ausfallsanteil 30000 2 2 = some 30000 ∧ ausfallsanteil 30000 1 0 = none ∧
    mehrkostenDerSchutzbauten 500 300 = 200 ∧ mehrkostenDerSchutzbauten 300 500 = 0 ∧ neueAufteilungZuTreffen true .ja = .ja ∧
    neueAufteilungZuTreffen false .ja = .nein := by decide

/-- Drei Monate: am letzten Tag gewahrt, danach verloren, wenn auch die Aufgabe zu spät war; sonst offen. -/
theorem wrg_hilfe49_grenzen :
    anspruchGewahrt ⟨2026, 3, 2⟩ (some ⟨2026, 6, 2⟩) ⟨2026, 6, 2⟩ = .ja ∧ anspruchGewahrt ⟨2026, 3, 2⟩ (some ⟨2026, 6, 3⟩) ⟨2026, 6, 3⟩ = .nein ∧
    anspruchGewahrt ⟨2026, 3, 2⟩ (some ⟨2026, 6, 1⟩) ⟨2026, 6, 3⟩ = .offen ∧ anspruchGewahrt ⟨2026, 3, 2⟩ none ⟨2026, 6, 3⟩ = .offen ∧
    anspruchGewahrt ⟨2020, 1, 10⟩ (some ⟨2020, 4, 14⟩) ⟨2020, 4, 14⟩ = .offen ∧ anspruchGewahrt ⟨1999, 3, 2⟩ none ⟨1999, 4, 1⟩ = .offen := by decide +kernel

/-- Fristende am Samstag, 6. Juni 2026: am Montag noch gewahrt, am Dienstag nicht. -/
theorem wrg_hilfe49_wochenende :
    anspruchGewahrt ⟨2026, 3, 6⟩ (some ⟨2026, 6, 8⟩) ⟨2026, 6, 8⟩ = .ja ∧ anspruchGewahrt ⟨2026, 3, 6⟩ (some ⟨2026, 6, 9⟩) ⟨2026, 6, 9⟩ = .nein := by
  decide +kernel

/-- Dienste, Abgabe, Ersatz. -/
theorem wrg_dienste49_faelle :
    dienstpflicht .ja .bezirksverwaltungsbehoerde true .ja = .ja ∧ dienstpflicht .ja (.buergermeister .nein) true .ja = .nein ∧
    dienstpflicht .ja (.buergermeister .ja) true .ja = .ja ∧ dienstpflicht .ja .keine true .ja = .nein ∧ dienstpflicht .ja .bezirksverwaltungsbehoerde false .ja = .nein ∧
    dienstpflicht .ja .bezirksverwaltungsbehoerde true .nein = .nein ∧ dienstpflicht .nein .bezirksverwaltungsbehoerde true .ja = .nein ∧
    abgabepflicht true .ja .ja = .ja ∧ abgabepflicht false .ja .ja = .nein ∧ abgabepflicht true .nein .ja = .nein ∧
    nachbargemeindenHeranziehbar .ja .nein = .nein ∧ nachbargemeindenHeranziehbar .ja .ja = .ja ∧
    barauslagenErsatz true 5000 .ja = some 5000 ∧ barauslagenErsatz false 5000 .ja = some 0 ∧
    barauslagenErsatz true 5000 .nein = some 0 ∧ barauslagenErsatz true 5000 .offen = none := by decide

/-- Ablagerungen. -/
theorem wrg_ablagerung48_faelle :
    ablagerungVerboten .ja true .ja .nein = .ja ∧ ablagerungVerboten .ja true .nein .ja = .ja ∧ ablagerungVerboten .ja true .nein .nein = .nein ∧
    ablagerungVerboten .nein true .ja .ja = .nein ∧ ablagerungVerboten .ja false .ja .ja = .nein ∧ abfallInBrunnenOderGrubeVerboten .ja = .ja ∧
    abfallInBrunnenOderGrubeVerboten .nein = .offen := by decide

/-- Beiträge, Anpassung, Rahmenpläne. -/
theorem wrg_anpassung51bis53_faelle :
    beitragDesVerlangendenNichtAusgeschlossen true true = true ∧ beitragDesVerlangendenNichtAusgeschlossen true false = false ∧
    erhaltungsbeitragNichtAusgeschlossen true true false .ja = .ja ∧ erhaltungsbeitragNichtAusgeschlossen true true true .ja = .nein ∧
    erhaltungsbeitragNichtAusgeschlossen true false false .ja = .nein ∧ erhaltungsbeitragNichtAusgeschlossen false true false .ja = .nein ∧
    abstimmungVerfuegbar true .ja .ja .ja = .ja ∧ abstimmungVerfuegbar false .ja .ja .ja = .nein ∧ abstimmungVerfuegbar true .ja .nein .ja = .nein ∧
    fremdeAnlageAenderbar .ja .nein = .nein ∧ hinweisPflicht true true = true ∧ hinweisPflicht true false = false ∧
    einsparungNichtAusgeschlossen .ja .nein = .nein ∧
    vorlageAufgetragenNichtAusgeschlossen .ja true = .ja ∧ vorlageAufgetragenNichtAusgeschlossen .ja false = .nein := by decide

/-- Muster eines Entwurfs. -/
def musterEntwurf : Rahmenplanentwurf :=
  { fachkundig := .ja, unterlagen := true, wasserhaushalt := true, wasserversorgung := true, abwasser := true, hochwasserschutz := true, wasserkraft := true,
    fischerei := true, vorteileErlaeutert := true }

/-- Jeder Inhalt des § 53 Abs 1 Satz 2 fehlt einzeln. -/
theorem wrg_entwurf53_faelle :
    entwurfVollstaendig musterEntwurf = .ja ∧ entwurfVollstaendig { musterEntwurf with fachkundig := .nein } = .nein ∧
    entwurfVollstaendig { musterEntwurf with unterlagen := false } = .nein ∧ entwurfVollstaendig { musterEntwurf with wasserhaushalt := false } = .nein ∧
    entwurfVollstaendig { musterEntwurf with wasserversorgung := false } = .nein ∧ entwurfVollstaendig { musterEntwurf with abwasser := false } = .nein ∧
    entwurfVollstaendig { musterEntwurf with hochwasserschutz := false } = .nein ∧ entwurfVollstaendig { musterEntwurf with wasserkraft := false } = .nein ∧
    entwurfVollstaendig { musterEntwurf with fischerei := false } = .nein ∧ entwurfVollstaendig { musterEntwurf with vorteileErlaeutert := false } = .nein := by decide

/-- Aufträge zur Abstockung; die Dreimonatsfrist wird ab dem Ende 1. Jänner 2000 gerechnet; ein einziger Anteil trägt alles, ohne Anteile wird nichts berechnet. -/
theorem wrg_instandhaltung_randfaelle :
    auftragNichtAusgeschlossen .ja .abstockung = .ja ∧ anspruchGewahrt ⟨2000, 1, 1⟩ (some ⟨2000, 1, 2⟩) ⟨2000, 1, 2⟩ = .ja ∧
    anspruchGewahrt ⟨1999, 12, 31⟩ (some ⟨2000, 1, 2⟩) ⟨2000, 1, 2⟩ = .offen ∧ kostenanteil 90000 1 1 none .nein = some 90000 ∧
    ausfallsanteil 30000 1 1 = some 30000 ∧ ausfallsanteil 30000 0 0 = none := by decide +kernel

end AustrianLawLean.WRG.Instandhaltung47

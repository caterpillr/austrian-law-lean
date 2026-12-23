import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.ZPO.Prozessfaehigkeit
import AustrianLawLean.AussStrG.Geltung
import AustrianLawLean.AussStrG.Fristen
import AustrianLawLean.AussStrG.Abaenderungsantrag
/-!
# Verfahren nach dem Haager Kindesentführungsübereinkommen (§§ 111a bis 111f AußStrG)

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, AußStrG (Gesetzesnummer `20003047`): § 111a (`NOR40194081`), § 111b (`NOR40194082`), § 111c (`NOR40214647`), § 111d (`NOR40194084`), § 111e (`NOR40194085`), § 111f (`NOR40194086`). Ab wann sie gilt: 1. September 2017 (§ 207n), § 111c Abs 2 im heutigen Wortlaut ab 1. Jänner 2020.

Zitate:
* **§ 111a AußStrG:**
  * § 111a Abs 1 Satz 1: „Ein Antrag auf Rückführung eines Kindes oder auf Ausübung des Rechts auf Kontakt mit dem Kind, der vom Bundesministerium für Justiz als Zentrale Behörde im Sinn des Art. 6 des Übereinkommens vom 25. Oktober 1980, BGBl. Nr. 512/1988, über die zivilrechtlichen Aspekte internationaler Kindesentführung (im Folgenden: HKÜ) an eine ausländische Zentrale Behörde übermittelt werden soll, ist vom Antragsteller beim Pflegschaftsgericht schriftlich anzubringen oder zu Protokoll zu geben.“
  * § 111a Abs 1 Satz 2: „§ 434 Abs. 2 ZPO ist sinngemäß anzuwenden.“
  * § 111a Abs 2 Satz 1: „Sind der Antrag und die beizufügenden sonstigen Schriftstücke im Hinblick auf Art. 24 Abs. 1 HKÜ zu übersetzen, so sind bei Vorliegen eines Antrags auf Bewilligung der Verfahrenshilfe hinsichtlich der Gebühren der Dolmetscher die §§ 63 ff ZPO anzuwenden.“
  * § 111a Abs 2 Satz 2: „Nach der Bewilligung der Verfahrenshilfe hat das Gericht die Herstellung der erforderlichen Übersetzungen zu veranlassen.“
  * § 111a Abs 3 Satz 1: „Ein Verlangen der antragstellenden Partei auf Beistellung einer psychosozialen Prozessbegleitung in Österreich während des Verfahrens über den Antrag auf Rückführung eines Kindes ist an die in Frage kommende Einrichtung weiterzuleiten.“
  * § 111a Abs 3 Satz 2: „§ 73b ZPO ist sinngemäß anzuwenden, wobei die Bereitstellung psychosozialer Prozessbegleitung während dieses Verfahrens kein vorangegangenes Strafverfahren voraussetzt.“
* **§ 111b AußStrG:**
  * § 111b Abs 1 Satz 1: „Das Gericht hat den Antrag vordringlich zu behandeln.“
  * § 111b Abs 1 Satz 2: „Es hat zu prüfen, ob der Antrag und die Beilagen den Erfordernissen des Art. 8 HKÜ entsprechen, ob die nach Art. 24 Abs. 1 HKÜ erforderlichen Übersetzungen sowie die im Art. 28 HKÜ genannte Vollmacht für die ausländische Zentrale Behörde angeschlossen sind, und sodann den Antrag und die Beilagen unverzüglich dem Bundesministerium für Justiz vorzulegen.“
  * § 111b Abs 2: „Ist eine im Art. 8 Abs. 2 lit. f HKÜ genannte Bescheinigung erforderlich, so ist sie vom Bundesministerium für Justiz in Form eines Gesetzeszeugnisses auszustellen.“
  * § 111b Abs 3: „Sind die Voraussetzungen des Art. 3 HKÜ offensichtlich nicht gegeben, so hat das Gericht den Antrag, sofern er nicht verbessert werden kann, ohne weiteres Verfahren zurückzuweisen.“
* **§ 111c AußStrG:**
  * § 111c Abs 1: „Aus dem Ausland einlangende Anträge auf Rückführung eines Kindes sind vordringlich zu behandeln.“
  * § 111c Abs 2 Satz 1: „Wenn der Aufenthalt eines Kindes unter 16 Jahren unbekannt ist, aber Anhaltspunkte dafür vorliegen, dass es sich in Österreich aufhält, hat das Bundesministerium für Justiz als Zentrale Behörde anlässlich eines Rückführungsantrags alle erforderlichen Maßnahmen zur Aufenthaltsermittlung zu treffen.“
  * § 111c Abs 2 Satz 2: „Es ist zu diesem Zweck befugt, die Sicherheitsbehörden um die Mitwirkung an der Ermittlung des Aufenthaltes zu ersuchen und eine Abfrage beim zentralen Melderegister sowie beim Dachverband der Sozialversicherungsträger zu tätigen.“
  * § 111c Abs 3: „Sofern nicht die Voraussetzungen nach Art. 9 HKÜ vorliegen, hat das Bundesministerium für Justiz einen aus dem Ausland einlangenden Antrag samt Beilagen auf Kosten des Bundes übersetzen zu lassen (Art. 24 Abs. 1 HKÜ) und sodann an das zuständige Bezirksgerichts zu übersenden.“
  * § 111c Abs 4 Satz 1: „Der zur Durchführung des Verfahrens zuständige Richter hat zugunsten des Antragstellers ohne Rücksicht darauf, ob die im § 63 Abs. 1 ZPO vorgesehenen Voraussetzungen vorliegen, die Verfahrenshilfe, bei bisher Unvertretenen einschließlich der Beigebung eines Rechtsanwalts, zu bewilligen (§ 64 Abs. 1 ZPO).“
  * § 111c Abs 4 Satz 2: „Entbehrt die gegnerische Partei einer Vertretung, so ist ihr auf Antrag die Verfahrenshilfe durch Beigebung eines Rechtsanwalts ohne vorherige Prüfung der vermögensrechtlichen Voraussetzungen zu bewilligen.“
  * § 111c Abs 4 Satz 3: „Nach Abschluss des Verfahrens sind die Voraussetzungen für die Verfahrenshilfe zu prüfen und über eine allfällige Nachzahlung endgültig zu entscheiden.“
  * § 111c Abs 5 Satz 1: „Das Gericht hat bei Bemühungen um eine gütliche Einigung im Interesse des Kindeswohls (§ 13), bei der tunlichst beide Elternteile bei Gericht erscheinen sollen, die besondere Dringlichkeit des Verfahrens zu beachten.“
  * § 111c Abs 5 Satz 2: „Über den Antrag ist unverzüglich zu entscheiden, sofern eine gerichtliche Entscheidung nicht durch die freiwillige sofortige Rückführung des Kindes oder durch die Zurückziehung des Antrags entbehrlich wird.“
  * § 111c Abs 5 Satz 3: „Die Anordnung der Rückführung ist mit der Anordnung ihrer zwangsweisen Durchsetzung, unter Setzung einer Erfüllungsfrist, zu verbinden, sofern die zwangsweise Durchsetzung nicht noch von fehlenden Nachweisen bestimmter Voraussetzungen abhängt.“
  * § 111c Abs 5 Satz 4: „Dieser Entscheidung kommt vorläufige Verbindlichkeit und Vollstreckbarkeit zu, sofern das Gericht diese nicht insbesondere ausschließt, weil sonst das Kindeswohl nach den konkreten Umständen des Einzelfalls gefährdet wäre.“
  * § 111c Abs 5 Satz 5: „Im Übrigen gilt § 44 sinngemäß.“
  * § 111c Abs 6: „Zur Sicherung der Zwecke des HKÜ hat das Gericht erster Instanz in jeder Lage des Rückführungsverfahrens Maßnahmen zu setzen, um das Recht zum persönlichen Kontakt des zurückgelassenen Elternteils mit dem Kind bis zur endgültigen Entscheidung über die Rückführung des Kindes und deren Durchsetzung zu gewährleisten, soweit dem das Kindeswohl nicht entgegensteht.“
  * § 111c Abs 7: „Das Gericht kann bei der Durchführung einer Rückführung des Kindes oder eines Beschlusses zur Regelung des Rechts auf Kontakt den Kinder- und Jugendhilfeträger um Mitwirkung im Interesse des Kindes ersuchen.“
  * § 111c Abs 8 Satz 1: „Das Gericht hat dem Bundesministerium für Justiz unmittelbar über alle wichtigen Maßnahmen und über das Ergebnis des Verfahrens zu berichten.“
  * § 111c Abs 8 Satz 2: „Hat das Gericht innerhalb von sechs Wochen nach Einlangen des Antrages bei ihm keine Entscheidung getroffen, so hat es dem Bundesministerium für Justiz unverzüglich über die Gründe für die Verzögerung zu berichten.“
  * § 111c Abs 8 Satz 3: „Das Bundesministerium für Justiz kann auch den zur Vertretung des Antragstellers bestellten Rechtsanwalt (Abs. 4) um Bekanntgabe des Verfahrensstandes ersuchen.“
* **§ 111d AußStrG:**
  * § 111d Abs 1 Satz 1: „Im Übrigen sind die Bestimmungen des 7. Abschnitts sinngemäß auch auf Verfahren nach dem HKÜ anzuwenden.“
  * § 111d Abs 1 Satz 2: „Es ist tunlichst ein Kinderbeistand (§ 104a) zu bestellen.“
  * § 111d Abs 2 Satz 1: „Wurde ein selbständiger Beschluss zur Anordnung der zwangsweisen Durchsetzung gefasst, so kommt diesem jedenfalls vorläufige Verbindlichkeit und Vollstreckbarkeit zu.“
  * § 111d Abs 2 Satz 2: „Im Übrigen gilt § 44 sinngemäß, wobei die Aberkennung der vorläufigen Verbindlichkeit und Vollstreckbarkeit anzuordnen ist, wenn sonst das Kindeswohl nach den konkreten Umständen des Einzelfalls gefährdet wäre.“
  * § 111d Abs 2 Satz 3: „Einwendungen gegen die Vollstreckung des Beschlusses sind nur noch zu berücksichtigen, soweit die nun eingewendeten Umstände im Verfahren zur Anordnung der Rückführung noch nicht geprüft wurden oder soweit nachträglich Umstände eingetreten sind, die das Wohl des Kindes gefährden.“
* **§ 111e AußStrG:**
  * § 111e Satz 1: „Wird dem Antragsgegner während des im Inland anhängigen Rückführungsverfahrens von der zuständigen Behörde im ersuchenden Staat das Recht zur Bestimmung des Aufenthalts für das widerrechtlich verbrachte oder zurückgehaltene Kind zwar rechtswirksam, jedoch bloß vorläufig oder nicht rechtskräftig zugewiesen, so ist das Rückführungsverfahren gemäß § 25 Abs. 2 Z 1 zu unterbrechen.“
  * § 111e Satz 2: „Wird dem Antragsgegner das Aufenthaltsbestimmungsrecht endgültig und rechtskräftig zugewiesen, ist das Rückführungsverfahren einzustellen.“
* **§ 111f AußStrG:**
  * § 111f: „Die aufgrund dieses Abschnittes vorzunehmenden Datenverarbeitungen erfüllten die Voraussetzungen des Art. 35 Abs. 10 der Verordnung (EU) 2016/679 zum Schutz natürlicher Personen bei der Verarbeitung personenbezogener Daten, zum freien Datenverkehr und zur Aufhebung der Richtlinie 95/46/EG (Datenschutz-Grundverordnung), ABl. Nr. L 119 vom 4.5.2016 S. 1, für einen Entfall der Datenschutz-Folgenabschätzung.“



Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 23. Dezember 2026, Justiz-Rechtssätze je Bestimmung (alle Treffer, höchstens 50 je Abfrage; § 111a 1, § 111d 2, § 111e 2, §§ 111b, 111c und 111f 0). VfGH zu §§ 101 bis 116 (Normabfrage und Textsuche) nur KI 3/2024 (Akteneinsicht der Kinder- und Jugendhilfe, keine Aufhebung), G 217/2026 (7. Oktober 2026: Individualantrag auf Aufhebung des § 107a Abs 1 letzter Satz als unzulässig zurückgewiesen, Text unverändert) und KI 18/2019 (§ 107a gilt nicht zwischen Träger und Pflegeeltern). VwGH nicht abgefragt.

* § 111d, OGH **RS0132017** (`ECLI:AT:OGH0002:2018:RS0132017`, 6Ob63/18k; 6Ob13/23i; 2023-02-02): »Wird ein selbständiger Beschluss zur Anordnung der zwangsweisen Durchsetzung der Rückführung gefasst, so ist auch bei bereits erfolgtem Vollzug der Rückführung die Beschwer des Entführers nicht weggefallen, weil dieser ein Recht auf Überprüfung der Rechtmäßigkeit des Vollzugs der Rückführungsanordnung im Instanzenzug hat.« Einordnung: nicht modelliert: Beschwer nach Vollzug der Rückführung.
* § 111e, OGH **RS0132249** (`ECLI:AT:OGH0002:2018:RS0132249`, 6Ob143/18z; 6Ob135/19z; 6Ob135/19z; 2019-09-24): »Ob eine Entscheidung einer ausländischen Behörde iSd § 111e AußStrG „rechtskräftig“ ist, ist nach den Maßstäben des österreichischen Verfahrensrechts zu beurteilen. Danach ist eine Entscheidung (formell) rechtskräftig, wenn sie in der Rechtssache, in der sie ergangen ist, unanfechtbar ist. „Rechtswirksam“ iSd § 111e AußStrG ist eine Entscheidung dagegen bereits dann, wenn ihr nach dem ausländischen Recht die Beschlusswirkungen iSd § 43 Abs 1 AußStrG (Vollstreckbarkeit, Verbindlichkeit der Feststellung oder Rechtsgestaltung) zukommen oder mit anderen Worten wenn ein Rechtsmittel gegen die Entscheidung keine aufschiebende Wirkung hat.« Einordnung: berücksichtigt: ‚rechtskräftig‘ nach österreichischem Maßstab, ‚rechtswirksam‘ nach den Wirkungen des § 43 Abs 1.
* § 111e, OGH **RS0132248** (`ECLI:AT:OGH0002:2018:RS0132248`, 6Ob143/18z; 2018-09-26): »Eine Entscheidung, mit der eine Bestimmung des „langfristigen, ausländischen Aufent­haltsorts des Kindes“ erfolgt, ist der Zuweisung des Aufenthaltsbestimmungsrechts an den Entführer insoweit gleich zu halten, als damit der Aufenthalt des Kindes an diesem Ort rechtmäßig und damit eine Verletzung des Sorgerechts des anderen Elternteils iSd Art 3 HKÜ nicht mehr möglich ist.« Einordnung: berücksichtigt: die Bestimmung eines langfristigen ausländischen Aufenthaltsorts steht gleich.

Die übrigen Treffer betreffen andere Fragen oder das AußStrG 1854 (Verlassenschaft, Schätzung, Besuchsrecht vor 2005) und sind nach Gegenstand gelesen, nicht einschlägig: RS0007272, RS0132885.

## Spannungen

* § 111c Abs 5 Satz 4 lässt das Gericht die vorläufige Wirkung der Rückführungsanordnung ausschließen; § 111d Abs 2 Satz 1 gibt dem selbständigen Durchsetzungsbeschluss sie ‚jedenfalls‘, die Aberkennung ist nach Satz 2 nur bei Gefährdung anzuordnen. Verschiedene Beschlüsse, kein Widerspruch.

## Befunde

* **Sechs Wochen sind eine Berichts-, keine Entscheidungsfrist** (`ausstr_hkue_entscheidung`).
* **Vorläufige Zuweisung unterbricht, endgültige stellt ein** (`ausstr_hkue_durchsetzung_und_zuweisung`).

## Annahmen

* Die Voraussetzungen des HKÜ (Art 3, 8, 9, 24, 28) sind Eingaben; sie werden nicht nachgebildet.
* Die sechs Wochen nach § 23 AußStrG (Verschiebung auf den nächsten Werktag).

## Nicht modelliert

* **Das HKÜ selbst** und die Brüssel IIb-Verordnung.
* **§ 111b Abs 1 Satz 1, § 111c Abs 1:** vordringliche Behandlung (@nicht-modelliert 20003047/p111b/abs1/satz1: Ordnungsvorschrift) (@nicht-modelliert 20003047/p111c/abs1: Ordnungsvorschrift).
* **§ 111b Abs 2:** Gesetzeszeugnis (@nicht-modelliert 20003047/p111b/abs2: Ausstellung durch das Ministerium, keine prüfbare Voraussetzung).
* **§ 111c Abs 5 Satz 1:** gütliche Einigung (@nicht-modelliert 20003047/p111c/abs5/satz1: Programmsatz; im Modell nur mit dem Verweis am Vorläufigkeitssatz).
* **§ 111c Abs 8 Satz 3:** Nachfrage beim Rechtsanwalt (@nicht-modelliert 20003047/p111c/abs8/satz3: Befugnis ohne Voraussetzung).
* **§ 111f:** Datenschutz-Folgenabschätzung (@nicht-modelliert 20003047/p111f/t1: Ausnahme vom Datenschutzrecht).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 111a bis 111f AußStrG, OGH RS0132249, RS0132248 (HKÜ: Anträge, Verfahren, Durchsetzung, Zuständigkeitswechsel) | `ausstr_hkue_entscheidung`, `ausstr_hkue_durchsetzung_und_zuweisung`, `ausstr_hkue_antrag`

namespace AustrianLawLean.AussStrG.Kindesrueckfuehrung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.Grundlagen.Datum (vollendetAmAnfang)
open AustrianLawLean.AVG.Fristen (Tag)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender kalender2026)
open AustrianLawLean.AussStrG.Geltung (nurAb fassungAb111a fassungAb111c2)
open AustrianLawLean.AussStrG.Fristen (wochenfrist23)
open AustrianLawLean.AussStrG.Abaenderungsantrag (abaenderungAusgeschlossen)

/-- Was beim Pflegschaftsgericht über das Bundesministerium an eine ausländische Zentrale Behörde gehen soll. -/
inductive Antragsart111a where
  /-- Rückführung eines Kindes. -/
  | rueckfuehrung
  /-- Ausübung des Kontaktrechts. -/
  | kontakt
  /-- Anderes. -/
  | anderes
  deriving DecidableEq, Repr

/-- Wie und wo der Antrag angebracht wird. -/
inductive Einbringung111a where
  /-- Schriftlich beim Pflegschaftsgericht. -/
  | schriftlichPflegschaftsgericht
  /-- Zu Protokoll beim Pflegschaftsgericht. -/
  | protokollPflegschaftsgericht
  /-- Auf anderem Weg. -/
  | anders
  deriving DecidableEq, Repr

/-- **§ 111a Abs 1 Satz 1:** Entspricht die Einbringung eines ausgehenden Antrags der Form? Rückführungs- und Kontaktanträge sind beim Pflegschaftsgericht schriftlich oder zu Protokoll anzubringen; für andere Anträge sagt Satz 1 nichts. § 434 Abs 2 ZPO gilt sinngemäß (Satz 2).
    * @key 20003047/p111a/abs1/satz1
    * @key 20003047/p111a/abs1/satz2 -/
def einbringungAusgehend111a (tag : Datum) (art : Antragsart111a) (e : Einbringung111a) : Option Ausgang :=
  nurAb fassungAb111a tag
    (match art with
     | .anderes => .nichtGeregelt
     | _ => match e with | .anders => .ausgeschlossen | _ => .besteht)

/-- **§ 111a Abs 2:** Hat das Gericht die Übersetzungen zu veranlassen? Wenn nach Art 24 Abs 1 HKÜ zu übersetzen ist und die Verfahrenshilfe bewilligt wurde (Gebühren der Dolmetscher nach §§ 63 ff ZPO).
    * @key 20003047/p111a/abs2/satz1
    * @key 20003047/p111a/abs2/satz2 -/
def uebersetzungVeranlassen111a (tag : Datum) (uebersetzungNachArt24Noetig verfahrenshilfeBewilligt : Bool) : Option Ausgang :=
  nurAb fassungAb111a tag (if uebersetzungNachArt24Noetig && verfahrenshilfeBewilligt then .besteht else .nichtGeregelt)

/-- **§ 111a Abs 3:** Ist das Verlangen nach psychosozialer Prozessbegleitung weiterzuleiten? Ja im Verfahren über einen Rückführungsantrag; kein vorangegangenes Strafverfahren ist nötig (§ 73b ZPO sinngemäß).
    * @key 20003047/p111a/abs3/satz1
    * @key 20003047/p111a/abs3/satz2 -/
def prozessbegleitungWeiterleiten111a (tag : Datum) (antragstellendeParteiVerlangt verfahrenUeberRueckfuehrung : Bool) : Option Ausgang :=
  nurAb fassungAb111a tag (if antragstellendeParteiVerlangt && verfahrenUeberRueckfuehrung then .besteht else .nichtGeregelt)

/-- Die Beilagen eines ausgehenden Antrags nach § 111b Abs 1. -/
structure Beilagen111b where
  /-- Der Antrag entspricht Art 8 HKÜ. -/
  art8Erfuellt : Bool
  /-- Die nötigen Übersetzungen (Art 24 Abs 1) sind da. -/
  uebersetzungen : Bool
  /-- Die Vollmacht nach Art 28 HKÜ ist angeschlossen. -/
  vollmacht : Bool

/-- **§ 111b Abs 1 Satz 2:** Legt das Gericht den geprüften Antrag dem Bundesministerium unverzüglich vor? Ja, wenn Erfordernisse, Übersetzungen und Vollmacht erfüllt sind; fehlt etwas, sagt der Satz nicht, was geschieht (er verlangt die Prüfung).
    * @key 20003047/p111b/abs1/satz2 -/
def vorlageAnMinisterium111b (tag : Datum) (b : Beilagen111b) : Option Ausgang :=
  nurAb fassungAb111a tag (if b.art8Erfuellt && b.uebersetzungen && b.vollmacht then .besteht else .nichtGeregelt)

/-- **§ 111b Abs 3:** Ist der Antrag ohne weiteres Verfahren zurückzuweisen? Wenn die Voraussetzungen des Art 3 HKÜ offensichtlich nicht gegeben sind und er nicht verbessert werden kann.
    * @key 20003047/p111b/abs3 -/
def zurueckweisung111b (tag : Datum) (art3OffensichtlichNichtGegeben verbesserbar : Wertung) : Option Ausgang :=
  nurAb fassungAb111a tag (Ausgang.ausWertung (Wertung.und art3OffensichtlichNichtGegeben (Wertung.nicht verbesserbar)))

/-- **§ 111c Abs 2 Satz 1:** Hat das Bundesministerium den Aufenthalt des Kindes zu ermitteln? Wenn das Kind unter 16 ist, sein Aufenthalt unbekannt ist, Anhaltspunkte für Österreich vorliegen und ein Rückführungsantrag da ist. Die Befugnisse nach Satz 2 (Sicherheitsbehörden, Melderegister, Dachverband) stehen im heutigen Wortlaut erst ab 2020.
    * @key 20003047/p111c/abs2/satz1
    * @key 20003047/p111c/abs2/satz2 -/
def aufenthaltsermittlung111c (tag geburtstag : Datum) (aufenthaltUnbekannt anhaltspunkteOesterreich rueckfuehrungsantrag : Bool) : Option Ausgang :=
  nurAb fassungAb111c2 tag
    (if aufenthaltUnbekannt && anhaltspunkteOesterreich && rueckfuehrungsantrag && !vollendetAmAnfang geburtstag tag 16
     then .besteht else .nichtGeregelt)

/-- **§ 111c Abs 3:** Muss das Bundesministerium einen eingehenden Antrag auf Kosten des Bundes übersetzen lassen? Ja, wenn die Voraussetzungen des Art 9 HKÜ nicht vorliegen.
    * @key 20003047/p111c/abs3 -/
def uebersetzungAufBundeskosten111c (tag : Datum) (voraussetzungenArt9 : Wertung) : Option Ausgang :=
  nurAb fassungAb111a tag (Ausgang.ausWertung (Wertung.nicht voraussetzungenArt9))

/-- Wer im Rückführungsverfahren Verfahrenshilfe möchte. -/
inductive Partei111c where
  /-- Der Antragsteller. -/
  | antragsteller (bishherUnvertreten : Bool)
  /-- Die gegnerische Partei. -/
  | gegner (vertreten antrag : Bool)
  deriving DecidableEq, Repr

/-- **§ 111c Abs 4 Satz 1 und 2:** Ist die Verfahrenshilfe durch Beigebung eines Rechtsanwalts ohne Prüfung der vermögensrechtlichen Voraussetzungen zu bewilligen? Dem Antragsteller (bei bisher Unvertretenen samt Rechtsanwalt) jedenfalls; der unvertretenen gegnerischen Partei auf Antrag.
    * @key 20003047/p111c/abs4/satz1
    * @key 20003047/p111c/abs4/satz2 -/
def rechtsanwaltOhnePruefung111c (tag : Datum) (p : Partei111c) : Option Ausgang :=
  nurAb fassungAb111a tag
    (match p with
     | .antragsteller unvertreten => if unvertreten then .besteht else .nichtGeregelt
     | .gegner vertreten antrag => if !vertreten && antrag then .besteht else .nichtGeregelt)

/-- **§ 111c Abs 4 Satz 3:** Nach Abschluss des Verfahrens sind die Voraussetzungen zu prüfen und über eine Nachzahlung zu entscheiden.
    * @key 20003047/p111c/abs4/satz3 -/
def nachpruefung111c (tag : Datum) (verfahrenAbgeschlossen : Bool) : Option Ausgang :=
  nurAb fassungAb111a tag (if verfahrenAbgeschlossen then .besteht else .nichtGeregelt)

/-- **§ 111c Abs 5 Satz 2:** Ist eine gerichtliche Entscheidung nötig? Über den Antrag ist unverzüglich zu entscheiden, außer die freiwillige sofortige Rückführung oder die Zurückziehung macht sie entbehrlich.
    * @key 20003047/p111c/abs5/satz2 -/
def unverzueglichZuEntscheiden111c (tag : Datum) (freiwilligSofortZurueck antragZurueckgezogen : Bool) : Option Ausgang :=
  nurAb fassungAb111a tag (if freiwilligSofortZurueck || antragZurueckgezogen then .ausgeschlossen else .besteht)

/-- **§ 111c Abs 5 Satz 3:** Ist die Rückführungsanordnung sogleich mit der Anordnung der zwangsweisen Durchsetzung (mit Erfüllungsfrist) zu verbinden? Ja, sofern die Durchsetzung nicht von noch fehlenden Nachweisen abhängt.
    * @key 20003047/p111c/abs5/satz3 -/
def mitDurchsetzungVerbinden111c (tag : Datum) (nachweiseFehlenNoch : Bool) : Option Ausgang :=
  nurAb fassungAb111a tag (if nachweiseFehlenNoch then .nichtGeregelt else .besteht)

/-- **§ 111c Abs 5 Satz 4 und 5:** Hat die Rückführungsanordnung vorläufige Verbindlichkeit und Vollstreckbarkeit? Ja, sofern das Gericht sie nicht ausschließt (insbesondere bei Gefährdung des Kindeswohls im Einzelfall; im Übrigen § 44 sinngemäß).
    * @key 20003047/p111c/abs5/satz1
    * @key 20003047/p111c/abs5/satz4
    * @key 20003047/p111c/abs5/satz5 -/
def vorlaeufigeWirkung111c (tag : Datum) (gerichtSchliesstAus : Bool) : Option Ausgang :=
  nurAb fassungAb111a tag (if gerichtSchliesstAus then .ausgeschlossen else .besteht)

/-- **§ 111c Abs 6:** Muss das Erstgericht in jeder Lage Kontakte zum zurückgelassenen Elternteil sichern? Ja, soweit das Kindeswohl nicht entgegensteht (teilweise Entgegenstehen ist nicht gesondert erfasst).
    * @key 20003047/p111c/abs6 -/
def kontaktSicherung111c (tag : Datum) (kindeswohlStehtEntgegen : Wertung) : Option Ausgang :=
  nurAb fassungAb111a tag (Ausgang.ausWertung (Wertung.nicht kindeswohlStehtEntgegen))

/-- **§ 111c Abs 7:** Kann das Gericht den Kinder- und Jugendhilfeträger um Mitwirkung ersuchen? Bei der Durchführung einer Rückführung oder eines Kontaktbeschlusses.
    * @key 20003047/p111c/abs7 -/
def kjhtMitwirkungErsuchen111c (tag : Datum) (durchfuehrungRueckfuehrungOderKontaktbeschluss : Bool) : Option Ausgang :=
  nurAb fassungAb111a tag (if durchfuehrungRueckfuehrungOderKontaktbeschluss then .besteht else .nichtGeregelt)

/-- **§ 111c Abs 8 Satz 2:** Letzter Tag der sechs Wochen ab Einlangen beim Gericht. Die Frist ist eine Berichtsfrist des Gerichts, keine Entscheidungsfrist.
    * @key 20003047/p111c/abs8/satz2 -/
def berichtsfristEnde111c (k : Fristkalender) (einlangenBeimGericht : Datum) : Tag := wochenfrist23 k einlangenBeimGericht.toTag 6

/-- **§ 111c Abs 8 Satz 1 und 2:** Muss das Gericht die Gründe der Verzögerung berichten? Ja, wenn die sechs Wochen ohne Entscheidung abgelaufen sind.
    * @key 20003047/p111c/abs8/satz1
    * @key 20003047/p111c/abs8/satz2 -/
def verzoegerungsberichtFaellig111c (k : Fristkalender) (tag einlangenBeimGericht : Datum) (entschieden : Bool) : Option Ausgang :=
  nurAb fassungAb111a tag
    (if !entschieden && berichtsfristEnde111c k einlangenBeimGericht < tag.toTag then .besteht else .nichtGeregelt)

/-- **§ 111d Abs 1:** Gelten die Bestimmungen des 7. Abschnitts sinngemäß? Im HKÜ-Verfahren; insbesondere findet kein Abänderungsverfahren statt (§ 107 Abs 1 Z 4, RS0132885) und kein Kostenersatz (RS0125369). Ein Kinderbeistand (§ 104a) ist tunlichst zu bestellen.
    * @key 20003047/p111d/abs1/satz1
    * @key 20003047/p111d/abs1/satz2 -/
def abaenderungUndKostenHkue111d (tag : Datum) : Option Ausgang :=
  nurAb fassungAb111a tag (if abaenderungAusgeschlossen .kindesrueckfuehrung then .ausgeschlossen else .nichtGeregelt)

/-- **§ 111d Abs 2 Satz 1 und 2:** Hat ein selbständiger Beschluss zur Anordnung der zwangsweisen Durchsetzung vorläufige Verbindlichkeit und Vollstreckbarkeit? Jedenfalls, anders als nach § 111c Abs 5 Satz 4 kann das Gericht sie nicht frei ausschließen; die Aberkennung ist anzuordnen, wenn sonst das Kindeswohl gefährdet wäre.
    * @key 20003047/p111d/abs2/satz1
    * @key 20003047/p111d/abs2/satz2 -/
def vorlaeufigeWirkungDurchsetzung111d (tag : Datum) (kindeswohlSonstGefaehrdet : Wertung) : Option Ausgang :=
  nurAb fassungAb111a tag
    (match kindeswohlSonstGefaehrdet with | .ja => .ausgeschlossen | .nein => .besteht | .offen => .offen)

/-- **§ 111d Abs 2 Satz 3:** Sind Einwendungen gegen die Vollstreckung zu berücksichtigen? Nur soweit die Umstände im Anordnungsverfahren noch nicht geprüft wurden oder nachträglich eingetreten sind und das Kindeswohl gefährden. Siehe auch RS0007272 (zum alten Recht).
    * @key 20003047/p111d/abs2/satz3 -/
def einwendungBeachtlich111d (tag : Datum) (imAnordnungsverfahrenGeprueft nachtraeglichEingetreten : Bool) (gefaehrdetKindeswohl : Wertung) : Option Ausgang :=
  nurAb fassungAb111a tag
    (if !imAnordnungsverfahrenGeprueft then .besteht
     else if nachtraeglichEingetreten then
       (match gefaehrdetKindeswohl with | .ja => .besteht | .nein => .ausgeschlossen | .offen => .offen)
     else .ausgeschlossen)

/-- Wie das Aufenthaltsbestimmungsrecht dem Antragsgegner im ersuchenden Staat zugewiesen wurde. -/
inductive Zuweisung111e where
  /-- Rechtswirksam, aber bloß vorläufig oder nicht rechtskräftig. -/
  | vorlaeufigRechtswirksam
  /-- Endgültig und rechtskräftig. -/
  | endgueltigRechtskraeftig
  /-- Nicht zugewiesen oder nicht rechtswirksam. -/
  | keine
  deriving DecidableEq, Repr

/-- Die Folge für das Rückführungsverfahren. -/
inductive Folge111e where
  /-- Unterbrechung nach § 25 Abs 2 Z 1. -/
  | unterbrechung
  /-- Einstellung. -/
  | einstellung
  /-- § 111e sagt nichts. -/
  | keine
  deriving DecidableEq, Repr

/-- **§ 111e:** Was folgt, wenn dem Antragsgegner während des inländischen Verfahrens im ersuchenden Staat das Aufenthaltsbestimmungsrecht zugewiesen wird? Vorläufig oder nicht rechtskräftig: Unterbrechung; endgültig und rechtskräftig: Einstellung (‚rechtskräftig‘ nach österreichischem Maßstab, RS0132249; auch die Bestimmung eines langfristigen Aufenthaltsorts im Ausland, RS0132248).
    * @key 20003047/p111e/t1/satz1
    * @key 20003047/p111e/t1/satz2 -/
def folgeAufenthaltszuweisung111e (tag : Datum) (verfahrenAnhaengig : Bool) (z : Zuweisung111e) : Option Folge111e :=
  nurAb fassungAb111a tag
    (if !verfahrenAnhaengig then .keine
     else match z with
       | .vorlaeufigRechtswirksam => .unterbrechung
       | .endgueltigRechtskraeftig => .einstellung
       | .keine => .keine)

/-- § 111a und § 111b: Form, Übersetzung, Prozessbegleitung, Vorlage, Zurückweisung; vor dem 1. September 2017 kein Ergebnis. -/
theorem ausstr_hkue_antrag :
    einbringungAusgehend111a ⟨2026, 1, 1⟩ .rueckfuehrung .protokollPflegschaftsgericht = some .besteht ∧ einbringungAusgehend111a ⟨2026, 1, 1⟩ .kontakt .anders = some .ausgeschlossen ∧
    einbringungAusgehend111a ⟨2026, 1, 1⟩ .anderes .anders = some .nichtGeregelt ∧ einbringungAusgehend111a ⟨2017, 8, 31⟩ .rueckfuehrung .anders = none ∧
    uebersetzungVeranlassen111a ⟨2026, 1, 1⟩ true true = some .besteht ∧ uebersetzungVeranlassen111a ⟨2026, 1, 1⟩ true false = some .nichtGeregelt ∧
    prozessbegleitungWeiterleiten111a ⟨2026, 1, 1⟩ true true = some .besteht ∧ prozessbegleitungWeiterleiten111a ⟨2026, 1, 1⟩ true false = some .nichtGeregelt ∧
    vorlageAnMinisterium111b ⟨2026, 1, 1⟩ ⟨true, true, true⟩ = some .besteht ∧ vorlageAnMinisterium111b ⟨2026, 1, 1⟩ ⟨true, true, false⟩ = some .nichtGeregelt ∧
    zurueckweisung111b ⟨2026, 1, 1⟩ .ja .nein = some .besteht ∧ zurueckweisung111b ⟨2026, 1, 1⟩ .ja .ja = some .nichtGeregelt ∧ zurueckweisung111b ⟨2026, 1, 1⟩ .ja .offen = some .offen := by decide

/-- § 111c Abs 2 bis 4: Ermittlung nur unter 16; Übersetzung außer bei Art 9; Rechtsanwalt für Antragsteller und auf Antrag für die Gegenseite. -/
theorem ausstr_hkue_eingehend :
    aufenthaltsermittlung111c ⟨2026, 3, 1⟩ ⟨2010, 3, 2⟩ true true true = some .besteht ∧ aufenthaltsermittlung111c ⟨2026, 3, 1⟩ ⟨2010, 3, 1⟩ true true true = some .nichtGeregelt ∧
    aufenthaltsermittlung111c ⟨2026, 3, 1⟩ ⟨2020, 3, 1⟩ false true true = some .nichtGeregelt ∧ aufenthaltsermittlung111c ⟨2019, 12, 31⟩ ⟨2010, 3, 2⟩ true true true = none ∧
    uebersetzungAufBundeskosten111c ⟨2026, 1, 1⟩ .nein = some .besteht ∧ uebersetzungAufBundeskosten111c ⟨2026, 1, 1⟩ .ja = some .nichtGeregelt ∧
    rechtsanwaltOhnePruefung111c ⟨2026, 1, 1⟩ (.antragsteller true) = some .besteht ∧ rechtsanwaltOhnePruefung111c ⟨2026, 1, 1⟩ (.antragsteller false) = some .nichtGeregelt ∧
    rechtsanwaltOhnePruefung111c ⟨2026, 1, 1⟩ (.gegner false true) = some .besteht ∧ rechtsanwaltOhnePruefung111c ⟨2026, 1, 1⟩ (.gegner false false) = some .nichtGeregelt ∧
    rechtsanwaltOhnePruefung111c ⟨2026, 1, 1⟩ (.gegner true true) = some .nichtGeregelt ∧ nachpruefung111c ⟨2026, 1, 1⟩ true = some .besteht ∧ nachpruefung111c ⟨2026, 1, 1⟩ false = some .nichtGeregelt := by decide

/-- § 111c Abs 5 bis 8: Entscheidungspflicht, Verbindung, vorläufige Wirkung, Kontaktsicherung, Bericht erst nach Ablauf der sechs Wochen (Ende am letzten Tag noch nicht). -/
theorem ausstr_hkue_entscheidung :
    unverzueglichZuEntscheiden111c ⟨2026, 1, 1⟩ false false = some .besteht ∧ unverzueglichZuEntscheiden111c ⟨2026, 1, 1⟩ true false = some .ausgeschlossen ∧
    unverzueglichZuEntscheiden111c ⟨2026, 1, 1⟩ false true = some .ausgeschlossen ∧ mitDurchsetzungVerbinden111c ⟨2026, 1, 1⟩ false = some .besteht ∧
    mitDurchsetzungVerbinden111c ⟨2026, 1, 1⟩ true = some .nichtGeregelt ∧ vorlaeufigeWirkung111c ⟨2026, 1, 1⟩ true = some .ausgeschlossen ∧
    vorlaeufigeWirkung111c ⟨2026, 1, 1⟩ false = some .besteht ∧ kontaktSicherung111c ⟨2026, 1, 1⟩ .nein = some .besteht ∧ kontaktSicherung111c ⟨2026, 1, 1⟩ .ja = some .nichtGeregelt ∧
    kjhtMitwirkungErsuchen111c ⟨2026, 1, 1⟩ true = some .besteht ∧ kjhtMitwirkungErsuchen111c ⟨2026, 1, 1⟩ false = some .nichtGeregelt ∧
    berichtsfristEnde111c kalender2026 ⟨2026, 3, 2⟩ = (⟨2026, 4, 13⟩ : Datum).toTag ∧
    verzoegerungsberichtFaellig111c kalender2026 ⟨2026, 4, 13⟩ ⟨2026, 3, 2⟩ false = some .nichtGeregelt ∧
    verzoegerungsberichtFaellig111c kalender2026 ⟨2026, 4, 14⟩ ⟨2026, 3, 2⟩ false = some .besteht ∧
    verzoegerungsberichtFaellig111c kalender2026 ⟨2026, 4, 14⟩ ⟨2026, 3, 2⟩ true = some .nichtGeregelt := by decide

/-- §§ 111d und 111e: kein Abänderungsverfahren, die Durchsetzung ist vorläufig verbindlich außer bei Gefährdung, Einwendungen nur neu; Unterbrechung oder Einstellung. -/
theorem ausstr_hkue_durchsetzung_und_zuweisung :
    abaenderungUndKostenHkue111d ⟨2026, 1, 1⟩ = some .ausgeschlossen ∧ vorlaeufigeWirkungDurchsetzung111d ⟨2026, 1, 1⟩ .nein = some .besteht ∧
    vorlaeufigeWirkungDurchsetzung111d ⟨2026, 1, 1⟩ .ja = some .ausgeschlossen ∧ vorlaeufigeWirkungDurchsetzung111d ⟨2026, 1, 1⟩ .offen = some .offen ∧
    einwendungBeachtlich111d ⟨2026, 1, 1⟩ false false .nein = some .besteht ∧ einwendungBeachtlich111d ⟨2026, 1, 1⟩ true false .ja = some .ausgeschlossen ∧
    einwendungBeachtlich111d ⟨2026, 1, 1⟩ true true .ja = some .besteht ∧ einwendungBeachtlich111d ⟨2026, 1, 1⟩ true true .nein = some .ausgeschlossen ∧
    folgeAufenthaltszuweisung111e ⟨2026, 1, 1⟩ true .vorlaeufigRechtswirksam = some .unterbrechung ∧ folgeAufenthaltszuweisung111e ⟨2026, 1, 1⟩ true .endgueltigRechtskraeftig = some .einstellung ∧
    folgeAufenthaltszuweisung111e ⟨2026, 1, 1⟩ true .keine = some .keine ∧ folgeAufenthaltszuweisung111e ⟨2026, 1, 1⟩ false .vorlaeufigRechtswirksam = some .keine := by decide

end AustrianLawLean.AussStrG.Kindesrueckfuehrung

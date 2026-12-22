import AustrianLawLean.EO.Ueberweisung303
import AustrianLawLean.EO.Vermoegensrecht326
import AustrianLawLean.EO.Verwahrung258
import AustrianLawLean.EO.Kosten74
import AustrianLawLean.EO.Vollstreckungsorgan24
import AustrianLawLean.EO.Saeumnis55a

/-!
# Anwartschaftsrecht, Schrankfach und Ansprüche auf Herausgabe von Sachen (§§ 336–338 EO)

Wann bei Pfändung des Anwartschaftsrechts des Vorbehaltskäufers das Pfandrecht an der Sache entsteht und welchen Rang es hat, wann die Sache zu verwerten und der gezahlte Restkaufpreis als Exekutionskosten zu bestimmen ist und wann ein Rücktritt des Vorbehaltsverkäufers in den 14 Tagen nach Erhalt des Leistungsverbots unwirksam ist (§ 336); wer an der Öffnung eines Schrankfachs mitwirkt, wann das Gericht die gewaltsame Öffnung anordnet und wer den Inhalt verwertet (§ 337); wem der Drittschuldner bei gepfändeten Ansprüchen auf Herausgabe oder Leistung von Sachen herausgibt, wann er nach § 307 hinterlegt und wann ein Verwahrer zu bestellen ist (§ 338).

Fassung: RIS, geltende Fassung vom 21. Dezember 2026, CC BY 4.0, EO (Gesetzesnummer `10001700`): § 336 (`NOR40233856`), § 337 (`NOR40233857`), § 338 (`NOR40233858`).

Zitierte Normen außerhalb der Fassung: EO § 24 (`NOR12038076`, in `Vollstreckungsorgan24`, über `Vollstreckungsorgan24.einschreiten24`), § 56 Abs 3 (`NOR40237076`, in `Saeumnis55a`, über `Saeumnis55a.fristEnde56` als Fristbaustein), § 74 Abs 1 Satz 1 (`NOR40234045`, in `Kosten74`, über `Kosten74.ersatz74`), § 259 Abs 3 Satz 1 (`NOR40237117`, in `Verwahrung258`, über `Verwahrung258.art259`), § 298 (`NOR40234160`, in `Pfaendung294`, nur im Vergleich genannt), § 307 Abs 1, 3 und 4 (`NOR40233829`, in `Ueberweisung303`, über `Ueberweisung303.befugnis307`, `Ueberweisung303.pflicht307` und `Ueberweisung303.entlassung307`), § 328 Abs 4 Satz 2 (`NOR40233848`, in `Vermoegensrecht326`, über `Vermoegensrecht326.rangfolge328` und `Vermoegensrecht326.vorrang328`); nur zitiert, ohne eigene Rechnung: EO § 327 Abs 2 (Leistungsverbot), § 329 Abs 1 (Befugnisse des Verwalters, in `Vermoegensrecht326`), § 125 Abs 1 ZPO über § 78 EO und § 902 Abs 1 ABGB (Tag des Erhalts zählt nicht mit), § 354 (Durchsetzung der Mitwirkung); § 126 Abs 2 ZPO über § 78 EO (Verschiebung des Fristendes, im offenen Rahmen von `Bewilligung7.rahmen7`).

Zitate:
* **§ 336 EO:**
  * § 336 Abs 1 Satz 1: „Bei Pfändung des Anwartschaftsrechts des Eigentumsvorbehaltskäufers entsteht das Pfandrecht an der vom Verpflichteten unter Eigentumsvorbehalt erworbenen Sache mit der Zahlung des Restkaufpreises.“
  * § 336 Abs 1 Satz 2: „Es hat den Rang des Pfandrechts am Anwartschaftsrecht.“
  * § 336 Abs 2 Satz 1: „Die Sache ist zu verwerten, nachdem der Verwalter den ihm vom betreibenden Gläubiger zur Verfügung gestellten Restkaufpreis gezahlt hat.“
  * § 336 Abs 2 Satz 2: „Das Gericht hat den gezahlten Restkaufpreis als weitere Exekutionskosten zu bestimmen.“
  * § 336 Abs 3: „Ein Rücktritt des Vorbehaltsverkäufers binnen 14 Tagen nach Erhalt des Leistungsverbots ist unwirksam, sofern dieser nicht zur Abwendung schwerer persönlicher oder wirtschaftlicher Nachteile des Vorbehaltsverkäufers unerlässlich ist.“
* **§ 337 EO:**
  * § 337 Abs 1 Satz 1: „Der Verpflichtete hat an der Öffnung eines Schrankfaches, dessen Rechte gepfändet worden sind, mitzuwirken.“
  * § 337 Abs 1 Satz 2: „Die Mitwirkung des Verpflichteten an der Öffnung des Schrankfaches kann auch auf Antrag des Verwalters vom Gericht nach § 354 durchgesetzt werden.“
  * § 337 Abs 2 Satz 1: „Der Verwalter hat die Rechte, die der Verpflichtete hätte, wenn der Schlüssel oder Urkunden verloren worden wären oder das Losungswort vergessen worden wäre.“
  * § 337 Abs 2 Satz 2: „Hat der Verwalter in Ausübung der Befugnisse nach § 329 Abs. 1 einen Exekutionstitel zur gewaltsamen Öffnung des Schrankfaches erwirkt, so hat das Gericht diese auf dessen Antrag unter Beiziehung eines Vollstreckungsorgans anzuordnen, ohne dass es einer weiteren Exekutionsbewilligung bedarf.“
  * § 337 Abs 2 Satz 3: „Der Öffnung steht nicht entgegen, dass auch Dritte Rechte am Schrankfach haben, aber trotz Aufforderung nicht an der Öffnung mitwirken.“
  * § 337 Abs 3: „Der Inhalt des Schrankfaches ist vom Verwalter pfandweise zu beschreiben und zu verwerten.“
* **§ 338 EO:**
  * § 338 Abs 1: „Bei Pfändung eines Anspruchs des Verpflichteten auf Herausgabe oder Leistung von beweglichen oder unbeweglichen Sachen hat der Drittschuldner nach Fälligkeit des Anspruches die Sache dem Verwalter herauszugeben.“
  * § 338 Abs 2 Satz 1: „§ 307 gilt auch bei Ansprüchen auf Herausgabe und Leistung beweglicher Sachen.“
  * § 338 Abs 2 Satz 2: „Wenn sich die zu leistende Sache zu gerichtlichem Erlag nicht eignet, hat das Gericht auf Antrag des Drittschuldners einen Verwahrer zu bestellen, an den der Drittschuldner die Sache herauszugeben hat.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 21. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 336 (2 Treffer, gelesen), § 337 (4 Treffer, gelesen), § 338 (0 Treffer). 0 Treffer heißt nur, dass unter dieser Abfrage nichts verzeichnet ist. Nicht abgefragt: VwGH und VfGH. Gerichte zweiter Instanz unter den Treffern: keine. Alle sechs Treffer betreffen die Fassung vor BGBl. I Nr. 86/2021, in der §§ 336 und 337 einen anderen Inhalt hatten. Rechtssätze im Wortlaut:
* § 336, OGH **RS0004401** (`ECLI:AT:OGH0002:1973:RS0004401`, 3Ob16/73; 3Ob17/73; 1973-02-20): »Die durch § 150 ABGB normierte Beschränkung hindert nicht die Exekutionsbewilligung, sondern kann lediglich im Verwertungsverfahren zu einer Schmälerung der den Gläubigern zukommenden Erträgnisse führen.« Einordnung: Zur früheren Fassung des § 336 (`NOR12021286`: Zwangsverwaltung des Fruchtgenusses mit Unterhalt aus den Erträgnissen); der heutige § 336 regelt das Anwartschaftsrecht des Vorbehaltskäufers, der Rechtssatz trifft ihn nicht.
* § 336, OGH **RS0004402** (`ECLI:AT:OGH0002:1955:RS0004402`, 3Ob670/55; 1955-11-30): »Das Wort "im voraus" im § 336 EO besagt lediglich, daß der Unterhaltsbeitrag auch im Falle der erwähnten Gesetzesstelle im voraus zu entrichten ist. Aus dieser Bestimmung kann aber keineswegs erschlossen werden, daß der Unterhaltsbeitrag erst vom Tage der Antragstellung des Zwangsverwalters beim Vormundschaftsgericht gebührt.« Einordnung: Zur früheren Fassung des § 336 (`NOR12021286`); ‚im voraus‘ steht im heutigen Text nicht, nicht einschlägig.
* § 337, OGH **RS0112272** (`ECLI:AT:OGH0002:1999:RS0112272`, 3Ob28/99k; 3Ob268/03y; 2004-01-28): »§ 331 Abs 2 EO ist in verfassungskonformer Auslegung zu ergänzen, daß jeweils auch der Vertragspartner des Verpflichteten, also vor allem der Bestand- oder Leasinggeber, zum Verwertungsantrag des betreibenden Gläubigers einzuvernehmen ist.« Einordnung: Zur früheren Fassung der §§ 331 und 337 (`NOR12021287`: Einvernehmen des Eigentümers); betrifft die Einvernehmung vor der Verwertung, die heute § 332 Abs 2 Satz 2 regelt (Teil A), nicht das Schrankfach.
* § 337, OGH **RS0002698** (`ECLI:AT:OGH0002:1984:RS0002698`, 3Ob178/83; 1984-01-11): »Der Eigentümer der Sache, auf welche sich das gepfändete Recht bezieht ist als Beteiligter anzusehen; es steht ihm gegen anfechtbare Entscheidungen des Gerichtes in Ansehung der Verwaltung das Rekursrecht zu. Durch die Bestimmungen des § 337 EO werden für ihn keine zusätzlichen Anfechtungsmöglichkeiten geschaffen.« Einordnung: Zur früheren Fassung des § 337 (`NOR12021287`), heute § 332 Abs 2 Satz 2 und 3; nicht einschlägig für das Schrankfach.
* § 337, OGH **RS0002247** (`ECLI:AT:OGH0002:1965:RS0002247`, 3Ob171/65; 1965-12-15): »Dem Vermieter steht gegen den Verwertungsbeschluß ein Rechtsmittel zu, wenn durch ihn in die ihm zustehenden Rechte eingegriffen, durch die gerichtliche Entscheidung sohin nicht nur der Verpflichtete, sondern auch der Vermieter betroffen wird. Das Rekursinteresse des Vermieters ist aber zu verneinen, wenn die für die Verwertung in Betracht kommenden Räume im Zeitpunkt des Beschlusses über die Verwertung durch Zwangsverwaltung bereits untervermietet waren, weil sich die Zwangsverwaltung in diesem Fall darauf beschränken könnte, daß der Zwangsverwalter den Untermietzins von den Untermietern einkassiert. Dadurch wird in die Rechte des Vermieters nicht eingegriffen.« Einordnung: Zur früheren Fassung des § 337 (`NOR12021287`); Rekurs des Vermieters gegen die Verwertung, nicht einschlägig.
* § 337, OGH **RS0004405** (`ECLI:AT:OGH0002:1928:RS0004405`, 3Ob422/28; 1928-05-10): »Auf die Zwangsverpachtung eines Gasthausbetriebes hat § 337 EO keine Anwendung.« Einordnung: Zur früheren Fassung des § 337 (`NOR12021287`); die Verpachtung eines Unternehmens regelt heute § 341 (Teil B, `Unternehmen341`), nicht einschlägig.

## Spannungen

Keine Spannung zwischen Wortlaut und Rechtsprechung: Zu § 338 gibt es keinen Treffer, die Rechtssätze zu §§ 336 und 337 betreffen deren frühere Fassung mit anderem Inhalt (siehe Einordnung).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **‚Es hat den Rang des Pfandrechts am Anwartschaftsrecht‘ (§ 336 Abs 1 Satz 2):** Der Rang folgt dem Tag der Pfändung des Anwartschaftsrechts, auch gegenüber Pfandrechten, die zwischen Pfändung und Zahlung an der Sache begründet werden (`vorrang336_vor_entstehung`); am selben Tag sagt Satz 2 nichts über die Reihenfolge (offen).
* **‚als weitere Exekutionskosten zu bestimmen‘ (§ 336 Abs 2 Satz 2):** Ob das eine Anordnung ‚für einzelne Fälle‘ im Sinn des § 74 Abs 1 Satz 1 ist (Ersatz ohne Verlangen und ohne Prüfung der Notwendigkeit) oder nur die Einordnung als Kosten, sagt der Text nicht: `Lesart336`, `ersatz336` gibt offen, wo die Lesarten abweichen (`ersatz336_lesarten`).
* **‚binnen 14 Tagen nach Erhalt‘ (§ 336 Abs 3):** Der Tag des Erhalts zählt nicht mit, der 14. Tag liegt in der Frist (`unwirksam336_werktag`). Offen ist nur, ob ein Ende an einem Samstag, Sonntag oder Feiertag verschoben wird (`Bewilligung7.rahmen7` über `Saeumnis55a.fristEnde56`; `unwirksam336_feiertag`: Erhalt am 24. 11. 2026, Ende am 8. 12., offen am 9. 12.).
* **‚auch auf Antrag des Verwalters‘ (§ 337 Abs 1 Satz 2):** Das ‚auch‘ schließt einen Antrag des Gläubigers nicht aus; ohne Antrag des Verwalters sagt Satz 2 nichts (`mitwirkung337_beispiele`).
* **‚die zu leistende Sache‘ (§ 338 Abs 2 Satz 2):** Ob Satz 2 nur die beweglichen Sachen des Satzes 1 oder jede Sache des Abs 1 erfasst, sagt der Text nicht: `Lesart338`, bei einer unbeweglichen Sache offen (`verwahrer338_beispiele`).
* **‚§ 307 gilt auch‘ (§ 338 Abs 2 Satz 1):** § 307 Abs 1 setzt Pfändung und Überweisung einer Geldforderung voraus; bei Ansprüchen auf Sachen gibt es keine Überweisung, die Pfändung des Anspruchs tritt an ihre Stelle (Annahme). Das Antragsrecht nach § 292g in § 307 Abs 4 betrifft nur Geldforderungen und bleibt ohne Frage (`verweis338_umfang`).

## Befunde

* **§ 336 Abs 1 Satz 2 (`vorrang336_vor_entstehung`):** Für alle Tage geht ein Pfandrecht, das zwischen Pfändung des Anwartschaftsrechts und Zahlung begründet wird, dem Pfandrecht an der Sache nach, obwohl dieses an jenem Tag noch nicht entstanden ist.
* **§ 336 Abs 1 Satz 2 und § 328 Abs 4 Satz 2 (`vorrang336_wie328`):** Für alle Tage antworten `vorrang336` und `Vermoegensrecht326.vorrang328` auf die Rangfrage gleich.
* **§ 336 Abs 2 mit Abs 1 (`verwertung336_pfandrecht`):** Für alle Zahler und Tage ist die Sache nach Abs 2 Satz 1 nie zu verwerten, bevor das Pfandrecht nach Abs 1 Satz 1 besteht.
* **§ 336 Abs 2 Satz 2 mit § 74 (`ersatz336_sonderregel`):** Als Sonderregel ist der vom Verwalter mit dem Geld des Gläubigers gezahlte Restkaufpreis für alle Eingaben zu ersetzen, gleich ob verlangt und wie die Notwendigkeit gewertet wird.
* **§ 337 Abs 2 Satz 2 mit § 24 (`beiziehung337_wie24`):** Für alle Organe und Wertungen ist bei angeordneter Öffnung genau das Organ beizuziehen, das nach § 24 als Vollstreckungsorgan einschreiten darf.
* **§ 338 Abs 2 Satz 2 und § 259 Abs 3 (`verwahrer338_wie259`):** Für alle Lesarten und Wertungen ist bei beweglichen Sachen auf Antrag genau dann ein Verwahrer zu bestellen, wenn ihn `Verwahrung258.art259` vorsieht. Bei einer zum Erlag geeigneten Sache schließt § 259 ihn mit ‚sonst‘ aus, § 338 Abs 2 Satz 2 (‚Wenn … nicht eignet‘) sagt dazu nichts.

**Annahmen:**

* **Übergangsrecht:** Der Exekutionsantrag ist nach dem 30. Juni 2021 bei Gericht eingelangt (§ 502 Abs 1 Satz 2 EO, `Uebergang502`). Für ältere Verfahren gilt die frühere Fassung, soweit die Gesamtreform 2021 die Bestimmungen geändert hat; dieses Modul rechnet sie nicht.
* Kodierung: Pflicht, Befugnis oder Rechtsfolge = ‚besteht‘; ‚auf Antrag‘ = notwendige Bedingung; ‚bedarf nicht‘ und ‚steht nicht entgegen‘ = ausgeschlossen; Sätze ohne ‚nur‘ geben außerhalb ihres Tatbestands ‚nicht geregelt‘. Bei `durchsetzung337` heißt ‚besteht‘ Befugnis, bei `ersatzNach336` Anspruch, sonst Pflicht oder Rechtsfolge; bei `bewilligung337` und `entgegen337` heißt ‚ausgeschlossen‘, dass das Erfordernis oder Hindernis entfällt.
* Pfändung, Zahlung, Zahler, Erhalt, Rücktritt, Tage, Antrag, Bestellung des Verwalters, Titel, Rechte Dritter, Aufforderung, Mitwirkung, Öffnung, Fälligkeit, Art der Sache, Inanspruchnahme durch andere und Beträge in Cent sind Tatsachen; Unerlässlichkeit des Rücktritts, Notwendigkeit der Kosten, besonderer Fall und Eignung des Organs, unklare Lage und Eignung zum Erlag sind Wertungen. Was der Schrankfachvertrag dem Verpflichteten bei Verlust des Schlüssels gibt, ist eine Eingabe (`rechte337`).
* Unmögliche Eingaben ergeben none: eine Zahlung des Restkaufpreises vor der Pfändung des Anwartschaftsrechts und ein Restkaufpreis von null Cent.

## Mutationstest

`tools/mutiere.py` mit `-j 2`, voller Lauf nach dem Review: 91 Mutanten, 78 gültig, 71 getötet, 7 überlebt, 13 ungültig. Alle Sätze und Definitionen haben einen tötenden Mutanten. Die sieben Überlebenden geben für alle Eingaben dasselbe wie das Original:
* `ersatzNach336` (zwei Mutanten: Verlangen verneint, verursacht auf nein) und `ersatz336` (Verlangen verneint im ersten Aufruf): In der Lesart als Sonderregel ist `kosten336` dort immer ‚besteht‘, `Kosten74.ersatz74` gibt dann die Sonderregel zurück und liest weder Verlangen noch Posten (`ersatz336_sonderregel`).
* `ersatz336`, `verwahrer338` (vertauschte Argumente von `Zustaendigkeit5b.beide5b`) und `unwirksam336` (vertauschte Argumente von `Wertung.und`): symmetrisch.
* `beiziehung337`, Titel und Antrag vertauscht: `anordnung337` ist nur bei Titel und Antrag ‚besteht‘, und nur dieser Fall führt zur Beiziehung; alle anderen Fälle geben in beiden Fassungen ‚nicht geregelt‘.

## Nicht modelliert

* Die Durchsetzung nach § 354 (§ 337 Abs 1 Satz 2) steht in `Handlung353`; `durchsetzung337` rechnet nur, ob das Gericht auf Antrag des Verwalters durchsetzen kann.
* Was der Schrankfachvertrag bei Verlust des Schlüssels, der Urkunden oder des Losungsworts vorsieht (§ 337 Abs 2 Satz 1), ist Eingabe.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 336, 337, 338 EO | `vorrang336_vor_entstehung`, `unwirksam336_feiertag`, `beiziehung337_wie24`, `verwahrer338_wie259`, `verweis338_umfang`

namespace AustrianLawLean.EO.Eigentumsvorbehalt336

open AustrianLawLean.AVG.Fristen (tagNr)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Ende kalender2026)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.ZPO.Kostenersatz41 (Posten)
open AustrianLawLean.EO.Zustaendigkeit5b (beide5b)
open AustrianLawLean.EO.Vollstreckungsorgan24 (Organ24 einschreiten24)
open AustrianLawLean.EO.Vermoegensrecht326 (rangfolge328 vorrang328)

/-! ## Anwartschaftsrecht des Vorbehaltskäufers (§ 336) -/

/-- **§ 336 Abs 1 Satz 1:** Besteht am Tag das Pfandrecht an der vom Verpflichteten unter Eigentumsvorbehalt erworbenen Sache? Ist das Anwartschaftsrecht gepfändet (Tag der Pfändung; `none`: nicht gepfändet), ‚entsteht‘ es ‚mit der Zahlung des Restkaufpreises‘ (Tag; `none`: noch nicht gezahlt): ab dem Tag der Zahlung `besteht`, vorher sagt Satz 1 nichts. Wer zahlt, ist für Satz 1 gleich. Eine Zahlung vor der Pfändung ist unmöglich, weil dann kein Anwartschaftsrecht mehr zu pfänden ist (`none`).
    * @key p336/abs1/satz1 -/
def pfandrecht336 (pfaendung zahlung : Option KalenderTag) (tag : KalenderTag) : Option Ausgang :=
  match pfaendung, zahlung with
  | some p, some z =>
    if z.val.toTag < p.val.toTag then none
    else some (if z.val.toTag ≤ tag.val.toTag then .besteht else .nichtGeregelt)
  | _, _ => some .nichtGeregelt

/-- **§ 336 Abs 1 Satz 2:** Geht das Pfandrecht an der Sache einem anderen Pfandrecht an derselben Sache vor, das an einem bestimmten Tag begründet wurde? ‚Es hat den Rang des Pfandrechts am Anwartschaftsrecht‘: Maßgeblich ist der Tag der Pfändung des Anwartschaftsrechts, nicht der Tag der Zahlung. Früher als das andere: besteht; später: ausgeschlossen; am selben Tag offen (`Vermoegensrecht326.rangfolge328`, dieselbe Rechnung wie § 328 Abs 4 Satz 2, `vorrang336_wie328`). Zahlung vor der Pfändung: none wie in `pfandrecht336`.
    * @key p336/abs1/satz2 -/
def vorrang336 (pfaendung zahlung anderes : KalenderTag) : Option Ausgang :=
  if zahlung.val.toTag < pfaendung.val.toTag then none
  else some (rangfolge328 pfaendung.val.toTag anderes.val.toTag)

/-- Wer den Restkaufpreis zahlt (§ 336 Abs 1 und 2). -/
inductive Zahler336 where
  /-- Der Verwalter mit dem Betrag, den ihm der betreibende Gläubiger zur Verfügung gestellt hat (Abs 2 Satz 1). -/
  | verwalterMitGlaeubigergeld
  /-- Der Verwalter aus anderen Mitteln. -/
  | verwalterSonst
  /-- Der Verpflichtete als Vorbehaltskäufer. -/
  | verpflichteter
  /-- Ein anderer. -/
  | anderer
  deriving DecidableEq, Repr

/-- **§ 336 Abs 2 Satz 1:** Ist die Sache am Tag zu verwerten (Pflicht)? ‚nachdem der Verwalter den ihm vom betreibenden Gläubiger zur Verfügung gestellten Restkaufpreis gezahlt hat‘: Hat der Verwalter mit dem Geld des Gläubigers gezahlt (Zahler, Tag der Zahlung), ab diesem Tag `besteht`. Vorher, bei einer Zahlung durch den Verpflichteten, durch einen anderen oder durch den Verwalter aus anderen Mitteln sagt Satz 1 nichts (‚nachdem‘ ordnet die Reihenfolge, ein ausdrückliches Verbot davor nennt der Satz nicht).
    * @key p336/abs2/satz1 -/
def verwertung336 (z : Zahler336) (zahlung tag : KalenderTag) : Ausgang :=
  if z = .verwalterMitGlaeubigergeld && decide (zahlung.val.toTag ≤ tag.val.toTag) then .besteht else .nichtGeregelt

/-- **§ 336 Abs 2 Satz 2:** Hat das Gericht den gezahlten Restkaufpreis als weitere Exekutionskosten zu bestimmen (Pflicht)? Wenn der Verwalter den vom Gläubiger zur Verfügung gestellten Betrag gezahlt hat: `besteht`; sonst sagt Satz 2 nichts.
    * @key p336/abs2/satz2 -/
def kosten336 (z : Zahler336) : Ausgang :=
  if z = .verwalterMitGlaeubigergeld then .besteht else .nichtGeregelt

/-- Wie § 336 Abs 2 Satz 2 mit § 74 Abs 1 Satz 1 zusammenwirkt (Wortlautfrage, keine Voreinstellung). -/
inductive Lesart336 where
  /-- Satz 2 ist eine Anordnung ‚für einzelne Fälle‘ im Sinn des § 74 Abs 1 Satz 1: der gezahlte Betrag ist ohne Verlangen und ohne Prüfung der Notwendigkeit zu ersetzen. -/
  | sonderregel
  /-- Satz 2 ordnet nur die Einordnung als Exekutionskosten an; ersetzt wird nach § 74 Abs 1 Satz 1 auf Verlangen, was notwendig war. -/
  | wiePosten74
  deriving DecidableEq, Repr

/-- **§ 336 Abs 2 Satz 2 mit § 74 Abs 1 Satz 1 (eine Lesart):** Hat der Verpflichtete dem Gläubiger den gezahlten Restkaufpreis (Cent) zu ersetzen? Als Sonderregel geht `kosten336` in `Kosten74.ersatz74` vor; sonst rechnet `Kosten74.ersatz74` mit einem Posten, den der Gläubiger verursacht hat (er hat den Betrag zur Verfügung gestellt), auf Verlangen und mit der Wertung der Notwendigkeit. Hat nicht der Verwalter mit dem Geld des Gläubigers gezahlt, sagt Satz 2 nichts. Ein Betrag von null Cent ist kein gezahlter Restkaufpreis (`none`).
    * @key p336/abs2/satz2 -/
def ersatzNach336 (l : Lesart336) (z : Zahler336) (verlangt : Bool) (notwendig : Wertung) (betrag : Nat) : Option Ausgang :=
  if betrag = 0 then none
  else if z ≠ .verwalterMitGlaeubigergeld then some .nichtGeregelt
  else some (match l with
    | .sonderregel => Kosten74.ersatz74 (kosten336 z) verlangt ⟨betrag, .ja, notwendig⟩
    | .wiePosten74 => Kosten74.ersatz74 .nichtGeregelt verlangt ⟨betrag, .ja, notwendig⟩)

/-- **§ 336 Abs 2 Satz 2 mit § 74 Abs 1 Satz 1 (beide Lesarten):** gleich, dann dieser Ausgang; sonst `offen`; `none` wie `ersatzNach336`.
    * @key p336/abs2/satz2 -/
def ersatz336 (z : Zahler336) (verlangt : Bool) (notwendig : Wertung) (betrag : Nat) : Option Ausgang :=
  match ersatzNach336 .sonderregel z verlangt notwendig betrag, ersatzNach336 .wiePosten74 z verlangt notwendig betrag with
  | some a, some b => some (beide5b a b)
  | _, _ => none

/-- **§ 336 Abs 3 (Ende der 14 Tage):** ‚binnen 14 Tagen nach Erhalt des Leistungsverbots‘: Der Tag des Erhalts zählt nicht mit (§ 125 Abs 1 ZPO über § 78 EO, § 902 Abs 1 ABGB), das Ende ist der 14. Tag danach und liegt in der Frist (`Saeumnis55a.fristEnde56`). Ob ein Ende an einem Samstag, Sonntag oder Feiertag verschoben wird (bloßer Zeitablauf oder Frist mit Verschiebung nach § 126 Abs 2 ZPO über § 78 EO), sagt der Text nicht: offener Rahmen (`Bewilligung7.rahmen7`).
    * @key p336/abs3 -/
def ende336 (k : Fristkalender) (erhalt : KalenderTag) : Ende :=
  Saeumnis55a.fristEnde56 .ungeklaert k erhalt 14

/-- **§ 336 Abs 3:** Erklärt der Vorbehaltsverkäufer den Rücktritt am Tag ‚binnen 14 Tagen nach Erhalt des Leistungsverbots‘? Vor dem Erhalt nein; vom Tag des Erhalts bis zum Ende (`ende336`) ja, im offenen Rahmen an einem freien Tag offen, danach nein.
    * @key p336/abs3 -/
def binnen336 (k : Fristkalender) (erhalt ruecktritt : KalenderTag) : Wertung :=
  if ruecktritt.val.toTag < erhalt.val.toTag then .nein
  else (ende336 k erhalt).rechtzeitig ruecktritt.val.toTag

/-- **§ 336 Abs 3:** Ist der Rücktritt des Vorbehaltsverkäufers unwirksam? Binnen 14 Tagen nach Erhalt des Leistungsverbots (`binnen336`, die Frist selbst) ‚ist unwirksam, sofern dieser nicht zur Abwendung schwerer persönlicher oder wirtschaftlicher Nachteile des Vorbehaltsverkäufers unerlässlich ist‘ (Wertung): besteht. Außerhalb der 14 Tage oder wenn der Rücktritt unerlässlich ist, sagt Abs 3 nichts (kein ‚nur‘: ob er dann wirksam ist, richtet sich nach dem Vertrag); im offenen Rahmen offen.
    * @key p336/abs3 -/
def unwirksam336 (k : Fristkalender) (erhalt ruecktritt : KalenderTag) (unerlaesslich : Wertung) : Ausgang :=
  folgeWenn (Wertung.und (binnen336 k erhalt ruecktritt) (Wertung.nicht unerlaesslich))

/-! ## Schrankfach (§ 337) -/

/-- **§ 337 Abs 1 Satz 1:** Hat der Verpflichtete an der Öffnung des Schrankfachs mitzuwirken? Sind die Rechte am Schrankfach gepfändet (Tatsache): Pflicht (`besteht`); sonst sagt Satz 1 nichts.
    * @key p337/abs1/satz1 -/
def mitwirkung337 (gepfaendet : Bool) : Ausgang :=
  if gepfaendet then .besteht else .nichtGeregelt

/-- Wer die Durchsetzung der Mitwirkung beantragt (§ 337 Abs 1 Satz 2). -/
inductive Antrag337 where
  /-- Der Verwalter. -/
  | verwalter
  /-- Der betreibende Gläubiger. -/
  | glaeubiger
  /-- Niemand (das Gericht von Amts wegen). -/
  | keiner
  deriving DecidableEq, Repr

/-- **§ 337 Abs 1 Satz 2:** Kann das Gericht die Mitwirkung des Verpflichteten durchsetzen (Befugnis)? Besteht die Pflicht zur Mitwirkung (`mitwirkung337`), ‚auch auf Antrag des Verwalters‘: auf seinen Antrag `besteht`. Das ‚auch‘ schließt andere Wege nicht aus: auf Antrag des Gläubigers oder von Amts wegen sagt Satz 2 nichts. Wie durchgesetzt wird, bestimmt § 354 (`Handlung353.anhaltung354`).
    * @key p337/abs1/satz2 -/
def durchsetzung337 (gepfaendet : Bool) (a : Antrag337) : Ausgang :=
  if mitwirkung337 gepfaendet = .besteht && a = .verwalter then .besteht else .nichtGeregelt

/-- **§ 337 Abs 2 Satz 1:** Hat der Verwalter das Recht, das der Verpflichtete hätte, wenn der Schlüssel oder Urkunden verloren worden wären oder das Losungswort vergessen worden wäre? Ist ein Verwalter bestellt (Tatsache), ist es dieses Recht: der Ausgang, den der Schrankfachvertrag dem Verpflichteten für diesen Fall gibt (Eingabe, der Vertrag ist nicht modelliert). Ohne Verwalter sagt Satz 1 nichts.
    * @key p337/abs2/satz1 -/
def rechte337 (verwalterBestellt : Bool) (rechtBeiVerlust : Ausgang) : Ausgang :=
  if verwalterBestellt then rechtBeiVerlust else .nichtGeregelt

/-- **§ 337 Abs 2 Satz 2:** Hat das Gericht die gewaltsame Öffnung des Schrankfachs anzuordnen (Pflicht)? Hat der Verwalter in Ausübung seiner Befugnisse nach § 329 Abs 1 einen Exekutionstitel zur gewaltsamen Öffnung erwirkt (Tatsache), ‚auf dessen Antrag‘: mit Antrag `besteht`, ohne ihn `ausgeschlossen` (notwendige Bedingung). Ohne einen solchen Titel sagt Satz 2 nichts.
    * @key p337/abs2/satz2 -/
def anordnung337 (titel antrag : Bool) : Ausgang :=
  if !titel then .nichtGeregelt else if antrag then .besteht else .ausgeschlossen

/-- **§ 337 Abs 2 Satz 2 mit § 24 Abs 1:** Ist das Organ bei der angeordneten Öffnung als Vollstreckungsorgan beizuziehen? Ordnet das Gericht die Öffnung an (`anordnung337`), ‚unter Beiziehung eines Vollstreckungsorgans‘: ob das Organ einschreiten darf, rechnet `Vollstreckungsorgan24.einschreiten24` (Gerichtsvollzieher immer, ein anderer Gerichtsbediensteter im besonderen Fall und wenn er geeignet ist). Ohne Anordnung sagt Satz 2 nichts.
    * @key p337/abs2/satz2 -/
def beiziehung337 (titel antrag : Bool) (o : Organ24) (besondererFall geeignet : Wertung) : Ausgang :=
  match anordnung337 titel antrag with
  | .besteht => einschreiten24 o besondererFall geeignet
  | _ => .nichtGeregelt

/-- **§ 337 Abs 2 Satz 2 (‚ohne dass es einer weiteren Exekutionsbewilligung bedarf‘):** Bedarf die Öffnung einer weiteren Exekutionsbewilligung? Hat der Verwalter einen Titel zur gewaltsamen Öffnung erwirkt (Tatsache): ausdrücklich nicht, das Erfordernis ist `ausgeschlossen`; ohne Titel sagt Satz 2 nichts.
    * @key p337/abs2/satz2 -/
def bewilligung337 (titel : Bool) : Ausgang :=
  if titel then .ausgeschlossen else .nichtGeregelt

/-- **§ 337 Abs 2 Satz 3:** Steht der Öffnung entgegen, dass auch Dritte Rechte am Schrankfach haben? ‚steht nicht entgegen‘, wenn Dritte Rechte haben, aber ‚trotz Aufforderung nicht an der Öffnung mitwirken‘ (Tatsachen): das Hindernis ist `ausgeschlossen`. Ohne Aufforderung, wenn sie mitwirken oder wenn keine Dritten Rechte haben, sagt Satz 3 nichts.
    * @key p337/abs2/satz3 -/
def entgegen337 (dritteRechte aufgefordert mitgewirkt : Bool) : Ausgang :=
  if dritteRechte && aufgefordert && !mitgewirkt then .ausgeschlossen else .nichtGeregelt

/-- Wer im Schrankfach handelt (§ 337 Abs 3). -/
inductive Person337 where
  /-- Der Verwalter. -/
  | verwalter
  /-- Ein Vollstreckungsorgan. -/
  | vollstreckungsorgan
  /-- Der betreibende Gläubiger. -/
  | glaeubiger
  deriving DecidableEq, Repr

/-- **§ 337 Abs 3:** Hat die Person den Inhalt des geöffneten Schrankfachs pfandweise zu beschreiben und zu verwerten? Ist das Schrankfach geöffnet (Tatsache): der Verwalter, `besteht`; für andere Personen sagt Abs 3 nichts.
    * @key p337/abs3 -/
def inhalt337 (geoeffnet : Bool) (p : Person337) : Ausgang :=
  if geoeffnet && p = .verwalter then .besteht else .nichtGeregelt

/-! ## Ansprüche auf Herausgabe und Leistung von Sachen (§ 338) -/

/-- Die Sache, auf deren Herausgabe oder Leistung der gepfändete Anspruch geht (§ 338). -/
inductive Sache338 where
  /-- Eine bewegliche Sache. -/
  | beweglich
  /-- Eine unbewegliche Sache. -/
  | unbeweglich
  deriving DecidableEq, Repr

/-- An wen der Drittschuldner herausgibt (§ 338 Abs 1). -/
inductive Empfaenger338 where
  /-- An den Verwalter. -/
  | verwalter
  /-- An den betreibenden Gläubiger. -/
  | glaeubiger
  /-- An den Verpflichteten. -/
  | verpflichteter
  deriving DecidableEq, Repr

/-- **§ 338 Abs 1:** Hat der Drittschuldner die Sache am Tag dem Empfänger herauszugeben? Ist der Anspruch auf Herausgabe oder Leistung einer beweglichen oder unbeweglichen Sache gepfändet (Tatsache), ‚nach Fälligkeit des Anspruches‘ (Tag) dem Verwalter: `besteht`. Vor der Fälligkeit und an andere Empfänger sagt Abs 1 nichts (das Leistungsverbot an den Drittschuldner regelt § 327 Abs 2).
    * @key p338/abs1 -/
def herausgabe338 (gepfaendet : Bool) (faelligkeit tag : KalenderTag) (e : Empfaenger338) : Ausgang :=
  if gepfaendet && decide (faelligkeit.val.toTag ≤ tag.val.toTag) && e = .verwalter then .besteht else .nichtGeregelt

/-- **§ 338 Abs 2 Satz 1 mit § 307 Abs 1 und 4 (Befugnis):** Darf der Drittschuldner die Sache bei Gericht hinterlegen? ‚§ 307 gilt auch bei Ansprüchen auf Herausgabe und Leistung beweglicher Sachen‘: Bei einer beweglichen Sache rechnet `Ueberweisung303.befugnis307` mit der Pfändung des Anspruchs an Stelle von Pfändung und Überweisung (Tatsache), der Inanspruchnahme durch andere (Tatsache) und der unklaren Lage (Wertung); ein Antragsrecht nach § 292g (Abs 4) gibt es nur bei Geldforderungen (keine solche Frage). Bei unbeweglichen Sachen sagt Satz 1 nichts.
    * @key p338/abs2/satz1 -/
def befugnis338 (s : Sache338) (gepfaendet andere : Bool) (unklar : Wertung) : Ausgang :=
  match s with
  | .beweglich => Ueberweisung303.befugnis307 gepfaendet andere unklar none
  | .unbeweglich => .nichtGeregelt

/-- **§ 338 Abs 2 Satz 1 mit § 307 Abs 1 (Pflicht):** Muss der Drittschuldner die bewegliche Sache auf Antrag eines Gläubigers hinterlegen? Über `Ueberweisung303.pflicht307` (ohne Antrag `ausgeschlossen`); bei unbeweglichen Sachen sagt Satz 1 nichts.
    * @key p338/abs2/satz1 -/
def pflicht338 (s : Sache338) (gepfaendet andere : Bool) (unklar : Wertung) (antragGlaeubiger : Bool) : Ausgang :=
  match s with
  | .beweglich => Ueberweisung303.pflicht307 gepfaendet andere unklar antragGlaeubiger
  | .unbeweglich => .nichtGeregelt

/-- **§ 338 Abs 2 Satz 1 mit § 307 Abs 3:** Kann der Drittschuldner nach dem Erlag der beweglichen Sache beantragen, aus dem Rechtsstreit entlassen zu werden? Über `Ueberweisung303.entlassung307`; bei unbeweglichen Sachen sagt Satz 1 nichts.
    * @key p338/abs2/satz1 -/
def entlassung338 (s : Sache338) (klageAnhaengig erlegt : Bool) : Ausgang :=
  match s with
  | .beweglich => Ueberweisung303.entlassung307 klageAnhaengig erlegt
  | .unbeweglich => .nichtGeregelt

/-- Worauf sich ‚die zu leistende Sache‘ in § 338 Abs 2 Satz 2 bezieht (Wortlautfrage, keine Voreinstellung). -/
inductive Lesart338 where
  /-- Auf die beweglichen Sachen des Satzes 1. -/
  | nurBeweglich
  /-- Auf jede Sache des Abs 1, auch eine unbewegliche. -/
  | alleSachen
  deriving DecidableEq, Repr

/-- **§ 338 Abs 2 Satz 2 (eine Lesart):** Hat das Gericht einen Verwahrer zu bestellen, an den der Drittschuldner die Sache herausgibt? ‚auf Antrag des Drittschuldners‘ (notwendige Bedingung: ohne Antrag ausgeschlossen). Mit Antrag: eignet sich die Sache nicht zum gerichtlichen Erlag (Wertung), besteht. ‚Wenn sich … nicht eignet‘ ist eine hinreichende Bedingung: Für eine geeignete Sache sagt Satz 2 nichts (anders als § 259 Abs 3 Satz 1 mit ‚sonst‘, `verwahrer338_wie259`). Eine unbewegliche Sache erfasst Satz 2 nur in der Lesart `Lesart338.alleSachen`, sonst sagt er dazu nichts.
    * @key p338/abs2/satz2 -/
def verwahrerNach338 (l : Lesart338) (s : Sache338) (antrag : Bool) (erlagGeeignet : Wertung) : Ausgang :=
  match l, s with
  | .nurBeweglich, .unbeweglich => .nichtGeregelt
  | _, _ => if antrag then folgeWenn (Wertung.nicht erlagGeeignet) else .ausgeschlossen

/-- **§ 338 Abs 2 Satz 2 (beide Lesarten):** gleich, dann dieser Ausgang; sonst `offen`.
    * @key p338/abs2/satz2 -/
def verwahrer338 (s : Sache338) (antrag : Bool) (erlagGeeignet : Wertung) : Ausgang :=
  beide5b (verwahrerNach338 .nurBeweglich s antrag erlagGeeignet) (verwahrerNach338 .alleSachen s antrag erlagGeeignet)

/-! ## Sätze -/

/-- **§ 336 Abs 1 Satz 1 (Beispiele):** Gepfändet am 2. 11. 2026, gezahlt am 8. 12.: am 7. 12. noch kein Pfandrecht an der Sache, ab dem 8. 12. schon; ohne Pfändung oder ohne Zahlung sagt Satz 1 nichts; Zahlung vor der Pfändung unmöglich. -/
theorem pfandrecht336_beispiele :
    pfandrecht336 (some (kt 2026 11 2)) (some (kt 2026 12 8)) (kt 2026 12 7) = some .nichtGeregelt ∧
    pfandrecht336 (some (kt 2026 11 2)) (some (kt 2026 12 8)) (kt 2026 12 8) = some .besteht ∧
    pfandrecht336 none (some (kt 2026 12 8)) (kt 2026 12 9) = some .nichtGeregelt ∧
    pfandrecht336 (some (kt 2026 11 2)) none (kt 2026 12 9) = some .nichtGeregelt ∧
    pfandrecht336 (some (kt 2026 11 2)) (some (kt 2026 11 2)) (kt 2026 11 2) = some .besteht ∧
    pfandrecht336 (some (kt 2026 11 2)) (some (kt 2026 11 1)) (kt 2026 12 9) = none := by decide +kernel

/-- **§ 336 Abs 1 Satz 2 (für alle Tage):** Ein Pfandrecht, das nach der Pfändung des Anwartschaftsrechts, aber vor der Zahlung begründet wird, geht dem Pfandrecht an der Sache nach, obwohl dieses an jenem Tag noch nicht entstanden ist: Der Rang folgt der Pfändung, nicht der Zahlung. -/
theorem vorrang336_vor_entstehung (p z a : KalenderTag) (h1 : p.val.toTag < a.val.toTag) (h2 : a.val.toTag < z.val.toTag) :
    vorrang336 p z a = some .besteht ∧ pfandrecht336 (some p) (some z) a = some .nichtGeregelt := by
  have h3 : ¬ z.val.toTag < p.val.toTag := by omega
  have h4 : ¬ z.val.toTag ≤ a.val.toTag := by omega
  simp [vorrang336, rangfolge328, pfandrecht336, h1, h3, h4]

/-- **§ 336 Abs 1 Satz 2 und § 328 Abs 4 Satz 2 (für alle Tage):** Ist nach der Pfändung gezahlt, antwortet `vorrang336` genau wie `Vermoegensrecht326.vorrang328` für eine durch eine Maßnahme des Verwalters erlangte Sache: Beide Sätze geben dem Pfandrecht den Rang des gepfändeten Rechts. -/
theorem vorrang336_wie328 (p z a : KalenderTag) (h : p.val.toTag ≤ z.val.toTag) :
    vorrang336 p z a = some (vorrang328 .erklaerung true p.val.toTag a.val.toTag) := by
  have h' : ¬ z.val.toTag < p.val.toTag := by omega
  simp [vorrang336, vorrang328, h']

/-- **§ 336 Abs 1 Satz 2 (Beispiele):** Gepfändet am 2. 11.; ein anderes Pfandrecht vom 1. 11. geht vor, eines vom 3. 11. nach, eines vom selben Tag offen; Zahlung vor der Pfändung unmöglich. -/
theorem vorrang336_beispiele :
    vorrang336 (kt 2026 11 2) (kt 2026 12 8) (kt 2026 11 1) = some .ausgeschlossen ∧
    vorrang336 (kt 2026 11 2) (kt 2026 12 8) (kt 2026 11 3) = some .besteht ∧
    vorrang336 (kt 2026 11 2) (kt 2026 12 8) (kt 2026 11 2) = some .offen ∧
    vorrang336 (kt 2026 11 2) (kt 2026 11 2) (kt 2026 11 3) = some .besteht ∧
    vorrang336 (kt 2026 11 2) (kt 2026 11 1) (kt 2026 11 3) = none := by decide +kernel

/-- **§ 336 Abs 2 Satz 1 mit Abs 1 Satz 1 (für alle Tage):** Ist die Sache nach Satz 1 zu verwerten, besteht an diesem Tag das Pfandrecht an der Sache: Die Verwertung setzt nie vor der Entstehung des Pfandrechts ein. -/
theorem verwertung336_pfandrecht (z : Zahler336) (p zahlung t : KalenderTag) (hp : p.val.toTag ≤ zahlung.val.toTag)
    (h : verwertung336 z zahlung t = .besteht) : pfandrecht336 (some p) (some zahlung) t = some .besteht := by
  unfold verwertung336 at h
  by_cases hz : zahlung.val.toTag ≤ t.val.toTag
  · have h3 : ¬ zahlung.val.toTag < p.val.toTag := by omega
    simp [pfandrecht336, h3, hz]
  · simp [hz] at h

/-- **§ 336 Abs 2 (Beispiele, Rollen):** Zahlt der Verwalter mit dem Geld des Gläubigers, ist ab der Zahlung zu verwerten und der Betrag als Exekutionskosten zu bestimmen; zahlt der Verpflichtete selbst oder der Verwalter aus anderen Mitteln, sagt Abs 2 nichts (das Pfandrecht nach Abs 1 entsteht trotzdem). -/
theorem verwertung336_beispiele :
    verwertung336 .verwalterMitGlaeubigergeld (kt 2026 12 8) (kt 2026 12 8) = .besteht ∧
    verwertung336 .verwalterMitGlaeubigergeld (kt 2026 12 8) (kt 2026 12 7) = .nichtGeregelt ∧
    verwertung336 .verpflichteter (kt 2026 12 8) (kt 2026 12 9) = .nichtGeregelt ∧
    verwertung336 .verwalterSonst (kt 2026 12 8) (kt 2026 12 9) = .nichtGeregelt ∧
    verwertung336 .anderer (kt 2026 12 8) (kt 2026 12 9) = .nichtGeregelt ∧
    kosten336 .verwalterMitGlaeubigergeld = .besteht ∧ kosten336 .verpflichteter = .nichtGeregelt ∧
    kosten336 .verwalterSonst = .nichtGeregelt := by decide +kernel

/-- **§ 336 Abs 2 Satz 2 mit § 74 (für alle Eingaben):** Als Sonderregel ist der vom Verwalter mit dem Geld des Gläubigers gezahlte Restkaufpreis immer zu ersetzen, gleich ob der Gläubiger es verlangt und wie die Notwendigkeit gewertet wird. -/
theorem ersatz336_sonderregel (verlangt : Bool) (n : Wertung) (b : Nat) (hb : b ≠ 0) :
    ersatzNach336 .sonderregel .verwalterMitGlaeubigergeld verlangt n b = some .besteht := by
  simp [ersatzNach336, hb, kosten336, Kosten74.ersatz74]

/-- **§ 336 Abs 2 Satz 2 mit § 74 (Beispiele, Lesarten):** Verlangt und notwendig: beide Lesarten ersetzen. Ohne Verlangen oder bei verneinter Notwendigkeit weichen sie ab (offen). Null Cent: unmöglich. -/
theorem ersatz336_lesarten :
    ersatz336 .verwalterMitGlaeubigergeld true .ja 500000 = some .besteht ∧
    ersatzNach336 .wiePosten74 .verwalterMitGlaeubigergeld false .ja 500000 = some .nichtGeregelt ∧
    ersatz336 .verwalterMitGlaeubigergeld false .ja 500000 = some .offen ∧
    ersatzNach336 .wiePosten74 .verwalterMitGlaeubigergeld true .nein 500000 = some .nichtGeregelt ∧
    ersatz336 .verwalterMitGlaeubigergeld true .nein 500000 = some .offen ∧
    ersatz336 .verwalterMitGlaeubigergeld true .offen 500000 = some .offen ∧
    ersatz336 .verpflichteter true .ja 500000 = some .nichtGeregelt ∧
    ersatz336 .verwalterMitGlaeubigergeld true .ja 0 = none := by decide

/-- **§ 336 Abs 3 (Feiertag):** Erhalt des Leistungsverbots am 24. 11. 2026: Der 14. Tag ist der 8. 12. (Feiertag), der offene Rahmen reicht bis zum 9. 12. Ein Rücktritt am 7. und am 8. 12. ist unwirksam, am 9. 12. offen; am 10. 12. sagt Abs 3 nichts. Am Tag des Erhalts unwirksam, davor nichts. Ist der Rücktritt unerlässlich, sagt Abs 3 nichts. -/
theorem unwirksam336_feiertag :
    ende336 kalender2026 (kt 2026 11 24) = .offen (tagNr 2026 12 8) (tagNr 2026 12 9) ∧
    unwirksam336 kalender2026 (kt 2026 11 24) (kt 2026 12 7) .nein = .besteht ∧
    unwirksam336 kalender2026 (kt 2026 11 24) (kt 2026 12 8) .nein = .besteht ∧
    unwirksam336 kalender2026 (kt 2026 11 24) (kt 2026 12 9) .nein = .offen ∧
    unwirksam336 kalender2026 (kt 2026 11 24) (kt 2026 12 10) .nein = .nichtGeregelt ∧
    unwirksam336 kalender2026 (kt 2026 11 24) (kt 2026 11 24) .nein = .besteht ∧
    unwirksam336 kalender2026 (kt 2026 11 24) (kt 2026 11 23) .nein = .nichtGeregelt ∧
    unwirksam336 kalender2026 (kt 2026 11 24) (kt 2026 12 7) .ja = .nichtGeregelt ∧
    unwirksam336 kalender2026 (kt 2026 11 24) (kt 2026 12 7) .offen = .offen := by decide +kernel

/-- **§ 336 Abs 3 (Werktag):** Erhalt am 2. 12. 2026: Der 14. Tag ist Mittwoch, 16. 12.; ein Rücktritt an diesem Tag ist noch unwirksam, am 17. 12. sagt Abs 3 nichts. -/
theorem unwirksam336_werktag :
    ende336 kalender2026 (kt 2026 12 2) = .am (tagNr 2026 12 16) ∧
    unwirksam336 kalender2026 (kt 2026 12 2) (kt 2026 12 15) .nein = .besteht ∧
    unwirksam336 kalender2026 (kt 2026 12 2) (kt 2026 12 16) .nein = .besteht ∧
    unwirksam336 kalender2026 (kt 2026 12 2) (kt 2026 12 17) .nein = .nichtGeregelt := by decide +kernel

/-- **§ 337 Abs 1 (Beispiele, Rollen):** Mitwirkungspflicht bei gepfändeten Rechten; das Gericht kann sie auf Antrag des Verwalters durchsetzen, auf Antrag des Gläubigers oder von Amts wegen sagt Satz 2 nichts. -/
theorem mitwirkung337_beispiele :
    mitwirkung337 true = .besteht ∧ mitwirkung337 false = .nichtGeregelt ∧
    durchsetzung337 true .verwalter = .besteht ∧ durchsetzung337 true .glaeubiger = .nichtGeregelt ∧
    durchsetzung337 true .keiner = .nichtGeregelt ∧ durchsetzung337 false .verwalter = .nichtGeregelt := by decide

/-- **§ 337 Abs 2 (Beispiele):** Der Verwalter hat das Recht des Verpflichteten bei Verlust, wie der Vertrag es gibt. Mit Titel ist die Öffnung auf Antrag anzuordnen, ohne Antrag nicht, eine weitere Bewilligung ist nicht nötig; beizuziehen ist ein Gerichtsvollzieher, ein anderer Gerichtsbediensteter nur im besonderen Fall; Dritte, die trotz Aufforderung nicht mitwirken, hindern nicht. -/
theorem schrankfach337_beispiele :
    rechte337 true .besteht = .besteht ∧ rechte337 true .ausgeschlossen = .ausgeschlossen ∧
    rechte337 false .besteht = .nichtGeregelt ∧
    anordnung337 true true = .besteht ∧ anordnung337 true false = .ausgeschlossen ∧ anordnung337 false true = .nichtGeregelt ∧
    beiziehung337 true true .gerichtsvollzieher .nein .nein = .besteht ∧
    beiziehung337 true true .andererGerichtsbediensteter .nein .ja = .nichtGeregelt ∧
    beiziehung337 true true .andererGerichtsbediensteter .ja .ja = .besteht ∧
    beiziehung337 true false .gerichtsvollzieher .nein .nein = .nichtGeregelt ∧
    bewilligung337 true = .ausgeschlossen ∧ bewilligung337 false = .nichtGeregelt ∧
    entgegen337 true true false = .ausgeschlossen ∧ entgegen337 true false false = .nichtGeregelt ∧
    entgegen337 true true true = .nichtGeregelt ∧ entgegen337 false true false = .nichtGeregelt ∧
    inhalt337 true .verwalter = .besteht ∧ inhalt337 true .vollstreckungsorgan = .nichtGeregelt ∧
    inhalt337 true .glaeubiger = .nichtGeregelt ∧ inhalt337 false .verwalter = .nichtGeregelt := by decide

/-- **§ 337 Abs 2 Satz 2 mit § 24 Abs 1 (für alle Organe und Wertungen):** Ist die Öffnung angeordnet, ist jedes Organ genau dann beizuziehen, wenn es nach `Vollstreckungsorgan24.einschreiten24` als Vollstreckungsorgan einschreiten darf; eine weitere Exekutionsbewilligung ist dann nie nötig. -/
theorem beiziehung337_wie24 (o : Organ24) (b g : Wertung) :
    beiziehung337 true true o b g = einschreiten24 o b g ∧ bewilligung337 true = .ausgeschlossen := by
  exact ⟨rfl, rfl⟩

/-- **§ 338 Abs 1 (Beispiele, Rollen):** Fällig am 8. 12.: am 7. 12. sagt Abs 1 nichts, ab dem 8. 12. an den Verwalter herauszugeben, nicht an Gläubiger oder Verpflichteten; ohne Pfändung nichts. -/
theorem herausgabe338_beispiele :
    herausgabe338 true (kt 2026 12 8) (kt 2026 12 7) .verwalter = .nichtGeregelt ∧
    herausgabe338 true (kt 2026 12 8) (kt 2026 12 8) .verwalter = .besteht ∧
    herausgabe338 true (kt 2026 12 8) (kt 2026 12 9) .glaeubiger = .nichtGeregelt ∧
    herausgabe338 true (kt 2026 12 8) (kt 2026 12 9) .verpflichteter = .nichtGeregelt ∧
    herausgabe338 false (kt 2026 12 8) (kt 2026 12 9) .verwalter = .nichtGeregelt := by decide +kernel

/-- **§ 338 Abs 2 Satz 1 (Umfang des Verweises, für alle Eingaben):** Bei beweglichen Sachen rechnen Befugnis, Pflicht und Entlassung genau wie § 307 (ohne Frage nach § 292g); bei unbeweglichen sagt Satz 1 nichts. Umfangssatz zur Verweisfunktion. -/
theorem verweis338_umfang (g a : Bool) (u : Wertung) (antrag k e : Bool) :
    befugnis338 .beweglich g a u = Ueberweisung303.befugnis307 g a u none ∧
    pflicht338 .beweglich g a u antrag = Ueberweisung303.pflicht307 g a u antrag ∧
    entlassung338 .beweglich k e = Ueberweisung303.entlassung307 k e ∧
    befugnis338 .unbeweglich g a u = .nichtGeregelt ∧ pflicht338 .unbeweglich g a u antrag = .nichtGeregelt ∧
    entlassung338 .unbeweglich k e = .nichtGeregelt := by
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩

/-- **§ 338 Abs 2 Satz 1 (Beispiele):** Bewegliche Sache, von anderen beansprucht, unklare Lage: Hinterlegung erlaubt und auf Antrag eines Gläubigers geboten; ohne Antrag keine Pflicht; ohne andere Ansprecher sagt § 307 nichts; bei einer Liegenschaft nichts. -/
theorem hinterlegung338_beispiele :
    befugnis338 .beweglich true true .ja = .besteht ∧ befugnis338 .beweglich true false .ja = .nichtGeregelt ∧
    befugnis338 .beweglich true true .offen = .offen ∧ befugnis338 .unbeweglich true true .ja = .nichtGeregelt ∧
    pflicht338 .beweglich true true .ja true = .besteht ∧ pflicht338 .beweglich true true .ja false = .ausgeschlossen ∧
    entlassung338 .beweglich true true = .besteht ∧ entlassung338 .beweglich true false = .nichtGeregelt := by decide

/-- **§ 338 Abs 2 Satz 2 und § 259 Abs 3 Satz 1 (für alle Lesarten und Wertungen):** Auf Antrag des Drittschuldners ist bei beweglichen Sachen genau dann ein Verwahrer zu bestellen, wenn `Verwahrung258.art259` die Verwahrung durch einen Verwahrer vorsieht, und genau dann ist es offen. Nur bei einer geeigneten Sache unterscheidet sich der Wortlaut: § 259 schließt den Verwahrer mit ‚sonst‘ aus, § 338 sagt nichts. -/
theorem verwahrer338_wie259 (l : Lesart338) (w a : Wertung) (b : Bool) :
    (verwahrerNach338 l .beweglich true w = .besteht ↔ Verwahrung258.art259 w a b .verwahrer = .besteht) ∧
    (verwahrerNach338 l .beweglich true w = .offen ↔ Verwahrung258.art259 w a b .verwahrer = .offen) ∧
    (verwahrerNach338 l .beweglich true w = .nichtGeregelt ↔ Verwahrung258.art259 w a b .verwahrer = .ausgeschlossen) ∧
    verwahrer338 .beweglich true w = verwahrerNach338 l .beweglich true w := by
  cases l <;> cases w <;> cases a <;> cases b <;> decide

/-- **§ 338 Abs 2 Satz 2 (Beispiele, Lesarten):** Ohne Antrag des Drittschuldners nie; mit Antrag bei einer zum Erlag ungeeigneten beweglichen Sache ja, bei einer geeigneten sagt Satz 2 nichts; bei einer Liegenschaft weichen die Lesarten ab (offen). -/
theorem verwahrer338_beispiele :
    verwahrer338 .beweglich true .nein = .besteht ∧ verwahrer338 .beweglich true .ja = .nichtGeregelt ∧
    verwahrer338 .beweglich true .offen = .offen ∧ verwahrer338 .beweglich false .nein = .ausgeschlossen ∧
    verwahrerNach338 .nurBeweglich .unbeweglich true .nein = .nichtGeregelt ∧
    verwahrerNach338 .alleSachen .unbeweglich true .nein = .besteht ∧
    verwahrer338 .unbeweglich true .nein = .offen ∧
    verwahrerNach338 .alleSachen .unbeweglich false .nein = .ausgeschlossen := by decide

end AustrianLawLean.EO.Eigentumsvorbehalt336

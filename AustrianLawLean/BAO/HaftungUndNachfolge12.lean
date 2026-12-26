import AustrianLawLean.BAO.Fristen
import AustrianLawLean.Grundlagen.Wertung

/-!
# Haftung der Gesellschafter, des Erwerbers und der Verwalter, Sachhaftung und Rechtsnachfolge (§§ 12 bis 19 BAO)

Fassung: RIS, geltende Fassung vom 26. Dezember 2026, CC BY 4.0, BAO (Gesetzesnummer `10003940`): § 12 (`NOR12043783`),
§ 13 (`NOR12043784`), § 14 (`NOR40119915`), § 15 (`NOR40145048`), § 16 (`NOR40062311`), § 17 (`NOR12055709`),
§ 18 (`NOR12043789`), § 19 (`NOR12043790`).

Zitate:
* **§ 12 BAO:** „Die Gesellschafter von als solche abgabepflichtigen und nach bürgerlichem Recht voll oder teilweise
  rechtsfähigen Personenvereinigungen ohne eigene Rechtspersönlichkeit haften persönlich für die Abgabenschulden der
  Personenvereinigung.“ „Der Umfang ihrer Haftung richtet sich nach den Vorschriften des bürgerlichen Rechtes.“
* **§ 13 BAO:** „Juristische Personen, die dem Willen eines anderen Unternehmens (Unternehmers) derart untergeordnet
  sind, daß sie keinen eigenen Willen haben (Organgesellschaft), haften für diejenigen Abgaben des beherrschenden
  Unternehmens (Unternehmers), bei denen die Abgabepflicht sich auf den Betrieb des beherrschten Unternehmens gründet.“
* **§ 14 Abs 1 BAO:** „Wird ein Unternehmen oder ein im Rahmen eines Unternehmens gesondert geführter Betrieb im Ganzen
  übereignet, so haftet der Erwerber“ „für Abgaben, bei denen die Abgabepflicht sich auf den Betrieb des Unternehmens
  gründet, soweit die Abgaben auf die Zeit seit dem Beginn des letzten, vor der Übereignung liegenden Kalenderjahres
  entfallen;“ „für Steuerabzugsbeträge, die seit dem Beginn des letzten, vor der Übereignung liegenden Kalenderjahres
  abzuführen waren.“ Nachsatz (er steht nach der Aufzählung und gilt für beide Buchstaben): „Dies gilt nur insoweit,
  als der Erwerber im Zeitpunkt der Übereignung die in Betracht kommenden Schulden kannte oder kennen mußte und
  insoweit, als er an solchen Abgabenschuldigkeiten nicht schon so viel entrichtet hat, wie der Wert der übertragenen
  Gegenstände und Rechte (Besitzposten) ohne Abzug übernommener Schulden beträgt.“
* **§ 14 Abs 2 BAO:** „Die Bestimmungen des Abs. 1 gelten nicht bei einem Erwerb im Zuge eines Vollstreckungsverfahrens,
  bei einem Erwerb aus einer Insolvenzmasse im Sinne des § 2 Abs 2 der Insolvenzordnung (IO) oder bei einem Erwerb
  während der Überwachung durch eine im Sanierungsplan bezeichnete Person als Treuhänder der Gläubiger (§§ 157 bis
  157f IO).“
* **§ 15 Abs 1 BAO:** „Personen, die als Erben, Kuratoren, Liquidatoren oder sonst bei Wegfall eines Abgabepflichtigen
  zur Verwaltung seines Vermögens berufen sind und erkennen, daß Erklärungen, die der Abgabepflichtige zur Festsetzung
  von Abgaben abzugeben hatte, unrichtig oder unvollständig sind oder daß es der Abgabepflichtige pflichtwidrig
  unterlassen hat, solche Erklärungen abzugeben, haften für die vorenthaltenen Abgabenbeträge wenn sie den erkannten
  Verstoß nicht binnen drei Monaten, vom Zeitpunkt der Kenntnis an gerechnet, der Abgabenbehörde anzeigen.“
* **§ 15 Abs 2 und 3 BAO:** „Abs. 1 gilt sinngemäß für die Erwerber von Unternehmen, auf deren Betrieb sich eine
  Abgabepflicht gründet, sowie bei einem Wechsel in der Person des gesetzlichen Vertreters.“ „Trifft die Verpflichtung
  zur Anzeige gemäß Abs. 1 oder 2 mehrere Personen, so bewirkt die rechtzeitige Erstattung der Anzeige durch eine
  dieser Personen das Erlöschen der Haftung für alle Anzeigepflichtigen.“
* **§ 16 BAO:** „Stehen Wirtschaftsgüter, die einem gewerblichen oder einem land- und forstwirtschaftlichen Unternehmen
  dienen, nicht im Eigentum des Unternehmers, sondern im Eigentum einer an der Körperschaft wesentlich beteiligten
  Person, so haftet der Eigentümer der Wirtschaftsgüter mit diesen Gütern für die Abgaben, bei denen sich die
  Abgabepflicht auf den Betrieb des Unternehmens gründet.“ „Eine Person gilt als wesentlich beteiligt, wenn sie zu mehr
  als einem Viertel am Kapital der Körperschaft beteiligt ist.“
* **§ 17 BAO:** „Gegenstände, die einer Verbrauchsteuer unterliegen, haften ohne Rücksicht auf die Rechte Dritter für den
  Betrag der darauf ruhenden Abgaben.“ „Die Haftung beginnt mit der Entstehung des Abgabenanspruches und endet mit
  seinem Erlöschen.“
* **§ 18 BAO:** „Sonstige in Abgabenvorschriften enthaltene Bestimmungen, die eine persönliche oder sachliche Haftung
  festlegen, bleiben unberührt.“
* **§ 19 Abs 1 BAO:** „Bei Gesamtrechtsnachfolge gehen die sich aus Abgabenvorschriften ergebenden Rechte und Pflichten
  des Rechtsvorgängers auf den Rechtsnachfolger über.“ „Für den Umfang der Inanspruchnahme des Rechtsnachfolgers gelten
  die Bestimmungen des bürgerlichen Rechtes.“
* **§ 19 Abs 2 BAO:** „Mit der Beendigung von Personenvereinigungen (Personengemeinschaften) ohne eigene
  Rechtspersönlichkeit gehen deren sich aus Abgabenvorschriften ergebende Rechte und Pflichten auf die zuletzt
  beteiligt gewesenen Gesellschafter (Mitglieder) über.“ „Hinsichtlich Art und Umfang der Inanspruchnahme der
  ehemaligen Gesellschafter (Mitglieder) für Abgabenschulden der Personenvereinigung (Personengemeinschaft) tritt
  hiedurch keine Änderung ein.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

§ 323c BAO (Frühjahr 2020) unterbrach nur Fristen im ordentlichen Rechtsmittelverfahren; die Anzeigefrist des § 15 ist
davon nicht berührt. § 14 Abs 2 hatte vor dem 1. Juli 2010 eine andere Fassung (§ 323 Abs 26 BAO).

## Rechtsprechung

Abfragen: `ris.py judikatur "BAO §12" --gericht Vwgh --text` (40 Treffer, die ersten zehn gelesen); `ris.py judikatur
"BAO §13" --gericht Vwgh --text` (3 Treffer, alle gelesen); `ris.py judikatur "BAO §14 Abs1" --gericht Vwgh --text`
(139 Treffer, die ersten zehn gelesen); `ris.py judikatur "BAO §15" --gericht Vwgh --text` (3 Treffer, alle gelesen,
keiner zur Haftung nach § 15); `ris.py judikatur "BAO §16" --gericht Vwgh --text` (6 Treffer, alle gelesen); `ris.py
judikatur "BAO §19" --gericht Vwgh --text` (170 Treffer, die ersten zehn gelesen). Am 26. 12. 2026 dazu: `BAO §17` (Vwgh, kein Treffer), `BAO §14` (OGH-Rechtssätze, 1 Treffer, 5Ob262/66, ohne
Aussage zum Zeitraum), OGH-Volltextsuchen zu § 14 (12 Treffer) und § 16 (19 Treffer), nur die Trefferlisten; zu § 18 nicht gesucht.
* **VwGH 2004/13/0027** (ECLI:AT:VWGH:2005:2004130027.X01): »Die Gesellschafter einer OHG, OEG, KG und KEG werden vom
  Haftungstatbestand des § 12 BAO erfasst. Dabei kommt es auf die "förmliche Gesellschafterstellung", auf die nach
  Gesellschaftsrecht zu beurteilende Gesellschafterstellung an« (noch zu den früheren Rechtsformen; `bao_haftung12`).
* **VwGH 97/13/0045** (ECLI:AT:VWGH:1998:1997130045.X02): »Gemäß § 13 BAO haftet die Organgesellschaft für Abgaben (ua
  Gewerbesteuer), welche sie ohne Vorliegen der Organschaft selbst schulden würde.« (Rechtslage der Gewerbesteuer;
  `bao_haftung13`).
* **VwGH 2003/15/0117** (ECLI:AT:VWGH:2005:2003150117.X01): »§ 14 BAO stellt auf einen exakten Zeitpunkt der
  Unternehmensübertragung ab« (`bao_imZeitraum`: Obergrenze ist die Übereignung).
* **VwGH 94/15/0025** (ECLI:AT:VWGH:1996:1994150025.X01): »Dabei müssen nicht alle zum Unternehmen gehörigen
  Wirtschaftsgüter übereignet werden, sondern nur jene, welche die wesentlichen Grundlagen des Unternehmens bilden«
* **VwGH 94/16/0263** (ECLI:AT:VWGH:1996:1994160263.X01): »Überdies trifft den Erben, der Pflichtverletzungen des
  Rechtsvorgängers erkennt, die Haftung iSd § 15 BAO.« (`bao_haftung15`).
* **VwGH 2007/15/0100** (ECLI:AT:VWGH:2009:2007150100.X02): »Es müssen nicht alle zum Unternehmen gehörigen
  Wirtschaftsgüter übereignet werden, sondern nur jene, welche die wesentlichen Grundlagen des Unternehmens bilden und
  den Übernehmer mit der Übernahme in die Lage versetzen, das Unternehmen fortzuführen.« Ob Grundlagen übernommen
  sind, ist Eingabe.
* **VwGH 2007/15/0100** (ECLI:AT:VWGH:2009:2007150100.X05): »Die Geltendmachung einer Haftung ist in das Ermessen der
  Abgabenbehörde gestellt. Eine ermessenswidrige Inanspruchnahme des Haftenden läge etwa dann vor, wenn aushaftende
  Abgabenschulden vom Primärschuldner ohne Schwierigkeiten hätten rasch eingebracht werden können« Ermessen; nicht
  gerechnet.
* **VwGH 1604/64** (ECLI:AT:VWGH:1965:1964001604.X01): »Ein Bescheid, der eine Haftung gem § 16 BAO geltend macht, hat
  in seinem SPRUCH genau jene Wirtschaftsgüter zu bezeichnen, mit denen der "Angehörige" für Abgaben haftet, bei denen
  sich die Abgabenpflicht auf den Betrieb des Unternehmers gründet.« Bescheidinhalt; nicht gerechnet.
* **VwGH Ra 2022/15/0060** (ECLI:AT:VWGH:2023:RA2022150060.L01): »Kommt es nicht zur Einantwortung eines Erben liegt
  keine Gesamtrechtsnachfolge des Erben, sondern nur Einzelrechtsnachfolge vor« (`bao_uebergang19`).
* **VwGH Ra 2019/13/0086** (ECLI:AT:VWGH:2022:RA2019130086.L01): »Mit dem Tatbestandsmerkmal "Beendigung" knüpft § 19
  Abs. 2 BAO an das Zivilrecht an.« Die Beendigung ist Eingabe.
* **VwGH Ra 2023/13/0187** (ECLI:AT:VWGH:2024:RA2023130187.L01): »Eine Personengesellschaft des Unternehmensrechtes
  verliert ihre Parteifähigkeit erst mit ihrer Beendigung.«

## Befunde

* **Der Erwerber haftet vom 1. Jänner des Jahres vor der Übereignung bis zur Übereignung (`bao_zeitraum14_grenze`),**
  und nur so weit, wie
  er die Schulden kannte oder kennen musste und noch nicht den Wert der übernommenen Besitzposten gezahlt hat
  (`bao_haftung14_beispiele`).
* **Eine rechtzeitige Anzeige entlastet alle (`bao_anzeige_eines_genuegt`).**
* **Die Frist des § 15 läuft ab der Kenntnis, drei Monate nach § 108 BAO; solange sie läuft, ist niemand säumig
  (`bao_haftung15_beispiele`).**

**Annahmen:** Beträge in Cent, Zeiten in Tagen; welche Tage frei sind, liefert der Kalender. Der Tag der Übereignung
selbst bleibt beim Zeitraum offen (der Text nennt keine Uhrzeit). Der Tag der Anzeige ist der
Tag, an dem sie im Sinn des § 108 Abs 4 BAO wirkt (Einlangen oder Aufgabe zur Post entscheidet der Aufrufer). Ob eine
Person dem Personenkreis angehört und ob ein Unternehmen im Ganzen übereignet ist, ist Eingabe.

## Nicht modelliert

* Die Vorfassung des § 14 Abs 2 (Insolvenzverfahren, die vor dem 1. Juli 2010 eröffnet wurden).
* Wie weit die Haftung nach § 12 und die Inanspruchnahme nach § 19 Abs 1 nach bürgerlichem Recht reicht (§§ 1189 ff
  ABGB, § 128 UGB, erbrechtliche Haftung).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 12 bis 19 BAO (Gesellschafter, Organschaft, Betriebsübernahme, Anzeige beim Wegfall, Eigentümer, Verbrauchsteuer, Rechtsnachfolge) | `bao_zeitraum14_grenze`, `bao_haftung14_beispiele`, `bao_anzeige_eines_genuegt`, `bao_haftung15_beispiele`

namespace AustrianLawLean.BAO.HaftungUndNachfolge12

open AustrianLawLean.AVG.Fristen (Tag Datum Kalender kalender2026 tagNr)
open AustrianLawLean.BAO.Fristen (fristEnde)

/-! ## Gesellschafter und Organgesellschaft (§§ 12, 13) -/

/-- § 12: Persönlich haftet der Gesellschafter einer als solche abgabepflichtigen, nach bürgerlichem Recht (teil-)
    rechtsfähigen Personenvereinigung ohne eigene Rechtspersönlichkeit. Der Umfang folgt dem bürgerlichen Recht; er ist
    Eingabe.
    @key p12/t1/satz1
    @key p12/t1/satz2 -/
def bao_haftung12 (abgabepflichtig rechtsfaehig ohneRechtspersoenlichkeit : Bool) (umfangNachBuergerlichemRecht : Nat) :
    Option Nat :=
  if abgabepflichtig && rechtsfaehig && ohneRechtspersoenlichkeit then some umfangNachBuergerlichemRecht else none

/-- Alle drei Merkmale sind nötig; sonst ordnet § 12 nichts an. -/
theorem bao_haftung12_beispiele :
    bao_haftung12 true true true 90 = some 90 ∧ bao_haftung12 false true true 90 = none ∧
    bao_haftung12 true false true 90 = none ∧ bao_haftung12 true true false 90 = none := by decide

/-- § 13: Die Organgesellschaft haftet für Abgaben des beherrschenden Unternehmens, deren Abgabepflicht sich auf den
    Betrieb des beherrschten gründet. `keinEigenerWille` ist eine Wertung der Umstände. `.nein` heißt: nicht nach § 13.
    @key p13/t1 -/
def bao_haftung13 (juristischePerson : Bool) (keinEigenerWille : Grundlagen.Wertung.Wertung)
    (gruendetAufBetriebDerOrgangesellschaft : Bool) : Grundlagen.Wertung.Wertung :=
  if !juristischePerson || !gruendetAufBetriebDerOrgangesellschaft then .nein else keinEigenerWille

/-- Nur juristische Personen und nur betriebsbezogene Abgaben; die Unterordnung entscheidet die Wertung. -/
theorem bao_haftung13_beispiele :
    bao_haftung13 true .ja true = .ja ∧ bao_haftung13 true .offen true = .offen ∧ bao_haftung13 true .nein true = .nein ∧
    bao_haftung13 false .ja true = .nein ∧ bao_haftung13 true .ja false = .nein := by decide

/-! ## Betriebsübernahme (§ 14) -/

/-- Die Art des Erwerbs (§ 14 Abs 2). -/
inductive Erwerbsart where
  /-- Übereignung eines Unternehmens oder gesondert geführten Betriebs im Ganzen, ohne Ausnahme. -/
  | imGanzen
  /-- Erwerb im Zuge eines Vollstreckungsverfahrens. -/
  | vollstreckung
  /-- Erwerb aus einer Insolvenzmasse. -/
  | insolvenzmasse
  /-- Erwerb während der Überwachung durch einen Treuhänder nach dem Sanierungsplan. -/
  | sanierungsplanUeberwachung
  /-- Kein Erwerb im Ganzen. -/
  | nichtImGanzen
  deriving DecidableEq, Repr

/-- § 14 Abs 1 lit a und b: Der maßgebende Zeitraum beginnt am 1. Jänner des letzten vor der Übereignung liegenden
    Kalenderjahres. -/
def bao_beginnZeitraum (uebereignung : Datum) : Tag := tagNr (uebereignung.jahr - 1) 1 1

/-- § 14 Abs 1 lit a und b: Fällt der Tag (Zeit, auf die die Abgabe entfällt, oder Abfuhrtermin) in den Zeitraum vom
    Beginn bis zur Übereignung? Am Tag der Übereignung selbst offen; danach nicht (die Abgabe ist dann nicht mehr die des
    Veräußerers, und sie war damals noch nicht abzuführen).
    @key p14/abs1/lita
    @key p14/abs1/litb/satz1 -/
def bao_imZeitraum (uebereignung : Datum) (tag : Tag) : Grundlagen.Wertung.Wertung :=
  if tag < bao_beginnZeitraum uebereignung then .nein
  else if tag < uebereignung.toTag then .ja
  else if tag = uebereignung.toTag then .offen
  else .nein

/-- Am 1. Jänner des Vorjahres schon, am 31. Dezember davor nicht; die Übereignung am 1. Jänner ändert das Vorjahr; am Tag
    der Übereignung offen, danach nein. -/
theorem bao_zeitraum14_grenze :
    bao_imZeitraum ⟨2026, 6, 15⟩ (tagNr 2025 1 1) = .ja ∧ bao_imZeitraum ⟨2026, 6, 15⟩ (tagNr 2024 12 31) = .nein ∧
    bao_imZeitraum ⟨2027, 1, 1⟩ (tagNr 2026 1 1) = .ja ∧ bao_imZeitraum ⟨2027, 1, 1⟩ (tagNr 2025 12 31) = .nein ∧
    bao_imZeitraum ⟨2026, 6, 15⟩ (tagNr 2026 6 14) = .ja ∧ bao_imZeitraum ⟨2026, 6, 15⟩ (tagNr 2026 6 15) = .offen ∧
    bao_imZeitraum ⟨2026, 6, 15⟩ (tagNr 2026 6 16) = .nein ∧ bao_imZeitraum ⟨2026, 6, 15⟩ (tagNr 2030 1 1) = .nein := by
  decide

/-- § 14 Abs 1 mit Nachsatz und Abs 2: höchstens die Schulden des Zeitraums, die der Erwerber kannte oder kennen musste,
    und höchstens so viel, wie der Wert der Besitzposten (ohne Abzug übernommener Schulden) das schon Entrichtete
    übersteigt. Beträge in Cent.
    @key p14/abs1/satz1
    @key p14/abs1/litb/satz2
    @key p14/abs2 -/
def bao_haftung14 (art : Erwerbsart) (bekannteSchuldenImZeitraum wertBesitzposten entrichtet : Nat) : Option Nat :=
  match art with
  | .imGanzen => some (min bekannteSchuldenImZeitraum (wertBesitzposten - entrichtet))
  | _ => none

/-- Kappung am Besitzwert, abzüglich des Entrichteten; die Ausnahmen des Abs 2 lassen keine Haftung nach § 14 zu. -/
theorem bao_haftung14_beispiele :
    bao_haftung14 .imGanzen 80000 100000 0 = some 80000 ∧ bao_haftung14 .imGanzen 80000 50000 0 = some 50000 ∧
    bao_haftung14 .imGanzen 80000 100000 30000 = some 70000 ∧ bao_haftung14 .imGanzen 80000 100000 100000 = some 0 ∧
    bao_haftung14 .vollstreckung 80000 100000 0 = none ∧ bao_haftung14 .insolvenzmasse 80000 100000 0 = none ∧
    bao_haftung14 .sanierungsplanUeberwachung 80000 100000 0 = none ∧ bao_haftung14 .nichtImGanzen 80000 100000 0 = none := by
  decide

/-! ## Anzeige beim Wegfall, Erwerb oder Vertreterwechsel (§ 15) -/

/-- Wen die Anzeigepflicht trifft. -/
inductive Anzeigepflichtiger where
  /-- Abs 1: zur Verwaltung des Vermögens eines weggefallenen Abgabepflichtigen berufen (Erbe, Kurator, Liquidator). -/
  | verwalter
  /-- Abs 2: Erwerber eines Unternehmens, auf dessen Betrieb sich eine Abgabepflicht gründet. -/
  | erwerber
  /-- Abs 2: neuer gesetzlicher Vertreter. -/
  | neuerVertreter
  /-- Niemand von ihnen. -/
  | sonstige
  deriving DecidableEq, Repr

/-- Die Lage nach § 15. -/
structure Anzeigelage where
  /-- Wer anzeigen muss. -/
  person : Anzeigepflichtiger
  /-- Tag der Kenntnis vom unrichtigen, unvollständigen oder pflichtwidrig unterlassenen Erklären. -/
  kenntnis : Datum
  /-- Tag der eigenen Anzeige. -/
  anzeige : Option Tag
  /-- Ein anderer Anzeigepflichtiger hat rechtzeitig angezeigt (Abs 3). -/
  andererRechtzeitig : Bool
  deriving Repr

/-- Ausgang der Anzeigeprüfung. -/
inductive Anzeigefolge where
  /-- § 15 erfasst die Person nicht. -/
  | nichtErfasst
  /-- Rechtzeitig angezeigt, selbst oder durch einen anderen: keine Haftung. -/
  | keineHaftung
  /-- Die Frist läuft noch. -/
  | fristLaeuft
  /-- Nicht binnen drei Monaten angezeigt: Haftung für die vorenthaltenen Beträge. -/
  | haftet
  deriving DecidableEq, Repr

/-- § 15 Abs 1: letzter Tag der Anzeige, drei Monate ab Kenntnis, nach § 108 BAO mit Verschiebung. -/
def bao_anzeigefristEnde (k : Kalender) (kenntnis : Datum) : Tag := fristEnde k (.monate 3) kenntnis

/-- § 15: Haftung, wenn nicht binnen drei Monaten ab Kenntnis angezeigt wird; Abs 3 entlastet alle. `stichtag` ist der Tag
    der Beurteilung.
    @key p15/abs1
    @key p15/abs2
    @key p15/abs3 -/
def bao_haftung15 (k : Kalender) (l : Anzeigelage) (stichtag : Tag) : Anzeigefolge :=
  if l.person = .sonstige then .nichtErfasst
  else if l.andererRechtzeitig then .keineHaftung
  else
    let ende := bao_anzeigefristEnde k l.kenntnis
    match l.anzeige with
    | some t => if t ≤ ende then .keineHaftung else .haftet
    | none => if stichtag ≤ ende then .fristLaeuft else .haftet

/-- Kenntnis am 4. September 2026: Ende Freitag, 4. Dezember. Kenntnis am 5. September 2026: der 5. Dezember ist ein
    Samstag, Ende Montag, 7. Dezember. -/
theorem bao_haftung15_beispiele :
    bao_anzeigefristEnde kalender2026 ⟨2026, 9, 4⟩ = tagNr 2026 12 4 ∧
    bao_anzeigefristEnde kalender2026 ⟨2026, 9, 5⟩ = tagNr 2026 12 7 ∧
    bao_haftung15 kalender2026 ⟨.verwalter, ⟨2026, 9, 5⟩, some (tagNr 2026 12 7), false⟩ (tagNr 2026 12 26) = .keineHaftung ∧
    bao_haftung15 kalender2026 ⟨.verwalter, ⟨2026, 9, 5⟩, some (tagNr 2026 12 8), false⟩ (tagNr 2026 12 26) = .haftet ∧
    bao_haftung15 kalender2026 ⟨.erwerber, ⟨2026, 9, 5⟩, none, false⟩ (tagNr 2026 12 7) = .fristLaeuft ∧
    bao_haftung15 kalender2026 ⟨.neuerVertreter, ⟨2026, 9, 5⟩, none, false⟩ (tagNr 2026 12 8) = .haftet ∧
    bao_haftung15 kalender2026 ⟨.sonstige, ⟨2026, 9, 5⟩, none, false⟩ (tagNr 2026 12 26) = .nichtErfasst := by
  decide

/-- § 15 Abs 3: Hat ein anderer rechtzeitig angezeigt, haftet niemand mehr, gleich wann und ob man selbst anzeigt. -/
theorem bao_anzeige_eines_genuegt (k : Kalender) (kenntnis : Datum) (a : Option Tag) (s : Tag) :
    bao_haftung15 k ⟨.verwalter, kenntnis, a, true⟩ s = .keineHaftung := by
  simp [bao_haftung15]

/-! ## Eigentümer von Wirtschaftsgütern und Verbrauchsteuer (§§ 16, 17) -/

/-- § 16 Satz 2: wesentlich beteiligt ist, wer zu mehr als einem Viertel am Kapital beteiligt ist. Anteil und Kapital in
    Cent.
    @key p16/t1/satz2 -/
def bao_wesentlichBeteiligt (anteil kapital : Nat) : Bool := decide (kapital < 4 * anteil)

/-- Ergebnis nach § 16. -/
inductive Eigentuemerhaftung where
  /-- Der Eigentümer haftet mit den betrieblich dienenden Gütern. -/
  | haftetMitDenGuetern
  /-- § 16 ordnet keine Haftung an (andere Haftungen bleiben unberührt, § 18). -/
  | nichtNachDieserBestimmung
  /-- Die Angaben zum Kapital passen nicht. -/
  | unmoeglicheAngaben
  deriving DecidableEq, Repr

/-- § 16 Satz 1: Der Eigentümer haftet mit den betrieblich dienenden Gütern, wenn der Unternehmer eine Körperschaft ist, er
    nicht selbst der Unternehmer, aber wesentlich an ihr beteiligt ist. Anteil und Kapital in Cent.
    @key p16/t1/satz1 -/
def bao_haftung16 (dientGewerbeOderLandwirtschaft unternehmerIstKoerperschaft eigentuemerIstUnternehmer : Bool)
    (anteil kapital : Nat) : Eigentuemerhaftung :=
  if kapital = 0 ∨ kapital < anteil then .unmoeglicheAngaben
  else if dientGewerbeOderLandwirtschaft && unternehmerIstKoerperschaft && !eigentuemerIstUnternehmer &&
      bao_wesentlichBeteiligt anteil kapital then .haftetMitDenGuetern
  else .nichtNachDieserBestimmung

/-- Genau ein Viertel genügt nicht, ein Cent mehr genügt; ohne Körperschaft und für den Unternehmer selbst nicht. -/
theorem bao_haftung16_beispiele :
    bao_haftung16 true true false 25 100 = .nichtNachDieserBestimmung ∧
    bao_haftung16 true true false 26 100 = .haftetMitDenGuetern ∧
    bao_haftung16 false true false 26 100 = .nichtNachDieserBestimmung ∧
    bao_haftung16 true false false 26 100 = .nichtNachDieserBestimmung ∧
    bao_haftung16 true true true 26 100 = .nichtNachDieserBestimmung ∧
    bao_haftung16 true true false 100 100 = .haftetMitDenGuetern ∧
    bao_haftung16 true true false 101 100 = .unmoeglicheAngaben ∧
    bao_haftung16 true true false 0 0 = .unmoeglicheAngaben := by decide

/-- § 17: Die Gegenstände haften vom Entstehen des Abgabenanspruchs bis zum Erlöschen (`.nein`: nicht nach § 17). Am Tag des Erlöschens selbst
    lässt das Modell die Uhrzeit offen.
    @key p17/t1/satz1
    @key p17/t1/satz2 -/
def bao_sachhaftung17 (verbrauchsteuerpflichtig : Bool) (entstehung : Tag) (erloeschen : Option Tag) (tag : Tag) :
    Grundlagen.Wertung.Wertung :=
  if !verbrauchsteuerpflichtig || tag < entstehung then .nein
  else match erloeschen with
    | none => .ja
    | some e => if tag < e then .ja else if tag = e then .offen else .nein

/-- Vor dem Entstehen nicht, ab dem Entstehen ja, nach dem Erlöschen nicht. -/
theorem bao_sachhaftung17_beispiele :
    bao_sachhaftung17 true 10 (some 20) 9 = .nein ∧ bao_sachhaftung17 true 10 (some 20) 10 = .ja ∧
    bao_sachhaftung17 true 10 (some 20) 19 = .ja ∧ bao_sachhaftung17 true 10 (some 20) 20 = .offen ∧
    bao_sachhaftung17 true 10 (some 20) 21 = .nein ∧ bao_sachhaftung17 true 10 none 99 = .ja ∧
    bao_sachhaftung17 false 10 none 99 = .nein := by decide

/-! ## Rechtsnachfolge (§§ 18, 19)

@nicht-modelliert p18/t1: Öffnungsklausel für Haftungen anderer Abgabenvorschriften, ohne eigene Rechtsfolge. -/

/-- Der Vorgang. -/
inductive Nachfolgevorgang where
  /-- Gesamtrechtsnachfolge (etwa Erbgang, Verschmelzung). -/
  | gesamtrechtsnachfolge
  /-- Beendigung einer Personenvereinigung ohne eigene Rechtspersönlichkeit. -/
  | beendigungPersonenvereinigung
  /-- Einzelrechtsnachfolge. -/
  | einzelrechtsnachfolge
  deriving DecidableEq, Repr

/-- Auf wen die abgabenrechtlichen Rechte und Pflichten übergehen. -/
inductive Uebergang where
  /-- Auf den Gesamtrechtsnachfolger. -/
  | rechtsnachfolger
  /-- Auf die zuletzt beteiligt gewesenen Gesellschafter oder Mitglieder. -/
  | letzteGesellschafter
  deriving DecidableEq, Repr

/-- § 19 Abs 1 und 2: Wohin die Rechte und Pflichten übergehen; zur Einzelrechtsnachfolge sagt § 19 nichts.
    @key p19/abs1/satz1
    @key p19/abs2/satz1 -/
def bao_uebergang19 : Nachfolgevorgang → Option Uebergang
  | .gesamtrechtsnachfolge => some .rechtsnachfolger
  | .beendigungPersonenvereinigung => some .letzteGesellschafter
  | .einzelrechtsnachfolge => none

/-- Die drei Vorgänge. -/
theorem bao_uebergang19_faelle :
    bao_uebergang19 .gesamtrechtsnachfolge = some .rechtsnachfolger ∧
    bao_uebergang19 .beendigungPersonenvereinigung = some .letzteGesellschafter ∧
    bao_uebergang19 .einzelrechtsnachfolge = none := by decide

/-- § 19 Abs 1 Satz 2 und Abs 2 Satz 2: Der Umfang der Inanspruchnahme folgt beim Gesamtrechtsnachfolger dem bürgerlichen
    Recht; bei den ehemaligen Gesellschaftern bleibt er, wie er vorher war. Beträge sind Eingaben.
    @key p19/abs1/satz2
    @key p19/abs2/satz2 -/
def bao_umfang19 (v : Nachfolgevorgang) (nachBuergerlichemRecht bisherAlsGesellschafter : Nat) : Option Nat :=
  match v with
  | .gesamtrechtsnachfolge => some nachBuergerlichemRecht
  | .beendigungPersonenvereinigung => some bisherAlsGesellschafter
  | .einzelrechtsnachfolge => none

/-- Zwei Maßstäbe, keiner für die Einzelrechtsnachfolge. -/
theorem bao_umfang19_beispiele :
    bao_umfang19 .gesamtrechtsnachfolge 40 70 = some 40 ∧ bao_umfang19 .beendigungPersonenvereinigung 40 70 = some 70 ∧
    bao_umfang19 .einzelrechtsnachfolge 40 70 = none := by decide

end AustrianLawLean.BAO.HaftungUndNachfolge12

import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.WRG.Erloeschen28

/-!
# Zwangsrechte: Duldung, Dienstbarkeit, Enteignung (§§ 60 bis 69 WRG)

Fassung: RIS, geltende Fassung vom 26. Dezember 2026, CC BY 4.0, WRG (Gesetzesnummer `10010290`): § 60 (`NOR40050962`), § 61 (`NOR40044145`), § 62 (`NOR12141189`), § 63 (`NOR40011106`), § 64 (`NOR12141191`), § 66 (`NOR12141192`), § 67 (`NOR12141193`), § 68 (`NOR12141194`), § 69 (`NOR12141195`). § 65 steht nicht in der geltenden Fassung.

Zitate:
* **§ 60 WRG:**
  * § 60 Abs 1 Satz 1: „Zwangsrechte im Sinne dieses Abschnittes sind:“
  * § 60 Abs 1 lit a: „die Öffentlicherklärung von Privatgewässern (§ 61);“
  * § 60 Abs 1 lit b: „die Verpflichtung zur Duldung von Vorarbeiten (§ 62);“
  * § 60 Abs 1 lit c: „die Enteignung (§§ 63 bis 70);“
  * § 60 Abs 1 lit d: „die Benutzungsbefugnisse nach den §§ 71 und 72.“
  * § 60 Abs 2: „Diese Maßnahmen sind nur gegen angemessene Entschädigung (§ 117) und nur dann zulässig, wenn eine gütliche Übereinkunft zwischen den Beteiligten nicht erzielt werden kann.“
  * § 60 Abs 3 Satz 1: „Zwangsrechte nach Abs. 1 lit. a bis c, werden durch Bescheid der Wasserrechtsbehörde begründet.“
  * § 60 Abs 3 Satz 2: „Sie binden den jeweiligen Eigentümer der belasteten Liegenschaft und bilden keinen Ersitzungs- oder Verjährungstitel.“
  * § 60 Abs 4: „Bei Liegenschaften und Rechten, die Zwecken dienen, für die nach einem anderen Bundesgesetz ein Enteignungsrecht besteht, sind die im Abs. 1 bezeichneten Maßnahmen nur im Einvernehmen mit den für jene Zwecke sachlich zuständigen Behörden zulässig.“
* **§ 61 WRG:**
  * § 61 Abs 1: „Die im § 2 Abs. 2 und § 3 Abs. 1 lit. d und e genannten Privatgewässer können mit Zustimmung des Bundesministers für Land- und Forstwirtschaft, Umwelt und Wasserwirtschaft zu öffentlichen Gewässern erklärt werden, wenn wichtige öffentliche Interessen es erfordern.“
  * § 61 Abs 2: „Interessenten, denen aus der Öffentlicherklärung ein erheblicher Vorteil erwächst, können verhalten werden, zu der nach § 60 Abs. 2 zu leistenden Entschädigung einen entsprechenden Beitrag zu leisten (§ 117).“
* **§ 62 WRG:**
  * § 62 Abs 1: „Erfordert die Projektierung oder Ausführung von Wasseranlagen Vorarbeiten oder Bauhilfseinrichtungen auf fremdem Grund und will der Grundeigentümer deren Vornahme nicht gestatten, so kann ihn auf Antrag des Unternehmens die Wasserrechtsbehörde nach Abwägung der beiderseitigen Interessen zur Duldung verpflichten; sie hat aber gleichzeitig für die Durchführung dieser Arbeiten eine angemessene Frist festzusetzen.“
  * § 62 Abs 2 Satz 1: „Für die durch die Vorarbeiten verursachten vermögensrechtlichen Nachteile hat der Unternehmer Ersatz zu leisten (§ 117).“
  * § 62 Abs 2 Satz 2: „Ansprüche können jederzeit, längstens aber drei Monate nach dem Tage geltend gemacht werden, an dem der Unternehmer dem Betroffenen die Beendigung der Vorarbeiten nachweislich bekanntgegeben hat.“
  * § 62 Abs 3: „Die Wasserrechtsbehörde kann die Auferlegung einer Verpflichtung nach Abs. 1 von einer Sicherheitsleistung abhängig machen.“
* **§ 63 WRG:**
  * § 63 Satz 1: „Um die nutzbringende Verwendung der Gewässer zu fördern, um ihren schädlichen Wirkungen zu begegnen, zur geordneten Beseitigung von Abwässern und zum Schutz der Gewässer kann die Wasserrechtsbehörde in dem Maße als erforderlich“
  * § 63 lit a: „Dienstbarkeiten begründen, die den Zugang zu einem öffentlichen Gewässer eröffnen oder erheblich erleichtern;“
  * § 63 lit b: „für Wasserbauvorhaben, deren Errichtung, Erhaltung oder Betrieb im Vergleich zu den Nachteilen von Zwangsrechten überwiegende Vorteile im allgemeinen Interesse erwarten läßt, die notwendigen Dienstbarkeiten einräumen oder entgegenstehende dingliche Rechte einschließlich Nutzungsrechte im Sinne des Grundsatzgesetzes 1951 über die Behandlung der Wald- und Weidenutzungsrechte sowie besonderer Felddienstbarkeiten, BGBl. Nr. 103, einschränken oder aufheben, damit die genehmigte Anlage mit den zu ihr gehörigen Werken und Vorrichtungen hergestellt, betrieben und erhalten sowie der Vorschreibung sonstiger Maßnahmen entsprochen werden kann;“
  * § 63 lit c: „Liegenschaften und Bauwerke, ferner Werke, Leitungen und Anlagen aller Art ganz oder teilweise enteignen, wenn in den Fällen der unter lit. b bezeichneten Art die Einräumung einer Dienstbarkeit nicht ausreichen würde;“
  * § 63 lit d: „wesentliche Veränderungen der Grundwasserverhältnisse gestatten, wenn diese sonst nur durch unverhältnismäßige Aufwendungen vermieden werden könnten und die Voraussetzungen von lit. b zutreffen.“
* **§ 64 WRG:**
  * § 64 Abs 1 Satz 1: „Zu den im Eingange des § 63 bezeichneten Zwecken kann die Wasserrechtsbehörde in dem Maß als erforderlich“
  * § 64 Abs 1 lit a: „die Benutzung eines Privatgewässers insoweit es für den Nutzungsberechtigten (§ 5 Abs. 2) entbehrlich ist, einem anderen einräumen oder eine Verlegung oder Beseitigung gestatten;“
  * § 64 Abs 1 lit b: „einer Gemeinde, Ortschaft, Wassergenossenschaft oder einzelnen Ansiedlung, die an dem für den Haus- und Wirtschaftsbedarf oder für öffentliche Zwecke notwendigen Wasser dauernd Mangel leidet und diesen sonst nur mit unverhältnismäßigen Aufwendungen beheben könnte, die Benutzung eines fremden Privatgewässers gestatten, soweit hiedurch der Bedarf des Benutzungsberechtigten für die gleichen Zwecke nicht gefährdet wird;“
  * § 64 Abs 1 lit c: „bestehende Wasserrechte und Wassernutzungen, einschließlich der dazugehörigen Anlagen, ganz oder teilweise enteignen, wenn die geplante Wasseranlage sonst nicht oder nur mit unverhältnismäßigen Aufwendungen ausgeführt werden könnte und ih gegenüber der zu enteignenden Wasserberechtigung eine unzweifelhaft höhere Bedeutung zukommt;“
  * § 64 Abs 1 lit d: „die Verlegung von Bringungs- und Leitungsanlagen, Seilaufzügen u. dgl. gestatten, wenn es ohne Gefährdung ihres Zweckes möglich ist.“
  * § 64 Abs 2: „Die Wasserrechtsbehörde kann die Verlegung oder Beseitigung fremder Privatgewässer auch aus städtebaulichen Gründen gestatten, soweit nicht wasserwirtschaftliche Bedenken entgegenstehen.“
  * § 64 Abs 3: „Liegen einander widerstreitende Enteignungsansprüche nach Abs. 1 lit. b vor und können nicht sämtliche Ansprüche Berücksichtigung finden, so gebührt dem nächstgelegenen Bewerber der Vorzug, wenn nicht besondere Umstände eine andere Regelung rechtfertigen.“
  * § 64 Abs 4: „Jede nach diesem Bundesgesetze stattfindende Enteignung eines Wasserrechtes zugunsten einer neuen Anlage hat zur Folge, daß das betroffene Recht nach Maßgabe der Enteignung mit Ausführung der neuen Anlage erlischt.“
* **§ 66 WRG:**
  * § 66 Abs 1: „In wasserarmen Gebieten ist bei Enteignung von Wasserrechten und Nutzungen nicht nur auf den unmittelbaren Wasserbedarf des betroffenen landwirtschaftlichen Betriebes, sondern auch auf benachbarte Betriebe Rücksicht zu nehmen.“
  * § 66 Abs 2: „Ferner kann die Pflicht der Triebwerksbesitzer zur Wasserabgabe über den im § 20 bezeichneten Umfang hinaus erweitert werden, wenn dies notwendig ist, um empfindliche Dürreschäden zu verhüten.“
  * § 66 Abs 3 Satz 1: „Bei offensichtlicher Wasserverschwendung durch Bodenbewässerungsanlagen kann die Wasserrechtsbehörde das Maß der Wasserbenutzung entsprechend herabsetzen.“
  * § 66 Abs 3 Satz 2: „Handelt es sich um Anlagen, deren Errichtung aus öffentlichen Mitteln gefördert wurde, so ist die Stellungnahme der Wasserbauverwaltung einzuholen.“
* **§ 67 WRG:**
  * § 67 Abs 1: „Können durch zweckmäßige Änderung bestehender Anlagen und Vorrichtungen die von einer Enteignung betroffenen Rechte, Nutzungen und Gewässer (§§ 63 und 64) ohne unverhältnismäßigen Aufwand ganz oder teilweise erhalten bleiben, so hat die Wasserrechtsbehörde auf Antrag des zu Enteignenden an Stelle der Enteignung die Durchführung dieser Änderungen sowie den allfälligen Mehraufwand an Betriebs- und Erhaltungskosten dem Enteignungswerber aufzuerlegen.“
  * § 67 Abs 2: „Bei Enteignung von Wasserversorgungsanlagen einschließlich von Nutzungen am Grundwasser hat der Enteignungswerber Wasser von mindestens gleich guter Beschaffenheit unter wirtschaftlich nicht ungünstigeren Bedingungen zur Verfügung zu stellen.“
* **§ 68 WRG:**
  * § 68: „Dem Eigentümer eines mit der Dienstbarkeit der Wasserleitung belasteten Grundstückes ist die Mitbenutzung gegen einen angemessenen Beitrag (§ 117) zu den Herstellungs- und Erhaltungskosten insoweit zu gestatten, als hiedurch der Zweck der Anlage nicht erheblich beeinträchtigt oder gefährdet wird.“
* **§ 69 WRG:**
  * § 69 Abs 1: „Wer die Einräumung einer Grunddienstbarkeit, die Benutzung, Verlegung oder Beseitigung eines Privatgewässers oder die Gestattung einer wesentlichen Veränderung des Grundwasserstandes (§ 63 lit. d) begehrt, ist auf Antrag des Grundeigentümers zur Einlösung der betroffenen Grundflächen zu verpflichten.“
  * § 69 Abs 2: „Wäre der nach einer Grundeinlösung oder Grundabtretung verbleibende Rest eines Grundstückes oder einer Liegenschaft nicht mehr zweckmäßig nutzbar, so ist auf Verlangen des Eigentümers das ganze Grundstück oder die ganze Liegenschaft einzulösen.“
  * § 69 Abs 3 Satz 1: „In gleicher Weise sind Wasserbenutzungsanlagen und die von ihnen unmittelbar abhängigen Betriebe und Einrichtungen, ferner Bauwerke insoweit einzulösen, als deren zweckmäßige Benutzbarkeit durch eine Enteignung nach den §§ 63 und 64 verlorenginge.“
  * § 69 Abs 3 Satz 2: „Die Pflicht zur Einlösung entfällt, wenn ein vollwertiger Ersatz für die enteignete Wassernutzung angeboten und ohne hinreichenden Grund abgelehnt wird.“
  * § 69 Abs 4: „In allen diesen Fällen ist die Entschädigung bei Abgang einer gütlichen Übereinkunft nach § 117 zu bestimmen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 26. Dezember 2026.

* **§ 60 Abs 2 und § 19, VwGH Ra 2022/07/0069** (14. 3. 2024, `ECLI:AT:VWGH:2024:RA2022070069.L02`): »Zu diesen Grundsätzen des Enteignungsrechtes zählt das Prinzip des Vorranges von vertraglicher Einigung vor der Anwendung des subsidiären Instruments der Enteignung.« Zwangsrechte nur, wenn keine gütliche Übereinkunft erzielt werden kann (`nach60Erfuellt`).
* **§ 60 Abs 3 und § 64, VwGH Ro 2025/07/0006** (22. 4. 2026, `ECLI:AT:VWGH:2026:RO2025070006.J08`): »Nach § 60 Abs. 3 WRG 1959 erfolgt die Einräumung von Zwangsrechten nach Abs. 1 lit. a bis c - somit auch der Enteignung von Privatgewässern nach § 64 Abs. 1 WRG 1959 - mit Bescheid. Bei dem Bescheid handelt es sich um einen konstitutiven Akt, durch den das Zwangsrecht begründet wird (VwGH 16.11.2017, Ra 2017/07/0042 bis 0050).« Zu `brauchtBescheid`.
* **§§ 60 ff, OGH RS0112643** (`ECLI:AT:OGH0002:1999:RS0112643`): »Die Einräumung von Zwangsrechten gegen Dritte nach den §§ 60 ff WRG setzt ein öffentliches Interesse an der Verwirklichung des beantragten Wasserbauvorhabens voraus.« Dieses Interesse ist hier in den Wertungen des § 63 enthalten, nicht als eigene Bedingung.
* **§§ 60 ff und § 15, OGH RS0129005** (`ECLI:AT:OGH0002:2013:RS0129005`): »§ 15 WRG räumt dem Fischereiberechtigten eigenständige Rechte ein, die nicht durch Zwangsmaßnahmen im Sinne der §§ 60 ff WRG überwunden werden müssen.« Derselbe Rechtssatz sagt weiter: »Sie sind für Nachteile aus einem wasserrechtlich bewilligungspflichtigen Vorhaben unabhängig davon zu entschädigen, ob damit auch eine Zwangsmaßnahme verbunden ist«. Die Entschädigung ist hier nicht gerechnet.
* **§ 62 und § 72, OGH RS0082662** (`ECLI:AT:OGH0002:1973:RS0082662`): »Der Wasserbauunternehmer ist nur dann gehalten, sich im Sinne des § 62 WRG an die Wasserrechtsbehörde zu wenden, wenn ihm nicht die unmittelbar durch das Gesetz eingeräumte Benutzungsbefugnis des § 72 WRG zustatten kommt.« § 72 deckt die Ausführung und Instandhaltung, § 62 auch die Projektierung (siehe `ErloeschenBetreten70`).
* **§ 63 und § 64, VwGH Ra 2020/07/0068** (26. 1. 2023, `ECLI:AT:VWGH:2023:RA2020070068.L11`): zur Enteignung nach § 64 Abs 1 lit c braucht es eine Interessenabwägung (»unzweifelhaft höhere Bedeutung«). Zu `massnahmeNach64`.

## Befunde

* **Befund in Alltagssprache (`wrg_nach60_nur_ohne_einigung`):** Gegen Sie gibt es ein Zwangsrecht nur, wenn man sich nicht gütlich einigen kann, und nur gegen Entschädigung.
* **Befund in Alltagssprache (`wrg_enteignung_erst_wenn_dienstbarkeit_nicht_reicht`):** Eigentum wird nur genommen, wenn ein bloßes Nutzungsrecht nicht reicht.
* **Vorarbeiten (`wrg_vorarbeiten_ohne_bekanntgabe`):** Solange Ihnen das Ende der Vorarbeiten nicht nachweislich bekanntgegeben wurde, läuft die Frist von drei Monaten nicht.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* § 60 Abs 3 Satz 1 nennt den Bescheid nur für lit a bis c. Zu den Befugnissen nach §§ 71 und 72 (lit d) schweigt er; `brauchtBescheid` antwortet dort `offen`.

## Weitere Wege zur Dienstbarkeit

§ 111 Abs 4 WRG (nicht in diesem Modul, gerechnet in Paket 6): Nimmt die bewilligte Anlage fremden Grund nur in unerheblichem Ausmaß in Anspruch, erhebt der Grundeigentümer keine Einwendung, stellt weder er noch der Bewilligungswerber einen Antrag auf ausdrückliche Einräumung einer Dienstbarkeit nach § 63 lit b und ist nichts ausdrücklich vereinbart, gilt die Dienstbarkeit mit der Bewilligung als eingeräumt. Entschädigung dafür ist binnen Jahresfrist nach Fertigstellung der Anlage geltend zu machen. Die §§ 60 bis 69 sind also nicht der einzige Weg zu einer dauernden Nutzung fremden Grundes.

## Annahmen

* Ob eine Frist des WRG eine materielle oder eine verfahrensrechtliche ist, hat keine der gelesenen Entscheidungen geklärt. `fristgerecht` sagt `ja` nur, wenn die Eingabe auch ohne Postlauf rechtzeitig ist, und `offen`, wenn nur die Aufgabe zur Post rechtzeitig war. Das Ende verschiebt sich wegen Samstag, Sonntag und Feiertag nach Art 5 EuFrÜb oder § 33 Abs 2 AVG; wo die beiden sich unterscheiden, ist das Ergebnis `offen`.
* Fällt ein Fristlauf in die Zeit vom 22. März bis 30. April 2020 und wäre er sonst versäumt, ist das Ergebnis `offen`: Die Sonderregeln dieser Zeit sind nicht gerechnet.
* Für Fristen, die vor dem 1. Jänner 2000 beginnen, ist das Ergebnis `offen`, ebenso für unmögliche Eingaben (Einlangen vor Fristbeginn oder vor der Aufgabe zur Post). Bei § 62 Abs 2 Satz 2 darf der Anspruch auch vor der Bekanntgabe eingebracht werden („jederzeit“).
* Die Zustimmung des Bundesministers, die wichtigen öffentlichen Interessen, die Abwägungen der §§ 62 bis 64 und alle „unverhältnismäßig“, „wesentlich“ und „erheblich“ sind Wertungen und kommen als Eingabe.
* Nach § 62 Abs 1 setzt die Behörde gleichzeitig eine Frist für die Vorarbeiten. Dauer und Angemessenheit dieser Frist werden nicht gerechnet.

## Nicht modelliert

* @nicht-modelliert p60/abs1/satz1: Einleitungssatz der Aufzählung
* @nicht-modelliert p60/abs3/satz2: Wirkung des Bescheides (Bindung des jeweiligen Eigentümers, kein Ersitzungs- oder Verjährungstitel); keine Rechnung
* @nicht-modelliert p62/abs3: Ermessen der Behörde (Sicherheitsleistung) ohne eigene Voraussetzung
* @nicht-modelliert p69/abs4: Verweis auf das Entschädigungsverfahren des § 117
* Höhe der Entschädigungen und Beiträge (§ 117) und das Verfahren.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 60 bis 69 WRG: Zwangsrechte nur gegen Entschädigung und ohne Einigung, Dienstbarkeit vor Enteignung, Vorarbeiten, Einlösung; gemeinsame Fristfunktion | `wrg_nach60_nur_ohne_einigung`, `wrg_enteignung_erst_wenn_dienstbarkeit_nicht_reicht`, `wrg_vorarbeiten_ohne_bekanntgabe`

namespace AustrianLawLean.WRG.Zwangsrechte60

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Gemeinsame Frist -/

/-- Berührt eine Frist von `beginn` bis `ende` die Zeit vom 22. März bis 30. April 2020? -/
def beruehrtFruehjahr2020 (beginn ende : Datum) : Bool :=
  Datum.le beginn ⟨2020, 4, 30⟩ && Datum.le ⟨2020, 3, 22⟩ ende

/-- Vor diesem Tag rechnet das Modell keine Frist: Die Datumsrechnung der Grundlagen beginnt mit dem Jahr 2000. -/
def fristAb : Datum := ⟨2000, 1, 1⟩

/-- Rechtzeitigkeit einer Geltendmachung bei der Behörde. `ende`: rechnerisches Ende, `eingelangt`: Tag des Einlangens, `zurPost`: Tag der Aufgabe zur Post, wenn per Post eingebracht.
    `offen`, wenn die Frist vor 2000 beginnt, wenn die Eingaben unmöglich sind (Einlangen oder Postaufgabe vor dem Beginn, Einlangen vor der Aufgabe), wenn nur der Postlauf hilft, wenn das Frühjahr 2020 berührt ist
    oder wenn Wochenend- und Feiertagsregeln verschieden ausgehen. -/
def fristgerecht (beginn ende eingelangt : Datum) (zurPost : Option Datum) : Wertung :=
  if Datum.lt beginn fristAb then .offen
  else if Datum.lt eingelangt beginn || (zurPost.map (fun d => Datum.lt d beginn || Datum.lt eingelangt d)).getD false then .offen
  else match Fristende.rechtzeitigAvgOderArt5 ende eingelangt with
  | .ja => .ja
  | .offen => .offen
  | .nein =>
    let post := match zurPost with
      | some d => Fristende.rechtzeitigAvgOderArt5 ende d
      | none => .nein
    if post = .nein && !beruehrtFruehjahr2020 beginn ende then .nein else .offen

/-! ## § 60: Arten und gemeinsame Bedingungen -/

/-- Die vier Zwangsrechte des § 60 Abs 1. -/
inductive Zwangsrecht where
  | oeffentlicherklaerung
  | vorarbeiten
  | enteignung
  | benutzungsbefugnis
  deriving DecidableEq, Repr

/-- § 60 Abs 3 Satz 1: Wird das Recht durch Bescheid begründet? lit a bis c ja; zu den Benutzungsbefugnissen nach §§ 71 und 72 (lit d) schweigt der Satz (`offen`).
    @key p60/abs1/lita
    @key p60/abs1/litb
    @key p60/abs1/litc
    @key p60/abs1/litd
    @key p60/abs3/satz1 -/
def brauchtBescheid : Zwangsrecht → Wertung
  | .oeffentlicherklaerung => .ja
  | .vorarbeiten => .ja
  | .enteignung => .ja
  | .benutzungsbefugnis => .offen

/-- § 60 Abs 2 und 4: Sind die gemeinsamen Bedingungen aller Zwangsrechte erfüllt? `einigungErzielbar`: kann eine gütliche Übereinkunft erzielt werden; `entschaedigung`: angemessene Entschädigung ist
    vorgesehen; `andererEnteignungszweck`: die Liegenschaft dient Zwecken, für die ein anderes Bundesgesetz ein Enteignungsrecht gibt; `einvernehmen`: mit den dafür zuständigen Behörden.
    @key p60/abs2
    @key p60/abs4 -/
def nach60Erfuellt (einigungErzielbar : Wertung) (entschaedigung andererEnteignungszweck einvernehmen : Bool) : Wertung :=
  einigungErzielbar.nicht.und (Wertung.ofBool (entschaedigung && (!andererEnteignungszweck || einvernehmen)))

/-! ## §§ 61 und 62 -/

/-- § 61 Abs 1: Darf ein Privatgewässer für öffentlich erklärt werden (Ermessen)? `gewaesserDerAufgezaehlten`: eines der in § 2 Abs 2 und § 3 Abs 1 lit d und e genannten.
    @key p61/abs1 -/
def oeffentlicherklaerungZulaessig (nach60 : Wertung) (gewaesserDerAufgezaehlten zustimmungMinister : Bool) (wichtigeInteressen : Wertung) : Wertung :=
  nach60.und ((Wertung.ofBool (gewaesserDerAufgezaehlten && zustimmungMinister)).und wichtigeInteressen)

/-- § 61 Abs 2: Kann jemand zu einem Beitrag zur Entschädigung verhalten werden?
    @key p61/abs2 -/
def beitragNach61Abs2Moeglich (interessent : Bool) (erheblicherVorteil : Wertung) : Wertung :=
  (Wertung.ofBool interessent).und erheblicherVorteil

/-- § 62 Abs 1: Darf die Behörde den Grundeigentümer zur Duldung von Vorarbeiten verpflichten?
    @key p62/abs1 -/
def duldungVorarbeiten (nach60 : Wertung) (erforderlich eigentuemerGestattet antragDesUnternehmens : Bool) (abwaegungFuerUnternehmen : Wertung) : Wertung :=
  nach60.und ((Wertung.ofBool (erforderlich && !eigentuemerGestattet && antragDesUnternehmens)).und abwaegungFuerUnternehmen)

/-- § 62 Abs 2 Satz 2: Sind Ersatzansprüche wegen der Vorarbeiten rechtzeitig? `bekanntgabe`: Tag, an dem der Unternehmer die Beendigung nachweislich bekanntgegeben hat; ohne sie läuft die Frist nicht.
    Ansprüche können „jederzeit“ erhoben werden, also auch vor der Bekanntgabe. Eine Postaufgabe nach dem Einlangen ist unmöglich (`offen`).
    @key p62/abs2/satz2 -/
def vorarbeitenFrist (bekanntgabe : Option Datum) (eingelangt : Datum) (zurPost : Option Datum) : Wertung :=
  if (zurPost.map (fun d => Datum.lt eingelangt d)).getD false then .offen
  else match bekanntgabe with
    | none => .ja
    | some b => if Datum.lt eingelangt b then .ja
        else fristgerecht b (Datum.plusMonate b 3) eingelangt (zurPost.map (fun d => if Datum.lt d b then b else d))

/-- § 62 Abs 2: Besteht der Ersatzanspruch noch? Ersetzt werden vermögensrechtliche Nachteile aus den Vorarbeiten, rechtzeitig geltend gemacht.
    @key p62/abs2/satz1 -/
def vorarbeitenErsatz (durchVorarbeiten vermoegensrechtlich : Bool) (bekanntgabe : Option Datum) (eingelangt : Datum) (zurPost : Option Datum) : Wertung :=
  (Wertung.ofBool (durchVorarbeiten && vermoegensrechtlich)).und (vorarbeitenFrist bekanntgabe eingelangt zurPost)

/-! ## § 63: Dienstbarkeit und Enteignung -/

/-- Die vier Buchstaben des § 63. -/
inductive Lit63 where
  | a | b | c | d
  deriving DecidableEq, Repr

/-- Die Lage für §§ 63 und 64. -/
structure Lage63 where
  /-- Zweck nach dem Eingang: Nutzung der Gewässer, Abwehr ihrer schädlichen Wirkungen, Abwasserbeseitigung oder Gewässerschutz. -/
  zweckNachEingang : Bool
  /-- „in dem Maße als erforderlich“. -/
  erforderlich : Wertung
  /-- lit a: Zugang zu einem öffentlichen Gewässer eröffnet oder erheblich erleichtert. -/
  zugangZuOeffentlichemGewaesser : Wertung
  /-- lit b: ein Wasserbauvorhaben mit genehmigter Anlage. -/
  wasserbauvorhaben : Bool
  /-- lit b: die Vorteile im allgemeinen Interesse überwiegen die Nachteile der Zwangsrechte. -/
  vorteileUeberwiegen : Wertung
  /-- lit c: eine Dienstbarkeit würde ausreichen. -/
  dienstbarkeitGenuegt : Wertung
  /-- lit d: die Veränderung wäre sonst nur unverhältnismäßig aufwendig zu vermeiden. -/
  andernfallsUnverhaeltnismaessig : Wertung
  deriving DecidableEq, Repr

/-- Der Eingang des § 63 und des § 64 Abs 1. -/
def eingang63 (x : Lage63) : Wertung := (Wertung.ofBool x.zweckNachEingang).und x.erforderlich

/-- lit b: Wasserbauvorhaben mit überwiegenden Vorteilen. -/
def fallLitB (x : Lage63) : Wertung := (Wertung.ofBool x.wasserbauvorhaben).und x.vorteileUeberwiegen

/-- § 63: Sind die Voraussetzungen der Maßnahme nach lit a bis d erfüllt (die Behörde „kann“)? `nach60`: `nach60Erfuellt`.
    Die Enteignung (lit c) setzt voraus, dass eine Dienstbarkeit nicht ausreicht.
    @key p63/t1/satz1
    @key p63/lita
    @key p63/litb
    @key p63/litc
    @key p63/litd -/
def massnahmeNach63 (nach60 : Wertung) (l : Lit63) (x : Lage63) : Wertung :=
  nach60.und ((eingang63 x).und (match l with
    | .a => x.zugangZuOeffentlichemGewaesser
    | .b => fallLitB x
    | .c => (fallLitB x).und x.dienstbarkeitGenuegt.nicht
    | .d => x.andernfallsUnverhaeltnismaessig.und (fallLitB x)))

/-! ## § 64: besondere Enteignungsfälle -/

/-- § 64 Abs 1 lit a bis d. -/
inductive Lit64 where
  | a | b | c | d
  deriving DecidableEq, Repr

/-- Die Lage für § 64 Abs 1. -/
structure Lage64 where
  /-- lit a: das Privatgewässer ist für den Nutzungsberechtigten entbehrlich. -/
  entbehrlich : Wertung
  /-- lit b: Antragsteller ist Gemeinde, Ortschaft, Wassergenossenschaft oder einzelne Ansiedlung. -/
  berechtigterBewerber : Bool
  /-- lit b: dauernder Mangel an Wasser für Haus- und Wirtschaftsbedarf oder öffentliche Zwecke. -/
  dauernderMangel : Wertung
  /-- lit b: der Mangel wäre sonst nur unverhältnismäßig aufwendig zu beheben. -/
  mangelSonstUnverhaeltnismaessig : Wertung
  /-- lit b: der Bedarf des Berechtigten für die gleichen Zwecke wird gefährdet. -/
  bedarfGefaehrdet : Wertung
  /-- lit c: die Anlage kann sonst nicht oder nur unverhältnismäßig aufwendig ausgeführt werden. -/
  sonstNichtAusfuehrbar : Wertung
  /-- lit c: der neuen Anlage kommt eine unzweifelhaft höhere Bedeutung zu. -/
  unzweifelhaftHoehereBedeutung : Wertung
  /-- lit d: die Verlegung gefährdet den Zweck der Bringungs- oder Leitungsanlage. -/
  gefaehrdetZweck : Wertung
  deriving DecidableEq, Repr

/-- § 64 Abs 1: Sind die Voraussetzungen der Maßnahme nach lit a bis d erfüllt (die Behörde „kann“)?
    @key p64/abs1/satz1
    @key p64/abs1/lita
    @key p64/abs1/litb
    @key p64/abs1/litc
    @key p64/abs1/litd -/
def massnahmeNach64 (nach60 : Wertung) (l : Lit64) (x : Lage63) (y : Lage64) : Wertung :=
  nach60.und ((eingang63 x).und (match l with
    | .a => y.entbehrlich
    | .b => (Wertung.ofBool y.berechtigterBewerber).und (y.dauernderMangel.und (y.mangelSonstUnverhaeltnismaessig.und y.bedarfGefaehrdet.nicht))
    | .c => y.sonstNichtAusfuehrbar.und y.unzweifelhaftHoehereBedeutung
    | .d => y.gefaehrdetZweck.nicht))

/-- § 64 Abs 2: Darf die Behörde ein fremdes Privatgewässer aus städtebaulichen Gründen verlegen oder beseitigen lassen?
    @key p64/abs2 -/
def verlegungStaedtebaulich (nach60 staedtebaulicheGruende wasserwirtschaftlicheBedenken : Wertung) : Wertung :=
  nach60.und (staedtebaulicheGruende.und wasserwirtschaftlicheBedenken.nicht)

/-- Wer bei widerstreitenden Ansprüchen nach § 64 Abs 1 lit b vorgeht. -/
inductive Vorzug where
  | alle
  | erster
  | zweiter
  | offen
  deriving DecidableEq, Repr

/-- § 64 Abs 3: Zwei Bewerber um dasselbe Wasser. `alleBefriedigt`: sämtliche Ansprüche können berücksichtigt werden; `entfernungA`, `entfernungB`: Entfernung vom Gewässer;
    `besondereUmstaende`: rechtfertigen eine andere Regelung.
    @key p64/abs3 -/
def vorzugNach64Abs3 (alleBefriedigt : Bool) (entfernungA entfernungB : Nat) (besondereUmstaende : Wertung) : Vorzug :=
  if alleBefriedigt then .alle
  else match besondereUmstaende with
    | .nein => if entfernungA < entfernungB then .erster else if entfernungB < entfernungA then .zweiter else .offen
    | _ => .offen

/-- § 64 Abs 4: Ist das enteignete Wasserrecht schon erloschen? Nach Maßgabe der Enteignung erst mit Ausführung der neuen Anlage (vgl. `WRG.Erloeschen28`, § 27 Abs 1 lit e).
    @key p64/abs4 -/
def enteignetesRechtErloschen (enteignetZugunstenNeuerAnlage neueAnlageAusgefuehrt : Bool) : Bool :=
  Erloeschen28.erlischt (.enteignung (enteignetZugunstenNeuerAnlage && neueAnlageAusgefuehrt))

/-! ## § 66: wasserarme Gebiete -/

/-- § 66 Abs 1: Ist nach dieser Bestimmung auch auf benachbarte Betriebe Rücksicht zu nehmen? In wasserarmen Gebieten bei Enteignung von Wasserrechten und Nutzungen eines landwirtschaftlichen Betriebes.
    Ein „nein“ sagt nur, dass § 66 Abs 1 es nicht verlangt.
    @key p66/abs1 -/
def ruecksichtNachbarbetriebeNach66Abs1 (wasserarmesGebiet enteignungVonWasserrechten betroffenerBetriebLandwirtschaftlich : Bool) : Bool :=
  wasserarmesGebiet && enteignungVonWasserrechten && betroffenerBetriebLandwirtschaftlich

/-- § 66 Abs 2: Darf die Abgabepflicht eines Triebwerks nach dieser Bestimmung über § 20 hinaus erweitert werden?
    @key p66/abs2 -/
def abgabeErweiterbarNach66Abs2 (triebwerk : Bool) (notwendigGegenDuerreschaeden : Wertung) : Wertung :=
  (Wertung.ofBool triebwerk).und notwendigGegenDuerreschaeden

/-- § 66 Abs 3 Satz 1: Darf das Maß der Wasserbenutzung nach dieser Bestimmung herabgesetzt werden? Andere Gründe (etwa § 21a) sind nicht gemeint.
    @key p66/abs3/satz1 -/
def massHerabsetzbarNach66Abs3 (bewaesserungsanlage : Bool) (offensichtlicheVerschwendung : Wertung) : Wertung :=
  (Wertung.ofBool bewaesserungsanlage).und offensichtlicheVerschwendung

/-- § 66 Abs 3 Satz 2: Ist vor der Herabsetzung eine Stellungnahme der Wasserbauverwaltung einzuholen?
    @key p66/abs3/satz2 -/
def stellungnahmeWasserbauverwaltung (herabsetzungBeabsichtigt ausOeffentlichenMittelnGefoerdert : Bool) : Bool :=
  herabsetzungBeabsichtigt && ausOeffentlichenMittelnGefoerdert

/-! ## §§ 67 bis 69: was der Betroffene verlangen kann -/

/-- § 67 Abs 1: Ist statt der Enteignung die Änderung bestehender Anlagen aufzutragen (samt Mehraufwand)? Nur auf Antrag des zu Enteignenden.
    @key p67/abs1 -/
def aenderungStattEnteignung (antragDesZuEnteignenden : Bool) (erhaltbarDurchAenderung ohneUnverhaeltnismaessigenAufwand : Wertung) : Wertung :=
  (Wertung.ofBool antragDesZuEnteignenden).und (erhaltbarDurchAenderung.und ohneUnverhaeltnismaessigenAufwand)

/-- § 67 Abs 2: Genügt das angebotene Ersatzwasser bei Enteignung einer Wasserversorgung?
    @key p67/abs2 -/
def ersatzwasserGenuegt (mindestensGleichGut bedingungenNichtUnguenstiger : Wertung) : Wertung :=
  mindestensGleichGut.und bedingungenNichtUnguenstiger

/-- Antwort des § 68. -/
inductive Mitbenutzung where
  /-- Zu gestatten, gegen einen angemessenen Beitrag zu Herstellung und Erhaltung (Zug um Zug, keine Vorleistung). -/
  | gegenAngemessenenBeitrag
  /-- § 68 gibt das Recht nicht. -/
  | nachParagraf68Nicht
  | offen
  deriving DecidableEq, Repr

/-- § 68: Muss die Mitbenutzung der Wasserleitung gestattet werden? Dem Eigentümer des belasteten Grundstücks, soweit der Zweck der Anlage nicht erheblich beeinträchtigt oder gefährdet wird; der Beitrag ist die Gegenleistung.
    @key p68/t1 -/
def mitbenutzungWasserleitung (eigentuemerDesBelastetenGrundstuecks : Bool) (zweckErheblichBeeintraechtigt : Wertung) : Mitbenutzung :=
  if eigentuemerDesBelastetenGrundstuecks then
    match zweckErheblichBeeintraechtigt with
    | .nein => .gegenAngemessenenBeitrag
    | .ja => .nachParagraf68Nicht
    | .offen => .offen
  else .nachParagraf68Nicht

/-- § 69 Abs 1: Muss der Begehrende die Grundflächen einlösen? Begehrt wird eine Grunddienstbarkeit, die Benutzung, Verlegung oder Beseitigung eines Privatgewässers oder eine wesentliche Grundwasserveränderung.
    @key p69/abs1 -/
def einloesungspflicht (solchesBegehren antragDesGrundeigentuemers : Bool) : Bool :=
  solchesBegehren && antragDesGrundeigentuemers

/-- § 69 Abs 2: Ist auf Verlangen des Eigentümers das ganze Grundstück einzulösen?
    @key p69/abs2 -/
def ganzeEinloesung (verlangenDesEigentuemers : Bool) (restNichtZweckmaessigNutzbar : Wertung) : Wertung :=
  (Wertung.ofBool verlangenDesEigentuemers).und restNichtZweckmaessigNutzbar

/-- § 69 Abs 3: Sind Anlagen, Betriebe und Bauwerke einzulösen? „In gleicher Weise“ wie nach Abs 2, also auf Verlangen des Eigentümers. Die Pflicht entfällt, wenn ein vollwertiger Ersatz für die Wassernutzung angeboten
    und ohne hinreichenden Grund abgelehnt wird.
    @key p69/abs3/satz1
    @key p69/abs3/satz2 -/
def anlagenEinzuloesen (verlangenDesEigentuemers : Bool) (zweckmaessigeBenutzbarkeitVerloren : Wertung) (ersatzAngebotenUndAbgelehnt : Bool) (ersatzVollwertig ablehnungOhneGrund : Wertung) : Wertung :=
  (Wertung.ofBool verlangenDesEigentuemers).und (zweckmaessigeBenutzbarkeitVerloren.und
    ((Wertung.ofBool ersatzAngebotenUndAbgelehnt).und (ersatzVollwertig.und ablehnungOhneGrund)).nicht)

/-! ## Sätze -/

/-- Eine Lage, in der die Voraussetzungen der lit b vorliegen. -/
def beispielLage63 : Lage63 :=
  { zweckNachEingang := true, erforderlich := .ja, zugangZuOeffentlichemGewaesser := .nein, wasserbauvorhaben := true, vorteileUeberwiegen := .ja, dienstbarkeitGenuegt := .ja,
    andernfallsUnverhaeltnismaessig := .nein }

/-- Ohne gütliche Übereinkunft und gegen Entschädigung; eine erzielbare Einigung oder fehlende Entschädigung schließt das Zwangsrecht aus, fehlendes Einvernehmen (Abs 4) ebenso. -/
theorem wrg_nach60_nur_ohne_einigung :
    nach60Erfuellt .nein true false false = .ja ∧ nach60Erfuellt .ja true false false = .nein ∧ nach60Erfuellt .offen true false false = .offen ∧
    nach60Erfuellt .nein false false false = .nein ∧ nach60Erfuellt .nein true true false = .nein ∧ nach60Erfuellt .nein true true true = .ja := by decide

/-- Bescheid braucht es für lit a bis c; zu den Benutzungsbefugnissen schweigt Abs 3. -/
theorem wrg_bescheid_nur_a_bis_c :
    brauchtBescheid .oeffentlicherklaerung = .ja ∧ brauchtBescheid .vorarbeiten = .ja ∧ brauchtBescheid .enteignung = .ja ∧
    brauchtBescheid .benutzungsbefugnis = .offen := by decide

/-- Reicht eine Dienstbarkeit, gibt es keine Enteignung nach lit c; die Dienstbarkeit selbst (lit b) bleibt möglich. -/
theorem wrg_enteignung_erst_wenn_dienstbarkeit_nicht_reicht :
    massnahmeNach63 .ja .b beispielLage63 = .ja ∧ massnahmeNach63 .ja .c beispielLage63 = .nein ∧
    massnahmeNach63 .ja .c { beispielLage63 with dienstbarkeitGenuegt := .nein } = .ja ∧
    massnahmeNach63 .nein .b beispielLage63 = .nein := by decide

/-- lit a braucht den Zugang, lit d zusätzlich zu lit b den unverhältnismäßigen Aufwand; ohne Zweck des Eingangs gibt es nichts. -/
theorem wrg_massnahmen63_bedingungen :
    massnahmeNach63 .ja .a beispielLage63 = .nein ∧ massnahmeNach63 .ja .a { beispielLage63 with zugangZuOeffentlichemGewaesser := .ja } = .ja ∧
    massnahmeNach63 .ja .d beispielLage63 = .nein ∧ massnahmeNach63 .ja .d { beispielLage63 with andernfallsUnverhaeltnismaessig := .ja } = .ja ∧
    massnahmeNach63 .ja .b { beispielLage63 with wasserbauvorhaben := false } = .nein ∧
    massnahmeNach63 .ja .b { beispielLage63 with zweckNachEingang := false } = .nein ∧
    massnahmeNach63 .ja .b { beispielLage63 with erforderlich := .offen } = .offen := by decide

/-- Eine Lage, in der alle vier Fälle des § 64 Abs 1 vorliegen. -/
def beispielLage64 : Lage64 :=
  { entbehrlich := .ja
    berechtigterBewerber := true
    dauernderMangel := .ja
    mangelSonstUnverhaeltnismaessig := .ja
    bedarfGefaehrdet := .nein
    sonstNichtAusfuehrbar := .ja
    unzweifelhaftHoehereBedeutung := .ja
    gefaehrdetZweck := .nein }

/-- Vier Fälle des § 64 Abs 1. -/
theorem wrg_massnahmen64_beispiele :
    let y := beispielLage64
    massnahmeNach64 .ja .a beispielLage63 y = .ja ∧ massnahmeNach64 .ja .a beispielLage63 { y with entbehrlich := .nein } = .nein ∧
    massnahmeNach64 .ja .b beispielLage63 y = .ja ∧ massnahmeNach64 .ja .b beispielLage63 { y with berechtigterBewerber := false } = .nein ∧
    massnahmeNach64 .ja .b beispielLage63 { y with dauernderMangel := .nein } = .nein ∧
    massnahmeNach64 .ja .b beispielLage63 { y with mangelSonstUnverhaeltnismaessig := .nein } = .nein ∧
    massnahmeNach64 .ja .b beispielLage63 { y with bedarfGefaehrdet := .ja } = .nein ∧
    massnahmeNach64 .ja .c beispielLage63 y = .ja ∧ massnahmeNach64 .ja .c beispielLage63 { y with sonstNichtAusfuehrbar := .nein } = .nein ∧
    massnahmeNach64 .ja .c beispielLage63 { y with unzweifelhaftHoehereBedeutung := .nein } = .nein ∧
    massnahmeNach64 .ja .d beispielLage63 y = .ja ∧ massnahmeNach64 .ja .d beispielLage63 { y with gefaehrdetZweck := .ja } = .nein := by decide

/-- Der nähere Bewerber geht vor, außer besondere Umstände sprechen dagegen; bei gleicher Entfernung sagt das Gesetz nichts. -/
theorem wrg_vorzug_beispiele :
    vorzugNach64Abs3 true 5 1 .ja = .alle ∧ vorzugNach64Abs3 false 1 5 .nein = .erster ∧ vorzugNach64Abs3 false 5 1 .nein = .zweiter ∧
    vorzugNach64Abs3 false 3 3 .nein = .offen ∧ vorzugNach64Abs3 false 1 5 .offen = .offen ∧ vorzugNach64Abs3 false 1 5 .ja = .offen := by decide

/-- Öffentlicherklärung, Beitrag, Vorarbeiten und Verlegung brauchen jede ihre Bedingungen. -/
theorem wrg_paragraphen61_64_bedingungen :
    oeffentlicherklaerungZulaessig .ja true true .ja = .ja ∧ oeffentlicherklaerungZulaessig .ja false true .ja = .nein ∧
    oeffentlicherklaerungZulaessig .ja true false .ja = .nein ∧ oeffentlicherklaerungZulaessig .nein true true .ja = .nein ∧
    oeffentlicherklaerungZulaessig .ja true true .nein = .nein ∧
    beitragNach61Abs2Moeglich true .ja = .ja ∧ beitragNach61Abs2Moeglich false .ja = .nein ∧ beitragNach61Abs2Moeglich true .nein = .nein ∧
    duldungVorarbeiten .ja true false true .ja = .ja ∧ duldungVorarbeiten .ja false false true .ja = .nein ∧ duldungVorarbeiten .ja true true true .ja = .nein ∧
    duldungVorarbeiten .ja true false false .ja = .nein ∧ duldungVorarbeiten .ja true false true .nein = .nein ∧
    verlegungStaedtebaulich .ja .ja .nein = .ja ∧ verlegungStaedtebaulich .ja .nein .nein = .nein ∧ verlegungStaedtebaulich .ja .ja .ja = .nein := by decide

/-- Die Regeln der §§ 66 bis 69 an beiden Seiten ihrer Bedingungen. -/
theorem wrg_paragraphen66_69_bedingungen :
    ruecksichtNachbarbetriebeNach66Abs1 true true true = true ∧ ruecksichtNachbarbetriebeNach66Abs1 false true true = false ∧ ruecksichtNachbarbetriebeNach66Abs1 true false true = false ∧
    ruecksichtNachbarbetriebeNach66Abs1 true true false = false ∧
    abgabeErweiterbarNach66Abs2 true .ja = .ja ∧ abgabeErweiterbarNach66Abs2 false .ja = .nein ∧ massHerabsetzbarNach66Abs3 true .ja = .ja ∧ massHerabsetzbarNach66Abs3 false .ja = .nein ∧
    massHerabsetzbarNach66Abs3 true .nein = .nein ∧
    stellungnahmeWasserbauverwaltung true true = true ∧ stellungnahmeWasserbauverwaltung false true = false ∧ stellungnahmeWasserbauverwaltung true false = false ∧
    aenderungStattEnteignung true .ja .ja = .ja ∧ aenderungStattEnteignung false .ja .ja = .nein ∧ aenderungStattEnteignung true .nein .ja = .nein ∧
    aenderungStattEnteignung true .ja .nein = .nein ∧
    ersatzwasserGenuegt .ja .ja = .ja ∧ ersatzwasserGenuegt .nein .ja = .nein ∧ ersatzwasserGenuegt .ja .nein = .nein := by decide

/-- § 68 und § 69: Mitbenutzung, Einlösung und ihr Entfall. -/
theorem wrg_einloesung_beispiele :
    mitbenutzungWasserleitung true .nein = .gegenAngemessenenBeitrag ∧ mitbenutzungWasserleitung false .nein = .nachParagraf68Nicht ∧ mitbenutzungWasserleitung true .ja = .nachParagraf68Nicht ∧
    mitbenutzungWasserleitung true .offen = .offen ∧
    einloesungspflicht true true = true ∧ einloesungspflicht false true = false ∧ einloesungspflicht true false = false ∧
    ganzeEinloesung true .ja = .ja ∧ ganzeEinloesung false .ja = .nein ∧ ganzeEinloesung true .nein = .nein ∧
    anlagenEinzuloesen true .ja false .ja .ja = .ja ∧ anlagenEinzuloesen false .ja false .ja .ja = .nein ∧ anlagenEinzuloesen true .nein false .ja .ja = .nein ∧
    anlagenEinzuloesen true .ja true .ja .ja = .nein ∧ anlagenEinzuloesen true .ja true .nein .ja = .ja ∧ anlagenEinzuloesen true .ja true .ja .nein = .ja := by decide

/-- § 64 Abs 4: Das Recht erlischt erst mit der Ausführung der neuen Anlage. -/
theorem wrg_erloeschen_erst_mit_ausfuehrung :
    enteignetesRechtErloschen true true = true ∧ enteignetesRechtErloschen true false = false ∧ enteignetesRechtErloschen false true = false := by decide

/-- Ohne nachweisliche Bekanntgabe läuft die Frist nicht; mit ihr endet sie nach drei Monaten; vor 2000 wird nicht gerechnet. -/
theorem wrg_vorarbeiten_ohne_bekanntgabe :
    vorarbeitenFrist none ⟨2030, 1, 1⟩ none = .ja ∧
    vorarbeitenFrist (some ⟨2026, 2, 10⟩) ⟨2026, 5, 11⟩ none = .ja ∧
    vorarbeitenFrist (some ⟨2026, 2, 10⟩) ⟨2026, 5, 12⟩ none = .nein ∧
    vorarbeitenFrist (some ⟨2026, 2, 10⟩) ⟨2026, 5, 15⟩ (some ⟨2026, 5, 11⟩) = .offen ∧
    vorarbeitenFrist (some ⟨1997, 9, 30⟩) ⟨1997, 10, 2⟩ none = .offen ∧
    vorarbeitenErsatz true true none ⟨2030, 1, 1⟩ none = .ja ∧ vorarbeitenErsatz false true none ⟨2030, 1, 1⟩ none = .nein ∧
    vorarbeitenErsatz true false none ⟨2030, 1, 1⟩ none = .nein := by decide

/-- Frühjahr 2020: eine sonst versäumte Frist bleibt offen; außerhalb dieser Zeit ist sie versäumt. -/
theorem wrg_frist_fruehjahr2020 :
    vorarbeitenFrist (some ⟨2020, 1, 15⟩) ⟨2020, 6, 1⟩ none = .offen ∧ vorarbeitenFrist (some ⟨2019, 1, 15⟩) ⟨2019, 6, 1⟩ none = .nein ∧
    beruehrtFruehjahr2020 ⟨2020, 4, 30⟩ ⟨2020, 7, 30⟩ = true ∧ beruehrtFruehjahr2020 ⟨2020, 5, 1⟩ ⟨2020, 8, 1⟩ = false ∧
    beruehrtFruehjahr2020 ⟨2019, 12, 1⟩ ⟨2020, 3, 22⟩ = true ∧ beruehrtFruehjahr2020 ⟨2019, 12, 1⟩ ⟨2020, 3, 21⟩ = false := by decide

/-- Grenzen: Ab dem 1. Jänner 2000 wird gerechnet. Endet die Frist am Karfreitag, ist der Dienstag nach Ostern je nach Lesart rechtzeitig; eine verspätete Postaufgabe hilft nicht. -/
theorem wrg_frist_grenzen :
    vorarbeitenFrist (some ⟨2000, 1, 1⟩) ⟨2000, 3, 1⟩ none = .ja ∧ vorarbeitenFrist (some ⟨1999, 12, 31⟩) ⟨2000, 3, 1⟩ none = .offen ∧
    fristgerecht ⟨2026, 1, 3⟩ ⟨2026, 4, 3⟩ ⟨2026, 4, 7⟩ none = .offen ∧
    fristgerecht ⟨2026, 6, 1⟩ ⟨2026, 9, 1⟩ ⟨2026, 9, 10⟩ (some ⟨2026, 9, 9⟩) = .nein := by decide

/-- Unmögliche Eingaben bleiben `offen`: Einlangen vor dem Beginn, Postaufgabe vor dem Beginn oder nach dem Einlangen. Bei § 62 Abs 2 ist ein Anspruch vor der Bekanntgabe möglich und rechtzeitig. -/
theorem wrg_frist_unmoegliche_eingaben :
    fristgerecht ⟨2026, 3, 1⟩ ⟨2026, 6, 1⟩ ⟨2026, 2, 28⟩ none = .offen ∧ fristgerecht ⟨2026, 3, 1⟩ ⟨2026, 6, 1⟩ ⟨2026, 3, 1⟩ none = .ja ∧
    fristgerecht ⟨2026, 3, 1⟩ ⟨2026, 6, 1⟩ ⟨2026, 4, 1⟩ (some ⟨2026, 4, 2⟩) = .offen ∧ fristgerecht ⟨2026, 3, 1⟩ ⟨2026, 6, 1⟩ ⟨2026, 4, 1⟩ (some ⟨2026, 4, 1⟩) = .ja ∧
    fristgerecht ⟨2026, 3, 1⟩ ⟨2026, 6, 1⟩ ⟨2026, 4, 1⟩ (some ⟨2026, 2, 28⟩) = .offen ∧ fristgerecht ⟨2026, 3, 1⟩ ⟨2026, 6, 1⟩ ⟨2026, 4, 1⟩ (some ⟨2026, 3, 1⟩) = .ja ∧
    vorarbeitenFrist (some ⟨2026, 3, 1⟩) ⟨2026, 1, 15⟩ none = .ja ∧ vorarbeitenFrist none ⟨2026, 1, 15⟩ (some ⟨2026, 1, 16⟩) = .offen ∧
    vorarbeitenFrist (some ⟨2026, 3, 1⟩) ⟨2026, 3, 5⟩ (some ⟨2026, 2, 20⟩) = .ja ∧ vorarbeitenFrist (some ⟨2026, 3, 1⟩) ⟨2026, 9, 5⟩ (some ⟨2026, 2, 20⟩) = .offen ∧
    vorarbeitenFrist (some ⟨2026, 3, 1⟩) ⟨2026, 3, 5⟩ (some ⟨2026, 3, 5⟩) = .ja ∧ vorarbeitenFrist (some ⟨1999, 6, 1⟩) ⟨1999, 6, 1⟩ none = .offen := by decide

/-- Enteignung (lit c) und Grundwasserveränderung (lit d) setzen ein Wasserbauvorhaben voraus; die Fälle des § 64 nicht. -/
theorem wrg_wasserbauvorhaben_nur_wo_verlangt :
    massnahmeNach63 .ja .c { beispielLage63 with wasserbauvorhaben := false, dienstbarkeitGenuegt := .nein } = .nein ∧
    massnahmeNach63 .ja .d { beispielLage63 with wasserbauvorhaben := false, andernfallsUnverhaeltnismaessig := .ja } = .nein ∧
    massnahmeNach64 .ja .a { beispielLage63 with wasserbauvorhaben := false } beispielLage64 = .ja := by decide

end AustrianLawLean.WRG.Zwangsrechte60

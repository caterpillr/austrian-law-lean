import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.AVG.Fristen
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.ZPO.Prozessfaehigkeit
import AustrianLawLean.ZPO.SchriftsatzVerbesserung
import AustrianLawLean.ZPO.SchriftsatzBeleidigung
import AustrianLawLean.AussStrG.Geltung

/-!
# Einleitung, Antrag, Zurücknahme, Anhängigkeit (§§ 8 bis 12 AußStrG)

Antragsgrundsatz, Anforderungen an den Antrag, Verbesserung, Zurücknahme und Anhängigkeit. § 10 Abs 5 folgt der ZPO (`ZPO.SchriftsatzVerbesserung`), Abs 6 § 86a ZPO (`ZPO.SchriftsatzBeleidigung`), § 10a § 75a ZPO (`ZPO.SchriftsatzInhalt`).

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, AußStrG (Gesetzesnummer `20003047`): § 8 (`NOR40046636`), § 9 (`NOR40046637`), § 10 (`NOR40124989`), § 10a (`NOR40105198`), § 11 (`NOR40046639`), § 12 (`NOR40046640`).

Zitate:
* **§ 8 AußStrG:**
  * § 8 Abs 1: „Soweit nichts anderes angeordnet ist, ist ein Verfahren nur auf Antrag einzuleiten.“
  * § 8 Abs 2: „Verfahrenseinleitende Anträge sind, sofern sie nicht sogleich ab- oder zurückzuweisen sind, spätestens gleichzeitig mit der Einleitung von Erhebungen allen Personen, deren Parteistellung sich aus dem Akt ergibt (aktenkundige Parteien), wie eine Klage zuzustellen.“
  * § 8 Abs 3: „In Verfahren, die von Amts wegen eingeleitet werden, hat das Gericht den Gegenstand des Verfahrens spätestens in seiner ersten Verfahrenshandlung gegenüber der Partei deutlich zu bezeichnen.“
* **§ 9 AußStrG:**
  * § 9 Abs 1: „Der Antrag muss kein bestimmtes Begehren enthalten, jedoch hinreichend erkennen lassen, welche Entscheidung oder sonstige gerichtliche Tätigkeit der Antragsteller anstrebt und aus welchem Sachverhalt er dies ableitet.“
  * § 9 Abs 2 Satz 1: „Wird ausschließlich eine Geldleistung begehrt, ihre Höhe aber nicht bestimmt angegeben, so hat das Gericht die Partei unter Setzung einer angemessenen Frist zur ziffernmäßig bestimmten Angabe des Begehrens aufzufordern, sobald die Verfahrensergebnisse eine derartige Angabe zulassen.“
  * § 9 Abs 2 Satz 2: „Gegen diese Entscheidung ist ein Rechtsmittel nicht zulässig.“
  * § 9 Abs 3 Satz 1: „Nach fruchtlosem Verstreichen der gesetzten Frist ist ein ziffernmäßig nicht bestimmter Antrag zurückzuweisen.“
  * § 9 Abs 3 Satz 2: „Auf diese Rechtsfolge ist in der Aufforderung hinzuweisen.“
* **§ 10 AußStrG:**
  * § 10 Abs 1: „Anträge, Erklärungen und Mitteilungen (Anbringen) können in der Form eines Schriftsatzes beim Gericht erster Instanz eingebracht oder zu Protokoll erklärt werden.“
  * § 10 Abs 2 Satz 1: „Schriftsätze sind mit so vielen Gleichschriften zu überreichen, wie Parteien am Verfahren beteiligt sind, denen eine Gleichschrift des Schriftsatzes zuzustellen ist.“
  * § 10 Abs 2 Satz 2: „Unterlässt dies eine nicht von einem Rechtsanwalt oder Notar vertretene Partei, so sind die erforderlichen Kopien vom Gericht herzustellen, wenn dies zur Beschleunigung des Verfahrens geboten ist.“
  * § 10 Abs 3: „Anbringen müssen die Bezeichnung der Sache, Vor- und Familiennamen und Anschrift des Einschreiters, seines Vertreters sowie - soweit dies erforderlich ist - Namen und Anschriften der ihm bekannten anderen Parteien, in Personenstandssachen überdies auch Tag und Ort der Geburt sowie die Staatsangehörigkeit der Parteien enthalten.“
  * § 10 Abs 4 Satz 1: „Leidet das Anbringen an einem Form- oder Inhaltsmangel, der weitere Verfahrensschritte hindert, so hat es das Gericht nicht sogleich ab- oder zurückzuweisen, sondern erst für die Verbesserung zu sorgen.“
  * § 10 Abs 4 Satz 2: „War bei dem Anbringen eine Frist einzuhalten, so ist die Partei unter Setzung einer angemessenen Frist aufzufordern, den Mangel zu verbessern.“
  * § 10 Abs 4 Satz 3: „Die Aufforderung hat den Mangel zu bezeichnen und ist nachweislich zuzustellen.“
  * § 10 Abs 5 Satz 1: „Wird die gesetzte Frist eingehalten, so gilt das Anbringen als zum ursprünglichen Zeitpunkt eingebracht.“
  * § 10 Abs 5 Satz 2: „Die für eine Notfrist eingeräumte Verbesserungsfrist kann nicht verlängert werden.“
  * § 10 Abs 6: „§ 86a ZPO gilt sinngemäß.“
* **§ 10a AußStrG:**
  * § 10a: „Die Bestimmungen der Zivilprozessordnung über die Geheimhaltung der Wohnanschrift von Parteien und Zeugen sind sinngemäß anzuwenden.“
* **§ 11 AußStrG:**
  * § 11 Abs 1 Satz 1: „Verfahren, die nur auf Antrag eingeleitet werden können, sind mit Zurücknahme des Antrags beendet.“
  * § 11 Abs 1 Satz 2: „Der Antrag kann bis zur Entscheidung des Gerichtes erster Instanz zurückgenommen werden.“
  * § 11 Abs 1 Satz 3: „Wurde ein zulässiges Rechtsmittel erhoben, so kann der Antrag, soweit er Gegenstand des Rechtsmittelverfahrens ist, noch bis zur Entscheidung des Rechtsmittelgerichts, allerdings nur unter Verzicht auf den Anspruch oder mit Zustimmung des Antragsgegners, zurückgenommen werden; im Umfang der Zurücknahme des Antrags wird der angefochtene Beschluss - mit Ausnahme der Kostenzusprüche an andere Parteien - wirkungslos; dies hat das Rechtsmittelgericht mit Beschluss festzustellen.“
  * § 11 Abs 2 Satz 1: „Verfahren, die auch von Amts wegen eingeleitet werden können, sind mit Zurücknahme des Antrags beendet, wenn das Gericht erster Instanz nicht ausspricht, dass es das Verfahren von Amts wegen fortsetzt.“
  * § 11 Abs 2 Satz 2: „Nach der Entscheidung des Gerichtes erster Instanz kann der Antrag nicht mehr zurückgenommen werden.“
  * § 11 Abs 3: „Soweit mit der Zurücknahme des Antrags auch wirksam auf den zugrunde liegenden Anspruch verzichtet wurde, kann er nicht neuerlich geltend gemacht werden.“
* **§ 12 AußStrG:**
  * § 12 Abs 1: „Ein Verfahren ist anhängig, sobald ein Antrag auf seine Einleitung bei Gericht gestellt wird oder das Gericht in einem von Amts wegen einzuleitenden Verfahren eine Verfahrenshandlung vorgenommen hat.“
  * § 12 Abs 2: „Ist derselbe Verfahrensgegenstand bei mehreren Gerichten anhängig, so ist die Sache an jenes der an sich zuständigen Gerichte zu überweisen, bei dem sie zuerst anhängig geworden ist.“

## Rechtsprechung

Abgefragt am 23. Dezember 2026, Justiz und VfGH, mit Text, je Paragraf die ersten 50 Treffer (Justiz) bzw. 20 (VfGH). Die Trefferlisten sind nicht vollständig gelesen, wo mehr als 50 Treffer bestehen. Rechtssätze im Wortlaut (Anfang):
* § 8, OGH **RS0127056** (`ECLI:AT:OGH0002:2011:RS0127056`, 8Ob54/11s; 5Ob39/13s; 5Ob206/14a; 2023-09-19): »Aktenkundige Parteien sind neben den vom Antragsteller als weitere Antragsteller oder Antragsgegner bezeichneten Personen alle jene, deren materielle Parteistellung sich aus den im konkreten Gerichtsakt befindlichen Informationen ergibt.« Einordnung: nicht modelliert: wer aktenkundig ist, ist Eingabe `aktenkundigePartei`.
* § 9, OGH **RS0130167** (`ECLI:AT:OGH0002:2015:RS0130167`, 3Ob63/15h; 2015-05-20): »Die Stellung eines unbestimmten Unterhaltsbegehrens iSd § 9 Abs 1 AußStrG hat aus verfahrenstaktischer Sicht den Nachteil, dass eine „Säumnisentscheidung“ auf Basis des § 17 AußStrG nicht möglich ist. Mangels konkreten Vorbringens kann die Nichteinwendungsfiktion nämlich keine Erhebungserleichterungen schaffen.« Einordnung: im Modell berücksichtigt in `AustrianLawLean.AussStrG.Verfahrensfuehrung.punktGiltAlsZugestanden`.
* § 10, OGH **RS0125772** (`ECLI:AT:OGH0002:2010:RS0125772`, 9Ob31/09p; 10Ob9/24g; 2024-04-16): »Telefonischem Anbringen (hier: Einverständniserklärung zur Unterhaltserhöhung) kommt im Außerstreitverfahren keine Wirksamkeit zu.« Einordnung: im Modell berücksichtigt: `Anbringensform.telefonisch` ist ausgeschlossen.
* § 10, OGH **RS0124824** (`ECLI:AT:OGH0002:2009:RS0124824`, 3Ob106/09y; 4Ob206/12s; 10ObS64/15g; 2025-09-25): »Gemäß § 10 Abs 5 Satz 2 AußStrG kann die für eine Notfrist (hier: Revisionsrekursfrist) eingeräumte Verbesserungsfrist nicht verlängert werden. Erfolgt keine Beschlussfassung über einen dennoch gestellten Fristverlängerungsantrag, tritt mit Ablauf der gesetzten Verbesserungsfrist Rechtskraft der Entscheidung ein.« Einordnung: im Modell berücksichtigt in `AustrianLawLean.AussStrG.Einleitung.verbesserungsfristVerlaengerbar`.
* § 10, OGH **RS0126392** (`ECLI:AT:OGH0002:2010:RS0126392`, 8Ob113/10s; 4Ob206/12s; 10ObS64/15g; 2025-09-25): »Die an sich nach § 10 Abs 5 AußStrG (§ 85 ZPO) unzulässige Erstreckung einer Verbesserungsfrist ist nur dann (iS RIS-Justiz RS0036251) als wirksam zu behandeln, wenn sie noch vor Ablauf der ersten Verbesserungsfrist bewilligt wurde.« Einordnung: siehe Spannungen.
* § 11, OGH **RS0127762** (`ECLI:AT:OGH0002:2012:RS0127762`, 5Ob31/12p; 5Ob151/25d; 2026-03-12): »Die sich aus dem Vollzug einer Eintragung, wofür weder die Zustellung des Bewilligungsbeschlusses noch dessen Rechtskraft erforderlich ist, ergebenden Rechtswirkungen stehen der Zulässigkeit der Antragsrücknahme nach dem Vollzug einer bewilligten Einverleibung entgegen. Das ergibt sich auch nach Inkrafttreten des § 11 AußStrG aus § 102 Abs 2 GBG und § 104 Abs 3 GBG, die weiterhin dem Rechtsbestand angehören.« Einordnung: nicht modelliert: Grundbuch nach Vollzug.
* § 11, OGH **RS0111745** (`ECLI:AT:OGH0002:1999:RS0111745`, 6Ob272/98p; 3Ob116/00f; 6Ob229/02y; 2026-08-12): »Die Bestimmungen der § 483 Abs 3 ZPO über die Klagerücknahme sind analog auch auf die Antragsrücknahme im Firmenbuchverfahren anzuwenden.« Einordnung: nicht modelliert: Firmenbuch.
* § 12, OGH **RS0125903** (`ECLI:AT:OGH0002:2010:RS0125903`, 5Ob146/09w; 3Ob188/10h; 5Ob213/11a; 2025-08-12): »Der Begriff der Streitanhängigkeit ist dem Außerstreitverfahren fremd. Nach § 12 Abs 2 AußStrG entscheidet bei mehreren Anträgen das Zuvorkommen.« Einordnung: im Modell berücksichtigt in `AustrianLawLean.AussStrG.Einleitung.vorrang`.
* § 12, OGH **RS0127546** (`ECLI:AT:OGH0002:2011:RS0127546`, 5Ob213/11a; 5Ob50/13h; 4Ob28/21b; 2025-05-28): »Der Begriff „derselbe Verfahrensgegenstand“ iSd § 12 Abs 2 AußStrG wird zwar im Gesetz selbst nicht definiert; die Rechtsprechung geht aber bei Beurteilung des Prozesshindernisses der materiellen Rechtskraft im Außerstreitverfahren ebenso wie im Zivilprozess davon aus, dass Identität des Entscheidungsgegenstands dann vorliegt, wenn der mit dem neuen Antrag geltend gemachte Anspruch sowohl hinsichtlich des Begehrens als auch des rechtserzeugenden Sachverhalts, also des Anspruchsgrundes, ident mit jenem des anderen Verfahrens ist.« Einordnung: nicht modelliert: Identität des Verfahrensgegenstands.
* § 12, OGH **RS0126868** (`ECLI:AT:OGH0002:2011:RS0126868`, 4Ob17/11w; 10Ob100/11w; 5Ob213/11a; 2025-08-12): »Die Verbindung nach § 12 Abs 2 AußStrG 2005 dient dazu, parallele Verfahren und damit widersprechende Entscheidungen zu verhindern. Eine rechtsweg‑ oder grenzüberschreitende Verbindung von Verfahren wird damit aber nicht ermöglicht.« Einordnung: nicht modelliert: rechtswegübergreifende Fälle.
* § 12, OGH **RS0125941** (`ECLI:AT:OGH0002:2010:RS0125941`, 7Ob48/10z; 5Ob213/11a; 2011-12-13): »Im Außerstreitverfahren führt die Anhängigkeit desselben Verfahrensgegenstands bei mehreren Gerichten nicht zur Zurückweisung des zweiten Antrags (wie die Streitanhängigkeit im Zivilprozess). Nach § 12 Abs 2 AußStrG ist die Sache an jenes der an sich zuständigen Gerichte zu überweisen, bei dem sie zuerst anhängig geworden ist.« Einordnung: nicht anders modelliert: überweisen statt zurückweisen.

## Spannungen

### Verlängerung der Verbesserungsfrist einer Notfrist
**Art:** Höchstgericht

**Wortlaut:** § 10 Abs 5 Satz 2: „Die für eine Notfrist eingeräumte Verbesserungsfrist kann nicht verlängert werden.“

**Rechtsprechung:** OGH RS0126392: eine dennoch vor Ablauf der ersten Verbesserungsfrist bewilligte Erstreckung ist wirksam (»ist nur dann (iS RIS-Justiz RS0036251) als wirksam zu behandeln, wenn sie noch vor Ablauf der ersten Verbesserungsfrist bewilligt wurde«).

**Modell:** `verbesserungsfristVerlaengerbar` sagt, was zulässig ist (nein). Die Wirksamkeit einer trotzdem bewilligten Erstreckung ist nicht modelliert.

## Befunde

* **Ein unbestimmtes Begehren schadet nicht (`bestimmtesBegehren_unerheblich`).**
* **Zurücknahme im Rechtsmittelverfahren nur mit Verzicht oder Zustimmung (`zuruecknahme_beispiele`).**
* **Zurücknehmbarkeit, Beendigung und Wirkungslosigkeit hängen zusammen (`beendet_beispiele`, `wirkungslos_ausstrg_beispiele`).**

## Annahmen

* „Bis zur Entscheidung“ ist ein Stadium, kein Tag.
* In § 9 Abs 3 ist offen, was ohne den Hinweis nach Satz 2 gilt.
* „Personenstandssache“ und die Erforderlichkeit anderer Parteiangaben sind Eingaben.

## Nicht modelliert

* **§ 10 Abs 1 Gericht erster Instanz und Protokollierung als Vorgang.**
* **§ 10a im Einzelnen:** die Regeln des § 75a ZPO, hier nur die Voraussetzung des Weglassens.
* **Kosten bei Zurücknahme** (§ 78).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 8 bis 12 AußStrG, OGH RS0125772, RS0124824, RS0126392, RS0125903 (Einleitung, Antrag, Verbesserung, Zurücknahme, Anhängigkeit) | `zuruecknahme_beispiele`, `bestimmtesBegehren_unerheblich`, `unbeziffert_grenzen`

namespace AustrianLawLean.AussStrG.Einleitung

open AustrianLawLean.AVG.Fristen (Tag)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.SchriftsatzVerbesserung (rechtzeitigNachVerbesserung verlaengerungZulaessig)
open AustrianLawLean.ZPO.SchriftsatzBeleidigung (zurueckweisungBeleidigend)

/-- **§ 8 Abs 1:** Darf das Verfahren von Amts wegen eingeleitet werden? Nur wo anderes angeordnet ist; sonst nur auf Antrag (`ausgeschlossen`).
    * @key 20003047/p8/abs1 -/
def amtswegigeEinleitung (anderesAngeordnet : Bool) : Ausgang :=
  if anderesAngeordnet then .besteht else .ausgeschlossen

/-- **§ 8 Abs 2:** Muss der verfahrenseinleitende Antrag der aktenkundigen Partei spätestens mit dem Beginn der Erhebungen wie eine Klage zugestellt werden?
    Ja, außer er ist sogleich ab- oder zurückzuweisen.
    * @key 20003047/p8/abs2 -/
def zustellungSpaetestensMitErhebungen (aktenkundigePartei sofortAbOderZurueckzuweisen : Bool) : Ausgang :=
  if sofortAbOderZurueckzuweisen then .nichtGeregelt
  else if aktenkundigePartei then .besteht else .nichtGeregelt

/-- **§ 8 Abs 3:** Muss das Gericht in einem von Amts wegen eingeleiteten Verfahren den Gegenstand spätestens in der ersten Verfahrenshandlung gegenüber der Partei bezeichnen?
    * @key 20003047/p8/abs3 -/
def gegenstandZuBezeichnen (vonAmtsWegen ersteVerfahrenshandlung : Bool) : Ausgang :=
  if vonAmtsWegen && ersteVerfahrenshandlung then .besteht else .nichtGeregelt

/-- **§ 9 Abs 1:** Genügt der Antrag? Ein bestimmtes Begehren braucht er nicht; er muss hinreichend erkennen lassen, was angestrebt wird und aus welchem Sachverhalt
    (beides Wertungen). Der erste Parameter ist absichtlich ohne Wirkung (`bestimmtesBegehren_unerheblich`).
    * @key 20003047/p9/abs1 -/
def antragHinreichend (_bestimmtesBegehren : Bool) (ziel sachverhalt : Wertung) : Ausgang :=
  match Wertung.und ziel sachverhalt with
  | .ja => .besteht
  | .nein => .ausgeschlossen
  | .offen => .offen

/-- **§ 9 Abs 2 Satz 1:** Hat das Gericht zur Bezifferung aufzufordern? Bei ausschließlichem Geldbegehren ohne bestimmte Höhe, sobald die Verfahrensergebnisse es zulassen.
    * @key 20003047/p9/abs2/satz1 -/
def bezifferungAuffordern (nurGeldleistung hoeheBestimmt : Bool) (ergebnisseLassenZu : Wertung) : Ausgang :=
  if !nurGeldleistung || hoeheBestimmt then .nichtGeregelt
  else match ergebnisseLassenZu with
    | .ja => .besteht
    | .nein => .nichtGeregelt
    | .offen => .offen

/-- **§ 9 Abs 2 Satz 2:** Ist gegen die Aufforderung ein Rechtsmittel zulässig? Nein.
    * @key 20003047/p9/abs2/satz2 -/
def rechtsmittelGegenAufforderung : Ausgang := .ausgeschlossen

/-- **§ 9 Abs 3:** Ist der unbezifferte Antrag zurückzuweisen? Erst nach fruchtlosem Verstreichen der Frist (am letzten Tag läuft sie noch). Fehlt der Hinweis auf diese Folge
    (Satz 2), sagt das Gesetz nicht, was gilt: `offen`.
    * @key 20003047/p9/abs3/satz1
    * @key 20003047/p9/abs3/satz2 -/
def zurueckweisungUnbeziffert (fristEnde heute : Tag) (beziffertBis hinweisErteilt : Bool) : Ausgang :=
  if beziffertBis then .ausgeschlossen
  else if heute ≤ fristEnde then .ausgeschlossen
  else if hinweisErteilt then .besteht else .offen

/-- Wie ein Anbringen erklärt wird (§ 10 Abs 1). -/
inductive Anbringensform where
  /-- Schriftsatz. -/
  | schriftsatz
  /-- Erklärung zu Protokoll. -/
  | protokoll
  /-- Telefonisch (RS0125772: unwirksam). -/
  | telefonisch
  /-- Eine andere Form, etwa mündlich ohne Protokoll. -/
  | andere
  deriving DecidableEq, Repr

/-- **§ 10 Abs 1:** Ist das Anbringen so möglich? Schriftsatz und Protokoll; andere Formen regelt Abs 1 nicht.
    * @key 20003047/p10/abs1 -/
def anbringenMoeglich : Anbringensform → Ausgang
  | .telefonisch => .ausgeschlossen
  | .andere => .nichtGeregelt
  | _ => .besteht

/-- **§ 10 Abs 2:** Gleichschriften und wer sie herstellt. `besteht`: Das Gericht hat die Kopien herzustellen. Die Pflicht trifft die Partei selbst (Satz 1); nur eine
    unvertretene Partei entlastet Satz 2, und nur wenn es zur Beschleunigung geboten ist.
    * @key 20003047/p10/abs2/satz1
    * @key 20003047/p10/abs2/satz2 -/
def kopienVomGericht (gleichschriftenBeigelegt durchAnwaltOderNotarVertreten : Bool) (zurBeschleunigungGeboten : Wertung) : Ausgang :=
  if gleichschriftenBeigelegt || durchAnwaltOderNotarVertreten then .nichtGeregelt
  else match zurBeschleunigungGeboten with
    | .ja => .besteht
    | .nein => .nichtGeregelt
    | .offen => .offen

/-- **§ 10 Abs 3:** Was das Anbringen enthalten muss. -/
structure Angaben where
  /-- Bezeichnung der Sache. -/
  sache : Bool
  /-- Vor- und Familienname und Anschrift des Einschreiters und seines Vertreters. -/
  einschreiter : Bool
  /-- Namen und Anschriften der bekannten anderen Parteien, soweit erforderlich (Wertung). -/
  andereParteien : Wertung := .offen
  /-- Es handelt sich um eine Personenstandssache. -/
  personenstandssache : Bool
  /-- Tag und Ort der Geburt sowie Staatsangehörigkeit der Parteien. -/
  geburtUndStaatsangehoerigkeit : Bool
  deriving DecidableEq, Repr

/-- **§ 10 Abs 3:** Ist das Anbringen vollständig? `andereParteien`: die erforderlichen Angaben liegen vor oder sind nicht erforderlich.
    * @key 20003047/p10/abs3 -/
def vollstaendig (a : Angaben) : Wertung :=
  Wertung.und (Wertung.ofBool (a.sache && a.einschreiter && (!a.personenstandssache || a.geburtUndStaatsangehoerigkeit))) a.andereParteien

/-- **§ 10 Abs 4 Satz 1:** Darf das Gericht sogleich ab- oder zurückweisen? Bei einem Mangel, der weitere Schritte hindert, nicht (erst Verbesserung);
    anderes regelt Satz 1 nicht.
    * @key 20003047/p10/abs4/satz1 -/
def sofortigeZurueckweisung (mangelHindertWeitereSchritte : Wertung) : Ausgang :=
  match mangelHindertWeitereSchritte with
  | .ja => .ausgeschlossen
  | .nein => .nichtGeregelt
  | .offen => .offen

/-- **§ 10 Abs 4 Satz 2 und 3:** Genügt der Verbesserungsauftrag? Er setzt, wenn das Anbringen an eine Frist gebunden war, eine angemessene Frist, bezeichnet den Mangel und
    ist nachweislich zuzustellen. Ohne Fristgebundenheit sind die Vorgaben des Satzes 2 nicht anwendbar.
    * @key 20003047/p10/abs4/satz2
    * @key 20003047/p10/abs4/satz3 -/
def verbesserungsauftragGenuegt (fristgebunden angemesseneFristGesetzt mangelBezeichnet nachweislichZugestellt : Bool) : Ausgang :=
  if !fristgebunden then .nichtGeregelt
  else if angemesseneFristGesetzt && mangelBezeichnet && nachweislichZugestellt then .besteht else .ausgeschlossen

/-- **§ 10 Abs 5 Satz 1** (seit 2005 wortgleich): War das Anbringen rechtzeitig? Wird die Verbesserungsfrist eingehalten, gilt es als zum ursprünglichen Zeitpunkt
    eingebracht (wie `ZPO.SchriftsatzVerbesserung.rechtzeitigNachVerbesserung`).
    * @key 20003047/p10/abs5/satz1 -/
def rechtzeitig10 (eingangSchriftsatz : Datum) (erstesEinlangen verbessert verbesserungsfristEnde urspruenglichesFristende : Tag) : Option Ausgang :=
  Geltung.nurGeltend 10 5 eingangSchriftsatz (rechtzeitigNachVerbesserung erstesEinlangen verbessert verbesserungsfristEnde urspruenglichesFristende)

/-- **§ 10 Abs 5 Satz 2:** Kann die für eine Notfrist eingeräumte Verbesserungsfrist verlängert werden? Nein; für andere Verbesserungsfristen sagt der Satz nichts.
    * @key 20003047/p10/abs5/satz2 -/
def verbesserungsfristVerlaengerbar (fuerNotfrist : Bool) : Ausgang := verlaengerungZulaessig fuerNotfrist

/-- **§ 10 Abs 6:** Beleidigende Anbringen: § 86a ZPO sinngemäß (`ZPO.SchriftsatzBeleidigung.zurueckweisungBeleidigend`).
    * @key 20003047/p10/abs6 -/
def beleidigendZurueckweisen (beleidigend : Wertung) (verbesserungsversuchErfolglos : Bool) : Ausgang :=
  zurueckweisungBeleidigend beleidigend verbesserungsversuchErfolglos

/-- **§ 10a:** Wohnanschrift geheim halten? § 75a ZPO (`ZPO.SchriftsatzInhalt`) sinngemäß: Voraussetzung ist ein dargetanes schutzwürdiges Geheimhaltungsinteresse und
    die Namhaftmachung eines Zustellungsbevollmächtigten (§ 75a Abs 1). Vor dem 1. Juni 2009 keine Regel (§ 207d).
    * @key 20003047/p10a/t1 -/
def wohnortWeglassen (tag : Datum) (schutzwuerdigesInteresse : Wertung) (zustellungsbevollmaechtigterBenannt : Bool) : Option Ausgang :=
  if tag.lt Geltung.fassungAb10a then none
  else some (match Wertung.und schutzwuerdigesInteresse (Wertung.ofBool zustellungsbevollmaechtigterBenannt) with
    | .ja => .besteht
    | .nein => .ausgeschlossen
    | .offen => .offen)

/-- Der Stand des Verfahrens beim Zurücknehmen (§ 11). -/
inductive Stadium where
  /-- Vor der Entscheidung des Gerichtes erster Instanz. -/
  | vorEntscheidungErsterInstanz
  /-- Nach der Entscheidung erster Instanz, ohne zulässiges offenes Rechtsmittel über den Gegenstand. -/
  | nachEntscheidungOhneRechtsmittel
  /-- Ein zulässiges Rechtsmittel ist erhoben, der Antrag ist Gegenstand des Rechtsmittelverfahrens und das Rechtsmittelgericht hat noch nicht entschieden. -/
  | rechtsmittelOffen
  /-- Das Rechtsmittelgericht hat entschieden. -/
  | nachRechtsmittelentscheidung
  deriving DecidableEq, Repr

/-- Die Lage beim Zurücknehmen (§ 11). -/
structure Zuruecknahme where
  /-- Das Verfahren kann nur auf Antrag eingeleitet werden. -/
  nurAufAntrag : Bool
  /-- Der Stand des Verfahrens. -/
  stadium : Stadium
  /-- Der Antragsteller verzichtet auf den Anspruch. -/
  anspruchsverzicht : Bool
  /-- Der Antragsgegner stimmt zu. -/
  zustimmungGegner : Bool
  deriving DecidableEq, Repr

/-- **§ 11 Abs 1 Satz 2 und 3, Abs 2 Satz 2:** Kann der Antrag zurückgenommen werden? Vor der Entscheidung erster Instanz ja. Danach nur im Antragsverfahren während eines
    zulässigen Rechtsmittels und nur mit Verzicht oder Zustimmung; in Verfahren, die auch von Amts wegen eingeleitet werden können, nach der Entscheidung nicht mehr.
    Gilt für Anträge, die nach dem 31. Dezember 2004 einlangen (§ 203 Abs 3).
    * @key 20003047/p11/abs1/satz2
    * @key 20003047/p11/abs1/satz3
    * @key 20003047/p11/abs2/satz2 -/
def zuruecknahmeMoeglich (eingangAntrag : Datum) (z : Zuruecknahme) : Option Ausgang :=
  Geltung.nurGeltend 11 1 eingangAntrag
    (match z.stadium with
     | .vorEntscheidungErsterInstanz => .besteht
     | .rechtsmittelOffen =>
       if z.nurAufAntrag && (z.anspruchsverzicht || z.zustimmungGegner) then .besteht else .ausgeschlossen
     | _ => .ausgeschlossen)

/-- **§ 11 Abs 1 Satz 1, Abs 2 Satz 1:** Endet das Verfahren mit der Zurücknahme? Ein reines Antragsverfahren ja; sonst, wenn das Gericht erster Instanz nicht die
    Fortsetzung von Amts wegen ausspricht. Setzt eine mögliche Zurücknahme voraus.
    * @key 20003047/p11/abs1/satz1
    * @key 20003047/p11/abs2/satz1 -/
def verfahrenBeendet (eingangAntrag : Datum) (z : Zuruecknahme) (fortsetzungVonAmtsWegenAusgesprochen : Bool) : Option Ausgang :=
  (zuruecknahmeMoeglich eingangAntrag z).map fun m =>
    match m with
    | .besteht => if !z.nurAufAntrag && fortsetzungVonAmtsWegenAusgesprochen then .ausgeschlossen else .besteht
    | a => a

/-- **§ 11 Abs 1 Satz 3 letzter Halbsatz:** Wird **dieser Spruchteil** des angefochtenen Beschlusses im Umfang der Zurücknahme wirkungslos (und hat das
    Rechtsmittelgericht das festzustellen)? Ja, außer er ist ein Kostenzuspruch an andere Parteien; nur bei Zurücknahme während des Rechtsmittelverfahrens, sonst
    regelt der Halbsatz nichts.
    * @key 20003047/p11/abs1/satz3 -/
def beschlussWirkungslos (eingangAntrag : Datum) (z : Zuruecknahme) (spruchteilIstKostenzuspruchAnAndere : Bool) : Option Ausgang :=
  (zuruecknahmeMoeglich eingangAntrag z).map fun m =>
    if z.stadium != .rechtsmittelOffen then .nichtGeregelt
    else match m with
      | .besteht => if spruchteilIstKostenzuspruchAnAndere then .ausgeschlossen else .besteht
      | a => a

/-- **§ 11 Abs 3:** Ist die neuerliche Geltendmachung ausgeschlossen? Soweit wirksam auf den Anspruch verzichtet wurde; sonst regelt Abs 3 nichts.
    * @key 20003047/p11/abs3 -/
def neuerlicheGeltendmachung (wirksamerVerzicht : Bool) : Ausgang :=
  if wirksamerVerzicht then .ausgeschlossen else .nichtGeregelt

/-- **§ 12 Abs 1:** Ist das Verfahren anhängig? Mit dem Antrag bei Gericht, oder in einem von Amts wegen einzuleitenden Verfahren mit der ersten Verfahrenshandlung.
    * @key 20003047/p12/abs1 -/
def anhaengig (antragBeiGericht amtswegigEinzuleiten verfahrenshandlungVorgenommen : Bool) : Ausgang :=
  if antragBeiGericht || (amtswegigEinzuleiten && verfahrenshandlungVorgenommen) then .besteht else .ausgeschlossen

/-- **§ 12 Abs 2:** An welches Gericht ist zu überweisen, wenn derselbe Gegenstand bei mehreren an sich zuständigen Gerichten anhängig ist? An das mit dem früheren Tag der
    Anhängigkeit. Gleichtag: die Reihenfolge am selben Tag ist aus den Tagen nicht zu entnehmen (`offen`).
    * @key 20003047/p12/abs2 -/
inductive Vorrang where
  /-- Das erste Gericht. -/
  | erstes
  /-- Das zweite Gericht. -/
  | zweites
  /-- Aus den Tagen nicht bestimmbar. -/
  | offen
  deriving DecidableEq, Repr

/-- **§ 12 Abs 2:** Der Vorrang nach den Tagen der Anhängigkeit beider an sich zuständigen Gerichte.
    * @key 20003047/p12/abs2 -/
def vorrang (ersteAnhaengigkeit zweiteAnhaengigkeit : Tag) : Vorrang :=
  if ersteAnhaengigkeit < zweiteAnhaengigkeit then .erstes
  else if zweiteAnhaengigkeit < ersteAnhaengigkeit then .zweites
  else .offen

theorem einleitung_ausstrg_beispiele :
    amtswegigeEinleitung false = .ausgeschlossen ∧ amtswegigeEinleitung true = .besteht ∧
    zustellungSpaetestensMitErhebungen true false = .besteht ∧ zustellungSpaetestensMitErhebungen true true = .nichtGeregelt ∧
    zustellungSpaetestensMitErhebungen false false = .nichtGeregelt ∧ gegenstandZuBezeichnen true true = .besteht ∧
    gegenstandZuBezeichnen false true = .nichtGeregelt ∧ gegenstandZuBezeichnen true false = .nichtGeregelt := by decide

/-- Das Fehlen eines bestimmten Begehrens schadet nach § 9 Abs 1 nicht. -/
theorem bestimmtesBegehren_unerheblich (z s : Wertung) : antragHinreichend true z s = antragHinreichend false z s := rfl

theorem antragHinreichend_beispiele :
    antragHinreichend false .ja .ja = .besteht ∧ antragHinreichend true .ja .nein = .ausgeschlossen ∧
    antragHinreichend true .offen .ja = .offen := by decide

theorem bezifferung_beispiele :
    bezifferungAuffordern true false .ja = .besteht ∧ bezifferungAuffordern true false .nein = .nichtGeregelt ∧
    bezifferungAuffordern true false .offen = .offen ∧ bezifferungAuffordern true true .ja = .nichtGeregelt ∧
    bezifferungAuffordern false false .ja = .nichtGeregelt ∧ rechtsmittelGegenAufforderung = .ausgeschlossen := by decide

theorem unbeziffert_grenzen :
    zurueckweisungUnbeziffert 100 100 false true = .ausgeschlossen ∧ zurueckweisungUnbeziffert 100 101 false true = .besteht ∧
    zurueckweisungUnbeziffert 100 101 false false = .offen ∧ zurueckweisungUnbeziffert 100 101 true true = .ausgeschlossen := by decide

theorem anbringen_beispiele :
    anbringenMoeglich .schriftsatz = .besteht ∧ anbringenMoeglich .protokoll = .besteht ∧ anbringenMoeglich .telefonisch = .ausgeschlossen ∧ anbringenMoeglich .andere = .nichtGeregelt ∧
    kopienVomGericht false false .ja = .besteht ∧ kopienVomGericht false true .ja = .nichtGeregelt ∧
    kopienVomGericht true false .ja = .nichtGeregelt ∧ kopienVomGericht false false .nein = .nichtGeregelt ∧
    kopienVomGericht false false .offen = .offen := by decide

theorem vollstaendig_ausstrg_beispiele :
    vollstaendig ⟨true, true, .ja, false, false⟩ = .ja ∧ vollstaendig ⟨true, true, .ja, true, false⟩ = .nein ∧
    vollstaendig ⟨true, true, .ja, true, true⟩ = .ja ∧ vollstaendig ⟨false, true, .ja, false, true⟩ = .nein ∧
    vollstaendig ⟨true, false, .ja, false, true⟩ = .nein ∧ vollstaendig ⟨true, true, .offen, false, true⟩ = .offen := by decide

theorem verbesserung_ausstrg_beispiele :
    sofortigeZurueckweisung .ja = .ausgeschlossen ∧ sofortigeZurueckweisung .nein = .nichtGeregelt ∧
    sofortigeZurueckweisung .offen = .offen ∧ verbesserungsauftragGenuegt true true true true = .besteht ∧
    verbesserungsauftragGenuegt true false true true = .ausgeschlossen ∧ verbesserungsauftragGenuegt true true false true = .ausgeschlossen ∧
    verbesserungsauftragGenuegt true true true false = .ausgeschlossen ∧ verbesserungsauftragGenuegt false true true true = .nichtGeregelt ∧
    verbesserungsfristVerlaengerbar true = .ausgeschlossen ∧ verbesserungsfristVerlaengerbar false = .nichtGeregelt := by decide

theorem rechtzeitig10_beispiele :
    rechtzeitig10 ⟨2026, 3, 1⟩ 90 105 105 100 = some .besteht ∧ rechtzeitig10 ⟨2026, 3, 1⟩ 90 106 105 100 = some .nichtGeregelt ∧
    rechtzeitig10 ⟨2026, 3, 1⟩ 101 105 105 100 = some .ausgeschlossen ∧ rechtzeitig10 ⟨2004, 12, 31⟩ 90 105 105 100 = none ∧
    rechtzeitig10 ⟨2005, 1, 1⟩ 90 105 105 100 = some .besteht := by decide

theorem beleidigend_beispiele :
    beleidigendZurueckweisen .ja true = .besteht ∧ beleidigendZurueckweisen .ja false = .nichtGeregelt := by decide

theorem wohnort_ausstrg_beispiele :
    wohnortWeglassen ⟨2009, 6, 1⟩ .ja true = some .besteht ∧ wohnortWeglassen ⟨2009, 5, 31⟩ .ja true = none ∧
    wohnortWeglassen ⟨2026, 3, 1⟩ .ja false = some .ausgeschlossen ∧ wohnortWeglassen ⟨2026, 3, 1⟩ .offen true = some .offen := by decide

theorem zuruecknahme_beispiele :
    zuruecknahmeMoeglich ⟨2026, 3, 1⟩ ⟨true, .vorEntscheidungErsterInstanz, false, false⟩ = some .besteht ∧
    zuruecknahmeMoeglich ⟨2026, 3, 1⟩ ⟨true, .rechtsmittelOffen, true, false⟩ = some .besteht ∧
    zuruecknahmeMoeglich ⟨2026, 3, 1⟩ ⟨true, .rechtsmittelOffen, false, true⟩ = some .besteht ∧
    zuruecknahmeMoeglich ⟨2026, 3, 1⟩ ⟨true, .rechtsmittelOffen, false, false⟩ = some .ausgeschlossen ∧
    zuruecknahmeMoeglich ⟨2026, 3, 1⟩ ⟨false, .rechtsmittelOffen, true, true⟩ = some .ausgeschlossen ∧
    zuruecknahmeMoeglich ⟨2026, 3, 1⟩ ⟨true, .nachEntscheidungOhneRechtsmittel, true, true⟩ = some .ausgeschlossen ∧
    zuruecknahmeMoeglich ⟨2026, 3, 1⟩ ⟨true, .nachRechtsmittelentscheidung, true, true⟩ = some .ausgeschlossen ∧
    zuruecknahmeMoeglich ⟨2004, 12, 31⟩ ⟨true, .vorEntscheidungErsterInstanz, false, false⟩ = none := by decide

theorem beendet_beispiele :
    verfahrenBeendet ⟨2026, 3, 1⟩ ⟨true, .vorEntscheidungErsterInstanz, false, false⟩ true = some .besteht ∧
    verfahrenBeendet ⟨2026, 3, 1⟩ ⟨false, .vorEntscheidungErsterInstanz, false, false⟩ true = some .ausgeschlossen ∧
    verfahrenBeendet ⟨2026, 3, 1⟩ ⟨false, .vorEntscheidungErsterInstanz, false, false⟩ false = some .besteht ∧
    verfahrenBeendet ⟨2026, 3, 1⟩ ⟨true, .rechtsmittelOffen, false, false⟩ false = some .ausgeschlossen := by decide

theorem wirkungslos_ausstrg_beispiele :
    beschlussWirkungslos ⟨2026, 3, 1⟩ ⟨true, .rechtsmittelOffen, true, false⟩ false = some .besteht ∧
    beschlussWirkungslos ⟨2026, 3, 1⟩ ⟨true, .rechtsmittelOffen, true, false⟩ true = some .ausgeschlossen ∧
    beschlussWirkungslos ⟨2026, 3, 1⟩ ⟨true, .rechtsmittelOffen, false, false⟩ false = some .ausgeschlossen ∧
    beschlussWirkungslos ⟨2026, 3, 1⟩ ⟨true, .vorEntscheidungErsterInstanz, true, false⟩ false = some .nichtGeregelt ∧
    beschlussWirkungslos ⟨2004, 12, 31⟩ ⟨true, .rechtsmittelOffen, true, false⟩ false = none ∧
    neuerlicheGeltendmachung true = .ausgeschlossen ∧ neuerlicheGeltendmachung false = .nichtGeregelt := by decide

theorem anhaengig_beispiele :
    anhaengig true false false = .besteht ∧ anhaengig false true true = .besteht ∧ anhaengig false true false = .ausgeschlossen ∧
    anhaengig false false true = .ausgeschlossen ∧ vorrang 10 11 = .erstes ∧ vorrang 11 10 = .zweites ∧ vorrang 10 10 = .offen := by decide

theorem zuruecknahme_ab_2005 :
    zuruecknahmeMoeglich ⟨2005, 1, 1⟩ ⟨true, .vorEntscheidungErsterInstanz, false, false⟩ = some .besteht := by decide

end AustrianLawLean.AussStrG.Einleitung

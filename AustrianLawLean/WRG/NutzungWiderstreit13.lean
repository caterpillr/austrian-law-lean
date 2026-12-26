import AustrianLawLean.Grundlagen.Wertung

/-!
# Wasserrechtsgesetz 1959: Maß der Benutzung, Fischerei, Widerstreit, Mitbenutzung (§§ 13 bis 20 WRG)

Fassung: RIS, geltende Fassung vom 26. Dezember 2026, CC BY 4.0, WRG (Gesetzesnummer `10010290`): § 13 (`NOR40044086`), § 14 (`NOR12141155`), § 15 (`NOR40191812`), § 16 (`NOR40044087`), § 17 (`NOR40191813`), § 19 (`NOR12141159`), § 20 (`NOR12141089`). § 15 und § 17 gelten in dieser Fassung seit 26. April 2017. § 18 ist aufgehoben (§ 145 Abs 13 WRG).

Zitate:
* **§ 13 WRG:**
  * § 13 Abs 1 Satz 1: „Bei der Bestimmung des Maßes der Wasserbenutzung ist auf den Bedarf des Bewerbers sowie auf die bestehenden wasserwirtschaftlichen Verhältnisse, insbesondere auf das nach Menge und Beschaffenheit vorhandene Wasserdargebot mit Rücksicht auf den wechselnden Wasserstand, beim Grundwasser auch auf seine natürliche Erneuerung, sowie auf möglichst sparsame Verwendung des Wassers Bedacht zu nehmen.“
  * § 13 Abs 1 Satz 2: „Dabei sind die nach dem Stand der Technik möglichen und im Hinblick auf die bestehenden wasserwirtschaftlichen Verhältnisse gebotenen Maßnahmen vorzusehen.“
  * § 13 Abs 2: „Ergeben sich bei einer bestehenden Anlage Zweifel über das Maß der dem Berechtigten zustehenden Wassernutzung, so hat als Regel zu gelten, daß sich das Wasserbenutzungsrecht bloß auf den zur Zeit der Bewilligung maßgebenden Bedarf des Unternehmens erstreckt, sofern die Leistungsfähigkeit der Anlage nicht geringer ist.“
  * § 13 Abs 3: „Das Maß und die Art der Wasserbenutzung dürfen keinesfalls so weit gehen, daß Gemeinden, Ortschaften oder einzelnen Ansiedlungen das für die Abwendung von Feuersgefahren, für sonstige öffentliche Zwecke oder für Zwecke des Haus- und Wirtschaftsbedarfes ihrer Bewohner erforderliche Wasser entzogen wird.“
  * § 13 Abs 4 Satz 1: „Das Maß der Wasserbenutzung ist in der Bewilligung in der Weise zu beschränken, daß ein Teil des jeweiligen Zuflusses zur Erhaltung des ökologischen Zustandes des Gewässers sowie für andere, höherwertige Zwecke, insbesondere solche der Wasserversorgung, erhalten bleibt.“
  * § 13 Abs 4 Satz 2: „Ausnahmen hievon können befristet zugelassen werden, insoweit eine wesentliche Beeinträchtigung des öffentlichen Interesses nicht zu besorgen ist.“
* **§ 14 WRG:**
  * § 14: „Bei Wasserbauten aller Art ist dem Bewilligungswerber die Herstellung der zum Schutze der Sicherheit von Personen und Eigentum erforderlichen Vorkehrungen sowie der zur Aufrechterhaltung der bisherigen zur Vermeidung wesentlicher Wirtschaftserschwernisse notwendigen Verkehrsverbindungen (Brücken, Durchlässe und Wege) aufzuerlegen, sofern nicht die Herstellung solcher Verkehrsanlagen durch Zusammenlegung von Grundstücken oder auf andere geeignete Weise entbehrlich oder abgegolten wird.“
* **§ 15 WRG:**
  * § 15 Abs 1 Satz 1: „Die Fischereiberechtigten können anläßlich der Bewilligung von Vorhaben mit nachteiligen Folgen für ihre Fischwässer Maßnahmen zum Schutz der Fischerei begehren.“
  * § 15 Abs 1 Satz 2: „Dem Begehren ist Rechnung zu tragen, insoweit hiedurch das geplante Vorhaben nicht unverhältnismäßig erschwert wird.“
  * § 15 Abs 1 Satz 3: „Für sämtliche aus einem Vorhaben erwachsenden vermögensrechtlichen Nachteile gebührt den Fischereiberechtigten eine angemessene Entschädigung (§ 117).“
  * § 15 Abs 2: „Auf Antrag der Fischereiberechtigten oder der nach den landesgesetzlichen Vorschriften zur Wahrnehmung der Fischereiinteressen berufenen Stellen (Landesfischereirat, Fischereirevierausschüsse) sind Wasserstrecken oder Wasserflächen, die zum Laichen der Fische oder zur Entwicklung der jungen Brut besonders geeignet erscheinen, von der Wasserrechtsbehörde nach Anhörung der Parteien und Beteiligten (§ 102) gegen Widerruf als Laichschonstätten zu erklären, wenn nicht Rücksichten von überwiegender Bedeutung entgegenstehen.“
  * § 15 Abs 3: „Das gleiche gilt für die Erklärung entsprechender Wasserstrecken oder Wasserflächen als Winterlager der Fische.“
  * § 15 Abs 4 Satz 1: „In den Laichschonstätten ist während der von der Wasserrechtsbehörde zu bestimmenden Zeit jede mit einer Gefährdung des Laichens oder der Fischbrut verbundene Tätigkeit verboten, insbesondere das Abmähen und Ausreißen der im Wasserbette wurzelnden Pflanzen, die Entnahme von Sand, Schotter und Schlamm, das Fahren mit Wasserfahrzeugen, das Baden, die Errichtung von Uferbauten, das Fällen von Uferholz, das Eintreiben, Einlassen, Schwemmen und Tränken von Haustieren, namentlich von Wassergeflügel.“
  * § 15 Abs 4 Satz 2: „Die von der Wasserrechtsbehörde bestimmten Laichschonstätten kann der Fischereiberechtigte während der Laichzeit einzäunen, um das Einlassen, Schwemmen und Tränken von Haustieren zu verhindern.“
  * § 15 Abs 5: „In Winterlagern ist verboten, die Eisdecke zu entfernen oder Schlamm, Sand, Kies, Steine und Pflanzen zu entnehmen.“
  * § 15 Abs 6: „Die Wasserrechtsbehörde kann in einzelnen Fällen Ausnahmen von den in den Abs. 4 und 5 ausgesprochenen Verboten gestatten.“
  * § 15 Abs 7 Satz 1: „Die Fischereiberechtigten haben Laichschonstätten oder Winterlager durch Aufstellung von Zeichen oder durch Aufschriften kenntlich zu machen, jedoch außerhalb des Gewässers auf fremdem Grunde nur dann, wenn sie hiezu berechtigt sind.“
  * § 15 Abs 7 Satz 2: „Die mit der Erklärung als Laichschonstätten oder Winterlager zusammenhängenden Verbote (Abs. 4 und 5) sind von der Wasserrechtsbehörde durch Verfügung eines Anschlages an der Amtstafel der betreffenden Gemeinde kundzumachen.“
* **§ 16 WRG:**
  * § 16: „Treten geplante Wasserbenutzungen mit schon bestehenden Wasserrechten in Widerstreit, so ist der Bedarf der neuen Wasserbenutzungen – wenn nicht die Bestimmungen des achten Abschnittes Anwendung finden – erst nach Sicherung der auf bestehenden Wasserrechten beruhenden Ansprüche und unter den für das neue Unternehmen sich hieraus ergebenden Einschränkungen zu befriedigen.“
* **§ 17 WRG:**
  * § 17 Abs 1 Satz 1: „Stehen verschiedene Bewerbungen (§ 109) um geplante Wasserbenutzungen in Widerstreit, so gebührt jener der Vorzug, die dem öffentlichen Interesse (§ 105) besser dient.“
  * § 17 Abs 1 Satz 2: „Dabei sind die Bewerbungen vornehmlich auf die in einem anerkannten Rahmenplan dargestellte im öffentlichen Interesse gelegene Ordnung zu prüfen.“
  * § 17 Abs 2: „Die Bewilligung des sonach bevorzugten Unternehmens kann mit einer zeitlichen Beschränkung oder mit Bedingungen verbunden werden, die – ohne seine zweckmäßige Ausführung auszuschließen – eine entsprechende Berücksichtigung anderer Vorhaben ermöglichen.“
  * § 17 Abs 3 Satz 1: „Gestattet die Beurteilung nach Abs. 1 keine Entscheidung, so ist das vorhandene Wasser unter besonderer Bedachtnahme auf die Bedürfnisse der Wasserversorgung nach Rücksichten der Billigkeit, insbesondere durch den Gebrauch regelnde Bedingungen, in der Art zu verteilen, daß alle sich als gleichwertig darstellenden Ansprüche so weit als möglich und zweckmäßig befriedigt werden.“
  * § 17 Abs 3 Satz 2: „Ist dies nicht möglich, so sind vorzugsweise jene Bewerbungen zu berücksichtigen, welche die bessere Erreichung des angestrebten Zweckes oder eine geringere Rückwirkung auf Dritte erwarten lassen.“
* **§ 19 WRG:**
  * § 19 Abs 1: „Läßt sich die Benutzung des Wassers am zweckmäßigsten durch Mitbenutzung bestehender Stau- oder Wasserführungsanlagen erzielen, so kann der Berechtigte durch Bescheid der Wasserrechtsbehörde verhalten werden, die Mitbenutzung zu gestatten, wenn er hiedurch in der Ausübung des ihm zustehenden Wasserbenutzungsrechtes nicht erheblich beeinträchtigt wird und wenn entweder öffentliche Interessen die Einräumung des Mitbenutzungsrechtes erheischen oder die aus der Mitbenutzung zu gewärtigenden Vorteile wesentlich größer sind als die der bestehenden Anlage dadurch voraussichtlich erwachsenden Nachteile.“
  * § 19 Abs 2: „Der Mitbenutzungsberechtigte ist verpflichtet, die Kosten der etwa erforderlichen Abänderungen der bestehenden Anlagen zu tragen, einen entsprechenden Teil der für die Herstellung der mitbenutzten Anlagen aufgewendeten Kosten zu ersetzen und zur Instandhaltung einschließlich der Aufsicht und Wartung dieser Anlagen einen angemessenen Beitrag zu leisten (§ 117).“
  * § 19 Abs 3: „Außerdem gebührt dem durch die Mitbenutzung Belasteten eine angemessene Entschädigung (§ 117) für die durch die Einräumung der Mitbenutzung bewirkte Beeinträchtigung seines Benutzungsrechtes.“
  * § 19 Abs 4: „Kommen Stau- oder Wasserführungsanlagen von Eisenbahnen in Betracht, so ist im Einvernehmen mit der Eisenbahnbehörde vorzugehen.“
* **§ 20 WRG:**
  * § 20 Abs 1: „Bei Triebwerken an öffentlichen Gewässern hat die Wasserrechtsbehörde die infolge regelmäßig wiederkehrender Betriebseinstellungen oder infolge Stillstandes der Werke an Sonn- oder Feiertagen oder zur Nachtzeit oder aus sonstigen Anlässen jeweils tatsächlich ungenutzt abfließende Wassermenge innerhalb der Zeit der Betriebsunterbrechung für Zwecke der Benutzung des Gewässers an andere Bewerber zu vergeben, wenn und insolange hiedurch keine Beeinträchtigung des ordnungsmäßigen Betriebes der Werke oder anderer Rechte hervorgerufen wird.“
  * § 20 Abs 2: „Kommen mehrere Bewerber in Betracht, so sind auf die Verteilung der zu vergebenden Wassermenge die Bestimmungen des § 17 Abs. 3 sinngemäß anzuwenden.“
  * § 20 Abs 3: „Bedingt die Einräumung derartiger Benutzungsrechte eine Änderung der bestehenden Einrichtungen, so sind die Kosten dieser Änderung und die durch sie bedingte Erhöhung der Erhaltungs- und Betriebskosten von denjenigen zu tragen, denen die im Abs. 1 bezeichnete Benutzung des Gewässers gestattet wird.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 26. 12. 2026: Justiz, `WRG §13` (3 Treffer), `WRG §14` (1), `WRG §15` (21, zehn gelesen), `WRG §16` (0), `WRG §17` (1), `WRG §19` (6), `WRG §20` (0). VwGH: `WRG 1959 §13`, `§15`, `§17`, `§19`, je die ersten zehn Treffer geholt.

* **§ 15 Abs 1, OGH RS0142800** (`ECLI:AT:OGH0002:2026:RS0142800`): »Bei der nach § 15 Abs 1 WRG 1959 anlässlich der wasserrechtlichen Bewilligung ermittelten Entschädigung handelt es sich um eine Gesamtentschädigung für alle aus dem „Vorhaben“ resultierenden nachteiligen Wirkungen, mit denen die Wasserrechtsbehörde bei der Bewilligung „gerechnet“ hat. Der – weite – Gesetzestext steht der Berücksichtigung von vermögensrechtlichen Nachteilen von Fischereiberechtigten nicht entgegen, die durch den Weiterbetrieb einer bereits bestehenden Anlage über den Ablauf des ursprünglichen Befristungszeitraums hinaus bis zum Zeitpunkt der neuerlichen Bewilligung eingetreten sind. Der Begriff „Vorhaben“ erlaubt darunter auch die Weiterbenutzung einer bereits vorhandenen – vormals befristet bewilligten – Anlage bis zu ihrer neuerlichen wasserrechtlichen Bewilligung zu subsumieren.« Die Entschädigung erfasst auch den Weiterbetrieb bestehender Anlagen (`fischereiNachteil`).
* **§ 15 Abs 1, OGH RS0129005** (`ECLI:AT:OGH0002:2013:RS0129005`): »§ 15 WRG räumt dem Fischereiberechtigten eigenständige Rechte ein, die nicht durch Zwangsmaßnahmen im Sinne der §§ 60 ff WRG überwunden werden müssen. Sie sind für Nachteile aus einem wasserrechtlich bewilligungspflichtigen Vorhaben unabhängig davon zu entschädigen, ob damit auch eine Zwangsmaßnahme verbunden ist; dabei ist auf das konkrete Vorhaben abzustellen, das dem wasserrechtlichen Bewilligungsbescheid zugrunde liegt. Da nur die durch ein solches Vorhaben vorhersehbar verursachten Nachteile auszugleichen sind, kann ein rechtmäßiger Altbestand nicht außer Betracht bleiben.« Fischereiberechtigte sind unabhängig von Zwangsmaßnahmen zu entschädigen.
* **§ 15 und § 12 Abs 1, OGH RS0082219** (`ECLI:AT:OGH0002:1982:RS0082219`): »Fischereirechte zählen nicht zu den "bestehenden Rechten" im Sinne des § 12 Abs 1 WRG, die im Falle ihrer Beeinträchtigung durch die Erteilung einer Wasserbenutzungsbewilligung durch Einräumung von Zwangsrechten beseitigt oder beschränkt werden müssten.« Fischereirechte zählen nicht zu den bestehenden Rechten des § 12 (`WRG.Bewilligung.istBestehendesRecht`).
* **§ 14, OGH RS0011678** (`ECLI:AT:OGH0002:1985:RS0011678`): »War vor Errichtung einer Wasserbenutzungsanlage bereits ein Weg vorhanden und unterbricht der Wasserbau den Weg, hat die Wasserrechtsbehörde dem Wasserberechtigten die Herstellung einer Brücke aufzutragen; dieser hat sie dann auch zu erhalten. Wird hingegen eine Brücke erst später zum Nutzen eines Anrainers errichtet, obliegt die Erhaltungspflicht allein ihm. Ein Schadenersatzanspruch gegen den Wasserberechtigten käme nur bei bewilligungswidriger Ausübung des Wasserbenutzungsrechtes in Betracht.« Zur Brücke bei unterbrochenem Weg; die Erhaltungspflicht ist nicht modelliert.
* **§ 19 Abs 2 und 3, OGH RS0087620** (`ECLI:AT:OGH0002:1995:RS0087620`): »Dem durch ein Mitbenutzungsrecht Belasteten gebührt Entschädigung a) als Ersatz der Kosten allfälliger, vom Belasteten vorgenommener Abänderungen der bestehenden Anlagen in voller Höhe; b) als Ersatz der anteiligen Kosten für die Herstellung der mitbenutzten Anlagen anteilsmäßig nach den Nutzenanteilen der Wasserberechtigten an der mitbenutzten Anlage; c) als Beitrag zum Instandhaltungsaufwand, Wartungsaufwand und Aufsichtsaufwand anteilsmäßig nach den Nutzenanteilen der Wasserberechtigten an der mit benutzten Anlage; d) als Entschädigung für die verringerte Benutzbarkeit, somit eine vermögensrechtliche Schadloshaltung.« Zu den Bestandteilen der Leistungen des Mitbenutzungsberechtigten (`mitbenutzungsLeistungen`).
* **§ 19 Abs 1, VwGH Ra 2025/07/0291** (20. 7. 2026, `ECLI:AT:VWGH:2026:RA2025070291.L01`): »um ein Mitbenutzungsrecht an Stau- oder Wasserführungsanlagen iSd § 19 WRG 1959 beanspruchen zu können, ein eigenes Wasserbenutzungsrecht des Mitbenutzungsbewerbers erforderlich.« Deshalb verlangt `mitbenutzungVoraussetzungen` das eigene Recht.

## Annahmen

* ‚dem öffentlichen Interesse besser dient‘ (§ 17 Abs 1) und „die bessere Erreichung des angestrebten Zweckes“ (Abs 3) sind Wertungen; der Vorzug ist `offen`, wenn die Wertung offen ist.
* § 16: „wenn nicht die Bestimmungen des achten Abschnittes Anwendung finden“: Ob Zwangsrechte in Frage kommen, ist eine Eingabe.
* § 19 Abs 1: Die Behörde „kann“ verhalten; `ja` heißt: Die Voraussetzungen liegen vor, nicht dass sie muss.

## Befunde

* **Befund in Alltagssprache (`zweifel_alter_bedarf`):** Ist unklar, wie viel Wasser eine alte Anlage nutzen darf, gilt meist nur der Bedarf von damals.
* **Alter Bedarf als Regel (`zweifel_alter_bedarf`):** Bei Zweifeln über das Maß einer bestehenden Anlage erstreckt sich das Recht in der Regel bloß auf den Bedarf zur Zeit der Bewilligung, wenn die Anlage nicht weniger leisten kann.
* **Restwasser (`restwasser_ausnahme_nur_befristet`):** Die Ausnahme von der Restwasserbeschränkung geht nur befristet und ohne wesentliche Beeinträchtigung.
* **Mitbenutzung: zwei Bedingungen und eine von zwei weiteren (`mitbenutzung_bedingungen`):** am zweckmäßigsten durch Mitbenutzung und nicht erheblich beeinträchtigt, dazu öffentliches Interesse oder wesentlich größere Vorteile.
* **Fischerei (`winterlager_baden_nicht_genannt`):** Laichschonstätten verbieten auch das Baden; in Winterlagern zählt § 15 Abs 5 das Baden nicht auf.

## Nicht modelliert

* Die Verteilungsmengen, die Kosten und Beiträge (§§ 19 Abs 2, 3, 20 Abs 3) sind nur als Anspruchsgrund erfasst; die Höhe nach § 117 ist nicht gelesen.
* @nicht-modelliert p13/abs1/satz1: Abwägungsgesichtspunkte für das Maß, Ergebnis ist ein behördlicher Wert
* @nicht-modelliert p13/abs1/satz2: Vorgabe für Maßnahmen ohne eigene Rechtsfolge
* @nicht-modelliert p13/abs4/satz1: Vorgabe, wie das Maß im Bescheid zu beschränken ist; der Umfang ist eine fachliche Größe (die Ausnahme steht in `restwasserAusnahme`)
* @nicht-modelliert p15/abs7/satz2: Kundmachungsanordnung an die Behörde
* @nicht-modelliert p17/abs1/satz2: Prüfungsmaßstab anerkannter Rahmenplan, fließt in die Wertung ein
* @nicht-modelliert p17/abs2: Gestaltungsbefugnis im Bescheid (Befristung, Bedingungen)
* @nicht-modelliert p19/abs4: Einvernehmen mit der Eisenbahnbehörde, Verfahren

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 13 bis 20 WRG: Maß und Art, Restwasser, Verkehrsanlagen, Fischerei und Schonstätten, Widerstreit, Mitbenutzung, ungenutztes Wasser | `zweifel_alter_bedarf`, `mitbenutzung_bedingungen`, `winterlager_baden_nicht_genannt`

namespace AustrianLawLean.WRG.NutzungWiderstreit13

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- § 13 Abs 2 WRG: Bestehen Zweifel über das Maß, ist in der Regel nur der Bedarf zur Zeit der Bewilligung erfasst, wenn die Anlage nicht weniger leisten kann. `bedarf` und `leistung` in derselben Einheit;
    `none`: Die Regel greift nicht (keine Zweifel oder die Leistung liegt unter dem Bedarf).
    @key p13/abs2 -/
def zweifelMass (zweifel : Bool) (bedarfBeiBewilligung leistungsfaehigkeit : Nat) : Option Nat :=
  if zweifel && decide (bedarfBeiBewilligung ≤ leistungsfaehigkeit) then some bedarfBeiBewilligung else none

/-- § 13 Abs 3 WRG: Überschreitet das Maß oder die Art die Grenze („keinesfalls“), weil Gemeinden, Ortschaften oder Ansiedlungen erforderliches Wasser entzogen wird?
    `ja` heißt: nicht zulässig. Erforderlich ist Wasser für Feuerschutz, öffentliche Zwecke oder Haus- und Wirtschaftsbedarf.
    @key p13/abs3 -/
def entziehtErforderliches (feuerschutz oeffentlich hausUndWirtschaft : Wertung) : Wertung := (feuerschutz.oder oeffentlich).oder hausUndWirtschaft

/-- § 13 Abs 4 Satz 2 WRG: Ist eine Ausnahme von der Restwasserbeschränkung möglich? Nur befristet und nur, soweit keine wesentliche Beeinträchtigung des öffentlichen Interesses zu besorgen ist.
    @key p13/abs4/satz2 -/
def restwasserAusnahme (befristet : Bool) (wesentlicheBeeintraechtigungZuBesorgen : Wertung) : Wertung :=
  if befristet then wesentlicheBeeintraechtigungZuBesorgen.nicht else .nein

/-- § 14 WRG: Sind Verkehrsverbindungen (oder Sicherheitsvorkehrungen) aufzuerlegen? Sicherheitsvorkehrungen immer, wenn erforderlich; Verkehrsverbindungen nicht, wenn sie anders entbehrlich oder abgegolten sind.
    @key p14/t1 -/
def verkehrsverbindungAufzuerlegen (erforderlichZurVermeidungWesentlicherErschwernis entbehrlichOderAbgegolten : Wertung) : Wertung :=
  erforderlichZurVermeidungWesentlicherErschwernis.und entbehrlichOderAbgegolten.nicht

/-- § 15 Abs 1 WRG: Ist einem Begehren auf Schutzmaßnahmen Rechnung zu tragen? Soweit das Vorhaben nicht unverhältnismäßig erschwert wird.
    @key p15/abs1/satz1
    @key p15/abs1/satz2 -/
def fischereiMassnahme (begehrt nachteiligeFolgen : Bool) (unverhaeltnismaessigErschwert : Wertung) : Wertung :=
  if begehrt && nachteiligeFolgen then unverhaeltnismaessigErschwert.nicht else .nein

/-- § 15 Abs 1 Satz 3 WRG: Gebührt Fischereiberechtigten eine angemessene Entschädigung? Für vermögensrechtliche Nachteile, die aus einem Vorhaben erwachsen, auch aus dem Weiterbetrieb bestehender Anlagen (OGH RS0142800).
    @key p15/abs1/satz3 -/
def fischereiNachteil (nachteilAusVorhaben vermoegensrechtlich : Wertung) : Wertung := nachteilAusVorhaben.und vermoegensrechtlich

/-- Wozu eine Strecke oder Fläche erklärt werden soll. -/
inductive Schonstaette where
  /-- Laichschonstätte (§ 15 Abs 2). -/
  | laich
  /-- Winterlager (§ 15 Abs 3). -/
  | winterlager
  deriving DecidableEq, Repr

/-- § 15 Abs 2 und 3 WRG: Ist die Strecke zu erklären (gegen Widerruf)? Antrag eines Fischereiberechtigten oder der zuständigen Stelle, besonders geeignet, keine überwiegenden Rücksichten entgegen.
    Für beide Arten gleich.
    @key p15/abs2
    @key p15/abs3 -/
def schonstaetteZuErklaeren (antrag : Bool) (besondersGeeignet ueberwiegendeRuecksichtenEntgegen : Wertung) : Wertung :=
  if antrag then besondersGeeignet.und ueberwiegendeRuecksichtenEntgegen.nicht else .nein

/-- Die in § 15 Abs 4 und 5 genannten und einige andere Tätigkeiten. -/
inductive Taetigkeit where
  | pflanzenEntnehmen
  | sandSchotterSchlammEntnehmen
  | wasserfahrzeugFahren
  | baden
  | uferbauErrichten
  | uferholzFaellen
  | haustiereEintreiben
  | eisdeckeEntfernen
  | kiesOderSteineEntnehmen
  | andere
  deriving DecidableEq, Repr

/-- § 15 Abs 4 und 5 WRG: Ist die Tätigkeit verboten? Laichschonstätte: während der bestimmten Zeit jede gefährdende Tätigkeit, die Beispiele des Abs 4 eingeschlossen. Winterlager: die
    abschließende Liste des Abs 5. `gefaehrdet` betrifft nur `andere` in der Laichschonstätte.
    @key p15/abs4/satz1
    @key p15/abs5 -/
def verboten (ort : Schonstaette) (t : Taetigkeit) (zurBestimmtenZeit : Bool) (gefaehrdet : Wertung) : Wertung :=
  match ort with
  | .laich =>
      if !zurBestimmtenZeit then .nein
      else match t with
      | .andere => gefaehrdet
      | .eisdeckeEntfernen => gefaehrdet
      | .kiesOderSteineEntnehmen => gefaehrdet
      | _ => .ja
  | .winterlager =>
      match t with
      | .eisdeckeEntfernen => .ja
      | .sandSchotterSchlammEntnehmen => .ja
      | .kiesOderSteineEntnehmen => .ja
      | .pflanzenEntnehmen => .ja
      | _ => .nein

/-- § 15 Abs 6 WRG: Eine Ausnahme von den Verboten im Einzelfall ist Ermessen („kann“). `verboten` ist das Ergebnis oben.
    @key p15/abs6 -/
def ausnahmeMoeglich (verbotenNachAbs4Oder5 : Wertung) : Bool := decide (verbotenNachAbs4Oder5 = .ja)

/-- § 15 Abs 4 Satz 2 WRG: Darf die fischereiberechtigte Person eine Laichschonstätte einzäunen? Während der Laichzeit, um Haustiere fernzuhalten.
    @key p15/abs4/satz2 -/
def einzaeunenErlaubt (laichschonstaette laichzeit : Bool) : Bool := laichschonstaette && laichzeit

/-- § 15 Abs 7 Satz 1 WRG: Darf die fischereiberechtigte Person das Zeichen dort aufstellen? Außerhalb des Gewässers auf fremdem Grund nur, wenn sie dazu berechtigt ist.
    @key p15/abs7/satz1 -/
def zeichenZulaessig (ausserhalbAufFremdemGrund berechtigt : Bool) : Bool := !ausserhalbAufFremdemGrund || berechtigt

/-- § 16 WRG: Ist eine neue Wasserbenutzung bei Widerstreit mit bestehenden Rechten erst nach diesen zu befriedigen? Nicht, wenn die Bestimmungen des achten Abschnitts (Zwangsrechte) Anwendung finden.
    @key p16/t1 -/
def bestehendesGehtVor (widerstreit achterAbschnittAnwendbar : Bool) : Bool := widerstreit && !achterAbschnittAnwendbar

/-- Der Vorrang zwischen zwei widerstreitenden Bewerbungen. -/
inductive Vorzug where
  | erste
  | zweite
  /-- Abs 1 gestattet keine Entscheidung: Das Wasser ist nach Billigkeit zu verteilen (Abs 3 Satz 1). -/
  | verteilenNachBilligkeit
  /-- Nicht entscheidbar. -/
  | offen
  deriving DecidableEq, Repr

/-- § 17 Abs 1 und Abs 3 WRG: Welche von zwei Bewerbungen. `interesse`: dient die erste dem öffentlichen Interesse besser (`ja`), die zweite (`nein`) oder ist es nicht entscheidbar (`offen`)?
    `verteilbar`: lässt sich das Wasser verteilen? `zweckErste`: Lässt die erste die bessere Erreichung des Zwecks oder geringere Rückwirkung erwarten (`ja`), die zweite (`nein`)?
    @key p17/abs1/satz1
    @key p17/abs3/satz1
    @key p17/abs3/satz2 -/
def vorzug (interesse : Wertung) (verteilbar : Bool) (zweckErste : Wertung) : Vorzug :=
  match interesse with
  | .ja => .erste
  | .nein => .zweite
  | .offen =>
      if verteilbar then .verteilenNachBilligkeit
      else match zweckErste with
      | .ja => .erste
      | .nein => .zweite
      | .offen => .offen

/-- § 19 Abs 1 WRG: Liegen die Voraussetzungen vor, die Mitbenutzung anzuordnen? `amZweckmaessigsten`: Die Benutzung lässt sich so am zweckmäßigsten erzielen. Dazu braucht der Bewerber ein eigenes Wasserbenutzungsrecht (VwGH Ra 2025/07/0291).
    @key p19/abs1 -/
def mitbenutzungVoraussetzungen (eigenesRechtDesBewerbers amZweckmaessigsten berechtigterNichtErheblichBeeintraechtigt oeffentlichesInteresse vorteileWesentlichGroesser : Wertung) : Wertung :=
  eigenesRechtDesBewerbers.und ((amZweckmaessigsten.und berechtigterNichtErheblichBeeintraechtigt).und (oeffentlichesInteresse.oder vorteileWesentlichGroesser))

/-- Die Leistungen der mitbenutzenden Person (§ 19 Abs 2 und 3). -/
inductive Leistung where
  | abaenderungskosten
  | herstellungskostenTeil
  | instandhaltungsbeitrag
  | entschaedigungFuerBeeintraechtigung
  deriving DecidableEq, Repr

/-- § 19 Abs 2 und 3 WRG: Die Leistungen, die bei Anordnung anfallen; die Abänderungskosten nur, wenn Abänderungen erforderlich sind.
    @key p19/abs2
    @key p19/abs3 -/
def mitbenutzungsLeistungen (abaenderungenErforderlich beeintraechtigt : Bool) : List Leistung :=
  (if abaenderungenErforderlich then [.abaenderungskosten] else []) ++ [.herstellungskostenTeil, .instandhaltungsbeitrag] ++
    (if beeintraechtigt then [.entschaedigungFuerBeeintraechtigung] else [])

/-- § 20 Abs 1 WRG: Ist ungenutzt abfließendes Wasser eines Triebwerks an einem öffentlichen Gewässer an andere zu vergeben? Nur insolange keine Beeinträchtigung des Betriebs oder anderer Rechte eintritt.
    @key p20/abs1 -/
def ungenutztesWasserZuVergeben (triebwerkAnOeffentlichemGewaesser tatsaechlichUngenutzt : Bool) (beeintraechtigt : Wertung) : Wertung :=
  if triebwerkAnOeffentlichemGewaesser && tatsaechlichUngenutzt then beeintraechtigt.nicht else .nein

/-- § 20 Abs 2 WRG: Bei mehreren Bewerbern ist § 17 Abs 3 sinngemäß anzuwenden (Billigkeit, sonst Zweck und Rückwirkung).
    @key p20/abs2 -/
def mehrereBewerber (verteilbar : Bool) (zweckErste : Wertung) : Vorzug := vorzug .offen verteilbar zweckErste

/-- Wer die Änderungskosten trägt. -/
inductive Traeger where
  /-- Die, denen die Benutzung gestattet wird. -/
  | neueBenutzer
  deriving DecidableEq, Repr

/-- § 20 Abs 3 WRG: Wer trägt die Kosten einer nötigen Änderung der Einrichtungen und die dadurch erhöhten Erhaltungs- und Betriebskosten? `none`, wenn keine Änderung nötig ist.
    @key p20/abs3 -/
def kostenAenderung (aenderungNoetig : Bool) : Option Traeger := if aenderungNoetig then some .neueBenutzer else none

/-- Bei Zweifeln und ausreichender Leistung gilt der alte Bedarf; beide Grenzen. -/
theorem zweifel_alter_bedarf :
    zweifelMass true 100 100 = some 100 ∧ zweifelMass true 100 200 = some 100 ∧ zweifelMass true 100 99 = none ∧ zweifelMass false 100 200 = none := by
  decide

/-- Ein entzogener Bedarf genügt. -/
theorem wrg_entziehung_beispiele :
    entziehtErforderliches .ja .nein .nein = .ja ∧ entziehtErforderliches .nein .ja .nein = .ja ∧ entziehtErforderliches .nein .nein .ja = .ja ∧
    entziehtErforderliches .nein .nein .nein = .nein ∧ entziehtErforderliches .nein .nein .offen = .offen := by
  decide

/-- Die Ausnahme vom Restwasser gibt es nur befristet. -/
theorem restwasser_ausnahme_nur_befristet (w : Wertung) :
    restwasserAusnahme false w = .nein ∧ restwasserAusnahme true .nein = .ja ∧ restwasserAusnahme true .ja = .nein ∧
    restwasserAusnahme true .offen = .offen := by
  cases w <;> decide

/-- Verkehrsverbindung: erforderlich und nicht anders erledigt. -/
theorem verkehr_beispiele :
    verkehrsverbindungAufzuerlegen .ja .nein = .ja ∧ verkehrsverbindungAufzuerlegen .ja .ja = .nein ∧ verkehrsverbindungAufzuerlegen .nein .nein = .nein ∧
    verkehrsverbindungAufzuerlegen .ja .offen = .offen := by
  decide

/-- Begehren der Fischerei: nur bei nachteiligen Folgen und soweit nicht unverhältnismäßig; Entschädigung folgt dem Nachteil. -/
theorem fischerei_massnahme_beispiele :
    fischereiMassnahme true true .nein = .ja ∧ fischereiMassnahme true true .ja = .nein ∧ fischereiMassnahme true false .nein = .nein ∧
    fischereiMassnahme false true .nein = .nein ∧ fischereiMassnahme true true .offen = .offen ∧ fischereiNachteil .ja .ja = .ja ∧
    fischereiNachteil .ja .nein = .nein ∧ fischereiNachteil .nein .ja = .nein := by
  decide

/-- Schonstätte: Antrag, Eignung und keine überwiegenden Rücksichten. -/
theorem schonstaette_beispiele :
    schonstaetteZuErklaeren true .ja .nein = .ja ∧ schonstaetteZuErklaeren false .ja .nein = .nein ∧ schonstaetteZuErklaeren true .nein .nein = .nein ∧
    schonstaetteZuErklaeren true .ja .ja = .nein ∧ schonstaetteZuErklaeren true .ja .offen = .offen := by
  decide

/-- In Winterlagern ist das Baden nicht unter den Verboten des Abs 5, in Laichschonstätten während der Zeit schon. -/
theorem winterlager_baden_nicht_genannt :
    verboten .laich .baden true .nein = .ja ∧ verboten .laich .baden false .ja = .nein ∧
    verboten .winterlager .eisdeckeEntfernen false .nein = .ja ∧ verboten .winterlager .kiesOderSteineEntnehmen true .nein = .ja ∧
    verboten .winterlager .pflanzenEntnehmen true .nein = .ja ∧ verboten .winterlager .sandSchotterSchlammEntnehmen true .nein = .ja ∧
    verboten .winterlager .wasserfahrzeugFahren true .ja = .nein ∧ verboten .laich .andere true .ja = .ja ∧ verboten .laich .andere true .offen = .offen ∧
    verboten .laich .eisdeckeEntfernen true .nein = .nein ∧ verboten .laich .kiesOderSteineEntnehmen true .ja = .ja ∧
    verboten .laich .uferholzFaellen true .nein = .ja ∧ verboten .winterlager .baden true .ja = .nein := by
  decide

/-- Ausnahmen nur vom Verbot; Zaun nur in der Laichzeit; Zeichen auf fremdem Grund nur mit Berechtigung. -/
theorem fischerei_rechte_beispiele :
    ausnahmeMoeglich .ja = true ∧ ausnahmeMoeglich .nein = false ∧ ausnahmeMoeglich .offen = false ∧
    einzaeunenErlaubt true true = true ∧ einzaeunenErlaubt true false = false ∧ einzaeunenErlaubt false true = false ∧
    zeichenZulaessig true true = true ∧ zeichenZulaessig true false = false ∧ zeichenZulaessig false false = true := by
  decide

/-- Bestehende Rechte gehen vor, außer der achte Abschnitt greift. -/
theorem bestehendes_vor_neu :
    bestehendesGehtVor true false = true ∧ bestehendesGehtVor true true = false ∧ bestehendesGehtVor false false = false := by
  decide

/-- Vorzug: öffentliches Interesse, sonst Verteilung, sonst Zweck. -/
theorem vorzug_rangfolge :
    vorzug .ja false .nein = .erste ∧ vorzug .nein true .ja = .zweite ∧ vorzug .offen true .ja = .verteilenNachBilligkeit ∧
    vorzug .offen false .ja = .erste ∧ vorzug .offen false .nein = .zweite ∧ vorzug .offen false .offen = .offen ∧
    mehrereBewerber true .ja = .verteilenNachBilligkeit ∧ mehrereBewerber false .nein = .zweite := by
  decide

/-- Mitbenutzung: beide ersten Bedingungen und eine der zwei weiteren. -/
theorem mitbenutzung_bedingungen :
    mitbenutzungVoraussetzungen .ja .ja .ja .ja .nein = .ja ∧ mitbenutzungVoraussetzungen .ja .ja .ja .nein .ja = .ja ∧
    mitbenutzungVoraussetzungen .ja .ja .ja .nein .nein = .nein ∧ mitbenutzungVoraussetzungen .ja .ja .nein .ja .ja = .nein ∧
    mitbenutzungVoraussetzungen .ja .nein .ja .ja .ja = .nein ∧ mitbenutzungVoraussetzungen .nein .ja .ja .ja .ja = .nein ∧
    mitbenutzungVoraussetzungen .ja .ja .ja .offen .nein = .offen := by
  decide

/-- Die Leistungen hängen von den Abänderungen und der Beeinträchtigung ab. -/
theorem leistungen_beispiele :
    mitbenutzungsLeistungen true true = [.abaenderungskosten, .herstellungskostenTeil, .instandhaltungsbeitrag, .entschaedigungFuerBeeintraechtigung] ∧
    mitbenutzungsLeistungen false false = [.herstellungskostenTeil, .instandhaltungsbeitrag] := by
  decide

/-- Ungenutztes Wasser: nur am Triebwerk an öffentlichem Gewässer ohne Beeinträchtigung; Kosten beim neuen Benutzer. -/
theorem ungenutzt_beispiele :
    ungenutztesWasserZuVergeben true true .nein = .ja ∧ ungenutztesWasserZuVergeben true true .ja = .nein ∧
    ungenutztesWasserZuVergeben false true .nein = .nein ∧ ungenutztesWasserZuVergeben true false .nein = .nein ∧
    ungenutztesWasserZuVergeben true true .offen = .offen ∧ kostenAenderung true = some .neueBenutzer ∧ kostenAenderung false = none := by
  decide

end AustrianLawLean.WRG.NutzungWiderstreit13

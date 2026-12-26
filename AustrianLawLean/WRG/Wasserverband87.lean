import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.WRG.Wassergenossenschaft73
import AustrianLawLean.WRG.Mitgliedschaft80

/-!
# Wasserverbände: Zweck, Mitglieder, Organe, Sanierungsplan, Aufsicht (§§ 87 bis 97 WRG)

Stimmen, Fristen, Ausscheiden, Grundlast und Auflösung kommen aus dem gemeinsamen Kern (`WRG.Wassergenossenschaft73`, `WRG.Mitgliedschaft80`); hier stehen die Besonderheiten des Verbandes.

Fassung: RIS, geltende Fassung vom 26. Dezember 2026, CC BY 4.0, WRG (Gesetzesnummer `10010290`): § 87 (`NOR40050964`), § 88 (`NOR40151470`), § 88a (`NOR12143793`), § 88b (`NOR12143794`), § 88c (`NOR12143795`), § 88d (`NOR12143796`), § 88e (`NOR12143797`), § 88f (`NOR12143798`), § 88g (`NOR12143799`), § 89 (`NOR12143800`), § 90 (`NOR12143801`), § 91 (`NOR12143802`), § 92 (`NOR12143803`), § 93 (`NOR12143804`), § 94 (`NOR40151471`), § 95 (`NOR12143806`), § 95a (`NOR12143807`), § 95b (`NOR12143808`), § 95c (`NOR12143809`), § 96 (`NOR12143810`), § 97 (`NOR40151472`).

Zitate:
* **§ 87 WRG:**
  * § 87 Abs 1 Satz 1: „Zu den im § 73 genannten Zwecken können, wenn sich die vorgesehenen Maßnahmen über den Bereich mehrerer Gemeinden erstrecken, auch Wasserverbände als Körperschaften öffentlichen Rechtes gebildet werden.“
  * § 87 Abs 1 Satz 2: „Die Beschränkung auf einzelne der genannten Zwecke oder die Vereinigung verschiedener Zwecke ist zulässig.“
  * § 87 Abs 1 Satz 3: „Neben den wasserbaulichen oder wasserwirtschaftlichen Maßnahmen können auch mit ihnen zusammenhängende oder durch sie bedingte Aufgaben zusätzlicher Verbandszweck sein.“
  * § 87 Abs 1 Satz 4: „Zusätzliche Verbandszwecke sind nur zulässig, soweit dadurch nicht die Erfüllung eines in Abs. 1 genannten Zweckes beeinträchtigt wird.“
  * § 87 Abs 2 Satz 1: „Als Mitglieder eines Wasserverbandes kommen in Betracht“
  * § 87 Abs 2 lit a: „Gebietskörperschaften,“
  * § 87 Abs 2 lit b: „Wassergenossenschaften,“
  * § 87 Abs 2 lit c: „zur Erhaltung öffentlicher Verkehrswege (Eisenbahn, Straße, Wasserwege) Verpflichtete.“
  * § 87 Abs 3 Satz 1: „Als Mitglied eines Wasserverbandes kommt auch in Betracht, wer Gewässer nicht bloß geringfügig beeinträchtigt oder in Anspruch nimmt.“
  * § 87 Abs 3 Satz 2: „Die Mitgliedschaft von Gebietskörperschaften auf Grund eines anderen mit den Verbandszwecken in Beziehung stehenden Titels ist nicht ausgeschlossen.“
  * § 87 Abs 4: „Nach Maßgabe der Satzung können im Einvernehmen zwischen dem Wasserverband und den Betroffenen im Abs. 2 und 3 genannte Rechtsträger auch nachträglich einbezogen werden.“
  * § 87 Abs 5: „Der Wasserverband ist verpflichtet, soweit der Zweck des Verbandes nicht geändert wird, benachbarte oder im Bereich des Verbandsunternehmens befindliche Rechtsträger nach Abs. 2 und 3 nachträglich einzubeziehen, wenn ihnen hiedurch wesentliche Vorteile und den bisherigen Mitgliedern keine wesentlichen Nachteile erwachsen können.“
  * § 87 Abs 6: „Auf Verlangen eines Wasserverbandes sind Gebietskörperschaften, zur Erhaltung öffentlicher Verkehrswege Verpflichtete und sonstige Personen, die aus seinen Einrichtungen und Maßnahmen einen wesentlichen Nutzen ziehen oder die Erfüllung seiner Aufgaben durch eine zulässige wirtschaftliche Tätigkeit fühlbar zu beeinträchtigen vermögen, von der Behörde zum Beitritt zu verhalten, wenn nicht öffentliche Interessen entgegenstehen.“
  * § 87 Abs 7: „Der Wasserverband ist berechtigt, von den neu hinzukommenden Mitgliedern einen angemessenen Beitrag zu den bisherigen Aufwendungen sowie die vorherige Entrichtung der ihm durch den Beitritt etwa verursachten besonderen Kosten zu verlangen.“
* **§ 88 WRG:**
  * § 88 Abs 1 Satz 1: „Ein Wasserverband wird gebildet“
  * § 88 Abs 1 lit a: „durch Anerkennung einer freien Vereinbarung der daran Beteiligten (freiwilliger Wasserverband),“
  * § 88 Abs 1 lit b: „durch Anerkennung eines Mehrheitsbeschlusses der Beteiligten und gleichzeitige Beiziehung der widerstrebenden Minderheit (Wasserverband mit Beitrittszwang),“
  * § 88 Abs 1 lit c: „durch Bescheid des Landeshauptmannes (Zwangsverband).“
  * § 88 Abs 2 Satz 1: „Der Anerkennungsbescheid schließt die Genehmigung der Satzungen in sich.“
  * § 88 Abs 2 Satz 2: „Der Wasserverband erlangt Rechtspersönlichkeit als Körperschaft öffentlichen Rechtes, wenn gegen einen Bescheid gemäß Abs. 1 kein ordentliches Rechtsmittel mehr ergriffen werden kann.“
  * § 88 Abs 3: „Zur Bildung eines Wasserverbandes sind mindestens drei Beteiligte erforderlich.“
  * § 88 Abs 4: „Mangels anderweitiger Vereinbarung tritt durch die Bildung eines Wasserverbandes keine Änderung in bestehenden Wasserberechtigungen oder im Eigentum von Wasseranlagen ein.“
* **§ 88a WRG:**
  * § 88a Abs 1 Satz 1: „Wenn über Zweck, Umfang und Art eines Unternehmens keine Vereinbarung aller Beteiligten (§ 87 Abs. 2 und 3) zustande kommt, das Unternehmen aber von einer Mehrheit der Beteiligten begehrt wird und von unzweifelhaftem Nutzen ist, sich ferner ohne Ausdehnung auf das Gemeindegebiet oder auf Liegenschaften oder Anlagen einer widerstrebenden Minderheit technisch und wirtschaftlich nicht zweckmäßig durchführen läßt, hat die Behörde die widerstrebenden Beteiligten auf Antrag der Mehrheit durch Bescheid dem zu bildenden Wasserverband als Mitglied beizuziehen.“
  * § 88a Abs 1 Satz 2: „Unter den gleichen Voraussetzungen kann ein freiwilliger Wasserverband in einen Wasserverband mit Beitrittszwang umgebildet werden.“
  * § 88a Abs 2: „Beteiligte, denen aus der Teilnahme am Verbandsunternehmen kein Nutzen erwächst, können zum Beitritt nur insoweit verhalten werden, als sie durch unmittelbare oder mittelbare Änderung der Abflußverhältnisse oder der Bodengestaltung, durch Verunreinigung von Gewässern oder durch sonstige Eingriffe in den Wasserhaushalt das Verbandsunternehmen mitveranlaßt haben.“
  * § 88a Abs 3 Satz 1: „Die Behörde hat nach Ermittlung aller für die Bildung des Wasserverbandes maßgebenden Umstände zunächst den Umfang des Unternehmens klarzustellen und zu bestimmen, welche Beteiligten (§ 87 Abs. 2 und 3) und in welchem Ausmaß sie bei Bildung des Wasserverbandes als beteiligt anzusehen sind.“
  * § 88a Abs 3 Satz 2: „Hierauf ist das Verhältnis der für und der gegen das Unternehmen abgegebenen Stimmen zu ermitteln; wer sich nicht oder nicht bestimmt erklärt hat, ist den für das Unternehmen Stimmenden beizuzählen.“
  * § 88a Abs 4: „Die zur Geltendmachung des Beitrittszwanges erforderliche Mehrheit ist nach dem Maßstab für die Aufteilung der Kosten (§ 88d) zu berechnen.“
  * § 88a Abs 5: „Ergibt sich nicht die gesetzlich erforderliche Stimmenmehrheit oder sind die sonstigen Erfordernisse nicht vorhanden, so daß ein Zwang gegen die Minderheit nicht gerechtfertigt ist, so hat sich die behördliche Entscheidung auf den Ausspruch zu beschränken, daß die den Beitritt Verweigernden hiezu nicht verhalten werden können.“
* **§ 88b WRG:**
  * § 88b Abs 1: „Der Bescheid über die Gründung eines Zwangsverbandes muß Zweck und Umfang des Verbandes genau bezeichnen und eine Frist für die Vorlage der Satzungen einräumen.“
  * § 88b Abs 2 Satz 1: „Die Bildung eines Zwangsverbandes ist nur für die in § 73 Abs. 1 lit. a, b, d und h genannten Zwecke und nur dann zulässig, wenn dies im öffentlichen Interesse geboten und eine andere befriedigende Regelung in angemessener Frist nicht zu erwarten ist.“
  * § 88b Abs 2 Satz 2: „Unter denselben Voraussetzungen kann ein freiwilliger Wasserverband oder ein Wasserverband mit Beitrittszwang unter Änderung seines Umfanges oder seiner Aufgaben in einen Zwangsverband umgebildet werden.“
  * § 88b Abs 3: „Ein Zwangsverband kann mit Zweidrittelmehrheit der Stimmen aller Mitglieder (§ 88e Abs. 2) eine über Abs. 2 hinausgehende Erweiterung des Verbandszweckes beschließen.“
* **§ 88c WRG:**
  * § 88c Abs 1: „Die Satzungen haben die Tätigkeit des Wasserverbandes zu regeln; sie sind von den Mitgliedern eines freiwilligen Wasserverbandes zugleich mit der freien Vereinbarung, von den Mitgliedern eines Wasserverbandes mit Beitrittszwang vor dem Antrag auf Beiziehung der widerstrebenden Minderheit zu beschließen.“
  * § 88c Abs 2: „Satzungen von Zwangsverbänden sind, sofern sie nicht vom Verband innerhalb der eingeräumten Frist (§ 88b Abs. 1) vorgelegt werden und genehmigt werden können, durch die Behörde zu erlassen.“
  * § 88c Abs 3 Satz 1: „Die Satzungen haben Bestimmungen zu enthalten über“
  * § 88c Abs 3 lit a: „den Namen, Sitz, Zweck und Umfang des Verbandes,“
  * § 88c Abs 3 lit b: „die Mitgliedschaft und Grundsätze für die Ermittlung der auf die einzelnen Mitglieder entfallenden Stimmen,“
  * § 88c Abs 3 lit c: „die Rechte und Pflichten der Mitglieder und die Art der Ausübung des Stimmrechtes,“
  * § 88c Abs 3 lit d: „die Ermittlung des Maßstabes für die Aufteilung der Kosten, über die Festsetzung der Mitgliedsbeiträge und ihre Einhebung,“
  * § 88c Abs 3 lit e: „die Zusammensetzung, die Wahl, die Beschlußfassung, die Funktionsdauer und den Wirkungskreis der Verbandsorgane,“
  * § 88c Abs 3 lit f: „die Vertretung des Verbandes nach außen und die Fertigung von Urkunden, durch die rechtliche Verpflichtungen des Verbandes begründet werden,“
  * § 88c Abs 3 lit g: „jene Angelegenheiten einschließlich Satzungsänderungen, hinsichtlich derer eine Beschlußfassung nur mit besonderer Mehrheit erfolgen kann,“
  * § 88c Abs 3 lit h: „die Dauer der Geschäftsperioden, den Voranschlag und die Rechnungsprüfung,“
  * § 88c Abs 3 lit i: „die Schlichtung der zwischen den Mitgliedern oder zwischen ihnen und dem Verband aus dem Verbandsverhältnis entstandenen Streitigkeiten,“
  * § 88c Abs 3 lit j: „die Auflösung des Verbandes, die Regelung seiner Forderungen und Verbindlichkeiten sowie die Liquidierung seines Vermögens,“
  * § 88c Abs 3 lit k: „sonstige für den Verband bedeutsame Fragen.“
  * § 88c Abs 4: „In den Satzungen kann auch eine örtliche oder sachliche Gliederung des Wasserverbandes sowie gegebenenfalls unter Wahrung des Beitragsverhältnisses die stärkere Heranziehung bestimmter Mitglieder oder Gruppen von Mitgliedern zu besonderen Maßnahmen und Leistungen geregelt werden.“
  * § 88c Abs 5 Satz 1: „Änderungen der Satzungen nach Abs. 3 lit. g oder des Maßstabes für die Aufteilung der Kosten bedürfen wenigstens der Zweidrittelmehrheit der Stimmen der bei einer hierüber einberufenen Mitgliederversammlung anwesenden Mitglieder, im Falle eines Umlaufbeschlusses der Zweidrittelmehrheit der Stimmen aller Mitglieder.“
  * § 88c Abs 5 Satz 2: „Änderungen der Satzungen werden erst nach behördlicher Genehmigung wirksam.“
  * § 88c Abs 5 Satz 3: „Bei Zwangsverbänden findet Abs. 2 sinngemäß Anwendung; § 88b Abs. 3 bleibt unberührt.“
  * § 88c Abs 6: „Haben sich die für die Aufteilung der Kosten maßgeblichen Verhältnisse geändert oder erscheint der Maßstab für die Verteilung der Kosten unbillig und wird innerhalb zumutbarer Frist keine Änderung nach Abs. 5 beschlossen, so hat die Behörde auf Antrag eines Mitgliedes eine der Änderung entsprechende angemessene Kostenaufteilung festzusetzen.“
  * § 88c Abs 7 Satz 1: „Wird eine Schlichtung (Abs. 3 lit. i) nicht innerhalb von sechs Monaten durchgeführt, ist eine Anrufung der Behörde zulässig.“
  * § 88c Abs 7 Satz 2: „Dies gilt auch bei Untätigkeit der Schlichtungsstelle.“
  * § 88c Abs 8 Satz 1: „Einer Satzung (Satzungsänderung) ist die Genehmigung zu versagen, soweit sie mit den Bestimmungen dieses Bundesgesetzes in Widerspruch steht, oder wenn sie nicht satzungsgemäß zustandegekommen ist.“
  * § 88c Abs 8 Satz 2: „Auf sonstige Mängel kann der Wasserverband hingewiesen werden.“
* **§ 88d WRG:**
  * § 88d Abs 1 Satz 1: „Der Wasserverband hat für jede Geschäftsperiode im voraus einen Voranschlag als Grundlage für die Verwaltung aller Einnahmen und Ausgaben aufzustellen.“
  * § 88d Abs 1 Satz 2: „Die Geschäftsperiode darf sechs Jahre nicht überschreiten; ist in den Satzungen keine Dauer für die Geschäftsperiode festgelegt, beträgt die Geschäftsperiode zwei Jahre.“
  * § 88d Abs 1 Satz 3: „In jedem Fall hat eine mindestens zweijährliche Abrechnung zu erfolgen.“
  * § 88d Abs 2 Satz 1: „Soweit die Kosten, die dem Verband aus der Erfüllung seiner Aufgaben erwachsen, nicht anderweitig gedeckt werden können, sind sie nach dem durch die Satzungen oder durch besondere Übereinkommen festgesetzten Maßstab auf die Mitglieder umzulegen, wobei auch zu bestimmen ist, wieweit die Beiträge in Geld-, Dienst- oder Sachleistungen zu bestehen haben.“
  * § 88d Abs 2 Satz 2: „Bei der Umlegung können auch jene Kosten berücksichtigt werden, die in der der jeweiligen Geschäftsperiode folgenden Geschäftsperiode voraussichtlich anfallen.“
  * § 88d Abs 3 Satz 1: „Mangels eines derartigen Maßstabes sind die Kosten zu berechnen“
  * § 88d Abs 3 lit a: „für Ent- und Bewässerungen nach dem Ausmaß der einbezogenen Grundflächen,“
  * § 88d Abs 3 lit b: „für die Versorgung mit Trink- und Nutzwasser nach dem Wasserverbrauch,“
  * § 88d Abs 3 lit c: „für Wasserkraftnutzungen nach dem Verhältnis der bewilligten Nutzung,“
  * § 88d Abs 3 lit d: „für die Beseitigung und Reinigung von Abwässern nach Menge und Art des Anfalles,“
  * § 88d Abs 3 lit e: „für die Reinhaltung von Gewässern nach Grad und Wirkung der verursachten Gewässerverunreinigung,“
  * § 88d Abs 3 lit f: „in allen anderen Fällen nach dem Verhältnis des zu erlangenden Vorteiles oder zu beseitigenden Nachteiles.“
  * § 88d Abs 4: „Hiebei sind bestehende Verpflichtungen und besondere Vorteile, die der Verband einzelnen Mitgliedern bietet, oder Lasten, die er ihnen abnimmt, aber auch Vorteile, die dem Verband durch einzelne Mitglieder erwachsen, entsprechend zu berücksichtigen.“
  * § 88d Abs 5: „Ist der den einzelnen Mitgliedern zukommende Vorteil (abgewendete Nachteil) erheblich verschieden, so können sie in Klassen mit entsprechend abgestufter Beitragsleistung eingeteilt werden.“
  * § 88d Abs 6: „Wenn bei Vereinigung verschiedener Zwecke (§ 87 Abs. 1) weder in den Satzungen eine Bestimmung enthalten noch ein besonderes Übereinkommen getroffen ist, hat die Behörde den Maßstab für die Aufteilung der Kosten unter Beachtung der Grundsätze der Abs. 3, 4 und 5 so festzusetzen, daß die verschiedenartigen Interessen in billiger Weise berücksichtigt werden.“
  * § 88d Abs 7: „Die anläßlich der Bildung eines Wasserverbandes einzelnen Mitgliedern erwachsenen Kosten sind vom Verband in dem als notwendig anerkannten Umfang zu ersetzen.“
* **§ 88e WRG:**
  * § 88e Abs 1 Satz 1: „Verbandsorgane sind insbesondere die Mitgliederversammlung, der Vorstand, der Obmann und die Schlichtungsstelle.“
  * § 88e Abs 1 Satz 2: „Die Zahl der Mitglieder des Vorstandes und der Schlichtungsstelle ist durch die Satzungen zu bestimmen.“
  * § 88e Abs 1 Satz 3: „Wenn die Satzungen nichts anderes bestimmen, bestehen Vorstand und Schlichtungsstelle jeweils aus drei Personen.“
  * § 88e Abs 1 Satz 4: „Vorstandsmitglieder müssen zur Vertretung eines Verbandsmitgliedes nach außen berufen sein oder dem willensbildenden Organ eines Verbandsmitgliedes angehören; sie sind in dieser Funktion an keine Weisungen des Verbandsmitgliedes gebunden.“
  * § 88e Abs 2 Satz 1: „In der Mitgliederversammlung haben alle Verbandsmitglieder Sitz und Stimme.“
  * § 88e Abs 2 Satz 2: „Sofern die Satzungen nichts anderes bestimmen, richtet sich das Stimmenverhältnis der Mitglieder nach dem Maßstab für die Aufteilung der Kosten, wobei der die Hälfte der Gesamtkosten übersteigende Kostenanteil eines Mitgliedes außer Betracht bleibt.“
  * § 88e Abs 2 Satz 3: „Soweit in den Satzungen nichts anderes bestimmt ist, werden die Verbandsmitglieder in der Mitgliederversammlung durch ihre zur Vertretung nach außen berufenen Organe oder durch von diesen zur Stimmabgabe Bevollmächtigte vertreten.“
  * § 88e Abs 3 Satz 1: „Der Mitgliederversammlung obliegt insbesondere die Beschlußfassung über die Satzungen und den Voranschlag sowie die Wahl des Vorstandes und der Mitglieder der Schlichtungsstelle, bei Reinhaltungsverbänden auch die Beschlußfassung über den Sanierungsplan.“
  * § 88e Abs 3 Satz 2: „Für die zur Gültigkeit eines Beschlusses oder einer Wahl erforderliche Stimmenzahl sind die Satzungen maßgebend; falls diese darüber nichts besagen, genügt die einfache Mehrheit der abgegebenen Stimmen.“
  * § 88e Abs 3 Satz 3: „§ 88c Abs. 5 bleibt unberührt.“
  * § 88e Abs 4 Satz 1: „Dem Vorstand obliegt die Leitung und Besorgung der Verbandsangelegenheiten nach Maßgabe der Satzungen und der von der Mitgliederversammlung beschlossenen Richtlinien.“
  * § 88e Abs 4 Satz 2: „Er hat auch die Einstufung der Verbandsmitglieder nach dem Maßstabe für die Aufteilung der Kosten vorzunehmen und die Mitgliedsbeiträge vorzuschreiben; die Einstufung ist längstens alle sechs Jahre zu überprüfen.“
  * § 88e Abs 4 Satz 3: „Der Vorstand beschließt mit einfacher, nach Köpfen zu berechnender Stimmenmehrheit.“
  * § 88e Abs 5: „Einer Minderheit, die wenigstens ein Fünftel der Beitragsanteile auf sich vereinigt, ist auf ihr Verlangen eine verhältnismäßige Vertretung im Vorstand einzuräumen.“
  * § 88e Abs 6 Satz 1: „Der Schlichtungsstelle obliegt es, Streitigkeiten aus dem Verbandsverhältnis gütlich beizulegen oder in bestimmten Fällen (§ 97 Abs. 2) zu entscheiden.“
  * § 88e Abs 6 Satz 2: „Eine vorzeitige Abberufung ist nur mit Zustimmung der Behörde zulässig.“
  * § 88e Abs 6 Satz 3: „Die Voraussetzungen für die Bestellung als Mitglied der Schlichtungsstelle und für ein Erlöschen der Mitgliedschaft sind unter Bedachtnahme auf persönliche Eignung und Unbefangenheit in den Satzungen festzulegen.“
  * § 88e Abs 7 Satz 1: „Über Antrag des Vorstandes kann die Mitgliederversammlung eine Geschäftsführung bestellen und dieser zugleich die Befugnis zur Besorgung bestimmter regelmäßiger Geschäfte sowie zur Vertretung des Verbandes nach außen in diesen Angelegenheiten nach Maßgabe einer gleichzeitig festzulegenden Geschäftsordnung erteilen.“
  * § 88e Abs 7 Satz 2: „Die Verantwortlichkeit des Vorstandes (Abs. 4) wird hiedurch nicht ausgeschlossen.“
* **§ 88f WRG:**
  * § 88f Abs 1 Satz 1: „Falls in den Satzungen nichts anderes bestimmt ist, hat der Vorstand aus seiner Mitte durch einfache, nach Köpfen zu berechnende Stimmenmehrheit den Obmann und dessen Stellvertreter zu wählen; der Obmann hat den Verband nach außen zu vertreten, wobei ihm auch die Besorgung laufender Geschäfte übertragen werden kann.“
  * § 88f Abs 1 Satz 2: „Der Obmann gehört jedenfalls dem Vorstand als stimmberechtigtes Mitglied an.“
  * § 88f Abs 2: „Ergibt sich bei den Wahlen nicht die erforderliche Mehrheit, so entscheidet eine engere Wahl zwischen jenen beiden Kandidaten, welche die meisten Stimmen erhalten haben, und bei Stimmengleichheit das Los.“
  * § 88f Abs 3: „Die Namen der Gewählten und der für den Wasserverband Zeichnungsberechtigten sind der Aufsichtsbehörde und der Wasserbuchbehörde anzuzeigen.“
  * § 88f Abs 4: „Beschwerden betreffend Wahlvorgang und Wahlrecht sind nur binnen zwei Wochen ab dem Zeitpunkt der Wahl zulässig und bei der Behörde einzubringen.“
  * § 88f Abs 5 Satz 1: „Sofern die Satzungen nichts anderes bestimmen, beträgt die Funktionsdauer der gewählten Verbandsorgane drei Jahre.“
  * § 88f Abs 5 Satz 2: „Endet die Funktionsperiode vor dem Amtsantritt der neu gewählten Organe, bleiben die bisherigen Organe bis zum Amtsantritt der neu gewählten Organe im Amt.“
* **§ 88g WRG:**
  * § 88g Abs 1 Satz 1: „Einzelne Mitglieder können im Einvernehmen mit dem Wasserverband wieder ausgeschieden werden.“
  * § 88g Abs 1 Satz 2: „Bei Zwangsverbänden ist die vorherige Zustimmung der Behörde erforderlich.“
  * § 88g Abs 2: „Der Wasserverband ist verpflichtet, einzelne Mitglieder auszuscheiden, wenn ihnen nach Ablauf einer zur Erreichung des erhofften Erfolges genügenden Zeit aus der Teilnahme am Verbandsunternehmen kein wesentlicher Vorteil erwachsen ist und dem Wasserverband durch das Ausscheiden kein überwiegender Nachteil entsteht.“
  * § 88g Abs 3: „Das betreffende Mitglied ist auf Verlangen des Wasserverbandes verbunden, die etwa durch sein Ausscheiden entbehrlich werdenden und dem Verband nunmehr nachteiligen besonderen Einrichtungen zu beseitigen oder sonst durch geeignete Maßnahmen den früheren Zustand nach Möglichkeit wiederherzustellen sowie durch sein Ausscheiden dem Verband erwachsende Kosten für den notwendigen Umbau von Anlagen zu ersetzen.“
  * § 88g Abs 4: „War die Mitgliedschaft des Ausscheidenden erzwungen, so kann er vom Wasserverband die Rückerstattung der geleisteten Beiträge und die Beseitigung der durch sein Ausscheiden entbehrlich gewordenen, in seinem Bereich errichteten Anlagen fordern.“
  * § 88g Abs 5 Satz 1: „Auf Antrag des Wasserverbandes kann die Behörde, soweit öffentliche Interessen nicht entgegenstehen, einzelne Mitglieder, aus deren weiterer Teilnahme dem Wasserverband wesentliche Nachteile erwachsen, ausscheiden.“
  * § 88g Abs 5 Satz 2: „Den ausscheidenden Mitgliedern stehen die in Abs. 4 bezeichneten Ansprüche gegen den Wasserverband zu.“
  * § 88g Abs 6 Satz 1: „Ausgeschiedene Mitglieder haften den Verbandsgläubigern gegenüber für Forderungen, die vom Verband nicht hereingebracht werden können, nach Maßgabe des zuletzt innegehabten Anteils.“
  * § 88g Abs 6 Satz 2: „Dies gilt auch bei Förderungen des Verbandsunternehmens aus öffentlichen Mitteln.“
* **§ 89 WRG:**
  * § 89 Abs 1 Satz 1: „Den Wasserverbänden obliegt die Erfüllung der satzungsmäßigen Aufgaben und die Aufbringung der hiefür nötigen Mittel einschließlich der Bildung entsprechender Rücklagen.“
  * § 89 Abs 1 Satz 2: „Die Wasserverbände haben sich zur Erfüllung ihrer Aufgaben geeigneter Personen und Einrichtungen zu bedienen.“
  * § 89 Abs 2: „Die Wasserverbände haben der Behörde (§ 96 Abs. 1) in Abständen von höchstens fünf Jahren über ihre Tätigkeit in der abgelaufenen Berichtsperiode und über die Erfüllung ihrer Aufgaben zu berichten.“
* **§ 90 WRG:**
  * § 90 Abs 1: „Zur besseren und leichteren Erfüllung ihrer Aufgaben können sich Wassergenossenschaften und Wasserverbände unter Wahrung ihrer Rechtspersönlichkeit mit behördlicher Genehmigung der vereinbarten Satzungen zu einem Dachverband zusammenschließen, der gleichfalls einen Wasserverband darstellt.“
  * § 90 Abs 2 Satz 1: „Einem Dachverband obliegt insbesondere“
  * § 90 Abs 2 lit a: „die Beratung und Unterstützung der Mitglieder in technischen, rechtlichen und wirtschaftlichen Fragen,“
  * § 90 Abs 2 lit b: „die Mitwirkung bei der Vergabe von Aufträgen oder bei der Durchführung von Bau- und Instandhaltungsarbeiten,“
  * § 90 Abs 2 lit c: „die Beschaffung oder Gewährung von Krediten an die Mitglieder und die Übernahme der Haftung für diese (Bürgschaft, Pfandbestellung, Haftung als Mitschuldner),“
  * § 90 Abs 2 lit d: „die Besorgung buchhalterischer Arbeiten für die Mitglieder, einschließlich Beitragserrechnung, Bilanzerstellung und Rechnungsprüfung,“
  * § 90 Abs 2 lit e: „die Wahrnehmung gemeinsamer Interessen nach außen,“
  * § 90 Abs 2 lit f: „die Bildung eines gemeinsamen Reservefonds,“
  * § 90 Abs 2 lit g: „die Anregung und Vorbereitung der Errichtung neuer Wassergenossenschaften oder Wasserverbände,“
  * § 90 Abs 2 lit h: „die Ausbildung und Bereitstellung geeigneten Personals,“
  * § 90 Abs 2 lit i: „die Bereitstellung gemeinsamer Einrichtungen.“
  * § 90 Abs 3 Satz 1: „Soweit einem Dachverband, zu dessen Aufgaben auch die Aufsicht über seine Mitglieder gehört, Wassergenossenschaften angehören, sind die behördlichen Aufgaben nach § 85 Abs. 1 bis 4 vom Dachverband wahrzunehmen.“
  * § 90 Abs 3 Satz 2: „Bei Ausübung der behördlichen Aufsicht (§ 96) hinsichtlich der einem solchen Dachverband angehörenden Wasserverbände kann sich die Behörde des Dachverbandes bedienen.“
* **§ 91 WRG:**
  * § 91 Satz 1: „Reinhaltungsverbänden obliegt es insbesondere,“
  * § 91 lit a: „einen Sanierungsplan (§ 92) zur Verbesserung der bestehenden Gewässerbeschaffenheit aufzustellen und die erforderlichen baulichen, betrieblichen und sonstigen Maßnahmen selbst oder durch Auftrag an die in Betracht kommenden Verbandsmitglieder zu bewirken,“
  * § 91 lit b: „neue Gewässerverunreinigungen im Verbandsbereich so weit als möglich hintanzuhalten,“
  * § 91 lit c: „den Zustand und Betrieb der Abwasseranlagen sowie die Gewässerbeschaffenheit im Verbandsbereich in entsprechenden Zeitabständen zu überprüfen,“
  * § 91 lit d: „eine wirtschaftliche Verwertung der anfallenden Abwässer und Stoffe sowie technologische Studien zur Abwasserreinigung im Verbandsbereich zu fördern und die Aufklärung über die Bedeutung der Reinhaltung der Gewässer zu unterstützen.“
* **§ 92 WRG:**
  * § 92 Abs 1: „Der Plan zur Verbesserung der Gewässerbeschaffenheit im Verbandsbereich (Sanierungsplan) hat in den wesentlichen Grundzügen Schwerpunkt, Reihenfolge und Art der zu treffenden Sanierungsmaßnahmen sowie einen Zeitplan für deren Ausführung derart festzulegen, daß unter Bedachtnahme auf die Leistungsfähigkeit des Verbandes eine Verringerung und wirksame Reinigung der Abwässer und dadurch in angemessener Frist die Reinhaltung der Gewässer im Verbandsbereich erzielt wird.“
  * § 92 Abs 2 Satz 1: „Bei der Ausarbeitung des Sanierungsplanes ist denjenigen, die an ihm offenkundig interessiert sind, wie insbesondere den Gemeinden sowie den sonst in Betracht kommenden öffentlichen Stellen und Interessenvertretungen Gelegenheit zur Stellungnahme zu geben.“
  * § 92 Abs 2 Satz 2: „Sodann ist der Sanierungsplan fertigzustellen und der Mitgliederversammlung zur Beschlußfassung vorzulegen.“
  * § 92 Abs 2 Satz 3: „Die Nichtberücksichtigung von Einwendungen ist bei der Beschlußfassung zu begründen.“
  * § 92 Abs 3 Satz 1: „Der vom Verband beschlossene Sanierungsplan ist dem örtlich zuständigen Landeshauptmann unter Anschluß der Unterlagen, der vorgebrachten Einwendungen und der Niederschrift über die Beschlußfassung zur Genehmigung vorzulegen.“
  * § 92 Abs 3 Satz 2: „Sofern nach Überprüfung keine Bedenken entgegenstehen, hat der Landeshauptmann den Sanierungsplan zu genehmigen und zur allgemeinen Einsicht aufzulegen.“
  * § 92 Abs 3 Satz 3: „Eine Zusammenfassung des Sanierungsplanes ist im Amtsblatt zur Wiener Zeitung kundzumachen.“
  * § 92 Abs 3 Satz 4: „Andernfalls ist der Sanierungsplan dem Verband zur Aufklärung oder Abänderung innerhalb angemessener Frist zurückzustellen.“
  * § 92 Abs 3 Satz 5: „Die Genehmigung ist zu versagen, wenn der Sanierungsplan dem Gesetz, den Satzungen oder dem öffentlichen Interesse widerspricht.“
  * § 92 Abs 3 Satz 6: „Die Einhaltung eines genehmigten Sanierungsplanes ist bei allen wasserwirtschaftlichen Maßnahmen im Verbandsbereich als öffentliches Interesse anzustreben.“
  * § 92 Abs 4 Satz 1: „Will der Verband den genehmigten Sanierungsplan ändern, so hat er nach den Abs. 2 und 3 vorzugehen.“
  * § 92 Abs 4 Satz 2: „Aus den in Abs. 3 genannten Versagungsgründen kann die Behörde eine Abänderung des Sanierungsplanes verlangen.“
  * § 92 Abs 5: „Solange ein Verbandsmitglied den Pflichten gerecht wird, die ihm aus dem genehmigten Sanierungsplan erwachsen, gilt dies als Erfüllung der ihm aus seiner Wasserberechtigung entspringenden Verpflichtungen, sofern es auch sonst im Hinblick auf die Reinhaltung die erforderliche Sorgfalt (§ 31) beobachtet und in zumutbarem Umfang innerbetriebliche oder sonst notwendige Maßnahmen trifft.“
* **§ 93 WRG:**
  * § 93 Satz 1: „Sind für die Mitgliedschaft in einem Wasserverband Liegenschaften oder Anlagen maßgebend, dann wird Mitglied des Verbandes und ist zu den aus diesem Verhältnis entspringenden Leistungen verpflichtet, wer in den Wasserverband einbezogene Liegenschaften oder Anlagen erwirbt.“
  * § 93 Satz 2: „Die Verpflichtung ist eine Grundlast und hat bis zum Betrage dreijähriger Rückstände den Vorrang vor anderen dinglichen Lasten unmittelbar nach den von der Liegenschaft oder Anlage zu entrichtenden Steuern und sonstigen öffentlichen Abgaben.“
  * § 93 Satz 3: „Die Verpflichtung zur weiteren Beitragsleistung erlischt erst mit der ordnungsmäßigen Ausscheidung des Mitgliedes oder der belasteten Liegenschaft oder Anlage aus dem Verband oder mit dessen Auflösung.“
  * § 93 Satz 4: „Die ausgeschiedenen Mitglieder sowie Liegenschaften und Anlagen haften für die vor ihrer Ausscheidung fällig gewordenen Beiträge.“
* **§ 94 WRG:**
  * § 94 Abs 1 Satz 1: „Soweit es zu einer möglichst wirtschaftlichen Erfüllung der ihm obliegenden Aufgaben erforderlich ist, kann ein Wasserverband seinen Mitgliedern in zumutbarem Umfang Aufträge erteilen, Arbeiten übertragen und die Unterstützung des Verbandszweckes durch innerbetriebliche Maßnahmen verlangen.“
  * § 94 Abs 1 Satz 2: „Unter den gleichen Voraussetzungen kann er die Erfüllung wasserrechtlicher Verpflichtungen von Mitgliedern selbst übernehmen und an ihrer Stelle die entsprechenden Anlagen errichten.“
  * § 94 Abs 2: „Wird von den Befugnissen nach Abs. 1 Gebrauch gemacht, so ist erforderlichenfalls der Beitragsschlüssel zu berichtigen oder eine Anrechnung auf die laufenden Beitragsverpflichtungen vorzunehmen (§ 88e Abs. 4).“
  * § 94 Abs 3: „Die Mitglieder sind verpflichtet, dem Verband auf Verlangen über alle Tatsachen und Rechtsverhältnisse jene Auskünfte zu geben, die für die Erfüllung der Verbandsaufgaben und für die Beurteilung der Rechte und Pflichten aus der Mitgliedschaft notwendig sind.“
  * § 94 Abs 4: „Wenn ein Verbandsmitglied Maßnahmen beabsichtigt, die voraussichtlich die Aufgaben des Verbandes fühlbar berühren werden, hat es dem Verband spätestens mit dem Einschreiten um behördliche Bewilligung die Projektsunterlagen vorzulegen.“
  * § 94 Abs 5 Satz 1: „Die Wahrung satzungsgemäßer, in § 73 Abs. 1 genannter Verbandszwecke stellt ein rechtliches Interesse des Wasserverbandes dar.“
  * § 94 Abs 5 Satz 2: „Der Verband ist berechtigt, dieses Interesse in Verfahren, deren Gegenstand den Verbandszweck beeinträchtigen könnte, als Partei wahrzunehmen, Anträge zu stellen und Beschwerde an das Verwaltungsgericht zu ergreifen.“
* **§ 95 WRG:**
  * § 95 Abs 1 Satz 1: „Ein Wasserverband kann durch Verordnung des Landeshauptmannes berufen werden, solche Aufgaben der Aufsicht über Wassergenossenschaften, über Gewässer oder über den Bau und Betrieb von Wasseranlagen wahrzunehmen, die er zweckmäßigerweise besorgen kann.“
  * § 95 Abs 1 Satz 2: „Die zur Erfüllung der übertragenen Aufgaben erforderlichen Auskünfte und Einsichten sind dem Verband von jedermann zu gewähren.“
  * § 95 Abs 2: „Wenn eine unmittelbar drohende schwere Gefährdung öffentlicher Interessen oder fremder Rechte zu befürchten ist, kann der Verband vorübergehend in den Betrieben seiner Mitglieder Notmaßnahmen anordnen, soweit die den Betrieb treffenden Nachteile in einem wirtschaftlich vertretbaren Verhältnis zu den sonst zu erwartenden Schadenersatzansprüchen oder zu den durch die Vermeidung der Schädigung gewahrten öffentlichen Interessen und fremden Rechten stehen.“
  * § 95 Abs 3: „Sofern der Verband nicht schon gemäß Abs. 1 dazu berufen ist, haben die mit der Handhabung dieses Bundesgesetzes betrauten Behörden in Angelegenheiten, die den Verbandszweck berühren, außer bei Gefahr im Verzug, vorerst eine Stellungnahme des Verbandes einzuholen.“
* **§ 95a WRG:**
  * § 95a Abs 1: „Die Auflösung eines freiwilligen Wasserverbandes oder eines Wasserverbandes mit Beitrittszwang ist von der Behörde nach Sicherstellung der Verbindlichkeiten gegenüber Dritten auszusprechen, wenn die Mitgliederversammlung mit der für Satzungsänderungen erforderlichen Mehrheit die Auflösung beschließt oder wenn der Weiterbestand des Verbandes im Hinblick auf die gegebenen Verhältnisse keine besonderen Vorteile mehr erwarten läßt.“
  * § 95a Abs 2: „Die Auflösung eines Zwangsverbandes ist von der Behörde unter der Voraussetzung des Abs. 1 letzter Halbsatz zu verfügen.“
  * § 95a Abs 3: „Die Behörde hat die Interessen der Verbandsgläubiger und die dem Verband obliegenden wasserrechtlichen Verpflichtungen entsprechend wahrzunehmen und die erforderlichen Maßnahmen vorzuschreiben.“
  * § 95a Abs 4 Satz 1: „Für einen aufgelösten Wasserverband, der im Zeitpunkt der Auflösung Vermögen besaß, hat die Behörde einen Liquidator zu bestellen, soweit nicht der Wasserverband selbst für den Fall seiner Auflösung entsprechende Vorsorge getroffen hat.“
  * § 95a Abs 4 Satz 2: „Der Liquidator hat das Verbandsvermögen zu verwalten und zu verwerten.“
  * § 95a Abs 4 Satz 3: „Hiebei stehen ihm alle nach den Satzungen den Verbandsorganen zukommenden Rechte zu.“
  * § 95a Abs 4 Satz 4: „Er ist an die Weisungen der Behörde gebunden.“
  * § 95a Abs 4 Satz 5: „Das Verbandsvermögen ist, soweit dies möglich und erlaubt ist, dem satzungsgemäßen Verbandszweck oder verwandten Zwecken zuzuführen, andernfalls anteilsmäßig auf die Verbandsmitglieder aufzuteilen.“
  * § 95a Abs 4 Satz 6: „Die Kosten der Auflösung gehen zu Lasten des Verbandsvermögens, reicht dieses nicht aus, anteilsmäßig zu Lasten der Verbandsmitglieder.“
* **§ 95b WRG:**
  * § 95b: „Rückständige Verbandsbeiträge sind auf Ansuchen des Wasserverbandes nach den Bestimmungen des Verwaltungsvollstreckungsgesetzes einzutreiben.“
* **§ 95c WRG:**
  * § 95c Satz 1: „Eigentümer von Liegenschaften oder von Wasseranlagen, die einem Wasserverband nicht angehören, jedoch aus seinen Einrichtungen einen wesentlichen Nutzen ziehen, sind auf Antrag des Verbandes durch Bescheid der Aufsichtsbehörde zu verhalten, einen angemessenen Kostenbeitrag zu leisten.“
  * § 95c Satz 2: „§ 88d Abs. 3 findet sinngemäß Anwendung.“
* **§ 96 WRG:**
  * § 96 Abs 1 Satz 1: „Die unmittelbare Aufsicht über Wasserverbände übt der Landeshauptmann aus, in dessen Bereich der Verband seinen Sitz hat.“
  * § 96 Abs 1 Satz 2: „Die Aufsichtsbehörde hat auch über alle aus dem Verbandsverhältnis und den wasserrechtlichen Verpflichtungen des Verbandes entspringenden Streitfälle zu entscheiden, die nicht im Wege der Schlichtung beigelegt werden.“
  * § 96 Abs 1 Satz 3: „Sie kann sich zur Aufsicht über die Verbände geeigneter Personen oder Einrichtungen bedienen; § 120 findet sinngemäß Anwendung.“
  * § 96 Abs 1 Satz 4: „Bei der Aufsicht hinsichtlich der einem Dachverband, zu dessen Aufgaben die Aufsicht über seine Mitglieder gehört, angehörenden Wasserverbände kann sich die Aufsichtsbehörde des Dachverbandes bedienen.“
  * § 96 Abs 2 Satz 1: „Die Aufsichtsbehörde hat dafür zu sorgen, daß die Wasserverbände die ihnen nach Gesetz und Satzungen obliegenden Aufgaben erfüllen.“
  * § 96 Abs 2 Satz 2: „Sie kann insbesondere von den Verbänden Berichte und Unterlagen über deren Tätigkeit und wichtige Vorkommnisse anfordern, Anlagen und Gewässer an Ort und Stelle besichtigen sowie zu Mitgliederversammlungen Vertreter entsenden und die Einberufung von Vorstandssitzungen sowie die Teilnahme daran verlangen.“
  * § 96 Abs 3 Satz 1: „Die Aufsichtsbehörde hat Beschlüsse und Verfügungen eines Wasserverbandes, die gesetz- oder satzungswidrig sind oder dem öffentlichen Interesse offenkundig widerstreiten, zu beheben und zu veranlassen, daß Maßnahmen, die auf Grund solcher Beschlüsse und Verfügungen getroffen wurden, rückgängig gemacht werden.“
  * § 96 Abs 3 Satz 2: „Sie kann ferner einen Wasserverband, der seine Aufgaben nicht erfüllt, verhalten, innerhalb angemessener Frist das Erforderliche zu veranlassen.“
  * § 96 Abs 3 Satz 3: „Kommt der Verband diesem Auftrag nicht nach, so ist die Aufsichtsbehörde berechtigt, an Stelle des Verbandes das Erforderliche anzuordnen oder auf seine Kosten und Gefahr durchzuführen.“
  * § 96 Abs 4 Satz 1: „Wenn und solange die Befugnisse nach Abs. 3 nicht ausreichen, um die ordnungsgemäße Verwaltung des Verbandes und die Erfüllung seiner Aufgaben zu gewährleisten, insbesondere wenn der Verband es unterläßt, für die Aufbringung der zur Erfüllung von Verbindlichkeiten oder des satzungsgemäßen Zweckes notwendigen Mittel rechtzeitig vorzusorgen, hat die Aufsichtsbehörde durch Bescheid einen geeigneten Sachwalter zu bestellen, der einzelne oder alle Geschäfte des Verbandes auf dessen Kosten führt und insoweit die Befugnisse des Vorstandes ausübt.“
  * § 96 Abs 4 Satz 2: „Die Behörde hat jedoch auf eine möglichst rasche Wiederherstellung der geordneten Verbandstätigkeit hinzuwirken.“
  * § 96 Abs 5: „Wasserverbände unterliegen der Kontrolle des Rechnungshofes.“
* **§ 97 WRG:**
  * § 97 Abs 1 Satz 1: „Die Organe und Beauftragten eines Wasserverbandes sind verpflichtet, die ihnen bei Durchführung ihrer Aufgaben zur Kenntnis gelangenden Betriebs- und Geschäftsverhältnisse außerhalb ihrer dienstlichen Berichterstattung geheimzuhalten.“
  * § 97 Abs 1 Satz 2: „Diese Pflicht besteht auch nach dem Ausscheiden aus dem Verband für die Dauer von fünf Jahren weiter.“
  * § 97 Abs 1 Satz 3: „Für Schäden, die sich aus einer Verletzung der Verschwiegenheitspflicht ergeben, haften die betreffenden Personen und der Verband als Gesamtschuldner nach den Bestimmungen des 30. Hauptstückes des Allgemeinen Bürgerlichen Gesetzbuches.“
  * § 97 Abs 2 Satz 1: „Gegen Entscheidungen und Verfügungen (Beschlüsse) des Vorstandes und der Mitgliederversammlung können die betroffenen Verbandsmitglieder binnen zwei Wochen nach erlangter Kenntnis die Schlichtungsstelle (§ 88e Abs. 6) schriftlich anrufen; diese hat eine gütliche Beilegung anzustreben und, wenn dies nicht gelingt, einen Schlichtspruch zu fällen.“
  * § 97 Abs 2 Satz 2: „Gegen diese Entscheidungen können die betroffenen Verbandsmitglieder Beschwerde an das Verwaltungsgericht erheben.“
  * § 97 Abs 3 Satz 1: „Im übertragenen Wirkungsbereich (§§ 90 Abs. 3, 95) handelt und entscheidet der Vorstand; er stellt bei Zwangsverbänden auch fest, wer auf Grund der erlassenen Satzungen als Verbandsmitglied anzusehen ist.“
  * § 97 Abs 3 Satz 2: „Gegen Entscheidungen und Verfügungen des Vorstandes ist die Beschwerde an das Verwaltungsgericht zulässig.“
  * § 97 Abs 4: „Rechtswirksame Beschlüsse, Verfügungen und Schlichtsprüche der Verbandsorgane bilden einen Vollstreckungstitel nach dem Verwaltungsvollstreckungsgesetz.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 26. Dezember 2026. Im VwGH nach §§ 87 und 88a (15 und 3 Treffer, gelesen Ro 2021/07/0007, siehe `WRG.Wassergenossenschaft73`); nicht einzeln nach §§ 88b bis 97. Justiz lieferte zu §§ 95c, 96 und 97 keine Treffer.

* **§ 82 Abs 2 und § 88g Abs 2, VwGH Ra 2019/07/0085** (23. 9. 2022, `ECLI:AT:VWGH:2022:RA2019070085.L01`): die Rechtsprechung zu § 88g Abs 2 kann für § 82 Abs 2 herangezogen werden (Zusammenfassung); siehe `WRG.Mitgliedschaft80`.

## Befunde

* **Befund in Alltagssprache (`wrg_verband_mehrere_gemeinden`):** Gebildet werden kann ein Wasserverband nur für Vorhaben, die mehrere Gemeinden betreffen.
* **Befund in Alltagssprache (`wrg_verschwiegenheit_fuenf_jahre`):** Die Verschwiegenheit der Verbandsorgane gilt noch fünf Jahre nach dem Ausscheiden.

## Annahmen

* Wertungen wie „wesentlich“, „fühlbar“, „erforderlich“, „zumutbar“ kommen als Eingabe.
* Für Entscheidungen, die vor dem 1. Jänner 2014 bekannt wurden, ist die Frist des § 97 Abs 2 `offen`.
* Die Stelle „Ausscheiden aus dem Verband“ in § 97 Abs 1 wird als Datum des Ausscheidens der Person gerechnet.

## Nicht modelliert

* @nicht-modelliert p87/abs1/satz2: Beschränkung oder Vereinigung von Zwecken ohne eigene Voraussetzung
* @nicht-modelliert p87/abs1/satz3: zusätzliche Aufgaben; die Regel steht in `Wassergenossenschaft73.zusatzzweckZulaessig` (gleicher Wortlaut wie § 73 Abs 3)
* @nicht-modelliert p87/abs1/satz4: wie Satz 3 (`Wassergenossenschaft73.zusatzzweckZulaessig`)
* @nicht-modelliert p87/abs2/satz1: Einleitung des Mitgliederkatalogs
* @nicht-modelliert p87/abs3/satz2: Ausschluss eines Ausschlusses (Gebietskörperschaften aus anderem Titel)
* @nicht-modelliert p87/abs7: Berechtigung zu einem angemessenen Beitrag, ohne weitere Voraussetzung
* @nicht-modelliert p88/abs2/satz1: Rechtswirkung des Anerkennungsbescheides (Genehmigung der Satzungen)
* @nicht-modelliert p88a/abs3/satz1: Ermittlungspflicht der Behörde
* @nicht-modelliert p88b/abs1: Inhalt des Bescheides (Zweck, Umfang, Frist)
* @nicht-modelliert p88c/abs1: Zeitpunkt des Satzungsbeschlusses
* @nicht-modelliert p88c/abs2: Erlass der Satzung durch die Behörde bei Säumnis
* @nicht-modelliert p88c/abs3/satz1: Einleitung des Satzungsinhalts
* @nicht-modelliert p88c/abs3/lita: Satzungsinhaltskatalog, Satzungsautonomie
* @nicht-modelliert p88c/abs3/litb: Satzungsinhaltskatalog
* @nicht-modelliert p88c/abs3/litc: Satzungsinhaltskatalog
* @nicht-modelliert p88c/abs3/litd: Satzungsinhaltskatalog
* @nicht-modelliert p88c/abs3/lite: Satzungsinhaltskatalog
* @nicht-modelliert p88c/abs3/litf: Satzungsinhaltskatalog
* @nicht-modelliert p88c/abs3/litg: Satzungsinhaltskatalog
* @nicht-modelliert p88c/abs3/lith: Satzungsinhaltskatalog
* @nicht-modelliert p88c/abs3/liti: Satzungsinhaltskatalog (Schlichtung)
* @nicht-modelliert p88c/abs3/litj: Satzungsinhaltskatalog
* @nicht-modelliert p88c/abs3/litk: Satzungsinhaltskatalog
* @nicht-modelliert p88c/abs4: Gestaltungsspielraum der Satzung
* @nicht-modelliert p88c/abs5/satz3: Verweise auf Abs 2 und § 88b Abs 3
* Die Kostenaufteilung nach § 88c Abs 6 rechnet `Wassergenossenschaft73.kostenaufteilungDurchBehoerde`.
* @nicht-modelliert p88c/abs8/satz2: Hinweis auf sonstige Mängel
* @nicht-modelliert p88d/abs1/satz1: Pflicht zum Voranschlag
* @nicht-modelliert p88d/abs2/satz1: Umlegung nach Satzungsmaßstab
* @nicht-modelliert p88d/abs2/satz2: Ermessen bei künftigen Kosten
* @nicht-modelliert p88d/abs4: Wertung zum Ausgleich
* @nicht-modelliert p88d/abs5: Beitragsklassen (Ermessen)
* @nicht-modelliert p88d/abs6: Festsetzung des Maßstabes durch die Behörde
* @nicht-modelliert p88d/abs7: Ersatz der Bildungskosten
* @nicht-modelliert p88e/abs1/satz1: Organkatalog
* @nicht-modelliert p88e/abs1/satz2: Satzungsautonomie
* @nicht-modelliert p88e/abs1/satz4: Eigenschaft der Vorstandsmitglieder
* @nicht-modelliert p88e/abs2/satz1: Sitz und Stimme aller Mitglieder
* @nicht-modelliert p88e/abs2/satz3: Vertretung in der Mitgliederversammlung
* @nicht-modelliert p88e/abs3/satz1: Aufgabenkatalog der Mitgliederversammlung
* @nicht-modelliert p88e/abs3/satz3: Verweis, dass § 88c Abs 5 unberührt bleibt
* @nicht-modelliert p88e/abs4/satz1: Aufgabe des Vorstandes
* @nicht-modelliert p88e/abs6/satz1: Aufgabe der Schlichtungsstelle
* @nicht-modelliert p88e/abs6/satz3: Satzungsvorgaben zur Bestellung
* @nicht-modelliert p88e/abs7/satz1: Ermessen zur Geschäftsführung
* @nicht-modelliert p88e/abs7/satz2: Verantwortlichkeit bleibt
* @nicht-modelliert p88f/abs1/satz2: Zugehörigkeit des Obmanns zum Vorstand
* @nicht-modelliert p88f/abs3: Anzeigepflicht ohne Frist
* @nicht-modelliert p88g/abs6/satz2: Förderungen aus öffentlichen Mitteln
* @nicht-modelliert p89/abs1/satz1: Aufgaben des Verbandes
* @nicht-modelliert p89/abs1/satz2: Pflicht zum Einsatz geeigneter Personen
* @nicht-modelliert p90/abs1: Zusammenschluss zum Dachverband mit Genehmigung
* @nicht-modelliert p90/abs2/satz1: Einleitung des Aufgabenkatalogs
* @nicht-modelliert p90/abs2/lita: Aufgabenkatalog des Dachverbandes
* @nicht-modelliert p90/abs2/litb: Aufgabenkatalog
* @nicht-modelliert p90/abs2/litc: Aufgabenkatalog
* @nicht-modelliert p90/abs2/litd: Aufgabenkatalog
* @nicht-modelliert p90/abs2/lite: Aufgabenkatalog
* @nicht-modelliert p90/abs2/litf: Aufgabenkatalog
* @nicht-modelliert p90/abs2/litg: Aufgabenkatalog
* @nicht-modelliert p90/abs2/lith: Aufgabenkatalog
* @nicht-modelliert p90/abs2/liti: Aufgabenkatalog
* @nicht-modelliert p90/abs3/satz2: Behörde kann sich des Dachverbandes bedienen
* @nicht-modelliert p91/t1/satz1: Einleitung der Aufgaben der Reinhaltungsverbände
* @nicht-modelliert p91/lita: Aufgabenkatalog der Reinhaltungsverbände
* @nicht-modelliert p91/litb: Aufgabenkatalog
* @nicht-modelliert p91/litc: Aufgabenkatalog
* @nicht-modelliert p91/litd: Aufgabenkatalog
* @nicht-modelliert p92/abs1: Inhalt des Sanierungsplanes
* @nicht-modelliert p92/abs2/satz1: Anhörung Interessierter
* @nicht-modelliert p92/abs2/satz2: Vorlage an die Mitgliederversammlung
* @nicht-modelliert p92/abs2/satz3: Begründungspflicht
* @nicht-modelliert p92/abs3/satz1: Vorlagepflicht an den Landeshauptmann
* @nicht-modelliert p92/abs3/satz3: Kundmachung
* @nicht-modelliert p92/abs3/satz4: Zurückstellung zur Aufklärung
* @nicht-modelliert p92/abs3/satz6: öffentliches Interesse an der Einhaltung
* @nicht-modelliert p92/abs4/satz1: Verfahren bei Änderung
* @nicht-modelliert p92/abs4/satz2: Änderungsverlangen der Behörde
* @nicht-modelliert p94/abs2: Berichtigung des Beitragsschlüssels
* @nicht-modelliert p94/abs3: Auskunftspflicht der Mitglieder ohne Rechnung
* @nicht-modelliert p95/abs1/satz1: Berufung durch Verordnung
* @nicht-modelliert p95/abs1/satz2: Auskunftspflicht
* @nicht-modelliert p95a/abs3: Auftrag an die Behörde zur Wahrung der Gläubigerinteressen, ohne Rechnung
* @nicht-modelliert p95a/abs4/satz2: Aufgaben des Liquidators
* @nicht-modelliert p95a/abs4/satz3: Befugnisse des Liquidators
* @nicht-modelliert p95a/abs4/satz4: Weisungsbindung
* @nicht-modelliert p95c/t1/satz2: Verweis auf den Maßstab des § 88d Abs 3
* @nicht-modelliert p96/abs1/satz1: Zuständigkeit des Landeshauptmannes
* @nicht-modelliert p96/abs1/satz3: Einsatz von Personen und Einrichtungen
* @nicht-modelliert p96/abs1/satz4: Aufsicht über Dachverbandsmitglieder
* @nicht-modelliert p96/abs2/satz1: Überwachungspflicht der Aufsicht
* @nicht-modelliert p96/abs2/satz2: Aufsichtsbefugnisse („insbesondere“)
* @nicht-modelliert p96/abs3/satz2: Auftrag der Behörde (Ermessen)
* @nicht-modelliert p96/abs4/satz2: Pflicht zur raschen Wiederherstellung
* @nicht-modelliert p96/abs5: Kontrolle durch den Rechnungshof
* @nicht-modelliert p97/abs1/satz3: Haftung nach dem 30. Hauptstück ABGB
* @nicht-modelliert p97/abs3/satz1: Entscheidung des Vorstandes im übertragenen Wirkungsbereich
* @nicht-modelliert p97/abs4: Vollstreckungstitel nach dem VVG

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 87 bis 97 WRG: Verband über mehrere Gemeinden, Beitrittspflicht, Zwangsverband, Sanierungsplan, Notmaßnahmen, Rechtsschutz, Verschwiegenheit | `wrg_verband_mehrere_gemeinden`, `wrg_verschwiegenheit_fuenf_jahre`, `wrg_rechtsschutz_verband`

namespace AustrianLawLean.WRG.Wasserverband87

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.WRG.Zwangsrechte60
open AustrianLawLean.WRG.Wassergenossenschaft73

/-! ## Zweck und Mitglieder -/

/-- § 87 Abs 1 Satz 1: Kann für diese Maßnahmen ein Verband gebildet werden? Nur, wenn sie sich über mehrere Gemeinden erstrecken.
    @key p87/abs1/satz1 -/
def verbandMoeglich (gemeinden : Nat) : Bool := decide (2 ≤ gemeinden)

/-- Wer als Mitglied in Betracht kommt. -/
inductive Rechtstraeger where
  | gebietskoerperschaft
  | wassergenossenschaft
  | verkehrswegErhalter
  | gewaesserNutzer
  | andere
  deriving DecidableEq, Repr

/-- § 87 Abs 2 und 3: Kommt der Rechtsträger als Mitglied in Betracht? `nichtBlossGeringfuegig`: er beeinträchtigt oder beansprucht Gewässer nicht bloß geringfügig.
    @key p87/abs2/lita
    @key p87/abs2/litb
    @key p87/abs2/litc
    @key p87/abs3/satz1 -/
def alsMitgliedInBetracht (r : Rechtstraeger) (nichtBlossGeringfuegig : Wertung) : Wertung :=
  match r with
  | .gebietskoerperschaft => .ja
  | .wassergenossenschaft => .ja
  | .verkehrswegErhalter => .ja
  | .gewaesserNutzer => nichtBlossGeringfuegig
  | .andere => .offen

/-- § 87 Abs 6: Ist auf Verlangen des Verbandes der Beitritt aufzuerlegen? `nutzenOderBeeintraechtigung`: wesentlicher Nutzen aus den Einrichtungen oder fühlbare Beeinträchtigung der Aufgaben durch zulässige wirtschaftliche Tätigkeit.
    @key p87/abs6 -/
def beitrittspflichtAbs6 (verlangtDerVerband : Bool) (nutzenOderBeeintraechtigung oeffentlicheInteressenEntgegen : Wertung) : Wertung :=
  (Wertung.ofBool verlangtDerVerband).und (nutzenOderBeeintraechtigung.und oeffentlicheInteressenEntgegen.nicht)

/-! ## Zwangsverband -/

/-- § 88b Abs 2 Satz 1: Ist der Zweck für einen Zwangsverband vorgesehen? lit a, b, d und h des § 73 Abs 1. -/
def zwangszweck88b : Zweck73 → Bool
  | .a => true
  | .b => true
  | .d => true
  | .h => true
  | _ => false

/-- § 88b Abs 2 mit §§ 87 Abs 1 und 88 Abs 3: Ist die Bildung (oder die Umbildung) eines Zwangsverbandes zulässig? Zweck vorgesehen, mindestens drei Beteiligte, Maßnahmen über mehrere Gemeinden, im öffentlichen Interesse geboten,
    andere befriedigende Regelung in angemessener Frist nicht zu erwarten.
    @key p88b/abs2/satz1
    @key p88b/abs2/satz2 -/
def zwangsverbandZulaessig (zweck : Zweck73) (beteiligte gemeinden : Nat) (geboten andereRegelungZuErwarten : Wertung) : Wertung :=
  (Wertung.ofBool (zwangszweck88b zweck && genugBeteiligte beteiligte && verbandMoeglich gemeinden)).und (geboten.und andereRegelungZuErwarten.nicht)

/-- § 88b Abs 3: Ist für die Zweckerweiterung eines Zwangsverbandes die Mehrheit erreicht? Zweidrittel der Stimmen aller Mitglieder; die Bestimmung nennt keinen Satzungsvorbehalt. Vor dem 1. Jänner 2000 `offen`.
    @key p88b/abs3 -/
def zweckerweiterungMehrheitErreicht (datum : Datum) (dafuer alle : Nat) : Wertung := aenderungBeschlossen datum .umlaufbeschluss false dafuer 0 alle

/-! ## Organe, Abrechnung, Bericht -/

/-- § 78 Abs 1 Satz 3 und § 88d Abs 1 Satz 3: Höchster Abstand der Abrechnungen in Jahren: Genossenschaft jährlich, Verband mindestens zweijährlich.
    @key p78/abs1/satz3
    @key p88d/abs1/satz3 -/
def abrechnungsabstand : Koerperschaft → Nat
  | .genossenschaft => 1
  | .verband => 2

/-- § 88e Abs 1 Satz 3: Mitgliederzahl von Vorstand und Schlichtungsstelle ohne Satzungsregel.
    @key p88e/abs1/satz3 -/
def organgroesse (satzung : Option Nat) : Nat := satzung.getD 3

/-- § 88e Abs 4 Satz 3: Der Vorstand beschließt mit einfacher Mehrheit nach Köpfen (ohne Satzungsvorbehalt; der Vorbehalt des Abs 3 gilt für die Mitgliederversammlung).
    @key p88e/abs4/satz3 -/
def vorstandsbeschluss (datum : Datum) (koepfeDafuer koepfeAbgegeben : Nat) : Wertung := einfacheMehrheit datum false koepfeDafuer koepfeAbgegeben

/-- § 88e Abs 4 Satz 2: Ist die Einstufung der Mitglieder zu überprüfen? Längstens alle sechs Jahre.
    @key p88e/abs4/satz2 -/
def einstufungUeberfaellig (letztePruefung heute : Datum) : Bool := Datum.lt (Datum.plusJahre letztePruefung 6) heute

/-- § 88e Abs 6 Satz 2: Ist die vorzeitige Abberufung eines Mitglieds der Schlichtungsstelle zulässig? Ohne Zustimmung der Behörde nicht; die Zustimmung ist notwendig, ob sie genügt, sagt der Satz nicht, ebenso nicht, was für eine
    nicht vorzeitige Beendigung gilt.
    @key p88e/abs6/satz2 -/
def abberufungZulaessig (vorzeitig zustimmungDerBehoerde : Bool) : Wertung := if vorzeitig && !zustimmungDerBehoerde then .nein else .offen

/-- § 89 Abs 2: Ist der Bericht an die Behörde überfällig? Höchstens fünf Jahre Abstand.
    @key p89/abs2 -/
def berichtUeberfaellig (letzterBericht heute : Datum) : Bool := Datum.lt (Datum.plusJahre letzterBericht 5) heute

/-! ## Sanierungsplan und Mitgliederpflichten -/

/-- § 92 Abs 3 Satz 2 und 5: Ist der Sanierungsplan zu genehmigen? Nur, wenn nach Überprüfung keine Bedenken entgegenstehen; versagt wird er bei Widerspruch zu Gesetz, Satzungen oder öffentlichem Interesse.
    @key p92/abs3/satz2
    @key p92/abs3/satz5 -/
def sanierungsplanZuGenehmigen (bedenkenNachUeberpruefung widersprichtGesetz widersprichtSatzung widersprichtOeffentlichemInteresse : Wertung) : Wertung :=
  (widersprichtGesetz.oder (widersprichtSatzung.oder widersprichtOeffentlichemInteresse)).nicht.und bedenkenNachUeberpruefung.nicht

/-- § 92 Abs 5: Gilt die Erfüllung der Pflichten aus dem Plan als Erfüllung der Pflichten aus der Wasserberechtigung? Nur bei Sorgfalt (§ 31) und zumutbaren innerbetrieblichen Maßnahmen.
    @key p92/abs5 -/
def erfuelltDurchSanierungsplan (planpflichtenErfuellt sorgfaltNach31 zumutbareMassnahmen : Wertung) : Wertung :=
  planpflichtenErfuellt.und (sorgfaltNach31.und zumutbareMassnahmen)

/-- § 94 Abs 1: Darf der Verband Aufträge erteilen, Arbeiten übertragen oder Pflichten übernehmen? Nur soweit für eine wirtschaftliche Erfüllung erforderlich und zumutbar.
    @key p94/abs1/satz1
    @key p94/abs1/satz2 -/
def auftragAnMitglied (erforderlich zumutbar : Wertung) : Wertung := erforderlich.und zumutbar

/-- § 94 Abs 4: Sind die Projektunterlagen rechtzeitig vorgelegt? Spätestens mit dem Antrag auf behördliche Bewilligung, wenn die Maßnahme die Aufgaben des Verbandes voraussichtlich fühlbar berührt.
    @key p94/abs4 -/
def unterlagenRechtzeitig (beruehrtFuehlbar : Bool) (vorlage antragBewilligung : Datum) : Bool := !beruehrtFuehlbar || Datum.le vorlage antragBewilligung

/-- § 94 Abs 5: Hat der Verband Parteistellung? Satzungsgemäßer Zweck nach § 73 Abs 1 und das Verfahren kann ihn beeinträchtigen.
    @key p94/abs5/satz1
    @key p94/abs5/satz2 -/
def verbandIstPartei (satzungsgemaesserZweck verfahrenKannZweckBeeintraechtigen : Bool) : Bool := satzungsgemaesserZweck && verfahrenKannZweckBeeintraechtigen

/-- § 95 Abs 2: Darf der Verband vorübergehend Notmaßnahmen in den Betrieben seiner Mitglieder anordnen?
    @key p95/abs2 -/
def notmassnahmeErlaubt (unmittelbarDrohendeSchwereGefaehrdung : Bool) (nachteileVerhaeltnismaessig : Wertung) : Wertung :=
  (Wertung.ofBool unmittelbarDrohendeSchwereGefaehrdung).und nachteileVerhaeltnismaessig

/-- § 95 Abs 3: Ist vorher eine Stellungnahme des Verbandes einzuholen? Nicht bei Gefahr im Verzug und nicht, wenn er selbst nach Abs 1 berufen ist.
    @key p95/abs3 -/
def stellungnahmeEinzuholen (beruehrtVerbandszweck gefahrImVerzug selbstBerufen : Bool) : Bool := beruehrtVerbandszweck && !gefahrImVerzug && !selbstBerufen

/-- § 96 Abs 3 Satz 1: Ist ein Beschluss oder eine Verfügung zu beheben (samt Rückgängigmachen)?
    @key p96/abs3/satz1 -/
def beschlussZuBeheben (gesetzOderSatzungswidrig offenkundigGegenOeffentlichesInteresse : Bool) : Bool :=
  gesetzOderSatzungswidrig || offenkundigGegenOeffentlichesInteresse

/-- § 96 Abs 3 Satz 3: Darf die Behörde an Stelle des Verbandes handeln? Wenn er dem Auftrag nicht nachkommt.
    @key p96/abs3/satz3 -/
def ersatzvornahmeVerband (auftragErteilt befolgt : Bool) : Bool := auftragErteilt && !befolgt

/-! ## Verschwiegenheit und Rechtsschutz -/

/-- § 97 Abs 1 Satz 1 und 2: Gilt die Verschwiegenheit noch? Während der Tätigkeit und fünf Jahre nach dem Ausscheiden.
    @key p97/abs1/satz1
    @key p97/abs1/satz2 -/
def verschwiegenheitGilt (ausgeschieden : Option Datum) (heute : Datum) : Bool :=
  match ausgeschieden with
  | none => true
  | some d => Datum.le heute (Datum.plusJahre d 5)

/-- Ab diesem Tag gilt die gelesene Fassung des § 97. -/
def fassung97 : Datum := ⟨2014, 1, 1⟩

/-- § 97 Abs 2 Satz 1: Ist die Schlichtungsstelle rechtzeitig angerufen (zwei Wochen ab Kenntnis der Entscheidung)? Schriftlich.
    @key p97/abs2/satz1 -/
def schlichtungsanrufungFrist (kenntnis eingelangt : Datum) (zurPost : Option Datum) : Wertung :=
  if Datum.lt kenntnis fassung97 then .offen else fristgerecht kenntnis (Datum.plusTage kenntnis 14) eingelangt zurPost

/-- Weg gegen eine Entscheidung eines Verbandsorgans. -/
inductive Rechtsschutz where
  | schlichtungsstelleDannVerwaltungsgericht
  | verwaltungsgericht
  deriving DecidableEq, Repr

/-- § 97 Abs 2 und 3: Im übertragenen Wirkungsbereich (§§ 90 Abs 3, 95) unmittelbar Beschwerde an das Verwaltungsgericht; sonst erst die Schlichtungsstelle.
    @key p97/abs2/satz2
    @key p97/abs3/satz2 -/
def rechtsschutz (uebertragenerWirkungsbereich : Bool) : Rechtsschutz :=
  if uebertragenerWirkungsbereich then .verwaltungsgericht else .schlichtungsstelleDannVerwaltungsgericht

/-! ## Sätze -/

/-- Mehrere Gemeinden, Mitgliederkreis, Beitrittspflicht und Zwangszwecke. -/
theorem wrg_verband_mehrere_gemeinden :
    verbandMoeglich 1 = false ∧ verbandMoeglich 2 = true ∧
    alsMitgliedInBetracht .gebietskoerperschaft .nein = .ja ∧ alsMitgliedInBetracht .wassergenossenschaft .nein = .ja ∧
    alsMitgliedInBetracht .verkehrswegErhalter .nein = .ja ∧ alsMitgliedInBetracht .gewaesserNutzer .nein = .nein ∧ alsMitgliedInBetracht .gewaesserNutzer .ja = .ja ∧
    alsMitgliedInBetracht .andere .ja = .offen ∧
    beitrittspflichtAbs6 true .ja .nein = .ja ∧ beitrittspflichtAbs6 false .ja .nein = .nein ∧ beitrittspflichtAbs6 true .nein .nein = .nein ∧
    beitrittspflichtAbs6 true .ja .ja = .nein ∧
    zwangszweck88b .a = true ∧ zwangszweck88b .b = true ∧ zwangszweck88b .d = true ∧ zwangszweck88b .h = true ∧ zwangszweck88b .c = false ∧
    zwangsverbandZulaessig .d 3 2 .ja .nein = .ja ∧ zwangsverbandZulaessig .c 3 2 .ja .nein = .nein ∧ zwangsverbandZulaessig .d 2 2 .ja .nein = .nein ∧
    zwangsverbandZulaessig .d 3 1 .ja .nein = .nein ∧ zwangsverbandZulaessig .d 3 2 .nein .nein = .nein ∧ zwangsverbandZulaessig .d 3 2 .ja .ja = .nein ∧
    zweckerweiterungMehrheitErreicht ⟨2026, 1, 1⟩ 20 30 = .ja ∧ zweckerweiterungMehrheitErreicht ⟨2026, 1, 1⟩ 19 30 = .nein ∧
    zweckerweiterungMehrheitErreicht ⟨1999, 12, 31⟩ 20 30 = .offen := by decide

/-- Abrechnung, Organe, Fristen nach Jahren. -/
theorem wrg_organe_und_berichte :
    abrechnungsabstand .genossenschaft = 1 ∧ abrechnungsabstand .verband = 2 ∧ organgroesse none = 3 ∧ organgroesse (some 5) = 5 ∧
    vorstandsbeschluss ⟨2026, 1, 1⟩ 2 3 = .ja ∧ vorstandsbeschluss ⟨2026, 1, 1⟩ 1 2 = .nein ∧
    einstufungUeberfaellig ⟨2020, 1, 1⟩ ⟨2026, 1, 1⟩ = false ∧ einstufungUeberfaellig ⟨2020, 1, 1⟩ ⟨2026, 1, 2⟩ = true ∧
    berichtUeberfaellig ⟨2021, 1, 1⟩ ⟨2026, 1, 1⟩ = false ∧ berichtUeberfaellig ⟨2021, 1, 1⟩ ⟨2026, 1, 2⟩ = true ∧
    abberufungZulaessig true false = .nein ∧ abberufungZulaessig true true = .offen ∧ abberufungZulaessig false false = .offen := by decide

/-- Sanierungsplan, Aufträge, Parteistellung, Notmaßnahmen und Aufsicht. -/
theorem wrg_sanierung_und_aufsicht :
    sanierungsplanZuGenehmigen .nein .nein .nein .nein = .ja ∧ sanierungsplanZuGenehmigen .nein .ja .nein .nein = .nein ∧ sanierungsplanZuGenehmigen .nein .nein .ja .nein = .nein ∧
    sanierungsplanZuGenehmigen .nein .nein .nein .ja = .nein ∧ sanierungsplanZuGenehmigen .ja .nein .nein .nein = .nein ∧ sanierungsplanZuGenehmigen .offen .nein .nein .nein = .offen ∧
    erfuelltDurchSanierungsplan .ja .ja .ja = .ja ∧ erfuelltDurchSanierungsplan .nein .ja .ja = .nein ∧ erfuelltDurchSanierungsplan .ja .nein .ja = .nein ∧
    erfuelltDurchSanierungsplan .ja .ja .nein = .nein ∧
    auftragAnMitglied .ja .ja = .ja ∧ auftragAnMitglied .nein .ja = .nein ∧ auftragAnMitglied .ja .nein = .nein ∧
    unterlagenRechtzeitig true ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ = true ∧ unterlagenRechtzeitig true ⟨2026, 3, 2⟩ ⟨2026, 3, 1⟩ = false ∧
    unterlagenRechtzeitig false ⟨2026, 3, 2⟩ ⟨2026, 3, 1⟩ = true ∧
    verbandIstPartei true true = true ∧ verbandIstPartei false true = false ∧ verbandIstPartei true false = false ∧
    notmassnahmeErlaubt true .ja = .ja ∧ notmassnahmeErlaubt false .ja = .nein ∧ notmassnahmeErlaubt true .nein = .nein ∧
    stellungnahmeEinzuholen true false false = true ∧ stellungnahmeEinzuholen true true false = false ∧ stellungnahmeEinzuholen true false true = false ∧
    stellungnahmeEinzuholen false false false = false ∧
    beschlussZuBeheben false false = false ∧ beschlussZuBeheben true false = true ∧ beschlussZuBeheben false true = true ∧
    ersatzvornahmeVerband true false = true ∧ ersatzvornahmeVerband true true = false ∧ ersatzvornahmeVerband false false = false := by decide

/-- Die Verschwiegenheit endet fünf Jahre nach dem Ausscheiden. -/
theorem wrg_verschwiegenheit_fuenf_jahre :
    verschwiegenheitGilt none ⟨2040, 1, 1⟩ = true ∧ verschwiegenheitGilt (some ⟨2021, 6, 1⟩) ⟨2026, 6, 1⟩ = true ∧
    verschwiegenheitGilt (some ⟨2021, 6, 1⟩) ⟨2026, 6, 2⟩ = false := by decide

/-- Rechtsschutz und Frist der Anrufung. -/
theorem wrg_rechtsschutz_verband :
    rechtsschutz false = .schlichtungsstelleDannVerwaltungsgericht ∧ rechtsschutz true = .verwaltungsgericht ∧
    schlichtungsanrufungFrist ⟨2026, 9, 1⟩ ⟨2026, 9, 15⟩ none = .ja ∧ schlichtungsanrufungFrist ⟨2026, 9, 1⟩ ⟨2026, 9, 16⟩ none = .nein ∧
    schlichtungsanrufungFrist ⟨1999, 9, 1⟩ ⟨1999, 9, 2⟩ none = .offen := by decide

/-- Am ersten Tag der gelesenen Fassung wird die Frist gerechnet. -/
theorem wrg_schlichtungsfrist_fassungstag : schlichtungsanrufungFrist ⟨2014, 1, 1⟩ ⟨2014, 1, 10⟩ none = .ja ∧
    schlichtungsanrufungFrist ⟨2013, 12, 31⟩ ⟨2014, 1, 10⟩ none = .offen := by decide

end AustrianLawLean.WRG.Wasserverband87

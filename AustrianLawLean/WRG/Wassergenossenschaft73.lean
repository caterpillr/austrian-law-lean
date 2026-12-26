import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.WRG.Zwangsrechte60

/-!
# Wassergenossenschaft und Wasserverband: Bildung, Stimmen, Kosten, Organe (§§ 73 bis 79 WRG)

Der Rechenkern dieses Moduls gilt für Genossenschaft und Verband; die Unterschiede sind der Parameter `Koerperschaft`. Die Verbandsregeln benützt `WRG.Wasserverband87`.

Fassung: RIS, geltende Fassung vom 26. Dezember 2026, CC BY 4.0, WRG (Gesetzesnummer `10010290`): § 73 (`NOR40050963`), § 74 (`NOR40151469`), § 75 (`NOR12143781`), § 76 (`NOR40023258`), § 77 (`NOR12143782`), § 78 (`NOR12143783`), § 78a (`NOR12143784`), § 79 (`NOR12143785`).

Zitate:
* **§ 73 WRG:**
  * § 73 Abs 1 Satz 1: „Zur Verfolgung wasserwirtschaftlich bedeutsamer Zielsetzungen können Wassergenossenschaften gebildet werden.“
  * § 73 Abs 1 Satz 2: „Zweck einer Wassergenossenschaft kann insbesondere sein:“
  * § 73 Abs 1 lit a: „der Schutz von Grundeigentum und Bauwerken gegen Wasserschäden, die Regulierung des Laufes oder die Regelung des Abflusses (Wasserstandes) eines Gewässers, Vorkehrungen gegen Wildbäche und Lawinen, die Instandhaltung von Ufern und Gerinnen einschließlich der Räumung;“
  * § 73 Abs 1 lit b: „die Versorgung mit Trink-, Nutz- und Löschwasser einschließlich der notwendigen Speicherungs-, Anreicherungs- und Schutzmaßnahmen;“
  * § 73 Abs 1 lit c: „die Ent- und Bewässerung sowie die Regelung des Grundwasserhaushaltes;“
  * § 73 Abs 1 lit d: „die Beseitigung und Reinigung von Abwässern sowie die Reinhaltung von Gewässern;“
  * § 73 Abs 1 lit e: „die Errichtung, Benutzung und Erhaltung gemeinsamer, der Ausnutzung und Veredelung der Wasserkraft dienender Anlagen;“
  * § 73 Abs 1 lit f: „die Leistung von Beiträgen zu wasserbaulichen oder wasserwirtschaftlichen Maßnahmen anderer;“
  * § 73 Abs 1 lit g: „die Vorsorge für ausgleichende Maßnahmen an Gewässern, soweit solche durch Anlagen mehrerer Wasserberechtigter erforderlich werden;“
  * § 73 Abs 1 lit h: „die Ausübung der regelmäßigen Aufsicht über Gewässer und Wasseranlagen oder die Beitragsleistung hiezu;“
  * § 73 Abs 1 lit i: „die Kontrolle, Betreuung und Instandhaltung wasserrechtlich bewilligter Anlagen;“
  * § 73 Abs 1 lit j: „die Sammlung, Verwertung und Beseitigung von Abfällen.“
  * § 73 Abs 2: „Die Beschränkung auf einzelne der genannten Zwecke oder die Vereinigung verschiedener Zwecke ist zulässig.“
  * § 73 Abs 3 Satz 1: „Neben den wasserbaulichen oder wasserwirtschaftlichen Maßnahmen können auch mit ihnen zusammenhängende oder durch sie bedingte Aufgaben, wie zum Beispiel bei Entwässerungen die Durchführung landwirtschaftlicher Folgeeinrichtungen, bei der Reinhaltung von Gewässern die Verwertung oder Beseitigung von Abfällen, zusätzlicher Genossenschaftszweck sein.“
  * § 73 Abs 3 Satz 2: „Zusätzliche Genossenschaftszwecke sind nur zulässig, soweit dadurch die Erfüllung eines in Abs. 1 genannten Zweckes nicht beeinträchtigt wird.“
* **§ 74 WRG:**
  * § 74 Abs 1 Satz 1: „Eine Wassergenossenschaft wird gebildet“
  * § 74 Abs 1 lit a: „durch Anerkennung einer freien Vereinbarung der daran Beteiligten (freiwillige Genossenschaft),“
  * § 74 Abs 1 lit b: „durch Anerkennung eines Mehrheitsbeschlusses der Beteiligten und gleichzeitige Beiziehung der widerstrebenden Minderheit (Genossenschaft mit Beitrittszwang, § 75),“
  * § 74 Abs 1 lit c: „durch Bescheid des Landeshauptmannes (Zwangsgenossenschaft, § 76).“
  * § 74 Abs 2 Satz 1: „Der Anerkennungsbescheid schließt die Genehmigung der Satzungen in sich.“
  * § 74 Abs 2 Satz 2: „Die Wassergenossenschaft erlangt Rechtspersönlichkeit als Körperschaft öffentlichen Rechtes, wenn gegen einen Bescheid gemäß Abs. 1 kein ordentliches Rechtsmittel mehr ergriffen werden kann.“
  * § 74 Abs 3: „Zur Bildung einer Wassergenossenschaft sind mindestens drei Beteiligte erforderlich.“
  * § 74 Abs 4: „Mangels anderweitiger Vereinbarung tritt durch die Bildung einer Wassergenossenschaft keine Änderung in bestehenden Wasserberechtigungen oder im Eigentume von Wasseranlagen ein.“
* **§ 75 WRG:**
  * § 75 Abs 1 Satz 1: „Wenn über Zweck, Umfang und Art eines Unternehmens (§ 73) keine Vereinbarung aller Beteiligten zustande kommt, das Unternehmen aber von einer Mehrheit der Beteiligten begehrt wird und von unzweifelhaftem Nutzen ist, sich ferner ohne Ausdehnung auf Liegenschaften oder Anlagen einer widerstrebenden Minderheit technisch und wirtschaftlich nicht zweckmäßig durchführen läßt, hat die Wasserrechtsbehörde die widerstrebenden Beteiligten auf Antrag der Mehrheit durch Bescheid zu verhalten, der zu bildenden Genossenschaft beizutreten.“
  * § 75 Abs 1 Satz 2: „Unter den gleichen Voraussetzungen kann eine freiwillige Genossenschaft in eine Genossenschaft mit Beitrittszwang umgebildet werden.“
  * § 75 Abs 2: „Beteiligte, denen aus der Teilnahme am genossenschaftlichen Unternehmen kein Nutzen erwächst, können zum Beitritt nur insoweit verhalten werden, als sie durch unmittelbare oder mittelbare Änderung der Abflußverhältnisse oder der Bodengestaltung, durch Verunreinigung von Gewässern oder durch sonstige Eingriffe in den Wasserhaushalt das genossenschaftliche Unternehmen mitveranlaßt haben.“
  * § 75 Abs 3 Satz 1: „Die Wasserrechtsbehörde hat nach Ermittlung aller für die Bildung der Genossenschaft maßgebenden Umstände zunächst den Umfang des Unternehmens klarzustellen und zu bestimmen, welche Liegenschaften oder Anlagen und in welchem Ausmaße sie bei Bildung der Genossenschaft als beteiligt anzusehen sind.“
  * § 75 Abs 3 Satz 2: „Hierauf ist das Verhältnis der für und der gegen das Unternehmen abgegebenen Stimmen zu ermitteln; wer sich nicht oder nicht bestimmt erklärt hat, ist den für das Unternehmen Stimmenden beizuzählen.“
  * § 75 Abs 4: „Die zur Geltendmachung des Beitrittszwanges erforderliche Mehrheit ist nach dem Maßstabe für die Aufteilung der Kosten (§ 78) zu berechnen.“
  * § 75 Abs 5: „Ergibt sich nicht die gesetzlich erforderliche Stimmenmehrheit oder sind die sonstigen Erfordernisse nicht vorhanden, so daß ein Zwang gegen die Minderheit nicht gerechtfertigt ist, so hat sich die behördliche Entscheidung auf den Ausspruch zu beschränken, daß die den Beitritt Verweigernden hiezu nicht verhalten werden können.“
* **§ 76 WRG:**
  * § 76 Abs 1 Satz 1: „Wenn es im öffentlichen Interesse dringend geboten ist, können Wassergenossenschaften zwangsweise gebildet werden“
  * § 76 Abs 1 lit a: „aus den Eigentümern der beteiligten Liegenschaften zu den in § 73 Abs. 1 lit. a, b, c und h genannten Zwecken,“
  * § 76 Abs 1 lit b: „aus den Eigentümern von Wasseranlagen, durch die Gewässer benutzt oder nachteilig beeinflußt werden, § 73 Abs. 1 lit. a, c, d, e, g und i genannten Zwecken,“
  * § 76 Abs 1 lit c: „aus den in § 44 Abs. 1 genannten Personen zwecks Übernahme, Aufteilung und Leistung des angemessenen Interessentenbeitrages (§ 73 Abs. 1 lit. f).“
  * § 76 Abs 2: „Der Bescheid nach Abs. 1 muß Zweck und Umfang der Genossenschaft genau bezeichnen und eine Frist für die Vorlage der Satzungen einräumen (§ 77 Abs. 2).“
* **§ 77 WRG:**
  * § 77 Abs 1: „Die Satzungen haben die Tätigkeit der Wassergenossenschaft zu regeln; sie sind von den Mitgliedern einer freiwilligen Genossenschaft zugleich mit der freien Vereinbarung von den Mitgliedern einer Genossenschaft mit Beitrittszwang vor dem Antrag auf Beiziehung der widerstrebenden Minderheit zu beschließen.“
  * § 77 Abs 2: „Satzungen von Zwangsgenossenschaften sind, sofern sie nicht von der Genossenschaft innerhalb der eingeräumten Frist (§ 76 Abs. 2) vorgelegt werden und genehmigt werden können, durch die Wasserrechtsbehörde zu erlassen.“
  * § 77 Abs 3 Satz 1: „Die Satzungen haben Bestimmungen zu enthalten über“
  * § 77 Abs 3 lit a: „den Namen, Sitz, Zweck und Umfang der Genossenschaft,“
  * § 77 Abs 3 lit b: „Kriterien für die Mitgliedschaft und Grundsätze für die Ermittlung der auf die einzelnen Mitglieder entfallenden Stimmen,“
  * § 77 Abs 3 lit c: „die Rechte und Pflichten der Mitglieder und die Art der Ausübung des Stimmrechtes,“
  * § 77 Abs 3 lit d: „die Ermittlung des Maßstabes für die Aufteilung der Kosten, über die Festsetzung der Mitgliedsbeiträge und ihre Einhebung,“
  * § 77 Abs 3 lit e: „die Zusammensetzung, die Wahl, die Beschlußfassung, die Funktionsdauer und den Wirkungskreis der Genossenschaftsorgane,“
  * § 77 Abs 3 lit f: „die Vertretung der Genossenschaft nach außen und die Fertigung von Urkunden, durch die rechtliche Verpflichtungen der Genossenschaft begründet werden,“
  * § 77 Abs 3 lit g: „jene Angelegenheiten einschließlich Änderungen der Satzung, hinsichtlich derer eine Beschlußfassung nur mit besonderer Mehrheit erfolgen kann,“
  * § 77 Abs 3 lit h: „den Voranschlag und die Rechnungsprüfung,“
  * § 77 Abs 3 lit i: „die Schlichtung der zwischen den Mitgliedern oder zwischen ihnen und der Genossenschaft aus dem Genossenschafsverhältnis entstandenen Streitigkeiten,“
  * § 77 Abs 3 lit k: „die Auflösung der Genossenschaft, die Regelung ihrer Forderungen und Verbindlichkeiten sowie die Liquidierung ihres Vermögens,“
  * § 77 Abs 3 lit l: „sonstige für die Genossenschaft bedeutsame Fragen.“
  * § 77 Abs 4: „In den Satzungen kann auch eine örtliche oder sachliche Gliederung der Genossenschaft sowie gegebenenfalls unter Wahrung des Beitragsverhältnisses die stärkere Heranziehung bestimmter Mitglieder oder bestimmter Gruppen von Mitgliedern zu besonderen Maßnahmen und Leistungen geregelt werden.“
  * § 77 Abs 5 Satz 1: „Änderungen der Satzungen nach Abs. 3 lit. g oder des Maßstabes für die Aufteilung der Kosten (§ 78) bedürfen wenigstens der Zweidrittelmehrheit der Stimmen der bei einer hierüber einberufenen Mitgliederversammlung anwesenden Mitglieder, im Falle eines Umlaufbeschlusses der Zweidrittelmehrheit der Stimmen aller Mitglieder.“
  * § 77 Abs 5 Satz 2: „Sie werden erst nach Genehmigung durch die Wasserrechtsbehörde wirksam.“
  * § 77 Abs 5 Satz 3: „Bei Zwangsgenossenschaften findet Abs. 2 sinngemäß Anwendung.“
  * § 77 Abs 6: „Haben sich die für die Aufteilung der Kosten maßgeblichen Verhältnisse geändert oder erscheint der Maßstab für die Verteilung der Kosten unbillig und wird innerhalb zumutbarer Frist keine Änderung nach Abs. 5 beschlossen, so hat die Behörde auf Antrag eines Mitgliedes eine der Änderung entsprechende, nach § 78 angemessene Kostenaufteilung festzusetzen.“
  * § 77 Abs 7 Satz 1: „Einer Satzung (Satzungsänderung) ist die Genehmigung zu versagen, soweit sie mit den Bestimmungen dieses Bundesgesetzes in Widerspruch steht, oder wenn sie nicht satzungsgemäß zustandegekommen ist.“
  * § 77 Abs 7 Satz 2: „Auf sonstige Mängel kann die Wassergenossenschaft hingewiesen werden.“
* **§ 78 WRG:**
  * § 78 Abs 1 Satz 1: „Die Genossenschaft hat für jede Geschäftsperiode im voraus einen Voranschlag als Grundlage für die Verwaltung aller Einnahmen und Ausgaben aufzustellen.“
  * § 78 Abs 1 Satz 2: „Die Geschäftsperiode darf drei Jahre nicht überschreiten; ist in den Satzungen keine Dauer für die Geschäftsperiode festgelegt, beträgt die Geschäftsperiode ein Jahr.“
  * § 78 Abs 1 Satz 3: „In jedem Fall hat eine jährliche Abrechnung zu erfolgen.“
  * § 78 Abs 2 Satz 1: „Soweit die Kosten, die der Genossenschaft aus der Erfüllung ihrer Aufgaben erwachsen, nicht anderweitig gedeckt werden können, sind sie nach dem durch die Satzungen oder durch besondere Übereinkommen festgesetzten Maßstab auf die Mitglieder umzulegen, wobei auch zu bestimmen ist, wieweit die Beiträge in Geld-, Dienst- oder Sachleistungen zu bestehen haben.“
  * § 78 Abs 2 Satz 2: „Bei der Umlegung können auch jene Kosten berücksichtigt werden, die in der der jeweiligen Geschäftsperiode folgenden Geschäftsperiode voraussichtlich anfallen.“
  * § 78 Abs 3 Satz 1: „Mangels eines derartigen Maßstabes sind die Kosten zu berechnen“
  * § 78 Abs 3 lit a: „für Ent- und Bewässerungen nach dem Ausmaße der einbezogenen Grundflächen,“
  * § 78 Abs 3 lit b: „für die Versorgung mit Trink- und Nutzwasser nach dem Wasserverbrauche,“
  * § 78 Abs 3 lit c: „für Wasserkraftnutzungen nach dem Verhältnis der bewilligten Nutzung,“
  * § 78 Abs 3 lit d: „für die Beseitigung und Reinigung von Abwässern nach Menge und Art des Abwasseranfalles, für die Reinhaltung von Gewässern nach Grad und Wirkung der verursachten Gewässerverunreinigung,“
  * § 78 Abs 3 lit e: „in allen anderen Fällen nach dem Verhältnis des zu erlangenden Vorteiles oder zu beseitigenden Nachteiles.“
  * § 78 Abs 4: „Hiebei sind bestehende Verpflichtungen und besondere Vorteile, die die Genossenschaft einzelnen Mitgliedern bietet, oder Lasten, die sie ihnen abnimmt, aber auch Vorteile, die der Genossenschaft durch einzelne Mitglieder erwachsen, entsprechend zu berücksichtigen.“
  * § 78 Abs 5: „Ist der den einzelnen Liegenschaften und Anlagen zukommende Vorteil (abgewendete Nachteil) erheblich verschieden, so können sie in Klassen mit entsprechend abgestufter Beitragsleistung eingeteilt werden.“
  * § 78 Abs 6: „Wenn bei Vereinigung verschiedener Zwecke (§ 73 Abs. 2) weder in den Satzungen eine Bestimmung enthalten noch ein besonderes Übereinkommen getroffen ist, hat die Wasserrechtsbehörde den Maßstab für die Aufteilung der Kosten so festzusetzen, daß die verschiedenartigen Interessen in billiger Weise berücksichtigt werden.“
  * § 78 Abs 7: „Die anläßlich der Bildung einer Wassergenossenschaft einzelnen Mitgliedern erwachsenen Kosten sind von der Genossenschaft in dem als notwendig anerkannten Umfange zu ersetzen.“
* **§ 78a WRG:**
  * § 78a Abs 1 Satz 1: „Genossenschaftsorgane sind insbesondere die Mitgliederversammlung, der Ausschuß, der Obmann, in den Fällen des § 79 Abs. 3 der Geschäftsführer.“
  * § 78a Abs 1 Satz 2: „Die Zahl der Mitglieder des Ausschusses ist durch die Satzungen zu bestimmen.“
  * § 78a Abs 2 Satz 1: „In der Mitgliederversammlung haben alle Genossenschaftsmitglieder Sitz und Stimme.“
  * § 78a Abs 2 Satz 2: „Sofern die Satzungen nichts anderes bestimmen, richtet sich das Stimmenverhältnis der Mitglieder nach dem Maßstab für die Aufteilung der Kosten, wobei der ein Drittel der Gesamtkosten übersteigende Kostenanteil eines Mitgliedes außer Betracht bleibt.“
  * § 78a Abs 3 Satz 1: „Der Mitgliederversammlung obliegt insbesondere die Beschlußfassung über die Satzungen und den Voranschlag sowie die Wahl des Ausschusses.“
  * § 78a Abs 3 Satz 2: „Für die zur Gültigkeit eines Beschlusses oder einer Wahl erforderliche Stimmenzahl sind die Satzungen maßgebend; falls diese darüber nichts besagen, genügt die einfache Mehrheit der abgegebenen Stimmen.“
  * § 78a Abs 3 Satz 3: „§ 77 Abs. 5 bleibt unberührt.“
  * § 78a Abs 4 Satz 1: „Dem Obmann bzw. dessen Stellvertreter obliegt die Vertretung der Genossenschaft nach außen.“
  * § 78a Abs 4 Satz 2: „Darüber hinaus hat die Satzung den weiteren Handlungsbereich festzulegen.“
* **§ 79 WRG:**
  * § 79 Abs 1 Satz 1: „Zur Leitung und Besorgung der Genossenschaftsangelegenheiten hat die Mitgliederversammlung aus ihrer Mitte durch einfache Mehrheit aller abgegebenen Stimmen (§ 78 Abs. 7) einen Ausschuß zu wählen.“
  * § 79 Abs 1 Satz 2: „Einer Minderheit von wenigstens 20 v. H. ist auf ihr Verlangen eine verhältnismäßige Vertretung im Ausschuß einzuräumen.“
  * § 79 Abs 2 Satz 1: „Sofern die Satzungen nicht eine Direktwahl durch die Mitgliederversammlung vorsehen, hat der Ausschuß aus seiner Mitte durch einfache, nach Köpfen zu berechnende Stimmenmehrheit den Obmann und dessen Stellvertreter zu wählen.“
  * § 79 Abs 2 Satz 2: „Wird der Obmann direkt gewählt, dann gehört er dem Ausschuß als stimmberechtigtes Mitglied an.“
  * § 79 Abs 3 Satz 1: „Besteht die Genossenschaft aus weniger als 20 Mitgliedern, so kann an Stelle des Ausschusses ein Geschäftsführer, der die Aufgabe des Ausschusses und des Obmannes in sich vereinigt, mit einem Stellvertreter gewählt werden.“
  * § 79 Abs 3 Satz 2: „In diesem Falle können Einberufung und Leitung der Genossenschaftsversammlung einem eigenen Vorsitzenden übertragen werden.“
  * § 79 Abs 4: „Ergibt sich bei den Wahlen nicht die erforderliche Mehrheit, so entscheidet eine engere Wahl zwischen jenen beiden Mitgliedern, welche die meisten Stimmen erhalten haben, und bei Stimmengleichheit das Los.“
  * § 79 Abs 5: „Die Namen der Gewählten und der für die Genossenschaft Zeichnungsberechtigten sind der Wasserrechts- und Wasserbuchbehörde anzuzeigen.“
  * § 79 Abs 6: „Beschwerden betreffend Wahlvorgang und Wahlrecht sind nur binnen zwei Wochen ab dem Zeitpunkt der Wahl zulässig und bei der Behörde einzubringen.“
  * § 79 Abs 7 Satz 1: „Sofern die Satzungen nichts anderes bestimmen, beträgt die Funktionsdauer der gewählten Genossenschaftsorgane drei Jahre.“
  * § 79 Abs 7 Satz 2: „Endet die Funktionsperiode vor dem Amtsantritt der neu gewählten Organe, dann bleiben die bisherigen Organe bis zum Amtsantritt der neu gewählten Organe im Amt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 26. Dezember 2026.

* **§ 74 Abs 1, VwGH Ro 2022/07/0004** (6. 6. 2024, `ECLI:AT:VWGH:2024:RO2022070004.J01`): »Nach § 74 Abs. 1 lit. a und b WRG 1959 ist für die Gründung sowohl einer freiwilligen Genossenschaft als auch einer Genossenschaft mit Beitrittszwang eine (freiwillige) Vereinbarung der Interessenten erforderlich« Zu `gebildet`.
* **§ 75, VwGH 2012/07/0049** (25. 6. 2015, `ECLI:AT:VWGH:2015:2012070049.X01`): dem Antrag nach § 75 muss die einstimmig beschlossene Satzung der Mehrheit beiliegen (Zusammenfassung). Nicht modelliert.
* **§ 74 Abs 2, OGH RS0035369** (`ECLI:AT:OGH0002:1975:RS0035369`): »Erst mit Rechtskraft eines ausdrücklichen Anerkennungsbescheides der Wasserrechtsbehörde erlangt eine Wassergenossenschaft Rechtspersönlichkeit als Körperschaft des öffentlichen Rechtes und damit Parteifähigkeit im Sinne der ZPO.« Zu `rechtspersoenlich`.

* **§ 88a Abs 1, VwGH Ro 2021/07/0007** (30. 6. 2022, `ECLI:AT:VWGH:2022:RO2021070007.J04`): »Voraussetzung für die Zulässigkeit eines Antrags nach § 88a Abs. 1 WRG 1959 ist der Versuch der Mehrheit, eine Vereinbarung mit der Minderheit über das Verbandsvorhaben herzustellen und das Scheitern dieses Versuchs.« Zum Feld `keineVereinbarungAller`.
* **§ 88a Abs 1, VwGH Ro 2021/07/0007** (30. 6. 2022, `ECLI:AT:VWGH:2022:RO2021070007.J06`): »Der unzweifelhafte Nutzen ist an objektiven - und nicht subjektiven - Maßstäben nach den in § 73 Abs. 1 WRG 1959 genannten Zwecken zu messen.« Zum Feld `unzweifelhafterNutzen`; nach demselben Rechtssatz braucht es den Nutzen auch für die Minderheit, außer im Fall des § 88a Abs 2.

## Befunde

* **Befund in Alltagssprache (`wrg_beitrittszwang_schweigen_zaehlt_ja`):** Wer sich zu einem Vorhaben nicht äußert, zählt bei der Mehrheit als Zustimmung.
* **Kostenaufteilung (`wrg_kostenaufteilung_behoerde`):** Passt der Kostenschlüssel nicht mehr und ändert die Genossenschaft ihn in zumutbarer Frist nicht, muss die Behörde ihn auf Antrag eines Mitglieds neu festsetzen.
* **Befund in Alltagssprache (`wrg_kostendeckel`):** Bei der Genossenschaft zählt für die Stimmen höchstens ein Drittel der Kosten eines Mitglieds, beim Verband höchstens die Hälfte.
* **Verweisfehler (`wrg_stimmen_79`):** § 79 Abs 1 verweist für die Stimmen auf „§ 78 Abs. 7“, dort stehen seit 1. Jänner 2000 die Gründungskosten; gemeint ist offenkundig § 78a Abs 2. Die WRG-Novelle 1999, BGBl. I Nr. 155/1999, hat den alten Abs 7 in § 78a verschoben, den Verweis aber nicht angepasst.

## Annahmen

* Stimmenverhältnis ohne Satzungsregelung: Jedes Mitglied hat so viel Gewicht wie sein Kostenanteil, aber nicht mehr als die Grenze (ein Drittel oder die Hälfte). Der darüber liegende Teil bleibt auch in der Gesamtzahl außer Betracht.
* Kostenanteile sind ganze Zahlen (etwa Prozentpunkte oder Euro); „Gesamtkosten“ ist die Summe aller Anteile.
* „Unzweifelhafter Nutzen“, „zweckmäßig“, „im öffentlichen Interesse dringend geboten“, „wesentlich“ kommen als Wertungen.
* Vor dem 1. Jänner 2000 (Fassungen der §§ 75, 77 bis 79) sind Stimmenrechnung, Mehrheiten und Kostenaufteilung `offen` (bzw. ohne Zahl).
* Wo die Satzung abweichen oder mehr verlangen darf, ist das eine Eingabe: Dann ist das Ergebnis `offen`.
* Unmögliche Stimmenzahlen (mehr Ja-Stimmen als Stimmen, ein Anteil über den Gesamtkosten) sind `offen`.

## Nicht modelliert

* @nicht-modelliert p73/abs1/satz1: Ermächtigung zur Bildung ohne eigene Voraussetzung
* @nicht-modelliert p73/abs1/satz2: beispielhafte Zweckliste („insbesondere“), nicht abschließend
* @nicht-modelliert p73/abs1/lita: Zweckkatalog; der Buchstabe dient in §§ 76 und 88b als Eingabe
* @nicht-modelliert p73/abs1/litb: Zweckkatalog wie lit a
* @nicht-modelliert p73/abs1/litc: Zweckkatalog wie lit a
* @nicht-modelliert p73/abs1/litd: Zweckkatalog wie lit a
* @nicht-modelliert p73/abs1/lite: Zweckkatalog wie lit a
* @nicht-modelliert p73/abs1/litf: Zweckkatalog wie lit a
* @nicht-modelliert p73/abs1/litg: Zweckkatalog wie lit a
* @nicht-modelliert p73/abs1/lith: Zweckkatalog wie lit a
* @nicht-modelliert p73/abs1/liti: Zweckkatalog wie lit a
* @nicht-modelliert p73/abs1/litj: Zweckkatalog wie lit a
* @nicht-modelliert p73/abs2: Zulässigkeit von Beschränkung oder Vereinigung der Zwecke ohne eigene Voraussetzung
* @nicht-modelliert p75/abs3/satz1: Ermittlungspflicht der Behörde (Umfang und Beteiligte), keine Rechnung
* @nicht-modelliert p74/abs1/satz1: Einleitung der Bildungsarten
* @nicht-modelliert p74/abs2/satz1: Rechtswirkung des Anerkennungsbescheides (Genehmigung der Satzungen)
* @nicht-modelliert p76/abs2: Inhalt des Bescheides (Zweck, Umfang, Frist), keine Rechnung
* @nicht-modelliert p77/abs1: Zeitpunkt des Satzungsbeschlusses
* @nicht-modelliert p77/abs2: Erlass der Satzung durch die Behörde bei Säumnis
* @nicht-modelliert p77/abs3/satz1: Einleitung des Satzungsinhalts
* @nicht-modelliert p77/abs3/lita: Satzungsinhaltskatalog (Name, Sitz, Zweck, Umfang), Satzungsautonomie
* @nicht-modelliert p77/abs3/litb: Satzungsinhaltskatalog
* @nicht-modelliert p77/abs3/litc: Satzungsinhaltskatalog
* @nicht-modelliert p77/abs3/litd: Satzungsinhaltskatalog
* @nicht-modelliert p77/abs3/lite: Satzungsinhaltskatalog
* @nicht-modelliert p77/abs3/litf: Satzungsinhaltskatalog
* @nicht-modelliert p77/abs3/litg: Satzungsinhaltskatalog; die Angelegenheiten mit besonderer Mehrheit sind in `aenderungBeschlossen` Eingabe
* @nicht-modelliert p77/abs3/lith: Satzungsinhaltskatalog
* @nicht-modelliert p77/abs3/liti: Satzungsinhaltskatalog (Schlichtung); Rechtsweg in `Mitgliedschaft80`
* @nicht-modelliert p77/abs3/litk: Satzungsinhaltskatalog
* @nicht-modelliert p77/abs3/litl: Satzungsinhaltskatalog
* @nicht-modelliert p77/abs4: Gestaltungsspielraum der Satzung ohne eigene Rechnung
* @nicht-modelliert p77/abs5/satz3: Verweis auf Abs 2 bei Zwangsgenossenschaften
* @nicht-modelliert p77/abs7/satz2: Hinweis auf sonstige Mängel
* @nicht-modelliert p78/abs1/satz1: Pflicht zum Voranschlag ohne eigene Voraussetzung
* @nicht-modelliert p78/abs2/satz1: Umlegung nach Satzungsmaßstab; der Maßstab kommt als Eingabe
* @nicht-modelliert p78/abs2/satz2: Ermessen bei der Berücksichtigung künftiger Kosten
* @nicht-modelliert p78/abs4: Wertung zum Ausgleich von Vorteilen und Lasten
* @nicht-modelliert p78/abs5: Einteilung in Beitragsklassen (Ermessen)
* @nicht-modelliert p78/abs6: Festsetzung des Maßstabes durch die Behörde nach Billigkeit
* @nicht-modelliert p78/abs7: Ersatz der Bildungskosten (Höhe nach behördlicher Anerkennung)
* @nicht-modelliert p78a/abs1/satz1: Organkatalog
* @nicht-modelliert p78a/abs1/satz2: Satzungsautonomie über die Zahl der Ausschussmitglieder
* @nicht-modelliert p78a/abs2/satz1: Sitz und Stimme aller Mitglieder ohne eigene Voraussetzung
* @nicht-modelliert p78a/abs3/satz1: Aufgabenkatalog der Mitgliederversammlung
* @nicht-modelliert p78a/abs3/satz3: Verweis, dass § 77 Abs 5 unberührt bleibt
* @nicht-modelliert p78a/abs4/satz1: Vertretung nach außen, keine Rechnung
* @nicht-modelliert p78a/abs4/satz2: Pflicht der Satzung zur Festlegung weiterer Handlungen
* @nicht-modelliert p79/abs2/satz2: Stimmberechtigung des direkt gewählten Obmanns im Ausschuss
* @nicht-modelliert p79/abs3/satz2: Ermessen (eigener Vorsitzender)
* @nicht-modelliert p79/abs5: Anzeigepflicht ohne Frist oder Folge

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 73 bis 79 WRG: gemeinsamer Kern von Genossenschaft und Verband (Bildung, Beitrittszwang, Stimmen mit Kostendeckel, Satzungsänderung, Wahlbeschwerde) | `wrg_beitrittszwang_schweigen_zaehlt_ja`, `wrg_kostendeckel`, `wrg_stimmen_79`

namespace AustrianLawLean.WRG.Wassergenossenschaft73

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.WRG.Zwangsrechte60

/-- Genossenschaft oder Verband; die Unterschiede sind Parameter. -/
inductive Koerperschaft where
  | genossenschaft
  | verband
  deriving DecidableEq, Repr

/-- Die Bildungsarten der §§ 74 und 88 Abs 1. -/
inductive Bildung where
  /-- freie Vereinbarung aller Beteiligten (lit a). -/
  | freiwillig
  /-- Mehrheitsbeschluss mit Beiziehung der Minderheit (lit b). -/
  | beitrittszwang
  /-- Bescheid des Landeshauptmannes (lit c). -/
  | zwang
  deriving DecidableEq, Repr

/-- § 74 Abs 3 und § 88 Abs 3: mindestens drei Beteiligte.
    @key p74/abs3
    @key p88/abs3 -/
def genugBeteiligte (anzahl : Nat) : Bool := decide (3 ≤ anzahl)

/-- § 74 Abs 1 und 3 und § 88 Abs 1 und 3: Ist die Körperschaft in dieser Form zustande gekommen? Immer mit mindestens drei Beteiligten; `anerkannt`: die Behörde hat die Vereinbarung oder den Beschluss anerkannt.
    @key p74/abs1/lita
    @key p74/abs1/litb
    @key p74/abs1/litc
    @key p88/abs1/satz1
    @key p88/abs1/lita
    @key p88/abs1/litb
    @key p88/abs1/litc -/
def gebildet (b : Bildung) (beteiligte : Nat) (vereinbarungAller mehrheitsbeschlussMitBeiziehung anerkannt bescheidDesLandeshauptmannes : Bool) : Bool :=
  genugBeteiligte beteiligte && (match b with
    | .freiwillig => vereinbarungAller && anerkannt
    | .beitrittszwang => mehrheitsbeschlussMitBeiziehung && anerkannt
    | .zwang => bescheidDesLandeshauptmannes)

/-- § 74 Abs 2 Satz 2 und § 88 Abs 2 Satz 2: Rechtspersönlichkeit erst, wenn gegen den Bescheid kein ordentliches Rechtsmittel mehr ergriffen werden kann.
    @key p74/abs2/satz2
    @key p88/abs2/satz2 -/
def rechtspersoenlich (bescheidNachAbs1 keinOrdentlichesRechtsmittelMehr : Bool) : Bool :=
  bescheidNachAbs1 && keinOrdentlichesRechtsmittelMehr

/-- § 74 Abs 4 und § 88 Abs 4: Bleiben bestehende Wasserberechtigungen und Eigentum an Anlagen unverändert? Nur bei anderweitiger Vereinbarung kann sich etwas ändern.
    @key p74/abs4
    @key p88/abs4 -/
def bestandUnveraendert (andereVereinbarung : Bool) : Wertung := if andereVereinbarung then .offen else .ja

/-- § 73 Abs 3 und § 87 Abs 1 Satz 3 und 4: Ist eine zusätzliche Aufgabe als Zweck zulässig?
    @key p73/abs3/satz1
    @key p73/abs3/satz2 -/
def zusatzzweckZulaessig (zusammenhaengendOderBedingt : Wertung) (beeintraechtigtHauptzweck : Wertung) : Wertung :=
  zusammenhaengendOderBedingt.und beeintraechtigtHauptzweck.nicht

/-! ## Beitrittszwang (§§ 75, 88a) -/

/-- Stimmen eines Beteiligten, gewogen mit seinem Kostenanteil. `erklaerung`: `.ja` dafür, `.nein` dagegen, `.offen` nicht oder nicht bestimmt erklärt. -/
structure Stimme where
  kostenanteil : Nat
  erklaerung : Wertung
  deriving DecidableEq, Repr

/-- § 75 Abs 3 Satz 2 und § 88a Abs 3 Satz 2: Summe der Ja-Stimmen; wer sich nicht oder nicht bestimmt erklärt, zählt dazu.
    @key p75/abs3/satz2
    @key p88a/abs3/satz2 -/
def dafuer (l : List Stimme) : Nat := (l.filter (fun s => s.erklaerung != .nein)).foldl (fun a s => a + s.kostenanteil) 0

/-- Summe aller Kostenanteile. -/
def gesamt (l : List Stimme) : Nat := l.foldl (fun a s => a + s.kostenanteil) 0

/-- § 75 Abs 4 und § 88a Abs 4: Mehrheit nach dem Kostenmaßstab (mehr als die Hälfte).
    @key p75/abs4
    @key p88a/abs4 -/
def mehrheitNachKosten (l : List Stimme) : Bool := decide (gesamt l < 2 * dafuer l)

/-- Die Voraussetzungen des § 75 Abs 1 und § 88a Abs 1 außer der Mehrheit. -/
structure Zwangslage where
  /-- Keine Vereinbarung aller Beteiligten (nach VwGH Ro 2021/07/0007: die Mehrheit hat sie versucht und ist gescheitert). -/
  keineVereinbarungAller : Bool
  /-- Antrag der Mehrheit. -/
  antragDerMehrheit : Bool
  /-- Von unzweifelhaftem Nutzen. -/
  unzweifelhafterNutzen : Wertung
  /-- Ohne die Minderheit technisch und wirtschaftlich nicht zweckmäßig. -/
  ohneMinderheitUnzweckmaessig : Wertung
  deriving DecidableEq, Repr

/-- § 75 Abs 1 und 5 und § 88a Abs 1 und 5: Muss die widerstrebende Minderheit beigezogen werden? Fehlt eine Voraussetzung, darf nur ausgesprochen werden, dass sie nicht verhalten werden kann.
    @key p75/abs1/satz1
    @key p75/abs5
    @key p88a/abs1/satz1
    @key p88a/abs5 -/
def minderheitBeizuziehen (l : List Stimme) (x : Zwangslage) : Wertung :=
  (Wertung.ofBool (x.keineVereinbarungAller && x.antragDerMehrheit && mehrheitNachKosten l)).und (x.unzweifelhafterNutzen.und x.ohneMinderheitUnzweckmaessig)

/-- § 75 Abs 1 Satz 2 und § 88a Abs 1 Satz 2: Darf eine freiwillige Körperschaft in eine mit Beitrittszwang umgebildet werden? Unter den gleichen Voraussetzungen.
    @key p75/abs1/satz2
    @key p88a/abs1/satz2 -/
def umbildungZulaessig (freiwillig : Bool) (l : List Stimme) (x : Zwangslage) : Wertung :=
  (Wertung.ofBool freiwillig).und (minderheitBeizuziehen l x)

/-- § 75 Abs 2 und § 88a Abs 2: Kann ein Beteiligter ohne Nutzen verhalten werden? Nur soweit er das Unternehmen mitveranlasst hat. Bei Nutzen (oder wenn er offen ist) entscheidet dieser Absatz nichts, sondern Abs 1: `offen`.
    @key p75/abs2
    @key p88a/abs2 -/
def ohneNutzenBeizuziehen (hatNutzen mitveranlasst : Wertung) : Wertung :=
  match hatNutzen with
  | .nein => mitveranlasst
  | _ => .offen

/-! ## Zwangsweise Bildung (§§ 76, 88b) -/

/-- Die Zweckbuchstaben des § 73 Abs 1. -/
inductive Zweck73 where
  | a | b | c | d | e | f | g | h | i | j
  deriving DecidableEq, Repr

/-- Die Mitgliederkreise der Zwangsgenossenschaft nach § 76 Abs 1 lit a bis c. -/
inductive Kreis76 where
  /-- lit a: Eigentümer der beteiligten Liegenschaften. -/
  | liegenschaften
  /-- lit b: Eigentümer von Wasseranlagen, die Gewässer benutzen oder nachteilig beeinflussen. -/
  | wasseranlagen
  /-- lit c: die in § 44 Abs 1 genannten Personen (Interessentenbeitrag). -/
  | interessentenbeitrag
  deriving DecidableEq, Repr

/-- § 76 Abs 1 lit a bis c: Ist eine Zwangsgenossenschaft dieses Kreises für diesen Zweck vorgesehen?
    @key p76/abs1/lita
    @key p76/abs1/litb
    @key p76/abs1/litc -/
def zwangszweck76 : Kreis76 → Zweck73 → Bool
  | .liegenschaften, z => z = .a || z = .b || z = .c || z = .h
  | .wasseranlagen, z => z = .a || z = .c || z = .d || z = .e || z = .g || z = .i
  | .interessentenbeitrag, z => z = .f

/-- § 76 Abs 1 Satz 1 und § 74 Abs 3: Zwangsgenossenschaft nur mit mindestens drei Beteiligten, wenn im öffentlichen Interesse dringend geboten und für Zweck und Kreis vorgesehen.
    @key p76/abs1/satz1 -/
def zwangsgenossenschaftZulaessig (kreis : Kreis76) (zweck : Zweck73) (beteiligte : Nat) (dringendGeboten : Wertung) : Wertung :=
  (Wertung.ofBool (zwangszweck76 kreis zweck && genugBeteiligte beteiligte)).und dringendGeboten

/-! ## Satzungsänderung (§§ 77, 88c) -/

/-- Wie abgestimmt wird. -/
inductive Verfahren where
  | versammlung
  | umlaufbeschluss
  deriving DecidableEq, Repr

/-- Ab diesem Tag gelten die gelesenen Fassungen (§§ 75, 77 bis 79). -/
def fassung2000 : Datum := ⟨2000, 1, 1⟩

/-- Zwei Drittel der Stimmen sind das gesetzliche Mindestmaß („wenigstens“); die Satzung darf mehr verlangen (`satzungVerlangtMehr`, dann `offen`). Unter dem Mindestmaß `nein`; mehr Ja-Stimmen als
    Stimmen sind unmöglich (`offen`). -/
def mindestensZweiDrittel (satzungVerlangtMehr : Bool) (dafuer stimmen : Nat) : Wertung :=
  if stimmen < dafuer then .offen
  else if decide (0 < stimmen ∧ 2 * stimmen ≤ 3 * dafuer) then (if satzungVerlangtMehr then .offen else .ja)
  else .nein

/-- § 77 Abs 5 Satz 1 und § 88c Abs 5 Satz 1: Reicht die Stimmenzahl für die besondere Änderung? Zwei Drittel der Stimmen der anwesenden Mitglieder, beim Umlaufbeschluss aller. Vor dem 1. Jänner 2000 `offen`.
    @key p77/abs5/satz1
    @key p88c/abs5/satz1 -/
def aenderungBeschlossen (datum : Datum) (v : Verfahren) (satzungVerlangtMehr : Bool) (dafuer anwesend alle : Nat) : Wertung :=
  if Datum.lt datum fassung2000 then .offen
  else match v with
    | .versammlung => mindestensZweiDrittel satzungVerlangtMehr dafuer anwesend
    | .umlaufbeschluss => mindestensZweiDrittel satzungVerlangtMehr dafuer alle

/-- § 77 Abs 6 und § 88c Abs 6: Muss die Behörde eine angemessene Kostenaufteilung festsetzen? Auf Antrag eines Mitglieds, wenn sich die maßgeblichen Verhältnisse geändert haben oder der Maßstab unbillig erscheint und innerhalb
    zumutbarer Frist keine Änderung nach Abs 5 beschlossen wird. Vor dem 1. Jänner 2000 `offen`.
    @key p77/abs6
    @key p88c/abs6 -/
def kostenaufteilungDurchBehoerde (datum : Datum) (antragEinesMitglieds : Bool) (verhaeltnisseGeaendert erscheintUnbillig keineAenderungInZumutbarerFrist : Wertung) : Wertung :=
  if Datum.lt datum fassung2000 then .offen
  else (Wertung.ofBool antragEinesMitglieds).und ((verhaeltnisseGeaendert.oder erscheintUnbillig).und keineAenderungInZumutbarerFrist)

/-- § 77 Abs 5 Satz 2 und § 88c Abs 5 Satz 2: Wirksam erst mit Genehmigung.
    @key p77/abs5/satz2
    @key p88c/abs5/satz2 -/
def aenderungWirksam (beschlossen genehmigt : Bool) : Bool := beschlossen && genehmigt

/-- § 77 Abs 7 Satz 1 und § 88c Abs 8 Satz 1: Ist die Genehmigung zu versagen?
    @key p77/abs7/satz1
    @key p88c/abs8/satz1 -/
def genehmigungZuVersagen (widersprichtGesetz satzungsgemaessZustandegekommen : Bool) : Bool :=
  widersprichtGesetz || !satzungsgemaessZustandegekommen

/-! ## Geschäftsperiode, Kostenmaßstab (§§ 78, 88d) -/

/-- Höchste Dauer der Geschäftsperiode in Jahren. -/
def periodeHoechstens : Koerperschaft → Nat
  | .genossenschaft => 3
  | .verband => 6

/-- Dauer ohne Satzungsregelung. -/
def periodeOhneSatzung : Koerperschaft → Nat
  | .genossenschaft => 1
  | .verband => 2

/-- § 78 Abs 1 Satz 2 und § 88d Abs 1 Satz 2: Die Dauer der Geschäftsperiode; `satzung`: die dort festgelegte Dauer in Jahren. Eine längere als die höchste ist unzulässig (`none`).
    @key p78/abs1/satz2
    @key p88d/abs1/satz2 -/
def geschaeftsperiode (k : Koerperschaft) (satzung : Option Nat) : Option Nat :=
  match satzung with
  | none => some (periodeOhneSatzung k)
  | some n => if n ≤ periodeHoechstens k && decide (0 < n) then some n else none

/-- Zweck für den Maßstab mangels Satzungsregel. -/
inductive Kostenzweck where
  | entUndBewaesserung
  | trinkUndNutzwasser
  | wasserkraft
  | abwasserbeseitigung
  | gewaesserreinhaltung
  | andere
  deriving DecidableEq, Repr

/-- Wonach umgelegt wird. -/
inductive Masszahl where
  | flaeche
  | wasserverbrauch
  | bewilligteNutzung
  | abwassermengeUndArt
  | verunreinigungsgrad
  | vorteilOderNachteil
  deriving DecidableEq, Repr

/-- § 78 Abs 3 und § 88d Abs 3: Der gesetzliche Maßstab, wenn weder Satzung noch Übereinkommen einen festlegt. Bei der Genossenschaft stehen Abwasser und Reinhaltung gemeinsam in lit d, beim Verband getrennt.
    @key p78/abs3/satz1
    @key p78/abs3/lita
    @key p78/abs3/litb
    @key p78/abs3/litc
    @key p78/abs3/litd
    @key p78/abs3/lite
    @key p88d/abs3/satz1
    @key p88d/abs3/lita
    @key p88d/abs3/litb
    @key p88d/abs3/litc
    @key p88d/abs3/litd
    @key p88d/abs3/lite
    @key p88d/abs3/litf -/
def masszahl : Kostenzweck → Masszahl
  | .entUndBewaesserung => .flaeche
  | .trinkUndNutzwasser => .wasserverbrauch
  | .wasserkraft => .bewilligteNutzung
  | .abwasserbeseitigung => .abwassermengeUndArt
  | .gewaesserreinhaltung => .verunreinigungsgrad
  | .andere => .vorteilOderNachteil

/-! ## Stimmen (§§ 78a Abs 2, 79, 88e) -/

/-- Grenze des Kostenanteils eines Mitglieds bei den Stimmen: ein Drittel (Genossenschaft) oder die Hälfte (Verband) der Gesamtkosten, als (Zähler, Nenner). -/
def deckel : Koerperschaft → Nat × Nat
  | .genossenschaft => (1, 3)
  | .verband => (1, 2)

/-- § 78a Abs 2 Satz 2 und § 88e Abs 2 Satz 2: Zählende Stimmen eines Mitglieds nach dem Gesetz, in Einheiten von 1/6 eines Kostenpunktes, damit Drittel und Hälfte ganzzahlig bleiben.
    `anteil`: Kostenanteil des Mitglieds, `gesamt`: Gesamtkosten. `none` (nicht gerechnet), wenn die Satzung etwas anderes bestimmt, vor dem 1. Jänner 2000 oder bei einem Anteil über den Gesamtkosten.
    @key p78a/abs2/satz2
    @key p88e/abs2/satz2 -/
def zaehlendeStimmen (datum : Datum) (k : Koerperschaft) (satzungBestimmtAnderes : Bool) (anteil gesamt : Nat) : Option Nat :=
  if Datum.lt datum fassung2000 || satzungBestimmtAnderes || decide (gesamt < anteil) then none
  else some (min (6 * anteil) (6 * gesamt * (deckel k).1 / (deckel k).2))

/-- § 79 Abs 1 Satz 1, § 78a Abs 3 Satz 2 und § 88e Abs 3 Satz 2: Ist eine Wahl oder ein Beschluss mit einfacher Mehrheit angenommen? Mehr als die Hälfte der abgegebenen Stimmen. `satzungRegeltStimmenzahl`: die Satzung
    bestimmt eine andere Stimmenzahl (§§ 78a, 88e Abs 3 Satz 2), dann `offen`. Ebenso vor dem 1. Jänner 2000 und bei mehr Ja-Stimmen als abgegebenen.
    @key p79/abs1/satz1
    @key p78a/abs3/satz2
    @key p88e/abs3/satz2 -/
def einfacheMehrheit (datum : Datum) (satzungRegeltStimmenzahl : Bool) (dafuer abgegeben : Nat) : Wertung :=
  if Datum.lt datum fassung2000 || satzungRegeltStimmenzahl || decide (abgegeben < dafuer) then .offen else Wertung.ofBool (decide (abgegeben < 2 * dafuer))

/-- § 79 Abs 1 Satz 2 und § 88e Abs 5: Hat die Minderheit Anspruch auf verhältnismäßige Vertretung? Genossenschaft: mindestens 20 vH (der Mitglieder oder Stimmen, wie der Aufrufer sie zählt).
    Verband: wenigstens ein Fünftel der Beitragsanteile.
    @key p79/abs1/satz2
    @key p88e/abs5 -/
def minderheitsvertretung (verlangt : Bool) (anteilMinderheit anteilGesamt : Nat) : Bool :=
  verlangt && decide (0 < anteilGesamt ∧ anteilGesamt ≤ 5 * anteilMinderheit)

/-- § 79 Abs 3 Satz 1: Kann statt des Ausschusses ein Geschäftsführer gewählt werden?
    @key p79/abs3/satz1 -/
def geschaeftsfuehrerStattAusschuss (mitglieder : Nat) : Bool := decide (mitglieder < 20)

/-- Ausgang der engeren Wahl. -/
inductive Wahlausgang where
  | ersterKandidat
  | zweiterKandidat
  | los
  deriving DecidableEq, Repr

/-- § 79 Abs 4 und § 88f Abs 2: Die engere Wahl zwischen den beiden mit den meisten Stimmen, bei Gleichheit das Los.
    @key p79/abs4
    @key p88f/abs2 -/
def engereWahl (stimmenErster stimmenZweiter : Nat) : Wahlausgang :=
  if stimmenZweiter < stimmenErster then .ersterKandidat else if stimmenErster < stimmenZweiter then .zweiterKandidat else .los

/-- Wer den Obmann und dessen Stellvertreter wählt. -/
inductive Obmannwahl where
  /-- Der Ausschuss (Vorstand) aus seiner Mitte, nach Köpfen. -/
  | ausschussNachKoepfen
  /-- Die Mitgliederversammlung selbst. -/
  | direktDurchMitgliederversammlung
  /-- Wie die Satzung es bestimmt. -/
  | nachSatzung
  deriving DecidableEq, Repr

/-- § 79 Abs 2 Satz 1: Genossenschaft: der Ausschuss, außer die Satzungen sehen eine Direktwahl durch die Mitgliederversammlung vor (nur diese Ausnahme).
    @key p79/abs2/satz1 -/
def obmannwahlGenossenschaft (satzungSiehtDirektwahlVor : Bool) : Obmannwahl := if satzungSiehtDirektwahlVor then .direktDurchMitgliederversammlung else .ausschussNachKoepfen

/-- § 88f Abs 1 Satz 1: Verband: der Vorstand, falls die Satzungen nichts anderes bestimmen.
    @key p88f/abs1/satz1 -/
def obmannwahlVerband (satzungBestimmtAnderes : Bool) : Obmannwahl := if satzungBestimmtAnderes then .nachSatzung else .ausschussNachKoepfen

/-- § 79 Abs 6 und § 88f Abs 4: Beschwerde gegen Wahlvorgang oder Wahlrecht binnen zwei Wochen ab der Wahl.
    @key p79/abs6
    @key p88f/abs4 -/
def wahlbeschwerdeFrist (wahl eingelangt : Datum) (zurPost : Option Datum) : Wertung :=
  fristgerecht wahl (Datum.plusTage wahl 14) eingelangt zurPost

/-- § 79 Abs 7 und § 88f Abs 5: Funktionsdauer ohne Satzungsregel drei Jahre.
    @key p79/abs7/satz1
    @key p88f/abs5/satz1 -/
def funktionsdauer (satzung : Option Nat) : Nat := satzung.getD 3

/-- § 79 Abs 7 Satz 2 und § 88f Abs 5 Satz 2: Wer ist im Amt, wenn die Periode vor dem Amtsantritt der neuen Organe endet?
    @key p79/abs7/satz2
    @key p88f/abs5/satz2 -/
def bisherigeImAmt (periodeAbgelaufen neueImAmt : Bool) : Bool := periodeAbgelaufen && !neueImAmt

/-! ## Sätze -/

def beispielZwangslage : Zwangslage :=
  { keineVereinbarungAller := true, antragDerMehrheit := true, unzweifelhafterNutzen := .ja, ohneMinderheitUnzweckmaessig := .ja }

/-- Die Schweigenden zählen als Ja: 30 ausdrücklich dafür, 30 ohne Erklärung, 40 dagegen ergibt eine Mehrheit. Ohne die Schweigenden gäbe es keine. -/
theorem wrg_beitrittszwang_schweigen_zaehlt_ja :
    let l := [⟨30, .ja⟩, ⟨30, .offen⟩, ⟨40, .nein⟩]
    dafuer l = 60 ∧ gesamt l = 100 ∧ mehrheitNachKosten l = true ∧ mehrheitNachKosten [⟨30, .ja⟩, ⟨40, .nein⟩] = false ∧
    mehrheitNachKosten [⟨50, .ja⟩, ⟨50, .nein⟩] = false ∧ minderheitBeizuziehen l beispielZwangslage = .ja ∧
    minderheitBeizuziehen l { beispielZwangslage with keineVereinbarungAller := false } = .nein ∧
    minderheitBeizuziehen l { beispielZwangslage with antragDerMehrheit := false } = .nein ∧
    minderheitBeizuziehen l { beispielZwangslage with unzweifelhafterNutzen := .nein } = .nein ∧
    minderheitBeizuziehen l { beispielZwangslage with ohneMinderheitUnzweckmaessig := .offen } = .offen ∧
    umbildungZulaessig true l beispielZwangslage = .ja ∧ umbildungZulaessig false l beispielZwangslage = .nein ∧
    ohneNutzenBeizuziehen .nein .ja = .ja ∧ ohneNutzenBeizuziehen .nein .nein = .nein ∧ ohneNutzenBeizuziehen .ja .nein = .offen ∧ ohneNutzenBeizuziehen .ja .ja = .offen ∧
    ohneNutzenBeizuziehen .offen .nein = .offen := by decide

/-- Der Kostenanteil über dem Deckel zählt nicht: bei 100 Gesamtkosten zählen von 60 Anteilen bei der Genossenschaft 33 1/3, beim Verband 50. -/
theorem wrg_kostendeckel :
    let t : Datum := ⟨2026, 1, 1⟩
    zaehlendeStimmen t .genossenschaft false 60 100 = some 200 ∧ zaehlendeStimmen t .verband false 60 100 = some 300 ∧ zaehlendeStimmen t .genossenschaft false 20 100 = some 120 ∧
    zaehlendeStimmen t .verband false 50 100 = some 300 ∧ zaehlendeStimmen t .verband false 49 100 = some 294 ∧ zaehlendeStimmen t .verband false 100 100 = some 300 ∧
    zaehlendeStimmen t .verband true 60 100 = none ∧ zaehlendeStimmen t .verband false 101 100 = none ∧ zaehlendeStimmen ⟨1999, 12, 31⟩ .verband false 60 100 = none ∧
    zaehlendeStimmen ⟨2000, 1, 1⟩ .verband false 60 100 = some 300 := by decide

/-- § 79: einfache Mehrheit aller abgegebenen Stimmen, Minderheit ab 20 vH auf Verlangen, Geschäftsführer unter 20 Mitgliedern, Stichwahl mit Los. -/
theorem wrg_stimmen_79 :
    einfacheMehrheit ⟨2026, 1, 1⟩ false 6 11 = .ja ∧ einfacheMehrheit ⟨2026, 1, 1⟩ false 5 10 = .nein ∧ einfacheMehrheit ⟨1999, 12, 31⟩ false 6 11 = .offen ∧
    einfacheMehrheit ⟨2000, 1, 1⟩ false 6 11 = .ja ∧ einfacheMehrheit ⟨2026, 1, 1⟩ true 6 11 = .offen ∧ einfacheMehrheit ⟨2026, 1, 1⟩ false 12 11 = .offen ∧
    einfacheMehrheit ⟨2026, 1, 1⟩ false 11 11 = .ja ∧
    minderheitsvertretung true 20 100 = true ∧ minderheitsvertretung true 19 100 = false ∧ minderheitsvertretung false 20 100 = false ∧
    minderheitsvertretung true 0 0 = false ∧
    geschaeftsfuehrerStattAusschuss 19 = true ∧ geschaeftsfuehrerStattAusschuss 20 = false ∧
    engereWahl 3 2 = .ersterKandidat ∧ engereWahl 2 3 = .zweiterKandidat ∧ engereWahl 3 3 = .los ∧
    obmannwahlGenossenschaft false = .ausschussNachKoepfen ∧ obmannwahlGenossenschaft true = .direktDurchMitgliederversammlung ∧
    obmannwahlVerband false = .ausschussNachKoepfen ∧ obmannwahlVerband true = .nachSatzung ∧
    funktionsdauer none = 3 ∧ funktionsdauer (some 5) = 5 ∧ bisherigeImAmt true false = true ∧ bisherigeImAmt true true = false ∧
    bisherigeImAmt false false = false := by decide

/-- Bildung: drei Beteiligte, die drei Formen, Rechtspersönlichkeit, Zwangszwecke. -/
theorem wrg_bildung_faelle :
    genugBeteiligte 3 = true ∧ genugBeteiligte 2 = false ∧
    gebildet .freiwillig 3 true false true false = true ∧ gebildet .freiwillig 2 true false true false = false ∧ gebildet .freiwillig 3 false true true false = false ∧ gebildet .freiwillig 3 true false false false = false ∧
    gebildet .beitrittszwang 3 false true true false = true ∧ gebildet .beitrittszwang 3 true false true false = false ∧ gebildet .beitrittszwang 3 false true false false = false ∧
    gebildet .zwang 3 false false false true = true ∧ gebildet .zwang 2 false false false true = false ∧ gebildet .zwang 3 true true true false = false ∧
    rechtspersoenlich true true = true ∧ rechtspersoenlich true false = false ∧ rechtspersoenlich false true = false ∧
    bestandUnveraendert false = .ja ∧ bestandUnveraendert true = .offen ∧
    zusatzzweckZulaessig .ja .nein = .ja ∧ zusatzzweckZulaessig .ja .ja = .nein ∧ zusatzzweckZulaessig .nein .nein = .nein ∧
    zwangszweck76 .liegenschaften .a = true ∧ zwangszweck76 .liegenschaften .b = true ∧ zwangszweck76 .liegenschaften .c = true ∧
    zwangszweck76 .liegenschaften .h = true ∧ zwangszweck76 .liegenschaften .d = false ∧
    zwangszweck76 .wasseranlagen .a = true ∧ zwangszweck76 .wasseranlagen .c = true ∧ zwangszweck76 .wasseranlagen .d = true ∧
    zwangszweck76 .wasseranlagen .e = true ∧ zwangszweck76 .wasseranlagen .g = true ∧ zwangszweck76 .wasseranlagen .i = true ∧
    zwangszweck76 .wasseranlagen .b = false ∧ zwangszweck76 .interessentenbeitrag .f = true ∧ zwangszweck76 .interessentenbeitrag .a = false ∧
    zwangsgenossenschaftZulaessig .liegenschaften .b 3 .ja = .ja ∧ zwangsgenossenschaftZulaessig .liegenschaften .b 2 .ja = .nein ∧ zwangsgenossenschaftZulaessig .liegenschaften .e 3 .ja = .nein ∧
    zwangsgenossenschaftZulaessig .liegenschaften .b 3 .nein = .nein := by decide

/-- Satzungsänderung, Geschäftsperiode und Maßstab. -/
theorem wrg_satzung_und_kosten :
    let t : Datum := ⟨2026, 1, 1⟩
    aenderungBeschlossen t .versammlung false 2 3 30 = .ja ∧ aenderungBeschlossen t .versammlung false 19 30 100 = .nein ∧ aenderungBeschlossen t .versammlung false 20 30 100 = .ja ∧
    aenderungBeschlossen t .umlaufbeschluss false 20 30 100 = .nein ∧ aenderungBeschlossen t .umlaufbeschluss false 67 0 100 = .ja ∧ aenderungBeschlossen t .versammlung false 0 0 100 = .nein ∧
    aenderungBeschlossen t .versammlung true 20 30 100 = .offen ∧ aenderungBeschlossen t .versammlung true 19 30 100 = .nein ∧ aenderungBeschlossen t .versammlung false 31 30 100 = .offen ∧
    aenderungBeschlossen t .umlaufbeschluss false 101 30 100 = .offen ∧ aenderungBeschlossen t .umlaufbeschluss false 100 30 100 = .ja ∧
    aenderungBeschlossen ⟨1999, 12, 31⟩ .versammlung false 2 3 30 = .offen ∧ aenderungBeschlossen ⟨2000, 1, 1⟩ .versammlung false 2 3 30 = .ja ∧
    aenderungWirksam true true = true ∧ aenderungWirksam true false = false ∧ aenderungWirksam false true = false ∧
    genehmigungZuVersagen false true = false ∧ genehmigungZuVersagen true true = true ∧ genehmigungZuVersagen false false = true ∧
    geschaeftsperiode .genossenschaft none = some 1 ∧ geschaeftsperiode .genossenschaft (some 3) = some 3 ∧ geschaeftsperiode .genossenschaft (some 4) = none ∧
    geschaeftsperiode .verband none = some 2 ∧ geschaeftsperiode .verband (some 6) = some 6 ∧ geschaeftsperiode .verband (some 7) = none ∧
    geschaeftsperiode .verband (some 0) = none ∧
    masszahl .entUndBewaesserung = .flaeche ∧ masszahl .trinkUndNutzwasser = .wasserverbrauch ∧ masszahl .wasserkraft = .bewilligteNutzung ∧
    masszahl .abwasserbeseitigung = .abwassermengeUndArt ∧ masszahl .gewaesserreinhaltung = .verunreinigungsgrad ∧ masszahl .andere = .vorteilOderNachteil := by decide

/-- Die Frist der Wahlbeschwerde an beiden Seiten. -/
theorem wrg_wahlbeschwerde_beispiele :
    wahlbeschwerdeFrist ⟨2026, 9, 1⟩ ⟨2026, 9, 15⟩ none = .ja ∧ wahlbeschwerdeFrist ⟨2026, 9, 1⟩ ⟨2026, 9, 16⟩ none = .nein ∧
    wahlbeschwerdeFrist ⟨2026, 9, 1⟩ ⟨2026, 9, 18⟩ (some ⟨2026, 9, 15⟩) = .offen ∧ wahlbeschwerdeFrist ⟨1999, 12, 30⟩ ⟨1999, 12, 31⟩ none = .offen := by decide

/-- § 77 Abs 6 und § 88c Abs 6: Antrag eines Mitglieds, geänderte Verhältnisse oder Unbilligkeit, und keine Änderung in zumutbarer Frist. -/
theorem wrg_kostenaufteilung_behoerde :
    let t : Datum := ⟨2026, 1, 1⟩
    kostenaufteilungDurchBehoerde t true .ja .nein .ja = .ja ∧ kostenaufteilungDurchBehoerde t true .nein .ja .ja = .ja ∧ kostenaufteilungDurchBehoerde t true .nein .nein .ja = .nein ∧
    kostenaufteilungDurchBehoerde t false .ja .ja .ja = .nein ∧ kostenaufteilungDurchBehoerde t true .ja .ja .nein = .nein ∧ kostenaufteilungDurchBehoerde t true .offen .nein .ja = .offen ∧
    kostenaufteilungDurchBehoerde ⟨1999, 12, 31⟩ true .ja .ja .ja = .offen ∧ kostenaufteilungDurchBehoerde ⟨2000, 1, 1⟩ true .ja .ja .ja = .ja := by decide

/-- Die Zweidrittelmehrheit an der Grenze, auch bei einem einzigen Stimmberechtigten; ohne Stimmberechtigte kein Beschluss. -/
theorem wrg_zweidrittel_grenzen :
    let t : Datum := ⟨2026, 1, 1⟩
    aenderungBeschlossen t .versammlung false 1 1 5 = .ja ∧ aenderungBeschlossen t .umlaufbeschluss false 1 0 1 = .ja ∧
    aenderungBeschlossen t .umlaufbeschluss false 20 0 30 = .ja ∧ aenderungBeschlossen t .umlaufbeschluss false 19 0 30 = .nein ∧
    aenderungBeschlossen t .umlaufbeschluss false 15 0 30 = .nein ∧ aenderungBeschlossen t .umlaufbeschluss false 10 0 30 = .nein ∧
    aenderungBeschlossen t .umlaufbeschluss false 0 0 0 = .nein ∧
    geschaeftsperiode .genossenschaft (some 1) = some 1 ∧ minderheitsvertretung true 1 1 = true ∧
    wahlbeschwerdeFrist ⟨2000, 1, 1⟩ ⟨2000, 1, 10⟩ none = .ja := by decide

end AustrianLawLean.WRG.Wassergenossenschaft73
